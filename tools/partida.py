"""Los cuatro programas en el emulador: arrancarlos, empezar a jugar y poner lo que haga falta en la memoria."""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
SRC = os.path.join(os.path.dirname(AQUI), "src")
sys.path.insert(0, AQUI)
from maquina import Maquina  # noqa: E402

# como se llama aqui: lo que dice src/variables_<programa>.txt
QUE = dict(modo="la portada (0) o el juego (1)", zona="la zona del nivel", energia="la energia", objetos="los objetos cogidos", puntos="los puntos", record="el record", arma="el arma del heroe", heroe="la ficha del heroe",
           demas="las fichas de los demas", ventana_x="X de la ventana", ventana_y="Y de la ventana", azar="la semilla del azar", tope="tope por la izquierda: ya no se vuelve atras", cuadros="cuadros que han pasado", armas="las fichas de las armas que vuelan", color="cuantas lineas de abajo van a oscuras, en caracteres")
MARCA = 0x0080                                                # donde se busca AIGOR
FICHA = 0x18
BASE = {}


def nombres(p, que="L"):
    """{nombre: direccion} de src/<p>.mano"""
    with open(os.path.join(SRC, p + ".mano"), encoding="utf-8") as f:
        return {x.split(" ")[3 if x[0] == "D" else 2].strip(): int(x.split(" ")[1], 16) for x in f if x[0] == que}


def variables(p):
    with open(os.path.join(SRC, "variables_%s.txt" % p), encoding="utf-8") as f:
        d = {x[5:].strip(): int(x[:4], 16) for x in f if x.strip()}
    return {k: d[v] for k, v in QUE.items() if v in d}


VAR = {p: variables(p) for p in ("fase_1", "fase_2", "fase_3")}


def cuadros(g, n):
    for _ in range(n):
        g.un_cuadro()


def w(g, a):
    return g.mem[a] | g.mem[a + 1] << 8


def pon2(g, a, v):
    g.mem[a], g.mem[a + 1] = v & 255, v >> 8 & 255


def toca(g, *t, n=6):
    g.pulsa(*t)
    cuadros(g, n)
    g.pulsa()
    cuadros(g, 10)


def hasta(g, f, tope=6000):
    for k in range(tope):
        if f(g):
            return k
        g.un_cuadro()
    raise RuntimeError("no llega")


def _en(nombre, monta):
    if BASE.get("nombre") != nombre:                          # solo hay una maquina a la vez
        g = monta()
        BASE.clear()
        BASE.update(nombre=nombre, g=g, estado=g.guarda())
    g = BASE["g"].vuelve(BASE["estado"])
    g.pulsa()
    return g


def portada(p):
    def f():
        g = Maquina().carga(programa=p)
        cuadros(g, 100)
        return g
    return _en("portada " + p, f)


def empieza(g, p):
    toca(g, "espacio")
    hasta(g, lambda q: q.mem[VAR[p]["modo"]] == 1, 400)
    cuadros(g, 60)


def jugando(p):
    def f():
        g = Maquina().carga(programa=p)
        cuadros(g, 100)
        empieza(g, p)
        return g
    return _en("jugando " + p, f)


def fichas(g, p):
    """[(direccion, tipo, postura, Y, X)] de las que estan en uso, el heroe la primera"""
    a, r = VAR[p]["heroe"], []
    for k in range(17):
        f = a + FICHA * k
        if g.mem[f] & 0x80 and g.mem[f] != 0xFF:
            r.append((f, g.mem[f + 5], g.mem[f + 4], w(g, f + 7), w(g, f + 9)))
    return r


def lleva_al_heroe(g, p, x, y=None):
    """Lo pone en otro sitio del nivel, y la ventana con el"""
    v = VAR[p]
    pon2(g, v["heroe"] + 9, x)
    if y is not None:
        pon2(g, v["heroe"] + 7, y)
    pon2(g, v["ventana_x"], max(0, x - 112) & ~7)


def sana(g, p):
    g.mem[VAR[p]["energia"]] = 0x30
