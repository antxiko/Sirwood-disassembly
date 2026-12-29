# Sirwood - desensamblado comentado

*(Also [in English](README.md).)*

El desensamblado comentado de **Sirwood** (Opera Soft, 1990) para MSX, una cinta de dos caras.

- **100 %** del binario explicado: 41.070 bytes de código y 134.038 de datos con nombre; ni un byte sin asignar.
- **91,8 %** de las instrucciones comentadas, 2.451 rutinas y etiquetas.
- El listado reensambla en el volcado **byte a byte** (`make verify`).
- Dos finales, y de qué depende cada uno: [SECRETOS Y FALLOS](docs/es/SECRETOS-Y-FALLOS.md).
- Las tres fases enteras, con quién lleva cada objeto y cada arma: [LOS MAPAS](docs/es/LOS-MAPAS.md).
- El cuento del principio, escena a escena: [EL CUENTO](docs/es/EL-CUENTO.md).
- Cada imagen y cada sonido sale de leer la cinta o de ejecutarla en nuestro propio emulador.

La web: <https://antxiko.github.io/Sirwood-disassembly/es/>
(en inglés: <https://antxiko.github.io/Sirwood-disassembly/>).

## Rehacerlo

La imagen del original no se distribuye. Pon la tuya en la raíz como `sirwood_a.tsx y sirwood_b.tsx` (sha1 `178c3409...`) y ejecuta `make`. Los detalles están en [POR DENTRO](docs/es/POR-DENTRO.md).

## Legal

El juego es de sus titulares. La licencia de `LICENSE` cubre solo las herramientas, los comentarios, el análisis y la documentación. Lee [AVISO-LEGAL.md](AVISO-LEGAL.md).
