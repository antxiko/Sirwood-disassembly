# Under the hood

## The numbers

| | |
|---|---|
| Dump, side A | sha1 `178c34090443a8f9767aed5538342606b0775fb8` |
| Dump, side B | sha1 `ab986a282e399b5f736a854add2e8735456075ea` |
| Bytes in the listings | 175,108 |
| Code | 41,070 bytes |
| Data, all of it named | 134,038 bytes |
| Instructions | 19,956, 18,324 of them commented: 91.8% |

Reassembled, the listings give **both whole sides, byte for byte**.

The names of the routines, of the variables and of much of the data are written by hand. Almost all the comments are written by a program of ours from those names.

## The listings

- `demo.asm`: the tale.
- `fase_1.asm`, `fase_2.asm` and `fase_3.asm`: the forest, the cave and the castle.
- `cargador_*.asm`: what `BLOAD"CAS:",R` loads. It is the same in all four, except for one byte that is not used.

The four programs share almost all their routines, each at its own addresses. The comments are in Spanish.

## The layers

![the forest layers](imagenes/capas.png)

*The horizon, the ground, what goes right in front of the hero, the foreground, and everything together.*

The forest has **four layers**:

| Layer | How it moves |
|---|---|
| The horizon | it stays still |
| The ground | with the hero |
| The railings | with the hero, and they cover him |
| The foreground | **twice as fast** |

The castle has three, with the columns at double speed. The cave, two.

Each layer is one list per screen: which drawing, where, and whether it repeats to fill a rectangle. A drawing is used many times over, so it takes up little room.

## The ones that come out

Every spot people come out of keeps **two numbers in one byte**: how many are left and what the last one drops. The forest also gets harder as you go: the game rolls a die to see whether someone comes out, and in each area it gets easier.

| In `demo.asm` | |
|---|---|
| `mago_seniala` (0x7A50) | the wizard points and transforms |
| `heroe_piensa` (0x7AE2) | the hero thinks |

| In `fase_1.asm` | |
|---|---|
| `deja_los_puntos` (0x0256) | saving the score: nobody calls it |
| `pinta_la_escena` (0x41B3) | the four layers of the forest |
| `coge_la_pocion` (0x73CC) | the potion at the end |
| `vida_del_jefe_1` (0x7DA3) | which weapon it takes |
| `pinta_el_objeto` (0x8561) | drawing an item in its slot |

| In `fase_2.asm` | |
|---|---|
| `puntos_de_la_otra_fase` (0x0288) | looking for AIGOR and the score |
| `mira_el_fondo` (0x7577) | how much is in the dark |
| `el_heroe` (0x77AE) | falling |

| In `fase_3.asm` | |
|---|---|
| `la_salida` (0x6E8E) | the way out |
| `trampilla` (0x7175) | the trapdoors |
| `vida_del_jefe_final` (0x7210) | the wizard, and the two endings |
| `rayos_del_mago` (0x88FA) | the rays of light at the end |


## Checked

- The six items with the original colours and with the fixed ones.
- Both endings, and that the wizard drops the sixth item.
- That the forest does not save the score, and that the cave and the castle take it if it is there.
- What each thing you pick up gives and takes.
- The weapon needed against the serpent and the big one in the forest.
- The castle's three levels and its four trapdoors.

**Not checked:** we have not played any phase from start to finish. The scenes were set up by writing in memory where in the level we were. We have not tried the joystick either.

## Rebuild it

Put your tapes in the root as `sirwood_a.tsx` and `sirwood_b.tsx` and run `make`. With an MSX1 BIOS in the `MSX_BIOS` variable, `make imagenes`, `make gif`, `make sonidos` and `make test_juego` rebuild the rest.
