#!/usr/bin/env python3
"""El disco de Barunba (Namcot, 1990, MSX2): un disquete de 720 KB con FAT12 y 97 ficheros, SIN MSX-DOS.

  sector 0          el arranque: con el acarreo puesto (la ROM del disco ya ha dejado la RAM en las cuatro
                    paginas) lee el sector 0x59E en 0xC200 y salta alli
  sectores 1-6      las dos FAT (3 sectores cada una)
  sectores 7-13     el directorio: 112 entradas
  sectores 14-1439  los ficheros (cluster de 2 sectores) y lo libre; el sector 0x59E, fuera de todo fichero,
                    es el cargador: busca BOOT.COM por FCB, lo pone en 0x0100 y salta alli

Cada modulo de codigo: (fichero, org).
"""
import hashlib
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import fat  # noqa: E402

RAIZ = os.path.join(AQUI, "..")
DSK = os.path.join(RAIZ, "disk", "barunba.dsk")
SHA1 = "2a86772d933bf6f073cc9002ccfc7ed8507036a2"
SECTOR = 512

# fichero: org (donde lo pone COMMAND.COM; los de cabecera, el inicio de la cabecera)
CARGA = {
    "BOOT.COM": 0x0100,      # el cargador del sector 0x59E
    "SF.COM": 0x0100,        # BOOT.COM, encima de si mismo (desde 0xD192, ya copiado)
    "SYS.COM": 0xD000,       # BOOT.COM
    "PSG.COM": 0xC000,       # BOOT.COM: el motor de sonido
    "MBSEC.COM": 0x0100,     # herramienta de desarrollo: escribe BSEC.COM en el sector 0 (no la carga nadie)
    "BSEC.COM": 0xC000,      # el otro sector de arranque, sin cargador aparte (no lo carga nadie: es el de [a3])
    "STG8.COM": 0x7000,      # SF 0x1842 (guion del final): datos, y 7 rutinas Z80 que llaman sus guiones con JUMP
}
CARGADOR = 0x59E             # el sector del cargador, fuera de todo fichero


def disco():
    with open(DSK, "rb") as f:
        return f.read()


def ficheros(d=None):
    """{NOMBRE: datos} del directorio."""
    d = d or disco()
    return {f["nombre"]: f["datos"] for f in fat.ficheros(d)[1]}


def cabecera(datos):
    """(inicio, fin, ejecucion) si el fichero lleva la cabecera de BLOAD, o None."""
    if len(datos) >= 7 and datos[0] == 0xFE:
        i, f, e = (datos[1] | datos[2] << 8, datos[3] | datos[4] << 8, datos[5] | datos[6] << 8)
        if f - i in (len(datos) - 7, len(datos) - 8):     # Hertz pone el fin uno pasado (MAIN, WLD?)
            return i, f, e
    return None


def sha1():
    return hashlib.sha1(disco()).hexdigest()
