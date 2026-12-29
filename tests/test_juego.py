"""El juego ejecutado (tools/maquina.py): lo que dice la web, comprobado. Necesita numpy, PIL y la BIOS de un MSX1."""
import os
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import escenas as E  # noqa: E402
import partida as P  # noqa: E402

V = P.VAR


class Juego(unittest.TestCase):
    def test_1_sin_arma_no_se_dispara(self):
        """La primera fase empieza sin arma; las otras, con la primera"""
        self.assertEqual([P.jugando(p).mem[V[p]["arma"]] for p in V], [0, 1, 1])

    def _golpe(self, p, tipo, rutina, postura, toca=True):
        """(energia, puntos) que cambian al tocar esa cosa"""
        g, N, v = P.jugando(p), P.nombres(p), V[p]
        g.hasta_pc(N["una_imagen"])
        g.z.iff = 0
        g.mem[v["energia"]] = 0x20
        P.pon2(g, v["puntos"], 100)
        f = v["demas"]
        g.mem[f:f + 24] = bytes(24)
        g.mem[f], g.mem[f + 4], g.mem[f + 5] = 0x80, postura, tipo
        g.mem[f + 7:f + 11] = g.mem[v["heroe"] + 7:v["heroe"] + 11]
        g.llama(N[rutina], ix=f)
        return g.mem[v["energia"]] - 0x20, P.w(g, v["puntos"]) - 100

    def test_2_lo_que_se_coge(self):
        """El pergamino da 12 y 20 puntos; ya vuelto frasco, quita 8 y 40 puntos. Cada objeto da 8 de energia. El reloj de arena, vuelto frasco, quita 8"""
        self.assertEqual(self._golpe("fase_1", 17, "coge_la_cosa", 0), (12, 2))
        self.assertEqual(self._golpe("fase_1", 17, "coge_la_cosa", 1), (-8, -4))
        self.assertEqual(self._golpe("fase_1", 25, "coge_el_objeto", 0), (8, 1))
        self.assertEqual(self._golpe("fase_1", 19, "cosa_mala_o_explosion", 1), (-8, 0))

    def test_3_los_puntos_no_pasan_de_fase(self):
        """Se acaba la primera fase y en 0x0080 no hay nada"""
        g, v = P.jugando("fase_1"), V["fase_1"]
        g.mem[v["objetos"]] = 6
        P.pon2(g, v["puntos"], 123)
        P.lleva_al_heroe(g, "fase_1", 0x1990)
        P.hasta(g, lambda q: q.mem[v["modo"]] == 0, 3000)
        self.assertEqual(bytes(g.mem[P.MARCA:P.MARCA + 9]), bytes(9))

    def test_4_pero_se_buscan(self):
        """Con AIGOR en 0x0080, las otras dos fases empiezan con esos puntos y ese record"""
        from maquina import Maquina
        for p in ("fase_2", "fase_3"):
            g = Maquina()
            g.mem[P.MARCA:P.MARCA + 9] = b"AIGOR" + bytes([123, 0, 200, 0])
            g.carga(programa=p)
            P.cuadros(g, 100)
            P.empieza(g, p)
            self.assertEqual((P.w(g, V[p]["puntos"]), P.w(g, V[p]["record"])), (123, 200), p)

    def test_5_dos_finales(self):
        """Con cinco objetos el mago suelta el sexto, y al cogerlo sale el heroe bajo los rayos (postura 0); si se vence al mago con dos, sale el mago (postura 1)"""
        import tempfile
        d = tempfile.mkdtemp(dir=os.path.join(RAIZ, "work"))
        for n, pos in (("final_bueno", 0), ("final_malo", 1)):
            visto = []
            sana = P.sana

            def mira(g, p):
                visto.extend(f[2] for f in P.fichas(g, p) if f[1] == 28)
                sana(g, p)
            P.sana = mira
            try:
                E.ESCENAS[n](os.path.join(d, n + ".gif"))
            finally:
                P.sana = sana
            self.assertEqual(set(visto), {pos}, n)
            os.remove(os.path.join(d, n + ".gif"))
        os.rmdir(d)

    def test_6_el_arma_que_hace_falta(self):
        """A la serpiente solo le duele la tercera arma, y al del final de la primera fase, la segunda"""
        for rutina, cual in (("vida_del_volador", 2), ("vida_del_jefe", 1)):
            for a in range(3):
                g, N, v = P.jugando("fase_1"), P.nombres("fase_1"), V["fase_1"]
                g.hasta_pc(N["una_imagen"])
                g.z.iff = 0
                f, q = v["demas"], v["heroe"] + 24 * 13
                g.mem[f:f + 24], g.mem[q:q + 24] = bytes(24), bytes(24)
                g.mem[f], g.mem[f + 5], g.mem[f + 0x11], g.mem[f + 9], g.mem[f + 7] = 0x80, 8, 8, 200, 200
                g.mem[q], g.mem[q + 4], g.mem[q + 5], g.mem[q + 9], g.mem[q + 7] = 0x80, 2 * a, 1, 200, 200
                g.llama(N[rutina], ix=f)
                self.assertEqual(g.mem[f + 0x11], 7 if a == cual else 8, (rutina, a))

    def test_7_de_pie_sube_y_agachado_va_recta(self):
        """La segunda arma: seis lineas hacia arriba por imagen, o ninguna si se tira agachado"""
        r = []
        for abajo in (0, 1):
            g, N, v = P.jugando("fase_1"), P.nombres("fase_1"), V["fase_1"]
            g.mem[v["arma"]] = 2
            if abajo:
                g.pulsa("abajo")
                P.cuadros(g, 60)
                g.pulsa("abajo", "espacio")
            else:
                g.pulsa("espacio")
            P.hasta(g, lambda q: [f for f in P.fichas(q, "fase_1") if f[1] == 1], 400)
            P.cuadros(g, 20)
            f = [f for f in P.fichas(g, "fase_1") if f[1] == 1][0][0]
            r.append(g.mem[f + 0xC])
        g.pulsa()
        self.assertEqual(r, [0xFA, 0])

    def test_8_los_niveles_del_castillo(self):
        """Al final de un nivel se pasa al siguiente; las trampillas devuelven a uno de antes"""
        p, v = "fase_3", V["fase_3"]
        N = P.nombres(p)
        for nivel, x, lleva in ((0, 1560, 1), (1, 1640, 2), (1, 280, 0), (2, 800, 1), (2, 968, 0)):
            g = P.jugando(p)
            g.hasta_pc(N["una_imagen"])
            g.mem[v["zona"]] = g.mem[v["zona"] + 1] = nivel
            g.llama(N["entra_en_la_zona"])
            P.lleva_al_heroe(g, p, x)
            g.pulsa("derecha")
            for _ in range(60):
                g.hasta_pc(N["mueve_a_todos"])
                for f in P.fichas(g, p):
                    if f[1] == 13:                            # sin el ogro, que cierra el paso
                        g.mem[f[0]] = 0
                P.pon2(g, v["tope"], 0)
                P.sana(g, p)
                g.un_cuadro()
                if g.mem[v["zona"]] != nivel:
                    break
            g.pulsa()
            self.assertEqual(g.mem[v["zona"]], lleva, (nivel, x))

    def test_9_se_tacha_al_primero(self):
        """Al coger un objeto se tacha por orden, no a quien lo ha soltado: el sexto sigue llevando el suyo"""
        g, N = P.jugando("fase_1"), P.nombres("fase_1")
        g.hasta_pc(N["una_imagen"])
        fichas = [P.w(g, 0x53FB + 2 * k) + 1 for k in range(6)]
        self.assertEqual([g.mem[a] >> 4 for a in fichas], [7] * 6)
        g.llama(N["pinta_el_objeto"])
        self.assertEqual([g.mem[a] >> 4 for a in fichas], [0, 7, 7, 7, 7, 7])


if __name__ == "__main__":
    unittest.main()
