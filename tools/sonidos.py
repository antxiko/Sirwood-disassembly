#!/usr/bin/env python3
"""La musica y los efectos de los cuatro programas: se ejecuta el motor de sonido del juego (la rutina "toca") una vez por interrupcion, a 50 Hz, se
apunta lo que escribe en el PSG y se sintetiza. Cada musica es una vuelta entera: hasta que el estado de los tres canales se repite, o hasta que acaba.

Uso: sonidos.py carpeta
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import partida as P  # noqa: E402

# fichero: el programa y sus partituras: las de las tres voces, o una de efecto
MUSICA = ("musica_voz_1", "musica_voz_3", "musica_voz_2")
SONIDOS = {"cuento": ("demo", MUSICA), "musica": ("fase_1", MUSICA), "musica_3": ("fase_3", MUSICA), "peligro": ("fase_1", ("peligro_voz_1", "peligro_voz_2", "peligro_voz_3")),
           "rayo": ("demo", ("sonido_rayo",)), "explosion": ("fase_1", ("sonido_explosion",)), "humo": ("fase_1", ("sonido_humo",)), "paso": ("fase_1", ("sonido_paso",)), "arma": ("fase_1", ("sonido_arma",)), "golpe": ("fase_1", ("sonido_golpe",)),
           "coger": ("fase_1", ("sonido_coger_1", "sonido_coger_2"))}


def graba(nombre, tope=50 * 400):
    """([escrituras de cada interrupcion], por cual vuelve a empezar o None)"""
    p, que = SONIDOS[nombre]
    L, D = P.nombres(p), P.nombres(p, "D")
    ini, fin = D["el_canal_a_de_la_musica"], D["el_canal_c_de_la_musica"] + 0x1A + 3 + 60
    g = P.portada(p)
    g.hasta_pc(L["mueve_a_todos"])
    g.z.iff = 0
    a = bytes(g.mem[:0xA800]).index(b"\xFB\xC9", L["pon_musica"])  # el EI del final: aqui las interrupciones las cuenta este guion
    g.mem[a] = 0
    calla = D["silencio" if p == "demo" else "partitura_vacia"]
    g.llama(L["pon_musica"], hl=calla, de=calla, bc=calla)
    for _ in range(5):
        g.llama(L["toca"])
    if len(que) == 3:
        g.llama(L["pon_musica"], hl=D[que[0]], de=D[que[1]], bc=D[que[2]])
    else:
        for q in que:
            g.llama(L["pon_efecto_libre"], hl=D[q])
    g.al_psg()
    out, vistos = [], {}
    for k in range(tope):
        e = bytes(g.mem[ini:fin])
        if e in vistos:
            n, a = k - vistos[e], vistos[e]
            while a and out[a - 1] == out[a - 1 + n]:         # lo que suena ya se repetia antes que el estado entero
                a -= 1
            return out[:a + n], a
        vistos[e] = k
        g.llama(L["toca"])
        out.append([(r, v) for _t, r, v in g.al_psg() if r < 14])
        if not any(g.mem[ini + 26 * c] & 0x80 for c in range(3)):
            return out, None
    raise RuntimeError("no acaba: " + nombre)


def main(d):
    import numpy as np
    from psg_sintesis import MUESTREO, a_mp3, desarrolla, sintetiza
    os.makedirs(d, exist_ok=True)
    for n in SONIDOS:
        cu, v = graba(n)
        todo, fundido = desarrolla(cu, v, hz=50, fundido=4.0)
        w = sintetiza(todo, hz=50, psg0={7: 0xB8})
        if len(w) < MUESTREO:
            w = np.concatenate([w, np.zeros(MUESTREO - len(w), np.int16)])
        a_mp3(w, os.path.join(d, n + ".mp3"), fundido, hz=50)
        print("%-16s %6.2f s, vuelve a %s, maximo %d, %d bytes" % (n, len(cu) / 50, v, abs(w).max(), os.path.getsize(os.path.join(d, n + ".mp3"))), flush=True)


if __name__ == "__main__":
    main(sys.argv[1])
