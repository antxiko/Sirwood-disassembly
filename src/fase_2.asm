; ==========================================================================
; SIRWOOD - MSX (Opera Soft) - la segunda fase, la cueva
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
l859dh:	equ 0x0859d
l8b4fh:	equ 0x08b4f

; ----------------------------------------------------------------------
; DATOS jp_viejo: Un salto a 0xC000 que no se usa
;   0x0100..0x0103  (3 bytes)
DATA_jp_viejo:
	defb 0c3h,000h,0c0h	; 0100

; ======================================================================
; CODIGO 0x0103..0x011c  (25 bytes)
; ======================================================================


entrada:		; La pantalla, el record, y a la portada
	di			;0103   ; sin interrupciones mientras: ancho, alto y colores
	ld sp,09838h		;0104   ; ancho, alto y colores
	call prepara_todo		;0107   ; variables, pantalla y marcador
	call puntos_de_la_otra_fase		;010a   ; los que hubiera en 0x0080, detras de AIGOR
otra_vez:		; Una partida mas, o la portada
	ld sp,09838h		;010d   ; ancho, alto y colores
	call empieza		;0110   ; la portada o el juego
vuelta:		; Llama una y otra vez a la rutina de cada imagen
	call salta_al_estado		;0113   ; salta a la rutina que diga 0x011C
	jr vuelta		;0116   ; llama una y otra vez a la rutina de cada imagen
salta_al_estado:		; Salta a la rutina que diga 0x011C
	ld hl,(0011ch)		;0118   ; la rutina de cada vuelta
	jp (hl)			;011b   ; salta a la rutina de cada vuelta

; ----------------------------------------------------------------------
; DATOS la_rutina_de_cada_vuelta: La rutina de cada vuelta
;   0x011c..0x011e  (2 bytes)
DATA_la_rutina_de_cada_vuelta:
	defb 032h,001h	; 011c

; ======================================================================
; CODIGO 0x011e..0x02bd  (415 bytes)
; ======================================================================


empieza:		; La portada o el juego
	call cuantas_filas_hay		;011e   ; el alto, entre ocho
	call partida_nueva		;0121   ; puntos, energia y zona, al principio
	call musica_en_marcha		;0124   ; las tres partituras
	call pon_a_los_primeros		;0127   ; el heroe, o los letreros de la portada
	ld a,(09726h)		;012a   ; la portada (0) o el juego (1)
	or a			;012d   ; la portada (0) o el juego (1): es cero?
	jp nz,entra_en_la_zona		;012e   ; no: pone los que tocan en esa zona
	ret			;0131   ; fin de empieza
suelto_pausa:		; Miraria la pausa; nadie lo llama
	ld a,(091a3h)		;0132   ; las teclas de ahora
	ld (091a4h),a		;0135   ; guarda las teclas de antes
	call lee_mando		;0138   ; teclas y palancas, a la vez
	call mira_pausa		;013b   ; abandonar y parar
	call una_imagen		;013e   ; mueve a todos, el decorado, y a la pantalla
	ld e,000h		;0141
	jr suelto_pausa_1		;0143   ; adelante, a 0x0145: cuadros que han pasado
suelto_pausa_1:
	ld a,(091b3h)		;0145   ; cuadros que han pasado
	cp e			;0148   ; cuadros que han pasado, contra E
	jr c,suelto_pausa_1		;0149   ; si: atras, a 0x0145: cuadros que han pasado
	xor a			;014b   ; A a cero, para cuadros que han pasado
	ld (091b3h),a		;014c   ; guarda cuadros que han pasado
	ret			;014f   ; fin de suelto_pausa
partida_nueva:		; Puntos, energia y zona, al principio
	xor a			;0150   ; A a cero, para los objetos cogidos
	ld (09732h),a		;0151   ; guarda los objetos cogidos
	ld (09727h),a		;0154   ; guarda la zona del nivel
	ld (09728h),a		;0157   ; guarda la zona de los que se quedan
	ld a,001h		;015a   ; 1, para el arma del heroe
	ld (0972eh),a		;015c   ; guarda el arma del heroe
	ld a,009h		;015f   ; 9, para cuantas lineas de abajo van a oscuras
	ld (09733h),a		;0161   ; guarda cuantas lineas de abajo van a oscuras, en caracteres
	ld hl,00000h		;0164
	ld (0972fh),hl		;0167   ; guarda tope por la izquierda: ya no se vuelve atras
	ld (07a48h),hl		;016a   ; guarda X de la ventana
	ld a,030h		;016d   ; 0x30, para la energia
	ld (09731h),a		;016f   ; guarda la energia
	ld hl,(002bdh)		;0172   ; donde se dejan los puntos de la fase anterior
	ld (09734h),hl		;0175   ; guarda los puntos
	call pinta_los_puntos		;0178   ; los puntos y el record
	call pinta_la_energia		;017b   ; la raya, de derecha a izquierda
	jp borra_los_objetos		;017e   ; los seis huecos
limpia_fichas:		; Las fichas desde HL, a cero
	ld e,l			;0181
	ld d,h			;0182
	inc de			;0183   ; DE al byte siguiente, para la proxima
	push hl			;0184   ; guarda HL: hace falta para otra cosa (la marca de despues de las fichas)
	ld c,e			;0185
	ld b,d			;0186
	ld hl,096eeh		;0187   ; la marca de despues de las fichas
	or a			;018a   ; sin acarreo, para restar bien
	sbc hl,bc		;018b   ; la marca de despues de las fichas - BC
	ld c,l			;018d   ; la marca de despues de las fichas, byte bajo, a C
	ld b,h			;018e   ; la marca de despues de las fichas, byte alto, a B
	pop hl			;018f   ; HL otra vez: la marca de antes de las fichas
	ld (hl),000h		;0190
	ldir		;0192   ; copia BC bytes de HL a DE
	ld a,0ffh		;0194   ; 0xFF, para la marca de antes de las fichas
	ld (0953eh),a		;0196   ; guarda la marca de antes de las fichas
	ld (096eeh),a		;0199   ; guarda la marca de despues de las fichas
	ret			;019c   ; fin de limpia_fichas
quita_a_todos:		; Los que no son fijos
	ld b,00ch		;019d   ; 12 vueltas
	ld iy,0956eh		;019f   ; las fichas de los demas
quita_a_todos_1:
	ld a,(iy+000h)		;01a3   ; marcas de la ficha
	bit 7,a		;01a6   ; en uso?
	jr z,quita_a_todos_3		;01a8   ; no: adelante, a 0x01BA: lo mismo, en BC
	bit 5,a		;01aa   ; sin pintar?
	jr nz,quita_a_todos_3		;01ac   ; si: adelante, a 0x01BA: lo mismo, en BC
	bit 6,a		;01ae   ; no se ve en la ventana?
	jr nz,quita_a_todos_3		;01b0   ; si: adelante, a 0x01BA: lo mismo, en BC
quita_a_todos_2:
	ld de,00018h		;01b2   ; 24: para sumarlo
	add iy,de		;01b5   ; IY, 24 mas: a lo que sigue
	djnz quita_a_todos_1		;01b7   ; repite desde 0x01A3, 12 vueltas: marcas de la ficha
	ret			;01b9   ; fin de quita_a_todos
quita_a_todos_3:
	call tamano_a_bc		;01ba   ; lo mismo, en BC
	res 7,(iy+000h)		;01bd   ; quita la marca: en uso
	jr quita_a_todos_2		;01c1   ; atras, a 0x01B2
mira_pausa:		; Abandonar y parar
	ld a,(091a3h)		;01c3   ; las teclas de ahora
	bit 7,a		;01c6   ; abandonar?
	jr nz,acaba_el_programa		;01c8   ; si: pasa a la portada, o al reves
	bit 6,a		;01ca   ; parar?
	ret z			;01cc   ; sale de mira_pausa si es cero
	call espera_soltar		;01cd   ; hasta que se suelte
	call espera_pausa		;01d0   ; hasta que se vuelva a pulsar
espera_soltar:		; Hasta que se suelte
	call lee_mando		;01d3   ; teclas y palancas, a la vez
	bit 6,a		;01d6   ; bit 6 de las teclas?
	jr nz,espera_soltar		;01d8   ; si: hasta que se suelte
	ret			;01da   ; fin de espera_soltar
espera_pausa:		; Hasta que se vuelva a pulsar
	call lee_mando		;01db   ; teclas y palancas, a la vez
	bit 6,a		;01de   ; bit 6 de las teclas?
	jr z,espera_pausa		;01e0   ; no: hasta que se vuelva a pulsar
	ret			;01e2   ; fin de espera_pausa
acaba_el_programa:		; Pasa a la portada, o al reves
	xor a			;01e3   ; A a cero, para si nadie toca al heroe
	ld (09729h),a		;01e4   ; guarda si nadie toca al heroe: no lo enciende ninguna rutina
	inc a			;01e7
	ld (09726h),a		;01e8   ; guarda la portada (0) o el juego (1)
cambia_de_modo:		; De la portada al juego, y al reves
	ld a,(09726h)		;01eb   ; la portada (0) o el juego (1)
	xor 001h		;01ee   ; la portada (0) o el juego (1), con los bits de 1 del reves
	ld (09726h),a		;01f0   ; guarda la portada (0) o el juego (1)
	jp otra_vez		;01f3   ; una partida mas, o la portada
entra_en_la_zona:		; Pone los que tocan en esa zona
	ld a,(09727h)		;01f6   ; la zona del nivel
	ld de,00003h		;01f9   ; lo que se multiplica: 3
	call multiplica		;01fc   ; HL = A x DE
	ex de,hl			;01ff   ; HL pasa a DE: HL = A x DE
	ld iy,047d4h		;0200   ; la lista de cada zona
	add iy,de		;0204   ; IY, 3 mas: a lo que sigue
	ld a,(iy+002h)		;0206   ; las capas
	ld (0972dh),a		;0209   ; guarda el dato de la zona, que no mira nadie
	push iy		;020c   ; guarda IY mientras llama a quita_a_todos
	call quita_a_todos		;020e   ; los que no son fijos
	pop iy		;0211   ; IY otra vez: la lista de fichas
	ld l,(iy+000h)		;0213   ; la lista de fichas
	ld h,(iy+001h)		;0216   ; la lista, byte alto
	ld (07a68h),hl		;0219   ; guarda la lista de fichas que se esta poniendo
	ld a,002h		;021c   ; desde que ficha: 2
	jp pon_la_lista		;021e   ; los de la lista IX, en las fichas o en la reserva
pon_a_los_primeros:		; El heroe, o los letreros de la portada
	ld hl,09556h		;0221   ; la ficha del heroe
	call limpia_fichas		;0224   ; las fichas desde HL, a cero
	ld hl,047f6h		;0227   ; 2 fichas
	ld de,00090h		;022a
	ld c,0c0h		;022d
	ld a,(09726h)		;022f   ; la portada (0) o el juego (1)
	or a			;0232   ; la portada (0) o el juego (1): es cero?
	jr z,pon_a_los_primeros_1		;0233   ; si: adelante, a 0x0240: marcas de la ventana
	call silencio		;0235   ; las tres voces, a nada
	ld hl,047efh		;0238   ; 1 fichas
	ld de,00020h		;023b
	ld c,040h		;023e
pon_a_los_primeros_1:
	ld a,c			;0240   ; desde que ficha para pon_la_lista
	ld (07a43h),a		;0241   ; guarda marcas de la ventana
	ld (07a68h),hl		;0244   ; guarda la lista de fichas que se esta poniendo
	ld (07a4ah),de		;0247   ; guarda Y de la ventana
	xor a			;024b   ; A a cero, para los de la lista IX, en las fichas o en la reserva
	jp pon_la_lista		;024c   ; los de la lista IX, en las fichas o en la reserva
silencio:		; Las tres voces, a nada
	ld hl,090c9h		;024f   ; apaga el volumen y acaba
	ld de,090c9h		;0252   ; apaga el volumen y acaba
	ld bc,090c9h		;0255
	jp pon_musica		;0258   ; HL, DE y BC, las tres partituras
musica_en_marcha:		; Las tres partituras
	ld hl,08f7ah		;025b   ; la musica, canal A
	ld de,09083h		;025e   ; la musica, canal B
	ld bc,09011h		;0261
	jp pon_musica		;0264   ; HL, DE y BC, las tres partituras
suelto_deja_los_puntos:		; Escribiria AIGOR, los puntos y el record en 0x0080, para la fase siguiente. No lo llama nadie
	ld bc,00005h		;0267   ; 5 bytes
	ld hl,002bfh		;026a   ; AIGOR
	ld de,00080h		;026d
	ldir		;0270   ; copia AIGOR
	push de			;0272   ; DE pasa a IY
	pop iy		;0273   ; y ya esta en IY
	ld hl,(09734h)		;0275   ; los puntos
	ld (iy+000h),l		;0278   ; guarda los puntos
	ld (iy+001h),h		;027b   ; guarda los puntos, byte alto
	ld hl,(09736h)		;027e   ; el record
	ld (iy+002h),l		;0281   ; guarda el record
	ld (iy+003h),h		;0284   ; guarda el record, byte alto
	ret			;0287   ; fin de suelto_deja_los_puntos
puntos_de_la_otra_fase:		; Los que hubiera en 0x0080, detras de AIGOR
	ld hl,00000h		;0288
	ld (002bdh),hl		;028b   ; guarda donde se dejan los puntos de la fase anterior
	ld (09734h),hl		;028e   ; guarda los puntos
	ld (09736h),hl		;0291   ; guarda el record
	ld b,005h		;0294   ; 5 vueltas
	ld hl,002bfh		;0296   ; AIGOR
	ld iy,00080h		;0299
puntos_de_la_otra_fase_1:
	ld a,(iy+000h)		;029d   ; los puntos
	cp (hl)			;02a0   ; los puntos, contra AIGOR
	ret nz			;02a1   ; sale de puntos_de_la_otra_fase si no es igual (los puntos)
	inc hl			;02a2   ; HL al byte siguiente de AIGOR
	inc iy		;02a3   ; IY al byte siguiente: los puntos
	djnz puntos_de_la_otra_fase_1		;02a5   ; repite desde 0x029D, 5 vueltas: los puntos
	ld l,(iy+000h)		;02a7   ; los puntos
	ld h,(iy+001h)		;02aa   ; los puntos, byte alto
	ld (09734h),hl		;02ad   ; guarda los puntos
	ld (002bdh),hl		;02b0   ; guarda donde se dejan los puntos de la fase anterior
	ld l,(iy+002h)		;02b3   ; el record
	ld h,(iy+003h)		;02b6   ; el record, byte alto
	ld (09736h),hl		;02b9   ; guarda el record
	ret			;02bc   ; fin de puntos_de_la_otra_fase

; ----------------------------------------------------------------------
; DATOS donde_se_dejan_los_puntos_de_la_fase_a: Donde se dejan los puntos de
;   la fase anterior
;   0x02bd..0x02bf  (2 bytes)
DATA_donde_se_dejan_los_puntos_de_la_fase_a:
	defb 0ffh,0ffh	; 02bd

; ----------------------------------------------------------------------
; DATOS marca_aigor: AIGOR: la marca que se busca en 0x0080
;   0x02bf..0x02c4  (5 bytes)
DATA_marca_aigor:
	defb 041h,049h,047h,04fh,052h	; 02bf

; ----------------------------------------------------------------------
; DATOS figura_02C4: el tipo 0: 1 piezas
;   0x02c4..0x02c7  (3 bytes)
DATA_figura_02C4:
	defb 081h,0c7h,002h	; 02c4

; ----------------------------------------------------------------------
; DATOS piezas_02C7: Las de el tipo 0: Y, X, X del reves y dibujo
;   0x02c7..0x02cc  (5 bytes)
DATA_piezas_02C7:
	defb 008h,000h,000h,081h,024h	; 02c7

; ----------------------------------------------------------------------
; DATOS figura_02CC: el tipo 0: 1 piezas
;   0x02cc..0x02cf  (3 bytes)
DATA_figura_02CC:
	defb 081h,0cfh,002h	; 02cc

; ----------------------------------------------------------------------
; DATOS piezas_02CF: Las de el tipo 0: Y, X, X del reves y dibujo
;   0x02cf..0x02d4  (5 bytes)
DATA_piezas_02CF:
	defb 000h,008h,0f8h,03fh,023h	; 02cf

; ----------------------------------------------------------------------
; DATOS figura_02D4: el tipo 0: 1 piezas
;   0x02d4..0x02d7  (3 bytes)
DATA_figura_02D4:
	defb 081h,0d7h,002h	; 02d4

; ----------------------------------------------------------------------
; DATOS piezas_02D7: Las de el tipo 0: Y, X, X del reves y dibujo
;   0x02d7..0x02dc  (5 bytes)
DATA_piezas_02D7:
	defb 008h,000h,000h,083h,025h	; 02d7

; ----------------------------------------------------------------------
; DATOS figura_02DC: el tipo 2: 2 piezas
;   0x02dc..0x02df  (3 bytes)
DATA_figura_02DC:
	defb 082h,0dfh,002h	; 02dc

; ----------------------------------------------------------------------
; DATOS piezas_02DF: Las de el tipo 2: Y, X, X del reves y dibujo
;   0x02df..0x02e9  (10 bytes)
DATA_piezas_02DF:
	defb 000h,000h,000h,02bh,010h,004h,0fch,000h,0e9h,00fh	; 02df  ...+......

; ----------------------------------------------------------------------
; DATOS figura_02E9: el tipo 2: 2 piezas
;   0x02e9..0x02ec  (3 bytes)
DATA_figura_02E9:
	defb 082h,0ech,002h	; 02e9

; ----------------------------------------------------------------------
; DATOS piezas_02EC: Las de el tipo 2: Y, X, X del reves y dibujo
;   0x02ec..0x02f6  (10 bytes)
DATA_piezas_02EC:
	defb 000h,000h,000h,02bh,010h,004h,0fch,000h,08dh,010h	; 02ec  ...+......

; ----------------------------------------------------------------------
; DATOS figura_02F6: el tipo 2: 2 piezas
;   0x02f6..0x02f9  (3 bytes)
DATA_figura_02F6:
	defb 082h,0f9h,002h	; 02f6

; ----------------------------------------------------------------------
; DATOS piezas_02F9: Las de el tipo 2: Y, X, X del reves y dibujo
;   0x02f9..0x0303  (10 bytes)
DATA_piezas_02F9:
	defb 000h,000h,000h,02bh,010h,004h,0fch,000h,0cfh,010h	; 02f9  ...+......

; ----------------------------------------------------------------------
; DATOS cadena_0303: el tipo 3: las piezas las lleva la ficha
;   0x0303..0x0304  (1 bytes)
DATA_cadena_0303:
	defb 0c0h	; 0303

; ----------------------------------------------------------------------
; DATOS colgantes_0304: Los dibujos de lo que cuelga: el eslabon y la punta
;   0x0304..0x0312  (14 bytes)
DATA_colgantes_0304:
	defb 0e7h,01eh,055h,01eh,0c3h,01dh,09fh,01ch,09fh,01ch,00dh,01ch,031h,01dh	; 0304  ..U.........1.

; ----------------------------------------------------------------------
; DATOS figura_0312: el tipo 4: 9 piezas
;   0x0312..0x0315  (3 bytes)
DATA_figura_0312:
	defb 089h,015h,003h	; 0312

; ----------------------------------------------------------------------
; DATOS piezas_0315: Las de el tipo 4: Y, X, X del reves y dibujo
;   0x0315..0x0342  (45 bytes)
DATA_piezas_0315:
	defb 000h,0f0h,000h,095h,029h,000h,000h,000h,053h,029h,000h,010h,000h,08dh,028h,000h	; 0315  ....)...S)....(.
	defb 020h,000h,0d7h,029h,000h,030h,000h,0d7h,029h,000h,048h,000h,019h,02ah,000h,058h	; 0325   ..).0..).H..*.X
	defb 000h,009h,028h,000h,068h,000h,053h,029h,000h,078h,000h,08dh,028h	; 0335  ..(.h.S).x..(

; ----------------------------------------------------------------------
; DATOS cadena_0342: el tipo 5: las piezas las lleva la ficha
;   0x0342..0x0343  (1 bytes)
DATA_cadena_0342:
	defb 0c0h	; 0342

; ----------------------------------------------------------------------
; DATOS colgantes_0343: Los dibujos de lo que cuelga: el eslabon y la punta
;   0x0343..0x0353  (16 bytes)
DATA_colgantes_0343:
	defb 0cfh,028h,0c7h,027h,08dh,028h,04bh,028h,05bh,02ah,053h,029h,08dh,028h,011h,029h	; 0343  .(.'.(K([*S).(.)

; ----------------------------------------------------------------------
; DATOS figura_0353: el tipo 29: 9 piezas
;   0x0353..0x0356  (3 bytes)
DATA_figura_0353:
	defb 089h,056h,003h	; 0353

; ----------------------------------------------------------------------
; DATOS piezas_0356: Las de el tipo 29: Y, X, X del reves y dibujo
;   0x0356..0x0383  (45 bytes)
DATA_piezas_0356:
	defb 000h,000h,000h,09dh,02ah,000h,010h,000h,08dh,028h,000h,020h,000h,011h,029h,000h	; 0356  ....*....(. ..).
	defb 030h,000h,08dh,028h,000h,040h,000h,09dh,02ah,020h,008h,000h,0cfh,028h,020h,018h	; 0366  0..(.@..* ...( .
	defb 000h,011h,029h,020h,028h,000h,08dh,028h,020h,038h,000h,053h,029h	; 0376  ..) (..( 8.S)

; ----------------------------------------------------------------------
; DATOS cadena_0383: el tipo 5: las piezas las lleva la ficha
;   0x0383..0x0384  (1 bytes)
DATA_cadena_0383:
	defb 080h	; 0383

; ----------------------------------------------------------------------
; DATOS colgantes_0384: Los dibujos de lo que cuelga: el eslabon y la punta
;   0x0384..0x0388  (4 bytes)
DATA_colgantes_0384:
	defb 0dfh,02ah,0dfh,02ah	; 0384

; ----------------------------------------------------------------------
; DATOS cadena_0388: el tipo 5: las piezas las lleva la ficha
;   0x0388..0x0389  (1 bytes)
DATA_cadena_0388:
	defb 080h	; 0388

; ----------------------------------------------------------------------
; DATOS colgantes_0389: Los dibujos de lo que cuelga: el eslabon y la punta
;   0x0389..0x038d  (4 bytes)
DATA_colgantes_0389:
	defb 04fh,02bh,04fh,02bh	; 0389

; ----------------------------------------------------------------------
; DATOS cadena_038D: el tipo 5: las piezas las lleva la ficha
;   0x038d..0x038e  (1 bytes)
DATA_cadena_038D:
	defb 080h	; 038d

; ----------------------------------------------------------------------
; DATOS colgantes_038E: Los dibujos de lo que cuelga: el eslabon y la punta
;   0x038e..0x0392  (4 bytes)
DATA_colgantes_038E:
	defb 0bfh,02bh,0bfh,02bh	; 038e

; ----------------------------------------------------------------------
; DATOS figura_0392: el tipo 10: 2 piezas
;   0x0392..0x0395  (3 bytes)
DATA_figura_0392:
	defb 082h,095h,003h	; 0392

; ----------------------------------------------------------------------
; DATOS piezas_0395: Las de el tipo 10: Y, X, X del reves y dibujo
;   0x0395..0x039f  (10 bytes)
DATA_piezas_0395:
	defb 001h,000h,000h,09fh,014h,018h,000h,0f0h,061h,015h	; 0395  ........a.

; ----------------------------------------------------------------------
; DATOS figura_039F: el tipo 10: 2 piezas
;   0x039f..0x03a2  (3 bytes)
DATA_figura_039F:
	defb 082h,0a2h,003h	; 039f

; ----------------------------------------------------------------------
; DATOS piezas_03A2: Las de el tipo 10: Y, X, X del reves y dibujo
;   0x03a2..0x03ac  (10 bytes)
DATA_piezas_03A2:
	defb 000h,000h,000h,09fh,014h,018h,000h,0f0h,0c3h,015h	; 03a2  ..........

; ----------------------------------------------------------------------
; DATOS figura_03AC: el tipo 10: 2 piezas
;   0x03ac..0x03af  (3 bytes)
DATA_figura_03AC:
	defb 082h,0afh,003h	; 03ac

; ----------------------------------------------------------------------
; DATOS piezas_03AF: Las de el tipo 10: Y, X, X del reves y dibujo
;   0x03af..0x03b9  (10 bytes)
DATA_piezas_03AF:
	defb 001h,000h,000h,09fh,014h,018h,000h,0f0h,025h,016h	; 03af  ........%.

; ----------------------------------------------------------------------
; DATOS figura_03B9: el tipo 14: 2 piezas
;   0x03b9..0x03bc  (3 bytes)
DATA_figura_03B9:
	defb 082h,0bch,003h	; 03b9

; ----------------------------------------------------------------------
; DATOS piezas_03BC: Las de el tipo 14: Y, X, X del reves y dibujo
;   0x03bc..0x03c6  (10 bytes)
DATA_piezas_03BC:
	defb 000h,000h,000h,011h,011h,000h,000h,018h,0e7h,011h	; 03bc  ..........

; ----------------------------------------------------------------------
; DATOS figura_03C6: el tipo 14: 2 piezas
;   0x03c6..0x03c9  (3 bytes)
DATA_figura_03C6:
	defb 082h,0c9h,003h	; 03c6

; ----------------------------------------------------------------------
; DATOS piezas_03C9: Las de el tipo 14: Y, X, X del reves y dibujo
;   0x03c9..0x03d3  (10 bytes)
DATA_piezas_03C9:
	defb 000h,000h,000h,011h,011h,0f8h,000h,018h,0a5h,011h	; 03c9  ..........

; ----------------------------------------------------------------------
; DATOS figura_03D3: el tipo 14: 2 piezas
;   0x03d3..0x03d6  (3 bytes)
DATA_figura_03D3:
	defb 082h,0d6h,003h	; 03d3

; ----------------------------------------------------------------------
; DATOS piezas_03D6: Las de el tipo 14: Y, X, X del reves y dibujo
;   0x03d6..0x03e0  (10 bytes)
DATA_piezas_03D6:
	defb 000h,000h,000h,011h,011h,0f8h,000h,018h,063h,011h	; 03d6  ........c.

; ----------------------------------------------------------------------
; DATOS cadena_03E0: el tipo 17: las piezas las lleva la ficha
;   0x03e0..0x03e1  (1 bytes)
DATA_cadena_03E0:
	defb 080h	; 03e0

; ----------------------------------------------------------------------
; DATOS colgantes_03E1: Los dibujos de lo que cuelga: el eslabon y la punta
;   0x03e1..0x03e5  (4 bytes)
DATA_colgantes_03E1:
	defb 00bh,018h,087h,016h	; 03e1

; ----------------------------------------------------------------------
; DATOS cadena_03E5: el tipo 17: las piezas las lleva la ficha
;   0x03e5..0x03e6  (1 bytes)
DATA_cadena_03E5:
	defb 080h	; 03e5

; ----------------------------------------------------------------------
; DATOS colgantes_03E6: Los dibujos de lo que cuelga: el eslabon y la punta
;   0x03e6..0x03ea  (4 bytes)
DATA_colgantes_03E6:
	defb 00bh,018h,049h,017h	; 03e6

; ----------------------------------------------------------------------
; DATOS cadena_03EA: el tipo 18: las piezas las lleva la ficha
;   0x03ea..0x03eb  (1 bytes)
DATA_cadena_03EA:
	defb 080h	; 03ea

; ----------------------------------------------------------------------
; DATOS colgantes_03EB: Los dibujos de lo que cuelga: el eslabon y la punta
;   0x03eb..0x03ef  (4 bytes)
DATA_colgantes_03EB:
	defb 031h,01ah,04dh,018h	; 03eb

; ----------------------------------------------------------------------
; DATOS cadena_03EF: el tipo 18: las piezas las lleva la ficha
;   0x03ef..0x03f0  (1 bytes)
DATA_cadena_03EF:
	defb 080h	; 03ef

; ----------------------------------------------------------------------
; DATOS colgantes_03F0: Los dibujos de lo que cuelga: el eslabon y la punta
;   0x03f0..0x03f4  (4 bytes)
DATA_colgantes_03F0:
	defb 031h,01ah,03fh,019h	; 03f0

; ----------------------------------------------------------------------
; DATOS figura_03F4: el tipo 20: 3 piezas
;   0x03f4..0x03f7  (3 bytes)
DATA_figura_03F4:
	defb 083h,0f7h,003h	; 03f4

; ----------------------------------------------------------------------
; DATOS piezas_03F7: Las de el tipo 20: Y, X, X del reves y dibujo
;   0x03f7..0x0406  (15 bytes)
DATA_piezas_03F7:
	defb 001h,010h,010h,08fh,006h,011h,000h,038h,081h,007h,018h,018h,010h,009h,005h	; 03f7  .......8.......

; ----------------------------------------------------------------------
; DATOS figura_0406: el tipo 20: 3 piezas
;   0x0406..0x0409  (3 bytes)
DATA_figura_0406:
	defb 083h,009h,004h	; 0406

; ----------------------------------------------------------------------
; DATOS piezas_0409: Las de el tipo 20: Y, X, X del reves y dibujo
;   0x0409..0x0418  (15 bytes)
DATA_piezas_0409:
	defb 000h,010h,010h,08fh,006h,010h,000h,038h,081h,007h,018h,018h,010h,08bh,005h	; 0409  .......8.......

; ----------------------------------------------------------------------
; DATOS figura_0418: el tipo 20: 3 piezas
;   0x0418..0x041b  (3 bytes)
DATA_figura_0418:
	defb 083h,01bh,004h	; 0418

; ----------------------------------------------------------------------
; DATOS piezas_041B: Las de el tipo 20: Y, X, X del reves y dibujo
;   0x041b..0x042a  (15 bytes)
DATA_piezas_041B:
	defb 001h,010h,010h,08fh,006h,011h,000h,038h,081h,007h,018h,018h,010h,00dh,006h	; 041b  .......8.......

; ----------------------------------------------------------------------
; DATOS figura_042A: el tipo 24: 8 piezas
;   0x042a..0x042d  (3 bytes)
DATA_figura_042A:
	defb 088h,02dh,004h	; 042a

; ----------------------------------------------------------------------
; DATOS piezas_042D: Las de el tipo 24: Y, X, X del reves y dibujo
;   0x042d..0x0455  (40 bytes)
DATA_piezas_042D:
	defb 018h,018h,000h,0c9h,00ah,018h,030h,000h,0c9h,00ah,002h,000h,000h,0c3h,007h,002h	; 042d  ......0.........
	defb 018h,000h,085h,008h,0fah,040h,000h,0c7h,009h,018h,018h,000h,08dh,00bh,018h,030h	; 043d  .....@.........0
	defb 000h,08dh,00bh,0f2h,050h,000h,0a1h,004h	; 044d  ....P...

; ----------------------------------------------------------------------
; DATOS figura_0455: el tipo 24: 6 piezas
;   0x0455..0x0458  (3 bytes)
DATA_figura_0455:
	defb 086h,058h,004h	; 0455

; ----------------------------------------------------------------------
; DATOS piezas_0458: Las de el tipo 24: Y, X, X del reves y dibujo
;   0x0458..0x0476  (30 bytes)
DATA_piezas_0458:
	defb 000h,000h,000h,0c3h,007h,000h,018h,000h,085h,008h,0f8h,040h,000h,0c7h,009h,018h	; 0458  ...........@....
	defb 018h,000h,02bh,00bh,018h,030h,000h,02bh,00bh,0f2h,050h,000h,0a6h,004h	; 0468  ..+..0.+..P...

; ----------------------------------------------------------------------
; DATOS figura_0476: el tipo 24: 8 piezas
;   0x0476..0x0479  (3 bytes)
DATA_figura_0476:
	defb 088h,079h,004h	; 0476

; ----------------------------------------------------------------------
; DATOS piezas_0479: Las de el tipo 24: Y, X, X del reves y dibujo
;   0x0479..0x04a1  (40 bytes)
DATA_piezas_0479:
	defb 018h,018h,000h,08dh,00bh,018h,030h,000h,08dh,00bh,002h,000h,000h,0c3h,007h,002h	; 0479  ......0.........
	defb 018h,000h,085h,008h,0fah,040h,000h,0c7h,009h,018h,018h,000h,0c9h,00ah,018h,030h	; 0489  .....@.........0
	defb 000h,0c9h,00ah,0f2h,050h,000h,0a1h,004h	; 0499  ....P...

; ----------------------------------------------------------------------
; DATOS cadena_04A1: el tipo 24: las piezas las lleva la ficha
;   0x04a1..0x04a2  (1 bytes)
DATA_cadena_04A1:
	defb 080h	; 04a1

; ----------------------------------------------------------------------
; DATOS colgantes_04A2: Los dibujos de lo que cuelga: el eslabon y la punta
;   0x04a2..0x04a6  (4 bytes)
DATA_colgantes_04A2:
	defb 081h,00ch,0c3h,00ch	; 04a2

; ----------------------------------------------------------------------
; DATOS cadena_04A6: el tipo 24: las piezas las lleva la ficha
;   0x04a6..0x04a7  (1 bytes)
DATA_cadena_04A6:
	defb 080h	; 04a6

; ----------------------------------------------------------------------
; DATOS colgantes_04A7: Los dibujos de lo que cuelga: el eslabon y la punta
;   0x04a7..0x04ab  (4 bytes)
DATA_colgantes_04A7:
	defb 081h,00ch,0b5h,00dh	; 04a7

; ----------------------------------------------------------------------
; DATOS figura_04AB: el tipo 22: 6 piezas
;   0x04ab..0x04ae  (3 bytes)
DATA_figura_04AB:
	defb 086h,0aeh,004h	; 04ab

; ----------------------------------------------------------------------
; DATOS piezas_04AE: Las de el tipo 22: Y, X, X del reves y dibujo
;   0x04ae..0x04cc  (30 bytes)
DATA_piezas_04AE:
	defb 018h,010h,000h,0c9h,00ah,018h,028h,018h,0c9h,00ah,002h,000h,028h,01fh,00ch,002h	; 04ae  ......(.....(...
	defb 010h,000h,085h,008h,018h,010h,0f8h,08dh,00bh,018h,028h,010h,08dh,00bh	; 04be  ..........(...

; ----------------------------------------------------------------------
; DATOS figura_04CC: el tipo 22: 4 piezas
;   0x04cc..0x04cf  (3 bytes)
DATA_figura_04CC:
	defb 084h,0cfh,004h	; 04cc

; ----------------------------------------------------------------------
; DATOS piezas_04CF: Las de el tipo 22: Y, X, X del reves y dibujo
;   0x04cf..0x04e3  (20 bytes)
DATA_piezas_04CF:
	defb 000h,000h,028h,01fh,00ch,000h,010h,000h,085h,008h,018h,010h,000h,02bh,00bh,018h	; 04cf  ..(..........+..
	defb 028h,018h,02bh,00bh	; 04df

; ----------------------------------------------------------------------
; DATOS figura_04E3: el tipo 22: 6 piezas
;   0x04e3..0x04e6  (3 bytes)
DATA_figura_04E3:
	defb 086h,0e6h,004h	; 04e3

; ----------------------------------------------------------------------
; DATOS piezas_04E6: Las de el tipo 22: Y, X, X del reves y dibujo
;   0x04e6..0x0504  (30 bytes)
DATA_piezas_04E6:
	defb 018h,010h,0f8h,08dh,00bh,018h,028h,010h,08dh,00bh,002h,000h,028h,01fh,00ch,002h	; 04e6  ......(.....(...
	defb 010h,000h,085h,008h,018h,010h,000h,0c9h,00ah,018h,028h,018h,0c9h,00ah	; 04f6  ..........(...

; ----------------------------------------------------------------------
; DATOS cadena_0504: el tipo 27: las piezas las lleva la ficha
;   0x0504..0x0505  (1 bytes)
DATA_cadena_0504:
	defb 080h	; 0504

; ----------------------------------------------------------------------
; DATOS colgantes_0505: Los dibujos de lo que cuelga: el eslabon y la punta
;   0x0505..0x0509  (4 bytes)
DATA_colgantes_0505:
	defb 06ah,03eh,06ah,03eh	; 0505

; ----------------------------------------------------------------------
; DATOS dibujo_0509: el tipo 20: 32 por 16 puntos, con su mascara
;   0x0509..0x058b  (130 bytes)
DATA_dibujo_0509:
	defb 008h,010h,00fh,00fh,03ch,0c3h,00fh,00fh,000h,000h,001h,069h,0c3h,03ch,078h,078h	; 0509  ....<......i.<xx
	defb 008h,000h,012h,0d2h,0b4h,069h,0b4h,03ch,084h,000h,034h,0a5h,078h,0b4h,069h,087h	; 0519  .....i.<..4.x.i.
	defb 008h,000h,025h,0d2h,0f0h,01eh,01eh,04bh,084h,000h,034h,078h,0c3h,0a5h,0a5h,096h	; 0529  ..%....K..4x....
	defb 00eh,000h,016h,0f0h,03ch,0d2h,0d2h,03ch,04bh,000h,003h,04bh,0c3h,087h,069h,0d2h	; 0539  ....<..<K..K..i.
	defb 0e1h,00ch,000h,03ch,03ch,0e1h,007h,0b4h,0b4h,086h,000h,007h,0f0h,0d2h,008h,02dh	; 0549  ...<<..........-
	defb 0d2h,04ah,000h,000h,02dh,0f0h,084h,016h,0a5h,0c2h,000h,001h,078h,0f0h,084h,03ch	; 0559  .J..-.......x..<
	defb 0d2h,086h,000h,001h,0f0h,0f0h,00ch,078h,069h,00ch,000h,003h,0f0h,0e1h,008h,05ah	; 0569  .......xi......Z
	defb 087h,000h,000h,016h,078h,087h,000h,03ch,00ch,000h,000h,034h,0f0h,00ch,000h,007h	; 0579  ....x..<...4....
	defb 008h,000h	; 0589

; ----------------------------------------------------------------------
; DATOS dibujo_058B: el tipo 20: 32 por 16 puntos, con su mascara
;   0x058b..0x060d  (130 bytes)
DATA_dibujo_058B:
	defb 008h,010h,000h,001h,0c3h,03ch,0b4h,078h,008h,000h,000h,012h,078h,05ah,078h,0b4h	; 058b  .....<.x....xZx.
	defb 008h,000h,000h,001h,0a5h,02dh,0f0h,0d2h,008h,000h,000h,001h,087h,0b4h,0f0h,087h	; 059b  .....-..........
	defb 000h,000h,000h,000h,01eh,02dh,0f0h,00eh,000h,000h,000h,000h,02dh,0b4h,069h,00ch	; 05ab  .....-......-.i.
	defb 000h,000h,000h,000h,016h,03ch,0f0h,008h,000h,000h,000h,000h,003h,096h,0f0h,00ch	; 05bb  .....<..........
	defb 000h,000h,000h,000h,003h,04bh,0c3h,084h,000h,000h,000h,000h,001h,096h,03ch,00eh	; 05cb  .....K........<.
	defb 000h,000h,000h,000h,001h,04bh,0d2h,0c3h,000h,000h,000h,000h,007h,0a5h,03ch,0a5h	; 05db  .....K........<.
	defb 008h,000h,000h,001h,03ch,0c3h,078h,0f0h,008h,000h,000h,001h,0d2h,01eh,0b4h,0f0h	; 05eb  ....<.x.........
	defb 008h,000h,000h,001h,069h,078h,0f0h,0f0h,008h,000h,000h,000h,00fh,0f0h,0f0h,0e1h	; 05fb  ....ix..........
	defb 008h,000h	; 060b

; ----------------------------------------------------------------------
; DATOS dibujo_060D: el tipo 20: 32 por 16 puntos, con su mascara
;   0x060d..0x068f  (130 bytes)
DATA_dibujo_060D:
	defb 008h,010h,00fh,00fh,03ch,0c3h,00fh,00fh,00ah,000h,001h,069h,0c3h,03ch,0e1h,0f0h	; 060d  ....<......i.<..
	defb 02dh,000h,012h,0a5h,0d2h,0c3h,0c3h,078h,0c2h,000h,025h,0d2h,087h,0f0h,05ah,01eh	; 061d  -......x..%...Z.
	defb 00ch,000h,016h,0a5h,02dh,078h,0a5h,087h,084h,000h,025h,0d2h,04bh,0b4h,078h,01eh	; 062d  ....-x....%.K.x.
	defb 00eh,000h,016h,0e1h,03ch,096h,0b4h,078h,0c3h,000h,003h,04bh,0c3h,0c3h,069h,0d2h	; 063d  ....<..x...K..i.
	defb 0e1h,00ch,000h,03ch,03ch,0a5h,016h,0b4h,05ah,086h,000h,007h,0e1h,0d2h,00bh,04bh	; 064d  ...<<...Z......K
	defb 0f0h,0c2h,000h,000h,03ch,0b4h,084h,016h,078h,0c2h,000h,001h,078h,0d2h,084h,03ch	; 065d  ....<...x...x..<
	defb 0d2h,086h,000h,001h,0e1h,0b4h,00ch,05ah,0e1h,00ch,000h,003h,0f0h,069h,008h,078h	; 066d  .......Z.....i.x
	defb 087h,000h,000h,016h,0a5h,087h,000h,03ch,00ch,000h,000h,03ch,05ah,00ch,000h,007h	; 067d  .......<...<Z...
	defb 008h,000h	; 068d

; ----------------------------------------------------------------------
; DATOS dibujo_068F: el tipo 20: 40 por 24 puntos, con su mascara
;   0x068f..0x0781  (242 bytes)
DATA_dibujo_068F:
	defb 00ah,018h,000h,000h,000h,000h,007h,00ch,000h,000h,000h,000h,000h,001h,00fh,008h	; 068f  ................
	defb 03ch,087h,007h,008h,00fh,000h,000h,007h,0f0h,00fh,078h,05ah,03ch,00dh,069h,00ch	; 069f  <.........xZ<.i.
	defb 001h,03ch,069h,0e1h,03ch,0b4h,0d2h,0c3h,0b4h,086h,003h,0d2h,096h,0d2h,0c3h,078h	; 06af  .<i.<..........x
	defb 078h,0b4h,069h,04bh,012h,078h,078h,03ch,078h,087h,0e1h,0f0h,087h,006h,012h,0e1h	; 06bf  x.iK.xx<x.......
	defb 0e1h,096h,0a5h,0a5h,03ch,069h,00ch,000h,003h,0e1h,0c3h,03ch,0c3h,05ah,00fh,007h	; 06cf  ....<i.....<.Z..
	defb 000h,000h,001h,03ch,078h,0c3h,02dh,0a5h,00ch,000h,000h,000h,012h,087h,00fh,01eh	; 06df  ...<x.-.........
	defb 05ah,05ah,086h,000h,000h,000h,034h,078h,0e1h,02dh,02dh,0a5h,00fh,008h,000h,000h	; 06ef  ZZ....4x.--.....
	defb 016h,0a5h,0f0h,05ah,04bh,05ah,05ah,00eh,000h,000h,003h,0d2h,05ah,0e1h,096h,02dh	; 06ff  ...ZKZZ.....Z..-
	defb 0a5h,0c3h,008h,000h,001h,03ch,0a5h,0b4h,069h,096h,01eh,0f0h,00eh,000h,000h,007h	; 070f  .....<..i.......
	defb 0f0h,0c3h,096h,02dh,04bh,0d2h,0c3h,000h,000h,001h,00fh,03ch,02dh,087h,0e1h,03ch	; 071f  ...-K......<-..<
	defb 0e1h,000h,000h,000h,001h,04bh,05ah,04bh,04bh,0f0h,0a5h,008h,00fh,00fh,00fh,00fh	; 072f  .....KZKK.......
	defb 00fh,00fh,096h,0e1h,0c3h,00eh,069h,0f0h,0f0h,0f0h,087h,03ch,04bh,0b4h,03ch,0c3h	; 073f  ......i....<K.<.
	defb 04bh,0b4h,05ah,05ah,03ch,0c3h,0a5h,0c3h,05ah,069h,02dh,04bh,00fh,087h,087h,0e1h	; 074f  K.ZZ<...Zi-K....
	defb 04bh,02dh,02dh,02dh,00fh,00fh,0f0h,00fh,01eh,0f0h,00fh,00fh,00fh,069h,069h,0d2h	; 075f  K---.........ii.
	defb 0f0h,0b4h,078h,0a5h,078h,0f0h,0f0h,0c3h,00fh,00fh,00fh,00fh,03ch,04bh,00fh,00fh	; 076f  ..x.x.......<K..
	defb 00fh,00eh	; 077f

; ----------------------------------------------------------------------
; DATOS dibujo_0781: el tipo 20: 16 por 16 puntos, con su mascara
;   0x0781..0x07c3  (66 bytes)
DATA_dibujo_0781:
	defb 004h,010h,000h,001h,00fh,00eh,000h,007h,0b4h,0c3h,000h,03ch,078h,0e1h,001h,078h	; 0781  ...........<x..x
	defb 078h,0f0h,003h,0d2h,0a5h,078h,016h,0a5h,0d2h,03ch,03ch,01eh,0a5h,069h,078h,0f0h	; 0791  x....x...<<..ix.
	defb 0c3h,0c3h,078h,0f0h,0a5h,00eh,05ah,0f0h,04bh,000h,078h,0e1h,00eh,000h,03ch,05ah	; 07a1  ..x...Z.K.x...<Z
	defb 00ch,000h,007h,0a5h,086h,000h,001h,01eh,04bh,000h,000h,003h,00eh,000h,000h,000h	; 07b1  ........K.......
	defb 000h,000h	; 07c1

; ----------------------------------------------------------------------
; DATOS dibujo_07C3: el tipo 24: 24 por 32 puntos, con su mascara
;   0x07c3..0x0885  (194 bytes)
DATA_dibujo_07C3:
	defb 006h,020h,000h,000h,007h,00fh,00fh,008h,000h,001h,01eh,05ah,03ch,00eh,000h,003h	; 07c3  . .........Z<...
	defb 0a5h,0a5h,096h,0c3h,000h,016h,05ah,04bh,04bh,0a5h,000h,025h,0a5h,0a5h,0a5h,069h	; 07d3  ......ZKK..%...i
	defb 000h,016h,05ah,05ah,01eh,05ah,000h,025h,0a5h,087h,0a5h,069h,000h,016h,05ah,05ah	; 07e3  ..ZZ.Z.%...i..ZZ
	defb 05ah,05ah,000h,02dh,0a5h,0a5h,02dh,069h,001h,01eh,04bh,05ah,04bh,0d2h,003h,087h	; 07f3  ZZ.-..-i..KZK...
	defb 0a5h,087h,096h,087h,012h,04bh,05ah,05ah,03ch,0d2h,016h,0a5h,00fh,00fh,069h,0b4h	; 0803  .....KZZ<.....i.
	defb 034h,0d2h,05ah,05ah,04bh,05ah,03ch,069h,0a5h,0a5h,0a5h,0b4h,069h,02dh,04bh,04bh	; 0813  4.ZZKZ<i....i-KK
	defb 05ah,0f0h,069h,0c3h,02dh,0e1h,0f0h,0b4h,078h,087h,0b4h,0f0h,0b4h,078h,03ch,096h	; 0823  Z.i.-...x....x<.
	defb 05ah,05ah,0c3h,0b4h,01eh,0c3h,0b4h,0b4h,01eh,078h,007h,0a5h,05ah,0c3h,069h,0f0h	; 0833  ZZ.......x..Z.i.
	defb 025h,05ah,02dh,0f0h,0b4h,0d2h,016h,03ch,096h,078h,0e1h,0b4h,025h,087h,04bh,0f0h	; 0843  %Z-....<.x..%.K.
	defb 0d2h,069h,016h,05ah,01eh,05ah,0a5h,0c3h,034h,0a5h,04bh,0a5h,0d2h,086h,034h,04bh	; 0853  .i.Z.Z..4.K...4K
	defb 02dh,01eh,069h,00ch,034h,0a5h,05ah,04bh,00fh,000h,016h,0d2h,02dh,0b4h,086h,000h	; 0863  -.i.4.ZK....-...
	defb 003h,0e1h,096h,0f0h,00ch,000h,001h,03ch,04bh,0e1h,008h,000h,000h,007h,00dh,00fh	; 0873  .......<K.......
	defb 000h,000h	; 0883

; ----------------------------------------------------------------------
; DATOS dibujo_0885: el tipo 22: 40 por 32 puntos, con su mascara
;   0x0885..0x09c7  (322 bytes)
DATA_dibujo_0885:
	defb 00ah,020h,000h,000h,00fh,00fh,00fh,00eh,000h,000h,000h,000h,000h,003h,04bh,078h	; 0885  . ............Kx
	defb 0f0h,0c3h,00eh,000h,000h,000h,000h,02dh,087h,0d2h,078h,03ch,0c3h,00eh,000h,000h	; 0895  .......-..x<....
	defb 003h,05ah,01eh,0b4h,0b4h,096h,0a5h,04bh,00ch,000h,025h,0a5h,096h,069h,01eh,0f0h	; 08a5  .Z.....K..%..i..
	defb 0d2h,02dh,086h,000h,05ah,05ah,03ch,04bh,0b4h,0f0h,04bh,05ah,04bh,000h,02dh,02dh	; 08b5  .-..ZZ<K..KZK.--
	defb 03ch,0c3h,03ch,078h,0a5h,02dh,02dh,008h,05ah,05ah,03ch,069h,069h,0e1h,087h,05ah	; 08c5  <.<x.--.ZZ<ii..Z
	defb 05ah,00ch,02dh,0a5h,03ch,0b4h,0f0h,0b4h,04bh,0a5h,0a5h,086h,05ah,05ah,03ch,0e1h	; 08d5  Z.-.<...K...ZZ<.
	defb 0f0h,00fh,01eh,05ah,04bh,04bh,02dh,0a5h,096h,0c3h,04bh,02dh,0a5h,087h,0a5h,0a5h	; 08e5  ...ZKK-...K-....
	defb 01eh,04bh,04bh,0e1h,096h,05ah,05ah,05ah,05ah,04bh,02dh,0a5h,0a5h,00fh,02dh,0a5h	; 08f5  .KK..ZZZZK-...-.
	defb 0a5h,0a5h,0a5h,0a5h,05ah,05ah,05ah,05ah,05ah,05ah,05ah,05ah,05ah,04bh,02dh,0a5h	; 0905  ....ZZZZZZZZZK-.
	defb 0a5h,0a5h,0a5h,087h,087h,0a5h,0a5h,02dh,05ah,01eh,04bh,05ah,01eh,05ah,05ah,04bh	; 0915  .......-Z.KZ.ZZK
	defb 05ah,04bh,02dh,0a5h,0a5h,0a5h,0a5h,0a5h,0a5h,0a5h,0a5h,0a5h,05ah,05ah,01eh,05ah	; 0925  ZK-.........ZZ.Z
	defb 05ah,05ah,05ah,01eh,01eh,02dh,02dh,0a5h,0a5h,087h,0a5h,0a5h,02dh,0a5h,0a5h,02dh	; 0935  ZZZ..--.....-..-
	defb 01eh,05ah,05ah,05ah,04bh,05ah,05ah,05ah,05ah,02dh,02dh,087h,0a5h,0a5h,0a5h,0a5h	; 0945  .ZZZKZZZZ--.....
	defb 0a5h,0a5h,02dh,02dh,04bh,05ah,05ah,05ah,05ah,05ah,04bh,05ah,04bh,04bh,04bh,02dh	; 0955  ..--KZZZZZKZKKK-
	defb 0a5h,02dh,0a5h,087h,0a5h,0a5h,00fh,04ah,025h,00fh,05ah,05ah,01eh,05ah,05ah,00fh	; 0965  .-.....J%.ZZ.ZZ.
	defb 00fh,086h,016h,00fh,00fh,00fh,0a5h,0a5h,00fh,00fh,00fh,084h,003h,087h,00fh,00fh	; 0975  ................
	defb 00fh,00fh,00fh,00fh,01eh,00ch,001h,04bh,00fh,00fh,00fh,00fh,00fh,00fh,03ch,008h	; 0985  .......K......<.
	defb 000h,03ch,00fh,00fh,00fh,00fh,00fh,00fh,069h,008h,000h,007h,0c3h,00fh,00fh,00fh	; 0995  .<......i.......
	defb 00fh,00fh,0c3h,000h,000h,001h,03ch,00fh,00fh,00fh,00fh,03ch,00eh,000h,000h,000h	; 09a5  ......<....<....
	defb 007h,0f0h,0f0h,0f0h,0f0h,0c3h,008h,000h,000h,000h,001h,00fh,00fh,00fh,00fh,00eh	; 09b5  ................
	defb 000h,000h	; 09c5

; ----------------------------------------------------------------------
; DATOS dibujo_09C7: el tipo 24: 32 por 32 puntos, con su mascara
;   0x09c7..0x0ac9  (258 bytes)
DATA_dibujo_09C7:
	defb 008h,020h,000h,000h,000h,000h,003h,00fh,00ch,000h,000h,000h,000h,000h,01eh,05ah	; 09c7  . .............Z
	defb 00fh,000h,000h,000h,000h,001h,0a5h,0a5h,0a5h,008h,000h,000h,000h,012h,05ah,0d2h	; 09d7  ..............Z.
	defb 0d2h,00ch,000h,000h,000h,025h,0a5h,0b4h,0a5h,086h,000h,000h,000h,05ah,0d2h,078h	; 09e7  .....%.......Z.x
	defb 05ah,04ah,000h,000h,001h,0b4h,0a5h,0e1h,0a5h,04bh,000h,000h,012h,078h,0d2h,0d2h	; 09f7  ZJ.......K...x..
	defb 05ah,02dh,000h,000h,025h,0b4h,0a5h,096h,02dh,02dh,000h,000h,05ah,078h,05ah,0a5h	; 0a07  Z-..%...--..ZxZ.
	defb 096h,0a5h,000h,001h,0e1h,0e1h,0b4h,0a5h,00fh,069h,000h,012h,05ah,05ah,078h,05ah	; 0a17  .........i..ZZxZ
	defb 00fh,04bh,000h,025h,0a5h,0a5h,0a5h,04bh,00fh,04ah,000h,05ah,05ah,05ah,069h,0a5h	; 0a27  .K.%...K.J.ZZZi.
	defb 00fh,086h,001h,0a5h,0e1h,0a5h,0e1h,0a5h,00fh,084h,012h,05ah,05ah,078h,0d2h,05ah	; 0a37  ...........ZZx.Z
	defb 01eh,00ch,034h,0b4h,0e1h,0b4h,0a5h,0a5h,0d2h,008h,05ah,05ah,0d2h,078h,05ah,04bh	; 0a47  ..4.......ZZ.xZK
	defb 02dh,008h,0a5h,0b4h,0a5h,0e1h,0e1h,00fh,02dh,000h,078h,078h,05ah,0d2h,04bh,00fh	; 0a57  -.......-.xxZ.K.
	defb 04bh,000h,0a5h,0a5h,0b4h,0a5h,069h,00fh,086h,000h,05ah,05ah,0f0h,05ah,02dh,01eh	; 0a67  K.....i...ZZ.Z-.
	defb 00ch,000h,0a5h,0b4h,087h,0a5h,096h,02dh,008h,000h,0d2h,0f0h,03ch,04bh,00fh,0c3h	; 0a77  .......-....<K..
	defb 000h,000h,0f0h,00fh,0d2h,00fh,03ch,00eh,000h,000h,00fh,078h,02dh,087h,0c3h,008h	; 0a87  ......<....x-...
	defb 000h,000h,0f0h,0a5h,087h,078h,00eh,000h,000h,000h,05ah,05ah,01eh,0c3h,008h,000h	; 0a97  .....x....ZZ....
	defb 000h,000h,087h,02dh,0e1h,00eh,000h,000h,000h,000h,078h,0e1h,00fh,000h,000h,000h	; 0aa7  ...-......x.....
	defb 000h,000h,007h,00fh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0ab7  ................
	defb 000h,000h	; 0ac7

; ----------------------------------------------------------------------
; DATOS dibujo_0AC9: el tipo 22: 16 por 24 puntos, con su mascara
;   0x0ac9..0x0b2b  (98 bytes)
DATA_dibujo_0AC9:
	defb 004h,018h,000h,000h,000h,000h,000h,000h,000h,000h,000h,003h,00ch,000h,000h,034h	; 0ac9  ...............4
	defb 0c2h,000h,000h,078h,0e1h,000h,001h,0f0h,0a5h,000h,012h,0e1h,0c2h,000h,034h,0b4h	; 0ad9  ...x..........4.
	defb 00ch,000h,069h,0c3h,000h,000h,03ch,00ch,000h,000h,04bh,084h,000h,000h,034h,008h	; 0ae9  ..i...<...K...4.
	defb 000h,000h,078h,008h,000h,000h,025h,084h,000h,000h,034h,084h,000h,000h,012h,04ah	; 0af9  ..x...%...4....J
	defb 000h,000h,012h,0c2h,000h,000h,001h,0e1h,00ch,000h,001h,096h,04ah,000h,000h,03ch	; 0b09  ............J..<
	defb 0e1h,000h,001h,0f0h,00eh,000h,001h,0a5h,000h,000h,012h,04ah,000h,000h,001h,00ch	; 0b19  ...........J....
	defb 000h,000h	; 0b29

; ----------------------------------------------------------------------
; DATOS dibujo_0B2B: el tipo 22: 16 por 24 puntos, con su mascara
;   0x0b2b..0x0b8d  (98 bytes)
DATA_dibujo_0B2B:
	defb 004h,018h,000h,000h,00ch,000h,000h,001h,0c2h,000h,000h,012h,0a5h,000h,000h,034h	; 0b2b  ...............4
	defb 0e1h,000h,000h,034h,0a5h,000h,000h,078h,0c2h,000h,000h,078h,04ah,000h,000h,078h	; 0b3b  ...4...x...xJ..x
	defb 084h,000h,000h,069h,084h,000h,000h,05ah,008h,000h,000h,025h,080h,000h,000h,012h	; 0b4b  ...i...Z...%....
	defb 084h,000h,000h,034h,084h,000h,000h,012h,04ah,000h,000h,001h,0c2h,000h,000h,001h	; 0b5b  ...4....J.......
	defb 0a5h,000h,000h,000h,069h,000h,000h,000h,05ah,008h,000h,000h,078h,008h,000h,000h	; 0b6b  ....i...Z...x...
	defb 02dh,086h,000h,001h,0d2h,069h,000h,012h,0f0h,0c2h,000h,025h,0c3h,00ch,000h,003h	; 0b7b  -....i.....%....
	defb 00ch,000h	; 0b8b

; ----------------------------------------------------------------------
; DATOS dibujo_0B8D: el tipo 22: 24 por 24 puntos, con su mascara
;   0x0b8d..0x0c1f  (146 bytes)
DATA_dibujo_0B8D:
	defb 006h,018h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h	; 0b8d  ................
	defb 00ch,000h,000h,000h,000h,012h,0c2h,000h,000h,000h,000h,034h,0a5h,000h,000h,000h	; 0b9d  ...........4....
	defb 000h,034h,0d2h,008h,000h,000h,000h,034h,0b4h,008h,000h,000h,000h,012h,0e1h,084h	; 0bad  .4.....4........
	defb 000h,000h,000h,012h,0d2h,00ch,000h,000h,000h,001h,0e1h,084h,000h,000h,000h,001h	; 0bbd  ................
	defb 0f0h,00ch,000h,000h,000h,000h,078h,084h,000h,000h,000h,000h,034h,04ah,000h,000h	; 0bcd  ......x.....4J..
	defb 000h,000h,003h,0c2h,000h,000h,000h,000h,001h,0a5h,000h,000h,000h,000h,000h,05ah	; 0bdd  ...............Z
	defb 008h,000h,000h,000h,000h,034h,084h,000h,000h,000h,000h,012h,04ah,000h,000h,000h	; 0bed  .....4......J...
	defb 000h,001h,0e1h,000h,000h,000h,000h,000h,05ah,00ch,000h,000h,000h,001h,0a5h,0c2h	; 0bfd  ........Z.......
	defb 000h,000h,000h,012h,0f0h,084h,000h,000h,000h,025h,0c3h,008h,000h,000h,000h,003h	; 0c0d  .........%......
	defb 00ch,000h	; 0c1d

; ----------------------------------------------------------------------
; DATOS dibujo_0C1F: el tipo 22: 16 por 24 puntos, con su mascara
;   0x0c1f..0x0c81  (98 bytes)
DATA_dibujo_0C1F:
	defb 004h,018h,000h,000h,00fh,000h,000h,003h,069h,008h,000h,016h,087h,000h,001h,03ch	; 0c1f  ........i......<
	defb 00eh,00eh,007h,0c3h,0c3h,04bh,03ch,078h,0a5h,0b4h,05ah,0d2h,04bh,0f0h,078h,087h	; 0c2f  .....K<x..Z.K.x.
	defb 01eh,069h,03ch,05ah,04bh,0d2h,007h,0a5h,0a5h,0e1h,003h,05ah,04bh,0d2h,007h,0a5h	; 0c3f  .i<ZK......ZK...
	defb 096h,0c3h,03ch,05ah,03ch,096h,078h,087h,078h,02dh,05ah,0a5h,0a5h,05ah,03ch,078h	; 0c4f  ..<Z<.x.x-Z..Z<x
	defb 05ah,0b4h,016h,0e1h,0b4h,05ah,012h,078h,0d2h,0b4h,003h,0f0h,0e1h,078h,001h,05ah	; 0c5f  Z....Z.x.....x.Z
	defb 096h,069h,000h,03ch,078h,00fh,000h,007h,0e1h,086h,000h,001h,03ch,0e1h,000h,000h	; 0c6f  .i.<x.......<...
	defb 007h,00fh	; 0c7f

; ----------------------------------------------------------------------
; DATOS suelto_dibujo_0C81: 16 por 16 puntos: no lo usa nadie
;   0x0c81..0x0cc3  (66 bytes)
DATA_suelto_dibujo_0C81:
	defb 004h,010h,000h,000h,000h,000h,000h,00fh,00fh,000h,003h,078h,0e1h,00ch,016h,087h	; 0c81  ...........x....
	defb 01eh,086h,03ch,00fh,04bh,0c3h,069h,02dh,0b4h,0a5h,04bh,05ah,069h,0e1h,04bh,00fh	; 0c91  ..<.K.i-..KZi.K.
	defb 0b4h,0e1h,04bh,05ah,078h,0a5h,04bh,0a5h,0d2h,0e1h,069h,01eh,078h,069h,03ch,02dh	; 0ca1  ..KZx.K...i.xi<-
	defb 0b4h,0c3h,016h,087h,05ah,086h,003h,078h,0e1h,00ch,000h,00fh,00fh,000h,000h,000h	; 0cb1  ....Z..x........
	defb 000h,000h	; 0cc1

; ----------------------------------------------------------------------
; DATOS dibujo_0CC3: el tipo 26: 40 por 24 puntos, con su mascara
;   0x0cc3..0x0db5  (242 bytes)
DATA_dibujo_0CC3:
	defb 00ah,018h,000h,000h,000h,003h,00fh,00fh,00fh,000h,000h,000h,000h,000h,003h,01eh	; 0cc3  ................
	defb 05ah,05ah,069h,00eh,000h,000h,000h,001h,01eh,0e1h,0e1h,0b4h,0d2h,0c3h,008h,000h	; 0cd3  ZZi.............
	defb 000h,007h,0e1h,0f0h,0f0h,078h,0f0h,0b4h,00eh,000h,001h,03ch,078h,0f0h,0f0h,0f0h	; 0ce3  .....x.....<x...
	defb 0f0h,0e1h,0c3h,000h,003h,0d2h,0f0h,0f0h,0a5h,0f0h,0f0h,0f0h,0a5h,008h,016h,078h	; 0cf3  ...............x
	defb 0f0h,0d2h,05ah,05ah,0f0h,0f0h,0d2h,00ch,025h,0f0h,0e1h,0b4h,0f0h,0a5h,0b4h,0f0h	; 0d03  ..ZZ....%.......
	defb 0e1h,086h,03ch,0f0h,0d2h,0f0h,0f0h,0f0h,05ah,078h,0f0h,04ah,05ah,0f0h,0f0h,0f0h	; 0d13  ..<.....Zx.JZ...
	defb 0f0h,0f0h,0e1h,0b4h,0f0h,0c3h,078h,0f0h,0e1h,0f0h,0d2h,0f0h,0f0h,069h,0f0h,0a5h	; 0d23  ......x......i..
	defb 078h,0e1h,0f0h,00fh,03ch,0b4h,0f0h,0d2h,078h,0e1h,078h,0b4h,00fh,0d2h,04bh,078h	; 0d33  x...<...x.x...Kx
	defb 0f0h,0e1h,0f0h,0e1h,078h,04bh,0f0h,0a5h,0b4h,01eh,0f0h,0d2h,0b4h,0a5h,02dh,087h	; 0d43  ....xK........-.
	defb 05ah,0f0h,0e1h,0c3h,0f0h,0f0h,078h,0c3h,034h,00ch,02dh,0f0h,078h,0a5h,078h,0e1h	; 0d53  Z.....x.4.-.x.x.
	defb 0b4h,04ah,016h,008h,016h,078h,0a5h,0d2h,03ch,0f0h,069h,086h,003h,008h,003h,0d2h	; 0d63  .J...x..<.i.....
	defb 0f0h,069h,096h,0e1h,0b4h,00ch,000h,000h,001h,03ch,078h,0f0h,04bh,0b4h,0c3h,008h	; 0d73  .i.......<x.K...
	defb 000h,000h,000h,007h,0d2h,069h,0f0h,078h,00eh,000h,000h,000h,000h,001h,00fh,0d2h	; 0d83  .....i.x........
	defb 05ah,0c3h,008h,000h,000h,000h,000h,000h,001h,00fh,00fh,00eh,000h,000h,000h,000h	; 0d93  Z...............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0da3  ................
	defb 000h,000h	; 0db3

; ----------------------------------------------------------------------
; DATOS dibujo_0DB5: el tipo 26: 40 por 24 puntos, con su mascara
;   0x0db5..0x0ea7  (242 bytes)
DATA_dibujo_0DB5:
	defb 00ah,018h,000h,000h,000h,003h,00fh,00fh,00fh,000h,000h,000h,000h,000h,003h,01eh	; 0db5  ................
	defb 05ah,05ah,069h,00eh,000h,000h,000h,001h,01eh,0e1h,0e1h,0b4h,0d2h,0c3h,008h,000h	; 0dc5  ZZi.............
	defb 000h,007h,0e1h,0f0h,0f0h,078h,0f0h,0b4h,00eh,000h,001h,03ch,078h,0f0h,0f0h,0f0h	; 0dd5  .....x.....<x...
	defb 0f0h,0e1h,0c3h,000h,003h,0d2h,0f0h,0f0h,0a5h,0f0h,0f0h,0f0h,0a5h,008h,016h,078h	; 0de5  ...............x
	defb 0f0h,0d2h,05ah,05ah,0f0h,0f0h,0d2h,00ch,025h,0f0h,0e1h,0b4h,0f0h,0a5h,0b4h,0f0h	; 0df5  ..ZZ....%.......
	defb 0e1h,086h,03ch,0f0h,0d2h,0f0h,0f0h,0f0h,05ah,078h,0f0h,04ah,05ah,0f0h,0f0h,0f0h	; 0e05  ..<.....Zx.JZ...
	defb 0f0h,0f0h,0e1h,0b4h,0f0h,0c3h,078h,0f0h,0e1h,0f0h,0d2h,0f0h,0f0h,069h,0f0h,0a5h	; 0e15  ......x......i..
	defb 078h,0e1h,0f0h,00fh,03ch,0b4h,0f0h,0d2h,078h,0e1h,078h,0b4h,00fh,008h,007h,078h	; 0e25  x...<...x.x....x
	defb 0f0h,0e1h,0f0h,0e1h,078h,04bh,008h,000h,000h,01eh,0f0h,0d2h,0b4h,0a5h,02dh,086h	; 0e35  ....xK........-.
	defb 000h,000h,000h,007h,0f0h,0f0h,078h,0c3h,034h,00ch,000h,000h,000h,02dh,078h,0e1h	; 0e45  ......x.4....-x.
	defb 0b4h,04ah,016h,009h,00fh,008h,003h,05ah,03ch,0f0h,078h,086h,003h,009h,0d2h,00fh	; 0e55  .J.....Z<.x.....
	defb 01eh,0a5h,096h,0e1h,0e1h,084h,000h,001h,069h,0a5h,0a5h,0d2h,04bh,0b4h,0d2h,00ch	; 0e65  ........i...K...
	defb 000h,000h,03ch,05ah,05ah,0f0h,0b4h,078h,0a5h,008h,000h,000h,007h,0f0h,0f0h,0f0h	; 0e75  ..<ZZ..x........
	defb 0f0h,0e1h,0c3h,000h,000h,000h,001h,03ch,05ah,078h,0d2h,0b4h,00eh,000h,000h,000h	; 0e85  .......<Zx......
	defb 000h,007h,02dh,0a5h,0a5h,0c3h,008h,000h,000h,000h,000h,000h,007h,00fh,00fh,00eh	; 0e95  ..-.............
	defb 000h,000h	; 0ea5

; ----------------------------------------------------------------------
; DATOS dibujo_0EA7: el tipo 25: 40 por 32 puntos, con su mascara
;   0x0ea7..0x0fe9  (322 bytes)
DATA_dibujo_0EA7:
	defb 00ah,020h,000h,001h,00fh,00fh,007h,003h,00bh,00fh,00ch,000h,001h,00fh,078h,0f0h	; 0ea7  . ............x.
	defb 069h,01eh,0b4h,0f0h,00fh,008h,007h,0f0h,03ch,0b4h,0c3h,04bh,0f0h,0c3h,03ch,00eh	; 0eb7  i.......<..K..<.
	defb 03ch,0f0h,0d2h,0f0h,02dh,078h,0f0h,01eh,0d2h,0c3h,078h,0a5h,0c3h,0c3h,0f0h,03ch	; 0ec7  <...-x....x....<
	defb 096h,0d2h,01eh,0c3h,007h,078h,0b4h,0b4h,0d2h,0f0h,03ch,078h,0b4h,087h,01eh,0e1h	; 0ed7  .....x....<x....
	defb 078h,0f0h,0c3h,0f0h,0e1h,0d2h,0f0h,02dh,078h,0f0h,03ch,0b4h,0e1h,0d2h,0f0h,0f0h	; 0ee7  x......-x.<.....
	defb 0f0h,0c3h,03ch,0d2h,0e1h,078h,078h,069h,078h,078h,096h,0a5h,00fh,0f0h,0d2h,078h	; 0ef7  ..<..xxixx.....x
	defb 0d2h,0f0h,03ch,0f0h,0c3h,069h,034h,00fh,0b4h,0f0h,0f0h,0e1h,01eh,0b4h,01eh,0a5h	; 0f07  ..<..i4.........
	defb 025h,0d2h,00fh,00fh,0c3h,00fh,00fh,04bh,0e1h,0c3h,016h,0a5h,03ch,05ah,02dh,0a5h	; 0f17  %......K....<Z-.
	defb 01eh,0b4h,078h,04bh,016h,078h,05ah,0e1h,0d2h,05ah,02dh,0f0h,0f0h,086h,012h,0a5h	; 0f27  ..xK.xZ..Z-.....
	defb 0f0h,078h,0f0h,087h,03ch,0f0h,0f0h,086h,012h,0f0h,0b4h,0d2h,078h,05ah,05ah,0b4h	; 0f37  .x..<.......xZZ.
	defb 05ah,00ch,003h,0b4h,05ah,087h,0b4h,0e1h,03ch,00fh,0e1h,008h,001h,0d2h,0b4h,0d2h	; 0f47  Z...Z...<.......
	defb 0f0h,0f0h,05ah,078h,0c3h,000h,001h,078h,0f0h,0f0h,0f0h,05ah,02dh,0e1h,086h,000h	; 0f57  ..Zx...x...Z-...
	defb 000h,078h,0b4h,0b4h,078h,0e1h,078h,0b4h,00ch,000h,000h,02dh,0e1h,0c3h,0d2h,0e1h	; 0f67  .x..x.x....-....
	defb 0d2h,0e1h,008h,000h,000h,034h,05ah,0e1h,03ch,0a5h,04bh,0a5h,000h,000h,000h,016h	; 0f77  .....4Z.<.K.....
	defb 0d2h,078h,069h,0c3h,0b4h,0c3h,000h,000h,000h,012h,069h,0e1h,0d2h,05ah,096h,04ah	; 0f87  .xi.......i..Z.J
	defb 000h,000h,000h,003h,0e1h,0b4h,069h,0b4h,03ch,086h,000h,000h,000h,001h,03ch,05ah	; 0f97  ......i.<.....<Z
	defb 078h,078h,069h,084h,000h,000h,000h,000h,007h,0b4h,0b4h,0c3h,0d2h,00ch,000h,000h	; 0fa7  xxi.............
	defb 000h,000h,001h,02dh,0e1h,0d2h,0a5h,008h,000h,000h,000h,000h,000h,016h,0f0h,0a5h	; 0fb7  ...-............
	defb 0c3h,000h,000h,000h,000h,000h,000h,003h,0d2h,0f0h,00eh,000h,000h,000h,000h,000h	; 0fc7  ................
	defb 000h,001h,03ch,04bh,008h,000h,000h,000h,000h,000h,000h,000h,007h,00eh,000h,000h	; 0fd7  ..<K............
	defb 000h,000h	; 0fe7

; ----------------------------------------------------------------------
; DATOS dibujo_0FE9: el tipo 1: 32 por 8 puntos, con su mascara
;   0x0fe9..0x102b  (66 bytes)
DATA_dibujo_0FE9:
	defb 008h,008h,00eh,003h,008h,000h,000h,000h,000h,000h,04bh,01eh,00fh,00fh,00fh,00fh	; 0fe9  ..........K.....
	defb 00fh,00eh,05ah,05ah,03ch,0f0h,0f0h,0f0h,0f0h,0c3h,05ah,05ah,04bh,096h,096h,0b4h	; 0ff9  ..ZZ<.....ZZK...
	defb 078h,069h,069h,01eh,03ch,0f0h,0f0h,0f0h,0f0h,0c3h,03ch,01eh,087h,00fh,00fh,00fh	; 1009  xii.<.....<.....
	defb 00fh,00eh,016h,0f0h,00ch,000h,000h,000h,000h,000h,003h,00fh,008h,000h,000h,000h	; 1019  ................
	defb 000h,000h	; 1029

; ----------------------------------------------------------------------
; DATOS dibujo_102B: el tipo 2: 24 por 16 puntos, con su mascara
;   0x102b..0x108d  (98 bytes)
DATA_dibujo_102B:
	defb 006h,010h,000h,003h,00fh,00fh,00ch,000h,000h,01eh,0f0h,0f0h,087h,000h,003h,069h	; 102b  ...............i
	defb 00fh,00fh,069h,00ch,016h,087h,00fh,0a5h,096h,086h,03ch,00fh,05ah,078h,0e1h,0c3h	; 103b  ..i.......<.Zx..
	defb 069h,01eh,0b4h,0f0h,0f0h,069h,04bh,02dh,0e1h,03ch,0f0h,0a5h,04bh,03ch,0d2h,0d2h	; 104b  i....iK-.<..K<..
	defb 0f0h,0a5h,04bh,05ah,0d2h,0d2h,0f0h,0a5h,04bh,03ch,0e1h,03ch,0f0h,0a5h,069h,05ah	; 105b  ..KZ....K<.<..iZ
	defb 0f0h,0f0h,0f0h,069h,03ch,02dh,0a5h,0f0h,0e1h,0c3h,016h,087h,05ah,05ah,096h,086h	; 106b  ...i<-......ZZ..
	defb 003h,069h,00fh,00fh,069h,00ch,000h,01eh,0f0h,0f0h,087h,000h,000h,003h,00fh,00fh	; 107b  .i..i...........
	defb 00ch,000h	; 108b

; ----------------------------------------------------------------------
; DATOS dibujo_108D: el tipo 1: 32 por 8 puntos, con su mascara
;   0x108d..0x10cf  (66 bytes)
DATA_dibujo_108D:
	defb 008h,008h,00eh,003h,009h,007h,00ah,00eh,00ch,000h,04bh,01eh,01eh,078h,02dh,0c3h	; 108d  ..........K..x-.
	defb 086h,008h,05ah,05ah,02dh,0e1h,0f0h,0f0h,069h,086h,05ah,05ah,04bh,05ah,0a5h,0b4h	; 109d  ..ZZ-...i.ZZKZ..
	defb 0f0h,0e1h,069h,01eh,05ah,02dh,05ah,0f0h,0f0h,00fh,03ch,01eh,0a5h,04bh,0f0h,069h	; 10ad  ..i.Z-Z...<..K.i
	defb 0d2h,086h,016h,0f0h,01eh,0b4h,02dh,03ch,02dh,00ch,003h,00fh,009h,00bh,00bh,003h	; 10bd  ......-<-.......
	defb 00bh,000h	; 10cd

; ----------------------------------------------------------------------
; DATOS dibujo_10CF: el tipo 1: 32 por 8 puntos, con su mascara
;   0x10cf..0x1111  (66 bytes)
DATA_dibujo_10CF:
	defb 008h,008h,00eh,003h,008h,000h,000h,000h,000h,000h,04bh,01eh,00fh,00fh,00fh,00fh	; 10cf  ..........K.....
	defb 00fh,00eh,05ah,05ah,02dh,0a5h,0a5h,0a5h,0a5h,0c3h,05ah,05ah,00fh,00fh,00fh,00fh	; 10df  ..ZZ-.....ZZ....
	defb 00fh,02dh,069h,01eh,03ch,0f0h,0f0h,0f0h,0f0h,0c3h,03ch,01eh,087h,00fh,00fh,00fh	; 10ef  .-i.<.....<.....
	defb 00fh,00eh,016h,0f0h,00ch,000h,000h,000h,000h,000h,003h,00fh,008h,000h,000h,000h	; 10ff  ................
	defb 000h,000h	; 110f

; ----------------------------------------------------------------------
; DATOS dibujo_1111: el tipo 14: 40 por 8 puntos, con su mascara
;   0x1111..0x1163  (82 bytes)
DATA_dibujo_1111:
	defb 00ah,008h,000h,000h,007h,00eh,000h,000h,000h,000h,000h,000h,000h,006h,078h,0c3h	; 1111  ..............x.
	defb 007h,00eh,00fh,00bh,00eh,00eh,003h,02dh,0f0h,0e1h,02dh,0c3h,0b4h,02dh,0c3h,0a5h	; 1121  .......-..-..-..
	defb 016h,04bh,0b4h,0f0h,05ah,069h,05ah,096h,069h,04bh,025h,096h,05ah,05ah,069h,087h	; 1131  .K..ZiZ.iK%.ZZi.
	defb 0a5h,02dh,086h,00eh,034h,0e1h,02dh,0a5h,00fh,00ch,00fh,003h,00ch,000h,016h,087h	; 1141  .-..4.-.........
	defb 007h,00fh,000h,000h,000h,000h,000h,000h,003h,00ch,000h,000h,000h,000h,000h,000h	; 1151  ................
	defb 000h,000h	; 1161

; ----------------------------------------------------------------------
; DATOS dibujo_1163: el tipo 14: 16 por 16 puntos, con su mascara
;   0x1163..0x11a5  (66 bytes)
DATA_dibujo_1163:
	defb 004h,010h,000h,000h,007h,00eh,000h,000h,03ch,04bh,000h,001h,069h,0a5h,000h,001h	; 1163  ........<K..i...
	defb 0f0h,04bh,000h,001h,0f0h,0a5h,000h,001h,0f0h,0c3h,000h,001h,0f0h,0a5h,000h,001h	; 1173  .K..............
	defb 0f0h,0c3h,000h,001h,078h,0e1h,000h,000h,078h,0c3h,000h,000h,034h,0e1h,000h,000h	; 1183  ....x...x...4...
	defb 012h,0c0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1193  ................
	defb 000h,000h	; 11a3

; ----------------------------------------------------------------------
; DATOS dibujo_11A5: el tipo 14: 16 por 16 puntos, con su mascara
;   0x11a5..0x11e7  (66 bytes)
DATA_dibujo_11A5:
	defb 004h,010h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 11a5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 11b5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,007h,00fh,00eh,000h,078h	; 11c5  ...............x
	defb 0a5h,0a5h,000h,007h,00fh,00eh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 11d5  ................
	defb 000h,000h	; 11e5

; ----------------------------------------------------------------------
; DATOS dibujo_11E7: el tipo 14: 16 por 16 puntos, con su mascara
;   0x11e7..0x1229  (66 bytes)
DATA_dibujo_11E7:
	defb 004h,010h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 11e7  ................
	defb 000h,000h,000h,000h,012h,0c0h,000h,000h,034h,0e1h,000h,000h,078h,0c3h,000h,001h	; 11f7  ........4...x...
	defb 078h,0e1h,000h,001h,0f0h,0c3h,000h,001h,0f0h,0a5h,000h,001h,0f0h,0c3h,000h,001h	; 1207  x...............
	defb 0f0h,0a5h,000h,001h,0f0h,04bh,000h,001h,069h,0a5h,000h,000h,03ch,04bh,000h,000h	; 1217  .....K..i...<K..
	defb 007h,00eh	; 1227

; ----------------------------------------------------------------------
; DATOS dibujo_1229: el tipo 15: 48 por 16 puntos, con su mascara
;   0x1229..0x12eb  (194 bytes)
DATA_dibujo_1229:
	defb 00ch,010h,003h,008h,000h,000h,000h,000h,000h,000h,003h,00fh,000h,000h,016h,008h	; 1229  ................
	defb 000h,000h,000h,000h,000h,000h,01eh,0e1h,008h,000h,025h,00fh,00ch,000h,000h,000h	; 1239  ..........%.....
	defb 000h,003h,069h,0d2h,008h,000h,016h,078h,086h,00fh,00ch,000h,000h,01eh,0b4h,03ch	; 1249  ..i....x.......<
	defb 008h,000h,003h,0c3h,0c3h,0a5h,087h,00fh,00fh,069h,0c3h,069h,008h,000h,016h,096h	; 1259  .........i.i....
	defb 05ah,05ah,04bh,0a5h,096h,0b4h,00fh,0c3h,000h,000h,025h,0a5h,04bh,0e1h,096h,05ah	; 1269  ZZK.......%.K..Z
	defb 069h,0e1h,087h,0c3h,00fh,00fh,03ch,04bh,0d2h,0b4h,04bh,0e1h,0b4h,0d2h,05ah,0a5h	; 1279  i.....<K..K...Z.
	defb 0a5h,0a5h,05ah,0f0h,096h,05ah,0a5h,01eh,0f0h,0a5h,0d2h,096h,05ah,0c3h,078h,0f0h	; 1289  ..Z..Z......Z.x.
	defb 04bh,0d2h,05ah,0a5h,0e1h,00fh,03ch,078h,0f0h,00eh,05ah,0b4h,096h,0b4h,0e1h,0d2h	; 1299  K.Z...<x..Z.....
	defb 00fh,0a5h,0b4h,00fh,00fh,008h,03ch,0c3h,03ch,078h,087h,069h,0f0h,0f0h,069h,0f0h	; 12a9  ......<.<x.i..i.
	defb 0c3h,000h,007h,0e1h,03ch,00fh,00ch,03ch,00fh,00fh,0c3h,00fh,00eh,000h,001h,00fh	; 12b9  ....<..<........
	defb 025h,008h,000h,025h,008h,001h,069h,00ch,000h,000h,000h,000h,034h,00ch,000h,034h	; 12c9  %..%..i.....4..4
	defb 00ch,000h,03ch,087h,000h,000h,000h,000h,025h,008h,000h,025h,008h,000h,007h,069h	; 12d9  ..<.....%..%...i
	defb 008h,000h	; 12e9

; ----------------------------------------------------------------------
; DATOS dibujo_12EB: el tipo 15: 56 por 24 puntos, con su mascara
;   0x12eb..0x143d  (338 bytes)
DATA_dibujo_12EB:
	defb 00eh,018h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 12eb  ................
	defb 000h,00eh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,04bh	; 12fb  ...............K
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,003h,087h,00eh,000h	; 130b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,012h,03ch,0c3h,00fh,008h,000h	; 131b  ...........<....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,003h,0c3h,0e1h,05ah,00fh,000h,000h,000h	; 132b  ...........Z....
	defb 000h,000h,000h,000h,000h,000h,016h,096h,04bh,0a5h,0a5h,00fh,000h,000h,000h,000h	; 133b  ........K.......
	defb 000h,000h,000h,000h,02dh,0a5h,05ah,0f0h,05ah,02dh,00fh,008h,000h,000h,000h,000h	; 134b  ....-.Z.Z-......
	defb 000h,000h,078h,04bh,0c3h,0e1h,0b4h,05ah,05ah,00fh,00fh,00fh,00fh,00eh,000h,000h	; 135b  ..xK...ZZ.......
	defb 05ah,0f0h,0a5h,0b4h,069h,0a5h,0a5h,0a5h,0a5h,0a5h,0a5h,0c3h,008h,000h,03ch,0b4h	; 136b  Z...i.........<.
	defb 0c3h,05ah,0c3h,0f0h,0d2h,05ah,05ah,078h,0f0h,0b4h,00ch,000h,016h,0c3h,00fh,0e1h	; 137b  .Z...ZZx........
	defb 0a5h,01eh,0d2h,0a5h,0f0h,0c3h,00fh,069h,086h,000h,003h,0e1h,03ch,096h,069h,0c3h	; 138b  .......i....<.i.
	defb 00fh,0f0h,0c3h,01eh,05ah,03ch,00fh,000h,001h,00fh,069h,00bh,069h,02dh,0a5h,00fh	; 139b  ....Z<....i.i-..
	defb 03ch,0f0h,0a5h,096h,04bh,000h,000h,000h,04bh,000h,03ch,00fh,078h,05ah,04bh,03ch	; 13ab  <...K...K.<.xZK<
	defb 0f0h,0b4h,02dh,000h,000h,000h,069h,008h,016h,086h,00fh,0b4h,0e1h,087h,03ch,096h	; 13bb  ..-...i.......<.
	defb 069h,000h,000h,000h,04bh,000h,003h,0c3h,009h,00fh,0b4h,0e1h,0c3h,01eh,04bh,000h	; 13cb  i...K.........K.
	defb 000h,000h,02dh,008h,001h,03ch,00ch,001h,00fh,0b4h,086h,016h,086h,000h,000h,000h	; 13db  ..-..<..........
	defb 007h,000h,000h,007h,008h,000h,001h,00fh,00ch,003h,084h,000h,000h,000h,000h,000h	; 13eb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,001h,086h,000h,000h,000h,000h,000h,000h,000h	; 13fb  ................
	defb 000h,000h,000h,000h,000h,001h,0c3h,008h,000h,000h,000h,000h,000h,000h,000h,000h	; 140b  ................
	defb 000h,000h,000h,001h,078h,00fh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 141b  ....x...........
	defb 000h,000h,01eh,0e1h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 142b  ................
	defb 003h,00fh	; 143b

; ----------------------------------------------------------------------
; DATOS dibujo_143D: el tipo 12: 16 por 24 puntos, con su mascara
;   0x143d..0x149f  (98 bytes)
DATA_dibujo_143D:
	defb 004h,018h,000h,000h,00fh,00bh,000h,001h,078h,02dh,000h,003h,0c3h,0c3h,000h,00fh	; 143d  ........x-......
	defb 00fh,00eh,001h,05ah,0e1h,008h,003h,00fh,00fh,00ch,012h,03ch,0f0h,084h,007h,00fh	; 144d  ...Z.......<....
	defb 00fh,00eh,025h,078h,0f0h,0c2h,00fh,00fh,00fh,00fh,04bh,0f0h,0b4h,069h,00fh,00fh	; 145d  ..%x......K..i..
	defb 00fh,00fh,04bh,0f0h,078h,0a5h,00fh,00fh,00fh,00fh,04bh,0f0h,0b4h,069h,00fh,00fh	; 146d  ..K.x.....K..i..
	defb 00fh,00fh,025h,078h,0f0h,0c2h,007h,00fh,00fh,00eh,012h,03ch,0f0h,084h,003h,00fh	; 147d  ..%x.......<....
	defb 00fh,00ch,001h,096h,0f0h,008h,001h,00fh,00fh,008h,000h,02dh,0c3h,000h,000h,007h	; 148d  ...........-....
	defb 00eh,000h	; 149d

; ----------------------------------------------------------------------
; DATOS dibujo_149F: el tipo 10: 32 por 24 puntos, con su mascara
;   0x149f..0x1561  (194 bytes)
DATA_dibujo_149F:
	defb 008h,018h,000h,000h,003h,00fh,00fh,000h,000h,000h,000h,000h,01eh,0f0h,069h,008h	; 149f  ..............i.
	defb 000h,000h,000h,003h,03ch,096h,087h,00ch,000h,000h,000h,01eh,0a5h,04bh,0d2h,084h	; 14af  ....<........K..
	defb 000h,000h,003h,078h,0d2h,01eh,069h,00eh,000h,000h,016h,0d2h,0f0h,0e1h,0f0h,069h	; 14bf  ...x..i........i
	defb 000h,000h,034h,0b4h,0f0h,078h,0f0h,087h,008h,000h,016h,0f0h,0c3h,0b4h,0b4h,0b4h	; 14cf  ..4..x..........
	defb 00ch,000h,003h,00fh,03ch,04bh,078h,04bh,087h,000h,001h,03ch,05ah,0b4h,0b4h,0f0h	; 14df  ....<KxK...<Z...
	defb 02dh,008h,000h,016h,0e1h,05ah,0d2h,0e1h,0d2h,00ch,000h,003h,00fh,00fh,01eh,078h	; 14ef  -....Z.........x
	defb 0e1h,086h,00fh,00fh,00bh,078h,0e1h,0f0h,0b4h,04bh,05ah,0d2h,00fh,0b4h,0a5h,0d2h	; 14ff  .....x...KZ.....
	defb 0d2h,086h,02dh,0e1h,0d2h,078h,04bh,02dh,078h,0c3h,05ah,096h,00fh,00fh,03ch,0d2h	; 150f  ..-..xK-x.Z...<.
	defb 0f0h,086h,05ah,00fh,02dh,0f0h,05ah,0f0h,0d2h,04bh,01eh,009h,05ah,0e1h,0a5h,0c3h	; 151f  ..Z.-.Z..K..Z...
	defb 0a5h,00eh,003h,008h,03ch,069h,0a5h,0b4h,04bh,00ch,000h,000h,00fh,087h,02dh,078h	; 152f  ....<i..K.....-x
	defb 0d2h,084h,000h,000h,03ch,078h,0d2h,0d2h,0e1h,00eh,000h,000h,05ah,0f0h,0d2h,0f0h	; 153f  ....<x......Z...
	defb 069h,0c2h,000h,000h,03ch,0f0h,0a5h,0e1h,0b4h,087h,000h,000h,007h,00fh,078h,0d2h	; 154f  i...<.........x.
	defb 078h,0e1h	; 155f

; ----------------------------------------------------------------------
; DATOS dibujo_1561: el tipo 10: 48 por 8 puntos, con su mascara
;   0x1561..0x15c3  (98 bytes)
DATA_dibujo_1561:
	defb 00ch,008h,000h,000h,000h,01eh,0f0h,0d2h,0f0h,0c3h,00bh,008h,000h,000h,000h,000h	; 1561  ................
	defb 001h,069h,0f0h,078h,03ch,0f0h,03ch,008h,000h,000h,000h,000h,001h,0d2h,0b4h,0c3h	; 1571  .i.x<.<.........
	defb 069h,0f0h,0c3h,008h,000h,000h,000h,007h,00fh,069h,0c3h,00eh,01eh,0a5h,0f0h,00eh	; 1581  i........i......
	defb 000h,000h,000h,034h,069h,03ch,0e1h,008h,003h,05ah,0b4h,0c3h,00ch,000h,000h,003h	; 1591  ...4i<...Z......
	defb 0d2h,0d2h,0b4h,00ch,016h,00fh,05ah,078h,087h,00eh,000h,001h,078h,0f0h,0f0h,00eh	; 15a1  ......Zx....x...
	defb 02dh,0b4h,00fh,0a5h,0f0h,0c2h,000h,000h,01eh,0c3h,0e1h,0c3h,0d2h,04bh,009h,00fh	; 15b1  -............K..
	defb 00fh,00ch	; 15c1

; ----------------------------------------------------------------------
; DATOS dibujo_15C3: el tipo 10: 48 por 8 puntos, con su mascara
;   0x15c3..0x1625  (98 bytes)
DATA_dibujo_15C3:
	defb 00ch,008h,000h,000h,001h,078h,0e1h,0f0h,0e1h,0f0h,00eh,000h,000h,00fh,000h,000h	; 15c3  .....x..........
	defb 000h,03ch,0d2h,0f0h,0c3h,0f0h,0c3h,00eh,007h,069h,000h,000h,000h,007h,0e1h,0d2h	; 15d3  .<.......i......
	defb 01eh,078h,0f0h,0c3h,03ch,0c3h,000h,000h,000h,001h,03ch,0e1h,00bh,0a5h,0b4h,0f0h	; 15e3  .x..<.....<.....
	defb 0f0h,00eh,000h,000h,000h,000h,007h,0b4h,00dh,01eh,05ah,05ah,04bh,008h,000h,000h	; 15f3  ..........ZZK...
	defb 000h,001h,03ch,0d2h,086h,007h,00fh,00fh,00eh,000h,000h,000h,000h,007h,0d2h,0f0h	; 1603  ..<.............
	defb 0c3h,008h,000h,000h,000h,000h,000h,000h,000h,03ch,078h,03ch,0b4h,00ch,000h,000h	; 1613  .........<x<....
	defb 000h,000h	; 1623

; ----------------------------------------------------------------------
; DATOS dibujo_1625: el tipo 10: 48 por 8 puntos, con su mascara
;   0x1625..0x1687  (98 bytes)
DATA_dibujo_1625:
	defb 00ch,008h,000h,000h,000h,00fh,03ch,0b4h,0c3h,0c3h,008h,000h,000h,000h,000h,000h	; 1625  ......<.........
	defb 001h,05ah,04bh,0f0h,0b4h,03ch,00eh,000h,000h,000h,000h,000h,001h,0a5h,087h,03ch	; 1635  .ZK..<.........<
	defb 0f0h,0c3h,0c3h,008h,000h,000h,000h,007h,00fh,078h,04bh,007h,0f0h,0b4h,03ch,00eh	; 1645  .........xK...<.
	defb 000h,000h,000h,034h,069h,02dh,0a5h,009h,00fh,0d2h,0c3h,0c3h,00ch,000h,000h,003h	; 1655  ...4i-..........
	defb 0d2h,05ah,078h,00ch,016h,0b4h,0a5h,0b4h,087h,00eh,000h,001h,069h,0f0h,0b4h,00fh	; 1665  .Zx.........i...
	defb 03ch,0f0h,01eh,05ah,078h,0c3h,000h,000h,01eh,0c3h,0e1h,0c3h,0d2h,0c3h,00bh,00fh	; 1675  <..Zx...........
	defb 00fh,00ch	; 1685

; ----------------------------------------------------------------------
; DATOS suelto_dibujo_1687: 32 por 24 puntos: no lo usa nadie
;   0x1687..0x1749  (194 bytes)
DATA_suelto_dibujo_1687:
	defb 008h,018h,000h,000h,007h,00fh,00fh,00eh,000h,000h,000h,001h,03ch,078h,0f0h,0c3h	; 1687  ............<x..
	defb 008h,000h,000h,003h,0f0h,0e1h,03ch,078h,00eh,000h,000h,007h,069h,0c3h,00fh,0d2h	; 1697  ......<x....i...
	defb 0c3h,000h,000h,01eh,03ch,096h,03ch,03ch,069h,008h,003h,069h,078h,0c3h,0f0h,087h	; 16a7  ....<.<<i..ix...
	defb 0b4h,00ch,016h,0b4h,0d2h,0f0h,0b4h,05ah,05ah,086h,034h,0f0h,0f0h,0f0h,069h,087h	; 16b7  .......ZZ.4...i.
	defb 02dh,0c2h,016h,0d2h,0f0h,02dh,0b4h,078h,05ah,0c3h,025h,00fh,00fh,096h,0b4h,00fh	; 16c7  -....-.xZ.%.....
	defb 01eh,069h,007h,03ch,05ah,03ch,069h,0f0h,0a5h,0e1h,001h,04bh,00fh,0f0h,087h,00fh	; 16d7  .i.<Z<i....K....
	defb 00fh,0c3h,000h,03ch,0f0h,0c3h,078h,0f0h,0a5h,0e1h,000h,007h,00fh,00fh,00fh,00fh	; 16e7  ...<..x.........
	defb 01eh,04bh,000h,000h,02dh,0f0h,0f0h,0f0h,05ah,0e1h,000h,000h,007h,00fh,00fh,00fh	; 16f7  .K..-...Z.......
	defb 02dh,0c3h,000h,000h,012h,078h,078h,0d2h,05ah,0c2h,000h,000h,003h,00fh,00fh,00fh	; 1707  -....xx.Z.......
	defb 0a5h,086h,000h,000h,001h,0b4h,0b4h,05ah,078h,00ch,000h,000h,001h,00fh,00fh,02dh	; 1717  .......Zx......-
	defb 0c3h,00ch,000h,000h,000h,02dh,0e1h,096h,0a5h,086h,000h,000h,000h,007h,00fh,03ch	; 1727  .....-.........<
	defb 05ah,04bh,000h,000h,000h,003h,0b4h,04bh,0f0h,0e1h,000h,000h,000h,001h,00fh,00eh	; 1737  ZK.....K........
	defb 00fh,00fh	; 1747

; ----------------------------------------------------------------------
; DATOS suelto_dibujo_1749: 32 por 24 puntos: no lo usa nadie
;   0x1749..0x180b  (194 bytes)
DATA_suelto_dibujo_1749:
	defb 008h,018h,000h,000h,007h,00fh,00fh,00eh,000h,000h,000h,001h,03ch,078h,0f0h,0c3h	; 1749  ............<x..
	defb 008h,000h,000h,003h,078h,0c3h,03ch,078h,00eh,000h,000h,016h,02dh,096h,00fh,0d2h	; 1759  ....x.<x....-...
	defb 0c3h,000h,000h,00fh,096h,02dh,03ch,03ch,069h,008h,003h,069h,078h,0c3h,078h,087h	; 1769  .....-<<i..ix.x.
	defb 0b4h,00ch,016h,0f0h,0f0h,0f0h,0f0h,05ah,05ah,086h,034h,0b4h,0d2h,0e1h,0e1h,087h	; 1779  .......ZZ.4.....
	defb 02dh,0c2h,016h,0f0h,0f0h,03ch,078h,078h,05ah,0c3h,025h,078h,0c3h,0d2h,03ch,00fh	; 1789  -....<xxZ.%x..<.
	defb 01eh,069h,007h,00fh,02dh,0a5h,069h,0f0h,0a5h,0e1h,002h,02dh,0d2h,05ah,087h,00fh	; 1799  .i..-.i....-.Z..
	defb 00fh,0c3h,001h,05ah,087h,0e1h,078h,0f0h,0a5h,0e1h,003h,0b4h,03ch,00fh,00fh,00fh	; 17a9  ...Z..x.....<...
	defb 01eh,04bh,001h,069h,0c3h,0b4h,0f0h,0f0h,05ah,0e1h,003h,0a5h,00fh,00fh,00fh,00fh	; 17b9  .K.i....Z.......
	defb 02dh,0c3h,001h,01eh,01eh,078h,078h,0d2h,05ah,0c2h,000h,003h,00bh,00fh,00fh,00fh	; 17c9  -....xx.Z.......
	defb 0a5h,086h,000h,000h,001h,0b4h,0b4h,05ah,078h,00ch,000h,000h,001h,00fh,00fh,02dh	; 17d9  .......Zx......-
	defb 0c3h,00ch,000h,000h,000h,02dh,0e1h,096h,0a5h,086h,000h,000h,000h,007h,00fh,03ch	; 17e9  .....-.........<
	defb 05ah,04bh,000h,000h,000h,003h,0b4h,04bh,0f0h,0e1h,000h,000h,000h,001h,00fh,00eh	; 17f9  ZK.....K........
	defb 00fh,00fh	; 1809

; ----------------------------------------------------------------------
; DATOS suelto_dibujo_180B: 16 por 16 puntos: no lo usa nadie
;   0x180b..0x184d  (66 bytes)
DATA_suelto_dibujo_180B:
	defb 004h,010h,000h,000h,000h,000h,000h,00fh,00fh,000h,003h,078h,0e1h,00ch,016h,0d2h	; 180b  ...........x....
	defb 05ah,086h,02dh,087h,0b4h,04bh,05ah,05ah,069h,0a5h,00fh,087h,096h,069h,05ah,04bh	; 181b  Z.-..KZZi....iZK
	defb 02dh,0e1h,00fh,02dh,05ah,0a5h,05ah,0d2h,02dh,0e1h,00fh,00fh,096h,0a5h,02dh,0f0h	; 182b  -..-Z.Z.-.....-.
	defb 04bh,04bh,007h,00fh,03ch,086h,003h,05ah,0c3h,00ch,000h,00fh,00fh,000h,000h,000h	; 183b  KK..<..Z........
	defb 000h,000h	; 184b

; ----------------------------------------------------------------------
; DATOS suelto_dibujo_184D: 40 por 24 puntos: no lo usa nadie
;   0x184d..0x193f  (242 bytes)
DATA_suelto_dibujo_184D:
	defb 00ah,018h,000h,000h,000h,000h,000h,000h,000h,000h,000h,004h,000h,000h,001h,00fh	; 184d  ................
	defb 008h,000h,000h,000h,007h,00eh,000h,000h,007h,0f0h,008h,000h,000h,001h,02dh,0c3h	; 185d  ..............-.
	defb 000h,001h,03ch,069h,008h,000h,000h,007h,0f0h,00eh,000h,003h,0d2h,0c3h,000h,000h	; 186d  ..<i............
	defb 007h,03ch,04bh,084h,000h,016h,078h,086h,000h,007h,03ch,0d2h,0b4h,00eh,000h,025h	; 187d  .<K...x...<....%
	defb 0f0h,084h,003h,03ch,0e1h,0e1h,0e1h,0c3h,000h,034h,0f0h,00fh,01eh,0e1h,0d2h,0d2h	; 188d  ...<.....4......
	defb 0f0h,086h,003h,01eh,0c3h,0b4h,078h,0d2h,0e1h,03ch,05ah,00ch,016h,04bh,03ch,0e1h	; 189d  ......x..<Z..K<.
	defb 0d2h,0f0h,01eh,069h,0e1h,00ch,03ch,0b4h,0d2h,078h,0b4h,087h,087h,0b4h,0f0h,086h	; 18ad  ...i..<..x......
	defb 078h,069h,0f0h,0f0h,069h,02dh,00fh,0b4h,069h,04bh,05ah,0f0h,0b4h,078h,087h,0d2h	; 18bd  xi..i-..iKZ..x..
	defb 01eh,078h,0d2h,00eh,03ch,05ah,01eh,0f0h,0e1h,02dh,04bh,0d2h,0f0h,084h,007h,0a5h	; 18cd  .x..<Z...-K.....
	defb 0a5h,0d2h,05ah,00fh,03ch,0b4h,05ah,00eh,001h,01eh,05ah,00fh,02dh,0f0h,0d2h,0f0h	; 18dd  ..Z.<.Z...Z.-...
	defb 0e1h,0c3h,001h,069h,00fh,096h,04bh,01eh,0e1h,0e1h,0f0h,0a5h,001h,0b4h,078h,02dh	; 18ed  ...i..K.......x-
	defb 0a5h,0c3h,0e1h,0b4h,0b4h,00fh,001h,0f0h,0a5h,078h,0f0h,096h,0d2h,078h,0c3h,086h	; 18fd  .........x...x..
	defb 001h,05ah,0c3h,0d2h,0f0h,069h,0b4h,0d2h,0f0h,00ch,000h,03ch,078h,078h,05ah,0f0h	; 190d  .Z...i.....<xxZ.
	defb 0e1h,0e1h,04bh,008h,001h,04bh,02dh,02dh,03ch,04bh,0c3h,078h,02dh,000h,000h,00eh	; 191d  ..K..K--<K.x-...
	defb 04bh,007h,04bh,00eh,00eh,00fh,087h,000h,000h,004h,00eh,000h,00eh,004h,004h,001h	; 192d  K.K.............
	defb 00ch,000h	; 193d

; ----------------------------------------------------------------------
; DATOS suelto_dibujo_193F: 40 por 24 puntos: no lo usa nadie
;   0x193f..0x1a31  (242 bytes)
DATA_suelto_dibujo_193F:
	defb 00ah,018h,000h,000h,000h,003h,00fh,00eh,000h,000h,000h,000h,000h,00fh,00eh,01eh	; 193f  ................
	defb 0b4h,0c3h,000h,000h,000h,000h,001h,05ah,04bh,069h,0f0h,00eh,000h,000h,001h,00eh	; 194f  .......ZKi......
	defb 001h,0b4h,0a5h,0b4h,0c3h,008h,000h,000h,00fh,0c2h,001h,078h,078h,01eh,087h,00fh	; 195f  ...........xx...
	defb 00fh,00fh,078h,087h,001h,0b4h,0e1h,0e1h,01eh,05ah,05ah,0b4h,0b4h,02dh,001h,0f0h	; 196f  ..x......ZZ..-..
	defb 0f0h,0d2h,0a5h,0a5h,0f0h,05ah,0d2h,0c3h,001h,05ah,0b4h,0f0h,0f0h,078h,0d2h,0d2h	; 197f  .....Z...Z...x..
	defb 078h,0a5h,000h,02dh,0e1h,078h,0b4h,0c3h,03ch,0b4h,0d2h,00fh,000h,05ah,078h,03ch	; 198f  x..-.x..<....Zx<
	defb 0c3h,00fh,04bh,078h,078h,086h,000h,069h,0d2h,0e1h,0d2h,02dh,01eh,03ch,0b4h,0c2h	; 199f  ..Kxx..i...-.<..
	defb 000h,078h,03ch,078h,069h,05ah,096h,078h,0f0h,04bh,000h,04bh,00fh,0d2h,0f0h,02dh	; 19af  .x<xiZ.x.K.K...-
	defb 04bh,0e1h,0a5h,02dh,001h,00eh,001h,03ch,0d2h,0c3h,03ch,05ah,0f0h,00fh,007h,0e1h	; 19bf  K..-...<..<Z....
	defb 00ch,007h,078h,078h,0c3h,0e1h,0c3h,086h,03ch,04bh,087h,00bh,087h,0d2h,0b4h,0b4h	; 19cf  ..xx....<K......
	defb 0a5h,00ch,069h,0a5h,078h,03ch,078h,02dh,0d2h,0d2h,0c3h,000h,03ch,03ch,01eh,0d2h	; 19df  ..i.x<x-....<<..
	defb 02dh,0d2h,0c3h,0b4h,069h,008h,007h,05ah,0c3h,0a5h,087h,03ch,05ah,0f0h,096h,008h	; 19ef  -...i..Z...<Z...
	defb 003h,0a5h,078h,00fh,05ah,0e1h,0a5h,0d2h,04bh,008h,001h,0f0h,087h,0e1h,0f0h,0d2h	; 19ff  ..x.Z...K.......
	defb 078h,0b4h,086h,000h,001h,069h,0f0h,0b4h,0b4h,03ch,0f0h,04bh,0c3h,000h,003h,096h	; 1a0f  x....i...<.K....
	defb 04bh,0c3h,0c3h,04bh,0d2h,00eh,00eh,000h,001h,00dh,00dh,00eh,00eh,00eh,00fh,00ch	; 1a1f  K..K............
	defb 000h,000h	; 1a2f

; ----------------------------------------------------------------------
; DATOS suelto_dibujo_1A31: 24 por 24 puntos: no lo usa nadie
;   0x1a31..0x1ac3  (146 bytes)
DATA_suelto_dibujo_1A31:
	defb 006h,018h,000h,000h,000h,001h,00ch,000h,000h,000h,000h,003h,086h,000h,000h,000h	; 1a31  ................
	defb 000h,016h,04bh,000h,000h,000h,000h,02dh,0a5h,000h,000h,000h,001h,05ah,0e1h,008h	; 1a41  ..K....-.....Z..
	defb 000h,001h,00fh,0b4h,0d2h,008h,000h,007h,0d2h,05ah,0f0h,00ch,001h,03ch,00fh,0b4h	; 1a51  .........Z...<..
	defb 0e1h,084h,003h,0c3h,0a5h,05ah,0f0h,084h,016h,01eh,05ah,03ch,0f0h,00eh,025h,00fh	; 1a61  .....Z....Z<..%.
	defb 0f0h,087h,0e1h,04ah,02dh,01eh,0b4h,069h,00fh,0c3h,04bh,02dh,0f0h,0d2h,0f0h,069h	; 1a71  ...J-..i..K-...i
	defb 04bh,05ah,0d2h,0f0h,0d2h,0e1h,04bh,03ch,096h,078h,078h,0a5h,04bh,05ah,0f0h,0e1h	; 1a81  KZ....K<.xx.KZ..
	defb 096h,0e1h,04bh,03ch,0f0h,0b4h,078h,0a5h,02dh,05ah,0b4h,0f0h,0d2h,0c3h,025h,03ch	; 1a91  ..K<..x.-Z....%<
	defb 0f0h,078h,0f0h,04ah,016h,01eh,0b4h,0e1h,0e1h,086h,003h,0c3h,069h,0f0h,0b4h,00ch	; 1aa1  .x.J........i...
	defb 001h,03ch,01eh,02dh,0c3h,008h,000h,007h,0f0h,0f0h,00eh,000h,000h,001h,00fh,00fh	; 1ab1  .<.-............
	defb 008h,000h	; 1ac1

; ----------------------------------------------------------------------
; DATOS dibujo_1AC3: el tipo 19: 16 por 16 puntos, con su mascara
;   0x1ac3..0x1b05  (66 bytes)
DATA_dibujo_1AC3:
	defb 004h,010h,000h,003h,005h,000h,000h,01eh,00fh,008h,001h,0b4h,069h,00ch,012h,0e1h	; 1ac3  ............i...
	defb 0d2h,086h,034h,04bh,02dh,0c3h,01eh,096h,01eh,086h,034h,0a5h,05ah,00eh,05ah,00fh	; 1ad3  ..4K-.....4.Z.Z.
	defb 0a5h,084h,03ch,0a5h,01eh,00eh,016h,0c3h,0a5h,0c2h,05ah,0a5h,05ah,0a5h,03ch,0f0h	; 1ae3  ..<.......Z.Z.<.
	defb 0b4h,00eh,007h,0d2h,078h,00ch,016h,069h,0a5h,086h,003h,01eh,00fh,00ch,001h,005h	; 1af3  ....x..i........
	defb 00ah,000h	; 1b03

; ----------------------------------------------------------------------
; DATOS dibujo_1B05: el tipo 7: 16 por 16 puntos, con su mascara
;   0x1b05..0x1b47  (66 bytes)
DATA_dibujo_1B05:
	defb 004h,010h,001h,00fh,00fh,008h,001h,0f0h,0f0h,008h,001h,096h,05ah,008h,001h,00fh	; 1b05  ............Z...
	defb 00fh,008h,000h,034h,04ah,000h,000h,02dh,00fh,000h,001h,05ah,0e1h,008h,007h,0a5h	; 1b15  ...4J..-...Z....
	defb 0d2h,00ch,03ch,05ah,0e1h,086h,069h,0c3h,0c3h,0c3h,078h,03ch,03ch,02dh,078h,087h	; 1b25  ..<Z..i...x<<-x.
	defb 0c3h,0e1h,078h,03ch,03ch,02dh,02dh,0c3h,00fh,0c3h,007h,0b4h,03ch,04ah,003h,00fh	; 1b35  ..x<<--.....<J..
	defb 00fh,00ch	; 1b45

; ----------------------------------------------------------------------
; DATOS dibujo_1B47: el tipo 8: 16 por 16 puntos, con su mascara
;   0x1b47..0x1b89  (66 bytes)
DATA_dibujo_1B47:
	defb 004h,010h,003h,00fh,00fh,00ch,016h,0f0h,0f0h,086h,034h,00fh,096h,04ah,025h,03ch	; 1b47  ..........4..J%<
	defb 078h,0c2h,016h,05ah,0e1h,086h,003h,087h,01eh,00ch,001h,078h,0e1h,008h,003h,087h	; 1b57  x..Z.......x....
	defb 01eh,00ch,003h,087h,01eh,00ch,001h,078h,0e1h,008h,003h,087h,01eh,00ch,016h,01eh	; 1b67  .......x........
	defb 0e1h,086h,025h,02dh,0b4h,0c2h,034h,01eh,05ah,04ah,016h,0f0h,0f0h,086h,003h,00fh	; 1b77  ..%-..4.ZJ......
	defb 00fh,00ch	; 1b87

; ----------------------------------------------------------------------
; DATOS dibujo_1B89: el tipo 7: 16 por 16 puntos, con su mascara
;   0x1b89..0x1bcb  (66 bytes)
DATA_dibujo_1B89:
	defb 004h,010h,000h,000h,000h,000h,003h,00fh,00fh,00ch,016h,0f0h,0f0h,086h,034h,078h	; 1b89  ..............4x
	defb 0e1h,0c2h,025h,0e1h,078h,04ah,025h,0d2h,0b4h,0c2h,025h,0a5h,0d2h,0c2h,025h,05ah	; 1b99  ..%.xJ%...%...%Z
	defb 069h,0c2h,025h,04bh,0a5h,0c2h,025h,02dh,05ah,0c2h,025h,05ah,0b4h,0c2h,025h,02dh	; 1ba9  i.%K..%-Z.%Z..%-
	defb 05ah,0c2h,034h,00fh,0a5h,0c2h,016h,0f0h,0f0h,086h,003h,00fh,00fh,00ch,000h,000h	; 1bb9  Z.4.............
	defb 000h,000h	; 1bc9

; ----------------------------------------------------------------------
; DATOS dibujo_1BCB: el tipo 9: 16 por 16 puntos, con su mascara
;   0x1bcb..0x1c0d  (66 bytes)
DATA_dibujo_1BCB:
	defb 004h,010h,000h,000h,00fh,00eh,000h,003h,05ah,0a5h,000h,016h,0a5h,0e1h,000h,034h	; 1bcb  ........Z......4
	defb 05ah,0c3h,000h,016h,087h,00eh,001h,01eh,0c3h,00ch,007h,0c3h,096h,086h,03ch,02dh	; 1bdb  Z.............<-
	defb 03ch,04bh,069h,01eh,078h,0a5h,04bh,04bh,0d2h,0a5h,05ah,01eh,078h,02dh,04bh,02dh	; 1beb  <Ki.x.KK..Z.x-K-
	defb 0a5h,0a5h,069h,096h,05ah,069h,03ch,00fh,0a5h,0c3h,016h,0f0h,0f0h,086h,003h,00fh	; 1bfb  ..i.Zi<.........
	defb 00fh,00ch	; 1c0b

; ----------------------------------------------------------------------
; DATOS suelto_dibujo_1C0D: 24 por 24 puntos: no lo usa nadie
;   0x1c0d..0x1c9f  (146 bytes)
DATA_suelto_dibujo_1C0D:
	defb 006h,018h,000h,007h,00fh,008h,000h,000h,000h,078h,0f0h,087h,008h,000h,001h,0f0h	; 1c0d  .........x......
	defb 0f0h,0f0h,086h,000h,012h,0f0h,0f0h,0f0h,0e1h,008h,012h,0f0h,0f0h,0f0h,0f0h,084h	; 1c1d  ................
	defb 034h,0f0h,0f0h,00fh,078h,0c2h,034h,0f0h,00fh,000h,016h,0c2h,034h,087h,0f0h,008h	; 1c2d  4...x.4.....4...
	defb 001h,0e1h,025h,03ch,0e1h,000h,000h,069h,002h,034h,0e1h,000h,000h,069h,000h,034h	; 1c3d  ..%<...i.4...i.4
	defb 0f0h,008h,000h,069h,000h,012h,0f0h,084h,000h,069h,000h,001h,0f0h,0c2h,000h,069h	; 1c4d  ...i.....i.....i
	defb 000h,000h,078h,0c2h,000h,069h,000h,000h,078h,0c2h,000h,069h,000h,000h,078h,0c2h	; 1c5d  ..x..i..x..i..x.
	defb 000h,069h,000h,000h,078h,084h,000h,069h,000h,000h,078h,008h,000h,069h,000h,001h	; 1c6d  .i..x..i..x..i..
	defb 00fh,000h,001h,0e1h,000h,016h,0e1h,008h,016h,0c2h,000h,078h,0f0h,085h,078h,00ch	; 1c7d  ...........x..x.
	defb 001h,0f0h,096h,0d2h,0c3h,000h,012h,0c3h,009h,0f0h,00ch,000h,034h,00ch,000h,04bh	; 1c8d  ............4..K
	defb 000h,000h	; 1c9d

; ----------------------------------------------------------------------
; DATOS suelto_dibujo_1C9F: 24 por 24 puntos: no lo usa nadie
;   0x1c9f..0x1d31  (146 bytes)
DATA_suelto_dibujo_1C9F:
	defb 006h,018h,000h,000h,003h,0c3h,000h,000h,000h,000h,03ch,03ch,00ch,000h,000h,003h	; 1c9f  ..........<<....
	defb 0e1h,078h,0c3h,000h,000h,034h,0d2h,0f0h,0f0h,008h,000h,078h,0a5h,03ch,0f0h,084h	; 1caf  .x...4.....x.<..
	defb 001h,0f0h,086h,003h,0f0h,0c2h,012h,0f0h,084h,000h,03ch,0e1h,034h,0f0h,084h,000h	; 1cbf  ..........<.4...
	defb 012h,0e1h,034h,0f0h,084h,000h,001h,0e1h,034h,0f0h,084h,000h,000h,069h,034h,0f0h	; 1ccf  ..4.....4....i4.
	defb 084h,000h,000h,069h,034h,0f0h,084h,000h,000h,069h,034h,0f0h,084h,000h,000h,069h	; 1cdf  ...i4....i4....i
	defb 034h,0f0h,084h,000h,000h,069h,034h,0f0h,0c2h,000h,000h,069h,034h,0f0h,0e1h,000h	; 1cef  4....i4....i4...
	defb 000h,069h,034h,0f0h,0f0h,008h,000h,069h,012h,0f0h,0f0h,084h,000h,069h,001h,0f0h	; 1cff  .i4....i.....i..
	defb 0f0h,0c3h,001h,0e1h,000h,078h,0f0h,0f0h,01eh,0c2h,000h,034h,0f0h,0f0h,0f0h,00ch	; 1d0f  .....x.....4....
	defb 000h,003h,0f0h,0f0h,0c3h,000h,000h,000h,03ch,0f0h,00ch,000h,000h,000h,003h,0c3h	; 1d1f  ........<.......
	defb 000h,000h	; 1d2f

; ----------------------------------------------------------------------
; DATOS suelto_dibujo_1D31: 24 por 24 puntos: no lo usa nadie
;   0x1d31..0x1dc3  (146 bytes)
DATA_suelto_dibujo_1D31:
	defb 006h,018h,003h,000h,000h,000h,03ch,008h,034h,008h,000h,003h,0f0h,084h,078h,084h	; 1d31  ......<.4.....x.
	defb 000h,034h,0f0h,0c2h,034h,0c2h,000h,003h,0f0h,0c2h,034h,0c2h,000h,000h,078h,0e1h	; 1d41  .4..4.....4...x.
	defb 034h,0e1h,000h,006h,034h,0e1h,034h,0e1h,000h,069h,012h,0e1h,034h,0e1h,001h,0f0h	; 1d51  4...4.4..i..4...
	defb 01ah,0e1h,034h,0e1h,012h,0f0h,01ah,0e1h,034h,0e1h,001h,0f0h,009h,0e1h,034h,0e1h	; 1d61  ..4.....4.....4.
	defb 001h,0f0h,009h,0e1h,034h,0e1h,001h,0f0h,009h,0e1h,034h,0e1h,001h,0f0h,009h,0e1h	; 1d71  ....4.....4.....
	defb 034h,0e1h,001h,0f0h,008h,069h,034h,0e1h,001h,0f0h,008h,069h,034h,0e1h,001h,0f0h	; 1d81  4....i4....i4...
	defb 008h,069h,034h,0e1h,001h,0f0h,008h,069h,034h,0e1h,001h,0f0h,008h,069h,034h,0e1h	; 1d91  .i4....i4....i4.
	defb 001h,0f0h,008h,069h,034h,0e1h,001h,0f0h,008h,069h,034h,0e1h,001h,0f0h,085h,0e1h	; 1da1  ...i4....i4.....
	defb 012h,0f0h,01ah,0b4h,0d2h,0c2h,001h,0f0h,0b4h,01ah,0f0h,00ch,000h,03ch,0e1h,001h	; 1db1  .............<..
	defb 0c3h,000h	; 1dc1

; ----------------------------------------------------------------------
; DATOS suelto_dibujo_1DC3: 24 por 24 puntos: no lo usa nadie
;   0x1dc3..0x1e55  (146 bytes)
DATA_suelto_dibujo_1DC3:
	defb 006h,018h,000h,000h,003h,0c3h,000h,000h,000h,000h,03ch,03ch,00ch,000h,000h,003h	; 1dc3  ..........<<....
	defb 0c3h,0f0h,0c3h,000h,000h,03ch,0b4h,0f0h,0f0h,008h,001h,0f0h,04bh,01eh,0f0h,084h	; 1dd3  .....<......K...
	defb 012h,0e1h,084h,001h,078h,0c2h,012h,0e1h,008h,000h,034h,0c2h,012h,0e1h,000h,000h	; 1de3  ....x.....4.....
	defb 012h,0c2h,012h,0e1h,000h,000h,034h,0c2h,012h,0e1h,000h,001h,078h,084h,012h,0e1h	; 1df3  ......4.....x...
	defb 000h,016h,0e1h,008h,012h,0e1h,001h,078h,086h,000h,012h,0e1h,016h,0e1h,008h,000h	; 1e03  .......x........
	defb 012h,0e1h,078h,01eh,084h,000h,012h,0e1h,0c3h,0f0h,0c2h,000h,012h,0e1h,084h,078h	; 1e13  ..x............x
	defb 0e1h,000h,012h,0e1h,008h,034h,0f0h,008h,012h,0e1h,000h,012h,0f0h,008h,012h,0e1h	; 1e23  .....4..........
	defb 000h,012h,0f0h,084h,012h,0e1h,00ch,001h,0f0h,084h,012h,0d2h,0c2h,001h,0f0h,0c2h	; 1e33  ................
	defb 012h,0f0h,069h,000h,078h,0e1h,012h,0e1h,034h,008h,078h,0c2h,001h,0c2h,003h,000h	; 1e43  ..i.x...4.x.....
	defb 034h,00ch	; 1e53

; ----------------------------------------------------------------------
; DATOS suelto_dibujo_1E55: 24 por 24 puntos: no lo usa nadie
;   0x1e55..0x1ee7  (146 bytes)
DATA_suelto_dibujo_1E55:
	defb 006h,018h,000h,03ch,0c2h,000h,000h,069h,003h,0f0h,0e1h,000h,003h,0c2h,034h,0f0h	; 1e55  ...<...i......4.
	defb 0f0h,00fh,03ch,0c2h,012h,0f0h,0f0h,0f0h,0f0h,084h,001h,0f0h,0f0h,0f0h,0f0h,008h	; 1e65  ..<.............
	defb 000h,03ch,0f0h,0f0h,0c3h,000h,000h,003h,00fh,00fh,00ch,000h,000h,000h,001h,0f0h	; 1e75  .<..............
	defb 008h,000h,000h,000h,012h,0e1h,000h,000h,000h,000h,034h,0e1h,000h,000h,000h,000h	; 1e85  ..........4.....
	defb 034h,0e1h,000h,000h,000h,000h,034h,0f0h,008h,000h,000h,000h,012h,0f0h,084h,000h	; 1e95  4.....4.........
	defb 000h,000h,001h,0f0h,0c2h,000h,000h,000h,000h,078h,0c2h,000h,000h,000h,000h,078h	; 1ea5  .........x.....x
	defb 0c2h,000h,000h,000h,000h,078h,0c2h,000h,000h,001h,008h,078h,084h,000h,000h,012h	; 1eb5  .....x.....x....
	defb 084h,078h,008h,00ch,000h,03ch,0c3h,0c3h,003h,0c2h,003h,0f0h,0f0h,00fh,03ch,084h	; 1ec5  .x...<........<.
	defb 034h,0f0h,0f0h,0f0h,0f0h,084h,012h,0f0h,0f0h,0f0h,0f0h,008h,001h,0f0h,0f0h,0f0h	; 1ed5  4...............
	defb 0c3h,000h	; 1ee5

; ----------------------------------------------------------------------
; DATOS suelto_dibujo_1EE7: 24 por 24 puntos: no lo usa nadie
;   0x1ee7..0x1f79  (146 bytes)
DATA_suelto_dibujo_1EE7:
	defb 006h,018h,000h,000h,012h,0c3h,000h,000h,000h,000h,03ch,0f0h,00ch,000h,000h,003h	; 1ee7  ..........<.....
	defb 0f0h,0f0h,0c3h,000h,000h,03ch,0f0h,0f0h,0f0h,008h,001h,0f0h,00fh,0f0h,0f0h,084h	; 1ef7  .....<..........
	defb 012h,0e1h,000h,078h,0f0h,0c2h,034h,0c2h,000h,034h,0f0h,0e1h,034h,0c2h,000h,012h	; 1f07  ...x..4..4..4...
	defb 0f0h,0e1h,034h,0c2h,000h,001h,0f0h,0c2h,034h,0e1h,000h,001h,0f0h,00ch,012h,0f0h	; 1f17  ..4.....4.......
	defb 008h,000h,069h,000h,001h,0f0h,087h,00ch,04ah,000h,000h,03ch,0f0h,0c3h,004h,000h	; 1f27  ..i.....J..<....
	defb 000h,003h,0f0h,0f0h,00fh,000h,000h,000h,03ch,0f0h,0f0h,00ch,000h,000h,003h,0f0h	; 1f37  ........<.......
	defb 0f0h,0c2h,000h,00ch,000h,078h,0f0h,0e1h,001h,0c2h,000h,034h,0f0h,0e1h,012h,0e1h	; 1f47  .....x.....4....
	defb 000h,012h,0f0h,0e1h,034h,0b4h,008h,001h,0f0h,0c2h,034h,0b4h,084h,001h,0f0h,084h	; 1f57  ....4.....4.....
	defb 034h,01ah,0c3h,012h,0e1h,008h,025h,001h,078h,03ch,086h,000h,002h,000h,016h,0e1h	; 1f67  4.....%.x<......
	defb 008h,000h	; 1f77

; ----------------------------------------------------------------------
; DATOS dibujo_1F79: el tipo 0: 32 por 40 puntos, con su mascara
;   0x1f79..0x20bb  (322 bytes)
DATA_dibujo_1F79:
	defb 008h,028h,000h,000h,000h,004h,008h,000h,000h,000h,000h,000h,003h,00fh,00eh,000h	; 1f79  .(..............
	defb 000h,000h,000h,000h,00fh,04bh,087h,008h,000h,000h,000h,001h,03ch,0f0h,0e1h,00ch	; 1f89  .....K......<...
	defb 000h,000h,000h,003h,0d2h,0f0h,0f0h,087h,000h,000h,000h,016h,0f0h,0f0h,0b4h,0c3h	; 1f99  ................
	defb 008h,000h,000h,03ch,0f0h,0f0h,05ah,0d2h,00ch,000h,000h,016h,0f0h,05ah,0a5h,069h	; 1fa9  ...<..Z......Z.i
	defb 008h,000h,000h,03ch,0e1h,0a5h,078h,087h,000h,000h,001h,078h,0d2h,0f0h,0b4h,00eh	; 1fb9  ...<..x....x....
	defb 000h,000h,000h,03ch,0d2h,0f0h,0f0h,086h,000h,000h,001h,069h,0e1h,078h,0f0h,00ch	; 1fc9  ...<.......i.x..
	defb 000h,000h,003h,0d2h,096h,0f0h,0c3h,00ch,000h,000h,001h,02dh,05ah,0b4h,0e1h,086h	; 1fd9  ...........-Z...
	defb 000h,000h,003h,0d2h,0e1h,0c3h,01eh,04bh,000h,000h,016h,0f0h,078h,03ch,0d2h,04bh	; 1fe9  .......K....x<.K
	defb 000h,000h,03ch,0f0h,0f0h,0c3h,03ch,04bh,001h,00ch,007h,0f0h,0f0h,0f0h,0e1h,0c3h	; 1ff9  ..<...<K........
	defb 003h,00eh,03ch,03ch,0b4h,0f0h,096h,0a5h,01eh,0c3h,05ah,0d2h,078h,0f0h,05ah,069h	; 2009  ..<<......Z.x.Zi
	defb 03ch,0c3h,03ch,0e1h,078h,0e1h,0e1h,0e1h,0b4h,0c3h,05ah,0e1h,0b4h,0d2h,05ah,078h	; 2019  <.<.x.....Z...Zx
	defb 0b4h,0c3h,03ch,0d2h,05ah,03ch,03ch,078h,0d2h,086h,078h,0e1h,087h,0e1h,0f0h,03ch	; 2029  ..<.Z<<x..x....<
	defb 00fh,00ch,02dh,0e1h,078h,05ah,0e1h,087h,00dh,008h,016h,0f0h,0a5h,0a5h,0b4h,0c3h	; 2039  ..-.xZ..........
	defb 000h,000h,003h,0f0h,05ah,0b4h,0f0h,0c3h,000h,000h,003h,0f0h,0d2h,0b4h,0f0h,0a5h	; 2049  ....Z...........
	defb 008h,000h,001h,078h,0b4h,069h,0e1h,0c3h,000h,000h,000h,00fh,04bh,0d2h,05ah,00eh	; 2059  ...x.i......K.Z.
	defb 000h,000h,000h,007h,01eh,03ch,0b4h,0c3h,000h,000h,000h,001h,02dh,0c3h,0f0h,0c3h	; 2069  .....<......-...
	defb 008h,000h,000h,003h,078h,02dh,078h,03ch,00ch,000h,000h,016h,0b4h,0c3h,00fh,0e1h	; 2079  ....x-x<........
	defb 00eh,000h,000h,03ch,0f0h,087h,03ch,0d2h,0c3h,000h,000h,03ch,0f0h,02dh,01eh,0f0h	; 2089  ...<..<....<.-..
	defb 0c3h,000h,000h,016h,0f0h,0e1h,03ch,0f0h,086h,000h,000h,003h,078h,0c3h,016h,0f0h	; 2099  ......<.....x...
	defb 00ch,000h,000h,001h,00fh,00eh,03ch,0c3h,008h,000h,000h,000h,007h,00ch,007h,00fh	; 20a9  ......<.........
	defb 000h,000h	; 20b9

; ----------------------------------------------------------------------
; DATOS dibujo_20BB: el tipo 0: 32 por 40 puntos, con su mascara
;   0x20bb..0x21fd  (322 bytes)
DATA_dibujo_20BB:
	defb 008h,028h,000h,000h,003h,00fh,00eh,000h,000h,000h,000h,000h,00fh,087h,087h,008h	; 20bb  .(..............
	defb 000h,000h,000h,001h,03ch,0f0h,0e1h,00ch,000h,000h,000h,003h,0d2h,0f0h,0f0h,087h	; 20cb  ....<...........
	defb 000h,000h,000h,016h,0f0h,0f0h,0b4h,0c3h,008h,000h,000h,03ch,0f0h,0f0h,05ah,0d2h	; 20db  ...........<..Z.
	defb 00ch,000h,000h,016h,0f0h,05ah,0a5h,069h,008h,000h,000h,03ch,0e1h,0a5h,078h,087h	; 20eb  .....Z.i...<..x.
	defb 000h,000h,001h,078h,0d2h,0f0h,0b4h,00eh,000h,000h,000h,03ch,0d2h,0f0h,0f0h,086h	; 20fb  ...x.......<....
	defb 000h,000h,000h,02dh,0e1h,078h,0f0h,00ch,000h,000h,000h,00fh,096h,0f0h,0c3h,00ch	; 210b  ...-.x..........
	defb 000h,000h,001h,03ch,05ah,0b4h,0e1h,086h,000h,000h,003h,0f0h,0a5h,0c3h,01eh,04bh	; 211b  ...<Z..........K
	defb 000h,000h,016h,0f0h,0f0h,03ch,0d2h,04bh,000h,000h,003h,0f0h,0d2h,0c3h,03ch,04bh	; 212b  .....<.K......<K
	defb 000h,000h,001h,03ch,0f0h,0f0h,0e1h,0c3h,000h,000h,001h,04bh,05ah,0f0h,096h,0a5h	; 213b  ...<.......KZ...
	defb 00bh,000h,003h,0b4h,096h,078h,05ah,069h,00fh,008h,001h,078h,0a5h,0e1h,0e1h,0d2h	; 214b  .....xZi...x....
	defb 0b4h,00ch,003h,0b4h,01eh,01eh,05ah,078h,078h,00ch,003h,0f0h,087h,069h,0b4h,03ch	; 215b  ......Zxx....i.<
	defb 078h,00ch,001h,05ah,0b4h,096h,0e1h,087h,0f0h,00ch,000h,03ch,0f0h,04bh,0b4h,0c3h	; 216b  x..Z.......<.K..
	defb 069h,008h,000h,016h,0f0h,0d2h,0f0h,086h,00fh,000h,000h,02dh,0f0h,0d2h,0f0h,0c3h	; 217b  i..........-....
	defb 006h,000h,000h,016h,078h,0b4h,0b4h,0a5h,008h,000h,000h,003h,087h,01eh,05ah,00fh	; 218b  ....x.........Z.
	defb 000h,000h,000h,001h,01eh,069h,069h,086h,000h,000h,000h,000h,00bh,0f0h,078h,00ch	; 219b  .....ii.......x.
	defb 000h,000h,000h,000h,016h,069h,0c3h,086h,000h,000h,000h,000h,02dh,05ah,03ch,00ch	; 21ab  .....i......-Z<.
	defb 000h,000h,000h,001h,03ch,0a5h,0e1h,086h,000h,000h,000h,003h,0f0h,0e1h,0d2h,04bh	; 21bb  ....<..........K
	defb 000h,000h,000h,003h,078h,0d2h,078h,0e1h,008h,000h,000h,016h,0e1h,0a5h,0f0h,0e1h	; 21cb  ....x.x.........
	defb 008h,000h,000h,003h,0d2h,0f0h,078h,0c3h,000h,000h,000h,016h,0f0h,0f0h,00fh,00eh	; 21db  ......x.........
	defb 000h,000h,000h,003h,0f0h,0e1h,00fh,00ch,000h,000h,000h,001h,00fh,00fh,000h,000h	; 21eb  ................
	defb 000h,000h	; 21fb

; ----------------------------------------------------------------------
; DATOS dibujo_21FD: el tipo 0: 32 por 40 puntos, con su mascara
;   0x21fd..0x233f  (322 bytes)
DATA_dibujo_21FD:
	defb 008h,028h,000h,000h,000h,008h,008h,000h,000h,000h,000h,000h,003h,00fh,00eh,000h	; 21fd  .(..............
	defb 000h,000h,000h,000h,00fh,087h,087h,008h,000h,000h,000h,001h,03ch,0f0h,0e1h,00ch	; 220d  ............<...
	defb 000h,000h,000h,003h,0d2h,0f0h,0f0h,087h,000h,000h,000h,016h,0f0h,0f0h,0b4h,0c3h	; 221d  ................
	defb 008h,000h,000h,03ch,0f0h,0f0h,05ah,0d2h,00ch,000h,000h,016h,0f0h,05ah,0a5h,069h	; 222d  ...<..Z......Z.i
	defb 008h,000h,000h,03ch,0e1h,0a5h,078h,087h,000h,000h,000h,03ch,0d2h,0f0h,0b4h,00eh	; 223d  ...<..x....<....
	defb 000h,000h,001h,078h,0d2h,0f0h,0f0h,086h,000h,000h,000h,03ch,0a5h,078h,0f0h,00ch	; 224d  ...x.......<.x..
	defb 000h,000h,001h,05ah,01eh,0f0h,0c3h,00ch,000h,000h,000h,00fh,0d2h,0b4h,0e1h,086h	; 225d  ...Z............
	defb 000h,000h,000h,03ch,069h,0c3h,01eh,04bh,000h,000h,001h,078h,0d2h,03ch,0d2h,04bh	; 226d  ...<i..K...x.<.K
	defb 000h,000h,003h,0f0h,0f0h,0c3h,03ch,04bh,000h,000h,001h,078h,0e1h,0f0h,0e1h,0a5h	; 227d  ......<K...x....
	defb 008h,000h,003h,087h,0e1h,0f0h,0c3h,0a5h,008h,000h,003h,0f0h,01eh,0f0h,0a5h,02dh	; 228d  ...............-
	defb 008h,000h,003h,0b4h,0d2h,0c3h,078h,04bh,000h,000h,001h,078h,087h,0b4h,02dh,069h	; 229d  ......xK...x..-i
	defb 00ch,000h,000h,03ch,0f0h,069h,0d2h,078h,00eh,000h,001h,05ah,0f0h,0f0h,0d2h,0a5h	; 22ad  ...<.i.x...Z....
	defb 0c3h,000h,000h,02dh,0b4h,0f0h,0d2h,096h,0c3h,000h,000h,007h,00fh,078h,0b4h,05ah	; 22bd  ...-.........x.Z
	defb 0c3h,000h,000h,003h,0f0h,087h,078h,0a5h,086h,000h,000h,016h,087h,078h,0e1h,0c3h	; 22cd  ......x......x..
	defb 00ch,000h,000h,03ch,078h,078h,05ah,00eh,008h,000h,000h,007h,02dh,0a5h,03ch,0c3h	; 22dd  ...<xxZ.....-.<.
	defb 000h,000h,000h,003h,01eh,0d2h,05ah,0c3h,008h,000h,000h,003h,069h,0e1h,02dh,096h	; 22ed  ......Z.....i.-.
	defb 00fh,000h,000h,016h,078h,0c3h,016h,078h,087h,008h,001h,02dh,096h,086h,003h,0f0h	; 22fd  ....x..x...-....
	defb 078h,00ch,003h,078h,0e1h,00ch,003h,0f0h,0f0h,086h,016h,0b4h,04bh,008h,001h,078h	; 230d  x..x........K..x
	defb 0f0h,086h,02dh,0e1h,0e1h,008h,003h,0b4h,0f0h,00ch,03ch,0f0h,0f0h,00ch,001h,078h	; 231d  ..-.......<....x
	defb 0c3h,008h,016h,0f0h,0e1h,008h,000h,00fh,00fh,000h,003h,00fh,00fh,000h,000h,007h	; 232d  ................
	defb 00ch,000h	; 233d

; ----------------------------------------------------------------------
; DATOS dibujo_233F: el tipo 0: 32 por 40 puntos, con su mascara
;   0x233f..0x2481  (322 bytes)
DATA_dibujo_233F:
	defb 008h,028h,000h,000h,003h,00fh,00ch,000h,000h,000h,000h,000h,00fh,0d2h,00fh,000h	; 233f  .(..............
	defb 000h,000h,000h,001h,03ch,0f0h,0c3h,008h,000h,000h,000h,003h,0d2h,0f0h,0f0h,00dh	; 234f  ....<...........
	defb 000h,000h,000h,016h,0f0h,0f0h,0f0h,087h,008h,000h,000h,03ch,0f0h,0e1h,0f0h,0d2h	; 235f  ...........<....
	defb 00ch,000h,000h,016h,0f0h,0d2h,04bh,0e1h,008h,000h,000h,03ch,0f0h,0d2h,0b4h,04bh	; 236f  ......K....<...K
	defb 000h,000h,001h,078h,0f0h,0d2h,0e1h,086h,003h,008h,000h,03ch,0f0h,0e1h,0f0h,086h	; 237f  ...x.......<....
	defb 007h,00ch,000h,03ch,0f0h,0f0h,078h,087h,03ch,086h,001h,05ah,0f0h,0e1h,0e1h,00fh	; 238f  ...<..x.<..Z....
	defb 078h,0c3h,001h,02dh,0b4h,0e1h,078h,01eh,0f0h,0e1h,003h,0d2h,04bh,096h,087h,078h	; 239f  x..-..x.....K..x
	defb 0f0h,0e1h,016h,0d2h,078h,078h,0d2h,0f0h,0c3h,0c3h,003h,0d2h,078h,0f0h,0b4h,0f0h	; 23af  ....xx......x...
	defb 087h,00eh,016h,01eh,069h,0f0h,0b4h,0f0h,00ch,00ch,02dh,0d2h,078h,0f0h,0d2h,0c3h	; 23bf  ....i.....-.x...
	defb 008h,000h,016h,0d2h,078h,0f0h,0e1h,00fh,000h,000h,02dh,0d2h,05ah,0f0h,0a5h,086h	; 23cf  ....x.....-.Z...
	defb 000h,000h,016h,0d2h,0b4h,0f0h,0e1h,086h,000h,000h,003h,0c3h,0d2h,0f0h,069h,086h	; 23df  ..............i.
	defb 000h,000h,001h,05ah,069h,0f0h,0d2h,00ch,000h,000h,000h,03ch,0b4h,078h,02dh,008h	; 23ef  ...Zi......<.x-.
	defb 000h,000h,001h,078h,0d2h,087h,0c3h,008h,000h,000h,003h,0d2h,0e1h,0b4h,096h,00ch	; 23ff  ...x............
	defb 000h,000h,001h,03ch,0f0h,04bh,078h,00ch,000h,000h,000h,03ch,069h,0b4h,0e1h,008h	; 240f  ...<.Kx....<i...
	defb 000h,000h,001h,069h,0a5h,01eh,0d2h,00ch,000h,000h,000h,01eh,0d2h,0c3h,03ch,086h	; 241f  ...i..........<.
	defb 000h,000h,000h,016h,0f0h,096h,0f0h,086h,000h,000h,000h,03ch,0f0h,00fh,0d2h,00ch	; 242f  ...........<....
	defb 000h,000h,001h,01eh,0e1h,03ch,02dh,008h,000h,000h,003h,0e1h,0c3h,078h,0c3h,008h	; 243f  .....<-......x..
	defb 000h,000h,016h,0f0h,00fh,0b4h,0b4h,00ch,000h,000h,02dh,0e1h,087h,0f0h,0f0h,00ch	; 244f  ..........-.....
	defb 000h,000h,03ch,0b4h,0c3h,078h,0e1h,008h,000h,000h,03ch,0f0h,086h,00fh,00fh,000h	; 245f  ..<..x....<.....
	defb 000h,000h,016h,0f0h,00ch,007h,00eh,000h,000h,000h,003h,00fh,008h,000h,000h,000h	; 246f  ................
	defb 000h,000h	; 247f

; ----------------------------------------------------------------------
; DATOS dibujo_2481: el tipo 0: 32 por 32 puntos, con su mascara
;   0x2481..0x2583  (258 bytes)
DATA_dibujo_2481:
	defb 008h,020h,000h,000h,007h,00fh,00ch,000h,000h,000h,000h,001h,01eh,01eh,00fh,000h	; 2481  . ..............
	defb 000h,000h,000h,003h,078h,0f0h,0c3h,008h,000h,000h,000h,016h,0b4h,0f0h,0f0h,00eh	; 2491  ....x...........
	defb 000h,000h,000h,03ch,0f0h,0f0h,078h,087h,000h,000h,001h,078h,0f0h,0e1h,0b4h,0a5h	; 24a1  ...<..x....x....
	defb 008h,000h,000h,03ch,0e1h,0b4h,04bh,0c3h,000h,000h,001h,078h,0d2h,04bh,0f0h,00eh	; 24b1  ...<..K....x.K..
	defb 000h,000h,003h,0f0h,0b4h,0f0h,069h,00ch,000h,000h,001h,078h,0b4h,0f0h,0f0h,00ch	; 24c1  ......i....x....
	defb 000h,000h,001h,05ah,0c3h,0f0h,0e1h,008h,000h,000h,001h,01eh,03ch,0f0h,087h,008h	; 24d1  ...Z........<...
	defb 000h,000h,003h,069h,0b4h,078h,0d2h,00ch,000h,000h,016h,0f0h,05ah,087h,02dh,086h	; 24e1  ...i.x......Z.-.
	defb 000h,000h,03ch,0f0h,0e1h,078h,0a5h,086h,001h,00ch,016h,0f0h,0b4h,087h,069h,086h	; 24f1  ..<..x........i.
	defb 003h,00eh,003h,078h,0f0h,0f0h,0d2h,087h,01eh,0c3h,016h,087h,0b4h,0f0h,03ch,04bh	; 2501  ...x..........<K
	defb 03ch,0c3h,016h,0f0h,03ch,0e1h,0a5h,0b4h,0d2h,0c3h,016h,0f0h,05ah,0d2h,0d2h,078h	; 2511  <...<.......Z..x
	defb 0e1h,0c3h,016h,0e1h,0b4h,02dh,0b4h,01eh,087h,00eh,016h,0f0h,00fh,0d2h,078h,069h	; 2521  .....-........xi
	defb 00fh,00ch,003h,0f0h,078h,03ch,0d2h,0d2h,0e1h,008h,001h,078h,0e1h,096h,078h,0b4h	; 2531  ....x<.....x..x.
	defb 0f0h,00ch,001h,03ch,0f0h,0b4h,0e1h,0d2h,03ch,00ch,003h,05ah,0f0h,0b4h,0f0h,02dh	; 2541  ...<....<..Z...-
	defb 0c3h,008h,016h,0a5h,0f0h,078h,0b4h,096h,0e1h,008h,03ch,05ah,00fh,05ah,01eh,03ch	; 2551  .....x....<Z.Z.<
	defb 0a5h,00ch,03ch,0c3h,0c3h,0a5h,087h,01eh,0d2h,086h,016h,0f0h,03ch,0f0h,087h,02dh	; 2561  ..<.........<..-
	defb 0f0h,0c3h,003h,0f0h,0c3h,0f0h,00ch,03ch,0f0h,086h,001h,00fh,00fh,00fh,008h,007h	; 2571  .......<........
	defb 00fh,00ch	; 2581

; ----------------------------------------------------------------------
; DATOS dibujo_2583: el tipo 0: 32 por 32 puntos, con su mascara
;   0x2583..0x2685  (258 bytes)
DATA_dibujo_2583:
	defb 008h,020h,000h,000h,003h,00fh,00ch,000h,000h,000h,000h,000h,00fh,0d2h,00fh,000h	; 2583  . ..............
	defb 000h,000h,000h,001h,03ch,0f0h,0c3h,008h,000h,000h,000h,003h,0d2h,0f0h,0f0h,00dh	; 2593  ....<...........
	defb 000h,000h,000h,016h,0f0h,0f0h,0f0h,087h,008h,000h,000h,03ch,0f0h,0e1h,0f0h,0d2h	; 25a3  ...........<....
	defb 00ch,000h,000h,016h,0f0h,0d2h,04bh,0e1h,008h,000h,000h,03ch,0f0h,0d2h,0b4h,04bh	; 25b3  ......K....<...K
	defb 000h,000h,001h,078h,0f0h,0d2h,0e1h,086h,003h,008h,000h,03ch,0f0h,0e1h,0f0h,086h	; 25c3  ...x.......<....
	defb 007h,00ch,000h,03ch,0f0h,0f0h,078h,087h,03ch,086h,001h,05ah,0f0h,0e1h,0e1h,00fh	; 25d3  ...<..x.<..Z....
	defb 078h,0c3h,001h,02dh,0b4h,0e1h,078h,01eh,0f0h,0e1h,003h,0d2h,04bh,096h,087h,078h	; 25e3  x..-..x.....K..x
	defb 0f0h,0e1h,016h,0d2h,078h,078h,0d2h,0f0h,0c3h,0c3h,003h,0d2h,078h,0f0h,0b4h,0f0h	; 25f3  ....xx......x...
	defb 087h,00eh,016h,01eh,069h,0f0h,0b4h,0f0h,00ch,00ch,02dh,0d2h,078h,0f0h,0d2h,0c3h	; 2603  ....i.....-.x...
	defb 008h,000h,016h,0d2h,05ah,0f0h,0e1h,00fh,000h,000h,02dh,0d2h,078h,0f0h,0b4h,086h	; 2613  ....Z.....-.x...
	defb 000h,000h,016h,05ah,0b4h,0f0h,0e1h,087h,000h,000h,003h,0c3h,0d2h,0f0h,069h,087h	; 2623  ...Z..........i.
	defb 008h,000h,001h,05ah,069h,0f0h,0d2h,03ch,00ch,000h,000h,03ch,0b4h,078h,03ch,078h	; 2633  ...Zi..<...<.x<x
	defb 086h,000h,000h,03ch,0d2h,087h,0c3h,078h,086h,000h,000h,00fh,0e1h,0b4h,096h,02dh	; 2643  ...<...x.......-
	defb 00ch,000h,001h,078h,03ch,04bh,078h,05ah,086h,000h,003h,0f0h,0d2h,0b4h,0e1h,0f0h	; 2653  ...x<KxZ........
	defb 087h,000h,003h,0d2h,069h,05ah,0c3h,078h,069h,008h,003h,0e1h,096h,0e1h,00fh,0b4h	; 2663  ....iZ.xi.......
	defb 0f0h,00ch,001h,078h,0c3h,0f0h,00fh,0f0h,0e1h,008h,000h,00fh,00fh,00fh,009h,00fh	; 2673  ...x............
	defb 00fh,000h	; 2683

; ----------------------------------------------------------------------
; DATOS dibujo_2685: el tipo 0: 32 por 40 puntos, con su mascara
;   0x2685..0x27c7  (322 bytes)
DATA_dibujo_2685:
	defb 008h,028h,000h,000h,003h,00fh,00eh,000h,000h,000h,000h,000h,00fh,087h,087h,008h	; 2685  .(..............
	defb 000h,000h,000h,001h,03ch,0f0h,0e1h,00ch,000h,000h,000h,003h,0d2h,0f0h,0f0h,087h	; 2695  ....<...........
	defb 000h,000h,000h,016h,0f0h,0f0h,0b4h,0c3h,008h,000h,000h,03ch,0f0h,0f0h,05ah,0d2h	; 26a5  ...........<..Z.
	defb 00ch,000h,000h,016h,0f0h,05ah,0a5h,069h,008h,000h,000h,03ch,0e1h,0a5h,078h,087h	; 26b5  .....Z.i...<..x.
	defb 000h,000h,001h,078h,0d2h,0f0h,0b4h,00eh,000h,000h,000h,03ch,0d2h,0f0h,0f0h,086h	; 26c5  ...x.......<....
	defb 000h,000h,000h,02dh,0e1h,078h,0f0h,00ch,000h,000h,000h,00fh,096h,0f0h,0c3h,00ch	; 26d5  ...-.x..........
	defb 000h,000h,001h,03ch,01eh,0b4h,0e1h,086h,000h,000h,003h,0d2h,0c3h,0c3h,01eh,04bh	; 26e5  ...<...........K
	defb 000h,000h,016h,0f0h,0f0h,03ch,0d2h,04bh,007h,000h,03ch,0f0h,078h,0c3h,03ch,04bh	; 26f5  .....<.K..<.x.<K
	defb 00fh,008h,007h,078h,0f0h,0f0h,0f0h,04bh,078h,00ch,03ch,087h,0a5h,078h,0c3h,0c3h	; 2705  ...x...Kx.<..x..
	defb 0f0h,086h,016h,0f0h,05ah,0b4h,0a5h,0a5h,0f0h,086h,02dh,0f0h,03ch,05ah,078h,078h	; 2715  ....Z.....-.<Zxx
	defb 078h,086h,05ah,0e1h,078h,0c3h,0a5h,0f0h,0b4h,00ch,02dh,0f0h,0f0h,0d2h,096h,078h	; 2725  x.Z.x.....-....x
	defb 00fh,008h,016h,05ah,0f0h,0b4h,069h,087h,00bh,000h,003h,00fh,00fh,04bh,0d2h,087h	; 2735  ...Z..i......K..
	defb 000h,000h,001h,04bh,0f0h,03ch,078h,0c3h,000h,000h,001h,078h,02dh,0f0h,0f0h,02dh	; 2745  ...K.<x....x-..-
	defb 008h,000h,000h,03ch,0d2h,0f0h,0e1h,0c3h,008h,000h,000h,007h,03ch,0f0h,0a5h,0f0h	; 2755  ...<........<...
	defb 00ch,000h,000h,003h,096h,0b4h,05ah,078h,086h,000h,000h,016h,0d2h,05ah,01eh,0f0h	; 2765  ......Zx.....Z..
	defb 086h,000h,000h,007h,0e1h,087h,00fh,0d2h,00ch,000h,000h,03ch,0f0h,00dh,03ch,02dh	; 2775  ...........<..<-
	defb 008h,000h,001h,01eh,0e1h,009h,078h,0c3h,008h,000h,003h,0e1h,0c3h,003h,0b4h,0b4h	; 2785  ......x.........
	defb 00ch,000h,016h,0f0h,00eh,003h,0f0h,0f0h,00ch,000h,02dh,0e1h,086h,001h,078h,0e1h	; 2795  ..........-...x.
	defb 008h,000h,03ch,0b4h,0c3h,000h,00fh,00fh,000h,000h,03ch,0f0h,086h,000h,007h,00eh	; 27a5  ..<.......<.....
	defb 000h,000h,016h,0f0h,00ch,000h,000h,000h,000h,000h,003h,00fh,008h,000h,000h,000h	; 27b5  ................
	defb 000h,000h	; 27c5

; ----------------------------------------------------------------------
; DATOS suelto_dibujo_27C7: 16 por 16 puntos: no lo usa nadie
;   0x27c7..0x2809  (66 bytes)
DATA_suelto_dibujo_27C7:
	defb 004h,010h,000h,007h,00eh,00fh,001h,03ch,0e1h,069h,003h,0f0h,03ch,0a5h,012h,0e1h	; 27c7  .......<.i..<...
	defb 00fh,0e1h,016h,0e1h,003h,069h,034h,0c3h,000h,00fh,03ch,0c2h,000h,000h,078h,0c2h	; 27d7  .....i4...<...x.
	defb 007h,00eh,03ch,0c2h,03ch,0c3h,034h,0c2h,078h,0e1h,034h,0c3h,05ah,0e1h,016h,0e1h	; 27e7  ..<.<.4.x.4.Z...
	defb 01eh,0e1h,012h,0e1h,01eh,0c3h,003h,0f0h,03ch,086h,001h,03ch,0e1h,00ch,000h,007h	; 27f7  ........<..<....
	defb 00fh,000h	; 2807

; ----------------------------------------------------------------------
; DATOS dibujo_2809: el tipo 4: 16 por 16 puntos, con su mascara
;   0x2809..0x284b  (66 bytes)
DATA_dibujo_2809:
	defb 004h,010h,000h,003h,00fh,00eh,001h,01eh,0f0h,0c3h,007h,0f0h,0f0h,00eh,034h,0f0h	; 2809  ..............4.
	defb 0e1h,008h,025h,078h,0c3h,000h,007h,03ch,0c2h,000h,002h,03ch,0c2h,000h,000h,034h	; 2819  ..%x...<...<...4
	defb 0c2h,000h,000h,034h,0c2h,000h,000h,034h,0c2h,000h,000h,03ch,0c3h,000h,001h,078h	; 2829  ...4...4...<...x
	defb 0e1h,008h,007h,0f0h,0f0h,00eh,03ch,0f0h,0f0h,0c3h,078h,00fh,00fh,00eh,00fh,008h	; 2839  ......<...x.....
	defb 000h,000h	; 2849

; ----------------------------------------------------------------------
; DATOS suelto_dibujo_284B: 16 por 16 puntos: no lo usa nadie
;   0x284b..0x288d  (66 bytes)
DATA_suelto_dibujo_284B:
	defb 004h,010h,000h,00fh,007h,000h,001h,078h,069h,00ch,003h,0d2h,0d2h,086h,012h,096h	; 284b  .......xi.......
	defb 0c3h,0c2h,016h,087h,087h,0c3h,034h,085h,085h,0e1h,034h,087h,087h,0e1h,034h,0c3h	; 285b  ......4...4...4.
	defb 096h,0e1h,034h,0c3h,096h,0e1h,034h,0e1h,0b4h,0e1h,016h,0e1h,0b4h,0c3h,012h,0e1h	; 286b  ..4...4.........
	defb 0b4h,0c2h,012h,0e1h,096h,0c2h,016h,0c3h,096h,0c3h,034h,096h,0c3h,0e1h,007h,00dh	; 287b  ..........4.....
	defb 00dh,00fh	; 288b

; ----------------------------------------------------------------------
; DATOS dibujo_288D: el tipo 4: 16 por 16 puntos, con su mascara
;   0x288d..0x28cf  (66 bytes)
DATA_dibujo_288D:
	defb 004h,010h,000h,007h,00eh,00fh,001h,03ch,0e1h,069h,003h,0e1h,01eh,0e1h,012h,0c3h	; 288d  .......<.i......
	defb 003h,0e1h,012h,086h,001h,069h,016h,084h,000h,00fh,034h,086h,00eh,000h,03ch,0c3h	; 289d  .....i....4...<.
	defb 04ah,000h,078h,0f0h,0c2h,000h,03ch,0c3h,04ah,000h,034h,086h,00eh,00fh,016h,086h	; 28ad  J.x...<.J.4.....
	defb 001h,069h,012h,0c3h,003h,0e1h,003h,0e1h,01eh,0e1h,001h,03ch,0e1h,069h,000h,007h	; 28bd  .i.........<.i..
	defb 00eh,00fh	; 28cd

; ----------------------------------------------------------------------
; DATOS dibujo_28CF: el tipo 29: 16 por 16 puntos, con su mascara
;   0x28cf..0x2911  (66 bytes)
DATA_dibujo_28CF:
	defb 004h,010h,000h,007h,00fh,000h,001h,03ch,0e1h,00ch,003h,0e1h,03ch,086h,012h,0c3h	; 28cf  .......<....<...
	defb 016h,0c2h,016h,086h,003h,0c3h,034h,084h,001h,0e1h,03ch,086h,003h,0e1h,078h,0c2h	; 28df  ......4...<...x.
	defb 016h,0e1h,03ch,086h,003h,0e1h,034h,084h,001h,0e1h,034h,084h,001h,0e1h,034h,086h	; 28ef  ..<...4...4...4.
	defb 003h,0e1h,016h,0c3h,016h,0c3h,003h,0e1h,03ch,086h,001h,03ch,0e1h,00ch,000h,007h	; 28ff  ........<..<....
	defb 00fh,000h	; 290f

; ----------------------------------------------------------------------
; DATOS dibujo_2911: el tipo 29: 16 por 16 puntos, con su mascara
;   0x2911..0x2953  (66 bytes)
DATA_dibujo_2911:
	defb 004h,010h,00fh,00eh,003h,00fh,078h,0c2h,012h,0e1h,078h,0c2h,012h,0e1h,03ch,086h	; 2911  ......x...x...<.
	defb 003h,0c3h,034h,084h,001h,0c2h,016h,0c2h,012h,086h,012h,0c2h,012h,084h,012h,0c3h	; 2921  ..4.............
	defb 016h,084h,003h,0e1h,034h,00ch,001h,0e1h,034h,008h,001h,0e1h,03ch,008h,001h,078h	; 2931  ....4...4...<..x
	defb 069h,008h,000h,078h,069h,000h,001h,078h,0e1h,008h,001h,0f0h,0f0h,008h,001h,00fh	; 2941  i..xi..x........
	defb 00fh,008h	; 2951

; ----------------------------------------------------------------------
; DATOS dibujo_2953: el tipo 4: 16 por 16 puntos, con su mascara
;   0x2953..0x2995  (66 bytes)
DATA_dibujo_2953:
	defb 004h,010h,00fh,00fh,00fh,008h,078h,0d2h,0f0h,00eh,03ch,0b4h,03ch,0c3h,034h,0e1h	; 2953  ......x...<.<.4.
	defb 01eh,0e1h,034h,0c3h,003h,0e1h,034h,086h,003h,0e1h,034h,0c3h,016h,0e1h,034h,0e1h	; 2963  ..4...4...4...4.
	defb 03ch,0c3h,034h,0b4h,0f0h,00eh,034h,096h,0e1h,008h,034h,087h,0f0h,00ch,034h,085h	; 2973  <.4...4...4...4.
	defb 078h,086h,034h,084h,078h,087h,03ch,086h,03ch,0a5h,078h,0c2h,016h,0c3h,00fh,00eh	; 2983  x.4.x.<.<.x.....
	defb 003h,00eh	; 2993

; ----------------------------------------------------------------------
; DATOS dibujo_2995: el tipo 4: 16 por 16 puntos, con su mascara
;   0x2995..0x29d7  (66 bytes)
DATA_dibujo_2995:
	defb 004h,010h,00fh,00fh,00fh,008h,078h,0d2h,0f0h,00eh,03ch,0b4h,03ch,0c3h,034h,0e1h	; 2995  ......x...<.<.4.
	defb 01eh,0e1h,034h,0c3h,003h,0e1h,034h,086h,003h,0e1h,034h,0c3h,016h,0e1h,034h,0e1h	; 29a5  ..4...4...4...4.
	defb 03ch,0c3h,034h,0b4h,0f0h,00eh,034h,087h,00fh,008h,034h,084h,000h,000h,034h,084h	; 29b5  <.4...4...4...4.
	defb 000h,000h,034h,084h,000h,000h,03ch,086h,000h,000h,078h,0c2h,000h,000h,00fh,00eh	; 29c5  ..4...<...x.....
	defb 000h,000h	; 29d5

; ----------------------------------------------------------------------
; DATOS dibujo_29D7: el tipo 4: 16 por 16 puntos, con su mascara
;   0x29d7..0x2a19  (66 bytes)
DATA_dibujo_29D7:
	defb 004h,010h,000h,007h,00fh,007h,001h,03ch,0e1h,069h,003h,0e1h,01eh,0e1h,012h,0c3h	; 29d7  .......<.i......
	defb 003h,0e1h,012h,0c3h,001h,069h,012h,0e1h,008h,00fh,012h,0f0h,00fh,008h,003h,0f0h	; 29e7  .....i..........
	defb 0f0h,00eh,001h,03ch,0f0h,0c3h,000h,007h,03ch,0e1h,007h,008h,016h,0e1h,034h,00ch	; 29f7  ...<....<.....4.
	defb 003h,0e1h,034h,086h,003h,0e1h,034h,04bh,01eh,0c3h,034h,03ch,0f0h,00eh,007h,00bh	; 2a07  ..4...4K..4<....
	defb 00fh,008h	; 2a17

; ----------------------------------------------------------------------
; DATOS dibujo_2A19: el tipo 4: 16 por 16 puntos, con su mascara
;   0x2a19..0x2a5b  (66 bytes)
DATA_dibujo_2A19:
	defb 004h,010h,00fh,00fh,00fh,008h,078h,0d2h,0f0h,00eh,03ch,0b4h,03ch,0c3h,034h,0e1h	; 2a19  ......x...<.<.4.
	defb 01eh,0e1h,034h,0c3h,012h,0e1h,034h,086h,003h,0e1h,034h,087h,00fh,069h,034h,0c3h	; 2a29  ..4...4...4..i4.
	defb 0c2h,02dh,034h,0f0h,0c2h,007h,034h,0c3h,0c2h,000h,034h,087h,04ah,000h,034h,084h	; 2a39  .-4...4...4.J.4.
	defb 00eh,000h,034h,084h,000h,000h,03ch,086h,000h,000h,078h,0c2h,000h,000h,00fh,00eh	; 2a49  ..4...<...x.....
	defb 000h,000h	; 2a59

; ----------------------------------------------------------------------
; DATOS suelto_dibujo_2A5B: 16 por 16 puntos: no lo usa nadie
;   0x2a5b..0x2a9d  (66 bytes)
DATA_suelto_dibujo_2A5B:
	defb 004h,010h,001h,00fh,00fh,008h,003h,0f0h,0f0h,00ch,016h,069h,0e1h,008h,003h,069h	; 2a5b  ...........i...i
	defb 0e1h,000h,001h,0e1h,0e1h,008h,001h,0c3h,078h,008h,003h,0c2h,05ah,008h,012h,0c3h	; 2a6b  ........x...Z...
	defb 02dh,00ch,012h,0e1h,0d2h,084h,016h,0f0h,0b4h,084h,034h,0b4h,03ch,086h,034h,00fh	; 2a7b  -.........4.<.4.
	defb 01eh,0c2h,03ch,00dh,016h,0c3h,078h,086h,03ch,0e1h,078h,0c2h,078h,0e1h,00fh,00eh	; 2a8b  ..<...x.<.x.x...
	defb 00fh,00fh	; 2a9b

; ----------------------------------------------------------------------
; DATOS dibujo_2A9D: el tipo 29: 16 por 16 puntos, con su mascara
;   0x2a9d..0x2adf  (66 bytes)
DATA_dibujo_2A9D:
	defb 004h,010h,00fh,00fh,008h,000h,078h,0f0h,008h,000h,03ch,0e1h,008h,000h,034h,0c3h	; 2a9d  ......x...<...4.
	defb 000h,000h,034h,0c2h,000h,000h,034h,086h,000h,000h,034h,084h,000h,000h,034h,084h	; 2aad  ..4...4...4...4.
	defb 000h,000h,034h,084h,000h,000h,034h,084h,000h,00fh,034h,084h,001h,069h,034h,086h	; 2abd  ..4...4...4..i4.
	defb 003h,0e1h,034h,0c3h,01eh,0e1h,03ch,0f0h,0f0h,0e1h,078h,0b4h,0f0h,0e1h,00fh,00fh	; 2acd  ..4...<...x.....
	defb 00fh,00fh	; 2add

; ----------------------------------------------------------------------
; DATOS dibujo_2ADF: el tipo 6: 20 por 22 puntos, con su mascara
;   0x2adf..0x2b4f  (112 bytes)
DATA_dibujo_2ADF:
	defb 005h,016h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,008h	; 2adf  ................
	defb 000h,000h,000h,001h,008h,000h,000h,006h,003h,084h,000h,003h,025h,016h,086h,000h	; 2aef  ............%...
	defb 012h,03ch,02dh,069h,008h,012h,0b4h,096h,0d2h,084h,001h,0d2h,0f0h,0b4h,00ch,016h	; 2aff  .<-i............
	defb 03ch,0f0h,0a5h,008h,069h,0f0h,0f0h,0c3h,000h,01eh,01eh,0f0h,0e1h,008h,001h,0e1h	; 2b0f  <...i...........
	defb 0e1h,078h,00ch,001h,0c3h,0d2h,087h,00eh,001h,087h,096h,084h,000h,001h,00ch,00bh	; 2b1f  .x..............
	defb 084h,000h,000h,000h,001h,00ch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2b2f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2b3f  ................

; ----------------------------------------------------------------------
; DATOS dibujo_2B4F: el tipo 6: 20 por 22 puntos, con su mascara
;   0x2b4f..0x2bbf  (112 bytes)
DATA_dibujo_2B4F:
	defb 005h,016h,000h,000h,00ch,000h,000h,000h,000h,00eh,007h,008h,000h,000h,04bh,03ch	; 2b4f  ..............K<
	defb 008h,000h,000h,069h,0e1h,000h,001h,009h,078h,0e1h,008h,001h,087h,0d2h,0f0h,00ch	; 2b5f  ...i....x.......
	defb 001h,0d2h,02dh,0f0h,086h,003h,0e1h,0e1h,0d2h,0c3h,007h,0f0h,0d2h,0c3h,00fh,078h	; 2b6f  ..-............x
	defb 0e1h,0d2h,086h,000h,016h,05ah,069h,0a5h,00ch,003h,096h,0a5h,069h,04ah,016h,0d2h	; 2b7f  .....Zi.....iJ..
	defb 0d2h,0c3h,0e1h,003h,096h,0f0h,0c3h,04bh,001h,03ch,0f0h,086h,00eh,003h,0f0h,0f0h	; 2b8f  .......K.<......
	defb 0c3h,004h,012h,0f0h,0e1h,0e1h,000h,003h,00fh,0e1h,00fh,000h,000h,001h,069h,000h	; 2b9f  ..............i.
	defb 000h,000h,000h,02dh,000h,000h,000h,000h,007h,000h,000h,000h,000h,000h,000h,000h	; 2baf  ...-............

; ----------------------------------------------------------------------
; DATOS dibujo_2BBF: el tipo 6: 20 por 22 puntos, con su mascara
;   0x2bbf..0x2c2f  (112 bytes)
DATA_dibujo_2BBF:
	defb 005h,016h,012h,008h,00fh,002h,000h,012h,087h,069h,007h,008h,012h,0d2h,0c2h,03ch	; 2bbf  .........i.....<
	defb 00ch,03ch,0f0h,085h,0f0h,084h,0f0h,0f0h,00bh,069h,00bh,01eh,0f0h,0b4h,00eh,02dh	; 2bcf  .<.......i.....-
	defb 016h,0d2h,0b4h,0c3h,0e1h,012h,087h,0d2h,0f0h,0e1h,012h,00ch,03ch,0f0h,0c3h,025h	; 2bdf  ............<..%
	defb 00bh,0f0h,0f0h,0c2h,078h,03ch,0f0h,0f0h,0e1h,0f0h,087h,01eh,0e1h,069h,069h,00ch	; 2bef  ....x<.......ii.
	defb 02dh,0e1h,00fh,01eh,00fh,069h,069h,000h,016h,0d2h,0e1h,02dh,000h,012h,0f0h,0e1h	; 2bff  -....ii....-....
	defb 007h,000h,001h,0f0h,0f0h,00ah,004h,003h,0f0h,0f0h,084h,00eh,012h,0f0h,0f0h,085h	; 2c0f  ................
	defb 0c3h,016h,0d2h,0d2h,0d2h,0e1h,034h,00fh,0c3h,00fh,0c2h,007h,009h,04ah,001h,00ch	; 2c1f  ......4......J..

; ----------------------------------------------------------------------
; DATOS suelto_dibujo_2C2F: 48 por 8 puntos: no lo usa nadie
;   0x2c2f..0x2c91  (98 bytes)
DATA_suelto_dibujo_2C2F:
	defb 00ch,008h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,070h	; 2c2f  ...............p
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0d0h,010h,0f0h,0f0h,0f0h,0f0h,0f0h	; 2c3f  ................
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,020h,070h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; 2c4f  ..... p.........
	defb 0c0h,0d0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,010h,0a0h	; 2c5f  ................
	defb 0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,000h,000h,050h,050h,050h,050h,050h	; 2c6f  ...........PPPPP
	defb 050h,050h,050h,050h,050h,070h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2c7f  PPPPPp..........
	defb 000h,000h	; 2c8f

; ----------------------------------------------------------------------
; DATOS dibujo_2C91: el decorado, 0: 32 por 24 puntos
;   0x2c91..0x2cf5  (100 bytes)
DATA_dibujo_2C91:
	defb 048h,098h,0f5h,02ch,015h,0ffh,0ffh,0ffh,08ah,0bfh,0ffh,0ffh,0c1h,017h,0ffh,0ffh	; 2c91  H..,............
	defb 0a8h,0adh,0ffh,0ffh,0f4h,013h,07fh,0ffh,0fah,005h,0ffh,0ffh,0fdh,010h,0bfh,0ffh	; 2ca1  ................
	defb 0ffh,081h,05fh,0ffh,0ffh,040h,0adh,0ffh,0ffh,0a0h,057h,0ffh,0ffh,0f0h,023h,0ffh	; 2cb1  .._..@....W...#.
	defb 0ffh,0e8h,015h,07fh,0ffh,0fch,02ah,0bfh,0ffh,0fah,005h,07fh,0ffh,0fdh,002h,03fh	; 2cc1  ......*........?
	defb 0ffh,0ffh,001h,07fh,0ffh,0feh,084h,0dfh,0ffh,0ffh,081h,03fh,0ffh,0ffh,040h,057h	; 2cd1  ...........?..@W
	defb 0ffh,0ffh,0c0h,08fh,0ffh,0ffh,0a0h,057h,0ffh,0ffh,0e0h,0abh,0ffh,0ffh,0d0h,057h	; 2ce1  .......W.......W
	defb 0ffh,0ffh,0e0h,02fh	; 2cf1

; ----------------------------------------------------------------------
; DATOS colores_2CF5: Los colores de el decorado, 0, uno por caracter
;   0x2cf5..0x2d01  (12 bytes)
DATA_colores_2CF5:
	defb 071h,071h,071h,070h,070h,071h,071h,071h,070h,071h,071h,071h	; 2cf5  qqqppqqqpqqq

; ----------------------------------------------------------------------
; DATOS dibujo_2D01: el decorado, 1: 16 por 16 puntos
;   0x2d01..0x2d25  (36 bytes)
DATA_dibujo_2D01:
	defb 044h,090h,025h,0adh,0e8h,02fh,0f0h,017h,0e8h,00bh,0f4h,007h,0e8h,00bh,0c4h,027h	; 2d01  D.%../.........'
	defb 0a8h,00bh,0f4h,005h,0eah,003h,0d4h,005h,0fah,012h,0f4h,005h,0e8h,00bh,0f0h,005h	; 2d11  ................
	defb 0e8h,00bh,0d0h,017h	; 2d21

; ----------------------------------------------------------------------
; DATOS color_2D25: Un solo color para todo el dibujo
;   0x2d25..0x2d26  (1 bytes)
DATA_color_2D25:
	defb 071h	; 2d25

; ----------------------------------------------------------------------
; DATOS dibujo_2D26: el decorado, 2: 32 por 24 puntos
;   0x2d26..0x2d8a  (100 bytes)
DATA_dibujo_2D26:
	defb 048h,098h,08ah,02dh,0ffh,0ffh,0f5h,050h,0ffh,0ffh,06ah,00ah,0ffh,0feh,0b0h,055h	; 2d26  H..-...P..j....U
	defb 0ffh,0fch,0c5h,02bh,0ffh,0fbh,022h,055h,0ffh,0d4h,055h,02bh,0ffh,0e2h,0aah,057h	; 2d36  ...+.."U..U+...W
	defb 0ffh,0cdh,045h,02fh,0feh,096h,0aah,057h,0ffh,03fh,054h,0abh,0feh,05fh,0eah,057h	; 2d46  ..E/...W.?T.._.W
	defb 0f8h,0ffh,0f0h,0abh,0f5h,07fh,0f2h,057h,0eah,0ffh,0f8h,0abh,0f1h,0ffh,0f5h,057h	; 2d56  .......W.......W
	defb 0d7h,0ffh,0f8h,0afh,0e3h,0ffh,0e5h,057h,0a7h,0ffh,0eah,0afh,0cfh,0ffh,0f1h,05fh	; 2d66  .......W......._
	defb 05fh,0ffh,0eah,0afh,0afh,0ffh,0d5h,05fh,03fh,0ffh,0e2h,0bfh,05fh,0ffh,0d5h,05fh	; 2d76  _......_?..._.._
	defb 03fh,0ffh,0e2h,0afh	; 2d86

; ----------------------------------------------------------------------
; DATOS colores_2D8A: Los colores de el decorado, 2, uno por caracter
;   0x2d8a..0x2d96  (12 bytes)
DATA_colores_2D8A:
	defb 070h,071h,071h,071h,071h,071h,071h,071h,071h,070h,071h,071h	; 2d8a  pqqqqqqqqpqq

; ----------------------------------------------------------------------
; DATOS dibujo_2D96: el decorado, 3: 16 por 16 puntos
;   0x2d96..0x2dba  (36 bytes)
DATA_dibujo_2D96:
	defb 044h,090h,0bah,0adh,0fch,0ffh,0fah,07fh,0fch,0ffh,0e9h,0bfh,0f4h,0ffh,0a9h,0ffh	; 2d96  D...............
	defb 0d2h,0ffh,0e9h,07fh,0d2h,0ffh,0a9h,0bfh,0d2h,0ffh,0e9h,07fh,0d4h,0ffh,0f9h,07fh	; 2da6  ................
	defb 0f4h,0bfh,0fah,07fh	; 2db6

; ----------------------------------------------------------------------
; DATOS color_2DBA: Un solo color para todo el dibujo
;   0x2dba..0x2dbb  (1 bytes)
DATA_color_2DBA:
	defb 071h	; 2dba

; ----------------------------------------------------------------------
; DATOS dibujo_2DBB: el decorado, 4: 32 por 24 puntos
;   0x2dbb..0x2e1f  (100 bytes)
DATA_dibujo_2DBB:
	defb 048h,098h,01fh,0aeh,0ffh,0f5h,050h,02bh,0fdh,0fah,0a0h,057h,0fah,0d5h,000h,02ah	; 2dbb  H.....P+...W...*
	defb 0fch,0eah,000h,015h,0fdh,054h,000h,0abh,0eah,0a0h,001h,055h,0d5h,050h,022h,0aah	; 2dcb  .....T.....U.P".
	defb 0e3h,080h,055h,07dh,0f5h,001h,02bh,0feh,0eah,08ah,017h,0ffh,0d4h,011h,06fh,0ffh	; 2ddb  ..U}..+.......o.
	defb 0e8h,02bh,0bfh,0ffh,0d0h,054h,0ffh,0ffh,0a8h,088h,0ffh,0ffh,0d0h,03dh,07fh,0ffh	; 2deb  .+...T.......=..
	defb 0a1h,05fh,0ffh,0ffh,0d0h,0bbh,0ffh,0ffh,0a5h,06fh,0ffh,0ffh,0c3h,0bfh,0ffh,0ffh	; 2dfb  ._.......o......
	defb 001h,05bh,07fh,0ffh,000h,03eh,0afh,0ffh,000h,001h,053h,0bfh,000h,000h,001h,057h	; 2e0b  .[...>....S....W
	defb 000h,000h,000h,000h	; 2e1b

; ----------------------------------------------------------------------
; DATOS color_2E1F: Un solo color para todo el dibujo
;   0x2e1f..0x2e20  (1 bytes)
DATA_color_2E1F:
	defb 071h	; 2e1f

; ----------------------------------------------------------------------
; DATOS dibujo_2E20: el decorado, 5: 16 por 24 puntos
;   0x2e20..0x2e54  (52 bytes)
DATA_dibujo_2E20:
	defb 044h,098h,054h,0aeh,0f5h,0ffh,0fah,0ffh,0f4h,07fh,0e9h,03fh,0fah,09fh,0f7h,04fh	; 2e20  D.T........?...O
	defb 0feh,0afh,0ffh,0d7h,0ffh,0a7h,0ffh,053h,0ffh,0abh,0ffh,055h,0ffh,0f9h,0ffh,0f4h	; 2e30  .......S...U....
	defb 0ffh,0eah,0fbh,0fch,0fdh,06ah,0fch,0fch,0fbh,07ah,0efh,0ech,0f7h,070h,0edh,080h	; 2e40  .....j...z...p..
	defb 0b0h,000h,000h,000h	; 2e50

; ----------------------------------------------------------------------
; DATOS color_2E54: Un solo color para todo el dibujo
;   0x2e54..0x2e55  (1 bytes)
DATA_color_2E54:
	defb 071h	; 2e54

; ----------------------------------------------------------------------
; DATOS dibujo_2E55: el decorado, 6: 16 por 24 puntos
;   0x2e55..0x2e89  (52 bytes)
DATA_dibujo_2E55:
	defb 044h,098h,089h,0aeh,0ffh,0ffh,0ffh,0ffh,0feh,0ffh,0fch,0ffh,0f9h,0ffh,0fch,0ffh	; 2e55  D...............
	defb 0fdh,0ffh,0fbh,0fdh,0fdh,0d8h,0ffh,0bdh,0f7h,0dfh,0ffh,0cfh,0ffh,09fh,0ffh,05fh	; 2e65  ..............._
	defb 0ffh,0afh,0ffh,05bh,0feh,0afh,0fdh,055h,0fah,04fh,0f5h,08bh,0fah,085h,0f5h,022h	; 2e75  ...[...U.O....."
	defb 0aah,009h,000h,000h	; 2e85

; ----------------------------------------------------------------------
; DATOS color_2E89: Un solo color para todo el dibujo
;   0x2e89..0x2e8a  (1 bytes)
DATA_color_2E89:
	defb 071h	; 2e89

; ----------------------------------------------------------------------
; DATOS dibujo_2E8A: el decorado, 7: 24 por 16 puntos
;   0x2e8a..0x2ebe  (52 bytes)
DATA_dibujo_2E8A:
	defb 046h,090h,0beh,02eh,0ffh,0ffh,0fah,0ffh,0ffh,0fch,0ffh,0ffh,0fah,0ffh,0ffh,0f4h	; 2e8a  F...............
	defb 0ffh,0ffh,0fah,0ffh,0ffh,0ech,0ffh,0ffh,0f4h,0ffh,0ffh,0e8h,0ffh,0ffh,0b0h,0ffh	; 2e9a  ................
	defb 0feh,0c0h,0ffh,0fbh,000h,0ffh,0ach,000h,0feh,0d0h,000h,0bbh,000h,000h,050h,000h	; 2eaa  ..............P.
	defb 000h,000h,000h,000h	; 2eba

; ----------------------------------------------------------------------
; DATOS colores_2EBE: Los colores de el decorado, 7, uno por caracter
;   0x2ebe..0x2ec4  (6 bytes)
DATA_colores_2EBE:
	defb 070h,070h,071h,071h,071h,071h	; 2ebe

; ----------------------------------------------------------------------
; DATOS dibujo_2EC4: el decorado, 8: 24 por 32 puntos
;   0x2ec4..0x2f28  (100 bytes)
DATA_dibujo_2EC4:
	defb 046h,0a0h,028h,0afh,0d0h,00ah,0abh,0e0h,015h,057h,0d0h,00ah,0afh,0a0h,055h,057h	; 2ec4  F.(......W....UW
	defb 0d0h,02ah,0afh,0a0h,015h,05fh,040h,0aah,0bfh,0c0h,055h,05fh,082h,0aah,02fh,041h	; 2ed4  .*..._@...U_../A
	defb 055h,05fh,080h,0aah,0bfh,081h,055h,07fh,000h,0aah,0bfh,081h,055h,07fh,002h,0aah	; 2ee4  U_....U.....U...
	defb 0ffh,001h,015h,0ffh,002h,0aah,0ffh,009h,055h,07fh,082h,0aah,0ffh,005h,055h,0ffh	; 2ef4  ........U.....U.
	defb 082h,0aah,0ffh,001h,055h,0ffh,084h,0aah,0ffh,001h,051h,07fh,042h,0aah,0ffh,021h	; 2f04  ....U.....Q.B..!
	defb 055h,05fh,010h,02ah,0bfh,008h,015h,02bh,006h,000h,054h,001h,0c2h,0a0h,000h,035h	; 2f14  U_.*...+..T....5
	defb 000h,000h,000h,000h	; 2f24

; ----------------------------------------------------------------------
; DATOS color_2F28: Un solo color para todo el dibujo
;   0x2f28..0x2f29  (1 bytes)
DATA_color_2F28:
	defb 071h	; 2f28

; ----------------------------------------------------------------------
; DATOS dibujo_2F29: el decorado, 9: 24 por 32 puntos
;   0x2f29..0x2f8d  (100 bytes)
DATA_dibujo_2F29:
	defb 046h,0a0h,08dh,0afh,0f8h,002h,0abh,0f4h,005h,055h,0fah,002h,0abh,0fch,009h,057h	; 2f29  F........U.....W
	defb 0fah,000h,0afh,0fch,002h,057h,0fah,000h,0abh,0fdh,001h,015h,0feh,002h,0aah,0fdh	; 2f39  .....W..........
	defb 001h,051h,0feh,002h,0abh,0fdh,001h,055h,0feh,080h,0aah,0ffh,000h,057h,0feh,080h	; 2f49  .Q.....U.....W..
	defb 0abh,0fdh,002h,055h,0feh,080h,02bh,0ffh,000h,055h,0feh,080h,02ah,0ffh,001h,015h	; 2f59  ...U..+..U..*...
	defb 0feh,002h,0abh,0fdh,001h,055h,0fah,002h,0aah,0fdh,001h,057h,0fah,000h,0abh,0f4h	; 2f69  .....U.....W....
	defb 011h,057h,0f8h,002h,0abh,0f4h,004h,057h,0e8h,00ah,0abh,0f0h,005h,055h,0e8h,002h	; 2f79  .W.....W.....U..
	defb 0abh,0d0h,005h,055h	; 2f89

; ----------------------------------------------------------------------
; DATOS color_2F8D: Un solo color para todo el dibujo
;   0x2f8d..0x2f8e  (1 bytes)
DATA_color_2F8D:
	defb 071h	; 2f8d

; ----------------------------------------------------------------------
; DATOS dibujo_2F8E: el decorado, 10: 32 por 24 puntos
;   0x2f8e..0x2ff2  (100 bytes)
DATA_dibujo_2F8E:
	defb 048h,098h,0f2h,0afh,0d0h,012h,0aah,0ffh,0a0h,008h,055h,07fh,0d0h,000h,0abh,0ffh	; 2f8e  H.........U.....
	defb 0a8h,001h,055h,0ffh,0d0h,002h,0abh,0ffh,0e8h,009h,055h,0ffh,0d4h,002h,0afh,0ffh	; 2f9e  ..U.......U.....
	defb 0e8h,005h,057h,0ffh,0f4h,002h,0abh,0ffh,0fah,000h,057h,0ffh,0f4h,000h,0abh,0ffh	; 2fae  ..W.......W.....
	defb 0fah,000h,055h,0ffh,0f5h,001h,02bh,0ffh,0eah,000h,055h,07fh,0f5h,000h,00ah,0ffh	; 2fbe  ..U...+...U.....
	defb 0eah,080h,015h,07bh,0f4h,040h,002h,0ach,0a8h,030h,004h,050h,0c0h,00eh,001h,000h	; 2fce  ...{.@...0.P....
	defb 000h,001h,0d8h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2fde  ................
	defb 000h,000h,000h,000h	; 2fee

; ----------------------------------------------------------------------
; DATOS color_2FF2: Un solo color para todo el dibujo
;   0x2ff2..0x2ff3  (1 bytes)
DATA_color_2FF2:
	defb 071h	; 2ff2

; ----------------------------------------------------------------------
; DATOS dibujo_2FF3: el decorado, 11: 32 por 32 puntos
;   0x2ff3..0x3077  (132 bytes)
DATA_dibujo_2FF3:
	defb 048h,0a0h,077h,030h,0e8h,028h,0aah,0ffh,0f4h,015h,055h,0ffh,0e8h,00ah,0a2h,0ffh	; 2ff3  H.w0.(....U.....
	defb 0f4h,025h,055h,0ffh,0fah,00ah,0abh,0ffh,0fdh,015h,045h,0ffh,0fah,00ah,0abh,0ffh	; 3003  .%U.......E.....
	defb 0f5h,001h,055h,0ffh,0fah,082h,0aah,0ffh,0fdh,045h,055h,07fh,0feh,082h,082h,0ffh	; 3013  ..U......EU.....
	defb 0fdh,041h,045h,07fh,0feh,082h,0aah,0ffh,0ffh,041h,055h,07fh,0feh,0a0h,08ah,0bfh	; 3023  .AE......AU.....
	defb 0ffh,040h,015h,07fh,0feh,0a0h,00ah,0bfh,0ffh,040h,055h,07fh,0ffh,080h,02ah,0ffh	; 3033  .@.......@U...*.
	defb 0fdh,041h,055h,07fh,0feh,082h,0aah,0bfh,0fdh,001h,055h,05fh,0feh,002h,08ah,0bfh	; 3043  .AU.......U_....
	defb 0fdh,001h,055h,07fh,0fah,000h,0aah,0bfh,0f4h,001h,055h,05fh,0f8h,002h,0aah,0bfh	; 3053  ..U.......U_....
	defb 0d4h,009h,015h,05fh,0e8h,002h,0aah,0bfh,0d0h,005h,055h,07fh,0a8h,00ah,0aah,0bfh	; 3063  ..._......U.....
	defb 0d0h,025h,055h,07fh	; 3073

; ----------------------------------------------------------------------
; DATOS colores_3077: Los colores de el decorado, 11, uno por caracter
;   0x3077..0x3087  (16 bytes)
DATA_colores_3077:
	defb 071h,071h,071h,070h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h	; 3077  qqqpqqqqqqqqqqqq

; ----------------------------------------------------------------------
; DATOS dibujo_3087: el decorado, 12: 16 por 8 puntos
;   0x3087..0x309b  (20 bytes)
DATA_dibujo_3087:
	defb 044h,088h,09bh,0b0h,0c5h,05fh,0a2h,0bfh,0c8h,07fh,0a5h,07fh,04ah,0bfh,085h,0ffh	; 3087  D...._......J...
	defb 04ah,0ffh,095h,07fh	; 3097

; ----------------------------------------------------------------------
; DATOS color_309B: Un solo color para todo el dibujo
;   0x309b..0x309c  (1 bytes)
DATA_color_309B:
	defb 071h	; 309b

; ----------------------------------------------------------------------
; DATOS dibujo_309C: el decorado, 13: 16 por 40 puntos
;   0x309c..0x30f0  (84 bytes)
DATA_dibujo_309C:
	defb 044h,0a8h,0f0h,030h,04ah,0ffh,095h,0ffh,04ah,0ffh,095h,0bfh,04bh,0ffh,0a5h,0ffh	; 309c  D..0J...J...K...
	defb 08ah,0ffh,0a4h,07fh,0cah,0dfh,0e5h,0ffh,0d2h,0ffh,0e5h,07fh,0d2h,0ffh,0e9h,07fh	; 30ac  ................
	defb 0f2h,0ffh,0e9h,05fh,0f4h,0bfh,0fch,05fh,0f8h,0bfh,0fdh,05fh,0feh,02fh,0fdh,01fh	; 30bc  ..._..._..._./..
	defb 0feh,0afh,0ffh,057h,0ffh,08bh,0ffh,047h,0ffh,0abh,0ffh,0d5h,0ffh,0e3h,0ffh,0f1h	; 30cc  ...W...G........
	defb 0ffh,0eah,0ffh,0f1h,0ffh,0e9h,0ffh,0f4h,0ffh,0f9h,0ffh,0f4h,0ffh,0fah,0ffh,0fch	; 30dc  ................
	defb 0ffh,0fah,0ffh,0f4h	; 30ec

; ----------------------------------------------------------------------
; DATOS colores_30F0: Los colores de el decorado, 13, uno por caracter
;   0x30f0..0x30fa  (10 bytes)
DATA_colores_30F0:
	defb 071h,071h,071h,071h,071h,071h,070h,071h,070h,071h	; 30f0  qqqqqqpqpq

; ----------------------------------------------------------------------
; DATOS dibujo_30FA: el decorado, 14: 8 por 32 puntos
;   0x30fa..0x311e  (36 bytes)
DATA_dibujo_30FA:
	defb 042h,0a0h,01eh,0b1h,0ffh,0ffh,0efh,0d7h,0efh,0ffh,0efh,0ffh,0ffh,0ffh,0bfh,0dfh	; 30fa  B...............
	defb 0bfh,0ffh,07fh,0ffh,0ffh,0ffh,0ffh,0fdh,0feh,0ech,0f4h,0e8h,0d0h,060h,080h,000h	; 310a  .............`..
	defb 000h,000h,000h,000h	; 311a

; ----------------------------------------------------------------------
; DATOS color_311E: Un solo color para todo el dibujo
;   0x311e..0x311f  (1 bytes)
DATA_color_311E:
	defb 071h	; 311e

; ----------------------------------------------------------------------
; DATOS dibujo_311F: el decorado, 15: 32 por 8 puntos
;   0x311f..0x3143  (36 bytes)
DATA_dibujo_311F:
	defb 048h,088h,043h,0b1h,0e8h,002h,0abh,0e0h,0b3h,0f0h,015h,0d0h,0c5h,03fh,082h,0a0h	; 311f  H.C..........?..
	defb 000h,04bh,0f1h,000h,000h,005h,060h,078h,000h,000h,0c1h,0dfh,000h,001h,01eh,023h	; 312f  .K....`x.......#
	defb 000h,002h,061h,004h	; 313f

; ----------------------------------------------------------------------
; DATOS color_3143: Un solo color para todo el dibujo
;   0x3143..0x3144  (1 bytes)
DATA_color_3143:
	defb 071h	; 3143

; ----------------------------------------------------------------------
; DATOS dibujo_3144: el decorado, 16: 16 por 16 puntos
;   0x3144..0x3168  (36 bytes)
DATA_dibujo_3144:
	defb 044h,090h,068h,0b1h,00ah,0abh,005h,057h,002h,0abh,005h,057h,00ah,0afh,001h,055h	; 3144  D.h....W...W...U
	defb 0e0h,0abh,0fch,015h,02fh,0c2h,012h,0f1h,001h,03ch,000h,070h,002h,0c0h,001h,000h	; 3154  ..../....<.p....
	defb 002h,0f8h,001h,007h	; 3164

; ----------------------------------------------------------------------
; DATOS color_3168: Un solo color para todo el dibujo
;   0x3168..0x3169  (1 bytes)
DATA_color_3168:
	defb 071h	; 3168

; ----------------------------------------------------------------------
; DATOS dibujo_3169: el decorado, 17: 32 por 8 puntos
;   0x3169..0x318d  (36 bytes)
DATA_dibujo_3169:
	defb 048h,088h,08dh,0b1h,0a8h,00ah,0aah,0afh,014h,004h,055h,05fh,0aah,002h,0aah,0afh	; 3169  H.........U_....
	defb 054h,005h,055h,057h,080h,002h,0aah,0abh,01fh,080h,001h,056h,0f4h,0f9h,0f8h,001h	; 3179  T.UW.......V....
	defb 001h,00fh,02fh,01ch	; 3189

; ----------------------------------------------------------------------
; DATOS color_318D: Un solo color para todo el dibujo
;   0x318d..0x318e  (1 bytes)
DATA_color_318D:
	defb 071h	; 318d

; ----------------------------------------------------------------------
; DATOS dibujo_318E: el decorado, 18: 8 por 16 puntos
;   0x318e..0x31a2  (20 bytes)
DATA_dibujo_318E:
	defb 042h,090h,0a2h,0b1h,01eh,0c5h,032h,049h,004h,009h,014h,049h,034h,0c9h,033h,0e6h	; 318e  B.....2I...I4.3.
	defb 04dh,09ah,02dh,07eh	; 319e

; ----------------------------------------------------------------------
; DATOS color_31A2: Un solo color para todo el dibujo
;   0x31a2..0x31a3  (1 bytes)
DATA_color_31A2:
	defb 071h	; 31a2

; ----------------------------------------------------------------------
; DATOS dibujo_31A3: el decorado, 19: 16 por 24 puntos
;   0x31a3..0x31d7  (52 bytes)
DATA_dibujo_31A3:
	defb 044h,098h,0d7h,0b1h,000h,020h,009h,0d5h,006h,023h,048h,054h,030h,06bh,040h,0d7h	; 31a3  D.... ...#HT0k@.
	defb 081h,03dh,000h,0ffh,0c0h,0fdh,0e1h,0fbh,0f0h,0fdh,0e1h,0fbh,0f2h,0feh,0b1h,0efh	; 31b3  .=..............
	defb 0f9h,0deh,0f3h,0fdh,0fbh,0ffh,07bh,0f7h,0fdh,0feh,0dfh,0bch,0ffh,0f0h,0fbh,0c0h	; 31c3  ......{.........
	defb 0bfh,020h,0fch,050h	; 31d3

; ----------------------------------------------------------------------
; DATOS color_31D7: Un solo color para todo el dibujo
;   0x31d7..0x31d8  (1 bytes)
DATA_color_31D7:
	defb 071h	; 31d7

; ----------------------------------------------------------------------
; DATOS dibujo_31D8: el decorado, 20: 24 por 32 puntos
;   0x31d8..0x323c  (100 bytes)
DATA_dibujo_31D8:
	defb 046h,0a0h,03ch,032h,000h,000h,000h,000h,000h,004h,000h,000h,003h,000h,000h,04ch	; 31d8  F.<2...........L
	defb 000h,000h,033h,000h,003h,04dh,000h,02ch,0bfh,004h,0d3h,07eh,04bh,02fh,0dch,0b4h	; 31e8  ..3..M.,...~K/..
	defb 0dfh,0f1h,0cbh,0feh,0cah,03fh,077h,017h,0ffh,0feh,02fh,0dfh,0ech,057h,0fbh,0f8h	; 31f8  .....?w.../..W..
	defb 0bfh,0e6h,0d1h,05fh,0d7h,0e2h,03fh,0cfh,0c5h,07fh,0bfh,08ah,0bfh,0efh,015h,07fh	; 3208  ..._..?.........
	defb 0feh,02ah,0ffh,0fch,045h,0ffh,0b0h,0aah,0ffh,0c1h,055h,0ffh,080h,0abh,0ffh,001h	; 3218  .*..E.....U.....
	defb 017h,0ffh,002h,02bh,0ffh,005h,057h,0ffh,002h,0abh,0ffh,001h,05dh,0ffh,00ah,0abh	; 3228  ...+..W.....]...
	defb 0ffh,015h,055h,0ffh	; 3238

; ----------------------------------------------------------------------
; DATOS colores_323C: Los colores de el decorado, 20, uno por caracter
;   0x323c..0x3248  (12 bytes)
DATA_colores_323C:
	defb 071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,070h	; 323c  qqqqqqqqqqqp

; ----------------------------------------------------------------------
; DATOS dibujo_3248: el decorado, 21: 32 por 16 puntos
;   0x3248..0x328c  (68 bytes)
DATA_dibujo_3248:
	defb 048h,090h,08ch,0b2h,000h,002h,0f1h,014h,000h,001h,00eh,0ebh,040h,000h,083h,017h	; 3248  H...........@...
	defb 0b0h,003h,000h,03fh,05ch,094h,000h,03fh,047h,02ah,000h,07bh,021h,0d7h,000h,0fdh	; 3258  ...?\..?G*.{!...
	defb 0b0h,03fh,0c1h,0ffh,0c0h,07fh,0e0h,0b7h,020h,0efh,078h,07fh,0f0h,0fbh,0fch,07fh	; 3268  .?...... .x.....
	defb 0f9h,0b7h,0ffh,03eh,0f9h,0ffh,0ffh,0dfh,0f3h,0fch,0edh,0ffh,0f6h,0f3h,0f7h,0ffh	; 3278  ...>............
	defb 0efh,0ffh,0ffh,0f7h	; 3288

; ----------------------------------------------------------------------
; DATOS color_328C: Un solo color para todo el dibujo
;   0x328c..0x328d  (1 bytes)
DATA_color_328C:
	defb 071h	; 328c

; ----------------------------------------------------------------------
; DATOS dibujo_328D: el decorado, 22: 40 por 8 puntos
;   0x328d..0x32b9  (44 bytes)
DATA_dibujo_328D:
	defb 04ah,088h,0b9h,0b2h,0bfh,0ffh,0feh,0feh,0f0h,0fch,07fh,0b9h,0efh,0c5h,0fbh,01ah	; 328d  J...............
	defb 07fh,0dfh,02ah,0f7h,0c0h,03eh,0f0h,055h,0ebh,0e0h,01fh,080h,0abh,0f7h,0b9h,004h	; 329d  ..*..>.U........
	defb 001h,055h,0feh,0f3h,080h,004h,0abh,0efh,06fh,030h,001h,057h	; 32ad  .U......o0.W

; ----------------------------------------------------------------------
; DATOS color_32B9: Un solo color para todo el dibujo
;   0x32b9..0x32ba  (1 bytes)
DATA_color_32B9:
	defb 071h	; 32b9

; ----------------------------------------------------------------------
; DATOS dibujo_32BA: el decorado, 23: 32 por 8 puntos
;   0x32ba..0x32de  (36 bytes)
DATA_dibujo_32BA:
	defb 048h,088h,0deh,0b2h,000h,000h,000h,010h,000h,000h,000h,04dh,000h,000h,008h,0b2h	; 32ba  H..........M....
	defb 000h,004h,0b7h,04dh,004h,00bh,048h,0ffh,003h,074h,0b7h,0ffh,02ch,08bh,0ffh,0fdh	; 32ca  ...M..H..t..,...
	defb 0d3h,07fh,0fbh,0ffh	; 32da

; ----------------------------------------------------------------------
; DATOS color_32DE: Un solo color para todo el dibujo
;   0x32de..0x32df  (1 bytes)
DATA_color_32DE:
	defb 071h	; 32de

; ----------------------------------------------------------------------
; DATOS dibujo_32DF: el decorado, 24: 16 por 8 puntos
;   0x32df..0x32f3  (20 bytes)
DATA_dibujo_32DF:
	defb 044h,088h,0f3h,0b2h,0f2h,0feh,0e7h,0bdh,0bfh,0f3h,0f7h,0c5h,0bfh,02fh,0f8h,057h	; 32df  D............/.W
	defb 0c2h,0bfh,015h,07fh	; 32ef

; ----------------------------------------------------------------------
; DATOS color_32F3: Un solo color para todo el dibujo
;   0x32f3..0x32f4  (1 bytes)
DATA_color_32F3:
	defb 071h	; 32f3

; ----------------------------------------------------------------------
; DATOS dibujo_32F4: el decorado, 25: 32 por 24 puntos
;   0x32f4..0x3358  (100 bytes)
DATA_dibujo_32F4:
	defb 048h,098h,058h,0b3h,0ffh,0ffh,0bfh,0ffh,0fdh,0feh,0dbh,0f7h,0fbh,0efh,00fh,0efh	; 32f4  H.X.............
	defb 0fdh,07eh,01fh,0efh,0ffh,0bfh,05eh,0ffh,0f7h,0bfh,0afh,0fbh,0fdh,0ddh,0ffh,0ffh	; 3304  .~....^.........
	defb 0fbh,0ffh,0ffh,0bfh,0ffh,0bfh,0ffh,0cfh,0ffh,0ffh,0f7h,0f3h,0ffh,0fbh,0ffh,07dh	; 3314  ...............}
	defb 0fdh,0ffh,0dfh,0ffh,0fbh,0fbh,0ffh,0ffh,0ffh,0f2h,0bfh,0bfh,0ffh,0dbh,05dh,0cfh	; 3324  ..............].
	defb 0fdh,0feh,03bh,0e3h,0ffh,0fch,0fbh,0f0h,0ffh,0edh,0b7h,0f9h,0fbh,0f9h,0ffh,0fah	; 3334  ..;.............
	defb 0feh,0f2h,0ffh,0f1h,0fdh,0f5h,0dfh,0e2h,0ffh,0e7h,0ffh,0c5h,0fdh,0dbh,0ffh,082h	; 3344  ................
	defb 0feh,0efh,0bfh,005h	; 3354

; ----------------------------------------------------------------------
; DATOS color_3358: Un solo color para todo el dibujo
;   0x3358..0x3359  (1 bytes)
DATA_color_3358:
	defb 071h	; 3358

; ----------------------------------------------------------------------
; DATOS dibujo_3359: el decorado, 26: 24 por 8 puntos
;   0x3359..0x3375  (28 bytes)
DATA_dibujo_3359:
	defb 046h,088h,075h,0b3h,0fbh,0f7h,0f6h,0fdh,0efh,0eeh,0feh,0feh,0fch,0ffh,0fdh,0f9h	; 3359  F.u.............
	defb 0ffh,0fbh,0eah,0fdh,0dfh,0fdh,0fch,0eeh,0fch,0ffh,0ffh,03eh	; 3369  ...........>

; ----------------------------------------------------------------------
; DATOS color_3375: Un solo color para todo el dibujo
;   0x3375..0x3376  (1 bytes)
DATA_color_3375:
	defb 071h	; 3375

; ----------------------------------------------------------------------
; DATOS dibujo_3376: el decorado, 27: 48 por 8 puntos
;   0x3376..0x33aa  (52 bytes)
DATA_dibujo_3376:
	defb 04ch,088h,0aah,0b3h,0e8h,00ah,0abh,0b8h,000h,02bh,0f0h,001h,055h,0d4h,006h,0c5h	; 3376  L........+..U...
	defb 0e8h,002h,0aah,0a0h,079h,022h,0f4h,000h,041h,04fh,084h,000h,0e8h,000h,00ch,002h	; 3386  ....y"..AO......
	defb 040h,000h,0f2h,000h,037h,001h,088h,000h,0f4h,000h,0c8h,0d8h,040h,000h,0eah,007h	; 3396  @...7.......@...
	defb 020h,02fh,0a0h,000h	; 33a6

; ----------------------------------------------------------------------
; DATOS color_33AA: Un solo color para todo el dibujo
;   0x33aa..0x33ab  (1 bytes)
DATA_color_33AA:
	defb 071h	; 33aa

; ----------------------------------------------------------------------
; DATOS dibujo_33AB: el decorado, 28: 48 por 8 puntos
;   0x33ab..0x33df  (52 bytes)
DATA_dibujo_33AB:
	defb 04ch,088h,0dfh,0b3h,0e8h,00ah,0aah,0feh,0a0h,0fch,0f4h,005h,055h,07fh,04fh,082h	; 33ab  L...........U.O.
	defb 0e8h,002h,0a2h,0eeh,09ch,020h,0d2h,001h,055h,055h,00ah,000h,0e8h,002h,0a8h,002h	; 33bb  ..... ..UU......
	defb 084h,000h,0d4h,000h,041h,0b1h,003h,000h,080h,007h,00eh,04eh,0e0h,080h,01ch,078h	; 33cb  ....A......N...x
	defb 0f1h,001h,01fh,000h	; 33db

; ----------------------------------------------------------------------
; DATOS color_33DF: Un solo color para todo el dibujo
;   0x33df..0x33e0  (1 bytes)
DATA_color_33DF:
	defb 071h	; 33df

; ----------------------------------------------------------------------
; DATOS dibujo_33E0: el decorado, 29: 8 por 16 puntos
;   0x33e0..0x33f4  (20 bytes)
DATA_dibujo_33E0:
	defb 042h,090h,0f4h,0b3h,0a8h,043h,08ch,012h,0a0h,010h,0a0h,028h,095h,05ah,08dh,046h	; 33e0  B....C.....(.Z.F
	defb 0a3h,051h,0a8h,054h	; 33f0

; ----------------------------------------------------------------------
; DATOS color_33F4: Un solo color para todo el dibujo
;   0x33f4..0x33f5  (1 bytes)
DATA_color_33F4:
	defb 071h	; 33f4

; ----------------------------------------------------------------------
; DATOS dibujo_33F5: el decorado, 30: 24 por 32 puntos
;   0x33f5..0x3459  (100 bytes)
DATA_dibujo_33F5:
	defb 046h,0a0h,059h,0b4h,000h,000h,000h,000h,000h,000h,020h,000h,000h,0c0h,000h,000h	; 33f5  F.Y....... .....
	defb 032h,000h,000h,0cdh,008h,000h,0f2h,0f0h,000h,07fh,00dh,020h,03dh,0f2h,0c0h,08fh	; 3405  2.......... =...
	defb 0fdh,034h,0d3h,0efh,0cbh,0a8h,0ffh,0f4h,0f4h,076h,0bfh,0eah,03dh,0ffh,0f5h,01fh	; 3415  .4.......v..=...
	defb 0ddh,0eah,00fh,07fh,0f0h,006h,0fbh,0d4h,003h,0afh,0e8h,001h,0feh,0d0h,000h,0fbh	; 3425  ................
	defb 0e4h,000h,05dh,0d0h,001h,03fh,0a0h,002h,08fh,0c8h,001h,053h,0a0h,000h,0a8h,0d0h	; 3435  ..]..?.....S....
	defb 002h,054h,0a8h,004h,0aah,0d0h,000h,054h,0a0h,000h,0aah,048h,002h,055h,090h,001h	; 3445  .T.....T...H.U..
	defb 02ah,040h,000h,055h	; 3455

; ----------------------------------------------------------------------
; DATOS color_3459: Un solo color para todo el dibujo
;   0x3459..0x345a  (1 bytes)
DATA_color_3459:
	defb 071h	; 3459

; ----------------------------------------------------------------------
; DATOS dibujo_345A: el decorado, 31: 16 por 24 puntos
;   0x345a..0x348e  (52 bytes)
DATA_dibujo_345A:
	defb 044h,098h,08eh,0b4h,004h,000h,011h,080h,0c8h,060h,02ch,010h,0d0h,008h,0ech,004h	; 345a  D........`,.....
	defb 0beh,003h,0f6h,000h,0feh,007h,0dbh,00bh,0ffh,00fh,07eh,08fh,0ffh,09bh,0f7h,09fh	; 346a  ..........~.....
	defb 0eah,0ddh,077h,0dfh,0efh,0dfh,07fh,0efh,03bh,0deh,01eh,0f7h,08fh,07fh,043h,0ddh	; 347a  ..w.....;.....C.
	defb 0a0h,0f7h,074h,03bh	; 348a

; ----------------------------------------------------------------------
; DATOS color_348E: Un solo color para todo el dibujo
;   0x348e..0x348f  (1 bytes)
DATA_color_348E:
	defb 071h	; 348e

; ----------------------------------------------------------------------
; DATOS dibujo_348F: el decorado, 32: 32 por 16 puntos
;   0x348f..0x34d3  (68 bytes)
DATA_dibujo_348F:
	defb 048h,090h,0d3h,0b4h,03ch,000h,000h,000h,0c3h,040h,000h,000h,0fch,0b4h,000h,000h	; 348f  H...<....@......
	defb 0ffh,04bh,040h,000h,0fbh,0b4h,0b2h,000h,0dfh,0ffh,04ch,000h,0ffh,0ffh,0f3h,040h	; 349f  .K@.......L....@
	defb 0fbh,077h,0dch,0b2h,0efh,0bfh,0efh,04dh,0ffh,0fdh,0ffh,0f2h,0fbh,0efh,0efh,0ffh	; 34af  .w.....M........
	defb 0b5h,0dfh,0f4h,0ffh,0fbh,07eh,0fbh,0fdh,0ffh,0edh,03fh,0bfh,0dfh,07fh,0fdh,0f7h	; 34bf  .....~....?.....
	defb 0feh,0ffh,0dfh,0deh	; 34cf

; ----------------------------------------------------------------------
; DATOS color_34D3: Un solo color para todo el dibujo
;   0x34d3..0x34d4  (1 bytes)
DATA_color_34D3:
	defb 071h	; 34d3

; ----------------------------------------------------------------------
; DATOS dibujo_34D4: el decorado, 33: 16 por 64 puntos
;   0x34d4..0x3558  (132 bytes)
DATA_dibujo_34D4:
	defb 044h,0c0h,058h,035h,0ffh,0dfh,0feh,0cbh,0efh,085h,0b7h,04ah,0cah,085h,057h,052h	; 34d4  D.X5.......J..WR
	defb 0aah,0a5h,09dh,052h,07ah,0a5h,0bdh,040h,0eah,085h,0d5h,048h,0cah,089h,0e5h,010h	; 34e4  ...Rz..@...H....
	defb 0d2h,011h,04ch,022h,0b0h,020h,040h,045h,008h,042h,004h,095h,008h,04ah,004h,015h	; 34f4  ..L". @E.B...J..
	defb 00ah,008h,005h,015h,002h,00ah,001h,005h,002h,082h,001h,004h,000h,082h,001h,041h	; 3504  ...............A
	defb 000h,082h,001h,041h,000h,080h,001h,041h,000h,080h,000h,040h,000h,080h,000h,040h	; 3514  ...A...A...@...@
	defb 000h,080h,001h,040h,000h,080h,001h,000h,002h,080h,001h,000h,042h,000h,081h,000h	; 3524  ...@........B...
	defb 042h,000h,025h,000h,012h,000h,008h,000h,004h,000h,004h,000h,002h,080h,001h,000h	; 3534  B.%.............
	defb 001h,000h,000h,0a0h,000h,040h,000h,040h,000h,020h,000h,010h,000h,008h,000h,004h	; 3544  .....@.@. ......
	defb 000h,002h,000h,001h	; 3554

; ----------------------------------------------------------------------
; DATOS colores_3558: Los colores de el decorado, 33, uno por caracter
;   0x3558..0x3568  (16 bytes)
DATA_colores_3558:
	defb 071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h	; 3558  qqqqqqqqqqqqqqqq

; ----------------------------------------------------------------------
; DATOS dibujo_3568: el decorado, 34: 24 por 80 puntos
;   0x3568..0x365c  (244 bytes)
DATA_dibujo_3568:
	defb 046h,0d0h,05ch,036h,0ffh,0ffh,0ffh,0efh,0ffh,0ffh,0f3h,0ffh,0ffh,0fch,0ffh,0ffh	; 3568  F.\6............
	defb 0feh,03fh,0ffh,0ffh,01fh,0ffh,07fh,08fh,0ffh,0bfh,043h,0ffh,05fh,0e7h,0ffh,0afh	; 3578  .?........C._...
	defb 0a1h,07fh,057h,0d0h,0ffh,0afh,0e5h,07fh,05fh,0d0h,0ffh,0b7h,0f8h,07fh,02bh,0f4h	; 3588  ..W....._.....+.
	defb 0bfh,055h,0fch,05fh,0aah,0fah,03fh,051h,0fdh,02fh,0aah,0feh,017h,055h,0fdh,02fh	; 3598  .U._..?Q./...U./
	defb 0aah,0feh,08bh,055h,07dh,007h,08ah,0feh,08bh,055h,07fh,017h,0aah,0bdh,00fh,055h	; 35a8  ...U}....U.....U
	defb 07eh,08bh,0aah,0bfh,015h,055h,05eh,08bh,0aah,0bfh,085h,055h,05fh,04bh,0aah,0afh	; 35b8  ~....U^....U_K..
	defb 086h,055h,05fh,0a5h,0aah,0afh,043h,055h,057h,0c5h,0aah,0afh,0a2h,055h,057h,045h	; 35c8  .U_...CUW....UWE
	defb 0aah,0abh,0a3h,055h,057h,0ebh,02ah,0abh,0d5h,055h,055h,0ebh,02ah,0aah,0f1h,055h	; 35d8  ...UW.*..UU.*..U
	defb 055h,0eah,028h,0aah,0f5h,015h,055h,0eah,02ah,0aah,0f9h,015h,055h,075h,02ah,0aah	; 35e8  U.(...U.*...Uu*.
	defb 0fbh,015h,055h,075h,00ah,0aah,0bah,015h,055h,07dh,00ah,0aah,0bdh,015h,055h,05bh	; 35f8  ..Uu....U}....U[
	defb 00ah,02ah,0bdh,015h,055h,05fh,00ah,0aah,0afh,015h,055h,05fh,00ah,0aah,0afh,005h	; 3608  .*..U_....U_....
	defb 055h,05fh,00ah,0a8h,0afh,005h,055h,057h,00ah,0aah,0afh,005h,055h,057h,00ah,0aah	; 3618  U_....UW....UW..
	defb 0afh,005h,055h,057h,08ah,0aah,0afh,045h,055h,057h,02ah,0aah,0abh,025h,055h,057h	; 3628  ..UW...EUW*..%UW
	defb 012h,0aah,0abh,005h,055h,057h,002h,0a2h,0abh,001h,055h,055h,000h,0aah,0aah,000h	; 3638  ....UW....UU....
	defb 055h,055h,000h,00ah,0aah,000h,001h,054h,000h,000h,000h,000h,000h,000h,000h,000h	; 3648  UU.....T........
	defb 000h,000h,000h,000h	; 3658

; ----------------------------------------------------------------------
; DATOS colores_365C: Los colores de el decorado, 34, uno por caracter
;   0x365c..0x367a  (30 bytes)
DATA_colores_365C:
	defb 071h,071h,070h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h	; 365c  qqpqqqqqqqqqqqqq
	defb 071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h	; 366c  qqqqqqqqqqqqqq

; ----------------------------------------------------------------------
; DATOS dibujo_367A: el decorado, 35: 8 por 56 puntos
;   0x367a..0x36b6  (60 bytes)
DATA_dibujo_367A:
	defb 042h,0b8h,0b6h,036h,0ffh,0ffh,0fdh,0ffh,0efh,0d7h,0efh,0fdh,0fah,0d4h,0e9h,0d2h	; 367a  B..6............
	defb 0a5h,0cah,097h,05fh,0adh,0b7h,05fh,0bfh,0efh,0dfh,0eeh,0dfh,0bdh,0feh,0dah,0fch	; 368a  ..._.._.........
	defb 074h,0f8h,0f0h,0e8h,0f0h,0f0h,0d0h,0e0h,0c0h,0a0h,0c0h,0c0h,040h,080h,080h,080h	; 369a  t...........@...
	defb 000h,080h,080h,080h,000h,000h,000h,000h,000h,000h,000h,000h	; 36aa  ............

; ----------------------------------------------------------------------
; DATOS colores_36B6: Los colores de el decorado, 35, uno por caracter
;   0x36b6..0x36bd  (7 bytes)
DATA_colores_36B6:
	defb 071h,071h,071h,071h,071h,071h,071h	; 36b6

; ----------------------------------------------------------------------
; DATOS dibujo_36BD: el decorado, 36: 16 por 32 puntos
;   0x36bd..0x3701  (68 bytes)
DATA_dibujo_36BD:
	defb 044h,0a0h,001h,0b7h,0feh,0f7h,0b5h,0aeh,0eah,07dh,0f6h,0aah,0abh,054h,04fh,0f8h	; 36bd  D........}...TO.
	defb 096h,0d2h,03fh,0a5h,055h,042h,0bah,081h,06dh,002h,0dah,001h,0f4h,002h,0a8h,001h	; 36cd  ..?.UB..m.......
	defb 0f0h,002h,0d0h,005h,0e0h,002h,0a0h,004h,0c8h,008h,054h,004h,08ah,008h,0a1h,010h	; 36dd  ..........T.....
	defb 00ah,0a0h,01dh,050h,008h,020h,022h,010h,000h,048h,008h,006h,001h,001h,000h,020h	; 36ed  ...P. "..H..... 
	defb 000h,000h,000h,000h	; 36fd

; ----------------------------------------------------------------------
; DATOS color_3701: Un solo color para todo el dibujo
;   0x3701..0x3702  (1 bytes)
DATA_color_3701:
	defb 071h	; 3701

; ----------------------------------------------------------------------
; DATOS dibujo_3702: el decorado, 37: 32 por 8 puntos
;   0x3702..0x3726  (36 bytes)
DATA_dibujo_3702:
	defb 048h,088h,026h,0b7h,028h,000h,000h,000h,0d2h,000h,000h,000h,02dh,022h,000h,000h	; 3702  H.&.(.......-"..
	defb 0f2h,0dch,020h,000h,0ffh,023h,052h,020h,0efh,0fch,0adh,0c0h,0bfh,0ffh,0d2h,03ch	; 3712  .. ..#R .......<
	defb 0f7h,0dbh,0fdh,0c3h	; 3722

; ----------------------------------------------------------------------
; DATOS color_3726: Un solo color para todo el dibujo
;   0x3726..0x3727  (1 bytes)
DATA_color_3726:
	defb 071h	; 3726

; ----------------------------------------------------------------------
; DATOS dibujo_3727: el decorado, 38: 32 por 24 puntos, con su mascara
;   0x3727..0x37eb  (196 bytes)
DATA_dibujo_3727:
	defb 048h,018h,0ebh,0b7h,000h,001h,008h,000h,00eh,000h,000h,000h,000h,01ah,00eh,001h	; 3727  H...............
	defb 04bh,000h,001h,00ch,001h,00fh,0c3h,002h,02dh,009h,003h,086h,005h,087h,086h,007h	; 3737  K.......-.......
	defb 04bh,00fh,01eh,00eh,04bh,0e1h,00ch,02dh,007h,096h,03ch,00ch,00fh,04bh,086h,04bh	; 3747  K...K..-..<..K.K
	defb 009h,03ch,0b4h,085h,01eh,00fh,0c2h,069h,085h,01eh,01eh,096h,03ch,01ah,086h,025h	; 3757  .<.....i....<..%
	defb 00dh,087h,007h,0c3h,034h,01ah,00ch,069h,00fh,0c2h,016h,0c3h,02dh,01ah,087h,0c3h	; 3767  ....4..i....-...
	defb 04bh,04ah,03ch,086h,087h,007h,0c3h,087h,0d2h,00fh,05ah,04bh,02dh,01eh,0c3h,04bh	; 3777  KJ<.......ZK-..K
	defb 087h,00fh,0c3h,0e1h,034h,03ch,087h,04bh,02dh,04bh,0e1h,069h,01eh,0b4h,05ah,069h	; 3787  ....4<.K-K.i..Zi
	defb 03ch,03ch,069h,0e1h,069h,0d2h,0c3h,078h,05ah,0f0h,0d2h,0d2h,0f0h,0e1h,0e1h,03ch	; 3797  <<i.i..xZ......<
	defb 0f0h,0b4h,0b4h,0f0h,0f0h,0d2h,0f0h,096h,0d2h,0f0h,0f0h,078h,0e1h,0e1h,0f0h,0e1h	; 37a7  ...........x....
	defb 0f0h,0f0h,0e1h,0b4h,0d2h,0f0h,0f0h,0f0h,0f0h,078h,0b4h,078h,0f0h,0f0h,0b4h,0f0h	; 37b7  .........x.x....
	defb 078h,0f0h,078h,0d2h,078h,0d2h,0f0h,078h,0e1h,0d2h,0b4h,0f0h,0d2h,0f0h,0f0h,0f0h	; 37c7  x.x.x..x........
	defb 0f0h,0e1h,0e1h,0b4h,0e1h,0c3h,0e1h,0e1h,0d2h,078h,078h,03ch,0b4h,096h,0c3h,0d2h	; 37d7  .........xx<....
	defb 0b4h,0e1h,03ch,05ah	; 37e7

; ----------------------------------------------------------------------
; DATOS color_37EB: Un solo color para todo el dibujo
;   0x37eb..0x37ec  (1 bytes)
DATA_color_37EB:
	defb 081h	; 37eb

; ----------------------------------------------------------------------
; DATOS dibujo_37EC: el decorado, 39: 24 por 8 puntos
;   0x37ec..0x3808  (28 bytes)
DATA_dibujo_37EC:
	defb 046h,088h,008h,0b8h,000h,000h,000h,000h,000h,000h,000h,010h,000h,000h,0ach,088h	; 37ec  F...............
	defb 00bh,043h,074h,034h,004h,00ch,0c8h,00ah,0a3h,010h,005h,054h	; 37fc  .Ct4.......T

; ----------------------------------------------------------------------
; DATOS color_3808: Un solo color para todo el dibujo
;   0x3808..0x3809  (1 bytes)
DATA_color_3808:
	defb 071h	; 3808

; ----------------------------------------------------------------------
; DATOS dibujo_3809: el decorado, 40: 32 por 16 puntos
;   0x3809..0x384d  (68 bytes)
DATA_dibujo_3809:
	defb 048h,090h,04dh,038h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3809  H.M8............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,080h,000h,000h,000h,000h,000h,000h,004h	; 3819  ................
	defb 0b0h,000h,000h,003h,04ch,0c8h,000h,04ch,013h,032h,000h,031h,0a8h,00dh,064h,0cah	; 3829  ....L..L.2.1..d.
	defb 052h,010h,09bh,017h,0a8h,02ah,020h,0afh,0f4h,015h,015h,05fh,0eah,00ah,0aah,0ffh	; 3839  R....* ...._....
	defb 0d4h,025h,055h,07fh	; 3849

; ----------------------------------------------------------------------
; DATOS colores_384D: Los colores de el decorado, 40, uno por caracter
;   0x384d..0x3855  (8 bytes)
DATA_colores_384D:
	defb 071h,071h,071h,071h,071h,071h,071h,071h	; 384d  qqqqqqqq

; ----------------------------------------------------------------------
; DATOS dibujo_3855: el decorado, 41: 16 por 40 puntos
;   0x3855..0x38a9  (84 bytes)
DATA_dibujo_3855:
	defb 044h,0a8h,0a9h,038h,081h,04bh,0c2h,0a5h,085h,0cbh,002h,091h,081h,0cbh,012h,097h	; 3855  D..8.K..........
	defb 081h,02bh,008h,097h,080h,02bh,081h,017h,040h,02fh,010h,057h,006h,02dh,000h,05fh	; 3865  .+...+..@/.W.-._
	defb 000h,0afh,000h,057h,000h,0afh,001h,05eh,000h,0abh,001h,05eh,002h,0bdh,001h,05ah	; 3875  ...W...^...^...Z
	defb 002h,0bdh,005h,07bh,002h,0bdh,005h,052h,002h,0abh,001h,055h,000h,02bh,000h,005h	; 3885  ...{...R...U.+..
	defb 000h,003h,000h,007h,000h,003h,000h,005h,000h,003h,000h,001h,000h,003h,000h,000h	; 3895  ................
	defb 000h,001h,000h,000h	; 38a5

; ----------------------------------------------------------------------
; DATOS colores_38A9: Los colores de el decorado, 41, uno por caracter
;   0x38a9..0x38b3  (10 bytes)
DATA_colores_38A9:
	defb 071h,071h,071h,071h,071h,071h,071h,071h,071h,071h	; 38a9  qqqqqqqqqq

; ----------------------------------------------------------------------
; DATOS dibujo_38B3: el decorado, 42: 24 por 16 puntos
;   0x38b3..0x38e7  (52 bytes)
DATA_dibujo_38B3:
	defb 046h,090h,0e7h,0b8h,0f8h,000h,0c0h,0f4h,000h,080h,0e8h,001h,040h,0f0h,004h,080h	; 38b3  F...........@...
	defb 0e8h,002h,080h,0f0h,015h,050h,0e8h,02ah,0a0h,0d0h,011h,020h,0e0h,02ah,014h,0d0h	; 38c3  .....P.*... .*..
	defb 045h,049h,0e0h,02ah,0a6h,0d0h,017h,051h,0a0h,005h,0e8h,0c0h,00bh,074h,0a0h,055h	; 38d3  EI.*...Q.....t.U
	defb 0f8h,0c0h,0aah,0f4h	; 38e3

; ----------------------------------------------------------------------
; DATOS color_38E7: Un solo color para todo el dibujo
;   0x38e7..0x38e8  (1 bytes)
DATA_color_38E7:
	defb 071h	; 38e7

; ----------------------------------------------------------------------
; DATOS dibujo_38E8: el decorado, 43: 16 por 24 puntos
;   0x38e8..0x391c  (52 bytes)
DATA_dibujo_38E8:
	defb 044h,098h,01ch,0b9h,0e8h,001h,0d4h,002h,0f8h,002h,0f4h,005h,0fah,004h,0f4h,084h	; 38e8  D...............
	defb 0fah,00ah,0fdh,008h,0fah,048h,0ffh,010h,0feh,088h,0fdh,008h,0feh,084h,0efh,008h	; 38f8  .....H..........
	defb 0d6h,088h,0edh,00ah,0feh,004h,0fdh,004h,0dah,004h,0bch,002h,0fah,004h,0f4h,002h	; 3908  ................
	defb 0f8h,001h,0f4h,001h	; 3918

; ----------------------------------------------------------------------
; DATOS color_391C: Un solo color para todo el dibujo
;   0x391c..0x391d  (1 bytes)
DATA_color_391C:
	defb 071h	; 391c

; ----------------------------------------------------------------------
; DATOS dibujo_391D: el decorado, 44: 8 por 8 puntos
;   0x391d..0x3929  (12 bytes)
DATA_dibujo_391D:
	defb 042h,088h,029h,0b9h,0ffh,097h,0cfh,0a3h,0e5h,0d3h,0e8h,0fdh	; 391d  B.).........

; ----------------------------------------------------------------------
; DATOS color_3929: Un solo color para todo el dibujo
;   0x3929..0x392a  (1 bytes)
DATA_color_3929:
	defb 071h	; 3929

; ----------------------------------------------------------------------
; DATOS dibujo_392A: el decorado, 45: 8 por 8 puntos
;   0x392a..0x3936  (12 bytes)
DATA_dibujo_392A:
	defb 042h,088h,036h,0b9h,0fah,0ech,0f3h,0a5h,0cfh,096h,02bh,0b7h	; 392a  B.6.......+.

; ----------------------------------------------------------------------
; DATOS color_3936: Un solo color para todo el dibujo
;   0x3936..0x3937  (1 bytes)
DATA_color_3936:
	defb 071h	; 3936

; ----------------------------------------------------------------------
; DATOS dibujo_3937: el decorado, 46: 8 por 8 puntos, con su mascara
;   0x3937..0x394b  (20 bytes)
DATA_dibujo_3937:
	defb 042h,008h,04bh,0b9h,000h,003h,001h,025h,012h,03ch,034h,05ah,034h,0f0h,05ah,0f0h	; 3937  B.K....%.<4Z4.Z.
	defb 03ch,0f0h,078h,0f0h	; 3947

; ----------------------------------------------------------------------
; DATOS color_394B: Un solo color para todo el dibujo
;   0x394b..0x394c  (1 bytes)
DATA_color_394B:
	defb 081h	; 394b

; ----------------------------------------------------------------------
; DATOS dibujo_394C: el decorado, 47: 8 por 8 puntos, con su mascara
;   0x394c..0x3960  (20 bytes)
DATA_dibujo_394C:
	defb 042h,008h,060h,0b9h,00ch,000h,04ah,008h,0c3h,084h,0a5h,0c2h,0f0h,0c2h,0f0h,0a5h	; 394c  B.`...J.........
	defb 0f0h,0c3h,0f0h,0e1h	; 395c

; ----------------------------------------------------------------------
; DATOS color_3960: Un solo color para todo el dibujo
;   0x3960..0x3961  (1 bytes)
DATA_color_3960:
	defb 081h	; 3960

; ----------------------------------------------------------------------
; DATOS dibujo_3961: el decorado, 48: 16 por 16 puntos
;   0x3961..0x3985  (36 bytes)
DATA_dibujo_3961:
	defb 044h,090h,085h,0b9h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3961  D...............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3971  ................
	defb 000h,000h,000h,000h	; 3981

; ----------------------------------------------------------------------
; DATOS color_3985: Un solo color para todo el dibujo
;   0x3985..0x3986  (1 bytes)
DATA_color_3985:
	defb 071h	; 3985

; ----------------------------------------------------------------------
; DATOS dibujo_3986: el decorado, 49: 32 por 32 puntos, con su mascara
;   0x3986..0x3a8a  (260 bytes)
DATA_dibujo_3986:
	defb 048h,020h,08ah,03ah,000h,000h,000h,00fh,00fh,000h,000h,000h,000h,000h,001h,078h	; 3986  H .:...........x
	defb 0e1h,008h,000h,000h,000h,000h,003h,087h,01eh,00ch,000h,000h,000h,000h,016h,00fh	; 3996  ................
	defb 00fh,084h,000h,000h,000h,000h,025h,00fh,04bh,084h,000h,000h,000h,000h,02dh,02dh	; 39a6  ......%.K.....--
	defb 0a5h,084h,000h,000h,000h,001h,04bh,05ah,04bh,086h,000h,000h,000h,003h,0a5h,0a5h	; 39b6  ......KZK.......
	defb 0a5h,0c2h,000h,000h,000h,016h,04bh,078h,0d2h,04ah,000h,000h,000h,025h,00fh,0b4h	; 39c6  ......Kx.J...%..
	defb 087h,04ah,000h,000h,000h,02dh,01eh,078h,04bh,04bh,000h,000h,000h,04bh,02dh,0f0h	; 39d6  .J...-.xKK...K-.
	defb 0a5h,02dh,000h,000h,001h,04bh,00fh,0a5h,0d2h,02dh,000h,000h,003h,0a5h,01eh,05ah	; 39e6  .-...K...-.....Z
	defb 0a5h,02dh,000h,000h,012h,00fh,02dh,0e1h,0d2h,02dh,008h,000h,012h,00fh,05ah,0f0h	; 39f6  .-....-..-....Z.
	defb 0a5h,05ah,008h,000h,012h,00fh,0b4h,0d2h,0d2h,03ch,008h,000h,003h,096h,05ah,0f0h	; 3a06  .Z.......<....Z.
	defb 069h,096h,008h,000h,012h,04bh,0b4h,0a5h,0d2h,05ah,00ch,000h,012h,01eh,078h,0f0h	; 3a16  i....K...Z....x.
	defb 04bh,087h,084h,000h,012h,02dh,0b4h,0e1h,0d2h,0a5h,084h,000h,012h,01eh,05ah,0a5h	; 3a26  K....-........Z.
	defb 078h,04bh,084h,000h,003h,087h,0b4h,0e1h,0b4h,087h,086h,000h,016h,01eh,078h,04bh	; 3a36  xK............xK
	defb 069h,0d2h,04ah,000h,025h,087h,0d2h,0c3h,0f0h,04bh,04bh,000h,025h,01eh,078h,096h	; 3a46  i.J.%....KK.%.x.
	defb 069h,087h,02dh,000h,025h,02dh,0f0h,02dh,0f0h,0d2h,02dh,008h,02dh,01eh,0e1h,0d2h	; 3a56  i.-.%-.-..-.-...
	defb 0b4h,0a5h,05ah,008h,04bh,02dh,0b4h,078h,05ah,0d2h,03ch,00ch,04bh,05ah,078h,0d2h	; 3a66  ..Z.K-.xZ.<.KZx.
	defb 0b4h,069h,096h,084h,04bh,0a5h,0d2h,0a5h,0a5h,0d2h,04bh,084h,04bh,05ah,078h,0d2h	; 3a76  .i..K.....K.KZx.
	defb 0d2h,069h,0a5h,084h	; 3a86

; ----------------------------------------------------------------------
; DATOS colores_3A8A: Los colores de el decorado, 49, uno por caracter
;   0x3a8a..0x3a9a  (16 bytes)
DATA_colores_3A8A:
	defb 071h,071h,071h,071h,071h,070h,071h,001h,071h,070h,070h,071h,071h,070h,070h,071h	; 3a8a  qqqqqpq.qppqqppq

; ----------------------------------------------------------------------
; DATOS dibujo_3A9A: el decorado, 50: 48 por 32 puntos
;   0x3a9a..0x3b5e  (196 bytes)
DATA_dibujo_3A9A:
	defb 04ch,0a0h,05eh,03bh,000h,020h,0bbh,0feh,088h,000h,000h,051h,075h,0ffh,054h,000h	; 3a9a  L.^;. .....Qu.T.
	defb 000h,082h,0dbh,0b7h,0a2h,000h,001h,015h,071h,0fbh,052h,000h,001h,00ah,0edh,0f7h	; 3aaa  ........q.R.....
	defb 0a4h,000h,002h,015h,0f8h,0fbh,0d2h,000h,002h,04bh,0bch,0dfh,0eah,000h,005h,015h	; 3aba  .........K......
	defb 059h,0ffh,0d1h,000h,008h,02bh,095h,0bfh,068h,080h,008h,015h,0bah,0fah,0f4h,080h	; 3aca  Y....+..h.......
	defb 008h,0abh,01dh,07ch,0b9h,040h,008h,057h,0beh,0feh,074h,020h,010h,0aeh,0fah,06dh	; 3ada  ...|.@.W..t ...m
	defb 07ah,020h,020h,057h,04ch,07fh,0fdh,010h,020h,0aeh,090h,0fbh,05ah,088h,051h,057h	; 3aea  z  WL... ...Z.QW
	defb 0c1h,0f7h,0ddh,008h,044h,0afh,0ebh,0fbh,08ah,003h,049h,05bh,0d3h,0efh,03ch,00ch	; 3afa  ....D.....I[..<.
	defb 002h,0beh,0e7h,0feh,054h,030h,081h,05fh,0cfh,0ffh,068h,0c2h,002h,0afh,0aeh,0efh	; 3b0a  ....T0._..h.....
	defb 0f1h,005h,050h,01bh,0cfh,0ffh,0a2h,02ah,089h,03eh,0afh,07eh,0c4h,055h,0d0h,07dh	; 3b1a  ..P....*.>.~.U.}
	defb 047h,0dfh,008h,0aah,0a2h,0aah,081h,0feh,0b1h,057h,045h,0d4h,014h,0ffh,004h,0bfh	; 3b2a  G........WE.....
	defb 08ah,0a1h,0fah,07eh,0d1h,06fh,055h,04fh,0f9h,033h,0a8h,0fbh,0beh,09fh,0f4h,088h	; 3b3a  ...~.oUO.3......
	defb 0fdh,0f5h,0f7h,03fh,0e2h,054h,036h,0ffh,0edh,0ffh,0efh,0aah,09fh,0d7h,0fah,0dfh	; 3b4a  ...?.T6.........
	defb 0d7h,0f5h,04fh,0adh	; 3b5a

; ----------------------------------------------------------------------
; DATOS colores_3B5E: Los colores de el decorado, 50, uno por caracter
;   0x3b5e..0x3b76  (24 bytes)
DATA_colores_3B5E:
	defb 071h,071h,071h,071h,071h,001h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h	; 3b5e  qqqqq.qqqqqqqqqq
	defb 071h,071h,071h,071h,071h,071h,071h,071h	; 3b6e  qqqqqqqq

; ----------------------------------------------------------------------
; DATOS dibujo_3B76: el decorado, 51: 48 por 32 puntos
;   0x3b76..0x3c3a  (196 bytes)
DATA_dibujo_3B76:
	defb 04ch,0a0h,03ah,03ch,000h,000h,000h,000h,000h,000h,000h,000h,00fh,000h,000h,000h	; 3b76  L.:<............
	defb 000h,000h,011h,080h,000h,000h,000h,000h,024h,0c0h,000h,000h,000h,000h,02ah,040h	; 3b86  ........$.....*@
	defb 000h,000h,000h,000h,02dh,040h,000h,000h,000h,000h,056h,060h,000h,000h,000h,000h	; 3b96  ....-@....V`....
	defb 04fh,023h,0c0h,000h,000h,000h,09bh,026h,020h,000h,000h,001h,02fh,0b0h,010h,000h	; 3ba6  O#.....& .../...
	defb 000h,001h,006h,090h,090h,000h,000h,001h,02dh,0d9h,048h,000h,000h,002h,05eh,08ch	; 3bb6  ........-.H...^.
	defb 0a8h,000h,000h,004h,02ch,059h,054h,000h,000h,004h,05eh,0cch,0a2h,000h,000h,002h	; 3bc6  ....,YT...^.....
	defb 06fh,0a6h,053h,000h,0f0h,004h,03bh,052h,0a1h,080h,00ch,009h,05eh,0aah,054h,0c0h	; 3bd6  o.S...;R....^.T.
	defb 052h,008h,0f7h,056h,0aah,040h,0a9h,004h,0beh,0e7h,054h,0a0h,0d4h,088h,05ch,0c9h	; 3be6  R..V.@....T...\.
	defb 0aah,010h,0a0h,050h,0bah,060h,0d4h,010h,014h,012h,075h,054h,0c8h,088h,0aah,025h	; 3bf6  ...P.`....uT...%
	defb 0abh,039h,095h,040h,0f4h,04bh,0f6h,0b4h,0eah,08fh,068h,0a5h,0dfh,0bah,034h,030h	; 3c06  .9.@.K....h...40
	defb 0d1h,00bh,0efh,05ch,01ah,0c0h,0a9h,017h,067h,0eeh,08dh,054h,0d2h,02ah,0d3h,0d3h	; 3c16  ...\....g..T.*..
	defb 045h,02ah,0a2h,017h,07dh,0fdh,0a6h,095h,045h,00bh,0eeh,0dfh,053h,04bh,084h,005h	; 3c26  E*..}...E...SK..
	defb 055h,0abh,0a9h,0b5h	; 3c36

; ----------------------------------------------------------------------
; DATOS colores_3C3A: Los colores de el decorado, 51, uno por caracter
;   0x3c3a..0x3c52  (24 bytes)
DATA_colores_3C3A:
	defb 001h,001h,071h,071h,071h,001h,001h,071h,071h,071h,071h,001h,071h,071h,071h,071h	; 3c3a  ..qqq..qqqq.qqqq
	defb 071h,071h,071h,071h,071h,071h,071h,071h	; 3c4a  qqqqqqqq

; ----------------------------------------------------------------------
; DATOS dibujo_3C52: el decorado, 52: 24 por 16 puntos
;   0x3c52..0x3c86  (52 bytes)
DATA_dibujo_3C52:
	defb 046h,090h,086h,03ch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,003h	; 3c52  F..<............
	defb 000h,000h,00ch,000h,000h,018h,000h,000h,010h,000h,000h,021h,0f0h,000h,022h,00eh	; 3c62  ...........!..".
	defb 000h,055h,081h,080h,082h,040h,047h,015h,0a8h,028h,08bh,054h,020h,015h,0eah,05ch	; 3c72  .U...@G..(.T ..\
	defb 02bh,0f5h,022h,057h	; 3c82

; ----------------------------------------------------------------------
; DATOS colores_3C86: Los colores de el decorado, 52, uno por caracter
;   0x3c86..0x3c8c  (6 bytes)
DATA_colores_3C86:
	defb 001h,001h,071h,071h,071h,071h	; 3c86

; ----------------------------------------------------------------------
; DATOS dibujo_3C8C: el decorado, 53: 32 por 8 puntos, con su mascara
;   0x3c8c..0x3cd0  (68 bytes)
DATA_dibujo_3C8C:
	defb 048h,008h,0d0h,0bch,000h,000h,000h,00fh,00fh,008h,000h,000h,000h,000h,003h,0f0h	; 3c8c  H...............
	defb 0f0h,086h,000h,000h,000h,000h,03ch,00fh,0a5h,069h,000h,000h,000h,001h,0c3h,05ah	; 3c9c  ......<..i.....Z
	defb 04bh,01eh,00ch,000h,000h,012h,00fh,087h,096h,04bh,0c2h,000h,000h,02dh,01eh,05ah	; 3cac  K........K...-.Z
	defb 069h,0a5h,02dh,000h,001h,0c3h,02dh,0a5h,0f0h,0d2h,01eh,008h,012h,02dh,05ah,05ah	; 3cbc  i.-...-......-ZZ
	defb 0f0h,0a5h,087h,084h	; 3ccc

; ----------------------------------------------------------------------
; DATOS color_3CD0: Un solo color para todo el dibujo
;   0x3cd0..0x3cd1  (1 bytes)
DATA_color_3CD0:
	defb 071h	; 3cd0

; ----------------------------------------------------------------------
; DATOS dibujo_3CD1: el decorado, 54: 40 por 32 puntos, con su mascara
;   0x3cd1..0x3e15  (324 bytes)
DATA_dibujo_3CD1:
	defb 04ah,020h,015h,03eh,000h,000h,000h,000h,003h,00fh,00ch,000h,000h,000h,000h,000h	; 3cd1  J .>............
	defb 000h,000h,03ch,0f0h,0c3h,000h,000h,000h,000h,000h,000h,003h,0c3h,00fh,03ch,00ch	; 3ce1  ..<...........<.
	defb 000h,000h,000h,000h,000h,03ch,00fh,0a5h,0c3h,0c3h,000h,000h,000h,000h,001h,0c3h	; 3cf1  .....<..........
	defb 05ah,0d2h,0b4h,03ch,008h,000h,000h,000h,012h,02dh,0b4h,078h,0e1h,0c3h,084h,000h	; 3d01  Z..<.....-.x....
	defb 000h,000h,025h,05ah,0f0h,087h,0f0h,0a5h,04ah,000h,000h,000h,04bh,0b4h,0a5h,00ch	; 3d11  ..%Z....J...K...
	defb 05ah,0f0h,02dh,000h,000h,000h,05ah,078h,04bh,000h,034h,0a5h,0a5h,000h,000h,001h	; 3d21  Z.-...ZxK.4.....
	defb 0a5h,0f0h,086h,000h,012h,0f0h,096h,008h,000h,001h,096h,069h,084h,000h,012h,078h	; 3d31  ...........i...x
	defb 05ah,008h,000h,012h,02dh,0f0h,00ch,000h,001h,0f0h,087h,084h,000h,012h,05ah,0d2h	; 3d41  Z...-.........Z.
	defb 008h,000h,001h,0d2h,02dh,084h,000h,012h,02dh,0e1h,008h,000h,000h,078h,087h,04ah	; 3d51  ....-...-....x.J
	defb 000h,025h,05ah,0c3h,000h,000h,000h,078h,04bh,04ah,000h,025h,03ch,0a5h,000h,000h	; 3d61  .%Z....xKJ.%<...
	defb 000h,078h,0a5h,04ah,000h,025h,05ah,04bh,000h,000h,000h,078h,0c3h,04ah,000h,04bh	; 3d71  .x.J.%ZK...x.J.K
	defb 03ch,0c2h,000h,000h,000h,069h,0a5h,04ah,000h,04bh,01eh,086h,000h,000h,001h,0b4h	; 3d81  <....i.J.K......
	defb 05ah,04ah,000h,05ah,03ch,04ah,000h,000h,001h,0f0h,087h,04ah,001h,0a5h,0f0h,086h	; 3d91  ZJ.Z<J.....J....
	defb 000h,000h,012h,0e1h,04bh,04ah,001h,096h,078h,00ch,000h,000h,025h,0c3h,087h,084h	; 3da1  ....KJ..x...%...
	defb 012h,02dh,0e1h,084h,000h,000h,078h,096h,00fh,084h,012h,01eh,05ah,00ch,000h,003h	; 3db1  .-....x.....Z...
	defb 0b4h,0a5h,01eh,008h,025h,02dh,0f0h,00ch,000h,03ch,0f0h,04bh,01eh,008h,04bh,05ah	; 3dc1  ....%-...<.K..KZ
	defb 069h,00eh,00fh,0d2h,0d2h,01eh,02dh,000h,04bh,02dh,0b4h,00fh,0f0h,078h,069h,00fh	; 3dd1  i.....-.K-...xi.
	defb 02dh,000h,04bh,01eh,078h,0b4h,078h,0e1h,096h,00fh,04ah,000h,04bh,00fh,0b4h,0f0h	; 3de1  -.K.x.x...J.K...
	defb 0f0h,0f0h,02dh,00fh,084h,000h,025h,01eh,05ah,0d2h,0d2h,0c3h,02dh,096h,008h,000h	; 3df1  ..-...%.Z...-...
	defb 05ah,00fh,0b4h,0b4h,078h,0e1h,0c3h,02dh,000h,000h,069h,00fh,05ah,0d2h,0e1h,0f0h	; 3e01  Z...x..-..i.Z...
	defb 087h,04ah,000h,000h	; 3e11

; ----------------------------------------------------------------------
; DATOS colores_3E15: Los colores de el decorado, 54, uno por caracter
;   0x3e15..0x3e29  (20 bytes)
DATA_colores_3E15:
	defb 001h,071h,071h,071h,071h,071h,070h,071h,071h,071h,071h,071h,001h,071h,071h,071h	; 3e15  .qqqqqpqqqqq.qqq
	defb 071h,071h,071h,071h	; 3e25

; ----------------------------------------------------------------------
; DATOS dibujo_3E29: el decorado, 55: 8 por 16 puntos
;   0x3e29..0x3e3d  (20 bytes)
DATA_dibujo_3E29:
	defb 042h,090h,03dh,0beh,000h,000h,000h,080h,040h,020h,020h,010h,090h,008h,088h,054h	; 3e29  B.=.....@  ....T
	defb 084h,0c2h,0a2h,0d2h	; 3e39

; ----------------------------------------------------------------------
; DATOS color_3E3D: Un solo color para todo el dibujo
;   0x3e3d..0x3e3e  (1 bytes)
DATA_color_3E3D:
	defb 071h	; 3e3d

; ----------------------------------------------------------------------
; DATOS dibujo_3E3E: el decorado, 56: 8 por 8 puntos
;   0x3e3e..0x3e4a  (12 bytes)
DATA_dibujo_3E3E:
	defb 042h,088h,04ah,0beh,000h,003h,00ch,019h,030h,025h,04ah,045h	; 3e3e  B.J.....0%JE

; ----------------------------------------------------------------------
; DATOS color_3E4A: Un solo color para todo el dibujo
;   0x3e4a..0x3e4b  (1 bytes)
DATA_color_3E4A:
	defb 071h	; 3e4a

; ----------------------------------------------------------------------
; DATOS dibujo_3E4B: el decorado, 57: 8 por 24 puntos
;   0x3e4b..0x3e67  (28 bytes)
DATA_dibujo_3E4B:
	defb 042h,098h,067h,03eh,000h,000h,000h,000h,000h,000h,000h,000h,00fh,030h,0c1h,002h	; 3e4b  B.g>.........0..
	defb 005h,003h,001h,043h,0b5h,05bh,0bfh,07fh,0ffh,0ffh,0afh,055h	; 3e5b  ...C.[.....U

; ----------------------------------------------------------------------
; DATOS colores_3E67: Los colores de el decorado, 57, uno por caracter
;   0x3e67..0x3e6a  (3 bytes)
DATA_colores_3E67:
	defb 001h,071h,071h	; 3e67

; ----------------------------------------------------------------------
; DATOS dibujo_3E6A: el decorado, 58: 24 por 16 puntos, con su mascara
;   0x3e6a..0x3ece  (100 bytes)
DATA_dibujo_3E6A:
	defb 046h,010h,0ceh,0beh,000h,000h,003h,00fh,000h,000h,000h,000h,03ch,0f0h,00ch,000h	; 3e6a  F...........<...
	defb 000h,003h,0c3h,00fh,0c2h,000h,000h,034h,00fh,02dh,069h,000h,000h,069h,01eh,05ah	; 3e7a  .......4.-i..i.Z
	defb 0d2h,008h,001h,0c3h,02dh,0a5h,0f0h,084h,001h,087h,04bh,078h,0f0h,084h,012h,00fh	; 3e8a  ....-.....Kx....
	defb 02dh,0b4h,0b4h,04ah,012h,00fh,05ah,078h,05ah,0c2h,025h,00fh,087h,0f0h,0b4h,0a5h	; 3e9a  -..J..ZxZ.%.....
	defb 025h,00fh,05ah,069h,0f0h,0e1h,012h,087h,02dh,0f0h,0f0h,0e1h,001h,0e1h,01eh,05ah	; 3eaa  %.Zi....-......Z
	defb 0f0h,0c3h,000h,01eh,0e1h,0a5h,0b4h,00ch,000h,001h,01eh,0f0h,0c3h,000h,000h,000h	; 3eba  ................
	defb 001h,00fh,00ch,000h	; 3eca

; ----------------------------------------------------------------------
; DATOS color_3ECE: Un solo color para todo el dibujo
;   0x3ece..0x3ecf  (1 bytes)
DATA_color_3ECE:
	defb 071h	; 3ece

; ----------------------------------------------------------------------
; DATOS dibujo_3ECF: el tipo 28: 16 por 8 puntos, con su mascara
;   0x3ecf..0x3ef3  (36 bytes)
DATA_dibujo_3ECF:
	defb 044h,008h,0f3h,0beh,000h,00fh,00ch,000h,003h,0f0h,0c3h,000h,034h,00fh,03ch,008h	; 3ecf  D...........4.<.
	defb 069h,00fh,05ah,084h,069h,02dh,0a5h,084h,034h,01eh,078h,084h,003h,0f0h,0f0h,008h	; 3edf  i.Z.i-..4.x.....
	defb 000h,00fh,00fh,000h	; 3eef

; ----------------------------------------------------------------------
; DATOS color_3EF3: Un solo color para todo el dibujo
;   0x3ef3..0x3ef4  (1 bytes)
DATA_color_3EF3:
	defb 071h	; 3ef3

; ----------------------------------------------------------------------
; DATOS dibujo_3EF4: el decorado, 60: 32 por 32 puntos, con su mascara
;   0x3ef4..0x3ff8  (260 bytes)
DATA_dibujo_3EF4:
	defb 048h,020h,0f8h,03fh,04bh,00fh,0a5h,0f0h,0e1h,0a5h,02dh,000h,04bh,01eh,05ah,0f0h	; 3ef4  H .?K.....-.K.Z.
	defb 0f0h,05ah,02dh,000h,04bh,00fh,0b4h,096h,069h,087h,04ah,000h,04bh,00fh,05ah,069h	; 3f04  .Z-.K...i.J.K.Zi
	defb 0f0h,04bh,04ah,000h,025h,00fh,0b4h,0d2h,03ch,087h,0a5h,000h,025h,00fh,05ah,0f0h	; 3f14  .KJ.%...<...%.Z.
	defb 0f0h,04bh,01eh,008h,012h,00fh,02dh,0f0h,078h,0a5h,01eh,008h,012h,00fh,05ah,0e1h	; 3f24  .K....-.x.....Z.
	defb 0b4h,04bh,00fh,084h,003h,087h,02dh,0f0h,03ch,0a5h,087h,084h,025h,087h,05ah,0d2h	; 3f34  .K....-.<...%.Z.
	defb 078h,05ah,04bh,04ah,034h,04bh,0a5h,0e1h,0f0h,0e1h,0a5h,04ah,025h,00fh,05ah,0f0h	; 3f44  xZKJ4K.....J%.Z.
	defb 0d2h,0f0h,04bh,04ah,04bh,00fh,0a5h,0f0h,0a5h,0e1h,087h,02dh,04bh,01eh,05ah,078h	; 3f54  ..KJK......-K.Zx
	defb 0c3h,078h,04bh,02dh,04bh,00fh,0b4h,0d2h,069h,0b4h,0a5h,02dh,04bh,01eh,078h,0a5h	; 3f64  .xK-K...i..-K.x.
	defb 0f0h,05ah,05ah,02dh,04bh,02dh,0b4h,0d2h,03ch,0b4h,0a5h,02dh,04bh,01eh,078h,0e1h	; 3f74  .ZZ-K-..<..-K.x.
	defb 096h,0b4h,04bh,02dh,04bh,02dh,0b4h,0b4h,05ah,0e1h,087h,02dh,04bh,05ah,05ah,0f0h	; 3f84  ..K-K-..Z..-KZZ.
	defb 0a5h,0f0h,04bh,04ah,04bh,02dh,03ch,0f0h,04bh,0e1h,087h,04ah,025h,01eh,05ah,0e1h	; 3f94  ..KJK-<.K..J%.Z.
	defb 096h,0d2h,04bh,084h,025h,02dh,0b4h,0d2h,03ch,0a5h,087h,084h,012h,01eh,078h,0a5h	; 3fa4  ..K.%-..<.....x.
	defb 0f0h,0f0h,01eh,008h,012h,00fh,0b4h,05ah,0e1h,0e1h,096h,008h,001h,087h,05ah,0b4h	; 3fb4  .......Z......Z.
	defb 0f0h,0d2h,01eh,008h,001h,087h,0b4h,03ch,0d2h,0e1h,096h,008h,001h,04bh,05ah,0d2h	; 3fc4  .......<.....KZ.
	defb 0f0h,0d2h,02dh,000h,003h,04bh,0a5h,0a5h,078h,0e1h,02dh,000h,012h,04bh,05ah,0e1h	; 3fd4  ..-..K..x.-..KZ.
	defb 0b4h,0c3h,05ah,008h,025h,0a5h,03ch,0b4h,0d2h,0a5h,03ch,008h,025h,00fh,05ah,0e1h	; 3fe4  ..Z.%.<...<.%.Z.
	defb 0b4h,05ah,01eh,008h	; 3ff4

; ----------------------------------------------------------------------
; DATOS colores_3FF8: Los colores de el decorado, 60, uno por caracter
;   0x3ff8..0x4008  (16 bytes)
DATA_colores_3FF8:
	defb 071h,070h,070h,071h,071h,070h,070h,071h,071h,070h,070h,071h,071h,070h,070h,071h	; 3ff8  qppqqppqqppqqppq

; ----------------------------------------------------------------------
; DATOS dibujo_4008: el decorado, 61: 56 por 16 puntos, con su mascara
;   0x4008..0x40ec  (228 bytes)
DATA_dibujo_4008:
	defb 04eh,010h,0ech,040h,04bh,00fh,0a5h,0b4h,0a5h,0a5h,0b4h,05ah,04bh,0b4h,078h,0a5h	; 4008  N..@K......ZK.x.
	defb 087h,069h,025h,01eh,05ah,05ah,05ah,01eh,01eh,0a5h,03ch,069h,0b4h,05ah,01eh,086h	; 4018  .i%.ZZZ...<i.Z..
	defb 025h,00fh,0a5h,0a5h,0a5h,087h,0b4h,04bh,05ah,0a5h,078h,0a5h,02dh,008h,012h,00fh	; 4028  %......KZ.x.-...
	defb 01eh,05ah,04bh,04bh,069h,087h,0f0h,05ah,0d2h,04bh,04ah,000h,012h,00fh,00fh,0a5h	; 4038  .ZKKi..Z.KJ.....
	defb 0a5h,0a5h,03ch,01eh,05ah,03ch,0e1h,0a5h,084h,000h,001h,087h,01eh,01eh,05ah,05ah	; 4048  ..<.Z<........ZZ
	defb 069h,096h,0e1h,0f0h,0c3h,00fh,084h,000h,000h,069h,00fh,087h,0a5h,0b4h,0f0h,04bh	; 4058  i........i.....K
	defb 0d2h,0f0h,0a5h,05ah,008h,000h,000h,016h,087h,00fh,05ah,078h,0b4h,0a5h,078h,05ah	; 4068  ...Z......Zx..xZ
	defb 0c3h,096h,008h,000h,000h,001h,069h,00fh,02dh,0b4h,0f0h,05ah,03ch,0a5h,0a5h,02dh	; 4078  ......i.-..Z<..-
	defb 000h,000h,000h,000h,016h,01eh,01eh,078h,078h,0a5h,069h,0b4h,00fh,02dh,000h,000h	; 4088  .......xx.i..-..
	defb 000h,000h,001h,087h,00fh,0b4h,0f0h,04bh,0d2h,02dh,096h,04ah,000h,000h,000h,000h	; 4098  .......K.-.J....
	defb 000h,04bh,01eh,05ah,0a5h,096h,069h,05ah,00fh,084h,000h,000h,000h,000h,000h,025h	; 40a8  .K.Z..iZ.......%
	defb 00fh,02dh,0f0h,03ch,0a5h,069h,01eh,008h,000h,000h,000h,000h,000h,012h,00fh,05ah	; 40b8  .-.<.i.........Z
	defb 069h,0b4h,04bh,0d2h,05ah,008h,000h,000h,000h,000h,000h,001h,087h,02dh,0d2h,05ah	; 40c8  i.K.Z........-.Z
	defb 0b4h,0a5h,02dh,000h,000h,000h,000h,000h,000h,001h,087h,01eh,078h,0b4h,078h,04bh	; 40d8  ..-.........x.xK
	defb 02dh,000h,000h,000h	; 40e8

; ----------------------------------------------------------------------
; DATOS colores_40EC: Los colores de el decorado, 61, uno por caracter
;   0x40ec..0x40fa  (14 bytes)
DATA_colores_40EC:
	defb 071h,070h,070h,070h,070h,070h,071h,001h,071h,070h,070h,070h,071h,001h	; 40ec  qpppppq.qpppq.

; ======================================================================
; CODIGO 0x40fa..0x452a  (1072 bytes)
; ======================================================================


apunta_su_sitio:		; Recuerda de que lista ha salido
	set 0,(iy+000h)		;40fa   ; pone la marca: sale de la lista
	ld (iy+00dh),l		;40fe   ; guarda quien lo solto, o su sitio en la lista
	ld (iy+00eh),h		;4101   ; guarda quien lo solto, byte alto
deja_en_la_lista:		; Para cuando entre en la ventana
	set 7,a		;4104   ; pone el bit 7 de A
	ld (hl),a			;4106   ; lo guarda donde apunta HL
	inc hl			;4107   ; HL al byte siguiente, para la proxima
	exx			;4108   ; cambia al otro juego de registros
	push bc			;4109   ; guarda BC: hace falta para otra cosa
	exx			;410a   ; vuelve a los de antes
	pop bc			;410b   ; BC otra vez, como en 0x4109
	ld (hl),b			;410c
	inc hl			;410d   ; HL al byte siguiente, que es el que toca
	ld (hl),c			;410e
	inc hl			;410f   ; HL al byte siguiente, para la proxima
	ex de,hl			;4110   ; HL pasa a DE, y al reves
	push ix		;4111   ; IX pasa a HL
	pop hl			;4113   ; y ya esta en HL
	ld bc,00006h		;4114   ; 6 bytes
	ldir		;4117   ; copia BC bytes de HL a DE
	ex de,hl			;4119   ; HL pasa a DE, y al reves
	ret			;411a   ; fin de deja_en_la_lista
esta_a_la_vista:		; Acarreo si cae cerca de la ventana
	ld l,(ix+009h)		;411b   ; X
	ld h,(ix+00ah)		;411e   ; X, byte alto
	ld e,(ix+007h)		;4121   ; Y
	ld d,(ix+008h)		;4124   ; Y, byte alto
	exx			;4127   ; cambia al otro juego de registros: margenes, o si no se quita
	ld b,(iy+000h)		;4128   ; margenes, o si no se quita
	ld c,(iy+001h)		;412b   ; margen a lo ancho
	exx			;412e   ; vuelve a los de antes
cae_cerca:		; Lo mismo, con esos margenes
	push de			;412f   ; guarda DE, que saldra en HL
	exx			;4130   ; cambia al otro juego de registros
	ld l,b			;4131
	ld h,000h		;4132   ; H a cero, para multiplicar solo L
	add hl,hl			;4134   ; HL x 2, y quedan 1
	add hl,hl			;4135   ; HL x 2, y ya esta
	exx			;4136   ; vuelve a los de antes: X de la ventana
	ld de,(07a48h)		;4137   ; X de la ventana
	ld bc,(07a70h)		;413b   ; ancho de la ventana, en puntos
	call entre_dos_topes		;413f   ; acarreo si cae dentro, con su margen
	pop hl			;4142   ; HL, con lo que habia en DE
	ret c			;4143   ; sale de cae_cerca si hay acarreo: acarreo si cae dentro, con su margen
	exx			;4144   ; cambia al otro juego de registros
	ld l,c			;4145
	ld h,000h		;4146   ; H a cero, para multiplicar solo L
	add hl,hl			;4148   ; x 4: acarreo si cae dentro, con su margen
	add hl,hl			;4149   ; x 4: HL, con lo que habia en DE
	exx			;414a   ; vuelve a los de antes: Y de la ventana
	ld de,(07a4ah)		;414b   ; Y de la ventana
	ld bc,(07a72h)		;414f   ; alto de la ventana, en puntos
	jp entre_dos_topes		;4153   ; acarreo si cae dentro, con su margen
sale_de_la_ventana:		; Quita la ficha y guarda donde se ha quedado
	bit 1,(ix+000h)		;4156   ; no se guarda al salir?
	jr z,sale_de_la_ventana_1		;415a   ; no: adelante, a 0x4167: HL
	set 2,(ix+000h)		;415c   ; pone la marca: hay que quitarla
	call su_sitio_en_la_lista		;4160   ; HL
	ret z			;4163   ; sale de sale_de_la_ventana si su_sitio_en_la_lista vuelve con Z
	ld (hl),000h		;4164
	ret			;4166   ; fin de sale_de_la_ventana
sale_de_la_ventana_1:
	call su_sitio_en_la_lista		;4167   ; HL
	ret z			;416a   ; sale de sale_de_la_ventana si su_sitio_en_la_lista vuelve con Z
	push hl			;416b   ; HL pasa a IY
	pop iy		;416c   ; y ya esta en IY
	set 6,(iy+000h)		;416e   ; pone el bit 6: marcas en la lista
	set 2,(ix+000h)		;4172   ; pone la marca: hay que quitarla
	bit 3,(ix+000h)		;4176   ; se queda donde estaba?
	ret nz			;417a   ; si: sale de sale_de_la_ventana
	ld a,(ix+005h)		;417b   ; tipo
	ld (iy+003h),a		;417e   ; guarda tipo
	ld a,(ix+011h)		;4181   ; lo que suelta y cuantos quedan
	ld (iy+004h),a		;4184   ; guarda lo que suelta
	ld l,(ix+007h)		;4187   ; Y
	ld h,(ix+008h)		;418a   ; Y, byte alto
	ld (iy+005h),l		;418d   ; guarda Y
	ld (iy+006h),h		;4190   ; guarda Y, byte alto
	ld l,(ix+009h)		;4193   ; X
	ld h,(ix+00ah)		;4196   ; X, byte alto
	ld (iy+007h),l		;4199   ; guarda X
	ld (iy+008h),h		;419c   ; guarda X, byte alto
	ret			;419f   ; fin de sale_de_la_ventana
suelto_marca_6:		; Le pone el bit 6 en la lista; nadie la llama
	call su_sitio_en_la_lista		;41a0   ; HL
	ret z			;41a3   ; sale de suelto_marca_6 si su_sitio_en_la_lista vuelve con Z
	set 6,(hl)		;41a4   ; pone el bit 6 de lo que hay en HL
	ret			;41a6   ; fin de suelto_marca_6
suelto_marca_5:		; Le pone el bit 5 en la lista; nadie la llama
	call su_sitio_en_la_lista		;41a7   ; HL
	ret z			;41aa   ; sale de suelto_marca_5 si su_sitio_en_la_lista vuelve con Z
	set 5,(hl)		;41ab   ; pone el bit 5 de lo que hay en HL
	ret			;41ad   ; fin de suelto_marca_5
su_sitio_en_la_lista:		; HL; Z si no tiene
	ld l,(ix+00dh)		;41ae   ; quien lo solto, o su sitio en la lista
	ld h,(ix+00eh)		;41b1   ; quien lo solto, byte alto
	bit 0,(ix+000h)		;41b4   ; sale de la lista?
	ret			;41b8   ; fin de su_sitio_en_la_lista
entre_dos_topes:		; Acarreo si cae dentro, con su margen
	ex de,hl			;41b9   ; HL pasa a DE, y al reves
	push hl			;41ba   ; guarda HL: hace falta para otra cosa
	push de			;41bb   ; guarda DE, que saldra en BC
	exx			;41bc   ; cambia al otro juego de registros
	push hl			;41bd   ; guarda HL, que saldra en DE
	exx			;41be   ; vuelve a los de antes
	pop de			;41bf   ; DE, con lo que habia en HL
	add hl,de			;41c0   ; Y de la ventana + DE
	add hl,bc			;41c1   ; Y de la ventana + alto de la ventana, en puntos
	pop bc			;41c2   ; BC, con lo que habia en DE
	sbc hl,bc		;41c3   ; Y de la ventana - BC
	pop hl			;41c5   ; HL otra vez, como en 0x41BA
	ret c			;41c6   ; sale de entre_dos_topes si hay acarreo
	jr z,entre_dos_topes_1		;41c7   ; si: adelante, a 0x41CF
	sbc hl,de		;41c9   ; HL - DE
	jr c,entre_dos_topes_1		;41cb   ; si: adelante, a 0x41CF
	sbc hl,bc		;41cd   ; HL - BC
entre_dos_topes_1:
	ccf			;41cf   ; el acarreo, del reves: ahora avisa de lo contrario
	ret			;41d0   ; sale con el acarreo del reves de entre_dos_topes
datos_del_tipo:		; IY, los ocho bytes de su tipo
	ld l,(ix+005h)		;41d1   ; tipo
datos_de_tipo_l:		; Lo mismo, del tipo L
	ld h,000h		;41d4   ; H a cero, para multiplicar solo L
	add hl,hl			;41d6   ; HL x 2, y quedan 2
	add hl,hl			;41d7   ; HL x 2, y quedan 1
	add hl,hl			;41d8   ; HL x 2, y ya esta
	ld iy,0452ah		;41d9   ; ocho bytes por tipo
	ex de,hl			;41dd   ; HL pasa a DE: ocho bytes por tipo
	add iy,de		;41de   ; IY + DE
	ld a,(iy+000h)		;41e0   ; margenes, o si no se quita
	ret			;41e3   ; fin de datos_de_tipo_l
mira_la_lista:		; Saca a los del nivel que entran en la ventana
	ld ix,(07a6ah)		;41e4   ; la lista de las que esperan
mira_la_lista_1:
	ld a,(ix+000h)		;41e8   ; marcas en la lista
	bit 7,a		;41eb   ; bit 7 de marcas en la lista?
	jr z,mira_la_lista_3		;41ed   ; no: adelante, a 0x4239
	cp 0ffh		;41ef   ; es 0xFF? (marcas en la lista)
	ret z			;41f1   ; sale de mira_la_lista si es igual
	bit 5,a		;41f2   ; bit 5 de marcas en la lista?
	jr z,mira_la_lista_2		;41f4   ; no: adelante, a 0x4205: acarreo si el de la lista cae cerca
	call a_la_vista_en_la_lista		;41f6   ; acarreo si el de la lista cae cerca
	jr nc,mira_la_lista_3		;41f9   ; no: adelante, a 0x4239
	res 5,(ix+000h)		;41fb   ; quita el bit 5: marcas en la lista
	set 6,(ix+000h)		;41ff   ; pone el bit 6: marcas en la lista
	jr mira_la_lista_3		;4203   ; adelante, a 0x4239
mira_la_lista_2:
	bit 6,a		;4205   ; bit 6 de marcas en la lista?
	jr z,mira_la_lista_3		;4207   ; no: adelante, a 0x4239
	call a_la_vista_en_la_lista		;4209   ; acarreo si el de la lista cae cerca
	jr c,mira_la_lista_3		;420c   ; si: adelante, a 0x4239
	call hueco_y_a_cero		;420e   ; una ficha libre, limpia
	jr c,mira_la_lista_3		;4211   ; si: adelante, a 0x4239
	set 0,(iy+000h)		;4213   ; pone la marca: sale de la lista
	ld a,(ix+003h)		;4217   ; tipo
	ld c,(ix+004h)		;421a   ; lo que suelta
	ld l,(ix+005h)		;421d   ; Y
	ld h,(ix+006h)		;4220   ; Y, byte alto
	ld e,(ix+007h)		;4223   ; X
	ld d,(ix+008h)		;4226   ; X, byte alto
	call pon_sus_datos		;4229   ; tipo, lo que suelta, Y y X
	push ix		;422c   ; IX pasa a HL
	pop hl			;422e   ; y ya esta en HL
	ld (iy+00dh),l		;422f   ; guarda quien lo solto, o su sitio en la lista
	ld (iy+00eh),h		;4232   ; guarda quien lo solto, byte alto
	res 6,(ix+000h)		;4235   ; quita el bit 6: marcas en la lista
mira_la_lista_3:
	ld bc,00009h		;4239   ; 9: para sumarlo
	add ix,bc		;423c   ; IX, 9 mas: a lo que sigue
	jr mira_la_lista_1		;423e   ; atras, a 0x41E8: marcas en la lista
a_la_vista_en_la_lista:		; Acarreo si el de la lista cae cerca
	exx			;4240   ; cambia al otro juego de registros: alto
	ld b,(ix+001h)		;4241   ; alto
	ld c,(ix+002h)		;4244   ; ancho
	exx			;4247   ; vuelve a los de antes: X
	ld l,(ix+007h)		;4248   ; X
	ld h,(ix+008h)		;424b   ; X, byte alto
	ld e,(ix+005h)		;424e   ; Y
	ld d,(ix+006h)		;4251   ; Y, byte alto
	jp cae_cerca		;4254   ; lo mismo, con esos margenes
hueco_y_a_cero:		; Una ficha libre, limpia
	call busca_hueco_2		;4257   ; un hueco entre las ultimas fichas
	ret c			;425a   ; sale de hueco_y_a_cero si busca_hueco_2 vuelve con C
	call tamano_a_bc		;425b   ; lo mismo, en BC
	or a			;425e   ; sin acarreo; Z si A es cero
	ret			;425f   ; fin de hueco_y_a_cero
pon_la_lista:		; Los de la lista IX, en las fichas o en la reserva
	ld de,00018h		;4260   ; lo que se multiplica: 0x0018
	call multiplica		;4263   ; HL = A x DE
	ex de,hl			;4266   ; HL pasa a DE: HL = A x DE
	ld iy,09556h		;4267   ; la ficha del heroe
	add iy,de		;426b   ; IY, 24 mas: a lo que sigue
	ld ix,(07a68h)		;426d   ; la lista de fichas que se esta poniendo
	ld hl,(07a6ah)		;4271   ; la lista de las que esperan
pon_uno_de_la_lista:		; Hasta el 0xFF
	ld a,(ix+000h)		;4274   ; tipo, o 0xFF
	cp 0ffh		;4277   ; es 0xFF? (tipo,)
	jr nz,pon_uno_de_la_lista_1		;4279   ; no: adelante, a 0x427D: A la ficha ya, o a esperar en la lista
	ld (hl),a			;427b   ; lo guarda en la lista de las que esperan
	ret			;427c   ; fin de pon_uno_de_la_lista
pon_uno_de_la_lista_1:
	push hl			;427d   ; guarda HL mientras llama a donde_ira y rellena_la_ficha
	push iy		;427e   ; guarda IY mientras llama a donde_ira
	call donde_ira		;4280   ; A la ficha ya, o a esperar en la lista
	pop iy		;4283   ; IY otra vez: tipo, vida y sitio
	push af			;4285   ; guarda A y banderas mientras llama a rellena_la_ficha
	call nc,rellena_la_ficha		;4286   ; tipo, vida y sitio
	pop af			;4289   ; A y banderas otra vez, como en 0x4285
	pop hl			;428a   ; HL otra vez, como en 0x427D
	cp 0ffh		;428b   ; es 0xFF?
	jr z,pon_uno_de_la_lista_3		;428d   ; si: adelante, a 0x429B
	bit 6,a		;428f   ; bit 6 de A?
	jr z,pon_uno_de_la_lista_2		;4291   ; no: adelante, a 0x4298: recuerda de que lista ha salido
	call deja_en_la_lista		;4293   ; para cuando entre en la ventana
	jr pon_uno_de_la_lista_3		;4296   ; adelante, a 0x429B
pon_uno_de_la_lista_2:
	call apunta_su_sitio		;4298   ; recuerda de que lista ha salido
pon_uno_de_la_lista_3:
	ld de,00006h		;429b   ; 6: para sumarlo
	add ix,de		;429e   ; IX, 6 mas: a lo que sigue
	jr pon_uno_de_la_lista		;42a0   ; hasta el 0xFF
donde_ira:		; A la ficha ya, o a esperar en la lista
	ld l,a			;42a2   ; tipo para datos_de_tipo_l
	call datos_de_tipo_l		;42a3   ; lo mismo, del tipo L
	cp 0ffh		;42a6   ; es 0xFF? (lo mismo, del tipo L)
	ret z			;42a8   ; sale de donde_ira si es igual (lo mismo, del tipo L)
	exx			;42a9   ; cambia al otro juego de registros: margen a lo ancho
	ld b,a			;42aa
	ld c,(iy+001h)		;42ab   ; margen a lo ancho
	exx			;42ae   ; vuelve a los de antes: Y donde nace
	ld e,(ix+002h)		;42af   ; Y donde nace
	ld d,(ix+003h)		;42b2   ; Y, byte alto
	ld l,(ix+004h)		;42b5   ; X donde nace
	ld h,(ix+005h)		;42b8   ; X, byte alto
	call cae_cerca		;42bb   ; lo mismo, con esos margenes
	ld a,000h		;42be
	ret nc			;42c0   ; sale de donde_ira si no hay acarreo: lo mismo, con esos margenes
	ld a,040h		;42c1
	ret			;42c3   ; fin de donde_ira
rellena_la_ficha:		; Tipo, vida y sitio
	ld de,00018h		;42c4   ; 24: para sumarlo
rellena_la_ficha_1:
	bit 7,(iy+000h)		;42c7   ; en uso?
	jr z,rellena_la_ficha_2		;42cb   ; no: adelante, a 0x42D1: tipo,
	add iy,de		;42cd   ; IY, 24 mas: a lo que sigue
	jr rellena_la_ficha_1		;42cf   ; atras, a 0x42C7: en uso
rellena_la_ficha_2:
	ld a,(ix+000h)		;42d1   ; tipo, o 0xFF
	ld c,(ix+001h)		;42d4   ; lo que suelta
	ld l,(ix+002h)		;42d7   ; Y donde nace
	ld h,(ix+003h)		;42da   ; Y, byte alto
	ld e,(ix+004h)		;42dd   ; X donde nace
	ld d,(ix+005h)		;42e0   ; X, byte alto
pon_sus_datos:		; Tipo, lo que suelta, Y y X
	ld (iy+005h),a		;42e3   ; guarda tipo
	ld (iy+011h),c		;42e6   ; guarda lo que suelta y cuantos quedan
	ld (iy+007h),l		;42e9   ; guarda Y
	ld (iy+008h),h		;42ec   ; guarda Y, byte alto
	ld (iy+009h),e		;42ef   ; guarda X
	ld (iy+00ah),d		;42f2   ; guarda X, byte alto
	set 7,(iy+000h)		;42f5   ; pone la marca: en uso
	ret			;42f9   ; fin de pon_sus_datos
anima_marcha_atras:		; A, la postura siguiente, negada
	ld c,000h		;42fa
	call anima_y_anda		;42fc   ; la postura siguiente, con lo que dura cada una
	neg		;42ff   ; A, con el signo cambiado
	neg		;4301   ; A, con el signo cambiado
	ret			;4303   ; fin de anima_marcha_atras
salta_con_curva:		; Sube por su curva y cae al suelo
	bit 3,(ix+001h)		;4304   ; ya ha empezado?
	jr nz,salta_con_curva_1		;4308   ; si: adelante, a 0x4315: su primera cuenta
	set 3,(ix+001h)		;430a   ; pone la marca: ya ha empezado
	ld (ix+00fh),c		;430e   ; guarda su primera cuenta
	ld (ix+010h),000h		;4311   ; su segunda cuenta, a cero
salta_con_curva_1:
	ld a,(ix+00fh)		;4315   ; su primera cuenta
	or a			;4318   ; su primera cuenta: es cero?
	jr z,salta_con_curva_2		;4319   ; si: adelante, a 0x4324: dos posturas mas alla si mira a la izquierda
	cp (ix+010h)		;431b   ; su segunda cuenta
	jr nz,salta_con_curva_3		;431e   ; no: adelante, a 0x4341: dos posturas mas alla si mira a la izquierda
	ld (ix+00fh),000h		;4320   ; su primera cuenta, a cero
salta_con_curva_2:
	ld c,004h		;4324   ; desde que postura: 4
	call elige_lado		;4326   ; dos posturas mas alla si mira a la izquierda
	ret nc			;4329   ; sale de salta_con_curva si elige_lado vuelve con NC
	ld a,(iy+009h)		;432a   ; lo que baja, o sube
	ld (ix+00ch),a		;432d   ; guarda velocidad en Y
	ld a,(iy+00ah)		;4330   ; lo que avanza
	call avanza_mirando		;4333   ; hacia el lado al que mira
	call mira_losetas		;4336   ; con que ha topado, en los bits altos de +1
	bit 6,(ix+001h)		;4339   ; pisa suelo?
	jr nz,salta_con_curva_6		;433d   ; si: adelante, a 0x4370: quita la marca: ya ha empezado
	or a			;433f   ; sin acarreo; Z si A es cero
	ret			;4340   ; fin de salta_con_curva
salta_con_curva_3:
	ld c,000h		;4341   ; desde que postura: 0
	call elige_lado		;4343   ; dos posturas mas alla si mira a la izquierda
	ret nc			;4346   ; sale de salta_con_curva si elige_lado vuelve con NC
	ld a,(iy+009h)		;4347   ; lo que baja, o sube
	neg		;434a   ; lo que baja, o sube, con el signo cambiado
	ld (ix+00ch),a		;434c   ; guarda velocidad en Y
	ld a,(iy+00ah)		;434f   ; lo que avanza
	call avanza_mirando		;4352   ; hacia el lado al que mira
	call mira_losetas		;4355   ; con que ha topado, en los bits altos de +1
	ld a,0a0h		;4358
	bit 2,(ix+001h)		;435a   ; mira a la izquierda?
	jr z,salta_con_curva_4		;435e   ; no: adelante, a 0x4362: marcas de lado
	ld a,090h		;4360
salta_con_curva_4:
	and (ix+001h)		;4362   ; marcas de lado
	jr z,salta_con_curva_5		;4365   ; si: adelante, a 0x436B: su segunda cuenta, uno mas
	ld (ix+00fh),000h		;4367   ; su primera cuenta, a cero
salta_con_curva_5:
	inc (ix+010h)		;436b   ; su segunda cuenta, uno mas
	or a			;436e   ; sin acarreo; Z si A es cero
	ret			;436f   ; fin de salta_con_curva
salta_con_curva_6:
	res 3,(ix+001h)		;4370   ; quita la marca: ya ha empezado
	scf			;4374   ; acarreo: salta_con_curva dice que no
	ret			;4375   ; sale con acarreo de salta_con_curva
anda_hasta_el_borde:		; Y cae si se acaba el suelo
	bit 6,(ix+001h)		;4376   ; pisa suelo?
	jr nz,anda_hasta_el_borde_1		;437a   ; si: adelante, a 0x4394: dos posturas mas alla si mira a la izquierda
	ld c,004h		;437c   ; desde que postura: 4
	call elige_lado		;437e   ; dos posturas mas alla si mira a la izquierda
	ret nc			;4381   ; sale de anda_hasta_el_borde si elige_lado vuelve con NC
	ld a,(iy+009h)		;4382   ; lo que baja, o sube
	ld (ix+00ch),a		;4385   ; guarda velocidad en Y
	ld (ix+00bh),000h		;4388   ; velocidad en X, a cero
	call suma_velocidad		;438c   ; la velocidad, a la posicion
	call mira_losetas		;438f   ; con que ha topado, en los bits altos de +1
	or a			;4392   ; sin acarreo; Z si A es cero
	ret			;4393   ; fin de anda_hasta_el_borde
anda_hasta_el_borde_1:
	ld c,000h		;4394   ; desde que postura: 0
	call elige_lado		;4396   ; dos posturas mas alla si mira a la izquierda
	ret nc			;4399   ; sale de anda_hasta_el_borde si elige_lado vuelve con NC
	dec (ix+010h)		;439a   ; su segunda cuenta, uno menos
	ld (ix+00ch),000h		;439d   ; velocidad en Y, a cero
	ld a,(iy+00ah)		;43a1   ; lo que avanza
	call avanza_mirando		;43a4   ; hacia el lado al que mira
	call mira_losetas		;43a7   ; con que ha topado, en los bits altos de +1
	ld a,(ix+001h)		;43aa   ; marcas de lado
	and 030h		;43ad   ; marcas de lado: solo los bits de 0x30
	ret z			;43af   ; sale de anda_hasta_el_borde si es cero: marcas de lado
	scf			;43b0   ; acarreo: anda_hasta_el_borde dice que no
	ret			;43b1   ; sale con acarreo de anda_hasta_el_borde
anima_quieto:		; Solo la postura
	ld c,000h		;43b2   ; desde que postura: 0
	jp elige_lado		;43b4   ; dos posturas mas alla si mira a la izquierda
mueve_por_tramos:		; Una lista de tramos: cuanto dura y hacia donde
	ld e,000h		;43b7
	jr mueve_por_tramos_animado_1		;43b9   ; adelante, a 0x43C3: su primera cuenta
mueve_por_tramos_animado:		; Lo mismo, cambiando de postura
	ld c,000h		;43bb   ; desde que postura: 0
	call elige_lado		;43bd   ; dos posturas mas alla si mira a la izquierda
	ret nc			;43c0   ; sale de mueve_por_tramos_animado si elige_lado vuelve con NC
	ld e,007h		;43c1
mueve_por_tramos_animado_1:
	ld a,(ix+00fh)		;43c3   ; su primera cuenta
	or a			;43c6   ; su primera cuenta: es cero?
	jr nz,mueve_por_tramos_animado_2		;43c7   ; no: adelante, a 0x43D0: su primera cuenta, uno menos
	ld a,(ix+010h)		;43c9   ; su segunda cuenta
	call tramo_siguiente		;43cc   ; de la lista IY
	ret c			;43cf   ; sale de mueve_por_tramos_animado si tramo_siguiente vuelve con C
mueve_por_tramos_animado_2:
	dec (ix+00fh)		;43d0   ; su primera cuenta, uno menos
	call suma_velocidad		;43d3   ; la velocidad, a la posicion
	call mira_losetas		;43d6   ; con que ha topado, en los bits altos de +1
	ld a,001h		;43d9
	or a			;43db   ; sin acarreo; Z si A es cero
	ret			;43dc   ; fin de mueve_por_tramos_animado
vuela_recto:		; Hasta que topa con algo
	ld c,000h		;43dd   ; desde que postura: 0
	call elige_lado		;43df   ; dos posturas mas alla si mira a la izquierda
	ret nc			;43e2   ; sale de vuela_recto si elige_lado vuelve con NC
	ld a,(ix+00bh)		;43e3   ; velocidad en X
	bit 7,a		;43e6   ; bit 7 de velocidad en X?
	jr z,vuela_recto_1		;43e8   ; no: adelante, a 0x43EC: hacia el lado al que mira
	neg		;43ea   ; velocidad en X, con el signo cambiado
vuela_recto_1:
	call avanza_mirando		;43ec   ; hacia el lado al que mira
	call mira_losetas		;43ef   ; con que ha topado, en los bits altos de +1
	ld a,(ix+001h)		;43f2   ; marcas de lado
	and 0f0h		;43f5   ; marcas de lado: solo los bits de 0xF0
	ret z			;43f7   ; sale de vuela_recto si es cero: marcas de lado
	scf			;43f8   ; acarreo: vuela_recto dice que no
	ret			;43f9   ; sale con acarreo de vuela_recto
avanza_mirando:		; Hacia el lado al que mira
	bit 2,(ix+001h)		;43fa   ; mira a la izquierda?
	jr z,avanza_mirando_1		;43fe   ; no: adelante, a 0x4402: velocidad en X
	neg		;4400   ; A, con el signo cambiado
avanza_mirando_1:
	ld (ix+00bh),a		;4402   ; guarda velocidad en X
	jp suma_velocidad		;4405   ; la velocidad, a la posicion
tramo_siguiente:		; De la lista IY; acarreo si se ha acabado
	push iy		;4408   ; guarda IY: hace falta para otra cosa (cada tramo son tres bytes)
	ld c,a			;440a
	add a,a			;440b   ; cada tramo son tres bytes
	add a,c			;440c
	add a,e			;440d
	ld c,a			;440e
	ld b,000h		;440f
	add iy,bc		;4411   ; IY + BC
	ld a,(iy+000h)		;4413   ; cuanto dura el tramo, o 0xFF
	cp 0ffh		;4416   ; es 0xFF? (cuanto dura el tramo,)
	jr z,tramo_siguiente_2		;4418   ; si: adelante, a 0x4438: su segunda cuenta, a cero
	ld (ix+00fh),a		;441a   ; guarda su primera cuenta
	ld a,(iy+001h)		;441d   ; velocidad en Y del tramo
	ld (ix+00ch),a		;4420   ; guarda velocidad en Y
	ld a,(iy+002h)		;4423   ; velocidad en X del tramo
	bit 2,(ix+001h)		;4426   ; mira a la izquierda?
	jr z,tramo_siguiente_1		;442a   ; no: adelante, a 0x442E: velocidad en X
	neg		;442c   ; velocidad en X del tramo, con el signo cambiado
tramo_siguiente_1:
	ld (ix+00bh),a		;442e   ; guarda velocidad en X
	inc (ix+010h)		;4431   ; su segunda cuenta, uno mas
	pop iy		;4434   ; IY otra vez, como en 0x4408
	or a			;4436   ; sin acarreo; Z si A es cero
	ret			;4437   ; fin de tramo_siguiente
tramo_siguiente_2:
	pop iy		;4438   ; saca IY, que se guardo antes de llegar aqui
	ld (ix+010h),000h		;443a   ; su segunda cuenta, a cero
	scf			;443e   ; acarreo: tramo_siguiente dice que no
	ret			;443f   ; sale con acarreo de tramo_siguiente
suelto_segun_velocidad:		; Elegiria lado por el signo de la velocidad; nadie la llama
	bit 7,(ix+00bh)		;4440   ; mira el bit 7: velocidad en X
	jr z,anima_y_anda		;4444   ; si: la postura siguiente, con lo que dura cada una
	jr elige_lado_1		;4446   ; adelante, a 0x444E: cuanto dura cada postura
elige_lado:		; Dos posturas mas alla si mira a la izquierda
	bit 2,(ix+001h)		;4448   ; mira a la izquierda?
	jr z,anima_y_anda		;444c   ; no: la postura siguiente, con lo que dura cada una
elige_lado_1:
	inc c			;444e   ; desde que postura: 0 + 1
	inc c			;444f   ; desde que postura: 0 + 1
anima_y_anda:		; La postura siguiente, con lo que dura cada una
	push iy		;4450   ; guarda IY mientras llama a mezcla_azar
	ld e,(iy+000h)		;4452   ; cuanto dura cada postura
	inc iy		;4455   ; IY al byte siguiente: cuanto dura cada postura
	ld b,000h		;4457   ; ultima postura: 0
	add iy,bc		;4459   ; IY + BC
	ld c,(iy+000h)		;445b   ; cuanto dura cada postura
	ld b,(iy+001h)		;445e   ; primera postura
	call mezcla_azar		;4461   ; la postura siguiente
	pop iy		;4464   ; IY otra vez, como en 0x4450
	ret			;4466   ; fin de anima_y_anda
suma_velocidad:		; La velocidad, a la posicion
	ld l,(ix+009h)		;4467   ; X
	ld h,(ix+00ah)		;446a   ; X, byte alto
	ld (091a8h),hl		;446d   ; guarda su X, antes de moverse
	ld l,(ix+007h)		;4470   ; Y
	ld h,(ix+008h)		;4473   ; Y, byte alto
	ld (091aah),hl		;4476   ; guarda su Y, antes de moverse
	ld c,(ix+00ch)		;4479   ; velocidad en Y
	call extiende_c		;447c   ; B, el signo de C
	add hl,bc			;447f   ; HL + BC
	ld (ix+007h),l		;4480   ; guarda Y
	ld (ix+008h),h		;4483   ; guarda Y, byte alto
	ld hl,(091a8h)		;4486   ; su X, antes de moverse
	ld c,(ix+00bh)		;4489   ; velocidad en X
	call extiende_c		;448c   ; B, el signo de C
	add hl,bc			;448f   ; HL + BC
	ld (ix+009h),l		;4490   ; guarda X
	ld (ix+00ah),h		;4493   ; guarda X, byte alto
	ret			;4496   ; fin de suma_velocidad
mueve_a_todos:		; Recorre las fichas y llama a la rutina de cada una
	ld ix,09556h		;4497   ; la ficha del heroe
mueve_uno_a_uno:		; Hasta el 0xFF del final
	ld a,(ix+000h)		;449b   ; marcas de la ficha
	cp 0ffh		;449e   ; es 0xFF? (marcas de la ficha)
	ret z			;44a0   ; sale de mueve_uno_a_uno si es igual (marcas de la ficha)
	bit 7,a		;44a1   ; en uso?
	jr z,mueve_uno_a_uno_1		;44a3   ; no: adelante, a 0x44B6
	push ix		;44a5   ; guarda IX mientras llama a mueve_a_uno
	call mueve_a_uno		;44a7   ; su rutina, y despues la de su estado
	pop ix		;44aa   ; IX otra vez: se deja a medias la vuelta por las fichas
	ld hl,091a5h		;44ac   ; se deja a medias la vuelta por las fichas
	bit 7,(hl)		;44af   ; bit 7 de se deja a medias la vuelta por las fichas?
	jr z,mueve_uno_a_uno_1		;44b1   ; no: adelante, a 0x44B6
	ld (hl),000h		;44b3   ; 0, en se deja a medias la vuelta por las fichas
	ret			;44b5   ; fin de mueve_uno_a_uno
mueve_uno_a_uno_1:
	ld de,00018h		;44b6   ; 24: para sumarlo
	add ix,de		;44b9   ; IX, 24 mas: a lo que sigue
	jr mueve_uno_a_uno		;44bb   ; hasta el 0xFF del final
suelto_solo_el_estado:		; Llamaria solo a la rutina del estado; nadie la llama
	call datos_del_tipo		;44bd   ; IY, los ocho bytes de su tipo
	inc iy		;44c0   ; IY al byte siguiente: estado
	inc iy		;44c2   ; IY al byte siguiente: estado
	ld a,(ix+002h)		;44c4   ; estado
	jp mueve_a_uno_3		;44c7   ; adelante, a 0x44FE: sus estados
mueve_a_uno:		; Su rutina, y despues la de su estado
	call datos_del_tipo		;44ca   ; IY, los ocho bytes de su tipo
	cp 0ffh		;44cd   ; es 0xFF? (IY, los ocho bytes de su tipo)
	jr z,mueve_a_uno_2		;44cf   ; si: adelante, a 0x44E5: estado
	or a			;44d1   ; A es cero?
	jr nz,mueve_a_uno_1		;44d2   ; no: adelante, a 0x44DD: acarreo si cae cerca de la ventana
	bit 6,(ix+000h)		;44d4   ; no se ve en la ventana?
	jr z,mueve_a_uno_2		;44d8   ; no: adelante, a 0x44E5: estado
	jp sale_de_la_ventana		;44da   ; quita la ficha y guarda donde se ha quedado
mueve_a_uno_1:
	call esta_a_la_vista		;44dd   ; acarreo si cae cerca de la ventana
	jr nc,mueve_a_uno_2		;44e0   ; no: adelante, a 0x44E5: estado
	jp sale_de_la_ventana		;44e2   ; quita la ficha y guarda donde se ha quedado
mueve_a_uno_2:
	ld a,(ix+002h)		;44e5   ; estado
	cp 0ffh		;44e8   ; es 0xFF? (estado)
	ret z			;44ea   ; sale de mueve_a_uno si es igual (estado)
	inc iy		;44eb   ; IY al byte siguiente: tipo
	inc iy		;44ed   ; IY al byte siguiente: tipo
	ld a,(ix+005h)		;44ef   ; tipo
	push af			;44f2   ; guarda A y banderas mientras llama a llama_a_su_rutina
	call llama_a_su_rutina		;44f3   ; salta a la de IY
	pop af			;44f6   ; A y banderas otra vez: tipo
	cp (ix+005h)		;44f7   ; tipo
	ret nz			;44fa   ; sale de mueve_a_uno si no es igual (tipo)
	ld a,(ix+002h)		;44fb   ; estado
mueve_a_uno_3:
	ld e,(iy+002h)		;44fe   ; sus estados
	ld d,(iy+003h)		;4501   ; sus estados, byte alto
	ld l,a			;4504   ; estado, a L
	ld h,000h		;4505   ; H a cero, para multiplicar solo L
	ld a,d			;4507   ; DE es cero? (sus estados, byte alto)
	or e			;4508   ; cero si los dos bytes de DE lo son
	ret z			;4509   ; sale de mueve_a_uno si es cero
	add hl,hl			;450a   ; x 2: sus estados, byte alto
	add hl,de			;450b   ; HL + DE
	ld a,(hl)			;450c   ; lee el byte que toca
	inc hl			;450d   ; HL al byte siguiente, que es el que toca
	ld h,(hl)			;450e
	ld l,a			;450f
	push iy		;4510   ; guarda IY mientras llama a salta_a_hl
	call salta_a_hl		;4512   ; si no es cero
	pop iy		;4515   ; IY otra vez, como en 0x4510
	ret			;4517   ; fin de mueve_a_uno
llama_a_su_rutina:		; Salta a la de IY
	push iy		;4518   ; guarda IY mientras llama a salta_a_hl
	ld l,(iy+000h)		;451a   ; la rutina del tipo
	ld h,(iy+001h)		;451d   ; la rutina, byte alto
	call salta_a_hl		;4520   ; si no es cero
	pop iy		;4523   ; IY otra vez, como en 0x4518
	ret			;4525   ; fin de llama_a_su_rutina
salta_a_hl:		; Si no es cero
	ld a,l			;4526
	or h			;4527
	ret z			;4528   ; sale de salta_a_hl si es cero
	jp (hl)			;4529   ; salta a donde diga HL

; ----------------------------------------------------------------------
; DATOS tipos: Ocho bytes por tipo: margenes, rutina, estados y posturas
;   0x452a..0x461a  (240 bytes)
DATA_tipos:
	defb 0ffh,0ffh,0aeh,077h,01ah,046h,06ah,046h,000h,000h,000h,000h,024h,046h,08eh,046h	; 452a  ...w.FjF....$F.F
	defb 0ffh,0ffh,008h,06eh,000h,000h,09ah,046h,0ffh,0ffh,0ffh,06ch,02ah,046h,08ah,046h	; 453a  ...n...F...l*F.F
	defb 0ffh,0ffh,0edh,06ch,000h,000h,08ch,046h,0ffh,0ffh,0a8h,06dh,000h,000h,0a0h,046h	; 454a  ...l...F...m...F
	defb 0ffh,0ffh,000h,000h,032h,046h,0ach,046h,0ffh,0ffh,022h,077h,038h,046h,0dch,046h	; 455a  ....2F.F.."w8F.F
	defb 0ffh,0ffh,0efh,076h,038h,046h,0e0h,046h,0ffh,0ffh,00ah,077h,03eh,046h,0e4h,046h	; 456a  ...v8F.F...w>F.F
	defb 020h,020h,049h,06fh,000h,000h,0bch,046h,0ffh,0ffh,0d2h,076h,040h,046h,0bch,046h	; 457a    Io...F...v@F.F
	defb 020h,020h,0d3h,06fh,000h,000h,0e6h,046h,0ffh,0ffh,000h,000h,042h,046h,0e6h,046h	; 458a    .o...F....BF.F
	defb 0ffh,0ffh,0c5h,076h,046h,046h,0cch,046h,0ffh,0ffh,0c5h,076h,04ah,046h,0eeh,046h	; 459a  ...vFF.F...vJF.F
	defb 040h,040h,081h,070h,000h,000h,01ah,046h,0ffh,0ffh,077h,076h,04eh,046h,0f6h,046h	; 45aa  @@.p...F..wvNF.F
	defb 040h,020h,041h,076h,054h,046h,0fah,046h,000h,000h,050h,077h,058h,046h,0feh,046h	; 45ba  @ AvTF.F..PwXF.F
	defb 020h,020h,0e8h,071h,000h,000h,002h,047h,0ffh,0ffh,0a1h,076h,05ch,046h,002h,047h	; 45ca    .q...G...v\F.G
	defb 020h,020h,00ch,072h,000h,000h,01ah,047h,0ffh,0ffh,092h,076h,05eh,046h,01ah,047h	; 45da    .r...G...v^F.G
	defb 020h,020h,045h,076h,060h,046h,012h,047h,010h,040h,000h,000h,064h,046h,02ah,047h	; 45ea    Ev`F.G.@..dF*G
	defb 000h,000h,050h,077h,058h,046h,02ch,047h,020h,020h,0cch,072h,000h,000h,030h,047h	; 45fa  ..PwXF,G  .r..0G
	defb 0ffh,0ffh,00dh,073h,000h,000h,032h,047h,0ffh,0ffh,0fch,06dh,000h,000h,034h,047h	; 460a  ...s..2G...m..4G

; ----------------------------------------------------------------------
; DATOS estados_0: Las rutinas de los estados del tipo 0
;   0x461a..0x4624  (10 bytes)
DATA_estados_0:
	defb 0c8h,077h,071h,078h,0c4h,078h,014h,079h,026h,079h	; 461a  .wqx.x.y&y

; ----------------------------------------------------------------------
; DATOS estados_1: Las rutinas de los estados del tipo 1
;   0x4624..0x462a  (6 bytes)
DATA_estados_1:
	defb 027h,06eh,048h,06eh,04eh,06eh	; 4624

; ----------------------------------------------------------------------
; DATOS estados_3: Las rutinas de los estados del tipo 3
;   0x462a..0x4632  (8 bytes)
DATA_estados_3:
	defb 008h,06dh,036h,06dh,063h,06dh,096h,06dh	; 462a  .m6mcm.m

; ----------------------------------------------------------------------
; DATOS estados_6: Las rutinas de los estados del tipo 6
;   0x4632..0x4638  (6 bytes)
DATA_estados_6:
	defb 083h,06eh,0e8h,06eh,0f5h,06eh	; 4632

; ----------------------------------------------------------------------
; DATOS estados_7: Las rutinas de los estados del tipo 7
;   0x4638..0x463e  (6 bytes)
DATA_estados_7:
	defb 015h,06fh,0d2h,073h,037h,06fh	; 4638

; ----------------------------------------------------------------------
; DATOS estados_9: Las rutinas de los estados del tipo 9
;   0x463e..0x4640  (2 bytes)
DATA_estados_9:
	defb 009h,06fh	; 463e

; ----------------------------------------------------------------------
; DATOS estados_11: Las rutinas de los estados del tipo 11
;   0x4640..0x4642  (2 bytes)
DATA_estados_11:
	defb 0b3h,06fh	; 4640

; ----------------------------------------------------------------------
; DATOS estados_13: Las rutinas de los estados del tipo 13
;   0x4642..0x4646  (4 bytes)
DATA_estados_13:
	defb 0f6h,06fh,017h,070h	; 4642

; ----------------------------------------------------------------------
; DATOS estados_14: Las rutinas de los estados del tipo 14
;   0x4646..0x464a  (4 bytes)
DATA_estados_14:
	defb 03ch,070h,04ah,070h	; 4646

; ----------------------------------------------------------------------
; DATOS estados_15: Las rutinas de los estados del tipo 15
;   0x464a..0x464e  (4 bytes)
DATA_estados_15:
	defb 05ah,070h,070h,070h	; 464a

; ----------------------------------------------------------------------
; DATOS estados_17: Las rutinas de los estados del tipo 17
;   0x464e..0x4654  (6 bytes)
DATA_estados_17:
	defb 0a8h,070h,0bch,070h,0deh,070h	; 464e

; ----------------------------------------------------------------------
; DATOS estados_18: Las rutinas de los estados del tipo 18
;   0x4654..0x4658  (4 bytes)
DATA_estados_18:
	defb 007h,071h,021h,071h	; 4654

; ----------------------------------------------------------------------
; DATOS estados_19: Las rutinas de los estados del tipo 19
;   0x4658..0x465c  (4 bytes)
DATA_estados_19:
	defb 0c1h,071h,0dah,071h	; 4658

; ----------------------------------------------------------------------
; DATOS estados_21: Las rutinas de los estados del tipo 21
;   0x465c..0x465e  (2 bytes)
DATA_estados_21:
	defb 005h,072h	; 465c

; ----------------------------------------------------------------------
; DATOS estados_23: Las rutinas de los estados del tipo 23
;   0x465e..0x4660  (2 bytes)
DATA_estados_23:
	defb 017h,072h	; 465e

; ----------------------------------------------------------------------
; DATOS estados_24: Las rutinas de los estados del tipo 24
;   0x4660..0x4664  (4 bytes)
DATA_estados_24:
	defb 030h,072h,053h,072h	; 4660

; ----------------------------------------------------------------------
; DATOS estados_25: Las rutinas de los estados del tipo 25
;   0x4664..0x466a  (6 bytes)
DATA_estados_25:
	defb 08bh,072h,0a2h,072h,0b2h,072h	; 4664

; ----------------------------------------------------------------------
; DATOS posturas_0: Los dibujos del tipo 0
;   0x466a..0x468a  (32 bytes)
DATA_posturas_0:
	defb 079h,01fh,0bbh,020h,0fdh,021h,0bbh,020h,079h,09fh,0bbh,0a0h,0fdh,0a1h,0bbh,0a0h	; 466a  y.. .!. y.......
	defb 0c4h,002h,085h,026h,0c4h,082h,085h,0a6h,0cch,002h,0cch,082h,0d4h,002h,0d4h,082h	; 467a  ...&............

; ----------------------------------------------------------------------
; DATOS posturas_3: Los dibujos del tipo 3
;   0x468a..0x468c  (2 bytes)
DATA_posturas_3:
	defb 003h,003h	; 468a

; ----------------------------------------------------------------------
; DATOS posturas_4: Los dibujos del tipo 4
;   0x468c..0x468e  (2 bytes)
DATA_posturas_4:
	defb 012h,003h	; 468c

; ----------------------------------------------------------------------
; DATOS posturas_1: Los dibujos del tipo 1
;   0x468e..0x469a  (12 bytes)
DATA_posturas_1:
	defb 0e9h,00fh,0e9h,08fh,08dh,010h,08dh,090h,0cfh,010h,0cfh,090h	; 468e  ............

; ----------------------------------------------------------------------
; DATOS posturas_2: Los dibujos del tipo 2
;   0x469a..0x46a0  (6 bytes)
DATA_posturas_2:
	defb 0dch,002h,0e9h,002h,0f6h,002h	; 469a

; ----------------------------------------------------------------------
; DATOS posturas_5: Los dibujos del tipo 5
;   0x46a0..0x46ac  (12 bytes)
DATA_posturas_5:
	defb 083h,003h,088h,003h,08dh,003h,088h,003h,083h,003h,042h,003h	; 46a0  ..........B.

; ----------------------------------------------------------------------
; DATOS posturas_6: Los dibujos del tipo 6
;   0x46ac..0x46bc  (16 bytes)
DATA_posturas_6:
	defb 083h,003h,088h,003h,08dh,003h,088h,003h,083h,003h,0dfh,02ah,04fh,02bh,0bfh,02bh	; 46ac  ...........*O+.+

; ----------------------------------------------------------------------
; DATOS posturas_10: Los dibujos del tipo 10
;   0x46bc..0x46cc  (16 bytes)
DATA_posturas_10:
	defb 092h,003h,09fh,003h,0ach,003h,09fh,003h,092h,083h,09fh,083h,0ach,083h,09fh,083h	; 46bc  ................

; ----------------------------------------------------------------------
; DATOS posturas_14: Los dibujos del tipo 14
;   0x46cc..0x46dc  (16 bytes)
DATA_posturas_14:
	defb 0b9h,003h,0c6h,003h,0d3h,003h,0c6h,003h,0b9h,083h,0c6h,083h,0d3h,083h,0c6h,083h	; 46cc  ................

; ----------------------------------------------------------------------
; DATOS posturas_7: Los dibujos del tipo 7
;   0x46dc..0x46e0  (4 bytes)
DATA_posturas_7:
	defb 089h,01bh,005h,01bh	; 46dc

; ----------------------------------------------------------------------
; DATOS posturas_8: Los dibujos del tipo 8
;   0x46e0..0x46e4  (4 bytes)
DATA_posturas_8:
	defb 047h,01bh,005h,01bh	; 46e0

; ----------------------------------------------------------------------
; DATOS posturas_9: Los dibujos del tipo 9
;   0x46e4..0x46e6  (2 bytes)
DATA_posturas_9:
	defb 0cbh,01bh	; 46e4

; ----------------------------------------------------------------------
; DATOS posturas_12: Los dibujos del tipo 12
;   0x46e6..0x46ee  (8 bytes)
DATA_posturas_12:
	defb 03dh,014h,0dfh,02ah,04fh,02bh,0bfh,02bh	; 46e6  =..*O+.+

; ----------------------------------------------------------------------
; DATOS posturas_15: Los dibujos del tipo 15
;   0x46ee..0x46f6  (8 bytes)
DATA_posturas_15:
	defb 029h,012h,0ebh,012h,029h,092h,0ebh,092h	; 46ee  )...)...

; ----------------------------------------------------------------------
; DATOS posturas_17: Los dibujos del tipo 17
;   0x46f6..0x46fa  (4 bytes)
DATA_posturas_17:
	defb 0e0h,003h,0e5h,003h	; 46f6

; ----------------------------------------------------------------------
; DATOS posturas_18: Los dibujos del tipo 18
;   0x46fa..0x46fe  (4 bytes)
DATA_posturas_18:
	defb 0eah,003h,0efh,003h	; 46fa

; ----------------------------------------------------------------------
; DATOS posturas_19: Los dibujos del tipo 19
;   0x46fe..0x4702  (4 bytes)
DATA_posturas_19:
	defb 0c3h,01ah,0c3h,09ah	; 46fe

; ----------------------------------------------------------------------
; DATOS posturas_20: Los dibujos del tipo 20
;   0x4702..0x4712  (16 bytes)
DATA_posturas_20:
	defb 0f4h,003h,006h,004h,018h,004h,006h,004h,0f4h,083h,006h,084h,018h,084h,006h,084h	; 4702  ................

; ----------------------------------------------------------------------
; DATOS posturas_24: Los dibujos del tipo 24
;   0x4712..0x471a  (8 bytes)
DATA_posturas_24:
	defb 02ah,004h,055h,004h,076h,004h,055h,004h	; 4712  *.U.v.U.

; ----------------------------------------------------------------------
; DATOS posturas_22: Los dibujos del tipo 22
;   0x471a..0x472a  (16 bytes)
DATA_posturas_22:
	defb 0abh,004h,0cch,004h,0e3h,004h,0cch,004h,0abh,084h,0cch,084h,0e3h,084h,0cch,084h	; 471a  ................

; ----------------------------------------------------------------------
; DATOS posturas_25: Los dibujos del tipo 25
;   0x472a..0x472c  (2 bytes)
DATA_posturas_25:
	defb 0a7h,00eh	; 472a

; ----------------------------------------------------------------------
; DATOS posturas_26: Los dibujos del tipo 26
;   0x472c..0x4730  (4 bytes)
DATA_posturas_26:
	defb 0c3h,00ch,0b5h,00dh	; 472c

; ----------------------------------------------------------------------
; DATOS posturas_27: Los dibujos del tipo 27
;   0x4730..0x4732  (2 bytes)
DATA_posturas_27:
	defb 004h,005h	; 4730

; ----------------------------------------------------------------------
; DATOS posturas_28: Los dibujos del tipo 28
;   0x4732..0x4734  (2 bytes)
DATA_posturas_28:
	defb 0cfh,03eh	; 4732

; ----------------------------------------------------------------------
; DATOS posturas_29: Los dibujos del tipo 29
;   0x4734..0x4736  (2 bytes)
DATA_posturas_29:
	defb 053h,003h	; 4734

; ----------------------------------------------------------------------
; DATOS colores_de_cada_tipo: El color de cada tipo de ficha; 0, el de la zona
;   0x4736..0x4754  (30 bytes)
DATA_colores_de_cada_tipo:
	defb 000h,000h,000h,000h,000h,000h,000h,0a0h,0a0h,0a0h,000h,000h,000h,000h,000h,000h	; 4736  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4746  ..............

; ----------------------------------------------------------------------
; DATOS teclas: Fila, tecla y mando, de tres en tres: parar, abandonar,
;   direcciones y disparo
;   0x4754..0x477c  (40 bytes)
DATA_teclas:
	defb 00dh,020h,007h,080h,010h,007h,040h,080h,007h,020h,008h,007h,020h,001h,008h,010h	; 4754  . ....@.. .. ...
	defb 020h,004h,008h,010h,004h,004h,040h,002h,002h,040h,004h,001h,080h,008h,008h,010h	; 4764   .....@..@......
	defb 008h,004h,040h,008h,002h,020h,008h,001h	; 4774  ..@.. ..

; ----------------------------------------------------------------------
; DATOS medidas: Alto y ancho de cada tipo, para los choques
;   0x477c..0x47b6  (58 bytes)
DATA_medidas:
	defb 028h,018h,010h,018h,010h,018h,000h,000h,000h,000h,000h,000h,000h,000h,010h,010h	; 477c  (...............
	defb 010h,010h,010h,010h,000h,000h,028h,018h,000h,000h,018h,010h,010h,028h,018h,030h	; 478c  ......(......(.0
	defb 018h,010h,010h,030h,018h,020h,010h,010h,000h,000h,028h,038h,000h,000h,030h,038h	; 479c  ...0. ....(8..08
	defb 030h,038h,020h,020h,018h,028h,000h,000h,018h,008h	; 47ac  08  .(....

; ----------------------------------------------------------------------
; DATOS orden_de_cada_tipo: Lo que se suma a la Y de los pies de cada tipo:
;   quien tapa a quien
;   0x47b6..0x47d4  (30 bytes)
DATA_orden_de_cada_tipo:
	defb 005h,004h,004h,000h,0ffh,000h,000h,001h,001h,001h,000h,064h,000h,0ffh,0ffh,0ffh	; 47b6  ...........d....
	defb 000h,064h,032h,064h,000h,004h,000h,004h,004h,064h,064h,0ffh,0ffh,000h	; 47c6  .d2d.....dd...

; ----------------------------------------------------------------------
; DATOS zonas: Tres bytes por zona: la lista de fichas y un dato que nadie
;   mira
;   0x47d4..0x47e3  (15 bytes)
DATA_zonas:
	defb 003h,048h,000h,03ah,048h,001h,065h,048h,000h,090h,048h,001h,0c1h,048h,000h	; 47d4  .H.:H.eH..H..H.

; ----------------------------------------------------------------------
; DATOS quien_lleva_los_objetos: Las seis fichas que sueltan un objeto de los
;   seis
;   0x47e3..0x47ef  (12 bytes)
DATA_quien_lleva_los_objetos:
	defb 027h,048h,058h,048h,07dh,048h,0a8h,048h,0c7h,048h,0f7h,048h	; 47e3  'HXH}H.H.H.H

; ----------------------------------------------------------------------
; DATOS fichas_47EF: 1 fichas: tipo, lo que suelta y cuantos salen, Y y X
;   0x47ef..0x47f6  (7 bytes)
DATA_fichas_47EF:
	defb 000h,000h,068h,000h,010h,000h,0ffh	; 47ef

; ----------------------------------------------------------------------
; DATOS fichas_47F6: 2 fichas: tipo, lo que suelta y cuantos salen, Y y X
;   0x47f6..0x4803  (13 bytes)
DATA_fichas_47F6:
	defb 003h,000h,0cch,000h,074h,000h,004h,000h,0ech,000h,084h,001h,0ffh	; 47f6  ....t........

; ----------------------------------------------------------------------
; DATOS fichas_4803: 9 fichas: tipo, lo que suelta y cuantos salen, Y y X
;   0x4803..0x483a  (55 bytes)
DATA_fichas_4803:
	defb 00ch,004h,008h,000h,0b0h,000h,00ch,004h,008h,000h,0d8h,001h,00ch,006h,008h,000h	; 4803  ................
	defb 038h,003h,010h,006h,080h,000h,090h,001h,00ah,008h,068h,000h,0c0h,002h,00ah,061h	; 4813  8.........h....a
	defb 068h,000h,0e8h,003h,00ah,074h,068h,000h,0e8h,003h,012h,04ah,0a0h,000h,028h,005h	; 4823  h....th....J..(.
	defb 019h,000h,0b0h,000h,030h,005h,0ffh	; 4833

; ----------------------------------------------------------------------
; DATOS fichas_483A: 7 fichas: tipo, lo que suelta y cuantos salen, Y y X
;   0x483a..0x4865  (43 bytes)
DATA_fichas_483A:
	defb 00ch,004h,008h,000h,098h,005h,014h,004h,068h,000h,068h,006h,00ah,061h,068h,000h	; 483a  ........h.h..ah.
	defb 018h,007h,00ah,003h,068h,000h,018h,007h,00ch,004h,008h,000h,040h,007h,014h,071h	; 484a  ....h.......@..q
	defb 030h,000h,0f0h,007h,012h,04ch,0a0h,000h,0c8h,008h,0ffh	; 485a  0....L.....

; ----------------------------------------------------------------------
; DATOS fichas_4865: 7 fichas: tipo, lo que suelta y cuantos salen, Y y X
;   0x4865..0x4890  (43 bytes)
DATA_fichas_4865:
	defb 00ch,004h,008h,000h,010h,009h,014h,004h,068h,000h,0f0h,009h,00ch,006h,008h,000h	; 4865  ........h.......
	defb 0c0h,00ah,016h,064h,060h,000h,0a0h,00ah,014h,074h,068h,000h,010h,00bh,012h,04ch	; 4875  ...d`....th....L
	defb 0a0h,000h,048h,00ch,019h,000h,0b0h,000h,048h,00ch,0ffh	; 4885  ..H.....H..

; ----------------------------------------------------------------------
; DATOS fichas_4890: 8 fichas: tipo, lo que suelta y cuantos salen, Y y X
;   0x4890..0x48c1  (49 bytes)
DATA_fichas_4890:
	defb 00ch,004h,008h,000h,0d8h,00ch,014h,006h,068h,000h,0a8h,00dh,00ch,006h,008h,000h	; 4890  ........h.......
	defb 088h,00dh,016h,064h,060h,000h,060h,00eh,014h,071h,030h,000h,040h,00fh,012h,04ch	; 48a0  ...d`.`..q0.@..L
	defb 0a0h,000h,030h,010h,019h,000h,0b0h,000h,0e8h,00fh,019h,000h,0f0h,000h,070h,010h	; 48b0  ..0...........p.
	defb 0ffh	; 48c0

; ----------------------------------------------------------------------
; DATOS fichas_48C1: 10 fichas: tipo, lo que suelta y cuantos salen, Y y X
;   0x48c1..0x48fe  (61 bytes)
DATA_fichas_48C1:
	defb 00ch,005h,008h,000h,0f8h,010h,014h,073h,068h,000h,0a8h,011h,016h,064h,060h,000h	; 48c1  .......sh....d`.
	defb 030h,012h,00ch,006h,008h,000h,0c8h,012h,012h,04ch,0a0h,000h,060h,013h,019h,000h	; 48d1  0........L..`...
	defb 0b0h,000h,060h,013h,00ch,006h,008h,000h,0c0h,013h,016h,051h,060h,000h,050h,014h	; 48e1  ..`........Q`.P.
	defb 01bh,000h,058h,000h,080h,014h,018h,07fh,060h,000h,060h,014h,0ffh	; 48f1  ..X.....`.`..

; ----------------------------------------------------------------------
; DATOS pasos_anda: Cuanto dura cada postura, y de cual a cual, mirando a cada
;   lado
;   0x48fe..0x4909  (11 bytes)
DATA_pasos_anda:
	defb 000h,000h,003h,004h,007h,009h,009h,00bh,00bh,010h,008h	; 48fe  ...........

; ----------------------------------------------------------------------
; DATOS pasos_heroe_agachado: Cuanto dura cada postura, y de cual a cual,
;   mirando a cada lado
;   0x4909..0x490a  (1 bytes)
DATA_pasos_heroe_agachado:
	defb 000h	; 4909

; ----------------------------------------------------------------------
; DATOS curva_de_salto: Lo que sube el heroe
;   0x490a..0x490c  (2 bytes)
DATA_curva_de_salto:
	defb 008h,008h	; 490a

; ----------------------------------------------------------------------
; DATOS curva_de_salto_2: Lo que sube el heroe corriendo
;   0x490c..0x490e  (2 bytes)
DATA_curva_de_salto_2:
	defb 00ah,00ah	; 490c

; ----------------------------------------------------------------------
; DATOS curva_de_salto_3: Las posturas del salto y lo que avanza
;   0x490e..0x4918  (10 bytes)
DATA_curva_de_salto_3:
	defb 000h,009h,009h,00bh,00bh,009h,009h,00bh,00bh,010h	; 490e  ..........

; ----------------------------------------------------------------------
; DATOS empujon: Lo que dura el empujon de un golpe
;   0x4918..0x4919  (1 bytes)
DATA_empujon:
	defb 010h	; 4918

; ----------------------------------------------------------------------
; DATOS pasos_dispara_de_pie: Cuanto dura cada postura, y de cual a cual,
;   mirando a cada lado
;   0x4919..0x491e  (5 bytes)
DATA_pasos_dispara_de_pie:
	defb 000h,00ch,00ch,00dh,00dh	; 4919

; ----------------------------------------------------------------------
; DATOS pasos_heroe_agachado_2: Cuanto dura cada postura, y de cual a cual,
;   mirando a cada lado
;   0x491e..0x4923  (5 bytes)
DATA_pasos_heroe_agachado_2:
	defb 000h,00eh,00eh,00fh,00fh	; 491e

; ----------------------------------------------------------------------
; DATOS suelta_pon_el_arma: Lo que suelta: Y, X, velocidad en Y y en X, tipo y
;   postura
;   0x4923..0x4929  (6 bytes)
DATA_suelta_pon_el_arma:
	defb 008h,00ch,0fch,014h,001h,000h	; 4923

; ----------------------------------------------------------------------
; DATOS suelta_pon_el_arma_2: Lo que suelta: Y, X, velocidad en Y y en X, tipo
;   y postura
;   0x4929..0x492f  (6 bytes)
DATA_suelta_pon_el_arma_2:
	defb 008h,0f8h,0fch,0ech,001h,000h	; 4929

; ----------------------------------------------------------------------
; DATOS pasos_arma_recta: Cuanto dura cada postura, y de cual a cual, mirando
;   a cada lado
;   0x492f..0x4934  (5 bytes)
DATA_pasos_arma_recta:
	defb 000h,000h,000h,001h,001h	; 492f

; ----------------------------------------------------------------------
; DATOS pasos_arma_por_arriba: Cuanto dura cada postura, y de cual a cual,
;   mirando a cada lado
;   0x4934..0x4939  (5 bytes)
DATA_pasos_arma_por_arriba:
	defb 000h,002h,002h,003h,003h	; 4934

; ----------------------------------------------------------------------
; DATOS pasos_arma_por_abajo: Cuanto dura cada postura, y de cual a cual,
;   mirando a cada lado
;   0x4939..0x493e  (5 bytes)
DATA_pasos_arma_por_abajo:
	defb 000h,004h,004h,005h,005h	; 4939

; ----------------------------------------------------------------------
; DATOS tramos_letrero_press_fire: Tramos: cuantas imagenes, velocidad en Y y
;   en X
;   0x493e..0x4942  (4 bytes)
DATA_tramos_letrero_press_fire:
	defb 028h,000h,0f8h,0ffh	; 493e

; ----------------------------------------------------------------------
; DATOS pasos_el_final_del_heroe: Cuanto dura cada postura, y de cual a cual,
;   mirando a cada lado
;   0x4942..0x4947  (5 bytes)
DATA_pasos_el_final_del_heroe:
	defb 000h,000h,004h,000h,004h	; 4942

; ----------------------------------------------------------------------
; DATOS pasos_nube_sin_nada: Cuanto dura cada postura, y de cual a cual,
;   mirando a cada lado
;   0x4947..0x494a  (3 bytes)
DATA_pasos_nube_sin_nada:
	defb 000h,005h,007h	; 4947

; ----------------------------------------------------------------------
; DATOS tramos_nube_que_sube: Tramos: cuantas imagenes, velocidad en Y y en X
;   0x494a..0x494e  (4 bytes)
DATA_tramos_nube_que_sube:
	defb 014h,0e8h,0e8h,0ffh	; 494a

; ----------------------------------------------------------------------
; DATOS suelta_bomba_estalla: Lo que suelta: Y, X, velocidad en Y y en X, tipo
;   y postura
;   0x494e..0x4954  (6 bytes)
DATA_suelta_bomba_estalla:
	defb 000h,000h,000h,000h,00bh,000h	; 494e

; ----------------------------------------------------------------------
; DATOS pasos_dinosaurio: Cuanto dura cada postura, y de cual a cual, mirando
;   a cada lado
;   0x4954..0x495f  (11 bytes)
DATA_pasos_dinosaurio:
	defb 000h,004h,007h,000h,003h,004h,007h,000h,003h,008h,008h	; 4954  ...........

; ----------------------------------------------------------------------
; DATOS suelta_bombas: Lo que suelta: Y, X, velocidad en Y y en X, tipo y
;   postura
;   0x495f..0x4965  (6 bytes)
DATA_suelta_bombas:
	defb 000h,000h,004h,000h,00dh,000h	; 495f

; ----------------------------------------------------------------------
; DATOS pasos_bomba_estalla: Cuanto dura cada postura, y de cual a cual,
;   mirando a cada lado
;   0x4965..0x4968  (3 bytes)
DATA_pasos_bomba_estalla:
	defb 000h,001h,003h	; 4965

; ----------------------------------------------------------------------
; DATOS pasos_martillo_apunta: Cuanto dura cada postura, y de cual a cual,
;   mirando a cada lado
;   0x4968..0x497c  (20 bytes)
DATA_pasos_martillo_apunta:
	defb 000h,004h,007h,000h,003h,000h,000h,004h,0f8h,008h,004h,008h,008h,004h,0f8h,008h	; 4968  ................
	defb 004h,0f8h,000h,0ffh	; 4978

; ----------------------------------------------------------------------
; DATOS pasos_saltamontes_salta: Cuanto dura cada postura, y de cual a cual,
;   mirando a cada lado
;   0x497c..0x4987  (11 bytes)
DATA_pasos_saltamontes_salta:
	defb 000h,003h,003h,001h,001h,003h,003h,001h,001h,008h,008h	; 497c  ...........

; ----------------------------------------------------------------------
; DATOS pasos_saltamontes_espera: Cuanto dura cada postura, y de cual a cual,
;   mirando a cada lado
;   0x4987..0x498c  (5 bytes)
DATA_pasos_saltamontes_espera:
	defb 000h,002h,002h,000h,000h	; 4987

; ----------------------------------------------------------------------
; DATOS tramos_dragon_entra: Tramos: cuantas imagenes, velocidad en Y y en X
;   0x498c..0x4996  (10 bytes)
DATA_tramos_dragon_entra:
	defb 028h,008h,008h,008h,004h,008h,004h,000h,000h,0ffh	; 498c  (.........

; ----------------------------------------------------------------------
; DATOS tramos_dragon_baila: Tramos: cuantas imagenes, velocidad en Y y en X
;   0x4996..0x49af  (25 bytes)
DATA_tramos_dragon_baila:
	defb 008h,0fch,000h,002h,000h,000h,00ch,0ffh,0f8h,03ch,000h,000h,00ch,001h,008h,012h	; 4996  .........<......
	defb 004h,000h,008h,004h,000h,004h,000h,000h,0ffh	; 49a6  .........

; ----------------------------------------------------------------------
; DATOS tramos_dragon_espera: Tramos: cuantas imagenes, velocidad en Y y en X
;   0x49af..0x49e0  (49 bytes)
DATA_tramos_dragon_espera:
	defb 008h,004h,008h,008h,0fch,0f8h,008h,004h,0f8h,008h,0fch,008h,008h,008h,00ch,008h	; 49af  ................
	defb 0f8h,0f4h,008h,008h,0f4h,008h,0f8h,00ch,008h,00ch,010h,008h,0f4h,0f0h,008h,00ch	; 49bf  ................
	defb 0f0h,008h,0f4h,010h,008h,008h,00ch,008h,0f8h,0f4h,008h,008h,0f4h,008h,0f8h,00ch	; 49cf  ................
	defb 0ffh	; 49df

; ----------------------------------------------------------------------
; DATOS tramos_dragon_espera_2: Tramos: cuantas imagenes, velocidad en Y y en
;   X
;   0x49e0..0x49e7  (7 bytes)
DATA_tramos_dragon_espera_2:
	defb 008h,0fch,000h,00ah,0fch,000h,0ffh	; 49e0

; ----------------------------------------------------------------------
; DATOS cadena_dragon_entra: De que cuelga: cuantas piezas, y a que parte del
;   camino va cada una
;   0x49e7..0x49f6  (15 bytes)
DATA_cadena_dragon_entra:
	defb 007h,020h,040h,0a0h,040h,0c0h,000h,0a0h,0c0h,020h,0c0h,040h,000h,000h,000h	; 49e7  . @.@.... .@...

; ----------------------------------------------------------------------
; DATOS tramos_dragon_su_curva: Tramos: cuantas imagenes, velocidad en Y y en
;   X
;   0x49f6..0x4a05  (15 bytes)
DATA_tramos_dragon_su_curva:
	defb 007h,040h,0c0h,02ah,0a0h,015h,090h,095h,090h,0aah,0a0h,0c0h,0c0h,000h,000h	; 49f6  .@.*...........

; ----------------------------------------------------------------------
; DATOS cadena_muere_el_heroe: De que cuelga: cuantas piezas, y a que parte
;   del camino va cada una
;   0x4a05..0x4a18  (19 bytes)
DATA_cadena_muere_el_heroe:
	defb 008h,020h,008h,020h,038h,0c0h,038h,0a0h,040h,000h,040h,0c0h,008h,0a0h,000h,000h	; 4a05  . . 8.8.@.@.....
	defb 000h,000h,000h	; 4a15

; ----------------------------------------------------------------------
; DATOS cadena_revienta_todo: De que cuelga: cuantas piezas, y a que parte del
;   camino va cada una
;   0x4a18..0x4a23  (11 bytes)
DATA_cadena_revienta_todo:
	defb 004h,040h,02dh,095h,02fh,035h,010h,0aah,012h,01ch,040h	; 4a18  .@-./5....@

; ----------------------------------------------------------------------
; DATOS cadena_humo_que_sube: De que cuelga: cuantas piezas, y a que parte del
;   camino va cada una
;   0x4a23..0x4a30  (13 bytes)
DATA_cadena_humo_que_sube:
	defb 005h,040h,02dh,095h,02fh,035h,010h,0aah,012h,000h,000h,01ch,040h	; 4a23  .@-./5......@

; ----------------------------------------------------------------------
; DATOS suelta_rama_que_tira: Lo que suelta: Y, X, velocidad en Y y en X, tipo
;   y postura
;   0x4a30..0x4a36  (6 bytes)
DATA_suelta_rama_que_tira:
	defb 000h,000h,000h,000h,011h,000h	; 4a30

; ----------------------------------------------------------------------
; DATOS cadena_planta_sale: De que cuelga: cuantas piezas, y a que parte del
;   camino va cada una
;   0x4a36..0x4a49  (19 bytes)
DATA_cadena_planta_sale:
	defb 008h,030h,015h,02bh,004h,021h,004h,01dh,01ah,014h,023h,00dh,01ch,00ah,009h,000h	; 4a36  .0.+.!....#.....
	defb 000h,040h,040h	; 4a46

; ----------------------------------------------------------------------
; DATOS pasos_volador_persigue: Cuanto dura cada postura, y de cual a cual,
;   mirando a cada lado
;   0x4a49..0x4a4c  (3 bytes)
DATA_pasos_volador_persigue:
	defb 000h,000h,001h	; 4a49

; ----------------------------------------------------------------------
; DATOS cadena_volador_aparece: De que cuelga: cuantas piezas, y a que parte
;   del camino va cada una
;   0x4a4c..0x4a63  (23 bytes)
DATA_cadena_volador_aparece:
	defb 00ah,01ah,040h,00ah,03dh,082h,036h,005h,02dh,00ch,024h,006h,01ch,086h,016h,08dh	; 4a4c  ..@.=.6.-.$.....
	defb 00fh,08ah,009h,000h,000h,03ah,03ch	; 4a5c

; ----------------------------------------------------------------------
; DATOS suelta_volador_tira: Lo que suelta: Y, X, velocidad en Y y en X, tipo
;   y postura
;   0x4a63..0x4a69  (6 bytes)
DATA_suelta_volador_tira:
	defb 008h,000h,008h,008h,013h,000h	; 4a63

; ----------------------------------------------------------------------
; DATOS pasos_bola_rebota: Cuanto dura cada postura, y de cual a cual, mirando
;   a cada lado
;   0x4a69..0x4a6e  (5 bytes)
DATA_pasos_bola_rebota:
	defb 000h,000h,001h,000h,001h	; 4a69

; ----------------------------------------------------------------------
; DATOS tramos_bola_rebota: Tramos: cuantas imagenes, velocidad en Y y en X
;   0x4a6e..0x4a75  (7 bytes)
DATA_tramos_bola_rebota:
	defb 005h,0f0h,010h,005h,010h,010h,0ffh	; 4a6e

; ----------------------------------------------------------------------
; DATOS suelta_un_topo: Lo que suelta: Y, X, velocidad en Y y en X, tipo y
;   postura
;   0x4a75..0x4a7b  (6 bytes)
DATA_suelta_un_topo:
	defb 000h,000h,000h,000h,015h,000h	; 4a75

; ----------------------------------------------------------------------
; DATOS pasos_bicho: Cuanto dura cada postura, y de cual a cual, mirando a
;   cada lado
;   0x4a7b..0x4a86  (11 bytes)
DATA_pasos_bicho:
	defb 000h,004h,007h,000h,003h,004h,007h,000h,003h,008h,00ch	; 4a7b  ...........

; ----------------------------------------------------------------------
; DATOS suelta_un_bicho: Lo que suelta: Y, X, velocidad en Y y en X, tipo y
;   postura
;   0x4a86..0x4a8c  (6 bytes)
DATA_suelta_un_bicho:
	defb 000h,000h,000h,000h,017h,000h	; 4a86

; ----------------------------------------------------------------------
; DATOS cadena_jefe_aparece: De que cuelga: cuantas piezas, y a que parte del
;   camino va cada una
;   0x4a8c..0x4a9f  (19 bytes)
DATA_cadena_jefe_aparece:
	defb 008h,02ah,00bh,023h,012h,01dh,02dh,016h,040h,010h,040h,008h,034h,002h,01eh,000h	; 4a8c  .*.#..-.@.@.4...
	defb 000h,040h,01eh	; 4a9c

; ----------------------------------------------------------------------
; DATOS pasos_jefe_anda: Cuanto dura cada postura, y de cual a cual, mirando a
;   cada lado
;   0x4a9f..0x4aaa  (11 bytes)
DATA_pasos_jefe_anda:
	defb 000h,000h,003h,000h,003h,000h,003h,000h,003h,008h,00ch	; 4a9f  ...........

; ----------------------------------------------------------------------
; DATOS suelta_jefe_anda: Lo que suelta: Y, X, velocidad en Y y en X, tipo y
;   postura
;   0x4aaa..0x4ab0  (6 bytes)
DATA_suelta_jefe_anda:
	defb 0f0h,000h,008h,008h,01ah,000h	; 4aaa

; ----------------------------------------------------------------------
; DATOS tramos_estalactita_se_mueve: Tramos: cuantas imagenes, velocidad en Y
;   y en X
;   0x4ab0..0x4ab7  (7 bytes)
DATA_tramos_estalactita_se_mueve:
	defb 008h,0f8h,000h,008h,008h,000h,0ffh	; 4ab0

; ----------------------------------------------------------------------
; DATOS cadena_gota_de_la_cueva: De que cuelga: cuantas piezas, y a que parte
;   del camino va cada una
;   0x4ab7..0x4ac4  (13 bytes)
DATA_cadena_gota_de_la_cueva:
	defb 005h,013h,015h,040h,01ch,032h,040h,040h,000h,000h,000h,01bh,031h	; 4ab7  ...@.2@@....1

; ----------------------------------------------------------------------
; DATOS suelta_gota_de_la_cueva: Lo que suelta: Y, X, velocidad en Y y en X,
;   tipo y postura
;   0x4ac4..0x4aca  (6 bytes)
DATA_suelta_gota_de_la_cueva:
	defb 0c0h,028h,010h,000h,01ch,000h	; 4ac4

; ----------------------------------------------------------------------
; DATOS capas: Las dos del decorado
;   0x4aca..0x4ace  (4 bytes)
DATA_capas:
	defb 091h,060h,01ah,066h	; 4aca

; ----------------------------------------------------------------------
; DATOS dibujos: Los del decorado
;   0x4ace..0x4b4a  (124 bytes)
DATA_dibujos:
	defb 091h,02ch,001h,02dh,026h,02dh,096h,02dh,0bbh,02dh,020h,02eh,055h,02eh,08ah,02eh	; 4ace  .,.-&-.-.- .U...
	defb 0c4h,02eh,029h,02fh,08eh,02fh,0f3h,02fh,087h,030h,09ch,030h,0fah,030h,01fh,031h	; 4ade  ..)/././.0.0.0.1
	defb 044h,031h,069h,031h,08eh,031h,0a3h,031h,0d8h,031h,048h,032h,08dh,032h,0bah,032h	; 4aee  D1i1.1.1.1H2.2.2
	defb 0dfh,032h,0f4h,032h,059h,033h,076h,033h,0abh,033h,0e0h,033h,0f5h,033h,05ah,034h	; 4afe  .2.2Y3v3.3.3.3Z4
	defb 08fh,034h,0d4h,034h,068h,035h,07ah,036h,0bdh,036h,002h,037h,027h,037h,0ech,037h	; 4b0e  .4.4h5z6.6.7'7.7
	defb 009h,038h,055h,038h,0b3h,038h,0e8h,038h,01dh,039h,02ah,039h,037h,039h,04ch,039h	; 4b1e  .8U8.8.8.9*979L9
	defb 061h,039h,086h,039h,09ah,03ah,076h,03bh,052h,03ch,08ch,03ch,0d1h,03ch,029h,03eh	; 4b2e  a9.9.:v;R<.<.<)>
	defb 03eh,03eh,04bh,03eh,06ah,03eh,0cfh,03eh,0f4h,03eh,008h,040h	; 4b3e  >>K>j>.>.>.@

; ----------------------------------------------------------------------
; DATOS trozo_4B4A: El dibujo 9, en X 4296 y linea 32, repetido
;   0x4b4a..0x4b50  (6 bytes)
DATA_trozo_4B4A:
	defb 009h,0c8h,090h,004h,003h,014h	; 4b4a

; ----------------------------------------------------------------------
; DATOS trozo_4B50: El dibujo 10, en X 4400 y linea 96
;   0x4b50..0x4b54  (4 bytes)
DATA_trozo_4B50:
	defb 00ah,030h,011h,00ch	; 4b50

; ----------------------------------------------------------------------
; DATOS trozo_4B54: El dibujo 9, en X 1328 y linea 32, repetido
;   0x4b54..0x4b5a  (6 bytes)
DATA_trozo_4B54:
	defb 009h,030h,085h,004h,003h,014h	; 4b54

; ----------------------------------------------------------------------
; DATOS trozo_4B5A: El dibujo 11, en X 3976 y linea 136, repetido
;   0x4b5a..0x4b60  (6 bytes)
DATA_trozo_4B5A:
	defb 00bh,088h,08fh,011h,004h,008h	; 4b5a

; ----------------------------------------------------------------------
; DATOS trozo_4B60: El dibujo 9, en X 4064 y linea 8, repetido
;   0x4b60..0x4b66  (6 bytes)
DATA_trozo_4B60:
	defb 009h,0e0h,08fh,001h,003h,018h	; 4b60

; ----------------------------------------------------------------------
; DATOS trozo_4B66: El dibujo 9, en X 3240 y linea 32, repetido
;   0x4b66..0x4b6c  (6 bytes)
DATA_trozo_4B66:
	defb 009h,0a8h,08ch,004h,003h,014h	; 4b66

; ----------------------------------------------------------------------
; DATOS trozo_4B6C: El dibujo 11, en X 3208 y linea 32, repetido
;   0x4b6c..0x4b72  (6 bytes)
DATA_trozo_4B6C:
	defb 00bh,088h,08ch,004h,004h,014h	; 4b6c

; ----------------------------------------------------------------------
; DATOS trozo_4B72: El dibujo 11, en X 2120 y linea 136, repetido
;   0x4b72..0x4b78  (6 bytes)
DATA_trozo_4B72:
	defb 00bh,048h,088h,011h,004h,008h	; 4b72

; ----------------------------------------------------------------------
; DATOS trozo_4B78: El dibujo 11, en X 2320 y linea 32, repetido
;   0x4b78..0x4b7e  (6 bytes)
DATA_trozo_4B78:
	defb 00bh,010h,089h,004h,004h,00ch	; 4b78

; ----------------------------------------------------------------------
; DATOS trozo_4B7E: El dibujo 11, en X 2176 y linea 8, repetido
;   0x4b7e..0x4b84  (6 bytes)
DATA_trozo_4B7E:
	defb 00bh,080h,088h,001h,004h,008h	; 4b7e

; ----------------------------------------------------------------------
; DATOS trozo_4B84: El dibujo 9, en X 2208 y linea 8, repetido
;   0x4b84..0x4b8a  (6 bytes)
DATA_trozo_4B84:
	defb 009h,0a0h,088h,001h,003h,018h	; 4b84

; ----------------------------------------------------------------------
; DATOS trozo_4B8A: El dibujo 35, en X 456 y linea 48
;   0x4b8a..0x4b8e  (4 bytes)
DATA_trozo_4B8A:
	defb 023h,0c8h,001h,006h	; 4b8a

; ----------------------------------------------------------------------
; DATOS trozo_4B8E: El dibujo 36, en X 464 y linea 48
;   0x4b8e..0x4b92  (4 bytes)
DATA_trozo_4B8E:
	defb 024h,0d0h,001h,006h	; 4b8e

; ----------------------------------------------------------------------
; DATOS trozo_4B92: El dibujo 0, en X 0 y linea 32
;   0x4b92..0x4b96  (4 bytes)
DATA_trozo_4B92:
	defb 000h,000h,000h,004h	; 4b92

; ----------------------------------------------------------------------
; DATOS trozo_4B96: El dibujo 1, en X 16 y linea 56, repetido
;   0x4b96..0x4b9c  (6 bytes)
DATA_trozo_4B96:
	defb 001h,010h,080h,007h,002h,006h	; 4b96

; ----------------------------------------------------------------------
; DATOS trozo_4B9C: El dibujo 4, en X 0 y linea 104
;   0x4b9c..0x4ba0  (4 bytes)
DATA_trozo_4B9C:
	defb 004h,000h,000h,00dh	; 4b9c

; ----------------------------------------------------------------------
; DATOS trozo_4BA0: El dibujo 6, en X 32 y linea 104
;   0x4ba0..0x4ba4  (4 bytes)
DATA_trozo_4BA0:
	defb 006h,020h,000h,00dh	; 4ba0

; ----------------------------------------------------------------------
; DATOS trozo_4BA4: El dibujo 5, en X 48 y linea 104
;   0x4ba4..0x4ba8  (4 bytes)
DATA_trozo_4BA4:
	defb 005h,030h,000h,00dh	; 4ba4

; ----------------------------------------------------------------------
; DATOS trozo_4BA8: El dibujo 3, en X 48 y linea 56, repetido
;   0x4ba8..0x4bae  (6 bytes)
DATA_trozo_4BA8:
	defb 003h,030h,080h,007h,002h,006h	; 4ba8

; ----------------------------------------------------------------------
; DATOS trozo_4BAE: El dibujo 2, en X 56 y linea 32
;   0x4bae..0x4bb2  (4 bytes)
DATA_trozo_4BAE:
	defb 002h,038h,000h,004h	; 4bae

; ----------------------------------------------------------------------
; DATOS trozo_4BB2: El dibujo 7, en X 64 y linea 104
;   0x4bb2..0x4bb6  (4 bytes)
DATA_trozo_4BB2:
	defb 007h,040h,000h,00dh	; 4bb2

; ----------------------------------------------------------------------
; DATOS trozo_4BB6: El dibujo 4, en X 240 y linea 104
;   0x4bb6..0x4bba  (4 bytes)
DATA_trozo_4BB6:
	defb 004h,0f0h,000h,00dh	; 4bb6

; ----------------------------------------------------------------------
; DATOS trozo_4BBA: El dibujo 1, en X 256 y linea 40, repetido
;   0x4bba..0x4bc0  (6 bytes)
DATA_trozo_4BBA:
	defb 001h,000h,081h,005h,002h,008h	; 4bba

; ----------------------------------------------------------------------
; DATOS trozo_4BC0: El dibujo 3, en X 304 y linea 56, repetido
;   0x4bc0..0x4bc6  (6 bytes)
DATA_trozo_4BC0:
	defb 003h,030h,081h,007h,002h,006h	; 4bc0

; ----------------------------------------------------------------------
; DATOS trozo_4BC6: El dibujo 6, en X 272 y linea 104, repetido
;   0x4bc6..0x4bcc  (6 bytes)
DATA_trozo_4BC6:
	defb 006h,010h,081h,00dh,004h,003h	; 4bc6

; ----------------------------------------------------------------------
; DATOS trozo_4BCC: El dibujo 5, en X 304 y linea 104
;   0x4bcc..0x4bd0  (4 bytes)
DATA_trozo_4BCC:
	defb 005h,030h,001h,00dh	; 4bcc

; ----------------------------------------------------------------------
; DATOS trozo_4BD0: El dibujo 7, en X 320 y linea 104
;   0x4bd0..0x4bd4  (4 bytes)
DATA_trozo_4BD0:
	defb 007h,040h,001h,00dh	; 4bd0

; ----------------------------------------------------------------------
; DATOS trozo_4BD4: El dibujo 2, en X 312 y linea 32
;   0x4bd4..0x4bd8  (4 bytes)
DATA_trozo_4BD4:
	defb 002h,038h,001h,004h	; 4bd4

; ----------------------------------------------------------------------
; DATOS trozo_4BD8: El dibujo 0, en X 240 y linea 16
;   0x4bd8..0x4bdc  (4 bytes)
DATA_trozo_4BD8:
	defb 000h,0f0h,000h,002h	; 4bd8

; ----------------------------------------------------------------------
; DATOS trozo_4BDC: El dibujo 7, en X 400 y linea 104
;   0x4bdc..0x4be0  (4 bytes)
DATA_trozo_4BDC:
	defb 007h,090h,001h,00dh	; 4bdc

; ----------------------------------------------------------------------
; DATOS trozo_4BE0: El dibujo 8, en X 216 y linea 96
;   0x4be0..0x4be4  (4 bytes)
DATA_trozo_4BE0:
	defb 008h,0d8h,000h,00ch	; 4be0

; ----------------------------------------------------------------------
; DATOS trozo_4BE4: El dibujo 9, en X 216 y linea 32, repetido
;   0x4be4..0x4bea  (6 bytes)
DATA_trozo_4BE4:
	defb 009h,0d8h,080h,004h,003h,008h	; 4be4

; ----------------------------------------------------------------------
; DATOS trozo_4BEA: El dibujo 8, en X 344 y linea 96
;   0x4bea..0x4bee  (4 bytes)
DATA_trozo_4BEA:
	defb 008h,058h,001h,00ch	; 4bea

; ----------------------------------------------------------------------
; DATOS trozo_4BEE: El dibujo 9, en X 344 y linea 32, repetido
;   0x4bee..0x4bf4  (6 bytes)
DATA_trozo_4BEE:
	defb 009h,058h,081h,004h,003h,008h	; 4bee

; ----------------------------------------------------------------------
; DATOS trozo_4BF4: El dibujo 10, en X 88 y linea 88
;   0x4bf4..0x4bf8  (4 bytes)
DATA_trozo_4BF4:
	defb 00ah,058h,000h,00bh	; 4bf4

; ----------------------------------------------------------------------
; DATOS trozo_4BF8: El dibujo 10, en X 184 y linea 88
;   0x4bf8..0x4bfc  (4 bytes)
DATA_trozo_4BF8:
	defb 00ah,0b8h,000h,00bh	; 4bf8

; ----------------------------------------------------------------------
; DATOS trozo_4BFC: El dibujo 10, en X 368 y linea 104
;   0x4bfc..0x4c00  (4 bytes)
DATA_trozo_4BFC:
	defb 00ah,070h,001h,00dh	; 4bfc

; ----------------------------------------------------------------------
; DATOS trozo_4C00: El dibujo 11, en X 88 y linea 24, repetido
;   0x4c00..0x4c06  (6 bytes)
DATA_trozo_4C00:
	defb 00bh,058h,080h,003h,004h,008h	; 4c00

; ----------------------------------------------------------------------
; DATOS trozo_4C06: El dibujo 9, en X 184 y linea 56
;   0x4c06..0x4c0a  (4 bytes)
DATA_trozo_4C06:
	defb 009h,0b8h,000h,007h	; 4c06

; ----------------------------------------------------------------------
; DATOS trozo_4C0A: El dibujo 11, en X 184 y linea 24
;   0x4c0a..0x4c0e  (4 bytes)
DATA_trozo_4C0A:
	defb 00bh,0b8h,000h,003h	; 4c0a

; ----------------------------------------------------------------------
; DATOS trozo_4C0E: El dibujo 12, en X 72 y linea 56
;   0x4c0e..0x4c12  (4 bytes)
DATA_trozo_4C0E:
	defb 00ch,048h,000h,007h	; 4c0e

; ----------------------------------------------------------------------
; DATOS trozo_4C12: El dibujo 13, en X 72 y linea 64
;   0x4c12..0x4c16  (4 bytes)
DATA_trozo_4C12:
	defb 00dh,048h,000h,008h	; 4c12

; ----------------------------------------------------------------------
; DATOS trozo_4C16: El dibujo 13, en X 408 y linea 64
;   0x4c16..0x4c1a  (4 bytes)
DATA_trozo_4C16:
	defb 00dh,098h,001h,008h	; 4c16

; ----------------------------------------------------------------------
; DATOS trozo_4C1A: El dibujo 12, en X 408 y linea 32, repetido
;   0x4c1a..0x4c20  (6 bytes)
DATA_trozo_4C1A:
	defb 00ch,098h,081h,004h,002h,004h	; 4c1a

; ----------------------------------------------------------------------
; DATOS trozo_4C20: El dibujo 12, en X 328 y linea 56
;   0x4c20..0x4c24  (4 bytes)
DATA_trozo_4C20:
	defb 00ch,048h,001h,007h	; 4c20

; ----------------------------------------------------------------------
; DATOS trozo_4C24: El dibujo 13, en X 328 y linea 64
;   0x4c24..0x4c28  (4 bytes)
DATA_trozo_4C24:
	defb 00dh,048h,001h,008h	; 4c24

; ----------------------------------------------------------------------
; DATOS trozo_4C28: El dibujo 10, en X 424 y linea 88
;   0x4c28..0x4c2c  (4 bytes)
DATA_trozo_4C28:
	defb 00ah,0a8h,001h,00bh	; 4c28

; ----------------------------------------------------------------------
; DATOS trozo_4C2C: El dibujo 9, en X 424 y linea 24, repetido
;   0x4c2c..0x4c32  (6 bytes)
DATA_trozo_4C2C:
	defb 009h,0a8h,081h,003h,003h,008h	; 4c2c

; ----------------------------------------------------------------------
; DATOS trozo_4C32: El dibujo 8, en X 520 y linea 88
;   0x4c32..0x4c36  (4 bytes)
DATA_trozo_4C32:
	defb 008h,008h,002h,00bh	; 4c32

; ----------------------------------------------------------------------
; DATOS trozo_4C36: El dibujo 9, en X 520 y linea 24, repetido
;   0x4c36..0x4c3c  (6 bytes)
DATA_trozo_4C36:
	defb 009h,008h,082h,003h,003h,008h	; 4c36

; ----------------------------------------------------------------------
; DATOS trozo_4C3C: El dibujo 4, en X 544 y linea 96
;   0x4c3c..0x4c40  (4 bytes)
DATA_trozo_4C3C:
	defb 004h,020h,002h,00ch	; 4c3c

; ----------------------------------------------------------------------
; DATOS trozo_4C40: El dibujo 0, en X 544 y linea 24
;   0x4c40..0x4c44  (4 bytes)
DATA_trozo_4C40:
	defb 000h,020h,002h,003h	; 4c40

; ----------------------------------------------------------------------
; DATOS trozo_4C44: El dibujo 1, en X 560 y linea 48, repetido
;   0x4c44..0x4c4a  (6 bytes)
DATA_trozo_4C44:
	defb 001h,030h,082h,006h,002h,006h	; 4c44

; ----------------------------------------------------------------------
; DATOS trozo_4C4A: El dibujo 5, en X 576 y linea 96
;   0x4c4a..0x4c4e  (4 bytes)
DATA_trozo_4C4A:
	defb 005h,040h,002h,00ch	; 4c4a

; ----------------------------------------------------------------------
; DATOS trozo_4C4E: El dibujo 3, en X 576 y linea 48, repetido
;   0x4c4e..0x4c54  (6 bytes)
DATA_trozo_4C4E:
	defb 003h,040h,082h,006h,002h,006h	; 4c4e

; ----------------------------------------------------------------------
; DATOS trozo_4C54: El dibujo 2, en X 584 y linea 24
;   0x4c54..0x4c58  (4 bytes)
DATA_trozo_4C54:
	defb 002h,048h,002h,003h	; 4c54

; ----------------------------------------------------------------------
; DATOS trozo_4C58: El dibujo 12, en X 600 y linea 48
;   0x4c58..0x4c5c  (4 bytes)
DATA_trozo_4C58:
	defb 00ch,058h,002h,006h	; 4c58

; ----------------------------------------------------------------------
; DATOS trozo_4C5C: El dibujo 13, en X 600 y linea 56
;   0x4c5c..0x4c60  (4 bytes)
DATA_trozo_4C5C:
	defb 00dh,058h,002h,007h	; 4c5c

; ----------------------------------------------------------------------
; DATOS trozo_4C60: El dibujo 7, en X 592 y linea 96
;   0x4c60..0x4c64  (4 bytes)
DATA_trozo_4C60:
	defb 007h,050h,002h,00ch	; 4c60

; ----------------------------------------------------------------------
; DATOS trozo_4C64: El dibujo 9, en X 616 y linea 32, repetido
;   0x4c64..0x4c6a  (6 bytes)
DATA_trozo_4C64:
	defb 009h,068h,082h,004h,003h,008h	; 4c64

; ----------------------------------------------------------------------
; DATOS trozo_4C6A: El dibujo 8, en X 616 y linea 96
;   0x4c6a..0x4c6e  (4 bytes)
DATA_trozo_4C6A:
	defb 008h,068h,002h,00ch	; 4c6a

; ----------------------------------------------------------------------
; DATOS trozo_4C6E: El dibujo 11, en X 640 y linea 8, repetido
;   0x4c6e..0x4c74  (6 bytes)
DATA_trozo_4C6E:
	defb 00bh,080h,082h,001h,004h,00ch	; 4c6e

; ----------------------------------------------------------------------
; DATOS trozo_4C74: El dibujo 9, en X 672 y linea 40, repetido
;   0x4c74..0x4c7a  (6 bytes)
DATA_trozo_4C74:
	defb 009h,0a0h,082h,005h,003h,008h	; 4c74

; ----------------------------------------------------------------------
; DATOS trozo_4C7A: El dibujo 9, en X 736 y linea 40, repetido
;   0x4c7a..0x4c80  (6 bytes)
DATA_trozo_4C7A:
	defb 009h,0e0h,082h,005h,003h,008h	; 4c7a

; ----------------------------------------------------------------------
; DATOS trozo_4C80: El dibujo 9, en X 768 y linea 8
;   0x4c80..0x4c84  (4 bytes)
DATA_trozo_4C80:
	defb 009h,000h,003h,001h	; 4c80

; ----------------------------------------------------------------------
; DATOS trozo_4C84: El dibujo 9, en X 704 y linea 8
;   0x4c84..0x4c88  (4 bytes)
DATA_trozo_4C84:
	defb 009h,0c0h,002h,001h	; 4c84

; ----------------------------------------------------------------------
; DATOS trozo_4C88: El dibujo 11, en X 672 y linea 8
;   0x4c88..0x4c8c  (4 bytes)
DATA_trozo_4C88:
	defb 00bh,0a0h,002h,001h	; 4c88

; ----------------------------------------------------------------------
; DATOS trozo_4C8C: El dibujo 11, en X 704 y linea 40, repetido
;   0x4c8c..0x4c92  (6 bytes)
DATA_trozo_4C8C:
	defb 00bh,0c0h,082h,005h,004h,008h	; 4c8c

; ----------------------------------------------------------------------
; DATOS trozo_4C92: El dibujo 11, en X 768 y linea 40, repetido
;   0x4c92..0x4c98  (6 bytes)
DATA_trozo_4C92:
	defb 00bh,000h,083h,005h,004h,008h	; 4c92

; ----------------------------------------------------------------------
; DATOS trozo_4C98: El dibujo 11, en X 736 y linea 8
;   0x4c98..0x4c9c  (4 bytes)
DATA_trozo_4C98:
	defb 00bh,0e0h,002h,001h	; 4c98

; ----------------------------------------------------------------------
; DATOS trozo_4C9C: El dibujo 11, en X 896 y linea 32, repetido
;   0x4c9c..0x4ca2  (6 bytes)
DATA_trozo_4C9C:
	defb 00bh,080h,083h,004h,018h,008h	; 4c9c

; ----------------------------------------------------------------------
; DATOS trozo_4CA2: El dibujo 4, en X 1080 y linea 104
;   0x4ca2..0x4ca6  (4 bytes)
DATA_trozo_4CA2:
	defb 004h,038h,004h,00dh	; 4ca2

; ----------------------------------------------------------------------
; DATOS trozo_4CA6: El dibujo 6, en X 1112 y linea 104
;   0x4ca6..0x4caa  (4 bytes)
DATA_trozo_4CA6:
	defb 006h,058h,004h,00dh	; 4ca6

; ----------------------------------------------------------------------
; DATOS trozo_4CAA: El dibujo 5, en X 1128 y linea 104
;   0x4caa..0x4cae  (4 bytes)
DATA_trozo_4CAA:
	defb 005h,068h,004h,00dh	; 4caa

; ----------------------------------------------------------------------
; DATOS trozo_4CAE: El dibujo 1, en X 1096 y linea 56, repetido
;   0x4cae..0x4cb4  (6 bytes)
DATA_trozo_4CAE:
	defb 001h,048h,084h,007h,002h,006h	; 4cae

; ----------------------------------------------------------------------
; DATOS trozo_4CB4: El dibujo 3, en X 1128 y linea 56, repetido
;   0x4cb4..0x4cba  (6 bytes)
DATA_trozo_4CB4:
	defb 003h,068h,084h,007h,002h,006h	; 4cb4

; ----------------------------------------------------------------------
; DATOS trozo_4CBA: El dibujo 2, en X 1136 y linea 32
;   0x4cba..0x4cbe  (4 bytes)
DATA_trozo_4CBA:
	defb 002h,070h,004h,004h	; 4cba

; ----------------------------------------------------------------------
; DATOS trozo_4CBE: El dibujo 12, en X 1152 y linea 56
;   0x4cbe..0x4cc2  (4 bytes)
DATA_trozo_4CBE:
	defb 00ch,080h,004h,007h	; 4cbe

; ----------------------------------------------------------------------
; DATOS trozo_4CC2: El dibujo 13, en X 1152 y linea 64
;   0x4cc2..0x4cc6  (4 bytes)
DATA_trozo_4CC2:
	defb 00dh,080h,004h,008h	; 4cc2

; ----------------------------------------------------------------------
; DATOS trozo_4CC6: El dibujo 7, en X 1144 y linea 104
;   0x4cc6..0x4cca  (4 bytes)
DATA_trozo_4CC6:
	defb 007h,078h,004h,00dh	; 4cc6

; ----------------------------------------------------------------------
; DATOS trozo_4CCA: El dibujo 10, en X 640 y linea 104
;   0x4cca..0x4cce  (4 bytes)
DATA_trozo_4CCA:
	defb 00ah,080h,002h,00dh	; 4cca

; ----------------------------------------------------------------------
; DATOS trozo_4CCE: El dibujo 10, en X 704 y linea 104
;   0x4cce..0x4cd2  (4 bytes)
DATA_trozo_4CCE:
	defb 00ah,0c0h,002h,00dh	; 4cce

; ----------------------------------------------------------------------
; DATOS trozo_4CD2: El dibujo 10, en X 768 y linea 104
;   0x4cd2..0x4cd6  (4 bytes)
DATA_trozo_4CD2:
	defb 00ah,000h,003h,00dh	; 4cd2

; ----------------------------------------------------------------------
; DATOS trozo_4CD6: El dibujo 10, en X 864 y linea 104
;   0x4cd6..0x4cda  (4 bytes)
DATA_trozo_4CD6:
	defb 00ah,060h,003h,00dh	; 4cd6

; ----------------------------------------------------------------------
; DATOS trozo_4CDA: El dibujo 10, en X 960 y linea 96
;   0x4cda..0x4cde  (4 bytes)
DATA_trozo_4CDA:
	defb 00ah,0c0h,003h,00ch	; 4cda

; ----------------------------------------------------------------------
; DATOS trozo_4CDE: El dibujo 8, en X 672 y linea 104
;   0x4cde..0x4ce2  (4 bytes)
DATA_trozo_4CDE:
	defb 008h,0a0h,002h,00dh	; 4cde

; ----------------------------------------------------------------------
; DATOS trozo_4CE2: El dibujo 8, en X 736 y linea 104
;   0x4ce2..0x4ce6  (4 bytes)
DATA_trozo_4CE2:
	defb 008h,0e0h,002h,00dh	; 4ce2

; ----------------------------------------------------------------------
; DATOS trozo_4CE6: El dibujo 14, en X 760 y linea 104
;   0x4ce6..0x4cea  (4 bytes)
DATA_trozo_4CE6:
	defb 00eh,0f8h,002h,00dh	; 4ce6

; ----------------------------------------------------------------------
; DATOS trozo_4CEA: El dibujo 14, en X 696 y linea 104
;   0x4cea..0x4cee  (4 bytes)
DATA_trozo_4CEA:
	defb 00eh,0b8h,002h,00dh	; 4cea

; ----------------------------------------------------------------------
; DATOS trozo_4CEE: El dibujo 14, en X 920 y linea 96
;   0x4cee..0x4cf2  (4 bytes)
DATA_trozo_4CEE:
	defb 00eh,098h,003h,00ch	; 4cee

; ----------------------------------------------------------------------
; DATOS trozo_4CF2: El dibujo 14, en X 1016 y linea 96
;   0x4cf2..0x4cf6  (4 bytes)
DATA_trozo_4CF2:
	defb 00eh,0f8h,003h,00ch	; 4cf2

; ----------------------------------------------------------------------
; DATOS trozo_4CF6: El dibujo 10, en X 1024 y linea 96
;   0x4cf6..0x4cfa  (4 bytes)
DATA_trozo_4CF6:
	defb 00ah,000h,004h,00ch	; 4cf6

; ----------------------------------------------------------------------
; DATOS trozo_4CFA: El dibujo 8, en X 1056 y linea 96
;   0x4cfa..0x4cfe  (4 bytes)
DATA_trozo_4CFA:
	defb 008h,020h,004h,00ch	; 4cfa

; ----------------------------------------------------------------------
; DATOS trozo_4CFE: El dibujo 8, en X 896 y linea 96
;   0x4cfe..0x4d02  (4 bytes)
DATA_trozo_4CFE:
	defb 008h,080h,003h,00ch	; 4cfe

; ----------------------------------------------------------------------
; DATOS trozo_4D02: El dibujo 8, en X 928 y linea 96
;   0x4d02..0x4d06  (4 bytes)
DATA_trozo_4D02:
	defb 008h,0a0h,003h,00ch	; 4d02

; ----------------------------------------------------------------------
; DATOS trozo_4D06: El dibujo 9, en X 864 y linea 8, repetido
;   0x4d06..0x4d0c  (6 bytes)
DATA_trozo_4D06:
	defb 009h,060h,083h,001h,003h,00ch	; 4d06

; ----------------------------------------------------------------------
; DATOS trozo_4D0C: El dibujo 14, en X 952 y linea 96
;   0x4d0c..0x4d10  (4 bytes)
DATA_trozo_4D0C:
	defb 00eh,0b8h,003h,00ch	; 4d0c

; ----------------------------------------------------------------------
; DATOS trozo_4D10: El dibujo 8, en X 1168 y linea 96
;   0x4d10..0x4d14  (4 bytes)
DATA_trozo_4D10:
	defb 008h,090h,004h,00ch	; 4d10

; ----------------------------------------------------------------------
; DATOS trozo_4D14: El dibujo 15, en X 1192 y linea 120
;   0x4d14..0x4d18  (4 bytes)
DATA_trozo_4D14:
	defb 00fh,0a8h,004h,00fh	; 4d14

; ----------------------------------------------------------------------
; DATOS trozo_4D18: El dibujo 16, en X 1224 y linea 120
;   0x4d18..0x4d1c  (4 bytes)
DATA_trozo_4D18:
	defb 010h,0c8h,004h,00fh	; 4d18

; ----------------------------------------------------------------------
; DATOS trozo_4D1C: El dibujo 17, en X 1240 y linea 128
;   0x4d1c..0x4d20  (4 bytes)
DATA_trozo_4D1C:
	defb 011h,0d8h,004h,010h	; 4d1c

; ----------------------------------------------------------------------
; DATOS trozo_4D20: El dibujo 9, en X 1168 y linea 32, repetido
;   0x4d20..0x4d26  (6 bytes)
DATA_trozo_4D20:
	defb 009h,090h,084h,004h,003h,008h	; 4d20

; ----------------------------------------------------------------------
; DATOS trozo_4D26: El dibujo 9, en X 1192 y linea 24, repetido
;   0x4d26..0x4d2c  (6 bytes)
DATA_trozo_4D26:
	defb 009h,0a8h,084h,003h,003h,00ch	; 4d26

; ----------------------------------------------------------------------
; DATOS trozo_4D2C: El dibujo 11, en X 1240 y linea 32, repetido
;   0x4d2c..0x4d32  (6 bytes)
DATA_trozo_4D2C:
	defb 00bh,0d8h,084h,004h,004h,00ch	; 4d2c

; ----------------------------------------------------------------------
; DATOS trozo_4D32: El dibujo 9, en X 1216 y linea 24, repetido
;   0x4d32..0x4d38  (6 bytes)
DATA_trozo_4D32:
	defb 009h,0c0h,084h,003h,003h,00ch	; 4d32

; ----------------------------------------------------------------------
; DATOS trozo_4D38: El dibujo 9, en X 1272 y linea 32, repetido
;   0x4d38..0x4d3e  (6 bytes)
DATA_trozo_4D38:
	defb 009h,0f8h,084h,004h,003h,014h	; 4d38

; ----------------------------------------------------------------------
; DATOS trozo_4D3E: El dibujo 18, en X 1272 y linea 136
;   0x4d3e..0x4d42  (4 bytes)
DATA_trozo_4D3E:
	defb 012h,0f8h,004h,011h	; 4d3e

; ----------------------------------------------------------------------
; DATOS trozo_4D42: El dibujo 20, en X 1248 y linea 144
;   0x4d42..0x4d46  (4 bytes)
DATA_trozo_4D42:
	defb 014h,0e0h,004h,012h	; 4d42

; ----------------------------------------------------------------------
; DATOS trozo_4D46: El dibujo 19, en X 1232 y linea 152
;   0x4d46..0x4d4a  (4 bytes)
DATA_trozo_4D46:
	defb 013h,0d0h,004h,013h	; 4d46

; ----------------------------------------------------------------------
; DATOS trozo_4D4A: El dibujo 21, en X 1200 y linea 160
;   0x4d4a..0x4d4e  (4 bytes)
DATA_trozo_4D4A:
	defb 015h,0b0h,004h,014h	; 4d4a

; ----------------------------------------------------------------------
; DATOS trozo_4D4E: El dibujo 11, en X 1296 y linea 32, repetido
;   0x4d4e..0x4d54  (6 bytes)
DATA_trozo_4D4E:
	defb 00bh,010h,085h,004h,004h,014h	; 4d4e

; ----------------------------------------------------------------------
; DATOS trozo_4D54: El dibujo 23, en X 1168 y linea 168
;   0x4d54..0x4d58  (4 bytes)
DATA_trozo_4D54:
	defb 017h,090h,004h,015h	; 4d54

; ----------------------------------------------------------------------
; DATOS trozo_4D58: El dibujo 9, en X 1384 y linea 32, repetido
;   0x4d58..0x4d5e  (6 bytes)
DATA_trozo_4D58:
	defb 009h,068h,085h,004h,003h,014h	; 4d58

; ----------------------------------------------------------------------
; DATOS trozo_4D5E: El dibujo 11, en X 1352 y linea 32, repetido
;   0x4d5e..0x4d64  (6 bytes)
DATA_trozo_4D5E:
	defb 00bh,048h,085h,004h,004h,014h	; 4d5e

; ----------------------------------------------------------------------
; DATOS trozo_4D64: El dibujo 27, en X 1440 y linea 120
;   0x4d64..0x4d68  (4 bytes)
DATA_trozo_4D64:
	defb 01bh,0a0h,005h,00fh	; 4d64

; ----------------------------------------------------------------------
; DATOS trozo_4D68: El dibujo 28, en X 1408 y linea 128
;   0x4d68..0x4d6c  (4 bytes)
DATA_trozo_4D68:
	defb 01ch,080h,005h,010h	; 4d68

; ----------------------------------------------------------------------
; DATOS trozo_4D6C: El dibujo 29, en X 1400 y linea 136
;   0x4d6c..0x4d70  (4 bytes)
DATA_trozo_4D6C:
	defb 01dh,078h,005h,011h	; 4d6c

; ----------------------------------------------------------------------
; DATOS trozo_4D70: El dibujo 30, en X 1408 y linea 144
;   0x4d70..0x4d74  (4 bytes)
DATA_trozo_4D70:
	defb 01eh,080h,005h,012h	; 4d70

; ----------------------------------------------------------------------
; DATOS trozo_4D74: El dibujo 31, en X 1432 y linea 152
;   0x4d74..0x4d78  (4 bytes)
DATA_trozo_4D74:
	defb 01fh,098h,005h,013h	; 4d74

; ----------------------------------------------------------------------
; DATOS trozo_4D78: El dibujo 32, en X 1448 y linea 160
;   0x4d78..0x4d7c  (4 bytes)
DATA_trozo_4D78:
	defb 020h,0a8h,005h,014h	; 4d78

; ----------------------------------------------------------------------
; DATOS trozo_4D7C: El dibujo 11, en X 1408 y linea 32, repetido
;   0x4d7c..0x4d82  (6 bytes)
DATA_trozo_4D7C:
	defb 00bh,080h,085h,004h,004h,00ch	; 4d7c

; ----------------------------------------------------------------------
; DATOS trozo_4D82: El dibujo 9, en X 1440 y linea 24, repetido
;   0x4d82..0x4d88  (6 bytes)
DATA_trozo_4D82:
	defb 009h,0a0h,085h,003h,006h,00ch	; 4d82

; ----------------------------------------------------------------------
; DATOS trozo_4D88: El dibujo 4, en X 1488 y linea 104
;   0x4d88..0x4d8c  (4 bytes)
DATA_trozo_4D88:
	defb 004h,0d0h,005h,00dh	; 4d88

; ----------------------------------------------------------------------
; DATOS trozo_4D8C: El dibujo 0, en X 1488 y linea 32
;   0x4d8c..0x4d90  (4 bytes)
DATA_trozo_4D8C:
	defb 000h,0d0h,005h,004h	; 4d8c

; ----------------------------------------------------------------------
; DATOS trozo_4D90: El dibujo 1, en X 1504 y linea 56, repetido
;   0x4d90..0x4d96  (6 bytes)
DATA_trozo_4D90:
	defb 001h,0e0h,085h,007h,002h,006h	; 4d90

; ----------------------------------------------------------------------
; DATOS trozo_4D96: El dibujo 2, en X 1528 y linea 32
;   0x4d96..0x4d9a  (4 bytes)
DATA_trozo_4D96:
	defb 002h,0f8h,005h,004h	; 4d96

; ----------------------------------------------------------------------
; DATOS trozo_4D9A: El dibujo 3, en X 1520 y linea 56, repetido
;   0x4d9a..0x4da0  (6 bytes)
DATA_trozo_4D9A:
	defb 003h,0f0h,085h,007h,002h,006h	; 4d9a

; ----------------------------------------------------------------------
; DATOS trozo_4DA0: El dibujo 5, en X 1520 y linea 104
;   0x4da0..0x4da4  (4 bytes)
DATA_trozo_4DA0:
	defb 005h,0f0h,005h,00dh	; 4da0

; ----------------------------------------------------------------------
; DATOS trozo_4DA4: El dibujo 7, en X 1536 y linea 104
;   0x4da4..0x4da8  (4 bytes)
DATA_trozo_4DA4:
	defb 007h,000h,006h,00dh	; 4da4

; ----------------------------------------------------------------------
; DATOS trozo_4DA8: El dibujo 13, en X 1544 y linea 64
;   0x4da8..0x4dac  (4 bytes)
DATA_trozo_4DA8:
	defb 00dh,008h,006h,008h	; 4da8

; ----------------------------------------------------------------------
; DATOS trozo_4DAC: El dibujo 12, en X 1544 y linea 56
;   0x4dac..0x4db0  (4 bytes)
DATA_trozo_4DAC:
	defb 00ch,008h,006h,007h	; 4dac

; ----------------------------------------------------------------------
; DATOS trozo_4DB0: El dibujo 10, en X 1560 y linea 88
;   0x4db0..0x4db4  (4 bytes)
DATA_trozo_4DB0:
	defb 00ah,018h,006h,00bh	; 4db0

; ----------------------------------------------------------------------
; DATOS trozo_4DB4: El dibujo 8, en X 1656 y linea 88
;   0x4db4..0x4db8  (4 bytes)
DATA_trozo_4DB4:
	defb 008h,078h,006h,00bh	; 4db4

; ----------------------------------------------------------------------
; DATOS trozo_4DB8: El dibujo 10, en X 1736 y linea 104
;   0x4db8..0x4dbc  (4 bytes)
DATA_trozo_4DB8:
	defb 00ah,0c8h,006h,00dh	; 4db8

; ----------------------------------------------------------------------
; DATOS trozo_4DBC: El dibujo 10, en X 1792 y linea 112
;   0x4dbc..0x4dc0  (4 bytes)
DATA_trozo_4DBC:
	defb 00ah,000h,007h,00eh	; 4dbc

; ----------------------------------------------------------------------
; DATOS trozo_4DC0: El dibujo 10, en X 1888 y linea 112
;   0x4dc0..0x4dc4  (4 bytes)
DATA_trozo_4DC0:
	defb 00ah,060h,007h,00eh	; 4dc0

; ----------------------------------------------------------------------
; DATOS trozo_4DC4: El dibujo 8, en X 1768 y linea 104
;   0x4dc4..0x4dc8  (4 bytes)
DATA_trozo_4DC4:
	defb 008h,0e8h,006h,00dh	; 4dc4

; ----------------------------------------------------------------------
; DATOS trozo_4DC8: El dibujo 8, en X 1864 y linea 104
;   0x4dc8..0x4dcc  (4 bytes)
DATA_trozo_4DC8:
	defb 008h,048h,007h,00dh	; 4dc8

; ----------------------------------------------------------------------
; DATOS trozo_4DCC: El dibujo 11, en X 1560 y linea 56
;   0x4dcc..0x4dd0  (4 bytes)
DATA_trozo_4DCC:
	defb 00bh,018h,006h,007h	; 4dcc

; ----------------------------------------------------------------------
; DATOS trozo_4DD0: El dibujo 9, en X 1560 y linea 24
;   0x4dd0..0x4dd4  (4 bytes)
DATA_trozo_4DD0:
	defb 009h,018h,006h,003h	; 4dd0

; ----------------------------------------------------------------------
; DATOS trozo_4DD4: El dibujo 9, en X 1656 y linea 24, repetido
;   0x4dd4..0x4dda  (6 bytes)
DATA_trozo_4DD4:
	defb 009h,078h,086h,003h,003h,008h	; 4dd4

; ----------------------------------------------------------------------
; DATOS trozo_4DDA: El dibujo 8, en X 1936 y linea 152
;   0x4dda..0x4dde  (4 bytes)
DATA_trozo_4DDA:
	defb 008h,090h,007h,013h	; 4dda

; ----------------------------------------------------------------------
; DATOS trozo_4DDE: El dibujo 9, en X 1936 y linea 120
;   0x4dde..0x4de2  (4 bytes)
DATA_trozo_4DDE:
	defb 009h,090h,007h,00fh	; 4dde

; ----------------------------------------------------------------------
; DATOS trozo_4DE2: El dibujo 11, en X 1960 y linea 128, repetido
;   0x4de2..0x4de8  (6 bytes)
DATA_trozo_4DE2:
	defb 00bh,0a8h,087h,010h,004h,008h	; 4de2

; ----------------------------------------------------------------------
; DATOS trozo_4DE8: El dibujo 9, en X 1992 y linea 120, repetido
;   0x4de8..0x4dee  (6 bytes)
DATA_trozo_4DE8:
	defb 009h,0c8h,087h,00fh,003h,008h	; 4de8

; ----------------------------------------------------------------------
; DATOS trozo_4DEE: El dibujo 11, en X 2016 y linea 128, repetido
;   0x4dee..0x4df4  (6 bytes)
DATA_trozo_4DEE:
	defb 00bh,0e0h,087h,010h,004h,008h	; 4dee

; ----------------------------------------------------------------------
; DATOS trozo_4DF4: El dibujo 15, en X 2128 y linea 64
;   0x4df4..0x4df8  (4 bytes)
DATA_trozo_4DF4:
	defb 00fh,050h,008h,008h	; 4df4

; ----------------------------------------------------------------------
; DATOS trozo_4DF8: El dibujo 16, en X 2160 y linea 64
;   0x4df8..0x4dfc  (4 bytes)
DATA_trozo_4DF8:
	defb 010h,070h,008h,008h	; 4df8

; ----------------------------------------------------------------------
; DATOS trozo_4DFC: El dibujo 17, en X 2176 y linea 72
;   0x4dfc..0x4e00  (4 bytes)
DATA_trozo_4DFC:
	defb 011h,080h,008h,009h	; 4dfc

; ----------------------------------------------------------------------
; DATOS trozo_4E00: El dibujo 20, en X 2184 y linea 88
;   0x4e00..0x4e04  (4 bytes)
DATA_trozo_4E00:
	defb 014h,088h,008h,00bh	; 4e00

; ----------------------------------------------------------------------
; DATOS trozo_4E04: El dibujo 19, en X 2168 y linea 96
;   0x4e04..0x4e08  (4 bytes)
DATA_trozo_4E04:
	defb 013h,078h,008h,00ch	; 4e04

; ----------------------------------------------------------------------
; DATOS trozo_4E08: El dibujo 21, en X 2136 y linea 104
;   0x4e08..0x4e0c  (4 bytes)
DATA_trozo_4E08:
	defb 015h,058h,008h,00dh	; 4e08

; ----------------------------------------------------------------------
; DATOS trozo_4E0C: El dibujo 22, en X 2136 y linea 120
;   0x4e0c..0x4e10  (4 bytes)
DATA_trozo_4E0C:
	defb 016h,058h,008h,00fh	; 4e0c

; ----------------------------------------------------------------------
; DATOS trozo_4E10: El dibujo 23, en X 2104 y linea 112
;   0x4e10..0x4e14  (4 bytes)
DATA_trozo_4E10:
	defb 017h,038h,008h,00eh	; 4e10

; ----------------------------------------------------------------------
; DATOS trozo_4E14: El dibujo 24, en X 2136 y linea 128
;   0x4e14..0x4e18  (4 bytes)
DATA_trozo_4E14:
	defb 018h,058h,008h,010h	; 4e14

; ----------------------------------------------------------------------
; DATOS trozo_4E18: El dibujo 25, en X 2104 y linea 120
;   0x4e18..0x4e1c  (4 bytes)
DATA_trozo_4E18:
	defb 019h,038h,008h,00fh	; 4e18

; ----------------------------------------------------------------------
; DATOS trozo_4E1C: El dibujo 26, en X 2104 y linea 144, repetido
;   0x4e1c..0x4e22  (6 bytes)
DATA_trozo_4E1C:
	defb 01ah,038h,088h,012h,003h,004h	; 4e1c

; ----------------------------------------------------------------------
; DATOS trozo_4E22: El dibujo 9, en X 2048 y linea 120, repetido
;   0x4e22..0x4e28  (6 bytes)
DATA_trozo_4E22:
	defb 009h,000h,088h,00fh,003h,008h	; 4e22

; ----------------------------------------------------------------------
; DATOS trozo_4E28: El dibujo 11, en X 2072 y linea 128, repetido
;   0x4e28..0x4e2e  (6 bytes)
DATA_trozo_4E28:
	defb 00bh,018h,088h,010h,004h,008h	; 4e28

; ----------------------------------------------------------------------
; DATOS trozo_4E2E: El dibujo 9, en X 2128 y linea 32, repetido
;   0x4e2e..0x4e34  (6 bytes)
DATA_trozo_4E2E:
	defb 009h,050h,088h,004h,006h,004h	; 4e2e

; ----------------------------------------------------------------------
; DATOS trozo_4E34: El dibujo 39, en X 1936 y linea 112
;   0x4e34..0x4e38  (4 bytes)
DATA_trozo_4E34:
	defb 027h,090h,007h,00eh	; 4e34

; ----------------------------------------------------------------------
; DATOS trozo_4E38: El dibujo 39, en X 1992 y linea 112
;   0x4e38..0x4e3c  (4 bytes)
DATA_trozo_4E38:
	defb 027h,0c8h,007h,00eh	; 4e38

; ----------------------------------------------------------------------
; DATOS trozo_4E3C: El dibujo 39, en X 2048 y linea 112
;   0x4e3c..0x4e40  (4 bytes)
DATA_trozo_4E3C:
	defb 027h,000h,008h,00eh	; 4e3c

; ----------------------------------------------------------------------
; DATOS trozo_4E40: El dibujo 40, en X 1960 y linea 112
;   0x4e40..0x4e44  (4 bytes)
DATA_trozo_4E40:
	defb 028h,0a8h,007h,00eh	; 4e40

; ----------------------------------------------------------------------
; DATOS trozo_4E44: El dibujo 40, en X 2016 y linea 112
;   0x4e44..0x4e48  (4 bytes)
DATA_trozo_4E44:
	defb 028h,0e0h,007h,00eh	; 4e44

; ----------------------------------------------------------------------
; DATOS trozo_4E48: El dibujo 40, en X 2072 y linea 112
;   0x4e48..0x4e4c  (4 bytes)
DATA_trozo_4E48:
	defb 028h,018h,008h,00eh	; 4e48

; ----------------------------------------------------------------------
; DATOS trozo_4E4C: El dibujo 8, en X 2104 y linea 40
;   0x4e4c..0x4e50  (4 bytes)
DATA_trozo_4E4C:
	defb 008h,038h,008h,005h	; 4e4c

; ----------------------------------------------------------------------
; DATOS trozo_4E50: El dibujo 8, en X 2024 y linea 40
;   0x4e50..0x4e54  (4 bytes)
DATA_trozo_4E50:
	defb 008h,0e8h,007h,005h	; 4e50

; ----------------------------------------------------------------------
; DATOS trozo_4E54: El dibujo 4, en X 2056 y linea 40
;   0x4e54..0x4e58  (4 bytes)
DATA_trozo_4E54:
	defb 004h,008h,008h,005h	; 4e54

; ----------------------------------------------------------------------
; DATOS trozo_4E58: El dibujo 1, en X 2072 y linea 24
;   0x4e58..0x4e5c  (4 bytes)
DATA_trozo_4E58:
	defb 001h,018h,008h,003h	; 4e58

; ----------------------------------------------------------------------
; DATOS trozo_4E5C: El dibujo 5, en X 2088 y linea 40
;   0x4e5c..0x4e60  (4 bytes)
DATA_trozo_4E5C:
	defb 005h,028h,008h,005h	; 4e5c

; ----------------------------------------------------------------------
; DATOS trozo_4E60: El dibujo 41, en X 1920 y linea 120
;   0x4e60..0x4e64  (4 bytes)
DATA_trozo_4E60:
	defb 029h,080h,007h,00fh	; 4e60

; ----------------------------------------------------------------------
; DATOS trozo_4E64: El dibujo 42, en X 1920 y linea 104
;   0x4e64..0x4e68  (4 bytes)
DATA_trozo_4E64:
	defb 02ah,080h,007h,00dh	; 4e64

; ----------------------------------------------------------------------
; DATOS trozo_4E68: El dibujo 1, en X 1920 y linea 32, repetido
;   0x4e68..0x4e6e  (6 bytes)
DATA_trozo_4E68:
	defb 001h,080h,087h,004h,002h,006h	; 4e68

; ----------------------------------------------------------------------
; DATOS trozo_4E6E: El dibujo 5, en X 1936 y linea 56
;   0x4e6e..0x4e72  (4 bytes)
DATA_trozo_4E6E:
	defb 005h,090h,007h,007h	; 4e6e

; ----------------------------------------------------------------------
; DATOS trozo_4E72: El dibujo 43, en X 1920 y linea 80
;   0x4e72..0x4e76  (4 bytes)
DATA_trozo_4E72:
	defb 02bh,080h,007h,00ah	; 4e72

; ----------------------------------------------------------------------
; DATOS trozo_4E76: El dibujo 18, en X 2208 y linea 80
;   0x4e76..0x4e7a  (4 bytes)
DATA_trozo_4E76:
	defb 012h,0a0h,008h,00ah	; 4e76

; ----------------------------------------------------------------------
; DATOS trozo_4E7A: El dibujo 45, en X 1608 y linea 40
;   0x4e7a..0x4e7e  (4 bytes)
DATA_trozo_4E7A:
	defb 02dh,048h,006h,005h	; 4e7a

; ----------------------------------------------------------------------
; DATOS trozo_4E7E: El dibujo 45, en X 136 y linea 40
;   0x4e7e..0x4e82  (4 bytes)
DATA_trozo_4E7E:
	defb 02dh,088h,000h,005h	; 4e7e

; ----------------------------------------------------------------------
; DATOS trozo_4E82: El dibujo 45, en X 64 y linea 88
;   0x4e82..0x4e86  (4 bytes)
DATA_trozo_4E82:
	defb 02dh,040h,000h,00bh	; 4e82

; ----------------------------------------------------------------------
; DATOS trozo_4E86: El dibujo 45, en X 48 y linea 104
;   0x4e86..0x4e8a  (4 bytes)
DATA_trozo_4E86:
	defb 02dh,030h,000h,00dh	; 4e86

; ----------------------------------------------------------------------
; DATOS trozo_4E8A: El dibujo 45, en X 296 y linea 104
;   0x4e8a..0x4e8e  (4 bytes)
DATA_trozo_4E8A:
	defb 02dh,028h,001h,00dh	; 4e8a

; ----------------------------------------------------------------------
; DATOS trozo_4E8E: El dibujo 45, en X 408 y linea 88
;   0x4e8e..0x4e92  (4 bytes)
DATA_trozo_4E8E:
	defb 02dh,098h,001h,00bh	; 4e8e

; ----------------------------------------------------------------------
; DATOS trozo_4E92: El dibujo 45, en X 472 y linea 40
;   0x4e92..0x4e96  (4 bytes)
DATA_trozo_4E92:
	defb 02dh,0d8h,001h,005h	; 4e92

; ----------------------------------------------------------------------
; DATOS trozo_4E96: El dibujo 45, en X 816 y linea 56
;   0x4e96..0x4e9a  (4 bytes)
DATA_trozo_4E96:
	defb 02dh,030h,003h,007h	; 4e96

; ----------------------------------------------------------------------
; DATOS trozo_4E9A: El dibujo 45, en X 1144 y linea 88
;   0x4e9a..0x4e9e  (4 bytes)
DATA_trozo_4E9A:
	defb 02dh,078h,004h,00bh	; 4e9a

; ----------------------------------------------------------------------
; DATOS trozo_4E9E: El dibujo 45, en X 1024 y linea 40
;   0x4e9e..0x4ea2  (4 bytes)
DATA_trozo_4E9E:
	defb 02dh,000h,004h,005h	; 4e9e

; ----------------------------------------------------------------------
; DATOS trozo_4EA2: El dibujo 45, en X 960 y linea 80
;   0x4ea2..0x4ea6  (4 bytes)
DATA_trozo_4EA2:
	defb 02dh,0c0h,003h,00ah	; 4ea2

; ----------------------------------------------------------------------
; DATOS trozo_4EA6: El dibujo 45, en X 928 y linea 48
;   0x4ea6..0x4eaa  (4 bytes)
DATA_trozo_4EA6:
	defb 02dh,0a0h,003h,006h	; 4ea6

; ----------------------------------------------------------------------
; DATOS trozo_4EAA: El dibujo 45, en X 760 y linea 88
;   0x4eaa..0x4eae  (4 bytes)
DATA_trozo_4EAA:
	defb 02dh,0f8h,002h,00bh	; 4eaa

; ----------------------------------------------------------------------
; DATOS trozo_4EAE: El dibujo 45, en X 696 y linea 56
;   0x4eae..0x4eb2  (4 bytes)
DATA_trozo_4EAE:
	defb 02dh,0b8h,002h,007h	; 4eae

; ----------------------------------------------------------------------
; DATOS trozo_4EB2: El dibujo 45, en X 240 y linea 80
;   0x4eb2..0x4eb6  (4 bytes)
DATA_trozo_4EB2:
	defb 02dh,0f0h,000h,00ah	; 4eb2

; ----------------------------------------------------------------------
; DATOS trozo_4EB6: El dibujo 45, en X 208 y linea 72
;   0x4eb6..0x4eba  (4 bytes)
DATA_trozo_4EB6:
	defb 02dh,0d0h,000h,009h	; 4eb6

; ----------------------------------------------------------------------
; DATOS trozo_4EBA: El dibujo 44, en X 8 y linea 96
;   0x4eba..0x4ebe  (4 bytes)
DATA_trozo_4EBA:
	defb 02ch,008h,000h,00ch	; 4eba

; ----------------------------------------------------------------------
; DATOS trozo_4EBE: El dibujo 44, en X 40 y linea 72
;   0x4ebe..0x4ec2  (4 bytes)
DATA_trozo_4EBE:
	defb 02ch,028h,000h,009h	; 4ebe

; ----------------------------------------------------------------------
; DATOS trozo_4EC2: El dibujo 44, en X 304 y linea 48
;   0x4ec2..0x4ec6  (4 bytes)
DATA_trozo_4EC2:
	defb 02ch,030h,001h,006h	; 4ec2

; ----------------------------------------------------------------------
; DATOS trozo_4EC6: El dibujo 44, en X 552 y linea 88
;   0x4ec6..0x4eca  (4 bytes)
DATA_trozo_4EC6:
	defb 02ch,028h,002h,00bh	; 4ec6

; ----------------------------------------------------------------------
; DATOS trozo_4ECA: El dibujo 44, en X 696 y linea 112
;   0x4eca..0x4ece  (4 bytes)
DATA_trozo_4ECA:
	defb 02ch,0b8h,002h,00eh	; 4eca

; ----------------------------------------------------------------------
; DATOS trozo_4ECE: El dibujo 44, en X 888 y linea 88
;   0x4ece..0x4ed2  (4 bytes)
DATA_trozo_4ECE:
	defb 02ch,078h,003h,00bh	; 4ece

; ----------------------------------------------------------------------
; DATOS trozo_4ED2: El dibujo 44, en X 1080 y linea 104
;   0x4ed2..0x4ed6  (4 bytes)
DATA_trozo_4ED2:
	defb 02ch,038h,004h,00dh	; 4ed2

; ----------------------------------------------------------------------
; DATOS trozo_4ED6: El dibujo 45, en X 1328 y linea 72
;   0x4ed6..0x4eda  (4 bytes)
DATA_trozo_4ED6:
	defb 02dh,030h,005h,009h	; 4ed6

; ----------------------------------------------------------------------
; DATOS trozo_4EDA: El dibujo 44, en X 1320 y linea 128
;   0x4eda..0x4ede  (4 bytes)
DATA_trozo_4EDA:
	defb 02ch,028h,005h,010h	; 4eda

; ----------------------------------------------------------------------
; DATOS trozo_4EDE: El dibujo 44, en X 1264 y linea 176
;   0x4ede..0x4ee2  (4 bytes)
DATA_trozo_4EDE:
	defb 02ch,0f0h,004h,016h	; 4ede

; ----------------------------------------------------------------------
; DATOS trozo_4EE2: El dibujo 44, en X 1376 y linea 96
;   0x4ee2..0x4ee6  (4 bytes)
DATA_trozo_4EE2:
	defb 02ch,060h,005h,00ch	; 4ee2

; ----------------------------------------------------------------------
; DATOS trozo_4EE6: El dibujo 44, en X 1264 y linea 64
;   0x4ee6..0x4eea  (4 bytes)
DATA_trozo_4EE6:
	defb 02ch,0f0h,004h,008h	; 4ee6

; ----------------------------------------------------------------------
; DATOS trozo_4EEA: El dibujo 35, en X 120 y linea 48
;   0x4eea..0x4eee  (4 bytes)
DATA_trozo_4EEA:
	defb 023h,078h,000h,006h	; 4eea

; ----------------------------------------------------------------------
; DATOS trozo_4EEE: El dibujo 36, en X 128 y linea 48
;   0x4eee..0x4ef2  (4 bytes)
DATA_trozo_4EEE:
	defb 024h,080h,000h,006h	; 4eee

; ----------------------------------------------------------------------
; DATOS trozo_4EF2: El dibujo 33, en X 144 y linea 32
;   0x4ef2..0x4ef6  (4 bytes)
DATA_trozo_4EF2:
	defb 021h,090h,000h,004h	; 4ef2

; ----------------------------------------------------------------------
; DATOS trozo_4EF6: El dibujo 34, en X 160 y linea 32
;   0x4ef6..0x4efa  (4 bytes)
DATA_trozo_4EF6:
	defb 022h,0a0h,000h,004h	; 4ef6

; ----------------------------------------------------------------------
; DATOS trozo_4EFA: El dibujo 33, en X 480 y linea 32
;   0x4efa..0x4efe  (4 bytes)
DATA_trozo_4EFA:
	defb 021h,0e0h,001h,004h	; 4efa

; ----------------------------------------------------------------------
; DATOS trozo_4EFE: El dibujo 34, en X 496 y linea 32
;   0x4efe..0x4f02  (4 bytes)
DATA_trozo_4EFE:
	defb 022h,0f0h,001h,004h	; 4efe

; ----------------------------------------------------------------------
; DATOS trozo_4F02: El dibujo 35, en X 800 y linea 64
;   0x4f02..0x4f06  (4 bytes)
DATA_trozo_4F02:
	defb 023h,020h,003h,008h	; 4f02

; ----------------------------------------------------------------------
; DATOS trozo_4F06: El dibujo 36, en X 808 y linea 64
;   0x4f06..0x4f0a  (4 bytes)
DATA_trozo_4F06:
	defb 024h,028h,003h,008h	; 4f06

; ----------------------------------------------------------------------
; DATOS trozo_4F0A: El dibujo 34, en X 840 y linea 48
;   0x4f0a..0x4f0e  (4 bytes)
DATA_trozo_4F0A:
	defb 022h,048h,003h,006h	; 4f0a

; ----------------------------------------------------------------------
; DATOS trozo_4F0E: El dibujo 33, en X 824 y linea 48
;   0x4f0e..0x4f12  (4 bytes)
DATA_trozo_4F0E:
	defb 021h,038h,003h,006h	; 4f0e

; ----------------------------------------------------------------------
; DATOS trozo_4F12: El dibujo 45, en X 800 y linea 56, repetido
;   0x4f12..0x4f18  (6 bytes)
DATA_trozo_4F12:
	defb 02dh,020h,083h,007h,002h,001h	; 4f12

; ----------------------------------------------------------------------
; DATOS trozo_4F18: El dibujo 44, en X 848 y linea 40
;   0x4f18..0x4f1c  (4 bytes)
DATA_trozo_4F18:
	defb 02ch,050h,003h,005h	; 4f18

; ----------------------------------------------------------------------
; DATOS trozo_4F1C: El dibujo 45, en X 816 y linea 40
;   0x4f1c..0x4f20  (4 bytes)
DATA_trozo_4F1C:
	defb 02dh,030h,003h,005h	; 4f1c

; ----------------------------------------------------------------------
; DATOS trozo_4F20: El dibujo 44, en X 1112 y linea 80
;   0x4f20..0x4f24  (4 bytes)
DATA_trozo_4F20:
	defb 02ch,058h,004h,00ah	; 4f20

; ----------------------------------------------------------------------
; DATOS trozo_4F24: El dibujo 44, en X 1128 y linea 48
;   0x4f24..0x4f28  (4 bytes)
DATA_trozo_4F24:
	defb 02ch,068h,004h,006h	; 4f24

; ----------------------------------------------------------------------
; DATOS trozo_4F28: El dibujo 35, en X 1592 y linea 48
;   0x4f28..0x4f2c  (4 bytes)
DATA_trozo_4F28:
	defb 023h,038h,006h,006h	; 4f28

; ----------------------------------------------------------------------
; DATOS trozo_4F2C: El dibujo 36, en X 1600 y linea 48
;   0x4f2c..0x4f30  (4 bytes)
DATA_trozo_4F2C:
	defb 024h,040h,006h,006h	; 4f2c

; ----------------------------------------------------------------------
; DATOS trozo_4F30: El dibujo 33, en X 1616 y linea 32
;   0x4f30..0x4f34  (4 bytes)
DATA_trozo_4F30:
	defb 021h,050h,006h,004h	; 4f30

; ----------------------------------------------------------------------
; DATOS trozo_4F34: El dibujo 34, en X 1632 y linea 32
;   0x4f34..0x4f38  (4 bytes)
DATA_trozo_4F34:
	defb 022h,060h,006h,004h	; 4f34

; ----------------------------------------------------------------------
; DATOS trozo_4F38: El dibujo 11, en X 4400 y linea 32, repetido
;   0x4f38..0x4f3e  (6 bytes)
DATA_trozo_4F38:
	defb 00bh,030h,091h,004h,004h,008h	; 4f38

; ----------------------------------------------------------------------
; DATOS trozo_4F3E: El dibujo 10, en X 4496 y linea 96
;   0x4f3e..0x4f42  (4 bytes)
DATA_trozo_4F3E:
	defb 00ah,090h,011h,00ch	; 4f3e

; ----------------------------------------------------------------------
; DATOS trozo_4F42: El dibujo 8, en X 4528 y linea 96
;   0x4f42..0x4f46  (4 bytes)
DATA_trozo_4F42:
	defb 008h,0b0h,011h,00ch	; 4f42

; ----------------------------------------------------------------------
; DATOS trozo_4F46: El dibujo 8, en X 4592 y linea 96
;   0x4f46..0x4f4a  (4 bytes)
DATA_trozo_4F46:
	defb 008h,0f0h,011h,00ch	; 4f46

; ----------------------------------------------------------------------
; DATOS trozo_4F4A: El dibujo 10, en X 4616 y linea 104
;   0x4f4a..0x4f4e  (4 bytes)
DATA_trozo_4F4A:
	defb 00ah,008h,012h,00dh	; 4f4a

; ----------------------------------------------------------------------
; DATOS trozo_4F4E: El dibujo 8, en X 4648 y linea 96
;   0x4f4e..0x4f52  (4 bytes)
DATA_trozo_4F4E:
	defb 008h,028h,012h,00ch	; 4f4e

; ----------------------------------------------------------------------
; DATOS trozo_4F52: El dibujo 10, en X 4672 y linea 104
;   0x4f52..0x4f56  (4 bytes)
DATA_trozo_4F52:
	defb 00ah,040h,012h,00dh	; 4f52

; ----------------------------------------------------------------------
; DATOS trozo_4F56: El dibujo 8, en X 4704 y linea 96
;   0x4f56..0x4f5a  (4 bytes)
DATA_trozo_4F56:
	defb 008h,060h,012h,00ch	; 4f56

; ----------------------------------------------------------------------
; DATOS trozo_4F5A: El dibujo 0, en X 4728 y linea 32
;   0x4f5a..0x4f5e  (4 bytes)
DATA_trozo_4F5A:
	defb 000h,078h,012h,004h	; 4f5a

; ----------------------------------------------------------------------
; DATOS trozo_4F5E: El dibujo 4, en X 4728 y linea 104
;   0x4f5e..0x4f62  (4 bytes)
DATA_trozo_4F5E:
	defb 004h,078h,012h,00dh	; 4f5e

; ----------------------------------------------------------------------
; DATOS trozo_4F62: El dibujo 5, en X 4760 y linea 104
;   0x4f62..0x4f66  (4 bytes)
DATA_trozo_4F62:
	defb 005h,098h,012h,00dh	; 4f62

; ----------------------------------------------------------------------
; DATOS trozo_4F66: El dibujo 9, en X 4704 y linea 32, repetido
;   0x4f66..0x4f6c  (6 bytes)
DATA_trozo_4F66:
	defb 009h,060h,092h,004h,003h,008h	; 4f66

; ----------------------------------------------------------------------
; DATOS trozo_4F6C: El dibujo 9, en X 4592 y linea 32, repetido
;   0x4f6c..0x4f72  (6 bytes)
DATA_trozo_4F6C:
	defb 009h,0f0h,091h,004h,003h,008h	; 4f6c

; ----------------------------------------------------------------------
; DATOS trozo_4F72: El dibujo 9, en X 4496 y linea 32, repetido
;   0x4f72..0x4f78  (6 bytes)
DATA_trozo_4F72:
	defb 009h,090h,091h,004h,003h,008h	; 4f72

; ----------------------------------------------------------------------
; DATOS trozo_4F78: El dibujo 1, en X 4744 y linea 56, repetido
;   0x4f78..0x4f7e  (6 bytes)
DATA_trozo_4F78:
	defb 001h,088h,092h,007h,002h,006h	; 4f78

; ----------------------------------------------------------------------
; DATOS trozo_4F7E: El dibujo 2, en X 4768 y linea 32
;   0x4f7e..0x4f82  (4 bytes)
DATA_trozo_4F7E:
	defb 002h,0a0h,012h,004h	; 4f7e

; ----------------------------------------------------------------------
; DATOS trozo_4F82: El dibujo 3, en X 4760 y linea 56, repetido
;   0x4f82..0x4f88  (6 bytes)
DATA_trozo_4F82:
	defb 003h,098h,092h,007h,002h,006h	; 4f82

; ----------------------------------------------------------------------
; DATOS trozo_4F88: El dibujo 13, en X 4784 y linea 64
;   0x4f88..0x4f8c  (4 bytes)
DATA_trozo_4F88:
	defb 00dh,0b0h,012h,008h	; 4f88

; ----------------------------------------------------------------------
; DATOS trozo_4F8C: El dibujo 7, en X 4776 y linea 104
;   0x4f8c..0x4f90  (4 bytes)
DATA_trozo_4F8C:
	defb 007h,0a8h,012h,00dh	; 4f8c

; ----------------------------------------------------------------------
; DATOS trozo_4F90: El dibujo 12, en X 4784 y linea 56
;   0x4f90..0x4f94  (4 bytes)
DATA_trozo_4F90:
	defb 00ch,0b0h,012h,007h	; 4f90

; ----------------------------------------------------------------------
; DATOS trozo_4F94: El dibujo 11, en X 4616 y linea 8, repetido
;   0x4f94..0x4f9a  (6 bytes)
DATA_trozo_4F94:
	defb 00bh,008h,092h,001h,004h,00ch	; 4f94

; ----------------------------------------------------------------------
; DATOS trozo_4F9A: El dibujo 9, en X 4648 y linea 32, repetido
;   0x4f9a..0x4fa0  (6 bytes)
DATA_trozo_4F9A:
	defb 009h,028h,092h,004h,003h,008h	; 4f9a

; ----------------------------------------------------------------------
; DATOS trozo_4FA0: El dibujo 11, en X 4672 y linea 8
;   0x4fa0..0x4fa4  (4 bytes)
DATA_trozo_4FA0:
	defb 00bh,040h,012h,001h	; 4fa0

; ----------------------------------------------------------------------
; DATOS trozo_4FA4: El dibujo 11, en X 4672 y linea 72
;   0x4fa4..0x4fa8  (4 bytes)
DATA_trozo_4FA4:
	defb 00bh,040h,012h,009h	; 4fa4

; ----------------------------------------------------------------------
; DATOS trozo_4FA8: El dibujo 9, en X 4672 y linea 40
;   0x4fa8..0x4fac  (4 bytes)
DATA_trozo_4FA8:
	defb 009h,040h,012h,005h	; 4fa8

; ----------------------------------------------------------------------
; DATOS trozo_4FAC: El dibujo 9, en X 4528 y linea 32, repetido
;   0x4fac..0x4fb2  (6 bytes)
DATA_trozo_4FAC:
	defb 009h,0b0h,091h,004h,003h,008h	; 4fac

; ----------------------------------------------------------------------
; DATOS trozo_4FB2: El dibujo 11, en X 4560 y linea 32, repetido
;   0x4fb2..0x4fb8  (6 bytes)
DATA_trozo_4FB2:
	defb 00bh,0d0h,091h,004h,004h,008h	; 4fb2

; ----------------------------------------------------------------------
; DATOS trozo_4FB8: El dibujo 45, en X 4448 y linea 48
;   0x4fb8..0x4fbc  (4 bytes)
DATA_trozo_4FB8:
	defb 02dh,060h,011h,006h	; 4fb8

; ----------------------------------------------------------------------
; DATOS trozo_4FBC: El dibujo 44, en X 4520 y linea 80
;   0x4fbc..0x4fc0  (4 bytes)
DATA_trozo_4FBC:
	defb 02ch,0a8h,011h,00ah	; 4fbc

; ----------------------------------------------------------------------
; DATOS trozo_4FC0: El dibujo 44, en X 4728 y linea 96
;   0x4fc0..0x4fc4  (4 bytes)
DATA_trozo_4FC0:
	defb 02ch,078h,012h,00ch	; 4fc0

; ----------------------------------------------------------------------
; DATOS trozo_4FC4: El dibujo 45, en X 4648 y linea 80
;   0x4fc4..0x4fc8  (4 bytes)
DATA_trozo_4FC4:
	defb 02dh,028h,012h,00ah	; 4fc4

; ----------------------------------------------------------------------
; DATOS trozo_4FC8: El dibujo 45, en X 4696 y linea 64
;   0x4fc8..0x4fcc  (4 bytes)
DATA_trozo_4FC8:
	defb 02dh,058h,012h,008h	; 4fc8

; ----------------------------------------------------------------------
; DATOS trozo_4FCC: El dibujo 45, en X 4776 y linea 88
;   0x4fcc..0x4fd0  (4 bytes)
DATA_trozo_4FCC:
	defb 02dh,0a8h,012h,00bh	; 4fcc

; ----------------------------------------------------------------------
; DATOS trozo_4FD0: El dibujo 35, en X 4432 y linea 56
;   0x4fd0..0x4fd4  (4 bytes)
DATA_trozo_4FD0:
	defb 023h,050h,011h,007h	; 4fd0

; ----------------------------------------------------------------------
; DATOS trozo_4FD4: El dibujo 36, en X 4440 y linea 56
;   0x4fd4..0x4fd8  (4 bytes)
DATA_trozo_4FD4:
	defb 024h,058h,011h,007h	; 4fd4

; ----------------------------------------------------------------------
; DATOS trozo_4FD8: El dibujo 33, en X 4456 y linea 40
;   0x4fd8..0x4fdc  (4 bytes)
DATA_trozo_4FD8:
	defb 021h,068h,011h,005h	; 4fd8

; ----------------------------------------------------------------------
; DATOS trozo_4FDC: El dibujo 34, en X 4472 y linea 40
;   0x4fdc..0x4fe0  (4 bytes)
DATA_trozo_4FDC:
	defb 022h,078h,011h,005h	; 4fdc

; ----------------------------------------------------------------------
; DATOS trozo_4FE0: El dibujo 45, en X 4432 y linea 48
;   0x4fe0..0x4fe4  (4 bytes)
DATA_trozo_4FE0:
	defb 02dh,050h,011h,006h	; 4fe0

; ----------------------------------------------------------------------
; DATOS trozo_4FE4: El dibujo 45, en X 4440 y linea 40
;   0x4fe4..0x4fe8  (4 bytes)
DATA_trozo_4FE4:
	defb 02dh,058h,011h,005h	; 4fe4

; ----------------------------------------------------------------------
; DATOS trozo_4FE8: El dibujo 9, en X 4216 y linea 8, repetido
;   0x4fe8..0x4fee  (6 bytes)
DATA_trozo_4FE8:
	defb 009h,078h,090h,001h,006h,018h	; 4fe8

; ----------------------------------------------------------------------
; DATOS trozo_4FEE: El dibujo 15, en X 4824 y linea 120
;   0x4fee..0x4ff2  (4 bytes)
DATA_trozo_4FEE:
	defb 00fh,0d8h,012h,00fh	; 4fee

; ----------------------------------------------------------------------
; DATOS trozo_4FF2: El dibujo 16, en X 4856 y linea 120
;   0x4ff2..0x4ff6  (4 bytes)
DATA_trozo_4FF2:
	defb 010h,0f8h,012h,00fh	; 4ff2

; ----------------------------------------------------------------------
; DATOS trozo_4FF6: El dibujo 17, en X 4872 y linea 128
;   0x4ff6..0x4ffa  (4 bytes)
DATA_trozo_4FF6:
	defb 011h,008h,013h,010h	; 4ff6

; ----------------------------------------------------------------------
; DATOS trozo_4FFA: El dibujo 11, en X 4872 y linea 32, repetido
;   0x4ffa..0x5000  (6 bytes)
DATA_trozo_4FFA:
	defb 00bh,008h,093h,004h,004h,00ch	; 4ffa

; ----------------------------------------------------------------------
; DATOS trozo_5000: El dibujo 9, en X 4904 y linea 32, repetido
;   0x5000..0x5006  (6 bytes)
DATA_trozo_5000:
	defb 009h,028h,093h,004h,003h,014h	; 5000

; ----------------------------------------------------------------------
; DATOS trozo_5006: El dibujo 18, en X 4904 y linea 136
;   0x5006..0x500a  (4 bytes)
DATA_trozo_5006:
	defb 012h,028h,013h,011h	; 5006

; ----------------------------------------------------------------------
; DATOS trozo_500A: El dibujo 20, en X 4880 y linea 144
;   0x500a..0x500e  (4 bytes)
DATA_trozo_500A:
	defb 014h,010h,013h,012h	; 500a

; ----------------------------------------------------------------------
; DATOS trozo_500E: El dibujo 19, en X 4864 y linea 152
;   0x500e..0x5012  (4 bytes)
DATA_trozo_500E:
	defb 013h,000h,013h,013h	; 500e

; ----------------------------------------------------------------------
; DATOS trozo_5012: El dibujo 21, en X 4832 y linea 160
;   0x5012..0x5016  (4 bytes)
DATA_trozo_5012:
	defb 015h,0e0h,012h,014h	; 5012

; ----------------------------------------------------------------------
; DATOS trozo_5016: El dibujo 11, en X 4928 y linea 32, repetido
;   0x5016..0x501c  (6 bytes)
DATA_trozo_5016:
	defb 00bh,040h,093h,004h,004h,014h	; 5016

; ----------------------------------------------------------------------
; DATOS trozo_501C: El dibujo 9, en X 4960 y linea 32, repetido
;   0x501c..0x5022  (6 bytes)
DATA_trozo_501C:
	defb 009h,060h,093h,004h,003h,014h	; 501c

; ----------------------------------------------------------------------
; DATOS trozo_5022: El dibujo 9, en X 5016 y linea 32, repetido
;   0x5022..0x5028  (6 bytes)
DATA_trozo_5022:
	defb 009h,098h,093h,004h,003h,014h	; 5022

; ----------------------------------------------------------------------
; DATOS trozo_5028: El dibujo 11, en X 4984 y linea 32, repetido
;   0x5028..0x502e  (6 bytes)
DATA_trozo_5028:
	defb 00bh,078h,093h,004h,004h,014h	; 5028

; ----------------------------------------------------------------------
; DATOS trozo_502E: El dibujo 27, en X 5072 y linea 120
;   0x502e..0x5032  (4 bytes)
DATA_trozo_502E:
	defb 01bh,0d0h,013h,00fh	; 502e

; ----------------------------------------------------------------------
; DATOS trozo_5032: El dibujo 28, en X 5040 y linea 128
;   0x5032..0x5036  (4 bytes)
DATA_trozo_5032:
	defb 01ch,0b0h,013h,010h	; 5032

; ----------------------------------------------------------------------
; DATOS trozo_5036: El dibujo 29, en X 5032 y linea 136
;   0x5036..0x503a  (4 bytes)
DATA_trozo_5036:
	defb 01dh,0a8h,013h,011h	; 5036

; ----------------------------------------------------------------------
; DATOS trozo_503A: El dibujo 30, en X 5040 y linea 144
;   0x503a..0x503e  (4 bytes)
DATA_trozo_503A:
	defb 01eh,0b0h,013h,012h	; 503a

; ----------------------------------------------------------------------
; DATOS trozo_503E: El dibujo 31, en X 5064 y linea 152
;   0x503e..0x5042  (4 bytes)
DATA_trozo_503E:
	defb 01fh,0c8h,013h,013h	; 503e

; ----------------------------------------------------------------------
; DATOS trozo_5042: El dibujo 32, en X 5080 y linea 160
;   0x5042..0x5046  (4 bytes)
DATA_trozo_5042:
	defb 020h,0d8h,013h,014h	; 5042

; ----------------------------------------------------------------------
; DATOS trozo_5046: El dibujo 11, en X 5040 y linea 32, repetido
;   0x5046..0x504c  (6 bytes)
DATA_trozo_5046:
	defb 00bh,0b0h,093h,004h,004h,00ch	; 5046

; ----------------------------------------------------------------------
; DATOS trozo_504C: El dibujo 4, en X 5120 y linea 104
;   0x504c..0x5050  (4 bytes)
DATA_trozo_504C:
	defb 004h,000h,014h,00dh	; 504c

; ----------------------------------------------------------------------
; DATOS trozo_5050: El dibujo 0, en X 5120 y linea 32
;   0x5050..0x5054  (4 bytes)
DATA_trozo_5050:
	defb 000h,000h,014h,004h	; 5050

; ----------------------------------------------------------------------
; DATOS trozo_5054: El dibujo 1, en X 5136 y linea 56, repetido
;   0x5054..0x505a  (6 bytes)
DATA_trozo_5054:
	defb 001h,010h,094h,007h,002h,006h	; 5054

; ----------------------------------------------------------------------
; DATOS trozo_505A: El dibujo 2, en X 5160 y linea 32
;   0x505a..0x505e  (4 bytes)
DATA_trozo_505A:
	defb 002h,028h,014h,004h	; 505a

; ----------------------------------------------------------------------
; DATOS trozo_505E: El dibujo 3, en X 5152 y linea 56, repetido
;   0x505e..0x5064  (6 bytes)
DATA_trozo_505E:
	defb 003h,020h,094h,007h,002h,006h	; 505e

; ----------------------------------------------------------------------
; DATOS trozo_5064: El dibujo 5, en X 5152 y linea 104
;   0x5064..0x5068  (4 bytes)
DATA_trozo_5064:
	defb 005h,020h,014h,00dh	; 5064

; ----------------------------------------------------------------------
; DATOS trozo_5068: El dibujo 7, en X 5168 y linea 104
;   0x5068..0x506c  (4 bytes)
DATA_trozo_5068:
	defb 007h,030h,014h,00dh	; 5068

; ----------------------------------------------------------------------
; DATOS trozo_506C: El dibujo 13, en X 5176 y linea 64
;   0x506c..0x5070  (4 bytes)
DATA_trozo_506C:
	defb 00dh,038h,014h,008h	; 506c

; ----------------------------------------------------------------------
; DATOS trozo_5070: El dibujo 12, en X 5176 y linea 56
;   0x5070..0x5074  (4 bytes)
DATA_trozo_5070:
	defb 00ch,038h,014h,007h	; 5070

; ----------------------------------------------------------------------
; DATOS trozo_5074: El dibujo 10, en X 5192 y linea 88
;   0x5074..0x5078  (4 bytes)
DATA_trozo_5074:
	defb 00ah,048h,014h,00bh	; 5074

; ----------------------------------------------------------------------
; DATOS trozo_5078: El dibujo 11, en X 5288 y linea 24, repetido
;   0x5078..0x507e  (6 bytes)
DATA_trozo_5078:
	defb 00bh,0a8h,094h,003h,004h,008h	; 5078

; ----------------------------------------------------------------------
; DATOS trozo_507E: El dibujo 11, en X 5192 y linea 24, repetido
;   0x507e..0x5084  (6 bytes)
DATA_trozo_507E:
	defb 00bh,048h,094h,003h,004h,008h	; 507e

; ----------------------------------------------------------------------
; DATOS trozo_5084: El dibujo 45, en X 5240 y linea 40
;   0x5084..0x5088  (4 bytes)
DATA_trozo_5084:
	defb 02dh,078h,014h,005h	; 5084

; ----------------------------------------------------------------------
; DATOS trozo_5088: El dibujo 45, en X 4960 y linea 72
;   0x5088..0x508c  (4 bytes)
DATA_trozo_5088:
	defb 02dh,060h,013h,009h	; 5088

; ----------------------------------------------------------------------
; DATOS trozo_508C: El dibujo 44, en X 4952 y linea 128
;   0x508c..0x5090  (4 bytes)
DATA_trozo_508C:
	defb 02ch,058h,013h,010h	; 508c

; ----------------------------------------------------------------------
; DATOS trozo_5090: El dibujo 44, en X 5008 y linea 96
;   0x5090..0x5094  (4 bytes)
DATA_trozo_5090:
	defb 02ch,090h,013h,00ch	; 5090

; ----------------------------------------------------------------------
; DATOS trozo_5094: El dibujo 44, en X 5064 y linea 64
;   0x5094..0x5098  (4 bytes)
DATA_trozo_5094:
	defb 02ch,0c8h,013h,008h	; 5094

; ----------------------------------------------------------------------
; DATOS trozo_5098: El dibujo 44, en X 4896 y linea 64
;   0x5098..0x509c  (4 bytes)
DATA_trozo_5098:
	defb 02ch,020h,013h,008h	; 5098

; ----------------------------------------------------------------------
; DATOS trozo_509C: El dibujo 35, en X 5224 y linea 48
;   0x509c..0x50a0  (4 bytes)
DATA_trozo_509C:
	defb 023h,068h,014h,006h	; 509c

; ----------------------------------------------------------------------
; DATOS trozo_50A0: El dibujo 36, en X 5232 y linea 48
;   0x50a0..0x50a4  (4 bytes)
DATA_trozo_50A0:
	defb 024h,070h,014h,006h	; 50a0

; ----------------------------------------------------------------------
; DATOS trozo_50A4: El dibujo 33, en X 5248 y linea 32
;   0x50a4..0x50a8  (4 bytes)
DATA_trozo_50A4:
	defb 021h,080h,014h,004h	; 50a4

; ----------------------------------------------------------------------
; DATOS trozo_50A8: El dibujo 34, en X 5264 y linea 32
;   0x50a8..0x50ac  (4 bytes)
DATA_trozo_50A8:
	defb 022h,090h,014h,004h	; 50a8

; ----------------------------------------------------------------------
; DATOS trozo_50AC: El dibujo 9, en X 4800 y linea 32, repetido
;   0x50ac..0x50b2  (6 bytes)
DATA_trozo_50AC:
	defb 009h,0c0h,092h,004h,003h,008h	; 50ac

; ----------------------------------------------------------------------
; DATOS trozo_50B2: El dibujo 8, en X 4800 y linea 96
;   0x50b2..0x50b6  (4 bytes)
DATA_trozo_50B2:
	defb 008h,0c0h,012h,00ch	; 50b2

; ----------------------------------------------------------------------
; DATOS trozo_50B6: El dibujo 9, en X 4848 y linea 24, repetido
;   0x50b6..0x50bc  (6 bytes)
DATA_trozo_50B6:
	defb 009h,0f0h,092h,003h,003h,00ch	; 50b6

; ----------------------------------------------------------------------
; DATOS trozo_50BC: El dibujo 9, en X 4824 y linea 24, repetido
;   0x50bc..0x50c2  (6 bytes)
DATA_trozo_50BC:
	defb 009h,0d8h,092h,003h,003h,00ch	; 50bc

; ----------------------------------------------------------------------
; DATOS trozo_50C2: El dibujo 9, en X 5072 y linea 24, repetido
;   0x50c2..0x50c8  (6 bytes)
DATA_trozo_50C2:
	defb 009h,0d0h,093h,003h,006h,00ch	; 50c2

; ----------------------------------------------------------------------
; DATOS trozo_50C8: El dibujo 23, en X 4800 y linea 168
;   0x50c8..0x50cc  (4 bytes)
DATA_trozo_50C8:
	defb 017h,0c0h,012h,015h	; 50c8

; ----------------------------------------------------------------------
; DATOS trozo_50CC: El dibujo 10, en X 5288 y linea 88
;   0x50cc..0x50d0  (4 bytes)
DATA_trozo_50CC:
	defb 00ah,0a8h,014h,00bh	; 50cc

; ----------------------------------------------------------------------
; DATOS trozo_50D0: El dibujo 45, en X 5168 y linea 88
;   0x50d0..0x50d4  (4 bytes)
DATA_trozo_50D0:
	defb 02dh,030h,014h,00bh	; 50d0

; ----------------------------------------------------------------------
; DATOS trozo_50D4: El dibujo 45, en X 5120 y linea 56
;   0x50d4..0x50d8  (4 bytes)
DATA_trozo_50D4:
	defb 02dh,000h,014h,007h	; 50d4

; ----------------------------------------------------------------------
; DATOS trozo_50D8: El dibujo 44, en X 5120 y linea 96
;   0x50d8..0x50dc  (4 bytes)
DATA_trozo_50D8:
	defb 02ch,000h,014h,00ch	; 50d8

; ----------------------------------------------------------------------
; DATOS trozo_50DC: El dibujo 44, en X 48 y linea 48
;   0x50dc..0x50e0  (4 bytes)
DATA_trozo_50DC:
	defb 02ch,030h,000h,006h	; 50dc

; ----------------------------------------------------------------------
; DATOS trozo_50E0: El dibujo 8, en X 5320 y linea 96
;   0x50e0..0x50e4  (4 bytes)
DATA_trozo_50E0:
	defb 008h,0c8h,014h,00ch	; 50e0

; ----------------------------------------------------------------------
; DATOS trozo_50E4: El dibujo 14, en X 5400 y linea 96
;   0x50e4..0x50e8  (4 bytes)
DATA_trozo_50E4:
	defb 00eh,018h,015h,00ch	; 50e4

; ----------------------------------------------------------------------
; DATOS trozo_50E8: El dibujo 8, en X 5376 y linea 96
;   0x50e8..0x50ec  (4 bytes)
DATA_trozo_50E8:
	defb 008h,000h,015h,00ch	; 50e8

; ----------------------------------------------------------------------
; DATOS trozo_50EC: El dibujo 10, en X 5344 y linea 104
;   0x50ec..0x50f0  (4 bytes)
DATA_trozo_50EC:
	defb 00ah,0e0h,014h,00dh	; 50ec

; ----------------------------------------------------------------------
; DATOS trozo_50F0: El dibujo 8, en X 5416 y linea 88
;   0x50f0..0x50f4  (4 bytes)
DATA_trozo_50F0:
	defb 008h,028h,015h,00bh	; 50f0

; ----------------------------------------------------------------------
; DATOS trozo_50F4: El dibujo 8, en X 5440 y linea 104
;   0x50f4..0x50f8  (4 bytes)
DATA_trozo_50F4:
	defb 008h,040h,015h,00dh	; 50f4

; ----------------------------------------------------------------------
; DATOS trozo_50F8: El dibujo 14, en X 5408 y linea 88
;   0x50f8..0x50fc  (4 bytes)
DATA_trozo_50F8:
	defb 00eh,020h,015h,00bh	; 50f8

; ----------------------------------------------------------------------
; DATOS trozo_50FC: El dibujo 11, en X 5344 y linea 8, repetido
;   0x50fc..0x5102  (6 bytes)
DATA_trozo_50FC:
	defb 00bh,0e0h,094h,001h,004h,00ch	; 50fc

; ----------------------------------------------------------------------
; DATOS trozo_5102: El dibujo 9, en X 5320 y linea 32, repetido
;   0x5102..0x5108  (6 bytes)
DATA_trozo_5102:
	defb 009h,0c8h,094h,004h,003h,008h	; 5102

; ----------------------------------------------------------------------
; DATOS trozo_5108: El dibujo 9, en X 5440 y linea 8, repetido
;   0x5108..0x510e  (6 bytes)
DATA_trozo_5108:
	defb 009h,040h,095h,001h,003h,00ch	; 5108

; ----------------------------------------------------------------------
; DATOS trozo_510E: El dibujo 9, en X 5416 y linea 24, repetido
;   0x510e..0x5114  (6 bytes)
DATA_trozo_510E:
	defb 009h,028h,095h,003h,003h,008h	; 510e

; ----------------------------------------------------------------------
; DATOS trozo_5114: El dibujo 11, en X 5376 y linea 32, repetido
;   0x5114..0x511a  (6 bytes)
DATA_trozo_5114:
	defb 00bh,000h,095h,004h,004h,008h	; 5114

; ----------------------------------------------------------------------
; DATOS trozo_511A: El dibujo 44, en X 5408 y linea 80
;   0x511a..0x511e  (4 bytes)
DATA_trozo_511A:
	defb 02ch,020h,015h,00ah	; 511a

; ----------------------------------------------------------------------
; DATOS trozo_511E: El dibujo 10, en X 1680 y linea 96
;   0x511e..0x5122  (4 bytes)
DATA_trozo_511E:
	defb 00ah,090h,006h,00ch	; 511e

; ----------------------------------------------------------------------
; DATOS trozo_5122: El dibujo 8, en X 1712 y linea 96
;   0x5122..0x5126  (4 bytes)
DATA_trozo_5122:
	defb 008h,0b0h,006h,00ch	; 5122

; ----------------------------------------------------------------------
; DATOS trozo_5126: El dibujo 10, en X 1832 y linea 104
;   0x5126..0x512a  (4 bytes)
DATA_trozo_5126:
	defb 00ah,028h,007h,00dh	; 5126

; ----------------------------------------------------------------------
; DATOS trozo_512A: El dibujo 11, en X 1792 y linea 16, repetido
;   0x512a..0x5130  (6 bytes)
DATA_trozo_512A:
	defb 00bh,000h,087h,002h,004h,00ch	; 512a

; ----------------------------------------------------------------------
; DATOS trozo_5130: El dibujo 11, en X 1736 y linea 8, repetido
;   0x5130..0x5136  (6 bytes)
DATA_trozo_5130:
	defb 00bh,0c8h,086h,001h,004h,00ch	; 5130

; ----------------------------------------------------------------------
; DATOS trozo_5136: El dibujo 11, en X 1680 y linea 32, repetido
;   0x5136..0x513c  (6 bytes)
DATA_trozo_5136:
	defb 00bh,090h,086h,004h,004h,008h	; 5136

; ----------------------------------------------------------------------
; DATOS trozo_513C: El dibujo 11, en X 1888 y linea 16, repetido
;   0x513c..0x5142  (6 bytes)
DATA_trozo_513C:
	defb 00bh,060h,087h,002h,004h,00ch	; 513c

; ----------------------------------------------------------------------
; DATOS trozo_5142: El dibujo 9, en X 1864 y linea 8, repetido
;   0x5142..0x5148  (6 bytes)
DATA_trozo_5142:
	defb 009h,048h,087h,001h,003h,00ch	; 5142

; ----------------------------------------------------------------------
; DATOS trozo_5148: El dibujo 11, en X 1832 y linea 8, repetido
;   0x5148..0x514e  (6 bytes)
DATA_trozo_5148:
	defb 00bh,028h,087h,001h,004h,00ch	; 5148

; ----------------------------------------------------------------------
; DATOS trozo_514E: El dibujo 9, en X 1768 y linea 8, repetido
;   0x514e..0x5154  (6 bytes)
DATA_trozo_514E:
	defb 009h,0e8h,086h,001h,003h,00ch	; 514e

; ----------------------------------------------------------------------
; DATOS trozo_5154: El dibujo 9, en X 1712 y linea 32, repetido
;   0x5154..0x515a  (6 bytes)
DATA_trozo_5154:
	defb 009h,0b0h,086h,004h,003h,008h	; 5154

; ----------------------------------------------------------------------
; DATOS trozo_515A: El dibujo 9, en X 2104 y linea 8
;   0x515a..0x515e  (4 bytes)
DATA_trozo_515A:
	defb 009h,038h,008h,001h	; 515a

; ----------------------------------------------------------------------
; DATOS trozo_515E: El dibujo 10, en X 1952 y linea 48
;   0x515e..0x5162  (4 bytes)
DATA_trozo_515E:
	defb 00ah,0a0h,007h,006h	; 515e

; ----------------------------------------------------------------------
; DATOS trozo_5162: El dibujo 8, en X 1984 y linea 48
;   0x5162..0x5166  (4 bytes)
DATA_trozo_5162:
	defb 008h,0c0h,007h,006h	; 5162

; ----------------------------------------------------------------------
; DATOS trozo_5166: El dibujo 14, en X 2008 y linea 48
;   0x5166..0x516a  (4 bytes)
DATA_trozo_5166:
	defb 00eh,0d8h,007h,006h	; 5166

; ----------------------------------------------------------------------
; DATOS trozo_516A: El dibujo 14, en X 2048 y linea 40
;   0x516a..0x516e  (4 bytes)
DATA_trozo_516A:
	defb 00eh,000h,008h,005h	; 516a

; ----------------------------------------------------------------------
; DATOS trozo_516E: El dibujo 14, en X 2016 y linea 40
;   0x516e..0x5172  (4 bytes)
DATA_trozo_516E:
	defb 00eh,0e0h,007h,005h	; 516e

; ----------------------------------------------------------------------
; DATOS trozo_5172: El dibujo 3, en X 1936 y linea 24, repetido
;   0x5172..0x5178  (6 bytes)
DATA_trozo_5172:
	defb 003h,090h,087h,003h,002h,004h	; 5172

; ----------------------------------------------------------------------
; DATOS trozo_5178: El dibujo 11, en X 1952 y linea 16
;   0x5178..0x517c  (4 bytes)
DATA_trozo_5178:
	defb 00bh,0a0h,007h,002h	; 5178

; ----------------------------------------------------------------------
; DATOS trozo_517C: El dibujo 9, en X 1984 y linea 16
;   0x517c..0x5180  (4 bytes)
DATA_trozo_517C:
	defb 009h,0c0h,007h,002h	; 517c

; ----------------------------------------------------------------------
; DATOS trozo_5180: El dibujo 9, en X 2024 y linea 8
;   0x5180..0x5184  (4 bytes)
DATA_trozo_5180:
	defb 009h,0e8h,007h,001h	; 5180

; ----------------------------------------------------------------------
; DATOS trozo_5184: El dibujo 45, en X 2056 y linea 32
;   0x5184..0x5188  (4 bytes)
DATA_trozo_5184:
	defb 02dh,008h,008h,004h	; 5184

; ----------------------------------------------------------------------
; DATOS trozo_5188: El dibujo 44, en X 2008 y linea 40
;   0x5188..0x518c  (4 bytes)
DATA_trozo_5188:
	defb 02ch,0d8h,007h,005h	; 5188

; ----------------------------------------------------------------------
; DATOS trozo_518C: El dibujo 3, en X 2088 y linea 24
;   0x518c..0x5190  (4 bytes)
DATA_trozo_518C:
	defb 003h,028h,008h,003h	; 518c

; ----------------------------------------------------------------------
; DATOS trozo_5190: El dibujo 11, en X 2232 y linea 16, repetido
;   0x5190..0x5196  (6 bytes)
DATA_trozo_5190:
	defb 00bh,0b8h,088h,002h,004h,014h	; 5190

; ----------------------------------------------------------------------
; DATOS trozo_5196: El dibujo 9, en X 2296 y linea 32, repetido
;   0x5196..0x519c  (6 bytes)
DATA_trozo_5196:
	defb 009h,0f8h,088h,004h,003h,014h	; 5196

; ----------------------------------------------------------------------
; DATOS trozo_519C: El dibujo 11, en X 2264 y linea 32, repetido
;   0x519c..0x51a2  (6 bytes)
DATA_trozo_519C:
	defb 00bh,0d8h,088h,004h,004h,014h	; 519c

; ----------------------------------------------------------------------
; DATOS trozo_51A2: El dibujo 27, en X 2352 y linea 120
;   0x51a2..0x51a6  (4 bytes)
DATA_trozo_51A2:
	defb 01bh,030h,009h,00fh	; 51a2

; ----------------------------------------------------------------------
; DATOS trozo_51A6: El dibujo 28, en X 2320 y linea 128
;   0x51a6..0x51aa  (4 bytes)
DATA_trozo_51A6:
	defb 01ch,010h,009h,010h	; 51a6

; ----------------------------------------------------------------------
; DATOS trozo_51AA: El dibujo 29, en X 2312 y linea 136
;   0x51aa..0x51ae  (4 bytes)
DATA_trozo_51AA:
	defb 01dh,008h,009h,011h	; 51aa

; ----------------------------------------------------------------------
; DATOS trozo_51AE: El dibujo 30, en X 2320 y linea 144
;   0x51ae..0x51b2  (4 bytes)
DATA_trozo_51AE:
	defb 01eh,010h,009h,012h	; 51ae

; ----------------------------------------------------------------------
; DATOS trozo_51B2: El dibujo 31, en X 2344 y linea 152
;   0x51b2..0x51b6  (4 bytes)
DATA_trozo_51B2:
	defb 01fh,028h,009h,013h	; 51b2

; ----------------------------------------------------------------------
; DATOS trozo_51B6: El dibujo 32, en X 2360 y linea 160
;   0x51b6..0x51ba  (4 bytes)
DATA_trozo_51B6:
	defb 020h,038h,009h,014h	; 51b6

; ----------------------------------------------------------------------
; DATOS trozo_51BA: El dibujo 9, en X 2352 y linea 24, repetido
;   0x51ba..0x51c0  (6 bytes)
DATA_trozo_51BA:
	defb 009h,030h,089h,003h,006h,00ch	; 51ba

; ----------------------------------------------------------------------
; DATOS trozo_51C0: El dibujo 4, en X 2480 y linea 104
;   0x51c0..0x51c4  (4 bytes)
DATA_trozo_51C0:
	defb 004h,0b0h,009h,00dh	; 51c0

; ----------------------------------------------------------------------
; DATOS trozo_51C4: El dibujo 1, en X 2496 y linea 56, repetido
;   0x51c4..0x51ca  (6 bytes)
DATA_trozo_51C4:
	defb 001h,0c0h,089h,007h,002h,006h	; 51c4

; ----------------------------------------------------------------------
; DATOS trozo_51CA: El dibujo 44, en X 2256 y linea 80
;   0x51ca..0x51ce  (4 bytes)
DATA_trozo_51CA:
	defb 02ch,0d0h,008h,00ah	; 51ca

; ----------------------------------------------------------------------
; DATOS trozo_51CE: El dibujo 44, en X 2344 y linea 64
;   0x51ce..0x51d2  (4 bytes)
DATA_trozo_51CE:
	defb 02ch,028h,009h,008h	; 51ce

; ----------------------------------------------------------------------
; DATOS trozo_51D2: El dibujo 11, en X 2176 y linea 120, repetido
;   0x51d2..0x51d8  (6 bytes)
DATA_trozo_51D2:
	defb 00bh,080h,088h,00fh,004h,008h	; 51d2

; ----------------------------------------------------------------------
; DATOS trozo_51D8: El dibujo 9, en X 2152 y linea 128, repetido
;   0x51d8..0x51de  (6 bytes)
DATA_trozo_51D8:
	defb 009h,068h,088h,010h,003h,008h	; 51d8

; ----------------------------------------------------------------------
; DATOS trozo_51DE: El dibujo 37, en X 2392 y linea 168
;   0x51de..0x51e2  (4 bytes)
DATA_trozo_51DE:
	defb 025h,058h,009h,015h	; 51de

; ----------------------------------------------------------------------
; DATOS trozo_51E2: El dibujo 37, en X 1480 y linea 168
;   0x51e2..0x51e6  (4 bytes)
DATA_trozo_51E2:
	defb 025h,0c8h,005h,015h	; 51e2

; ----------------------------------------------------------------------
; DATOS trozo_51E6: El dibujo 8, en X 2400 y linea 96
;   0x51e6..0x51ea  (4 bytes)
DATA_trozo_51E6:
	defb 008h,060h,009h,00ch	; 51e6

; ----------------------------------------------------------------------
; DATOS trozo_51EA: El dibujo 9, en X 2400 y linea 32, repetido
;   0x51ea..0x51f0  (6 bytes)
DATA_trozo_51EA:
	defb 009h,060h,089h,004h,003h,008h	; 51ea

; ----------------------------------------------------------------------
; DATOS trozo_51F0: El dibujo 10, en X 2424 y linea 104
;   0x51f0..0x51f4  (4 bytes)
DATA_trozo_51F0:
	defb 00ah,078h,009h,00dh	; 51f0

; ----------------------------------------------------------------------
; DATOS trozo_51F4: El dibujo 8, en X 2456 y linea 96
;   0x51f4..0x51f8  (4 bytes)
DATA_trozo_51F4:
	defb 008h,098h,009h,00ch	; 51f4

; ----------------------------------------------------------------------
; DATOS trozo_51F8: El dibujo 9, en X 2456 y linea 32, repetido
;   0x51f8..0x51fe  (6 bytes)
DATA_trozo_51F8:
	defb 009h,098h,089h,004h,003h,008h	; 51f8

; ----------------------------------------------------------------------
; DATOS trozo_51FE: El dibujo 11, en X 2424 y linea 8, repetido
;   0x51fe..0x5204  (6 bytes)
DATA_trozo_51FE:
	defb 00bh,078h,089h,001h,004h,00ch	; 51fe

; ----------------------------------------------------------------------
; DATOS trozo_5204: El dibujo 0, en X 2480 y linea 32
;   0x5204..0x5208  (4 bytes)
DATA_trozo_5204:
	defb 000h,0b0h,009h,004h	; 5204

; ----------------------------------------------------------------------
; DATOS trozo_5208: El dibujo 5, en X 2512 y linea 104
;   0x5208..0x520c  (4 bytes)
DATA_trozo_5208:
	defb 005h,0d0h,009h,00dh	; 5208

; ----------------------------------------------------------------------
; DATOS trozo_520C: El dibujo 3, en X 2512 y linea 56, repetido
;   0x520c..0x5212  (6 bytes)
DATA_trozo_520C:
	defb 003h,0d0h,089h,007h,002h,006h	; 520c

; ----------------------------------------------------------------------
; DATOS trozo_5212: El dibujo 2, en X 2520 y linea 32
;   0x5212..0x5216  (4 bytes)
DATA_trozo_5212:
	defb 002h,0d8h,009h,004h	; 5212

; ----------------------------------------------------------------------
; DATOS trozo_5216: El dibujo 12, en X 2536 y linea 56
;   0x5216..0x521a  (4 bytes)
DATA_trozo_5216:
	defb 00ch,0e8h,009h,007h	; 5216

; ----------------------------------------------------------------------
; DATOS trozo_521A: El dibujo 13, en X 2536 y linea 64
;   0x521a..0x521e  (4 bytes)
DATA_trozo_521A:
	defb 00dh,0e8h,009h,008h	; 521a

; ----------------------------------------------------------------------
; DATOS trozo_521E: El dibujo 7, en X 2528 y linea 104
;   0x521e..0x5222  (4 bytes)
DATA_trozo_521E:
	defb 007h,0e0h,009h,00dh	; 521e

; ----------------------------------------------------------------------
; DATOS trozo_5222: El dibujo 9, en X 2552 y linea 32, repetido
;   0x5222..0x5228  (6 bytes)
DATA_trozo_5222:
	defb 009h,0f8h,089h,004h,003h,008h	; 5222

; ----------------------------------------------------------------------
; DATOS trozo_5228: El dibujo 8, en X 2552 y linea 96
;   0x5228..0x522c  (4 bytes)
DATA_trozo_5228:
	defb 008h,0f8h,009h,00ch	; 5228

; ----------------------------------------------------------------------
; DATOS trozo_522C: El dibujo 9, en X 2608 y linea 8, repetido
;   0x522c..0x5232  (6 bytes)
DATA_trozo_522C:
	defb 009h,030h,08ah,001h,003h,00ch	; 522c

; ----------------------------------------------------------------------
; DATOS trozo_5232: El dibujo 9, en X 2672 y linea 16, repetido
;   0x5232..0x5238  (6 bytes)
DATA_trozo_5232:
	defb 009h,070h,08ah,002h,003h,00ch	; 5232

; ----------------------------------------------------------------------
; DATOS trozo_5238: El dibujo 11, en X 2640 y linea 8, repetido
;   0x5238..0x523e  (6 bytes)
DATA_trozo_5238:
	defb 00bh,050h,08ah,001h,004h,00ch	; 5238

; ----------------------------------------------------------------------
; DATOS trozo_523E: El dibujo 11, en X 2704 y linea 16, repetido
;   0x523e..0x5244  (6 bytes)
DATA_trozo_523E:
	defb 00bh,090h,08ah,002h,004h,00ch	; 523e

; ----------------------------------------------------------------------
; DATOS trozo_5244: El dibujo 10, en X 2576 y linea 104
;   0x5244..0x5248  (4 bytes)
DATA_trozo_5244:
	defb 00ah,010h,00ah,00dh	; 5244

; ----------------------------------------------------------------------
; DATOS trozo_5248: El dibujo 10, en X 2640 y linea 104
;   0x5248..0x524c  (4 bytes)
DATA_trozo_5248:
	defb 00ah,050h,00ah,00dh	; 5248

; ----------------------------------------------------------------------
; DATOS trozo_524C: El dibujo 10, en X 2704 y linea 112
;   0x524c..0x5250  (4 bytes)
DATA_trozo_524C:
	defb 00ah,090h,00ah,00eh	; 524c

; ----------------------------------------------------------------------
; DATOS trozo_5250: El dibujo 10, en X 2800 y linea 112
;   0x5250..0x5254  (4 bytes)
DATA_trozo_5250:
	defb 00ah,0f0h,00ah,00eh	; 5250

; ----------------------------------------------------------------------
; DATOS trozo_5254: El dibujo 8, en X 2608 y linea 104
;   0x5254..0x5258  (4 bytes)
DATA_trozo_5254:
	defb 008h,030h,00ah,00dh	; 5254

; ----------------------------------------------------------------------
; DATOS trozo_5258: El dibujo 8, en X 2672 y linea 112
;   0x5258..0x525c  (4 bytes)
DATA_trozo_5258:
	defb 008h,070h,00ah,00eh	; 5258

; ----------------------------------------------------------------------
; DATOS trozo_525C: El dibujo 14, en X 2696 y linea 112
;   0x525c..0x5260  (4 bytes)
DATA_trozo_525C:
	defb 00eh,088h,00ah,00eh	; 525c

; ----------------------------------------------------------------------
; DATOS trozo_5260: El dibujo 14, en X 2632 y linea 104
;   0x5260..0x5264  (4 bytes)
DATA_trozo_5260:
	defb 00eh,048h,00ah,00dh	; 5260

; ----------------------------------------------------------------------
; DATOS trozo_5264: El dibujo 11, en X 2576 y linea 8, repetido
;   0x5264..0x526a  (6 bytes)
DATA_trozo_5264:
	defb 00bh,010h,08ah,001h,004h,00ch	; 5264

; ----------------------------------------------------------------------
; DATOS trozo_526A: El dibujo 44, en X 2632 y linea 96
;   0x526a..0x526e  (4 bytes)
DATA_trozo_526A:
	defb 02ch,048h,00ah,00ch	; 526a

; ----------------------------------------------------------------------
; DATOS trozo_526E: El dibujo 44, en X 2784 y linea 40
;   0x526e..0x5272  (4 bytes)
DATA_trozo_526E:
	defb 02ch,0e0h,00ah,005h	; 526e

; ----------------------------------------------------------------------
; DATOS trozo_5272: El dibujo 44, en X 2480 y linea 96
;   0x5272..0x5276  (4 bytes)
DATA_trozo_5272:
	defb 02ch,0b0h,009h,00ch	; 5272

; ----------------------------------------------------------------------
; DATOS trozo_5276: El dibujo 45, en X 2696 y linea 56
;   0x5276..0x527a  (4 bytes)
DATA_trozo_5276:
	defb 02dh,088h,00ah,007h	; 5276

; ----------------------------------------------------------------------
; DATOS trozo_527A: El dibujo 45, en X 2752 y linea 64
;   0x527a..0x527e  (4 bytes)
DATA_trozo_527A:
	defb 02dh,0c0h,00ah,008h	; 527a

; ----------------------------------------------------------------------
; DATOS trozo_527E: El dibujo 45, en X 2752 y linea 56
;   0x527e..0x5282  (4 bytes)
DATA_trozo_527E:
	defb 02dh,0c0h,00ah,007h	; 527e

; ----------------------------------------------------------------------
; DATOS trozo_5282: El dibujo 35, en X 2736 y linea 72
;   0x5282..0x5286  (4 bytes)
DATA_trozo_5282:
	defb 023h,0b0h,00ah,009h	; 5282

; ----------------------------------------------------------------------
; DATOS trozo_5286: El dibujo 36, en X 2744 y linea 72
;   0x5286..0x528a  (4 bytes)
DATA_trozo_5286:
	defb 024h,0b8h,00ah,009h	; 5286

; ----------------------------------------------------------------------
; DATOS trozo_528A: El dibujo 33, en X 2760 y linea 56
;   0x528a..0x528e  (4 bytes)
DATA_trozo_528A:
	defb 021h,0c8h,00ah,007h	; 528a

; ----------------------------------------------------------------------
; DATOS trozo_528E: El dibujo 34, en X 2776 y linea 56
;   0x528e..0x5292  (4 bytes)
DATA_trozo_528E:
	defb 022h,0d8h,00ah,007h	; 528e

; ----------------------------------------------------------------------
; DATOS trozo_5292: El dibujo 44, en X 2632 y linea 48
;   0x5292..0x5296  (4 bytes)
DATA_trozo_5292:
	defb 02ch,048h,00ah,006h	; 5292

; ----------------------------------------------------------------------
; DATOS trozo_5296: El dibujo 45, en X 2536 y linea 88
;   0x5296..0x529a  (4 bytes)
DATA_trozo_5296:
	defb 02dh,0e8h,009h,00bh	; 5296

; ----------------------------------------------------------------------
; DATOS trozo_529A: El dibujo 11, en X 2800 y linea 16, repetido
;   0x529a..0x52a0  (6 bytes)
DATA_trozo_529A:
	defb 00bh,0f0h,08ah,002h,004h,00ch	; 529a

; ----------------------------------------------------------------------
; DATOS trozo_52A0: El dibujo 44, en X 2768 y linea 48
;   0x52a0..0x52a4  (4 bytes)
DATA_trozo_52A0:
	defb 02ch,0d0h,00ah,006h	; 52a0

; ----------------------------------------------------------------------
; DATOS trozo_52A4: El dibujo 4, en X 2880 y linea 104
;   0x52a4..0x52a8  (4 bytes)
DATA_trozo_52A4:
	defb 004h,040h,00bh,00dh	; 52a4

; ----------------------------------------------------------------------
; DATOS trozo_52A8: El dibujo 6, en X 2912 y linea 104
;   0x52a8..0x52ac  (4 bytes)
DATA_trozo_52A8:
	defb 006h,060h,00bh,00dh	; 52a8

; ----------------------------------------------------------------------
; DATOS trozo_52AC: El dibujo 5, en X 2928 y linea 104
;   0x52ac..0x52b0  (4 bytes)
DATA_trozo_52AC:
	defb 005h,070h,00bh,00dh	; 52ac

; ----------------------------------------------------------------------
; DATOS trozo_52B0: El dibujo 1, en X 2896 y linea 56, repetido
;   0x52b0..0x52b6  (6 bytes)
DATA_trozo_52B0:
	defb 001h,050h,08bh,007h,002h,006h	; 52b0

; ----------------------------------------------------------------------
; DATOS trozo_52B6: El dibujo 3, en X 2928 y linea 56, repetido
;   0x52b6..0x52bc  (6 bytes)
DATA_trozo_52B6:
	defb 003h,070h,08bh,007h,002h,006h	; 52b6

; ----------------------------------------------------------------------
; DATOS trozo_52BC: El dibujo 2, en X 2936 y linea 32
;   0x52bc..0x52c0  (4 bytes)
DATA_trozo_52BC:
	defb 002h,078h,00bh,004h	; 52bc

; ----------------------------------------------------------------------
; DATOS trozo_52C0: El dibujo 12, en X 2952 y linea 56
;   0x52c0..0x52c4  (4 bytes)
DATA_trozo_52C0:
	defb 00ch,088h,00bh,007h	; 52c0

; ----------------------------------------------------------------------
; DATOS trozo_52C4: El dibujo 13, en X 2952 y linea 64
;   0x52c4..0x52c8  (4 bytes)
DATA_trozo_52C4:
	defb 00dh,088h,00bh,008h	; 52c4

; ----------------------------------------------------------------------
; DATOS trozo_52C8: El dibujo 7, en X 2944 y linea 104
;   0x52c8..0x52cc  (4 bytes)
DATA_trozo_52C8:
	defb 007h,080h,00bh,00dh	; 52c8

; ----------------------------------------------------------------------
; DATOS trozo_52CC: El dibujo 8, en X 2856 y linea 96
;   0x52cc..0x52d0  (4 bytes)
DATA_trozo_52CC:
	defb 008h,028h,00bh,00ch	; 52cc

; ----------------------------------------------------------------------
; DATOS trozo_52D0: El dibujo 8, en X 2968 y linea 96
;   0x52d0..0x52d4  (4 bytes)
DATA_trozo_52D0:
	defb 008h,098h,00bh,00ch	; 52d0

; ----------------------------------------------------------------------
; DATOS trozo_52D4: El dibujo 15, en X 2992 y linea 120
;   0x52d4..0x52d8  (4 bytes)
DATA_trozo_52D4:
	defb 00fh,0b0h,00bh,00fh	; 52d4

; ----------------------------------------------------------------------
; DATOS trozo_52D8: El dibujo 16, en X 3024 y linea 120
;   0x52d8..0x52dc  (4 bytes)
DATA_trozo_52D8:
	defb 010h,0d0h,00bh,00fh	; 52d8

; ----------------------------------------------------------------------
; DATOS trozo_52DC: El dibujo 17, en X 3040 y linea 128
;   0x52dc..0x52e0  (4 bytes)
DATA_trozo_52DC:
	defb 011h,0e0h,00bh,010h	; 52dc

; ----------------------------------------------------------------------
; DATOS trozo_52E0: El dibujo 9, en X 2968 y linea 32, repetido
;   0x52e0..0x52e6  (6 bytes)
DATA_trozo_52E0:
	defb 009h,098h,08bh,004h,003h,008h	; 52e0

; ----------------------------------------------------------------------
; DATOS trozo_52E6: El dibujo 9, en X 2992 y linea 24, repetido
;   0x52e6..0x52ec  (6 bytes)
DATA_trozo_52E6:
	defb 009h,0b0h,08bh,003h,003h,00ch	; 52e6

; ----------------------------------------------------------------------
; DATOS trozo_52EC: El dibujo 11, en X 3040 y linea 32, repetido
;   0x52ec..0x52f2  (6 bytes)
DATA_trozo_52EC:
	defb 00bh,0e0h,08bh,004h,004h,00ch	; 52ec

; ----------------------------------------------------------------------
; DATOS trozo_52F2: El dibujo 9, en X 3016 y linea 24, repetido
;   0x52f2..0x52f8  (6 bytes)
DATA_trozo_52F2:
	defb 009h,0c8h,08bh,003h,003h,00ch	; 52f2

; ----------------------------------------------------------------------
; DATOS trozo_52F8: El dibujo 9, en X 3072 y linea 32, repetido
;   0x52f8..0x52fe  (6 bytes)
DATA_trozo_52F8:
	defb 009h,000h,08ch,004h,003h,014h	; 52f8

; ----------------------------------------------------------------------
; DATOS trozo_52FE: El dibujo 18, en X 3072 y linea 136
;   0x52fe..0x5302  (4 bytes)
DATA_trozo_52FE:
	defb 012h,000h,00ch,011h	; 52fe

; ----------------------------------------------------------------------
; DATOS trozo_5302: El dibujo 20, en X 3048 y linea 144
;   0x5302..0x5306  (4 bytes)
DATA_trozo_5302:
	defb 014h,0e8h,00bh,012h	; 5302

; ----------------------------------------------------------------------
; DATOS trozo_5306: El dibujo 19, en X 3032 y linea 152
;   0x5306..0x530a  (4 bytes)
DATA_trozo_5306:
	defb 013h,0d8h,00bh,013h	; 5306

; ----------------------------------------------------------------------
; DATOS trozo_530A: El dibujo 21, en X 3000 y linea 160
;   0x530a..0x530e  (4 bytes)
DATA_trozo_530A:
	defb 015h,0b8h,00bh,014h	; 530a

; ----------------------------------------------------------------------
; DATOS trozo_530E: El dibujo 11, en X 3096 y linea 32, repetido
;   0x530e..0x5314  (6 bytes)
DATA_trozo_530E:
	defb 00bh,018h,08ch,004h,004h,014h	; 530e

; ----------------------------------------------------------------------
; DATOS trozo_5314: El dibujo 9, en X 3128 y linea 32, repetido
;   0x5314..0x531a  (6 bytes)
DATA_trozo_5314:
	defb 009h,038h,08ch,004h,003h,014h	; 5314

; ----------------------------------------------------------------------
; DATOS trozo_531A: El dibujo 23, en X 2968 y linea 168
;   0x531a..0x531e  (4 bytes)
DATA_trozo_531A:
	defb 017h,098h,00bh,015h	; 531a

; ----------------------------------------------------------------------
; DATOS trozo_531E: El dibujo 11, en X 3152 y linea 32, repetido
;   0x531e..0x5324  (6 bytes)
DATA_trozo_531E:
	defb 00bh,050h,08ch,004h,004h,014h	; 531e

; ----------------------------------------------------------------------
; DATOS trozo_5324: El dibujo 45, en X 2944 y linea 88
;   0x5324..0x5328  (4 bytes)
DATA_trozo_5324:
	defb 02dh,080h,00bh,00bh	; 5324

; ----------------------------------------------------------------------
; DATOS trozo_5328: El dibujo 44, en X 2880 y linea 104
;   0x5328..0x532c  (4 bytes)
DATA_trozo_5328:
	defb 02ch,040h,00bh,00dh	; 5328

; ----------------------------------------------------------------------
; DATOS trozo_532C: El dibujo 45, en X 3120 y linea 64
;   0x532c..0x5330  (4 bytes)
DATA_trozo_532C:
	defb 02dh,030h,00ch,008h	; 532c

; ----------------------------------------------------------------------
; DATOS trozo_5330: El dibujo 44, en X 3232 y linea 64
;   0x5330..0x5334  (4 bytes)
DATA_trozo_5330:
	defb 02ch,0a0h,00ch,008h	; 5330

; ----------------------------------------------------------------------
; DATOS trozo_5334: El dibujo 44, en X 3064 y linea 176
;   0x5334..0x5338  (4 bytes)
DATA_trozo_5334:
	defb 02ch,0f8h,00bh,016h	; 5334

; ----------------------------------------------------------------------
; DATOS trozo_5338: El dibujo 44, en X 3176 y linea 128
;   0x5338..0x533c  (4 bytes)
DATA_trozo_5338:
	defb 02ch,068h,00ch,010h	; 5338

; ----------------------------------------------------------------------
; DATOS trozo_533C: El dibujo 44, en X 3064 y linea 96
;   0x533c..0x5340  (4 bytes)
DATA_trozo_533C:
	defb 02ch,0f8h,00bh,00ch	; 533c

; ----------------------------------------------------------------------
; DATOS trozo_5340: El dibujo 44, en X 2912 y linea 80
;   0x5340..0x5344  (4 bytes)
DATA_trozo_5340:
	defb 02ch,060h,00bh,00ah	; 5340

; ----------------------------------------------------------------------
; DATOS trozo_5344: El dibujo 44, en X 2928 y linea 48
;   0x5344..0x5348  (4 bytes)
DATA_trozo_5344:
	defb 02ch,070h,00bh,006h	; 5344

; ----------------------------------------------------------------------
; DATOS trozo_5348: El dibujo 0, en X 2880 y linea 32
;   0x5348..0x534c  (4 bytes)
DATA_trozo_5348:
	defb 000h,040h,00bh,004h	; 5348

; ----------------------------------------------------------------------
; DATOS trozo_534C: El dibujo 9, en X 2856 y linea 32, repetido
;   0x534c..0x5352  (6 bytes)
DATA_trozo_534C:
	defb 009h,028h,08bh,004h,003h,008h	; 534c

; ----------------------------------------------------------------------
; DATOS trozo_5352: El dibujo 9, en X 3184 y linea 32, repetido
;   0x5352..0x5358  (6 bytes)
DATA_trozo_5352:
	defb 009h,070h,08ch,004h,003h,014h	; 5352

; ----------------------------------------------------------------------
; DATOS trozo_5358: El dibujo 27, en X 3296 y linea 120
;   0x5358..0x535c  (4 bytes)
DATA_trozo_5358:
	defb 01bh,0e0h,00ch,00fh	; 5358

; ----------------------------------------------------------------------
; DATOS trozo_535C: El dibujo 28, en X 3264 y linea 128
;   0x535c..0x5360  (4 bytes)
DATA_trozo_535C:
	defb 01ch,0c0h,00ch,010h	; 535c

; ----------------------------------------------------------------------
; DATOS trozo_5360: El dibujo 29, en X 3256 y linea 136
;   0x5360..0x5364  (4 bytes)
DATA_trozo_5360:
	defb 01dh,0b8h,00ch,011h	; 5360

; ----------------------------------------------------------------------
; DATOS trozo_5364: El dibujo 30, en X 3264 y linea 144
;   0x5364..0x5368  (4 bytes)
DATA_trozo_5364:
	defb 01eh,0c0h,00ch,012h	; 5364

; ----------------------------------------------------------------------
; DATOS trozo_5368: El dibujo 31, en X 3288 y linea 152
;   0x5368..0x536c  (4 bytes)
DATA_trozo_5368:
	defb 01fh,0d8h,00ch,013h	; 5368

; ----------------------------------------------------------------------
; DATOS trozo_536C: El dibujo 32, en X 3304 y linea 160
;   0x536c..0x5370  (4 bytes)
DATA_trozo_536C:
	defb 020h,0e8h,00ch,014h	; 536c

; ----------------------------------------------------------------------
; DATOS trozo_5370: El dibujo 11, en X 3264 y linea 32, repetido
;   0x5370..0x5376  (6 bytes)
DATA_trozo_5370:
	defb 00bh,0c0h,08ch,004h,004h,00ch	; 5370

; ----------------------------------------------------------------------
; DATOS trozo_5376: El dibujo 9, en X 3296 y linea 24, repetido
;   0x5376..0x537c  (6 bytes)
DATA_trozo_5376:
	defb 009h,0e0h,08ch,003h,006h,00ch	; 5376

; ----------------------------------------------------------------------
; DATOS trozo_537C: El dibujo 4, en X 3344 y linea 104
;   0x537c..0x5380  (4 bytes)
DATA_trozo_537C:
	defb 004h,010h,00dh,00dh	; 537c

; ----------------------------------------------------------------------
; DATOS trozo_5380: El dibujo 0, en X 3344 y linea 32
;   0x5380..0x5384  (4 bytes)
DATA_trozo_5380:
	defb 000h,010h,00dh,004h	; 5380

; ----------------------------------------------------------------------
; DATOS trozo_5384: El dibujo 1, en X 3360 y linea 56, repetido
;   0x5384..0x538a  (6 bytes)
DATA_trozo_5384:
	defb 001h,020h,08dh,007h,002h,006h	; 5384

; ----------------------------------------------------------------------
; DATOS trozo_538A: El dibujo 2, en X 3384 y linea 32
;   0x538a..0x538e  (4 bytes)
DATA_trozo_538A:
	defb 002h,038h,00dh,004h	; 538a

; ----------------------------------------------------------------------
; DATOS trozo_538E: El dibujo 3, en X 3376 y linea 56, repetido
;   0x538e..0x5394  (6 bytes)
DATA_trozo_538E:
	defb 003h,030h,08dh,007h,002h,006h	; 538e

; ----------------------------------------------------------------------
; DATOS trozo_5394: El dibujo 5, en X 3376 y linea 104
;   0x5394..0x5398  (4 bytes)
DATA_trozo_5394:
	defb 005h,030h,00dh,00dh	; 5394

; ----------------------------------------------------------------------
; DATOS trozo_5398: El dibujo 7, en X 3392 y linea 104
;   0x5398..0x539c  (4 bytes)
DATA_trozo_5398:
	defb 007h,040h,00dh,00dh	; 5398

; ----------------------------------------------------------------------
; DATOS trozo_539C: El dibujo 13, en X 3400 y linea 64
;   0x539c..0x53a0  (4 bytes)
DATA_trozo_539C:
	defb 00dh,048h,00dh,008h	; 539c

; ----------------------------------------------------------------------
; DATOS trozo_53A0: El dibujo 12, en X 3400 y linea 56
;   0x53a0..0x53a4  (4 bytes)
DATA_trozo_53A0:
	defb 00ch,048h,00dh,007h	; 53a0

; ----------------------------------------------------------------------
; DATOS trozo_53A4: El dibujo 10, en X 3416 y linea 88
;   0x53a4..0x53a8  (4 bytes)
DATA_trozo_53A4:
	defb 00ah,058h,00dh,00bh	; 53a4

; ----------------------------------------------------------------------
; DATOS trozo_53A8: El dibujo 8, en X 3512 y linea 88
;   0x53a8..0x53ac  (4 bytes)
DATA_trozo_53A8:
	defb 008h,0b8h,00dh,00bh	; 53a8

; ----------------------------------------------------------------------
; DATOS trozo_53AC: El dibujo 10, en X 3592 y linea 104
;   0x53ac..0x53b0  (4 bytes)
DATA_trozo_53AC:
	defb 00ah,008h,00eh,00dh	; 53ac

; ----------------------------------------------------------------------
; DATOS trozo_53B0: El dibujo 10, en X 3648 y linea 112
;   0x53b0..0x53b4  (4 bytes)
DATA_trozo_53B0:
	defb 00ah,040h,00eh,00eh	; 53b0

; ----------------------------------------------------------------------
; DATOS trozo_53B4: El dibujo 10, en X 3744 y linea 112
;   0x53b4..0x53b8  (4 bytes)
DATA_trozo_53B4:
	defb 00ah,0a0h,00eh,00eh	; 53b4

; ----------------------------------------------------------------------
; DATOS trozo_53B8: El dibujo 8, en X 3624 y linea 104
;   0x53b8..0x53bc  (4 bytes)
DATA_trozo_53B8:
	defb 008h,028h,00eh,00dh	; 53b8

; ----------------------------------------------------------------------
; DATOS trozo_53BC: El dibujo 8, en X 3720 y linea 104
;   0x53bc..0x53c0  (4 bytes)
DATA_trozo_53BC:
	defb 008h,088h,00eh,00dh	; 53bc

; ----------------------------------------------------------------------
; DATOS trozo_53C0: El dibujo 11, en X 3416 y linea 56
;   0x53c0..0x53c4  (4 bytes)
DATA_trozo_53C0:
	defb 00bh,058h,00dh,007h	; 53c0

; ----------------------------------------------------------------------
; DATOS trozo_53C4: El dibujo 9, en X 3416 y linea 24
;   0x53c4..0x53c8  (4 bytes)
DATA_trozo_53C4:
	defb 009h,058h,00dh,003h	; 53c4

; ----------------------------------------------------------------------
; DATOS trozo_53C8: El dibujo 9, en X 3512 y linea 24, repetido
;   0x53c8..0x53ce  (6 bytes)
DATA_trozo_53C8:
	defb 009h,0b8h,08dh,003h,003h,008h	; 53c8

; ----------------------------------------------------------------------
; DATOS trozo_53CE: El dibujo 8, en X 3792 y linea 152
;   0x53ce..0x53d2  (4 bytes)
DATA_trozo_53CE:
	defb 008h,0d0h,00eh,013h	; 53ce

; ----------------------------------------------------------------------
; DATOS trozo_53D2: El dibujo 9, en X 3792 y linea 120
;   0x53d2..0x53d6  (4 bytes)
DATA_trozo_53D2:
	defb 009h,0d0h,00eh,00fh	; 53d2

; ----------------------------------------------------------------------
; DATOS trozo_53D6: El dibujo 11, en X 3816 y linea 128, repetido
;   0x53d6..0x53dc  (6 bytes)
DATA_trozo_53D6:
	defb 00bh,0e8h,08eh,010h,004h,008h	; 53d6

; ----------------------------------------------------------------------
; DATOS trozo_53DC: El dibujo 9, en X 3848 y linea 120, repetido
;   0x53dc..0x53e2  (6 bytes)
DATA_trozo_53DC:
	defb 009h,008h,08fh,00fh,003h,008h	; 53dc

; ----------------------------------------------------------------------
; DATOS trozo_53E2: El dibujo 11, en X 3872 y linea 128, repetido
;   0x53e2..0x53e8  (6 bytes)
DATA_trozo_53E2:
	defb 00bh,020h,08fh,010h,004h,008h	; 53e2

; ----------------------------------------------------------------------
; DATOS trozo_53E8: El dibujo 15, en X 3984 y linea 64
;   0x53e8..0x53ec  (4 bytes)
DATA_trozo_53E8:
	defb 00fh,090h,00fh,008h	; 53e8

; ----------------------------------------------------------------------
; DATOS trozo_53EC: El dibujo 16, en X 4016 y linea 64
;   0x53ec..0x53f0  (4 bytes)
DATA_trozo_53EC:
	defb 010h,0b0h,00fh,008h	; 53ec

; ----------------------------------------------------------------------
; DATOS trozo_53F0: El dibujo 17, en X 4032 y linea 72
;   0x53f0..0x53f4  (4 bytes)
DATA_trozo_53F0:
	defb 011h,0c0h,00fh,009h	; 53f0

; ----------------------------------------------------------------------
; DATOS trozo_53F4: El dibujo 20, en X 4040 y linea 88
;   0x53f4..0x53f8  (4 bytes)
DATA_trozo_53F4:
	defb 014h,0c8h,00fh,00bh	; 53f4

; ----------------------------------------------------------------------
; DATOS trozo_53F8: El dibujo 19, en X 4024 y linea 96
;   0x53f8..0x53fc  (4 bytes)
DATA_trozo_53F8:
	defb 013h,0b8h,00fh,00ch	; 53f8

; ----------------------------------------------------------------------
; DATOS trozo_53FC: El dibujo 21, en X 3992 y linea 104
;   0x53fc..0x5400  (4 bytes)
DATA_trozo_53FC:
	defb 015h,098h,00fh,00dh	; 53fc

; ----------------------------------------------------------------------
; DATOS trozo_5400: El dibujo 22, en X 3992 y linea 120
;   0x5400..0x5404  (4 bytes)
DATA_trozo_5400:
	defb 016h,098h,00fh,00fh	; 5400

; ----------------------------------------------------------------------
; DATOS trozo_5404: El dibujo 23, en X 3960 y linea 112
;   0x5404..0x5408  (4 bytes)
DATA_trozo_5404:
	defb 017h,078h,00fh,00eh	; 5404

; ----------------------------------------------------------------------
; DATOS trozo_5408: El dibujo 24, en X 3992 y linea 128
;   0x5408..0x540c  (4 bytes)
DATA_trozo_5408:
	defb 018h,098h,00fh,010h	; 5408

; ----------------------------------------------------------------------
; DATOS trozo_540C: El dibujo 25, en X 3960 y linea 120
;   0x540c..0x5410  (4 bytes)
DATA_trozo_540C:
	defb 019h,078h,00fh,00fh	; 540c

; ----------------------------------------------------------------------
; DATOS trozo_5410: El dibujo 26, en X 3960 y linea 144, repetido
;   0x5410..0x5416  (6 bytes)
DATA_trozo_5410:
	defb 01ah,078h,08fh,012h,003h,004h	; 5410

; ----------------------------------------------------------------------
; DATOS trozo_5416: El dibujo 9, en X 3904 y linea 120, repetido
;   0x5416..0x541c  (6 bytes)
DATA_trozo_5416:
	defb 009h,040h,08fh,00fh,003h,008h	; 5416

; ----------------------------------------------------------------------
; DATOS trozo_541C: El dibujo 11, en X 3928 y linea 128, repetido
;   0x541c..0x5422  (6 bytes)
DATA_trozo_541C:
	defb 00bh,058h,08fh,010h,004h,008h	; 541c

; ----------------------------------------------------------------------
; DATOS trozo_5422: El dibujo 9, en X 3984 y linea 32, repetido
;   0x5422..0x5428  (6 bytes)
DATA_trozo_5422:
	defb 009h,090h,08fh,004h,006h,004h	; 5422

; ----------------------------------------------------------------------
; DATOS trozo_5428: El dibujo 39, en X 3792 y linea 112
;   0x5428..0x542c  (4 bytes)
DATA_trozo_5428:
	defb 027h,0d0h,00eh,00eh	; 5428

; ----------------------------------------------------------------------
; DATOS trozo_542C: El dibujo 39, en X 3848 y linea 112
;   0x542c..0x5430  (4 bytes)
DATA_trozo_542C:
	defb 027h,008h,00fh,00eh	; 542c

; ----------------------------------------------------------------------
; DATOS trozo_5430: El dibujo 39, en X 3904 y linea 112
;   0x5430..0x5434  (4 bytes)
DATA_trozo_5430:
	defb 027h,040h,00fh,00eh	; 5430

; ----------------------------------------------------------------------
; DATOS trozo_5434: El dibujo 40, en X 3816 y linea 112
;   0x5434..0x5438  (4 bytes)
DATA_trozo_5434:
	defb 028h,0e8h,00eh,00eh	; 5434

; ----------------------------------------------------------------------
; DATOS trozo_5438: El dibujo 40, en X 3872 y linea 112
;   0x5438..0x543c  (4 bytes)
DATA_trozo_5438:
	defb 028h,020h,00fh,00eh	; 5438

; ----------------------------------------------------------------------
; DATOS trozo_543C: El dibujo 40, en X 3928 y linea 112
;   0x543c..0x5440  (4 bytes)
DATA_trozo_543C:
	defb 028h,058h,00fh,00eh	; 543c

; ----------------------------------------------------------------------
; DATOS trozo_5440: El dibujo 8, en X 3960 y linea 40
;   0x5440..0x5444  (4 bytes)
DATA_trozo_5440:
	defb 008h,078h,00fh,005h	; 5440

; ----------------------------------------------------------------------
; DATOS trozo_5444: El dibujo 8, en X 3880 y linea 40
;   0x5444..0x5448  (4 bytes)
DATA_trozo_5444:
	defb 008h,028h,00fh,005h	; 5444

; ----------------------------------------------------------------------
; DATOS trozo_5448: El dibujo 4, en X 3912 y linea 40
;   0x5448..0x544c  (4 bytes)
DATA_trozo_5448:
	defb 004h,048h,00fh,005h	; 5448

; ----------------------------------------------------------------------
; DATOS trozo_544C: El dibujo 1, en X 3928 y linea 24
;   0x544c..0x5450  (4 bytes)
DATA_trozo_544C:
	defb 001h,058h,00fh,003h	; 544c

; ----------------------------------------------------------------------
; DATOS trozo_5450: El dibujo 5, en X 3944 y linea 40
;   0x5450..0x5454  (4 bytes)
DATA_trozo_5450:
	defb 005h,068h,00fh,005h	; 5450

; ----------------------------------------------------------------------
; DATOS trozo_5454: El dibujo 41, en X 3776 y linea 120
;   0x5454..0x5458  (4 bytes)
DATA_trozo_5454:
	defb 029h,0c0h,00eh,00fh	; 5454

; ----------------------------------------------------------------------
; DATOS trozo_5458: El dibujo 42, en X 3776 y linea 104
;   0x5458..0x545c  (4 bytes)
DATA_trozo_5458:
	defb 02ah,0c0h,00eh,00dh	; 5458

; ----------------------------------------------------------------------
; DATOS trozo_545C: El dibujo 1, en X 3776 y linea 32, repetido
;   0x545c..0x5462  (6 bytes)
DATA_trozo_545C:
	defb 001h,0c0h,08eh,004h,002h,006h	; 545c

; ----------------------------------------------------------------------
; DATOS trozo_5462: El dibujo 5, en X 3792 y linea 56
;   0x5462..0x5466  (4 bytes)
DATA_trozo_5462:
	defb 005h,0d0h,00eh,007h	; 5462

; ----------------------------------------------------------------------
; DATOS trozo_5466: El dibujo 43, en X 3776 y linea 80
;   0x5466..0x546a  (4 bytes)
DATA_trozo_5466:
	defb 02bh,0c0h,00eh,00ah	; 5466

; ----------------------------------------------------------------------
; DATOS trozo_546A: El dibujo 18, en X 4064 y linea 80
;   0x546a..0x546e  (4 bytes)
DATA_trozo_546A:
	defb 012h,0e0h,00fh,00ah	; 546a

; ----------------------------------------------------------------------
; DATOS trozo_546E: El dibujo 45, en X 3464 y linea 40
;   0x546e..0x5472  (4 bytes)
DATA_trozo_546E:
	defb 02dh,088h,00dh,005h	; 546e

; ----------------------------------------------------------------------
; DATOS trozo_5472: El dibujo 44, en X 3288 y linea 64
;   0x5472..0x5476  (4 bytes)
DATA_trozo_5472:
	defb 02ch,0d8h,00ch,008h	; 5472

; ----------------------------------------------------------------------
; DATOS trozo_5476: El dibujo 35, en X 3448 y linea 48
;   0x5476..0x547a  (4 bytes)
DATA_trozo_5476:
	defb 023h,078h,00dh,006h	; 5476

; ----------------------------------------------------------------------
; DATOS trozo_547A: El dibujo 36, en X 3456 y linea 48
;   0x547a..0x547e  (4 bytes)
DATA_trozo_547A:
	defb 024h,080h,00dh,006h	; 547a

; ----------------------------------------------------------------------
; DATOS trozo_547E: El dibujo 33, en X 3472 y linea 32
;   0x547e..0x5482  (4 bytes)
DATA_trozo_547E:
	defb 021h,090h,00dh,004h	; 547e

; ----------------------------------------------------------------------
; DATOS trozo_5482: El dibujo 34, en X 3488 y linea 32
;   0x5482..0x5486  (4 bytes)
DATA_trozo_5482:
	defb 022h,0a0h,00dh,004h	; 5482

; ----------------------------------------------------------------------
; DATOS trozo_5486: El dibujo 10, en X 3536 y linea 96
;   0x5486..0x548a  (4 bytes)
DATA_trozo_5486:
	defb 00ah,0d0h,00dh,00ch	; 5486

; ----------------------------------------------------------------------
; DATOS trozo_548A: El dibujo 8, en X 3568 y linea 96
;   0x548a..0x548e  (4 bytes)
DATA_trozo_548A:
	defb 008h,0f0h,00dh,00ch	; 548a

; ----------------------------------------------------------------------
; DATOS trozo_548E: El dibujo 10, en X 3688 y linea 104
;   0x548e..0x5492  (4 bytes)
DATA_trozo_548E:
	defb 00ah,068h,00eh,00dh	; 548e

; ----------------------------------------------------------------------
; DATOS trozo_5492: El dibujo 11, en X 3648 y linea 16, repetido
;   0x5492..0x5498  (6 bytes)
DATA_trozo_5492:
	defb 00bh,040h,08eh,002h,004h,00ch	; 5492

; ----------------------------------------------------------------------
; DATOS trozo_5498: El dibujo 11, en X 3592 y linea 8, repetido
;   0x5498..0x549e  (6 bytes)
DATA_trozo_5498:
	defb 00bh,008h,08eh,001h,004h,00ch	; 5498

; ----------------------------------------------------------------------
; DATOS trozo_549E: El dibujo 11, en X 3536 y linea 32, repetido
;   0x549e..0x54a4  (6 bytes)
DATA_trozo_549E:
	defb 00bh,0d0h,08dh,004h,004h,008h	; 549e

; ----------------------------------------------------------------------
; DATOS trozo_54A4: El dibujo 11, en X 3744 y linea 16, repetido
;   0x54a4..0x54aa  (6 bytes)
DATA_trozo_54A4:
	defb 00bh,0a0h,08eh,002h,004h,00ch	; 54a4

; ----------------------------------------------------------------------
; DATOS trozo_54AA: El dibujo 9, en X 3720 y linea 8, repetido
;   0x54aa..0x54b0  (6 bytes)
DATA_trozo_54AA:
	defb 009h,088h,08eh,001h,003h,00ch	; 54aa

; ----------------------------------------------------------------------
; DATOS trozo_54B0: El dibujo 11, en X 3688 y linea 8, repetido
;   0x54b0..0x54b6  (6 bytes)
DATA_trozo_54B0:
	defb 00bh,068h,08eh,001h,004h,00ch	; 54b0

; ----------------------------------------------------------------------
; DATOS trozo_54B6: El dibujo 9, en X 3624 y linea 8, repetido
;   0x54b6..0x54bc  (6 bytes)
DATA_trozo_54B6:
	defb 009h,028h,08eh,001h,003h,00ch	; 54b6

; ----------------------------------------------------------------------
; DATOS trozo_54BC: El dibujo 9, en X 3568 y linea 32, repetido
;   0x54bc..0x54c2  (6 bytes)
DATA_trozo_54BC:
	defb 009h,0f0h,08dh,004h,003h,008h	; 54bc

; ----------------------------------------------------------------------
; DATOS trozo_54C2: El dibujo 9, en X 3960 y linea 8
;   0x54c2..0x54c6  (4 bytes)
DATA_trozo_54C2:
	defb 009h,078h,00fh,001h	; 54c2

; ----------------------------------------------------------------------
; DATOS trozo_54C6: El dibujo 10, en X 3808 y linea 48
;   0x54c6..0x54ca  (4 bytes)
DATA_trozo_54C6:
	defb 00ah,0e0h,00eh,006h	; 54c6

; ----------------------------------------------------------------------
; DATOS trozo_54CA: El dibujo 8, en X 3840 y linea 48
;   0x54ca..0x54ce  (4 bytes)
DATA_trozo_54CA:
	defb 008h,000h,00fh,006h	; 54ca

; ----------------------------------------------------------------------
; DATOS trozo_54CE: El dibujo 14, en X 3864 y linea 48
;   0x54ce..0x54d2  (4 bytes)
DATA_trozo_54CE:
	defb 00eh,018h,00fh,006h	; 54ce

; ----------------------------------------------------------------------
; DATOS trozo_54D2: El dibujo 14, en X 3904 y linea 40
;   0x54d2..0x54d6  (4 bytes)
DATA_trozo_54D2:
	defb 00eh,040h,00fh,005h	; 54d2

; ----------------------------------------------------------------------
; DATOS trozo_54D6: El dibujo 14, en X 3872 y linea 40
;   0x54d6..0x54da  (4 bytes)
DATA_trozo_54D6:
	defb 00eh,020h,00fh,005h	; 54d6

; ----------------------------------------------------------------------
; DATOS trozo_54DA: El dibujo 3, en X 3792 y linea 24, repetido
;   0x54da..0x54e0  (6 bytes)
DATA_trozo_54DA:
	defb 003h,0d0h,08eh,003h,002h,004h	; 54da

; ----------------------------------------------------------------------
; DATOS trozo_54E0: El dibujo 11, en X 3808 y linea 16
;   0x54e0..0x54e4  (4 bytes)
DATA_trozo_54E0:
	defb 00bh,0e0h,00eh,002h	; 54e0

; ----------------------------------------------------------------------
; DATOS trozo_54E4: El dibujo 9, en X 3840 y linea 16
;   0x54e4..0x54e8  (4 bytes)
DATA_trozo_54E4:
	defb 009h,000h,00fh,002h	; 54e4

; ----------------------------------------------------------------------
; DATOS trozo_54E8: El dibujo 9, en X 3880 y linea 8
;   0x54e8..0x54ec  (4 bytes)
DATA_trozo_54E8:
	defb 009h,028h,00fh,001h	; 54e8

; ----------------------------------------------------------------------
; DATOS trozo_54EC: El dibujo 45, en X 3912 y linea 32
;   0x54ec..0x54f0  (4 bytes)
DATA_trozo_54EC:
	defb 02dh,048h,00fh,004h	; 54ec

; ----------------------------------------------------------------------
; DATOS trozo_54F0: El dibujo 44, en X 3864 y linea 40
;   0x54f0..0x54f4  (4 bytes)
DATA_trozo_54F0:
	defb 02ch,018h,00fh,005h	; 54f0

; ----------------------------------------------------------------------
; DATOS trozo_54F4: El dibujo 3, en X 3944 y linea 24
;   0x54f4..0x54f8  (4 bytes)
DATA_trozo_54F4:
	defb 003h,068h,00fh,003h	; 54f4

; ----------------------------------------------------------------------
; DATOS trozo_54F8: El dibujo 11, en X 4032 y linea 120, repetido
;   0x54f8..0x54fe  (6 bytes)
DATA_trozo_54F8:
	defb 00bh,0c0h,08fh,00fh,004h,008h	; 54f8

; ----------------------------------------------------------------------
; DATOS trozo_54FE: El dibujo 37, en X 3336 y linea 168
;   0x54fe..0x5502  (4 bytes)
DATA_trozo_54FE:
	defb 025h,008h,00dh,015h	; 54fe

; ----------------------------------------------------------------------
; DATOS trozo_5502: El dibujo 11, en X 4032 y linea 8, repetido
;   0x5502..0x5508  (6 bytes)
DATA_trozo_5502:
	defb 00bh,0c0h,08fh,001h,004h,008h	; 5502

; ----------------------------------------------------------------------
; DATOS trozo_5508: El dibujo 9, en X 4008 y linea 128, repetido
;   0x5508..0x550e  (6 bytes)
DATA_trozo_5508:
	defb 009h,0a8h,08fh,010h,003h,008h	; 5508

; ----------------------------------------------------------------------
; DATOS trozo_550E: El dibujo 37, en X 5112 y linea 168
;   0x550e..0x5512  (4 bytes)
DATA_trozo_550E:
	defb 025h,0f8h,013h,015h	; 550e

; ----------------------------------------------------------------------
; DATOS trozo_5512: El dibujo 11, en X 4088 y linea 24, repetido
;   0x5512..0x5518  (6 bytes)
DATA_trozo_5512:
	defb 00bh,0f8h,08fh,003h,010h,014h	; 5512

; ----------------------------------------------------------------------
; DATOS trozo_5518: El dibujo 27, en X 4352 y linea 120
;   0x5518..0x551c  (4 bytes)
DATA_trozo_5518:
	defb 01bh,000h,011h,00fh	; 5518

; ----------------------------------------------------------------------
; DATOS trozo_551C: El dibujo 28, en X 4320 y linea 128
;   0x551c..0x5520  (4 bytes)
DATA_trozo_551C:
	defb 01ch,0e0h,010h,010h	; 551c

; ----------------------------------------------------------------------
; DATOS trozo_5520: El dibujo 29, en X 4312 y linea 136
;   0x5520..0x5524  (4 bytes)
DATA_trozo_5520:
	defb 01dh,0d8h,010h,011h	; 5520

; ----------------------------------------------------------------------
; DATOS trozo_5524: El dibujo 30, en X 4320 y linea 144
;   0x5524..0x5528  (4 bytes)
DATA_trozo_5524:
	defb 01eh,0e0h,010h,012h	; 5524

; ----------------------------------------------------------------------
; DATOS trozo_5528: El dibujo 31, en X 4344 y linea 152
;   0x5528..0x552c  (4 bytes)
DATA_trozo_5528:
	defb 01fh,0f8h,010h,013h	; 5528

; ----------------------------------------------------------------------
; DATOS trozo_552C: El dibujo 32, en X 4360 y linea 160
;   0x552c..0x5530  (4 bytes)
DATA_trozo_552C:
	defb 020h,008h,011h,014h	; 552c

; ----------------------------------------------------------------------
; DATOS trozo_5530: El dibujo 37, en X 4392 y linea 168
;   0x5530..0x5534  (4 bytes)
DATA_trozo_5530:
	defb 025h,028h,011h,015h	; 5530

; ----------------------------------------------------------------------
; DATOS trozo_5534: El dibujo 11, en X 4264 y linea 16, repetido
;   0x5534..0x553a  (6 bytes)
DATA_trozo_5534:
	defb 00bh,0a8h,090h,002h,004h,014h	; 5534

; ----------------------------------------------------------------------
; DATOS trozo_553A: El dibujo 9, en X 4352 y linea 24, repetido
;   0x553a..0x5540  (6 bytes)
DATA_trozo_553A:
	defb 009h,000h,091h,003h,006h,00ch	; 553a

; ----------------------------------------------------------------------
; DATOS trozo_5540: El dibujo 11, en X 4320 y linea 32, repetido
;   0x5540..0x5546  (6 bytes)
DATA_trozo_5540:
	defb 00bh,0e0h,090h,004h,004h,00ch	; 5540

; ----------------------------------------------------------------------
; DATOS trozo_5546: El dibujo 10, en X 4560 y linea 96
;   0x5546..0x554a  (4 bytes)
DATA_trozo_5546:
	defb 00ah,0d0h,011h,00ch	; 5546

; ----------------------------------------------------------------------
; DATOS trozo_554A: El dibujo 8, en X 2832 y linea 112
;   0x554a..0x554e  (4 bytes)
DATA_trozo_554A:
	defb 008h,010h,00bh,00eh	; 554a

; ----------------------------------------------------------------------
; DATOS trozo_554E: El dibujo 44, en X 992 y linea 104
;   0x554e..0x5552  (4 bytes)
DATA_trozo_554E:
	defb 02ch,0e0h,003h,00dh	; 554e

; ----------------------------------------------------------------------
; DATOS trozo_5552: El dibujo 45, en X 2696 y linea 104
;   0x5552..0x5556  (4 bytes)
DATA_trozo_5552:
	defb 02dh,088h,00ah,00dh	; 5552

; ----------------------------------------------------------------------
; DATOS trozo_5556: El dibujo 45, en X 5368 y linea 40
;   0x5556..0x555a  (4 bytes)
DATA_trozo_5556:
	defb 02dh,0f8h,014h,005h	; 5556

; ----------------------------------------------------------------------
; DATOS trozo_555A: El dibujo 48, en X 5232 y linea 80
;   0x555a..0x555e  (4 bytes)
DATA_trozo_555A:
	defb 030h,070h,014h,00ah	; 555a

; ----------------------------------------------------------------------
; DATOS trozo_555E: El dibujo 48, en X 5232 y linea 96, repetido
;   0x555e..0x5564  (6 bytes)
DATA_trozo_555E:
	defb 030h,070h,094h,00ch,004h,002h	; 555e

; ----------------------------------------------------------------------
; DATOS trozo_5564: El dibujo 44, en X 4760 y linea 48
;   0x5564..0x5568  (4 bytes)
DATA_trozo_5564:
	defb 02ch,098h,012h,006h	; 5564

; ----------------------------------------------------------------------
; DATOS trozo_5568: El dibujo 48, en X 4440 y linea 88
;   0x5568..0x556c  (4 bytes)
DATA_trozo_5568:
	defb 030h,058h,011h,00bh	; 5568

; ----------------------------------------------------------------------
; DATOS trozo_556C: El dibujo 45, en X 4112 y linea 96
;   0x556c..0x5570  (4 bytes)
DATA_trozo_556C:
	defb 02dh,010h,010h,00ch	; 556c

; ----------------------------------------------------------------------
; DATOS trozo_5570: El dibujo 45, en X 4208 y linea 56
;   0x5570..0x5574  (4 bytes)
DATA_trozo_5570:
	defb 02dh,070h,010h,007h	; 5570

; ----------------------------------------------------------------------
; DATOS trozo_5574: El dibujo 45, en X 4288 y linea 112
;   0x5574..0x5578  (4 bytes)
DATA_trozo_5574:
	defb 02dh,0c0h,010h,00eh	; 5574

; ----------------------------------------------------------------------
; DATOS trozo_5578: El dibujo 44, en X 4176 y linea 88
;   0x5578..0x557c  (4 bytes)
DATA_trozo_5578:
	defb 02ch,050h,010h,00bh	; 5578

; ----------------------------------------------------------------------
; DATOS trozo_557C: El dibujo 44, en X 4144 y linea 120
;   0x557c..0x5580  (4 bytes)
DATA_trozo_557C:
	defb 02ch,030h,010h,00fh	; 557c

; ----------------------------------------------------------------------
; DATOS trozo_5580: El dibujo 48, en X 3456 y linea 80, repetido
;   0x5580..0x5586  (6 bytes)
DATA_trozo_5580:
	defb 030h,080h,08dh,00ah,002h,004h	; 5580

; ----------------------------------------------------------------------
; DATOS trozo_5586: El dibujo 45, en X 3616 y linea 40
;   0x5586..0x558a  (4 bytes)
DATA_trozo_5586:
	defb 02dh,020h,00eh,005h	; 5586

; ----------------------------------------------------------------------
; DATOS trozo_558A: El dibujo 45, en X 3392 y linea 88
;   0x558a..0x558e  (4 bytes)
DATA_trozo_558A:
	defb 02dh,040h,00dh,00bh	; 558a

; ----------------------------------------------------------------------
; DATOS trozo_558E: El dibujo 44, en X 3376 y linea 48
;   0x558e..0x5592  (4 bytes)
DATA_trozo_558E:
	defb 02ch,030h,00dh,006h	; 558e

; ----------------------------------------------------------------------
; DATOS trozo_5592: El dibujo 44, en X 2512 y linea 48
;   0x5592..0x5596  (4 bytes)
DATA_trozo_5592:
	defb 02ch,0d0h,009h,006h	; 5592

; ----------------------------------------------------------------------
; DATOS trozo_5596: El dibujo 45, en X 2200 y linea 120
;   0x5596..0x559a  (4 bytes)
DATA_trozo_5596:
	defb 02dh,098h,008h,00fh	; 5596

; ----------------------------------------------------------------------
; DATOS trozo_559A: El dibujo 48, en X 1600 y linea 80, repetido
;   0x559a..0x55a0  (6 bytes)
DATA_trozo_559A:
	defb 030h,040h,086h,00ah,002h,004h	; 559a

; ----------------------------------------------------------------------
; DATOS trozo_55A0: El dibujo 44, en X 1520 y linea 48
;   0x55a0..0x55a4  (4 bytes)
DATA_trozo_55A0:
	defb 02ch,0f0h,005h,006h	; 55a0

; ----------------------------------------------------------------------
; DATOS trozo_55A4: El dibujo 45, en X 1544 y linea 88
;   0x55a4..0x55a8  (4 bytes)
DATA_trozo_55A4:
	defb 02dh,008h,006h,00bh	; 55a4

; ----------------------------------------------------------------------
; DATOS trozo_55A8: El dibujo 45, en X 1432 y linea 64
;   0x55a8..0x55ac  (4 bytes)
DATA_trozo_55A8:
	defb 02dh,098h,005h,008h	; 55a8

; ----------------------------------------------------------------------
; DATOS trozo_55AC: El dibujo 0, en X 1080 y linea 32
;   0x55ac..0x55b0  (4 bytes)
DATA_trozo_55AC:
	defb 000h,038h,004h,004h	; 55ac

; ----------------------------------------------------------------------
; DATOS trozo_55B0: El dibujo 48, en X 808 y linea 96
;   0x55b0..0x55b4  (4 bytes)
DATA_trozo_55B0:
	defb 030h,028h,003h,00ch	; 55b0

; ----------------------------------------------------------------------
; DATOS trozo_55B4: El dibujo 48, en X 464 y linea 80
;   0x55b4..0x55b8  (4 bytes)
DATA_trozo_55B4:
	defb 030h,0d0h,001h,00ah	; 55b4

; ----------------------------------------------------------------------
; DATOS trozo_55B8: El dibujo 48, en X 464 y linea 96, repetido
;   0x55b8..0x55be  (6 bytes)
DATA_trozo_55B8:
	defb 030h,0d0h,081h,00ch,004h,002h	; 55b8

; ----------------------------------------------------------------------
; DATOS trozo_55BE: El dibujo 44, en X 280 y linea 72
;   0x55be..0x55c2  (4 bytes)
DATA_trozo_55BE:
	defb 02ch,018h,001h,009h	; 55be

; ----------------------------------------------------------------------
; DATOS trozo_55C2: El dibujo 48, en X 128 y linea 80
;   0x55c2..0x55c6  (4 bytes)
DATA_trozo_55C2:
	defb 030h,080h,000h,00ah	; 55c2

; ----------------------------------------------------------------------
; DATOS trozo_55C6: El dibujo 48, en X 128 y linea 96, repetido
;   0x55c6..0x55cc  (6 bytes)
DATA_trozo_55C6:
	defb 030h,080h,080h,00ch,004h,002h	; 55c6

; ----------------------------------------------------------------------
; DATOS trozo_55CC: El dibujo 58, en X 5360 y linea 112
;   0x55cc..0x55d0  (4 bytes)
DATA_trozo_55CC:
	defb 0bah,0f0h,014h,00eh	; 55cc

; ----------------------------------------------------------------------
; DATOS trozo_55D0: El dibujo 59, en X 5296 y linea 104
;   0x55d0..0x55d4  (4 bytes)
DATA_trozo_55D0:
	defb 0bbh,0b0h,014h,00dh	; 55d0

; ----------------------------------------------------------------------
; DATOS trozo_55D4: El dibujo 58, en X 5136 y linea 120
;   0x55d4..0x55d8  (4 bytes)
DATA_trozo_55D4:
	defb 0bah,010h,014h,00fh	; 55d4

; ----------------------------------------------------------------------
; DATOS trozo_55D8: El dibujo 59, en X 5112 y linea 120
;   0x55d8..0x55dc  (4 bytes)
DATA_trozo_55D8:
	defb 0bbh,0f8h,013h,00fh	; 55d8

; ----------------------------------------------------------------------
; DATOS trozo_55DC: El dibujo 58, en X 4632 y linea 112
;   0x55dc..0x55e0  (4 bytes)
DATA_trozo_55DC:
	defb 0bah,018h,012h,00eh	; 55dc

; ----------------------------------------------------------------------
; DATOS trozo_55E0: El dibujo 58, en X 4392 y linea 112
;   0x55e0..0x55e4  (4 bytes)
DATA_trozo_55E0:
	defb 0bah,028h,011h,00eh	; 55e0

; ----------------------------------------------------------------------
; DATOS trozo_55E4: El dibujo 58, en X 3864 y linea 64
;   0x55e4..0x55e8  (4 bytes)
DATA_trozo_55E4:
	defb 0bah,018h,00fh,008h	; 55e4

; ----------------------------------------------------------------------
; DATOS trozo_55E8: El dibujo 59, en X 3784 y linea 80
;   0x55e8..0x55ec  (4 bytes)
DATA_trozo_55E8:
	defb 0bbh,0c8h,00eh,00ah	; 55e8

; ----------------------------------------------------------------------
; DATOS trozo_55EC: El dibujo 58, en X 3544 y linea 112
;   0x55ec..0x55f0  (4 bytes)
DATA_trozo_55EC:
	defb 0bah,0d8h,00dh,00eh	; 55ec

; ----------------------------------------------------------------------
; DATOS trozo_55F0: El dibujo 58, en X 3416 y linea 104
;   0x55f0..0x55f4  (4 bytes)
DATA_trozo_55F0:
	defb 0bah,058h,00dh,00dh	; 55f0

; ----------------------------------------------------------------------
; DATOS trozo_55F4: El dibujo 59, en X 3336 y linea 120
;   0x55f4..0x55f8  (4 bytes)
DATA_trozo_55F4:
	defb 0bbh,008h,00dh,00fh	; 55f4

; ----------------------------------------------------------------------
; DATOS trozo_55F8: El dibujo 59, en X 2640 y linea 120
;   0x55f8..0x55fc  (4 bytes)
DATA_trozo_55F8:
	defb 0bbh,050h,00ah,00fh	; 55f8

; ----------------------------------------------------------------------
; DATOS trozo_55FC: El dibujo 59, en X 2536 y linea 112
;   0x55fc..0x5600  (4 bytes)
DATA_trozo_55FC:
	defb 0bbh,0e8h,009h,00eh	; 55fc

; ----------------------------------------------------------------------
; DATOS trozo_5600: El dibujo 58, en X 2440 y linea 112
;   0x5600..0x5604  (4 bytes)
DATA_trozo_5600:
	defb 0bah,088h,009h,00eh	; 5600

; ----------------------------------------------------------------------
; DATOS trozo_5604: El dibujo 58, en X 2384 y linea 112
;   0x5604..0x5608  (4 bytes)
DATA_trozo_5604:
	defb 0bah,050h,009h,00eh	; 5604

; ----------------------------------------------------------------------
; DATOS trozo_5608: El dibujo 58, en X 2008 y linea 64
;   0x5608..0x560c  (4 bytes)
DATA_trozo_5608:
	defb 0bah,0d8h,007h,008h	; 5608

; ----------------------------------------------------------------------
; DATOS trozo_560C: El dibujo 59, en X 1928 y linea 80
;   0x560c..0x5610  (4 bytes)
DATA_trozo_560C:
	defb 0bbh,088h,007h,00ah	; 560c

; ----------------------------------------------------------------------
; DATOS trozo_5610: El dibujo 58, en X 1688 y linea 112
;   0x5610..0x5614  (4 bytes)
DATA_trozo_5610:
	defb 0bah,098h,006h,00eh	; 5610

; ----------------------------------------------------------------------
; DATOS trozo_5614: El dibujo 58, en X 1560 y linea 104
;   0x5614..0x5618  (4 bytes)
DATA_trozo_5614:
	defb 0bah,018h,006h,00dh	; 5614

; ----------------------------------------------------------------------
; DATOS trozo_5618: El dibujo 59, en X 1480 y linea 120
;   0x5618..0x561c  (4 bytes)
DATA_trozo_5618:
	defb 0bbh,0c8h,005h,00fh	; 5618

; ----------------------------------------------------------------------
; DATOS trozo_561C: El dibujo 59, en X 1024 y linea 112
;   0x561c..0x5620  (4 bytes)
DATA_trozo_561C:
	defb 0bbh,000h,004h,00eh	; 561c

; ----------------------------------------------------------------------
; DATOS trozo_5620: El dibujo 58, en X 952 y linea 112
;   0x5620..0x5624  (4 bytes)
DATA_trozo_5620:
	defb 0bah,0b8h,003h,00eh	; 5620

; ----------------------------------------------------------------------
; DATOS trozo_5624: El dibujo 59, en X 920 y linea 120
;   0x5624..0x5628  (4 bytes)
DATA_trozo_5624:
	defb 0bbh,098h,003h,00fh	; 5624

; ----------------------------------------------------------------------
; DATOS trozo_5628: El dibujo 59, en X 784 y linea 120
;   0x5628..0x562c  (4 bytes)
DATA_trozo_5628:
	defb 0bbh,010h,003h,00fh	; 5628

; ----------------------------------------------------------------------
; DATOS trozo_562C: El dibujo 58, en X 760 y linea 120
;   0x562c..0x5630  (4 bytes)
DATA_trozo_562C:
	defb 0bah,0f8h,002h,00fh	; 562c

; ----------------------------------------------------------------------
; DATOS trozo_5630: El dibujo 59, en X 640 y linea 120
;   0x5630..0x5634  (4 bytes)
DATA_trozo_5630:
	defb 0bbh,080h,002h,00fh	; 5630

; ----------------------------------------------------------------------
; DATOS trozo_5634: El dibujo 59, en X 432 y linea 104
;   0x5634..0x5638  (4 bytes)
DATA_trozo_5634:
	defb 0bbh,0b0h,001h,00dh	; 5634

; ----------------------------------------------------------------------
; DATOS trozo_5638: El dibujo 58, en X 328 y linea 112
;   0x5638..0x563c  (4 bytes)
DATA_trozo_5638:
	defb 0bah,048h,001h,00eh	; 5638

; ----------------------------------------------------------------------
; DATOS trozo_563C: El dibujo 59, en X 240 y linea 120
;   0x563c..0x5640  (4 bytes)
DATA_trozo_563C:
	defb 0bbh,0f0h,000h,00fh	; 563c

; ----------------------------------------------------------------------
; DATOS trozo_5640: El dibujo 59, en X 192 y linea 104
;   0x5640..0x5644  (4 bytes)
DATA_trozo_5640:
	defb 0bbh,0c0h,000h,00dh	; 5640

; ----------------------------------------------------------------------
; DATOS trozo_5644: El dibujo 48, en X 1616 y linea 96
;   0x5644..0x5648  (4 bytes)
DATA_trozo_5644:
	defb 030h,050h,006h,00ch	; 5644

; ----------------------------------------------------------------------
; DATOS trozo_5648: El dibujo 48, en X 3472 y linea 96
;   0x5648..0x564c  (4 bytes)
DATA_trozo_5648:
	defb 030h,090h,00dh,00ch	; 5648

; ----------------------------------------------------------------------
; DATOS trozo_564C: El dibujo 59, en X 64 y linea 128
;   0x564c..0x5650  (4 bytes)
DATA_trozo_564C:
	defb 0bbh,040h,000h,010h	; 564c

; ----------------------------------------------------------------------
; DATOS trozo_5650: El dibujo 58, en X 88 y linea 112
;   0x5650..0x5654  (4 bytes)
DATA_trozo_5650:
	defb 0bah,058h,000h,00eh	; 5650

; ----------------------------------------------------------------------
; DATOS trozo_5654: El dibujo 59, en X 520 y linea 120
;   0x5654..0x5658  (4 bytes)
DATA_trozo_5654:
	defb 0bbh,008h,002h,00fh	; 5654

; ----------------------------------------------------------------------
; DATOS trozo_5658: El dibujo 59, en X 600 y linea 112
;   0x5658..0x565c  (4 bytes)
DATA_trozo_5658:
	defb 0bbh,058h,002h,00eh	; 5658

; ----------------------------------------------------------------------
; DATOS trozo_565C: El dibujo 59, en X 968 y linea 128
;   0x565c..0x5660  (4 bytes)
DATA_trozo_565C:
	defb 0bbh,0c8h,003h,010h	; 565c

; ----------------------------------------------------------------------
; DATOS trozo_5660: El dibujo 59, en X 1208 y linea 128
;   0x5660..0x5664  (4 bytes)
DATA_trozo_5660:
	defb 0bbh,0b8h,004h,010h	; 5660

; ----------------------------------------------------------------------
; DATOS trozo_5664: El dibujo 58, en X 1176 y linea 144
;   0x5664..0x5668  (4 bytes)
DATA_trozo_5664:
	defb 0bah,098h,004h,012h	; 5664

; ----------------------------------------------------------------------
; DATOS trozo_5668: El dibujo 58, en X 1488 y linea 152
;   0x5668..0x566c  (4 bytes)
DATA_trozo_5668:
	defb 0bah,0d0h,005h,013h	; 5668

; ----------------------------------------------------------------------
; DATOS trozo_566C: El dibujo 59, en X 2032 y linea 104
;   0x566c..0x5670  (4 bytes)
DATA_trozo_566C:
	defb 0bbh,0f0h,007h,00dh	; 566c

; ----------------------------------------------------------------------
; DATOS trozo_5670: El dibujo 59, en X 2088 y linea 64
;   0x5670..0x5674  (4 bytes)
DATA_trozo_5670:
	defb 0bbh,028h,008h,008h	; 5670

; ----------------------------------------------------------------------
; DATOS trozo_5674: El dibujo 59, en X 2424 y linea 128
;   0x5674..0x5678  (4 bytes)
DATA_trozo_5674:
	defb 0bbh,078h,009h,010h	; 5674

; ----------------------------------------------------------------------
; DATOS trozo_5678: El dibujo 59, en X 3008 y linea 128
;   0x5678..0x567c  (4 bytes)
DATA_trozo_5678:
	defb 0bbh,0c0h,00bh,010h	; 5678

; ----------------------------------------------------------------------
; DATOS trozo_567C: El dibujo 58, en X 2976 y linea 144
;   0x567c..0x5680  (4 bytes)
DATA_trozo_567C:
	defb 0bah,0a0h,00bh,012h	; 567c

; ----------------------------------------------------------------------
; DATOS trozo_5680: El dibujo 59, en X 3312 y linea 152
;   0x5680..0x5684  (4 bytes)
DATA_trozo_5680:
	defb 0bbh,0f0h,00ch,013h	; 5680

; ----------------------------------------------------------------------
; DATOS trozo_5684: El dibujo 59, en X 3944 y linea 64
;   0x5684..0x5688  (4 bytes)
DATA_trozo_5684:
	defb 0bbh,068h,00fh,008h	; 5684

; ----------------------------------------------------------------------
; DATOS trozo_5688: El dibujo 59, en X 4616 y linea 128
;   0x5688..0x568c  (4 bytes)
DATA_trozo_5688:
	defb 0bbh,008h,012h,010h	; 5688

; ----------------------------------------------------------------------
; DATOS trozo_568C: El dibujo 59, en X 4840 y linea 128
;   0x568c..0x5690  (4 bytes)
DATA_trozo_568C:
	defb 0bbh,0e8h,012h,010h	; 568c

; ----------------------------------------------------------------------
; DATOS trozo_5690: El dibujo 58, en X 4808 y linea 144
;   0x5690..0x5694  (4 bytes)
DATA_trozo_5690:
	defb 0bah,0c8h,012h,012h	; 5690

; ----------------------------------------------------------------------
; DATOS lista_5694: Lo que hay en una pantalla de la capa 1
;   0x5694..0x5719  (133 bytes)
DATA_lista_5694:
	defb 042h,08ah,04bh,08eh,04bh,092h,04bh,096h,04bh,09ch,04bh,0a0h,04bh,0a4h,04bh,0a8h	; 5694  B.K.K.K.K.K.K.K.
	defb 04bh,0aeh,04bh,0b2h,04bh,0b6h,04bh,0bah,04bh,0c0h,04bh,0c6h,04bh,0cch,04bh,0d0h	; 56a4  K.K.K.K.K.K.K.K.
	defb 04bh,0d4h,04bh,0d8h,04bh,0dch,04bh,0e0h,04bh,0e4h,04bh,0eah,04bh,0eeh,04bh,0f4h	; 56b4  K.K.K.K.K.K.K.K.
	defb 04bh,0f8h,04bh,0fch,04bh,000h,04ch,006h,04ch,00ah,04ch,00eh,04ch,012h,04ch,016h	; 56c4  K.K.K.L.L.L.L.L.
	defb 04ch,01ah,04ch,020h,04ch,024h,04ch,028h,04ch,02ch,04ch,07eh,04eh,082h,04eh,086h	; 56d4  L.L L$L(L,L~N.N.
	defb 04eh,08ah,04eh,08eh,04eh,092h,04eh,0b2h,04eh,0b6h,04eh,0bah,04eh,0beh,04eh,0c2h	; 56e4  N.N.N.N.N.N.N.N.
	defb 04eh,0eah,04eh,0eeh,04eh,0f2h,04eh,0f6h,04eh,0fah,04eh,0feh,04eh,0dch,050h,0b4h	; 56f4  N.N.N.N.N.N.N.P.
	defb 055h,0b8h,055h,0beh,055h,0c2h,055h,0c6h,055h,034h,056h,038h,056h,03ch,056h,040h	; 5704  U.U.U.U.U4V8V<V@
	defb 056h,04ch,056h,050h,056h	; 5714

; ----------------------------------------------------------------------
; DATOS lista_5719: Lo que hay en una pantalla de la capa 1
;   0x5719..0x579c  (131 bytes)
DATA_lista_5719:
	defb 041h,08ah,04bh,08eh,04bh,0b6h,04bh,0bah,04bh,0c0h,04bh,0c6h,04bh,0cch,04bh,0d0h	; 5719  A.K.K.K.K.K.K.K.
	defb 04bh,0d4h,04bh,0d8h,04bh,0dch,04bh,0eah,04bh,0eeh,04bh,0fch,04bh,016h,04ch,01ah	; 5729  K.K.K.K.K.K.K.L.
	defb 04ch,020h,04ch,024h,04ch,028h,04ch,02ch,04ch,032h,04ch,036h,04ch,03ch,04ch,040h	; 5739  L L$L(L,L2L6L<L@
	defb 04ch,044h,04ch,04ah,04ch,04eh,04ch,054h,04ch,058h,04ch,05ch,04ch,060h,04ch,064h	; 5749  LDLJLNLTLXL\L`Ld
	defb 04ch,06ah,04ch,06eh,04ch,074h,04ch,07ah,04ch,084h,04ch,088h,04ch,08ch,04ch,098h	; 5759  LjLnLtLzL.L.L.L.
	defb 04ch,0cah,04ch,0ceh,04ch,0deh,04ch,0e2h,04ch,0e6h,04ch,0eah,04ch,08ah,04eh,08eh	; 5769  L.L.L.L.L.L.L.N.
	defb 04eh,092h,04eh,0aah,04eh,0aeh,04eh,0c2h,04eh,0c6h,04eh,0cah,04eh,0fah,04eh,0feh	; 5779  N.N.N.N.N.N.N.N.
	defb 04eh,0b4h,055h,0b8h,055h,0beh,055h,02ch,056h,030h,056h,034h,056h,038h,056h,054h	; 5789  N.U.U.U,V0V4V8VT
	defb 056h,058h,056h	; 5799

; ----------------------------------------------------------------------
; DATOS lista_579C: Lo que hay en una pantalla de la capa 1
;   0x579c..0x581d  (129 bytes)
DATA_lista_579C:
	defb 040h,032h,04ch,036h,04ch,03ch,04ch,040h,04ch,044h,04ch,04ah,04ch,04eh,04ch,054h	; 579c  @2L6L<L@LDLJLNLT
	defb 04ch,058h,04ch,05ch,04ch,060h,04ch,064h,04ch,06ah,04ch,06eh,04ch,074h,04ch,07ah	; 57ac  LXL\L`LdLjLnLtLz
	defb 04ch,080h,04ch,084h,04ch,088h,04ch,08ch,04ch,092h,04ch,098h,04ch,09ch,04ch,0cah	; 57bc  L.L.L.L.L.L.L.L.
	defb 04ch,0ceh,04ch,0d2h,04ch,0d6h,04ch,0dah,04ch,0deh,04ch,0e2h,04ch,0e6h,04ch,0eah	; 57cc  L.L.L.L.L.L.L.L.
	defb 04ch,0eeh,04ch,0f2h,04ch,0feh,04ch,002h,04dh,006h,04dh,00ch,04dh,096h,04eh,0a2h	; 57dc  L.L.L.L.M.M.M.N.
	defb 04eh,0a6h,04eh,0aah,04eh,0aeh,04eh,0c6h,04eh,0cah,04eh,0ceh,04eh,0feh,04eh,002h	; 57ec  N.N.N.N.N.N.N.N.
	defb 04fh,006h,04fh,00ah,04fh,00eh,04fh,012h,04fh,018h,04fh,01ch,04fh,04eh,055h,0b0h	; 57fc  O.O.O.O.O.O.ONU.
	defb 055h,020h,056h,024h,056h,028h,056h,02ch,056h,030h,056h,054h,056h,058h,056h,05ch	; 580c  U V$V(V,V0VTVXV\
	defb 056h	; 581c

; ----------------------------------------------------------------------
; DATOS lista_581D: Lo que hay en una pantalla de la capa 1
;   0x581d..0x58a2  (133 bytes)
DATA_lista_581D:
	defb 042h,080h,04ch,092h,04ch,09ch,04ch,0a2h,04ch,0a6h,04ch,0aah,04ch,0aeh,04ch,0b4h	; 581d  B.L.L.L.L.L.L.L.
	defb 04ch,0bah,04ch,0beh,04ch,0c2h,04ch,0c6h,04ch,0d2h,04ch,0d6h,04ch,0dah,04ch,0eeh	; 582d  L.L.L.L.L.L.L.L.
	defb 04ch,0f2h,04ch,0f6h,04ch,0fah,04ch,0feh,04ch,002h,04dh,006h,04dh,00ch,04dh,010h	; 583d  L.L.L.L.L.M.M.M.
	defb 04dh,014h,04dh,018h,04dh,01ch,04dh,020h,04dh,026h,04dh,02ch,04dh,032h,04dh,038h	; 584d  M.M.M.M M&M,M2M8
	defb 04dh,03eh,04dh,042h,04dh,046h,04dh,04ah,04dh,054h,04dh,096h,04eh,09ah,04eh,09eh	; 585d  M>MBMFMJMTM.N.N.
	defb 04eh,0a2h,04eh,0a6h,04eh,0ceh,04eh,0d2h,04eh,0deh,04eh,0e6h,04eh,002h,04fh,006h	; 586d  N.N.N.N.N.N.N.O.
	defb 04fh,00ah,04fh,00eh,04fh,012h,04fh,018h,04fh,01ch,04fh,020h,04fh,024h,04fh,04eh	; 587d  O.O.O.O.O.O O$ON
	defb 055h,0ach,055h,0b0h,055h,01ch,056h,020h,056h,024h,056h,028h,056h,02ch,056h,05ch	; 588d  U.U.U.V V$V(V,V\
	defb 056h,060h,056h,064h,056h	; 589d

; ----------------------------------------------------------------------
; DATOS lista_58A2: Lo que hay en una pantalla de la capa 1
;   0x58a2..0x5921  (127 bytes)
DATA_lista_58A2:
	defb 03fh,054h,04bh,09ch,04ch,0a2h,04ch,0a6h,04ch,0aah,04ch,0aeh,04ch,0b4h,04ch,0bah	; 58a2  ?TK.L.L.L.L.L.L.
	defb 04ch,0beh,04ch,0c2h,04ch,0c6h,04ch,0f6h,04ch,0fah,04ch,010h,04dh,014h,04dh,018h	; 58b2  L.L.L.L.L.L.M.M.
	defb 04dh,01ch,04dh,020h,04dh,026h,04dh,02ch,04dh,032h,04dh,038h,04dh,03eh,04dh,042h	; 58c2  M.M M&M,M2M8M>MB
	defb 04dh,046h,04dh,04ah,04dh,04eh,04dh,054h,04dh,058h,04dh,05eh,04dh,064h,04dh,068h	; 58d2  MFMJMNMTMXM^MdMh
	defb 04dh,06ch,04dh,070h,04dh,074h,04dh,078h,04dh,07ch,04dh,082h,04dh,088h,04dh,08ch	; 58e2  MlMpMtMxM|M.M.M.
	defb 04dh,090h,04dh,096h,04dh,09ah,04dh,0a0h,04dh,09ah,04eh,09eh,04eh,0d2h,04eh,0d6h	; 58f2  M.M.M.M.M.N.N.N.
	defb 04eh,0dah,04eh,0deh,04eh,0e2h,04eh,0e6h,04eh,020h,04fh,024h,04fh,0e2h,051h,0a0h	; 5902  N.N.N.N.N O$O.Q.
	defb 055h,0a8h,055h,0ach,055h,018h,056h,01ch,056h,060h,056h,064h,056h,068h,056h	; 5912  U.U.U.V.V`VdVhV

; ----------------------------------------------------------------------
; DATOS lista_5921: Lo que hay en una pantalla de la capa 1
;   0x5921..0x598c  (107 bytes)
DATA_lista_5921:
	defb 035h,054h,04bh,038h,04dh,04eh,04dh,058h,04dh,05eh,04dh,064h,04dh,068h,04dh,06ch	; 5921  5TK8MNMXM^MdMhMl
	defb 04dh,070h,04dh,074h,04dh,078h,04dh,07ch,04dh,082h,04dh,088h,04dh,08ch,04dh,090h	; 5931  MpMtMxM|M.M.M.M.
	defb 04dh,096h,04dh,09ah,04dh,0a0h,04dh,0a4h,04dh,0a8h,04dh,0ach,04dh,0b0h,04dh,0b4h	; 5941  M.M.M.M.M.M.M.M.
	defb 04dh,0b8h,04dh,0c4h,04dh,0cch,04dh,0d0h,04dh,0d4h,04dh,07ah,04eh,0d6h,04eh,0dah	; 5951  M.M.M.M.M.MzN.N.
	defb 04eh,0e2h,04eh,028h,04fh,02ch,04fh,030h,04fh,034h,04fh,01eh,051h,022h,051h,030h	; 5961  N.N(O,O0O4O.Q"Q0
	defb 051h,036h,051h,04eh,051h,054h,051h,0e2h,051h,09ah,055h,0a0h,055h,0a4h,055h,0a8h	; 5971  Q6QNQTQ.Q.U.U.U.
	defb 055h,010h,056h,014h,056h,018h,056h,044h,056h,068h,056h	; 5981  U.V.V.VDVhV

; ----------------------------------------------------------------------
; DATOS lista_598C: Lo que hay en una pantalla de la capa 1
;   0x598c..0x5a09  (125 bytes)
DATA_lista_598C:
	defb 03eh,096h,04dh,0a4h,04dh,0a8h,04dh,0ach,04dh,0b0h,04dh,0b4h,04dh,0b8h,04dh,0bch	; 598c  >.M.M.M.M.M.M.M.
	defb 04dh,0c0h,04dh,0c4h,04dh,0c8h,04dh,0cch,04dh,0d0h,04dh,0d4h,04dh,0dah,04dh,0deh	; 599c  M.M.M.M.M.M.M.M.
	defb 04dh,0e2h,04dh,0e8h,04dh,0eeh,04dh,034h,04eh,038h,04eh,040h,04eh,044h,04eh,050h	; 59ac  M.M.M.M4N8N@NDNP
	defb 04eh,060h,04eh,064h,04eh,068h,04eh,06eh,04eh,072h,04eh,07ah,04eh,028h,04fh,02ch	; 59bc  N`NdNhNnNrNzN(O,
	defb 04fh,030h,04fh,034h,04fh,01eh,051h,022h,051h,026h,051h,02ah,051h,030h,051h,036h	; 59cc  O0O4O.Q"Q&Q*Q0Q6
	defb 051h,03ch,051h,042h,051h,048h,051h,04eh,051h,054h,051h,05eh,051h,062h,051h,066h	; 59dc  Q<QBQHQNQTQ^QbQf
	defb 051h,06eh,051h,072h,051h,078h,051h,07ch,051h,080h,051h,088h,051h,09ah,055h,0a4h	; 59ec  QnQrQxQ|Q.Q.Q.U.
	defb 055h,008h,056h,00ch,056h,010h,056h,014h,056h,044h,056h,06ch,056h	; 59fc  U.V.V.V.VDVlV

; ----------------------------------------------------------------------
; DATOS lista_5A09: Lo que hay en una pantalla de la capa 1
;   0x5a09..0x5a98  (143 bytes)
DATA_lista_5A09:
	defb 047h,072h,04bh,07eh,04bh,084h,04bh,0bch,04dh,0c0h,04dh,0c8h,04dh,0dah,04dh,0deh	; 5a09  GrK~K.K.M.M.M.M.
	defb 04dh,0e2h,04dh,0e8h,04dh,0eeh,04dh,0f4h,04dh,0f8h,04dh,0fch,04dh,000h,04eh,004h	; 5a19  M.M.M.M.M.M.M.N.
	defb 04eh,008h,04eh,00ch,04eh,010h,04eh,014h,04eh,018h,04eh,01ch,04eh,022h,04eh,028h	; 5a29  N.N.N.N.N.N.N"N(
	defb 04eh,02eh,04eh,034h,04eh,038h,04eh,03ch,04eh,040h,04eh,044h,04eh,048h,04eh,04ch	; 5a39  N.N4N8N<N@NDNHNL
	defb 04eh,050h,04eh,054h,04eh,058h,04eh,05ch,04eh,060h,04eh,064h,04eh,068h,04eh,06eh	; 5a49  NPNTNXN\N`NdNhNn
	defb 04eh,072h,04eh,076h,04eh,026h,051h,02ah,051h,03ch,051h,042h,051h,048h,051h,05ah	; 5a59  NrNvN&Q*Q<QBQHQZ
	defb 051h,05eh,051h,062h,051h,066h,051h,06ah,051h,06eh,051h,072h,051h,078h,051h,07ch	; 5a69  Q^QbQfQjQnQrQxQ|
	defb 051h,080h,051h,084h,051h,088h,051h,08ch,051h,090h,051h,096h,051h,09ch,051h,0cah	; 5a79  Q.Q.Q.Q.Q.Q.Q.Q.
	defb 051h,0d2h,051h,0d8h,051h,096h,055h,008h,056h,00ch,056h,06ch,056h,070h,056h	; 5a89  Q.Q.Q.U.V.VlVpV

; ----------------------------------------------------------------------
; DATOS lista_5A98: Lo que hay en una pantalla de la capa 1
;   0x5a98..0x5b25  (141 bytes)
DATA_lista_5A98:
	defb 046h,072h,04bh,078h,04bh,07eh,04bh,084h,04bh,0f4h,04dh,0f8h,04dh,0fch,04dh,000h	; 5a98  FrKxK~K.K.M.M.M.
	defb 04eh,004h,04eh,008h,04eh,00ch,04eh,010h,04eh,014h,04eh,018h,04eh,01ch,04eh,022h	; 5aa8  N.N.N.N.N.N.N.N"
	defb 04eh,028h,04eh,02eh,04eh,03ch,04eh,048h,04eh,04ch,04eh,054h,04eh,058h,04eh,05ch	; 5ab8  N(N.N<NHNLNTNXN\
	defb 04eh,076h,04eh,05ah,051h,06ah,051h,084h,051h,08ch,051h,090h,051h,096h,051h,09ch	; 5ac8  NvNZQjQ.Q.Q.Q.Q.
	defb 051h,0a2h,051h,0a6h,051h,0aah,051h,0aeh,051h,0b2h,051h,0b6h,051h,0bah,051h,0c0h	; 5ad8  Q.Q.Q.Q.Q.Q.Q.Q.
	defb 051h,0c4h,051h,0cah,051h,0ceh,051h,0d2h,051h,0d8h,051h,0deh,051h,0e6h,051h,0eah	; 5ae8  Q.Q.Q.Q.Q.Q.Q.Q.
	defb 051h,0f0h,051h,0f4h,051h,0f8h,051h,0feh,051h,004h,052h,008h,052h,00ch,052h,012h	; 5af8  Q.Q.Q.Q.Q.R.R.R.
	defb 052h,016h,052h,01ah,052h,01eh,052h,022h,052h,028h,052h,072h,052h,096h,052h,092h	; 5b08  R.R.R.R"R(RrR.R.
	defb 055h,096h,055h,0fch,055h,000h,056h,004h,056h,070h,056h,074h,056h	; 5b18  U.U.U.V.VpVtV

; ----------------------------------------------------------------------
; DATOS lista_5B25: Lo que hay en una pantalla de la capa 1
;   0x5b25..0x5ba2  (125 bytes)
DATA_lista_5B25:
	defb 03eh,078h,04bh,096h,051h,0a2h,051h,0a6h,051h,0aah,051h,0aeh,051h,0b2h,051h,0b6h	; 5b25  >xK.Q.Q.Q.Q.Q.Q.
	defb 051h,0bah,051h,0c0h,051h,0c4h,051h,0ceh,051h,0deh,051h,0e6h,051h,0eah,051h,0f0h	; 5b35  Q.Q.Q.Q.Q.Q.Q.Q.
	defb 051h,0f4h,051h,0f8h,051h,0feh,051h,004h,052h,008h,052h,00ch,052h,012h,052h,016h	; 5b45  Q.Q.Q.Q.R.R.R.R.
	defb 052h,01ah,052h,01eh,052h,022h,052h,028h,052h,02ch,052h,032h,052h,038h,052h,03eh	; 5b55  R.R.R"R(R,R2R8R>
	defb 052h,044h,052h,048h,052h,04ch,052h,050h,052h,054h,052h,058h,052h,05ch,052h,060h	; 5b65  RDRHRLRPRTRXR\R`
	defb 052h,064h,052h,06ah,052h,06eh,052h,072h,052h,076h,052h,07ah,052h,07eh,052h,082h	; 5b75  RdRjRnRrRvRzR~R.
	defb 052h,086h,052h,08ah,052h,08eh,052h,092h,052h,096h,052h,09ah,052h,0a0h,052h,052h	; 5b85  R.R.R.R.R.R.R.RR
	defb 055h,092h,055h,0f8h,055h,0fch,055h,000h,056h,004h,056h,074h,056h	; 5b95  U.U.U.U.V.VtV

; ----------------------------------------------------------------------
; DATOS lista_5BA2: Lo que hay en una pantalla de la capa 1
;   0x5ba2..0x5c1f  (125 bytes)
DATA_lista_5BA2:
	defb 03eh,022h,052h,028h,052h,02ch,052h,032h,052h,038h,052h,03eh,052h,044h,052h,048h	; 5ba2  >"R(R,R2R8R>RDRH
	defb 052h,04ch,052h,050h,052h,054h,052h,058h,052h,05ch,052h,060h,052h,064h,052h,06ah	; 5bb2  RLRPRTRXR\R`RdRj
	defb 052h,06eh,052h,076h,052h,07ah,052h,07eh,052h,082h,052h,086h,052h,08ah,052h,08eh	; 5bc2  RnRvRzR~R.R.R.R.
	defb 052h,092h,052h,09ah,052h,0a0h,052h,0a4h,052h,0a8h,052h,0ach,052h,0b0h,052h,0b6h	; 5bd2  R.R.R.R.R.R.R.R.
	defb 052h,0bch,052h,0c0h,052h,0c4h,052h,0c8h,052h,0cch,052h,0d0h,052h,0d4h,052h,0d8h	; 5be2  R.R.R.R.R.R.R.R.
	defb 052h,0dch,052h,0e0h,052h,0e6h,052h,0ech,052h,0f2h,052h,002h,053h,006h,053h,00ah	; 5bf2  R.R.R.R.R.R.S.S.
	defb 053h,01ah,053h,024h,053h,028h,053h,034h,053h,03ch,053h,040h,053h,044h,053h,048h	; 5c02  S.S$S(S4S<S@SDSH
	defb 053h,04ch,053h,04ah,055h,052h,055h,0f8h,055h,078h,056h,07ch,056h	; 5c12  SLSJURU.UxV|V

; ----------------------------------------------------------------------
; DATOS lista_5C1F: Lo que hay en una pantalla de la capa 1
;   0x5c1f..0x5c90  (113 bytes)
DATA_lista_5C1F:
	defb 038h,066h,04bh,06ch,04bh,050h,052h,09ah,052h,0a4h,052h,0a8h,052h,0ach,052h,0b0h	; 5c1f  8fKlKPR.R.R.R.R.
	defb 052h,0b6h,052h,0bch,052h,0c0h,052h,0c4h,052h,0c8h,052h,0cch,052h,0d0h,052h,0d4h	; 5c2f  R.R.R.R.R.R.R.R.
	defb 052h,0d8h,052h,0dch,052h,0e0h,052h,0e6h,052h,0ech,052h,0f2h,052h,0f8h,052h,0feh	; 5c3f  R.R.R.R.R.R.R.R.
	defb 052h,002h,053h,006h,053h,00ah,053h,00eh,053h,014h,053h,01ah,053h,01eh,053h,024h	; 5c4f  R.S.S.S.S.S.S.S$
	defb 053h,028h,053h,02ch,053h,030h,053h,034h,053h,038h,053h,03ch,053h,040h,053h,044h	; 5c5f  S(S,S0S4S8S<S@SD
	defb 053h,048h,053h,04ch,053h,052h,053h,058h,053h,05ch,053h,060h,053h,064h,053h,068h	; 5c6f  SHSLSRSXS\S`SdSh
	defb 053h,06ch,053h,070h,053h,076h,053h,072h,054h,04ah,055h,078h,056h,07ch,056h,080h	; 5c7f  SlSpSvSrTJUxV|V.
	defb 056h	; 5c8f

; ----------------------------------------------------------------------
; DATOS lista_5C90: Lo que hay en una pantalla de la capa 1
;   0x5c90..0x5cf9  (105 bytes)
DATA_lista_5C90:
	defb 034h,066h,04bh,06ch,04bh,0f8h,052h,0feh,052h,00eh,053h,014h,053h,01eh,053h,02ch	; 5c90  4fKlK.R.R.S.S.S,
	defb 053h,030h,053h,038h,053h,052h,053h,058h,053h,05ch,053h,060h,053h,064h,053h,068h	; 5ca0  S0S8SRSXS\S`SdSh
	defb 053h,06ch,053h,070h,053h,076h,053h,07ch,053h,080h,053h,084h,053h,08ah,053h,08eh	; 5cb0  SlSpSvS|S.S.S.S.
	defb 053h,094h,053h,098h,053h,09ch,053h,0a0h,053h,0a4h,053h,0a8h,053h,0c0h,053h,0c4h	; 5cc0  S.S.S.S.S.S.S.S.
	defb 053h,0c8h,053h,06eh,054h,072h,054h,076h,054h,07ah,054h,07eh,054h,082h,054h,086h	; 5cd0  S.SnTrTvTzT~T.T.
	defb 054h,08ah,054h,09eh,054h,0bch,054h,0feh,054h,080h,055h,08ah,055h,08eh,055h,0ech	; 5ce0  T.T.T.T.T.U.U.U.
	defb 055h,0f0h,055h,0f4h,055h,048h,056h,080h,056h	; 5cf0  U.U.UHV.V

; ----------------------------------------------------------------------
; DATOS lista_5CF9: Lo que hay en una pantalla de la capa 1
;   0x5cf9..0x5d74  (123 bytes)
DATA_lista_5CF9:
	defb 03dh,058h,053h,06ch,053h,076h,053h,07ch,053h,080h,053h,084h,053h,08ah,053h,08eh	; 5cf9  =XSlSvS|S.S.S.S.
	defb 053h,094h,053h,098h,053h,09ch,053h,0a0h,053h,0a4h,053h,0a8h,053h,0ach,053h,0b0h	; 5d09  S.S.S.S.S.S.S.S.
	defb 053h,0b4h,053h,0b8h,053h,0bch,053h,0c0h,053h,0c4h,053h,0c8h,053h,0ceh,053h,0d2h	; 5d19  S.S.S.S.S.S.S.S.
	defb 053h,0d6h,053h,028h,054h,034h,054h,054h,054h,058h,054h,05ch,054h,062h,054h,066h	; 5d29  S.S(T4TTTXT\TbTf
	defb 054h,06eh,054h,076h,054h,07ah,054h,07eh,054h,082h,054h,086h,054h,08ah,054h,08eh	; 5d39  TnTvTzT~T.T.T.T.
	defb 054h,092h,054h,098h,054h,09eh,054h,0a4h,054h,0aah,054h,0b0h,054h,0b6h,054h,0bch	; 5d49  T.T.T.T.T.T.T.T.
	defb 054h,0c6h,054h,0dah,054h,0e0h,054h,0feh,054h,080h,055h,086h,055h,08ah,055h,08eh	; 5d59  T.T.T.T.T.U.U.U.
	defb 055h,0e8h,055h,0ech,055h,0f0h,055h,0f4h,055h,048h,056h	; 5d69  U.U.U.U.UHV

; ----------------------------------------------------------------------
; DATOS lista_5D74: Lo que hay en una pantalla de la capa 1
;   0x5d74..0x5e07  (147 bytes)
DATA_lista_5D74:
	defb 049h,05ah,04bh,060h,04bh,0ach,053h,0b0h,053h,0b4h,053h,0b8h,053h,0bch,053h,0ceh	; 5d74  IZK`K.S.S.S.S.S.
	defb 053h,0d2h,053h,0d6h,053h,0dch,053h,0e2h,053h,0e8h,053h,0ech,053h,0f0h,053h,0f4h	; 5d84  S.S.S.S.S.S.S.S.
	defb 053h,0f8h,053h,0fch,053h,000h,054h,004h,054h,008h,054h,00ch,054h,010h,054h,016h	; 5d94  S.S.S.T.T.T.T.T.
	defb 054h,01ch,054h,022h,054h,028h,054h,02ch,054h,030h,054h,034h,054h,038h,054h,03ch	; 5da4  T.T"T(T,T0T4T8T<
	defb 054h,040h,054h,044h,054h,048h,054h,04ch,054h,050h,054h,054h,054h,058h,054h,05ch	; 5db4  T@TDTHTLTPTTTXT\
	defb 054h,062h,054h,066h,054h,06ah,054h,08ah,054h,08eh,054h,092h,054h,098h,054h,0a4h	; 5dc4  TbTfTjT.T.T.T.T.
	defb 054h,0aah,054h,0b0h,054h,0b6h,054h,0bch,054h,0c2h,054h,0c6h,054h,0cah,054h,0ceh	; 5dd4  T.T.T.T.T.T.T.T.
	defb 054h,0d2h,054h,0d6h,054h,0dah,054h,0e0h,054h,0e4h,054h,0e8h,054h,0ech,054h,0f0h	; 5de4  T.T.T.T.T.T.T.T.
	defb 054h,0f4h,054h,0f8h,054h,002h,055h,008h,055h,012h,055h,086h,055h,0e4h,055h,0e8h	; 5df4  T.T.T.U.U.U.U.U.
	defb 055h,084h,056h	; 5e04

; ----------------------------------------------------------------------
; DATOS lista_5E07: Lo que hay en una pantalla de la capa 1
;   0x5e07..0x5e7e  (119 bytes)
DATA_lista_5E07:
	defb 03bh,04ah,04bh,05ah,04bh,060h,04bh,0e8h,04fh,0d6h,053h,0dch,053h,0e2h,053h,0e8h	; 5e07  ;JKZK`K.O.S.S.S.
	defb 053h,0ech,053h,0f0h,053h,0f4h,053h,0f8h,053h,0fch,053h,000h,054h,004h,054h,008h	; 5e17  S.S.S.S.S.S.T.T.
	defb 054h,00ch,054h,010h,054h,016h,054h,01ch,054h,022h,054h,02ch,054h,030h,054h,034h	; 5e27  T.T.T.T.T"T,T0T4
	defb 054h,038h,054h,03ch,054h,040h,054h,044h,054h,048h,054h,04ch,054h,050h,054h,06ah	; 5e37  T8T<T@TDTHTLTPTj
	defb 054h,0c2h,054h,0cah,054h,0ceh,054h,0d2h,054h,0d6h,054h,0e4h,054h,0e8h,054h,0ech	; 5e47  T.T.T.T.T.T.T.T.
	defb 054h,0f0h,054h,0f4h,054h,0f8h,054h,002h,055h,008h,055h,012h,055h,01ch,055h,020h	; 5e57  T.T.T.T.U.U.U.U 
	defb 055h,024h,055h,028h,055h,034h,055h,040h,055h,06ch,055h,070h,055h,074h,055h,078h	; 5e67  U$U(U4U@UlUpUtUx
	defb 055h,07ch,055h,0e4h,055h,084h,056h	; 5e77

; ----------------------------------------------------------------------
; DATOS lista_5E7E: Lo que hay en una pantalla de la capa 1
;   0x5e7e..0x5ecb  (77 bytes)
DATA_lista_5E7E:
	defb 026h,04ah,04bh,050h,04bh,038h,04fh,03eh,04fh,042h,04fh,046h,04fh,06ch,04fh,072h	; 5e7e  &JKPK8O>OBOFOlOr
	defb 04fh,0ach,04fh,0b2h,04fh,0b8h,04fh,0bch,04fh,0d0h,04fh,0d4h,04fh,0d8h,04fh,0dch	; 5e8e  O.O.O.O.O.O.O.O.
	defb 04fh,0e0h,04fh,0e4h,04fh,0e8h,04fh,012h,055h,018h,055h,01ch,055h,020h,055h,024h	; 5e9e  O.O.O.O.U.U.U U$
	defb 055h,028h,055h,02ch,055h,030h,055h,034h,055h,03ah,055h,040h,055h,046h,055h,068h	; 5eae  U(U,U0U4U:U@UFUh
	defb 055h,06ch,055h,070h,055h,074h,055h,078h,055h,07ch,055h,0e0h,055h	; 5ebe  UlUpUtUxU|U.U

; ----------------------------------------------------------------------
; DATOS lista_5ECB: Lo que hay en una pantalla de la capa 1
;   0x5ecb..0x5f48  (125 bytes)
DATA_lista_5ECB:
	defb 03eh,050h,04bh,038h,04fh,03eh,04fh,042h,04fh,046h,04fh,04ah,04fh,04eh,04fh,052h	; 5ecb  >PK8O>OBOFOJONOR
	defb 04fh,056h,04fh,05ah,04fh,05eh,04fh,062h,04fh,066h,04fh,06ch,04fh,072h,04fh,078h	; 5edb  OVOZO^ObOfOlOrOx
	defb 04fh,07eh,04fh,082h,04fh,088h,04fh,08ch,04fh,090h,04fh,094h,04fh,09ah,04fh,0a0h	; 5eeb  O~O.O.O.O.O.O.O.
	defb 04fh,0a4h,04fh,0a8h,04fh,0ach,04fh,0b2h,04fh,0b8h,04fh,0bch,04fh,0c0h,04fh,0c4h	; 5efb  O.O.O.O.O.O.O.O.
	defb 04fh,0c8h,04fh,0cch,04fh,0d0h,04fh,0d4h,04fh,0d8h,04fh,0dch,04fh,0e0h,04fh,0e4h	; 5f0b  O.O.O.O.O.O.O.O.
	defb 04fh,0eeh,04fh,0f2h,04fh,012h,050h,0ach,050h,0b2h,050h,0b6h,050h,0bch,050h,0c8h	; 5f1b  O.O.O.P.P.P.P.P.
	defb 050h,018h,055h,01ch,055h,028h,055h,02ch,055h,030h,055h,03ah,055h,046h,055h,064h	; 5f2b  P.U.U(U,U0U:UFUd
	defb 055h,068h,055h,0dch,055h,0e0h,055h,088h,056h,08ch,056h,090h,056h	; 5f3b  UhU.U.U.V.V.V

; ----------------------------------------------------------------------
; DATOS lista_5F48: Lo que hay en una pantalla de la capa 1
;   0x5f48..0x5fc7  (127 bytes)
DATA_lista_5F48:
	defb 03fh,046h,04fh,04ah,04fh,04eh,04fh,052h,04fh,056h,04fh,05ah,04fh,05eh,04fh,062h	; 5f48  ?FOJONOROVOZO^Ob
	defb 04fh,066h,04fh,06ch,04fh,078h,04fh,07eh,04fh,082h,04fh,088h,04fh,08ch,04fh,090h	; 5f58  OfOlOxO~O.O.O.O.
	defb 04fh,094h,04fh,09ah,04fh,0a0h,04fh,0a4h,04fh,0a8h,04fh,0c0h,04fh,0c4h,04fh,0c8h	; 5f68  O.O.O.O.O.O.O.O.
	defb 04fh,0cch,04fh,0eeh,04fh,0f2h,04fh,0f6h,04fh,0fah,04fh,000h,050h,006h,050h,00ah	; 5f78  O.O.O.O.O.O.P.P.
	defb 050h,00eh,050h,012h,050h,016h,050h,01ch,050h,022h,050h,028h,050h,02eh,050h,032h	; 5f88  P.P.P.P.P"P(P.P2
	defb 050h,036h,050h,03ah,050h,03eh,050h,042h,050h,046h,050h,088h,050h,08ch,050h,090h	; 5f98  P6P:P>PBPFP.P.P.
	defb 050h,094h,050h,098h,050h,0ach,050h,0b2h,050h,0b6h,050h,0bch,050h,0c2h,050h,0c8h	; 5fa8  P.P.P.P.P.P.P.P.
	defb 050h,00eh,055h,064h,055h,0d8h,055h,0dch,055h,088h,056h,08ch,056h,090h,056h	; 5fb8  P.UdU.U.U.V.V.V

; ----------------------------------------------------------------------
; DATOS lista_5FC7: Lo que hay en una pantalla de la capa 1
;   0x5fc7..0x603c  (117 bytes)
DATA_lista_5FC7:
	defb 03ah,0f2h,04fh,0f6h,04fh,0fah,04fh,000h,050h,006h,050h,00ah,050h,00eh,050h,016h	; 5fc7  :.O.O.O.P.P.P.P.
	defb 050h,01ch,050h,022h,050h,028h,050h,02eh,050h,032h,050h,036h,050h,03ah,050h,03eh	; 5fd7  P.P"P(P.P2P6P:P>
	defb 050h,042h,050h,046h,050h,04ch,050h,050h,050h,054h,050h,05ah,050h,05eh,050h,064h	; 5fe7  PBPFPLPPPTPZP^Pd
	defb 050h,068h,050h,06ch,050h,070h,050h,074h,050h,078h,050h,07eh,050h,084h,050h,088h	; 5ff7  PhPlPpPtPxP~P.P.
	defb 050h,08ch,050h,090h,050h,094h,050h,098h,050h,09ch,050h,0a0h,050h,0a4h,050h,0a8h	; 6007  P.P.P.P.P.P.P.P.
	defb 050h,0b6h,050h,0c2h,050h,0cch,050h,0d0h,050h,0d4h,050h,0d8h,050h,0e0h,050h,0ech	; 6017  P.P.P.P.P.P.P.P.
	defb 050h,0fch,050h,002h,051h,00eh,055h,056h,055h,05ah,055h,05eh,055h,0cch,055h,0d0h	; 6027  P.P.Q.UVUZU^U.U.
	defb 055h,0d4h,055h,0d8h,055h	; 6037

; ----------------------------------------------------------------------
; DATOS lista_603C: Lo que hay en una pantalla de la capa 1
;   0x603c..0x6091  (85 bytes)
DATA_lista_603C:
	defb 02ah,04ch,050h,050h,050h,054h,050h,05ah,050h,05eh,050h,064h,050h,068h,050h,06ch	; 603c  *LPPPTPZP^PdPhPl
	defb 050h,070h,050h,074h,050h,078h,050h,07eh,050h,084h,050h,09ch,050h,0a0h,050h,0a4h	; 604c  PpPtPxP~P.P.P.P.
	defb 050h,0a8h,050h,0cch,050h,0d0h,050h,0d4h,050h,0d8h,050h,0e0h,050h,0e4h,050h,0e8h	; 605c  P.P.P.P.P.P.P.P.
	defb 050h,0ech,050h,0f0h,050h,0f4h,050h,0f8h,050h,0fch,050h,002h,051h,008h,051h,00eh	; 606c  P.P.P.P.P.P.Q.Q.
	defb 051h,014h,051h,01ah,051h,00eh,055h,056h,055h,05ah,055h,05eh,055h,0cch,055h,0d0h	; 607c  Q.Q.Q.UVUZU^U.U.
	defb 055h,0d4h,055h,0d8h,055h	; 608c

; ----------------------------------------------------------------------
; DATOS capa_1: Que lista toca en cada pantalla
;   0x6091..0x60bd  (44 bytes)
DATA_capa_1:
	defb 094h,056h,019h,057h,09ch,057h,01dh,058h,0a2h,058h,021h,059h,08ch,059h,009h,05ah	; 6091  .V.W.W.X.X!Y.Y.Z
	defb 098h,05ah,025h,05bh,0a2h,05bh,01fh,05ch,090h,05ch,0f9h,05ch,074h,05dh,007h,05eh	; 60a1  .Z%[.[.\.\.\t].^
	defb 07eh,05eh,0cbh,05eh,048h,05fh,0c7h,05fh,03ch,060h,03ch,060h	; 60b1  ~^.^H_._<`<`

; ----------------------------------------------------------------------
; DATOS trozo_60BD: El dibujo 50, en X 0 y linea 144
;   0x60bd..0x60c1  (4 bytes)
DATA_trozo_60BD:
	defb 032h,000h,000h,012h	; 60bd

; ----------------------------------------------------------------------
; DATOS trozo_60C1: El dibujo 50, en X 120 y linea 144
;   0x60c1..0x60c5  (4 bytes)
DATA_trozo_60C1:
	defb 032h,078h,000h,012h	; 60c1

; ----------------------------------------------------------------------
; DATOS trozo_60C5: El dibujo 50, en X 240 y linea 144
;   0x60c5..0x60c9  (4 bytes)
DATA_trozo_60C5:
	defb 032h,0f0h,000h,012h	; 60c5

; ----------------------------------------------------------------------
; DATOS trozo_60C9: El dibujo 51, en X 288 y linea 144
;   0x60c9..0x60cd  (4 bytes)
DATA_trozo_60C9:
	defb 033h,020h,001h,012h	; 60c9

; ----------------------------------------------------------------------
; DATOS trozo_60CD: El dibujo 51, en X 48 y linea 144
;   0x60cd..0x60d1  (4 bytes)
DATA_trozo_60CD:
	defb 033h,030h,000h,012h	; 60cd

; ----------------------------------------------------------------------
; DATOS trozo_60D1: El dibujo 52, en X 96 y linea 160
;   0x60d1..0x60d5  (4 bytes)
DATA_trozo_60D1:
	defb 034h,060h,000h,014h	; 60d1

; ----------------------------------------------------------------------
; DATOS trozo_60D5: El dibujo 52, en X 216 y linea 160
;   0x60d5..0x60d9  (4 bytes)
DATA_trozo_60D5:
	defb 034h,0d8h,000h,014h	; 60d5

; ----------------------------------------------------------------------
; DATOS trozo_60D9: El dibujo 52, en X 336 y linea 160
;   0x60d9..0x60dd  (4 bytes)
DATA_trozo_60D9:
	defb 034h,050h,001h,014h	; 60d9

; ----------------------------------------------------------------------
; DATOS trozo_60DD: El dibujo 51, en X 168 y linea 144
;   0x60dd..0x60e1  (4 bytes)
DATA_trozo_60DD:
	defb 033h,0a8h,000h,012h	; 60dd

; ----------------------------------------------------------------------
; DATOS trozo_60E1: El dibujo 50, en X 360 y linea 144, repetido
;   0x60e1..0x60e7  (6 bytes)
DATA_trozo_60E1:
	defb 032h,068h,081h,012h,00ch,004h	; 60e1

; ----------------------------------------------------------------------
; DATOS trozo_60E7: El dibujo 51, en X 456 y linea 144
;   0x60e7..0x60eb  (4 bytes)
DATA_trozo_60E7:
	defb 033h,0c8h,001h,012h	; 60e7

; ----------------------------------------------------------------------
; DATOS trozo_60EB: El dibujo 52, en X 504 y linea 160
;   0x60eb..0x60ef  (4 bytes)
DATA_trozo_60EB:
	defb 034h,0f8h,001h,014h	; 60eb

; ----------------------------------------------------------------------
; DATOS trozo_60EF: El dibujo 50, en X 528 y linea 144, repetido
;   0x60ef..0x60f5  (6 bytes)
DATA_trozo_60EF:
	defb 032h,010h,082h,012h,00ch,004h	; 60ef

; ----------------------------------------------------------------------
; DATOS trozo_60F5: El dibujo 51, en X 624 y linea 144
;   0x60f5..0x60f9  (4 bytes)
DATA_trozo_60F5:
	defb 033h,070h,002h,012h	; 60f5

; ----------------------------------------------------------------------
; DATOS trozo_60F9: El dibujo 52, en X 672 y linea 160
;   0x60f9..0x60fd  (4 bytes)
DATA_trozo_60F9:
	defb 034h,0a0h,002h,014h	; 60f9

; ----------------------------------------------------------------------
; DATOS trozo_60FD: El dibujo 50, en X 696 y linea 144
;   0x60fd..0x6101  (4 bytes)
DATA_trozo_60FD:
	defb 032h,0b8h,002h,012h	; 60fd

; ----------------------------------------------------------------------
; DATOS trozo_6101: El dibujo 51, en X 744 y linea 144
;   0x6101..0x6105  (4 bytes)
DATA_trozo_6101:
	defb 033h,0e8h,002h,012h	; 6101

; ----------------------------------------------------------------------
; DATOS trozo_6105: El dibujo 52, en X 792 y linea 160
;   0x6105..0x6109  (4 bytes)
DATA_trozo_6105:
	defb 034h,018h,003h,014h	; 6105

; ----------------------------------------------------------------------
; DATOS trozo_6109: El dibujo 50, en X 816 y linea 144, repetido
;   0x6109..0x610f  (6 bytes)
DATA_trozo_6109:
	defb 032h,030h,083h,012h,00ch,004h	; 6109

; ----------------------------------------------------------------------
; DATOS trozo_610F: El dibujo 51, en X 912 y linea 144
;   0x610f..0x6113  (4 bytes)
DATA_trozo_610F:
	defb 033h,090h,003h,012h	; 610f

; ----------------------------------------------------------------------
; DATOS trozo_6113: El dibujo 52, en X 960 y linea 160
;   0x6113..0x6117  (4 bytes)
DATA_trozo_6113:
	defb 034h,0c0h,003h,014h	; 6113

; ----------------------------------------------------------------------
; DATOS trozo_6117: El dibujo 50, en X 984 y linea 144, repetido
;   0x6117..0x611d  (6 bytes)
DATA_trozo_6117:
	defb 032h,0d8h,083h,012h,00ch,004h	; 6117

; ----------------------------------------------------------------------
; DATOS trozo_611D: El dibujo 51, en X 1080 y linea 144
;   0x611d..0x6121  (4 bytes)
DATA_trozo_611D:
	defb 033h,038h,004h,012h	; 611d

; ----------------------------------------------------------------------
; DATOS trozo_6121: El dibujo 52, en X 1128 y linea 160
;   0x6121..0x6125  (4 bytes)
DATA_trozo_6121:
	defb 034h,068h,004h,014h	; 6121

; ----------------------------------------------------------------------
; DATOS trozo_6125: El dibujo 51, en X 2464 y linea 144
;   0x6125..0x6129  (4 bytes)
DATA_trozo_6125:
	defb 033h,0a0h,009h,012h	; 6125

; ----------------------------------------------------------------------
; DATOS trozo_6129: El dibujo 57, en X 1544 y linea 152
;   0x6129..0x612d  (4 bytes)
DATA_trozo_6129:
	defb 039h,008h,006h,013h	; 6129

; ----------------------------------------------------------------------
; DATOS trozo_612D: El dibujo 51, en X 1552 y linea 144
;   0x612d..0x6131  (4 bytes)
DATA_trozo_612D:
	defb 033h,010h,006h,012h	; 612d

; ----------------------------------------------------------------------
; DATOS trozo_6131: El dibujo 56, en X 1512 y linea 168
;   0x6131..0x6135  (4 bytes)
DATA_trozo_6131:
	defb 038h,0e8h,005h,015h	; 6131

; ----------------------------------------------------------------------
; DATOS trozo_6135: El dibujo 52, en X 1600 y linea 160
;   0x6135..0x6139  (4 bytes)
DATA_trozo_6135:
	defb 034h,040h,006h,014h	; 6135

; ----------------------------------------------------------------------
; DATOS trozo_6139: El dibujo 50, en X 1632 y linea 144
;   0x6139..0x613d  (4 bytes)
DATA_trozo_6139:
	defb 032h,060h,006h,012h	; 6139

; ----------------------------------------------------------------------
; DATOS trozo_613D: El dibujo 52, en X 1520 y linea 160
;   0x613d..0x6141  (4 bytes)
DATA_trozo_613D:
	defb 034h,0f0h,005h,014h	; 613d

; ----------------------------------------------------------------------
; DATOS trozo_6141: El dibujo 51, en X 1680 y linea 144
;   0x6141..0x6145  (4 bytes)
DATA_trozo_6141:
	defb 033h,090h,006h,012h	; 6141

; ----------------------------------------------------------------------
; DATOS trozo_6145: El dibujo 52, en X 1728 y linea 160
;   0x6145..0x6149  (4 bytes)
DATA_trozo_6145:
	defb 034h,0c0h,006h,014h	; 6145

; ----------------------------------------------------------------------
; DATOS trozo_6149: El dibujo 50, en X 1760 y linea 144, repetido
;   0x6149..0x614f  (6 bytes)
DATA_trozo_6149:
	defb 032h,0e0h,086h,012h,00ch,004h	; 6149

; ----------------------------------------------------------------------
; DATOS trozo_614F: El dibujo 51, en X 1856 y linea 144
;   0x614f..0x6153  (4 bytes)
DATA_trozo_614F:
	defb 033h,040h,007h,012h	; 614f

; ----------------------------------------------------------------------
; DATOS trozo_6153: El dibujo 52, en X 1904 y linea 160
;   0x6153..0x6157  (4 bytes)
DATA_trozo_6153:
	defb 034h,070h,007h,014h	; 6153

; ----------------------------------------------------------------------
; DATOS trozo_6157: El dibujo 55, en X 1928 y linea 160
;   0x6157..0x615b  (4 bytes)
DATA_trozo_6157:
	defb 037h,088h,007h,014h	; 6157

; ----------------------------------------------------------------------
; DATOS trozo_615B: El dibujo 57, en X 1752 y linea 152
;   0x615b..0x615f  (4 bytes)
DATA_trozo_615B:
	defb 039h,0d8h,006h,013h	; 615b

; ----------------------------------------------------------------------
; DATOS trozo_615F: El dibujo 57, en X 1624 y linea 152
;   0x615f..0x6163  (4 bytes)
DATA_trozo_615F:
	defb 039h,058h,006h,013h	; 615f

; ----------------------------------------------------------------------
; DATOS trozo_6163: El dibujo 50, en X 2536 y linea 144
;   0x6163..0x6167  (4 bytes)
DATA_trozo_6163:
	defb 032h,0e8h,009h,012h	; 6163

; ----------------------------------------------------------------------
; DATOS trozo_6167: El dibujo 52, en X 2512 y linea 160
;   0x6167..0x616b  (4 bytes)
DATA_trozo_6167:
	defb 034h,0d0h,009h,014h	; 6167

; ----------------------------------------------------------------------
; DATOS trozo_616B: El dibujo 51, en X 2584 y linea 144
;   0x616b..0x616f  (4 bytes)
DATA_trozo_616B:
	defb 033h,018h,00ah,012h	; 616b

; ----------------------------------------------------------------------
; DATOS trozo_616F: El dibujo 52, en X 2632 y linea 160
;   0x616f..0x6173  (4 bytes)
DATA_trozo_616F:
	defb 034h,048h,00ah,014h	; 616f

; ----------------------------------------------------------------------
; DATOS trozo_6173: El dibujo 50, en X 2656 y linea 144, repetido
;   0x6173..0x6179  (6 bytes)
DATA_trozo_6173:
	defb 032h,060h,08ah,012h,00ch,004h	; 6173

; ----------------------------------------------------------------------
; DATOS trozo_6179: El dibujo 50, en X 2824 y linea 144
;   0x6179..0x617d  (4 bytes)
DATA_trozo_6179:
	defb 032h,008h,00bh,012h	; 6179

; ----------------------------------------------------------------------
; DATOS trozo_617D: El dibujo 52, en X 2800 y linea 160
;   0x617d..0x6181  (4 bytes)
DATA_trozo_617D:
	defb 034h,0f0h,00ah,014h	; 617d

; ----------------------------------------------------------------------
; DATOS trozo_6181: El dibujo 55, en X 1152 y linea 160
;   0x6181..0x6185  (4 bytes)
DATA_trozo_6181:
	defb 037h,080h,004h,014h	; 6181

; ----------------------------------------------------------------------
; DATOS trozo_6185: El dibujo 50, en X 5176 y linea 144
;   0x6185..0x6189  (4 bytes)
DATA_trozo_6185:
	defb 032h,038h,014h,012h	; 6185

; ----------------------------------------------------------------------
; DATOS trozo_6189: El dibujo 56, en X 5144 y linea 168
;   0x6189..0x618d  (4 bytes)
DATA_trozo_6189:
	defb 038h,018h,014h,015h	; 6189

; ----------------------------------------------------------------------
; DATOS trozo_618D: El dibujo 52, en X 5152 y linea 160
;   0x618d..0x6191  (4 bytes)
DATA_trozo_618D:
	defb 034h,020h,014h,014h	; 618d

; ----------------------------------------------------------------------
; DATOS trozo_6191: El dibujo 50, en X 5416 y linea 144
;   0x6191..0x6195  (4 bytes)
DATA_trozo_6191:
	defb 032h,028h,015h,012h	; 6191

; ----------------------------------------------------------------------
; DATOS trozo_6195: El dibujo 51, en X 5224 y linea 144
;   0x6195..0x6199  (4 bytes)
DATA_trozo_6195:
	defb 033h,068h,014h,012h	; 6195

; ----------------------------------------------------------------------
; DATOS trozo_6199: El dibujo 51, en X 5344 y linea 144
;   0x6199..0x619d  (4 bytes)
DATA_trozo_6199:
	defb 033h,0e0h,014h,012h	; 6199

; ----------------------------------------------------------------------
; DATOS trozo_619D: El dibujo 50, en X 5296 y linea 144
;   0x619d..0x61a1  (4 bytes)
DATA_trozo_619D:
	defb 032h,0b0h,014h,012h	; 619d

; ----------------------------------------------------------------------
; DATOS trozo_61A1: El dibujo 52, en X 5272 y linea 160
;   0x61a1..0x61a5  (4 bytes)
DATA_trozo_61A1:
	defb 034h,098h,014h,014h	; 61a1

; ----------------------------------------------------------------------
; DATOS trozo_61A5: El dibujo 52, en X 5392 y linea 160
;   0x61a5..0x61a9  (4 bytes)
DATA_trozo_61A5:
	defb 034h,010h,015h,014h	; 61a5

; ----------------------------------------------------------------------
; DATOS trozo_61A9: El dibujo 50, en X 4536 y linea 144, repetido
;   0x61a9..0x61af  (6 bytes)
DATA_trozo_61A9:
	defb 032h,0b8h,091h,012h,00ch,004h	; 61a9

; ----------------------------------------------------------------------
; DATOS trozo_61AF: El dibujo 52, en X 4760 y linea 160
;   0x61af..0x61b3  (4 bytes)
DATA_trozo_61AF:
	defb 034h,098h,012h,014h	; 61af

; ----------------------------------------------------------------------
; DATOS trozo_61B3: El dibujo 51, en X 4712 y linea 144
;   0x61b3..0x61b7  (4 bytes)
DATA_trozo_61B3:
	defb 033h,068h,012h,012h	; 61b3

; ----------------------------------------------------------------------
; DATOS trozo_61B7: El dibujo 55, en X 4784 y linea 160
;   0x61b7..0x61bb  (4 bytes)
DATA_trozo_61B7:
	defb 037h,0b0h,012h,014h	; 61b7

; ----------------------------------------------------------------------
; DATOS trozo_61BB: El dibujo 57, en X 4704 y linea 152
;   0x61bb..0x61bf  (4 bytes)
DATA_trozo_61BB:
	defb 039h,060h,012h,013h	; 61bb

; ----------------------------------------------------------------------
; DATOS trozo_61BF: El dibujo 52, en X 4680 y linea 160
;   0x61bf..0x61c3  (4 bytes)
DATA_trozo_61BF:
	defb 034h,048h,012h,014h	; 61bf

; ----------------------------------------------------------------------
; DATOS trozo_61C3: El dibujo 51, en X 4632 y linea 144
;   0x61c3..0x61c7  (4 bytes)
DATA_trozo_61C3:
	defb 033h,018h,012h,012h	; 61c3

; ----------------------------------------------------------------------
; DATOS trozo_61C7: El dibujo 57, en X 4528 y linea 152
;   0x61c7..0x61cb  (4 bytes)
DATA_trozo_61C7:
	defb 039h,0b0h,011h,013h	; 61c7

; ----------------------------------------------------------------------
; DATOS trozo_61CB: El dibujo 56, en X 2424 y linea 168
;   0x61cb..0x61cf  (4 bytes)
DATA_trozo_61CB:
	defb 038h,078h,009h,015h	; 61cb

; ----------------------------------------------------------------------
; DATOS trozo_61CF: El dibujo 52, en X 2432 y linea 160
;   0x61cf..0x61d3  (4 bytes)
DATA_trozo_61CF:
	defb 034h,080h,009h,014h	; 61cf

; ----------------------------------------------------------------------
; DATOS trozo_61D3: El dibujo 57, en X 2456 y linea 152
;   0x61d3..0x61d7  (4 bytes)
DATA_trozo_61D3:
	defb 039h,098h,009h,013h	; 61d3

; ----------------------------------------------------------------------
; DATOS trozo_61D7: El dibujo 51, en X 2752 y linea 144
;   0x61d7..0x61db  (4 bytes)
DATA_trozo_61D7:
	defb 033h,0c0h,00ah,012h	; 61d7

; ----------------------------------------------------------------------
; DATOS trozo_61DB: El dibujo 51, en X 2872 y linea 144
;   0x61db..0x61df  (4 bytes)
DATA_trozo_61DB:
	defb 033h,038h,00bh,012h	; 61db

; ----------------------------------------------------------------------
; DATOS trozo_61DF: El dibujo 52, en X 2920 y linea 160
;   0x61df..0x61e3  (4 bytes)
DATA_trozo_61DF:
	defb 034h,068h,00bh,014h	; 61df

; ----------------------------------------------------------------------
; DATOS trozo_61E3: El dibujo 55, en X 2944 y linea 160
;   0x61e3..0x61e7  (4 bytes)
DATA_trozo_61E3:
	defb 037h,080h,00bh,014h	; 61e3

; ----------------------------------------------------------------------
; DATOS trozo_61E7: El dibujo 57, en X 3400 y linea 152
;   0x61e7..0x61eb  (4 bytes)
DATA_trozo_61E7:
	defb 039h,048h,00dh,013h	; 61e7

; ----------------------------------------------------------------------
; DATOS trozo_61EB: El dibujo 51, en X 3408 y linea 144
;   0x61eb..0x61ef  (4 bytes)
DATA_trozo_61EB:
	defb 033h,050h,00dh,012h	; 61eb

; ----------------------------------------------------------------------
; DATOS trozo_61EF: El dibujo 56, en X 3368 y linea 168
;   0x61ef..0x61f3  (4 bytes)
DATA_trozo_61EF:
	defb 038h,028h,00dh,015h	; 61ef

; ----------------------------------------------------------------------
; DATOS trozo_61F3: El dibujo 52, en X 3456 y linea 160
;   0x61f3..0x61f7  (4 bytes)
DATA_trozo_61F3:
	defb 034h,080h,00dh,014h	; 61f3

; ----------------------------------------------------------------------
; DATOS trozo_61F7: El dibujo 50, en X 3488 y linea 144
;   0x61f7..0x61fb  (4 bytes)
DATA_trozo_61F7:
	defb 032h,0a0h,00dh,012h	; 61f7

; ----------------------------------------------------------------------
; DATOS trozo_61FB: El dibujo 52, en X 3376 y linea 160
;   0x61fb..0x61ff  (4 bytes)
DATA_trozo_61FB:
	defb 034h,030h,00dh,014h	; 61fb

; ----------------------------------------------------------------------
; DATOS trozo_61FF: El dibujo 51, en X 3536 y linea 144
;   0x61ff..0x6203  (4 bytes)
DATA_trozo_61FF:
	defb 033h,0d0h,00dh,012h	; 61ff

; ----------------------------------------------------------------------
; DATOS trozo_6203: El dibujo 52, en X 3584 y linea 160
;   0x6203..0x6207  (4 bytes)
DATA_trozo_6203:
	defb 034h,000h,00eh,014h	; 6203

; ----------------------------------------------------------------------
; DATOS trozo_6207: El dibujo 50, en X 3616 y linea 144, repetido
;   0x6207..0x620d  (6 bytes)
DATA_trozo_6207:
	defb 032h,020h,08eh,012h,00ch,004h	; 6207

; ----------------------------------------------------------------------
; DATOS trozo_620D: El dibujo 51, en X 3712 y linea 144
;   0x620d..0x6211  (4 bytes)
DATA_trozo_620D:
	defb 033h,080h,00eh,012h	; 620d

; ----------------------------------------------------------------------
; DATOS trozo_6211: El dibujo 52, en X 3760 y linea 160
;   0x6211..0x6215  (4 bytes)
DATA_trozo_6211:
	defb 034h,0b0h,00eh,014h	; 6211

; ----------------------------------------------------------------------
; DATOS trozo_6215: El dibujo 55, en X 3784 y linea 160
;   0x6215..0x6219  (4 bytes)
DATA_trozo_6215:
	defb 037h,0c8h,00eh,014h	; 6215

; ----------------------------------------------------------------------
; DATOS trozo_6219: El dibujo 57, en X 3608 y linea 152
;   0x6219..0x621d  (4 bytes)
DATA_trozo_6219:
	defb 039h,018h,00eh,013h	; 6219

; ----------------------------------------------------------------------
; DATOS trozo_621D: El dibujo 57, en X 3480 y linea 152
;   0x621d..0x6221  (4 bytes)
DATA_trozo_621D:
	defb 039h,098h,00dh,013h	; 621d

; ----------------------------------------------------------------------
; DATOS trozo_6221: El dibujo 56, en X 4416 y linea 168
;   0x6221..0x6225  (4 bytes)
DATA_trozo_6221:
	defb 038h,040h,011h,015h	; 6221

; ----------------------------------------------------------------------
; DATOS trozo_6225: El dibujo 52, en X 4424 y linea 160
;   0x6225..0x6229  (4 bytes)
DATA_trozo_6225:
	defb 034h,048h,011h,014h	; 6225

; ----------------------------------------------------------------------
; DATOS trozo_6229: El dibujo 51, en X 4456 y linea 144
;   0x6229..0x622d  (4 bytes)
DATA_trozo_6229:
	defb 033h,068h,011h,012h	; 6229

; ----------------------------------------------------------------------
; DATOS trozo_622D: El dibujo 52, en X 4504 y linea 160
;   0x622d..0x6231  (4 bytes)
DATA_trozo_622D:
	defb 034h,098h,011h,014h	; 622d

; ----------------------------------------------------------------------
; DATOS trozo_6231: El dibujo 57, en X 4448 y linea 152
;   0x6231..0x6235  (4 bytes)
DATA_trozo_6231:
	defb 039h,060h,011h,013h	; 6231

; ----------------------------------------------------------------------
; DATOS trozo_6235: El dibujo 49, en X 8 y linea 112
;   0x6235..0x6239  (4 bytes)
DATA_trozo_6235:
	defb 0b1h,008h,000h,00eh	; 6235

; ----------------------------------------------------------------------
; DATOS trozo_6239: El dibujo 53, en X 128 y linea 136
;   0x6239..0x623d  (4 bytes)
DATA_trozo_6239:
	defb 0b5h,080h,000h,011h	; 6239

; ----------------------------------------------------------------------
; DATOS trozo_623D: El dibujo 54, en X 248 y linea 112
;   0x623d..0x6241  (4 bytes)
DATA_trozo_623D:
	defb 0b6h,0f8h,000h,00eh	; 623d

; ----------------------------------------------------------------------
; DATOS trozo_6241: El dibujo 61, en X 352 y linea 32
;   0x6241..0x6245  (4 bytes)
DATA_trozo_6241:
	defb 0bdh,060h,001h,004h	; 6241

; ----------------------------------------------------------------------
; DATOS trozo_6245: El dibujo 60, en X 368 y linea 48, repetido
;   0x6245..0x624b  (6 bytes)
DATA_trozo_6245:
	defb 0bch,070h,081h,006h,004h,00ch	; 6245

; ----------------------------------------------------------------------
; DATOS trozo_624B: El dibujo 53, en X 416 y linea 136
;   0x624b..0x624f  (4 bytes)
DATA_trozo_624B:
	defb 0b5h,0a0h,001h,011h	; 624b

; ----------------------------------------------------------------------
; DATOS trozo_624F: El dibujo 54, en X 536 y linea 112
;   0x624f..0x6253  (4 bytes)
DATA_trozo_624F:
	defb 0b6h,018h,002h,00eh	; 624f

; ----------------------------------------------------------------------
; DATOS trozo_6253: El dibujo 53, en X 584 y linea 136
;   0x6253..0x6257  (4 bytes)
DATA_trozo_6253:
	defb 0b5h,048h,002h,011h	; 6253

; ----------------------------------------------------------------------
; DATOS trozo_6257: El dibujo 49, en X 704 y linea 112
;   0x6257..0x625b  (4 bytes)
DATA_trozo_6257:
	defb 0b1h,0c0h,002h,00eh	; 6257

; ----------------------------------------------------------------------
; DATOS trozo_625B: El dibujo 49, en X 824 y linea 112
;   0x625b..0x625f  (4 bytes)
DATA_trozo_625B:
	defb 0b1h,038h,003h,00eh	; 625b

; ----------------------------------------------------------------------
; DATOS trozo_625F: El dibujo 53, en X 872 y linea 136
;   0x625f..0x6263  (4 bytes)
DATA_trozo_625F:
	defb 0b5h,068h,003h,011h	; 625f

; ----------------------------------------------------------------------
; DATOS trozo_6263: El dibujo 61, en X 976 y linea 32
;   0x6263..0x6267  (4 bytes)
DATA_trozo_6263:
	defb 0bdh,0d0h,003h,004h	; 6263

; ----------------------------------------------------------------------
; DATOS trozo_6267: El dibujo 60, en X 992 y linea 48, repetido
;   0x6267..0x626d  (6 bytes)
DATA_trozo_6267:
	defb 0bch,0e0h,083h,006h,004h,00ch	; 6267

; ----------------------------------------------------------------------
; DATOS trozo_626D: El dibujo 54, en X 1040 y linea 112
;   0x626d..0x6271  (4 bytes)
DATA_trozo_626D:
	defb 0b6h,010h,004h,00eh	; 626d

; ----------------------------------------------------------------------
; DATOS trozo_6271: El dibujo 38, en X 1264 y linea 152
;   0x6271..0x6275  (4 bytes)
DATA_trozo_6271:
	defb 0a6h,0f0h,004h,013h	; 6271

; ----------------------------------------------------------------------
; DATOS trozo_6275: El dibujo 46, en X 1256 y linea 168
;   0x6275..0x6279  (4 bytes)
DATA_trozo_6275:
	defb 0aeh,0e8h,004h,015h	; 6275

; ----------------------------------------------------------------------
; DATOS trozo_6279: El dibujo 47, en X 1424 y linea 168
;   0x6279..0x627d  (4 bytes)
DATA_trozo_6279:
	defb 0afh,090h,005h,015h	; 6279

; ----------------------------------------------------------------------
; DATOS trozo_627D: El dibujo 49, en X 1640 y linea 112
;   0x627d..0x6281  (4 bytes)
DATA_trozo_627D:
	defb 0b1h,068h,006h,00eh	; 627d

; ----------------------------------------------------------------------
; DATOS trozo_6281: El dibujo 53, en X 1768 y linea 136
;   0x6281..0x6285  (4 bytes)
DATA_trozo_6281:
	defb 0b5h,0e8h,006h,011h	; 6281

; ----------------------------------------------------------------------
; DATOS trozo_6285: El dibujo 60, en X 1816 y linea 16, repetido
;   0x6285..0x628b  (6 bytes)
DATA_trozo_6285:
	defb 0bch,018h,087h,002h,004h,010h	; 6285

; ----------------------------------------------------------------------
; DATOS trozo_628B: El dibujo 38, en X 2128 y linea 152
;   0x628b..0x628f  (4 bytes)
DATA_trozo_628B:
	defb 0a6h,050h,008h,013h	; 628b

; ----------------------------------------------------------------------
; DATOS trozo_628F: El dibujo 47, en X 2320 y linea 168
;   0x628f..0x6293  (4 bytes)
DATA_trozo_628F:
	defb 0afh,010h,009h,015h	; 628f

; ----------------------------------------------------------------------
; DATOS trozo_6293: El dibujo 49, en X 2544 y linea 112
;   0x6293..0x6297  (4 bytes)
DATA_trozo_6293:
	defb 0b1h,0f0h,009h,00eh	; 6293

; ----------------------------------------------------------------------
; DATOS trozo_6297: El dibujo 53, en X 2664 y linea 136
;   0x6297..0x629b  (4 bytes)
DATA_trozo_6297:
	defb 0b5h,068h,00ah,011h	; 6297

; ----------------------------------------------------------------------
; DATOS trozo_629B: El dibujo 54, en X 2712 y linea 112
;   0x629b..0x629f  (4 bytes)
DATA_trozo_629B:
	defb 0b6h,098h,00ah,00eh	; 629b

; ----------------------------------------------------------------------
; DATOS trozo_629F: El dibujo 61, en X 2816 y linea 32
;   0x629f..0x62a3  (4 bytes)
DATA_trozo_629F:
	defb 0bdh,000h,00bh,004h	; 629f

; ----------------------------------------------------------------------
; DATOS trozo_62A3: El dibujo 60, en X 2832 y linea 48, repetido
;   0x62a3..0x62a9  (6 bytes)
DATA_trozo_62A3:
	defb 0bch,010h,08bh,006h,004h,00ch	; 62a3

; ----------------------------------------------------------------------
; DATOS trozo_62A9: El dibujo 46, en X 3048 y linea 168
;   0x62a9..0x62ad  (4 bytes)
DATA_trozo_62A9:
	defb 0aeh,0e8h,00bh,015h	; 62a9

; ----------------------------------------------------------------------
; DATOS trozo_62AD: El dibujo 38, en X 3056 y linea 152
;   0x62ad..0x62b1  (4 bytes)
DATA_trozo_62AD:
	defb 0a6h,0f0h,00bh,013h	; 62ad

; ----------------------------------------------------------------------
; DATOS trozo_62B1: El dibujo 47, en X 3280 y linea 168
;   0x62b1..0x62b5  (4 bytes)
DATA_trozo_62B1:
	defb 0afh,0d0h,00ch,015h	; 62b1

; ----------------------------------------------------------------------
; DATOS trozo_62B5: El dibujo 49, en X 3496 y linea 112
;   0x62b5..0x62b9  (4 bytes)
DATA_trozo_62B5:
	defb 0b1h,0a8h,00dh,00eh	; 62b5

; ----------------------------------------------------------------------
; DATOS trozo_62B9: El dibujo 53, en X 3624 y linea 136
;   0x62b9..0x62bd  (4 bytes)
DATA_trozo_62B9:
	defb 0b5h,028h,00eh,011h	; 62b9

; ----------------------------------------------------------------------
; DATOS trozo_62BD: El dibujo 60, en X 3672 y linea 16, repetido
;   0x62bd..0x62c3  (6 bytes)
DATA_trozo_62BD:
	defb 0bch,058h,08eh,002h,004h,010h	; 62bd

; ----------------------------------------------------------------------
; DATOS trozo_62C3: El dibujo 38, en X 3984 y linea 152
;   0x62c3..0x62c7  (4 bytes)
DATA_trozo_62C3:
	defb 0a6h,090h,00fh,013h	; 62c3

; ----------------------------------------------------------------------
; DATOS trozo_62C7: El dibujo 47, en X 4336 y linea 168
;   0x62c7..0x62cb  (4 bytes)
DATA_trozo_62C7:
	defb 0afh,0f0h,010h,015h	; 62c7

; ----------------------------------------------------------------------
; DATOS trozo_62CB: El dibujo 61, en X 4528 y linea 32
;   0x62cb..0x62cf  (4 bytes)
DATA_trozo_62CB:
	defb 0bdh,0b0h,011h,004h	; 62cb

; ----------------------------------------------------------------------
; DATOS trozo_62CF: El dibujo 60, en X 4544 y linea 48, repetido
;   0x62cf..0x62d5  (6 bytes)
DATA_trozo_62CF:
	defb 0bch,0c0h,091h,006h,004h,00ch	; 62cf

; ----------------------------------------------------------------------
; DATOS trozo_62D5: El dibujo 53, en X 4592 y linea 136
;   0x62d5..0x62d9  (4 bytes)
DATA_trozo_62D5:
	defb 0b5h,0f0h,011h,011h	; 62d5

; ----------------------------------------------------------------------
; DATOS trozo_62D9: El dibujo 46, en X 4888 y linea 168
;   0x62d9..0x62dd  (4 bytes)
DATA_trozo_62D9:
	defb 0aeh,018h,013h,015h	; 62d9

; ----------------------------------------------------------------------
; DATOS trozo_62DD: El dibujo 38, en X 4896 y linea 152
;   0x62dd..0x62e1  (4 bytes)
DATA_trozo_62DD:
	defb 0a6h,020h,013h,013h	; 62dd

; ----------------------------------------------------------------------
; DATOS trozo_62E1: El dibujo 47, en X 5056 y linea 168
;   0x62e1..0x62e5  (4 bytes)
DATA_trozo_62E1:
	defb 0afh,0c0h,013h,015h	; 62e1

; ----------------------------------------------------------------------
; DATOS trozo_62E5: El dibujo 61, en X 5168 y linea 32
;   0x62e5..0x62e9  (4 bytes)
DATA_trozo_62E5:
	defb 0bdh,030h,014h,004h	; 62e5

; ----------------------------------------------------------------------
; DATOS trozo_62E9: El dibujo 60, en X 5184 y linea 48, repetido
;   0x62e9..0x62ef  (6 bytes)
DATA_trozo_62E9:
	defb 0bch,040h,094h,006h,004h,00ch	; 62e9

; ----------------------------------------------------------------------
; DATOS trozo_62EF: El dibujo 54, en X 5424 y linea 112
;   0x62ef..0x62f3  (4 bytes)
DATA_trozo_62EF:
	defb 0b6h,030h,015h,00eh	; 62ef

; ----------------------------------------------------------------------
; DATOS trozo_62F3: El dibujo 49, en X 5304 y linea 112
;   0x62f3..0x62f7  (4 bytes)
DATA_trozo_62F3:
	defb 0b1h,0b8h,014h,00eh	; 62f3

; ----------------------------------------------------------------------
; DATOS trozo_62F7: El dibujo 38, en X 1296 y linea 152
;   0x62f7..0x62fb  (4 bytes)
DATA_trozo_62F7:
	defb 0a6h,010h,005h,013h	; 62f7

; ----------------------------------------------------------------------
; DATOS trozo_62FB: El dibujo 38, en X 1328 y linea 152
;   0x62fb..0x62ff  (4 bytes)
DATA_trozo_62FB:
	defb 0a6h,030h,005h,013h	; 62fb

; ----------------------------------------------------------------------
; DATOS trozo_62FF: El dibujo 38, en X 1360 y linea 152
;   0x62ff..0x6303  (4 bytes)
DATA_trozo_62FF:
	defb 0a6h,050h,005h,013h	; 62ff

; ----------------------------------------------------------------------
; DATOS trozo_6303: El dibujo 38, en X 1392 y linea 152
;   0x6303..0x6307  (4 bytes)
DATA_trozo_6303:
	defb 0a6h,070h,005h,013h	; 6303

; ----------------------------------------------------------------------
; DATOS trozo_6307: El dibujo 38, en X 2160 y linea 152
;   0x6307..0x630b  (4 bytes)
DATA_trozo_6307:
	defb 0a6h,070h,008h,013h	; 6307

; ----------------------------------------------------------------------
; DATOS trozo_630B: El dibujo 38, en X 2192 y linea 152
;   0x630b..0x630f  (4 bytes)
DATA_trozo_630B:
	defb 0a6h,090h,008h,013h	; 630b

; ----------------------------------------------------------------------
; DATOS trozo_630F: El dibujo 38, en X 2224 y linea 152
;   0x630f..0x6313  (4 bytes)
DATA_trozo_630F:
	defb 0a6h,0b0h,008h,013h	; 630f

; ----------------------------------------------------------------------
; DATOS trozo_6313: El dibujo 38, en X 2256 y linea 152
;   0x6313..0x6317  (4 bytes)
DATA_trozo_6313:
	defb 0a6h,0d0h,008h,013h	; 6313

; ----------------------------------------------------------------------
; DATOS trozo_6317: El dibujo 38, en X 2288 y linea 152
;   0x6317..0x631b  (4 bytes)
DATA_trozo_6317:
	defb 0a6h,0f0h,008h,013h	; 6317

; ----------------------------------------------------------------------
; DATOS trozo_631B: El dibujo 38, en X 3088 y linea 152
;   0x631b..0x631f  (4 bytes)
DATA_trozo_631B:
	defb 0a6h,010h,00ch,013h	; 631b

; ----------------------------------------------------------------------
; DATOS trozo_631F: El dibujo 38, en X 3120 y linea 152
;   0x631f..0x6323  (4 bytes)
DATA_trozo_631F:
	defb 0a6h,030h,00ch,013h	; 631f

; ----------------------------------------------------------------------
; DATOS trozo_6323: El dibujo 38, en X 3152 y linea 152
;   0x6323..0x6327  (4 bytes)
DATA_trozo_6323:
	defb 0a6h,050h,00ch,013h	; 6323

; ----------------------------------------------------------------------
; DATOS trozo_6327: El dibujo 38, en X 3184 y linea 152
;   0x6327..0x632b  (4 bytes)
DATA_trozo_6327:
	defb 0a6h,070h,00ch,013h	; 6327

; ----------------------------------------------------------------------
; DATOS trozo_632B: El dibujo 38, en X 3216 y linea 152
;   0x632b..0x632f  (4 bytes)
DATA_trozo_632B:
	defb 0a6h,090h,00ch,013h	; 632b

; ----------------------------------------------------------------------
; DATOS trozo_632F: El dibujo 38, en X 3248 y linea 152
;   0x632f..0x6333  (4 bytes)
DATA_trozo_632F:
	defb 0a6h,0b0h,00ch,013h	; 632f

; ----------------------------------------------------------------------
; DATOS trozo_6333: El dibujo 38, en X 4016 y linea 152
;   0x6333..0x6337  (4 bytes)
DATA_trozo_6333:
	defb 0a6h,0b0h,00fh,013h	; 6333

; ----------------------------------------------------------------------
; DATOS trozo_6337: El dibujo 38, en X 4048 y linea 152
;   0x6337..0x633b  (4 bytes)
DATA_trozo_6337:
	defb 0a6h,0d0h,00fh,013h	; 6337

; ----------------------------------------------------------------------
; DATOS trozo_633B: El dibujo 38, en X 4080 y linea 152
;   0x633b..0x633f  (4 bytes)
DATA_trozo_633B:
	defb 0a6h,0f0h,00fh,013h	; 633b

; ----------------------------------------------------------------------
; DATOS trozo_633F: El dibujo 38, en X 4112 y linea 152
;   0x633f..0x6343  (4 bytes)
DATA_trozo_633F:
	defb 0a6h,010h,010h,013h	; 633f

; ----------------------------------------------------------------------
; DATOS trozo_6343: El dibujo 38, en X 4144 y linea 152
;   0x6343..0x6347  (4 bytes)
DATA_trozo_6343:
	defb 0a6h,030h,010h,013h	; 6343

; ----------------------------------------------------------------------
; DATOS trozo_6347: El dibujo 38, en X 4176 y linea 152
;   0x6347..0x634b  (4 bytes)
DATA_trozo_6347:
	defb 0a6h,050h,010h,013h	; 6347

; ----------------------------------------------------------------------
; DATOS trozo_634B: El dibujo 38, en X 4208 y linea 152
;   0x634b..0x634f  (4 bytes)
DATA_trozo_634B:
	defb 0a6h,070h,010h,013h	; 634b

; ----------------------------------------------------------------------
; DATOS trozo_634F: El dibujo 38, en X 4240 y linea 152
;   0x634f..0x6353  (4 bytes)
DATA_trozo_634F:
	defb 0a6h,090h,010h,013h	; 634f

; ----------------------------------------------------------------------
; DATOS trozo_6353: El dibujo 38, en X 4272 y linea 152
;   0x6353..0x6357  (4 bytes)
DATA_trozo_6353:
	defb 0a6h,0b0h,010h,013h	; 6353

; ----------------------------------------------------------------------
; DATOS trozo_6357: El dibujo 38, en X 4304 y linea 152
;   0x6357..0x635b  (4 bytes)
DATA_trozo_6357:
	defb 0a6h,0d0h,010h,013h	; 6357

; ----------------------------------------------------------------------
; DATOS trozo_635B: El dibujo 38, en X 4928 y linea 152
;   0x635b..0x635f  (4 bytes)
DATA_trozo_635B:
	defb 0a6h,040h,013h,013h	; 635b

; ----------------------------------------------------------------------
; DATOS trozo_635F: El dibujo 38, en X 4960 y linea 152
;   0x635f..0x6363  (4 bytes)
DATA_trozo_635F:
	defb 0a6h,060h,013h,013h	; 635f

; ----------------------------------------------------------------------
; DATOS trozo_6363: El dibujo 38, en X 4992 y linea 152
;   0x6363..0x6367  (4 bytes)
DATA_trozo_6363:
	defb 0a6h,080h,013h,013h	; 6363

; ----------------------------------------------------------------------
; DATOS trozo_6367: El dibujo 38, en X 5024 y linea 152
;   0x6367..0x636b  (4 bytes)
DATA_trozo_6367:
	defb 0a6h,0a0h,013h,013h	; 6367

; ----------------------------------------------------------------------
; DATOS lista_636B: Lo que hay en una pantalla de la capa 2
;   0x636b..0x6390  (37 bytes)
DATA_lista_636B:
	defb 012h,0bdh,060h,0c1h,060h,0c5h,060h,0c9h,060h,0cdh,060h,0d1h,060h,0d5h,060h,0d9h	; 636b  ..`.`.`.`.`.`.`.
	defb 060h,0ddh,060h,0e1h,060h,0e7h,060h,0ebh,060h,035h,062h,039h,062h,03dh,062h,041h	; 637b  `.`.`.`.`5b9b=bA
	defb 062h,045h,062h,04bh,062h	; 638b

; ----------------------------------------------------------------------
; DATOS lista_6390: Lo que hay en una pantalla de la capa 2
;   0x6390..0x63b5  (37 bytes)
DATA_lista_6390:
	defb 012h,0c5h,060h,0c9h,060h,0d9h,060h,0e1h,060h,0e7h,060h,0ebh,060h,0efh,060h,0f5h	; 6390  ..`.`.`.`.`.`.`.
	defb 060h,0f9h,060h,0fdh,060h,001h,061h,03dh,062h,041h,062h,045h,062h,04bh,062h,04fh	; 63a0  `.`.`.a=bAbEbKbO
	defb 062h,053h,062h,057h,062h	; 63b0

; ----------------------------------------------------------------------
; DATOS lista_63B5: Lo que hay en una pantalla de la capa 2
;   0x63b5..0x63da  (37 bytes)
DATA_lista_63B5:
	defb 012h,0ebh,060h,0efh,060h,0f5h,060h,0f9h,060h,0fdh,060h,001h,061h,005h,061h,009h	; 63b5  ..`.`.`.`.`.a.a.
	defb 061h,00fh,061h,013h,061h,017h,061h,04fh,062h,053h,062h,057h,062h,05bh,062h,05fh	; 63c5  a.a.a.aObSbWb[b_
	defb 062h,063h,062h,067h,062h	; 63d5

; ----------------------------------------------------------------------
; DATOS lista_63DA: Lo que hay en una pantalla de la capa 2
;   0x63da..0x63fb  (33 bytes)
DATA_lista_63DA:
	defb 010h,001h,061h,005h,061h,009h,061h,00fh,061h,013h,061h,017h,061h,01dh,061h,021h	; 63da  ..a.a.a.a.a.a.a!
	defb 061h,081h,061h,05bh,062h,05fh,062h,063h,062h,067h,062h,06dh,062h,071h,062h,075h	; 63ea  a.a[b_bcbgbmbqbu
	defb 062h	; 63fa

; ----------------------------------------------------------------------
; DATOS lista_63FB: Lo que hay en una pantalla de la capa 2
;   0x63fb..0x641a  (31 bytes)
DATA_lista_63FB:
	defb 00fh,017h,061h,01dh,061h,021h,061h,031h,061h,03dh,061h,081h,061h,063h,062h,06dh	; 63fb  ..a.a!a1a=a.acbm
	defb 062h,071h,062h,075h,062h,079h,062h,0f7h,062h,0fbh,062h,0ffh,062h,003h,063h	; 640b  bqbubyb.b.b.b.c

; ----------------------------------------------------------------------
; DATOS lista_641A: Lo que hay en una pantalla de la capa 2
;   0x641a..0x6441  (39 bytes)
DATA_lista_641A:
	defb 013h,029h,061h,02dh,061h,031h,061h,035h,061h,039h,061h,03dh,061h,041h,061h,045h	; 641a  .)a-a1a5a9a=aAaE
	defb 061h,049h,061h,05bh,061h,05fh,061h,071h,062h,079h,062h,07dh,062h,081h,062h,0f7h	; 642a  aIa[a_aqbyb}b.b.
	defb 062h,0fbh,062h,0ffh,062h,003h,063h	; 643a

; ----------------------------------------------------------------------
; DATOS lista_6441: Lo que hay en una pantalla de la capa 2
;   0x6441..0x6462  (33 bytes)
DATA_lista_6441:
	defb 010h,029h,061h,02dh,061h,035h,061h,039h,061h,03dh,061h,041h,061h,045h,061h,049h	; 6441  .)a-a5a9a=aAaEaI
	defb 061h,04fh,061h,053h,061h,057h,061h,05bh,061h,05fh,061h,07dh,062h,081h,062h,085h	; 6451  aOaSaWa[a_a}b.b.
	defb 062h	; 6461

; ----------------------------------------------------------------------
; DATOS lista_6462: Lo que hay en una pantalla de la capa 2
;   0x6462..0x647b  (25 bytes)
DATA_lista_6462:
	defb 00ch,049h,061h,04fh,061h,053h,061h,057h,061h,081h,062h,085h,062h,08bh,062h,007h	; 6462  .IaOaSaWa.b.b.b.
	defb 063h,00bh,063h,00fh,063h,013h,063h,017h,063h	; 6472  c.c.c.c.c

; ----------------------------------------------------------------------
; DATOS lista_647B: Lo que hay en una pantalla de la capa 2
;   0x647b..0x6498  (29 bytes)
DATA_lista_647B:
	defb 00eh,025h,061h,063h,061h,067h,061h,0cbh,061h,0cfh,061h,0d3h,061h,08bh,062h,08fh	; 647b  .%acaga.a.a.a.b.
	defb 062h,093h,062h,007h,063h,00bh,063h,00fh,063h,013h,063h,017h,063h	; 648b  b.b.c.c.c.c.c

; ----------------------------------------------------------------------
; DATOS lista_6498: Lo que hay en una pantalla de la capa 2
;   0x6498..0x64b9  (33 bytes)
DATA_lista_6498:
	defb 010h,025h,061h,063h,061h,067h,061h,06bh,061h,06fh,061h,073h,061h,07dh,061h,0cbh	; 6498  .%acagakaoasa}a.
	defb 061h,0cfh,061h,0d3h,061h,0d7h,061h,08fh,062h,093h,062h,097h,062h,09bh,062h,017h	; 64a8  a.a.a.a.b.b.b.b.
	defb 063h	; 64b8

; ----------------------------------------------------------------------
; DATOS lista_64B9: Lo que hay en una pantalla de la capa 2
;   0x64b9..0x64dc  (35 bytes)
DATA_lista_64B9:
	defb 011h,063h,061h,06bh,061h,06fh,061h,073h,061h,079h,061h,07dh,061h,0d7h,061h,0dbh	; 64b9  .cakaoasaya}a.a.
	defb 061h,0dfh,061h,0e3h,061h,093h,062h,097h,062h,09bh,062h,09fh,062h,0a3h,062h,0a9h	; 64c9  a.a.a.b.b.b.b.b.
	defb 062h,0adh,062h	; 64d9

; ----------------------------------------------------------------------
; DATOS lista_64DC: Lo que hay en una pantalla de la capa 2
;   0x64dc..0x64fd  (33 bytes)
DATA_lista_64DC:
	defb 010h,079h,061h,07dh,061h,0dbh,061h,0dfh,061h,0e3h,061h,09fh,062h,0a3h,062h,0a9h	; 64dc  .ya}a.a.a.a.b.b.
	defb 062h,0adh,062h,0b1h,062h,01bh,063h,01fh,063h,023h,063h,027h,063h,02bh,063h,02fh	; 64ec  b.b.b.c.c#c'c+c/
	defb 063h	; 64fc

; ----------------------------------------------------------------------
; DATOS lista_64FD: Lo que hay en una pantalla de la capa 2
;   0x64fd..0x6520  (35 bytes)
DATA_lista_64FD:
	defb 011h,0e7h,061h,0ebh,061h,0efh,061h,0f3h,061h,0f7h,061h,0fbh,061h,0ffh,061h,01dh	; 64fd  ..a.a.a.a.a.a.a.
	defb 062h,0adh,062h,0b1h,062h,0b5h,062h,01bh,063h,01fh,063h,023h,063h,027h,063h,02bh	; 650d  b.b.b.b.c.c#c'c+
	defb 063h,02fh,063h	; 651d

; ----------------------------------------------------------------------
; DATOS lista_6520: Lo que hay en una pantalla de la capa 2
;   0x6520..0x6543  (35 bytes)
DATA_lista_6520:
	defb 011h,0e7h,061h,0ebh,061h,0efh,061h,0f3h,061h,0f7h,061h,0fbh,061h,0ffh,061h,003h	; 6520  ..a.a.a.a.a.a.a.
	defb 062h,007h,062h,00dh,062h,011h,062h,015h,062h,019h,062h,01dh,062h,0b5h,062h,0b9h	; 6530  b.b.b.b.b.b.b.b.
	defb 062h,0bdh,062h	; 6540

; ----------------------------------------------------------------------
; DATOS lista_6543: Lo que hay en una pantalla de la capa 2
;   0x6543..0x655c  (25 bytes)
DATA_lista_6543:
	defb 00ch,003h,062h,007h,062h,00dh,062h,011h,062h,015h,062h,019h,062h,0b9h,062h,0bdh	; 6543  ..b.b.b.b.b.b.b.
	defb 062h,0c3h,062h,033h,063h,037h,063h,03bh,063h	; 6553  b.b3c7c;c

; ----------------------------------------------------------------------
; DATOS lista_655C: Lo que hay en una pantalla de la capa 2
;   0x655c..0x6575  (25 bytes)
DATA_lista_655C:
	defb 00ch,0c3h,062h,0c7h,062h,033h,063h,037h,063h,03bh,063h,03fh,063h,043h,063h,047h	; 655c  ..b.b3c7c;c?cCcG
	defb 063h,04bh,063h,04fh,063h,053h,063h,057h,063h	; 656c  cKcOcScWc

; ----------------------------------------------------------------------
; DATOS lista_6575: Lo que hay en una pantalla de la capa 2
;   0x6575..0x659c  (39 bytes)
DATA_lista_6575:
	defb 013h,0a9h,061h,0c7h,061h,021h,062h,025h,062h,029h,062h,02dh,062h,031h,062h,0c7h	; 6575  ..a.a!b%b)b-b1b.
	defb 062h,0cbh,062h,0cfh,062h,0d5h,062h,03bh,063h,03fh,063h,043h,063h,047h,063h,04bh	; 6585  b.b.b.b;c?cCcGcK
	defb 063h,04fh,063h,053h,063h,057h,063h	; 6595

; ----------------------------------------------------------------------
; DATOS lista_659C: Lo que hay en una pantalla de la capa 2
;   0x659c..0x65bd  (33 bytes)
DATA_lista_659C:
	defb 010h,0a9h,061h,0afh,061h,0b3h,061h,0b7h,061h,0bbh,061h,0bfh,061h,0c3h,061h,0c7h	; 659c  ..a.a.a.a.a.a.a.
	defb 061h,021h,062h,025h,062h,029h,062h,02dh,062h,031h,062h,0cbh,062h,0cfh,062h,0d5h	; 65ac  a!b%b)b-b1b.b.b.
	defb 062h	; 65bc

; ----------------------------------------------------------------------
; DATOS lista_65BD: Lo que hay en una pantalla de la capa 2
;   0x65bd..0x65dc  (31 bytes)
DATA_lista_65BD:
	defb 00fh,0a9h,061h,0afh,061h,0b3h,061h,0b7h,061h,0bbh,061h,0bfh,061h,0c3h,061h,0d5h	; 65bd  ..a.a.a.a.a.a.a.
	defb 062h,0d9h,062h,0ddh,062h,0e1h,062h,05bh,063h,05fh,063h,063h,063h,067h,063h	; 65cd  b.b.b.b[c_cccgc

; ----------------------------------------------------------------------
; DATOS lista_65DC: Lo que hay en una pantalla de la capa 2
;   0x65dc..0x65ff  (35 bytes)
DATA_lista_65DC:
	defb 011h,085h,061h,089h,061h,08dh,061h,095h,061h,099h,061h,09dh,061h,0a1h,061h,0d9h	; 65dc  ..a.a.a.a.a.a.a.
	defb 062h,0ddh,062h,0e1h,062h,0e5h,062h,0e9h,062h,0f3h,062h,05bh,063h,05fh,063h,063h	; 65ec  b.b.b.b.b.b[c_cc
	defb 063h,067h,063h	; 65fc

; ----------------------------------------------------------------------
; DATOS lista_65FF: Lo que hay en una pantalla de la capa 2
;   0x65ff..0x661a  (27 bytes)
DATA_lista_65FF:
	defb 00dh,085h,061h,089h,061h,08dh,061h,091h,061h,095h,061h,099h,061h,09dh,061h,0a1h	; 65ff  ..a.a.a.a.a.a.a.
	defb 061h,0a5h,061h,0e5h,062h,0e9h,062h,0efh,062h,0f3h,062h	; 660f  a.a.b.b.b.b

; ----------------------------------------------------------------------
; DATOS capa_2: Que lista toca en cada pantalla
;   0x661a..0x6646  (44 bytes)
DATA_capa_2:
	defb 06bh,063h,090h,063h,0b5h,063h,0dah,063h,0fbh,063h,01ah,064h,041h,064h,062h,064h	; 661a  kc.c.c.c.c.dAdbd
	defb 07bh,064h,098h,064h,0b9h,064h,0dch,064h,0fdh,064h,020h,065h,043h,065h,05ch,065h	; 662a  {d.d.d.d.d eCe\e
	defb 075h,065h,09ch,065h,0bdh,065h,0dch,065h,0ffh,065h,0ffh,065h	; 663a  ue.e.e.e.e.e

; ======================================================================
; CODIGO 0x6646..0x67aa  (356 bytes)
; ======================================================================


pinta_capa:		; La A del decorado, de la pantalla en que esta
	call lista_de_la_capa		;6646   ; IX, lo que hay en esta pantalla
	ret z			;6649   ; sale de pinta_capa si lista_de_la_capa vuelve con Z
pinta_capa_1:
	push bc			;664a   ; guarda BC mientras llama a pinta_trozo
	push ix		;664b   ; guarda IX mientras llama a pinta_trozo
	ld e,(ix+000h)		;664d   ; un trozo
	ld d,(ix+001h)		;6650   ; un trozo, byte alto
	ld iy,00000h		;6653
	add iy,de		;6657   ; IY + DE
	call pinta_trozo		;6659   ; un dibujo del decorado, solo o repetido
	pop ix		;665c   ; IX otra vez, como en 0x664B
	inc ix		;665e   ; IX al byte siguiente
	inc ix		;6660   ; IX al byte siguiente
	pop bc			;6662   ; BC otra vez, como en 0x664A
	djnz pinta_capa_1		;6663   ; repite desde 0x664A, B vueltas: un trozo
	ret			;6665   ; fin de pinta_capa
pinta_trozo:		; Un dibujo del decorado, solo o repetido
	ld e,(iy+001h)		;6666   ; su X
	ld d,(iy+002h)		;6669   ; su X, byte alto, y si se repite
	res 7,d		;666c   ; quita el bit 7 de su X, byte alto, y si se repite
	ld a,(091fbh)		;666e   ; la pantalla donde empieza la que se repite
	add a,d			;6671   ; la pantalla donde empieza la que se + su X, byte alto, y si se repite
	ld d,a			;6672   ; la pantalla donde empieza la + su X, a D
	ld (091d9h),de		;6673   ; guarda la X de lo que se pinta
	ld l,(iy+003h)		;6677   ; su linea, en caracteres
	ld h,000h		;667a   ; H a cero, para multiplicar solo L
	add hl,hl			;667c   ; x 8: su linea, en caracteres
	add hl,hl			;667d   ; x 8: su linea, en caracteres
	add hl,hl			;667e   ; x 8: su linea, en caracteres
	ld (091dbh),hl		;667f   ; guarda la Y de lo que se pinta
	ld l,(iy+000h)		;6682   ; que dibujo es
	res 7,l		;6685   ; quita el bit 7 de que dibujo es
	ld h,000h		;6687   ; H a cero, para multiplicar solo L
	add hl,hl			;6689   ; x 2: que dibujo es
	ld de,04aceh		;668a   ; los del decorado
	add hl,de			;668d   ; HL + los del decorado
	ld a,(hl)			;668e   ; lee el byte que toca
	inc hl			;668f   ; HL al byte siguiente, que es el que toca
	ld h,(hl)			;6690   ; H, de los del decorado
	ld l,a			;6691   ; los del decorado, a L
	xor a			;6692   ; A a cero, y sin acarreo
	bit 7,h		;6693   ; bit 7 de los del decorado?
	jr z,pinta_trozo_1		;6695   ; no: adelante, a 0x6699: si va del reves
	ld a,004h		;6697   ; 4, para si va del reves
pinta_trozo_1:
	ld (091f4h),a		;6699   ; guarda si va del reves
	res 7,h		;669c   ; quita el bit 7 de los del decorado
	call medidas_del_dibujo		;669e   ; ancho, alto y si lleva colores
	bit 7,(iy+002h)		;66a1   ; mira el bit 7: su X, byte alto, y si se repite
	jr nz,pinta_trozo_2		;66a5   ; no: adelante, a 0x66CE: alto del dibujo que se repite
	call recorta_el_dibujo		;66a7   ; lo que cae dentro
	ret c			;66aa   ; sale de pinta_trozo si recorta_el_dibujo vuelve con C
	push hl			;66ab   ; guarda HL, que saldra en BC
	push de			;66ac   ; guarda DE mientras llama a desde_donde_se_ve y desde_donde_el_color
	call desde_donde_se_ve		;66ad   ; HL, lo que se salta del dibujo por estar fuera
	push hl			;66b0   ; guarda HL mientras llama a desde_donde_el_color
	call desde_donde_el_color		;66b1   ; lo mismo, para los colores
	ld de,(091f8h)		;66b4   ; el color, o donde estan
	add hl,de			;66b8   ; HL + el color, o donde estan
	ld (091e9h),hl		;66b9   ; guarda los colores que tocan
	pop hl			;66bc   ; HL otra vez: ancho del dibujo, en medias columnas
	pop de			;66bd   ; DE otra vez: ancho del dibujo, en medias columnas
	pop bc			;66be   ; BC, con lo que habia en HL
	add hl,bc			;66bf   ; HL + BC
	ld a,(091f1h)		;66c0   ; ancho del dibujo, en medias columnas
	ld c,a			;66c3   ; ancho del dibujo, en medias columnas, a C
	ld a,(091d7h)		;66c4   ; alto que se ve
	ld b,a			;66c7   ; alto que se ve, a B
	ld a,(091d5h)		;66c8   ; ancho que se ve
	jp pinta_lo_recortado		;66cb   ; puntos y colores, de frente o encima
pinta_trozo_2:
	ld (091edh),bc		;66ce   ; guarda alto del dibujo que se repite
	ld a,b			;66d2
	ld (091f1h),a		;66d3   ; guarda ancho del dibujo, en medias columnas
	ld (091e7h),hl		;66d6   ; guarda el dibujo que se repite
	ld l,(iy+004h)		;66d9   ; ancho del rectangulo
	ld h,000h		;66dc   ; H a cero, para multiplicar solo L
	add hl,hl			;66de   ; x 8: ancho del rectangulo
	add hl,hl			;66df   ; x 8: ancho del rectangulo
	add hl,hl			;66e0   ; x 8: ancho del rectangulo
	ld (091cdh),hl		;66e1   ; guarda ancho del dibujo, en puntos
	ld l,(iy+005h)		;66e4   ; alto del rectangulo
	ld h,000h		;66e7   ; H a cero, para multiplicar solo L
	add hl,hl			;66e9   ; x 8: alto del rectangulo
	add hl,hl			;66ea   ; x 8: alto del rectangulo
	add hl,hl			;66eb   ; x 8: alto del rectangulo
	ld (091cfh),hl		;66ec   ; guarda alto del dibujo
	call recorta_a_la_ventana		;66ef   ; por los cuatro lados
	ret c			;66f2   ; sale de pinta_trozo si recorta_a_la_ventana vuelve con C
	ld de,(091d5h)		;66f3   ; ancho que se ve
	ld hl,(07a70h)		;66f7   ; ancho de la ventana, en puntos
	sbc hl,de		;66fa   ; ancho de la ventana, en puntos - ancho que se ve
	jr nc,pinta_trozo_3		;66fc   ; no: adelante, a 0x6702: ancho del dibujo, en puntos
	ld de,(07a70h)		;66fe   ; ancho de la ventana, en puntos
pinta_trozo_3:
	srl d		;6702   ; ancho de la ventana, en puntos, byte alto: entre 2
	rr e		;6704   ; ancho de la ventana, en puntos, byte bajo: a la derecha, con el acarreo
	srl d		;6706   ; ancho de la ventana, en puntos, byte alto: entre 2
	rr e		;6708   ; ancho de la ventana, en puntos, byte bajo: a la derecha, con el acarreo
	ld (091cdh),de		;670a   ; guarda ancho del dibujo, en puntos
	or a			;670e   ; sin acarreo
	ld hl,(091d7h)		;670f   ; alto que se ve
	ld (091cfh),hl		;6712   ; guarda alto del dibujo
	ld de,(07a72h)		;6715   ; alto de la ventana, en puntos
	sbc hl,de		;6719   ; alto que se ve - alto de la ventana, en puntos
	jr c,pinta_trozo_4		;671b   ; si: adelante, a 0x6721: puntos que se quedan fuera por la izquierda
	ld (091cfh),de		;671d   ; guarda alto del dibujo
pinta_trozo_4:
	ld c,000h		;6721
	ld de,(091e1h)		;6723   ; puntos que se quedan fuera por la izquierda
	srl d		;6727   ; puntos que se quedan fuera por la izquierda: entre 2
	rr e		;6729   ; puntos que se quedan fuera por la izquierda: a la derecha, con el acarreo
	srl d		;672b   ; puntos que se quedan fuera por la izquierda: entre 2
	rr e		;672d   ; puntos que se quedan fuera por la izquierda: a la derecha, con el acarreo
	ld a,(091eeh)		;672f   ; ancho del dibujo que se repite
	call resto		;6732   ; C, el resto de dividir DE entre A
	ld b,000h		;6735
	ld (091c9h),bc		;6737   ; guarda columnas que se recortan del trozo
	ld a,(091eeh)		;673b   ; ancho del dibujo que se repite
	sub c			;673e   ; ancho del dibujo que se repite - C
	ld (091d5h),a		;673f   ; guarda ancho que se ve
	ld c,a			;6742
	ld a,(091cdh)		;6743   ; ancho del dibujo, en puntos
	sub c			;6746   ; ancho del dibujo, en puntos - C
	jr nc,pinta_trozo_5		;6747   ; no: adelante, a 0x674E: ancho del dibujo, en puntos
	add a,c			;6749
	ld (091d5h),a		;674a   ; guarda ancho que se ve
	xor a			;674d   ; A a cero, para ancho del dibujo, en puntos
pinta_trozo_5:
	ld (091cdh),a		;674e   ; guarda ancho del dibujo, en puntos
	ld c,000h		;6751
	ld de,(091e3h)		;6753   ; lineas que se quedan fuera por arriba
	ld a,(091edh)		;6757   ; alto del dibujo que se repite
	call resto		;675a   ; C, el resto de dividir DE entre A
	ld a,(091edh)		;675d   ; alto del dibujo que se repite
	sub c			;6760   ; alto del dibujo que se repite - C
	ld (091d7h),a		;6761   ; guarda alto que se ve
	ld e,a			;6764
	ld a,(091cfh)		;6765   ; alto del dibujo
	sub e			;6768   ; alto del dibujo - E
	jr nc,pinta_trozo_6		;6769   ; no: adelante, a 0x6770: alto del dibujo
	add a,e			;676b
	ld (091d7h),a		;676c   ; guarda alto que se ve
	xor a			;676f   ; A a cero, para alto del dibujo
pinta_trozo_6:
	ld (091cfh),a		;6770   ; guarda alto del dibujo
	ld e,c			;6773
	ld d,000h		;6774
	ld (091e3h),de		;6776   ; guarda lineas que se quedan fuera por arriba
	ld a,(091eeh)		;677a   ; ancho del dibujo que se repite
	call multiplica		;677d   ; HL = A x DE
	ld (091cbh),hl		;6780   ; guarda lineas que se recortan del trozo
	ld hl,(091c9h)		;6783   ; columnas que se recortan del trozo
	add hl,hl			;6786   ; x 4: columnas que se recortan del trozo
	add hl,hl			;6787   ; x 4: columnas que se recortan del trozo
	ld (091e1h),hl		;6788   ; guarda puntos que se quedan fuera por la izquierda
	ld a,(091f6h)		;678b   ; si es un dibujo de fondo
	and 010h		;678e   ; si es un dibujo de fondo: solo los bits de 0x10
	jp z,repite_el_dibujo		;6790   ; si: hasta llenar su rectangulo
	ld hl,(091c9h)		;6793   ; columnas que se recortan del trozo
	srl h		;6796   ; entre 2: columnas que se recortan del trozo
	rr l		;6798   ; columnas que se recortan del trozo, byte bajo: a la derecha, con el acarreo
	ld (091c9h),hl		;679a   ; guarda columnas que se recortan del trozo
	ld hl,(091cbh)		;679d   ; lineas que se recortan del trozo
	srl h		;67a0   ; entre 2: lineas que se recortan del trozo
	rr l		;67a2   ; lineas que se recortan del trozo, byte bajo: a la derecha, con el acarreo
	ld (091cbh),hl		;67a4   ; guarda lineas que se recortan del trozo
	jp repite_el_dibujo		;67a7   ; hasta llenar su rectangulo

; ----------------------------------------------------------------------
; DATOS cada_cuantas_pantallas: De cada capa, los bits de la pantalla que
;   cuentan: ninguno
;   0x67aa..0x67ae  (4 bytes)
DATA_cada_cuantas_pantallas:
	defb 000h,000h,000h,000h	; 67aa

; ======================================================================
; CODIGO 0x67ae..0x6e73  (1733 bytes)
; ======================================================================


lista_de_la_capa:		; IX, lo que hay en esta pantalla; Z si nada
	ld e,a			;67ae
	ld d,000h		;67af   ; D a cero: solo cuenta E
	ld hl,067aah		;67b1   ; de cada capa, los bits de la pantalla que cuentan
	add hl,de			;67b4   ; de cada capa + DE
	ld c,(hl)			;67b5   ; C, de de cada capa, los bits de la pantalla que cuentan
	add a,a			;67b6   ; x 2, lo que ocupa cada uno en la tabla
	ld e,a			;67b7
	ld hl,(07a5eh)		;67b8   ; las cuatro capas del decorado
	add hl,de			;67bb   ; las cuatro capas del decorado + DE
	ld a,(hl)			;67bc   ; lee las cuatro capas del decorado
	inc hl			;67bd   ; HL al byte siguiente de las cuatro capas del decorado
	ld h,(hl)			;67be   ; H, de las cuatro capas del decorado
	ld l,a			;67bf   ; las cuatro capas del decorado, a L
	ld de,(091c6h)		;67c0   ; X de la esquina, byte alto: la pantalla
	ld a,e			;67c4   ; X de la esquina, byte alto: la pantalla, byte bajo, a A
	sla e		;67c5   ; x 2: X de la esquina, byte alto: la pantalla
	ld d,000h		;67c7   ; D a cero: solo cuenta E
	add hl,de			;67c9   ; HL + DE
	and c			;67ca   ; X de la esquina, solo lo comun con de cada capa
	ld (091fbh),a		;67cb   ; guarda la pantalla donde empieza la que se repite
	ld e,(hl)			;67ce   ; E, byte bajo de la direccion leida
	inc hl			;67cf   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;67d0   ; D, byte alto de la direccion leida
	ld a,d			;67d1   ; DE es cero?
	or e			;67d2   ; cero si los dos bytes de DE lo son
	ret z			;67d3   ; sale de lista_de_la_capa si es cero
	push de			;67d4   ; DE pasa a IX
	pop ix		;67d5   ; y ya esta en IX
	ld b,(ix+000h)		;67d7   ; cuantos trozos
	inc ix		;67da   ; IX al byte siguiente
	ret			;67dc   ; fin de lista_de_la_capa
mira_losetas:		; Con que ha topado, en los bits altos de +1
	xor a			;67dd   ; A a cero, para los obstaculos de esta pantalla
	bit 1,(ix+001h)		;67de   ; no mira obstaculos?
mira_losetas_cola:		; La cabeza de la cadena mira por ella
	ret nz			;67e2   ; si: sale de mira_losetas_cola
	call mira_obstaculos		;67e3   ; los obstaculos de esta pantalla
	ld a,(ix+001h)		;67e6   ; marcas de lado
	and 00fh		;67e9   ; marcas de lado: solo los bits de 0x0F
	or c			;67eb   ; marcas de lado, junto con C
	ld (ix+001h),a		;67ec   ; guarda marcas de lado
	jp choca_con_los_que_estorban		;67ef   ; solo el heroe
mira_sin_mover:		; Mira sin corregir la posicion
	ld a,001h		;67f2   ; 1, para que se busca: obstaculos o lo otro
mira_obstaculos:		; Los obstaculos de esta pantalla
	ld (091aeh),a		;67f4   ; guarda que se busca: obstaculos o lo otro
	call medidas_de_la_ficha		;67f7   ; ancho y alto para chocar
	ld bc,(07a62h)		;67fa   ; los obstaculos de cada pantalla
	call lista_de_la_pantalla		;67fe   ; la de la pantalla donde esta la ficha
	ld c,000h		;6801
	ret z			;6803   ; sale de mira_obstaculos si es cero: la de la pantalla donde esta la ficha
	jp recorre_obstaculos		;6804   ; uno a uno
hay_algo:		; Que hay donde esta
	ld a,002h		;6807
	call que_hay_aqui		;6809   ; en la otra lista de rectangulos
	ld a,c			;680c
	or a			;680d   ; A es cero?
	ret z			;680e   ; sale de hay_algo si es cero
	ld a,(iy+009h)		;680f   ; lo que da
	scf			;6812   ; acarreo: hay_algo dice que no
	ret			;6813   ; sale con acarreo de hay_algo
que_hay_aqui:		; En la otra lista de rectangulos
	ld (091aeh),a		;6814   ; guarda que se busca: obstaculos o lo otro
	call medidas_de_la_ficha		;6817   ; ancho y alto para chocar
	ld hl,(07a64h)		;681a   ; lo que no son obstaculos, de cada pantalla
	call abre_lista		;681d   ; IY, la lista
	ld c,000h		;6820
	ret z			;6822   ; sale de que_hay_aqui si es cero: IY, la lista
	jp recorre_obstaculos		;6823   ; uno a uno
lista_de_la_pantalla:		; La de la pantalla donde esta la ficha
	ld a,c			;6826
	or b			;6827
	ret z			;6828   ; sale de lista_de_la_pantalla si es cero
	ld l,(ix+00ah)		;6829   ; X, byte alto
	srl l		;682c   ; entre 8: X, byte alto
	srl l		;682e   ; entre 8: X, byte alto
lista_de_la_pantalla_2:		; Lo mismo, de la pantalla que diga L
	srl l		;6830   ; L: entre 2
	ld h,000h		;6832   ; H a cero, para multiplicar solo L
	add hl,hl			;6834   ; HL x 2, y ya esta
	add hl,bc			;6835   ; HL + BC
abre_lista:		; IY, la lista; B, cuantos lleva
	ld a,(hl)			;6836   ; lee el byte que toca
	inc hl			;6837   ; HL al byte siguiente, que es el que toca
	ld h,(hl)			;6838
	ld l,a			;6839
	ld a,(hl)			;683a   ; lee el byte que toca
	ld b,a			;683b
	inc hl			;683c   ; HL al byte siguiente, para la proxima
	push hl			;683d   ; HL pasa a IY
	pop iy		;683e   ; y ya esta en IY
	or a			;6840   ; sin acarreo; Z si A es cero
	ret			;6841   ; fin de abre_lista
se_cortan:		; Acarreo si no se cortan dos tramos
	or a			;6842   ; sin acarreo, para restar bien
	sbc hl,de		;6843   ; HL - DE
	ret c			;6845   ; sale de se_cortan si hay acarreo
	add a,e			;6846
	ld e,a			;6847
	jr nc,se_cortan_1		;6848   ; no: adelante, a 0x684B
	inc d			;684a
se_cortan_1:
	ex de,hl			;684b   ; HL pasa a DE, y al reves
	or a			;684c   ; sin acarreo, para restar bien
	sbc hl,bc		;684d   ; HL - BC
	ret			;684f   ; fin de se_cortan
recorre_obstaculos:		; Uno a uno: acarreo si lo corta en X y en Y
	push iy		;6850   ; guarda IY mientras llama a se_cortan
	push bc			;6852   ; guarda BC mientras llama a se_cortan
	ld c,(iy+000h)		;6853   ; X de la izquierda
	ld b,(iy+001h)		;6856   ; X de la izquierda, byte alto
	ld iy,00000h		;6859
	add iy,bc		;685d   ; IY + BC
	ld a,(iy+008h)		;685f   ; por que lados no estorba
	and 00ch		;6862   ; por que lados no estorba: solo los bits de 0x0C
	jr nz,obstaculo_siguiente		;6864   ; no: pasa al siguiente, o acaba si ya ha topado por los dos lados
	ld l,(iy+002h)		;6866   ; X de la derecha
	ld h,(iy+003h)		;6869   ; X de la derecha, byte alto
	ld e,(ix+009h)		;686c   ; X
	ld d,(ix+00ah)		;686f   ; X, byte alto
	ld c,(iy+000h)		;6872   ; X de la izquierda
	ld b,(iy+001h)		;6875   ; X de la izquierda, byte alto
	ld a,(091adh)		;6878   ; ancho del que se mira
	call se_cortan		;687b   ; acarreo si no se cortan dos tramos
	jr c,obstaculo_siguiente		;687e   ; si: pasa al siguiente, o acaba si ya ha topado por los dos lados
	ld l,(iy+006h)		;6880   ; Y de abajo
	ld h,(iy+007h)		;6883   ; Y de abajo, byte alto
	ld e,(ix+007h)		;6886   ; Y
	ld d,(ix+008h)		;6889   ; Y, byte alto
	ld c,(iy+004h)		;688c   ; Y de arriba
	ld b,(iy+005h)		;688f   ; Y de arriba, byte alto
	ld a,(091ach)		;6892   ; alto del que se mira
	call se_cortan		;6895   ; acarreo si no se cortan dos tramos
	jp nc,topa_con_este		;6898   ; no: lo corta
obstaculo_siguiente:		; Pasa al siguiente, o acaba si ya ha topado por los dos lados
	pop bc			;689b   ; BC otra vez, como en 0x6852
	pop iy		;689c   ; IY otra vez, como en 0x6850
	inc iy		;689e   ; IY al byte siguiente
	inc iy		;68a0   ; IY al byte siguiente
	ld a,c			;68a2
	and 0c0h		;68a3   ; A: solo los bits de 0xC0
	jr z,obstaculo_siguiente_1		;68a5   ; si: adelante, a 0x68AB
	ld a,c			;68a7
	and 030h		;68a8   ; A: solo los bits de 0x30
	ret nz			;68aa   ; sale de obstaculo_siguiente si no es cero
obstaculo_siguiente_1:
	djnz recorre_obstaculos		;68ab   ; repite desde 0x6850, B vueltas: X de la izquierda
	ret			;68ad   ; fin de obstaculo_siguiente
topa_con_este:		; Lo corta: por que lado ha entrado
	pop bc			;68ae   ; saca BC, que se guardo antes de llegar aqui
	ld a,(091aeh)		;68af   ; que se busca: obstaculos o lo otro
	bit 1,a		;68b2   ; bit 1 de que se busca: obstaculos o lo otro?
	jr nz,topa_a_los_lados_2		;68b4   ; si: adelante, a 0x691D
	call topa_arriba_o_abajo		;68b6   ; segun hacia donde va
	call nc,topa_a_los_lados		;68b9   ; segun hacia donde va
	push bc			;68bc   ; guarda BC: se saca mas adelante, en otra parte
	jp obstaculo_siguiente		;68bd   ; pasa al siguiente, o acaba si ya ha topado por los dos lados
topa_arriba_o_abajo:		; Segun hacia donde va
	or a			;68c0   ; sin acarreo
	bit 7,(ix+00ch)		;68c1   ; mira el bit 7: velocidad en Y
	jr z,topa_arriba_o_abajo_1		;68c5   ; si: adelante, a 0x68DE: mira el bit 6: por que lados no estorba
	bit 7,(iy+008h)		;68c7   ; mira el bit 7: por que lados no estorba
	ret nz			;68cb   ; sale de topa_arriba_o_abajo si no es cero: mira el bit 7: por que lados no estorba
	bit 7,c		;68cc   ; bit 7 de C?
	ret nz			;68ce   ; sale de topa_arriba_o_abajo si no es cero
	ld l,(iy+006h)		;68cf   ; Y de abajo
	ld h,(iy+007h)		;68d2   ; Y de abajo, byte alto
	call da_con_el_techo		;68d5   ; se queda debajo
	bit 7,c		;68d8   ; bit 7 de C?
	scf			;68da   ; acarreo: topa_arriba_o_abajo dice que no
	ret nz			;68db   ; sale de topa_arriba_o_abajo si no es cero: se queda debajo
	or a			;68dc   ; sin acarreo; Z si A es cero
	ret			;68dd   ; fin de topa_arriba_o_abajo
topa_arriba_o_abajo_1:
	bit 6,(iy+008h)		;68de   ; mira el bit 6: por que lados no estorba
	ret nz			;68e2   ; sale de topa_arriba_o_abajo si no es cero: mira el bit 6: por que lados no estorba
	bit 6,c		;68e3   ; bit 6 de C?
	ret nz			;68e5   ; sale de topa_arriba_o_abajo si no es cero
	ld l,(iy+004h)		;68e6   ; Y de arriba
	ld h,(iy+005h)		;68e9   ; Y de arriba, byte alto
	call pisa_el_suelo		;68ec   ; se queda encima
	bit 6,c		;68ef   ; bit 6 de C?
	scf			;68f1   ; acarreo: topa_arriba_o_abajo dice que no
	ret nz			;68f2   ; sale de topa_arriba_o_abajo si no es cero: se queda encima
	or a			;68f3   ; sin acarreo; Z si A es cero
	ret			;68f4   ; fin de topa_arriba_o_abajo
topa_a_los_lados:		; Segun hacia donde va
	bit 7,(ix+00bh)		;68f5   ; mira el bit 7: velocidad en X
	jr nz,topa_a_los_lados_1		;68f9   ; no: adelante, a 0x690C: mira el bit 4: por que lados no estorba
	bit 5,(iy+008h)		;68fb   ; mira el bit 5: por que lados no estorba
	ret nz			;68ff   ; sale de topa_a_los_lados si no es cero: mira el bit 5: por que lados no estorba
	bit 5,c		;6900   ; bit 5 de C?
	ret nz			;6902   ; sale de topa_a_los_lados si no es cero
	ld l,(iy+000h)		;6903   ; X de la izquierda
	ld h,(iy+001h)		;6906   ; X de la izquierda, byte alto
	jp pared_a_la_derecha		;6909   ; se queda al lado
topa_a_los_lados_1:
	bit 4,(iy+008h)		;690c   ; mira el bit 4: por que lados no estorba
	ret nz			;6910   ; sale de topa_a_los_lados si no es cero: mira el bit 4: por que lados no estorba
	bit 4,c		;6911   ; bit 4 de C?
	ret nz			;6913   ; sale de topa_a_los_lados si no es cero
	ld l,(iy+002h)		;6914   ; X de la derecha
	ld h,(iy+003h)		;6917   ; X de la derecha, byte alto
	jp pared_a_la_izquierda		;691a   ; se queda al lado
topa_a_los_lados_2:
	ld c,0f0h		;691d
	pop hl			;691f   ; saca HL, que se guardo antes de llegar aqui
	ret			;6920   ; fin de topa_a_los_lados
pisa_el_suelo:		; Se queda encima
	push hl			;6921   ; guarda HL: hace falta para otra cosa (alto del que se mira)
	ld a,(091ach)		;6922   ; alto del que se mira
	add a,(ix+007h)		;6925   ; Y
	ld e,a			;6928   ; alto del que se mira, a E
	ld a,000h		;6929
	adc a,(ix+008h)		;692b   ; Y, byte alto
	ld d,a			;692e
	ex de,hl			;692f   ; HL pasa a DE: Y, byte alto
	sbc hl,de		;6930   ; HL - DE
	ld a,h			;6932
	or a			;6933   ; A es cero?
	jr nz,pisa_el_suelo_1		;6934   ; no: adelante, a 0x693E
	ld a,l			;6936
	cp (ix+00ch)		;6937   ; velocidad en Y
	jr z,pisa_el_suelo_2		;693a   ; si: adelante, a 0x6941: el suelo con que ha topado
	jr c,pisa_el_suelo_2		;693c   ; si: adelante, a 0x6941: el suelo con que ha topado
pisa_el_suelo_1:
	pop hl			;693e   ; HL otra vez, como en 0x6921
	scf			;693f   ; acarreo: pisa_el_suelo dice que no
	ret			;6940   ; sale con acarreo de pisa_el_suelo
pisa_el_suelo_2:
	pop hl			;6941   ; saca HL, que se guardo antes de llegar aqui
	set 6,c		;6942   ; pone el bit 6 de C
	ld (091afh),iy		;6944   ; guarda el suelo con que ha topado
	ld a,(091aeh)		;6948   ; que se busca: obstaculos o lo otro
	bit 0,a		;694b   ; bit 0 de que se busca: obstaculos o lo otro?
	ret nz			;694d   ; sale de pisa_el_suelo si no es cero: que se busca: obstaculos o lo otro
	ld de,(091ach)		;694e   ; alto del que se mira
	ld d,000h		;6952
	or a			;6954   ; sin acarreo, para restar bien
	sbc hl,de		;6955   ; HL - DE
	ld (ix+007h),l		;6957   ; guarda Y
	ld (ix+008h),h		;695a   ; guarda Y, byte alto
	ret			;695d   ; fin de pisa_el_suelo
da_con_el_techo:		; Se queda debajo
	push hl			;695e   ; guarda HL: hace falta para otra cosa (Y)
	ld e,(ix+007h)		;695f   ; Y
	ld d,(ix+008h)		;6962   ; Y, byte alto
	or a			;6965   ; sin acarreo, para restar bien
	sbc hl,de		;6966   ; HL - DE
	ld a,h			;6968
	or a			;6969   ; A es cero?
	jr nz,da_con_el_techo_1		;696a   ; no: adelante, a 0x6974
	ld a,l			;696c
	add a,(ix+00ch)		;696d   ; velocidad en Y
	jr z,da_con_el_techo_2		;6970   ; si: adelante, a 0x6977: el suelo con que ha topado
	jr nc,da_con_el_techo_2		;6972   ; no: adelante, a 0x6977: el suelo con que ha topado
da_con_el_techo_1:
	pop hl			;6974   ; HL otra vez, como en 0x695E
	scf			;6975   ; acarreo: da_con_el_techo dice que no
	ret			;6976   ; sale con acarreo de da_con_el_techo
da_con_el_techo_2:
	pop hl			;6977   ; saca HL, que se guardo antes de llegar aqui
	set 7,c		;6978   ; pone el bit 7 de C
	ld (091afh),iy		;697a   ; guarda el suelo con que ha topado
	ld a,(091aeh)		;697e   ; que se busca: obstaculos o lo otro
	bit 0,a		;6981   ; bit 0 de que se busca: obstaculos o lo otro?
	ret nz			;6983   ; sale de da_con_el_techo si no es cero: que se busca: obstaculos o lo otro
	ld (ix+007h),l		;6984   ; guarda Y
	ld (ix+008h),h		;6987   ; guarda Y, byte alto
	ret			;698a   ; fin de da_con_el_techo
pared_a_la_izquierda:		; Se queda al lado
	push hl			;698b   ; guarda HL: hace falta para otra cosa (X)
	ld e,(ix+009h)		;698c   ; X
	ld d,(ix+00ah)		;698f   ; X, byte alto
	or a			;6992   ; sin acarreo, para restar bien
	sbc hl,de		;6993   ; HL - DE
	ld a,h			;6995   ; X de la derecha, byte alto, a A
	or a			;6996   ; X de la derecha, byte alto: es cero?
	jr nz,pared_a_la_izquierda_1		;6997   ; no: adelante, a 0x69A1
	ld a,l			;6999   ; X de la derecha, a A
	add a,(ix+00bh)		;699a   ; velocidad en X
	jr z,pared_a_la_izquierda_2		;699d   ; si: adelante, a 0x69A4: la pared con que ha topado
	jr nc,pared_a_la_izquierda_2		;699f   ; no: adelante, a 0x69A4: la pared con que ha topado
pared_a_la_izquierda_1:
	pop hl			;69a1   ; HL otra vez, como en 0x698B
	scf			;69a2   ; acarreo: pared_a_la_izquierda dice que no
	ret			;69a3   ; sale con acarreo de pared_a_la_izquierda
pared_a_la_izquierda_2:
	pop hl			;69a4   ; saca HL, que se guardo antes de llegar aqui
	set 4,c		;69a5   ; pone el bit 4 de C
	ld (091b1h),iy		;69a7   ; guarda la pared con que ha topado
	ld a,(091aeh)		;69ab   ; que se busca: obstaculos o lo otro
	bit 0,a		;69ae   ; bit 0 de que se busca: obstaculos o lo otro?
	ret nz			;69b0   ; sale de pared_a_la_izquierda si no es cero: que se busca: obstaculos o lo otro
	ld (ix+009h),l		;69b1   ; guarda X
	ld (ix+00ah),h		;69b4   ; guarda X, byte alto
	ret			;69b7   ; fin de pared_a_la_izquierda
pared_a_la_derecha:		; Se queda al lado
	push hl			;69b8   ; guarda HL: hace falta para otra cosa (ancho del que se mira)
	ld a,(091adh)		;69b9   ; ancho del que se mira
	add a,(ix+009h)		;69bc   ; X
	ld e,a			;69bf   ; ancho del que se mira, a E
	ld a,000h		;69c0
	adc a,(ix+00ah)		;69c2   ; X, byte alto
	ld d,a			;69c5
	ex de,hl			;69c6   ; HL pasa a DE: X, byte alto
	sbc hl,de		;69c7   ; HL - DE
	ld a,h			;69c9
	or a			;69ca   ; A es cero?
	jr nz,pared_a_la_derecha_1		;69cb   ; no: adelante, a 0x69D5
	ld a,l			;69cd
	cp (ix+00bh)		;69ce   ; velocidad en X
	jr z,pared_a_la_derecha_2		;69d1   ; si: adelante, a 0x69D8: la pared con que ha topado
	jr c,pared_a_la_derecha_2		;69d3   ; si: adelante, a 0x69D8: la pared con que ha topado
pared_a_la_derecha_1:
	pop hl			;69d5   ; HL otra vez, como en 0x69B8
	scf			;69d6   ; acarreo: pared_a_la_derecha dice que no
	ret			;69d7   ; sale con acarreo de pared_a_la_derecha
pared_a_la_derecha_2:
	pop hl			;69d8   ; saca HL, que se guardo antes de llegar aqui
	set 5,c		;69d9   ; pone el bit 5 de C
	ld (091b1h),iy		;69db   ; guarda la pared con que ha topado
	ld a,(091aeh)		;69df   ; que se busca: obstaculos o lo otro
	bit 0,a		;69e2   ; bit 0 de que se busca: obstaculos o lo otro?
	ret nz			;69e4   ; sale de pared_a_la_derecha si no es cero: que se busca: obstaculos o lo otro
	ld de,(091adh)		;69e5   ; ancho del que se mira
	ld d,000h		;69e9
	or a			;69eb   ; sin acarreo, para restar bien
	sbc hl,de		;69ec   ; HL - DE
	ld (ix+009h),l		;69ee   ; guarda X
	ld (ix+00ah),h		;69f1   ; guarda X, byte alto
	ret			;69f4   ; fin de pared_a_la_derecha
choca_con_los_que_estorban:		; Solo el heroe
	ld a,(ix+005h)		;69f5   ; tipo
	cp 000h		;69f8   ; tipo: el heroe?
	ret nz			;69fa   ; sale de choca_con_los_que_estorban si no es igual (tipo)
	push iy		;69fb   ; guarda IY mientras llama a mira_a_los_que_estorban
	call mira_a_los_que_estorban		;69fd   ; uno a uno
	pop iy		;6a00   ; IY otra vez: la ficha del heroe
	ld ix,09556h		;6a02   ; la ficha del heroe
	ret			;6a06   ; fin de choca_con_los_que_estorban
apunta_el_choque:		; En sus marcas
	call marca_el_choque		;6a07   ; en la ficha que estorba
	ld a,c			;6a0a
	and 040h		;6a0b   ; A: solo los bits de 0x40
	ld c,a			;6a0d
	ld a,(09557h)		;6a0e   ; las marcas de lado del heroe
	or c			;6a11   ; las marcas de lado del heroe, junto con C
	ld (09557h),a		;6a12   ; guarda las marcas de lado del heroe
	ret			;6a15   ; fin de apunta_el_choque
marca_el_choque:		; En la ficha que estorba
	ld a,(ix+016h)		;6a16   ; la cadena de la que cuelga
	and 00fh		;6a19   ; la cadena de la que cuelga: solo los bits de 0x0F
	or c			;6a1b   ; la cadena de la que cuelga, junto con C
	ld (ix+016h),a		;6a1c   ; guarda la cadena de la que cuelga
	ret			;6a1f   ; fin de marca_el_choque
mira_a_los_que_estorban:		; Uno a uno
	ld ix,0956eh		;6a20   ; las fichas de los demas
estorba_este:		; Solo los que tienen la marca
	ld a,(ix+000h)		;6a24   ; marcas de la ficha
	cp 0ffh		;6a27   ; es 0xFF? (marcas de la ficha)
	jr z,estorba_este_2		;6a29   ; si: adelante, a 0x6A46
	bit 7,a		;6a2b   ; en uso?
	jr z,estorba_este_1		;6a2d   ; no: adelante, a 0x6A3F
	bit 0,(ix+001h)		;6a2f   ; mira el bit 0: marcas de lado
	jr z,estorba_este_1		;6a33   ; si: adelante, a 0x6A3F
	call se_sube_encima		;6a35   ; si cae sobre el, se queda
	jr c,apunta_el_choque		;6a38   ; si: en sus marcas
	ld c,000h		;6a3a
	call marca_el_choque		;6a3c   ; en la ficha que estorba
estorba_este_1:
	ld de,00018h		;6a3f   ; 24: para sumarlo
	add ix,de		;6a42   ; IX, 24 mas: a lo que sigue
	jr estorba_este		;6a44   ; solo los que tienen la marca
estorba_este_2:
	ld c,000h		;6a46
	scf			;6a48   ; acarreo: estorba_este dice que no
	ret			;6a49   ; sale con acarreo de estorba_este
se_sube_encima:		; Si cae sobre el, se queda
	call toca_con_el_cuerpo		;6a4a   ; sin agacharse
	ret nc			;6a4d   ; sale de se_sube_encima si toca_con_el_cuerpo vuelve con NC
	ld hl,(0955dh)		;6a4e   ; la Y del heroe
	ld bc,(0477ch)		;6a51   ; alto y ancho de cada tipo, para los choques
	ld b,000h		;6a55   ; B a cero: solo cuenta C
	add hl,bc			;6a57   ; la Y del heroe + BC
	ld e,(ix+007h)		;6a58   ; Y
	ld d,(ix+008h)		;6a5b   ; Y, byte alto
	sbc hl,de		;6a5e   ; la Y del heroe - DE
	jr c,se_sube_encima_1		;6a60   ; si: adelante, a 0x6A6C
	ld a,010h		;6a62   ; 0x10, a comparar con la Y del heroe, byte bajo
	add a,(ix+012h)		;6a64   ; Y de donde cuelga
	cp l			;6a67   ; 0x10, contra la Y del heroe, byte bajo
	jr z,se_sube_encima_2		;6a68   ; si: adelante, a 0x6A70: X
	jr nc,se_sube_encima_2		;6a6a   ; no: adelante, a 0x6A70: X
se_sube_encima_1:
	ld c,0b0h		;6a6c
	scf			;6a6e   ; acarreo: se_sube_encima dice que no
	ret			;6a6f   ; sale con acarreo de se_sube_encima
se_sube_encima_2:
	ld e,(ix+009h)		;6a70   ; X
	ld d,(ix+00ah)		;6a73   ; X, byte alto
	ld hl,(091adh)		;6a76   ; ancho del que se mira
	ld h,000h		;6a79
	add hl,de			;6a7b   ; HL + DE
	ex de,hl			;6a7c   ; HL pasa a DE, y al reves
	ld a,(ix+014h)		;6a7d   ; X de donde cuelga
	call cabe_a_lo_ancho		;6a80   ; acarreo si se cortan
	jp c,estorba_este_2		;6a83   ; si: atras, a 0x6A46
	ld l,(ix+007h)		;6a86   ; Y
	ld h,(ix+008h)		;6a89   ; Y, byte alto
	ld a,(0477ch)		;6a8c   ; alto y ancho de cada tipo, para los choques
	sub (ix+012h)		;6a8f   ; Y de donde cuelga
	ld e,a			;6a92   ; alto y ancho de cada tipo, para los choques, a E
	ld d,000h		;6a93
	sbc hl,de		;6a95   ; HL - DE
	ld (0955dh),hl		;6a97   ; guarda la Y del heroe
	ld c,040h		;6a9a
	scf			;6a9c   ; acarreo: se_sube_encima dice que no
	ret			;6a9d   ; sale con acarreo de se_sube_encima
cabe_a_lo_ancho:		; Acarreo si se cortan
	ld (091aeh),a		;6a9e   ; guarda que se busca: obstaculos o lo otro
	ld bc,(0955fh)		;6aa1   ; la X del heroe
	or a			;6aa5   ; sin acarreo, para restar bien
	sbc hl,bc		;6aa6   ; HL - la X del heroe
	ld a,l			;6aa8
	jr nc,cabe_a_lo_ancho_1		;6aa9   ; no: adelante, a 0x6AB8: que se busca: obstaculos o lo otro
	ld hl,(0477dh)		;6aab   ; ancho del heroe, para ir encima
	ld h,000h		;6aae
	add hl,bc			;6ab0   ; HL + la X del heroe
	ex de,hl			;6ab1   ; HL pasa a DE, y al reves
	sbc hl,de		;6ab2   ; HL - la X del heroe
	ret nc			;6ab4   ; sale de cabe_a_lo_ancho si no hay acarreo
	ld a,l			;6ab5
	neg		;6ab6   ; A, con el signo cambiado
cabe_a_lo_ancho_1:
	ld bc,(091aeh)		;6ab8   ; que se busca: obstaculos o lo otro
	cp c			;6abc   ; A, contra que se busca
	ccf			;6abd   ; el acarreo, del reves: ahora avisa de lo contrario
	ret			;6abe   ; sale con el acarreo del reves de cabe_a_lo_ancho
lleva_al_heroe:		; Si esta encima, se mueve con el
	bit 6,(ix+016h)		;6abf   ; mira el bit 6: la cadena de la que cuelga
	ret z			;6ac3   ; sale de lleva_al_heroe si es cero: mira el bit 6: la cadena de la que cuelga
	push iy		;6ac4   ; guarda IY mientras llama a mueve_con_el
	ld iy,09556h		;6ac6   ; la ficha del heroe
	call mueve_con_el		;6aca   ; lo mismo que se mueva
	pop iy		;6acd   ; IY otra vez, como en 0x6AC4
	ret			;6acf   ; fin de lleva_al_heroe
mueve_con_el:		; Lo mismo que se mueva
	ld c,(ix+00bh)		;6ad0   ; velocidad en X
	call extiende_c		;6ad3   ; B, el signo de C
	ld l,(iy+009h)		;6ad6   ; X
	ld h,(iy+00ah)		;6ad9   ; X, byte alto
	add hl,bc			;6adc   ; HL + BC
	ld (iy+009h),l		;6add   ; guarda X
	ld (iy+00ah),h		;6ae0   ; guarda X, byte alto
	ld c,(ix+00ch)		;6ae3   ; velocidad en Y
	call extiende_c		;6ae6   ; B, el signo de C
	ld l,(iy+007h)		;6ae9   ; Y
	ld h,(iy+008h)		;6aec   ; Y, byte alto
	add hl,bc			;6aef   ; HL + BC
	ld (iy+007h),l		;6af0   ; guarda Y
	ld (iy+008h),h		;6af3   ; guarda Y, byte alto
	ret			;6af6   ; fin de mueve_con_el
multiplica:		; HL = A x DE
	push bc			;6af7   ; guarda BC: el bucle lo gasta
	ld hl,00000h		;6af8   ; 0: a lo que se suma
	ld b,008h		;6afb   ; 8 vueltas
multiplica_1:
	rra			;6afd   ; A: a la derecha: el bit 0 sale al acarreo
	jr nc,multiplica_2		;6afe   ; no: adelante, a 0x6B01
	add hl,de			;6b00   ; 0: a lo que se suma + DE
multiplica_2:
	rl e		;6b01   ; E: a la izquierda, con el acarreo
	rl d		;6b03   ; D: a la izquierda, con el acarreo
	djnz multiplica_1		;6b05   ; repite desde 0x6AFD, 8 vueltas
	pop bc			;6b07   ; BC otra vez, como en 0x6AF7
	ret			;6b08   ; fin de multiplica
resto:		; C, el resto de dividir DE entre A
	push hl			;6b09   ; guarda HL: el bucle lo gasta
divide:		; DE entre A; el resto, en C
	ld b,010h		;6b0a   ; 16 vueltas
	ld c,000h		;6b0c
	ld l,a			;6b0e
divide_1:
	rl e		;6b0f   ; E: a la izquierda, con el acarreo
	rl d		;6b11   ; D: a la izquierda, con el acarreo
	rl c		;6b13   ; C: a la izquierda, con el acarreo
	ld a,c			;6b15
	sub l			;6b16
	jr c,divide_2		;6b17   ; si: adelante, a 0x6B1A
	ld c,a			;6b19
divide_2:
	djnz divide_1		;6b1a   ; repite desde 0x6B0F, 16 vueltas
	pop hl			;6b1c   ; HL otra vez, como en 0x6B09
	ret			;6b1d   ; fin de divide
azar:		; Un numero al azar en A
	push hl			;6b1e   ; guarda HL: hace falta para otra cosa (la semilla del azar)
	push de			;6b1f   ; guarda DE: hace falta para otra cosa (la semilla del azar)
	ld de,(091a6h)		;6b20   ; la semilla del azar
	ld h,e			;6b24   ; la semilla del azar, byte bajo, a H
	ld l,0fdh		;6b25
	ld a,d			;6b27   ; la semilla del azar, byte alto, a A
	sbc hl,de		;6b28   ; HL - la semilla del azar
	sbc a,000h		;6b2a   ; la semilla del azar, byte alto - 0, con el acarreo
	sbc hl,de		;6b2c   ; HL - la semilla del azar
	sbc a,000h		;6b2e   ; la semilla del azar, byte alto - 0, con el acarreo
	ld e,a			;6b30   ; la semilla del azar, byte alto, a E
	ld d,000h		;6b31
	sbc hl,de		;6b33   ; HL - DE
	jr nc,azar_1		;6b35   ; no: adelante, a 0x6B38: la semilla del azar
	inc hl			;6b37   ; HL al byte siguiente, para la proxima
azar_1:
	ld (091a6h),hl		;6b38   ; guarda la semilla del azar
	ld a,l			;6b3b
	pop de			;6b3c   ; DE otra vez, como en 0x6B1F
	pop hl			;6b3d   ; HL otra vez, como en 0x6B1E
	ret			;6b3e   ; fin de azar
mezcla_azar:		; La postura siguiente
	inc b			;6b3f
	ld a,(ix+004h)		;6b40   ; postura
	cp c			;6b43   ; postura, contra C
	jr c,mezcla_azar_1		;6b44   ; si: adelante, a 0x6B49: postura
	cp b			;6b46   ; postura, contra B
	jr c,paso_de_animacion		;6b47   ; si: cuando toca
mezcla_azar_1:
	ld (ix+004h),c		;6b49   ; guarda postura
	xor a			;6b4c   ; A a cero, para cuadros de esta postura
	ld (ix+003h),a		;6b4d   ; guarda cuadros de esta postura
	scf			;6b50   ; acarreo: mezcla_azar dice que no
	ret			;6b51   ; sale con acarreo de mezcla_azar
paso_de_animacion:		; Cuando toca
	ld a,(ix+003h)		;6b52   ; cuadros de esta postura
	cp e			;6b55   ; cuadros de esta postura, contra E
	jr nc,paso_de_animacion_1		;6b56   ; no: adelante, a 0x6B5D: postura
	inc (ix+003h)		;6b58   ; cuadros de esta postura, uno mas
	xor a			;6b5b   ; A a cero y Z
	ret			;6b5c   ; sale con A a cero y Z de paso_de_animacion
paso_de_animacion_1:
	ld a,(ix+004h)		;6b5d   ; postura
	inc a			;6b60   ; postura + 1
	cp b			;6b61   ; postura, contra B
	jr nc,paso_de_animacion_2		;6b62   ; no: adelante, a 0x6B6D: postura
	ld (ix+004h),a		;6b64   ; guarda postura
	xor a			;6b67   ; A a cero, para cuadros de esta postura
	ld (ix+003h),a		;6b68   ; guarda cuadros de esta postura
	scf			;6b6b   ; acarreo: paso_de_animacion dice que no
	ret			;6b6c   ; sale con acarreo de paso_de_animacion
paso_de_animacion_2:
	dec b			;6b6d
	ld a,b			;6b6e
	ld (ix+004h),c		;6b6f   ; guarda postura
	ld (ix+003h),000h		;6b72   ; cuadros de esta postura, a cero
	scf			;6b76   ; acarreo: paso_de_animacion dice que no
	ret			;6b77   ; sale con acarreo de paso_de_animacion
resta_x:		; Lo que falta en X hasta el borde
	ld hl,(0955fh)		;6b78   ; la X del heroe
cuanto_falta_en_x:		; HL, sin signo; acarreo si esta a la izquierda
	ld e,(ix+009h)		;6b7b   ; X
	ld d,(ix+00ah)		;6b7e   ; X, byte alto
	or a			;6b81   ; sin acarreo, para restar bien
	sbc hl,de		;6b82   ; HL - DE
	ret nc			;6b84   ; sale de cuanto_falta_en_x si no hay acarreo
	ex de,hl			;6b85   ; HL pasa a DE: la X del heroe
	ld hl,00000h		;6b86
	or a			;6b89   ; sin acarreo, para restar bien
	sbc hl,de		;6b8a   ; HL - DE
	ret			;6b8c   ; fin de cuanto_falta_en_x
cuanto_falta_en_y:		; HL, hasta el heroe; acarreo si esta por encima
	ld hl,(0955dh)		;6b8d   ; la Y del heroe
cuanto_falta_en_y_2:		; Hasta la Y que diga HL
	ld e,(ix+007h)		;6b90   ; Y
	ld d,(ix+008h)		;6b93   ; Y, byte alto
	or a			;6b96   ; sin acarreo, para restar bien
	sbc hl,de		;6b97   ; HL - DE
	ret nc			;6b99   ; sale de cuanto_falta_en_y_2 si no hay acarreo
	ex de,hl			;6b9a   ; HL pasa a DE: la Y del heroe
	ld hl,00000h		;6b9b
	or a			;6b9e   ; sin acarreo, para restar bien
	sbc hl,de		;6b9f   ; HL - DE
	ret			;6ba1   ; fin de cuanto_falta_en_y_2
se_tocan_en_x:		; Acarreo si los dos anchos se cortan
	ld l,(ix+009h)		;6ba2   ; X
	ld h,(ix+00ah)		;6ba5   ; X, byte alto
	ld e,a			;6ba8
	ld d,000h		;6ba9   ; D a cero: solo cuenta E
	add hl,de			;6bab   ; HL + DE
	ld e,(iy+009h)		;6bac   ; X
	ld d,(iy+00ah)		;6baf   ; X, byte alto
	sbc hl,de		;6bb2   ; HL - DE
	jr c,se_tocan_en_x_1		;6bb4   ; si: adelante, a 0x6BC2
	ld l,c			;6bb6
	ld h,000h		;6bb7
	add hl,de			;6bb9   ; HL + DE
	ld e,(ix+009h)		;6bba   ; X
	ld d,(ix+00ah)		;6bbd   ; X, byte alto
	sbc hl,de		;6bc0   ; HL - DE
se_tocan_en_x_1:
	ccf			;6bc2   ; el acarreo, del reves: ahora avisa de lo contrario
	ret			;6bc3   ; sale con el acarreo del reves de se_tocan_en_x
se_tocan_en_y:		; Acarreo si los dos altos se cortan
	ld l,(ix+007h)		;6bc4   ; Y
	ld h,(ix+008h)		;6bc7   ; Y, byte alto
	ld e,a			;6bca
	ld d,000h		;6bcb   ; D a cero: solo cuenta E
	add hl,de			;6bcd   ; HL + DE
	ld e,(iy+007h)		;6bce   ; Y
	ld d,(iy+008h)		;6bd1   ; Y, byte alto
	sbc hl,de		;6bd4   ; HL - DE
	jr c,se_tocan_en_y_1		;6bd6   ; si: adelante, a 0x6BE4
	ld l,c			;6bd8
	ld h,000h		;6bd9
	add hl,de			;6bdb   ; HL + DE
	ld e,(ix+007h)		;6bdc   ; Y
	ld d,(ix+008h)		;6bdf   ; Y, byte alto
	sbc hl,de		;6be2   ; HL - DE
se_tocan_en_y_1:
	ccf			;6be4   ; el acarreo, del reves: ahora avisa de lo contrario
	ret			;6be5   ; sale con el acarreo del reves de se_tocan_en_y
medidas_de_la_ficha:		; Ancho y alto para chocar
	ld l,(ix+005h)		;6be6   ; tipo
medidas_de_l:		; Lo mismo, del tipo L
	ld h,000h		;6be9   ; H a cero, para multiplicar solo L
	add hl,hl			;6beb   ; HL x 2, y ya esta
	ld de,0477ch		;6bec   ; alto y ancho de cada tipo, para los choques
	add hl,de			;6bef   ; HL + alto y ancho de cada tipo
	ld a,(hl)			;6bf0   ; lee el byte que toca: alto del que se mira
	ld (091ach),a		;6bf1   ; guarda alto del que se mira
	inc hl			;6bf4   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;6bf5   ; lee el byte que toca: ancho del que se mira
	ld (091adh),a		;6bf6   ; guarda ancho del que se mira
	ret			;6bf9   ; fin de medidas_de_l
tamano_a_bc:		; Lo mismo, en BC
	push iy		;6bfa   ; guarda IY, que saldra en HL
	exx			;6bfc   ; cambia al otro juego de registros
	pop hl			;6bfd   ; HL, con lo que habia en IY
	ld (hl),000h		;6bfe
	ld d,h			;6c00
	ld e,l			;6c01
	inc de			;6c02   ; DE al byte siguiente, para la proxima
	ld bc,00017h		;6c03   ; 23 bytes
	ldir		;6c06   ; copia BC bytes de HL a DE
	exx			;6c08   ; vuelve a los de antes: pone la marca: en uso
	set 7,(iy+000h)		;6c09   ; pone la marca: en uso
	ret			;6c0d   ; fin de tamano_a_bc
crea_ficha:		; De los bytes de HL, al lado de IX
	call tamano_a_bc		;6c0e   ; lo mismo, en BC
	ld c,(hl)			;6c11
	call extiende_c		;6c12   ; B, el signo de C
	ld e,(ix+007h)		;6c15   ; Y
	ld d,(ix+008h)		;6c18   ; Y, byte alto
	ex de,hl			;6c1b   ; HL pasa a DE: Y, byte alto
	add hl,bc			;6c1c   ; HL + BC
	ex de,hl			;6c1d   ; HL pasa a DE, y al reves
	ld (iy+007h),e		;6c1e   ; guarda Y
	ld (iy+008h),d		;6c21   ; guarda Y, byte alto
	ld e,(ix+009h)		;6c24   ; X
	ld d,(ix+00ah)		;6c27   ; X, byte alto
	inc hl			;6c2a   ; HL al byte siguiente, que es el que toca
	ld c,(hl)			;6c2b
	call extiende_c		;6c2c   ; B, el signo de C
	ex de,hl			;6c2f   ; HL pasa a DE: B, el signo de C
	add hl,bc			;6c30   ; HL + BC
	ex de,hl			;6c31   ; HL pasa a DE, y al reves
	ld (iy+009h),e		;6c32   ; guarda X
	ld (iy+00ah),d		;6c35   ; guarda X, byte alto
	inc hl			;6c38   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;6c39   ; lee el byte que toca: velocidad en Y
	ld (iy+00ch),a		;6c3a   ; guarda velocidad en Y
	inc hl			;6c3d   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;6c3e   ; lee el byte que toca: velocidad en X
	ld (iy+00bh),a		;6c3f   ; guarda velocidad en X
	set 2,(iy+001h)		;6c42   ; pone la marca: mira a la izquierda
	bit 7,a		;6c46   ; bit 7 de A?
	jr nz,crea_ficha_1		;6c48   ; si: adelante, a 0x6C4E: tipo
	res 2,(iy+001h)		;6c4a   ; quita la marca: mira a la izquierda
crea_ficha_1:
	inc hl			;6c4e   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;6c4f   ; lee el byte que toca: tipo
	ld (iy+005h),a		;6c50   ; guarda tipo
	inc hl			;6c53   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;6c54   ; lee el byte que toca: postura
	ld (iy+004h),a		;6c55   ; guarda postura
	ret			;6c58   ; fin de crea_ficha
busca_hueco_2:		; Un hueco entre las ultimas fichas
	ld iy,0956eh		;6c59   ; las fichas de los demas
	ld b,00ch		;6c5d   ; 12 vueltas
donde_nace:		; El sitio donde sale, segun quien lo suelta
	ld de,00018h		;6c5f   ; 24: para sumarlo
	or a			;6c62   ; sin acarreo
libre_mira:		; Mira si la ficha esta en uso
	bit 7,(iy+000h)		;6c63   ; en uso?
	ret z			;6c67   ; no: sale de libre_mira
	add iy,de		;6c68   ; IY, 24 mas: a lo que sigue
	djnz libre_mira		;6c6a   ; repite desde 0x6C63, 12 vueltas: en uso
	scf			;6c6c   ; acarreo: libre_mira dice que no
	ret			;6c6d   ; sale con acarreo de libre_mira
suelta_algo:		; Crea una ficha en un hueco de los que hay desde IY
	call donde_nace		;6c6e   ; el sitio donde sale, segun quien lo suelta
	ret c			;6c71   ; sale de suelta_algo si donde_nace vuelve con C
	call crea_ficha		;6c72   ; de los bytes de HL, al lado de IX
	set 2,(iy+001h)		;6c75   ; pone la marca: mira a la izquierda
	call resta_x		;6c79   ; lo que falta en X hasta el borde
	jr c,suelta_algo_1		;6c7c   ; si: adelante, a 0x6C82
	res 2,(iy+001h)		;6c7e   ; quita la marca: mira a la izquierda
suelta_algo_1:
	or a			;6c82   ; sin acarreo; Z si A es cero
	ret			;6c83   ; fin de suelta_algo
suelto_suma_de:		; Restos de otra rutina; nadie la llama
	add iy,de		;6c84   ; IY + DE
extiende_c:		; B, el signo de C
	ld b,000h		;6c86
	bit 7,c		;6c88   ; bit 7 de C?
	ret z			;6c8a   ; sale de extiende_c si es cero
	dec b			;6c8b
	ret			;6c8c   ; fin de extiende_c
pinta_los_puntos:		; Los puntos y el record
	push iy		;6c8d   ; guarda IY mientras llama a a_cinco_cifras
	ld hl,(09734h)		;6c8f   ; los puntos
	ld iy,08f43h		;6c92   ; las cifras de los puntos
	call a_cinco_cifras		;6c96   ; en la cadena IY
	ld hl,(09736h)		;6c99   ; el record
	ld iy,08f4dh		;6c9c   ; las cifras del record
	call a_cinco_cifras		;6ca0   ; en la cadena IY
	pop iy		;6ca3   ; IY otra vez, como en 0x6C8D
	ret			;6ca5   ; fin de pinta_los_puntos
a_cinco_cifras:		; En la cadena IY
	xor a			;6ca6   ; A a cero, y sin acarreo
	dec a			;6ca7
	ld bc,02710h		;6ca8   ; 10000: para restarlo
a_cinco_cifras_1:
	inc a			;6cab
	sbc hl,bc		;6cac   ; HL - 10000: para restarlo
	jr nc,a_cinco_cifras_1		;6cae   ; no: atras, a 0x6CAB: decenas de mil
	add a,030h		;6cb0   ; A + 0x30
	ld (iy+000h),a		;6cb2   ; guarda decenas de mil
	add hl,bc			;6cb5   ; HL + 10000: para restarlo
	xor a			;6cb6   ; A a cero, y sin acarreo
	ld bc,003e8h		;6cb7   ; 1000: para restarlo
	dec a			;6cba
a_cinco_cifras_2:
	inc a			;6cbb
	sbc hl,bc		;6cbc   ; 10000: para restarlo - 1000: para restarlo
	jr nc,a_cinco_cifras_2		;6cbe   ; no: atras, a 0x6CBB
	add hl,bc			;6cc0   ; 10000: para restarlo + 1000: para restarlo
	add a,030h		;6cc1   ; A + 0x30
	ld (iy+001h),a		;6cc3   ; guarda millares
	xor a			;6cc6   ; A a cero, y sin acarreo
	ld de,00064h		;6cc7   ; 100: para restarlo
	dec a			;6cca
a_cinco_cifras_3:
	inc a			;6ccb
	sbc hl,de		;6ccc   ; 10000: para restarlo - 100: para restarlo
	jr nc,a_cinco_cifras_3		;6cce   ; no: atras, a 0x6CCB
	add hl,de			;6cd0   ; 10000: para restarlo + 100: para restarlo
	add a,030h		;6cd1   ; A + 0x30
	ld (iy+002h),a		;6cd3   ; guarda centenas
	xor a			;6cd6   ; A a cero, y sin acarreo
	ld de,0000ah		;6cd7   ; 10: para restarlo
	dec a			;6cda
a_cinco_cifras_4:
	inc a			;6cdb
	sbc hl,de		;6cdc   ; 10000: para restarlo - 10: para restarlo
	jr nc,a_cinco_cifras_4		;6cde   ; no: atras, a 0x6CDB
	add hl,de			;6ce0   ; 10000: para restarlo + 10: para restarlo
	add a,030h		;6ce1   ; A + 0x30
	ld (iy+003h),a		;6ce3   ; guarda decenas
	ld a,l			;6ce6   ; 10000: para restarlo, byte bajo, a A
	add a,030h		;6ce7   ; 10000: para restarlo, byte bajo + 0x30
	ld (iy+004h),a		;6ce9   ; guarda unidades
	ret			;6cec   ; fin de a_cinco_cifras
letrero_press_fire:		; Baja hasta su sitio
	bit 3,(ix+001h)		;6ced   ; ya ha empezado?
	ret nz			;6cf1   ; si: sale de letrero_press_fire
	ld iy,0493eh		;6cf2   ; tramos
	call mueve_por_tramos		;6cf6   ; una lista de tramos
	ret nc			;6cf9   ; sale de letrero_press_fire si mueve_por_tramos vuelve con NC
	set 3,(ix+001h)		;6cfa   ; pone la marca: ya ha empezado
	ret			;6cfe   ; fin de letrero_press_fire
dragon_de_la_portada:		; El que se mueve solo; con el disparo, a jugar
	ld a,(091a3h)		;6cff   ; las teclas de ahora
	bit 4,a		;6d02   ; disparo?
	jp nz,cambia_de_modo		;6d04   ; si: de la portada al juego, y al reves
	ret			;6d07   ; fin de dragon_de_la_portada
dragon_entra:		; Primer recorrido
	bit 7,(ix+011h)		;6d08   ; mira el bit 7: lo que suelta y cuantos quedan
	jr nz,dragon_entra_1		;6d0c   ; no: adelante, a 0x6D22: tramos
	set 1,(ix+001h)		;6d0e   ; pone la marca: no mira obstaculos
	ld hl,049e7h		;6d12   ; de que cuelga
	ld de,0fe80h		;6d15   ; cuanto se aparta en X: 0xFE80
	ld bc,0fea0h		;6d18   ; cuanto se aparta en Y: 0xFEA0
	call cuelga_de		;6d1b   ; guarda de donde cuelga, y se aparta DE y BC
	set 7,(ix+011h)		;6d1e   ; pone el bit 7: lo que suelta y cuantos quedan
dragon_entra_1:
	ld iy,0498ch		;6d22   ; tramos
	call mueve_por_tramos		;6d26   ; una lista de tramos
	ret nc			;6d29   ; sale de dragon_entra si mueve_por_tramos vuelve con NC
	inc (ix+002h)		;6d2a   ; estado, uno mas
dragon_su_curva:		; Los tramos que siguen
	ld hl,049f6h		;6d2d   ; tramos
	ld (ix+016h),l		;6d30   ; guarda la cadena de la que cuelga
	ld (ix+017h),h		;6d33   ; guarda la cadena, byte alto
dragon_baila:		; Segundo recorrido
	ld iy,04996h		;6d36   ; tramos
	call mueve_por_tramos		;6d3a   ; una lista de tramos
	jr nc,dragon_baila_1		;6d3d   ; no: adelante, a 0x6D47: su segunda cuenta
	inc (ix+002h)		;6d3f   ; estado, uno mas
	ld (ix+006h),002h		;6d42   ; los golpes que aguanta, o cuantos tiene fuera: 2
	ret			;6d46   ; fin de dragon_baila
dragon_baila_1:
	ld a,(ix+010h)		;6d47   ; su segunda cuenta
	cp 001h		;6d4a   ; su segunda cuenta: 1?
	jr z,dragon_arrastra		;6d4c   ; si: mueve tambien de donde cuelga
	cp 006h		;6d4e   ; su segunda cuenta: 6?
	ret nz			;6d50   ; sale de dragon_baila si no es igual
dragon_arrastra:		; Mueve tambien de donde cuelga
	ld c,(ix+00bh)		;6d51   ; velocidad en X
	call extiende_c		;6d54   ; B, el signo de C
	call mueve_el_ancla_en_x		;6d57   ; BC mas
	ld c,(ix+00ch)		;6d5a   ; velocidad en Y
	call extiende_c		;6d5d   ; B, el signo de C
	jp mueve_el_ancla_en_y		;6d60   ; BC mas
dragon_espera:		; Unas cuantas veces
	ld a,(ix+006h)		;6d63   ; los golpes que aguanta, o cuantos tiene fuera
	or a			;6d66   ; los golpes que aguanta, o cuantos tiene fuera: es cero?
	jr z,dragon_espera_1		;6d67   ; si: adelante, a 0x6D75: tramos
	ld iy,049afh		;6d69   ; tramos
	call mueve_por_tramos		;6d6d   ; una lista de tramos
	ret nc			;6d70   ; sale de dragon_espera si mueve_por_tramos vuelve con NC
	dec (ix+006h)		;6d71   ; los golpes que aguanta, o cuantos tiene fuera, uno menos
	ret			;6d74   ; fin de dragon_espera
dragon_espera_1:
	ld iy,049e0h		;6d75   ; tramos
	call mueve_por_tramos		;6d79   ; una lista de tramos
	jr c,dragon_espera_2		;6d7c   ; si: adelante, a 0x6D86: de que cuelga
	ld a,(ix+010h)		;6d7e   ; su segunda cuenta
	cp 002h		;6d81   ; su segunda cuenta: 2?
	jr z,dragon_arrastra		;6d83   ; si: mueve tambien de donde cuelga
	ret			;6d85   ; fin de dragon_espera
dragon_espera_2:
	ld hl,049e7h		;6d86   ; de que cuelga
	ld (ix+016h),l		;6d89   ; guarda la cadena de la que cuelga
	ld (ix+017h),h		;6d8c   ; guarda la cadena, byte alto
	ld (ix+006h),002h		;6d8f   ; los golpes que aguanta, o cuantos tiene fuera: 2
	inc (ix+002h)		;6d93   ; estado, uno mas
dragon_espera_3:
	ld iy,049afh		;6d96   ; tramos
	call mueve_por_tramos		;6d9a   ; una lista de tramos
	ret nc			;6d9d   ; sale de dragon_espera si mueve_por_tramos vuelve con NC
	dec (ix+006h)		;6d9e   ; los golpes que aguanta, o cuantos tiene fuera, uno menos
	ret nz			;6da1   ; sale de dragon_espera si no es cero: una lista de tramos
	ld (ix+002h),001h		;6da2   ; estado: 1
	jr dragon_su_curva		;6da6   ; los tramos que siguen
el_final_del_heroe:		; Se tumba, y a la portada
	ld a,(ix+010h)		;6da8   ; su segunda cuenta
	or a			;6dab   ; su segunda cuenta: es cero?
	jr nz,el_final_del_heroe_1		;6dac   ; no: adelante, a 0x6DBF: su segunda cuenta, uno menos
	ld iy,04942h		;6dae   ; cuanto dura cada postura, y de cual a cual, mirando a cada lado
	call anima_marcha_atras		;6db2   ; A, la postura siguiente, negada
	jr nc,el_final_del_heroe_2		;6db5   ; no: adelante, a 0x6DC5: se deja a medias la vuelta por las fichas
	ld (ix+010h),020h		;6db7   ; su segunda cuenta: 0x20
	ld (ix+004h),005h		;6dbb   ; postura: 5
el_final_del_heroe_1:
	dec (ix+010h)		;6dbf   ; su segunda cuenta, uno menos
	jp z,acaba_el_programa		;6dc2   ; si: pasa a la portada, o al reves
el_final_del_heroe_2:
	ld a,0ffh		;6dc5   ; 0xFF, para se deja a medias la vuelta por las fichas
	ld (091a5h),a		;6dc7   ; guarda se deja a medias la vuelta por las fichas
	ret			;6dca   ; fin de el_final_del_heroe
fase_acabada:		; Con los seis objetos: LEVEL OVER
	call se_hace_humo		;6dcb   ; con el ruido de la explosion
	ld iy,09556h		;6dce   ; la ficha del heroe
	xor a			;6dd2   ; A a cero, para estado
	ld (iy+002h),a		;6dd3   ; guarda estado
	ld (iy+005h),01dh		;6dd6   ; tipo: 0x1D
	ld d,000h		;6dda   ; 0, para postura
	ld (iy+004h),d		;6ddc   ; guarda postura
	ld hl,(07a48h)		;6ddf   ; X de la ventana
	ld e,058h		;6de2
	add hl,de			;6de4   ; X de la ventana + DE
	ld (iy+009h),l		;6de5   ; guarda X
	ld (iy+00ah),h		;6de8   ; guarda X, byte alto
	ld hl,(07a4ah)		;6deb   ; Y de la ventana
	ld e,020h		;6dee
	add hl,de			;6df0   ; Y de la ventana + DE
	ld (iy+007h),l		;6df1   ; guarda Y
	ld (iy+008h),h		;6df4   ; guarda Y, byte alto
	ld (iy+010h),020h		;6df7   ; su segunda cuenta: 0x20
	ret			;6dfb   ; fin de fase_acabada
espera_y_acaba:		; El letrero, unas imagenes
	ld a,0ffh		;6dfc   ; 0xFF, para si nadie toca al heroe
	ld (09729h),a		;6dfe   ; guarda si nadie toca al heroe: no lo enciende ninguna rutina
	dec (ix+010h)		;6e01   ; su segunda cuenta, uno menos
	ret nz			;6e04   ; sale de espera_y_acaba si no es cero: su segunda cuenta, uno menos
	jp acaba_el_programa		;6e05   ; pasa a la portada, o al reves
arma_en_el_suelo:		; Al cogerla, cambia la del heroe
	ld (ix+00ch),008h		;6e08   ; velocidad en Y: 8
arma_en_el_suelo_2:		; Al cogerla, cambia la del heroe
	call cae_al_suelo		;6e0c   ; Z si no ha llegado
	ld a,(ix+000h)		;6e0f   ; marcas de la ficha
	xor 020h		;6e12   ; marcas de la ficha, con los bits de 0x20 del reves
	ld (ix+000h),a		;6e14   ; guarda marcas de la ficha
	call toca_al_heroe		;6e17   ; acarreo si la ficha IX lo toca
	ret nc			;6e1a   ; sale de arma_en_el_suelo_2 si toca_al_heroe vuelve con NC
	set 2,(ix+000h)		;6e1b   ; pone la marca: hay que quitarla
	ld a,(ix+004h)		;6e1f   ; postura
	inc a			;6e22   ; postura + 1
	ld (0972eh),a		;6e23   ; guarda el arma del heroe
	ret			;6e26   ; fin de arma_en_el_suelo_2
arma_recta:		; Sale a media altura
	ld iy,0492fh		;6e27   ; cuanto dura cada postura, y de cual a cual, mirando a cada lado
	call vuela_recto		;6e2b   ; hasta que topa con algo
	jp c,chispa		;6e2e   ; si: deja de ser lo que era
	bit 7,(ix+016h)		;6e31   ; mira el bit 7: la cadena de la que cuelga
	ret nz			;6e35   ; sale de arma_recta si no es cero: hasta que topa con algo
	ld c,002h		;6e36
	bit 7,(ix+00ch)		;6e38   ; mira el bit 7: velocidad en Y
	jr nz,arma_recta_1		;6e3c   ; no: adelante, a 0x6E40: velocidad en Y
	ld c,004h		;6e3e
arma_recta_1:
	ld a,(ix+00ch)		;6e40   ; velocidad en Y
	add a,c			;6e43   ; velocidad en Y + C
	ld (ix+00ch),a		;6e44   ; guarda velocidad en Y
	ret			;6e47   ; fin de arma_recta
arma_por_arriba:		; Mas rapida
	ld iy,04934h		;6e48   ; cuanto dura cada postura, y de cual a cual, mirando a cada lado
	jr lanza_el_arma		;6e4c   ; hacia donde mira el heroe
arma_por_abajo:		; Mas rapida
	ld iy,04939h		;6e4e   ; cuanto dura cada postura, y de cual a cual, mirando a cada lado
lanza_el_arma:		; Hacia donde mira el heroe
	ld c,010h		;6e52   ; 0x10, para velocidad en X
	bit 2,(ix+001h)		;6e54   ; mira a la izquierda?
	jr z,lanza_el_arma_1		;6e58   ; no: adelante, a 0x6E5C: velocidad en X
	ld c,0f0h		;6e5a   ; 0xF0, para velocidad en X
lanza_el_arma_1:
	ld (ix+00bh),c		;6e5c   ; guarda velocidad en X
	ld c,000h		;6e5f   ; 0, para velocidad en Y
	bit 7,(ix+016h)		;6e61   ; mira el bit 7: la cadena de la que cuelga
	jr nz,lanza_el_arma_2		;6e65   ; no: adelante, a 0x6E69: velocidad en Y
	ld c,0fah		;6e67   ; 0xFA, para velocidad en Y
lanza_el_arma_2:
	ld (ix+00ch),c		;6e69   ; guarda velocidad en Y
	call vuela_recto		;6e6c   ; hasta que topa con algo
	jp c,chispa		;6e6f   ; si: deja de ser lo que era
	ret			;6e72   ; fin de lanza_el_arma

; ----------------------------------------------------------------------
; DATOS cosas: Tipo y postura de lo que se suelta: objeto, frascos, armas y
;   reloj
;   0x6e73..0x6e83  (16 bytes)
DATA_cosas:
	defb 000h,000h,007h,000h,008h,000h,00dh,000h,002h,000h,002h,001h,002h,002h,009h,000h	; 6e73  ................

; ======================================================================
; CODIGO 0x6e83..0x7513  (1680 bytes)
; ======================================================================


nube_de_humo:		; Al acabar, deja o no una cosa
	ld iy,04942h		;6e83   ; cuanto dura cada postura, y de cual a cual, mirando a cada lado
	call anima_marcha_atras		;6e87   ; A, la postura siguiente, negada
	jp nc,suma_velocidad		;6e8a   ; no: la velocidad, a la posicion
	ld a,(ix+011h)		;6e8d   ; lo que suelta y cuantos quedan
	or a			;6e90   ; lo que suelta y cuantos quedan: es cero?
	call z,que_cosa_deja		;6e91   ; al azar
	or a			;6e94   ; A es cero?
	jr nz,deja_una_cosa		;6e95   ; no: escudo, frasco o reloj
	set 2,(ix+000h)		;6e97   ; pone la marca: hay que quitarla
	ret			;6e9b   ; fin de nube_de_humo
deja_una_cosa:		; Escudo, frasco o reloj
	add a,a			;6e9c   ; dos bytes por cosa
	ld e,a			;6e9d
	ld d,000h		;6e9e   ; D a cero: solo cuenta E
	ld hl,06e73h		;6ea0   ; tipo y postura de lo que se suelta
	add hl,de			;6ea3   ; tipo y postura de lo que se suelta + DE
	ld c,(ix+009h)		;6ea4   ; X
	ld b,(ix+00ah)		;6ea7   ; X, byte alto
	ld e,(ix+007h)		;6eaa   ; Y
	ld d,(ix+008h)		;6ead   ; Y, byte alto
	push ix		;6eb0   ; IX pasa a IY
	pop iy		;6eb2   ; y ya esta en IY
	call tamano_a_bc		;6eb4   ; lo mismo, en BC
	ld a,(hl)			;6eb7   ; lee el byte que toca: tipo
	ld (ix+005h),a		;6eb8   ; guarda tipo
	inc hl			;6ebb   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;6ebc   ; lee el byte que toca: postura
	ld (ix+004h),a		;6ebd   ; guarda postura
	ld (ix+009h),c		;6ec0   ; guarda X
	ld (ix+00ah),b		;6ec3   ; guarda X, byte alto
	ld (ix+007h),e		;6ec6   ; guarda Y
	ld (ix+008h),d		;6ec9   ; guarda Y, byte alto
	ret			;6ecc   ; fin de deja_una_cosa
que_cosa_deja:		; Al azar
	call azar		;6ecd   ; un numero al azar en A
	cp 0dch		;6ed0   ; numero al azar: 0xDC?
	jr c,que_cosa_deja_1		;6ed2   ; si: adelante, a 0x6ED7
	ld a,002h		;6ed4
	ret			;6ed6   ; fin de que_cosa_deja
que_cosa_deja_1:
	cp 06eh		;6ed7   ; numero al azar: 0x6E?
	jr c,que_cosa_deja_2		;6ed9   ; si: adelante, a 0x6EDE
	ld a,001h		;6edb
	ret			;6edd   ; fin de que_cosa_deja
que_cosa_deja_2:
	cp 050h		;6ede   ; numero al azar: 0x50?
	jr c,que_cosa_deja_3		;6ee0   ; si: adelante, a 0x6EE5
	ld a,003h		;6ee2
	ret			;6ee4   ; fin de que_cosa_deja
que_cosa_deja_3:
	ld a,000h		;6ee5
	ret			;6ee7   ; fin de que_cosa_deja
nube_sin_nada:		; Solo el humo
	ld iy,04947h		;6ee8   ; cuanto dura cada postura, y de cual a cual, mirando a cada lado
	call anima_marcha_atras		;6eec   ; A, la postura siguiente, negada
	ret nc			;6eef   ; sale de nube_sin_nada si anima_marcha_atras vuelve con NC
	set 2,(ix+000h)		;6ef0   ; pone la marca: hay que quitarla
	ret			;6ef4   ; fin de nube_sin_nada
nube_que_sube:		; Se va para arriba
	ld iy,04942h		;6ef5   ; cuanto dura cada postura, y de cual a cual, mirando a cada lado
	call anima_quieto		;6ef9   ; solo la postura
	ld iy,0494ah		;6efc   ; tramos
	call mueve_por_tramos		;6f00   ; una lista de tramos
	ret nc			;6f03   ; sale de nube_que_sube si mueve_por_tramos vuelve con NC
	set 2,(ix+000h)		;6f04   ; pone la marca: hay que quitarla
	ret			;6f08   ; fin de nube_que_sube
objeto_quieto:		; Cae y se queda quieto
	bit 6,(ix+001h)		;6f09   ; pisa suelo?
	ret nz			;6f0d   ; si: sale de objeto_quieto
	ld (ix+00ch),008h		;6f0e   ; velocidad en Y: 8
	jp cae_al_suelo		;6f12   ; Z si no ha llegado
cosa_cae:		; Y espera un poco
	bit 6,(ix+001h)		;6f15   ; pisa suelo?
	jr nz,cosa_cae_1		;6f19   ; si: adelante, a 0x6F27: su segunda cuenta, uno menos
	ld (ix+00ch),008h		;6f1b   ; velocidad en Y: 8
	call cae_al_suelo		;6f1f   ; Z si no ha llegado
	ret z			;6f22   ; sale de cosa_cae si cae_al_suelo vuelve con Z
	ld (ix+010h),008h		;6f23   ; su segunda cuenta: 8
cosa_cae_1:
	dec (ix+010h)		;6f27   ; su segunda cuenta, uno menos
	ret nz			;6f2a   ; sale de cosa_cae si no es cero: su segunda cuenta, uno menos
	ld (ix+00fh),002h		;6f2b   ; su primera cuenta: 2
	ld (ix+010h),004h		;6f2f   ; su segunda cuenta: 4
	inc (ix+002h)		;6f33   ; estado, uno mas
	ret			;6f36   ; fin de cosa_cae
cosa_parpadea:		; Ya es un frasco malo, y se va a ir
	ld (ix+004h),001h		;6f37   ; postura: 1
	inc (ix+010h)		;6f3b   ; su segunda cuenta, uno mas
	ld a,(ix+010h)		;6f3e   ; su segunda cuenta
	cp 00ch		;6f41   ; su segunda cuenta: 0x0C?
	ret c			;6f43   ; sale de cosa_parpadea si es menor (su segunda cuenta)
	set 2,(ix+000h)		;6f44   ; pone la marca: hay que quitarla
	ret			;6f48   ; fin de cosa_parpadea
suelta_un_dinosaurio:		; Una tanda de tres
	ld a,(ix+006h)		;6f49   ; los golpes que aguanta, o cuantos tiene fuera
	or a			;6f4c   ; los golpes que aguanta, o cuantos tiene fuera: es cero?
	jr z,suelta_un_dinosaurio_1		;6f4d   ; si: adelante, a 0x6F53: lo que suelta
	dec (ix+006h)		;6f4f   ; los golpes que aguanta, o cuantos tiene fuera, uno menos
	ret			;6f52   ; fin de suelta_un_dinosaurio
suelta_un_dinosaurio_1:
	ld bc,00200h		;6f53
	ld hl,0494eh		;6f56   ; lo que suelta
	ld d,003h		;6f59
	call suelta_si_toca		;6f5b   ; HL, a quien
	ret c			;6f5e   ; sale de suelta_un_dinosaurio si suelta_si_toca vuelve con C
	ld (ix+006h),014h		;6f5f   ; los golpes que aguanta, o cuantos tiene fuera: 0x14
	ret			;6f63   ; fin de suelta_un_dinosaurio
suelta_si_toca:		; HL, a quien; D, cuanto aguanta
	set 5,(ix+000h)		;6f64   ; pone la marca: sin pintar
	bit 6,(ix+000h)		;6f68   ; no se ve en la ventana?
	scf			;6f6c   ; acarreo: suelta_si_toca dice que no
	ret z			;6f6d   ; sale de suelta_si_toca si es cero: no se ve en la ventana
suelta_uno:		; Con su vida y su espera
	push de			;6f6e   ; guarda DE mientras llama a le_toca_salir_a_uno
	ld e,000h		;6f6f
	call le_toca_salir_a_uno		;6f71   ; suelta uno y pone musica
	pop de			;6f74   ; DE otra vez: lo que suelta y cuantos quedan
	ret c			;6f75   ; sale de suelta_uno si hay acarreo: suelta uno y pone musica
	ld (iy+011h),a		;6f76   ; guarda lo que suelta y cuantos quedan
	ld (iy+00fh),004h		;6f79   ; su primera cuenta: 4
	ld (iy+006h),d		;6f7d   ; guarda los golpes que aguanta, o cuantos tiene fuera
	ret			;6f80   ; fin de suelta_uno
le_toca_salir_a_uno:		; Suelta uno y pone musica; acarreo si no toca
	ld a,(ix+011h)		;6f81   ; lo que suelta y cuantos quedan
	or a			;6f84   ; lo que suelta y cuantos quedan: es cero?
	jr z,le_toca_salir_a_uno_1		;6f85   ; si: adelante, a 0x6FB1
	push hl			;6f87   ; guarda HL mientras llama a heroe_mas_alla_de
	push de			;6f88   ; guarda DE mientras llama a heroe_mas_alla_de
	call heroe_mas_alla_de		;6f89   ; acarreo si el heroe esta a menos de BC, a cualquier lado
	pop de			;6f8c   ; DE otra vez: los golpes que aguanta
	pop hl			;6f8d   ; HL otra vez: los golpes que aguanta
	jr nc,le_toca_salir_a_uno_1		;6f8e   ; no: adelante, a 0x6FB1
	ld a,(ix+006h)		;6f90   ; los golpes que aguanta, o cuantos tiene fuera
	or a			;6f93   ; los golpes que aguanta, o cuantos tiene fuera: es cero?
	jr nz,le_toca_salir_a_uno_1		;6f94   ; no: adelante, a 0x6FB1
	call cada_tantas		;6f96   ; cada E imagenes
	jr nz,le_toca_salir_a_uno_1		;6f99   ; no: adelante, a 0x6FB1
	call suelta_esto		;6f9b   ; suelta lo que diga HL, en un hueco de los normales
	ret c			;6f9e   ; sale de le_toca_salir_a_uno si suelta_esto vuelve con C
	inc (ix+006h)		;6f9f   ; los golpes que aguanta, o cuantos tiene fuera, uno mas
	push ix		;6fa2   ; IX pasa a HL
	pop hl			;6fa4   ; y ya esta en HL
	ld (iy+00dh),l		;6fa5   ; guarda quien lo solto, o su sitio en la lista
	ld (iy+00eh),h		;6fa8   ; guarda quien lo solto, byte alto
	call musica_de_peligro		;6fab   ; suenan las tres voces
	jp uno_menos_de_la_tanda		;6fae   ; descuenta uno de los que salen seguidos
le_toca_salir_a_uno_1:
	scf			;6fb1   ; acarreo: le_toca_salir_a_uno dice que no
	ret			;6fb2   ; sale con acarreo de le_toca_salir_a_uno
dinosaurio:		; Anda de un lado a otro
	ld iy,04954h		;6fb3   ; cuanto dura cada postura, y de cual a cual, mirando a cada lado
anda_y_se_vuelve:		; En los bordes
	ld a,(ix+010h)		;6fb7   ; su segunda cuenta
	or a			;6fba   ; su segunda cuenta: es cero?
	call z,mira_al_heroe		;6fbb   ; hacia donde este
	call anda_hasta_el_borde		;6fbe   ; Y cae si se acaba el suelo
	jp c,da_la_vuelta		;6fc1   ; si: mira hacia el otro lado
	bit 6,(ix+001h)		;6fc4   ; pisa suelo?
	ret z			;6fc8   ; no: sale de anda_y_se_vuelve
	ld bc,00020h		;6fc9
	call cerca_del_borde		;6fcc   ; acarreo si se le acaba el suelo
	jp c,da_la_vuelta		;6fcf   ; si: mira hacia el otro lado
	ret			;6fd2   ; fin de anda_y_se_vuelve
suelta_bombas:		; Una cada tanto
	set 5,(ix+000h)		;6fd3   ; pone la marca: sin pintar
	ld a,(ix+006h)		;6fd7   ; los golpes que aguanta, o cuantos tiene fuera
	or a			;6fda   ; los golpes que aguanta, o cuantos tiene fuera: es cero?
	jr z,suelta_bombas_1		;6fdb   ; si: adelante, a 0x6FE1: lo que suelta
	dec (ix+006h)		;6fdd   ; los golpes que aguanta, o cuantos tiene fuera, uno menos
	ret			;6fe0   ; fin de suelta_bombas
suelta_bombas_1:
	ld bc,000c0h		;6fe1
	ld hl,0495fh		;6fe4   ; lo que suelta
	call suelta_uno		;6fe7   ; con su vida y su espera
	ret c			;6fea   ; sale de suelta_bombas si suelta_uno vuelve con C
	call azar		;6feb   ; un numero al azar en A
	and 01fh		;6fee   ; numero al azar: solo los bits de 0x1F
	or 00fh		;6ff0   ; numero al azar, con los bits de 0x0F puestos
	ld (ix+006h),a		;6ff2   ; guarda los golpes que aguanta, o cuantos tiene fuera
	ret			;6ff5   ; fin de suelta_bombas
bomba_cae:		; Hasta el suelo, o antes
	inc (ix+00ch)		;6ff6   ; velocidad en Y, uno mas
	inc (ix+00ch)		;6ff9   ; velocidad en Y, uno mas
	call cae_al_suelo		;6ffc   ; Z si no ha llegado
	jr nz,bomba_cae_1		;6fff   ; no: adelante, a 0x7013: estado, uno mas
	ld l,(ix+007h)		;7001   ; Y
	ld h,(ix+008h)		;7004   ; Y, byte alto
	ld de,00040h		;7007   ; 64: para restarlo
	sbc hl,de		;700a   ; HL - 64: para restarlo
	ret c			;700c   ; sale de bomba_cae si hay acarreo
	call azar		;700d   ; un numero al azar en A
	cp 0dch		;7010   ; numero al azar: 0xDC?
	ret c			;7012   ; sale de bomba_cae si es menor (un numero al azar en A)
bomba_cae_1:
	inc (ix+002h)		;7013   ; estado, uno mas
	ret			;7016   ; fin de bomba_cae
bomba_estalla:		; Y sale un martillo o un saltamontes
	ld iy,04965h		;7017   ; cuanto dura cada postura, y de cual a cual, mirando a cada lado
	call anima_marcha_atras		;701b   ; A, la postura siguiente, negada
	ret nc			;701e   ; sale de bomba_estalla si anima_marcha_atras vuelve con NC
	set 2,(ix+000h)		;701f   ; pone la marca: hay que quitarla
	ld hl,0494eh		;7023   ; lo que suelta
	call suelta_esto		;7026   ; suelta lo que diga HL, en un hueco de los normales
	ret c			;7029   ; sale de bomba_estalla si suelta_esto vuelve con C
	ld a,00eh		;702a   ; 0x0E, para tipo
	bit 6,(ix+001h)		;702c   ; pisa suelo?
	jr z,bomba_estalla_1		;7030   ; no: adelante, a 0x7034: tipo
	ld a,00fh		;7032   ; 0x0F, para tipo
bomba_estalla_1:
	ld (iy+005h),a		;7034   ; guarda tipo
	ld (iy+006h),001h		;7037   ; los golpes que aguanta, o cuantos tiene fuera: 1
	ret			;703b   ; fin de bomba_estalla
martillo_apunta:		; Hacia el heroe
	ld iy,04968h		;703c   ; cuanto dura cada postura, y de cual a cual, mirando a cada lado
	call mueve_por_tramos_animado		;7040   ; lo mismo, cambiando de postura
	ret nc			;7043   ; sale de martillo_apunta si mueve_por_tramos_animado vuelve con NC
	call apunta_al_heroe		;7044   ; velocidad hacia el
	inc (ix+002h)		;7047   ; estado, uno mas
martillo_vuela:		; Unas imagenes
	ld iy,04968h		;704a   ; cuanto dura cada postura, y de cual a cual, mirando a cada lado
	call vuela_recto		;704e   ; hasta que topa con algo
	dec (ix+010h)		;7051   ; su segunda cuenta, uno menos
	ret nz			;7054   ; sale de martillo_vuela si no es cero: hasta que topa con algo
	ld (ix+002h),000h		;7055   ; estado, a cero
	ret			;7059   ; fin de martillo_vuela
saltamontes_espera:		; Antes de saltar
	ld a,(ix+010h)		;705a   ; su segunda cuenta
	cp 008h		;705d   ; su segunda cuenta: 8?
	jr nc,saltamontes_espera_1		;705f   ; no: adelante, a 0x7065: cuanto dura cada postura
	inc (ix+002h)		;7061   ; estado, uno mas
	ret			;7064   ; fin de saltamontes_espera
saltamontes_espera_1:
	ld iy,04987h		;7065   ; cuanto dura cada postura, y de cual a cual, mirando a cada lado
	call anima_quieto		;7069   ; solo la postura
	dec (ix+010h)		;706c   ; su segunda cuenta, uno menos
	ret			;706f   ; fin de saltamontes_espera
saltamontes_salta:		; Hacia el heroe
	ld iy,0497ch		;7070   ; cuanto dura cada postura, y de cual a cual, mirando a cada lado
	ld c,006h		;7074   ; lo que dura la subida: 6
	call salta_con_curva		;7076   ; sube por su curva y cae al suelo
	ret nc			;7079   ; sale de saltamontes_salta si salta_con_curva vuelve con NC
	ld (ix+002h),000h		;707a   ; estado, a cero
	jp apunta_al_heroe		;707e   ; velocidad hacia el
rama_que_tira:		; Suelta frutos cada tanto
	set 5,(ix+000h)		;7081   ; pone la marca: sin pintar
	bit 6,(ix+000h)		;7085   ; no se ve en la ventana?
	ret z			;7089   ; no: sale de rama_que_tira
	ld e,01eh		;708a   ; cada cuantas imagenes: 0x1E
	call cada_tantas		;708c   ; cada E imagenes
	ret nz			;708f   ; sale de rama_que_tira si cada_tantas vuelve con NZ
	call resta_x		;7090   ; lo que falta en X hasta el borde
	ret nc			;7093   ; sale de rama_que_tira si resta_x vuelve con NC
	ld hl,04a30h		;7094   ; lo que suelta
	call suelta_esto		;7097   ; suelta lo que diga HL, en un hueco de los normales
	ret c			;709a   ; sale de rama_que_tira si suelta_esto vuelve con C
	ld (iy+006h),004h		;709b   ; los golpes que aguanta, o cuantos tiene fuera: 4
	dec (ix+011h)		;709f   ; lo que suelta y cuantos quedan, uno menos
	ret nz			;70a2   ; sale de rama_que_tira si no es cero: lo que suelta y cuantos quedan, uno menos
	set 2,(ix+000h)		;70a3   ; pone la marca: hay que quitarla
	ret			;70a7   ; fin de rama_que_tira
planta_sale:		; Con su tallo
	ld hl,04a36h		;70a8   ; de que cuelga
	ld de,0ffb0h		;70ab   ; cuanto se aparta en X: 0xFFB0
	ld bc,0ffe8h		;70ae   ; cuanto se aparta en Y: 0xFFE8
	call cuelga_de		;70b1   ; guarda de donde cuelga, y se aparta DE y BC
	inc (ix+002h)		;70b4   ; estado, uno mas
	ld (ix+010h),004h		;70b7   ; su segunda cuenta: 4
	ret			;70bb   ; fin de planta_sale
planta_sube:		; Unas imagenes
	ld (ix+00ch),0feh		;70bc   ; velocidad en Y: 0xFE
	ld (ix+00bh),000h		;70c0   ; velocidad en X, a cero
	ld (ix+004h),000h		;70c4   ; postura, a cero
	call suma_velocidad		;70c8   ; la velocidad, a la posicion
	ld bc,0fff8h		;70cb   ; cuanto: 0xFFF8
	call mueve_el_ancla_en_x		;70ce   ; BC mas
	dec (ix+010h)		;70d1   ; su segunda cuenta, uno menos
	jp nz,se_quita_si_se_va		;70d4   ; no: fuera de la ventana
	ld (ix+010h),004h		;70d7   ; su segunda cuenta: 4
	inc (ix+002h)		;70db   ; estado, uno mas
planta_baja:		; Hasta topar
	ld (ix+00ch),002h		;70de   ; velocidad en Y: 2
	ld (ix+00bh),0f8h		;70e2   ; velocidad en X: 0xF8
	ld (ix+004h),001h		;70e6   ; postura: 1
	call suma_velocidad		;70ea   ; la velocidad, a la posicion
	call mira_losetas		;70ed   ; con que ha topado, en los bits altos de +1
	bit 4,(ix+001h)		;70f0   ; pared a la izquierda?
	jp nz,se_hace_humo		;70f4   ; si: con el ruido de la explosion
	dec (ix+010h)		;70f7   ; su segunda cuenta, uno menos
	jp nz,se_quita_si_se_va		;70fa   ; no: fuera de la ventana
	ld (ix+010h),004h		;70fd   ; su segunda cuenta: 4
	dec (ix+002h)		;7101   ; estado, uno menos
	jp se_quita_si_se_va		;7104   ; fuera de la ventana
volador_aparece:		; Con su cola
	call ya_no_sale_mas		;7107   ; acarreo si la zona es posterior
	ret c			;710a   ; sale de volador_aparece si ya_no_sale_mas vuelve con C
	set 3,(ix+000h)		;710b   ; pone la marca: se queda donde estaba
	ld hl,04a4ch		;710f   ; de que cuelga
	ld de,0ffd8h		;7112   ; cuanto se aparta en X: 0xFFD8
	ld bc,0ff90h		;7115   ; cuanto se aparta en Y: 0xFF90
	call cuelga_de		;7118   ; guarda de donde cuelga, y se aparta DE y BC
	inc (ix+002h)		;711b   ; estado, uno mas
	jp tope_del_jefe		;711e   ; ya no se puede volver atras
volador_persigue:		; Se acerca al heroe a tirones
	ld a,(ix+010h)		;7121   ; su segunda cuenta
	or a			;7124   ; su segunda cuenta: es cero?
	jr nz,volador_persigue_2		;7125   ; no: adelante, a 0x7149: X de donde cuelga
	set 2,(ix+001h)		;7127   ; pone la marca: mira a la izquierda
	ld (ix+00bh),0f8h		;712b   ; velocidad en X: 0xF8
	call azar		;712f   ; un numero al azar en A
	ld c,008h		;7132   ; 8, para velocidad en Y
	bit 7,a		;7134   ; bit 7 de numero al azar?
	jr z,volador_persigue_1		;7136   ; no: adelante, a 0x713A: velocidad en Y
	ld c,0f8h		;7138   ; 0xF8, para velocidad en Y
volador_persigue_1:
	ld (ix+00ch),c		;713a   ; guarda velocidad en Y
	and 007h		;713d   ; numero al azar: solo los bits de 7
	or 001h		;713f   ; numero al azar, con los bits de 1 puestos
	ld (ix+010h),a		;7141   ; guarda su segunda cuenta
	and 004h		;7144   ; numero al azar: solo los bits de 4
	call nz,volador_tira		;7146   ; hacia donde esta el heroe
volador_persigue_2:
	ld l,(ix+014h)		;7149   ; X de donde cuelga
	ld h,(ix+015h)		;714c   ; X de donde cuelga, byte alto
	call cuanto_falta_en_x		;714f   ; HL, sin signo
	ld d,040h		;7152
	ld e,020h		;7154
	ld a,(ix+00bh)		;7156   ; velocidad en X
	call frena_o_acelera		;7159   ; hacia un lado, con su tope
	ld (ix+00bh),a		;715c   ; guarda velocidad en X
	ld l,(ix+012h)		;715f   ; Y de donde cuelga
	ld h,(ix+013h)		;7162   ; Y de donde cuelga, byte alto
	call cuanto_falta_en_y_2		;7165   ; hasta la Y que diga HL
	ld d,080h		;7168
	ld e,048h		;716a
	ld a,(ix+00ch)		;716c   ; velocidad en Y
	call frena_o_acelera		;716f   ; hacia un lado, con su tope
	ld (ix+00ch),a		;7172   ; guarda velocidad en Y
	ld iy,04a49h		;7175   ; cuanto dura cada postura, y de cual a cual, mirando a cada lado
	call anima_marcha_atras		;7179   ; A, la postura siguiente, negada
	call suma_velocidad		;717c   ; la velocidad, a la posicion
	dec (ix+010h)		;717f   ; su segunda cuenta, uno menos
	ret			;7182   ; fin de volador_persigue
frena_o_acelera:		; Hacia un lado, con su tope
	bit 7,a		;7183   ; bit 7 de A?
	jr z,frena_o_acelera_1		;7185   ; no: adelante, a 0x7191
	ld e,d			;7187
	ld d,000h		;7188
	or a			;718a   ; sin acarreo, para restar bien
	sbc hl,de		;718b   ; HL - DE
	ret c			;718d   ; sale de frena_o_acelera si hay acarreo
	neg		;718e   ; A, con el signo cambiado
	ret			;7190   ; fin de frena_o_acelera
frena_o_acelera_1:
	ld d,000h		;7191
	or a			;7193   ; sin acarreo, para restar bien
	sbc hl,de		;7194   ; HL - DE
	ret nc			;7196   ; sale de frena_o_acelera si no hay acarreo
	neg		;7197   ; A, con el signo cambiado
	ret			;7199   ; fin de frena_o_acelera
volador_tira:		; Hacia donde esta el heroe
	ld hl,04a63h		;719a   ; lo que suelta
tira_hacia_el:		; HL, el que; arriba o abajo
	call suelta_esto		;719d   ; suelta lo que diga HL, en un hueco de los normales
	ret c			;71a0   ; sale de tira_hacia_el si suelta_esto vuelve con C
	ld (ix+004h),001h		;71a1   ; postura: 1
	set 1,(iy+000h)		;71a5   ; pone la marca: no se guarda al salir
	call cuanto_falta_en_y		;71a9   ; HL, hasta el heroe
	ret nc			;71ac   ; sale de tira_hacia_el si cuanto_falta_en_y vuelve con NC
	ld a,(iy+00ch)		;71ad   ; velocidad en Y
	neg		;71b0   ; velocidad en Y, con el signo cambiado
	ld (iy+00ch),a		;71b2   ; guarda velocidad en Y
musica_de_peligro:		; Suenan las tres voces
	ld hl,09136h		;71b5   ; cuando sale alguien, canal A
	ld de,09146h		;71b8   ; cuando sale alguien, canal B
	ld bc,09156h		;71bb
	jp pon_musica		;71be   ; HL, DE y BC, las tres partituras
bola_vuela:		; Cada vez mas deprisa
	ld iy,04a69h		;71c1   ; cuanto dura cada postura, y de cual a cual, mirando a cada lado
	call vuela_recto		;71c5   ; hasta que topa con algo
	ld a,(ix+00ch)		;71c8   ; velocidad en Y
	cp 008h		;71cb   ; velocidad en Y: 8?
	jr z,bola_vuela_1		;71cd   ; si: adelante, a 0x71D2: pisa suelo
	inc (ix+00ch)		;71cf   ; velocidad en Y, uno mas
bola_vuela_1:
	bit 6,(ix+001h)		;71d2   ; pisa suelo?
	ret z			;71d6   ; no: sale de bola_vuela
	inc (ix+002h)		;71d7   ; estado, uno mas
bola_rebota:		; Al dar en el suelo
	ld iy,04a69h		;71da   ; cuanto dura cada postura, y de cual a cual, mirando a cada lado
	call anima_quieto		;71de   ; solo la postura
	ld iy,04a6eh		;71e1   ; tramos
	jp mueve_por_tramos		;71e5   ; una lista de tramos
suelta_un_topo:		; Una tanda de cuatro
	ld bc,00200h		;71e8
	ld hl,04a75h		;71eb   ; lo que suelta
	ld d,004h		;71ee
	jp suelta_si_toca		;71f0   ; HL, a quien
uno_menos_del_pozo:		; Descuenta en quien lo solto
	ld l,(ix+00dh)		;71f3   ; quien lo solto, o su sitio en la lista
	ld h,(ix+00eh)		;71f6   ; quien lo solto, byte alto
	push hl			;71f9   ; HL pasa a IY
	pop iy		;71fa   ; y ya esta en IY
	ld a,(iy+006h)		;71fc   ; los golpes que aguanta, o cuantos tiene fuera
	or a			;71ff   ; los golpes que aguanta, o cuantos tiene fuera: es cero?
	ret z			;7200   ; sale de uno_menos_del_pozo si es cero: los golpes que aguanta, o cuantos tiene fuera
	dec (iy+006h)		;7201   ; los golpes que aguanta, o cuantos tiene fuera, uno menos
	ret			;7204   ; fin de uno_menos_del_pozo
topo:		; Anda con su maza
	ld iy,04a7bh		;7205   ; cuanto dura cada postura, y de cual a cual, mirando a cada lado
	jp anda_y_se_vuelve		;7209   ; en los bordes
suelta_un_bicho:		; Una tanda de tres
	ld bc,00200h		;720c
	ld hl,04a86h		;720f   ; lo que suelta
	ld d,003h		;7212
	jp suelta_si_toca		;7214   ; HL, a quien
bicho:		; Anda sobre sus cuatro patas
	ld iy,04a7bh		;7217   ; cuanto dura cada postura, y de cual a cual, mirando a cada lado
	bit 6,(ix+000h)		;721b   ; no se ve en la ventana?
	jp nz,anda_y_se_vuelve		;721f   ; si: en los bordes
	ld a,(ix+010h)		;7222   ; su segunda cuenta
	or a			;7225   ; su segunda cuenta: es cero?
	jp nz,anda_y_se_vuelve		;7226   ; no: en los bordes
	ld (ix+010h),001h		;7229   ; su segunda cuenta: 1
	jp anda_y_se_vuelve		;722d   ; en los bordes
jefe_aparece:		; Con su porra
	inc (ix+002h)		;7230   ; estado, uno mas
	ld hl,04a8ch		;7233   ; de que cuelga
	ld (ix+016h),l		;7236   ; guarda la cadena de la que cuelga
	ld (ix+017h),h		;7239   ; guarda la cadena, byte alto
	ld (ix+006h),0f8h		;723c   ; los golpes que aguanta, o cuantos tiene fuera: 0xF8
	ld (ix+010h),004h		;7240   ; su segunda cuenta: 4
	call tope_del_jefe		;7244   ; ya no se puede volver atras
	ld bc,0fff0h		;7247   ; cuanto: 0xFFF0
	call mueve_el_ancla_en_y		;724a   ; BC mas
	ld bc,0ffa0h		;724d   ; cuanto: 0xFFA0
	jp mueve_el_ancla_en_x		;7250   ; BC mas
jefe_anda:		; Tambaleandose, y tira
	ld iy,04a9fh		;7253   ; cuanto dura cada postura, y de cual a cual, mirando a cada lado
	call anda_hasta_el_borde		;7257   ; Y cae si se acaba el suelo
	ld a,(ix+006h)		;725a   ; los golpes que aguanta, o cuantos tiene fuera
	ld c,a			;725d   ; los golpes que aguanta, o cuantos tiene fuera, a C
	neg		;725e   ; los golpes que aguanta, o cuantos tiene fuera, con el signo cambiado
	ld (ix+006h),a		;7260   ; guarda los golpes que aguanta, o cuantos tiene fuera
	call extiende_c		;7263   ; B, el signo de C
	ld l,(ix+012h)		;7266   ; Y de donde cuelga
	ld h,(ix+013h)		;7269   ; Y de donde cuelga, byte alto
	add hl,bc			;726c   ; HL + BC
	ld (ix+012h),l		;726d   ; guarda Y de donde cuelga
	ld (ix+013h),h		;7270   ; guarda Y de donde cuelga, byte alto
	ld a,(ix+010h)		;7273   ; su segunda cuenta
	or a			;7276   ; su segunda cuenta: es cero?
	ret nz			;7277   ; sale de jefe_anda si no es cero: su segunda cuenta
	call da_la_vuelta		;7278   ; mira hacia el otro lado
	ld (ix+010h),004h		;727b   ; su segunda cuenta: 4
	call azar		;727f   ; un numero al azar en A
	cp 064h		;7282   ; numero al azar: 0x64?
	ret nc			;7284   ; sale de jefe_anda si es mayor o igual (un numero al azar en A)
	ld hl,04aaah		;7285   ; lo que suelta
	jp tira_hacia_el		;7288   ; HL, el que
estalactita_espera:		; Hasta que muere el jefe
	set 0,(ix+001h)		;728b   ; pone el bit 0: marcas de lado
	set 3,(ix+000h)		;728f   ; pone la marca: se queda donde estaba
	ld (ix+014h),010h		;7293   ; X de donde cuelga: 0x10
	ld (ix+012h),008h		;7297   ; Y de donde cuelga: 8
	call hay_tope		;729b   ; Z si no
	ret nz			;729e   ; sale de estalactita_espera si hay_tope vuelve con NZ
	inc (ix+002h)		;729f   ; estado, uno mas
estalactita_sube:		; Hasta su sitio
	ld (ix+00ch),0f8h		;72a2   ; velocidad en Y: 0xF8
	call suma_velocidad		;72a6   ; la velocidad, a la posicion
	ld a,(ix+007h)		;72a9   ; Y
	cp 0a0h		;72ac   ; Y: 0xA0?
	ret nc			;72ae   ; sale de estalactita_sube si es mayor o igual (Y)
	inc (ix+002h)		;72af   ; estado, uno mas
estalactita_se_mueve:		; Lleva encima al heroe
	ld iy,04ab0h		;72b2   ; tramos
	call mueve_por_tramos		;72b6   ; una lista de tramos
	ret c			;72b9   ; sale de estalactita_se_mueve si mueve_por_tramos vuelve con C
	ld a,(ix+016h)		;72ba   ; la cadena de la que cuelga
	bit 6,a		;72bd   ; bit 6 de la cadena de la que cuelga?
	jp nz,lleva_al_heroe		;72bf   ; si: si esta encima, se mueve con el
	and 0f0h		;72c2   ; la cadena de la que cuelga: solo los bits de 0xF0
	ret z			;72c4   ; sale de estalactita_se_mueve si es cero
	ld ix,09556h		;72c5   ; la ficha del heroe
	jp heroe_cae		;72c9   ; hasta el suelo
gota_de_la_cueva:		; Suelta gotas; con seis objetos, acaba
	bit 3,(ix+000h)		;72cc   ; se queda donde estaba?
	jr nz,gota_de_la_cueva_1		;72d0   ; si: adelante, a 0x72E2: Z si no
	ld hl,04ab7h		;72d2   ; de que cuelga
	ld de,0ffe8h		;72d5   ; cuanto se aparta en X: 0xFFE8
	ld bc,0ffe8h		;72d8   ; cuanto se aparta en Y: 0xFFE8
	call cuelga_de		;72db   ; guarda de donde cuelga, y se aparta DE y BC
	set 3,(ix+000h)		;72de   ; pone la marca: se queda donde estaba
gota_de_la_cueva_1:
	call hay_tope		;72e2   ; Z si no
	ret nz			;72e5   ; sale de gota_de_la_cueva si hay_tope vuelve con NZ
	ld a,(09732h)		;72e6   ; los objetos cogidos
	cp 006h		;72e9   ; los objetos cogidos: 6?
	jp z,fase_acabada		;72eb   ; si: con los seis objetos
	cp 005h		;72ee   ; los objetos cogidos: 5?
	ret nc			;72f0   ; sale de gota_de_la_cueva si es mayor o igual
	ld hl,04ac4h		;72f1   ; lo que suelta
	call suelta_esto		;72f4   ; suelta lo que diga HL, en un hueco de los normales
	ret c			;72f7   ; sale de gota_de_la_cueva si suelta_esto vuelve con C
	call azar		;72f8   ; un numero al azar en A
	ld c,a			;72fb   ; numero al azar, a C
	call extiende_c		;72fc   ; B, el signo de C
	ld l,(iy+009h)		;72ff   ; X
	ld h,(iy+00ah)		;7302   ; X, byte alto
	add hl,bc			;7305   ; HL + BC
	ld (iy+009h),l		;7306   ; guarda X
	ld (iy+00ah),h		;7309   ; guarda X, byte alto
	ret			;730c   ; fin de gota_de_la_cueva
gota_cae:		; Y hace danio
	call cae_al_suelo		;730d   ; Z si no ha llegado
	ld c,018h		;7310
	jp z,suena_a_coger_2		;7312   ; si: adelante, a 0x7752: acarreo si la ficha IX lo toca
	push ix		;7315   ; IX pasa a IY
	pop iy		;7317   ; y ya esta en IY
	jp el_arma_ha_dado		;7319   ; se deshace, con su ruido
apunta_al_heroe:		; Velocidad hacia el
	res 2,(ix+001h)		;731c   ; quita la marca: mira a la izquierda
	ld c,008h		;7320
	call resta_x		;7322   ; lo que falta en X hasta el borde
	jr nc,apunta_al_heroe_1		;7325   ; no: adelante, a 0x732D: velocidad en X
	ld c,0f8h		;7327   ; 0xF8, para velocidad en X
	set 2,(ix+001h)		;7329   ; pone la marca: mira a la izquierda
apunta_al_heroe_1:
	ld (ix+00bh),c		;732d   ; guarda velocidad en X
	ld c,008h		;7330
	call cuanto_falta_en_y		;7332   ; HL, hasta el heroe
	jr nc,cuanto_vuela		;7335   ; no: al azar
	ld c,0f8h		;7337   ; 0xF8, para velocidad en Y
cuanto_vuela:		; Al azar
	ld (ix+00ch),c		;7339   ; guarda velocidad en Y
	call azar		;733c   ; un numero al azar en A
	and 00fh		;733f   ; numero al azar: solo los bits de 0x0F
	or 008h		;7341   ; numero al azar, con los bits de 8 puestos
	ld (ix+010h),a		;7343   ; guarda su segunda cuenta
	ret			;7346   ; fin de cuanto_vuela
da_la_vuelta:		; Mira hacia el otro lado
	ld a,(ix+001h)		;7347   ; marcas de lado
	xor 004h		;734a   ; marcas de lado, con los bits de 4 del reves
	ld (ix+001h),a		;734c   ; guarda marcas de lado
	jr cuanto_anda		;734f   ; al azar
mira_al_heroe:		; Hacia donde este
	res 2,(ix+001h)		;7351   ; quita la marca: mira a la izquierda
	call resta_x		;7355   ; lo que falta en X hasta el borde
	jr nc,cuanto_anda		;7358   ; no: al azar
	set 2,(ix+001h)		;735a   ; pone la marca: mira a la izquierda
cuanto_anda:		; Al azar
	call azar		;735e   ; un numero al azar en A
	and 011h		;7361   ; numero al azar: solo los bits de 0x11
	add a,007h		;7363   ; numero al azar + 7
	ld (ix+010h),a		;7365   ; guarda su segunda cuenta
	ret			;7368   ; fin de cuanto_anda
cerca_del_borde:		; Acarreo si se le acaba el suelo
	ld l,(ix+009h)		;7369   ; X
	ld h,(ix+00ah)		;736c   ; X, byte alto
	ld iy,(091afh)		;736f   ; el suelo con que ha topado
	bit 2,(ix+001h)		;7373   ; mira a la izquierda?
	jr z,cerca_del_borde_1		;7377   ; no: adelante, a 0x7383: X de la derecha
	ld e,(iy+000h)		;7379   ; X de la izquierda
	ld d,(iy+001h)		;737c   ; X de la izquierda, byte alto
	or a			;737f   ; sin acarreo, para restar bien
	sbc hl,de		;7380   ; HL - DE
	ret			;7382   ; fin de cerca_del_borde
cerca_del_borde_1:
	add hl,bc			;7383   ; HL + BC
	ld e,(iy+002h)		;7384   ; X de la derecha
	ld d,(iy+003h)		;7387   ; X de la derecha, byte alto
	sbc hl,de		;738a   ; HL - DE
	ccf			;738c   ; el acarreo, del reves: ahora avisa de lo contrario
	ret			;738d   ; sale con el acarreo del reves de cerca_del_borde
uno_menos_de_la_tanda:		; Descuenta uno de los que salen seguidos
	ld a,(ix+011h)		;738e   ; lo que suelta y cuantos quedan
	and 00fh		;7391   ; lo que suelta y cuantos quedan: solo los bits de 0x0F
	dec a			;7393   ; lo que suelta y cuantos quedan - 1
	jr z,uno_menos_de_la_tanda_1		;7394   ; si: adelante, a 0x73A2: lo que suelta y cuantos quedan
	ld c,a			;7396   ; lo que suelta y cuantos quedan, a C
	ld a,(ix+011h)		;7397   ; lo que suelta y cuantos quedan
	and 0f0h		;739a   ; lo que suelta y cuantos quedan: solo los bits de 0xF0
	or c			;739c   ; lo que suelta y cuantos quedan, junto con lo que suelta y cuantos quedan
	ld (ix+011h),a		;739d   ; guarda lo que suelta y cuantos quedan
	xor a			;73a0   ; A a cero y Z
	ret			;73a1   ; sale con A a cero y Z de uno_menos_de_la_tanda
uno_menos_de_la_tanda_1:
	ld a,(ix+011h)		;73a2   ; lo que suelta y cuantos quedan
	ld (ix+011h),000h		;73a5   ; lo que suelta y cuantos quedan, a cero
	srl a		;73a9   ; entre 16: lo que suelta y cuantos quedan
	srl a		;73ab   ; entre 16: lo que suelta y cuantos quedan
	srl a		;73ad   ; entre 16: lo que suelta y cuantos quedan
	srl a		;73af   ; entre 16: lo que suelta y cuantos quedan
	or a			;73b1   ; sin acarreo; Z si A es cero
	ret			;73b2   ; fin de uno_menos_de_la_tanda
tope_del_jefe:		; Ya no se puede volver atras
	ld l,(ix+009h)		;73b3   ; X
	ld h,(ix+00ah)		;73b6   ; X, byte alto
	ld (0972fh),hl		;73b9   ; guarda tope por la izquierda: ya no se vuelve atras
	ret			;73bc   ; fin de tope_del_jefe
hay_tope:		; Z si no
	ld hl,(0972fh)		;73bd   ; tope por la izquierda: ya no se vuelve atras
	ld a,l			;73c0   ; tope por la izquierda, a A
	or h			;73c1   ; tope por la izquierda, junto con tope por la izquierda
	ret			;73c2   ; fin de hay_tope
cae_al_suelo:		; Z si no ha llegado
	ld (ix+00bh),000h		;73c3   ; velocidad en X, a cero
	call suma_velocidad		;73c7   ; la velocidad, a la posicion
	call mira_losetas		;73ca   ; con que ha topado, en los bits altos de +1
	bit 6,(ix+001h)		;73cd   ; pisa suelo?
	ret			;73d1   ; fin de cae_al_suelo
parpadea:		; Se ve y no se ve
	ld a,(ix+000h)		;73d2   ; marcas de la ficha
	xor 020h		;73d5   ; marcas de la ficha, con los bits de 0x20 del reves
	ld (ix+000h),a		;73d7   ; guarda marcas de la ficha
	dec (ix+010h)		;73da   ; su segunda cuenta, uno menos
	ret nz			;73dd   ; sale de parpadea si no es cero: su segunda cuenta, uno menos
	ld a,(ix+00fh)		;73de   ; su primera cuenta
	ld (ix+002h),a		;73e1   ; guarda estado
	ret			;73e4   ; fin de parpadea
se_quita_si_se_va:		; Fuera de la ventana
	call resta_x		;73e5   ; lo que falta en X hasta el borde
	ret c			;73e8   ; sale de se_quita_si_se_va si resta_x vuelve con C
	bit 6,(ix+000h)		;73e9   ; no se ve en la ventana?
	ret z			;73ed   ; no: sale de se_quita_si_se_va
	set 2,(ix+000h)		;73ee   ; pone la marca: hay que quitarla
	ret			;73f2   ; fin de se_quita_si_se_va
suelto_a_menos_de:		; Acarreo si el heroe esta a menos de BC por la derecha; nadie la llama
	call resta_x		;73f3   ; lo que falta en X hasta el borde
	ret nc			;73f6   ; sale de suelto_a_menos_de si resta_x vuelve con NC
	or a			;73f7   ; sin acarreo, para restar bien
	sbc hl,bc		;73f8   ; lo lejos que esta el heroe - BC
	ret			;73fa   ; fin de suelto_a_menos_de
heroe_mas_alla_de:		; Acarreo si el heroe esta a menos de BC, a cualquier lado
	call resta_x		;73fb   ; lo que falta en X hasta el borde
	or a			;73fe   ; sin acarreo, para restar bien
	sbc hl,bc		;73ff   ; lo lejos que esta el heroe - BC
	ret			;7401   ; fin de heroe_mas_alla_de
suelta_esto:		; Suelta lo que diga HL, en un hueco de los normales
	ld iy,0956eh		;7402   ; las fichas de los demas
	ld b,00ch		;7406   ; cuantas fichas hay: 0x0C
	jp suelta_algo		;7408   ; crea una ficha en un hueco de los que hay desde IY
cada_tantas:		; Cada E imagenes; Z cuando toca
	bit 3,(ix+001h)		;740b   ; ya ha empezado?
	jr z,cada_tantas_1		;740f   ; no: adelante, a 0x741B: pone la marca: ya ha empezado
	ld a,(ix+010h)		;7411   ; su segunda cuenta
	cp e			;7414   ; su segunda cuenta, contra E
	jr nc,cada_tantas_1		;7415   ; no: adelante, a 0x741B: pone la marca: ya ha empezado
	inc (ix+010h)		;7417   ; su segunda cuenta, uno mas
	ret			;741a   ; fin de cada_tantas
cada_tantas_1:
	set 3,(ix+001h)		;741b   ; pone la marca: ya ha empezado
	xor a			;741f   ; A a cero, para su segunda cuenta
	ld (ix+010h),a		;7420   ; guarda su segunda cuenta
	ret			;7423   ; fin de cada_tantas
cuelga_de:		; Guarda de donde cuelga, y se aparta DE y BC
	ld (ix+016h),l		;7424   ; guarda la cadena de la que cuelga
	ld (ix+017h),h		;7427   ; guarda la cadena, byte alto
	ld l,(ix+009h)		;742a   ; X
	ld h,(ix+00ah)		;742d   ; X, byte alto
	ld (ix+014h),l		;7430   ; guarda X de donde cuelga
	ld (ix+015h),h		;7433   ; guarda X de donde cuelga, byte alto
	add hl,de			;7436   ; HL + DE
	ld (ix+009h),l		;7437   ; guarda X
	ld (ix+00ah),h		;743a   ; guarda X, byte alto
	ld l,(ix+007h)		;743d   ; Y
	ld h,(ix+008h)		;7440   ; Y, byte alto
	ld (ix+012h),l		;7443   ; guarda Y de donde cuelga
	ld (ix+013h),h		;7446   ; guarda Y de donde cuelga, byte alto
	add hl,bc			;7449   ; HL + BC
	ld (ix+007h),l		;744a   ; guarda Y
	ld (ix+008h),h		;744d   ; guarda Y, byte alto
	ret			;7450   ; fin de cuelga_de
mueve_el_ancla_en_x:		; BC mas
	ld l,(ix+014h)		;7451   ; X de donde cuelga
	ld h,(ix+015h)		;7454   ; X de donde cuelga, byte alto
	add hl,bc			;7457   ; HL + cuanto: 0xFFA0
	ld (ix+014h),l		;7458   ; guarda X de donde cuelga
	ld (ix+015h),h		;745b   ; guarda X de donde cuelga, byte alto
	ret			;745e   ; fin de mueve_el_ancla_en_x
mueve_el_ancla_en_y:		; BC mas
	ld l,(ix+012h)		;745f   ; Y de donde cuelga
	ld h,(ix+013h)		;7462   ; Y de donde cuelga, byte alto
	add hl,bc			;7465   ; HL + BC
	ld (ix+012h),l		;7466   ; guarda Y de donde cuelga
	ld (ix+013h),h		;7469   ; guarda Y de donde cuelga, byte alto
	ret			;746c   ; fin de mueve_el_ancla_en_y
el_arma_ha_dado:		; Se deshace, con su ruido
	push ix		;746d   ; guarda IX mientras llama a chispa
	push iy		;746f   ; IY pasa a IX
	pop ix		;7471   ; y ya esta en IX
	call chispa		;7473   ; deja de ser lo que era
	pop ix		;7476   ; IX otra vez: al dar, o al recibir
	ld hl,0910ch		;7478   ; al dar, o al recibir
	jp pon_efecto_libre		;747b   ; en el primer canal callado
se_hace_humo:		; Con el ruido de la explosion
	push hl			;747e   ; guarda HL mientras llama a pon_efecto_libre
	ld hl,090beh		;747f   ; al deshacerse alguien
	call pon_efecto_libre		;7482   ; en el primer canal callado
	pop hl			;7485   ; HL otra vez: tipo: 6
	ld (ix+005h),006h		;7486   ; tipo: 6
	xor a			;748a   ; A a cero, para postura
	ld (ix+004h),a		;748b   ; guarda postura
	ld (ix+002h),a		;748e   ; guarda estado
	ld (ix+00bh),a		;7491   ; guarda velocidad en X
	ld (ix+00ch),0f8h		;7494   ; velocidad en Y: 0xF8
	set 1,(ix+001h)		;7498   ; pone la marca: no mira obstaculos
	ret			;749c   ; fin de se_hace_humo
chispa:		; Deja de ser lo que era
	ld (ix+005h),006h		;749d   ; tipo: 6
	ld (ix+004h),005h		;74a1   ; postura: 5
	ld (ix+002h),001h		;74a5   ; estado: 1
	ret			;74a9   ; fin de chispa
humo_que_sube:		; Con dos trozos
	ld hl,04a23h		;74aa   ; de que cuelga
humo_colgado:		; De HL
	call se_hace_humo		;74ad   ; con el ruido de la explosion
	ld de,00010h		;74b0   ; cuanto se aparta en X: 0x0010
	ld bc,00018h		;74b3   ; cuanto se aparta en Y: 0x0018
	jp cuelga_de		;74b6   ; guarda de donde cuelga, y se aparta DE y BC
muere_el_heroe:		; Todo se para
	ld ix,09556h		;74b9   ; la ficha del heroe
	call se_hace_humo		;74bd   ; con el ruido de la explosion
	ld (ix+010h),a		;74c0   ; guarda su segunda cuenta
	ld (ix+005h),005h		;74c3   ; tipo: 5
	ld a,0ffh		;74c7   ; 0xFF, para se deja a medias la vuelta por las fichas
	ld (091a5h),a		;74c9   ; guarda se deja a medias la vuelta por las fichas
	ld de,0ffe0h		;74cc   ; cuanto se aparta en X: 0xFFE0
	ld bc,0ffe0h		;74cf   ; cuanto se aparta en Y: 0xFFE0
	ld hl,04a05h		;74d2   ; de que cuelga
	jp cuelga_de		;74d5   ; guarda de donde cuelga, y se aparta DE y BC
revienta_todo:		; El reloj de arena: limpia la pantalla
	ld hl,(0955dh)		;74d8   ; la Y del heroe
	ld (ix+007h),l		;74db   ; guarda Y
	ld (ix+008h),h		;74de   ; guarda Y, byte alto
	ld hl,04a18h		;74e1   ; de que cuelga
	call humo_colgado		;74e4   ; de HL
	ld (ix+00fh),000h		;74e7   ; su primera cuenta, a cero
	ld (ix+010h),000h		;74eb   ; su segunda cuenta, a cero
	ld (ix+002h),002h		;74ef   ; estado: 2
	ld b,00ch		;74f3   ; 12 vueltas
	ld ix,0956eh		;74f5   ; las fichas de los demas
mira_uno_a_uno:		; Los doce
	push bc			;74f9   ; guarda BC mientras llama a rutina_al_reventar
	push ix		;74fa   ; guarda IX mientras llama a rutina_al_reventar
	bit 7,(ix+000h)		;74fc   ; en uso?
	jr z,mira_uno_a_uno_1		;7500   ; no: adelante, a 0x7508
	ld c,(ix+005h)		;7502   ; tipo
	call rutina_al_reventar		;7505   ; segun el tipo
mira_uno_a_uno_1:
	pop ix		;7508   ; IX otra vez, como en 0x74FA
	ld bc,00018h		;750a   ; 24: para sumarlo
	add ix,bc		;750d   ; IX, 24 mas: a lo que sigue
	pop bc			;750f   ; BC otra vez, como en 0x74F9
	djnz mira_uno_a_uno		;7510   ; repite desde 0x74F9, 12 vueltas: en uso
	ret			;7512   ; fin de mira_uno_a_uno

; ----------------------------------------------------------------------
; DATOS revientan: Tipo y rutina: lo que pasa a cada uno con el reloj de arena
;   0x7513..0x7529  (22 bytes)
DATA_revientan:
	defb 00bh,0aah,074h,00eh,0aah,074h,00fh,0aah,074h,00dh,0aah,074h,011h,07eh,074h,015h	; 7513  ..t..t..t..t.~t.
	defb 043h,075h,017h,043h,075h,000h	; 7523

; ======================================================================
; CODIGO 0x7529..0x75ab  (130 bytes)
; ======================================================================


rutina_al_reventar:		; Segun el tipo
	ld iy,07513h		;7529   ; tipo y rutina
rutina_al_reventar_1:
	ld a,(iy+000h)		;752d   ; un tipo
	or a			;7530   ; un tipo: es cero?
	ret z			;7531   ; sale de rutina_al_reventar si es cero: un tipo
	cp c			;7532   ; un tipo, contra C
	jr z,rutina_al_reventar_2		;7533   ; si: adelante, a 0x753C: su rutina
	ld de,00003h		;7535   ; 3: para sumarlo
	add iy,de		;7538   ; IY, 3 mas: a lo que sigue
	jr rutina_al_reventar_1		;753a   ; atras, a 0x752D: un tipo
rutina_al_reventar_2:
	ld l,(iy+001h)		;753c   ; su rutina
	ld h,(iy+002h)		;753f   ; su rutina, byte alto
	jp (hl)			;7542   ; salta a donde diga HL
revienta_al_de_la_tanda:		; Humo, y uno menos
	call humo_que_sube		;7543   ; con dos trozos
	jp uno_menos_del_pozo		;7546   ; descuenta en quien lo solto
ya_no_sale_mas:		; Acarreo si la zona es posterior
	ld a,(09727h)		;7549   ; la zona del nivel
	ld bc,(09728h)		;754c   ; la zona de los que se quedan
	cp c			;7550   ; la zona del nivel, contra la zona de los que se quedan, byte bajo
	ret nc			;7551   ; sale de ya_no_sale_mas si es mayor o igual (la zona del nivel)
	set 2,(ix+000h)		;7552   ; pone la marca: hay que quitarla
	ret			;7556   ; fin de ya_no_sale_mas
mira_la_zona:		; Si el heroe cambia, entran otros
	call mira_el_fondo		;7557   ; lo que va a oscuras, segun la X del heroe
mira_la_zona_2:		; Si el heroe cambia, entran otros
	ld iy,075abh		;755a   ; de que X a que X, y su numero
	call en_que_zona		;755e   ; A, segun su X
	ret c			;7561   ; sale de mira_la_zona_2 si en_que_zona vuelve con C
	ld bc,(09727h)		;7562   ; la zona del nivel
	cp c			;7566   ; A, contra la zona del nivel, byte bajo
	ret z			;7567   ; sale de mira_la_zona_2 si es igual
	ld (09727h),a		;7568   ; guarda la zona del nivel
	ld c,a			;756b
	ld (09728h),a		;756c   ; guarda la zona de los que se quedan
	push ix		;756f   ; guarda IX mientras llama a entra_en_la_zona
	call entra_en_la_zona		;7571   ; pone los que tocan en esa zona
	pop ix		;7574   ; IX otra vez, como en 0x756F
	ret			;7576   ; fin de mira_la_zona_2
mira_el_fondo:		; Lo que va a oscuras, segun la X del heroe
	ld iy,075c4h		;7577   ; de que X a que X, y cuantas lineas de abajo van a oscuras
	call en_que_zona		;757b   ; A, segun su X
	ret c			;757e   ; sale de mira_el_fondo si en_que_zona vuelve con C
	ld (09733h),a		;757f   ; guarda cuantas lineas de abajo van a oscuras, en caracteres
	ret			;7582   ; fin de mira_el_fondo
en_que_zona:		; A, segun su X
	ld bc,00005h		;7583
en_que_zona_1:
	ld hl,(0955fh)		;7586   ; la X del heroe
	ld e,(iy+000h)		;7589   ; X donde empieza
	ld d,(iy+001h)		;758c   ; X donde empieza, byte alto
	or a			;758f   ; sin acarreo, para restar bien
	sbc hl,de		;7590   ; la X del heroe - DE
	ret c			;7592   ; sale de en_que_zona si hay acarreo
	ld hl,(0955fh)		;7593   ; la X del heroe
	ld e,(iy+002h)		;7596   ; X donde acaba
	ld d,(iy+003h)		;7599   ; X donde acaba, byte alto
	sbc hl,de		;759c   ; la X del heroe - DE
	jr z,en_que_zona_2		;759e   ; si: adelante, a 0x75A6: de la zona
	jr c,en_que_zona_2		;75a0   ; si: adelante, a 0x75A6: de la zona
	add iy,bc		;75a2   ; IY + BC
	jr en_que_zona_1		;75a4   ; atras, a 0x7586: la X del heroe
en_que_zona_2:
	ld a,(iy+004h)		;75a6   ; el numero de la zona
	or a			;75a9   ; sin acarreo; Z si A es cero
	ret			;75aa   ; fin de en_que_zona

; ----------------------------------------------------------------------
; DATOS donde_empieza_cada_zona: De que X a que X, y su numero
;   0x75ab..0x75c4  (25 bytes)
DATA_donde_empieza_cada_zona:
	defb 000h,000h,000h,005h,000h,040h,005h,0a8h,008h,001h,0e0h,008h,010h,00ch,002h,090h	; 75ab  .....@..........
	defb 00ch,0f0h,00fh,003h,0b8h,010h,0ffh,0ffh,004h	; 75bb  .........

; ----------------------------------------------------------------------
; DATOS donde_cambia_el_fondo: De que X a que X, y cuantas lineas de abajo van
;   a oscuras
;   0x75c4..0x75dd  (25 bytes)
DATA_donde_cambia_el_fondo:
	defb 000h,000h,0b8h,006h,009h,0d8h,006h,0f0h,008h,011h,000h,009h,0f8h,00dh,009h,010h	; 75c4  ................
	defb 00eh,050h,010h,011h,078h,010h,0ffh,0ffh,009h	; 75d4  .P..x....

; ======================================================================
; CODIGO 0x75dd..0x7949  (876 bytes)
; ======================================================================


toca_al_heroe:		; Acarreo si la ficha IX lo toca
	ld a,(09729h)		;75dd   ; si nadie toca al heroe: no lo enciende ninguna rutina
	or a			;75e0   ; si nadie toca al heroe: es cero?
	ret nz			;75e1   ; sale de toca_al_heroe si no es cero: si nadie toca al heroe
	ld a,(09558h)		;75e2   ; el estado del heroe
	cp 001h		;75e5   ; el estado del heroe: agachado?
	jr nz,toca_con_el_cuerpo		;75e7   ; no: sin agacharse
	ld hl,(0955dh)		;75e9   ; la Y del heroe
	push hl			;75ec   ; guarda HL mientras llama a toca_con_el_cuerpo
	ld de,0000ch		;75ed   ; 12: para sumarlo
	add hl,de			;75f0   ; la Y del heroe + 12: para sumarlo
	ld (0955dh),hl		;75f1   ; guarda la Y del heroe
	call toca_con_el_cuerpo		;75f4   ; sin agacharse
	pop hl			;75f7   ; HL otra vez: la Y del heroe
	ld (0955dh),hl		;75f8   ; guarda la Y del heroe
	ret			;75fb   ; fin de toca_al_heroe
toca_con_el_cuerpo:		; Sin agacharse
	ld bc,(0477ch)		;75fc   ; alto y ancho de cada tipo, para los choques
	ld iy,09556h		;7600   ; la ficha del heroe
	jr se_tocan		;7604   ; acarreo si las dos fichas se cortan
le_da_un_arma:		; Acarreo si una de las cuatro toca a IX
	ld b,004h		;7606   ; 4 vueltas
	ld iy,0968eh		;7608   ; las fichas de las armas que vuelan
le_da_un_arma_1:
	bit 7,(iy+000h)		;760c   ; en uso?
	jr z,le_da_un_arma_2		;7610   ; no: adelante, a 0x7623
	ld a,(iy+005h)		;7612   ; tipo
	cp 001h		;7615   ; tipo: un arma lanzada?
	jr nz,le_da_un_arma_2		;7617   ; no: adelante, a 0x7623
	push bc			;7619   ; guarda BC mientras llama a se_tocan
	ld bc,(0477eh)		;761a
	call se_tocan		;761e   ; acarreo si las dos fichas se cortan
	pop bc			;7621   ; BC otra vez, como en 0x7619
	ret c			;7622   ; sale de le_da_un_arma si hay acarreo: acarreo si las dos fichas se cortan
le_da_un_arma_2:
	ld de,00018h		;7623   ; 24: para sumarlo
	add iy,de		;7626   ; IY, 24 mas: a lo que sigue
	djnz le_da_un_arma_1		;7628   ; repite desde 0x760C, 4 vueltas: en uso
	or a			;762a   ; sin acarreo; Z si A es cero
	ret			;762b   ; fin de le_da_un_arma
se_tocan:		; Acarreo si las dos fichas se cortan
	push bc			;762c   ; guarda BC mientras llama a medidas_de_la_ficha
	call medidas_de_la_ficha		;762d   ; ancho y alto para chocar
	pop bc			;7630   ; BC otra vez: ancho del que se mira
	push bc			;7631   ; guarda BC mientras llama a se_tocan_en_x
	ld c,b			;7632
	ld a,(091adh)		;7633   ; ancho del que se mira
	call se_tocan_en_x		;7636   ; acarreo si los dos anchos se cortan
	pop bc			;7639   ; BC otra vez: alto del que se mira
	ret nc			;763a   ; sale de se_tocan si no hay acarreo: acarreo si los dos anchos se cortan
	ld a,(091ach)		;763b   ; alto del que se mira
	jp se_tocan_en_y		;763e   ; acarreo si los dos altos se cortan
vida_del_volador:		; Hace falta el arma 2
	ld b,002h		;7641
	jr vida_del_jefe_1		;7643   ; adelante, a 0x7647: acarreo si la ficha IX lo toca
vida_del_jefe:		; Hace falta el arma 1
	ld b,001h		;7645
vida_del_jefe_1:
	push bc			;7647   ; guarda BC mientras llama a toca_al_heroe y le_da_un_arma
	call toca_al_heroe		;7648   ; acarreo si la ficha IX lo toca
	jr c,vida_del_jefe_2		;764b   ; si: adelante, a 0x7671
	call le_da_un_arma		;764d   ; acarreo si una de las cuatro toca a IX
	pop bc			;7650   ; BC otra vez: postura
	ret nc			;7651   ; sale de vida_del_jefe si no hay acarreo: acarreo si una de las cuatro toca a IX
	ld a,(iy+004h)		;7652   ; postura
	srl a		;7655   ; entre 2: postura
	cp b			;7657   ; postura, contra B
	ret nz			;7658   ; sale de vida_del_jefe si no es igual
	call el_arma_ha_dado		;7659   ; se deshace, con su ruido
	call uno_menos_de_la_tanda		;765c   ; descuenta uno de los que salen seguidos
	ret z			;765f   ; sale de vida_del_jefe si uno_menos_de_la_tanda vuelve con Z
	ld hl,00000h		;7660
	ld (0972fh),hl		;7663   ; guarda tope por la izquierda: ya no se vuelve atras
	ld (ix+011h),a		;7666   ; guarda lo que suelta y cuantos quedan
	ld c,00ah		;7669   ; centenas: 0x0A
	call suma_puntos		;766b   ; C centenas
	jp se_hace_humo		;766e   ; con el ruido de la explosion
vida_del_jefe_2:
	pop bc			;7671   ; saca BC, que se guardo antes de llegar aqui
	ld c,004h		;7672   ; cuanta: 4
	jp quita_energia		;7674   ; C
vida_de_la_planta:		; Hiere, y muere con unas cuantas
	call toca_al_heroe		;7677   ; acarreo si la ficha IX lo toca
	ld c,002h		;767a
	jp c,quita_energia		;767c   ; si: C
	call le_da_un_arma		;767f   ; acarreo si una de las cuatro toca a IX
	ret nc			;7682   ; sale de vida_de_la_planta si le_da_un_arma vuelve con NC
	call el_arma_ha_dado		;7683   ; se deshace, con su ruido
	dec (ix+006h)		;7686   ; los golpes que aguanta, o cuantos tiene fuera, uno menos
	ret nz			;7689   ; sale de vida_de_la_planta si no es cero: se deshace, con su ruido
	ld c,002h		;768a   ; centenas: 2
	call suma_puntos		;768c   ; C centenas
	jp se_hace_humo		;768f   ; con el ruido de la explosion
vida_de_la_planta_1:
	call toca_al_heroe		;7692   ; acarreo si la ficha IX lo toca
	ld c,001h		;7695
	jp c,quita_energia		;7697   ; si: C
vida_de_la_planta_2:
	call muere_a_golpes		;769a   ; la cuenta, una vuelta menos
	ret nz			;769d   ; sale de vida_de_la_planta si muere_a_golpes vuelve con NZ
	jp uno_menos_del_pozo		;769e   ; descuenta en quien lo solto
vida_de_la_planta_3:
	call toca_al_heroe		;76a1   ; acarreo si la ficha IX lo toca
	jr nc,vida_de_la_planta_2		;76a4   ; no: atras, a 0x769A
	ld c,004h		;76a6   ; cuanta: 4
	call quita_energia		;76a8   ; C
	bit 6,(iy+001h)		;76ab   ; pisa suelo?
	ret z			;76af   ; no: sale de vida_de_la_planta
	call lo_empuja		;76b0   ; hacia el lado contrario
	call da_la_vuelta		;76b3   ; mira hacia el otro lado
	push iy		;76b6   ; IY pasa a IX
	pop ix		;76b8   ; y ya esta en IX
	res 3,(ix+001h)		;76ba   ; quita la marca: ya ha empezado
	ld (ix+002h),004h		;76be   ; estado: 4
mira_a_que_lado:		; Del heroe esta
	jp heroe_golpeado		;76c2   ; sale despedido
vida_de_lo_que_tira:		; Se deshace al dar
	call toca_al_heroe		;76c5   ; acarreo si la ficha IX lo toca
	jr nc,muere_a_golpes		;76c8   ; no: uno menos
	call chispa		;76ca   ; deja de ser lo que era
	ld c,004h		;76cd   ; cuanta: 4
	jp quita_energia		;76cf   ; C
vida_del_que_anda:		; Hiere poco, y muere con unas cuantas
	call toca_al_heroe		;76d2   ; acarreo si la ficha IX lo toca
	ld c,001h		;76d5
	jp c,quita_energia		;76d7   ; si: C
muere_a_golpes:		; Uno menos
	call le_da_un_arma		;76da   ; acarreo si una de las cuatro toca a IX
	ret nc			;76dd   ; sale de muere_a_golpes si le_da_un_arma vuelve con NC
	call el_arma_ha_dado		;76de   ; se deshace, con su ruido
	dec (ix+006h)		;76e1   ; los golpes que aguanta, o cuantos tiene fuera, uno menos
	ret nz			;76e4   ; sale de muere_a_golpes si no es cero: se deshace, con su ruido
	ld c,002h		;76e5   ; centenas: 2
	call suma_puntos		;76e7   ; C centenas
	call humo_que_sube		;76ea   ; con dos trozos
	xor a			;76ed   ; A a cero y Z
	ret			;76ee   ; sale con A a cero y Z de muere_a_golpes
cosa_mala_o_explosion:		; El reloj de arena revienta a todos; si ya se ha vuelto frasco, hiere
	call toca_al_heroe		;76ef   ; acarreo si la ficha IX lo toca
	ret nc			;76f2   ; sale de cosa_mala_o_explosion si toca_al_heroe vuelve con NC
	ld c,008h		;76f3
	ld a,(ix+004h)		;76f5   ; postura
	or a			;76f8   ; postura: es cero?
	jp nz,quita_energia		;76f9   ; no: C
	ld c,001h		;76fc   ; centenas: 1
	call suma_puntos		;76fe   ; C centenas
	ld hl,09166h		;7701   ; el reloj de arena
	call pon_efecto_libre		;7704   ; en el primer canal callado
	jp revienta_todo		;7707   ; el reloj de arena
coge_el_objeto:		; Uno mas de los seis
	call toca_al_heroe		;770a   ; acarreo si la ficha IX lo toca
	ret nc			;770d   ; sale de coge_el_objeto si toca_al_heroe vuelve con NC
	set 2,(ix+000h)		;770e   ; pone la marca: hay que quitarla
	ld c,0f8h		;7712   ; cuanta: 0xF8
	call quita_energia		;7714   ; C
	ld c,001h		;7717   ; centenas: 1
	call suma_puntos		;7719   ; C centenas
	call suena_a_coger		;771c   ; suena en dos voces
	jp pinta_el_objeto		;771f   ; uno mas de los seis
coge_la_cosa:		; Energia y puntos; si ya se ha vuelto frasco, los quita
	call toca_al_heroe		;7722   ; acarreo si la ficha IX lo toca
	ret nc			;7725   ; sale de coge_la_cosa si toca_al_heroe vuelve con NC
	set 2,(ix+000h)		;7726   ; pone la marca: hay que quitarla
	ld b,084h		;772a
	ld c,008h		;772c
	ld a,(ix+004h)		;772e   ; postura
	or a			;7731   ; postura: es cero?
	jr nz,coge_la_cosa_1		;7732   ; no: adelante, a 0x773B: C
	call suena_a_coger		;7734   ; suena en dos voces
	ld c,0f4h		;7737   ; cuanta: 0xF4
	ld b,002h		;7739
coge_la_cosa_1:
	push bc			;773b   ; guarda BC mientras llama a quita_energia
	call quita_energia		;773c   ; C
	pop bc			;773f   ; BC otra vez, como en 0x773B
	ld c,b			;7740   ; centenas para suma_puntos
	jp suma_puntos		;7741   ; C centenas
suena_a_coger:		; Suena en dos voces
	ld hl,0911ah		;7744   ; al coger algo
	call pon_efecto_libre		;7747   ; en el primer canal callado
	ld hl,09126h		;774a   ; al coger algo, la otra voz
	jp pon_efecto_libre		;774d   ; en el primer canal callado
suena_a_coger_1:
	ld c,004h		;7750
suena_a_coger_2:
	push bc			;7752   ; guarda BC mientras llama a toca_al_heroe
	call toca_al_heroe		;7753   ; acarreo si la ficha IX lo toca
	pop bc			;7756   ; BC otra vez: deja de ser lo que era
	ret nc			;7757   ; sale de suena_a_coger si no hay acarreo: acarreo si la ficha IX lo toca
	call chispa		;7758   ; deja de ser lo que era
	jr quita_energia		;775b   ; C
quita_energia:		; C; si se acaba, muere
	ld a,(09731h)		;775d   ; la energia
	sub c			;7760   ; la energia - cuanta: 4
	bit 7,a		;7761   ; bit 7 de la energia - cuanta: 4?
	jp nz,muere_el_heroe		;7763   ; si: todo se para
	bit 7,c		;7766   ; bit 7 de cuanta: 4?
	jr z,quita_energia_1		;7768   ; no: adelante, a 0x7776: la energia
	cp 030h		;776a   ; la energia - cuanta: 4: 0x30?
	jr c,quita_energia_1		;776c   ; si: adelante, a 0x7776: la energia
	ld a,030h		;776e   ; 0x30, para la energia
	ld (09731h),a		;7770   ; guarda la energia
	jp pinta_la_energia		;7773   ; la raya, de derecha a izquierda
quita_energia_1:
	ld (09731h),a		;7776   ; guarda la energia
	ld hl,0910ch		;7779   ; al dar, o al recibir
	call pon_efecto_libre		;777c   ; en el primer canal callado
	jp pinta_la_energia		;777f   ; la raya, de derecha a izquierda
suma_puntos:		; C centenas; con el bit 7, las resta
	ld hl,(09734h)		;7782   ; los puntos
	ld b,000h		;7785   ; B a cero: solo cuenta C
	bit 7,c		;7787   ; bit 7 de centenas?
	jr nz,suma_puntos_1		;7789   ; si: adelante, a 0x778E
	add hl,bc			;778b   ; los puntos + BC
	jr suma_puntos_2		;778c   ; adelante, a 0x7798: los puntos
suma_puntos_1:
	res 7,c		;778e   ; quita el bit 7 de centenas
	or a			;7790   ; sin acarreo, para restar bien
	sbc hl,bc		;7791   ; los puntos - BC
	jr nc,suma_puntos_2		;7793   ; no: adelante, a 0x7798: los puntos
	ld hl,00000h		;7795
suma_puntos_2:
	ld (09734h),hl		;7798   ; guarda los puntos
	ld de,(09736h)		;779b   ; el record
	or a			;779f   ; sin acarreo, para restar bien
	sbc hl,de		;77a0   ; HL - el record
	jp c,pinta_los_puntos		;77a2   ; si: los puntos y el record
	ld hl,(09734h)		;77a5   ; los puntos
record_nuevo:		; Y se pinta
	ld (09736h),hl		;77a8   ; guarda el record
	jp pinta_los_puntos		;77ab   ; los puntos y el record
el_heroe:		; Mira en que zona esta; si se cae, muere
	ld de,(0955dh)		;77ae   ; la Y del heroe
	bit 7,d		;77b2   ; bit 7 de la Y del heroe, byte alto?
	jp nz,mira_la_zona		;77b4   ; si: si el heroe cambia, entran otros
	ld hl,000a8h		;77b7
	sbc hl,de		;77ba   ; HL - la Y del heroe
	jp nc,mira_la_zona		;77bc   ; no: si el heroe cambia, entran otros
	ld hl,00068h		;77bf
	ld (0955dh),hl		;77c2   ; guarda la Y del heroe
el_heroe_2:		; Mira en que zona esta
	jp muere_el_heroe		;77c5   ; todo se para
heroe_en_pie:		; Disparo, salto, agacharse, andar
	ld a,(091a3h)		;77c8   ; las teclas de ahora
	or a			;77cb   ; las teclas de ahora: es cero?
	jr z,heroe_quieto		;77cc   ; si: se queda quieto, y cae si no hay suelo
	bit 4,a		;77ce   ; disparo?
	jp nz,dispara_de_pie		;77d0   ; si: tira el arma
	bit 1,a		;77d3   ; abajo?
	jp nz,heroe_agachado		;77d5   ; si: agachado, y puede disparar
	bit 0,a		;77d8   ; arriba?
	jp nz,heroe_salta		;77da   ; si: coge impulso y sube
	bit 3,a		;77dd   ; derecha?
	jp nz,anda_a_la_derecha		;77df   ; si: mira hacia alli
	bit 2,a		;77e2   ; izquierda?
	jp nz,anda_a_la_izquierda		;77e4   ; si: mira hacia alli
heroe_quieto:		; Se queda quieto, y cae si no hay suelo
	xor a			;77e7   ; A a cero, para lo que avanza al saltar: 0 parado, 3 andando
	ld (0972ch),a		;77e8   ; guarda lo que avanza al saltar: 0 parado, 3 andando
	bit 6,(ix+001h)		;77eb   ; pisa suelo?
	jp z,heroe_cae		;77ef   ; no: hasta el suelo
	ld c,001h		;77f2   ; 1, para postura
	bit 2,(ix+001h)		;77f4   ; mira a la izquierda?
	jr z,heroe_quieto_1		;77f8   ; no: adelante, a 0x77FC: postura
	ld c,005h		;77fa   ; 5, para postura
heroe_quieto_1:
	ld (ix+004h),c		;77fc   ; guarda postura
	jp mira_losetas		;77ff   ; con que ha topado, en los bits altos de +1
anda_a_la_derecha:		; Mira hacia alli
	res 2,(ix+001h)		;7802   ; quita la marca: mira a la izquierda
	jr anda		;7806   ; hasta el borde, con sus pasos
anda_a_la_izquierda:		; Mira hacia alli
	set 2,(ix+001h)		;7808   ; pone la marca: mira a la izquierda
	jr anda		;780c   ; hasta el borde, con sus pasos
anda:		; Hasta el borde, con sus pasos
	ld a,004h		;780e   ; 4, para lo que avanza al saltar: 0 parado, 3 andando
	ld (0972ch),a		;7810   ; guarda lo que avanza al saltar: 0 parado, 3 andando
	ld iy,048feh		;7813   ; cuanto dura cada postura, y de cual a cual, mirando a cada lado
	call anda_hasta_el_borde		;7817   ; Y cae si se acaba el suelo
	bit 0,(ix+004h)		;781a   ; mira el bit 0: postura
	ret z			;781e   ; sale de anda si es cero: Y cae si se acaba el suelo
	ld hl,090cdh		;781f   ; un paso del heroe
	jp pon_efecto_libre		;7822   ; en el primer canal callado
dispara_de_pie:		; Tira el arma
	ld iy,04919h		;7825   ; cuanto dura cada postura, y de cual a cual, mirando a cada lado
tira_el_arma:		; Si queda hueco para otra
	push iy		;7829   ; guarda IY mientras llama a pon_el_arma
	call pon_el_arma		;782b   ; de la clase que tenga
	pop iy		;782e   ; IY otra vez: solo la postura
	ret c			;7830   ; sale de tira_el_arma si hay acarreo: de la clase que tenga
	call anima_quieto		;7831   ; solo la postura
	or a			;7834   ; sin acarreo; Z si A es cero
	ret			;7835   ; fin de tira_el_arma
pon_el_arma:		; De la clase que tenga
	ld a,(0972eh)		;7836   ; el arma del heroe
	or a			;7839   ; el arma del heroe: es cero?
	jr z,pon_el_arma_2		;783a   ; si: adelante, a 0x786F
	ld hl,04923h		;783c   ; lo que suelta
	bit 2,(ix+001h)		;783f   ; mira a la izquierda?
	jr z,pon_el_arma_1		;7843   ; no: adelante, a 0x7848: las fichas de las armas que vuelan
	ld hl,04929h		;7845   ; lo que suelta
pon_el_arma_1:
	ld b,004h		;7848   ; cuantas fichas hay: 4
	ld iy,0968eh		;784a   ; las fichas de las armas que vuelan
	call suelta_algo		;784e   ; crea una ficha en un hueco de los que hay desde IY
	ret c			;7851   ; sale de pon_el_arma si suelta_algo vuelve con C
	ld a,(ix+001h)		;7852   ; marcas de lado
	ld (iy+001h),a		;7855   ; guarda marcas de lado
	set 1,(iy+000h)		;7858   ; pone la marca: no se guarda al salir
	ld (09563h),iy		;785c   ; guarda el arma que acaba de salir
	ld a,(0972eh)		;7860   ; el arma del heroe
	dec a			;7863   ; el arma del heroe - 1
	ld (iy+002h),a		;7864   ; guarda estado
	ld hl,090deh		;7867   ; al lanzar el arma
	call pon_efecto_libre		;786a   ; en el primer canal callado
	or a			;786d   ; sin acarreo; Z si A es cero
	ret			;786e   ; fin de pon_el_arma
pon_el_arma_2:
	scf			;786f   ; acarreo: pon_el_arma dice que no
	ret			;7870   ; sale con acarreo de pon_el_arma
heroe_agachado:		; Agachado, y puede disparar
	ld (ix+002h),001h		;7871   ; estado: 1
	ld iy,04909h		;7875   ; cuanto dura cada postura, y de cual a cual, mirando a cada lado
	call anima_quieto		;7879   ; solo la postura
	call gira		;787c   ; segun el mando
	bit 4,a		;787f   ; bit 4 de las teclas?
	jr nz,heroe_agachado_1		;7881   ; si: adelante, a 0x788B: cuanto dura cada postura
	bit 1,a		;7883   ; bit 1 de las teclas?
	ret nz			;7885   ; sale de heroe_agachado si no es cero
	ld (ix+002h),000h		;7886   ; estado, a cero
	ret			;788a   ; fin de heroe_agachado
heroe_agachado_1:
	ld iy,0491eh		;788b   ; cuanto dura cada postura, y de cual a cual, mirando a cada lado
	call tira_el_arma		;788f   ; si queda hueco para otra
	ret c			;7892   ; sale de heroe_agachado si tira_el_arma vuelve con C
	ld iy,(09563h)		;7893   ; el arma que acaba de salir
	ld (iy+00ch),000h		;7897   ; velocidad en Y, a cero
	ld (iy+016h),0ffh		;789b   ; la cadena de la que cuelga: 0xFF
	ld l,(iy+007h)		;789f   ; Y
	ld h,(iy+008h)		;78a2   ; Y, byte alto
	ld de,00008h		;78a5   ; 8: para sumarlo
	add hl,de			;78a8   ; HL + 8: para sumarlo
	ld (iy+007h),l		;78a9   ; guarda Y
	ld (iy+008h),h		;78ac   ; guarda Y, byte alto
	ret			;78af   ; fin de heroe_agachado
gira:		; Segun el mando
	ld a,(091a3h)		;78b0   ; las teclas de ahora
	bit 3,a		;78b3   ; derecha?
	jr z,gira_1		;78b5   ; no: adelante, a 0x78BC: pone la marca: mira a la izquierda
	res 2,(ix+001h)		;78b7   ; quita la marca: mira a la izquierda
	ret			;78bb   ; fin de gira
gira_1:
	bit 2,a		;78bc   ; izquierda?
	ret z			;78be   ; sale de gira si es cero
	set 2,(ix+001h)		;78bf   ; pone la marca: mira a la izquierda
	ret			;78c3   ; fin de gira
heroe_salta:		; Coge impulso y sube
	ld iy,04909h		;78c4   ; cuanto dura cada postura, y de cual a cual, mirando a cada lado
	bit 7,(ix+016h)		;78c8   ; mira el bit 7: la cadena de la que cuelga
	jr nz,heroe_salta_1		;78cc   ; no: adelante, a 0x78DA: las posturas del salto y lo que avanza
	ld (ix+002h),002h		;78ce   ; estado: 2
	call anima_quieto		;78d2   ; solo la postura
	set 7,(ix+016h)		;78d5   ; pone el bit 7: la cadena de la que cuelga
	ret			;78d9   ; fin de heroe_salta
heroe_salta_1:
	ld iy,0490eh		;78da   ; las posturas del salto y lo que avanza
	ld (iy+00ah),010h		;78de   ; X, byte alto: 0x10
	ld a,(0972ch)		;78e2   ; lo que avanza al saltar: 0 parado, 3 andando
	or a			;78e5   ; lo que avanza al saltar: 0 parado, 3 andando: es cero?
	jr nz,heroe_salta_2		;78e6   ; no: adelante, a 0x78EC: sube por su curva y cae al suelo
	ld (iy+00ah),000h		;78e8   ; X, byte alto, a cero
heroe_salta_2:
	ld c,004h		;78ec   ; lo que dura la subida: 4
	call salta_con_curva		;78ee   ; sube por su curva y cae al suelo
	jr nc,dispara_en_el_aire		;78f1   ; no: lo mismo que de pie
	res 7,(ix+016h)		;78f3   ; quita el bit 7: la cadena de la que cuelga
heroe_salta_3:
	ld a,(0490ah)		;78f7   ; lo que sube el heroe
	bit 2,(ix+001h)		;78fa   ; mira a la izquierda?
	jr z,heroe_salta_4		;78fe   ; no: adelante, a 0x7903: postura
	ld a,(0490ch)		;7900   ; lo que sube el heroe corriendo
heroe_salta_4:
	ld (ix+004h),a		;7903   ; guarda postura
	ld (ix+002h),000h		;7906   ; estado, a cero
	ret			;790a   ; fin de heroe_salta
dispara_en_el_aire:		; Lo mismo que de pie
	ld a,(091a3h)		;790b   ; las teclas de ahora
	bit 4,a		;790e   ; disparo?
	jp nz,dispara_de_pie		;7910   ; si: tira el arma
	ret			;7913   ; fin de dispara_en_el_aire
heroe_cae:		; Hasta el suelo
	ld (ix+002h),003h		;7914   ; estado: 3
	ld iy,048feh		;7918   ; cuanto dura cada postura, y de cual a cual, mirando a cada lado
	call anda_hasta_el_borde		;791c   ; Y cae si se acaba el suelo
	bit 6,(ix+001h)		;791f   ; pisa suelo?
	jr nz,heroe_salta_3		;7923   ; si: atras, a 0x78F7: lo que sube el heroe
	ret			;7925   ; fin de heroe_cae
heroe_golpeado:		; Sale despedido
	ld iy,0490eh		;7926   ; las posturas del salto y lo que avanza
	ld c,002h		;792a   ; lo que dura la subida: 2
	call salta_con_curva		;792c   ; sube por su curva y cae al suelo
	ret nc			;792f   ; sale de heroe_golpeado si salta_con_curva vuelve con NC
	ld a,010h		;7930   ; 0x10, para lo que dura el empujon de un golpe
	ld (04918h),a		;7932   ; lo que dura el empujon de un golpe
	ld (ix+002h),000h		;7935   ; estado, a cero
	ret			;7939   ; fin de heroe_golpeado
lo_empuja:		; Hacia el lado contrario
	ld a,(ix+001h)		;793a   ; marcas de lado
	xor (iy+001h)		;793d   ; X de la izquierda, byte alto
	bit 2,a		;7940   ; mira a la izquierda?
	ret z			;7942   ; sale de lo_empuja si es cero: X de la izquierda, byte alto
	ld a,0f0h		;7943   ; 0xF0, para lo que dura el empujon de un golpe
	ld (04918h),a		;7945   ; lo que dura el empujon de un golpe
	ret			;7948   ; fin de lo_empuja

; ----------------------------------------------------------------------
; DATOS cifras: Los dibujos del 0 al 9, ocho lineas cada uno
;   0x7949..0x7999  (80 bytes)
DATA_cifras:
	defb 03ch,066h,066h,066h,066h,066h,03ch,000h,018h,038h,018h,018h,018h,018h,03ch,000h	; 7949  <fffff<..8....<.
	defb 03ch,066h,006h,01ch,030h,060h,07eh,000h,03ch,066h,006h,00ch,006h,066h,03ch,000h	; 7959  <f..0`~.<f...f<.
	defb 066h,066h,066h,03eh,006h,006h,006h,000h,07eh,060h,07ch,006h,006h,066h,03ch,000h	; 7969  fff>....~`|..f<.
	defb 03ch,066h,060h,07ch,066h,066h,03ch,000h,03eh,066h,00ch,00ch,018h,018h,018h,000h	; 7979  <f`|ff<.>f......
	defb 03ch,066h,066h,03ch,066h,066h,03ch,000h,03ch,066h,066h,03eh,006h,066h,03ch,000h	; 7989  <ff<ff<.<ff>.f<.

; ----------------------------------------------------------------------
; DATOS letras: Cuatro dibujos: la S y la C de los puntos, y los dos del HI
;   del record
;   0x7999..0x79b9  (32 bytes)
DATA_letras:
	defb 07ch,0e6h,0e0h,07ch,00eh,0ceh,07ch,000h,07ch,0e6h,0c0h,0c0h,0c0h,0e6h,07ch,000h	; 7999  |..|..|.|.....|.
	defb 07bh,031h,031h,03fh,031h,031h,07bh,000h,0cch,080h,09eh,08ch,08ch,08ch,0deh,000h	; 79a9  {11?11{.........

; ----------------------------------------------------------------------
; DATOS obstaculos_79B9: Que lista toca, cada 1024 puntos del nivel
;   0x79b9..0x79c9  (16 bytes)
DATA_obstaculos_79B9:
	defb 0c9h,079h,0d2h,079h,0dbh,079h,0e2h,079h,0e3h,079h,0e4h,079h,0e5h,079h,0e6h,079h	; 79b9  .y.y.y.y.y.y.y.y

; ----------------------------------------------------------------------
; DATOS lista_79C9: Los obstaculos de ese trozo: 4
;   0x79c9..0x79d2  (9 bytes)
DATA_lista_79C9:
	defb 004h,0e7h,079h,0f9h,079h,002h,07ah,02fh,07ah	; 79c9  ..y.y.z/z

; ----------------------------------------------------------------------
; DATOS lista_79D2: Los obstaculos de ese trozo: 4
;   0x79d2..0x79db  (9 bytes)
DATA_lista_79D2:
	defb 004h,00bh,07ah,014h,07ah,02fh,07ah,038h,07ah	; 79d2  ..z.z/z8z

; ----------------------------------------------------------------------
; DATOS lista_79DB: Los obstaculos de ese trozo: 3
;   0x79db..0x79e2  (7 bytes)
DATA_lista_79DB:
	defb 003h,0f0h,079h,01dh,07ah,026h,07ah	; 79db

; ----------------------------------------------------------------------
; DATOS lista_79E2: Los obstaculos de ese trozo: 0
;   0x79e2..0x79e3  (1 bytes)
DATA_lista_79E2:
	defb 000h	; 79e2

; ----------------------------------------------------------------------
; DATOS lista_79E3: Los obstaculos de ese trozo: 0
;   0x79e3..0x79e4  (1 bytes)
DATA_lista_79E3:
	defb 000h	; 79e3

; ----------------------------------------------------------------------
; DATOS lista_79E4: Los obstaculos de ese trozo: 0
;   0x79e4..0x79e5  (1 bytes)
DATA_lista_79E4:
	defb 000h	; 79e4

; ----------------------------------------------------------------------
; DATOS lista_79E5: Los obstaculos de ese trozo: 0
;   0x79e5..0x79e6  (1 bytes)
DATA_lista_79E5:
	defb 000h	; 79e5

; ----------------------------------------------------------------------
; DATOS lista_79E6: Los obstaculos de ese trozo: 0
;   0x79e6..0x79e7  (1 bytes)
DATA_lista_79E6:
	defb 000h	; 79e6

; ----------------------------------------------------------------------
; DATOS obstaculo_79E7: X 0 a 16, Y 0 a 176, y por que lados no estorba
;   0x79e7..0x79f0  (9 bytes)
DATA_obstaculo_79E7:
	defb 000h,000h,010h,000h,000h,000h,0b0h,000h,000h	; 79e7  .........

; ----------------------------------------------------------------------
; DATOS obstaculo_79F0: X 5448 a 5464, Y 8 a 176, y por que lados no estorba
;   0x79f0..0x79f9  (9 bytes)
DATA_obstaculo_79F0:
	defb 048h,015h,058h,015h,008h,000h,0b0h,000h,000h	; 79f0  H.X......

; ----------------------------------------------------------------------
; DATOS obstaculo_79F9: X 0 a 1272, Y 144 a 176, y por que lados no estorba
;   0x79f9..0x7a02  (9 bytes)
DATA_obstaculo_79F9:
	defb 000h,000h,0f8h,004h,090h,000h,0b0h,000h,000h	; 79f9  .........

; ----------------------------------------------------------------------
; DATOS obstaculo_7A02: X 1408 a 1984, Y 144 a 176, y por que lados no estorba
;   0x7a02..0x7a0b  (9 bytes)
DATA_obstaculo_7A02:
	defb 080h,005h,0c0h,007h,090h,000h,0b0h,000h,000h	; 7a02  .........

; ----------------------------------------------------------------------
; DATOS obstaculo_7A0B: X 2320 a 3072, Y 144 a 176, y por que lados no estorba
;   0x7a0b..0x7a14  (9 bytes)
DATA_obstaculo_7A0B:
	defb 010h,009h,000h,00ch,090h,000h,0b0h,000h,000h	; 7a0b  .........

; ----------------------------------------------------------------------
; DATOS obstaculo_7A14: X 3264 a 3848, Y 144 a 176, y por que lados no estorba
;   0x7a14..0x7a1d  (9 bytes)
DATA_obstaculo_7A14:
	defb 0c0h,00ch,008h,00fh,090h,000h,0b0h,000h,000h	; 7a14  .........

; ----------------------------------------------------------------------
; DATOS obstaculo_7A1D: X 4320 a 4904, Y 144 a 176, y por que lados no estorba
;   0x7a1d..0x7a26  (9 bytes)
DATA_obstaculo_7A1D:
	defb 0e0h,010h,028h,013h,090h,000h,0b0h,000h,000h	; 7a1d  ..(......

; ----------------------------------------------------------------------
; DATOS obstaculo_7A26: X 5040 a 5480, Y 144 a 176, y por que lados no estorba
;   0x7a26..0x7a2f  (9 bytes)
DATA_obstaculo_7A26:
	defb 0b0h,013h,068h,015h,090h,000h,0b0h,000h,000h	; 7a26  ..h......

; ----------------------------------------------------------------------
; DATOS obstaculo_7A2F: X 1936 a 2208, Y 88 a 176, y por que lados no estorba
;   0x7a2f..0x7a38  (9 bytes)
DATA_obstaculo_7A2F:
	defb 090h,007h,0a0h,008h,058h,000h,0b0h,000h,000h	; 7a2f  ....X....

; ----------------------------------------------------------------------
; DATOS obstaculo_7A38: X 3792 a 4064, Y 88 a 176, y por que lados no estorba
;   0x7a38..0x7a41  (9 bytes)
DATA_obstaculo_7A38:
	defb 0d0h,00eh,0e0h,00fh,058h,000h,0b0h,000h,000h	; 7a38  ....X....

; ----------------------------------------------------------------------
; DATOS agarres_7A41: Que lista toca, cada 1024 puntos del nivel
;   0x7a41..0x7a43  (2 bytes)
DATA_agarres_7A41:
	defb 043h,07ah	; 7a41

; ----------------------------------------------------------------------
; DATOS lista_7A43: Los que no estorban de ese trozo: 0
;   0x7a43..0x7a44  (1 bytes)
DATA_lista_7A43:
	defb 000h	; 7a43

; ----------------------------------------------------------------------
; DATOS columna_donde_se_quiere_al_heroe: Columna donde se quiere al heroe
;   0x7a44..0x7a45  (1 bytes)
DATA_columna_donde_se_quiere_al_heroe:
	defb 050h	; 7a44

; ----------------------------------------------------------------------
; DATOS columna_donde_se_quiere_al_heroe_yendo: Columna donde se quiere al
;   heroe, yendo a la izquierda
;   0x7a45..0x7a46  (1 bytes)
DATA_columna_donde_se_quiere_al_heroe_yendo:
	defb 050h	; 7a45

; ----------------------------------------------------------------------
; DATOS fila_donde_se_quiere_al_heroe: Fila donde se quiere al heroe
;   0x7a46..0x7a47  (1 bytes)
DATA_fila_donde_se_quiere_al_heroe:
	defb 010h	; 7a46

; ----------------------------------------------------------------------
; DATOS fila_donde_se_quiere_al_heroe_yendo_ha: Fila donde se quiere al heroe,
;   yendo hacia arriba
;   0x7a47..0x7a48  (1 bytes)
DATA_fila_donde_se_quiere_al_heroe_yendo_ha:
	defb 050h	; 7a47

; ----------------------------------------------------------------------
; DATOS x_de_la_ventana: X de la ventana
;   0x7a48..0x7a4a  (2 bytes)
DATA_x_de_la_ventana:
	defb 000h,000h	; 7a48

; ----------------------------------------------------------------------
; DATOS y_de_la_ventana: Y de la ventana
;   0x7a4a..0x7a4c  (2 bytes)
DATA_y_de_la_ventana:
	defb 000h,000h	; 7a4a

; ----------------------------------------------------------------------
; DATOS a_quien_sigue_la_ventana: A quien sigue la ventana
;   0x7a4c..0x7a52  (6 bytes)
DATA_a_quien_sigue_la_ventana:
	defb 056h,095h,000h,000h,040h,000h	; 7a4c

; ----------------------------------------------------------------------
; DATOS tope_de_la_ventana_por_la_izquierda: Tope de la ventana por la
;   izquierda
;   0x7a52..0x7a54  (2 bytes)
DATA_tope_de_la_ventana_por_la_izquierda:
	defb 000h,000h	; 7a52

; ----------------------------------------------------------------------
; DATOS tope_de_la_ventana_por_arriba: Tope de la ventana por arriba
;   0x7a54..0x7a56  (2 bytes)
DATA_tope_de_la_ventana_por_arriba:
	defb 000h,000h	; 7a54

; ----------------------------------------------------------------------
; DATOS tope_de_la_ventana_por_la_derecha: Tope de la ventana por la derecha
;   0x7a56..0x7a58  (2 bytes)
DATA_tope_de_la_ventana_por_la_derecha:
	defb 058h,015h	; 7a56

; ----------------------------------------------------------------------
; DATOS tope_de_la_ventana_por_abajo: Tope de la ventana por abajo
;   0x7a58..0x7a5e  (6 bytes)
DATA_tope_de_la_ventana_por_abajo:
	defb 080h,001h,014h,000h,002h,000h	; 7a58

; ----------------------------------------------------------------------
; DATOS las_cuatro_capas_del_decorado: Las cuatro capas del decorado
;   0x7a5e..0x7a60  (2 bytes)
DATA_las_cuatro_capas_del_decorado:
	defb 0cah,04ah	; 7a5e

; ----------------------------------------------------------------------
; DATOS las_zonas_de_color: Las zonas de color
;   0x7a60..0x7a62  (2 bytes)
DATA_las_zonas_de_color:
	defb 000h,000h	; 7a60

; ----------------------------------------------------------------------
; DATOS los_obstaculos_de_cada_pantalla: Los obstaculos de cada pantalla
;   0x7a62..0x7a64  (2 bytes)
DATA_los_obstaculos_de_cada_pantalla:
	defb 0b9h,079h	; 7a62

; ----------------------------------------------------------------------
; DATOS lo_que_no_son_obstaculos_de_cada_panta: Lo que no son obstaculos, de
;   cada pantalla
;   0x7a64..0x7a68  (4 bytes)
DATA_lo_que_no_son_obstaculos_de_cada_panta:
	defb 041h,07ah,000h,000h	; 7a64

; ----------------------------------------------------------------------
; DATOS la_lista_de_fichas_que_se_esta_poniend: La lista de fichas que se esta
;   poniendo
;   0x7a68..0x7a6a  (2 bytes)
DATA_la_lista_de_fichas_que_se_esta_poniend:
	defb 0efh,047h	; 7a68

; ----------------------------------------------------------------------
; DATOS la_lista_de_las_que_esperan: La lista de las que esperan
;   0x7a6a..0x7a6c  (2 bytes)
DATA_la_lista_de_las_que_esperan:
	defb 08bh,092h	; 7a6a

; ----------------------------------------------------------------------
; DATOS columna_de_la_ventana_en_la_pantalla: Columna de la ventana en la
;   pantalla
;   0x7a6c..0x7a6e  (2 bytes)
DATA_columna_de_la_ventana_en_la_pantalla:
	defb 000h,000h	; 7a6c

; ----------------------------------------------------------------------
; DATOS linea_de_la_ventana_en_la_pantalla: Linea de la ventana en la pantalla
;   0x7a6e..0x7a70  (2 bytes)
DATA_linea_de_la_ventana_en_la_pantalla:
	defb 000h,000h	; 7a6e

; ----------------------------------------------------------------------
; DATOS ancho_de_la_ventana_en_puntos: Ancho de la ventana, en puntos
;   0x7a70..0x7a72  (2 bytes)
DATA_ancho_de_la_ventana_en_puntos:
	defb 000h,001h	; 7a70

; ----------------------------------------------------------------------
; DATOS alto_de_la_ventana_en_puntos: Alto de la ventana, en puntos
;   0x7a72..0x7a74  (2 bytes)
DATA_alto_de_la_ventana_en_puntos:
	defb 090h,000h	; 7a72

; ======================================================================
; CODIGO 0x7a74..0x81bd  (1865 bytes)
; ======================================================================


una_imagen:		; Mueve a todos, el decorado, y a la pantalla
	call mueve_a_todos		;7a74   ; recorre las fichas y llama a la rutina de cada una
	call mueve_el_agua		;7a77   ; le da la vuelta al dibujo que diga la lista
	call mueve_la_ventana		;7a7a   ; detras del heroe
	call mira_la_lista		;7a7d   ; saca a los del nivel que entran en la ventana
	call pinta_el_letrero		;7a80   ; puntos y record, arriba
	jp vuelca_en_la_vram		;7a83   ; el cuadro a la pantalla, fila a fila
mueve_la_ventana:		; Detras del heroe
	ld iy,07a43h		;7a86   ; marcas de la ventana
	ld ix,(07a4ch)		;7a8a   ; a quien sigue la ventana
	call sitio_de_la_figura		;7a8e   ; su X y su Y
	call ventana_a_lo_ancho		;7a91   ; con sus dos topes
	call ventana_a_lo_alto		;7a94   ; con sus dos topes
	call no_vuelve_atras		;7a97   ; tope del jefe
	call pinta_la_escena		;7a9a   ; las dos capas, y las fichas en medio
	xor a			;7a9d   ; A a cero, para un byte que se borra y no mira nadie
	ld (091f2h),a		;7a9e   ; guarda un byte que se borra y no mira nadie
	ret			;7aa1   ; fin de mueve_la_ventana
no_vuelve_atras:		; Tope del jefe: el heroe no puede retroceder
	ld de,(0972fh)		;7aa2   ; tope por la izquierda: ya no se vuelve atras
	ld a,e			;7aa6   ; DE es cero? (tope por la izquierda)
	or d			;7aa7   ; cero si los dos bytes de DE lo son
	ret z			;7aa8   ; sale de no_vuelve_atras si es cero
	ld hl,(091d9h)		;7aa9   ; la X de lo que se pinta
	sbc hl,de		;7aac   ; la X de lo que se pinta - tope por la izquierda
	ret c			;7aae   ; sale de no_vuelve_atras si hay acarreo: la X de lo que se pinta
	ld (ix+009h),e		;7aaf   ; guarda X
	ld (ix+00ah),d		;7ab2   ; guarda X, byte alto
	ret			;7ab5   ; fin de no_vuelve_atras
ventana_a_lo_ancho:		; Con sus dos topes
	ld a,(07a43h)		;7ab6   ; marcas de la ventana
	and 080h		;7ab9   ; marcas de la ventana: solo los bits de 0x80
	jr nz,no_vuelve_atras		;7abb   ; no: tope del jefe
	ld de,(07a48h)		;7abd   ; X de la ventana
	ld hl,(091d9h)		;7ac1   ; la X de lo que se pinta
	sbc hl,de		;7ac4   ; la X de lo que se pinta - X de la ventana
	jp m,ventana_a_lo_ancho_2		;7ac6   ; la diferencia es negativa: quien se sigue va por el otro lado
	ld bc,(07a44h)		;7ac9   ; columna donde se quiere al heroe
	ld b,000h		;7acd
	push hl			;7acf   ; guarda HL, que saldra en BC
	sbc hl,bc		;7ad0   ; la X de lo que se pinta - BC
	pop bc			;7ad2   ; BC, con lo que habia en HL
	ret z			;7ad3   ; sale de ventana_a_lo_ancho si es cero
	jr c,ventana_a_lo_ancho_2		;7ad4   ; si: adelante, a 0x7B00: quita el bit 4: marcas de la ventana
	ld l,c			;7ad6
	ld h,b			;7ad7
	res 5,(iy+000h)		;7ad8   ; quita el bit 5: marcas de la ventana
	ld bc,(07a45h)		;7adc   ; columna donde se quiere al heroe, yendo a la izquierda
	ld b,000h		;7ae0
	sbc hl,bc		;7ae2   ; HL - BC
	ret c			;7ae4   ; sale de ventana_a_lo_ancho si hay acarreo
	add hl,de			;7ae5   ; HL + X de la ventana
	ex de,hl			;7ae6   ; HL pasa a DE, y al reves
	ld hl,(07a56h)		;7ae7   ; tope de la ventana por la derecha
	ld bc,(07a70h)		;7aea   ; ancho de la ventana, en puntos
	sbc hl,bc		;7aee   ; tope de la ventana por la derecha - ancho de la ventana, en puntos
	push hl			;7af0   ; guarda HL: hace falta para otra cosa (pone el bit 5: marcas de la ventana)
	sbc hl,de		;7af1   ; tope de la ventana por la derecha - X de la ventana
	pop hl			;7af3   ; HL otra vez: pone el bit 5: marcas de la ventana
	jr nc,ventana_a_lo_ancho_1		;7af4   ; no: adelante, a 0x7AFB: X de la ventana
	ex de,hl			;7af6   ; HL pasa a DE, y al reves
	set 5,(iy+000h)		;7af7   ; pone el bit 5: marcas de la ventana
ventana_a_lo_ancho_1:
	ld (07a48h),de		;7afb   ; guarda X de la ventana
	ret			;7aff   ; fin de ventana_a_lo_ancho
ventana_a_lo_ancho_2:
	res 4,(iy+000h)		;7b00   ; quita el bit 4: marcas de la ventana
	add hl,de			;7b04   ; la X de lo que se pinta + X de la ventana
	ex de,hl			;7b05   ; HL pasa a DE: quita el bit 4: marcas de la ventana
	ld hl,(07a52h)		;7b06   ; tope de la ventana por la izquierda
	or a			;7b09   ; sin acarreo, para restar bien
	sbc hl,de		;7b0a   ; tope de la ventana por la izquierda - la X de lo que se pinta
	jp m,ventana_a_lo_ancho_3		;7b0c   ; la diferencia es negativa: quien se sigue va por el otro lado
	ld de,(07a52h)		;7b0f   ; tope de la ventana por la izquierda
	set 4,(iy+000h)		;7b13   ; pone el bit 4: marcas de la ventana
ventana_a_lo_ancho_3:
	ld (07a48h),de		;7b17   ; guarda X de la ventana
	ret			;7b1b   ; fin de ventana_a_lo_ancho
ventana_a_lo_alto:		; Con sus dos topes
	ld a,(07a43h)		;7b1c   ; marcas de la ventana
	and 040h		;7b1f   ; marcas de la ventana: solo los bits de 0x40
	ret nz			;7b21   ; sale de ventana_a_lo_alto si no es cero: marcas de la ventana
	ld de,(07a4ah)		;7b22   ; Y de la ventana
	ld hl,(091dbh)		;7b26   ; la Y de lo que se pinta
	sbc hl,de		;7b29   ; la Y de lo que se pinta - Y de la ventana
	jp m,ventana_a_lo_alto_2		;7b2b   ; la diferencia es negativa: quien se sigue va por el otro lado
	ld bc,(07a46h)		;7b2e   ; fila donde se quiere al heroe
	ld b,000h		;7b32
	push hl			;7b34   ; guarda HL, que saldra en BC
	sbc hl,bc		;7b35   ; la Y de lo que se pinta - BC
	pop bc			;7b37   ; BC, con lo que habia en HL
	ret z			;7b38   ; sale de ventana_a_lo_alto si es cero
	jr c,ventana_a_lo_alto_2		;7b39   ; si: adelante, a 0x7B65: quita el bit 3: marcas de la ventana
	ld l,c			;7b3b
	ld h,b			;7b3c
	res 2,(iy+000h)		;7b3d   ; quita el bit 2: marcas de la ventana
	ld bc,(07a47h)		;7b41   ; fila donde se quiere al heroe, yendo hacia arriba
	ld b,000h		;7b45
	sbc hl,bc		;7b47   ; HL - BC
	ret c			;7b49   ; sale de ventana_a_lo_alto si hay acarreo
	add hl,de			;7b4a   ; HL + Y de la ventana
	ex de,hl			;7b4b   ; HL pasa a DE, y al reves
	ld hl,(07a58h)		;7b4c   ; tope de la ventana por abajo
	ld bc,(07a72h)		;7b4f   ; alto de la ventana, en puntos
	sbc hl,bc		;7b53   ; tope de la ventana por abajo - alto de la ventana, en puntos
	push hl			;7b55   ; guarda HL: hace falta para otra cosa (pone el bit 2: marcas de la ventana)
	sbc hl,de		;7b56   ; tope de la ventana por abajo - Y de la ventana
	pop hl			;7b58   ; HL otra vez: pone el bit 2: marcas de la ventana
	jr nc,ventana_a_lo_alto_1		;7b59   ; no: adelante, a 0x7B60: Y de la ventana
	ex de,hl			;7b5b   ; HL pasa a DE, y al reves
	set 2,(iy+000h)		;7b5c   ; pone el bit 2: marcas de la ventana
ventana_a_lo_alto_1:
	ld (07a4ah),de		;7b60   ; guarda Y de la ventana
	ret			;7b64   ; fin de ventana_a_lo_alto
ventana_a_lo_alto_2:
	res 3,(iy+000h)		;7b65   ; quita el bit 3: marcas de la ventana
	add hl,de			;7b69   ; la Y de lo que se pinta + Y de la ventana
	ex de,hl			;7b6a   ; HL pasa a DE: quita el bit 3: marcas de la ventana
	ld hl,(07a54h)		;7b6b   ; tope de la ventana por arriba
	or a			;7b6e   ; marcas de la ventana: es cero?
	push hl			;7b6f   ; guarda HL: hace falta para otra cosa (la diferencia es negativa)
	sbc hl,de		;7b70   ; tope de la ventana por arriba - la Y de lo que se pinta
	pop hl			;7b72   ; HL otra vez: la diferencia es negativa
	jp m,ventana_a_lo_alto_3		;7b73   ; la diferencia es negativa: quien se sigue va por el otro lado
	ld de,(07a54h)		;7b76   ; tope de la ventana por arriba
	set 3,(iy+000h)		;7b7a   ; pone el bit 3: marcas de la ventana
ventana_a_lo_alto_3:
	ld (07a4ah),de		;7b7e   ; guarda Y de la ventana
	ret			;7b82   ; fin de ventana_a_lo_alto
pinta_la_escena:		; Las dos capas, y las fichas en medio
	call borra_el_cuadro		;7b83   ; del color de la zona
	ld a,(09726h)		;7b86   ; la portada (0) o el juego (1)
	or a			;7b89   ; la portada (0) o el juego (1): es cero?
	jp z,pinta_las_fichas		;7b8a   ; si: de atras adelante
	xor a			;7b8d   ; A a cero, para si va sin mascara
	ld (091f3h),a		;7b8e   ; guarda si va sin mascara
	ld (091f4h),a		;7b91   ; guarda si va del reves
	call donde_mira_la_ventana		;7b94   ; la X y la Y de su esquina
	xor a			;7b97   ; A a cero, para la A del decorado, de la pantalla en que esta
	call pinta_capa		;7b98   ; la A del decorado, de la pantalla en que esta
	call pinta_las_fichas		;7b9b   ; de atras adelante
	ld a,001h		;7b9e
	jp pinta_capa		;7ba0   ; la A del decorado, de la pantalla en que esta
pinta_las_fichas:		; De atras adelante
	call donde_mira_la_ventana		;7ba3   ; la X y la Y de su esquina
pinta_por_orden:		; De los de mas atras a los de mas adelante
	call ordena_por_y		;7ba6   ; hace la lista de los que hay, por la Y de los pies
	ld iy,096efh		;7ba9   ; cuantos hay en la lista de pintar
	ld a,(iy+000h)		;7bad   ; que ficha, o cuantas
	or a			;7bb0   ; que ficha, o cuantas: es cero?
	ret z			;7bb1   ; sale de pinta_por_orden si es cero: que ficha, o cuantas
	inc iy		;7bb2   ; IY al byte siguiente: que ficha, o cuantas
	ld b,a			;7bb4   ; que ficha, o cuantas, a B
pinta_uno_a_uno:		; Los de la lista
	push bc			;7bb5   ; guarda BC mientras llama a pinta_una_ficha
	push iy		;7bb6   ; guarda IY mientras llama a pinta_una_ficha
	ld e,(iy+000h)		;7bb8   ; que ficha, o cuantas
	ld d,(iy+001h)		;7bbb   ; que ficha, byte alto
	ld ix,00000h		;7bbe
	add ix,de		;7bc2   ; IX + DE
	call pinta_una_ficha		;7bc4   ; la de IX
	pop iy		;7bc7   ; IY otra vez, como en 0x7BB6
	ld bc,00003h		;7bc9   ; 3: para sumarlo
	add iy,bc		;7bcc   ; IY, 3 mas: a lo que sigue
	pop bc			;7bce   ; BC otra vez, como en 0x7BB5
	djnz pinta_uno_a_uno		;7bcf   ; repite desde 0x7BB5, B vueltas: que ficha, o cuantas
	ret			;7bd1   ; fin de pinta_uno_a_uno
ordena_por_y:		; Hace la lista de los que hay, por la Y de los pies
	ld ix,09556h		;7bd2   ; la ficha del heroe
	xor a			;7bd6   ; A a cero, para cuantos hay en la lista de pintar
	ld (096efh),a		;7bd7   ; guarda cuantos hay en la lista de pintar
ordena_por_y_1:
	ld a,(ix+000h)		;7bda   ; marcas de la ficha
	cp 0ffh		;7bdd   ; es 0xFF? (marcas de la ficha)
	ret z			;7bdf   ; sale de ordena_por_y si es igual (marcas de la ficha)
	bit 7,a		;7be0   ; en uso?
	jr z,ordena_por_y_3		;7be2   ; no: adelante, a 0x7BFF
	bit 2,a		;7be4   ; hay que quitarla?
	jr z,ordena_por_y_2		;7be6   ; no: adelante, a 0x7BEE: pone la marca: no se ve en la ventana
	ld (ix+000h),000h		;7be8   ; marcas de la ficha, a cero
	jr ordena_por_y_3		;7bec   ; adelante, a 0x7BFF
ordena_por_y_2:
	set 6,(ix+000h)		;7bee   ; pone la marca: no se ve en la ventana
	ld e,(ix+005h)		;7bf2   ; tipo
	ld d,000h		;7bf5   ; D a cero: solo cuenta E
	ld hl,047b6h		;7bf7   ; lo que se suma a la Y de los pies de cada tipo
	add hl,de			;7bfa   ; lo que se suma a la Y de los pies de + DE
	ld e,(hl)			;7bfb   ; E, de lo que se suma a la Y de los pies de cada tipo
	call mete_en_orden		;7bfc   ; mete uno en su sitio de la lista
ordena_por_y_3:
	ld de,00018h		;7bff   ; 24: para sumarlo
	add ix,de		;7c02   ; IX, 24 mas: a lo que sigue
	jr ordena_por_y_1		;7c04   ; atras, a 0x7BDA: marcas de la ficha
mete_en_orden:		; Mete uno en su sitio de la lista
	ld iy,096efh		;7c06   ; cuantos hay en la lista de pintar
	ld a,(iy+000h)		;7c0a   ; que ficha, o cuantas
	inc iy		;7c0d   ; IY al byte siguiente: la Y de sus pies
	or a			;7c0f   ; que ficha, o cuantas: es cero?
	jr z,mete_en_orden_3		;7c10   ; si: adelante, a 0x7C44: la Y de sus pies
	ld b,a			;7c12   ; que ficha, o cuantas, a B
mete_en_orden_1:
	push bc			;7c13   ; guarda BC: hace falta para otra cosa (la Y de sus pies)
	ld a,(iy+002h)		;7c14   ; la Y de sus pies
	sub e			;7c17   ; la Y de sus pies - E
	jr c,mete_en_orden_2		;7c18   ; si: adelante, a 0x7C24: cuantos hay en la lista de pintar
	ld bc,00003h		;7c1a   ; 3: para sumarlo
	add iy,bc		;7c1d   ; IY, 3 mas: a lo que sigue
	pop bc			;7c1f   ; BC otra vez, como en 0x7C13
	djnz mete_en_orden_1		;7c20   ; repite desde 0x7C13, B vueltas: la Y de sus pies
	jr mete_en_orden_3		;7c22   ; adelante, a 0x7C44: la Y de sus pies
mete_en_orden_2:
	pop bc			;7c24   ; saca BC, que se guardo antes de llegar aqui
	push iy		;7c25   ; IY pasa a BC
	pop bc			;7c27   ; y ya esta en BC
	push de			;7c28   ; guarda DE: hace falta para otra cosa (cuantos hay en la lista de pintar)
	ld hl,(096efh)		;7c29   ; cuantos hay en la lista de pintar
	ld e,l			;7c2c   ; cuantos hay en la lista de pintar, byte bajo, a E
	ld h,000h		;7c2d   ; H a cero, para multiplicar solo L
	ld d,h			;7c2f   ; H a cero, para multiplicar solo L, a D
	add hl,hl			;7c30   ; x 2: cuantos hay en la lista de pintar
	add hl,de			;7c31   ; HL + DE
	ld de,096f0h		;7c32   ; la lista de pintar, por la Y de los pies
	add hl,de			;7c35   ; HL + la lista de pintar, por la Y de los pies
	push hl			;7c36   ; guarda HL: hace falta para otra cosa
	sbc hl,bc		;7c37   ; la lista de pintar, por la Y de los pies - BC
	ld c,l			;7c39   ; la lista de pintar, a C
	ld b,h			;7c3a   ; la lista de pintar, a B
	pop hl			;7c3b   ; HL otra vez, como en 0x7C36
	ld e,l			;7c3c
	ld d,h			;7c3d
	inc de			;7c3e   ; DE al byte siguiente, para la proxima
	inc de			;7c3f   ; DE al byte siguiente, para la proxima
	dec hl			;7c40   ; HL, al byte de antes
	lddr		;7c41
	pop de			;7c43   ; DE otra vez: la Y de sus pies
mete_en_orden_3:
	ld (iy+002h),e		;7c44   ; guarda la Y de sus pies
	push ix		;7c47   ; IX pasa a DE
	pop de			;7c49   ; y ya esta en DE
	ld (iy+000h),e		;7c4a   ; guarda que ficha, o cuantas
	ld (iy+001h),d		;7c4d   ; guarda que ficha, byte alto
	ld hl,096efh		;7c50   ; cuantos hay en la lista de pintar
	inc (hl)			;7c53   ; cuantos hay en la lista de pintar + 1
	ret			;7c54   ; fin de mete_en_orden
pinta_una_ficha:		; La de IX
	xor a			;7c55   ; A a cero, y sin acarreo
	bit 4,(ix+000h)		;7c56   ; sin mascara?
	jr z,pinta_una_ficha_1		;7c5a   ; no: adelante, a 0x7C5E: si va sin mascara
	ld a,008h		;7c5c   ; 8, para si va sin mascara
pinta_una_ficha_1:
	ld (091f3h),a		;7c5e   ; guarda si va sin mascara
	call sitio_de_la_figura		;7c61   ; su X y su Y
	ld l,(ix+005h)		;7c64   ; tipo
	ld c,(ix+004h)		;7c67   ; postura
	call busca_dibujo		;7c6a   ; HL, el dibujo del tipo L y la postura C
	bit 7,b		;7c6d   ; bit 7 de B?
	jp z,pinta_un_dibujo		;7c6f   ; no: si cae dentro de la ventana
	res 7,b		;7c72   ; quita el bit 7 de B
	ld a,b			;7c74
	and 03fh		;7c75   ; A: solo los bits de 0x3F
	jp z,pinta_por_piezas_1		;7c77   ; si: adelante, a 0x7D94: X de donde cuelga
	jp pinta_por_piezas		;7c7a   ; una figura hecha de varias
busca_dibujo:		; HL, el dibujo del tipo L y la postura C
	xor a			;7c7d   ; A a cero, para si va del reves
	ld (091f4h),a		;7c7e   ; guarda si va del reves
	ld h,a			;7c81
	add hl,hl			;7c82   ; x 8: si va del reves
	add hl,hl			;7c83   ; x 8: si va del reves
	add hl,hl			;7c84   ; x 8: si va del reves
	ld de,04530h		;7c85   ; 17712: para sumarlo
	add hl,de			;7c88   ; HL + 17712: para sumarlo
	ld e,(hl)			;7c89   ; E, byte bajo de la direccion leida
	inc hl			;7c8a   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;7c8b   ; D, byte alto de la direccion leida
	ld l,c			;7c8c
	ld h,a			;7c8d
	add hl,hl			;7c8e   ; x 2: D, byte alto de la direccion leida
	add hl,de			;7c8f   ; HL + DE
	ld a,(hl)			;7c90   ; lee el byte que toca
	inc hl			;7c91   ; HL al byte siguiente, que es el que toca
	ld h,(hl)			;7c92
	ld l,a			;7c93
	bit 7,h		;7c94   ; bit 7 de H?
	jr z,medidas_del_dibujo		;7c96   ; no: ancho, alto y si lleva colores
	ld a,004h		;7c98   ; 4, para si va del reves
	ld (091f4h),a		;7c9a   ; guarda si va del reves
	res 7,h		;7c9d   ; quita el bit 7 de H
medidas_del_dibujo:		; Ancho, alto y si lleva colores
	ld b,(hl)			;7c9f
	inc hl			;7ca0   ; HL al byte siguiente, que es el que toca
	ld c,(hl)			;7ca1
	inc hl			;7ca2   ; HL al byte siguiente, para la proxima
	bit 7,b		;7ca3   ; bit 7 de B?
	ret nz			;7ca5   ; sale de medidas_del_dibujo si no es cero
	xor a			;7ca6   ; A a cero, para si lleva sus colores
	ld (091fah),a		;7ca7   ; guarda si lleva sus colores
	bit 7,c		;7caa   ; bit 7 de C?
	jr z,medidas_del_dibujo_1		;7cac   ; no: adelante, a 0x7CB0: si es un dibujo de fondo
	ld a,010h		;7cae   ; 0x10, para si es un dibujo de fondo
medidas_del_dibujo_1:
	ld (091f6h),a		;7cb0   ; guarda si es un dibujo de fondo
	res 7,c		;7cb3   ; quita el bit 7 de C
	bit 6,b		;7cb5   ; bit 6 de B?
	jr z,medidas_del_dibujo_3		;7cb7   ; no: adelante, a 0x7CD7: el de su tipo, o segun donde este
	res 6,b		;7cb9   ; quita el bit 6 de B
	push de			;7cbb   ; guarda DE: hace falta para otra cosa
	ld e,(hl)			;7cbc   ; E, byte bajo de la direccion leida
	inc hl			;7cbd   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;7cbe   ; D, byte alto: el color, o donde estan
	inc hl			;7cbf   ; HL al byte siguiente, para la proxima
	bit 7,d		;7cc0   ; bit 7 de D?
	jr nz,medidas_del_dibujo_2		;7cc2   ; si: adelante, a 0x7CCF: el color, o donde estan
	ld (091f8h),de		;7cc4   ; guarda el color, o donde estan
	ld a,0ffh		;7cc8   ; 0xFF, para si lleva sus colores
	ld (091fah),a		;7cca   ; guarda si lleva sus colores
	pop de			;7ccd   ; DE otra vez, como en 0x7CBB
	ret			;7cce   ; fin de medidas_del_dibujo
medidas_del_dibujo_2:
	res 7,d		;7ccf   ; quita el bit 7 de D
	ld a,(de)			;7cd1   ; lee el byte que toca: el color, o donde estan
	ld (091f8h),a		;7cd2   ; guarda el color, o donde estan
	pop de			;7cd5   ; saca DE, que se guardo antes de llegar aqui
	ret			;7cd6   ; fin de medidas_del_dibujo
medidas_del_dibujo_3:
	push hl			;7cd7   ; guarda HL mientras llama a color_de_la_ficha
	push de			;7cd8   ; guarda DE mientras llama a color_de_la_ficha
	call color_de_la_ficha		;7cd9   ; el de su tipo, o segun donde este
	ld (091f8h),a		;7cdc   ; guarda el color, o donde estan
	pop de			;7cdf   ; DE otra vez, como en 0x7CD8
	pop hl			;7ce0   ; HL otra vez, como en 0x7CD7
	ret			;7ce1   ; fin de medidas_del_dibujo
color_de_la_ficha:		; El de su tipo, o segun donde este
	ld l,(ix+005h)		;7ce2   ; tipo
	ld h,000h		;7ce5
	ld de,04736h		;7ce7   ; el color de cada tipo de ficha
	add hl,de			;7cea   ; HL + el color de cada tipo de ficha
	ld a,(hl)			;7ceb   ; lee el byte que toca
	bit 1,a		;7cec   ; bit 1 del color de cada tipo de ficha?
	ret z			;7cee   ; sale de color_de_la_ficha si es cero
	push iy		;7cef   ; guarda IY: hace falta para otra cosa (X)
	push bc			;7cf1   ; guarda BC: hace falta para otra cosa (X)
	ld e,(ix+009h)		;7cf2   ; X
	ld d,(ix+00ah)		;7cf5   ; X, byte alto
	ld bc,00003h		;7cf8
	ld iy,(07a60h)		;7cfb   ; las zonas de color
busca_el_color:		; Segun la X
	ld l,(iy+000h)		;7cff   ; hasta que X
	ld a,(iy+001h)		;7d02   ; hasta que X, byte alto
	or a			;7d05   ; hasta que X, byte alto: es cero?
	jr z,busca_el_color_2		;7d06   ; si: adelante, a 0x7D14
	ld h,a			;7d08   ; hasta que X, byte alto, a H
	sbc hl,de		;7d09   ; HL - DE
	jr nc,busca_el_color_1		;7d0b   ; no: adelante, a 0x7D11: el color
	add iy,bc		;7d0d   ; IY + BC
	jr busca_el_color		;7d0f   ; segun la X
busca_el_color_1:
	ld a,(iy+002h)		;7d11   ; el color
busca_el_color_2:
	pop bc			;7d14   ; BC otra vez, como en 0x7CF1
	pop iy		;7d15   ; IY otra vez, como en 0x7CEF
	ret			;7d17   ; fin de busca_el_color
pinta_un_dibujo:		; Si cae dentro de la ventana
	call recorta_el_dibujo		;7d18   ; lo que cae dentro
	ret c			;7d1b   ; sale de pinta_un_dibujo si recorta_el_dibujo vuelve con C
	res 6,(ix+000h)		;7d1c   ; quita la marca: no se ve en la ventana
	bit 5,(ix+000h)		;7d20   ; sin pintar?
	ret nz			;7d24   ; si: sale de pinta_un_dibujo
	push hl			;7d25   ; guarda HL, que saldra en BC
	push de			;7d26   ; guarda DE mientras llama a desde_donde_el_color y desde_donde_se_ve
	call desde_donde_el_color		;7d27   ; lo mismo, para los colores
	ld de,(091f8h)		;7d2a   ; el color, o donde estan
	add hl,de			;7d2e   ; HL + el color, o donde estan
	ld (091e9h),hl		;7d2f   ; guarda los colores que tocan
	call desde_donde_se_ve		;7d32   ; HL, lo que se salta del dibujo por estar fuera
	pop de			;7d35   ; DE otra vez: ancho del dibujo, en medias columnas
	pop bc			;7d36   ; BC, con lo que habia en HL
	add hl,bc			;7d37   ; HL + BC
	ld bc,(091f1h)		;7d38   ; ancho del dibujo, en medias columnas
	ld a,(091f6h)		;7d3c   ; si es un dibujo de fondo
	bit 4,a		;7d3f   ; bit 4 de si es un dibujo de fondo?
	jr z,pinta_un_dibujo_1		;7d41   ; no: adelante, a 0x7D45: alto que se ve
	srl c		;7d43   ; entre 2: si es un dibujo de fondo
pinta_un_dibujo_1:
	ld a,(091d7h)		;7d45   ; alto que se ve
	ld b,a			;7d48   ; alto que se ve, a B
	ld a,(091d5h)		;7d49   ; ancho que se ve
	jp pinta_puntos_y_colores		;7d4c   ; los dos
recorta_el_dibujo:		; Lo que cae dentro
	ld a,b			;7d4f
	ld (091f1h),a		;7d50   ; guarda ancho del dibujo, en medias columnas
	ld b,000h		;7d53
	ld (091cfh),bc		;7d55   ; guarda alto del dibujo
	ld c,a			;7d59
	sla c		;7d5a   ; C: x 2
	rl b		;7d5c   ; B: a la izquierda, con el acarreo
	sla c		;7d5e   ; C: x 2
	rl b		;7d60   ; B: a la izquierda, con el acarreo
	ld (091cdh),bc		;7d62   ; guarda ancho del dibujo, en puntos
donde_se_pinta:		; DE, su sitio en el cuadro; acarreo si no se ve
	push hl			;7d66   ; guarda HL mientras llama a recorta_a_la_ventana y dir_en_la_ventana
	call recorta_a_la_ventana		;7d67   ; por los cuatro lados
	jr c,donde_se_pinta_1		;7d6a   ; si: adelante, a 0x7D7A
	ld a,(091d3h)		;7d6c   ; linea donde se pinta
	ld b,a			;7d6f   ; linea donde se pinta, a B
	ld a,(091d1h)		;7d70   ; columna donde se pinta
	ld c,a			;7d73   ; columna donde se pinta, a C
	call dir_en_la_ventana		;7d74   ; DE, la direccion en el cuadro
	pop hl			;7d77   ; HL otra vez, como en 0x7D66
	or a			;7d78   ; sin acarreo; Z si A es cero
	ret			;7d79   ; fin de donde_se_pinta
donde_se_pinta_1:
	pop hl			;7d7a   ; saca HL, que se guardo antes de llegar aqui
	scf			;7d7b   ; acarreo: donde_se_pinta dice que no
	ret			;7d7c   ; sale con acarreo de donde_se_pinta
pinta_por_piezas:		; Una figura hecha de varias
	dec hl			;7d7d   ; HL, al byte de antes del dibujo
	push hl			;7d7e   ; HL pasa a IY
	pop iy		;7d7f   ; y ya esta en IY
	ld l,(iy+000h)		;7d81   ; cuantas piezas
	ld h,(iy+001h)		;7d84   ; la lista de piezas, byte alto
	ld b,a			;7d87
	call ultima_parte		;7d88   ; si va del reves, empieza por la ultima
	push hl			;7d8b   ; HL pasa a IY
	pop iy		;7d8c   ; y ya esta en IY
	ld a,(091f4h)		;7d8e   ; si va del reves
	jp pinta_partes_1		;7d91   ; una a una
pinta_por_piezas_1:
	exx			;7d94   ; cambia al otro juego de registros: X de donde cuelga
	ld e,(ix+014h)		;7d95   ; X de donde cuelga
	ld d,(ix+015h)		;7d98   ; X de donde cuelga, byte alto
	ld (091ddh),de		;7d9b   ; guarda la X de la figura entera
	ld l,(ix+009h)		;7d9f   ; X
	ld h,(ix+00ah)		;7da2   ; X, byte alto
	or a			;7da5   ; sin acarreo, para restar bien
	sbc hl,de		;7da6   ; HL - DE
	ld (091c9h),hl		;7da8   ; guarda columnas que se recortan del trozo
	ld e,(ix+012h)		;7dab   ; Y de donde cuelga
	ld d,(ix+013h)		;7dae   ; Y de donde cuelga, byte alto
	ld (091dfh),de		;7db1   ; guarda la Y de la figura entera
	ld l,(ix+007h)		;7db5   ; Y
	ld h,(ix+008h)		;7db8   ; Y, byte alto
	or a			;7dbb   ; sin acarreo, para restar bien
	sbc hl,de		;7dbc   ; HL - DE
	ld (091cbh),hl		;7dbe   ; guarda lineas que se recortan del trozo
	exx			;7dc1   ; vuelve a los de antes: la cadena de la que cuelga
pinta_por_piezas_2:
	ld e,(ix+016h)		;7dc2   ; la cadena de la que cuelga
	ld d,(ix+017h)		;7dc5   ; la cadena, byte alto
	ld a,e			;7dc8   ; DE es cero? (la cadena, byte alto)
	or d			;7dc9   ; cero si los dos bytes de DE lo son
	ret z			;7dca   ; sale de pinta_por_piezas si es cero
	push de			;7dcb   ; DE pasa a IY
	pop iy		;7dcc   ; y ya esta en IY
	dec hl			;7dce   ; HL, al byte de antes
	ld c,b			;7dcf
	ld b,(iy+000h)		;7dd0   ; cuantas piezas
	inc iy		;7dd3   ; IY al byte siguiente
	ld de,(091f4h)		;7dd5   ; si va del reves
	push hl			;7dd9   ; guarda HL mientras llama a pieza_de_la_cadena
	call pieza_de_la_cadena		;7dda   ; cada pieza, en su parte del camino del ancla a la punta
	ld b,001h		;7ddd   ; 1 vueltas
	pop hl			;7ddf   ; HL otra vez, como en 0x7DD9
	inc hl			;7de0   ; HL al byte siguiente, para la proxima
	inc hl			;7de1   ; HL al byte siguiente, para la proxima
	bit 6,c		;7de2   ; bit 6 de C?
	ret nz			;7de4   ; sale de pinta_por_piezas si no es cero
pieza_de_la_cadena:		; Cada pieza, en su parte del camino del ancla a la punta
	push bc			;7de5   ; guarda BC mientras llama a parte_del_camino y medidas_del_dibujo
	push iy		;7de6   ; guarda IY mientras llama a parte_del_camino y medidas_del_dibujo
	push ix		;7de8   ; guarda IX mientras llama a parte_del_camino y medidas_del_dibujo
	push hl			;7dea   ; guarda HL mientras llama a parte_del_camino y medidas_del_dibujo
	push de			;7deb   ; guarda DE mientras llama a parte_del_camino y medidas_del_dibujo
	ld a,(hl)			;7dec   ; lee el byte que toca
	inc hl			;7ded   ; HL al byte siguiente, que es el que toca
	ld h,(hl)			;7dee
	ld l,a			;7def
	xor a			;7df0   ; A a cero, y sin acarreo
	bit 7,h		;7df1   ; bit 7 de H?
	jr z,pieza_de_la_cadena_1		;7df3   ; no: adelante, a 0x7DF7: si va del reves
	ld a,004h		;7df5   ; 4, para si va del reves
pieza_de_la_cadena_1:
	xor e			;7df7   ; 4, para si va del reves, comparado, bit a bit, con E
	ld (091f4h),a		;7df8   ; guarda si va del reves
	ld (091efh),hl		;7dfb   ; guarda la lista de piezas
	ld de,(091c9h)		;7dfe   ; columnas que se recortan del trozo
	ld a,(iy+000h)		;7e02   ; en que parte del camino, a lo ancho
	call parte_del_camino		;7e05   ; DE, A 64avos de DE
	ld hl,(091ddh)		;7e08   ; la X de la figura entera
	add hl,de			;7e0b   ; la X de la figura entera + DE
	ld (091d9h),hl		;7e0c   ; guarda la X de lo que se pinta
	ld de,(091cbh)		;7e0f   ; lineas que se recortan del trozo
	ld a,(iy+001h)		;7e13   ; en que parte del camino, a lo alto
	call parte_del_camino		;7e16   ; DE, A 64avos de DE
	ld hl,(091dfh)		;7e19   ; la Y de la figura entera
	add hl,de			;7e1c   ; la Y de la figura entera + DE
	ld (091dbh),hl		;7e1d   ; guarda la Y de lo que se pinta
	ld hl,(091efh)		;7e20   ; la lista de piezas
	call medidas_del_dibujo		;7e23   ; ancho, alto y si lleva colores
	call pinta_un_dibujo		;7e26   ; si cae dentro de la ventana
	pop de			;7e29   ; DE otra vez, como en 0x7DEB
	pop hl			;7e2a   ; HL otra vez, como en 0x7DEA
	pop ix		;7e2b   ; IX otra vez, como en 0x7DE8
	pop iy		;7e2d   ; IY otra vez, como en 0x7DE6
	inc iy		;7e2f   ; IY al byte siguiente
	inc iy		;7e31   ; IY al byte siguiente
	pop bc			;7e33   ; BC otra vez, como en 0x7DE5
	bit 6,c		;7e34   ; bit 6 de C?
	jr z,pieza_de_la_cadena_2		;7e36   ; no: adelante, a 0x7E3A
	inc hl			;7e38   ; HL al byte siguiente, para la proxima
	inc hl			;7e39   ; HL al byte siguiente, para la proxima
pieza_de_la_cadena_2:
	djnz pieza_de_la_cadena		;7e3a   ; repite desde 0x7DE5, 1 vueltas
	ret			;7e3c   ; fin de pieza_de_la_cadena
parte_del_camino:		; DE, A 64avos de DE
	ld c,a			;7e3d
	and 07fh		;7e3e   ; A: solo los bits de 0x7F
	bit 7,d		;7e40   ; bit 7 de D?
	jr nz,parte_del_camino_1		;7e42   ; si: adelante, a 0x7E5B: HL = A x DE
	call multiplica		;7e44   ; HL = A x DE
	ld d,000h		;7e47
	add hl,hl			;7e49   ; x 2: HL = A x DE
	rl d		;7e4a   ; D: a la izquierda, con el acarreo
	add hl,hl			;7e4c   ; x 2: HL = A x DE
	rl d		;7e4d   ; D: a la izquierda, con el acarreo
	ld e,h			;7e4f   ; el producto, byte alto, a E
	bit 7,c		;7e50   ; bit 7 de C?
	ret z			;7e52   ; sale de parte_del_camino si es cero
	ld hl,00000h		;7e53
	or a			;7e56   ; sin acarreo, para restar bien
	sbc hl,de		;7e57   ; HL - DE
	ex de,hl			;7e59   ; HL pasa a DE, y al reves
	ret			;7e5a   ; fin de parte_del_camino
parte_del_camino_1:
	ld hl,00000h		;7e5b
	or a			;7e5e   ; sin acarreo, para restar bien
	sbc hl,de		;7e5f   ; HL - DE
	ex de,hl			;7e61   ; HL pasa a DE, y al reves
	call multiplica		;7e62   ; HL = A x DE
	ld d,000h		;7e65
	add hl,hl			;7e67   ; x 2: HL = A x DE
	rl d		;7e68   ; D: a la izquierda, con el acarreo
	add hl,hl			;7e6a   ; x 2: HL = A x DE
	rl d		;7e6b   ; D: a la izquierda, con el acarreo
	ld e,h			;7e6d   ; el producto, byte alto, a E
	bit 7,c		;7e6e   ; bit 7 de C?
	ret nz			;7e70   ; sale de parte_del_camino si no es cero
	ld hl,00000h		;7e71
	sbc hl,de		;7e74   ; HL - DE
	ex de,hl			;7e76   ; HL pasa a DE, y al reves
	ret			;7e77   ; fin de parte_del_camino
pinta_partes_1:		; Una a una
	push bc			;7e78   ; guarda BC mientras llama a solo_la_x y medidas_del_dibujo
	push iy		;7e79   ; guarda IY mientras llama a solo_la_x y medidas_del_dibujo
	push ix		;7e7b   ; guarda IX mientras llama a solo_la_x y medidas_del_dibujo
	push af			;7e7d   ; guarda A y banderas mientras llama a solo_la_x y medidas_del_dibujo
	ld c,(iy+001h)		;7e7e   ; X de la pieza
	ld e,a			;7e81   ; si va del reves, a E
	or a			;7e82   ; si va del reves: es cero?
	jr z,pinta_partes_1_1		;7e83   ; si: adelante, a 0x7E88: Y de la pieza
	ld c,(iy+002h)		;7e85   ; X de la pieza, del reves
pinta_partes_1_1:
	ld a,(iy+000h)		;7e88   ; Y de la pieza
	push bc			;7e8b   ; guarda BC: hace falta para otra cosa
	ld c,a			;7e8c   ; Y de la pieza, a C
	ld b,000h		;7e8d   ; B a cero: solo cuenta C
	and 080h		;7e8f   ; Y de la pieza: solo los bits de 0x80
	jr z,pinta_partes_1_2		;7e91   ; si: adelante, a 0x7E94: Y
	dec b			;7e93   ; B a cero: solo cuenta C - 1
pinta_partes_1_2:
	ld l,(ix+007h)		;7e94   ; Y
	ld h,(ix+008h)		;7e97   ; Y, byte alto
	add hl,bc			;7e9a   ; HL + BC
	ld (091dbh),hl		;7e9b   ; guarda la Y de lo que se pinta
	pop bc			;7e9e   ; BC otra vez, como en 0x7E8B
	ld b,000h		;7e9f
	bit 7,c		;7ea1   ; bit 7 de C?
	jr z,pinta_partes_1_3		;7ea3   ; no: adelante, a 0x7EA6: solo su X
	dec b			;7ea5
pinta_partes_1_3:
	call solo_la_x		;7ea6   ; solo su X
	add hl,bc			;7ea9   ; HL + BC
	ld (091d9h),hl		;7eaa   ; guarda la X de lo que se pinta
	ld l,(iy+003h)		;7ead   ; su dibujo
	ld h,(iy+004h)		;7eb0   ; su dibujo, byte alto
	xor a			;7eb3   ; A a cero, y sin acarreo
	bit 7,h		;7eb4   ; bit 7 de su dibujo, byte alto?
	jr z,pinta_partes_1_4		;7eb6   ; no: adelante, a 0x7EBC: si va del reves
	ld a,004h		;7eb8   ; 4, para si va del reves
	res 7,h		;7eba   ; quita el bit 7 de su dibujo, byte alto
pinta_partes_1_4:
	xor e			;7ebc   ; 4, para si va del reves, comparado, bit a bit, con E
	ld (091f4h),a		;7ebd   ; guarda si va del reves
	call medidas_del_dibujo		;7ec0   ; ancho, alto y si lleva colores
	call pieza_o_cadena		;7ec3   ; un dibujo solo, o uno que cuelga
	pop af			;7ec6   ; A y banderas otra vez: sin mascara
	pop ix		;7ec7   ; IX otra vez: sin mascara
	pop iy		;7ec9   ; IY otra vez: sin mascara
	ld de,00005h		;7ecb   ; 5: para sumarlo
	bit 4,(ix+000h)		;7ece   ; sin mascara?
	jr z,pinta_partes_1_5		;7ed2   ; no: adelante, a 0x7ED7
	ld de,0fffbh		;7ed4   ; 5 menos, al sumarlo
pinta_partes_1_5:
	add iy,de		;7ed7   ; IY, 5 menos: a lo que sigue
	pop bc			;7ed9   ; BC otra vez, como en 0x7E78
	djnz pinta_partes_1		;7eda   ; repite desde 0x7E78, B vueltas: X de la pieza
	ret			;7edc   ; fin de pinta_partes_1
pieza_o_cadena:		; Un dibujo solo, o uno que cuelga
	bit 7,b		;7edd   ; bit 7 de B?
	jp z,pinta_un_dibujo		;7edf   ; no: si cae dentro de la ventana
	res 7,b		;7ee2   ; quita el bit 7 de B
	ld de,(091d9h)		;7ee4   ; la X de lo que se pinta
	ld (091ddh),de		;7ee8   ; guarda la X de la figura entera
	ld de,(091dbh)		;7eec   ; la Y de lo que se pinta
	ld (091dfh),de		;7ef0   ; guarda la Y de la figura entera
	ld e,(ix+014h)		;7ef4   ; X de donde cuelga
	ld d,(ix+015h)		;7ef7   ; X de donde cuelga, byte alto
	ld (091c9h),de		;7efa   ; guarda columnas que se recortan del trozo
	ld e,(ix+012h)		;7efe   ; Y de donde cuelga
	ld d,(ix+013h)		;7f01   ; Y de donde cuelga, byte alto
	ld (091cbh),de		;7f04   ; guarda lineas que se recortan del trozo
	jp pinta_por_piezas_2		;7f08   ; atras, a 0x7DC2: la cadena de la que cuelga
ultima_parte:		; Si va del reves, empieza por la ultima
	bit 4,(ix+000h)		;7f0b   ; sin mascara?
	ret z			;7f0f   ; no: sale de ultima_parte
	ld a,b			;7f10
	dec a			;7f11
	ld e,a			;7f12
	add a,a			;7f13   ; cada pieza son cinco bytes
	add a,a			;7f14   ; cada pieza son cinco bytes
	add a,e			;7f15
	ld e,a			;7f16
	ld d,000h		;7f17   ; D a cero: solo cuenta E
	add hl,de			;7f19   ; HL + DE
	ret			;7f1a   ; fin de ultima_parte
sitio_de_la_figura:		; Su X y su Y
	ld l,(ix+007h)		;7f1b   ; Y
	ld h,(ix+008h)		;7f1e   ; Y, byte alto
	ld (091dbh),hl		;7f21   ; guarda la Y de lo que se pinta
solo_la_x:		; Solo su X
	ld l,(ix+009h)		;7f24   ; X
	ld h,(ix+00ah)		;7f27   ; X, byte alto
	ld (091d9h),hl		;7f2a   ; guarda la X de lo que se pinta
	ret			;7f2d   ; fin de solo_la_x
recorta_a_la_ventana:		; Por los cuatro lados
	ld a,(091d9h)		;7f2e   ; la X de lo que se pinta
	and 0fch		;7f31   ; la X de lo que se pinta: solo los bits de 0xFC
	ld (091d9h),a		;7f33   ; guarda la X de lo que se pinta
	ld hl,00000h		;7f36
	ld (091e1h),hl		;7f39   ; guarda puntos que se quedan fuera por la izquierda
	ld (091e3h),hl		;7f3c   ; guarda lineas que se quedan fuera por arriba
	call recorta_a_lo_ancho		;7f3f   ; acarreo si no se ve nada
	ret c			;7f42   ; sale de recorta_a_la_ventana si recorta_a_lo_ancho vuelve con C
	jr recorta_a_lo_ancho_3		;7f43   ; adelante, a 0x7F90: la Y de lo que se pinta
recorta_a_lo_ancho:		; Acarreo si no se ve nada
	ld hl,(091d9h)		;7f45   ; la X de lo que se pinta
	ld de,(091c5h)		;7f48   ; X de la esquina de la ventana, en puntos
	xor a			;7f4c   ; A a cero, y sin acarreo
	sbc hl,de		;7f4d   ; la X de lo que se pinta - X de la esquina de la ventana, en puntos
	jp p,recorta_a_lo_ancho_1		;7f4f   ; la diferencia es positiva: empieza dentro de la ventana
	ld de,(091cdh)		;7f52   ; ancho del dibujo, en puntos
	add hl,de			;7f56   ; la X de lo que se pinta + ancho del dibujo, en puntos
	ccf			;7f57   ; el acarreo, del reves: ahora avisa de lo contrario
	ret c			;7f58   ; sale de recorta_a_lo_ancho si hay acarreo
	ld a,l			;7f59   ; la X de lo que se pinta, byte bajo, a A
	or h			;7f5a   ; la X de lo que se pinta, byte bajo, junto con la X de lo que se pinta, byte alto
	scf			;7f5b   ; acarreo: recorta_a_lo_ancho dice que no
	ret z			;7f5c   ; sale de recorta_a_lo_ancho si es cero
	ld bc,00000h		;7f5d
	ld (091d1h),bc		;7f60   ; guarda columna donde se pinta
	ld (091d5h),hl		;7f64   ; guarda ancho que se ve
	ex de,hl			;7f67   ; HL pasa a DE: la X de lo que se pinta
	or a			;7f68   ; sin acarreo, para restar bien
	sbc hl,de		;7f69   ; ancho del dibujo, en puntos - la X de lo que se pinta
	ld (091e1h),hl		;7f6b   ; guarda puntos que se quedan fuera por la izquierda
	ret			;7f6e   ; fin de recorta_a_lo_ancho
recorta_a_lo_ancho_1:
	ex de,hl			;7f6f   ; HL pasa a DE, y al reves
	ld hl,(07a70h)		;7f70   ; ancho de la ventana, en puntos
	or a			;7f73   ; sin acarreo, para restar bien
	sbc hl,de		;7f74   ; ancho de la ventana, en puntos - la X de lo que se pinta
	ret c			;7f76   ; sale de recorta_a_lo_ancho si hay acarreo
	scf			;7f77   ; acarreo: recorta_a_lo_ancho dice que no
	ret z			;7f78   ; sale de recorta_a_lo_ancho si es cero
	ld (091d1h),de		;7f79   ; guarda columna donde se pinta
	ld (091d5h),hl		;7f7d   ; guarda ancho que se ve
	ld de,(091cdh)		;7f80   ; ancho del dibujo, en puntos
	or a			;7f84   ; sin acarreo, para restar bien
	sbc hl,de		;7f85   ; ancho de la ventana, en puntos - ancho del dibujo, en puntos
	jr c,recorta_a_lo_ancho_2		;7f87   ; si: adelante, a 0x7F8E
	ld (091d5h),de		;7f89   ; guarda ancho que se ve
	ret			;7f8d   ; fin de recorta_a_lo_ancho
recorta_a_lo_ancho_2:
	or a			;7f8e   ; sin acarreo; Z si A es cero
	ret			;7f8f   ; fin de recorta_a_lo_ancho
recorta_a_lo_ancho_3:
	ld hl,(091dbh)		;7f90   ; la Y de lo que se pinta
	ld de,(091c7h)		;7f93   ; Y de la esquina de la ventana, en puntos
	xor a			;7f97   ; A a cero, y sin acarreo
	sbc hl,de		;7f98   ; la Y de lo que se pinta - Y de la esquina de la ventana, en puntos
	jp p,recorta_a_lo_ancho_4		;7f9a   ; la diferencia es positiva: empieza dentro de la ventana
	ld de,(091cfh)		;7f9d   ; alto del dibujo
	add hl,de			;7fa1   ; la Y de lo que se pinta + alto del dibujo
	ccf			;7fa2   ; el acarreo, del reves: ahora avisa de lo contrario
	ret c			;7fa3   ; sale de recorta_a_lo_ancho si hay acarreo
	ld a,l			;7fa4   ; la Y de lo que se pinta, byte bajo, a A
	or h			;7fa5   ; la Y de lo que se pinta, byte bajo, junto con la Y de lo que se pinta, byte alto
	scf			;7fa6   ; acarreo: recorta_a_lo_ancho dice que no
	ret z			;7fa7   ; sale de recorta_a_lo_ancho si es cero
	ld bc,00000h		;7fa8
	ld (091d3h),bc		;7fab   ; guarda linea donde se pinta
	ld (091d7h),hl		;7faf   ; guarda alto que se ve
	ex de,hl			;7fb2   ; HL pasa a DE: la Y de lo que se pinta
	or a			;7fb3   ; sin acarreo, para restar bien
	sbc hl,de		;7fb4   ; alto del dibujo - la Y de lo que se pinta
	ld (091e3h),hl		;7fb6   ; guarda lineas que se quedan fuera por arriba
	ret			;7fb9   ; fin de recorta_a_lo_ancho
recorta_a_lo_ancho_4:
	ex de,hl			;7fba   ; HL pasa a DE, y al reves
	ld hl,(07a72h)		;7fbb   ; alto de la ventana, en puntos
	or a			;7fbe   ; sin acarreo, para restar bien
	sbc hl,de		;7fbf   ; alto de la ventana, en puntos - la Y de lo que se pinta
	ret c			;7fc1   ; sale de recorta_a_lo_ancho si hay acarreo
	scf			;7fc2   ; acarreo: recorta_a_lo_ancho dice que no
	ret z			;7fc3   ; sale de recorta_a_lo_ancho si es cero
	ld (091d3h),de		;7fc4   ; guarda linea donde se pinta
	ld (091d7h),hl		;7fc8   ; guarda alto que se ve
	ld de,(091cfh)		;7fcb   ; alto del dibujo
	xor a			;7fcf   ; A a cero, y sin acarreo
	sbc hl,de		;7fd0   ; alto de la ventana, en puntos - alto del dibujo
	jr c,recorta_a_lo_ancho_5		;7fd2   ; si: adelante, a 0x7FD9
	ld (091d7h),de		;7fd4   ; guarda alto que se ve
	ret			;7fd8   ; fin de recorta_a_lo_ancho
recorta_a_lo_ancho_5:
	or a			;7fd9   ; sin acarreo; Z si A es cero
	ret			;7fda   ; fin de recorta_a_lo_ancho
donde_mira_la_ventana:		; La X y la Y de su esquina
	ld hl,(07a4ah)		;7fdb   ; Y de la ventana
	ld (091c7h),hl		;7fde   ; guarda Y de la esquina de la ventana, en puntos
	ld hl,(07a48h)		;7fe1   ; X de la ventana
	ld a,l			;7fe4   ; X de la ventana, byte bajo, a A
	and 0fch		;7fe5   ; X de la ventana, byte bajo: solo los bits de 0xFC
	ld l,a			;7fe7   ; X de la ventana, byte bajo, a L
	ld (091c5h),hl		;7fe8   ; guarda X de la esquina de la ventana, en puntos
	ret			;7feb   ; fin de donde_mira_la_ventana
vuelca_en_la_vram:		; El cuadro a la pantalla, fila a fila
	exx			;7fec   ; cambia al otro juego de registros: los colores del cuadro
	ld de,02000h		;7fed
	ld hl,092e6h		;7ff0   ; los colores del cuadro
	exx			;7ff3   ; vuelve a los de antes: el cuadro donde se monta la imagen
	ld hl,0a800h		;7ff4   ; el cuadro donde se monta la imagen
	ld de,00000h		;7ff7
	ld a,(085abh)		;7ffa   ; cada numero, con sus bits al reves
	ld b,a			;7ffd   ; cada numero, con sus bits al reves, a B
vuelca_una_fila:		; Ocho lineas y sus colores
	push bc			;7ffe   ; guarda BC: el bucle lo gasta
	push hl			;7fff   ; guarda HL: el bucle lo gasta
	di			;8000   ; sin interrupciones mientras: al VDP
	ld a,e			;8001   ; la direccion de la VRAM, byte bajo
	out (099h),a		;8002   ; al VDP
	ld a,d			;8004   ; la direccion de la VRAM, byte alto
	and 03fh		;8005   ; solo 14 bits de direccion
	or 040h		;8007   ; bit 6: es para escribir
	out (099h),a		;8009   ; al VDP
	ex (sp),hl			;800b   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;800c   ; tiempo muerto: el VDP no va mas deprisa
	ld bc,00020h		;800d   ; 32: una fila del mapa mas abajo
	ld a,c			;8010   ; 32: una fila del mapa mas abajo, byte bajo, a A
vuelca_una_fila_1:
	ex af,af'			;8011   ; guarda A en el otro juego: a la VRAM
	push hl			;8012   ; guarda HL: hace falta para otra cosa (a la VRAM)
	ld a,(hl)			;8013   ; lee el cuadro donde se monta la imagen
	out (098h),a		;8014   ; a la VRAM
	add hl,bc			;8016   ; HL + 32: una fila del mapa mas abajo
	ld a,(hl)			;8017   ; lee el cuadro donde se monta la imagen
	out (098h),a		;8018   ; a la VRAM
	add hl,bc			;801a   ; 32: una fila del mapa mas abajo + 32: una fila del mapa mas abajo
	ld a,(hl)			;801b   ; lee el cuadro donde se monta la imagen
	out (098h),a		;801c   ; a la VRAM
	add hl,bc			;801e   ; 32: una fila del mapa mas abajo + 32: una fila del mapa mas abajo
	ld a,(hl)			;801f   ; lee el cuadro donde se monta la imagen
	out (098h),a		;8020   ; a la VRAM
	add hl,bc			;8022   ; 32: una fila del mapa mas abajo + 32: una fila del mapa mas abajo
	ld a,(hl)			;8023   ; lee el cuadro donde se monta la imagen
	out (098h),a		;8024   ; a la VRAM
	add hl,bc			;8026   ; 32: una fila del mapa mas abajo + 32: una fila del mapa mas abajo
	ld a,(hl)			;8027   ; lee el cuadro donde se monta la imagen
	out (098h),a		;8028   ; a la VRAM
	add hl,bc			;802a   ; 32: una fila del mapa mas abajo + 32: una fila del mapa mas abajo
	ld a,(hl)			;802b   ; lee el cuadro donde se monta la imagen
	out (098h),a		;802c   ; a la VRAM
	add hl,bc			;802e   ; 32: una fila del mapa mas abajo + 32: una fila del mapa mas abajo
	ld a,(hl)			;802f   ; lee el cuadro donde se monta la imagen
	out (098h),a		;8030   ; a la VRAM
	add hl,bc			;8032   ; 32: una fila del mapa mas abajo + 32: una fila del mapa mas abajo
	pop hl			;8033   ; HL otra vez, como en 0x8012
	inc hl			;8034   ; HL al byte siguiente, para la proxima
	ex af,af'			;8035   ; recupera el A guardado
	dec a			;8036   ; 32: una fila del mapa mas abajo, byte bajo - 1
	jr nz,vuelca_una_fila_1		;8037   ; no: atras, a 0x8011: a la VRAM
	exx			;8039   ; cambia al otro juego de registros: al VDP
	ld a,e			;803a   ; la direccion de la VRAM, byte bajo
	out (099h),a		;803b   ; al VDP
	ld a,d			;803d   ; la direccion de la VRAM, byte alto
	and 03fh		;803e   ; solo 14 bits de direccion
	or 040h		;8040   ; bit 6: es para escribir
	out (099h),a		;8042   ; al VDP
	ld c,020h		;8044
	push hl			;8046   ; guarda HL: el bucle lo gasta
vuelca_una_fila_2:
	ld b,008h		;8047   ; 8 vueltas
	ld a,(hl)			;8049   ; lee el byte que toca: a la VRAM
vuelca_una_fila_3:
	out (098h),a		;804a   ; a la VRAM
	djnz vuelca_una_fila_3		;804c   ; repite desde 0x804A, 8 vueltas: a la VRAM
	inc hl			;804e   ; HL al byte siguiente, para la proxima
	dec c			;804f
	jr nz,vuelca_una_fila_2		;8050   ; no: atras, a 0x8047: 8 vueltas
	pop hl			;8052   ; HL otra vez, como en 0x8046
	ld c,020h		;8053
	add hl,bc			;8055   ; HL + BC
	inc d			;8056
	exx			;8057   ; vuelve a los de antes
	ei			;8058   ; vuelven las interrupciones, y con ellas la musica
	pop hl			;8059   ; HL otra vez, como en 0x7FFF
	inc h			;805a
	inc d			;805b
	pop bc			;805c   ; BC otra vez, como en 0x7FFE
	djnz vuelca_una_fila		;805d   ; repite desde 0x7FFE, B vueltas: al VDP
	ret			;805f   ; fin de vuelca_una_fila
dir_en_la_ventana:		; DE, la direccion en el cuadro
	ld a,(07a6ch)		;8060   ; columna de la ventana en la pantalla
	add a,c			;8063   ; columna de la ventana en la pantalla + C
	ld c,a			;8064
	ld a,(07a6eh)		;8065   ; linea de la ventana en la pantalla
	add a,b			;8068   ; linea de la ventana en la pantalla + B
	ld b,a			;8069
dir_cuadro:		; DE, la direccion en el cuadro de B y C
	xor a			;806a   ; A a cero, para si cae en media columna
	ld e,a			;806b
	srl c		;806c   ; C: entre 2
	srl c		;806e   ; C: entre 2
	srl c		;8070   ; C: entre 2
	adc a,000h		;8072   ; A + 0, con el acarreo
	ld (091f5h),a		;8074   ; guarda si cae en media columna
	ld a,b			;8077
	srl a		;8078   ; A: entre 2
	rr e		;807a   ; E: a la derecha, con el acarreo
	srl a		;807c   ; A: entre 2
	rr e		;807e   ; E: a la derecha, con el acarreo
	srl a		;8080   ; A: entre 2
	rr e		;8082   ; E: a la derecha, con el acarreo
	add a,0a8h		;8084   ; A + 0xA8
	ld d,a			;8086
	ld a,c			;8087
	add a,e			;8088
	ld e,a			;8089
	ret			;808a   ; fin de dir_cuadro
suelto_suma_sin_cuadrar:		; B y C con el sitio de la ventana; nadie la llama
	ld a,(07a6ch)		;808b   ; columna de la ventana en la pantalla
	add a,c			;808e   ; columna de la ventana en la pantalla + C
	ld c,a			;808f
	ld a,(07a6eh)		;8090   ; linea de la ventana en la pantalla
	add a,b			;8093   ; linea de la ventana en la pantalla + B
	ld b,a			;8094
dir_vram:		; DE, la direccion de B y C en la pantalla
	xor a			;8095   ; A a cero, para si cae en media columna
	srl c		;8096   ; C: entre 2
	srl c		;8098   ; C: entre 2
	srl c		;809a   ; C: entre 2
	adc a,000h		;809c   ; A + 0, con el acarreo
	ld (091f5h),a		;809e   ; guarda si cae en media columna
	ld a,b			;80a1
	and 007h		;80a2   ; A: solo los bits de 7
	sla c		;80a4   ; C: x 2
	sla c		;80a6   ; C: x 2
	sla c		;80a8   ; C: x 2
	add a,c			;80aa
	ld e,a			;80ab
	ld a,b			;80ac
	rra			;80ad   ; A: a la derecha: el bit 0 sale al acarreo
	rra			;80ae   ; A: a la derecha: el bit 0 sale al acarreo
	rra			;80af   ; A: a la derecha: el bit 0 sale al acarreo
	and 01fh		;80b0   ; A: solo los bits de 0x1F
	ld d,a			;80b2
	ret			;80b3   ; fin de dir_vram
color_en_la_ventana:		; DE, la direccion de los colores
	call suma_la_ventana		;80b4   ; B y C, con su sitio
	jr dir_color		;80b7   ; DE, la direccion de los colores de B y C
suelto_color_en_vram:		; Nadie la llama
	call suma_la_ventana		;80b9   ; B y C, con su sitio
	jr color_en_vram		;80bc   ; lo mismo, 0x2000 mas alla
suma_la_ventana:		; B y C, con su sitio
	ld a,(07a6ch)		;80be   ; columna de la ventana en la pantalla
	add a,c			;80c1   ; columna de la ventana en la pantalla + C
	ld c,a			;80c2
	ld a,(07a6eh)		;80c3   ; linea de la ventana en la pantalla
	add a,b			;80c6   ; linea de la ventana en la pantalla + B
	and 0f8h		;80c7   ; A: solo los bits de 0xF8
	ld b,a			;80c9
	ret			;80ca   ; fin de suma_la_ventana
color_en_vram:		; Lo mismo, 0x2000 mas alla
	call dir_vram		;80cb   ; DE, la direccion de B y C en la pantalla
	set 5,d		;80ce   ; pone el bit 5 de direccion de la VRAM, byte alto
	ret			;80d0   ; fin de color_en_vram
dir_color:		; DE, la direccion de los colores de B y C
	ld de,092e6h		;80d1   ; los colores del cuadro
	srl c		;80d4   ; entre 8: los colores del cuadro
	srl c		;80d6   ; entre 8: los colores del cuadro
	srl c		;80d8   ; entre 8: los colores del cuadro
	ld l,b			;80da
	ld h,000h		;80db   ; H a cero, para multiplicar solo L
	add hl,hl			;80dd   ; x 4: los colores del cuadro
	add hl,hl			;80de   ; HL x 2, y ya esta
	add hl,de			;80df   ; HL + los colores del cuadro
	ld e,c			;80e0
	ld b,000h		;80e1   ; B a cero: solo cuenta C
	add hl,bc			;80e3   ; los colores del cuadro + BC
	ex de,hl			;80e4   ; HL pasa a DE, y al reves
	ret			;80e5   ; fin de dir_color
desde_donde_se_ve:		; HL, lo que se salta del dibujo por estar fuera
	ld a,(091f6h)		;80e6   ; si es un dibujo de fondo
	bit 4,a		;80e9   ; bit 4 de si es un dibujo de fondo?
	jr nz,salta_lo_recortado_2		;80eb   ; si: HL, lo que hay que saltarse del dibujo
salta_lo_recortado:		; HL, lo que hay que saltarse del dibujo
	ld hl,00000h		;80ed
	ld de,(091e3h)		;80f0   ; lineas que se quedan fuera por arriba
	or a			;80f4   ; sin acarreo, para restar bien
	sbc hl,de		;80f5   ; HL - lineas que se quedan fuera por arriba
	jr z,salta_lo_recortado_1		;80f7   ; si: adelante, a 0x80FF: ancho que se ve
	ld a,(091f1h)		;80f9   ; ancho del dibujo, en medias columnas
	call multiplica		;80fc   ; HL = A x DE
salta_lo_recortado_1:
	ld a,(091d5h)		;80ff   ; ancho que se ve
	srl a		;8102   ; entre 4: ancho que se ve
	srl a		;8104   ; entre 4: ancho que se ve
	ld (091d5h),a		;8106   ; guarda ancho que se ve
	ld de,(091e1h)		;8109   ; puntos que se quedan fuera por la izquierda
	ld d,000h		;810d   ; D a cero: solo cuenta E
	srl e		;810f   ; E: entre 2
	srl e		;8111   ; E: entre 2
	ld a,(091f4h)		;8113   ; si va del reves
	and 004h		;8116   ; si va del reves: solo los bits de 4
	jr nz,salta_lo_recortado_3		;8118   ; no: adelante, a 0x811C: ancho del dibujo, en medias columnas
	add hl,de			;811a   ; el producto + DE
	ret			;811b   ; fin de salta_lo_recortado
salta_lo_recortado_3:
	ld bc,(091f1h)		;811c   ; ancho del dibujo, en medias columnas
	ld b,d			;8120   ; D a cero: solo cuenta E, a B
	dec c			;8121
	add hl,bc			;8122   ; el producto + BC
	sbc hl,de		;8123   ; el producto - DE
	ret			;8125   ; fin de salta_lo_recortado
salta_lo_recortado_2:		; HL, lo que hay que saltarse del dibujo
	ld hl,00000h		;8126
	ld de,(091e3h)		;8129   ; lineas que se quedan fuera por arriba
	or a			;812d   ; sin acarreo, para restar bien
	sbc hl,de		;812e   ; HL - lineas que se quedan fuera por arriba
	jr z,salta_lo_recortado_2_1		;8130   ; si: adelante, a 0x813A: ancho que se ve
	ld a,(091f1h)		;8132   ; ancho del dibujo, en medias columnas
	srl a		;8135   ; entre 2: ancho del dibujo, en medias columnas
	call multiplica		;8137   ; HL = A x DE
salta_lo_recortado_2_1:
	ld a,(091d5h)		;813a   ; ancho que se ve
	srl a		;813d   ; entre 4: ancho que se ve
	srl a		;813f   ; entre 4: ancho que se ve
	ld (091d5h),a		;8141   ; guarda ancho que se ve
	xor a			;8144   ; A a cero, y sin acarreo
	ld de,(091e1h)		;8145   ; puntos que se quedan fuera por la izquierda
	ld d,000h		;8149
	srl e		;814b   ; E: entre 2
	srl e		;814d   ; E: entre 2
	srl e		;814f   ; E: entre 2
	adc a,000h		;8151   ; A + 0, con el acarreo
	ld (091f7h),a		;8153   ; guarda si empieza en media columna
	ld a,(091f4h)		;8156   ; si va del reves
	and 004h		;8159   ; si va del reves: solo los bits de 4
	jr nz,salta_lo_recortado_2_2		;815b   ; no: adelante, a 0x815F: ancho del dibujo, en medias columnas
	add hl,de			;815d   ; el producto + DE
	ret			;815e   ; fin de salta_lo_recortado_2
salta_lo_recortado_2_2:
	ld bc,(091f1h)		;815f   ; ancho del dibujo, en medias columnas
	srl c		;8163   ; entre 2: ancho del dibujo, en medias columnas
	ld b,d			;8165
	dec c			;8166
	add hl,bc			;8167   ; el producto + BC
	sbc hl,de		;8168   ; el producto - DE
	ret			;816a   ; fin de salta_lo_recortado_2
desde_donde_el_color:		; Lo mismo, para los colores
	ld a,(091d3h)		;816b   ; linea donde se pinta
	ld b,a			;816e   ; linea donde se pinta, a B
	ld a,(091d1h)		;816f   ; columna donde se pinta
	ld c,a			;8172   ; columna donde se pinta, a C
	call color_en_la_ventana		;8173   ; DE, la direccion de los colores
	ld (091ebh),de		;8176   ; guarda donde van los colores en el cuadro
	ld a,(091fah)		;817a   ; si lleva sus colores
	or a			;817d   ; si lleva sus colores: es cero?
	ret z			;817e   ; sale de desde_donde_el_color si es cero: si lleva sus colores
	ld hl,00000h		;817f
	ld de,(091e3h)		;8182   ; lineas que se quedan fuera por arriba
	srl e		;8186   ; lineas que se quedan fuera por arriba, byte bajo: entre 2
	srl e		;8188   ; lineas que se quedan fuera por arriba, byte bajo: entre 2
	srl e		;818a   ; lineas que se quedan fuera por arriba, byte bajo: entre 2
	or a			;818c   ; sin acarreo, para restar bien
	sbc hl,de		;818d   ; HL - lineas que se quedan fuera por arriba
	jr z,desde_donde_el_color_1		;818f   ; si: adelante, a 0x8199: lo que se salta de los colores
	ld a,(091f1h)		;8191   ; ancho del dibujo, en medias columnas
	srl a		;8194   ; entre 2: ancho del dibujo, en medias columnas
	call multiplica		;8196   ; HL = A x DE
desde_donde_el_color_1:
	ld (091e5h),hl		;8199   ; guarda lo que se salta de los colores
	ld de,(091e1h)		;819c   ; puntos que se quedan fuera por la izquierda
	ld d,000h		;81a0   ; D a cero: solo cuenta E
	srl e		;81a2   ; E: entre 2
	srl e		;81a4   ; E: entre 2
	srl e		;81a6   ; E: entre 2
	ld a,(091f4h)		;81a8   ; si va del reves
	and 004h		;81ab   ; si va del reves: solo los bits de 4
	jr nz,desde_donde_el_color_2		;81ad   ; no: adelante, a 0x81B1: ancho del dibujo, en medias columnas
	add hl,de			;81af   ; el producto + DE
	ret			;81b0   ; fin de desde_donde_el_color
desde_donde_el_color_2:
	ld bc,(091f1h)		;81b1   ; ancho del dibujo, en medias columnas
	srl c		;81b5   ; entre 2: ancho del dibujo, en medias columnas
	ld b,d			;81b7   ; D a cero: solo cuenta E, a B
	dec c			;81b8
	add hl,bc			;81b9   ; el producto + BC
	sbc hl,de		;81ba   ; el producto - DE
	ret			;81bc   ; fin de desde_donde_el_color

; ----------------------------------------------------------------------
; DATOS pintores: Las 32 rutinas de pintar: con mascara o sin ella, del reves,
;   y en media columna
;   0x81bd..0x81fd  (64 bytes)
DATA_pintores:
	defb 06fh,082h,06fh,082h,082h,082h,082h,082h,096h,082h,096h,082h,0b4h,082h,0b4h,082h	; 81bd  o.o.............
	defb 0d3h,082h,0d3h,082h,0d3h,082h,0d3h,082h,0d3h,082h,0d3h,082h,0d3h,082h,0d3h,082h	; 81cd  ................
	defb 0edh,082h,0d3h,082h,0e0h,082h,0f5h,082h,025h,083h,0ffh,082h,011h,083h,034h,083h	; 81dd  ........%.....4.
	defb 0edh,082h,0d3h,082h,0e0h,082h,0f5h,082h,025h,083h,0ffh,082h,011h,083h,034h,083h	; 81ed  ........%.....4.

; ======================================================================
; CODIGO 0x81fd..0x85ab  (942 bytes)
; ======================================================================


pinta_puntos_y_colores:		; Los dos
	push af			;81fd   ; guarda A y banderas mientras llama a pinta_figura
	push bc			;81fe   ; guarda BC mientras llama a pinta_figura
	call pinta_figura		;81ff   ; elige una de las rutinas de pintar
	pop bc			;8202   ; BC otra vez: si lleva sus colores
	ld a,(091fah)		;8203   ; si lleva sus colores
	or a			;8206   ; si lleva sus colores: es cero?
	jr nz,pinta_puntos_y_colores_1		;8207   ; no: adelante, a 0x8210: donde van los colores en el cuadro
	pop af			;8209   ; A y banderas otra vez: donde van los colores en el cuadro
	ld hl,(091ebh)		;820a   ; donde van los colores en el cuadro
	jp color_igual_3		;820d   ; adelante, a 0x8504: el color, o donde estan
pinta_puntos_y_colores_1:
	pop af			;8210   ; saca A y banderas, que se guardo antes de llegar aqui
	ld de,(091ebh)		;8211   ; donde van los colores en el cuadro
	ld hl,(091e9h)		;8215   ; los colores que tocan
	srl b		;8218   ; B: entre 2
	srl b		;821a   ; B: entre 2
	srl b		;821c   ; B: entre 2
	jp copia_trozo_4		;821e   ; adelante, a 0x84C8
pinta_figura:		; Elige una de las rutinas de pintar
	ld (08259h),a		;8221   ; guarda el ancho, dentro de la instruccion
	exx			;8224   ; cambia al otro juego de registros: si va del reves
	ld a,(091f4h)		;8225   ; si va del reves
	ld de,(091f5h)		;8228   ; si cae en media columna
	sla e		;822c   ; x 2: si cae en media columna
	add a,e			;822e   ; si va del reves + si cae en media columna, byte bajo
	ld e,a			;822f   ; si va del reves + si cae en media columna, a E
	ld a,(091f7h)		;8230   ; si empieza en media columna
	or e			;8233   ; si empieza en media columna, junto con si va del reves + si cae en media
	ld e,a			;8234   ; si empieza en media columna, a E
	ld a,(091f3h)		;8235   ; si va sin mascara
	add a,e			;8238   ; si va sin mascara + si empieza en media columna
	ld de,(091f6h)		;8239   ; si es un dibujo de fondo
	add a,e			;823d   ; si va sin mascara + si empieza en media + si es un dibujo de fondo, byte bajo
	ld e,a			;823e   ; si va sin mascara + si + si es un dibujo de fondo, a E
	ld d,000h		;823f   ; D a cero: solo cuenta E
	sla e		;8241   ; x 2: si es un dibujo de fondo
	ld hl,081bdh		;8243   ; las 32 rutinas de pintar
	add hl,de			;8246   ; las 32 rutinas de pintar + DE
	ld a,(hl)			;8247   ; lee las 32 rutinas de pintar
	ld (0825ch),a		;8248   ; guarda la rutina de pintar, dentro de la instruccion
	inc hl			;824b   ; HL al byte siguiente de las 32 rutinas de pintar
	ld a,(hl)			;824c   ; lee las 32 rutinas de pintar
	ld (0825dh),a		;824d   ; guarda la rutina de pintar, byte alto
	exx			;8250   ; vuelve a los de antes: cada byte de mascara y tinta
	ld ix,0862ch		;8251   ; cada byte de mascara y tinta, pasado a lo que se pinta
pinta_linea:		; Una linea de la figura
	push bc			;8255   ; guarda BC mientras llama a la BIOS
	push hl			;8256   ; guarda HL mientras llama a la BIOS
	push de			;8257   ; guarda DE, que saldra en HL
	ld b,000h		;8258   ; el numero se escribe aqui desde 0x8221
	ex de,hl			;825a   ; HL pasa a DE, y al reves
	call 00000h		;825b   ; BIOS CHKRAM - Tests RAM and sets RAM slot for the system  [alias: STARTUP, RESET, BOOT]
	pop hl			;825e   ; HL, con lo que habia en DE
	ld de,00020h		;825f   ; 32: una fila del mapa mas abajo
	add hl,de			;8262   ; HL + 32: una fila del mapa mas abajo
	ex de,hl			;8263   ; HL pasa a DE, y al reves
	pop hl			;8264   ; HL otra vez, como en 0x8256
	pop bc			;8265   ; BC otra vez, como en 0x8255
	ld a,c			;8266
	add a,l			;8267
	ld l,a			;8268
	jr nc,pinta_linea_1		;8269   ; no: adelante, a 0x826C
	inc h			;826b
pinta_linea_1:
	djnz pinta_linea		;826c   ; repite desde 0x8255, B vueltas
	ret			;826e   ; fin de pinta_linea
pinta_a:		; Media celda con mascara, del derecho
	ld a,(de)			;826f   ; lee el byte que toca
	and 00fh		;8270   ; A: solo los bits de 0x0F
	cpl			;8272
	rlca			;8273   ; A: gira a la izquierda
	rlca			;8274   ; A: gira a la izquierda
	rlca			;8275   ; A: gira a la izquierda
	rlca			;8276   ; A: gira a la izquierda
	and (hl)			;8277
	ld c,a			;8278
	ld a,(de)			;8279   ; lee el byte que toca
	and 0f0h		;827a   ; A: solo los bits de 0xF0
	or c			;827c
	ld (hl),a			;827d   ; lo guarda donde apunta HL
	inc de			;827e   ; DE al byte siguiente, para la proxima
	djnz pinta_a2		;827f   ; repite desde 0x8182, B vueltas: lineas que se quedan fuera por arriba
	ret			;8281   ; fin de pinta_a
pinta_a2:		; La otra media
	ld a,(de)			;8282   ; lee el byte que toca
	and 00fh		;8283   ; A: solo los bits de 0x0F
	cpl			;8285
	and (hl)			;8286
	ld c,a			;8287
pinta_c2:		; La otra media
	ld a,(de)			;8288   ; lee el byte que toca
	rlca			;8289   ; A: gira a la izquierda
	rlca			;828a   ; A: gira a la izquierda
	rlca			;828b   ; A: gira a la izquierda
	rlca			;828c   ; A: gira a la izquierda
	and 00fh		;828d   ; A: solo los bits de 0x0F
	or c			;828f
	ld (hl),a			;8290   ; lo guarda donde apunta HL
	inc de			;8291   ; DE al byte siguiente, para la proxima
	inc hl			;8292   ; HL al byte siguiente, para la proxima
	djnz pinta_a		;8293   ; repite desde 0x826F, B vueltas
	ret			;8295   ; fin de pinta_c2
pinta_b:		; Media celda con mascara, del reves
	ld a,(de)			;8296   ; lee el byte que toca
	ld (0829fh),a		;8297   ; lo escribe dentro de la instruccion de 0x829D
	ld (082abh),a		;829a   ; lo escribe dentro de la instruccion de 0x82A9
	ld a,(ix+000h)		;829d   ; un byte del dibujo
	and 00fh		;82a0   ; un byte del dibujo: solo los bits de 0x0F
	cpl			;82a2
	rlca			;82a3   ; un byte del dibujo: gira a la izquierda
	rlca			;82a4   ; un byte del dibujo: gira a la izquierda
	rlca			;82a5   ; un byte del dibujo: gira a la izquierda
	rlca			;82a6   ; un byte del dibujo: gira a la izquierda
	and (hl)			;82a7   ; un byte del dibujo, solo lo comun con .
	ld c,a			;82a8   ; un byte del dibujo, a C
	ld a,(ix+000h)		;82a9   ; un byte del dibujo
	and 0f0h		;82ac   ; un byte del dibujo: solo los bits de 0xF0
	or c			;82ae   ; un byte del dibujo, junto con un byte del dibujo
	ld (hl),a			;82af   ; lo guarda donde apunta HL: un byte del dibujo
	dec de			;82b0   ; DE, al byte de antes
	djnz pinta_b2		;82b1   ; la otra media celda
	ret			;82b3   ; fin de pinta_b
pinta_b2:		; La otra media
	ld a,(de)			;82b4   ; lee el byte que toca
	ld (082bdh),a		;82b5   ; lo escribe dentro de la instruccion de 0x82BB
	ld (082c5h),a		;82b8   ; lo escribe dentro de la instruccion de 0x82C3
	ld a,(ix+000h)		;82bb   ; un byte del dibujo
	and 00fh		;82be   ; un byte del dibujo: solo los bits de 0x0F
	cpl			;82c0
	and (hl)			;82c1   ; un byte del dibujo, solo lo comun con .
	ld c,a			;82c2   ; un byte del dibujo, a C
	ld a,(ix+000h)		;82c3   ; un byte del dibujo
	rlca			;82c6   ; los bits altos, abajo: un byte del dibujo
	rlca			;82c7   ; los bits altos, abajo: un byte del dibujo
	rlca			;82c8   ; los bits altos, abajo: un byte del dibujo
	rlca			;82c9   ; los bits altos, abajo: un byte del dibujo
	and 00fh		;82ca   ; un byte del dibujo: solo los bits de 0x0F
	or c			;82cc   ; un byte del dibujo, junto con un byte del dibujo
	ld (hl),a			;82cd   ; lo guarda donde apunta HL
	dec de			;82ce   ; DE, al byte de antes
	inc hl			;82cf   ; HL al byte siguiente, para la proxima
	djnz pinta_b		;82d0   ; repite desde 0x8296, B vueltas: un byte del dibujo
	ret			;82d2   ; fin de pinta_b2
pinta_g:		; Encima, corrida y del reves
	ld a,(de)			;82d3   ; lee el byte que toca
	rlca			;82d4   ; A: gira a la izquierda
	rlca			;82d5   ; A: gira a la izquierda
	rlca			;82d6   ; A: gira a la izquierda
	rlca			;82d7   ; A: gira a la izquierda
	and 0f0h		;82d8   ; A: solo los bits de 0xF0
	or (hl)			;82da
	ld (hl),a			;82db   ; lo guarda donde apunta HL
	inc de			;82dc   ; DE al byte siguiente, para la proxima
	djnz pinta_e2		;82dd   ; la otra media celda
	ret			;82df   ; fin de pinta_g
pinta_e2:		; La otra media
	ld a,(de)			;82e0   ; lee el byte que toca
	rlca			;82e1   ; A: gira a la izquierda
	rlca			;82e2   ; A: gira a la izquierda
	rlca			;82e3   ; A: gira a la izquierda
	rlca			;82e4   ; A: gira a la izquierda
	and 00fh		;82e5   ; A: solo los bits de 0x0F
	or (hl)			;82e7
	ld (hl),a			;82e8   ; lo guarda donde apunta HL
	inc hl			;82e9   ; HL al byte siguiente, para la proxima
	djnz pinta_g		;82ea   ; repite desde 0x82D3, B vueltas
	ret			;82ec   ; fin de pinta_e2
pinta_e2_1:
	ld a,(de)			;82ed   ; lee el byte que toca
	and 0f0h		;82ee   ; A: solo los bits de 0xF0
	or (hl)			;82f0
	ld (hl),a			;82f1   ; lo guarda donde apunta HL
	djnz pinta_f2		;82f2   ; la otra media celda
	ret			;82f4   ; fin de pinta_e2
pinta_f2:		; La otra media
	ld a,(de)			;82f5   ; lee el byte que toca
	and 00fh		;82f6   ; A: solo los bits de 0x0F
	or (hl)			;82f8
	ld (hl),a			;82f9   ; lo guarda donde apunta HL
	inc hl			;82fa   ; HL al byte siguiente, para la proxima
	inc de			;82fb   ; DE al byte siguiente, para la proxima
	djnz pinta_e2_1		;82fc   ; repite desde 0x82ED, B vueltas: la otra media celda
	ret			;82fe   ; fin de pinta_f2
pinta_fondo_del_reves:		; Media columna, dada la vuelta
	ld a,(de)			;82ff   ; lee el byte que toca
	ld (08305h),a		;8300   ; lo escribe dentro de la instruccion de 0x8303
	ld a,(ix+000h)		;8303   ; un byte del dibujo
	rlca			;8306   ; los bits altos, abajo: un byte del dibujo
	rlca			;8307   ; los bits altos, abajo: un byte del dibujo
	rlca			;8308   ; los bits altos, abajo: un byte del dibujo
	rlca			;8309   ; los bits altos, abajo: un byte del dibujo
	and 0f0h		;830a   ; un byte del dibujo: solo los bits de 0xF0
	or (hl)			;830c   ; un byte del dibujo, junto con .
	ld (hl),a			;830d   ; lo guarda donde apunta HL
	djnz pinta_fondo_del_reves_2		;830e   ; repite desde 0x8211, B vueltas: donde van los colores en el cuadro
	ret			;8310   ; fin de pinta_fondo_del_reves
pinta_fondo_del_reves_2:		; La otra media
	ld a,(de)			;8311   ; lee el byte que toca
	ld (08317h),a		;8312   ; lo escribe dentro de la instruccion de 0x8315
	ld a,(ix+000h)		;8315   ; un byte del dibujo
	rlca			;8318   ; los bits altos, abajo: un byte del dibujo
	rlca			;8319   ; los bits altos, abajo: un byte del dibujo
	rlca			;831a   ; los bits altos, abajo: un byte del dibujo
	rlca			;831b   ; los bits altos, abajo: un byte del dibujo
	and 00fh		;831c   ; un byte del dibujo: solo los bits de 0x0F
	or (hl)			;831e   ; un byte del dibujo, junto con .
	ld (hl),a			;831f   ; lo guarda donde apunta HL
	dec de			;8320   ; DE, al byte de antes
	inc hl			;8321   ; HL al byte siguiente, para la proxima
	djnz pinta_fondo_del_reves		;8322   ; repite desde 0x82FF, B vueltas: un byte del dibujo
	ret			;8324   ; fin de pinta_fondo_del_reves_2
pinta_fondo_del_reves_3:		; Lo mismo, cuadrado con la columna
	ld a,(de)			;8325   ; lee el byte que toca
	ld (0832bh),a		;8326   ; lo escribe dentro de la instruccion de 0x8329
	ld a,(ix+000h)		;8329   ; un byte del dibujo
	and 0f0h		;832c   ; un byte del dibujo: solo los bits de 0xF0
	or (hl)			;832e   ; un byte del dibujo, junto con .
	ld (hl),a			;832f   ; lo guarda donde apunta HL: un byte del dibujo
	dec de			;8330   ; DE, al byte de antes
	djnz pinta_fondo_del_reves_4		;8331   ; repite desde 0x8234, B vueltas: si va sin mascara
	ret			;8333   ; fin de pinta_fondo_del_reves_3
pinta_fondo_del_reves_4:		; La otra media
	ld a,(de)			;8334   ; lee el byte que toca
	ld (0833ah),a		;8335   ; lo escribe dentro de la instruccion de 0x8338
	ld a,(ix+000h)		;8338   ; un byte del dibujo
	and 00fh		;833b   ; un byte del dibujo: solo los bits de 0x0F
	or (hl)			;833d   ; un byte del dibujo, junto con .
	ld (hl),a			;833e   ; lo guarda donde apunta HL: un byte del dibujo
	inc hl			;833f   ; HL al byte siguiente, para la proxima
	djnz pinta_fondo_del_reves_3		;8340   ; repite desde 0x8325, B vueltas: un byte del dibujo
	ret			;8342   ; fin de pinta_fondo_del_reves_4
borra_el_cuadro:		; Del color de la zona
	ld a,(09726h)		;8343   ; la portada (0) o el juego (1)
	or a			;8346   ; la portada (0) o el juego (1): es cero?
	jr nz,borra_el_cuadro_1		;8347   ; no: adelante, a 0x835F: cuantas lineas de abajo van a oscuras
	ld hl,0ba00h		;8349   ; el final del trozo: 0xBA00
	ld b,090h		;834c   ; 144 vueltas
	ld de,00000h		;834e   ; con que: 0
	call llena_con_la_pila		;8351   ; B veces 32 bytes, a golpe de push
	ld hl,09526h		;8354   ; los colores del cuadro, la ultima fila
	ld b,012h		;8357   ; 18 vueltas
	ld d,021h		;8359
	ld e,d			;835b
	jp llena_con_la_pila		;835c   ; B veces 32 bytes, a golpe de push
borra_el_cuadro_1:
	ld a,(09733h)		;835f   ; cuantas lineas de abajo van a oscuras, en caracteres
	add a,a			;8362   ; x 8: cuantas lineas de abajo van a oscuras
	add a,a			;8363   ; x 8: cuantas lineas de abajo van a oscuras
	add a,a			;8364   ; x 8: cuantas lineas de abajo van a oscuras
	ld b,a			;8365   ; cuantas lineas de abajo van a + cuantas lineas de, a B
	push af			;8366   ; guarda A y banderas mientras llama a llena_con_la_pila
	ld hl,0ba00h		;8367   ; el final del trozo: 0xBA00
	ld de,00000h		;836a   ; con que: 0
	call llena_con_la_pila		;836d   ; B veces 32 bytes, a golpe de push
	pop af			;8370   ; A y banderas otra vez, como en 0x8366
	sub 090h		;8371   ; A - 0x90
	neg		;8373   ; A, con el signo cambiado
	ld b,a			;8375   ; cuantas veces 32 bytes para llena_con_la_pila
	ld de,0ffffh		;8376   ; con que: 0xFFFF
	call llena_con_la_pila		;8379   ; B veces 32 bytes, a golpe de push
	ld hl,09526h		;837c   ; los colores del cuadro, la ultima fila
	ld b,012h		;837f   ; 18 vueltas
	ld d,071h		;8381
	ld e,d			;8383
llena_con_la_pila:		; B veces 32 bytes, a golpe de push
	di			;8384   ; sin interrupciones mientras: la pila, guardada en la propia instruccion
	ld (083a1h),sp		;8385   ; guarda la pila, guardada en la propia instruccion
	ld sp,hl			;8389
llena_con_la_pila_1:
	push de			;838a   ; guarda DE: se saca mas adelante, en otra parte
	push de			;838b   ; guarda DE: se saca mas adelante, en otra parte
	push de			;838c   ; guarda DE: se saca mas adelante, en otra parte
	push de			;838d   ; guarda DE: se saca mas adelante, en otra parte
	push de			;838e   ; guarda DE: se saca mas adelante, en otra parte
	push de			;838f   ; guarda DE: se saca mas adelante, en otra parte
	push de			;8390   ; guarda DE: se saca mas adelante, en otra parte
	push de			;8391   ; guarda DE: se saca mas adelante, en otra parte
	push de			;8392   ; guarda DE: se saca mas adelante, en otra parte
	push de			;8393   ; guarda DE: se saca mas adelante, en otra parte
	push de			;8394   ; guarda DE: se saca mas adelante, en otra parte
	push de			;8395   ; guarda DE: se saca mas adelante, en otra parte
	push de			;8396   ; guarda DE: se saca mas adelante, en otra parte
	push de			;8397   ; guarda DE: se saca mas adelante, en otra parte
	push de			;8398   ; guarda DE: se saca mas adelante, en otra parte
	push de			;8399   ; guarda DE: se saca mas adelante, en otra parte
	djnz llena_con_la_pila_1		;839a   ; repite desde 0x838A, 18 vueltas
	ld (083a4h),sp		;839c   ; lo escribe dentro de la instruccion de 0x83A3
	ld sp,00000h		;83a0   ; el numero se escribe aqui desde 0x8385
	ld hl,00000h		;83a3
	ei			;83a6   ; vuelven las interrupciones, y con ellas la musica
	ret			;83a7   ; fin de llena_con_la_pila
repite_el_dibujo:		; Hasta llenar su rectangulo
	call desde_donde_el_color		;83a8   ; lo mismo, para los colores
	ld de,(091f8h)		;83ab   ; el color, o donde estan
	add hl,de			;83af   ; HL + el color, o donde estan
	ld (091e9h),hl		;83b0   ; guarda los colores que tocan
	ld hl,(091e7h)		;83b3   ; el dibujo que se repite
	ld de,(091c9h)		;83b6   ; columnas que se recortan del trozo
	add hl,de			;83ba   ; el dibujo que se repite + columnas que se recortan del trozo
	ld de,(091cbh)		;83bb   ; lineas que se recortan del trozo
	add hl,de			;83bf   ; el dibujo que se repite + lineas que se recortan del trozo
	ld a,(091cdh)		;83c0   ; ancho del dibujo, en puntos
	ld (091ceh),a		;83c3   ; guarda ancho que falta por llenar
	ld a,(091d3h)		;83c6   ; linea donde se pinta
	ld b,a			;83c9   ; linea donde se pinta, a B
	ld a,(091d1h)		;83ca   ; columna donde se pinta
	ld c,a			;83cd   ; columna donde se pinta, a C
	call dir_en_la_ventana		;83ce   ; DE, la direccion en el cuadro
	ld bc,(091d5h)		;83d1   ; ancho que se ve
repite_el_dibujo_1:
	push de			;83d5   ; guarda DE, que saldra en HL
	push bc			;83d6   ; guarda BC mientras llama a pinta_lo_recortado
	ld a,c			;83d7   ; ancho que se ve, byte bajo, a A
	ex af,af'			;83d8   ; guarda A en el otro juego: alto que se ve
	ld a,(091d7h)		;83d9   ; alto que se ve
	ld b,a			;83dc   ; alto que se ve, a B
	ld a,(091eeh)		;83dd   ; ancho del dibujo que se repite
	ld c,a			;83e0   ; ancho del dibujo que se repite, a C
	ex af,af'			;83e1   ; recupera el A guardado: puntos y colores, de frente o encima
	call pinta_lo_recortado		;83e2   ; puntos y colores, de frente o encima
	pop bc			;83e5   ; BC otra vez: donde van los colores en el cuadro
	ld b,000h		;83e6   ; B a cero: solo cuenta C
	srl c		;83e8   ; entre 2: puntos y colores, de frente o encima
	ld hl,(091ebh)		;83ea   ; donde van los colores en el cuadro
	add hl,bc			;83ed   ; donde van los colores en el cuadro + BC
	ld (091ebh),hl		;83ee   ; guarda donde van los colores en el cuadro
	pop hl			;83f1   ; HL, con lo que habia en DE
	add hl,bc			;83f2   ; HL + BC
	ex de,hl			;83f3   ; HL pasa a DE, y al reves
	ld hl,(091f8h)		;83f4   ; el color, o donde estan
	ld bc,(091e5h)		;83f7   ; lo que se salta de los colores
	add hl,bc			;83fb   ; el color, o donde estan + lo que se salta de los colores
	ld (091e9h),hl		;83fc   ; guarda los colores que tocan
	ld hl,(091e7h)		;83ff   ; el dibujo que se repite
	ld bc,(091cbh)		;8402   ; lineas que se recortan del trozo
	add hl,bc			;8406   ; el dibujo que se repite + lineas que se recortan del trozo
	ld bc,(091eeh)		;8407   ; ancho del dibujo que se repite
	ld a,(091ceh)		;840b   ; ancho que falta por llenar
	or a			;840e   ; ancho que falta por llenar: es cero?
	jr z,repite_el_dibujo_2		;840f   ; si: adelante, a 0x8421: lineas que se quedan fuera por arriba
	sub c			;8411   ; ancho que falta por llenar - ancho del dibujo que se repite
	ld (091ceh),a		;8412   ; guarda ancho que falta por llenar
	jr nc,repite_el_dibujo_1		;8415   ; no: atras, a 0x83D5: alto que se ve
	add a,c			;8417   ; ancho que falta por llenar - ancho del + ancho del dibujo que se repite
	ld c,a			;8418   ; ancho que falta por llenar - + ancho del dibujo, a C
	jr z,repite_el_dibujo_2		;8419   ; si: adelante, a 0x8421: lineas que se quedan fuera por arriba
	xor a			;841b   ; A a cero, para ancho que falta por llenar
	ld (091ceh),a		;841c   ; guarda ancho que falta por llenar
	jr repite_el_dibujo_1		;841f   ; atras, a 0x83D5: alto que se ve
repite_el_dibujo_2:
	ld hl,00000h		;8421
	ld (091e3h),hl		;8424   ; guarda lineas que se quedan fuera por arriba
	ld (091cbh),hl		;8427   ; guarda lineas que se recortan del trozo
	ld bc,(091d7h)		;842a   ; alto que se ve
	ld a,(091d3h)		;842e   ; linea donde se pinta
	add a,c			;8431   ; linea donde se pinta + alto que se ve, byte bajo
	ld (091d3h),a		;8432   ; guarda linea donde se pinta
	ld bc,(091edh)		;8435   ; alto del dibujo que se repite
	ld (091d7h),bc		;8439   ; guarda alto que se ve
	ld a,(091cfh)		;843d   ; alto del dibujo
	or a			;8440   ; alto del dibujo: es cero?
	ret z			;8441   ; sale de repite_el_dibujo si es cero: alto del dibujo
	sub c			;8442   ; alto del dibujo - alto del dibujo que se repite, byte bajo
	ld (091cfh),a		;8443   ; guarda alto del dibujo
	jp nc,repite_el_dibujo		;8446   ; no: hasta llenar su rectangulo
	add a,c			;8449   ; alto del dibujo - alto del dibujo que + alto del dibujo que se repite, byte bajo
	ld (091d7h),a		;844a   ; guarda alto que se ve
	ret z			;844d   ; sale de repite_el_dibujo si es cero: alto que se ve
	xor a			;844e   ; A a cero, para alto del dibujo
	ld (091cfh),a		;844f   ; guarda alto del dibujo
	jp repite_el_dibujo		;8452   ; hasta llenar su rectangulo
pinta_lo_recortado:		; Puntos y colores, de frente o encima
	bit 7,(iy+000h)		;8455   ; mira el bit 7: que dibujo es
	jp nz,pinta_lo_recortado_2		;8459   ; no: adelante, a 0x847F: elige una de las rutinas de pintar
	push af			;845c   ; guarda A y banderas mientras llama a copia_trozo
	push bc			;845d   ; guarda BC mientras llama a copia_trozo
	call copia_trozo		;845e   ; linea a linea, saltando dentro de una tira de LDI
	pop bc			;8461   ; BC otra vez: si lleva sus colores
	srl b		;8462   ; B: entre 2
	srl b		;8464   ; B: entre 2
	srl b		;8466   ; B: entre 2
	ld a,(091fah)		;8468   ; si lleva sus colores
	or a			;846b   ; si lleva sus colores: es cero?
	jr nz,pinta_lo_recortado_1		;846c   ; no: adelante, a 0x8475: donde van los colores en el cuadro
	pop af			;846e   ; A y banderas otra vez: donde van los colores en el cuadro
	ld hl,(091ebh)		;846f   ; donde van los colores en el cuadro
	jp color_igual		;8472   ; todo de un color
pinta_lo_recortado_1:
	pop af			;8475   ; saca A y banderas, que se guardo antes de llegar aqui
	ld de,(091ebh)		;8476   ; donde van los colores en el cuadro
	ld hl,(091e9h)		;847a   ; los colores que tocan
	jr copia_trozo_1		;847d   ; adelante, a 0x84AF
pinta_lo_recortado_2:
	push af			;847f   ; guarda A y banderas mientras llama a pinta_figura
	push bc			;8480   ; guarda BC mientras llama a pinta_figura
	call pinta_figura		;8481   ; elige una de las rutinas de pintar
	pop bc			;8484   ; BC otra vez: si lleva sus colores
	srl b		;8485   ; B: entre 2
	srl b		;8487   ; B: entre 2
	srl b		;8489   ; B: entre 2
	ld a,(091fah)		;848b   ; si lleva sus colores
	or a			;848e   ; si lleva sus colores: es cero?
	jr nz,pinta_lo_recortado_3		;848f   ; no: adelante, a 0x8498: donde van los colores en el cuadro
	pop af			;8491   ; A y banderas otra vez: donde van los colores en el cuadro
	ld hl,(091ebh)		;8492   ; donde van los colores en el cuadro
	jp color_igual		;8495   ; todo de un color
pinta_lo_recortado_3:
	pop af			;8498   ; saca A y banderas, que se guardo antes de llegar aqui
	ld de,(091ebh)		;8499   ; donde van los colores en el cuadro
	ld hl,(091e9h)		;849d   ; los colores que tocan
	jr copia_trozo_4		;84a0   ; adelante, a 0x84C8
copia_trozo:		; Linea a linea, saltando dentro de una tira de LDI
	exx			;84a2   ; cambia al otro juego de registros: 0 vueltas
	ld c,a			;84a3
	ld b,000h		;84a4   ; 0 vueltas
	ld hl,l859dh		;84a6   ; el final de la tira de LDI
	sbc hl,bc		;84a9   ; el final de la tira de LDI - BC
	ld (084b5h),hl		;84ab   ; guarda a donde se entra en la tira de LDI
	exx			;84ae   ; vuelve a los de antes
copia_trozo_1:
	srl c		;84af   ; C: entre 2
copia_trozo_2:
	push bc			;84b1   ; guarda BC mientras llama a la BIOS
	push hl			;84b2   ; guarda HL mientras llama a la BIOS
	push de			;84b3   ; guarda DE, que saldra en HL
	call 00000h		;84b4   ; BIOS CHKRAM - Tests RAM and sets RAM slot for the system  [alias: STARTUP, RESET, BOOT]
	pop hl			;84b7   ; HL, con lo que habia en DE
	ld de,00020h		;84b8   ; 32: una fila del mapa mas abajo
	add hl,de			;84bb   ; HL + 32: una fila del mapa mas abajo
	ex de,hl			;84bc   ; HL pasa a DE, y al reves
	pop hl			;84bd   ; HL otra vez, como en 0x84B2
	pop bc			;84be   ; BC otra vez, como en 0x84B1
	ld a,l			;84bf
	add a,c			;84c0
	ld l,a			;84c1
	jr nc,copia_trozo_3		;84c2   ; no: adelante, a 0x84C5
	inc h			;84c4
copia_trozo_3:
	djnz copia_trozo_2		;84c5   ; repite desde 0x84B1, 256 vueltas
	ret			;84c7   ; fin de copia_trozo
copia_trozo_4:
	srl a		;84c8   ; A: entre 2
	srl c		;84ca   ; C: entre 2
copia_trozo_5:
	push af			;84cc   ; guarda A y banderas: el bucle lo gasta
	push bc			;84cd   ; guarda BC: el bucle lo gasta
	push hl			;84ce   ; guarda HL: el bucle lo gasta
	push de			;84cf   ; guarda DE, que saldra en HL
	ld b,a			;84d0
copia_trozo_6:
	ld a,(hl)			;84d1   ; lee el byte que toca
	cp 001h		;84d2   ; los colores que tocan: 1?
	jr z,copia_trozo_7		;84d4   ; si: adelante, a 0x84D8
	ld a,(hl)			;84d6   ; lee el byte que toca
	ld (de),a			;84d7   ; lo guarda donde apunta DE
copia_trozo_7:
	inc hl			;84d8   ; HL al byte siguiente, para la proxima
	inc de			;84d9   ; DE al byte siguiente, para la proxima
	djnz copia_trozo_6		;84da   ; repite desde 0x84D1, B vueltas
	pop hl			;84dc   ; HL, con lo que habia en DE
	ld de,00020h		;84dd   ; 32: una fila del mapa mas abajo
	add hl,de			;84e0   ; HL + 32: una fila del mapa mas abajo
	ex de,hl			;84e1   ; HL pasa a DE, y al reves
	pop hl			;84e2   ; HL otra vez, como en 0x84CE
	pop bc			;84e3   ; BC otra vez, como en 0x84CD
	ld a,l			;84e4
	add a,c			;84e5
	ld l,a			;84e6
	jr nc,copia_trozo_8		;84e7   ; no: adelante, a 0x84EA
	inc h			;84e9
copia_trozo_8:
	pop af			;84ea   ; A y banderas otra vez, como en 0x84CC
	djnz copia_trozo_5		;84eb   ; repite desde 0x84CC, B vueltas
	ret			;84ed   ; fin de copia_trozo
color_igual:		; Todo de un color
	ld c,b			;84ee
	srl a		;84ef   ; A: entre 2
	ld b,a			;84f1
color_igual_1:
	push bc			;84f2   ; guarda BC: el bucle lo gasta
	push hl			;84f3   ; guarda HL: el bucle lo gasta
	ld a,(091f8h)		;84f4   ; el color, o donde estan
color_igual_2:
	ld (hl),a			;84f7   ; lo guarda donde apunta HL
	inc hl			;84f8   ; HL al byte siguiente, para la proxima
	djnz color_igual_2		;84f9   ; repite desde 0x84F7, B vueltas
	pop hl			;84fb   ; HL otra vez, como en 0x84F3
	ld c,020h		;84fc
	add hl,bc			;84fe   ; HL + BC
	pop bc			;84ff   ; BC otra vez, como en 0x84F2
	dec c			;8500
	jr nz,color_igual_1		;8501   ; no: atras, a 0x84F2: el color, o donde estan
	ret			;8503   ; fin de color_igual
color_igual_3:
	ld c,b			;8504
	ld b,a			;8505
	ld a,(091f8h)		;8506   ; el color, o donde estan
	or a			;8509   ; el color, o donde estan: es cero?
	ret z			;850a   ; sale de color_igual si es cero: el color, o donde estan
	srl b		;850b   ; B: entre 2
	jr c,color_igual_4		;850d   ; si: adelante, a 0x8515: linea donde se pinta
	ld a,(091f5h)		;850f   ; si cae en media columna
	or a			;8512   ; si cae en media columna: es cero?
	jr z,color_igual_5		;8513   ; si: adelante, a 0x8516: linea donde se pinta
color_igual_4:
	inc b			;8515
color_igual_5:
	ld a,(091d3h)		;8516   ; linea donde se pinta
	and 007h		;8519   ; linea donde se pinta: solo los bits de 7
	add a,c			;851b   ; linea donde se pinta + C
	ld c,a			;851c
	and 007h		;851d   ; A: solo los bits de 7
	jr z,color_igual_6		;851f   ; si: adelante, a 0x8523
	ld a,001h		;8521
color_igual_6:
	srl c		;8523   ; C: entre 2
	srl c		;8525   ; C: entre 2
	srl c		;8527   ; C: entre 2
	add a,c			;8529
	ld c,a			;852a
	ld de,(091f8h)		;852b   ; el color, o donde estan
	ld d,e			;852f   ; el color, o donde estan, byte bajo, a D
	ld a,(091f3h)		;8530   ; si va sin mascara
	or a			;8533   ; si va sin mascara: es cero?
	jr z,color_igual_7		;8534   ; si: adelante, a 0x8538
	set 0,d		;8536   ; pone el bit 0 del color, o donde estan, byte bajo
color_igual_7:
	res 0,e		;8538   ; quita el bit 0 de E
color_igual_8:
	push bc			;853a   ; guarda BC: el bucle lo gasta
	push hl			;853b   ; guarda HL: el bucle lo gasta
color_igual_9:
	bit 0,d		;853c   ; bit 0 del color, o donde estan, byte bajo?
	jr z,color_igual_10		;853e   ; no: adelante, a 0x8545
	ld a,(hl)			;8540   ; lee el byte que toca
	and 00fh		;8541   ; donde van los colores en el cuadro: solo los bits de 0x0F
	jr nz,color_igual_11		;8543   ; no: adelante, a 0x854A
color_igual_10:
	ld a,(hl)			;8545   ; lee el byte que toca
	and 00fh		;8546   ; donde van los colores en el cuadro: solo los bits de 0x0F
	or e			;8548   ; donde van los colores en el cuadro, junto con E
	ld (hl),a			;8549   ; lo guarda donde apunta HL
color_igual_11:
	inc hl			;854a   ; HL al byte siguiente, para la proxima
	djnz color_igual_9		;854b   ; repite desde 0x853C, B vueltas
	pop hl			;854d   ; HL otra vez, como en 0x853B
	ld c,020h		;854e
	add hl,bc			;8550   ; HL + BC
	pop bc			;8551   ; BC otra vez, como en 0x853A
	dec c			;8552
	jr nz,color_igual_8		;8553   ; no: atras, a 0x853A
	ret			;8555   ; fin de color_igual
suelto_copia_y_baja:		; Copia ocho bytes y pasa a la fila siguiente; nadie la llama
	push de			;8556   ; guarda DE mientras llama a copia_una_fila
	call copia_una_fila		;8557   ; treinta y dos bytes
	pop de			;855a   ; DE otra vez, como en 0x8556
	inc d			;855b
	ret			;855c   ; fin de suelto_copia_y_baja
copia_una_fila:		; Treinta y dos bytes
	ldi		;855d   ; copia un byte
	ldi		;855f   ; copia un byte
	ldi		;8561   ; copia un byte
	ldi		;8563   ; copia un byte
	ldi		;8565   ; copia un byte
	ldi		;8567   ; copia un byte
	ldi		;8569   ; copia un byte
	ldi		;856b   ; copia un byte
	ldi		;856d   ; copia un byte
	ldi		;856f   ; copia un byte
	ldi		;8571   ; copia un byte
	ldi		;8573   ; copia un byte
	ldi		;8575   ; copia un byte
	ldi		;8577   ; copia un byte
	ldi		;8579   ; copia un byte
	ldi		;857b   ; copia un byte
	ldi		;857d   ; copia un byte
	ldi		;857f   ; copia un byte
	ldi		;8581   ; copia un byte
	ldi		;8583   ; copia un byte
	ldi		;8585   ; copia un byte
	ldi		;8587   ; copia un byte
	ldi		;8589   ; copia un byte
	ldi		;858b   ; copia un byte
copia_ocho:		; Ocho bytes
	ldi		;858d   ; copia un byte
	ldi		;858f   ; copia un byte
	ldi		;8591   ; copia un byte
	ldi		;8593   ; copia un byte
	ldi		;8595   ; copia un byte
	ldi		;8597   ; copia un byte
	ldi		;8599   ; copia un byte
	ldi		;859b   ; copia un byte
L_859D:
	ret			;859d   ; fin de copia_ocho
cuantas_filas_hay:		; El alto, entre ocho
	ld a,(07a72h)		;859e   ; alto de la ventana, en puntos
	srl a		;85a1   ; entre 8: alto de la ventana, en puntos
	srl a		;85a3   ; entre 8: alto de la ventana, en puntos
	srl a		;85a5   ; entre 8: alto de la ventana, en puntos
	ld (085abh),a		;85a7   ; cada numero, con sus bits al reves
	ret			;85aa   ; fin de cuantas_filas_hay

; ----------------------------------------------------------------------
; DATOS bits_del_reves: Cada numero, con sus bits al reves; los dos nibbles
;   por separado
;   0x85ab..0x862c  (129 bytes)
DATA_bits_del_reves:
	defb 000h,010h,018h,014h,01ch,012h,01ah,016h,01eh,011h,019h,015h,01dh,013h,01bh,017h	; 85ab  ................
	defb 01fh,090h,098h,094h,09ch,092h,09ah,096h,09eh,091h,099h,095h,09dh,093h,09bh,097h	; 85bb  ................
	defb 09fh,050h,058h,054h,05ch,052h,05ah,056h,05eh,051h,059h,055h,05dh,053h,05bh,057h	; 85cb  .PXT\RZV^QYU]S[W
	defb 05fh,0d0h,0d8h,0d4h,0dch,0d2h,0dah,0d6h,0deh,0d1h,0d9h,0d5h,0ddh,0d3h,0dbh,0d7h	; 85db  _...............
	defb 0dfh,030h,038h,034h,03ch,032h,03ah,036h,03eh,031h,039h,035h,03dh,033h,03bh,037h	; 85eb  .084<2:6>195=3;7
	defb 03fh,0b0h,0b8h,0b4h,0bch,0b2h,0bah,0b6h,0beh,0b1h,0b9h,0b5h,0bdh,0b3h,0bbh,0b7h	; 85fb  ?...............
	defb 0bfh,070h,078h,074h,07ch,072h,07ah,076h,07eh,071h,079h,075h,07dh,073h,07bh,077h	; 860b  .pxt|rzv~qyu}s{w
	defb 07fh,0f0h,0f8h,0f4h,0fch,0f2h,0fah,0f6h,0feh,0f1h,0f9h,0f5h,0fdh,0f3h,0fbh,0f7h	; 861b  ................
	defb 0ffh	; 862b

; ----------------------------------------------------------------------
; DATOS nibble_a_puntos: Cada byte de mascara y tinta, pasado a lo que se
;   pinta
;   0x862c..0x86ac  (128 bytes)
DATA_nibble_a_puntos:
	defb 000h,008h,004h,00ch,002h,00ah,006h,00eh,001h,009h,005h,00dh,003h,00bh,007h,00fh	; 862c  ................
	defb 080h,088h,084h,08ch,082h,08ah,086h,08eh,081h,089h,085h,08dh,083h,08bh,087h,08fh	; 863c  ................
	defb 040h,048h,044h,04ch,042h,04ah,046h,04eh,041h,049h,045h,04dh,043h,04bh,047h,04fh	; 864c  @HDLBJFNAIEMCKGO
	defb 0c0h,0c8h,0c4h,0cch,0c2h,0cah,0c6h,0ceh,0c1h,0c9h,0c5h,0cdh,0c3h,0cbh,0c7h,0cfh	; 865c  ................
	defb 020h,028h,024h,02ch,022h,02ah,026h,02eh,021h,029h,025h,02dh,023h,02bh,027h,02fh	; 866c   ($,"*&.!)%-#+'/
	defb 0a0h,0a8h,0a4h,0ach,0a2h,0aah,0a6h,0aeh,0a1h,0a9h,0a5h,0adh,0a3h,0abh,0a7h,0afh	; 867c  ................
	defb 060h,068h,064h,06ch,062h,06ah,066h,06eh,061h,069h,065h,06dh,063h,06bh,067h,06fh	; 868c  `hdlbjfnaiemckgo
	defb 0e0h,0e8h,0e4h,0ech,0e2h,0eah,0e6h,0eeh,0e1h,0e9h,0e5h,0edh,0e3h,0ebh,0e7h,0efh	; 869c  ................

; ----------------------------------------------------------------------
; DATOS ordenes_de_musica: Las quince rutinas
;   0x86ac..0x86ca  (30 bytes)
DATA_ordenes_de_musica:
	defb 0a2h,08ah,019h,089h,029h,089h,07ch,08ah,05fh,08ah,085h,08ah,075h,089h,080h,089h	; 86ac  ....).|._...u...
	defb 093h,089h,0a6h,089h,0c8h,089h,0edh,089h,024h,08ah,031h,08ah,0b2h,089h	; 86bc  ........$.1...

; ----------------------------------------------------------------------
; DATOS envolvente_vacia: 0x80: no hace nada
;   0x86ca..0x86cb  (1 bytes)
DATA_envolvente_vacia:
	defb 080h	; 86ca

; ======================================================================
; CODIGO 0x86cb..0x8aac  (993 bytes)
; ======================================================================


pon_musica:		; HL, DE y BC, las tres partituras
	di			;86cb   ; sin interrupciones mientras: el canal A de la musica
	push hl			;86cc   ; guarda HL: el bucle lo gasta
	push de			;86cd   ; guarda DE: el bucle lo gasta
	push bc			;86ce   ; guarda BC: el bucle lo gasta
	ld hl,091feh		;86cf   ; el canal A de la musica
	ld (hl),000h		;86d2   ; 0, en el canal A de la musica
	ld de,091ffh		;86d4   ; el canal A, desde el segundo byte
	ld bc,0004eh		;86d7   ; 78 bytes
	ldir		;86da   ; copia el canal A de la musica en: el canal A, desde el segundo byte
	ld a,038h		;86dc   ; en que canal: 0x38
	ld (0924dh),a		;86de   ; guarda la mezcla del PSG
	pop bc			;86e1   ; BC otra vez, como en 0x86CE
	pop de			;86e2   ; DE otra vez: la partitura HL en el canal A
	pop hl			;86e3   ; HL otra vez: la partitura HL en el canal A
	xor a			;86e4   ; A a cero, para la partitura HL en el canal A
	push af			;86e5   ; guarda A y banderas mientras llama a pon_canal
	call pon_canal		;86e6   ; la partitura HL en el canal A
	pop af			;86e9   ; A y banderas otra vez, como en 0x86E5
	push bc			;86ea   ; BC pasa a BC
	pop bc			;86eb   ; y ya esta en BC
	push de			;86ec   ; DE pasa a HL
	pop hl			;86ed   ; y ya esta en HL
	ld a,001h		;86ee   ; en que canal: 1
	push af			;86f0   ; guarda A y banderas mientras llama a pon_canal
	call pon_canal		;86f1   ; la partitura HL en el canal A
	pop af			;86f4   ; A y banderas otra vez, como en 0x86F0
	push bc			;86f5   ; BC pasa a HL
	pop hl			;86f6   ; y ya esta en HL
	ld a,002h		;86f7   ; en que canal: 2
	push af			;86f9   ; guarda A y banderas mientras llama a pon_canal
	call pon_canal		;86fa   ; la partitura HL en el canal A
	pop af			;86fd   ; A y banderas otra vez, como en 0x86F9
	ei			;86fe   ; vuelven las interrupciones, y con ellas la musica
	ret			;86ff   ; fin de pon_musica
pon_efecto_libre:		; En el primer canal callado
	xor a			;8700   ; A a cero, para Z si el canal A calla
	call esta_libre		;8701   ; Z si el canal A calla
	jp z,pon_canal		;8704   ; si: la partitura HL en el canal A
	inc a			;8707
	call esta_libre		;8708   ; Z si el canal A calla
	jp z,pon_canal		;870b   ; si: la partitura HL en el canal A
	inc a			;870e
	call esta_libre		;870f   ; Z si el canal A calla
	jp z,pon_canal		;8712   ; si: la partitura HL en el canal A
	ret			;8715   ; fin de pon_efecto_libre
esta_libre:		; Z si el canal A calla
	ld c,a			;8716
	or a			;8717   ; A es cero?
	jr z,esta_libre_2		;8718   ; si: adelante, a 0x872B: el canal A de la musica
	dec a			;871a
	jr z,esta_libre_1		;871b   ; si: adelante, a 0x8724: el canal B de la musica
	ld a,(09232h)		;871d   ; el canal C de la musica
	bit 7,a		;8720   ; bit 7 del canal C de la musica?
	ld a,c			;8722
	ret			;8723   ; fin de esta_libre
esta_libre_1:
	ld a,(09218h)		;8724   ; el canal B de la musica
	bit 7,a		;8727   ; bit 7 del canal B de la musica?
	ld a,c			;8729
	ret			;872a   ; fin de esta_libre
esta_libre_2:
	ld a,(091feh)		;872b   ; el canal A de la musica
	bit 7,a		;872e   ; bit 7 del canal A de la musica?
	ld a,c			;8730
	ret			;8731   ; fin de esta_libre
pon_canal:		; La partitura HL en el canal A
	push af			;8732   ; guarda A y banderas: hace falta para otra cosa (el canal A de la musica)
prepara_canal:		; Pone el guion HL en el canal A: envolventes vacias, pila, en marcha
	push ix		;8733   ; guarda IX: hace falta para otra cosa (el canal A de la musica)
	push de			;8735   ; guarda DE: hace falta para otra cosa (el canal A de la musica)
	or a			;8736   ; A es cero?
	jr nz,prepara_canal_1		;8737   ; no: adelante, a 0x8742: el canal B de la musica
	ld ix,091feh		;8739   ; el canal A de la musica
	ld de,0924fh		;873d   ; la pila del canal A
	jr prepara_canal_3		;8740   ; adelante, a 0x8755: la partitura
prepara_canal_1:
	dec a			;8742
	jr nz,prepara_canal_2		;8743   ; no: adelante, a 0x874E: el canal C de la musica
	ld ix,09218h		;8745   ; el canal B de la musica
	ld de,09263h		;8749   ; la pila del canal B
	jr prepara_canal_3		;874c   ; adelante, a 0x8755: la partitura
prepara_canal_2:
	ld ix,09232h		;874e   ; el canal C de la musica
	ld de,09277h		;8752   ; la pila del canal C
prepara_canal_3:
	ld (ix+011h),l		;8755   ; guarda la partitura
	ld (ix+012h),h		;8758   ; guarda la partitura, byte alto
	ld hl,086cah		;875b   ; 0x80
	ld (ix+005h),l		;875e   ; guarda envolvente de volumen
	ld (ix+006h),h		;8761   ; guarda envolvente de volumen, byte alto
	ld (ix+00bh),l		;8764   ; guarda envolvente de tono
	ld (ix+00ch),h		;8767   ; guarda envolvente de tono, byte alto
	ld (ix+013h),e		;876a   ; guarda su pila
	ld (ix+017h),e		;876d   ; guarda fondo de su pila
	ld (ix+014h),d		;8770   ; guarda su pila, byte alto
	ld (ix+018h),d		;8773   ; guarda fondo de su pila, byte alto
	xor a			;8776   ; A a cero, para marcas del canal
	set 7,a		;8777   ; pone el bit 7 de A
	ld (ix+000h),a		;8779   ; guarda marcas del canal
	xor a			;877c   ; A a cero, para cuadros de esta nota
	ld (ix+003h),a		;877d   ; guarda cuadros de esta nota
	ld (ix+004h),a		;8780   ; guarda cuadros de la nota, byte alto
	pop de			;8783   ; DE otra vez, como en 0x8735
	pop ix		;8784   ; IX otra vez, como en 0x8733
	pop af			;8786   ; A y banderas otra vez, como en 0x8732
	ret			;8787   ; fin de prepara_canal
toca:		; Un cuadro de musica: los tres canales, y al PSG
	push ix		;8788   ; guarda IX mientras llama a lleva_canal y al_psg
	ld ix,091feh		;878a   ; el canal A de la musica
	ld a,001h		;878e
	call lleva_canal		;8790   ; un canal
	ld ix,09218h		;8793   ; el canal B de la musica
	ld a,002h		;8797
	call lleva_canal		;8799   ; un canal
	ld ix,09232h		;879c   ; el canal C de la musica
	ld a,003h		;87a0
	call lleva_canal		;87a2   ; un canal
	call al_psg		;87a5   ; tono, volumen y ruido, a los registros
	pop ix		;87a8   ; IX otra vez, como en 0x8788
	ret			;87aa   ; fin de toca
al_psg:		; Tono, volumen y ruido, a los registros
	ld ix,091feh		;87ab   ; el canal A de la musica
	bit 6,(ix+000h)		;87af   ; en silencio?
	jr nz,al_psg_1		;87b3   ; si: adelante, a 0x87CD: el canal B de la musica
	ld a,00ah		;87b5   ; registro del PSG: 0x0A
	ld c,(ix+015h)		;87b7   ; volumen
	call al_chip		;87ba   ; el registro A del PSG, con C
	ld a,004h		;87bd   ; registro del PSG: 4
	ld c,(ix+001h)		;87bf   ; periodo
	call al_chip		;87c2   ; el registro A del PSG, con C
	ld a,005h		;87c5   ; registro del PSG: 5
	ld c,(ix+002h)		;87c7   ; periodo, byte alto
	call al_chip		;87ca   ; el registro A del PSG, con C
al_psg_1:
	ld ix,09218h		;87cd   ; el canal B de la musica
	bit 6,(ix+000h)		;87d1   ; en silencio?
	jr nz,al_psg_2		;87d5   ; si: adelante, a 0x87EF: el canal C de la musica
	ld a,009h		;87d7   ; registro del PSG: 9
	ld c,(ix+015h)		;87d9   ; volumen
	call al_chip		;87dc   ; el registro A del PSG, con C
	ld a,002h		;87df   ; registro del PSG: 2
	ld c,(ix+001h)		;87e1   ; periodo
	call al_chip		;87e4   ; el registro A del PSG, con C
	ld a,003h		;87e7   ; registro del PSG: 3
	ld c,(ix+002h)		;87e9   ; periodo, byte alto
	call al_chip		;87ec   ; el registro A del PSG, con C
al_psg_2:
	ld ix,09232h		;87ef   ; el canal C de la musica
	bit 6,(ix+000h)		;87f3   ; en silencio?
	jr nz,al_psg_3		;87f7   ; si: adelante, a 0x8811: la mezcla del PSG
	ld a,008h		;87f9   ; registro del PSG: 8
	ld c,(ix+015h)		;87fb   ; volumen
	call al_chip		;87fe   ; el registro A del PSG, con C
	ld a,000h		;8801   ; registro del PSG: 0
	ld c,(ix+001h)		;8803   ; periodo
	call al_chip		;8806   ; el registro A del PSG, con C
	ld a,001h		;8809   ; registro del PSG: 1
	ld c,(ix+002h)		;880b   ; periodo, byte alto
	call al_chip		;880e   ; el registro A del PSG, con C
al_psg_3:
	ld a,(0924dh)		;8811   ; la mezcla del PSG
	ld c,a			;8814   ; la mezcla del PSG, a C
	ld a,007h		;8815   ; registro del PSG: 7
	call al_chip		;8817   ; el registro A del PSG, con C
	ld a,(0924ch)		;881a   ; periodo del ruido, si ha cambiado
	bit 7,a		;881d   ; bit 7 de periodo del ruido, si ha cambiado?
	ret z			;881f   ; sale de al_psg si es cero: periodo del ruido, si ha cambiado
	res 7,a		;8820   ; quita el bit 7 de periodo del ruido, si ha cambiado
	ld (0924ch),a		;8822   ; guarda periodo del ruido, si ha cambiado
	ld c,a			;8825   ; periodo del ruido, si ha cambiado, a C
	ld a,006h		;8826   ; registro del PSG: 6
	call al_chip		;8828   ; el registro A del PSG, con C
	ret			;882b   ; fin de al_psg
lleva_canal:		; Un canal: la nota que suena, o la orden siguiente
	bit 7,(ix+000h)		;882c   ; sonando?
	jr nz,lleva_canal_1		;8830   ; si: adelante, a 0x8837: que canal se esta llevando
	set 6,(ix+000h)		;8832   ; pone la marca: en silencio
	ret			;8836   ; fin de lleva_canal
lleva_canal_1:
	ld (0924eh),a		;8837   ; guarda que canal se esta llevando
	ld c,(ix+003h)		;883a   ; cuadros de esta nota
	ld b,(ix+004h)		;883d   ; cuadros de la nota, byte alto
	ld a,c			;8840   ; cuadros de esta nota, a A
	or b			;8841   ; cuadros de esta nota, junto con cuadros de la nota, byte alto
	jr z,lleva_canal_2		;8842   ; si: adelante, a 0x8852: partitura acabada
	dec bc			;8844   ; BC, al byte de antes
	ld (ix+003h),c		;8845   ; guarda cuadros de esta nota
	ld (ix+004h),b		;8848   ; guarda cuadros de la nota, byte alto
	call mueve_volumen		;884b   ; un paso de la envolvente de volumen
	call mueve_tono		;884e   ; un paso de la envolvente de tono
	ret			;8851   ; fin de lleva_canal
lleva_canal_2:
	bit 0,(ix+000h)		;8852   ; partitura acabada?
	jr nz,lleva_canal_3		;8856   ; si: adelante, a 0x885D: quita la marca: partitura acabada
	call lee_partitura		;8858   ; la orden o la nota siguiente
	jr lleva_canal_2		;885b   ; atras, a 0x8852: partitura acabada
lleva_canal_3:
	res 0,(ix+000h)		;885d   ; quita la marca: partitura acabada
	ret			;8861   ; fin de lleva_canal
mueve_volumen:		; Un paso de la envolvente de volumen
	bit 1,(ix+000h)		;8862   ; envolvente de volumen acabada?
	ret nz			;8866   ; si: sale de mueve_volumen
	ld a,(ix+009h)		;8867   ; cuadros hasta el paso de volumen
	or a			;886a   ; cuadros hasta el paso de volumen: es cero?
	jr z,mueve_volumen_1		;886b   ; si: adelante, a 0x8871: cada cuantos cuadros, el volumen
	dec (ix+009h)		;886d   ; cuadros hasta el paso de volumen, uno menos
	ret			;8870   ; fin de mueve_volumen
mueve_volumen_1:
	ld a,(ix+00ah)		;8871   ; cada cuantos cuadros, el volumen
	ld (ix+009h),a		;8874   ; guarda cuadros hasta el paso de volumen
	ld l,(ix+007h)		;8877   ; por donde va la de volumen
	ld h,(ix+008h)		;887a   ; por donde va, byte alto
	ld a,080h		;887d
	cp (hl)			;887f
	jr nz,mueve_volumen_2		;8880   ; no: adelante, a 0x888C: pone la marca: envolvente de volumen acabada
	ld l,(ix+005h)		;8882   ; envolvente de volumen
	ld h,(ix+006h)		;8885   ; envolvente de volumen, byte alto
	cp (hl)			;8888
	ret z			;8889   ; sale de mueve_volumen si es igual
	jr mueve_volumen_3		;888a   ; adelante, a 0x8896: por donde va la de volumen
mueve_volumen_2:
	ld a,081h		;888c
	cp (hl)			;888e
	jr nz,mueve_volumen_3		;888f   ; no: adelante, a 0x8896: por donde va la de volumen
	set 1,(ix+000h)		;8891   ; pone la marca: envolvente de volumen acabada
	ret			;8895   ; fin de mueve_volumen
mueve_volumen_3:
	ld c,(hl)			;8896
	inc hl			;8897   ; HL al byte siguiente, para la proxima
	ld (ix+007h),l		;8898   ; guarda por donde va la de volumen
	ld (ix+008h),h		;889b   ; guarda por donde va, byte alto
	ld a,(ix+015h)		;889e   ; volumen
	add a,c			;88a1   ; volumen + C
	ld c,a			;88a2
	bit 7,a		;88a3   ; bit 7 de A?
	jr z,mueve_volumen_4		;88a5   ; no: adelante, a 0x88A8: volumen
	xor a			;88a7   ; A a cero, para volumen
mueve_volumen_4:
	ld (ix+015h),a		;88a8   ; guarda volumen
	ret			;88ab   ; fin de mueve_volumen
mueve_tono:		; Un paso de la envolvente de tono
	bit 2,(ix+000h)		;88ac   ; envolvente de tono acabada?
	ret nz			;88b0   ; si: sale de mueve_tono
	ld a,(ix+00fh)		;88b1   ; cuadros hasta el paso de tono
	or a			;88b4   ; cuadros hasta el paso de tono: es cero?
	jr z,mueve_tono_1		;88b5   ; si: adelante, a 0x88BB: cada cuantos cuadros, el tono
	dec (ix+00fh)		;88b7   ; cuadros hasta el paso de tono, uno menos
	ret			;88ba   ; fin de mueve_tono
mueve_tono_1:
	ld a,(ix+010h)		;88bb   ; cada cuantos cuadros, el tono
	ld (ix+00fh),a		;88be   ; guarda cuadros hasta el paso de tono
	ld l,(ix+00dh)		;88c1   ; por donde va la de tono
	ld h,(ix+00eh)		;88c4   ; por donde va, byte alto
	ld a,080h		;88c7
	cp (hl)			;88c9
	jr nz,mueve_tono_2		;88ca   ; no: adelante, a 0x88D6: pone la marca: envolvente de tono acabada
	ld l,(ix+00bh)		;88cc   ; envolvente de tono
	ld h,(ix+00ch)		;88cf   ; envolvente de tono, byte alto
	cp (hl)			;88d2
	ret z			;88d3   ; sale de mueve_tono si es igual
	jr mueve_tono_3		;88d4   ; adelante, a 0x88E0: por donde va la de tono
mueve_tono_2:
	ld a,081h		;88d6
	cp (hl)			;88d8
	jr nz,mueve_tono_3		;88d9   ; no: adelante, a 0x88E0: por donde va la de tono
	set 2,(ix+000h)		;88db   ; pone la marca: envolvente de tono acabada
	ret			;88df   ; fin de mueve_tono
mueve_tono_3:
	ld c,(hl)			;88e0
	inc hl			;88e1   ; HL al byte siguiente, para la proxima
	ld (ix+00dh),l		;88e2   ; guarda por donde va la de tono
	ld (ix+00eh),h		;88e5   ; guarda por donde va, byte alto
	ld l,(ix+001h)		;88e8   ; periodo
	ld h,(ix+002h)		;88eb   ; periodo, byte alto
	ld b,000h		;88ee   ; B a cero: solo cuenta C
	bit 7,c		;88f0   ; bit 7 de C?
	jr z,mueve_tono_4		;88f2   ; no: adelante, a 0x88F5: periodo
	dec b			;88f4   ; B a cero: solo cuenta C - 1
mueve_tono_4:
	add hl,bc			;88f5   ; HL + BC
	ld (ix+001h),l		;88f6   ; guarda periodo
	ld (ix+002h),h		;88f9   ; guarda periodo, byte alto
	ret			;88fc   ; fin de mueve_tono
lee_partitura:		; La orden o la nota siguiente
	ld l,(ix+011h)		;88fd   ; la partitura
	ld h,(ix+012h)		;8900   ; la partitura, byte alto
	ld e,(hl)			;8903
	ld d,000h		;8904
	bit 7,e		;8906   ; bit 7 de E?
	jr nz,lee_partitura_1		;8908   ; si: adelante, a 0x890D: las quince rutinas
	dec hl			;890a   ; HL, al byte de antes
	ld e,084h		;890b
lee_partitura_1:
	res 7,e		;890d   ; quita el bit 7 de E
	push hl			;890f   ; guarda HL: hace falta para otra cosa (las quince rutinas)
	ld hl,086ach		;8910   ; las quince rutinas
	add hl,de			;8913   ; las quince rutinas + DE
	ld e,(hl)			;8914   ; E, byte bajo de las quince rutinas
	inc hl			;8915   ; HL al byte siguiente de las quince rutinas
	ld d,(hl)			;8916   ; D, byte alto de las quince rutinas
	ex de,hl			;8917   ; HL pasa a DE: las quince rutinas
	jp (hl)			;8918   ; salta a donde diga HL
orden_salta:		; La partitura sigue en otro sitio
	pop hl			;8919   ; HL otra vez, como en 0x890F
	inc hl			;891a   ; HL al byte siguiente, que es el que toca
	ld e,(hl)			;891b   ; E, byte bajo de la direccion leida
	inc hl			;891c   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;891d   ; D, byte alto: la partitura
	inc hl			;891e   ; HL al byte siguiente, para la proxima
	ex de,hl			;891f   ; HL pasa a DE, y al reves
	ld (ix+011h),l		;8920   ; guarda la partitura
	ld (ix+012h),h		;8923   ; guarda la partitura, byte alto
	jp guarda_vuelta		;8926   ; guarda DE en la pila del canal
orden_periodo:		; Una nota con su periodo y su duracion
	pop hl			;8929   ; saca HL, que se guardo antes de llegar aqui
	ld (ix+000h),081h		;892a   ; marcas del canal: 0x81
	inc hl			;892e   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;892f
	inc hl			;8930   ; HL al byte siguiente, que es el que toca
	ld e,(hl)			;8931
	ld (ix+001h),e		;8932   ; guarda periodo
	ld (ix+002h),d		;8935   ; guarda periodo, byte alto
	inc hl			;8938   ; HL al byte siguiente, que es el que toca
	ld e,(hl)			;8939   ; E, byte bajo: cuadros de esta nota
	inc hl			;893a   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;893b   ; D, byte alto: cuadros de esta nota
	dec de			;893c   ; DE, al byte de antes
	ld (ix+003h),e		;893d   ; guarda cuadros de esta nota
	ld (ix+004h),d		;8940   ; guarda cuadros de la nota, byte alto
	ld a,(ix+016h)		;8943   ; volumen de salida
	bit 7,a		;8946   ; bit 7 de volumen de salida?
	jr z,orden_periodo_1		;8948   ; no: adelante, a 0x894B: volumen
	xor a			;894a   ; A a cero, para volumen
orden_periodo_1:
	ld (ix+015h),a		;894b   ; guarda volumen
	ld e,(ix+005h)		;894e   ; envolvente de volumen
	ld d,(ix+006h)		;8951   ; envolvente de volumen, byte alto
	ld (ix+007h),e		;8954   ; guarda por donde va la de volumen
	ld (ix+008h),d		;8957   ; guarda por donde va, byte alto
	ld a,(ix+00ah)		;895a   ; cada cuantos cuadros, el volumen
	ld (ix+009h),a		;895d   ; guarda cuadros hasta el paso de volumen
	ld e,(ix+00bh)		;8960   ; envolvente de tono
	ld d,(ix+00ch)		;8963   ; envolvente de tono, byte alto
	ld (ix+00dh),e		;8966   ; guarda por donde va la de tono
	ld (ix+00eh),d		;8969   ; guarda por donde va, byte alto
	ld a,(ix+010h)		;896c   ; cada cuantos cuadros, el tono
	ld (ix+00fh),a		;896f   ; guarda cuadros hasta el paso de tono
	jp orden_volumen_2_1		;8972   ; adelante, a 0x89FA: la partitura
orden_periodo_2:
	pop hl			;8975   ; saca HL, que se guardo antes de llegar aqui
	inc hl			;8976   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;8977   ; lee el byte que toca
	or 080h		;8978   ; A, con los bits de 0x80 puestos
	ld (0924ch),a		;897a   ; guarda periodo del ruido, si ha cambiado
	jp orden_volumen_2_1		;897d   ; adelante, a 0x89FA: la partitura
orden_volumen:		; La envolvente de volumen, y su paso
	pop hl			;8980   ; saca HL, que se guardo antes de llegar aqui
	inc hl			;8981   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;8982   ; lee el byte que toca: cada cuantos cuadros, el volumen
	ld (ix+00ah),a		;8983   ; guarda cada cuantos cuadros, el volumen
	inc hl			;8986   ; HL al byte siguiente, que es el que toca
	ld e,(hl)			;8987   ; E, byte bajo: envolvente de volumen
	inc hl			;8988   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;8989   ; D, byte alto: envolvente de volumen
	ld (ix+005h),e		;898a   ; guarda envolvente de volumen
	ld (ix+006h),d		;898d   ; guarda envolvente de volumen, byte alto
	jp orden_volumen_2_1		;8990   ; adelante, a 0x89FA: la partitura
orden_tono:		; La envolvente de tono, y su paso
	pop hl			;8993   ; saca HL, que se guardo antes de llegar aqui
	inc hl			;8994   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;8995   ; lee el byte que toca: cada cuantos cuadros, el tono
	ld (ix+010h),a		;8996   ; guarda cada cuantos cuadros, el tono
	inc hl			;8999   ; HL al byte siguiente, que es el que toca
	ld e,(hl)			;899a   ; E, byte bajo: envolvente de tono
	inc hl			;899b   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;899c   ; D, byte alto: envolvente de tono
	ld (ix+00bh),e		;899d   ; guarda envolvente de tono
	ld (ix+00ch),d		;89a0   ; guarda envolvente de tono, byte alto
	jp orden_volumen_2_1		;89a3   ; adelante, a 0x89FA: la partitura
orden_sigue:		; La partitura sigue en la direccion que viene
	pop hl			;89a6   ; saca HL, que se guardo antes de llegar aqui
	inc hl			;89a7   ; HL al byte siguiente, que es el que toca
	ld e,(hl)			;89a8   ; E, byte bajo: la partitura
	inc hl			;89a9   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;89aa   ; D, byte alto: la partitura
	ld (ix+011h),e		;89ab   ; guarda la partitura
	ld (ix+012h),d		;89ae   ; guarda la partitura, byte alto
	ret			;89b1   ; fin de orden_sigue
orden_sale:		; Sale de la repeticion en la ultima vuelta
	call saca_cuenta		;89b2   ; saca B de la pila del canal
	call saca_vuelta		;89b5   ; saca DE de la pila del canal
	dec b			;89b8
	jr z,orden_sigue		;89b9   ; si: la partitura sigue en la direccion que viene
	inc b			;89bb
	call guarda_vuelta		;89bc   ; guarda DE en la pila del canal
	call guarda_cuenta		;89bf   ; guarda B en la pila del canal
	pop hl			;89c2   ; saca HL, que se guardo antes de llegar aqui
	inc hl			;89c3   ; HL al byte siguiente, para la proxima
	inc hl			;89c4   ; HL al byte siguiente, para la proxima
	jp orden_volumen_2_1		;89c5   ; adelante, a 0x89FA: la partitura
orden_vuelve:		; Vuelve de un trozo; sin trozo, se acaba
	pop hl			;89c8   ; saca HL, que se guardo antes de llegar aqui
	ld l,(ix+013h)		;89c9   ; su pila
	ld h,(ix+014h)		;89cc   ; su pila, byte alto
	ld e,(ix+017h)		;89cf   ; fondo de su pila
	ld d,(ix+018h)		;89d2   ; fondo de su pila, byte alto
	or a			;89d5   ; sin acarreo, para restar bien
	sbc hl,de		;89d6   ; HL - DE
	jr z,orden_vuelve_1		;89d8   ; si: adelante, a 0x89E4: marcas del canal: 1
	call saca_vuelta		;89da   ; saca DE de la pila del canal
	ld (ix+011h),e		;89dd   ; guarda la partitura
	ld (ix+012h),d		;89e0   ; guarda la partitura, byte alto
	ret			;89e3   ; fin de orden_vuelve
orden_vuelve_1:
	ld (ix+000h),001h		;89e4   ; marcas del canal: 1
	ld (ix+015h),000h		;89e8   ; volumen, a cero
	ret			;89ec   ; fin de orden_vuelve
orden_vuelve_2:
	pop hl			;89ed   ; saca HL, que se guardo antes de llegar aqui
	inc hl			;89ee   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;89ef   ; lee el byte que toca
	inc hl			;89f0   ; HL al byte siguiente, que es el que toca
	ld c,(hl)			;89f1   ; valor para al_chip
	push hl			;89f2   ; guarda HL: se saca mas adelante, en otra parte
	call al_chip		;89f3   ; el registro A del PSG, con C
	jp orden_volumen_2		;89f6   ; la envolvente de volumen, y su paso
orden_volumen_2:		; La envolvente de volumen, y su paso
	pop hl			;89f9   ; saca HL, que se guardo antes de llegar aqui
orden_volumen_2_1:
	inc hl			;89fa   ; HL al byte siguiente, para la proxima
	ld (ix+011h),l		;89fb   ; guarda la partitura
	ld (ix+012h),h		;89fe   ; guarda la partitura, byte alto
	ret			;8a01   ; fin de orden_volumen_2
guarda_vuelta:		; Guarda DE en la pila del canal
	ld l,(ix+013h)		;8a02   ; su pila
	ld h,(ix+014h)		;8a05   ; su pila, byte alto
	ld (hl),e			;8a08
	inc hl			;8a09   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;8a0a
	inc hl			;8a0b   ; HL al byte siguiente, para la proxima
	ld (ix+013h),l		;8a0c   ; guarda su pila
	ld (ix+014h),h		;8a0f   ; guarda su pila, byte alto
	ret			;8a12   ; fin de guarda_vuelta
saca_vuelta:		; Saca DE de la pila del canal
	ld l,(ix+013h)		;8a13   ; su pila
	ld h,(ix+014h)		;8a16   ; su pila, byte alto
	dec hl			;8a19   ; HL, al byte de antes
	ld d,(hl)			;8a1a
	dec hl			;8a1b   ; HL, al byte de antes
	ld e,(hl)			;8a1c
	ld (ix+013h),l		;8a1d   ; guarda su pila
	ld (ix+014h),h		;8a20   ; guarda su pila, byte alto
	ret			;8a23   ; fin de saca_vuelta
saca_vuelta_1:
	pop hl			;8a24   ; saca HL, que se guardo antes de llegar aqui
	inc hl			;8a25   ; HL al byte siguiente, que es el que toca
	ld b,(hl)			;8a26
	ex de,hl			;8a27   ; HL pasa a DE, y al reves
	call guarda_vuelta		;8a28   ; guarda DE en la pila del canal
	call guarda_cuenta		;8a2b   ; guarda B en la pila del canal
	ex de,hl			;8a2e   ; HL pasa a DE: B en la pila del canal
	jr orden_volumen_2_1		;8a2f   ; atras, a 0x89FA: la partitura
orden_otra_vez:		; Otra vuelta de la repeticion
	call saca_cuenta		;8a31   ; saca B de la pila del canal
	call saca_vuelta		;8a34   ; saca DE de la pila del canal
	dec b			;8a37
	jr z,orden_volumen_2		;8a38   ; si: la envolvente de volumen, y su paso
	pop hl			;8a3a   ; saca HL, que se guardo antes de llegar aqui
	ld l,e			;8a3b
	ld h,d			;8a3c
	push hl			;8a3d   ; guarda HL: se saca mas adelante, en otra parte
	call guarda_vuelta		;8a3e   ; guarda DE en la pila del canal
	call guarda_cuenta		;8a41   ; guarda B en la pila del canal
	jr orden_volumen_2		;8a44   ; la envolvente de volumen, y su paso
guarda_cuenta:		; Guarda B en la pila del canal
	ld l,(ix+013h)		;8a46   ; su pila
	ld h,(ix+014h)		;8a49   ; su pila, byte alto
	ld (hl),b			;8a4c
	inc hl			;8a4d   ; HL al byte siguiente, para la proxima
	jr saca_cuenta_1		;8a4e   ; adelante, a 0x8A58: su pila
saca_cuenta:		; Saca B de la pila del canal
	ld l,(ix+013h)		;8a50   ; su pila
	ld h,(ix+014h)		;8a53   ; su pila, byte alto
	dec hl			;8a56   ; HL, al byte de antes
	ld b,(hl)			;8a57
saca_cuenta_1:
	ld (ix+013h),l		;8a58   ; guarda su pila
	ld (ix+014h),h		;8a5b   ; guarda su pila, byte alto
	ret			;8a5e   ; fin de saca_cuenta
saca_cuenta_2:
	ld hl,0924dh		;8a5f   ; la mezcla del PSG
	ld a,(0924eh)		;8a62   ; que canal se esta llevando
	cp 003h		;8a65   ; que canal se esta llevando: 3?
	jr nz,saca_cuenta_3		;8a67   ; no: adelante, a 0x8A6E
	res 3,(hl)		;8a69   ; quita el bit 3 de la mezcla del PSG
	jp orden_volumen_2		;8a6b   ; la envolvente de volumen, y su paso
saca_cuenta_3:
	cp 002h		;8a6e   ; que canal se esta llevando: 2?
	jr nz,saca_cuenta_4		;8a70   ; no: adelante, a 0x8A77
	res 4,(hl)		;8a72   ; quita el bit 4 de la mezcla del PSG
	jp orden_volumen_2		;8a74   ; la envolvente de volumen, y su paso
saca_cuenta_4:
	res 5,(hl)		;8a77   ; quita el bit 5 de la mezcla del PSG
	jp orden_volumen_2		;8a79   ; la envolvente de volumen, y su paso
saca_cuenta_5:
	pop hl			;8a7c   ; saca HL, que se guardo antes de llegar aqui
	inc hl			;8a7d   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;8a7e   ; lee el byte que toca: volumen de salida
	ld (ix+016h),a		;8a7f   ; guarda volumen de salida
	jp orden_volumen_2_1		;8a82   ; atras, a 0x89FA: la partitura
saca_cuenta_6:
	ld hl,0924dh		;8a85   ; la mezcla del PSG
	ld a,(0924eh)		;8a88   ; que canal se esta llevando
	cp 003h		;8a8b   ; que canal se esta llevando: 3?
	jr nz,saca_cuenta_7		;8a8d   ; no: adelante, a 0x8A94
	set 3,(hl)		;8a8f   ; pone el bit 3 de la mezcla del PSG
	jp orden_volumen_2		;8a91   ; la envolvente de volumen, y su paso
saca_cuenta_7:
	cp 002h		;8a94   ; que canal se esta llevando: 2?
	jr nz,saca_cuenta_8		;8a96   ; no: adelante, a 0x8A9D
	set 4,(hl)		;8a98   ; pone el bit 4 de la mezcla del PSG
	jp orden_volumen_2		;8a9a   ; la envolvente de volumen, y su paso
saca_cuenta_8:
	set 5,(hl)		;8a9d   ; pone el bit 5 de la mezcla del PSG
	jp orden_volumen_2		;8a9f   ; la envolvente de volumen, y su paso
orden_fin:		; Se acaba la partitura
	pop hl			;8aa2   ; saca HL, que se guardo antes de llegar aqui
	ld (ix+000h),001h		;8aa3   ; marcas del canal: 1
	ld (ix+015h),000h		;8aa7   ; volumen, a cero
	ret			;8aab   ; fin de orden_fin

; ----------------------------------------------------------------------
; DATOS h_timi_la_direccion: H.TIMI, la direccion
;   0x8aac..0x8aae  (2 bytes)
DATA_h_timi_la_direccion:
	defb 000h,000h	; 8aac

; ======================================================================
; CODIGO 0x8aae..0x8b50  (162 bytes)
; ======================================================================


la_interrupcion:		; Guarda todo y llama a la rutina 0x0038 de la BIOS
	di			;8aae   ; sin interrupciones: va a usar la pila o el VDP
interrupcion:		; Guarda todo y llama a la rutina 0x0038 de la BIOS
	push ix		;8aaf   ; guarda IX mientras llama a llama_bios
	push iy		;8ab1   ; guarda IY mientras llama a llama_bios
	push hl			;8ab3   ; guarda HL mientras llama a llama_bios
	push bc			;8ab4   ; guarda BC mientras llama a llama_bios
	push de			;8ab5   ; guarda DE mientras llama a llama_bios
	push af			;8ab6   ; guarda A y banderas mientras llama a llama_bios
	exx			;8ab7   ; cambia al otro juego de registros
	push hl			;8ab8   ; guarda HL mientras llama a llama_bios
	push bc			;8ab9   ; guarda BC mientras llama a llama_bios
	push de			;8aba   ; guarda DE mientras llama a llama_bios
	ex af,af'			;8abb   ; guarda A en el otro juego: la rutina IX de la BIOS
	push af			;8abc   ; guarda A y banderas mientras llama a llama_bios
	ld ix,00038h		;8abd
	call llama_bios		;8ac1   ; la rutina IX de la BIOS
	pop af			;8ac4   ; A y banderas otra vez, como en 0x8ABC
	ex af,af'			;8ac5   ; recupera el A guardado
	pop de			;8ac6   ; DE otra vez, como en 0x8ABA
	pop bc			;8ac7   ; BC otra vez, como en 0x8AB9
	pop hl			;8ac8   ; HL otra vez, como en 0x8AB8
	exx			;8ac9   ; vuelve a los de antes
	pop af			;8aca   ; A y banderas otra vez, como en 0x8AB6
	pop de			;8acb   ; DE otra vez, como en 0x8AB5
	pop bc			;8acc   ; BC otra vez, como en 0x8AB4
	pop hl			;8acd   ; HL otra vez, como en 0x8AB3
	pop iy		;8ace   ; IY otra vez, como en 0x8AB1
	pop ix		;8ad0   ; IX otra vez, como en 0x8AAF
	ret			;8ad2   ; fin de interrupcion
suelto_quita_gancho:		; Devolveria el gancho a la BIOS; nadie la llama
	di			;8ad3   ; sin interrupciones mientras: H.TIMI: el gancho de la interrupcion
	ld hl,08f74h		;8ad4
	ld de,0fd9fh		;8ad7   ; H.TIMI: el gancho de la interrupcion
	ld bc,00005h		;8ada   ; 5 bytes
	ldir		;8add   ; copia BC bytes de HL a DE en: H.TIMI: el gancho de la interrupcion
	ret			;8adf   ; fin de suelto_quita_gancho
cada_cuadro:		; Cuenta el cuadro y lleva la musica
	ld a,(091b3h)		;8ae0   ; cuadros que han pasado
	inc a			;8ae3   ; cuadros que han pasado + 1
	ld (091b3h),a		;8ae4   ; guarda cuadros que han pasado
	call toca		;8ae7   ; un cuadro de musica
	jp cuenta_cuadros		;8aea   ; en cada interrupcion
lee_mando:		; Teclas y palancas, a la vez
	ld hl,04754h		;8aed   ; fila, tecla y mando, de tres en tres
	ld e,000h		;8af0
	call lee_teclas		;8af2   ; C, las teclas de la lista HL
	push bc			;8af5   ; guarda BC mientras llama a lee_palancas
	call lee_palancas		;8af6   ; las dos palancas y el cursor
	pop bc			;8af9   ; BC otra vez: las teclas de ahora
	or c			;8afa   ; la palanca, junto con C
	ld (091a3h),a		;8afb   ; guarda las teclas de ahora
	ret			;8afe   ; fin de lee_mando
lee_teclas:		; C, las teclas de la lista HL
	ld c,000h		;8aff
	ld b,(hl)			;8b01
lee_teclas_1:
	push de			;8b02   ; guarda DE mientras llama a fila_del_teclado
	inc hl			;8b03   ; HL al byte siguiente, que es el que toca
	ld e,(hl)			;8b04   ; bit de la tecla para fila_del_teclado
	inc hl			;8b05   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;8b06   ; lee el byte que toca
	inc hl			;8b07   ; HL al byte siguiente, para la proxima
	push bc			;8b08   ; guarda BC mientras llama a fila_del_teclado
	push hl			;8b09   ; guarda HL mientras llama a fila_del_teclado
	call fila_del_teclado		;8b0a   ; A, las teclas de esa fila que se miran
	pop hl			;8b0d   ; HL otra vez, como en 0x8B09
	pop bc			;8b0e   ; BC otra vez, como en 0x8B08
	pop de			;8b0f   ; DE otra vez, como en 0x8B02
	jr z,lee_teclas_3		;8b10   ; si: adelante, a 0x8B19
	ld a,(hl)			;8b12   ; lee el byte que toca
	bit 7,e		;8b13   ; bit 7 de E?
	jr nz,lee_teclas_2		;8b15   ; si: adelante, a 0x8B18
	or c			;8b17
lee_teclas_2:
	ld c,a			;8b18
lee_teclas_3:
	djnz lee_teclas_1		;8b19   ; repite desde 0x8B02, B vueltas
	ld a,c			;8b1b
	ret			;8b1c   ; fin de lee_teclas
lee_palancas:		; Las dos palancas y el cursor
	ld b,003h		;8b1d   ; 3 vueltas
	ld c,000h		;8b1f
lee_palancas_1:
	ld a,b			;8b21   ; 3 vueltas, a A
	dec a			;8b22   ; 3 vueltas - 1
	push bc			;8b23   ; guarda BC mientras llama a llama_bios
	ld ix,000d5h		;8b24   ; GTSTCK: la palanca
	call llama_bios		;8b28   ; la rutina IX de la BIOS
	pop bc			;8b2b   ; BC otra vez: los bits de una direccion de la palanca
	or a			;8b2c   ; sin acarreo
	call nz,suma_direccion		;8b2d   ; los bits de una direccion de la palanca
	ld a,b			;8b30
	dec a			;8b31
	push bc			;8b32   ; guarda BC mientras llama a llama_bios
	ld ix,000d8h		;8b33   ; GTTRIG: el disparo
	call llama_bios		;8b37   ; la rutina IX de la BIOS
	pop bc			;8b3a   ; BC otra vez, como en 0x8B32
	or a			;8b3b   ; A es cero?
	jr z,lee_palancas_2		;8b3c   ; si: adelante, a 0x8B40
	set 4,c		;8b3e   ; pone el bit 4 de C
lee_palancas_2:
	djnz lee_palancas_1		;8b40   ; repite desde 0x8B21, 3 vueltas: la rutina IX de la BIOS
	ld a,c			;8b42
	ret			;8b43   ; fin de lee_palancas
suma_direccion:		; Los bits de una direccion de la palanca
	ld hl,l8b4fh		;8b44
	add a,l			;8b47
	ld l,a			;8b48
	jr nc,suma_direccion_1		;8b49   ; no: adelante, a 0x8B4C
	inc h			;8b4b
suma_direccion_1:
	ld a,(hl)			;8b4c   ; lee el byte que toca
	or c			;8b4d
	ld c,a			;8b4e
L_8B4F:
	ret			;8b4f   ; fin de suma_direccion

; ----------------------------------------------------------------------
; DATOS direcciones: Los bits de cada direccion de la palanca
;   0x8b50..0x8b58  (8 bytes)
DATA_direcciones:
	defb 001h,009h,008h,00ah,002h,006h,004h,005h	; 8b50  ........

; ======================================================================
; CODIGO 0x8b58..0x8ccd  (373 bytes)
; ======================================================================


fila_del_teclado:		; A, las teclas de esa fila que se miran
	ld ix,00141h		;8b58   ; SNSMAT: una fila del teclado
	call llama_bios		;8b5c   ; la rutina IX de la BIOS
	xor 0ffh		;8b5f   ; A, con los bits de 0xFF del reves
	and e			;8b61
	ret			;8b62   ; fin de fila_del_teclado
calla_el_psg:		; Los catorce registros, a cero
	ld b,00eh		;8b63   ; 14 vueltas
	ld c,000h		;8b65   ; valor: 0
calla_el_psg_1:
	ld a,b			;8b67   ; 14 vueltas, a A
	dec a			;8b68   ; 14 vueltas - 1
	call al_chip		;8b69   ; el registro A del PSG, con C
	djnz calla_el_psg_1		;8b6c   ; repite desde 0x8B67, 14 vueltas: el registro A del PSG, con C
	ld c,03fh		;8b6e   ; valor: 0x3F
	ld a,007h		;8b70   ; registro del PSG: 7
	jr al_chip		;8b72   ; el registro A del PSG, con C
al_chip:		; El registro A del PSG, con C
	out (0a0h),a		;8b74   ; elige el registro del PSG
	push af			;8b76   ; guarda A y banderas: hace falta para otra cosa (su valor)
	ld a,c			;8b77   ; valor: 0x3F, a A
	out (0a1h),a		;8b78   ; su valor
	pop af			;8b7a   ; A y banderas otra vez, como en 0x8B76
	ret			;8b7b   ; fin de al_chip
llama_bios:		; La rutina IX de la BIOS
	ex af,af'			;8b7c   ; guarda A en el otro juego
	push af			;8b7d   ; guarda A y banderas mientras llama a la BIOS
	ex af,af'			;8b7e   ; recupera el A guardado: EXPTBL: la ranura de la BIOS
	push iy		;8b7f   ; guarda IY mientras llama a la BIOS
	ld iy,(0fcc0h)		;8b81   ; EXPTBL: la ranura de la BIOS
	call 0001ch		;8b85   ; BIOS CALSLT - Executes inter-slot call | CALSLT: llama a otra ranura
	pop iy		;8b88   ; IY otra vez, como en 0x8B7F
	ex af,af'			;8b8a   ; guarda A en el otro juego
	pop af			;8b8b   ; A y banderas otra vez, como en 0x8B7D
	ex af,af'			;8b8c   ; recupera el A guardado
	ret			;8b8d   ; fin de llama_bios
a_vram:		; A en la direccion HL de la VRAM
	di			;8b8e   ; sin interrupciones mientras: al VDP
	push af			;8b8f   ; guarda A y banderas: hace falta para otra cosa (al VDP)
	ld a,l			;8b90
	out (099h),a		;8b91   ; al VDP
	ld a,h			;8b93
	and 03fh		;8b94   ; solo 14 bits de direccion
	or 040h		;8b96   ; bit 6: es para escribir
	out (099h),a		;8b98   ; al VDP
	ex (sp),hl			;8b9a   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;8b9b   ; tiempo muerto: el VDP no va mas deprisa
	pop af			;8b9c   ; A y banderas otra vez: a la VRAM
	out (098h),a		;8b9d   ; a la VRAM
	ei			;8b9f   ; vuelven las interrupciones, y con ellas la musica
	ret			;8ba0   ; fin de a_vram
de_vram:		; A, lo que hay en la direccion HL
	di			;8ba1   ; sin interrupciones mientras: al VDP
	ld a,l			;8ba2
	out (099h),a		;8ba3   ; al VDP
	ld a,h			;8ba5
	and 03fh		;8ba6   ; solo 14 bits de direccion
	out (099h),a		;8ba8   ; al VDP
	ex (sp),hl			;8baa   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;8bab   ; tiempo muerto: el VDP no va mas deprisa
	in a,(098h)		;8bac   ; a la VRAM
	ei			;8bae   ; vuelven las interrupciones, y con ellas la musica
	ret			;8baf   ; fin de de_vram
de_vram_1:
	di			;8bb0   ; sin interrupciones mientras: al VDP
a_la_vram:		; BC bytes de HL a la direccion DE
	ld a,e			;8bb1   ; la direccion de la VRAM, byte bajo
	out (099h),a		;8bb2   ; al VDP
	ld a,d			;8bb4   ; la direccion de la VRAM, byte alto
	and 03fh		;8bb5   ; solo 14 bits de direccion
	or 040h		;8bb7   ; bit 6: es para escribir
	out (099h),a		;8bb9   ; al VDP
	ex (sp),hl			;8bbb   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;8bbc   ; tiempo muerto: el VDP no va mas deprisa
copia_vram_byte:		; Copia un byte
	ld a,(hl)			;8bbd   ; lee el byte que toca: a la VRAM
	out (098h),a		;8bbe   ; a la VRAM
	inc hl			;8bc0   ; HL al byte siguiente, para la proxima
	dec bc			;8bc1   ; BC, al byte de antes
	ld a,c			;8bc2
	or b			;8bc3
	jr nz,copia_vram_byte		;8bc4   ; no: copia un byte
	ei			;8bc6   ; vuelven las interrupciones, y con ellas la musica
	ret			;8bc7   ; fin de copia_vram_byte
copia_a_vram:		; BC bytes de HL a la VRAM
	di			;8bc8   ; sin interrupciones mientras: H.TIMI: el gancho de la interrupcion
	ld hl,0fd9fh		;8bc9   ; H.TIMI: el gancho de la interrupcion
	ld de,08f74h		;8bcc
	ld bc,00005h		;8bcf   ; 5 bytes
	ldir		;8bd2   ; copia H.TIMI: el gancho de la interrupcion
	ld a,0c3h		;8bd4   ; 0xC3, para H.TIMI: el gancho de la interrupcion
	ld hl,08ae0h		;8bd6   ; la rutina: cuenta el cuadro y lleva la musica
	ld (0fd9fh),a		;8bd9   ; guarda H.TIMI: el gancho de la interrupcion
	ld (0fda0h),hl		;8bdc   ; guarda H.TIMI, la direccion
	ld hl,(00039h)		;8bdf
	ld (08aach),hl		;8be2   ; guarda H.TIMI, la direccion
	ld hl,08aaeh		;8be5   ; la rutina: guarda todo y llama a la rutina 0x0038 de la BIOS
	ld (00038h),a		;8be8
	ld (00039h),hl		;8beb
	ei			;8bee   ; vuelven las interrupciones, y con ellas la musica
	ret			;8bef   ; fin de copia_a_vram
bordes_negros:		; El color del borde
	ld a,000h		;8bf0   ; 0, para BDRCLR: el color del borde
	ld (0f3ebh),a		;8bf2   ; guarda BDRCLR: el color del borde
	ld ix,00062h		;8bf5   ; CHGCLR: cambia los colores
	call llama_bios		;8bf9   ; la rutina IX de la BIOS
	ret			;8bfc   ; fin de bordes_negros
pon_pantalla:		; SCREEN 2, sprites de 16 y la VRAM a cero
	ld a,(0f3e0h)		;8bfd   ; RG1SAV: el registro 1 del VDP
	or 002h		;8c00   ; RG1SAV: el registro 1 del VDP, con los bits de 2 puestos
	ld (0f3e0h),a		;8c02   ; guarda RG1SAV: el registro 1 del VDP
	ld a,002h		;8c05
	ld ix,0005fh		;8c07   ; CHGMOD: cambia de pantalla
	call llama_bios		;8c0b   ; la rutina IX de la BIOS
	ld hl,00000h		;8c0e
	ld bc,01800h		;8c11
	ld a,000h		;8c14
	ld ix,00056h		;8c16   ; FILVRM: llena un trozo de VRAM
	call llama_bios		;8c1a   ; la rutina IX de la BIOS
	ld hl,02000h		;8c1d
	ld bc,01800h		;8c20
	ld a,0e0h		;8c23
	ld ix,00056h		;8c25   ; FILVRM: llena un trozo de VRAM
	jp llama_bios		;8c29   ; la rutina IX de la BIOS
prepara_todo:		; Variables, pantalla y marcador
	ld hl,09738h		;8c2c   ; el final de las variables
	ld de,091a3h		;8c2f   ; las teclas de ahora
	call borra_de_a		;8c32   ; de DE a HL, a cero
	call pantalla_y_gancho		;8c35   ; SCREEN 2 y la interrupcion
	jp pinta_el_marcador		;8c38   ; el dibujo de abajo
pantalla_y_gancho:		; SCREEN 2 y la interrupcion
	call bordes_negros		;8c3b   ; el color del borde
	call pon_pantalla		;8c3e   ; SCREEN 2, sprites de 16 y la VRAM a cero
	jp copia_a_vram		;8c41   ; BC bytes de HL a la VRAM
borra_de_a:		; De DE a HL, a cero
	or a			;8c44   ; sin acarreo, para restar bien
	sbc hl,de		;8c45   ; HL - DE
	ld c,l			;8c47
	ld b,h			;8c48
	dec bc			;8c49   ; BC, al byte de antes
	push de			;8c4a   ; DE pasa a HL
	pop hl			;8c4b   ; y ya esta en HL
	ld (hl),000h		;8c4c
	inc de			;8c4e   ; DE al byte siguiente, para la proxima
	ldir		;8c4f   ; copia BC bytes de HL a DE
	ret			;8c51   ; fin de borra_de_a
pinta_el_marcador:		; El dibujo de abajo
	ld b,090h		;8c52   ; 144 vueltas
	ld c,000h		;8c54
	call sitio_del_marcador		;8c56   ; en la VRAM, puntos y colores
	ld hl,09838h		;8c59   ; ancho, alto y colores
	ld b,(hl)			;8c5c   ; B, de ancho, alto y colores
	inc hl			;8c5d   ; HL al byte siguiente de ancho, alto y colores
	srl b		;8c5e   ; ancho, alto y colores: entre 2
	ld c,(hl)			;8c60   ; C, de ancho, alto y colores
	inc hl			;8c61   ; HL al byte siguiente de ancho, alto y colores
	ld e,(hl)			;8c62   ; E, byte bajo de ancho, alto y colores
	inc hl			;8c63   ; HL al byte siguiente de ancho, alto y colores
	ld d,(hl)			;8c64   ; D, byte alto de ancho, alto y colores
	inc hl			;8c65   ; HL al byte siguiente de ancho, alto y colores
	push de			;8c66   ; guarda DE, que saldra en HL
	push bc			;8c67   ; guarda BC: hace falta para otra cosa (donde va el marcador, los puntos)
	ld de,(08ccdh)		;8c68   ; donde va el marcador, los puntos
	exx			;8c6c   ; cambia al otro juego de registros
	pop bc			;8c6d   ; BC otra vez, como en 0x8C67
	pop hl			;8c6e   ; HL, con lo que habia en DE
	srl c		;8c6f   ; entre 8: donde va el marcador, los puntos
	srl c		;8c71   ; entre 8: donde va el marcador, los puntos
	srl c		;8c73   ; entre 8: donde va el marcador, los puntos
	jr nz,pinta_el_marcador_1		;8c75   ; no: adelante, a 0x8C78: donde va el marcador, los colores
	inc c			;8c77
pinta_el_marcador_1:
	ld de,(08ccfh)		;8c78   ; donde va el marcador, los colores
	exx			;8c7c   ; vuelve a los de antes: A bytes a la VRAM, uno cada ocho
filas_dobles:		; Cada fila, dos veces
	push bc			;8c7d   ; guarda BC mientras llama a copia_salteado y linea_de_abajo
	push hl			;8c7e   ; guarda HL mientras llama a copia_salteado y linea_de_abajo
	push de			;8c7f   ; guarda DE, que saldra en HL
	call copia_salteado		;8c80   ; A bytes a la VRAM, uno cada ocho
	pop hl			;8c83   ; HL, con lo que habia en DE
	call linea_de_abajo		;8c84   ; HL, la linea siguiente de la pantalla
	ex de,hl			;8c87   ; HL pasa a DE: HL, la linea siguiente de la pantalla
	pop hl			;8c88   ; HL otra vez, como en 0x8C7E
	pop bc			;8c89   ; BC otra vez, como en 0x8C7D
	ld a,l			;8c8a
	add a,b			;8c8b
	ld l,a			;8c8c
	ld a,h			;8c8d
	adc a,000h		;8c8e   ; A + 0, con el acarreo
	ld h,a			;8c90
	dec c			;8c91
	jr nz,filas_dobles		;8c92   ; no: cada fila, dos veces
	exx			;8c94   ; cambia al otro juego de registros
	ex de,hl			;8c95   ; HL pasa a DE, y al reves
filas_dobles_1:
	push bc			;8c96   ; guarda BC mientras llama a ocho_colores
	push hl			;8c97   ; guarda HL mientras llama a ocho_colores
filas_dobles_2:
	ld a,(de)			;8c98   ; lee el byte que toca
	inc de			;8c99   ; DE al byte siguiente, para la proxima
	call ocho_colores		;8c9a   ; ocho lineas del mismo color
	ld a,l			;8c9d
	add a,008h		;8c9e   ; A + 8
	ld l,a			;8ca0
	ld a,h			;8ca1
	adc a,000h		;8ca2   ; A + 0, con el acarreo
	ld h,a			;8ca4
	djnz filas_dobles_2		;8ca5   ; repite desde 0x8C98, B vueltas: ocho lineas del mismo color
	pop hl			;8ca7   ; HL otra vez, como en 0x8C97
	inc h			;8ca8
	pop bc			;8ca9   ; BC otra vez, como en 0x8C96
	dec c			;8caa
	jr nz,filas_dobles_1		;8cab   ; no: atras, a 0x8C96: ocho lineas del mismo color
	exx			;8cad   ; vuelve a los de antes
	ret			;8cae   ; fin de filas_dobles
copia_salteado:		; A bytes a la VRAM, uno cada ocho
	di			;8caf   ; sin interrupciones mientras: al VDP
	ld a,b			;8cb0
	ld bc,00008h		;8cb1
	ex de,hl			;8cb4   ; HL pasa a DE, y al reves
copia_salteado_1:
	ex af,af'			;8cb5   ; guarda A en el otro juego: al VDP
	ld a,l			;8cb6
	out (099h),a		;8cb7   ; al VDP
	ld a,h			;8cb9
	and 03fh		;8cba   ; solo 14 bits de direccion
	or 040h		;8cbc   ; bit 6: es para escribir
	out (099h),a		;8cbe   ; al VDP
	ex (sp),hl			;8cc0   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;8cc1   ; tiempo muerto: el VDP no va mas deprisa
	ld a,(de)			;8cc2   ; lee el byte que toca: a la VRAM
	out (098h),a		;8cc3   ; a la VRAM
	add hl,bc			;8cc5   ; HL + BC
	ex af,af'			;8cc6   ; recupera el A guardado
	inc de			;8cc7   ; DE al byte siguiente, para la proxima
	dec a			;8cc8
	jr nz,copia_salteado_1		;8cc9   ; no: atras, a 0x8CB5: al VDP
	ei			;8ccb   ; vuelven las interrupciones, y con ellas la musica
	ret			;8ccc   ; fin de copia_salteado

; ----------------------------------------------------------------------
; DATOS donde_va_el_marcador_los_puntos: Donde va el marcador, los puntos
;   0x8ccd..0x8ccf  (2 bytes)
DATA_donde_va_el_marcador_los_puntos:
	defb 0ffh,0ffh	; 8ccd

; ----------------------------------------------------------------------
; DATOS donde_va_el_marcador_los_colores: Donde va el marcador, los colores
;   0x8ccf..0x8cd1  (2 bytes)
DATA_donde_va_el_marcador_los_colores:
	defb 0ffh,0ffh	; 8ccf

; ======================================================================
; CODIGO 0x8cd1..0x8df1  (288 bytes)
; ======================================================================


ocho_colores:		; Ocho lineas del mismo color
	di			;8cd1   ; sin interrupciones mientras: al VDP
	ex af,af'			;8cd2   ; guarda A en el otro juego: al VDP
	ld a,l			;8cd3
	and 0f8h		;8cd4   ; A: solo los bits de 0xF8
	out (099h),a		;8cd6   ; al VDP
	ld a,h			;8cd8
	and 03fh		;8cd9   ; solo 14 bits de direccion
	or 040h		;8cdb   ; bit 6: es para escribir
	out (099h),a		;8cdd   ; al VDP
	ex af,af'			;8cdf   ; recupera el A guardado: a la VRAM
	out (098h),a		;8ce0   ; a la VRAM
	ex (sp),hl			;8ce2   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;8ce3   ; tiempo muerto: el VDP no va mas deprisa
	out (098h),a		;8ce4   ; a la VRAM
	ex (sp),hl			;8ce6   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;8ce7   ; tiempo muerto: el VDP no va mas deprisa
	out (098h),a		;8ce8   ; a la VRAM
	ex (sp),hl			;8cea   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;8ceb   ; tiempo muerto: el VDP no va mas deprisa
	out (098h),a		;8cec   ; a la VRAM
	ex (sp),hl			;8cee   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;8cef   ; tiempo muerto: el VDP no va mas deprisa
	out (098h),a		;8cf0   ; a la VRAM
	ex (sp),hl			;8cf2   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;8cf3   ; tiempo muerto: el VDP no va mas deprisa
	out (098h),a		;8cf4   ; a la VRAM
	ex (sp),hl			;8cf6   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;8cf7   ; tiempo muerto: el VDP no va mas deprisa
	out (098h),a		;8cf8   ; a la VRAM
	ex (sp),hl			;8cfa   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;8cfb   ; tiempo muerto: el VDP no va mas deprisa
	out (098h),a		;8cfc   ; a la VRAM
	ei			;8cfe   ; vuelven las interrupciones, y con ellas la musica
	ret			;8cff   ; fin de ocho_colores
sitio_del_marcador:		; En la VRAM, puntos y colores
	call dir_vram		;8d00   ; DE, la direccion de B y C en la pantalla
	ld (08ccdh),de		;8d03   ; guarda donde va el marcador, los puntos
	set 5,d		;8d07   ; pone el bit 5 de direccion de la VRAM, byte alto
	ld (08ccfh),de		;8d09   ; guarda donde va el marcador, los colores
	ret			;8d0d   ; fin de sitio_del_marcador
suelto_letra_a_vram:		; Ocho lineas de una letra a la VRAM; nadie la llama
	di			;8d0e   ; sin interrupciones mientras: al VDP
	ld a,e			;8d0f   ; la direccion de la VRAM, byte bajo
	out (099h),a		;8d10   ; al VDP
	ld a,d			;8d12   ; la direccion de la VRAM, byte alto
	and 03fh		;8d13   ; solo 14 bits de direccion
	or 040h		;8d15   ; bit 6: es para escribir
	out (099h),a		;8d17   ; al VDP
	ex (sp),hl			;8d19   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;8d1a   ; tiempo muerto: el VDP no va mas deprisa
	ld b,008h		;8d1b   ; 8 vueltas
suelto_letra_a_vram_1:
	ld a,(hl)			;8d1d   ; lee el byte que toca: a la VRAM
	out (098h),a		;8d1e   ; a la VRAM
	inc hl			;8d20   ; HL al byte siguiente, para la proxima
	djnz suelto_letra_a_vram_1		;8d21   ; repite desde 0x8D1D, 8 vueltas: a la VRAM
	ei			;8d23   ; vuelven las interrupciones, y con ellas la musica
	ret			;8d24   ; fin de suelto_letra_a_vram
letra_en_el_cuadro:		; Ocho lineas de una letra
	ld b,008h		;8d25   ; 8 vueltas
letra_en_el_cuadro_1:
	ld a,(hl)			;8d27   ; lee el byte que toca
	ld (de),a			;8d28   ; lo guarda donde apunta DE
	inc hl			;8d29   ; HL al byte siguiente, para la proxima
	ld a,020h		;8d2a
	add a,e			;8d2c
	ld e,a			;8d2d
	djnz letra_en_el_cuadro_1		;8d2e   ; repite desde 0x8D27, 8 vueltas
	ret			;8d30   ; fin de letra_en_el_cuadro
llena_rectangulo:		; De medias columnas
	push bc			;8d31   ; guarda BC mientras llama a media_columna_izquierda y media_columna_derecha
	ld e,a			;8d32
llena_rectangulo_1:
	push bc			;8d33   ; guarda BC mientras llama a media_columna_izquierda y media_columna_derecha
	push hl			;8d34   ; guarda HL mientras llama a media_columna_izquierda y media_columna_derecha
	ld a,(091f5h)		;8d35   ; si cae en media columna
	or a			;8d38   ; si cae en media columna: es cero?
	jr nz,llena_rectangulo_2		;8d39   ; no: adelante, a 0x8D40: la otra
	call media_columna_izquierda		;8d3b   ; pinta la izquierda
	jr llena_rectangulo_3		;8d3e   ; adelante, a 0x8D43: HL, la linea siguiente de la pantalla
llena_rectangulo_2:
	call media_columna_derecha		;8d40   ; la otra
llena_rectangulo_3:
	pop hl			;8d43   ; HL otra vez: HL, la linea siguiente de la pantalla
	call linea_de_abajo		;8d44   ; HL, la linea siguiente de la pantalla
	pop bc			;8d47   ; BC otra vez, como en 0x8D33
	dec c			;8d48
	jr nz,llena_rectangulo_1		;8d49   ; no: atras, a 0x8D33: si cae en media columna
	pop bc			;8d4b   ; BC otra vez, como en 0x8D31
	ret			;8d4c   ; fin de llena_rectangulo
media_columna_izquierda:		; Pinta la izquierda
	call de_vram		;8d4d   ; A, lo que hay en la direccion HL
	and 00fh		;8d50   ; lo que hay en la VRAM: solo los bits de 0x0F
	ld c,a			;8d52   ; lo que hay en la VRAM, a C
	ld a,e			;8d53   ; el byte para a_vram
	and 0f0h		;8d54   ; el byte: solo los bits de 0xF0
	or c			;8d56   ; el byte, junto con lo que hay en la VRAM
	call a_vram		;8d57   ; A en la direccion HL de la VRAM
	djnz media_columna_derecha		;8d5a   ; repite desde 0x8C5D, 144 vueltas
	ret			;8d5c   ; fin de media_columna_izquierda
media_columna_derecha:		; La otra
	call de_vram		;8d5d   ; A, lo que hay en la direccion HL
	and 0f0h		;8d60   ; lo que hay en la VRAM: solo los bits de 0xF0
	ld c,a			;8d62   ; lo que hay en la VRAM, a C
	ld a,e			;8d63   ; el byte para a_vram
	and 00fh		;8d64   ; el byte: solo los bits de 0x0F
	or c			;8d66   ; el byte, junto con lo que hay en la VRAM
	call a_vram		;8d67   ; A en la direccion HL de la VRAM
	ld a,l			;8d6a
	add a,008h		;8d6b   ; A + 8
	ld l,a			;8d6d
	djnz media_columna_izquierda		;8d6e   ; repite desde 0x8D4D, B vueltas: A, lo que hay en la direccion HL
	ret			;8d70   ; fin de media_columna_derecha
suelto_fila_siguiente:		; 32 mas; nadie la llama
	push bc			;8d71   ; guarda BC: hace falta para otra cosa
	ld bc,00020h		;8d72   ; 32: una fila del mapa mas abajo
	add hl,bc			;8d75   ; HL + 32: una fila del mapa mas abajo
	pop bc			;8d76   ; BC otra vez, como en 0x8D71
	ret			;8d77   ; fin de suelto_fila_siguiente
linea_de_abajo:		; HL, la linea siguiente de la pantalla
	inc l			;8d78
	ld a,l			;8d79
	and 007h		;8d7a   ; A: solo los bits de 7
	ret nz			;8d7c   ; sale de linea_de_abajo si no es cero
	dec l			;8d7d
	ld a,l			;8d7e
	and 0f8h		;8d7f   ; A: solo los bits de 0xF8
	ld l,a			;8d81
	inc h			;8d82
	ret			;8d83   ; fin de linea_de_abajo
letra_o_nada:		; Acarreo si es un espacio
	cp 020h		;8d84   ; 0x20?
	scf			;8d86   ; acarreo: letra_o_nada dice que no
	ret z			;8d87   ; sale de letra_o_nada si es cero
dibujo_de_letra:		; HL, el dibujo de la letra A
	ld h,000h		;8d88   ; H a cero, para multiplicar solo L
	cp 041h		;8d8a   ; 0x41?
	jr nc,dibujo_de_letra_2		;8d8c   ; no: adelante, a 0x8D99
	ld bc,07949h		;8d8e
	sub 030h		;8d91   ; A - 0x30
dibujo_de_letra_1:
	ld l,a			;8d93
	add hl,hl			;8d94   ; HL x 2, y quedan 2
	add hl,hl			;8d95   ; HL x 2, y quedan 1
	add hl,hl			;8d96   ; HL x 2, y ya esta
	add hl,bc			;8d97   ; HL + los dibujos del 0 al 9
	ret			;8d98   ; fin de dibujo_de_letra
dibujo_de_letra_2:
	sub 041h		;8d99   ; A - 0x41
	ld bc,07999h		;8d9b
	jr dibujo_de_letra_1		;8d9e   ; atras, a 0x8D93
pinta_en_la_pantalla:		; Un dibujo de medias columnas
	ld (08da8h),a		;8da0   ; lo escribe dentro de la instruccion de 0x8DA7
pinta_en_la_pantalla_1:
	push bc			;8da3   ; guarda BC mientras llama a media_celda_1 y media_celda_2
	push hl			;8da4   ; guarda HL mientras llama a media_celda_1 y media_celda_2
	push de			;8da5   ; guarda DE, que saldra en HL
	ex de,hl			;8da6   ; HL pasa a DE, y al reves
	ld b,000h		;8da7   ; el numero se escribe aqui desde 0x8DA0
	ld a,(091f5h)		;8da9   ; si cae en media columna
	or a			;8dac   ; si cae en media columna: es cero?
	jr nz,pinta_en_la_pantalla_2		;8dad   ; no: adelante, a 0x8DB4: Y la otra
	call media_celda_1		;8daf   ; del dibujo a la pantalla
	jr pinta_en_la_pantalla_3		;8db2   ; adelante, a 0x8DB7: HL, la linea siguiente de la pantalla
pinta_en_la_pantalla_2:
	call media_celda_2		;8db4   ; Y la otra
pinta_en_la_pantalla_3:
	pop hl			;8db7   ; HL, con lo que habia en DE
	call linea_de_abajo		;8db8   ; HL, la linea siguiente de la pantalla
	ex de,hl			;8dbb   ; HL pasa a DE: HL, la linea siguiente de la pantalla
	pop hl			;8dbc   ; HL otra vez, como en 0x8DA4
	pop bc			;8dbd   ; BC otra vez, como en 0x8DA3
	ld a,c			;8dbe
	add a,l			;8dbf
	ld l,a			;8dc0
	jr nc,pinta_en_la_pantalla_4		;8dc1   ; no: adelante, a 0x8DC4
	inc h			;8dc3
pinta_en_la_pantalla_4:
	djnz pinta_en_la_pantalla_1		;8dc4   ; repite desde 0x8DA3, B vueltas
	ret			;8dc6   ; fin de pinta_en_la_pantalla
media_celda_1:		; Del dibujo a la pantalla
	ld a,(de)			;8dc7   ; lee el byte que toca
	and 0f0h		;8dc8   ; A: solo los bits de 0xF0
	ld c,a			;8dca
	call de_vram		;8dcb   ; A, lo que hay en la direccion HL
	and 00fh		;8dce   ; lo que hay en la VRAM: solo los bits de 0x0F
	or c			;8dd0   ; lo que hay en la VRAM, junto con C
	call a_vram		;8dd1   ; A en la direccion HL de la VRAM
	inc de			;8dd4   ; DE al byte siguiente, para la proxima
	djnz media_celda_2		;8dd5   ; repite desde 0x8CD8, B vueltas: al VDP
	ret			;8dd7   ; fin de media_celda_1
media_celda_2:		; Y la otra
	ld a,(de)			;8dd8   ; lee el byte que toca
	rlca			;8dd9   ; A: gira a la izquierda
	rlca			;8dda   ; A: gira a la izquierda
	rlca			;8ddb   ; A: gira a la izquierda
	rlca			;8ddc   ; A: gira a la izquierda
	and 00fh		;8ddd   ; A: solo los bits de 0x0F
	ld c,a			;8ddf
	call de_vram		;8de0   ; A, lo que hay en la direccion HL
	and 0f0h		;8de3   ; lo que hay en la VRAM: solo los bits de 0xF0
	or c			;8de5   ; lo que hay en la VRAM, junto con C
	call a_vram		;8de6   ; A en la direccion HL de la VRAM
	inc de			;8de9   ; DE al byte siguiente, para la proxima
	ld a,l			;8dea
	add a,008h		;8deb   ; A + 8
	ld l,a			;8ded
	djnz media_celda_1		;8dee   ; repite desde 0x8DC7, B vueltas: A, lo que hay en la direccion HL
	ret			;8df0   ; fin de media_celda_2

; ----------------------------------------------------------------------
; DATOS agua: El dibujo del decorado al que se da la vuelta en cada imagen
;   0x8df1..0x8df3  (2 bytes)
DATA_agua:
	defb 001h,026h	; 8df1

; ======================================================================
; CODIGO 0x8df3..0x8e9c  (169 bytes)
; ======================================================================


mueve_el_agua:		; Le da la vuelta al dibujo que diga la lista
	ld ix,08df1h		;8df3   ; el dibujo del decorado al que se da la vuelta en cada imagen
	jr da_la_vuelta_a_dibujos		;8df7   ; los que diga la lista
suelto_rueda_un_dibujo:		; Cada linea, un byte a un lado; nadie la llama
	ld c,(hl)			;8df9
	res 6,c		;8dfa   ; quita el bit 6 de C
	srl c		;8dfc   ; C: entre 2
	inc hl			;8dfe   ; HL al byte siguiente, que es el que toca
	ld b,(hl)			;8dff
	res 7,b		;8e00   ; quita el bit 7 de B
	inc hl			;8e02   ; HL al byte siguiente, para la proxima
	inc hl			;8e03   ; HL al byte siguiente, para la proxima
	inc hl			;8e04   ; HL al byte siguiente, para la proxima
suelto_rueda_un_dibujo_1:
	push bc			;8e05   ; guarda BC: el bucle lo gasta
	push hl			;8e06   ; guarda HL: el bucle lo gasta
	ld e,l			;8e07
	ld d,h			;8e08
	ld a,(hl)			;8e09   ; lee el byte que toca
	inc hl			;8e0a   ; HL al byte siguiente, para la proxima
	dec c			;8e0b
	ld b,000h		;8e0c   ; 0 vueltas
	ldir		;8e0e   ; copia BC bytes de HL a DE
	ld (de),a			;8e10   ; lo guarda donde apunta DE: 0 vueltas
	pop hl			;8e11   ; HL otra vez: 0 vueltas
	pop bc			;8e12   ; BC otra vez: 0 vueltas
	ld a,b			;8e13
	ld b,000h		;8e14   ; 0 vueltas
	add hl,bc			;8e16   ; HL + BC
	ld b,a			;8e17
	djnz suelto_rueda_un_dibujo_1		;8e18   ; repite desde 0x8E05, B vueltas
	ret			;8e1a   ; fin de suelto_rueda_un_dibujo
suelto_rueda_hacia_abajo:		; Las cuatro ultimas lineas, arriba; nadie la llama
	push hl			;8e1b   ; guarda HL: el bucle lo gasta
	push bc			;8e1c   ; guarda BC: el bucle lo gasta
	push de			;8e1d   ; guarda DE: el bucle lo gasta
	ld de,096efh		;8e1e   ; cuantos hay en la lista de pintar
	ld b,000h		;8e21   ; 0 vueltas
	sla c		;8e23   ; C: x 2
	sla c		;8e25   ; C: x 2
	ldir		;8e27   ; copia BC bytes de HL a DE en: cuantos hay en la lista de pintar
	pop de			;8e29   ; DE otra vez, como en 0x8E1D
	pop bc			;8e2a   ; BC otra vez: 0 vueltas
	pop hl			;8e2b   ; HL otra vez: 0 vueltas
	dec hl			;8e2c   ; HL, al byte de antes
suelto_rueda_hacia_abajo_1:
	push bc			;8e2d   ; guarda BC: hace falta para otra cosa (0 vueltas)
	ld b,000h		;8e2e   ; 0 vueltas
	lddr		;8e30
	pop bc			;8e32   ; BC otra vez: cuantos hay en la lista de pintar
	djnz suelto_rueda_hacia_abajo_1		;8e33   ; repite desde 0x8E2D, B vueltas: 0 vueltas
	inc hl			;8e35   ; HL al byte siguiente, para la proxima
	ex de,hl			;8e36   ; HL pasa a DE, y al reves
	ld hl,096efh		;8e37   ; cuantos hay en la lista de pintar
	sla c		;8e3a   ; C: x 2
	sla c		;8e3c   ; C: x 2
	ldir		;8e3e   ; copia cuantos hay en la lista de pintar
	ret			;8e40   ; fin de suelto_rueda_hacia_abajo
da_la_vuelta_a_dibujos:		; Los que diga la lista
	ld b,(ix+000h)		;8e41   ; que dibujo
	ld de,04aceh		;8e44   ; los del decorado
da_la_vuelta_a_dibujos_1:
	inc ix		;8e47   ; IX al byte siguiente: que dibujo
	ld l,(ix+000h)		;8e49   ; que dibujo
	ld h,000h		;8e4c   ; H a cero, para multiplicar solo L
	add hl,hl			;8e4e   ; x 2: que dibujo
	add hl,de			;8e4f   ; HL + los del decorado
	inc hl			;8e50   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;8e51   ; lee el byte que toca
	xor 080h		;8e52   ; los del decorado, con los bits de 0x80 del reves
	ld (hl),a			;8e54   ; lo guarda donde apunta HL
	djnz da_la_vuelta_a_dibujos_1		;8e55   ; repite desde 0x8E47, B vueltas: que dibujo
	ret			;8e57   ; fin de da_la_vuelta_a_dibujos
pinta_la_energia:		; La raya, de derecha a izquierda
	ld b,0b0h		;8e58   ; linea: 0xB0
	ld c,020h		;8e5a   ; columna: 0x20
	call dir_vram		;8e5c   ; DE, la direccion de B y C en la pantalla
	ex de,hl			;8e5f   ; HL pasa a DE: DE, la direccion de B y C en la pantalla
	ld a,00ch		;8e60   ; 0x0C menos C
	ld bc,(09731h)		;8e62   ; la energia
	ld b,000h		;8e66
	srl c		;8e68   ; entre 4: la energia
	srl c		;8e6a   ; entre 4: la energia
	sub c			;8e6c   ; 0x0C menos C - C
	jr z,pinta_la_energia_1		;8e6d   ; si: adelante, a 0x8E79: si cae en media columna
	ld b,a			;8e6f   ; ancho, en medias columnas para llena_rectangulo
	ld c,008h		;8e70   ; alto: 8
	ld a,000h		;8e72   ; con que: 0
	push hl			;8e74   ; guarda HL mientras llama a llena_rectangulo
	call llena_rectangulo		;8e75   ; de medias columnas
	pop hl			;8e78   ; HL otra vez: si cae en media columna
pinta_la_energia_1:
	ld a,b			;8e79
	and 001h		;8e7a   ; A: solo los bits de 1
	ld (091f5h),a		;8e7c   ; guarda si cae en media columna
	ld a,b			;8e7f
	srl a		;8e80   ; A: entre 2
	add a,a			;8e82   ; ocho puntos por caracter
	add a,a			;8e83   ; ocho puntos por caracter
	add a,a			;8e84   ; ocho puntos por caracter
	ld e,a			;8e85
	ld d,000h		;8e86   ; D a cero: solo cuenta E
	add hl,de			;8e88   ; HL + DE
	ex de,hl			;8e89   ; HL pasa a DE, y al reves
	ld a,00ch		;8e8a   ; 0x0C menos B
	sub b			;8e8c   ; 0x0C menos B - B
	ret z			;8e8d   ; sale de pinta_la_energia si es cero
	ld c,b			;8e8e
	ld b,000h		;8e8f   ; B a cero: solo cuenta C
	ld hl,02c31h		;8e91   ; 0x2C31: a lo que se suma
	add hl,bc			;8e94   ; 0x2C31: a lo que se suma + BC
	ld c,00ch		;8e95
	ld b,008h		;8e97
pinta_la_energia_2:
	jp pinta_en_la_pantalla		;8e99   ; un dibujo de medias columnas

; ----------------------------------------------------------------------
; DATOS sitio_de_cada_objeto: La X de los seis huecos del marcador
;   0x8e9c..0x8ea2  (6 bytes)
DATA_sitio_de_cada_objeto:
	defb 010h,028h,040h,0b0h,0c8h,0e0h	; 8e9c

; ======================================================================
; CODIGO 0x8ea2..0x8f40  (158 bytes)
; ======================================================================


pinta_el_objeto:		; Uno mas de los seis
	ld de,(09732h)		;8ea2   ; los objetos cogidos
	ld c,000h		;8ea6   ; 0x70, si la suelta: 0
	call marca_quien_lo_lleva		;8ea8   ; apunta que la ficha que llevaba ese objeto lo suelte
	call sitio_del_objeto		;8eab   ; en el marcador
	ld hl,09732h		;8eae   ; los objetos cogidos
	inc (hl)			;8eb1   ; los objetos cogidos + 1
	ld hl,01bcbh		;8eb2   ; el tipo 9
	ld a,(hl)			;8eb5   ; lee el tipo 9
	ld c,a			;8eb6   ; el tipo 9, a C
	inc hl			;8eb7   ; HL al byte siguiente de el tipo 9
	ld b,(hl)			;8eb8   ; B, del tipo 9
	inc hl			;8eb9   ; HL al byte siguiente de el tipo 9
	jp pinta_la_energia_2		;8eba   ; atras, a 0x8E99: un dibujo de medias columnas
borra_los_objetos:		; Los seis huecos
	ld b,006h		;8ebd   ; 6 vueltas
	ld c,070h		;8ebf   ; 0x70, si la suelta: 0x70
borra_los_objetos_1:
	push bc			;8ec1   ; guarda BC mientras llama a marca_quien_lo_lleva y sitio_del_objeto
	ld e,b			;8ec2   ; 6 vueltas, a E
	dec e			;8ec3   ; 6 vueltas - 1
	call marca_quien_lo_lleva		;8ec4   ; apunta que la ficha que llevaba ese objeto lo suelte
	call sitio_del_objeto		;8ec7   ; en el marcador
	ex de,hl			;8eca   ; HL pasa a DE: en el marcador
	ld a,000h		;8ecb   ; con que: 0
	ld b,004h		;8ecd   ; 4 vueltas
	ld c,010h		;8ecf   ; alto: 0x10
	call llena_rectangulo		;8ed1   ; de medias columnas
	pop bc			;8ed4   ; BC otra vez, como en 0x8EC1
	djnz borra_los_objetos_1		;8ed5   ; repite desde 0x8EC1, 6 vueltas: apunta que la ficha que llevaba ese
	ret			;8ed7   ; fin de borra_los_objetos
sitio_del_objeto:		; En el marcador
	ld d,000h		;8ed8   ; D a cero: solo cuenta E
	ld hl,08e9ch		;8eda   ; la X de los seis huecos del marcador
	add hl,de			;8edd   ; la X de los seis huecos del marcador + DE
	ld c,(hl)			;8ede   ; C, de la X de los seis huecos del marcador
	ld b,0a0h		;8edf   ; 160 vueltas
	jp dir_vram		;8ee1   ; DE, la direccion de B y C en la pantalla
marca_quien_lo_lleva:		; Apunta que la ficha que llevaba ese objeto lo suelte (0x70) o ya no (0)
	ld iy,047e3h		;8ee4   ; las seis fichas que sueltan un objeto de los seis
	sla e		;8ee8   ; x 2: las seis fichas que sueltan un objeto
	ld d,000h		;8eea   ; D a cero: solo cuenta E
	add iy,de		;8eec   ; IY + DE
	srl e		;8eee   ; E: entre 2
	ld l,(iy+000h)		;8ef0   ; la ficha que lleva ese objeto
	ld h,(iy+001h)		;8ef3   ; la ficha, byte alto
	inc hl			;8ef6   ; HL al byte siguiente de la X de los seis huecos del marcador
	ld a,(hl)			;8ef7   ; lee la X de los seis huecos del marcador
	and 00fh		;8ef8   ; A: solo los bits de 0x0F
	or c			;8efa
	ld (hl),a			;8efb   ; lo guarda en la X de los seis huecos del marcador
	ret			;8efc   ; fin de marca_quien_lo_lleva
pinta_el_letrero:		; Puntos y record, arriba
	ld de,092e6h		;8efd   ; los colores del cuadro
	call pon_nueve_colores		;8f00   ; los de la lista
	ld de,092fdh		;8f03   ; los colores del cuadro, donde va el record
	call pon_nueve_colores		;8f06   ; los de la lista
	ld c,000h		;8f09
	ld iy,08f40h		;8f0b   ; las dos letras de delante de los puntos
	call escribe_en_el_cuadro		;8f0f   ; una cadena acabada en cero
	ld c,0b8h		;8f12   ; columna: 0xB8
	ld iy,08f4ah		;8f14   ; las dos letras de delante del record
escribe_en_el_cuadro:		; Una cadena acabada en cero
	ld b,000h		;8f18   ; 0 vueltas
	call dir_cuadro		;8f1a   ; DE, la direccion en el cuadro de B y C
escribe_en_el_cuadro_1:
	ld a,(iy+000h)		;8f1d   ; la letra, o cero
	or a			;8f20   ; la letra, o cero: es cero?
	ret z			;8f21   ; sale de escribe_en_el_cuadro si es cero: la letra, o cero
	call letra_o_nada		;8f22   ; acarreo si es un espacio
	jr c,escribe_en_el_cuadro_2		;8f25   ; si: adelante, a 0x8F2C
	push de			;8f27   ; guarda DE mientras llama a letra_en_el_cuadro
	call letra_en_el_cuadro		;8f28   ; ocho lineas de una letra
	pop de			;8f2b   ; DE otra vez, como en 0x8F27
escribe_en_el_cuadro_2:
	inc de			;8f2c   ; DE al byte siguiente, para la proxima
	inc iy		;8f2d   ; IY al byte siguiente
	jr escribe_en_el_cuadro_1		;8f2f   ; atras, a 0x8F1D: la letra, o cero
pon_nueve_colores:		; Los de la lista
	ld hl,08f54h		;8f31   ; nueve, uno por caracter
	ld b,009h		;8f34   ; 9 vueltas
pon_nueve_colores_1:
	ld a,(hl)			;8f36   ; lee nueve, uno por caracter
	or a			;8f37   ; nueve, uno por caracter: es cero?
	jr z,pon_nueve_colores_2		;8f38   ; si: adelante, a 0x8F3B
	ld (de),a			;8f3a   ; lo guarda donde apunta DE
pon_nueve_colores_2:
	inc de			;8f3b   ; DE al byte siguiente, para la proxima
	inc hl			;8f3c   ; HL al byte siguiente de nueve, uno por caracter
	djnz pon_nueve_colores_1		;8f3d   ; repite desde 0x8F36, 9 vueltas
	ret			;8f3f   ; fin de pon_nueve_colores

; ----------------------------------------------------------------------
; DATOS letrero_puntos: Las dos letras de delante de los puntos
;   0x8f40..0x8f43  (3 bytes)
DATA_letrero_puntos:
	defb 041h,042h,020h	; 8f40

; ----------------------------------------------------------------------
; DATOS las_cifras_de_los_puntos: Las cifras de los puntos
;   0x8f43..0x8f4a  (7 bytes)
DATA_las_cifras_de_los_puntos:
	defb 030h,030h,030h,030h,030h,030h,000h	; 8f43

; ----------------------------------------------------------------------
; DATOS letrero_record: Las dos letras de delante del record
;   0x8f4a..0x8f4d  (3 bytes)
DATA_letrero_record:
	defb 043h,044h,020h	; 8f4a

; ----------------------------------------------------------------------
; DATOS las_cifras_del_record: Las cifras del record
;   0x8f4d..0x8f54  (7 bytes)
DATA_las_cifras_del_record:
	defb 030h,030h,030h,030h,030h,030h,000h	; 8f4d

; ----------------------------------------------------------------------
; DATOS colores_del_letrero: Nueve, uno por caracter
;   0x8f54..0x8f5d  (9 bytes)
DATA_colores_del_letrero:
	defb 060h,060h,000h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h	; 8f54  ``.......

; ======================================================================
; CODIGO 0x8f5d..0x8f7a  (29 bytes)
; ======================================================================


cuenta_cuadros:		; En cada interrupcion
	ld a,(0972ah)		;8f5d   ; cuadros de este segundo
	inc a			;8f60   ; cuadros de este segundo + 1
	ld (0972ah),a		;8f61   ; guarda cuadros de este segundo
	cp 032h		;8f64   ; cuadros de este segundo: 0x32?
	ret nz			;8f66   ; sale de cuenta_cuadros si no es igual
	xor a			;8f67   ; A a cero, para cuadros de este segundo
	ld (0972ah),a		;8f68   ; guarda cuadros de este segundo
	ld a,(0972bh)		;8f6b   ; segundos que faltan
	or a			;8f6e   ; segundos que faltan: es cero?
	ret z			;8f6f   ; sale de cuenta_cuadros si es cero: segundos que faltan
	dec a			;8f70   ; segundos que faltan - 1
	ld (0972bh),a		;8f71   ; guarda segundos que faltan
	rst 38h			;8f74
	rst 38h			;8f75
	rst 38h			;8f76
	rst 38h			;8f77
	rst 38h			;8f78
	ret			;8f79   ; fin de cuenta_cuadros

; ----------------------------------------------------------------------
; DATOS musica_voz_1: La musica, canal A
;   0x8f7a..0x9011  (151 bytes)
DATA_musica_voz_1:
	defb 086h,00dh,090h,001h,0bbh,090h,098h,002h,08eh,001h,0b9h,090h,000h,0beh,006h,000h	; 8f7a  ................
	defb 000h,0eeh,006h,000h,000h,0beh,006h,000h,08eh,003h,0b9h,090h,000h,0beh,012h,000h	; 8f8a  ................
	defb 08eh,001h,0b9h,090h,000h,0eeh,006h,000h,001h,01ch,006h,000h,000h,0eeh,006h,000h	; 8f9a  ................
	defb 08eh,003h,0b9h,090h,000h,0eeh,012h,000h,000h,0d4h,00ch,000h,000h,0beh,006h,000h	; 8faa  ................
	defb 000h,0b2h,006h,000h,000h,0beh,00ch,000h,000h,0d4h,01eh,000h,000h,08eh,006h,000h	; 8fba  ................
	defb 000h,0a0h,012h,000h,000h,0a0h,006h,000h,000h,0beh,006h,000h,000h,0b2h,006h,000h	; 8fca  ................
	defb 000h,0a0h,012h,000h,000h,0eeh,00ch,000h,000h,0d4h,006h,000h,000h,0beh,006h,000h	; 8fda  ................
	defb 000h,0a8h,006h,000h,000h,096h,006h,000h,000h,0a8h,006h,000h,000h,096h,006h,000h	; 8fea  ................
	defb 000h,08eh,006h,000h,098h,002h,000h,096h,006h,000h,000h,08eh,006h,000h,000h,07eh	; 8ffa  ...............~
	defb 006h,000h,09ah,09ah,092h,07ah,08fh	; 900a

; ----------------------------------------------------------------------
; DATOS musica_voz_2: La musica, canal C
;   0x9011..0x9083  (114 bytes)
DATA_musica_voz_2:
	defb 086h,00eh,090h,001h,0bbh,090h,08eh,002h,0b9h,090h,098h,002h,004h,070h,00ch,000h	; 9011  .............p..
	defb 005h,0ech,006h,000h,004h,070h,012h,000h,004h,070h,00ch,000h,003h,0f4h,00ch,000h	; 9021  .....p...p......
	defb 003h,0bch,00ch,000h,003h,054h,00ch,000h,004h,070h,006h,000h,003h,054h,012h,000h	; 9031  .....T...p...T..
	defb 002h,0cch,00ch,000h,002h,0f6h,00ch,000h,003h,054h,00ch,000h,003h,0bch,00ch,000h	; 9041  .........T......
	defb 004h,0fch,006h,000h,003h,0bch,012h,000h,003h,0bch,00ch,000h,003h,054h,00ch,000h	; 9051  .............T..
	defb 003h,024h,00ch,000h,098h,002h,098h,002h,002h,0f6h,006h,000h,09ah,003h,0f4h,006h	; 9061  .$..............
	defb 000h,09ah,005h,0ech,00ch,000h,005h,048h,00ch,000h,004h,0b4h,00ch,000h,09ah,092h	; 9071  .......H........
	defb 013h,090h	; 9081

; ----------------------------------------------------------------------
; DATOS musica_voz_3: La musica, canal B
;   0x9083..0x90be  (59 bytes)
DATA_musica_voz_3:
	defb 086h,00fh,082h,097h,090h,092h,085h,090h,098h,004h,004h,070h,00ch,000h,004h,070h	; 9083  ...........p...p
	defb 006h,000h,09ah,094h,08eh,001h,0bch,090h,088h,098h,002h,08ch,00fh,000h,000h,006h	; 9093  ................
	defb 000h,08ch,000h,098h,002h,000h,000h,006h,000h,09ah,09ah,08ch,00fh,098h,003h,000h	; 90a3  ................
	defb 000h,00ch,000h,09ah,08ah,094h,0ffh,080h,080h,0feh,080h	; 90b3  ...........

; ----------------------------------------------------------------------
; DATOS sonido_humo: Al deshacerse alguien
;   0x90be..0x90c9  (11 bytes)
DATA_sonido_humo:
	defb 086h,00ch,08ah,090h,001h,0cah,090h,000h,048h,019h,000h	; 90be  ........H..

; ----------------------------------------------------------------------
; DATOS partitura_vacia: Apaga el volumen y acaba
;   0x90c9..0x90cd  (4 bytes)
DATA_partitura_vacia:
	defb 080h,014h,0f6h,080h	; 90c9

; ----------------------------------------------------------------------
; DATOS sonido_paso: Un paso del heroe
;   0x90cd..0x90de  (17 bytes)
DATA_sonido_paso:
	defb 086h,00ch,08ch,00fh,08eh,001h,0dch,090h,088h,000h,000h,004h,000h,08ah,080h,0fah	; 90cd  ................
	defb 080h	; 90dd

; ----------------------------------------------------------------------
; DATOS sonido_arma: Al lanzar el arma
;   0x90de..0x910c  (46 bytes)
DATA_sonido_arma:
	defb 086h,00fh,08ch,01eh,088h,000h,000h,001h,000h,08ch,019h,000h,000h,001h,000h,08ch	; 90de  ................
	defb 014h,000h,000h,001h,000h,08ch,00fh,000h,000h,001h,000h,08ch,00ah,000h,000h,001h	; 90ee  ................
	defb 000h,08ch,005h,000h,000h,001h,000h,08ch,000h,000h,000h,001h,000h,080h	; 90fe  ..............

; ----------------------------------------------------------------------
; DATOS sonido_golpe: Al dar, o al recibir
;   0x910c..0x911a  (14 bytes)
DATA_sonido_golpe:
	defb 086h,00fh,08ah,090h,001h,018h,091h,000h,0eeh,00ah,000h,080h,0e5h,080h	; 910c  ..............

; ----------------------------------------------------------------------
; DATOS sonido_coger_1: Al coger algo
;   0x911a..0x9126  (12 bytes)
DATA_sonido_coger_1:
	defb 086h,00fh,08ah,090h,002h,032h,091h,000h,08eh,032h,000h,080h	; 911a  .....2...2..

; ----------------------------------------------------------------------
; DATOS sonido_coger_2: Al coger algo, la otra voz
;   0x9126..0x9136  (16 bytes)
DATA_sonido_coger_2:
	defb 086h,00fh,08ah,090h,002h,034h,091h,001h,0deh,032h,000h,080h,0fah,080h,0f4h,080h	; 9126  .....4...2......

; ----------------------------------------------------------------------
; DATOS peligro_voz_1: Cuando sale alguien, canal A
;   0x9136..0x9146  (16 bytes)
DATA_peligro_voz_1:
	defb 086h,00fh,08ah,08eh,001h,0a1h,091h,090h,002h,08fh,091h,000h,08eh,019h,000h,080h	; 9136  ................

; ----------------------------------------------------------------------
; DATOS peligro_voz_2: Cuando sale alguien, canal B
;   0x9146..0x9156  (16 bytes)
DATA_peligro_voz_2:
	defb 086h,00fh,08ah,08eh,001h,0a1h,091h,090h,002h,095h,091h,000h,050h,019h,000h,080h	; 9146  ............P...

; ----------------------------------------------------------------------
; DATOS peligro_voz_3: Cuando sale alguien, canal C
;   0x9156..0x9166  (16 bytes)
DATA_peligro_voz_3:
	defb 086h,00fh,08ah,08eh,001h,0a1h,091h,090h,002h,09bh,091h,001h,066h,019h,000h,080h	; 9156  ............f...

; ----------------------------------------------------------------------
; DATOS sonido_explosion: El reloj de arena: limpia la pantalla
;   0x9166..0x91a3  (61 bytes)
DATA_sonido_explosion:
	defb 086h,00fh,08ch,000h,088h,000h,000h,006h,000h,08ch,005h,000h,000h,006h,000h,08ch	; 9166  ................
	defb 00ah,000h,000h,006h,000h,08ch,00fh,000h,000h,006h,000h,08ch,014h,000h,000h,006h	; 9176  ................
	defb 000h,08ch,019h,000h,000h,006h,000h,08ah,080h,01eh,0efh,023h,0ebh,028h,080h,0fbh	; 9186  ...........#.(..
	defb 007h,0f7h,00bh,0f3h,080h,0f4h,0f1h,0ech,0e2h,0d3h,080h,0ffh,080h	; 9196  .............

; ----------------------------------------------------------------------
; DATOS las_teclas_de_ahora: Las teclas de ahora
;   0x91a3..0x91a4  (1 bytes)
DATA_las_teclas_de_ahora:
	defb 0ffh	; 91a3

; ----------------------------------------------------------------------
; DATOS las_teclas_de_antes: Las teclas de antes
;   0x91a4..0x91a5  (1 bytes)
DATA_las_teclas_de_antes:
	defb 0ffh	; 91a4

; ----------------------------------------------------------------------
; DATOS se_deja_a_medias_la_vuelta_por_las_fic: Se deja a medias la vuelta por
;   las fichas
;   0x91a5..0x91a6  (1 bytes)
DATA_se_deja_a_medias_la_vuelta_por_las_fic:
	defb 0ffh	; 91a5

; ----------------------------------------------------------------------
; DATOS la_semilla_del_azar: La semilla del azar
;   0x91a6..0x91a8  (2 bytes)
DATA_la_semilla_del_azar:
	defb 0ffh,0ffh	; 91a6

; ----------------------------------------------------------------------
; DATOS su_x_antes_de_moverse: Su X, antes de moverse
;   0x91a8..0x91aa  (2 bytes)
DATA_su_x_antes_de_moverse:
	defb 0ffh,0ffh	; 91a8

; ----------------------------------------------------------------------
; DATOS su_y_antes_de_moverse: Su Y, antes de moverse
;   0x91aa..0x91ac  (2 bytes)
DATA_su_y_antes_de_moverse:
	defb 0ffh,0ffh	; 91aa

; ----------------------------------------------------------------------
; DATOS alto_del_que_se_mira: Alto del que se mira
;   0x91ac..0x91ad  (1 bytes)
DATA_alto_del_que_se_mira:
	defb 0ffh	; 91ac

; ----------------------------------------------------------------------
; DATOS ancho_del_que_se_mira: Ancho del que se mira
;   0x91ad..0x91ae  (1 bytes)
DATA_ancho_del_que_se_mira:
	defb 0ffh	; 91ad

; ----------------------------------------------------------------------
; DATOS que_se_busca_obstaculos_o_lo_otro: Que se busca: obstaculos o lo otro
;   0x91ae..0x91af  (1 bytes)
DATA_que_se_busca_obstaculos_o_lo_otro:
	defb 0ffh	; 91ae

; ----------------------------------------------------------------------
; DATOS el_suelo_con_que_ha_topado: El suelo con que ha topado
;   0x91af..0x91b1  (2 bytes)
DATA_el_suelo_con_que_ha_topado:
	defb 0ffh,0ffh	; 91af

; ----------------------------------------------------------------------
; DATOS la_pared_con_que_ha_topado: La pared con que ha topado
;   0x91b1..0x91b3  (2 bytes)
DATA_la_pared_con_que_ha_topado:
	defb 0ffh,0ffh	; 91b1

; ----------------------------------------------------------------------
; DATOS cuadros_que_han_pasado: Cuadros que han pasado
;   0x91b3..0x91c5  (18 bytes)
DATA_cuadros_que_han_pasado:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 91b3  ................
	defb 0ffh,0ffh	; 91c3

; ----------------------------------------------------------------------
; DATOS x_de_la_esquina_de_la_ventana_en_punto: X de la esquina de la ventana,
;   en puntos
;   0x91c5..0x91c6  (1 bytes)
DATA_x_de_la_esquina_de_la_ventana_en_punto:
	defb 0ffh	; 91c5

; ----------------------------------------------------------------------
; DATOS x_de_la_esquina_byte_alto_la_pantalla: X de la esquina, byte alto: la
;   pantalla
;   0x91c6..0x91c7  (1 bytes)
DATA_x_de_la_esquina_byte_alto_la_pantalla:
	defb 0ffh	; 91c6

; ----------------------------------------------------------------------
; DATOS y_de_la_esquina_de_la_ventana_en_punto: Y de la esquina de la ventana,
;   en puntos
;   0x91c7..0x91c9  (2 bytes)
DATA_y_de_la_esquina_de_la_ventana_en_punto:
	defb 0ffh,0ffh	; 91c7

; ----------------------------------------------------------------------
; DATOS columnas_que_se_recortan_del_trozo: Columnas que se recortan del trozo
;   0x91c9..0x91cb  (2 bytes)
DATA_columnas_que_se_recortan_del_trozo:
	defb 0ffh,0ffh	; 91c9

; ----------------------------------------------------------------------
; DATOS lineas_que_se_recortan_del_trozo: Lineas que se recortan del trozo
;   0x91cb..0x91cd  (2 bytes)
DATA_lineas_que_se_recortan_del_trozo:
	defb 0ffh,0ffh	; 91cb

; ----------------------------------------------------------------------
; DATOS ancho_del_dibujo_en_puntos: Ancho del dibujo, en puntos
;   0x91cd..0x91ce  (1 bytes)
DATA_ancho_del_dibujo_en_puntos:
	defb 0ffh	; 91cd

; ----------------------------------------------------------------------
; DATOS ancho_que_falta_por_llenar: Ancho que falta por llenar
;   0x91ce..0x91cf  (1 bytes)
DATA_ancho_que_falta_por_llenar:
	defb 0ffh	; 91ce

; ----------------------------------------------------------------------
; DATOS alto_del_dibujo: Alto del dibujo
;   0x91cf..0x91d1  (2 bytes)
DATA_alto_del_dibujo:
	defb 0ffh,0ffh	; 91cf

; ----------------------------------------------------------------------
; DATOS columna_donde_se_pinta: Columna donde se pinta
;   0x91d1..0x91d3  (2 bytes)
DATA_columna_donde_se_pinta:
	defb 0ffh,0ffh	; 91d1

; ----------------------------------------------------------------------
; DATOS linea_donde_se_pinta: Linea donde se pinta
;   0x91d3..0x91d5  (2 bytes)
DATA_linea_donde_se_pinta:
	defb 0ffh,0ffh	; 91d3

; ----------------------------------------------------------------------
; DATOS ancho_que_se_ve: Ancho que se ve
;   0x91d5..0x91d7  (2 bytes)
DATA_ancho_que_se_ve:
	defb 0ffh,0ffh	; 91d5

; ----------------------------------------------------------------------
; DATOS alto_que_se_ve: Alto que se ve
;   0x91d7..0x91d9  (2 bytes)
DATA_alto_que_se_ve:
	defb 0ffh,0ffh	; 91d7

; ----------------------------------------------------------------------
; DATOS la_x_de_lo_que_se_pinta: La X de lo que se pinta
;   0x91d9..0x91db  (2 bytes)
DATA_la_x_de_lo_que_se_pinta:
	defb 0ffh,0ffh	; 91d9

; ----------------------------------------------------------------------
; DATOS la_y_de_lo_que_se_pinta: La Y de lo que se pinta
;   0x91db..0x91dd  (2 bytes)
DATA_la_y_de_lo_que_se_pinta:
	defb 0ffh,0ffh	; 91db

; ----------------------------------------------------------------------
; DATOS la_x_de_la_figura_entera: La X de la figura entera
;   0x91dd..0x91df  (2 bytes)
DATA_la_x_de_la_figura_entera:
	defb 0ffh,0ffh	; 91dd

; ----------------------------------------------------------------------
; DATOS la_y_de_la_figura_entera: La Y de la figura entera
;   0x91df..0x91e1  (2 bytes)
DATA_la_y_de_la_figura_entera:
	defb 0ffh,0ffh	; 91df

; ----------------------------------------------------------------------
; DATOS puntos_que_se_quedan_fuera_por_la_izqu: Puntos que se quedan fuera por
;   la izquierda
;   0x91e1..0x91e3  (2 bytes)
DATA_puntos_que_se_quedan_fuera_por_la_izqu:
	defb 0ffh,0ffh	; 91e1

; ----------------------------------------------------------------------
; DATOS lineas_que_se_quedan_fuera_por_arriba: Lineas que se quedan fuera por
;   arriba
;   0x91e3..0x91e5  (2 bytes)
DATA_lineas_que_se_quedan_fuera_por_arriba:
	defb 0ffh,0ffh	; 91e3

; ----------------------------------------------------------------------
; DATOS lo_que_se_salta_de_los_colores: Lo que se salta de los colores
;   0x91e5..0x91e7  (2 bytes)
DATA_lo_que_se_salta_de_los_colores:
	defb 0ffh,0ffh	; 91e5

; ----------------------------------------------------------------------
; DATOS el_dibujo_que_se_repite: El dibujo que se repite
;   0x91e7..0x91e9  (2 bytes)
DATA_el_dibujo_que_se_repite:
	defb 0ffh,0ffh	; 91e7

; ----------------------------------------------------------------------
; DATOS los_colores_que_tocan: Los colores que tocan
;   0x91e9..0x91eb  (2 bytes)
DATA_los_colores_que_tocan:
	defb 0ffh,0ffh	; 91e9

; ----------------------------------------------------------------------
; DATOS donde_van_los_colores_en_el_cuadro: Donde van los colores en el cuadro
;   0x91eb..0x91ed  (2 bytes)
DATA_donde_van_los_colores_en_el_cuadro:
	defb 0ffh,0ffh	; 91eb

; ----------------------------------------------------------------------
; DATOS alto_del_dibujo_que_se_repite: Alto del dibujo que se repite
;   0x91ed..0x91ee  (1 bytes)
DATA_alto_del_dibujo_que_se_repite:
	defb 0ffh	; 91ed

; ----------------------------------------------------------------------
; DATOS ancho_del_dibujo_que_se_repite: Ancho del dibujo que se repite
;   0x91ee..0x91ef  (1 bytes)
DATA_ancho_del_dibujo_que_se_repite:
	defb 0ffh	; 91ee

; ----------------------------------------------------------------------
; DATOS la_lista_de_piezas: La lista de piezas
;   0x91ef..0x91f1  (2 bytes)
DATA_la_lista_de_piezas:
	defb 0ffh,0ffh	; 91ef

; ----------------------------------------------------------------------
; DATOS ancho_del_dibujo_en_medias_columnas: Ancho del dibujo, en medias
;   columnas
;   0x91f1..0x91f2  (1 bytes)
DATA_ancho_del_dibujo_en_medias_columnas:
	defb 0ffh	; 91f1

; ----------------------------------------------------------------------
; DATOS un_byte_que_se_borra_y_no_mira_nadie: Un byte que se borra y no mira
;   nadie
;   0x91f2..0x91f3  (1 bytes)
DATA_un_byte_que_se_borra_y_no_mira_nadie:
	defb 0ffh	; 91f2

; ----------------------------------------------------------------------
; DATOS si_va_sin_mascara: Si va sin mascara
;   0x91f3..0x91f4  (1 bytes)
DATA_si_va_sin_mascara:
	defb 0ffh	; 91f3

; ----------------------------------------------------------------------
; DATOS si_va_del_reves: Si va del reves
;   0x91f4..0x91f5  (1 bytes)
DATA_si_va_del_reves:
	defb 0ffh	; 91f4

; ----------------------------------------------------------------------
; DATOS si_cae_en_media_columna: Si cae en media columna
;   0x91f5..0x91f6  (1 bytes)
DATA_si_cae_en_media_columna:
	defb 0ffh	; 91f5

; ----------------------------------------------------------------------
; DATOS si_es_un_dibujo_de_fondo: Si es un dibujo de fondo
;   0x91f6..0x91f7  (1 bytes)
DATA_si_es_un_dibujo_de_fondo:
	defb 0ffh	; 91f6

; ----------------------------------------------------------------------
; DATOS si_empieza_en_media_columna: Si empieza en media columna
;   0x91f7..0x91f8  (1 bytes)
DATA_si_empieza_en_media_columna:
	defb 0ffh	; 91f7

; ----------------------------------------------------------------------
; DATOS el_color_o_donde_estan: El color, o donde estan
;   0x91f8..0x91fa  (2 bytes)
DATA_el_color_o_donde_estan:
	defb 0ffh,0ffh	; 91f8

; ----------------------------------------------------------------------
; DATOS si_lleva_sus_colores: Si lleva sus colores
;   0x91fa..0x91fb  (1 bytes)
DATA_si_lleva_sus_colores:
	defb 0ffh	; 91fa

; ----------------------------------------------------------------------
; DATOS la_pantalla_donde_empieza_la_que_se_re: La pantalla donde empieza la
;   que se repite
;   0x91fb..0x91fe  (3 bytes)
DATA_la_pantalla_donde_empieza_la_que_se_re:
	defb 0ffh,0ffh,0ffh	; 91fb

; ----------------------------------------------------------------------
; DATOS el_canal_a_de_la_musica: El canal A de la musica
;   0x91fe..0x91ff  (1 bytes)
DATA_el_canal_a_de_la_musica:
	defb 0ffh	; 91fe

; ----------------------------------------------------------------------
; DATOS el_canal_a_desde_el_segundo_byte: El canal A, desde el segundo byte
;   0x91ff..0x9218  (25 bytes)
DATA_el_canal_a_desde_el_segundo_byte:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 91ff  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 920f  .........

; ----------------------------------------------------------------------
; DATOS el_canal_b_de_la_musica: El canal B de la musica
;   0x9218..0x9232  (26 bytes)
DATA_el_canal_b_de_la_musica:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9218  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9228  ..........

; ----------------------------------------------------------------------
; DATOS el_canal_c_de_la_musica: El canal C de la musica
;   0x9232..0x924c  (26 bytes)
DATA_el_canal_c_de_la_musica:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9232  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9242  ..........

; ----------------------------------------------------------------------
; DATOS periodo_del_ruido_si_ha_cambiado: Periodo del ruido, si ha cambiado
;   0x924c..0x924d  (1 bytes)
DATA_periodo_del_ruido_si_ha_cambiado:
	defb 0ffh	; 924c

; ----------------------------------------------------------------------
; DATOS la_mezcla_del_psg: La mezcla del PSG
;   0x924d..0x924e  (1 bytes)
DATA_la_mezcla_del_psg:
	defb 0ffh	; 924d

; ----------------------------------------------------------------------
; DATOS que_canal_se_esta_llevando: Que canal se esta llevando
;   0x924e..0x924f  (1 bytes)
DATA_que_canal_se_esta_llevando:
	defb 0ffh	; 924e

; ----------------------------------------------------------------------
; DATOS la_pila_del_canal_a: La pila del canal A
;   0x924f..0x9263  (20 bytes)
DATA_la_pila_del_canal_a:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 924f  ................
	defb 0ffh,0ffh,0ffh,0ffh	; 925f

; ----------------------------------------------------------------------
; DATOS la_pila_del_canal_b: La pila del canal B
;   0x9263..0x9277  (20 bytes)
DATA_la_pila_del_canal_b:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9263  ................
	defb 0ffh,0ffh,0ffh,0ffh	; 9273

; ----------------------------------------------------------------------
; DATOS la_pila_del_canal_c: La pila del canal C
;   0x9277..0x92e6  (111 bytes)
DATA_la_pila_del_canal_c:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9277  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9287  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9297  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 92a7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 92b7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 92c7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 92d7  ...............

; ----------------------------------------------------------------------
; DATOS los_colores_del_cuadro: Los colores del cuadro
;   0x92e6..0x92fd  (23 bytes)
DATA_los_colores_del_cuadro:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 92e6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 92f6

; ----------------------------------------------------------------------
; DATOS los_colores_del_cuadro_donde_va_el_rec: Los colores del cuadro, donde
;   va el record
;   0x92fd..0x9526  (553 bytes)
DATA_los_colores_del_cuadro_donde_va_el_rec:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 92fd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 930d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 931d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 932d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 933d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 934d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 935d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 936d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 937d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 938d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 939d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 93ad  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 93bd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 93cd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 93dd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 93ed  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 93fd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 940d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 941d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 942d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 943d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 944d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 945d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 946d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 947d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 948d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 949d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 94ad  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 94bd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 94cd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 94dd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 94ed  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 94fd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 950d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 951d  .........

; ----------------------------------------------------------------------
; DATOS los_colores_del_cuadro_la_ultima_fila: Los colores del cuadro, la
;   ultima fila
;   0x9526..0x953e  (24 bytes)
DATA_los_colores_del_cuadro_la_ultima_fila:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9526  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9536  ........

; ----------------------------------------------------------------------
; DATOS la_marca_de_antes_de_las_fichas: La marca de antes de las fichas
;   0x953e..0x9556  (24 bytes)
DATA_la_marca_de_antes_de_las_fichas:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 953e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 954e  ........

; ----------------------------------------------------------------------
; DATOS la_ficha_del_heroe: La ficha del heroe
;   0x9556..0x9557  (1 bytes)
DATA_la_ficha_del_heroe:
	defb 0ffh	; 9556

; ----------------------------------------------------------------------
; DATOS las_marcas_de_lado_del_heroe: Las marcas de lado del heroe
;   0x9557..0x9558  (1 bytes)
DATA_las_marcas_de_lado_del_heroe:
	defb 0ffh	; 9557

; ----------------------------------------------------------------------
; DATOS el_estado_del_heroe: El estado del heroe
;   0x9558..0x955d  (5 bytes)
DATA_el_estado_del_heroe:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh	; 9558

; ----------------------------------------------------------------------
; DATOS la_y_del_heroe: La Y del heroe
;   0x955d..0x955f  (2 bytes)
DATA_la_y_del_heroe:
	defb 0ffh,0ffh	; 955d

; ----------------------------------------------------------------------
; DATOS la_x_del_heroe: La X del heroe
;   0x955f..0x9563  (4 bytes)
DATA_la_x_del_heroe:
	defb 0ffh,0ffh,0ffh,0ffh	; 955f

; ----------------------------------------------------------------------
; DATOS el_arma_que_acaba_de_salir: El arma que acaba de salir
;   0x9563..0x956e  (11 bytes)
DATA_el_arma_que_acaba_de_salir:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9563  ...........

; ----------------------------------------------------------------------
; DATOS las_fichas_de_los_demas: Las fichas de los demas
;   0x956e..0x968e  (288 bytes)
DATA_las_fichas_de_los_demas:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 956e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 957e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 958e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 959e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 95ae  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 95be  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 95ce  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 95de  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 95ee  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 95fe  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 960e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 961e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 962e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 963e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 964e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 965e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 966e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 967e  ................

; ----------------------------------------------------------------------
; DATOS las_fichas_de_las_armas_que_vuelan: Las fichas de las armas que vuelan
;   0x968e..0x96ee  (96 bytes)
DATA_las_fichas_de_las_armas_que_vuelan:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 968e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 969e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 96ae  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 96be  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 96ce  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 96de  ................

; ----------------------------------------------------------------------
; DATOS la_marca_de_despues_de_las_fichas: La marca de despues de las fichas
;   0x96ee..0x96ef  (1 bytes)
DATA_la_marca_de_despues_de_las_fichas:
	defb 0ffh	; 96ee

; ----------------------------------------------------------------------
; DATOS cuantos_hay_en_la_lista_de_pintar: Cuantos hay en la lista de pintar
;   0x96ef..0x96f0  (1 bytes)
DATA_cuantos_hay_en_la_lista_de_pintar:
	defb 0ffh	; 96ef

; ----------------------------------------------------------------------
; DATOS la_lista_de_pintar_por_la_y_de_los_pie: La lista de pintar, por la Y
;   de los pies
;   0x96f0..0x9726  (54 bytes)
DATA_la_lista_de_pintar_por_la_y_de_los_pie:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 96f0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9700  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9710  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9720

; ----------------------------------------------------------------------
; DATOS la_portada_0_o_el_juego_1: La portada (0) o el juego (1)
;   0x9726..0x9727  (1 bytes)
DATA_la_portada_0_o_el_juego_1:
	defb 0ffh	; 9726

; ----------------------------------------------------------------------
; DATOS la_zona_del_nivel: La zona del nivel
;   0x9727..0x9728  (1 bytes)
DATA_la_zona_del_nivel:
	defb 0ffh	; 9727

; ----------------------------------------------------------------------
; DATOS zona_de_los_que_se_quedan: La zona de los que se quedan
;   0x9728..0x9729  (1 bytes)
DATA_zona_de_los_que_se_quedan:
	defb 0ffh	; 9728

; ----------------------------------------------------------------------
; DATOS si_nadie_toca_al_heroe_no_lo_enciende: Si nadie toca al heroe: no lo
;   enciende ninguna rutina
;   0x9729..0x972a  (1 bytes)
DATA_si_nadie_toca_al_heroe_no_lo_enciende:
	defb 0ffh	; 9729

; ----------------------------------------------------------------------
; DATOS cuadros_de_este_segundo: Cuadros de este segundo
;   0x972a..0x972b  (1 bytes)
DATA_cuadros_de_este_segundo:
	defb 0ffh	; 972a

; ----------------------------------------------------------------------
; DATOS segundos_que_faltan: Segundos que faltan
;   0x972b..0x972c  (1 bytes)
DATA_segundos_que_faltan:
	defb 0ffh	; 972b

; ----------------------------------------------------------------------
; DATOS lo_que_avanza_al_saltar_0_parado_3_and: Lo que avanza al saltar: 0
;   parado, 3 andando
;   0x972c..0x972d  (1 bytes)
DATA_lo_que_avanza_al_saltar_0_parado_3_and:
	defb 0ffh	; 972c

; ----------------------------------------------------------------------
; DATOS el_dato_de_la_zona_que_no_mira_nadie: El dato de la zona, que no mira
;   nadie
;   0x972d..0x972e  (1 bytes)
DATA_el_dato_de_la_zona_que_no_mira_nadie:
	defb 0ffh	; 972d

; ----------------------------------------------------------------------
; DATOS el_arma_del_heroe: El arma del heroe
;   0x972e..0x972f  (1 bytes)
DATA_el_arma_del_heroe:
	defb 0ffh	; 972e

; ----------------------------------------------------------------------
; DATOS tope_por_la_izquierda_ya_no_se_vuelve: Tope por la izquierda: ya no se
;   vuelve atras
;   0x972f..0x9731  (2 bytes)
DATA_tope_por_la_izquierda_ya_no_se_vuelve:
	defb 0ffh,0ffh	; 972f

; ----------------------------------------------------------------------
; DATOS la_energia: La energia
;   0x9731..0x9732  (1 bytes)
DATA_la_energia:
	defb 0ffh	; 9731

; ----------------------------------------------------------------------
; DATOS los_objetos_cogidos: Los objetos cogidos
;   0x9732..0x9733  (1 bytes)
DATA_los_objetos_cogidos:
	defb 0ffh	; 9732

; ----------------------------------------------------------------------
; DATOS lo_oscuro_de_abajo: Cuantas lineas de abajo van a oscuras, en
;   caracteres
;   0x9733..0x9734  (1 bytes)
DATA_lo_oscuro_de_abajo:
	defb 0ffh	; 9733

; ----------------------------------------------------------------------
; DATOS los_puntos: Los puntos
;   0x9734..0x9736  (2 bytes)
DATA_los_puntos:
	defb 0ffh,0ffh	; 9734

; ----------------------------------------------------------------------
; DATOS el_record: El record
;   0x9736..0x9738  (2 bytes)
DATA_el_record:
	defb 0ffh,0ffh	; 9736

; ----------------------------------------------------------------------
; DATOS el_final_de_las_variables: El final de las variables
;   0x9738..0x9838  (256 bytes)
DATA_el_final_de_las_variables:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9738  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9748  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9758  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9768  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9778  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9788  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9798  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 97a8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 97b8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 97c8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 97d8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 97e8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 97f8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9808  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9818  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9828  ................

; ----------------------------------------------------------------------
; DATOS marcador_medidas: Ancho, alto y colores
;   0x9838..0x983c  (4 bytes)
DATA_marcador_medidas:
	defb 040h,030h,03ch,09eh	; 9838

; ----------------------------------------------------------------------
; DATOS marcador: El dibujo de abajo: 32 por 6 caracteres
;   0x983c..0x9e3c  (1536 bytes)
DATA_marcador:
	defb 000h,000h,0feh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,01fh,0d1h	; 983c  ................
	defb 045h,0f8h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,07fh,000h,000h	; 984c  E...............
	defb 000h,003h,073h,080h,02ch,000h,034h,010h,00bh,00ch,000h,000h,015h,054h,077h,0eah	; 985c  ..s.,.4......Tw.
	defb 0abh,0eeh,02ah,0a8h,000h,000h,030h,0d0h,008h,02ch,000h,034h,001h,0ceh,0c0h,000h	; 986c  ..*...0..,.4....
	defb 000h,00dh,0e0h,0ceh,0d3h,041h,04bh,06ch,0b4h,092h,0d0h,003h,0aah,0a8h,0afh,0f4h	; 987c  .....AKl........
	defb 05fh,0f5h,015h,055h,0c0h,00bh,049h,02dh,036h,0d2h,082h,0cbh,073h,007h,0b0h,000h	; 988c  _..U..I-6...s...
	defb 000h,037h,070h,071h,000h,0b2h,090h,083h,048h,061h,02ah,01fh,0d5h,050h,067h,0eah	; 989c  .7pq....Ha*..Pg.
	defb 08fh,0e6h,00ah,0abh,0f8h,054h,086h,012h,0c1h,009h,04dh,000h,08eh,00eh,0ech,000h	; 98ac  .....T....M.....
	defb 000h,0ceh,0bch,080h,00ah,00dh,02ah,020h,094h,010h,004h,07fh,0eah,0a0h,0f3h,0fdh	; 98bc  ......* ........
	defb 05fh,0cfh,005h,057h,0feh,020h,008h,029h,004h,054h,0b0h,050h,001h,03dh,073h,000h	; 98cc  _..W. .).T.P.=s.
	defb 003h,038h,07bh,01ah,005h,022h,0ddh,015h,06ah,0a9h,030h,0ffh,0f5h,040h,05fh,0fbh	; 98dc  .8{.."..j.0..@_.
	defb 0bfh,0fah,002h,0afh,0ffh,00ch,095h,056h,0a8h,0bbh,044h,0a0h,058h,0deh,01ch,0c0h	; 98ec  .......V..D.X...
	defb 00ch,0b0h,0ech,06dh,0a2h,0b7h,0eah,0dbh,0b5h,052h,0c0h,07fh,0eah,080h,000h,03fh	; 98fc  ...m.....R.....?
	defb 07eh,000h,005h,057h,0feh,003h,04ah,0adh,0dbh,057h,0edh,045h,0b6h,037h,00dh,030h	; 990c  ~..W..J..W.E.7.0
	defb 031h,063h,0b1h,0bbh,055h,05ah,0bfh,06eh,0d8h,0edh,080h,03fh,0fdh,040h,000h,003h	; 991c  1c..UZ.n...?.@..
	defb 0e0h,000h,002h,0bfh,0fch,001h,0b7h,01bh,076h,0fdh,05ah,0aah,0ddh,08dh,0c6h,08ch	; 992c  ........v.Z.....
	defb 062h,0ceh,0ceh,0ddh,0beh,0f5h,0d5h,0d5h,0fdh,0bbh,040h,03fh,0fah,080h,03fh,080h	; 993c  b.........@?..?.
	defb 000h,0f8h,001h,05fh,0fch,002h,0ddh,0bfh,0abh,0abh,0afh,07dh,0bbh,073h,073h,046h	; 994c  ..._.......}.ssF
	defb 0c5h,0bbh,017h,0ffh,0ffh,0efh,07bh,0bfh,0f7h,0fdh,0e0h,01fh,0fdh,000h,05fh,078h	; 995c  ......{......._x
	defb 00fh,054h,002h,0bfh,0f8h,007h,0bfh,0efh,0fdh,0deh,0f7h,0ffh,0ffh,0e8h,0ddh,0a3h	; 996c  .T..............
	defb 08bh,0ech,06dh,0d7h,0f7h,0d7h,0beh,0f7h,0dfh,0f8h,0b0h,01fh,0feh,080h,0ffh,0f5h	; 997c  ..m.............
	defb 057h,0e0h,001h,07fh,0f8h,00dh,01fh,0fbh,0efh,07dh,0ebh,0efh,0ebh,0b6h,037h,0d1h	; 998c  W........}....7.
	defb 095h,030h,0beh,0ffh,0beh,0efh,0efh,0feh,0fbh,0ddh,0e8h,00fh,0fdh,000h,0beh,0feh	; 999c  .0..............
	defb 0beh,08dh,002h,0bfh,0f0h,017h,0bbh,0dfh,07fh,0f7h,0f7h,07dh,0ffh,07dh,00ch,0a9h	; 99ac  ...........}.}..
	defb 088h,0c1h,06dh,0edh,0dbh,0fdh,0ffh,0bfh,0feh,0feh,0f8h,00fh,0feh,080h,041h,0bdh	; 99bc  ..m...........A.
	defb 07dh,017h,001h,07fh,0f0h,01fh,07fh,07fh,0fdh,0ffh,0bfh,0dbh,0b7h,0b6h,083h,011h	; 99cc  }...............
	defb 083h,002h,0d7h,0bfh,0afh,0dfh,0ffh,0f7h,0ffh,0ffh,0dch,007h,0ffh,000h,01ch,06fh	; 99dc  ...............o
	defb 0beh,03dh,002h,0ffh,0e0h,03bh,0ffh,0ffh,0efh,0ffh,0fbh,0f5h,0fdh,0ebh,040h,0c1h	; 99ec  .=...;........@.
	defb 044h,005h,000h,000h,0ffh,000h,000h,0fbh,000h,000h,0fch,003h,0feh,080h,067h,016h	; 99fc  D.............g.
	defb 0f4h,066h,005h,07fh,0c0h,03fh,000h,000h,0dfh,000h,000h,0ffh,000h,000h,0a0h,022h	; 9a0c  .f...?........."
	defb 02ah,00ah,0ffh,0ffh,06ah,0ffh,0ffh,07eh,0ffh,0ffh,076h,001h,0ffh,040h,059h,08fh	; 9a1c  *...j..~..v..@Y.
	defb 079h,098h,002h,0ffh,080h,06eh,0ffh,0ffh,07eh,0ffh,0ffh,056h,0ffh,0ffh,050h,054h	; 9a2c  y....n..~..V..PT
	defb 011h,005h,000h,000h,0b5h,000h,000h,02dh,000h,000h,0beh,000h,0ffh,080h,026h,066h	; 9a3c  .......-......&f
	defb 0a6h,064h,005h,0ffh,000h,07dh,000h,000h,0b4h,000h,000h,0adh,000h,000h,0a0h,088h	; 9a4c  .d...}..........
	defb 000h,08dh,000h,000h,0bdh,000h,000h,0bdh,000h,000h,0bbh,000h,07fh,0c0h,001h,09bh	; 9a5c  ................
	defb 049h,080h,00bh,0feh,000h,0ddh,000h,000h,0bdh,000h,000h,0bdh,000h,000h,0b1h,000h	; 9a6c  I...............
	defb 001h,015h,000h,000h,0adh,000h,000h,0bdh,000h,000h,0bfh,080h,03fh,0a0h,004h,0c5h	; 9a7c  ............?...
	defb 0d3h,020h,007h,0fch,001h,0fdh,000h,000h,0bdh,000h,000h,0b5h,000h,000h,0a8h,080h	; 9a8c  . ..............
	defb 000h,089h,000h,000h,085h,000h,000h,0adh,000h,000h,0bdh,0c0h,01fh,0d0h,00ah,00bh	; 9a9c  ................
	defb 0e6h,050h,00bh,0f8h,003h,0bdh,000h,000h,0b5h,000h,000h,0a1h,000h,000h,091h,000h	; 9aac  .P..............
	defb 000h,05dh,000h,000h,0adh,000h,000h,095h,000h,000h,0a8h,0e0h,00fh,0e8h,004h,017h	; 9abc  .]..............
	defb 0d8h,020h,017h,0f0h,007h,015h,000h,000h,0a9h,000h,000h,0b5h,000h,000h,0bah,000h	; 9acc  . ..............
	defb 000h,095h,000h,000h,0bdh,000h,000h,0adh,000h,000h,0bdh,070h,007h,0f4h,030h,066h	; 9adc  ...........p..0f
	defb 0e6h,00ch,02fh,0e0h,00eh,0bdh,000h,000h,0b5h,000h,000h,0bdh,000h,000h,0a9h,000h	; 9aec  ../.............
	defb 001h,021h,000h,000h,09dh,000h,000h,0bdh,000h,000h,0bfh,0f8h,003h,0fah,06fh,09bh	; 9afc  .!............o.
	defb 059h,0f6h,05fh,0c0h,01fh,0fdh,000h,000h,0bdh,000h,000h,0b9h,000h,000h,084h,080h	; 9b0c  Y._.............
	defb 000h,095h,000h,000h,0b9h,000h,000h,0b5h,000h,000h,000h,0fch,001h,0fch,0d0h,05eh	; 9b1c  ...............^
	defb 0fah,00bh,03fh,080h,03fh,0edh,000h,000h,0adh,000h,000h,09dh,000h,000h,0a9h,000h	; 9b2c  ..?.?...........
	defb 000h,0adh,000h,000h,0bdh,000h,000h,09dh,000h,000h,0bfh,06eh,000h,0feh,0ffh,0dfh	; 9b3c  ...........n....
	defb 07bh,0ffh,07fh,000h,077h,079h,000h,000h,0b9h,000h,000h,0bdh,000h,000h,0b5h,000h	; 9b4c  {...wy..........
	defb 001h,019h,000h,000h,0adh,000h,000h,0bdh,000h,000h,055h,07fh,000h,0fch,0efh,0efh	; 9b5c  ..........U.....
	defb 0f7h,0efh,03fh,000h,0ffh,0bdh,000h,000h,0bdh,000h,000h,0b5h,000h,000h,098h,080h	; 9b6c  ..?.............
	defb 000h,08dh,000h,000h,0b5h,000h,000h,0adh,000h,000h,000h,0fbh,080h,07eh,0deh,057h	; 9b7c  .............~.W
	defb 0eeh,077h,07eh,001h,0dfh,0fdh,000h,000h,0b5h,000h,000h,0adh,000h,000h,0b1h,000h	; 9b8c  .w~.............
	defb 000h,059h,000h,000h,09dh,000h,000h,0bdh,000h,000h,07eh,0dfh,0c0h,07eh,0b9h,0a8h	; 9b9c  .Y........~..~..
	defb 015h,01fh,07eh,003h,0fbh,0d9h,000h,000h,0bdh,000h,000h,0b9h,000h,000h,09ah,000h	; 9bac  ..~.............
	defb 000h,08dh,000h,000h,0b9h,000h,000h,0b5h,000h,000h,05ah,0f7h,0e0h,03eh,0f2h,0deh	; 9bbc  ..........Z..>..
	defb 0bah,08dh,07ch,007h,0efh,0b5h,000h,000h,0adh,000h,000h,09dh,000h,000h,0b1h,000h	; 9bcc  ..|.............
	defb 000h,055h,000h,000h,0bdh,000h,000h,0bdh,000h,000h,075h,06dh,0b0h,01eh,073h,07fh	; 9bdc  .U........um..s.
	defb 07fh,04eh,078h,00dh,0b6h,0f9h,000h,000h,0bdh,000h,000h,0bdh,000h,000h,0aah,000h	; 9bec  .Nx.............
	defb 000h,089h,000h,000h,081h,000h,000h,081h,000h,000h,068h,0ffh,0fch,00fh,065h,0e7h	; 9bfc  ..........h...e.
	defb 0e6h,0a6h,0f0h,03fh,0fdh,06dh,000h,000h,081h,000h,000h,081h,000h,000h,091h,000h	; 9c0c  ...?.m..........
	defb 000h,085h,000h,000h,0ffh,000h,000h,0ffh,000h,000h,059h,055h,081h,002h,02bh,091h	; 9c1c  ..........YU..+.
	defb 089h,0d4h,040h,000h,000h,001h,000h,000h,0ffh,000h,000h,0ffh,000h,000h,0a1h,000h	; 9c2c  ..@.............
	defb 005h,00ah,0ffh,0ffh,000h,000h,000h,000h,000h,000h,068h,000h,03ch,0c0h,02fh,000h	; 9c3c  ..........h.<./.
	defb 000h,0b4h,002h,000h,000h,000h,000h,000h,000h,007h,083h,081h,000h,01fh,050h,0a0h	; 9c4c  ..............P.
	defb 01ah,005h,000h,001h,007h,0ffh,0ffh,0ffh,0ffh,0fdh,054h,0aah,072h,070h,016h,001h	; 9c5c  ..........T.rp..
	defb 000h,068h,00eh,03ch,07ch,03eh,07ch,03ch,07dh,0f3h,079h,07ch,0ffh,0e0h,0a0h,058h	; 9c6c  .h.<|>|<}.y|...X
	defb 061h,002h,0ebh,06dh,01fh,0ffh,0ffh,0ffh,0ffh,0f2h,06ah,0aah,0bdh,068h,01ch,002h	; 9c7c  a..m......j..h..
	defb 080h,038h,016h,066h,066h,060h,066h,066h,05bh,00eh,0cch,0c1h,01ch,017h,040h,086h	; 9c8c  .8.ff`ff[.....@.
	defb 0c6h,0c1h,051h,0f9h,07fh,0ffh,0ffh,0ffh,0ffh,0cdh,056h,0aah,09fh,07ch,00ch,001h	; 9c9c  ..Q.......V..|..
	defb 000h,030h,03eh,066h,066h,078h,066h,066h,035h,0e5h,08ch,0f3h,0b1h,0fah,083h,063h	; 9cac  .0>ffxff5......c
	defb 08bh,0b0h,0f8h,0bdh,000h,000h,000h,000h,000h,000h,06ah,0aah,0abh,05ch,00ch,01ah	; 9cbc  ..........j..\..
	defb 0b0h,030h,07ah,066h,07ch,060h,07ch,07eh,05ch,031h,08ch,0c5h,0b3h,0bfh,00dh,0d1h	; 9ccc  .0zf|`|~\1......
	defb 08fh,0ech,05bh,0d5h,01ah,0aah,0aah,0aah,0aah,0a0h,052h,000h,095h,076h,006h,034h	; 9cdc  ..[.......R..v.4
	defb 05ch,060h,056h,066h,060h,060h,066h,066h,07bh,0e6h,0f8h,0cfh,0b2h,0ech,037h,0f1h	; 9cec  \`Vf``ff{.....7.
	defb 087h,0bbh,036h,0f9h,005h,055h,055h,055h,055h,057h,064h,0aah,042h,06eh,002h,05ah	; 9cfc  ..6..UUUUWd.Bn.Z
	defb 0bah,040h,0fah,03ch,060h,03eh,066h,066h,07ch,00fh,003h,01eh,0c5h,058h,0ddh,0e1h	; 9d0c  .@.<`>ff|....X..
	defb 085h,08eh,0cdh,05dh,000h,000h,000h,000h,000h,000h,048h,000h,03ch,095h,001h,02ch	; 9d1c  ...]......H.<..,
	defb 074h,080h,0b2h,000h,000h,000h,000h,000h,05fh,0b5h,0feh,0e9h,07ah,0e3h,071h,0a1h	; 9d2c  t......._...z.q.
	defb 042h,0e7h,0b2h,0a9h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,069h,055h,041h,03bh,080h,010h	; 9d3c  B.........iUA;..
	defb 008h,005h,041h,000h,000h,000h,000h,000h,0a4h,06fh,055h,054h,095h,04dh,0e7h,042h	; 9d4c  ..A......oUT.M.B
	defb 031h,0d3h,0ech,054h,000h,000h,000h,000h,000h,000h,048h,0a9h,02eh,0cch,0d0h,06bh	; 9d5c  1..T......H....k
	defb 0d6h,00bh,022h,09ah,0f5h,0edh,0deh,0dfh,05ah,0bdh,0eeh,0eah,02ah,037h,0cbh,08ch	; 9d6c  ..".....Z...*7..
	defb 00ch,0e9h,0fbh,00ah,0edh,0ebh,06eh,0a5h,0adh,094h,055h,010h,0e5h,031h,068h,035h	; 9d7c  ......n...U..1h5
	defb 06ch,000h,08ch,025h,00bh,05ah,02bh,0b5h,0a5h,056h,0d5h,095h,050h,0dfh,097h,030h	; 9d8c  l..%.Z+..V..P..0
	defb 003h,03ch,0fch,0a0h,053h,057h,0bdh,00bh,004h,008h,042h,02dh,05ah,0cah,080h,040h	; 9d9c  .<..SW....B-Z..@
	defb 002h,001h,053h,05ah,0b4h,0adh,010h,0c8h,0d0h,0bdh,0eah,0cah,005h,03fh,03ch,0c0h	; 9dac  ..SZ.........?<.
	defb 000h,0cfh,078h,00dh,024h,0bah,0d0h,001h,0b0h,0d3h,07eh,0d2h,005h,004h,000h,03dh	; 9dbc  ..x.$.....~....=
	defb 0bch,000h,020h,0a0h,04bh,072h,0cbh,00dh,080h,00bh,05dh,024h,0b0h,01eh,0f3h,000h	; 9dcc  .. .Kr....]$....
	defb 000h,033h,0f0h,03ah,0cbh,04dh,000h,000h,0cbh,02ch,000h,000h,000h,000h,000h,02ah	; 9ddc  .3.:.M...,.....*
	defb 0d4h,000h,000h,000h,000h,020h,034h,0d3h,000h,000h,0b2h,0d3h,05ch,00fh,0cch,000h	; 9dec  ..... 4.....\...
	defb 000h,00ch,0d8h,0e0h,030h,000h,000h,000h,004h,000h,0bfh,000h,000h,000h,000h,015h	; 9dfc  ....0...........
	defb 068h,000h,000h,000h,000h,000h,000h,020h,000h,000h,000h,00ch,007h,01bh,030h,000h	; 9e0c  h...... ......0.
	defb 000h,003h,07fh,080h,000h,000h,000h,000h,000h,000h,055h,000h,000h,000h,000h,004h	; 9e1c  ..........U.....
	defb 0e0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,0feh,0c0h,000h	; 9e2c  ................

; ----------------------------------------------------------------------
; DATOS marcador_colores: Sus colores
;   0x9e3c..0x9efc  (192 bytes)
DATA_marcador_colores:
	defb 0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,081h,081h,081h,041h,041h	; 9e3c  ..............AA
	defb 041h,041h,081h,081h,081h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h	; 9e4c  AA..............
	defb 0a1h,0a1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,081h,081h,081h,091h,091h	; 9e5c  ................
	defb 091h,091h,081h,081h,081h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0a1h,0a1h	; 9e6c  ................
	defb 0a1h,0a1h,0d1h,061h,0b1h,0d1h,061h,0b1h,0d1h,061h,0b1h,0b1h,081h,081h,091h,091h	; 9e7c  ...a..a..a......
	defb 091h,091h,081h,081h,0b1h,0b1h,001h,001h,0b1h,001h,001h,0b1h,001h,001h,0a1h,0a1h	; 9e8c  ................
	defb 0a1h,0a1h,0d1h,061h,0b1h,0d1h,061h,0b1h,0d1h,061h,0f1h,0b1h,0b1h,081h,091h,091h	; 9e9c  ...a..a..a......
	defb 091h,091h,081h,0b1h,0b1h,0b1h,001h,001h,0b1h,001h,001h,0b1h,001h,001h,0a1h,0a1h	; 9eac  ................
	defb 0a1h,0a1h,0b1h,0b1h,071h,071h,071h,071h,071h,071h,0f1h,071h,0d1h,0b1h,091h,081h	; 9ebc  ....qqqqqq.q....
	defb 081h,091h,0b1h,0f8h,0f8h,0f8h,0f8h,0f8h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0a1h,0a1h	; 9ecc  ................
	defb 0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0e1h,0a1h,0a1h,0a1h,0a1h,091h	; 9edc  ................
	defb 091h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h	; 9eec  ................

; ----------------------------------------------------------------------
; DATOS vacio_del_final: Sin usar: 0xFF
;   0x9efc..0xa800  (2308 bytes)
DATA_vacio_del_final:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9efc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9f0c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9f1c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9f2c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9f3c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9f4c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9f5c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9f6c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9f7c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9f8c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9f9c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9fac  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9fbc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9fcc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9fdc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9fec  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9ffc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a00c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a01c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a02c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a03c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a04c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a05c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a06c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a07c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a08c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a09c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a0ac  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a0bc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a0cc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a0dc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a0ec  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a0fc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a10c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a11c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a12c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a13c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a14c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a15c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a16c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a17c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a18c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a19c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a1ac  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a1bc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a1cc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a1dc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a1ec  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a1fc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a20c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a21c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a22c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a23c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a24c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a25c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a26c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a27c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a28c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a29c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a2ac  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a2bc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a2cc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a2dc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a2ec  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a2fc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a30c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a31c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a32c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a33c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a34c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a35c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a36c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a37c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a38c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a39c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a3ac  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a3bc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a3cc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a3dc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a3ec  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a3fc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a40c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a41c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a42c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a43c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a44c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a45c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a46c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a47c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a48c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a49c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a4ac  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a4bc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a4cc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a4dc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a4ec  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a4fc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a50c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a51c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a52c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a53c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a54c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a55c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a56c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a57c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a58c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a59c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a5ac  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a5bc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a5cc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a5dc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a5ec  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a5fc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a60c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a61c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a62c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a63c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a64c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a65c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a66c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a67c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a68c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a69c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a6ac  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a6bc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a6cc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a6dc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a6ec  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a6fc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a70c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a71c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a72c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a73c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a74c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a75c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a76c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a77c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a78c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a79c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a7ac  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a7bc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a7cc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a7dc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a7ec  ................
	defb 0ffh,0ffh,0ffh,0ffh	; a7fc
