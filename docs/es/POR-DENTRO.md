# Por dentro

## Las cifras

| | |
|---|---|
| Volcado, cara A | sha1 `178c34090443a8f9767aed5538342606b0775fb8` |
| Volcado, cara B | sha1 `ab986a282e399b5f736a854add2e8735456075ea` |
| Bytes en los listados | 175.108 |
| Código | 41.070 bytes |
| Datos, todos con nombre | 134.038 bytes |
| Instrucciones | 19.956, comentadas 18.324: el 91,8 % |

Reensamblados, los listados dan **las dos caras enteras, byte a byte**.

A mano van los nombres de las rutinas, de las variables y de buena parte de los datos. Casi todos los comentarios los escribe un programa nuestro a partir de esos nombres.

## Los listados

- `demo.asm`: el cuento.
- `fase_1.asm`, `fase_2.asm` y `fase_3.asm`: el bosque, la cueva y el castillo.
- `cargador_*.asm`: lo que se carga con `BLOAD"CAS:",R`. Es el mismo en los cuatro, menos un byte que no se usa.

Los cuatro programas comparten casi todas las rutinas, cada uno en sus direcciones.

## Las capas

![las capas del bosque](../imagenes/capas.png)

*El horizonte, el suelo, lo que va justo delante del héroe, el primer plano y todo junto.*

El bosque tiene **cuatro capas**:

| Capa | Cómo se mueve |
|---|---|
| El horizonte | está quieto |
| El suelo | con el héroe |
| Las barandillas | con el héroe, y lo tapan |
| El primer plano | **al doble** |

El castillo lleva tres, con las columnas al doble. La cueva, dos.

Cada capa es una lista por pantalla: qué dibujo, en qué sitio y si se repite hasta llenar un rectángulo. Un dibujo se usa muchas veces, así que ocupa poco.

## Los que salen

Cada sitio de donde sale gente guarda **dos números en un byte**: cuántos quedan y qué suelta el último. El bosque, además, se pone más difícil según avanzas: el juego tira un dado para ver si sale alguien, y en cada zona es más fácil que salga.

| En `demo.asm` | |
|---|---|
| `mago_seniala` (0x7A50) | el mago señala y convierte |
| `heroe_piensa` (0x7AE2) | el héroe piensa |

| En `fase_1.asm` | |
|---|---|
| `deja_los_puntos` (0x0256) | guardar los puntos: nadie la llama |
| `pinta_la_escena` (0x41B3) | las cuatro capas del bosque |
| `coge_la_pocion` (0x73CC) | la poción del final |
| `vida_del_jefe_1` (0x7DA3) | el arma que hace falta |
| `pinta_el_objeto` (0x8561) | pintar un objeto en su hueco |

| En `fase_2.asm` | |
|---|---|
| `puntos_de_la_otra_fase` (0x0288) | buscar AIGOR y los puntos |
| `mira_el_fondo` (0x7577) | lo que va a oscuras |
| `el_heroe` (0x77AE) | caerse |

| En `fase_3.asm` | |
|---|---|
| `la_salida` (0x6E8E) | la salida |
| `trampilla` (0x7175) | las trampillas |
| `vida_del_jefe_final` (0x7210) | el mago, y los dos finales |
| `rayos_del_mago` (0x88FA) | los rayos del final |


## Comprobado

- Los seis objetos con los colores del original y con los corregidos.
- Los dos finales, y que el mago suelta el sexto objeto.
- Que el bosque no guarda los puntos, y que la cueva y el castillo los cogen si están.
- Lo que da y quita cada cosa que se coge.
- El arma que hace falta con la serpiente y con el grande del bosque.
- Los tres niveles del castillo y las cuatro trampillas.

**Sin comprobar:** no hemos jugado ninguna fase de principio a fin. Las escenas se han montado escribiendo en la memoria en qué punto se está. Tampoco hemos probado el joystick.

## Rehacerlo

Pon tus cintas en la raíz como `sirwood_a.tsx` y `sirwood_b.tsx` y ejecuta `make`. Con la BIOS de un MSX1 en la variable `MSX_BIOS`, `make imagenes`, `make gif`, `make sonidos` y `make test_juego` rehacen lo demás.
