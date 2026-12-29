#!/usr/bin/env python3
"""Los GIF: el juego ejecutado (tools/maquina.py) y las imagenes que pinta el haz, a su ritmo (50 cuadros por segundo).

En algunas se escribe antes en la memoria para no esperar. TOCADO dice que.
Uso: escenas.py carpeta [escena ...]
"""
import os
import sys

import numpy as np

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import pantalla  # noqa: E402
import partida as P  # noqa: E402


class Camara:
    def __init__(self, g, borde=0):
        self.g, self.im, self.t, self.k, self.borde = g, [], [], 0, borde   # borde: puntos de borde que se ven alrededor

    def foto(self):
        i = np.frombuffer(bytes(self.g.cuadro), np.uint8).reshape(192, 256)
        if self.borde:
            i = np.pad(i, self.borde, constant_values=self.g.vr[7] & 15 or 1)
        if not self.im or (i != self.im[-1]).any():
            self.im.append(i.copy())
            self.t.append(self.k)
        self.k += 1

    def cuadros(self, n):
        for _ in range(n):
            self.g.un_cuadro()
            self.foto()

    def hasta(self, *pcs, tope=20000):
        """Hasta que el juego pase por una de esas direcciones."""
        for _ in range(tope):
            r = self.g.un_cuadro(*pcs)
            if r is not None and r in pcs:
                return r
            self.foto()
        raise RuntimeError("no llega a " + " ".join("%04X" % p for p in pcs))

    def guarda(self, ruta, escala=2, cola=1.0):
        """El GIF cuenta en centesimas y un cuadro son dos."""
        t = [2 * k for k in self.t] + [2 * self.k + int(100 * cola)]
        ims = [pantalla.a_imagen(i, escala) for i in self.im]
        ims[0].save(ruta, save_all=True, append_images=ims[1:], duration=[10 * (b - a) for a, b in zip(t, t[1:])], loop=0, disposal=1, optimize=False)
        print("%-26s %5d imagenes %6.1f s %6d KB" % (os.path.basename(ruta), len(ims), t[-1] / 100, os.path.getsize(ruta) // 1024), flush=True)



def pone(p, x=None, y=None, nivel=None, **que):
    """Esa fase, con el heroe en ese sitio y eso escrito en la memoria"""
    def f():
        g, v, N = P.jugando(p), P.VAR[p], P.nombres(p)
        g.hasta_pc(N["una_imagen"])
        if nivel is not None:
            g.mem[v["zona"]] = g.mem[v["zona"] + 1] = nivel
            g.llama(N["entra_en_la_zona"])
        if x is not None:
            P.lleva_al_heroe(g, p, x, y)
        for k, w in que.items():
            g.mem[v[k]] = w
        P.cuadros(g, 30)
        return g, p
    return f


def juega(monta, *pasos, sano=True):
    """pasos: (teclas, cuadros). sano: la energia, siempre llena"""
    def f(ruta):
        g, p = monta()
        c = Camara(g)
        for t, n in pasos:
            g.pulsa(*t.split())
            for _ in range(n):
                g.un_cuadro()
                c.foto()
                if sano:
                    P.sana(g, p)
        g.pulsa()
        c.guarda(ruta)
    return f


def portada(p, espera, n):
    def f(ruta):
        g = P.portada(p)
        P.cuadros(g, espera)
        c = Camara(g)
        c.cuadros(n)
        c.guarda(ruta)
    return f


def cuento(desde, n):
    def f(ruta):
        g = P.portada("demo")
        P.cuadros(g, desde)
        c = Camara(g)
        c.cuadros(n)
        c.guarda(ruta)
    return f


def final(objetos):
    """El mago, cuando solo le queda un golpe, y con esos objetos cogidos. Con cinco suelta el sexto: hay que ir a por el"""
    def f(ruta):
        g, p = pone("fase_3", 1576, nivel=2, arma=3)()
        N, v = P.nombres(p), P.VAR[p]
        g.mem[v["objetos"]] = objetos
        c = Camara(g)

        def pasa(n):
            for _ in range(n):
                g.un_cuadro()
                c.foto()
                P.sana(g, p)
        pasa(100)
        m = next(f[0] for f in P.fichas(g, p) if f[1] == 19)
        g.mem[m + 0x11] = 0x71                                # le queda un golpe, y lleva el objeto
        for _ in range(20):
            if g.mem[m + 5] != 19 or not g.mem[m] & 0x80:
                break
            g.hasta_pc(N["mueve_a_todos"])
            b = bytearray(24)                                 # un arma encima de el
            b[0], b[2], b[4], b[5], b[7:11] = 0x80, 2, 4, 1, g.mem[m + 7:m + 11]
            g.mem[v["armas"]:v["armas"] + 24] = bytes(b)
            pasa(20)
        for _ in range(60):
            o = [f for f in P.fichas(g, p) if f[1] == 9]
            if g.mem[v["objetos"]] != objetos or g.mem[v["heroe"] + 5]:
                break
            x = P.w(g, v["heroe"] + 9)
            g.pulsa(*(["derecha" if o[0][4] > x else "izquierda"] if o and abs(o[0][4] - x) > 8 else []))
            pasa(10)
        g.pulsa()
        pasa(1250)
        c.guarda(ruta)
    return f


ESCENAS = {
    "final_bueno": final(5),
    "final_malo": final(2),
    "portada_1": portada("fase_1", 0, 600),
    "serpiente": juega(pone("fase_1", 4960), ("", 700)),
    "cuento_1": cuento(0, 700),
    "cuento_2": cuento(3900, 2100),
    "cuento_3": cuento(6400, 1000),
    "cuento_4": cuento(9500, 900),
    "bosque": juega(pone("fase_1"), ("derecha", 260), ("espacio", 30), ("", 40), ("derecha", 200), ("arriba", 40), ("derecha", 120)),
    "lobo": juega(pone("fase_1", 560), ("", 700)),
    "orangutan": juega(pone("fase_1", 1980, 100), ("", 800)),
    "tucan": juega(pone("fase_1", 5250), ("", 700)),
    "jefe_1": juega(pone("fase_1", 6350, arma=1), ("", 500), ("espacio", 40), ("", 60), ("espacio", 40), ("", 200)),
    "level_over": juega(pone("fase_1", 6500, objetos=6), ("derecha", 700)),
    "dinosaurio": juega(pone("fase_2", 880), ("", 800)),
    "volador": juega(pone("fase_2", 1240), ("", 600)),
    "topo": juega(pone("fase_2", 2650), ("", 700)),
    "jefe_2": juega(pone("fase_2", 5040, arma=1), ("derecha", 500), ("espacio", 40), ("", 60), ("espacio", 40), ("", 160)),
    "perro": juega(pone("fase_3", 520, nivel=0), ("", 700)),
    "ogro": juega(pone("fase_3", 1360, nivel=0), ("", 700)),
    "armaduras": juega(pone("fase_3", 400, nivel=1), ("", 700)),
    "caballero": juega(pone("fase_3", 1050, nivel=2), ("", 700)),
    "mago": juega(pone("fase_3", 1580, nivel=2), ("", 700)),
}


def main(d, *cuales):
    os.makedirs(d, exist_ok=True)
    for n in cuales or ESCENAS:
        ESCENAS[n](os.path.join(d, n + ".gif"))


if __name__ == "__main__":
    main(*sys.argv[1:])
