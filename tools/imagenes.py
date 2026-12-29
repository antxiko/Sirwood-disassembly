#!/usr/bin/env python3
"""Las imagenes de la web: los mapas, las capas, el fondo del cuento, los personajes y el marcador.

Los personajes salen de los datos de la cinta (tools/formatos.py). Los mapas los pinta el propio juego en nuestro emulador, sin fichas y sin letrero, de
pantalla en pantalla, y aqui se pegan.
Uso: imagenes.py carpeta
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import formatos as F  # noqa: E402
import partida as P  # noqa: E402
from vdp import PALETA  # noqa: E402
from PIL import Image, ImageDraw  # noqa: E402

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
C = [tuple(c) for c in PALETA]
FONDO = (70, 95, 75)
TIPOS = {"demo": (0x7471, 21), "fase_1": (0x50FC, 31), "fase_2": (0x452A, 30), "fase_3": (0x4766, 29)}
COLORES = {"demo": 0x765B, "fase_1": 0x5334, "fase_2": 0x4736, "fase_3": 0x4984}
# de cada fase: el ancho de cada nivel, y la altura de la ventana
NIVELES = {"fase_1": ([0x19F0], 144), "fase_2": ([0x1558], 0), "fase_3": ([0x06F8, 0x06C8, 0x0708], 0)}
LISTAS = {"fase_1": [0x53D8 + 3 * i for i in range(5)], "fase_2": [0x47D4 + 3 * i for i in range(5)], "fase_3": [0x4A20 + 10 * i for i in range(3)]}
LLEVAN = {"fase_1": 0x53FB, "fase_2": 0x47E3, "fase_3": 0x4A3E}
TRAMPILLAS = {("fase_3", 1): (304, 880), ("fase_3", 2): (824, 992)}
FICHEROS = [("mapa_1", "fase_1", 0), ("mapa_2", "fase_2", 0), ("mapa_3_1", "fase_3", 0), ("mapa_3_2", "fase_3", 1), ("mapa_3_3", "fase_3", 2)]


def crudo(p):
    with open(os.path.join(RAIZ, "work", p + ".raw"), "rb") as f:
        return bytes(0x100) + f.read()


def bitmap(pt, co, an, al):
    """Puntos por caracteres (ocho lineas seguidas) o por lineas, y un color por caracter"""
    im = Image.new("RGB", (an * 8, al * 8))
    px = im.load()
    for y in range(al * 8):
        for x in range(an * 8):
            c = co[y // 8 * an + x // 8]
            px[x, y] = C[(c >> 4 if pt[y * an + (x >> 3)] >> 7 - (x & 7) & 1 else c & 15) or 1]
    return im


def de_vram(v):
    """La pantalla de carga: seis mil puntos por caracteres y seis mil colores"""
    im = Image.new("RGB", (256, 192))
    px = im.load()
    for a in range(6144):
        c, b = v[6144 + a], v[a]
        for i in range(8):
            px[(a >> 3 & 31) * 8 + i, (a >> 8) * 8 + (a & 7)] = C[(c >> 4 if b >> 7 - i & 1 else c & 15) or 1]
    return im


def foto(g):
    im = Image.new("RGB", (256, 192))
    im.putdata([C[c or 1] for c in bytes(g.cuadro)])
    return im


def _preparada(p, nivel=0):
    """Jugando, sin letrero, sin fichas y sin mover a nadie"""
    N, v = P.nombres(p), P.VAR[p]
    g = P.portada(p)
    g.mem[N["pinta_el_letrero"]] = 0xC9                       # antes de empezar: el techo del castillo solo se pinta una vez
    P.empieza(g, p)
    g.hasta_pc(N["una_imagen"])
    if p == "fase_3":
        g.mem[v["zona"]] = nivel
        g.llama(N["entra_en_la_zona"])
    for n in ("pinta_el_letrero", "mueve_a_todos", "mueve_la_ventana_2", "mira_la_lista", "pinta_las_fichas"):
        if n in N:
            g.mem[N[n]] = 0xC9
    g.mem[N["mueve_la_ventana"]:N["mueve_la_ventana"] + 3] = bytes([0xC3, N["pinta_la_escena"] & 255, N["pinta_la_escena"] >> 8])
    return g, N, v


def capas(g, p, cuales):
    """Deja solo esas capas: las llamadas a pinta_capa de las otras se cambian por NOP (o por un RET, si es la ultima)"""
    N = P.nombres(p)
    a, t, orden = N["pinta_la_escena"], N["pinta_capa"], {"fase_1": (0, 1, 3, 2), "fase_2": (0, 1), "fase_3": (0, 1, 2)}[p]
    k = 0
    while k < len(orden):
        if g.mem[a + 1] == t & 255 and g.mem[a + 2] == t >> 8 and g.mem[a] in (0xCD, 0xC3):
            if orden[k] not in cuales:
                g.mem[a:a + 3] = b"\0\0\0" if g.mem[a] == 0xCD else b"\xC9\0\0"
            k += 1
            a += 3
        else:
            a += 1


def ventana(g, v, x, y):
    P.pon2(g, v["ventana_x"], x)
    P.pon2(g, v["ventana_y"], y)
    for _ in range(3):
        g.hasta_pc(P_UNA[0])
        g.un_cuadro()
    P.cuadros(g, 2)
    return foto(g).crop((0, 0, 256, 144))


P_UNA = [0]


def mapa(p, nivel=0, cuales=None):
    g, N, v = _preparada(p, nivel)
    P_UNA[0] = N["una_imagen"]
    capas(g, p, cuales or {"fase_1": (0, 1, 3), "fase_2": (0, 1), "fase_3": (0, 1)}[p])
    an, y = NIVELES[p][0][nivel], NIVELES[p][1]
    im = Image.new("RGB", (an, 144))
    for x in [*range(0, an - 256, 256), (an - 256) & ~7]:
        im.paste(ventana(g, v, x, y), (x, 0))
        if p == "fase_2":                                     # lo oscuro del fondo sube o baja segun donde este el heroe
            for a, b, c in colores():
                if a < x + 256 and b > x:
                    g.mem[P.variables(p)["color"]] = c
                    q = ventana(g, v, x, y)
                    i, j = max(a - x, 0), min(b - x, 256)
                    im.paste(q.crop((i, 0, j, 144)), (x + i, 0))
    return im


def colores():
    """[(desde, hasta, cuantas lineas de abajo van a oscuras)] de la cueva"""
    m = crudo("fase_2")
    T = [(m[a] | m[a + 1] << 8, m[a + 4]) for a in range(0x75C4, 0x75DD, 5)]
    return [(a, b, c) for (a, c), (b, _c) in zip(T, T[1:] + [(0xFFFF, 0)])]


def lista(p, z):
    """[(tipo, lo que suelta, Y, X)] de una zona"""
    m = crudo(p)
    a = m[LISTAS[p][z]] | m[LISTAS[p][z] + 1] << 8
    out = []
    while m[a] != 0xFF:
        out.append((a, m[a], m[a + 1], m[a + 2] | m[a + 3] << 8, m[a + 4] | m[a + 5] << 8))
        a += 6
    return out


def objetos(p):
    """Las seis fichas que llevan un objeto: {direccion: numero}"""
    m = crudo(p)
    return {m[LLEVAN[p] + 2 * k] | m[LLEVAN[p] + 2 * k + 1] << 8: k + 1 for k in range(6)}


def marca(d, x, y, t, col):
    d.ellipse((x - 9, y - 9, x + 9, y + 9), fill=col, outline=(0, 0, 0))
    b = d.textbbox((0, 0), t)
    d.text((x - (b[0] + b[2]) / 2, y - (b[1] + b[3]) / 2), t, fill=(0, 0, 0))


def con_marcas(im, p, nivel):
    """En amarillo, quien suelta cada objeto; en verde, las armas, y cual es"""
    im = im.copy()
    d, ob = ImageDraw.Draw(im), objetos(p)
    y0 = NIVELES[p][1]
    for z in (range(5) if p != "fase_3" else [nivel]):
        for a, t, s, y, x in lista(p, z):
            yy = min(max(y - y0, 12), 130)
            if a in ob:
                marca(d, min(x + 12, im.width - 10), yy, str(ob[a]), (255, 220, 60))
            elif 4 <= s >> 4 <= 6 or t == 2:
                marca(d, min(x + 12, im.width - 10), yy, str(s >> 4 and (s >> 4) - 3 or 1), (120, 230, 120))
    for x in TRAMPILLAS.get((p, nivel), ()):
        marca(d, x + 8, 130, "T", (255, 110, 90))
    return im


def en_filas(im, ancho=832):
    n = -(-im.width // ancho)
    out = Image.new("RGB", (min(ancho, im.width), n * 150 - 6), (20, 20, 20))
    for k in range(n):
        out.paste(im.crop((k * ancho, 0, min(im.width, k * ancho + ancho), 144)), (0, 150 * k))
    return out


def figuras(p, que, s=3, por_fila=8):
    """que: [(tipo, posturas)]. Tinta y papel como los pinta el juego; si el dibujo lleva colores, esos"""
    f, m = F.Programa(p, *TIPOS[p]), crudo(p)
    ims = []
    for t, cu in que:
        ps, base = f.posturas(t), m[COLORES[p] + t]
        for k in cu:
            col = {}
            g = f.figura(ps[k], col)
            x0, y0 = min(x for _y, x in g), min(y for y, _x in g)
            im = Image.new("RGB", (max(x for _y, x in g) - x0 + 1, max(y for y, _x in g) - y0 + 1), FONDO)
            for (y, x), v in g.items():
                c = col.get((y, x))
                im.putpixel((x - x0, y - y0), C[((c or base) & 15 or 1) if v and c is None else ((c >> 4 if v else c & 15) or 1) if c is not None else 1 if v else ((base >> 4) or 10)])
            ims.append(im)
    filas = [ims[i:i + por_fila] for i in range(0, len(ims), por_fila)]
    an = max(sum(i.width + 6 for i in r) for r in filas) + 6
    al = sum(max(i.height for i in r) + 6 for r in filas) + 6
    out, y = Image.new("RGB", (an, al), FONDO), 6
    for r in filas:
        h, x = max(i.height for i in r), 6
        for i in r:
            out.paste(i, (x, y + h - i.height))
            x += i.width + 6
        y += h + 6
    return out.resize((an * s, al * s), 0)


def marcador(p, bien=False):
    """Con los seis objetos cogidos. bien: con los colores que faltan (los de las versiones "f FX")"""
    g, N = P.jugando(p), P.nombres(p)
    g.hasta_pc(N["una_imagen"])
    g.mem[P.VAR[p]["objetos"]] = 0
    if bien:
        m = P.nombres(p, "D")["marcador_colores"]
        for f, c in ((2, 0x71), (3, 0x81)):
            for col in (22, 23, 25, 26, 28, 29):
                g.mem[m + 32 * f + col] = c
        g.llama(N["pinta_el_marcador"])
    for _ in range(6):
        g.llama(N["pinta_el_objeto"])
    v = bytes(g.vram[:0x3800])
    im = Image.new("RGB", (256, 48))
    for f in range(6):
        for c in range(32):
            n = 0x1000 + (f + 2) * 256 + 8 * c
            for y in range(8):
                for x in range(8):
                    k = v[0x2000 + n + y]
                    im.putpixel((c * 8 + x, f * 8 + y), C[(k >> 4 if v[n + y] >> 7 - x & 1 else k & 15) or 1])
    return im.resize((768, 144), 0)


def solo_capa(k):
    """Una capa del bosque, en el primer puente; con k None, las cuatro"""
    g, N, v = _preparada("fase_1")
    P_UNA[0] = N["una_imagen"]
    if k is not None:
        capas(g, "fase_1", (k,))
    return ventana(g, v, 2368, 144)


FIGURAS = {
    "fig_heroe": ("fase_1", [(0, (0, 1, 2, 3, 8, 9, 12, 13))]), "fig_cosas": ("fase_1", [(25, (0,)), (17, (0, 1)), (19, (0, 1)), (2, (0,))]), "fig_armas_2": ("fase_2", [(9, (0,)), (2, (0,)), (1, (0, 2))]),
    "fig_armas_3": ("fase_3", [(9, (0,)), (2, (0, 1)), (1, (0, 2))]), "fig_lobo": ("fase_1", [(12, (0, 1, 2, 3, 18))]), "fig_orangutan": ("fase_1", [(15, (0, 1, 9, 10)), (16, (0,))]),
    "fig_tucan": ("fase_1", [(21, (0, 1, 2)), (23, (0, 1))]), "fig_dinosaurio": ("fase_2", [(11, (0, 1, 2, 3))]), "fig_bomba": ("fase_2", [(13, (0,)), (14, (0, 1, 2, 3)), (15, (0, 1))]), "fig_topo": ("fase_2", [(21, (0, 1, 2, 3))]),
    "fig_bicho": ("fase_2", [(23, (0, 1, 2))]), "fig_jefe_2": ("fase_2", [(24, (0, 1))]), "fig_perro": ("fase_3", [(11, (0, 1, 4))]), "fig_ogro": ("fase_3", [(13, (0, 1, 4))]), "fig_duende": ("fase_3", [(17, (0, 1, 8, 9, 16)), (12, (0,))]),
    "fig_arquero": ("fase_3", [(21, (0, 1, 8)), (22, (0,))]), "fig_caballero": ("fase_3", [(25, (0, 1))]), "fig_mago": ("fase_3", [(19, (0, 1, 4)), (26, (0, 1, 2, 3))]),
    "fig_montana": ("demo", [(1, (0, 1))]), "fig_enanos": ("demo", [(5, (0,)), (6, (0,)), (7, (0,)), (9, (0,)), (10, (0,)), (14, (0,)), (4, (0,))]), "fig_cuento": ("demo", [(16, (0, 1)), (18, (0, 1)), (20, (0,)), (13, (0,)), (15, (8,))]),
    "fig_piensa": ("demo", [(19, (8, 9, 10, 11, 12))])}


def main(d):
    os.makedirs(d, exist_ok=True)

    def sale(n, im):
        im.save(os.path.join(d, n + ".png"), optimize=True)
        print("%-22s %d x %d" % (n, im.width, im.height), flush=True)
    with open(os.path.join(RAIZ, "work", "pantalla.raw"), "rb") as f:
        sale("pantalla_carga", de_vram(f.read()).resize((512, 384), 0))
    m = crudo("demo")
    sale("fondo_cuento", bitmap(m[0x15CB:0x2DCB], m[0x2DCB:0x30CB], 32, 24).resize((768, 576), 0))
    f = F.Programa("demo", *TIPOS["demo"])
    col = {}
    g = f.figura(f.posturas(19)[17], col)
    x0, y0 = min(x for _y, x in g), min(y for y, _x in g)
    im = Image.new("RGB", (max(x for _y, x in g) - x0 + 1, max(y for y, _x in g) - y0 + 1))
    for (y, x), v in g.items():
        im.putpixel((x - x0, y - y0), C[(col[y, x] >> 4 if v else col[y, x] & 15) or 1])
    sale("logo", im.resize((im.width * 3, im.height * 3), 0))
    for n, (p, q) in FIGURAS.items():
        sale(n, figuras(p, q))
    for k, p in enumerate(("fase_1", "fase_2", "fase_3"), 1):
        a, b = marcador(p), marcador(p, True)
        im = Image.new("RGB", (768, 294), (255, 255, 255))
        im.paste(a, (0, 0))
        im.paste(b, (0, 150))
        sale("marcador_%d" % k, im)
    im = Image.new("RGB", (2 * 262 - 6, 3 * 150 - 6), (255, 255, 255))
    for i, k in enumerate((0, 1, 3, 2, None)):
        im.paste(solo_capa(k), (262 * (i % 2), 150 * (i // 2)))
    sale("capas", im.resize((im.width * 3 // 2, im.height * 3 // 2), Image.LANCZOS))
    for n, p, z in FICHEROS:
        im = con_marcas(mapa(p, z), p, z)
        q = en_filas(im, 904 if p == "fase_3" else 832)
        sale(n, q)
        sale(n + "_peq", q.resize((q.width * 3 // 4, q.height * 3 // 4), Image.LANCZOS))


if __name__ == "__main__":
    main(sys.argv[1])
