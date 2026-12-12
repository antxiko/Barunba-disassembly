#!/usr/bin/env python3
"""El disquete ejecutado como lo deja su cargador: BOOT.COM en 0x0100, la RAM en las cuatro paginas y la BDOS
(0x0005 y 0xF37D, la de la ROM del disco) atrapada.

No es un MSX concreto: es lo justo para que corra el programa del disco tal cual y se pueda mirar que hace.

- SLOTS: slot 0 la BIOS (sus rutinas se atrapan por su direccion, tools/msx2run.py), slot 3 la RAM de 64 KB
  y, opcional, el FM (slot 1) con la firma de su ROM ("APRLOPLL" en 0x4018). Ninguno expandido. El puerto 0xA8
  y ENASLT eligen el slot de cada pagina. Al empezar, la RAM en las cuatro (el entorno de MSX-DOS).
- LA PAGINA 0 DE MSX-DOS: 0x0005 salta a la BDOS (se atrapa al llegar ahi), 0x0006 dice el final del TPA; en
  0x000C, 0x0014, 0x001C y 0x0024 RDSLT, WRSLT, CALSLT y ENASLT (se atrapan); en 0x0038 un salto a la rutina
  de interrupcion del DOS (DOS_INT): al llegar alli con la RAM en la pagina 0 se hace lo del DOS, poner la BIOS,
  llamar a su 0x0038 y volver a dejar la RAM (VUELTA_INT). Si el juego pisa 0x0038, manda lo suyo.
- LA INTERRUPCION de la BIOS (RUTINA_INT en 0x3C00 de la BIOS de aqui): apila como la BIOS, llama a H.KEYI,
  lee S#0 y con VBLANK llama a H.TIMI (0xFD9F), desapila y `ei; ret`.
- LOS FICHEROS por FCB, como MSX-DOS 1: 0x0F abrir (tamano en FCB+16, registro de 128), 0x10 cerrar, 0x16
  crear, 0x1A el DTA, 0x26/0x27 escribir/leer HL registros de FCB+14 bytes desde el registro aleatorio
  (FCB+33), 0x2F/0x30 sectores sueltos. Las escrituras van a una copia del disco en memoria (el .dsk no se
  toca). Lo leido se apunta en self.cargas: (fichero, desplazamiento, bytes, destino, pc, cuadro).
- LOS PUERTOS DE SONIDO: PSG (0xA0/0xA1), MSX-MUSIC (0x7C/0x7D): cada escritura en self.sonido.
- LO EJECUTADO: con vivo = {}, cada pc se apunta en vivo[fichero] si el byte de memoria es el que se cargo de
  ese fichero en esa direccion (self.dueno: direccion -> (fichero, desplazamiento)). guarda_vivo los escribe
  en src/<modulo>.vivo, que tools/modulos.py toma como entradas.

Uso: m = Maquina(); m.arranca(); m.cuadro(600)
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
from msx2run import Msx, ParadaZ80   # noqa: E402
import disco as DISCO                # noqa: E402
import fat                           # noqa: E402

RAIZ = os.path.join(AQUI, "..")
SECTOR = 512
RAM, BIOS, FM = 3, 0, 1
BDOS = 0x0005
BDOS_ROM = 0xF37D           # la entrada de la BDOS de la ROM del disco (la usan el arranque y el cargador)
TPA = 0xDE00                 # el final del TPA que dice 0x0006 (y la pila al empezar)
DOS_INT = 0xF380             # adonde salta el 0x0038 de la RAM (la rutina del DOS, que aqui se hace en Python)
VUELTA_INT = 0xFFF6
VUELTA = 0xFFF8
DOS_ENTRADAS = (0x000C, 0x0014, 0x001C, 0x0024, 0x0030)
INT = 0x3C00
_FIN = 0x1A
RUTINA_INT = bytes([
    0xE5, 0xD5, 0xC5, 0xF5, 0xD9, 0x08, 0xE5, 0xD5, 0xC5, 0xF5, 0xFD, 0xE5, 0xDD, 0xE5,
    0xCD, 0x9A, 0xFD,                                   # call H.KEYI
    0xDB, 0x99, 0xA7, 0xF2, _FIN, INT >> 8,             # in a,(99h); and a; jp p,fin
    0xCD, 0x9F, 0xFD,                                   # call H.TIMI
    0xDD, 0xE1, 0xFD, 0xE1, 0xF1, 0xC1, 0xD1, 0xE1, 0x08, 0xD9, 0xF1, 0xC1, 0xD1, 0xE1,
    0xFB, 0xC9])
assert RUTINA_INT[_FIN] == 0xDD
FIRMA_FM = {0x4018 + i: c for i, c in enumerate(b"APRLOPLL")}


class Maquina(Msx):
    POR_CUADRO = 59736 // 4          # instrucciones por cuadro (unas 4 T por instruccion de media, 60 Hz)
    BIOS_BYTES = {0x0006: 0x98, 0x0007: 0x98, 0x002B: 0x11, 0x002C: 0x00, 0x002D: 1}

    # la paleta que deja la BIOS del MSX2 al arrancar (INIPLT); la del titulo. Las fases ponen la de SF 0x6B55
    PALETA_BIOS = [(0, 0, 0), (0, 0, 0), (1, 6, 1), (3, 7, 3), (1, 1, 7), (2, 3, 7), (5, 1, 1), (2, 6, 7),
                   (7, 1, 1), (7, 3, 3), (6, 6, 1), (6, 6, 4), (1, 4, 1), (6, 2, 5), (5, 5, 5), (7, 7, 7)]

    def __init__(self, fm=False):
        self.D = DISCO.disco()
        self.fm = fm
        self.ram = bytearray(0x10000)
        self.slot = [RAM, RAM, RAM, RAM]
        self.cargas = []
        self.escritos = []
        self.lecturas = []
        self.bdos_otros = []
        self.dueno = {}
        self.residente = {}       # org: (fichero, bytes de cabecera) de los ficheros de codigo cargados
        self.vivo = None
        self.iff = 0
        self.esperando = False
        self.reloj = 0
        self.cuadros = 0
        self.dta = 0x0080
        self.calslt = []
        self.int_ram = 0
        self.espias = {}
        self.trampas = {}
        self.linea_ult = -1
        self.tramos_en_curso = []
        self.tramos = []
        self.lineas = 0
        self.vueltas = []
        self.sonido = []
        self.wrslt = []
        self._fs = None
        super().__init__(bytes(0x8000), msx2=True)
        self.vdp.pal = list(self.PALETA_BIOS)
        self.tolera_bios = True
        self.maq.escribe = self._puerto_escribe
        self.maq.lee = self._puerto_lee
        for a in range(0xFCC1, 0xFCC9):
            self.ram[a] = 0
        for a in range(0xF341, 0xF345):
            self.ram[a] = RAM
        for a in (0xFD9A, 0xFD9F, 0xFFCA):
            self.ram[a] = 0xC9
        self.ram[0xFB20] = 0
        self.ram[0xFAFC] = 0x04     # MODE: 128 KB de VRAM, como la deja la BIOS de un MSX2 con 128 KB; sin ella SF
        #                             (0x2240 a_cache / 0x224F de_cache) no guarda nada en la VRAM alta y el final
        #                             (EN8* en 0x10000+, graficos_final 0x1993) sale con basura
        # la pagina 0 de MSX-DOS
        self.ram[0x0000:0x0003] = bytes([0xC3, 0xFE, 0xFF])
        self.ram[0x0005:0x0008] = bytes([0xC3, TPA & 255, TPA >> 8])
        self.ram[0x0038:0x003B] = bytes([0xC3, DOS_INT & 255, DOS_INT >> 8])
        self._vista_todo()
        for r, v in ((0, 0x00), (1, 0x60), (8, 0x08), (9, 0x00)):
            self.pon_registro(r, v)

    # ----------------------------------------------------------- memoria
    def pon_banco(self, ventana, banco):
        pass

    def _vista(self, pag):
        a = pag * 0x4000
        if self.slot[pag] == RAM:
            self.mem[a:a + 0x4000] = self.ram[a:a + 0x4000]
        else:
            self.mem[a:a + 0x4000] = bytes(0x4000)
            if pag == 0 and self.slot[0] == BIOS:
                for d, v in self.BIOS_BYTES.items():
                    self.mem[d] = v
                self.mem[0x0038:0x003B] = bytes([0xC3, INT & 255, INT >> 8])
                self.mem[INT:INT + len(RUTINA_INT)] = RUTINA_INT
            if pag == 1 and self.slot[1] == FM and self.fm:
                for d, v in FIRMA_FM.items():
                    self.mem[d] = v

    def _vista_todo(self):
        for p in range(4):
            self._vista(p)

    def _escribir(self, d, v):
        d &= 0xFFFF
        v &= 0xFF
        if self.slot[d >> 14] == RAM:
            self.ram[d] = v
            self.mem[d] = v

    def _puerto_escribe(self, p, v):
        p &= 0xFF
        if p == 0xA8:
            self.slot = [(v >> (2 * i)) & 3 for i in range(4)]
            self._vista_todo()
            return
        if p in (0xA0, 0xA1, 0x7C, 0x7D):
            self.sonido.append((self.cuadros, p, v & 0xFF))
        type(self.maq).escribe(self.maq, p, v)

    def _puerto_lee(self, p):
        p &= 0xFF
        if p == 0xA8:
            return sum(s << (2 * i) for i, s in enumerate(self.slot))
        if p == 0x7C:
            return 0xFF
        return type(self.maq).lee(self.maq, p)

    # ----------------------------------------------------------- ficheros
    def fs(self):
        if self._fs is None:
            g, l = fat.ficheros(self.D)
            self._fs = {f["nombre"]: bytearray(f["datos"]) for f in l}
        return self._fs

    @staticmethod
    def _nombre(fcb):
        n = bytes(fcb[1:9]).decode("latin1").rstrip()
        e = bytes(fcb[9:12]).decode("latin1").rstrip()
        return n + ("." + e if e else "")

    def _pon_destino(self, dest, nombre, desde, datos):
        for i, x in enumerate(datos):
            a = (dest + i) & 0xFFFF
            self._escribir(a, x)
            self.dueno[a] = (nombre, desde + i)

    def bdos(self):
        c, de = self.c, self.de
        pc = self._leer16(self.sp)
        fcb = [self.mem[(de + i) & 0xFFFF] for i in range(37)] if c in (0x0F, 0x10, 0x14, 0x16, 0x26, 0x27) else None
        if c == 0x1A:
            self.dta = de
            self.a = 0
        elif c == 0x0F or c == 0x16:
            nombre = self._nombre(fcb)
            fs = self.fs()
            if c == 0x16:
                fs[nombre] = bytearray()
            if nombre not in fs:
                self.a = 0xFF
                self.bdos_otros.append((c, nombre, pc, self.cuadros))
                return
            n = len(fs[nombre])
            for i, v in ((12, 0), (13, 0), (14, 0x80), (15, 0), (16, n & 255), (17, (n >> 8) & 255),
                         (18, (n >> 16) & 255), (19, 0), (32, 0)):
                self._escribir(de + i, v)
            self.a = 0
        elif c == 0x10:
            self.a = 0
        elif c == 0x14:                                   # lectura secuencial: 128 bytes del extent/registro actual
            nombre = self._nombre(fcb)
            datos = self.fs().get(nombre, b"")
            pos = (fcb[12] * 128 + fcb[32]) * 128
            trozo = bytes(datos[pos:pos + 128])
            if not trozo:
                self.a = 1
                return
            trozo += bytes(128 - len(trozo))
            self._pon_destino(self.dta, nombre, pos, trozo)
            ult = self.cargas[-1] if self.cargas else None
            if ult and ult[0] == nombre and ult[1] + ult[2] == pos and ult[3] + ult[2] == self.dta:
                self.cargas[-1] = (nombre, ult[1], ult[2] + 128, ult[3], ult[4], ult[5])
            else:
                self.cargas.append((nombre, pos, 128, self.dta, pc, self.cuadros))
            org = DISCO.CARGA.get(nombre)
            if pos == 0 and org is not None:
                self.residente = {o: x for o, x in self.residente.items()
                                  if not (o < org + len(datos) and org < o + len(self.fs()[x[0]]))}
                self.residente[org] = (nombre, 0)
            r = fcb[32] + 1
            self._escribir(de + 32, r & 127)
            if r == 128:
                self._escribir(de + 12, fcb[12] + 1)
            self.a = 0
        elif c in (0x26, 0x27):
            nombre = self._nombre(fcb)
            datos = self.fs().get(nombre)
            rs = fcb[14] | fcb[15] << 8
            rr = fcb[33] | fcb[34] << 8 | fcb[35] << 16
            n = self.hl
            desde = rr * rs
            if c == 0x27:
                trozo = bytes(datos[desde:desde + n * rs])
                leidos = (len(trozo) + rs - 1) // rs
                trozo = trozo + bytes(leidos * rs - len(trozo))
                self._pon_destino(self.dta, nombre, desde, trozo)
                self.cargas.append((nombre, desde, len(trozo), self.dta, pc, self.cuadros))
                org = DISCO.CARGA.get(nombre)
                if org is not None:
                    self.residente = {o: x for o, x in self.residente.items()
                                      if not (o < org + len(datos) and org < o + len(self.fs()[x[0]]))}
                    self.residente[org] = (nombre, 7 if DISCO.cabecera(bytes(datos)) else 0)
                self.a = 0 if leidos == n else 1
            else:
                trozo = bytes(self.mem[(self.dta + i) & 0xFFFF] for i in range(n * rs))
                if len(datos) < desde:
                    datos.extend(bytes(desde - len(datos)))
                datos[desde:desde + len(trozo)] = trozo
                self.escritos.append((nombre, desde, len(trozo), self.dta, pc, self.cuadros))
                leidos = n
                self.a = 0
            rr += leidos
            self.hl = leidos
            for i, v in ((33, rr & 255), (34, (rr >> 8) & 255), (35, (rr >> 16) & 255)):
                self._escribir(de + i, v)
        elif c == 0x2F:
            datos = self.D[de * SECTOR:(de + self.h) * SECTOR]
            self._pon_destino(self.dta, "#sector%d" % de, 0, datos)
            self.lecturas.append((de, self.h, self.dta, pc, self.cuadros))
            self.a = 0
        else:
            self.bdos_otros.append((c, de, pc, self.cuadros))
            self.a = 0

    # ----------------------------------------------------------- BIOS
    def bios(self, pc):
        if pc == 0x0024:                                  # ENASLT
            pag = (self.h >> 6) & 3
            self.slot[pag] = self.a & 3
            self._vista(pag)
            return
        if pc == 0x000C:                                  # RDSLT
            s = self.a & 3
            if s == BIOS:
                self.a = self.BIOS_BYTES.get(self.hl, 0)
            elif s == FM and self.fm:
                self.a = FIRMA_FM.get(self.hl, 0xFF)
            elif s == RAM:
                self.a = self.ram[self.hl]
            else:
                self.a = 0xFF
            return
        if pc == 0x0014:                                  # WRSLT
            self.wrslt.append((self.a, self.hl, self.e))
            if self.a & 3 == RAM:
                self.ram[self.hl] = self.e
                self._vista_todo()
            return
        Msx.bios(self, pc)

    def _calslt(self):
        slot, ix = (self.iy >> 8) & 3, self.ix
        self.calslt.append((slot, ix))
        pag = ix >> 14
        self.vueltas.append((self.sp, pag, self.slot[pag]))
        self._push(VUELTA)
        self.slot[pag] = slot
        self._vista(pag)
        self.pc = ix

    def _vuelta(self):
        sp = self.sp
        for i in range(len(self.vueltas) - 1, -1, -1):
            if self.vueltas[i][0] == sp:
                _, pag, antes = self.vueltas.pop(i)
                del self.vueltas[i:]
                self.slot[pag] = antes
                self._vista(pag)
                break
        self.pc = self._pop()

    # ----------------------------------------------------------- ejecucion
    def _vivo(self, pc):
        """El pc es de un fichero de codigo si cae en lo que ocupa el ultimo que se cargo en su org
        (disco.CARGA) y el byte es el suyo."""
        if self.slot[pc >> 14] != RAM:
            return
        for org, (nombre, salta) in self.residente.items():
            datos = self.fs()[nombre]
            i = pc - org + salta
            if salta <= i < len(datos) and datos[i] == self.mem[pc]:
                self.vivo.setdefault(nombre, set()).add(pc)
                return

    def _una(self):
        if self.vivo is not None:
            self._vivo(self.pc)
        op = self.mem[self.pc]
        if op == 0xF3:
            self.iff = 0
        elif op == 0xFB:
            self.iff = 1
        elif op == 0x76:
            self.esperando = True
            return
        if op & 0xC7 == 0xC7 and self.slot[0] == BIOS:
            self._push((self.pc + 1) & 0xFFFF)
            self.pc = op & 0x38
            return
        Msx._una(self)

    def interrupcion(self):
        # el cuadro que acaba: [(linea de pantalla donde acaba el tramo, registros, paleta)]
        self.tramos = self.tramos_en_curso + [(256, bytes(self.vdp.r), [tuple(x) for x in self.vdp.pal])]
        self.tramos_en_curso = []
        self.linea_ult = -1
        self.vdp.f = 0x80
        self.cuadros += 1
        self._a_0038()

    def _a_0038(self):
        self.iff = 0
        self._push(self.pc)
        self.pc = 0x0038

    def _int_dos(self):
        """La rutina de interrupcion de MSX-DOS (0x0038 de la RAM salta aqui): la BIOS en la pagina 0, su
        0x0038, y la RAM otra vez al volver."""
        self.int_ram += 1
        self.vueltas.append((self.sp, 0, self.slot[0]))
        self._push(VUELTA_INT)
        self.slot[0] = BIOS
        self._vista(0)
        self.pc = 0x0038

    def _paso(self, con_int=True):
        pc = self.pc
        if con_int:
            self.reloj += 1
            # la de linea: la linea de pantalla d = R#19 - R#23 llega ((d - 212) mod 262) / 262 del cuadro
            # despues del VBLANK; puede haber varias por cuadro (cada una pone la R#19 siguiente)
            d = (self.vdp.r[19] - self.vdp.r[23]) & 255
            cuando = ((d - 212) % 262) * self.POR_CUADRO // 262
            if (self.vdp.r[0] & 0x10 and self.iff and cuando > self.linea_ult and self.reloj >= cuando):
                self.linea_ult = cuando
                # los registros de ahora valen para las lineas de antes de d (desde el corte anterior)
                self.tramos_en_curso.append((d, bytes(self.vdp.r), [tuple(x) for x in self.vdp.pal]))
                self.vdp.fh = 1
                self.lineas += 1
                if self.mem[pc] == 0x76:
                    self.pc = (pc + 1) & 0xFFFF
                    self.esperando = False
                self._a_0038()
                return
            if self.reloj >= self.POR_CUADRO or self.esperando:
                if self.iff:
                    self.reloj = 0
                    self.esperando = False
                    if self.mem[pc] == 0x76:
                        self.pc = (pc + 1) & 0xFFFF
                    self.interrupcion()
                    return
                if self.esperando:
                    raise ParadaZ80("halt con di en 0x%04X" % pc)
        if pc in self.espias and self.slot[pc >> 14] == RAM:
            self.espias[pc].append((self.cuadros, self.a, self._leer16(self.sp)))
        if pc in self.trampas and self.slot[pc >> 14] == RAM and self.trampas[pc](self):
            return
        if pc == VUELTA or pc == VUELTA_INT:
            self._vuelta()
            return
        if pc == DOS_INT and self.slot[3] == RAM:
            self._int_dos()
            return
        if (pc == BDOS and self.slot[0] == RAM) or (pc == BDOS_ROM and self.slot[3] == RAM):
            self.bdos()
            self.pc = self._pop()
            return
        if ((pc < 0x4000 and self.slot[0] == BIOS and not 0x38 <= pc < 0x3B
             and not INT <= pc < INT + len(RUTINA_INT)) or (pc in DOS_ENTRADAS and self.slot[0] == RAM)):
            if pc == 0x001C:
                self._calslt()
                return
            if pc == 0x0030 and self.slot[0] == RAM:      # CALLF: rst 30h + slot + direccion en linea
                r = self._pop()
                self.iy = self.mem[r] << 8
                self.ix = self._leer16(r + 1)
                self._push((r + 3) & 0xFFFF)
                self._calslt()
                return
            self.bios(pc)
            self.pc = self._pop()
            return
        self._una()

    def arranca(self):
        """Lo que hace el cargador del sector 0x59E: BOOT.COM a 0x0100 y alli, con la pila en 0xAA00."""
        datos = self.fs()["BOOT.COM"]
        self._pon_destino(0x0100, "BOOT.COM", 0, datos)
        self.residente[0x0100] = ("BOOT.COM", 0)
        self.sp = 0xAA00
        self._push(0x0000)
        self.pc = 0x0100
        self.iff = 1

    def cuadro(self, n=1, tope=3_000_000):
        fin = self.cuadros + n
        k = 0
        ultimo = self.cuadros
        while self.cuadros < fin:
            k += 1
            if self.cuadros != ultimo:
                ultimo, k = self.cuadros, 0
            if k > tope:
                raise ParadaZ80("sin interrupciones (pc=0x%04X)" % self.pc)
            self._paso()


if __name__ == "__main__":
    m = Maquina(fm=len(sys.argv) > 2 and sys.argv[2])
    m.arranca()
    n = int(sys.argv[1]) if len(sys.argv) > 1 else 300
    try:
        m.cuadro(n)
    except ParadaZ80 as e:
        print("PARADA:", e)
    print("cuadros", m.cuadros, "pc %04X" % m.pc, "slots", m.slot)
    for x in m.cargas:
        print("%-12s +%05X %5d B -> %04X  (desde %04X, cuadro %d)" % x)
    print("BDOS otros", m.bdos_otros[:20])
    print("BIOS rara", sorted(set(m.bios_rara))[:30])
    print("sonido", len(m.sonido), "int con la RAM en la pagina 0", m.int_ram)


def guarda_vivo(vivo):
    """Escribe src/<modulo>.vivo (los pc ejecutados de cada fichero de codigo), sumando a lo que ya hubiera."""
    import modulos as M
    for nombre, pcs in vivo.items():
        ruta = os.path.join(RAIZ, "src", M.nombre_mod(nombre) + ".vivo")
        antes = set()
        if os.path.exists(ruta):
            antes = {int(x, 16) for x in open(ruta, encoding="utf-8").read().split()}
        todo = sorted(antes | pcs)
        with open(ruta, "w", encoding="utf-8", newline="\n") as f:
            for i in range(0, len(todo), 16):
                f.write(" ".join("%04X" % x for x in todo[i:i + 16]) + "\n")

