; ==========================================================================
; SIRWOOD - MSX (Opera Soft) - la primera fase, el bosque
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x00100


; ----------------------------------------------------------------------
; Direcciones que solo aparecen como VALOR -en un `ld`, no en
; un salto-: son punteros que el codigo se pasa o numeros que
; casualmente coinciden con una direccion. No hay nada que
; trazar en ellas; el equ existe para que el listado ensamble.
; ----------------------------------------------------------------------
l4bbdh:	equ 0x04bbd
l81e6h:	equ 0x081e6

; ----------------------------------------------------------------------
; DATOS jp_viejo: Un salto a 0xC000 que no se usa
;   0x0100..0x0103  (3 bytes)
DATA_jp_viejo:
	defb 0c3h,000h,0c0h	; 0100

; ======================================================================
; CODIGO 0x0103..0x0119  (22 bytes)
; ======================================================================


entrada:		; La pantalla, y a la portada
	di			;0103   ; sin interrupciones mientras: ancho, alto y colores
	ld sp,092f7h		;0104   ; ancho, alto y colores
	call prepara_todo		;0107   ; variables, pantalla y marcador
entrada_1:
	ld sp,092f7h		;010a   ; ancho, alto y colores
	call empieza		;010d   ; la portada o el juego
vuelta:		; Llama una y otra vez a la rutina de cada imagen
	call salta_al_estado		;0110   ; salta a la rutina que diga 0x0119
	jr vuelta		;0113   ; llama una y otra vez a la rutina de cada imagen
salta_al_estado:		; Salta a la rutina que diga 0x0119
	ld hl,(00119h)		;0115   ; la rutina de cada vuelta
	jp (hl)			;0118   ; salta a la rutina de cada vuelta

; ----------------------------------------------------------------------
; DATOS la_rutina_de_cada_vuelta: La rutina de cada vuelta
;   0x0119..0x011b  (2 bytes)
DATA_la_rutina_de_cada_vuelta:
	defb 02fh,001h	; 0119

; ======================================================================
; CODIGO 0x011b..0x0277  (348 bytes)
; ======================================================================


empieza:		; La portada o el juego
	call cuantas_filas_hay		;011b   ; el alto, entre ocho
	call partida_nueva		;011e   ; puntos, energia y zona, al principio
	call musica_en_marcha		;0121   ; las tres partituras
	call pon_a_los_primeros		;0124   ; el heroe, o los letreros de la portada
	ld a,(091e6h)		;0127   ; la portada (0) o el juego (1)
	or a			;012a   ; la portada (0) o el juego (1): es cero?
	jp nz,entra_en_la_zona		;012b   ; no: pone los que tocan en esa zona
	ret			;012e   ; fin de empieza
suelto_pausa:		; Miraria la pausa; nadie lo llama
	ld a,(08c63h)		;012f   ; las teclas de ahora
	ld (08c64h),a		;0132   ; guarda las teclas de antes
	call lee_mando		;0135   ; teclas y palancas, a la vez
	call mira_pausa		;0138   ; abandonar y parar
	call una_imagen		;013b   ; mueve a todos, el decorado, y a la pantalla
	ld e,000h		;013e
	jr suelto_pausa_1		;0140   ; adelante, a 0x0142: cuadros que han pasado
suelto_pausa_1:
	ld a,(08c73h)		;0142   ; cuadros que han pasado
	cp e			;0145   ; cuadros que han pasado, contra E
	jr c,suelto_pausa_1		;0146   ; si: atras, a 0x0142: cuadros que han pasado
	xor a			;0148   ; A a cero, para cuadros que han pasado
	ld (08c73h),a		;0149   ; guarda cuadros que han pasado
	ret			;014c   ; fin de suelto_pausa
partida_nueva:		; Puntos, energia y zona, al principio
	xor a			;014d   ; A a cero, para el arma del heroe
	ld (091eeh),a		;014e   ; guarda el arma del heroe
	ld (091f2h),a		;0151   ; guarda los objetos cogidos
	ld (091e7h),a		;0154   ; guarda la zona del nivel
	ld (091e8h),a		;0157   ; guarda la zona de los que se quedan
	ld hl,00000h		;015a
	ld (091efh),hl		;015d   ; guarda tope por la izquierda: ya no se vuelve atras
	ld (091f3h),hl		;0160   ; guarda los puntos
	ld (04078h),hl		;0163   ; guarda X de la ventana
	ld hl,00090h		;0166
	ld (0407ah),hl		;0169   ; guarda Y de la ventana
	ld a,030h		;016c   ; 0x30, para la energia
	ld (091f1h),a		;016e   ; guarda la energia
	call pinta_los_puntos		;0171   ; los puntos y el record
	call pinta_la_energia		;0174   ; la raya, de derecha a izquierda
	jp borra_los_objetos		;0177   ; los seis huecos
limpia_fichas:		; Las fichas desde HL, a cero
	ld e,l			;017a
	ld d,h			;017b
	inc de			;017c   ; DE al byte siguiente, para la proxima
	push hl			;017d   ; guarda HL: hace falta para otra cosa (la marca de despues de las fichas)
	ld c,e			;017e
	ld b,d			;017f
	ld hl,091aeh		;0180   ; la marca de despues de las fichas
	or a			;0183   ; sin acarreo, para restar bien
	sbc hl,bc		;0184   ; la marca de despues de las fichas - BC
	ld c,l			;0186   ; la marca de despues de las fichas, byte bajo, a C
	ld b,h			;0187   ; la marca de despues de las fichas, byte alto, a B
	pop hl			;0188   ; HL otra vez: la marca de antes de las fichas
	ld (hl),000h		;0189
	ldir		;018b   ; copia BC bytes de HL a DE
	ld a,0ffh		;018d   ; 0xFF, para la marca de antes de las fichas
	ld (08ffeh),a		;018f   ; guarda la marca de antes de las fichas
	ld (091aeh),a		;0192   ; guarda la marca de despues de las fichas
	ret			;0195   ; fin de limpia_fichas
quita_a_todos:		; Los que no son fijos
	ld b,00ch		;0196   ; 12 vueltas
	ld iy,0902eh		;0198   ; las fichas de los demas
quita_a_todos_1:
	ld a,(iy+000h)		;019c   ; marcas de la ficha
	bit 7,a		;019f   ; en uso?
	jr z,quita_a_todos_3		;01a1   ; no: adelante, a 0x01B3: lo mismo, en BC
	bit 5,a		;01a3   ; sin pintar?
	jr nz,quita_a_todos_3		;01a5   ; si: adelante, a 0x01B3: lo mismo, en BC
	bit 6,a		;01a7   ; no se ve en la ventana?
	jr nz,quita_a_todos_3		;01a9   ; si: adelante, a 0x01B3: lo mismo, en BC
quita_a_todos_2:
	ld de,00018h		;01ab   ; 24: para sumarlo
	add iy,de		;01ae   ; IY, 24 mas: a lo que sigue
	djnz quita_a_todos_1		;01b0   ; repite desde 0x019C, 12 vueltas: marcas de la ficha
	ret			;01b2   ; fin de quita_a_todos
quita_a_todos_3:
	call tamano_a_bc		;01b3   ; lo mismo, en BC
	res 7,(iy+000h)		;01b6   ; quita la marca: en uso
	jr quita_a_todos_2		;01ba   ; atras, a 0x01AB
mira_pausa:		; Abandonar y parar
	ld a,(08c63h)		;01bc   ; las teclas de ahora
	bit 7,a		;01bf   ; abandonar?
	jr nz,acaba_el_programa		;01c1   ; si: pasa a la portada, o al reves
	bit 6,a		;01c3   ; parar?
	ret z			;01c5   ; sale de mira_pausa si es cero
	call espera_soltar		;01c6   ; hasta que se suelte
	call espera_pausa		;01c9   ; hasta que se vuelva a pulsar
espera_soltar:		; Hasta que se suelte
	call lee_mando		;01cc   ; teclas y palancas, a la vez
	bit 6,a		;01cf   ; bit 6 de las teclas?
	jr nz,espera_soltar		;01d1   ; si: hasta que se suelte
	ret			;01d3   ; fin de espera_soltar
espera_pausa:		; Hasta que se vuelva a pulsar
	call lee_mando		;01d4   ; teclas y palancas, a la vez
	bit 6,a		;01d7   ; bit 6 de las teclas?
	jr z,espera_pausa		;01d9   ; no: hasta que se vuelva a pulsar
	ret			;01db   ; fin de espera_pausa
acaba_el_programa:		; Pasa a la portada, o al reves
	xor a			;01dc   ; A a cero, para si nadie toca al heroe
	ld (091e9h),a		;01dd   ; guarda si nadie toca al heroe: no lo enciende ninguna rutina
	inc a			;01e0
	ld (091e6h),a		;01e1   ; guarda la portada (0) o el juego (1)
cambia_de_modo:		; De la portada al juego, y al reves
	ld a,(091e6h)		;01e4   ; la portada (0) o el juego (1)
	xor 001h		;01e7   ; la portada (0) o el juego (1), con los bits de 1 del reves
	ld (091e6h),a		;01e9   ; guarda la portada (0) o el juego (1)
	jp entrada_1		;01ec   ; atras, a 0x010A: ancho, alto y colores
entra_en_la_zona:		; Pone los que tocan en esa zona
	ld a,(091e7h)		;01ef   ; la zona del nivel
	ld de,00003h		;01f2   ; lo que se multiplica: 3
	call multiplica		;01f5   ; HL = A x DE
	ex de,hl			;01f8   ; HL pasa a DE: HL = A x DE
	ld iy,053d8h		;01f9   ; tres bytes por zona
	add iy,de		;01fd   ; IY, 3 mas: a lo que sigue
	ld a,(iy+002h)		;01ff   ; las capas
	ld (091edh),a		;0202   ; guarda el dato de la zona, que no mira nadie
	push iy		;0205   ; guarda IY mientras llama a quita_a_todos
	call quita_a_todos		;0207   ; los que no son fijos
	pop iy		;020a   ; IY otra vez: la lista de fichas
	ld l,(iy+000h)		;020c   ; la lista de fichas
	ld h,(iy+001h)		;020f   ; la lista, byte alto
	ld (04098h),hl		;0212   ; guarda la lista de fichas que se esta poniendo
	ld a,002h		;0215   ; desde que ficha: 2
	jp pon_la_lista		;0217   ; los de la lista IX, en las fichas o en la reserva
pon_a_los_primeros:		; El heroe, o los letreros de la portada
	ld hl,09016h		;021a   ; la ficha del heroe
	call limpia_fichas		;021d   ; las fichas desde HL, a cero
	ld hl,053eeh		;0220   ; 2 fichas
	ld c,0c0h		;0223
	ld a,(091e6h)		;0225   ; la portada (0) o el juego (1)
	or a			;0228   ; la portada (0) o el juego (1): es cero?
	jr z,pon_a_los_primeros_1		;0229   ; si: adelante, a 0x0233: marcas de la ventana
	call silencio		;022b   ; las tres voces, a nada
	ld hl,053e7h		;022e   ; 1 fichas
	ld c,040h		;0231
pon_a_los_primeros_1:
	ld a,c			;0233   ; desde que ficha para pon_la_lista
	ld (04073h),a		;0234   ; guarda marcas de la ventana
	ld (04098h),hl		;0237   ; guarda la lista de fichas que se esta poniendo
	xor a			;023a   ; A a cero, para los de la lista IX, en las fichas o en la reserva
	jp pon_la_lista		;023b   ; los de la lista IX, en las fichas o en la reserva
silencio:		; Las tres voces, a nada
	ld hl,087b1h		;023e   ; apaga el volumen y acaba
	ld de,087b1h		;0241   ; apaga el volumen y acaba
	ld bc,087b1h		;0244
	jp pon_musica		;0247   ; HL, DE y BC, las tres partituras
musica_en_marcha:		; Las tres partituras
	ld hl,08639h		;024a   ; la musica, canal A
	ld de,08742h		;024d   ; la musica, canal B
	ld bc,086d0h		;0250
	jp pon_musica		;0253   ; HL, DE y BC, las tres partituras
deja_los_puntos:		; Escribe AIGOR, los puntos y el record en 0x0080, para la fase siguiente. NO LO LLAMA NADIE
	ld bc,00005h		;0256   ; 5 bytes
	ld hl,056f1h		;0259   ; AIGOR
	ld de,00080h		;025c
	ldir		;025f   ; copia AIGOR
	push de			;0261   ; DE pasa a IY
	pop iy		;0262   ; y ya esta en IY
	ld hl,(091f3h)		;0264   ; los puntos
	ld (iy+000h),l		;0267   ; guarda los puntos
	ld (iy+001h),h		;026a   ; guarda los puntos, byte alto
	ld hl,(091f5h)		;026d   ; el record
	ld (iy+002h),l		;0270   ; guarda el record
	ld (iy+003h),h		;0273   ; guarda el record, byte alto
	ret			;0276   ; fin de deja_los_puntos

; ----------------------------------------------------------------------
; DATOS figura_0277: el tipo 0: 1 piezas
;   0x0277..0x027a  (3 bytes)
DATA_figura_0277:
	defb 081h,07ah,002h	; 0277

; ----------------------------------------------------------------------
; DATOS piezas_027A: Las de el tipo 0: Y, X, X del reves y dibujo
;   0x027a..0x027f  (5 bytes)
DATA_piezas_027A:
	defb 008h,000h,000h,07dh,029h	; 027a

; ----------------------------------------------------------------------
; DATOS figura_027F: el tipo 0: 1 piezas
;   0x027f..0x0282  (3 bytes)
DATA_figura_027F:
	defb 081h,082h,002h	; 027f

; ----------------------------------------------------------------------
; DATOS piezas_0282: Las de el tipo 0: Y, X, X del reves y dibujo
;   0x0282..0x0287  (5 bytes)
DATA_piezas_0282:
	defb 000h,008h,0f8h,03bh,028h	; 0282

; ----------------------------------------------------------------------
; DATOS figura_0287: el tipo 0: 1 piezas
;   0x0287..0x028a  (3 bytes)
DATA_figura_0287:
	defb 081h,08ah,002h	; 0287

; ----------------------------------------------------------------------
; DATOS piezas_028A: Las de el tipo 0: Y, X, X del reves y dibujo
;   0x028a..0x028f  (5 bytes)
DATA_piezas_028A:
	defb 008h,000h,000h,07fh,02ah	; 028a

; ----------------------------------------------------------------------
; DATOS figura_028F: el tipo 2: 2 piezas
;   0x028f..0x0292  (3 bytes)
DATA_figura_028F:
	defb 082h,092h,002h	; 028f

; ----------------------------------------------------------------------
; DATOS piezas_0292: Las de el tipo 2: Y, X, X del reves y dibujo
;   0x0292..0x029c  (10 bytes)
DATA_piezas_0292:
	defb 000h,000h,000h,0bbh,021h,004h,004h,000h,035h,021h	; 0292  ....!...5!

; ----------------------------------------------------------------------
; DATOS figura_029C: el tipo 2: 2 piezas
;   0x029c..0x029f  (3 bytes)
DATA_figura_029C:
	defb 082h,09fh,002h	; 029c

; ----------------------------------------------------------------------
; DATOS piezas_029F: Las de el tipo 2: Y, X, X del reves y dibujo
;   0x029f..0x02a9  (10 bytes)
DATA_piezas_029F:
	defb 000h,000h,000h,0bbh,021h,004h,000h,000h,057h,021h	; 029f  ....!...W!

; ----------------------------------------------------------------------
; DATOS figura_02A9: el tipo 2: 2 piezas
;   0x02a9..0x02ac  (3 bytes)
DATA_figura_02A9:
	defb 082h,0ach,002h	; 02a9

; ----------------------------------------------------------------------
; DATOS piezas_02AC: Las de el tipo 2: Y, X, X del reves y dibujo
;   0x02ac..0x02b6  (10 bytes)
DATA_piezas_02AC:
	defb 000h,000h,000h,0bbh,021h,004h,000h,000h,089h,021h	; 02ac  ....!....!

; ----------------------------------------------------------------------
; DATOS cadena_02B6: el tipo 3: las piezas las lleva la ficha
;   0x02b6..0x02b7  (1 bytes)
DATA_cadena_02B6:
	defb 080h	; 02b6

; ----------------------------------------------------------------------
; DATOS colgantes_02B7: Los dibujos de lo que cuelga: el eslabon y la punta
;   0x02b7..0x02bb  (4 bytes)
DATA_colgantes_02B7:
	defb 0fdh,014h,079h,013h	; 02b7

; ----------------------------------------------------------------------
; DATOS cadena_02BB: el tipo 3: las piezas las lleva la ficha
;   0x02bb..0x02bc  (1 bytes)
DATA_cadena_02BB:
	defb 080h	; 02bb

; ----------------------------------------------------------------------
; DATOS colgantes_02BC: Los dibujos de lo que cuelga: el eslabon y la punta
;   0x02bc..0x02c0  (4 bytes)
DATA_colgantes_02BC:
	defb 0fdh,014h,03bh,014h	; 02bc

; ----------------------------------------------------------------------
; DATOS cadena_02C0: el tipo 6: las piezas las lleva la ficha
;   0x02c0..0x02c1  (1 bytes)
DATA_cadena_02C0:
	defb 080h	; 02c0

; ----------------------------------------------------------------------
; DATOS colgantes_02C1: Los dibujos de lo que cuelga: el eslabon y la punta
;   0x02c1..0x02c5  (4 bytes)
DATA_colgantes_02C1:
	defb 011h,012h,04dh,011h	; 02c1

; ----------------------------------------------------------------------
; DATOS cadena_02C5: el tipo 6: las piezas las lleva la ficha
;   0x02c5..0x02c6  (1 bytes)
DATA_cadena_02C5:
	defb 080h	; 02c5

; ----------------------------------------------------------------------
; DATOS colgantes_02C6: Los dibujos de lo que cuelga: el eslabon y la punta
;   0x02c6..0x02ca  (4 bytes)
DATA_colgantes_02C6:
	defb 011h,012h,0afh,011h	; 02c6

; ----------------------------------------------------------------------
; DATOS cadena_02CA: el tipo 18: las piezas las lleva la ficha
;   0x02ca..0x02cb  (1 bytes)
DATA_cadena_02CA:
	defb 080h	; 02ca

; ----------------------------------------------------------------------
; DATOS colgantes_02CB: Los dibujos de lo que cuelga: el eslabon y la punta
;   0x02cb..0x02cf  (4 bytes)
DATA_colgantes_02CB:
	defb 067h,01dh,067h,01dh	; 02cb

; ----------------------------------------------------------------------
; DATOS cadena_02CF: el tipo 8: las piezas las lleva la ficha
;   0x02cf..0x02d0  (1 bytes)
DATA_cadena_02CF:
	defb 080h	; 02cf

; ----------------------------------------------------------------------
; DATOS colgantes_02D0: Los dibujos de lo que cuelga: el eslabon y la punta
;   0x02d0..0x02d4  (4 bytes)
DATA_colgantes_02D0:
	defb 0f1h,015h,05fh,015h	; 02d0

; ----------------------------------------------------------------------
; DATOS cadena_02D4: el tipo 8: las piezas las lleva la ficha
;   0x02d4..0x02d5  (1 bytes)
DATA_cadena_02D4:
	defb 080h	; 02d4

; ----------------------------------------------------------------------
; DATOS colgantes_02D5: Los dibujos de lo que cuelga: el eslabon y la punta
;   0x02d5..0x02d9  (4 bytes)
DATA_colgantes_02D5:
	defb 0f1h,095h,05fh,015h	; 02d5

; ----------------------------------------------------------------------
; DATOS cadena_02D9: el tipo 10: las piezas las lleva la ficha
;   0x02d9..0x02da  (1 bytes)
DATA_cadena_02D9:
	defb 080h	; 02d9

; ----------------------------------------------------------------------
; DATOS colgantes_02DA: Los dibujos de lo que cuelga: el eslabon y la punta
;   0x02da..0x02de  (4 bytes)
DATA_colgantes_02DA:
	defb 025h,023h,025h,023h	; 02da

; ----------------------------------------------------------------------
; DATOS cadena_02DE: el tipo 10: las piezas las lleva la ficha
;   0x02de..0x02df  (1 bytes)
DATA_cadena_02DE:
	defb 080h	; 02de

; ----------------------------------------------------------------------
; DATOS colgantes_02DF: Los dibujos de lo que cuelga: el eslabon y la punta
;   0x02df..0x02e3  (4 bytes)
DATA_colgantes_02DF:
	defb 095h,023h,095h,023h	; 02df

; ----------------------------------------------------------------------
; DATOS cadena_02E3: el tipo 10: las piezas las lleva la ficha
;   0x02e3..0x02e4  (1 bytes)
DATA_cadena_02E3:
	defb 080h	; 02e3

; ----------------------------------------------------------------------
; DATOS colgantes_02E4: Los dibujos de lo que cuelga: el eslabon y la punta
;   0x02e4..0x02e8  (4 bytes)
DATA_colgantes_02E4:
	defb 005h,024h,005h,024h	; 02e4

; ----------------------------------------------------------------------
; DATOS figura_02E8: el tipo 12: 1 piezas
;   0x02e8..0x02eb  (3 bytes)
DATA_figura_02E8:
	defb 081h,0ebh,002h	; 02e8

; ----------------------------------------------------------------------
; DATOS piezas_02EB: Las de el tipo 12: Y, X, X del reves y dibujo
;   0x02eb..0x02f0  (5 bytes)
DATA_piezas_02EB:
	defb 000h,000h,008h,00fh,00ah	; 02eb

; ----------------------------------------------------------------------
; DATOS figura_02F0: el tipo 12: 2 piezas
;   0x02f0..0x02f3  (3 bytes)
DATA_figura_02F0:
	defb 082h,0f3h,002h	; 02f0

; ----------------------------------------------------------------------
; DATOS piezas_02F3: Las de el tipo 12: Y, X, X del reves y dibujo
;   0x02f3..0x02fd  (10 bytes)
DATA_piezas_02F3:
	defb 000h,000h,000h,041h,00ah,00ch,008h,000h,0c3h,00ah	; 02f3  ...A......

; ----------------------------------------------------------------------
; DATOS figura_02FD: el tipo 12: 2 piezas
;   0x02fd..0x0300  (3 bytes)
DATA_figura_02FD:
	defb 082h,000h,003h	; 02fd

; ----------------------------------------------------------------------
; DATOS piezas_0300: Las de el tipo 12: Y, X, X del reves y dibujo
;   0x0300..0x030a  (10 bytes)
DATA_piezas_0300:
	defb 000h,000h,000h,0cbh,004h,010h,008h,000h,085h,007h	; 0300  ..........

; ----------------------------------------------------------------------
; DATOS figura_030A: el tipo 12: 3 piezas
;   0x030a..0x030d  (3 bytes)
DATA_figura_030A:
	defb 083h,00dh,003h	; 030a

; ----------------------------------------------------------------------
; DATOS piezas_030D: Las de el tipo 12: Y, X, X del reves y dibujo
;   0x030d..0x031c  (15 bytes)
DATA_piezas_030D:
	defb 000h,000h,000h,0cbh,004h,018h,008h,000h,04fh,006h,008h,000h,008h,0e7h,007h	; 030d  ........O......

; ----------------------------------------------------------------------
; DATOS figura_031C: el tipo 12: 3 piezas
;   0x031c..0x031f  (3 bytes)
DATA_figura_031C:
	defb 083h,01fh,003h	; 031c

; ----------------------------------------------------------------------
; DATOS piezas_031F: Las de el tipo 12: Y, X, X del reves y dibujo
;   0x031f..0x032e  (15 bytes)
DATA_piezas_031F:
	defb 000h,000h,000h,08dh,005h,018h,008h,000h,04fh,006h,008h,000h,008h,0e7h,007h	; 031f  ........O......

; ----------------------------------------------------------------------
; DATOS figura_032E: el tipo 12: 4 piezas
;   0x032e..0x0331  (3 bytes)
DATA_figura_032E:
	defb 084h,031h,003h	; 032e

; ----------------------------------------------------------------------
; DATOS piezas_0331: Las de el tipo 12: Y, X, X del reves y dibujo
;   0x0331..0x0345  (20 bytes)
DATA_piezas_0331:
	defb 000h,000h,000h,0cbh,004h,018h,008h,000h,04fh,006h,020h,000h,000h,081h,006h,010h	; 0331  ........O. .....
	defb 000h,000h,0a9h,008h	; 0341

; ----------------------------------------------------------------------
; DATOS figura_0345: el tipo 12: 4 piezas
;   0x0345..0x0348  (3 bytes)
DATA_figura_0345:
	defb 084h,048h,003h	; 0345

; ----------------------------------------------------------------------
; DATOS piezas_0348: Las de el tipo 12: Y, X, X del reves y dibujo
;   0x0348..0x035c  (20 bytes)
DATA_piezas_0348:
	defb 000h,000h,000h,0cbh,004h,018h,008h,000h,04fh,006h,020h,000h,000h,081h,006h,010h	; 0348  ........O. .....
	defb 008h,000h,085h,007h	; 0358

; ----------------------------------------------------------------------
; DATOS figura_sin_uso: Cuatro piezas, que no usa nadie
;   0x035c..0x0373  (23 bytes)
DATA_figura_sin_uso:
	defb 084h,05fh,003h,000h,000h,000h,08dh,005h,018h,008h,000h,04fh,006h,020h,000h,000h	; 035c  ._.........O. ..
	defb 081h,006h,010h,008h,000h,0a9h,008h	; 036c

; ----------------------------------------------------------------------
; DATOS figura_0373: el tipo 12: 3 piezas
;   0x0373..0x0376  (3 bytes)
DATA_figura_0373:
	defb 083h,076h,003h	; 0373

; ----------------------------------------------------------------------
; DATOS piezas_0376: Las de el tipo 12: Y, X, X del reves y dibujo
;   0x0376..0x0385  (15 bytes)
DATA_piezas_0376:
	defb 000h,000h,000h,0cbh,004h,018h,000h,000h,003h,007h,010h,008h,000h,085h,007h	; 0376  ...............

; ----------------------------------------------------------------------
; DATOS figura_0385: el tipo 12: 3 piezas
;   0x0385..0x0388  (3 bytes)
DATA_figura_0385:
	defb 083h,088h,003h	; 0385

; ----------------------------------------------------------------------
; DATOS piezas_0388: Las de el tipo 12: Y, X, X del reves y dibujo
;   0x0388..0x0397  (15 bytes)
DATA_piezas_0388:
	defb 000h,000h,000h,08dh,005h,018h,000h,000h,003h,007h,010h,000h,000h,0a9h,008h	; 0388  ...............

; ----------------------------------------------------------------------
; DATOS figura_0397: el tipo 14: 3 piezas
;   0x0397..0x039a  (3 bytes)
DATA_figura_0397:
	defb 083h,09ah,003h	; 0397

; ----------------------------------------------------------------------
; DATOS piezas_039A: Las de el tipo 14: Y, X, X del reves y dibujo
;   0x039a..0x03a9  (15 bytes)
DATA_piezas_039A:
	defb 001h,000h,000h,0f5h,00ah,018h,010h,000h,017h,00ch,008h,018h,000h,0bdh,00dh	; 039a  ...............

; ----------------------------------------------------------------------
; DATOS figura_03A9: el tipo 14: 3 piezas
;   0x03a9..0x03ac  (3 bytes)
DATA_figura_03A9:
	defb 083h,0ach,003h	; 03a9

; ----------------------------------------------------------------------
; DATOS piezas_03AC: Las de el tipo 14: Y, X, X del reves y dibujo
;   0x03ac..0x03bb  (15 bytes)
DATA_piezas_03AC:
	defb 000h,000h,000h,0f5h,00ah,018h,010h,000h,099h,00ch,008h,020h,000h,01fh,00eh	; 03ac  ........... ...

; ----------------------------------------------------------------------
; DATOS figura_03BB: el tipo 14: 3 piezas
;   0x03bb..0x03be  (3 bytes)
DATA_figura_03BB:
	defb 083h,0beh,003h	; 03bb

; ----------------------------------------------------------------------
; DATOS piezas_03BE: Las de el tipo 14: Y, X, X del reves y dibujo
;   0x03be..0x03cd  (15 bytes)
DATA_piezas_03BE:
	defb 001h,000h,000h,0f5h,00ah,018h,010h,0f8h,01bh,00dh,008h,020h,0f8h,061h,00eh	; 03be  ........... .a.

; ----------------------------------------------------------------------
; DATOS figura_03CD: el tipo 14: 4 piezas
;   0x03cd..0x03d0  (3 bytes)
DATA_figura_03CD:
	defb 084h,0d0h,003h	; 03cd

; ----------------------------------------------------------------------
; DATOS piezas_03D0: Las de el tipo 14: Y, X, X del reves y dibujo
;   0x03d0..0x03e4  (20 bytes)
DATA_piezas_03D0:
	defb 0f8h,000h,020h,097h,00fh,000h,018h,008h,005h,00fh,018h,010h,000h,01bh,00dh,008h	; 03d0  .. .............
	defb 020h,000h,061h,00eh	; 03e0

; ----------------------------------------------------------------------
; DATOS figura_03E4: el tipo 14: 5 piezas
;   0x03e4..0x03e7  (3 bytes)
DATA_figura_03E4:
	defb 085h,0e7h,003h	; 03e4

; ----------------------------------------------------------------------
; DATOS piezas_03E7: Las de el tipo 14: Y, X, X del reves y dibujo
;   0x03e7..0x0400  (25 bytes)
DATA_piezas_03E7:
	defb 000h,000h,020h,059h,010h,008h,0f0h,038h,0c3h,00eh,000h,018h,008h,005h,00fh,018h	; 03e7  .. Y...8........
	defb 010h,000h,01bh,00dh,008h,020h,000h,061h,00eh	; 03f7  ..... .a.

; ----------------------------------------------------------------------
; DATOS figura_0400: el tipo 20: 3 piezas
;   0x0400..0x0403  (3 bytes)
DATA_figura_0400:
	defb 083h,003h,004h	; 0400

; ----------------------------------------------------------------------
; DATOS piezas_0403: Las de el tipo 20: Y, X, X del reves y dibujo
;   0x0403..0x0412  (15 bytes)
DATA_piezas_0403:
	defb 008h,018h,000h,01dh,01ah,000h,000h,000h,09bh,019h,000h,020h,000h,0dfh,01ah	; 0403  ........... ...

; ----------------------------------------------------------------------
; DATOS figura_0412: el tipo 20: 3 piezas
;   0x0412..0x0415  (3 bytes)
DATA_figura_0412:
	defb 083h,015h,004h	; 0412

; ----------------------------------------------------------------------
; DATOS piezas_0415: Las de el tipo 20: Y, X, X del reves y dibujo
;   0x0415..0x0424  (15 bytes)
DATA_piezas_0415:
	defb 008h,018h,000h,01dh,01ah,000h,000h,000h,09bh,019h,008h,020h,000h,081h,01bh	; 0415  ........... ...

; ----------------------------------------------------------------------
; DATOS figura_0424: el tipo 20: 3 piezas
;   0x0424..0x0427  (3 bytes)
DATA_figura_0424:
	defb 083h,027h,004h	; 0424

; ----------------------------------------------------------------------
; DATOS piezas_0427: Las de el tipo 20: Y, X, X del reves y dibujo
;   0x0427..0x0436  (15 bytes)
DATA_piezas_0427:
	defb 008h,018h,000h,01dh,01ah,000h,000h,000h,09bh,019h,008h,018h,000h,023h,01ch	; 0427  .............#.

; ----------------------------------------------------------------------
; DATOS cadena_0436: el tipo 22: las piezas las lleva la ficha
;   0x0436..0x0437  (1 bytes)
DATA_cadena_0436:
	defb 080h	; 0436

; ----------------------------------------------------------------------
; DATOS colgantes_0437: Los dibujos de lo que cuelga: el eslabon y la punta
;   0x0437..0x043b  (4 bytes)
DATA_colgantes_0437:
	defb 045h,01dh,045h,01dh	; 0437

; ----------------------------------------------------------------------
; DATOS figura_043B: el tipo 23: 1 piezas
;   0x043b..0x043e  (3 bytes)
DATA_figura_043B:
	defb 081h,03eh,004h	; 043b

; ----------------------------------------------------------------------
; DATOS piezas_043E: Las de el tipo 23: Y, X, X del reves y dibujo
;   0x043e..0x0443  (5 bytes)
DATA_piezas_043E:
	defb 008h,000h,000h,0e5h,012h	; 043e

; ----------------------------------------------------------------------
; DATOS figura_0443: el tipo 23: 1 piezas
;   0x0443..0x0446  (3 bytes)
DATA_figura_0443:
	defb 081h,046h,004h	; 0443

; ----------------------------------------------------------------------
; DATOS piezas_0446: Las de el tipo 23: Y, X, X del reves y dibujo
;   0x0446..0x044b  (5 bytes)
DATA_piezas_0446:
	defb 010h,000h,000h,047h,013h	; 0446

; ----------------------------------------------------------------------
; DATOS cadena_044B: el tipo 24: las piezas las lleva la ficha
;   0x044b..0x044c  (1 bytes)
DATA_cadena_044B:
	defb 0c0h	; 044b

; ----------------------------------------------------------------------
; DATOS colgantes_044C: Los dibujos de lo que cuelga: el eslabon y la punta
;   0x044c..0x045a  (14 bytes)
DATA_colgantes_044C:
	defb 0a3h,020h,011h,020h,07fh,01fh,05bh,01eh,05bh,01eh,0c9h,01dh,0edh,01eh	; 044c  . . ..[.[.....

; ----------------------------------------------------------------------
; DATOS figura_045A: el tipo 27: 9 piezas
;   0x045a..0x045d  (3 bytes)
DATA_figura_045A:
	defb 089h,05dh,004h	; 045a

; ----------------------------------------------------------------------
; DATOS piezas_045D: Las de el tipo 27: Y, X, X del reves y dibujo
;   0x045d..0x048a  (45 bytes)
DATA_piezas_045D:
	defb 000h,0f0h,000h,051h,018h,000h,000h,000h,00fh,018h,000h,010h,000h,049h,017h,000h	; 045d  ...Q.........I..
	defb 020h,000h,093h,018h,000h,030h,000h,093h,018h,000h,048h,000h,0d5h,018h,000h,058h	; 046d   ....0....H....X
	defb 000h,0c5h,016h,000h,068h,000h,00fh,018h,000h,078h,000h,049h,017h	; 047d  ....h....x.I.

; ----------------------------------------------------------------------
; DATOS cadena_048A: el tipo 26: las piezas las lleva la ficha
;   0x048a..0x048b  (1 bytes)
DATA_cadena_048A:
	defb 0c0h	; 048a

; ----------------------------------------------------------------------
; DATOS colgantes_048B: Los dibujos de lo que cuelga: el eslabon y la punta
;   0x048b..0x049b  (16 bytes)
DATA_colgantes_048B:
	defb 08bh,017h,083h,016h,049h,017h,007h,017h,017h,019h,00fh,018h,049h,017h,0cdh,017h	; 048b  ....I.......I...

; ----------------------------------------------------------------------
; DATOS figura_049B: el tipo 30: 9 piezas
;   0x049b..0x049e  (3 bytes)
DATA_figura_049B:
	defb 089h,09eh,004h	; 049b

; ----------------------------------------------------------------------
; DATOS piezas_049E: Las de el tipo 30: Y, X, X del reves y dibujo
;   0x049e..0x04cb  (45 bytes)
DATA_piezas_049E:
	defb 000h,000h,000h,059h,019h,000h,010h,000h,049h,017h,000h,020h,000h,0cdh,017h,000h	; 049e  ...Y....I.. ....
	defb 030h,000h,049h,017h,000h,040h,000h,059h,019h,020h,008h,000h,08bh,017h,020h,018h	; 04ae  0.I..@.Y. .... .
	defb 000h,0cdh,017h,020h,028h,000h,049h,017h,020h,038h,000h,00fh,018h	; 04be  ... (.I. 8...

; ----------------------------------------------------------------------
; DATOS dibujo_04CB: el tipo 12: 32 por 24 puntos, con su mascara
;   0x04cb..0x058d  (194 bytes)
DATA_dibujo_04CB:
	defb 008h,018h,000h,003h,008h,007h,000h,000h,000h,000h,000h,016h,008h,025h,008h,000h	; 04cb  .............%..
	defb 000h,000h,000h,034h,00fh,03ch,008h,000h,000h,000h,000h,034h,0b4h,078h,00fh,00bh	; 04db  ...4.<.....4.x..
	defb 000h,000h,000h,016h,069h,0f0h,03ch,02dh,008h,000h,000h,003h,0b4h,069h,0f0h,0c3h	; 04eb  ....i.<-.....i..
	defb 00eh,000h,000h,016h,069h,096h,0d2h,0e1h,0c3h,000h,001h,03ch,096h,078h,078h,0b4h	; 04fb  ....i......<.xx.
	defb 086h,000h,003h,0e1h,078h,03ch,0e1h,0f0h,00ch,000h,016h,0d2h,0b4h,04bh,0b4h,0b4h	; 050b  ....x<.......K..
	defb 086h,000h,034h,069h,0e1h,0f0h,078h,0e1h,0c3h,000h,007h,0f0h,01eh,0e1h,0e1h,0f0h	; 051b  ..4i..x.........
	defb 086h,000h,003h,03ch,0f0h,0f0h,03ch,0b4h,0c2h,000h,001h,0d2h,0f0h,078h,0d2h,05ah	; 052b  ...<..<......x.Z
	defb 00fh,000h,001h,00fh,0c3h,0f0h,0e1h,0e1h,0e1h,008h,003h,0f0h,078h,0f0h,0f0h,0f0h	; 053b  ............x...
	defb 0d2h,00ch,016h,00fh,0f0h,0d2h,0f0h,0f0h,0e1h,084h,03ch,0f0h,0f0h,03ch,0f0h,0f0h	; 054b  ..........<..<..
	defb 0f0h,086h,078h,0f0h,0c3h,0f0h,0f0h,0f0h,0f0h,04ah,03ch,087h,01eh,0f0h,0f0h,0f0h	; 055b  ..x......J<.....
	defb 0f0h,0c3h,007h,00ch,03ch,0f0h,0f0h,0f0h,0f0h,0a5h,000h,000h,078h,0f0h,0f0h,0f0h	; 056b  ....<.......x...
	defb 0f0h,0e1h,000h,000h,078h,0e1h,0f0h,0f0h,0f0h,0e1h,000h,000h,078h,0d2h,078h,0f0h	; 057b  ....x.......x.x.
	defb 0f0h,0e1h	; 058b

; ----------------------------------------------------------------------
; DATOS dibujo_058D: el tipo 12: 32 por 24 puntos, con su mascara
;   0x058d..0x064f  (194 bytes)
DATA_dibujo_058D:
	defb 008h,018h,000h,003h,008h,007h,000h,000h,000h,000h,000h,016h,008h,025h,008h,000h	; 058d  .............%..
	defb 000h,000h,000h,034h,00fh,03ch,008h,000h,000h,000h,000h,034h,0b4h,078h,00dh,008h	; 059d  ...4.<.....4.x..
	defb 000h,000h,000h,012h,069h,0f0h,01eh,00eh,00ch,000h,000h,007h,0b4h,069h,0d2h,0c3h	; 05ad  ....i........i..
	defb 086h,000h,001h,03ch,069h,096h,078h,0b4h,00fh,000h,003h,0f0h,096h,078h,0e1h,0f0h	; 05bd  ...<i.x......x..
	defb 0e1h,000h,012h,0b4h,069h,0b4h,078h,0e1h,087h,000h,007h,069h,0b4h,05ah,0f0h,078h	; 05cd  ....i.x....i.Z.x
	defb 0c2h,00ch,034h,0f0h,00fh,0e1h,0d2h,0f0h,0e1h,086h,007h,0f0h,0f0h,0d2h,0f0h,0e1h	; 05dd  ..4.............
	defb 0b4h,00ch,012h,078h,0f0h,0d2h,03ch,0b4h,0c3h,008h,016h,0b4h,0e1h,069h,0a5h,078h	; 05ed  ...x..<......i.x
	defb 078h,00ch,069h,05ah,096h,0f0h,0d2h,0a5h,0a5h,008h,034h,0b4h,0f0h,0f0h,0f0h,0d2h	; 05fd  x.iZ......4.....
	defb 0d2h,00ch,00fh,078h,0f0h,0f0h,0f0h,0f0h,0e1h,084h,078h,0f0h,0a5h,0f0h,0f0h,0f0h	; 060d  ...x......x.....
	defb 0f0h,086h,03ch,0f0h,01eh,0f0h,0f0h,0f0h,0f0h,04ah,007h,00fh,016h,0f0h,0f0h,0f0h	; 061d  ..<......J......
	defb 0f0h,0c3h,000h,000h,03ch,0f0h,0f0h,0f0h,0f0h,0a5h,000h,000h,078h,0f0h,0f0h,0f0h	; 062d  ....<.......x...
	defb 0f0h,0e1h,000h,000h,078h,0e1h,0f0h,0f0h,0f0h,0e1h,000h,000h,078h,0d2h,078h,0f0h	; 063d  ....x.......x.x.
	defb 0f0h,0e1h	; 064d

; ----------------------------------------------------------------------
; DATOS dibujo_064F: el tipo 12: 24 por 8 puntos, con su mascara
;   0x064f..0x0681  (50 bytes)
DATA_dibujo_064F:
	defb 006h,008h,078h,0b4h,0b4h,0f0h,0f0h,0e1h,069h,0f0h,0c3h,0f0h,0f0h,0e1h,03ch,0f0h	; 064f  ..x.....i.....<.
	defb 0f0h,078h,0f0h,0e1h,034h,0f0h,0f0h,0b4h,0f0h,0e1h,016h,0e1h,0f0h,0d2h,0f0h,0e1h	; 065f  .x..4...........
	defb 003h,0e1h,0f0h,0a5h,0f0h,0e1h,001h,05ah,0f0h,0d2h,03ch,0c3h,000h,03ch,0f0h,0f0h	; 066f  .......Z..<..<..
	defb 0f0h,0c2h	; 067f

; ----------------------------------------------------------------------
; DATOS dibujo_0681: el tipo 12: 32 por 16 puntos, con su mascara
;   0x0681..0x0703  (130 bytes)
DATA_dibujo_0681:
	defb 008h,010h,000h,000h,000h,012h,0f0h,0f0h,0f0h,0e1h,000h,000h,000h,003h,0f0h,0d2h	; 0681  ................
	defb 078h,0e1h,000h,000h,000h,001h,078h,0e1h,0b4h,0e1h,000h,000h,000h,007h,0f0h,0c3h	; 0691  x.....x.........
	defb 078h,0e1h,000h,000h,001h,03ch,0f0h,096h,0f0h,0c3h,000h,000h,003h,0f0h,0e1h,0f0h	; 06a1  x....<..........
	defb 0f0h,00eh,000h,000h,003h,0f0h,0f0h,0f0h,0c3h,084h,000h,000h,003h,0f0h,0f0h,0e1h	; 06b1  ................
	defb 03ch,00ch,000h,000h,001h,078h,0f0h,01eh,04bh,008h,000h,000h,000h,03ch,0f0h,0b4h	; 06c1  <....x..K....<..
	defb 0e1h,00ch,000h,000h,007h,0d2h,0f0h,0a5h,0f0h,086h,000h,003h,03ch,0f0h,0d2h,0d2h	; 06d1  ............<...
	defb 078h,0c2h,000h,016h,0d2h,0f0h,0e1h,0e1h,0f0h,0c2h,000h,025h,0f0h,0f0h,0d2h,0e1h	; 06e1  x..........%....
	defb 0f0h,086h,000h,016h,078h,0e1h,078h,0c3h,0e1h,00ch,000h,003h,087h,00eh,00fh,00fh	; 06f1  ....x.x.........
	defb 00fh,000h	; 0701

; ----------------------------------------------------------------------
; DATOS dibujo_0703: el tipo 12: 32 por 16 puntos, con su mascara
;   0x0703..0x0785  (130 bytes)
DATA_dibujo_0703:
	defb 008h,010h,000h,000h,05ah,0f0h,0b4h,0f0h,03ch,0c2h,000h,000h,03ch,0f0h,0c3h,0f0h	; 0703  ....Z...<...<...
	defb 0b4h,0c3h,000h,000h,016h,0f0h,0b4h,03ch,0f0h,0e1h,000h,000h,003h,0f0h,0e1h,0d2h	; 0713  .......<........
	defb 0f0h,0e1h,000h,000h,001h,05ah,0f0h,0a5h,0f0h,0e1h,000h,000h,001h,03ch,0f0h,0f0h	; 0723  .....Z.......<..
	defb 03ch,0c3h,000h,000h,007h,0f0h,0f0h,0f0h,0f0h,0c2h,000h,000h,03ch,0f0h,0e1h,0f0h	; 0733  <...........<...
	defb 0f0h,086h,000h,001h,078h,0d2h,0f0h,0f0h,0f0h,00ch,000h,001h,0f0h,0b4h,03ch,0f0h	; 0743  ....x.........<.
	defb 0c3h,086h,000h,001h,0f0h,0f0h,0c3h,00fh,03ch,0c3h,000h,001h,078h,0f0h,0f0h,0f0h	; 0753  ........<...x...
	defb 05ah,0c3h,000h,000h,00fh,078h,0c3h,0f0h,0b4h,0c3h,000h,000h,000h,00fh,03ch,0f0h	; 0763  Z....x........<.
	defb 0f0h,00eh,000h,000h,000h,001h,05ah,0f0h,0c3h,008h,000h,000h,000h,000h,02dh,00fh	; 0773  ......Z.......-.
	defb 00eh,000h	; 0783

; ----------------------------------------------------------------------
; DATOS dibujo_0785: el tipo 12: 24 por 16 puntos, con su mascara
;   0x0785..0x07e7  (98 bytes)
DATA_dibujo_0785:
	defb 006h,010h,000h,024h,000h,001h,000h,000h,000h,078h,000h,061h,008h,000h,000h,078h	; 0785  ...$.....x.a...x
	defb 0f0h,0f0h,00ch,000h,000h,078h,0f0h,0f0h,086h,000h,000h,02dh,078h,0d2h,0c2h,000h	; 0795  .....x.....-x...
	defb 000h,016h,0f0h,096h,0c2h,000h,000h,012h,0f0h,03ch,0c2h,000h,000h,01eh,0f0h,0f0h	; 07a5  .........<......
	defb 086h,000h,001h,069h,0f0h,0f0h,00ch,000h,007h,0f0h,0d2h,0c3h,00ch,000h,03ch,0f0h	; 07b5  ...i..........<.
	defb 0f0h,0f0h,087h,000h,078h,0f0h,078h,078h,069h,008h,078h,078h,0b4h,0b4h,087h,000h	; 07c5  ....x.xxi.xx....
	defb 069h,03ch,0b4h,096h,086h,000h,007h,016h,096h,087h,00ch,000h,000h,003h,00bh,00ch	; 07d5  i<..............
	defb 000h,000h	; 07e5

; ----------------------------------------------------------------------
; DATOS dibujo_07E7: el tipo 12: 24 por 32 puntos, con su mascara
;   0x07e7..0x08a9  (194 bytes)
DATA_dibujo_07E7:
	defb 006h,020h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 07e7  . ..............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,068h,000h,000h	; 07f7  .............h..
	defb 000h,000h,00fh,0f0h,000h,000h,000h,003h,078h,0d2h,080h,000h,000h,016h,0f0h,03ch	; 0807  ........x......<
	defb 080h,000h,000h,034h,0e1h,078h,0c0h,000h,000h,03ch,0d2h,0f0h,0e0h,000h,000h,078h	; 0817  ...4.x...<.....x
	defb 0e1h,0f0h,0e0h,000h,000h,078h,0d2h,0f0h,0f0h,000h,000h,078h,0f0h,0e1h,0e0h,000h	; 0827  .....x.....x....
	defb 000h,03ch,0f0h,0f0h,04ah,000h,000h,016h,0f0h,0f0h,00eh,000h,000h,025h,0f0h,0f0h	; 0837  .<..J........%..
	defb 00ch,000h,000h,034h,0d2h,0f0h,008h,000h,000h,034h,0e1h,0f0h,008h,000h,000h,012h	; 0847  ...4.....4......
	defb 0d2h,0e1h,008h,000h,000h,025h,0f0h,0d2h,008h,000h,000h,034h,0f0h,0f0h,008h,000h	; 0857  .....%.....4....
	defb 000h,034h,0e1h,0e1h,008h,000h,000h,016h,0f0h,0c3h,000h,000h,000h,012h,0f0h,0c3h	; 0867  .4..............
	defb 000h,000h,000h,003h,0f0h,0a5h,00ch,000h,000h,01eh,078h,0f0h,087h,008h,001h,078h	; 0877  ..........x....x
	defb 0f0h,0f0h,0f0h,00eh,001h,0f0h,0e1h,0e1h,0e1h,0c3h,001h,0e1h,0f0h,078h,078h,00eh	; 0887  .............xx.
	defb 001h,0c3h,078h,078h,03ch,00ch,000h,00eh,03ch,03ch,00fh,008h,000h,000h,007h,00bh	; 0897  ..xx<...<<......
	defb 008h,000h	; 08a7

; ----------------------------------------------------------------------
; DATOS dibujo_08A9: el tipo 12: 32 por 16 puntos, con su mascara
;   0x08a9..0x092b  (130 bytes)
DATA_dibujo_08A9:
	defb 008h,010h,000h,000h,001h,0e1h,0f0h,0c3h,000h,000h,000h,000h,012h,0f0h,078h,0e1h	; 08a9  ..............x.
	defb 008h,000h,000h,000h,012h,0f0h,0b4h,0f0h,00ch,000h,000h,000h,012h,0f0h,096h,0f0h	; 08b9  ................
	defb 086h,000h,000h,000h,003h,0f0h,0d2h,0f0h,04ah,000h,000h,000h,001h,04bh,0f0h,0f0h	; 08c9  ........J....K..
	defb 0c2h,000h,000h,000h,000h,03ch,03ch,0f0h,0c2h,000h,000h,007h,00eh,078h,0f0h,078h	; 08d9  .....<<......x.x
	defb 0c2h,000h,000h,03ch,0c3h,0f0h,0e1h,0f0h,086h,000h,001h,04bh,0f0h,078h,0f0h,0f0h	; 08e9  ...<.......K.x..
	defb 00ch,000h,001h,0f0h,0f0h,0f0h,0f0h,0c3h,008h,000h,001h,078h,0f0h,0f0h,0e1h,00eh	; 08f9  ...........x....
	defb 000h,000h,001h,0b4h,0f0h,078h,00fh,000h,000h,000h,001h,0f0h,0e1h,0c3h,008h,000h	; 0909  .....x..........
	defb 000h,000h,001h,078h,0f0h,00eh,000h,000h,000h,000h,000h,00fh,00fh,008h,000h,000h	; 0919  ...x............
	defb 000h,000h	; 0929

; ----------------------------------------------------------------------
; DATOS dibujo_092B: el tipo 13: 16 por 8 puntos, con su mascara
;   0x092b..0x094d  (34 bytes)
DATA_dibujo_092B:
	defb 004h,008h,001h,00fh,00ch,002h,007h,0f0h,087h,007h,03ch,01eh,069h,02dh,069h,078h	; 092b  ..........<.i-ix
	defb 0f0h,0c3h,069h,0b4h,0d2h,086h,03ch,0f0h,0e1h,00ch,007h,0f0h,087h,000h,001h,00fh	; 093b  ..i...<.........
	defb 00ch,000h	; 094b

; ----------------------------------------------------------------------
; DATOS dibujo_094D: el tipo 11: 48 por 16 puntos, con su mascara
;   0x094d..0x0a0f  (194 bytes)
DATA_dibujo_094D:
	defb 00ch,010h,000h,008h,006h,007h,002h,00dh,00bh,004h,00eh,006h,001h,000h,005h,085h	; 094d  ................
	defb 02dh,078h,02dh,0d2h,0b4h,04bh,0e1h,04bh,01ah,00ah,04bh,01eh,087h,0d2h,0f0h,0e1h	; 095d  -x-..K.K..K.....
	defb 078h,0f0h,0b4h,01eh,087h,02dh,034h,0c3h,0d2h,078h,05ah,05ah,0a5h,0a5h,0e1h,0b4h	; 096d  x....-4..xZZ....
	defb 03ch,0c2h,05ah,078h,078h,087h,02dh,0a5h,05ah,04bh,01eh,0e1h,0e1h,0a5h,025h,03ch	; 097d  <.Zxx.-.ZK....%<
	defb 0e1h,04bh,01eh,02dh,04bh,087h,02dh,078h,0c3h,04ah,003h,016h,0c3h,04bh,0a5h,04bh	; 098d  .K.-K.-x.J...K.K
	defb 02dh,05ah,02dh,03ch,086h,00ch,016h,069h,087h,0a5h,01eh,02dh,04bh,087h,05ah,01eh	; 099d  -Z-<...i...-K.Z.
	defb 069h,086h,04bh,0f0h,0c3h,04bh,00fh,00fh,00fh,00fh,02dh,03ch,0f0h,02dh,016h,096h	; 09ad  i.K..K....-<.-..
	defb 0f0h,00fh,0b4h,03ch,04bh,0d2h,00fh,0f0h,096h,086h,025h,078h,069h,0f0h,05ah,0e1h	; 09bd  ...<K.....%xi.Z.
	defb 0f0h,0a5h,0f0h,069h,0e1h,04ah,012h,0c3h,0b4h,096h,0f0h,0b4h,0d2h,0f0h,096h,0d2h	; 09cd  ...i.J..........
	defb 03ch,084h,034h,05ah,069h,03ch,03ch,069h,069h,0c3h,0c3h,069h,0a5h,0c2h,003h,005h	; 09dd  <.4Zi<<ii..i....
	defb 0c2h,069h,096h,05ah,0a5h,096h,069h,034h,00ah,00ch,025h,01ah,085h,0a5h,02dh,0a5h	; 09ed  .i.Z..i4..%...-.
	defb 05ah,04ah,05ah,01ah,085h,04ah,003h,001h,008h,04ah,002h,04ah,025h,004h,025h,001h	; 09fd  ZJZ..J...J.J%.%.
	defb 008h,00ch	; 0a0d

; ----------------------------------------------------------------------
; DATOS dibujo_0A0F: el tipo 12: 24 por 8 puntos, con su mascara
;   0x0a0f..0x0a41  (50 bytes)
DATA_dibujo_0A0F:
	defb 006h,008h,000h,003h,000h,003h,000h,000h,000h,016h,008h,025h,008h,000h,000h,034h	; 0a0f  ...........%...4
	defb 00fh,03ch,008h,000h,000h,034h,0b4h,078h,00fh,00ah,000h,016h,069h,0f0h,03ch,02dh	; 0a1f  .<...4.x....i.<-
	defb 000h,003h,0b4h,069h,0a5h,04ah,000h,016h,069h,096h,0d2h,0a5h,000h,03ch,096h,05ah	; 0a2f  ...i.J..i....<.Z
	defb 0d2h,0a5h	; 0a3f

; ----------------------------------------------------------------------
; DATOS dibujo_0A41: el tipo 12: 32 por 16 puntos, con su mascara
;   0x0a41..0x0ac3  (130 bytes)
DATA_dibujo_0A41:
	defb 008h,010h,000h,003h,008h,007h,000h,000h,000h,000h,000h,016h,008h,025h,008h,000h	; 0a41  .............%..
	defb 000h,000h,000h,034h,00fh,03ch,008h,000h,000h,000h,000h,034h,0b4h,078h,00fh,00bh	; 0a51  ...4.<.....4.x..
	defb 000h,000h,000h,016h,069h,0f0h,03ch,02dh,008h,000h,000h,003h,0b4h,069h,0f0h,0c3h	; 0a61  ....i.<-.....i..
	defb 00ch,000h,000h,016h,069h,096h,0f0h,0e1h,0c2h,000h,001h,03ch,096h,078h,0f0h,0f0h	; 0a71  ....i......<.x..
	defb 086h,000h,003h,0e1h,078h,03ch,0f0h,0f0h,00ch,000h,016h,0d2h,0b4h,04bh,0f0h,0f0h	; 0a81  ....x<.......K..
	defb 086h,000h,034h,069h,0e1h,0f0h,078h,0f0h,0c3h,000h,007h,0f0h,01eh,0e1h,0f0h,0f0h	; 0a91  ..4i..x.........
	defb 086h,000h,001h,03ch,0f0h,0b4h,03ch,0b4h,0c2h,000h,003h,0d2h,0f0h,078h,0d2h,05ah	; 0aa1  ...<..<......x.Z
	defb 00fh,000h,001h,00fh,0c3h,0e1h,0e1h,0e1h,0e1h,008h,003h,0f0h,078h,0d2h,078h,0f0h	; 0ab1  ............x.x.
	defb 0f0h,00ch	; 0ac1

; ----------------------------------------------------------------------
; DATOS dibujo_0AC3: el tipo 12: 24 por 8 puntos, con su mascara
;   0x0ac3..0x0af5  (50 bytes)
DATA_dibujo_0AC3:
	defb 006h,008h,000h,003h,0b4h,0e1h,00ch,000h,000h,01eh,0f0h,078h,087h,008h,001h,078h	; 0ac3  ...........x...x
	defb 0f0h,0f0h,0f0h,00eh,001h,0f0h,0e1h,0e1h,0e1h,0c3h,001h,0e1h,0f0h,078h,078h,00eh	; 0ad3  .............xx.
	defb 001h,0c3h,078h,078h,03ch,008h,000h,00eh,03ch,03ch,00fh,008h,000h,000h,007h,007h	; 0ae3  ..xx<...<<......
	defb 00ch,000h	; 0af3

; ----------------------------------------------------------------------
; DATOS dibujo_0AF5: el tipo 14: 48 por 24 puntos, con su mascara
;   0x0af5..0x0c17  (290 bytes)
DATA_dibujo_0AF5:
	defb 00ch,018h,001h,00fh,00eh,000h,003h,00fh,00fh,00eh,000h,000h,000h,000h,003h,0f0h	; 0af5  ................
	defb 0c3h,000h,01eh,0b4h,0f0h,04bh,00fh,00eh,000h,000h,016h,0b4h,0a5h,009h,069h,0f0h	; 0b05  .....K........i.
	defb 0e1h,0c3h,078h,0c3h,00ch,000h,03ch,0f0h,05ah,00bh,05ah,087h,0e1h,096h,0b4h,0b4h	; 0b15  ..x...<.Z.Z.....
	defb 087h,000h,03ch,0f0h,096h,01eh,02dh,02dh,05ah,05ah,0d2h,0f0h,069h,00ch,03ch,05ah	; 0b25  ..<...--ZZ..i.<Z
	defb 01eh,03ch,087h,0b4h,0a5h,0e1h,0a5h,0f0h,0d2h,086h,016h,0a5h,02dh,00fh,096h,0d2h	; 0b35  .<..........-...
	defb 0f0h,0e1h,0f0h,078h,0f0h,0c2h,003h,0f0h,0c3h,02dh,04bh,0d2h,0f0h,05ah,078h,078h	; 0b45  ...x.....-K..Zxx
	defb 00fh,04bh,001h,00fh,00fh,0f0h,0a5h,03ch,078h,0b4h,0f0h,04bh,0f0h,0a5h,000h,01eh	; 0b55  .K.....<x..K....
	defb 01eh,0b4h,0f0h,0e1h,03ch,0d2h,0f0h,03ch,0f0h,0e1h,000h,02dh,00bh,0d2h,078h,0b4h	; 0b65  ....<..<...-..x.
	defb 096h,0e1h,0b4h,078h,0f0h,0e1h,000h,01eh,009h,03ch,0f0h,0d2h,0d2h,0e1h,0e1h,0f0h	; 0b75  ...x.....<......
	defb 0f0h,0e1h,000h,03ch,009h,069h,00fh,069h,0f0h,05ah,0e1h,0f0h,0f0h,0c3h,000h,01eh	; 0b85  ...<.i.i.Z......
	defb 008h,01eh,069h,096h,05ah,0b4h,0d2h,0f0h,0f0h,0c2h,000h,03ch,009h,069h,0f0h,069h	; 0b95  ..i.Z......<.i.i
	defb 0f0h,078h,0b4h,0f0h,0f0h,086h,000h,00fh,009h,078h,0f0h,0f0h,087h,0b4h,078h,0f0h	; 0ba5  .x.......x....x.
	defb 0f0h,00ch,001h,03ch,00ch,03ch,0b4h,0c3h,05ah,0c3h,0f0h,0f0h,0e1h,008h,003h,0f0h	; 0bb5  ...<.<..Z.......
	defb 087h,00fh,0f0h,03ch,0e1h,03ch,0f0h,0f0h,0c3h,000h,012h,0d2h,0d2h,0f0h,00fh,0d2h	; 0bc5  ...<.<..........
	defb 0f0h,0f0h,0f0h,0f0h,086h,000h,012h,0b4h,0e1h,078h,0b4h,069h,0f0h,078h,0d2h,0f0h	; 0bd5  .........x.i.x..
	defb 00ch,000h,012h,0d2h,0e1h,0a5h,078h,087h,04bh,096h,078h,0f0h,008h,000h,003h,0b4h	; 0be5  ......x.K.x.....
	defb 0e1h,0f0h,0e1h,00ch,03ch,0f0h,0f0h,0e1h,008h,000h,001h,078h,087h,03ch,087h,000h	; 0bf5  ....<......x.<..
	defb 007h,0d2h,069h,0c3h,000h,000h,000h,00fh,00ch,007h,00ch,000h,001h,02dh,096h,00eh	; 0c05  ..i..........-..
	defb 000h,000h	; 0c15

; ----------------------------------------------------------------------
; DATOS dibujo_0C17: el tipo 14: 32 por 16 puntos, con su mascara
;   0x0c17..0x0c99  (130 bytes)
DATA_dibujo_0C17:
	defb 008h,010h,000h,007h,01eh,0f0h,069h,04ah,000h,000h,000h,03ch,0d2h,0e1h,0c3h,0c2h	; 0c17  ......iJ...<....
	defb 000h,000h,000h,05ah,0f0h,0f0h,096h,086h,000h,000h,000h,03ch,0f0h,0f0h,03ch,00ch	; 0c27  ...Z.......<..<.
	defb 000h,000h,000h,03ch,0d2h,0e1h,069h,008h,000h,000h,000h,034h,0b4h,0e1h,0f0h,00ch	; 0c37  ...<..i....4....
	defb 000h,000h,000h,034h,0e1h,0e1h,0e1h,087h,000h,000h,000h,007h,0f0h,0d2h,0b4h,0e1h	; 0c47  ...4............
	defb 00ch,000h,000h,001h,03ch,087h,0d2h,0d2h,0c2h,000h,000h,003h,0c3h,04bh,03ch,0f0h	; 0c57  ....<........K<.
	defb 00fh,000h,007h,01eh,0a5h,0c2h,007h,0c3h,0e1h,008h,03ch,0c3h,0d2h,086h,001h,03ch	; 0c67  ..........<....<
	defb 0f0h,008h,078h,0b4h,03ch,0c2h,007h,0f0h,078h,008h,03ch,0d2h,0c3h,086h,03ch,0e1h	; 0c77  ..x.<...x.<...<.
	defb 0c3h,008h,007h,0e1h,0f0h,00ch,03ch,0f0h,00eh,000h,001h,00fh,00fh,008h,007h,00fh	; 0c87  ......<.........
	defb 008h,000h	; 0c97

; ----------------------------------------------------------------------
; DATOS dibujo_0C99: el tipo 14: 32 por 16 puntos, con su mascara
;   0x0c99..0x0d1b  (130 bytes)
DATA_dibujo_0C99:
	defb 008h,010h,000h,000h,000h,012h,0f0h,078h,0e1h,0c2h,000h,000h,000h,003h,0b4h,078h	; 0c99  .......x.......x
	defb 0d2h,086h,000h,000h,000h,003h,0d2h,03ch,0f0h,084h,000h,000h,000h,012h,0b4h,096h	; 0ca9  .......<........
	defb 0b4h,008h,000h,000h,000h,012h,0b4h,078h,0f0h,00ch,000h,000h,000h,012h,0e1h,0f0h	; 0cb9  .......x........
	defb 0f0h,086h,000h,000h,000h,003h,0d2h,0f0h,0f0h,0c2h,000h,000h,000h,001h,0e1h,0b4h	; 0cc9  ................
	defb 0b4h,0c2h,000h,000h,000h,001h,078h,078h,078h,0c2h,000h,000h,000h,003h,0e1h,0f0h	; 0cd9  ......xxx.......
	defb 0f0h,0c2h,000h,000h,000h,016h,0e1h,0f0h,0f0h,086h,000h,000h,001h,00fh,0b4h,03ch	; 0ce9  ...............<
	defb 0e1h,00ch,000h,000h,007h,0f0h,04bh,0c3h,00fh,000h,000h,000h,03ch,0c3h,0f0h,02dh	; 0cf9  ......K.....<..-
	defb 008h,000h,000h,000h,03ch,096h,0d2h,0c3h,000h,000h,000h,000h,007h,00fh,00dh,00eh	; 0d09  ....<...........
	defb 000h,000h	; 0d19

; ----------------------------------------------------------------------
; DATOS dibujo_0D1B: el tipo 14: 40 por 16 puntos, con su mascara
;   0x0d1b..0x0dbd  (162 bytes)
DATA_dibujo_0D1B:
	defb 00ah,010h,000h,000h,000h,02dh,096h,02dh,000h,078h,0f0h,008h,000h,000h,001h,078h	; 0d1b  .....-.-.x.....x
	defb 0f0h,0c3h,000h,078h,078h,008h,000h,000h,003h,0f0h,03ch,0c2h,000h,03ch,0b4h,008h	; 0d2b  ...xx.....<..<..
	defb 000h,000h,016h,0c3h,078h,086h,000h,016h,0f0h,00ch,000h,000h,03ch,096h,0e1h,00ch	; 0d3b  ....x.......<...
	defb 000h,003h,0f0h,086h,000h,000h,078h,078h,087h,008h,000h,016h,0f0h,0c3h,000h,000h	; 0d4b  ......xx........
	defb 078h,0e1h,01eh,00eh,000h,034h,0d2h,0e1h,000h,001h,078h,096h,02dh,0c3h,00ch,034h	; 0d5b  x....4....x.-..4
	defb 069h,0e1h,000h,001h,0b4h,0c3h,0d2h,0b4h,087h,016h,05ah,0a5h,007h,00bh,0f0h,087h	; 0d6b  i.........Z.....
	defb 03ch,0f0h,0e1h,003h,0f0h,0e1h,03ch,096h,0b4h,00ch,007h,0f0h,00fh,009h,0f0h,0c3h	; 0d7b  <.....<.........
	defb 078h,0c3h,0d2h,084h,001h,04bh,0f0h,00dh,03ch,00eh,078h,0b4h,03ch,00ch,001h,03ch	; 0d8b  x....K..<.x.<..<
	defb 0f0h,084h,007h,008h,03ch,0d2h,0d2h,086h,003h,0f0h,078h,084h,000h,000h,007h,0b4h	; 0d9b  ....<.....x.....
	defb 0e1h,00ch,016h,0e1h,0e1h,00ch,000h,000h,001h,00fh,00fh,008h,003h,00fh,00fh,000h	; 0dab  ................
	defb 000h,000h	; 0dbb

; ----------------------------------------------------------------------
; DATOS dibujo_0DBD: el tipo 14: 24 por 16 puntos, con su mascara
;   0x0dbd..0x0e1f  (98 bytes)
DATA_dibujo_0DBD:
	defb 006h,010h,000h,000h,000h,012h,0f0h,086h,000h,000h,000h,034h,0f0h,0c3h,000h,000h	; 0dbd  ...........4....
	defb 001h,078h,0f0h,069h,000h,000h,003h,0f0h,0f0h,0a5h,000h,000h,012h,0f0h,0e1h,0a5h	; 0dcd  .x.i............
	defb 000h,000h,016h,0f0h,0d2h,069h,000h,000h,025h,078h,0f0h,0c3h,000h,000h,03ch,096h	; 0ddd  .....i..%x....<.
	defb 02dh,086h,000h,001h,078h,0e1h,0d2h,00ch,000h,003h,0f0h,078h,0e1h,008h,000h,016h	; 0ded  -...x......x....
	defb 0e1h,078h,0e1h,000h,000h,034h,0c3h,0f0h,0c3h,000h,000h,03ch,0d2h,0f0h,086h,000h	; 0dfd  .x...4.....<....
	defb 000h,078h,0b4h,0f0h,00ch,000h,001h,078h,0f0h,0c3h,008h,000h,001h,0f0h,0f0h,00eh	; 0e0d  .x.....x........
	defb 000h,000h	; 0e1d

; ----------------------------------------------------------------------
; DATOS dibujo_0E1F: el tipo 14: 16 por 16 puntos, con su mascara
;   0x0e1f..0x0e61  (66 bytes)
DATA_dibujo_0E1F:
	defb 004h,010h,000h,012h,0f0h,086h,000h,070h,0e1h,0c2h,000h,078h,0f0h,04bh,001h,0f0h	; 0e1f  .......p...x.K..
	defb 0e1h,0e1h,001h,0f0h,0f0h,02dh,001h,0f0h,0f0h,069h,000h,02dh,05ah,0c3h,001h,0d2h	; 0e2f  .....-...i.-Z...
	defb 0a5h,02dh,001h,0f0h,0f0h,0c3h,001h,0f0h,0f0h,0e1h,001h,0f0h,078h,0e1h,001h,078h	; 0e3f  .-..........x..x
	defb 0b4h,0e1h,000h,078h,0b4h,0c3h,000h,03ch,0f0h,086h,000h,078h,0f0h,0c2h,000h,078h	; 0e4f  ...x...<...x...x
	defb 0f0h,0c2h	; 0e5f

; ----------------------------------------------------------------------
; DATOS dibujo_0E61: el tipo 14: 24 por 16 puntos, con su mascara
;   0x0e61..0x0ec3  (98 bytes)
DATA_dibujo_0E61:
	defb 006h,010h,000h,034h,0e1h,00eh,000h,000h,000h,078h,0b4h,0c3h,000h,000h,001h,0f0h	; 0e61  ...4.....x......
	defb 0e1h,0e1h,000h,000h,001h,0e1h,0f0h,069h,008h,000h,001h,0d2h,0e1h,0b4h,008h,000h	; 0e71  .......i........
	defb 000h,0f0h,0f0h,078h,008h,000h,010h,0b4h,0e1h,0d2h,00ch,000h,010h,0f0h,0f0h,02dh	; 0e81  ...x...........-
	defb 084h,000h,010h,0b4h,0a5h,0f0h,086h,000h,010h,0f0h,05ah,0f0h,0c2h,000h,000h,0e1h	; 0e91  ..........Z.....
	defb 0f0h,0f0h,0c3h,000h,000h,061h,0f0h,078h,0e1h,000h,000h,030h,078h,03ch,0e1h,000h	; 0ea1  .....a.x...0x<..
	defb 000h,010h,078h,0b4h,0e1h,008h,000h,001h,03ch,0d2h,0f0h,008h,000h,000h,007h,0f0h	; 0eb1  ..x.....<.......
	defb 0f0h,008h	; 0ec1

; ----------------------------------------------------------------------
; DATOS dibujo_0EC3: el tipo 14: 16 por 16 puntos, con su mascara
;   0x0ec3..0x0f05  (66 bytes)
DATA_dibujo_0EC3:
	defb 004h,010h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0ec3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,003h,00eh,000h,007h,01eh,0c3h,008h,078h,0f0h	; 0ed3  ..............x.
	defb 0f0h,00fh,00fh,01eh,0b4h,0f0h,016h,0e1h,0d2h,0f0h,003h,00fh,078h,0d2h,000h,000h	; 0ee3  ............x...
	defb 03ch,087h,000h,000h,034h,00ch,000h,000h,003h,008h,000h,000h,000h,000h,000h,000h	; 0ef3  <...4...........
	defb 000h,000h	; 0f03

; ----------------------------------------------------------------------
; DATOS dibujo_0F05: el tipo 14: 24 por 24 puntos, con su mascara
;   0x0f05..0x0f97  (146 bytes)
DATA_dibujo_0F05:
	defb 006h,018h,000h,000h,000h,000h,000h,000h,00fh,00eh,000h,000h,000h,000h,0f0h,04bh	; 0f05  ...............K
	defb 00fh,00eh,000h,000h,0e1h,0c3h,078h,0c3h,00ch,000h,0e1h,096h,0b4h,0b4h,087h,000h	; 0f15  ......x.........
	defb 05ah,05ah,0d2h,0f0h,069h,00ch,0e1h,0e1h,0a5h,0f0h,0f0h,086h,078h,0e1h,0f0h,078h	; 0f25  ZZ..i.......x..x
	defb 0f0h,0c2h,0f0h,05ah,078h,078h,00fh,04bh,0f0h,0b4h,0f0h,04bh,0f0h,0a5h,0f0h,0d2h	; 0f35  ...Zxx.K...K....
	defb 0f0h,03ch,0f0h,0e1h,0f0h,0e1h,0b4h,078h,0f0h,0e1h,0f0h,0e1h,0e1h,0f0h,0f0h,0e1h	; 0f45  .<.....x........
	defb 0f0h,0d2h,0e1h,0f0h,0f0h,0c3h,0f0h,0d2h,0d2h,0f0h,0f0h,0c2h,0f0h,0a5h,0b4h,0f0h	; 0f55  ................
	defb 0f0h,086h,0f0h,078h,078h,0f0h,0f0h,00ch,0e1h,087h,0f0h,0f0h,0e1h,008h,0c3h,03ch	; 0f65  ...xx..........<
	defb 0f0h,0f0h,0c3h,000h,0b4h,0f0h,0f0h,0f0h,086h,000h,078h,078h,0e1h,0f0h,00ch,000h	; 0f75  ..........xx....
	defb 069h,087h,0b4h,0f0h,008h,000h,03ch,0f0h,0f0h,0e1h,008h,000h,007h,0f0h,0f0h,0c3h	; 0f85  i.....<.........
	defb 000h,000h	; 0f95

; ----------------------------------------------------------------------
; DATOS dibujo_0F97: el tipo 14: 24 por 32 puntos, con su mascara
;   0x0f97..0x1059  (194 bytes)
DATA_dibujo_0F97:
	defb 006h,020h,000h,000h,000h,001h,00fh,008h,000h,000h,000h,007h,0f0h,00eh,000h,000h	; 0f97  . ..............
	defb 000h,03ch,069h,0c3h,000h,000h,000h,078h,0f0h,0e1h,000h,000h,000h,078h,0f0h,0e1h	; 0fa7  .<i....x.....x..
	defb 000h,000h,000h,078h,0f0h,0e1h,000h,000h,000h,05ah,05ah,0a5h,000h,000h,000h,02dh	; 0fb7  ...x.....ZZ....-
	defb 0a5h,02dh,000h,000h,003h,05ah,00fh,04bh,000h,000h,01eh,0e1h,0c3h,00fh,000h,007h	; 0fc7  .-...Z.K........
	defb 078h,087h,03ch,0d2h,001h,03ch,069h,00dh,0f0h,078h,007h,0f0h,087h,003h,069h,0c3h	; 0fd7  x.<..<i..x....i.
	defb 03ch,0e1h,084h,016h,0b4h,0b4h,078h,03ch,00bh,02dh,0d2h,05ah,069h,0f0h,01eh,0d2h	; 0fe7  <.....x<.-.Zi...
	defb 03ch,087h,03ch,0c3h,03ch,0f0h,0f0h,0f0h,007h,03ch,01eh,0d2h,0f0h,03ch,012h,0e1h	; 0ff7  <.<.<....<...<..
	defb 003h,03ch,078h,096h,016h,0e1h,00bh,0f0h,0f0h,0c3h,034h,0f0h,01eh,087h,00fh,0e1h	; 1007  .<x.......4.....
	defb 034h,078h,03ch,05ah,0d2h,03ch,025h,0f0h,02dh,00fh,087h,01eh,02dh,0e1h,0a5h,01eh	; 1017  4x<Z.<%.-...-...
	defb 04bh,00fh,069h,078h,0c3h,04bh,096h,01eh,078h,096h,0b4h,00fh,00fh,078h,03ch,0f0h	; 1027  K.ix.K..x....x<.
	defb 096h,0f0h,0f0h,0d2h,007h,078h,0a5h,00fh,00fh,03ch,000h,00fh,01eh,0e1h,03ch,0f0h	; 1037  .....x...<....<.
	defb 000h,000h,003h,0f0h,078h,0c3h,000h,000h,001h,03ch,0f0h,00eh,000h,000h,000h,007h	; 1047  ....x....<......
	defb 00fh,008h	; 1057

; ----------------------------------------------------------------------
; DATOS dibujo_1059: el tipo 14: 24 por 24 puntos, con su mascara
;   0x1059..0x10eb  (146 bytes)
DATA_dibujo_1059:
	defb 006h,018h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,003h,00fh,000h,000h	; 1059  ................
	defb 000h,001h,01eh,0d2h,000h,000h,000h,003h,0f0h,078h,000h,000h,000h,007h,069h,0c3h	; 1069  .........x....i.
	defb 000h,000h,000h,03ch,0b4h,03ch,000h,000h,003h,02dh,04bh,0c3h,000h,000h,016h,0d2h	; 1079  ...<.<...-K.....
	defb 0f0h,0f0h,000h,000h,034h,0f0h,0b4h,0b4h,000h,000h,016h,0c3h,0f0h,01eh,000h,000h	; 1089  ....4...........
	defb 003h,03ch,0f0h,0c3h,000h,000h,003h,0f0h,03ch,0e1h,000h,000h,016h,00fh,0c3h,03ch	; 1099  .<......<......<
	defb 000h,000h,025h,05ah,04bh,096h,000h,000h,02dh,00fh,0a5h,01eh,00fh,00bh,04bh,00fh	; 10a9  ..%ZK...-.....K.
	defb 04bh,00fh,0f0h,03ch,04bh,04bh,087h,096h,0e1h,0f0h,0b4h,00fh,00fh,03ch,0f0h,0f0h	; 10b9  K..<KK.......<..
	defb 0b4h,0f0h,0f0h,0e1h,078h,0f0h,0a5h,0f0h,0f0h,0d2h,00fh,0f0h,0d2h,04bh,0a5h,078h	; 10c9  ....x........K.x
	defb 001h,00fh,00fh,0f0h,0f0h,0c3h,000h,000h,001h,03ch,0f0h,00eh,000h,000h,000h,007h	; 10d9  .........<......
	defb 00fh,008h	; 10e9

; ----------------------------------------------------------------------
; DATOS dibujo_10EB: el tipo 16: 24 por 16 puntos, con su mascara
;   0x10eb..0x114d  (98 bytes)
DATA_dibujo_10EB:
	defb 006h,010h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 10eb  ................
	defb 000h,000h,000h,000h,003h,00fh,00ch,000h,000h,000h,016h,0f0h,086h,000h,000h,002h	; 10fb  ................
	defb 02dh,0f0h,0c3h,000h,000h,007h,05ah,0f0h,0a5h,00fh,00fh,02dh,078h,0f0h,0e1h,0a5h	; 110b  -.....Z....-x...
	defb 0a5h,0a5h,078h,0e1h,0a5h,05ah,0f0h,0a5h,078h,0d2h,02dh,00fh,00fh,00fh,02dh,087h	; 111b  ..x..Z..x.-...-.
	defb 04bh,000h,000h,002h,016h,0f0h,086h,000h,000h,000h,003h,00fh,00ch,000h,000h,000h	; 112b  K...............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 113b  ................
	defb 000h,000h	; 114b

; ----------------------------------------------------------------------
; DATOS suelto_dibujo_114D: 24 por 16 puntos: no lo usa nadie
;   0x114d..0x11af  (98 bytes)
DATA_suelto_dibujo_114D:
	defb 006h,010h,000h,000h,001h,00fh,00fh,008h,000h,000h,007h,0f0h,0f0h,00eh,000h,003h	; 114d  ................
	defb 03ch,0c3h,078h,0c3h,000h,01eh,0f0h,03ch,0f0h,0a5h,001h,069h,0e1h,0e1h,01eh,0e1h	; 115d  <.x....<...i....
	defb 001h,0f0h,0f0h,087h,03ch,0e1h,001h,00fh,0f0h,02dh,05ah,0f0h,001h,078h,03ch,0c3h	; 116d  ....<....-Z..x<.
	defb 0b4h,0e1h,003h,096h,0c3h,0f0h,0f0h,0f0h,034h,02dh,078h,03ch,03ch,0f0h,034h,0c3h	; 117d  ........4-x<<.4.
	defb 00fh,05ah,096h,0a5h,016h,0f0h,0f0h,0f0h,03ch,04bh,003h,078h,0e1h,087h,069h,069h	; 118d  .Z......<K.x..ii
	defb 000h,00fh,0f0h,0f0h,0c3h,0c3h,000h,001h,01eh,0f0h,0f0h,00eh,000h,000h,003h,00fh	; 119d  ................
	defb 00fh,008h	; 11ad

; ----------------------------------------------------------------------
; DATOS suelto_dibujo_11AF: 24 por 16 puntos: no lo usa nadie
;   0x11af..0x1211  (98 bytes)
DATA_suelto_dibujo_11AF:
	defb 006h,010h,000h,000h,001h,00fh,00fh,008h,000h,001h,00fh,0f0h,0f0h,00eh,000h,00fh	; 11af  ................
	defb 0f0h,0f0h,0f0h,0c3h,001h,078h,078h,087h,0b4h,0e1h,001h,0f0h,0f0h,078h,0d2h,0a5h	; 11bf  .....xx......x..
	defb 001h,03ch,0f0h,087h,03ch,0e1h,002h,04bh,0f0h,02dh,05ah,0f0h,025h,03ch,03ch,0c3h	; 11cf  .<..<..K.-Z.%<<.
	defb 0b4h,0e1h,016h,0c3h,0c3h,0f0h,0f0h,0f0h,00fh,0f0h,03ch,03ch,0d2h,0f0h,078h,00fh	; 11df  ..........<<..x.
	defb 0c3h,0d2h,0a5h,0e1h,03ch,0f0h,00fh,03ch,03ch,0e1h,007h,0f0h,0f0h,0f0h,05ah,0c3h	; 11ef  ....<..<<.....Z.
	defb 001h,00fh,0f0h,0e1h,0b4h,00eh,000h,001h,00fh,0f0h,0c3h,008h,000h,000h,001h,00fh	; 11ff  ................
	defb 00eh,000h	; 120f

; ----------------------------------------------------------------------
; DATOS suelto_dibujo_1211: 16 por 16 puntos: no lo usa nadie
;   0x1211..0x1253  (66 bytes)
DATA_suelto_dibujo_1211:
	defb 004h,010h,000h,000h,000h,000h,000h,00fh,00fh,000h,003h,078h,0e1h,00ch,016h,0b4h	; 1211  ...........x....
	defb 0b4h,086h,025h,0f0h,0e1h,0c2h,03ch,0e1h,0f0h,04bh,05ah,0f0h,0a5h,02dh,078h,0f0h	; 1221  ..%...<..KZ..-x.
	defb 0d2h,02dh,078h,0b4h,0a5h,02dh,05ah,0f0h,04bh,02dh,03ch,0d2h,087h,04bh,034h,069h	; 1231  .-x..-Z.K-<..K4i
	defb 00fh,0c2h,016h,087h,01eh,086h,003h,078h,0e1h,00ch,000h,00fh,00fh,000h,000h,000h	; 1241  .......x........
	defb 000h,000h	; 1251

; ----------------------------------------------------------------------
; DATOS dibujo_1253: el tipo 23: 24 por 24 puntos, con su mascara
;   0x1253..0x12e5  (146 bytes)
DATA_dibujo_1253:
	defb 006h,018h,000h,001h,00fh,00fh,008h,000h,000h,007h,0f0h,0f0h,00eh,000h,000h,03ch	; 1253  ...............<
	defb 0f0h,0f0h,0c3h,000h,001h,078h,0f0h,0f0h,0a5h,008h,003h,0f0h,0f0h,0f0h,0d2h,00ch	; 1263  .....x..........
	defb 012h,0f0h,0f0h,0f0h,0a5h,084h,016h,0f0h,0f0h,0f0h,0c3h,086h,034h,0f0h,0f0h,0f0h	; 1273  ............4...
	defb 0e1h,04ah,034h,0f0h,0f0h,0f0h,0c3h,04ah,034h,0f0h,0f0h,0f0h,0a5h,04ah,034h,0f0h	; 1283  .J4....J4....J4.
	defb 0f0h,0f0h,0c3h,04ah,034h,0f0h,0f0h,0f0h,087h,04ah,034h,0f0h,0f0h,0f0h,04bh,04ah	; 1293  ...J4....J4...KJ
	defb 034h,0f0h,0f0h,0f0h,087h,04ah,034h,0f0h,0f0h,0d2h,00fh,04ah,016h,0f0h,0f0h,0e1h	; 12a3  4....J4....J....
	defb 087h,086h,012h,0f0h,0f0h,0d2h,00fh,084h,003h,0f0h,0f0h,0a5h,01eh,00ch,001h,05ah	; 12b3  ...............Z
	defb 0f0h,04bh,02dh,008h,000h,02dh,0a5h,087h,04bh,000h,000h,016h,01eh,00fh,086h,000h	; 12c3  .K-..-..K.......
	defb 000h,003h,0c3h,03ch,00ch,000h,000h,001h,03ch,0c3h,008h,000h,000h,000h,007h,00eh	; 12d3  ...<....<.......
	defb 000h,000h	; 12e3

; ----------------------------------------------------------------------
; DATOS dibujo_12E5: el tipo 23: 24 por 16 puntos, con su mascara
;   0x12e5..0x1347  (98 bytes)
DATA_dibujo_12E5:
	defb 006h,010h,000h,001h,00fh,00fh,008h,000h,000h,007h,0f0h,0f0h,00eh,000h,000h,03ch	; 12e5  ...............<
	defb 0f0h,0e1h,0c3h,000h,001h,078h,0f0h,0f0h,02dh,008h,003h,0f0h,0f0h,0f0h,096h,00ch	; 12f5  .....x..-.......
	defb 016h,0f0h,0f0h,0f0h,04bh,086h,03ch,0f0h,0f0h,0f0h,087h,04bh,078h,0f0h,0f0h,0f0h	; 1305  ....K.<....Kx...
	defb 04bh,02dh,078h,0f0h,0f0h,0f0h,087h,02dh,078h,0f0h,0f0h,0d2h,00fh,02dh,078h,0f0h	; 1315  K-x....-x....-x.
	defb 0f0h,0e1h,087h,02dh,03ch,0f0h,0f0h,05ah,00fh,04bh,016h,0f0h,0e1h,087h,00fh,086h	; 1325  ...-<..Z.K......
	defb 003h,0f0h,05ah,00fh,03ch,00ch,001h,03ch,0f0h,0f0h,0c3h,008h,000h,007h,00fh,00fh	; 1335  ..Z.<..<........
	defb 00eh,000h	; 1345

; ----------------------------------------------------------------------
; DATOS dibujo_1347: el tipo 23: 24 por 8 puntos, con su mascara
;   0x1347..0x1379  (50 bytes)
DATA_dibujo_1347:
	defb 006h,008h,000h,00fh,00fh,00fh,00fh,000h,003h,078h,0f0h,0f0h,0e1h,00ch,016h,0f0h	; 1347  .........x......
	defb 0f0h,0e1h,01eh,086h,03ch,0f0h,0f0h,0d2h,00fh,04bh,078h,0f0h,0f0h,0a5h,087h,02dh	; 1357  ....<....Kx....-
	defb 078h,0f0h,0d2h,05ah,00fh,069h,03ch,0f0h,0f0h,0f0h,0f0h,0c3h,007h,00fh,00fh,00fh	; 1367  x..Z.i<.........
	defb 00fh,00eh	; 1377

; ----------------------------------------------------------------------
; DATOS suelto_dibujo_1379: 32 por 24 puntos: no lo usa nadie
;   0x1379..0x143b  (194 bytes)
DATA_suelto_dibujo_1379:
	defb 008h,018h,001h,00ch,000h,000h,000h,000h,003h,008h,003h,087h,00eh,001h,00fh,000h	; 1379  ................
	defb 016h,00ch,016h,04bh,0c3h,00fh,0e1h,00dh,03ch,084h,016h,0d2h,03ch,03ch,03ch,087h	; 1389  ...K....<...<<<.
	defb 0d2h,084h,003h,0a5h,04bh,0c3h,04bh,0d2h,078h,084h,001h,02dh,02dh,00fh,096h,0d2h	; 1399  ....K.K.x..--...
	defb 0f0h,00ch,000h,00fh,096h,0a5h,03ch,087h,0e1h,008h,001h,03ch,078h,04bh,078h,03ch	; 13a9  ......<....<xKx<
	defb 00fh,000h,003h,0f0h,0f0h,0f0h,0c3h,0e1h,0c3h,008h,016h,0b4h,0f0h,096h,0b4h,0c3h	; 13b9  ................
	defb 078h,00eh,034h,069h,0f0h,0e1h,0f0h,0a5h,01eh,0c2h,034h,0f0h,0c3h,03ch,03ch,05ah	; 13c9  x.4i......4..<<Z
	defb 03ch,086h,016h,0f0h,00fh,096h,0f0h,0e1h,0b4h,00ch,025h,00fh,0d2h,04bh,0e1h,0f0h	; 13d9  <.........%..K..
	defb 0c3h,008h,025h,00fh,087h,01eh,078h,00fh,03ch,00ch,007h,087h,00fh,0f0h,0b4h,0f0h	; 13e9  ..%...x.<.......
	defb 0f0h,086h,001h,078h,0f0h,0d2h,0c3h,0e1h,0d2h,0c3h,000h,00fh,0c3h,0b4h,0f0h,078h	; 13f9  ...x...........x
	defb 03ch,069h,000h,001h,078h,0f0h,0b4h,0b4h,087h,0e1h,000h,000h,01eh,096h,0e1h,0d2h	; 1409  <i..x...........
	defb 0d2h,0e1h,000h,000h,003h,078h,05ah,0c3h,0f0h,0c3h,000h,000h,000h,01eh,0f0h,087h	; 1419  .....xZ.........
	defb 078h,00eh,000h,000h,000h,003h,00fh,00ch,00fh,008h,000h,000h,000h,000h,000h,000h	; 1429  x...............
	defb 000h,000h	; 1439

; ----------------------------------------------------------------------
; DATOS suelto_dibujo_143B: 32 por 24 puntos: no lo usa nadie
;   0x143b..0x14fd  (194 bytes)
DATA_suelto_dibujo_143B:
	defb 008h,018h,003h,008h,000h,000h,000h,000h,007h,000h,016h,00fh,00ch,003h,00eh,000h	; 143b  ................
	defb 02dh,008h,02dh,096h,087h,01eh,0c3h,00bh,078h,008h,03ch,0a5h,069h,069h,078h,01eh	; 144b  -.-.....x.<.iix.
	defb 0b4h,008h,016h,04bh,096h,087h,096h,0a5h,0f0h,008h,003h,04bh,04bh,01eh,03ch,0b4h	; 145b  ...K.......KK.<.
	defb 0e1h,008h,001h,01eh,03ch,04bh,078h,01eh,0c3h,000h,003h,0e1h,0e1h,087h,0e1h,069h	; 146b  ....<Kx........i
	defb 00fh,000h,034h,0b4h,0f0h,0f0h,096h,0d2h,0c3h,008h,078h,078h,078h,0f0h,0f0h,087h	; 147b  ..4.......xxx...
	defb 078h,00ch,03ch,0f0h,0f0h,096h,0f0h,04bh,00fh,084h,04bh,0f0h,087h,069h,069h,0a5h	; 148b  x.<....K..K..ii.
	defb 01eh,084h,04ah,00fh,069h,01eh,0b4h,0d2h,078h,00ch,004h,003h,04bh,069h,0d2h,0f0h	; 149b  ..J.i...x...Ki..
	defb 087h,008h,002h,02dh,00fh,096h,069h,00fh,069h,008h,025h,0d2h,096h,069h,0b4h,0f0h	; 14ab  ...-..i.i.%..i..
	defb 0f0h,00ch,078h,078h,078h,096h,0d2h,0d2h,0f0h,086h,01eh,0c3h,0a5h,078h,069h,0c3h	; 14bb  ..xxx........xi.
	defb 05ah,0c3h,003h,02dh,01eh,0e1h,078h,069h,02dh,0e1h,000h,016h,0f0h,0c3h,0d2h,0b4h	; 14cb  Z..-..xi-.......
	defb 096h,0e1h,000h,003h,069h,01eh,0b4h,01eh,0f0h,0c3h,000h,000h,01eh,0e1h,0c3h,00bh	; 14db  ....i...........
	defb 0f0h,00eh,000h,000h,003h,00fh,00eh,001h,00fh,008h,000h,000h,000h,000h,000h,000h	; 14eb  ................
	defb 000h,000h	; 14fb

; ----------------------------------------------------------------------
; DATOS suelto_dibujo_14FD: 24 por 16 puntos: no lo usa nadie
;   0x14fd..0x155f  (98 bytes)
DATA_suelto_dibujo_14FD:
	defb 006h,010h,000h,001h,00fh,00fh,008h,000h,000h,00fh,0d2h,078h,00fh,000h,003h,078h	; 14fd  ...........x...x
	defb 02dh,0f0h,0e1h,00ch,016h,096h,0d2h,0d2h,078h,086h,02dh,087h,05ah,0a5h,0f0h,04bh	; 150d  -.......x.-.Z..K
	defb 04bh,078h,0b4h,0f0h,0b4h,0a5h,069h,00fh,0b4h,05ah,0f0h,02dh,05ah,00fh,0b4h,0b4h	; 151d  Kx....i..Z.-Z...
	defb 0e1h,0a5h,04bh,0f0h,0b4h,069h,0d2h,02dh,069h,00fh,0b4h,0b4h,0e1h,02dh,05ah,087h	; 152d  ..K..i.-i....-Z.
	defb 0b4h,0d2h,04bh,069h,02dh,078h,0d2h,0f0h,087h,0c3h,016h,087h,05ah,0b4h,01eh,086h	; 153d  ..Ki-x......Z...
	defb 003h,078h,0e1h,0c3h,0e1h,00ch,000h,00fh,0d2h,078h,00fh,000h,000h,001h,00fh,00fh	; 154d  .x.......x......
	defb 008h,000h	; 155d

; ----------------------------------------------------------------------
; DATOS suelto_dibujo_155F: 24 por 24 puntos: no lo usa nadie
;   0x155f..0x15f1  (146 bytes)
DATA_suelto_dibujo_155F:
	defb 006h,018h,00fh,009h,007h,009h,00eh,007h,069h,00fh,03ch,00fh,0c3h,02dh,03ch,096h	; 155f  ........i.<..-<.
	defb 069h,01eh,087h,069h,016h,0e1h,05ah,03ch,01eh,0c3h,007h,0f0h,0a5h,0f0h,0b4h,086h	; 156f  i..i..Z<........
	defb 02dh,069h,078h,0b4h,0f0h,086h,016h,05ah,0c3h,0f0h,05ah,04bh,03ch,0b4h,01eh,069h	; 157f  -ix....Z..ZK<..i
	defb 0a5h,0e1h,007h,0e1h,04bh,0f0h,02dh,0c3h,016h,0c3h,0a5h,0b4h,078h,04bh,03ch,069h	; 158f  ....K.-.....xK<i
	defb 05ah,05ah,0e1h,0e1h,069h,0b4h,02dh,0b4h,0f0h,04bh,078h,096h,0d2h,0e1h,0c3h,0e1h	; 159f  ZZ..i.-..Kx.....
	defb 03ch,069h,078h,03ch,03ch,086h,007h,0f0h,096h,096h,0f0h,0c3h,03ch,087h,0e1h,069h	; 15af  <ix<<.......<..i
	defb 0f0h,069h,02dh,04bh,03ch,0b4h,0b4h,0a5h,007h,0a5h,096h,0f0h,0d2h,04bh,003h,05ah	; 15bf  .i-K<........K.Z
	defb 04bh,0f0h,0b4h,086h,001h,03ch,0b4h,069h,0f0h,0c3h,003h,087h,069h,0d2h,069h,0c3h	; 15cf  K....<.i....i.i.
	defb 016h,0f0h,0b4h,01eh,03ch,069h,003h,0d2h,0c3h,00fh,02dh,02dh,001h,00fh,00fh,001h	; 15df  ....<i....--....
	defb 007h,007h	; 15ef

; ----------------------------------------------------------------------
; DATOS dibujo_15F1: el tipo 9: 24 por 24 puntos, con su mascara
;   0x15f1..0x1683  (146 bytes)
DATA_dibujo_15F1:
	defb 006h,018h,000h,00fh,000h,001h,00fh,000h,005h,069h,00ch,003h,069h,008h,00fh,03ch	; 15f1  .........i..i..<
	defb 00fh,016h,0c3h,008h,04bh,03ch,0c3h,03ch,0c3h,00ch,078h,03ch,0b4h,069h,087h,086h	; 1601  ....K<.<..x<.i..
	defb 03ch,0d2h,0e1h,0f0h,0b4h,086h,016h,078h,0f0h,0f0h,078h,00ch,01eh,0f0h,0f0h,0d2h	; 1611  <......x..x.....
	defb 0e1h,008h,069h,0d2h,0b4h,03ch,078h,00eh,03ch,0f0h,0c3h,00fh,0d2h,087h,016h,0e1h	; 1621  ..i..<x.<.......
	defb 087h,04bh,078h,02dh,016h,0f0h,02dh,0a5h,03ch,0e1h,03ch,069h,05ah,05ah,05ah,0c3h	; 1631  .Kx-..-.<.<iZZZ.
	defb 016h,0f0h,02dh,0a5h,03ch,086h,02dh,0e1h,096h,04bh,078h,0c3h,05ah,0f0h,04bh,00fh	; 1641  ..-.<.-..Kx.Z.K.
	defb 0f0h,069h,03ch,0d2h,0a5h,03ch,0d2h,087h,03ch,0f0h,0e1h,0e1h,0f0h,00eh,016h,0f0h	; 1651  .i<..<..<.......
	defb 078h,0f0h,0d2h,086h,03ch,0b4h,0f0h,0d2h,0e1h,0c3h,069h,078h,0d2h,0e1h,0c3h,00eh	; 1661  x...<.....ix....
	defb 04bh,01eh,087h,0c3h,0c3h,00ch,00eh,03ch,00dh,04bh,069h,008h,004h,007h,008h,00eh	; 1671  K......<.Ki.....
	defb 00fh,000h	; 1681

; ----------------------------------------------------------------------
; DATOS suelto_dibujo_1683: 16 por 16 puntos: no lo usa nadie
;   0x1683..0x16c5  (66 bytes)
DATA_suelto_dibujo_1683:
	defb 004h,010h,000h,007h,00eh,00fh,001h,03ch,0e1h,069h,003h,0f0h,03ch,0a5h,012h,0e1h	; 1683  .......<.i..<...
	defb 00fh,0e1h,016h,0e1h,003h,069h,034h,0c3h,000h,00fh,03ch,0c2h,000h,000h,078h,0c2h	; 1693  .....i4...<...x.
	defb 007h,00eh,03ch,0c2h,03ch,0c3h,034h,0c2h,078h,0e1h,034h,0c3h,05ah,0e1h,016h,0e1h	; 16a3  ..<.<.4.x.4.Z...
	defb 01eh,0e1h,012h,0e1h,01eh,0c3h,003h,0f0h,03ch,086h,001h,03ch,0e1h,00ch,000h,007h	; 16b3  ........<..<....
	defb 00fh,000h	; 16c3

; ----------------------------------------------------------------------
; DATOS dibujo_16C5: el tipo 27: 16 por 16 puntos, con su mascara
;   0x16c5..0x1707  (66 bytes)
DATA_dibujo_16C5:
	defb 004h,010h,000h,003h,00fh,00eh,001h,01eh,0f0h,0c3h,007h,0f0h,0f0h,00eh,034h,0f0h	; 16c5  ..............4.
	defb 0e1h,008h,025h,078h,0c3h,000h,007h,03ch,0c2h,000h,002h,03ch,0c2h,000h,000h,034h	; 16d5  ..%x...<...<...4
	defb 0c2h,000h,000h,034h,0c2h,000h,000h,034h,0c2h,000h,000h,03ch,0c3h,000h,001h,078h	; 16e5  ...4...4...<...x
	defb 0e1h,008h,007h,0f0h,0f0h,00eh,03ch,0f0h,0f0h,0c3h,078h,00fh,00fh,00eh,00fh,008h	; 16f5  ......<...x.....
	defb 000h,000h	; 1705

; ----------------------------------------------------------------------
; DATOS suelto_dibujo_1707: 16 por 16 puntos: no lo usa nadie
;   0x1707..0x1749  (66 bytes)
DATA_suelto_dibujo_1707:
	defb 004h,010h,000h,00fh,007h,000h,001h,078h,069h,00ch,003h,0d2h,0d2h,086h,012h,096h	; 1707  .......xi.......
	defb 0c3h,0c2h,016h,087h,087h,0c3h,034h,085h,085h,0e1h,034h,087h,087h,0e1h,034h,0c3h	; 1717  ......4...4...4.
	defb 096h,0e1h,034h,0c3h,096h,0e1h,034h,0e1h,0b4h,0e1h,016h,0e1h,0b4h,0c3h,012h,0e1h	; 1727  ..4...4.........
	defb 0b4h,0c2h,012h,0e1h,096h,0c2h,016h,0c3h,096h,0c3h,034h,096h,0c3h,0e1h,007h,00dh	; 1737  ..........4.....
	defb 00dh,00fh	; 1747

; ----------------------------------------------------------------------
; DATOS dibujo_1749: el tipo 27: 16 por 16 puntos, con su mascara
;   0x1749..0x178b  (66 bytes)
DATA_dibujo_1749:
	defb 004h,010h,000h,007h,00eh,00fh,001h,03ch,0e1h,069h,003h,0e1h,01eh,0e1h,012h,0c3h	; 1749  .......<.i......
	defb 003h,0e1h,012h,086h,001h,069h,016h,084h,000h,00fh,034h,086h,00eh,000h,03ch,0c3h	; 1759  .....i....4...<.
	defb 04ah,000h,078h,0f0h,0c2h,000h,03ch,0c3h,04ah,000h,034h,086h,00eh,00fh,016h,086h	; 1769  J.x...<.J.4.....
	defb 001h,069h,012h,0c3h,003h,0e1h,003h,0e1h,01eh,0e1h,001h,03ch,0e1h,069h,000h,007h	; 1779  .i.........<.i..
	defb 00eh,00fh	; 1789

; ----------------------------------------------------------------------
; DATOS dibujo_178B: el tipo 30: 16 por 16 puntos, con su mascara
;   0x178b..0x17cd  (66 bytes)
DATA_dibujo_178B:
	defb 004h,010h,000h,007h,00fh,000h,001h,03ch,0e1h,00ch,003h,0e1h,03ch,086h,012h,0c3h	; 178b  .......<....<...
	defb 016h,0c2h,016h,086h,003h,0c3h,034h,084h,001h,0e1h,03ch,086h,003h,0e1h,078h,0c2h	; 179b  ......4...<...x.
	defb 016h,0e1h,03ch,086h,003h,0e1h,034h,084h,001h,0e1h,034h,084h,001h,0e1h,034h,086h	; 17ab  ..<...4...4...4.
	defb 003h,0e1h,016h,0c3h,016h,0c3h,003h,0e1h,03ch,086h,001h,03ch,0e1h,00ch,000h,007h	; 17bb  ........<..<....
	defb 00fh,000h	; 17cb

; ----------------------------------------------------------------------
; DATOS dibujo_17CD: el tipo 30: 16 por 16 puntos, con su mascara
;   0x17cd..0x180f  (66 bytes)
DATA_dibujo_17CD:
	defb 004h,010h,00fh,00eh,003h,00fh,078h,0c2h,012h,0e1h,078h,0c2h,012h,0e1h,03ch,086h	; 17cd  ......x...x...<.
	defb 003h,0c3h,034h,084h,001h,0c2h,016h,0c2h,012h,086h,012h,0c2h,012h,084h,012h,0c3h	; 17dd  ..4.............
	defb 016h,084h,003h,0e1h,034h,00ch,001h,0e1h,034h,008h,001h,0e1h,03ch,008h,001h,078h	; 17ed  ....4...4...<..x
	defb 069h,008h,000h,078h,069h,000h,001h,078h,0e1h,008h,001h,0f0h,0f0h,008h,001h,00fh	; 17fd  i..xi..x........
	defb 00fh,008h	; 180d

; ----------------------------------------------------------------------
; DATOS dibujo_180F: el tipo 27: 16 por 16 puntos, con su mascara
;   0x180f..0x1851  (66 bytes)
DATA_dibujo_180F:
	defb 004h,010h,00fh,00fh,00fh,008h,078h,0d2h,0f0h,00eh,03ch,0b4h,03ch,0c3h,034h,0e1h	; 180f  ......x...<.<.4.
	defb 01eh,0e1h,034h,0c3h,003h,0e1h,034h,086h,003h,0e1h,034h,0c3h,016h,0e1h,034h,0e1h	; 181f  ..4...4...4...4.
	defb 03ch,0c3h,034h,0b4h,0f0h,00eh,034h,096h,0e1h,008h,034h,087h,0f0h,00ch,034h,085h	; 182f  <.4...4...4...4.
	defb 078h,086h,034h,084h,078h,087h,03ch,086h,03ch,0a5h,078h,0c2h,016h,0c3h,00fh,00eh	; 183f  x.4.x.<.<.x.....
	defb 003h,00eh	; 184f

; ----------------------------------------------------------------------
; DATOS dibujo_1851: el tipo 27: 16 por 16 puntos, con su mascara
;   0x1851..0x1893  (66 bytes)
DATA_dibujo_1851:
	defb 004h,010h,00fh,00fh,00fh,008h,078h,0d2h,0f0h,00eh,03ch,0b4h,03ch,0c3h,034h,0e1h	; 1851  ......x...<.<.4.
	defb 01eh,0e1h,034h,0c3h,003h,0e1h,034h,086h,003h,0e1h,034h,0c3h,016h,0e1h,034h,0e1h	; 1861  ..4...4...4...4.
	defb 03ch,0c3h,034h,0b4h,0f0h,00eh,034h,087h,00fh,008h,034h,084h,000h,000h,034h,084h	; 1871  <.4...4...4...4.
	defb 000h,000h,034h,084h,000h,000h,03ch,086h,000h,000h,078h,0c2h,000h,000h,00fh,00eh	; 1881  ..4...<...x.....
	defb 000h,000h	; 1891

; ----------------------------------------------------------------------
; DATOS dibujo_1893: el tipo 27: 16 por 16 puntos, con su mascara
;   0x1893..0x18d5  (66 bytes)
DATA_dibujo_1893:
	defb 004h,010h,000h,007h,00fh,007h,001h,03ch,0e1h,069h,003h,0e1h,01eh,0e1h,012h,0c3h	; 1893  .......<.i......
	defb 003h,0e1h,012h,0c3h,001h,069h,012h,0e1h,008h,00fh,012h,0f0h,00fh,008h,003h,0f0h	; 18a3  .....i..........
	defb 0f0h,00eh,001h,03ch,0f0h,0c3h,000h,007h,03ch,0e1h,007h,008h,016h,0e1h,034h,00ch	; 18b3  ...<....<.....4.
	defb 003h,0e1h,034h,086h,003h,0e1h,034h,04bh,01eh,0c3h,034h,03ch,0f0h,00eh,007h,00bh	; 18c3  ..4...4K..4<....
	defb 00fh,008h	; 18d3

; ----------------------------------------------------------------------
; DATOS dibujo_18D5: el tipo 27: 16 por 16 puntos, con su mascara
;   0x18d5..0x1917  (66 bytes)
DATA_dibujo_18D5:
	defb 004h,010h,00fh,00fh,00fh,008h,078h,0d2h,0f0h,00eh,03ch,0b4h,03ch,0c3h,034h,0e1h	; 18d5  ......x...<.<.4.
	defb 01eh,0e1h,034h,0c3h,012h,0e1h,034h,086h,003h,0e1h,034h,087h,00fh,069h,034h,0c3h	; 18e5  ..4...4...4..i4.
	defb 0c2h,02dh,034h,0f0h,0c2h,007h,034h,0c3h,0c2h,000h,034h,087h,04ah,000h,034h,084h	; 18f5  .-4...4...4.J.4.
	defb 00eh,000h,034h,084h,000h,000h,03ch,086h,000h,000h,078h,0c2h,000h,000h,00fh,00eh	; 1905  ..4...<...x.....
	defb 000h,000h	; 1915

; ----------------------------------------------------------------------
; DATOS suelto_dibujo_1917: 16 por 16 puntos: no lo usa nadie
;   0x1917..0x1959  (66 bytes)
DATA_suelto_dibujo_1917:
	defb 004h,010h,001h,00fh,00fh,008h,003h,0f0h,0f0h,00ch,016h,069h,0e1h,008h,003h,069h	; 1917  ...........i...i
	defb 0e1h,000h,001h,0e1h,0e1h,008h,001h,0c3h,078h,008h,003h,0c2h,05ah,008h,012h,0c3h	; 1927  ........x...Z...
	defb 02dh,00ch,012h,0e1h,0d2h,084h,016h,0f0h,0b4h,084h,034h,0b4h,03ch,086h,034h,00fh	; 1937  -.........4.<.4.
	defb 01eh,0c2h,03ch,00dh,016h,0c3h,078h,086h,03ch,0e1h,078h,0c2h,078h,0e1h,00fh,00eh	; 1947  ..<...x.<.x.x...
	defb 00fh,00fh	; 1957

; ----------------------------------------------------------------------
; DATOS dibujo_1959: el tipo 30: 16 por 16 puntos, con su mascara
;   0x1959..0x199b  (66 bytes)
DATA_dibujo_1959:
	defb 004h,010h,00fh,00fh,008h,000h,078h,0f0h,008h,000h,03ch,0e1h,008h,000h,034h,0c3h	; 1959  ......x...<...4.
	defb 000h,000h,034h,0c2h,000h,000h,034h,086h,000h,000h,034h,084h,000h,000h,034h,084h	; 1969  ..4...4...4...4.
	defb 000h,000h,034h,084h,000h,000h,034h,084h,000h,00fh,034h,084h,001h,069h,034h,086h	; 1979  ..4...4...4..i4.
	defb 003h,0e1h,034h,0c3h,01eh,0e1h,03ch,0f0h,0f0h,0e1h,078h,0b4h,0f0h,0e1h,00fh,00fh	; 1989  ..4...<...x.....
	defb 00fh,00fh	; 1999

; ----------------------------------------------------------------------
; DATOS dibujo_199B: el tipo 20: 32 por 16 puntos, con su mascara
;   0x199b..0x1a1d  (130 bytes)
DATA_dibujo_199B:
	defb 008h,010h,000h,000h,000h,000h,003h,00dh,002h,008h,000h,000h,000h,000h,03ch,0d2h	; 199b  ..............<.
	defb 02dh,086h,000h,000h,000h,00bh,0e1h,078h,0f0h,069h,000h,000h,003h,0b4h,096h,087h	; 19ab  -......x.i......
	defb 0b4h,0c2h,000h,001h,03ch,05ah,069h,069h,078h,086h,000h,016h,0c3h,0a5h,0c3h,03ch	; 19bb  ....<Ziix......<
	defb 05ah,069h,001h,078h,0b4h,02dh,087h,0a5h,0d2h,0c2h,012h,0f0h,04bh,0d2h,04bh,01eh	; 19cb  Zi.x.-......K.K.
	defb 0b4h,00ch,034h,0f0h,0f0h,0e1h,0a5h,0e1h,05ah,0c2h,078h,0f0h,087h,0f0h,05ah,096h	; 19db  ..4.....Z.x...Z.
	defb 0a5h,084h,078h,0f0h,02dh,03ch,05ah,069h,0d2h,008h,034h,0e1h,078h,087h,03ch,0c3h	; 19eb  ..x.-<Zi..4.x.<.
	defb 069h,084h,003h,0f0h,01eh,0f0h,05ah,0a5h,0c3h,00ah,000h,00fh,001h,00fh,005h,0d2h	; 19fb  i.....Z.........
	defb 0f0h,02dh,000h,000h,000h,000h,000h,03ch,0b4h,0c2h,000h,000h,000h,000h,000h,003h	; 1a0b  .-.....<........
	defb 00bh,00ch	; 1a1b

; ----------------------------------------------------------------------
; DATOS dibujo_1A1D: el tipo 20: 48 por 16 puntos, con su mascara
;   0x1a1d..0x1adf  (194 bytes)
DATA_dibujo_1A1D:
	defb 00ch,010h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1a1d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,007h,008h,000h,000h,000h,000h	; 1a2d  ................
	defb 000h,000h,000h,000h,000h,000h,078h,084h,000h,000h,000h,000h,000h,000h,000h,001h	; 1a3d  ......x.........
	defb 00fh,000h,0f0h,04bh,008h,000h,000h,000h,000h,000h,003h,01eh,0f0h,00ch,0f0h,0b4h	; 1a4d  ...K............
	defb 087h,00fh,000h,000h,003h,00fh,03ch,0e1h,00fh,0c2h,0f0h,0f0h,078h,0f0h,00fh,00fh	; 1a5d  ......<.....x...
	defb 03ch,0f0h,0f0h,0f0h,0a5h,069h,069h,0f0h,0f0h,0e1h,0f0h,0f0h,0d2h,0f0h,0f0h,0f0h	; 1a6d  <....ii.........
	defb 05ah,02dh,016h,0d2h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0e1h,02dh,001h,03ch	; 1a7d  Z-...........-.<
	defb 078h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0b4h,0d2h,069h,000h,003h,0f0h,05ah,0d2h,0f0h	; 1a8d  x........i...Z..
	defb 0f0h,0f0h,0d2h,0c3h,0a5h,0c2h,000h,000h,00fh,0b4h,02dh,03ch,0d2h,078h,02dh,02dh	; 1a9d  ..........-<.x--
	defb 05ah,00ch,000h,000h,000h,00bh,0d2h,04bh,02dh,087h,096h,05ah,00dh,000h,000h,000h	; 1aad  Z......K-..Z....
	defb 000h,000h,03ch,0b4h,05ah,05ah,069h,085h,000h,000h,000h,000h,000h,000h,003h,0d2h	; 1abd  ..<.ZZi.........
	defb 0a5h,0a5h,086h,008h,000h,000h,000h,000h,000h,000h,000h,00dh,00ah,00ah,008h,000h	; 1acd  ................
	defb 000h,000h	; 1add

; ----------------------------------------------------------------------
; DATOS dibujo_1ADF: el tipo 20: 40 por 16 puntos, con su mascara
;   0x1adf..0x1b81  (162 bytes)
DATA_dibujo_1ADF:
	defb 00ah,010h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,003h,00fh,00fh	; 1adf  ................
	defb 00eh,000h,000h,000h,000h,000h,000h,03ch,0a5h,0a5h,0a5h,003h,00fh,00fh,00eh,000h	; 1aef  .......<........
	defb 001h,0d2h,05ah,05ah,05ah,03ch,0f0h,0d2h,02dh,008h,012h,0a5h,0a5h,0a5h,087h,0e1h	; 1aff  ..ZZZ<..-.......
	defb 00fh,0e1h,05ah,084h,012h,096h,05ah,05ah,03ch,087h,04bh,03ch,0a5h,0c2h,012h,0a5h	; 1b0f  ..Z...ZZ<.K<....
	defb 0a5h,0a5h,069h,02dh,0b4h,00fh,0d2h,069h,001h,0d2h,05ah,04bh,0c3h,05ah,05ah,087h	; 1b1f  ..i-...i..ZK.ZZ.
	defb 03ch,0a5h,001h,0c3h,0a5h,096h,087h,0a5h,0a5h,0c3h,003h,0e1h,000h,069h,05ah,03ch	; 1b2f  <............iZ<
	defb 01eh,05ah,078h,00ch,000h,02dh,000h,069h,0a5h,069h,02dh,0a5h,0c3h,000h,000h,002h	; 1b3f  .Zx..-.i.i-.....
	defb 000h,034h,04bh,0c3h,05ah,078h,00ch,000h,000h,000h,000h,034h,096h,087h,0a5h,0c3h	; 1b4f  .4K.Zx.....4....
	defb 000h,000h,000h,000h,000h,012h,05ah,01eh,078h,00ch,000h,000h,000h,000h,000h,030h	; 1b5f  ......Z.x......0
	defb 0b4h,02dh,0c3h,000h,000h,000h,000h,000h,000h,010h,0e1h,05ah,084h,000h,000h,000h	; 1b6f  .-.........Z....
	defb 000h,000h	; 1b7f

; ----------------------------------------------------------------------
; DATOS dibujo_1B81: el tipo 20: 40 por 16 puntos, con su mascara
;   0x1b81..0x1c23  (162 bytes)
DATA_dibujo_1B81:
	defb 00ah,010h,001h,00fh,00fh,00fh,000h,000h,000h,000h,000h,000h,012h,069h,0d2h,05ah	; 1b81  .............i.Z
	defb 00ch,000h,000h,000h,000h,000h,025h,0b4h,0a5h,0a5h,0c3h,000h,000h,000h,000h,000h	; 1b91  ......%.........
	defb 034h,00fh,0d2h,05ah,03ch,008h,000h,000h,000h,000h,012h,0e1h,04bh,087h,00fh,00fh	; 1ba1  4..Z<.......K...
	defb 00fh,00fh,00eh,000h,001h,00eh,078h,03ch,0f0h,0f0h,05ah,05ah,069h,000h,000h,000h	; 1bb1  ......x<..ZZi...
	defb 007h,0f0h,0a5h,03ch,0a5h,0a5h,0b4h,008h,000h,000h,000h,078h,05ah,00fh,0d2h,05ah	; 1bc1  ...<.......xZ..Z
	defb 05ah,008h,000h,000h,000h,070h,0a5h,084h,069h,0a5h,0b4h,008h,000h,000h,000h,010h	; 1bd1  Z....p..i.......
	defb 0c2h,008h,025h,05ah,069h,000h,000h,000h,000h,000h,004h,000h,012h,02dh,0c2h,000h	; 1be1  ..%Zi........-..
	defb 000h,000h,000h,000h,000h,000h,012h,05ah,084h,000h,000h,000h,000h,000h,000h,000h	; 1bf1  .......Z........
	defb 001h,0e1h,008h,000h,000h,000h,000h,000h,000h,000h,001h,086h,000h,000h,000h,000h	; 1c01  ................
	defb 000h,000h,000h,000h,000h,008h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1c11  ................
	defb 000h,000h	; 1c21

; ----------------------------------------------------------------------
; DATOS dibujo_1C23: el tipo 20: 48 por 24 puntos, con su mascara
;   0x1c23..0x1d45  (290 bytes)
DATA_dibujo_1C23:
	defb 00ch,018h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1c23  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1c33  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,007h,001h,00fh,00eh,000h,000h	; 1c43  ................
	defb 000h,000h,000h,000h,000h,000h,078h,01ah,05ah,069h,008h,000h,000h,000h,000h,000h	; 1c53  ......x.Zi......
	defb 000h,001h,0c3h,02dh,0a5h,0b4h,086h,000h,000h,000h,000h,000h,000h,000h,03ch,096h	; 1c63  ...-..........<.
	defb 05ah,05ah,069h,000h,000h,000h,000h,000h,000h,000h,003h,0c3h,0a5h,0a5h,0b4h,008h	; 1c73  ZZi.............
	defb 000h,000h,000h,000h,000h,000h,000h,069h,05ah,05ah,05ah,008h,000h,000h,000h,000h	; 1c83  .......iZZZ.....
	defb 000h,000h,000h,034h,02dh,0a5h,0a5h,084h,000h,000h,000h,000h,000h,000h,000h,012h	; 1c93  ...4-...........
	defb 096h,05ah,05ah,084h,000h,000h,000h,000h,000h,000h,000h,001h,087h,0a5h,0a5h,0c2h	; 1ca3  .ZZ.............
	defb 000h,000h,000h,000h,000h,00ch,000h,001h,0d2h,05ah,05ah,04ah,000h,000h,000h,000h	; 1cb3  .........ZZJ....
	defb 001h,0c3h,004h,000h,04bh,0a5h,0a5h,0a5h,000h,000h,000h,000h,012h,096h,04bh,000h	; 1cc3  ....K.........K.
	defb 069h,05ah,05ah,069h,000h,000h,000h,000h,034h,02dh,0b4h,00eh,034h,02dh,0a5h,0b4h	; 1cd3  iZZi....4-..4-..
	defb 008h,000h,000h,000h,069h,05ah,078h,0c2h,012h,096h,05ah,05ah,008h,000h,000h,001h	; 1ce3  ....iZx...ZZ....
	defb 0c3h,03ch,0c3h,00ch,001h,0c3h,0a5h,0a5h,084h,000h,000h,012h,087h,0e1h,00ch,000h	; 1cf3  .<..............
	defb 000h,069h,01eh,05ah,04ah,000h,000h,034h,03ch,00eh,000h,000h,000h,034h,087h,02dh	; 1d03  .i.ZJ..4<....4.-
	defb 0a5h,000h,000h,003h,003h,000h,000h,000h,000h,003h,0f0h,087h,01eh,00ch,000h,000h	; 1d13  ................
	defb 000h,000h,000h,000h,000h,000h,00fh,0f0h,0f0h,0c2h,000h,000h,000h,000h,000h,000h	; 1d23  ................
	defb 000h,000h,000h,00fh,00fh,00ch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1d33  ................
	defb 000h,000h	; 1d43

; ----------------------------------------------------------------------
; DATOS suelto_dibujo_1D45: 16 por 8 puntos: no lo usa nadie
;   0x1d45..0x1d67  (34 bytes)
DATA_suelto_dibujo_1D45:
	defb 004h,008h,000h,00fh,00fh,000h,003h,0f0h,0f0h,00ch,034h,00fh,05ah,0c2h,069h,02dh	; 1d45  ..........4.Z.i-
	defb 0f0h,069h,069h,05ah,078h,0e1h,034h,02dh,0a5h,0c2h,003h,0f0h,0f0h,00ch,000h,00fh	; 1d55  .iiZx.4-........
	defb 00fh,000h	; 1d65

; ----------------------------------------------------------------------
; DATOS suelto_dibujo_1D67: 24 por 16 puntos: no lo usa nadie
;   0x1d67..0x1dc9  (98 bytes)
DATA_suelto_dibujo_1D67:
	defb 006h,010h,000h,000h,00ch,000h,000h,000h,000h,008h,04ah,000h,00eh,000h,001h,00dh	; 1d67  ..........J.....
	defb 04ah,001h,04bh,000h,003h,085h,0c3h,003h,0e1h,008h,012h,085h,0e1h,016h,0c3h,00eh	; 1d77  J.K.............
	defb 016h,087h,0e1h,03ch,087h,0c3h,034h,0c3h,0f0h,078h,0b4h,084h,034h,0c3h,0f0h,0f0h	; 1d87  ...<..4..x..4...
	defb 078h,00ah,034h,0e1h,069h,096h,0f0h,02dh,016h,0f0h,0f0h,04bh,0e1h,069h,012h,0f0h	; 1d97  x.4.i..-...K.i..
	defb 0e1h,0a5h,069h,0c3h,003h,0f0h,0d2h,04bh,078h,0c2h,003h,0f0h,0e1h,0a5h,0b4h,086h	; 1da7  ..i....Kx.......
	defb 016h,0f0h,0b4h,05ah,078h,0c3h,03ch,03ch,0c3h,0f0h,0b4h,02dh,007h,00bh,00eh,00fh	; 1db7  ...Zx.<<...-....
	defb 00bh,006h	; 1dc7

; ----------------------------------------------------------------------
; DATOS suelto_dibujo_1DC9: 24 por 24 puntos: no lo usa nadie
;   0x1dc9..0x1e5b  (146 bytes)
DATA_suelto_dibujo_1DC9:
	defb 006h,018h,000h,007h,00fh,008h,000h,000h,000h,078h,0f0h,087h,008h,000h,001h,0f0h	; 1dc9  .........x......
	defb 0f0h,0f0h,086h,000h,012h,0f0h,0f0h,0f0h,0e1h,008h,012h,0f0h,0f0h,0f0h,0f0h,084h	; 1dd9  ................
	defb 034h,0f0h,0f0h,00fh,078h,0c2h,034h,0f0h,00fh,000h,016h,0c2h,034h,087h,0f0h,008h	; 1de9  4...x.4.....4...
	defb 001h,0e1h,025h,03ch,0e1h,000h,000h,069h,002h,034h,0e1h,000h,000h,069h,000h,034h	; 1df9  ..%<...i.4...i.4
	defb 0f0h,008h,000h,069h,000h,012h,0f0h,084h,000h,069h,000h,001h,0f0h,0c2h,000h,069h	; 1e09  ...i.....i.....i
	defb 000h,000h,078h,0c2h,000h,069h,000h,000h,078h,0c2h,000h,069h,000h,000h,078h,0c2h	; 1e19  ..x..i..x..i..x.
	defb 000h,069h,000h,000h,078h,084h,000h,069h,000h,000h,078h,008h,000h,069h,000h,001h	; 1e29  .i..x..i..x..i..
	defb 00fh,000h,001h,0e1h,000h,016h,0e1h,008h,016h,0c2h,000h,078h,0f0h,085h,078h,00ch	; 1e39  ...........x..x.
	defb 001h,0f0h,096h,0d2h,0c3h,000h,012h,0c3h,009h,0f0h,00ch,000h,034h,00ch,000h,04bh	; 1e49  ............4..K
	defb 000h,000h	; 1e59

; ----------------------------------------------------------------------
; DATOS suelto_dibujo_1E5B: 24 por 24 puntos: no lo usa nadie
;   0x1e5b..0x1eed  (146 bytes)
DATA_suelto_dibujo_1E5B:
	defb 006h,018h,000h,000h,003h,0c3h,000h,000h,000h,000h,03ch,03ch,00ch,000h,000h,003h	; 1e5b  ..........<<....
	defb 0e1h,078h,0c3h,000h,000h,034h,0d2h,0f0h,0f0h,008h,000h,078h,0a5h,03ch,0f0h,084h	; 1e6b  .x...4.....x.<..
	defb 001h,0f0h,086h,003h,0f0h,0c2h,012h,0f0h,084h,000h,03ch,0e1h,034h,0f0h,084h,000h	; 1e7b  ..........<.4...
	defb 012h,0e1h,034h,0f0h,084h,000h,001h,0e1h,034h,0f0h,084h,000h,000h,069h,034h,0f0h	; 1e8b  ..4.....4....i4.
	defb 084h,000h,000h,069h,034h,0f0h,084h,000h,000h,069h,034h,0f0h,084h,000h,000h,069h	; 1e9b  ...i4....i4....i
	defb 034h,0f0h,084h,000h,000h,069h,034h,0f0h,0c2h,000h,000h,069h,034h,0f0h,0e1h,000h	; 1eab  4....i4....i4...
	defb 000h,069h,034h,0f0h,0f0h,008h,000h,069h,012h,0f0h,0f0h,084h,000h,069h,001h,0f0h	; 1ebb  .i4....i.....i..
	defb 0f0h,0c3h,001h,0e1h,000h,078h,0f0h,0f0h,01eh,0c2h,000h,034h,0f0h,0f0h,0f0h,00ch	; 1ecb  .....x.....4....
	defb 000h,003h,0f0h,0f0h,0c3h,000h,000h,000h,03ch,0f0h,00ch,000h,000h,000h,003h,0c3h	; 1edb  ........<.......
	defb 000h,000h	; 1eeb

; ----------------------------------------------------------------------
; DATOS suelto_dibujo_1EED: 24 por 24 puntos: no lo usa nadie
;   0x1eed..0x1f7f  (146 bytes)
DATA_suelto_dibujo_1EED:
	defb 006h,018h,003h,000h,000h,000h,03ch,008h,034h,008h,000h,003h,0f0h,084h,078h,084h	; 1eed  ......<.4.....x.
	defb 000h,034h,0f0h,0c2h,034h,0c2h,000h,003h,0f0h,0c2h,034h,0c2h,000h,000h,078h,0e1h	; 1efd  .4..4.....4...x.
	defb 034h,0e1h,000h,006h,034h,0e1h,034h,0e1h,000h,069h,012h,0e1h,034h,0e1h,001h,0f0h	; 1f0d  4...4.4..i..4...
	defb 01ah,0e1h,034h,0e1h,012h,0f0h,01ah,0e1h,034h,0e1h,001h,0f0h,009h,0e1h,034h,0e1h	; 1f1d  ..4.....4.....4.
	defb 001h,0f0h,009h,0e1h,034h,0e1h,001h,0f0h,009h,0e1h,034h,0e1h,001h,0f0h,009h,0e1h	; 1f2d  ....4.....4.....
	defb 034h,0e1h,001h,0f0h,008h,069h,034h,0e1h,001h,0f0h,008h,069h,034h,0e1h,001h,0f0h	; 1f3d  4....i4....i4...
	defb 008h,069h,034h,0e1h,001h,0f0h,008h,069h,034h,0e1h,001h,0f0h,008h,069h,034h,0e1h	; 1f4d  .i4....i4....i4.
	defb 001h,0f0h,008h,069h,034h,0e1h,001h,0f0h,008h,069h,034h,0e1h,001h,0f0h,085h,0e1h	; 1f5d  ...i4....i4.....
	defb 012h,0f0h,01ah,0b4h,0d2h,0c2h,001h,0f0h,0b4h,01ah,0f0h,00ch,000h,03ch,0e1h,001h	; 1f6d  .............<..
	defb 0c3h,000h	; 1f7d

; ----------------------------------------------------------------------
; DATOS suelto_dibujo_1F7F: 24 por 24 puntos: no lo usa nadie
;   0x1f7f..0x2011  (146 bytes)
DATA_suelto_dibujo_1F7F:
	defb 006h,018h,000h,000h,003h,0c3h,000h,000h,000h,000h,03ch,03ch,00ch,000h,000h,003h	; 1f7f  ..........<<....
	defb 0c3h,0f0h,0c3h,000h,000h,03ch,0b4h,0f0h,0f0h,008h,001h,0f0h,04bh,01eh,0f0h,084h	; 1f8f  .....<......K...
	defb 012h,0e1h,084h,001h,078h,0c2h,012h,0e1h,008h,000h,034h,0c2h,012h,0e1h,000h,000h	; 1f9f  ....x.....4.....
	defb 012h,0c2h,012h,0e1h,000h,000h,034h,0c2h,012h,0e1h,000h,001h,078h,084h,012h,0e1h	; 1faf  ......4.....x...
	defb 000h,016h,0e1h,008h,012h,0e1h,001h,078h,086h,000h,012h,0e1h,016h,0e1h,008h,000h	; 1fbf  .......x........
	defb 012h,0e1h,078h,01eh,084h,000h,012h,0e1h,0c3h,0f0h,0c2h,000h,012h,0e1h,084h,078h	; 1fcf  ..x............x
	defb 0e1h,000h,012h,0e1h,008h,034h,0f0h,008h,012h,0e1h,000h,012h,0f0h,008h,012h,0e1h	; 1fdf  .....4..........
	defb 000h,012h,0f0h,084h,012h,0e1h,00ch,001h,0f0h,084h,012h,0d2h,0c2h,001h,0f0h,0c2h	; 1fef  ................
	defb 012h,0f0h,069h,000h,078h,0e1h,012h,0e1h,034h,008h,078h,0c2h,001h,0c2h,003h,000h	; 1fff  ..i.x...4.x.....
	defb 034h,00ch	; 200f

; ----------------------------------------------------------------------
; DATOS suelto_dibujo_2011: 24 por 24 puntos: no lo usa nadie
;   0x2011..0x20a3  (146 bytes)
DATA_suelto_dibujo_2011:
	defb 006h,018h,000h,03ch,0c2h,000h,000h,069h,003h,0f0h,0e1h,000h,003h,0c2h,034h,0f0h	; 2011  ...<...i......4.
	defb 0f0h,00fh,03ch,0c2h,012h,0f0h,0f0h,0f0h,0f0h,084h,001h,0f0h,0f0h,0f0h,0f0h,008h	; 2021  ..<.............
	defb 000h,03ch,0f0h,0f0h,0c3h,000h,000h,003h,00fh,00fh,00ch,000h,000h,000h,001h,0f0h	; 2031  .<..............
	defb 008h,000h,000h,000h,012h,0e1h,000h,000h,000h,000h,034h,0e1h,000h,000h,000h,000h	; 2041  ..........4.....
	defb 034h,0e1h,000h,000h,000h,000h,034h,0f0h,008h,000h,000h,000h,012h,0f0h,084h,000h	; 2051  4.....4.........
	defb 000h,000h,001h,0f0h,0c2h,000h,000h,000h,000h,078h,0c2h,000h,000h,000h,000h,078h	; 2061  .........x.....x
	defb 0c2h,000h,000h,000h,000h,078h,0c2h,000h,000h,001h,008h,078h,084h,000h,000h,012h	; 2071  .....x.....x....
	defb 084h,078h,008h,00ch,000h,03ch,0c3h,0c3h,003h,0c2h,003h,0f0h,0f0h,00fh,03ch,084h	; 2081  .x...<........<.
	defb 034h,0f0h,0f0h,0f0h,0f0h,084h,012h,0f0h,0f0h,0f0h,0f0h,008h,001h,0f0h,0f0h,0f0h	; 2091  4...............
	defb 0c3h,000h	; 20a1

; ----------------------------------------------------------------------
; DATOS suelto_dibujo_20A3: 24 por 24 puntos: no lo usa nadie
;   0x20a3..0x2135  (146 bytes)
DATA_suelto_dibujo_20A3:
	defb 006h,018h,000h,000h,012h,0c3h,000h,000h,000h,000h,03ch,0f0h,00ch,000h,000h,003h	; 20a3  ..........<.....
	defb 0f0h,0f0h,0c3h,000h,000h,03ch,0f0h,0f0h,0f0h,008h,001h,0f0h,00fh,0f0h,0f0h,084h	; 20b3  .....<..........
	defb 012h,0e1h,000h,078h,0f0h,0c2h,034h,0c2h,000h,034h,0f0h,0e1h,034h,0c2h,000h,012h	; 20c3  ...x..4..4..4...
	defb 0f0h,0e1h,034h,0c2h,000h,001h,0f0h,0c2h,034h,0e1h,000h,001h,0f0h,00ch,012h,0f0h	; 20d3  ..4.....4.......
	defb 008h,000h,069h,000h,001h,0f0h,087h,00ch,04ah,000h,000h,03ch,0f0h,0c3h,004h,000h	; 20e3  ..i.....J..<....
	defb 000h,003h,0f0h,0f0h,00fh,000h,000h,000h,03ch,0f0h,0f0h,00ch,000h,000h,003h,0f0h	; 20f3  ........<.......
	defb 0f0h,0c2h,000h,00ch,000h,078h,0f0h,0e1h,001h,0c2h,000h,034h,0f0h,0e1h,012h,0e1h	; 2103  .....x.....4....
	defb 000h,012h,0f0h,0e1h,034h,0b4h,008h,001h,0f0h,0c2h,034h,0b4h,084h,001h,0f0h,084h	; 2113  ....4.....4.....
	defb 034h,01ah,0c3h,012h,0e1h,008h,025h,001h,078h,03ch,086h,000h,002h,000h,016h,0e1h	; 2123  4.....%.x<......
	defb 008h,000h	; 2133

; ----------------------------------------------------------------------
; DATOS dibujo_2135: el tipo 1: 16 por 8 puntos, con su mascara
;   0x2135..0x2157  (34 bytes)
DATA_dibujo_2135:
	defb 004h,008h,000h,00fh,00fh,00ch,003h,078h,0f0h,086h,016h,087h,0b4h,04bh,02dh,01eh	; 2135  .......x.....K-.
	defb 078h,0a5h,04bh,00fh,0f0h,0e1h,069h,00fh,05ah,0c3h,03ch,0f0h,0f0h,00eh,007h,00fh	; 2145  x.K...i.Z.<.....
	defb 00fh,008h	; 2155

; ----------------------------------------------------------------------
; DATOS dibujo_2157: el tipo 1: 24 por 8 puntos, con su mascara
;   0x2157..0x2189  (50 bytes)
DATA_dibujo_2157:
	defb 006h,008h,000h,001h,00ch,000h,000h,00eh,000h,007h,0c2h,000h,007h,069h,001h,03ch	; 2157  .............i.<
	defb 0e1h,003h,03ch,086h,007h,0d2h,0f0h,01eh,0e1h,008h,03ch,078h,078h,0f0h,086h,000h	; 2167  ..<.......<xx...
	defb 05ah,0e1h,016h,0e1h,008h,000h,034h,086h,003h,086h,000h,000h,003h,008h,001h,008h	; 2177  Z.....4.........
	defb 000h,000h	; 2187

; ----------------------------------------------------------------------
; DATOS dibujo_2189: el tipo 1: 24 por 8 puntos, con su mascara
;   0x2189..0x21bb  (50 bytes)
DATA_dibujo_2189:
	defb 006h,008h,000h,001h,00ch,000h,000h,00eh,000h,007h,0c2h,000h,007h,04bh,001h,03ch	; 2189  .............K.<
	defb 02dh,003h,02dh,086h,007h,0c3h,096h,01eh,04bh,008h,03ch,01eh,069h,0a5h,086h,000h	; 2199  -.-.....K.<.i...
	defb 04bh,069h,016h,04bh,008h,000h,034h,086h,001h,086h,000h,000h,003h,008h,000h,008h	; 21a9  Ki.K..4.........
	defb 000h,000h	; 21b9

; ----------------------------------------------------------------------
; DATOS dibujo_21BB: el tipo 2: 24 por 16 puntos, con su mascara
;   0x21bb..0x221d  (98 bytes)
DATA_dibujo_21BB:
	defb 006h,010h,000h,003h,00fh,00fh,00ch,000h,000h,01eh,0f0h,0f0h,087h,000h,003h,069h	; 21bb  ...............i
	defb 00fh,00fh,069h,00ch,016h,087h,00fh,0a5h,096h,086h,03ch,00fh,05ah,078h,0e1h,0c3h	; 21cb  ..i.......<.Zx..
	defb 069h,01eh,0b4h,0f0h,0f0h,069h,04bh,02dh,0e1h,03ch,0f0h,0a5h,04bh,03ch,0d2h,0d2h	; 21db  i....iK-.<..K<..
	defb 0f0h,0a5h,04bh,05ah,0d2h,0d2h,0f0h,0a5h,04bh,03ch,0e1h,03ch,0f0h,0a5h,069h,05ah	; 21eb  ..KZ....K<.<..iZ
	defb 0f0h,0f0h,0f0h,069h,03ch,02dh,0a5h,0f0h,0e1h,0c3h,016h,087h,05ah,05ah,096h,086h	; 21fb  ...i<-......ZZ..
	defb 003h,069h,00fh,00fh,069h,00ch,000h,01eh,0f0h,0f0h,087h,000h,000h,003h,00fh,00fh	; 220b  .i..i...........
	defb 00ch,000h	; 221b

; ----------------------------------------------------------------------
; DATOS dibujo_221D: el tipo 17: 16 por 16 puntos, con su mascara
;   0x221d..0x225f  (66 bytes)
DATA_dibujo_221D:
	defb 004h,010h,001h,00fh,00fh,008h,001h,0f0h,0f0h,008h,001h,096h,05ah,008h,001h,00fh	; 221d  ............Z...
	defb 00fh,008h,000h,034h,04ah,000h,000h,02dh,00fh,000h,001h,05ah,0e1h,008h,007h,0a5h	; 222d  ...4J..-...Z....
	defb 0d2h,00ch,03ch,05ah,0e1h,086h,069h,0c3h,0c3h,0c3h,078h,03ch,03ch,02dh,078h,087h	; 223d  ..<Z..i...x<<-x.
	defb 0c3h,0e1h,078h,03ch,03ch,02dh,02dh,0c3h,00fh,0c3h,007h,0b4h,03ch,04ah,001h,00fh	; 224d  ..x<<--.....<J..
	defb 00fh,00ch	; 225d

; ----------------------------------------------------------------------
; DATOS dibujo_225F: el tipo 19: 16 por 16 puntos, con su mascara
;   0x225f..0x22a1  (66 bytes)
DATA_dibujo_225F:
	defb 004h,010h,003h,00fh,00fh,00ch,016h,0f0h,0f0h,086h,034h,00fh,096h,04ah,025h,03ch	; 225f  ..........4..J%<
	defb 078h,0c2h,016h,05ah,0e1h,086h,003h,087h,01eh,00ch,001h,078h,0e1h,008h,003h,087h	; 226f  x..Z.......x....
	defb 01eh,00ch,003h,087h,01eh,00ch,001h,078h,0e1h,008h,003h,087h,01eh,00ch,016h,01eh	; 227f  .......x........
	defb 0e1h,086h,025h,02dh,0b4h,0c2h,034h,01eh,05ah,04ah,016h,0f0h,0f0h,086h,003h,00fh	; 228f  ..%-..4.ZJ......
	defb 00fh,00ch	; 229f

; ----------------------------------------------------------------------
; DATOS dibujo_22A1: el tipo 17: 16 por 16 puntos, con su mascara
;   0x22a1..0x22e3  (66 bytes)
DATA_dibujo_22A1:
	defb 004h,010h,000h,000h,000h,000h,003h,00fh,00fh,00ch,016h,0f0h,0f0h,086h,034h,078h	; 22a1  ..............4x
	defb 0e1h,0c2h,025h,0e1h,078h,04ah,025h,0d2h,0b4h,0c2h,025h,0a5h,0d2h,0c2h,025h,05ah	; 22b1  ..%.xJ%...%...%Z
	defb 069h,0c2h,025h,04bh,0a5h,0c2h,025h,02dh,05ah,0c2h,025h,05ah,0b4h,0c2h,025h,02dh	; 22c1  i.%K..%-Z.%Z..%-
	defb 05ah,0c2h,034h,00fh,0a5h,0c2h,016h,0f0h,0f0h,086h,003h,00fh,00fh,00ch,000h,000h	; 22d1  Z.4.............
	defb 000h,000h	; 22e1

; ----------------------------------------------------------------------
; DATOS dibujo_22E3: el tipo 25: 16 por 16 puntos, con su mascara
;   0x22e3..0x2325  (66 bytes)
DATA_dibujo_22E3:
	defb 004h,010h,001h,00fh,00fh,008h,001h,0b4h,0f0h,008h,001h,05ah,078h,008h,001h,00fh	; 22e3  ...........Zx...
	defb 00fh,008h,000h,04bh,02dh,000h,003h,04bh,02dh,00ch,016h,087h,05ah,086h,02dh,00fh	; 22f3  ...K-..K-...Z.-.
	defb 00fh,04bh,04bh,0a5h,069h,0a5h,05ah,078h,0f0h,0e1h,04bh,0f0h,0f0h,0e1h,04bh,0f0h	; 2303  .KK.i.Zx..K...K.
	defb 0f0h,0e1h,069h,069h,0f0h,0e1h,03ch,01eh,05ah,0c3h,016h,0f0h,0f0h,086h,003h,00fh	; 2313  ..ii..<.Z.......
	defb 00fh,00ch	; 2323

; ----------------------------------------------------------------------
; DATOS dibujo_2325: el tipo 10: 20 por 22 puntos, con su mascara
;   0x2325..0x2395  (112 bytes)
DATA_dibujo_2325:
	defb 005h,016h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,008h	; 2325  ................
	defb 000h,000h,000h,001h,008h,000h,000h,006h,003h,084h,000h,003h,025h,016h,086h,000h	; 2335  ............%...
	defb 012h,03ch,02dh,069h,008h,012h,0b4h,096h,0d2h,084h,001h,0d2h,0f0h,0b4h,00ch,016h	; 2345  .<-i............
	defb 03ch,0f0h,0a5h,008h,069h,0f0h,0f0h,0c3h,000h,01eh,01eh,0f0h,0e1h,008h,001h,0e1h	; 2355  <...i...........
	defb 0e1h,078h,00ch,001h,0c3h,0d2h,087h,00eh,001h,087h,096h,084h,000h,001h,00ch,00bh	; 2365  .x..............
	defb 084h,000h,000h,000h,001h,00ch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2375  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2385  ................

; ----------------------------------------------------------------------
; DATOS dibujo_2395: el tipo 10: 20 por 22 puntos, con su mascara
;   0x2395..0x2405  (112 bytes)
DATA_dibujo_2395:
	defb 005h,016h,000h,000h,00ch,000h,000h,000h,000h,00eh,007h,008h,000h,000h,04bh,03ch	; 2395  ..............K<
	defb 008h,000h,000h,069h,0e1h,000h,001h,009h,078h,0e1h,008h,001h,087h,0d2h,0f0h,00ch	; 23a5  ...i....x.......
	defb 001h,0d2h,02dh,0f0h,086h,003h,0e1h,0e1h,0d2h,0c3h,007h,0f0h,0d2h,0c3h,00fh,078h	; 23b5  ..-............x
	defb 0e1h,0d2h,086h,000h,016h,05ah,069h,0a5h,00ch,003h,096h,0a5h,069h,04ah,016h,0d2h	; 23c5  .....Zi.....iJ..
	defb 0d2h,0c3h,0e1h,003h,096h,0f0h,0c3h,04bh,001h,03ch,0f0h,086h,00eh,003h,0f0h,0f0h	; 23d5  .......K.<......
	defb 0c3h,004h,012h,0f0h,0e1h,0e1h,000h,003h,00fh,0e1h,00fh,000h,000h,001h,069h,000h	; 23e5  ..............i.
	defb 000h,000h,000h,02dh,000h,000h,000h,000h,007h,000h,000h,000h,000h,000h,000h,000h	; 23f5  ...-............

; ----------------------------------------------------------------------
; DATOS dibujo_2405: el tipo 10: 20 por 22 puntos, con su mascara
;   0x2405..0x2475  (112 bytes)
DATA_dibujo_2405:
	defb 005h,016h,012h,008h,00fh,002h,000h,012h,087h,069h,007h,008h,012h,0d2h,0c2h,03ch	; 2405  .........i.....<
	defb 00ch,03ch,0f0h,085h,0f0h,084h,0f0h,0f0h,00bh,069h,00bh,01eh,0f0h,0b4h,00eh,02dh	; 2415  .<.......i.....-
	defb 016h,0d2h,0b4h,0c3h,0e1h,012h,087h,0d2h,0f0h,0e1h,012h,00ch,03ch,0f0h,0c3h,025h	; 2425  ............<..%
	defb 00bh,0f0h,0f0h,0c2h,078h,03ch,0f0h,0f0h,0e1h,0f0h,087h,01eh,0e1h,069h,069h,00ch	; 2435  ....x<.......ii.
	defb 02dh,0e1h,00fh,01eh,00fh,069h,069h,000h,016h,0d2h,0e1h,02dh,000h,012h,0f0h,0e1h	; 2445  -....ii....-....
	defb 007h,000h,001h,0f0h,0f0h,00ah,004h,003h,0f0h,0f0h,084h,00eh,012h,0f0h,0f0h,085h	; 2455  ................
	defb 0c3h,016h,0d2h,0d2h,0d2h,0e1h,034h,00fh,0c3h,00fh,0c2h,007h,009h,04ah,001h,00ch	; 2465  ......4......J..

; ----------------------------------------------------------------------
; DATOS dibujo_2475: el tipo 0: 32 por 40 puntos, con su mascara
;   0x2475..0x25b7  (322 bytes)
DATA_dibujo_2475:
	defb 008h,028h,000h,000h,000h,004h,008h,000h,000h,000h,000h,000h,003h,00fh,00eh,000h	; 2475  .(..............
	defb 000h,000h,000h,000h,00fh,04bh,087h,008h,000h,000h,000h,001h,03ch,0f0h,0e1h,00ch	; 2485  .....K......<...
	defb 000h,000h,000h,003h,0d2h,0f0h,0f0h,087h,000h,000h,000h,016h,0f0h,0f0h,0b4h,0c3h	; 2495  ................
	defb 008h,000h,000h,03ch,0f0h,0f0h,05ah,0d2h,00ch,000h,000h,016h,0f0h,05ah,0a5h,069h	; 24a5  ...<..Z......Z.i
	defb 008h,000h,000h,03ch,0e1h,0a5h,078h,087h,000h,000h,001h,078h,0d2h,0f0h,0b4h,00eh	; 24b5  ...<..x....x....
	defb 000h,000h,000h,03ch,0d2h,0f0h,0f0h,086h,000h,000h,001h,069h,0e1h,078h,0f0h,00ch	; 24c5  ...<.......i.x..
	defb 000h,000h,003h,0d2h,096h,0f0h,0c3h,00ch,000h,000h,001h,02dh,05ah,0b4h,0e1h,086h	; 24d5  ...........-Z...
	defb 000h,000h,003h,0d2h,0e1h,0c3h,01eh,04bh,000h,000h,016h,0f0h,078h,03ch,0d2h,04bh	; 24e5  .......K....x<.K
	defb 000h,000h,03ch,0f0h,0f0h,0c3h,03ch,04bh,001h,00ch,007h,0f0h,0f0h,0f0h,0e1h,0c3h	; 24f5  ..<...<K........
	defb 003h,00eh,03ch,03ch,0b4h,0f0h,096h,0a5h,01eh,0c3h,05ah,0d2h,078h,0f0h,05ah,069h	; 2505  ..<<......Z.x.Zi
	defb 03ch,0c3h,03ch,0e1h,078h,0e1h,0e1h,0e1h,0b4h,0c3h,05ah,0e1h,0b4h,0d2h,05ah,078h	; 2515  <.<.x.....Z...Zx
	defb 0b4h,0c3h,03ch,0d2h,05ah,03ch,03ch,078h,0d2h,086h,078h,0e1h,087h,0e1h,0f0h,03ch	; 2525  ..<.Z<<x..x....<
	defb 00fh,00ch,02dh,0e1h,078h,05ah,0e1h,087h,00dh,008h,016h,0f0h,0a5h,0a5h,0b4h,0c3h	; 2535  ..-.xZ..........
	defb 000h,000h,003h,0f0h,05ah,0b4h,0f0h,0c3h,000h,000h,003h,0f0h,0d2h,0b4h,0f0h,0a5h	; 2545  ....Z...........
	defb 008h,000h,001h,078h,0b4h,069h,0e1h,0c3h,000h,000h,000h,00fh,04bh,0d2h,05ah,00eh	; 2555  ...x.i......K.Z.
	defb 000h,000h,000h,007h,01eh,03ch,0b4h,0c3h,000h,000h,000h,001h,02dh,0c3h,0f0h,0c3h	; 2565  .....<......-...
	defb 008h,000h,000h,003h,078h,02dh,078h,03ch,00ch,000h,000h,016h,0b4h,0c3h,00fh,0e1h	; 2575  ....x-x<........
	defb 00eh,000h,000h,03ch,0f0h,087h,03ch,0d2h,0c3h,000h,000h,03ch,0f0h,02dh,01eh,0f0h	; 2585  ...<..<....<.-..
	defb 0c3h,000h,000h,016h,0f0h,0e1h,03ch,0f0h,086h,000h,000h,003h,078h,0c3h,016h,0f0h	; 2595  ......<.....x...
	defb 00ch,000h,000h,001h,00fh,00eh,03ch,0c3h,008h,000h,000h,000h,007h,00ch,007h,00fh	; 25a5  ......<.........
	defb 000h,000h	; 25b5

; ----------------------------------------------------------------------
; DATOS dibujo_25B7: el tipo 0: 32 por 40 puntos, con su mascara
;   0x25b7..0x26f9  (322 bytes)
DATA_dibujo_25B7:
	defb 008h,028h,000h,000h,003h,00fh,00eh,000h,000h,000h,000h,000h,00fh,087h,087h,008h	; 25b7  .(..............
	defb 000h,000h,000h,001h,03ch,0f0h,0e1h,00ch,000h,000h,000h,003h,0d2h,0f0h,0f0h,087h	; 25c7  ....<...........
	defb 000h,000h,000h,016h,0f0h,0f0h,0b4h,0c3h,008h,000h,000h,03ch,0f0h,0f0h,05ah,0d2h	; 25d7  ...........<..Z.
	defb 00ch,000h,000h,016h,0f0h,05ah,0a5h,069h,008h,000h,000h,03ch,0e1h,0a5h,078h,087h	; 25e7  .....Z.i...<..x.
	defb 000h,000h,001h,078h,0d2h,0f0h,0b4h,00eh,000h,000h,000h,03ch,0d2h,0f0h,0f0h,086h	; 25f7  ...x.......<....
	defb 000h,000h,000h,02dh,0e1h,078h,0f0h,00ch,000h,000h,000h,00fh,096h,0f0h,0c3h,00ch	; 2607  ...-.x..........
	defb 000h,000h,001h,03ch,05ah,0b4h,0e1h,086h,000h,000h,003h,0f0h,0a5h,0c3h,01eh,04bh	; 2617  ...<Z..........K
	defb 000h,000h,016h,0f0h,0f0h,03ch,0d2h,04bh,000h,000h,003h,0f0h,0d2h,0c3h,03ch,04bh	; 2627  .....<.K......<K
	defb 000h,000h,001h,03ch,0f0h,0f0h,0e1h,0c3h,000h,000h,001h,04bh,05ah,0f0h,096h,0a5h	; 2637  ...<.......KZ...
	defb 00bh,000h,003h,0b4h,096h,078h,05ah,069h,00fh,008h,001h,078h,0a5h,0e1h,0e1h,0d2h	; 2647  .....xZi...x....
	defb 0b4h,00ch,003h,0b4h,01eh,01eh,05ah,078h,078h,00ch,003h,0f0h,087h,069h,0b4h,03ch	; 2657  ......Zxx....i.<
	defb 078h,00ch,001h,05ah,0b4h,096h,0e1h,087h,0f0h,00ch,000h,03ch,0f0h,04bh,0b4h,0c3h	; 2667  x..Z.......<.K..
	defb 069h,008h,000h,016h,0f0h,0d2h,0f0h,086h,00fh,000h,000h,02dh,0f0h,0d2h,0f0h,0c3h	; 2677  i..........-....
	defb 006h,000h,000h,016h,078h,0b4h,0b4h,0a5h,008h,000h,000h,003h,087h,01eh,05ah,00fh	; 2687  ....x.........Z.
	defb 000h,000h,000h,001h,01eh,069h,069h,086h,000h,000h,000h,000h,00bh,0f0h,078h,00ch	; 2697  .....ii.......x.
	defb 000h,000h,000h,000h,016h,069h,0c3h,086h,000h,000h,000h,000h,02dh,05ah,03ch,00ch	; 26a7  .....i......-Z<.
	defb 000h,000h,000h,001h,03ch,0a5h,0e1h,086h,000h,000h,000h,003h,0f0h,0e1h,0d2h,04bh	; 26b7  ....<..........K
	defb 000h,000h,000h,003h,078h,0d2h,078h,0e1h,008h,000h,000h,016h,0e1h,0a5h,0f0h,0e1h	; 26c7  ....x.x.........
	defb 008h,000h,000h,003h,0d2h,0f0h,078h,0c3h,000h,000h,000h,016h,0f0h,0f0h,00fh,00eh	; 26d7  ......x.........
	defb 000h,000h,000h,003h,0f0h,0e1h,00fh,00ch,000h,000h,000h,001h,00fh,00fh,000h,000h	; 26e7  ................
	defb 000h,000h	; 26f7

; ----------------------------------------------------------------------
; DATOS dibujo_26F9: el tipo 0: 32 por 40 puntos, con su mascara
;   0x26f9..0x283b  (322 bytes)
DATA_dibujo_26F9:
	defb 008h,028h,000h,000h,000h,008h,008h,000h,000h,000h,000h,000h,003h,00fh,00eh,000h	; 26f9  .(..............
	defb 000h,000h,000h,000h,00fh,087h,087h,008h,000h,000h,000h,001h,03ch,0f0h,0e1h,00ch	; 2709  ............<...
	defb 000h,000h,000h,003h,0d2h,0f0h,0f0h,087h,000h,000h,000h,016h,0f0h,0f0h,0b4h,0c3h	; 2719  ................
	defb 008h,000h,000h,03ch,0f0h,0f0h,05ah,0d2h,00ch,000h,000h,016h,0f0h,05ah,0a5h,069h	; 2729  ...<..Z......Z.i
	defb 008h,000h,000h,03ch,0e1h,0a5h,078h,087h,000h,000h,000h,03ch,0d2h,0f0h,0b4h,00eh	; 2739  ...<..x....<....
	defb 000h,000h,001h,078h,0d2h,0f0h,0f0h,086h,000h,000h,000h,03ch,0a5h,078h,0f0h,00ch	; 2749  ...x.......<.x..
	defb 000h,000h,001h,05ah,01eh,0f0h,0c3h,00ch,000h,000h,000h,00fh,0d2h,0b4h,0e1h,086h	; 2759  ...Z............
	defb 000h,000h,000h,03ch,069h,0c3h,01eh,04bh,000h,000h,001h,078h,0d2h,03ch,0d2h,04bh	; 2769  ...<i..K...x.<.K
	defb 000h,000h,003h,0f0h,0f0h,0c3h,03ch,04bh,000h,000h,001h,078h,0e1h,0f0h,0e1h,0a5h	; 2779  ......<K...x....
	defb 008h,000h,003h,087h,0e1h,0f0h,0c3h,0a5h,008h,000h,003h,0f0h,01eh,0f0h,0a5h,02dh	; 2789  ...............-
	defb 008h,000h,003h,0b4h,0d2h,0c3h,078h,04bh,000h,000h,001h,078h,087h,0b4h,02dh,069h	; 2799  ......xK...x..-i
	defb 00ch,000h,000h,03ch,0f0h,069h,0d2h,078h,00eh,000h,001h,05ah,0f0h,0f0h,0d2h,0a5h	; 27a9  ...<.i.x...Z....
	defb 0c3h,000h,000h,02dh,0b4h,0f0h,0d2h,096h,0c3h,000h,000h,007h,00fh,078h,0b4h,05ah	; 27b9  ...-.........x.Z
	defb 0c3h,000h,000h,003h,0f0h,087h,078h,0a5h,086h,000h,000h,016h,087h,078h,0e1h,0c3h	; 27c9  ......x......x..
	defb 00ch,000h,000h,03ch,078h,078h,05ah,00eh,008h,000h,000h,007h,02dh,0a5h,03ch,0c3h	; 27d9  ...<xxZ.....-.<.
	defb 000h,000h,000h,003h,01eh,0d2h,05ah,0c3h,008h,000h,000h,003h,069h,0e1h,02dh,096h	; 27e9  ......Z.....i.-.
	defb 00fh,000h,000h,016h,078h,0c3h,016h,078h,087h,008h,001h,02dh,096h,086h,003h,0f0h	; 27f9  ....x..x...-....
	defb 078h,00ch,003h,078h,0e1h,00ch,003h,0f0h,0f0h,086h,016h,0b4h,04bh,008h,001h,078h	; 2809  x..x........K..x
	defb 0f0h,086h,02dh,0e1h,0e1h,008h,003h,0b4h,0f0h,00ch,03ch,0f0h,0f0h,00ch,001h,078h	; 2819  ..-.......<....x
	defb 0c3h,008h,016h,0f0h,0e1h,008h,000h,00fh,00fh,000h,003h,00fh,00fh,000h,000h,007h	; 2829  ................
	defb 00ch,000h	; 2839

; ----------------------------------------------------------------------
; DATOS dibujo_283B: el tipo 0: 32 por 40 puntos, con su mascara
;   0x283b..0x297d  (322 bytes)
DATA_dibujo_283B:
	defb 008h,028h,000h,000h,003h,00fh,00ch,000h,000h,000h,000h,000h,00fh,0d2h,00fh,000h	; 283b  .(..............
	defb 000h,000h,000h,001h,03ch,0f0h,0c3h,008h,000h,000h,000h,003h,0d2h,0f0h,0f0h,00dh	; 284b  ....<...........
	defb 000h,000h,000h,016h,0f0h,0f0h,0f0h,087h,008h,000h,000h,03ch,0f0h,0e1h,0f0h,0d2h	; 285b  ...........<....
	defb 00ch,000h,000h,016h,0f0h,0d2h,04bh,0e1h,008h,000h,000h,03ch,0f0h,0d2h,0b4h,04bh	; 286b  ......K....<...K
	defb 000h,000h,001h,078h,0f0h,0d2h,0e1h,086h,003h,008h,000h,03ch,0f0h,0e1h,0f0h,086h	; 287b  ...x.......<....
	defb 007h,00ch,000h,03ch,0f0h,0f0h,078h,087h,03ch,086h,001h,05ah,0f0h,0e1h,0e1h,00fh	; 288b  ...<..x.<..Z....
	defb 078h,0c3h,001h,02dh,0b4h,0e1h,078h,01eh,0f0h,0e1h,003h,0d2h,04bh,096h,087h,078h	; 289b  x..-..x.....K..x
	defb 0f0h,0e1h,016h,0d2h,078h,078h,0d2h,0f0h,0c3h,0c3h,003h,0d2h,078h,0f0h,0b4h,0f0h	; 28ab  ....xx......x...
	defb 087h,00eh,016h,01eh,069h,0f0h,0b4h,0f0h,00ch,00ch,02dh,0d2h,078h,0f0h,0d2h,0c3h	; 28bb  ....i.....-.x...
	defb 008h,000h,016h,0d2h,078h,0f0h,0e1h,00fh,000h,000h,02dh,0d2h,05ah,0f0h,0a5h,086h	; 28cb  ....x.....-.Z...
	defb 000h,000h,016h,0d2h,0b4h,0f0h,0e1h,086h,000h,000h,003h,0c3h,0d2h,0f0h,069h,086h	; 28db  ..............i.
	defb 000h,000h,001h,05ah,069h,0f0h,0d2h,00ch,000h,000h,000h,03ch,0b4h,078h,02dh,008h	; 28eb  ...Zi......<.x-.
	defb 000h,000h,001h,078h,0d2h,087h,0c3h,008h,000h,000h,003h,0d2h,0e1h,0b4h,096h,00ch	; 28fb  ...x............
	defb 000h,000h,001h,03ch,0f0h,04bh,078h,00ch,000h,000h,000h,03ch,069h,0b4h,0e1h,008h	; 290b  ...<.Kx....<i...
	defb 000h,000h,001h,069h,0a5h,01eh,0d2h,00ch,000h,000h,000h,01eh,0d2h,0c3h,03ch,086h	; 291b  ...i..........<.
	defb 000h,000h,000h,016h,0f0h,096h,0f0h,086h,000h,000h,000h,03ch,0f0h,00fh,0d2h,00ch	; 292b  ...........<....
	defb 000h,000h,001h,01eh,0e1h,03ch,02dh,008h,000h,000h,003h,0e1h,0c3h,078h,0c3h,008h	; 293b  .....<-......x..
	defb 000h,000h,016h,0f0h,00fh,0b4h,0b4h,00ch,000h,000h,02dh,0e1h,087h,0f0h,0f0h,00ch	; 294b  ..........-.....
	defb 000h,000h,03ch,0b4h,0c3h,078h,0e1h,008h,000h,000h,03ch,0f0h,086h,00fh,00fh,000h	; 295b  ..<..x....<.....
	defb 000h,000h,016h,0f0h,00ch,007h,00eh,000h,000h,000h,003h,00fh,008h,000h,000h,000h	; 296b  ................
	defb 000h,000h	; 297b

; ----------------------------------------------------------------------
; DATOS dibujo_297D: el tipo 0: 32 por 32 puntos, con su mascara
;   0x297d..0x2a7f  (258 bytes)
DATA_dibujo_297D:
	defb 008h,020h,000h,000h,007h,00fh,00ch,000h,000h,000h,000h,001h,01eh,01eh,00fh,000h	; 297d  . ..............
	defb 000h,000h,000h,003h,078h,0f0h,0c3h,008h,000h,000h,000h,016h,0b4h,0f0h,0f0h,00eh	; 298d  ....x...........
	defb 000h,000h,000h,03ch,0f0h,0f0h,078h,087h,000h,000h,001h,078h,0f0h,0e1h,0b4h,0a5h	; 299d  ...<..x....x....
	defb 008h,000h,000h,03ch,0e1h,0b4h,04bh,0c3h,000h,000h,001h,078h,0d2h,04bh,0f0h,00eh	; 29ad  ...<..K....x.K..
	defb 000h,000h,003h,0f0h,0b4h,0f0h,069h,00ch,000h,000h,001h,078h,0b4h,0f0h,0f0h,00ch	; 29bd  ......i....x....
	defb 000h,000h,001h,05ah,0c3h,0f0h,0e1h,008h,000h,000h,001h,01eh,03ch,0f0h,087h,008h	; 29cd  ...Z........<...
	defb 000h,000h,003h,069h,0b4h,078h,0d2h,00ch,000h,000h,016h,0f0h,05ah,087h,02dh,086h	; 29dd  ...i.x......Z.-.
	defb 000h,000h,03ch,0f0h,0e1h,078h,0a5h,086h,001h,00ch,016h,0f0h,0b4h,087h,069h,086h	; 29ed  ..<..x........i.
	defb 003h,00eh,003h,078h,0f0h,0f0h,0d2h,087h,01eh,0c3h,016h,087h,0b4h,0f0h,03ch,04bh	; 29fd  ...x..........<K
	defb 03ch,0c3h,016h,0f0h,03ch,0e1h,0a5h,0b4h,0d2h,0c3h,016h,0f0h,05ah,0d2h,0d2h,078h	; 2a0d  <...<.......Z..x
	defb 0e1h,0c3h,016h,0e1h,0b4h,02dh,0b4h,01eh,087h,00eh,016h,0f0h,00fh,0d2h,078h,069h	; 2a1d  .....-........xi
	defb 00fh,00ch,003h,0f0h,078h,03ch,0d2h,0d2h,0e1h,008h,001h,078h,0e1h,096h,078h,0b4h	; 2a2d  ....x<.....x..x.
	defb 0f0h,00ch,001h,03ch,0f0h,0b4h,0e1h,0d2h,03ch,00ch,003h,05ah,0f0h,0b4h,0f0h,02dh	; 2a3d  ...<....<..Z...-
	defb 0c3h,008h,016h,0a5h,0f0h,078h,0b4h,096h,0e1h,008h,03ch,05ah,00fh,05ah,01eh,03ch	; 2a4d  .....x....<Z.Z.<
	defb 0a5h,00ch,03ch,0c3h,0c3h,0a5h,087h,01eh,0d2h,086h,016h,0f0h,03ch,0f0h,087h,02dh	; 2a5d  ..<.........<..-
	defb 0f0h,0c3h,003h,0f0h,0c3h,0f0h,00ch,03ch,0f0h,086h,001h,00fh,00fh,00fh,008h,007h	; 2a6d  .......<........
	defb 00fh,00ch	; 2a7d

; ----------------------------------------------------------------------
; DATOS dibujo_2A7F: el tipo 0: 32 por 32 puntos, con su mascara
;   0x2a7f..0x2b81  (258 bytes)
DATA_dibujo_2A7F:
	defb 008h,020h,000h,000h,003h,00fh,00ch,000h,000h,000h,000h,000h,00fh,0d2h,00fh,000h	; 2a7f  . ..............
	defb 000h,000h,000h,001h,03ch,0f0h,0c3h,008h,000h,000h,000h,003h,0d2h,0f0h,0f0h,00dh	; 2a8f  ....<...........
	defb 000h,000h,000h,016h,0f0h,0f0h,0f0h,087h,008h,000h,000h,03ch,0f0h,0e1h,0f0h,0d2h	; 2a9f  ...........<....
	defb 00ch,000h,000h,016h,0f0h,0d2h,04bh,0e1h,008h,000h,000h,03ch,0f0h,0d2h,0b4h,04bh	; 2aaf  ......K....<...K
	defb 000h,000h,001h,078h,0f0h,0d2h,0e1h,086h,003h,008h,000h,03ch,0f0h,0e1h,0f0h,086h	; 2abf  ...x.......<....
	defb 007h,00ch,000h,03ch,0f0h,0f0h,078h,087h,03ch,086h,001h,05ah,0f0h,0e1h,0e1h,00fh	; 2acf  ...<..x.<..Z....
	defb 078h,0c3h,001h,02dh,0b4h,0e1h,078h,01eh,0f0h,0e1h,003h,0d2h,04bh,096h,087h,078h	; 2adf  x..-..x.....K..x
	defb 0f0h,0e1h,016h,0d2h,078h,078h,0d2h,0f0h,0c3h,0c3h,003h,0d2h,078h,0f0h,0b4h,0f0h	; 2aef  ....xx......x...
	defb 087h,00eh,016h,01eh,069h,0f0h,0b4h,0f0h,00ch,00ch,02dh,0d2h,078h,0f0h,0d2h,0c3h	; 2aff  ....i.....-.x...
	defb 008h,000h,016h,0d2h,05ah,0f0h,0e1h,00fh,000h,000h,02dh,0d2h,078h,0f0h,0b4h,086h	; 2b0f  ....Z.....-.x...
	defb 000h,000h,016h,05ah,0b4h,0f0h,0e1h,087h,000h,000h,003h,0c3h,0d2h,0f0h,069h,087h	; 2b1f  ...Z..........i.
	defb 008h,000h,001h,05ah,069h,0f0h,0d2h,03ch,00ch,000h,000h,03ch,0b4h,078h,03ch,078h	; 2b2f  ...Zi..<...<.x<x
	defb 086h,000h,000h,03ch,0d2h,087h,0c3h,078h,086h,000h,000h,00fh,0e1h,0b4h,096h,02dh	; 2b3f  ...<...x.......-
	defb 00ch,000h,001h,078h,03ch,04bh,078h,05ah,086h,000h,003h,0f0h,0d2h,0b4h,0e1h,0f0h	; 2b4f  ...x<KxZ........
	defb 087h,000h,003h,0d2h,069h,05ah,0c3h,078h,069h,008h,003h,0e1h,096h,0e1h,00fh,0b4h	; 2b5f  ....iZ.xi.......
	defb 0f0h,00ch,001h,078h,0c3h,0f0h,00fh,0f0h,0e1h,008h,000h,00fh,00fh,00fh,009h,00fh	; 2b6f  ...x............
	defb 00fh,000h	; 2b7f

; ----------------------------------------------------------------------
; DATOS dibujo_2B81: el tipo 0: 32 por 40 puntos, con su mascara
;   0x2b81..0x2cc3  (322 bytes)
DATA_dibujo_2B81:
	defb 008h,028h,000h,000h,003h,00fh,00eh,000h,000h,000h,000h,000h,00fh,087h,087h,008h	; 2b81  .(..............
	defb 000h,000h,000h,001h,03ch,0f0h,0e1h,00ch,000h,000h,000h,003h,0d2h,0f0h,0f0h,087h	; 2b91  ....<...........
	defb 000h,000h,000h,016h,0f0h,0f0h,0b4h,0c3h,008h,000h,000h,03ch,0f0h,0f0h,05ah,0d2h	; 2ba1  ...........<..Z.
	defb 00ch,000h,000h,016h,0f0h,05ah,0a5h,069h,008h,000h,000h,03ch,0e1h,0a5h,078h,087h	; 2bb1  .....Z.i...<..x.
	defb 000h,000h,001h,078h,0d2h,0f0h,0b4h,00eh,000h,000h,000h,03ch,0d2h,0f0h,0f0h,086h	; 2bc1  ...x.......<....
	defb 000h,000h,000h,02dh,0e1h,078h,0f0h,00ch,000h,000h,000h,00fh,096h,0f0h,0c3h,00ch	; 2bd1  ...-.x..........
	defb 000h,000h,001h,03ch,01eh,0b4h,0e1h,086h,000h,000h,003h,0d2h,0c3h,0c3h,01eh,04bh	; 2be1  ...<...........K
	defb 000h,000h,016h,0f0h,0f0h,03ch,0d2h,04bh,007h,000h,03ch,0f0h,078h,0c3h,03ch,04bh	; 2bf1  .....<.K..<.x.<K
	defb 00fh,008h,007h,078h,0f0h,0f0h,0f0h,04bh,078h,00ch,03ch,087h,0a5h,078h,0c3h,0c3h	; 2c01  ...x...Kx.<..x..
	defb 0f0h,086h,016h,0f0h,05ah,0b4h,0a5h,0a5h,0f0h,086h,02dh,0f0h,03ch,05ah,078h,078h	; 2c11  ....Z.....-.<Zxx
	defb 078h,086h,05ah,0e1h,078h,0c3h,0a5h,0f0h,0b4h,00ch,02dh,0f0h,0f0h,0d2h,096h,078h	; 2c21  x.Z.x.....-....x
	defb 00fh,008h,016h,05ah,0f0h,0b4h,069h,087h,00bh,000h,003h,00fh,00fh,04bh,0d2h,087h	; 2c31  ...Z..i......K..
	defb 000h,000h,001h,04bh,0f0h,03ch,078h,0c3h,000h,000h,001h,078h,02dh,0f0h,0f0h,02dh	; 2c41  ...K.<x....x-..-
	defb 008h,000h,000h,03ch,0d2h,0f0h,0e1h,0c3h,008h,000h,000h,007h,03ch,0f0h,0a5h,0f0h	; 2c51  ...<........<...
	defb 00ch,000h,000h,003h,096h,0b4h,05ah,078h,086h,000h,000h,016h,0d2h,05ah,01eh,0f0h	; 2c61  ......Zx.....Z..
	defb 086h,000h,000h,007h,0e1h,087h,00fh,0d2h,00ch,000h,000h,03ch,0f0h,00dh,03ch,02dh	; 2c71  ...........<..<-
	defb 008h,000h,001h,01eh,0e1h,009h,078h,0c3h,008h,000h,003h,0e1h,0c3h,003h,0b4h,0b4h	; 2c81  ......x.........
	defb 00ch,000h,016h,0f0h,00eh,003h,0f0h,0f0h,00ch,000h,02dh,0e1h,086h,001h,078h,0e1h	; 2c91  ..........-...x.
	defb 008h,000h,03ch,0b4h,0c3h,000h,00fh,00fh,000h,000h,03ch,0f0h,086h,000h,007h,00eh	; 2ca1  ..<.......<.....
	defb 000h,000h,016h,0f0h,00ch,000h,000h,000h,000h,000h,003h,00fh,008h,000h,000h,000h	; 2cb1  ................
	defb 000h,000h	; 2cc1

; ----------------------------------------------------------------------
; DATOS dibujo_2CC3: el tipo 28: 24 por 32 puntos, con su mascara
;   0x2cc3..0x2d87  (196 bytes)
DATA_dibujo_2CC3:
	defb 046h,020h,087h,02dh,000h,000h,003h,00ch,000h,000h,000h,000h,034h,0c3h,000h,000h	; 2cc3  F .-........4...
	defb 000h,000h,007h,03ch,008h,000h,000h,000h,012h,096h,084h,000h,000h,000h,003h,00dh	; 2cd3  ...<............
	defb 0c2h,000h,000h,001h,012h,085h,0c2h,000h,000h,012h,00fh,00fh,0c2h,000h,000h,001h	; 2ce3  ................
	defb 0f0h,0f0h,084h,000h,000h,000h,00fh,00fh,008h,000h,000h,000h,034h,04ah,000h,000h	; 2cf3  ............4J..
	defb 000h,000h,016h,086h,000h,000h,000h,000h,016h,0c2h,000h,000h,000h,003h,02dh,087h	; 2d03  ..............-.
	defb 00ch,000h,000h,03ch,0a5h,05ah,0c3h,000h,001h,0e1h,0a5h,096h,0b4h,008h,012h,0d2h	; 2d13  ...<.Z..........
	defb 0a5h,05ah,0d2h,084h,003h,0f0h,0c3h,03ch,078h,00ch,012h,03ch,0f0h,0f0h,0c3h,084h	; 2d23  .Z.....<x..<....
	defb 012h,00fh,00fh,00fh,03ch,084h,025h,00fh,00fh,00fh,0d2h,04ah,025h,00fh,0a5h,0d2h	; 2d33  ....<.%....J%...
	defb 078h,0c2h,025h,03ch,078h,0b4h,0f0h,0c2h,025h,05ah,0f0h,0d2h,05ah,0c2h,025h,078h	; 2d43  x.%<x...%Z..Z.%x
	defb 0d2h,0b4h,03ch,0c2h,04bh,0b4h,0b4h,0b4h,01eh,0a5h,04bh,078h,0f0h,0e1h,02dh,0e1h	; 2d53  ..<.K.....Kx..-.
	defb 04bh,0b4h,0f0h,0d2h,01eh,0e1h,069h,05ah,0f0h,0e1h,078h,0e1h,034h,03ch,078h,0d2h	; 2d63  K.....iZ..x.4<x.
	defb 0f0h,0c2h,003h,0c3h,0a5h,0f0h,0f0h,00ch,000h,03ch,0f0h,0f0h,0c3h,000h,000h,003h	; 2d73  .........<......
	defb 00fh,00fh,00ch,000h	; 2d83

; ----------------------------------------------------------------------
; DATOS colores_2D87: Los colores de el tipo 28, uno por caracter
;   0x2d87..0x2d93  (12 bytes)
DATA_colores_2D87:
	defb 046h,046h,046h,007h,045h,047h,007h,007h,047h,007h,007h,047h	; 2d87  FFF.EG..G..G

; ----------------------------------------------------------------------
; DATOS suelto_dibujo_2D93: 48 por 8 puntos: no lo usa nadie
;   0x2d93..0x2df5  (98 bytes)
DATA_suelto_dibujo_2D93:
	defb 00ch,008h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,070h	; 2d93  ...............p
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0d0h,010h,0f0h,0f0h,0f0h,0f0h,0f0h	; 2da3  ................
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,020h,070h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; 2db3  ..... p.........
	defb 0c0h,0d0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,010h,0a0h	; 2dc3  ................
	defb 0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,000h,000h,050h,050h,050h,050h,050h	; 2dd3  ...........PPPPP
	defb 050h,050h,050h,050h,050h,070h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2de3  PPPPPp..........
	defb 000h,000h	; 2df3

; ----------------------------------------------------------------------
; DATOS dibujo_2DF5: el decorado, 0: 24 por 24 puntos
;   0x2df5..0x2e41  (76 bytes)
DATA_dibujo_2DF5:
	defb 046h,098h,041h,02eh,041h,05eh,0feh,040h,08bh,0feh,024h,057h,06eh,040h,08fh,0deh	; 2df5  F.A.A^.@..$Wn@..
	defb 042h,02ah,0eeh,044h,057h,0fch,014h,02bh,0f6h,044h,01bh,07eh,042h,04ah,03eh,041h	; 2e05  B*.DW..+.D.~BJ>A
	defb 033h,07eh,028h,046h,0eeh,020h,0abh,078h,041h,017h,0f2h,040h,0afh,0e5h,042h,056h	; 2e15  3~(F. .xA..@..BV
	defb 0cah,040h,0adh,095h,041h,05fh,0aah,044h,0aeh,094h,040h,057h,0deh,021h,02bh,06bh	; 2e25  .@..A_.D..@W.!+k
	defb 040h,056h,0b6h,048h,08bh,078h,041h,056h,0eeh,044h,0afh,07eh	; 2e35  @V.H.xAV.D.~

; ----------------------------------------------------------------------
; DATOS colores_2E41: Los colores de el decorado, 0, uno por caracter
;   0x2e41..0x2e4a  (9 bytes)
DATA_colores_2E41:
	defb 0e1h,0e1h,0f1h,0e1h,0e1h,0f1h,0e1h,0e1h,0f1h	; 2e41  .........

; ----------------------------------------------------------------------
; DATOS dibujo_2E4A: el decorado, 1: 24 por 8 puntos
;   0x2e4a..0x2e66  (28 bytes)
DATA_dibujo_2E4A:
	defb 046h,088h,066h,02eh,041h,041h,07eh,040h,096h,0b6h,011h,02bh,06eh,040h,050h,0fch	; 2e4a  F.f.AA~@...+n@P.
	defb 042h,021h,0b4h,020h,093h,03ah,048h,04eh,05eh,040h,0a0h,0b6h	; 2e5a  B!. .:HN^@..

; ----------------------------------------------------------------------
; DATOS colores_2E66: Los colores de el decorado, 1, uno por caracter
;   0x2e66..0x2e69  (3 bytes)
DATA_colores_2E66:
	defb 0e1h,0e1h,0f1h	; 2e66

; ----------------------------------------------------------------------
; DATOS dibujo_2E69: el decorado, 2: 32 por 24 puntos
;   0x2e69..0x2ecd  (100 bytes)
DATA_dibujo_2E69:
	defb 048h,098h,0cdh,02eh,040h,015h,0bbh,07eh,041h,028h,0eeh,0f6h,020h,005h,0ffh,07ch	; 2e69  H...@..~A(.. ..|
	defb 040h,022h,0bfh,0fch,040h,005h,0f6h,0deh,020h,00ah,0dbh,0feh,040h,045h,077h,0f6h	; 2e79  @"..@... ...@Ew.
	defb 042h,000h,0bbh,06eh,040h,00eh,05eh,0feh,040h,035h,03bh,0bch,020h,04eh,05eh,0feh	; 2e89  B..n@.^.@5;. N^.
	defb 020h,097h,03ch,06eh,044h,0aeh,03eh,0f6h,040h,0bfh,037h,07ch,040h,0edh,05eh,0beh	; 2e99   .<nD.>.@.7|@.^.
	defb 040h,056h,07dh,010h,040h,000h,0eeh,046h,041h,003h,07ah,03dh,040h,015h,0fch,0b7h	; 2ea9  @V}.@..FA.z=@...
	defb 020h,02bh,0deh,06ah,040h,046h,0ach,0b7h,040h,02dh,0dch,05eh,042h,017h,0fah,02bh	; 2eb9   +.j@F..@-.^B..+
	defb 040h,00fh,07dh,000h	; 2ec9

; ----------------------------------------------------------------------
; DATOS colores_2ECD: Los colores de el decorado, 2, uno por caracter
;   0x2ecd..0x2ed9  (12 bytes)
DATA_colores_2ECD:
	defb 0e1h,0e1h,0e1h,0f1h,0e1h,081h,0e1h,0f1h,0e1h,0e1h,0e1h,081h	; 2ecd  ............

; ----------------------------------------------------------------------
; DATOS dibujo_2ED9: el decorado, 3: 32 por 8 puntos
;   0x2ed9..0x2efd  (36 bytes)
DATA_dibujo_2ED9:
	defb 048h,088h,0fdh,02eh,042h,013h,000h,0beh,040h,006h,06ah,076h,020h,08ah,0c5h,05ch	; 2ed9  H...B...@.jv ..\
	defb 040h,010h,08ah,03ah,040h,00ah,095h,02ch,020h,024h,0cfh,046h,040h,006h,07eh,06eh	; 2ee9  @..:@.., $.F@.~n
	defb 040h,08bh,000h,0fah	; 2ef9

; ----------------------------------------------------------------------
; DATOS colores_2EFD: Los colores de el decorado, 3, uno por caracter
;   0x2efd..0x2f01  (4 bytes)
DATA_colores_2EFD:
	defb 0e1h,0e1h,081h,0f1h	; 2efd

; ----------------------------------------------------------------------
; DATOS dibujo_2F01: el decorado, 4: 40 por 8 puntos
;   0x2f01..0x2f2d  (44 bytes)
DATA_dibujo_2F01:
	defb 04ah,088h,02dh,0afh,0f8h,010h,041h,040h,050h,0f3h,0c7h,01eh,007h,082h,0e6h,0abh	; 2f01  J.-...A@P.......
	defb 0b7h,09ah,0dch,0cdh,0f5h,0fah,0f7h,0a9h,0dbh,0abh,0b5h,0bdh,052h,095h,077h,03ah	; 2f11  ............R.w:
	defb 0ddh,0b1h,0aah,0eeh,0ddh,068h,0e4h,036h,0d6h,01ah,0e2h,00eh	; 2f21  .....h.6....

; ----------------------------------------------------------------------
; DATOS color_2F2D: Un solo color para todo el dibujo
;   0x2f2d..0x2f2e  (1 bytes)
DATA_color_2F2D:
	defb 021h	; 2f2d

; ----------------------------------------------------------------------
; DATOS dibujo_2F2E: el decorado, 5: 24 por 8 puntos
;   0x2f2e..0x2f4a  (28 bytes)
DATA_dibujo_2F2E:
	defb 046h,088h,04ah,02fh,0d6h,09eh,0f5h,0efh,0adh,06bh,0bbh,05eh,039h,05dh,0efh,074h	; 2f2e  F.J/.....k.^9].t
	defb 0ebh,0bah,0fah,04eh,0efh,068h,004h,07ch,095h,040h,018h,022h	; 2f3e  ...N.h.|.@."

; ----------------------------------------------------------------------
; DATOS colores_2F4A: Los colores de el decorado, 5, uno por caracter
;   0x2f4a..0x2f4d  (3 bytes)
DATA_colores_2F4A:
	defb 021h,021h,031h	; 2f4a

; ----------------------------------------------------------------------
; DATOS dibujo_2F4D: el decorado, 6: 40 por 8 puntos
;   0x2f4d..0x2f79  (44 bytes)
DATA_dibujo_2F4D:
	defb 04ah,088h,079h,0afh,00ah,002h,082h,008h,01fh,041h,0e0h,078h,0e3h,0cfh,03bh,059h	; 2f4d  J.y......A.x..;Y
	defb 0edh,0d5h,067h,095h,0efh,05fh,0afh,0b3h,04ah,0bdh,0adh,0d5h,0dbh,08dh,0bbh,05ch	; 2f5d  ..g.._..J......\
	defb 0eeh,0a9h,027h,016h,0bbh,077h,055h,070h,047h,058h,06bh,06ch	; 2f6d  ..'..wUpGXkl

; ----------------------------------------------------------------------
; DATOS color_2F79: Un solo color para todo el dibujo
;   0x2f79..0x2f7a  (1 bytes)
DATA_color_2F79:
	defb 031h	; 2f79

; ----------------------------------------------------------------------
; DATOS dibujo_2F7A: el decorado, 7: 32 por 8 puntos
;   0x2f7a..0x2f9e  (36 bytes)
DATA_dibujo_2F7A:
	defb 048h,088h,09eh,0afh,06dh,0aeh,04eh,0e7h,05dh,057h,05bh,077h,075h,0afh,05eh,0f7h	; 2f7a  H...m.N.]W[wu.^.
	defb 02eh,0c7h,05ch,077h,096h,0bah,04bh,0a7h,0d4h,038h,0e3h,08fh,0c9h,09ch,0f9h,03fh	; 2f8a  ..\w..K..8.....?
	defb 0e3h,0c1h,0fch,07fh	; 2f9a

; ----------------------------------------------------------------------
; DATOS color_2F9E: Un solo color para todo el dibujo
;   0x2f9e..0x2f9f  (1 bytes)
DATA_color_2F9E:
	defb 021h	; 2f9e

; ----------------------------------------------------------------------
; DATOS dibujo_2F9F: el decorado, 8: 24 por 8 puntos
;   0x2f9f..0x2fbb  (28 bytes)
DATA_dibujo_2F9F:
	defb 046h,088h,0bbh,02fh,020h,026h,0cch,048h,05bh,016h,05eh,02ch,07ah,055h,099h,0aah	; 2f9f  F../ &.H[.^,zU..
	defb 058h,0c3h,01ah,04dh,099h,0b6h,020h,02eh,00ch,040h,05dh,0f6h	; 2faf  X..M.. ..@].

; ----------------------------------------------------------------------
; DATOS colores_2FBB: Los colores de el decorado, 8, uno por caracter
;   0x2fbb..0x2fbe  (3 bytes)
DATA_colores_2FBB:
	defb 0e1h,0e1h,0f1h	; 2fbb

; ----------------------------------------------------------------------
; DATOS dibujo_2FBE: el decorado, 9: 32 por 8 puntos
;   0x2fbe..0x2fe2  (36 bytes)
DATA_dibujo_2FBE:
	defb 048h,088h,0e2h,0afh,0e7h,072h,075h,0b6h,0eeh,0dah,0eah,0bah,0efh,07ah,0f5h,0aeh	; 2fbe  H....ru......z..
	defb 0eeh,03ah,0e3h,074h,0e5h,0d2h,05dh,069h,0f1h,0c7h,01ch,02bh,0fch,09fh,039h,093h	; 2fce  .:.t..]i...+..9.
	defb 0feh,03fh,083h,0c7h	; 2fde

; ----------------------------------------------------------------------
; DATOS color_2FE2: Un solo color para todo el dibujo
;   0x2fe2..0x2fe3  (1 bytes)
DATA_color_2FE2:
	defb 031h	; 2fe2

; ----------------------------------------------------------------------
; DATOS dibujo_2FE3: el decorado, 10: 64 por 8 puntos
;   0x2fe3..0x3027  (68 bytes)
DATA_dibujo_2FE3:
	defb 050h,088h,027h,0b0h,0d7h,0dch,0cfh,0feh,0fdh,0c7h,09ch,0cdh,029h,033h,0ech,0dch	; 2fe3  P.'.........)3..
	defb 0ech,0efh,023h,032h,016h,0cdh,07eh,0efh,0cfh,07ah,0cch,0c0h,001h,032h,0bbh,0b7h	; 2ff3  ..#2..~..z...2..
	defb 078h,085h,030h,000h,000h,001h,04ch,048h,087h,032h,000h,000h,000h,000h,033h,0a7h	; 3003  x.0...LH.2....3.
	defb 078h,0cch,000h,000h,000h,000h,00ch,018h,000h,000h,000h,000h,000h,000h,000h,000h	; 3013  x...............
	defb 000h,000h,000h,000h	; 3023

; ----------------------------------------------------------------------
; DATOS color_3027: Un solo color para todo el dibujo
;   0x3027..0x3028  (1 bytes)
DATA_color_3027:
	defb 0b1h	; 3027

; ----------------------------------------------------------------------
; DATOS dibujo_3028: el decorado, 11: 64 por 8 puntos
;   0x3028..0x306c  (68 bytes)
DATA_dibujo_3028:
	defb 050h,088h,06ch,0b0h,0ffh,0f3h,0fch,0f3h,0cdh,0f7h,0efh,0ffh,0feh,0ffh,03fh,0dbh	; 3028  P.l...........?.
	defb 0fah,0f3h,0b3h,0fch,0beh,07fh,0d3h,02dh,03fh,0ffh,03fh,077h,05fh,0f3h,02ch,0f2h	; 3038  .......-?.?w_.,.
	defb 0cch,0dfh,0fch,0f3h,0f2h,0cch,0d3h,00dh,033h,033h,0ffh,0ffh,0cdh,033h,000h,000h	; 3048  ........33...3..
	defb 00ch,0cch,0d3h,00bh,032h,0c0h,000h,000h,000h,033h,02ch,0f4h,0c0h,000h,000h,000h	; 3058  ....2....3,.....
	defb 000h,000h,0d3h,00bh	; 3068

; ----------------------------------------------------------------------
; DATOS color_306C: Un solo color para todo el dibujo
;   0x306c..0x306d  (1 bytes)
DATA_color_306C:
	defb 0b1h	; 306c

; ----------------------------------------------------------------------
; DATOS dibujo_306D: el decorado, 12: 48 por 16 puntos
;   0x306d..0x30d1  (100 bytes)
DATA_dibujo_306D:
	defb 04ch,090h,0d1h,030h,0cbh,020h,05ch,0dbh,036h,02bh,0fch,042h,0abh,0eeh,0cdh,086h	; 306d  L..0. \.6+.B....
	defb 0a9h,0b5h,077h,037h,073h,0d5h,073h,01ch,0ach,04dh,0aeh,07ah,0a4h,039h,0d8h,0b7h	; 307d  ..w7s.s..M.z.9..
	defb 044h,025h,0c8h,072h,0d9h,0feh,091h,002h,090h,0c5h,0ach,0dfh,02ah,002h,020h,0cbh	; 308d  D%.r........*. .
	defb 06ch,0fbh,094h,002h,060h,065h,0d9h,06eh,003h,00dh,0b1h,032h,0b2h,0d5h,008h,0f3h	; 309d  l...`e.n...2....
	defb 0c2h,0e5h,0dbh,0eah,035h,00fh,099h,0c3h,031h,0a0h,04fh,0bdh,02ch,00ch,0e4h,053h	; 30ad  ....5...1.O.,..S
	defb 03bh,0f6h,01ah,0bfh,0cbh,0a5h,09fh,03fh,004h,063h,015h,013h,037h,0eeh,081h,088h	; 30bd  ;......?.c..7...
	defb 060h,068h,07bh,073h	; 30cd

; ----------------------------------------------------------------------
; DATOS colores_30D1: Los colores de el decorado, 12, uno por caracter
;   0x30d1..0x30dd  (12 bytes)
DATA_colores_30D1:
	defb 0b1h,0e1h,0e1h,0f1h,0f1h,0f1h,0e1h,0e1h,0e1h,0f1h,0b1h,0b1h	; 30d1  ............

; ----------------------------------------------------------------------
; DATOS dibujo_30DD: el decorado, 13: 40 por 8 puntos
;   0x30dd..0x3109  (44 bytes)
DATA_dibujo_30DD:
	defb 04ah,088h,009h,031h,004h,081h,06eh,0ddh,000h,049h,002h,0b8h,02fh,010h,035h,005h	; 30dd  J..1..n..I../.5.
	defb 0e3h,08fh,024h,062h,00ah,0cch,0d6h,0bah,0dah,005h,0d9h,0beh,08ah,0a4h,00bh,04fh	; 30ed  ..$b...........O
	defb 04ah,096h,048h,015h,0e0h,0b5h,05dh,050h,02fh,035h,05ah,04bh	; 30fd  J.H...]P/5ZK

; ----------------------------------------------------------------------
; DATOS colores_3109: Los colores de el decorado, 13, uno por caracter
;   0x3109..0x310e  (5 bytes)
DATA_colores_3109:
	defb 0b1h,0e1h,0e1h,0f1h,0b1h	; 3109

; ----------------------------------------------------------------------
; DATOS dibujo_310E: el decorado, 14: 40 por 8 puntos
;   0x310e..0x313a  (44 bytes)
DATA_dibujo_310E:
	defb 04ah,088h,03ah,031h,000h,0fdh,0beh,0e7h,000h,003h,007h,045h,0ach,0c0h,044h,000h	; 310e  J.:1.......E..D.
	defb 008h,010h,020h,0a3h,005h,052h,0a1h,0c0h,0d4h,0ffh,0ffh,0feh,022h,074h,000h,000h	; 311e  .. ..R......"t..
	defb 000h,0abh,0a8h,025h,0f5h,076h,056h,0d0h,05bh,03bh,0edh,059h	; 312e  ...%.vV.[;.Y

; ----------------------------------------------------------------------
; DATOS colores_313A: Los colores de el decorado, 14, uno por caracter
;   0x313a..0x313f  (5 bytes)
DATA_colores_313A:
	defb 0b1h,0e1h,0e1h,0f1h,0b1h	; 313a

; ----------------------------------------------------------------------
; DATOS dibujo_313F: el decorado, 15: 16 por 24 puntos
;   0x313f..0x3173  (52 bytes)
DATA_dibujo_313F:
	defb 044h,098h,073h,031h,0b3h,001h,09ch,00ch,0f0h,0b6h,020h,05ch,042h,07eh,080h,0bch	; 313f  D.s1...... \B~..
	defb 080h,0f6h,000h,0eah,009h,076h,001h,0fah,005h,0f6h,012h,0feh,003h,0f6h,002h,0fch	; 314f  .....v..........
	defb 009h,0eah,001h,07ch,080h,0a9h,0f0h,003h,0adh,0f6h,0e7h,0bfh,0ffh,0ech,02ch,043h	; 315f  ...|..........,C
	defb 0c3h,0ach,03ch,050h	; 316f

; ----------------------------------------------------------------------
; DATOS colores_3173: Los colores de el decorado, 15, uno por caracter
;   0x3173..0x3179  (6 bytes)
DATA_colores_3173:
	defb 0b1h,0f1h,0e1h,0f1h,0b1h,0b1h	; 3173

; ----------------------------------------------------------------------
; DATOS dibujo_3179: el decorado, 16: 64 por 8 puntos
;   0x3179..0x31bd  (68 bytes)
DATA_dibujo_3179:
	defb 050h,088h,0bdh,0b1h,0cfh,0fch,0fdh,0ffh,0ffh,03fh,0fdh,0cfh,0fbh,05bh,0afh,0fbh	; 3179  P........?...[..
	defb 03dh,0ffh,0a2h,0fch,0d5h,0bdh,03fh,0ceh,0ech,0ech,0ffh,0fbh,0bfh,0f7h,0f3h,07fh	; 3189  =.....?.........
	defb 0cfh,0cdh,0cbh,03dh,0fbh,07fh,0fbh,03ch,0ffh,0ffh,07eh,0f3h,0b3h,0f6h,0dfh,0fbh	; 3199  ...=...<..~.....
	defb 0fdh,03ch,0f7h,0ffh,03fh,0cbh,07ch,0d3h,0b3h,0dfh,0bdh,07bh,0cfh,0ffh,0ffh,03fh	; 31a9  .<..?.|....{...?
	defb 03fh,0ffh,032h,0f5h	; 31b9

; ----------------------------------------------------------------------
; DATOS color_31BD: Un solo color para todo el dibujo
;   0x31bd..0x31be  (1 bytes)
DATA_color_31BD:
	defb 0b1h	; 31bd

; ----------------------------------------------------------------------
; DATOS dibujo_31BE: el decorado, 17: 64 por 16 puntos
;   0x31be..0x3242  (132 bytes)
DATA_dibujo_31BE:
	defb 050h,090h,042h,0b2h,002h,014h,000h,000h,000h,000h,000h,000h,025h,0a8h,000h,000h	; 31be  P.B.........%...
	defb 000h,000h,000h,000h,00eh,045h,000h,000h,000h,000h,000h,000h,01ch,01eh,000h,000h	; 31ce  .....E..........
	defb 000h,000h,000h,000h,06ah,0bbh,010h,000h,000h,012h,004h,000h,03dh,0eeh,0aah,000h	; 31de  ....j.......=...
	defb 000h,00dh,041h,000h,05ah,047h,075h,020h,000h,013h,010h,08ah,0cfh,00dh,088h,098h	; 31ee  ..A.ZGu ........
	defb 080h,024h,0a1h,036h,0b3h,097h,012h,044h,050h,05ah,0cbh,04dh,066h,0cah,089h,090h	; 31fe  .$.6...DPZ.Mf...
	defb 0a0h,035h,0a5h,0e3h,09ch,0b3h,063h,009h,014h,06bh,0f2h,0b5h,049h,0e1h,0f5h,0a2h	; 320e  .5....c..k..I...
	defb 022h,0ceh,046h,046h,096h,0c9h,058h,0d6h,0cfh,093h,09dh,0abh,0adh,034h,0b4h,06dh	; 321e  ".FF..X......4.m
	defb 073h,031h,073h,0f0h,058h,0eeh,032h,0b8h,0d8h,055h,0beh,0ddh,0bdh,07fh,09dh,0fdh	; 322e  s1s.X.2..U......
	defb 0fdh,0efh,0edh,06eh	; 323e

; ----------------------------------------------------------------------
; DATOS color_3242: Un solo color para todo el dibujo
;   0x3242..0x3243  (1 bytes)
DATA_color_3242:
	defb 0b1h	; 3242

; ----------------------------------------------------------------------
; DATOS dibujo_3243: el decorado, 18: 64 por 16 puntos
;   0x3243..0x32c7  (132 bytes)
DATA_dibujo_3243:
	defb 050h,090h,0c7h,0b2h,000h,002h,000h,000h,000h,000h,000h,001h,024h,028h,080h,000h	; 3243  P...........$(..
	defb 000h,000h,000h,000h,058h,055h,000h,000h,000h,000h,000h,001h,0b5h,067h,0a0h,000h	; 3253  ....XU.......g..
	defb 000h,000h,000h,002h,01eh,0aah,0c0h,000h,000h,000h,084h,001h,08bh,07dh,0a2h,040h	; 3263  .............}.@
	defb 000h,015h,002h,040h,056h,0dbh,045h,020h,000h,008h,0a5h,021h,0cfh,031h,08bh,0d4h	; 3273  ...@V.E ...!.1..
	defb 080h,023h,032h,0c2h,0abh,0cbh,0dah,09eh,000h,085h,055h,068h,096h,0bfh,027h,034h	; 3283  .#2.......Uh..'4
	defb 080h,06ah,039h,0f4h,05fh,017h,08eh,04ch,0c0h,051h,014h,0aeh,0b6h,0bbh,064h,017h	; 3293  .j9._..L.Q....d.
	defb 022h,0a2h,048h,023h,0ech,05eh,0d2h,041h,0a5h,05bh,082h,045h,0bch,08dh,0b4h,02ah	; 32a3  ".H#.^.A.[.E...*
	defb 082h,02dh,0d4h,08ah,0cah,037h,039h,01ch,005h,057h,06ah,0d6h,0a7h,06fh,0d6h,0ceh	; 32b3  .-...79..Wj..o..
	defb 02eh,0adh,0fdh,07ch	; 32c3

; ----------------------------------------------------------------------
; DATOS color_32C7: Un solo color para todo el dibujo
;   0x32c7..0x32c8  (1 bytes)
DATA_color_32C7:
	defb 0b1h	; 32c7

; ----------------------------------------------------------------------
; DATOS dibujo_32C8: el decorado, 19: 32 por 16 puntos
;   0x32c8..0x330c  (68 bytes)
DATA_dibujo_32C8:
	defb 048h,090h,00ch,033h,09dh,080h,003h,0ebh,0b2h,000h,001h,0f5h,0d8h,000h,0b0h,0ffh	; 32c8  H..3............
	defb 020h,015h,07ch,0cbh,0c0h,00bh,0eeh,07fh,080h,057h,077h,075h,000h,0beh,0ffh,06ch	; 32d8   .|......Wwu...l
	defb 001h,05bh,05fh,03fh,000h,0b1h,0b8h,001h,000h,07bh,060h,0bch,002h,0bfh,0c3h,06eh	; 32e8  .[_?.....{`....n
	defb 001h,07eh,085h,0feh,080h,0afh,08ah,0fah,060h,057h,085h,06ch,038h,00ah,0c2h,0f1h	; 32f8  .~......`W.l8...
	defb 0e7h,000h,020h,006h	; 3308

; ----------------------------------------------------------------------
; DATOS colores_330C: Los colores de el decorado, 19, uno por caracter
;   0x330c..0x3314  (8 bytes)
DATA_colores_330C:
	defb 0b1h,0e1h,0f1h,0b1h,0b1h,0e1h,0e1h,0f1h	; 330c  ........

; ----------------------------------------------------------------------
; DATOS dibujo_3314: el decorado, 20: 16 por 24 puntos
;   0x3314..0x3348  (52 bytes)
DATA_dibujo_3314:
	defb 044h,098h,048h,033h,000h,000h,0d1h,064h,02eh,09bh,000h,000h,000h,000h,004h,040h	; 3314  D.H3...d.......@
	defb 022h,02ah,054h,045h,08ah,0aah,055h,055h,0aah,0aah,051h,055h,0aah,0a8h,055h,015h	; 3324  "*TE..UU..QU..U.
	defb 02ah,0aah,051h,055h,0aah,0a2h,055h,055h,0aah,028h,015h,055h,0aah,0aah,054h,085h	; 3334  *.QU..UU.(.U..T.
	defb 048h,000h,000h,000h	; 3344

; ----------------------------------------------------------------------
; DATOS colores_3348: Los colores de el decorado, 20, uno por caracter
;   0x3348..0x334e  (6 bytes)
DATA_colores_3348:
	defb 021h,021h,021h,021h,031h,031h	; 3348

; ----------------------------------------------------------------------
; DATOS dibujo_334E: el decorado, 21: 48 por 16 puntos
;   0x334e..0x33b2  (100 bytes)
DATA_dibujo_334E:
	defb 04ch,090h,0b2h,0b3h,00ch,031h,00ch,080h,0c0h,030h,040h,000h,020h,000h,00dh,000h	; 334e  L....1...0@. ...
	defb 022h,02ch,04bh,02dh,002h,00bh,000h,080h,010h,002h,0c0h,030h,06ch,00ch,003h,000h	; 335e  ",K-.......0l...
	defb 004h,000h,003h,003h,034h,000h,0cbh,000h,000h,000h,003h,034h,000h,00ch,00ch,032h	; 336e  ....4......4...2
	defb 0d0h,000h,0d3h,053h,0c0h,000h,00dh,000h,000h,000h,000h,040h,020h,00ch,083h,040h	; 337e  ...S.......@ ..@
	defb 032h,02ch,000h,000h,04ch,000h,080h,000h,028h,0c0h,000h,034h,002h,00ch,005h,00dh	; 338e  2,..L...(..4....
	defb 003h,00bh,044h,020h,0c0h,002h,0c4h,020h,000h,00ch,003h,060h,000h,0d3h,020h,0c0h	; 339e  ..D ... ...`.. .
	defb 00ch,003h,030h,000h	; 33ae

; ----------------------------------------------------------------------
; DATOS color_33B2: Un solo color para todo el dibujo
;   0x33b2..0x33b3  (1 bytes)
DATA_color_33B2:
	defb 074h	; 33b2

; ----------------------------------------------------------------------
; DATOS dibujo_33B3: el decorado, 22: 32 por 8 puntos
;   0x33b3..0x33d7  (36 bytes)
DATA_dibujo_33B3:
	defb 048h,088h,0d7h,0b3h,0dch,080h,083h,00ch,020h,00ch,030h,000h,086h,030h,0cch,0f2h	; 33b3  H....... .0..0..
	defb 000h,000h,001h,00ch,00bh,000h,000h,000h,0c0h,01bh,00ch,068h,033h,0e4h,032h,017h	; 33c3  ...........h3.2.
	defb 000h,000h,000h,000h	; 33d3

; ----------------------------------------------------------------------
; DATOS color_33D7: Un solo color para todo el dibujo
;   0x33d7..0x33d8  (1 bytes)
DATA_color_33D7:
	defb 074h	; 33d7

; ----------------------------------------------------------------------
; DATOS dibujo_33D8: el decorado, 23: 32 por 32 puntos
;   0x33d8..0x345c  (132 bytes)
DATA_dibujo_33D8:
	defb 048h,0a0h,05ch,034h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 33d8  H.\4............
	defb 012h,000h,000h,000h,0adh,008h,000h,000h,07eh,016h,052h,048h,0ffh,009h,0bdh,0b0h	; 33e8  ........~.RH....
	defb 0ffh,023h,0ffh,0f5h,0eeh,08fh,0f7h,0e8h,0f7h,017h,0efh,0f9h,0efh,0afh,0d7h,0e3h	; 33f8  .#..............
	defb 0e7h,03fh,0ebh,0f1h,0d7h,01fh,0d3h,0e3h,0e7h,02fh,0e7h,0f1h,0eeh,0bfh,0efh,0d3h	; 3408  .?......./......
	defb 0d7h,01fh,0d7h,0e5h,0cfh,08fh,0cbh,0e3h,0e7h,0d7h,097h,0e5h,0f7h,08fh,0cfh,0c3h	; 3418  ................
	defb 0efh,0cfh,0afh,0a7h,0d7h,08fh,057h,0c7h,0e3h,057h,08fh,0cbh,0f1h,08fh,0d7h,0cfh	; 3428  ......W..W......
	defb 0ebh,09fh,0efh,087h,0f7h,097h,0cfh,047h,0e7h,04bh,0eeh,08bh,0ceh,093h,0fdh,007h	; 3438  .......G.K......
	defb 09fh,005h,0eeh,08fh,0feh,09ah,0fdh,02bh,0f5h,00dh,0eah,035h,0aah,047h,054h,09bh	; 3448  .......+...5.GT.
	defb 000h,000h,000h,000h	; 3458

; ----------------------------------------------------------------------
; DATOS colores_345C: Los colores de el decorado, 23, uno por caracter
;   0x345c..0x346c  (16 bytes)
DATA_colores_345C:
	defb 0b1h,0a1h,0b1h,0a1h,0b1h,0a1h,0b1h,0a1h,0b1h,0a1h,0b1h,0a1h,0b1h,0a1h,0b1h,0a1h	; 345c  ................

; ----------------------------------------------------------------------
; DATOS dibujo_346C: el decorado, 24: 48 por 8 puntos
;   0x346c..0x34a0  (52 bytes)
DATA_dibujo_346C:
	defb 04ch,088h,0a0h,0b4h,035h,0deh,0ffh,0beh,0edh,030h,003h,0ffh,0fbh,0fbh,0fbh,08bh	; 346c  L...5....0......
	defb 0cfh,0cfh,0ffh,0ffh,07fh,0e0h,023h,0ffh,0bdh,0ffh,0ffh,0f6h,00dh,0ffh,0efh,0bdh	; 347c  ......#.........
	defb 0f7h,0c8h,0c3h,07fh,0deh,0ffh,0afh,0b0h,034h,0ceh,0f3h,0fbh,03ah,0c4h,043h,011h	; 348c  ........4...:.C.
	defb 004h,064h,044h,00bh	; 349c

; ----------------------------------------------------------------------
; DATOS color_34A0: Un solo color para todo el dibujo
;   0x34a0..0x34a1  (1 bytes)
DATA_color_34A0:
	defb 074h	; 34a0

; ----------------------------------------------------------------------
; DATOS dibujo_34A1: el decorado, 25: 32 por 32 puntos
;   0x34a1..0x3525  (132 bytes)
DATA_dibujo_34A1:
	defb 048h,0a0h,025h,035h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 34a1  H.%5............
	defb 000h,000h,000h,000h,018h,000h,000h,000h,035h,030h,000h,000h,0bbh,01bh,000h,010h	; 34b1  ........50......
	defb 0ffh,03eh,0c3h,068h,0eeh,0afh,0b7h,0f4h,0ffh,01eh,0ffh,0b8h,0f5h,039h,026h,0e2h	; 34c1  .>.h.........9&.
	defb 0eeh,096h,0d9h,073h,0c5h,04bh,0a4h,027h,0aeh,081h,002h,04bh,0cch,0c0h,001h,0a7h	; 34d1  ...s.K.'...K....
	defb 0d5h,080h,001h,04fh,0a9h,000h,000h,08bh,0dah,000h,000h,097h,0b6h,000h,000h,013h	; 34e1  ...O............
	defb 0e4h,000h,000h,025h,0d8h,000h,000h,02bh,0a8h,000h,000h,017h,0d0h,000h,000h,035h	; 34f1  ...%...+.......5
	defb 0c8h,000h,000h,01bh,0d8h,000h,000h,017h,0b0h,000h,000h,00bh,0a0h,010h,000h,00dh	; 3501  ................
	defb 030h,01eh,0c8h,013h,058h,06fh,0f6h,01bh,0d0h,0bbh,0bdh,015h,0a0h,06fh,0eah,00bh	; 3511  0...Xo.......o..
	defb 000h,0ffh,0fdh,000h	; 3521

; ----------------------------------------------------------------------
; DATOS colores_3525: Los colores de el decorado, 25, uno por caracter
;   0x3525..0x3535  (16 bytes)
DATA_colores_3525:
	defb 0b1h,0a1h,0b1h,0a1h,0b1h,0a1h,0b1h,0a1h,0b1h,0a1h,0a1h,0a1h,0b1h,071h,071h,0a1h	; 3525  .............qq.

; ----------------------------------------------------------------------
; DATOS dibujo_3535: el decorado, 26: 32 por 16 puntos
;   0x3535..0x3579  (68 bytes)
DATA_dibujo_3535:
	defb 048h,090h,079h,0b5h,096h,03fh,076h,0cch,04dh,05bh,0abh,065h,0e6h,036h,0d6h,0c2h	; 3535  H.y..?v.M[.e.6..
	defb 054h,00bh,05bh,032h,02ch,096h,0a6h,059h,04ch,023h,054h,083h,0c6h,090h,022h,049h	; 3545  T.[2,..YL#T..."I
	defb 0a8h,094h,0c1h,02ch,04dh,05fh,03bh,076h,0dah,0f3h,0f3h,0ddh,08dh,0dfh,03dh,074h	; 3555  ...,M_;v......=t
	defb 037h,07bh,0f7h,0ceh,05fh,0dfh,0cfh,07dh,0bdh,07eh,0ffh,0feh,057h,0f7h,0b7h,0adh	; 3565  7{.._..}.~..W...
	defb 05fh,06fh,0ech,0dah	; 3575

; ----------------------------------------------------------------------
; DATOS color_3579: Un solo color para todo el dibujo
;   0x3579..0x357a  (1 bytes)
DATA_color_3579:
	defb 074h	; 3579

; ----------------------------------------------------------------------
; DATOS dibujo_357A: el decorado, 27: 32 por 24 puntos
;   0x357a..0x35de  (100 bytes)
DATA_dibujo_357A:
	defb 048h,098h,0deh,0b5h,03dh,0ffh,0ffh,0dch,07ah,0eeh,0f7h,03eh,0efh,09bh,0deh,0ebh	; 357a  H...=...z..>....
	defb 075h,06eh,0fbh,03fh,0dbh,0bdh,0f6h,0afh,07dh,05bh,05eh,0ffh,0ffh,07dh,0b3h,0b7h	; 358a  un.?....}[^..}..
	defb 0ffh,0fbh,0fdh,0ffh,0ffh,0ffh,0ffh,0ffh,07fh,0ffh,0ffh,0feh,0f7h,0ffh,0ffh,0ffh	; 359a  ................
	defb 05fh,0f5h,0ffh,0feh,08fh,0feh,0dfh,076h,0f5h,0f8h,0cfh,035h,06ch,0f8h,0cbh,023h	; 35aa  _......v...5l..#
	defb 031h,058h,063h,022h,07ch,058h,041h,004h,0e8h,011h,010h,008h,0b5h,002h,020h,095h	; 35ba  1Xc"|XA....... .
	defb 022h,045h,010h,042h,04ch,042h,005h,053h,090h,084h,051h,025h,0a2h,048h,012h,002h	; 35ca  "E.BLB.S..Q%.H..
	defb 050h,084h,089h,025h	; 35da

; ----------------------------------------------------------------------
; DATOS color_35DE: Un solo color para todo el dibujo
;   0x35de..0x35df  (1 bytes)
DATA_color_35DE:
	defb 074h	; 35de

; ----------------------------------------------------------------------
; DATOS dibujo_35DF: el decorado, 28: 32 por 16 puntos
;   0x35df..0x3623  (68 bytes)
DATA_dibujo_35DF:
	defb 048h,090h,023h,0b6h,070h,088h,000h,00eh,0e8h,040h,048h,047h,0e0h,004h,040h,04fh	; 35df  H.#.p....@HG..@O
	defb 0f0h,005h,012h,007h,048h,011h,005h,002h,0e2h,020h,082h,00ch,0c2h,011h,042h,046h	; 35ef  ....H.... ....BF
	defb 0f4h,040h,004h,083h,060h,010h,088h,047h,0c2h,080h,004h,006h,0f0h,041h,000h,003h	; 35ff  .@..`..G.....A..
	defb 060h,002h,031h,005h,034h,040h,080h,003h,068h,020h,080h,047h,0e5h,045h,012h,002h	; 360f  `.1.4@..h .G.E..
	defb 0d0h,024h,021h,00fh	; 361f

; ----------------------------------------------------------------------
; DATOS color_3623: Un solo color para todo el dibujo
;   0x3623..0x3624  (1 bytes)
DATA_color_3623:
	defb 074h	; 3623

; ----------------------------------------------------------------------
; DATOS dibujo_3624: el decorado, 29: 32 por 8 puntos
;   0x3624..0x3648  (36 bytes)
DATA_dibujo_3624:
	defb 048h,088h,048h,0b6h,011h,042h,024h,020h,006h,0d4h,01bh,048h,05dh,0fah,0beh,0fdh	; 3624  H.H..B$ ...H]...
	defb 0b7h,0b5h,0fbh,0dah,07fh,0dfh,0dfh,0fdh,0bdh,0bdh,0ffh,07fh,06fh,07fh,0f7h,0feh	; 3634  ............o...
	defb 0f7h,0efh,0fdh,0efh	; 3644

; ----------------------------------------------------------------------
; DATOS color_3648: Un solo color para todo el dibujo
;   0x3648..0x3649  (1 bytes)
DATA_color_3648:
	defb 074h	; 3648

; ----------------------------------------------------------------------
; DATOS dibujo_3649: el decorado, 30: 16 por 32 puntos
;   0x3649..0x368d  (68 bytes)
DATA_dibujo_3649:
	defb 044h,0a0h,08dh,036h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,007h,0e0h	; 3649  D..6............
	defb 018h,018h,0a1h,04dh,0c2h,0b7h,041h,07fh,022h,0dch,025h,07ch,022h,0f8h,011h,0bch	; 3659  ...M..A.".%|"...
	defb 022h,0ech,021h,0fch,020h,0d8h,021h,07ch,022h,0f8h,015h,0bch,022h,0fch,021h,0e8h	; 3669  ".!. .!|"...".!.
	defb 020h,0bch,0a7h,0cdh,0dbh,0f6h,07fh,06bh,06eh,03ch,02ch,054h,03eh,0bch,037h,0ech	; 3679   ......kn<,T>.7.
	defb 01ch,0b8h,007h,0e0h	; 3689

; ----------------------------------------------------------------------
; DATOS colores_368D: Los colores de el decorado, 30, uno por caracter
;   0x368d..0x3695  (8 bytes)
DATA_colores_368D:
	defb 0a1h,0a1h,0a1h,0a1h,0b1h,0b1h,0b4h,0b4h	; 368d  ........

; ----------------------------------------------------------------------
; DATOS dibujo_3695: el decorado, 31: 16 por 32 puntos
;   0x3695..0x36d9  (68 bytes)
DATA_dibujo_3695:
	defb 044h,0a0h,0d9h,036h,000h,000h,007h,0e0h,018h,018h,0a0h,0ach,041h,07ch,082h,0dch	; 3695  D..6........A|..
	defb 064h,07ah,021h,06bh,022h,0bdh,015h,07ch,020h,0f8h,021h,07ch,022h,0ech,025h,0bch	; 36a5  dz!k"..| .!|".%.
	defb 022h,0f8h,015h,078h,022h,0ach,021h,07ch,022h,058h,0a5h,0ech,04fh,034h,09bh,0d8h	; 36b5  "..x".!|"X..O4..
	defb 036h,03ch,034h,096h,03eh,03dh,037h,0f7h,01ch,0d8h,00fh,0f0h,000h,000h,000h,000h	; 36c5  6<4.>=7.........
	defb 000h,000h,000h,000h	; 36d5

; ----------------------------------------------------------------------
; DATOS colores_36D9: Los colores de el decorado, 31, uno por caracter
;   0x36d9..0x36e1  (8 bytes)
DATA_colores_36D9:
	defb 0a1h,0a1h,0b1h,0b1h,0b1h,0b1h,0b4h,0b4h	; 36d9  ........

; ----------------------------------------------------------------------
; DATOS dibujo_36E1: el decorado, 32: 8 por 8 puntos, con su mascara
;   0x36e1..0x36f5  (20 bytes)
DATA_dibujo_36E1:
	defb 042h,008h,0f5h,0b6h,001h,008h,012h,084h,025h,04ah,04bh,0e1h,05ah,069h,04bh,0e1h	; 36e1  B.......%JK.ZiK.
	defb 025h,04ah,05ah,02dh	; 36f1

; ----------------------------------------------------------------------
; DATOS color_36F5: Un solo color para todo el dibujo
;   0x36f5..0x36f6  (1 bytes)
DATA_color_36F5:
	defb 0b1h	; 36f5

; ----------------------------------------------------------------------
; DATOS dibujo_36F6: el decorado, 33: 8 por 32 puntos
;   0x36f6..0x371a  (36 bytes)
DATA_dibujo_36F6:
	defb 042h,0a0h,01ah,037h,02ch,066h,04eh,046h,04ch,046h,00ah,046h,04eh,04eh,044h,046h	; 36f6  B..7,fNFLF.FNNDF
	defb 04eh,04ah,04eh,046h,002h,046h,04eh,04ch,046h,04eh,04ah,014h,00ah,055h,0aah,055h	; 3706  NJNF.FNLFNJ..U.U
	defb 088h,022h,000h,000h	; 3716

; ----------------------------------------------------------------------
; DATOS colores_371A: Los colores de el decorado, 33, uno por caracter
;   0x371a..0x371e  (4 bytes)
DATA_colores_371A:
	defb 0b1h,0b1h,0b1h,031h	; 371a

; ----------------------------------------------------------------------
; DATOS dibujo_371E: el decorado, 34: 8 por 8 puntos, con su mascara
;   0x371e..0x3732  (20 bytes)
DATA_dibujo_371E:
	defb 042h,008h,032h,0b7h,001h,008h,012h,084h,025h,04ah,04bh,0a5h,05ah,069h,04bh,0e1h	; 371e  B.2.....%JK.ZiK.
	defb 025h,086h,05ah,069h	; 372e

; ----------------------------------------------------------------------
; DATOS color_3732: Un solo color para todo el dibujo
;   0x3732..0x3733  (1 bytes)
DATA_color_3732:
	defb 0a1h	; 3732

; ----------------------------------------------------------------------
; DATOS dibujo_3733: el decorado, 35: 8 por 24 puntos
;   0x3733..0x374f  (28 bytes)
DATA_dibujo_3733:
	defb 042h,098h,04fh,0b7h,05ah,02eh,054h,054h,04ah,04ah,045h,045h,002h,042h,045h,04dh	; 3733  B.O.Z.TTJJEE.BEM
	defb 04eh,056h,04eh,056h,04ch,00eh,046h,04eh,05eh,04eh,05eh,04ch	; 3743  NVNVL.FN^N^L

; ----------------------------------------------------------------------
; DATOS color_374F: Un solo color para todo el dibujo
;   0x374f..0x3750  (1 bytes)
DATA_color_374F:
	defb 0a1h	; 374f

; ----------------------------------------------------------------------
; DATOS dibujo_3750: el decorado, 36: 8 por 24 puntos
;   0x3750..0x376c  (28 bytes)
DATA_dibujo_3750:
	defb 042h,098h,06ch,0b7h,052h,00eh,054h,05ah,02ah,054h,066h,0aeh,0c4h,04eh,08eh,09ch	; 3750  B.l.R.TZ*Tf..N..
	defb 056h,04eh,046h,04eh,05eh,056h,04eh,04ch,05ch,056h,04eh,046h	; 3760  VNFN^VNL\VNF

; ----------------------------------------------------------------------
; DATOS color_376C: Un solo color para todo el dibujo
;   0x376c..0x376d  (1 bytes)
DATA_color_376C:
	defb 0a1h	; 376c

; ----------------------------------------------------------------------
; DATOS dibujo_376D: el decorado, 37: 8 por 16 puntos
;   0x376d..0x3781  (20 bytes)
DATA_dibujo_376D:
	defb 042h,090h,081h,0b7h,080h,080h,040h,040h,0a0h,0a0h,050h,050h,028h,028h,014h,016h	; 376d  B.....@@..PP((..
	defb 00bh,005h,002h,001h	; 377d

; ----------------------------------------------------------------------
; DATOS color_3781: Un solo color para todo el dibujo
;   0x3781..0x3782  (1 bytes)
DATA_color_3781:
	defb 0a1h	; 3781

; ----------------------------------------------------------------------
; DATOS dibujo_3782: el decorado, 38: 8 por 16 puntos
;   0x3782..0x3796  (20 bytes)
DATA_dibujo_3782:
	defb 042h,090h,096h,037h,000h,000h,000h,000h,000h,080h,0c0h,060h,0b0h,058h,02eh,01bh	; 3782  B..7.......`.X..
	defb 006h,001h,000h,000h	; 3792

; ----------------------------------------------------------------------
; DATOS colores_3796: Los colores de el decorado, 38, uno por caracter
;   0x3796..0x3798  (2 bytes)
DATA_colores_3796:
	defb 0a1h,021h	; 3796

; ----------------------------------------------------------------------
; DATOS dibujo_3798: el decorado, 39: 8 por 24 puntos, con su mascara
;   0x3798..0x37cc  (52 bytes)
DATA_dibujo_3798:
	defb 042h,018h,0cch,037h,008h,000h,008h,000h,084h,000h,084h,000h,04ah,000h,04ah,000h	; 3798  B..7........J.J.
	defb 0a5h,000h,0a5h,000h,05ah,008h,05ah,008h,025h,084h,025h,04ah,012h,02dh,001h,096h	; 37a8  ....Z.Z.%.%J.-..
	defb 000h,04bh,000h,025h,000h,012h,000h,001h,000h,000h,000h,000h,000h,000h,000h,000h	; 37b8  .K.%............
	defb 000h,000h,000h,000h	; 37c8

; ----------------------------------------------------------------------
; DATOS colores_37CC: Los colores de el decorado, 39, uno por caracter
;   0x37cc..0x37cf  (3 bytes)
DATA_colores_37CC:
	defb 0a1h,021h,021h	; 37cc

; ----------------------------------------------------------------------
; DATOS dibujo_37CF: el decorado, 40: 16 por 24 puntos, con su mascara
;   0x37cf..0x3833  (100 bytes)
DATA_dibujo_37CF:
	defb 044h,018h,033h,038h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 37cf  D.38............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,008h,000h,000h,000h,084h,000h,000h,000h	; 37df  ................
	defb 04ah,000h,000h,000h,02dh,000h,000h,000h,096h,008h,000h,000h,04bh,084h,000h,000h	; 37ef  J...-.......K...
	defb 025h,04ah,000h,000h,012h,02dh,000h,000h,001h,096h,008h,000h,000h,04bh,084h,000h	; 37ff  %J...-.......K..
	defb 000h,025h,04bh,000h,000h,012h,0b4h,00ch,000h,001h,069h,0c3h,000h,000h,016h,0b4h	; 380f  .%K.......i.....
	defb 000h,000h,001h,069h,000h,000h,000h,016h,000h,000h,000h,001h,000h,000h,000h,000h	; 381f  ...i............
	defb 000h,000h,000h,000h	; 382f

; ----------------------------------------------------------------------
; DATOS colores_3833: Los colores de el decorado, 40, uno por caracter
;   0x3833..0x3839  (6 bytes)
DATA_colores_3833:
	defb 021h,001h,021h,021h,031h,031h	; 3833

; ----------------------------------------------------------------------
; DATOS dibujo_3839: el decorado, 41: 16 por 32 puntos
;   0x3839..0x387d  (68 bytes)
DATA_dibujo_3839:
	defb 044h,0a0h,07dh,038h,000h,000h,007h,0e0h,018h,018h,030h,0ach,021h,07dh,022h,0ffh	; 3839  D.}8......0.!}".
	defb 065h,076h,0e2h,0fch,0a1h,0dch,030h,0f8h,021h,07ch,022h,0ech,021h,0b4h,032h,0fch	; 3849  ev....0.!|".!.2.
	defb 025h,0dch,023h,0f8h,025h,0bch,022h,0ech,021h,074h,027h,0cdh,02dh,0fah,01ah,037h	; 3859  %.#.%.".!t'.-..7
	defb 034h,05ch,068h,0aah,0ech,05ah,0f6h,034h,0ddh,0d8h,007h,0e0h,000h,000h,000h,000h	; 3869  4\h..Z.4........
	defb 000h,000h,000h,000h	; 3879

; ----------------------------------------------------------------------
; DATOS colores_387D: Los colores de el decorado, 41, uno por caracter
;   0x387d..0x3885  (8 bytes)
DATA_colores_387D:
	defb 0a1h,0a1h,0b1h,0b1h,0b1h,0b1h,0b4h,0b4h	; 387d  ........

; ----------------------------------------------------------------------
; DATOS dibujo_3885: el decorado, 42: 16 por 32 puntos, con su mascara
;   0x3885..0x3909  (132 bytes)
DATA_dibujo_3885:
	defb 044h,020h,009h,039h,000h,000h,00fh,00fh,000h,001h,069h,0b4h,000h,007h,096h,04bh	; 3885  D .9......i....K
	defb 000h,03ch,00fh,00fh,001h,04bh,00fh,00fh,003h,087h,00fh,04bh,016h,00fh,0a5h,0a5h	; 3895  .<...K.....K....
	defb 02dh,05ah,05ah,05ah,02dh,087h,087h,0a5h,05ah,05ah,05ah,04bh,02dh,0a5h,0a5h,0a5h	; 38a5  -ZZZ-...ZZZK-...
	defb 05ah,01eh,04bh,05ah,02dh,0a5h,0a5h,0a5h,01eh,05ah,05ah,05ah,04bh,087h,0a5h,087h	; 38b5  Z.KZ-....ZZZK...
	defb 01eh,05ah,05ah,05ah,025h,0a5h,0a5h,0a5h,016h,05ah,04bh,05ah,003h,0a5h,02dh,0a5h	; 38c5  .ZZZ%....ZKZ..-.
	defb 003h,05ah,05ah,05ah,003h,02dh,0a5h,087h,001h,01eh,05ah,05ah,003h,00fh,02dh,0a5h	; 38d5  .ZZZ.-....ZZ..-.
	defb 003h,00fh,00fh,05ah,016h,00fh,00fh,00fh,025h,0a5h,00fh,00fh,034h,0d2h,04bh,00fh	; 38e5  ...Z....%...4.K.
	defb 03ch,0e1h,087h,00fh,05ah,0b4h,0a5h,04bh,078h,01eh,0d2h,0a5h,03ch,0b4h,0e1h,0c3h	; 38f5  <...Z..Kx...<...
	defb 078h,0f0h,078h,0a5h	; 3905

; ----------------------------------------------------------------------
; DATOS colores_3909: Los colores de el decorado, 42, uno por caracter
;   0x3909..0x3911  (8 bytes)
DATA_colores_3909:
	defb 021h,020h,020h,020h,031h,030h,0b1h,0a0h	; 3909  !   10..

; ----------------------------------------------------------------------
; DATOS dibujo_3911: el decorado, 43: 16 por 8 puntos
;   0x3911..0x3925  (20 bytes)
DATA_dibujo_3911:
	defb 044h,088h,025h,039h,07bh,09fh,073h,03fh,036h,01fh,07fh,01fh,055h,037h,036h,01fh	; 3911  D.%9{.s?6...U76.
	defb 00ch,07ah,000h,000h	; 3921

; ----------------------------------------------------------------------
; DATOS colores_3925: Los colores de el decorado, 43, uno por caracter
;   0x3925..0x3927  (2 bytes)
DATA_colores_3925:
	defb 0b1h,0a1h	; 3925

; ----------------------------------------------------------------------
; DATOS dibujo_3927: el decorado, 44: 16 por 16 puntos
;   0x3927..0x394b  (36 bytes)
DATA_dibujo_3927:
	defb 044h,090h,04bh,039h,0cdh,0feh,09ah,0fah,08ch,07ch,09ch,0fch,0dah,07eh,0cch,0beh	; 3927  D.K9.....|...~..
	defb 0deh,07ch,0dch,03eh,0ceh,07ch,0adh,03ch,0e6h,07ah,0d7h,03eh,0e7h,01ch,0f6h,0beh	; 3937  .|.>.|.<.z.>....
	defb 0f3h,0bch,0ebh,0feh	; 3947

; ----------------------------------------------------------------------
; DATOS colores_394B: Los colores de el decorado, 44, uno por caracter
;   0x394b..0x394f  (4 bytes)
DATA_colores_394B:
	defb 0b1h,0a1h,0b1h,0a1h	; 394b

; ----------------------------------------------------------------------
; DATOS dibujo_394F: el decorado, 45: 16 por 16 puntos
;   0x394f..0x3973  (36 bytes)
DATA_dibujo_394F:
	defb 044h,090h,073h,039h,07fh,0b3h,05fh,059h,03eh,031h,03fh,039h,07eh,05bh,07dh,033h	; 394f  D.s9.._Y>1?9~[}3
	defb 03eh,07bh,07ch,03bh,03eh,073h,03ch,0b5h,05eh,067h,07ch,0ebh,038h,0e7h,07dh,06fh	; 395f  >{|;>s<.^g|.8.}o
	defb 03dh,0cfh,07fh,0d7h	; 396f

; ----------------------------------------------------------------------
; DATOS colores_3973: Los colores de el decorado, 45, uno por caracter
;   0x3973..0x3977  (4 bytes)
DATA_colores_3973:
	defb 0b1h,0a1h,0b1h,0a1h	; 3973

; ----------------------------------------------------------------------
; DATOS dibujo_3977: el decorado, 46: 16 por 32 puntos, con su mascara
;   0x3977..0x39fb  (132 bytes)
DATA_dibujo_3977:
	defb 044h,020h,0fbh,039h,00fh,00fh,000h,000h,05ah,069h,008h,000h,0a5h,096h,00eh,000h	; 3977  D .9....Zi......
	defb 00fh,02dh,0c3h,000h,00fh,00fh,02dh,008h,04bh,00fh,05ah,00ch,087h,0a5h,00fh,086h	; 3987  .-....-.K.Z.....
	defb 05ah,05ah,05ah,04bh,0a5h,087h,0a5h,0c3h,05ah,05ah,05ah,02dh,0a5h,0a5h,0a5h,0c3h	; 3997  ZZZK....ZZZ-....
	defb 05ah,05ah,01eh,02dh,087h,0a5h,0a5h,087h,05ah,05ah,05ah,04bh,0a5h,0a5h,0a5h,0a5h	; 39a7  ZZ.-....ZZZK....
	defb 05ah,04bh,05ah,04bh,0a5h,0a5h,0a5h,04ah,05ah,05ah,05ah,00eh,087h,0a5h,096h,00ch	; 39b7  ZKZK...JZZZ.....
	defb 05ah,05ah,04bh,00ch,02dh,0a5h,087h,008h,05ah,04bh,087h,00ch,096h,04bh,00fh,00ch	; 39c7  ZZK.-...ZK...K..
	defb 02dh,00fh,00fh,00ch,00fh,00fh,00fh,086h,00fh,00fh,05ah,04ah,00fh,02dh,0b4h,0c2h	; 39d7  -.........ZJ.-..
	defb 00fh,01eh,078h,0c3h,02dh,05ah,0d2h,0a5h,05ah,0b4h,087h,0e1h,03ch,078h,0d2h,0c3h	; 39e7  ..x.-Z..Z...<x..
	defb 05ah,0e1h,0f0h,0e1h	; 39f7

; ----------------------------------------------------------------------
; DATOS colores_39FB: Los colores de el decorado, 46, uno por caracter
;   0x39fb..0x3a03  (8 bytes)
DATA_colores_39FB:
	defb 020h,021h,020h,020h,030h,031h,0b0h,0a1h	; 39fb   !  01..

; ----------------------------------------------------------------------
; DATOS dibujo_3A03: el decorado, 47: 16 por 8 puntos
;   0x3a03..0x3a17  (20 bytes)
DATA_dibujo_3A03:
	defb 044h,088h,017h,03ah,0f9h,0deh,0fch,0ceh,0f8h,06ch,0f8h,0feh,0ech,0aah,0f8h,06ch	; 3a03  D..:.....l.....l
	defb 05eh,030h,000h,000h	; 3a13

; ----------------------------------------------------------------------
; DATOS colores_3A17: Los colores de el decorado, 47, uno por caracter
;   0x3a17..0x3a19  (2 bytes)
DATA_colores_3A17:
	defb 0b1h,0a1h	; 3a17

; ----------------------------------------------------------------------
; DATOS dibujo_3A19: el decorado, 48: 8 por 16 puntos
;   0x3a19..0x3a2d  (20 bytes)
DATA_dibujo_3A19:
	defb 042h,090h,02dh,0bah,001h,001h,002h,002h,005h,005h,00ah,00ah,014h,014h,028h,068h	; 3a19  B.-...........(h
	defb 0d0h,0a0h,040h,080h	; 3a29

; ----------------------------------------------------------------------
; DATOS color_3A2D: Un solo color para todo el dibujo
;   0x3a2d..0x3a2e  (1 bytes)
DATA_color_3A2D:
	defb 0a1h	; 3a2d

; ----------------------------------------------------------------------
; DATOS dibujo_3A2E: el decorado, 49: 8 por 16 puntos
;   0x3a2e..0x3a42  (20 bytes)
DATA_dibujo_3A2E:
	defb 042h,090h,042h,03ah,000h,000h,000h,000h,000h,001h,003h,006h,00dh,01ah,064h,098h	; 3a2e  B.B:..........d.
	defb 060h,080h,000h,000h	; 3a3e

; ----------------------------------------------------------------------
; DATOS colores_3A42: Los colores de el decorado, 49, uno por caracter
;   0x3a42..0x3a44  (2 bytes)
DATA_colores_3A42:
	defb 0a1h,021h	; 3a42

; ----------------------------------------------------------------------
; DATOS dibujo_3A44: el decorado, 50: 8 por 24 puntos, con su mascara
;   0x3a44..0x3a78  (52 bytes)
DATA_dibujo_3A44:
	defb 042h,018h,078h,03ah,000h,001h,000h,001h,000h,012h,000h,012h,000h,025h,000h,025h	; 3a44  B.x:.........%.%
	defb 000h,05ah,000h,05ah,001h,0a5h,001h,0a5h,012h,04ah,025h,04ah,04bh,084h,096h,008h	; 3a54  .Z.Z.....J%JK...
	defb 02dh,000h,04ah,000h,084h,000h,008h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3a64  -.J.............
	defb 000h,000h,000h,000h	; 3a74

; ----------------------------------------------------------------------
; DATOS colores_3A78: Los colores de el decorado, 50, uno por caracter
;   0x3a78..0x3a7b  (3 bytes)
DATA_colores_3A78:
	defb 0a1h,021h,021h	; 3a78

; ----------------------------------------------------------------------
; DATOS dibujo_3A7B: el decorado, 51: 16 por 24 puntos, con su mascara
;   0x3a7b..0x3adf  (100 bytes)
DATA_dibujo_3A7B:
	defb 044h,018h,0dfh,03ah,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3a7b  D..:............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,000h,000h,000h,012h	; 3a8b  ................
	defb 000h,000h,000h,025h,000h,000h,000h,04bh,000h,000h,001h,096h,000h,000h,012h,02dh	; 3a9b  ...%...K.......-
	defb 000h,000h,025h,04ah,000h,000h,04bh,084h,000h,001h,096h,008h,000h,012h,02dh,000h	; 3aab  ..%J..K.......-.
	defb 000h,02dh,04ah,000h,003h,0d2h,084h,000h,03ch,069h,008h,000h,0d2h,086h,000h,000h	; 3abb  .-J.....<i......
	defb 069h,008h,000h,000h,086h,000h,000h,000h,008h,000h,000h,000h,000h,000h,000h,000h	; 3acb  i...............
	defb 000h,000h,000h,000h	; 3adb

; ----------------------------------------------------------------------
; DATOS colores_3ADF: Los colores de el decorado, 51, uno por caracter
;   0x3adf..0x3ae5  (6 bytes)
DATA_colores_3ADF:
	defb 001h,021h,021h,021h,031h,031h	; 3adf

; ----------------------------------------------------------------------
; DATOS dibujo_3AE5: el decorado, 62: 24 por 24 puntos, con su mascara
;   0x3ae5..0x3b79  (148 bytes)
DATA_dibujo_3AE5:
	defb 046h,018h,079h,03bh,000h,000h,01eh,00fh,000h,000h,000h,001h,02dh,0c3h,008h,000h	; 3ae5  F.y;........-...
	defb 000h,001h,05ah,069h,008h,000h,000h,001h,04bh,0e1h,008h,000h,000h,001h,05ah,069h	; 3af5  ..Zi....K.....Zi
	defb 008h,000h,000h,001h,04bh,0e1h,008h,000h,000h,001h,05ah,069h,008h,000h,000h,000h	; 3b05  ....K.....Zi....
	defb 02dh,04bh,008h,000h,00fh,00eh,016h,087h,003h,00fh,05ah,0c3h,034h,0c3h,007h,0a5h	; 3b15  -K........Z.4...
	defb 03ch,0a5h,025h,02dh,03ch,04bh,05ah,0e1h,01ah,0e1h,04bh,02dh,00fh,0d2h,01ah,04bh	; 3b25  <.%-<KZ...K-...K
	defb 04bh,0e1h,04bh,078h,009h,0e1h,096h,0c3h,02dh,01eh,00dh,069h,0b4h,04bh,016h,0a5h	; 3b35  K.Kx....-..i.K..
	defb 087h,0a5h,078h,086h,003h,01eh,0c3h,069h,087h,00fh,016h,0a5h,069h,0b4h,069h,02dh	; 3b45  ..x....i....i.i-
	defb 02dh,0f0h,0a5h,078h,00fh,0c3h,05ah,0f0h,05ah,03ch,05ah,02dh,078h,096h,0e1h,078h	; 3b55  -..x..Z.Z<Z-x..x
	defb 05ah,0c3h,02dh,00fh,0e1h,0b4h,069h,00fh,01eh,0b4h,03ch,069h,0b4h,087h,069h,0e1h	; 3b65  Z.-...i...<i..i.
	defb 0d2h,05ah,0c3h,0e1h	; 3b75

; ----------------------------------------------------------------------
; DATOS colores_3B79: Los colores de el decorado, 62, uno por caracter
;   0x3b79..0x3b82  (9 bytes)
DATA_colores_3B79:
	defb 001h,080h,001h,081h,031h,081h,031h,030h,030h	; 3b79  ....1.100

; ----------------------------------------------------------------------
; DATOS dibujo_3B82: el decorado, 63: 24 por 8 puntos, con su mascara
;   0x3b82..0x3bb6  (52 bytes)
DATA_dibujo_3B82:
	defb 046h,008h,0b6h,0bbh,003h,00fh,009h,00fh,00fh,000h,016h,0f0h,00fh,0f0h,0e1h,00ch	; 3b82  F...............
	defb 034h,078h,0d2h,0e1h,0b4h,086h,02dh,087h,0a5h,087h,05ah,0c2h,078h,03ch,04bh,078h	; 3b92  4x....-...Z.x<Kx
	defb 087h,0c3h,02dh,069h,00fh,0d2h,0f0h,069h,007h,0c3h,0d2h,069h,05ah,0a5h,03ch,0d2h	; 3ba2  ..-i...i...iZ.<.
	defb 0a5h,0f0h,02dh,0c3h	; 3bb2

; ----------------------------------------------------------------------
; DATOS color_3BB6: Un solo color para todo el dibujo
;   0x3bb6..0x3bb7  (1 bytes)
DATA_color_3BB6:
	defb 031h	; 3bb6

; ----------------------------------------------------------------------
; DATOS dibujo_3BB7: el decorado, 64: 32 por 8 puntos, con su mascara
;   0x3bb7..0x3bfb  (68 bytes)
DATA_dibujo_3BB7:
	defb 048h,008h,0fbh,0bbh,006h,000h,00fh,00ch,001h,00eh,00fh,008h,02dh,00bh,078h,0c3h	; 3bb7  H...........-.x.
	defb 003h,0e1h,078h,00ch,078h,01eh,096h,069h,03ch,078h,096h,086h,02dh,0f0h,078h,0d2h	; 3bc7  ..x.x..i<x..-.x.
	defb 05ah,0f0h,0e1h,0c2h,034h,078h,0c3h,0e1h,0b4h,0f0h,0f0h,0c3h,016h,0f0h,01eh,069h	; 3bd7  Z...4x.........i
	defb 0f0h,0c3h,078h,0a5h,007h,00fh,0f0h,087h,0e1h,02dh,087h,0c3h,03ch,05ah,0d2h,0d2h	; 3be7  ..x......-..<Z..
	defb 0d2h,05ah,05ah,069h	; 3bf7

; ----------------------------------------------------------------------
; DATOS color_3BFB: Un solo color para todo el dibujo
;   0x3bfb..0x3bfc  (1 bytes)
DATA_color_3BFB:
	defb 031h	; 3bfb

; ----------------------------------------------------------------------
; DATOS dibujo_3BFC: el decorado, 65: 32 por 8 puntos
;   0x3bfc..0x3c20  (36 bytes)
DATA_dibujo_3BFC:
	defb 048h,088h,020h,0bch,031h,0feh,0feh,024h,05bh,0fdh,07fh,012h,0b3h,072h,01dh,08dh	; 3bfc  H. .1..$[....r..
	defb 007h,0cch,0e3h,0cah,08dh,039h,018h,0a6h,01eh,0d6h,0ceh,065h,0bdh,0a5h,033h,02bh	; 3c0c  .....9.....e..3+
	defb 032h,0dah,06ch,095h	; 3c1c

; ----------------------------------------------------------------------
; DATOS color_3C20: Un solo color para todo el dibujo
;   0x3c20..0x3c21  (1 bytes)
DATA_color_3C20:
	defb 031h	; 3c20

; ----------------------------------------------------------------------
; DATOS dibujo_3C21: el decorado, 66: 24 por 8 puntos
;   0x3c21..0x3c3d  (28 bytes)
DATA_dibujo_3C21:
	defb 046h,088h,03dh,0bch,0c5h,042h,00ah,073h,0ddh,065h,06dh,03eh,0f6h,0c6h,0dfh,070h	; 3c21  F.=..B.s.em>...p
	defb 0adh,07eh,0bah,0b3h,0cfh,059h,04dh,0b7h,09ch,0b7h,063h,0eeh	; 3c31  .~...YM...c.

; ----------------------------------------------------------------------
; DATOS color_3C3D: Un solo color para todo el dibujo
;   0x3c3d..0x3c3e  (1 bytes)
DATA_color_3C3D:
	defb 031h	; 3c3d

; ----------------------------------------------------------------------
; DATOS dibujo_3C3E: el decorado, 67: 32 por 8 puntos, con su mascara
;   0x3c3e..0x3c82  (68 bytes)
DATA_dibujo_3C3E:
	defb 048h,008h,082h,03ch,000h,001h,00fh,00fh,00fh,00ch,00eh,002h,000h,016h,0f0h,0f0h	; 3c3e  H..<............
	defb 03ch,0c3h,0e1h,02dh,000h,069h,02dh,0e1h,069h,078h,0b4h,0c3h,001h,0c3h,078h,0a5h	; 3c4e  <..-.i-.ix....x.
	defb 0c3h,0f0h,0e1h,0c3h,001h,087h,0b4h,0e1h,0d2h,0e1h,078h,0a5h,012h,00fh,078h,0a5h	; 3c5e  ..........x...x.
	defb 0d2h,0c3h,087h,04bh,012h,00fh,0b4h,069h,069h,096h,0d2h,0a5h,025h,00fh,078h,0d2h	; 3c6e  ...K...ii...%.x.
	defb 03ch,0e1h,0b4h,069h	; 3c7e

; ----------------------------------------------------------------------
; DATOS colores_3C82: Los colores de el decorado, 67, uno por caracter
;   0x3c82..0x3c86  (4 bytes)
DATA_colores_3C82:
	defb 0e1h,0f0h,031h,031h	; 3c82

; ----------------------------------------------------------------------
; DATOS dibujo_3C86: el decorado, 68: 32 por 8 puntos
;   0x3c86..0x3caa  (36 bytes)
DATA_dibujo_3C86:
	defb 048h,088h,0aah,03ch,020h,0f7h,080h,03ah,041h,06ah,070h,0ach,042h,0b4h,082h,066h	; 3c86  H..< ..:Ajp.B..f
	defb 041h,07dh,017h,034h,042h,0bah,02eh,056h,041h,05ah,055h,03ah,0a0h,0aah,02eh,06ch	; 3c96  A}.4B..VAZU:...l
	defb 050h,015h,008h,0b9h	; 3ca6

; ----------------------------------------------------------------------
; DATOS colores_3CAA: Los colores de el decorado, 68, uno por caracter
;   0x3caa..0x3cae  (4 bytes)
DATA_colores_3CAA:
	defb 0e1h,0f1h,0f1h,031h	; 3caa

; ----------------------------------------------------------------------
; DATOS dibujo_3CAE: el decorado, 69: 48 por 16 puntos, con su mascara
;   0x3cae..0x3d72  (196 bytes)
DATA_dibujo_3CAE:
	defb 04ch,010h,072h,03dh,000h,007h,00fh,00fh,00ch,000h,001h,00fh,00bh,00eh,007h,00ch	; 3cae  L.r=............
	defb 004h,078h,0d2h,0f0h,087h,000h,003h,0d2h,01eh,0c3h,02dh,086h,04bh,0f0h,0f0h,078h	; 3cbe  .x........-.K..x
	defb 069h,008h,012h,078h,096h,069h,078h,04ah,078h,0f0h,0f0h,0b4h,0d2h,00ch,016h,0f0h	; 3cce  i..x.ixJx.......
	defb 02dh,0a5h,0f0h,0e1h,05ah,087h,0d2h,096h,0e1h,086h,02dh,0f0h,087h,04bh,0c3h,0c3h	; 3cde  -...Z.....-..K..
	defb 069h,03ch,078h,05ah,0f0h,0c3h,01eh,01eh,0c3h,096h,0b4h,069h,069h,0e1h,03ch,0e1h	; 3cee  i<xZ.......ii.<.
	defb 0f0h,03ch,0c3h,0e1h,04bh,0a5h,0f0h,0e1h,034h,04bh,012h,0e1h,04bh,0f0h,02dh,0f0h	; 3cfe  .<..K...4K..K.-.
	defb 0a5h,078h,0b4h,0c3h,003h,00ch,001h,0d2h,03ch,0c3h,0b4h,0f0h,0c3h,05ah,069h,0c2h	; 3d0e  .x......<....Zi.
	defb 000h,000h,000h,069h,0e1h,03ch,0f0h,01eh,069h,0f0h,05ah,087h,000h,000h,000h,05ah	; 3d1e  ...i.<..i.Z....Z
	defb 087h,0f0h,00fh,00fh,0e1h,0a5h,0f0h,02dh,000h,000h,008h,02dh,0f0h,00fh,0f0h,04bh	; 3d2e  .......-...-...K
	defb 069h,0e1h,0a5h,05ah,000h,001h,084h,05ah,0e1h,0f0h,069h,087h,069h,069h,078h,02dh	; 3d3e  i..Z...Z..i.iix-
	defb 000h,001h,0c3h,0f0h,096h,0d2h,0b4h,0a5h,02dh,0a5h,0b4h,02dh,000h,001h,0f0h,0e1h	; 3d4e  ........-..-....
	defb 00bh,0e1h,0d2h,04bh,069h,0e1h,0f0h,069h,000h,000h,078h,086h,016h,0c3h,0d2h,0a5h	; 3d5e  ...Ki..i..x.....
	defb 0c3h,0e1h,0b4h,069h	; 3d6e

; ----------------------------------------------------------------------
; DATOS colores_3D72: Los colores de el decorado, 69, uno por caracter
;   0x3d72..0x3d7e  (12 bytes)
DATA_colores_3D72:
	defb 031h,031h,031h,031h,031h,031h,001h,031h,031h,030h,030h,031h	; 3d72  111111.11001

; ----------------------------------------------------------------------
; DATOS dibujo_3D7E: el decorado, 70: 48 por 8 puntos
;   0x3d7e..0x3db2  (52 bytes)
DATA_dibujo_3D7E:
	defb 04ch,088h,0b2h,0bdh,034h,008h,0bfh,0b7h,0adh,07ah,0cbh,093h,043h,07fh,05dh,0aeh	; 3d7e  L...4....z..C.].
	defb 0bdh,06dh,03ch,0dch,0f9h,055h,0cch,0b6h,0efh,033h,0b0h,0e2h,0f6h,055h,0ddh,0afh	; 3d8e  .m<..U...3...U..
	defb 06eh,05dh,0ebh,03ah,0b6h,0ddh,0d3h,0a3h,0fbh,095h,0b7h,06fh,02dh,055h,0f5h,0b2h	; 3d9e  n].:.......o-U..
	defb 0edh,0f2h,0d6h,0eeh	; 3dae

; ----------------------------------------------------------------------
; DATOS color_3DB2: Un solo color para todo el dibujo
;   0x3db2..0x3db3  (1 bytes)
DATA_color_3DB2:
	defb 031h	; 3db2

; ----------------------------------------------------------------------
; DATOS suelto_dibujo_3DB3: 24 por 8 puntos: no lo usa nadie
;   0x3db3..0x3dcf  (28 bytes)
DATA_suelto_dibujo_3DB3:
	defb 046h,088h,0cfh,0bdh,0c5h,042h,00ah,073h,0ddh,065h,06dh,03eh,0f6h,0c6h,0dfh,070h	; 3db3  F....B.s.em>...p
	defb 0adh,07eh,0bah,0b3h,0cfh,059h,04dh,0b7h,09ch,0b7h,063h,0eeh	; 3dc3  .~...YM...c.

; ----------------------------------------------------------------------
; DATOS restos_3DCF: Un byte de sobra
;   0x3dcf..0x3dd0  (1 bytes)
DATA_restos_3DCF:
	defb 031h	; 3dcf

; ----------------------------------------------------------------------
; DATOS dibujo_3DD0: el decorado, 52: 24 por 8 puntos
;   0x3dd0..0x3dec  (28 bytes)
DATA_dibujo_3DD0:
	defb 046h,088h,0ech,0bdh,0ffh,0d4h,0ffh,0ffh,0a1h,07fh,0ffh,000h,07fh,0fah,080h,0bfh	; 3dd0  F...............
	defb 0fch,000h,05fh,0fah,000h,00fh,0f8h,000h,017h,0fch,000h,00fh	; 3de0  .._.........

; ----------------------------------------------------------------------
; DATOS color_3DEC: Un solo color para todo el dibujo
;   0x3dec..0x3ded  (1 bytes)
DATA_color_3DEC:
	defb 071h	; 3dec

; ----------------------------------------------------------------------
; DATOS dibujo_3DED: el decorado, 53: 48 por 8 puntos
;   0x3ded..0x3e21  (52 bytes)
DATA_dibujo_3DED:
	defb 04ch,088h,021h,0beh,0f0h,000h,003h,0ffh,0ffh,003h,0f8h,000h,000h,0ffh,0fch,007h	; 3ded  L.!.............
	defb 0feh,00fh,000h,03fh,0f8h,00fh,0ffh,0ffh,0c0h,00fh,0f0h,01fh,0ffh,0ffh,0f8h,003h	; 3dfd  ...?............
	defb 0e0h,03fh,0ffh,0ffh,0feh,001h,0c0h,07fh,0ffh,0ffh,0ffh,080h,080h,0ffh,0ffh,0ffh	; 3e0d  .?..............
	defb 0ffh,0c0h,001h,0ffh	; 3e1d

; ----------------------------------------------------------------------
; DATOS color_3E21: Un solo color para todo el dibujo
;   0x3e21..0x3e22  (1 bytes)
DATA_color_3E21:
	defb 071h	; 3e21

; ----------------------------------------------------------------------
; DATOS dibujo_3E22: el decorado, 54: 72 por 8 puntos
;   0x3e22..0x3e6e  (76 bytes)
DATA_dibujo_3E22:
	defb 052h,088h,06eh,0beh,0feh,0a4h,000h,000h,000h,000h,000h,000h,00fh,0f5h,000h,000h	; 3e22  R.n.............
	defb 000h,000h,000h,000h,000h,007h,0a8h,000h,000h,000h,004h,000h,000h,002h,00bh,0c0h	; 3e32  ................
	defb 000h,000h,000h,02ah,080h,000h,005h,057h,0a0h,000h,000h,004h,01fh,051h,020h,01fh	; 3e42  ...*...W.....Q .
	defb 0bfh,0c0h,002h,080h,08ah,01fh,0eah,0d4h,00fh,0ffh,0e8h,009h,001h,0d8h,00fh,0fdh	; 3e52  ................
	defb 0feh,007h,0ffh,0f5h,017h,0c0h,0f0h,00fh,0ffh,0ffh,003h,0ffh	; 3e62  ............

; ----------------------------------------------------------------------
; DATOS color_3E6E: Un solo color para todo el dibujo
;   0x3e6e..0x3e6f  (1 bytes)
DATA_color_3E6E:
	defb 071h	; 3e6e

; ----------------------------------------------------------------------
; DATOS dibujo_3E6F: el decorado, 55: 64 por 16 puntos
;   0x3e6f..0x3ef3  (132 bytes)
DATA_dibujo_3E6F:
	defb 050h,090h,0f3h,0beh,0feh,0cch,0dfh,040h,000h,000h,000h,003h,0f9h,020h,03ah,080h	; 3e6f  P......@..... :.
	defb 000h,000h,000h,001h,0a0h,000h,004h,000h,000h,000h,000h,000h,0c0h,000h,008h,000h	; 3e7f  ................
	defb 000h,044h,000h,001h,080h,000h,000h,000h,001h,0aeh,040h,000h,080h,000h,000h,000h	; 3e8f  .D........@.....
	defb 040h,0fch,010h,001h,000h,000h,000h,002h,030h,078h,000h,003h,082h,0a2h,020h,005h	; 3e9f  @.......0x.... .
	defb 058h,030h,00ch,005h,043h,0d4h,01ah,01fh,0fch,000h,038h,003h,0c5h,0fch,03fh,0afh	; 3eaf  X0..C.....8...?.
	defb 0feh,000h,0fch,00fh,0efh,0fch,01fh,0ffh,0ffh,001h,0fah,037h,0ffh,0f6h,016h,0ffh	; 3ebf  ...........7....
	defb 0ffh,081h,0feh,0dfh,0feh,0aah,008h,05bh,07fh,003h,0ffh,0ffh,0fbh,001h,000h,020h	; 3ecf  .......[....... 
	defb 0afh,007h,07fh,0ffh,0d0h,000h,000h,000h,016h,006h,097h,0ffh,000h,000h,000h,000h	; 3edf  ................
	defb 004h,008h,00bh,0ffh	; 3eef

; ----------------------------------------------------------------------
; DATOS color_3EF3: Un solo color para todo el dibujo
;   0x3ef3..0x3ef4  (1 bytes)
DATA_color_3EF3:
	defb 071h	; 3ef3

; ----------------------------------------------------------------------
; DATOS dibujo_3EF4: el decorado, 56: 40 por 8 puntos
;   0x3ef4..0x3f20  (44 bytes)
DATA_dibujo_3EF4:
	defb 04ah,088h,020h,0bfh,0ffh,0ffh,0efh,0ffh,0ffh,0ffh,0ffh,046h,0bfh,0ffh,0ffh,0dah	; 3ef4  J. ........F....
	defb 021h,00bh,0ffh,0ffh,020h,000h,004h,0b7h,0fah,080h,000h,002h,00fh,0f1h,000h,000h	; 3f04  !... ...........
	defb 000h,005h,0f8h,000h,000h,000h,002h,0e0h,000h,000h,000h,000h	; 3f14  ............

; ----------------------------------------------------------------------
; DATOS color_3F20: Un solo color para todo el dibujo
;   0x3f20..0x3f21  (1 bytes)
DATA_color_3F20:
	defb 071h	; 3f20

; ----------------------------------------------------------------------
; DATOS dibujo_3F21: el decorado, 57: 16 por 8 puntos
;   0x3f21..0x3f35  (20 bytes)
DATA_dibujo_3F21:
	defb 044h,088h,035h,0bfh,000h,003h,080h,001h,0c8h,000h,0a0h,001h,0f0h,013h,0fch,00dh	; 3f21  D.5.............
	defb 0fah,09fh,0ffh,0bfh	; 3f31

; ----------------------------------------------------------------------
; DATOS color_3F35: Un solo color para todo el dibujo
;   0x3f35..0x3f36  (1 bytes)
DATA_color_3F35:
	defb 071h	; 3f35

; ----------------------------------------------------------------------
; DATOS dibujo_3F36: el decorado, 58: 40 por 16 puntos
;   0x3f36..0x3f8a  (84 bytes)
DATA_dibujo_3F36:
	defb 04ah,090h,08ah,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3f36  J..?............
	defb 0feh,0dbh,0ffh,0ffh,0ffh,0ffh,031h,07fh,0ffh,0ffh,0ech,008h,0ffh,0eah,0ffh,0f0h	; 3f46  ......1.........
	defb 000h,02fh,0b1h,07fh,0e0h,000h,015h,040h,0ffh,0f2h,000h,002h,000h,03fh,0fch,000h	; 3f56  ./.....@.....?..
	defb 001h,000h,04dh,0dfh,000h,000h,000h,012h,03eh,080h,000h,000h,000h,01bh,000h,000h	; 3f66  ..M.....>.......
	defb 000h,000h,00ch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3f76  ................
	defb 000h,000h,000h,000h	; 3f86

; ----------------------------------------------------------------------
; DATOS colores_3F8A: Los colores de el decorado, 58, uno por caracter
;   0x3f8a..0x3f94  (10 bytes)
DATA_colores_3F8A:
	defb 071h,071h,071h,071h,071h,071h,071h,071h,071h,071h	; 3f8a  qqqqqqqqqq

; ----------------------------------------------------------------------
; DATOS dibujo_3F94: el decorado, 59: 56 por 16 puntos
;   0x3f94..0x4008  (116 bytes)
DATA_dibujo_3F94:
	defb 04eh,090h,008h,040h,0ffh,0feh,0b0h,000h,017h,0ffh,0ffh,0ffh,0bdh,018h,000h,00fh	; 3f94  N..@............
	defb 0ffh,0ffh,0feh,0ceh,00ah,000h,007h,0ffh,0ffh,0fdh,014h,014h,000h,00fh,0ffh,0efh	; 3fa4  ................
	defb 0feh,000h,000h,000h,017h,0ffh,045h,0fch,000h,000h,000h,00dh,0ffh,080h,0deh,000h	; 3fb4  ......E.........
	defb 000h,000h,003h,077h,0c0h,033h,000h,000h,000h,000h,0aeh,080h,004h,080h,000h,000h	; 3fc4  ...w.3..........
	defb 000h,004h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3fd4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3fe4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3ff4  ................
	defb 000h,000h,000h,000h	; 4004

; ----------------------------------------------------------------------
; DATOS colores_4008: Los colores de el decorado, 59, uno por caracter
;   0x4008..0x4016  (14 bytes)
DATA_colores_4008:
	defb 071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h	; 4008  qqqqqqqqqqqqqq

; ----------------------------------------------------------------------
; DATOS dibujo_4016: el decorado, 60: 16 por 16 puntos
;   0x4016..0x403a  (36 bytes)
DATA_dibujo_4016:
	defb 044h,090h,03ah,040h,0f0h,003h,0f8h,007h,0f8h,007h,0b0h,00fh,040h,01fh,080h,015h	; 4016  D.:@........@...
	defb 000h,022h,000h,004h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4026  ."..............
	defb 000h,000h,000h,000h	; 4036

; ----------------------------------------------------------------------
; DATOS colores_403A: Los colores de el decorado, 60, uno por caracter
;   0x403a..0x403e  (4 bytes)
DATA_colores_403A:
	defb 071h,071h,071h,071h	; 403a

; ----------------------------------------------------------------------
; DATOS dibujo_403E: el decorado, 61: 48 por 8 puntos
;   0x403e..0x4072  (52 bytes)
DATA_dibujo_403E:
	defb 04ch,088h,072h,0c0h,02bh,0ffh,0ffh,0e0h,003h,0edh,005h,0ffh,0ffh,0f0h,007h,0f2h	; 403e  L.r.+...........
	defb 000h,0ddh,0ffh,0f0h,00fh,048h,000h,02ah,0bfh,0e0h,00dh,080h,000h,010h,05bh,0c0h	; 404e  .....H.*......[.
	defb 012h,000h,000h,000h,025h,080h,000h,000h,000h,000h,003h,000h,000h,000h,000h,000h	; 405e  ....%...........
	defb 000h,000h,000h,000h	; 406e

; ----------------------------------------------------------------------
; DATOS color_4072: Un solo color para todo el dibujo
;   0x4072..0x4073  (1 bytes)
DATA_color_4072:
	defb 071h	; 4072

; ----------------------------------------------------------------------
; DATOS marcas_de_la_ventana: Marcas de la ventana
;   0x4073..0x4074  (1 bytes)
DATA_marcas_de_la_ventana:
	defb 000h	; 4073

; ----------------------------------------------------------------------
; DATOS columna_donde_se_quiere_al_heroe: Columna donde se quiere al heroe
;   0x4074..0x4075  (1 bytes)
DATA_columna_donde_se_quiere_al_heroe:
	defb 050h	; 4074

; ----------------------------------------------------------------------
; DATOS columna_donde_se_quiere_al_heroe_yendo: Columna donde se quiere al
;   heroe, yendo a la izquierda
;   0x4075..0x4076  (1 bytes)
DATA_columna_donde_se_quiere_al_heroe_yendo:
	defb 050h	; 4075

; ----------------------------------------------------------------------
; DATOS fila_donde_se_quiere_al_heroe: Fila donde se quiere al heroe
;   0x4076..0x4077  (1 bytes)
DATA_fila_donde_se_quiere_al_heroe:
	defb 010h	; 4076

; ----------------------------------------------------------------------
; DATOS fila_donde_se_quiere_al_heroe_yendo_ha: Fila donde se quiere al heroe,
;   yendo hacia arriba
;   0x4077..0x4078  (1 bytes)
DATA_fila_donde_se_quiere_al_heroe_yendo_ha:
	defb 050h	; 4077

; ----------------------------------------------------------------------
; DATOS x_de_la_ventana: X de la ventana
;   0x4078..0x407a  (2 bytes)
DATA_x_de_la_ventana:
	defb 000h,000h	; 4078

; ----------------------------------------------------------------------
; DATOS y_de_la_ventana: Y de la ventana
;   0x407a..0x407c  (2 bytes)
DATA_y_de_la_ventana:
	defb 000h,000h	; 407a

; ----------------------------------------------------------------------
; DATOS a_quien_sigue_la_ventana: A quien sigue la ventana
;   0x407c..0x4082  (6 bytes)
DATA_a_quien_sigue_la_ventana:
	defb 016h,090h,000h,000h,040h,000h	; 407c

; ----------------------------------------------------------------------
; DATOS tope_de_la_ventana_por_la_izquierda: Tope de la ventana por la
;   izquierda
;   0x4082..0x4084  (2 bytes)
DATA_tope_de_la_ventana_por_la_izquierda:
	defb 000h,000h	; 4082

; ----------------------------------------------------------------------
; DATOS tope_de_la_ventana_por_arriba: Tope de la ventana por arriba
;   0x4084..0x4086  (2 bytes)
DATA_tope_de_la_ventana_por_arriba:
	defb 000h,000h	; 4084

; ----------------------------------------------------------------------
; DATOS tope_de_la_ventana_por_la_derecha: Tope de la ventana por la derecha
;   0x4086..0x4088  (2 bytes)
DATA_tope_de_la_ventana_por_la_derecha:
	defb 0f0h,019h	; 4086

; ----------------------------------------------------------------------
; DATOS tope_de_la_ventana_por_abajo: Tope de la ventana por abajo
;   0x4088..0x408e  (6 bytes)
DATA_tope_de_la_ventana_por_abajo:
	defb 020h,001h,014h,000h,002h,000h	; 4088

; ----------------------------------------------------------------------
; DATOS las_cuatro_capas_del_decorado: Las cuatro capas del decorado
;   0x408e..0x4090  (2 bytes)
DATA_las_cuatro_capas_del_decorado:
	defb 0f6h,056h	; 408e

; ----------------------------------------------------------------------
; DATOS las_zonas_de_color: Las zonas de color
;   0x4090..0x4092  (2 bytes)
DATA_las_zonas_de_color:
	defb 000h,000h	; 4090

; ----------------------------------------------------------------------
; DATOS los_obstaculos_de_cada_pantalla: Los obstaculos de cada pantalla
;   0x4092..0x4094  (2 bytes)
DATA_los_obstaculos_de_cada_pantalla:
	defb 029h,080h	; 4092

; ----------------------------------------------------------------------
; DATOS lo_que_no_son_obstaculos_de_cada_panta: Lo que no son obstaculos, de
;   cada pantalla
;   0x4094..0x4098  (4 bytes)
DATA_lo_que_no_son_obstaculos_de_cada_panta:
	defb 0d3h,080h,000h,000h	; 4094

; ----------------------------------------------------------------------
; DATOS la_lista_de_fichas_que_se_esta_poniend: La lista de fichas que se esta
;   poniendo
;   0x4098..0x409a  (2 bytes)
DATA_la_lista_de_fichas_que_se_esta_poniend:
	defb 0e7h,053h	; 4098

; ----------------------------------------------------------------------
; DATOS la_lista_de_las_que_esperan: La lista de las que esperan
;   0x409a..0x409c  (2 bytes)
DATA_la_lista_de_las_que_esperan:
	defb 04bh,08dh	; 409a

; ----------------------------------------------------------------------
; DATOS columna_de_la_ventana_en_la_pantalla: Columna de la ventana en la
;   pantalla
;   0x409c..0x409e  (2 bytes)
DATA_columna_de_la_ventana_en_la_pantalla:
	defb 000h,000h	; 409c

; ----------------------------------------------------------------------
; DATOS linea_de_la_ventana_en_la_pantalla: Linea de la ventana en la pantalla
;   0x409e..0x40a0  (2 bytes)
DATA_linea_de_la_ventana_en_la_pantalla:
	defb 000h,000h	; 409e

; ----------------------------------------------------------------------
; DATOS ancho_de_la_ventana_en_puntos: Ancho de la ventana, en puntos
;   0x40a0..0x40a2  (2 bytes)
DATA_ancho_de_la_ventana_en_puntos:
	defb 000h,001h	; 40a0

; ----------------------------------------------------------------------
; DATOS alto_de_la_ventana_en_puntos: Alto de la ventana, en puntos
;   0x40a2..0x40a4  (2 bytes)
DATA_alto_de_la_ventana_en_puntos:
	defb 090h,000h	; 40a2

; ======================================================================
; CODIGO 0x40a4..0x47e0  (1852 bytes)
; ======================================================================


una_imagen:		; Mueve a todos, el decorado, y a la pantalla
	call mueve_a_todos		;40a4   ; recorre las fichas y llama a la rutina de cada una
	call mueve_el_agua		;40a7   ; los dibujos que cambian en cada imagen
	call mueve_la_ventana		;40aa   ; detras del heroe
	call mira_la_lista		;40ad   ; saca a los del nivel que entran en la ventana
	call pinta_el_letrero		;40b0   ; puntos y record, arriba
	jp donde_mira_la_ventana_1		;40b3   ; adelante, a 0x460F: los colores del cuadro
mueve_la_ventana:		; Detras del heroe
	ld iy,04073h		;40b6   ; marcas de la ventana
	ld ix,(0407ch)		;40ba   ; a quien sigue la ventana
	call sitio_de_la_figura		;40be   ; su X y su Y
	call ventana_a_lo_ancho		;40c1   ; con sus dos topes
	call ventana_a_lo_alto		;40c4   ; con sus dos topes
	call no_vuelve_atras		;40c7   ; tope del jefe
	call pinta_la_escena		;40ca   ; las cuatro capas, y las fichas en medio
	xor a			;40cd   ; A a cero, para un byte que se borra y no mira nadie
	ld (08cb2h),a		;40ce   ; guarda un byte que se borra y no mira nadie
	ret			;40d1   ; fin de mueve_la_ventana
no_vuelve_atras:		; Tope del jefe: el heroe no puede retroceder
	ld de,(091efh)		;40d2   ; tope por la izquierda: ya no se vuelve atras
	ld a,e			;40d6   ; DE es cero? (tope por la izquierda)
	or d			;40d7   ; cero si los dos bytes de DE lo son
	ret z			;40d8   ; sale de no_vuelve_atras si es cero
	ld hl,(08c99h)		;40d9   ; la X de lo que se pinta
	sbc hl,de		;40dc   ; la X de lo que se pinta - tope por la izquierda
	ret c			;40de   ; sale de no_vuelve_atras si hay acarreo: la X de lo que se pinta
	ld (ix+009h),e		;40df   ; guarda X
	ld (ix+00ah),d		;40e2   ; guarda X, byte alto
	ret			;40e5   ; fin de no_vuelve_atras
ventana_a_lo_ancho:		; Con sus dos topes
	ld a,(04073h)		;40e6   ; marcas de la ventana
	and 080h		;40e9   ; marcas de la ventana: solo los bits de 0x80
	jr nz,no_vuelve_atras		;40eb   ; no: tope del jefe
	ld de,(04078h)		;40ed   ; X de la ventana
	ld hl,(08c99h)		;40f1   ; la X de lo que se pinta
	sbc hl,de		;40f4   ; la X de lo que se pinta - X de la ventana
	jp m,ventana_a_lo_ancho_2		;40f6   ; la diferencia es negativa: quien se sigue va por el otro lado
	ld bc,(04074h)		;40f9   ; columna donde se quiere al heroe
	ld b,000h		;40fd
	push hl			;40ff   ; guarda HL, que saldra en BC
	sbc hl,bc		;4100   ; la X de lo que se pinta - BC
	pop bc			;4102   ; BC, con lo que habia en HL
	ret z			;4103   ; sale de ventana_a_lo_ancho si es cero
	jr c,ventana_a_lo_ancho_2		;4104   ; si: adelante, a 0x4130: quita el bit 4: marcas de la ventana
	ld l,c			;4106
	ld h,b			;4107
	res 5,(iy+000h)		;4108   ; quita el bit 5: marcas de la ventana
	ld bc,(04075h)		;410c   ; columna donde se quiere al heroe, yendo a la izquierda
	ld b,000h		;4110
	sbc hl,bc		;4112   ; HL - BC
	ret c			;4114   ; sale de ventana_a_lo_ancho si hay acarreo
	add hl,de			;4115   ; HL + X de la ventana
	ex de,hl			;4116   ; HL pasa a DE, y al reves
	ld hl,(04086h)		;4117   ; tope de la ventana por la derecha
	ld bc,(040a0h)		;411a   ; ancho de la ventana, en puntos
	sbc hl,bc		;411e   ; tope de la ventana por la derecha - ancho de la ventana, en puntos
	push hl			;4120   ; guarda HL: hace falta para otra cosa (pone el bit 5: marcas de la ventana)
	sbc hl,de		;4121   ; tope de la ventana por la derecha - X de la ventana
	pop hl			;4123   ; HL otra vez: pone el bit 5: marcas de la ventana
	jr nc,ventana_a_lo_ancho_1		;4124   ; no: adelante, a 0x412B: X de la ventana
	ex de,hl			;4126   ; HL pasa a DE, y al reves
	set 5,(iy+000h)		;4127   ; pone el bit 5: marcas de la ventana
ventana_a_lo_ancho_1:
	ld (04078h),de		;412b   ; guarda X de la ventana
	ret			;412f   ; fin de ventana_a_lo_ancho
ventana_a_lo_ancho_2:
	res 4,(iy+000h)		;4130   ; quita el bit 4: marcas de la ventana
	add hl,de			;4134   ; la X de lo que se pinta + X de la ventana
	ex de,hl			;4135   ; HL pasa a DE: quita el bit 4: marcas de la ventana
	ld hl,(04082h)		;4136   ; tope de la ventana por la izquierda
	or a			;4139   ; sin acarreo, para restar bien
	sbc hl,de		;413a   ; tope de la ventana por la izquierda - la X de lo que se pinta
	jp m,ventana_a_lo_ancho_3		;413c   ; la diferencia es negativa: quien se sigue va por el otro lado
	ld de,(04082h)		;413f   ; tope de la ventana por la izquierda
	set 4,(iy+000h)		;4143   ; pone el bit 4: marcas de la ventana
ventana_a_lo_ancho_3:
	ld (04078h),de		;4147   ; guarda X de la ventana
	ret			;414b   ; fin de ventana_a_lo_ancho
ventana_a_lo_alto:		; Con sus dos topes
	ld a,(04073h)		;414c   ; marcas de la ventana
	and 040h		;414f   ; marcas de la ventana: solo los bits de 0x40
	ret nz			;4151   ; sale de ventana_a_lo_alto si no es cero: marcas de la ventana
	ld de,(0407ah)		;4152   ; Y de la ventana
	ld hl,(08c9bh)		;4156   ; la Y de lo que se pinta
	sbc hl,de		;4159   ; la Y de lo que se pinta - Y de la ventana
	jp m,ventana_a_lo_alto_2		;415b   ; la diferencia es negativa: quien se sigue va por el otro lado
	ld bc,(04076h)		;415e   ; fila donde se quiere al heroe
	ld b,000h		;4162
	push hl			;4164   ; guarda HL, que saldra en BC
	sbc hl,bc		;4165   ; la Y de lo que se pinta - BC
	pop bc			;4167   ; BC, con lo que habia en HL
	ret z			;4168   ; sale de ventana_a_lo_alto si es cero
	jr c,ventana_a_lo_alto_2		;4169   ; si: adelante, a 0x4195: quita el bit 3: marcas de la ventana
	ld l,c			;416b
	ld h,b			;416c
	res 2,(iy+000h)		;416d   ; quita el bit 2: marcas de la ventana
	ld bc,(04077h)		;4171   ; fila donde se quiere al heroe, yendo hacia arriba
	ld b,000h		;4175
	sbc hl,bc		;4177   ; HL - BC
	ret c			;4179   ; sale de ventana_a_lo_alto si hay acarreo
	add hl,de			;417a   ; HL + Y de la ventana
	ex de,hl			;417b   ; HL pasa a DE, y al reves
	ld hl,(04088h)		;417c   ; tope de la ventana por abajo
	ld bc,(040a2h)		;417f   ; alto de la ventana, en puntos
	sbc hl,bc		;4183   ; tope de la ventana por abajo - alto de la ventana, en puntos
	push hl			;4185   ; guarda HL: hace falta para otra cosa (pone el bit 2: marcas de la ventana)
	sbc hl,de		;4186   ; tope de la ventana por abajo - Y de la ventana
	pop hl			;4188   ; HL otra vez: pone el bit 2: marcas de la ventana
	jr nc,ventana_a_lo_alto_1		;4189   ; no: adelante, a 0x4190: Y de la ventana
	ex de,hl			;418b   ; HL pasa a DE, y al reves
	set 2,(iy+000h)		;418c   ; pone el bit 2: marcas de la ventana
ventana_a_lo_alto_1:
	ld (0407ah),de		;4190   ; guarda Y de la ventana
	ret			;4194   ; fin de ventana_a_lo_alto
ventana_a_lo_alto_2:
	res 3,(iy+000h)		;4195   ; quita el bit 3: marcas de la ventana
	add hl,de			;4199   ; la Y de lo que se pinta + Y de la ventana
	ex de,hl			;419a   ; HL pasa a DE: quita el bit 3: marcas de la ventana
	ld hl,(04084h)		;419b   ; tope de la ventana por arriba
	or a			;419e   ; marcas de la ventana: es cero?
	push hl			;419f   ; guarda HL: hace falta para otra cosa (la diferencia es negativa)
	sbc hl,de		;41a0   ; tope de la ventana por arriba - la Y de lo que se pinta
	pop hl			;41a2   ; HL otra vez: la diferencia es negativa
	jp m,ventana_a_lo_alto_3		;41a3   ; la diferencia es negativa: quien se sigue va por el otro lado
	ld de,(04084h)		;41a6   ; tope de la ventana por arriba
	set 3,(iy+000h)		;41aa   ; pone el bit 3: marcas de la ventana
ventana_a_lo_alto_3:
	ld (0407ah),de		;41ae   ; guarda Y de la ventana
	ret			;41b2   ; fin de ventana_a_lo_alto
pinta_la_escena:		; Las cuatro capas, y las fichas en medio
	call borra_el_cuadro		;41b3   ; cielo y suelo, segun sea portada o juego
	ld a,(091e6h)		;41b6   ; la portada (0) o el juego (1)
	or a			;41b9   ; la portada (0) o el juego (1): es cero?
	jp z,pinta_las_fichas		;41ba   ; si: de atras adelante
	xor a			;41bd   ; A a cero, para si va sin mascara
	ld (08cb3h),a		;41be   ; guarda si va sin mascara
	ld (08cb4h),a		;41c1   ; guarda si va del reves
	call donde_mira_la_ventana		;41c4   ; la X y la Y de su esquina
	ld hl,(08c85h)		;41c7   ; X de la esquina de la ventana, en puntos
	push hl			;41ca   ; guarda HL mientras llama a pinta_capa
	ld hl,00000h		;41cb
	ld (08c85h),hl		;41ce   ; guarda X de la esquina de la ventana, en puntos
	xor a			;41d1   ; A a cero, para la A del decorado, de la pantalla en que esta
	call pinta_capa		;41d2   ; la A del decorado, de la pantalla en que esta
	pop hl			;41d5   ; HL otra vez: X de la esquina de la ventana, en puntos
	ld (08c85h),hl		;41d6   ; guarda X de la esquina de la ventana, en puntos
	ld a,001h		;41d9
	call pinta_capa		;41db   ; la A del decorado, de la pantalla en que esta
	call pinta_las_fichas		;41de   ; de atras adelante
	ld a,003h		;41e1
	call pinta_capa		;41e3   ; la A del decorado, de la pantalla en que esta
	ld hl,(08c85h)		;41e6   ; X de la esquina de la ventana, en puntos
	add hl,hl			;41e9   ; x 2: X de la esquina de la ventana, en puntos
	ld (08c85h),hl		;41ea   ; guarda X de la esquina de la ventana, en puntos
	ld a,002h		;41ed
	jp pinta_capa		;41ef   ; la A del decorado, de la pantalla en que esta
pinta_las_fichas:		; De atras adelante
	call donde_mira_la_ventana		;41f2   ; la X y la Y de su esquina
pinta_por_orden:		; De los de mas atras a los de mas adelante
	call ordena_por_y		;41f5   ; hace la lista de los que hay, por la Y de los pies
	ld iy,091afh		;41f8   ; cuantos hay en la lista de pintar
	ld a,(iy+000h)		;41fc   ; que ficha, o cuantas
	or a			;41ff   ; que ficha, o cuantas: es cero?
	ret z			;4200   ; sale de pinta_por_orden si es cero: que ficha, o cuantas
	inc iy		;4201   ; IY al byte siguiente: que ficha, o cuantas
	ld b,a			;4203   ; que ficha, o cuantas, a B
pinta_uno_a_uno:		; Los de la lista
	push bc			;4204   ; guarda BC mientras llama a pinta_una_ficha
	push iy		;4205   ; guarda IY mientras llama a pinta_una_ficha
	ld e,(iy+000h)		;4207   ; que ficha, o cuantas
	ld d,(iy+001h)		;420a   ; que ficha, byte alto
	ld ix,00000h		;420d
	add ix,de		;4211   ; IX + DE
	call pinta_una_ficha		;4213   ; la de IX
	pop iy		;4216   ; IY otra vez, como en 0x4205
	ld bc,00003h		;4218   ; 3: para sumarlo
	add iy,bc		;421b   ; IY, 3 mas: a lo que sigue
	pop bc			;421d   ; BC otra vez, como en 0x4204
	djnz pinta_uno_a_uno		;421e   ; repite desde 0x4204, B vueltas: que ficha, o cuantas
	ret			;4220   ; fin de pinta_uno_a_uno
ordena_por_y:		; Hace la lista de los que hay, por la Y de los pies
	ld ix,09016h		;4221   ; la ficha del heroe
	xor a			;4225   ; A a cero, para cuantos hay en la lista de pintar
	ld (091afh),a		;4226   ; guarda cuantos hay en la lista de pintar
ordena_por_y_1:
	ld a,(ix+000h)		;4229   ; marcas de la ficha
	cp 0ffh		;422c   ; es 0xFF? (marcas de la ficha)
	ret z			;422e   ; sale de ordena_por_y si es igual (marcas de la ficha)
	bit 7,a		;422f   ; en uso?
	jr z,ordena_por_y_3		;4231   ; no: adelante, a 0x424E
	bit 2,a		;4233   ; hay que quitarla?
	jr z,ordena_por_y_2		;4235   ; no: adelante, a 0x423D: pone la marca: no se ve en la ventana
	ld (ix+000h),000h		;4237   ; marcas de la ficha, a cero
	jr ordena_por_y_3		;423b   ; adelante, a 0x424E
ordena_por_y_2:
	set 6,(ix+000h)		;423d   ; pone la marca: no se ve en la ventana
	ld e,(ix+005h)		;4241   ; tipo
	ld d,000h		;4244   ; D a cero: solo cuenta E
	ld hl,053b9h		;4246   ; lo que se suma a la Y de los pies de cada tipo
	add hl,de			;4249   ; lo que se suma a la Y de los pies de + DE
	ld e,(hl)			;424a   ; E, de lo que se suma a la Y de los pies de cada tipo
	call mete_en_orden		;424b   ; mete uno en su sitio de la lista
ordena_por_y_3:
	ld de,00018h		;424e   ; 24: para sumarlo
	add ix,de		;4251   ; IX, 24 mas: a lo que sigue
	jr ordena_por_y_1		;4253   ; atras, a 0x4229: marcas de la ficha
mete_en_orden:		; Mete uno en su sitio de la lista
	ld iy,091afh		;4255   ; cuantos hay en la lista de pintar
	ld a,(iy+000h)		;4259   ; que ficha, o cuantas
	inc iy		;425c   ; IY al byte siguiente: la Y de sus pies
	or a			;425e   ; que ficha, o cuantas: es cero?
	jr z,mete_en_orden_3		;425f   ; si: adelante, a 0x4293: la Y de sus pies
	ld b,a			;4261   ; que ficha, o cuantas, a B
mete_en_orden_1:
	push bc			;4262   ; guarda BC: hace falta para otra cosa (la Y de sus pies)
	ld a,(iy+002h)		;4263   ; la Y de sus pies
	sub e			;4266   ; la Y de sus pies - E
	jr c,mete_en_orden_2		;4267   ; si: adelante, a 0x4273: cuantos hay en la lista de pintar
	ld bc,00003h		;4269   ; 3: para sumarlo
	add iy,bc		;426c   ; IY, 3 mas: a lo que sigue
	pop bc			;426e   ; BC otra vez, como en 0x4262
	djnz mete_en_orden_1		;426f   ; repite desde 0x4262, B vueltas: la Y de sus pies
	jr mete_en_orden_3		;4271   ; adelante, a 0x4293: la Y de sus pies
mete_en_orden_2:
	pop bc			;4273   ; saca BC, que se guardo antes de llegar aqui
	push iy		;4274   ; IY pasa a BC
	pop bc			;4276   ; y ya esta en BC
	push de			;4277   ; guarda DE: hace falta para otra cosa (cuantos hay en la lista de pintar)
	ld hl,(091afh)		;4278   ; cuantos hay en la lista de pintar
	ld e,l			;427b   ; cuantos hay en la lista de pintar, byte bajo, a E
	ld h,000h		;427c   ; H a cero, para multiplicar solo L
	ld d,h			;427e   ; H a cero, para multiplicar solo L, a D
	add hl,hl			;427f   ; x 2: cuantos hay en la lista de pintar
	add hl,de			;4280   ; HL + DE
	ld de,091b0h		;4281   ; la lista de pintar, por la Y de los pies
	add hl,de			;4284   ; HL + la lista de pintar, por la Y de los pies
	push hl			;4285   ; guarda HL: hace falta para otra cosa
	sbc hl,bc		;4286   ; la lista de pintar, por la Y de los pies - BC
	ld c,l			;4288   ; la lista de pintar, a C
	ld b,h			;4289   ; la lista de pintar, a B
	pop hl			;428a   ; HL otra vez, como en 0x4285
	ld e,l			;428b
	ld d,h			;428c
	inc de			;428d   ; DE al byte siguiente, para la proxima
	inc de			;428e   ; DE al byte siguiente, para la proxima
	dec hl			;428f   ; HL, al byte de antes
	lddr		;4290
	pop de			;4292   ; DE otra vez: la Y de sus pies
mete_en_orden_3:
	ld (iy+002h),e		;4293   ; guarda la Y de sus pies
	push ix		;4296   ; IX pasa a DE
	pop de			;4298   ; y ya esta en DE
	ld (iy+000h),e		;4299   ; guarda que ficha, o cuantas
	ld (iy+001h),d		;429c   ; guarda que ficha, byte alto
	ld hl,091afh		;429f   ; cuantos hay en la lista de pintar
	inc (hl)			;42a2   ; cuantos hay en la lista de pintar + 1
	ret			;42a3   ; fin de mete_en_orden
pinta_una_ficha:		; La de IX
	xor a			;42a4   ; A a cero, y sin acarreo
	bit 4,(ix+000h)		;42a5   ; sin mascara?
	jr z,pinta_una_ficha_1		;42a9   ; no: adelante, a 0x42AD: si va sin mascara
	ld a,008h		;42ab   ; 8, para si va sin mascara
pinta_una_ficha_1:
	ld (08cb3h),a		;42ad   ; guarda si va sin mascara
	call sitio_de_la_figura		;42b0   ; su X y su Y
	ld l,(ix+005h)		;42b3   ; tipo
	ld c,(ix+004h)		;42b6   ; postura
	call busca_dibujo		;42b9   ; HL, el dibujo del tipo L y la postura C
	bit 7,b		;42bc   ; bit 7 de B?
	jp z,pinta_un_dibujo		;42be   ; no: si cae dentro de la ventana
	res 7,b		;42c1   ; quita el bit 7 de B
	ld a,b			;42c3
	and 03fh		;42c4   ; A: solo los bits de 0x3F
	jp z,pinta_por_piezas_1		;42c6   ; si: adelante, a 0x43E3: la cadena de la que cuelga
	jp pinta_por_piezas		;42c9   ; una figura hecha de varias
busca_dibujo:		; HL, el dibujo del tipo L y la postura C
	xor a			;42cc   ; A a cero, para si va del reves
	ld (08cb4h),a		;42cd   ; guarda si va del reves
	ld h,a			;42d0
	add hl,hl			;42d1   ; x 8: si va del reves
	add hl,hl			;42d2   ; x 8: si va del reves
	add hl,hl			;42d3   ; x 8: si va del reves
	ld de,05102h		;42d4   ; 20738: para sumarlo
	add hl,de			;42d7   ; HL + 20738: para sumarlo
	ld e,(hl)			;42d8   ; E, byte bajo de la direccion leida
	inc hl			;42d9   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;42da   ; D, byte alto de la direccion leida
	ld l,c			;42db
	ld h,a			;42dc
	add hl,hl			;42dd   ; x 2: D, byte alto de la direccion leida
	add hl,de			;42de   ; HL + DE
	ld a,(hl)			;42df   ; lee el byte que toca
	inc hl			;42e0   ; HL al byte siguiente, que es el que toca
	ld h,(hl)			;42e1
	ld l,a			;42e2
	bit 7,h		;42e3   ; bit 7 de H?
	jr z,medidas_del_dibujo		;42e5   ; no: ancho, alto y si lleva colores
	ld a,004h		;42e7   ; 4, para si va del reves
	ld (08cb4h),a		;42e9   ; guarda si va del reves
	res 7,h		;42ec   ; quita el bit 7 de H
medidas_del_dibujo:		; Ancho, alto y si lleva colores
	ld b,(hl)			;42ee
	inc hl			;42ef   ; HL al byte siguiente, que es el que toca
	ld c,(hl)			;42f0
	inc hl			;42f1   ; HL al byte siguiente, para la proxima
	bit 7,b		;42f2   ; bit 7 de B?
	ret nz			;42f4   ; sale de medidas_del_dibujo si no es cero
	xor a			;42f5   ; A a cero, para si lleva sus colores
	ld (08cbah),a		;42f6   ; guarda si lleva sus colores
	bit 7,c		;42f9   ; bit 7 de C?
	jr z,medidas_del_dibujo_1		;42fb   ; no: adelante, a 0x42FF: si es un dibujo de fondo
	ld a,010h		;42fd   ; 0x10, para si es un dibujo de fondo
medidas_del_dibujo_1:
	ld (08cb6h),a		;42ff   ; guarda si es un dibujo de fondo
	res 7,c		;4302   ; quita el bit 7 de C
	bit 6,b		;4304   ; bit 6 de B?
	jr z,medidas_del_dibujo_3		;4306   ; no: adelante, a 0x4326: el de su tipo, o segun donde este
	res 6,b		;4308   ; quita el bit 6 de B
	push de			;430a   ; guarda DE: hace falta para otra cosa
	ld e,(hl)			;430b   ; E, byte bajo de la direccion leida
	inc hl			;430c   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;430d   ; D, byte alto: el color, o donde estan
	inc hl			;430e   ; HL al byte siguiente, para la proxima
	bit 7,d		;430f   ; bit 7 de D?
	jr nz,medidas_del_dibujo_2		;4311   ; si: adelante, a 0x431E: el color, o donde estan
	ld (08cb8h),de		;4313   ; guarda el color, o donde estan
	ld a,0ffh		;4317   ; 0xFF, para si lleva sus colores
	ld (08cbah),a		;4319   ; guarda si lleva sus colores
	pop de			;431c   ; DE otra vez, como en 0x430A
	ret			;431d   ; fin de medidas_del_dibujo
medidas_del_dibujo_2:
	res 7,d		;431e   ; quita el bit 7 de D
	ld a,(de)			;4320   ; lee el byte que toca: el color, o donde estan
	ld (08cb8h),a		;4321   ; guarda el color, o donde estan
	pop de			;4324   ; saca DE, que se guardo antes de llegar aqui
	ret			;4325   ; fin de medidas_del_dibujo
medidas_del_dibujo_3:
	push hl			;4326   ; guarda HL mientras llama a color_de_la_ficha
	push de			;4327   ; guarda DE mientras llama a color_de_la_ficha
	call color_de_la_ficha		;4328   ; el de su tipo, o segun donde este
	ld (08cb8h),a		;432b   ; guarda el color, o donde estan
	pop de			;432e   ; DE otra vez, como en 0x4327
	pop hl			;432f   ; HL otra vez, como en 0x4326
	ret			;4330   ; fin de medidas_del_dibujo
color_de_la_ficha:		; El de su tipo, o segun donde este
	ld l,(ix+005h)		;4331   ; tipo
	ld h,000h		;4334
	ld de,05334h		;4336   ; el color de cada tipo de ficha
	add hl,de			;4339   ; HL + el color de cada tipo de ficha
	ld a,(hl)			;433a   ; lee el byte que toca
	bit 1,a		;433b   ; bit 1 del color de cada tipo de ficha?
	ret z			;433d   ; sale de color_de_la_ficha si es cero
	push iy		;433e   ; guarda IY: hace falta para otra cosa (X)
	push bc			;4340   ; guarda BC: hace falta para otra cosa (X)
	ld e,(ix+009h)		;4341   ; X
	ld d,(ix+00ah)		;4344   ; X, byte alto
	ld bc,00003h		;4347
	ld iy,(04090h)		;434a   ; las zonas de color
busca_el_color:		; Segun la X
	ld l,(iy+000h)		;434e   ; hasta que X
	ld a,(iy+001h)		;4351   ; hasta que X, byte alto
	or a			;4354   ; hasta que X, byte alto: es cero?
	jr z,busca_el_color_2		;4355   ; si: adelante, a 0x4363
	ld h,a			;4357   ; hasta que X, byte alto, a H
	sbc hl,de		;4358   ; HL - DE
	jr nc,busca_el_color_1		;435a   ; no: adelante, a 0x4360: el color
	add iy,bc		;435c   ; IY + BC
	jr busca_el_color		;435e   ; segun la X
busca_el_color_1:
	ld a,(iy+002h)		;4360   ; el color
busca_el_color_2:
	pop bc			;4363   ; BC otra vez, como en 0x4340
	pop iy		;4364   ; IY otra vez, como en 0x433E
	ret			;4366   ; fin de busca_el_color
pinta_un_dibujo:		; Si cae dentro de la ventana
	call recorta_el_dibujo		;4367   ; lo que cae dentro
	ret c			;436a   ; sale de pinta_un_dibujo si recorta_el_dibujo vuelve con C
	res 6,(ix+000h)		;436b   ; quita la marca: no se ve en la ventana
	bit 5,(ix+000h)		;436f   ; sin pintar?
	ret nz			;4373   ; si: sale de pinta_un_dibujo
	push hl			;4374   ; guarda HL, que saldra en BC
	push de			;4375   ; guarda DE mientras llama a desde_donde_el_color y desde_donde_se_ve
	call desde_donde_el_color		;4376   ; lo mismo, para los colores
	ld de,(08cb8h)		;4379   ; el color, o donde estan
	add hl,de			;437d   ; HL + el color, o donde estan
	ld (08ca9h),hl		;437e   ; guarda los colores que tocan
	call desde_donde_se_ve		;4381   ; HL, lo que se salta del dibujo por estar fuera
	pop de			;4384   ; DE otra vez: ancho del dibujo, en medias columnas
	pop bc			;4385   ; BC, con lo que habia en HL
	add hl,bc			;4386   ; HL + BC
	ld bc,(08cb1h)		;4387   ; ancho del dibujo, en medias columnas
	ld a,(08cb6h)		;438b   ; si es un dibujo de fondo
	bit 4,a		;438e   ; bit 4 de si es un dibujo de fondo?
	jr z,pinta_un_dibujo_1		;4390   ; no: adelante, a 0x4394: alto que se ve
	srl c		;4392   ; entre 2: si es un dibujo de fondo
pinta_un_dibujo_1:
	ld a,(08c97h)		;4394   ; alto que se ve
	ld b,a			;4397   ; alto que se ve, a B
	ld a,(08c95h)		;4398   ; ancho que se ve
	jp pinta_puntos_y_colores		;439b   ; los dos
recorta_el_dibujo:		; Lo que cae dentro
	ld a,b			;439e
	ld (08cb1h),a		;439f   ; guarda ancho del dibujo, en medias columnas
	ld b,000h		;43a2
	ld (08c8fh),bc		;43a4   ; guarda alto del dibujo
	ld c,a			;43a8
	sla c		;43a9   ; C: x 2
	rl b		;43ab   ; B: a la izquierda, con el acarreo
	sla c		;43ad   ; C: x 2
	rl b		;43af   ; B: a la izquierda, con el acarreo
	ld (08c8dh),bc		;43b1   ; guarda ancho del dibujo, en puntos
donde_se_pinta:		; DE, su sitio en el cuadro; acarreo si no se ve
	push hl			;43b5   ; guarda HL mientras llama a recorta_a_la_ventana y dir_en_la_ventana
	call recorta_a_la_ventana		;43b6   ; por los cuatro lados
	jr c,donde_se_pinta_1		;43b9   ; si: adelante, a 0x43C9
	ld a,(08c93h)		;43bb   ; linea donde se pinta
	ld b,a			;43be   ; linea donde se pinta, a B
	ld a,(08c91h)		;43bf   ; columna donde se pinta
	ld c,a			;43c2   ; columna donde se pinta, a C
	call dir_en_la_ventana		;43c3   ; DE, la direccion en el cuadro
	pop hl			;43c6   ; HL otra vez, como en 0x43B5
	or a			;43c7   ; sin acarreo; Z si A es cero
	ret			;43c8   ; fin de donde_se_pinta
donde_se_pinta_1:
	pop hl			;43c9   ; saca HL, que se guardo antes de llegar aqui
	scf			;43ca   ; acarreo: donde_se_pinta dice que no
	ret			;43cb   ; sale con acarreo de donde_se_pinta
pinta_por_piezas:		; Una figura hecha de varias
	dec hl			;43cc   ; HL, al byte de antes del dibujo
	push hl			;43cd   ; HL pasa a IY
	pop iy		;43ce   ; y ya esta en IY
	ld l,(iy+000h)		;43d0   ; cuantas piezas
	ld h,(iy+001h)		;43d3   ; la lista de piezas, byte alto
	ld b,a			;43d6
	call ultima_parte		;43d7   ; si va del reves, empieza por la ultima
	push hl			;43da   ; HL pasa a IY
	pop iy		;43db   ; y ya esta en IY
	ld a,(08cb4h)		;43dd   ; si va del reves
	jp pinta_partes_1		;43e0   ; una a una
pinta_por_piezas_1:
	ld e,(ix+016h)		;43e3   ; la cadena de la que cuelga
	ld d,(ix+017h)		;43e6   ; la cadena, byte alto
	ld a,e			;43e9   ; DE es cero? (la cadena, byte alto)
	or d			;43ea   ; cero si los dos bytes de DE lo son
	ret z			;43eb   ; sale de pinta_por_piezas si es cero
	push de			;43ec   ; DE pasa a IY
	pop iy		;43ed   ; y ya esta en IY
	exx			;43ef   ; cambia al otro juego de registros: X de donde cuelga
	ld e,(ix+014h)		;43f0   ; X de donde cuelga
	ld d,(ix+015h)		;43f3   ; X de donde cuelga, byte alto
	ld (08c9dh),de		;43f6   ; guarda la X de la figura entera
	ld l,(ix+009h)		;43fa   ; X
	ld h,(ix+00ah)		;43fd   ; X, byte alto
	or a			;4400   ; sin acarreo, para restar bien
	sbc hl,de		;4401   ; HL - DE
	ld (08c89h),hl		;4403   ; guarda columnas que se recortan del trozo
	ld e,(ix+012h)		;4406   ; Y de donde cuelga
	ld d,(ix+013h)		;4409   ; Y de donde cuelga, byte alto
	ld (08c9fh),de		;440c   ; guarda la Y de la figura entera
	ld l,(ix+007h)		;4410   ; Y
	ld h,(ix+008h)		;4413   ; Y, byte alto
	or a			;4416   ; sin acarreo, para restar bien
	sbc hl,de		;4417   ; HL - DE
	ld (08c8bh),hl		;4419   ; guarda lineas que se recortan del trozo
	exx			;441c   ; vuelve a los de antes: cuantas piezas
	dec hl			;441d   ; HL, al byte de antes
	ld c,b			;441e
	ld b,(iy+000h)		;441f   ; cuantas piezas
	inc iy		;4422   ; IY al byte siguiente
	ld de,(08cb4h)		;4424   ; si va del reves
	push hl			;4428   ; guarda HL mientras llama a pieza_de_la_cadena
	call pieza_de_la_cadena		;4429   ; cada pieza, en su parte del camino del ancla a la punta
	ld b,001h		;442c   ; 1 vueltas
	pop hl			;442e   ; HL otra vez, como en 0x4428
	inc hl			;442f   ; HL al byte siguiente, para la proxima
	inc hl			;4430   ; HL al byte siguiente, para la proxima
	bit 6,c		;4431   ; bit 6 de C?
	ret nz			;4433   ; sale de pinta_por_piezas si no es cero
pieza_de_la_cadena:		; Cada pieza, en su parte del camino del ancla a la punta
	push bc			;4434   ; guarda BC mientras llama a parte_del_camino y medidas_del_dibujo
	push iy		;4435   ; guarda IY mientras llama a parte_del_camino y medidas_del_dibujo
	push ix		;4437   ; guarda IX mientras llama a parte_del_camino y medidas_del_dibujo
	push hl			;4439   ; guarda HL mientras llama a parte_del_camino y medidas_del_dibujo
	push de			;443a   ; guarda DE mientras llama a parte_del_camino y medidas_del_dibujo
	ld a,(hl)			;443b   ; lee el byte que toca
	inc hl			;443c   ; HL al byte siguiente, que es el que toca
	ld h,(hl)			;443d
	ld l,a			;443e
	xor a			;443f   ; A a cero, y sin acarreo
	bit 7,h		;4440   ; bit 7 de H?
	jr z,pieza_de_la_cadena_1		;4442   ; no: adelante, a 0x4448: si va del reves
	ld a,004h		;4444   ; 4, para si va del reves
	res 7,h		;4446   ; quita el bit 7 de H
pieza_de_la_cadena_1:
	xor e			;4448   ; 4, para si va del reves, comparado, bit a bit, con E
	ld (08cb4h),a		;4449   ; guarda si va del reves
	ld (08cafh),hl		;444c   ; guarda la lista de piezas
	ld de,(08c89h)		;444f   ; columnas que se recortan del trozo
	ld a,(iy+000h)		;4453   ; en que parte del camino, a lo ancho
	call parte_del_camino		;4456   ; DE, A 64avos de DE
	ld hl,(08c9dh)		;4459   ; la X de la figura entera
	add hl,de			;445c   ; la X de la figura entera + DE
	ld (08c99h),hl		;445d   ; guarda la X de lo que se pinta
	ld de,(08c8bh)		;4460   ; lineas que se recortan del trozo
	ld a,(iy+001h)		;4464   ; en que parte del camino, a lo alto
	call parte_del_camino		;4467   ; DE, A 64avos de DE
	ld hl,(08c9fh)		;446a   ; la Y de la figura entera
	add hl,de			;446d   ; la Y de la figura entera + DE
	ld (08c9bh),hl		;446e   ; guarda la Y de lo que se pinta
	ld hl,(08cafh)		;4471   ; la lista de piezas
	call medidas_del_dibujo		;4474   ; ancho, alto y si lleva colores
	call pinta_un_dibujo		;4477   ; si cae dentro de la ventana
	pop de			;447a   ; DE otra vez, como en 0x443A
	pop hl			;447b   ; HL otra vez, como en 0x4439
	pop ix		;447c   ; IX otra vez, como en 0x4437
	pop iy		;447e   ; IY otra vez, como en 0x4435
	inc iy		;4480   ; IY al byte siguiente
	inc iy		;4482   ; IY al byte siguiente
	pop bc			;4484   ; BC otra vez, como en 0x4434
	bit 6,c		;4485   ; bit 6 de C?
	jr z,pieza_de_la_cadena_2		;4487   ; no: adelante, a 0x448B
	inc hl			;4489   ; HL al byte siguiente, para la proxima
	inc hl			;448a   ; HL al byte siguiente, para la proxima
pieza_de_la_cadena_2:
	djnz pieza_de_la_cadena		;448b   ; repite desde 0x4434, 1 vueltas
	ret			;448d   ; fin de pieza_de_la_cadena
parte_del_camino:		; DE, A 64avos de DE
	ld c,a			;448e
	and 07fh		;448f   ; A: solo los bits de 0x7F
	bit 7,d		;4491   ; bit 7 de D?
	jr nz,parte_del_camino_1		;4493   ; si: adelante, a 0x44AC: HL = A x DE
	call multiplica		;4495   ; HL = A x DE
	ld d,000h		;4498
	add hl,hl			;449a   ; x 2: HL = A x DE
	rl d		;449b   ; D: a la izquierda, con el acarreo
	add hl,hl			;449d   ; x 2: HL = A x DE
	rl d		;449e   ; D: a la izquierda, con el acarreo
	ld e,h			;44a0   ; el producto, byte alto, a E
	bit 7,c		;44a1   ; bit 7 de C?
	ret z			;44a3   ; sale de parte_del_camino si es cero
	ld hl,00000h		;44a4
	or a			;44a7   ; sin acarreo, para restar bien
	sbc hl,de		;44a8   ; HL - DE
	ex de,hl			;44aa   ; HL pasa a DE, y al reves
	ret			;44ab   ; fin de parte_del_camino
parte_del_camino_1:
	ld hl,00000h		;44ac
	or a			;44af   ; sin acarreo, para restar bien
	sbc hl,de		;44b0   ; HL - DE
	ex de,hl			;44b2   ; HL pasa a DE, y al reves
	call multiplica		;44b3   ; HL = A x DE
	ld d,000h		;44b6
	add hl,hl			;44b8   ; x 2: HL = A x DE
	rl d		;44b9   ; D: a la izquierda, con el acarreo
	add hl,hl			;44bb   ; x 2: HL = A x DE
	rl d		;44bc   ; D: a la izquierda, con el acarreo
	ld e,h			;44be   ; el producto, byte alto, a E
	bit 7,c		;44bf   ; bit 7 de C?
	ret nz			;44c1   ; sale de parte_del_camino si no es cero
	ld hl,00000h		;44c2
	sbc hl,de		;44c5   ; HL - DE
	ex de,hl			;44c7   ; HL pasa a DE, y al reves
	ret			;44c8   ; fin de parte_del_camino
pinta_partes_1:		; Una a una
	push bc			;44c9   ; guarda BC mientras llama a solo_la_x y medidas_del_dibujo
	push iy		;44ca   ; guarda IY mientras llama a solo_la_x y medidas_del_dibujo
	push ix		;44cc   ; guarda IX mientras llama a solo_la_x y medidas_del_dibujo
	push af			;44ce   ; guarda A y banderas mientras llama a solo_la_x y medidas_del_dibujo
	ld c,(iy+001h)		;44cf   ; X de la pieza
	ld e,a			;44d2   ; si va del reves, a E
	or a			;44d3   ; si va del reves: es cero?
	jr z,pinta_partes_1_1		;44d4   ; si: adelante, a 0x44D9: Y de la pieza
	ld c,(iy+002h)		;44d6   ; X de la pieza, del reves
pinta_partes_1_1:
	ld a,(iy+000h)		;44d9   ; Y de la pieza
	push bc			;44dc   ; guarda BC: hace falta para otra cosa
	ld c,a			;44dd   ; Y de la pieza, a C
	ld b,000h		;44de   ; B a cero: solo cuenta C
	and 080h		;44e0   ; Y de la pieza: solo los bits de 0x80
	jr z,pinta_partes_1_2		;44e2   ; si: adelante, a 0x44E5: Y
	dec b			;44e4   ; B a cero: solo cuenta C - 1
pinta_partes_1_2:
	ld l,(ix+007h)		;44e5   ; Y
	ld h,(ix+008h)		;44e8   ; Y, byte alto
	add hl,bc			;44eb   ; HL + BC
	ld (08c9bh),hl		;44ec   ; guarda la Y de lo que se pinta
	pop bc			;44ef   ; BC otra vez, como en 0x44DC
	ld b,000h		;44f0
	bit 7,c		;44f2   ; bit 7 de C?
	jr z,pinta_partes_1_3		;44f4   ; no: adelante, a 0x44F7: solo su X
	dec b			;44f6
pinta_partes_1_3:
	call solo_la_x		;44f7   ; solo su X
	add hl,bc			;44fa   ; HL + BC
	ld (08c99h),hl		;44fb   ; guarda la X de lo que se pinta
	ld l,(iy+003h)		;44fe   ; su dibujo
	ld h,(iy+004h)		;4501   ; su dibujo, byte alto
	xor a			;4504   ; A a cero, y sin acarreo
	bit 7,h		;4505   ; bit 7 de su dibujo, byte alto?
	jr z,pinta_partes_1_4		;4507   ; no: adelante, a 0x450D: si va del reves
	ld a,004h		;4509   ; 4, para si va del reves
	res 7,h		;450b   ; quita el bit 7 de su dibujo, byte alto
pinta_partes_1_4:
	xor e			;450d   ; 4, para si va del reves, comparado, bit a bit, con E
	ld (08cb4h),a		;450e   ; guarda si va del reves
	call medidas_del_dibujo		;4511   ; ancho, alto y si lleva colores
	call pinta_un_dibujo		;4514   ; si cae dentro de la ventana
	pop af			;4517   ; A y banderas otra vez: sin mascara
	pop ix		;4518   ; IX otra vez: sin mascara
	pop iy		;451a   ; IY otra vez: sin mascara
	ld de,00005h		;451c   ; 5: para sumarlo
	bit 4,(ix+000h)		;451f   ; sin mascara?
	jr z,pinta_partes_1_5		;4523   ; no: adelante, a 0x4528
	ld de,0fffbh		;4525   ; 5 menos, al sumarlo
pinta_partes_1_5:
	add iy,de		;4528   ; IY, 5 menos: a lo que sigue
	pop bc			;452a   ; BC otra vez, como en 0x44C9
	djnz pinta_partes_1		;452b   ; repite desde 0x44C9, B vueltas: X de la pieza
	ret			;452d   ; fin de pinta_partes_1
ultima_parte:		; Si va del reves, empieza por la ultima
	bit 4,(ix+000h)		;452e   ; sin mascara?
	ret z			;4532   ; no: sale de ultima_parte
	ld a,b			;4533
	dec a			;4534
	ld e,a			;4535
	add a,a			;4536   ; cada pieza son cinco bytes
	add a,a			;4537   ; cada pieza son cinco bytes
	add a,e			;4538
	ld e,a			;4539
	ld d,000h		;453a   ; D a cero: solo cuenta E
	add hl,de			;453c   ; HL + DE
	ret			;453d   ; fin de ultima_parte
sitio_de_la_figura:		; Su X y su Y
	ld l,(ix+007h)		;453e   ; Y
	ld h,(ix+008h)		;4541   ; Y, byte alto
	ld (08c9bh),hl		;4544   ; guarda la Y de lo que se pinta
solo_la_x:		; Solo su X
	ld l,(ix+009h)		;4547   ; X
	ld h,(ix+00ah)		;454a   ; X, byte alto
	ld (08c99h),hl		;454d   ; guarda la X de lo que se pinta
	ret			;4550   ; fin de solo_la_x
recorta_a_la_ventana:		; Por los cuatro lados
	ld a,(08c99h)		;4551   ; la X de lo que se pinta
	and 0fch		;4554   ; la X de lo que se pinta: solo los bits de 0xFC
	ld (08c99h),a		;4556   ; guarda la X de lo que se pinta
	ld hl,00000h		;4559
	ld (08ca1h),hl		;455c   ; guarda puntos que se quedan fuera por la izquierda
	ld (08ca3h),hl		;455f   ; guarda lineas que se quedan fuera por arriba
	call recorta_a_lo_ancho		;4562   ; acarreo si no se ve nada
	ret c			;4565   ; sale de recorta_a_la_ventana si recorta_a_lo_ancho vuelve con C
	jr recorta_a_lo_ancho_3		;4566   ; adelante, a 0x45B3: la Y de lo que se pinta
recorta_a_lo_ancho:		; Acarreo si no se ve nada
	ld hl,(08c99h)		;4568   ; la X de lo que se pinta
	ld de,(08c85h)		;456b   ; X de la esquina de la ventana, en puntos
	xor a			;456f   ; A a cero, y sin acarreo
	sbc hl,de		;4570   ; la X de lo que se pinta - X de la esquina de la ventana, en puntos
	jp p,recorta_a_lo_ancho_1		;4572   ; la diferencia es positiva: empieza dentro de la ventana
	ld de,(08c8dh)		;4575   ; ancho del dibujo, en puntos
	add hl,de			;4579   ; la X de lo que se pinta + ancho del dibujo, en puntos
	ccf			;457a   ; el acarreo, del reves: ahora avisa de lo contrario
	ret c			;457b   ; sale de recorta_a_lo_ancho si hay acarreo
	ld a,l			;457c   ; la X de lo que se pinta, byte bajo, a A
	or h			;457d   ; la X de lo que se pinta, byte bajo, junto con la X de lo que se pinta, byte alto
	scf			;457e   ; acarreo: recorta_a_lo_ancho dice que no
	ret z			;457f   ; sale de recorta_a_lo_ancho si es cero
	ld bc,00000h		;4580
	ld (08c91h),bc		;4583   ; guarda columna donde se pinta
	ld (08c95h),hl		;4587   ; guarda ancho que se ve
	ex de,hl			;458a   ; HL pasa a DE: la X de lo que se pinta
	or a			;458b   ; sin acarreo, para restar bien
	sbc hl,de		;458c   ; ancho del dibujo, en puntos - la X de lo que se pinta
	ld (08ca1h),hl		;458e   ; guarda puntos que se quedan fuera por la izquierda
	ret			;4591   ; fin de recorta_a_lo_ancho
recorta_a_lo_ancho_1:
	ex de,hl			;4592   ; HL pasa a DE, y al reves
	ld hl,(040a0h)		;4593   ; ancho de la ventana, en puntos
	or a			;4596   ; sin acarreo, para restar bien
	sbc hl,de		;4597   ; ancho de la ventana, en puntos - la X de lo que se pinta
	ret c			;4599   ; sale de recorta_a_lo_ancho si hay acarreo
	scf			;459a   ; acarreo: recorta_a_lo_ancho dice que no
	ret z			;459b   ; sale de recorta_a_lo_ancho si es cero
	ld (08c91h),de		;459c   ; guarda columna donde se pinta
	ld (08c95h),hl		;45a0   ; guarda ancho que se ve
	ld de,(08c8dh)		;45a3   ; ancho del dibujo, en puntos
	or a			;45a7   ; sin acarreo, para restar bien
	sbc hl,de		;45a8   ; ancho de la ventana, en puntos - ancho del dibujo, en puntos
	jr c,recorta_a_lo_ancho_2		;45aa   ; si: adelante, a 0x45B1
	ld (08c95h),de		;45ac   ; guarda ancho que se ve
	ret			;45b0   ; fin de recorta_a_lo_ancho
recorta_a_lo_ancho_2:
	or a			;45b1   ; sin acarreo; Z si A es cero
	ret			;45b2   ; fin de recorta_a_lo_ancho
recorta_a_lo_ancho_3:
	ld hl,(08c9bh)		;45b3   ; la Y de lo que se pinta
	ld de,(08c87h)		;45b6   ; Y de la esquina de la ventana, en puntos
	xor a			;45ba   ; A a cero, y sin acarreo
	sbc hl,de		;45bb   ; la Y de lo que se pinta - Y de la esquina de la ventana, en puntos
	jp p,recorta_a_lo_ancho_4		;45bd   ; la diferencia es positiva: empieza dentro de la ventana
	ld de,(08c8fh)		;45c0   ; alto del dibujo
	add hl,de			;45c4   ; la Y de lo que se pinta + alto del dibujo
	ccf			;45c5   ; el acarreo, del reves: ahora avisa de lo contrario
	ret c			;45c6   ; sale de recorta_a_lo_ancho si hay acarreo
	ld a,l			;45c7   ; la Y de lo que se pinta, byte bajo, a A
	or h			;45c8   ; la Y de lo que se pinta, byte bajo, junto con la Y de lo que se pinta, byte alto
	scf			;45c9   ; acarreo: recorta_a_lo_ancho dice que no
	ret z			;45ca   ; sale de recorta_a_lo_ancho si es cero
	ld bc,00000h		;45cb
	ld (08c93h),bc		;45ce   ; guarda linea donde se pinta
	ld (08c97h),hl		;45d2   ; guarda alto que se ve
	ex de,hl			;45d5   ; HL pasa a DE: la Y de lo que se pinta
	or a			;45d6   ; sin acarreo, para restar bien
	sbc hl,de		;45d7   ; alto del dibujo - la Y de lo que se pinta
	ld (08ca3h),hl		;45d9   ; guarda lineas que se quedan fuera por arriba
	ret			;45dc   ; fin de recorta_a_lo_ancho
recorta_a_lo_ancho_4:
	ex de,hl			;45dd   ; HL pasa a DE, y al reves
	ld hl,(040a2h)		;45de   ; alto de la ventana, en puntos
	or a			;45e1   ; sin acarreo, para restar bien
	sbc hl,de		;45e2   ; alto de la ventana, en puntos - la Y de lo que se pinta
	ret c			;45e4   ; sale de recorta_a_lo_ancho si hay acarreo
	scf			;45e5   ; acarreo: recorta_a_lo_ancho dice que no
	ret z			;45e6   ; sale de recorta_a_lo_ancho si es cero
	ld (08c93h),de		;45e7   ; guarda linea donde se pinta
	ld (08c97h),hl		;45eb   ; guarda alto que se ve
	ld de,(08c8fh)		;45ee   ; alto del dibujo
	xor a			;45f2   ; A a cero, y sin acarreo
	sbc hl,de		;45f3   ; alto de la ventana, en puntos - alto del dibujo
	jr c,recorta_a_lo_ancho_5		;45f5   ; si: adelante, a 0x45FC
	ld (08c97h),de		;45f7   ; guarda alto que se ve
	ret			;45fb   ; fin de recorta_a_lo_ancho
recorta_a_lo_ancho_5:
	or a			;45fc   ; sin acarreo; Z si A es cero
	ret			;45fd   ; fin de recorta_a_lo_ancho
donde_mira_la_ventana:		; La X y la Y de su esquina
	ld hl,(0407ah)		;45fe   ; Y de la ventana
	ld (08c87h),hl		;4601   ; guarda Y de la esquina de la ventana, en puntos
	ld hl,(04078h)		;4604   ; X de la ventana
	ld a,l			;4607   ; X de la ventana, byte bajo, a A
	and 0fch		;4608   ; X de la ventana, byte bajo: solo los bits de 0xFC
	ld l,a			;460a   ; X de la ventana, byte bajo, a L
	ld (08c85h),hl		;460b   ; guarda X de la esquina de la ventana, en puntos
	ret			;460e   ; fin de donde_mira_la_ventana
donde_mira_la_ventana_1:
	exx			;460f   ; cambia al otro juego de registros: los colores del cuadro
	ld de,02000h		;4610
	ld hl,08da6h		;4613   ; los colores del cuadro
	exx			;4616   ; vuelve a los de antes: el cuadro donde se monta la imagen
	ld hl,0a800h		;4617   ; el cuadro donde se monta la imagen
	ld de,00000h		;461a
	ld a,(04bcbh)		;461d   ; cada numero, con sus bits al reves
	ld b,a			;4620   ; cada numero, con sus bits al reves, a B
vuelca_una_fila:		; Ocho lineas y sus colores
	push bc			;4621   ; guarda BC: el bucle lo gasta
	push hl			;4622   ; guarda HL: el bucle lo gasta
	di			;4623   ; sin interrupciones mientras: al VDP
	ld a,e			;4624   ; la direccion de la VRAM, byte bajo
	out (099h),a		;4625   ; al VDP
	ld a,d			;4627   ; la direccion de la VRAM, byte alto
	and 03fh		;4628   ; solo 14 bits de direccion
	or 040h		;462a   ; bit 6: es para escribir
	out (099h),a		;462c   ; al VDP
	ex (sp),hl			;462e   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;462f   ; tiempo muerto: el VDP no va mas deprisa
	ld bc,00020h		;4630   ; 32: una fila del mapa mas abajo
	ld a,c			;4633   ; 32: una fila del mapa mas abajo, byte bajo, a A
vuelca_una_fila_1:
	ex af,af'			;4634   ; guarda A en el otro juego: a la VRAM
	push hl			;4635   ; guarda HL: hace falta para otra cosa (a la VRAM)
	ld a,(hl)			;4636   ; lee el cuadro donde se monta la imagen
	out (098h),a		;4637   ; a la VRAM
	add hl,bc			;4639   ; HL + 32: una fila del mapa mas abajo
	ld a,(hl)			;463a   ; lee el cuadro donde se monta la imagen
	out (098h),a		;463b   ; a la VRAM
	add hl,bc			;463d   ; 32: una fila del mapa mas abajo + 32: una fila del mapa mas abajo
	ld a,(hl)			;463e   ; lee el cuadro donde se monta la imagen
	out (098h),a		;463f   ; a la VRAM
	add hl,bc			;4641   ; 32: una fila del mapa mas abajo + 32: una fila del mapa mas abajo
	ld a,(hl)			;4642   ; lee el cuadro donde se monta la imagen
	out (098h),a		;4643   ; a la VRAM
	add hl,bc			;4645   ; 32: una fila del mapa mas abajo + 32: una fila del mapa mas abajo
	ld a,(hl)			;4646   ; lee el cuadro donde se monta la imagen
	out (098h),a		;4647   ; a la VRAM
	add hl,bc			;4649   ; 32: una fila del mapa mas abajo + 32: una fila del mapa mas abajo
	ld a,(hl)			;464a   ; lee el cuadro donde se monta la imagen
	out (098h),a		;464b   ; a la VRAM
	add hl,bc			;464d   ; 32: una fila del mapa mas abajo + 32: una fila del mapa mas abajo
	ld a,(hl)			;464e   ; lee el cuadro donde se monta la imagen
	out (098h),a		;464f   ; a la VRAM
	add hl,bc			;4651   ; 32: una fila del mapa mas abajo + 32: una fila del mapa mas abajo
	ld a,(hl)			;4652   ; lee el cuadro donde se monta la imagen
	out (098h),a		;4653   ; a la VRAM
	add hl,bc			;4655   ; 32: una fila del mapa mas abajo + 32: una fila del mapa mas abajo
	pop hl			;4656   ; HL otra vez, como en 0x4635
	inc hl			;4657   ; HL al byte siguiente, para la proxima
	ex af,af'			;4658   ; recupera el A guardado
	dec a			;4659   ; 32: una fila del mapa mas abajo, byte bajo - 1
	jr nz,vuelca_una_fila_1		;465a   ; no: atras, a 0x4634: a la VRAM
	exx			;465c   ; cambia al otro juego de registros: al VDP
	ld a,e			;465d   ; la direccion de la VRAM, byte bajo
	out (099h),a		;465e   ; al VDP
	ld a,d			;4660   ; la direccion de la VRAM, byte alto
	and 03fh		;4661   ; solo 14 bits de direccion
	or 040h		;4663   ; bit 6: es para escribir
	out (099h),a		;4665   ; al VDP
	ld c,020h		;4667
	push hl			;4669   ; guarda HL: el bucle lo gasta
vuelca_una_fila_2:
	ld b,008h		;466a   ; 8 vueltas
	ld a,(hl)			;466c   ; lee el byte que toca: a la VRAM
vuelca_una_fila_3:
	out (098h),a		;466d   ; a la VRAM
	djnz vuelca_una_fila_3		;466f   ; repite desde 0x466D, 8 vueltas: a la VRAM
	inc hl			;4671   ; HL al byte siguiente, para la proxima
	dec c			;4672
	jr nz,vuelca_una_fila_2		;4673   ; no: atras, a 0x466A: 8 vueltas
	pop hl			;4675   ; HL otra vez, como en 0x4669
	ld c,020h		;4676
	add hl,bc			;4678   ; HL + BC
	inc d			;4679
	exx			;467a   ; vuelve a los de antes
	ei			;467b   ; vuelven las interrupciones, y con ellas la musica
	pop hl			;467c   ; HL otra vez, como en 0x4622
	inc h			;467d
	inc d			;467e
	pop bc			;467f   ; BC otra vez, como en 0x4621
	djnz vuelca_una_fila		;4680   ; repite desde 0x4621, B vueltas: al VDP
	ret			;4682   ; fin de vuelca_una_fila
dir_en_la_ventana:		; DE, la direccion en el cuadro
	ld a,(0409ch)		;4683   ; columna de la ventana en la pantalla
	add a,c			;4686   ; columna de la ventana en la pantalla + C
	ld c,a			;4687
	ld a,(0409eh)		;4688   ; linea de la ventana en la pantalla
	add a,b			;468b   ; linea de la ventana en la pantalla + B
	ld b,a			;468c
dir_cuadro:		; DE, la direccion en el cuadro de B y C
	xor a			;468d   ; A a cero, para si cae en media columna
	ld e,a			;468e
	srl c		;468f   ; C: entre 2
	srl c		;4691   ; C: entre 2
	srl c		;4693   ; C: entre 2
	adc a,000h		;4695   ; A + 0, con el acarreo
	ld (08cb5h),a		;4697   ; guarda si cae en media columna
	ld a,b			;469a
	srl a		;469b   ; A: entre 2
	rr e		;469d   ; E: a la derecha, con el acarreo
	srl a		;469f   ; A: entre 2
	rr e		;46a1   ; E: a la derecha, con el acarreo
	srl a		;46a3   ; A: entre 2
	rr e		;46a5   ; E: a la derecha, con el acarreo
	add a,0a8h		;46a7   ; A + 0xA8
	ld d,a			;46a9
	ld a,c			;46aa
	add a,e			;46ab
	ld e,a			;46ac
	ret			;46ad   ; fin de dir_cuadro
suelto_suma_sin_cuadrar:		; B y C con el sitio de la ventana; nadie la llama
	ld a,(0409ch)		;46ae   ; columna de la ventana en la pantalla
	add a,c			;46b1   ; columna de la ventana en la pantalla + C
	ld c,a			;46b2
	ld a,(0409eh)		;46b3   ; linea de la ventana en la pantalla
	add a,b			;46b6   ; linea de la ventana en la pantalla + B
	ld b,a			;46b7
dir_vram:		; DE, la direccion de B y C en la pantalla
	xor a			;46b8   ; A a cero, para si cae en media columna
	srl c		;46b9   ; C: entre 2
	srl c		;46bb   ; C: entre 2
	srl c		;46bd   ; C: entre 2
	adc a,000h		;46bf   ; A + 0, con el acarreo
	ld (08cb5h),a		;46c1   ; guarda si cae en media columna
	ld a,b			;46c4
	and 007h		;46c5   ; A: solo los bits de 7
	sla c		;46c7   ; C: x 2
	sla c		;46c9   ; C: x 2
	sla c		;46cb   ; C: x 2
	add a,c			;46cd
	ld e,a			;46ce
	ld a,b			;46cf
	rra			;46d0   ; A: a la derecha: el bit 0 sale al acarreo
	rra			;46d1   ; A: a la derecha: el bit 0 sale al acarreo
	rra			;46d2   ; A: a la derecha: el bit 0 sale al acarreo
	and 01fh		;46d3   ; A: solo los bits de 0x1F
	ld d,a			;46d5
	ret			;46d6   ; fin de dir_vram
color_en_la_ventana:		; DE, la direccion de los colores
	call suma_la_ventana		;46d7   ; B y C, con su sitio
	jr dir_color		;46da   ; DE, la direccion de los colores de B y C
suelto_color_en_vram:		; Nadie la llama
	call suma_la_ventana		;46dc   ; B y C, con su sitio
	jr color_en_vram		;46df   ; lo mismo, 0x2000 mas alla
suma_la_ventana:		; B y C, con su sitio
	ld a,(0409ch)		;46e1   ; columna de la ventana en la pantalla
	add a,c			;46e4   ; columna de la ventana en la pantalla + C
	ld c,a			;46e5
	ld a,(0409eh)		;46e6   ; linea de la ventana en la pantalla
	add a,b			;46e9   ; linea de la ventana en la pantalla + B
	and 0f8h		;46ea   ; A: solo los bits de 0xF8
	ld b,a			;46ec
	ret			;46ed   ; fin de suma_la_ventana
color_en_vram:		; Lo mismo, 0x2000 mas alla
	call dir_vram		;46ee   ; DE, la direccion de B y C en la pantalla
	set 5,d		;46f1   ; pone el bit 5 de direccion de la VRAM, byte alto
	ret			;46f3   ; fin de color_en_vram
dir_color:		; DE, la direccion de los colores de B y C
	ld de,08da6h		;46f4   ; los colores del cuadro
	srl c		;46f7   ; entre 8: los colores del cuadro
	srl c		;46f9   ; entre 8: los colores del cuadro
	srl c		;46fb   ; entre 8: los colores del cuadro
	ld l,b			;46fd
	ld h,000h		;46fe   ; H a cero, para multiplicar solo L
	add hl,hl			;4700   ; x 4: los colores del cuadro
	add hl,hl			;4701   ; HL x 2, y ya esta
	add hl,de			;4702   ; HL + los colores del cuadro
	ld e,c			;4703
	ld b,000h		;4704   ; B a cero: solo cuenta C
	add hl,bc			;4706   ; los colores del cuadro + BC
	ex de,hl			;4707   ; HL pasa a DE, y al reves
	ret			;4708   ; fin de dir_color
desde_donde_se_ve:		; HL, lo que se salta del dibujo por estar fuera
	ld a,(08cb6h)		;4709   ; si es un dibujo de fondo
	bit 4,a		;470c   ; bit 4 de si es un dibujo de fondo?
	jr nz,salta_lo_recortado_2		;470e   ; si: HL, lo que hay que saltarse del dibujo
salta_lo_recortado:		; HL, lo que hay que saltarse del dibujo
	ld hl,00000h		;4710
	ld de,(08ca3h)		;4713   ; lineas que se quedan fuera por arriba
	or a			;4717   ; sin acarreo, para restar bien
	sbc hl,de		;4718   ; HL - lineas que se quedan fuera por arriba
	jr z,salta_lo_recortado_1		;471a   ; si: adelante, a 0x4722: ancho que se ve
	ld a,(08cb1h)		;471c   ; ancho del dibujo, en medias columnas
	call multiplica		;471f   ; HL = A x DE
salta_lo_recortado_1:
	ld a,(08c95h)		;4722   ; ancho que se ve
	srl a		;4725   ; entre 4: ancho que se ve
	srl a		;4727   ; entre 4: ancho que se ve
	ld (08c95h),a		;4729   ; guarda ancho que se ve
	ld de,(08ca1h)		;472c   ; puntos que se quedan fuera por la izquierda
	ld d,000h		;4730   ; D a cero: solo cuenta E
	srl e		;4732   ; E: entre 2
	srl e		;4734   ; E: entre 2
	ld a,(08cb4h)		;4736   ; si va del reves
	and 004h		;4739   ; si va del reves: solo los bits de 4
	jr nz,salta_lo_recortado_3		;473b   ; no: adelante, a 0x473F: ancho del dibujo, en medias columnas
	add hl,de			;473d   ; el producto + DE
	ret			;473e   ; fin de salta_lo_recortado
salta_lo_recortado_3:
	ld bc,(08cb1h)		;473f   ; ancho del dibujo, en medias columnas
	ld b,d			;4743   ; D a cero: solo cuenta E, a B
	dec c			;4744
	add hl,bc			;4745   ; el producto + BC
	sbc hl,de		;4746   ; el producto - DE
	ret			;4748   ; fin de salta_lo_recortado
salta_lo_recortado_2:		; HL, lo que hay que saltarse del dibujo
	ld hl,00000h		;4749
	ld de,(08ca3h)		;474c   ; lineas que se quedan fuera por arriba
	or a			;4750   ; sin acarreo, para restar bien
	sbc hl,de		;4751   ; HL - lineas que se quedan fuera por arriba
	jr z,salta_lo_recortado_2_1		;4753   ; si: adelante, a 0x475D: ancho que se ve
	ld a,(08cb1h)		;4755   ; ancho del dibujo, en medias columnas
	srl a		;4758   ; entre 2: ancho del dibujo, en medias columnas
	call multiplica		;475a   ; HL = A x DE
salta_lo_recortado_2_1:
	ld a,(08c95h)		;475d   ; ancho que se ve
	srl a		;4760   ; entre 4: ancho que se ve
	srl a		;4762   ; entre 4: ancho que se ve
	ld (08c95h),a		;4764   ; guarda ancho que se ve
	xor a			;4767   ; A a cero, y sin acarreo
	ld de,(08ca1h)		;4768   ; puntos que se quedan fuera por la izquierda
	ld d,000h		;476c
	srl e		;476e   ; E: entre 2
	srl e		;4770   ; E: entre 2
	srl e		;4772   ; E: entre 2
	adc a,000h		;4774   ; A + 0, con el acarreo
	ld (08cb7h),a		;4776   ; guarda si empieza en media columna
	ld a,(08cb4h)		;4779   ; si va del reves
	and 004h		;477c   ; si va del reves: solo los bits de 4
	jr nz,salta_lo_recortado_2_2		;477e   ; no: adelante, a 0x4782: ancho del dibujo, en medias columnas
	add hl,de			;4780   ; el producto + DE
	ret			;4781   ; fin de salta_lo_recortado_2
salta_lo_recortado_2_2:
	ld bc,(08cb1h)		;4782   ; ancho del dibujo, en medias columnas
	srl c		;4786   ; entre 2: ancho del dibujo, en medias columnas
	ld b,d			;4788
	dec c			;4789
	add hl,bc			;478a   ; el producto + BC
	sbc hl,de		;478b   ; el producto - DE
	ret			;478d   ; fin de salta_lo_recortado_2
desde_donde_el_color:		; Lo mismo, para los colores
	ld a,(08c93h)		;478e   ; linea donde se pinta
	ld b,a			;4791   ; linea donde se pinta, a B
	ld a,(08c91h)		;4792   ; columna donde se pinta
	ld c,a			;4795   ; columna donde se pinta, a C
	call color_en_la_ventana		;4796   ; DE, la direccion de los colores
	ld (08cabh),de		;4799   ; guarda donde van los colores en el cuadro
	ld a,(08cbah)		;479d   ; si lleva sus colores
	or a			;47a0   ; si lleva sus colores: es cero?
	ret z			;47a1   ; sale de desde_donde_el_color si es cero: si lleva sus colores
	ld hl,00000h		;47a2
	ld de,(08ca3h)		;47a5   ; lineas que se quedan fuera por arriba
	srl e		;47a9   ; lineas que se quedan fuera por arriba, byte bajo: entre 2
	srl e		;47ab   ; lineas que se quedan fuera por arriba, byte bajo: entre 2
	srl e		;47ad   ; lineas que se quedan fuera por arriba, byte bajo: entre 2
	or a			;47af   ; sin acarreo, para restar bien
	sbc hl,de		;47b0   ; HL - lineas que se quedan fuera por arriba
	jr z,desde_donde_el_color_1		;47b2   ; si: adelante, a 0x47BC: lo que se salta de los colores
	ld a,(08cb1h)		;47b4   ; ancho del dibujo, en medias columnas
	srl a		;47b7   ; entre 2: ancho del dibujo, en medias columnas
	call multiplica		;47b9   ; HL = A x DE
desde_donde_el_color_1:
	ld (08ca5h),hl		;47bc   ; guarda lo que se salta de los colores
	ld de,(08ca1h)		;47bf   ; puntos que se quedan fuera por la izquierda
	ld d,000h		;47c3   ; D a cero: solo cuenta E
	srl e		;47c5   ; E: entre 2
	srl e		;47c7   ; E: entre 2
	srl e		;47c9   ; E: entre 2
	ld a,(08cb4h)		;47cb   ; si va del reves
	and 004h		;47ce   ; si va del reves: solo los bits de 4
	jr nz,desde_donde_el_color_2		;47d0   ; no: adelante, a 0x47D4: ancho del dibujo, en medias columnas
	add hl,de			;47d2   ; el producto + DE
	ret			;47d3   ; fin de desde_donde_el_color
desde_donde_el_color_2:
	ld bc,(08cb1h)		;47d4   ; ancho del dibujo, en medias columnas
	srl c		;47d8   ; entre 2: ancho del dibujo, en medias columnas
	ld b,d			;47da   ; D a cero: solo cuenta E, a B
	dec c			;47db
	add hl,bc			;47dc   ; el producto + BC
	sbc hl,de		;47dd   ; el producto - DE
	ret			;47df   ; fin de desde_donde_el_color

; ----------------------------------------------------------------------
; DATOS pintores: Las 32 rutinas de pintar: con mascara o sin ella, del reves,
;   y en media columna
;   0x47e0..0x4820  (64 bytes)
DATA_pintores:
	defb 092h,048h,092h,048h,0a5h,048h,0a5h,048h,0b9h,048h,0b9h,048h,0d7h,048h,0d7h,048h	; 47e0  .H.H.H.H.H.H.H.H
	defb 0f6h,048h,0f6h,048h,0f6h,048h,0f6h,048h,0f6h,048h,0f6h,048h,0f6h,048h,0f6h,048h	; 47f0  .H.H.H.H.H.H.H.H
	defb 010h,049h,0f6h,048h,003h,049h,018h,049h,048h,049h,022h,049h,034h,049h,057h,049h	; 4800  .I.H.I.IHI"I4IWI
	defb 010h,049h,0f6h,048h,003h,049h,018h,049h,048h,049h,022h,049h,034h,049h,057h,049h	; 4810  .I.H.I.IHI"I4IWI

; ======================================================================
; CODIGO 0x4820..0x4bcb  (939 bytes)
; ======================================================================


pinta_puntos_y_colores:		; Los dos
	push af			;4820   ; guarda A y banderas mientras llama a pinta_figura
	push bc			;4821   ; guarda BC mientras llama a pinta_figura
	call pinta_figura		;4822   ; elige una de las rutinas de pintar
	pop bc			;4825   ; BC otra vez: si lleva sus colores
	ld a,(08cbah)		;4826   ; si lleva sus colores
	or a			;4829   ; si lleva sus colores: es cero?
	jr nz,pinta_puntos_y_colores_1		;482a   ; no: adelante, a 0x4833: donde van los colores en el cuadro
	pop af			;482c   ; A y banderas otra vez: donde van los colores en el cuadro
	ld hl,(08cabh)		;482d   ; donde van los colores en el cuadro
	jp color_igual_3		;4830   ; adelante, a 0x4B24: el color, o donde estan
pinta_puntos_y_colores_1:
	pop af			;4833   ; saca A y banderas, que se guardo antes de llegar aqui
	ld de,(08cabh)		;4834   ; donde van los colores en el cuadro
	ld hl,(08ca9h)		;4838   ; los colores que tocan
	srl b		;483b   ; B: entre 2
	srl b		;483d   ; B: entre 2
	srl b		;483f   ; B: entre 2
	jp copia_trozo_4		;4841   ; adelante, a 0x4AE8
pinta_figura:		; Elige una de las rutinas de pintar
	ld (0487ch),a		;4844   ; guarda el ancho, dentro de la instruccion
	exx			;4847   ; cambia al otro juego de registros: si va del reves
	ld a,(08cb4h)		;4848   ; si va del reves
	ld de,(08cb5h)		;484b   ; si cae en media columna
	sla e		;484f   ; x 2: si cae en media columna
	add a,e			;4851   ; si va del reves + si cae en media columna, byte bajo
	ld e,a			;4852   ; si va del reves + si cae en media columna, a E
	ld a,(08cb7h)		;4853   ; si empieza en media columna
	or e			;4856   ; si empieza en media columna, junto con si va del reves + si cae en media
	ld e,a			;4857   ; si empieza en media columna, a E
	ld a,(08cb3h)		;4858   ; si va sin mascara
	add a,e			;485b   ; si va sin mascara + si empieza en media columna
	ld de,(08cb6h)		;485c   ; si es un dibujo de fondo
	add a,e			;4860   ; si va sin mascara + si empieza en media + si es un dibujo de fondo, byte bajo
	ld e,a			;4861   ; si va sin mascara + si + si es un dibujo de fondo, a E
	ld d,000h		;4862   ; D a cero: solo cuenta E
	sla e		;4864   ; x 2: si es un dibujo de fondo
	ld hl,047e0h		;4866   ; las 32 rutinas de pintar
	add hl,de			;4869   ; las 32 rutinas de pintar + DE
	ld a,(hl)			;486a   ; lee las 32 rutinas de pintar
	ld (0487fh),a		;486b   ; guarda la rutina de pintar, dentro de la instruccion
	inc hl			;486e   ; HL al byte siguiente de las 32 rutinas de pintar
	ld a,(hl)			;486f   ; lee las 32 rutinas de pintar
	ld (04880h),a		;4870   ; guarda la rutina de pintar, byte alto
	exx			;4873   ; vuelve a los de antes: cada byte de mascara y tinta
	ld ix,04c4ch		;4874   ; cada byte de mascara y tinta, pasado a lo que se pinta
pinta_linea:		; Una linea de la figura
	push bc			;4878   ; guarda BC mientras llama a la BIOS
	push hl			;4879   ; guarda HL mientras llama a la BIOS
	push de			;487a   ; guarda DE, que saldra en HL
	ld b,000h		;487b   ; el numero se escribe aqui desde 0x4844
	ex de,hl			;487d   ; HL pasa a DE, y al reves
	call 00000h		;487e   ; BIOS CHKRAM - Tests RAM and sets RAM slot for the system  [alias: STARTUP, RESET, BOOT]
	pop hl			;4881   ; HL, con lo que habia en DE
	ld de,00020h		;4882   ; 32: una fila del mapa mas abajo
	add hl,de			;4885   ; HL + 32: una fila del mapa mas abajo
	ex de,hl			;4886   ; HL pasa a DE, y al reves
	pop hl			;4887   ; HL otra vez, como en 0x4879
	pop bc			;4888   ; BC otra vez, como en 0x4878
	ld a,c			;4889
	add a,l			;488a
	ld l,a			;488b
	jr nc,pinta_linea_1		;488c   ; no: adelante, a 0x488F
	inc h			;488e
pinta_linea_1:
	djnz pinta_linea		;488f   ; repite desde 0x4878, B vueltas
	ret			;4891   ; fin de pinta_linea
pinta_a:		; Media celda con mascara, del derecho
	ld a,(de)			;4892   ; lee el byte que toca
	and 00fh		;4893   ; A: solo los bits de 0x0F
	cpl			;4895
	rlca			;4896   ; A: gira a la izquierda
	rlca			;4897   ; A: gira a la izquierda
	rlca			;4898   ; A: gira a la izquierda
	rlca			;4899   ; A: gira a la izquierda
	and (hl)			;489a
	ld c,a			;489b
	ld a,(de)			;489c   ; lee el byte que toca
	and 0f0h		;489d   ; A: solo los bits de 0xF0
	or c			;489f
	ld (hl),a			;48a0   ; lo guarda donde apunta HL
	inc de			;48a1   ; DE al byte siguiente, para la proxima
	djnz pinta_a2		;48a2   ; repite desde 0x47A5, B vueltas: lineas que se quedan fuera por arriba
	ret			;48a4   ; fin de pinta_a
pinta_a2:		; La otra media
	ld a,(de)			;48a5   ; lee el byte que toca
	and 00fh		;48a6   ; A: solo los bits de 0x0F
	cpl			;48a8
	and (hl)			;48a9
	ld c,a			;48aa
pinta_c2:		; La otra media
	ld a,(de)			;48ab   ; lee el byte que toca
	rlca			;48ac   ; A: gira a la izquierda
	rlca			;48ad   ; A: gira a la izquierda
	rlca			;48ae   ; A: gira a la izquierda
	rlca			;48af   ; A: gira a la izquierda
	and 00fh		;48b0   ; A: solo los bits de 0x0F
	or c			;48b2
	ld (hl),a			;48b3   ; lo guarda donde apunta HL
	inc de			;48b4   ; DE al byte siguiente, para la proxima
	inc hl			;48b5   ; HL al byte siguiente, para la proxima
	djnz pinta_a		;48b6   ; repite desde 0x4892, B vueltas
	ret			;48b8   ; fin de pinta_c2
pinta_b:		; Media celda con mascara, del reves
	ld a,(de)			;48b9   ; lee el byte que toca
	ld (048c2h),a		;48ba   ; lo escribe dentro de la instruccion de 0x48C0
	ld (048ceh),a		;48bd   ; lo escribe dentro de la instruccion de 0x48CC
	ld a,(ix+000h)		;48c0   ; un byte del dibujo
	and 00fh		;48c3   ; un byte del dibujo: solo los bits de 0x0F
	cpl			;48c5
	rlca			;48c6   ; un byte del dibujo: gira a la izquierda
	rlca			;48c7   ; un byte del dibujo: gira a la izquierda
	rlca			;48c8   ; un byte del dibujo: gira a la izquierda
	rlca			;48c9   ; un byte del dibujo: gira a la izquierda
	and (hl)			;48ca   ; un byte del dibujo, solo lo comun con .
	ld c,a			;48cb   ; un byte del dibujo, a C
	ld a,(ix+000h)		;48cc   ; un byte del dibujo
	and 0f0h		;48cf   ; un byte del dibujo: solo los bits de 0xF0
	or c			;48d1   ; un byte del dibujo, junto con un byte del dibujo
	ld (hl),a			;48d2   ; lo guarda donde apunta HL: un byte del dibujo
	dec de			;48d3   ; DE, al byte de antes
	djnz pinta_b2		;48d4   ; la otra media celda
	ret			;48d6   ; fin de pinta_b
pinta_b2:		; La otra media
	ld a,(de)			;48d7   ; lee el byte que toca
	ld (048e0h),a		;48d8   ; lo escribe dentro de la instruccion de 0x48DE
	ld (048e8h),a		;48db   ; lo escribe dentro de la instruccion de 0x48E6
	ld a,(ix+000h)		;48de   ; un byte del dibujo
	and 00fh		;48e1   ; un byte del dibujo: solo los bits de 0x0F
	cpl			;48e3
	and (hl)			;48e4   ; un byte del dibujo, solo lo comun con .
	ld c,a			;48e5   ; un byte del dibujo, a C
	ld a,(ix+000h)		;48e6   ; un byte del dibujo
	rlca			;48e9   ; los bits altos, abajo: un byte del dibujo
	rlca			;48ea   ; los bits altos, abajo: un byte del dibujo
	rlca			;48eb   ; los bits altos, abajo: un byte del dibujo
	rlca			;48ec   ; los bits altos, abajo: un byte del dibujo
	and 00fh		;48ed   ; un byte del dibujo: solo los bits de 0x0F
	or c			;48ef   ; un byte del dibujo, junto con un byte del dibujo
	ld (hl),a			;48f0   ; lo guarda donde apunta HL
	dec de			;48f1   ; DE, al byte de antes
	inc hl			;48f2   ; HL al byte siguiente, para la proxima
	djnz pinta_b		;48f3   ; repite desde 0x48B9, B vueltas: un byte del dibujo
	ret			;48f5   ; fin de pinta_b2
pinta_g:		; Encima, corrida y del reves
	ld a,(de)			;48f6   ; lee el byte que toca
	rlca			;48f7   ; A: gira a la izquierda
	rlca			;48f8   ; A: gira a la izquierda
	rlca			;48f9   ; A: gira a la izquierda
	rlca			;48fa   ; A: gira a la izquierda
	and 0f0h		;48fb   ; A: solo los bits de 0xF0
	or (hl)			;48fd
	ld (hl),a			;48fe   ; lo guarda donde apunta HL
	inc de			;48ff   ; DE al byte siguiente, para la proxima
	djnz pinta_e2		;4900   ; la otra media celda
	ret			;4902   ; fin de pinta_g
pinta_e2:		; La otra media
	ld a,(de)			;4903   ; lee el byte que toca
	rlca			;4904   ; A: gira a la izquierda
	rlca			;4905   ; A: gira a la izquierda
	rlca			;4906   ; A: gira a la izquierda
	rlca			;4907   ; A: gira a la izquierda
	and 00fh		;4908   ; A: solo los bits de 0x0F
	or (hl)			;490a
	ld (hl),a			;490b   ; lo guarda donde apunta HL
	inc hl			;490c   ; HL al byte siguiente, para la proxima
	djnz pinta_g		;490d   ; repite desde 0x48F6, B vueltas
	ret			;490f   ; fin de pinta_e2
pinta_e2_1:
	ld a,(de)			;4910   ; lee el byte que toca
	and 0f0h		;4911   ; A: solo los bits de 0xF0
	or (hl)			;4913
	ld (hl),a			;4914   ; lo guarda donde apunta HL
	djnz pinta_f2		;4915   ; la otra media celda
	ret			;4917   ; fin de pinta_e2
pinta_f2:		; La otra media
	ld a,(de)			;4918   ; lee el byte que toca
	and 00fh		;4919   ; A: solo los bits de 0x0F
	or (hl)			;491b
	ld (hl),a			;491c   ; lo guarda donde apunta HL
	inc hl			;491d   ; HL al byte siguiente, para la proxima
	inc de			;491e   ; DE al byte siguiente, para la proxima
	djnz pinta_e2_1		;491f   ; repite desde 0x4910, B vueltas: la otra media celda
	ret			;4921   ; fin de pinta_f2
pinta_fondo_del_reves:		; Media columna, dada la vuelta
	ld a,(de)			;4922   ; lee el byte que toca
	ld (04928h),a		;4923   ; lo escribe dentro de la instruccion de 0x4926
	ld a,(ix+000h)		;4926   ; un byte del dibujo
	rlca			;4929   ; los bits altos, abajo: un byte del dibujo
	rlca			;492a   ; los bits altos, abajo: un byte del dibujo
	rlca			;492b   ; los bits altos, abajo: un byte del dibujo
	rlca			;492c   ; los bits altos, abajo: un byte del dibujo
	and 0f0h		;492d   ; un byte del dibujo: solo los bits de 0xF0
	or (hl)			;492f   ; un byte del dibujo, junto con .
	ld (hl),a			;4930   ; lo guarda donde apunta HL
	djnz pinta_fondo_del_reves_2		;4931   ; repite desde 0x4834, B vueltas: donde van los colores en el cuadro
	ret			;4933   ; fin de pinta_fondo_del_reves
pinta_fondo_del_reves_2:		; La otra media
	ld a,(de)			;4934   ; lee el byte que toca
	ld (0493ah),a		;4935   ; lo escribe dentro de la instruccion de 0x4938
	ld a,(ix+000h)		;4938   ; un byte del dibujo
	rlca			;493b   ; los bits altos, abajo: un byte del dibujo
	rlca			;493c   ; los bits altos, abajo: un byte del dibujo
	rlca			;493d   ; los bits altos, abajo: un byte del dibujo
	rlca			;493e   ; los bits altos, abajo: un byte del dibujo
	and 00fh		;493f   ; un byte del dibujo: solo los bits de 0x0F
	or (hl)			;4941   ; un byte del dibujo, junto con .
	ld (hl),a			;4942   ; lo guarda donde apunta HL
	dec de			;4943   ; DE, al byte de antes
	inc hl			;4944   ; HL al byte siguiente, para la proxima
	djnz pinta_fondo_del_reves		;4945   ; repite desde 0x4922, B vueltas: un byte del dibujo
	ret			;4947   ; fin de pinta_fondo_del_reves_2
pinta_fondo_del_reves_3:		; Lo mismo, cuadrado con la columna
	ld a,(de)			;4948   ; lee el byte que toca
	ld (0494eh),a		;4949   ; lo escribe dentro de la instruccion de 0x494C
	ld a,(ix+000h)		;494c   ; un byte del dibujo
	and 0f0h		;494f   ; un byte del dibujo: solo los bits de 0xF0
	or (hl)			;4951   ; un byte del dibujo, junto con .
	ld (hl),a			;4952   ; lo guarda donde apunta HL: un byte del dibujo
	dec de			;4953   ; DE, al byte de antes
	djnz pinta_fondo_del_reves_4		;4954   ; repite desde 0x4857, B vueltas: si va sin mascara
	ret			;4956   ; fin de pinta_fondo_del_reves_3
pinta_fondo_del_reves_4:		; La otra media
	ld a,(de)			;4957   ; lee el byte que toca
	ld (0495dh),a		;4958   ; lo escribe dentro de la instruccion de 0x495B
	ld a,(ix+000h)		;495b   ; un byte del dibujo
	and 00fh		;495e   ; un byte del dibujo: solo los bits de 0x0F
	or (hl)			;4960   ; un byte del dibujo, junto con .
	ld (hl),a			;4961   ; lo guarda donde apunta HL: un byte del dibujo
	inc hl			;4962   ; HL al byte siguiente, para la proxima
	djnz pinta_fondo_del_reves_3		;4963   ; repite desde 0x4948, B vueltas: un byte del dibujo
	ret			;4965   ; fin de pinta_fondo_del_reves_4
borra_el_cuadro:		; Cielo y suelo, segun sea portada o juego
	ld a,(091e6h)		;4966   ; la portada (0) o el juego (1)
	or a			;4969   ; la portada (0) o el juego (1): es cero?
	jr nz,borra_el_cuadro_1		;496a   ; no: adelante, a 0x4982: 80 vueltas
	ld hl,0ba00h		;496c   ; el final del trozo: 0xBA00
	ld b,090h		;496f   ; 144 vueltas
	ld de,00000h		;4971   ; con que: 0
	call llena_con_la_pila		;4974   ; B veces 32 bytes, a golpe de push
	ld hl,08fe6h		;4977   ; los colores del cuadro, la ultima fila
	ld b,012h		;497a   ; 18 vueltas
	ld d,071h		;497c
	ld e,d			;497e
	jp llena_con_la_pila		;497f   ; B veces 32 bytes, a golpe de push
borra_el_cuadro_1:
	ld hl,0ba00h		;4982   ; el final del trozo: 0xBA00
	ld b,050h		;4985   ; 80 vueltas
	ld de,00000h		;4987   ; con que: 0
	call llena_con_la_pila		;498a   ; B veces 32 bytes, a golpe de push
	ld hl,0b000h		;498d   ; el final del trozo: 0xB000
	ld b,040h		;4990   ; 64 vueltas
	ld de,0ffffh		;4992   ; con que: 0xFFFF
	call llena_con_la_pila		;4995   ; B veces 32 bytes, a golpe de push
	ld hl,08fe6h		;4998   ; los colores del cuadro, la ultima fila
	ld b,00ah		;499b   ; 10 vueltas
	ld d,0b1h		;499d
	ld e,d			;499f
	call llena_con_la_pila		;49a0   ; B veces 32 bytes, a golpe de push
	ld hl,08ea6h		;49a3   ; los colores del cuadro, linea a linea
	ld b,008h		;49a6   ; 8 vueltas
	ld d,070h		;49a8
	ld e,d			;49aa
llena_con_la_pila:		; B veces 32 bytes, a golpe de push
	di			;49ab   ; sin interrupciones mientras: la pila, guardada en la propia instruccion
	ld (049c4h),sp		;49ac   ; guarda la pila, guardada en la propia instruccion
	ld sp,hl			;49b0
llena_con_la_pila_1:
	push de			;49b1   ; guarda DE: se saca mas adelante, en otra parte
	push de			;49b2   ; guarda DE: se saca mas adelante, en otra parte
	push de			;49b3   ; guarda DE: se saca mas adelante, en otra parte
	push de			;49b4   ; guarda DE: se saca mas adelante, en otra parte
	push de			;49b5   ; guarda DE: se saca mas adelante, en otra parte
	push de			;49b6   ; guarda DE: se saca mas adelante, en otra parte
	push de			;49b7   ; guarda DE: se saca mas adelante, en otra parte
	push de			;49b8   ; guarda DE: se saca mas adelante, en otra parte
	push de			;49b9   ; guarda DE: se saca mas adelante, en otra parte
	push de			;49ba   ; guarda DE: se saca mas adelante, en otra parte
	push de			;49bb   ; guarda DE: se saca mas adelante, en otra parte
	push de			;49bc   ; guarda DE: se saca mas adelante, en otra parte
	push de			;49bd   ; guarda DE: se saca mas adelante, en otra parte
	push de			;49be   ; guarda DE: se saca mas adelante, en otra parte
	push de			;49bf   ; guarda DE: se saca mas adelante, en otra parte
	push de			;49c0   ; guarda DE: se saca mas adelante, en otra parte
	djnz llena_con_la_pila_1		;49c1   ; repite desde 0x49B1, 8 vueltas
	ld sp,00000h		;49c3   ; el numero se escribe aqui desde 0x49AC
	ei			;49c6   ; vuelven las interrupciones, y con ellas la musica
	ret			;49c7   ; fin de llena_con_la_pila
llena_con_la_pila_2:
	call desde_donde_el_color		;49c8   ; lo mismo, para los colores
	ld de,(08cb8h)		;49cb   ; el color, o donde estan
	add hl,de			;49cf   ; HL + el color, o donde estan
	ld (08ca9h),hl		;49d0   ; guarda los colores que tocan
	ld hl,(08ca7h)		;49d3   ; el dibujo que se repite
	ld de,(08c89h)		;49d6   ; columnas que se recortan del trozo
	add hl,de			;49da   ; el dibujo que se repite + columnas que se recortan del trozo
	ld de,(08c8bh)		;49db   ; lineas que se recortan del trozo
	add hl,de			;49df   ; el dibujo que se repite + lineas que se recortan del trozo
	ld a,(08c8dh)		;49e0   ; ancho del dibujo, en puntos
	ld (08c8eh),a		;49e3   ; guarda ancho que falta por llenar
	ld a,(08c93h)		;49e6   ; linea donde se pinta
	ld b,a			;49e9   ; linea donde se pinta, a B
	ld a,(08c91h)		;49ea   ; columna donde se pinta
	ld c,a			;49ed   ; columna donde se pinta, a C
	call dir_en_la_ventana		;49ee   ; DE, la direccion en el cuadro
	ld bc,(08c95h)		;49f1   ; ancho que se ve
llena_con_la_pila_3:
	push de			;49f5   ; guarda DE, que saldra en HL
	push bc			;49f6   ; guarda BC mientras llama a pinta_lo_recortado
	ld a,c			;49f7   ; ancho que se ve, byte bajo, a A
	ex af,af'			;49f8   ; guarda A en el otro juego: alto que se ve
	ld a,(08c97h)		;49f9   ; alto que se ve
	ld b,a			;49fc   ; alto que se ve, a B
	ld a,(08caeh)		;49fd   ; ancho del dibujo que se repite
	ld c,a			;4a00   ; ancho del dibujo que se repite, a C
	ex af,af'			;4a01   ; recupera el A guardado: puntos y colores, de frente o encima
	call pinta_lo_recortado		;4a02   ; puntos y colores, de frente o encima
	pop bc			;4a05   ; BC otra vez: donde van los colores en el cuadro
	ld b,000h		;4a06   ; B a cero: solo cuenta C
	srl c		;4a08   ; entre 2: puntos y colores, de frente o encima
	ld hl,(08cabh)		;4a0a   ; donde van los colores en el cuadro
	add hl,bc			;4a0d   ; donde van los colores en el cuadro + BC
	ld (08cabh),hl		;4a0e   ; guarda donde van los colores en el cuadro
	pop hl			;4a11   ; HL, con lo que habia en DE
	add hl,bc			;4a12   ; HL + BC
	ex de,hl			;4a13   ; HL pasa a DE, y al reves
	ld hl,(08cb8h)		;4a14   ; el color, o donde estan
	ld bc,(08ca5h)		;4a17   ; lo que se salta de los colores
	add hl,bc			;4a1b   ; el color, o donde estan + lo que se salta de los colores
	ld (08ca9h),hl		;4a1c   ; guarda los colores que tocan
	ld hl,(08ca7h)		;4a1f   ; el dibujo que se repite
	ld bc,(08c8bh)		;4a22   ; lineas que se recortan del trozo
	add hl,bc			;4a26   ; el dibujo que se repite + lineas que se recortan del trozo
	ld bc,(08caeh)		;4a27   ; ancho del dibujo que se repite
	ld a,(08c8eh)		;4a2b   ; ancho que falta por llenar
	or a			;4a2e   ; ancho que falta por llenar: es cero?
	jr z,llena_con_la_pila_4		;4a2f   ; si: adelante, a 0x4A41: lineas que se quedan fuera por arriba
	sub c			;4a31   ; ancho que falta por llenar - ancho del dibujo que se repite
	ld (08c8eh),a		;4a32   ; guarda ancho que falta por llenar
	jr nc,llena_con_la_pila_3		;4a35   ; no: atras, a 0x49F5: alto que se ve
	add a,c			;4a37   ; ancho que falta por llenar - ancho del + ancho del dibujo que se repite
	ld c,a			;4a38   ; ancho que falta por llenar - + ancho del dibujo, a C
	jr z,llena_con_la_pila_4		;4a39   ; si: adelante, a 0x4A41: lineas que se quedan fuera por arriba
	xor a			;4a3b   ; A a cero, para ancho que falta por llenar
	ld (08c8eh),a		;4a3c   ; guarda ancho que falta por llenar
	jr llena_con_la_pila_3		;4a3f   ; atras, a 0x49F5: alto que se ve
llena_con_la_pila_4:
	ld hl,00000h		;4a41
	ld (08ca3h),hl		;4a44   ; guarda lineas que se quedan fuera por arriba
	ld (08c8bh),hl		;4a47   ; guarda lineas que se recortan del trozo
	ld bc,(08c97h)		;4a4a   ; alto que se ve
	ld a,(08c93h)		;4a4e   ; linea donde se pinta
	add a,c			;4a51   ; linea donde se pinta + alto que se ve, byte bajo
	ld (08c93h),a		;4a52   ; guarda linea donde se pinta
	ld bc,(08cadh)		;4a55   ; alto del dibujo que se repite
	ld (08c97h),bc		;4a59   ; guarda alto que se ve
	ld a,(08c8fh)		;4a5d   ; alto del dibujo
	or a			;4a60   ; alto del dibujo: es cero?
	ret z			;4a61   ; sale de llena_con_la_pila si es cero: alto del dibujo
	sub c			;4a62   ; alto del dibujo - alto del dibujo que se repite, byte bajo
	ld (08c8fh),a		;4a63   ; guarda alto del dibujo
	jp nc,llena_con_la_pila_2		;4a66   ; no: atras, a 0x49C8: lo mismo, para los colores
	add a,c			;4a69   ; alto del dibujo - alto del dibujo que + alto del dibujo que se repite, byte bajo
	ld (08c97h),a		;4a6a   ; guarda alto que se ve
	ret z			;4a6d   ; sale de llena_con_la_pila si es cero: alto que se ve
	xor a			;4a6e   ; A a cero, para alto del dibujo
	ld (08c8fh),a		;4a6f   ; guarda alto del dibujo
	jp llena_con_la_pila_2		;4a72   ; atras, a 0x49C8: lo mismo, para los colores
pinta_lo_recortado:		; Puntos y colores, de frente o encima
	bit 7,(iy+000h)		;4a75   ; mira el bit 7: que dibujo es
	jp nz,pinta_lo_recortado_2		;4a79   ; no: adelante, a 0x4A9F: elige una de las rutinas de pintar
	push af			;4a7c   ; guarda A y banderas mientras llama a copia_trozo
	push bc			;4a7d   ; guarda BC mientras llama a copia_trozo
	call copia_trozo		;4a7e   ; linea a linea, saltando dentro de una tira de LDI
	pop bc			;4a81   ; BC otra vez: si lleva sus colores
	srl b		;4a82   ; B: entre 2
	srl b		;4a84   ; B: entre 2
	srl b		;4a86   ; B: entre 2
	ld a,(08cbah)		;4a88   ; si lleva sus colores
	or a			;4a8b   ; si lleva sus colores: es cero?
	jr nz,pinta_lo_recortado_1		;4a8c   ; no: adelante, a 0x4A95: donde van los colores en el cuadro
	pop af			;4a8e   ; A y banderas otra vez: donde van los colores en el cuadro
	ld hl,(08cabh)		;4a8f   ; donde van los colores en el cuadro
	jp color_igual		;4a92   ; todo de un color
pinta_lo_recortado_1:
	pop af			;4a95   ; saca A y banderas, que se guardo antes de llegar aqui
	ld de,(08cabh)		;4a96   ; donde van los colores en el cuadro
	ld hl,(08ca9h)		;4a9a   ; los colores que tocan
	jr copia_trozo_1		;4a9d   ; adelante, a 0x4ACF
pinta_lo_recortado_2:
	push af			;4a9f   ; guarda A y banderas mientras llama a pinta_figura
	push bc			;4aa0   ; guarda BC mientras llama a pinta_figura
	call pinta_figura		;4aa1   ; elige una de las rutinas de pintar
	pop bc			;4aa4   ; BC otra vez: si lleva sus colores
	srl b		;4aa5   ; B: entre 2
	srl b		;4aa7   ; B: entre 2
	srl b		;4aa9   ; B: entre 2
	ld a,(08cbah)		;4aab   ; si lleva sus colores
	or a			;4aae   ; si lleva sus colores: es cero?
	jr nz,pinta_lo_recortado_3		;4aaf   ; no: adelante, a 0x4AB8: donde van los colores en el cuadro
	pop af			;4ab1   ; A y banderas otra vez: donde van los colores en el cuadro
	ld hl,(08cabh)		;4ab2   ; donde van los colores en el cuadro
	jp color_igual		;4ab5   ; todo de un color
pinta_lo_recortado_3:
	pop af			;4ab8   ; saca A y banderas, que se guardo antes de llegar aqui
	ld de,(08cabh)		;4ab9   ; donde van los colores en el cuadro
	ld hl,(08ca9h)		;4abd   ; los colores que tocan
	jr copia_trozo_4		;4ac0   ; adelante, a 0x4AE8
copia_trozo:		; Linea a linea, saltando dentro de una tira de LDI
	exx			;4ac2   ; cambia al otro juego de registros: 0 vueltas
	ld c,a			;4ac3
	ld b,000h		;4ac4   ; 0 vueltas
	ld hl,l4bbdh		;4ac6   ; el final de la tira de LDI
	sbc hl,bc		;4ac9   ; el final de la tira de LDI - BC
	ld (04ad5h),hl		;4acb   ; guarda a donde se entra en la tira de LDI
	exx			;4ace   ; vuelve a los de antes
copia_trozo_1:
	srl c		;4acf   ; C: entre 2
copia_trozo_2:
	push bc			;4ad1   ; guarda BC mientras llama a la BIOS
	push hl			;4ad2   ; guarda HL mientras llama a la BIOS
	push de			;4ad3   ; guarda DE, que saldra en HL
	call 00000h		;4ad4   ; BIOS CHKRAM - Tests RAM and sets RAM slot for the system  [alias: STARTUP, RESET, BOOT]
	pop hl			;4ad7   ; HL, con lo que habia en DE
	ld de,00020h		;4ad8   ; 32: una fila del mapa mas abajo
	add hl,de			;4adb   ; HL + 32: una fila del mapa mas abajo
	ex de,hl			;4adc   ; HL pasa a DE, y al reves
	pop hl			;4add   ; HL otra vez, como en 0x4AD2
	pop bc			;4ade   ; BC otra vez, como en 0x4AD1
	ld a,l			;4adf
	add a,c			;4ae0
	ld l,a			;4ae1
	jr nc,copia_trozo_3		;4ae2   ; no: adelante, a 0x4AE5
	inc h			;4ae4
copia_trozo_3:
	djnz copia_trozo_2		;4ae5   ; repite desde 0x4AD1, 256 vueltas
	ret			;4ae7   ; fin de copia_trozo
copia_trozo_4:
	srl a		;4ae8   ; A: entre 2
	srl c		;4aea   ; C: entre 2
copia_trozo_5:
	push af			;4aec   ; guarda A y banderas: el bucle lo gasta
	push bc			;4aed   ; guarda BC: el bucle lo gasta
	push hl			;4aee   ; guarda HL: el bucle lo gasta
	push de			;4aef   ; guarda DE, que saldra en HL
	ld b,a			;4af0
copia_trozo_6:
	ld a,(hl)			;4af1   ; lee el byte que toca
	cp 001h		;4af2   ; los colores que tocan: 1?
	jr z,copia_trozo_7		;4af4   ; si: adelante, a 0x4AF8
	ld a,(hl)			;4af6   ; lee el byte que toca
	ld (de),a			;4af7   ; lo guarda donde apunta DE
copia_trozo_7:
	inc hl			;4af8   ; HL al byte siguiente, para la proxima
	inc de			;4af9   ; DE al byte siguiente, para la proxima
	djnz copia_trozo_6		;4afa   ; repite desde 0x4AF1, B vueltas
	pop hl			;4afc   ; HL, con lo que habia en DE
	ld de,00020h		;4afd   ; 32: una fila del mapa mas abajo
	add hl,de			;4b00   ; HL + 32: una fila del mapa mas abajo
	ex de,hl			;4b01   ; HL pasa a DE, y al reves
	pop hl			;4b02   ; HL otra vez, como en 0x4AEE
	pop bc			;4b03   ; BC otra vez, como en 0x4AED
	ld a,l			;4b04
	add a,c			;4b05
	ld l,a			;4b06
	jr nc,copia_trozo_8		;4b07   ; no: adelante, a 0x4B0A
	inc h			;4b09
copia_trozo_8:
	pop af			;4b0a   ; A y banderas otra vez, como en 0x4AEC
	djnz copia_trozo_5		;4b0b   ; repite desde 0x4AEC, B vueltas
	ret			;4b0d   ; fin de copia_trozo
color_igual:		; Todo de un color
	ld c,b			;4b0e
	srl a		;4b0f   ; A: entre 2
	ld b,a			;4b11
color_igual_1:
	push bc			;4b12   ; guarda BC: el bucle lo gasta
	push hl			;4b13   ; guarda HL: el bucle lo gasta
	ld a,(08cb8h)		;4b14   ; el color, o donde estan
color_igual_2:
	ld (hl),a			;4b17   ; lo guarda donde apunta HL
	inc hl			;4b18   ; HL al byte siguiente, para la proxima
	djnz color_igual_2		;4b19   ; repite desde 0x4B17, B vueltas
	pop hl			;4b1b   ; HL otra vez, como en 0x4B13
	ld c,020h		;4b1c
	add hl,bc			;4b1e   ; HL + BC
	pop bc			;4b1f   ; BC otra vez, como en 0x4B12
	dec c			;4b20
	jr nz,color_igual_1		;4b21   ; no: atras, a 0x4B12: el color, o donde estan
	ret			;4b23   ; fin de color_igual
color_igual_3:
	ld c,b			;4b24
	ld b,a			;4b25
	ld a,(08cb8h)		;4b26   ; el color, o donde estan
	or a			;4b29   ; el color, o donde estan: es cero?
	ret z			;4b2a   ; sale de color_igual si es cero: el color, o donde estan
	srl b		;4b2b   ; B: entre 2
	jr c,color_igual_4		;4b2d   ; si: adelante, a 0x4B35: linea donde se pinta
	ld a,(08cb5h)		;4b2f   ; si cae en media columna
	or a			;4b32   ; si cae en media columna: es cero?
	jr z,color_igual_5		;4b33   ; si: adelante, a 0x4B36: linea donde se pinta
color_igual_4:
	inc b			;4b35
color_igual_5:
	ld a,(08c93h)		;4b36   ; linea donde se pinta
	and 007h		;4b39   ; linea donde se pinta: solo los bits de 7
	add a,c			;4b3b   ; linea donde se pinta + C
	ld c,a			;4b3c
	and 007h		;4b3d   ; A: solo los bits de 7
	jr z,color_igual_6		;4b3f   ; si: adelante, a 0x4B43
	ld a,001h		;4b41
color_igual_6:
	srl c		;4b43   ; C: entre 2
	srl c		;4b45   ; C: entre 2
	srl c		;4b47   ; C: entre 2
	add a,c			;4b49
	ld c,a			;4b4a
	ld de,(08cb8h)		;4b4b   ; el color, o donde estan
	ld d,e			;4b4f   ; el color, o donde estan, byte bajo, a D
	ld a,(08cb3h)		;4b50   ; si va sin mascara
	or a			;4b53   ; si va sin mascara: es cero?
	jr z,color_igual_7		;4b54   ; si: adelante, a 0x4B58
	set 0,d		;4b56   ; pone el bit 0 del color, o donde estan, byte bajo
color_igual_7:
	res 0,e		;4b58   ; quita el bit 0 de E
color_igual_8:
	push bc			;4b5a   ; guarda BC: el bucle lo gasta
	push hl			;4b5b   ; guarda HL: el bucle lo gasta
color_igual_9:
	bit 0,d		;4b5c   ; bit 0 del color, o donde estan, byte bajo?
	jr z,color_igual_10		;4b5e   ; no: adelante, a 0x4B65
	ld a,(hl)			;4b60   ; lee el byte que toca
	and 00fh		;4b61   ; donde van los colores en el cuadro: solo los bits de 0x0F
	jr nz,color_igual_11		;4b63   ; no: adelante, a 0x4B6A
color_igual_10:
	ld a,(hl)			;4b65   ; lee el byte que toca
	and 00fh		;4b66   ; donde van los colores en el cuadro: solo los bits de 0x0F
	or e			;4b68   ; donde van los colores en el cuadro, junto con E
	ld (hl),a			;4b69   ; lo guarda donde apunta HL
color_igual_11:
	inc hl			;4b6a   ; HL al byte siguiente, para la proxima
	djnz color_igual_9		;4b6b   ; repite desde 0x4B5C, B vueltas
	pop hl			;4b6d   ; HL otra vez, como en 0x4B5B
	ld c,020h		;4b6e
	add hl,bc			;4b70   ; HL + BC
	pop bc			;4b71   ; BC otra vez, como en 0x4B5A
	dec c			;4b72
	jr nz,color_igual_8		;4b73   ; no: atras, a 0x4B5A
	ret			;4b75   ; fin de color_igual
suelto_copia_y_baja:		; Copia ocho bytes y pasa a la fila siguiente; nadie la llama
	push de			;4b76   ; guarda DE mientras llama a copia_una_fila
	call copia_una_fila		;4b77   ; treinta y dos bytes
	pop de			;4b7a   ; DE otra vez, como en 0x4B76
	inc d			;4b7b
	ret			;4b7c   ; fin de suelto_copia_y_baja
copia_una_fila:		; Treinta y dos bytes
	ldi		;4b7d   ; copia un byte
	ldi		;4b7f   ; copia un byte
	ldi		;4b81   ; copia un byte
	ldi		;4b83   ; copia un byte
	ldi		;4b85   ; copia un byte
	ldi		;4b87   ; copia un byte
	ldi		;4b89   ; copia un byte
	ldi		;4b8b   ; copia un byte
	ldi		;4b8d   ; copia un byte
	ldi		;4b8f   ; copia un byte
	ldi		;4b91   ; copia un byte
	ldi		;4b93   ; copia un byte
	ldi		;4b95   ; copia un byte
	ldi		;4b97   ; copia un byte
	ldi		;4b99   ; copia un byte
	ldi		;4b9b   ; copia un byte
	ldi		;4b9d   ; copia un byte
	ldi		;4b9f   ; copia un byte
	ldi		;4ba1   ; copia un byte
	ldi		;4ba3   ; copia un byte
	ldi		;4ba5   ; copia un byte
	ldi		;4ba7   ; copia un byte
	ldi		;4ba9   ; copia un byte
	ldi		;4bab   ; copia un byte
copia_ocho:		; Ocho bytes
	ldi		;4bad   ; copia un byte
	ldi		;4baf   ; copia un byte
	ldi		;4bb1   ; copia un byte
	ldi		;4bb3   ; copia un byte
	ldi		;4bb5   ; copia un byte
	ldi		;4bb7   ; copia un byte
	ldi		;4bb9   ; copia un byte
	ldi		;4bbb   ; copia un byte
L_4BBD:
	ret			;4bbd   ; fin de copia_ocho
cuantas_filas_hay:		; El alto, entre ocho
	ld a,(040a2h)		;4bbe   ; alto de la ventana, en puntos
	srl a		;4bc1   ; entre 8: alto de la ventana, en puntos
	srl a		;4bc3   ; entre 8: alto de la ventana, en puntos
	srl a		;4bc5   ; entre 8: alto de la ventana, en puntos
	ld (04bcbh),a		;4bc7   ; cada numero, con sus bits al reves
	ret			;4bca   ; fin de cuantas_filas_hay

; ----------------------------------------------------------------------
; DATOS bits_del_reves: Cada numero, con sus bits al reves; los dos nibbles
;   por separado
;   0x4bcb..0x4c4c  (129 bytes)
DATA_bits_del_reves:
	defb 000h,010h,018h,014h,01ch,012h,01ah,016h,01eh,011h,019h,015h,01dh,013h,01bh,017h	; 4bcb  ................
	defb 01fh,090h,098h,094h,09ch,092h,09ah,096h,09eh,091h,099h,095h,09dh,093h,09bh,097h	; 4bdb  ................
	defb 09fh,050h,058h,054h,05ch,052h,05ah,056h,05eh,051h,059h,055h,05dh,053h,05bh,057h	; 4beb  .PXT\RZV^QYU]S[W
	defb 05fh,0d0h,0d8h,0d4h,0dch,0d2h,0dah,0d6h,0deh,0d1h,0d9h,0d5h,0ddh,0d3h,0dbh,0d7h	; 4bfb  _...............
	defb 0dfh,030h,038h,034h,03ch,032h,03ah,036h,03eh,031h,039h,035h,03dh,033h,03bh,037h	; 4c0b  .084<2:6>195=3;7
	defb 03fh,0b0h,0b8h,0b4h,0bch,0b2h,0bah,0b6h,0beh,0b1h,0b9h,0b5h,0bdh,0b3h,0bbh,0b7h	; 4c1b  ?...............
	defb 0bfh,070h,078h,074h,07ch,072h,07ah,076h,07eh,071h,079h,075h,07dh,073h,07bh,077h	; 4c2b  .pxt|rzv~qyu}s{w
	defb 07fh,0f0h,0f8h,0f4h,0fch,0f2h,0fah,0f6h,0feh,0f1h,0f9h,0f5h,0fdh,0f3h,0fbh,0f7h	; 4c3b  ................
	defb 0ffh	; 4c4b

; ----------------------------------------------------------------------
; DATOS nibble_a_puntos: Cada byte de mascara y tinta, pasado a lo que se
;   pinta
;   0x4c4c..0x4ccc  (128 bytes)
DATA_nibble_a_puntos:
	defb 000h,008h,004h,00ch,002h,00ah,006h,00eh,001h,009h,005h,00dh,003h,00bh,007h,00fh	; 4c4c  ................
	defb 080h,088h,084h,08ch,082h,08ah,086h,08eh,081h,089h,085h,08dh,083h,08bh,087h,08fh	; 4c5c  ................
	defb 040h,048h,044h,04ch,042h,04ah,046h,04eh,041h,049h,045h,04dh,043h,04bh,047h,04fh	; 4c6c  @HDLBJFNAIEMCKGO
	defb 0c0h,0c8h,0c4h,0cch,0c2h,0cah,0c6h,0ceh,0c1h,0c9h,0c5h,0cdh,0c3h,0cbh,0c7h,0cfh	; 4c7c  ................
	defb 020h,028h,024h,02ch,022h,02ah,026h,02eh,021h,029h,025h,02dh,023h,02bh,027h,02fh	; 4c8c   ($,"*&.!)%-#+'/
	defb 0a0h,0a8h,0a4h,0ach,0a2h,0aah,0a6h,0aeh,0a1h,0a9h,0a5h,0adh,0a3h,0abh,0a7h,0afh	; 4c9c  ................
	defb 060h,068h,064h,06ch,062h,06ah,066h,06eh,061h,069h,065h,06dh,063h,06bh,067h,06fh	; 4cac  `hdlbjfnaiemckgo
	defb 0e0h,0e8h,0e4h,0ech,0e2h,0eah,0e6h,0eeh,0e1h,0e9h,0e5h,0edh,0e3h,0ebh,0e7h,0efh	; 4cbc  ................

; ======================================================================
; CODIGO 0x4ccc..0x50fc  (1072 bytes)
; ======================================================================


apunta_su_sitio:		; Recuerda de que lista ha salido
	set 0,(iy+000h)		;4ccc   ; pone la marca: sale de la lista
	ld (iy+00dh),l		;4cd0   ; guarda quien lo solto, o su sitio en la lista
	ld (iy+00eh),h		;4cd3   ; guarda quien lo solto, byte alto
deja_en_la_lista:		; Para cuando entre en la ventana
	set 7,a		;4cd6   ; pone el bit 7 de A
	ld (hl),a			;4cd8   ; lo guarda donde apunta HL
	inc hl			;4cd9   ; HL al byte siguiente, para la proxima
	exx			;4cda   ; cambia al otro juego de registros
	push bc			;4cdb   ; guarda BC: hace falta para otra cosa
	exx			;4cdc   ; vuelve a los de antes
	pop bc			;4cdd   ; BC otra vez, como en 0x4CDB
	ld (hl),b			;4cde
	inc hl			;4cdf   ; HL al byte siguiente, que es el que toca
	ld (hl),c			;4ce0
	inc hl			;4ce1   ; HL al byte siguiente, para la proxima
	ex de,hl			;4ce2   ; HL pasa a DE, y al reves
	push ix		;4ce3   ; IX pasa a HL
	pop hl			;4ce5   ; y ya esta en HL
	ld bc,00006h		;4ce6   ; 6 bytes
	ldir		;4ce9   ; copia BC bytes de HL a DE
	ex de,hl			;4ceb   ; HL pasa a DE, y al reves
	ret			;4cec   ; fin de deja_en_la_lista
esta_a_la_vista:		; Acarreo si cae cerca de la ventana
	ld l,(ix+009h)		;4ced   ; X
	ld h,(ix+00ah)		;4cf0   ; X, byte alto
	ld e,(ix+007h)		;4cf3   ; Y
	ld d,(ix+008h)		;4cf6   ; Y, byte alto
	exx			;4cf9   ; cambia al otro juego de registros: margenes, o si no se quita
	ld b,(iy+000h)		;4cfa   ; margenes, o si no se quita
	ld c,(iy+001h)		;4cfd   ; margen a lo ancho
	exx			;4d00   ; vuelve a los de antes
cae_cerca:		; Lo mismo, con esos margenes
	push de			;4d01   ; guarda DE, que saldra en HL
	exx			;4d02   ; cambia al otro juego de registros
	ld l,b			;4d03
	ld h,000h		;4d04   ; H a cero, para multiplicar solo L
	add hl,hl			;4d06   ; HL x 2, y quedan 1
	add hl,hl			;4d07   ; HL x 2, y ya esta
	exx			;4d08   ; vuelve a los de antes: X de la ventana
	ld de,(04078h)		;4d09   ; X de la ventana
	ld bc,(040a0h)		;4d0d   ; ancho de la ventana, en puntos
	call entre_dos_topes		;4d11   ; acarreo si cae dentro, con su margen
	pop hl			;4d14   ; HL, con lo que habia en DE
	ret c			;4d15   ; sale de cae_cerca si hay acarreo: acarreo si cae dentro, con su margen
	exx			;4d16   ; cambia al otro juego de registros
	ld l,c			;4d17
	ld h,000h		;4d18   ; H a cero, para multiplicar solo L
	add hl,hl			;4d1a   ; x 4: acarreo si cae dentro, con su margen
	add hl,hl			;4d1b   ; x 4: HL, con lo que habia en DE
	exx			;4d1c   ; vuelve a los de antes: Y de la ventana
	ld de,(0407ah)		;4d1d   ; Y de la ventana
	ld bc,(040a2h)		;4d21   ; alto de la ventana, en puntos
	jp entre_dos_topes		;4d25   ; acarreo si cae dentro, con su margen
sale_de_la_ventana:		; Quita la ficha y guarda donde se ha quedado
	bit 1,(ix+000h)		;4d28   ; no se guarda al salir?
	jr z,sale_de_la_ventana_1		;4d2c   ; no: adelante, a 0x4D39: HL
	set 2,(ix+000h)		;4d2e   ; pone la marca: hay que quitarla
	call su_sitio_en_la_lista		;4d32   ; HL
	ret z			;4d35   ; sale de sale_de_la_ventana si su_sitio_en_la_lista vuelve con Z
	ld (hl),000h		;4d36
	ret			;4d38   ; fin de sale_de_la_ventana
sale_de_la_ventana_1:
	call su_sitio_en_la_lista		;4d39   ; HL
	ret z			;4d3c   ; sale de sale_de_la_ventana si su_sitio_en_la_lista vuelve con Z
	push hl			;4d3d   ; HL pasa a IY
	pop iy		;4d3e   ; y ya esta en IY
	set 6,(iy+000h)		;4d40   ; pone el bit 6: marcas en la lista
	set 2,(ix+000h)		;4d44   ; pone la marca: hay que quitarla
	bit 3,(ix+000h)		;4d48   ; se queda donde estaba?
	ret nz			;4d4c   ; si: sale de sale_de_la_ventana
	ld a,(ix+005h)		;4d4d   ; tipo
	ld (iy+003h),a		;4d50   ; guarda tipo
	ld a,(ix+011h)		;4d53   ; lo que suelta y cuantos quedan
	ld (iy+004h),a		;4d56   ; guarda lo que suelta
	ld l,(ix+007h)		;4d59   ; Y
	ld h,(ix+008h)		;4d5c   ; Y, byte alto
	ld (iy+005h),l		;4d5f   ; guarda Y
	ld (iy+006h),h		;4d62   ; guarda Y, byte alto
	ld l,(ix+009h)		;4d65   ; X
	ld h,(ix+00ah)		;4d68   ; X, byte alto
	ld (iy+007h),l		;4d6b   ; guarda X
	ld (iy+008h),h		;4d6e   ; guarda X, byte alto
	ret			;4d71   ; fin de sale_de_la_ventana
suelto_marca_6:		; Le pone el bit 6 en la lista; nadie la llama
	call su_sitio_en_la_lista		;4d72   ; HL
	ret z			;4d75   ; sale de suelto_marca_6 si su_sitio_en_la_lista vuelve con Z
	set 6,(hl)		;4d76   ; pone el bit 6 de lo que hay en HL
	ret			;4d78   ; fin de suelto_marca_6
suelto_marca_5:		; Le pone el bit 5 en la lista; nadie la llama
	call su_sitio_en_la_lista		;4d79   ; HL
	ret z			;4d7c   ; sale de suelto_marca_5 si su_sitio_en_la_lista vuelve con Z
	set 5,(hl)		;4d7d   ; pone el bit 5 de lo que hay en HL
	ret			;4d7f   ; fin de suelto_marca_5
su_sitio_en_la_lista:		; HL; Z si no tiene
	ld l,(ix+00dh)		;4d80   ; quien lo solto, o su sitio en la lista
	ld h,(ix+00eh)		;4d83   ; quien lo solto, byte alto
	bit 0,(ix+000h)		;4d86   ; sale de la lista?
	ret			;4d8a   ; fin de su_sitio_en_la_lista
entre_dos_topes:		; Acarreo si cae dentro, con su margen
	ex de,hl			;4d8b   ; HL pasa a DE, y al reves
	push hl			;4d8c   ; guarda HL: hace falta para otra cosa
	push de			;4d8d   ; guarda DE, que saldra en BC
	exx			;4d8e   ; cambia al otro juego de registros
	push hl			;4d8f   ; guarda HL, que saldra en DE
	exx			;4d90   ; vuelve a los de antes
	pop de			;4d91   ; DE, con lo que habia en HL
	add hl,de			;4d92   ; Y de la ventana + DE
	add hl,bc			;4d93   ; Y de la ventana + alto de la ventana, en puntos
	pop bc			;4d94   ; BC, con lo que habia en DE
	sbc hl,bc		;4d95   ; Y de la ventana - BC
	pop hl			;4d97   ; HL otra vez, como en 0x4D8C
	ret c			;4d98   ; sale de entre_dos_topes si hay acarreo
	jr z,entre_dos_topes_1		;4d99   ; si: adelante, a 0x4DA1
	sbc hl,de		;4d9b   ; HL - DE
	jr c,entre_dos_topes_1		;4d9d   ; si: adelante, a 0x4DA1
	sbc hl,bc		;4d9f   ; HL - BC
entre_dos_topes_1:
	ccf			;4da1   ; el acarreo, del reves: ahora avisa de lo contrario
	ret			;4da2   ; sale con el acarreo del reves de entre_dos_topes
datos_del_tipo:		; IY, los ocho bytes de su tipo
	ld l,(ix+005h)		;4da3   ; tipo
datos_de_tipo_l:		; Lo mismo, del tipo L
	ld h,000h		;4da6   ; H a cero, para multiplicar solo L
	add hl,hl			;4da8   ; HL x 2, y quedan 2
	add hl,hl			;4da9   ; HL x 2, y quedan 1
	add hl,hl			;4daa   ; HL x 2, y ya esta
	ld iy,050fch		;4dab   ; ocho bytes por tipo
	ex de,hl			;4daf   ; HL pasa a DE: ocho bytes por tipo
	add iy,de		;4db0   ; IY + DE
	ld a,(iy+000h)		;4db2   ; margenes, o si no se quita
	ret			;4db5   ; fin de datos_de_tipo_l
mira_la_lista:		; Saca a los del nivel que entran en la ventana
	ld ix,(0409ah)		;4db6   ; la lista de las que esperan
mira_la_lista_1:
	ld a,(ix+000h)		;4dba   ; marcas en la lista
	bit 7,a		;4dbd   ; bit 7 de marcas en la lista?
	jr z,mira_la_lista_3		;4dbf   ; no: adelante, a 0x4E0B
	cp 0ffh		;4dc1   ; es 0xFF? (marcas en la lista)
	ret z			;4dc3   ; sale de mira_la_lista si es igual
	bit 5,a		;4dc4   ; bit 5 de marcas en la lista?
	jr z,mira_la_lista_2		;4dc6   ; no: adelante, a 0x4DD7: acarreo si el de la lista cae cerca
	call a_la_vista_en_la_lista		;4dc8   ; acarreo si el de la lista cae cerca
	jr nc,mira_la_lista_3		;4dcb   ; no: adelante, a 0x4E0B
	res 5,(ix+000h)		;4dcd   ; quita el bit 5: marcas en la lista
	set 6,(ix+000h)		;4dd1   ; pone el bit 6: marcas en la lista
	jr mira_la_lista_3		;4dd5   ; adelante, a 0x4E0B
mira_la_lista_2:
	bit 6,a		;4dd7   ; bit 6 de marcas en la lista?
	jr z,mira_la_lista_3		;4dd9   ; no: adelante, a 0x4E0B
	call a_la_vista_en_la_lista		;4ddb   ; acarreo si el de la lista cae cerca
	jr c,mira_la_lista_3		;4dde   ; si: adelante, a 0x4E0B
	call hueco_y_a_cero		;4de0   ; una ficha libre, limpia
	jr c,mira_la_lista_3		;4de3   ; si: adelante, a 0x4E0B
	set 0,(iy+000h)		;4de5   ; pone la marca: sale de la lista
	ld a,(ix+003h)		;4de9   ; tipo
	ld c,(ix+004h)		;4dec   ; lo que suelta
	ld l,(ix+005h)		;4def   ; Y
	ld h,(ix+006h)		;4df2   ; Y, byte alto
	ld e,(ix+007h)		;4df5   ; X
	ld d,(ix+008h)		;4df8   ; X, byte alto
	call pon_sus_datos		;4dfb   ; tipo, lo que suelta, Y y X
	push ix		;4dfe   ; IX pasa a HL
	pop hl			;4e00   ; y ya esta en HL
	ld (iy+00dh),l		;4e01   ; guarda quien lo solto, o su sitio en la lista
	ld (iy+00eh),h		;4e04   ; guarda quien lo solto, byte alto
	res 6,(ix+000h)		;4e07   ; quita el bit 6: marcas en la lista
mira_la_lista_3:
	ld bc,00009h		;4e0b   ; 9: para sumarlo
	add ix,bc		;4e0e   ; IX, 9 mas: a lo que sigue
	jr mira_la_lista_1		;4e10   ; atras, a 0x4DBA: marcas en la lista
a_la_vista_en_la_lista:		; Acarreo si el de la lista cae cerca
	exx			;4e12   ; cambia al otro juego de registros: alto
	ld b,(ix+001h)		;4e13   ; alto
	ld c,(ix+002h)		;4e16   ; ancho
	exx			;4e19   ; vuelve a los de antes: X
	ld l,(ix+007h)		;4e1a   ; X
	ld h,(ix+008h)		;4e1d   ; X, byte alto
	ld e,(ix+005h)		;4e20   ; Y
	ld d,(ix+006h)		;4e23   ; Y, byte alto
	jp cae_cerca		;4e26   ; lo mismo, con esos margenes
hueco_y_a_cero:		; Una ficha libre, limpia
	call busca_hueco_2		;4e29   ; un hueco entre las ultimas fichas
	ret c			;4e2c   ; sale de hueco_y_a_cero si busca_hueco_2 vuelve con C
	call tamano_a_bc		;4e2d   ; lo mismo, en BC
	or a			;4e30   ; sin acarreo; Z si A es cero
	ret			;4e31   ; fin de hueco_y_a_cero
pon_la_lista:		; Los de la lista IX, en las fichas o en la reserva
	ld de,00018h		;4e32   ; lo que se multiplica: 0x0018
	call multiplica		;4e35   ; HL = A x DE
	ex de,hl			;4e38   ; HL pasa a DE: HL = A x DE
	ld iy,09016h		;4e39   ; la ficha del heroe
	add iy,de		;4e3d   ; IY, 24 mas: a lo que sigue
	ld ix,(04098h)		;4e3f   ; la lista de fichas que se esta poniendo
	ld hl,(0409ah)		;4e43   ; la lista de las que esperan
pon_uno_de_la_lista:		; Hasta el 0xFF
	ld a,(ix+000h)		;4e46   ; tipo, o 0xFF
	cp 0ffh		;4e49   ; es 0xFF? (tipo,)
	jr nz,pon_uno_de_la_lista_1		;4e4b   ; no: adelante, a 0x4E4F: A la ficha ya, o a esperar en la lista
	ld (hl),a			;4e4d   ; lo guarda en la lista de las que esperan
	ret			;4e4e   ; fin de pon_uno_de_la_lista
pon_uno_de_la_lista_1:
	push hl			;4e4f   ; guarda HL mientras llama a donde_ira y rellena_la_ficha
	push iy		;4e50   ; guarda IY mientras llama a donde_ira
	call donde_ira		;4e52   ; A la ficha ya, o a esperar en la lista
	pop iy		;4e55   ; IY otra vez: tipo, vida y sitio
	push af			;4e57   ; guarda A y banderas mientras llama a rellena_la_ficha
	call nc,rellena_la_ficha		;4e58   ; tipo, vida y sitio
	pop af			;4e5b   ; A y banderas otra vez, como en 0x4E57
	pop hl			;4e5c   ; HL otra vez, como en 0x4E4F
	cp 0ffh		;4e5d   ; es 0xFF?
	jr z,pon_uno_de_la_lista_3		;4e5f   ; si: adelante, a 0x4E6D
	bit 6,a		;4e61   ; bit 6 de A?
	jr z,pon_uno_de_la_lista_2		;4e63   ; no: adelante, a 0x4E6A: recuerda de que lista ha salido
	call deja_en_la_lista		;4e65   ; para cuando entre en la ventana
	jr pon_uno_de_la_lista_3		;4e68   ; adelante, a 0x4E6D
pon_uno_de_la_lista_2:
	call apunta_su_sitio		;4e6a   ; recuerda de que lista ha salido
pon_uno_de_la_lista_3:
	ld de,00006h		;4e6d   ; 6: para sumarlo
	add ix,de		;4e70   ; IX, 6 mas: a lo que sigue
	jr pon_uno_de_la_lista		;4e72   ; hasta el 0xFF
donde_ira:		; A la ficha ya, o a esperar en la lista
	ld l,a			;4e74   ; tipo para datos_de_tipo_l
	call datos_de_tipo_l		;4e75   ; lo mismo, del tipo L
	cp 0ffh		;4e78   ; es 0xFF? (lo mismo, del tipo L)
	ret z			;4e7a   ; sale de donde_ira si es igual (lo mismo, del tipo L)
	exx			;4e7b   ; cambia al otro juego de registros: margen a lo ancho
	ld b,a			;4e7c
	ld c,(iy+001h)		;4e7d   ; margen a lo ancho
	exx			;4e80   ; vuelve a los de antes: Y donde nace
	ld e,(ix+002h)		;4e81   ; Y donde nace
	ld d,(ix+003h)		;4e84   ; Y, byte alto
	ld l,(ix+004h)		;4e87   ; X donde nace
	ld h,(ix+005h)		;4e8a   ; X, byte alto
	call cae_cerca		;4e8d   ; lo mismo, con esos margenes
	ld a,000h		;4e90
	ret nc			;4e92   ; sale de donde_ira si no hay acarreo: lo mismo, con esos margenes
	ld a,040h		;4e93
	ret			;4e95   ; fin de donde_ira
rellena_la_ficha:		; Tipo, vida y sitio
	ld de,00018h		;4e96   ; 24: para sumarlo
rellena_la_ficha_1:
	bit 7,(iy+000h)		;4e99   ; en uso?
	jr z,rellena_la_ficha_2		;4e9d   ; no: adelante, a 0x4EA3: tipo,
	add iy,de		;4e9f   ; IY, 24 mas: a lo que sigue
	jr rellena_la_ficha_1		;4ea1   ; atras, a 0x4E99: en uso
rellena_la_ficha_2:
	ld a,(ix+000h)		;4ea3   ; tipo, o 0xFF
	ld c,(ix+001h)		;4ea6   ; lo que suelta
	ld l,(ix+002h)		;4ea9   ; Y donde nace
	ld h,(ix+003h)		;4eac   ; Y, byte alto
	ld e,(ix+004h)		;4eaf   ; X donde nace
	ld d,(ix+005h)		;4eb2   ; X, byte alto
pon_sus_datos:		; Tipo, lo que suelta, Y y X
	ld (iy+005h),a		;4eb5   ; guarda tipo
	ld (iy+011h),c		;4eb8   ; guarda lo que suelta y cuantos quedan
	ld (iy+007h),l		;4ebb   ; guarda Y
	ld (iy+008h),h		;4ebe   ; guarda Y, byte alto
	ld (iy+009h),e		;4ec1   ; guarda X
	ld (iy+00ah),d		;4ec4   ; guarda X, byte alto
	set 7,(iy+000h)		;4ec7   ; pone la marca: en uso
	ret			;4ecb   ; fin de pon_sus_datos
anima_marcha_atras:		; A, la postura siguiente, negada
	ld c,000h		;4ecc
	call anima_y_anda		;4ece   ; la postura siguiente, con lo que dura cada una
	neg		;4ed1   ; A, con el signo cambiado
	neg		;4ed3   ; A, con el signo cambiado
	ret			;4ed5   ; fin de anima_marcha_atras
salta_con_curva:		; Sube por su curva y cae al suelo
	bit 3,(ix+001h)		;4ed6   ; ya ha empezado?
	jr nz,salta_con_curva_1		;4eda   ; si: adelante, a 0x4EE7: su primera cuenta
	set 3,(ix+001h)		;4edc   ; pone la marca: ya ha empezado
	ld (ix+00fh),c		;4ee0   ; guarda su primera cuenta
	ld (ix+010h),000h		;4ee3   ; su segunda cuenta, a cero
salta_con_curva_1:
	ld a,(ix+00fh)		;4ee7   ; su primera cuenta
	or a			;4eea   ; su primera cuenta: es cero?
	jr z,salta_con_curva_2		;4eeb   ; si: adelante, a 0x4EF6: dos posturas mas alla si mira a la izquierda
	cp (ix+010h)		;4eed   ; su segunda cuenta
	jr nz,salta_con_curva_3		;4ef0   ; no: adelante, a 0x4F13: dos posturas mas alla si mira a la izquierda
	ld (ix+00fh),000h		;4ef2   ; su primera cuenta, a cero
salta_con_curva_2:
	ld c,004h		;4ef6   ; desde que postura: 4
	call elige_lado		;4ef8   ; dos posturas mas alla si mira a la izquierda
	ret nc			;4efb   ; sale de salta_con_curva si elige_lado vuelve con NC
	ld a,(iy+009h)		;4efc   ; lo que baja, o sube
	ld (ix+00ch),a		;4eff   ; guarda velocidad en Y
	ld a,(iy+00ah)		;4f02   ; lo que avanza
	call avanza_mirando		;4f05   ; hacia el lado al que mira
	call mira_losetas		;4f08   ; con que ha topado, en los bits altos de +1
	bit 6,(ix+001h)		;4f0b   ; pisa suelo?
	jr nz,salta_con_curva_6		;4f0f   ; si: adelante, a 0x4F42: quita la marca: ya ha empezado
	or a			;4f11   ; sin acarreo; Z si A es cero
	ret			;4f12   ; fin de salta_con_curva
salta_con_curva_3:
	ld c,000h		;4f13   ; desde que postura: 0
	call elige_lado		;4f15   ; dos posturas mas alla si mira a la izquierda
	ret nc			;4f18   ; sale de salta_con_curva si elige_lado vuelve con NC
	ld a,(iy+009h)		;4f19   ; lo que baja, o sube
	neg		;4f1c   ; lo que baja, o sube, con el signo cambiado
	ld (ix+00ch),a		;4f1e   ; guarda velocidad en Y
	ld a,(iy+00ah)		;4f21   ; lo que avanza
	call avanza_mirando		;4f24   ; hacia el lado al que mira
	call mira_losetas		;4f27   ; con que ha topado, en los bits altos de +1
	ld a,0a0h		;4f2a
	bit 2,(ix+001h)		;4f2c   ; mira a la izquierda?
	jr z,salta_con_curva_4		;4f30   ; no: adelante, a 0x4F34: marcas de lado
	ld a,090h		;4f32
salta_con_curva_4:
	and (ix+001h)		;4f34   ; marcas de lado
	jr z,salta_con_curva_5		;4f37   ; si: adelante, a 0x4F3D: su segunda cuenta, uno mas
	ld (ix+00fh),000h		;4f39   ; su primera cuenta, a cero
salta_con_curva_5:
	inc (ix+010h)		;4f3d   ; su segunda cuenta, uno mas
	or a			;4f40   ; sin acarreo; Z si A es cero
	ret			;4f41   ; fin de salta_con_curva
salta_con_curva_6:
	res 3,(ix+001h)		;4f42   ; quita la marca: ya ha empezado
	scf			;4f46   ; acarreo: salta_con_curva dice que no
	ret			;4f47   ; sale con acarreo de salta_con_curva
anda_hasta_el_borde:		; Y cae si se acaba el suelo
	bit 6,(ix+001h)		;4f48   ; pisa suelo?
	jr nz,anda_hasta_el_borde_1		;4f4c   ; si: adelante, a 0x4F66: dos posturas mas alla si mira a la izquierda
	ld c,004h		;4f4e   ; desde que postura: 4
	call elige_lado		;4f50   ; dos posturas mas alla si mira a la izquierda
	ret nc			;4f53   ; sale de anda_hasta_el_borde si elige_lado vuelve con NC
	ld a,(iy+009h)		;4f54   ; lo que baja, o sube
	ld (ix+00ch),a		;4f57   ; guarda velocidad en Y
	ld (ix+00bh),000h		;4f5a   ; velocidad en X, a cero
	call suma_velocidad		;4f5e   ; la velocidad, a la posicion
	call mira_losetas		;4f61   ; con que ha topado, en los bits altos de +1
	or a			;4f64   ; sin acarreo; Z si A es cero
	ret			;4f65   ; fin de anda_hasta_el_borde
anda_hasta_el_borde_1:
	ld c,000h		;4f66   ; desde que postura: 0
	call elige_lado		;4f68   ; dos posturas mas alla si mira a la izquierda
	ret nc			;4f6b   ; sale de anda_hasta_el_borde si elige_lado vuelve con NC
	dec (ix+010h)		;4f6c   ; su segunda cuenta, uno menos
	ld (ix+00ch),000h		;4f6f   ; velocidad en Y, a cero
	ld a,(iy+00ah)		;4f73   ; lo que avanza
	call avanza_mirando		;4f76   ; hacia el lado al que mira
	call mira_losetas		;4f79   ; con que ha topado, en los bits altos de +1
	ld a,(ix+001h)		;4f7c   ; marcas de lado
	and 030h		;4f7f   ; marcas de lado: solo los bits de 0x30
	ret z			;4f81   ; sale de anda_hasta_el_borde si es cero: marcas de lado
	scf			;4f82   ; acarreo: anda_hasta_el_borde dice que no
	ret			;4f83   ; sale con acarreo de anda_hasta_el_borde
anima_quieto:		; Solo la postura
	ld c,000h		;4f84   ; desde que postura: 0
	jp elige_lado		;4f86   ; dos posturas mas alla si mira a la izquierda
mueve_por_tramos:		; Una lista de tramos: cuanto dura y hacia donde
	ld e,000h		;4f89
	jr mueve_por_tramos_animado_1		;4f8b   ; adelante, a 0x4F95: su primera cuenta
mueve_por_tramos_animado:		; Lo mismo, cambiando de postura
	ld c,000h		;4f8d   ; desde que postura: 0
	call elige_lado		;4f8f   ; dos posturas mas alla si mira a la izquierda
	ret nc			;4f92   ; sale de mueve_por_tramos_animado si elige_lado vuelve con NC
	ld e,007h		;4f93
mueve_por_tramos_animado_1:
	ld a,(ix+00fh)		;4f95   ; su primera cuenta
	or a			;4f98   ; su primera cuenta: es cero?
	jr nz,mueve_por_tramos_animado_2		;4f99   ; no: adelante, a 0x4FA2: su primera cuenta, uno menos
	ld a,(ix+010h)		;4f9b   ; su segunda cuenta
	call tramo_siguiente		;4f9e   ; de la lista IY
	ret c			;4fa1   ; sale de mueve_por_tramos_animado si tramo_siguiente vuelve con C
mueve_por_tramos_animado_2:
	dec (ix+00fh)		;4fa2   ; su primera cuenta, uno menos
	call suma_velocidad		;4fa5   ; la velocidad, a la posicion
	call mira_losetas		;4fa8   ; con que ha topado, en los bits altos de +1
	ld a,001h		;4fab
	or a			;4fad   ; sin acarreo; Z si A es cero
	ret			;4fae   ; fin de mueve_por_tramos_animado
vuela_recto:		; Hasta que topa con algo
	ld c,000h		;4faf   ; desde que postura: 0
	call elige_lado		;4fb1   ; dos posturas mas alla si mira a la izquierda
	ret nc			;4fb4   ; sale de vuela_recto si elige_lado vuelve con NC
	ld a,(ix+00bh)		;4fb5   ; velocidad en X
	bit 7,a		;4fb8   ; bit 7 de velocidad en X?
	jr z,vuela_recto_1		;4fba   ; no: adelante, a 0x4FBE: hacia el lado al que mira
	neg		;4fbc   ; velocidad en X, con el signo cambiado
vuela_recto_1:
	call avanza_mirando		;4fbe   ; hacia el lado al que mira
	call mira_losetas		;4fc1   ; con que ha topado, en los bits altos de +1
	ld a,(ix+001h)		;4fc4   ; marcas de lado
	and 0f0h		;4fc7   ; marcas de lado: solo los bits de 0xF0
	ret z			;4fc9   ; sale de vuela_recto si es cero: marcas de lado
	scf			;4fca   ; acarreo: vuela_recto dice que no
	ret			;4fcb   ; sale con acarreo de vuela_recto
avanza_mirando:		; Hacia el lado al que mira
	bit 2,(ix+001h)		;4fcc   ; mira a la izquierda?
	jr z,avanza_mirando_1		;4fd0   ; no: adelante, a 0x4FD4: velocidad en X
	neg		;4fd2   ; A, con el signo cambiado
avanza_mirando_1:
	ld (ix+00bh),a		;4fd4   ; guarda velocidad en X
	jp suma_velocidad		;4fd7   ; la velocidad, a la posicion
tramo_siguiente:		; De la lista IY; acarreo si se ha acabado
	push iy		;4fda   ; guarda IY: hace falta para otra cosa (cada tramo son tres bytes)
	ld c,a			;4fdc
	add a,a			;4fdd   ; cada tramo son tres bytes
	add a,c			;4fde
	add a,e			;4fdf
	ld c,a			;4fe0
	ld b,000h		;4fe1
	add iy,bc		;4fe3   ; IY + BC
	ld a,(iy+000h)		;4fe5   ; cuanto dura el tramo, o 0xFF
	cp 0ffh		;4fe8   ; es 0xFF? (cuanto dura el tramo,)
	jr z,tramo_siguiente_2		;4fea   ; si: adelante, a 0x500A: su segunda cuenta, a cero
	ld (ix+00fh),a		;4fec   ; guarda su primera cuenta
	ld a,(iy+001h)		;4fef   ; velocidad en Y del tramo
	ld (ix+00ch),a		;4ff2   ; guarda velocidad en Y
	ld a,(iy+002h)		;4ff5   ; velocidad en X del tramo
	bit 2,(ix+001h)		;4ff8   ; mira a la izquierda?
	jr z,tramo_siguiente_1		;4ffc   ; no: adelante, a 0x5000: velocidad en X
	neg		;4ffe   ; velocidad en X del tramo, con el signo cambiado
tramo_siguiente_1:
	ld (ix+00bh),a		;5000   ; guarda velocidad en X
	inc (ix+010h)		;5003   ; su segunda cuenta, uno mas
	pop iy		;5006   ; IY otra vez, como en 0x4FDA
	or a			;5008   ; sin acarreo; Z si A es cero
	ret			;5009   ; fin de tramo_siguiente
tramo_siguiente_2:
	pop iy		;500a   ; saca IY, que se guardo antes de llegar aqui
	ld (ix+010h),000h		;500c   ; su segunda cuenta, a cero
	scf			;5010   ; acarreo: tramo_siguiente dice que no
	ret			;5011   ; sale con acarreo de tramo_siguiente
suelto_segun_velocidad:		; Elegiria lado por el signo de la velocidad; nadie la llama
	bit 7,(ix+00bh)		;5012   ; mira el bit 7: velocidad en X
	jr z,anima_y_anda		;5016   ; si: la postura siguiente, con lo que dura cada una
	jr elige_lado_1		;5018   ; adelante, a 0x5020: cuanto dura cada postura
elige_lado:		; Dos posturas mas alla si mira a la izquierda
	bit 2,(ix+001h)		;501a   ; mira a la izquierda?
	jr z,anima_y_anda		;501e   ; no: la postura siguiente, con lo que dura cada una
elige_lado_1:
	inc c			;5020   ; desde que postura: 0 + 1
	inc c			;5021   ; desde que postura: 0 + 1
anima_y_anda:		; La postura siguiente, con lo que dura cada una
	push iy		;5022   ; guarda IY mientras llama a mezcla_azar
	ld e,(iy+000h)		;5024   ; cuanto dura cada postura
	inc iy		;5027   ; IY al byte siguiente: cuanto dura cada postura
	ld b,000h		;5029   ; ultima postura: 0
	add iy,bc		;502b   ; IY + BC
	ld c,(iy+000h)		;502d   ; cuanto dura cada postura
	ld b,(iy+001h)		;5030   ; primera postura
	call mezcla_azar		;5033   ; la postura siguiente
	pop iy		;5036   ; IY otra vez, como en 0x5022
	ret			;5038   ; fin de anima_y_anda
suma_velocidad:		; La velocidad, a la posicion
	ld l,(ix+009h)		;5039   ; X
	ld h,(ix+00ah)		;503c   ; X, byte alto
	ld (08c68h),hl		;503f   ; guarda su X, antes de moverse
	ld l,(ix+007h)		;5042   ; Y
	ld h,(ix+008h)		;5045   ; Y, byte alto
	ld (08c6ah),hl		;5048   ; guarda su Y, antes de moverse
	ld c,(ix+00ch)		;504b   ; velocidad en Y
	call extiende_c		;504e   ; B, el signo de C
	add hl,bc			;5051   ; HL + BC
	ld (ix+007h),l		;5052   ; guarda Y
	ld (ix+008h),h		;5055   ; guarda Y, byte alto
	ld hl,(08c68h)		;5058   ; su X, antes de moverse
	ld c,(ix+00bh)		;505b   ; velocidad en X
	call extiende_c		;505e   ; B, el signo de C
	add hl,bc			;5061   ; HL + BC
	ld (ix+009h),l		;5062   ; guarda X
	ld (ix+00ah),h		;5065   ; guarda X, byte alto
	ret			;5068   ; fin de suma_velocidad
mueve_a_todos:		; Recorre las fichas y llama a la rutina de cada una
	ld ix,09016h		;5069   ; la ficha del heroe
mueve_uno_a_uno:		; Hasta el 0xFF del final
	ld a,(ix+000h)		;506d   ; marcas de la ficha
	cp 0ffh		;5070   ; es 0xFF? (marcas de la ficha)
	ret z			;5072   ; sale de mueve_uno_a_uno si es igual (marcas de la ficha)
	bit 7,a		;5073   ; en uso?
	jr z,mueve_uno_a_uno_1		;5075   ; no: adelante, a 0x5088
	push ix		;5077   ; guarda IX mientras llama a mueve_a_uno
	call mueve_a_uno		;5079   ; su rutina, y despues la de su estado
	pop ix		;507c   ; IX otra vez: se deja a medias la vuelta por las fichas
	ld hl,08c65h		;507e   ; se deja a medias la vuelta por las fichas
	bit 7,(hl)		;5081   ; bit 7 de se deja a medias la vuelta por las fichas?
	jr z,mueve_uno_a_uno_1		;5083   ; no: adelante, a 0x5088
	ld (hl),000h		;5085   ; 0, en se deja a medias la vuelta por las fichas
	ret			;5087   ; fin de mueve_uno_a_uno
mueve_uno_a_uno_1:
	ld de,00018h		;5088   ; 24: para sumarlo
	add ix,de		;508b   ; IX, 24 mas: a lo que sigue
	jr mueve_uno_a_uno		;508d   ; hasta el 0xFF del final
suelto_solo_el_estado:		; Llamaria solo a la rutina del estado; nadie la llama
	call datos_del_tipo		;508f   ; IY, los ocho bytes de su tipo
	inc iy		;5092   ; IY al byte siguiente: estado
	inc iy		;5094   ; IY al byte siguiente: estado
	ld a,(ix+002h)		;5096   ; estado
	jp mueve_a_uno_3		;5099   ; adelante, a 0x50D0: sus estados
mueve_a_uno:		; Su rutina, y despues la de su estado
	call datos_del_tipo		;509c   ; IY, los ocho bytes de su tipo
	cp 0ffh		;509f   ; es 0xFF? (IY, los ocho bytes de su tipo)
	jr z,mueve_a_uno_2		;50a1   ; si: adelante, a 0x50B7: estado
	or a			;50a3   ; A es cero?
	jr nz,mueve_a_uno_1		;50a4   ; no: adelante, a 0x50AF: acarreo si cae cerca de la ventana
	bit 6,(ix+000h)		;50a6   ; no se ve en la ventana?
	jr z,mueve_a_uno_2		;50aa   ; no: adelante, a 0x50B7: estado
	jp sale_de_la_ventana		;50ac   ; quita la ficha y guarda donde se ha quedado
mueve_a_uno_1:
	call esta_a_la_vista		;50af   ; acarreo si cae cerca de la ventana
	jr nc,mueve_a_uno_2		;50b2   ; no: adelante, a 0x50B7: estado
	jp sale_de_la_ventana		;50b4   ; quita la ficha y guarda donde se ha quedado
mueve_a_uno_2:
	ld a,(ix+002h)		;50b7   ; estado
	cp 0ffh		;50ba   ; es 0xFF? (estado)
	ret z			;50bc   ; sale de mueve_a_uno si es igual (estado)
	inc iy		;50bd   ; IY al byte siguiente: tipo
	inc iy		;50bf   ; IY al byte siguiente: tipo
	ld a,(ix+005h)		;50c1   ; tipo
	push af			;50c4   ; guarda A y banderas mientras llama a llama_a_su_rutina
	call llama_a_su_rutina		;50c5   ; salta a la de IY
	pop af			;50c8   ; A y banderas otra vez: tipo
	cp (ix+005h)		;50c9   ; tipo
	ret nz			;50cc   ; sale de mueve_a_uno si no es igual (tipo)
	ld a,(ix+002h)		;50cd   ; estado
mueve_a_uno_3:
	ld e,(iy+002h)		;50d0   ; sus estados
	ld d,(iy+003h)		;50d3   ; sus estados, byte alto
	ld l,a			;50d6   ; estado, a L
	ld h,000h		;50d7   ; H a cero, para multiplicar solo L
	ld a,d			;50d9   ; DE es cero? (sus estados, byte alto)
	or e			;50da   ; cero si los dos bytes de DE lo son
	ret z			;50db   ; sale de mueve_a_uno si es cero
	add hl,hl			;50dc   ; x 2: sus estados, byte alto
	add hl,de			;50dd   ; HL + DE
	ld a,(hl)			;50de   ; lee el byte que toca
	inc hl			;50df   ; HL al byte siguiente, que es el que toca
	ld h,(hl)			;50e0
	ld l,a			;50e1
	push iy		;50e2   ; guarda IY mientras llama a salta_a_hl
	call salta_a_hl		;50e4   ; si no es cero
	pop iy		;50e7   ; IY otra vez, como en 0x50E2
	ret			;50e9   ; fin de mueve_a_uno
llama_a_su_rutina:		; Salta a la de IY
	push iy		;50ea   ; guarda IY mientras llama a salta_a_hl
	ld l,(iy+000h)		;50ec   ; la rutina del tipo
	ld h,(iy+001h)		;50ef   ; la rutina, byte alto
	call salta_a_hl		;50f2   ; si no es cero
	pop iy		;50f5   ; IY otra vez, como en 0x50EA
	ret			;50f7   ; fin de llama_a_su_rutina
salta_a_hl:		; Si no es cero
	ld a,l			;50f8
	or h			;50f9
	ret z			;50fa   ; sale de salta_a_hl si es cero
	jp (hl)			;50fb   ; salta a donde diga HL

; ----------------------------------------------------------------------
; DATOS tipos: Ocho bytes por tipo: margenes, rutina, estados y posturas
;   0x50fc..0x51f4  (248 bytes)
DATA_tipos:
	defb 0ffh,0ffh,0cah,07eh,0f4h,051h,04ch,052h,000h,000h,000h,000h,0fch,051h,06ch,052h	; 50fc  ...~.QLR.....QlR
	defb 0ffh,0ffh,0feh,074h,000h,000h,078h,052h,0ffh,0ffh,000h,000h,002h,052h,07eh,052h	; 510c  ...t..xR.....R~R
	defb 010h,010h,09dh,07dh,008h,052h,07eh,052h,040h,040h,0a8h,078h,000h,000h,06ch,052h	; 511c  ...}.R~R@@.x..lR
	defb 0ffh,0ffh,082h,07dh,00ch,052h,082h,052h,05ch,040h,02ah,079h,000h,000h,06ch,052h	; 512c  ...}.R.R\@*y..lR
	defb 0ffh,0ffh,0a1h,07dh,012h,052h,086h,052h,0ffh,0ffh,07ch,079h,000h,000h,08ah,052h	; 513c  ...}.R.R..|y...R
	defb 0ffh,0ffh,000h,000h,018h,052h,08eh,052h,080h,020h,0d8h,076h,000h,000h,09eh,052h	; 514c  .....R.R. .v...R
	defb 0ffh,0ffh,0e4h,07dh,01eh,052h,0a0h,052h,000h,000h,003h,07eh,028h,052h,0d8h,052h	; 515c  ...}.R.R...~(R.R
	defb 080h,020h,052h,076h,000h,000h,0dch,052h,0ffh,0ffh,0e4h,07dh,02ah,052h,0dch,052h	; 516c  . Rv...R...}*R.R
	defb 000h,000h,003h,07eh,028h,052h,0fch,052h,0ffh,0ffh,043h,07eh,02eh,052h,000h,053h	; 517c  ...~(R.R..C~.R.S
	defb 0ffh,0ffh,071h,07eh,034h,052h,004h,053h,0ffh,0ffh,010h,07eh,02eh,052h,008h,053h	; 518c  ..q~4R.S...~.R.S
	defb 080h,040h,066h,075h,000h,000h,00ch,053h,0ffh,0ffh,0d4h,07dh,038h,052h,00ch,053h	; 519c  .@fu...S...}8R.S
	defb 0ffh,0ffh,000h,000h,03ah,052h,014h,053h,000h,000h,0ffh,07dh,03eh,052h,016h,053h	; 51ac  ....:R.S...}>R.S
	defb 0ffh,0ffh,055h,074h,042h,052h,01eh,053h,0ffh,0ffh,02bh,07eh,04ah,052h,020h,053h	; 51bc  ..UtBR.S..+~JR S
	defb 0ffh,0ffh,020h,074h,000h,000h,022h,053h,0ffh,0ffh,043h,074h,000h,000h,02eh,053h	; 51cc  .. t.."S..Ct...S
	defb 040h,040h,0a2h,073h,000h,000h,030h,053h,008h,008h,003h,074h,000h,000h,08eh,052h	; 51dc  @@.s..0S...t...R
	defb 0ffh,0ffh,0fch,073h,000h,000h,032h,053h	; 51ec  ...s..2S

; ----------------------------------------------------------------------
; DATOS estados_0: Las rutinas de los estados del tipo 0
;   0x51f4..0x51fa  (6 bytes)
DATA_estados_0:
	defb 0cdh,07eh,074h,07fh,0c7h,07fh	; 51f4

; ----------------------------------------------------------------------
; DATOS postura_suelta: Un dibujo que no usa nadie
;   0x51fa..0x51fc  (2 bytes)
DATA_postura_suelta:
	defb 017h,080h	; 51fa

; ----------------------------------------------------------------------
; DATOS estados_1: Las rutinas de los estados del tipo 1
;   0x51fc..0x5202  (6 bytes)
DATA_estados_1:
	defb 019h,075h,03ah,075h,040h,075h	; 51fc

; ----------------------------------------------------------------------
; DATOS estados_3: Las rutinas de los estados del tipo 3
;   0x5202..0x5208  (6 bytes)
DATA_estados_3:
	defb 065h,075h,065h,075h,065h,075h	; 5202

; ----------------------------------------------------------------------
; DATOS estados_4: Las rutinas de los estados del tipo 4
;   0x5208..0x520c  (4 bytes)
DATA_estados_4:
	defb 015h,078h,02fh,078h	; 5208

; ----------------------------------------------------------------------
; DATOS estados_6: Las rutinas de los estados del tipo 6
;   0x520c..0x5212  (6 bytes)
DATA_estados_6:
	defb 0cbh,078h,0dfh,078h,001h,079h	; 520c

; ----------------------------------------------------------------------
; DATOS estados_8: Las rutinas de los estados del tipo 8
;   0x5212..0x5218  (6 bytes)
DATA_estados_8:
	defb 040h,079h,05fh,079h,069h,079h	; 5212

; ----------------------------------------------------------------------
; DATOS estados_10: Las rutinas de los estados del tipo 10
;   0x5218..0x521e  (6 bytes)
DATA_estados_10:
	defb 0a7h,079h,007h,07ah,014h,07ah	; 5218

; ----------------------------------------------------------------------
; DATOS estados_12: Las rutinas de los estados del tipo 12
;   0x521e..0x5228  (10 bytes)
DATA_estados_12:
	defb 02eh,077h,05fh,077h,07ah,077h,08ch,077h,0aah,077h	; 521e  .w_wzw.w.w

; ----------------------------------------------------------------------
; DATOS estados_13: Las rutinas de los estados del tipo 13
;   0x5228..0x522a  (2 bytes)
DATA_estados_13:
	defb 008h,078h	; 5228

; ----------------------------------------------------------------------
; DATOS estados_15: Las rutinas de los estados del tipo 15
;   0x522a..0x522e  (4 bytes)
DATA_estados_15:
	defb 079h,076h,0adh,076h	; 522a

; ----------------------------------------------------------------------
; DATOS estados_17: Las rutinas de los estados del tipo 17
;   0x522e..0x5234  (6 bytes)
DATA_estados_17:
	defb 03dh,07ah,0abh,07ah,05bh,07ah	; 522e

; ----------------------------------------------------------------------
; DATOS estados_18: Las rutinas de los estados del tipo 18
;   0x5234..0x5238  (4 bytes)
DATA_estados_18:
	defb 06dh,07ah,081h,07ah	; 5234

; ----------------------------------------------------------------------
; DATOS estados_21: Las rutinas de los estados del tipo 21
;   0x5238..0x523a  (2 bytes)
DATA_estados_21:
	defb 09bh,075h	; 5238

; ----------------------------------------------------------------------
; DATOS estados_22: Las rutinas de los estados del tipo 22
;   0x523a..0x523e  (4 bytes)
DATA_estados_22:
	defb 0c7h,075h,0d6h,075h	; 523a

; ----------------------------------------------------------------------
; DATOS estados_23: Las rutinas de los estados del tipo 23
;   0x523e..0x5242  (4 bytes)
DATA_estados_23:
	defb 01fh,076h,031h,076h	; 523e

; ----------------------------------------------------------------------
; DATOS estados_24: Las rutinas de los estados del tipo 24
;   0x5242..0x524a  (8 bytes)
DATA_estados_24:
	defb 05eh,074h,08ch,074h,0b9h,074h,0ech,074h	; 5242  ^t.t.t.t

; ----------------------------------------------------------------------
; DATOS estados_25: Las rutinas de los estados del tipo 25
;   0x524a..0x524c  (2 bytes)
DATA_estados_25:
	defb 035h,07ah	; 524a

; ----------------------------------------------------------------------
; DATOS posturas_0: Los dibujos del tipo 0
;   0x524c..0x526c  (32 bytes)
DATA_posturas_0:
	defb 075h,024h,0b7h,025h,0f9h,026h,0b7h,025h,075h,0a4h,0b7h,0a5h,0f9h,0a6h,0b7h,0a5h	; 524c  u$.%.&.%u.......
	defb 077h,002h,081h,02bh,077h,082h,081h,0abh,07fh,002h,07fh,082h,087h,002h,087h,082h	; 525c  w..+w...........

; ----------------------------------------------------------------------
; DATOS posturas_1: Los dibujos del tipo 1
;   0x526c..0x5278  (12 bytes)
DATA_posturas_1:
	defb 035h,021h,035h,0a1h,057h,021h,057h,0a1h,089h,021h,089h,0a1h	; 526c  5!5.W!W..!..

; ----------------------------------------------------------------------
; DATOS posturas_2: Los dibujos del tipo 2
;   0x5278..0x527e  (6 bytes)
DATA_posturas_2:
	defb 08fh,002h,09ch,002h,0a9h,002h	; 5278

; ----------------------------------------------------------------------
; DATOS posturas_3: Los dibujos del tipo 3
;   0x527e..0x5282  (4 bytes)
DATA_posturas_3:
	defb 0b6h,002h,0bbh,002h	; 527e

; ----------------------------------------------------------------------
; DATOS posturas_6: Los dibujos del tipo 6
;   0x5282..0x5286  (4 bytes)
DATA_posturas_6:
	defb 0c0h,002h,0c5h,002h	; 5282

; ----------------------------------------------------------------------
; DATOS posturas_8: Los dibujos del tipo 8
;   0x5286..0x528a  (4 bytes)
DATA_posturas_8:
	defb 0cfh,002h,0d4h,002h	; 5286

; ----------------------------------------------------------------------
; DATOS posturas_9: Los dibujos del tipo 9
;   0x528a..0x528e  (4 bytes)
DATA_posturas_9:
	defb 0f1h,015h,0f1h,095h	; 528a

; ----------------------------------------------------------------------
; DATOS posturas_10: Los dibujos del tipo 10
;   0x528e..0x529e  (16 bytes)
DATA_posturas_10:
	defb 0d9h,002h,0deh,002h,0e3h,002h,0deh,002h,0d9h,002h,025h,023h,095h,023h,005h,024h	; 528e  ..........%#.#.$

; ----------------------------------------------------------------------
; DATOS posturas_11: Los dibujos del tipo 11
;   0x529e..0x52a0  (2 bytes)
DATA_posturas_11:
	defb 04dh,009h	; 529e

; ----------------------------------------------------------------------
; DATOS posturas_12: Los dibujos del tipo 12
;   0x52a0..0x52d0  (48 bytes)
DATA_posturas_12:
	defb 0e8h,002h,0f0h,002h,0fdh,002h,00ah,003h,0e8h,082h,0f0h,082h,0fdh,082h,00ah,083h	; 52a0  ................
	defb 01ch,003h,00ah,003h,01ch,083h,00ah,083h,0fdh,002h,0f0h,002h,0e8h,002h,0fdh,082h	; 52b0  ................
	defb 0f0h,082h,0e8h,082h,073h,003h,085h,003h,073h,083h,085h,083h,02eh,003h,045h,003h	; 52c0  ....s...s.....E.

; ----------------------------------------------------------------------
; DATOS posturas_de_mas: Cuatro posturas mas, que no usa nadie
;   0x52d0..0x52d8  (8 bytes)
DATA_posturas_de_mas:
	defb 05ch,003h,02eh,083h,045h,083h,05ch,083h	; 52d0  \...E.\.

; ----------------------------------------------------------------------
; DATOS posturas_13: Los dibujos del tipo 13
;   0x52d8..0x52dc  (4 bytes)
DATA_posturas_13:
	defb 02bh,009h,02bh,089h	; 52d8

; ----------------------------------------------------------------------
; DATOS posturas_14: Los dibujos del tipo 14
;   0x52dc..0x52fc  (32 bytes)
DATA_posturas_14:
	defb 097h,003h,0a9h,003h,0bbh,003h,0a9h,003h,097h,083h,0a9h,083h,0bbh,083h,0a9h,083h	; 52dc  ................
	defb 0a9h,003h,0cdh,003h,0e4h,003h,0cdh,003h,0a9h,083h,0cdh,083h,0e4h,083h,0cdh,083h	; 52ec  ................

; ----------------------------------------------------------------------
; DATOS posturas_16: Los dibujos del tipo 16
;   0x52fc..0x5300  (4 bytes)
DATA_posturas_16:
	defb 0ebh,010h,0ebh,090h	; 52fc

; ----------------------------------------------------------------------
; DATOS posturas_17: Los dibujos del tipo 17
;   0x5300..0x5304  (4 bytes)
DATA_posturas_17:
	defb 0a1h,022h,01dh,022h	; 5300

; ----------------------------------------------------------------------
; DATOS posturas_18: Los dibujos del tipo 18
;   0x5304..0x5308  (4 bytes)
DATA_posturas_18:
	defb 0cah,002h,0cah,082h	; 5304

; ----------------------------------------------------------------------
; DATOS posturas_19: Los dibujos del tipo 19
;   0x5308..0x530c  (4 bytes)
DATA_posturas_19:
	defb 05fh,022h,01dh,022h	; 5308

; ----------------------------------------------------------------------
; DATOS posturas_20: Los dibujos del tipo 20
;   0x530c..0x5314  (8 bytes)
DATA_posturas_20:
	defb 024h,004h,012h,004h,000h,004h,012h,004h	; 530c  $.......

; ----------------------------------------------------------------------
; DATOS posturas_22: Los dibujos del tipo 22
;   0x5314..0x5316  (2 bytes)
DATA_posturas_22:
	defb 036h,004h	; 5314

; ----------------------------------------------------------------------
; DATOS posturas_23: Los dibujos del tipo 23
;   0x5316..0x531e  (8 bytes)
DATA_posturas_23:
	defb 053h,012h,03bh,004h,043h,004h,03bh,004h	; 5316  S.;.C.;.

; ----------------------------------------------------------------------
; DATOS posturas_24: Los dibujos del tipo 24
;   0x531e..0x5320  (2 bytes)
DATA_posturas_24:
	defb 04bh,004h	; 531e

; ----------------------------------------------------------------------
; DATOS posturas_25: Los dibujos del tipo 25
;   0x5320..0x5322  (2 bytes)
DATA_posturas_25:
	defb 0e3h,022h	; 5320

; ----------------------------------------------------------------------
; DATOS posturas_26: Los dibujos del tipo 26
;   0x5322..0x532e  (12 bytes)
DATA_posturas_26:
	defb 0d9h,002h,0deh,002h,0e3h,002h,0deh,002h,0d9h,002h,08ah,004h	; 5322  ............

; ----------------------------------------------------------------------
; DATOS posturas_27: Los dibujos del tipo 27
;   0x532e..0x5330  (2 bytes)
DATA_posturas_27:
	defb 05ah,004h	; 532e

; ----------------------------------------------------------------------
; DATOS posturas_28: Los dibujos del tipo 28
;   0x5330..0x5332  (2 bytes)
DATA_posturas_28:
	defb 0c3h,02ch	; 5330

; ----------------------------------------------------------------------
; DATOS posturas_30: Los dibujos del tipo 30
;   0x5332..0x5334  (2 bytes)
DATA_posturas_30:
	defb 09bh,004h	; 5332

; ----------------------------------------------------------------------
; DATOS colores_de_cada_tipo: El color de cada tipo de ficha; 0, el de la zona
;   0x5334..0x5353  (31 bytes)
DATA_colores_de_cada_tipo:
	defb 000h,000h,000h,000h,020h,000h,000h,000h,0a0h,0a0h,000h,000h,000h,020h,000h,000h	; 5334  .... ........ ..
	defb 000h,070h,060h,070h,000h,000h,000h,000h,070h,070h,000h,070h,000h,000h,000h	; 5344  .p`p....pp.p...

; ----------------------------------------------------------------------
; DATOS teclas: Fila, tecla y mando, de tres en tres: parar, abandonar,
;   direcciones y disparo
;   0x5353..0x537b  (40 bytes)
DATA_teclas:
	defb 00dh,020h,007h,080h,010h,007h,040h,080h,007h,020h,008h,007h,020h,001h,008h,010h	; 5353  . ....@.. .. ...
	defb 020h,004h,008h,010h,004h,004h,040h,002h,002h,040h,004h,001h,080h,008h,008h,010h	; 5363   .....@..@......
	defb 008h,004h,040h,008h,002h,020h,008h,001h	; 5373  ..@.. ..

; ----------------------------------------------------------------------
; DATOS medidas: Alto y ancho de cada tipo, para los choques
;   0x537b..0x53b9  (62 bytes)
DATA_medidas:
	defb 028h,018h,008h,010h,010h,018h,000h,000h,018h,020h,018h,010h,010h,030h,000h,000h	; 537b  (........ ...0..
	defb 050h,028h,018h,018h,000h,000h,000h,000h,030h,018h,008h,010h,000h,000h,028h,028h	; 538b  P(......0.....((
	defb 010h,018h,010h,018h,010h,060h,010h,018h,000h,000h,018h,050h,000h,000h,018h,018h	; 539b  .....`.....P....
	defb 000h,000h,010h,018h,000h,000h,000h,000h,020h,018h,010h,010h,000h,000h	; 53ab  ........ .....

; ----------------------------------------------------------------------
; DATOS orden_de_cada_tipo: Lo que se suma a la Y de los pies de cada tipo:
;   quien tapa a quien
;   0x53b9..0x53d8  (31 bytes)
DATA_orden_de_cada_tipo:
	defb 005h,004h,004h,0ffh,032h,000h,064h,0ffh,000h,004h,000h,0ffh,064h,0ffh,000h,064h	; 53b9  ....2.d.....d..d
	defb 0ffh,001h,004h,001h,000h,064h,0ffh,0ffh,000h,001h,000h,0ffh,0ffh,0ffh,000h	; 53c9  .....d.........

; ----------------------------------------------------------------------
; DATOS zonas: Tres bytes por zona: la lista de fichas y un dato que nadie
;   mira
;   0x53d8..0x53e7  (15 bytes)
DATA_zonas:
	defb 007h,054h,000h,02ch,054h,001h,057h,054h,000h,082h,054h,001h,0b3h,054h,000h	; 53d8  .T.,T.WT..T..T.

; ----------------------------------------------------------------------
; DATOS fichas_53E7: 1 fichas: tipo, lo que suelta y cuantos salen, Y y X
;   0x53e7..0x53ee  (7 bytes)
DATA_fichas_53E7:
	defb 000h,000h,0e0h,000h,018h,000h,0ffh	; 53e7

; ----------------------------------------------------------------------
; DATOS fichas_53EE: 2 fichas: tipo, lo que suelta y cuantos salen, Y y X
;   0x53ee..0x53fb  (13 bytes)
DATA_fichas_53EE:
	defb 018h,000h,0cch,000h,074h,000h,01bh,000h,0ech,000h,084h,001h,0ffh	; 53ee  ....t........

; ----------------------------------------------------------------------
; DATOS quien_lleva_los_objetos: Las seis fichas que sueltan un objeto de los
;   seis
;   0x53fb..0x5407  (12 bytes)
DATA_quien_lleva_los_objetos:
	defb 019h,054h,02ch,054h,044h,054h,063h,054h,0b3h,054h,0c5h,054h	; 53fb  .T,TDTcT.T.T

; ----------------------------------------------------------------------
; DATOS fichas_5407: 6 fichas: tipo, lo que suelta y cuantos salen, Y y X
;   0x5407..0x542c  (37 bytes)
DATA_fichas_5407:
	defb 002h,000h,0f8h,000h,044h,000h,005h,006h,000h,001h,090h,001h,00bh,004h,000h,001h	; 5407  ....D...........
	defb 0b8h,001h,00bh,074h,000h,001h,0c8h,002h,00bh,056h,000h,001h,020h,004h,007h,008h	; 5417  ...t.....V.. ...
	defb 0f0h,000h,048h,005h,0ffh	; 5427

; ----------------------------------------------------------------------
; DATOS fichas_542C: 7 fichas: tipo, lo que suelta y cuantos salen, Y y X
;   0x542c..0x5457  (43 bytes)
DATA_fichas_542C:
	defb 00eh,072h,090h,000h,008h,008h,00eh,062h,0c8h,000h,0e0h,008h,004h,006h,018h,001h	; 542c  .r.....b........
	defb 088h,009h,014h,004h,098h,000h,0f0h,009h,00bh,072h,0b0h,000h,0a0h,00ah,00eh,002h	; 543c  .........r......
	defb 0c8h,000h,058h,00bh,014h,003h,0a0h,000h,040h,00ch,0ffh	; 544c  ..X.....@..

; ----------------------------------------------------------------------
; DATOS fichas_5457: 7 fichas: tipo, lo que suelta y cuantos salen, Y y X
;   0x5457..0x5482  (43 bytes)
DATA_fichas_5457:
	defb 005h,008h,000h,001h,0f8h,00ch,00eh,002h,0e8h,000h,090h,00dh,00eh,072h,0e8h,000h	; 5457  .............r..
	defb 068h,00eh,00eh,052h,0e8h,000h,0e0h,00eh,014h,002h,0b0h,000h,0b8h,00eh,014h,002h	; 5467  h..R............
	defb 0c0h,000h,0c0h,00dh,007h,008h,0f0h,000h,050h,00fh,0ffh	; 5477  ........P..

; ----------------------------------------------------------------------
; DATOS fichas_5482: 8 fichas: tipo, lo que suelta y cuantos salen, Y y X
;   0x5482..0x54b3  (49 bytes)
DATA_fichas_5482:
	defb 00bh,003h,0e0h,000h,0e0h,010h,00bh,003h,0e8h,000h,0f8h,011h,00eh,062h,098h,000h	; 5482  .............b..
	defb 0e8h,011h,004h,006h,018h,001h,0d8h,012h,014h,002h,098h,000h,0a0h,013h,014h,002h	; 5492  ................
	defb 098h,000h,050h,015h,00bh,063h,0e0h,000h,0c0h,013h,004h,006h,018h,001h,0b0h,014h	; 54a2  ..P..c..........
	defb 0ffh	; 54b2

; ----------------------------------------------------------------------
; DATOS fichas_54B3: 9 fichas: tipo, lo que suelta y cuantos salen, Y y X
;   0x54b3..0x54ea  (55 bytes)
DATA_fichas_54B3:
	defb 00bh,074h,0b0h,000h,098h,015h,00bh,004h,000h,001h,0f8h,016h,005h,006h,000h,001h	; 54b3  .t..............
	defb 088h,017h,00bh,073h,000h,001h,030h,018h,014h,002h,0b0h,000h,070h,018h,00eh,052h	; 54c3  ...s..0.....p..R
	defb 0e8h,000h,048h,019h,014h,004h,098h,000h,030h,019h,007h,00ah,0f0h,000h,048h,019h	; 54d3  ..H.....0.....H.
	defb 01ch,000h,0f0h,000h,090h,019h,0ffh	; 54e3

; ----------------------------------------------------------------------
; DATOS pasos_anda: Cuanto dura cada postura, y de cual a cual, mirando a cada
;   lado
;   0x54ea..0x54f5  (11 bytes)
DATA_pasos_anda:
	defb 000h,000h,003h,004h,007h,009h,009h,00bh,00bh,010h,008h	; 54ea  ...........

; ----------------------------------------------------------------------
; DATOS pasos_heroe_agachado: Cuanto dura cada postura, y de cual a cual,
;   mirando a cada lado
;   0x54f5..0x54f6  (1 bytes)
DATA_pasos_heroe_agachado:
	defb 000h	; 54f5

; ----------------------------------------------------------------------
; DATOS curva_de_salto: Lo que sube el heroe
;   0x54f6..0x54f8  (2 bytes)
DATA_curva_de_salto:
	defb 008h,008h	; 54f6

; ----------------------------------------------------------------------
; DATOS curva_de_salto_2: Lo que sube el heroe corriendo
;   0x54f8..0x54fa  (2 bytes)
DATA_curva_de_salto_2:
	defb 00ah,00ah	; 54f8

; ----------------------------------------------------------------------
; DATOS curva_de_salto_3: Las posturas del salto y lo que avanza
;   0x54fa..0x5505  (11 bytes)
DATA_curva_de_salto_3:
	defb 000h,009h,009h,00bh,00bh,009h,009h,00bh,00bh,010h,010h	; 54fa  ...........

; ----------------------------------------------------------------------
; DATOS pasos_dispara_de_pie: Cuanto dura cada postura, y de cual a cual,
;   mirando a cada lado
;   0x5505..0x550a  (5 bytes)
DATA_pasos_dispara_de_pie:
	defb 000h,00ch,00ch,00dh,00dh	; 5505

; ----------------------------------------------------------------------
; DATOS pasos_heroe_agachado_2: Cuanto dura cada postura, y de cual a cual,
;   mirando a cada lado
;   0x550a..0x550f  (5 bytes)
DATA_pasos_heroe_agachado_2:
	defb 000h,00eh,00eh,00fh,00fh	; 550a

; ----------------------------------------------------------------------
; DATOS suelta_pon_el_arma: Lo que suelta: Y, X, velocidad en Y y en X, tipo y
;   postura
;   0x550f..0x5515  (6 bytes)
DATA_suelta_pon_el_arma:
	defb 008h,00ch,0fch,014h,001h,000h	; 550f

; ----------------------------------------------------------------------
; DATOS suelta_pon_el_arma_2: Lo que suelta: Y, X, velocidad en Y y en X, tipo
;   y postura
;   0x5515..0x551b  (6 bytes)
DATA_suelta_pon_el_arma_2:
	defb 008h,0f8h,0fch,0ech,001h,000h	; 5515

; ----------------------------------------------------------------------
; DATOS pasos_arma_recta: Cuanto dura cada postura, y de cual a cual, mirando
;   a cada lado
;   0x551b..0x5520  (5 bytes)
DATA_pasos_arma_recta:
	defb 000h,000h,000h,001h,001h	; 551b

; ----------------------------------------------------------------------
; DATOS pasos_arma_por_arriba: Cuanto dura cada postura, y de cual a cual,
;   mirando a cada lado
;   0x5520..0x5525  (5 bytes)
DATA_pasos_arma_por_arriba:
	defb 000h,002h,002h,003h,003h	; 5520

; ----------------------------------------------------------------------
; DATOS pasos_arma_por_abajo: Cuanto dura cada postura, y de cual a cual,
;   mirando a cada lado
;   0x5525..0x552f  (10 bytes)
DATA_pasos_arma_por_abajo:
	defb 000h,004h,004h,005h,005h,000h,000h,002h,003h,005h	; 5525  ..........

; ----------------------------------------------------------------------
; DATOS pasos_el_final_del_heroe: Cuanto dura cada postura, y de cual a cual,
;   mirando a cada lado
;   0x552f..0x5534  (5 bytes)
DATA_pasos_el_final_del_heroe:
	defb 000h,000h,004h,000h,004h	; 552f

; ----------------------------------------------------------------------
; DATOS pasos_la_gota: Cuanto dura cada postura, y de cual a cual, mirando a
;   cada lado
;   0x5534..0x5537  (3 bytes)
DATA_pasos_la_gota:
	defb 000h,005h,007h	; 5534

; ----------------------------------------------------------------------
; DATOS tramos_nube_que_sube: Tramos: cuantas imagenes, velocidad en Y y en X
;   0x5537..0x553b  (4 bytes)
DATA_tramos_nube_que_sube:
	defb 014h,0f0h,0f0h,0ffh	; 5537

; ----------------------------------------------------------------------
; DATOS suelta_un_lobo: Lo que suelta: Y, X, velocidad en Y y en X, tipo y
;   postura
;   0x553b..0x5541  (6 bytes)
DATA_suelta_un_lobo:
	defb 008h,008h,000h,000h,00ch,014h	; 553b

; ----------------------------------------------------------------------
; DATOS pasos_lobo_sale: Cuanto dura cada postura, y de cual a cual, mirando a
;   cada lado
;   0x5541..0x5546  (5 bytes)
DATA_pasos_lobo_sale:
	defb 000h,004h,007h,000h,003h	; 5541

; ----------------------------------------------------------------------
; DATOS pasos_lobo_se_mete: Cuanto dura cada postura, y de cual a cual,
;   mirando a cada lado
;   0x5546..0x554b  (5 bytes)
DATA_pasos_lobo_se_mete:
	defb 000h,00fh,011h,00ch,00eh	; 5546

; ----------------------------------------------------------------------
; DATOS pasos_lobo_mira: Cuanto dura cada postura, y de cual a cual, mirando a
;   cada lado
;   0x554b..0x5550  (5 bytes)
DATA_pasos_lobo_mira:
	defb 000h,00ah,00bh,008h,009h	; 554b

; ----------------------------------------------------------------------
; DATOS pasos_lobo_salta: Cuanto dura cada postura, y de cual a cual, mirando
;   a cada lado
;   0x5550..0x555b  (11 bytes)
DATA_pasos_lobo_salta:
	defb 000h,014h,014h,012h,012h,014h,014h,012h,012h,008h,008h	; 5550  ...........

; ----------------------------------------------------------------------
; DATOS pasos_lobo_en_el_suelo: Cuanto dura cada postura, y de cual a cual,
;   mirando a cada lado
;   0x555b..0x5560  (5 bytes)
DATA_pasos_lobo_en_el_suelo:
	defb 000h,019h,01bh,016h,018h	; 555b

; ----------------------------------------------------------------------
; DATOS suelta_un_orangutan: Lo que suelta: Y, X, velocidad en Y y en X, tipo
;   y postura
;   0x5560..0x5566  (6 bytes)
DATA_suelta_un_orangutan:
	defb 000h,000h,000h,000h,00fh,000h	; 5560

; ----------------------------------------------------------------------
; DATOS pasos_orangutan_anda: Cuanto dura cada postura, y de cual a cual,
;   mirando a cada lado
;   0x5566..0x5571  (11 bytes)
DATA_pasos_orangutan_anda:
	defb 000h,004h,007h,000h,003h,004h,007h,000h,003h,008h,008h	; 5566  ...........

; ----------------------------------------------------------------------
; DATOS pasos_orangutan_tira: Cuanto dura cada postura, y de cual a cual,
;   mirando a cada lado
;   0x5571..0x5576  (5 bytes)
DATA_pasos_orangutan_tira:
	defb 000h,00ch,00eh,008h,00ah	; 5571

; ----------------------------------------------------------------------
; DATOS suelta_tira_una_piedra: Lo que suelta: Y, X, velocidad en Y y en X,
;   tipo y postura
;   0x5576..0x557c  (6 bytes)
DATA_suelta_tira_una_piedra:
	defb 008h,000h,000h,010h,00dh,000h	; 5576

; ----------------------------------------------------------------------
; DATOS suelta_orangutan_tira: Lo que suelta: Y, X, velocidad en Y y en X,
;   tipo y postura
;   0x557c..0x5582  (6 bytes)
DATA_suelta_orangutan_tira:
	defb 008h,030h,000h,010h,010h,001h	; 557c

; ----------------------------------------------------------------------
; DATOS suelta_orangutan_tira_2: Lo que suelta: Y, X, velocidad en Y y en X,
;   tipo y postura
;   0x5582..0x5588  (6 bytes)
DATA_suelta_orangutan_tira_2:
	defb 008h,0e8h,000h,010h,010h,000h	; 5582

; ----------------------------------------------------------------------
; DATOS pasos_piedra_o_pesa: Cuanto dura cada postura, y de cual a cual,
;   mirando a cada lado
;   0x5588..0x558d  (5 bytes)
DATA_pasos_piedra_o_pesa:
	defb 000h,001h,001h,000h,000h	; 5588

; ----------------------------------------------------------------------
; DATOS pasos_volador_persigue: Cuanto dura cada postura, y de cual a cual,
;   mirando a cada lado
;   0x558d..0x5590  (3 bytes)
DATA_pasos_volador_persigue:
	defb 000h,000h,001h	; 558d

; ----------------------------------------------------------------------
; DATOS cadena_volador_aparece: De que cuelga: cuantas piezas, y a que parte
;   del camino va cada una
;   0x5590..0x55ad  (29 bytes)
DATA_cadena_volador_aparece:
	defb 00dh,018h,036h,082h,032h,092h,02eh,0a0h,029h,0a5h,024h,09ah,020h,002h,01bh,01dh	; 5590  ..6.2...).$. ...
	defb 017h,035h,012h,040h,00dh,040h,008h,025h,003h,000h,000h,040h,040h	; 55a0  .5.@.@.%...@@

; ----------------------------------------------------------------------
; DATOS suelta_rama_que_tira: Lo que suelta: Y, X, velocidad en Y y en X, tipo
;   y postura
;   0x55ad..0x55b3  (6 bytes)
DATA_suelta_rama_que_tira:
	defb 000h,000h,000h,000h,006h,000h	; 55ad

; ----------------------------------------------------------------------
; DATOS cadena_planta_sale: De que cuelga: cuantas piezas, y a que parte del
;   camino va cada una
;   0x55b3..0x55c6  (19 bytes)
DATA_cadena_planta_sale:
	defb 008h,02fh,000h,029h,01eh,024h,035h,01ch,040h,014h,02bh,010h,010h,008h,000h,000h	; 55b3  ./.).$5.@.+.....
	defb 000h,040h,000h	; 55c3

; ----------------------------------------------------------------------
; DATOS suelta_jefe_tira: Lo que suelta: Y, X, velocidad en Y y en X, tipo y
;   postura
;   0x55c6..0x55cc  (6 bytes)
DATA_suelta_jefe_tira:
	defb 000h,008h,010h,0f0h,009h,000h	; 55c6

; ----------------------------------------------------------------------
; DATOS pasos_bola_de_fuego: Cuanto dura cada postura, y de cual a cual,
;   mirando a cada lado
;   0x55cc..0x55e3  (23 bytes)
DATA_pasos_bola_de_fuego:
	defb 000h,000h,001h,000h,001h,000h,000h,004h,008h,0f8h,001h,000h,000h,004h,0f8h,008h	; 55cc  ................
	defb 003h,000h,0f8h,003h,000h,008h,0ffh	; 55dc

; ----------------------------------------------------------------------
; DATOS cadena_jefe_despierta: De que cuelga: cuantas piezas, y a que parte
;   del camino va cada una
;   0x55e3..0x55fa  (23 bytes)
DATA_cadena_jefe_despierta:
	defb 00ah,040h,032h,02eh,02ch,01dh,029h,00ch,02fh,000h,035h,083h,026h,08ch,01fh,004h	; 55e3  .@2.,.)./.5.&...
	defb 016h,00ch,00ch,000h,000h,012h,040h	; 55f3

; ----------------------------------------------------------------------
; DATOS cadena_humo_que_sube: De que cuelga: cuantas piezas, y a que parte del
;   camino va cada una
;   0x55fa..0x5607  (13 bytes)
DATA_cadena_humo_que_sube:
	defb 005h,040h,02dh,095h,02fh,035h,010h,0aah,012h,000h,000h,01ch,040h	; 55fa  .@-./5......@

; ----------------------------------------------------------------------
; DATOS pasos_humo_se_va: Cuanto dura cada postura, y de cual a cual, mirando
;   a cada lado
;   0x5607..0x5615  (14 bytes)
DATA_pasos_humo_se_va:
	defb 000h,000h,001h,000h,001h,000h,000h,005h,000h,0f8h,005h,000h,008h,0ffh	; 5607  ..............

; ----------------------------------------------------------------------
; DATOS cadena_humo_del_cambio: De que cuelga: cuantas piezas, y a que parte
;   del camino va cada una
;   0x5615..0x5620  (11 bytes)
DATA_cadena_humo_del_cambio:
	defb 004h,020h,040h,0a0h,040h,0c0h,000h,000h,000h,040h,000h	; 5615  . @.@....@.

; ----------------------------------------------------------------------
; DATOS suelta_un_tucan: Lo que suelta: Y, X, velocidad en Y y en X, tipo y
;   postura
;   0x5620..0x5626  (6 bytes)
DATA_suelta_un_tucan:
	defb 000h,000h,000h,000h,015h,000h	; 5620

; ----------------------------------------------------------------------
; DATOS suelta_un_tucan_2: Lo que suelta: Y, X, velocidad en Y y en X, tipo y
;   postura
;   0x5626..0x562c  (6 bytes)
DATA_suelta_un_tucan_2:
	defb 008h,040h,000h,000h,016h,000h	; 5626

; ----------------------------------------------------------------------
; DATOS pasos_tucan_vuela: Cuanto dura cada postura, y de cual a cual, mirando
;   a cada lado
;   0x562c..0x563a  (14 bytes)
DATA_pasos_tucan_vuela:
	defb 000h,000h,003h,000h,003h,000h,000h,002h,008h,010h,002h,0f8h,010h,0ffh	; 562c  ..............

; ----------------------------------------------------------------------
; DATOS cadena_huevo_colgado: De que cuelga: cuantas piezas, y a que parte del
;   camino va cada una
;   0x563a..0x5647  (13 bytes)
DATA_cadena_huevo_colgado:
	defb 005h,0b2h,020h,0a5h,018h,097h,030h,088h,020h,000h,000h,0c0h,040h	; 563a  .. ...0. ...@

; ----------------------------------------------------------------------
; DATOS suelta_tucan_vuela: Lo que suelta: Y, X, velocidad en Y y en X, tipo y
;   postura
;   0x5647..0x564d  (6 bytes)
DATA_suelta_tucan_vuela:
	defb 008h,018h,008h,0f8h,017h,000h	; 5647

; ----------------------------------------------------------------------
; DATOS pasos_huevo_rebota: Cuanto dura cada postura, y de cual a cual,
;   mirando a cada lado
;   0x564d..0x5658  (11 bytes)
DATA_pasos_huevo_rebota:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,008h,008h	; 564d  ...........

; ----------------------------------------------------------------------
; DATOS pasos_huevo_rebota_2: Cuanto dura cada postura, y de cual a cual,
;   mirando a cada lado
;   0x5658..0x565b  (3 bytes)
DATA_pasos_huevo_rebota_2:
	defb 000h,000h,002h	; 5658

; ----------------------------------------------------------------------
; DATOS suelta_la_pocion_del_final: Lo que suelta: Y, X, velocidad en Y y en
;   X, tipo y postura
;   0x565b..0x5661  (6 bytes)
DATA_suelta_la_pocion_del_final:
	defb 008h,000h,000h,0f8h,01dh,000h	; 565b

; ----------------------------------------------------------------------
; DATOS tramos_letrero_press_fire: Tramos: cuantas imagenes, velocidad en Y y
;   en X
;   0x5661..0x5665  (4 bytes)
DATA_tramos_letrero_press_fire:
	defb 028h,000h,0f8h,0ffh	; 5661

; ----------------------------------------------------------------------
; DATOS tramos_dragon_entra: Tramos: cuantas imagenes, velocidad en Y y en X
;   0x5665..0x566f  (10 bytes)
DATA_tramos_dragon_entra:
	defb 028h,008h,008h,008h,004h,008h,004h,000h,000h,0ffh	; 5665  (.........

; ----------------------------------------------------------------------
; DATOS tramos_dragon_baila: Tramos: cuantas imagenes, velocidad en Y y en X
;   0x566f..0x5688  (25 bytes)
DATA_tramos_dragon_baila:
	defb 008h,0fch,000h,002h,000h,000h,00ch,0ffh,0f8h,03ch,000h,000h,00ch,001h,008h,012h	; 566f  .........<......
	defb 004h,000h,008h,004h,000h,004h,000h,000h,0ffh	; 567f  .........

; ----------------------------------------------------------------------
; DATOS tramos_dragon_espera: Tramos: cuantas imagenes, velocidad en Y y en X
;   0x5688..0x56b9  (49 bytes)
DATA_tramos_dragon_espera:
	defb 008h,004h,008h,008h,0fch,0f8h,008h,004h,0f8h,008h,0fch,008h,008h,008h,00ch,008h	; 5688  ................
	defb 0f8h,0f4h,008h,008h,0f4h,008h,0f8h,00ch,008h,00ch,010h,008h,0f4h,0f0h,008h,00ch	; 5698  ................
	defb 0f0h,008h,0f4h,010h,008h,008h,00ch,008h,0f8h,0f4h,008h,008h,0f4h,008h,0f8h,00ch	; 56a8  ................
	defb 0ffh	; 56b8

; ----------------------------------------------------------------------
; DATOS tramos_dragon_espera_2: Tramos: cuantas imagenes, velocidad en Y y en
;   X
;   0x56b9..0x56c0  (7 bytes)
DATA_tramos_dragon_espera_2:
	defb 008h,0fch,000h,00ah,0fch,000h,0ffh	; 56b9

; ----------------------------------------------------------------------
; DATOS cadena_dragon_entra: De que cuelga: cuantas piezas, y a que parte del
;   camino va cada una
;   0x56c0..0x56cf  (15 bytes)
DATA_cadena_dragon_entra:
	defb 007h,020h,040h,0a0h,040h,0c0h,000h,0a0h,0c0h,020h,0c0h,040h,000h,000h,000h	; 56c0  . @.@.... .@...

; ----------------------------------------------------------------------
; DATOS tramos_dragon_su_curva: Tramos: cuantas imagenes, velocidad en Y y en
;   X
;   0x56cf..0x56de  (15 bytes)
DATA_tramos_dragon_su_curva:
	defb 007h,040h,0c0h,02ah,0a0h,015h,090h,095h,090h,0aah,0a0h,0c0h,0c0h,000h,000h	; 56cf  .@.*...........

; ----------------------------------------------------------------------
; DATOS cadena_muere_el_heroe: De que cuelga: cuantas piezas, y a que parte
;   del camino va cada una
;   0x56de..0x56f1  (19 bytes)
DATA_cadena_muere_el_heroe:
	defb 008h,020h,008h,020h,038h,0c0h,038h,0a0h,040h,000h,040h,0c0h,008h,0a0h,000h,000h	; 56de  . . 8.8.@.@.....
	defb 000h,000h,000h	; 56ee

; ----------------------------------------------------------------------
; DATOS marca_aigor: AIGOR: la marca de los puntos para la fase siguiente
;   0x56f1..0x56f6  (5 bytes)
DATA_marca_aigor:
	defb 041h,049h,047h,04fh,052h	; 56f1

; ----------------------------------------------------------------------
; DATOS capas: Las cuatro del decorado, de atras adelante
;   0x56f6..0x56fe  (8 bytes)
DATA_capas:
	defb 08ch,057h,0ceh,058h,0bfh,06bh,007h,06dh	; 56f6  .W.X.k.m

; ----------------------------------------------------------------------
; DATOS dibujos: Los del decorado
;   0x56fe..0x578c  (142 bytes)
DATA_dibujos:
	defb 0f5h,02dh,04ah,02eh,069h,02eh,0d9h,02eh,001h,02fh,02eh,02fh,04dh,02fh,07ah,02fh	; 56fe  .-J.i...././M/z/
	defb 09fh,02fh,0beh,02fh,0e3h,02fh,028h,030h,06dh,030h,0ddh,030h,00eh,031h,03fh,031h	; 570e  ./././(0m0.0.1?1
	defb 079h,031h,0beh,031h,043h,032h,0c8h,032h,014h,033h,04eh,033h,0b3h,033h,0d8h,033h	; 571e  y1.1C2.2.3N3.3.3
	defb 06ch,034h,0a1h,034h,035h,035h,07ah,035h,0dfh,035h,024h,036h,049h,036h,095h,036h	; 572e  l4.455z5.5$6I6.6
	defb 0e1h,036h,0f6h,036h,01eh,037h,033h,037h,050h,037h,06dh,037h,082h,037h,098h,037h	; 573e  .6.6.737P7m7.7.7
	defb 0cfh,037h,039h,038h,085h,038h,011h,039h,027h,039h,04fh,039h,077h,039h,003h,03ah	; 574e  .798.8.9'9O9w9.:
	defb 019h,03ah,02eh,03ah,044h,03ah,07bh,03ah,0d0h,03dh,0edh,03dh,022h,03eh,06fh,03eh	; 575e  .:.:D:{:.=.=">o>
	defb 0f4h,03eh,021h,03fh,036h,03fh,094h,03fh,016h,040h,03eh,040h,0e5h,03ah,082h,03bh	; 576e  .>!?6?.?.@>@.:.;
	defb 0b7h,03bh,0fch,03bh,021h,03ch,03eh,03ch,086h,03ch,0aeh,03ch,07eh,03dh	; 577e  .;.;!<><.<.<~=

; ----------------------------------------------------------------------
; DATOS capa_1: Que lista toca en cada pantalla
;   0x578c..0x57a8  (28 bytes)
DATA_capa_1:
	defb 0a8h,057h,0dfh,057h,0a8h,057h,0dfh,057h,0a8h,057h,0dfh,057h,0a8h,057h,0dfh,057h	; 578c  .W.W.W.W.W.W.W.W
	defb 0a8h,057h,0dfh,057h,0a8h,057h,0dfh,057h,0a8h,057h,0dfh,057h	; 579c  .W.W.W.W.W.W

; ----------------------------------------------------------------------
; DATOS lista_57A8: Lo que hay en una pantalla de la capa 1
;   0x57a8..0x57df  (55 bytes)
DATA_lista_57A8:
	defb 01bh,018h,058h,01ch,058h,020h,058h,024h,058h,028h,058h,02ch,058h,030h,058h,034h	; 57a8  ..X.X X$X(X,X0X4
	defb 058h,038h,058h,03ch,058h,040h,058h,044h,058h,048h,058h,04eh,058h,052h,058h,056h	; 57b8  X8X<X@XDXHXNXRXV
	defb 058h,05ah,058h,05eh,058h,062h,058h,066h,058h,06ah,058h,06eh,058h,074h,058h,078h	; 57c8  XZX^XbXfXjXnXtXx
	defb 058h,07ch,058h,080h,058h,084h,058h	; 57d8

; ----------------------------------------------------------------------
; DATOS lista_57DF: Lo que hay en una pantalla de la capa 1
;   0x57df..0x5818  (57 bytes)
DATA_lista_57DF:
	defb 01ch,056h,058h,05ah,058h,05eh,058h,062h,058h,066h,058h,06ah,058h,06eh,058h,074h	; 57df  .VXZX^XbXfXjXnXt
	defb 058h,078h,058h,07ch,058h,080h,058h,084h,058h,088h,058h,08ch,058h,090h,058h,094h	; 57ef  XxX|X.X.X.X.X.X.
	defb 058h,098h,058h,09ch,058h,0a0h,058h,0a4h,058h,0a8h,058h,0ach,058h,0b0h,058h,0b4h	; 57ff  X.X.X.X.X.X.X.X.
	defb 058h,0b8h,058h,0beh,058h,0c2h,058h,0c6h,058h	; 580f  X.X.X.X.X

; ----------------------------------------------------------------------
; DATOS trozo_5818: El dibujo 58, en X 0 y linea 192
;   0x5818..0x581c  (4 bytes)
DATA_trozo_5818:
	defb 03ah,000h,000h,018h	; 5818

; ----------------------------------------------------------------------
; DATOS trozo_581C: El dibujo 61, en X 40 y linea 200
;   0x581c..0x5820  (4 bytes)
DATA_trozo_581C:
	defb 03dh,028h,000h,019h	; 581c

; ----------------------------------------------------------------------
; DATOS trozo_5820: El dibujo 59, en X 88 y linea 192
;   0x5820..0x5824  (4 bytes)
DATA_trozo_5820:
	defb 03bh,058h,000h,018h	; 5820

; ----------------------------------------------------------------------
; DATOS trozo_5824: El dibujo 53, en X 40 y linea 192
;   0x5824..0x5828  (4 bytes)
DATA_trozo_5824:
	defb 035h,028h,000h,018h	; 5824

; ----------------------------------------------------------------------
; DATOS trozo_5828: El dibujo 54, en X 24 y linea 184
;   0x5828..0x582c  (4 bytes)
DATA_trozo_5828:
	defb 036h,018h,000h,017h	; 5828

; ----------------------------------------------------------------------
; DATOS trozo_582C: El dibujo 55, en X 40 y linea 168
;   0x582c..0x5830  (4 bytes)
DATA_trozo_582C:
	defb 037h,028h,000h,015h	; 582c

; ----------------------------------------------------------------------
; DATOS trozo_5830: El dibujo 56, en X 64 y linea 160
;   0x5830..0x5834  (4 bytes)
DATA_trozo_5830:
	defb 038h,040h,000h,014h	; 5830

; ----------------------------------------------------------------------
; DATOS trozo_5834: El dibujo 52, en X 104 y linea 184
;   0x5834..0x5838  (4 bytes)
DATA_trozo_5834:
	defb 034h,068h,000h,017h	; 5834

; ----------------------------------------------------------------------
; DATOS trozo_5838: El dibujo 58, en X 144 y linea 192
;   0x5838..0x583c  (4 bytes)
DATA_trozo_5838:
	defb 03ah,090h,000h,018h	; 5838

; ----------------------------------------------------------------------
; DATOS trozo_583C: El dibujo 60, en X 184 y linea 192
;   0x583c..0x5840  (4 bytes)
DATA_trozo_583C:
	defb 03ch,0b8h,000h,018h	; 583c

; ----------------------------------------------------------------------
; DATOS trozo_5840: El dibujo 53, en X 160 y linea 184
;   0x5840..0x5844  (4 bytes)
DATA_trozo_5840:
	defb 035h,0a0h,000h,017h	; 5840

; ----------------------------------------------------------------------
; DATOS trozo_5844: El dibujo 54, en X 144 y linea 176
;   0x5844..0x5848  (4 bytes)
DATA_trozo_5844:
	defb 036h,090h,000h,016h	; 5844

; ----------------------------------------------------------------------
; DATOS trozo_5848: El dibujo 56, en X 152 y linea 168, repetido
;   0x5848..0x584e  (6 bytes)
DATA_trozo_5848:
	defb 038h,098h,080h,015h,00ah,001h	; 5848

; ----------------------------------------------------------------------
; DATOS trozo_584E: El dibujo 57, en X 216 y linea 176
;   0x584e..0x5852  (4 bytes)
DATA_trozo_584E:
	defb 039h,0d8h,000h,016h	; 584e

; ----------------------------------------------------------------------
; DATOS trozo_5852: El dibujo 58, en X 200 y linea 192
;   0x5852..0x5856  (4 bytes)
DATA_trozo_5852:
	defb 03ah,0c8h,000h,018h	; 5852

; ----------------------------------------------------------------------
; DATOS trozo_5856: El dibujo 59, en X 240 y linea 192
;   0x5856..0x585a  (4 bytes)
DATA_trozo_5856:
	defb 03bh,0f0h,000h,018h	; 5856

; ----------------------------------------------------------------------
; DATOS trozo_585A: El dibujo 52, en X 256 y linea 184
;   0x585a..0x585e  (4 bytes)
DATA_trozo_585A:
	defb 034h,000h,001h,017h	; 585a

; ----------------------------------------------------------------------
; DATOS trozo_585E: El dibujo 58, en X 296 y linea 192
;   0x585e..0x5862  (4 bytes)
DATA_trozo_585E:
	defb 03ah,028h,001h,018h	; 585e

; ----------------------------------------------------------------------
; DATOS trozo_5862: El dibujo 61, en X 336 y linea 200
;   0x5862..0x5866  (4 bytes)
DATA_trozo_5862:
	defb 03dh,050h,001h,019h	; 5862

; ----------------------------------------------------------------------
; DATOS trozo_5866: El dibujo 53, en X 336 y linea 192
;   0x5866..0x586a  (4 bytes)
DATA_trozo_5866:
	defb 035h,050h,001h,018h	; 5866

; ----------------------------------------------------------------------
; DATOS trozo_586A: El dibujo 54, en X 320 y linea 184
;   0x586a..0x586e  (4 bytes)
DATA_trozo_586A:
	defb 036h,040h,001h,017h	; 586a

; ----------------------------------------------------------------------
; DATOS trozo_586E: El dibujo 56, en X 328 y linea 176, repetido
;   0x586e..0x5874  (6 bytes)
DATA_trozo_586E:
	defb 038h,048h,081h,016h,00ah,001h	; 586e

; ----------------------------------------------------------------------
; DATOS trozo_5874: El dibujo 57, en X 392 y linea 184
;   0x5874..0x5878  (4 bytes)
DATA_trozo_5874:
	defb 039h,088h,001h,017h	; 5874

; ----------------------------------------------------------------------
; DATOS trozo_5878: El dibujo 58, en X 384 y linea 192
;   0x5878..0x587c  (4 bytes)
DATA_trozo_5878:
	defb 03ah,080h,001h,018h	; 5878

; ----------------------------------------------------------------------
; DATOS trozo_587C: El dibujo 59, en X 424 y linea 192
;   0x587c..0x5880  (4 bytes)
DATA_trozo_587C:
	defb 03bh,0a8h,001h,018h	; 587c

; ----------------------------------------------------------------------
; DATOS trozo_5880: El dibujo 52, en X 440 y linea 184
;   0x5880..0x5884  (4 bytes)
DATA_trozo_5880:
	defb 034h,0b8h,001h,017h	; 5880

; ----------------------------------------------------------------------
; DATOS trozo_5884: El dibujo 58, en X 480 y linea 192
;   0x5884..0x5888  (4 bytes)
DATA_trozo_5884:
	defb 03ah,0e0h,001h,018h	; 5884

; ----------------------------------------------------------------------
; DATOS trozo_5888: El dibujo 58, en X 520 y linea 192
;   0x5888..0x588c  (4 bytes)
DATA_trozo_5888:
	defb 03ah,008h,002h,018h	; 5888

; ----------------------------------------------------------------------
; DATOS trozo_588C: El dibujo 61, en X 560 y linea 200
;   0x588c..0x5890  (4 bytes)
DATA_trozo_588C:
	defb 03dh,030h,002h,019h	; 588c

; ----------------------------------------------------------------------
; DATOS trozo_5890: El dibujo 59, en X 608 y linea 192
;   0x5890..0x5894  (4 bytes)
DATA_trozo_5890:
	defb 03bh,060h,002h,018h	; 5890

; ----------------------------------------------------------------------
; DATOS trozo_5894: El dibujo 53, en X 560 y linea 192
;   0x5894..0x5898  (4 bytes)
DATA_trozo_5894:
	defb 035h,030h,002h,018h	; 5894

; ----------------------------------------------------------------------
; DATOS trozo_5898: El dibujo 54, en X 544 y linea 184
;   0x5898..0x589c  (4 bytes)
DATA_trozo_5898:
	defb 036h,020h,002h,017h	; 5898

; ----------------------------------------------------------------------
; DATOS trozo_589C: El dibujo 55, en X 560 y linea 168
;   0x589c..0x58a0  (4 bytes)
DATA_trozo_589C:
	defb 037h,030h,002h,015h	; 589c

; ----------------------------------------------------------------------
; DATOS trozo_58A0: El dibujo 56, en X 584 y linea 160
;   0x58a0..0x58a4  (4 bytes)
DATA_trozo_58A0:
	defb 038h,048h,002h,014h	; 58a0

; ----------------------------------------------------------------------
; DATOS trozo_58A4: El dibujo 52, en X 624 y linea 184
;   0x58a4..0x58a8  (4 bytes)
DATA_trozo_58A4:
	defb 034h,070h,002h,017h	; 58a4

; ----------------------------------------------------------------------
; DATOS trozo_58A8: El dibujo 58, en X 664 y linea 192
;   0x58a8..0x58ac  (4 bytes)
DATA_trozo_58A8:
	defb 03ah,098h,002h,018h	; 58a8

; ----------------------------------------------------------------------
; DATOS trozo_58AC: El dibujo 60, en X 704 y linea 192
;   0x58ac..0x58b0  (4 bytes)
DATA_trozo_58AC:
	defb 03ch,0c0h,002h,018h	; 58ac

; ----------------------------------------------------------------------
; DATOS trozo_58B0: El dibujo 53, en X 680 y linea 184
;   0x58b0..0x58b4  (4 bytes)
DATA_trozo_58B0:
	defb 035h,0a8h,002h,017h	; 58b0

; ----------------------------------------------------------------------
; DATOS trozo_58B4: El dibujo 54, en X 664 y linea 176
;   0x58b4..0x58b8  (4 bytes)
DATA_trozo_58B4:
	defb 036h,098h,002h,016h	; 58b4

; ----------------------------------------------------------------------
; DATOS trozo_58B8: El dibujo 56, en X 672 y linea 168, repetido
;   0x58b8..0x58be  (6 bytes)
DATA_trozo_58B8:
	defb 038h,0a0h,082h,015h,00ah,001h	; 58b8

; ----------------------------------------------------------------------
; DATOS trozo_58BE: El dibujo 57, en X 736 y linea 176
;   0x58be..0x58c2  (4 bytes)
DATA_trozo_58BE:
	defb 039h,0e0h,002h,016h	; 58be

; ----------------------------------------------------------------------
; DATOS trozo_58C2: El dibujo 58, en X 720 y linea 192
;   0x58c2..0x58c6  (4 bytes)
DATA_trozo_58C2:
	defb 03ah,0d0h,002h,018h	; 58c2

; ----------------------------------------------------------------------
; DATOS trozo_58C6: El dibujo 59, en X 760 y linea 192
;   0x58c6..0x58ca  (4 bytes)
DATA_trozo_58C6:
	defb 03bh,0f8h,002h,018h	; 58c6

; ----------------------------------------------------------------------
; DATOS trozo_sin_uso_58CA: Un trozo del decorado que no esta en ninguna lista
;   0x58ca..0x58ce  (4 bytes)
DATA_trozo_sin_uso_58CA:
	defb 034h,008h,003h,017h	; 58ca

; ----------------------------------------------------------------------
; DATOS capa_2: Que lista toca en cada pantalla
;   0x58ce..0x5902  (52 bytes)
DATA_capa_2:
	defb 002h,059h,06bh,059h,0d8h,059h,03fh,05ah,09ah,05ah,0fdh,05ah,05eh,05bh,0b5h,05bh	; 58ce  .YkY.Y?Z.Z.Z^[.[
	defb 0e4h,05bh,01dh,05ch,06ah,05ch,0c3h,05ch,022h,05dh,087h,05dh,0ech,05dh,04fh,05eh	; 58de  .[.\j\.\"].].]O^
	defb 09ch,05eh,0dbh,05eh,01eh,05fh,05fh,05fh,096h,05fh,0e7h,05fh,050h,060h,0c1h,060h	; 58ee  .^.^.___._._P`.`
	defb 034h,061h,034h,061h	; 58fe

; ----------------------------------------------------------------------
; DATOS lista_5902: Lo que hay en una pantalla de la capa 2
;   0x5902..0x596b  (105 bytes)
DATA_lista_5902:
	defb 034h,011h,062h,017h,062h,01bh,062h,021h,062h,025h,062h,029h,062h,02dh,062h,031h	; 5902  4.b.b.b!b%b)b-b1
	defb 062h,035h,062h,039h,062h,03dh,062h,043h,062h,047h,062h,04bh,062h,04fh,062h,053h	; 5912  b5b9b=bCbGbKbObS
	defb 062h,057h,062h,05bh,062h,05fh,062h,063h,062h,067h,062h,06bh,062h,06fh,062h,073h	; 5922  bWb[b_bcbgbkbobs
	defb 062h,077h,062h,07bh,062h,081h,062h,085h,062h,089h,062h,08dh,062h,091h,062h,095h	; 5932  bwb{b.b.b.b.b.b.
	defb 062h,099h,062h,09dh,062h,0a1h,062h,0a5h,062h,0a9h,062h,0adh,062h,0b1h,062h,0b5h	; 5942  b.b.b.b.b.b.b.b.
	defb 062h,0b9h,062h,0bdh,062h,0c1h,062h,0c5h,062h,0c9h,062h,0cdh,062h,0d1h,062h,0d5h	; 5952  b.b.b.b.b.b.b.b.
	defb 062h,0d9h,062h,0ddh,062h,0e1h,062h,0e5h,062h	; 5962  b.b.b.b.b

; ----------------------------------------------------------------------
; DATOS lista_596B: Lo que hay en una pantalla de la capa 2
;   0x596b..0x59d8  (109 bytes)
DATA_lista_596B:
	defb 036h,011h,062h,029h,062h,085h,062h,08dh,062h,095h,062h,099h,062h,09dh,062h,0a1h	; 596b  6.b)b.b.b.b.b.b.
	defb 062h,0a5h,062h,0adh,062h,0b1h,062h,0b5h,062h,0b9h,062h,0bdh,062h,0c1h,062h,0c5h	; 597b  b.b.b.b.b.b.b.b.
	defb 062h,0c9h,062h,0cdh,062h,0d1h,062h,0d5h,062h,0d9h,062h,0ddh,062h,0e1h,062h,0e5h	; 598b  b.b.b.b.b.b.b.b.
	defb 062h,0e9h,062h,0edh,062h,0f3h,062h,0f7h,062h,0fbh,062h,0ffh,062h,003h,063h,007h	; 599b  b.b.b.b.b.b.b.c.
	defb 063h,00bh,063h,00fh,063h,013h,063h,017h,063h,01bh,063h,01fh,063h,023h,063h,027h	; 59ab  c.c.c.c.c.c.c#c'
	defb 063h,02bh,063h,02fh,063h,033h,063h,037h,063h,03bh,063h,03fh,063h,043h,063h,047h	; 59bb  c+c/c3c7c;c?cCcG
	defb 063h,04bh,063h,04fh,063h,053h,063h,057h,063h,025h,06ah,029h,06ah	; 59cb  cKcOcScWc%j)j

; ----------------------------------------------------------------------
; DATOS lista_59D8: Lo que hay en una pantalla de la capa 2
;   0x59d8..0x5a3f  (103 bytes)
DATA_lista_59D8:
	defb 033h,0a5h,061h,0a9h,061h,011h,062h,0e9h,062h,0edh,062h,0f3h,062h,0f7h,062h,0fbh	; 59d8  3.a.a.b.b.b.b.b.
	defb 062h,0ffh,062h,003h,063h,007h,063h,00bh,063h,00fh,063h,013h,063h,017h,063h,01bh	; 59e8  b.b.c.c.c.c.c.c.
	defb 063h,01fh,063h,023h,063h,027h,063h,02bh,063h,02fh,063h,033h,063h,037h,063h,03bh	; 59f8  c.c#c'c+c/c3c7c;
	defb 063h,03fh,063h,043h,063h,047h,063h,04bh,063h,04fh,063h,053h,063h,057h,063h,05bh	; 5a08  c?cCcGcKcOcScWc[
	defb 063h,05fh,063h,063h,063h,067h,063h,06bh,063h,06fh,063h,037h,066h,045h,066h,051h	; 5a18  c_cccgckcoc7fEfQ
	defb 066h,061h,066h,065h,066h,06dh,066h,071h,066h,075h,066h,079h,066h,081h,066h,085h	; 5a28  fafefmfqfufyf.f.
	defb 066h,017h,067h,025h,06ah,029h,06ah	; 5a38

; ----------------------------------------------------------------------
; DATOS lista_5A3F: Lo que hay en una pantalla de la capa 2
;   0x5a3f..0x5a9a  (91 bytes)
DATA_lista_5A3F:
	defb 02dh,0a5h,061h,0a9h,061h,00dh,062h,011h,062h,05bh,063h,05fh,063h,063h,063h,067h	; 5a3f  -.a.a.b.b[c_cccg
	defb 063h,06bh,063h,06fh,063h,037h,066h,03bh,066h,041h,066h,045h,066h,049h,066h,04dh	; 5a4f  ckcoc7f;fAfEfIfM
	defb 066h,051h,066h,055h,066h,059h,066h,05dh,066h,061h,066h,065h,066h,069h,066h,06dh	; 5a5f  fQfUfYf]fafefifm
	defb 066h,071h,066h,075h,066h,079h,066h,07dh,066h,081h,066h,085h,066h,089h,066h,08dh	; 5a6f  fqfufyf}f.f.f.f.
	defb 066h,091h,066h,095h,066h,099h,066h,09fh,066h,0a3h,066h,0a7h,066h,0abh,066h,0afh	; 5a7f  f.f.f.f.f.f.f.f.
	defb 066h,0c7h,066h,0cbh,066h,0d3h,066h,017h,067h,029h,06ah	; 5a8f  f.f.f.f.g)j

; ----------------------------------------------------------------------
; DATOS lista_5A9A: Lo que hay en una pantalla de la capa 2
;   0x5a9a..0x5afd  (99 bytes)
DATA_lista_5A9A:
	defb 031h,00dh,062h,011h,062h,03bh,066h,041h,066h,049h,066h,04dh,066h,055h,066h,059h	; 5a9a  1.b.b;fAfIfMfUfY
	defb 066h,05dh,066h,069h,066h,07dh,066h,081h,066h,085h,066h,089h,066h,08dh,066h,091h	; 5aaa  f]fif}f.f.f.f.f.
	defb 066h,095h,066h,099h,066h,09fh,066h,0a3h,066h,0a7h,066h,0abh,066h,0afh,066h,0b3h	; 5aba  f.f.f.f.f.f.f.f.
	defb 066h,0b7h,066h,0bbh,066h,0bfh,066h,0c3h,066h,0c7h,066h,0cbh,066h,0cfh,066h,0d3h	; 5aca  f.f.f.f.f.f.f.f.
	defb 066h,0d7h,066h,0dbh,066h,0dfh,066h,0e3h,066h,0e7h,066h,0ebh,066h,0efh,066h,0f3h	; 5ada  f.f.f.f.f.f.f.f.
	defb 066h,0f7h,066h,0fbh,066h,0ffh,066h,003h,067h,007h,067h,00bh,067h,00fh,067h,013h	; 5aea  f.f.f.f.g.g.g.g.
	defb 067h,087h,06ah	; 5afa

; ----------------------------------------------------------------------
; DATOS lista_5AFD: Lo que hay en una pantalla de la capa 2
;   0x5afd..0x5b5e  (97 bytes)
DATA_lista_5AFD:
	defb 030h,011h,062h,073h,063h,077h,063h,07bh,063h,07fh,063h,083h,063h,087h,063h,08fh	; 5afd  0.bscwc{c.c.c.c.
	defb 063h,095h,063h,099h,063h,09dh,063h,0a1h,063h,0a5h,063h,0a9h,063h,0adh,063h,0b1h	; 5b0d  c.c.c.c.c.c.c.c.
	defb 063h,0b5h,063h,0bfh,063h,041h,064h,05bh,064h,083h,065h,08bh,065h,0e3h,065h,0b3h	; 5b1d  c.c.cAd[d.e.e.e.
	defb 066h,0b7h,066h,0bbh,066h,0bfh,066h,0c3h,066h,0cfh,066h,0d7h,066h,0dbh,066h,0dfh	; 5b2d  f.f.f.f.f.f.f.f.
	defb 066h,0e3h,066h,0e7h,066h,0ebh,066h,0efh,066h,0f3h,066h,0f7h,066h,0fbh,066h,0ffh	; 5b3d  f.f.f.f.f.f.f.f.
	defb 066h,003h,067h,007h,067h,00bh,067h,00fh,067h,013h,067h,02fh,06ah,037h,06ah,087h	; 5b4d  f.g.g.g.g.g/j7j.
	defb 06ah	; 5b5d

; ----------------------------------------------------------------------
; DATOS lista_5B5E: Lo que hay en una pantalla de la capa 2
;   0x5b5e..0x5bb5  (87 bytes)
DATA_lista_5B5E:
	defb 02bh,011h,062h,073h,063h,077h,063h,07bh,063h,07fh,063h,083h,063h,087h,063h,08bh	; 5b5e  +.bscwc{c.c.c.c.
	defb 063h,08fh,063h,095h,063h,099h,063h,09dh,063h,0a1h,063h,0a5h,063h,0a9h,063h,0adh	; 5b6e  c.c.c.c.c.c.c.c.
	defb 063h,0b1h,063h,0b5h,063h,0b9h,063h,0bfh,063h,0c5h,063h,0f3h,063h,0f9h,063h,0ffh	; 5b7e  c.c.c.c.c.c.c.c.
	defb 063h,005h,064h,00bh,064h,03dh,064h,041h,064h,05bh,064h,061h,064h,083h,065h,087h	; 5b8e  c.d.d=dAd[dad.e.
	defb 065h,08bh,065h,0dfh,065h,0e3h,065h,0e7h,065h,02fh,06ah,037h,06ah,03bh,06ah,03fh	; 5b9e  e.e.e.e.e/j7j;j?
	defb 06ah,043h,06ah,047h,06ah,087h,06ah	; 5bae

; ----------------------------------------------------------------------
; DATOS lista_5BB5: Lo que hay en una pantalla de la capa 2
;   0x5bb5..0x5be4  (47 bytes)
DATA_lista_5BB5:
	defb 017h,08bh,063h,08fh,063h,0b9h,063h,0c5h,063h,0f3h,063h,0f9h,063h,0ffh,063h,005h	; 5bb5  ..c.c.c.c.c.c.c.
	defb 064h,00bh,064h,03dh,064h,041h,064h,061h,064h,087h,065h,0d7h,065h,0dbh,065h,0dfh	; 5bc5  d.d=dAdad.e.e.e.
	defb 065h,0e7h,065h,0ebh,065h,037h,06ah,03bh,06ah,03fh,06ah,043h,06ah,047h,06ah	; 5bd5  e.e.e7j;j?jCjGj

; ----------------------------------------------------------------------
; DATOS lista_5BE4: Lo que hay en una pantalla de la capa 2
;   0x5be4..0x5c1d  (57 bytes)
DATA_lista_5BE4:
	defb 01ch,0b9h,063h,0cbh,063h,0d1h,063h,0d7h,063h,0f9h,063h,0ffh,063h,005h,064h,00bh	; 5be4  ..c.c.c.c.c.c.d.
	defb 064h,079h,065h,07dh,065h,08fh,065h,0cbh,065h,0cfh,065h,0d3h,065h,0d7h,065h,0dbh	; 5bf4  dye}e.e.e.e.e.e.
	defb 065h,0ebh,065h,0efh,065h,0f3h,065h,013h,066h,017h,066h,01bh,066h,01fh,066h,023h	; 5c04  e.e.e.e.f.f.f.f#
	defb 066h,027h,066h,02bh,066h,02fh,066h,033h,066h	; 5c14  f'f+f/f3f

; ----------------------------------------------------------------------
; DATOS lista_5C1D: Lo que hay en una pantalla de la capa 2
;   0x5c1d..0x5c6a  (77 bytes)
DATA_lista_5C1D:
	defb 026h,0cbh,063h,0d1h,063h,0d7h,063h,0ddh,063h,0e3h,063h,0edh,063h,0f9h,063h,005h	; 5c1d  &.c.c.c.c.c.c.c.
	defb 064h,00bh,064h,011h,064h,017h,064h,039h,064h,079h,065h,07dh,065h,08fh,065h,093h	; 5c2d  d.d.d.d9dye}e.e.
	defb 065h,097h,065h,0c3h,065h,0c7h,065h,0cbh,065h,0cfh,065h,0d3h,065h,0efh,065h,0f3h	; 5c3d  e.e.e.e.e.e.e.e.
	defb 065h,0f7h,065h,0fbh,065h,013h,066h,017h,066h,01bh,066h,01fh,066h,023h,066h,027h	; 5c4d  e.e.e.f.f.f.f#f'
	defb 066h,02bh,066h,02fh,066h,033h,066h,01bh,067h,04bh,06ah,04fh,06ah	; 5c5d  f+f/f3f.gKjOj

; ----------------------------------------------------------------------
; DATOS lista_5C6A: Lo que hay en una pantalla de la capa 2
;   0x5c6a..0x5cc3  (89 bytes)
DATA_lista_5C6A:
	defb 02ch,0e1h,061h,0e7h,061h,0ebh,061h,0f3h,061h,0f9h,061h,007h,062h,0d1h,063h,0d7h	; 5c6a  ,.a.a.a.a.a.b.c.
	defb 063h,0ddh,063h,0e3h,063h,0e9h,063h,0edh,063h,00bh,064h,011h,064h,017h,064h,01dh	; 5c7a  c.c.c.c.c.d.d.d.
	defb 064h,023h,064h,029h,064h,02fh,064h,035h,064h,039h,064h,093h,065h,097h,065h,0b3h	; 5c8a  d#d)d/d5d9d.e.e.
	defb 065h,0b7h,065h,0bbh,065h,0bfh,065h,0c3h,065h,0c7h,065h,0f7h,065h,0fbh,065h,0ffh	; 5c9a  e.e.e.e.e.e.e.e.
	defb 065h,003h,066h,01bh,067h,01fh,067h,023h,067h,031h,067h,033h,06ah,04bh,06ah,04fh	; 5caa  e.f.g.g#g1g3jKjO
	defb 06ah,053h,06ah,057h,06ah,05bh,06ah,08bh,06ah	; 5cba  jSjWj[j.j

; ----------------------------------------------------------------------
; DATOS lista_5CC3: Lo que hay en una pantalla de la capa 2
;   0x5cc3..0x5d22  (95 bytes)
DATA_lista_5CC3:
	defb 02fh,0ddh,061h,0e1h,061h,0e7h,061h,0ebh,061h,0efh,061h,0f3h,061h,0f9h,061h,0ffh	; 5cc3  /.a.a.a.a.a.a.a.
	defb 061h,003h,062h,007h,062h,0e9h,063h,0edh,063h,017h,064h,01dh,064h,023h,064h,029h	; 5cd3  a.b.b.c.c.d.d#d)
	defb 064h,02fh,064h,035h,064h,09dh,064h,0b3h,065h,0b7h,065h,0bbh,065h,0bfh,065h,0ffh	; 5ce3  d/d5d.d.e.e.e.e.
	defb 065h,003h,066h,01fh,067h,023h,067h,029h,067h,02dh,067h,031h,067h,037h,067h,03bh	; 5cf3  e.f.g#g)g-g1g7g;
	defb 067h,03fh,067h,043h,067h,047h,067h,04bh,067h,04fh,067h,053h,067h,057h,067h,05bh	; 5d03  g?gCgGgKgOgSgWg[
	defb 067h,05fh,067h,033h,06ah,04fh,06ah,053h,06ah,057h,06ah,05bh,06ah,08bh,06ah	; 5d13  g_g3jOjSjWj[j.j

; ----------------------------------------------------------------------
; DATOS lista_5D22: Lo que hay en una pantalla de la capa 2
;   0x5d22..0x5d87  (101 bytes)
DATA_lista_5D22:
	defb 032h,0ddh,061h,0e1h,061h,0e7h,061h,0ebh,061h,0efh,061h,0f9h,061h,0ffh,061h,003h	; 5d22  2.a.a.a.a.a.a.a.
	defb 062h,07dh,064h,081h,064h,089h,064h,08dh,064h,091h,064h,095h,064h,09dh,064h,0b3h	; 5d32  b}d.d.d.d.d.d.d.
	defb 064h,0b7h,064h,0bbh,064h,0bfh,064h,0c3h,064h,0c7h,064h,0cbh,064h,0cfh,064h,0d3h	; 5d42  d.d.d.d.d.d.d.d.
	defb 064h,0d7h,064h,0dbh,064h,0e3h,064h,0e7h,064h,0ebh,064h,0efh,064h,0f3h,064h,0fdh	; 5d52  d.d.d.d.d.d.d.d.
	defb 064h,001h,065h,009h,065h,011h,065h,01dh,065h,029h,067h,02dh,067h,037h,067h,03bh	; 5d62  d.e.e.e.e)g-g7g;
	defb 067h,03fh,067h,043h,067h,047h,067h,04bh,067h,04fh,067h,053h,067h,057h,067h,05bh	; 5d72  g?gCgGgKgOgSgWg[
	defb 067h,05fh,067h,08bh,06ah	; 5d82

; ----------------------------------------------------------------------
; DATOS lista_5D87: Lo que hay en una pantalla de la capa 2
;   0x5d87..0x5dec  (101 bytes)
DATA_lista_5D87:
	defb 032h,0bdh,061h,0e1h,061h,07dh,064h,081h,064h,085h,064h,089h,064h,08dh,064h,091h	; 5d87  2.a.a}d.d.d.d.d.
	defb 064h,095h,064h,099h,064h,0b3h,064h,0b7h,064h,0bbh,064h,0bfh,064h,0c3h,064h,0c7h	; 5d97  d.d.d.d.d.d.d.d.
	defb 064h,0cbh,064h,0cfh,064h,0d3h,064h,0d7h,064h,0dbh,064h,0dfh,064h,0e3h,064h,0e7h	; 5da7  d.d.d.d.d.d.d.d.
	defb 064h,0ebh,064h,0efh,064h,0f3h,064h,0f9h,064h,0fdh,064h,001h,065h,005h,065h,009h	; 5db7  d.d.d.d.d.d.e.e.
	defb 065h,00dh,065h,011h,065h,015h,065h,019h,065h,01dh,065h,021h,065h,025h,065h,029h	; 5dc7  e.e.e.e.e.e!e%e)
	defb 065h,02dh,065h,031h,065h,035h,065h,03dh,065h,067h,065h,06bh,065h,06fh,065h,029h	; 5dd7  e-e1e5e=egekeoe)
	defb 067h,037h,067h,0a9h,068h	; 5de7

; ----------------------------------------------------------------------
; DATOS lista_5DEC: Lo que hay en una pantalla de la capa 2
;   0x5dec..0x5e4f  (99 bytes)
DATA_lista_5DEC:
	defb 031h,0bdh,061h,0d7h,061h,0e1h,061h,085h,064h,091h,064h,099h,064h,0dfh,064h,0e3h	; 5dec  1.a.a.a.d.d.d.d.
	defb 064h,0f3h,064h,0f9h,064h,005h,065h,00dh,065h,015h,065h,019h,065h,021h,065h,025h	; 5dfc  d.d.d.e.e.e.e!e%
	defb 065h,029h,065h,02dh,065h,031h,065h,035h,065h,039h,065h,03dh,065h,041h,065h,045h	; 5e0c  e)e-e1e5e9e=eAeE
	defb 065h,049h,065h,04dh,065h,051h,065h,055h,065h,059h,065h,05fh,065h,063h,065h,067h	; 5e1c  eIeMeQeUeYe_eceg
	defb 065h,06bh,065h,06fh,065h,075h,065h,063h,067h,067h,067h,07bh,067h,099h,067h,0c5h	; 5e2c  ekeoeuecggg{g.g.
	defb 067h,0cbh,067h,0d3h,067h,0e3h,067h,0a9h,068h,0afh,068h,0b3h,068h,0b7h,068h,0bbh	; 5e3c  g.g.g.g.h.h.h.h.
	defb 068h,08fh,06ah	; 5e4c

; ----------------------------------------------------------------------
; DATOS lista_5E4F: Lo que hay en una pantalla de la capa 2
;   0x5e4f..0x5e9c  (77 bytes)
DATA_lista_5E4F:
	defb 026h,0bdh,061h,0d7h,061h,0e1h,061h,039h,065h,03dh,065h,041h,065h,045h,065h,049h	; 5e4f  &.a.a.a9e=eAeEeI
	defb 065h,04dh,065h,051h,065h,055h,065h,059h,065h,05fh,065h,063h,065h,075h,065h,063h	; 5e5f  eMeQeUeYe_eceuec
	defb 067h,067h,067h,06bh,067h,06fh,067h,073h,067h,07bh,067h,081h,067h,087h,067h,08bh	; 5e6f  gggkgogsg{g.g.g.
	defb 067h,08fh,067h,099h,067h,0c1h,067h,0c5h,067h,0cbh,067h,0d3h,067h,0e3h,067h,0a9h	; 5e7f  g.g.g.g.g.g.g.g.
	defb 068h,0afh,068h,0b3h,068h,0b7h,068h,0bbh,068h,05fh,06ah,08fh,06ah	; 5e8f  h.h.h.h.h_j.j

; ----------------------------------------------------------------------
; DATOS lista_5E9C: Lo que hay en una pantalla de la capa 2
;   0x5e9c..0x5edb  (63 bytes)
DATA_lista_5E9C:
	defb 01fh,0cbh,061h,0d1h,061h,063h,067h,067h,067h,06bh,067h,06fh,067h,073h,067h,077h	; 5e9c  ..a.acgggkgogsgw
	defb 067h,07bh,067h,081h,067h,087h,067h,08bh,067h,08fh,067h,093h,067h,099h,067h,09fh	; 5eac  g{g.g.g.g.g.g.g.
	defb 067h,0a5h,067h,0abh,067h,0b1h,067h,0b7h,067h,0bdh,067h,0c1h,067h,0c5h,067h,0cfh	; 5ebc  g.g.g.g.g.g.g.g.
	defb 067h,0dfh,067h,0e7h,067h,05fh,06ah,063h,06ah,067h,06ah,06bh,06ah,06fh,06ah	; 5ecc  g.g.g_jcjgjkjoj

; ----------------------------------------------------------------------
; DATOS lista_5EDB: Lo que hay en una pantalla de la capa 2
;   0x5edb..0x5f1e  (67 bytes)
DATA_lista_5EDB:
	defb 021h,0cbh,061h,0d1h,061h,077h,067h,07bh,067h,093h,067h,09fh,067h,0a5h,067h,0abh	; 5edb  !.a.awg{g.g.g.g.
	defb 067h,0b1h,067h,0b7h,067h,0bdh,067h,0c1h,067h,0cfh,067h,0d7h,067h,0dbh,067h,0dfh	; 5eeb  g.g.g.g.g.g.g.g.
	defb 067h,0e7h,067h,0ebh,067h,0efh,067h,001h,068h,005h,068h,013h,068h,017h,068h,01bh	; 5efb  g.g.g.g.h.h.h.h.
	defb 068h,027h,068h,02bh,068h,02fh,068h,033h,068h,05fh,06ah,063h,06ah,067h,06ah,06bh	; 5f0b  h'h+h/h3h_jcjgjk
	defb 06ah,06fh,06ah	; 5f1b

; ----------------------------------------------------------------------
; DATOS lista_5F1E: Lo que hay en una pantalla de la capa 2
;   0x5f1e..0x5f5f  (65 bytes)
DATA_lista_5F1E:
	defb 020h,0cbh,061h,093h,067h,0abh,067h,0b1h,067h,0b7h,067h,0d7h,067h,0dbh,067h,0ebh	; 5f1e   .a.g.g.g.g.g.g.
	defb 067h,0efh,067h,0f5h,067h,0fbh,067h,001h,068h,005h,068h,00bh,068h,00fh,068h,013h	; 5f2e  g.g.g.g.h.h.h.h.
	defb 068h,017h,068h,01bh,068h,01fh,068h,023h,068h,027h,068h,02bh,068h,02fh,068h,033h	; 5f3e  h.h.h.h#h'h+h/h3
	defb 068h,037h,068h,03bh,068h,03fh,068h,043h,068h,047h,068h,04bh,068h,051h,068h,073h	; 5f4e  h7h;h?hChGhKhQhs
	defb 06ah	; 5f5e

; ----------------------------------------------------------------------
; DATOS lista_5F5F: Lo que hay en una pantalla de la capa 2
;   0x5f5f..0x5f96  (55 bytes)
DATA_lista_5F5F:
	defb 01bh,0b7h,067h,0efh,067h,0f5h,067h,0fbh,067h,005h,068h,00bh,068h,00fh,068h,01fh	; 5f5f  ..g.g.g.g.h.h.h.
	defb 068h,023h,068h,037h,068h,03bh,068h,03fh,068h,043h,068h,047h,068h,04bh,068h,051h	; 5f6f  h#h7h;h?hChGhKhQ
	defb 068h,057h,068h,063h,068h,067h,068h,075h,068h,079h,068h,07dh,068h,089h,068h,08dh	; 5f7f  hWhchghuhyh}h.h.
	defb 068h,091h,068h,095h,068h,073h,06ah	; 5f8f

; ----------------------------------------------------------------------
; DATOS lista_5F96: Lo que hay en una pantalla de la capa 2
;   0x5f96..0x5fe7  (81 bytes)
DATA_lista_5F96:
	defb 028h,0c1h,061h,0c5h,061h,045h,064h,04bh,064h,04fh,064h,055h,064h,073h,064h,077h	; 5f96  (.a.aEdKdOdUdsdw
	defb 064h,09bh,065h,0a7h,065h,0abh,065h,0afh,065h,007h,066h,00bh,066h,0f5h,067h,04bh	; 5fa6  d.e.e.e.e.f.f.gK
	defb 068h,051h,068h,057h,068h,05dh,068h,063h,068h,067h,068h,06dh,068h,071h,068h,075h	; 5fb6  hQhWh]hchghmhqhu
	defb 068h,079h,068h,07dh,068h,081h,068h,085h,068h,089h,068h,08dh,068h,091h,068h,095h	; 5fc6  hyh}h.h.h.h.h.h.
	defb 068h,099h,068h,09dh,068h,0a1h,068h,0a5h,068h,077h,06ah,07bh,06ah,07fh,06ah,083h	; 5fd6  h.h.h.h.hwj{j.j.
	defb 06ah	; 5fe6

; ----------------------------------------------------------------------
; DATOS lista_5FE7: Lo que hay en una pantalla de la capa 2
;   0x5fe7..0x6050  (105 bytes)
DATA_lista_5FE7:
	defb 034h,0adh,061h,0b1h,061h,0b7h,061h,0c1h,061h,0c5h,061h,045h,064h,04bh,064h,04fh	; 5fe7  4.a.a.a.a.aEdKdO
	defb 064h,055h,064h,067h,064h,06bh,064h,06fh,064h,073h,064h,077h,064h,0a1h,064h,0a7h	; 5ff7  dUdgdkdodsdwd.d.
	defb 064h,0abh,064h,0afh,064h,09bh,065h,09fh,065h,0a3h,065h,0a7h,065h,0abh,065h,0afh	; 6007  d.d.d.e.e.e.e.e.
	defb 065h,007h,066h,00bh,066h,00fh,066h,051h,068h,057h,068h,05dh,068h,06dh,068h,071h	; 6017  e.f.f.fQhWh]hmhq
	defb 068h,081h,068h,085h,068h,099h,068h,09dh,068h,0a1h,068h,0a5h,068h,0bfh,068h,0cdh	; 6027  h.h.h.h.h.h.h.h.
	defb 068h,0d9h,068h,0e9h,068h,0edh,068h,011h,06ah,015h,06ah,019h,06ah,021h,06ah,077h	; 6037  h.h.h.h.j.j.j!jw
	defb 06ah,07bh,06ah,07fh,06ah,083h,06ah,093h,06ah	; 6047  j{j.j.j.j

; ----------------------------------------------------------------------
; DATOS lista_6050: Lo que hay en una pantalla de la capa 2
;   0x6050..0x60c1  (113 bytes)
DATA_lista_6050:
	defb 038h,0adh,061h,0b1h,061h,0b7h,061h,04fh,064h,055h,064h,067h,064h,06bh,064h,06fh	; 6050  8.a.a.aOdUdgdkdo
	defb 064h,073h,064h,077h,064h,0a1h,064h,0a7h,064h,0abh,064h,0afh,064h,09fh,065h,0a3h	; 6060  dsdwd.d.d.d.d.e.
	defb 065h,00fh,066h,0bfh,068h,0c3h,068h,0c9h,068h,0cdh,068h,0d1h,068h,0d5h,068h,0d9h	; 6070  e.f.h.h.h.h.h.h.
	defb 068h,0ddh,068h,0e1h,068h,0e5h,068h,0e9h,068h,0edh,068h,0f1h,068h,0f5h,068h,0f9h	; 6080  h.h.h.h.h.h.h.h.
	defb 068h,0fdh,068h,001h,069h,005h,069h,009h,069h,00dh,069h,011h,069h,015h,069h,019h	; 6090  h.h.i.i.i.i.i.i.
	defb 069h,01dh,069h,021h,069h,027h,069h,02bh,069h,02fh,069h,033h,069h,04bh,069h,04fh	; 60a0  i.i!i'i+i/i3iKiO
	defb 069h,057h,069h,009h,06ah,00dh,06ah,011h,06ah,015h,06ah,019h,06ah,021h,06ah,093h	; 60b0  iWi.j.j.j.j.j!j.
	defb 06ah	; 60c0

; ----------------------------------------------------------------------
; DATOS lista_60C1: Lo que hay en una pantalla de la capa 2
;   0x60c1..0x6134  (115 bytes)
DATA_lista_60C1:
	defb 039h,0b1h,061h,0bfh,068h,0c3h,068h,0c9h,068h,0cdh,068h,0d1h,068h,0d5h,068h,0d9h	; 60c1  9.a.h.h.h.h.h.h.
	defb 068h,0ddh,068h,0e1h,068h,0e5h,068h,0e9h,068h,0edh,068h,0f1h,068h,0f5h,068h,0f9h	; 60d1  h.h.h.h.h.h.h.h.
	defb 068h,0fdh,068h,001h,069h,005h,069h,009h,069h,00dh,069h,011h,069h,015h,069h,019h	; 60e1  h.h.i.i.i.i.i.i.
	defb 069h,01dh,069h,021h,069h,027h,069h,02bh,069h,02fh,069h,033h,069h,037h,069h,03bh	; 60f1  i.i!i'i+i/i3i7i;
	defb 069h,03fh,069h,043h,069h,047h,069h,04bh,069h,04fh,069h,053h,069h,057h,069h,05bh	; 6101  i?iCiGiKiOiSiWi[
	defb 069h,05fh,069h,063h,069h,067h,069h,06bh,069h,06fh,069h,073h,069h,077h,069h,07bh	; 6111  i_icigikioisiwi{
	defb 069h,07fh,069h,083h,069h,087h,069h,08bh,069h,095h,069h,0c5h,069h,0d1h,069h,009h	; 6121  i.i.i.i.i.i.i.i.
	defb 06ah,00dh,06ah	; 6131

; ----------------------------------------------------------------------
; DATOS lista_6134: Lo que hay en una pantalla de la capa 2
;   0x6134..0x61a5  (113 bytes)
DATA_lista_6134:
	defb 038h,0b1h,061h,0d1h,068h,02bh,069h,033h,069h,037h,069h,03bh,069h,03fh,069h,043h	; 6134  8.a.h+i3i7i;i?iC
	defb 069h,047h,069h,04fh,069h,053h,069h,057h,069h,05bh,069h,05fh,069h,063h,069h,067h	; 6144  iGiOiSiWi[i_icig
	defb 069h,06bh,069h,06fh,069h,073h,069h,077h,069h,07bh,069h,07fh,069h,083h,069h,087h	; 6154  ikioisiwi{i.i.i.
	defb 069h,08bh,069h,08fh,069h,095h,069h,099h,069h,09dh,069h,0a1h,069h,0a5h,069h,0a9h	; 6164  i.i.i.i.i.i.i.i.
	defb 069h,0adh,069h,0b1h,069h,0b5h,069h,0b9h,069h,0bdh,069h,0c1h,069h,0c5h,069h,0c9h	; 6174  i.i.i.i.i.i.i.i.
	defb 069h,0cdh,069h,0d1h,069h,0d5h,069h,0d9h,069h,0ddh,069h,0e1h,069h,0e5h,069h,0e9h	; 6184  i.i.i.i.i.i.i.i.
	defb 069h,0edh,069h,0f1h,069h,0f5h,069h,0f9h,069h,0fdh,069h,001h,06ah,005h,06ah,01dh	; 6194  i.i.i.i.i.i.j.j.
	defb 06ah	; 61a4

; ----------------------------------------------------------------------
; DATOS trozo_61A5: El dibujo 16, en X 896 y linea 240
;   0x61a5..0x61a9  (4 bytes)
DATA_trozo_61A5:
	defb 010h,080h,003h,01eh	; 61a5

; ----------------------------------------------------------------------
; DATOS trozo_61A9: El dibujo 10, en X 896 y linea 248
;   0x61a9..0x61ad  (4 bytes)
DATA_trozo_61A9:
	defb 00ah,080h,003h,01fh	; 61a9

; ----------------------------------------------------------------------
; DATOS trozo_61AD: El dibujo 11, en X 5744 y linea 240
;   0x61ad..0x61b1  (4 bytes)
DATA_trozo_61AD:
	defb 00bh,070h,016h,01eh	; 61ad

; ----------------------------------------------------------------------
; DATOS trozo_61B1: El dibujo 16, en X 5808 y linea 232, repetido
;   0x61b1..0x61b7  (6 bytes)
DATA_trozo_61B1:
	defb 010h,0b0h,096h,01dh,068h,001h	; 61b1

; ----------------------------------------------------------------------
; DATOS trozo_61B7: El dibujo 16, en X 5744 y linea 224, repetido
;   0x61b7..0x61bd  (6 bytes)
DATA_trozo_61B7:
	defb 010h,070h,096h,01ch,008h,002h	; 61b7

; ----------------------------------------------------------------------
; DATOS trozo_61BD: El dibujo 16, en X 3824 y linea 224
;   0x61bd..0x61c1  (4 bytes)
DATA_trozo_61BD:
	defb 010h,0f0h,00eh,01ch	; 61bd

; ----------------------------------------------------------------------
; DATOS trozo_61C1: El dibujo 18, en X 5552 y linea 216
;   0x61c1..0x61c5  (4 bytes)
DATA_trozo_61C1:
	defb 012h,0b0h,015h,01bh	; 61c1

; ----------------------------------------------------------------------
; DATOS trozo_61C5: El dibujo 20, en X 5408 y linea 224, repetido
;   0x61c5..0x61cb  (6 bytes)
DATA_trozo_61C5:
	defb 014h,020h,095h,01ch,010h,003h	; 61c5

; ----------------------------------------------------------------------
; DATOS trozo_61CB: El dibujo 20, en X 4560 y linea 224, repetido
;   0x61cb..0x61d1  (6 bytes)
DATA_trozo_61CB:
	defb 014h,0d0h,091h,01ch,018h,003h	; 61cb

; ----------------------------------------------------------------------
; DATOS trozo_61D1: El dibujo 22, en X 4376 y linea 280, repetido
;   0x61d1..0x61d7  (6 bytes)
DATA_trozo_61D1:
	defb 016h,018h,091h,023h,014h,001h	; 61d1

; ----------------------------------------------------------------------
; DATOS trozo_61D7: El dibujo 16, en X 3952 y linea 232, repetido
;   0x61d7..0x61dd  (6 bytes)
DATA_trozo_61D7:
	defb 010h,070h,08fh,01dh,010h,001h	; 61d7

; ----------------------------------------------------------------------
; DATOS trozo_61DD: El dibujo 17, en X 3248 y linea 208
;   0x61dd..0x61e1  (4 bytes)
DATA_trozo_61DD:
	defb 011h,0b0h,00ch,01ah	; 61dd

; ----------------------------------------------------------------------
; DATOS trozo_61E1: El dibujo 16, en X 3056 y linea 232, repetido
;   0x61e1..0x61e7  (6 bytes)
DATA_trozo_61E1:
	defb 010h,0f0h,08bh,01dh,070h,001h	; 61e1

; ----------------------------------------------------------------------
; DATOS trozo_61E7: El dibujo 18, en X 3056 y linea 216
;   0x61e7..0x61eb  (4 bytes)
DATA_trozo_61E7:
	defb 012h,0f0h,00bh,01bh	; 61e7

; ----------------------------------------------------------------------
; DATOS trozo_61EB: El dibujo 11, en X 3056 y linea 240
;   0x61eb..0x61ef  (4 bytes)
DATA_trozo_61EB:
	defb 00bh,0f0h,00bh,01eh	; 61eb

; ----------------------------------------------------------------------
; DATOS trozo_61EF: El dibujo 46, en X 3072 y linea 224
;   0x61ef..0x61f3  (4 bytes)
DATA_trozo_61EF:
	defb 0aeh,000h,00ch,01ch	; 61ef

; ----------------------------------------------------------------------
; DATOS trozo_61F3: El dibujo 17, en X 2928 y linea 208, repetido
;   0x61f3..0x61f9  (6 bytes)
DATA_trozo_61F3:
	defb 011h,070h,08bh,01ah,010h,002h	; 61f3

; ----------------------------------------------------------------------
; DATOS trozo_61F9: El dibujo 22, en X 3016 y linea 280, repetido
;   0x61f9..0x61ff  (6 bytes)
DATA_trozo_61F9:
	defb 016h,0c8h,08bh,023h,008h,001h	; 61f9

; ----------------------------------------------------------------------
; DATOS trozo_61FF: El dibujo 11, en X 3184 y linea 240
;   0x61ff..0x6203  (4 bytes)
DATA_trozo_61FF:
	defb 00bh,070h,00ch,01eh	; 61ff

; ----------------------------------------------------------------------
; DATOS trozo_6203: El dibujo 18, en X 3184 y linea 216
;   0x6203..0x6207  (4 bytes)
DATA_trozo_6203:
	defb 012h,070h,00ch,01bh	; 6203

; ----------------------------------------------------------------------
; DATOS trozo_6207: El dibujo 20, en X 2848 y linea 176, repetido
;   0x6207..0x620d  (6 bytes)
DATA_trozo_6207:
	defb 014h,020h,08bh,016h,00ch,003h	; 6207

; ----------------------------------------------------------------------
; DATOS trozo_620D: El dibujo 16, en X 1088 y linea 240
;   0x620d..0x6211  (4 bytes)
DATA_trozo_620D:
	defb 010h,040h,004h,01eh	; 620d

; ----------------------------------------------------------------------
; DATOS trozo_6211: El dibujo 16, en X 0 y linea 232, repetido
;   0x6211..0x6217  (6 bytes)
DATA_trozo_6211:
	defb 010h,000h,080h,01dh,0c8h,001h	; 6211

; ----------------------------------------------------------------------
; DATOS trozo_6217: El dibujo 17, en X 0 y linea 208
;   0x6217..0x621b  (4 bytes)
DATA_trozo_6217:
	defb 011h,000h,000h,01ah	; 6217

; ----------------------------------------------------------------------
; DATOS trozo_621B: El dibujo 18, en X 64 y linea 216, repetido
;   0x621b..0x6221  (6 bytes)
DATA_trozo_621B:
	defb 012h,040h,080h,01bh,010h,002h	; 621b

; ----------------------------------------------------------------------
; DATOS trozo_6221: El dibujo 17, en X 192 y linea 208
;   0x6221..0x6225  (4 bytes)
DATA_trozo_6221:
	defb 011h,0c0h,000h,01ah	; 6221

; ----------------------------------------------------------------------
; DATOS trozo_6225: El dibujo 16, en X 0 y linea 224
;   0x6225..0x6229  (4 bytes)
DATA_trozo_6225:
	defb 010h,000h,000h,01ch	; 6225

; ----------------------------------------------------------------------
; DATOS trozo_6229: El dibujo 18, en X 256 y linea 216
;   0x6229..0x622d  (4 bytes)
DATA_trozo_6229:
	defb 012h,000h,001h,01bh	; 6229

; ----------------------------------------------------------------------
; DATOS trozo_622D: El dibujo 16, en X 192 y linea 224
;   0x622d..0x6231  (4 bytes)
DATA_trozo_622D:
	defb 010h,0c0h,000h,01ch	; 622d

; ----------------------------------------------------------------------
; DATOS trozo_6231: El dibujo 11, en X 0 y linea 240
;   0x6231..0x6235  (4 bytes)
DATA_trozo_6231:
	defb 00bh,000h,000h,01eh	; 6231

; ----------------------------------------------------------------------
; DATOS trozo_6235: El dibujo 10, en X 64 y linea 248
;   0x6235..0x6239  (4 bytes)
DATA_trozo_6235:
	defb 00ah,040h,000h,01fh	; 6235

; ----------------------------------------------------------------------
; DATOS trozo_6239: El dibujo 10, en X 128 y linea 248
;   0x6239..0x623d  (4 bytes)
DATA_trozo_6239:
	defb 00ah,080h,000h,01fh	; 6239

; ----------------------------------------------------------------------
; DATOS trozo_623D: El dibujo 16, en X 64 y linea 240, repetido
;   0x623d..0x6243  (6 bytes)
DATA_trozo_623D:
	defb 010h,040h,080h,01eh,010h,001h	; 623d

; ----------------------------------------------------------------------
; DATOS trozo_6243: El dibujo 12, en X 0 y linea 216
;   0x6243..0x6247  (4 bytes)
DATA_trozo_6243:
	defb 00ch,000h,000h,01bh	; 6243

; ----------------------------------------------------------------------
; DATOS trozo_6247: El dibujo 13, en X 8 y linea 208
;   0x6247..0x624b  (4 bytes)
DATA_trozo_6247:
	defb 00dh,008h,000h,01ah	; 6247

; ----------------------------------------------------------------------
; DATOS trozo_624B: El dibujo 12, en X 88 y linea 224
;   0x624b..0x624f  (4 bytes)
DATA_trozo_624B:
	defb 00ch,058h,000h,01ch	; 624b

; ----------------------------------------------------------------------
; DATOS trozo_624F: El dibujo 0, en X 16 y linea 184
;   0x624f..0x6253  (4 bytes)
DATA_trozo_624F:
	defb 000h,010h,000h,017h	; 624f

; ----------------------------------------------------------------------
; DATOS trozo_6253: El dibujo 1, en X 16 y linea 176
;   0x6253..0x6257  (4 bytes)
DATA_trozo_6253:
	defb 001h,010h,000h,016h	; 6253

; ----------------------------------------------------------------------
; DATOS trozo_6257: El dibujo 0, en X 16 y linea 152
;   0x6257..0x625b  (4 bytes)
DATA_trozo_6257:
	defb 000h,010h,000h,013h	; 6257

; ----------------------------------------------------------------------
; DATOS trozo_625B: El dibujo 8, en X 16 y linea 144
;   0x625b..0x625f  (4 bytes)
DATA_trozo_625B:
	defb 008h,010h,000h,012h	; 625b

; ----------------------------------------------------------------------
; DATOS trozo_625F: El dibujo 14, en X 96 y linea 216
;   0x625f..0x6263  (4 bytes)
DATA_trozo_625F:
	defb 00eh,060h,000h,01bh	; 625f

; ----------------------------------------------------------------------
; DATOS trozo_6263: El dibujo 9, en X 56 y linea 144
;   0x6263..0x6267  (4 bytes)
DATA_trozo_6263:
	defb 009h,038h,000h,012h	; 6263

; ----------------------------------------------------------------------
; DATOS trozo_6267: El dibujo 19, en X 48 y linea 224
;   0x6267..0x626b  (4 bytes)
DATA_trozo_6267:
	defb 013h,030h,000h,01ch	; 6267

; ----------------------------------------------------------------------
; DATOS trozo_626B: El dibujo 12, en X 208 y linea 216
;   0x626b..0x626f  (4 bytes)
DATA_trozo_626B:
	defb 00ch,0d0h,000h,01bh	; 626b

; ----------------------------------------------------------------------
; DATOS trozo_626F: El dibujo 13, en X 216 y linea 208
;   0x626f..0x6273  (4 bytes)
DATA_trozo_626F:
	defb 00dh,0d8h,000h,01ah	; 626f

; ----------------------------------------------------------------------
; DATOS trozo_6273: El dibujo 5, en X 224 y linea 144
;   0x6273..0x6277  (4 bytes)
DATA_trozo_6273:
	defb 005h,0e0h,000h,012h	; 6273

; ----------------------------------------------------------------------
; DATOS trozo_6277: El dibujo 8, en X 224 y linea 152
;   0x6277..0x627b  (4 bytes)
DATA_trozo_6277:
	defb 008h,0e0h,000h,013h	; 6277

; ----------------------------------------------------------------------
; DATOS trozo_627B: El dibujo 0, en X 224 y linea 160, repetido
;   0x627b..0x6281  (6 bytes)
DATA_trozo_627B:
	defb 000h,0e0h,080h,014h,003h,006h	; 627b

; ----------------------------------------------------------------------
; DATOS trozo_6281: El dibujo 4, en X 184 y linea 144
;   0x6281..0x6285  (4 bytes)
DATA_trozo_6281:
	defb 004h,0b8h,000h,012h	; 6281

; ----------------------------------------------------------------------
; DATOS trozo_6285: El dibujo 6, en X 248 y linea 144
;   0x6285..0x6289  (4 bytes)
DATA_trozo_6285:
	defb 006h,0f8h,000h,012h	; 6285

; ----------------------------------------------------------------------
; DATOS trozo_6289: El dibujo 7, en X 184 y linea 152
;   0x6289..0x628d  (4 bytes)
DATA_trozo_6289:
	defb 007h,0b8h,000h,013h	; 6289

; ----------------------------------------------------------------------
; DATOS trozo_628D: El dibujo 9, en X 256 y linea 152
;   0x628d..0x6291  (4 bytes)
DATA_trozo_628D:
	defb 009h,000h,001h,013h	; 628d

; ----------------------------------------------------------------------
; DATOS trozo_6291: El dibujo 15, en X 152 y linea 232
;   0x6291..0x6295  (4 bytes)
DATA_trozo_6291:
	defb 00fh,098h,000h,01dh	; 6291

; ----------------------------------------------------------------------
; DATOS trozo_6295: El dibujo 17, en X 320 y linea 208
;   0x6295..0x6299  (4 bytes)
DATA_trozo_6295:
	defb 011h,040h,001h,01ah	; 6295

; ----------------------------------------------------------------------
; DATOS trozo_6299: El dibujo 18, en X 384 y linea 216
;   0x6299..0x629d  (4 bytes)
DATA_trozo_6299:
	defb 012h,080h,001h,01bh	; 6299

; ----------------------------------------------------------------------
; DATOS trozo_629D: El dibujo 16, en X 320 y linea 224
;   0x629d..0x62a1  (4 bytes)
DATA_trozo_629D:
	defb 010h,040h,001h,01ch	; 629d

; ----------------------------------------------------------------------
; DATOS trozo_62A1: El dibujo 13, en X 336 y linea 208
;   0x62a1..0x62a5  (4 bytes)
DATA_trozo_62A1:
	defb 00dh,050h,001h,01ah	; 62a1

; ----------------------------------------------------------------------
; DATOS trozo_62A5: El dibujo 12, en X 328 y linea 216
;   0x62a5..0x62a9  (4 bytes)
DATA_trozo_62A5:
	defb 00ch,048h,001h,01bh	; 62a5

; ----------------------------------------------------------------------
; DATOS trozo_62A9: El dibujo 11, en X 192 y linea 240
;   0x62a9..0x62ad  (4 bytes)
DATA_trozo_62A9:
	defb 00bh,0c0h,000h,01eh	; 62a9

; ----------------------------------------------------------------------
; DATOS trozo_62AD: El dibujo 10, en X 256 y linea 248
;   0x62ad..0x62b1  (4 bytes)
DATA_trozo_62AD:
	defb 00ah,000h,001h,01fh	; 62ad

; ----------------------------------------------------------------------
; DATOS trozo_62B1: El dibujo 11, en X 320 y linea 240
;   0x62b1..0x62b5  (4 bytes)
DATA_trozo_62B1:
	defb 00bh,040h,001h,01eh	; 62b1

; ----------------------------------------------------------------------
; DATOS trozo_62B5: El dibujo 16, en X 256 y linea 240
;   0x62b5..0x62b9  (4 bytes)
DATA_trozo_62B5:
	defb 010h,000h,001h,01eh	; 62b5

; ----------------------------------------------------------------------
; DATOS trozo_62B9: El dibujo 1, en X 344 y linea 200
;   0x62b9..0x62bd  (4 bytes)
DATA_trozo_62B9:
	defb 001h,058h,001h,019h	; 62b9

; ----------------------------------------------------------------------
; DATOS trozo_62BD: El dibujo 0, en X 344 y linea 176
;   0x62bd..0x62c1  (4 bytes)
DATA_trozo_62BD:
	defb 000h,058h,001h,016h	; 62bd

; ----------------------------------------------------------------------
; DATOS trozo_62C1: El dibujo 1, en X 344 y linea 168
;   0x62c1..0x62c5  (4 bytes)
DATA_trozo_62C1:
	defb 001h,058h,001h,015h	; 62c1

; ----------------------------------------------------------------------
; DATOS trozo_62C5: El dibujo 0, en X 344 y linea 144
;   0x62c5..0x62c9  (4 bytes)
DATA_trozo_62C5:
	defb 000h,058h,001h,012h	; 62c5

; ----------------------------------------------------------------------
; DATOS trozo_62C9: El dibujo 10, en X 384 y linea 248
;   0x62c9..0x62cd  (4 bytes)
DATA_trozo_62C9:
	defb 00ah,080h,001h,01fh	; 62c9

; ----------------------------------------------------------------------
; DATOS trozo_62CD: El dibujo 16, en X 384 y linea 240
;   0x62cd..0x62d1  (4 bytes)
DATA_trozo_62CD:
	defb 010h,080h,001h,01eh	; 62cd

; ----------------------------------------------------------------------
; DATOS trozo_62D1: El dibujo 11, en X 448 y linea 240
;   0x62d1..0x62d5  (4 bytes)
DATA_trozo_62D1:
	defb 00bh,0c0h,001h,01eh	; 62d1

; ----------------------------------------------------------------------
; DATOS trozo_62D5: El dibujo 17, en X 448 y linea 208
;   0x62d5..0x62d9  (4 bytes)
DATA_trozo_62D5:
	defb 011h,0c0h,001h,01ah	; 62d5

; ----------------------------------------------------------------------
; DATOS trozo_62D9: El dibujo 16, en X 448 y linea 224
;   0x62d9..0x62dd  (4 bytes)
DATA_trozo_62D9:
	defb 010h,0c0h,001h,01ch	; 62d9

; ----------------------------------------------------------------------
; DATOS trozo_62DD: El dibujo 19, en X 392 y linea 232
;   0x62dd..0x62e1  (4 bytes)
DATA_trozo_62DD:
	defb 013h,088h,001h,01dh	; 62dd

; ----------------------------------------------------------------------
; DATOS trozo_62E1: El dibujo 14, en X 472 y linea 208
;   0x62e1..0x62e5  (4 bytes)
DATA_trozo_62E1:
	defb 00eh,0d8h,001h,01ah	; 62e1

; ----------------------------------------------------------------------
; DATOS trozo_62E5: El dibujo 12, en X 464 y linea 216
;   0x62e5..0x62e9  (4 bytes)
DATA_trozo_62E5:
	defb 00ch,0d0h,001h,01bh	; 62e5

; ----------------------------------------------------------------------
; DATOS trozo_62E9: El dibujo 17, en X 512 y linea 208
;   0x62e9..0x62ed  (4 bytes)
DATA_trozo_62E9:
	defb 011h,000h,002h,01ah	; 62e9

; ----------------------------------------------------------------------
; DATOS trozo_62ED: El dibujo 18, en X 576 y linea 216, repetido
;   0x62ed..0x62f3  (6 bytes)
DATA_trozo_62ED:
	defb 012h,040h,082h,01bh,010h,002h	; 62ed

; ----------------------------------------------------------------------
; DATOS trozo_62F3: El dibujo 16, en X 512 y linea 224
;   0x62f3..0x62f7  (4 bytes)
DATA_trozo_62F3:
	defb 010h,000h,002h,01ch	; 62f3

; ----------------------------------------------------------------------
; DATOS trozo_62F7: El dibujo 13, en X 600 y linea 216
;   0x62f7..0x62fb  (4 bytes)
DATA_trozo_62F7:
	defb 00dh,058h,002h,01bh	; 62f7

; ----------------------------------------------------------------------
; DATOS trozo_62FB: El dibujo 12, en X 592 y linea 224
;   0x62fb..0x62ff  (4 bytes)
DATA_trozo_62FB:
	defb 00ch,050h,002h,01ch	; 62fb

; ----------------------------------------------------------------------
; DATOS trozo_62FF: El dibujo 5, en X 608 y linea 144
;   0x62ff..0x6303  (4 bytes)
DATA_trozo_62FF:
	defb 005h,060h,002h,012h	; 62ff

; ----------------------------------------------------------------------
; DATOS trozo_6303: El dibujo 8, en X 608 y linea 152
;   0x6303..0x6307  (4 bytes)
DATA_trozo_6303:
	defb 008h,060h,002h,013h	; 6303

; ----------------------------------------------------------------------
; DATOS trozo_6307: El dibujo 0, en X 608 y linea 160
;   0x6307..0x630b  (4 bytes)
DATA_trozo_6307:
	defb 000h,060h,002h,014h	; 6307

; ----------------------------------------------------------------------
; DATOS trozo_630B: El dibujo 1, en X 608 y linea 184
;   0x630b..0x630f  (4 bytes)
DATA_trozo_630B:
	defb 001h,060h,002h,017h	; 630b

; ----------------------------------------------------------------------
; DATOS trozo_630F: El dibujo 0, en X 608 y linea 192
;   0x630f..0x6313  (4 bytes)
DATA_trozo_630F:
	defb 000h,060h,002h,018h	; 630f

; ----------------------------------------------------------------------
; DATOS trozo_6313: El dibujo 4, en X 568 y linea 144
;   0x6313..0x6317  (4 bytes)
DATA_trozo_6313:
	defb 004h,038h,002h,012h	; 6313

; ----------------------------------------------------------------------
; DATOS trozo_6317: El dibujo 6, en X 632 y linea 144
;   0x6317..0x631b  (4 bytes)
DATA_trozo_6317:
	defb 006h,078h,002h,012h	; 6317

; ----------------------------------------------------------------------
; DATOS trozo_631B: El dibujo 7, en X 568 y linea 152
;   0x631b..0x631f  (4 bytes)
DATA_trozo_631B:
	defb 007h,038h,002h,013h	; 631b

; ----------------------------------------------------------------------
; DATOS trozo_631F: El dibujo 9, en X 640 y linea 152
;   0x631f..0x6323  (4 bytes)
DATA_trozo_631F:
	defb 009h,080h,002h,013h	; 631f

; ----------------------------------------------------------------------
; DATOS trozo_6323: El dibujo 10, en X 512 y linea 248
;   0x6323..0x6327  (4 bytes)
DATA_trozo_6323:
	defb 00ah,000h,002h,01fh	; 6323

; ----------------------------------------------------------------------
; DATOS trozo_6327: El dibujo 11, en X 576 y linea 240
;   0x6327..0x632b  (4 bytes)
DATA_trozo_6327:
	defb 00bh,040h,002h,01eh	; 6327

; ----------------------------------------------------------------------
; DATOS trozo_632B: El dibujo 16, en X 512 y linea 240
;   0x632b..0x632f  (4 bytes)
DATA_trozo_632B:
	defb 010h,000h,002h,01eh	; 632b

; ----------------------------------------------------------------------
; DATOS trozo_632F: El dibujo 16, en X 640 y linea 240
;   0x632f..0x6333  (4 bytes)
DATA_trozo_632F:
	defb 010h,080h,002h,01eh	; 632f

; ----------------------------------------------------------------------
; DATOS trozo_6333: El dibujo 15, en X 536 y linea 232
;   0x6333..0x6337  (4 bytes)
DATA_trozo_6333:
	defb 00fh,018h,002h,01dh	; 6333

; ----------------------------------------------------------------------
; DATOS trozo_6337: El dibujo 17, en X 704 y linea 208
;   0x6337..0x633b  (4 bytes)
DATA_trozo_6337:
	defb 011h,0c0h,002h,01ah	; 6337

; ----------------------------------------------------------------------
; DATOS trozo_633B: El dibujo 16, en X 704 y linea 224
;   0x633b..0x633f  (4 bytes)
DATA_trozo_633B:
	defb 010h,0c0h,002h,01ch	; 633b

; ----------------------------------------------------------------------
; DATOS trozo_633F: El dibujo 12, en X 720 y linea 216
;   0x633f..0x6343  (4 bytes)
DATA_trozo_633F:
	defb 00ch,0d0h,002h,01bh	; 633f

; ----------------------------------------------------------------------
; DATOS trozo_6343: El dibujo 13, en X 728 y linea 208
;   0x6343..0x6347  (4 bytes)
DATA_trozo_6343:
	defb 00dh,0d8h,002h,01ah	; 6343

; ----------------------------------------------------------------------
; DATOS trozo_6347: El dibujo 8, en X 736 y linea 144
;   0x6347..0x634b  (4 bytes)
DATA_trozo_6347:
	defb 008h,0e0h,002h,012h	; 6347

; ----------------------------------------------------------------------
; DATOS trozo_634B: El dibujo 0, en X 736 y linea 152
;   0x634b..0x634f  (4 bytes)
DATA_trozo_634B:
	defb 000h,0e0h,002h,013h	; 634b

; ----------------------------------------------------------------------
; DATOS trozo_634F: El dibujo 1, en X 736 y linea 176
;   0x634f..0x6353  (4 bytes)
DATA_trozo_634F:
	defb 001h,0e0h,002h,016h	; 634f

; ----------------------------------------------------------------------
; DATOS trozo_6353: El dibujo 0, en X 736 y linea 184
;   0x6353..0x6357  (4 bytes)
DATA_trozo_6353:
	defb 000h,0e0h,002h,017h	; 6353

; ----------------------------------------------------------------------
; DATOS trozo_6357: El dibujo 7, en X 696 y linea 144
;   0x6357..0x635b  (4 bytes)
DATA_trozo_6357:
	defb 007h,0b8h,002h,012h	; 6357

; ----------------------------------------------------------------------
; DATOS trozo_635B: El dibujo 9, en X 768 y linea 144
;   0x635b..0x635f  (4 bytes)
DATA_trozo_635B:
	defb 009h,000h,003h,012h	; 635b

; ----------------------------------------------------------------------
; DATOS trozo_635F: El dibujo 18, en X 768 y linea 216
;   0x635f..0x6363  (4 bytes)
DATA_trozo_635F:
	defb 012h,000h,003h,01bh	; 635f

; ----------------------------------------------------------------------
; DATOS trozo_6363: El dibujo 17, en X 832 y linea 208
;   0x6363..0x6367  (4 bytes)
DATA_trozo_6363:
	defb 011h,040h,003h,01ah	; 6363

; ----------------------------------------------------------------------
; DATOS trozo_6367: El dibujo 16, en X 832 y linea 224
;   0x6367..0x636b  (4 bytes)
DATA_trozo_6367:
	defb 010h,040h,003h,01ch	; 6367

; ----------------------------------------------------------------------
; DATOS trozo_636B: El dibujo 19, en X 848 y linea 224
;   0x636b..0x636f  (4 bytes)
DATA_trozo_636B:
	defb 013h,050h,003h,01ch	; 636b

; ----------------------------------------------------------------------
; DATOS trozo_636F: El dibujo 18, en X 896 y linea 216
;   0x636f..0x6373  (4 bytes)
DATA_trozo_636F:
	defb 012h,080h,003h,01bh	; 636f

; ----------------------------------------------------------------------
; DATOS trozo_6373: El dibujo 17, en X 1536 y linea 208
;   0x6373..0x6377  (4 bytes)
DATA_trozo_6373:
	defb 011h,000h,006h,01ah	; 6373

; ----------------------------------------------------------------------
; DATOS trozo_6377: El dibujo 16, en X 1536 y linea 224
;   0x6377..0x637b  (4 bytes)
DATA_trozo_6377:
	defb 010h,000h,006h,01ch	; 6377

; ----------------------------------------------------------------------
; DATOS trozo_637B: El dibujo 16, en X 1536 y linea 240
;   0x637b..0x637f  (4 bytes)
DATA_trozo_637B:
	defb 010h,000h,006h,01eh	; 637b

; ----------------------------------------------------------------------
; DATOS trozo_637F: El dibujo 18, en X 1600 y linea 216
;   0x637f..0x6383  (4 bytes)
DATA_trozo_637F:
	defb 012h,040h,006h,01bh	; 637f

; ----------------------------------------------------------------------
; DATOS trozo_6383: El dibujo 17, en X 1664 y linea 208
;   0x6383..0x6387  (4 bytes)
DATA_trozo_6383:
	defb 011h,080h,006h,01ah	; 6383

; ----------------------------------------------------------------------
; DATOS trozo_6387: El dibujo 18, en X 1728 y linea 216
;   0x6387..0x638b  (4 bytes)
DATA_trozo_6387:
	defb 012h,0c0h,006h,01bh	; 6387

; ----------------------------------------------------------------------
; DATOS trozo_638B: El dibujo 17, en X 1792 y linea 208
;   0x638b..0x638f  (4 bytes)
DATA_trozo_638B:
	defb 011h,000h,007h,01ah	; 638b

; ----------------------------------------------------------------------
; DATOS trozo_638F: El dibujo 20, en X 1552 y linea 224, repetido
;   0x638f..0x6395  (6 bytes)
DATA_trozo_638F:
	defb 014h,010h,086h,01ch,034h,003h	; 638f

; ----------------------------------------------------------------------
; DATOS trozo_6395: El dibujo 4, en X 1608 y linea 144
;   0x6395..0x6399  (4 bytes)
DATA_trozo_6395:
	defb 004h,048h,006h,012h	; 6395

; ----------------------------------------------------------------------
; DATOS trozo_6399: El dibujo 6, en X 1672 y linea 144
;   0x6399..0x639d  (4 bytes)
DATA_trozo_6399:
	defb 006h,088h,006h,012h	; 6399

; ----------------------------------------------------------------------
; DATOS trozo_639D: El dibujo 7, en X 1608 y linea 152
;   0x639d..0x63a1  (4 bytes)
DATA_trozo_639D:
	defb 007h,048h,006h,013h	; 639d

; ----------------------------------------------------------------------
; DATOS trozo_63A1: El dibujo 8, en X 1648 y linea 152
;   0x63a1..0x63a5  (4 bytes)
DATA_trozo_63A1:
	defb 008h,070h,006h,013h	; 63a1

; ----------------------------------------------------------------------
; DATOS trozo_63A5: El dibujo 9, en X 1680 y linea 152
;   0x63a5..0x63a9  (4 bytes)
DATA_trozo_63A5:
	defb 009h,090h,006h,013h	; 63a5

; ----------------------------------------------------------------------
; DATOS trozo_63A9: El dibujo 0, en X 1648 y linea 160
;   0x63a9..0x63ad  (4 bytes)
DATA_trozo_63A9:
	defb 000h,070h,006h,014h	; 63a9

; ----------------------------------------------------------------------
; DATOS trozo_63AD: El dibujo 1, en X 1648 y linea 184
;   0x63ad..0x63b1  (4 bytes)
DATA_trozo_63AD:
	defb 001h,070h,006h,017h	; 63ad

; ----------------------------------------------------------------------
; DATOS trozo_63B1: El dibujo 0, en X 1648 y linea 192
;   0x63b1..0x63b5  (4 bytes)
DATA_trozo_63B1:
	defb 000h,070h,006h,018h	; 63b1

; ----------------------------------------------------------------------
; DATOS trozo_63B5: El dibujo 1, en X 1648 y linea 216
;   0x63b5..0x63b9  (4 bytes)
DATA_trozo_63B5:
	defb 001h,070h,006h,01bh	; 63b5

; ----------------------------------------------------------------------
; DATOS trozo_63B9: El dibujo 20, en X 1872 y linea 176, repetido
;   0x63b9..0x63bf  (6 bytes)
DATA_trozo_63B9:
	defb 014h,050h,087h,016h,01ch,003h	; 63b9

; ----------------------------------------------------------------------
; DATOS trozo_63BF: El dibujo 23, en X 1552 y linea 248, repetido
;   0x63bf..0x63c5  (6 bytes)
DATA_trozo_63BF:
	defb 017h,010h,086h,01fh,01ch,004h	; 63bf

; ----------------------------------------------------------------------
; DATOS trozo_63C5: El dibujo 23, en X 1872 y linea 200, repetido
;   0x63c5..0x63cb  (6 bytes)
DATA_trozo_63C5:
	defb 017h,050h,087h,019h,00ch,004h	; 63c5

; ----------------------------------------------------------------------
; DATOS trozo_63CB: El dibujo 21, en X 2384 y linea 248, repetido
;   0x63cb..0x63d1  (6 bytes)
DATA_trozo_63CB:
	defb 015h,050h,089h,01fh,012h,004h	; 63cb

; ----------------------------------------------------------------------
; DATOS trozo_63D1: El dibujo 20, en X 2528 y linea 224, repetido
;   0x63d1..0x63d7  (6 bytes)
DATA_trozo_63D1:
	defb 014h,0e0h,089h,01ch,024h,003h	; 63d1

; ----------------------------------------------------------------------
; DATOS trozo_63D7: El dibujo 23, en X 2528 y linea 248, repetido
;   0x63d7..0x63dd  (6 bytes)
DATA_trozo_63D7:
	defb 017h,0e0h,089h,01fh,00ch,004h	; 63d7

; ----------------------------------------------------------------------
; DATOS trozo_63DD: El dibujo 23, en X 2720 y linea 200, repetido
;   0x63dd..0x63e3  (6 bytes)
DATA_trozo_63DD:
	defb 017h,0a0h,08ah,019h,00ch,004h	; 63dd

; ----------------------------------------------------------------------
; DATOS trozo_63E3: El dibujo 20, en X 2720 y linea 176, repetido
;   0x63e3..0x63e9  (6 bytes)
DATA_trozo_63E3:
	defb 014h,0a0h,08ah,016h,00ch,003h	; 63e3

; ----------------------------------------------------------------------
; DATOS trozo_63E9: El dibujo 23, en X 2848 y linea 152
;   0x63e9..0x63ed  (4 bytes)
DATA_trozo_63E9:
	defb 017h,020h,00bh,013h	; 63e9

; ----------------------------------------------------------------------
; DATOS trozo_63ED: El dibujo 20, en X 2784 y linea 128, repetido
;   0x63ed..0x63f3  (6 bytes)
DATA_trozo_63ED:
	defb 014h,0e0h,08ah,010h,00ch,003h	; 63ed

; ----------------------------------------------------------------------
; DATOS trozo_63F3: El dibujo 23, en X 1808 y linea 248, repetido
;   0x63f3..0x63f9  (6 bytes)
DATA_trozo_63F3:
	defb 017h,010h,087h,01fh,014h,004h	; 63f3

; ----------------------------------------------------------------------
; DATOS trozo_63F9: El dibujo 20, en X 2000 y linea 224, repetido
;   0x63f9..0x63ff  (6 bytes)
DATA_trozo_63F9:
	defb 014h,0d0h,087h,01ch,030h,003h	; 63f9

; ----------------------------------------------------------------------
; DATOS trozo_63FF: El dibujo 23, en X 2000 y linea 200, repetido
;   0x63ff..0x6405  (6 bytes)
DATA_trozo_63FF:
	defb 017h,0d0h,087h,019h,00ch,004h	; 63ff

; ----------------------------------------------------------------------
; DATOS trozo_6405: El dibujo 23, en X 2000 y linea 248, repetido
;   0x6405..0x640b  (6 bytes)
DATA_trozo_6405:
	defb 017h,0d0h,087h,01fh,030h,004h	; 6405

; ----------------------------------------------------------------------
; DATOS trozo_640B: El dibujo 22, en X 2008 y linea 280, repetido
;   0x640b..0x6411  (6 bytes)
DATA_trozo_640B:
	defb 016h,0d8h,087h,023h,050h,001h	; 640b

; ----------------------------------------------------------------------
; DATOS trozo_6411: El dibujo 23, en X 2656 y linea 248, repetido
;   0x6411..0x6417  (6 bytes)
DATA_trozo_6411:
	defb 017h,060h,08ah,01fh,014h,004h	; 6411

; ----------------------------------------------------------------------
; DATOS trozo_6417: El dibujo 22, en X 2664 y linea 280, repetido
;   0x6417..0x641d  (6 bytes)
DATA_trozo_6417:
	defb 016h,068h,08ah,023h,014h,001h	; 6417

; ----------------------------------------------------------------------
; DATOS trozo_641D: El dibujo 20, en X 2848 y linea 224, repetido
;   0x641d..0x6423  (6 bytes)
DATA_trozo_641D:
	defb 014h,020h,08bh,01ch,01ch,003h	; 641d

; ----------------------------------------------------------------------
; DATOS trozo_6423: El dibujo 23, en X 2848 y linea 200, repetido
;   0x6423..0x6429  (6 bytes)
DATA_trozo_6423:
	defb 017h,020h,08bh,019h,00ch,004h	; 6423

; ----------------------------------------------------------------------
; DATOS trozo_6429: El dibujo 23, en X 2848 y linea 248, repetido
;   0x6429..0x642f  (6 bytes)
DATA_trozo_6429:
	defb 017h,020h,08bh,01fh,010h,004h	; 6429

; ----------------------------------------------------------------------
; DATOS trozo_642F: El dibujo 22, en X 2856 y linea 280, repetido
;   0x642f..0x6435  (6 bytes)
DATA_trozo_642F:
	defb 016h,028h,08bh,023h,010h,001h	; 642f

; ----------------------------------------------------------------------
; DATOS trozo_6435: El dibujo 25, en X 2816 y linea 152
;   0x6435..0x6439  (4 bytes)
DATA_trozo_6435:
	defb 019h,000h,00bh,013h	; 6435

; ----------------------------------------------------------------------
; DATOS trozo_6439: El dibujo 25, en X 2624 y linea 248
;   0x6439..0x643d  (4 bytes)
DATA_trozo_6439:
	defb 019h,040h,00ah,01fh	; 6439

; ----------------------------------------------------------------------
; DATOS trozo_643D: El dibujo 25, en X 1968 y linea 200
;   0x643d..0x6441  (4 bytes)
DATA_trozo_643D:
	defb 019h,0b0h,007h,019h	; 643d

; ----------------------------------------------------------------------
; DATOS trozo_6441: El dibujo 25, en X 1776 y linea 248
;   0x6441..0x6445  (4 bytes)
DATA_trozo_6441:
	defb 019h,0f0h,006h,01fh	; 6441

; ----------------------------------------------------------------------
; DATOS trozo_6445: El dibujo 20, en X 5536 y linea 176, repetido
;   0x6445..0x644b  (6 bytes)
DATA_trozo_6445:
	defb 014h,0a0h,095h,016h,004h,003h	; 6445

; ----------------------------------------------------------------------
; DATOS trozo_644B: El dibujo 25, en X 5536 y linea 200
;   0x644b..0x644f  (4 bytes)
DATA_trozo_644B:
	defb 019h,0a0h,015h,019h	; 644b

; ----------------------------------------------------------------------
; DATOS trozo_644F: El dibujo 22, en X 5576 y linea 280, repetido
;   0x644f..0x6455  (6 bytes)
DATA_trozo_644F:
	defb 016h,0c8h,095h,023h,018h,001h	; 644f

; ----------------------------------------------------------------------
; DATOS trozo_6455: El dibujo 23, en X 5568 y linea 248, repetido
;   0x6455..0x645b  (6 bytes)
DATA_trozo_6455:
	defb 017h,0c0h,095h,01fh,018h,004h	; 6455

; ----------------------------------------------------------------------
; DATOS trozo_645B: El dibujo 22, en X 1544 y linea 280, repetido
;   0x645b..0x6461  (6 bytes)
DATA_trozo_645B:
	defb 016h,008h,086h,023h,01ch,001h	; 645b

; ----------------------------------------------------------------------
; DATOS trozo_6461: El dibujo 22, en X 1816 y linea 280, repetido
;   0x6461..0x6467  (6 bytes)
DATA_trozo_6461:
	defb 016h,018h,087h,023h,014h,001h	; 6461

; ----------------------------------------------------------------------
; DATOS trozo_6467: El dibujo 18, en X 5808 y linea 216
;   0x6467..0x646b  (4 bytes)
DATA_trozo_6467:
	defb 012h,0b0h,016h,01bh	; 6467

; ----------------------------------------------------------------------
; DATOS trozo_646B: El dibujo 17, en X 5744 y linea 208
;   0x646b..0x646f  (4 bytes)
DATA_trozo_646B:
	defb 011h,070h,016h,01ah	; 646b

; ----------------------------------------------------------------------
; DATOS trozo_646F: El dibujo 18, en X 5680 y linea 216
;   0x646f..0x6473  (4 bytes)
DATA_trozo_646F:
	defb 012h,030h,016h,01bh	; 646f

; ----------------------------------------------------------------------
; DATOS trozo_6473: El dibujo 17, en X 5616 y linea 208
;   0x6473..0x6477  (4 bytes)
DATA_trozo_6473:
	defb 011h,0f0h,015h,01ah	; 6473

; ----------------------------------------------------------------------
; DATOS trozo_6477: El dibujo 20, en X 5568 y linea 224, repetido
;   0x6477..0x647d  (6 bytes)
DATA_trozo_6477:
	defb 014h,0c0h,095h,01ch,018h,003h	; 6477

; ----------------------------------------------------------------------
; DATOS trozo_647D: El dibujo 17, en X 3376 y linea 208
;   0x647d..0x6481  (4 bytes)
DATA_trozo_647D:
	defb 011h,030h,00dh,01ah	; 647d

; ----------------------------------------------------------------------
; DATOS trozo_6481: El dibujo 17, en X 3504 y linea 208
;   0x6481..0x6485  (4 bytes)
DATA_trozo_6481:
	defb 011h,0b0h,00dh,01ah	; 6481

; ----------------------------------------------------------------------
; DATOS trozo_6485: El dibujo 17, en X 3632 y linea 208
;   0x6485..0x6489  (4 bytes)
DATA_trozo_6485:
	defb 011h,030h,00eh,01ah	; 6485

; ----------------------------------------------------------------------
; DATOS trozo_6489: El dibujo 16, en X 3376 y linea 224
;   0x6489..0x648d  (4 bytes)
DATA_trozo_6489:
	defb 010h,030h,00dh,01ch	; 6489

; ----------------------------------------------------------------------
; DATOS trozo_648D: El dibujo 18, en X 3440 y linea 216
;   0x648d..0x6491  (4 bytes)
DATA_trozo_648D:
	defb 012h,070h,00dh,01bh	; 648d

; ----------------------------------------------------------------------
; DATOS trozo_6491: El dibujo 18, en X 3568 y linea 216
;   0x6491..0x6495  (4 bytes)
DATA_trozo_6491:
	defb 012h,0f0h,00dh,01bh	; 6491

; ----------------------------------------------------------------------
; DATOS trozo_6495: El dibujo 16, en X 3504 y linea 224
;   0x6495..0x6499  (4 bytes)
DATA_trozo_6495:
	defb 010h,0b0h,00dh,01ch	; 6495

; ----------------------------------------------------------------------
; DATOS trozo_6499: El dibujo 16, en X 3632 y linea 224
;   0x6499..0x649d  (4 bytes)
DATA_trozo_6499:
	defb 010h,030h,00eh,01ch	; 6499

; ----------------------------------------------------------------------
; DATOS trozo_649D: El dibujo 14, en X 3264 y linea 208
;   0x649d..0x64a1  (4 bytes)
DATA_trozo_649D:
	defb 00eh,0c0h,00ch,01ah	; 649d

; ----------------------------------------------------------------------
; DATOS trozo_64A1: El dibujo 0, en X 5640 y linea 136, repetido
;   0x64a1..0x64a7  (6 bytes)
DATA_trozo_64A1:
	defb 000h,008h,096h,011h,003h,006h	; 64a1

; ----------------------------------------------------------------------
; DATOS trozo_64A7: El dibujo 1, en X 5640 y linea 184
;   0x64a7..0x64ab  (4 bytes)
DATA_trozo_64A7:
	defb 001h,008h,016h,017h	; 64a7

; ----------------------------------------------------------------------
; DATOS trozo_64AB: El dibujo 0, en X 5640 y linea 192
;   0x64ab..0x64af  (4 bytes)
DATA_trozo_64AB:
	defb 000h,008h,016h,018h	; 64ab

; ----------------------------------------------------------------------
; DATOS trozo_64AF: El dibujo 1, en X 5640 y linea 216
;   0x64af..0x64b3  (4 bytes)
DATA_trozo_64AF:
	defb 001h,008h,016h,01bh	; 64af

; ----------------------------------------------------------------------
; DATOS trozo_64B3: El dibujo 13, en X 3456 y linea 216
;   0x64b3..0x64b7  (4 bytes)
DATA_trozo_64B3:
	defb 00dh,080h,00dh,01bh	; 64b3

; ----------------------------------------------------------------------
; DATOS trozo_64B7: El dibujo 12, en X 3448 y linea 224
;   0x64b7..0x64bb  (4 bytes)
DATA_trozo_64B7:
	defb 00ch,078h,00dh,01ch	; 64b7

; ----------------------------------------------------------------------
; DATOS trozo_64BB: El dibujo 4, en X 3424 y linea 144
;   0x64bb..0x64bf  (4 bytes)
DATA_trozo_64BB:
	defb 004h,060h,00dh,012h	; 64bb

; ----------------------------------------------------------------------
; DATOS trozo_64BF: El dibujo 5, en X 3464 y linea 144
;   0x64bf..0x64c3  (4 bytes)
DATA_trozo_64BF:
	defb 005h,088h,00dh,012h	; 64bf

; ----------------------------------------------------------------------
; DATOS trozo_64C3: El dibujo 6, en X 3488 y linea 144
;   0x64c3..0x64c7  (4 bytes)
DATA_trozo_64C3:
	defb 006h,0a0h,00dh,012h	; 64c3

; ----------------------------------------------------------------------
; DATOS trozo_64C7: El dibujo 7, en X 3424 y linea 152
;   0x64c7..0x64cb  (4 bytes)
DATA_trozo_64C7:
	defb 007h,060h,00dh,013h	; 64c7

; ----------------------------------------------------------------------
; DATOS trozo_64CB: El dibujo 8, en X 3464 y linea 152
;   0x64cb..0x64cf  (4 bytes)
DATA_trozo_64CB:
	defb 008h,088h,00dh,013h	; 64cb

; ----------------------------------------------------------------------
; DATOS trozo_64CF: El dibujo 9, en X 3496 y linea 152
;   0x64cf..0x64d3  (4 bytes)
DATA_trozo_64CF:
	defb 009h,0a8h,00dh,013h	; 64cf

; ----------------------------------------------------------------------
; DATOS trozo_64D3: El dibujo 0, en X 3464 y linea 160
;   0x64d3..0x64d7  (4 bytes)
DATA_trozo_64D3:
	defb 000h,088h,00dh,014h	; 64d3

; ----------------------------------------------------------------------
; DATOS trozo_64D7: El dibujo 1, en X 3464 y linea 184
;   0x64d7..0x64db  (4 bytes)
DATA_trozo_64D7:
	defb 001h,088h,00dh,017h	; 64d7

; ----------------------------------------------------------------------
; DATOS trozo_64DB: El dibujo 0, en X 3464 y linea 192
;   0x64db..0x64df  (4 bytes)
DATA_trozo_64DB:
	defb 000h,088h,00dh,018h	; 64db

; ----------------------------------------------------------------------
; DATOS trozo_64DF: El dibujo 13, en X 3584 y linea 216
;   0x64df..0x64e3  (4 bytes)
DATA_trozo_64DF:
	defb 00dh,000h,00eh,01bh	; 64df

; ----------------------------------------------------------------------
; DATOS trozo_64E3: El dibujo 12, en X 3576 y linea 224
;   0x64e3..0x64e7  (4 bytes)
DATA_trozo_64E3:
	defb 00ch,0f8h,00dh,01ch	; 64e3

; ----------------------------------------------------------------------
; DATOS trozo_64E7: El dibujo 10, en X 3376 y linea 248
;   0x64e7..0x64eb  (4 bytes)
DATA_trozo_64E7:
	defb 00ah,030h,00dh,01fh	; 64e7

; ----------------------------------------------------------------------
; DATOS trozo_64EB: El dibujo 11, en X 3440 y linea 240
;   0x64eb..0x64ef  (4 bytes)
DATA_trozo_64EB:
	defb 00bh,070h,00dh,01eh	; 64eb

; ----------------------------------------------------------------------
; DATOS trozo_64EF: El dibujo 10, en X 3504 y linea 248
;   0x64ef..0x64f3  (4 bytes)
DATA_trozo_64EF:
	defb 00ah,0b0h,00dh,01fh	; 64ef

; ----------------------------------------------------------------------
; DATOS trozo_64F3: El dibujo 11, en X 3568 y linea 240, repetido
;   0x64f3..0x64f9  (6 bytes)
DATA_trozo_64F3:
	defb 00bh,0f0h,08dh,01eh,010h,001h	; 64f3

; ----------------------------------------------------------------------
; DATOS trozo_64F9: El dibujo 10, en X 3696 y linea 248
;   0x64f9..0x64fd  (4 bytes)
DATA_trozo_64F9:
	defb 00ah,070h,00eh,01fh	; 64f9

; ----------------------------------------------------------------------
; DATOS trozo_64FD: El dibujo 16, en X 3376 y linea 240
;   0x64fd..0x6501  (4 bytes)
DATA_trozo_64FD:
	defb 010h,030h,00dh,01eh	; 64fd

; ----------------------------------------------------------------------
; DATOS trozo_6501: El dibujo 16, en X 3504 y linea 240
;   0x6501..0x6505  (4 bytes)
DATA_trozo_6501:
	defb 010h,0b0h,00dh,01eh	; 6501

; ----------------------------------------------------------------------
; DATOS trozo_6505: El dibujo 16, en X 3696 y linea 240
;   0x6505..0x6509  (4 bytes)
DATA_trozo_6505:
	defb 010h,070h,00eh,01eh	; 6505

; ----------------------------------------------------------------------
; DATOS trozo_6509: El dibujo 19, en X 3392 y linea 224
;   0x6509..0x650d  (4 bytes)
DATA_trozo_6509:
	defb 013h,040h,00dh,01ch	; 6509

; ----------------------------------------------------------------------
; DATOS trozo_650D: El dibujo 19, en X 3656 y linea 224
;   0x650d..0x6511  (4 bytes)
DATA_trozo_650D:
	defb 013h,048h,00eh,01ch	; 650d

; ----------------------------------------------------------------------
; DATOS trozo_6511: El dibujo 15, en X 3520 y linea 232
;   0x6511..0x6515  (4 bytes)
DATA_trozo_6511:
	defb 00fh,0c0h,00dh,01dh	; 6511

; ----------------------------------------------------------------------
; DATOS trozo_6515: El dibujo 8, en X 3592 y linea 144
;   0x6515..0x6519  (4 bytes)
DATA_trozo_6515:
	defb 008h,008h,00eh,012h	; 6515

; ----------------------------------------------------------------------
; DATOS trozo_6519: El dibujo 9, en X 3624 y linea 144
;   0x6519..0x651d  (4 bytes)
DATA_trozo_6519:
	defb 009h,028h,00eh,012h	; 6519

; ----------------------------------------------------------------------
; DATOS trozo_651D: El dibujo 7, en X 3552 y linea 144
;   0x651d..0x6521  (4 bytes)
DATA_trozo_651D:
	defb 007h,0e0h,00dh,012h	; 651d

; ----------------------------------------------------------------------
; DATOS trozo_6521: El dibujo 0, en X 3592 y linea 152
;   0x6521..0x6525  (4 bytes)
DATA_trozo_6521:
	defb 000h,008h,00eh,013h	; 6521

; ----------------------------------------------------------------------
; DATOS trozo_6525: El dibujo 1, en X 3592 y linea 176
;   0x6525..0x6529  (4 bytes)
DATA_trozo_6525:
	defb 001h,008h,00eh,016h	; 6525

; ----------------------------------------------------------------------
; DATOS trozo_6529: El dibujo 1, en X 3592 y linea 208
;   0x6529..0x652d  (4 bytes)
DATA_trozo_6529:
	defb 001h,008h,00eh,01ah	; 6529

; ----------------------------------------------------------------------
; DATOS trozo_652D: El dibujo 0, en X 3592 y linea 184
;   0x652d..0x6531  (4 bytes)
DATA_trozo_652D:
	defb 000h,008h,00eh,017h	; 652d

; ----------------------------------------------------------------------
; DATOS trozo_6531: El dibujo 18, en X 3696 y linea 216
;   0x6531..0x6535  (4 bytes)
DATA_trozo_6531:
	defb 012h,070h,00eh,01bh	; 6531

; ----------------------------------------------------------------------
; DATOS trozo_6535: El dibujo 18, en X 3760 y linea 216
;   0x6535..0x6539  (4 bytes)
DATA_trozo_6535:
	defb 012h,0b0h,00eh,01bh	; 6535

; ----------------------------------------------------------------------
; DATOS trozo_6539: El dibujo 18, en X 3888 y linea 216
;   0x6539..0x653d  (4 bytes)
DATA_trozo_6539:
	defb 012h,030h,00fh,01bh	; 6539

; ----------------------------------------------------------------------
; DATOS trozo_653D: El dibujo 17, en X 3824 y linea 208
;   0x653d..0x6541  (4 bytes)
DATA_trozo_653D:
	defb 011h,0f0h,00eh,01ah	; 653d

; ----------------------------------------------------------------------
; DATOS trozo_6541: El dibujo 17, en X 3952 y linea 208
;   0x6541..0x6545  (4 bytes)
DATA_trozo_6541:
	defb 011h,070h,00fh,01ah	; 6541

; ----------------------------------------------------------------------
; DATOS trozo_6545: El dibujo 11, en X 3952 y linea 240
;   0x6545..0x6549  (4 bytes)
DATA_trozo_6545:
	defb 00bh,070h,00fh,01eh	; 6545

; ----------------------------------------------------------------------
; DATOS trozo_6549: El dibujo 10, en X 4016 y linea 248
;   0x6549..0x654d  (4 bytes)
DATA_trozo_6549:
	defb 00ah,0b0h,00fh,01fh	; 6549

; ----------------------------------------------------------------------
; DATOS trozo_654D: El dibujo 16, en X 4016 y linea 240
;   0x654d..0x6551  (4 bytes)
DATA_trozo_654D:
	defb 010h,0b0h,00fh,01eh	; 654d

; ----------------------------------------------------------------------
; DATOS trozo_6551: El dibujo 18, en X 4016 y linea 216
;   0x6551..0x6555  (4 bytes)
DATA_trozo_6551:
	defb 012h,0b0h,00fh,01bh	; 6551

; ----------------------------------------------------------------------
; DATOS trozo_6555: El dibujo 16, en X 3952 y linea 224
;   0x6555..0x6559  (4 bytes)
DATA_trozo_6555:
	defb 010h,070h,00fh,01ch	; 6555

; ----------------------------------------------------------------------
; DATOS trozo_6559: El dibujo 0, en X 3904 y linea 136, repetido
;   0x6559..0x655f  (6 bytes)
DATA_trozo_6559:
	defb 000h,040h,08fh,011h,003h,006h	; 6559

; ----------------------------------------------------------------------
; DATOS trozo_655F: El dibujo 1, en X 3904 y linea 184
;   0x655f..0x6563  (4 bytes)
DATA_trozo_655F:
	defb 001h,040h,00fh,017h	; 655f

; ----------------------------------------------------------------------
; DATOS trozo_6563: El dibujo 0, en X 3904 y linea 192
;   0x6563..0x6567  (4 bytes)
DATA_trozo_6563:
	defb 000h,040h,00fh,018h	; 6563

; ----------------------------------------------------------------------
; DATOS trozo_6567: El dibujo 13, en X 3720 y linea 216
;   0x6567..0x656b  (4 bytes)
DATA_trozo_6567:
	defb 00dh,088h,00eh,01bh	; 6567

; ----------------------------------------------------------------------
; DATOS trozo_656B: El dibujo 12, en X 3712 y linea 224
;   0x656b..0x656f  (4 bytes)
DATA_trozo_656B:
	defb 00ch,080h,00eh,01ch	; 656b

; ----------------------------------------------------------------------
; DATOS trozo_656F: El dibujo 0, en X 3728 y linea 144, repetido
;   0x656f..0x6575  (6 bytes)
DATA_trozo_656F:
	defb 000h,090h,08eh,012h,003h,009h	; 656f

; ----------------------------------------------------------------------
; DATOS trozo_6575: El dibujo 19, en X 3976 y linea 224
;   0x6575..0x6579  (4 bytes)
DATA_trozo_6575:
	defb 013h,088h,00fh,01ch	; 6575

; ----------------------------------------------------------------------
; DATOS trozo_6579: El dibujo 31, en X 2400 y linea 224
;   0x6579..0x657d  (4 bytes)
DATA_trozo_6579:
	defb 01fh,060h,009h,01ch	; 6579

; ----------------------------------------------------------------------
; DATOS trozo_657D: El dibujo 30, en X 2416 y linea 224, repetido
;   0x657d..0x6583  (6 bytes)
DATA_trozo_657D:
	defb 01eh,070h,089h,01ch,00ah,004h	; 657d

; ----------------------------------------------------------------------
; DATOS trozo_6583: El dibujo 42, en X 1536 y linea 224
;   0x6583..0x6587  (4 bytes)
DATA_trozo_6583:
	defb 0aah,000h,006h,01ch	; 6583

; ----------------------------------------------------------------------
; DATOS trozo_6587: El dibujo 43, en X 1856 y linea 224
;   0x6587..0x658b  (4 bytes)
DATA_trozo_6587:
	defb 02bh,040h,007h,01ch	; 6587

; ----------------------------------------------------------------------
; DATOS trozo_658B: El dibujo 43, en X 1536 y linea 272
;   0x658b..0x658f  (4 bytes)
DATA_trozo_658B:
	defb 02bh,000h,006h,022h	; 658b

; ----------------------------------------------------------------------
; DATOS trozo_658F: El dibujo 43, en X 2512 y linea 272
;   0x658f..0x6593  (4 bytes)
DATA_trozo_658F:
	defb 02bh,0d0h,009h,022h	; 658f

; ----------------------------------------------------------------------
; DATOS trozo_6593: El dibujo 43, en X 2704 y linea 224
;   0x6593..0x6597  (4 bytes)
DATA_trozo_6593:
	defb 02bh,090h,00ah,01ch	; 6593

; ----------------------------------------------------------------------
; DATOS trozo_6597: El dibujo 43, en X 2768 y linea 176
;   0x6597..0x659b  (4 bytes)
DATA_trozo_6597:
	defb 02bh,0d0h,00ah,016h	; 6597

; ----------------------------------------------------------------------
; DATOS trozo_659B: El dibujo 43, en X 5520 y linea 224
;   0x659b..0x659f  (4 bytes)
DATA_trozo_659B:
	defb 02bh,090h,015h,01ch	; 659b

; ----------------------------------------------------------------------
; DATOS trozo_659F: El dibujo 47, en X 5760 y linea 272
;   0x659f..0x65a3  (4 bytes)
DATA_trozo_659F:
	defb 02fh,080h,016h,022h	; 659f

; ----------------------------------------------------------------------
; DATOS trozo_65A3: El dibujo 46, en X 5760 y linea 224
;   0x65a3..0x65a7  (4 bytes)
DATA_trozo_65A3:
	defb 0aeh,080h,016h,01ch	; 65a3

; ----------------------------------------------------------------------
; DATOS trozo_65A7: El dibujo 46, en X 5568 y linea 176
;   0x65a7..0x65ab  (4 bytes)
DATA_trozo_65A7:
	defb 0aeh,0c0h,015h,016h	; 65a7

; ----------------------------------------------------------------------
; DATOS trozo_65AB: El dibujo 47, en X 5568 y linea 224
;   0x65ab..0x65af  (4 bytes)
DATA_trozo_65AB:
	defb 02fh,0c0h,015h,01ch	; 65ab

; ----------------------------------------------------------------------
; DATOS trozo_65AF: El dibujo 42, en X 5520 y linea 176
;   0x65af..0x65b3  (4 bytes)
DATA_trozo_65AF:
	defb 0aah,090h,015h,016h	; 65af

; ----------------------------------------------------------------------
; DATOS trozo_65B3: El dibujo 47, en X 2944 y linea 224
;   0x65b3..0x65b7  (4 bytes)
DATA_trozo_65B3:
	defb 02fh,080h,00bh,01ch	; 65b3

; ----------------------------------------------------------------------
; DATOS trozo_65B7: El dibujo 47, en X 2880 y linea 176
;   0x65b7..0x65bb  (4 bytes)
DATA_trozo_65B7:
	defb 02fh,040h,00bh,016h	; 65b7

; ----------------------------------------------------------------------
; DATOS trozo_65BB: El dibujo 46, en X 2944 y linea 176
;   0x65bb..0x65bf  (4 bytes)
DATA_trozo_65BB:
	defb 0aeh,080h,00bh,016h	; 65bb

; ----------------------------------------------------------------------
; DATOS trozo_65BF: El dibujo 46, en X 2880 y linea 128
;   0x65bf..0x65c3  (4 bytes)
DATA_trozo_65BF:
	defb 0aeh,040h,00bh,010h	; 65bf

; ----------------------------------------------------------------------
; DATOS trozo_65C3: El dibujo 42, en X 2768 y linea 128
;   0x65c3..0x65c7  (4 bytes)
DATA_trozo_65C3:
	defb 0aah,0d0h,00ah,010h	; 65c3

; ----------------------------------------------------------------------
; DATOS trozo_65C7: El dibujo 42, en X 2704 y linea 176
;   0x65c7..0x65cb  (4 bytes)
DATA_trozo_65C7:
	defb 0aah,090h,00ah,016h	; 65c7

; ----------------------------------------------------------------------
; DATOS trozo_65CB: El dibujo 42, en X 2512 y linea 224
;   0x65cb..0x65cf  (4 bytes)
DATA_trozo_65CB:
	defb 0aah,0d0h,009h,01ch	; 65cb

; ----------------------------------------------------------------------
; DATOS trozo_65CF: El dibujo 46, en X 2384 y linea 224
;   0x65cf..0x65d3  (4 bytes)
DATA_trozo_65CF:
	defb 0aeh,050h,009h,01ch	; 65cf

; ----------------------------------------------------------------------
; DATOS trozo_65D3: El dibujo 47, en X 2384 y linea 272
;   0x65d3..0x65d7  (4 bytes)
DATA_trozo_65D3:
	defb 02fh,050h,009h,022h	; 65d3

; ----------------------------------------------------------------------
; DATOS trozo_65D7: El dibujo 46, en X 2096 y linea 176
;   0x65d7..0x65db  (4 bytes)
DATA_trozo_65D7:
	defb 0aeh,030h,008h,016h	; 65d7

; ----------------------------------------------------------------------
; DATOS trozo_65DB: El dibujo 47, en X 2096 y linea 224
;   0x65db..0x65df  (4 bytes)
DATA_trozo_65DB:
	defb 02fh,030h,008h,01ch	; 65db

; ----------------------------------------------------------------------
; DATOS trozo_65DF: El dibujo 42, en X 1856 y linea 176
;   0x65df..0x65e3  (4 bytes)
DATA_trozo_65DF:
	defb 0aah,040h,007h,016h	; 65df

; ----------------------------------------------------------------------
; DATOS trozo_65E3: El dibujo 45, en X 1536 y linea 256
;   0x65e3..0x65e7  (4 bytes)
DATA_trozo_65E3:
	defb 02dh,000h,006h,020h	; 65e3

; ----------------------------------------------------------------------
; DATOS trozo_65E7: El dibujo 45, en X 1856 y linea 208
;   0x65e7..0x65eb  (4 bytes)
DATA_trozo_65E7:
	defb 02dh,040h,007h,01ah	; 65e7

; ----------------------------------------------------------------------
; DATOS trozo_65EB: El dibujo 44, en X 2096 y linea 208
;   0x65eb..0x65ef  (4 bytes)
DATA_trozo_65EB:
	defb 02ch,030h,008h,01ah	; 65eb

; ----------------------------------------------------------------------
; DATOS trozo_65EF: El dibujo 44, en X 2384 y linea 256
;   0x65ef..0x65f3  (4 bytes)
DATA_trozo_65EF:
	defb 02ch,050h,009h,020h	; 65ef

; ----------------------------------------------------------------------
; DATOS trozo_65F3: El dibujo 45, en X 2512 y linea 256
;   0x65f3..0x65f7  (4 bytes)
DATA_trozo_65F3:
	defb 02dh,0d0h,009h,020h	; 65f3

; ----------------------------------------------------------------------
; DATOS trozo_65F7: El dibujo 45, en X 2704 y linea 208
;   0x65f7..0x65fb  (4 bytes)
DATA_trozo_65F7:
	defb 02dh,090h,00ah,01ah	; 65f7

; ----------------------------------------------------------------------
; DATOS trozo_65FB: El dibujo 45, en X 2768 y linea 160
;   0x65fb..0x65ff  (4 bytes)
DATA_trozo_65FB:
	defb 02dh,0d0h,00ah,014h	; 65fb

; ----------------------------------------------------------------------
; DATOS trozo_65FF: El dibujo 44, en X 2880 y linea 160
;   0x65ff..0x6603  (4 bytes)
DATA_trozo_65FF:
	defb 02ch,040h,00bh,014h	; 65ff

; ----------------------------------------------------------------------
; DATOS trozo_6603: El dibujo 44, en X 2944 y linea 208
;   0x6603..0x6607  (4 bytes)
DATA_trozo_6603:
	defb 02ch,080h,00bh,01ah	; 6603

; ----------------------------------------------------------------------
; DATOS trozo_6607: El dibujo 45, en X 5520 y linea 208
;   0x6607..0x660b  (4 bytes)
DATA_trozo_6607:
	defb 02dh,090h,015h,01ah	; 6607

; ----------------------------------------------------------------------
; DATOS trozo_660B: El dibujo 44, en X 5568 y linea 208
;   0x660b..0x660f  (4 bytes)
DATA_trozo_660B:
	defb 02ch,0c0h,015h,01ah	; 660b

; ----------------------------------------------------------------------
; DATOS trozo_660F: El dibujo 44, en X 5760 y linea 256
;   0x660f..0x6613  (4 bytes)
DATA_trozo_660F:
	defb 02ch,080h,016h,020h	; 660f

; ----------------------------------------------------------------------
; DATOS trozo_6613: El dibujo 41, en X 2496 y linea 224
;   0x6613..0x6617  (4 bytes)
DATA_trozo_6613:
	defb 029h,0c0h,009h,01ch	; 6613

; ----------------------------------------------------------------------
; DATOS trozo_6617: El dibujo 35, en X 2376 y linea 200
;   0x6617..0x661b  (4 bytes)
DATA_trozo_6617:
	defb 023h,048h,009h,019h	; 6617

; ----------------------------------------------------------------------
; DATOS trozo_661B: El dibujo 37, en X 2384 y linea 208
;   0x661b..0x661f  (4 bytes)
DATA_trozo_661B:
	defb 025h,050h,009h,01ah	; 661b

; ----------------------------------------------------------------------
; DATOS trozo_661F: El dibujo 38, en X 2392 y linea 216
;   0x661f..0x6623  (4 bytes)
DATA_trozo_661F:
	defb 026h,058h,009h,01bh	; 661f

; ----------------------------------------------------------------------
; DATOS trozo_6623: El dibujo 34, en X 2376 y linea 192
;   0x6623..0x6627  (4 bytes)
DATA_trozo_6623:
	defb 0a2h,048h,009h,018h	; 6623

; ----------------------------------------------------------------------
; DATOS trozo_6627: El dibujo 36, en X 2528 y linea 200
;   0x6627..0x662b  (4 bytes)
DATA_trozo_6627:
	defb 024h,0e0h,009h,019h	; 6627

; ----------------------------------------------------------------------
; DATOS trozo_662B: El dibujo 34, en X 2528 y linea 192
;   0x662b..0x662f  (4 bytes)
DATA_trozo_662B:
	defb 0a2h,0e0h,009h,018h	; 662b

; ----------------------------------------------------------------------
; DATOS trozo_662F: El dibujo 49, en X 2512 y linea 216
;   0x662f..0x6633  (4 bytes)
DATA_trozo_662F:
	defb 031h,0d0h,009h,01bh	; 662f

; ----------------------------------------------------------------------
; DATOS trozo_6633: El dibujo 48, en X 2520 y linea 208
;   0x6633..0x6637  (4 bytes)
DATA_trozo_6633:
	defb 030h,0d8h,009h,01ah	; 6633

; ----------------------------------------------------------------------
; DATOS trozo_6637: El dibujo 17, en X 960 y linea 208
;   0x6637..0x663b  (4 bytes)
DATA_trozo_6637:
	defb 011h,0c0h,003h,01ah	; 6637

; ----------------------------------------------------------------------
; DATOS trozo_663B: El dibujo 18, en X 1024 y linea 216, repetido
;   0x663b..0x6641  (6 bytes)
DATA_trozo_663B:
	defb 012h,000h,084h,01bh,010h,002h	; 663b

; ----------------------------------------------------------------------
; DATOS trozo_6641: El dibujo 17, en X 1152 y linea 208
;   0x6641..0x6645  (4 bytes)
DATA_trozo_6641:
	defb 011h,080h,004h,01ah	; 6641

; ----------------------------------------------------------------------
; DATOS trozo_6645: El dibujo 16, en X 960 y linea 224
;   0x6645..0x6649  (4 bytes)
DATA_trozo_6645:
	defb 010h,0c0h,003h,01ch	; 6645

; ----------------------------------------------------------------------
; DATOS trozo_6649: El dibujo 18, en X 1216 y linea 216
;   0x6649..0x664d  (4 bytes)
DATA_trozo_6649:
	defb 012h,0c0h,004h,01bh	; 6649

; ----------------------------------------------------------------------
; DATOS trozo_664D: El dibujo 16, en X 1152 y linea 224
;   0x664d..0x6651  (4 bytes)
DATA_trozo_664D:
	defb 010h,080h,004h,01ch	; 664d

; ----------------------------------------------------------------------
; DATOS trozo_6651: El dibujo 11, en X 960 y linea 240
;   0x6651..0x6655  (4 bytes)
DATA_trozo_6651:
	defb 00bh,0c0h,003h,01eh	; 6651

; ----------------------------------------------------------------------
; DATOS trozo_6655: El dibujo 10, en X 1024 y linea 248
;   0x6655..0x6659  (4 bytes)
DATA_trozo_6655:
	defb 00ah,000h,004h,01fh	; 6655

; ----------------------------------------------------------------------
; DATOS trozo_6659: El dibujo 10, en X 1088 y linea 248
;   0x6659..0x665d  (4 bytes)
DATA_trozo_6659:
	defb 00ah,040h,004h,01fh	; 6659

; ----------------------------------------------------------------------
; DATOS trozo_665D: El dibujo 16, en X 1024 y linea 240
;   0x665d..0x6661  (4 bytes)
DATA_trozo_665D:
	defb 010h,000h,004h,01eh	; 665d

; ----------------------------------------------------------------------
; DATOS trozo_6661: El dibujo 12, en X 960 y linea 216
;   0x6661..0x6665  (4 bytes)
DATA_trozo_6661:
	defb 00ch,0c0h,003h,01bh	; 6661

; ----------------------------------------------------------------------
; DATOS trozo_6665: El dibujo 13, en X 968 y linea 208
;   0x6665..0x6669  (4 bytes)
DATA_trozo_6665:
	defb 00dh,0c8h,003h,01ah	; 6665

; ----------------------------------------------------------------------
; DATOS trozo_6669: El dibujo 12, en X 1048 y linea 224
;   0x6669..0x666d  (4 bytes)
DATA_trozo_6669:
	defb 00ch,018h,004h,01ch	; 6669

; ----------------------------------------------------------------------
; DATOS trozo_666D: El dibujo 0, en X 976 y linea 184
;   0x666d..0x6671  (4 bytes)
DATA_trozo_666D:
	defb 000h,0d0h,003h,017h	; 666d

; ----------------------------------------------------------------------
; DATOS trozo_6671: El dibujo 1, en X 976 y linea 176
;   0x6671..0x6675  (4 bytes)
DATA_trozo_6671:
	defb 001h,0d0h,003h,016h	; 6671

; ----------------------------------------------------------------------
; DATOS trozo_6675: El dibujo 0, en X 976 y linea 152
;   0x6675..0x6679  (4 bytes)
DATA_trozo_6675:
	defb 000h,0d0h,003h,013h	; 6675

; ----------------------------------------------------------------------
; DATOS trozo_6679: El dibujo 8, en X 976 y linea 144
;   0x6679..0x667d  (4 bytes)
DATA_trozo_6679:
	defb 008h,0d0h,003h,012h	; 6679

; ----------------------------------------------------------------------
; DATOS trozo_667D: El dibujo 14, en X 1056 y linea 216
;   0x667d..0x6681  (4 bytes)
DATA_trozo_667D:
	defb 00eh,020h,004h,01bh	; 667d

; ----------------------------------------------------------------------
; DATOS trozo_6681: El dibujo 9, en X 1016 y linea 144
;   0x6681..0x6685  (4 bytes)
DATA_trozo_6681:
	defb 009h,0f8h,003h,012h	; 6681

; ----------------------------------------------------------------------
; DATOS trozo_6685: El dibujo 19, en X 1008 y linea 224
;   0x6685..0x6689  (4 bytes)
DATA_trozo_6685:
	defb 013h,0f0h,003h,01ch	; 6685

; ----------------------------------------------------------------------
; DATOS trozo_6689: El dibujo 12, en X 1168 y linea 216
;   0x6689..0x668d  (4 bytes)
DATA_trozo_6689:
	defb 00ch,090h,004h,01bh	; 6689

; ----------------------------------------------------------------------
; DATOS trozo_668D: El dibujo 13, en X 1176 y linea 208
;   0x668d..0x6691  (4 bytes)
DATA_trozo_668D:
	defb 00dh,098h,004h,01ah	; 668d

; ----------------------------------------------------------------------
; DATOS trozo_6691: El dibujo 5, en X 1184 y linea 144
;   0x6691..0x6695  (4 bytes)
DATA_trozo_6691:
	defb 005h,0a0h,004h,012h	; 6691

; ----------------------------------------------------------------------
; DATOS trozo_6695: El dibujo 8, en X 1184 y linea 152
;   0x6695..0x6699  (4 bytes)
DATA_trozo_6695:
	defb 008h,0a0h,004h,013h	; 6695

; ----------------------------------------------------------------------
; DATOS trozo_6699: El dibujo 0, en X 1184 y linea 160, repetido
;   0x6699..0x669f  (6 bytes)
DATA_trozo_6699:
	defb 000h,0a0h,084h,014h,003h,006h	; 6699

; ----------------------------------------------------------------------
; DATOS trozo_669F: El dibujo 4, en X 1144 y linea 144
;   0x669f..0x66a3  (4 bytes)
DATA_trozo_669F:
	defb 004h,078h,004h,012h	; 669f

; ----------------------------------------------------------------------
; DATOS trozo_66A3: El dibujo 6, en X 1208 y linea 144
;   0x66a3..0x66a7  (4 bytes)
DATA_trozo_66A3:
	defb 006h,0b8h,004h,012h	; 66a3

; ----------------------------------------------------------------------
; DATOS trozo_66A7: El dibujo 7, en X 1144 y linea 152
;   0x66a7..0x66ab  (4 bytes)
DATA_trozo_66A7:
	defb 007h,078h,004h,013h	; 66a7

; ----------------------------------------------------------------------
; DATOS trozo_66AB: El dibujo 9, en X 1216 y linea 152
;   0x66ab..0x66af  (4 bytes)
DATA_trozo_66AB:
	defb 009h,0c0h,004h,013h	; 66ab

; ----------------------------------------------------------------------
; DATOS trozo_66AF: El dibujo 15, en X 1112 y linea 232
;   0x66af..0x66b3  (4 bytes)
DATA_trozo_66AF:
	defb 00fh,058h,004h,01dh	; 66af

; ----------------------------------------------------------------------
; DATOS trozo_66B3: El dibujo 17, en X 1280 y linea 208
;   0x66b3..0x66b7  (4 bytes)
DATA_trozo_66B3:
	defb 011h,000h,005h,01ah	; 66b3

; ----------------------------------------------------------------------
; DATOS trozo_66B7: El dibujo 18, en X 1344 y linea 216
;   0x66b7..0x66bb  (4 bytes)
DATA_trozo_66B7:
	defb 012h,040h,005h,01bh	; 66b7

; ----------------------------------------------------------------------
; DATOS trozo_66BB: El dibujo 16, en X 1280 y linea 224
;   0x66bb..0x66bf  (4 bytes)
DATA_trozo_66BB:
	defb 010h,000h,005h,01ch	; 66bb

; ----------------------------------------------------------------------
; DATOS trozo_66BF: El dibujo 13, en X 1296 y linea 208
;   0x66bf..0x66c3  (4 bytes)
DATA_trozo_66BF:
	defb 00dh,010h,005h,01ah	; 66bf

; ----------------------------------------------------------------------
; DATOS trozo_66C3: El dibujo 12, en X 1288 y linea 216
;   0x66c3..0x66c7  (4 bytes)
DATA_trozo_66C3:
	defb 00ch,008h,005h,01bh	; 66c3

; ----------------------------------------------------------------------
; DATOS trozo_66C7: El dibujo 11, en X 1152 y linea 240
;   0x66c7..0x66cb  (4 bytes)
DATA_trozo_66C7:
	defb 00bh,080h,004h,01eh	; 66c7

; ----------------------------------------------------------------------
; DATOS trozo_66CB: El dibujo 10, en X 1216 y linea 248
;   0x66cb..0x66cf  (4 bytes)
DATA_trozo_66CB:
	defb 00ah,0c0h,004h,01fh	; 66cb

; ----------------------------------------------------------------------
; DATOS trozo_66CF: El dibujo 11, en X 1280 y linea 240
;   0x66cf..0x66d3  (4 bytes)
DATA_trozo_66CF:
	defb 00bh,000h,005h,01eh	; 66cf

; ----------------------------------------------------------------------
; DATOS trozo_66D3: El dibujo 16, en X 1216 y linea 240
;   0x66d3..0x66d7  (4 bytes)
DATA_trozo_66D3:
	defb 010h,0c0h,004h,01eh	; 66d3

; ----------------------------------------------------------------------
; DATOS trozo_66D7: El dibujo 1, en X 1304 y linea 200
;   0x66d7..0x66db  (4 bytes)
DATA_trozo_66D7:
	defb 001h,018h,005h,019h	; 66d7

; ----------------------------------------------------------------------
; DATOS trozo_66DB: El dibujo 0, en X 1304 y linea 176
;   0x66db..0x66df  (4 bytes)
DATA_trozo_66DB:
	defb 000h,018h,005h,016h	; 66db

; ----------------------------------------------------------------------
; DATOS trozo_66DF: El dibujo 1, en X 1304 y linea 168
;   0x66df..0x66e3  (4 bytes)
DATA_trozo_66DF:
	defb 001h,018h,005h,015h	; 66df

; ----------------------------------------------------------------------
; DATOS trozo_66E3: El dibujo 0, en X 1304 y linea 144
;   0x66e3..0x66e7  (4 bytes)
DATA_trozo_66E3:
	defb 000h,018h,005h,012h	; 66e3

; ----------------------------------------------------------------------
; DATOS trozo_66E7: El dibujo 10, en X 1344 y linea 248
;   0x66e7..0x66eb  (4 bytes)
DATA_trozo_66E7:
	defb 00ah,040h,005h,01fh	; 66e7

; ----------------------------------------------------------------------
; DATOS trozo_66EB: El dibujo 16, en X 1344 y linea 240
;   0x66eb..0x66ef  (4 bytes)
DATA_trozo_66EB:
	defb 010h,040h,005h,01eh	; 66eb

; ----------------------------------------------------------------------
; DATOS trozo_66EF: El dibujo 11, en X 1408 y linea 240
;   0x66ef..0x66f3  (4 bytes)
DATA_trozo_66EF:
	defb 00bh,080h,005h,01eh	; 66ef

; ----------------------------------------------------------------------
; DATOS trozo_66F3: El dibujo 17, en X 1408 y linea 208
;   0x66f3..0x66f7  (4 bytes)
DATA_trozo_66F3:
	defb 011h,080h,005h,01ah	; 66f3

; ----------------------------------------------------------------------
; DATOS trozo_66F7: El dibujo 16, en X 1408 y linea 224
;   0x66f7..0x66fb  (4 bytes)
DATA_trozo_66F7:
	defb 010h,080h,005h,01ch	; 66f7

; ----------------------------------------------------------------------
; DATOS trozo_66FB: El dibujo 19, en X 1352 y linea 232
;   0x66fb..0x66ff  (4 bytes)
DATA_trozo_66FB:
	defb 013h,048h,005h,01dh	; 66fb

; ----------------------------------------------------------------------
; DATOS trozo_66FF: El dibujo 17, en X 1472 y linea 208
;   0x66ff..0x6703  (4 bytes)
DATA_trozo_66FF:
	defb 011h,0c0h,005h,01ah	; 66ff

; ----------------------------------------------------------------------
; DATOS trozo_6703: El dibujo 16, en X 1472 y linea 224
;   0x6703..0x6707  (4 bytes)
DATA_trozo_6703:
	defb 010h,0c0h,005h,01ch	; 6703

; ----------------------------------------------------------------------
; DATOS trozo_6707: El dibujo 10, en X 1472 y linea 248
;   0x6707..0x670b  (4 bytes)
DATA_trozo_6707:
	defb 00ah,0c0h,005h,01fh	; 6707

; ----------------------------------------------------------------------
; DATOS trozo_670B: El dibujo 16, en X 1472 y linea 240
;   0x670b..0x670f  (4 bytes)
DATA_trozo_670B:
	defb 010h,0c0h,005h,01eh	; 670b

; ----------------------------------------------------------------------
; DATOS trozo_670F: El dibujo 15, en X 1496 y linea 232
;   0x670f..0x6713  (4 bytes)
DATA_trozo_670F:
	defb 00fh,0d8h,005h,01dh	; 670f

; ----------------------------------------------------------------------
; DATOS trozo_6713: El dibujo 15, en X 1432 y linea 224
;   0x6713..0x6717  (4 bytes)
DATA_trozo_6713:
	defb 00fh,098h,005h,01ch	; 6713

; ----------------------------------------------------------------------
; DATOS trozo_6717: El dibujo 7, en X 936 y linea 144
;   0x6717..0x671b  (4 bytes)
DATA_trozo_6717:
	defb 007h,0a8h,003h,012h	; 6717

; ----------------------------------------------------------------------
; DATOS trozo_671B: El dibujo 23, en X 2784 y linea 152
;   0x671b..0x671f  (4 bytes)
DATA_trozo_671B:
	defb 017h,0e0h,00ah,013h	; 671b

; ----------------------------------------------------------------------
; DATOS trozo_671F: El dibujo 25, en X 2976 y linea 248
;   0x671f..0x6723  (4 bytes)
DATA_trozo_671F:
	defb 019h,0a0h,00bh,01fh	; 671f

; ----------------------------------------------------------------------
; DATOS trozo_6723: El dibujo 23, en X 3008 y linea 248, repetido
;   0x6723..0x6729  (6 bytes)
DATA_trozo_6723:
	defb 017h,0c0h,08bh,01fh,008h,004h	; 6723

; ----------------------------------------------------------------------
; DATOS trozo_6729: El dibujo 18, en X 3312 y linea 216
;   0x6729..0x672d  (4 bytes)
DATA_trozo_6729:
	defb 012h,0f0h,00ch,01bh	; 6729

; ----------------------------------------------------------------------
; DATOS trozo_672D: El dibujo 17, en X 3120 y linea 208
;   0x672d..0x6731  (4 bytes)
DATA_trozo_672D:
	defb 011h,030h,00ch,01ah	; 672d

; ----------------------------------------------------------------------
; DATOS trozo_6731: El dibujo 0, en X 3024 y linea 152, repetido
;   0x6731..0x6737  (6 bytes)
DATA_trozo_6731:
	defb 000h,0d0h,08bh,013h,003h,009h	; 6731

; ----------------------------------------------------------------------
; DATOS trozo_6737: El dibujo 11, en X 3312 y linea 240
;   0x6737..0x673b  (4 bytes)
DATA_trozo_6737:
	defb 00bh,0f0h,00ch,01eh	; 6737

; ----------------------------------------------------------------------
; DATOS trozo_673B: El dibujo 47, en X 3072 y linea 272
;   0x673b..0x673f  (4 bytes)
DATA_trozo_673B:
	defb 02fh,000h,00ch,022h	; 673b

; ----------------------------------------------------------------------
; DATOS trozo_673F: El dibujo 44, en X 3072 y linea 256
;   0x673f..0x6743  (4 bytes)
DATA_trozo_673F:
	defb 02ch,000h,00ch,020h	; 673f

; ----------------------------------------------------------------------
; DATOS trozo_6743: El dibujo 16, en X 3248 y linea 224
;   0x6743..0x6747  (4 bytes)
DATA_trozo_6743:
	defb 010h,0b0h,00ch,01ch	; 6743

; ----------------------------------------------------------------------
; DATOS trozo_6747: El dibujo 10, en X 3248 y linea 248
;   0x6747..0x674b  (4 bytes)
DATA_trozo_6747:
	defb 00ah,0b0h,00ch,01fh	; 6747

; ----------------------------------------------------------------------
; DATOS trozo_674B: El dibujo 16, en X 3248 y linea 240
;   0x674b..0x674f  (4 bytes)
DATA_trozo_674B:
	defb 010h,0b0h,00ch,01eh	; 674b

; ----------------------------------------------------------------------
; DATOS trozo_674F: El dibujo 10, en X 3120 y linea 248
;   0x674f..0x6753  (4 bytes)
DATA_trozo_674F:
	defb 00ah,030h,00ch,01fh	; 674f

; ----------------------------------------------------------------------
; DATOS trozo_6753: El dibujo 16, en X 3120 y linea 224
;   0x6753..0x6757  (4 bytes)
DATA_trozo_6753:
	defb 010h,030h,00ch,01ch	; 6753

; ----------------------------------------------------------------------
; DATOS trozo_6757: El dibujo 16, en X 3120 y linea 240
;   0x6757..0x675b  (4 bytes)
DATA_trozo_6757:
	defb 010h,030h,00ch,01eh	; 6757

; ----------------------------------------------------------------------
; DATOS trozo_675B: El dibujo 15, en X 3136 y linea 232
;   0x675b..0x675f  (4 bytes)
DATA_trozo_675B:
	defb 00fh,040h,00ch,01dh	; 675b

; ----------------------------------------------------------------------
; DATOS trozo_675F: El dibujo 12, en X 3256 y linea 216
;   0x675f..0x6763  (4 bytes)
DATA_trozo_675F:
	defb 00ch,0b8h,00ch,01bh	; 675f

; ----------------------------------------------------------------------
; DATOS trozo_6763: El dibujo 17, en X 4080 y linea 208
;   0x6763..0x6767  (4 bytes)
DATA_trozo_6763:
	defb 011h,0f0h,00fh,01ah	; 6763

; ----------------------------------------------------------------------
; DATOS trozo_6767: El dibujo 16, en X 4080 y linea 224
;   0x6767..0x676b  (4 bytes)
DATA_trozo_6767:
	defb 010h,0f0h,00fh,01ch	; 6767

; ----------------------------------------------------------------------
; DATOS trozo_676B: El dibujo 18, en X 4144 y linea 216
;   0x676b..0x676f  (4 bytes)
DATA_trozo_676B:
	defb 012h,030h,010h,01bh	; 676b

; ----------------------------------------------------------------------
; DATOS trozo_676F: El dibujo 17, en X 4224 y linea 208
;   0x676f..0x6773  (4 bytes)
DATA_trozo_676F:
	defb 011h,080h,010h,01ah	; 676f

; ----------------------------------------------------------------------
; DATOS trozo_6773: El dibujo 18, en X 4288 y linea 216
;   0x6773..0x6777  (4 bytes)
DATA_trozo_6773:
	defb 012h,0c0h,010h,01bh	; 6773

; ----------------------------------------------------------------------
; DATOS trozo_6777: El dibujo 17, en X 4352 y linea 208
;   0x6777..0x677b  (4 bytes)
DATA_trozo_6777:
	defb 011h,000h,011h,01ah	; 6777

; ----------------------------------------------------------------------
; DATOS trozo_677B: El dibujo 20, en X 4080 y linea 224, repetido
;   0x677b..0x6781  (6 bytes)
DATA_trozo_677B:
	defb 014h,0f0h,08fh,01ch,038h,003h	; 677b

; ----------------------------------------------------------------------
; DATOS trozo_6781: El dibujo 0, en X 4208 y linea 136, repetido
;   0x6781..0x6787  (6 bytes)
DATA_trozo_6781:
	defb 000h,070h,090h,011h,003h,006h	; 6781

; ----------------------------------------------------------------------
; DATOS trozo_6787: El dibujo 1, en X 4208 y linea 184
;   0x6787..0x678b  (4 bytes)
DATA_trozo_6787:
	defb 001h,070h,010h,017h	; 6787

; ----------------------------------------------------------------------
; DATOS trozo_678B: El dibujo 0, en X 4208 y linea 192
;   0x678b..0x678f  (4 bytes)
DATA_trozo_678B:
	defb 000h,070h,010h,018h	; 678b

; ----------------------------------------------------------------------
; DATOS trozo_678F: El dibujo 1, en X 4208 y linea 216
;   0x678f..0x6793  (4 bytes)
DATA_trozo_678F:
	defb 001h,070h,010h,01bh	; 678f

; ----------------------------------------------------------------------
; DATOS trozo_6793: El dibujo 20, en X 4432 y linea 176, repetido
;   0x6793..0x6799  (6 bytes)
DATA_trozo_6793:
	defb 014h,050h,091h,016h,01ch,003h	; 6793

; ----------------------------------------------------------------------
; DATOS trozo_6799: El dibujo 23, en X 4080 y linea 248, repetido
;   0x6799..0x679f  (6 bytes)
DATA_trozo_6799:
	defb 017h,0f0h,08fh,01fh,020h,004h	; 6799

; ----------------------------------------------------------------------
; DATOS trozo_679F: El dibujo 23, en X 4432 y linea 200, repetido
;   0x679f..0x67a5  (6 bytes)
DATA_trozo_679F:
	defb 017h,050h,091h,019h,00ch,004h	; 679f

; ----------------------------------------------------------------------
; DATOS trozo_67A5: El dibujo 23, en X 4368 y linea 248, repetido
;   0x67a5..0x67ab  (6 bytes)
DATA_trozo_67A5:
	defb 017h,010h,091h,01fh,014h,004h	; 67a5

; ----------------------------------------------------------------------
; DATOS trozo_67AB: El dibujo 23, en X 4560 y linea 200, repetido
;   0x67ab..0x67b1  (6 bytes)
DATA_trozo_67AB:
	defb 017h,0d0h,091h,019h,00ch,004h	; 67ab

; ----------------------------------------------------------------------
; DATOS trozo_67B1: El dibujo 23, en X 4560 y linea 248, repetido
;   0x67b1..0x67b7  (6 bytes)
DATA_trozo_67B1:
	defb 017h,0d0h,091h,01fh,018h,004h	; 67b1

; ----------------------------------------------------------------------
; DATOS trozo_67B7: El dibujo 22, en X 4568 y linea 280, repetido
;   0x67b7..0x67bd  (6 bytes)
DATA_trozo_67B7:
	defb 016h,0d8h,091h,023h,038h,001h	; 67b7

; ----------------------------------------------------------------------
; DATOS trozo_67BD: El dibujo 25, en X 4528 y linea 200
;   0x67bd..0x67c1  (4 bytes)
DATA_trozo_67BD:
	defb 019h,0b0h,011h,019h	; 67bd

; ----------------------------------------------------------------------
; DATOS trozo_67C1: El dibujo 25, en X 4336 y linea 248
;   0x67c1..0x67c5  (4 bytes)
DATA_trozo_67C1:
	defb 019h,0f0h,010h,01fh	; 67c1

; ----------------------------------------------------------------------
; DATOS trozo_67C5: El dibujo 22, en X 4072 y linea 280, repetido
;   0x67c5..0x67cb  (6 bytes)
DATA_trozo_67C5:
	defb 016h,0e8h,08fh,023h,020h,001h	; 67c5

; ----------------------------------------------------------------------
; DATOS trozo_67CB: El dibujo 42, en X 4064 y linea 224
;   0x67cb..0x67cf  (4 bytes)
DATA_trozo_67CB:
	defb 0aah,0e0h,00fh,01ch	; 67cb

; ----------------------------------------------------------------------
; DATOS trozo_67CF: El dibujo 43, en X 4416 y linea 224
;   0x67cf..0x67d3  (4 bytes)
DATA_trozo_67CF:
	defb 02bh,040h,011h,01ch	; 67cf

; ----------------------------------------------------------------------
; DATOS trozo_67D3: El dibujo 43, en X 4064 y linea 272
;   0x67d3..0x67d7  (4 bytes)
DATA_trozo_67D3:
	defb 02bh,0e0h,00fh,022h	; 67d3

; ----------------------------------------------------------------------
; DATOS trozo_67D7: El dibujo 46, en X 4656 y linea 176
;   0x67d7..0x67db  (4 bytes)
DATA_trozo_67D7:
	defb 0aeh,030h,012h,016h	; 67d7

; ----------------------------------------------------------------------
; DATOS trozo_67DB: El dibujo 47, en X 4656 y linea 224
;   0x67db..0x67df  (4 bytes)
DATA_trozo_67DB:
	defb 02fh,030h,012h,01ch	; 67db

; ----------------------------------------------------------------------
; DATOS trozo_67DF: El dibujo 42, en X 4416 y linea 176
;   0x67df..0x67e3  (4 bytes)
DATA_trozo_67DF:
	defb 0aah,040h,011h,016h	; 67df

; ----------------------------------------------------------------------
; DATOS trozo_67E3: El dibujo 45, en X 4064 y linea 256
;   0x67e3..0x67e7  (4 bytes)
DATA_trozo_67E3:
	defb 02dh,0e0h,00fh,020h	; 67e3

; ----------------------------------------------------------------------
; DATOS trozo_67E7: El dibujo 45, en X 4416 y linea 208
;   0x67e7..0x67eb  (4 bytes)
DATA_trozo_67E7:
	defb 02dh,040h,011h,01ah	; 67e7

; ----------------------------------------------------------------------
; DATOS trozo_67EB: El dibujo 44, en X 4656 y linea 208
;   0x67eb..0x67ef  (4 bytes)
DATA_trozo_67EB:
	defb 02ch,030h,012h,01ah	; 67eb

; ----------------------------------------------------------------------
; DATOS trozo_67EF: El dibujo 21, en X 4752 y linea 248, repetido
;   0x67ef..0x67f5  (6 bytes)
DATA_trozo_67EF:
	defb 015h,090h,092h,01fh,018h,004h	; 67ef

; ----------------------------------------------------------------------
; DATOS trozo_67F5: El dibujo 20, en X 4944 y linea 224, repetido
;   0x67f5..0x67fb  (6 bytes)
DATA_trozo_67F5:
	defb 014h,050h,093h,01ch,01ch,003h	; 67f5

; ----------------------------------------------------------------------
; DATOS trozo_67FB: El dibujo 23, en X 4944 y linea 248, repetido
;   0x67fb..0x6801  (6 bytes)
DATA_trozo_67FB:
	defb 017h,050h,093h,01fh,008h,004h	; 67fb

; ----------------------------------------------------------------------
; DATOS trozo_6801: El dibujo 31, en X 4768 y linea 224
;   0x6801..0x6805  (4 bytes)
DATA_trozo_6801:
	defb 01fh,0a0h,012h,01ch	; 6801

; ----------------------------------------------------------------------
; DATOS trozo_6805: El dibujo 30, en X 4784 y linea 224, repetido
;   0x6805..0x680b  (6 bytes)
DATA_trozo_6805:
	defb 01eh,0b0h,092h,01ch,010h,004h	; 6805

; ----------------------------------------------------------------------
; DATOS trozo_680B: El dibujo 43, en X 4928 y linea 272
;   0x680b..0x680f  (4 bytes)
DATA_trozo_680B:
	defb 02bh,040h,013h,022h	; 680b

; ----------------------------------------------------------------------
; DATOS trozo_680F: El dibujo 42, en X 4928 y linea 224
;   0x680f..0x6813  (4 bytes)
DATA_trozo_680F:
	defb 0aah,040h,013h,01ch	; 680f

; ----------------------------------------------------------------------
; DATOS trozo_6813: El dibujo 46, en X 4752 y linea 224
;   0x6813..0x6817  (4 bytes)
DATA_trozo_6813:
	defb 0aeh,090h,012h,01ch	; 6813

; ----------------------------------------------------------------------
; DATOS trozo_6817: El dibujo 47, en X 4752 y linea 272
;   0x6817..0x681b  (4 bytes)
DATA_trozo_6817:
	defb 02fh,090h,012h,022h	; 6817

; ----------------------------------------------------------------------
; DATOS trozo_681B: El dibujo 44, en X 4752 y linea 256
;   0x681b..0x681f  (4 bytes)
DATA_trozo_681B:
	defb 02ch,090h,012h,020h	; 681b

; ----------------------------------------------------------------------
; DATOS trozo_681F: El dibujo 45, en X 4928 y linea 256
;   0x681f..0x6823  (4 bytes)
DATA_trozo_681F:
	defb 02dh,040h,013h,020h	; 681f

; ----------------------------------------------------------------------
; DATOS trozo_6823: El dibujo 41, en X 4912 y linea 224
;   0x6823..0x6827  (4 bytes)
DATA_trozo_6823:
	defb 029h,030h,013h,01ch	; 6823

; ----------------------------------------------------------------------
; DATOS trozo_6827: El dibujo 35, en X 4744 y linea 200
;   0x6827..0x682b  (4 bytes)
DATA_trozo_6827:
	defb 023h,088h,012h,019h	; 6827

; ----------------------------------------------------------------------
; DATOS trozo_682B: El dibujo 37, en X 4752 y linea 208
;   0x682b..0x682f  (4 bytes)
DATA_trozo_682B:
	defb 025h,090h,012h,01ah	; 682b

; ----------------------------------------------------------------------
; DATOS trozo_682F: El dibujo 38, en X 4760 y linea 216
;   0x682f..0x6833  (4 bytes)
DATA_trozo_682F:
	defb 026h,098h,012h,01bh	; 682f

; ----------------------------------------------------------------------
; DATOS trozo_6833: El dibujo 34, en X 4744 y linea 192
;   0x6833..0x6837  (4 bytes)
DATA_trozo_6833:
	defb 0a2h,088h,012h,018h	; 6833

; ----------------------------------------------------------------------
; DATOS trozo_6837: El dibujo 36, en X 4944 y linea 200
;   0x6837..0x683b  (4 bytes)
DATA_trozo_6837:
	defb 024h,050h,013h,019h	; 6837

; ----------------------------------------------------------------------
; DATOS trozo_683B: El dibujo 34, en X 4944 y linea 192
;   0x683b..0x683f  (4 bytes)
DATA_trozo_683B:
	defb 0a2h,050h,013h,018h	; 683b

; ----------------------------------------------------------------------
; DATOS trozo_683F: El dibujo 49, en X 4928 y linea 216
;   0x683f..0x6843  (4 bytes)
DATA_trozo_683F:
	defb 031h,040h,013h,01bh	; 683f

; ----------------------------------------------------------------------
; DATOS trozo_6843: El dibujo 48, en X 4936 y linea 208
;   0x6843..0x6847  (4 bytes)
DATA_trozo_6843:
	defb 030h,048h,013h,01ah	; 6843

; ----------------------------------------------------------------------
; DATOS trozo_6847: El dibujo 25, en X 5008 y linea 248
;   0x6847..0x684b  (4 bytes)
DATA_trozo_6847:
	defb 019h,090h,013h,01fh	; 6847

; ----------------------------------------------------------------------
; DATOS trozo_684B: El dibujo 23, en X 5040 y linea 248, repetido
;   0x684b..0x6851  (6 bytes)
DATA_trozo_684B:
	defb 017h,0b0h,093h,01fh,010h,004h	; 684b

; ----------------------------------------------------------------------
; DATOS trozo_6851: El dibujo 22, en X 5048 y linea 280, repetido
;   0x6851..0x6857  (6 bytes)
DATA_trozo_6851:
	defb 016h,0b8h,093h,023h,040h,001h	; 6851

; ----------------------------------------------------------------------
; DATOS trozo_6857: El dibujo 21, en X 5168 y linea 248, repetido
;   0x6857..0x685d  (6 bytes)
DATA_trozo_6857:
	defb 015h,030h,094h,01fh,01eh,004h	; 6857

; ----------------------------------------------------------------------
; DATOS trozo_685D: El dibujo 23, en X 5408 y linea 248, repetido
;   0x685d..0x6863  (6 bytes)
DATA_trozo_685D:
	defb 017h,020h,095h,01fh,010h,004h	; 685d

; ----------------------------------------------------------------------
; DATOS trozo_6863: El dibujo 31, en X 5184 y linea 224
;   0x6863..0x6867  (4 bytes)
DATA_trozo_6863:
	defb 01fh,040h,014h,01ch	; 6863

; ----------------------------------------------------------------------
; DATOS trozo_6867: El dibujo 30, en X 5200 y linea 224, repetido
;   0x6867..0x686d  (6 bytes)
DATA_trozo_6867:
	defb 01eh,050h,094h,01ch,016h,004h	; 6867

; ----------------------------------------------------------------------
; DATOS trozo_686D: El dibujo 43, en X 5392 y linea 272
;   0x686d..0x6871  (4 bytes)
DATA_trozo_686D:
	defb 02bh,010h,015h,022h	; 686d

; ----------------------------------------------------------------------
; DATOS trozo_6871: El dibujo 42, en X 5392 y linea 224
;   0x6871..0x6875  (4 bytes)
DATA_trozo_6871:
	defb 0aah,010h,015h,01ch	; 6871

; ----------------------------------------------------------------------
; DATOS trozo_6875: El dibujo 46, en X 5168 y linea 224
;   0x6875..0x6879  (4 bytes)
DATA_trozo_6875:
	defb 0aeh,030h,014h,01ch	; 6875

; ----------------------------------------------------------------------
; DATOS trozo_6879: El dibujo 47, en X 5168 y linea 272
;   0x6879..0x687d  (4 bytes)
DATA_trozo_6879:
	defb 02fh,030h,014h,022h	; 6879

; ----------------------------------------------------------------------
; DATOS trozo_687D: El dibujo 44, en X 5168 y linea 256
;   0x687d..0x6881  (4 bytes)
DATA_trozo_687D:
	defb 02ch,030h,014h,020h	; 687d

; ----------------------------------------------------------------------
; DATOS trozo_6881: El dibujo 45, en X 5392 y linea 256
;   0x6881..0x6885  (4 bytes)
DATA_trozo_6881:
	defb 02dh,010h,015h,020h	; 6881

; ----------------------------------------------------------------------
; DATOS trozo_6885: El dibujo 41, en X 5376 y linea 224
;   0x6885..0x6889  (4 bytes)
DATA_trozo_6885:
	defb 029h,000h,015h,01ch	; 6885

; ----------------------------------------------------------------------
; DATOS trozo_6889: El dibujo 35, en X 5160 y linea 200
;   0x6889..0x688d  (4 bytes)
DATA_trozo_6889:
	defb 023h,028h,014h,019h	; 6889

; ----------------------------------------------------------------------
; DATOS trozo_688D: El dibujo 37, en X 5168 y linea 208
;   0x688d..0x6891  (4 bytes)
DATA_trozo_688D:
	defb 025h,030h,014h,01ah	; 688d

; ----------------------------------------------------------------------
; DATOS trozo_6891: El dibujo 38, en X 5176 y linea 216
;   0x6891..0x6895  (4 bytes)
DATA_trozo_6891:
	defb 026h,038h,014h,01bh	; 6891

; ----------------------------------------------------------------------
; DATOS trozo_6895: El dibujo 34, en X 5160 y linea 192
;   0x6895..0x6899  (4 bytes)
DATA_trozo_6895:
	defb 0a2h,028h,014h,018h	; 6895

; ----------------------------------------------------------------------
; DATOS trozo_6899: El dibujo 36, en X 5408 y linea 200
;   0x6899..0x689d  (4 bytes)
DATA_trozo_6899:
	defb 024h,020h,015h,019h	; 6899

; ----------------------------------------------------------------------
; DATOS trozo_689D: El dibujo 34, en X 5408 y linea 192
;   0x689d..0x68a1  (4 bytes)
DATA_trozo_689D:
	defb 0a2h,020h,015h,018h	; 689d

; ----------------------------------------------------------------------
; DATOS trozo_68A1: El dibujo 49, en X 5392 y linea 216
;   0x68a1..0x68a5  (4 bytes)
DATA_trozo_68A1:
	defb 031h,010h,015h,01bh	; 68a1

; ----------------------------------------------------------------------
; DATOS trozo_68A5: El dibujo 48, en X 5400 y linea 208
;   0x68a5..0x68a9  (4 bytes)
DATA_trozo_68A5:
	defb 030h,018h,015h,01ah	; 68a5

; ----------------------------------------------------------------------
; DATOS trozo_68A9: El dibujo 11, en X 3760 y linea 240, repetido
;   0x68a9..0x68af  (6 bytes)
DATA_trozo_68A9:
	defb 00bh,0b0h,08eh,01eh,010h,001h	; 68a9

; ----------------------------------------------------------------------
; DATOS trozo_68AF: El dibujo 12, en X 3888 y linea 224
;   0x68af..0x68b3  (4 bytes)
DATA_trozo_68AF:
	defb 00ch,030h,00fh,01ch	; 68af

; ----------------------------------------------------------------------
; DATOS trozo_68B3: El dibujo 13, en X 3896 y linea 216
;   0x68b3..0x68b7  (4 bytes)
DATA_trozo_68B3:
	defb 00dh,038h,00fh,01bh	; 68b3

; ----------------------------------------------------------------------
; DATOS trozo_68B7: El dibujo 10, en X 3888 y linea 248
;   0x68b7..0x68bb  (4 bytes)
DATA_trozo_68B7:
	defb 00ah,030h,00fh,01fh	; 68b7

; ----------------------------------------------------------------------
; DATOS trozo_68BB: El dibujo 16, en X 3888 y linea 240
;   0x68bb..0x68bf  (4 bytes)
DATA_trozo_68BB:
	defb 010h,030h,00fh,01eh	; 68bb

; ----------------------------------------------------------------------
; DATOS trozo_68BF: El dibujo 17, en X 5872 y linea 208
;   0x68bf..0x68c3  (4 bytes)
DATA_trozo_68BF:
	defb 011h,0f0h,016h,01ah	; 68bf

; ----------------------------------------------------------------------
; DATOS trozo_68C3: El dibujo 18, en X 5936 y linea 216, repetido
;   0x68c3..0x68c9  (6 bytes)
DATA_trozo_68C3:
	defb 012h,030h,097h,01bh,010h,002h	; 68c3

; ----------------------------------------------------------------------
; DATOS trozo_68C9: El dibujo 17, en X 6064 y linea 208
;   0x68c9..0x68cd  (4 bytes)
DATA_trozo_68C9:
	defb 011h,0b0h,017h,01ah	; 68c9

; ----------------------------------------------------------------------
; DATOS trozo_68CD: El dibujo 16, en X 5872 y linea 224
;   0x68cd..0x68d1  (4 bytes)
DATA_trozo_68CD:
	defb 010h,0f0h,016h,01ch	; 68cd

; ----------------------------------------------------------------------
; DATOS trozo_68D1: El dibujo 18, en X 6128 y linea 216
;   0x68d1..0x68d5  (4 bytes)
DATA_trozo_68D1:
	defb 012h,0f0h,017h,01bh	; 68d1

; ----------------------------------------------------------------------
; DATOS trozo_68D5: El dibujo 16, en X 6064 y linea 224
;   0x68d5..0x68d9  (4 bytes)
DATA_trozo_68D5:
	defb 010h,0b0h,017h,01ch	; 68d5

; ----------------------------------------------------------------------
; DATOS trozo_68D9: El dibujo 11, en X 5872 y linea 240
;   0x68d9..0x68dd  (4 bytes)
DATA_trozo_68D9:
	defb 00bh,0f0h,016h,01eh	; 68d9

; ----------------------------------------------------------------------
; DATOS trozo_68DD: El dibujo 10, en X 5936 y linea 248
;   0x68dd..0x68e1  (4 bytes)
DATA_trozo_68DD:
	defb 00ah,030h,017h,01fh	; 68dd

; ----------------------------------------------------------------------
; DATOS trozo_68E1: El dibujo 10, en X 6000 y linea 248
;   0x68e1..0x68e5  (4 bytes)
DATA_trozo_68E1:
	defb 00ah,070h,017h,01fh	; 68e1

; ----------------------------------------------------------------------
; DATOS trozo_68E5: El dibujo 16, en X 5936 y linea 240
;   0x68e5..0x68e9  (4 bytes)
DATA_trozo_68E5:
	defb 010h,030h,017h,01eh	; 68e5

; ----------------------------------------------------------------------
; DATOS trozo_68E9: El dibujo 12, en X 5872 y linea 216
;   0x68e9..0x68ed  (4 bytes)
DATA_trozo_68E9:
	defb 00ch,0f0h,016h,01bh	; 68e9

; ----------------------------------------------------------------------
; DATOS trozo_68ED: El dibujo 13, en X 5880 y linea 208
;   0x68ed..0x68f1  (4 bytes)
DATA_trozo_68ED:
	defb 00dh,0f8h,016h,01ah	; 68ed

; ----------------------------------------------------------------------
; DATOS trozo_68F1: El dibujo 12, en X 5960 y linea 224
;   0x68f1..0x68f5  (4 bytes)
DATA_trozo_68F1:
	defb 00ch,048h,017h,01ch	; 68f1

; ----------------------------------------------------------------------
; DATOS trozo_68F5: El dibujo 0, en X 5888 y linea 184
;   0x68f5..0x68f9  (4 bytes)
DATA_trozo_68F5:
	defb 000h,000h,017h,017h	; 68f5

; ----------------------------------------------------------------------
; DATOS trozo_68F9: El dibujo 1, en X 5888 y linea 176
;   0x68f9..0x68fd  (4 bytes)
DATA_trozo_68F9:
	defb 001h,000h,017h,016h	; 68f9

; ----------------------------------------------------------------------
; DATOS trozo_68FD: El dibujo 0, en X 5888 y linea 152
;   0x68fd..0x6901  (4 bytes)
DATA_trozo_68FD:
	defb 000h,000h,017h,013h	; 68fd

; ----------------------------------------------------------------------
; DATOS trozo_6901: El dibujo 8, en X 5888 y linea 144
;   0x6901..0x6905  (4 bytes)
DATA_trozo_6901:
	defb 008h,000h,017h,012h	; 6901

; ----------------------------------------------------------------------
; DATOS trozo_6905: El dibujo 14, en X 5968 y linea 216
;   0x6905..0x6909  (4 bytes)
DATA_trozo_6905:
	defb 00eh,050h,017h,01bh	; 6905

; ----------------------------------------------------------------------
; DATOS trozo_6909: El dibujo 9, en X 5928 y linea 144
;   0x6909..0x690d  (4 bytes)
DATA_trozo_6909:
	defb 009h,028h,017h,012h	; 6909

; ----------------------------------------------------------------------
; DATOS trozo_690D: El dibujo 19, en X 5920 y linea 224
;   0x690d..0x6911  (4 bytes)
DATA_trozo_690D:
	defb 013h,020h,017h,01ch	; 690d

; ----------------------------------------------------------------------
; DATOS trozo_6911: El dibujo 12, en X 6080 y linea 216
;   0x6911..0x6915  (4 bytes)
DATA_trozo_6911:
	defb 00ch,0c0h,017h,01bh	; 6911

; ----------------------------------------------------------------------
; DATOS trozo_6915: El dibujo 13, en X 6088 y linea 208
;   0x6915..0x6919  (4 bytes)
DATA_trozo_6915:
	defb 00dh,0c8h,017h,01ah	; 6915

; ----------------------------------------------------------------------
; DATOS trozo_6919: El dibujo 5, en X 6096 y linea 144
;   0x6919..0x691d  (4 bytes)
DATA_trozo_6919:
	defb 005h,0d0h,017h,012h	; 6919

; ----------------------------------------------------------------------
; DATOS trozo_691D: El dibujo 8, en X 6096 y linea 152
;   0x691d..0x6921  (4 bytes)
DATA_trozo_691D:
	defb 008h,0d0h,017h,013h	; 691d

; ----------------------------------------------------------------------
; DATOS trozo_6921: El dibujo 0, en X 6096 y linea 160, repetido
;   0x6921..0x6927  (6 bytes)
DATA_trozo_6921:
	defb 000h,0d0h,097h,014h,003h,006h	; 6921

; ----------------------------------------------------------------------
; DATOS trozo_6927: El dibujo 4, en X 6056 y linea 144
;   0x6927..0x692b  (4 bytes)
DATA_trozo_6927:
	defb 004h,0a8h,017h,012h	; 6927

; ----------------------------------------------------------------------
; DATOS trozo_692B: El dibujo 6, en X 6120 y linea 144
;   0x692b..0x692f  (4 bytes)
DATA_trozo_692B:
	defb 006h,0e8h,017h,012h	; 692b

; ----------------------------------------------------------------------
; DATOS trozo_692F: El dibujo 7, en X 6056 y linea 152
;   0x692f..0x6933  (4 bytes)
DATA_trozo_692F:
	defb 007h,0a8h,017h,013h	; 692f

; ----------------------------------------------------------------------
; DATOS trozo_6933: El dibujo 9, en X 6128 y linea 152
;   0x6933..0x6937  (4 bytes)
DATA_trozo_6933:
	defb 009h,0f0h,017h,013h	; 6933

; ----------------------------------------------------------------------
; DATOS trozo_6937: El dibujo 17, en X 6192 y linea 208
;   0x6937..0x693b  (4 bytes)
DATA_trozo_6937:
	defb 011h,030h,018h,01ah	; 6937

; ----------------------------------------------------------------------
; DATOS trozo_693B: El dibujo 18, en X 6256 y linea 216
;   0x693b..0x693f  (4 bytes)
DATA_trozo_693B:
	defb 012h,070h,018h,01bh	; 693b

; ----------------------------------------------------------------------
; DATOS trozo_693F: El dibujo 16, en X 6192 y linea 224
;   0x693f..0x6943  (4 bytes)
DATA_trozo_693F:
	defb 010h,030h,018h,01ch	; 693f

; ----------------------------------------------------------------------
; DATOS trozo_6943: El dibujo 13, en X 6208 y linea 208
;   0x6943..0x6947  (4 bytes)
DATA_trozo_6943:
	defb 00dh,040h,018h,01ah	; 6943

; ----------------------------------------------------------------------
; DATOS trozo_6947: El dibujo 12, en X 6200 y linea 216
;   0x6947..0x694b  (4 bytes)
DATA_trozo_6947:
	defb 00ch,038h,018h,01bh	; 6947

; ----------------------------------------------------------------------
; DATOS trozo_694B: El dibujo 11, en X 6064 y linea 240
;   0x694b..0x694f  (4 bytes)
DATA_trozo_694B:
	defb 00bh,0b0h,017h,01eh	; 694b

; ----------------------------------------------------------------------
; DATOS trozo_694F: El dibujo 10, en X 6128 y linea 248
;   0x694f..0x6953  (4 bytes)
DATA_trozo_694F:
	defb 00ah,0f0h,017h,01fh	; 694f

; ----------------------------------------------------------------------
; DATOS trozo_6953: El dibujo 11, en X 6192 y linea 240
;   0x6953..0x6957  (4 bytes)
DATA_trozo_6953:
	defb 00bh,030h,018h,01eh	; 6953

; ----------------------------------------------------------------------
; DATOS trozo_6957: El dibujo 16, en X 6128 y linea 240
;   0x6957..0x695b  (4 bytes)
DATA_trozo_6957:
	defb 010h,0f0h,017h,01eh	; 6957

; ----------------------------------------------------------------------
; DATOS trozo_695B: El dibujo 1, en X 6216 y linea 200
;   0x695b..0x695f  (4 bytes)
DATA_trozo_695B:
	defb 001h,048h,018h,019h	; 695b

; ----------------------------------------------------------------------
; DATOS trozo_695F: El dibujo 0, en X 6216 y linea 176
;   0x695f..0x6963  (4 bytes)
DATA_trozo_695F:
	defb 000h,048h,018h,016h	; 695f

; ----------------------------------------------------------------------
; DATOS trozo_6963: El dibujo 1, en X 6216 y linea 168
;   0x6963..0x6967  (4 bytes)
DATA_trozo_6963:
	defb 001h,048h,018h,015h	; 6963

; ----------------------------------------------------------------------
; DATOS trozo_6967: El dibujo 0, en X 6216 y linea 144
;   0x6967..0x696b  (4 bytes)
DATA_trozo_6967:
	defb 000h,048h,018h,012h	; 6967

; ----------------------------------------------------------------------
; DATOS trozo_696B: El dibujo 10, en X 6256 y linea 248
;   0x696b..0x696f  (4 bytes)
DATA_trozo_696B:
	defb 00ah,070h,018h,01fh	; 696b

; ----------------------------------------------------------------------
; DATOS trozo_696F: El dibujo 16, en X 6256 y linea 240
;   0x696f..0x6973  (4 bytes)
DATA_trozo_696F:
	defb 010h,070h,018h,01eh	; 696f

; ----------------------------------------------------------------------
; DATOS trozo_6973: El dibujo 11, en X 6320 y linea 240
;   0x6973..0x6977  (4 bytes)
DATA_trozo_6973:
	defb 00bh,0b0h,018h,01eh	; 6973

; ----------------------------------------------------------------------
; DATOS trozo_6977: El dibujo 17, en X 6320 y linea 208
;   0x6977..0x697b  (4 bytes)
DATA_trozo_6977:
	defb 011h,0b0h,018h,01ah	; 6977

; ----------------------------------------------------------------------
; DATOS trozo_697B: El dibujo 16, en X 6320 y linea 224
;   0x697b..0x697f  (4 bytes)
DATA_trozo_697B:
	defb 010h,0b0h,018h,01ch	; 697b

; ----------------------------------------------------------------------
; DATOS trozo_697F: El dibujo 19, en X 6264 y linea 232
;   0x697f..0x6983  (4 bytes)
DATA_trozo_697F:
	defb 013h,078h,018h,01dh	; 697f

; ----------------------------------------------------------------------
; DATOS trozo_6983: El dibujo 14, en X 6344 y linea 208
;   0x6983..0x6987  (4 bytes)
DATA_trozo_6983:
	defb 00eh,0c8h,018h,01ah	; 6983

; ----------------------------------------------------------------------
; DATOS trozo_6987: El dibujo 12, en X 6336 y linea 216
;   0x6987..0x698b  (4 bytes)
DATA_trozo_6987:
	defb 00ch,0c0h,018h,01bh	; 6987

; ----------------------------------------------------------------------
; DATOS trozo_698B: El dibujo 17, en X 6384 y linea 208
;   0x698b..0x698f  (4 bytes)
DATA_trozo_698B:
	defb 011h,0f0h,018h,01ah	; 698b

; ----------------------------------------------------------------------
; DATOS trozo_698F: El dibujo 18, en X 6448 y linea 216, repetido
;   0x698f..0x6995  (6 bytes)
DATA_trozo_698F:
	defb 012h,030h,099h,01bh,010h,002h	; 698f

; ----------------------------------------------------------------------
; DATOS trozo_6995: El dibujo 16, en X 6384 y linea 224
;   0x6995..0x6999  (4 bytes)
DATA_trozo_6995:
	defb 010h,0f0h,018h,01ch	; 6995

; ----------------------------------------------------------------------
; DATOS trozo_6999: El dibujo 13, en X 6472 y linea 216
;   0x6999..0x699d  (4 bytes)
DATA_trozo_6999:
	defb 00dh,048h,019h,01bh	; 6999

; ----------------------------------------------------------------------
; DATOS trozo_699D: El dibujo 12, en X 6464 y linea 224
;   0x699d..0x69a1  (4 bytes)
DATA_trozo_699D:
	defb 00ch,040h,019h,01ch	; 699d

; ----------------------------------------------------------------------
; DATOS trozo_69A1: El dibujo 5, en X 6480 y linea 144
;   0x69a1..0x69a5  (4 bytes)
DATA_trozo_69A1:
	defb 005h,050h,019h,012h	; 69a1

; ----------------------------------------------------------------------
; DATOS trozo_69A5: El dibujo 8, en X 6480 y linea 152
;   0x69a5..0x69a9  (4 bytes)
DATA_trozo_69A5:
	defb 008h,050h,019h,013h	; 69a5

; ----------------------------------------------------------------------
; DATOS trozo_69A9: El dibujo 0, en X 6480 y linea 160
;   0x69a9..0x69ad  (4 bytes)
DATA_trozo_69A9:
	defb 000h,050h,019h,014h	; 69a9

; ----------------------------------------------------------------------
; DATOS trozo_69AD: El dibujo 1, en X 6480 y linea 184
;   0x69ad..0x69b1  (4 bytes)
DATA_trozo_69AD:
	defb 001h,050h,019h,017h	; 69ad

; ----------------------------------------------------------------------
; DATOS trozo_69B1: El dibujo 0, en X 6480 y linea 192
;   0x69b1..0x69b5  (4 bytes)
DATA_trozo_69B1:
	defb 000h,050h,019h,018h	; 69b1

; ----------------------------------------------------------------------
; DATOS trozo_69B5: El dibujo 4, en X 6440 y linea 144
;   0x69b5..0x69b9  (4 bytes)
DATA_trozo_69B5:
	defb 004h,028h,019h,012h	; 69b5

; ----------------------------------------------------------------------
; DATOS trozo_69B9: El dibujo 6, en X 6504 y linea 144
;   0x69b9..0x69bd  (4 bytes)
DATA_trozo_69B9:
	defb 006h,068h,019h,012h	; 69b9

; ----------------------------------------------------------------------
; DATOS trozo_69BD: El dibujo 7, en X 6440 y linea 152
;   0x69bd..0x69c1  (4 bytes)
DATA_trozo_69BD:
	defb 007h,028h,019h,013h	; 69bd

; ----------------------------------------------------------------------
; DATOS trozo_69C1: El dibujo 9, en X 6512 y linea 152
;   0x69c1..0x69c5  (4 bytes)
DATA_trozo_69C1:
	defb 009h,070h,019h,013h	; 69c1

; ----------------------------------------------------------------------
; DATOS trozo_69C5: El dibujo 10, en X 6384 y linea 248
;   0x69c5..0x69c9  (4 bytes)
DATA_trozo_69C5:
	defb 00ah,0f0h,018h,01fh	; 69c5

; ----------------------------------------------------------------------
; DATOS trozo_69C9: El dibujo 11, en X 6448 y linea 240
;   0x69c9..0x69cd  (4 bytes)
DATA_trozo_69C9:
	defb 00bh,030h,019h,01eh	; 69c9

; ----------------------------------------------------------------------
; DATOS trozo_69CD: El dibujo 10, en X 6512 y linea 248
;   0x69cd..0x69d1  (4 bytes)
DATA_trozo_69CD:
	defb 00ah,070h,019h,01fh	; 69cd

; ----------------------------------------------------------------------
; DATOS trozo_69D1: El dibujo 16, en X 6384 y linea 240
;   0x69d1..0x69d5  (4 bytes)
DATA_trozo_69D1:
	defb 010h,0f0h,018h,01eh	; 69d1

; ----------------------------------------------------------------------
; DATOS trozo_69D5: El dibujo 16, en X 6512 y linea 240
;   0x69d5..0x69d9  (4 bytes)
DATA_trozo_69D5:
	defb 010h,070h,019h,01eh	; 69d5

; ----------------------------------------------------------------------
; DATOS trozo_69D9: El dibujo 15, en X 6408 y linea 232
;   0x69d9..0x69dd  (4 bytes)
DATA_trozo_69D9:
	defb 00fh,008h,019h,01dh	; 69d9

; ----------------------------------------------------------------------
; DATOS trozo_69DD: El dibujo 17, en X 6576 y linea 208
;   0x69dd..0x69e1  (4 bytes)
DATA_trozo_69DD:
	defb 011h,0b0h,019h,01ah	; 69dd

; ----------------------------------------------------------------------
; DATOS trozo_69E1: El dibujo 16, en X 6576 y linea 224
;   0x69e1..0x69e5  (4 bytes)
DATA_trozo_69E1:
	defb 010h,0b0h,019h,01ch	; 69e1

; ----------------------------------------------------------------------
; DATOS trozo_69E5: El dibujo 11, en X 6576 y linea 240
;   0x69e5..0x69e9  (4 bytes)
DATA_trozo_69E5:
	defb 00bh,0b0h,019h,01eh	; 69e5

; ----------------------------------------------------------------------
; DATOS trozo_69E9: El dibujo 12, en X 6592 y linea 216
;   0x69e9..0x69ed  (4 bytes)
DATA_trozo_69E9:
	defb 00ch,0c0h,019h,01bh	; 69e9

; ----------------------------------------------------------------------
; DATOS trozo_69ED: El dibujo 13, en X 6600 y linea 208
;   0x69ed..0x69f1  (4 bytes)
DATA_trozo_69ED:
	defb 00dh,0c8h,019h,01ah	; 69ed

; ----------------------------------------------------------------------
; DATOS trozo_69F1: El dibujo 8, en X 6608 y linea 144
;   0x69f1..0x69f5  (4 bytes)
DATA_trozo_69F1:
	defb 008h,0d0h,019h,012h	; 69f1

; ----------------------------------------------------------------------
; DATOS trozo_69F5: El dibujo 0, en X 6608 y linea 152
;   0x69f5..0x69f9  (4 bytes)
DATA_trozo_69F5:
	defb 000h,0d0h,019h,013h	; 69f5

; ----------------------------------------------------------------------
; DATOS trozo_69F9: El dibujo 1, en X 6608 y linea 176
;   0x69f9..0x69fd  (4 bytes)
DATA_trozo_69F9:
	defb 001h,0d0h,019h,016h	; 69f9

; ----------------------------------------------------------------------
; DATOS trozo_69FD: El dibujo 0, en X 6608 y linea 184
;   0x69fd..0x6a01  (4 bytes)
DATA_trozo_69FD:
	defb 000h,0d0h,019h,017h	; 69fd

; ----------------------------------------------------------------------
; DATOS trozo_6A01: El dibujo 7, en X 6568 y linea 144
;   0x6a01..0x6a05  (4 bytes)
DATA_trozo_6A01:
	defb 007h,0a8h,019h,012h	; 6a01

; ----------------------------------------------------------------------
; DATOS trozo_6A05: El dibujo 9, en X 6640 y linea 144
;   0x6a05..0x6a09  (4 bytes)
DATA_trozo_6A05:
	defb 009h,0f0h,019h,012h	; 6a05

; ----------------------------------------------------------------------
; DATOS trozo_6A09: El dibujo 16, en X 6000 y linea 240
;   0x6a09..0x6a0d  (4 bytes)
DATA_trozo_6A09:
	defb 010h,070h,017h,01eh	; 6a09

; ----------------------------------------------------------------------
; DATOS trozo_6A0D: El dibujo 15, en X 6024 y linea 232
;   0x6a0d..0x6a11  (4 bytes)
DATA_trozo_6A0D:
	defb 00fh,088h,017h,01dh	; 6a0d

; ----------------------------------------------------------------------
; DATOS trozo_6A11: El dibujo 7, en X 5840 y linea 144
;   0x6a11..0x6a15  (4 bytes)
DATA_trozo_6A11:
	defb 007h,0d0h,016h,012h	; 6a11

; ----------------------------------------------------------------------
; DATOS trozo_6A15: El dibujo 10, en X 5808 y linea 248
;   0x6a15..0x6a19  (4 bytes)
DATA_trozo_6A15:
	defb 00ah,0b0h,016h,01fh	; 6a15

; ----------------------------------------------------------------------
; DATOS trozo_6A19: El dibujo 16, en X 5808 y linea 240
;   0x6a19..0x6a1d  (4 bytes)
DATA_trozo_6A19:
	defb 010h,0b0h,016h,01eh	; 6a19

; ----------------------------------------------------------------------
; DATOS trozo_6A1D: El dibujo 19, en X 6528 y linea 232
;   0x6a1d..0x6a21  (4 bytes)
DATA_trozo_6A1D:
	defb 013h,080h,019h,01dh	; 6a1d

; ----------------------------------------------------------------------
; DATOS trozo_6A21: El dibujo 15, en X 5824 y linea 232
;   0x6a21..0x6a25  (4 bytes)
DATA_trozo_6A21:
	defb 00fh,0c0h,016h,01dh	; 6a21

; ----------------------------------------------------------------------
; DATOS trozo_6A25: El dibujo 10, en X 640 y linea 248
;   0x6a25..0x6a29  (4 bytes)
DATA_trozo_6A25:
	defb 00ah,080h,002h,01fh	; 6a25

; ----------------------------------------------------------------------
; DATOS trozo_6A29: El dibujo 11, en X 704 y linea 240, repetido
;   0x6a29..0x6a2f  (6 bytes)
DATA_trozo_6A29:
	defb 00bh,0c0h,082h,01eh,018h,001h	; 6a29

; ----------------------------------------------------------------------
; DATOS trozo_6A2F: El dibujo 5, en X 1648 y linea 144
;   0x6a2f..0x6a33  (4 bytes)
DATA_trozo_6A2F:
	defb 005h,070h,006h,012h	; 6a2f

; ----------------------------------------------------------------------
; DATOS trozo_6A33: El dibujo 1, en X 3024 y linea 144
;   0x6a33..0x6a37  (4 bytes)
DATA_trozo_6A33:
	defb 001h,0d0h,00bh,012h	; 6a33

; ----------------------------------------------------------------------
; DATOS trozo_6A37: El dibujo 24, en X 1768 y linea 280
;   0x6a37..0x6a3b  (4 bytes)
DATA_trozo_6A37:
	defb 018h,0e8h,006h,023h	; 6a37

; ----------------------------------------------------------------------
; DATOS trozo_6A3B: El dibujo 24, en X 1960 y linea 280
;   0x6a3b..0x6a3f  (4 bytes)
DATA_trozo_6A3B:
	defb 018h,0a8h,007h,023h	; 6a3b

; ----------------------------------------------------------------------
; DATOS trozo_6A3F: El dibujo 29, en X 1968 y linea 272
;   0x6a3f..0x6a43  (4 bytes)
DATA_trozo_6A3F:
	defb 01dh,0b0h,007h,022h	; 6a3f

; ----------------------------------------------------------------------
; DATOS trozo_6A43: El dibujo 27, en X 1968 y linea 248
;   0x6a43..0x6a47  (4 bytes)
DATA_trozo_6A43:
	defb 01bh,0b0h,007h,01fh	; 6a43

; ----------------------------------------------------------------------
; DATOS trozo_6A47: El dibujo 26, en X 1968 y linea 232
;   0x6a47..0x6a4b  (4 bytes)
DATA_trozo_6A47:
	defb 01ah,0b0h,007h,01dh	; 6a47

; ----------------------------------------------------------------------
; DATOS trozo_6A4B: El dibujo 24, en X 2616 y linea 280
;   0x6a4b..0x6a4f  (4 bytes)
DATA_trozo_6A4B:
	defb 018h,038h,00ah,023h	; 6a4b

; ----------------------------------------------------------------------
; DATOS trozo_6A4F: El dibujo 24, en X 2808 y linea 280
;   0x6a4f..0x6a53  (4 bytes)
DATA_trozo_6A4F:
	defb 018h,0f8h,00ah,023h	; 6a4f

; ----------------------------------------------------------------------
; DATOS trozo_6A53: El dibujo 29, en X 2816 y linea 272
;   0x6a53..0x6a57  (4 bytes)
DATA_trozo_6A53:
	defb 01dh,000h,00bh,022h	; 6a53

; ----------------------------------------------------------------------
; DATOS trozo_6A57: El dibujo 26, en X 2816 y linea 184
;   0x6a57..0x6a5b  (4 bytes)
DATA_trozo_6A57:
	defb 01ah,000h,00bh,017h	; 6a57

; ----------------------------------------------------------------------
; DATOS trozo_6A5B: El dibujo 24, en X 2968 y linea 280
;   0x6a5b..0x6a5f  (4 bytes)
DATA_trozo_6A5B:
	defb 018h,098h,00bh,023h	; 6a5b

; ----------------------------------------------------------------------
; DATOS trozo_6A5F: El dibujo 24, en X 4328 y linea 280
;   0x6a5f..0x6a63  (4 bytes)
DATA_trozo_6A5F:
	defb 018h,0e8h,010h,023h	; 6a5f

; ----------------------------------------------------------------------
; DATOS trozo_6A63: El dibujo 24, en X 4520 y linea 280
;   0x6a63..0x6a67  (4 bytes)
DATA_trozo_6A63:
	defb 018h,0a8h,011h,023h	; 6a63

; ----------------------------------------------------------------------
; DATOS trozo_6A67: El dibujo 29, en X 4528 y linea 272
;   0x6a67..0x6a6b  (4 bytes)
DATA_trozo_6A67:
	defb 01dh,0b0h,011h,022h	; 6a67

; ----------------------------------------------------------------------
; DATOS trozo_6A6B: El dibujo 27, en X 4528 y linea 248
;   0x6a6b..0x6a6f  (4 bytes)
DATA_trozo_6A6B:
	defb 01bh,0b0h,011h,01fh	; 6a6b

; ----------------------------------------------------------------------
; DATOS trozo_6A6F: El dibujo 26, en X 4528 y linea 232
;   0x6a6f..0x6a73  (4 bytes)
DATA_trozo_6A6F:
	defb 01ah,0b0h,011h,01dh	; 6a6f

; ----------------------------------------------------------------------
; DATOS trozo_6A73: El dibujo 24, en X 5000 y linea 280
;   0x6a73..0x6a77  (4 bytes)
DATA_trozo_6A73:
	defb 018h,088h,013h,023h	; 6a73

; ----------------------------------------------------------------------
; DATOS trozo_6A77: El dibujo 24, en X 5528 y linea 280
;   0x6a77..0x6a7b  (4 bytes)
DATA_trozo_6A77:
	defb 018h,098h,015h,023h	; 6a77

; ----------------------------------------------------------------------
; DATOS trozo_6A7B: El dibujo 29, en X 5536 y linea 272
;   0x6a7b..0x6a7f  (4 bytes)
DATA_trozo_6A7B:
	defb 01dh,0a0h,015h,022h	; 6a7b

; ----------------------------------------------------------------------
; DATOS trozo_6A7F: El dibujo 27, en X 5536 y linea 248
;   0x6a7f..0x6a83  (4 bytes)
DATA_trozo_6A7F:
	defb 01bh,0a0h,015h,01fh	; 6a7f

; ----------------------------------------------------------------------
; DATOS trozo_6A83: El dibujo 26, en X 5536 y linea 232
;   0x6a83..0x6a87  (4 bytes)
DATA_trozo_6A83:
	defb 01ah,0a0h,015h,01dh	; 6a83

; ----------------------------------------------------------------------
; DATOS trozo_6A87: El dibujo 62, en X 1520 y linea 264
;   0x6a87..0x6a8b  (4 bytes)
DATA_trozo_6A87:
	defb 0beh,0f0h,005h,021h	; 6a87

; ----------------------------------------------------------------------
; DATOS trozo_6A8B: El dibujo 62, en X 3056 y linea 264
;   0x6a8b..0x6a8f  (4 bytes)
DATA_trozo_6A8B:
	defb 0beh,0f0h,00bh,021h	; 6a8b

; ----------------------------------------------------------------------
; DATOS trozo_6A8F: El dibujo 62, en X 4064 y linea 264
;   0x6a8f..0x6a93  (4 bytes)
DATA_trozo_6A8F:
	defb 0beh,0e0h,00fh,021h	; 6a8f

; ----------------------------------------------------------------------
; DATOS trozo_6A93: El dibujo 62, en X 5744 y linea 264
;   0x6a93..0x6a97  (4 bytes)
DATA_trozo_6A93:
	defb 0beh,070h,016h,021h	; 6a93

; ----------------------------------------------------------------------
; DATOS trozo_6A97: El dibujo 66, en X 392 y linea 280, repetido
;   0x6a97..0x6a9d  (6 bytes)
DATA_trozo_6A97:
	defb 042h,088h,081h,023h,006h,001h	; 6a97

; ----------------------------------------------------------------------
; DATOS trozo_6A9D: El dibujo 65, en X 368 y linea 280
;   0x6a9d..0x6aa1  (4 bytes)
DATA_trozo_6A9D:
	defb 041h,070h,001h,023h	; 6a9d

; ----------------------------------------------------------------------
; DATOS trozo_6AA1: El dibujo 2, en X 216 y linea 264
;   0x6aa1..0x6aa5  (4 bytes)
DATA_trozo_6AA1:
	defb 002h,0d8h,000h,021h	; 6aa1

; ----------------------------------------------------------------------
; DATOS trozo_6AA5: El dibujo 3, en X 216 y linea 256
;   0x6aa5..0x6aa9  (4 bytes)
DATA_trozo_6AA5:
	defb 003h,0d8h,000h,020h	; 6aa5

; ----------------------------------------------------------------------
; DATOS trozo_6AA9: El dibujo 3, en X 216 y linea 144
;   0x6aa9..0x6aad  (4 bytes)
DATA_trozo_6AA9:
	defb 003h,0d8h,000h,012h	; 6aa9

; ----------------------------------------------------------------------
; DATOS trozo_6AAD: El dibujo 2, en X 216 y linea 152, repetido
;   0x6aad..0x6ab3  (6 bytes)
DATA_trozo_6AAD:
	defb 002h,0d8h,080h,013h,004h,006h	; 6aad

; ----------------------------------------------------------------------
; DATOS trozo_6AB3: El dibujo 3, en X 216 y linea 200
;   0x6ab3..0x6ab7  (4 bytes)
DATA_trozo_6AB3:
	defb 003h,0d8h,000h,019h	; 6ab3

; ----------------------------------------------------------------------
; DATOS trozo_6AB7: El dibujo 2, en X 216 y linea 208, repetido
;   0x6ab7..0x6abd  (6 bytes)
DATA_trozo_6AB7:
	defb 002h,0d8h,080h,01ah,004h,006h	; 6ab7

; ----------------------------------------------------------------------
; DATOS trozo_6ABD: El dibujo 2, en X 680 y linea 144, repetido
;   0x6abd..0x6ac3  (6 bytes)
DATA_trozo_6ABD:
	defb 002h,0a8h,082h,012h,004h,006h	; 6abd

; ----------------------------------------------------------------------
; DATOS trozo_6AC3: El dibujo 2, en X 680 y linea 200, repetido
;   0x6ac3..0x6ac9  (6 bytes)
DATA_trozo_6AC3:
	defb 002h,0a8h,082h,019h,004h,006h	; 6ac3

; ----------------------------------------------------------------------
; DATOS trozo_6AC9: El dibujo 2, en X 680 y linea 256
;   0x6ac9..0x6acd  (4 bytes)
DATA_trozo_6AC9:
	defb 002h,0a8h,002h,020h	; 6ac9

; ----------------------------------------------------------------------
; DATOS trozo_6ACD: El dibujo 3, en X 680 y linea 192
;   0x6acd..0x6ad1  (4 bytes)
DATA_trozo_6ACD:
	defb 003h,0a8h,002h,018h	; 6acd

; ----------------------------------------------------------------------
; DATOS trozo_6AD1: El dibujo 3, en X 680 y linea 248
;   0x6ad1..0x6ad5  (4 bytes)
DATA_trozo_6AD1:
	defb 003h,0a8h,002h,01fh	; 6ad1

; ----------------------------------------------------------------------
; DATOS trozo_6AD5: El dibujo 3, en X 680 y linea 280
;   0x6ad5..0x6ad9  (4 bytes)
DATA_trozo_6AD5:
	defb 003h,0a8h,002h,023h	; 6ad5

; ----------------------------------------------------------------------
; DATOS trozo_6AD9: El dibujo 66, en X 24 y linea 280
;   0x6ad9..0x6add  (4 bytes)
DATA_trozo_6AD9:
	defb 042h,018h,000h,023h	; 6ad9

; ----------------------------------------------------------------------
; DATOS trozo_6ADD: El dibujo 70, en X 48 y linea 280
;   0x6add..0x6ae1  (4 bytes)
DATA_trozo_6ADD:
	defb 046h,030h,000h,023h	; 6add

; ----------------------------------------------------------------------
; DATOS trozo_6AE1: El dibujo 65, en X 96 y linea 280
;   0x6ae1..0x6ae5  (4 bytes)
DATA_trozo_6AE1:
	defb 041h,060h,000h,023h	; 6ae1

; ----------------------------------------------------------------------
; DATOS trozo_6AE5: El dibujo 68, en X 128 y linea 280
;   0x6ae5..0x6ae9  (4 bytes)
DATA_trozo_6AE5:
	defb 044h,080h,000h,023h	; 6ae5

; ----------------------------------------------------------------------
; DATOS trozo_6AE9: El dibujo 65, en X 160 y linea 280
;   0x6ae9..0x6aed  (4 bytes)
DATA_trozo_6AE9:
	defb 041h,0a0h,000h,023h	; 6ae9

; ----------------------------------------------------------------------
; DATOS trozo_6AED: El dibujo 66, en X 192 y linea 280
;   0x6aed..0x6af1  (4 bytes)
DATA_trozo_6AED:
	defb 042h,0c0h,000h,023h	; 6aed

; ----------------------------------------------------------------------
; DATOS trozo_6AF1: El dibujo 70, en X 248 y linea 280
;   0x6af1..0x6af5  (4 bytes)
DATA_trozo_6AF1:
	defb 046h,0f8h,000h,023h	; 6af1

; ----------------------------------------------------------------------
; DATOS trozo_6AF5: El dibujo 68, en X 440 y linea 280
;   0x6af5..0x6af9  (4 bytes)
DATA_trozo_6AF5:
	defb 044h,0b8h,001h,023h	; 6af5

; ----------------------------------------------------------------------
; DATOS trozo_6AF9: El dibujo 66, en X 624 y linea 280
;   0x6af9..0x6afd  (4 bytes)
DATA_trozo_6AF9:
	defb 042h,070h,002h,023h	; 6af9

; ----------------------------------------------------------------------
; DATOS trozo_6AFD: El dibujo 68, en X 648 y linea 280
;   0x6afd..0x6b01  (4 bytes)
DATA_trozo_6AFD:
	defb 044h,088h,002h,023h	; 6afd

; ----------------------------------------------------------------------
; DATOS trozo_6B01: El dibujo 70, en X 712 y linea 280
;   0x6b01..0x6b05  (4 bytes)
DATA_trozo_6B01:
	defb 046h,0c8h,002h,023h	; 6b01

; ----------------------------------------------------------------------
; DATOS trozo_6B05: El dibujo 68, en X 760 y linea 280
;   0x6b05..0x6b09  (4 bytes)
DATA_trozo_6B05:
	defb 044h,0f8h,002h,023h	; 6b05

; ----------------------------------------------------------------------
; DATOS trozo_6B09: El dibujo 66, en X 792 y linea 280, repetido
;   0x6b09..0x6b0f  (6 bytes)
DATA_trozo_6B09:
	defb 042h,018h,083h,023h,006h,001h	; 6b09

; ----------------------------------------------------------------------
; DATOS trozo_6B0F: El dibujo 65, en X 920 y linea 280
;   0x6b0f..0x6b13  (4 bytes)
DATA_trozo_6B0F:
	defb 041h,098h,003h,023h	; 6b0f

; ----------------------------------------------------------------------
; DATOS trozo_6B13: El dibujo 65, en X 976 y linea 280
;   0x6b13..0x6b17  (4 bytes)
DATA_trozo_6B13:
	defb 041h,0d0h,003h,023h	; 6b13

; ----------------------------------------------------------------------
; DATOS trozo_6B17: El dibujo 68, en X 952 y linea 280
;   0x6b17..0x6b1b  (4 bytes)
DATA_trozo_6B17:
	defb 044h,0b8h,003h,023h	; 6b17

; ----------------------------------------------------------------------
; DATOS trozo_6B1B: El dibujo 62, en X 352 y linea 264
;   0x6b1b..0x6b1f  (4 bytes)
DATA_trozo_6B1B:
	defb 0beh,060h,001h,021h	; 6b1b

; ----------------------------------------------------------------------
; DATOS trozo_6B1F: El dibujo 69, en X 248 y linea 264
;   0x6b1f..0x6b23  (4 bytes)
DATA_trozo_6B1F:
	defb 0c5h,0f8h,000h,021h	; 6b1f

; ----------------------------------------------------------------------
; DATOS trozo_6B23: El dibujo 62, en X 288 y linea 264
;   0x6b23..0x6b27  (4 bytes)
DATA_trozo_6B23:
	defb 0beh,020h,001h,021h	; 6b23

; ----------------------------------------------------------------------
; DATOS trozo_6B27: El dibujo 62, en X 0 y linea 264
;   0x6b27..0x6b2b  (4 bytes)
DATA_trozo_6B27:
	defb 0beh,000h,000h,021h	; 6b27

; ----------------------------------------------------------------------
; DATOS trozo_6B2B: El dibujo 69, en X 48 y linea 264
;   0x6b2b..0x6b2f  (4 bytes)
DATA_trozo_6B2B:
	defb 0c5h,030h,000h,021h	; 6b2b

; ----------------------------------------------------------------------
; DATOS trozo_6B2F: El dibujo 64, en X 96 y linea 272
;   0x6b2f..0x6b33  (4 bytes)
DATA_trozo_6B2F:
	defb 0c0h,060h,000h,022h	; 6b2f

; ----------------------------------------------------------------------
; DATOS trozo_6B33: El dibujo 67, en X 128 y linea 272
;   0x6b33..0x6b37  (4 bytes)
DATA_trozo_6B33:
	defb 0c3h,080h,000h,022h	; 6b33

; ----------------------------------------------------------------------
; DATOS trozo_6B37: El dibujo 63, en X 160 y linea 272
;   0x6b37..0x6b3b  (4 bytes)
DATA_trozo_6B37:
	defb 0bfh,0a0h,000h,022h	; 6b37

; ----------------------------------------------------------------------
; DATOS trozo_6B3B: El dibujo 62, en X 376 y linea 256
;   0x6b3b..0x6b3f  (4 bytes)
DATA_trozo_6B3B:
	defb 0beh,078h,001h,020h	; 6b3b

; ----------------------------------------------------------------------
; DATOS trozo_6B3F: El dibujo 67, en X 440 y linea 272
;   0x6b3f..0x6b43  (4 bytes)
DATA_trozo_6B3F:
	defb 0c3h,0b8h,001h,022h	; 6b3f

; ----------------------------------------------------------------------
; DATOS trozo_6B43: El dibujo 62, en X 464 y linea 264
;   0x6b43..0x6b47  (4 bytes)
DATA_trozo_6B43:
	defb 0beh,0d0h,001h,021h	; 6b43

; ----------------------------------------------------------------------
; DATOS trozo_6B47: El dibujo 62, en X 600 y linea 264
;   0x6b47..0x6b4b  (4 bytes)
DATA_trozo_6B47:
	defb 0beh,058h,002h,021h	; 6b47

; ----------------------------------------------------------------------
; DATOS trozo_6B4B: El dibujo 67, en X 648 y linea 272
;   0x6b4b..0x6b4f  (4 bytes)
DATA_trozo_6B4B:
	defb 0c3h,088h,002h,022h	; 6b4b

; ----------------------------------------------------------------------
; DATOS trozo_6B4F: El dibujo 69, en X 712 y linea 264
;   0x6b4f..0x6b53  (4 bytes)
DATA_trozo_6B4F:
	defb 0c5h,0c8h,002h,021h	; 6b4f

; ----------------------------------------------------------------------
; DATOS trozo_6B53: El dibujo 67, en X 760 y linea 272
;   0x6b53..0x6b57  (4 bytes)
DATA_trozo_6B53:
	defb 0c3h,0f8h,002h,022h	; 6b53

; ----------------------------------------------------------------------
; DATOS trozo_6B57: El dibujo 62, en X 832 y linea 264
;   0x6b57..0x6b5b  (4 bytes)
DATA_trozo_6B57:
	defb 0beh,040h,003h,021h	; 6b57

; ----------------------------------------------------------------------
; DATOS trozo_6B5B: El dibujo 64, en X 920 y linea 272
;   0x6b5b..0x6b5f  (4 bytes)
DATA_trozo_6B5B:
	defb 0c0h,098h,003h,022h	; 6b5b

; ----------------------------------------------------------------------
; DATOS trozo_6B5F: El dibujo 62, en X 904 y linea 264
;   0x6b5f..0x6b63  (4 bytes)
DATA_trozo_6B5F:
	defb 0beh,088h,003h,021h	; 6b5f

; ----------------------------------------------------------------------
; DATOS trozo_6B63: El dibujo 67, en X 952 y linea 272
;   0x6b63..0x6b67  (4 bytes)
DATA_trozo_6B63:
	defb 0c3h,0b8h,003h,022h	; 6b63

; ----------------------------------------------------------------------
; DATOS trozo_6B67: El dibujo 62, en X 984 y linea 256
;   0x6b67..0x6b6b  (4 bytes)
DATA_trozo_6B67:
	defb 0beh,0d8h,003h,020h	; 6b67

; ----------------------------------------------------------------------
; DATOS trozo_6B6B: El dibujo 62, en X 1000 y linea 264
;   0x6b6b..0x6b6f  (4 bytes)
DATA_trozo_6B6B:
	defb 0beh,0e8h,003h,021h	; 6b6b

; ----------------------------------------------------------------------
; DATOS trozo_6B6F: El dibujo 2, en X 1240 y linea 264
;   0x6b6f..0x6b73  (4 bytes)
DATA_trozo_6B6F:
	defb 002h,0d8h,004h,021h	; 6b6f

; ----------------------------------------------------------------------
; DATOS trozo_6B73: El dibujo 3, en X 1240 y linea 256
;   0x6b73..0x6b77  (4 bytes)
DATA_trozo_6B73:
	defb 003h,0d8h,004h,020h	; 6b73

; ----------------------------------------------------------------------
; DATOS trozo_6B77: El dibujo 3, en X 1240 y linea 144
;   0x6b77..0x6b7b  (4 bytes)
DATA_trozo_6B77:
	defb 003h,0d8h,004h,012h	; 6b77

; ----------------------------------------------------------------------
; DATOS trozo_6B7B: El dibujo 2, en X 1240 y linea 152, repetido
;   0x6b7b..0x6b81  (6 bytes)
DATA_trozo_6B7B:
	defb 002h,0d8h,084h,013h,004h,006h	; 6b7b

; ----------------------------------------------------------------------
; DATOS trozo_6B81: El dibujo 3, en X 1240 y linea 200
;   0x6b81..0x6b85  (4 bytes)
DATA_trozo_6B81:
	defb 003h,0d8h,004h,019h	; 6b81

; ----------------------------------------------------------------------
; DATOS trozo_6B85: El dibujo 2, en X 1240 y linea 208, repetido
;   0x6b85..0x6b8b  (6 bytes)
DATA_trozo_6B85:
	defb 002h,0d8h,084h,01ah,004h,006h	; 6b85

; ----------------------------------------------------------------------
; DATOS trozo_6B8B: El dibujo 66, en X 1048 y linea 280
;   0x6b8b..0x6b8f  (4 bytes)
DATA_trozo_6B8B:
	defb 042h,018h,004h,023h	; 6b8b

; ----------------------------------------------------------------------
; DATOS trozo_6B8F: El dibujo 70, en X 1072 y linea 280
;   0x6b8f..0x6b93  (4 bytes)
DATA_trozo_6B8F:
	defb 046h,030h,004h,023h	; 6b8f

; ----------------------------------------------------------------------
; DATOS trozo_6B93: El dibujo 65, en X 1120 y linea 280
;   0x6b93..0x6b97  (4 bytes)
DATA_trozo_6B93:
	defb 041h,060h,004h,023h	; 6b93

; ----------------------------------------------------------------------
; DATOS trozo_6B97: El dibujo 68, en X 1152 y linea 280
;   0x6b97..0x6b9b  (4 bytes)
DATA_trozo_6B97:
	defb 044h,080h,004h,023h	; 6b97

; ----------------------------------------------------------------------
; DATOS trozo_6B9B: El dibujo 65, en X 1184 y linea 280
;   0x6b9b..0x6b9f  (4 bytes)
DATA_trozo_6B9B:
	defb 041h,0a0h,004h,023h	; 6b9b

; ----------------------------------------------------------------------
; DATOS trozo_6B9F: El dibujo 66, en X 1216 y linea 280
;   0x6b9f..0x6ba3  (4 bytes)
DATA_trozo_6B9F:
	defb 042h,0c0h,004h,023h	; 6b9f

; ----------------------------------------------------------------------
; DATOS trozo_6BA3: El dibujo 70, en X 1272 y linea 280
;   0x6ba3..0x6ba7  (4 bytes)
DATA_trozo_6BA3:
	defb 046h,0f8h,004h,023h	; 6ba3

; ----------------------------------------------------------------------
; DATOS trozo_6BA7: El dibujo 69, en X 1272 y linea 264
;   0x6ba7..0x6bab  (4 bytes)
DATA_trozo_6BA7:
	defb 0c5h,0f8h,004h,021h	; 6ba7

; ----------------------------------------------------------------------
; DATOS trozo_6BAB: El dibujo 62, en X 1024 y linea 264
;   0x6bab..0x6baf  (4 bytes)
DATA_trozo_6BAB:
	defb 0beh,000h,004h,021h	; 6bab

; ----------------------------------------------------------------------
; DATOS trozo_6BAF: El dibujo 69, en X 1072 y linea 264
;   0x6baf..0x6bb3  (4 bytes)
DATA_trozo_6BAF:
	defb 0c5h,030h,004h,021h	; 6baf

; ----------------------------------------------------------------------
; DATOS trozo_6BB3: El dibujo 64, en X 1120 y linea 272
;   0x6bb3..0x6bb7  (4 bytes)
DATA_trozo_6BB3:
	defb 0c0h,060h,004h,022h	; 6bb3

; ----------------------------------------------------------------------
; DATOS trozo_6BB7: El dibujo 67, en X 1152 y linea 272
;   0x6bb7..0x6bbb  (4 bytes)
DATA_trozo_6BB7:
	defb 0c3h,080h,004h,022h	; 6bb7

; ----------------------------------------------------------------------
; DATOS trozo_6BBB: El dibujo 63, en X 1184 y linea 272
;   0x6bbb..0x6bbf  (4 bytes)
DATA_trozo_6BBB:
	defb 0bfh,0a0h,004h,022h	; 6bbb

; ----------------------------------------------------------------------
; DATOS capa_3: Que lista toca en cada pantalla
;   0x6bbf..0x6c0f  (80 bytes)
DATA_capa_3:
	defb 02fh,06ch,066h,06ch,097h,06ch,0c8h,06ch,02fh,06ch,066h,06ch,097h,06ch,0c8h,06ch	; 6bbf  /lfl.l.l/lfl.l.l
	defb 02fh,06ch,066h,06ch,097h,06ch,0c8h,06ch,02fh,06ch,066h,06ch,097h,06ch,0c8h,06ch	; 6bcf  /lfl.l.l/lfl.l.l
	defb 02fh,06ch,066h,06ch,097h,06ch,0c8h,06ch,02fh,06ch,066h,06ch,097h,06ch,0c8h,06ch	; 6bdf  /lfl.l.l/lfl.l.l
	defb 02fh,06ch,066h,06ch,097h,06ch,0c8h,06ch,02fh,06ch,066h,06ch,097h,06ch,0c8h,06ch	; 6bef  /lfl.l.l/lfl.l.l
	defb 02fh,06ch,066h,06ch,097h,06ch,0c8h,06ch,02fh,06ch,066h,06ch,097h,06ch,0c8h,06ch	; 6bff  /lfl.l.l/lfl.l.l

; ----------------------------------------------------------------------
; DATOS capa_3_de_mas: Dieciseis pantallas mas, que caen fuera del nivel
;   0x6c0f..0x6c2f  (32 bytes)
DATA_capa_3_de_mas:
	defb 02fh,06ch,066h,06ch,097h,06ch,0c8h,06ch,02fh,06ch,066h,06ch,097h,06ch,0c8h,06ch	; 6c0f  /lfl.l.l/lfl.l.l
	defb 02fh,06ch,066h,06ch,097h,06ch,0c8h,06ch,02fh,06ch,066h,06ch,097h,06ch,0c8h,06ch	; 6c1f  /lfl.l.l/lfl.l.l

; ----------------------------------------------------------------------
; DATOS lista_6C2F: Lo que hay en una pantalla de la capa 3
;   0x6c2f..0x6c66  (55 bytes)
DATA_lista_6C2F:
	defb 01bh,097h,06ah,09dh,06ah,0a1h,06ah,0a5h,06ah,0a9h,06ah,0adh,06ah,0b3h,06ah,0b7h	; 6c2f  ..j.j.j.j.j.j.j.
	defb 06ah,0d9h,06ah,0ddh,06ah,0e1h,06ah,0e5h,06ah,0e9h,06ah,0edh,06ah,0f1h,06ah,0f5h	; 6c3f  j.j.j.j.j.j.j.j.
	defb 06ah,01bh,06bh,01fh,06bh,023h,06bh,027h,06bh,02bh,06bh,02fh,06bh,033h,06bh,037h	; 6c4f  j.k.k#k'k+k/k3k7
	defb 06bh,03bh,06bh,03fh,06bh,043h,06bh	; 6c5f

; ----------------------------------------------------------------------
; DATOS lista_6C66: Lo que hay en una pantalla de la capa 3
;   0x6c66..0x6c97  (49 bytes)
DATA_lista_6C66:
	defb 018h,097h,06ah,09dh,06ah,0bdh,06ah,0c3h,06ah,0c9h,06ah,0cdh,06ah,0d1h,06ah,0d5h	; 6c66  ..j.j.j.j.j.j.j.
	defb 06ah,0f1h,06ah,0f5h,06ah,0f9h,06ah,0fdh,06ah,001h,06bh,005h,06bh,01bh,06bh,01fh	; 6c76  j.j.j.j.j.k.k.k.
	defb 06bh,023h,06bh,03bh,06bh,03fh,06bh,043h,06bh,047h,06bh,04bh,06bh,04fh,06bh,053h	; 6c86  k#k;k?kCkGkKkOkS
	defb 06bh	; 6c96

; ----------------------------------------------------------------------
; DATOS lista_6C97: Lo que hay en una pantalla de la capa 3
;   0x6c97..0x6cc8  (49 bytes)
DATA_lista_6C97:
	defb 018h,0bdh,06ah,0c3h,06ah,0c9h,06ah,0cdh,06ah,0d1h,06ah,0d5h,06ah,0f9h,06ah,0fdh	; 6c97  ..j.j.j.j.j.j.j.
	defb 06ah,001h,06bh,005h,06bh,009h,06bh,00fh,06bh,013h,06bh,017h,06bh,047h,06bh,04bh	; 6ca7  j.k.k.k.k.k.kGkK
	defb 06bh,04fh,06bh,053h,06bh,057h,06bh,05bh,06bh,05fh,06bh,063h,06bh,067h,06bh,06bh	; 6cb7  kOkSkWk[k_kckgkk
	defb 06bh	; 6cc7

; ----------------------------------------------------------------------
; DATOS lista_6CC8: Lo que hay en una pantalla de la capa 3
;   0x6cc8..0x6d07  (63 bytes)
DATA_lista_6CC8:
	defb 01fh,005h,06bh,009h,06bh,00fh,06bh,013h,06bh,017h,06bh,053h,06bh,057h,06bh,05bh	; 6cc8  ..k.k.k.k.kSkWk[
	defb 06bh,05fh,06bh,063h,06bh,067h,06bh,06bh,06bh,06fh,06bh,073h,06bh,077h,06bh,07bh	; 6cd8  k_kckgkkkokskwk{
	defb 06bh,081h,06bh,085h,06bh,08bh,06bh,08fh,06bh,093h,06bh,097h,06bh,09bh,06bh,09fh	; 6ce8  k.k.k.k.k.k.k.k.
	defb 06bh,0a3h,06bh,0a7h,06bh,0abh,06bh,0afh,06bh,0b3h,06bh,0b7h,06bh,0bbh,06bh	; 6cf8  k.k.k.k.k.k.k.k

; ----------------------------------------------------------------------
; DATOS capa_4: Que lista toca en cada pantalla
;   0x6d07..0x6d3b  (52 bytes)
DATA_capa_4:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6d07  ................
	defb 0a5h,06dh,0a5h,06dh,0b6h,06dh,0b6h,06dh,000h,000h,000h,000h,000h,000h,000h,000h	; 6d17  .m.m.m.m........
	defb 000h,000h,0bbh,06dh,0bbh,06dh,0cch,06dh,0ddh,06dh,0ddh,06dh,000h,000h,000h,000h	; 6d27  ...m.m.m.m.m....
	defb 000h,000h,000h,000h	; 6d37

; ----------------------------------------------------------------------
; DATOS trozo_6D3B: El dibujo 32, en X 2368 y linea 208
;   0x6d3b..0x6d3f  (4 bytes)
DATA_trozo_6D3B:
	defb 0a0h,040h,009h,01ah	; 6d3b

; ----------------------------------------------------------------------
; DATOS trozo_6D3F: El dibujo 33, en X 2368 y linea 216
;   0x6d3f..0x6d43  (4 bytes)
DATA_trozo_6D3F:
	defb 021h,040h,009h,01bh	; 6d3f

; ----------------------------------------------------------------------
; DATOS trozo_6D43: El dibujo 39, en X 2376 y linea 216
;   0x6d43..0x6d47  (4 bytes)
DATA_trozo_6D43:
	defb 0a7h,048h,009h,01bh	; 6d43

; ----------------------------------------------------------------------
; DATOS trozo_6D47: El dibujo 40, en X 2384 y linea 224
;   0x6d47..0x6d4b  (4 bytes)
DATA_trozo_6D47:
	defb 0a8h,050h,009h,01ch	; 6d47

; ----------------------------------------------------------------------
; DATOS trozo_6D4B: El dibujo 32, en X 2536 y linea 208
;   0x6d4b..0x6d4f  (4 bytes)
DATA_trozo_6D4B:
	defb 0a0h,0e8h,009h,01ah	; 6d4b

; ----------------------------------------------------------------------
; DATOS trozo_6D4F: El dibujo 33, en X 2536 y linea 216
;   0x6d4f..0x6d53  (4 bytes)
DATA_trozo_6D4F:
	defb 021h,0e8h,009h,01bh	; 6d4f

; ----------------------------------------------------------------------
; DATOS trozo_6D53: El dibujo 50, en X 2528 y linea 216
;   0x6d53..0x6d57  (4 bytes)
DATA_trozo_6D53:
	defb 0b2h,0e0h,009h,01bh	; 6d53

; ----------------------------------------------------------------------
; DATOS trozo_6D57: El dibujo 51, en X 2512 y linea 224
;   0x6d57..0x6d5b  (4 bytes)
DATA_trozo_6D57:
	defb 0b3h,0d0h,009h,01ch	; 6d57

; ----------------------------------------------------------------------
; DATOS trozo_6D5B: El dibujo 32, en X 4736 y linea 208
;   0x6d5b..0x6d5f  (4 bytes)
DATA_trozo_6D5B:
	defb 0a0h,080h,012h,01ah	; 6d5b

; ----------------------------------------------------------------------
; DATOS trozo_6D5F: El dibujo 32, en X 4952 y linea 208
;   0x6d5f..0x6d63  (4 bytes)
DATA_trozo_6D5F:
	defb 0a0h,058h,013h,01ah	; 6d5f

; ----------------------------------------------------------------------
; DATOS trozo_6D63: El dibujo 32, en X 5416 y linea 208
;   0x6d63..0x6d67  (4 bytes)
DATA_trozo_6D63:
	defb 0a0h,028h,015h,01ah	; 6d63

; ----------------------------------------------------------------------
; DATOS trozo_6D67: El dibujo 32, en X 5152 y linea 208
;   0x6d67..0x6d6b  (4 bytes)
DATA_trozo_6D67:
	defb 0a0h,020h,014h,01ah	; 6d67

; ----------------------------------------------------------------------
; DATOS trozo_6D6B: El dibujo 33, en X 5416 y linea 216
;   0x6d6b..0x6d6f  (4 bytes)
DATA_trozo_6D6B:
	defb 021h,028h,015h,01bh	; 6d6b

; ----------------------------------------------------------------------
; DATOS trozo_6D6F: El dibujo 33, en X 5152 y linea 216
;   0x6d6f..0x6d73  (4 bytes)
DATA_trozo_6D6F:
	defb 021h,020h,014h,01bh	; 6d6f

; ----------------------------------------------------------------------
; DATOS trozo_6D73: El dibujo 33, en X 4952 y linea 216
;   0x6d73..0x6d77  (4 bytes)
DATA_trozo_6D73:
	defb 021h,058h,013h,01bh	; 6d73

; ----------------------------------------------------------------------
; DATOS trozo_6D77: El dibujo 33, en X 4736 y linea 216
;   0x6d77..0x6d7b  (4 bytes)
DATA_trozo_6D77:
	defb 021h,080h,012h,01bh	; 6d77

; ----------------------------------------------------------------------
; DATOS trozo_6D7B: El dibujo 39, en X 5160 y linea 216
;   0x6d7b..0x6d7f  (4 bytes)
DATA_trozo_6D7B:
	defb 0a7h,028h,014h,01bh	; 6d7b

; ----------------------------------------------------------------------
; DATOS trozo_6D7F: El dibujo 39, en X 4744 y linea 216
;   0x6d7f..0x6d83  (4 bytes)
DATA_trozo_6D7F:
	defb 0a7h,088h,012h,01bh	; 6d7f

; ----------------------------------------------------------------------
; DATOS trozo_6D83: El dibujo 40, en X 4752 y linea 224
;   0x6d83..0x6d87  (4 bytes)
DATA_trozo_6D83:
	defb 0a8h,090h,012h,01ch	; 6d83

; ----------------------------------------------------------------------
; DATOS trozo_6D87: El dibujo 40, en X 5168 y linea 224
;   0x6d87..0x6d8b  (4 bytes)
DATA_trozo_6D87:
	defb 0a8h,030h,014h,01ch	; 6d87

; ----------------------------------------------------------------------
; DATOS trozo_6D8B: El dibujo 50, en X 5408 y linea 216
;   0x6d8b..0x6d8f  (4 bytes)
DATA_trozo_6D8B:
	defb 0b2h,020h,015h,01bh	; 6d8b

; ----------------------------------------------------------------------
; DATOS trozo_6D8F: El dibujo 51, en X 4928 y linea 224
;   0x6d8f..0x6d93  (4 bytes)
DATA_trozo_6D8F:
	defb 0b3h,040h,013h,01ch	; 6d8f

; ----------------------------------------------------------------------
; DATOS trozo_6D93: El dibujo 51, en X 5392 y linea 224
;   0x6d93..0x6d97  (4 bytes)
DATA_trozo_6D93:
	defb 0b3h,010h,015h,01ch	; 6d93

; ----------------------------------------------------------------------
; DATOS trozo_6D97: El dibujo 50, en X 4944 y linea 216
;   0x6d97..0x6d9b  (4 bytes)
DATA_trozo_6D97:
	defb 0b2h,050h,013h,01bh	; 6d97

; ----------------------------------------------------------------------
; DATOS trozo_6D9B: El dibujo 28, en X 2816 y linea 224, repetido
;   0x6d9b..0x6da1  (6 bytes)
DATA_trozo_6D9B:
	defb 01ch,000h,08bh,01ch,004h,006h	; 6d9b

; ----------------------------------------------------------------------
; DATOS trozo_6DA1: El dibujo 27, en X 2816 y linea 200
;   0x6da1..0x6da5  (4 bytes)
DATA_trozo_6DA1:
	defb 01bh,000h,00bh,019h	; 6da1

; ----------------------------------------------------------------------
; DATOS lista_6DA5: Lo que hay en una pantalla de la capa 4
;   0x6da5..0x6db6  (17 bytes)
DATA_lista_6DA5:
	defb 008h,03bh,06dh,03fh,06dh,043h,06dh,047h,06dh,04bh,06dh,04fh,06dh,053h,06dh,057h	; 6da5  .;m?mCmGmKmOmSmW
	defb 06dh	; 6db5

; ----------------------------------------------------------------------
; DATOS lista_6DB6: Lo que hay en una pantalla de la capa 4
;   0x6db6..0x6dbb  (5 bytes)
DATA_lista_6DB6:
	defb 002h,09bh,06dh,0a1h,06dh	; 6db6

; ----------------------------------------------------------------------
; DATOS lista_6DBB: Lo que hay en una pantalla de la capa 4
;   0x6dbb..0x6dcc  (17 bytes)
DATA_lista_6DBB:
	defb 008h,05bh,06dh,05fh,06dh,073h,06dh,077h,06dh,07fh,06dh,083h,06dh,08fh,06dh,097h	; 6dbb  .[m_msmwm.m.m.m.
	defb 06dh	; 6dcb

; ----------------------------------------------------------------------
; DATOS lista_6DCC: Lo que hay en una pantalla de la capa 4
;   0x6dcc..0x6ddd  (17 bytes)
DATA_lista_6DCC:
	defb 008h,05fh,06dh,067h,06dh,06fh,06dh,073h,06dh,07bh,06dh,087h,06dh,08fh,06dh,097h	; 6dcc  ._mgmomsm{m.m.m.
	defb 06dh	; 6ddc

; ----------------------------------------------------------------------
; DATOS lista_6DDD: Lo que hay en una pantalla de la capa 4
;   0x6ddd..0x6dee  (17 bytes)
DATA_lista_6DDD:
	defb 008h,063h,06dh,067h,06dh,06bh,06dh,06fh,06dh,07bh,06dh,087h,06dh,08bh,06dh,093h	; 6ddd  .cmgmkmom{m.m.m.
	defb 06dh	; 6ded

; ======================================================================
; CODIGO 0x6dee..0x6f52  (356 bytes)
; ======================================================================


pinta_capa:		; La A del decorado, de la pantalla en que esta
	call lista_de_la_capa		;6dee   ; IX, lo que hay en esta pantalla
	ret z			;6df1   ; sale de pinta_capa si lista_de_la_capa vuelve con Z
pinta_capa_1:
	push bc			;6df2   ; guarda BC mientras llama a pinta_trozo
	push ix		;6df3   ; guarda IX mientras llama a pinta_trozo
	ld e,(ix+000h)		;6df5   ; un trozo
	ld d,(ix+001h)		;6df8   ; un trozo, byte alto
	ld iy,00000h		;6dfb
	add iy,de		;6dff   ; IY + DE
	call pinta_trozo		;6e01   ; un dibujo del decorado, solo o repetido
	pop ix		;6e04   ; IX otra vez, como en 0x6DF3
	inc ix		;6e06   ; IX al byte siguiente
	inc ix		;6e08   ; IX al byte siguiente
	pop bc			;6e0a   ; BC otra vez, como en 0x6DF2
	djnz pinta_capa_1		;6e0b   ; repite desde 0x6DF2, B vueltas: un trozo
	ret			;6e0d   ; fin de pinta_capa
pinta_trozo:		; Un dibujo del decorado, solo o repetido
	ld e,(iy+001h)		;6e0e   ; su X
	ld d,(iy+002h)		;6e11   ; su X, byte alto, y si se repite
	res 7,d		;6e14   ; quita el bit 7 de su X, byte alto, y si se repite
	ld a,(08cbbh)		;6e16   ; la pantalla donde empieza la que se repite
	add a,d			;6e19   ; la pantalla donde empieza la que se + su X, byte alto, y si se repite
	ld d,a			;6e1a   ; la pantalla donde empieza la + su X, a D
	ld (08c99h),de		;6e1b   ; guarda la X de lo que se pinta
	ld l,(iy+003h)		;6e1f   ; su linea, en caracteres
	ld h,000h		;6e22   ; H a cero, para multiplicar solo L
	add hl,hl			;6e24   ; x 8: su linea, en caracteres
	add hl,hl			;6e25   ; x 8: su linea, en caracteres
	add hl,hl			;6e26   ; x 8: su linea, en caracteres
	ld (08c9bh),hl		;6e27   ; guarda la Y de lo que se pinta
	ld l,(iy+000h)		;6e2a   ; que dibujo es
	res 7,l		;6e2d   ; quita el bit 7 de que dibujo es
	ld h,000h		;6e2f   ; H a cero, para multiplicar solo L
	add hl,hl			;6e31   ; x 2: que dibujo es
	ld de,056feh		;6e32   ; los del decorado
	add hl,de			;6e35   ; HL + los del decorado
	ld a,(hl)			;6e36   ; lee el byte que toca
	inc hl			;6e37   ; HL al byte siguiente, que es el que toca
	ld h,(hl)			;6e38   ; H, de los del decorado
	ld l,a			;6e39   ; los del decorado, a L
	xor a			;6e3a   ; A a cero, y sin acarreo
	bit 7,h		;6e3b   ; bit 7 de los del decorado?
	jr z,pinta_trozo_1		;6e3d   ; no: adelante, a 0x6E41: si va del reves
	ld a,004h		;6e3f   ; 4, para si va del reves
pinta_trozo_1:
	ld (08cb4h),a		;6e41   ; guarda si va del reves
	res 7,h		;6e44   ; quita el bit 7 de los del decorado
	call medidas_del_dibujo		;6e46   ; ancho, alto y si lleva colores
	bit 7,(iy+002h)		;6e49   ; mira el bit 7: su X, byte alto, y si se repite
	jr nz,pinta_repetido		;6e4d   ; no: hasta llenar su rectangulo
	call recorta_el_dibujo		;6e4f   ; lo que cae dentro
	ret c			;6e52   ; sale de pinta_trozo si recorta_el_dibujo vuelve con C
	push hl			;6e53   ; guarda HL, que saldra en BC
	push de			;6e54   ; guarda DE mientras llama a desde_donde_se_ve y desde_donde_el_color
	call desde_donde_se_ve		;6e55   ; HL, lo que se salta del dibujo por estar fuera
	push hl			;6e58   ; guarda HL mientras llama a desde_donde_el_color
	call desde_donde_el_color		;6e59   ; lo mismo, para los colores
	ld de,(08cb8h)		;6e5c   ; el color, o donde estan
	add hl,de			;6e60   ; HL + el color, o donde estan
	ld (08ca9h),hl		;6e61   ; guarda los colores que tocan
	pop hl			;6e64   ; HL otra vez: ancho del dibujo, en medias columnas
	pop de			;6e65   ; DE otra vez: ancho del dibujo, en medias columnas
	pop bc			;6e66   ; BC, con lo que habia en HL
	add hl,bc			;6e67   ; HL + BC
	ld a,(08cb1h)		;6e68   ; ancho del dibujo, en medias columnas
	ld c,a			;6e6b   ; ancho del dibujo, en medias columnas, a C
	ld a,(08c97h)		;6e6c   ; alto que se ve
	ld b,a			;6e6f   ; alto que se ve, a B
	ld a,(08c95h)		;6e70   ; ancho que se ve
	jp pinta_lo_recortado		;6e73   ; puntos y colores, de frente o encima
pinta_repetido:		; Hasta llenar su rectangulo
	ld (08cadh),bc		;6e76   ; guarda alto del dibujo que se repite
	ld a,b			;6e7a
	ld (08cb1h),a		;6e7b   ; guarda ancho del dibujo, en medias columnas
	ld (08ca7h),hl		;6e7e   ; guarda el dibujo que se repite
	ld l,(iy+004h)		;6e81   ; ancho del rectangulo
	ld h,000h		;6e84   ; H a cero, para multiplicar solo L
	add hl,hl			;6e86   ; x 8: ancho del rectangulo
	add hl,hl			;6e87   ; x 8: ancho del rectangulo
	add hl,hl			;6e88   ; x 8: ancho del rectangulo
	ld (08c8dh),hl		;6e89   ; guarda ancho del dibujo, en puntos
	ld l,(iy+005h)		;6e8c   ; alto del rectangulo
	ld h,000h		;6e8f   ; H a cero, para multiplicar solo L
	add hl,hl			;6e91   ; x 8: alto del rectangulo
	add hl,hl			;6e92   ; x 8: alto del rectangulo
	add hl,hl			;6e93   ; x 8: alto del rectangulo
	ld (08c8fh),hl		;6e94   ; guarda alto del dibujo
	call recorta_a_la_ventana		;6e97   ; por los cuatro lados
	ret c			;6e9a   ; sale de pinta_repetido si recorta_a_la_ventana vuelve con C
	ld de,(08c95h)		;6e9b   ; ancho que se ve
	ld hl,(040a0h)		;6e9f   ; ancho de la ventana, en puntos
	sbc hl,de		;6ea2   ; ancho de la ventana, en puntos - ancho que se ve
	jr nc,pinta_repetido_1		;6ea4   ; no: adelante, a 0x6EAA: ancho del dibujo, en puntos
	ld de,(040a0h)		;6ea6   ; ancho de la ventana, en puntos
pinta_repetido_1:
	srl d		;6eaa   ; ancho de la ventana, en puntos, byte alto: entre 2
	rr e		;6eac   ; ancho de la ventana, en puntos, byte bajo: a la derecha, con el acarreo
	srl d		;6eae   ; ancho de la ventana, en puntos, byte alto: entre 2
	rr e		;6eb0   ; ancho de la ventana, en puntos, byte bajo: a la derecha, con el acarreo
	ld (08c8dh),de		;6eb2   ; guarda ancho del dibujo, en puntos
	or a			;6eb6   ; sin acarreo
	ld hl,(08c97h)		;6eb7   ; alto que se ve
	ld (08c8fh),hl		;6eba   ; guarda alto del dibujo
	ld de,(040a2h)		;6ebd   ; alto de la ventana, en puntos
	sbc hl,de		;6ec1   ; alto que se ve - alto de la ventana, en puntos
	jr c,pinta_repetido_2		;6ec3   ; si: adelante, a 0x6EC9: puntos que se quedan fuera por la izquierda
	ld (08c8fh),de		;6ec5   ; guarda alto del dibujo
pinta_repetido_2:
	ld c,000h		;6ec9
	ld de,(08ca1h)		;6ecb   ; puntos que se quedan fuera por la izquierda
	srl d		;6ecf   ; puntos que se quedan fuera por la izquierda: entre 2
	rr e		;6ed1   ; puntos que se quedan fuera por la izquierda: a la derecha, con el acarreo
	srl d		;6ed3   ; puntos que se quedan fuera por la izquierda: entre 2
	rr e		;6ed5   ; puntos que se quedan fuera por la izquierda: a la derecha, con el acarreo
	ld a,(08caeh)		;6ed7   ; ancho del dibujo que se repite
	call resto		;6eda   ; C, el resto de dividir DE entre A
	ld b,000h		;6edd
	ld (08c89h),bc		;6edf   ; guarda columnas que se recortan del trozo
	ld a,(08caeh)		;6ee3   ; ancho del dibujo que se repite
	sub c			;6ee6   ; ancho del dibujo que se repite - C
	ld (08c95h),a		;6ee7   ; guarda ancho que se ve
	ld c,a			;6eea
	ld a,(08c8dh)		;6eeb   ; ancho del dibujo, en puntos
	sub c			;6eee   ; ancho del dibujo, en puntos - C
	jr nc,pinta_repetido_3		;6eef   ; no: adelante, a 0x6EF6: ancho del dibujo, en puntos
	add a,c			;6ef1
	ld (08c95h),a		;6ef2   ; guarda ancho que se ve
	xor a			;6ef5   ; A a cero, para ancho del dibujo, en puntos
pinta_repetido_3:
	ld (08c8dh),a		;6ef6   ; guarda ancho del dibujo, en puntos
	ld c,000h		;6ef9
	ld de,(08ca3h)		;6efb   ; lineas que se quedan fuera por arriba
	ld a,(08cadh)		;6eff   ; alto del dibujo que se repite
	call resto		;6f02   ; C, el resto de dividir DE entre A
	ld a,(08cadh)		;6f05   ; alto del dibujo que se repite
	sub c			;6f08   ; alto del dibujo que se repite - C
	ld (08c97h),a		;6f09   ; guarda alto que se ve
	ld e,a			;6f0c
	ld a,(08c8fh)		;6f0d   ; alto del dibujo
	sub e			;6f10   ; alto del dibujo - E
	jr nc,pinta_repetido_4		;6f11   ; no: adelante, a 0x6F18: alto del dibujo
	add a,e			;6f13
	ld (08c97h),a		;6f14   ; guarda alto que se ve
	xor a			;6f17   ; A a cero, para alto del dibujo
pinta_repetido_4:
	ld (08c8fh),a		;6f18   ; guarda alto del dibujo
	ld e,c			;6f1b
	ld d,000h		;6f1c
	ld (08ca3h),de		;6f1e   ; guarda lineas que se quedan fuera por arriba
	ld a,(08caeh)		;6f22   ; ancho del dibujo que se repite
	call multiplica		;6f25   ; HL = A x DE
	ld (08c8bh),hl		;6f28   ; guarda lineas que se recortan del trozo
	ld hl,(08c89h)		;6f2b   ; columnas que se recortan del trozo
	add hl,hl			;6f2e   ; x 4: columnas que se recortan del trozo
	add hl,hl			;6f2f   ; x 4: columnas que se recortan del trozo
	ld (08ca1h),hl		;6f30   ; guarda puntos que se quedan fuera por la izquierda
	ld a,(08cb6h)		;6f33   ; si es un dibujo de fondo
	and 010h		;6f36   ; si es un dibujo de fondo: solo los bits de 0x10
	jp z,llena_con_la_pila_2		;6f38   ; si: atras, a 0x49C8: lo mismo, para los colores
	ld hl,(08c89h)		;6f3b   ; columnas que se recortan del trozo
	srl h		;6f3e   ; entre 2: columnas que se recortan del trozo
	rr l		;6f40   ; columnas que se recortan del trozo, byte bajo: a la derecha, con el acarreo
	ld (08c89h),hl		;6f42   ; guarda columnas que se recortan del trozo
	ld hl,(08c8bh)		;6f45   ; lineas que se recortan del trozo
	srl h		;6f48   ; entre 2: lineas que se recortan del trozo
	rr l		;6f4a   ; lineas que se recortan del trozo, byte bajo: a la derecha, con el acarreo
	ld (08c8bh),hl		;6f4c   ; guarda lineas que se recortan del trozo
	jp llena_con_la_pila_2		;6f4f   ; atras, a 0x49C8: lo mismo, para los colores

; ----------------------------------------------------------------------
; DATOS cada_cuantas_pantallas: De cada capa, los bits de la pantalla que
;   cuentan: la primera se repite cada dos
;   0x6f52..0x6f56  (4 bytes)
DATA_cada_cuantas_pantallas:
	defb 0feh,000h,0fch,000h	; 6f52

; ======================================================================
; CODIGO 0x6f56..0x7997  (2625 bytes)
; ======================================================================


lista_de_la_capa:		; IX, lo que hay en esta pantalla; Z si nada
	ld e,a			;6f56
	ld d,000h		;6f57   ; D a cero: solo cuenta E
	ld hl,06f52h		;6f59   ; de cada capa, los bits de la pantalla que cuentan
	add hl,de			;6f5c   ; de cada capa + DE
	ld c,(hl)			;6f5d   ; C, de de cada capa, los bits de la pantalla que cuentan
	add a,a			;6f5e   ; dos bytes por capa
	ld e,a			;6f5f
	ld hl,(0408eh)		;6f60   ; las cuatro capas del decorado
	add hl,de			;6f63   ; las cuatro capas del decorado + DE
	ld a,(hl)			;6f64   ; lee las cuatro capas del decorado
	inc hl			;6f65   ; HL al byte siguiente de las cuatro capas del decorado
	ld h,(hl)			;6f66   ; H, de las cuatro capas del decorado
	ld l,a			;6f67   ; las cuatro capas del decorado, a L
	ld de,(08c86h)		;6f68   ; X de la esquina, byte alto: la pantalla
	ld a,e			;6f6c   ; X de la esquina, byte alto: la pantalla, byte bajo, a A
	sla e		;6f6d   ; x 2: X de la esquina, byte alto: la pantalla
	ld d,000h		;6f6f   ; D a cero: solo cuenta E
	add hl,de			;6f71   ; HL + DE
	and c			;6f72   ; X de la esquina, solo lo comun con de cada capa
	ld (08cbbh),a		;6f73   ; guarda la pantalla donde empieza la que se repite
	ld e,(hl)			;6f76   ; E, byte bajo de la direccion leida
	inc hl			;6f77   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;6f78   ; D, byte alto de la direccion leida
	ld a,d			;6f79   ; DE es cero?
	or e			;6f7a   ; cero si los dos bytes de DE lo son
	ret z			;6f7b   ; sale de lista_de_la_capa si es cero
	push de			;6f7c   ; DE pasa a IX
	pop ix		;6f7d   ; y ya esta en IX
	ld b,(ix+000h)		;6f7f   ; cuantos trozos
	inc ix		;6f82   ; IX al byte siguiente
	ret			;6f84   ; fin de lista_de_la_capa
mira_losetas:		; Con que ha topado, en los bits altos de +1
	xor a			;6f85   ; A a cero, para los obstaculos de esta pantalla
	bit 1,(ix+001h)		;6f86   ; no mira obstaculos?
	ret nz			;6f8a   ; si: sale de mira_losetas
	call mira_obstaculos		;6f8b   ; los obstaculos de esta pantalla
	ld a,(ix+001h)		;6f8e   ; marcas de lado
	and 00fh		;6f91   ; marcas de lado: solo los bits de 0x0F
	or c			;6f93   ; marcas de lado, junto con C
	ld (ix+001h),a		;6f94   ; guarda marcas de lado
	ret			;6f97   ; fin de mira_losetas
mira_sin_mover:		; Mira sin corregir la posicion
	ld a,001h		;6f98   ; 1, para que se busca: obstaculos o lo otro
mira_obstaculos:		; Los obstaculos de esta pantalla
	ld (08c6eh),a		;6f9a   ; guarda que se busca: obstaculos o lo otro
	call medidas_de_la_ficha		;6f9d   ; ancho y alto para chocar
	ld bc,(04092h)		;6fa0   ; los obstaculos de cada pantalla
	call lista_de_la_pantalla		;6fa4   ; la de la pantalla donde esta la ficha
	ld c,000h		;6fa7
	ret z			;6fa9   ; sale de mira_obstaculos si es cero: la de la pantalla donde esta la ficha
	jp recorre_obstaculos		;6faa   ; uno a uno
hay_algo:		; Que hay donde esta
	ld a,002h		;6fad
	call que_hay_aqui		;6faf   ; en la otra lista de rectangulos
	ld a,c			;6fb2
	or a			;6fb3   ; A es cero?
	ret z			;6fb4   ; sale de hay_algo si es cero
	ld a,(iy+009h)		;6fb5   ; lo que da
	scf			;6fb8   ; acarreo: hay_algo dice que no
	ret			;6fb9   ; sale con acarreo de hay_algo
que_hay_aqui:		; En la otra lista de rectangulos
	ld (08c6eh),a		;6fba   ; guarda que se busca: obstaculos o lo otro
	call medidas_de_la_ficha		;6fbd   ; ancho y alto para chocar
	ld hl,(04094h)		;6fc0   ; lo que no son obstaculos, de cada pantalla
	call abre_lista		;6fc3   ; IY, la lista
	ld c,000h		;6fc6
	ret z			;6fc8   ; sale de que_hay_aqui si es cero: IY, la lista
	jp recorre_obstaculos		;6fc9   ; uno a uno
lista_de_la_pantalla:		; La de la pantalla donde esta la ficha
	ld a,c			;6fcc
	or b			;6fcd
	ret z			;6fce   ; sale de lista_de_la_pantalla si es cero
	ld l,(ix+00ah)		;6fcf   ; X, byte alto
	srl l		;6fd2   ; entre 8: X, byte alto
	srl l		;6fd4   ; entre 8: X, byte alto
lista_de_la_pantalla_2:		; Lo mismo, de la pantalla que diga L
	srl l		;6fd6   ; L: entre 2
	ld h,000h		;6fd8   ; H a cero, para multiplicar solo L
	add hl,hl			;6fda   ; HL x 2, y ya esta
	add hl,bc			;6fdb   ; HL + BC
abre_lista:		; IY, la lista; B, cuantos lleva
	ld a,(hl)			;6fdc   ; lee el byte que toca
	inc hl			;6fdd   ; HL al byte siguiente, que es el que toca
	ld h,(hl)			;6fde
	ld l,a			;6fdf
	ld a,(hl)			;6fe0   ; lee el byte que toca
	ld b,a			;6fe1
	inc hl			;6fe2   ; HL al byte siguiente, para la proxima
	push hl			;6fe3   ; HL pasa a IY
	pop iy		;6fe4   ; y ya esta en IY
	or a			;6fe6   ; sin acarreo; Z si A es cero
	ret			;6fe7   ; fin de abre_lista
se_cortan:		; Acarreo si no se cortan dos tramos
	or a			;6fe8   ; sin acarreo, para restar bien
	sbc hl,de		;6fe9   ; HL - DE
	ret c			;6feb   ; sale de se_cortan si hay acarreo
	add a,e			;6fec
	ld e,a			;6fed
	jr nc,se_cortan_1		;6fee   ; no: adelante, a 0x6FF1
	inc d			;6ff0
se_cortan_1:
	ex de,hl			;6ff1   ; HL pasa a DE, y al reves
	or a			;6ff2   ; sin acarreo, para restar bien
	sbc hl,bc		;6ff3   ; HL - BC
	ret			;6ff5   ; fin de se_cortan
recorre_obstaculos:		; Uno a uno: acarreo si lo corta en X y en Y
	push iy		;6ff6   ; guarda IY mientras llama a se_cortan
	push bc			;6ff8   ; guarda BC mientras llama a se_cortan
	ld c,(iy+000h)		;6ff9   ; X de la izquierda
	ld b,(iy+001h)		;6ffc   ; X de la izquierda, byte alto
	ld iy,00000h		;6fff
	add iy,bc		;7003   ; IY + BC
	ld a,(iy+008h)		;7005   ; por que lados no estorba
	and 00ch		;7008   ; por que lados no estorba: solo los bits de 0x0C
	jr nz,obstaculo_siguiente		;700a   ; no: pasa al siguiente, o acaba si ya ha topado por los dos lados
	ld l,(iy+002h)		;700c   ; X de la derecha
	ld h,(iy+003h)		;700f   ; X de la derecha, byte alto
	ld e,(ix+009h)		;7012   ; X
	ld d,(ix+00ah)		;7015   ; X, byte alto
	ld c,(iy+000h)		;7018   ; X de la izquierda
	ld b,(iy+001h)		;701b   ; X de la izquierda, byte alto
	ld a,(08c6dh)		;701e   ; ancho del que se mira
	call se_cortan		;7021   ; acarreo si no se cortan dos tramos
	jr c,obstaculo_siguiente		;7024   ; si: pasa al siguiente, o acaba si ya ha topado por los dos lados
	ld l,(iy+006h)		;7026   ; Y de abajo
	ld h,(iy+007h)		;7029   ; Y de abajo, byte alto
	ld e,(ix+007h)		;702c   ; Y
	ld d,(ix+008h)		;702f   ; Y, byte alto
	ld c,(iy+004h)		;7032   ; Y de arriba
	ld b,(iy+005h)		;7035   ; Y de arriba, byte alto
	ld a,(08c6ch)		;7038   ; alto del que se mira
	call se_cortan		;703b   ; acarreo si no se cortan dos tramos
	jp nc,topa_con_este		;703e   ; no: lo corta
obstaculo_siguiente:		; Pasa al siguiente, o acaba si ya ha topado por los dos lados
	pop bc			;7041   ; BC otra vez, como en 0x6FF8
	pop iy		;7042   ; IY otra vez, como en 0x6FF6
	inc iy		;7044   ; IY al byte siguiente
	inc iy		;7046   ; IY al byte siguiente
	ld a,c			;7048
	and 0c0h		;7049   ; A: solo los bits de 0xC0
	jr z,obstaculo_siguiente_1		;704b   ; si: adelante, a 0x7051
	ld a,c			;704d
	and 030h		;704e   ; A: solo los bits de 0x30
	ret nz			;7050   ; sale de obstaculo_siguiente si no es cero
obstaculo_siguiente_1:
	djnz recorre_obstaculos		;7051   ; repite desde 0x6FF6, B vueltas: X de la izquierda
	ret			;7053   ; fin de obstaculo_siguiente
topa_con_este:		; Lo corta: por que lado ha entrado
	pop bc			;7054   ; saca BC, que se guardo antes de llegar aqui
	ld a,(08c6eh)		;7055   ; que se busca: obstaculos o lo otro
	bit 1,a		;7058   ; bit 1 de que se busca: obstaculos o lo otro?
	jr nz,topa_a_los_lados_2		;705a   ; si: adelante, a 0x70C3
	call topa_arriba_o_abajo		;705c   ; segun hacia donde va
	call nc,topa_a_los_lados		;705f   ; segun hacia donde va
	push bc			;7062   ; guarda BC: se saca mas adelante, en otra parte
	jp obstaculo_siguiente		;7063   ; pasa al siguiente, o acaba si ya ha topado por los dos lados
topa_arriba_o_abajo:		; Segun hacia donde va
	or a			;7066   ; sin acarreo
	bit 7,(ix+00ch)		;7067   ; mira el bit 7: velocidad en Y
	jr z,topa_arriba_o_abajo_1		;706b   ; si: adelante, a 0x7084: mira el bit 6: por que lados no estorba
	bit 7,(iy+008h)		;706d   ; mira el bit 7: por que lados no estorba
	ret nz			;7071   ; sale de topa_arriba_o_abajo si no es cero: mira el bit 7: por que lados no estorba
	bit 7,c		;7072   ; bit 7 de C?
	ret nz			;7074   ; sale de topa_arriba_o_abajo si no es cero
	ld l,(iy+006h)		;7075   ; Y de abajo
	ld h,(iy+007h)		;7078   ; Y de abajo, byte alto
	call da_con_el_techo		;707b   ; se queda debajo
	bit 7,c		;707e   ; bit 7 de C?
	scf			;7080   ; acarreo: topa_arriba_o_abajo dice que no
	ret nz			;7081   ; sale de topa_arriba_o_abajo si no es cero: se queda debajo
	or a			;7082   ; sin acarreo; Z si A es cero
	ret			;7083   ; fin de topa_arriba_o_abajo
topa_arriba_o_abajo_1:
	bit 6,(iy+008h)		;7084   ; mira el bit 6: por que lados no estorba
	ret nz			;7088   ; sale de topa_arriba_o_abajo si no es cero: mira el bit 6: por que lados no estorba
	bit 6,c		;7089   ; bit 6 de C?
	ret nz			;708b   ; sale de topa_arriba_o_abajo si no es cero
	ld l,(iy+004h)		;708c   ; Y de arriba
	ld h,(iy+005h)		;708f   ; Y de arriba, byte alto
	call pisa_el_suelo		;7092   ; se queda encima
	bit 6,c		;7095   ; bit 6 de C?
	scf			;7097   ; acarreo: topa_arriba_o_abajo dice que no
	ret nz			;7098   ; sale de topa_arriba_o_abajo si no es cero: se queda encima
	or a			;7099   ; sin acarreo; Z si A es cero
	ret			;709a   ; fin de topa_arriba_o_abajo
topa_a_los_lados:		; Segun hacia donde va
	bit 7,(ix+00bh)		;709b   ; mira el bit 7: velocidad en X
	jr nz,topa_a_los_lados_1		;709f   ; no: adelante, a 0x70B2: mira el bit 4: por que lados no estorba
	bit 5,(iy+008h)		;70a1   ; mira el bit 5: por que lados no estorba
	ret nz			;70a5   ; sale de topa_a_los_lados si no es cero: mira el bit 5: por que lados no estorba
	bit 5,c		;70a6   ; bit 5 de C?
	ret nz			;70a8   ; sale de topa_a_los_lados si no es cero
	ld l,(iy+000h)		;70a9   ; X de la izquierda
	ld h,(iy+001h)		;70ac   ; X de la izquierda, byte alto
	jp pared_a_la_derecha		;70af   ; se queda al lado
topa_a_los_lados_1:
	bit 4,(iy+008h)		;70b2   ; mira el bit 4: por que lados no estorba
	ret nz			;70b6   ; sale de topa_a_los_lados si no es cero: mira el bit 4: por que lados no estorba
	bit 4,c		;70b7   ; bit 4 de C?
	ret nz			;70b9   ; sale de topa_a_los_lados si no es cero
	ld l,(iy+002h)		;70ba   ; X de la derecha
	ld h,(iy+003h)		;70bd   ; X de la derecha, byte alto
	jp pared_a_la_izquierda		;70c0   ; se queda al lado
topa_a_los_lados_2:
	ld c,0f0h		;70c3
	pop hl			;70c5   ; saca HL, que se guardo antes de llegar aqui
	ret			;70c6   ; fin de topa_a_los_lados
pisa_el_suelo:		; Se queda encima
	push hl			;70c7   ; guarda HL: hace falta para otra cosa (alto del que se mira)
	ld a,(08c6ch)		;70c8   ; alto del que se mira
	add a,(ix+007h)		;70cb   ; Y
	ld e,a			;70ce   ; alto del que se mira, a E
	ld a,000h		;70cf
	adc a,(ix+008h)		;70d1   ; Y, byte alto
	ld d,a			;70d4
	ex de,hl			;70d5   ; HL pasa a DE: Y, byte alto
	sbc hl,de		;70d6   ; HL - DE
	ld a,h			;70d8
	or a			;70d9   ; A es cero?
	jr nz,pisa_el_suelo_1		;70da   ; no: adelante, a 0x70E4
	ld a,l			;70dc
	cp (ix+00ch)		;70dd   ; velocidad en Y
	jr z,pisa_el_suelo_2		;70e0   ; si: adelante, a 0x70E7: el suelo con que ha topado
	jr c,pisa_el_suelo_2		;70e2   ; si: adelante, a 0x70E7: el suelo con que ha topado
pisa_el_suelo_1:
	pop hl			;70e4   ; HL otra vez, como en 0x70C7
	scf			;70e5   ; acarreo: pisa_el_suelo dice que no
	ret			;70e6   ; sale con acarreo de pisa_el_suelo
pisa_el_suelo_2:
	pop hl			;70e7   ; saca HL, que se guardo antes de llegar aqui
	set 6,c		;70e8   ; pone el bit 6 de C
	ld (08c6fh),iy		;70ea   ; guarda el suelo con que ha topado
	ld a,(08c6eh)		;70ee   ; que se busca: obstaculos o lo otro
	bit 0,a		;70f1   ; bit 0 de que se busca: obstaculos o lo otro?
	ret nz			;70f3   ; sale de pisa_el_suelo si no es cero: que se busca: obstaculos o lo otro
	ld de,(08c6ch)		;70f4   ; alto del que se mira
	ld d,000h		;70f8
	or a			;70fa   ; sin acarreo, para restar bien
	sbc hl,de		;70fb   ; HL - DE
	ld (ix+007h),l		;70fd   ; guarda Y
	ld (ix+008h),h		;7100   ; guarda Y, byte alto
	ret			;7103   ; fin de pisa_el_suelo
da_con_el_techo:		; Se queda debajo
	push hl			;7104   ; guarda HL: hace falta para otra cosa (Y)
	ld e,(ix+007h)		;7105   ; Y
	ld d,(ix+008h)		;7108   ; Y, byte alto
	or a			;710b   ; sin acarreo, para restar bien
	sbc hl,de		;710c   ; HL - DE
	ld a,h			;710e
	or a			;710f   ; A es cero?
	jr nz,da_con_el_techo_1		;7110   ; no: adelante, a 0x711A
	ld a,l			;7112
	add a,(ix+00ch)		;7113   ; velocidad en Y
	jr z,da_con_el_techo_2		;7116   ; si: adelante, a 0x711D: el suelo con que ha topado
	jr nc,da_con_el_techo_2		;7118   ; no: adelante, a 0x711D: el suelo con que ha topado
da_con_el_techo_1:
	pop hl			;711a   ; HL otra vez, como en 0x7104
	scf			;711b   ; acarreo: da_con_el_techo dice que no
	ret			;711c   ; sale con acarreo de da_con_el_techo
da_con_el_techo_2:
	pop hl			;711d   ; saca HL, que se guardo antes de llegar aqui
	set 7,c		;711e   ; pone el bit 7 de C
	ld (08c6fh),iy		;7120   ; guarda el suelo con que ha topado
	ld a,(08c6eh)		;7124   ; que se busca: obstaculos o lo otro
	bit 0,a		;7127   ; bit 0 de que se busca: obstaculos o lo otro?
	ret nz			;7129   ; sale de da_con_el_techo si no es cero: que se busca: obstaculos o lo otro
	ld (ix+007h),l		;712a   ; guarda Y
	ld (ix+008h),h		;712d   ; guarda Y, byte alto
	ret			;7130   ; fin de da_con_el_techo
pared_a_la_izquierda:		; Se queda al lado
	push hl			;7131   ; guarda HL: hace falta para otra cosa (X)
	ld e,(ix+009h)		;7132   ; X
	ld d,(ix+00ah)		;7135   ; X, byte alto
	or a			;7138   ; sin acarreo, para restar bien
	sbc hl,de		;7139   ; HL - DE
	ld a,h			;713b   ; X de la derecha, byte alto, a A
	or a			;713c   ; X de la derecha, byte alto: es cero?
	jr nz,pared_a_la_izquierda_1		;713d   ; no: adelante, a 0x7147
	ld a,l			;713f   ; X de la derecha, a A
	add a,(ix+00bh)		;7140   ; velocidad en X
	jr z,pared_a_la_izquierda_2		;7143   ; si: adelante, a 0x714A: la pared con que ha topado
	jr nc,pared_a_la_izquierda_2		;7145   ; no: adelante, a 0x714A: la pared con que ha topado
pared_a_la_izquierda_1:
	pop hl			;7147   ; HL otra vez, como en 0x7131
	scf			;7148   ; acarreo: pared_a_la_izquierda dice que no
	ret			;7149   ; sale con acarreo de pared_a_la_izquierda
pared_a_la_izquierda_2:
	pop hl			;714a   ; saca HL, que se guardo antes de llegar aqui
	set 4,c		;714b   ; pone el bit 4 de C
	ld (08c71h),iy		;714d   ; guarda la pared con que ha topado
	ld a,(08c6eh)		;7151   ; que se busca: obstaculos o lo otro
	bit 0,a		;7154   ; bit 0 de que se busca: obstaculos o lo otro?
	ret nz			;7156   ; sale de pared_a_la_izquierda si no es cero: que se busca: obstaculos o lo otro
	ld (ix+009h),l		;7157   ; guarda X
	ld (ix+00ah),h		;715a   ; guarda X, byte alto
	ret			;715d   ; fin de pared_a_la_izquierda
pared_a_la_derecha:		; Se queda al lado
	push hl			;715e   ; guarda HL: hace falta para otra cosa (ancho del que se mira)
	ld a,(08c6dh)		;715f   ; ancho del que se mira
	add a,(ix+009h)		;7162   ; X
	ld e,a			;7165   ; ancho del que se mira, a E
	ld a,000h		;7166
	adc a,(ix+00ah)		;7168   ; X, byte alto
	ld d,a			;716b
	ex de,hl			;716c   ; HL pasa a DE: X, byte alto
	sbc hl,de		;716d   ; HL - DE
	ld a,h			;716f
	or a			;7170   ; A es cero?
	jr nz,pared_a_la_derecha_1		;7171   ; no: adelante, a 0x717B
	ld a,l			;7173
	cp (ix+00bh)		;7174   ; velocidad en X
	jr z,pared_a_la_derecha_2		;7177   ; si: adelante, a 0x717E: la pared con que ha topado
	jr c,pared_a_la_derecha_2		;7179   ; si: adelante, a 0x717E: la pared con que ha topado
pared_a_la_derecha_1:
	pop hl			;717b   ; HL otra vez, como en 0x715E
	scf			;717c   ; acarreo: pared_a_la_derecha dice que no
	ret			;717d   ; sale con acarreo de pared_a_la_derecha
pared_a_la_derecha_2:
	pop hl			;717e   ; saca HL, que se guardo antes de llegar aqui
	set 5,c		;717f   ; pone el bit 5 de C
	ld (08c71h),iy		;7181   ; guarda la pared con que ha topado
	ld a,(08c6eh)		;7185   ; que se busca: obstaculos o lo otro
	bit 0,a		;7188   ; bit 0 de que se busca: obstaculos o lo otro?
	ret nz			;718a   ; sale de pared_a_la_derecha si no es cero: que se busca: obstaculos o lo otro
	ld de,(08c6dh)		;718b   ; ancho del que se mira
	ld d,000h		;718f
	or a			;7191   ; sin acarreo, para restar bien
	sbc hl,de		;7192   ; HL - DE
	ld (ix+009h),l		;7194   ; guarda X
	ld (ix+00ah),h		;7197   ; guarda X, byte alto
	ret			;719a   ; fin de pared_a_la_derecha
multiplica:		; HL = A x DE
	push bc			;719b   ; guarda BC: el bucle lo gasta
	ld hl,00000h		;719c   ; 0: a lo que se suma
	ld b,008h		;719f   ; 8 vueltas
multiplica_1:
	rra			;71a1   ; A: a la derecha: el bit 0 sale al acarreo
	jr nc,multiplica_2		;71a2   ; no: adelante, a 0x71A5
	add hl,de			;71a4   ; 0: a lo que se suma + DE
multiplica_2:
	rl e		;71a5   ; E: a la izquierda, con el acarreo
	rl d		;71a7   ; D: a la izquierda, con el acarreo
	djnz multiplica_1		;71a9   ; repite desde 0x71A1, 8 vueltas
	pop bc			;71ab   ; BC otra vez, como en 0x719B
	ret			;71ac   ; fin de multiplica
resto:		; C, el resto de dividir DE entre A
	push hl			;71ad   ; guarda HL: el bucle lo gasta
divide:		; DE entre A; el resto, en C
	ld b,010h		;71ae   ; 16 vueltas
	ld c,000h		;71b0
	ld l,a			;71b2
divide_1:
	rl e		;71b3   ; E: a la izquierda, con el acarreo
	rl d		;71b5   ; D: a la izquierda, con el acarreo
	rl c		;71b7   ; C: a la izquierda, con el acarreo
	ld a,c			;71b9
	sub l			;71ba
	jr c,divide_2		;71bb   ; si: adelante, a 0x71BE
	ld c,a			;71bd
divide_2:
	djnz divide_1		;71be   ; repite desde 0x71B3, 16 vueltas
	pop hl			;71c0   ; HL otra vez, como en 0x71AD
	ret			;71c1   ; fin de divide
azar:		; Un numero al azar en A
	push hl			;71c2   ; guarda HL: hace falta para otra cosa (la semilla del azar)
	push de			;71c3   ; guarda DE: hace falta para otra cosa (la semilla del azar)
	ld de,(08c66h)		;71c4   ; la semilla del azar
	ld h,e			;71c8   ; la semilla del azar, byte bajo, a H
	ld l,0fdh		;71c9
	ld a,d			;71cb   ; la semilla del azar, byte alto, a A
	sbc hl,de		;71cc   ; HL - la semilla del azar
	sbc a,000h		;71ce   ; la semilla del azar, byte alto - 0, con el acarreo
	sbc hl,de		;71d0   ; HL - la semilla del azar
	sbc a,000h		;71d2   ; la semilla del azar, byte alto - 0, con el acarreo
	ld e,a			;71d4   ; la semilla del azar, byte alto, a E
	ld d,000h		;71d5
	sbc hl,de		;71d7   ; HL - DE
	jr nc,azar_1		;71d9   ; no: adelante, a 0x71DC: la semilla del azar
	inc hl			;71db   ; HL al byte siguiente, para la proxima
azar_1:
	ld (08c66h),hl		;71dc   ; guarda la semilla del azar
	ld a,l			;71df
	pop de			;71e0   ; DE otra vez, como en 0x71C3
	pop hl			;71e1   ; HL otra vez, como en 0x71C2
	ret			;71e2   ; fin de azar
mezcla_azar:		; La postura siguiente
	inc b			;71e3
	ld a,(ix+004h)		;71e4   ; postura
	cp c			;71e7   ; postura, contra C
	jr c,mezcla_azar_1		;71e8   ; si: adelante, a 0x71ED: postura
	cp b			;71ea   ; postura, contra B
	jr c,paso_de_animacion		;71eb   ; si: cuando toca
mezcla_azar_1:
	ld (ix+004h),c		;71ed   ; guarda postura
	xor a			;71f0   ; A a cero, para cuadros de esta postura
	ld (ix+003h),a		;71f1   ; guarda cuadros de esta postura
	scf			;71f4   ; acarreo: mezcla_azar dice que no
	ret			;71f5   ; sale con acarreo de mezcla_azar
paso_de_animacion:		; Cuando toca
	ld a,(ix+003h)		;71f6   ; cuadros de esta postura
	cp e			;71f9   ; cuadros de esta postura, contra E
	jr nc,paso_de_animacion_1		;71fa   ; no: adelante, a 0x7201: postura
	inc (ix+003h)		;71fc   ; cuadros de esta postura, uno mas
	xor a			;71ff   ; A a cero y Z
	ret			;7200   ; sale con A a cero y Z de paso_de_animacion
paso_de_animacion_1:
	ld a,(ix+004h)		;7201   ; postura
	inc a			;7204   ; postura + 1
	cp b			;7205   ; postura, contra B
	jr nc,paso_de_animacion_2		;7206   ; no: adelante, a 0x7211: postura
	ld (ix+004h),a		;7208   ; guarda postura
	xor a			;720b   ; A a cero, para cuadros de esta postura
	ld (ix+003h),a		;720c   ; guarda cuadros de esta postura
	scf			;720f   ; acarreo: paso_de_animacion dice que no
	ret			;7210   ; sale con acarreo de paso_de_animacion
paso_de_animacion_2:
	dec b			;7211
	ld a,b			;7212
	ld (ix+004h),c		;7213   ; guarda postura
	ld (ix+003h),000h		;7216   ; cuadros de esta postura, a cero
	scf			;721a   ; acarreo: paso_de_animacion dice que no
	ret			;721b   ; sale con acarreo de paso_de_animacion
resta_x:		; Lo que falta en X hasta el borde
	ld hl,(0901fh)		;721c   ; la X del heroe
cuanto_falta_en_x:		; HL, sin signo; acarreo si esta a la izquierda
	ld e,(ix+009h)		;721f   ; X
	ld d,(ix+00ah)		;7222   ; X, byte alto
	or a			;7225   ; sin acarreo, para restar bien
	sbc hl,de		;7226   ; HL - DE
	ret nc			;7228   ; sale de cuanto_falta_en_x si no hay acarreo
	ex de,hl			;7229   ; HL pasa a DE: la X del heroe
	ld hl,00000h		;722a
	or a			;722d   ; sin acarreo, para restar bien
	sbc hl,de		;722e   ; HL - DE
	ret			;7230   ; fin de cuanto_falta_en_x
cuanto_falta_en_y:		; HL, hasta el heroe; acarreo si esta por encima
	ld hl,(0901dh)		;7231   ; la Y del heroe
cuanto_falta_en_y_2:		; Hasta la Y que diga HL
	ld e,(ix+007h)		;7234   ; Y
	ld d,(ix+008h)		;7237   ; Y, byte alto
	or a			;723a   ; sin acarreo, para restar bien
	sbc hl,de		;723b   ; HL - DE
	ret nc			;723d   ; sale de cuanto_falta_en_y_2 si no hay acarreo
	ex de,hl			;723e   ; HL pasa a DE: la Y del heroe
	ld hl,00000h		;723f
	or a			;7242   ; sin acarreo, para restar bien
	sbc hl,de		;7243   ; HL - DE
	ret			;7245   ; fin de cuanto_falta_en_y_2
se_tocan_en_x:		; Acarreo si los dos anchos se cortan
	ld l,(ix+009h)		;7246   ; X
	ld h,(ix+00ah)		;7249   ; X, byte alto
	ld e,a			;724c
	ld d,000h		;724d   ; D a cero: solo cuenta E
	add hl,de			;724f   ; HL + DE
	ld e,(iy+009h)		;7250   ; X
	ld d,(iy+00ah)		;7253   ; X, byte alto
	sbc hl,de		;7256   ; HL - DE
	jr c,se_tocan_en_x_1		;7258   ; si: adelante, a 0x7266
	ld l,c			;725a
	ld h,000h		;725b
	add hl,de			;725d   ; HL + DE
	ld e,(ix+009h)		;725e   ; X
	ld d,(ix+00ah)		;7261   ; X, byte alto
	sbc hl,de		;7264   ; HL - DE
se_tocan_en_x_1:
	ccf			;7266   ; el acarreo, del reves: ahora avisa de lo contrario
	ret			;7267   ; sale con el acarreo del reves de se_tocan_en_x
se_tocan_en_y:		; Acarreo si los dos altos se cortan
	ld l,(ix+007h)		;7268   ; Y
	ld h,(ix+008h)		;726b   ; Y, byte alto
	ld e,a			;726e
	ld d,000h		;726f   ; D a cero: solo cuenta E
	add hl,de			;7271   ; HL + DE
	ld e,(iy+007h)		;7272   ; Y
	ld d,(iy+008h)		;7275   ; Y, byte alto
	sbc hl,de		;7278   ; HL - DE
	jr c,se_tocan_en_y_1		;727a   ; si: adelante, a 0x7288
	ld l,c			;727c
	ld h,000h		;727d
	add hl,de			;727f   ; HL + DE
	ld e,(ix+007h)		;7280   ; Y
	ld d,(ix+008h)		;7283   ; Y, byte alto
	sbc hl,de		;7286   ; HL - DE
se_tocan_en_y_1:
	ccf			;7288   ; el acarreo, del reves: ahora avisa de lo contrario
	ret			;7289   ; sale con el acarreo del reves de se_tocan_en_y
medidas_de_la_ficha:		; Ancho y alto para chocar
	ld l,(ix+005h)		;728a   ; tipo
medidas_de_l:		; Lo mismo, del tipo L
	ld h,000h		;728d   ; H a cero, para multiplicar solo L
	add hl,hl			;728f   ; HL x 2, y ya esta
	ld de,0537bh		;7290   ; alto y ancho de cada tipo, para los choques
	add hl,de			;7293   ; HL + alto y ancho de cada tipo
	ld a,(hl)			;7294   ; lee el byte que toca: alto del que se mira
	ld (08c6ch),a		;7295   ; guarda alto del que se mira
	inc hl			;7298   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;7299   ; lee el byte que toca: ancho del que se mira
	ld (08c6dh),a		;729a   ; guarda ancho del que se mira
	ret			;729d   ; fin de medidas_de_l
tamano_a_bc:		; Lo mismo, en BC
	push iy		;729e   ; guarda IY, que saldra en HL
	exx			;72a0   ; cambia al otro juego de registros
	pop hl			;72a1   ; HL, con lo que habia en IY
	ld (hl),000h		;72a2
	ld d,h			;72a4
	ld e,l			;72a5
	inc de			;72a6   ; DE al byte siguiente, para la proxima
	ld bc,00017h		;72a7   ; 23 bytes
	ldir		;72aa   ; copia BC bytes de HL a DE
	exx			;72ac   ; vuelve a los de antes: pone la marca: en uso
	set 7,(iy+000h)		;72ad   ; pone la marca: en uso
	ret			;72b1   ; fin de tamano_a_bc
crea_ficha:		; De los bytes de HL, al lado de IX
	call tamano_a_bc		;72b2   ; lo mismo, en BC
	ld c,(hl)			;72b5
	call extiende_c		;72b6   ; B, el signo de C
	ld e,(ix+007h)		;72b9   ; Y
	ld d,(ix+008h)		;72bc   ; Y, byte alto
	ex de,hl			;72bf   ; HL pasa a DE: Y, byte alto
	add hl,bc			;72c0   ; HL + BC
	ex de,hl			;72c1   ; HL pasa a DE, y al reves
	ld (iy+007h),e		;72c2   ; guarda Y
	ld (iy+008h),d		;72c5   ; guarda Y, byte alto
	ld e,(ix+009h)		;72c8   ; X
	ld d,(ix+00ah)		;72cb   ; X, byte alto
	inc hl			;72ce   ; HL al byte siguiente, que es el que toca
	ld c,(hl)			;72cf
	call extiende_c		;72d0   ; B, el signo de C
	ex de,hl			;72d3   ; HL pasa a DE: B, el signo de C
	add hl,bc			;72d4   ; HL + BC
	ex de,hl			;72d5   ; HL pasa a DE, y al reves
	ld (iy+009h),e		;72d6   ; guarda X
	ld (iy+00ah),d		;72d9   ; guarda X, byte alto
	inc hl			;72dc   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;72dd   ; lee el byte que toca: velocidad en Y
	ld (iy+00ch),a		;72de   ; guarda velocidad en Y
	inc hl			;72e1   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;72e2   ; lee el byte que toca: velocidad en X
	ld (iy+00bh),a		;72e3   ; guarda velocidad en X
	set 2,(iy+001h)		;72e6   ; pone la marca: mira a la izquierda
	bit 7,a		;72ea   ; bit 7 de A?
	jr nz,crea_ficha_1		;72ec   ; si: adelante, a 0x72F2: tipo
	res 2,(iy+001h)		;72ee   ; quita la marca: mira a la izquierda
crea_ficha_1:
	inc hl			;72f2   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;72f3   ; lee el byte que toca: tipo
	ld (iy+005h),a		;72f4   ; guarda tipo
	inc hl			;72f7   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;72f8   ; lee el byte que toca: postura
	ld (iy+004h),a		;72f9   ; guarda postura
	ret			;72fc   ; fin de crea_ficha
busca_hueco_2:		; Un hueco entre las ultimas fichas
	ld iy,0902eh		;72fd   ; las fichas de los demas
	ld b,00ch		;7301   ; 12 vueltas
donde_nace:		; El sitio donde sale, segun quien lo suelta
	ld de,00018h		;7303   ; 24: para sumarlo
	or a			;7306   ; sin acarreo
libre_mira:		; Mira si la ficha esta en uso
	bit 7,(iy+000h)		;7307   ; en uso?
	ret z			;730b   ; no: sale de libre_mira
	add iy,de		;730c   ; IY, 24 mas: a lo que sigue
	djnz libre_mira		;730e   ; repite desde 0x7307, 12 vueltas: en uso
	scf			;7310   ; acarreo: libre_mira dice que no
	ret			;7311   ; sale con acarreo de libre_mira
suelta_algo:		; Crea una ficha en un hueco de los que hay desde IY
	call donde_nace		;7312   ; el sitio donde sale, segun quien lo suelta
	ret c			;7315   ; sale de suelta_algo si donde_nace vuelve con C
	call crea_ficha		;7316   ; de los bytes de HL, al lado de IX
	set 2,(iy+001h)		;7319   ; pone la marca: mira a la izquierda
	call resta_x		;731d   ; lo que falta en X hasta el borde
	jr c,suelta_algo_1		;7320   ; si: adelante, a 0x7326
	res 2,(iy+001h)		;7322   ; quita la marca: mira a la izquierda
suelta_algo_1:
	or a			;7326   ; sin acarreo; Z si A es cero
	ret			;7327   ; fin de suelta_algo
suelto_busca_tipo:		; Buscaria una ficha del tipo A; nadie la llama
	ld de,00018h		;7328   ; 24: para sumarlo
suelto_busca_tipo_1:
	bit 7,(iy+000h)		;732b   ; en uso?
	jr z,suelto_busca_tipo_2		;732f   ; no: adelante, a 0x7335
	cp (iy+005h)		;7331   ; tipo
	ret z			;7334   ; sale de suelto_busca_tipo si es igual (tipo)
suelto_busca_tipo_2:
	add iy,de		;7335   ; IY, 24 mas: a lo que sigue
	djnz suelto_busca_tipo_1		;7337   ; repite desde 0x732B, B vueltas: en uso
	scf			;7339   ; acarreo: suelto_busca_tipo dice que no
	ret			;733a   ; sale con acarreo de suelto_busca_tipo
extiende_c:		; B, el signo de C
	ld b,000h		;733b
	bit 7,c		;733d   ; bit 7 de C?
	ret z			;733f   ; sale de extiende_c si es cero
	dec b			;7340
	ret			;7341   ; fin de extiende_c
pinta_los_puntos:		; Los puntos y el record
	push iy		;7342   ; guarda IY mientras llama a a_cinco_cifras
	ld hl,(091f3h)		;7344   ; los puntos
	ld iy,08602h		;7347   ; las cifras de los puntos
	call a_cinco_cifras		;734b   ; en la cadena IY
	ld hl,(091f5h)		;734e   ; el record
	ld iy,0860ch		;7351   ; las cifras del record
	call a_cinco_cifras		;7355   ; en la cadena IY
	pop iy		;7358   ; IY otra vez, como en 0x7342
	ret			;735a   ; fin de pinta_los_puntos
a_cinco_cifras:		; En la cadena IY
	xor a			;735b   ; A a cero, y sin acarreo
	dec a			;735c
	ld bc,02710h		;735d   ; 10000: para restarlo
a_cinco_cifras_1:
	inc a			;7360
	sbc hl,bc		;7361   ; HL - 10000: para restarlo
	jr nc,a_cinco_cifras_1		;7363   ; no: atras, a 0x7360: decenas de mil
	add a,030h		;7365   ; A + 0x30
	ld (iy+000h),a		;7367   ; guarda decenas de mil
	add hl,bc			;736a   ; HL + 10000: para restarlo
	xor a			;736b   ; A a cero, y sin acarreo
	ld bc,003e8h		;736c   ; 1000: para restarlo
	dec a			;736f
a_cinco_cifras_2:
	inc a			;7370
	sbc hl,bc		;7371   ; 10000: para restarlo - 1000: para restarlo
	jr nc,a_cinco_cifras_2		;7373   ; no: atras, a 0x7370
	add hl,bc			;7375   ; 10000: para restarlo + 1000: para restarlo
	add a,030h		;7376   ; A + 0x30
	ld (iy+001h),a		;7378   ; guarda millares
	xor a			;737b   ; A a cero, y sin acarreo
	ld de,00064h		;737c   ; 100: para restarlo
	dec a			;737f
a_cinco_cifras_3:
	inc a			;7380
	sbc hl,de		;7381   ; 10000: para restarlo - 100: para restarlo
	jr nc,a_cinco_cifras_3		;7383   ; no: atras, a 0x7380
	add hl,de			;7385   ; 10000: para restarlo + 100: para restarlo
	add a,030h		;7386   ; A + 0x30
	ld (iy+002h),a		;7388   ; guarda centenas
	xor a			;738b   ; A a cero, y sin acarreo
	ld de,0000ah		;738c   ; 10: para restarlo
	dec a			;738f
a_cinco_cifras_4:
	inc a			;7390
	sbc hl,de		;7391   ; 10000: para restarlo - 10: para restarlo
	jr nc,a_cinco_cifras_4		;7393   ; no: atras, a 0x7390
	add hl,de			;7395   ; 10000: para restarlo + 10: para restarlo
	add a,030h		;7396   ; A + 0x30
	ld (iy+003h),a		;7398   ; guarda decenas
	ld a,l			;739b   ; 10000: para restarlo, byte bajo, a A
	add a,030h		;739c   ; 10000: para restarlo, byte bajo + 0x30
	ld (iy+004h),a		;739e   ; guarda unidades
	ret			;73a1   ; fin de a_cinco_cifras
la_pocion_del_final:		; Suelta gotas; con seis objetos, se deja coger
	ld a,(091f2h)		;73a2   ; los objetos cogidos
	cp 006h		;73a5   ; los objetos cogidos: 6?
	jr z,coge_la_pocion		;73a7   ; si: con los seis objetos
	ld bc,000e0h		;73a9   ; a cuanto: 0x00E0
	call heroe_a_menos_de		;73ac   ; acarreo si esta a menos de BC
	ret nc			;73af   ; sale de la_pocion_del_final si heroe_a_menos_de vuelve con NC
	ld hl,0565bh		;73b0   ; lo que suelta
	call suelta_esto		;73b3   ; suelta lo que diga HL, en un hueco de los normales
	ret c			;73b6   ; sale de la_pocion_del_final si suelta_esto vuelve con C
	set 1,(iy+000h)		;73b7   ; pone la marca: no se guarda al salir
	push iy		;73bb   ; IY pasa a IX
	pop ix		;73bd   ; y ya esta en IX
velocidad_de_salida:		; Al azar, hacia arriba
	call azar		;73bf   ; un numero al azar en A
	and 01fh		;73c2   ; numero al azar: solo los bits de 0x1F
	or 00fh		;73c4   ; numero al azar, con los bits de 0x0F puestos
	neg		;73c6   ; numero al azar, con el signo cambiado
	ld (ix+00ch),a		;73c8   ; guarda velocidad en Y
	ret			;73cb   ; fin de velocidad_de_salida
coge_la_pocion:		; Con los seis objetos: fase acabada
	call toca_al_heroe		;73cc   ; acarreo si la ficha IX lo toca
	ret nc			;73cf   ; sale de coge_la_pocion si toca_al_heroe vuelve con NC
	bit 6,(iy+001h)		;73d0   ; pisa suelo?
	ret z			;73d4   ; no: sale de coge_la_pocion
	ld (iy+002h),0ffh		;73d5   ; estado: 0xFF
	ld (ix+005h),01eh		;73d9   ; tipo: 0x1E
	ld d,000h		;73dd   ; D a cero: solo cuenta E
	ld hl,(04078h)		;73df   ; X de la ventana
	ld e,058h		;73e2
	add hl,de			;73e4   ; X de la ventana + DE
	ld (ix+009h),l		;73e5   ; guarda X
	ld (ix+00ah),h		;73e8   ; guarda X, byte alto
	ld hl,(0407ah)		;73eb   ; Y de la ventana
	ld e,020h		;73ee
	add hl,de			;73f0   ; Y de la ventana + DE
	ld (ix+007h),l		;73f1   ; guarda Y
	ld (ix+008h),h		;73f4   ; guarda Y, byte alto
	ld (ix+010h),020h		;73f7   ; su segunda cuenta: 0x20
	ret			;73fb   ; fin de coge_la_pocion
espera_y_acaba:		; El letrero de LEVEL OVER
	dec (ix+010h)		;73fc   ; su segunda cuenta, uno menos
	ret nz			;73ff   ; sale de espera_y_acaba si no es cero: su segunda cuenta, uno menos
	jp acaba_el_programa		;7400   ; pasa a la portada, o al reves
la_gota:		; Cae y quema
	call hiere_ocho		;7403   ; Y se deshace
	ld iy,05534h		;7406   ; cuanto dura cada postura, y de cual a cual, mirando a cada lado
	call anima_marcha_atras		;740a   ; A, la postura siguiente, negada
	call suma_velocidad		;740d   ; la velocidad, a la posicion
	ld a,(ix+00ch)		;7410   ; velocidad en Y
	add a,004h		;7413   ; velocidad en Y + 4
	ld (ix+00ch),a		;7415   ; guarda velocidad en Y
	bit 7,a		;7418   ; bit 7 de velocidad en Y?
	ret nz			;741a   ; sale de la_gota si no es cero: velocidad en Y
	cp 010h		;741b   ; velocidad en Y: 0x10?
	jr nc,velocidad_de_salida		;741d   ; no: al azar, hacia arriba
	ret			;741f   ; fin de la_gota
el_final_del_heroe:		; Se tumba, y a la portada
	ld a,(ix+010h)		;7420   ; su segunda cuenta
	or a			;7423   ; su segunda cuenta: es cero?
	jr nz,cuenta_y_a_la_portada		;7424   ; no: unas imagenes
	ld iy,0552fh		;7426   ; cuanto dura cada postura, y de cual a cual, mirando a cada lado
	call anima_marcha_atras		;742a   ; A, la postura siguiente, negada
	jr nc,todo_parado		;742d   ; no: los demas, quietos
	ld (ix+010h),020h		;742f   ; su segunda cuenta: 0x20
	ld (ix+004h),005h		;7433   ; postura: 5
cuenta_y_a_la_portada:		; Unas imagenes
	dec (ix+010h)		;7437   ; su segunda cuenta, uno menos
	jp z,acaba_el_programa		;743a   ; si: pasa a la portada, o al reves
todo_parado:		; Los demas, quietos
	ld a,0ffh		;743d   ; 0xFF, para se deja a medias la vuelta por las fichas
	ld (08c65h),a		;743f   ; guarda se deja a medias la vuelta por las fichas
	ret			;7442   ; fin de todo_parado
letrero_press_fire:		; Baja hasta su sitio
	bit 3,(ix+001h)		;7443   ; ya ha empezado?
	ret nz			;7447   ; si: sale de letrero_press_fire
	ld iy,05661h		;7448   ; tramos
	call mueve_por_tramos		;744c   ; una lista de tramos
	ret nc			;744f   ; sale de letrero_press_fire si mueve_por_tramos vuelve con NC
	set 3,(ix+001h)		;7450   ; pone la marca: ya ha empezado
	ret			;7454   ; fin de letrero_press_fire
dragon_de_la_portada:		; El que se mueve solo; con el disparo, a jugar
	ld a,(08c63h)		;7455   ; las teclas de ahora
	bit 4,a		;7458   ; disparo?
	jp nz,cambia_de_modo		;745a   ; si: de la portada al juego, y al reves
	ret			;745d   ; fin de dragon_de_la_portada
dragon_entra:		; Primer recorrido
	bit 7,(ix+011h)		;745e   ; mira el bit 7: lo que suelta y cuantos quedan
	jr nz,dragon_entra_1		;7462   ; no: adelante, a 0x7478: tramos
	set 1,(ix+001h)		;7464   ; pone la marca: no mira obstaculos
	ld hl,056c0h		;7468   ; de que cuelga
	ld de,0fe80h		;746b   ; cuanto se aparta en X: 0xFE80
	ld bc,0fea0h		;746e   ; cuanto se aparta en Y: 0xFEA0
	call cuelga_de		;7471   ; guarda de donde cuelga, y se aparta DE y BC
	set 7,(ix+011h)		;7474   ; pone el bit 7: lo que suelta y cuantos quedan
dragon_entra_1:
	ld iy,05665h		;7478   ; tramos
	call mueve_por_tramos		;747c   ; una lista de tramos
	ret nc			;747f   ; sale de dragon_entra si mueve_por_tramos vuelve con NC
	inc (ix+002h)		;7480   ; estado, uno mas
dragon_su_curva:		; Los tramos que siguen
	ld hl,056cfh		;7483   ; tramos
	ld (ix+016h),l		;7486   ; guarda la cadena de la que cuelga
	ld (ix+017h),h		;7489   ; guarda la cadena, byte alto
dragon_baila:		; Segundo recorrido
	ld iy,0566fh		;748c   ; tramos
	call mueve_por_tramos		;7490   ; una lista de tramos
	jr nc,dragon_baila_1		;7493   ; no: adelante, a 0x749D: su segunda cuenta
	inc (ix+002h)		;7495   ; estado, uno mas
	ld (ix+006h),002h		;7498   ; los golpes que aguanta, o cuantos tiene fuera: 2
	ret			;749c   ; fin de dragon_baila
dragon_baila_1:
	ld a,(ix+010h)		;749d   ; su segunda cuenta
	cp 001h		;74a0   ; su segunda cuenta: 1?
	jr z,dragon_arrastra		;74a2   ; si: mueve tambien de donde cuelga
	cp 006h		;74a4   ; su segunda cuenta: 6?
	ret nz			;74a6   ; sale de dragon_baila si no es igual
dragon_arrastra:		; Mueve tambien de donde cuelga
	ld c,(ix+00bh)		;74a7   ; velocidad en X
	call extiende_c		;74aa   ; B, el signo de C
	call mueve_el_ancla_en_x		;74ad   ; BC mas
	ld c,(ix+00ch)		;74b0   ; velocidad en Y
	call extiende_c		;74b3   ; B, el signo de C
	jp mueve_el_ancla_en_y		;74b6   ; BC mas
dragon_espera:		; Unas cuantas veces
	ld a,(ix+006h)		;74b9   ; los golpes que aguanta, o cuantos tiene fuera
	or a			;74bc   ; los golpes que aguanta, o cuantos tiene fuera: es cero?
	jr z,dragon_espera_1		;74bd   ; si: adelante, a 0x74CB: tramos
	ld iy,05688h		;74bf   ; tramos
	call mueve_por_tramos		;74c3   ; una lista de tramos
	ret nc			;74c6   ; sale de dragon_espera si mueve_por_tramos vuelve con NC
	dec (ix+006h)		;74c7   ; los golpes que aguanta, o cuantos tiene fuera, uno menos
	ret			;74ca   ; fin de dragon_espera
dragon_espera_1:
	ld iy,056b9h		;74cb   ; tramos
	call mueve_por_tramos		;74cf   ; una lista de tramos
	jr c,dragon_espera_2		;74d2   ; si: adelante, a 0x74DC: de que cuelga
	ld a,(ix+010h)		;74d4   ; su segunda cuenta
	cp 002h		;74d7   ; su segunda cuenta: 2?
	jr z,dragon_arrastra		;74d9   ; si: mueve tambien de donde cuelga
	ret			;74db   ; fin de dragon_espera
dragon_espera_2:
	ld hl,056c0h		;74dc   ; de que cuelga
	ld (ix+016h),l		;74df   ; guarda la cadena de la que cuelga
	ld (ix+017h),h		;74e2   ; guarda la cadena, byte alto
	ld (ix+006h),002h		;74e5   ; los golpes que aguanta, o cuantos tiene fuera: 2
	inc (ix+002h)		;74e9   ; estado, uno mas
dragon_otra_vez:		; Vuelve a empezar
	ld iy,05688h		;74ec   ; tramos
	call mueve_por_tramos		;74f0   ; una lista de tramos
	ret nc			;74f3   ; sale de dragon_otra_vez si mueve_por_tramos vuelve con NC
	dec (ix+006h)		;74f4   ; los golpes que aguanta, o cuantos tiene fuera, uno menos
	ret nz			;74f7   ; sale de dragon_otra_vez si no es cero: una lista de tramos
	ld (ix+002h),001h		;74f8   ; estado: 1
	jr dragon_su_curva		;74fc   ; los tramos que siguen
arma_en_el_suelo:		; Al cogerla, cambia la del heroe
	call cae_al_suelo		;74fe   ; ocho puntos por imagen
	ld a,(ix+000h)		;7501   ; marcas de la ficha
	xor 020h		;7504   ; marcas de la ficha, con los bits de 0x20 del reves
	ld (ix+000h),a		;7506   ; guarda marcas de la ficha
	call toca_al_heroe		;7509   ; acarreo si la ficha IX lo toca
	ret nc			;750c   ; sale de arma_en_el_suelo si toca_al_heroe vuelve con NC
	set 2,(ix+000h)		;750d   ; pone la marca: hay que quitarla
	ld a,(ix+004h)		;7511   ; postura
	inc a			;7514   ; postura + 1
	ld (091eeh),a		;7515   ; guarda el arma del heroe
	ret			;7518   ; fin de arma_en_el_suelo
arma_recta:		; Sale a media altura
	ld iy,0551bh		;7519   ; cuanto dura cada postura, y de cual a cual, mirando a cada lado
	call vuela_recto		;751d   ; hasta que topa con algo
	jp c,chispa		;7520   ; si: deja de ser lo que era
	bit 7,(ix+016h)		;7523   ; mira el bit 7: la cadena de la que cuelga
	ret nz			;7527   ; sale de arma_recta si no es cero: hasta que topa con algo
	ld c,002h		;7528
	bit 7,(ix+00ch)		;752a   ; mira el bit 7: velocidad en Y
	jr nz,arma_recta_1		;752e   ; no: adelante, a 0x7532: velocidad en Y
	ld c,004h		;7530
arma_recta_1:
	ld a,(ix+00ch)		;7532   ; velocidad en Y
	add a,c			;7535   ; velocidad en Y + C
	ld (ix+00ch),a		;7536   ; guarda velocidad en Y
	ret			;7539   ; fin de arma_recta
arma_por_arriba:		; Mas rapida
	ld iy,05520h		;753a   ; cuanto dura cada postura, y de cual a cual, mirando a cada lado
	jr lanza_el_arma		;753e   ; hacia donde mira el heroe
arma_por_abajo:		; Mas rapida
	ld iy,05525h		;7540   ; cuanto dura cada postura, y de cual a cual, mirando a cada lado
lanza_el_arma:		; Hacia donde mira el heroe
	ld c,010h		;7544   ; 0x10, para velocidad en X
	bit 2,(ix+001h)		;7546   ; mira a la izquierda?
	jr z,lanza_el_arma_1		;754a   ; no: adelante, a 0x754E: velocidad en X
	ld c,0f0h		;754c   ; 0xF0, para velocidad en X
lanza_el_arma_1:
	ld (ix+00bh),c		;754e   ; guarda velocidad en X
	ld c,000h		;7551   ; 0, para velocidad en Y
	bit 7,(ix+016h)		;7553   ; mira el bit 7: la cadena de la que cuelga
	jr nz,lanza_el_arma_2		;7557   ; no: adelante, a 0x755B: velocidad en Y
	ld c,0fah		;7559   ; 0xFA, para velocidad en Y
lanza_el_arma_2:
	ld (ix+00ch),c		;755b   ; guarda velocidad en Y
	call vuela_recto		;755e   ; hasta que topa con algo
	jp c,chispa		;7561   ; si: deja de ser lo que era
	ret			;7564   ; fin de lanza_el_arma
no_hace_nada:		; Un RET
	ret			;7565   ; nada que hacer
suelta_un_tucan:		; Dos: uno y su huevo
	ld hl,05620h		;7566   ; lo que suelta
	call suelta_si_toca		;7569   ; suelta lo que diga HL
	ret c			;756c   ; sale de suelta_un_tucan si suelta_si_toca vuelve con C
	ld (iy+006h),003h		;756d   ; los golpes que aguanta, o cuantos tiene fuera: 3
	push iy		;7571   ; guarda IY, que saldra en HL
	call resta_x		;7573   ; lo que falta en X hasta el borde
	jr nc,suelta_un_tucan_1		;7576   ; no: adelante, a 0x7594: pone la marca: hay que quitarla
	ld hl,05626h		;7578   ; lo que suelta
	call suelta_esto		;757b   ; suelta lo que diga HL, en un hueco de los normales
	jr c,suelta_un_tucan_1		;757e   ; si: adelante, a 0x7594: pone la marca: hay que quitarla
	pop hl			;7580   ; HL, con lo que habia en IY
	ld (iy+00dh),l		;7581   ; guarda quien lo solto, o su sitio en la lista
	ld (iy+00eh),h		;7584   ; guarda quien lo solto, byte alto
	push iy		;7587   ; guarda IY, que saldra en HL
	push hl			;7589   ; HL pasa a IY
	pop iy		;758a   ; y ya esta en IY
	pop hl			;758c   ; HL, con lo que habia en IY
	ld (iy+00dh),l		;758d   ; guarda quien lo solto, o su sitio en la lista
	ld (iy+00eh),h		;7590   ; guarda quien lo solto, byte alto
	ret			;7593   ; fin de suelta_un_tucan
suelta_un_tucan_1:
	pop iy		;7594   ; saca IY, que se guardo antes de llegar aqui
	set 2,(iy+000h)		;7596   ; pone la marca: hay que quitarla
	ret			;759a   ; fin de suelta_un_tucan
tucan_vuela:		; Y suelta algo de vez en cuando
	call resta_x		;759b   ; lo que falta en X hasta el borde
	jr nc,tucan_vuela_1		;759e   ; no: adelante, a 0x75B8: cuanto dura cada postura
	ld de,00080h		;75a0   ; 128: para restarlo
	sbc hl,de		;75a3   ; lo lejos que esta el heroe - 128: para restarlo
	jr c,tucan_vuela_1		;75a5   ; si: adelante, a 0x75B8: cuanto dura cada postura
	call segun_la_zona		;75a7   ; tira los dados
	jr c,tucan_vuela_1		;75aa   ; si: adelante, a 0x75B8: cuanto dura cada postura
	ld hl,05647h		;75ac   ; lo que suelta
	call suelta_esto		;75af   ; suelta lo que diga HL, en un hueco de los normales
	jr c,tucan_vuela_1		;75b2   ; si: adelante, a 0x75B8: cuanto dura cada postura
	set 1,(iy+000h)		;75b4   ; pone la marca: no se guarda al salir
tucan_vuela_1:
	ld iy,0562ch		;75b8   ; cuanto dura cada postura, y de cual a cual, mirando a cada lado
	call mueve_por_tramos_animado		;75bc   ; lo mismo, cambiando de postura
	ret nc			;75bf   ; sale de tucan_vuela si mueve_por_tramos_animado vuelve con NC
	ld (ix+004h),000h		;75c0   ; postura, a cero
	jp mueve_por_tramos_animado		;75c4   ; lo mismo, cambiando de postura
huevo_colgado:		; Se queda debajo del tucan
	ld hl,0563ah		;75c7   ; de que cuelga
	ld de,0ffd8h		;75ca   ; cuanto se aparta en X: 0xFFD8
	ld bc,00008h		;75cd   ; cuanto se aparta en Y: 8
	call cuelga_de		;75d0   ; guarda de donde cuelga, y se aparta DE y BC
	inc (ix+002h)		;75d3   ; estado, uno mas
huevo_en_el_pico:		; Va con el
	ld e,(ix+00dh)		;75d6   ; quien lo solto, o su sitio en la lista
	ld d,(ix+00eh)		;75d9   ; quien lo solto, byte alto
	push de			;75dc   ; DE pasa a IY
	pop iy		;75dd   ; y ya esta en IY
	ld l,(iy+009h)		;75df   ; X
	ld h,(iy+00ah)		;75e2   ; X, byte alto
	ld de,00040h		;75e5   ; 64: para sumarlo
	add hl,de			;75e8   ; HL + 64: para sumarlo
	ld (ix+014h),l		;75e9   ; guarda X de donde cuelga
	ld (ix+015h),h		;75ec   ; guarda X de donde cuelga, byte alto
	ld l,(iy+007h)		;75ef   ; Y
	ld h,(iy+008h)		;75f2   ; Y, byte alto
	ld de,00008h		;75f5   ; 8: para sumarlo
	add hl,de			;75f8   ; HL + 8: para sumarlo
	ld (ix+012h),l		;75f9   ; guarda Y de donde cuelga
	ld (ix+013h),h		;75fc   ; guarda Y de donde cuelga, byte alto
	ld a,(ix+00ch)		;75ff   ; velocidad en Y
	neg		;7602   ; velocidad en Y, con el signo cambiado
	ld (ix+00ch),a		;7604   ; guarda velocidad en Y
	ld a,(iy+00bh)		;7607   ; velocidad en X
	ld (ix+00bh),a		;760a   ; guarda velocidad en X
	call suma_velocidad		;760d   ; la velocidad, a la posicion
	call se_quita_si_se_va		;7610   ; fuera de la ventana
	bit 2,(ix+000h)		;7613   ; hay que quitarla?
	ret z			;7617   ; no: sale de huevo_en_el_pico
	push iy		;7618   ; IY pasa a IX
	pop ix		;761a   ; y ya esta en IX
	jp uno_menos_del_pozo		;761c   ; descuenta en quien lo solto
huevo_cae:		; Hasta el suelo
	call suma_velocidad		;761f   ; la velocidad, a la posicion
	call mira_losetas		;7622   ; con que ha topado, en los bits altos de +1
	bit 6,(ix+001h)		;7625   ; pisa suelo?
	ret z			;7629   ; no: sale de huevo_cae
	set 7,(ix+006h)		;762a   ; pone el bit 7: los golpes que aguanta, o cuantos tiene fuera
	inc (ix+002h)		;762e   ; estado, uno mas
huevo_rebota:		; Y se rompe
	bit 7,(ix+006h)		;7631   ; mira el bit 7: los golpes que aguanta, o cuantos tiene fuera
	jr z,huevo_rebota_1		;7635   ; si: adelante, a 0x7643: cuanto dura cada postura
	ld iy,05658h		;7637   ; cuanto dura cada postura, y de cual a cual, mirando a cada lado
	call anima_marcha_atras		;763b   ; A, la postura siguiente, negada
	ret nc			;763e   ; sale de huevo_rebota si anima_marcha_atras vuelve con NC
	res 7,(ix+006h)		;763f   ; quita el bit 7: los golpes que aguanta, o cuantos tiene fuera
huevo_rebota_1:
	ld c,007h		;7643   ; lo que dura la subida: 7
	ld iy,0564dh		;7645   ; cuanto dura cada postura, y de cual a cual, mirando a cada lado
	call salta_con_curva		;7649   ; sube por su curva y cae al suelo
	ret nc			;764c   ; sale de huevo_rebota si salta_con_curva vuelve con NC
	set 7,(ix+006h)		;764d   ; pone el bit 7: los golpes que aguanta, o cuantos tiene fuera
	ret			;7651   ; fin de huevo_rebota
suelta_un_orangutan:		; Si la ventana esta cerca
	ld bc,00200h		;7652
	ld hl,05560h		;7655   ; lo que suelta
	jr suelta_si_toca_1		;7658   ; adelante, a 0x765D: pone la marca: sin pintar
suelta_si_toca:		; Suelta lo que diga HL; cada cuanto, segun la zona
	ld bc,00180h		;765a
suelta_si_toca_1:
	set 5,(ix+000h)		;765d   ; pone la marca: sin pintar
	bit 6,(ix+000h)		;7661   ; no se ve en la ventana?
	scf			;7665   ; acarreo: suelta_si_toca dice que no
	ret z			;7666   ; sale de suelta_si_toca si es cero: no se ve en la ventana
	ld e,000h		;7667
	call le_toca_salir_a_uno		;7669   ; suelta uno y pone musica
	ret c			;766c   ; sale de suelta_si_toca si le_toca_salir_a_uno vuelve con C
	ld (iy+00fh),004h		;766d   ; su primera cuenta: 4
	ld (iy+011h),a		;7671   ; guarda lo que suelta y cuantos quedan
	ld (iy+006h),004h		;7674   ; los golpes que aguanta, o cuantos tiene fuera: 4
	ret			;7678   ; fin de suelta_si_toca
orangutan_anda:		; De un lado a otro, y se vuelve en el borde
	ld a,(ix+010h)		;7679   ; su segunda cuenta
	or a			;767c   ; su segunda cuenta: es cero?
	call z,mira_al_heroe		;767d   ; hacia donde este
	ld iy,05566h		;7680   ; cuanto dura cada postura, y de cual a cual, mirando a cada lado
	call anda_hasta_el_borde		;7684   ; Y cae si se acaba el suelo
	jp c,da_la_vuelta		;7687   ; si: mira hacia el otro lado
	bit 6,(ix+001h)		;768a   ; pisa suelo?
	ret z			;768e   ; no: sale de orangutan_anda
	ld bc,00020h		;768f
	call cerca_del_borde		;7692   ; acarreo si se le acaba el suelo
	jp c,da_la_vuelta		;7695   ; si: mira hacia el otro lado
	call cuanto_falta_en_y		;7698   ; HL, hasta el heroe
	ld de,00030h		;769b   ; 48: para restarlo
	sbc hl,de		;769e   ; lo lejos que esta a lo alto - 48: para restarlo
	ret nc			;76a0   ; sale de orangutan_anda si no hay acarreo: HL, hasta el heroe
	call le_da_la_espalda		;76a1   ; Z si no mira al heroe
	ret z			;76a4   ; sale de orangutan_anda si le_da_la_espalda vuelve con Z
	dec (ix+00fh)		;76a5   ; su primera cuenta, uno menos
	ret nz			;76a8   ; sale de orangutan_anda si no es cero: Z si no mira al heroe
	inc (ix+002h)		;76a9   ; estado, uno mas
	ret			;76ac   ; fin de orangutan_anda
orangutan_tira:		; Su pesa
	ld iy,05571h		;76ad   ; cuanto dura cada postura, y de cual a cual, mirando a cada lado
	call anima_quieto		;76b1   ; solo la postura
	ret nc			;76b4   ; sale de orangutan_tira si anima_quieto vuelve con NC
	or a			;76b5   ; A es cero?
	ret z			;76b6   ; sale de orangutan_tira si es cero
	inc a			;76b7
	ld (ix+004h),a		;76b8   ; guarda postura
	ld hl,0557ch		;76bb   ; lo que suelta
	bit 2,(ix+001h)		;76be   ; mira a la izquierda?
	jr z,orangutan_tira_1		;76c2   ; no: adelante, a 0x76C7: tira lo que diga HL
	ld hl,05582h		;76c4   ; lo que suelta
orangutan_tira_1:
	call tira_esto		;76c7   ; tira lo que diga HL
	call azar		;76ca   ; un numero al azar en A
	and 007h		;76cd   ; numero al azar: solo los bits de 7
	or 002h		;76cf   ; numero al azar, con los bits de 2 puestos
	ld (ix+00fh),a		;76d1   ; guarda su primera cuenta
	dec (ix+002h)		;76d4   ; estado, uno menos
	ret			;76d7   ; fin de orangutan_tira
suelta_un_lobo:		; Del pozo
	ld hl,0553bh		;76d8   ; lo que suelta
	ld e,004h		;76db
	ld bc,00100h		;76dd
	call le_toca_salir_a_uno		;76e0   ; suelta uno y pone musica
	ret c			;76e3   ; sale de suelta_un_lobo si le_toca_salir_a_uno vuelve con C
	set 5,(iy+000h)		;76e4   ; pone la marca: sin pintar
	ld (iy+011h),a		;76e8   ; guarda lo que suelta y cuantos quedan
	ld (iy+006h),004h		;76eb   ; los golpes que aguanta, o cuantos tiene fuera: 4
	ret			;76ef   ; fin de suelta_un_lobo
le_toca_salir_a_uno:		; Suelta uno y pone musica; acarreo si no toca
	ld a,(ix+011h)		;76f0   ; lo que suelta y cuantos quedan
	or a			;76f3   ; lo que suelta y cuantos quedan: es cero?
	jr z,le_toca_salir_a_uno_1		;76f4   ; si: adelante, a 0x7720
	push hl			;76f6   ; guarda HL mientras llama a heroe_mas_alla_de
	push de			;76f7   ; guarda DE mientras llama a heroe_mas_alla_de
	call heroe_mas_alla_de		;76f8   ; acarreo si el heroe esta a menos de BC, a cualquier lado
	pop de			;76fb   ; DE otra vez: los golpes que aguanta
	pop hl			;76fc   ; HL otra vez: los golpes que aguanta
	jr nc,le_toca_salir_a_uno_1		;76fd   ; no: adelante, a 0x7720
	ld a,(ix+006h)		;76ff   ; los golpes que aguanta, o cuantos tiene fuera
	or a			;7702   ; los golpes que aguanta, o cuantos tiene fuera: es cero?
	jr nz,le_toca_salir_a_uno_1		;7703   ; no: adelante, a 0x7720
	call cada_tantas		;7705   ; cada E imagenes
	jr nz,le_toca_salir_a_uno_1		;7708   ; no: adelante, a 0x7720
	call suelta_esto		;770a   ; suelta lo que diga HL, en un hueco de los normales
	ret c			;770d   ; sale de le_toca_salir_a_uno si suelta_esto vuelve con C
	inc (ix+006h)		;770e   ; los golpes que aguanta, o cuantos tiene fuera, uno mas
	push ix		;7711   ; IX pasa a HL
	pop hl			;7713   ; y ya esta en HL
	ld (iy+00dh),l		;7714   ; guarda quien lo solto, o su sitio en la lista
	ld (iy+00eh),h		;7717   ; guarda quien lo solto, byte alto
	call musica_de_peligro		;771a   ; suenan las tres voces
	jp uno_menos_de_la_tanda		;771d   ; descuenta uno de los que salen seguidos
le_toca_salir_a_uno_1:
	scf			;7720   ; acarreo: le_toca_salir_a_uno dice que no
	ret			;7721   ; sale con acarreo de le_toca_salir_a_uno
musica_de_peligro:		; Suenan las tres voces
	ld hl,0881fh		;7722   ; cuando sale alguien, canal A
	ld de,0882fh		;7725   ; cuando sale alguien, canal B
	ld bc,0883fh		;7728
	jp pon_musica		;772b   ; HL, DE y BC, las tres partituras
lobo_sale:		; Asoma del pozo
	res 5,(ix+000h)		;772e   ; quita la marca: sin pintar
	ld (ix+00ch),0f8h		;7732   ; velocidad en Y: 0xF8
	ld iy,05541h		;7736   ; cuanto dura cada postura, y de cual a cual, mirando a cada lado
	call anima_quieto		;773a   ; solo la postura
	ret nc			;773d   ; sale de lobo_sale si anima_quieto vuelve con NC
	or a			;773e   ; A es cero?
	jp z,suma_velocidad		;773f   ; si: la velocidad, a la posicion
	ld (ix+004h),a		;7742   ; guarda postura
	call segun_la_zona		;7745   ; tira los dados
	jr nc,lobo_sale_1		;7748   ; no: adelante, a 0x774F: hacia donde mira
	ld (ix+002h),003h		;774a   ; estado: 3
	ret			;774e   ; fin de lobo_sale
lobo_sale_1:
	call tira_una_piedra		;774f   ; hacia donde mira
	jr c,lobo_sale_2		;7752   ; si: adelante, a 0x775A: estado: 1
	ld (ix+002h),002h		;7754   ; estado: 2
	jr lobo_mira		;7758   ; Y tira una piedra
lobo_sale_2:
	ld (ix+002h),001h		;775a   ; estado: 1
	ret			;775e   ; fin de lobo_sale
lobo_se_mete:		; Vuelve al pozo
	ld (ix+00ch),008h		;775f   ; velocidad en Y: 8
	ld iy,05546h		;7763   ; cuanto dura cada postura, y de cual a cual, mirando a cada lado
	call anima_quieto		;7767   ; solo la postura
	ret nc			;776a   ; sale de lobo_se_mete si anima_quieto vuelve con NC
	or a			;776b   ; A es cero?
	jp z,suma_velocidad		;776c   ; si: la velocidad, a la posicion
	set 5,(ix+000h)		;776f   ; pone la marca: sin pintar
	ld (ix+002h),000h		;7773   ; estado, a cero
	jp suma_velocidad		;7777   ; la velocidad, a la posicion
lobo_mira:		; Y tira una piedra
	ld iy,0554bh		;777a   ; cuanto dura cada postura, y de cual a cual, mirando a cada lado
	call anima_quieto		;777e   ; solo la postura
	ret nc			;7781   ; sale de lobo_mira si anima_quieto vuelve con NC
	or a			;7782   ; A es cero?
	ret z			;7783   ; sale de lobo_mira si es cero
	ld (ix+004h),a		;7784   ; guarda postura
	ld (ix+002h),001h		;7787   ; estado: 1
	ret			;778b   ; fin de lobo_mira
lobo_salta:		; Fuera del pozo
	ld c,006h		;778c   ; lo que dura la subida: 6
	ld iy,05550h		;778e   ; cuanto dura cada postura, y de cual a cual, mirando a cada lado
	call salta_con_curva		;7792   ; sube por su curva y cae al suelo
	jr nc,lobo_salta_1		;7795   ; no: adelante, a 0x779C: un numero al azar en A
	ld (ix+002h),004h		;7797   ; estado: 4
	ret			;779b   ; fin de lobo_salta
lobo_salta_1:
	call azar		;779c   ; un numero al azar en A
	cp 028h		;779f   ; numero al azar: 0x28?
	ret nc			;77a1   ; sale de lobo_salta si es mayor o igual (un numero al azar en A)
	call tira_una_piedra		;77a2   ; hacia donde mira
	ret c			;77a5   ; sale de lobo_salta si tira_una_piedra vuelve con C
	inc (ix+004h)		;77a6   ; postura, uno mas
	ret			;77a9   ; fin de lobo_salta
lobo_en_el_suelo:		; Anda y tira
	ld iy,0555bh		;77aa   ; cuanto dura cada postura, y de cual a cual, mirando a cada lado
	bit 3,(ix+001h)		;77ae   ; ya ha empezado?
	jr nz,lobo_en_el_suelo_1		;77b2   ; si: adelante, a 0x77CC: solo la postura
	call azar		;77b4   ; un numero al azar en A
	cp 078h		;77b7   ; numero al azar: 0x78?
	jr c,lobo_en_el_suelo_2		;77b9   ; si: adelante, a 0x77DD: estado: 3
	set 3,(ix+001h)		;77bb   ; pone la marca: ya ha empezado
	res 2,(ix+001h)		;77bf   ; quita la marca: mira a la izquierda
	call resta_x		;77c3   ; lo que falta en X hasta el borde
	jr nc,lobo_en_el_suelo_1		;77c6   ; no: adelante, a 0x77CC: solo la postura
	set 2,(ix+001h)		;77c8   ; pone la marca: mira a la izquierda
lobo_en_el_suelo_1:
	call anima_quieto		;77cc   ; solo la postura
	ret nc			;77cf   ; sale de lobo_en_el_suelo si anima_quieto vuelve con NC
	or a			;77d0   ; A es cero?
	ret z			;77d1   ; sale de lobo_en_el_suelo si es cero
	ld (ix+004h),a		;77d2   ; guarda postura
	call tira_una_piedra		;77d5   ; hacia donde mira
	res 3,(ix+001h)		;77d8   ; quita la marca: ya ha empezado
	ret			;77dc   ; fin de lobo_en_el_suelo
lobo_en_el_suelo_2:
	ld (ix+002h),003h		;77dd   ; estado: 3
	jp anima_quieto		;77e1   ; solo la postura
uno_menos_del_pozo:		; Descuenta en quien lo solto
	ld l,(ix+00dh)		;77e4   ; quien lo solto, o su sitio en la lista
	ld h,(ix+00eh)		;77e7   ; quien lo solto, byte alto
	push hl			;77ea   ; HL pasa a IY
	pop iy		;77eb   ; y ya esta en IY
	ld a,(iy+006h)		;77ed   ; los golpes que aguanta, o cuantos tiene fuera
	or a			;77f0   ; los golpes que aguanta, o cuantos tiene fuera: es cero?
	ret z			;77f1   ; sale de uno_menos_del_pozo si es cero: los golpes que aguanta, o cuantos tiene fuera
	dec (iy+006h)		;77f2   ; los golpes que aguanta, o cuantos tiene fuera, uno menos
	ret			;77f5   ; fin de uno_menos_del_pozo
tira_una_piedra:		; Hacia donde mira
	ld hl,05576h		;77f6   ; lo que suelta
tira_esto:		; Tira lo que diga HL
	call suelta_esto		;77f9   ; suelta lo que diga HL, en un hueco de los normales
	ret c			;77fc   ; sale de tira_esto si suelta_esto vuelve con C
	ld a,(ix+001h)		;77fd   ; marcas de lado
	ld (iy+001h),a		;7800   ; guarda marcas de lado
	set 1,(iy+000h)		;7803   ; pone la marca: no se guarda al salir
	ret			;7807   ; fin de tira_esto
piedra_o_pesa:		; Vuela recta
	ld iy,05588h		;7808   ; cuanto dura cada postura, y de cual a cual, mirando a cada lado
	call vuela_recto		;780c   ; hasta que topa con algo
	ret nc			;780f   ; sale de piedra_o_pesa si vuela_recto vuelve con NC
	set 2,(ix+000h)		;7810   ; pone la marca: hay que quitarla
	ret			;7814   ; fin de piedra_o_pesa
volador_aparece:		; Con su cola
	call ya_no_sale_mas		;7815   ; acarreo si la zona es posterior
	ret c			;7818   ; sale de volador_aparece si ya_no_sale_mas vuelve con C
	set 3,(ix+000h)		;7819   ; pone la marca: se queda donde estaba
	ld hl,05590h		;781d   ; de que cuelga
	ld de,0ffe8h		;7820   ; cuanto se aparta en X: 0xFFE8
	ld bc,0ffa0h		;7823   ; cuanto se aparta en Y: 0xFFA0
	call cuelga_de		;7826   ; guarda de donde cuelga, y se aparta DE y BC
	inc (ix+002h)		;7829   ; estado, uno mas
	jp tope_del_jefe		;782c   ; ya no se puede volver atras
volador_persigue:		; Se acerca al heroe a tirones
	ld a,(ix+010h)		;782f   ; su segunda cuenta
	or a			;7832   ; su segunda cuenta: es cero?
	jr nz,volador_persigue_2		;7833   ; no: adelante, a 0x7857: X de donde cuelga
	set 2,(ix+001h)		;7835   ; pone la marca: mira a la izquierda
	ld (ix+00bh),0f8h		;7839   ; velocidad en X: 0xF8
	call azar		;783d   ; un numero al azar en A
	ld c,008h		;7840   ; 8, para velocidad en Y
	bit 7,a		;7842   ; bit 7 de numero al azar?
	jr z,volador_persigue_1		;7844   ; no: adelante, a 0x7848: velocidad en Y
	ld c,0f8h		;7846   ; 0xF8, para velocidad en Y
volador_persigue_1:
	ld (ix+00ch),c		;7848   ; guarda velocidad en Y
	and 007h		;784b   ; numero al azar: solo los bits de 7
	or 001h		;784d   ; numero al azar, con los bits de 1 puestos
	ld (ix+010h),a		;784f   ; guarda su segunda cuenta
	and 004h		;7852   ; numero al azar: solo los bits de 4
	call nz,tira_una_piedra		;7854   ; hacia donde mira
volador_persigue_2:
	ld l,(ix+014h)		;7857   ; X de donde cuelga
	ld h,(ix+015h)		;785a   ; X de donde cuelga, byte alto
	call cuanto_falta_en_x		;785d   ; HL, sin signo
	ld d,020h		;7860
	ld e,010h		;7862
	ld a,(ix+00bh)		;7864   ; velocidad en X
	call frena_o_acelera		;7867   ; hacia un lado, con su tope
	ld (ix+00bh),a		;786a   ; guarda velocidad en X
	ld l,(ix+012h)		;786d   ; Y de donde cuelga
	ld h,(ix+013h)		;7870   ; Y de donde cuelga, byte alto
	call cuanto_falta_en_y_2		;7873   ; hasta la Y que diga HL
	ld d,068h		;7876
	ld e,048h		;7878
	ld a,(ix+00ch)		;787a   ; velocidad en Y
	call frena_o_acelera		;787d   ; hacia un lado, con su tope
	ld (ix+00ch),a		;7880   ; guarda velocidad en Y
	ld iy,0558dh		;7883   ; cuanto dura cada postura, y de cual a cual, mirando a cada lado
	call anima_marcha_atras		;7887   ; A, la postura siguiente, negada
	call suma_velocidad		;788a   ; la velocidad, a la posicion
	dec (ix+010h)		;788d   ; su segunda cuenta, uno menos
	ret			;7890   ; fin de volador_persigue
frena_o_acelera:		; Hacia un lado, con su tope
	bit 7,a		;7891   ; bit 7 de A?
	jr z,frena_o_acelera_1		;7893   ; no: adelante, a 0x789F
	ld e,d			;7895
	ld d,000h		;7896
	or a			;7898   ; sin acarreo, para restar bien
	sbc hl,de		;7899   ; HL - DE
	ret c			;789b   ; sale de frena_o_acelera si hay acarreo
	neg		;789c   ; A, con el signo cambiado
	ret			;789e   ; fin de frena_o_acelera
frena_o_acelera_1:
	ld d,000h		;789f
	or a			;78a1   ; sin acarreo, para restar bien
	sbc hl,de		;78a2   ; HL - DE
	ret nc			;78a4   ; sale de frena_o_acelera si no hay acarreo
	neg		;78a5   ; A, con el signo cambiado
	ret			;78a7   ; fin de frena_o_acelera
rama_que_tira:		; Suelta frutos cada tanto
	set 5,(ix+000h)		;78a8   ; pone la marca: sin pintar
	bit 6,(ix+000h)		;78ac   ; no se ve en la ventana?
	ret z			;78b0   ; no: sale de rama_que_tira
	ld e,01eh		;78b1   ; cada cuantas imagenes: 0x1E
	call cada_tantas		;78b3   ; cada E imagenes
	ret nz			;78b6   ; sale de rama_que_tira si cada_tantas vuelve con NZ
	call resta_x		;78b7   ; lo que falta en X hasta el borde
	ret nc			;78ba   ; sale de rama_que_tira si resta_x vuelve con NC
	ld hl,055adh		;78bb   ; lo que suelta
	call suelta_esto		;78be   ; suelta lo que diga HL, en un hueco de los normales
	ret c			;78c1   ; sale de rama_que_tira si suelta_esto vuelve con C
	dec (ix+011h)		;78c2   ; lo que suelta y cuantos quedan, uno menos
	ret nz			;78c5   ; sale de rama_que_tira si no es cero: suelta lo que diga HL
	set 2,(ix+000h)		;78c6   ; pone la marca: hay que quitarla
	ret			;78ca   ; fin de rama_que_tira
planta_sale:		; Con su tallo
	ld hl,055b3h		;78cb   ; de que cuelga
	ld de,0ffb8h		;78ce   ; cuanto se aparta en X: 0xFFB8
	ld bc,00000h		;78d1   ; cuanto se aparta en Y: 0
	call cuelga_de		;78d4   ; guarda de donde cuelga, y se aparta DE y BC
	inc (ix+002h)		;78d7   ; estado, uno mas
	ld (ix+010h),004h		;78da   ; su segunda cuenta: 4
	ret			;78de   ; fin de planta_sale
planta_sube:		; Unas imagenes
	ld (ix+00ch),0fah		;78df   ; velocidad en Y: 0xFA
	ld (ix+00bh),000h		;78e3   ; velocidad en X, a cero
	ld (ix+004h),000h		;78e7   ; postura, a cero
	call suma_velocidad		;78eb   ; la velocidad, a la posicion
	ld bc,0fff8h		;78ee   ; cuanto: 0xFFF8
	call mueve_el_ancla_en_x		;78f1   ; BC mas
	dec (ix+010h)		;78f4   ; su segunda cuenta, uno menos
	jp nz,se_quita_si_se_va		;78f7   ; no: fuera de la ventana
	ld (ix+010h),004h		;78fa   ; su segunda cuenta: 4
	inc (ix+002h)		;78fe   ; estado, uno mas
planta_baja:		; Hasta topar
	ld (ix+00ch),006h		;7901   ; velocidad en Y: 6
	ld (ix+00bh),0f8h		;7905   ; velocidad en X: 0xF8
	ld (ix+004h),001h		;7909   ; postura: 1
	call suma_velocidad		;790d   ; la velocidad, a la posicion
	call mira_losetas		;7910   ; con que ha topado, en los bits altos de +1
	bit 4,(ix+001h)		;7913   ; pared a la izquierda?
	jp nz,revienta_la_planta		;7917   ; si: humo
	dec (ix+010h)		;791a   ; su segunda cuenta, uno menos
	jp nz,se_quita_si_se_va		;791d   ; no: fuera de la ventana
	ld (ix+010h),004h		;7920   ; su segunda cuenta: 4
	dec (ix+002h)		;7924   ; estado, uno menos
	jp se_quita_si_se_va		;7927   ; fuera de la ventana
jefe_dormido:		; Hasta que llega el heroe
	call ya_no_sale_mas		;792a   ; acarreo si la zona es posterior
	ret c			;792d   ; sale de jefe_dormido si ya_no_sale_mas vuelve con C
	set 5,(ix+000h)		;792e   ; pone la marca: sin pintar
	ld bc,00090h		;7932   ; a cuanto: 0x0090
	call heroe_a_menos_de		;7935   ; acarreo si esta a menos de BC
	ret nc			;7938   ; sale de jefe_dormido si heroe_a_menos_de vuelve con NC
	ld (ix+005h),008h		;7939   ; tipo: 8
	jp tope_del_jefe		;793d   ; ya no se puede volver atras
jefe_despierta:		; Con su cuerpo de piezas
	res 5,(ix+000h)		;7940   ; quita la marca: sin pintar
	ld hl,055e3h		;7944   ; de que cuelga
	ld de,0fd58h		;7947   ; cuanto se aparta en X: 0xFD58
	ld bc,0fd30h		;794a   ; cuanto se aparta en Y: 0xFD30
	call cuelga_de		;794d   ; guarda de donde cuelga, y se aparta DE y BC
	ld (ix+00ch),050h		;7950   ; velocidad en Y: 0x50
	ld (ix+00bh),050h		;7954   ; velocidad en X: 0x50
	ld (ix+010h),008h		;7958   ; su segunda cuenta: 8
	inc (ix+002h)		;795c   ; estado, uno mas
jefe_entra:		; Unas imagenes
	call suma_velocidad		;795f   ; la velocidad, a la posicion
	dec (ix+010h)		;7962   ; su segunda cuenta, uno menos
	ret nz			;7965   ; sale de jefe_entra si no es cero: la velocidad, a la posicion
	inc (ix+002h)		;7966   ; estado, uno mas
jefe_tira:		; Fuego, cada tanto
	ld iy,055cch		;7969   ; cuanto dura cada postura, y de cual a cual, mirando a cada lado
	call mueve_por_tramos_animado		;796d   ; lo mismo, cambiando de postura
	ld a,(ix+010h)		;7970   ; su segunda cuenta
	cp 002h		;7973   ; su segunda cuenta: 2?
	ret nz			;7975   ; sale de jefe_tira si no es igual (su segunda cuenta)
	ld hl,055c6h		;7976   ; lo que suelta
	jp suelta_esto		;7979   ; suelta lo que diga HL, en un hueco de los normales
bola_de_fuego:		; Rebota en el suelo
	call hiere_ocho		;797c   ; Y se deshace
	ld iy,055cch		;797f   ; cuanto dura cada postura, y de cual a cual, mirando a cada lado
	call vuela_recto		;7983   ; hasta que topa con algo
	jp nc,se_quita_si_se_va		;7986   ; no: fuera de la ventana
	bit 6,(ix+001h)		;7989   ; pisa suelo?
	ret z			;798d   ; no: sale de bola_de_fuego
	ld a,(ix+00ch)		;798e   ; velocidad en Y
	neg		;7991   ; velocidad en Y, con el signo cambiado
	ld (ix+00ch),a		;7993   ; guarda velocidad en Y
	ret			;7996   ; fin de bola_de_fuego

; ----------------------------------------------------------------------
; DATOS cosas: Tipo y postura de lo que se suelta: objeto, frascos, armas y
;   reloj
;   0x7997..0x79a7  (16 bytes)
DATA_cosas:
	defb 000h,000h,011h,000h,013h,000h,012h,000h,002h,000h,002h,001h,002h,002h,019h,000h	; 7997  ................

; ======================================================================
; CODIGO 0x79a7..0x7bff  (600 bytes)
; ======================================================================


nube_de_humo:		; Al acabar, deja o no una cosa
	ld iy,0552fh		;79a7   ; cuanto dura cada postura, y de cual a cual, mirando a cada lado
	call anima_marcha_atras		;79ab   ; A, la postura siguiente, negada
	ret nc			;79ae   ; sale de nube_de_humo si anima_marcha_atras vuelve con NC
	ld a,(ix+011h)		;79af   ; lo que suelta y cuantos quedan
	or a			;79b2   ; lo que suelta y cuantos quedan: es cero?
	call z,que_cosa_deja		;79b3   ; al azar
	or a			;79b6   ; A es cero?
	jr nz,deja_una_cosa		;79b7   ; no: escudo, frasco o reloj
	set 2,(ix+000h)		;79b9   ; pone la marca: hay que quitarla
	ret			;79bd   ; fin de nube_de_humo
deja_una_cosa:		; Escudo, frasco o reloj
	add a,a			;79be   ; dos bytes por cosa
	ld e,a			;79bf
	ld d,000h		;79c0   ; D a cero: solo cuenta E
	ld hl,07997h		;79c2   ; tipo y postura de lo que se suelta
	add hl,de			;79c5   ; tipo y postura de lo que se suelta + DE
	ld c,(ix+009h)		;79c6   ; X
	ld b,(ix+00ah)		;79c9   ; X, byte alto
	ld e,(ix+007h)		;79cc   ; Y
	ld d,(ix+008h)		;79cf   ; Y, byte alto
	push ix		;79d2   ; IX pasa a IY
	pop iy		;79d4   ; y ya esta en IY
	call tamano_a_bc		;79d6   ; lo mismo, en BC
	ld a,(hl)			;79d9   ; lee el byte que toca: tipo
	ld (ix+005h),a		;79da   ; guarda tipo
	inc hl			;79dd   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;79de   ; lee el byte que toca: postura
	ld (ix+004h),a		;79df   ; guarda postura
	ld (ix+009h),c		;79e2   ; guarda X
	ld (ix+00ah),b		;79e5   ; guarda X, byte alto
	ld hl,0ffe0h		;79e8   ; 0xFFE0: a lo que se suma
	add hl,de			;79eb   ; 0xFFE0: a lo que se suma + DE
	ld (ix+007h),l		;79ec   ; guarda Y
	ld (ix+008h),h		;79ef   ; guarda Y, byte alto
	ret			;79f2   ; fin de deja_una_cosa
que_cosa_deja:		; Al azar
	call azar		;79f3   ; un numero al azar en A
	cp 0dch		;79f6   ; numero al azar: 0xDC?
	jr c,que_cosa_deja_1		;79f8   ; si: adelante, a 0x79FD
	ld a,002h		;79fa
	ret			;79fc   ; fin de que_cosa_deja
que_cosa_deja_1:
	cp 06eh		;79fd   ; numero al azar: 0x6E?
	jr c,que_cosa_deja_2		;79ff   ; si: adelante, a 0x7A04
	ld a,001h		;7a01
	ret			;7a03   ; fin de que_cosa_deja
que_cosa_deja_2:
	ld a,000h		;7a04
	ret			;7a06   ; fin de que_cosa_deja
nube_sin_nada:		; Solo el humo
	ld iy,05534h		;7a07   ; cuanto dura cada postura, y de cual a cual, mirando a cada lado
	call anima_marcha_atras		;7a0b   ; A, la postura siguiente, negada
	ret nc			;7a0e   ; sale de nube_sin_nada si anima_marcha_atras vuelve con NC
	set 2,(ix+000h)		;7a0f   ; pone la marca: hay que quitarla
	ret			;7a13   ; fin de nube_sin_nada
nube_que_sube:		; Se va para arriba
	ld iy,0552fh		;7a14   ; cuanto dura cada postura, y de cual a cual, mirando a cada lado
	call anima_quieto		;7a18   ; solo la postura
	ld iy,05537h		;7a1b   ; tramos
	call mueve_por_tramos		;7a1f   ; una lista de tramos
	jr c,nube_que_sube_1		;7a22   ; si: adelante, a 0x7A30: pone la marca: hay que quitarla
	ld bc,00010h		;7a24   ; cuanto: 0x0010
	call mueve_el_ancla_en_y		;7a27   ; BC mas
	ld bc,00010h		;7a2a   ; cuanto: 0x0010
	jp mueve_el_ancla_en_x		;7a2d   ; BC mas
nube_que_sube_1:
	set 2,(ix+000h)		;7a30   ; pone la marca: hay que quitarla
	ret			;7a34   ; fin de nube_que_sube
objeto_quieto:		; Quieto en el suelo
	bit 6,(ix+001h)		;7a35   ; pisa suelo?
	ret nz			;7a39   ; si: sale de objeto_quieto
	jp cae_al_suelo		;7a3a   ; ocho puntos por imagen
cosa_cae:		; Y espera un poco
	bit 6,(ix+001h)		;7a3d   ; pisa suelo?
	jr nz,cosa_cae_1		;7a41   ; si: adelante, a 0x7A4B: su segunda cuenta, uno menos
	call cae_al_suelo		;7a43   ; ocho puntos por imagen
	ret z			;7a46   ; sale de cosa_cae si cae_al_suelo vuelve con Z
	ld (ix+010h),008h		;7a47   ; su segunda cuenta: 8
cosa_cae_1:
	dec (ix+010h)		;7a4b   ; su segunda cuenta, uno menos
	ret nz			;7a4e   ; sale de cosa_cae si no es cero: su segunda cuenta, uno menos
	ld (ix+00fh),002h		;7a4f   ; su primera cuenta: 2
	ld (ix+010h),004h		;7a53   ; su segunda cuenta: 4
	inc (ix+002h)		;7a57   ; estado, uno mas
	ret			;7a5a   ; fin de cosa_cae
cosa_parpadea:		; Ya es un frasco malo, y se va a ir
	ld (ix+004h),001h		;7a5b   ; postura: 1
	inc (ix+010h)		;7a5f   ; su segunda cuenta, uno mas
	ld a,(ix+010h)		;7a62   ; su segunda cuenta
	cp 00ch		;7a65   ; su segunda cuenta: 0x0C?
	ret c			;7a67   ; sale de cosa_parpadea si es menor (su segunda cuenta)
	set 2,(ix+000h)		;7a68   ; pone la marca: hay que quitarla
	ret			;7a6c   ; fin de cosa_parpadea
humo_del_cambio:		; Al caer al suelo
	call cae_al_suelo		;7a6d   ; ocho puntos por imagen
	jr z,humo_del_cambio		;7a70   ; si: al caer al suelo
	inc (ix+002h)		;7a72   ; estado, uno mas
	ld hl,05615h		;7a75   ; de que cuelga
	ld bc,00000h		;7a78   ; cuanto se aparta en Y: 0
	ld de,00000h		;7a7b   ; cuanto se aparta en X: 0
	jp cuelga_de		;7a7e   ; guarda de donde cuelga, y se aparta DE y BC
humo_se_va:		; Por sus tramos
	ld iy,05607h		;7a81   ; cuanto dura cada postura, y de cual a cual, mirando a cada lado
	call mueve_por_tramos_animado		;7a85   ; lo mismo, cambiando de postura
	ret nc			;7a88   ; sale de humo_se_va si mueve_por_tramos_animado vuelve con NC
	set 2,(ix+000h)		;7a89   ; pone la marca: hay que quitarla
	ret			;7a8d   ; fin de humo_se_va
tope_del_jefe:		; Ya no se puede volver atras
	ld l,(ix+009h)		;7a8e   ; X
	ld h,(ix+00ah)		;7a91   ; X, byte alto
	ld (091efh),hl		;7a94   ; guarda tope por la izquierda: ya no se vuelve atras
	ret			;7a97   ; fin de tope_del_jefe
cae_al_suelo:		; Ocho puntos por imagen; Z si no ha llegado
	ld (ix+00bh),000h		;7a98   ; velocidad en X, a cero
	ld (ix+00ch),008h		;7a9c   ; velocidad en Y: 8
	call suma_velocidad		;7aa0   ; la velocidad, a la posicion
	call mira_losetas		;7aa3   ; con que ha topado, en los bits altos de +1
	bit 6,(ix+001h)		;7aa6   ; pisa suelo?
	ret			;7aaa   ; fin de cae_al_suelo
parpadea:		; Se ve y no se ve
	ld a,(ix+000h)		;7aab   ; marcas de la ficha
	xor 020h		;7aae   ; marcas de la ficha, con los bits de 0x20 del reves
	ld (ix+000h),a		;7ab0   ; guarda marcas de la ficha
	dec (ix+010h)		;7ab3   ; su segunda cuenta, uno menos
	ret nz			;7ab6   ; sale de parpadea si no es cero: su segunda cuenta, uno menos
	ld a,(ix+00fh)		;7ab7   ; su primera cuenta
	ld (ix+002h),a		;7aba   ; guarda estado
	ret			;7abd   ; fin de parpadea
se_quita_si_se_va:		; Fuera de la ventana
	call resta_x		;7abe   ; lo que falta en X hasta el borde
	ret c			;7ac1   ; sale de se_quita_si_se_va si resta_x vuelve con C
	bit 6,(ix+000h)		;7ac2   ; no se ve en la ventana?
	ret z			;7ac6   ; no: sale de se_quita_si_se_va
	set 2,(ix+000h)		;7ac7   ; pone la marca: hay que quitarla
	ret			;7acb   ; fin de se_quita_si_se_va
heroe_a_menos_de:		; Acarreo si esta a menos de BC
	call resta_x		;7acc   ; lo que falta en X hasta el borde
	ret nc			;7acf   ; sale de heroe_a_menos_de si resta_x vuelve con NC
	or a			;7ad0   ; sin acarreo, para restar bien
	sbc hl,bc		;7ad1   ; lo lejos que esta el heroe - BC
	ret			;7ad3   ; fin de heroe_a_menos_de
heroe_mas_alla_de:		; Acarreo si el heroe esta a menos de BC, a cualquier lado
	call resta_x		;7ad4   ; lo que falta en X hasta el borde
	or a			;7ad7   ; sin acarreo, para restar bien
	sbc hl,bc		;7ad8   ; lo lejos que esta el heroe - BC
	ret			;7ada   ; fin de heroe_mas_alla_de
suelta_esto:		; Suelta lo que diga HL, en un hueco de los normales
	ld iy,0902eh		;7adb   ; las fichas de los demas
	ld b,00ch		;7adf   ; cuantas fichas hay: 0x0C
	jp suelta_algo		;7ae1   ; crea una ficha en un hueco de los que hay desde IY
cada_tantas:		; Cada E imagenes; Z cuando toca
	bit 3,(ix+001h)		;7ae4   ; ya ha empezado?
	jr z,cada_tantas_1		;7ae8   ; no: adelante, a 0x7AF4: pone la marca: ya ha empezado
	ld a,(ix+010h)		;7aea   ; su segunda cuenta
	cp e			;7aed   ; su segunda cuenta, contra E
	jr nc,cada_tantas_1		;7aee   ; no: adelante, a 0x7AF4: pone la marca: ya ha empezado
	inc (ix+010h)		;7af0   ; su segunda cuenta, uno mas
	ret			;7af3   ; fin de cada_tantas
cada_tantas_1:
	set 3,(ix+001h)		;7af4   ; pone la marca: ya ha empezado
	xor a			;7af8   ; A a cero, para su segunda cuenta
	ld (ix+010h),a		;7af9   ; guarda su segunda cuenta
	ret			;7afc   ; fin de cada_tantas
cuelga_de:		; Guarda de donde cuelga, y se aparta DE y BC
	ld (ix+016h),l		;7afd   ; guarda la cadena de la que cuelga
	ld (ix+017h),h		;7b00   ; guarda la cadena, byte alto
	ld l,(ix+009h)		;7b03   ; X
	ld h,(ix+00ah)		;7b06   ; X, byte alto
	ld (ix+014h),l		;7b09   ; guarda X de donde cuelga
	ld (ix+015h),h		;7b0c   ; guarda X de donde cuelga, byte alto
	add hl,de			;7b0f   ; HL + cuanto se aparta en X: 0
	ld (ix+009h),l		;7b10   ; guarda X
	ld (ix+00ah),h		;7b13   ; guarda X, byte alto
	ld l,(ix+007h)		;7b16   ; Y
	ld h,(ix+008h)		;7b19   ; Y, byte alto
	ld (ix+012h),l		;7b1c   ; guarda Y de donde cuelga
	ld (ix+013h),h		;7b1f   ; guarda Y de donde cuelga, byte alto
	add hl,bc			;7b22   ; HL + cuanto se aparta en Y: 0
	ld (ix+007h),l		;7b23   ; guarda Y
	ld (ix+008h),h		;7b26   ; guarda Y, byte alto
	ret			;7b29   ; fin de cuelga_de
mueve_el_ancla_en_x:		; BC mas
	ld l,(ix+014h)		;7b2a   ; X de donde cuelga
	ld h,(ix+015h)		;7b2d   ; X de donde cuelga, byte alto
	add hl,bc			;7b30   ; HL + cuanto: 0x0010
	ld (ix+014h),l		;7b31   ; guarda X de donde cuelga
	ld (ix+015h),h		;7b34   ; guarda X de donde cuelga, byte alto
	ret			;7b37   ; fin de mueve_el_ancla_en_x
mueve_el_ancla_en_y:		; BC mas
	ld l,(ix+012h)		;7b38   ; Y de donde cuelga
	ld h,(ix+013h)		;7b3b   ; Y de donde cuelga, byte alto
	add hl,bc			;7b3e   ; HL + BC
	ld (ix+012h),l		;7b3f   ; guarda Y de donde cuelga
	ld (ix+013h),h		;7b42   ; guarda Y de donde cuelga, byte alto
	ret			;7b45   ; fin de mueve_el_ancla_en_y
el_arma_ha_dado:		; Se deshace, con su ruido
	push ix		;7b46   ; guarda IX mientras llama a chispa
	push iy		;7b48   ; IY pasa a IX
	pop ix		;7b4a   ; y ya esta en IX
	call chispa		;7b4c   ; deja de ser lo que era
	pop ix		;7b4f   ; IX otra vez: al dar, o al recibir
	ld hl,087f5h		;7b51   ; al dar, o al recibir
	jp pon_efecto_libre		;7b54   ; en el primer canal callado
se_hace_humo:		; Con el ruido de la explosion
	push hl			;7b57   ; guarda HL mientras llama a pon_efecto_libre
	ld hl,087a6h		;7b58   ; al deshacerse alguien
	call pon_efecto_libre		;7b5b   ; en el primer canal callado
	pop hl			;7b5e   ; HL otra vez: tipo:
	ld (ix+005h),00ah		;7b5f   ; tipo: 0x0A
	xor a			;7b63   ; A a cero, para postura
	ld (ix+004h),a		;7b64   ; guarda postura
	ld (ix+002h),a		;7b67   ; guarda estado
	set 1,(ix+001h)		;7b6a   ; pone la marca: no mira obstaculos
	ret			;7b6e   ; fin de se_hace_humo
chispa:		; Deja de ser lo que era
	ld (ix+005h),00ah		;7b6f   ; tipo: 0x0A
	ld (ix+004h),005h		;7b73   ; postura: 5
	ld (ix+002h),001h		;7b77   ; estado: 1
	ret			;7b7b   ; fin de chispa
humo_que_sube:		; Con dos trozos
	call se_hace_humo		;7b7c   ; con el ruido de la explosion
	ld hl,055fah		;7b7f   ; de que cuelga
	ld de,00010h		;7b82   ; cuanto se aparta en X: 0x0010
	ld bc,00020h		;7b85   ; cuanto se aparta en Y: 0x0020
	jp cuelga_de		;7b88   ; guarda de donde cuelga, y se aparta DE y BC
muere_el_heroe:		; Todo se para
	ld ix,09016h		;7b8b   ; la ficha del heroe
	call se_hace_humo		;7b8f   ; con el ruido de la explosion
	ld (ix+010h),a		;7b92   ; guarda su segunda cuenta
	ld (ix+005h),01ah		;7b95   ; tipo: 0x1A
	ld a,0ffh		;7b99   ; 0xFF, para se deja a medias la vuelta por las fichas
	ld (08c65h),a		;7b9b   ; guarda se deja a medias la vuelta por las fichas
	ld de,0ffe0h		;7b9e   ; cuanto se aparta en X: 0xFFE0
	ld bc,0ffe0h		;7ba1   ; cuanto se aparta en Y: 0xFFE0
	ld hl,056deh		;7ba4   ; de que cuelga
	jp cuelga_de		;7ba7   ; guarda de donde cuelga, y se aparta DE y BC
da_la_vuelta:		; Mira hacia el otro lado
	ld a,(ix+001h)		;7baa   ; marcas de lado
	xor 004h		;7bad   ; marcas de lado, con los bits de 4 del reves
	ld (ix+001h),a		;7baf   ; guarda marcas de lado
	jr cuanto_anda		;7bb2   ; al azar
mira_al_heroe:		; Hacia donde este
	res 2,(ix+001h)		;7bb4   ; quita la marca: mira a la izquierda
	call resta_x		;7bb8   ; lo que falta en X hasta el borde
	jr nc,cuanto_anda		;7bbb   ; no: al azar
	set 2,(ix+001h)		;7bbd   ; pone la marca: mira a la izquierda
cuanto_anda:		; Al azar
	call azar		;7bc1   ; un numero al azar en A
	and 011h		;7bc4   ; numero al azar: solo los bits de 0x11
	add a,007h		;7bc6   ; numero al azar + 7
	ld (ix+010h),a		;7bc8   ; guarda su segunda cuenta
	ret			;7bcb   ; fin de cuanto_anda
cerca_del_borde:		; Acarreo si se le acaba el suelo
	ld l,(ix+009h)		;7bcc   ; X
	ld h,(ix+00ah)		;7bcf   ; X, byte alto
	ld iy,(08c6fh)		;7bd2   ; el suelo con que ha topado
	bit 2,(ix+001h)		;7bd6   ; mira a la izquierda?
	jr z,cerca_del_borde_1		;7bda   ; no: adelante, a 0x7BE6: X de la derecha
	ld e,(iy+000h)		;7bdc   ; X de la izquierda
	ld d,(iy+001h)		;7bdf   ; X de la izquierda, byte alto
	or a			;7be2   ; sin acarreo, para restar bien
	sbc hl,de		;7be3   ; HL - DE
	ret			;7be5   ; fin de cerca_del_borde
cerca_del_borde_1:
	add hl,bc			;7be6   ; HL + BC
	ld e,(iy+002h)		;7be7   ; X de la derecha
	ld d,(iy+003h)		;7bea   ; X de la derecha, byte alto
	sbc hl,de		;7bed   ; HL - DE
	ccf			;7bef   ; el acarreo, del reves: ahora avisa de lo contrario
	ret			;7bf0   ; sale con el acarreo del reves de cerca_del_borde
le_da_la_espalda:		; Z si no mira al heroe
	xor a			;7bf1   ; A a cero, para lo que falta en X hasta el borde
	call resta_x		;7bf2   ; lo que falta en X hasta el borde
	jr c,le_da_la_espalda_1		;7bf5   ; si: adelante, a 0x7BF9: marcas de lado
	ld a,004h		;7bf7
le_da_la_espalda_1:
	xor (ix+001h)		;7bf9   ; marcas de lado
	bit 2,a		;7bfc   ; bit 2 de A?
	ret			;7bfe   ; fin de le_da_la_espalda

; ----------------------------------------------------------------------
; DATOS dificultad: De 0x8C a 0x28: cuanto mas bajo, mas veces salen
;   0x7bff..0x7c05  (6 bytes)
DATA_dificultad:
	defb 08ch,078h,064h,050h,03ch,028h	; 7bff

; ======================================================================
; CODIGO 0x7c05..0x7c71  (108 bytes)
; ======================================================================


segun_la_zona:		; Tira los dados: acarreo si no toca. Cada zona es mas dificil
	call azar		;7c05   ; un numero al azar en A
	ld hl,07bffh		;7c08   ; de 0x8C a 0x28
	ld de,(091e7h)		;7c0b   ; la zona del nivel
	ld d,000h		;7c0f   ; D a cero: solo cuenta E
	add hl,de			;7c11   ; de 0x8C a 0x28 + DE
	cp (hl)			;7c12   ; numero al azar, contra de 0x8C a 0x28
	ret			;7c13   ; sale con las banderas de esa comparacion de segun_la_zona
uno_menos_de_la_tanda:		; Descuenta uno de los que salen seguidos
	ld a,(ix+011h)		;7c14   ; lo que suelta y cuantos quedan
	and 00fh		;7c17   ; lo que suelta y cuantos quedan: solo los bits de 0x0F
	dec a			;7c19   ; lo que suelta y cuantos quedan - 1
	jr z,uno_menos_de_la_tanda_1		;7c1a   ; si: adelante, a 0x7C28: lo que suelta y cuantos quedan
	ld c,a			;7c1c   ; lo que suelta y cuantos quedan, a C
	ld a,(ix+011h)		;7c1d   ; lo que suelta y cuantos quedan
	and 0f0h		;7c20   ; lo que suelta y cuantos quedan: solo los bits de 0xF0
	or c			;7c22   ; lo que suelta y cuantos quedan, junto con lo que suelta y cuantos quedan
	ld (ix+011h),a		;7c23   ; guarda lo que suelta y cuantos quedan
	xor a			;7c26   ; A a cero y Z
	ret			;7c27   ; sale con A a cero y Z de uno_menos_de_la_tanda
uno_menos_de_la_tanda_1:
	ld a,(ix+011h)		;7c28   ; lo que suelta y cuantos quedan
	ld (ix+011h),000h		;7c2b   ; lo que suelta y cuantos quedan, a cero
	srl a		;7c2f   ; entre 16: lo que suelta y cuantos quedan
	srl a		;7c31   ; entre 16: lo que suelta y cuantos quedan
	srl a		;7c33   ; entre 16: lo que suelta y cuantos quedan
	srl a		;7c35   ; entre 16: lo que suelta y cuantos quedan
	or a			;7c37   ; sin acarreo; Z si A es cero
	ret			;7c38   ; fin de uno_menos_de_la_tanda
revienta_todo:		; El reloj de arena: limpia la pantalla
	ld hl,(0901dh)		;7c39   ; la Y del heroe
	ld (ix+007h),l		;7c3c   ; guarda Y
	ld (ix+008h),h		;7c3f   ; guarda Y, byte alto
	call humo_que_sube		;7c42   ; con dos trozos
	ld (ix+00fh),000h		;7c45   ; su primera cuenta, a cero
	ld (ix+010h),000h		;7c49   ; su segunda cuenta, a cero
	ld (ix+002h),002h		;7c4d   ; estado: 2
	ld b,00ch		;7c51   ; 12 vueltas
	ld ix,0902eh		;7c53   ; las fichas de los demas
mira_uno_a_uno:		; Los doce
	push bc			;7c57   ; guarda BC mientras llama a rutina_al_reventar
	push ix		;7c58   ; guarda IX mientras llama a rutina_al_reventar
	bit 7,(ix+000h)		;7c5a   ; en uso?
	jr z,mira_uno_a_uno_1		;7c5e   ; no: adelante, a 0x7C66
	ld c,(ix+005h)		;7c60   ; tipo
	call rutina_al_reventar		;7c63   ; segun el tipo
mira_uno_a_uno_1:
	pop ix		;7c66   ; IX otra vez, como en 0x7C58
	ld bc,00018h		;7c68   ; 24: para sumarlo
	add ix,bc		;7c6b   ; IX, 24 mas: a lo que sigue
	pop bc			;7c6d   ; BC otra vez, como en 0x7C57
	djnz mira_uno_a_uno		;7c6e   ; repite desde 0x7C57, 12 vueltas: en uso
	ret			;7c70   ; fin de mira_uno_a_uno

; ----------------------------------------------------------------------
; DATOS revientan: Tipo y rutina: lo que pasa a cada uno con el reloj de arena
;   0x7c71..0x7c87  (22 bytes)
DATA_revientan:
	defb 00ch,0a1h,07ch,00fh,0a1h,07ch,006h,0a7h,07ch,015h,0aeh,07ch,00dh,06fh,07bh,010h	; 7c71  ..|..|..|..|.o{.
	defb 06fh,07bh,017h,06fh,07bh,000h	; 7c81

; ======================================================================
; CODIGO 0x7c87..0x7d07  (128 bytes)
; ======================================================================


rutina_al_reventar:		; Segun el tipo
	ld iy,07c71h		;7c87   ; tipo y rutina
rutina_al_reventar_1:
	ld a,(iy+000h)		;7c8b   ; un tipo
	or a			;7c8e   ; un tipo: es cero?
	ret z			;7c8f   ; sale de rutina_al_reventar si es cero: un tipo
	cp c			;7c90   ; un tipo, contra C
	jr z,rutina_al_reventar_2		;7c91   ; si: adelante, a 0x7C9A: su rutina
	ld de,00003h		;7c93   ; 3: para sumarlo
	add iy,de		;7c96   ; IY, 3 mas: a lo que sigue
	jr rutina_al_reventar_1		;7c98   ; atras, a 0x7C8B: un tipo
rutina_al_reventar_2:
	ld l,(iy+001h)		;7c9a   ; su rutina
	ld h,(iy+002h)		;7c9d   ; su rutina, byte alto
	jp (hl)			;7ca0   ; salta a donde diga HL
revienta_el_lobo:		; Descuenta y humo
	call uno_menos_del_pozo		;7ca1   ; descuenta en quien lo solto
	jp humo_que_sube		;7ca4   ; con dos trozos
revienta_la_planta:		; Humo
	ld (ix+011h),000h		;7ca7   ; lo que suelta y cuantos quedan, a cero
	jp se_hace_humo		;7cab   ; con el ruido de la explosion
revienta_el_huevo:		; Y su tucan
	call revienta_el_lobo		;7cae   ; descuenta y humo
	jp vida_del_huevo_1		;7cb1   ; adelante, a 0x7DD8: quien lo solto, o su sitio en la lista
ya_no_sale_mas:		; Acarreo si la zona es posterior
	ld a,(091e7h)		;7cb4   ; la zona del nivel
	ld bc,(091e8h)		;7cb7   ; la zona de los que se quedan
	cp c			;7cbb   ; la zona del nivel, contra la zona de los que se quedan, byte bajo
	ret nc			;7cbc   ; sale de ya_no_sale_mas si es mayor o igual (la zona del nivel)
	set 2,(ix+000h)		;7cbd   ; pone la marca: hay que quitarla
	ret			;7cc1   ; fin de ya_no_sale_mas
mira_la_zona:		; Si el heroe cambia, entran otros
	ld iy,07d07h		;7cc2   ; de que X a que X, y su numero
	call en_que_zona		;7cc6   ; A, segun su X
	ret c			;7cc9   ; sale de mira_la_zona si en_que_zona vuelve con C
	ld bc,(091e7h)		;7cca   ; la zona del nivel
	cp c			;7cce   ; A, contra la zona del nivel, byte bajo
	ret z			;7ccf   ; sale de mira_la_zona si es igual
	ld (091e7h),a		;7cd0   ; guarda la zona del nivel
	ld c,a			;7cd3
	ld (091e8h),a		;7cd4   ; guarda la zona de los que se quedan
	push ix		;7cd7   ; guarda IX mientras llama a entra_en_la_zona
	call entra_en_la_zona		;7cd9   ; pone los que tocan en esa zona
	pop ix		;7cdc   ; IX otra vez, como en 0x7CD7
	ret			;7cde   ; fin de mira_la_zona
en_que_zona:		; A, segun su X
	ld bc,00005h		;7cdf
en_que_zona_1:
	ld hl,(0901fh)		;7ce2   ; la X del heroe
	ld e,(iy+000h)		;7ce5   ; X donde empieza
	ld d,(iy+001h)		;7ce8   ; X donde empieza, byte alto
	or a			;7ceb   ; sin acarreo, para restar bien
	sbc hl,de		;7cec   ; la X del heroe - DE
	ret c			;7cee   ; sale de en_que_zona si hay acarreo
	ld hl,(0901fh)		;7cef   ; la X del heroe
	ld e,(iy+002h)		;7cf2   ; X donde acaba
	ld d,(iy+003h)		;7cf5   ; X donde acaba, byte alto
	sbc hl,de		;7cf8   ; la X del heroe - DE
	jr z,en_que_zona_2		;7cfa   ; si: adelante, a 0x7D02: de la zona
	jr c,en_que_zona_2		;7cfc   ; si: adelante, a 0x7D02: de la zona
	add iy,bc		;7cfe   ; IY + BC
	jr en_que_zona_1		;7d00   ; atras, a 0x7CE2: la X del heroe
en_que_zona_2:
	ld a,(iy+004h)		;7d02   ; el numero de la zona
	or a			;7d05   ; sin acarreo; Z si A es cero
	ret			;7d06   ; fin de en_que_zona

; ----------------------------------------------------------------------
; DATOS donde_empieza_cada_zona: De que X a que X, y su numero
;   0x7d07..0x7d20  (25 bytes)
DATA_donde_empieza_cada_zona:
	defb 000h,000h,048h,006h,000h,070h,006h,048h,00bh,001h,058h,00bh,028h,010h,002h,048h	; 7d07  ..H..p.H..X.(..H
	defb 010h,0d0h,014h,003h,0e8h,014h,0ffh,0ffh,004h	; 7d17  .........

; ======================================================================
; CODIGO 0x7d20..0x8029  (777 bytes)
; ======================================================================


toca_al_heroe:		; Acarreo si la ficha IX lo toca
	ld a,(091e9h)		;7d20   ; si nadie toca al heroe: no lo enciende ninguna rutina
	or a			;7d23   ; si nadie toca al heroe: es cero?
	ret nz			;7d24   ; sale de toca_al_heroe si no es cero: si nadie toca al heroe
	ld bc,(0537bh)		;7d25   ; alto y ancho de cada tipo, para los choques
	ld iy,09016h		;7d29   ; la ficha del heroe
	ld a,(09018h)		;7d2d   ; el estado del heroe
	cp 001h		;7d30   ; el estado del heroe: agachado?
	jr nz,se_tocan		;7d32   ; no: acarreo si las dos fichas se cortan
	ld hl,(0901dh)		;7d34   ; la Y del heroe
	push hl			;7d37   ; guarda HL mientras llama a se_tocan
	ld de,0000ch		;7d38   ; 12: para sumarlo
	add hl,de			;7d3b   ; la Y del heroe + 12: para sumarlo
	ld (0901dh),hl		;7d3c   ; guarda la Y del heroe
	call se_tocan		;7d3f   ; acarreo si las dos fichas se cortan
	pop hl			;7d42   ; HL otra vez: la Y del heroe
	ld (0901dh),hl		;7d43   ; guarda la Y del heroe
	ret			;7d46   ; fin de toca_al_heroe
le_da_un_arma:		; Acarreo si una de las cuatro toca a IX
	ld b,004h		;7d47   ; 4 vueltas
	ld iy,0914eh		;7d49   ; las fichas de las armas que vuelan
le_da_un_arma_1:
	bit 7,(iy+000h)		;7d4d   ; en uso?
	jr z,le_da_un_arma_2		;7d51   ; no: adelante, a 0x7D64
	ld a,(iy+005h)		;7d53   ; tipo
	cp 001h		;7d56   ; tipo: un arma lanzada?
	jr nz,le_da_un_arma_2		;7d58   ; no: adelante, a 0x7D64
	push bc			;7d5a   ; guarda BC mientras llama a se_tocan
	ld bc,(0537dh)		;7d5b
	call se_tocan		;7d5f   ; acarreo si las dos fichas se cortan
	pop bc			;7d62   ; BC otra vez, como en 0x7D5A
	ret c			;7d63   ; sale de le_da_un_arma si hay acarreo: acarreo si las dos fichas se cortan
le_da_un_arma_2:
	ld de,00018h		;7d64   ; 24: para sumarlo
	add iy,de		;7d67   ; IY, 24 mas: a lo que sigue
	djnz le_da_un_arma_1		;7d69   ; repite desde 0x7D4D, 4 vueltas: en uso
	or a			;7d6b   ; sin acarreo; Z si A es cero
	ret			;7d6c   ; fin de le_da_un_arma
se_tocan:		; Acarreo si las dos fichas se cortan
	push bc			;7d6d   ; guarda BC mientras llama a medidas_de_la_ficha
	call medidas_de_la_ficha		;7d6e   ; ancho y alto para chocar
	pop bc			;7d71   ; BC otra vez: ancho del que se mira
	push bc			;7d72   ; guarda BC mientras llama a se_tocan_en_x
	ld c,b			;7d73
	ld a,(08c6dh)		;7d74   ; ancho del que se mira
	call se_tocan_en_x		;7d77   ; acarreo si los dos anchos se cortan
	pop bc			;7d7a   ; BC otra vez: alto del que se mira
	ret nc			;7d7b   ; sale de se_tocan si no hay acarreo: acarreo si los dos anchos se cortan
	ld a,(08c6ch)		;7d7c   ; alto del que se mira
	jp se_tocan_en_y		;7d7f   ; acarreo si los dos altos se cortan
vida_de_la_planta:		; Hiere, y muere con tres
	call toca_al_heroe		;7d82   ; acarreo si la ficha IX lo toca
	ld c,002h		;7d85
	jp c,quita_energia		;7d87   ; si: C
	call le_da_un_arma		;7d8a   ; acarreo si una de las cuatro toca a IX
	ret nc			;7d8d   ; sale de vida_de_la_planta si le_da_un_arma vuelve con NC
	ld c,002h		;7d8e   ; centenas: 2
	call suma_puntos		;7d90   ; C centenas
	ld (ix+011h),003h		;7d93   ; lo que suelta y cuantos quedan: 3
	call el_arma_ha_dado		;7d97   ; se deshace, con su ruido
	jp se_hace_humo		;7d9a   ; con el ruido de la explosion
vida_del_volador:		; Hace falta el arma 2
	ld b,002h		;7d9d
	jr vida_del_jefe_1		;7d9f   ; adelante, a 0x7DA3: acarreo si la ficha IX lo toca
vida_del_jefe:		; Hace falta el arma 1
	ld b,001h		;7da1
vida_del_jefe_1:
	push bc			;7da3   ; guarda BC mientras llama a toca_al_heroe y le_da_un_arma
	call toca_al_heroe		;7da4   ; acarreo si la ficha IX lo toca
	jr c,hiere_cuatro		;7da7   ; si: quita energia
	call le_da_un_arma		;7da9   ; acarreo si una de las cuatro toca a IX
	pop bc			;7dac   ; BC otra vez: postura
	ret nc			;7dad   ; sale de vida_del_jefe si no hay acarreo: acarreo si una de las cuatro toca a IX
	ld a,(iy+004h)		;7dae   ; postura
	srl a		;7db1   ; entre 2: postura
	cp b			;7db3   ; postura, contra B
	ret nz			;7db4   ; sale de vida_del_jefe si no es igual
	call el_arma_ha_dado		;7db5   ; se deshace, con su ruido
	dec (ix+011h)		;7db8   ; lo que suelta y cuantos quedan, uno menos
	ret nz			;7dbb   ; sale de vida_del_jefe si no es cero: se deshace, con su ruido
	ld c,00ah		;7dbc   ; centenas: 0x0A
	call suma_puntos		;7dbe   ; C centenas
	ld hl,00000h		;7dc1
	ld (091efh),hl		;7dc4   ; guarda tope por la izquierda: ya no se vuelve atras
	ld (ix+011h),004h		;7dc7   ; lo que suelta y cuantos quedan: 4
	jp se_hace_humo		;7dcb   ; con el ruido de la explosion
hiere_cuatro:		; Quita energia
	pop bc			;7dce   ; saca BC, que se guardo antes de llegar aqui
	ld c,004h		;7dcf   ; cuanta: 4
	jp quita_energia		;7dd1   ; C
vida_del_huevo:		; Si le da
	call vida_del_que_sale		;7dd4   ; hiere, y muere con unas cuantas
	ret nc			;7dd7   ; sale de vida_del_huevo si vida_del_que_sale vuelve con NC
vida_del_huevo_1:
	ld l,(ix+00dh)		;7dd8   ; quien lo solto, o su sitio en la lista
	ld h,(ix+00eh)		;7ddb   ; quien lo solto, byte alto
	push hl			;7dde   ; HL pasa a IX
	pop ix		;7ddf   ; y ya esta en IX
	jp se_hace_humo		;7de1   ; con el ruido de la explosion
vida_del_que_sale:		; Hiere, y muere con unas cuantas
	call le_da_un_arma		;7de4   ; acarreo si una de las cuatro toca a IX
	ret nc			;7de7   ; sale de vida_del_que_sale si le_da_un_arma vuelve con NC
	call el_arma_ha_dado		;7de8   ; se deshace, con su ruido
	dec (ix+006h)		;7deb   ; los golpes que aguanta, o cuantos tiene fuera, uno menos
	jr z,vida_del_que_sale_1		;7dee   ; si: adelante, a 0x7DF2: C centenas
	or a			;7df0   ; sin acarreo; Z si A es cero
	ret			;7df1   ; fin de vida_del_que_sale
vida_del_que_sale_1:
	ld c,002h		;7df2   ; centenas: 2
	call suma_puntos		;7df4   ; C centenas
	call uno_menos_del_pozo		;7df7   ; descuenta en quien lo solto
	call humo_que_sube		;7dfa   ; con dos trozos
	scf			;7dfd   ; acarreo: vida_del_que_sale dice que no
	ret			;7dfe   ; sale con acarreo de vida_del_que_sale
hiere_ocho:		; Y se deshace
	ld c,008h		;7dff
	jr hiere_de_lejos_1		;7e01   ; adelante, a 0x7E05: acarreo si la ficha IX lo toca
hiere_de_lejos:		; Y se deshace
	ld c,004h		;7e03
hiere_de_lejos_1:
	push bc			;7e05   ; guarda BC mientras llama a toca_al_heroe
	call toca_al_heroe		;7e06   ; acarreo si la ficha IX lo toca
	pop bc			;7e09   ; BC otra vez: deja de ser lo que era
	ret nc			;7e0a   ; sale de hiere_de_lejos si no hay acarreo: acarreo si la ficha IX lo toca
	call chispa		;7e0b   ; deja de ser lo que era
	jr quita_energia		;7e0e   ; C
cosa_mala_o_explosion:		; El reloj de arena revienta a todos; si ya se ha vuelto frasco, hiere
	call toca_al_heroe		;7e10   ; acarreo si la ficha IX lo toca
	ret nc			;7e13   ; sale de cosa_mala_o_explosion si toca_al_heroe vuelve con NC
	ld c,008h		;7e14
	ld a,(ix+004h)		;7e16   ; postura
	or a			;7e19   ; postura: es cero?
	jp nz,quita_energia		;7e1a   ; no: C
	ld hl,0877dh		;7e1d   ; el reloj de arena
	call pon_efecto_libre		;7e20   ; en el primer canal callado
	ld c,001h		;7e23   ; centenas: 1
	call suma_puntos		;7e25   ; C centenas
	jp revienta_todo		;7e28   ; el reloj de arena
coge_el_objeto:		; Uno mas de los seis
	call toca_al_heroe		;7e2b   ; acarreo si la ficha IX lo toca
	ret nc			;7e2e   ; sale de coge_el_objeto si toca_al_heroe vuelve con NC
	set 2,(ix+000h)		;7e2f   ; pone la marca: hay que quitarla
	ld c,0f8h		;7e33   ; cuanta: 0xF8
	call quita_energia		;7e35   ; C
	call sonido_de_coger		;7e38   ; suena en dos voces
	ld c,001h		;7e3b   ; centenas: 1
	call suma_puntos		;7e3d   ; C centenas
	jp pinta_el_objeto		;7e40   ; uno mas de los seis
coge_la_cosa:		; Energia y puntos; si ya se ha vuelto frasco, los quita
	call toca_al_heroe		;7e43   ; acarreo si la ficha IX lo toca
	ret nc			;7e46   ; sale de coge_la_cosa si toca_al_heroe vuelve con NC
	set 2,(ix+000h)		;7e47   ; pone la marca: hay que quitarla
	ld b,084h		;7e4b
	ld c,008h		;7e4d
	ld a,(ix+004h)		;7e4f   ; postura
	or a			;7e52   ; postura: es cero?
	jr nz,coge_la_cosa_1		;7e53   ; no: adelante, a 0x7E5C: C
	call sonido_de_coger		;7e55   ; suena en dos voces
	ld c,0f4h		;7e58   ; cuanta: 0xF4
	ld b,002h		;7e5a
coge_la_cosa_1:
	push bc			;7e5c   ; guarda BC mientras llama a quita_energia
	call quita_energia		;7e5d   ; C
	pop bc			;7e60   ; BC otra vez, como en 0x7E5C
	ld c,b			;7e61   ; centenas para suma_puntos
	jp suma_puntos		;7e62   ; C centenas
sonido_de_coger:		; Suena en dos voces
	ld hl,08803h		;7e65   ; al coger algo
	call pon_efecto_libre		;7e68   ; en el primer canal callado
	ld hl,0880fh		;7e6b   ; al coger algo, la otra voz
	jp pon_efecto_libre		;7e6e   ; en el primer canal callado
fuego_hiere:		; Dos de energia
	call toca_al_heroe		;7e71   ; acarreo si la ficha IX lo toca
	ret nc			;7e74   ; sale de fuego_hiere si toca_al_heroe vuelve con NC
	ld c,002h		;7e75   ; cuanta: 2
	jr quita_energia		;7e77   ; C
quita_energia:		; C; si se acaba, muere
	ld a,(091f1h)		;7e79   ; la energia
	sub c			;7e7c   ; la energia - C
	bit 7,a		;7e7d   ; bit 7 de A?
	jp nz,muere_el_heroe		;7e7f   ; si: todo se para
	bit 7,c		;7e82   ; bit 7 de C?
	jr z,quita_energia_1		;7e84   ; no: adelante, a 0x7E92: la energia
	cp 030h		;7e86   ; 0x30?
	jr c,quita_energia_1		;7e88   ; si: adelante, a 0x7E92: la energia
	ld a,030h		;7e8a   ; 0x30, para la energia
	ld (091f1h),a		;7e8c   ; guarda la energia
	jp pinta_la_energia		;7e8f   ; la raya, de derecha a izquierda
quita_energia_1:
	ld (091f1h),a		;7e92   ; guarda la energia
	ld hl,087f5h		;7e95   ; al dar, o al recibir
	call pon_efecto_libre		;7e98   ; en el primer canal callado
	jp pinta_la_energia		;7e9b   ; la raya, de derecha a izquierda
suma_puntos:		; C centenas; con el bit 7, las resta
	ld hl,(091f3h)		;7e9e   ; los puntos
	ld b,000h		;7ea1   ; B a cero: solo cuenta C
	bit 7,c		;7ea3   ; bit 7 de centenas?
	jr nz,suma_puntos_1		;7ea5   ; si: adelante, a 0x7EAA
	add hl,bc			;7ea7   ; los puntos + BC
	jr suma_puntos_2		;7ea8   ; adelante, a 0x7EB4: los puntos
suma_puntos_1:
	res 7,c		;7eaa   ; quita el bit 7 de centenas
	or a			;7eac   ; sin acarreo, para restar bien
	sbc hl,bc		;7ead   ; los puntos - BC
	jr nc,suma_puntos_2		;7eaf   ; no: adelante, a 0x7EB4: los puntos
	ld hl,00000h		;7eb1
suma_puntos_2:
	ld (091f3h),hl		;7eb4   ; guarda los puntos
	ld de,(091f5h)		;7eb7   ; el record
	or a			;7ebb   ; sin acarreo, para restar bien
	sbc hl,de		;7ebc   ; HL - el record
	jp c,pinta_los_puntos		;7ebe   ; si: los puntos y el record
	ld hl,(091f3h)		;7ec1   ; los puntos
	ld (091f5h),hl		;7ec4   ; guarda el record
	jp pinta_los_puntos		;7ec7   ; los puntos y el record
el_heroe:		; Mira en que zona esta
	jp mira_la_zona		;7eca   ; si el heroe cambia, entran otros
heroe_en_pie:		; Disparo, salto, agacharse, andar
	ld a,(08c63h)		;7ecd   ; las teclas de ahora
	or a			;7ed0   ; las teclas de ahora: es cero?
	jr z,heroe_quieto		;7ed1   ; si: se queda quieto, y cae si no hay suelo
	bit 4,a		;7ed3   ; disparo?
	jp nz,dispara_de_pie		;7ed5   ; si: tira el arma
	bit 1,a		;7ed8   ; abajo?
	jp nz,heroe_agachado		;7eda   ; si: agachado, y puede disparar
	bit 0,a		;7edd   ; arriba?
	jp nz,heroe_salta		;7edf   ; si: coge impulso y sube
	bit 3,a		;7ee2   ; derecha?
	jp nz,anda_a_la_derecha		;7ee4   ; si: mira hacia alli
	bit 2,a		;7ee7   ; izquierda?
	jp nz,anda_a_la_izquierda		;7ee9   ; si: mira hacia alli
heroe_quieto:		; Se queda quieto, y cae si no hay suelo
	xor a			;7eec   ; A a cero, para lo que avanza al saltar: 0 parado, 3 andando
	ld (091ech),a		;7eed   ; guarda lo que avanza al saltar: 0 parado, 3 andando
	bit 6,(ix+001h)		;7ef0   ; pisa suelo?
	jp z,heroe_cae		;7ef4   ; no: hasta el suelo
	ld c,001h		;7ef7   ; 1, para postura
	bit 2,(ix+001h)		;7ef9   ; mira a la izquierda?
	jr z,heroe_quieto_1		;7efd   ; no: adelante, a 0x7F01: postura
	ld c,005h		;7eff   ; 5, para postura
heroe_quieto_1:
	ld (ix+004h),c		;7f01   ; guarda postura
	ret			;7f04   ; fin de heroe_quieto
anda_a_la_derecha:		; Mira hacia alli
	res 2,(ix+001h)		;7f05   ; quita la marca: mira a la izquierda
	jr anda		;7f09   ; hasta el borde, con sus pasos
anda_a_la_izquierda:		; Mira hacia alli
	set 2,(ix+001h)		;7f0b   ; pone la marca: mira a la izquierda
	jr anda		;7f0f   ; hasta el borde, con sus pasos
anda:		; Hasta el borde, con sus pasos
	ld a,003h		;7f11   ; 3, para lo que avanza al saltar: 0 parado, 3 andando
	ld (091ech),a		;7f13   ; guarda lo que avanza al saltar: 0 parado, 3 andando
	ld iy,054eah		;7f16   ; cuanto dura cada postura, y de cual a cual, mirando a cada lado
	call anda_hasta_el_borde		;7f1a   ; Y cae si se acaba el suelo
	bit 0,(ix+004h)		;7f1d   ; mira el bit 0: postura
	ret z			;7f21   ; sale de anda si es cero: Y cae si se acaba el suelo
	ld hl,087b5h		;7f22   ; un paso del heroe
	jp pon_efecto_libre		;7f25   ; en el primer canal callado
dispara_de_pie:		; Tira el arma
	ld iy,05505h		;7f28   ; cuanto dura cada postura, y de cual a cual, mirando a cada lado
tira_el_arma:		; Si queda hueco para otra
	push iy		;7f2c   ; guarda IY mientras llama a pon_el_arma
	call pon_el_arma		;7f2e   ; de la clase que tenga
	pop iy		;7f31   ; IY otra vez: solo la postura
	ret c			;7f33   ; sale de tira_el_arma si hay acarreo: de la clase que tenga
	call anima_quieto		;7f34   ; solo la postura
	or a			;7f37   ; sin acarreo; Z si A es cero
	ret			;7f38   ; fin de tira_el_arma
pon_el_arma:		; De la clase que tenga
	ld a,(091eeh)		;7f39   ; el arma del heroe
	or a			;7f3c   ; el arma del heroe: es cero?
	jr z,pon_el_arma_2		;7f3d   ; si: adelante, a 0x7F72
	ld hl,0550fh		;7f3f   ; lo que suelta
	bit 2,(ix+001h)		;7f42   ; mira a la izquierda?
	jr z,pon_el_arma_1		;7f46   ; no: adelante, a 0x7F4B: las fichas de las armas que vuelan
	ld hl,05515h		;7f48   ; lo que suelta
pon_el_arma_1:
	ld b,004h		;7f4b   ; cuantas fichas hay: 4
	ld iy,0914eh		;7f4d   ; las fichas de las armas que vuelan
	call suelta_algo		;7f51   ; crea una ficha en un hueco de los que hay desde IY
	ret c			;7f54   ; sale de pon_el_arma si suelta_algo vuelve con C
	ld a,(ix+001h)		;7f55   ; marcas de lado
	ld (iy+001h),a		;7f58   ; guarda marcas de lado
	set 1,(iy+000h)		;7f5b   ; pone la marca: no se guarda al salir
	ld (09023h),iy		;7f5f   ; guarda el arma que acaba de salir
	ld a,(091eeh)		;7f63   ; el arma del heroe
	dec a			;7f66   ; el arma del heroe - 1
	ld (iy+002h),a		;7f67   ; guarda estado
	ld hl,087c6h		;7f6a   ; al lanzar el arma
	call pon_efecto_libre		;7f6d   ; en el primer canal callado
	or a			;7f70   ; sin acarreo; Z si A es cero
	ret			;7f71   ; fin de pon_el_arma
pon_el_arma_2:
	scf			;7f72   ; acarreo: pon_el_arma dice que no
	ret			;7f73   ; sale con acarreo de pon_el_arma
heroe_agachado:		; Agachado, y puede disparar
	ld (ix+002h),001h		;7f74   ; estado: 1
	ld iy,054f5h		;7f78   ; cuanto dura cada postura, y de cual a cual, mirando a cada lado
	call anima_quieto		;7f7c   ; solo la postura
	call gira		;7f7f   ; segun el mando
	bit 4,a		;7f82   ; bit 4 de las teclas?
	jr nz,heroe_agachado_1		;7f84   ; si: adelante, a 0x7F8E: cuanto dura cada postura
	bit 1,a		;7f86   ; bit 1 de las teclas?
	ret nz			;7f88   ; sale de heroe_agachado si no es cero
	ld (ix+002h),000h		;7f89   ; estado, a cero
	ret			;7f8d   ; fin de heroe_agachado
heroe_agachado_1:
	ld iy,0550ah		;7f8e   ; cuanto dura cada postura, y de cual a cual, mirando a cada lado
	call tira_el_arma		;7f92   ; si queda hueco para otra
	ret c			;7f95   ; sale de heroe_agachado si tira_el_arma vuelve con C
	ld iy,(09023h)		;7f96   ; el arma que acaba de salir
	ld (iy+00ch),000h		;7f9a   ; velocidad en Y, a cero
	ld (iy+016h),0ffh		;7f9e   ; la cadena de la que cuelga: 0xFF
	ld l,(iy+007h)		;7fa2   ; Y
	ld h,(iy+008h)		;7fa5   ; Y, byte alto
	ld de,00008h		;7fa8   ; 8: para sumarlo
	add hl,de			;7fab   ; HL + 8: para sumarlo
	ld (iy+007h),l		;7fac   ; guarda Y
	ld (iy+008h),h		;7faf   ; guarda Y, byte alto
	ret			;7fb2   ; fin de heroe_agachado
gira:		; Segun el mando
	ld a,(08c63h)		;7fb3   ; las teclas de ahora
	bit 3,a		;7fb6   ; derecha?
	jr z,gira_1		;7fb8   ; no: adelante, a 0x7FBF: pone la marca: mira a la izquierda
	res 2,(ix+001h)		;7fba   ; quita la marca: mira a la izquierda
	ret			;7fbe   ; fin de gira
gira_1:
	bit 2,a		;7fbf   ; izquierda?
	ret z			;7fc1   ; sale de gira si es cero
	set 2,(ix+001h)		;7fc2   ; pone la marca: mira a la izquierda
	ret			;7fc6   ; fin de gira
heroe_salta:		; Coge impulso y sube
	ld iy,054f5h		;7fc7   ; cuanto dura cada postura, y de cual a cual, mirando a cada lado
	bit 7,(ix+016h)		;7fcb   ; mira el bit 7: la cadena de la que cuelga
	jr nz,heroe_salta_1		;7fcf   ; no: adelante, a 0x7FDD: las posturas del salto y lo que avanza
	ld (ix+002h),002h		;7fd1   ; estado: 2
	call anima_quieto		;7fd5   ; solo la postura
	set 7,(ix+016h)		;7fd8   ; pone el bit 7: la cadena de la que cuelga
	ret			;7fdc   ; fin de heroe_salta
heroe_salta_1:
	ld iy,054fah		;7fdd   ; las posturas del salto y lo que avanza
	ld (iy+00ah),010h		;7fe1   ; X, byte alto: 0x10
	ld a,(091ech)		;7fe5   ; lo que avanza al saltar: 0 parado, 3 andando
	or a			;7fe8   ; lo que avanza al saltar: 0 parado, 3 andando: es cero?
	jr nz,heroe_salta_2		;7fe9   ; no: adelante, a 0x7FEF: sube por su curva y cae al suelo
	ld (iy+00ah),000h		;7feb   ; X, byte alto, a cero
heroe_salta_2:
	ld c,003h		;7fef   ; lo que dura la subida: 3
	call salta_con_curva		;7ff1   ; sube por su curva y cae al suelo
	jr nc,dispara_en_el_aire		;7ff4   ; no: lo mismo que de pie
	res 7,(ix+016h)		;7ff6   ; quita el bit 7: la cadena de la que cuelga
heroe_salta_3:
	ld a,(054f6h)		;7ffa   ; lo que sube el heroe
	bit 2,(ix+001h)		;7ffd   ; mira a la izquierda?
	jr z,heroe_salta_4		;8001   ; no: adelante, a 0x8006: postura
	ld a,(054f8h)		;8003   ; lo que sube el heroe corriendo
heroe_salta_4:
	ld (ix+004h),a		;8006   ; guarda postura
	ld (ix+002h),000h		;8009   ; estado, a cero
	ret			;800d   ; fin de heroe_salta
dispara_en_el_aire:		; Lo mismo que de pie
	ld a,(08c63h)		;800e   ; las teclas de ahora
	bit 4,a		;8011   ; disparo?
	jp nz,dispara_de_pie		;8013   ; si: tira el arma
	ret			;8016   ; fin de dispara_en_el_aire
heroe_cae:		; Hasta el suelo
	ld (ix+002h),003h		;8017   ; estado: 3
	ld iy,054eah		;801b   ; cuanto dura cada postura, y de cual a cual, mirando a cada lado
	call anda_hasta_el_borde		;801f   ; Y cae si se acaba el suelo
	bit 6,(ix+001h)		;8022   ; pisa suelo?
	jr nz,heroe_salta_3		;8026   ; si: atras, a 0x7FFA: lo que sube el heroe
	ret			;8028   ; fin de heroe_cae

; ----------------------------------------------------------------------
; DATOS obstaculos_8029: Que lista toca, cada 1024 puntos del nivel
;   0x8029..0x803d  (20 bytes)
DATA_obstaculos_8029:
	defb 03dh,080h,046h,080h,053h,080h,05ch,080h,061h,080h,062h,080h,063h,080h,064h,080h	; 8029  =.F.S.\.a.b.c.d.
	defb 065h,080h,066h,080h	; 8039

; ----------------------------------------------------------------------
; DATOS lista_803D: Los obstaculos de ese trozo: 4
;   0x803d..0x8046  (9 bytes)
DATA_lista_803D:
	defb 004h,067h,080h,070h,080h,079h,080h,0c1h,080h	; 803d  .g.p.y...

; ----------------------------------------------------------------------
; DATOS lista_8046: Los obstaculos de ese trozo: 6
;   0x8046..0x8053  (13 bytes)
DATA_lista_8046:
	defb 006h,079h,080h,082h,080h,08bh,080h,0b8h,080h,0c1h,080h,0cah,080h	; 8046  .y...........

; ----------------------------------------------------------------------
; DATOS lista_8053: Los obstaculos de ese trozo: 4
;   0x8053..0x805c  (9 bytes)
DATA_lista_8053:
	defb 004h,094h,080h,09dh,080h,0a6h,080h,0b8h,080h	; 8053  .........

; ----------------------------------------------------------------------
; DATOS lista_805C: Los obstaculos de ese trozo: 2
;   0x805c..0x8061  (5 bytes)
DATA_lista_805C:
	defb 002h,0a6h,080h,0afh,080h	; 805c

; ----------------------------------------------------------------------
; DATOS lista_8061: Los obstaculos de ese trozo: 0
;   0x8061..0x8062  (1 bytes)
DATA_lista_8061:
	defb 000h	; 8061

; ----------------------------------------------------------------------
; DATOS lista_8062: Los obstaculos de ese trozo: 0
;   0x8062..0x8063  (1 bytes)
DATA_lista_8062:
	defb 000h	; 8062

; ----------------------------------------------------------------------
; DATOS lista_8063: Los obstaculos de ese trozo: 0
;   0x8063..0x8064  (1 bytes)
DATA_lista_8063:
	defb 000h	; 8063

; ----------------------------------------------------------------------
; DATOS lista_8064: Los obstaculos de ese trozo: 0
;   0x8064..0x8065  (1 bytes)
DATA_lista_8064:
	defb 000h	; 8064

; ----------------------------------------------------------------------
; DATOS lista_8065: Los obstaculos de ese trozo: 0
;   0x8065..0x8066  (1 bytes)
DATA_lista_8065:
	defb 000h	; 8065

; ----------------------------------------------------------------------
; DATOS lista_8066: Los obstaculos de ese trozo: 0
;   0x8066..0x8067  (1 bytes)
DATA_lista_8066:
	defb 000h	; 8066

; ----------------------------------------------------------------------
; DATOS obstaculo_8067: X 0 a 24, Y 0 a 280, y por que lados no estorba
;   0x8067..0x8070  (9 bytes)
DATA_obstaculo_8067:
	defb 000h,000h,018h,000h,000h,000h,018h,001h,0e0h	; 8067  .........

; ----------------------------------------------------------------------
; DATOS obstaculo_8070: X 0 a 1536, Y 272 a 288, y por que lados no estorba
;   0x8070..0x8079  (9 bytes)
DATA_obstaculo_8070:
	defb 000h,000h,000h,006h,010h,001h,020h,001h,0b0h	; 8070  ...... ..

; ----------------------------------------------------------------------
; DATOS obstaculo_8079: X 1856 a 2112, Y 192 a 232, y por que lados no estorba
;   0x8079..0x8082  (9 bytes)
DATA_obstaculo_8079:
	defb 040h,007h,040h,008h,0c0h,000h,0e8h,000h,0b0h	; 8079  @.@......

; ----------------------------------------------------------------------
; DATOS obstaculo_8082: X 2704 a 2960, Y 192 a 232, y por que lados no estorba
;   0x8082..0x808b  (9 bytes)
DATA_obstaculo_8082:
	defb 090h,00ah,090h,00bh,0c0h,000h,0e8h,000h,0b0h	; 8082  .........

; ----------------------------------------------------------------------
; DATOS obstaculo_808B: X 3088 a 4064, Y 272 a 280, y por que lados no estorba
;   0x808b..0x8094  (9 bytes)
DATA_obstaculo_808B:
	defb 010h,00ch,0e0h,00fh,010h,001h,018h,001h,0b0h	; 808b  .........

; ----------------------------------------------------------------------
; DATOS obstaculo_8094: X 4416 a 4672, Y 192 a 232, y por que lados no estorba
;   0x8094..0x809d  (9 bytes)
DATA_obstaculo_8094:
	defb 040h,011h,040h,012h,0c0h,000h,0e8h,000h,0b0h	; 8094  @.@......

; ----------------------------------------------------------------------
; DATOS obstaculo_809D: X 5520 a 5584, Y 192 a 232, y por que lados no estorba
;   0x809d..0x80a6  (9 bytes)
DATA_obstaculo_809D:
	defb 090h,015h,0d0h,015h,0c0h,000h,0e8h,000h,0b0h	; 809d  .........

; ----------------------------------------------------------------------
; DATOS obstaculo_80A6: X 5776 a 6640, Y 272 a 280, y por que lados no estorba
;   0x80a6..0x80af  (9 bytes)
DATA_obstaculo_80A6:
	defb 090h,016h,0f0h,019h,010h,001h,018h,001h,0b0h	; 80a6  .........

; ----------------------------------------------------------------------
; DATOS obstaculo_80AF: X 6608 a 6640, Y 0 a 288, y por que lados no estorba
;   0x80af..0x80b8  (9 bytes)
DATA_obstaculo_80AF:
	defb 0d0h,019h,0f0h,019h,000h,000h,020h,001h,0d0h	; 80af  ...... ..

; ----------------------------------------------------------------------
; DATOS obstaculo_80B8: X 4064 a 5776, Y 240 a 288, y por que lados no estorba
;   0x80b8..0x80c1  (9 bytes)
DATA_obstaculo_80B8:
	defb 0e0h,00fh,090h,016h,0f0h,000h,020h,001h,080h	; 80b8  ...... ..

; ----------------------------------------------------------------------
; DATOS obstaculo_80C1: X 1536 a 3088, Y 240 a 288, y por que lados no estorba
;   0x80c1..0x80ca  (9 bytes)
DATA_obstaculo_80C1:
	defb 000h,006h,010h,00ch,0f0h,000h,020h,001h,080h	; 80c1  ...... ..

; ----------------------------------------------------------------------
; DATOS obstaculo_80CA: X 2808 a 2856, Y 176 a 200, y por que lados no estorba
;   0x80ca..0x80d3  (9 bytes)
DATA_obstaculo_80CA:
	defb 0f8h,00ah,028h,00bh,0b0h,000h,0c8h,000h,070h	; 80ca  ..(.....p

; ----------------------------------------------------------------------
; DATOS cifras: Los dibujos del 0 al 9, ocho lineas cada uno
;   0x80d3..0x8123  (80 bytes)
DATA_cifras:
	defb 03ch,066h,066h,066h,066h,066h,03ch,000h,018h,038h,018h,018h,018h,018h,03ch,000h	; 80d3  <fffff<..8....<.
	defb 03ch,066h,006h,01ch,030h,060h,07eh,000h,03ch,066h,006h,00ch,006h,066h,03ch,000h	; 80e3  <f..0`~.<f...f<.
	defb 066h,066h,066h,03eh,006h,006h,006h,000h,07eh,060h,07ch,006h,006h,066h,03ch,000h	; 80f3  fff>....~`|..f<.
	defb 03ch,066h,060h,07ch,066h,066h,03ch,000h,03eh,066h,00ch,00ch,018h,018h,018h,000h	; 8103  <f`|ff<.>f......
	defb 03ch,066h,066h,03ch,066h,066h,03ch,000h,03ch,066h,066h,03eh,006h,066h,03ch,000h	; 8113  <ff<ff<.<ff>.f<.

; ----------------------------------------------------------------------
; DATOS letras: Cuatro dibujos: la S y la C de los puntos, y los dos del HI
;   del record
;   0x8123..0x8143  (32 bytes)
DATA_letras:
	defb 07ch,0e6h,0e0h,07ch,00eh,0ceh,07ch,000h,07ch,0e6h,0c0h,0c0h,0c0h,0e6h,07ch,000h	; 8123  |..|..|.|.....|.
	defb 07bh,031h,031h,03fh,031h,031h,07bh,000h,0cch,080h,09eh,08ch,08ch,08ch,0deh,000h	; 8133  {11?11{.........

; ----------------------------------------------------------------------
; DATOS h_timi_la_direccion: H.TIMI, la direccion
;   0x8143..0x8145  (2 bytes)
DATA_h_timi_la_direccion:
	defb 000h,000h	; 8143

; ======================================================================
; CODIGO 0x8145..0x81e7  (162 bytes)
; ======================================================================


la_interrupcion:		; Guarda todo y llama a la rutina 0x0038 de la BIOS
	di			;8145   ; sin interrupciones: va a usar la pila o el VDP
interrupcion:		; Guarda todo y llama a la rutina 0x0038 de la BIOS
	push ix		;8146   ; guarda IX mientras llama a llama_bios
	push iy		;8148   ; guarda IY mientras llama a llama_bios
	push hl			;814a   ; guarda HL mientras llama a llama_bios
	push bc			;814b   ; guarda BC mientras llama a llama_bios
	push de			;814c   ; guarda DE mientras llama a llama_bios
	push af			;814d   ; guarda A y banderas mientras llama a llama_bios
	exx			;814e   ; cambia al otro juego de registros
	push hl			;814f   ; guarda HL mientras llama a llama_bios
	push bc			;8150   ; guarda BC mientras llama a llama_bios
	push de			;8151   ; guarda DE mientras llama a llama_bios
	ex af,af'			;8152   ; guarda A en el otro juego: la rutina IX de la BIOS
	push af			;8153   ; guarda A y banderas mientras llama a llama_bios
	ld ix,00038h		;8154
	call llama_bios		;8158   ; la rutina IX de la BIOS
	pop af			;815b   ; A y banderas otra vez, como en 0x8153
	ex af,af'			;815c   ; recupera el A guardado
	pop de			;815d   ; DE otra vez, como en 0x8151
	pop bc			;815e   ; BC otra vez, como en 0x8150
	pop hl			;815f   ; HL otra vez, como en 0x814F
	exx			;8160   ; vuelve a los de antes
	pop af			;8161   ; A y banderas otra vez, como en 0x814D
	pop de			;8162   ; DE otra vez, como en 0x814C
	pop bc			;8163   ; BC otra vez, como en 0x814B
	pop hl			;8164   ; HL otra vez, como en 0x814A
	pop iy		;8165   ; IY otra vez, como en 0x8148
	pop ix		;8167   ; IX otra vez, como en 0x8146
	ret			;8169   ; fin de interrupcion
suelto_quita_gancho:		; Devolveria el gancho a la BIOS; nadie la llama
	di			;816a   ; sin interrupciones mientras: H.TIMI: el gancho de la interrupcion
	ld hl,08633h		;816b
	ld de,0fd9fh		;816e   ; H.TIMI: el gancho de la interrupcion
	ld bc,00005h		;8171   ; 5 bytes
	ldir		;8174   ; copia BC bytes de HL a DE en: H.TIMI: el gancho de la interrupcion
	ret			;8176   ; fin de suelto_quita_gancho
cada_cuadro:		; Cuenta el cuadro y lleva la musica
	ld a,(08c73h)		;8177   ; cuadros que han pasado
	inc a			;817a   ; cuadros que han pasado + 1
	ld (08c73h),a		;817b   ; guarda cuadros que han pasado
	call toca		;817e   ; un cuadro de musica
	jp cuenta_cuadros		;8181   ; en cada interrupcion
lee_mando:		; Teclas y palancas, a la vez
	ld hl,05353h		;8184   ; fila, tecla y mando, de tres en tres
	ld e,000h		;8187
	call lee_teclas		;8189   ; C, las teclas de la lista HL
	push bc			;818c   ; guarda BC mientras llama a lee_palancas
	call lee_palancas		;818d   ; las dos palancas y el cursor
	pop bc			;8190   ; BC otra vez: las teclas de ahora
	or c			;8191   ; la palanca, junto con C
	ld (08c63h),a		;8192   ; guarda las teclas de ahora
	ret			;8195   ; fin de lee_mando
lee_teclas:		; C, las teclas de la lista HL
	ld c,000h		;8196
	ld b,(hl)			;8198
lee_teclas_1:
	push de			;8199   ; guarda DE mientras llama a fila_del_teclado
	inc hl			;819a   ; HL al byte siguiente, que es el que toca
	ld e,(hl)			;819b   ; bit de la tecla para fila_del_teclado
	inc hl			;819c   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;819d   ; lee el byte que toca
	inc hl			;819e   ; HL al byte siguiente, para la proxima
	push bc			;819f   ; guarda BC mientras llama a fila_del_teclado
	push hl			;81a0   ; guarda HL mientras llama a fila_del_teclado
	call fila_del_teclado		;81a1   ; A, las teclas de esa fila que se miran
	pop hl			;81a4   ; HL otra vez, como en 0x81A0
	pop bc			;81a5   ; BC otra vez, como en 0x819F
	pop de			;81a6   ; DE otra vez, como en 0x8199
	jr z,lee_teclas_3		;81a7   ; si: adelante, a 0x81B0
	ld a,(hl)			;81a9   ; lee el byte que toca
	bit 7,e		;81aa   ; bit 7 de E?
	jr nz,lee_teclas_2		;81ac   ; si: adelante, a 0x81AF
	or c			;81ae
lee_teclas_2:
	ld c,a			;81af
lee_teclas_3:
	djnz lee_teclas_1		;81b0   ; repite desde 0x8199, B vueltas
	ld a,c			;81b2
	ret			;81b3   ; fin de lee_teclas
lee_palancas:		; Las dos palancas y el cursor
	ld b,003h		;81b4   ; 3 vueltas
	ld c,000h		;81b6
lee_palancas_1:
	ld a,b			;81b8   ; 3 vueltas, a A
	dec a			;81b9   ; 3 vueltas - 1
	push bc			;81ba   ; guarda BC mientras llama a llama_bios
	ld ix,000d5h		;81bb   ; GTSTCK: la palanca
	call llama_bios		;81bf   ; la rutina IX de la BIOS
	pop bc			;81c2   ; BC otra vez: los bits de una direccion de la palanca
	or a			;81c3   ; sin acarreo
	call nz,suma_direccion		;81c4   ; los bits de una direccion de la palanca
	ld a,b			;81c7
	dec a			;81c8
	push bc			;81c9   ; guarda BC mientras llama a llama_bios
	ld ix,000d8h		;81ca   ; GTTRIG: el disparo
	call llama_bios		;81ce   ; la rutina IX de la BIOS
	pop bc			;81d1   ; BC otra vez, como en 0x81C9
	or a			;81d2   ; A es cero?
	jr z,lee_palancas_2		;81d3   ; si: adelante, a 0x81D7
	set 4,c		;81d5   ; pone el bit 4 de C
lee_palancas_2:
	djnz lee_palancas_1		;81d7   ; repite desde 0x81B8, 3 vueltas: la rutina IX de la BIOS
	ld a,c			;81d9
	ret			;81da   ; fin de lee_palancas
suma_direccion:		; Los bits de una direccion de la palanca
	ld hl,l81e6h		;81db
	add a,l			;81de
	ld l,a			;81df
	jr nc,suma_direccion_1		;81e0   ; no: adelante, a 0x81E3
	inc h			;81e2
suma_direccion_1:
	ld a,(hl)			;81e3   ; lee el byte que toca
	or c			;81e4
	ld c,a			;81e5
L_81E6:
	ret			;81e6   ; fin de suma_direccion

; ----------------------------------------------------------------------
; DATOS direcciones: Los bits de cada direccion de la palanca
;   0x81e7..0x81ef  (8 bytes)
DATA_direcciones:
	defb 001h,009h,008h,00ah,002h,006h,004h,005h	; 81e7  ........

; ======================================================================
; CODIGO 0x81ef..0x8364  (373 bytes)
; ======================================================================


fila_del_teclado:		; A, las teclas de esa fila que se miran
	ld ix,00141h		;81ef   ; SNSMAT: una fila del teclado
	call llama_bios		;81f3   ; la rutina IX de la BIOS
	xor 0ffh		;81f6   ; A, con los bits de 0xFF del reves
	and e			;81f8
	ret			;81f9   ; fin de fila_del_teclado
calla_el_psg:		; Los catorce registros, a cero
	ld b,00eh		;81fa   ; 14 vueltas
	ld c,000h		;81fc   ; valor: 0
calla_el_psg_1:
	ld a,b			;81fe   ; 14 vueltas, a A
	dec a			;81ff   ; 14 vueltas - 1
	call al_chip		;8200   ; el registro A del PSG, con C
	djnz calla_el_psg_1		;8203   ; repite desde 0x81FE, 14 vueltas: el registro A del PSG, con C
	ld c,03fh		;8205   ; valor: 0x3F
	ld a,007h		;8207   ; registro del PSG: 7
	jr al_chip		;8209   ; el registro A del PSG, con C
al_chip:		; El registro A del PSG, con C
	out (0a0h),a		;820b   ; elige el registro del PSG
	push af			;820d   ; guarda A y banderas: hace falta para otra cosa (su valor)
	ld a,c			;820e   ; valor: 0x3F, a A
	out (0a1h),a		;820f   ; su valor
	pop af			;8211   ; A y banderas otra vez, como en 0x820D
	ret			;8212   ; fin de al_chip
llama_bios:		; La rutina IX de la BIOS
	ex af,af'			;8213   ; guarda A en el otro juego
	push af			;8214   ; guarda A y banderas mientras llama a la BIOS
	ex af,af'			;8215   ; recupera el A guardado: EXPTBL: la ranura de la BIOS
	push iy		;8216   ; guarda IY mientras llama a la BIOS
	ld iy,(0fcc0h)		;8218   ; EXPTBL: la ranura de la BIOS
	call 0001ch		;821c   ; BIOS CALSLT - Executes inter-slot call | CALSLT: llama a otra ranura
	pop iy		;821f   ; IY otra vez, como en 0x8216
	ex af,af'			;8221   ; guarda A en el otro juego
	pop af			;8222   ; A y banderas otra vez, como en 0x8214
	ex af,af'			;8223   ; recupera el A guardado
	ret			;8224   ; fin de llama_bios
a_vram:		; A en la direccion HL de la VRAM
	di			;8225   ; sin interrupciones mientras: al VDP
	push af			;8226   ; guarda A y banderas: hace falta para otra cosa (al VDP)
	ld a,l			;8227
	out (099h),a		;8228   ; al VDP
	ld a,h			;822a
	and 03fh		;822b   ; solo 14 bits de direccion
	or 040h		;822d   ; bit 6: es para escribir
	out (099h),a		;822f   ; al VDP
	ex (sp),hl			;8231   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;8232   ; tiempo muerto: el VDP no va mas deprisa
	pop af			;8233   ; A y banderas otra vez: a la VRAM
	out (098h),a		;8234   ; a la VRAM
	ei			;8236   ; vuelven las interrupciones, y con ellas la musica
	ret			;8237   ; fin de a_vram
de_vram:		; A, lo que hay en la direccion HL
	di			;8238   ; sin interrupciones mientras: al VDP
	ld a,l			;8239
	out (099h),a		;823a   ; al VDP
	ld a,h			;823c
	and 03fh		;823d   ; solo 14 bits de direccion
	out (099h),a		;823f   ; al VDP
	ex (sp),hl			;8241   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;8242   ; tiempo muerto: el VDP no va mas deprisa
	in a,(098h)		;8243   ; a la VRAM
	ei			;8245   ; vuelven las interrupciones, y con ellas la musica
	ret			;8246   ; fin de de_vram
de_vram_1:
	di			;8247   ; sin interrupciones mientras: al VDP
a_la_vram:		; BC bytes de HL a la direccion DE
	ld a,e			;8248   ; la direccion de la VRAM, byte bajo
	out (099h),a		;8249   ; al VDP
	ld a,d			;824b   ; la direccion de la VRAM, byte alto
	and 03fh		;824c   ; solo 14 bits de direccion
	or 040h		;824e   ; bit 6: es para escribir
	out (099h),a		;8250   ; al VDP
	ex (sp),hl			;8252   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;8253   ; tiempo muerto: el VDP no va mas deprisa
copia_vram_byte:		; Copia un byte
	ld a,(hl)			;8254   ; lee el byte que toca: a la VRAM
	out (098h),a		;8255   ; a la VRAM
	inc hl			;8257   ; HL al byte siguiente, para la proxima
	dec bc			;8258   ; BC, al byte de antes
	ld a,c			;8259
	or b			;825a
	jr nz,copia_vram_byte		;825b   ; no: copia un byte
	ei			;825d   ; vuelven las interrupciones, y con ellas la musica
	ret			;825e   ; fin de copia_vram_byte
copia_a_vram:		; BC bytes de HL a la VRAM
	di			;825f   ; sin interrupciones mientras: H.TIMI: el gancho de la interrupcion
	ld hl,0fd9fh		;8260   ; H.TIMI: el gancho de la interrupcion
	ld de,08633h		;8263
	ld bc,00005h		;8266   ; 5 bytes
	ldir		;8269   ; copia H.TIMI: el gancho de la interrupcion
	ld a,0c3h		;826b   ; 0xC3, para H.TIMI: el gancho de la interrupcion
	ld hl,08177h		;826d   ; la rutina: cuenta el cuadro y lleva la musica
	ld (0fd9fh),a		;8270   ; guarda H.TIMI: el gancho de la interrupcion
	ld (0fda0h),hl		;8273   ; guarda H.TIMI, la direccion
	ld hl,(00039h)		;8276
	ld (08143h),hl		;8279   ; guarda H.TIMI, la direccion
	ld hl,08145h		;827c   ; la rutina: guarda todo y llama a la rutina 0x0038 de la BIOS
	ld (00038h),a		;827f
	ld (00039h),hl		;8282
	ei			;8285   ; vuelven las interrupciones, y con ellas la musica
	ret			;8286   ; fin de copia_a_vram
bordes_negros:		; El color del borde
	ld a,000h		;8287   ; 0, para BDRCLR: el color del borde
	ld (0f3ebh),a		;8289   ; guarda BDRCLR: el color del borde
	ld ix,00062h		;828c   ; CHGCLR: cambia los colores
	call llama_bios		;8290   ; la rutina IX de la BIOS
	ret			;8293   ; fin de bordes_negros
pon_pantalla:		; SCREEN 2, sprites de 16 y la VRAM a cero
	ld a,(0f3e0h)		;8294   ; RG1SAV: el registro 1 del VDP
	or 002h		;8297   ; RG1SAV: el registro 1 del VDP, con los bits de 2 puestos
	ld (0f3e0h),a		;8299   ; guarda RG1SAV: el registro 1 del VDP
	ld a,002h		;829c
	ld ix,0005fh		;829e   ; CHGMOD: cambia de pantalla
	call llama_bios		;82a2   ; la rutina IX de la BIOS
	ld hl,00000h		;82a5
	ld bc,01800h		;82a8
	ld a,000h		;82ab
	ld ix,00056h		;82ad   ; FILVRM: llena un trozo de VRAM
	call llama_bios		;82b1   ; la rutina IX de la BIOS
	ld hl,02000h		;82b4
	ld bc,01800h		;82b7
	ld a,0e0h		;82ba
	ld ix,00056h		;82bc   ; FILVRM: llena un trozo de VRAM
	jp llama_bios		;82c0   ; la rutina IX de la BIOS
prepara_todo:		; Variables, pantalla y marcador
	ld hl,091f7h		;82c3   ; el final de las variables
	ld de,08c63h		;82c6   ; las teclas de ahora
	call borra_de_a		;82c9   ; de DE a HL, a cero
	call pantalla_y_gancho		;82cc   ; SCREEN 2 y la interrupcion
	jp pinta_el_marcador		;82cf   ; el dibujo de abajo
pantalla_y_gancho:		; SCREEN 2 y la interrupcion
	call bordes_negros		;82d2   ; el color del borde
	call pon_pantalla		;82d5   ; SCREEN 2, sprites de 16 y la VRAM a cero
	jp copia_a_vram		;82d8   ; BC bytes de HL a la VRAM
borra_de_a:		; De DE a HL, a cero
	or a			;82db   ; sin acarreo, para restar bien
	sbc hl,de		;82dc   ; HL - DE
	ld c,l			;82de
	ld b,h			;82df
	dec bc			;82e0   ; BC, al byte de antes
	push de			;82e1   ; DE pasa a HL
	pop hl			;82e2   ; y ya esta en HL
	ld (hl),000h		;82e3
	inc de			;82e5   ; DE al byte siguiente, para la proxima
	ldir		;82e6   ; copia BC bytes de HL a DE
	ret			;82e8   ; fin de borra_de_a
pinta_el_marcador:		; El dibujo de abajo
	ld b,090h		;82e9   ; 144 vueltas
	ld c,000h		;82eb
	call sitio_del_marcador		;82ed   ; en la VRAM, puntos y colores
	ld hl,092f7h		;82f0   ; ancho, alto y colores
	ld b,(hl)			;82f3   ; B, de ancho, alto y colores
	inc hl			;82f4   ; HL al byte siguiente de ancho, alto y colores
	srl b		;82f5   ; ancho, alto y colores: entre 2
	ld c,(hl)			;82f7   ; C, de ancho, alto y colores
	inc hl			;82f8   ; HL al byte siguiente de ancho, alto y colores
	ld e,(hl)			;82f9   ; E, byte bajo de ancho, alto y colores
	inc hl			;82fa   ; HL al byte siguiente de ancho, alto y colores
	ld d,(hl)			;82fb   ; D, byte alto de ancho, alto y colores
	inc hl			;82fc   ; HL al byte siguiente de ancho, alto y colores
	push de			;82fd   ; guarda DE, que saldra en HL
	push bc			;82fe   ; guarda BC: hace falta para otra cosa (donde va el marcador, los puntos)
	ld de,(08364h)		;82ff   ; donde va el marcador, los puntos
	exx			;8303   ; cambia al otro juego de registros
	pop bc			;8304   ; BC otra vez, como en 0x82FE
	pop hl			;8305   ; HL, con lo que habia en DE
	srl c		;8306   ; entre 8: donde va el marcador, los puntos
	srl c		;8308   ; entre 8: donde va el marcador, los puntos
	srl c		;830a   ; entre 8: donde va el marcador, los puntos
	jr nz,pinta_el_marcador_1		;830c   ; no: adelante, a 0x830F: donde va el marcador, los colores
	inc c			;830e
pinta_el_marcador_1:
	ld de,(08366h)		;830f   ; donde va el marcador, los colores
	exx			;8313   ; vuelve a los de antes: A bytes a la VRAM, uno cada ocho
filas_dobles:		; Cada fila, dos veces
	push bc			;8314   ; guarda BC mientras llama a copia_salteado y linea_de_abajo
	push hl			;8315   ; guarda HL mientras llama a copia_salteado y linea_de_abajo
	push de			;8316   ; guarda DE, que saldra en HL
	call copia_salteado		;8317   ; A bytes a la VRAM, uno cada ocho
	pop hl			;831a   ; HL, con lo que habia en DE
	call linea_de_abajo		;831b   ; HL, la linea siguiente de la pantalla
	ex de,hl			;831e   ; HL pasa a DE: HL, la linea siguiente de la pantalla
	pop hl			;831f   ; HL otra vez, como en 0x8315
	pop bc			;8320   ; BC otra vez, como en 0x8314
	ld a,l			;8321
	add a,b			;8322
	ld l,a			;8323
	ld a,h			;8324
	adc a,000h		;8325   ; A + 0, con el acarreo
	ld h,a			;8327
	dec c			;8328
	jr nz,filas_dobles		;8329   ; no: cada fila, dos veces
	exx			;832b   ; cambia al otro juego de registros
	ex de,hl			;832c   ; HL pasa a DE, y al reves
filas_dobles_1:
	push bc			;832d   ; guarda BC mientras llama a ocho_colores
	push hl			;832e   ; guarda HL mientras llama a ocho_colores
filas_dobles_2:
	ld a,(de)			;832f   ; lee el byte que toca
	inc de			;8330   ; DE al byte siguiente, para la proxima
	call ocho_colores		;8331   ; ocho lineas del mismo color
	ld a,l			;8334
	add a,008h		;8335   ; A + 8
	ld l,a			;8337
	ld a,h			;8338
	adc a,000h		;8339   ; A + 0, con el acarreo
	ld h,a			;833b
	djnz filas_dobles_2		;833c   ; repite desde 0x832F, B vueltas: ocho lineas del mismo color
	pop hl			;833e   ; HL otra vez, como en 0x832E
	inc h			;833f
	pop bc			;8340   ; BC otra vez, como en 0x832D
	dec c			;8341
	jr nz,filas_dobles_1		;8342   ; no: atras, a 0x832D: ocho lineas del mismo color
	exx			;8344   ; vuelve a los de antes
	ret			;8345   ; fin de filas_dobles
copia_salteado:		; A bytes a la VRAM, uno cada ocho
	di			;8346   ; sin interrupciones mientras: al VDP
	ld a,b			;8347
	ld bc,00008h		;8348
	ex de,hl			;834b   ; HL pasa a DE, y al reves
copia_salteado_1:
	ex af,af'			;834c   ; guarda A en el otro juego: al VDP
	ld a,l			;834d
	out (099h),a		;834e   ; al VDP
	ld a,h			;8350
	and 03fh		;8351   ; solo 14 bits de direccion
	or 040h		;8353   ; bit 6: es para escribir
	out (099h),a		;8355   ; al VDP
	ex (sp),hl			;8357   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;8358   ; tiempo muerto: el VDP no va mas deprisa
	ld a,(de)			;8359   ; lee el byte que toca: a la VRAM
	out (098h),a		;835a   ; a la VRAM
	add hl,bc			;835c   ; HL + BC
	ex af,af'			;835d   ; recupera el A guardado
	inc de			;835e   ; DE al byte siguiente, para la proxima
	dec a			;835f
	jr nz,copia_salteado_1		;8360   ; no: atras, a 0x834C: al VDP
	ei			;8362   ; vuelven las interrupciones, y con ellas la musica
	ret			;8363   ; fin de copia_salteado

; ----------------------------------------------------------------------
; DATOS donde_va_el_marcador_los_puntos: Donde va el marcador, los puntos
;   0x8364..0x8366  (2 bytes)
DATA_donde_va_el_marcador_los_puntos:
	defb 0ffh,0ffh	; 8364

; ----------------------------------------------------------------------
; DATOS donde_va_el_marcador_los_colores: Donde va el marcador, los colores
;   0x8366..0x8368  (2 bytes)
DATA_donde_va_el_marcador_los_colores:
	defb 0ffh,0ffh	; 8366

; ======================================================================
; CODIGO 0x8368..0x8488  (288 bytes)
; ======================================================================


ocho_colores:		; Ocho lineas del mismo color
	di			;8368   ; sin interrupciones mientras: al VDP
	ex af,af'			;8369   ; guarda A en el otro juego: al VDP
	ld a,l			;836a
	and 0f8h		;836b   ; A: solo los bits de 0xF8
	out (099h),a		;836d   ; al VDP
	ld a,h			;836f
	and 03fh		;8370   ; solo 14 bits de direccion
	or 040h		;8372   ; bit 6: es para escribir
	out (099h),a		;8374   ; al VDP
	ex af,af'			;8376   ; recupera el A guardado: a la VRAM
	out (098h),a		;8377   ; a la VRAM
	ex (sp),hl			;8379   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;837a   ; tiempo muerto: el VDP no va mas deprisa
	out (098h),a		;837b   ; a la VRAM
	ex (sp),hl			;837d   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;837e   ; tiempo muerto: el VDP no va mas deprisa
	out (098h),a		;837f   ; a la VRAM
	ex (sp),hl			;8381   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;8382   ; tiempo muerto: el VDP no va mas deprisa
	out (098h),a		;8383   ; a la VRAM
	ex (sp),hl			;8385   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;8386   ; tiempo muerto: el VDP no va mas deprisa
	out (098h),a		;8387   ; a la VRAM
	ex (sp),hl			;8389   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;838a   ; tiempo muerto: el VDP no va mas deprisa
	out (098h),a		;838b   ; a la VRAM
	ex (sp),hl			;838d   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;838e   ; tiempo muerto: el VDP no va mas deprisa
	out (098h),a		;838f   ; a la VRAM
	ex (sp),hl			;8391   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;8392   ; tiempo muerto: el VDP no va mas deprisa
	out (098h),a		;8393   ; a la VRAM
	ei			;8395   ; vuelven las interrupciones, y con ellas la musica
	ret			;8396   ; fin de ocho_colores
sitio_del_marcador:		; En la VRAM, puntos y colores
	call dir_vram		;8397   ; DE, la direccion de B y C en la pantalla
	ld (08364h),de		;839a   ; guarda donde va el marcador, los puntos
	set 5,d		;839e   ; pone el bit 5 de direccion de la VRAM, byte alto
	ld (08366h),de		;83a0   ; guarda donde va el marcador, los colores
	ret			;83a4   ; fin de sitio_del_marcador
suelto_letra_a_vram:		; Ocho lineas de una letra a la VRAM; nadie la llama
	di			;83a5   ; sin interrupciones mientras: al VDP
	ld a,e			;83a6   ; la direccion de la VRAM, byte bajo
	out (099h),a		;83a7   ; al VDP
	ld a,d			;83a9   ; la direccion de la VRAM, byte alto
	and 03fh		;83aa   ; solo 14 bits de direccion
	or 040h		;83ac   ; bit 6: es para escribir
	out (099h),a		;83ae   ; al VDP
	ex (sp),hl			;83b0   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;83b1   ; tiempo muerto: el VDP no va mas deprisa
	ld b,008h		;83b2   ; 8 vueltas
suelto_letra_a_vram_1:
	ld a,(hl)			;83b4   ; lee el byte que toca: a la VRAM
	out (098h),a		;83b5   ; a la VRAM
	inc hl			;83b7   ; HL al byte siguiente, para la proxima
	djnz suelto_letra_a_vram_1		;83b8   ; repite desde 0x83B4, 8 vueltas: a la VRAM
	ei			;83ba   ; vuelven las interrupciones, y con ellas la musica
	ret			;83bb   ; fin de suelto_letra_a_vram
letra_en_el_cuadro:		; Ocho lineas
	ld b,008h		;83bc   ; 8 vueltas
letra_en_el_cuadro_1:
	ld a,(hl)			;83be   ; lee el byte que toca
	ld (de),a			;83bf   ; lo guarda donde apunta DE
	inc hl			;83c0   ; HL al byte siguiente, para la proxima
	ld a,020h		;83c1
	add a,e			;83c3
	ld e,a			;83c4
	djnz letra_en_el_cuadro_1		;83c5   ; repite desde 0x83BE, 8 vueltas
	ret			;83c7   ; fin de letra_en_el_cuadro
llena_rectangulo:		; De medias columnas
	push bc			;83c8   ; guarda BC mientras llama a media_columna_izquierda y media_columna_derecha
	ld e,a			;83c9
llena_rectangulo_1:
	push bc			;83ca   ; guarda BC mientras llama a media_columna_izquierda y media_columna_derecha
	push hl			;83cb   ; guarda HL mientras llama a media_columna_izquierda y media_columna_derecha
	ld a,(08cb5h)		;83cc   ; si cae en media columna
	or a			;83cf   ; si cae en media columna: es cero?
	jr nz,llena_rectangulo_2		;83d0   ; no: adelante, a 0x83D7: la otra
	call media_columna_izquierda		;83d2   ; pinta la izquierda
	jr llena_rectangulo_3		;83d5   ; adelante, a 0x83DA: HL, la linea siguiente de la pantalla
llena_rectangulo_2:
	call media_columna_derecha		;83d7   ; la otra
llena_rectangulo_3:
	pop hl			;83da   ; HL otra vez: HL, la linea siguiente de la pantalla
	call linea_de_abajo		;83db   ; HL, la linea siguiente de la pantalla
	pop bc			;83de   ; BC otra vez, como en 0x83CA
	dec c			;83df
	jr nz,llena_rectangulo_1		;83e0   ; no: atras, a 0x83CA: si cae en media columna
	pop bc			;83e2   ; BC otra vez, como en 0x83C8
	ret			;83e3   ; fin de llena_rectangulo
media_columna_izquierda:		; Pinta la izquierda
	call de_vram		;83e4   ; A, lo que hay en la direccion HL
	and 00fh		;83e7   ; lo que hay en la VRAM: solo los bits de 0x0F
	ld c,a			;83e9   ; lo que hay en la VRAM, a C
	ld a,e			;83ea   ; el byte para a_vram
	and 0f0h		;83eb   ; el byte: solo los bits de 0xF0
	or c			;83ed   ; el byte, junto con lo que hay en la VRAM
	call a_vram		;83ee   ; A en la direccion HL de la VRAM
	djnz media_columna_derecha		;83f1   ; repite desde 0x82F4, 144 vueltas
	ret			;83f3   ; fin de media_columna_izquierda
media_columna_derecha:		; La otra
	call de_vram		;83f4   ; A, lo que hay en la direccion HL
	and 0f0h		;83f7   ; lo que hay en la VRAM: solo los bits de 0xF0
	ld c,a			;83f9   ; lo que hay en la VRAM, a C
	ld a,e			;83fa   ; el byte para a_vram
	and 00fh		;83fb   ; el byte: solo los bits de 0x0F
	or c			;83fd   ; el byte, junto con lo que hay en la VRAM
	call a_vram		;83fe   ; A en la direccion HL de la VRAM
	ld a,l			;8401
	add a,008h		;8402   ; A + 8
	ld l,a			;8404
	djnz media_columna_izquierda		;8405   ; repite desde 0x83E4, B vueltas: A, lo que hay en la direccion HL
	ret			;8407   ; fin de media_columna_derecha
suelto_fila_siguiente:		; 32 mas; nadie la llama
	push bc			;8408   ; guarda BC: hace falta para otra cosa
	ld bc,00020h		;8409   ; 32: una fila del mapa mas abajo
	add hl,bc			;840c   ; HL + 32: una fila del mapa mas abajo
	pop bc			;840d   ; BC otra vez, como en 0x8408
	ret			;840e   ; fin de suelto_fila_siguiente
linea_de_abajo:		; HL, la linea siguiente de la pantalla
	inc l			;840f
	ld a,l			;8410
	and 007h		;8411   ; A: solo los bits de 7
	ret nz			;8413   ; sale de linea_de_abajo si no es cero
	dec l			;8414
	ld a,l			;8415
	and 0f8h		;8416   ; A: solo los bits de 0xF8
	ld l,a			;8418
	inc h			;8419
	ret			;841a   ; fin de linea_de_abajo
letra_o_espacio:		; Acarreo si es un espacio
	cp 020h		;841b   ; 0x20?
	scf			;841d   ; acarreo: letra_o_espacio dice que no
	ret z			;841e   ; sale de letra_o_espacio si es cero
dibujo_de_letra:		; HL, el dibujo de la letra A
	ld h,000h		;841f   ; H a cero, para multiplicar solo L
	cp 041h		;8421   ; 0x41?
	jr nc,dibujo_de_letra_2		;8423   ; no: adelante, a 0x8430
	ld bc,080d3h		;8425
	sub 030h		;8428   ; A - 0x30
dibujo_de_letra_1:
	ld l,a			;842a
	add hl,hl			;842b   ; HL x 2, y quedan 2
	add hl,hl			;842c   ; HL x 2, y quedan 1
	add hl,hl			;842d   ; HL x 2, y ya esta
	add hl,bc			;842e   ; HL + los dibujos del 0 al 9
	ret			;842f   ; fin de dibujo_de_letra
dibujo_de_letra_2:
	sub 041h		;8430   ; A - 0x41
	ld bc,08123h		;8432
	jr dibujo_de_letra_1		;8435   ; atras, a 0x842A
pinta_en_la_pantalla:		; Un dibujo de medias columnas
	ld (0843fh),a		;8437   ; lo escribe dentro de la instruccion de 0x843E
pinta_en_la_pantalla_1:
	push bc			;843a   ; guarda BC mientras llama a media_celda_1 y media_celda_2
	push hl			;843b   ; guarda HL mientras llama a media_celda_1 y media_celda_2
	push de			;843c   ; guarda DE, que saldra en HL
	ex de,hl			;843d   ; HL pasa a DE, y al reves
	ld b,000h		;843e   ; el numero se escribe aqui desde 0x8437
	ld a,(08cb5h)		;8440   ; si cae en media columna
	or a			;8443   ; si cae en media columna: es cero?
	jr nz,pinta_en_la_pantalla_2		;8444   ; no: adelante, a 0x844B: Y la otra
	call media_celda_1		;8446   ; del dibujo a la pantalla
	jr pinta_en_la_pantalla_3		;8449   ; adelante, a 0x844E: HL, la linea siguiente de la pantalla
pinta_en_la_pantalla_2:
	call media_celda_2		;844b   ; Y la otra
pinta_en_la_pantalla_3:
	pop hl			;844e   ; HL, con lo que habia en DE
	call linea_de_abajo		;844f   ; HL, la linea siguiente de la pantalla
	ex de,hl			;8452   ; HL pasa a DE: HL, la linea siguiente de la pantalla
	pop hl			;8453   ; HL otra vez, como en 0x843B
	pop bc			;8454   ; BC otra vez, como en 0x843A
	ld a,c			;8455
	add a,l			;8456
	ld l,a			;8457
	jr nc,pinta_en_la_pantalla_4		;8458   ; no: adelante, a 0x845B
	inc h			;845a
pinta_en_la_pantalla_4:
	djnz pinta_en_la_pantalla_1		;845b   ; repite desde 0x843A, B vueltas
	ret			;845d   ; fin de pinta_en_la_pantalla
media_celda_1:		; Del dibujo a la pantalla
	ld a,(de)			;845e   ; lee el byte que toca
	and 0f0h		;845f   ; A: solo los bits de 0xF0
	ld c,a			;8461
	call de_vram		;8462   ; A, lo que hay en la direccion HL
	and 00fh		;8465   ; lo que hay en la VRAM: solo los bits de 0x0F
	or c			;8467   ; lo que hay en la VRAM, junto con C
	call a_vram		;8468   ; A en la direccion HL de la VRAM
	inc de			;846b   ; DE al byte siguiente, para la proxima
	djnz media_celda_2		;846c   ; repite desde 0x836F, B vueltas: al VDP
	ret			;846e   ; fin de media_celda_1
media_celda_2:		; Y la otra
	ld a,(de)			;846f   ; lee el byte que toca
	rlca			;8470   ; A: gira a la izquierda
	rlca			;8471   ; A: gira a la izquierda
	rlca			;8472   ; A: gira a la izquierda
	rlca			;8473   ; A: gira a la izquierda
	and 00fh		;8474   ; A: solo los bits de 0x0F
	ld c,a			;8476
	call de_vram		;8477   ; A, lo que hay en la direccion HL
	and 0f0h		;847a   ; lo que hay en la VRAM: solo los bits de 0xF0
	or c			;847c   ; lo que hay en la VRAM, junto con C
	call a_vram		;847d   ; A en la direccion HL de la VRAM
	inc de			;8480   ; DE al byte siguiente, para la proxima
	ld a,l			;8481
	add a,008h		;8482   ; A + 8
	ld l,a			;8484
	djnz media_celda_1		;8485   ; repite desde 0x845E, B vueltas: A, lo que hay en la direccion HL
	ret			;8487   ; fin de media_celda_2

; ----------------------------------------------------------------------
; DATOS agua: Tres dibujos del decorado a los que se da la vuelta en cada
;   imagen
;   0x8488..0x848c  (4 bytes)
DATA_agua:
	defb 003h,01ah,01bh,01dh	; 8488

; ======================================================================
; CODIGO 0x848c..0x855b  (207 bytes)
; ======================================================================


mueve_el_agua:		; Los dibujos que cambian en cada imagen
	ld ix,08488h		;848c   ; tres dibujos del decorado a los que se da la vuelta en cada imagen
	call da_la_vuelta_a_dibujos		;8490   ; los que diga la lista
	ld hl,0334eh		;8493   ; el decorado, 21
	call rueda_un_dibujo		;8496   ; cada linea, un byte a un lado
	ld hl,033b3h		;8499   ; el decorado, 22
	call rueda_un_dibujo		;849c   ; cada linea, un byte a un lado
	ld b,00ch		;849f   ; 12 vueltas
	ld c,004h		;84a1
	ld hl,03613h		;84a3
	ld de,03622h		;84a6
	call rueda_hacia_abajo		;84a9   ; linea a linea
	ld c,004h		;84ac
	ld b,002h		;84ae   ; 2 vueltas
	ld hl,035ceh		;84b0
	ld de,035ddh		;84b3
	jr rueda_hacia_abajo		;84b6   ; linea a linea
rueda_un_dibujo:		; Cada linea, un byte a un lado
	ld c,(hl)			;84b8
	res 6,c		;84b9   ; quita el bit 6 de C
	srl c		;84bb   ; C: entre 2
	inc hl			;84bd   ; HL al byte siguiente, que es el que toca
	ld b,(hl)			;84be
	res 7,b		;84bf   ; quita el bit 7 de B
	inc hl			;84c1   ; HL al byte siguiente, para la proxima
	inc hl			;84c2   ; HL al byte siguiente, para la proxima
	inc hl			;84c3   ; HL al byte siguiente, para la proxima
rueda_un_dibujo_1:
	push bc			;84c4   ; guarda BC: el bucle lo gasta
	push hl			;84c5   ; guarda HL: el bucle lo gasta
	ld e,l			;84c6
	ld d,h			;84c7
	ld a,(hl)			;84c8   ; lee el byte que toca
	inc hl			;84c9   ; HL al byte siguiente, para la proxima
	dec c			;84ca
	ld b,000h		;84cb   ; 0 vueltas
	ldir		;84cd   ; copia BC bytes de HL a DE
	ld (de),a			;84cf   ; lo guarda donde apunta DE: 0 vueltas
	pop hl			;84d0   ; HL otra vez: 0 vueltas
	pop bc			;84d1   ; BC otra vez: 0 vueltas
	ld a,b			;84d2
	ld b,000h		;84d3   ; 0 vueltas
	add hl,bc			;84d5   ; HL + BC
	ld b,a			;84d6
	djnz rueda_un_dibujo_1		;84d7   ; repite desde 0x84C4, B vueltas
	ret			;84d9   ; fin de rueda_un_dibujo
rueda_hacia_abajo:		; Linea a linea
	push hl			;84da   ; guarda HL: el bucle lo gasta
	push bc			;84db   ; guarda BC: el bucle lo gasta
	push de			;84dc   ; guarda DE: el bucle lo gasta
	ld de,091afh		;84dd   ; cuantos hay en la lista de pintar
	ld b,000h		;84e0   ; 0 vueltas
	sla c		;84e2   ; C: x 2
	sla c		;84e4   ; C: x 2
	ldir		;84e6   ; copia BC bytes de HL a DE en: cuantos hay en la lista de pintar
	pop de			;84e8   ; DE otra vez, como en 0x84DC
	pop bc			;84e9   ; BC otra vez: 0 vueltas
	pop hl			;84ea   ; HL otra vez: 0 vueltas
	dec hl			;84eb   ; HL, al byte de antes
rueda_hacia_abajo_1:
	push bc			;84ec   ; guarda BC: hace falta para otra cosa (0 vueltas)
	ld b,000h		;84ed   ; 0 vueltas
	lddr		;84ef
	pop bc			;84f1   ; BC otra vez: cuantos hay en la lista de pintar
	djnz rueda_hacia_abajo_1		;84f2   ; repite desde 0x84EC, B vueltas: 0 vueltas
	inc hl			;84f4   ; HL al byte siguiente, para la proxima
	ex de,hl			;84f5   ; HL pasa a DE, y al reves
	ld hl,091afh		;84f6   ; cuantos hay en la lista de pintar
	sla c		;84f9   ; C: x 2
	sla c		;84fb   ; C: x 2
	ldir		;84fd   ; copia cuantos hay en la lista de pintar
	ret			;84ff   ; fin de rueda_hacia_abajo
da_la_vuelta_a_dibujos:		; Los que diga la lista
	ld b,(ix+000h)		;8500   ; que dibujo
	ld de,056feh		;8503   ; los del decorado
da_la_vuelta_a_dibujos_1:
	inc ix		;8506   ; IX al byte siguiente: que dibujo
	ld l,(ix+000h)		;8508   ; que dibujo
	ld h,000h		;850b   ; H a cero, para multiplicar solo L
	add hl,hl			;850d   ; x 2: que dibujo
	add hl,de			;850e   ; HL + los del decorado
	inc hl			;850f   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;8510   ; lee el byte que toca
	xor 080h		;8511   ; los del decorado, con los bits de 0x80 del reves
	ld (hl),a			;8513   ; lo guarda donde apunta HL
	djnz da_la_vuelta_a_dibujos_1		;8514   ; repite desde 0x8506, B vueltas: que dibujo
	ret			;8516   ; fin de da_la_vuelta_a_dibujos
pinta_la_energia:		; La raya, de derecha a izquierda
	ld b,0b0h		;8517   ; linea: 0xB0
	ld c,020h		;8519   ; columna: 0x20
	call dir_vram		;851b   ; DE, la direccion de B y C en la pantalla
	ex de,hl			;851e   ; HL pasa a DE: DE, la direccion de B y C en la pantalla
	ld a,00ch		;851f   ; 0x0C menos C
	ld bc,(091f1h)		;8521   ; la energia
	ld b,000h		;8525
	srl c		;8527   ; entre 4: la energia
	srl c		;8529   ; entre 4: la energia
	sub c			;852b   ; 0x0C menos C - C
	jr z,pinta_la_energia_1		;852c   ; si: adelante, a 0x8538: si cae en media columna
	ld b,a			;852e   ; ancho, en medias columnas para llena_rectangulo
	ld c,008h		;852f   ; alto: 8
	ld a,000h		;8531   ; con que: 0
	push hl			;8533   ; guarda HL mientras llama a llena_rectangulo
	call llena_rectangulo		;8534   ; de medias columnas
	pop hl			;8537   ; HL otra vez: si cae en media columna
pinta_la_energia_1:
	ld a,b			;8538
	and 001h		;8539   ; A: solo los bits de 1
	ld (08cb5h),a		;853b   ; guarda si cae en media columna
	ld a,b			;853e
	srl a		;853f   ; A: entre 2
	add a,a			;8541   ; ocho puntos por caracter
	add a,a			;8542   ; ocho puntos por caracter
	add a,a			;8543   ; ocho puntos por caracter
	ld e,a			;8544
	ld d,000h		;8545   ; D a cero: solo cuenta E
	add hl,de			;8547   ; HL + DE
	ex de,hl			;8548   ; HL pasa a DE, y al reves
	ld a,00ch		;8549   ; 0x0C menos B
	sub b			;854b   ; 0x0C menos B - B
	ret z			;854c   ; sale de pinta_la_energia si es cero
	ld c,b			;854d
	ld b,000h		;854e   ; B a cero: solo cuenta C
	ld hl,02d95h		;8550   ; 0x2D95: a lo que se suma
	add hl,bc			;8553   ; 0x2D95: a lo que se suma + BC
	ld c,00ch		;8554
	ld b,008h		;8556
pinta_la_energia_2:
	jp pinta_en_la_pantalla		;8558   ; un dibujo de medias columnas

; ----------------------------------------------------------------------
; DATOS sitio_de_cada_objeto: La X de los seis huecos del marcador
;   0x855b..0x8561  (6 bytes)
DATA_sitio_de_cada_objeto:
	defb 010h,028h,040h,0b0h,0c8h,0e0h	; 855b

; ======================================================================
; CODIGO 0x8561..0x85ff  (158 bytes)
; ======================================================================


pinta_el_objeto:		; Uno mas de los seis
	ld de,(091f2h)		;8561   ; los objetos cogidos
	ld c,000h		;8565   ; 0x70, si la suelta: 0
	call marca_quien_lo_lleva		;8567   ; apunta que la ficha que llevaba ese objeto lo suelte
	call sitio_del_objeto		;856a   ; en el marcador
	ld hl,091f2h		;856d   ; los objetos cogidos
	inc (hl)			;8570   ; los objetos cogidos + 1
	ld hl,022e3h		;8571   ; el tipo 25
	ld a,(hl)			;8574   ; lee el tipo 25
	ld c,a			;8575   ; el tipo 25, a C
	inc hl			;8576   ; HL al byte siguiente de el tipo 25
	ld b,(hl)			;8577   ; B, del tipo 25
	inc hl			;8578   ; HL al byte siguiente de el tipo 25
	jp pinta_la_energia_2		;8579   ; atras, a 0x8558: un dibujo de medias columnas
borra_los_objetos:		; Los seis huecos
	ld b,006h		;857c   ; 6 vueltas
	ld c,070h		;857e   ; 0x70, si la suelta: 0x70
borra_los_objetos_1:
	push bc			;8580   ; guarda BC mientras llama a marca_quien_lo_lleva y sitio_del_objeto
	ld e,b			;8581   ; 6 vueltas, a E
	dec e			;8582   ; 6 vueltas - 1
	call marca_quien_lo_lleva		;8583   ; apunta que la ficha que llevaba ese objeto lo suelte
	call sitio_del_objeto		;8586   ; en el marcador
	ex de,hl			;8589   ; HL pasa a DE: en el marcador
	ld a,000h		;858a   ; con que: 0
	ld b,004h		;858c   ; 4 vueltas
	ld c,010h		;858e   ; alto: 0x10
	call llena_rectangulo		;8590   ; de medias columnas
	pop bc			;8593   ; BC otra vez, como en 0x8580
	djnz borra_los_objetos_1		;8594   ; repite desde 0x8580, 6 vueltas: apunta que la ficha que llevaba ese
	ret			;8596   ; fin de borra_los_objetos
sitio_del_objeto:		; En el marcador
	ld d,000h		;8597   ; D a cero: solo cuenta E
	ld hl,0855bh		;8599   ; la X de los seis huecos del marcador
	add hl,de			;859c   ; la X de los seis huecos del marcador + DE
	ld c,(hl)			;859d   ; C, de la X de los seis huecos del marcador
	ld b,0a0h		;859e   ; 160 vueltas
	jp dir_vram		;85a0   ; DE, la direccion de B y C en la pantalla
marca_quien_lo_lleva:		; Apunta que la ficha que llevaba ese objeto lo suelte (0x70) o ya no (0)
	ld iy,053fbh		;85a3   ; las seis fichas que sueltan un objeto de los seis
	sla e		;85a7   ; x 2: las seis fichas que sueltan un objeto
	ld d,000h		;85a9   ; D a cero: solo cuenta E
	add iy,de		;85ab   ; IY + DE
	srl e		;85ad   ; E: entre 2
	ld l,(iy+000h)		;85af   ; la ficha que lleva ese objeto
	ld h,(iy+001h)		;85b2   ; la ficha, byte alto
	inc hl			;85b5   ; HL al byte siguiente de la X de los seis huecos del marcador
	ld a,(hl)			;85b6   ; lee la X de los seis huecos del marcador
	and 00fh		;85b7   ; A: solo los bits de 0x0F
	or c			;85b9
	ld (hl),a			;85ba   ; lo guarda en la X de los seis huecos del marcador
	ret			;85bb   ; fin de marca_quien_lo_lleva
pinta_el_letrero:		; Puntos y record, arriba
	ld de,08da6h		;85bc   ; los colores del cuadro
	call pon_nueve_colores		;85bf   ; los de la lista
	ld de,08dbdh		;85c2   ; los colores del cuadro, donde va el record
	call pon_nueve_colores		;85c5   ; los de la lista
	ld c,000h		;85c8
	ld iy,085ffh		;85ca   ; las dos letras de delante de los puntos
	call escribe_en_el_cuadro		;85ce   ; la cadena IY
	ld c,0b8h		;85d1   ; columna: 0xB8
	ld iy,08609h		;85d3   ; las dos letras de delante del record
escribe_en_el_cuadro:		; La cadena IY
	ld b,000h		;85d7   ; 0 vueltas
	call dir_cuadro		;85d9   ; DE, la direccion en el cuadro de B y C
escribe_en_el_cuadro_1:
	ld a,(iy+000h)		;85dc   ; la letra, o cero
	or a			;85df   ; la letra, o cero: es cero?
	ret z			;85e0   ; sale de escribe_en_el_cuadro si es cero: la letra, o cero
	call letra_o_espacio		;85e1   ; acarreo si es un espacio
	jr c,escribe_en_el_cuadro_2		;85e4   ; si: adelante, a 0x85EB
	push de			;85e6   ; guarda DE mientras llama a letra_en_el_cuadro
	call letra_en_el_cuadro		;85e7   ; ocho lineas
	pop de			;85ea   ; DE otra vez, como en 0x85E6
escribe_en_el_cuadro_2:
	inc de			;85eb   ; DE al byte siguiente, para la proxima
	inc iy		;85ec   ; IY al byte siguiente
	jr escribe_en_el_cuadro_1		;85ee   ; atras, a 0x85DC: la letra, o cero
pon_nueve_colores:		; Los de la lista
	ld hl,08613h		;85f0   ; nueve, uno por caracter
	ld b,009h		;85f3   ; 9 vueltas
pon_nueve_colores_1:
	ld a,(hl)			;85f5   ; lee nueve, uno por caracter
	or a			;85f6   ; nueve, uno por caracter: es cero?
	jr z,pon_nueve_colores_2		;85f7   ; si: adelante, a 0x85FA
	ld (de),a			;85f9   ; lo guarda donde apunta DE
pon_nueve_colores_2:
	inc de			;85fa   ; DE al byte siguiente, para la proxima
	inc hl			;85fb   ; HL al byte siguiente de nueve, uno por caracter
	djnz pon_nueve_colores_1		;85fc   ; repite desde 0x85F5, 9 vueltas
	ret			;85fe   ; fin de pon_nueve_colores

; ----------------------------------------------------------------------
; DATOS letrero_puntos: Las dos letras de delante de los puntos
;   0x85ff..0x8602  (3 bytes)
DATA_letrero_puntos:
	defb 041h,042h,020h	; 85ff

; ----------------------------------------------------------------------
; DATOS las_cifras_de_los_puntos: Las cifras de los puntos
;   0x8602..0x8609  (7 bytes)
DATA_las_cifras_de_los_puntos:
	defb 030h,030h,030h,030h,030h,030h,000h	; 8602

; ----------------------------------------------------------------------
; DATOS letrero_record: Las dos letras de delante del record
;   0x8609..0x860c  (3 bytes)
DATA_letrero_record:
	defb 043h,044h,020h	; 8609

; ----------------------------------------------------------------------
; DATOS las_cifras_del_record: Las cifras del record
;   0x860c..0x8613  (7 bytes)
DATA_las_cifras_del_record:
	defb 030h,030h,030h,030h,030h,030h,000h	; 860c

; ----------------------------------------------------------------------
; DATOS colores_del_letrero: Nueve, uno por caracter
;   0x8613..0x861c  (9 bytes)
DATA_colores_del_letrero:
	defb 060h,060h,000h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h	; 8613  ``.......

; ======================================================================
; CODIGO 0x861c..0x8639  (29 bytes)
; ======================================================================


cuenta_cuadros:		; En cada interrupcion
	ld a,(091eah)		;861c   ; cuadros de este segundo
	inc a			;861f   ; cuadros de este segundo + 1
	ld (091eah),a		;8620   ; guarda cuadros de este segundo
	cp 032h		;8623   ; cuadros de este segundo: 0x32?
	ret nz			;8625   ; sale de cuenta_cuadros si no es igual
	xor a			;8626   ; A a cero, para cuadros de este segundo
	ld (091eah),a		;8627   ; guarda cuadros de este segundo
	ld a,(091ebh)		;862a   ; segundos que faltan
	or a			;862d   ; segundos que faltan: es cero?
	ret z			;862e   ; sale de cuenta_cuadros si es cero: segundos que faltan
	dec a			;862f   ; segundos que faltan - 1
	ld (091ebh),a		;8630   ; guarda segundos que faltan
	rst 38h			;8633
	rst 38h			;8634
	rst 38h			;8635
	rst 38h			;8636
	rst 38h			;8637
	ret			;8638   ; fin de cuenta_cuadros

; ----------------------------------------------------------------------
; DATOS musica_voz_1: La musica, canal A
;   0x8639..0x86d0  (151 bytes)
DATA_musica_voz_1:
	defb 086h,00dh,090h,001h,07ah,087h,098h,002h,08eh,001h,078h,087h,000h,0beh,006h,000h	; 8639  ....z.....x.....
	defb 000h,0eeh,006h,000h,000h,0beh,006h,000h,08eh,003h,078h,087h,000h,0beh,012h,000h	; 8649  ..........x.....
	defb 08eh,001h,078h,087h,000h,0eeh,006h,000h,001h,01ch,006h,000h,000h,0eeh,006h,000h	; 8659  ..x.............
	defb 08eh,003h,078h,087h,000h,0eeh,012h,000h,000h,0d4h,00ch,000h,000h,0beh,006h,000h	; 8669  ..x.............
	defb 000h,0b2h,006h,000h,000h,0beh,00ch,000h,000h,0d4h,01eh,000h,000h,08eh,006h,000h	; 8679  ................
	defb 000h,0a0h,012h,000h,000h,0a0h,006h,000h,000h,0beh,006h,000h,000h,0b2h,006h,000h	; 8689  ................
	defb 000h,0a0h,012h,000h,000h,0eeh,00ch,000h,000h,0d4h,006h,000h,000h,0beh,006h,000h	; 8699  ................
	defb 000h,0a8h,006h,000h,000h,096h,006h,000h,000h,0a8h,006h,000h,000h,096h,006h,000h	; 86a9  ................
	defb 000h,08eh,006h,000h,098h,002h,000h,096h,006h,000h,000h,08eh,006h,000h,000h,07eh	; 86b9  ...............~
	defb 006h,000h,09ah,09ah,092h,039h,086h	; 86c9

; ----------------------------------------------------------------------
; DATOS musica_voz_2: La musica, canal C
;   0x86d0..0x8742  (114 bytes)
DATA_musica_voz_2:
	defb 086h,00eh,090h,001h,07ah,087h,08eh,002h,078h,087h,098h,002h,004h,070h,00ch,000h	; 86d0  ....z...x....p..
	defb 005h,0ech,006h,000h,004h,070h,012h,000h,004h,070h,00ch,000h,003h,0f4h,00ch,000h	; 86e0  .....p...p......
	defb 003h,0bch,00ch,000h,003h,054h,00ch,000h,004h,070h,006h,000h,003h,054h,012h,000h	; 86f0  .....T...p...T..
	defb 002h,0cch,00ch,000h,002h,0f6h,00ch,000h,003h,054h,00ch,000h,003h,0bch,00ch,000h	; 8700  .........T......
	defb 004h,0fch,006h,000h,003h,0bch,012h,000h,003h,0bch,00ch,000h,003h,054h,00ch,000h	; 8710  .............T..
	defb 003h,024h,00ch,000h,098h,002h,098h,002h,002h,0f6h,006h,000h,09ah,003h,0f4h,006h	; 8720  .$..............
	defb 000h,09ah,005h,0ech,00ch,000h,005h,048h,00ch,000h,004h,0b4h,00ch,000h,09ah,092h	; 8730  .......H........
	defb 0d2h,086h	; 8740

; ----------------------------------------------------------------------
; DATOS musica_voz_3: La musica, canal B
;   0x8742..0x877d  (59 bytes)
DATA_musica_voz_3:
	defb 086h,00fh,082h,056h,087h,092h,044h,087h,098h,004h,004h,070h,00ch,000h,004h,070h	; 8742  ...V..D....p...p
	defb 006h,000h,09ah,094h,08eh,001h,07bh,087h,088h,098h,002h,08ch,00fh,000h,000h,006h	; 8752  ......{.........
	defb 000h,08ch,000h,098h,002h,000h,000h,006h,000h,09ah,09ah,08ch,00fh,098h,003h,000h	; 8762  ................
	defb 000h,00ch,000h,09ah,08ah,094h,0ffh,080h,080h,0feh,080h	; 8772  ...........

; ----------------------------------------------------------------------
; DATOS sonido_explosion: El reloj de arena: limpia la pantalla
;   0x877d..0x87a6  (41 bytes)
DATA_sonido_explosion:
	defb 086h,00fh,08ch,000h,088h,000h,000h,006h,000h,08ch,005h,000h,000h,006h,000h,08ch	; 877d  ................
	defb 00ah,000h,000h,006h,000h,08ch,00fh,000h,000h,006h,000h,08ch,014h,000h,000h,006h	; 878d  ................
	defb 000h,08ch,019h,000h,000h,006h,000h,08ah,080h	; 879d  .........

; ----------------------------------------------------------------------
; DATOS sonido_humo: Al deshacerse alguien
;   0x87a6..0x87b1  (11 bytes)
DATA_sonido_humo:
	defb 086h,00ch,08ah,090h,001h,0b2h,087h,000h,048h,019h,000h	; 87a6  ........H..

; ----------------------------------------------------------------------
; DATOS partitura_vacia: Apaga el volumen y acaba
;   0x87b1..0x87b5  (4 bytes)
DATA_partitura_vacia:
	defb 080h,014h,0f6h,080h	; 87b1

; ----------------------------------------------------------------------
; DATOS sonido_paso: Un paso del heroe
;   0x87b5..0x87c6  (17 bytes)
DATA_sonido_paso:
	defb 086h,00ch,08ch,00fh,08eh,001h,0c4h,087h,088h,000h,000h,004h,000h,08ah,080h,0fah	; 87b5  ................
	defb 080h	; 87c5

; ----------------------------------------------------------------------
; DATOS sonido_arma: Al lanzar el arma
;   0x87c6..0x87f5  (47 bytes)
DATA_sonido_arma:
	defb 086h,00fh,08ch,01eh,088h,000h,000h,001h,000h,08ch,019h,000h,000h,001h,000h,08ch	; 87c6  ................
	defb 014h,000h,000h,001h,000h,08ch,00fh,000h,000h,001h,000h,08ch,00ah,000h,000h,001h	; 87d6  ................
	defb 000h,08ch,005h,000h,000h,001h,000h,08ch,000h,000h,000h,001h,000h,08ah,080h	; 87e6  ...............

; ----------------------------------------------------------------------
; DATOS sonido_golpe: Al dar, o al recibir
;   0x87f5..0x8803  (14 bytes)
DATA_sonido_golpe:
	defb 086h,00fh,08ah,090h,001h,001h,088h,000h,0eeh,00ah,000h,080h,0e5h,080h	; 87f5  ..............

; ----------------------------------------------------------------------
; DATOS sonido_coger_1: Al coger algo
;   0x8803..0x880f  (12 bytes)
DATA_sonido_coger_1:
	defb 086h,00fh,08ah,090h,002h,01bh,088h,000h,08eh,032h,000h,080h	; 8803  .........2..

; ----------------------------------------------------------------------
; DATOS sonido_coger_2: Al coger algo, la otra voz
;   0x880f..0x881f  (16 bytes)
DATA_sonido_coger_2:
	defb 086h,00fh,08ah,090h,002h,01dh,088h,001h,0deh,032h,000h,080h,0fah,080h,0f4h,080h	; 880f  .........2......

; ----------------------------------------------------------------------
; DATOS peligro_voz_1: Cuando sale alguien, canal A
;   0x881f..0x882f  (16 bytes)
DATA_peligro_voz_1:
	defb 086h,00fh,08ah,08eh,001h,061h,088h,090h,002h,04fh,088h,000h,08eh,019h,000h,080h	; 881f  .....a...O......

; ----------------------------------------------------------------------
; DATOS peligro_voz_2: Cuando sale alguien, canal B
;   0x882f..0x883f  (16 bytes)
DATA_peligro_voz_2:
	defb 086h,00fh,08ah,08eh,001h,061h,088h,090h,002h,055h,088h,000h,050h,019h,000h,080h	; 882f  .....a...U..P...

; ----------------------------------------------------------------------
; DATOS peligro_voz_3: Cuando sale alguien, canal C
;   0x883f..0x8863  (36 bytes)
DATA_peligro_voz_3:
	defb 086h,00fh,08ah,08eh,001h,061h,088h,090h,002h,05bh,088h,001h,066h,019h,000h,080h	; 883f  .....a...[..f...
	defb 01eh,0efh,023h,0ebh,028h,080h,0fbh,007h,0f7h,00bh,0f3h,080h,0f4h,0f1h,0ech,0e2h	; 884f  ..#.(...........
	defb 0d3h,080h,0ffh,080h	; 885f

; ----------------------------------------------------------------------
; DATOS ordenes_de_musica: Las quince rutinas
;   0x8863..0x8881  (30 bytes)
DATA_ordenes_de_musica:
	defb 059h,08ch,0d0h,08ah,0e0h,08ah,033h,08ch,016h,08ch,03ch,08ch,02ch,08bh,037h,08bh	; 8863  Y.....3...<.,.7.
	defb 04ah,08bh,05dh,08bh,07fh,08bh,0a4h,08bh,0dbh,08bh,0e8h,08bh,069h,08bh	; 8873  J.].........i.

; ----------------------------------------------------------------------
; DATOS envolvente_vacia: 0x80: no hace nada
;   0x8881..0x8882  (1 bytes)
DATA_envolvente_vacia:
	defb 080h	; 8881

; ======================================================================
; CODIGO 0x8882..0x8c63  (993 bytes)
; ======================================================================


pon_musica:		; HL, DE y BC, las tres partituras
	di			;8882   ; sin interrupciones mientras: el canal A de la musica
	push hl			;8883   ; guarda HL: el bucle lo gasta
	push de			;8884   ; guarda DE: el bucle lo gasta
	push bc			;8885   ; guarda BC: el bucle lo gasta
	ld hl,08cbeh		;8886   ; el canal A de la musica
	ld (hl),000h		;8889   ; 0, en el canal A de la musica
	ld de,08cbfh		;888b   ; el canal A, desde el segundo byte
	ld bc,0004eh		;888e   ; 78 bytes
	ldir		;8891   ; copia el canal A de la musica en: el canal A, desde el segundo byte
	ld a,038h		;8893   ; en que canal: 0x38
	ld (08d0dh),a		;8895   ; guarda la mezcla del PSG
	pop bc			;8898   ; BC otra vez, como en 0x8885
	pop de			;8899   ; DE otra vez: la partitura HL en el canal A
	pop hl			;889a   ; HL otra vez: la partitura HL en el canal A
	xor a			;889b   ; A a cero, para la partitura HL en el canal A
	push af			;889c   ; guarda A y banderas mientras llama a pon_canal
	call pon_canal		;889d   ; la partitura HL en el canal A
	pop af			;88a0   ; A y banderas otra vez, como en 0x889C
	push bc			;88a1   ; BC pasa a BC
	pop bc			;88a2   ; y ya esta en BC
	push de			;88a3   ; DE pasa a HL
	pop hl			;88a4   ; y ya esta en HL
	ld a,001h		;88a5   ; en que canal: 1
	push af			;88a7   ; guarda A y banderas mientras llama a pon_canal
	call pon_canal		;88a8   ; la partitura HL en el canal A
	pop af			;88ab   ; A y banderas otra vez, como en 0x88A7
	push bc			;88ac   ; BC pasa a HL
	pop hl			;88ad   ; y ya esta en HL
	ld a,002h		;88ae   ; en que canal: 2
	push af			;88b0   ; guarda A y banderas mientras llama a pon_canal
	call pon_canal		;88b1   ; la partitura HL en el canal A
	pop af			;88b4   ; A y banderas otra vez, como en 0x88B0
	ei			;88b5   ; vuelven las interrupciones, y con ellas la musica
	ret			;88b6   ; fin de pon_musica
pon_efecto_libre:		; En el primer canal callado
	xor a			;88b7   ; A a cero, para Z si el canal A calla
	call esta_libre		;88b8   ; Z si el canal A calla
	jp z,pon_canal		;88bb   ; si: la partitura HL en el canal A
	inc a			;88be
	call esta_libre		;88bf   ; Z si el canal A calla
	jp z,pon_canal		;88c2   ; si: la partitura HL en el canal A
	inc a			;88c5
	call esta_libre		;88c6   ; Z si el canal A calla
	jp z,pon_canal		;88c9   ; si: la partitura HL en el canal A
	ret			;88cc   ; fin de pon_efecto_libre
esta_libre:		; Z si el canal A calla
	ld c,a			;88cd
	or a			;88ce   ; A es cero?
	jr z,esta_libre_2		;88cf   ; si: adelante, a 0x88E2: el canal A de la musica
	dec a			;88d1
	jr z,esta_libre_1		;88d2   ; si: adelante, a 0x88DB: el canal B de la musica
	ld a,(08cf2h)		;88d4   ; el canal C de la musica
	bit 7,a		;88d7   ; bit 7 del canal C de la musica?
	ld a,c			;88d9
	ret			;88da   ; fin de esta_libre
esta_libre_1:
	ld a,(08cd8h)		;88db   ; el canal B de la musica
	bit 7,a		;88de   ; bit 7 del canal B de la musica?
	ld a,c			;88e0
	ret			;88e1   ; fin de esta_libre
esta_libre_2:
	ld a,(08cbeh)		;88e2   ; el canal A de la musica
	bit 7,a		;88e5   ; bit 7 del canal A de la musica?
	ld a,c			;88e7
	ret			;88e8   ; fin de esta_libre
pon_canal:		; La partitura HL en el canal A
	push af			;88e9   ; guarda A y banderas: hace falta para otra cosa (el canal A de la musica)
prepara_canal:		; Pone el guion HL en el canal A: envolventes vacias, pila, en marcha
	push ix		;88ea   ; guarda IX: hace falta para otra cosa (el canal A de la musica)
	push de			;88ec   ; guarda DE: hace falta para otra cosa (el canal A de la musica)
	or a			;88ed   ; A es cero?
	jr nz,prepara_canal_1		;88ee   ; no: adelante, a 0x88F9: el canal B de la musica
	ld ix,08cbeh		;88f0   ; el canal A de la musica
	ld de,08d0fh		;88f4   ; la pila del canal A
	jr prepara_canal_3		;88f7   ; adelante, a 0x890C: la partitura
prepara_canal_1:
	dec a			;88f9
	jr nz,prepara_canal_2		;88fa   ; no: adelante, a 0x8905: el canal C de la musica
	ld ix,08cd8h		;88fc   ; el canal B de la musica
	ld de,08d23h		;8900   ; la pila del canal B
	jr prepara_canal_3		;8903   ; adelante, a 0x890C: la partitura
prepara_canal_2:
	ld ix,08cf2h		;8905   ; el canal C de la musica
	ld de,08d37h		;8909   ; la pila del canal C
prepara_canal_3:
	ld (ix+011h),l		;890c   ; guarda la partitura
	ld (ix+012h),h		;890f   ; guarda la partitura, byte alto
	ld hl,08881h		;8912   ; 0x80
	ld (ix+005h),l		;8915   ; guarda envolvente de volumen
	ld (ix+006h),h		;8918   ; guarda envolvente de volumen, byte alto
	ld (ix+00bh),l		;891b   ; guarda envolvente de tono
	ld (ix+00ch),h		;891e   ; guarda envolvente de tono, byte alto
	ld (ix+013h),e		;8921   ; guarda su pila
	ld (ix+017h),e		;8924   ; guarda fondo de su pila
	ld (ix+014h),d		;8927   ; guarda su pila, byte alto
	ld (ix+018h),d		;892a   ; guarda fondo de su pila, byte alto
	xor a			;892d   ; A a cero, para marcas del canal
	set 7,a		;892e   ; pone el bit 7 de A
	ld (ix+000h),a		;8930   ; guarda marcas del canal
	xor a			;8933   ; A a cero, para cuadros de esta nota
	ld (ix+003h),a		;8934   ; guarda cuadros de esta nota
	ld (ix+004h),a		;8937   ; guarda cuadros de la nota, byte alto
	pop de			;893a   ; DE otra vez, como en 0x88EC
	pop ix		;893b   ; IX otra vez, como en 0x88EA
	pop af			;893d   ; A y banderas otra vez, como en 0x88E9
	ret			;893e   ; fin de prepara_canal
toca:		; Un cuadro de musica: los tres canales, y al PSG
	push ix		;893f   ; guarda IX mientras llama a lleva_canal y al_psg
	ld ix,08cbeh		;8941   ; el canal A de la musica
	ld a,001h		;8945
	call lleva_canal		;8947   ; un canal
	ld ix,08cd8h		;894a   ; el canal B de la musica
	ld a,002h		;894e
	call lleva_canal		;8950   ; un canal
	ld ix,08cf2h		;8953   ; el canal C de la musica
	ld a,003h		;8957
	call lleva_canal		;8959   ; un canal
	call al_psg		;895c   ; tono, volumen y ruido, a los registros
	pop ix		;895f   ; IX otra vez, como en 0x893F
	ret			;8961   ; fin de toca
al_psg:		; Tono, volumen y ruido, a los registros
	ld ix,08cbeh		;8962   ; el canal A de la musica
	bit 6,(ix+000h)		;8966   ; en silencio?
	jr nz,al_psg_1		;896a   ; si: adelante, a 0x8984: el canal B de la musica
	ld a,00ah		;896c   ; registro del PSG: 0x0A
	ld c,(ix+015h)		;896e   ; volumen
	call al_chip		;8971   ; el registro A del PSG, con C
	ld a,004h		;8974   ; registro del PSG: 4
	ld c,(ix+001h)		;8976   ; periodo
	call al_chip		;8979   ; el registro A del PSG, con C
	ld a,005h		;897c   ; registro del PSG: 5
	ld c,(ix+002h)		;897e   ; periodo, byte alto
	call al_chip		;8981   ; el registro A del PSG, con C
al_psg_1:
	ld ix,08cd8h		;8984   ; el canal B de la musica
	bit 6,(ix+000h)		;8988   ; en silencio?
	jr nz,al_psg_2		;898c   ; si: adelante, a 0x89A6: el canal C de la musica
	ld a,009h		;898e   ; registro del PSG: 9
	ld c,(ix+015h)		;8990   ; volumen
	call al_chip		;8993   ; el registro A del PSG, con C
	ld a,002h		;8996   ; registro del PSG: 2
	ld c,(ix+001h)		;8998   ; periodo
	call al_chip		;899b   ; el registro A del PSG, con C
	ld a,003h		;899e   ; registro del PSG: 3
	ld c,(ix+002h)		;89a0   ; periodo, byte alto
	call al_chip		;89a3   ; el registro A del PSG, con C
al_psg_2:
	ld ix,08cf2h		;89a6   ; el canal C de la musica
	bit 6,(ix+000h)		;89aa   ; en silencio?
	jr nz,al_psg_3		;89ae   ; si: adelante, a 0x89C8: la mezcla del PSG
	ld a,008h		;89b0   ; registro del PSG: 8
	ld c,(ix+015h)		;89b2   ; volumen
	call al_chip		;89b5   ; el registro A del PSG, con C
	ld a,000h		;89b8   ; registro del PSG: 0
	ld c,(ix+001h)		;89ba   ; periodo
	call al_chip		;89bd   ; el registro A del PSG, con C
	ld a,001h		;89c0   ; registro del PSG: 1
	ld c,(ix+002h)		;89c2   ; periodo, byte alto
	call al_chip		;89c5   ; el registro A del PSG, con C
al_psg_3:
	ld a,(08d0dh)		;89c8   ; la mezcla del PSG
	ld c,a			;89cb   ; la mezcla del PSG, a C
	ld a,007h		;89cc   ; registro del PSG: 7
	call al_chip		;89ce   ; el registro A del PSG, con C
	ld a,(08d0ch)		;89d1   ; periodo del ruido, si ha cambiado
	bit 7,a		;89d4   ; bit 7 de periodo del ruido, si ha cambiado?
	ret z			;89d6   ; sale de al_psg si es cero: periodo del ruido, si ha cambiado
	res 7,a		;89d7   ; quita el bit 7 de periodo del ruido, si ha cambiado
	ld (08d0ch),a		;89d9   ; guarda periodo del ruido, si ha cambiado
	ld c,a			;89dc   ; periodo del ruido, si ha cambiado, a C
	ld a,006h		;89dd   ; registro del PSG: 6
	call al_chip		;89df   ; el registro A del PSG, con C
	ret			;89e2   ; fin de al_psg
lleva_canal:		; Un canal: la nota que suena, o la orden siguiente
	bit 7,(ix+000h)		;89e3   ; sonando?
	jr nz,lleva_canal_1		;89e7   ; si: adelante, a 0x89EE: que canal se esta llevando
	set 6,(ix+000h)		;89e9   ; pone la marca: en silencio
	ret			;89ed   ; fin de lleva_canal
lleva_canal_1:
	ld (08d0eh),a		;89ee   ; guarda que canal se esta llevando
	ld c,(ix+003h)		;89f1   ; cuadros de esta nota
	ld b,(ix+004h)		;89f4   ; cuadros de la nota, byte alto
	ld a,c			;89f7   ; cuadros de esta nota, a A
	or b			;89f8   ; cuadros de esta nota, junto con cuadros de la nota, byte alto
	jr z,lleva_canal_2		;89f9   ; si: adelante, a 0x8A09: partitura acabada
	dec bc			;89fb   ; BC, al byte de antes
	ld (ix+003h),c		;89fc   ; guarda cuadros de esta nota
	ld (ix+004h),b		;89ff   ; guarda cuadros de la nota, byte alto
	call mueve_volumen		;8a02   ; un paso de la envolvente de volumen
	call mueve_tono		;8a05   ; un paso de la envolvente de tono
	ret			;8a08   ; fin de lleva_canal
lleva_canal_2:
	bit 0,(ix+000h)		;8a09   ; partitura acabada?
	jr nz,lleva_canal_3		;8a0d   ; si: adelante, a 0x8A14: quita la marca: partitura acabada
	call lee_partitura		;8a0f   ; la orden o la nota siguiente
	jr lleva_canal_2		;8a12   ; atras, a 0x8A09: partitura acabada
lleva_canal_3:
	res 0,(ix+000h)		;8a14   ; quita la marca: partitura acabada
	ret			;8a18   ; fin de lleva_canal
mueve_volumen:		; Un paso de la envolvente de volumen
	bit 1,(ix+000h)		;8a19   ; envolvente de volumen acabada?
	ret nz			;8a1d   ; si: sale de mueve_volumen
	ld a,(ix+009h)		;8a1e   ; cuadros hasta el paso de volumen
	or a			;8a21   ; cuadros hasta el paso de volumen: es cero?
	jr z,mueve_volumen_1		;8a22   ; si: adelante, a 0x8A28: cada cuantos cuadros, el volumen
	dec (ix+009h)		;8a24   ; cuadros hasta el paso de volumen, uno menos
	ret			;8a27   ; fin de mueve_volumen
mueve_volumen_1:
	ld a,(ix+00ah)		;8a28   ; cada cuantos cuadros, el volumen
	ld (ix+009h),a		;8a2b   ; guarda cuadros hasta el paso de volumen
	ld l,(ix+007h)		;8a2e   ; por donde va la de volumen
	ld h,(ix+008h)		;8a31   ; por donde va, byte alto
	ld a,080h		;8a34
	cp (hl)			;8a36
	jr nz,mueve_volumen_2		;8a37   ; no: adelante, a 0x8A43: pone la marca: envolvente de volumen acabada
	ld l,(ix+005h)		;8a39   ; envolvente de volumen
	ld h,(ix+006h)		;8a3c   ; envolvente de volumen, byte alto
	cp (hl)			;8a3f
	ret z			;8a40   ; sale de mueve_volumen si es igual
	jr mueve_volumen_3		;8a41   ; adelante, a 0x8A4D: por donde va la de volumen
mueve_volumen_2:
	ld a,081h		;8a43
	cp (hl)			;8a45
	jr nz,mueve_volumen_3		;8a46   ; no: adelante, a 0x8A4D: por donde va la de volumen
	set 1,(ix+000h)		;8a48   ; pone la marca: envolvente de volumen acabada
	ret			;8a4c   ; fin de mueve_volumen
mueve_volumen_3:
	ld c,(hl)			;8a4d
	inc hl			;8a4e   ; HL al byte siguiente, para la proxima
	ld (ix+007h),l		;8a4f   ; guarda por donde va la de volumen
	ld (ix+008h),h		;8a52   ; guarda por donde va, byte alto
	ld a,(ix+015h)		;8a55   ; volumen
	add a,c			;8a58   ; volumen + C
	ld c,a			;8a59
	bit 7,a		;8a5a   ; bit 7 de A?
	jr z,mueve_volumen_4		;8a5c   ; no: adelante, a 0x8A5F: volumen
	xor a			;8a5e   ; A a cero, para volumen
mueve_volumen_4:
	ld (ix+015h),a		;8a5f   ; guarda volumen
	ret			;8a62   ; fin de mueve_volumen
mueve_tono:		; Un paso de la envolvente de tono
	bit 2,(ix+000h)		;8a63   ; envolvente de tono acabada?
	ret nz			;8a67   ; si: sale de mueve_tono
	ld a,(ix+00fh)		;8a68   ; cuadros hasta el paso de tono
	or a			;8a6b   ; cuadros hasta el paso de tono: es cero?
	jr z,mueve_tono_1		;8a6c   ; si: adelante, a 0x8A72: cada cuantos cuadros, el tono
	dec (ix+00fh)		;8a6e   ; cuadros hasta el paso de tono, uno menos
	ret			;8a71   ; fin de mueve_tono
mueve_tono_1:
	ld a,(ix+010h)		;8a72   ; cada cuantos cuadros, el tono
	ld (ix+00fh),a		;8a75   ; guarda cuadros hasta el paso de tono
	ld l,(ix+00dh)		;8a78   ; por donde va la de tono
	ld h,(ix+00eh)		;8a7b   ; por donde va, byte alto
	ld a,080h		;8a7e
	cp (hl)			;8a80
	jr nz,mueve_tono_2		;8a81   ; no: adelante, a 0x8A8D: pone la marca: envolvente de tono acabada
	ld l,(ix+00bh)		;8a83   ; envolvente de tono
	ld h,(ix+00ch)		;8a86   ; envolvente de tono, byte alto
	cp (hl)			;8a89
	ret z			;8a8a   ; sale de mueve_tono si es igual
	jr mueve_tono_3		;8a8b   ; adelante, a 0x8A97: por donde va la de tono
mueve_tono_2:
	ld a,081h		;8a8d
	cp (hl)			;8a8f
	jr nz,mueve_tono_3		;8a90   ; no: adelante, a 0x8A97: por donde va la de tono
	set 2,(ix+000h)		;8a92   ; pone la marca: envolvente de tono acabada
	ret			;8a96   ; fin de mueve_tono
mueve_tono_3:
	ld c,(hl)			;8a97
	inc hl			;8a98   ; HL al byte siguiente, para la proxima
	ld (ix+00dh),l		;8a99   ; guarda por donde va la de tono
	ld (ix+00eh),h		;8a9c   ; guarda por donde va, byte alto
	ld l,(ix+001h)		;8a9f   ; periodo
	ld h,(ix+002h)		;8aa2   ; periodo, byte alto
	ld b,000h		;8aa5   ; B a cero: solo cuenta C
	bit 7,c		;8aa7   ; bit 7 de C?
	jr z,mueve_tono_4		;8aa9   ; no: adelante, a 0x8AAC: periodo
	dec b			;8aab   ; B a cero: solo cuenta C - 1
mueve_tono_4:
	add hl,bc			;8aac   ; HL + BC
	ld (ix+001h),l		;8aad   ; guarda periodo
	ld (ix+002h),h		;8ab0   ; guarda periodo, byte alto
	ret			;8ab3   ; fin de mueve_tono
lee_partitura:		; La orden o la nota siguiente
	ld l,(ix+011h)		;8ab4   ; la partitura
	ld h,(ix+012h)		;8ab7   ; la partitura, byte alto
	ld e,(hl)			;8aba
	ld d,000h		;8abb
	bit 7,e		;8abd   ; bit 7 de E?
	jr nz,lee_partitura_1		;8abf   ; si: adelante, a 0x8AC4: las quince rutinas
	dec hl			;8ac1   ; HL, al byte de antes
	ld e,084h		;8ac2
lee_partitura_1:
	res 7,e		;8ac4   ; quita el bit 7 de E
	push hl			;8ac6   ; guarda HL: hace falta para otra cosa (las quince rutinas)
	ld hl,08863h		;8ac7   ; las quince rutinas
	add hl,de			;8aca   ; las quince rutinas + DE
	ld e,(hl)			;8acb   ; E, byte bajo de las quince rutinas
	inc hl			;8acc   ; HL al byte siguiente de las quince rutinas
	ld d,(hl)			;8acd   ; D, byte alto de las quince rutinas
	ex de,hl			;8ace   ; HL pasa a DE: las quince rutinas
	jp (hl)			;8acf   ; salta a donde diga HL
orden_salta:		; La partitura sigue en otro sitio
	pop hl			;8ad0   ; HL otra vez, como en 0x8AC6
	inc hl			;8ad1   ; HL al byte siguiente, que es el que toca
	ld e,(hl)			;8ad2   ; E, byte bajo de la direccion leida
	inc hl			;8ad3   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;8ad4   ; D, byte alto: la partitura
	inc hl			;8ad5   ; HL al byte siguiente, para la proxima
	ex de,hl			;8ad6   ; HL pasa a DE, y al reves
	ld (ix+011h),l		;8ad7   ; guarda la partitura
	ld (ix+012h),h		;8ada   ; guarda la partitura, byte alto
	jp guarda_vuelta		;8add   ; guarda DE en la pila del canal
orden_periodo:		; Una nota con su periodo y su duracion
	pop hl			;8ae0   ; saca HL, que se guardo antes de llegar aqui
	ld (ix+000h),081h		;8ae1   ; marcas del canal: 0x81
	inc hl			;8ae5   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;8ae6
	inc hl			;8ae7   ; HL al byte siguiente, que es el que toca
	ld e,(hl)			;8ae8
	ld (ix+001h),e		;8ae9   ; guarda periodo
	ld (ix+002h),d		;8aec   ; guarda periodo, byte alto
	inc hl			;8aef   ; HL al byte siguiente, que es el que toca
	ld e,(hl)			;8af0   ; E, byte bajo: cuadros de esta nota
	inc hl			;8af1   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;8af2   ; D, byte alto: cuadros de esta nota
	dec de			;8af3   ; DE, al byte de antes
	ld (ix+003h),e		;8af4   ; guarda cuadros de esta nota
	ld (ix+004h),d		;8af7   ; guarda cuadros de la nota, byte alto
	ld a,(ix+016h)		;8afa   ; volumen de salida
	bit 7,a		;8afd   ; bit 7 de volumen de salida?
	jr z,orden_periodo_1		;8aff   ; no: adelante, a 0x8B02: volumen
	xor a			;8b01   ; A a cero, para volumen
orden_periodo_1:
	ld (ix+015h),a		;8b02   ; guarda volumen
	ld e,(ix+005h)		;8b05   ; envolvente de volumen
	ld d,(ix+006h)		;8b08   ; envolvente de volumen, byte alto
	ld (ix+007h),e		;8b0b   ; guarda por donde va la de volumen
	ld (ix+008h),d		;8b0e   ; guarda por donde va, byte alto
	ld a,(ix+00ah)		;8b11   ; cada cuantos cuadros, el volumen
	ld (ix+009h),a		;8b14   ; guarda cuadros hasta el paso de volumen
	ld e,(ix+00bh)		;8b17   ; envolvente de tono
	ld d,(ix+00ch)		;8b1a   ; envolvente de tono, byte alto
	ld (ix+00dh),e		;8b1d   ; guarda por donde va la de tono
	ld (ix+00eh),d		;8b20   ; guarda por donde va, byte alto
	ld a,(ix+010h)		;8b23   ; cada cuantos cuadros, el tono
	ld (ix+00fh),a		;8b26   ; guarda cuadros hasta el paso de tono
	jp orden_volumen_2_1		;8b29   ; adelante, a 0x8BB1: la partitura
orden_periodo_2:
	pop hl			;8b2c   ; saca HL, que se guardo antes de llegar aqui
	inc hl			;8b2d   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;8b2e   ; lee el byte que toca
	or 080h		;8b2f   ; A, con los bits de 0x80 puestos
	ld (08d0ch),a		;8b31   ; guarda periodo del ruido, si ha cambiado
	jp orden_volumen_2_1		;8b34   ; adelante, a 0x8BB1: la partitura
orden_volumen:		; La envolvente de volumen, y su paso
	pop hl			;8b37   ; saca HL, que se guardo antes de llegar aqui
	inc hl			;8b38   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;8b39   ; lee el byte que toca: cada cuantos cuadros, el volumen
	ld (ix+00ah),a		;8b3a   ; guarda cada cuantos cuadros, el volumen
	inc hl			;8b3d   ; HL al byte siguiente, que es el que toca
	ld e,(hl)			;8b3e   ; E, byte bajo: envolvente de volumen
	inc hl			;8b3f   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;8b40   ; D, byte alto: envolvente de volumen
	ld (ix+005h),e		;8b41   ; guarda envolvente de volumen
	ld (ix+006h),d		;8b44   ; guarda envolvente de volumen, byte alto
	jp orden_volumen_2_1		;8b47   ; adelante, a 0x8BB1: la partitura
orden_tono:		; La envolvente de tono, y su paso
	pop hl			;8b4a   ; saca HL, que se guardo antes de llegar aqui
	inc hl			;8b4b   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;8b4c   ; lee el byte que toca: cada cuantos cuadros, el tono
	ld (ix+010h),a		;8b4d   ; guarda cada cuantos cuadros, el tono
	inc hl			;8b50   ; HL al byte siguiente, que es el que toca
	ld e,(hl)			;8b51   ; E, byte bajo: envolvente de tono
	inc hl			;8b52   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;8b53   ; D, byte alto: envolvente de tono
	ld (ix+00bh),e		;8b54   ; guarda envolvente de tono
	ld (ix+00ch),d		;8b57   ; guarda envolvente de tono, byte alto
	jp orden_volumen_2_1		;8b5a   ; adelante, a 0x8BB1: la partitura
orden_sigue:		; La partitura sigue en la direccion que viene
	pop hl			;8b5d   ; saca HL, que se guardo antes de llegar aqui
	inc hl			;8b5e   ; HL al byte siguiente, que es el que toca
	ld e,(hl)			;8b5f   ; E, byte bajo: la partitura
	inc hl			;8b60   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;8b61   ; D, byte alto: la partitura
	ld (ix+011h),e		;8b62   ; guarda la partitura
	ld (ix+012h),d		;8b65   ; guarda la partitura, byte alto
	ret			;8b68   ; fin de orden_sigue
orden_sale:		; Sale de la repeticion en la ultima vuelta
	call saca_cuenta		;8b69   ; saca B de la pila del canal
	call saca_vuelta		;8b6c   ; saca DE de la pila del canal
	dec b			;8b6f
	jr z,orden_sigue		;8b70   ; si: la partitura sigue en la direccion que viene
	inc b			;8b72
	call guarda_vuelta		;8b73   ; guarda DE en la pila del canal
	call guarda_cuenta		;8b76   ; guarda B en la pila del canal
	pop hl			;8b79   ; saca HL, que se guardo antes de llegar aqui
	inc hl			;8b7a   ; HL al byte siguiente, para la proxima
	inc hl			;8b7b   ; HL al byte siguiente, para la proxima
	jp orden_volumen_2_1		;8b7c   ; adelante, a 0x8BB1: la partitura
orden_vuelve:		; Vuelve de un trozo; sin trozo, se acaba
	pop hl			;8b7f   ; saca HL, que se guardo antes de llegar aqui
	ld l,(ix+013h)		;8b80   ; su pila
	ld h,(ix+014h)		;8b83   ; su pila, byte alto
	ld e,(ix+017h)		;8b86   ; fondo de su pila
	ld d,(ix+018h)		;8b89   ; fondo de su pila, byte alto
	or a			;8b8c   ; sin acarreo, para restar bien
	sbc hl,de		;8b8d   ; HL - DE
	jr z,orden_vuelve_1		;8b8f   ; si: adelante, a 0x8B9B: marcas del canal: 1
	call saca_vuelta		;8b91   ; saca DE de la pila del canal
	ld (ix+011h),e		;8b94   ; guarda la partitura
	ld (ix+012h),d		;8b97   ; guarda la partitura, byte alto
	ret			;8b9a   ; fin de orden_vuelve
orden_vuelve_1:
	ld (ix+000h),001h		;8b9b   ; marcas del canal: 1
	ld (ix+015h),000h		;8b9f   ; volumen, a cero
	ret			;8ba3   ; fin de orden_vuelve
orden_vuelve_2:
	pop hl			;8ba4   ; saca HL, que se guardo antes de llegar aqui
	inc hl			;8ba5   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;8ba6   ; lee el byte que toca
	inc hl			;8ba7   ; HL al byte siguiente, que es el que toca
	ld c,(hl)			;8ba8   ; valor para al_chip
	push hl			;8ba9   ; guarda HL: se saca mas adelante, en otra parte
	call al_chip		;8baa   ; el registro A del PSG, con C
	jp orden_volumen_2		;8bad   ; la envolvente de volumen, y su paso
orden_volumen_2:		; La envolvente de volumen, y su paso
	pop hl			;8bb0   ; saca HL, que se guardo antes de llegar aqui
orden_volumen_2_1:
	inc hl			;8bb1   ; HL al byte siguiente, para la proxima
	ld (ix+011h),l		;8bb2   ; guarda la partitura
	ld (ix+012h),h		;8bb5   ; guarda la partitura, byte alto
	ret			;8bb8   ; fin de orden_volumen_2
guarda_vuelta:		; Guarda DE en la pila del canal
	ld l,(ix+013h)		;8bb9   ; su pila
	ld h,(ix+014h)		;8bbc   ; su pila, byte alto
	ld (hl),e			;8bbf
	inc hl			;8bc0   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;8bc1
	inc hl			;8bc2   ; HL al byte siguiente, para la proxima
	ld (ix+013h),l		;8bc3   ; guarda su pila
	ld (ix+014h),h		;8bc6   ; guarda su pila, byte alto
	ret			;8bc9   ; fin de guarda_vuelta
saca_vuelta:		; Saca DE de la pila del canal
	ld l,(ix+013h)		;8bca   ; su pila
	ld h,(ix+014h)		;8bcd   ; su pila, byte alto
	dec hl			;8bd0   ; HL, al byte de antes
	ld d,(hl)			;8bd1
	dec hl			;8bd2   ; HL, al byte de antes
	ld e,(hl)			;8bd3
	ld (ix+013h),l		;8bd4   ; guarda su pila
	ld (ix+014h),h		;8bd7   ; guarda su pila, byte alto
	ret			;8bda   ; fin de saca_vuelta
saca_vuelta_1:
	pop hl			;8bdb   ; saca HL, que se guardo antes de llegar aqui
	inc hl			;8bdc   ; HL al byte siguiente, que es el que toca
	ld b,(hl)			;8bdd
	ex de,hl			;8bde   ; HL pasa a DE, y al reves
	call guarda_vuelta		;8bdf   ; guarda DE en la pila del canal
	call guarda_cuenta		;8be2   ; guarda B en la pila del canal
	ex de,hl			;8be5   ; HL pasa a DE: B en la pila del canal
	jr orden_volumen_2_1		;8be6   ; atras, a 0x8BB1: la partitura
orden_otra_vez:		; Otra vuelta de la repeticion
	call saca_cuenta		;8be8   ; saca B de la pila del canal
	call saca_vuelta		;8beb   ; saca DE de la pila del canal
	dec b			;8bee
	jr z,orden_volumen_2		;8bef   ; si: la envolvente de volumen, y su paso
	pop hl			;8bf1   ; saca HL, que se guardo antes de llegar aqui
	ld l,e			;8bf2
	ld h,d			;8bf3
	push hl			;8bf4   ; guarda HL: se saca mas adelante, en otra parte
	call guarda_vuelta		;8bf5   ; guarda DE en la pila del canal
	call guarda_cuenta		;8bf8   ; guarda B en la pila del canal
	jr orden_volumen_2		;8bfb   ; la envolvente de volumen, y su paso
guarda_cuenta:		; Guarda B en la pila del canal
	ld l,(ix+013h)		;8bfd   ; su pila
	ld h,(ix+014h)		;8c00   ; su pila, byte alto
	ld (hl),b			;8c03
	inc hl			;8c04   ; HL al byte siguiente, para la proxima
	jr saca_cuenta_1		;8c05   ; adelante, a 0x8C0F: su pila
saca_cuenta:		; Saca B de la pila del canal
	ld l,(ix+013h)		;8c07   ; su pila
	ld h,(ix+014h)		;8c0a   ; su pila, byte alto
	dec hl			;8c0d   ; HL, al byte de antes
	ld b,(hl)			;8c0e
saca_cuenta_1:
	ld (ix+013h),l		;8c0f   ; guarda su pila
	ld (ix+014h),h		;8c12   ; guarda su pila, byte alto
	ret			;8c15   ; fin de saca_cuenta
saca_cuenta_2:
	ld hl,08d0dh		;8c16   ; la mezcla del PSG
	ld a,(08d0eh)		;8c19   ; que canal se esta llevando
	cp 003h		;8c1c   ; que canal se esta llevando: 3?
	jr nz,saca_cuenta_3		;8c1e   ; no: adelante, a 0x8C25
	res 3,(hl)		;8c20   ; quita el bit 3 de la mezcla del PSG
	jp orden_volumen_2		;8c22   ; la envolvente de volumen, y su paso
saca_cuenta_3:
	cp 002h		;8c25   ; que canal se esta llevando: 2?
	jr nz,saca_cuenta_4		;8c27   ; no: adelante, a 0x8C2E
	res 4,(hl)		;8c29   ; quita el bit 4 de la mezcla del PSG
	jp orden_volumen_2		;8c2b   ; la envolvente de volumen, y su paso
saca_cuenta_4:
	res 5,(hl)		;8c2e   ; quita el bit 5 de la mezcla del PSG
	jp orden_volumen_2		;8c30   ; la envolvente de volumen, y su paso
saca_cuenta_5:
	pop hl			;8c33   ; saca HL, que se guardo antes de llegar aqui
	inc hl			;8c34   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;8c35   ; lee el byte que toca: volumen de salida
	ld (ix+016h),a		;8c36   ; guarda volumen de salida
	jp orden_volumen_2_1		;8c39   ; atras, a 0x8BB1: la partitura
saca_cuenta_6:
	ld hl,08d0dh		;8c3c   ; la mezcla del PSG
	ld a,(08d0eh)		;8c3f   ; que canal se esta llevando
	cp 003h		;8c42   ; que canal se esta llevando: 3?
	jr nz,saca_cuenta_7		;8c44   ; no: adelante, a 0x8C4B
	set 3,(hl)		;8c46   ; pone el bit 3 de la mezcla del PSG
	jp orden_volumen_2		;8c48   ; la envolvente de volumen, y su paso
saca_cuenta_7:
	cp 002h		;8c4b   ; que canal se esta llevando: 2?
	jr nz,saca_cuenta_8		;8c4d   ; no: adelante, a 0x8C54
	set 4,(hl)		;8c4f   ; pone el bit 4 de la mezcla del PSG
	jp orden_volumen_2		;8c51   ; la envolvente de volumen, y su paso
saca_cuenta_8:
	set 5,(hl)		;8c54   ; pone el bit 5 de la mezcla del PSG
	jp orden_volumen_2		;8c56   ; la envolvente de volumen, y su paso
orden_fin:		; Se acaba la partitura
	pop hl			;8c59   ; saca HL, que se guardo antes de llegar aqui
	ld (ix+000h),001h		;8c5a   ; marcas del canal: 1
	ld (ix+015h),000h		;8c5e   ; volumen, a cero
	ret			;8c62   ; fin de orden_fin

; ----------------------------------------------------------------------
; DATOS las_teclas_de_ahora: Las teclas de ahora
;   0x8c63..0x8c64  (1 bytes)
DATA_las_teclas_de_ahora:
	defb 0ffh	; 8c63

; ----------------------------------------------------------------------
; DATOS las_teclas_de_antes: Las teclas de antes
;   0x8c64..0x8c65  (1 bytes)
DATA_las_teclas_de_antes:
	defb 0ffh	; 8c64

; ----------------------------------------------------------------------
; DATOS se_deja_a_medias_la_vuelta_por_las_fic: Se deja a medias la vuelta por
;   las fichas
;   0x8c65..0x8c66  (1 bytes)
DATA_se_deja_a_medias_la_vuelta_por_las_fic:
	defb 0ffh	; 8c65

; ----------------------------------------------------------------------
; DATOS la_semilla_del_azar: La semilla del azar
;   0x8c66..0x8c68  (2 bytes)
DATA_la_semilla_del_azar:
	defb 0ffh,0ffh	; 8c66

; ----------------------------------------------------------------------
; DATOS su_x_antes_de_moverse: Su X, antes de moverse
;   0x8c68..0x8c6a  (2 bytes)
DATA_su_x_antes_de_moverse:
	defb 0ffh,0ffh	; 8c68

; ----------------------------------------------------------------------
; DATOS su_y_antes_de_moverse: Su Y, antes de moverse
;   0x8c6a..0x8c6c  (2 bytes)
DATA_su_y_antes_de_moverse:
	defb 0ffh,0ffh	; 8c6a

; ----------------------------------------------------------------------
; DATOS alto_del_que_se_mira: Alto del que se mira
;   0x8c6c..0x8c6d  (1 bytes)
DATA_alto_del_que_se_mira:
	defb 0ffh	; 8c6c

; ----------------------------------------------------------------------
; DATOS ancho_del_que_se_mira: Ancho del que se mira
;   0x8c6d..0x8c6e  (1 bytes)
DATA_ancho_del_que_se_mira:
	defb 0ffh	; 8c6d

; ----------------------------------------------------------------------
; DATOS que_se_busca_obstaculos_o_lo_otro: Que se busca: obstaculos o lo otro
;   0x8c6e..0x8c6f  (1 bytes)
DATA_que_se_busca_obstaculos_o_lo_otro:
	defb 0ffh	; 8c6e

; ----------------------------------------------------------------------
; DATOS el_suelo_con_que_ha_topado: El suelo con que ha topado
;   0x8c6f..0x8c71  (2 bytes)
DATA_el_suelo_con_que_ha_topado:
	defb 0ffh,0ffh	; 8c6f

; ----------------------------------------------------------------------
; DATOS la_pared_con_que_ha_topado: La pared con que ha topado
;   0x8c71..0x8c73  (2 bytes)
DATA_la_pared_con_que_ha_topado:
	defb 0ffh,0ffh	; 8c71

; ----------------------------------------------------------------------
; DATOS cuadros_que_han_pasado: Cuadros que han pasado
;   0x8c73..0x8c85  (18 bytes)
DATA_cuadros_que_han_pasado:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8c73  ................
	defb 0ffh,0ffh	; 8c83

; ----------------------------------------------------------------------
; DATOS x_de_la_esquina_de_la_ventana_en_punto: X de la esquina de la ventana,
;   en puntos
;   0x8c85..0x8c86  (1 bytes)
DATA_x_de_la_esquina_de_la_ventana_en_punto:
	defb 0ffh	; 8c85

; ----------------------------------------------------------------------
; DATOS x_de_la_esquina_byte_alto_la_pantalla: X de la esquina, byte alto: la
;   pantalla
;   0x8c86..0x8c87  (1 bytes)
DATA_x_de_la_esquina_byte_alto_la_pantalla:
	defb 0ffh	; 8c86

; ----------------------------------------------------------------------
; DATOS y_de_la_esquina_de_la_ventana_en_punto: Y de la esquina de la ventana,
;   en puntos
;   0x8c87..0x8c89  (2 bytes)
DATA_y_de_la_esquina_de_la_ventana_en_punto:
	defb 0ffh,0ffh	; 8c87

; ----------------------------------------------------------------------
; DATOS columnas_que_se_recortan_del_trozo: Columnas que se recortan del trozo
;   0x8c89..0x8c8b  (2 bytes)
DATA_columnas_que_se_recortan_del_trozo:
	defb 0ffh,0ffh	; 8c89

; ----------------------------------------------------------------------
; DATOS lineas_que_se_recortan_del_trozo: Lineas que se recortan del trozo
;   0x8c8b..0x8c8d  (2 bytes)
DATA_lineas_que_se_recortan_del_trozo:
	defb 0ffh,0ffh	; 8c8b

; ----------------------------------------------------------------------
; DATOS ancho_del_dibujo_en_puntos: Ancho del dibujo, en puntos
;   0x8c8d..0x8c8e  (1 bytes)
DATA_ancho_del_dibujo_en_puntos:
	defb 0ffh	; 8c8d

; ----------------------------------------------------------------------
; DATOS ancho_que_falta_por_llenar: Ancho que falta por llenar
;   0x8c8e..0x8c8f  (1 bytes)
DATA_ancho_que_falta_por_llenar:
	defb 0ffh	; 8c8e

; ----------------------------------------------------------------------
; DATOS alto_del_dibujo: Alto del dibujo
;   0x8c8f..0x8c91  (2 bytes)
DATA_alto_del_dibujo:
	defb 0ffh,0ffh	; 8c8f

; ----------------------------------------------------------------------
; DATOS columna_donde_se_pinta: Columna donde se pinta
;   0x8c91..0x8c93  (2 bytes)
DATA_columna_donde_se_pinta:
	defb 0ffh,0ffh	; 8c91

; ----------------------------------------------------------------------
; DATOS linea_donde_se_pinta: Linea donde se pinta
;   0x8c93..0x8c95  (2 bytes)
DATA_linea_donde_se_pinta:
	defb 0ffh,0ffh	; 8c93

; ----------------------------------------------------------------------
; DATOS ancho_que_se_ve: Ancho que se ve
;   0x8c95..0x8c97  (2 bytes)
DATA_ancho_que_se_ve:
	defb 0ffh,0ffh	; 8c95

; ----------------------------------------------------------------------
; DATOS alto_que_se_ve: Alto que se ve
;   0x8c97..0x8c99  (2 bytes)
DATA_alto_que_se_ve:
	defb 0ffh,0ffh	; 8c97

; ----------------------------------------------------------------------
; DATOS la_x_de_lo_que_se_pinta: La X de lo que se pinta
;   0x8c99..0x8c9b  (2 bytes)
DATA_la_x_de_lo_que_se_pinta:
	defb 0ffh,0ffh	; 8c99

; ----------------------------------------------------------------------
; DATOS la_y_de_lo_que_se_pinta: La Y de lo que se pinta
;   0x8c9b..0x8c9d  (2 bytes)
DATA_la_y_de_lo_que_se_pinta:
	defb 0ffh,0ffh	; 8c9b

; ----------------------------------------------------------------------
; DATOS la_x_de_la_figura_entera: La X de la figura entera
;   0x8c9d..0x8c9f  (2 bytes)
DATA_la_x_de_la_figura_entera:
	defb 0ffh,0ffh	; 8c9d

; ----------------------------------------------------------------------
; DATOS la_y_de_la_figura_entera: La Y de la figura entera
;   0x8c9f..0x8ca1  (2 bytes)
DATA_la_y_de_la_figura_entera:
	defb 0ffh,0ffh	; 8c9f

; ----------------------------------------------------------------------
; DATOS puntos_que_se_quedan_fuera_por_la_izqu: Puntos que se quedan fuera por
;   la izquierda
;   0x8ca1..0x8ca3  (2 bytes)
DATA_puntos_que_se_quedan_fuera_por_la_izqu:
	defb 0ffh,0ffh	; 8ca1

; ----------------------------------------------------------------------
; DATOS lineas_que_se_quedan_fuera_por_arriba: Lineas que se quedan fuera por
;   arriba
;   0x8ca3..0x8ca5  (2 bytes)
DATA_lineas_que_se_quedan_fuera_por_arriba:
	defb 0ffh,0ffh	; 8ca3

; ----------------------------------------------------------------------
; DATOS lo_que_se_salta_de_los_colores: Lo que se salta de los colores
;   0x8ca5..0x8ca7  (2 bytes)
DATA_lo_que_se_salta_de_los_colores:
	defb 0ffh,0ffh	; 8ca5

; ----------------------------------------------------------------------
; DATOS el_dibujo_que_se_repite: El dibujo que se repite
;   0x8ca7..0x8ca9  (2 bytes)
DATA_el_dibujo_que_se_repite:
	defb 0ffh,0ffh	; 8ca7

; ----------------------------------------------------------------------
; DATOS los_colores_que_tocan: Los colores que tocan
;   0x8ca9..0x8cab  (2 bytes)
DATA_los_colores_que_tocan:
	defb 0ffh,0ffh	; 8ca9

; ----------------------------------------------------------------------
; DATOS donde_van_los_colores_en_el_cuadro: Donde van los colores en el cuadro
;   0x8cab..0x8cad  (2 bytes)
DATA_donde_van_los_colores_en_el_cuadro:
	defb 0ffh,0ffh	; 8cab

; ----------------------------------------------------------------------
; DATOS alto_del_dibujo_que_se_repite: Alto del dibujo que se repite
;   0x8cad..0x8cae  (1 bytes)
DATA_alto_del_dibujo_que_se_repite:
	defb 0ffh	; 8cad

; ----------------------------------------------------------------------
; DATOS ancho_del_dibujo_que_se_repite: Ancho del dibujo que se repite
;   0x8cae..0x8caf  (1 bytes)
DATA_ancho_del_dibujo_que_se_repite:
	defb 0ffh	; 8cae

; ----------------------------------------------------------------------
; DATOS la_lista_de_piezas: La lista de piezas
;   0x8caf..0x8cb1  (2 bytes)
DATA_la_lista_de_piezas:
	defb 0ffh,0ffh	; 8caf

; ----------------------------------------------------------------------
; DATOS ancho_del_dibujo_en_medias_columnas: Ancho del dibujo, en medias
;   columnas
;   0x8cb1..0x8cb2  (1 bytes)
DATA_ancho_del_dibujo_en_medias_columnas:
	defb 0ffh	; 8cb1

; ----------------------------------------------------------------------
; DATOS un_byte_que_se_borra_y_no_mira_nadie: Un byte que se borra y no mira
;   nadie
;   0x8cb2..0x8cb3  (1 bytes)
DATA_un_byte_que_se_borra_y_no_mira_nadie:
	defb 0ffh	; 8cb2

; ----------------------------------------------------------------------
; DATOS si_va_sin_mascara: Si va sin mascara
;   0x8cb3..0x8cb4  (1 bytes)
DATA_si_va_sin_mascara:
	defb 0ffh	; 8cb3

; ----------------------------------------------------------------------
; DATOS si_va_del_reves: Si va del reves
;   0x8cb4..0x8cb5  (1 bytes)
DATA_si_va_del_reves:
	defb 0ffh	; 8cb4

; ----------------------------------------------------------------------
; DATOS si_cae_en_media_columna: Si cae en media columna
;   0x8cb5..0x8cb6  (1 bytes)
DATA_si_cae_en_media_columna:
	defb 0ffh	; 8cb5

; ----------------------------------------------------------------------
; DATOS si_es_un_dibujo_de_fondo: Si es un dibujo de fondo
;   0x8cb6..0x8cb7  (1 bytes)
DATA_si_es_un_dibujo_de_fondo:
	defb 0ffh	; 8cb6

; ----------------------------------------------------------------------
; DATOS si_empieza_en_media_columna: Si empieza en media columna
;   0x8cb7..0x8cb8  (1 bytes)
DATA_si_empieza_en_media_columna:
	defb 0ffh	; 8cb7

; ----------------------------------------------------------------------
; DATOS el_color_o_donde_estan: El color, o donde estan
;   0x8cb8..0x8cba  (2 bytes)
DATA_el_color_o_donde_estan:
	defb 0ffh,0ffh	; 8cb8

; ----------------------------------------------------------------------
; DATOS si_lleva_sus_colores: Si lleva sus colores
;   0x8cba..0x8cbb  (1 bytes)
DATA_si_lleva_sus_colores:
	defb 0ffh	; 8cba

; ----------------------------------------------------------------------
; DATOS la_pantalla_donde_empieza_la_que_se_re: La pantalla donde empieza la
;   que se repite
;   0x8cbb..0x8cbe  (3 bytes)
DATA_la_pantalla_donde_empieza_la_que_se_re:
	defb 0ffh,0ffh,0ffh	; 8cbb

; ----------------------------------------------------------------------
; DATOS el_canal_a_de_la_musica: El canal A de la musica
;   0x8cbe..0x8cbf  (1 bytes)
DATA_el_canal_a_de_la_musica:
	defb 0ffh	; 8cbe

; ----------------------------------------------------------------------
; DATOS el_canal_a_desde_el_segundo_byte: El canal A, desde el segundo byte
;   0x8cbf..0x8cd8  (25 bytes)
DATA_el_canal_a_desde_el_segundo_byte:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8cbf  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8ccf  .........

; ----------------------------------------------------------------------
; DATOS el_canal_b_de_la_musica: El canal B de la musica
;   0x8cd8..0x8cf2  (26 bytes)
DATA_el_canal_b_de_la_musica:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8cd8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8ce8  ..........

; ----------------------------------------------------------------------
; DATOS el_canal_c_de_la_musica: El canal C de la musica
;   0x8cf2..0x8d0c  (26 bytes)
DATA_el_canal_c_de_la_musica:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8cf2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8d02  ..........

; ----------------------------------------------------------------------
; DATOS periodo_del_ruido_si_ha_cambiado: Periodo del ruido, si ha cambiado
;   0x8d0c..0x8d0d  (1 bytes)
DATA_periodo_del_ruido_si_ha_cambiado:
	defb 0ffh	; 8d0c

; ----------------------------------------------------------------------
; DATOS la_mezcla_del_psg: La mezcla del PSG
;   0x8d0d..0x8d0e  (1 bytes)
DATA_la_mezcla_del_psg:
	defb 0ffh	; 8d0d

; ----------------------------------------------------------------------
; DATOS que_canal_se_esta_llevando: Que canal se esta llevando
;   0x8d0e..0x8d0f  (1 bytes)
DATA_que_canal_se_esta_llevando:
	defb 0ffh	; 8d0e

; ----------------------------------------------------------------------
; DATOS la_pila_del_canal_a: La pila del canal A
;   0x8d0f..0x8d23  (20 bytes)
DATA_la_pila_del_canal_a:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8d0f  ................
	defb 0ffh,0ffh,0ffh,0ffh	; 8d1f

; ----------------------------------------------------------------------
; DATOS la_pila_del_canal_b: La pila del canal B
;   0x8d23..0x8d37  (20 bytes)
DATA_la_pila_del_canal_b:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8d23  ................
	defb 0ffh,0ffh,0ffh,0ffh	; 8d33

; ----------------------------------------------------------------------
; DATOS la_pila_del_canal_c: La pila del canal C
;   0x8d37..0x8da6  (111 bytes)
DATA_la_pila_del_canal_c:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8d37  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8d47  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8d57  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8d67  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8d77  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8d87  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8d97  ...............

; ----------------------------------------------------------------------
; DATOS los_colores_del_cuadro: Los colores del cuadro
;   0x8da6..0x8dbd  (23 bytes)
DATA_los_colores_del_cuadro:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8da6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8db6

; ----------------------------------------------------------------------
; DATOS los_colores_del_cuadro_donde_va_el_rec: Los colores del cuadro, donde
;   va el record
;   0x8dbd..0x8ea6  (233 bytes)
DATA_los_colores_del_cuadro_donde_va_el_rec:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8dbd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8dcd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8ddd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8ded  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8dfd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8e0d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8e1d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8e2d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8e3d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8e4d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8e5d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8e6d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8e7d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8e8d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8e9d  .........

; ----------------------------------------------------------------------
; DATOS los_colores_del_cuadro_linea_a_linea: Los colores del cuadro, linea a
;   linea
;   0x8ea6..0x8fe6  (320 bytes)
DATA_los_colores_del_cuadro_linea_a_linea:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8ea6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8eb6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8ec6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8ed6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8ee6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8ef6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8f06  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8f16  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8f26  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8f36  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8f46  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8f56  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8f66  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8f76  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8f86  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8f96  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8fa6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8fb6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8fc6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8fd6  ................

; ----------------------------------------------------------------------
; DATOS los_colores_del_cuadro_la_ultima_fila: Los colores del cuadro, la
;   ultima fila
;   0x8fe6..0x8ffe  (24 bytes)
DATA_los_colores_del_cuadro_la_ultima_fila:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8fe6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8ff6  ........

; ----------------------------------------------------------------------
; DATOS la_marca_de_antes_de_las_fichas: La marca de antes de las fichas
;   0x8ffe..0x9016  (24 bytes)
DATA_la_marca_de_antes_de_las_fichas:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8ffe  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 900e  ........

; ----------------------------------------------------------------------
; DATOS la_ficha_del_heroe: La ficha del heroe
;   0x9016..0x9018  (2 bytes)
DATA_la_ficha_del_heroe:
	defb 0ffh,0ffh	; 9016

; ----------------------------------------------------------------------
; DATOS el_estado_del_heroe: El estado del heroe
;   0x9018..0x901d  (5 bytes)
DATA_el_estado_del_heroe:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh	; 9018

; ----------------------------------------------------------------------
; DATOS la_y_del_heroe: La Y del heroe
;   0x901d..0x901f  (2 bytes)
DATA_la_y_del_heroe:
	defb 0ffh,0ffh	; 901d

; ----------------------------------------------------------------------
; DATOS la_x_del_heroe: La X del heroe
;   0x901f..0x9023  (4 bytes)
DATA_la_x_del_heroe:
	defb 0ffh,0ffh,0ffh,0ffh	; 901f

; ----------------------------------------------------------------------
; DATOS el_arma_que_acaba_de_salir: El arma que acaba de salir
;   0x9023..0x902e  (11 bytes)
DATA_el_arma_que_acaba_de_salir:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9023  ...........

; ----------------------------------------------------------------------
; DATOS las_fichas_de_los_demas: Las fichas de los demas
;   0x902e..0x914e  (288 bytes)
DATA_las_fichas_de_los_demas:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 902e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 903e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 904e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 905e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 906e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 907e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 908e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 909e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 90ae  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 90be  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 90ce  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 90de  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 90ee  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 90fe  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 910e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 911e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 912e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 913e  ................

; ----------------------------------------------------------------------
; DATOS las_fichas_de_las_armas_que_vuelan: Las fichas de las armas que vuelan
;   0x914e..0x91ae  (96 bytes)
DATA_las_fichas_de_las_armas_que_vuelan:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 914e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 915e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 916e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 917e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 918e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 919e  ................

; ----------------------------------------------------------------------
; DATOS la_marca_de_despues_de_las_fichas: La marca de despues de las fichas
;   0x91ae..0x91af  (1 bytes)
DATA_la_marca_de_despues_de_las_fichas:
	defb 0ffh	; 91ae

; ----------------------------------------------------------------------
; DATOS cuantos_hay_en_la_lista_de_pintar: Cuantos hay en la lista de pintar
;   0x91af..0x91b0  (1 bytes)
DATA_cuantos_hay_en_la_lista_de_pintar:
	defb 0ffh	; 91af

; ----------------------------------------------------------------------
; DATOS la_lista_de_pintar_por_la_y_de_los_pie: La lista de pintar, por la Y
;   de los pies
;   0x91b0..0x91e6  (54 bytes)
DATA_la_lista_de_pintar_por_la_y_de_los_pie:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 91b0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 91c0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 91d0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 91e0

; ----------------------------------------------------------------------
; DATOS la_portada_0_o_el_juego_1: La portada (0) o el juego (1)
;   0x91e6..0x91e7  (1 bytes)
DATA_la_portada_0_o_el_juego_1:
	defb 0ffh	; 91e6

; ----------------------------------------------------------------------
; DATOS la_zona_del_nivel: La zona del nivel
;   0x91e7..0x91e8  (1 bytes)
DATA_la_zona_del_nivel:
	defb 0ffh	; 91e7

; ----------------------------------------------------------------------
; DATOS la_zona_de_los_que_se_quedan: La zona de los que se quedan
;   0x91e8..0x91e9  (1 bytes)
DATA_la_zona_de_los_que_se_quedan:
	defb 0ffh	; 91e8

; ----------------------------------------------------------------------
; DATOS si_nadie_toca_al_heroe_no_lo_enciende: Si nadie toca al heroe: no lo
;   enciende ninguna rutina
;   0x91e9..0x91ea  (1 bytes)
DATA_si_nadie_toca_al_heroe_no_lo_enciende:
	defb 0ffh	; 91e9

; ----------------------------------------------------------------------
; DATOS cuadros_de_este_segundo: Cuadros de este segundo
;   0x91ea..0x91eb  (1 bytes)
DATA_cuadros_de_este_segundo:
	defb 0ffh	; 91ea

; ----------------------------------------------------------------------
; DATOS segundos_que_faltan: Segundos que faltan
;   0x91eb..0x91ec  (1 bytes)
DATA_segundos_que_faltan:
	defb 0ffh	; 91eb

; ----------------------------------------------------------------------
; DATOS lo_que_avanza_al_saltar_0_parado_3_and: Lo que avanza al saltar: 0
;   parado, 3 andando
;   0x91ec..0x91ed  (1 bytes)
DATA_lo_que_avanza_al_saltar_0_parado_3_and:
	defb 0ffh	; 91ec

; ----------------------------------------------------------------------
; DATOS el_dato_de_la_zona_que_no_mira_nadie: El dato de la zona, que no mira
;   nadie
;   0x91ed..0x91ee  (1 bytes)
DATA_el_dato_de_la_zona_que_no_mira_nadie:
	defb 0ffh	; 91ed

; ----------------------------------------------------------------------
; DATOS el_arma_del_heroe: El arma del heroe
;   0x91ee..0x91ef  (1 bytes)
DATA_el_arma_del_heroe:
	defb 0ffh	; 91ee

; ----------------------------------------------------------------------
; DATOS tope_por_la_izquierda_ya_no_se_vuelve: Tope por la izquierda: ya no se
;   vuelve atras
;   0x91ef..0x91f1  (2 bytes)
DATA_tope_por_la_izquierda_ya_no_se_vuelve:
	defb 0ffh,0ffh	; 91ef

; ----------------------------------------------------------------------
; DATOS la_energia: La energia
;   0x91f1..0x91f2  (1 bytes)
DATA_la_energia:
	defb 0ffh	; 91f1

; ----------------------------------------------------------------------
; DATOS los_objetos_cogidos: Los objetos cogidos
;   0x91f2..0x91f3  (1 bytes)
DATA_los_objetos_cogidos:
	defb 0ffh	; 91f2

; ----------------------------------------------------------------------
; DATOS los_puntos: Los puntos
;   0x91f3..0x91f5  (2 bytes)
DATA_los_puntos:
	defb 0ffh,0ffh	; 91f3

; ----------------------------------------------------------------------
; DATOS el_record: El record
;   0x91f5..0x91f7  (2 bytes)
DATA_el_record:
	defb 0ffh,0ffh	; 91f5

; ----------------------------------------------------------------------
; DATOS el_final_de_las_variables: El final de las variables
;   0x91f7..0x92f7  (256 bytes)
DATA_el_final_de_las_variables:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 91f7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9207  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9217  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9227  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9237  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9247  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9257  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9267  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9277  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9287  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9297  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 92a7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 92b7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 92c7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 92d7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 92e7  ................

; ----------------------------------------------------------------------
; DATOS marcador_medidas: Ancho, alto y colores
;   0x92f7..0x92fb  (4 bytes)
DATA_marcador_medidas:
	defb 040h,030h,0fbh,098h	; 92f7

; ----------------------------------------------------------------------
; DATOS marcador: El dibujo de abajo: 32 por 6 caracteres
;   0x92fb..0x98fb  (1536 bytes)
DATA_marcador:
	defb 000h,000h,0feh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,01fh,0d1h	; 92fb  ................
	defb 045h,0f8h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,07fh,000h,000h	; 930b  E...............
	defb 000h,003h,073h,080h,02ch,000h,034h,010h,00bh,00ch,000h,000h,015h,054h,077h,0eah	; 931b  ..s.,.4......Tw.
	defb 0abh,0eeh,02ah,0a8h,000h,000h,030h,0d0h,008h,02ch,000h,034h,001h,0ceh,0c0h,000h	; 932b  ..*...0..,.4....
	defb 000h,00dh,0e0h,0ceh,0d3h,041h,04bh,06ch,0b4h,092h,0d0h,003h,0aah,0a8h,0afh,0f4h	; 933b  .....AKl........
	defb 05fh,0f5h,015h,055h,0c0h,00bh,049h,02dh,036h,0d2h,082h,0cbh,073h,007h,0b0h,000h	; 934b  _..U..I-6...s...
	defb 000h,037h,070h,071h,000h,0b2h,090h,083h,048h,061h,02ah,01fh,0d5h,050h,067h,0eah	; 935b  .7pq....Ha*..Pg.
	defb 08fh,0e6h,00ah,0abh,0f8h,054h,086h,012h,0c1h,009h,04dh,000h,08eh,00eh,0ech,000h	; 936b  .....T....M.....
	defb 000h,0ceh,0bch,080h,00ah,00dh,02ah,020h,094h,010h,004h,07fh,0eah,0a0h,0f3h,0fdh	; 937b  ......* ........
	defb 05fh,0cfh,005h,057h,0feh,020h,008h,029h,004h,054h,0b0h,050h,001h,03dh,073h,000h	; 938b  _..W. .).T.P.=s.
	defb 003h,038h,07bh,01ah,005h,022h,0ddh,015h,06ah,0a9h,030h,0ffh,0f5h,040h,05fh,0fbh	; 939b  .8{.."..j.0..@_.
	defb 0bfh,0fah,002h,0afh,0ffh,00ch,095h,056h,0a8h,0bbh,044h,0a0h,058h,0deh,01ch,0c0h	; 93ab  .......V..D.X...
	defb 00ch,0b0h,0ech,06dh,0a2h,0b7h,0eah,0dbh,0b5h,052h,0c0h,07fh,0eah,080h,000h,03fh	; 93bb  ...m.....R.....?
	defb 07eh,000h,005h,057h,0feh,003h,04ah,0adh,0dbh,057h,0edh,045h,0b6h,037h,00dh,030h	; 93cb  ~..W..J..W.E.7.0
	defb 031h,063h,0b1h,0bbh,055h,05ah,0bfh,06eh,0d8h,0edh,080h,03fh,0fdh,040h,000h,003h	; 93db  1c..UZ.n...?.@..
	defb 0e0h,000h,002h,0bfh,0fch,001h,0b7h,01bh,076h,0fdh,05ah,0aah,0ddh,08dh,0c6h,08ch	; 93eb  ........v.Z.....
	defb 062h,0ceh,0ceh,0ddh,0beh,0f5h,0d5h,0d5h,0fdh,0bbh,040h,03fh,0fah,080h,03fh,080h	; 93fb  b.........@?..?.
	defb 000h,0f8h,001h,05fh,0fch,002h,0ddh,0bfh,0abh,0abh,0afh,07dh,0bbh,073h,073h,046h	; 940b  ..._.......}.ssF
	defb 0c5h,0bbh,017h,0ffh,0ffh,0efh,07bh,0bfh,0f7h,0fdh,0e0h,01fh,0fdh,000h,05fh,078h	; 941b  ......{......._x
	defb 00fh,054h,002h,0bfh,0f8h,007h,0bfh,0efh,0fdh,0deh,0f7h,0ffh,0ffh,0e8h,0ddh,0a3h	; 942b  .T..............
	defb 08bh,0ech,06dh,0d7h,0f7h,0d7h,0beh,0f7h,0dfh,0f8h,0b0h,01fh,0feh,080h,0ffh,0f5h	; 943b  ..m.............
	defb 057h,0e0h,001h,07fh,0f8h,00dh,01fh,0fbh,0efh,07dh,0ebh,0efh,0ebh,0b6h,037h,0d1h	; 944b  W........}....7.
	defb 095h,030h,0beh,0ffh,0beh,0efh,0efh,0feh,0fbh,0ddh,0e8h,00fh,0fdh,000h,0beh,0feh	; 945b  .0..............
	defb 0beh,08dh,002h,0bfh,0f0h,017h,0bbh,0dfh,07fh,0f7h,0f7h,07dh,0ffh,07dh,00ch,0a9h	; 946b  ...........}.}..
	defb 088h,0c1h,06dh,0edh,0dbh,0fdh,0ffh,0bfh,0feh,0feh,0f8h,00fh,0feh,080h,041h,0bdh	; 947b  ..m...........A.
	defb 07dh,017h,001h,07fh,0f0h,01fh,07fh,07fh,0fdh,0ffh,0bfh,0dbh,0b7h,0b6h,083h,011h	; 948b  }...............
	defb 083h,002h,0d7h,0bfh,0afh,0dfh,0ffh,0f7h,0ffh,0ffh,0dch,007h,0ffh,000h,01ch,06fh	; 949b  ...............o
	defb 0beh,03dh,002h,0ffh,0e0h,03bh,0ffh,0ffh,0efh,0ffh,0fbh,0f5h,0fdh,0ebh,040h,0c1h	; 94ab  .=...;........@.
	defb 044h,005h,000h,000h,0ffh,000h,000h,0fbh,000h,000h,0fch,003h,0feh,080h,067h,016h	; 94bb  D.............g.
	defb 0f4h,066h,005h,07fh,0c0h,03fh,000h,000h,0dfh,000h,000h,0ffh,000h,000h,0a0h,022h	; 94cb  .f...?........."
	defb 02ah,00ah,0ffh,0ffh,06ah,0ffh,0ffh,07eh,0ffh,0ffh,076h,001h,0ffh,040h,059h,08fh	; 94db  *...j..~..v..@Y.
	defb 079h,098h,002h,0ffh,080h,06eh,0ffh,0ffh,07eh,0ffh,0ffh,056h,0ffh,0ffh,050h,054h	; 94eb  y....n..~..V..PT
	defb 011h,005h,000h,000h,0b5h,000h,000h,02dh,000h,000h,0beh,000h,0ffh,080h,026h,066h	; 94fb  .......-......&f
	defb 0a6h,064h,005h,0ffh,000h,07dh,000h,000h,0b4h,000h,000h,0adh,000h,000h,0a0h,088h	; 950b  .d...}..........
	defb 000h,08dh,000h,000h,0bdh,000h,000h,0bdh,000h,000h,0bbh,000h,07fh,0c0h,001h,09bh	; 951b  ................
	defb 049h,080h,00bh,0feh,000h,0ddh,000h,000h,0bdh,000h,000h,0bdh,000h,000h,0b1h,000h	; 952b  I...............
	defb 001h,015h,000h,000h,0adh,000h,000h,0bdh,000h,000h,0bfh,080h,03fh,0a0h,004h,0c5h	; 953b  ............?...
	defb 0d3h,020h,007h,0fch,001h,0fdh,000h,000h,0bdh,000h,000h,0b5h,000h,000h,0a8h,080h	; 954b  . ..............
	defb 000h,089h,000h,000h,085h,000h,000h,0adh,000h,000h,0bdh,0c0h,01fh,0d0h,00ah,00bh	; 955b  ................
	defb 0e6h,050h,00bh,0f8h,003h,0bdh,000h,000h,0b5h,000h,000h,0a1h,000h,000h,091h,000h	; 956b  .P..............
	defb 000h,05dh,000h,000h,0adh,000h,000h,095h,000h,000h,0a8h,0e0h,00fh,0e8h,004h,017h	; 957b  .]..............
	defb 0d8h,020h,017h,0f0h,007h,015h,000h,000h,0a9h,000h,000h,0b5h,000h,000h,0bah,000h	; 958b  . ..............
	defb 000h,095h,000h,000h,0bdh,000h,000h,0adh,000h,000h,0bdh,070h,007h,0f4h,030h,066h	; 959b  ...........p..0f
	defb 0e6h,00ch,02fh,0e0h,00eh,0bdh,000h,000h,0b5h,000h,000h,0bdh,000h,000h,0a9h,000h	; 95ab  ../.............
	defb 001h,021h,000h,000h,09dh,000h,000h,0bdh,000h,000h,0bfh,0f8h,003h,0fah,06fh,09bh	; 95bb  .!............o.
	defb 059h,0f6h,05fh,0c0h,01fh,0fdh,000h,000h,0bdh,000h,000h,0b9h,000h,000h,084h,080h	; 95cb  Y._.............
	defb 000h,095h,000h,000h,0b9h,000h,000h,0b5h,000h,000h,000h,0fch,001h,0fch,0d0h,05eh	; 95db  ...............^
	defb 0fah,00bh,03fh,080h,03fh,0edh,000h,000h,0adh,000h,000h,09dh,000h,000h,0a9h,000h	; 95eb  ..?.?...........
	defb 000h,0adh,000h,000h,0bdh,000h,000h,09dh,000h,000h,0bfh,06eh,000h,0feh,0ffh,0dfh	; 95fb  ...........n....
	defb 07bh,0ffh,07fh,000h,077h,079h,000h,000h,0b9h,000h,000h,0bdh,000h,000h,0b5h,000h	; 960b  {...wy..........
	defb 001h,019h,000h,000h,0adh,000h,000h,0bdh,000h,000h,055h,07fh,000h,0fch,0efh,0efh	; 961b  ..........U.....
	defb 0f7h,0efh,03fh,000h,0ffh,0bdh,000h,000h,0bdh,000h,000h,0b5h,000h,000h,098h,080h	; 962b  ..?.............
	defb 000h,08dh,000h,000h,0b5h,000h,000h,0adh,000h,000h,000h,0fbh,080h,07eh,0deh,057h	; 963b  .............~.W
	defb 0eeh,077h,07eh,001h,0dfh,0fdh,000h,000h,0b5h,000h,000h,0adh,000h,000h,0b1h,000h	; 964b  .w~.............
	defb 000h,059h,000h,000h,09dh,000h,000h,0bdh,000h,000h,07eh,0dfh,0c0h,07eh,0b9h,0a8h	; 965b  .Y........~..~..
	defb 015h,01fh,07eh,003h,0fbh,0d9h,000h,000h,0bdh,000h,000h,0b9h,000h,000h,09ah,000h	; 966b  ..~.............
	defb 000h,08dh,000h,000h,0b9h,000h,000h,0b5h,000h,000h,05ah,0f7h,0e0h,03eh,0f2h,0deh	; 967b  ..........Z..>..
	defb 0bah,08dh,07ch,007h,0efh,0b5h,000h,000h,0adh,000h,000h,09dh,000h,000h,0b1h,000h	; 968b  ..|.............
	defb 000h,055h,000h,000h,0bdh,000h,000h,0bdh,000h,000h,075h,06dh,0b0h,01eh,073h,07fh	; 969b  .U........um..s.
	defb 07fh,04eh,078h,00dh,0b6h,0f9h,000h,000h,0bdh,000h,000h,0bdh,000h,000h,0aah,000h	; 96ab  .Nx.............
	defb 000h,089h,000h,000h,081h,000h,000h,081h,000h,000h,068h,0ffh,0fch,00fh,065h,0e7h	; 96bb  ..........h...e.
	defb 0e6h,0a6h,0f0h,03fh,0fdh,06dh,000h,000h,081h,000h,000h,081h,000h,000h,091h,000h	; 96cb  ...?.m..........
	defb 000h,085h,000h,000h,0ffh,000h,000h,0ffh,000h,000h,059h,055h,081h,002h,02bh,091h	; 96db  ..........YU..+.
	defb 089h,0d4h,040h,000h,000h,001h,000h,000h,0ffh,000h,000h,0ffh,000h,000h,0a1h,000h	; 96eb  ..@.............
	defb 005h,00ah,0ffh,0ffh,000h,000h,000h,000h,000h,000h,068h,000h,03ch,0c0h,02fh,000h	; 96fb  ..........h.<./.
	defb 000h,0b4h,002h,000h,000h,000h,000h,000h,000h,007h,083h,081h,000h,01fh,050h,0a0h	; 970b  ..............P.
	defb 01ah,005h,000h,001h,007h,0ffh,0ffh,0ffh,0ffh,0fdh,054h,0aah,072h,070h,016h,001h	; 971b  ..........T.rp..
	defb 000h,068h,00eh,03ch,07ch,03eh,07ch,03ch,07dh,0f3h,079h,07ch,0ffh,0e0h,0a0h,058h	; 972b  .h.<|>|<}.y|...X
	defb 061h,002h,0ebh,06dh,01fh,0ffh,0ffh,0ffh,0ffh,0f2h,06ah,0aah,0bdh,068h,01ch,002h	; 973b  a..m......j..h..
	defb 080h,038h,016h,066h,066h,060h,066h,066h,05bh,00eh,0cch,0c1h,01ch,017h,040h,086h	; 974b  .8.ff`ff[.....@.
	defb 0c6h,0c1h,051h,0f9h,07fh,0ffh,0ffh,0ffh,0ffh,0cdh,056h,0aah,09fh,07ch,00ch,001h	; 975b  ..Q.......V..|..
	defb 000h,030h,03eh,066h,066h,078h,066h,066h,035h,0e5h,08ch,0f3h,0b1h,0fah,083h,063h	; 976b  .0>ffxff5......c
	defb 08bh,0b0h,0f8h,0bdh,000h,000h,000h,000h,000h,000h,06ah,0aah,0abh,05ch,00ch,01ah	; 977b  ..........j..\..
	defb 0b0h,030h,07ah,066h,07ch,060h,07ch,07eh,05ch,031h,08ch,0c5h,0b3h,0bfh,00dh,0d1h	; 978b  .0zf|`|~\1......
	defb 08fh,0ech,05bh,0d5h,01ah,0aah,0aah,0aah,0aah,0a0h,052h,000h,095h,076h,006h,034h	; 979b  ..[.......R..v.4
	defb 05ch,060h,056h,066h,060h,060h,066h,066h,07bh,0e6h,0f8h,0cfh,0b2h,0ech,037h,0f1h	; 97ab  \`Vf``ff{.....7.
	defb 087h,0bbh,036h,0f9h,005h,055h,055h,055h,055h,057h,064h,0aah,042h,06eh,002h,05ah	; 97bb  ..6..UUUUWd.Bn.Z
	defb 0bah,040h,0fah,03ch,060h,03eh,066h,066h,07ch,00fh,003h,01eh,0c5h,058h,0ddh,0e1h	; 97cb  .@.<`>ff|....X..
	defb 085h,08eh,0cdh,05dh,000h,000h,000h,000h,000h,000h,048h,000h,03ch,095h,001h,02ch	; 97db  ...]......H.<..,
	defb 074h,080h,0b2h,000h,000h,000h,000h,000h,05fh,0b5h,0feh,0e9h,07ah,0e3h,071h,0a1h	; 97eb  t......._...z.q.
	defb 042h,0e7h,0b2h,0a9h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,069h,055h,041h,03bh,080h,010h	; 97fb  B.........iUA;..
	defb 008h,005h,041h,000h,000h,000h,000h,000h,0a4h,06fh,055h,054h,095h,04dh,0e7h,042h	; 980b  ..A......oUT.M.B
	defb 031h,0d3h,0ech,054h,000h,000h,000h,000h,000h,000h,048h,0a9h,02eh,0cch,0d0h,06bh	; 981b  1..T......H....k
	defb 0d6h,00bh,022h,09ah,0f5h,0edh,0deh,0dfh,05ah,0bdh,0eeh,0eah,02ah,037h,0cbh,08ch	; 982b  ..".....Z...*7..
	defb 00ch,0e9h,0fbh,00ah,0edh,0ebh,06eh,0a5h,0adh,094h,055h,010h,0e5h,031h,068h,035h	; 983b  ......n...U..1h5
	defb 06ch,000h,08ch,025h,00bh,05ah,02bh,0b5h,0a5h,056h,0d5h,095h,050h,0dfh,097h,030h	; 984b  l..%.Z+..V..P..0
	defb 003h,03ch,0fch,0a0h,053h,057h,0bdh,00bh,004h,008h,042h,02dh,05ah,0cah,080h,040h	; 985b  .<..SW....B-Z..@
	defb 002h,001h,053h,05ah,0b4h,0adh,010h,0c8h,0d0h,0bdh,0eah,0cah,005h,03fh,03ch,0c0h	; 986b  ..SZ.........?<.
	defb 000h,0cfh,078h,00dh,024h,0bah,0d0h,001h,0b0h,0d3h,07eh,0d2h,005h,004h,000h,03dh	; 987b  ..x.$.....~....=
	defb 0bch,000h,020h,0a0h,04bh,072h,0cbh,00dh,080h,00bh,05dh,024h,0b0h,01eh,0f3h,000h	; 988b  .. .Kr....]$....
	defb 000h,033h,0f0h,03ah,0cbh,04dh,000h,000h,0cbh,02ch,000h,000h,000h,000h,000h,02ah	; 989b  .3.:.M...,.....*
	defb 0d4h,000h,000h,000h,000h,020h,034h,0d3h,000h,000h,0b2h,0d3h,05ch,00fh,0cch,000h	; 98ab  ..... 4.....\...
	defb 000h,00ch,0d8h,0e0h,030h,000h,000h,000h,004h,000h,0bfh,000h,000h,000h,000h,015h	; 98bb  ....0...........
	defb 068h,000h,000h,000h,000h,000h,000h,020h,000h,000h,000h,00ch,007h,01bh,030h,000h	; 98cb  h...... ......0.
	defb 000h,003h,07fh,080h,000h,000h,000h,000h,000h,000h,055h,000h,000h,000h,000h,004h	; 98db  ..........U.....
	defb 0e0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,0feh,0c0h,000h	; 98eb  ................

; ----------------------------------------------------------------------
; DATOS marcador_colores: Sus colores
;   0x98fb..0x99bb  (192 bytes)
DATA_marcador_colores:
	defb 0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,081h,081h,081h,041h,041h	; 98fb  ..............AA
	defb 041h,041h,081h,081h,081h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h	; 990b  AA..............
	defb 0a1h,0a1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,081h,081h,081h,091h,091h	; 991b  ................
	defb 091h,091h,081h,081h,081h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0a1h,0a1h	; 992b  ................
	defb 0a1h,0a1h,071h,071h,0b1h,071h,071h,0b1h,071h,071h,0b1h,0b1h,081h,081h,091h,091h	; 993b  ..qq.qq.qq......
	defb 091h,091h,081h,081h,0b1h,0b1h,001h,001h,0b1h,001h,001h,0b1h,001h,001h,0a1h,0a1h	; 994b  ................
	defb 0a1h,0a1h,061h,061h,0b1h,061h,061h,0b1h,061h,061h,0f1h,0b1h,0b1h,081h,091h,091h	; 995b  ..aa.aa.aa......
	defb 091h,091h,081h,0b1h,0b1h,0b1h,001h,001h,0b1h,001h,001h,0b1h,001h,001h,0a1h,0a1h	; 996b  ................
	defb 0a1h,0a1h,0b1h,0b1h,071h,071h,071h,071h,071h,071h,0f1h,071h,0d1h,0b1h,091h,081h	; 997b  ....qqqqqq.q....
	defb 081h,091h,0b1h,0f8h,0f8h,0f8h,0f8h,0f8h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0a1h,0a1h	; 998b  ................
	defb 0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0e1h,0a1h,0a1h,0a1h,0a1h,091h	; 999b  ................
	defb 091h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h	; 99ab  ................

; ----------------------------------------------------------------------
; DATOS vacio_del_final: Sin usar: 0xFF
;   0x99bb..0xa800  (3653 bytes)
DATA_vacio_del_final:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 99bb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 99cb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 99db  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 99eb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 99fb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9a0b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9a1b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9a2b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9a3b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9a4b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9a5b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9a6b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9a7b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9a8b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9a9b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9aab  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9abb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9acb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9adb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9aeb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9afb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9b0b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9b1b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9b2b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9b3b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9b4b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9b5b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9b6b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9b7b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9b8b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9b9b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9bab  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9bbb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9bcb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9bdb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9beb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9bfb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9c0b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9c1b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9c2b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9c3b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9c4b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9c5b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9c6b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9c7b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9c8b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9c9b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9cab  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9cbb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9ccb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9cdb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9ceb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9cfb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9d0b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9d1b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9d2b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9d3b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9d4b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9d5b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9d6b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9d7b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9d8b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9d9b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9dab  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9dbb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9dcb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9ddb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9deb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9dfb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9e0b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9e1b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9e2b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9e3b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9e4b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9e5b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9e6b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9e7b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9e8b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9e9b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9eab  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9ebb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9ecb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9edb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9eeb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9efb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9f0b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9f1b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9f2b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9f3b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9f4b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9f5b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9f6b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9f7b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9f8b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9f9b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9fab  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9fbb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9fcb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9fdb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9feb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9ffb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a00b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a01b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a02b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a03b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a04b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a05b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a06b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a07b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a08b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a09b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a0ab  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a0bb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a0cb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a0db  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a0eb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a0fb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a10b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a11b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a12b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a13b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a14b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a15b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a16b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a17b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a18b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a19b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a1ab  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a1bb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a1cb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a1db  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a1eb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a1fb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a20b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a21b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a22b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a23b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a24b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a25b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a26b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a27b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a28b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a29b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a2ab  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a2bb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a2cb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a2db  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a2eb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a2fb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a30b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a31b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a32b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a33b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a34b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a35b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a36b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a37b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a38b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a39b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a3ab  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a3bb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a3cb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a3db  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a3eb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a3fb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a40b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a41b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a42b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a43b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a44b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a45b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a46b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a47b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a48b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a49b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a4ab  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a4bb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a4cb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a4db  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a4eb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a4fb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a50b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a51b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a52b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a53b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a54b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a55b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a56b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a57b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a58b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a59b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a5ab  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a5bb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a5cb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a5db  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a5eb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a5fb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a60b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a61b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a62b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a63b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a64b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a65b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a66b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a67b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a68b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a69b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a6ab  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a6bb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a6cb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a6db  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a6eb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a6fb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a70b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a71b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a72b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a73b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a74b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a75b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a76b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a77b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a78b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a79b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a7ab  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a7bb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a7cb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a7db  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a7eb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh	; a7fb
