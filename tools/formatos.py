"""Los decorados, las figuras y los sitios de los cuatro programas, leidos de los datos de la cinta igual que los lee el codigo."""
import os

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))


def _s8(v):
    return v - 256 if v & 0x80 else v


class Programa:
    """tipos: su tabla de tipos; cuantos: los que hay; dibujos: la tabla de los del decorado; capas: donde estan las cuatro; ancho: el del nivel"""

    def __init__(self, nombre, tipos, cuantos, dibujos=0, mascaras=0, capas=0, ancho=0, fin=0):
        with open(os.path.join(RAIZ, "work", nombre + ".raw"), "rb") as f:
            self.m = bytes(0x100) + f.read()
        self.nombre, self.tipos, self.cuantos, self.dibujos, self.ancho = nombre, tipos, cuantos, dibujos, ancho
        self.mascaras = self.m[mascaras:mascaras + 4] if mascaras else b""
        self.capas = [self.w(self.w(capas) + 2 * k) for k in range(4)] if capas else []
        self.cortes = sorted({self.w(tipos + 8 * k + d) for k in range(cuantos) for d in (4, 6)} | {fin})

    def w(self, a):
        return self.m[a] | self.m[a + 1] << 8

    def _simple(self, d, rev, g, y0, x0, col):
        """Un dibujo: cuatro puntos por byte con mascara, u ocho sin ella; y sus colores, si los lleva"""
        m = self.m
        an, al, p, c = m[d] & 0x3F, m[d + 1] & 0x7F, d + 2, None
        if m[d] & 0x40:
            c, p = self.w(d + 2), d + 4
        for y in range(al):
            for x in range(4 * an):
                if m[d + 1] & 0x80:
                    v = m[p + y * (an // 2) + (x >> 3)] >> 7 - (x & 7) & 1
                else:
                    b = m[p + y * an + (x >> 2)]
                    tapa, tinta = b >> 7 - (x & 3) & 1, b >> 3 - (x & 3) & 1
                    if not tapa | tinta:
                        continue
                    v = tinta
                q = (y0 + y, x0 + (4 * an - 1 - x if rev else x))
                g[q] = v
                if col is not None and c is not None:
                    col[q] = m[c & 0x7FFF] if c >> 15 else m[c + y // 8 * ((an + 1) // 2) + (x >> 3)]

    def figura(self, z, col=None):
        """{(y, x): 1 tinta, 0 papel}; el bit 15 le da la vuelta. col: {(y, x): colores} de los que los llevan"""
        g, rev, d = {}, z >> 15, z & 0x7FFF
        if not self.m[d] & 0x80:
            self._simple(d, rev, g, 0, 0, col)
            return g
        q = self.w(d + 1)
        for _ in range(self.m[d] & 0x3F):
            p = self.w(q + 3)
            self._simple(p & 0x7FFF, (p >> 15) ^ rev, g, _s8(self.m[q]), _s8(self.m[q + 2] if rev else self.m[q + 1]), col)
            q += 5
        return g

    def posturas(self, t):
        a = self.w(self.tipos + 8 * t + 6)
        if not a:
            return []
        fin = min([x for x in self.cortes if x > a] + [a + 40])
        return [self.w(x) for x in range(a, fin, 2)]

    def trozos(self, capa, k):
        """[(dibujo, X, Y, ancho y alto en caracteres o None)] de esa capa cuando la ventana esta en la pantalla k"""
        a = self.w(self.capas[capa] + 2 * k)
        if not a:
            return []
        base, r = (k & self.mascaras[capa]) << 8, []
        for i in range(self.m[a]):
            e = self.w(a + 1 + 2 * i)
            x = self.m[e + 1] | (self.m[e + 2] & 0x7F) << 8
            r.append((self.m[e], x + base, 8 * self.m[e + 3], (self.m[e + 4], self.m[e + 5]) if self.m[e + 2] & 0x80 else None))
        return r

    def dibujo(self, n):
        z = self.w(self.dibujos + 2 * (n & 0x7F))
        col = {}
        g = self.figura(z, col)
        return g, col, (self.m[z & 0x7FFF] & 0x3F) * 4, self.m[(z & 0x7FFF) + 1] & 0x7F
