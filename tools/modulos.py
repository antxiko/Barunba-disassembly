#!/usr/bin/env python3
"""Los modulos de codigo del disco (un fichero cada uno) y su trazado.

Modulo = fichero entero; org = donde lo pone el que lo carga (disco.CARGA), menos los 7 bytes de la cabecera de
BLOAD si la lleva (esa cabecera sale como datos al principio del listado). Semillas de cada modulo:
  - la primera instruccion y la tabla de saltos del principio (jp seguidos), si la hay;
  - src/<mod>.entries (a mano: direcciones, !skip, !ajeno, !despachador, !tabla, !tabla_n, !codigo_hl) y src/<mod>.nocode;
  - src/<mod>.vivo: los pc ejecutados en nuestro emulador (tools/maquina.py, guarda_vivo);
  - las llamadas de otros modulos que caen en el, segun lo que esta cargado mientras corre cada uno (VISIBLES).
Se repite hasta que no aparece ninguna entrada nueva.

Uso:  modulos.py                 traza y escribe work/<mod>.{bin,trace.json}
      modulos.py nombres         los modulos
      modulos.py org <mod>       su org
      modulos.py externos        los destinos fuera de todo modulo
"""
import json
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
RAIZ = os.path.join(AQUI, "..")
sys.path.insert(0, AQUI)
import disco as D  # noqa: E402
import z80trace as Z  # noqa: E402
import fat  # noqa: E402


def nombre_mod(f):
    return f.lower().replace(".", "_")


def modulos():
    """{mod: (fichero, org, datos)} de los ficheros de codigo."""
    d = D.disco()
    fs = D.ficheros(d)
    out = {"arranque": ("#sector0", 0xC000, d[:D.SECTOR]),     # la ROM del disco lo pone en 0xC000
           "cargador": ("#sector%d" % D.CARGADOR, 0xC200,      # el arranque lo lee en 0xC200
                        d[D.CARGADOR * D.SECTOR:(D.CARGADOR + 1) * D.SECTOR])}
    for f, org in D.CARGA.items():
        if org is None:
            continue
        datos = fs[f]
        if D.cabecera(datos):
            org -= 7
        out[nombre_mod(f)] = (f, org, datos)
    return out


