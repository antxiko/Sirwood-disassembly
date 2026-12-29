#!/usr/bin/env python3
"""Las dos caras de la cinta (dos TSX), en las dos direcciones. Cada cara lleva dos programas seguidos, cada uno con su cargador y su pantalla.

  prepara   de cada cara a los binarios que se desensamblan, cada uno en la direccion donde se ejecuta:
              cargador_X.raw  0xD000-0xD400: los BIN; entre ellos cambian unos bytes
              pantalla.raw    0x8000-0xAFFF: la pantalla de carga, la misma en los cuatro
              demo.raw, fase_1.raw, fase_2.raw, fase_3.raw   0x0100-0xA7FF: los cuatro programas
  monta     de lo ensamblado (work/monta/*.bin) y src/cinta_*.json a las dos caras enteras, y mira que su sha256 es el de las originales
"""
import hashlib
import json
import os
import struct
import sys

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
W = os.path.join(RAIZ, "work")
SHA = {"a": "d72097d7344d5262bc5fdfa5a1c28889b55c672fcf5a0514769f4600e60ba497", "b": "13fb2d0c400beea00d7dcde03ad410e8ebc6d037300d503257f7b476aac7867d"}
# de cada programa: su cara, su primer bloque en el TSX y el nombre que lleva en la cinta
PROGRAMAS = {"demo": ("a", 4, b"demo  "), "fase_1": ("a", 9, b"fas1  "), "fase_2": ("b", 4, b"fas2  "), "fase_3": ("b", 10, b"fas3  ")}
BIN = struct.pack("<HHH", 0xD000, 0xD400, 0xD000)
CORTE = 0x3F00


def lee(*r):
    with open(os.path.join(*r), "rb") as f:
        return f.read()


def bloques(programa="demo"):
    """{numero de bloque del TSX: datos} de ese programa"""
    c, n, _x = PROGRAMAS[programa]
    return {k: lee(W, "cinta_" + c, "block%02d.raw" % k) for k in range(n, n + 5)}


def prepara():
    pantalla = None
    for p, (_c, n, nombre) in PROGRAMAS.items():
        b = bloques(p)
        assert b[n] == b"\xD0" * 10 + nombre and b[n + 1][:6] == BIN and [len(b[k]) for k in range(n + 1, n + 5)] == [1031, 0x3000, CORTE, 0x6800]
        assert pantalla in (None, b[n + 2])
        pantalla = b[n + 2]
        for m, d in (("cargador_" + p, b[n + 1][6:]), ("pantalla", pantalla), (p, b[n + 3] + b[n + 4])):
            with open(os.path.join(W, m + ".raw"), "wb") as f:
                f.write(d)


def monta(d, c):
    datos = {}
    for p, (cara, n, nombre) in PROGRAMAS.items():
        if cara == c:
            q = lee(d, p + ".bin")
            datos.update({n: b"\xD0" * 10 + nombre, n + 1: BIN + lee(d, "cargador_%s.bin" % p), n + 2: lee(W, "pantalla.raw"), n + 3: q[:CORTE], n + 4: q[CORTE:]})
    with open(os.path.join(RAIZ, "src", "cinta_%s.json" % c), encoding="utf-8") as f:
        man = json.load(f)
    out = bytearray(b"ZXTape!\x1a" + bytes(man["version"]))
    for n, b in enumerate(man["blocks"]):
        head, pay = bytes.fromhex(b["head"]), datos.get(n, b"")
        out.append(b["id"])
        if b["id"] == 0x4B:
            out += struct.pack("<I", len(head) + len(pay))
        out += head + pay
    return bytes(out)


def main():
    if sys.argv[1] == "prepara":
        prepara()
        return 0
    mal = 0
    for c in "ab":
        t = monta(sys.argv[2], c)
        h = hashlib.sha256(t).hexdigest()
        print("  cara %s: %d bytes  %s  %s" % (c.upper(), len(t), h, "IDENTICA a la original" if h == SHA[c] else "DISTINTA"))
        mal += h != SHA[c]
    return mal


if __name__ == "__main__":
    sys.exit(main())
