"""Lo que dicen los listados, comprobado sin ejecutar el juego. Sin numpy ni PIL."""
import glob
import hashlib
import json
import os
import re
import shutil
import sys
import tempfile
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import monta_cinta  # noqa: E402

ORG = {"cargador_demo": 0xD000, "cargador_fase_1": 0xD000, "cargador_fase_2": 0xD000, "cargador_fase_3": 0xD000, "demo": 0x0100, "fase_1": 0x0100, "fase_2": 0x0100, "fase_3": 0x0100}


def lee(*p):
    with open(os.path.join(RAIZ, *p), encoding="utf-8") as f:
        return f.read()


def crudo(m):
    with open(os.path.join(RAIZ, "work", m + ".raw"), "rb") as f:
        return f.read()


class Cinta(unittest.TestCase):
    def test_la_cinta_se_monta(self):
        """Con los trozos sale el sha256 de la original. make verify lo hace con lo reensamblado."""
        d = tempfile.mkdtemp(dir=os.path.join(RAIZ, "work"))
        try:
            for m in tuple(ORG):
                with open(os.path.join(d, m + ".bin"), "wb") as f:
                    f.write(crudo(m))
            for c in "ab":
                self.assertEqual(hashlib.sha256(monta_cinta.monta(d, c)).hexdigest(), monta_cinta.SHA[c])
        finally:
            shutil.rmtree(d)


class Listados(unittest.TestCase):
    def test_todo_explicado(self):
        for m, org in ORG.items():
            n = len(crudo(m))
            hecho = bytearray(n)
            for k, a, b in json.loads(lee("work", m + ".trace.json"))["blocks"]:
                if k == "c":
                    hecho[a - org:b - org] = b"\1" * (b - a)
            for ln in lee("src", m + ".notes").splitlines():
                if ln.startswith("D "):
                    a, b = (int(x, 0) for x in ln.split()[1:3])
                    hecho[max(0, a - org):b - org] = b"\1" * (min(b, org + n) - max(a, org))
            self.assertEqual(hecho.count(0), 0, m)

    def test_el_liston(self):
        """El de la serie: 40 % de instrucciones comentadas como minimo, y 0 rutinas flojas."""
        import subprocess
        for m in ORG:
            t = subprocess.run([sys.executable, os.path.join(RAIZ, "tools", "densidad.py"), os.path.join(RAIZ, "src", m + ".asm")], capture_output=True, text=True, check=True).stdout
            self.assertGreaterEqual(float(re.search(r"([0-9.]+) %\s*$", t)[1]), 40.0, m)
            self.assertRegex(t, r"---- 0 rutinas por debajo del 10 %")

    def test_los_comentarios_dicen_algo(self):
        """Ninguno se queda en "vuelve", "lo aparta" o "avanza en la tabla"."""
        import contexto
        for m in ORG:
            t = [ln.split(" ", 2)[2] for ln in lee("src", m + ".notes").splitlines() if ln.startswith("C ")]
            self.assertEqual([x for x in t if contexto.generico(x) or x == contexto.PONE], [], m)

    def test_ninguna_rutina_llamada_sin_nombre(self):
        for m in ORG:
            self.assertEqual(re.findall(r"call L_[0-9A-F]{4}", lee("src", m + ".asm")), [], m)

    def test_segunda_linea(self):
        for m in ORG:
            self.assertRegex(lee("src", m + ".asm").splitlines()[1], r"^; SIRWOOD - MSX \(Opera Soft\) - ")

    def test_nada_de_mas(self):
        self.assertEqual({os.path.basename(x)[:-4] for x in glob.glob(os.path.join(RAIZ, "src", "*.asm"))}, set(ORG))

    def test_nada_de_otros_juegos(self):
        malos = ["guillermo" + " tell", "living" + "stone", "last" + " mission", "goo" + "dy", "gonz" + "zalezz", "cor" + "sarios", "cosa " + "nostra", "cosmic" + " sheriff", "turbo" + " girl", "mega" + "nova", "phan" + "tis", "hun" + "dra", "nona" + "med", "con" + "sola"]
        for f in glob.glob(os.path.join(RAIZ, "src", "*")) + glob.glob(os.path.join(RAIZ, "tools", "*.*")) + [os.path.join(RAIZ, "Makefile")]:
            if os.path.isfile(f) and "contenido_web" not in f and not f.endswith("z80msx.dll"):
                with open(f, encoding="utf-8", errors="replace") as h:
                    t = h.read().lower()
                for x in malos:
                    self.assertNotRegex(t, r"\b%s\b" % re.escape(x), os.path.basename(f))


class Datos(unittest.TestCase):
    def test_los_cargadores(self):
        """Son el mismo, menos un byte de los restos"""
        a = crudo("cargador_demo")
        for m in ("cargador_fase_1", "cargador_fase_2", "cargador_fase_3"):
            self.assertEqual([k for k, (x, y) in enumerate(zip(a, crudo(m))) if x != y], [0x35F], m)

    def test_seis_objetos_por_fase(self):
        """Las seis fichas que los llevan estan en las listas, y las seis tienen un 7 (o un 9, el mago) en lo que sueltan"""
        for m, t in (("fase_1", 0x53FB), ("fase_2", 0x47E3), ("fase_3", 0x4A3E)):
            b = bytes(0x100) + crudo(m)
            v = [b[(b[t + 2 * k] | b[t + 2 * k + 1] << 8) + 1] >> 4 for k in range(6)]
            self.assertTrue(set(v) <= {7, 9}, (m, v))

    def test_nadie_guarda_los_puntos(self):
        """La rutina que escribe AIGOR y los puntos en 0x0080 esta en la primera fase, y no hay ninguna llamada a ella"""
        b = bytes(0x100) + crudo("fase_1")
        self.assertEqual(b[0x56F1:0x56F6], b"AIGOR")
        self.assertEqual(b[0x0256:0x0261], bytes.fromhex("01 05 00 21 f1 56 11 80 00 ed b0"))
        self.assertNotIn(b"\x56\x02", [b[k:k + 2] for k in range(0x100, 0xA7FE) if b[k - 1] in (0xCD, 0xC3, 0xCC, 0xC4, 0xCA, 0xC2, 0x21, 0x11, 0x01)])

    def test_los_huecos_negros(self):
        """Los tres huecos de la derecha del marcador, en las tres fases: tinta 0 sobre papel 1"""
        for m, a in (("fase_1", 0x98FB), ("fase_2", 0x9E3C), ("fase_3", 0x9CFE)):
            b = bytes(0x100) + crudo(m)
            for f in (2, 3):
                self.assertEqual({b[a + 32 * f + c] for c in (22, 23, 25, 26, 28, 29)}, {0x01}, m)


if __name__ == "__main__":
    unittest.main()
