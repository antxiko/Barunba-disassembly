#!/usr/bin/env python3
"""Los guiones STGn.COM (en 0x7000): el lenguaje de ordenes del juego, con los nombres de la fuente original
olvidada en el disco (EM.EXT, codigos 0x00-0x58) y el formato de cada orden de sus macros (EN.MAC).

  0x7000  palabra: la cabecera de la fase (la lee SF 0x55FE)
  0x7002  tabla de 16 palabras: guiones fijos, por ix+0Ah (SF 0x496E); detras ya no hay tabla (0x7022: datos)
  0x7080  tabla de plantillas de objeto por Vct (ver plantillas); el guion de cada una en su +1

ARGS da lo que sigue al codigo de cada orden: 'b' byte, 'w' palabra, 'L' palabra que es direccion del guion
(GOTO, GOSUB, NEXT, IF...), 'X' palabra que es direccion de codigo maquina (JUMP). Lo que no esta es desconocido.
Se sigue el flujo desde la tabla y se comprueba que cada destino cae al principio de una orden.

Uso: guion.py [n]          decodifica STGn (todas sin n) y dice los destinos que no casan
     guion.py lista <n>    el guion de STGn escrito con las macros de EN.MAC
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import disco as D  # noqa: E402

NOMBRES = ("CC UU RU RR RD DD LD LL LU GOTO GOSUB CLR RETURN CGTRSF FETCH IFC IFZ ADD SET OFF_CGEN LDB SE BM "
           "STOP_SE STOP_BM FDOUT_BM PUT_CGEN WAIT REP APP DEL MV CNG_CHR SHOT2 SHOT5 SHOT8 SHOT0 JUMP LD_IXB "
           "LD_IXW NON FH INCW DECW ADDWW ADDWI SUBWW SUBWI SETW RESW IFWI IFCI IFCW IFWW IFCC ON_JMPW ON_JMPC "
           "ON_CALW ON_CALC LDWC LDWW LDWI FORA FORB NEXTA NEXTB SHOT SCRSTR SCRSTP ESTOP SET_IXB RES_IXB ST_SPR "
           "DL_SPR BG2SPR SPR2BG IBORN DSPSTP FDIN_BM W_FDOUT IF_BUFNC ALLCRASH IF_HRDS IFIXI ADD_IXB SUB_IXB MVT "
           "CGTRSFV CNG_CHR2").split()
assert len(NOMBRES) == 89

# argumentos tras el codigo, de las macros de EN.MAC (work/EN_MAC.txt)
ARGS = {
    "CC": "", "UU": "", "RU": "", "RR": "", "RD": "", "DD": "", "LD": "", "LL": "", "LU": "",
    "GOTO": "L", "GOSUB": "L", "RETURN": "", "NON": "", "CLR": "",
    "LD_IXB": "bbb", "LD_IXW": "bbw", "SET_IXB": "bbb", "RES_IXB": "bbb", "JUMP": "X", "SETW": "w", "RESW": "w",
    "IF_HRDS": "bbbbL", "IF_BUFNC": "bL", "IFWI": "wbL", "ON_JMPW": "ww", "ON_JMPC": "ww", "ON_CALW": "ww",
    "ON_CALC": "ww", "LDWC": "ww", "LDWW": "ww", "LDWI": "wb", "BG2SPR": "", "SPR2BG": "", "DL_SPR": "",
    "ST_SPR": "", "CGTRSF": "b", "CGTRSFV": "bw", "PUT_CGEN": "bbbbw", "OFF_CGEN": "b", "CNG_CHR": "w",
    "CNG_CHR2": "w", "SE": "b", "BM": "b", "STOP_BM": "", "FDOUT_BM": "w", "W_FDOUT": "", "FDIN_BM": "wb",
    "WAIT": "b", "FORA": "b", "FORB": "b", "NEXTA": "L", "NEXTB": "L", "REP": "b", "IBORN": "b",
    "APP": "bbbbw", "ESTOP": "", "MV": "bb", "FH": "bb", "SHOT": "bbbbbw", "SCRSTR": "", "SCRSTP": "",
    "DSPSTP": "", "ALLCRASH": "", "ADD_IXB": "bbb", "SUB_IXB": "bbb", "IFIXI": "bbbL", "MVT": "bbwb",
    "DECW": "w", "INCW": "w",
    # sin macro en EN.MAC, de su rutina en SF:
    "SHOT2": "", "SHOT5": "", "SHOT8": "", "SHOT0": "",   # 0x433A..0x4350: solo el codigo
    "LDB": "wb",          # 0x3DB6: (palabra) = byte; la macro $LDB se olvida de poner el codigo
    "FETCH": "XT",        # 0x3D97: llama a la rutina X y salta a la entrada A de la tabla T
}
# lo que hace de verdad el motor, que no siempre es lo que dice EM.EXT (la tabla de SF 0x3884 manda):
ARGS.update({
    "IFCI": "wT", "IFCW": "wT", "IFWW": "wT", "IFCC": "wT", "ON_JMPW": "wT",   # 0x33-0x37 -> 0x3C1F: salta a T[(w)]
    "ON_JMPC": "XT",      # 0x38 -> 0x3C35 = jp 0x3D97 (lo mismo que FETCH)
    "ON_CALW": "wT",      # 0x39 -> 0x3C38: llama (como GOSUB) a T[(w)]
    "ON_CALC": "XT",      # 0x3A -> 0x3C55: llama a la rutina X y luego a T[A]
    "CGTRSFV": "bbw",     # 0x57 -> 0x3D29: lee byte, byte (0x64EB) y palabra (0x64EC); la macro dice "bw"
})
FIN = {"GOTO", "RETURN", "CLR", "FETCH", "IFCI", "IFCW", "IFWW", "IFCC", "ON_JMPW", "ON_JMPC",
       "DEL", "ESTOP"}   # DEL/ESTOP (SF 0x3FDB): borran el objeto y salen del interprete
TABLA = 16
TALLA = {"b": 1, "w": 2, "L": 2, "X": 2, "T": 2}


VECTORES = 0x7080       # tabla de plantillas de objeto por Vct (SF 0x30D9)


def plantillas(datos, org=0x7000):
    """Las plantillas de objeto (17 bytes que SF 0x3132 copia al objeto: +0 tipo, +1 guion, +7 dibujo) de la tabla
    de 0x7080 (indice = Vct del nacimiento, $BORN); 0x0028 = vacia. La tabla acaba donde empieza la primera."""
    w = lambda a: datos[a - org] | datos[a - org + 1] << 8   # noqa: E731
    if len(datos) < VECTORES - org + 2:
        return []
    out, k, fin = [], 0, org + len(datos)
    while VECTORES + 2 * k < fin:
        p = w(VECTORES + 2 * k)
        if org < p < org + len(datos) - 17:
            out.append(p)
            fin = min(fin, p)
        k += 1
    return out


def decodifica(datos, org=0x7000, entradas=None):
    """{direccion: (nombre, [args])} siguiendo el flujo desde la tabla (o desde `entradas`); y los problemas."""
    w = lambda a: datos[a - org] | datos[a - org + 1] << 8   # noqa: E731
    if entradas is not None:
        return _sigue(datos, org, list(entradas), w)
    # 0x7002: el guion de muerte por tipo (SF 0x4975: al caer un enemigo, guion = tabla[ix+0x0A]); solo cuentan los
    # tipos que se usan: +0x0A de una plantilla o LD_IXB n,0AH,k en un guion. Las plantillas: las de 0x7080 y las
    # que lanzan SHOT y APP (su ultimo argumento).
    tope = min(TABLA, (w(org) - org - 2) // 2) if org < w(org) < org + len(datos) else TABLA
    pls = list(plantillas(datos, org))
    hechas, problemas = {}, []
    while True:
        tipos = {datos[p + 0x0A - org] for p in pls}
        tipos |= {args[2][1] for n, args, _t in hechas.values() if n == "LD_IXB" and args[1][1] == 0x0A}
        entradas_ = [w(p + 1) for p in pls] + [w(org + 2 + 2 * k) for k in tipos if k < tope]
        # LD_IXW n,01H,dir pone el guion (ix+1) de un objeto
        entradas_ += [args[2][1] for n, args, _t in hechas.values() if n == "LD_IXW" and args[1][1] == 0x01]
        pendientes = [e for e in entradas_ if org < e < org + len(datos) and e not in hechas]
        if not pendientes:
            return hechas, problemas
        h, pr = _sigue(datos, org, pendientes, w)
        for a2, v in h.items():
            hechas.setdefault(a2, v)
        problemas += [x for x in pr if x not in problemas]
        for n, args, _t in list(hechas.values()):
            q = args[-1][1] if n in ("SHOT", "APP") else None
            if q is not None and q not in pls and org <= q < org + len(datos) - 17:
                pls.append(q)


def tabla_t(datos, org, t, w, hechas=(), dentro=()):
    """Los destinos de una tabla de saltos T (IFCI.., ON_*, FETCH): palabras seguidas mientras apunten dentro del
    fichero, sin pisar una orden conocida ni pasar del destino mas bajo (la tabla va antes que sus rutinas)."""
    out = []
    for k in range(64):
        a = t + 2 * k
        if a + 1 >= org + len(datos) or a in hechas or a in dentro or (out and a >= min(out)):
            break
        e = w(a)
        if not org <= e < org + len(datos):
            break
        out.append(e)
    return out


def _sigue(datos, org, pendientes, w):
    hechas, problemas = {}, []
    dentro = set()
    while pendientes:
        a = pendientes.pop()
        while org <= a < org + len(datos) and a not in hechas:
            if a in dentro:
                problemas.append("0x%04X cae dentro de una orden" % a)
                break
            op = datos[a - org]
            if op >= len(NOMBRES) or NOMBRES[op] not in ARGS:
                problemas.append("0x%04X codigo 0x%02X (%s) sin formato" % (
                    a, op, NOMBRES[op] if op < len(NOMBRES) else "?"))
                break
            n = NOMBRES[op]
            args, b = [], a + 1
            for t in ARGS[n]:
                v = datos[b - org] if t == "b" else w(b)
                args.append((t, v))
                if t == "L":
                    pendientes.append(v)
                elif t == "T":
                    pendientes.extend(tabla_t(datos, org, v, w, hechas, dentro))
                b += TALLA[t]
            hechas[a] = (n, args, b - a)
            dentro.update(range(a + 1, b))
            if n in FIN:
                break
            a = b
    for a in hechas:
        if a in dentro:
            problemas.append("0x%04X empieza dentro de otra orden" % a)
    return hechas, problemas


# las ordenes que entiende tambien el scroll (tabla SF 0x5172), con lo que lee cada rutina
ARGS_SCROLL = {"CGTRSF": "b", "OFF_CGEN": "b", "PUT_CGEN": "bbbbw",      # 0x5331, 0x5355, 0x5341
               "APP": "bww",                                            # 0x5308: a, de, bc -> nace un objeto
               "DEL": "b"}                                              # 0x5321


def recorrido(datos, org=0x7000):
    """El guion del scroll (cabecera +4, a 0x6364; SF 0x529E con la tabla 0x5172): [(pasos, direccion)] hasta el
    GOTO que vuelve a empezar. Mismos codigos que los guiones: $REP n + direccion (CC UU RU RR RD DD LD LL LU); las
    ordenes de ARGS_SCROLL salen como (0, (nombre, argumentos))."""
    w = lambda a: datos[a - org] | datos[a - org + 1] << 8   # noqa: E731
    a = w(w(org) + 4)
    out = []
    while True:
        op = datos[a - org]
        if op == NOMBRES.index("REP"):
            out.append((datos[a - org + 1], NOMBRES[datos[a - org + 2]]))
            a += 3
        elif op < 9:
            out.append((1, NOMBRES[op]))
            a += 1
        elif op == NOMBRES.index("GOTO"):
            return out
        elif NOMBRES[op] in ARGS_SCROLL:
            n, b, args = NOMBRES[op], a + 1, []
            for t in ARGS_SCROLL[n]:
                args.append(datos[b - org] if t == "b" else w(b))
                b += TALLA[t]
            out.append((0, (n, args)))
            a = b
        else:
            raise ValueError("0x%04X: codigo 0x%02X en el recorrido" % (a, op))


def listado(datos, org=0x7000):
    """El guion como lo escribirian con las macros de EN.MAC: una orden por linea, etiquetas en los destinos."""
    h, p = decodifica(datos, org)
    destinos = {v for n, args, t in h.values() for ty, v in args if ty == "L"}
    w = lambda a: datos[a - org] | datos[a - org + 1] << 8   # noqa: E731
    inicios = {w(org + 2 + 2 * k) for k in range(TABLA)} | {w(q + 1) for q in plantillas(datos, org)}
    out, prev = [], None
    for a in sorted(h):
        if prev is not None and a != prev:
            out.append("")
        if a in inicios or a in destinos:
            out.append("L%04X:" % a)
        n, args, t = h[a]
        txt = []
        for ty, v in args:
            txt.append("L%04X" % v if ty == "L" else ("%02XH" % v if ty == "b" else "%04XH" % v))
        out.append("\t$%-10s%s" % (n, ",".join(txt)))
        prev = a + t
    return "\n".join(out) + "\n"


def main():
    if len(sys.argv) > 2 and sys.argv[1] == "lista":
        sys.stdout.write(listado(D.ficheros()["STG%s.COM" % sys.argv[2]]))
        return
    fs = D.ficheros()
    nums = [sys.argv[1]] if len(sys.argv) > 1 else "123456789"
    for n in nums:
        datos = fs["STG%s.COM" % n]
        h, p = decodifica(datos)
        print("STG%s: %d ordenes, %d bytes de guion, %d problemas" % (n, len(h), sum(x[2] for x in h.values()), len(p)))
        for x in p[:6]:
            print("   ", x)


if __name__ == "__main__":
    main()