def huecos(d=None):
    """Lo que hay en el disco y no es de ningun fichero, en el orden del disco: la cola de cada ultimo cluster
    (tras el final del fichero) y los sectores libres. [(desplazamiento en el disco, bytes)]."""
    d = d or D.disco()
    g, l = fat.ficheros(d)
    usado = set()
    out = []
    for f in l:
        cl = 512 * g["spc"]
        n = len(f["clusters"]) * cl
        if n > f["talla"]:                      # la cola esta en el ULTIMO cluster (los ficheros van troceados)
            usado_ult = f["talla"] - (len(f["clusters"]) - 1) * cl
            out.append((f["sectores"][-1] * 512 + usado_ult, cl - usado_ult))
        for s in f["sectores"]:
            usado.update(range(s, s + g["spc"]))
    usado.add(D.CARGADOR)
    for s in range(g["datos"], len(d) // 512):
        if s not in usado:
            out.append((s * 512, 512))
    return sorted(out)


def datos_mods():
    """{mod: (fichero, 0, datos)} de lo que no es codigo: el sistema (FAT y directorio), cada fichero de datos y
    los restos (colas de cluster y sectores libres, seguidos)."""
    d = D.disco()
    g, l = fat.ficheros(d)
    out = {"sistema": ("#sistema", 0, d[D.SECTOR:g["datos"] * D.SECTOR])}
    for f in l:
        if f["nombre"] not in D.CARGA:
            out[nombre_mod(f["nombre"])] = (f["nombre"], 0, f["datos"])
    restos = b"".join(d[a:a + n] for a, n in huecos(d))
    for i in range(0, len(restos), TROZO_RESTOS):                # un listado no pasa de 64 KB
        out["restos%d" % (i // TROZO_RESTOS + 1)] = ("#restos", 0, restos[i:i + TROZO_RESTOS])
    return out


TROZO_RESTOS = 0xC000


TABLA_N = {}


def lee_entradas(ruta):
    ents, saltos, ajenos, desp, tablas = [], {}, set(), set(), set()
    TABLA_N.clear()
    if not os.path.exists(ruta):
        return ents, saltos, ajenos, desp, tablas
    for ln in open(ruta, encoding="utf-8"):
        ln = ln.split("#")[0].strip()
        if not ln:
            continue
        p = ln.split()
        if p[0].lower() == "!skip":
            saltos[int(p[1], 0)] = int(p[2], 0)
        elif p[0].lower() == "!ajeno":
            ajenos.add(int(p[1], 0))
        elif p[0].lower() == "!despachador":
            desp.add(int(p[1], 0))
        elif p[0].lower() == "!tabla_n":
            TABLA_N[int(p[1], 0)] = int(p[2], 0)   # el call de esa direccion lleva una tabla de N entradas
        elif p[0].lower() == "!tabla":
            tablas.add(int(p[1], 0))   # tras un call a ella, una tabla de destinos pegada (pop hl / jp (hl))
        elif p[0].lower() == "!sin_extra":
            pass
        elif p[0].lower() == "!codigo_hl":
            desp.add(-int(p[1], 0))
        else:
            ents.append(int(p[0], 0))
    return ents, saltos, ajenos, desp, tablas


def sin_extras(ruta):
    """!sin_extra ADDR: las llamadas de otros modulos a ADDR no son para este (otro fichero en la misma direccion)."""
    out = set()
    if os.path.exists(ruta):
        for ln in open(ruta, encoding="utf-8"):
            p = ln.split("#")[0].split()
            if len(p) >= 2 and p[0].lower() == "!sin_extra":
                out.add(int(p[1], 0))
    return out


def lee_nocode(ruta):
    out = []
    if os.path.exists(ruta):
        for ln in open(ruta, encoding="utf-8"):
            ln = ln.split("#")[0].strip()
            if ln:
                a, b = ln.split()[:2]
                out.append((int(a, 0), int(b, 0)))
    return out


def tabla_inicial(datos, org, salta):
    """Los jp seguidos del principio (la tabla de saltos del modulo)."""
    if datos[0] == 0xEB and org == 0xC000:       # un sector de arranque: salto y los datos del disco; entra en 0xC01E
        return [org + 0x1E]
    out, i = [org + salta], salta
    while i + 2 < len(datos) and datos[i] == 0xC3:
        out.append(org + i)
        i += 3
    return out


def traza(m, fichero, org, datos, extra):
    src = os.path.join(RAIZ, "src")
    ents, saltos, ajenos, desp, tablas = lee_entradas(os.path.join(src, m + ".entries"))
    nocode = lee_nocode(os.path.join(src, m + ".nocode"))
    salta = 7 if D.cabecera(datos) else 0
    nocode = ([(org, org + 7)] if salta else []) + nocode
    vivo = os.path.join(src, m + ".vivo")
    ejec = [int(x, 16) for x in open(vivo, encoding="utf-8").read().split()] if os.path.exists(vivo) else []
    t = Z.Tracer(datos, org, nocode=nocode, saltos=saltos, ajenos=ajenos, ejecutado=ejec, tablas=tablas, tabla_n=dict(TABLA_N),
                 despachadores={a for a in desp if a > 0}, codigo_hl={-a for a in desp if a < 0})
    inicial = [] if m.startswith("stg") else tabla_inicial(datos, org, salta)   # un STG empieza con datos
    t.trace(inicial + ents + sorted(extra))
    if ejec:
        t.trace(ejec, etiquetas=False)
    t.tablas_de_despachador()
    return t


# Lo que esta cargado mientras corre cada modulo (varios ficheros comparten direccion: BOOT, SF y MBSEC en
# 0x0100; el arranque, PSG y BSEC en 0xC000). Medido con tools/maquina.py (m.cargas).
VISIBLES = {
    "arranque": ["cargador"],                 # lee el sector 0x59E en 0xC200 y salta alli
    "cargador": [],                           # se copia a 0xC01F y corre alli (src/cargador.entries)
    "boot_com": ["psg_com", "sys_com"],       # carga PSG en 0xC000 y SYS en 0xD000 y salta a SYS
    "sf_com": ["psg_com", "sys_com"],
    "sys_com": ["sf_com"],                    # carga SF en 0x0100 y salta alli
    "psg_com": ["sf_com"],
    "bsec_com": ["boot_com"],                 # el arranque de una etapa: carga BOOT.COM y salta
    "mbsec_com": [],
    "stg8_com": ["sf_com", "psg_com", "sys_com"],
}


def de_quien(mods, desde, dst):
    """Los modulos donde cae dst llamado desde el modulo `desde` (el mismo si cae dentro)."""
    f, org, datos = mods[desde]
    if org <= dst < org + len(datos):
        return [desde]
    out = []
    for m in VISIBLES.get(desde, []):
        f2, o2, d2 = mods[m]
        if o2 <= dst < o2 + len(d2):
            out.append(m)
    return out


def main():
    args = sys.argv[1:]
    mods = modulos()
    dmods = datos_mods()
    if args and args[0] == "nombres":
        print(" ".join(list(mods) + list(dmods)))
        return
    if args and args[0] == "org":
        print(hex({**mods, **dmods}[args[1]][1]))
        return
    os.makedirs(os.path.join(RAIZ, "work"), exist_ok=True)
    extra = {m: set() for m in mods}
    sin_extra = {m: sin_extras(os.path.join(RAIZ, "src", m + ".entries")) for m in mods}
    while True:
        ts = {m: traza(m, *mods[m], extra[m]) for m in mods}
        nuevo = False
        fuera = {}
        for m, t in ts.items():
            for pc, dst in t.externos:
                quien = de_quien(mods, m, dst)
                if not quien:
                    fuera.setdefault(dst, []).append((m, pc))
                for q in quien:
                    # en una tabla de saltos ajena solo se entra por sus jp; lo demas, si es codigo de ese modulo
                    if dst not in extra[q] and dst not in ts[q].entries and dst not in sin_extra[q]:
                        extra[q].add(dst)
                        nuevo = True
        if not nuevo:
            break
    for m, t in ts.items():
        f, org, datos = mods[m]
        open(os.path.join(RAIZ, "work", m + ".bin"), "wb").write(datos)
        r = t.report()
        with open(os.path.join(RAIZ, "work", m + ".trace.json"), "w") as fo:
            json.dump(dict(report=r, entries=sorted(t.entries), blind=[[hex(a), k] for a, k in t.blind],
                           params=[[a, b] for a, b in t.params], externos=[[a, b] for a, b in t.externos],
                           tablas=[[s, d] for s, d in t.tablas_leidas],
                           blocks=[[k, a, b] for k, a, b in t.blocks()]), fo, indent=1)
        if not args:
            print("%-14s org %04X  %5d B  codigo %5.1f %%  ciegos %d" % (
                m, org, len(datos), 100 * r["coverage"], r["blind_jumps"]))
    for m, (f, org, datos) in dmods.items():
        open(os.path.join(RAIZ, "work", m + ".bin"), "wb").write(datos)
        with open(os.path.join(RAIZ, "work", m + ".trace.json"), "w") as fo:
            json.dump(dict(report=dict(code_bytes=0, data_bytes=len(datos), coverage=0, instructions=0, labels=0,
                                       blind_jumps=0),
                           entries=[], blind=[], params=[], externos=[], tablas=[],
                           blocks=[["d", org, org + len(datos)]]), fo)
    if args and args[0] == "externos":
        for dst in sorted(fuera):
            print("%04X  %s" % (dst, " ".join("%s:%04X" % x for x in fuera[dst][:6])))


if __name__ == "__main__":
    main()
