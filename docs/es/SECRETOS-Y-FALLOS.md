# Secretos y fallos

## Hay dos finales

El castillo tiene seis objetos. El sexto lo lleva el mago.

**Si lo vences llevando cinco**, lo suelta. Lo coges y el héroe entra en la luz.

![el final bueno](../imagenes/final_bueno.gif)

**Si lo vences con cualquier otra cantidad**, desaparecéis los dos y el que sale bajo la luz es **el mago**.

![el final malo](../imagenes/final_malo.gif)

*Las dos escenas empiezan con el mago a un golpe de caer. Eso, y cuántos objetos se llevan, se ha escrito antes en la memoria.*

Los dos acaban con el mismo GAME OVER, y el juego no te avisa. Es fácil quedarse con el malo, porque en el marcador no se ven los tres últimos objetos.

## Los tres huecos negros

![el bosque](../imagenes/marcador_1.png)

![la cueva](../imagenes/marcador_2.png)

![el castillo](../imagenes/marcador_3.png)

*Arriba, el juego con los seis objetos. Abajo, con los colores puestos.*

El cuarto, el quinto y el sexto **sí se pintan**. Pero esos tres huecos tienen puesto negro sobre negro, y no se ve nada. Pasa en las tres fases.

Por ahí circulan versiones de la cinta marcadas **"f FX"**. Las hemos comparado con el original: lo único que cambian son esos colores, 12 bytes en el bosque, 21 en la cueva y 24 en el castillo.

## Los puntos no llegan a la cara B

La cueva y el castillo, al arrancar, miran si en un rincón de la memoria pone **AIGOR**. Si está, siguen con los puntos y el récord que haya detrás. Lo hemos probado poniéndolo a mano, y funciona.

El bosque tiene la rutina que lo escribe. Pero **nadie la llama**. Así que cada fase empieza de cero.

## Se tacha al que no es

Cada enemigo suelta su objeto una sola vez. Para eso, al cogerlo, el juego lo tacha de una lista. Pero no mira a quién se lo has quitado: **tacha al primero que quede**.

Si te saltas al primero y coges el del segundo, tacha al primero. El segundo lo volverá a soltar si sales de su zona y regresas.

*Lo de la lista está comprobado. No hemos llegado a sacar los seis del mismo.*

## Nadie te toca

Hay una casilla de la memoria (0x91E9 en el bosque) que, si no es cero, hace que **ningún enemigo te pueda tocar**. Ninguna tecla la enciende. Parece cosa de los autores, para hacer pruebas.

## Tres imágenes por segundo

Es lo que hemos medido en nuestro emulador en el bosque. Cada una se dibuja entera, con hasta cuatro capas de decorado. Por eso va lento.
