; ==========================================================================
; SIRWOOD - MSX (Opera Soft) - la tercera fase, el castillo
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
l836bh:	equ 0x0836b
l851dh:	equ 0x0851d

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
	ld sp,096fah		;0104   ; ancho, alto y colores
	call prepara_todo		;0107   ; variables, pantalla y marcador
	call puntos_de_la_otra_fase		;010a   ; los que hubiera en 0x0080, detras de AIGOR
otra_vez:		; Una partida mas, o la portada
	ld sp,096fah		;010d   ; ancho, alto y colores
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
; CODIGO 0x011e..0x01c8  (170 bytes)
; ======================================================================


empieza:		; La portada o el juego
	call partida_nueva		;011e   ; puntos, energia y zona, al principio
	call cuantas_filas_hay		;0121   ; el alto, entre ocho
	call musica_en_marcha		;0124   ; las tres partituras
	call pon_a_los_primeros		;0127   ; el heroe, o los letreros de la portada
	ld a,(095e7h)		;012a   ; la portada (0) o el juego (1)
	or a			;012d   ; la portada (0) o el juego (1): es cero?
	jp nz,entra_en_la_zona		;012e   ; no: pone sus capas, sus topes y los que tocan
	ret			;0131   ; fin de empieza
suelto_pausa:		; Miraria la pausa; nadie lo llama
	ld a,(0900dh)		;0132   ; las teclas de ahora
	ld (0900eh),a		;0135   ; guarda las teclas de antes
	call lee_mando		;0138   ; teclas y palancas, a la vez
	call mira_pausa		;013b   ; abandonar y parar
	call una_imagen		;013e   ; mueve a todos, el decorado, y a la pantalla
	ld e,000h		;0141
	jr suelto_pausa_1		;0143   ; adelante, a 0x0145: cuadros que han pasado
suelto_pausa_1:
	ld a,(0901dh)		;0145   ; cuadros que han pasado
	cp e			;0148   ; cuadros que han pasado, contra E
	jr c,suelto_pausa_1		;0149   ; si: atras, a 0x0145: cuadros que han pasado
	xor a			;014b   ; A a cero, para cuadros que han pasado
	ld (0901dh),a		;014c   ; guarda cuadros que han pasado
	ret			;014f   ; fin de suelto_pausa
partida_nueva:		; Puntos, energia y zona, al principio
	xor a			;0150   ; A a cero, para la zona del nivel
	ld (095e8h),a		;0151   ; guarda la zona del nivel
	ld (095e9h),a		;0154   ; guarda la zona de los que se quedan
	ld (095f3h),a		;0157   ; guarda los objetos cogidos
	ld (095f5h),a		;015a   ; guarda si los rayos del mago estan en marcha
	ld a,001h		;015d   ; 1, para el arma del heroe
	ld (095efh),a		;015f   ; guarda el arma del heroe
	call ventana_al_principio		;0162   ; sin tope
	ld a,030h		;0165   ; 0x30, para la energia
	ld (095f2h),a		;0167   ; guarda la energia
	ld hl,(001c8h)		;016a   ; donde se dejan los puntos de la fase anterior
	ld (095f6h),hl		;016d   ; guarda los puntos
	call pinta_los_puntos		;0170   ; los puntos y el record
	call pinta_la_energia		;0173   ; la raya, de derecha a izquierda
	jp borra_los_objetos		;0176   ; los seis huecos
ventana_al_principio:		; Sin tope
	ld a,002h		;0179   ; 2, para imagenes que faltan para dejar de pintar el techo
	ld (095eeh),a		;017b   ; guarda imagenes que faltan para dejar de pintar el techo
	ld hl,00000h		;017e
	ld (095f0h),hl		;0181   ; guarda tope por la izquierda: ya no se vuelve atras
	ld (077ffh),hl		;0184   ; guarda X de la ventana
	ld (07825h),hl		;0187   ; guarda linea de la ventana en la pantalla
	ld hl,00090h		;018a
	ld (07829h),hl		;018d   ; guarda alto de la ventana, en puntos
	ret			;0190   ; fin de ventana_al_principio
puntos_de_la_otra_fase:		; Los que hubiera en 0x0080, detras de AIGOR
	ld hl,00000h		;0191
	ld (001c8h),hl		;0194   ; guarda donde se dejan los puntos de la fase anterior
	ld (095f6h),hl		;0197   ; guarda los puntos
	ld (095f8h),hl		;019a   ; guarda el record
	ld b,005h		;019d   ; 5 vueltas
	ld hl,04cf1h		;019f   ; AIGOR
	ld iy,00080h		;01a2
puntos_de_la_otra_fase_1:
	ld a,(iy+000h)		;01a6   ; los puntos
	cp (hl)			;01a9   ; los puntos, contra AIGOR
	ret nz			;01aa   ; sale de puntos_de_la_otra_fase si no es igual (los puntos)
	inc hl			;01ab   ; HL al byte siguiente de AIGOR
	inc iy		;01ac   ; IY al byte siguiente: los puntos
	djnz puntos_de_la_otra_fase_1		;01ae   ; repite desde 0x01A6, 5 vueltas: los puntos
	ld l,(iy+000h)		;01b0   ; los puntos
	ld h,(iy+001h)		;01b3   ; los puntos, byte alto
	ld (095f6h),hl		;01b6   ; guarda los puntos
	ld (001c8h),hl		;01b9   ; guarda donde se dejan los puntos de la fase anterior
	ld l,(iy+002h)		;01bc   ; el record
	ld h,(iy+003h)		;01bf   ; el record, byte alto
	ld (095f8h),hl		;01c2   ; guarda el record
	jp pinta_los_puntos		;01c5   ; los puntos y el record

; ----------------------------------------------------------------------
; DATOS donde_se_dejan_los_puntos_de_la_fase_a: Donde se dejan los puntos de
;   la fase anterior
;   0x01c8..0x01ca  (2 bytes)
DATA_donde_se_dejan_los_puntos_de_la_fase_a:
	defb 0ffh,0ffh	; 01c8

; ======================================================================
; CODIGO 0x01ca..0x02b4  (234 bytes)
; ======================================================================


limpia_fichas:		; Las fichas desde HL, a cero
	ld e,l			;01ca
	ld d,h			;01cb
	inc de			;01cc   ; DE al byte siguiente, para la proxima
	push hl			;01cd   ; guarda HL: hace falta para otra cosa (la marca de despues de las fichas)
	ld c,e			;01ce
	ld b,d			;01cf
	ld hl,095b2h		;01d0   ; la marca de despues de las fichas
	or a			;01d3   ; sin acarreo, para restar bien
	sbc hl,bc		;01d4   ; la marca de despues de las fichas - BC
	ld c,l			;01d6   ; la marca de despues de las fichas, byte bajo, a C
	ld b,h			;01d7   ; la marca de despues de las fichas, byte alto, a B
	pop hl			;01d8   ; HL otra vez: la marca de antes de las fichas
	ld (hl),000h		;01d9
	ldir		;01db   ; copia BC bytes de HL a DE
	ld a,0ffh		;01dd   ; 0xFF, para la marca de antes de las fichas
	ld (09402h),a		;01df   ; guarda la marca de antes de las fichas
	ld (095b2h),a		;01e2   ; guarda la marca de despues de las fichas
	ret			;01e5   ; fin de limpia_fichas
mira_pausa:		; Abandonar y parar
	ld a,(0900dh)		;01e6   ; las teclas de ahora
	bit 7,a		;01e9   ; abandonar?
	jr nz,acaba_el_programa		;01eb   ; si: pasa a la portada, o al reves
	bit 6,a		;01ed   ; parar?
	ret z			;01ef   ; sale de mira_pausa si es cero
	call espera_soltar		;01f0   ; hasta que se suelte
	call espera_pausa		;01f3   ; hasta que se vuelva a pulsar
espera_soltar:		; Hasta que se suelte
	call lee_mando		;01f6   ; teclas y palancas, a la vez
	bit 6,a		;01f9   ; bit 6 de las teclas?
	jr nz,espera_soltar		;01fb   ; si: hasta que se suelte
	ret			;01fd   ; fin de espera_soltar
espera_pausa:		; Hasta que se vuelva a pulsar
	call lee_mando		;01fe   ; teclas y palancas, a la vez
	bit 6,a		;0201   ; bit 6 de las teclas?
	jr z,espera_pausa		;0203   ; no: hasta que se vuelva a pulsar
	ret			;0205   ; fin de espera_pausa
acaba_el_programa:		; Pasa a la portada, o al reves
	xor a			;0206   ; A a cero, para si nadie toca al heroe
	ld (095eah),a		;0207   ; guarda si nadie toca al heroe: no lo enciende ninguna rutina
	inc a			;020a
	ld (095e7h),a		;020b   ; guarda la portada (0) o el juego (1)
cambia_de_modo:		; De la portada al juego, y al reves
	ld a,(095e7h)		;020e   ; la portada (0) o el juego (1)
	xor 001h		;0211   ; la portada (0) o el juego (1), con los bits de 1 del reves
	ld (095e7h),a		;0213   ; guarda la portada (0) o el juego (1)
	jp otra_vez		;0216   ; una partida mas, o la portada
entra_en_la_zona:		; Pone sus capas, sus topes y los que tocan
	ld a,(095e8h)		;0219   ; la zona del nivel
	ld de,0000ah		;021c   ; lo que se multiplica: 0x000A
	call multiplica		;021f   ; HL = A x DE
	ex de,hl			;0222   ; HL pasa a DE: HL = A x DE
	ld iy,04a20h		;0223   ; diez bytes por nivel
	add iy,de		;0227   ; IY, 10 mas: a lo que sigue
	ld l,(iy+002h)		;0229   ; las capas
	ld h,(iy+003h)		;022c   ; las capas, byte alto
	ld (07815h),hl		;022f   ; guarda las cuatro capas del decorado
	ld l,(iy+004h)		;0232   ; tope por la derecha
	ld h,(iy+005h)		;0235   ; el tope, byte alto
	ld (0780dh),hl		;0238   ; guarda tope de la ventana por la derecha
	ld l,(iy+006h)		;023b   ; los obstaculos
	ld h,(iy+007h)		;023e   ; los obstaculos, byte alto
	ld (07819h),hl		;0241   ; guarda los obstaculos de cada pantalla
	ld l,(iy+008h)		;0244   ; las salidas
	ld h,(iy+009h)		;0247   ; las salidas, byte alto
	ld (0781bh),hl		;024a   ; guarda lo que no son obstaculos, de cada pantalla
	push iy		;024d   ; guarda IY mientras llama a limpia_fichas
	ld hl,09432h		;024f   ; las fichas de los demas
	call limpia_fichas		;0252   ; las fichas desde HL, a cero
	pop iy		;0255   ; IY otra vez: la lista de fichas
	ld l,(iy+000h)		;0257   ; la lista de fichas
	ld h,(iy+001h)		;025a   ; la lista, byte alto
	ld (0781fh),hl		;025d   ; guarda la lista de fichas que se esta poniendo
	ld a,002h		;0260   ; desde que ficha: 2
	jp pon_la_lista		;0262   ; los de la lista IX, en las fichas o en la reserva
zona_siguiente:		; LEVEL 1, 2...
	call ventana_al_principio		;0265   ; sin tope
	call pon_a_los_primeros		;0268   ; el heroe, o los letreros de la portada
	jp entra_en_la_zona		;026b   ; pone sus capas, sus topes y los que tocan
pon_a_los_primeros:		; El heroe, o los letreros de la portada
	ld hl,0941ah		;026e   ; la ficha del heroe
	call limpia_fichas		;0271   ; las fichas desde HL, a cero
	ld hl,04a51h		;0274   ; 2 fichas
	ld de,00090h		;0277
	ld c,0c0h		;027a
	ld a,(095e7h)		;027c   ; la portada (0) o el juego (1)
	or a			;027f   ; la portada (0) o el juego (1): es cero?
	jr z,pon_a_los_primeros_1		;0280   ; si: adelante, a 0x028D: marcas de la ventana
	call silencio		;0282   ; las tres voces, a nada
	ld hl,04a4ah		;0285   ; 1 fichas
	ld de,00000h		;0288
	ld c,040h		;028b
pon_a_los_primeros_1:
	ld a,c			;028d   ; desde que ficha para pon_la_lista
	ld (077fah),a		;028e   ; guarda marcas de la ventana
	ld (0781fh),hl		;0291   ; guarda la lista de fichas que se esta poniendo
	ld (07801h),de		;0294   ; guarda Y de la ventana
	xor a			;0298   ; A a cero, para los de la lista IX, en las fichas o en la reserva
	jp pon_la_lista		;0299   ; los de la lista IX, en las fichas o en la reserva
silencio:		; Las tres voces, a nada
	ld hl,08f34h		;029c   ; apaga el volumen y acaba
	ld de,08f34h		;029f   ; apaga el volumen y acaba
	ld bc,08f34h		;02a2
	jp pon_musica		;02a5   ; HL, DE y BC, las tres partituras
musica_en_marcha:		; Las tres partituras
	ld hl,089dbh		;02a8   ; la musica, canal A
	ld de,08ad9h		;02ab   ; la musica, canal B
	ld bc,08a9eh		;02ae
	jp pon_musica		;02b1   ; HL, DE y BC, las tres partituras

; ----------------------------------------------------------------------
; DATOS figura_02B4: el tipo 0: 1 piezas
;   0x02b4..0x02b7  (3 bytes)
DATA_figura_02B4:
	defb 081h,0b7h,002h	; 02b4

; ----------------------------------------------------------------------
; DATOS piezas_02B7: Las de el tipo 0: Y, X, X del reves y dibujo
;   0x02b7..0x02bc  (5 bytes)
DATA_piezas_02B7:
	defb 008h,000h,000h,056h,02dh	; 02b7

; ----------------------------------------------------------------------
; DATOS figura_02BC: el tipo 0: 1 piezas
;   0x02bc..0x02bf  (3 bytes)
DATA_figura_02BC:
	defb 081h,0bfh,002h	; 02bc

; ----------------------------------------------------------------------
; DATOS piezas_02BF: Las de el tipo 0: Y, X, X del reves y dibujo
;   0x02bf..0x02c4  (5 bytes)
DATA_piezas_02BF:
	defb 000h,008h,0f8h,014h,02ch	; 02bf

; ----------------------------------------------------------------------
; DATOS figura_02C4: el tipo 0: 1 piezas
;   0x02c4..0x02c7  (3 bytes)
DATA_figura_02C4:
	defb 081h,0c7h,002h	; 02c4

; ----------------------------------------------------------------------
; DATOS piezas_02C7: Las de el tipo 0: Y, X, X del reves y dibujo
;   0x02c7..0x02cc  (5 bytes)
DATA_piezas_02C7:
	defb 008h,000h,000h,058h,02eh	; 02c7

; ----------------------------------------------------------------------
; DATOS figura_02CC: el tipo 2: 2 piezas
;   0x02cc..0x02cf  (3 bytes)
DATA_figura_02CC:
	defb 082h,0cfh,002h	; 02cc

; ----------------------------------------------------------------------
; DATOS piezas_02CF: Las de el tipo 2: Y, X, X del reves y dibujo
;   0x02cf..0x02d9  (10 bytes)
DATA_piezas_02CF:
	defb 000h,000h,000h,004h,012h,004h,0fch,000h,0c2h,011h	; 02cf  ..........

; ----------------------------------------------------------------------
; DATOS figura_02D9: el tipo 2: 2 piezas
;   0x02d9..0x02dc  (3 bytes)
DATA_figura_02D9:
	defb 082h,0dch,002h	; 02d9

; ----------------------------------------------------------------------
; DATOS piezas_02DC: Las de el tipo 2: Y, X, X del reves y dibujo
;   0x02dc..0x02e6  (10 bytes)
DATA_piezas_02DC:
	defb 000h,000h,000h,004h,012h,000h,000h,000h,066h,012h	; 02dc  ........f.

; ----------------------------------------------------------------------
; DATOS figura_02E6: el tipo 2: 2 piezas
;   0x02e6..0x02e9  (3 bytes)
DATA_figura_02E6:
	defb 082h,0e9h,002h	; 02e6

; ----------------------------------------------------------------------
; DATOS piezas_02E9: Las de el tipo 2: Y, X, X del reves y dibujo
;   0x02e9..0x02f3  (10 bytes)
DATA_piezas_02E9:
	defb 000h,000h,000h,004h,012h,004h,004h,000h,0dah,012h	; 02e9  ..........

; ----------------------------------------------------------------------
; DATOS cadena_02F3: el tipo 3: las piezas las lleva la ficha
;   0x02f3..0x02f4  (1 bytes)
DATA_cadena_02F3:
	defb 0c0h	; 02f3

; ----------------------------------------------------------------------
; DATOS colgantes_02F4: Los dibujos de lo que cuelga: el eslabon y la punta
;   0x02f4..0x0302  (14 bytes)
DATA_colgantes_02F4:
	defb 06ch,026h,0dah,025h,048h,025h,024h,024h,024h,024h,092h,023h,0b6h,024h	; 02f4  l&.%H%$$$$.#.$

; ----------------------------------------------------------------------
; DATOS figura_0302: el tipo 4: 9 piezas
;   0x0302..0x0305  (3 bytes)
DATA_figura_0302:
	defb 089h,005h,003h	; 0302

; ----------------------------------------------------------------------
; DATOS piezas_0305: Las de el tipo 4: Y, X, X del reves y dibujo
;   0x0305..0x0332  (45 bytes)
DATA_piezas_0305:
	defb 000h,0f0h,000h,0bch,01fh,000h,000h,000h,07ah,01fh,000h,010h,000h,0b4h,01eh,000h	; 0305  ........z.......
	defb 020h,000h,0feh,01fh,000h,030h,000h,0feh,01fh,000h,048h,000h,040h,020h,000h,058h	; 0315   ....0....H.@ .X
	defb 000h,030h,01eh,000h,068h,000h,07ah,01fh,000h,078h,000h,0b4h,01eh	; 0325  .0..h.z..x...

; ----------------------------------------------------------------------
; DATOS cadena_0332: el tipo 5: las piezas las lleva la ficha
;   0x0332..0x0333  (1 bytes)
DATA_cadena_0332:
	defb 0c0h	; 0332

; ----------------------------------------------------------------------
; DATOS colgantes_0333: Los dibujos de lo que cuelga: el eslabon y la punta
;   0x0333..0x0343  (16 bytes)
DATA_colgantes_0333:
	defb 0f6h,01eh,0eeh,01dh,0b4h,01eh,072h,01eh,082h,020h,07ah,01fh,0b4h,01eh,038h,01fh	; 0333  ......r.. z...8.

; ----------------------------------------------------------------------
; DATOS figura_0343: el tipo 23: 6 piezas
;   0x0343..0x0346  (3 bytes)
DATA_figura_0343:
	defb 086h,046h,003h	; 0343

; ----------------------------------------------------------------------
; DATOS piezas_0346: Las de el tipo 23: Y, X, X del reves y dibujo
;   0x0346..0x0364  (30 bytes)
DATA_piezas_0346:
	defb 000h,000h,000h,0c4h,020h,000h,010h,000h,0b4h,01eh,000h,020h,000h,038h,01fh,000h	; 0346  .... ...... .8..
	defb 030h,000h,0b4h,01eh,000h,040h,000h,0c4h,020h,000h,058h,000h,08ah,021h	; 0356  0....@.. .X..!

; ----------------------------------------------------------------------
; DATOS cadena_0364: el tipo 5: las piezas las lleva la ficha
;   0x0364..0x0365  (1 bytes)
DATA_cadena_0364:
	defb 080h	; 0364

; ----------------------------------------------------------------------
; DATOS colgantes_0365: Los dibujos de lo que cuelga: el eslabon y la punta
;   0x0365..0x0369  (4 bytes)
DATA_colgantes_0365:
	defb 0feh,026h,0feh,026h	; 0365

; ----------------------------------------------------------------------
; DATOS cadena_0369: el tipo 5: las piezas las lleva la ficha
;   0x0369..0x036a  (1 bytes)
DATA_cadena_0369:
	defb 080h	; 0369

; ----------------------------------------------------------------------
; DATOS colgantes_036A: Los dibujos de lo que cuelga: el eslabon y la punta
;   0x036a..0x036e  (4 bytes)
DATA_colgantes_036A:
	defb 06eh,027h,06eh,027h	; 036a

; ----------------------------------------------------------------------
; DATOS cadena_036E: el tipo 5: las piezas las lleva la ficha
;   0x036e..0x036f  (1 bytes)
DATA_cadena_036E:
	defb 080h	; 036e

; ----------------------------------------------------------------------
; DATOS colgantes_036F: Los dibujos de lo que cuelga: el eslabon y la punta
;   0x036f..0x0373  (4 bytes)
DATA_colgantes_036F:
	defb 0deh,027h,0deh,027h	; 036f

; ----------------------------------------------------------------------
; DATOS figura_0373: el tipo 14: 1 piezas
;   0x0373..0x0376  (3 bytes)
DATA_figura_0373:
	defb 081h,076h,003h	; 0373

; ----------------------------------------------------------------------
; DATOS piezas_0376: Las de el tipo 14: Y, X, X del reves y dibujo
;   0x0376..0x037b  (5 bytes)
DATA_piezas_0376:
	defb 0f8h,000h,000h,06eh,022h	; 0376

; ----------------------------------------------------------------------
; DATOS figura_037B: el tipo 14: 1 piezas
;   0x037b..0x037e  (3 bytes)
DATA_figura_037B:
	defb 081h,07eh,003h	; 037b

; ----------------------------------------------------------------------
; DATOS piezas_037E: Las de el tipo 14: Y, X, X del reves y dibujo
;   0x037e..0x0383  (5 bytes)
DATA_piezas_037E:
	defb 0e8h,000h,000h,0cch,021h	; 037e

; ----------------------------------------------------------------------
; DATOS figura_0383: el tipo 16: 3 piezas
;   0x0383..0x0386  (3 bytes)
DATA_figura_0383:
	defb 083h,086h,003h	; 0383

; ----------------------------------------------------------------------
; DATOS piezas_0386: Las de el tipo 16: Y, X, X del reves y dibujo
;   0x0386..0x0395  (15 bytes)
DATA_piezas_0386:
	defb 000h,000h,020h,078h,007h,001h,008h,000h,0f6h,006h,010h,010h,000h,0d0h,005h	; 0386  .. x...........

; ----------------------------------------------------------------------
; DATOS figura_0395: el tipo 16: 3 piezas
;   0x0395..0x0398  (3 bytes)
DATA_figura_0395:
	defb 083h,098h,003h	; 0395

; ----------------------------------------------------------------------
; DATOS piezas_0398: Las de el tipo 16: Y, X, X del reves y dibujo
;   0x0398..0x03a7  (15 bytes)
DATA_piezas_0398:
	defb 000h,000h,020h,078h,007h,000h,008h,000h,0f6h,006h,010h,010h,000h,032h,006h	; 0398  .. x.........2.

; ----------------------------------------------------------------------
; DATOS figura_03A7: el tipo 16: 3 piezas
;   0x03a7..0x03aa  (3 bytes)
DATA_figura_03A7:
	defb 083h,0aah,003h	; 03a7

; ----------------------------------------------------------------------
; DATOS piezas_03AA: Las de el tipo 16: Y, X, X del reves y dibujo
;   0x03aa..0x03b9  (15 bytes)
DATA_piezas_03AA:
	defb 000h,000h,020h,078h,007h,001h,008h,000h,0f6h,006h,010h,010h,000h,094h,006h	; 03aa  .. x...........

; ----------------------------------------------------------------------
; DATOS figura_03B9: el tipo 16: 2 piezas
;   0x03b9..0x03bc  (3 bytes)
DATA_figura_03B9:
	defb 082h,0bch,003h	; 03b9

; ----------------------------------------------------------------------
; DATOS piezas_03BC: Las de el tipo 16: Y, X, X del reves y dibujo
;   0x03bc..0x03c6  (10 bytes)
DATA_piezas_03BC:
	defb 001h,000h,000h,0bah,007h,010h,008h,000h,0d0h,005h	; 03bc  ..........

; ----------------------------------------------------------------------
; DATOS figura_03C6: el tipo 16: 2 piezas
;   0x03c6..0x03c9  (3 bytes)
DATA_figura_03C6:
	defb 082h,0c9h,003h	; 03c6

; ----------------------------------------------------------------------
; DATOS piezas_03C9: Las de el tipo 16: Y, X, X del reves y dibujo
;   0x03c9..0x03d3  (10 bytes)
DATA_piezas_03C9:
	defb 000h,000h,000h,0bah,007h,010h,008h,000h,032h,006h	; 03c9  ........2.

; ----------------------------------------------------------------------
; DATOS figura_03D3: el tipo 16: 2 piezas
;   0x03d3..0x03d6  (3 bytes)
DATA_figura_03D3:
	defb 082h,0d6h,003h	; 03d3

; ----------------------------------------------------------------------
; DATOS piezas_03D6: Las de el tipo 16: Y, X, X del reves y dibujo
;   0x03d6..0x03e0  (10 bytes)
DATA_piezas_03D6:
	defb 001h,000h,000h,0bah,007h,010h,008h,000h,094h,006h	; 03d6  ..........

; ----------------------------------------------------------------------
; DATOS figura_03E0: el tipo 16: 2 piezas
;   0x03e0..0x03e3  (3 bytes)
DATA_figura_03E0:
	defb 082h,0e3h,003h	; 03e0

; ----------------------------------------------------------------------
; DATOS piezas_03E3: Las de el tipo 16: Y, X, X del reves y dibujo
;   0x03e3..0x03ed  (10 bytes)
DATA_piezas_03E3:
	defb 000h,0f8h,008h,03ch,008h,010h,008h,000h,094h,006h	; 03e3  ...<......

; ----------------------------------------------------------------------
; DATOS figura_03ED: el tipo 13: 4 piezas
;   0x03ed..0x03f0  (3 bytes)
DATA_figura_03ED:
	defb 084h,0f0h,003h	; 03ed

; ----------------------------------------------------------------------
; DATOS piezas_03F0: Las de el tipo 13: Y, X, X del reves y dibujo
;   0x03f0..0x0404  (20 bytes)
DATA_piezas_03F0:
	defb 001h,000h,000h,03eh,019h,009h,0f0h,000h,080h,01ah,019h,0f0h,000h,09ch,018h,028h	; 03f0  ...>...........(
	defb 000h,000h,0f4h,014h	; 0400

; ----------------------------------------------------------------------
; DATOS figura_0404: el tipo 13: 4 piezas
;   0x0404..0x0407  (3 bytes)
DATA_figura_0404:
	defb 084h,007h,004h	; 0404

; ----------------------------------------------------------------------
; DATOS piezas_0407: Las de el tipo 13: Y, X, X del reves y dibujo
;   0x0407..0x041b  (20 bytes)
DATA_piezas_0407:
	defb 000h,000h,000h,03eh,019h,008h,0f0h,000h,080h,01ah,018h,0f0h,000h,09ch,018h,028h	; 0407  ...>...........(
	defb 000h,000h,0f6h,015h	; 0417

; ----------------------------------------------------------------------
; DATOS figura_041B: el tipo 13: 4 piezas
;   0x041b..0x041e  (3 bytes)
DATA_figura_041B:
	defb 084h,01eh,004h	; 041b

; ----------------------------------------------------------------------
; DATOS piezas_041E: Las de el tipo 13: Y, X, X del reves y dibujo
;   0x041e..0x0432  (20 bytes)
DATA_piezas_041E:
	defb 001h,000h,000h,03eh,019h,009h,0f0h,000h,080h,01ah,019h,0f0h,000h,09ch,018h,028h	; 041e  ...>...........(
	defb 000h,000h,0f8h,016h	; 042e

; ----------------------------------------------------------------------
; DATOS figura_0432: el tipo 13: 3 piezas
;   0x0432..0x0435  (3 bytes)
DATA_figura_0432:
	defb 083h,035h,004h	; 0432

; ----------------------------------------------------------------------
; DATOS piezas_0435: Las de el tipo 13: Y, X, X del reves y dibujo
;   0x0435..0x0444  (15 bytes)
DATA_piezas_0435:
	defb 001h,000h,000h,03eh,019h,019h,0f0h,000h,0fah,017h,028h,000h,000h,0f8h,016h	; 0435  ...>......(....

; ----------------------------------------------------------------------
; DATOS cadena_0444: el tipo 18: las piezas las lleva la ficha
;   0x0444..0x0445  (1 bytes)
DATA_cadena_0444:
	defb 080h	; 0444

; ----------------------------------------------------------------------
; DATOS colgantes_0445: Los dibujos de lo que cuelga: el eslabon y la punta
;   0x0445..0x0449  (4 bytes)
DATA_colgantes_0445:
	defb 0e2h,01ah,080h,01ah	; 0445

; ----------------------------------------------------------------------
; DATOS figura_0449: el tipo 20: 2 piezas
;   0x0449..0x044c  (3 bytes)
DATA_figura_0449:
	defb 082h,04ch,004h	; 0449

; ----------------------------------------------------------------------
; DATOS piezas_044C: Las de el tipo 20: Y, X, X del reves y dibujo
;   0x044c..0x0456  (10 bytes)
DATA_piezas_044C:
	defb 001h,000h,000h,086h,00ah,018h,008h,000h,000h,009h	; 044c  ..........

; ----------------------------------------------------------------------
; DATOS figura_0456: el tipo 20: 2 piezas
;   0x0456..0x0459  (3 bytes)
DATA_figura_0456:
	defb 082h,059h,004h	; 0456

; ----------------------------------------------------------------------
; DATOS piezas_0459: Las de el tipo 20: Y, X, X del reves y dibujo
;   0x0459..0x0463  (10 bytes)
DATA_piezas_0459:
	defb 000h,000h,000h,086h,00ah,018h,008h,000h,082h,009h	; 0459  ..........

; ----------------------------------------------------------------------
; DATOS figura_0463: el tipo 20: 2 piezas
;   0x0463..0x0466  (3 bytes)
DATA_figura_0463:
	defb 082h,066h,004h	; 0463

; ----------------------------------------------------------------------
; DATOS piezas_0466: Las de el tipo 20: Y, X, X del reves y dibujo
;   0x0466..0x0470  (10 bytes)
DATA_piezas_0466:
	defb 001h,000h,000h,086h,00ah,018h,008h,000h,004h,00ah	; 0466  ..........

; ----------------------------------------------------------------------
; DATOS figura_0470: el tipo 20: 2 piezas
;   0x0470..0x0473  (3 bytes)
DATA_figura_0470:
	defb 082h,073h,004h	; 0470

; ----------------------------------------------------------------------
; DATOS piezas_0473: Las de el tipo 20: Y, X, X del reves y dibujo
;   0x0473..0x047d  (10 bytes)
DATA_piezas_0473:
	defb 001h,000h,000h,078h,00bh,018h,008h,000h,000h,009h	; 0473  ...x......

; ----------------------------------------------------------------------
; DATOS figura_047D: el tipo 19: 2 piezas
;   0x047d..0x0480  (3 bytes)
DATA_figura_047D:
	defb 082h,080h,004h	; 047d

; ----------------------------------------------------------------------
; DATOS piezas_0480: Las de el tipo 19: Y, X, X del reves y dibujo
;   0x0480..0x048a  (10 bytes)
DATA_piezas_0480:
	defb 000h,000h,000h,004h,01bh,020h,008h,0f8h,008h,01dh	; 0480  ..... ....

; ----------------------------------------------------------------------
; DATOS figura_048A: el tipo 19: 2 piezas
;   0x048a..0x048d  (3 bytes)
DATA_figura_048A:
	defb 082h,08dh,004h	; 048a

; ----------------------------------------------------------------------
; DATOS piezas_048D: Las de el tipo 19: Y, X, X del reves y dibujo
;   0x048d..0x0497  (10 bytes)
DATA_piezas_048D:
	defb 000h,000h,000h,004h,01bh,020h,008h,0f8h,04ah,01dh	; 048d  ..... ..J.

; ----------------------------------------------------------------------
; DATOS figura_0497: el tipo 19: 2 piezas
;   0x0497..0x049a  (3 bytes)
DATA_figura_0497:
	defb 082h,09ah,004h	; 0497

; ----------------------------------------------------------------------
; DATOS piezas_049A: Las de el tipo 19: Y, X, X del reves y dibujo
;   0x049a..0x04a4  (10 bytes)
DATA_piezas_049A:
	defb 000h,000h,000h,006h,01ch,020h,008h,0f8h,008h,01dh	; 049a  ..... ....

; ----------------------------------------------------------------------
; DATOS figura_04A4: el tipo 24: 4 piezas
;   0x04a4..0x04a7  (3 bytes)
DATA_figura_04A4:
	defb 084h,0a7h,004h	; 04a4

; ----------------------------------------------------------------------
; DATOS piezas_04A7: Las de el tipo 24: Y, X, X del reves y dibujo
;   0x04a7..0x04bb  (20 bytes)
DATA_piezas_04A7:
	defb 010h,010h,018h,03eh,013h,010h,028h,000h,03eh,093h,000h,000h,028h,0a0h,013h,0fch	; 04a7  ...>..(.>...(...
	defb 018h,010h,032h,014h	; 04b7

; ----------------------------------------------------------------------
; DATOS figura_04BB: el tipo 27: 2 piezas
;   0x04bb..0x04be  (3 bytes)
DATA_figura_04BB:
	defb 082h,0beh,004h	; 04bb

; ----------------------------------------------------------------------
; DATOS piezas_04BE: Las de el tipo 27: Y, X, X del reves y dibujo
;   0x04be..0x04c8  (10 bytes)
DATA_piezas_04BE:
	defb 000h,000h,000h,08ch,01dh,000h,018h,018h,08ch,09dh	; 04be  ..........

; ----------------------------------------------------------------------
; DATOS dibujo_04C8: el tipo 7: 16 por 16 puntos, con su mascara
;   0x04c8..0x050a  (66 bytes)
DATA_dibujo_04C8:
	defb 004h,010h,001h,00fh,00fh,008h,001h,0f0h,0f0h,008h,001h,096h,05ah,008h,001h,00fh	; 04c8  ............Z...
	defb 00fh,008h,000h,034h,04ah,000h,000h,02dh,00fh,000h,001h,05ah,0e1h,008h,007h,0a5h	; 04d8  ...4J..-...Z....
	defb 0d2h,00ch,03ch,05ah,0e1h,086h,069h,0c3h,0c3h,0c3h,078h,03ch,03ch,02dh,078h,087h	; 04e8  ..<Z..i...x<<-x.
	defb 0c3h,0e1h,078h,03ch,03ch,02dh,02dh,0c3h,00fh,0c3h,007h,0b4h,03ch,04ah,003h,00fh	; 04f8  ..x<<--.....<J..
	defb 00fh,00ch	; 0508

; ----------------------------------------------------------------------
; DATOS dibujo_050A: el tipo 8: 16 por 16 puntos, con su mascara
;   0x050a..0x054c  (66 bytes)
DATA_dibujo_050A:
	defb 004h,010h,003h,00fh,00fh,00ch,016h,0f0h,0f0h,086h,034h,00fh,096h,04ah,025h,03ch	; 050a  ..........4..J%<
	defb 078h,0c2h,016h,05ah,0e1h,086h,003h,087h,01eh,00ch,001h,078h,0e1h,008h,003h,087h	; 051a  x..Z.......x....
	defb 01eh,00ch,003h,087h,01eh,00ch,001h,078h,0e1h,008h,003h,087h,01eh,00ch,016h,01eh	; 052a  .......x........
	defb 0e1h,086h,025h,02dh,0b4h,0c2h,034h,01eh,05ah,04ah,016h,0f0h,0f0h,086h,003h,00fh	; 053a  ..%-..4.ZJ......
	defb 00fh,00ch	; 054a

; ----------------------------------------------------------------------
; DATOS dibujo_054C: el tipo 7: 16 por 16 puntos, con su mascara
;   0x054c..0x058e  (66 bytes)
DATA_dibujo_054C:
	defb 004h,010h,000h,000h,000h,000h,003h,00fh,00fh,00ch,016h,0f0h,0f0h,086h,034h,078h	; 054c  ..............4x
	defb 0e1h,0c2h,025h,0e1h,078h,04ah,025h,0d2h,0b4h,0c2h,025h,0a5h,0d2h,0c2h,025h,05ah	; 055c  ..%.xJ%...%...%Z
	defb 069h,0c2h,025h,04bh,0a5h,0c2h,025h,02dh,05ah,0c2h,025h,05ah,0b4h,0c2h,025h,02dh	; 056c  i.%K..%-Z.%Z..%-
	defb 05ah,0c2h,034h,00fh,0a5h,0c2h,016h,0f0h,0f0h,086h,003h,00fh,00fh,00ch,000h,000h	; 057c  Z.4.............
	defb 000h,000h	; 058c

; ----------------------------------------------------------------------
; DATOS dibujo_058E: el tipo 9: 16 por 16 puntos, con su mascara
;   0x058e..0x05d0  (66 bytes)
DATA_dibujo_058E:
	defb 004h,010h,000h,007h,00eh,000h,001h,03ch,0c3h,008h,003h,0d2h,0b4h,00ch,016h,078h	; 058e  .......<.......x
	defb 0e1h,086h,025h,078h,0b4h,04ah,02dh,0e1h,0f0h,0c3h,04bh,0d2h,05ah,0a5h,04bh,0e1h	; 059e  ..%x.J-...K.Z.K.
	defb 0f0h,0a5h,04bh,0f0h,0e1h,0e1h,04bh,078h,0d2h,0e1h,04bh,069h,078h,069h,04bh,03ch	; 05ae  ..K...Kx..KixiK<
	defb 03ch,0e1h,04bh,01eh,0f0h,0a5h,04bh,00fh,04bh,0a5h,078h,0f0h,0f0h,0e1h,00fh,00fh	; 05be  <.K...K.K.x.....
	defb 00fh,00fh	; 05ce

; ----------------------------------------------------------------------
; DATOS dibujo_05D0: el tipo 16: 24 por 16 puntos, con su mascara
;   0x05d0..0x0632  (98 bytes)
DATA_dibujo_05D0:
	defb 006h,010h,012h,0e1h,069h,0d2h,086h,000h,012h,05ah,078h,0b4h,0c3h,000h,003h,0f0h	; 05d0  ....i....Zx.....
	defb 0a5h,0d2h,069h,00ch,001h,03ch,0f0h,078h,0b4h,084h,000h,007h,0c3h,0e1h,0f0h,00ch	; 05e0  ..i..<.x........
	defb 001h,03ch,03ch,03ch,01eh,008h,003h,0f0h,0e1h,0c3h,087h,000h,016h,0d2h,0b4h,00fh	; 05f0  .<<<............
	defb 087h,008h,034h,0b4h,0c3h,0a5h,078h,00eh,034h,05ah,00fh,0d2h,02dh,0c3h,016h,0b4h	; 0600  ..4...x.4Z..-...
	defb 086h,069h,0d2h,0e1h,003h,0d2h,0e1h,016h,03ch,0c3h,007h,0f0h,0c3h,00bh,078h,086h	; 0610  .i......<.....x.
	defb 03ch,05ah,03ch,01ah,0b4h,00ch,078h,0a5h,0f0h,01ah,0c3h,008h,03ch,0f0h,0e1h,00bh	; 0620  <Z<...x.....<...
	defb 00eh,000h	; 0630

; ----------------------------------------------------------------------
; DATOS dibujo_0632: el tipo 16: 24 por 16 puntos, con su mascara
;   0x0632..0x0694  (98 bytes)
DATA_dibujo_0632:
	defb 006h,010h,000h,078h,0d2h,0d2h,00eh,000h,000h,05ah,0a5h,096h,0a5h,000h,000h,03ch	; 0632  ...x.....Z.....<
	defb 0f0h,0b4h,0c3h,000h,000h,007h,0a5h,0e1h,0c2h,000h,000h,034h,05ah,05ah,02dh,000h	; 0642  ...........4ZZ-.
	defb 000h,016h,0b4h,0b4h,087h,000h,000h,003h,0f0h,078h,00ch,000h,000h,012h,0b4h,0e1h	; 0652  .........x......
	defb 008h,000h,000h,012h,0e1h,0c3h,000h,000h,000h,003h,0c3h,0e1h,008h,000h,000h,001h	; 0662  ................
	defb 0f0h,078h,00ch,000h,000h,001h,05ah,0a5h,084h,000h,000h,007h,0b4h,078h,00eh,000h	; 0672  .x....Z......x..
	defb 000h,03ch,04bh,087h,0c2h,000h,000h,078h,0b4h,078h,0c2h,000h,000h,03ch,0f0h,0f0h	; 0682  .<K....x.x...<..
	defb 086h,000h	; 0692

; ----------------------------------------------------------------------
; DATOS dibujo_0694: el tipo 16: 24 por 16 puntos, con su mascara
;   0x0694..0x06f6  (98 bytes)
DATA_dibujo_0694:
	defb 006h,010h,012h,0c3h,0a5h,0f0h,086h,000h,012h,069h,0f0h,0f0h,0c3h,008h,003h,0f0h	; 0694  .........i......
	defb 0e1h,0a5h,0b4h,00ch,001h,03ch,0b4h,0f0h,069h,008h,000h,00fh,0c3h,0c3h,0f0h,00ch	; 06a4  .....<..i.......
	defb 001h,05ah,03ch,03ch,02dh,086h,003h,0a5h,0e1h,0f0h,087h,00ch,016h,01eh,078h,078h	; 06b4  .Z<<-.........xx
	defb 02dh,084h,025h,0a5h,0b4h,0f0h,0f0h,00eh,034h,05ah,01ah,0d2h,069h,0c3h,016h,087h	; 06c4  -.%.....4Z..i...
	defb 087h,078h,0d2h,0e1h,003h,0d2h,069h,007h,03ch,0c3h,007h,0b4h,0c3h,00bh,0d2h,086h	; 06d4  .x....i.<.......
	defb 03ch,05ah,03ch,01ah,0f0h,00ch,078h,0a5h,0f0h,00bh,0c3h,008h,03ch,0f0h,069h,009h	; 06e4  <Z<...x.....<.i.
	defb 00eh,000h	; 06f4

; ----------------------------------------------------------------------
; DATOS dibujo_06F6: el tipo 16: 32 por 16 puntos, con su mascara
;   0x06f6..0x0778  (130 bytes)
DATA_dibujo_06F6:
	defb 008h,010h,000h,003h,00bh,00fh,00eh,000h,000h,000h,000h,01eh,096h,0f0h,0c3h,008h	; 06f6  ................
	defb 000h,000h,001h,078h,0e1h,02dh,0f0h,00eh,00ch,000h,001h,0e1h,0f0h,0d2h,069h,0c3h	; 0706  ...x.-........i.
	defb 086h,000h,000h,05ah,01eh,0b4h,03ch,0f0h,0c3h,00ch,001h,02dh,069h,069h,04bh,0d2h	; 0716  ...Z..<....-iiK.
	defb 02dh,086h,003h,0c3h,096h,05ah,03ch,02dh,05ah,0c2h,012h,0a5h,069h,0a5h,00fh,04bh	; 0726  -....Z<-Z...i..K
	defb 0c3h,0c2h,00bh,03ch,0d2h,0c3h,00fh,02dh,078h,086h,00ch,007h,078h,096h,00fh,01eh	; 0736  ...<...-x...x...
	defb 00fh,00ch,087h,00fh,0f0h,02dh,0a5h,02dh,008h,000h,069h,0f0h,00fh,0f0h,0f0h,05ah	; 0746  .....-.-..i....Z
	defb 00ch,000h,0d2h,0e1h,0f0h,0f0h,0b4h,0e1h,008h,000h,0b4h,0f0h,0f0h,0e1h,05ah,069h	; 0756  ..............Zi
	defb 000h,000h,096h,0b4h,04bh,0f0h,03ch,0b4h,008h,000h,00dh,00bh,006h,078h,0d2h,05ah	; 0766  ....K.<......x.Z
	defb 008h,000h	; 0776

; ----------------------------------------------------------------------
; DATOS dibujo_0778: el tipo 16: 8 por 32 puntos, con su mascara
;   0x0778..0x07ba  (66 bytes)
DATA_dibujo_0778:
	defb 002h,020h,000h,007h,001h,00fh,001h,0a5h,001h,087h,001h,0a5h,001h,087h,001h,0a5h	; 0778  . ..............
	defb 001h,087h,001h,0a5h,001h,087h,001h,0a5h,001h,087h,003h,0a5h,007h,087h,02dh,0a5h	; 0788  ..............-.
	defb 078h,00fh,078h,02dh,02dh,087h,007h,0a5h,003h,087h,001h,0a5h,001h,087h,001h,0a5h	; 0798  x.x--...........
	defb 001h,087h,001h,0a5h,001h,087h,001h,0a5h,001h,087h,001h,0a5h,001h,087h,001h,02dh	; 07a8  ...............-
	defb 000h,007h	; 07b8

; ----------------------------------------------------------------------
; DATOS dibujo_07BA: el tipo 16: 32 por 16 puntos, con su mascara
;   0x07ba..0x083c  (130 bytes)
DATA_dibujo_07BA:
	defb 008h,010h,000h,000h,003h,00fh,00bh,00eh,007h,008h,007h,00fh,00fh,03ch,03ch,0c3h	; 07ba  .............<<.
	defb 03ch,008h,02dh,0a5h,0a5h,087h,069h,069h,087h,008h,078h,0f0h,0f0h,0b4h,069h,0c3h	; 07ca  <.-...ii..x...i.
	defb 0b4h,008h,00fh,00fh,00fh,03ch,03ch,0a5h,03ch,00ch,001h,02dh,069h,087h,04bh,05ah	; 07da  .....<<.<..-i.KZ
	defb 04bh,086h,003h,0c3h,096h,04bh,03ch,0a5h,0d2h,0c2h,012h,0a5h,069h,087h,04bh,069h	; 07ea  K....K<.....i.Ki
	defb 0c3h,0c2h,003h,03ch,0d2h,0c3h,02dh,0b4h,078h,086h,000h,007h,078h,096h,01eh,0d2h	; 07fa  ...<..-.x...x...
	defb 00fh,00ch,007h,00bh,0f0h,069h,0b4h,0f0h,00ch,000h,03ch,085h,00fh,0f0h,0e1h,0e1h	; 080a  .....i....<.....
	defb 000h,000h,069h,05ah,0d2h,0f0h,0d2h,0c3h,000h,000h,078h,05ah,0e1h,0e1h,0f0h,0e1h	; 081a  ..iZ......xZ....
	defb 000h,000h,03ch,0b4h,02dh,0f0h,02dh,0a5h,008h,000h,007h,00bh,00ah,078h,096h,05ah	; 082a  ..<.-.-......x.Z
	defb 008h,000h	; 083a

; ----------------------------------------------------------------------
; DATOS dibujo_083C: el tipo 16: 32 por 16 puntos, con su mascara
;   0x083c..0x08be  (130 bytes)
DATA_dibujo_083C:
	defb 008h,010h,000h,000h,000h,007h,00bh,00fh,00eh,000h,000h,000h,001h,03ch,096h,0f0h	; 083c  .............<..
	defb 0c3h,008h,000h,000h,001h,0f0h,0e1h,02dh,0b4h,00ch,000h,000h,001h,04bh,0f0h,0d2h	; 084c  .......-.....K..
	defb 05ah,086h,000h,000h,000h,01eh,01eh,0b4h,02dh,0c2h,000h,001h,00dh,02dh,069h,069h	; 085c  Z.......-....-ii
	defb 05ah,04bh,003h,00fh,087h,0c3h,0b4h,05ah,069h,0e1h,016h,0f0h,05ah,0a5h,069h,0e1h	; 086c  ZK.....Zi...Z.i.
	defb 0c3h,04ah,034h,096h,0e1h,03ch,0d2h,0c3h,03ch,04bh,007h,0e1h,0c3h,00bh,078h,087h	; 087c  .J4..<..<K....x.
	defb 069h,0e1h,001h,03ch,0b4h,00fh,0f0h,00fh,069h,069h,000h,007h,069h,0f0h,00fh,096h	; 088c  i..<....ii..i...
	defb 03ch,0c3h,000h,001h,0b4h,0e1h,0f0h,069h,087h,00eh,000h,000h,00fh,0f0h,0f0h,0d2h	; 089c  <......i........
	defb 069h,0c3h,000h,000h,012h,01eh,01eh,0f0h,0b4h,0e1h,000h,000h,001h,009h,009h,0f0h	; 08ac  i...............
	defb 0e1h,0e1h	; 08bc

; ----------------------------------------------------------------------
; DATOS dibujo_08BE: el tipo 12: 32 por 8 puntos, con su mascara
;   0x08be..0x0900  (66 bytes)
DATA_dibujo_08BE:
	defb 008h,008h,000h,000h,000h,007h,008h,000h,007h,008h,007h,00fh,00fh,03ch,00fh,00fh	; 08be  .............<..
	defb 03ch,008h,02dh,0a5h,0a5h,087h,05ah,05ah,04bh,008h,078h,0f0h,0f0h,0b4h,01eh,01eh	; 08ce  <.-...ZZK.x.....
	defb 03ch,008h,00fh,00fh,00fh,03ch,00fh,00fh,03ch,008h,000h,000h,000h,007h,008h,000h	; 08de  <....<..<.......
	defb 007h,008h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 08ee  ................
	defb 000h,000h	; 08fe

; ----------------------------------------------------------------------
; DATOS dibujo_0900: el tipo 20: 32 por 16 puntos, con su mascara
;   0x0900..0x0982  (130 bytes)
DATA_dibujo_0900:
	defb 008h,010h,000h,007h,00fh,02dh,03ch,008h,000h,000h,003h,03ch,0f0h,0f0h,0e1h,00ch	; 0900  .....-<....<....
	defb 000h,000h,016h,0f0h,0f0h,0b4h,096h,00eh,000h,000h,025h,0f0h,0b4h,0c3h,02dh,0c3h	; 0910  ..........%...-.
	defb 000h,000h,034h,0f0h,0c3h,03ch,05ah,069h,00eh,000h,016h,0b4h,03ch,01eh,0a5h,087h	; 0920  ..4..<Zi....<...
	defb 0c3h,008h,003h,04bh,0c3h,087h,0d2h,03ch,0b4h,00eh,000h,03ch,0b4h,04bh,03ch,069h	; 0930  ...K...<...<.K<i
	defb 0e1h,0c3h,000h,007h,0f0h,0e1h,00fh,096h,0b4h,0e1h,000h,001h,02dh,0f0h,009h,00fh	; 0940  ............-...
	defb 078h,0e1h,000h,001h,03ch,0f0h,008h,012h,0b4h,04bh,000h,003h,0d2h,0d2h,008h,034h	; 0950  x...<....K.....4
	defb 0f0h,086h,000h,016h,078h,0e1h,008h,034h,0f0h,00ch,000h,034h,0f0h,0c3h,000h,016h	; 0960  ....x..4...4....
	defb 0c3h,008h,000h,016h,0f0h,00eh,000h,003h,00eh,000h,000h,003h,00fh,008h,000h,000h	; 0970  ................
	defb 000h,000h	; 0980

; ----------------------------------------------------------------------
; DATOS dibujo_0982: el tipo 20: 32 por 16 puntos, con su mascara
;   0x0982..0x0a04  (130 bytes)
DATA_dibujo_0982:
	defb 008h,010h,000h,000h,034h,078h,0d2h,084h,000h,000h,000h,000h,034h,078h,0b4h,084h	; 0982  ....4x......4x..
	defb 000h,000h,000h,000h,034h,03ch,0d2h,00ch,000h,000h,000h,000h,016h,078h,0b4h,084h	; 0992  ....4<.......x..
	defb 000h,000h,000h,000h,034h,05ah,0e1h,084h,000h,000h,000h,000h,016h,0b4h,0f0h,084h	; 09a2  ....4Z..........
	defb 000h,000h,000h,000h,012h,03ch,0f0h,00ch,000h,000h,000h,000h,003h,096h,0c3h,084h	; 09b2  .....<..........
	defb 000h,000h,000h,000h,001h,05ah,03ch,086h,000h,000h,000h,000h,003h,0a5h,0f0h,04bh	; 09c2  .....Z<........K
	defb 000h,000h,000h,000h,01eh,0e1h,0b4h,0e1h,008h,000h,000h,003h,069h,0c3h,078h,0d2h	; 09d2  ............i.x.
	defb 008h,000h,000h,012h,0b4h,03ch,0e1h,0f0h,008h,000h,000h,003h,0e1h,0f0h,05ah,078h	; 09e2  .....<........Zx
	defb 008h,000h,000h,001h,00fh,078h,0f0h,0e1h,008h,000h,000h,000h,000h,007h,00fh,00fh	; 09f2  .....x..........
	defb 000h,000h	; 0a02

; ----------------------------------------------------------------------
; DATOS dibujo_0A04: el tipo 20: 32 por 16 puntos, con su mascara
;   0x0a04..0x0a86  (130 bytes)
DATA_dibujo_0A04:
	defb 008h,010h,000h,007h,00fh,02dh,03ch,008h,000h,000h,003h,02dh,0a5h,0f0h,0f0h,00ch	; 0a04  .....-<....-....
	defb 000h,000h,016h,0f0h,04bh,0f0h,078h,00eh,000h,000h,025h,0a5h,0a5h,0f0h,0a5h,0c3h	; 0a14  ....K.x...%.....
	defb 000h,000h,034h,0d2h,05ah,05ah,0f0h,0e1h,00eh,000h,016h,0b4h,02dh,03ch,078h,096h	; 0a24  ..4.ZZ......-<x.
	defb 0c3h,008h,003h,04bh,0e1h,087h,0e1h,078h,0b4h,00eh,000h,03ch,096h,04bh,01eh,0c3h	; 0a34  ...K...x...<.K..
	defb 0e1h,0c3h,000h,007h,0f0h,0e1h,00bh,0b4h,0b4h,0e1h,000h,001h,03ch,0f0h,009h,00fh	; 0a44  ............<...
	defb 078h,0e1h,000h,001h,03ch,0f0h,008h,012h,0b4h,04bh,000h,003h,0d2h,0d2h,008h,034h	; 0a54  x...<....K.....4
	defb 0f0h,086h,000h,016h,078h,0e1h,008h,034h,0f0h,00ch,000h,034h,0f0h,0c3h,000h,016h	; 0a64  ....x..4...4....
	defb 0c3h,008h,000h,016h,0f0h,00eh,000h,003h,00eh,000h,000h,003h,00fh,008h,000h,000h	; 0a74  ................
	defb 000h,000h	; 0a84

; ----------------------------------------------------------------------
; DATOS dibujo_0A86: el tipo 20: 40 por 24 puntos, con su mascara
;   0x0a86..0x0b78  (242 bytes)
DATA_dibujo_0A86:
	defb 00ah,018h,000h,007h,00eh,000h,007h,00fh,001h,00fh,00ch,007h,007h,03ch,0c3h,00fh	; 0a86  .............<..
	defb 02dh,0f0h,00fh,0f0h,087h,02dh,03ch,05ah,01eh,078h,0d2h,0c3h,0d2h,0f0h,0c3h,0a5h	; 0a96  -....-<Z.x......
	defb 007h,0e1h,03ch,0e1h,078h,03ch,00fh,0f0h,096h,00fh,001h,02dh,0f0h,0c3h,0e1h,0d2h	; 0aa6  ..<.x<.....-....
	defb 078h,03ch,00fh,02dh,000h,007h,078h,03ch,0f0h,069h,087h,0c3h,008h,007h,000h,000h	; 0ab6  x<.-..x<.i......
	defb 00fh,087h,078h,0d2h,0f0h,00eh,000h,000h,000h,001h,078h,01eh,087h,02dh,0e1h,0c3h	; 0ac6  ..x.......x..-..
	defb 000h,000h,000h,003h,0e1h,0f0h,078h,0d2h,03ch,086h,000h,000h,000h,001h,00fh,04bh	; 0ad6  ......x.<......K
	defb 0d2h,02dh,00fh,00ch,000h,000h,000h,001h,0a5h,0b4h,0e1h,0d2h,0f0h,00eh,000h,000h	; 0ae6  .-..............
	defb 000h,003h,0c3h,069h,0d2h,0b4h,03ch,0c3h,008h,000h,000h,016h,03ch,0b4h,03ch,0a5h	; 0af6  ...i..<.....<.<.
	defb 0d2h,0f0h,00ch,000h,000h,003h,05ah,04bh,0f0h,0b4h,0e1h,0f0h,086h,000h,000h,000h	; 0b06  ......ZK........
	defb 00fh,03ch,0f0h,0d2h,0b4h,0e1h,0c2h,000h,000h,000h,005h,016h,0f0h,0a5h,03ch,0f0h	; 0b16  .<............<.
	defb 04ah,000h,000h,000h,000h,034h,078h,0c3h,0d2h,0e1h,0c2h,000h,000h,000h,000h,007h	; 0b26  J....4x.........
	defb 00fh,03ch,0a5h,0b4h,00ch,000h,000h,000h,000h,003h,0f0h,0d2h,069h,0c3h,008h,000h	; 0b36  .<..........i...
	defb 000h,000h,000h,001h,03ch,0e1h,0c3h,00fh,000h,000h,000h,000h,000h,001h,0f0h,078h	; 0b46  ....<..........x
	defb 03ch,0c3h,000h,000h,000h,000h,000h,001h,0c3h,0e1h,00fh,00eh,000h,000h,000h,000h	; 0b56  <...............
	defb 000h,001h,078h,0d2h,0f0h,0c3h,000h,000h,000h,000h,000h,000h,00fh,03ch,05ah,086h	; 0b66  ..x..........<Z.
	defb 000h,000h	; 0b76

; ----------------------------------------------------------------------
; DATOS dibujo_0B78: el tipo 20: 40 por 24 puntos, con su mascara
;   0x0b78..0x0c6a  (242 bytes)
DATA_dibujo_0B78:
	defb 00ah,018h,007h,00eh,000h,000h,007h,00fh,008h,000h,000h,000h,03ch,0c3h,00bh,00fh	; 0b78  ............<...
	defb 02dh,0f0h,00ch,000h,000h,000h,078h,03ch,01eh,078h,0d2h,0c3h,008h,000h,000h,000h	; 0b88  -.....x<.x......
	defb 069h,0e1h,03ch,0e1h,078h,03ch,00fh,008h,000h,000h,03ch,02dh,0f0h,0c3h,0e1h,0d2h	; 0b98  i.<.x<....<-....
	defb 078h,00eh,000h,000h,007h,00bh,078h,03ch,0f0h,069h,087h,0c3h,000h,000h,000h,000h	; 0ba8  x.....x<.i......
	defb 00fh,087h,078h,0d2h,0f0h,00eh,000h,000h,000h,001h,078h,01eh,087h,02dh,0e1h,0c3h	; 0bb8  ..x.......x..-..
	defb 000h,000h,000h,003h,0e1h,0f0h,078h,0d2h,03ch,086h,000h,000h,000h,001h,00fh,04bh	; 0bc8  ......x.<......K
	defb 0d2h,02dh,0c3h,00fh,000h,000h,000h,001h,0a5h,0b4h,0e1h,0d2h,0f0h,0e1h,00fh,000h	; 0bd8  .-..............
	defb 000h,003h,0c3h,069h,0d2h,0b4h,096h,0f0h,0e1h,00ch,000h,016h,03ch,0b4h,03ch,0b4h	; 0be8  ...i........<.<.
	defb 069h,0f0h,078h,086h,000h,003h,05ah,04bh,0f0h,096h,0d2h,078h,0d2h,0c2h,000h,000h	; 0bf8  i.x...ZK...x....
	defb 00fh,03ch,0f0h,0c3h,078h,0d2h,0f0h,0c2h,000h,000h,005h,016h,0f0h,0b4h,00fh,02dh	; 0c08  .<..x..........-
	defb 087h,086h,000h,000h,000h,034h,03ch,0c3h,0f0h,0e1h,05ah,00ch,000h,000h,000h,007h	; 0c18  .....4<...Z.....
	defb 0c3h,03ch,0d2h,0c3h,0e1h,084h,000h,000h,000h,012h,0f0h,0f0h,078h,04bh,078h,00ch	; 0c28  .<..........xKx.
	defb 000h,000h,000h,003h,0d2h,0c3h,0d2h,096h,087h,086h,000h,000h,000h,001h,0a5h,0f0h	; 0c38  ................
	defb 0f0h,087h,078h,04ah,000h,000h,000h,001h,078h,03ch,087h,01eh,0e1h,0c2h,000h,000h	; 0c48  ..xJ....x<......
	defb 000h,000h,03ch,0c3h,078h,0c3h,0f0h,086h,000h,000h,000h,000h,007h,03ch,0f0h,087h	; 0c58  ..<.x........<..
	defb 00fh,00ch	; 0c68

; ----------------------------------------------------------------------
; DATOS dibujo_0C6A: el tipo 22: 40 por 8 puntos, con su mascara
;   0x0c6a..0x0cbc  (82 bytes)
DATA_dibujo_0C6A:
	defb 00ah,008h,000h,007h,00eh,000h,000h,000h,000h,000h,000h,007h,007h,03ch,0c3h,00fh	; 0c6a  .............<..
	defb 00fh,00fh,00fh,00fh,00fh,02dh,03ch,04bh,0a5h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0a5h	; 0c7a  .....-<K........
	defb 007h,0f0h,0a5h,05ah,05ah,05ah,05ah,05ah,05ah,00fh,001h,03ch,0c3h,00fh,00fh,00fh	; 0c8a  ...ZZZZZZ..<....
	defb 00fh,00fh,00fh,02dh,000h,007h,0c2h,000h,000h,000h,000h,000h,000h,007h,000h,001h	; 0c9a  ...-............
	defb 00eh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0caa  ................
	defb 000h,000h	; 0cba

; ----------------------------------------------------------------------
; DATOS dibujo_0CBC: el tipo 10: 56 por 32 puntos, con su mascara
;   0x0cbc..0x0e7e  (450 bytes)
DATA_dibujo_0CBC:
	defb 00eh,020h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0cbc  . ..............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0ccc  ................
	defb 000h,008h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,00ch	; 0cdc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,003h,00fh,085h,00fh,00eh	; 0cec  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,01eh,0d2h,00fh,0b4h,0c3h,008h,000h	; 0cfc  ................
	defb 000h,000h,000h,000h,000h,000h,001h,069h,0e1h,04bh,0f0h,0f0h,00eh,000h,000h,000h	; 0d0c  .......i.K......
	defb 000h,000h,000h,000h,003h,0b4h,03ch,0b4h,069h,0b4h,0c3h,000h,000h,000h,000h,000h	; 0d1c  ......<.i.......
	defb 000h,000h,001h,069h,078h,05ah,078h,05ah,0a5h,008h,000h,000h,000h,000h,000h,000h	; 0d2c  ...ixZxZ........
	defb 007h,087h,0e1h,0a5h,03ch,087h,0f0h,00eh,007h,00fh,008h,000h,000h,000h,02dh,04bh	; 0d3c  ....<.........-K
	defb 04bh,069h,05ah,05ah,02dh,0c3h,03ch,0f0h,00eh,000h,000h,000h,05ah,0a5h,069h,0a5h	; 0d4c  KiZZ-.<.....Z.i.
	defb 0d2h,02dh,05ah,0b4h,0d2h,0e1h,0c3h,00bh,00ch,000h,02dh,0c3h,0f0h,01eh,02dh,096h	; 0d5c  .-Z.......-...-.
	defb 02dh,078h,0f0h,0f0h,0b4h,03ch,086h,000h,016h,0b4h,0b4h,0b4h,03ch,078h,087h,0a5h	; 0d6c  -x...<......<x..
	defb 0f0h,0f0h,0e1h,0e1h,0c3h,000h,003h,05ah,0d2h,0e1h,05ah,0d2h,0d2h,01eh,0f0h,0f0h	; 0d7c  .......Z..Z.....
	defb 0f0h,0b4h,00eh,000h,016h,087h,03ch,069h,0d2h,069h,0e1h,0a5h,078h,0d2h,0f0h,0c3h	; 0d8c  ......<i.i..x...
	defb 008h,000h,03ch,0f0h,0e1h,0e1h,03ch,0f0h,0f0h,0f0h,0b4h,078h,05ah,0a5h,000h,000h	; 0d9c  ..<...<....xZ...
	defb 007h,0f0h,0f0h,0c3h,078h,0f0h,0b4h,0e1h,0e1h,0b4h,087h,0c3h,000h,000h,012h,0a5h	; 0dac  ....x...........
	defb 0b4h,096h,069h,0f0h,0f0h,0f0h,0a5h,0f0h,05ah,0e1h,000h,000h,003h,0f0h,078h,0b4h	; 0dbc  ..i.....Z.....x.
	defb 078h,0b4h,0f0h,0f0h,04bh,0f0h,0b4h,0a5h,000h,000h,001h,078h,0f0h,00fh,0d2h,05ah	; 0dcc  x...K......x...Z
	defb 0b4h,0a5h,0a5h,0b4h,05ah,04bh,000h,000h,000h,03ch,0e1h,05ah,0a5h,0b4h,05ah,05ah	; 0ddc  ....ZK...<.Z..ZZ
	defb 05ah,078h,0b4h,0a5h,008h,000h,000h,007h,0c3h,0b4h,05ah,0e1h,0a5h,0a5h,0a5h,05ah	; 0dec  Zx........Z....Z
	defb 0e1h,0f0h,00eh,000h,000h,001h,03ch,05ah,0f0h,05ah,05ah,05ah,01eh,0b4h,078h,069h	; 0dfc  ......<Z.ZZZ..xi
	defb 0c3h,008h,000h,007h,0e1h,078h,0e1h,0a5h,0a5h,087h,03ch,04bh,0d2h,0f0h,0b4h,00ch	; 0e0c  .....x....<K....
	defb 001h,03ch,0c3h,0b4h,0b4h,01eh,05ah,00eh,007h,03ch,03ch,0f0h,0e1h,086h,007h,0f0h	; 0e1c  .<....Z..<<.....
	defb 03ch,0e1h,0c3h,00bh,00fh,008h,000h,007h,0c3h,00fh,0f0h,0c2h,03ch,04bh,0d2h,078h	; 0e2c  <...........<K.x
	defb 00eh,000h,000h,000h,000h,001h,03ch,0e1h,03ch,0c2h,078h,0b4h,078h,087h,008h,000h	; 0e3c  ......<.<.x.x...
	defb 000h,000h,000h,000h,007h,078h,01eh,0c3h,05ah,078h,0e1h,00ch,000h,000h,000h,000h	; 0e4c  .....x..Zx......
	defb 000h,000h,001h,03ch,0b4h,0a5h,02dh,0b4h,0c3h,000h,000h,000h,000h,000h,000h,000h	; 0e5c  ...<..-.........
	defb 003h,0f0h,078h,0e1h,007h,078h,00eh,000h,000h,000h,000h,000h,000h,000h,016h,0a5h	; 0e6c  ..x..x..........
	defb 05ah,04bh	; 0e7c

; ----------------------------------------------------------------------
; DATOS dibujo_0E7E: el tipo 10: 48 por 32 puntos, con su mascara
;   0x0e7e..0x1000  (386 bytes)
DATA_dibujo_0E7E:
	defb 00ch,020h,000h,000h,000h,008h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0e7e  . ..............
	defb 001h,00ch,000h,000h,000h,000h,000h,000h,000h,000h,000h,003h,00fh,087h,00eh,000h	; 0e8e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,01eh,0d2h,01eh,0c3h,008h,000h,000h,000h,000h	; 0e9e  ................
	defb 000h,000h,001h,069h,0e1h,04bh,0b4h,00eh,000h,000h,000h,000h,000h,000h,003h,0b4h	; 0eae  ...i.K..........
	defb 03ch,096h,069h,0c3h,000h,000h,000h,000h,000h,000h,001h,069h,078h,0b4h,078h,0a5h	; 0ebe  <.i........ix.x.
	defb 008h,000h,000h,000h,000h,000h,007h,087h,0f0h,04bh,03ch,0f0h,00ch,000h,000h,000h	; 0ece  .........K<.....
	defb 000h,000h,02dh,0c3h,069h,0a5h,05ah,0a5h,086h,000h,000h,000h,000h,000h,05ah,0a5h	; 0ede  ..-.i.Z.......Z.
	defb 04bh,04bh,0d2h,05ah,0c3h,008h,000h,000h,000h,000h,02dh,0c3h,0e1h,0a5h,03ch,0c3h	; 0eee  KK.Z......-...<.
	defb 0b4h,00eh,000h,000h,000h,000h,016h,0b4h,0b4h,01eh,03ch,0b4h,069h,0c3h,008h,000h	; 0efe  ..........<.i...
	defb 000h,000h,003h,05ah,0d2h,0a5h,03ch,0e1h,096h,0b4h,00fh,00fh,000h,000h,016h,087h	; 0f0e  ...Z..<.........
	defb 03ch,0c3h,05ah,0f0h,0d2h,069h,0f0h,0e1h,00eh,000h,03ch,0f0h,0e1h,0e1h,0d2h,0f0h	; 0f1e  <.Z..i....<.....
	defb 0a5h,03ch,0f0h,0d2h,0c3h,008h,007h,0f0h,0d2h,0c3h,03ch,0f0h,0c3h,096h,0b4h,0f0h	; 0f2e  .<........<.....
	defb 0b4h,00ch,012h,05ah,078h,096h,078h,078h,0f0h,05ah,069h,0f0h,0f0h,086h,003h,0e1h	; 0f3e  ...Zx.xx.Zi.....
	defb 0f0h,0b4h,069h,0e1h,0d2h,0a5h,0b4h,078h,04bh,0c3h,001h,078h,0f0h,00fh,0d2h,078h	; 0f4e  ..i....xK..x...x
	defb 03ch,0f0h,0d2h,0f0h,0e1h,00eh,000h,03ch,0c3h,05ah,0e1h,0d2h,05ah,0d2h,02dh,0d2h	; 0f5e  <......<.Z..Z.-.
	defb 078h,00ch,000h,007h,00eh,03ch,0d2h,0e1h,0a5h,0a5h,0b4h,0e1h,0d2h,008h,000h,000h	; 0f6e  x....<..........
	defb 000h,025h,0e1h,0e1h,05ah,05ah,05ah,0d2h,0e1h,008h,000h,000h,000h,016h,0f0h,0e1h	; 0f7e  .%..ZZZ.........
	defb 0a5h,0a5h,078h,0a5h,0a5h,000h,000h,000h,000h,016h,078h,05ah,05ah,04bh,078h,0d2h	; 0f8e  ..x.......xZZKx.
	defb 0c3h,000h,000h,000h,000h,007h,0b4h,0c3h,0a5h,086h,078h,0b4h,04ah,000h,000h,000h	; 0f9e  ..........x.J...
	defb 000h,012h,05ah,0e1h,04bh,00bh,0b4h,0e1h,086h,000h,000h,000h,000h,003h,0b4h,078h	; 0fae  ..Z.K..........x
	defb 00ch,03ch,0f0h,0b4h,00ch,000h,000h,000h,000h,001h,04bh,0d2h,0c3h,0f0h,0e1h,0c3h	; 0fbe  .<........K.....
	defb 008h,000h,000h,000h,000h,000h,03ch,02dh,0b4h,069h,0f0h,00eh,000h,000h,000h,000h	; 0fce  ......<-.i......
	defb 000h,000h,007h,0d2h,078h,0f0h,00fh,008h,000h,000h,000h,000h,000h,000h,001h,02dh	; 0fde  ....x..........-
	defb 0b4h,0c3h,0c3h,000h,000h,000h,000h,000h,000h,000h,000h,007h,078h,02dh,0e1h,008h	; 0fee  ............x-..
	defb 000h,000h	; 0ffe

; ----------------------------------------------------------------------
; DATOS dibujo_1000: el tipo 10: 56 por 32 puntos, con su mascara
;   0x1000..0x11c2  (450 bytes)
DATA_dibujo_1000:
	defb 00eh,020h,03ch,00dh,00fh,00fh,008h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1000  . <.............
	defb 05ah,096h,0e1h,0b4h,00ch,000h,000h,000h,000h,000h,000h,000h,000h,000h,078h,069h	; 1010  Z.............xi
	defb 0f0h,04bh,008h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00fh,0b4h,02dh,0b4h	; 1020  .K............-.
	defb 00eh,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,069h,078h,0d2h,04bh,008h	; 1030  ...........ix.K.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,007h,096h,03ch,0e1h,03ch,00ch,000h,000h	; 1040  ..........<.<...
	defb 000h,000h,000h,000h,000h,000h,02dh,04bh,0f0h,0e1h,05ah,086h,000h,000h,000h,000h	; 1050  ......-K..Z.....
	defb 000h,000h,000h,000h,04bh,078h,078h,0e1h,0d2h,0c3h,000h,000h,000h,000h,000h,000h	; 1060  ....Kxx.........
	defb 000h,000h,02dh,087h,0d2h,0f0h,03ch,0a5h,008h,000h,000h,000h,000h,000h,000h,000h	; 1070  ..-...<.........
	defb 016h,04bh,02dh,0f0h,03ch,0f0h,00ch,000h,000h,000h,000h,000h,000h,000h,003h,00fh	; 1080  .K-.<...........
	defb 096h,0f0h,03ch,0e1h,086h,000h,000h,000h,000h,000h,000h,000h,000h,007h,03ch,069h	; 1090  ..<...........<i
	defb 05ah,0f0h,0c3h,008h,007h,00fh,00ch,000h,000h,000h,001h,02dh,069h,0e1h,0d2h,05ah	; 10a0  Z..........-i..Z
	defb 0b4h,00fh,03ch,0f0h,087h,000h,000h,000h,003h,0c3h,0f0h,0e1h,03ch,0b4h,0e1h,0f0h	; 10b0  ..<.........<...
	defb 0d2h,0f0h,069h,00ch,000h,000h,012h,078h,0b4h,0d2h,078h,05ah,078h,0f0h,0f0h,0d2h	; 10c0  ..i....x..xZx...
	defb 0d2h,086h,000h,000h,012h,0d2h,078h,0b4h,078h,0a5h,0e1h,0b4h,0f0h,0a5h,0f0h,0c3h	; 10d0  ......x.x.......
	defb 000h,000h,003h,0f0h,0f0h,00fh,0f0h,0c3h,05ah,01eh,05ah,0d2h,0c3h,086h,000h,000h	; 10e0  ........Z.Z.....
	defb 001h,00fh,0c3h,078h,05ah,0e1h,087h,087h,0b4h,0b4h,0b4h,00ch,000h,000h,007h,0f0h	; 10f0  ...xZ...........
	defb 00dh,0b4h,0a5h,0b4h,05ah,05ah,0c3h,0d2h,0e1h,086h,000h,000h,034h,0f0h,0c3h,0f0h	; 1100  ....ZZ......4...
	defb 01eh,0b4h,0f0h,0e1h,096h,078h,0f0h,04bh,000h,000h,025h,0e1h,078h,03ch,0b4h,05ah	; 1110  .....x.K..%.x<.Z
	defb 0f0h,05ah,02dh,0f0h,0e1h,087h,008h,000h,016h,0f0h,03ch,0f0h,069h,0a5h,0a5h,0a5h	; 1120  .Z-.......<.i...
	defb 096h,0f0h,0f0h,05ah,00eh,000h,003h,0c3h,01eh,0d2h,096h,05ah,05ah,05ah,01eh,078h	; 1130  ...Z.......ZZZ.x
	defb 0e1h,0a5h,087h,00ch,001h,00eh,003h,0e1h,02dh,0a5h,0a5h,0a5h,0c3h,0d2h,0d2h,03ch	; 1140  ........-......<
	defb 0d2h,086h,000h,000h,001h,00fh,016h,05ah,05ah,00fh,069h,03ch,069h,0c3h,078h,04bh	; 1150  .......ZZ.i<i.xK
	defb 000h,000h,000h,000h,003h,00fh,00fh,008h,00fh,007h,0f0h,0f0h,00fh,086h,000h,000h	; 1160  ................
	defb 000h,000h,000h,000h,000h,000h,000h,001h,03ch,0d2h,0f0h,00eh,000h,000h,000h,000h	; 1170  ........<.......
	defb 000h,000h,000h,000h,000h,000h,007h,03ch,078h,0c3h,000h,000h,000h,000h,000h,000h	; 1180  .......<x.......
	defb 000h,000h,000h,000h,000h,007h,0d2h,0e1h,000h,000h,000h,000h,000h,000h,000h,000h	; 1190  ................
	defb 000h,000h,000h,001h,03ch,0a5h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 11a0  ....<...........
	defb 000h,000h,007h,0c3h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 11b0  ................
	defb 001h,00eh	; 11c0

; ----------------------------------------------------------------------
; DATOS dibujo_11C2: el tipo 1: 32 por 8 puntos, con su mascara
;   0x11c2..0x1204  (66 bytes)
DATA_dibujo_11C2:
	defb 008h,008h,00eh,003h,008h,000h,000h,000h,000h,000h,04bh,01eh,00fh,00fh,00fh,00fh	; 11c2  ..........K.....
	defb 00fh,00eh,05ah,05ah,03ch,0f0h,0f0h,0f0h,0f0h,0c3h,05ah,05ah,04bh,096h,096h,0b4h	; 11d2  ..ZZ<.....ZZK...
	defb 078h,069h,069h,01eh,03ch,0f0h,0f0h,0f0h,0f0h,0c3h,03ch,01eh,087h,00fh,00fh,00fh	; 11e2  xii.<.....<.....
	defb 00fh,00eh,016h,0f0h,00ch,000h,000h,000h,000h,000h,003h,00fh,008h,000h,000h,000h	; 11f2  ................
	defb 000h,000h	; 1202

; ----------------------------------------------------------------------
; DATOS dibujo_1204: el tipo 2: 24 por 16 puntos, con su mascara
;   0x1204..0x1266  (98 bytes)
DATA_dibujo_1204:
	defb 006h,010h,000h,003h,00fh,00fh,00ch,000h,000h,01eh,0f0h,0f0h,087h,000h,003h,069h	; 1204  ...............i
	defb 00fh,00fh,069h,00ch,016h,087h,00fh,0a5h,096h,086h,03ch,00fh,05ah,078h,0e1h,0c3h	; 1214  ..i.......<.Zx..
	defb 069h,01eh,0b4h,0f0h,0f0h,069h,04bh,02dh,0e1h,03ch,0f0h,0a5h,04bh,03ch,0d2h,0d2h	; 1224  i....iK-.<..K<..
	defb 0f0h,0a5h,04bh,05ah,0d2h,0d2h,0f0h,0a5h,04bh,03ch,0e1h,03ch,0f0h,0a5h,069h,05ah	; 1234  ..KZ....K<.<..iZ
	defb 0f0h,0f0h,0f0h,069h,03ch,02dh,0a5h,0f0h,0e1h,0c3h,016h,087h,05ah,05ah,096h,086h	; 1244  ...i<-......ZZ..
	defb 003h,069h,00fh,00fh,069h,00ch,000h,01eh,0f0h,0f0h,087h,000h,000h,003h,00fh,00fh	; 1254  .i..i...........
	defb 00ch,000h	; 1264

; ----------------------------------------------------------------------
; DATOS dibujo_1266: el tipo 1: 24 por 16 puntos, con su mascara
;   0x1266..0x12c8  (98 bytes)
DATA_dibujo_1266:
	defb 006h,010h,000h,000h,003h,00eh,00ch,000h,000h,000h,012h,0c3h,086h,000h,000h,000h	; 1266  ................
	defb 012h,03ch,04bh,000h,000h,000h,012h,05ah,087h,00fh,000h,000h,003h,096h,05ah,069h	; 1276  .<K....Z......Zi
	defb 000h,000h,016h,02dh,00fh,0a5h,000h,000h,02dh,04bh,01eh,069h,000h,001h,04bh,0a5h	; 1286  ...-....-K.i..K.
	defb 03ch,0e1h,000h,003h,096h,00fh,078h,0c3h,000h,016h,02dh,02dh,0b4h,0c2h,000h,03ch	; 1296  <.....x...--...<
	defb 04bh,016h,078h,086h,003h,05ah,086h,025h,0b4h,00ch,012h,0a5h,00ch,034h,0c3h,008h	; 12a6  K.x..Z.%.....4..
	defb 012h,04bh,008h,007h,00eh,000h,012h,0c3h,000h,000h,000h,000h,003h,00eh,000h,000h	; 12b6  .K..............
	defb 000h,000h	; 12c6

; ----------------------------------------------------------------------
; DATOS dibujo_12C8: el tipo 26: 8 por 8 puntos, con su mascara
;   0x12c8..0x12da  (18 bytes)
DATA_dibujo_12C8:
	defb 002h,008h,000h,007h,003h,02dh,016h,0c3h,025h,0a5h,034h,0c3h,016h,04ah,003h,02dh	; 12c8  .....-..%.4..J.-
	defb 000h,007h	; 12d8

; ----------------------------------------------------------------------
; DATOS dibujo_12DA: el tipo 2: 16 por 8 puntos, con su mascara
;   0x12da..0x12fc  (34 bytes)
DATA_dibujo_12DA:
	defb 004h,008h,001h,00fh,00eh,008h,007h,0d2h,04bh,084h,03ch,078h,0f0h,008h,069h,0e1h	; 12da  ........K.<x..i.
	defb 0d2h,086h,078h,0f0h,078h,0a5h,03ch,05ah,0e1h,0c3h,007h,0a5h,04bh,04ah,001h,00bh	; 12ea  ..x.x.<Z....KJ..
	defb 006h,00eh	; 12fa

; ----------------------------------------------------------------------
; DATOS dibujo_12FC: el tipo 26: 16 por 16 puntos, con su mascara
;   0x12fc..0x133e  (66 bytes)
DATA_dibujo_12FC:
	defb 004h,010h,000h,00fh,00fh,008h,003h,078h,078h,00eh,016h,0f0h,0e1h,0c3h,034h,0e1h	; 12fc  .......xx.....4.
	defb 0f0h,00eh,03ch,04bh,078h,0c3h,069h,02dh,03ch,02dh,078h,05ah,078h,0c3h,069h,00fh	; 130c  ..<Kx.i-<-xZx.i.
	defb 03ch,086h,078h,05ah,078h,04bh,03ch,087h,0b4h,086h,03ch,0d2h,078h,0c3h,016h,0f0h	; 131c  <.xZxK<...<.x...
	defb 0e1h,086h,003h,078h,03ch,00ch,000h,00fh,007h,008h,000h,000h,000h,000h,000h,000h	; 132c  ...x<...........
	defb 000h,000h	; 133c

; ----------------------------------------------------------------------
; DATOS dibujo_133E: el tipo 24: 24 por 16 puntos, con su mascara
;   0x133e..0x13a0  (98 bytes)
DATA_dibujo_133E:
	defb 006h,010h,000h,001h,00fh,00eh,00fh,00fh,000h,007h,0f0h,0c3h,04bh,00fh,000h,03ch	; 133e  ............K..<
	defb 0d2h,0e1h,087h,0d2h,001h,078h,0b4h,05ah,03ch,078h,003h,0d2h,0f0h,0d2h,05ah,0f0h	; 134e  .....x.Z<x....Z.
	defb 012h,0f0h,069h,0d2h,02dh,0d2h,016h,0b4h,069h,0d2h,05ah,0f0h,034h,0b4h,078h,05ah	; 135e  ..i.-...i.Z.4.xZ
	defb 0f0h,03ch,034h,0e1h,0b4h,05ah,069h,078h,03ch,078h,078h,0d2h,0f0h,0b4h,078h,078h	; 136e  .<4..Zix<xx...xx
	defb 069h,0d2h,0e1h,0d2h,078h,0b4h,0f0h,05ah,0b4h,078h,078h,078h,069h,0d2h,078h,0f0h	; 137e  i...x..Z.xxxi.x.
	defb 078h,078h,069h,0d2h,0d2h,0d2h,03ch,087h,0f0h,01eh,03ch,03ch,007h,00dh,00fh,00bh	; 138e  xxi...<...<<....
	defb 00bh,00bh	; 139e

; ----------------------------------------------------------------------
; DATOS dibujo_13A0: el tipo 24: 24 por 24 puntos, con su mascara
;   0x13a0..0x1432  (146 bytes)
DATA_dibujo_13A0:
	defb 006h,018h,000h,001h,00ch,000h,001h,00eh,000h,001h,086h,000h,007h,0c3h,000h,001h	; 13a0  ................
	defb 0c3h,00fh,03ch,00fh,000h,001h,03ch,03ch,0c3h,04ah,000h,001h,0c3h,0d2h,096h,00eh	; 13b0  ..<...<<.J......
	defb 000h,001h,03ch,00fh,0c3h,086h,000h,007h,0c3h,0a5h,078h,0c2h,001h,03ch,096h,01eh	; 13c0  ..<.......x..<..
	defb 0a5h,0c2h,007h,0d2h,0a5h,087h,0d2h,04ah,03ch,078h,0d2h,03ch,0a5h,0c2h,078h,0f0h	; 13d0  .......J<x.<..x.
	defb 0f0h,0f0h,05ah,04ah,078h,0f0h,069h,0a5h,087h,086h,069h,0e1h,0b4h,0c3h,03ch,00ch	; 13e0  ..ZJx.i...i...<.
	defb 03ch,0b4h,0c3h,03ch,0c3h,086h,016h,0c3h,00fh,00fh,03ch,0c3h,007h,03ch,0d2h,00fh	; 13f0  <..<......<..<..
	defb 00fh,00fh,03ch,0d2h,0a5h,02dh,0f0h,0f0h,007h,03ch,0d2h,00fh,00fh,00fh,000h,007h	; 1400  ..<..-...<......
	defb 00fh,01ah,078h,02dh,000h,000h,001h,012h,087h,069h,000h,000h,000h,003h,03ch,0a5h	; 1410  ..x-.....i....<.
	defb 000h,000h,000h,001h,0d2h,0c2h,000h,000h,000h,001h,078h,00ch,000h,000h,000h,000h	; 1420  ..........x.....
	defb 00fh,000h	; 1430

; ----------------------------------------------------------------------
; DATOS dibujo_1432: el tipo 24: 24 por 32 puntos, con su mascara
;   0x1432..0x14f4  (194 bytes)
DATA_dibujo_1432:
	defb 006h,020h,000h,007h,00eh,00eh,00dh,006h,001h,02dh,0c3h,0a5h,096h,069h,003h,0d2h	; 1432  . .......-...i..
	defb 0b4h,05ah,0e1h,0c3h,007h,078h,0e1h,087h,0b4h,086h,034h,01eh,078h,00fh,00fh,00ch	; 1442  .Z...x....4.x...
	defb 025h,0c3h,0a5h,086h,00bh,008h,025h,0b4h,078h,00ch,000h,000h,025h,0b4h,069h,084h	; 1452  %.....%.x...%.i.
	defb 000h,000h,025h,0c3h,0d2h,00ch,000h,000h,034h,01eh,087h,008h,000h,000h,007h,078h	; 1462  ..%.....4......x
	defb 03ch,00eh,000h,000h,003h,0a5h,0d2h,0c3h,000h,000h,001h,05ah,078h,00eh,000h,000h	; 1472  <..........Zx...
	defb 000h,05ah,0c3h,0c3h,008h,000h,000h,00fh,0b4h,03ch,00ch,000h,000h,025h,00fh,0c3h	; 1482  .Z.......<...%..
	defb 086h,000h,000h,034h,0e1h,03ch,0c2h,000h,000h,016h,087h,0c3h,087h,000h,000h,003h	; 1492  ...4.<..........
	defb 03ch,03ch,02dh,00fh,00fh,03ch,0c3h,0c3h,00fh,02dh,0f0h,0c3h,0b4h,03ch,0f0h,00fh	; 14a2  <<-..<...-...<..
	defb 00fh,03ch,0f0h,00fh,00fh,02dh,000h,003h,0e1h,02dh,086h,007h,000h,012h,00fh,087h	; 14b2  .<...-...-......
	defb 00ch,000h,000h,025h,0d2h,00ch,000h,000h,000h,034h,02dh,000h,000h,000h,000h,003h	; 14c2  ...%.....4-.....
	defb 0b4h,00bh,000h,000h,000h,001h,05ah,0b4h,008h,000h,000h,000h,025h,069h,084h,000h	; 14d2  ......Z.....%i..
	defb 000h,000h,012h,0b4h,008h,000h,000h,000h,034h,0c3h,000h,000h,000h,000h,003h,00ch	; 14e2  ........4.......
	defb 000h,000h	; 14f2

; ----------------------------------------------------------------------
; DATOS dibujo_14F4: el tipo 13: 32 por 32 puntos, con su mascara
;   0x14f4..0x15f6  (258 bytes)
DATA_dibujo_14F4:
	defb 008h,020h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00fh,00fh,00fh	; 14f4  . ..............
	defb 00fh,000h,000h,000h,001h,096h,04bh,096h,05ah,008h,000h,000h,000h,00fh,00fh,00fh	; 1504  ......K.Z.......
	defb 00fh,000h,000h,000h,001h,05ah,01eh,04bh,04bh,000h,000h,000h,003h,0a5h,0a5h,0a5h	; 1514  .....Z.KK.......
	defb 086h,000h,000h,000h,016h,01eh,05ah,05ah,04ah,000h,000h,000h,02dh,02dh,0a5h,0a5h	; 1524  ......ZZJ...--..
	defb 086h,000h,000h,001h,05ah,05ah,05ah,01eh,00ch,000h,000h,003h,0a5h,0a5h,02dh,0a5h	; 1534  ....ZZZ.......-.
	defb 00ch,000h,000h,016h,05ah,04bh,05ah,04bh,008h,000h,000h,00fh,087h,0a5h,0a5h,01eh	; 1544  ....ZKZK........
	defb 008h,000h,001h,05ah,05ah,05ah,00fh,096h,008h,000h,001h,0a5h,0a5h,087h,02dh,02dh	; 1554  ...ZZZ........--
	defb 008h,000h,001h,05ah,04bh,02dh,00fh,02dh,008h,000h,001h,087h,0a5h,096h,01eh,01eh	; 1564  ...ZK-.-........
	defb 00ch,000h,001h,01eh,05ah,05ah,04bh,02dh,086h,000h,000h,02dh,087h,087h,087h,00fh	; 1574  ....ZZK-...-....
	defb 04bh,000h,000h,01eh,04bh,04bh,05ah,02dh,04bh,008h,000h,025h,0a5h,087h,02dh,00fh	; 1584  K...KKZ-K..%..-.
	defb 03ch,00ch,000h,012h,04bh,03ch,01eh,00fh,0c3h,008h,000h,007h,03ch,0c3h,00bh,03ch	; 1594  <...K<......<..<
	defb 0b4h,008h,000h,02dh,0f0h,02dh,016h,0e1h,01eh,00ch,000h,016h,0d2h,0c3h,003h,01eh	; 15a4  ...-.-..........
	defb 0b4h,086h,007h,003h,069h,0c2h,000h,03ch,05ah,04bh,02dh,01eh,0d2h,0c2h,000h,016h	; 15b4  ....i..<ZK-.....
	defb 0a5h,0e1h,078h,0e1h,0e1h,0c3h,002h,007h,0c3h,069h,078h,0f0h,0f0h,0a5h,007h,03ch	; 15c4  ..x......ix....<
	defb 0e1h,0e1h,03ch,0b4h,0f0h,0e1h,025h,0d2h,05ah,0c3h,016h,0d2h,0d2h,0e1h,034h,0b4h	; 15d4  ..<...%.Z.....4.
	defb 0b4h,086h,003h,078h,0f0h,0e1h,016h,0f0h,0e1h,00ch,000h,00fh,078h,0c3h,003h,00fh	; 15e4  ...x........x...
	defb 00fh,000h	; 15f4

; ----------------------------------------------------------------------
; DATOS dibujo_15F6: el tipo 13: 32 por 32 puntos, con su mascara
;   0x15f6..0x16f8  (258 bytes)
DATA_dibujo_15F6:
	defb 008h,020h,000h,000h,000h,00fh,00fh,00fh,00fh,000h,000h,000h,001h,096h,04bh,0a5h	; 15f6  . ............K.
	defb 05ah,008h,000h,000h,000h,00fh,00fh,00fh,00fh,000h,000h,000h,000h,02dh,087h,087h	; 1606  Z............-..
	defb 086h,000h,000h,000h,000h,05ah,05ah,05ah,04ah,000h,000h,000h,000h,02dh,0a5h,0a5h	; 1616  .....ZZZJ....-..
	defb 086h,000h,000h,000h,001h,04bh,05ah,05ah,04ah,000h,000h,000h,001h,0a5h,0a5h,0a5h	; 1626  .....KZZJ.......
	defb 086h,000h,000h,000h,001h,05ah,04bh,05ah,04ah,000h,000h,000h,001h,0a5h,087h,0a5h	; 1636  .....ZKZJ.......
	defb 00eh,000h,000h,000h,003h,05ah,05ah,05ah,00ch,000h,000h,000h,003h,02dh,0a5h,0a5h	; 1646  .....ZZZ.....-..
	defb 008h,000h,000h,000h,012h,04bh,05ah,04bh,000h,000h,000h,000h,003h,0a5h,0a5h,086h	; 1656  .....KZK........
	defb 000h,000h,000h,000h,012h,05ah,04bh,00ch,000h,000h,000h,000h,003h,02dh,0a5h,086h	; 1666  .....ZK......-..
	defb 000h,000h,000h,000h,001h,05ah,01eh,04ah,000h,000h,000h,000h,001h,0a5h,087h,086h	; 1676  .....Z.J........
	defb 000h,000h,000h,000h,001h,05ah,05ah,04ah,000h,000h,000h,000h,000h,00fh,0a5h,086h	; 1686  .....ZZJ........
	defb 000h,000h,000h,000h,001h,078h,01eh,00eh,000h,000h,000h,000h,003h,0c3h,0c3h,0c3h	; 1696  .....x..........
	defb 000h,000h,000h,000h,001h,03ch,0f0h,02dh,008h,000h,000h,000h,000h,03ch,0c3h,0c3h	; 16a6  .....<.-.....<..
	defb 000h,000h,000h,000h,000h,034h,078h,086h,000h,000h,000h,000h,000h,016h,0b4h,086h	; 16b6  .....4x.........
	defb 000h,000h,000h,000h,000h,016h,0f0h,04bh,000h,000h,000h,000h,009h,02dh,0f0h,0e1h	; 16c6  .......K.....-..
	defb 008h,000h,000h,001h,00fh,0f0h,0b4h,0f0h,008h,000h,000h,001h,0b4h,078h,0d2h,0d2h	; 16d6  .............x..
	defb 008h,000h,000h,001h,0d2h,0e1h,0f0h,0b4h,008h,000h,000h,001h,078h,0f0h,0b4h,0e1h	; 16e6  ............x...
	defb 008h,000h	; 16f6

; ----------------------------------------------------------------------
; DATOS dibujo_16F8: el tipo 13: 32 por 32 puntos, con su mascara
;   0x16f8..0x17fa  (258 bytes)
DATA_dibujo_16F8:
	defb 008h,020h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00fh,00fh,00fh	; 16f8  . ..............
	defb 00fh,000h,000h,000h,001h,096h,04bh,0a5h,05ah,008h,000h,000h,001h,00fh,00fh,00fh	; 1708  ......K.Z.......
	defb 00fh,000h,000h,000h,003h,04bh,05ah,01eh,04bh,000h,000h,000h,007h,0a5h,0a5h,0a5h	; 1718  .....KZ.K.......
	defb 086h,000h,000h,000h,02dh,05ah,05ah,05ah,04ah,000h,000h,001h,04bh,0a5h,0a5h,0a5h	; 1728  ....-ZZZJ...K...
	defb 086h,000h,000h,003h,087h,04bh,04bh,05ah,00ch,000h,000h,016h,00fh,0a5h,0a5h,0a5h	; 1738  .....KKZ........
	defb 084h,000h,000h,02dh,04bh,04bh,05ah,04bh,00ch,000h,001h,04bh,087h,02dh,02dh,0a5h	; 1748  ...-KKZK...K.--.
	defb 008h,000h,001h,0a5h,00fh,05ah,04bh,05ah,008h,000h,001h,087h,04bh,02dh,0a5h,0a5h	; 1758  .....ZKZ....K-..
	defb 008h,000h,001h,0a5h,00fh,00fh,05ah,04bh,000h,000h,001h,0a5h,00fh,0a5h,02dh,087h	; 1768  ......ZK......-.
	defb 008h,000h,001h,04bh,0a5h,05ah,05ah,05ah,00ch,000h,000h,04bh,00fh,04bh,087h,0a5h	; 1778  ...K.ZZZ...K.K..
	defb 086h,000h,000h,02dh,01eh,00fh,05ah,01eh,04bh,000h,000h,025h,04bh,04bh,02dh,0a5h	; 1788  ...-..Z.K..%KK-.
	defb 03ch,008h,000h,016h,00fh,03ch,01eh,04bh,0c3h,000h,000h,012h,03ch,0c3h,00bh,03ch	; 1798  <....<.K....<..<
	defb 0a5h,008h,000h,02dh,0f0h,02dh,016h,0e1h,078h,00ch,000h,016h,096h,0c3h,003h,01eh	; 17a8  ...-.-..x.......
	defb 0d2h,086h,007h,003h,04bh,0c2h,000h,03ch,0f0h,04bh,02dh,01eh,0d2h,04ah,000h,016h	; 17b8  ....K..<.K-..J..
	defb 0f0h,0e1h,078h,0c3h,0e1h,0c3h,002h,007h,0f0h,0e1h,069h,0b4h,05ah,0a5h,007h,03ch	; 17c8  ..x.......i.Z..<
	defb 0f0h,069h,03ch,05ah,0e1h,0e1h,025h,0d2h,0e1h,0c3h,016h,0f0h,04bh,069h,034h,078h	; 17d8  .i<Z..%.....Ki4x
	defb 0f0h,086h,003h,078h,0e1h,0e1h,016h,0f0h,0e1h,00ch,000h,00fh,078h,0c3h,003h,00fh	; 17e8  ...x........x...
	defb 00fh,000h	; 17f8

; ----------------------------------------------------------------------
; DATOS dibujo_17FA: el tipo 13: 40 por 16 puntos, con su mascara
;   0x17fa..0x189c  (162 bytes)
DATA_dibujo_17FA:
	defb 00ah,010h,002h,000h,000h,000h,000h,000h,069h,096h,0a5h,0f0h,007h,008h,000h,000h	; 17fa  ........i.......
	defb 000h,001h,0d2h,03ch,0d2h,078h,02dh,00fh,000h,000h,000h,001h,0c3h,0f0h,0c3h,0e1h	; 180a  ...<.x-.........
	defb 04bh,0e1h,00fh,000h,000h,01eh,0f0h,0d2h,096h,0c2h,0b4h,078h,0e1h,00fh,00fh,0e1h	; 181a  K..........x....
	defb 0f0h,03ch,078h,084h,069h,05ah,0f0h,078h,0d2h,0f0h,03ch,0e1h,0f0h,008h,00fh,0d2h	; 182a  .<x.iZ.x..<.....
	defb 069h,087h,05ah,0d2h,0e1h,0f0h,0c3h,000h,078h,0b4h,0e1h,0a5h,0b4h,0a5h,0d2h,0b4h	; 183a  i.Z.....x.......
	defb 00ch,000h,03ch,0f0h,0a5h,0d2h,0b4h,05ah,0f0h,0c3h,000h,000h,016h,0e1h,069h,0a5h	; 184a  ..<....Z......i.
	defb 0b4h,0f0h,0f0h,00ch,000h,000h,003h,0f0h,0f0h,05ah,0d2h,0f0h,00fh,000h,000h,000h	; 185a  .........Z......
	defb 001h,03ch,0e1h,087h,00fh,00fh,000h,000h,000h,000h,000h,007h,01eh,02dh,008h,000h	; 186a  .<...........-..
	defb 000h,000h,000h,000h,000h,000h,003h,04bh,000h,000h,000h,000h,000h,000h,000h,000h	; 187a  .......K........
	defb 001h,086h,000h,000h,000h,000h,000h,000h,000h,000h,001h,00ch,000h,000h,000h,000h	; 188a  ................
	defb 000h,000h	; 189a

; ----------------------------------------------------------------------
; DATOS dibujo_189C: el tipo 13: 40 por 16 puntos, con su mascara
;   0x189c..0x193e  (162 bytes)
DATA_dibujo_189C:
	defb 00ah,010h,000h,001h,0b4h,0c2h,000h,000h,078h,0b4h,069h,0f0h,000h,001h,00fh,00eh	; 189c  ........x.i.....
	defb 000h,000h,078h,05ah,0f0h,078h,000h,001h,05ah,00ch,000h,000h,069h,0b4h,069h,0e1h	; 18ac  ..xZ.x..Z...i.i.
	defb 000h,003h,05ah,00eh,000h,000h,078h,078h,0c3h,0c2h,000h,016h,05ah,04bh,000h,000h	; 18bc  ..Z...xx....ZK..
	defb 03ch,0d2h,096h,0c2h,000h,03ch,087h,0c3h,00fh,00fh,0d2h,0f0h,05ah,084h,001h,078h	; 18cc  <....<......Z..x
	defb 0f0h,0d2h,0f0h,03ch,078h,069h,0b4h,084h,001h,0b4h,0b4h,0a5h,01eh,0a5h,0f0h,096h	; 18dc  ...<xi..........
	defb 05ah,008h,001h,0f0h,0d2h,05ah,04bh,0b4h,0a5h,04bh,0f0h,008h,001h,0e1h,078h,069h	; 18ec  Z....ZK..K....xi
	defb 0a5h,0b4h,05ah,03ch,069h,000h,001h,0b4h,03ch,05ah,05ah,0a5h,0f0h,0f0h,086h,000h	; 18fc  ..Z<i...<ZZ.....
	defb 001h,0d2h,0f0h,0b4h,0a5h,0b4h,0b4h,0c3h,008h,000h,001h,078h,0e1h,00fh,078h,078h	; 190c  ...........x..xx
	defb 0c3h,00ch,000h,000h,000h,00fh,01eh,00eh,00fh,00fh,00ch,000h,000h,000h,000h,001h	; 191c  ................
	defb 0f0h,0c2h,000h,000h,000h,000h,000h,000h,000h,001h,00fh,00eh,000h,000h,000h,000h	; 192c  ................
	defb 000h,000h	; 193c

; ----------------------------------------------------------------------
; DATOS dibujo_193E: el tipo 13: 32 por 40 puntos, con su mascara
;   0x193e..0x1a80  (322 bytes)
DATA_dibujo_193E:
	defb 008h,028h,000h,000h,001h,00fh,00fh,00eh,000h,000h,000h,000h,007h,0f0h,0f0h,0c3h	; 193e  .(..............
	defb 008h,000h,000h,000h,03ch,0d2h,0e1h,0f0h,00ch,000h,000h,001h,078h,0b4h,096h,078h	; 194e  ....<.......x..x
	defb 086h,000h,000h,003h,0f0h,0f0h,078h,0f0h,0c3h,008h,000h,012h,0f0h,0f0h,0d2h,0d2h	; 195e  ......x.........
	defb 0b4h,00eh,000h,003h,0e1h,078h,0b4h,0e1h,0f0h,0c3h,000h,001h,00fh,0f0h,0f0h,0f0h	; 196e  .....x..........
	defb 0b4h,0e1h,000h,007h,04bh,0f0h,0f0h,0f0h,0f0h,0e1h,000h,03ch,01eh,0c3h,0f0h,0b4h	; 197e  ....K......<....
	defb 0c3h,0c3h,000h,078h,0f0h,0e1h,078h,0c3h,00fh,00eh,000h,069h,0e1h,0f0h,0a5h,0f0h	; 198e  ...x..x....i....
	defb 0c3h,000h,000h,078h,03ch,0f0h,0f0h,0f0h,0e1h,008h,000h,078h,0f0h,078h,0c3h,00fh	; 199e  ...x<......x.x..
	defb 0f0h,00ch,000h,078h,0e1h,0f0h,03ch,0f0h,03ch,086h,000h,069h,0d2h,0c3h,0f0h,0f0h	; 19ae  ...x..<.<..i....
	defb 0d2h,0c2h,000h,069h,03ch,0b4h,0c3h,0d2h,0e1h,0c2h,000h,03ch,078h,078h,0a5h,02dh	; 19be  ...i<......<xx.-
	defb 078h,04ah,000h,034h,0e1h,0f0h,04bh,0d2h,03ch,00eh,000h,016h,0e1h,0f0h,0b4h,087h	; 19ce  xJ.4..K.<.......
	defb 0b4h,084h,000h,00fh,0c3h,0f0h,05ah,03ch,01eh,086h,001h,03ch,02dh,03ch,0a5h,078h	; 19de  ......Z<...<-<.x
	defb 0d2h,0c2h,003h,0e1h,0d2h,0d2h,0c3h,0c3h,0f0h,0c2h,016h,096h,0b4h,0f0h,096h,0b4h	; 19ee  ................
	defb 0f0h,0c3h,03ch,078h,0f0h,0f0h,0a5h,0f0h,0b4h,069h,069h,0e1h,0d2h,0f0h,0d2h,078h	; 19fe  ..<x.....ii....x
	defb 069h,0e1h,078h,0d2h,0f0h,0d2h,0a5h,01eh,0c3h,0e1h,069h,0b4h,078h,03ch,04bh,0d2h	; 1a0e  i.x.......i.x<K.
	defb 096h,0e1h,069h,05ah,0f0h,0e1h,096h,0f0h,02dh,0e1h,03ch,03ch,0f0h,0d2h,03ch,03ch	; 1a1e  ..iZ....-.<<..<<
	defb 0d2h,069h,016h,0f0h,0d2h,0b4h,0d2h,0c3h,0e1h,0e1h,003h,00fh,03ch,0e1h,0f0h,0f0h	; 1a2e  .i..........<...
	defb 03ch,069h,000h,03ch,0f0h,0d2h,069h,0b4h,0d2h,0c3h,000h,016h,0b4h,069h,03ch,05ah	; 1a3e  <i.<..i......i<Z
	defb 0f0h,0c2h,000h,003h,0d2h,0b4h,05ah,0a5h,0b4h,0c2h,000h,001h,0e1h,0d2h,087h,0d2h	; 1a4e  ......Z.........
	defb 05ah,086h,000h,001h,05ah,0e1h,0d2h,0e1h,0b4h,084h,000h,000h,03ch,069h,0a5h,05ah	; 1a5e  Z...Z.......<i.Z
	defb 078h,00ch,000h,000h,016h,0b4h,04bh,087h,0e1h,008h,000h,000h,003h,0d2h,0d2h,03ch	; 1a6e  x.....K........<
	defb 0c3h,000h	; 1a7e

; ----------------------------------------------------------------------
; DATOS dibujo_1A80: el tipo 13: 24 por 16 puntos, con su mascara
;   0x1a80..0x1ae2  (98 bytes)
DATA_dibujo_1A80:
	defb 006h,010h,000h,007h,00fh,00fh,008h,000h,001h,03ch,0f0h,0f0h,00eh,000h,003h,0c3h	; 1a80  .........<......
	defb 00fh,04bh,0c3h,000h,012h,096h,02dh,096h,069h,000h,016h,03ch,05ah,0b4h,069h,008h	; 1a90  .K....-.i..<Z.i.
	defb 025h,00fh,0b4h,0c3h,0f0h,008h,025h,01eh,04bh,0f0h,0c3h,008h,034h,01eh,096h,078h	; 1aa0  %.....%.K...4..x
	defb 096h,008h,034h,02dh,0b4h,078h,0b4h,008h,025h,03ch,0c3h,0f0h,0c3h,008h,025h,00fh	; 1ab0  ..4-.x..%<....%.
	defb 0b4h,0c3h,0f0h,008h,016h,01eh,078h,096h,069h,008h,012h,0b4h,05ah,0b4h,069h,000h	; 1ac0  ......x.i...Z.i.
	defb 003h,0c3h,0b4h,0c3h,0c3h,000h,001h,03ch,05ah,078h,00eh,000h,000h,007h,00fh,00fh	; 1ad0  .......<Zx......
	defb 008h,000h	; 1ae0

; ----------------------------------------------------------------------
; DATOS suelto_dibujo_1AE2: 16 por 8 puntos: no lo usa nadie
;   0x1ae2..0x1b04  (34 bytes)
DATA_suelto_dibujo_1AE2:
	defb 004h,008h,001h,00fh,00fh,008h,007h,0d2h,0b4h,00eh,03ch,0f0h,0e1h,0c3h,078h,087h	; 1ae2  ..........<...x.
	defb 03ch,0a5h,05ah,0c3h,01eh,0e1h,03ch,078h,0f0h,0c3h,007h,0d2h,0b4h,00eh,001h,00fh	; 1af2  <.Z...<x........
	defb 00fh,008h	; 1b02

; ----------------------------------------------------------------------
; DATOS dibujo_1B04: el tipo 19: 32 por 32 puntos, con su mascara
;   0x1b04..0x1c06  (258 bytes)
DATA_dibujo_1B04:
	defb 008h,020h,000h,007h,00fh,00eh,007h,00fh,007h,00ch,001h,03ch,03ch,0c3h,03ch,0f0h	; 1b04  . .........<<.<.
	defb 03ch,086h,003h,0f0h,0c3h,0b4h,069h,0d2h,096h,0c2h,016h,0c3h,0f0h,04bh,096h,03ch	; 1b14  <.....i......K.<
	defb 0c3h,0c2h,034h,03ch,03ch,0a5h,069h,0a5h,0c3h,0c2h,02dh,087h,096h,0b4h,03ch,04bh	; 1b24  ..4<<.i...-...<K
	defb 0d2h,086h,05ah,05ah,04bh,0d2h,069h,087h,03ch,00ch,069h,0a5h,087h,0d2h,0b4h,078h	; 1b34  ..ZZK.i.<.i....x
	defb 0c3h,008h,069h,00fh,02dh,0d2h,05ah,01eh,03ch,008h,069h,05ah,04bh,0d2h,0b4h,04bh	; 1b44  ..i.-.Z.<.iZK..K
	defb 078h,008h,069h,0c3h,0a5h,0d2h,01eh,069h,0f0h,008h,03ch,00fh,04bh,0b4h,0b4h,078h	; 1b54  x.i....i..<.K..x
	defb 069h,008h,034h,04bh,096h,0b4h,069h,0a5h,0e1h,000h,016h,078h,03ch,069h,069h,0e1h	; 1b64  i.4K..i....x<ii.
	defb 0e1h,000h,012h,0a5h,078h,069h,0d2h,0d2h,0c3h,000h,003h,0c3h,069h,0d2h,0d2h,0a5h	; 1b74  ....xi......i...
	defb 0c2h,000h,001h,069h,0d2h,096h,0b4h,01eh,086h,000h,000h,05ah,0b4h,0b4h,0e1h,03ch	; 1b84  ...i.......Z...<
	defb 084h,000h,000h,02dh,0f0h,069h,0c3h,0f0h,00ch,000h,000h,016h,069h,0d2h,096h,0b4h	; 1b94  ...-.i......i...
	defb 008h,000h,000h,02dh,0f0h,0b4h,05ah,0c3h,008h,000h,001h,02dh,0d2h,069h,01eh,078h	; 1ba4  ...-..Z....-.i.x
	defb 008h,000h,003h,0d2h,078h,04bh,0a5h,0b4h,00ch,000h,016h,069h,0a5h,0d2h,00fh,078h	; 1bb4  ....xK.....i...x
	defb 084h,000h,03ch,0b4h,0a5h,0b4h,087h,0b4h,084h,000h,069h,0d2h,0d2h,0d2h,02dh,078h	; 1bc4  ..<.......i...-x
	defb 00eh,000h,069h,04bh,096h,0a5h,087h,0e1h,0c3h,000h,069h,087h,096h,0d2h,05ah,078h	; 1bd4  ..iK......i...Zx
	defb 0e1h,000h,03ch,00dh,01eh,0f0h,00fh,03ch,0e1h,000h,007h,084h,00bh,0d2h,0a5h,05ah	; 1be4  ..<....<.......Z
	defb 0e1h,000h,001h,00ch,001h,0f0h,04bh,0b4h,0c3h,008h,000h,000h,001h,0e1h,096h,078h	; 1bf4  ......K........x
	defb 0b4h,008h	; 1c04

; ----------------------------------------------------------------------
; DATOS dibujo_1C06: el tipo 19: 32 por 32 puntos, con su mascara
;   0x1c06..0x1d08  (258 bytes)
DATA_dibujo_1C06:
	defb 008h,020h,000h,000h,000h,000h,001h,00fh,008h,000h,000h,000h,007h,00fh,007h,0f0h	; 1c06  . ..............
	defb 008h,000h,003h,00fh,03ch,096h,03ch,0a5h,008h,000h,01eh,0f0h,0c3h,0e1h,0e1h,0c3h	; 1c16  ....<.<.........
	defb 000h,000h,078h,03ch,0f0h,03ch,05ah,086h,000h,000h,02dh,01eh,0d2h,0b4h,02dh,084h	; 1c26  ..x<.<Z...-...-.
	defb 000h,000h,04bh,03ch,02dh,03ch,05ah,00ch,000h,000h,04bh,087h,0c3h,069h,0c3h,008h	; 1c36  ..K<-<Z...K..i..
	defb 000h,000h,05ah,04bh,078h,0d2h,0e1h,000h,000h,000h,04bh,02dh,01eh,02dh,0e1h,008h	; 1c46  ..ZKx.....K-.-..
	defb 000h,000h,04bh,087h,0a5h,0d2h,078h,008h,000h,000h,05ah,05ah,02dh,0e1h,03ch,00ch	; 1c56  ..K...x...ZZ-.<.
	defb 000h,000h,069h,0d2h,0b4h,078h,03ch,084h,000h,000h,02dh,087h,0b4h,0b4h,096h,086h	; 1c66  ..i..x<...-.....
	defb 000h,000h,034h,02dh,03ch,0a5h,0d2h,0c3h,000h,000h,016h,05ah,069h,0d2h,087h,0e1h	; 1c76  ..4-<......Zi...
	defb 000h,000h,012h,02dh,078h,0d2h,05ah,0e1h,000h,000h,003h,087h,0f0h,05ah,00fh,0e1h	; 1c86  ...-x.Z......Z..
	defb 008h,000h,001h,087h,0b4h,0d2h,0a5h,05ah,008h,000h,001h,05ah,0e1h,0a5h,0c3h,0f0h	; 1c96  .......Z...Z....
	defb 00ch,000h,000h,05ah,0e1h,0f0h,087h,069h,084h,000h,000h,02dh,0d2h,0b4h,087h,0b4h	; 1ca6  ...Z...i...-....
	defb 084h,000h,000h,016h,0f0h,078h,04bh,01eh,084h,000h,000h,012h,0b4h,0f0h,0a5h,0a5h	; 1cb6  .....xK.........
	defb 084h,000h,000h,001h,0f0h,069h,096h,05ah,084h,000h,000h,003h,0a5h,0f0h,04bh,0b4h	; 1cc6  .....i.Z......K.
	defb 00eh,000h,000h,016h,078h,0e1h,0a5h,069h,0c3h,000h,000h,034h,069h,0c3h,0d2h,03ch	; 1cd6  ....x..i...4i..<
	defb 0e1h,000h,000h,025h,0b4h,0e1h,069h,096h,0e1h,000h,000h,016h,0d2h,0c3h,087h,02dh	; 1ce6  ...%..i........-
	defb 0e1h,000h,000h,003h,05ah,0a5h,04bh,01eh,0c3h,008h,000h,000h,00fh,0c3h,087h,096h	; 1cf6  ....Z.K.........
	defb 0b4h,008h	; 1d06

; ----------------------------------------------------------------------
; DATOS dibujo_1D08: el tipo 19: 32 por 8 puntos, con su mascara
;   0x1d08..0x1d4a  (66 bytes)
DATA_dibujo_1D08:
	defb 008h,008h,003h,0d2h,04bh,04bh,0f0h,00eh,001h,00fh,012h,069h,087h,0a5h,069h,0c3h	; 1d08  ....KK.....i..i.
	defb 007h,0e1h,016h,0e1h,03ch,05ah,078h,0e1h,03ch,0c3h,034h,0d2h,05ah,0a5h,0e1h,0d2h	; 1d18  ....<Zx.<.4.Z...
	defb 0d2h,086h,034h,0a5h,0b4h,0f0h,096h,0f0h,0f0h,084h,016h,0d2h,0f0h,00fh,0c3h,0b4h	; 1d28  ..4.............
	defb 0b4h,00ch,003h,078h,0c3h,009h,03ch,0f0h,0c3h,008h,000h,00fh,00eh,000h,007h,00fh	; 1d38  ...x..<.........
	defb 00eh,000h	; 1d48

; ----------------------------------------------------------------------
; DATOS dibujo_1D4A: el tipo 19: 32 por 8 puntos, con su mascara
;   0x1d4a..0x1d8c  (66 bytes)
DATA_dibujo_1D4A:
	defb 008h,008h,003h,0d2h,0a5h,00fh,078h,087h,003h,008h,016h,0b4h,05ah,04bh,0b4h,069h	; 1d4a  ......x.....ZK.i
	defb 01eh,00ch,003h,0e1h,02dh,0e1h,05ah,0f0h,087h,084h,016h,078h,078h,0b4h,00fh,078h	; 1d5a  ....-.Z....xx..x
	defb 0d2h,084h,034h,0e1h,0b4h,0f0h,0c3h,0b4h,0f0h,084h,016h,0f0h,078h,096h,0e1h,0e1h	; 1d6a  ..4.........x...
	defb 03ch,00ch,003h,078h,0e1h,00fh,078h,087h,007h,008h,000h,00fh,00fh,000h,00fh,00ch	; 1d7a  <..x..x.........
	defb 000h,000h	; 1d8a

; ----------------------------------------------------------------------
; DATOS dibujo_1D8C: el tipo 27: 24 por 16 puntos, con su mascara
;   0x1d8c..0x1dee  (98 bytes)
DATA_dibujo_1D8C:
	defb 006h,010h,000h,000h,000h,000h,007h,00fh,000h,000h,001h,00fh,03ch,0f0h,000h,001h	; 1d8c  ............<...
	defb 00fh,0c3h,0c3h,01eh,000h,007h,0f0h,03ch,00fh,078h,001h,03ch,00fh,087h,0c3h,087h	; 1d9c  .......<.x.<....
	defb 003h,0c3h,05ah,05ah,03ch,078h,012h,00fh,0a5h,0a5h,087h,0d2h,003h,00fh,00fh,00fh	; 1dac  ..ZZ<x..........
	defb 00fh,069h,012h,0f0h,0f0h,0f0h,0f0h,03ch,012h,087h,0a5h,0a5h,087h,087h,003h,0c3h	; 1dbc  .i.....<........
	defb 05ah,05ah,03ch,05ah,001h,03ch,00fh,087h,0c3h,0b4h,000h,007h,0f0h,03ch,00fh,05ah	; 1dcc  ZZ<Z.<.......<.Z
	defb 000h,001h,00fh,0c3h,0c3h,02dh,000h,000h,001h,00fh,03ch,0f0h,000h,000h,000h,000h	; 1ddc  .....-....<.....
	defb 007h,00fh	; 1dec

; ----------------------------------------------------------------------
; DATOS suelto_dibujo_1DEE: 16 por 16 puntos: no lo usa nadie
;   0x1dee..0x1e30  (66 bytes)
DATA_suelto_dibujo_1DEE:
	defb 004h,010h,000h,007h,00eh,00fh,001h,03ch,0e1h,069h,003h,0f0h,03ch,0a5h,012h,0e1h	; 1dee  .......<.i..<...
	defb 00fh,0e1h,016h,0e1h,003h,069h,034h,0c3h,000h,00fh,03ch,0c2h,000h,000h,078h,0c2h	; 1dfe  .....i4...<...x.
	defb 007h,00eh,03ch,0c2h,03ch,0c3h,034h,0c2h,078h,0e1h,034h,0c3h,05ah,0e1h,016h,0e1h	; 1e0e  ..<.<.4.x.4.Z...
	defb 01eh,0e1h,012h,0e1h,01eh,0c3h,003h,0f0h,03ch,086h,001h,03ch,0e1h,00ch,000h,007h	; 1e1e  ........<..<....
	defb 00fh,000h	; 1e2e

; ----------------------------------------------------------------------
; DATOS dibujo_1E30: el tipo 4: 16 por 16 puntos, con su mascara
;   0x1e30..0x1e72  (66 bytes)
DATA_dibujo_1E30:
	defb 004h,010h,000h,003h,00fh,00eh,001h,01eh,0f0h,0c3h,007h,0f0h,0f0h,00eh,034h,0f0h	; 1e30  ..............4.
	defb 0e1h,008h,025h,078h,0c3h,000h,007h,03ch,0c2h,000h,002h,03ch,0c2h,000h,000h,034h	; 1e40  ..%x...<...<...4
	defb 0c2h,000h,000h,034h,0c2h,000h,000h,034h,0c2h,000h,000h,03ch,0c3h,000h,001h,078h	; 1e50  ...4...4...<...x
	defb 0e1h,008h,007h,0f0h,0f0h,00eh,03ch,0f0h,0f0h,0c3h,078h,00fh,00fh,00eh,00fh,008h	; 1e60  ......<...x.....
	defb 000h,000h	; 1e70

; ----------------------------------------------------------------------
; DATOS suelto_dibujo_1E72: 16 por 16 puntos: no lo usa nadie
;   0x1e72..0x1eb4  (66 bytes)
DATA_suelto_dibujo_1E72:
	defb 004h,010h,000h,00fh,007h,000h,001h,078h,069h,00ch,003h,0d2h,0d2h,086h,012h,096h	; 1e72  .......xi.......
	defb 0c3h,0c2h,016h,087h,087h,0c3h,034h,085h,085h,0e1h,034h,087h,087h,0e1h,034h,0c3h	; 1e82  ......4...4...4.
	defb 096h,0e1h,034h,0c3h,096h,0e1h,034h,0e1h,0b4h,0e1h,016h,0e1h,0b4h,0c3h,012h,0e1h	; 1e92  ..4...4.........
	defb 0b4h,0c2h,012h,0e1h,096h,0c2h,016h,0c3h,096h,0c3h,034h,096h,0c3h,0e1h,007h,00dh	; 1ea2  ..........4.....
	defb 00dh,00fh	; 1eb2

; ----------------------------------------------------------------------
; DATOS dibujo_1EB4: el tipo 4: 16 por 16 puntos, con su mascara
;   0x1eb4..0x1ef6  (66 bytes)
DATA_dibujo_1EB4:
	defb 004h,010h,000h,007h,00eh,00fh,001h,03ch,0e1h,069h,003h,0e1h,01eh,0e1h,012h,0c3h	; 1eb4  .......<.i......
	defb 003h,0e1h,012h,086h,001h,069h,016h,084h,000h,00fh,034h,086h,00eh,000h,03ch,0c3h	; 1ec4  .....i....4...<.
	defb 04ah,000h,078h,0f0h,0c2h,000h,03ch,0c3h,04ah,000h,034h,086h,00eh,00fh,016h,086h	; 1ed4  J.x...<.J.4.....
	defb 001h,069h,012h,0c3h,003h,0e1h,003h,0e1h,01eh,0e1h,001h,03ch,0e1h,069h,000h,007h	; 1ee4  .i.........<.i..
	defb 00eh,00fh	; 1ef4

; ----------------------------------------------------------------------
; DATOS suelto_dibujo_1EF6: 16 por 16 puntos: no lo usa nadie
;   0x1ef6..0x1f38  (66 bytes)
DATA_suelto_dibujo_1EF6:
	defb 004h,010h,000h,007h,00fh,000h,001h,03ch,0e1h,00ch,003h,0e1h,03ch,086h,012h,0c3h	; 1ef6  .......<....<...
	defb 016h,0c2h,016h,086h,003h,0c3h,034h,084h,001h,0e1h,03ch,086h,003h,0e1h,078h,0c2h	; 1f06  ......4...<...x.
	defb 016h,0e1h,03ch,086h,003h,0e1h,034h,084h,001h,0e1h,034h,084h,001h,0e1h,034h,086h	; 1f16  ..<...4...4...4.
	defb 003h,0e1h,016h,0c3h,016h,0c3h,003h,0e1h,03ch,086h,001h,03ch,0e1h,00ch,000h,007h	; 1f26  ........<..<....
	defb 00fh,000h	; 1f36

; ----------------------------------------------------------------------
; DATOS dibujo_1F38: el tipo 23: 16 por 16 puntos, con su mascara
;   0x1f38..0x1f7a  (66 bytes)
DATA_dibujo_1F38:
	defb 004h,010h,00fh,00eh,003h,00fh,078h,0c2h,012h,0e1h,078h,0c2h,012h,0e1h,03ch,086h	; 1f38  ......x...x...<.
	defb 003h,0c3h,034h,084h,001h,0c2h,016h,0c2h,012h,086h,012h,0c2h,012h,084h,012h,0c3h	; 1f48  ..4.............
	defb 016h,084h,003h,0e1h,034h,00ch,001h,0e1h,034h,008h,001h,0e1h,03ch,008h,001h,078h	; 1f58  ....4...4...<..x
	defb 069h,008h,000h,078h,069h,000h,001h,078h,0e1h,008h,001h,0f0h,0f0h,008h,001h,00fh	; 1f68  i..xi..x........
	defb 00fh,008h	; 1f78

; ----------------------------------------------------------------------
; DATOS dibujo_1F7A: el tipo 4: 16 por 16 puntos, con su mascara
;   0x1f7a..0x1fbc  (66 bytes)
DATA_dibujo_1F7A:
	defb 004h,010h,00fh,00fh,00fh,008h,078h,0d2h,0f0h,00eh,03ch,0b4h,03ch,0c3h,034h,0e1h	; 1f7a  ......x...<.<.4.
	defb 01eh,0e1h,034h,0c3h,003h,0e1h,034h,086h,003h,0e1h,034h,0c3h,016h,0e1h,034h,0e1h	; 1f8a  ..4...4...4...4.
	defb 03ch,0c3h,034h,0b4h,0f0h,00eh,034h,096h,0e1h,008h,034h,087h,0f0h,00ch,034h,085h	; 1f9a  <.4...4...4...4.
	defb 078h,086h,034h,084h,078h,087h,03ch,086h,03ch,0a5h,078h,0c2h,016h,0c3h,00fh,00eh	; 1faa  x.4.x.<.<.x.....
	defb 003h,00eh	; 1fba

; ----------------------------------------------------------------------
; DATOS dibujo_1FBC: el tipo 4: 16 por 16 puntos, con su mascara
;   0x1fbc..0x1ffe  (66 bytes)
DATA_dibujo_1FBC:
	defb 004h,010h,00fh,00fh,00fh,008h,078h,0d2h,0f0h,00eh,03ch,0b4h,03ch,0c3h,034h,0e1h	; 1fbc  ......x...<.<.4.
	defb 01eh,0e1h,034h,0c3h,003h,0e1h,034h,086h,003h,0e1h,034h,0c3h,016h,0e1h,034h,0e1h	; 1fcc  ..4...4...4...4.
	defb 03ch,0c3h,034h,0b4h,0f0h,00eh,034h,087h,00fh,008h,034h,084h,000h,000h,034h,084h	; 1fdc  <.4...4...4...4.
	defb 000h,000h,034h,084h,000h,000h,03ch,086h,000h,000h,078h,0c2h,000h,000h,00fh,00eh	; 1fec  ..4...<...x.....
	defb 000h,000h	; 1ffc

; ----------------------------------------------------------------------
; DATOS dibujo_1FFE: el tipo 4: 16 por 16 puntos, con su mascara
;   0x1ffe..0x2040  (66 bytes)
DATA_dibujo_1FFE:
	defb 004h,010h,000h,007h,00fh,007h,001h,03ch,0e1h,069h,003h,0e1h,01eh,0e1h,012h,0c3h	; 1ffe  .......<.i......
	defb 003h,0e1h,012h,0c3h,001h,069h,012h,0e1h,008h,00fh,012h,0f0h,00fh,008h,003h,0f0h	; 200e  .....i..........
	defb 0f0h,00eh,001h,03ch,0f0h,0c3h,000h,007h,03ch,0e1h,007h,008h,016h,0e1h,034h,00ch	; 201e  ...<....<.....4.
	defb 003h,0e1h,034h,086h,003h,0e1h,034h,04bh,01eh,0c3h,034h,03ch,0f0h,00eh,007h,00bh	; 202e  ..4...4K..4<....
	defb 00fh,008h	; 203e

; ----------------------------------------------------------------------
; DATOS dibujo_2040: el tipo 4: 16 por 16 puntos, con su mascara
;   0x2040..0x2082  (66 bytes)
DATA_dibujo_2040:
	defb 004h,010h,00fh,00fh,00fh,008h,078h,0d2h,0f0h,00eh,03ch,0b4h,03ch,0c3h,034h,0e1h	; 2040  ......x...<.<.4.
	defb 01eh,0e1h,034h,0c3h,012h,0e1h,034h,086h,003h,0e1h,034h,087h,00fh,069h,034h,0c3h	; 2050  ..4...4...4..i4.
	defb 0c2h,02dh,034h,0f0h,0c2h,007h,034h,0c3h,0c2h,000h,034h,087h,04ah,000h,034h,084h	; 2060  .-4...4...4.J.4.
	defb 00eh,000h,034h,084h,000h,000h,03ch,086h,000h,000h,078h,0c2h,000h,000h,00fh,00eh	; 2070  ..4...<...x.....
	defb 000h,000h	; 2080

; ----------------------------------------------------------------------
; DATOS suelto_dibujo_2082: 16 por 16 puntos: no lo usa nadie
;   0x2082..0x20c4  (66 bytes)
DATA_suelto_dibujo_2082:
	defb 004h,010h,001h,00fh,00fh,008h,003h,0f0h,0f0h,00ch,016h,069h,0e1h,008h,003h,069h	; 2082  ...........i...i
	defb 0e1h,000h,001h,0e1h,0e1h,008h,001h,0c3h,078h,008h,003h,0c2h,05ah,008h,012h,0c3h	; 2092  ........x...Z...
	defb 02dh,00ch,012h,0e1h,0d2h,084h,016h,0f0h,0b4h,084h,034h,0b4h,03ch,086h,034h,00fh	; 20a2  -.........4.<.4.
	defb 01eh,0c2h,03ch,00dh,016h,0c3h,078h,086h,03ch,0e1h,078h,0c2h,078h,0e1h,00fh,00eh	; 20b2  ..<...x.<.x.x...
	defb 00fh,00fh	; 20c2

; ----------------------------------------------------------------------
; DATOS dibujo_20C4: el tipo 23: 16 por 16 puntos, con su mascara
;   0x20c4..0x2106  (66 bytes)
DATA_dibujo_20C4:
	defb 004h,010h,00fh,00fh,008h,000h,078h,0f0h,008h,000h,03ch,0e1h,008h,000h,034h,0c3h	; 20c4  ......x...<...4.
	defb 000h,000h,034h,0c2h,000h,000h,034h,086h,000h,000h,034h,084h,000h,000h,034h,084h	; 20d4  ..4...4...4...4.
	defb 000h,000h,034h,084h,000h,000h,034h,084h,000h,00fh,034h,084h,001h,069h,034h,086h	; 20e4  ..4...4...4..i4.
	defb 003h,0e1h,034h,0c3h,01eh,0e1h,03ch,0f0h,0f0h,0e1h,078h,0b4h,0f0h,0e1h,00fh,00fh	; 20f4  ..4...<...x.....
	defb 00fh,00fh	; 2104

; ----------------------------------------------------------------------
; DATOS suelto_dibujo_2106: 16 por 16 puntos: no lo usa nadie
;   0x2106..0x2148  (66 bytes)
DATA_suelto_dibujo_2106:
	defb 004h,010h,007h,00bh,00fh,000h,034h,03ch,0e1h,00ch,034h,0c3h,03ch,086h,034h,086h	; 2106  ......4<..4.<.4.
	defb 016h,0c2h,034h,00ch,003h,0c2h,007h,008h,001h,0c2h,000h,003h,00bh,0c2h,000h,012h	; 2116  ..4.............
	defb 01eh,084h,000h,012h,0f0h,086h,000h,012h,01eh,0c2h,007h,00bh,00bh,0c2h,034h,00ch	; 2126  ..............4.
	defb 003h,0c2h,034h,086h,016h,0c2h,034h,0c3h,03ch,086h,034h,03ch,0e1h,00ch,007h,00bh	; 2136  ..4...4.<.4<....
	defb 00fh,000h	; 2146

; ----------------------------------------------------------------------
; DATOS suelto_dibujo_2148: 16 por 16 puntos: no lo usa nadie
;   0x2148..0x218a  (66 bytes)
DATA_suelto_dibujo_2148:
	defb 004h,010h,007h,00bh,00fh,000h,034h,03ch,0e1h,00ch,034h,0c3h,03ch,086h,034h,086h	; 2148  ......4<..4.<.4.
	defb 016h,0c2h,034h,00ch,003h,0c2h,007h,008h,016h,0c2h,000h,003h,03ch,0c2h,000h,01eh	; 2158  ..4.........<...
	defb 0f0h,086h,001h,078h,0e1h,00ch,003h,0f0h,00fh,000h,016h,0c3h,009h,00eh,034h,086h	; 2168  ...x..........4.
	defb 003h,0c2h,034h,00ch,016h,0c2h,034h,00fh,03ch,0c2h,034h,0f0h,0c3h,0c2h,007h,00fh	; 2178  ..4...4.<.4.....
	defb 00dh,00eh	; 2188

; ----------------------------------------------------------------------
; DATOS dibujo_218A: el tipo 23: 16 por 16 puntos, con su mascara
;   0x218a..0x21cc  (66 bytes)
DATA_dibujo_218A:
	defb 004h,010h,000h,003h,00eh,000h,000h,016h,0c2h,000h,000h,03ch,0c2h,000h,001h,078h	; 218a  ...........<...x
	defb 0c2h,000h,001h,0f0h,0c2h,000h,001h,0f0h,0c2h,000h,001h,01eh,0c2h,000h,000h,012h	; 219a  ................
	defb 0c2h,000h,000h,012h,0c2h,000h,000h,012h,0c2h,000h,000h,012h,0c2h,000h,000h,012h	; 21aa  ................
	defb 0c2h,000h,000h,016h,0c3h,000h,001h,03ch,0e1h,00ch,001h,0f0h,0f0h,084h,001h,00fh	; 21ba  .......<........
	defb 00fh,00ch	; 21ca

; ----------------------------------------------------------------------
; DATOS dibujo_21CC: el tipo 14: 16 por 40 puntos, con su mascara
;   0x21cc..0x226e  (162 bytes)
DATA_dibujo_21CC:
	defb 004h,028h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00eh,00fh	; 21cc  .(..............
	defb 007h,000h,04bh,0f0h,02dh,000h,02dh,00fh,04bh,000h,05ah,00fh,0a5h,000h,05ah,096h	; 21dc  ..K.-.-.K.Z...Z.
	defb 0a5h,000h,04bh,00fh,02dh,000h,034h,05ah,04bh,000h,02dh,0a5h,086h,000h,05ah,04bh	; 21ec  ..K.-.4ZK.-...ZK
	defb 0c2h,000h,069h,069h,00eh,000h,05ah,00fh,084h,000h,02dh,069h,00ch,000h,007h,0d2h	; 21fc  ..ii..Z...-i....
	defb 008h,000h,003h,069h,00ch,000h,001h,096h,084h,000h,003h,087h,086h,000h,012h,01eh	; 220c  ...i............
	defb 04ah,000h,012h,02dh,0c2h,000h,012h,01eh,04ah,000h,012h,0a5h,0c2h,000h,003h,0d2h	; 221c  J..-....J.......
	defb 00fh,000h,001h,02dh,0e1h,008h,003h,0d2h,078h,008h,012h,087h,0b4h,008h,012h,01eh	; 222c  ...-....x.......
	defb 078h,008h,012h,00fh,0c3h,00ch,012h,0b4h,03ch,00eh,003h,0c3h,0d2h,0c2h,001h,03ch	; 223c  x.......<......<
	defb 02dh,084h,000h,02dh,05ah,008h,000h,034h,01eh,008h,000h,016h,0a5h,000h,000h,003h	; 224c  -..-Z..4........
	defb 069h,000h,000h,001h,02dh,000h,000h,000h,007h,000h,000h,000h,000h,000h,000h,000h	; 225c  i...-...........
	defb 000h,000h	; 226c

; ----------------------------------------------------------------------
; DATOS dibujo_226E: el tipo 14: 16 por 32 puntos, con su mascara
;   0x226e..0x22f0  (130 bytes)
DATA_dibujo_226E:
	defb 004h,020h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 226e  . ..............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,003h,00bh,00dh,00ch,012h,03ch	; 227e  ...............<
	defb 0c3h,084h,003h,087h,01eh,00ch,012h,04bh,02dh,084h,012h,069h,069h,084h,012h,00fh	; 228e  .......K-..ii...
	defb 00fh,084h,012h,04bh,02dh,084h,012h,069h,069h,084h,007h,087h,01eh,00ch,025h,03ch	; 229e  ...K-..ii.....%<
	defb 0c3h,086h,006h,04bh,03ch,069h,001h,0b4h,04bh,02dh,001h,00fh,02dh,0c2h,003h,096h	; 22ae  ...K<i..K-..-...
	defb 0b4h,084h,012h,05ah,00fh,008h,012h,01eh,0b4h,008h,012h,01eh,01eh,008h,012h,05ah	; 22be  ...Z...........Z
	defb 0a5h,008h,003h,096h,01eh,008h,001h,05ah,0a5h,008h,003h,0a5h,00fh,000h,012h,01eh	; 22ce  .......Z........
	defb 0c2h,000h,012h,02dh,0a5h,000h,012h,01eh,069h,000h,003h,0a5h,087h,000h,001h,00fh	; 22de  ...-....i.......
	defb 00eh,000h	; 22ee

; ----------------------------------------------------------------------
; DATOS dibujo_22F0: el tipo 14: 16 por 40 puntos, con su mascara
;   0x22f0..0x2392  (162 bytes)
DATA_dibujo_22F0:
	defb 004h,028h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 22f0  .(..............
	defb 000h,000h,000h,000h,000h,000h,000h,001h,00fh,000h,000h,007h,0f0h,00ch,000h,03ch	; 2300  ...............<
	defb 00fh,0c2h,001h,04bh,05ah,069h,003h,087h,0a5h,0e1h,001h,01eh,05ah,04ah,003h,0c3h	; 2310  ...KZi......ZJ..
	defb 078h,084h,012h,0b4h,087h,008h,012h,00fh,0f0h,008h,012h,01eh,05ah,008h,012h,00fh	; 2320  x...........Z...
	defb 0b4h,008h,003h,096h,05ah,008h,001h,02dh,02dh,008h,001h,05ah,00fh,000h,003h,0a5h	; 2330  ....Z..--..Z....
	defb 0c3h,000h,012h,01eh,0a5h,000h,012h,02dh,0e1h,000h,012h,01eh,0a5h,000h,012h,02dh	; 2340  .......-.......-
	defb 0c3h,000h,012h,01eh,04ah,000h,003h,087h,086h,000h,007h,00fh,00fh,000h,02dh,078h	; 2350  ....J.........-x
	defb 096h,008h,007h,087h,04bh,008h,025h,0c3h,0d2h,008h,025h,00fh,01eh,008h,025h,087h	; 2360  ....K.%...%...%.
	defb 05ah,008h,025h,0c3h,0d2h,008h,016h,00fh,02dh,008h,02dh,078h,096h,00ch,007h,087h	; 2370  Z.%.....-.-x....
	defb 04bh,008h,001h,078h,086h,000h,000h,00fh,00ch,000h,000h,000h,000h,000h,000h,000h	; 2380  K..x............
	defb 000h,000h	; 2390

; ----------------------------------------------------------------------
; DATOS suelto_dibujo_2392: 24 por 24 puntos: no lo usa nadie
;   0x2392..0x2424  (146 bytes)
DATA_suelto_dibujo_2392:
	defb 006h,018h,000h,007h,00fh,008h,000h,000h,000h,078h,0f0h,087h,008h,000h,001h,0f0h	; 2392  .........x......
	defb 0f0h,0f0h,086h,000h,012h,0f0h,0f0h,0f0h,0e1h,008h,012h,0f0h,0f0h,0f0h,0f0h,084h	; 23a2  ................
	defb 034h,0f0h,0f0h,00fh,078h,0c2h,034h,0f0h,00fh,000h,016h,0c2h,034h,087h,0f0h,008h	; 23b2  4...x.4.....4...
	defb 001h,0e1h,025h,03ch,0e1h,000h,000h,069h,002h,034h,0e1h,000h,000h,069h,000h,034h	; 23c2  ..%<...i.4...i.4
	defb 0f0h,008h,000h,069h,000h,012h,0f0h,084h,000h,069h,000h,001h,0f0h,0c2h,000h,069h	; 23d2  ...i.....i.....i
	defb 000h,000h,078h,0c2h,000h,069h,000h,000h,078h,0c2h,000h,069h,000h,000h,078h,0c2h	; 23e2  ..x..i..x..i..x.
	defb 000h,069h,000h,000h,078h,084h,000h,069h,000h,000h,078h,008h,000h,069h,000h,001h	; 23f2  .i..x..i..x..i..
	defb 00fh,000h,001h,0e1h,000h,016h,0e1h,008h,016h,0c2h,000h,078h,0f0h,085h,078h,00ch	; 2402  ...........x..x.
	defb 001h,0f0h,096h,0d2h,0c3h,000h,012h,0c3h,009h,0f0h,00ch,000h,034h,00ch,000h,04bh	; 2412  ............4..K
	defb 000h,000h	; 2422

; ----------------------------------------------------------------------
; DATOS suelto_dibujo_2424: 24 por 24 puntos: no lo usa nadie
;   0x2424..0x24b6  (146 bytes)
DATA_suelto_dibujo_2424:
	defb 006h,018h,000h,000h,003h,0c3h,000h,000h,000h,000h,03ch,03ch,00ch,000h,000h,003h	; 2424  ..........<<....
	defb 0e1h,078h,0c3h,000h,000h,034h,0d2h,0f0h,0f0h,008h,000h,078h,0a5h,03ch,0f0h,084h	; 2434  .x...4.....x.<..
	defb 001h,0f0h,086h,003h,0f0h,0c2h,012h,0f0h,084h,000h,03ch,0e1h,034h,0f0h,084h,000h	; 2444  ..........<.4...
	defb 012h,0e1h,034h,0f0h,084h,000h,001h,0e1h,034h,0f0h,084h,000h,000h,069h,034h,0f0h	; 2454  ..4.....4....i4.
	defb 084h,000h,000h,069h,034h,0f0h,084h,000h,000h,069h,034h,0f0h,084h,000h,000h,069h	; 2464  ...i4....i4....i
	defb 034h,0f0h,084h,000h,000h,069h,034h,0f0h,0c2h,000h,000h,069h,034h,0f0h,0e1h,000h	; 2474  4....i4....i4...
	defb 000h,069h,034h,0f0h,0f0h,008h,000h,069h,012h,0f0h,0f0h,084h,000h,069h,001h,0f0h	; 2484  .i4....i.....i..
	defb 0f0h,0c3h,001h,0e1h,000h,078h,0f0h,0f0h,01eh,0c2h,000h,034h,0f0h,0f0h,0f0h,00ch	; 2494  .....x.....4....
	defb 000h,003h,0f0h,0f0h,0c3h,000h,000h,000h,03ch,0f0h,00ch,000h,000h,000h,003h,0c3h	; 24a4  ........<.......
	defb 000h,000h	; 24b4

; ----------------------------------------------------------------------
; DATOS suelto_dibujo_24B6: 24 por 24 puntos: no lo usa nadie
;   0x24b6..0x2548  (146 bytes)
DATA_suelto_dibujo_24B6:
	defb 006h,018h,003h,000h,000h,000h,03ch,008h,034h,008h,000h,003h,0f0h,084h,078h,084h	; 24b6  ......<.4.....x.
	defb 000h,034h,0f0h,0c2h,034h,0c2h,000h,003h,0f0h,0c2h,034h,0c2h,000h,000h,078h,0e1h	; 24c6  .4..4.....4...x.
	defb 034h,0e1h,000h,006h,034h,0e1h,034h,0e1h,000h,069h,012h,0e1h,034h,0e1h,001h,0f0h	; 24d6  4...4.4..i..4...
	defb 01ah,0e1h,034h,0e1h,012h,0f0h,01ah,0e1h,034h,0e1h,001h,0f0h,009h,0e1h,034h,0e1h	; 24e6  ..4.....4.....4.
	defb 001h,0f0h,009h,0e1h,034h,0e1h,001h,0f0h,009h,0e1h,034h,0e1h,001h,0f0h,009h,0e1h	; 24f6  ....4.....4.....
	defb 034h,0e1h,001h,0f0h,008h,069h,034h,0e1h,001h,0f0h,008h,069h,034h,0e1h,001h,0f0h	; 2506  4....i4....i4...
	defb 008h,069h,034h,0e1h,001h,0f0h,008h,069h,034h,0e1h,001h,0f0h,008h,069h,034h,0e1h	; 2516  .i4....i4....i4.
	defb 001h,0f0h,008h,069h,034h,0e1h,001h,0f0h,008h,069h,034h,0e1h,001h,0f0h,085h,0e1h	; 2526  ...i4....i4.....
	defb 012h,0f0h,01ah,0b4h,0d2h,0c2h,001h,0f0h,0b4h,01ah,0f0h,00ch,000h,03ch,0e1h,001h	; 2536  .............<..
	defb 0c3h,000h	; 2546

; ----------------------------------------------------------------------
; DATOS suelto_dibujo_2548: 24 por 24 puntos: no lo usa nadie
;   0x2548..0x25da  (146 bytes)
DATA_suelto_dibujo_2548:
	defb 006h,018h,000h,000h,003h,0c3h,000h,000h,000h,000h,03ch,03ch,00ch,000h,000h,003h	; 2548  ..........<<....
	defb 0c3h,0f0h,0c3h,000h,000h,03ch,0b4h,0f0h,0f0h,008h,001h,0f0h,04bh,01eh,0f0h,084h	; 2558  .....<......K...
	defb 012h,0e1h,084h,001h,078h,0c2h,012h,0e1h,008h,000h,034h,0c2h,012h,0e1h,000h,000h	; 2568  ....x.....4.....
	defb 012h,0c2h,012h,0e1h,000h,000h,034h,0c2h,012h,0e1h,000h,001h,078h,084h,012h,0e1h	; 2578  ......4.....x...
	defb 000h,016h,0e1h,008h,012h,0e1h,001h,078h,086h,000h,012h,0e1h,016h,0e1h,008h,000h	; 2588  .......x........
	defb 012h,0e1h,078h,01eh,084h,000h,012h,0e1h,0c3h,0f0h,0c2h,000h,012h,0e1h,084h,078h	; 2598  ..x............x
	defb 0e1h,000h,012h,0e1h,008h,034h,0f0h,008h,012h,0e1h,000h,012h,0f0h,008h,012h,0e1h	; 25a8  .....4..........
	defb 000h,012h,0f0h,084h,012h,0e1h,00ch,001h,0f0h,084h,012h,0d2h,0c2h,001h,0f0h,0c2h	; 25b8  ................
	defb 012h,0f0h,069h,000h,078h,0e1h,012h,0e1h,034h,008h,078h,0c2h,001h,0c2h,003h,000h	; 25c8  ..i.x...4.x.....
	defb 034h,00ch	; 25d8

; ----------------------------------------------------------------------
; DATOS suelto_dibujo_25DA: 24 por 24 puntos: no lo usa nadie
;   0x25da..0x266c  (146 bytes)
DATA_suelto_dibujo_25DA:
	defb 006h,018h,000h,03ch,0c2h,000h,000h,069h,003h,0f0h,0e1h,000h,003h,0c2h,034h,0f0h	; 25da  ...<...i......4.
	defb 0f0h,00fh,03ch,0c2h,012h,0f0h,0f0h,0f0h,0f0h,084h,001h,0f0h,0f0h,0f0h,0f0h,008h	; 25ea  ..<.............
	defb 000h,03ch,0f0h,0f0h,0c3h,000h,000h,003h,00fh,00fh,00ch,000h,000h,000h,001h,0f0h	; 25fa  .<..............
	defb 008h,000h,000h,000h,012h,0e1h,000h,000h,000h,000h,034h,0e1h,000h,000h,000h,000h	; 260a  ..........4.....
	defb 034h,0e1h,000h,000h,000h,000h,034h,0f0h,008h,000h,000h,000h,012h,0f0h,084h,000h	; 261a  4.....4.........
	defb 000h,000h,001h,0f0h,0c2h,000h,000h,000h,000h,078h,0c2h,000h,000h,000h,000h,078h	; 262a  .........x.....x
	defb 0c2h,000h,000h,000h,000h,078h,0c2h,000h,000h,001h,008h,078h,084h,000h,000h,012h	; 263a  .....x.....x....
	defb 084h,078h,008h,00ch,000h,03ch,0c3h,0c3h,003h,0c2h,003h,0f0h,0f0h,00fh,03ch,084h	; 264a  .x...<........<.
	defb 034h,0f0h,0f0h,0f0h,0f0h,084h,012h,0f0h,0f0h,0f0h,0f0h,008h,001h,0f0h,0f0h,0f0h	; 265a  4...............
	defb 0c3h,000h	; 266a

; ----------------------------------------------------------------------
; DATOS suelto_dibujo_266C: 24 por 24 puntos: no lo usa nadie
;   0x266c..0x26fe  (146 bytes)
DATA_suelto_dibujo_266C:
	defb 006h,018h,000h,000h,012h,0c3h,000h,000h,000h,000h,03ch,0f0h,00ch,000h,000h,003h	; 266c  ..........<.....
	defb 0f0h,0f0h,0c3h,000h,000h,03ch,0f0h,0f0h,0f0h,008h,001h,0f0h,00fh,0f0h,0f0h,084h	; 267c  .....<..........
	defb 012h,0e1h,000h,078h,0f0h,0c2h,034h,0c2h,000h,034h,0f0h,0e1h,034h,0c2h,000h,012h	; 268c  ...x..4..4..4...
	defb 0f0h,0e1h,034h,0c2h,000h,001h,0f0h,0c2h,034h,0e1h,000h,001h,0f0h,00ch,012h,0f0h	; 269c  ..4.....4.......
	defb 008h,000h,069h,000h,001h,0f0h,087h,00ch,04ah,000h,000h,03ch,0f0h,0c3h,004h,000h	; 26ac  ..i.....J..<....
	defb 000h,003h,0f0h,0f0h,00fh,000h,000h,000h,03ch,0f0h,0f0h,00ch,000h,000h,003h,0f0h	; 26bc  ........<.......
	defb 0f0h,0c2h,000h,00ch,000h,078h,0f0h,0e1h,001h,0c2h,000h,034h,0f0h,0e1h,012h,0e1h	; 26cc  .....x.....4....
	defb 000h,012h,0f0h,0e1h,034h,0b4h,008h,001h,0f0h,0c2h,034h,0b4h,084h,001h,0f0h,084h	; 26dc  ....4.....4.....
	defb 034h,01ah,0c3h,012h,0e1h,008h,025h,001h,078h,03ch,086h,000h,002h,000h,016h,0e1h	; 26ec  4.....%.x<......
	defb 008h,000h	; 26fc

; ----------------------------------------------------------------------
; DATOS dibujo_26FE: el tipo 6: 20 por 22 puntos, con su mascara
;   0x26fe..0x276e  (112 bytes)
DATA_dibujo_26FE:
	defb 005h,016h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,008h	; 26fe  ................
	defb 000h,000h,000h,001h,008h,000h,000h,006h,003h,084h,000h,003h,025h,016h,086h,000h	; 270e  ............%...
	defb 012h,03ch,02dh,069h,008h,012h,0b4h,096h,0d2h,084h,001h,0d2h,0f0h,0b4h,00ch,016h	; 271e  .<-i............
	defb 03ch,0f0h,0a5h,008h,069h,0f0h,0f0h,0c3h,000h,01eh,01eh,0f0h,0e1h,008h,001h,0e1h	; 272e  <...i...........
	defb 0e1h,078h,00ch,001h,0c3h,0d2h,087h,00eh,001h,087h,096h,084h,000h,001h,00ch,00bh	; 273e  .x..............
	defb 084h,000h,000h,000h,001h,00ch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 274e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 275e  ................

; ----------------------------------------------------------------------
; DATOS dibujo_276E: el tipo 6: 20 por 22 puntos, con su mascara
;   0x276e..0x27de  (112 bytes)
DATA_dibujo_276E:
	defb 005h,016h,000h,000h,00ch,000h,000h,000h,000h,00eh,007h,008h,000h,000h,04bh,03ch	; 276e  ..............K<
	defb 008h,000h,000h,069h,0e1h,000h,001h,009h,078h,0e1h,008h,001h,087h,0d2h,0f0h,00ch	; 277e  ...i....x.......
	defb 001h,0d2h,02dh,0f0h,086h,003h,0e1h,0e1h,0d2h,0c3h,007h,0f0h,0d2h,0c3h,00fh,078h	; 278e  ..-............x
	defb 0e1h,0d2h,086h,000h,016h,05ah,069h,0a5h,00ch,003h,096h,0a5h,069h,04ah,016h,0d2h	; 279e  .....Zi.....iJ..
	defb 0d2h,0c3h,0e1h,003h,096h,0f0h,0c3h,04bh,001h,03ch,0f0h,086h,00eh,003h,0f0h,0f0h	; 27ae  .......K.<......
	defb 0c3h,004h,012h,0f0h,0e1h,0e1h,000h,003h,00fh,0e1h,00fh,000h,000h,001h,069h,000h	; 27be  ..............i.
	defb 000h,000h,000h,02dh,000h,000h,000h,000h,007h,000h,000h,000h,000h,000h,000h,000h	; 27ce  ...-............

; ----------------------------------------------------------------------
; DATOS dibujo_27DE: el tipo 6: 20 por 22 puntos, con su mascara
;   0x27de..0x284e  (112 bytes)
DATA_dibujo_27DE:
	defb 005h,016h,012h,008h,00fh,002h,000h,012h,087h,069h,007h,008h,012h,0d2h,0c2h,03ch	; 27de  .........i.....<
	defb 00ch,03ch,0f0h,085h,0f0h,084h,0f0h,0f0h,00bh,069h,00bh,01eh,0f0h,0b4h,00eh,02dh	; 27ee  .<.......i.....-
	defb 016h,0d2h,0b4h,0c3h,0e1h,012h,087h,0d2h,0f0h,0e1h,012h,00ch,03ch,0f0h,0c3h,025h	; 27fe  ............<..%
	defb 00bh,0f0h,0f0h,0c2h,078h,03ch,0f0h,0f0h,0e1h,0f0h,087h,01eh,0e1h,069h,069h,00ch	; 280e  ....x<.......ii.
	defb 02dh,0e1h,00fh,01eh,00fh,069h,069h,000h,016h,0d2h,0e1h,02dh,000h,012h,0f0h,0e1h	; 281e  -....ii....-....
	defb 007h,000h,001h,0f0h,0f0h,00ah,004h,003h,0f0h,0f0h,084h,00eh,012h,0f0h,0f0h,085h	; 282e  ................
	defb 0c3h,016h,0d2h,0d2h,0d2h,0e1h,034h,00fh,0c3h,00fh,0c2h,007h,009h,04ah,001h,00ch	; 283e  ......4......J..

; ----------------------------------------------------------------------
; DATOS dibujo_284E: el tipo 0: 32 por 40 puntos, con su mascara
;   0x284e..0x2990  (322 bytes)
DATA_dibujo_284E:
	defb 008h,028h,000h,000h,000h,004h,008h,000h,000h,000h,000h,000h,003h,00fh,00eh,000h	; 284e  .(..............
	defb 000h,000h,000h,000h,00fh,04bh,087h,008h,000h,000h,000h,001h,03ch,0f0h,0e1h,00ch	; 285e  .....K......<...
	defb 000h,000h,000h,003h,0d2h,0f0h,0f0h,087h,000h,000h,000h,016h,0f0h,0f0h,0b4h,0c3h	; 286e  ................
	defb 008h,000h,000h,03ch,0f0h,0f0h,05ah,0d2h,00ch,000h,000h,016h,0f0h,05ah,0a5h,069h	; 287e  ...<..Z......Z.i
	defb 008h,000h,000h,03ch,0e1h,0a5h,078h,087h,000h,000h,001h,078h,0d2h,0f0h,0b4h,00eh	; 288e  ...<..x....x....
	defb 000h,000h,000h,03ch,0d2h,0f0h,0f0h,086h,000h,000h,001h,069h,0e1h,078h,0f0h,00ch	; 289e  ...<.......i.x..
	defb 000h,000h,003h,0d2h,096h,0f0h,0c3h,00ch,000h,000h,001h,02dh,05ah,0b4h,0e1h,086h	; 28ae  ...........-Z...
	defb 000h,000h,003h,0d2h,0e1h,0c3h,01eh,04bh,000h,000h,016h,0f0h,078h,03ch,0d2h,04bh	; 28be  .......K....x<.K
	defb 000h,000h,03ch,0f0h,0f0h,0c3h,03ch,04bh,001h,00ch,007h,0f0h,0f0h,0f0h,0e1h,0c3h	; 28ce  ..<...<K........
	defb 003h,00eh,03ch,03ch,0b4h,0f0h,096h,0a5h,01eh,0c3h,05ah,0d2h,078h,0f0h,05ah,069h	; 28de  ..<<......Z.x.Zi
	defb 03ch,0c3h,03ch,0e1h,078h,0e1h,0e1h,0e1h,0b4h,0c3h,05ah,0e1h,0b4h,0d2h,05ah,078h	; 28ee  <.<.x.....Z...Zx
	defb 0b4h,0c3h,03ch,0d2h,05ah,03ch,03ch,078h,0d2h,086h,078h,0e1h,087h,0e1h,0f0h,03ch	; 28fe  ..<.Z<<x..x....<
	defb 00fh,00ch,02dh,0e1h,078h,05ah,0e1h,087h,00dh,008h,016h,0f0h,0a5h,0a5h,0b4h,0c3h	; 290e  ..-.xZ..........
	defb 000h,000h,003h,0f0h,05ah,0b4h,0f0h,0c3h,000h,000h,003h,0f0h,0d2h,0b4h,0f0h,0a5h	; 291e  ....Z...........
	defb 008h,000h,001h,078h,0b4h,069h,0e1h,0c3h,000h,000h,000h,00fh,04bh,0d2h,05ah,00eh	; 292e  ...x.i......K.Z.
	defb 000h,000h,000h,007h,01eh,03ch,0b4h,0c3h,000h,000h,000h,001h,02dh,0c3h,0f0h,0c3h	; 293e  .....<......-...
	defb 008h,000h,000h,003h,078h,02dh,078h,03ch,00ch,000h,000h,016h,0b4h,0c3h,00fh,0e1h	; 294e  ....x-x<........
	defb 00eh,000h,000h,03ch,0f0h,087h,03ch,0d2h,0c3h,000h,000h,03ch,0f0h,02dh,01eh,0f0h	; 295e  ...<..<....<.-..
	defb 0c3h,000h,000h,016h,0f0h,0e1h,03ch,0f0h,086h,000h,000h,003h,078h,0c3h,016h,0f0h	; 296e  ......<.....x...
	defb 00ch,000h,000h,001h,00fh,00eh,03ch,0c3h,008h,000h,000h,000h,007h,00ch,007h,00fh	; 297e  ......<.........
	defb 000h,000h	; 298e

; ----------------------------------------------------------------------
; DATOS dibujo_2990: el tipo 0: 32 por 40 puntos, con su mascara
;   0x2990..0x2ad2  (322 bytes)
DATA_dibujo_2990:
	defb 008h,028h,000h,000h,003h,00fh,00eh,000h,000h,000h,000h,000h,00fh,087h,087h,008h	; 2990  .(..............
	defb 000h,000h,000h,001h,03ch,0f0h,0e1h,00ch,000h,000h,000h,003h,0d2h,0f0h,0f0h,087h	; 29a0  ....<...........
	defb 000h,000h,000h,016h,0f0h,0f0h,0b4h,0c3h,008h,000h,000h,03ch,0f0h,0f0h,05ah,0d2h	; 29b0  ...........<..Z.
	defb 00ch,000h,000h,016h,0f0h,05ah,0a5h,069h,008h,000h,000h,03ch,0e1h,0a5h,078h,087h	; 29c0  .....Z.i...<..x.
	defb 000h,000h,001h,078h,0d2h,0f0h,0b4h,00eh,000h,000h,000h,03ch,0d2h,0f0h,0f0h,086h	; 29d0  ...x.......<....
	defb 000h,000h,000h,02dh,0e1h,078h,0f0h,00ch,000h,000h,000h,00fh,096h,0f0h,0c3h,00ch	; 29e0  ...-.x..........
	defb 000h,000h,001h,03ch,05ah,0b4h,0e1h,086h,000h,000h,003h,0f0h,0a5h,0c3h,01eh,04bh	; 29f0  ...<Z..........K
	defb 000h,000h,016h,0f0h,0f0h,03ch,0d2h,04bh,000h,000h,003h,0f0h,0d2h,0c3h,03ch,04bh	; 2a00  .....<.K......<K
	defb 000h,000h,001h,03ch,0f0h,0f0h,0e1h,0c3h,000h,000h,001h,04bh,05ah,0f0h,096h,0a5h	; 2a10  ...<.......KZ...
	defb 00bh,000h,003h,0b4h,096h,078h,05ah,069h,00fh,008h,001h,078h,0a5h,0e1h,0e1h,0d2h	; 2a20  .....xZi...x....
	defb 0b4h,00ch,003h,0b4h,01eh,01eh,05ah,078h,078h,00ch,003h,0f0h,087h,069h,0b4h,03ch	; 2a30  ......Zxx....i.<
	defb 078h,00ch,001h,05ah,0b4h,096h,0e1h,087h,0f0h,00ch,000h,03ch,0f0h,04bh,0b4h,0c3h	; 2a40  x..Z.......<.K..
	defb 069h,008h,000h,016h,0f0h,0d2h,0f0h,086h,00fh,000h,000h,02dh,0f0h,0d2h,0f0h,0c3h	; 2a50  i..........-....
	defb 006h,000h,000h,016h,078h,0b4h,0b4h,0a5h,008h,000h,000h,003h,087h,01eh,05ah,00fh	; 2a60  ....x.........Z.
	defb 000h,000h,000h,001h,01eh,069h,069h,086h,000h,000h,000h,000h,00bh,0f0h,078h,00ch	; 2a70  .....ii.......x.
	defb 000h,000h,000h,000h,016h,069h,0c3h,086h,000h,000h,000h,000h,02dh,05ah,03ch,00ch	; 2a80  .....i......-Z<.
	defb 000h,000h,000h,001h,03ch,0a5h,0e1h,086h,000h,000h,000h,003h,0f0h,0e1h,0d2h,04bh	; 2a90  ....<..........K
	defb 000h,000h,000h,003h,078h,0d2h,078h,0e1h,008h,000h,000h,016h,0e1h,0a5h,0f0h,0e1h	; 2aa0  ....x.x.........
	defb 008h,000h,000h,003h,0d2h,0f0h,078h,0c3h,000h,000h,000h,016h,0f0h,0f0h,00fh,00eh	; 2ab0  ......x.........
	defb 000h,000h,000h,003h,0f0h,0e1h,00fh,00ch,000h,000h,000h,001h,00fh,00fh,000h,000h	; 2ac0  ................
	defb 000h,000h	; 2ad0

; ----------------------------------------------------------------------
; DATOS dibujo_2AD2: el tipo 0: 32 por 40 puntos, con su mascara
;   0x2ad2..0x2c14  (322 bytes)
DATA_dibujo_2AD2:
	defb 008h,028h,000h,000h,000h,008h,008h,000h,000h,000h,000h,000h,003h,00fh,00eh,000h	; 2ad2  .(..............
	defb 000h,000h,000h,000h,00fh,087h,087h,008h,000h,000h,000h,001h,03ch,0f0h,0e1h,00ch	; 2ae2  ............<...
	defb 000h,000h,000h,003h,0d2h,0f0h,0f0h,087h,000h,000h,000h,016h,0f0h,0f0h,0b4h,0c3h	; 2af2  ................
	defb 008h,000h,000h,03ch,0f0h,0f0h,05ah,0d2h,00ch,000h,000h,016h,0f0h,05ah,0a5h,069h	; 2b02  ...<..Z......Z.i
	defb 008h,000h,000h,03ch,0e1h,0a5h,078h,087h,000h,000h,000h,03ch,0d2h,0f0h,0b4h,00eh	; 2b12  ...<..x....<....
	defb 000h,000h,001h,078h,0d2h,0f0h,0f0h,086h,000h,000h,000h,03ch,0a5h,078h,0f0h,00ch	; 2b22  ...x.......<.x..
	defb 000h,000h,001h,05ah,01eh,0f0h,0c3h,00ch,000h,000h,000h,00fh,0d2h,0b4h,0e1h,086h	; 2b32  ...Z............
	defb 000h,000h,000h,03ch,069h,0c3h,01eh,04bh,000h,000h,001h,078h,0d2h,03ch,0d2h,04bh	; 2b42  ...<i..K...x.<.K
	defb 000h,000h,003h,0f0h,0f0h,0c3h,03ch,04bh,000h,000h,001h,078h,0e1h,0f0h,0e1h,0a5h	; 2b52  ......<K...x....
	defb 008h,000h,003h,087h,0e1h,0f0h,0c3h,0a5h,008h,000h,003h,0f0h,01eh,0f0h,0a5h,02dh	; 2b62  ...............-
	defb 008h,000h,003h,0b4h,0d2h,0c3h,078h,04bh,000h,000h,001h,078h,087h,0b4h,02dh,069h	; 2b72  ......xK...x..-i
	defb 00ch,000h,000h,03ch,0f0h,069h,0d2h,078h,00eh,000h,001h,05ah,0f0h,0f0h,0d2h,0a5h	; 2b82  ...<.i.x...Z....
	defb 0c3h,000h,000h,02dh,0b4h,0f0h,0d2h,096h,0c3h,000h,000h,007h,00fh,078h,0b4h,05ah	; 2b92  ...-.........x.Z
	defb 0c3h,000h,000h,003h,0f0h,087h,078h,0a5h,086h,000h,000h,016h,087h,078h,0e1h,0c3h	; 2ba2  ......x......x..
	defb 00ch,000h,000h,03ch,078h,078h,05ah,00eh,008h,000h,000h,007h,02dh,0a5h,03ch,0c3h	; 2bb2  ...<xxZ.....-.<.
	defb 000h,000h,000h,003h,01eh,0d2h,05ah,0c3h,008h,000h,000h,003h,069h,0e1h,02dh,096h	; 2bc2  ......Z.....i.-.
	defb 00fh,000h,000h,016h,078h,0c3h,016h,078h,087h,008h,001h,02dh,096h,086h,003h,0f0h	; 2bd2  ....x..x...-....
	defb 078h,00ch,003h,078h,0e1h,00ch,003h,0f0h,0f0h,086h,016h,0b4h,04bh,008h,001h,078h	; 2be2  x..x........K..x
	defb 0f0h,086h,02dh,0e1h,0e1h,008h,003h,0b4h,0f0h,00ch,03ch,0f0h,0f0h,00ch,001h,078h	; 2bf2  ..-.......<....x
	defb 0c3h,008h,016h,0f0h,0e1h,008h,000h,00fh,00fh,000h,003h,00fh,00fh,000h,000h,007h	; 2c02  ................
	defb 00ch,000h	; 2c12

; ----------------------------------------------------------------------
; DATOS dibujo_2C14: el tipo 0: 32 por 40 puntos, con su mascara
;   0x2c14..0x2d56  (322 bytes)
DATA_dibujo_2C14:
	defb 008h,028h,000h,000h,003h,00fh,00ch,000h,000h,000h,000h,000h,00fh,0d2h,00fh,000h	; 2c14  .(..............
	defb 000h,000h,000h,001h,03ch,0f0h,0c3h,008h,000h,000h,000h,003h,0d2h,0f0h,0f0h,00dh	; 2c24  ....<...........
	defb 000h,000h,000h,016h,0f0h,0f0h,0f0h,087h,008h,000h,000h,03ch,0f0h,0e1h,0f0h,0d2h	; 2c34  ...........<....
	defb 00ch,000h,000h,016h,0f0h,0d2h,04bh,0e1h,008h,000h,000h,03ch,0f0h,0d2h,0b4h,04bh	; 2c44  ......K....<...K
	defb 000h,000h,001h,078h,0f0h,0d2h,0e1h,086h,003h,008h,000h,03ch,0f0h,0e1h,0f0h,086h	; 2c54  ...x.......<....
	defb 007h,00ch,000h,03ch,0f0h,0f0h,078h,087h,03ch,086h,001h,05ah,0f0h,0e1h,0e1h,00fh	; 2c64  ...<..x.<..Z....
	defb 078h,0c3h,001h,02dh,0b4h,0e1h,078h,01eh,0f0h,0e1h,003h,0d2h,04bh,096h,087h,078h	; 2c74  x..-..x.....K..x
	defb 0f0h,0e1h,016h,0d2h,078h,078h,0d2h,0f0h,0c3h,0c3h,003h,0d2h,078h,0f0h,0b4h,0f0h	; 2c84  ....xx......x...
	defb 087h,00eh,016h,01eh,069h,0f0h,0b4h,0f0h,00ch,00ch,02dh,0d2h,078h,0f0h,0d2h,0c3h	; 2c94  ....i.....-.x...
	defb 008h,000h,016h,0d2h,078h,0f0h,0e1h,00fh,000h,000h,02dh,0d2h,05ah,0f0h,0a5h,086h	; 2ca4  ....x.....-.Z...
	defb 000h,000h,016h,0d2h,0b4h,0f0h,0e1h,086h,000h,000h,003h,0c3h,0d2h,0f0h,069h,086h	; 2cb4  ..............i.
	defb 000h,000h,001h,05ah,069h,0f0h,0d2h,00ch,000h,000h,000h,03ch,0b4h,078h,02dh,008h	; 2cc4  ...Zi......<.x-.
	defb 000h,000h,001h,078h,0d2h,087h,0c3h,008h,000h,000h,003h,0d2h,0e1h,0b4h,096h,00ch	; 2cd4  ...x............
	defb 000h,000h,001h,03ch,0f0h,04bh,078h,00ch,000h,000h,000h,03ch,069h,0b4h,0e1h,008h	; 2ce4  ...<.Kx....<i...
	defb 000h,000h,001h,069h,0a5h,01eh,0d2h,00ch,000h,000h,000h,01eh,0d2h,0c3h,03ch,086h	; 2cf4  ...i..........<.
	defb 000h,000h,000h,016h,0f0h,096h,0f0h,086h,000h,000h,000h,03ch,0f0h,00fh,0d2h,00ch	; 2d04  ...........<....
	defb 000h,000h,001h,01eh,0e1h,03ch,02dh,008h,000h,000h,003h,0e1h,0c3h,078h,0c3h,008h	; 2d14  .....<-......x..
	defb 000h,000h,016h,0f0h,00fh,0b4h,0b4h,00ch,000h,000h,02dh,0e1h,087h,0f0h,0f0h,00ch	; 2d24  ..........-.....
	defb 000h,000h,03ch,0b4h,0c3h,078h,0e1h,008h,000h,000h,03ch,0f0h,086h,00fh,00fh,000h	; 2d34  ..<..x....<.....
	defb 000h,000h,016h,0f0h,00ch,007h,00eh,000h,000h,000h,003h,00fh,008h,000h,000h,000h	; 2d44  ................
	defb 000h,000h	; 2d54

; ----------------------------------------------------------------------
; DATOS dibujo_2D56: el tipo 0: 32 por 32 puntos, con su mascara
;   0x2d56..0x2e58  (258 bytes)
DATA_dibujo_2D56:
	defb 008h,020h,000h,000h,007h,00fh,00ch,000h,000h,000h,000h,001h,01eh,01eh,00fh,000h	; 2d56  . ..............
	defb 000h,000h,000h,003h,078h,0f0h,0c3h,008h,000h,000h,000h,016h,0b4h,0f0h,0f0h,00eh	; 2d66  ....x...........
	defb 000h,000h,000h,03ch,0f0h,0f0h,078h,087h,000h,000h,001h,078h,0f0h,0e1h,0b4h,0a5h	; 2d76  ...<..x....x....
	defb 008h,000h,000h,03ch,0e1h,0b4h,04bh,0c3h,000h,000h,001h,078h,0d2h,04bh,0f0h,00eh	; 2d86  ...<..K....x.K..
	defb 000h,000h,003h,0f0h,0b4h,0f0h,069h,00ch,000h,000h,001h,078h,0b4h,0f0h,0f0h,00ch	; 2d96  ......i....x....
	defb 000h,000h,001h,05ah,0c3h,0f0h,0e1h,008h,000h,000h,001h,01eh,03ch,0f0h,087h,008h	; 2da6  ...Z........<...
	defb 000h,000h,003h,069h,0b4h,078h,0d2h,00ch,000h,000h,016h,0f0h,05ah,087h,02dh,086h	; 2db6  ...i.x......Z.-.
	defb 000h,000h,03ch,0f0h,0e1h,078h,0a5h,086h,001h,00ch,016h,0f0h,0b4h,087h,069h,086h	; 2dc6  ..<..x........i.
	defb 003h,00eh,003h,078h,0f0h,0f0h,0d2h,087h,01eh,0c3h,016h,087h,0b4h,0f0h,03ch,04bh	; 2dd6  ...x..........<K
	defb 03ch,0c3h,016h,0f0h,03ch,0e1h,0a5h,0b4h,0d2h,0c3h,016h,0f0h,05ah,0d2h,0d2h,078h	; 2de6  <...<.......Z..x
	defb 0e1h,0c3h,016h,0e1h,0b4h,02dh,0b4h,01eh,087h,00eh,016h,0f0h,00fh,0d2h,078h,069h	; 2df6  .....-........xi
	defb 00fh,00ch,003h,0f0h,078h,03ch,0d2h,0d2h,0e1h,008h,001h,078h,0e1h,096h,078h,0b4h	; 2e06  ....x<.....x..x.
	defb 0f0h,00ch,001h,03ch,0f0h,0b4h,0e1h,0d2h,03ch,00ch,003h,05ah,0f0h,0b4h,0f0h,02dh	; 2e16  ...<....<..Z...-
	defb 0c3h,008h,016h,0a5h,0f0h,078h,0b4h,096h,0e1h,008h,03ch,05ah,00fh,05ah,01eh,03ch	; 2e26  .....x....<Z.Z.<
	defb 0a5h,00ch,03ch,0c3h,0c3h,0a5h,087h,01eh,0d2h,086h,016h,0f0h,03ch,0f0h,087h,02dh	; 2e36  ..<.........<..-
	defb 0f0h,0c3h,003h,0f0h,0c3h,0f0h,00ch,03ch,0f0h,086h,001h,00fh,00fh,00fh,008h,007h	; 2e46  .......<........
	defb 00fh,00ch	; 2e56

; ----------------------------------------------------------------------
; DATOS dibujo_2E58: el tipo 0: 32 por 32 puntos, con su mascara
;   0x2e58..0x2f5a  (258 bytes)
DATA_dibujo_2E58:
	defb 008h,020h,000h,000h,003h,00fh,00ch,000h,000h,000h,000h,000h,00fh,0d2h,00fh,000h	; 2e58  . ..............
	defb 000h,000h,000h,001h,03ch,0f0h,0c3h,008h,000h,000h,000h,003h,0d2h,0f0h,0f0h,00dh	; 2e68  ....<...........
	defb 000h,000h,000h,016h,0f0h,0f0h,0f0h,087h,008h,000h,000h,03ch,0f0h,0e1h,0f0h,0d2h	; 2e78  ...........<....
	defb 00ch,000h,000h,016h,0f0h,0d2h,04bh,0e1h,008h,000h,000h,03ch,0f0h,0d2h,0b4h,04bh	; 2e88  ......K....<...K
	defb 000h,000h,001h,078h,0f0h,0d2h,0e1h,086h,003h,008h,000h,03ch,0f0h,0e1h,0f0h,086h	; 2e98  ...x.......<....
	defb 007h,00ch,000h,03ch,0f0h,0f0h,078h,087h,03ch,086h,001h,05ah,0f0h,0e1h,0e1h,00fh	; 2ea8  ...<..x.<..Z....
	defb 078h,0c3h,001h,02dh,0b4h,0e1h,078h,01eh,0f0h,0e1h,003h,0d2h,04bh,096h,087h,078h	; 2eb8  x..-..x.....K..x
	defb 0f0h,0e1h,016h,0d2h,078h,078h,0d2h,0f0h,0c3h,0c3h,003h,0d2h,078h,0f0h,0b4h,0f0h	; 2ec8  ....xx......x...
	defb 087h,00eh,016h,01eh,069h,0f0h,0b4h,0f0h,00ch,00ch,02dh,0d2h,078h,0f0h,0d2h,0c3h	; 2ed8  ....i.....-.x...
	defb 008h,000h,016h,0d2h,05ah,0f0h,0e1h,00fh,000h,000h,02dh,0d2h,078h,0f0h,0b4h,086h	; 2ee8  ....Z.....-.x...
	defb 000h,000h,016h,05ah,0b4h,0f0h,0e1h,087h,000h,000h,003h,0c3h,0d2h,0f0h,069h,087h	; 2ef8  ...Z..........i.
	defb 008h,000h,001h,05ah,069h,0f0h,0d2h,03ch,00ch,000h,000h,03ch,0b4h,078h,03ch,078h	; 2f08  ...Zi..<...<.x<x
	defb 086h,000h,000h,03ch,0d2h,087h,0c3h,078h,086h,000h,000h,00fh,0e1h,0b4h,096h,02dh	; 2f18  ...<...x.......-
	defb 00ch,000h,001h,078h,03ch,04bh,078h,05ah,086h,000h,003h,0f0h,0d2h,0b4h,0e1h,0f0h	; 2f28  ...x<KxZ........
	defb 087h,000h,003h,0d2h,069h,05ah,0c3h,078h,069h,008h,003h,0e1h,096h,0e1h,00fh,0b4h	; 2f38  ....iZ.xi.......
	defb 0f0h,00ch,001h,078h,0c3h,0f0h,00fh,0f0h,0e1h,008h,000h,00fh,00fh,00fh,009h,00fh	; 2f48  ...x............
	defb 00fh,000h	; 2f58

; ----------------------------------------------------------------------
; DATOS dibujo_2F5A: el tipo 0: 32 por 40 puntos, con su mascara
;   0x2f5a..0x309c  (322 bytes)
DATA_dibujo_2F5A:
	defb 008h,028h,000h,000h,003h,00fh,00eh,000h,000h,000h,000h,000h,00fh,087h,087h,008h	; 2f5a  .(..............
	defb 000h,000h,000h,001h,03ch,0f0h,0e1h,00ch,000h,000h,000h,003h,0d2h,0f0h,0f0h,087h	; 2f6a  ....<...........
	defb 000h,000h,000h,016h,0f0h,0f0h,0b4h,0c3h,008h,000h,000h,03ch,0f0h,0f0h,05ah,0d2h	; 2f7a  ...........<..Z.
	defb 00ch,000h,000h,016h,0f0h,05ah,0a5h,069h,008h,000h,000h,03ch,0e1h,0a5h,078h,087h	; 2f8a  .....Z.i...<..x.
	defb 000h,000h,001h,078h,0d2h,0f0h,0b4h,00eh,000h,000h,000h,03ch,0d2h,0f0h,0f0h,086h	; 2f9a  ...x.......<....
	defb 000h,000h,000h,02dh,0e1h,078h,0f0h,00ch,000h,000h,000h,00fh,096h,0f0h,0c3h,00ch	; 2faa  ...-.x..........
	defb 000h,000h,001h,03ch,01eh,0b4h,0e1h,086h,000h,000h,003h,0d2h,0c3h,0c3h,01eh,04bh	; 2fba  ...<...........K
	defb 000h,000h,016h,0f0h,0f0h,03ch,0d2h,04bh,007h,000h,03ch,0f0h,078h,0c3h,03ch,04bh	; 2fca  .....<.K..<.x.<K
	defb 00fh,008h,007h,078h,0f0h,0f0h,0f0h,04bh,078h,00ch,03ch,087h,0a5h,078h,0c3h,0c3h	; 2fda  ...x...Kx.<..x..
	defb 0f0h,086h,016h,0f0h,05ah,0b4h,0a5h,0a5h,0f0h,086h,02dh,0f0h,03ch,05ah,078h,078h	; 2fea  ....Z.....-.<Zxx
	defb 078h,086h,05ah,0e1h,078h,0c3h,0a5h,0f0h,0b4h,00ch,02dh,0f0h,0f0h,0d2h,096h,078h	; 2ffa  x.Z.x.....-....x
	defb 00fh,008h,016h,05ah,0f0h,0b4h,069h,087h,00bh,000h,003h,00fh,00fh,04bh,0d2h,087h	; 300a  ...Z..i......K..
	defb 000h,000h,001h,04bh,0f0h,03ch,078h,0c3h,000h,000h,001h,078h,02dh,0f0h,0f0h,02dh	; 301a  ...K.<x....x-..-
	defb 008h,000h,000h,03ch,0d2h,0f0h,0e1h,0c3h,008h,000h,000h,007h,03ch,0f0h,0a5h,0f0h	; 302a  ...<........<...
	defb 00ch,000h,000h,003h,096h,0b4h,05ah,078h,086h,000h,000h,016h,0d2h,05ah,01eh,0f0h	; 303a  ......Zx.....Z..
	defb 086h,000h,000h,007h,0e1h,087h,00fh,0d2h,00ch,000h,000h,03ch,0f0h,00dh,03ch,02dh	; 304a  ...........<..<-
	defb 008h,000h,001h,01eh,0e1h,009h,078h,0c3h,008h,000h,003h,0e1h,0c3h,003h,0b4h,0b4h	; 305a  ......x.........
	defb 00ch,000h,016h,0f0h,00eh,003h,0f0h,0f0h,00ch,000h,02dh,0e1h,086h,001h,078h,0e1h	; 306a  ..........-...x.
	defb 008h,000h,03ch,0b4h,0c3h,000h,00fh,00fh,000h,000h,03ch,0f0h,086h,000h,007h,00eh	; 307a  ..<.......<.....
	defb 000h,000h,016h,0f0h,00ch,000h,000h,000h,000h,000h,003h,00fh,008h,000h,000h,000h	; 308a  ................
	defb 000h,000h	; 309a

; ----------------------------------------------------------------------
; DATOS suelto_dibujo_309C: 48 por 8 puntos: no lo usa nadie
;   0x309c..0x30fe  (98 bytes)
DATA_suelto_dibujo_309C:
	defb 00ch,008h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,070h	; 309c  ...............p
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0d0h,010h,0f0h,0f0h,0f0h,0f0h,0f0h	; 30ac  ................
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,020h,070h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; 30bc  ..... p.........
	defb 0c0h,0d0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,010h,0a0h	; 30cc  ................
	defb 0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,000h,000h,050h,050h,050h,050h,050h	; 30dc  ...........PPPPP
	defb 050h,050h,050h,050h,050h,070h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 30ec  PPPPPp..........
	defb 000h,000h	; 30fc

; ----------------------------------------------------------------------
; DATOS dibujo_30FE: el decorado, 0: 48 por 16 puntos
;   0x30fe..0x3162  (100 bytes)
DATA_dibujo_30FE:
	defb 04ch,090h,062h,0b1h,012h,008h,080h,008h,0a0h,008h,0cdh,0f7h,06dh,023h,04fh,077h	; 30fe  L.b.........m#Ow
	defb 0ffh,0feh,083h,08fh,0f7h,0ffh,0ffh,02dh,045h,037h,0ffh,07eh,036h,0beh,0aah,01eh	; 310e  .......-E7.~6...
	defb 0cfh,0ebh,0fdh,07fh,0d4h,07fh,0fbh,0ffh,0efh,0fbh,0e8h,0f7h,07eh,0ffh,0fah,0feh	; 311e  ............~...
	defb 0b3h,07fh,0fbh,0d3h,091h,0d5h,067h,0f5h,033h,0ffh,0e2h,0a1h,0c3h,0efh,0c5h,07dh	; 312e  ......g.3......}
	defb 081h,004h,0adh,0b5h,000h,0dah,050h,081h,012h,04ah,095h,021h,000h,002h,020h,011h	; 313e  ......P..J.!.. .
	defb 002h,090h,000h,024h,0c0h,082h,020h,040h,0cbh,059h,06bh,04dh,0ddh,0b4h,030h,0a0h	; 314e  ...$.. @.YkM..0.
	defb 094h,0b2h,000h,089h	; 315e

; ----------------------------------------------------------------------
; DATOS color_3162: Un solo color para todo el dibujo
;   0x3162..0x3163  (1 bytes)
DATA_color_3162:
	defb 051h	; 3162

; ----------------------------------------------------------------------
; DATOS dibujo_3163: el decorado, 1: 48 por 16 puntos
;   0x3163..0x31c7  (100 bytes)
DATA_dibujo_3163:
	defb 04ch,090h,0c7h,0b1h,043h,00ch,010h,030h,03ch,08ch,0efh,0b3h,0c3h,003h,0dbh,05fh	; 3163  L...C..0<......_
	defb 0feh,0dfh,00dh,0ceh,0ffh,0fbh,0b7h,0f8h,01fh,017h,0e7h,0dfh,0ffh,020h,007h,08dh	; 3173  ............. ..
	defb 07fh,03dh,0ffh,0c8h,011h,03fh,0f8h,06ah,0c9h,0b6h,000h,0ffh,0c0h,0bfh,0fch,0ffh	; 3183  .=...?.j........
	defb 011h,07ch,001h,0f7h,0f7h,0fdh,08bh,0c0h,007h,0ffh,0bfh,077h,045h,0fbh,001h,0efh	; 3193  .|.........wE...
	defb 054h,0dfh,08eh,0beh,0c8h,01dh,009h,02bh,045h,057h,0f0h,002h,094h,002h,032h,028h	; 31a3  T......+EW....2(
	defb 0c0h,009h,001h,044h,040h,091h,008h,010h,0d6h,0b8h,0a1h,040h,000h,014h,028h,006h	; 31b3  ...D@......@..(.
	defb 004h,0a0h,02bh,0cbh	; 31c3

; ----------------------------------------------------------------------
; DATOS color_31C7: Un solo color para todo el dibujo
;   0x31c7..0x31c8  (1 bytes)
DATA_color_31C7:
	defb 051h	; 31c7

; ----------------------------------------------------------------------
; DATOS dibujo_31C8: el decorado, 2: 8 por 32 puntos
;   0x31c8..0x31ec  (36 bytes)
DATA_dibujo_31C8:
	defb 042h,0a0h,0ech,0b1h,040h,000h,090h,0c0h,0a0h,0f0h,070h,0a0h,010h,090h,020h,020h	; 31c8  B...@.....p...  
	defb 040h,080h,020h,000h,080h,020h,000h,040h,0e0h,0d0h,0f0h,0a0h,050h,020h,090h,030h	; 31d8  @. .. .@....P .0
	defb 020h,040h,080h,020h	; 31e8

; ----------------------------------------------------------------------
; DATOS color_31EC: Un solo color para todo el dibujo
;   0x31ec..0x31ed  (1 bytes)
DATA_color_31EC:
	defb 0a1h	; 31ec

; ----------------------------------------------------------------------
; DATOS dibujo_31ED: el decorado, 3: 16 por 16 puntos
;   0x31ed..0x3211  (36 bytes)
DATA_dibujo_31ED:
	defb 044h,090h,011h,032h,000h,000h,000h,000h,000h,001h,000h,002h,000h,007h,000h,00bh	; 31ed  D..2............
	defb 000h,01eh,000h,00fh,000h,074h,000h,0efh,001h,052h,002h,0a5h,004h,048h,008h,002h	; 31fd  .....t...R...H..
	defb 016h,0d5h,00bh,028h	; 320d

; ----------------------------------------------------------------------
; DATOS colores_3211: Los colores de el decorado, 3, uno por caracter
;   0x3211..0x3215  (4 bytes)
DATA_colores_3211:
	defb 051h,051h,051h,051h	; 3211

; ----------------------------------------------------------------------
; DATOS dibujo_3215: el decorado, 4: 8 por 16 puntos
;   0x3215..0x3229  (20 bytes)
DATA_dibujo_3215:
	defb 042h,090h,029h,0b2h,05eh,0aeh,08ah,0d6h,08eh,0dch,08dh,016h,0aeh,014h,086h,044h	; 3215  B.).^..........D
	defb 096h,00dh,09bh,0f6h	; 3225

; ----------------------------------------------------------------------
; DATOS color_3229: Un solo color para todo el dibujo
;   0x3229..0x322a  (1 bytes)
DATA_color_3229:
	defb 051h	; 3229

; ----------------------------------------------------------------------
; DATOS dibujo_322A: el decorado, 5: 80 por 16 puntos
;   0x322a..0x32ce  (164 bytes)
DATA_dibujo_322A:
	defb 054h,090h,0ceh,032h,000h,07eh,041h,000h,024h,002h,040h,00dh,0b7h,090h,040h,0bbh	; 322a  T..2.~A.$.@...@.
	defb 0b1h,02ah,09ah,0a9h,0aah,09bh,0ddh,020h,0b0h,075h,07bh,055h,035h,053h,055h,04fh	; 323a  .*..... .u{U5SUO
	defb 06ah,050h,0e8h,0ffh,0e9h,07fh,09bh,0f9h,0bfh,0d6h,0bdh,010h,070h,0abh,0aah,000h	; 324a  jP..........p...
	defb 024h,002h,040h,013h,068h,0b0h,0e0h,07eh,0d1h,000h,01ch,001h,0c0h,003h,0cch,090h	; 325a  $.@.h..~........
	defb 038h,0adh,08ah,000h,02ch,002h,0c0h,015h,0f4h,0a0h,050h,0d6h,081h,000h,018h,001h	; 326a  8...,.....P.....
	defb 080h,00bh,079h,010h,0a8h,063h,012h,0ffh,0e7h,0feh,07fh,0f6h,0d4h,0a0h,050h,07ah	; 327a  ..y..c........Pz
	defb 020h,000h,000h,000h,000h,001h,028h,090h,020h,0ech,08fh,0bfh,0efh,0ffh,0ffh,06ch	; 328a   .....(. ......l
	defb 042h,0a0h,000h,072h,035h,096h,0b4h,0e5h,054h,083h,011h,080h,090h,0a8h,0c2h,041h	; 329a  B..r5...T......A
	defb 00ah,0b0h,099h,000h,0c7h,000h,044h,073h,0a7h,034h,055h,0dbh,03bh,05ah,072h,000h	; 32aa  ......Ds.4U.;Zr.
	defb 000h,02eh,07dh,0fdh,0bfh,034h,0cch,0adh,0d8h,000h,000h,007h,0c2h,00ah,0c4h,003h	; 32ba  ..}..4..........
	defb 003h,016h,0b0h,000h	; 32ca

; ----------------------------------------------------------------------
; DATOS colores_32CE: Los colores de el decorado, 5, uno por caracter
;   0x32ce..0x32e2  (20 bytes)
DATA_colores_32CE:
	defb 0a1h,051h,051h,0e1h,0e1h,0f1h,0f1h,051h,051h,051h,0a1h,051h,051h,051h,051h,051h	; 32ce  .QQ....QQQ.QQQQQ
	defb 051h,051h,051h,051h	; 32de

; ----------------------------------------------------------------------
; DATOS dibujo_32E2: el decorado, 6: 8 por 32 puntos
;   0x32e2..0x3306  (36 bytes)
DATA_dibujo_32E2:
	defb 042h,0a0h,006h,0b3h,086h,046h,08eh,0d6h,08dh,04eh,086h,04eh,09dh,0d6h,08eh,06eh	; 32e2  B....F...N.N...n
	defb 0d6h,08eh,08dh,0ddh,08eh,01ah,08eh,016h,0aeh,0dah,08eh,046h,04ch,09ah,0aeh,09dh	; 32f2  ...........FL...
	defb 00eh,09ah,08eh,0d6h	; 3302

; ----------------------------------------------------------------------
; DATOS color_3306: Un solo color para todo el dibujo
;   0x3306..0x3307  (1 bytes)
DATA_color_3306:
	defb 051h	; 3306

; ----------------------------------------------------------------------
; DATOS dibujo_3307: el decorado, 7: 8 por 16 puntos
;   0x3307..0x331b  (20 bytes)
DATA_dibujo_3307:
	defb 042h,090h,01bh,0b3h,08eh,055h,086h,0ceh,055h,0ceh,09ah,04fh,0d2h,006h,085h,00ch	; 3307  B....U..U..O....
	defb 0bbh,0e6h,099h,052h	; 3317

; ----------------------------------------------------------------------
; DATOS color_331B: Un solo color para todo el dibujo
;   0x331b..0x331c  (1 bytes)
DATA_color_331B:
	defb 051h	; 331b

; ----------------------------------------------------------------------
; DATOS dibujo_331C: el decorado, 8: 80 por 32 puntos
;   0x331c..0x3460  (324 bytes)
DATA_dibujo_331C:
	defb 054h,0a0h,060h,034h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,044h,0c9h	; 331c  T.`4..........D.
	defb 010h,000h,000h,000h,000h,000h,000h,002h,0e3h,0b2h,0ach,000h,000h,000h,000h,000h	; 332c  ................
	defb 000h,00dh,0fdh,0efh,0f8h,000h,00ah,0f0h,000h,000h,040h,03fh,06fh,07fh,0b1h,001h	; 333c  ..........@?o...
	defb 06fh,05bh,0c0h,000h,0a0h,056h,0f7h,0dfh,0e0h,00eh,0b8h,006h,0b6h,000h,000h,0e7h	; 334c  o[...V..........
	defb 0fdh,088h,0d0h,012h,0e7h,0f3h,058h,0f0h,020h,0fdh,0b9h,090h,040h,0d4h,058h,00dh	; 335c  ......X. ...@.X.
	defb 00bh,03ch,011h,07ah,0d2h,000h,003h,06ah,0b0h,056h,054h,0cfh,000h,0ddh,0a5h,000h	; 336c  .<.z...j.VT.....
	defb 00dh,0f5h,0a2h,0bah,0aeh,0b3h,080h,077h,050h,000h,037h,0dah,0b1h,0f6h,05dh,0d8h	; 337c  .......wP.7...].
	defb 0e0h,0c2h,080h,000h,05eh,0e9h,058h,00ch,0b7h,08bh,050h,029h,000h,000h,0b7h,076h	; 338c  ....^.X...P)...v
	defb 0a7h,0f1h,06eh,0c4h,0b8h,040h,04ah,001h,0fdh,0e9h,008h,002h,0cbh,0eah,054h,020h	; 339c  ..n..@J.......T 
	defb 0a1h,003h,0efh,0d4h,0aeh,0b5h,091h,0b1h,02eh,012h,000h,005h,0d7h,072h,05dh,0e9h	; 33ac  .............r].
	defb 08bh,0d9h,034h,004h,000h,00bh,06bh,0e8h,080h,000h,05fh,072h,0a9h,000h,024h,006h	; 33bc  ..4...k..._r..$.
	defb 0beh,0e1h,018h,000h,03ah,0b5h,073h,080h,0ceh,01bh,057h,0c6h,02ch,002h,097h,0e8h	; 33cc  ....:.s...W.,...
	defb 04dh,081h,0bdh,02ch,0cdh,008h,01ch,001h,0cfh,0b3h,035h,040h,0f6h,037h,01ah,090h	; 33dc  M..,......5@.7..
	defb 02ch,002h,0c6h,0cch,0dah,0c0h,0fdh,02ch,0cdh,020h,01ch,001h,0c3h,033h,0fah,0a0h	; 33ec  ,......,. ...3..
	defb 0b4h,03fh,032h,040h,02ch,002h,0c1h,0cch,0bdh,020h,0f8h,05bh,08dh,080h,01ch,001h	; 33fc  .?2@,.... .[....
	defb 0c0h,038h,0f5h,060h,078h,076h,0d6h,000h,024h,002h,040h,0d1h,079h,070h,0d0h,04fh	; 340c  .8.`xv..$.@.yp.O
	defb 061h,015h,01ah,0a9h,0aah,0aah,0a8h,090h,060h,05eh,0d2h,0aah,035h,053h,055h,07dh	; 341c  a.......`^..5SU}
	defb 050h,0a0h,090h,03bh,0e2h,03fh,05bh,0fdh,0bfh,055h,085h,080h,000h,06dh,0a2h,080h	; 342c  P..;.?[..U...m..
	defb 004h,000h,040h,022h,003h,010h,034h,030h,0c5h,000h,02ch,002h,0c0h,035h,03ch,030h	; 343c  ..@"..40..,..5<0
	defb 0c8h,04eh,00dh,000h,01ch,001h,0c0h,01ch,0c3h,010h,000h,0b1h,0bah,000h,02ch,002h	; 344c  .N............,.
	defb 0c0h,000h,03eh,0b0h	; 345c

; ----------------------------------------------------------------------
; DATOS colores_3460: Los colores de el decorado, 8, uno por caracter
;   0x3460..0x3488  (40 bytes)
DATA_colores_3460:
	defb 0a1h,0a1h,0a1h,051h,051h,051h,051h,051h,0a1h,0a1h,0a1h,051h,051h,051h,051h,051h	; 3460  ...QQQQQ...QQQQQ
	defb 051h,051h,051h,0a1h,0a1h,051h,051h,051h,0e1h,0f1h,051h,051h,051h,051h,0a1h,051h	; 3470  QQQ..QQQ..QQQQ.Q
	defb 051h,0e1h,0e1h,0f1h,0f1h,051h,051h,051h	; 3480  Q....QQQ

; ----------------------------------------------------------------------
; DATOS dibujo_3488: el decorado, 9: 8 por 32 puntos
;   0x3488..0x34ac  (36 bytes)
DATA_dibujo_3488:
	defb 042h,0a0h,0ach,0b4h,000h,0b1h,01ah,0a7h,0edh,07ah,0ddh,0a7h,053h,0f9h,0eeh,0bch	; 3488  B........z..S...
	defb 091h,049h,0b2h,0d3h,083h,047h,0eeh,08bh,047h,0ceh,096h,0ceh,096h,0ddh,02eh,096h	; 3498  .I...G..G.......
	defb 05eh,08dh,095h,00ah	; 34a8

; ----------------------------------------------------------------------
; DATOS color_34AC: Un solo color para todo el dibujo
;   0x34ac..0x34ad  (1 bytes)
DATA_color_34AC:
	defb 051h	; 34ac

; ----------------------------------------------------------------------
; DATOS dibujo_34AD: el decorado, 10: 24 por 40 puntos
;   0x34ad..0x3529  (124 bytes)
DATA_dibujo_34AD:
	defb 046h,0a8h,029h,0b5h,00eh,0b3h,06ch,01bh,0edh,0e4h,01fh,0bbh,048h,00dh,016h,0a4h	; 34ad  F.)...l.....H...
	defb 01fh,0bbh,02ch,017h,0f6h,0ach,00ah,07ch,048h,01fh,02eh,0d4h,01dh,0dch,02ch,00bh	; 34bd  ..,....|H.....,.
	defb 069h,068h,01eh,0f0h,0a0h,01bh,045h,064h,01dh,0bah,0cch,00eh,0edh,094h,001h,012h	; 34cd  ih....Ed........
	defb 028h,00bh,0efh,094h,011h,0d7h,0dch,03bh,06eh,0ach,03dh,0f7h,058h,01fh,05dh,0cch	; 34dd  (......;n.=.X.].
	defb 036h,02eh,0a4h,03ah,0fdh,048h,02fh,0deh,0d0h,03bh,075h,044h,016h,0d8h,0cch,03dh	; 34ed  6..:.H/..;uD...=
	defb 0b5h,09ch,017h,0ceh,028h,008h,031h,0b4h,03fh,0efh,0dch,07bh,075h,0ach,06dh,0deh	; 34fd  ....(.1.?..{u.m.
	defb 098h,038h,0f5h,0b4h,055h,06fh,05ch,07eh,0ddh,0a8h,035h,0a8h,093h,07eh,050h,0a6h	; 350d  .8..Uo\~..5..~P.
	defb 06ah,085h,08fh,031h,0abh,01ch,09eh,0fch,070h,0c1h,000h,0e2h	; 351d  j..1....p...

; ----------------------------------------------------------------------
; DATOS color_3529: Un solo color para todo el dibujo
;   0x3529..0x352a  (1 bytes)
DATA_color_3529:
	defb 051h	; 3529

; ----------------------------------------------------------------------
; DATOS dibujo_352A: el decorado, 11: 16 por 16 puntos
;   0x352a..0x354e  (36 bytes)
DATA_dibujo_352A:
	defb 044h,090h,04eh,035h,099h,07bh,02fh,0d5h,078h,078h,0b0h,035h,0e0h,09eh,0d1h,04dh	; 352a  D.N5.{/.xx.5...M
	defb 0a0h,087h,082h,057h,001h,0eah,048h,0b5h,082h,068h,005h,0ddh,040h,0fdh,091h,06ch	; 353a  ...W..H..h..@..l
	defb 045h,0d9h,00ah,022h	; 354a

; ----------------------------------------------------------------------
; DATOS colores_354E: Los colores de el decorado, 11, uno por caracter
;   0x354e..0x3552  (4 bytes)
DATA_colores_354E:
	defb 051h,051h,051h,071h	; 354e

; ----------------------------------------------------------------------
; DATOS dibujo_3552: el decorado, 12: 24 por 16 puntos
;   0x3552..0x3586  (52 bytes)
DATA_dibujo_3552:
	defb 046h,090h,086h,0b5h,007h,06fh,058h,00dh,0deh,0a8h,013h,0abh,058h,01dh,0deh,048h	; 3552  F....oX.....X..H
	defb 01bh,0fdh,024h,00fh,076h,0ach,01bh,0dah,054h,00eh,074h,028h,014h,0b8h,064h,01bh	; 3562  ..$.v...T.t(..d.
	defb 0d4h,0e8h,01dh,022h,0e0h,01eh,055h,0c4h,00fh,0abh,00ch,002h,07ch,014h,005h,083h	; 3572  ..."..U.....|...
	defb 04ch,00fh,07dh,0e4h	; 3582

; ----------------------------------------------------------------------
; DATOS color_3586: Un solo color para todo el dibujo
;   0x3586..0x3587  (1 bytes)
DATA_color_3586:
	defb 051h	; 3586

; ----------------------------------------------------------------------
; DATOS dibujo_3587: el decorado, 13: 16 por 8 puntos
;   0x3587..0x359b  (20 bytes)
DATA_dibujo_3587:
	defb 044h,088h,09bh,0b5h,000h,000h,0c5h,011h,0b6h,0bah,0edh,057h,0ffh,03bh,0ffh,0aeh	; 3587  D..........W.;..
	defb 0f3h,005h,0c6h,0c9h	; 3597

; ----------------------------------------------------------------------
; DATOS color_359B: Un solo color para todo el dibujo
;   0x359b..0x359c  (1 bytes)
DATA_color_359B:
	defb 051h	; 359b

; ----------------------------------------------------------------------
; DATOS dibujo_359C: el decorado, 14: 24 por 16 puntos
;   0x359c..0x35d0  (52 bytes)
DATA_dibujo_359C:
	defb 046h,090h,0d0h,0b5h,048h,04ch,02dh,0b7h,0bfh,0feh,06eh,0edh,0bfh,047h,0ffh,0f7h	; 359c  F...HL-...n..G..
	defb 0afh,0efh,07dh,056h,0f7h,0bfh,02dh,053h,0fbh,046h,0e5h,0efh,04bh,05bh,0feh,095h	; 35ac  ..}V..-S.F..K[..
	defb 0feh,0a5h,048h,0d4h,042h,041h,028h,000h,020h,010h,000h,040h,004h,010h,034h,0d0h	; 35bc  ..H.BA(. ..@..4.
	defb 0adh,009h,021h,002h	; 35cc

; ----------------------------------------------------------------------
; DATOS color_35D0: Un solo color para todo el dibujo
;   0x35d0..0x35d1  (1 bytes)
DATA_color_35D0:
	defb 0a1h	; 35d0

; ----------------------------------------------------------------------
; DATOS dibujo_35D1: el decorado, 15: 24 por 40 puntos
;   0x35d1..0x364d  (124 bytes)
DATA_dibujo_35D1:
	defb 046h,0a8h,04dh,0b6h,002h,0f6h,0e9h,003h,09ch,0cbh,045h,02dh,0a9h,087h,0f9h,0d2h	; 35d1  F.M.......E-....
	defb 005h,0bbh,04bh,007h,0f7h,089h,022h,0ddh,08bh,087h,08fh,055h,045h,0dbh,082h,087h	; 35e1  ..K..."....UE...
	defb 07eh,088h,005h,0dbh,029h,006h,0ech,013h,083h,090h,0e5h,000h,0efh,08bh,003h,010h	; 35f1  ~...)...........
	defb 056h,005h,0efh,0eah,00dh,015h,057h,01bh,0beh,0b3h,01eh,0d7h,096h,095h,0fdh,053h	; 3601  V.....W........S
	defb 00bh,088h,0b3h,09fh,03dh,055h,016h,0feh,02ah,01fh,0b4h,025h,014h,0e8h,0abh,00eh	; 3611  ....=U..*..%....
	defb 055h,066h,003h,0fbh,0cdh,01ch,004h,017h,03fh,0f9h,0aeh,035h,092h,0dfh,02fh,065h	; 3621  Uf......?..5../e
	defb 04dh,03dh,0dah,0abh,056h,08dh,0deh,06fh,0d4h,0ceh,07ch,079h,055h,029h,0b2h,0abh	; 3631  M=..V..o..|yU)..
	defb 076h,0c1h,095h,03dh,027h,0aeh,09fh,07bh,059h,040h,084h,093h	; 3641  v..='..{Y@..

; ----------------------------------------------------------------------
; DATOS color_364D: Un solo color para todo el dibujo
;   0x364d..0x364e  (1 bytes)
DATA_color_364D:
	defb 051h	; 364d

; ----------------------------------------------------------------------
; DATOS dibujo_364E: el decorado, 16: 24 por 16 puntos
;   0x364e..0x3682  (52 bytes)
DATA_dibujo_364E:
	defb 046h,090h,082h,0b6h,010h,000h,045h,0adh,0a8h,083h,077h,0d5h,017h,0e8h,08ah,00bh	; 364e  F.....E...w.....
	defb 0b7h,074h,005h,068h,088h,02fh,0d0h,010h,05bh,0a4h,0a0h,0afh,040h,040h,0d7h,082h	; 365e  .t.h./..[...@@..
	defb 085h,0bfh,015h,000h,07bh,03ah,018h,0afh,054h,00dh,0ddh,0e8h,05bh,07fh,050h,037h	; 366e  ....{:..T...[.P7
	defb 0afh,0a0h,082h,052h	; 367e

; ----------------------------------------------------------------------
; DATOS color_3682: Un solo color para todo el dibujo
;   0x3682..0x3683  (1 bytes)
DATA_color_3682:
	defb 0a1h	; 3682

; ----------------------------------------------------------------------
; DATOS dibujo_3683: el decorado, 17: 56 por 16 puntos
;   0x3683..0x36f7  (116 bytes)
DATA_dibujo_3683:
	defb 04eh,090h,0f7h,036h,000h,000h,000h,000h,000h,000h,000h,06eh,00fh,0ffh,0ffh,0ffh	; 3683  N..6.......n....
	defb 0ffh,0feh,0dbh,012h,0bah,0abh,0aah,0aeh,0a7h,0f4h,020h,070h,007h,000h,01ch,00dh	; 3693  .......... p....
	defb 07ah,054h,0eah,0f6h,0aah,0bah,09ah,0d0h,0a9h,0d5h,099h,055h,075h,034h,0e5h,003h	; 36a3  zT.........Uu4..
	defb 081h,098h,000h,0e0h,068h,052h,0a7h,054h,0f5h,055h,0d4h,0d0h,0a5h,04eh,0aah,00ah	; 36b3  ....hR.T.U...N..
	defb 0abh,0a9h,0a2h,048h,01ch,001h,0c0h,007h,003h,04dh,0b5h,03ah,0abh,0aah,0aeh,0a6h	; 36c3  ...H.....M.:....
	defb 093h,02ah,075h,057h,055h,05dh,04dh,028h,040h,0e0h,00eh,000h,038h,01ah,010h,095h	; 36d3  .*uWU]M(@...8...
	defb 0d5h,05dh,055h,075h,034h,040h,0c0h,080h,038h,000h,0e0h,068h,085h,07fh,0ffh,0ffh	; 36e3  .]Uu4@..8..h....
	defb 0ffh,0ffh,0f0h,05ah	; 36f3

; ----------------------------------------------------------------------
; DATOS colores_36F7: Los colores de el decorado, 17, uno por caracter
;   0x36f7..0x3705  (14 bytes)
DATA_colores_36F7:
	defb 051h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,051h	; 36f7  Q............Q

; ----------------------------------------------------------------------
; DATOS dibujo_3705: el decorado, 18: 24 por 16 puntos
;   0x3705..0x3739  (52 bytes)
DATA_dibujo_3705:
	defb 046h,090h,039h,037h,088h,040h,045h,07dh,0b6h,083h,077h,0edh,017h,0fah,0bah,00bh	; 3705  F.97.@E}..w.....
	defb 0ceh,074h,005h,0ffh,0a8h,02fh,03bh,0d0h,05bh,0feh,0a0h,0afh,0efh,040h,0d7h,07eh	; 3715  .t.../;.[....@.~
	defb 085h,0bfh,095h,000h,07bh,04ah,018h,0afh,004h,00dh,0ddh,008h,05bh,07fh,010h,037h	; 3725  ....{J......[..7
	defb 0afh,020h,082h,052h	; 3735

; ----------------------------------------------------------------------
; DATOS colores_3739: Los colores de el decorado, 18, uno por caracter
;   0x3739..0x373f  (6 bytes)
DATA_colores_3739:
	defb 051h,051h,0a1h,051h,0a1h,0a1h	; 3739

; ----------------------------------------------------------------------
; DATOS dibujo_373F: el decorado, 19: 32 por 8 puntos, con su mascara
;   0x373f..0x3783  (68 bytes)
DATA_dibujo_373F:
	defb 048h,008h,083h,037h,00fh,00fh,02dh,04bh,00fh,02dh,04bh,00fh,02dh,0a5h,096h,0a5h	; 373f  H..7..-K.-K.-...
	defb 0a5h,096h,0a5h,0a5h,05ah,05ah,03ch,05ah,05ah,03ch,05ah,05ah,078h,0f0h,0d2h,0b4h	; 374f  ....ZZ<ZZ<ZZx...
	defb 0f0h,0d2h,0b4h,0f0h,00fh,00fh,00fh,04bh,00fh,00fh,04bh,00fh,008h,000h,025h,0c2h	; 375f  .......K..K...%.
	defb 000h,025h,0c2h,000h,008h,000h,016h,0c2h,000h,016h,0c2h,000h,008h,000h,025h,0c2h	; 376f  .%............%.
	defb 000h,025h,0c2h,000h	; 377f

; ----------------------------------------------------------------------
; DATOS colores_3783: Los colores de el decorado, 19, uno por caracter
;   0x3783..0x3787  (4 bytes)
DATA_colores_3783:
	defb 0e1h,0e1h,0f1h,0f1h	; 3783

; ----------------------------------------------------------------------
; DATOS dibujo_3787: el decorado, 20: 16 por 16 puntos
;   0x3787..0x37ab  (36 bytes)
DATA_dibujo_3787:
	defb 044h,090h,0abh,0b7h,075h,0d8h,0ffh,0ach,0cdh,092h,09fh,024h,0f3h,0ceh,0beh,09ah	; 3787  D...u......$....
	defb 0efh,034h,0fah,068h,0a4h,0e2h,049h,056h,013h,02ah,026h,094h,04bh,02ah,09eh,086h	; 3797  .4.h..IV.*&.K*..
	defb 033h,054h,066h,0c8h	; 37a7

; ----------------------------------------------------------------------
; DATOS color_37AB: Un solo color para todo el dibujo
;   0x37ab..0x37ac  (1 bytes)
DATA_color_37AB:
	defb 051h	; 37ab

; ----------------------------------------------------------------------
; DATOS dibujo_37AC: el decorado, 21: 16 por 16 puntos
;   0x37ac..0x37d0  (36 bytes)
DATA_dibujo_37AC:
	defb 044h,090h,0d0h,0b7h,000h,001h,044h,047h,000h,00fh,011h,01ch,000h,037h,044h,01fh	; 37ac  D.....DG.....7D.
	defb 000h,0e9h,011h,0ffh,003h,0b7h,047h,0ffh,00bh,0bdh,017h,05ah,022h,014h,040h,000h	; 37bc  ......G....Z".@.
	defb 0e1h,012h,0b4h,0c5h	; 37cc

; ----------------------------------------------------------------------
; DATOS color_37D0: Un solo color para todo el dibujo
;   0x37d0..0x37d1  (1 bytes)
DATA_color_37D0:
	defb 051h	; 37d0

; ----------------------------------------------------------------------
; DATOS dibujo_37D1: el decorado, 22: 24 por 16 puntos
;   0x37d1..0x3805  (52 bytes)
DATA_dibujo_37D1:
	defb 046h,090h,005h,0b8h,001h,0feh,045h,021h,0d5h,0b3h,083h,06fh,059h,022h,0f6h,0b3h	; 37d1  F.....E!...oY"..
	defb 083h,0a3h,09bh,002h,0f5h,0c9h,081h,06fh,04bh,003h,0f3h,089h,042h,0e6h,092h,0a2h	; 37e1  .......oK...B...
	defb 0bdh,029h,043h,01eh,00ah,003h,044h,019h,001h,0aah,073h,0c0h,07dh,085h,021h,082h	; 37f1  .)C...D...s.}.!.
	defb 073h,003h,07dh,099h	; 3801

; ----------------------------------------------------------------------
; DATOS color_3805: Un solo color para todo el dibujo
;   0x3805..0x3806  (1 bytes)
DATA_color_3805:
	defb 051h	; 3805

; ----------------------------------------------------------------------
; DATOS dibujo_3806: el decorado, 23: 32 por 40 puntos
;   0x3806..0x38aa  (164 bytes)
DATA_dibujo_3806:
	defb 048h,0a8h,0aah,038h,000h,000h,000h,000h,007h,0ffh,0ffh,0e0h,09ch,000h,000h,039h	; 3806  H..8...........9
	defb 032h,0a9h,02ah,08ch,065h,054h,095h,0e6h,04ah,0a9h,02fh,0d2h,045h,054h,097h,0eah	; 3816  2.*.eT..J./.ET..
	defb 04ah,0a9h,02fh,0f2h,045h,054h,09fh,0eah,042h,0a9h,02fh,0f2h,045h,054h,09fh,0fah	; 3826  J./.ET..B./.ET..
	defb 042h,0a9h,02fh,0f2h,041h,054h,09fh,0eah,042h,0a9h,03fh,0f2h,041h,054h,09fh,0eah	; 3836  B./.AT..B.?.AT..
	defb 040h,080h,001h,0d2h,040h,03fh,0fch,0aah,040h,060h,006h,052h,040h,0c0h,0abh,002h	; 3846  @...@?..@`.R@...
	defb 054h,085h,055h,052h,04ah,08ah,0b9h,02ah,040h,0c5h,053h,002h,054h,060h,006h,002h	; 3856  T.URJ..*@.S.T`..
	defb 04ah,03fh,07ch,002h,055h,000h,001h,002h,04ah,0a8h,0aeh,082h,055h,055h,015h,042h	; 3866  J?|.U...J...UU.B
	defb 04ah,0a8h,0afh,0a2h,055h,0f5h,01fh,042h,04ah,0e8h,0afh,0a2h,057h,0d5h,01fh,0d2h	; 3876  J...U..BJ...W...
	defb 04bh,0e8h,0afh,0a2h,055h,0f5h,01fh,052h,06bh,0f8h,0bfh,0a6h,025h,0d5h,01fh,044h	; 3886  K...U..Rk...%..D
	defb 0b2h,0a8h,0bah,08ch,019h,055h,015h,018h,04eh,000h,000h,072h,0a3h,0ffh,0ffh,0c1h	; 3896  .....U..N..r....
	defb 050h,000h,000h,00bh	; 38a6

; ----------------------------------------------------------------------
; DATOS colores_38AA: Los colores de el decorado, 23, uno por caracter
;   0x38aa..0x38be  (20 bytes)
DATA_colores_38AA:
	defb 051h,051h,0f1h,0f1h,051h,051h,0f1h,0f1h,0e1h,0a1h,0b1h,0f1h,0e1h,0e1h,071h,071h	; 38aa  QQ..QQ........qq
	defb 0e1h,0e1h,071h,071h	; 38ba

; ----------------------------------------------------------------------
; DATOS dibujo_38BE: el decorado, 24: 16 por 16 puntos
;   0x38be..0x38e2  (36 bytes)
DATA_dibujo_38BE:
	defb 044h,090h,0e2h,038h,030h,00ch,063h,0feh,06ah,0feh,065h,056h,032h,0ach,000h,000h	; 38be  D..80.c.j.eV2...
	defb 00bh,0f0h,000h,000h,084h,0e2h,045h,065h,024h,0e0h,005h,060h,042h,0c0h,0aah,055h	; 38ce  ......Ee$..`B..U
	defb 011h,088h,000h,000h	; 38de

; ----------------------------------------------------------------------
; DATOS colores_38E2: Los colores de el decorado, 24, uno por caracter
;   0x38e2..0x38e6  (4 bytes)
DATA_colores_38E2:
	defb 051h,071h,0a1h,0a1h	; 38e2

; ----------------------------------------------------------------------
; DATOS dibujo_38E6: el decorado, 25: 32 por 16 puntos
;   0x38e6..0x392a  (68 bytes)
DATA_dibujo_38E6:
	defb 048h,090h,02ah,039h,000h,000h,000h,000h,002h,000h,000h,040h,00dh,000h,080h,0b0h	; 38e6  H.*9.......@....
	defb 016h,008h,0c8h,068h,00fh,039h,0c4h,0f0h,01ah,071h,0eeh,058h,02eh,073h,0ech,074h	; 38f6  ...h.9...q.X.s.t
	defb 01ch,0fbh,0deh,078h,028h,0ffh,0fch,014h,014h,07eh,0fdh,028h,010h,0e8h,05bh,008h	; 3906  ...x(....~.(..[.
	defb 028h,0f2h,09fh,014h,008h,075h,04fh,010h,004h,0e2h,02fh,020h,002h,071h,05eh,040h	; 3916  (....uO.../ .q^@
	defb 000h,038h,0ach,000h	; 3926

; ----------------------------------------------------------------------
; DATOS colores_392A: Los colores de el decorado, 25, uno por caracter
;   0x392a..0x3932  (8 bytes)
DATA_colores_392A:
	defb 0a1h,081h,081h,0a1h,0a1h,081h,081h,0a1h	; 392a  ........

; ----------------------------------------------------------------------
; DATOS dibujo_3932: el decorado, 26: 32 por 32 puntos
;   0x3932..0x39b6  (132 bytes)
DATA_dibujo_3932:
	defb 048h,0a0h,0b6h,0b9h,000h,000h,000h,000h,0a0h,06ah,000h,003h,07ah,0ddh,060h,00dh	; 3932  H........j..z.`.
	defb 0f7h,0f6h,0d8h,01fh,0ffh,0ffh,074h,03fh,0bbh,0f9h,0beh,03fh,0f7h,0bdh,074h,017h	; 3942  ......t?...?..t.
	defb 0ffh,05eh,0feh,03dh,0ffh,0bbh,0ech,02ah,05dh,0ffh,0b6h,014h,0a9h,075h,044h,012h	; 3952  .^.=...*]....uD.
	defb 010h,0aah,084h,008h,000h,040h,008h,005h,0b5h,009h,0a0h,002h,042h,0d2h,000h,000h	; 3962  .....@......B...
	defb 000h,000h,000h,000h,000h,000h,000h,000h,080h,000h,087h,0cah,0d0h,007h,0ddh,0b7h	; 3972  ................
	defb 068h,01dh,0bfh,0feh,0f0h,03fh,0f7h,07fh,0b0h,06fh,0efh,0dfh,078h,07bh,0ffh,0fdh	; 3982  h....?...o..x{..
	defb 0d0h,071h,0fbh,0f7h,068h,02bh,0d6h,0efh,090h,046h,0a9h,045h,028h,061h,042h,082h	; 3992  .q..h+...F.E(aB.
	defb 010h,032h,008h,000h,018h,008h,000h,000h,030h,012h,0c2h,002h,0c0h,001h,034h,0c5h	; 39a2  .2......0.....4.
	defb 000h,000h,000h,030h	; 39b2

; ----------------------------------------------------------------------
; DATOS color_39B6: Un solo color para todo el dibujo
;   0x39b6..0x39b7  (1 bytes)
DATA_color_39B6:
	defb 0a1h	; 39b6

; ----------------------------------------------------------------------
; DATOS dibujo_39B7: el decorado, 27: 32 por 32 puntos
;   0x39b7..0x3a3b  (132 bytes)
DATA_dibujo_39B7:
	defb 048h,0a0h,03bh,0bah,000h,000h,000h,000h,050h,000h,00dh,0b4h,0fch,000h,05fh,07bh	; 39b7  H.;.....P....._{
	defb 07bh,001h,03bh,0bfh,0deh,082h,0d7h,0edh,0ffh,0c1h,0ffh,0bfh,0f7h,0c3h,06fh,05fh	; 39c7  {.;...........o_
	defb 0feh,0a3h,0ffh,0b7h,0f7h,041h,0fbh,0ffh,0aah,042h,06eh,0adh,044h,021h,014h,052h	; 39d7  .....A...Bn.D!.R
	defb 008h,040h,082h,0a0h,001h,080h,068h,000h,056h,000h,015h,0adh,088h,000h,000h,050h	; 39e7  .@....h.V......P
	defb 000h,000h,000h,000h,000h,000h,000h,000h,0a3h,020h,000h,00ah,0f7h,0d8h,000h,075h	; 39f7  ......... .....u
	defb 0ddh,0b5h,002h,0dbh,0f7h,0deh,081h,0f1h,0aah,0ffh,003h,0fbh,0ffh,0dbh,086h,0dfh	; 3a07  ................
	defb 0fdh,077h,007h,0ffh,0bfh,0fah,082h,0f5h,05ah,0ddh,005h,05ah,0a5h,028h,086h,0a1h	; 3a17  .w......Z..Z.(..
	defb 010h,094h,082h,00ah,002h,001h,001h,004h,055h,042h,002h,080h,0a8h,0ach,000h,06bh	; 3a27  ........UB.....k
	defb 000h,000h,000h,004h	; 3a37

; ----------------------------------------------------------------------
; DATOS color_3A3B: Un solo color para todo el dibujo
;   0x3a3b..0x3a3c  (1 bytes)
DATA_color_3A3B:
	defb 0a1h	; 3a3b

; ----------------------------------------------------------------------
; DATOS dibujo_3A3C: el decorado, 28: 32 por 32 puntos
;   0x3a3c..0x3ac0  (132 bytes)
DATA_dibujo_3A3C:
	defb 048h,0a0h,0c0h,0bah,000h,000h,000h,000h,000h,000h,000h,000h,010h,000h,000h,000h	; 3a3c  H...............
	defb 0a7h,000h,000h,000h,00eh,080h,000h,000h,003h,0c0h,001h,010h,005h,081h,002h,082h	; 3a4c  ................
	defb 003h,020h,000h,000h,00dh,081h,000h,008h,006h,0c2h,020h,000h,009h,080h,000h,000h	; 3a5c  . ........ .....
	defb 023h,0c0h,084h,004h,046h,080h,040h,0a0h,035h,010h,00ah,05ah,04ah,020h,000h,020h	; 3a6c  #...F.@.5..ZJ . 
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00ah,000h,000h	; 3a7c  ................
	defb 000h,02dh,080h,000h,001h,017h,040h,000h,010h,083h,080h,000h,000h,005h,0c1h,000h	; 3a8c  .-....@.........
	defb 000h,023h,0a4h,004h,002h,003h,0c2h,010h,040h,025h,080h,000h,089h,01fh,0a4h,000h	; 3a9c  .#......@%......
	defb 000h,06dh,0c1h,000h,0d3h,0beh,080h,0a2h,07eh,0f5h,000h,049h,008h,048h,000h,002h	; 3aac  .m......~..I.H..
	defb 000h,000h,000h,000h	; 3abc

; ----------------------------------------------------------------------
; DATOS color_3AC0: Un solo color para todo el dibujo
;   0x3ac0..0x3ac1  (1 bytes)
DATA_color_3AC0:
	defb 0a1h	; 3ac0

; ----------------------------------------------------------------------
; DATOS dibujo_3AC1: el decorado, 29: 8 por 32 puntos
;   0x3ac1..0x3ae5  (36 bytes)
DATA_dibujo_3AC1:
	defb 042h,0a0h,0e5h,0bah,000h,015h,00fh,01eh,02fh,01bh,03fh,014h,02ah,015h,01ah,008h	; 3ac1  B......./.?.*...
	defb 005h,002h,008h,004h,000h,009h,00bh,015h,01fh,01eh,017h,01bh,00dh,012h,029h,010h	; 3ad1  ..............).
	defb 01ah,00dh,002h,014h	; 3ae1

; ----------------------------------------------------------------------
; DATOS color_3AE5: Un solo color para todo el dibujo
;   0x3ae5..0x3ae6  (1 bytes)
DATA_color_3AE5:
	defb 0a1h	; 3ae5

; ----------------------------------------------------------------------
; DATOS dibujo_3AE6: el decorado, 30: 8 por 16 puntos
;   0x3ae6..0x3afa  (20 bytes)
DATA_dibujo_3AE6:
	defb 042h,090h,0fah,0bah,000h,000h,080h,0a0h,0d0h,0e0h,054h,0f8h,0b4h,07ah,0dch,06ah	; 3ae6  B.........T..z.j
	defb 012h,001h,094h,04bh	; 3af6

; ----------------------------------------------------------------------
; DATOS color_3AFA: Un solo color para todo el dibujo
;   0x3afa..0x3afb  (1 bytes)
DATA_color_3AFA:
	defb 051h	; 3afa

; ----------------------------------------------------------------------
; DATOS dibujo_3AFB: el decorado, 31: 24 por 32 puntos
;   0x3afb..0x3b5f  (100 bytes)
DATA_dibujo_3AFB:
	defb 046h,0a0h,05fh,0bbh,000h,000h,000h,000h,000h,000h,000h,000h,000h,008h,008h,000h	; 3afb  F._.............
	defb 054h,000h,001h,008h,000h,042h,021h,02ch,000h,000h,05eh,008h,002h,0a1h,002h,005h	; 3b0b  T....B!,..^.....
	defb 04ah,091h,082h,091h,045h,00bh,020h,0cah,057h,060h,0a7h,025h,040h,042h,082h,0c0h	; 3b1b  J...E. .W`.%@B..
	defb 029h,007h,040h,044h,002h,040h,060h,006h,0c0h,020h,002h,0c0h,060h,004h,0c0h,040h	; 3b2b  ).@D.@`.. ..`..@
	defb 082h,040h,020h,025h,040h,040h,086h,0c0h,021h,002h,0c0h,040h,005h,03eh,0a4h,082h	; 3b3b  .@ %@@..!..@.>..
	defb 081h,041h,089h,03eh,092h,014h,0efh,031h,04ah,010h,067h,007h,0dfh,092h,00bh,07fh	; 3b4b  .A.>...1J.g.....
	defb 065h,000h,0d2h,082h	; 3b5b

; ----------------------------------------------------------------------
; DATOS color_3B5F: Un solo color para todo el dibujo
;   0x3b5f..0x3b60  (1 bytes)
DATA_color_3B5F:
	defb 0a1h	; 3b5f

; ----------------------------------------------------------------------
; DATOS dibujo_3B60: el decorado, 32: 16 por 32 puntos
;   0x3b60..0x3ba4  (68 bytes)
DATA_dibujo_3B60:
	defb 044h,0a0h,0a4h,0bbh,034h,075h,060h,0abh,041h,076h,050h,0beh,021h,06dh,0d2h,03eh	; 3b60  D...4u`.AvP.!m.>
	defb 061h,07eh,020h,0b5h,011h,06eh,048h,0bch,031h,07ah,0c0h,0b4h,042h,05ah,040h,0beh	; 3b70  a~ ..nH.1z..BZ@.
	defb 020h,05ch,040h,0aeh,049h,05eh,040h,0bdh,080h,07eh,040h,036h,044h,062h,042h,0b6h	; 3b80   \@.I^@..~@6DbB.
	defb 0a1h,07eh,042h,03dh,061h,06ah,050h,0fdh,0a1h,076h,022h,0beh,041h,07ch,062h,0f6h	; 3b90  .~B=ajP..v".A|b.
	defb 03dh,06dh,082h,012h	; 3ba0

; ----------------------------------------------------------------------
; DATOS color_3BA4: Un solo color para todo el dibujo
;   0x3ba4..0x3ba5  (1 bytes)
DATA_color_3BA4:
	defb 071h	; 3ba4

; ----------------------------------------------------------------------
; DATOS dibujo_3BA5: el decorado, 33: 32 por 32 puntos
;   0x3ba5..0x3c29  (132 bytes)
DATA_dibujo_3BA5:
	defb 048h,0a0h,029h,03ch,000h,000h,000h,000h,00fh,0ffh,0ffh,0e0h,010h,000h,000h,018h	; 3ba5  H.)<............
	defb 020h,045h,015h,044h,042h,0aah,0afh,0a2h,045h,015h,07fh,052h,032h,0aah,0a7h,0cch	; 3bb5   E.DB...E..R2...
	defb 06ch,051h,05bh,036h,05bh,02eh,0dch,0dah,036h,0ddh,06eh,06ch,04dh,0b8h,097h,032h	; 3bc5  lQ[6[...6.nlM..2
	defb 043h,077h,073h,08ah,048h,0e7h,0c9h,0d2h,045h,0c3h,0f2h,0eah,02bh,094h,0fch,064h	; 3bd5  Cws.H...E...+..d
	defb 023h,02ah,03fh,014h,024h,0e5h,04fh,0c4h,00fh,0c2h,0a3h,0f0h,03fh,028h,054h,0fch	; 3be5  #*?.$.O.....?(T.
	defb 07ch,055h,02ah,03eh,072h,0a2h,0c5h,04eh,045h,045h,072h,0a2h,06ah,00ah,0e8h,056h	; 3bf5  |U*>r..NEEr.j..V
	defb 001h,015h,074h,080h,0b0h,0aah,0fdh,015h,0e8h,095h,0f5h,03bh,090h,04ah,0dah,076h	; 3c05  ..t........;.J.v
	defb 028h,025h,074h,0a1h,090h,010h,0c8h,012h,020h,00ch,030h,029h,0c0h,003h,0c0h,010h	; 3c15  (%t..... .0)....
	defb 000h,000h,000h,005h	; 3c25

; ----------------------------------------------------------------------
; DATOS colores_3C29: Los colores de el decorado, 33, uno por caracter
;   0x3c29..0x3c39  (16 bytes)
DATA_colores_3C29:
	defb 0e1h,0e1h,0f1h,0f1h,0e1h,0e1h,0f1h,0f1h,0e1h,0e1h,0f1h,0f1h,0a1h,0e1h,0f1h,0a1h	; 3c29  ................

; ----------------------------------------------------------------------
; DATOS dibujo_3C39: el decorado, 34: 32 por 32 puntos
;   0x3c39..0x3cbd  (132 bytes)
DATA_dibujo_3C39:
	defb 048h,0a0h,0bdh,0bch,000h,000h,000h,000h,040h,000h,040h,000h,0b4h,002h,0a8h,003h	; 3c39  H.......@.@.....
	defb 0dah,001h,01ch,00eh,07fh,007h,0bch,01fh,0f6h,08dh,0eah,01fh,0efh,006h,0b0h,037h	; 3c49  ...............7
	defb 0bah,085h,044h,03dh,0ddh,088h,092h,057h,069h,008h,00ch,02ah,081h,005h,018h,025h	; 3c59  ..D=...Wi..*...%
	defb 002h,002h,0a0h,010h,004h,000h,000h,020h,0a8h,000h,000h,015h,040h,000h,000h,002h	; 3c69  ....... ....@...
	defb 000h,000h,000h,000h,000h,004h,000h,000h,0c0h,02eh,080h,01dh,0b0h,07dh,0c0h,07fh	; 3c79  .............}..
	defb 078h,037h,0e0h,0cfh,0dch,0ebh,0f0h,0e7h,0fah,0fdh,0f1h,0ffh,07ch,06ah,0b3h,0b3h	; 3c89  x7..........|j..
	defb 0b4h,091h,041h,06fh,0ach,044h,092h,055h,056h,022h,032h,0aah,0a4h,040h,042h,044h	; 3c99  ..Ao.D.UV"2..@BD
	defb 048h,032h,0a1h,00ah,014h,00dh,000h,080h,030h,000h,000h,06ch,0c0h,000h,000h,013h	; 3ca9  H2......0..l....
	defb 000h,000h,000h,000h	; 3cb9

; ----------------------------------------------------------------------
; DATOS color_3CBD: Un solo color para todo el dibujo
;   0x3cbd..0x3cbe  (1 bytes)
DATA_color_3CBD:
	defb 0a1h	; 3cbd

; ----------------------------------------------------------------------
; DATOS dibujo_3CBE: el decorado, 35: 32 por 8 puntos, con su mascara
;   0x3cbe..0x3d02  (68 bytes)
DATA_dibujo_3CBE:
	defb 048h,008h,002h,0bdh,000h,025h,04bh,0a5h,012h,04bh,096h,008h,000h,04bh,0b4h,04ah	; 3cbe  H....%K..K...K.J
	defb 001h,0b4h,04bh,084h,001h,087h,05ah,00ch,000h,02dh,087h,04ah,012h,03ch,02dh,000h	; 3cce  ..K...Z..-.J.<-.
	defb 000h,012h,03ch,02dh,012h,0c3h,0c2h,000h,000h,001h,0c3h,0e1h,001h,0b4h,04ah,000h	; 3cde  ..<-..........J.
	defb 000h,001h,0b4h,04ah,000h,05ah,084h,000h,000h,000h,069h,084h,000h,007h,008h,000h	; 3cee  ...J.Z....i.....
	defb 000h,000h,007h,008h	; 3cfe

; ----------------------------------------------------------------------
; DATOS color_3D02: Un solo color para todo el dibujo
;   0x3d02..0x3d03  (1 bytes)
DATA_color_3D02:
	defb 051h	; 3d02

; ----------------------------------------------------------------------
; DATOS dibujo_3D03: el decorado, 36: 32 por 32 puntos
;   0x3d03..0x3d87  (132 bytes)
DATA_dibujo_3D03:
	defb 048h,0a0h,087h,0bdh,000h,003h,070h,000h,0a3h,045h,0d8h,0b0h,04eh,0a0h,0c1h,05dh	; 3d03  H.....p..E..N..]
	defb 09ch,04fh,03ch,08eh,01bh,0b7h,0fbh,076h,09fh,05ch,00eh,0beh,08eh,0e3h,0f1h,0dch	; 3d13  .O<....v.\......
	defb 042h,09fh,0beh,051h,081h,077h,03bh,0a0h,040h,0e7h,039h,0c0h,020h,0e7h,039h,0c1h	; 3d23  B..Q.w;.@.9. .9.
	defb 000h,077h,03bh,080h,000h,01fh,07eh,000h,050h,023h,0f1h,002h,081h,07ch,00fh,0a0h	; 3d33  .w;...~.P#...|..
	defb 006h,09bh,0b6h,058h,00bh,067h,039h,0ach,087h,0d8h,006h,0f8h,04bh,0f7h,0bbh,0f4h	; 3d43  ...X.g9.....K...
	defb 087h,0ffh,05fh,0f8h,00bh,07fh,0bfh,0b4h,084h,0bfh,05fh,048h,003h,07fh,0bfh,0b0h	; 3d53  .._......._H....
	defb 040h,0bdh,02fh,042h,0a3h,000h,0c0h,035h,041h,0afh,0fdh,060h,001h,0d4h,0cah,0e0h	; 3d63  @./B...5A..`....
	defb 000h,0a9h,0e5h,040h,000h,0d3h,0b2h,0c0h,054h,077h,07bh,080h,088h,02bh,0b5h,00ah	; 3d73  ...@....Tw{..+..
	defb 000h,017h,03ah,000h	; 3d83

; ----------------------------------------------------------------------
; DATOS color_3D87: Un solo color para todo el dibujo
;   0x3d87..0x3d88  (1 bytes)
DATA_color_3D87:
	defb 051h	; 3d87

; ----------------------------------------------------------------------
; DATOS dibujo_3D88: el decorado, 37: 32 por 32 puntos
;   0x3d88..0x3e0c  (132 bytes)
DATA_dibujo_3D88:
	defb 048h,0a0h,00ch,0beh,000h,060h,0c1h,080h,040h,0bdh,02fh,040h,0a0h,0fah,0ddh,0c5h	; 3d88  H....`..@./@....
	defb 0d0h,071h,0b3h,082h,061h,038h,0e7h,021h,0c2h,09dh,0f6h,052h,0a2h,0cch,0bch,0d1h	; 3d98  .q..a8.!...R....
	defb 002h,0eeh,0edh,0d0h,082h,0a6h,0d9h,050h,002h,076h,0fbh,090h,002h,057h,05ah,090h	; 3da8  .......P.v...WZ.
	defb 012h,032h,0f3h,010h,0aah,05bh,0b6h,091h,002h,029h,065h,012h,001h,014h,08ah,020h	; 3db8  .2...[...)e.... 
	defb 001h,00ah,014h,020h,000h,084h,008h,040h,0d0h,068h,005h,081h,068h,0ddh,00eh,0c2h	; 3dc8  ... ...@.h..h...
	defb 0c0h,058h,086h,087h,000h,085h,008h,041h,081h,07ah,057h,0a2h,003h,02eh,09dh,031h	; 3dd8  .X.....A.zW....1
	defb 0a2h,016h,01ah,010h,002h,08ah,014h,051h,001h,054h,00ah,0a0h,000h,0bch,08fh,040h	; 3de8  .......Q.T.....@
	defb 001h,048h,004h,0a0h,000h,0b1h,003h,040h,0a5h,064h,089h,0a4h,048h,08ah,014h,051h	; 3df8  .H.....@.d..H..Q
	defb 000h,032h,013h,000h	; 3e08

; ----------------------------------------------------------------------
; DATOS color_3E0C: Un solo color para todo el dibujo
;   0x3e0c..0x3e0d  (1 bytes)
DATA_color_3E0C:
	defb 051h	; 3e0c

; ----------------------------------------------------------------------
; DATOS dibujo_3E0D: el decorado, 38: 8 por 16 puntos
;   0x3e0d..0x3e21  (20 bytes)
DATA_dibujo_3E0D:
	defb 042h,090h,021h,0beh,000h,0bch,077h,0afh,0f6h,07dh,0efh,0fbh,0ffh,0aah,045h,002h	; 3e0d  B.!...w..}....E.
	defb 004h,008h,050h,021h	; 3e1d

; ----------------------------------------------------------------------
; DATOS color_3E21: Un solo color para todo el dibujo
;   0x3e21..0x3e22  (1 bytes)
DATA_color_3E21:
	defb 0a1h	; 3e21

; ----------------------------------------------------------------------
; DATOS dibujo_3E22: el decorado, 39: 16 por 16 puntos
;   0x3e22..0x3e46  (36 bytes)
DATA_dibujo_3E22:
	defb 044h,090h,046h,0beh,000h,000h,044h,044h,000h,000h,011h,011h,000h,000h,044h,044h	; 3e22  D.F...DD......DD
	defb 000h,000h,011h,011h,000h,000h,044h,044h,000h,000h,011h,011h,000h,000h,044h,044h	; 3e32  ......DD......DD
	defb 000h,000h,011h,011h	; 3e42

; ----------------------------------------------------------------------
; DATOS color_3E46: Un solo color para todo el dibujo
;   0x3e46..0x3e47  (1 bytes)
DATA_color_3E46:
	defb 051h	; 3e46

; ----------------------------------------------------------------------
; DATOS dibujo_3E47: el decorado, 40: 16 por 16 puntos
;   0x3e47..0x3e6b  (36 bytes)
DATA_dibujo_3E47:
	defb 044h,090h,06bh,0beh,0fbh,030h,0d6h,066h,0a9h,0cdh,043h,09fh,0e7h,036h,0aeh,05ah	; 3e47  D.k..0.f..C..6.Z
	defb 054h,0e7h,0f9h,0cah,0d3h,01fh,066h,076h,0cch,02bh,09ah,086h,03dh,00ah,068h,094h	; 3e57  T.....fv.+..=.h.
	defb 095h,049h,048h,0b2h	; 3e67

; ----------------------------------------------------------------------
; DATOS color_3E6B: Un solo color para todo el dibujo
;   0x3e6b..0x3e6c  (1 bytes)
DATA_color_3E6B:
	defb 051h	; 3e6b

; ----------------------------------------------------------------------
; DATOS dibujo_3E6C: el decorado, 41: 48 por 16 puntos
;   0x3e6c..0x3ed0  (100 bytes)
DATA_dibujo_3E6C:
	defb 04ch,090h,0d0h,03eh,020h,002h,0abh,0ffh,0ffh,0fch,020h,005h,057h,0ffh,0ffh,0fch	; 3e6c  L..> ..... .W...
	defb 020h,002h,0abh,0ffh,0ffh,0fch,020h,005h,057h,0ffh,0ffh,0fch,020h,002h,0abh,0ffh	; 3e7c   ..... .W... ...
	defb 0ffh,0fch,020h,005h,057h,0ffh,0ffh,0fch,020h,002h,0abh,0ffh,0ffh,0fch,07eh,0c0h	; 3e8c  .. .W... .....~.
	defb 000h,000h,000h,000h,040h,00ah,0afh,0ffh,0ffh,0feh,040h,015h,05fh,0ffh,0ffh,0feh	; 3e9c  ....@.....@._...
	defb 040h,00ah,0afh,0ffh,0ffh,0feh,040h,015h,05fh,0ffh,0ffh,0feh,040h,00ah,0afh,0ffh	; 3eac  @.....@._...@...
	defb 0ffh,0feh,040h,015h,05fh,0ffh,0ffh,0feh,040h,00ah,0afh,0ffh,0ffh,0feh,040h,015h	; 3ebc  ..@._...@.....@.
	defb 05fh,0ffh,0ffh,0feh	; 3ecc

; ----------------------------------------------------------------------
; DATOS colores_3ED0: Los colores de el decorado, 41, uno por caracter
;   0x3ed0..0x3edc  (12 bytes)
DATA_colores_3ED0:
	defb 0e1h,0e1h,0e1h,0e1h,0f1h,0f1h,0e1h,0e1h,0e1h,0e0h,0f0h,0f1h	; 3ed0  ............

; ----------------------------------------------------------------------
; DATOS dibujo_3EDC: el decorado, 42: 32 por 16 puntos
;   0x3edc..0x3f20  (68 bytes)
DATA_dibujo_3EDC:
	defb 048h,090h,020h,03fh,040h,00ah,0ffh,0feh,000h,000h,000h,000h,07fh,0feh,0dfh,0feh	; 3edc  H. ?@...........
	defb 0c0h,001h,02ah,0ffh,080h,0aah,0d4h,057h,081h,05eh,096h,0aah,0c0h,0adh,02dh,07fh	; 3eec  ..*....W.^....-.
	defb 07fh,0feh,0dfh,0feh,000h,000h,000h,000h,0ffh,055h,07dh,0ffh,000h,02ah,0feh,0ffh	; 3efc  .........U}..*..
	defb 000h,055h,07dh,07fh,000h,0aah,0feh,0ffh,001h,055h,0ffh,07fh,000h,0aah,0feh,0bfh	; 3f0c  .U}......U......
	defb 0fch,000h,000h,000h	; 3f1c

; ----------------------------------------------------------------------
; DATOS colores_3F20: Los colores de el decorado, 42, uno por caracter
;   0x3f20..0x3f28  (8 bytes)
DATA_colores_3F20:
	defb 0e1h,0e1h,0e1h,0f1h,0e1h,0e1h,0e1h,0f1h	; 3f20  ........

; ----------------------------------------------------------------------
; DATOS dibujo_3F28: el decorado, 43: 8 por 8 puntos, con su mascara
;   0x3f28..0x3f3c  (20 bytes)
DATA_dibujo_3F28:
	defb 042h,008h,03ch,0bfh,000h,001h,000h,003h,000h,016h,000h,02dh,001h,04bh,003h,087h	; 3f28  B.<........-.K..
	defb 016h,00fh,016h,0f0h	; 3f38

; ----------------------------------------------------------------------
; DATOS color_3F3C: Un solo color para todo el dibujo
;   0x3f3c..0x3f3d  (1 bytes)
DATA_color_3F3C:
	defb 0e1h	; 3f3c

; ----------------------------------------------------------------------
; DATOS dibujo_3F3D: el decorado, 44: 8 por 8 puntos, con su mascara
;   0x3f3d..0x3f51  (20 bytes)
DATA_dibujo_3F3D:
	defb 042h,008h,051h,0bfh,008h,000h,00ch,000h,086h,000h,0c3h,000h,0e1h,008h,0f0h,00ch	; 3f3d  B.Q.............
	defb 0f0h,086h,00fh,00eh	; 3f4d

; ----------------------------------------------------------------------
; DATOS color_3F51: Un solo color para todo el dibujo
;   0x3f51..0x3f52  (1 bytes)
DATA_color_3F51:
	defb 0f1h	; 3f51

; ----------------------------------------------------------------------
; DATOS dibujo_3F52: el decorado, 45: 32 por 24 puntos
;   0x3f52..0x3fb6  (100 bytes)
DATA_dibujo_3F52:
	defb 048h,098h,0b6h,03fh,040h,02ah,0ffh,0feh,040h,055h,07fh,0feh,040h,02ah,0ffh,0feh	; 3f52  H..?@*..@U..@*..
	defb 040h,055h,07fh,0feh,040h,02ah,0ffh,0feh,040h,055h,07fh,0feh,040h,02ah,0ffh,0feh	; 3f62  @U..@*..@U..@*..
	defb 040h,000h,001h,0feh,020h,03fh,0fch,0fch,020h,060h,016h,07ch,020h,0c0h,0abh,07ch	; 3f72  @... ?.. `.| ..|
	defb 020h,081h,05fh,07ch,020h,082h,0ffh,07ch,020h,0c1h,07bh,07ch,020h,060h,0d6h,07ch	; 3f82   ._| ..| .{| `.|
	defb 020h,03fh,0fch,0fch,040h,000h,001h,0feh,040h,055h,07fh,0feh,040h,02ah,0ffh,0feh	; 3f92   ?..@...@U..@*..
	defb 040h,055h,07fh,0feh,040h,02ah,0ffh,0feh,040h,055h,07fh,0feh,040h,02ah,0ffh,0feh	; 3fa2  @U..@*..@U..@*..
	defb 040h,055h,07fh,0feh	; 3fb2

; ----------------------------------------------------------------------
; DATOS colores_3FB6: Los colores de el decorado, 45, uno por caracter
;   0x3fb6..0x3fc2  (12 bytes)
DATA_colores_3FB6:
	defb 0e1h,0e1h,0e1h,0f1h,0e1h,081h,081h,0f1h,0e1h,0e1h,0e1h,0f1h	; 3fb6  ............

; ----------------------------------------------------------------------
; DATOS dibujo_3FC2: el decorado, 46: 24 por 8 puntos, con su mascara
;   0x3fc2..0x3ff6  (52 bytes)
DATA_dibujo_3FC2:
	defb 046h,008h,0f6h,0bfh,00fh,0f0h,00fh,0f0h,00fh,0a5h,000h,00fh,0f0h,00fh,0c3h,05ah	; 3fc2  F..............Z
	defb 000h,000h,00fh,0f0h,03ch,00fh,000h,000h,000h,00fh,0c3h,0c3h,000h,000h,000h,000h	; 3fd2  ....<...........
	defb 03ch,03ch,000h,000h,000h,000h,003h,0c3h,000h,000h,000h,000h,000h,03ch,000h,000h	; 3fe2  <<...........<..
	defb 000h,000h,000h,003h	; 3ff2

; ----------------------------------------------------------------------
; DATOS color_3FF6: Un solo color para todo el dibujo
;   0x3ff6..0x3ff7  (1 bytes)
DATA_color_3FF6:
	defb 0f1h	; 3ff6

; ----------------------------------------------------------------------
; DATOS dibujo_3FF7: el decorado, 47: 16 por 16 puntos, con su mascara
;   0x3ff7..0x403b  (68 bytes)
DATA_dibujo_3FF7:
	defb 044h,010h,03bh,040h,03ch,02dh,02dh,0a5h,003h,096h,01eh,00fh,000h,04bh,087h,0a5h	; 3ff7  D.;@<--......K..
	defb 000h,025h,04bh,04bh,000h,012h,02dh,02dh,000h,001h,096h,00fh,000h,000h,04bh,087h	; 4007  .%KK..--......K.
	defb 000h,000h,025h,04bh,000h,000h,012h,02dh,000h,000h,001h,096h,000h,000h,000h,04bh	; 4017  ..%K...-.......K
	defb 000h,000h,000h,025h,000h,000h,000h,025h,000h,000h,000h,012h,000h,000h,000h,012h	; 4027  ...%...%........
	defb 000h,000h,000h,001h	; 4037

; ----------------------------------------------------------------------
; DATOS colores_403B: Los colores de el decorado, 47, uno por caracter
;   0x403b..0x403f  (4 bytes)
DATA_colores_403B:
	defb 0f1h,0f1h,001h,0f1h	; 403b

; ----------------------------------------------------------------------
; DATOS dibujo_403F: el decorado, 48: 32 por 8 puntos
;   0x403f..0x4063  (36 bytes)
DATA_dibujo_403F:
	defb 048h,088h,063h,040h,073h,0ffh,0ffh,0ceh,000h,000h,000h,000h,07fh,0ffh,0ffh,0feh	; 403f  H.c@s...........
	defb 040h,00bh,0ffh,0feh,060h,055h,07fh,0feh,03fh,0ffh,0ffh,0fch,000h,000h,000h,000h	; 404f  @...`U..?.......
	defb 03fh,0ffh,0ffh,0fch	; 405f

; ----------------------------------------------------------------------
; DATOS colores_4063: Los colores de el decorado, 48, uno por caracter
;   0x4063..0x4067  (4 bytes)
DATA_colores_4063:
	defb 0e1h,0e1h,0e1h,0f1h	; 4063

; ----------------------------------------------------------------------
; DATOS dibujo_4067: el decorado, 49: 64 por 8 puntos
;   0x4067..0x40ab  (68 bytes)
DATA_dibujo_4067:
	defb 050h,088h,0abh,040h,0aah,080h,03fh,000h,000h,0fch,002h,0a2h,055h,050h,0e0h,000h	; 4067  P..@..?.....UP..
	defb 000h,007h,015h,055h,0a8h,0a9h,080h,000h,000h,001h,0aah,02ah,055h,055h,000h,03fh	; 4077  ...U.......*UU.?
	defb 0fch,000h,085h,054h,00ah,089h,000h,060h,006h,000h,0aah,0a1h,0c1h,055h,000h,0cah	; 4087  ...T...`.....U..
	defb 0fbh,000h,095h,046h,030h,0a9h,000h,095h,0fdh,000h,0aah,098h,0cch,055h,000h,08ah	; 4097  ...F0........U..
	defb 0fdh,000h,091h,033h	; 40a7

; ----------------------------------------------------------------------
; DATOS colores_40AB: Los colores de el decorado, 49, uno por caracter
;   0x40ab..0x40b3  (8 bytes)
DATA_colores_40AB:
	defb 0f1h,0f1h,0f1h,0d1h,081h,0f1h,0f1h,0f1h	; 40ab  ........

; ----------------------------------------------------------------------
; DATOS dibujo_40B3: el decorado, 50: 32 por 16 puntos
;   0x40b3..0x40f7  (68 bytes)
DATA_dibujo_40B3:
	defb 048h,090h,0f7h,040h,080h,095h,0fdh,001h,080h,08ah,0fdh,001h,080h,095h,0fdh,001h	; 40b3  H..@............
	defb 080h,088h,0fdh,001h,080h,095h,0fdh,001h,080h,08ah,0fdh,001h,080h,095h,0fdh,001h	; 40c3  ................
	defb 040h,04ah,0fah,002h,040h,045h,0fah,002h,020h,04ah,0fah,004h,0a0h,025h,0f4h,004h	; 40d3  @J..@E.. J...%..
	defb 090h,022h,0e4h,009h,048h,011h,0c8h,012h,024h,00ch,030h,024h,092h,003h,0c0h,049h	; 40e3  ."..H...$.0$...I
	defb 0c9h,000h,000h,093h	; 40f3

; ----------------------------------------------------------------------
; DATOS colores_40F7: Los colores de el decorado, 50, uno por caracter
;   0x40f7..0x40ff  (8 bytes)
DATA_colores_40F7:
	defb 0f1h,0d1h,081h,0f1h,0f1h,0d1h,081h,0f1h	; 40f7  ........

; ----------------------------------------------------------------------
; DATOS dibujo_40FF: el decorado, 51: 16 por 16 puntos, con su mascara
;   0x40ff..0x4143  (68 bytes)
DATA_dibujo_40FF:
	defb 044h,010h,043h,041h,02dh,0a5h,04bh,0c3h,04bh,04bh,096h,00ch,02dh,096h,02dh,000h	; 40ff  D.CA-.K.KK..-.-.
	defb 05ah,02dh,04ah,000h,02dh,04bh,084h,000h,04bh,096h,008h,000h,01eh,02dh,000h,000h	; 410f  Z-J.-K..K....-..
	defb 02dh,04ah,000h,000h,04bh,084h,000h,000h,096h,008h,000h,000h,0a5h,000h,000h,000h	; 411f  -J..K...........
	defb 04ah,000h,000h,000h,04ah,000h,000h,000h,084h,000h,000h,000h,084h,000h,000h,000h	; 412f  J...J...........
	defb 008h,000h,000h,000h	; 413f

; ----------------------------------------------------------------------
; DATOS colores_4143: Los colores de el decorado, 51, uno por caracter
;   0x4143..0x4147  (4 bytes)
DATA_colores_4143:
	defb 0f1h,0f1h,0f1h,001h	; 4143

; ----------------------------------------------------------------------
; DATOS dibujo_4147: el decorado, 52: 24 por 8 puntos, con su mascara
;   0x4147..0x417b  (52 bytes)
DATA_dibujo_4147:
	defb 046h,008h,07bh,0c1h,0a5h,087h,0f0h,00fh,0f0h,00fh,04bh,078h,00fh,0f0h,00fh,000h	; 4147  F.{.......Kx....
	defb 096h,087h,0f0h,00fh,000h,000h,069h,03ch,00fh,000h,000h,000h,087h,0c3h,000h,000h	; 4157  ......i<........
	defb 000h,000h,03ch,00ch,000h,000h,000h,000h,0c3h,000h,000h,000h,000h,000h,00ch,000h	; 4167  ..<.............
	defb 000h,000h,000h,000h	; 4177

; ----------------------------------------------------------------------
; DATOS color_417B: Un solo color para todo el dibujo
;   0x417b..0x417c  (1 bytes)
DATA_color_417B:
	defb 0f1h	; 417b

; ----------------------------------------------------------------------
; DATOS dibujo_417C: el decorado, 53: 64 por 8 puntos
;   0x417c..0x41c0  (68 bytes)
DATA_dibujo_417C:
	defb 050h,088h,0c0h,0c1h,000h,000h,000h,000h,000h,0ffh,000h,0ffh,010h,051h,055h,040h	; 417c  P............QU@
	defb 03fh,000h,0ffh,000h,0a8h,08ah,0a8h,00fh,0c0h,0ffh,000h,092h,055h,054h,003h,0f0h	; 418c  ?...........UT..
	defb 03fh,000h,039h,039h,08ah,0a0h,0fch,00fh,0c0h,06ch,06ch,06ch,054h,00fh,003h,0f0h	; 419c  ?.99.....lllT...
	defb 006h,0c6h,0c6h,0c6h,0a0h,0f0h,0fch,00fh,0ffh,0ffh,0ffh,0ffh,007h,00fh,000h,000h	; 41ac  ................
	defb 000h,000h,000h,000h	; 41bc

; ----------------------------------------------------------------------
; DATOS color_41C0: Un solo color para todo el dibujo
;   0x41c0..0x41c1  (1 bytes)
DATA_color_41C0:
	defb 0f1h	; 41c0

; ----------------------------------------------------------------------
; DATOS dibujo_41C1: el decorado, 54: 16 por 8 puntos
;   0x41c1..0x41d5  (20 bytes)
DATA_dibujo_41C1:
	defb 044h,088h,0d5h,0c1h,0ffh,0ffh,000h,000h,092h,092h,039h,039h,06ch,06ch,0c6h,0c6h	; 41c1  D.........99ll..
	defb 0ffh,0ffh,000h,000h	; 41d1

; ----------------------------------------------------------------------
; DATOS color_41D5: Un solo color para todo el dibujo
;   0x41d5..0x41d6  (1 bytes)
DATA_color_41D5:
	defb 0f1h	; 41d5

; ----------------------------------------------------------------------
; DATOS dibujo_41D6: el decorado, 55: 64 por 8 puntos
;   0x41d6..0x421a  (68 bytes)
DATA_dibujo_41D6:
	defb 050h,088h,01ah,0c2h,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,0ffh,000h,0fch	; 41d6  P...............
	defb 004h,051h,054h,011h,092h,000h,0ffh,003h,0f0h,00ah,0aah,02ah,039h,038h,000h,0fch	; 41e6  .QT........*98..
	defb 00fh,0c0h,055h,055h,06ch,06ch,06ch,003h,0f0h,03fh,002h,0a2h,0c6h,0c6h,0c6h,0c4h	; 41f6  ..UUlll..?......
	defb 00fh,0c0h,0f0h,055h,0ffh,0ffh,0ffh,0ffh,0f0h,03fh,00fh,002h,000h,000h,000h,000h	; 4206  ...U.....?......
	defb 000h,000h,0f0h,0f0h	; 4216

; ----------------------------------------------------------------------
; DATOS color_421A: Un solo color para todo el dibujo
;   0x421a..0x421b  (1 bytes)
DATA_color_421A:
	defb 0f1h	; 421a

; ----------------------------------------------------------------------
; DATOS dibujo_421B: el decorado, 56: 16 por 8 puntos
;   0x421b..0x422f  (20 bytes)
DATA_dibujo_421B:
	defb 044h,088h,02fh,0c2h,000h,000h,045h,004h,0aah,08ah,055h,055h,0aah,0aah,051h,051h	; 421b  D./...E...UU..QQ
	defb 0aah,0aah,015h,055h	; 422b

; ----------------------------------------------------------------------
; DATOS color_422F: Un solo color para todo el dibujo
;   0x422f..0x4230  (1 bytes)
DATA_color_422F:
	defb 0f1h	; 422f

; ----------------------------------------------------------------------
; DATOS dibujo_4230: el decorado, 57: 48 por 8 puntos
;   0x4230..0x4264  (52 bytes)
DATA_dibujo_4230:
	defb 04ch,088h,064h,0c2h,080h,000h,000h,000h,000h,004h,07fh,0ffh,0ffh,0ffh,0ffh,0f9h	; 4230  L.d.............
	defb 04fh,098h,067h,0c9h,0ceh,01ah,067h,037h,0b3h,09eh,0bdh,0e9h,06ah,0b7h,0f5h,05fh	; 4240  O.g...g7....j.._
	defb 07dh,0fah,06dh,0b7h,0b6h,0deh,0bdh,0e9h,04fh,098h,067h,0c9h,0ceh,01ah,07fh,0ffh	; 4250  }.m.....O.g.....
	defb 0ffh,0ffh,0ffh,0f9h	; 4260

; ----------------------------------------------------------------------
; DATOS color_4264: Un solo color para todo el dibujo
;   0x4264..0x4265  (1 bytes)
DATA_color_4264:
	defb 0e1h	; 4264

; ----------------------------------------------------------------------
; DATOS dibujo_4265: el decorado, 58: 32 por 24 puntos
;   0x4265..0x42c9  (100 bytes)
DATA_dibujo_4265:
	defb 048h,098h,0c9h,042h,01ch,000h,000h,000h,0ebh,0ffh,0ffh,0ffh,036h,000h,000h,000h	; 4265  H..B........6...
	defb 094h,000h,015h,05fh,0d4h,00ah,0abh,0ffh,0d4h,055h,07fh,0ffh,0d4h,022h,0ffh,0ffh	; 4275  ..._.....U..."..
	defb 0d4h,015h,000h,07fh,0d4h,02bh,07fh,07fh,0d4h,045h,041h,07fh,0d4h,0abh,049h,07fh	; 4285  .....+...EA...I.
	defb 0d4h,017h,055h,07fh,0d4h,0abh,04bh,07fh,0d4h,057h,045h,07fh,0d4h,08bh,07fh,07fh	; 4295  ..U...K..WE.....
	defb 0d4h,055h,000h,07fh,0d4h,02ah,0bfh,0ffh,094h,045h,056h,0ffh,036h,000h,000h,000h	; 42a5  .U...*...EV.6...
	defb 0ebh,0ffh,0ffh,0ffh,014h,000h,000h,000h,0aah,0aah,0aah,0aah,014h,000h,000h,000h	; 42b5  ................
	defb 0ebh,0ffh,0ffh,0ffh	; 42c5

; ----------------------------------------------------------------------
; DATOS colores_42C9: Los colores de el decorado, 58, uno por caracter
;   0x42c9..0x42d5  (12 bytes)
DATA_colores_42C9:
	defb 0b1h,0a1h,0b1h,0b1h,0b1h,0a1h,0d1h,0b1h,0b1h,0a1h,0b1h,0b1h	; 42c9  ............

; ----------------------------------------------------------------------
; DATOS dibujo_42D5: el decorado, 59: 8 por 24 puntos, con su mascara
;   0x42d5..0x4309  (52 bytes)
DATA_dibujo_42D5:
	defb 042h,018h,009h,043h,01eh,087h,02dh,0c3h,0b4h,0a5h,078h,069h,0e1h,0e1h,04bh,05ah	; 42d5  B..C..-...xi..KZ
	defb 02dh,0a5h,00fh,00fh,03ch,0c3h,05ah,02dh,04bh,087h,05ah,069h,04bh,0e1h,05ah,069h	; 42e5  -...<.Z-K.ZiK.Zi
	defb 04bh,0e1h,00fh,00fh,05ah,0e1h,00fh,00fh,04bh,0e1h,05ah,069h,04bh,0e1h,069h,069h	; 42f5  K...Z...K.ZiK.ii
	defb 03ch,0c3h,00fh,00fh	; 4305

; ----------------------------------------------------------------------
; DATOS colores_4309: Los colores de el decorado, 59, uno por caracter
;   0x4309..0x430c  (3 bytes)
DATA_colores_4309:
	defb 080h,0f0h,0a0h	; 4309

; ----------------------------------------------------------------------
; DATOS dibujo_430C: el decorado, 60: 8 por 8 puntos, con su mascara
;   0x430c..0x4320  (20 bytes)
DATA_dibujo_430C:
	defb 042h,008h,020h,0c3h,00eh,04ah,04ah,04ah,00eh,04ah,04ah,04ah,00eh,04ah,04bh,0c2h	; 430c  B. ..JJJ.JJJ.JK.
	defb 034h,084h,003h,008h	; 431c

; ----------------------------------------------------------------------
; DATOS color_4320: Un solo color para todo el dibujo
;   0x4320..0x4321  (1 bytes)
DATA_color_4320:
	defb 0e1h	; 4320

; ----------------------------------------------------------------------
; DATOS dibujo_4321: el decorado, 61: 16 por 8 puntos
;   0x4321..0x4335  (20 bytes)
DATA_dibujo_4321:
	defb 044h,088h,035h,0c3h,000h,000h,0ffh,0ffh,080h,001h,0aah,055h,0ddh,0abh,0ffh,0ffh	; 4321  D.5........U....
	defb 0ffh,0ffh,000h,000h	; 4331

; ----------------------------------------------------------------------
; DATOS color_4335: Un solo color para todo el dibujo
;   0x4335..0x4336  (1 bytes)
DATA_color_4335:
	defb 0a1h	; 4335

; ======================================================================
; CODIGO 0x4336..0x4766  (1072 bytes)
; ======================================================================


apunta_su_sitio:		; Recuerda de que lista ha salido
	set 0,(iy+000h)		;4336   ; pone la marca: sale de la lista
	ld (iy+00dh),l		;433a   ; guarda quien lo solto, o su sitio en la lista
	ld (iy+00eh),h		;433d   ; guarda quien lo solto, byte alto
deja_en_la_lista:		; Para cuando entre en la ventana
	set 7,a		;4340   ; pone el bit 7 de A
	ld (hl),a			;4342   ; lo guarda en la musica, canal A
	inc hl			;4343   ; HL al byte siguiente de la musica, canal A
	exx			;4344   ; cambia al otro juego de registros
	push bc			;4345   ; guarda BC: hace falta para otra cosa
	exx			;4346   ; vuelve a los de antes
	pop bc			;4347   ; BC otra vez, como en 0x4345
	ld (hl),b			;4348
	inc hl			;4349   ; HL al byte siguiente, que es el que toca
	ld (hl),c			;434a
	inc hl			;434b   ; HL al byte siguiente, para la proxima
	ex de,hl			;434c   ; HL pasa a DE, y al reves
	push ix		;434d   ; IX pasa a HL
	pop hl			;434f   ; y ya esta en HL
	ld bc,00006h		;4350   ; 6 bytes
	ldir		;4353   ; copia BC bytes de HL a DE
	ex de,hl			;4355   ; HL pasa a DE, y al reves
	ret			;4356   ; fin de deja_en_la_lista
esta_a_la_vista:		; Acarreo si cae cerca de la ventana
	ld l,(ix+009h)		;4357   ; X
	ld h,(ix+00ah)		;435a   ; X, byte alto
	ld e,(ix+007h)		;435d   ; Y
	ld d,(ix+008h)		;4360   ; Y, byte alto
	exx			;4363   ; cambia al otro juego de registros: margenes, o si no se quita
	ld b,(iy+000h)		;4364   ; margenes, o si no se quita
	ld c,(iy+001h)		;4367   ; margen a lo ancho
	exx			;436a   ; vuelve a los de antes
cae_cerca:		; Lo mismo, con esos margenes
	push de			;436b   ; guarda DE, que saldra en HL
	exx			;436c   ; cambia al otro juego de registros
	ld l,b			;436d
	ld h,000h		;436e   ; H a cero, para multiplicar solo L
	add hl,hl			;4370   ; HL x 2, y quedan 1
	add hl,hl			;4371   ; HL x 2, y ya esta
	exx			;4372   ; vuelve a los de antes: X de la ventana
	ld de,(077ffh)		;4373   ; X de la ventana
	ld bc,(07827h)		;4377   ; ancho de la ventana, en puntos
	call entre_dos_topes		;437b   ; acarreo si cae dentro, con su margen
	pop hl			;437e   ; HL, con lo que habia en DE
	ret c			;437f   ; sale de cae_cerca si hay acarreo: acarreo si cae dentro, con su margen
	exx			;4380   ; cambia al otro juego de registros
	ld l,c			;4381
	ld h,000h		;4382   ; H a cero, para multiplicar solo L
	add hl,hl			;4384   ; x 4: acarreo si cae dentro, con su margen
	add hl,hl			;4385   ; x 4: HL, con lo que habia en DE
	exx			;4386   ; vuelve a los de antes: Y de la ventana
	ld de,(07801h)		;4387   ; Y de la ventana
	ld bc,(07829h)		;438b   ; alto de la ventana, en puntos
	jp entre_dos_topes		;438f   ; acarreo si cae dentro, con su margen
sale_de_la_ventana:		; Quita la ficha y guarda donde se ha quedado
	bit 1,(ix+000h)		;4392   ; no se guarda al salir?
	jr z,sale_de_la_ventana_1		;4396   ; no: adelante, a 0x43A3: HL
	set 2,(ix+000h)		;4398   ; pone la marca: hay que quitarla
	call su_sitio_en_la_lista		;439c   ; HL
	ret z			;439f   ; sale de sale_de_la_ventana si su_sitio_en_la_lista vuelve con Z
	ld (hl),000h		;43a0
	ret			;43a2   ; fin de sale_de_la_ventana
sale_de_la_ventana_1:
	call su_sitio_en_la_lista		;43a3   ; HL
	ret z			;43a6   ; sale de sale_de_la_ventana si su_sitio_en_la_lista vuelve con Z
	push hl			;43a7   ; HL pasa a IY
	pop iy		;43a8   ; y ya esta en IY
	set 6,(iy+000h)		;43aa   ; pone el bit 6: marcas en la lista
	set 2,(ix+000h)		;43ae   ; pone la marca: hay que quitarla
	bit 3,(ix+000h)		;43b2   ; se queda donde estaba?
	ret nz			;43b6   ; si: sale de sale_de_la_ventana
	ld a,(ix+005h)		;43b7   ; tipo
	ld (iy+003h),a		;43ba   ; guarda tipo
	ld a,(ix+011h)		;43bd   ; lo que suelta y cuantos quedan
	ld (iy+004h),a		;43c0   ; guarda lo que suelta
	ld l,(ix+007h)		;43c3   ; Y
	ld h,(ix+008h)		;43c6   ; Y, byte alto
	ld (iy+005h),l		;43c9   ; guarda Y
	ld (iy+006h),h		;43cc   ; guarda Y, byte alto
	ld l,(ix+009h)		;43cf   ; X
	ld h,(ix+00ah)		;43d2   ; X, byte alto
	ld (iy+007h),l		;43d5   ; guarda X
	ld (iy+008h),h		;43d8   ; guarda X, byte alto
	ret			;43db   ; fin de sale_de_la_ventana
suelto_marca_6:		; Le pone el bit 6 en la lista; nadie la llama
	call su_sitio_en_la_lista		;43dc   ; HL
	ret z			;43df   ; sale de suelto_marca_6 si su_sitio_en_la_lista vuelve con Z
	set 6,(hl)		;43e0   ; pone el bit 6 de lo que hay en HL
	ret			;43e2   ; fin de suelto_marca_6
suelto_marca_5:		; Le pone el bit 5 en la lista; nadie la llama
	call su_sitio_en_la_lista		;43e3   ; HL
	ret z			;43e6   ; sale de suelto_marca_5 si su_sitio_en_la_lista vuelve con Z
	set 5,(hl)		;43e7   ; pone el bit 5 de lo que hay en HL
	ret			;43e9   ; fin de suelto_marca_5
su_sitio_en_la_lista:		; HL; Z si no tiene
	ld l,(ix+00dh)		;43ea   ; quien lo solto, o su sitio en la lista
	ld h,(ix+00eh)		;43ed   ; quien lo solto, byte alto
	bit 0,(ix+000h)		;43f0   ; sale de la lista?
	ret			;43f4   ; fin de su_sitio_en_la_lista
entre_dos_topes:		; Acarreo si cae dentro, con su margen
	ex de,hl			;43f5   ; HL pasa a DE, y al reves
	push hl			;43f6   ; guarda HL: hace falta para otra cosa
	push de			;43f7   ; guarda DE, que saldra en BC
	exx			;43f8   ; cambia al otro juego de registros
	push hl			;43f9   ; guarda HL, que saldra en DE
	exx			;43fa   ; vuelve a los de antes
	pop de			;43fb   ; DE, con lo que habia en HL
	add hl,de			;43fc   ; Y de la ventana + DE
	add hl,bc			;43fd   ; Y de la ventana + alto de la ventana, en puntos
	pop bc			;43fe   ; BC, con lo que habia en DE
	sbc hl,bc		;43ff   ; Y de la ventana - BC
	pop hl			;4401   ; HL otra vez, como en 0x43F6
	ret c			;4402   ; sale de entre_dos_topes si hay acarreo
	jr z,entre_dos_topes_1		;4403   ; si: adelante, a 0x440B
	sbc hl,de		;4405   ; HL - DE
	jr c,entre_dos_topes_1		;4407   ; si: adelante, a 0x440B
	sbc hl,bc		;4409   ; HL - BC
entre_dos_topes_1:
	ccf			;440b   ; el acarreo, del reves: ahora avisa de lo contrario
	ret			;440c   ; sale con el acarreo del reves de entre_dos_topes
datos_del_tipo:		; IY, los ocho bytes de su tipo
	ld l,(ix+005h)		;440d   ; tipo
datos_de_tipo_l:		; Lo mismo, del tipo L
	ld h,000h		;4410   ; H a cero, para multiplicar solo L
	add hl,hl			;4412   ; HL x 2, y quedan 2
	add hl,hl			;4413   ; HL x 2, y quedan 1
	add hl,hl			;4414   ; HL x 2, y ya esta
	ld iy,04766h		;4415   ; ocho bytes por tipo
	ex de,hl			;4419   ; HL pasa a DE: ocho bytes por tipo
	add iy,de		;441a   ; IY + DE
	ld a,(iy+000h)		;441c   ; margenes, o si no se quita
	ret			;441f   ; fin de datos_de_tipo_l
mira_la_lista:		; Saca a los del nivel que entran en la ventana
	ld ix,(07821h)		;4420   ; la lista de las que esperan
mira_la_lista_1:
	ld a,(ix+000h)		;4424   ; marcas en la lista
	bit 7,a		;4427   ; bit 7 de marcas en la lista?
	jr z,mira_la_lista_3		;4429   ; no: adelante, a 0x4475
	cp 0ffh		;442b   ; es 0xFF? (marcas en la lista)
	ret z			;442d   ; sale de mira_la_lista si es igual
	bit 5,a		;442e   ; bit 5 de marcas en la lista?
	jr z,mira_la_lista_2		;4430   ; no: adelante, a 0x4441: acarreo si el de la lista cae cerca
	call a_la_vista_en_la_lista		;4432   ; acarreo si el de la lista cae cerca
	jr nc,mira_la_lista_3		;4435   ; no: adelante, a 0x4475
	res 5,(ix+000h)		;4437   ; quita el bit 5: marcas en la lista
	set 6,(ix+000h)		;443b   ; pone el bit 6: marcas en la lista
	jr mira_la_lista_3		;443f   ; adelante, a 0x4475
mira_la_lista_2:
	bit 6,a		;4441   ; bit 6 de marcas en la lista?
	jr z,mira_la_lista_3		;4443   ; no: adelante, a 0x4475
	call a_la_vista_en_la_lista		;4445   ; acarreo si el de la lista cae cerca
	jr c,mira_la_lista_3		;4448   ; si: adelante, a 0x4475
	call hueco_y_a_cero		;444a   ; una ficha libre, limpia
	jr c,mira_la_lista_3		;444d   ; si: adelante, a 0x4475
	set 0,(iy+000h)		;444f   ; pone la marca: sale de la lista
	ld a,(ix+003h)		;4453   ; tipo
	ld c,(ix+004h)		;4456   ; lo que suelta
	ld l,(ix+005h)		;4459   ; Y
	ld h,(ix+006h)		;445c   ; Y, byte alto
	ld e,(ix+007h)		;445f   ; X
	ld d,(ix+008h)		;4462   ; X, byte alto
	call pon_sus_datos		;4465   ; tipo, lo que suelta, Y y X
	push ix		;4468   ; IX pasa a HL
	pop hl			;446a   ; y ya esta en HL
	ld (iy+00dh),l		;446b   ; guarda quien lo solto, o su sitio en la lista
	ld (iy+00eh),h		;446e   ; guarda quien lo solto, byte alto
	res 6,(ix+000h)		;4471   ; quita el bit 6: marcas en la lista
mira_la_lista_3:
	ld bc,00009h		;4475   ; 9: para sumarlo
	add ix,bc		;4478   ; IX, 9 mas: a lo que sigue
	jr mira_la_lista_1		;447a   ; atras, a 0x4424: marcas en la lista
a_la_vista_en_la_lista:		; Acarreo si el de la lista cae cerca
	exx			;447c   ; cambia al otro juego de registros: alto
	ld b,(ix+001h)		;447d   ; alto
	ld c,(ix+002h)		;4480   ; ancho
	exx			;4483   ; vuelve a los de antes: X
	ld l,(ix+007h)		;4484   ; X
	ld h,(ix+008h)		;4487   ; X, byte alto
	ld e,(ix+005h)		;448a   ; Y
	ld d,(ix+006h)		;448d   ; Y, byte alto
	jp cae_cerca		;4490   ; lo mismo, con esos margenes
hueco_y_a_cero:		; Una ficha libre, limpia
	call busca_hueco_2		;4493   ; un hueco entre las ultimas fichas
	ret c			;4496   ; sale de hueco_y_a_cero si busca_hueco_2 vuelve con C
	call tamano_a_bc		;4497   ; lo mismo, en BC
	or a			;449a   ; sin acarreo; Z si A es cero
	ret			;449b   ; fin de hueco_y_a_cero
pon_la_lista:		; Los de la lista IX, en las fichas o en la reserva
	ld de,00018h		;449c   ; lo que se multiplica: 0x0018
	call multiplica		;449f   ; HL = A x DE
	ex de,hl			;44a2   ; HL pasa a DE: HL = A x DE
	ld iy,0941ah		;44a3   ; la ficha del heroe
	add iy,de		;44a7   ; IY, 24 mas: a lo que sigue
	ld ix,(0781fh)		;44a9   ; la lista de fichas que se esta poniendo
	ld hl,(07821h)		;44ad   ; la lista de las que esperan
pon_uno_de_la_lista:		; Hasta el 0xFF
	ld a,(ix+000h)		;44b0   ; tipo, o 0xFF
	cp 0ffh		;44b3   ; es 0xFF? (tipo,)
	jr nz,pon_uno_de_la_lista_1		;44b5   ; no: adelante, a 0x44B9: A la ficha ya, o a esperar en la lista
	ld (hl),a			;44b7   ; lo guarda en la lista de las que esperan
	ret			;44b8   ; fin de pon_uno_de_la_lista
pon_uno_de_la_lista_1:
	push hl			;44b9   ; guarda HL mientras llama a donde_ira y rellena_la_ficha
	push iy		;44ba   ; guarda IY mientras llama a donde_ira
	call donde_ira		;44bc   ; A la ficha ya, o a esperar en la lista
	pop iy		;44bf   ; IY otra vez: tipo, vida y sitio
	push af			;44c1   ; guarda A y banderas mientras llama a rellena_la_ficha
	call nc,rellena_la_ficha		;44c2   ; tipo, vida y sitio
	pop af			;44c5   ; A y banderas otra vez, como en 0x44C1
	pop hl			;44c6   ; HL otra vez, como en 0x44B9
	cp 0ffh		;44c7   ; es 0xFF?
	jr z,pon_uno_de_la_lista_3		;44c9   ; si: adelante, a 0x44D7
	bit 6,a		;44cb   ; bit 6 de A?
	jr z,pon_uno_de_la_lista_2		;44cd   ; no: adelante, a 0x44D4: recuerda de que lista ha salido
	call deja_en_la_lista		;44cf   ; para cuando entre en la ventana
	jr pon_uno_de_la_lista_3		;44d2   ; adelante, a 0x44D7
pon_uno_de_la_lista_2:
	call apunta_su_sitio		;44d4   ; recuerda de que lista ha salido
pon_uno_de_la_lista_3:
	ld de,00006h		;44d7   ; 6: para sumarlo
	add ix,de		;44da   ; IX, 6 mas: a lo que sigue
	jr pon_uno_de_la_lista		;44dc   ; hasta el 0xFF
donde_ira:		; A la ficha ya, o a esperar en la lista
	ld l,a			;44de   ; tipo para datos_de_tipo_l
	call datos_de_tipo_l		;44df   ; lo mismo, del tipo L
	cp 0ffh		;44e2   ; es 0xFF? (lo mismo, del tipo L)
	ret z			;44e4   ; sale de donde_ira si es igual (lo mismo, del tipo L)
	exx			;44e5   ; cambia al otro juego de registros: margen a lo ancho
	ld b,a			;44e6
	ld c,(iy+001h)		;44e7   ; margen a lo ancho
	exx			;44ea   ; vuelve a los de antes: Y donde nace
	ld e,(ix+002h)		;44eb   ; Y donde nace
	ld d,(ix+003h)		;44ee   ; Y, byte alto
	ld l,(ix+004h)		;44f1   ; X donde nace
	ld h,(ix+005h)		;44f4   ; X, byte alto
	call cae_cerca		;44f7   ; lo mismo, con esos margenes
	ld a,000h		;44fa
	ret nc			;44fc   ; sale de donde_ira si no hay acarreo: lo mismo, con esos margenes
	ld a,040h		;44fd
	ret			;44ff   ; fin de donde_ira
rellena_la_ficha:		; Tipo, vida y sitio
	ld de,00018h		;4500   ; 24: para sumarlo
rellena_la_ficha_1:
	bit 7,(iy+000h)		;4503   ; en uso?
	jr z,rellena_la_ficha_2		;4507   ; no: adelante, a 0x450D: tipo,
	add iy,de		;4509   ; IY, 24 mas: a lo que sigue
	jr rellena_la_ficha_1		;450b   ; atras, a 0x4503: en uso
rellena_la_ficha_2:
	ld a,(ix+000h)		;450d   ; tipo, o 0xFF
	ld c,(ix+001h)		;4510   ; lo que suelta
	ld l,(ix+002h)		;4513   ; Y donde nace
	ld h,(ix+003h)		;4516   ; Y, byte alto
	ld e,(ix+004h)		;4519   ; X donde nace
	ld d,(ix+005h)		;451c   ; X, byte alto
pon_sus_datos:		; Tipo, lo que suelta, Y y X
	ld (iy+005h),a		;451f   ; guarda tipo
	ld (iy+011h),c		;4522   ; guarda lo que suelta y cuantos quedan
	ld (iy+007h),l		;4525   ; guarda Y
	ld (iy+008h),h		;4528   ; guarda Y, byte alto
	ld (iy+009h),e		;452b   ; guarda X
	ld (iy+00ah),d		;452e   ; guarda X, byte alto
	set 7,(iy+000h)		;4531   ; pone la marca: en uso
	ret			;4535   ; fin de pon_sus_datos
anima_marcha_atras:		; A, la postura siguiente, negada
	ld c,000h		;4536
	call anima_y_anda		;4538   ; la postura siguiente, con lo que dura cada una
	neg		;453b   ; A, con el signo cambiado
	neg		;453d   ; A, con el signo cambiado
	ret			;453f   ; fin de anima_marcha_atras
salta_con_curva:		; Sube por su curva y cae al suelo
	bit 3,(ix+001h)		;4540   ; ya ha empezado?
	jr nz,salta_con_curva_1		;4544   ; si: adelante, a 0x4551: su primera cuenta
	set 3,(ix+001h)		;4546   ; pone la marca: ya ha empezado
	ld (ix+00fh),c		;454a   ; guarda su primera cuenta
	ld (ix+010h),000h		;454d   ; su segunda cuenta, a cero
salta_con_curva_1:
	ld a,(ix+00fh)		;4551   ; su primera cuenta
	or a			;4554   ; su primera cuenta: es cero?
	jr z,salta_con_curva_2		;4555   ; si: adelante, a 0x4560: dos posturas mas alla si mira a la izquierda
	cp (ix+010h)		;4557   ; su segunda cuenta
	jr nz,salta_con_curva_3		;455a   ; no: adelante, a 0x457D: dos posturas mas alla si mira a la izquierda
	ld (ix+00fh),000h		;455c   ; su primera cuenta, a cero
salta_con_curva_2:
	ld c,004h		;4560   ; desde que postura: 4
	call elige_lado		;4562   ; dos posturas mas alla si mira a la izquierda
	ret nc			;4565   ; sale de salta_con_curva si elige_lado vuelve con NC
	ld a,(iy+009h)		;4566   ; lo que baja, o sube
	ld (ix+00ch),a		;4569   ; guarda velocidad en Y
	ld a,(iy+00ah)		;456c   ; lo que avanza
	call avanza_mirando		;456f   ; hacia el lado al que mira
	call mira_losetas		;4572   ; con que ha topado, en los bits altos de +1
	bit 6,(ix+001h)		;4575   ; pisa suelo?
	jr nz,salta_con_curva_6		;4579   ; si: adelante, a 0x45AC: quita la marca: ya ha empezado
	or a			;457b   ; sin acarreo; Z si A es cero
	ret			;457c   ; fin de salta_con_curva
salta_con_curva_3:
	ld c,000h		;457d   ; desde que postura: 0
	call elige_lado		;457f   ; dos posturas mas alla si mira a la izquierda
	ret nc			;4582   ; sale de salta_con_curva si elige_lado vuelve con NC
	ld a,(iy+009h)		;4583   ; lo que baja, o sube
	neg		;4586   ; lo que baja, o sube, con el signo cambiado
	ld (ix+00ch),a		;4588   ; guarda velocidad en Y
	ld a,(iy+00ah)		;458b   ; lo que avanza
	call avanza_mirando		;458e   ; hacia el lado al que mira
	call mira_losetas		;4591   ; con que ha topado, en los bits altos de +1
	ld a,0a0h		;4594
	bit 2,(ix+001h)		;4596   ; mira a la izquierda?
	jr z,salta_con_curva_4		;459a   ; no: adelante, a 0x459E: marcas de lado
	ld a,090h		;459c
salta_con_curva_4:
	and (ix+001h)		;459e   ; marcas de lado
	jr z,salta_con_curva_5		;45a1   ; si: adelante, a 0x45A7: su segunda cuenta, uno mas
	ld (ix+00fh),000h		;45a3   ; su primera cuenta, a cero
salta_con_curva_5:
	inc (ix+010h)		;45a7   ; su segunda cuenta, uno mas
	or a			;45aa   ; sin acarreo; Z si A es cero
	ret			;45ab   ; fin de salta_con_curva
salta_con_curva_6:
	res 3,(ix+001h)		;45ac   ; quita la marca: ya ha empezado
	scf			;45b0   ; acarreo: salta_con_curva dice que no
	ret			;45b1   ; sale con acarreo de salta_con_curva
anda_hasta_el_borde:		; Y cae si se acaba el suelo
	bit 6,(ix+001h)		;45b2   ; pisa suelo?
	jr nz,anda_hasta_el_borde_1		;45b6   ; si: adelante, a 0x45D0: dos posturas mas alla si mira a la izquierda
	ld c,004h		;45b8   ; desde que postura: 4
	call elige_lado		;45ba   ; dos posturas mas alla si mira a la izquierda
	ret nc			;45bd   ; sale de anda_hasta_el_borde si elige_lado vuelve con NC
	ld a,(iy+009h)		;45be   ; lo que baja, o sube
	ld (ix+00ch),a		;45c1   ; guarda velocidad en Y
	ld (ix+00bh),000h		;45c4   ; velocidad en X, a cero
	call suma_velocidad		;45c8   ; la velocidad, a la posicion
	call mira_losetas		;45cb   ; con que ha topado, en los bits altos de +1
	or a			;45ce   ; sin acarreo; Z si A es cero
	ret			;45cf   ; fin de anda_hasta_el_borde
anda_hasta_el_borde_1:
	ld c,000h		;45d0   ; desde que postura: 0
	call elige_lado		;45d2   ; dos posturas mas alla si mira a la izquierda
	ret nc			;45d5   ; sale de anda_hasta_el_borde si elige_lado vuelve con NC
	dec (ix+010h)		;45d6   ; su segunda cuenta, uno menos
	ld (ix+00ch),000h		;45d9   ; velocidad en Y, a cero
	ld a,(iy+00ah)		;45dd   ; lo que avanza
	call avanza_mirando		;45e0   ; hacia el lado al que mira
	call mira_losetas		;45e3   ; con que ha topado, en los bits altos de +1
	ld a,(ix+001h)		;45e6   ; marcas de lado
	and 030h		;45e9   ; marcas de lado: solo los bits de 0x30
	ret z			;45eb   ; sale de anda_hasta_el_borde si es cero: marcas de lado
	scf			;45ec   ; acarreo: anda_hasta_el_borde dice que no
	ret			;45ed   ; sale con acarreo de anda_hasta_el_borde
anima_quieto:		; Solo la postura
	ld c,000h		;45ee   ; desde que postura: 0
	jp elige_lado		;45f0   ; dos posturas mas alla si mira a la izquierda
mueve_por_tramos:		; Una lista de tramos: cuanto dura y hacia donde
	ld e,000h		;45f3
	jr mueve_por_tramos_animado_1		;45f5   ; adelante, a 0x45FF: su primera cuenta
mueve_por_tramos_animado:		; Una lista de tramos, cambiando de postura
	ld c,000h		;45f7   ; desde que postura: 0
	call elige_lado		;45f9   ; dos posturas mas alla si mira a la izquierda
	ret nc			;45fc   ; sale de mueve_por_tramos_animado si elige_lado vuelve con NC
	ld e,007h		;45fd
mueve_por_tramos_animado_1:
	ld a,(ix+00fh)		;45ff   ; su primera cuenta
	or a			;4602   ; su primera cuenta: es cero?
	jr nz,mueve_por_tramos_animado_2		;4603   ; no: adelante, a 0x460C: su primera cuenta, uno menos
	ld a,(ix+010h)		;4605   ; su segunda cuenta
	call tramo_siguiente		;4608   ; de la lista IY
	ret c			;460b   ; sale de mueve_por_tramos_animado si tramo_siguiente vuelve con C
mueve_por_tramos_animado_2:
	dec (ix+00fh)		;460c   ; su primera cuenta, uno menos
	call suma_velocidad		;460f   ; la velocidad, a la posicion
	call mira_losetas		;4612   ; con que ha topado, en los bits altos de +1
	ld a,001h		;4615
	or a			;4617   ; sin acarreo; Z si A es cero
	ret			;4618   ; fin de mueve_por_tramos_animado
vuela_recto:		; Hasta que topa con algo
	ld c,000h		;4619   ; desde que postura: 0
	call elige_lado		;461b   ; dos posturas mas alla si mira a la izquierda
	ret nc			;461e   ; sale de vuela_recto si elige_lado vuelve con NC
	ld a,(ix+00bh)		;461f   ; velocidad en X
	bit 7,a		;4622   ; bit 7 de velocidad en X?
	jr z,vuela_recto_1		;4624   ; no: adelante, a 0x4628: hacia el lado al que mira
	neg		;4626   ; velocidad en X, con el signo cambiado
vuela_recto_1:
	call avanza_mirando		;4628   ; hacia el lado al que mira
	call mira_losetas		;462b   ; con que ha topado, en los bits altos de +1
	ld a,(ix+001h)		;462e   ; marcas de lado
	and 0f0h		;4631   ; marcas de lado: solo los bits de 0xF0
	ret z			;4633   ; sale de vuela_recto si es cero: marcas de lado
	scf			;4634   ; acarreo: vuela_recto dice que no
	ret			;4635   ; sale con acarreo de vuela_recto
avanza_mirando:		; Hacia el lado al que mira
	bit 2,(ix+001h)		;4636   ; mira a la izquierda?
	jr z,avanza_mirando_1		;463a   ; no: adelante, a 0x463E: velocidad en X
	neg		;463c   ; A, con el signo cambiado
avanza_mirando_1:
	ld (ix+00bh),a		;463e   ; guarda velocidad en X
	jp suma_velocidad		;4641   ; la velocidad, a la posicion
tramo_siguiente:		; De la lista IY; acarreo si se ha acabado
	push iy		;4644   ; guarda IY: hace falta para otra cosa (cada tramo son tres bytes)
	ld c,a			;4646
	add a,a			;4647   ; cada tramo son tres bytes
	add a,c			;4648
	add a,e			;4649
	ld c,a			;464a
	ld b,000h		;464b
	add iy,bc		;464d   ; IY + BC
	ld a,(iy+000h)		;464f   ; cuanto dura el tramo, o 0xFF
	cp 0ffh		;4652   ; es 0xFF? (cuanto dura el tramo,)
	jr z,tramo_siguiente_2		;4654   ; si: adelante, a 0x4674: su segunda cuenta, a cero
	ld (ix+00fh),a		;4656   ; guarda su primera cuenta
	ld a,(iy+001h)		;4659   ; velocidad en Y del tramo
	ld (ix+00ch),a		;465c   ; guarda velocidad en Y
	ld a,(iy+002h)		;465f   ; velocidad en X del tramo
	bit 2,(ix+001h)		;4662   ; mira a la izquierda?
	jr z,tramo_siguiente_1		;4666   ; no: adelante, a 0x466A: velocidad en X
	neg		;4668   ; velocidad en X del tramo, con el signo cambiado
tramo_siguiente_1:
	ld (ix+00bh),a		;466a   ; guarda velocidad en X
	inc (ix+010h)		;466d   ; su segunda cuenta, uno mas
	pop iy		;4670   ; IY otra vez, como en 0x4644
	or a			;4672   ; sin acarreo; Z si A es cero
	ret			;4673   ; fin de tramo_siguiente
tramo_siguiente_2:
	pop iy		;4674   ; saca IY, que se guardo antes de llegar aqui
	ld (ix+010h),000h		;4676   ; su segunda cuenta, a cero
	scf			;467a   ; acarreo: tramo_siguiente dice que no
	ret			;467b   ; sale con acarreo de tramo_siguiente
suelto_segun_velocidad:		; Elegiria lado por el signo de la velocidad; nadie la llama
	bit 7,(ix+00bh)		;467c   ; mira el bit 7: velocidad en X
	jr z,anima_y_anda		;4680   ; si: la postura siguiente, con lo que dura cada una
	jr elige_lado_1		;4682   ; adelante, a 0x468A: cuanto dura cada postura
elige_lado:		; Dos posturas mas alla si mira a la izquierda
	bit 2,(ix+001h)		;4684   ; mira a la izquierda?
	jr z,anima_y_anda		;4688   ; no: la postura siguiente, con lo que dura cada una
elige_lado_1:
	inc c			;468a   ; desde que postura: 0 + 1
	inc c			;468b   ; desde que postura: 0 + 1
anima_y_anda:		; La postura siguiente, con lo que dura cada una
	push iy		;468c   ; guarda IY mientras llama a mezcla_azar
	ld e,(iy+000h)		;468e   ; cuanto dura cada postura
	inc iy		;4691   ; IY al byte siguiente: cuanto dura cada postura
	ld b,000h		;4693   ; ultima postura: 0
	add iy,bc		;4695   ; IY + BC
	ld c,(iy+000h)		;4697   ; cuanto dura cada postura
	ld b,(iy+001h)		;469a   ; primera postura
	call mezcla_azar		;469d   ; la postura siguiente
	pop iy		;46a0   ; IY otra vez, como en 0x468C
	ret			;46a2   ; fin de anima_y_anda
suma_velocidad:		; La velocidad, a la posicion
	ld l,(ix+009h)		;46a3   ; X
	ld h,(ix+00ah)		;46a6   ; X, byte alto
	ld (09012h),hl		;46a9   ; guarda su X, antes de moverse
	ld l,(ix+007h)		;46ac   ; Y
	ld h,(ix+008h)		;46af   ; Y, byte alto
	ld (09014h),hl		;46b2   ; guarda su Y, antes de moverse
	ld c,(ix+00ch)		;46b5   ; velocidad en Y
	call extiende_c		;46b8   ; B, el signo de C
	add hl,bc			;46bb   ; HL + BC
	ld (ix+007h),l		;46bc   ; guarda Y
	ld (ix+008h),h		;46bf   ; guarda Y, byte alto
	ld hl,(09012h)		;46c2   ; su X, antes de moverse
	ld c,(ix+00bh)		;46c5   ; velocidad en X
	call extiende_c		;46c8   ; B, el signo de C
	add hl,bc			;46cb   ; HL + BC
	ld (ix+009h),l		;46cc   ; guarda X
	ld (ix+00ah),h		;46cf   ; guarda X, byte alto
	ret			;46d2   ; fin de suma_velocidad
mueve_a_todos:		; Recorre las fichas y llama a la rutina de cada una
	ld ix,0941ah		;46d3   ; la ficha del heroe
mueve_uno_a_uno:		; Hasta el 0xFF del final
	ld a,(ix+000h)		;46d7   ; marcas de la ficha
	cp 0ffh		;46da   ; es 0xFF? (marcas de la ficha)
	ret z			;46dc   ; sale de mueve_uno_a_uno si es igual (marcas de la ficha)
	bit 7,a		;46dd   ; en uso?
	jr z,mueve_uno_a_uno_1		;46df   ; no: adelante, a 0x46F2
	push ix		;46e1   ; guarda IX mientras llama a mueve_a_uno
	call mueve_a_uno		;46e3   ; su rutina, y despues la de su estado
	pop ix		;46e6   ; IX otra vez: se deja a medias la vuelta por las fichas
	ld hl,0900fh		;46e8   ; se deja a medias la vuelta por las fichas
	bit 7,(hl)		;46eb   ; bit 7 de se deja a medias la vuelta por las fichas?
	jr z,mueve_uno_a_uno_1		;46ed   ; no: adelante, a 0x46F2
	ld (hl),000h		;46ef   ; 0, en se deja a medias la vuelta por las fichas
	ret			;46f1   ; fin de mueve_uno_a_uno
mueve_uno_a_uno_1:
	ld de,00018h		;46f2   ; 24: para sumarlo
	add ix,de		;46f5   ; IX, 24 mas: a lo que sigue
	jr mueve_uno_a_uno		;46f7   ; hasta el 0xFF del final
suelto_solo_el_estado:		; Llamaria solo a la rutina del estado; nadie la llama
	call datos_del_tipo		;46f9   ; IY, los ocho bytes de su tipo
	inc iy		;46fc   ; IY al byte siguiente: estado
	inc iy		;46fe   ; IY al byte siguiente: estado
	ld a,(ix+002h)		;4700   ; estado
	jp mueve_a_uno_3		;4703   ; adelante, a 0x473A: sus estados
mueve_a_uno:		; Su rutina, y despues la de su estado
	call datos_del_tipo		;4706   ; IY, los ocho bytes de su tipo
	cp 0ffh		;4709   ; es 0xFF? (IY, los ocho bytes de su tipo)
	jr z,mueve_a_uno_2		;470b   ; si: adelante, a 0x4721: estado
	or a			;470d   ; A es cero?
	jr nz,mueve_a_uno_1		;470e   ; no: adelante, a 0x4719: acarreo si cae cerca de la ventana
	bit 6,(ix+000h)		;4710   ; no se ve en la ventana?
	jr z,mueve_a_uno_2		;4714   ; no: adelante, a 0x4721: estado
	jp sale_de_la_ventana		;4716   ; quita la ficha y guarda donde se ha quedado
mueve_a_uno_1:
	call esta_a_la_vista		;4719   ; acarreo si cae cerca de la ventana
	jr nc,mueve_a_uno_2		;471c   ; no: adelante, a 0x4721: estado
	jp sale_de_la_ventana		;471e   ; quita la ficha y guarda donde se ha quedado
mueve_a_uno_2:
	ld a,(ix+002h)		;4721   ; estado
	cp 0ffh		;4724   ; es 0xFF? (estado)
	ret z			;4726   ; sale de mueve_a_uno si es igual (estado)
	inc iy		;4727   ; IY al byte siguiente: tipo
	inc iy		;4729   ; IY al byte siguiente: tipo
	ld a,(ix+005h)		;472b   ; tipo
	push af			;472e   ; guarda A y banderas mientras llama a llama_a_su_rutina
	call llama_a_su_rutina		;472f   ; salta a la de IY
	pop af			;4732   ; A y banderas otra vez: tipo
	cp (ix+005h)		;4733   ; tipo
	ret nz			;4736   ; sale de mueve_a_uno si no es igual (tipo)
	ld a,(ix+002h)		;4737   ; estado
mueve_a_uno_3:
	ld e,(iy+002h)		;473a   ; sus estados
	ld d,(iy+003h)		;473d   ; sus estados, byte alto
	ld l,a			;4740   ; estado, a L
	ld h,000h		;4741   ; H a cero, para multiplicar solo L
	ld a,d			;4743   ; DE es cero? (sus estados, byte alto)
	or e			;4744   ; cero si los dos bytes de DE lo son
	ret z			;4745   ; sale de mueve_a_uno si es cero
	add hl,hl			;4746   ; x 2: sus estados, byte alto
	add hl,de			;4747   ; HL + DE
	ld a,(hl)			;4748   ; lee el byte que toca
	inc hl			;4749   ; HL al byte siguiente, que es el que toca
	ld h,(hl)			;474a
	ld l,a			;474b
	push iy		;474c   ; guarda IY mientras llama a salta_a_hl
	call salta_a_hl		;474e   ; si no es cero
	pop iy		;4751   ; IY otra vez, como en 0x474C
	ret			;4753   ; fin de mueve_a_uno
llama_a_su_rutina:		; Salta a la de IY
	push iy		;4754   ; guarda IY mientras llama a salta_a_hl
	ld l,(iy+000h)		;4756   ; la rutina del tipo
	ld h,(iy+001h)		;4759   ; la rutina, byte alto
	call salta_a_hl		;475c   ; si no es cero
	pop iy		;475f   ; IY otra vez, como en 0x4754
	ret			;4761   ; fin de llama_a_su_rutina
salta_a_hl:		; Si no es cero
	ld a,l			;4762
	or h			;4763
	ret z			;4764   ; sale de salta_a_hl si es cero
	jp (hl)			;4765   ; salta a donde diga HL

; ----------------------------------------------------------------------
; DATOS tipos: Ocho bytes por tipo: margenes, rutina, estados y posturas
;   0x4766..0x484e  (232 bytes)
DATA_tipos:
	defb 0ffh,0ffh,0aah,073h,04eh,048h,098h,048h,000h,000h,000h,000h,058h,048h,0bch,048h	; 4766  ...sNH.H....XH.H
	defb 0ffh,0ffh,02fh,06ah,000h,000h,0d4h,048h,0ffh,0ffh,010h,069h,05eh,048h,0b8h,048h	; 4776  ../j...H...i^H.H
	defb 0ffh,0ffh,0feh,068h,000h,000h,0bah,048h,0ffh,0ffh,0b9h,069h,000h,000h,0dah,048h	; 4786  ...h...H...i...H
	defb 0ffh,0ffh,000h,000h,066h,048h,0e6h,048h,0ffh,0ffh,01eh,073h,06ch,048h,016h,049h	; 4796  ....fH.H...slH.I
	defb 0ffh,0ffh,0ebh,072h,06ch,048h,01ah,049h,0ffh,0ffh,006h,073h,072h,048h,01eh,049h	; 47a6  ...rlH.I...srH.I
	defb 020h,020h,054h,06bh,000h,000h,0f6h,048h,0ffh,0ffh,0cdh,072h,074h,048h,0f6h,048h	; 47b6    Tk...H...rtH.H
	defb 000h,000h,04ch,073h,07eh,048h,044h,049h,020h,020h,035h,072h,080h,048h,05eh,049h	; 47c6  ..Ls~HDI  5r.H^I
	defb 004h,004h,0edh,071h,078h,048h,00ch,049h,004h,004h,0edh,071h,078h,048h,002h,049h	; 47d6  ...qxH.I...qxH.I
	defb 040h,040h,029h,06ch,000h,000h,020h,049h,0ffh,0ffh,07bh,072h,07ch,048h,020h,049h	; 47e6  @@)l.. I..{r|H I
	defb 0ffh,0ffh,04fh,072h,088h,048h,068h,049h,020h,020h,006h,072h,094h,048h,06ah,049h	; 47f6  ..Or.HhI  .r.HjI
	defb 020h,020h,089h,06dh,000h,000h,048h,049h,0ffh,0ffh,0a4h,072h,08eh,048h,048h,049h	; 4806    .m..HI...r.HHI
	defb 008h,008h,04ch,073h,090h,048h,07ah,049h,0ffh,0ffh,01ch,06ah,000h,000h,05ch,049h	; 4816  ..Ls.HzI...j..\I
	defb 020h,020h,0e2h,06dh,000h,000h,076h,049h,0ffh,0ffh,0abh,072h,092h,048h,076h,049h	; 4826    .m..vI...r.HvI
	defb 008h,008h,04ch,073h,096h,048h,0c4h,048h,020h,020h,08eh,06eh,000h,000h,07eh,049h	; 4836  ..Ls.H.H  .n..~I
	defb 0ffh,0ffh,0f3h,06eh,000h,000h,080h,049h	; 4846  ...n...I

; ----------------------------------------------------------------------
; DATOS estados_0: Las rutinas de los estados del tipo 0
;   0x484e..0x4858  (10 bytes)
DATA_estados_0:
	defb 0beh,073h,06eh,074h,0c1h,074h,011h,075h,023h,075h	; 484e  .snt.t.u#u

; ----------------------------------------------------------------------
; DATOS estados_1: Las rutinas de los estados del tipo 1
;   0x4858..0x485e  (6 bytes)
DATA_estados_1:
	defb 050h,06ah,071h,06ah,077h,06ah	; 4858

; ----------------------------------------------------------------------
; DATOS estados_3: Las rutinas de los estados del tipo 3
;   0x485e..0x4866  (8 bytes)
DATA_estados_3:
	defb 019h,069h,047h,069h,074h,069h,0a7h,069h	; 485e  .iGiti.i

; ----------------------------------------------------------------------
; DATOS estados_6: Las rutinas de los estados del tipo 6
;   0x4866..0x486c  (6 bytes)
DATA_estados_6:
	defb 091h,06ah,0f3h,06ah,000h,06bh	; 4866

; ----------------------------------------------------------------------
; DATOS estados_7: Las rutinas de los estados del tipo 7
;   0x486c..0x4872  (6 bytes)
DATA_estados_7:
	defb 020h,06bh,0d8h,06fh,042h,06bh	; 486c

; ----------------------------------------------------------------------
; DATOS estados_9: Las rutinas de los estados del tipo 9
;   0x4872..0x4874  (2 bytes)
DATA_estados_9:
	defb 014h,06bh	; 4872

; ----------------------------------------------------------------------
; DATOS estados_11: Las rutinas de los estados del tipo 11
;   0x4874..0x4878  (4 bytes)
DATA_estados_11:
	defb 0b8h,06bh,0cdh,06bh	; 4874

; ----------------------------------------------------------------------
; DATOS estados_14: Las rutinas de los estados del tipo 14
;   0x4878..0x487c  (4 bytes)
DATA_estados_14:
	defb 0edh,06bh,001h,06ch	; 4878

; ----------------------------------------------------------------------
; DATOS estados_17: Las rutinas de los estados del tipo 17
;   0x487c..0x487e  (2 bytes)
DATA_estados_17:
	defb 076h,06ch	; 487c

; ----------------------------------------------------------------------
; DATOS estados_12: Las rutinas de los estados del tipo 12
;   0x487e..0x4880  (2 bytes)
DATA_estados_12:
	defb 0dbh,06ch	; 487e

; ----------------------------------------------------------------------
; DATOS estados_13: Las rutinas de los estados del tipo 13
;   0x4880..0x4888  (8 bytes)
DATA_estados_13:
	defb 0e9h,06ch,0ffh,06ch,017h,06dh,02bh,06dh	; 4880  .l.l.m+m

; ----------------------------------------------------------------------
; DATOS estados_18: Las rutinas de los estados del tipo 18
;   0x4888..0x488e  (6 bytes)
DATA_estados_18:
	defb 04bh,06dh,05eh,06dh,06dh,06dh	; 4888

; ----------------------------------------------------------------------
; DATOS estados_21: Las rutinas de los estados del tipo 21
;   0x488e..0x4890  (2 bytes)
DATA_estados_21:
	defb 0afh,06dh	; 488e

; ----------------------------------------------------------------------
; DATOS estados_22: Las rutinas de los estados del tipo 22
;   0x4890..0x4892  (2 bytes)
DATA_estados_22:
	defb 0dbh,06dh	; 4890

; ----------------------------------------------------------------------
; DATOS estados_25: Las rutinas de los estados del tipo 25
;   0x4892..0x4894  (2 bytes)
DATA_estados_25:
	defb 0fch,06dh	; 4892

; ----------------------------------------------------------------------
; DATOS estados_19: Las rutinas de los estados del tipo 19
;   0x4894..0x4896  (2 bytes)
DATA_estados_19:
	defb 03bh,06eh	; 4894

; ----------------------------------------------------------------------
; DATOS estados_26: Las rutinas de los estados del tipo 26
;   0x4896..0x4898  (2 bytes)
DATA_estados_26:
	defb 087h,06eh	; 4896

; ----------------------------------------------------------------------
; DATOS posturas_0: Los dibujos del tipo 0
;   0x4898..0x48b8  (32 bytes)
DATA_posturas_0:
	defb 04eh,028h,090h,029h,0d2h,02ah,090h,029h,04eh,0a8h,090h,0a9h,0d2h,0aah,090h,0a9h	; 4898  N(.).*.)N.......
	defb 0b4h,002h,05ah,02fh,0b4h,082h,05ah,0afh,0bch,002h,0bch,082h,0c4h,002h,0c4h,082h	; 48a8  ..Z/..Z.........

; ----------------------------------------------------------------------
; DATOS posturas_3: Los dibujos del tipo 3
;   0x48b8..0x48ba  (2 bytes)
DATA_posturas_3:
	defb 0f3h,002h	; 48b8

; ----------------------------------------------------------------------
; DATOS posturas_4: Los dibujos del tipo 4
;   0x48ba..0x48bc  (2 bytes)
DATA_posturas_4:
	defb 002h,003h	; 48ba

; ----------------------------------------------------------------------
; DATOS posturas_1: Los dibujos del tipo 1
;   0x48bc..0x48c4  (8 bytes)
DATA_posturas_1:
	defb 0c2h,011h,0c2h,091h,066h,012h,066h,092h	; 48bc  ....f.f.

; ----------------------------------------------------------------------
; DATOS posturas_26: Los dibujos del tipo 26
;   0x48c4..0x48d4  (16 bytes)
DATA_posturas_26:
	defb 0c8h,012h,0dah,012h,0fch,012h,0dah,012h,0c8h,092h,0dah,092h,0fch,092h,0dah,092h	; 48c4  ................

; ----------------------------------------------------------------------
; DATOS posturas_2: Los dibujos del tipo 2
;   0x48d4..0x48da  (6 bytes)
DATA_posturas_2:
	defb 0cch,002h,0d9h,002h,0e6h,002h	; 48d4

; ----------------------------------------------------------------------
; DATOS posturas_5: Los dibujos del tipo 5
;   0x48da..0x48e6  (12 bytes)
DATA_posturas_5:
	defb 064h,003h,069h,003h,06eh,003h,069h,003h,064h,003h,032h,003h	; 48da  d.i.n.i.d.2.

; ----------------------------------------------------------------------
; DATOS posturas_6: Los dibujos del tipo 6
;   0x48e6..0x48f6  (16 bytes)
DATA_posturas_6:
	defb 064h,003h,069h,003h,06eh,003h,069h,003h,064h,003h,0feh,026h,06eh,027h,0deh,027h	; 48e6  d.i.n.i.d..&n'.'

; ----------------------------------------------------------------------
; DATOS posturas_10: Los dibujos del tipo 10
;   0x48f6..0x4902  (12 bytes)
DATA_posturas_10:
	defb 0bch,00ch,07eh,00eh,0bch,08ch,07eh,08eh,000h,010h,000h,090h	; 48f6  ..~...~.....

; ----------------------------------------------------------------------
; DATOS posturas_15: Los dibujos del tipo 15
;   0x4902..0x490c  (10 bytes)
DATA_posturas_15:
	defb 0f0h,0a2h,073h,083h,07bh,083h,073h,083h,0f0h,0a2h	; 4902  ..s.{.s...

; ----------------------------------------------------------------------
; DATOS posturas_14: Los dibujos del tipo 14
;   0x490c..0x4916  (10 bytes)
DATA_posturas_14:
	defb 0f0h,022h,073h,003h,07bh,003h,073h,003h,0f0h,022h	; 490c  ."s.{.s.."

; ----------------------------------------------------------------------
; DATOS posturas_7: Los dibujos del tipo 7
;   0x4916..0x491a  (4 bytes)
DATA_posturas_7:
	defb 04ch,005h,0c8h,004h	; 4916

; ----------------------------------------------------------------------
; DATOS posturas_8: Los dibujos del tipo 8
;   0x491a..0x491e  (4 bytes)
DATA_posturas_8:
	defb 00ah,005h,0c8h,004h	; 491a

; ----------------------------------------------------------------------
; DATOS posturas_9: Los dibujos del tipo 9
;   0x491e..0x4920  (2 bytes)
DATA_posturas_9:
	defb 08eh,005h	; 491e

; ----------------------------------------------------------------------
; DATOS posturas_16: Los dibujos del tipo 16
;   0x4920..0x4944  (36 bytes)
DATA_posturas_16:
	defb 083h,003h,095h,003h,0a7h,003h,095h,003h,083h,083h,095h,083h,0a7h,083h,095h,083h	; 4920  ................
	defb 0b9h,003h,0c6h,003h,0d3h,003h,0c6h,003h,0b9h,083h,0c6h,083h,0d3h,083h,0c6h,083h	; 4930  ................
	defb 0e0h,003h,0e0h,083h	; 4940

; ----------------------------------------------------------------------
; DATOS posturas_12: Los dibujos del tipo 12
;   0x4944..0x4948  (4 bytes)
DATA_posturas_12:
	defb 0beh,008h,0beh,088h	; 4944

; ----------------------------------------------------------------------
; DATOS posturas_20: Los dibujos del tipo 20
;   0x4948..0x495c  (20 bytes)
DATA_posturas_20:
	defb 049h,004h,056h,004h,063h,004h,056h,004h,049h,084h,056h,084h,063h,084h,056h,084h	; 4948  I.V.c.V.I.V.c.V.
	defb 070h,004h,070h,084h	; 4958

; ----------------------------------------------------------------------
; DATOS posturas_23: Los dibujos del tipo 23
;   0x495c..0x495e  (2 bytes)
DATA_posturas_23:
	defb 043h,003h	; 495c

; ----------------------------------------------------------------------
; DATOS posturas_13: Los dibujos del tipo 13
;   0x495e..0x4968  (10 bytes)
DATA_posturas_13:
	defb 0edh,003h,004h,004h,01bh,004h,004h,004h,032h,004h	; 495e  ........2.

; ----------------------------------------------------------------------
; DATOS posturas_18: Los dibujos del tipo 18
;   0x4968..0x496a  (2 bytes)
DATA_posturas_18:
	defb 044h,004h	; 4968

; ----------------------------------------------------------------------
; DATOS posturas_19: Los dibujos del tipo 19
;   0x496a..0x4976  (12 bytes)
DATA_posturas_19:
	defb 07dh,004h,08ah,004h,07dh,084h,08ah,084h,097h,004h,097h,084h	; 496a  }...}.......

; ----------------------------------------------------------------------
; DATOS posturas_24: Los dibujos del tipo 24
;   0x4976..0x497a  (4 bytes)
DATA_posturas_24:
	defb 0a4h,004h,0a4h,084h	; 4976

; ----------------------------------------------------------------------
; DATOS posturas_22: Los dibujos del tipo 22
;   0x497a..0x497e  (4 bytes)
DATA_posturas_22:
	defb 06ah,00ch,06ah,08ch	; 497a

; ----------------------------------------------------------------------
; DATOS posturas_27: Los dibujos del tipo 27
;   0x497e..0x4980  (2 bytes)
DATA_posturas_27:
	defb 0bbh,004h	; 497e

; ----------------------------------------------------------------------
; DATOS posturas_28: Los dibujos del tipo 28
;   0x4980..0x4982  (2 bytes)
DATA_posturas_28:
	defb 090h,029h	; 4980

; ----------------------------------------------------------------------
; DATOS restos_4982: Nadie lo lee
;   0x4982..0x4984  (2 bytes)
DATA_restos_4982:
	defb 07dh,004h	; 4982

; ----------------------------------------------------------------------
; DATOS colores_de_cada_tipo: El color de cada tipo de ficha; 0, el de la zona
;   0x4984..0x49a1  (29 bytes)
DATA_colores_de_cada_tipo:
	defb 0b0h,070h,0b0h,000h,000h,000h,000h,070h,070h,070h,000h,0b0h,0b0h,070h,070h,070h	; 4984  .p.....ppp...ppp
	defb 000h,0b0h,070h,0b0h,000h,0b0h,000h,000h,000h,0b0h,000h,0b0h,000h	; 4994  ..p..........

; ----------------------------------------------------------------------
; DATOS teclas: Fila, tecla y mando, de tres en tres: parar, abandonar,
;   direcciones y disparo
;   0x49a1..0x49c9  (40 bytes)
DATA_teclas:
	defb 00dh,020h,007h,080h,010h,007h,040h,080h,007h,020h,008h,007h,020h,001h,008h,010h	; 49a1  . ....@.. .. ...
	defb 020h,004h,008h,010h,004h,004h,040h,002h,002h,040h,004h,001h,080h,008h,008h,010h	; 49b1   .....@..@......
	defb 008h,004h,040h,008h,002h,020h,008h,001h	; 49c1  ..@.. ..

; ----------------------------------------------------------------------
; DATOS medidas: Alto y ancho de cada tipo, para los choques; el ogro cambia
;   el suyo
;   0x49c9..0x4a03  (58 bytes)
DATA_medidas:
	defb 028h,018h,010h,018h,010h,018h,000h,000h,000h,000h,000h,000h,000h,000h,010h,010h	; 49c9  (...............
	defb 010h,010h,010h,010h,000h,000h,020h,038h,008h,020h,048h,028h,020h,010h,020h,010h	; 49d9  ...... 8. H( . .
	defb 000h,000h,020h,028h,010h,010h,028h,018h,000h,000h,028h,018h,008h,028h,018h,008h	; 49e9  .. (..(...(..(..
	defb 000h,000h,018h,038h,010h,010h,010h,010h,030h,018h	; 49f9  ...8....0.

; ----------------------------------------------------------------------
; DATOS orden_de_cada_tipo: Lo que se suma a la Y de los pies de cada tipo:
;   quien tapa a quien
;   0x4a03..0x4a20  (29 bytes)
DATA_orden_de_cada_tipo:
	defb 005h,004h,004h,000h,0ffh,000h,000h,001h,001h,001h,000h,064h,0ffh,032h,0ffh,0ffh	; 4a03  ...........d.2..
	defb 000h,064h,032h,064h,000h,004h,0ffh,000h,000h,064h,0ffh,0ffh,064h	; 4a13  .d2d.....d..d

; ----------------------------------------------------------------------
; DATOS niveles: Diez bytes por nivel: fichas, capas, tope por la derecha,
;   obstaculos y salidas
;   0x4a20..0x4a3e  (30 bytes)
DATA_niveles:
	defb 05eh,04ah,0f6h,04ch,0f8h,006h,008h,076h,09dh,077h,095h,04ah,0fch,04ch,0c8h,006h	; 4a20  ^J.L...v.w.J.L..
	defb 09ah,076h,0a2h,077h,0f0h,04ah,002h,04dh,008h,007h,042h,077h,0abh,077h	; 4a30  .v.w.J.M..Bw.w

; ----------------------------------------------------------------------
; DATOS quien_lleva_los_objetos: Las seis fichas que sueltan un objeto de los
;   seis
;   0x4a3e..0x4a4a  (12 bytes)
DATA_quien_lleva_los_objetos:
	defb 064h,04ah,076h,04ah,0c5h,04ah,0cbh,04ah,014h,04bh,038h,04bh	; 4a3e  dJvJ.J.J.K8K

; ----------------------------------------------------------------------
; DATOS fichas_4A4A: 1 fichas: tipo, lo que suelta y cuantos salen, Y y X
;   0x4a4a..0x4a51  (7 bytes)
DATA_fichas_4A4A:
	defb 000h,000h,058h,000h,030h,000h,0ffh	; 4a4a

; ----------------------------------------------------------------------
; DATOS fichas_4A51: 2 fichas: tipo, lo que suelta y cuantos salen, Y y X
;   0x4a51..0x4a5e  (13 bytes)
DATA_fichas_4A51:
	defb 003h,000h,0cch,000h,074h,000h,004h,000h,0ech,000h,084h,001h,0ffh	; 4a51  ....t........

; ----------------------------------------------------------------------
; DATOS fichas_4A5E: 9 fichas: tipo, lo que suelta y cuantos salen, Y y X
;   0x4a5e..0x4a95  (55 bytes)
DATA_fichas_4A5E:
	defb 014h,004h,058h,000h,078h,001h,00ah,094h,060h,000h,0e8h,001h,014h,006h,058h,000h	; 4a5e  ..X.x...`.....X.
	defb 098h,002h,00ah,005h,060h,000h,040h,003h,00ah,096h,060h,000h,068h,004h,00eh,000h	; 4a6e  ....`.@...`.h...
	defb 038h,000h,0d8h,003h,00fh,000h,038h,000h,0f8h,003h,010h,053h,060h,000h,000h,005h	; 4a7e  8.....8....S`...
	defb 00dh,048h,038h,000h,0c8h,005h,0ffh	; 4a8e

; ----------------------------------------------------------------------
; DATOS fichas_4A95: 15 fichas: tipo, lo que suelta y cuantos salen, Y y X
;   0x4a95..0x4af0  (91 bytes)
DATA_fichas_4A95:
	defb 00eh,000h,038h,000h,0b8h,001h,00fh,000h,038h,000h,0d8h,001h,00eh,000h,038h,000h	; 4a95  ..8.....8.....8.
	defb 0f8h,001h,00fh,000h,038h,000h,018h,002h,00eh,000h,038h,000h,0a0h,004h,00fh,000h	; 4aa5  ....8.....8.....
	defb 038h,000h,0c0h,004h,00eh,000h,038h,000h,030h,005h,00fh,000h,038h,000h,050h,005h	; 4ab5  8.....8.0...8.P.
	defb 014h,094h,058h,000h,0b0h,001h,014h,096h,058h,000h,020h,004h,018h,002h,030h,000h	; 4ac5  ..X.....X. ...0.
	defb 0a8h,001h,018h,002h,030h,000h,050h,004h,010h,003h,060h,000h,0a0h,002h,010h,053h	; 4ad5  ....0.P...`....S
	defb 060h,000h,000h,005h,00dh,048h,038h,000h,0c8h,005h,0ffh	; 4ae5  `....H8....

; ----------------------------------------------------------------------
; DATOS fichas_4AF0: 13 fichas: tipo, lo que suelta y cuantos salen, Y y X
;   0x4af0..0x4b3f  (79 bytes)
DATA_fichas_4AF0:
	defb 00eh,000h,038h,000h,080h,004h,00fh,000h,038h,000h,0a0h,004h,00eh,000h,038h,000h	; 4af0  ..8.....8.....8.
	defb 0e0h,004h,00fh,000h,038h,000h,000h,005h,00eh,000h,038h,000h,040h,005h,00fh,000h	; 4b00  ....8.....8.@...
	defb 038h,000h,060h,005h,014h,094h,058h,000h,030h,001h,00ah,006h,060h,000h,0e0h,001h	; 4b10  8.`...X.0...`...
	defb 010h,003h,060h,000h,070h,002h,018h,003h,030h,000h,038h,004h,014h,064h,058h,000h	; 4b20  ..`.p...0.8..dX.
	defb 0f8h,004h,01bh,000h,070h,000h,048h,006h,013h,09fh,040h,000h,0a8h,006h,0ffh	; 4b30  ....p.H...@....

; ----------------------------------------------------------------------
; DATOS pasos_anda: Cuanto dura cada postura, y de cual a cual, mirando a cada
;   lado
;   0x4b3f..0x4b4a  (11 bytes)
DATA_pasos_anda:
	defb 000h,000h,003h,004h,007h,009h,009h,00bh,00bh,010h,008h	; 4b3f  ...........

; ----------------------------------------------------------------------
; DATOS pasos_heroe_agachado: Cuanto dura cada postura, y de cual a cual,
;   mirando a cada lado
;   0x4b4a..0x4b4b  (1 bytes)
DATA_pasos_heroe_agachado:
	defb 000h	; 4b4a

; ----------------------------------------------------------------------
; DATOS curva_de_salto: Lo que sube el heroe
;   0x4b4b..0x4b4d  (2 bytes)
DATA_curva_de_salto:
	defb 008h,008h	; 4b4b

; ----------------------------------------------------------------------
; DATOS curva_de_salto_2: Lo que sube el heroe corriendo
;   0x4b4d..0x4b4f  (2 bytes)
DATA_curva_de_salto_2:
	defb 00ah,00ah	; 4b4d

; ----------------------------------------------------------------------
; DATOS curva_de_salto_3: Las posturas del salto y lo que avanza
;   0x4b4f..0x4b59  (10 bytes)
DATA_curva_de_salto_3:
	defb 000h,009h,009h,00bh,00bh,009h,009h,00bh,00bh,010h	; 4b4f  ..........

; ----------------------------------------------------------------------
; DATOS empujon: Lo que dura el empujon de un golpe
;   0x4b59..0x4b5a  (1 bytes)
DATA_empujon:
	defb 010h	; 4b59

; ----------------------------------------------------------------------
; DATOS pasos_dispara_de_pie: Cuanto dura cada postura, y de cual a cual,
;   mirando a cada lado
;   0x4b5a..0x4b5f  (5 bytes)
DATA_pasos_dispara_de_pie:
	defb 000h,00ch,00ch,00dh,00dh	; 4b5a

; ----------------------------------------------------------------------
; DATOS pasos_heroe_agachado_2: Cuanto dura cada postura, y de cual a cual,
;   mirando a cada lado
;   0x4b5f..0x4b64  (5 bytes)
DATA_pasos_heroe_agachado_2:
	defb 000h,00eh,00eh,00fh,00fh	; 4b5f

; ----------------------------------------------------------------------
; DATOS suelta_pon_el_arma: Lo que suelta: Y, X, velocidad en Y y en X, tipo y
;   postura
;   0x4b64..0x4b6a  (6 bytes)
DATA_suelta_pon_el_arma:
	defb 008h,00ch,0fch,014h,001h,000h	; 4b64

; ----------------------------------------------------------------------
; DATOS suelta_pon_el_arma_2: Lo que suelta: Y, X, velocidad en Y y en X, tipo
;   y postura
;   0x4b6a..0x4b70  (6 bytes)
DATA_suelta_pon_el_arma_2:
	defb 008h,0f8h,0fch,0ech,001h,000h	; 4b6a

; ----------------------------------------------------------------------
; DATOS pasos_arma_recta: Cuanto dura cada postura, y de cual a cual, mirando
;   a cada lado
;   0x4b70..0x4b75  (5 bytes)
DATA_pasos_arma_recta:
	defb 000h,000h,000h,001h,001h	; 4b70

; ----------------------------------------------------------------------
; DATOS pasos_arma_recta_2: Cuanto dura cada postura, y de cual a cual,
;   mirando a cada lado
;   0x4b75..0x4b7a  (5 bytes)
DATA_pasos_arma_recta_2:
	defb 000h,002h,002h,003h,003h	; 4b75

; ----------------------------------------------------------------------
; DATOS pasos_arma_recta_3: Cuanto dura cada postura, y de cual a cual,
;   mirando a cada lado
;   0x4b7a..0x4b7f  (5 bytes)
DATA_pasos_arma_recta_3:
	defb 000h,008h,00bh,004h,007h	; 4b7a

; ----------------------------------------------------------------------
; DATOS tramos_letrero_press_fire: Tramos: cuantas imagenes, velocidad en Y y
;   en X
;   0x4b7f..0x4b83  (4 bytes)
DATA_tramos_letrero_press_fire:
	defb 028h,000h,0f8h,0ffh	; 4b7f

; ----------------------------------------------------------------------
; DATOS pasos_el_final_del_heroe: Cuanto dura cada postura, y de cual a cual,
;   mirando a cada lado
;   0x4b83..0x4b88  (5 bytes)
DATA_pasos_el_final_del_heroe:
	defb 000h,000h,004h,000h,004h	; 4b83

; ----------------------------------------------------------------------
; DATOS pasos_nube_sin_nada: Cuanto dura cada postura, y de cual a cual,
;   mirando a cada lado
;   0x4b88..0x4b8b  (3 bytes)
DATA_pasos_nube_sin_nada:
	defb 000h,005h,007h	; 4b88

; ----------------------------------------------------------------------
; DATOS tramos_nube_que_sube: Tramos: cuantas imagenes, velocidad en Y y en X
;   0x4b8b..0x4b8f  (4 bytes)
DATA_tramos_nube_que_sube:
	defb 014h,0e8h,0e8h,0ffh	; 4b8b

; ----------------------------------------------------------------------
; DATOS pasos_ogro_avanza: Cuanto dura cada postura, y de cual a cual, mirando
;   a cada lado
;   0x4b8f..0x4b9a  (11 bytes)
DATA_pasos_ogro_avanza:
	defb 000h,000h,003h,000h,003h,000h,003h,000h,003h,008h,008h	; 4b8f  ...........

; ----------------------------------------------------------------------
; DATOS cadena_bola_sale: De que cuelga: cuantas piezas, y a que parte del
;   camino va cada una
;   0x4b9a..0x4ba5  (11 bytes)
DATA_cadena_bola_sale:
	defb 004h,028h,020h,01ah,0c0h,00eh,040h,000h,000h,040h,040h	; 4b9a  .( ...@..@@

; ----------------------------------------------------------------------
; DATOS suelta_ogro_lanza_la_bola: Lo que suelta: Y, X, velocidad en Y y en X,
;   tipo y postura
;   0x4ba5..0x4bab  (6 bytes)
DATA_suelta_ogro_lanza_la_bola:
	defb 01ch,0e4h,000h,000h,012h,000h	; 4ba5

; ----------------------------------------------------------------------
; DATOS tramos_bola_va: Tramos: cuantas imagenes, velocidad en Y y en X
;   0x4bab..0x4baf  (4 bytes)
DATA_tramos_bola_va:
	defb 002h,000h,018h,0ffh	; 4bab

; ----------------------------------------------------------------------
; DATOS suelta_un_perro: Lo que suelta: Y, X, velocidad en Y y en X, tipo y
;   postura
;   0x4baf..0x4bb5  (6 bytes)
DATA_suelta_un_perro:
	defb 000h,000h,000h,000h,00bh,000h	; 4baf

; ----------------------------------------------------------------------
; DATOS pasos_perro_corre: Cuanto dura cada postura, y de cual a cual, mirando
;   a cada lado
;   0x4bb5..0x4bc0  (11 bytes)
DATA_pasos_perro_corre:
	defb 000h,002h,003h,000h,001h,002h,003h,000h,001h,010h,010h	; 4bb5  ...........

; ----------------------------------------------------------------------
; DATOS pasos_perro_salta: Cuanto dura cada postura, y de cual a cual, mirando
;   a cada lado
;   0x4bc0..0x4bcb  (11 bytes)
DATA_pasos_perro_salta:
	defb 000h,005h,005h,004h,004h,005h,005h,004h,004h,010h,010h	; 4bc0  ...........

; ----------------------------------------------------------------------
; DATOS pasos_brazo_se_mueve: Cuanto dura cada postura, y de cual a cual,
;   mirando a cada lado
;   0x4bcb..0x4bce  (3 bytes)
DATA_pasos_brazo_se_mueve:
	defb 000h,000h,004h	; 4bcb

; ----------------------------------------------------------------------
; DATOS suelta_golpe_del_brazo: Lo que suelta: Y, X, velocidad en Y y en X,
;   tipo y postura
;   0x4bce..0x4bd4  (6 bytes)
DATA_suelta_golpe_del_brazo:
	defb 018h,000h,000h,000h,006h,000h	; 4bce

; ----------------------------------------------------------------------
; DATOS tramos_dragon_entra: Tramos: cuantas imagenes, velocidad en Y y en X
;   0x4bd4..0x4bde  (10 bytes)
DATA_tramos_dragon_entra:
	defb 028h,008h,008h,008h,004h,008h,004h,000h,000h,0ffh	; 4bd4  (.........

; ----------------------------------------------------------------------
; DATOS tramos_dragon_baila: Tramos: cuantas imagenes, velocidad en Y y en X
;   0x4bde..0x4bf7  (25 bytes)
DATA_tramos_dragon_baila:
	defb 008h,0fch,000h,002h,000h,000h,00ch,0ffh,0f8h,03ch,000h,000h,00ch,001h,008h,012h	; 4bde  .........<......
	defb 004h,000h,008h,004h,000h,004h,000h,000h,0ffh	; 4bee  .........

; ----------------------------------------------------------------------
; DATOS tramos_dragon_espera: Tramos: cuantas imagenes, velocidad en Y y en X
;   0x4bf7..0x4c28  (49 bytes)
DATA_tramos_dragon_espera:
	defb 008h,004h,008h,008h,0fch,0f8h,008h,004h,0f8h,008h,0fch,008h,008h,008h,00ch,008h	; 4bf7  ................
	defb 0f8h,0f4h,008h,008h,0f4h,008h,0f8h,00ch,008h,00ch,010h,008h,0f4h,0f0h,008h,00ch	; 4c07  ................
	defb 0f0h,008h,0f4h,010h,008h,008h,00ch,008h,0f8h,0f4h,008h,008h,0f4h,008h,0f8h,00ch	; 4c17  ................
	defb 0ffh	; 4c27

; ----------------------------------------------------------------------
; DATOS tramos_dragon_espera_2: Tramos: cuantas imagenes, velocidad en Y y en
;   X
;   0x4c28..0x4c2f  (7 bytes)
DATA_tramos_dragon_espera_2:
	defb 008h,0fch,000h,00ah,0fch,000h,0ffh	; 4c28

; ----------------------------------------------------------------------
; DATOS cadena_dragon_entra: De que cuelga: cuantas piezas, y a que parte del
;   camino va cada una
;   0x4c2f..0x4c3e  (15 bytes)
DATA_cadena_dragon_entra:
	defb 007h,020h,040h,0a0h,040h,0c0h,000h,0a0h,0c0h,020h,0c0h,040h,000h,000h,000h	; 4c2f  . @.@.... .@...

; ----------------------------------------------------------------------
; DATOS tramos_dragon_su_curva: Tramos: cuantas imagenes, velocidad en Y y en
;   X
;   0x4c3e..0x4c4d  (15 bytes)
DATA_tramos_dragon_su_curva:
	defb 007h,040h,0c0h,02ah,0a0h,015h,090h,095h,090h,0aah,0a0h,0c0h,0c0h,000h,000h	; 4c3e  .@.*...........

; ----------------------------------------------------------------------
; DATOS cadena_muere_esta_ficha: De que cuelga: cuantas piezas, y a que parte
;   del camino va cada una
;   0x4c4d..0x4c60  (19 bytes)
DATA_cadena_muere_esta_ficha:
	defb 008h,020h,008h,020h,038h,0c0h,038h,0a0h,040h,000h,040h,0c0h,008h,0a0h,000h,000h	; 4c4d  . . 8.8.@.@.....
	defb 000h,000h,000h	; 4c5d

; ----------------------------------------------------------------------
; DATOS cadena_revienta_todo: De que cuelga: cuantas piezas, y a que parte del
;   camino va cada una
;   0x4c60..0x4c6b  (11 bytes)
DATA_cadena_revienta_todo:
	defb 004h,040h,02dh,095h,02fh,035h,010h,0aah,012h,01ch,040h	; 4c60  .@-./5....@

; ----------------------------------------------------------------------
; DATOS cadena_humo_que_sube: De que cuelga: cuantas piezas, y a que parte del
;   camino va cada una
;   0x4c6b..0x4c78  (13 bytes)
DATA_cadena_humo_que_sube:
	defb 005h,040h,02dh,095h,02fh,035h,010h,0aah,012h,000h,000h,01ch,040h	; 4c6b  .@-./5......@

; ----------------------------------------------------------------------
; DATOS suelta_tres_duendes: Lo que suelta: Y, X, velocidad en Y y en X, tipo
;   y postura
;   0x4c78..0x4c7e  (6 bytes)
DATA_suelta_tres_duendes:
	defb 000h,000h,000h,000h,011h,000h	; 4c78

; ----------------------------------------------------------------------
; DATOS pasos_postura_del_duende: Cuanto dura cada postura, y de cual a cual,
;   mirando a cada lado
;   0x4c7e..0x4c89  (11 bytes)
DATA_pasos_postura_del_duende:
	defb 000h,004h,007h,000h,003h,004h,007h,000h,003h,008h,008h	; 4c7e  ...........

; ----------------------------------------------------------------------
; DATOS pasos_postura_del_duende_2: Cuanto dura cada postura, y de cual a
;   cual, mirando a cada lado
;   0x4c89..0x4c94  (11 bytes)
DATA_pasos_postura_del_duende_2:
	defb 000h,00ch,00fh,008h,00bh,00ch,00fh,008h,00bh,008h,008h	; 4c89  ...........

; ----------------------------------------------------------------------
; DATOS pasos_duende_tira: Cuanto dura cada postura, y de cual a cual, mirando
;   a cada lado
;   0x4c94..0x4c99  (5 bytes)
DATA_pasos_duende_tira:
	defb 000h,011h,011h,010h,010h	; 4c94

; ----------------------------------------------------------------------
; DATOS suelta_duende_tira: Lo que suelta: Y, X, velocidad en Y y en X, tipo y
;   postura
;   0x4c99..0x4c9f  (6 bytes)
DATA_suelta_duende_tira:
	defb 008h,000h,000h,000h,00ch,000h	; 4c99

; ----------------------------------------------------------------------
; DATOS pasos_baston_vuela: Cuanto dura cada postura, y de cual a cual,
;   mirando a cada lado
;   0x4c9f..0x4caa  (11 bytes)
DATA_pasos_baston_vuela:
	defb 000h,001h,001h,000h,000h,001h,001h,000h,000h,008h,018h	; 4c9f  ...........

; ----------------------------------------------------------------------
; DATOS suelta_un_arquero: Lo que suelta: Y, X, velocidad en Y y en X, tipo y
;   postura
;   0x4caa..0x4cb0  (6 bytes)
DATA_suelta_un_arquero:
	defb 000h,000h,000h,000h,015h,000h	; 4caa

; ----------------------------------------------------------------------
; DATOS pasos_arquero: Cuanto dura cada postura, y de cual a cual, mirando a
;   cada lado
;   0x4cb0..0x4cbb  (11 bytes)
DATA_pasos_arquero:
	defb 000h,004h,007h,000h,003h,004h,007h,000h,003h,008h,00ch	; 4cb0  ...........

; ----------------------------------------------------------------------
; DATOS pasos_arquero_2: Cuanto dura cada postura, y de cual a cual, mirando a
;   cada lado
;   0x4cbb..0x4cc0  (5 bytes)
DATA_pasos_arquero_2:
	defb 000h,009h,009h,008h,008h	; 4cbb

; ----------------------------------------------------------------------
; DATOS suelta_arquero: Lo que suelta: Y, X, velocidad en Y y en X, tipo y
;   postura
;   0x4cc0..0x4cc6  (6 bytes)
DATA_suelta_arquero:
	defb 000h,000h,0f8h,014h,016h,000h	; 4cc0

; ----------------------------------------------------------------------
; DATOS suelta_arquero_2: Lo que suelta: Y, X, velocidad en Y y en X, tipo y
;   postura
;   0x4cc6..0x4ccc  (6 bytes)
DATA_suelta_arquero_2:
	defb 000h,000h,0f8h,0ech,016h,000h	; 4cc6

; ----------------------------------------------------------------------
; DATOS pasos_flecha: Cuanto dura cada postura, y de cual a cual, mirando a
;   cada lado
;   0x4ccc..0x4cd1  (5 bytes)
DATA_pasos_flecha:
	defb 000h,001h,001h,000h,000h	; 4ccc

; ----------------------------------------------------------------------
; DATOS suelta_un_caballero: Lo que suelta: Y, X, velocidad en Y y en X, tipo
;   y postura
;   0x4cd1..0x4cd7  (6 bytes)
DATA_suelta_un_caballero:
	defb 000h,000h,000h,000h,019h,000h	; 4cd1

; ----------------------------------------------------------------------
; DATOS pasos_caballero_vuela: Cuanto dura cada postura, y de cual a cual,
;   mirando a cada lado
;   0x4cd7..0x4cdc  (5 bytes)
DATA_pasos_caballero_vuela:
	defb 000h,001h,001h,000h,000h	; 4cd7

; ----------------------------------------------------------------------
; DATOS pasos_encapuchado: Cuanto dura cada postura, y de cual a cual, mirando
;   a cada lado
;   0x4cdc..0x4ce1  (5 bytes)
DATA_pasos_encapuchado:
	defb 000h,002h,003h,000h,001h	; 4cdc

; ----------------------------------------------------------------------
; DATOS pasos_encapuchado_tira: Cuanto dura cada postura, y de cual a cual,
;   mirando a cada lado
;   0x4ce1..0x4ce6  (5 bytes)
DATA_pasos_encapuchado_tira:
	defb 000h,005h,005h,004h,004h	; 4ce1

; ----------------------------------------------------------------------
; DATOS suelta_encapuchado_tira: Lo que suelta: Y, X, velocidad en Y y en X,
;   tipo y postura
;   0x4ce6..0x4cec  (6 bytes)
DATA_suelta_encapuchado_tira:
	defb 008h,000h,000h,010h,01ah,000h	; 4ce6

; ----------------------------------------------------------------------
; DATOS pasos_anillo: Cuanto dura cada postura, y de cual a cual, mirando a
;   cada lado
;   0x4cec..0x4cf1  (5 bytes)
DATA_pasos_anillo:
	defb 000h,004h,007h,000h,003h	; 4cec

; ----------------------------------------------------------------------
; DATOS marca_aigor: AIGOR: la marca que se busca en 0x0080
;   0x4cf1..0x4cf6  (5 bytes)
DATA_marca_aigor:
	defb 041h,049h,047h,04fh,052h	; 4cf1

; ----------------------------------------------------------------------
; DATOS capas: Las tres del decorado, en cada uno de los tres niveles
;   0x4cf6..0x4d08  (18 bytes)
DATA_capas:
	defb 0aeh,05ah,0f0h,05ah,018h,063h,0d2h,05dh,01eh,05eh,018h,063h,001h,061h,04ah,061h	; 4cf6  .Z.Z.c.].^.c.aJa
	defb 018h,063h	; 4d06

; ----------------------------------------------------------------------
; DATOS dibujos: Los del decorado
;   0x4d08..0x4d84  (124 bytes)
DATA_dibujos:
	defb 0feh,030h,063h,031h,0c8h,031h,0edh,031h,015h,032h,02ah,032h,0e2h,032h,007h,033h	; 4d08  .0c1.1.1.2*2.2.3
	defb 01ch,033h,088h,034h,0adh,034h,02ah,035h,052h,035h,087h,035h,09ch,035h,0d1h,035h	; 4d18  .3.4.4*5R5.5.5.5
	defb 04eh,036h,083h,036h,005h,037h,03fh,037h,087h,037h,0ach,037h,0d1h,037h,006h,038h	; 4d28  N6.6.7?7.7.7.7.8
	defb 0beh,038h,0e6h,038h,032h,039h,0b7h,039h,03ch,03ah,0c1h,03ah,0e6h,03ah,0fbh,03ah	; 4d38  .8.829.9<:.:.:.:
	defb 060h,03bh,0a5h,03bh,039h,03ch,0beh,03ch,003h,03dh,088h,03dh,00dh,03eh,022h,03eh	; 4d48  `;.;9<.<.=.=.>">
	defb 047h,03eh,06ch,03eh,0dch,03eh,028h,03fh,03dh,03fh,052h,03fh,0c2h,03fh,0f7h,03fh	; 4d58  G>l>.>(?=?R?.?.?
	defb 03fh,040h,067h,040h,0b3h,040h,0ffh,040h,047h,041h,07ch,041h,0c1h,041h,0d6h,041h	; 4d68  ?@g@.@.@GA|A.A.A
	defb 01bh,042h,030h,042h,065h,042h,0d5h,042h,00ch,043h,021h,043h	; 4d78  .B0BeB.B.C!C

; ----------------------------------------------------------------------
; DATOS trozo_4D84: El dibujo 0, en X 1392 y linea 96
;   0x4d84..0x4d88  (4 bytes)
DATA_trozo_4D84:
	defb 000h,070h,005h,00ch	; 4d84

; ----------------------------------------------------------------------
; DATOS trozo_4D88: El dibujo 0, en X 872 y linea 96
;   0x4d88..0x4d8c  (4 bytes)
DATA_trozo_4D88:
	defb 000h,068h,003h,00ch	; 4d88

; ----------------------------------------------------------------------
; DATOS trozo_4D8C: El dibujo 0, en X 152 y linea 112, repetido
;   0x4d8c..0x4d92  (6 bytes)
DATA_trozo_4D8C:
	defb 000h,098h,080h,00eh,006h,004h	; 4d8c

; ----------------------------------------------------------------------
; DATOS trozo_4D92: El dibujo 0, en X 1472 y linea 112, repetido
;   0x4d92..0x4d98  (6 bytes)
DATA_trozo_4D92:
	defb 000h,0c0h,085h,00eh,00ch,004h	; 4d92

; ----------------------------------------------------------------------
; DATOS trozo_4D98: El dibujo 0, en X 824 y linea 112, repetido
;   0x4d98..0x4d9e  (6 bytes)
DATA_trozo_4D98:
	defb 000h,038h,083h,00eh,02ah,004h	; 4d98

; ----------------------------------------------------------------------
; DATOS trozo_4D9E: El dibujo 0, en X 248 y linea 112, repetido
;   0x4d9e..0x4da4  (6 bytes)
DATA_trozo_4D9E:
	defb 000h,0f8h,080h,00eh,012h,004h	; 4d9e

; ----------------------------------------------------------------------
; DATOS trozo_4DA4: El dibujo 0, en X 48 y linea 112, repetido
;   0x4da4..0x4daa  (6 bytes)
DATA_trozo_4DA4:
	defb 000h,030h,080h,00eh,00ch,002h	; 4da4

; ----------------------------------------------------------------------
; DATOS trozo_4DAA: El dibujo 0, en X 80 y linea 128
;   0x4daa..0x4dae  (4 bytes)
DATA_trozo_4DAA:
	defb 000h,050h,000h,010h	; 4daa

; ----------------------------------------------------------------------
; DATOS trozo_4DAE: El dibujo 27, en X 224 y linea 80, repetido
;   0x4dae..0x4db4  (6 bytes)
DATA_trozo_4DAE:
	defb 01bh,0e0h,080h,00ah,008h,004h	; 4dae

; ----------------------------------------------------------------------
; DATOS trozo_4DB4: El dibujo 34, en X 640 y linea 80
;   0x4db4..0x4db8  (4 bytes)
DATA_trozo_4DB4:
	defb 022h,080h,002h,00ah	; 4db4

; ----------------------------------------------------------------------
; DATOS trozo_4DB8: El dibujo 27, en X 480 y linea 80
;   0x4db8..0x4dbc  (4 bytes)
DATA_trozo_4DB8:
	defb 01bh,0e0h,001h,00ah	; 4db8

; ----------------------------------------------------------------------
; DATOS trozo_4DBC: El dibujo 27, en X 448 y linea 48, repetido
;   0x4dbc..0x4dc2  (6 bytes)
DATA_trozo_4DBC:
	defb 01bh,0c0h,081h,006h,008h,004h	; 4dbc

; ----------------------------------------------------------------------
; DATOS trozo_4DC2: El dibujo 27, en X 1056 y linea 16, repetido
;   0x4dc2..0x4dc8  (6 bytes)
DATA_trozo_4DC2:
	defb 01bh,020h,084h,002h,004h,00ch	; 4dc2

; ----------------------------------------------------------------------
; DATOS trozo_4DC8: El dibujo 26, en X 1656 y linea 48, repetido
;   0x4dc8..0x4dce  (6 bytes)
DATA_trozo_4DC8:
	defb 01ah,078h,086h,006h,008h,004h	; 4dc8

; ----------------------------------------------------------------------
; DATOS trozo_4DCE: El dibujo 27, en X 1624 y linea 80
;   0x4dce..0x4dd2  (4 bytes)
DATA_trozo_4DCE:
	defb 01bh,058h,006h,00ah	; 4dce

; ----------------------------------------------------------------------
; DATOS trozo_4DD2: El dibujo 27, en X 1688 y linea 16, repetido
;   0x4dd2..0x4dd8  (6 bytes)
DATA_trozo_4DD2:
	defb 01bh,098h,086h,002h,008h,004h	; 4dd2

; ----------------------------------------------------------------------
; DATOS trozo_4DD8: El dibujo 27, en X 1736 y linea 48, repetido
;   0x4dd8..0x4dde  (6 bytes)
DATA_trozo_4DD8:
	defb 01bh,0c8h,086h,006h,008h,004h	; 4dd8

; ----------------------------------------------------------------------
; DATOS trozo_4DDE: El dibujo 27, en X 1688 y linea 80, repetido
;   0x4dde..0x4de4  (6 bytes)
DATA_trozo_4DDE:
	defb 01bh,098h,086h,00ah,00ch,004h	; 4dde

; ----------------------------------------------------------------------
; DATOS trozo_4DE4: El dibujo 26, en X 416 y linea 16, repetido
;   0x4de4..0x4dea  (6 bytes)
DATA_trozo_4DE4:
	defb 01ah,0a0h,081h,002h,008h,004h	; 4de4

; ----------------------------------------------------------------------
; DATOS trozo_4DEA: El dibujo 26, en X 320 y linea 80
;   0x4dea..0x4dee  (4 bytes)
DATA_trozo_4DEA:
	defb 01ah,040h,001h,00ah	; 4dea

; ----------------------------------------------------------------------
; DATOS trozo_4DEE: El dibujo 27, en X 288 y linea 80
;   0x4dee..0x4df2  (4 bytes)
DATA_trozo_4DEE:
	defb 01bh,020h,001h,00ah	; 4dee

; ----------------------------------------------------------------------
; DATOS trozo_4DF2: El dibujo 27, en X 1640 y linea 112
;   0x4df2..0x4df6  (4 bytes)
DATA_trozo_4DF2:
	defb 01bh,068h,006h,00eh	; 4df2

; ----------------------------------------------------------------------
; DATOS trozo_4DF6: El dibujo 27, en X 1672 y linea 112, repetido
;   0x4df6..0x4dfc  (6 bytes)
DATA_trozo_4DF6:
	defb 01bh,088h,086h,00eh,010h,004h	; 4df6

; ----------------------------------------------------------------------
; DATOS trozo_4DFC: El dibujo 27, en X 576 y linea 16, repetido
;   0x4dfc..0x4e02  (6 bytes)
DATA_trozo_4DFC:
	defb 01bh,040h,082h,002h,008h,004h	; 4dfc

; ----------------------------------------------------------------------
; DATOS trozo_4E02: El dibujo 26, en X 320 y linea 16
;   0x4e02..0x4e06  (4 bytes)
DATA_trozo_4E02:
	defb 01ah,040h,001h,002h	; 4e02

; ----------------------------------------------------------------------
; DATOS trozo_4E06: El dibujo 27, en X 160 y linea 16
;   0x4e06..0x4e0a  (4 bytes)
DATA_trozo_4E06:
	defb 01bh,0a0h,000h,002h	; 4e06

; ----------------------------------------------------------------------
; DATOS trozo_4E0A: El dibujo 27, en X 352 y linea 16
;   0x4e0a..0x4e0e  (4 bytes)
DATA_trozo_4E0A:
	defb 01bh,060h,001h,002h	; 4e0a

; ----------------------------------------------------------------------
; DATOS trozo_4E0E: El dibujo 27, en X 224 y linea 48, repetido
;   0x4e0e..0x4e14  (6 bytes)
DATA_trozo_4E0E:
	defb 01bh,0e0h,080h,006h,008h,004h	; 4e0e

; ----------------------------------------------------------------------
; DATOS trozo_4E14: El dibujo 26, en X 224 y linea 16, repetido
;   0x4e14..0x4e1a  (6 bytes)
DATA_trozo_4E14:
	defb 01ah,0e0h,080h,002h,008h,004h	; 4e14

; ----------------------------------------------------------------------
; DATOS trozo_4E1A: El dibujo 24, en X 240 y linea 48
;   0x4e1a..0x4e1e  (4 bytes)
DATA_trozo_4E1A:
	defb 018h,0f0h,000h,006h	; 4e1a

; ----------------------------------------------------------------------
; DATOS trozo_4E1E: El dibujo 25, en X 232 y linea 32
;   0x4e1e..0x4e22  (4 bytes)
DATA_trozo_4E1E:
	defb 019h,0e8h,000h,004h	; 4e1e

; ----------------------------------------------------------------------
; DATOS trozo_4E22: El dibujo 26, en X 704 y linea 16
;   0x4e22..0x4e26  (4 bytes)
DATA_trozo_4E22:
	defb 01ah,0c0h,002h,002h	; 4e22

; ----------------------------------------------------------------------
; DATOS trozo_4E26: El dibujo 27, en X 416 y linea 48
;   0x4e26..0x4e2a  (4 bytes)
DATA_trozo_4E26:
	defb 01bh,0a0h,001h,006h	; 4e26

; ----------------------------------------------------------------------
; DATOS trozo_4E2A: El dibujo 24, en X 432 y linea 48
;   0x4e2a..0x4e2e  (4 bytes)
DATA_trozo_4E2A:
	defb 018h,0b0h,001h,006h	; 4e2a

; ----------------------------------------------------------------------
; DATOS trozo_4E2E: El dibujo 25, en X 424 y linea 32
;   0x4e2e..0x4e32  (4 bytes)
DATA_trozo_4E2E:
	defb 019h,0a8h,001h,004h	; 4e2e

; ----------------------------------------------------------------------
; DATOS trozo_4E32: El dibujo 27, en X 384 y linea 80
;   0x4e32..0x4e36  (4 bytes)
DATA_trozo_4E32:
	defb 01bh,080h,001h,00ah	; 4e32

; ----------------------------------------------------------------------
; DATOS trozo_4E36: El dibujo 26, en X 416 y linea 80
;   0x4e36..0x4e3a  (4 bytes)
DATA_trozo_4E36:
	defb 01ah,0a0h,001h,00ah	; 4e36

; ----------------------------------------------------------------------
; DATOS trozo_4E3A: El dibujo 27, en X 736 y linea 16, repetido
;   0x4e3a..0x4e40  (6 bytes)
DATA_trozo_4E3A:
	defb 01bh,0e0h,082h,002h,008h,004h	; 4e3a

; ----------------------------------------------------------------------
; DATOS trozo_4E40: El dibujo 27, en X 608 y linea 48
;   0x4e40..0x4e44  (4 bytes)
DATA_trozo_4E40:
	defb 01bh,060h,002h,006h	; 4e40

; ----------------------------------------------------------------------
; DATOS trozo_4E44: El dibujo 26, en X 608 y linea 16
;   0x4e44..0x4e48  (4 bytes)
DATA_trozo_4E44:
	defb 01ah,060h,002h,002h	; 4e44

; ----------------------------------------------------------------------
; DATOS trozo_4E48: El dibujo 24, en X 624 y linea 48
;   0x4e48..0x4e4c  (4 bytes)
DATA_trozo_4E48:
	defb 018h,070h,002h,006h	; 4e48

; ----------------------------------------------------------------------
; DATOS trozo_4E4C: El dibujo 27, en X 576 y linea 80
;   0x4e4c..0x4e50  (4 bytes)
DATA_trozo_4E4C:
	defb 01bh,040h,002h,00ah	; 4e4c

; ----------------------------------------------------------------------
; DATOS trozo_4E50: El dibujo 26, en X 576 y linea 48
;   0x4e50..0x4e54  (4 bytes)
DATA_trozo_4E50:
	defb 01ah,040h,002h,006h	; 4e50

; ----------------------------------------------------------------------
; DATOS trozo_4E54: El dibujo 26, en X 608 y linea 80
;   0x4e54..0x4e58  (4 bytes)
DATA_trozo_4E54:
	defb 01ah,060h,002h,00ah	; 4e54

; ----------------------------------------------------------------------
; DATOS trozo_4E58: El dibujo 27, en X 672 y linea 16
;   0x4e58..0x4e5c  (4 bytes)
DATA_trozo_4E58:
	defb 01bh,0a0h,002h,002h	; 4e58

; ----------------------------------------------------------------------
; DATOS trozo_4E5C: El dibujo 27, en X 672 y linea 80, repetido
;   0x4e5c..0x4e62  (6 bytes)
DATA_trozo_4E5C:
	defb 01bh,0a0h,082h,00ah,008h,004h	; 4e5c

; ----------------------------------------------------------------------
; DATOS trozo_4E62: El dibujo 26, en X 640 y linea 16, repetido
;   0x4e62..0x4e68  (6 bytes)
DATA_trozo_4E62:
	defb 01ah,080h,082h,002h,004h,008h	; 4e62

; ----------------------------------------------------------------------
; DATOS trozo_4E68: El dibujo 27, en X 928 y linea 16
;   0x4e68..0x4e6c  (4 bytes)
DATA_trozo_4E68:
	defb 01bh,0a0h,003h,002h	; 4e68

; ----------------------------------------------------------------------
; DATOS trozo_4E6C: El dibujo 29, en X 920 y linea 16, repetido
;   0x4e6c..0x4e72  (6 bytes)
DATA_trozo_4E6C:
	defb 01dh,098h,083h,002h,001h,00ch	; 4e6c

; ----------------------------------------------------------------------
; DATOS trozo_4E72: El dibujo 26, en X 960 y linea 16
;   0x4e72..0x4e76  (4 bytes)
DATA_trozo_4E72:
	defb 01ah,0c0h,003h,002h	; 4e72

; ----------------------------------------------------------------------
; DATOS trozo_4E76: El dibujo 26, en X 960 y linea 80
;   0x4e76..0x4e7a  (4 bytes)
DATA_trozo_4E76:
	defb 01ah,0c0h,003h,00ah	; 4e76

; ----------------------------------------------------------------------
; DATOS trozo_4E7A: El dibujo 30, en X 912 y linea 96
;   0x4e7a..0x4e7e  (4 bytes)
DATA_trozo_4E7A:
	defb 01eh,090h,003h,00ch	; 4e7a

; ----------------------------------------------------------------------
; DATOS trozo_4E7E: El dibujo 28, en X 824 y linea 32, repetido
;   0x4e7e..0x4e84  (6 bytes)
DATA_trozo_4E7E:
	defb 01ch,038h,083h,004h,00ch,008h	; 4e7e

; ----------------------------------------------------------------------
; DATOS trozo_4E84: El dibujo 31, en X 880 y linea 32
;   0x4e84..0x4e88  (4 bytes)
DATA_trozo_4E84:
	defb 01fh,070h,003h,004h	; 4e84

; ----------------------------------------------------------------------
; DATOS trozo_4E88: El dibujo 32, en X 1104 y linea 56, repetido
;   0x4e88..0x4e8e  (6 bytes)
DATA_trozo_4E88:
	defb 020h,050h,084h,007h,002h,008h	; 4e88

; ----------------------------------------------------------------------
; DATOS trozo_4E8E: El dibujo 0, en X 1152 y linea 96
;   0x4e8e..0x4e92  (4 bytes)
DATA_trozo_4E8E:
	defb 000h,080h,004h,00ch	; 4e8e

; ----------------------------------------------------------------------
; DATOS trozo_4E92: El dibujo 29, en X 1440 y linea 16, repetido
;   0x4e92..0x4e98  (6 bytes)
DATA_trozo_4E92:
	defb 01dh,0a0h,085h,002h,001h,00ch	; 4e92

; ----------------------------------------------------------------------
; DATOS trozo_4E98: El dibujo 30, en X 1432 y linea 96
;   0x4e98..0x4e9c  (4 bytes)
DATA_trozo_4E98:
	defb 01eh,098h,005h,00ch	; 4e98

; ----------------------------------------------------------------------
; DATOS trozo_4E9C: El dibujo 28, en X 1152 y linea 32, repetido
;   0x4e9c..0x4ea2  (6 bytes)
DATA_trozo_4E9C:
	defb 01ch,080h,084h,004h,024h,008h	; 4e9c

; ----------------------------------------------------------------------
; DATOS trozo_4EA2: El dibujo 31, en X 1200 y linea 32
;   0x4ea2..0x4ea6  (4 bytes)
DATA_trozo_4EA2:
	defb 01fh,0b0h,004h,004h	; 4ea2

; ----------------------------------------------------------------------
; DATOS trozo_4EA6: El dibujo 31, en X 1328 y linea 32
;   0x4ea6..0x4eaa  (4 bytes)
DATA_trozo_4EA6:
	defb 01fh,030h,005h,004h	; 4ea6

; ----------------------------------------------------------------------
; DATOS trozo_4EAA: El dibujo 32, en X 1472 y linea 56, repetido
;   0x4eaa..0x4eb0  (6 bytes)
DATA_trozo_4EAA:
	defb 020h,0c0h,085h,007h,002h,008h	; 4eaa

; ----------------------------------------------------------------------
; DATOS trozo_4EB0: El dibujo 27, en X 1496 y linea 80
;   0x4eb0..0x4eb4  (4 bytes)
DATA_trozo_4EB0:
	defb 01bh,0d8h,005h,00ah	; 4eb0

; ----------------------------------------------------------------------
; DATOS trozo_4EB4: El dibujo 27, en X 1528 y linea 48
;   0x4eb4..0x4eb8  (4 bytes)
DATA_trozo_4EB4:
	defb 01bh,0f8h,005h,006h	; 4eb4

; ----------------------------------------------------------------------
; DATOS trozo_4EB8: El dibujo 27, en X 1560 y linea 80
;   0x4eb8..0x4ebc  (4 bytes)
DATA_trozo_4EB8:
	defb 01bh,018h,006h,00ah	; 4eb8

; ----------------------------------------------------------------------
; DATOS trozo_4EBC: El dibujo 27, en X 1592 y linea 48
;   0x4ebc..0x4ec0  (4 bytes)
DATA_trozo_4EBC:
	defb 01bh,038h,006h,006h	; 4ebc

; ----------------------------------------------------------------------
; DATOS trozo_4EC0: El dibujo 27, en X 1496 y linea 16
;   0x4ec0..0x4ec4  (4 bytes)
DATA_trozo_4EC0:
	defb 01bh,0d8h,005h,002h	; 4ec0

; ----------------------------------------------------------------------
; DATOS trozo_4EC4: El dibujo 26, en X 1528 y linea 16
;   0x4ec4..0x4ec8  (4 bytes)
DATA_trozo_4EC4:
	defb 01ah,0f8h,005h,002h	; 4ec4

; ----------------------------------------------------------------------
; DATOS trozo_4EC8: El dibujo 26, en X 1592 y linea 16, repetido
;   0x4ec8..0x4ece  (6 bytes)
DATA_trozo_4EC8:
	defb 01ah,038h,086h,002h,008h,004h	; 4ec8

; ----------------------------------------------------------------------
; DATOS trozo_4ECE: El dibujo 26, en X 352 y linea 80
;   0x4ece..0x4ed2  (4 bytes)
DATA_trozo_4ECE:
	defb 01ah,060h,001h,00ah	; 4ece

; ----------------------------------------------------------------------
; DATOS trozo_4ED2: El dibujo 26, en X 392 y linea 48
;   0x4ed2..0x4ed6  (4 bytes)
DATA_trozo_4ED2:
	defb 01ah,088h,001h,006h	; 4ed2

; ----------------------------------------------------------------------
; DATOS trozo_4ED6: El dibujo 33, en X 192 y linea 48
;   0x4ed6..0x4eda  (4 bytes)
DATA_trozo_4ED6:
	defb 021h,0c0h,000h,006h	; 4ed6

; ----------------------------------------------------------------------
; DATOS trozo_4EDA: El dibujo 32, en X 0 y linea 16, repetido
;   0x4eda..0x4ee0  (6 bytes)
DATA_trozo_4EDA:
	defb 020h,000h,080h,002h,002h,010h	; 4eda

; ----------------------------------------------------------------------
; DATOS trozo_4EE0: El dibujo 28, en X 64 y linea 32, repetido
;   0x4ee0..0x4ee6  (6 bytes)
DATA_trozo_4EE0:
	defb 01ch,040h,080h,004h,008h,008h	; 4ee0

; ----------------------------------------------------------------------
; DATOS trozo_4EE6: El dibujo 0, en X 32 y linea 128
;   0x4ee6..0x4eea  (4 bytes)
DATA_trozo_4EE6:
	defb 000h,020h,000h,010h	; 4ee6

; ----------------------------------------------------------------------
; DATOS trozo_4EEA: El dibujo 29, en X 120 y linea 16, repetido
;   0x4eea..0x4ef0  (6 bytes)
DATA_trozo_4EEA:
	defb 01dh,078h,080h,002h,001h,00ch	; 4eea

; ----------------------------------------------------------------------
; DATOS trozo_4EF0: El dibujo 31, en X 80 y linea 32
;   0x4ef0..0x4ef4  (4 bytes)
DATA_trozo_4EF0:
	defb 01fh,050h,000h,004h	; 4ef0

; ----------------------------------------------------------------------
; DATOS trozo_4EF4: El dibujo 30, en X 112 y linea 96
;   0x4ef4..0x4ef8  (4 bytes)
DATA_trozo_4EF4:
	defb 01eh,070h,000h,00ch	; 4ef4

; ----------------------------------------------------------------------
; DATOS trozo_4EF8: El dibujo 36, en X 992 y linea 48
;   0x4ef8..0x4efc  (4 bytes)
DATA_trozo_4EF8:
	defb 024h,0e0h,003h,006h	; 4ef8

; ----------------------------------------------------------------------
; DATOS trozo_4EFC: El dibujo 37, en X 992 y linea 80
;   0x4efc..0x4f00  (4 bytes)
DATA_trozo_4EFC:
	defb 025h,0e0h,003h,00ah	; 4efc

; ----------------------------------------------------------------------
; DATOS trozo_4F00: El dibujo 34, en X 344 y linea 48
;   0x4f00..0x4f04  (4 bytes)
DATA_trozo_4F00:
	defb 022h,058h,001h,006h	; 4f00

; ----------------------------------------------------------------------
; DATOS trozo_4F04: El dibujo 34, en X 384 y linea 16
;   0x4f04..0x4f08  (4 bytes)
DATA_trozo_4F04:
	defb 022h,080h,001h,002h	; 4f04

; ----------------------------------------------------------------------
; DATOS trozo_4F08: El dibujo 34, en X 192 y linea 80
;   0x4f08..0x4f0c  (4 bytes)
DATA_trozo_4F08:
	defb 022h,0c0h,000h,00ah	; 4f08

; ----------------------------------------------------------------------
; DATOS trozo_4F0C: El dibujo 34, en X 288 y linea 16
;   0x4f0c..0x4f10  (4 bytes)
DATA_trozo_4F0C:
	defb 022h,020h,001h,002h	; 4f0c

; ----------------------------------------------------------------------
; DATOS trozo_4F10: El dibujo 34, en X 192 y linea 16
;   0x4f10..0x4f14  (4 bytes)
DATA_trozo_4F10:
	defb 022h,0c0h,000h,002h	; 4f10

; ----------------------------------------------------------------------
; DATOS trozo_4F14: El dibujo 34, en X 160 y linea 48
;   0x4f14..0x4f18  (4 bytes)
DATA_trozo_4F14:
	defb 022h,0a0h,000h,006h	; 4f14

; ----------------------------------------------------------------------
; DATOS trozo_4F18: El dibujo 27, en X 160 y linea 80
;   0x4f18..0x4f1c  (4 bytes)
DATA_trozo_4F18:
	defb 01bh,0a0h,000h,00ah	; 4f18

; ----------------------------------------------------------------------
; DATOS trozo_4F1C: El dibujo 34, en X 1592 y linea 80
;   0x4f1c..0x4f20  (4 bytes)
DATA_trozo_4F1C:
	defb 022h,038h,006h,00ah	; 4f1c

; ----------------------------------------------------------------------
; DATOS trozo_4F20: El dibujo 34, en X 1624 y linea 48
;   0x4f20..0x4f24  (4 bytes)
DATA_trozo_4F20:
	defb 022h,058h,006h,006h	; 4f20

; ----------------------------------------------------------------------
; DATOS trozo_4F24: El dibujo 34, en X 1656 y linea 16
;   0x4f24..0x4f28  (4 bytes)
DATA_trozo_4F24:
	defb 022h,078h,006h,002h	; 4f24

; ----------------------------------------------------------------------
; DATOS trozo_4F28: El dibujo 34, en X 1560 y linea 16
;   0x4f28..0x4f2c  (4 bytes)
DATA_trozo_4F28:
	defb 022h,018h,006h,002h	; 4f28

; ----------------------------------------------------------------------
; DATOS trozo_4F2C: El dibujo 34, en X 1496 y linea 48
;   0x4f2c..0x4f30  (4 bytes)
DATA_trozo_4F2C:
	defb 022h,0d8h,005h,006h	; 4f2c

; ----------------------------------------------------------------------
; DATOS trozo_4F30: El dibujo 34, en X 1528 y linea 80
;   0x4f30..0x4f34  (4 bytes)
DATA_trozo_4F30:
	defb 022h,0f8h,005h,00ah	; 4f30

; ----------------------------------------------------------------------
; DATOS trozo_4F34: El dibujo 38, en X 1632 y linea 96
;   0x4f34..0x4f38  (4 bytes)
DATA_trozo_4F34:
	defb 026h,060h,006h,00ch	; 4f34

; ----------------------------------------------------------------------
; DATOS trozo_4F38: El dibujo 38, en X 1656 y linea 80
;   0x4f38..0x4f3c  (4 bytes)
DATA_trozo_4F38:
	defb 026h,078h,006h,00ah	; 4f38

; ----------------------------------------------------------------------
; DATOS trozo_4F3C: El dibujo 38, en X 1680 y linea 64
;   0x4f3c..0x4f40  (4 bytes)
DATA_trozo_4F3C:
	defb 026h,090h,006h,008h	; 4f3c

; ----------------------------------------------------------------------
; DATOS trozo_4F40: El dibujo 38, en X 1704 y linea 48
;   0x4f40..0x4f44  (4 bytes)
DATA_trozo_4F40:
	defb 026h,0a8h,006h,006h	; 4f40

; ----------------------------------------------------------------------
; DATOS trozo_4F44: El dibujo 38, en X 1728 y linea 32
;   0x4f44..0x4f48  (4 bytes)
DATA_trozo_4F44:
	defb 026h,0c0h,006h,004h	; 4f44

; ----------------------------------------------------------------------
; DATOS trozo_4F48: El dibujo 23, en X 1560 y linea 48
;   0x4f48..0x4f4c  (4 bytes)
DATA_trozo_4F48:
	defb 017h,018h,006h,006h	; 4f48

; ----------------------------------------------------------------------
; DATOS trozo_4F4C: El dibujo 26, en X 1024 y linea 16
;   0x4f4c..0x4f50  (4 bytes)
DATA_trozo_4F4C:
	defb 01ah,000h,004h,002h	; 4f4c

; ----------------------------------------------------------------------
; DATOS trozo_4F50: El dibujo 26, en X 1024 y linea 80
;   0x4f50..0x4f54  (4 bytes)
DATA_trozo_4F50:
	defb 01ah,000h,004h,00ah	; 4f50

; ----------------------------------------------------------------------
; DATOS trozo_4F54: El dibujo 34, en X 1024 y linea 48
;   0x4f54..0x4f58  (4 bytes)
DATA_trozo_4F54:
	defb 022h,000h,004h,006h	; 4f54

; ----------------------------------------------------------------------
; DATOS trozo_4F58: El dibujo 34, en X 992 y linea 16
;   0x4f58..0x4f5c  (4 bytes)
DATA_trozo_4F58:
	defb 022h,0e0h,003h,002h	; 4f58

; ----------------------------------------------------------------------
; DATOS trozo_4F5C: El dibujo 34, en X 960 y linea 48
;   0x4f5c..0x4f60  (4 bytes)
DATA_trozo_4F5C:
	defb 022h,0c0h,003h,006h	; 4f5c

; ----------------------------------------------------------------------
; DATOS trozo_4F60: El dibujo 34, en X 928 y linea 80
;   0x4f60..0x4f64  (4 bytes)
DATA_trozo_4F60:
	defb 022h,0a0h,003h,00ah	; 4f60

; ----------------------------------------------------------------------
; DATOS trozo_4F64: El dibujo 33, en X 928 y linea 48
;   0x4f64..0x4f68  (4 bytes)
DATA_trozo_4F64:
	defb 021h,0a0h,003h,006h	; 4f64

; ----------------------------------------------------------------------
; DATOS trozo_4F68: El dibujo 34, en X 480 y linea 16
;   0x4f68..0x4f6c  (4 bytes)
DATA_trozo_4F68:
	defb 022h,0e0h,001h,002h	; 4f68

; ----------------------------------------------------------------------
; DATOS trozo_4F6C: El dibujo 34, en X 448 y linea 80
;   0x4f6c..0x4f70  (4 bytes)
DATA_trozo_4F6C:
	defb 022h,0c0h,001h,00ah	; 4f6c

; ----------------------------------------------------------------------
; DATOS trozo_4F70: El dibujo 34, en X 736 y linea 80
;   0x4f70..0x4f74  (4 bytes)
DATA_trozo_4F70:
	defb 022h,0e0h,002h,00ah	; 4f70

; ----------------------------------------------------------------------
; DATOS trozo_4F74: El dibujo 34, en X 768 y linea 48
;   0x4f74..0x4f78  (4 bytes)
DATA_trozo_4F74:
	defb 022h,000h,003h,006h	; 4f74

; ----------------------------------------------------------------------
; DATOS trozo_4F78: El dibujo 27, en X 736 y linea 48
;   0x4f78..0x4f7c  (4 bytes)
DATA_trozo_4F78:
	defb 01bh,0e0h,002h,006h	; 4f78

; ----------------------------------------------------------------------
; DATOS trozo_4F7C: El dibujo 26, en X 768 y linea 80
;   0x4f7c..0x4f80  (4 bytes)
DATA_trozo_4F7C:
	defb 01ah,000h,003h,00ah	; 4f7c

; ----------------------------------------------------------------------
; DATOS trozo_4F80: El dibujo 0, en X 200 y linea 128
;   0x4f80..0x4f84  (4 bytes)
DATA_trozo_4F80:
	defb 000h,0c8h,000h,010h	; 4f80

; ----------------------------------------------------------------------
; DATOS trozo_4F84: El dibujo 32, en X 152 y linea 56, repetido
;   0x4f84..0x4f8a  (6 bytes)
DATA_trozo_4F84:
	defb 020h,098h,080h,007h,002h,008h	; 4f84

; ----------------------------------------------------------------------
; DATOS trozo_4F8A: El dibujo 0, en X 632 y linea 112, repetido
;   0x4f8a..0x4f90  (6 bytes)
DATA_trozo_4F8A:
	defb 000h,078h,082h,00eh,012h,004h	; 4f8a

; ----------------------------------------------------------------------
; DATOS trozo_4F90: El dibujo 0, en X 1160 y linea 112
;   0x4f90..0x4f94  (4 bytes)
DATA_trozo_4F90:
	defb 000h,088h,004h,00eh	; 4f90

; ----------------------------------------------------------------------
; DATOS trozo_4F94: El dibujo 0, en X 1248 y linea 96, repetido
;   0x4f94..0x4f9a  (6 bytes)
DATA_trozo_4F94:
	defb 000h,0e0h,084h,00ch,00ch,002h	; 4f94

; ----------------------------------------------------------------------
; DATOS trozo_4F9A: El dibujo 23, en X 376 y linea 48
;   0x4f9a..0x4f9e  (4 bytes)
DATA_trozo_4F9A:
	defb 017h,078h,001h,006h	; 4f9a

; ----------------------------------------------------------------------
; DATOS trozo_4F9E: El dibujo 3, en X 16 y linea 128
;   0x4f9e..0x4fa2  (4 bytes)
DATA_trozo_4F9E:
	defb 003h,010h,000h,010h	; 4f9e

; ----------------------------------------------------------------------
; DATOS trozo_4FA2: El dibujo 3, en X 32 y linea 112
;   0x4fa2..0x4fa6  (4 bytes)
DATA_trozo_4FA2:
	defb 003h,020h,000h,00eh	; 4fa2

; ----------------------------------------------------------------------
; DATOS trozo_4FA6: El dibujo 1, en X 64 y linea 96
;   0x4fa6..0x4faa  (4 bytes)
DATA_trozo_4FA6:
	defb 001h,040h,000h,00ch	; 4fa6

; ----------------------------------------------------------------------
; DATOS trozo_4FAA: El dibujo 3, en X 48 y linea 96
;   0x4faa..0x4fae  (4 bytes)
DATA_trozo_4FAA:
	defb 003h,030h,000h,00ch	; 4faa

; ----------------------------------------------------------------------
; DATOS trozo_4FAE: El dibujo 7, en X 168 y linea 104
;   0x4fae..0x4fb2  (4 bytes)
DATA_trozo_4FAE:
	defb 007h,0a8h,000h,00dh	; 4fae

; ----------------------------------------------------------------------
; DATOS trozo_4FB2: El dibujo 1, en X 200 y linea 112
;   0x4fb2..0x4fb6  (4 bytes)
DATA_trozo_4FB2:
	defb 001h,0c8h,000h,00eh	; 4fb2

; ----------------------------------------------------------------------
; DATOS trozo_4FB6: El dibujo 6, en X 168 y linea 8, repetido
;   0x4fb6..0x4fbc  (6 bytes)
DATA_trozo_4FB6:
	defb 006h,0a8h,080h,001h,001h,00ch	; 4fb6

; ----------------------------------------------------------------------
; DATOS trozo_4FBC: El dibujo 8, en X 264 y linea 48
;   0x4fbc..0x4fc0  (4 bytes)
DATA_trozo_4FBC:
	defb 008h,008h,001h,006h	; 4fbc

; ----------------------------------------------------------------------
; DATOS trozo_4FC0: El dibujo 5, en X 264 y linea 80
;   0x4fc0..0x4fc4  (4 bytes)
DATA_trozo_4FC0:
	defb 005h,008h,001h,00ah	; 4fc0

; ----------------------------------------------------------------------
; DATOS trozo_4FC4: El dibujo 11, en X 152 y linea 40
;   0x4fc4..0x4fc8  (4 bytes)
DATA_trozo_4FC4:
	defb 00bh,098h,000h,005h	; 4fc4

; ----------------------------------------------------------------------
; DATOS trozo_4FC8: El dibujo 1, en X 392 y linea 128
;   0x4fc8..0x4fcc  (4 bytes)
DATA_trozo_4FC8:
	defb 001h,088h,001h,010h	; 4fc8

; ----------------------------------------------------------------------
; DATOS trozo_4FCC: El dibujo 0, en X 392 y linea 112
;   0x4fcc..0x4fd0  (4 bytes)
DATA_trozo_4FCC:
	defb 000h,088h,001h,00eh	; 4fcc

; ----------------------------------------------------------------------
; DATOS trozo_4FD0: El dibujo 0, en X 440 y linea 112, repetido
;   0x4fd0..0x4fd6  (6 bytes)
DATA_trozo_4FD0:
	defb 000h,0b8h,081h,00eh,012h,004h	; 4fd0

; ----------------------------------------------------------------------
; DATOS trozo_4FD6: El dibujo 8, en X 504 y linea 32
;   0x4fd6..0x4fda  (4 bytes)
DATA_trozo_4FD6:
	defb 008h,0f8h,001h,004h	; 4fd6

; ----------------------------------------------------------------------
; DATOS trozo_4FDA: El dibujo 12, en X 560 y linea 64
;   0x4fda..0x4fde  (4 bytes)
DATA_trozo_4FDA:
	defb 00ch,030h,002h,008h	; 4fda

; ----------------------------------------------------------------------
; DATOS trozo_4FDE: El dibujo 10, en X 560 y linea 80
;   0x4fde..0x4fe2  (4 bytes)
DATA_trozo_4FDE:
	defb 00ah,030h,002h,00ah	; 4fde

; ----------------------------------------------------------------------
; DATOS trozo_4FE2: El dibujo 15, en X 504 y linea 80
;   0x4fe2..0x4fe6  (4 bytes)
DATA_trozo_4FE2:
	defb 00fh,0f8h,001h,00ah	; 4fe2

; ----------------------------------------------------------------------
; DATOS trozo_4FE6: El dibujo 1, en X 584 y linea 112
;   0x4fe6..0x4fea  (4 bytes)
DATA_trozo_4FE6:
	defb 001h,048h,002h,00eh	; 4fe6

; ----------------------------------------------------------------------
; DATOS trozo_4FEA: El dibujo 0, en X 584 y linea 128
;   0x4fea..0x4fee  (4 bytes)
DATA_trozo_4FEA:
	defb 000h,048h,002h,010h	; 4fea

; ----------------------------------------------------------------------
; DATOS trozo_4FEE: El dibujo 1, en X 776 y linea 128
;   0x4fee..0x4ff2  (4 bytes)
DATA_trozo_4FEE:
	defb 001h,008h,003h,010h	; 4fee

; ----------------------------------------------------------------------
; DATOS trozo_4FF2: El dibujo 0, en X 776 y linea 112
;   0x4ff2..0x4ff6  (4 bytes)
DATA_trozo_4FF2:
	defb 000h,008h,003h,00eh	; 4ff2

; ----------------------------------------------------------------------
; DATOS trozo_4FF6: El dibujo 8, en X 656 y linea 48
;   0x4ff6..0x4ffa  (4 bytes)
DATA_trozo_4FF6:
	defb 008h,090h,002h,006h	; 4ff6

; ----------------------------------------------------------------------
; DATOS trozo_4FFA: El dibujo 5, en X 656 y linea 80
;   0x4ffa..0x4ffe  (4 bytes)
DATA_trozo_4FFA:
	defb 005h,090h,002h,00ah	; 4ffa

; ----------------------------------------------------------------------
; DATOS trozo_4FFE: El dibujo 1, en X 824 y linea 96
;   0x4ffe..0x5002  (4 bytes)
DATA_trozo_4FFE:
	defb 001h,038h,003h,00ch	; 4ffe

; ----------------------------------------------------------------------
; DATOS trozo_5002: El dibujo 3, en X 808 y linea 96
;   0x5002..0x5006  (4 bytes)
DATA_trozo_5002:
	defb 003h,028h,003h,00ch	; 5002

; ----------------------------------------------------------------------
; DATOS trozo_5006: El dibujo 2, en X 800 y linea 16, repetido
;   0x5006..0x500c  (6 bytes)
DATA_trozo_5006:
	defb 002h,020h,083h,002h,001h,00ch	; 5006

; ----------------------------------------------------------------------
; DATOS trozo_500C: El dibujo 1, en X 1200 y linea 96
;   0x500c..0x5010  (4 bytes)
DATA_trozo_500C:
	defb 001h,0b0h,004h,00ch	; 500c

; ----------------------------------------------------------------------
; DATOS trozo_5010: El dibujo 6, en X 1120 y linea 8, repetido
;   0x5010..0x5016  (6 bytes)
DATA_trozo_5010:
	defb 006h,060h,084h,001h,001h,00ch	; 5010

; ----------------------------------------------------------------------
; DATOS trozo_5016: El dibujo 7, en X 1120 y linea 104
;   0x5016..0x501a  (4 bytes)
DATA_trozo_5016:
	defb 007h,060h,004h,00dh	; 5016

; ----------------------------------------------------------------------
; DATOS trozo_501A: El dibujo 2, en X 1128 y linea 16, repetido
;   0x501a..0x5020  (6 bytes)
DATA_trozo_501A:
	defb 002h,068h,084h,002h,001h,00ch	; 501a

; ----------------------------------------------------------------------
; DATOS trozo_5020: El dibujo 3, en X 1136 y linea 96
;   0x5020..0x5024  (4 bytes)
DATA_trozo_5020:
	defb 003h,070h,004h,00ch	; 5020

; ----------------------------------------------------------------------
; DATOS trozo_5024: El dibujo 1, en X 1344 y linea 96
;   0x5024..0x5028  (4 bytes)
DATA_trozo_5024:
	defb 001h,040h,005h,00ch	; 5024

; ----------------------------------------------------------------------
; DATOS trozo_5028: El dibujo 1, en X 1160 y linea 128
;   0x5028..0x502c  (4 bytes)
DATA_trozo_5028:
	defb 001h,088h,004h,010h	; 5028

; ----------------------------------------------------------------------
; DATOS trozo_502C: El dibujo 0, en X 1208 y linea 112, repetido
;   0x502c..0x5032  (6 bytes)
DATA_trozo_502C:
	defb 000h,0b8h,084h,00eh,01eh,004h	; 502c

; ----------------------------------------------------------------------
; DATOS trozo_5032: El dibujo 7, en X 1488 y linea 104
;   0x5032..0x5036  (4 bytes)
DATA_trozo_5032:
	defb 007h,0d0h,005h,00dh	; 5032

; ----------------------------------------------------------------------
; DATOS trozo_5036: El dibujo 6, en X 1488 y linea 8, repetido
;   0x5036..0x503c  (6 bytes)
DATA_trozo_5036:
	defb 006h,0d0h,085h,001h,001h,00ch	; 5036

; ----------------------------------------------------------------------
; DATOS trozo_503C: El dibujo 11, en X 1104 y linea 40
;   0x503c..0x5040  (4 bytes)
DATA_trozo_503C:
	defb 00bh,050h,004h,005h	; 503c

; ----------------------------------------------------------------------
; DATOS trozo_5040: El dibujo 11, en X 1472 y linea 40
;   0x5040..0x5044  (4 bytes)
DATA_trozo_5040:
	defb 00bh,0c0h,005h,005h	; 5040

; ----------------------------------------------------------------------
; DATOS trozo_5044: El dibujo 16, en X 1664 y linea 80
;   0x5044..0x5048  (4 bytes)
DATA_trozo_5044:
	defb 010h,080h,006h,00ah	; 5044

; ----------------------------------------------------------------------
; DATOS trozo_5048: El dibujo 16, en X 1640 y linea 96
;   0x5048..0x504c  (4 bytes)
DATA_trozo_5048:
	defb 010h,068h,006h,00ch	; 5048

; ----------------------------------------------------------------------
; DATOS trozo_504C: El dibujo 16, en X 1688 y linea 64
;   0x504c..0x5050  (4 bytes)
DATA_trozo_504C:
	defb 010h,098h,006h,008h	; 504c

; ----------------------------------------------------------------------
; DATOS trozo_5050: El dibujo 16, en X 1712 y linea 48
;   0x5050..0x5054  (4 bytes)
DATA_trozo_5050:
	defb 010h,0b0h,006h,006h	; 5050

; ----------------------------------------------------------------------
; DATOS trozo_5054: El dibujo 16, en X 1736 y linea 32
;   0x5054..0x5058  (4 bytes)
DATA_trozo_5054:
	defb 010h,0c8h,006h,004h	; 5054

; ----------------------------------------------------------------------
; DATOS trozo_5058: El dibujo 18, en X 1616 y linea 112
;   0x5058..0x505c  (4 bytes)
DATA_trozo_5058:
	defb 012h,050h,006h,00eh	; 5058

; ----------------------------------------------------------------------
; DATOS trozo_505C: El dibujo 1, en X 1568 y linea 128
;   0x505c..0x5060  (4 bytes)
DATA_trozo_505C:
	defb 001h,020h,006h,010h	; 505c

; ----------------------------------------------------------------------
; DATOS trozo_5060: El dibujo 0, en X 1568 y linea 112
;   0x5060..0x5064  (4 bytes)
DATA_trozo_5060:
	defb 000h,020h,006h,00eh	; 5060

; ----------------------------------------------------------------------
; DATOS trozo_5064: El dibujo 14, en X 1616 y linea 128
;   0x5064..0x5068  (4 bytes)
DATA_trozo_5064:
	defb 00eh,050h,006h,010h	; 5064

; ----------------------------------------------------------------------
; DATOS trozo_5068: El dibujo 14, en X 1640 y linea 112
;   0x5068..0x506c  (4 bytes)
DATA_trozo_5068:
	defb 00eh,068h,006h,00eh	; 5068

; ----------------------------------------------------------------------
; DATOS trozo_506C: El dibujo 14, en X 1664 y linea 96
;   0x506c..0x5070  (4 bytes)
DATA_trozo_506C:
	defb 00eh,080h,006h,00ch	; 506c

; ----------------------------------------------------------------------
; DATOS trozo_5070: El dibujo 14, en X 1688 y linea 80
;   0x5070..0x5074  (4 bytes)
DATA_trozo_5070:
	defb 00eh,098h,006h,00ah	; 5070

; ----------------------------------------------------------------------
; DATOS trozo_5074: El dibujo 14, en X 1712 y linea 64
;   0x5074..0x5078  (4 bytes)
DATA_trozo_5074:
	defb 00eh,0b0h,006h,008h	; 5074

; ----------------------------------------------------------------------
; DATOS trozo_5078: El dibujo 14, en X 1736 y linea 48
;   0x5078..0x507c  (4 bytes)
DATA_trozo_5078:
	defb 00eh,0c8h,006h,006h	; 5078

; ----------------------------------------------------------------------
; DATOS trozo_507C: El dibujo 14, en X 1760 y linea 32
;   0x507c..0x5080  (4 bytes)
DATA_trozo_507C:
	defb 00eh,0e0h,006h,004h	; 507c

; ----------------------------------------------------------------------
; DATOS trozo_5080: El dibujo 17, en X 1272 y linea 112
;   0x5080..0x5084  (4 bytes)
DATA_trozo_5080:
	defb 011h,0f8h,004h,00eh	; 5080

; ----------------------------------------------------------------------
; DATOS trozo_5084: El dibujo 17, en X 840 y linea 112
;   0x5084..0x5088  (4 bytes)
DATA_trozo_5084:
	defb 011h,048h,003h,00eh	; 5084

; ----------------------------------------------------------------------
; DATOS trozo_5088: El dibujo 35, en X 992 y linea 112
;   0x5088..0x508c  (4 bytes)
DATA_trozo_5088:
	defb 0a3h,0e0h,003h,00eh	; 5088

; ----------------------------------------------------------------------
; DATOS trozo_508C: El dibujo 22, en X 504 y linea 64
;   0x508c..0x5090  (4 bytes)
DATA_trozo_508C:
	defb 016h,0f8h,001h,008h	; 508c

; ----------------------------------------------------------------------
; DATOS trozo_5090: El dibujo 19, en X 528 y linea 64, repetido
;   0x5090..0x5096  (6 bytes)
DATA_trozo_5090:
	defb 093h,010h,082h,008h,004h,006h	; 5090

; ----------------------------------------------------------------------
; DATOS trozo_5096: El dibujo 25, en X 616 y linea 32
;   0x5096..0x509a  (4 bytes)
DATA_trozo_5096:
	defb 019h,068h,002h,004h	; 5096

; ----------------------------------------------------------------------
; DATOS trozo_509A: El dibujo 32, en X 128 y linea 16, repetido
;   0x509a..0x50a0  (6 bytes)
DATA_trozo_509A:
	defb 020h,080h,080h,002h,002h,010h	; 509a

; ----------------------------------------------------------------------
; DATOS trozo_50A0: El dibujo 9, en X 144 y linea 32
;   0x50a0..0x50a4  (4 bytes)
DATA_trozo_50A0:
	defb 009h,090h,000h,004h	; 50a0

; ----------------------------------------------------------------------
; DATOS trozo_50A4: El dibujo 6, en X 144 y linea 64, repetido
;   0x50a4..0x50aa  (6 bytes)
DATA_trozo_50A4:
	defb 006h,090h,080h,008h,001h,008h	; 50a4

; ----------------------------------------------------------------------
; DATOS trozo_50AA: El dibujo 4, en X 144 y linea 128
;   0x50aa..0x50ae  (4 bytes)
DATA_trozo_50AA:
	defb 004h,090h,000h,010h	; 50aa

; ----------------------------------------------------------------------
; DATOS trozo_50AE: El dibujo 13, en X 152 y linea 32
;   0x50ae..0x50b2  (4 bytes)
DATA_trozo_50AE:
	defb 00dh,098h,000h,004h	; 50ae

; ----------------------------------------------------------------------
; DATOS trozo_50B2: El dibujo 32, en X 1080 y linea 16, repetido
;   0x50b2..0x50b8  (6 bytes)
DATA_trozo_50B2:
	defb 020h,038h,084h,002h,002h,010h	; 50b2

; ----------------------------------------------------------------------
; DATOS trozo_50B8: El dibujo 9, en X 1096 y linea 32
;   0x50b8..0x50bc  (4 bytes)
DATA_trozo_50B8:
	defb 009h,048h,004h,004h	; 50b8

; ----------------------------------------------------------------------
; DATOS trozo_50BC: El dibujo 6, en X 1096 y linea 64, repetido
;   0x50bc..0x50c2  (6 bytes)
DATA_trozo_50BC:
	defb 006h,048h,084h,008h,001h,008h	; 50bc

; ----------------------------------------------------------------------
; DATOS trozo_50C2: El dibujo 4, en X 1096 y linea 128
;   0x50c2..0x50c6  (4 bytes)
DATA_trozo_50C2:
	defb 004h,048h,004h,010h	; 50c2

; ----------------------------------------------------------------------
; DATOS trozo_50C6: El dibujo 13, en X 1104 y linea 32
;   0x50c6..0x50ca  (4 bytes)
DATA_trozo_50C6:
	defb 00dh,050h,004h,004h	; 50c6

; ----------------------------------------------------------------------
; DATOS trozo_50CA: El dibujo 32, en X 1448 y linea 16, repetido
;   0x50ca..0x50d0  (6 bytes)
DATA_trozo_50CA:
	defb 020h,0a8h,085h,002h,002h,010h	; 50ca

; ----------------------------------------------------------------------
; DATOS trozo_50D0: El dibujo 9, en X 1464 y linea 32
;   0x50d0..0x50d4  (4 bytes)
DATA_trozo_50D0:
	defb 009h,0b8h,005h,004h	; 50d0

; ----------------------------------------------------------------------
; DATOS trozo_50D4: El dibujo 6, en X 1464 y linea 64, repetido
;   0x50d4..0x50da  (6 bytes)
DATA_trozo_50D4:
	defb 006h,0b8h,085h,008h,001h,008h	; 50d4

; ----------------------------------------------------------------------
; DATOS trozo_50DA: El dibujo 4, en X 1464 y linea 128
;   0x50da..0x50de  (4 bytes)
DATA_trozo_50DA:
	defb 004h,0b8h,005h,010h	; 50da

; ----------------------------------------------------------------------
; DATOS trozo_50DE: El dibujo 13, en X 1472 y linea 32
;   0x50de..0x50e2  (4 bytes)
DATA_trozo_50DE:
	defb 00dh,0c0h,005h,004h	; 50de

; ----------------------------------------------------------------------
; DATOS trozo_50E2: El dibujo 27, en X 1248 y linea 0, repetido
;   0x50e2..0x50e8  (6 bytes)
DATA_trozo_50E2:
	defb 01bh,0e0h,084h,000h,008h,004h	; 50e2

; ----------------------------------------------------------------------
; DATOS trozo_50E8: El dibujo 37, en X 1192 y linea 80
;   0x50e8..0x50ec  (4 bytes)
DATA_trozo_50E8:
	defb 025h,0a8h,004h,00ah	; 50e8

; ----------------------------------------------------------------------
; DATOS trozo_50EC: El dibujo 26, en X 1224 y linea 16, repetido
;   0x50ec..0x50f2  (6 bytes)
DATA_trozo_50EC:
	defb 01ah,0c8h,084h,002h,004h,00ch	; 50ec

; ----------------------------------------------------------------------
; DATOS trozo_50F2: El dibujo 39, en X 856 y linea 96, repetido
;   0x50f2..0x50f8  (6 bytes)
DATA_trozo_50F2:
	defb 027h,058h,083h,00ch,006h,006h	; 50f2

; ----------------------------------------------------------------------
; DATOS trozo_50F8: El dibujo 0, en X 920 y linea 112, repetido
;   0x50f8..0x50fe  (6 bytes)
DATA_trozo_50F8:
	defb 000h,098h,083h,00eh,018h,004h	; 50f8

; ----------------------------------------------------------------------
; DATOS trozo_50FE: El dibujo 0, en X 200 y linea 112, repetido
;   0x50fe..0x5104  (6 bytes)
DATA_trozo_50FE:
	defb 000h,0c8h,080h,00eh,006h,004h	; 50fe

; ----------------------------------------------------------------------
; DATOS trozo_5104: El dibujo 0, en X 32 y linea 112
;   0x5104..0x5108  (4 bytes)
DATA_trozo_5104:
	defb 000h,020h,000h,00eh	; 5104

; ----------------------------------------------------------------------
; DATOS trozo_5108: El dibujo 26, en X 1304 y linea 16, repetido
;   0x5108..0x510e  (6 bytes)
DATA_trozo_5108:
	defb 01ah,018h,085h,002h,004h,00ch	; 5108

; ----------------------------------------------------------------------
; DATOS trozo_510E: El dibujo 28, en X 792 y linea 32, repetido
;   0x510e..0x5114  (6 bytes)
DATA_trozo_510E:
	defb 01ch,018h,083h,004h,01ch,008h	; 510e

; ----------------------------------------------------------------------
; DATOS trozo_5114: El dibujo 27, en X 160 y linea 80
;   0x5114..0x5118  (4 bytes)
DATA_trozo_5114:
	defb 01bh,0a0h,000h,00ah	; 5114

; ----------------------------------------------------------------------
; DATOS trozo_5118: El dibujo 0, en X 0 y linea 112, repetido
;   0x5118..0x511e  (6 bytes)
DATA_trozo_5118:
	defb 000h,000h,080h,00eh,006h,004h	; 5118

; ----------------------------------------------------------------------
; DATOS trozo_511E: El dibujo 0, en X 952 y linea 96
;   0x511e..0x5122  (4 bytes)
DATA_trozo_511E:
	defb 000h,0b8h,003h,00ch	; 511e

; ----------------------------------------------------------------------
; DATOS trozo_5122: El dibujo 0, en X 104 y linea 112, repetido
;   0x5122..0x5128  (6 bytes)
DATA_trozo_5122:
	defb 000h,068h,080h,00eh,006h,004h	; 5122

; ----------------------------------------------------------------------
; DATOS trozo_5128: El dibujo 0, en X 1424 y linea 112, repetido
;   0x5128..0x512e  (6 bytes)
DATA_trozo_5128:
	defb 000h,090h,085h,00eh,00ch,004h	; 5128

; ----------------------------------------------------------------------
; DATOS trozo_512E: El dibujo 0, en X 776 y linea 112, repetido
;   0x512e..0x5134  (6 bytes)
DATA_trozo_512E:
	defb 000h,008h,083h,00eh,006h,004h	; 512e

; ----------------------------------------------------------------------
; DATOS trozo_5134: El dibujo 27, en X 192 y linea 80, repetido
;   0x5134..0x513a  (6 bytes)
DATA_trozo_5134:
	defb 01bh,0c0h,080h,00ah,008h,004h	; 5134

; ----------------------------------------------------------------------
; DATOS trozo_513A: El dibujo 34, en X 608 y linea 80
;   0x513a..0x513e  (4 bytes)
DATA_trozo_513A:
	defb 022h,060h,002h,00ah	; 513a

; ----------------------------------------------------------------------
; DATOS trozo_513E: El dibujo 27, en X 480 y linea 80
;   0x513e..0x5142  (4 bytes)
DATA_trozo_513E:
	defb 01bh,0e0h,001h,00ah	; 513e

; ----------------------------------------------------------------------
; DATOS trozo_5142: El dibujo 27, en X 416 y linea 48
;   0x5142..0x5146  (4 bytes)
DATA_trozo_5142:
	defb 01bh,0a0h,001h,006h	; 5142

; ----------------------------------------------------------------------
; DATOS trozo_5146: El dibujo 26, en X 1608 y linea 48, repetido
;   0x5146..0x514c  (6 bytes)
DATA_trozo_5146:
	defb 01ah,048h,086h,006h,008h,004h	; 5146

; ----------------------------------------------------------------------
; DATOS trozo_514C: El dibujo 27, en X 1576 y linea 80
;   0x514c..0x5150  (4 bytes)
DATA_trozo_514C:
	defb 01bh,028h,006h,00ah	; 514c

; ----------------------------------------------------------------------
; DATOS trozo_5150: El dibujo 27, en X 1640 y linea 16, repetido
;   0x5150..0x5156  (6 bytes)
DATA_trozo_5150:
	defb 01bh,068h,086h,002h,008h,004h	; 5150

; ----------------------------------------------------------------------
; DATOS trozo_5156: El dibujo 27, en X 1688 y linea 48, repetido
;   0x5156..0x515c  (6 bytes)
DATA_trozo_5156:
	defb 01bh,098h,086h,006h,008h,004h	; 5156

; ----------------------------------------------------------------------
; DATOS trozo_515C: El dibujo 27, en X 1640 y linea 80, repetido
;   0x515c..0x5162  (6 bytes)
DATA_trozo_515C:
	defb 01bh,068h,086h,00ah,00ch,004h	; 515c

; ----------------------------------------------------------------------
; DATOS trozo_5162: El dibujo 26, en X 384 y linea 16, repetido
;   0x5162..0x5168  (6 bytes)
DATA_trozo_5162:
	defb 01ah,080h,081h,002h,008h,004h	; 5162

; ----------------------------------------------------------------------
; DATOS trozo_5168: El dibujo 26, en X 288 y linea 80
;   0x5168..0x516c  (4 bytes)
DATA_trozo_5168:
	defb 01ah,020h,001h,00ah	; 5168

; ----------------------------------------------------------------------
; DATOS trozo_516C: El dibujo 27, en X 256 y linea 80
;   0x516c..0x5170  (4 bytes)
DATA_trozo_516C:
	defb 01bh,000h,001h,00ah	; 516c

; ----------------------------------------------------------------------
; DATOS trozo_5170: El dibujo 27, en X 1592 y linea 112
;   0x5170..0x5174  (4 bytes)
DATA_trozo_5170:
	defb 01bh,038h,006h,00eh	; 5170

; ----------------------------------------------------------------------
; DATOS trozo_5174: El dibujo 27, en X 1624 y linea 112, repetido
;   0x5174..0x517a  (6 bytes)
DATA_trozo_5174:
	defb 01bh,058h,086h,00eh,010h,004h	; 5174

; ----------------------------------------------------------------------
; DATOS trozo_517A: El dibujo 27, en X 544 y linea 16, repetido
;   0x517a..0x5180  (6 bytes)
DATA_trozo_517A:
	defb 01bh,020h,082h,002h,008h,004h	; 517a

; ----------------------------------------------------------------------
; DATOS trozo_5180: El dibujo 26, en X 288 y linea 16
;   0x5180..0x5184  (4 bytes)
DATA_trozo_5180:
	defb 01ah,020h,001h,002h	; 5180

; ----------------------------------------------------------------------
; DATOS trozo_5184: El dibujo 27, en X 128 y linea 16
;   0x5184..0x5188  (4 bytes)
DATA_trozo_5184:
	defb 01bh,080h,000h,002h	; 5184

; ----------------------------------------------------------------------
; DATOS trozo_5188: El dibujo 27, en X 320 y linea 16
;   0x5188..0x518c  (4 bytes)
DATA_trozo_5188:
	defb 01bh,040h,001h,002h	; 5188

; ----------------------------------------------------------------------
; DATOS trozo_518C: El dibujo 27, en X 192 y linea 48, repetido
;   0x518c..0x5192  (6 bytes)
DATA_trozo_518C:
	defb 01bh,0c0h,080h,006h,008h,004h	; 518c

; ----------------------------------------------------------------------
; DATOS trozo_5192: El dibujo 26, en X 192 y linea 16, repetido
;   0x5192..0x5198  (6 bytes)
DATA_trozo_5192:
	defb 01ah,0c0h,080h,002h,008h,004h	; 5192

; ----------------------------------------------------------------------
; DATOS trozo_5198: El dibujo 24, en X 208 y linea 48
;   0x5198..0x519c  (4 bytes)
DATA_trozo_5198:
	defb 018h,0d0h,000h,006h	; 5198

; ----------------------------------------------------------------------
; DATOS trozo_519C: El dibujo 25, en X 200 y linea 32
;   0x519c..0x51a0  (4 bytes)
DATA_trozo_519C:
	defb 019h,0c8h,000h,004h	; 519c

; ----------------------------------------------------------------------
; DATOS trozo_51A0: El dibujo 26, en X 672 y linea 16
;   0x51a0..0x51a4  (4 bytes)
DATA_trozo_51A0:
	defb 01ah,0a0h,002h,002h	; 51a0

; ----------------------------------------------------------------------
; DATOS trozo_51A4: El dibujo 27, en X 384 y linea 48
;   0x51a4..0x51a8  (4 bytes)
DATA_trozo_51A4:
	defb 01bh,080h,001h,006h	; 51a4

; ----------------------------------------------------------------------
; DATOS trozo_51A8: El dibujo 24, en X 400 y linea 48
;   0x51a8..0x51ac  (4 bytes)
DATA_trozo_51A8:
	defb 018h,090h,001h,006h	; 51a8

; ----------------------------------------------------------------------
; DATOS trozo_51AC: El dibujo 25, en X 392 y linea 32
;   0x51ac..0x51b0  (4 bytes)
DATA_trozo_51AC:
	defb 019h,088h,001h,004h	; 51ac

; ----------------------------------------------------------------------
; DATOS trozo_51B0: El dibujo 27, en X 352 y linea 80
;   0x51b0..0x51b4  (4 bytes)
DATA_trozo_51B0:
	defb 01bh,060h,001h,00ah	; 51b0

; ----------------------------------------------------------------------
; DATOS trozo_51B4: El dibujo 26, en X 384 y linea 80
;   0x51b4..0x51b8  (4 bytes)
DATA_trozo_51B4:
	defb 01ah,080h,001h,00ah	; 51b4

; ----------------------------------------------------------------------
; DATOS trozo_51B8: El dibujo 27, en X 704 y linea 16, repetido
;   0x51b8..0x51be  (6 bytes)
DATA_trozo_51B8:
	defb 01bh,0c0h,082h,002h,008h,004h	; 51b8

; ----------------------------------------------------------------------
; DATOS trozo_51BE: El dibujo 27, en X 576 y linea 48
;   0x51be..0x51c2  (4 bytes)
DATA_trozo_51BE:
	defb 01bh,040h,002h,006h	; 51be

; ----------------------------------------------------------------------
; DATOS trozo_51C2: El dibujo 26, en X 576 y linea 16
;   0x51c2..0x51c6  (4 bytes)
DATA_trozo_51C2:
	defb 01ah,040h,002h,002h	; 51c2

; ----------------------------------------------------------------------
; DATOS trozo_51C6: El dibujo 24, en X 592 y linea 48
;   0x51c6..0x51ca  (4 bytes)
DATA_trozo_51C6:
	defb 018h,050h,002h,006h	; 51c6

; ----------------------------------------------------------------------
; DATOS trozo_51CA: El dibujo 25, en X 584 y linea 32
;   0x51ca..0x51ce  (4 bytes)
DATA_trozo_51CA:
	defb 019h,048h,002h,004h	; 51ca

; ----------------------------------------------------------------------
; DATOS trozo_51CE: El dibujo 27, en X 544 y linea 80
;   0x51ce..0x51d2  (4 bytes)
DATA_trozo_51CE:
	defb 01bh,020h,002h,00ah	; 51ce

; ----------------------------------------------------------------------
; DATOS trozo_51D2: El dibujo 26, en X 544 y linea 48
;   0x51d2..0x51d6  (4 bytes)
DATA_trozo_51D2:
	defb 01ah,020h,002h,006h	; 51d2

; ----------------------------------------------------------------------
; DATOS trozo_51D6: El dibujo 26, en X 576 y linea 80
;   0x51d6..0x51da  (4 bytes)
DATA_trozo_51D6:
	defb 01ah,040h,002h,00ah	; 51d6

; ----------------------------------------------------------------------
; DATOS trozo_51DA: El dibujo 27, en X 640 y linea 16
;   0x51da..0x51de  (4 bytes)
DATA_trozo_51DA:
	defb 01bh,080h,002h,002h	; 51da

; ----------------------------------------------------------------------
; DATOS trozo_51DE: El dibujo 27, en X 640 y linea 80, repetido
;   0x51de..0x51e4  (6 bytes)
DATA_trozo_51DE:
	defb 01bh,080h,082h,00ah,008h,004h	; 51de

; ----------------------------------------------------------------------
; DATOS trozo_51E4: El dibujo 26, en X 608 y linea 16, repetido
;   0x51e4..0x51ea  (6 bytes)
DATA_trozo_51E4:
	defb 01ah,060h,082h,002h,004h,008h	; 51e4

; ----------------------------------------------------------------------
; DATOS trozo_51EA: El dibujo 29, en X 1008 y linea 16, repetido
;   0x51ea..0x51f0  (6 bytes)
DATA_trozo_51EA:
	defb 01dh,0f0h,083h,002h,001h,00ch	; 51ea

; ----------------------------------------------------------------------
; DATOS trozo_51F0: El dibujo 30, en X 1000 y linea 96
;   0x51f0..0x51f4  (4 bytes)
DATA_trozo_51F0:
	defb 01eh,0e8h,003h,00ch	; 51f0

; ----------------------------------------------------------------------
; DATOS trozo_51F4: El dibujo 31, en X 848 y linea 32
;   0x51f4..0x51f8  (4 bytes)
DATA_trozo_51F4:
	defb 01fh,050h,003h,004h	; 51f4

; ----------------------------------------------------------------------
; DATOS trozo_51F8: El dibujo 32, en X 1072 y linea 56, repetido
;   0x51f8..0x51fe  (6 bytes)
DATA_trozo_51F8:
	defb 020h,030h,084h,007h,002h,008h	; 51f8

; ----------------------------------------------------------------------
; DATOS trozo_51FE: El dibujo 32, en X 1424 y linea 56, repetido
;   0x51fe..0x5204  (6 bytes)
DATA_trozo_51FE:
	defb 020h,090h,085h,007h,002h,008h	; 51fe

; ----------------------------------------------------------------------
; DATOS trozo_5204: El dibujo 27, en X 1448 y linea 80
;   0x5204..0x5208  (4 bytes)
DATA_trozo_5204:
	defb 01bh,0a8h,005h,00ah	; 5204

; ----------------------------------------------------------------------
; DATOS trozo_5208: El dibujo 27, en X 1512 y linea 48
;   0x5208..0x520c  (4 bytes)
DATA_trozo_5208:
	defb 01bh,0e8h,005h,006h	; 5208

; ----------------------------------------------------------------------
; DATOS trozo_520C: El dibujo 27, en X 1512 y linea 80
;   0x520c..0x5210  (4 bytes)
DATA_trozo_520C:
	defb 01bh,0e8h,005h,00ah	; 520c

; ----------------------------------------------------------------------
; DATOS trozo_5210: El dibujo 27, en X 1448 y linea 16
;   0x5210..0x5214  (4 bytes)
DATA_trozo_5210:
	defb 01bh,0a8h,005h,002h	; 5210

; ----------------------------------------------------------------------
; DATOS trozo_5214: El dibujo 26, en X 1480 y linea 16
;   0x5214..0x5218  (4 bytes)
DATA_trozo_5214:
	defb 01ah,0c8h,005h,002h	; 5214

; ----------------------------------------------------------------------
; DATOS trozo_5218: El dibujo 26, en X 1544 y linea 16, repetido
;   0x5218..0x521e  (6 bytes)
DATA_trozo_5218:
	defb 01ah,008h,086h,002h,008h,004h	; 5218

; ----------------------------------------------------------------------
; DATOS trozo_521E: El dibujo 26, en X 320 y linea 80
;   0x521e..0x5222  (4 bytes)
DATA_trozo_521E:
	defb 01ah,040h,001h,00ah	; 521e

; ----------------------------------------------------------------------
; DATOS trozo_5222: El dibujo 26, en X 360 y linea 48
;   0x5222..0x5226  (4 bytes)
DATA_trozo_5222:
	defb 01ah,068h,001h,006h	; 5222

; ----------------------------------------------------------------------
; DATOS trozo_5226: El dibujo 34, en X 312 y linea 48
;   0x5226..0x522a  (4 bytes)
DATA_trozo_5226:
	defb 022h,038h,001h,006h	; 5226

; ----------------------------------------------------------------------
; DATOS trozo_522A: El dibujo 34, en X 352 y linea 16
;   0x522a..0x522e  (4 bytes)
DATA_trozo_522A:
	defb 022h,060h,001h,002h	; 522a

; ----------------------------------------------------------------------
; DATOS trozo_522E: El dibujo 34, en X 256 y linea 16
;   0x522e..0x5232  (4 bytes)
DATA_trozo_522E:
	defb 022h,000h,001h,002h	; 522e

; ----------------------------------------------------------------------
; DATOS trozo_5232: El dibujo 34, en X 160 y linea 16
;   0x5232..0x5236  (4 bytes)
DATA_trozo_5232:
	defb 022h,0a0h,000h,002h	; 5232

; ----------------------------------------------------------------------
; DATOS trozo_5236: El dibujo 34, en X 128 y linea 48
;   0x5236..0x523a  (4 bytes)
DATA_trozo_5236:
	defb 022h,080h,000h,006h	; 5236

; ----------------------------------------------------------------------
; DATOS trozo_523A: El dibujo 27, en X 128 y linea 80
;   0x523a..0x523e  (4 bytes)
DATA_trozo_523A:
	defb 01bh,080h,000h,00ah	; 523a

; ----------------------------------------------------------------------
; DATOS trozo_523E: El dibujo 34, en X 1544 y linea 80
;   0x523e..0x5242  (4 bytes)
DATA_trozo_523E:
	defb 022h,008h,006h,00ah	; 523e

; ----------------------------------------------------------------------
; DATOS trozo_5242: El dibujo 34, en X 1576 y linea 48
;   0x5242..0x5246  (4 bytes)
DATA_trozo_5242:
	defb 022h,028h,006h,006h	; 5242

; ----------------------------------------------------------------------
; DATOS trozo_5246: El dibujo 34, en X 1608 y linea 16
;   0x5246..0x524a  (4 bytes)
DATA_trozo_5246:
	defb 022h,048h,006h,002h	; 5246

; ----------------------------------------------------------------------
; DATOS trozo_524A: El dibujo 34, en X 1512 y linea 16
;   0x524a..0x524e  (4 bytes)
DATA_trozo_524A:
	defb 022h,0e8h,005h,002h	; 524a

; ----------------------------------------------------------------------
; DATOS trozo_524E: El dibujo 34, en X 1448 y linea 48
;   0x524e..0x5252  (4 bytes)
DATA_trozo_524E:
	defb 022h,0a8h,005h,006h	; 524e

; ----------------------------------------------------------------------
; DATOS trozo_5252: El dibujo 34, en X 1480 y linea 80
;   0x5252..0x5256  (4 bytes)
DATA_trozo_5252:
	defb 022h,0c8h,005h,00ah	; 5252

; ----------------------------------------------------------------------
; DATOS trozo_5256: El dibujo 38, en X 1584 y linea 96
;   0x5256..0x525a  (4 bytes)
DATA_trozo_5256:
	defb 026h,030h,006h,00ch	; 5256

; ----------------------------------------------------------------------
; DATOS trozo_525A: El dibujo 38, en X 1608 y linea 80
;   0x525a..0x525e  (4 bytes)
DATA_trozo_525A:
	defb 026h,048h,006h,00ah	; 525a

; ----------------------------------------------------------------------
; DATOS trozo_525E: El dibujo 38, en X 1632 y linea 64
;   0x525e..0x5262  (4 bytes)
DATA_trozo_525E:
	defb 026h,060h,006h,008h	; 525e

; ----------------------------------------------------------------------
; DATOS trozo_5262: El dibujo 38, en X 1656 y linea 48
;   0x5262..0x5266  (4 bytes)
DATA_trozo_5262:
	defb 026h,078h,006h,006h	; 5262

; ----------------------------------------------------------------------
; DATOS trozo_5266: El dibujo 38, en X 1680 y linea 32
;   0x5266..0x526a  (4 bytes)
DATA_trozo_5266:
	defb 026h,090h,006h,004h	; 5266

; ----------------------------------------------------------------------
; DATOS trozo_526A: El dibujo 34, en X 448 y linea 16
;   0x526a..0x526e  (4 bytes)
DATA_trozo_526A:
	defb 022h,0c0h,001h,002h	; 526a

; ----------------------------------------------------------------------
; DATOS trozo_526E: El dibujo 34, en X 416 y linea 80
;   0x526e..0x5272  (4 bytes)
DATA_trozo_526E:
	defb 022h,0a0h,001h,00ah	; 526e

; ----------------------------------------------------------------------
; DATOS trozo_5272: El dibujo 34, en X 704 y linea 80
;   0x5272..0x5276  (4 bytes)
DATA_trozo_5272:
	defb 022h,0c0h,002h,00ah	; 5272

; ----------------------------------------------------------------------
; DATOS trozo_5276: El dibujo 34, en X 736 y linea 48
;   0x5276..0x527a  (4 bytes)
DATA_trozo_5276:
	defb 022h,0e0h,002h,006h	; 5276

; ----------------------------------------------------------------------
; DATOS trozo_527A: El dibujo 27, en X 704 y linea 48
;   0x527a..0x527e  (4 bytes)
DATA_trozo_527A:
	defb 01bh,0c0h,002h,006h	; 527a

; ----------------------------------------------------------------------
; DATOS trozo_527E: El dibujo 26, en X 736 y linea 80
;   0x527e..0x5282  (4 bytes)
DATA_trozo_527E:
	defb 01ah,0e0h,002h,00ah	; 527e

; ----------------------------------------------------------------------
; DATOS trozo_5282: El dibujo 32, en X 104 y linea 56, repetido
;   0x5282..0x5288  (6 bytes)
DATA_trozo_5282:
	defb 020h,068h,080h,007h,002h,008h	; 5282

; ----------------------------------------------------------------------
; DATOS trozo_5288: El dibujo 0, en X 152 y linea 128
;   0x5288..0x528c  (4 bytes)
DATA_trozo_5288:
	defb 000h,098h,000h,010h	; 5288

; ----------------------------------------------------------------------
; DATOS trozo_528C: El dibujo 0, en X 584 y linea 112, repetido
;   0x528c..0x5292  (6 bytes)
DATA_trozo_528C:
	defb 000h,048h,082h,00eh,012h,004h	; 528c

; ----------------------------------------------------------------------
; DATOS trozo_5292: El dibujo 0, en X 1112 y linea 112
;   0x5292..0x5296  (4 bytes)
DATA_trozo_5292:
	defb 000h,058h,004h,00eh	; 5292

; ----------------------------------------------------------------------
; DATOS trozo_5296: El dibujo 23, en X 344 y linea 48
;   0x5296..0x529a  (4 bytes)
DATA_trozo_5296:
	defb 017h,058h,001h,006h	; 5296

; ----------------------------------------------------------------------
; DATOS trozo_529A: El dibujo 1, en X 32 y linea 128
;   0x529a..0x529e  (4 bytes)
DATA_trozo_529A:
	defb 001h,020h,000h,010h	; 529a

; ----------------------------------------------------------------------
; DATOS trozo_529E: El dibujo 7, en X 120 y linea 104
;   0x529e..0x52a2  (4 bytes)
DATA_trozo_529E:
	defb 007h,078h,000h,00dh	; 529e

; ----------------------------------------------------------------------
; DATOS trozo_52A2: El dibujo 1, en X 152 y linea 112
;   0x52a2..0x52a6  (4 bytes)
DATA_trozo_52A2:
	defb 001h,098h,000h,00eh	; 52a2

; ----------------------------------------------------------------------
; DATOS trozo_52A6: El dibujo 6, en X 120 y linea 8, repetido
;   0x52a6..0x52ac  (6 bytes)
DATA_trozo_52A6:
	defb 006h,078h,080h,001h,001h,00ch	; 52a6

; ----------------------------------------------------------------------
; DATOS trozo_52AC: El dibujo 8, en X 232 y linea 48
;   0x52ac..0x52b0  (4 bytes)
DATA_trozo_52AC:
	defb 008h,0e8h,000h,006h	; 52ac

; ----------------------------------------------------------------------
; DATOS trozo_52B0: El dibujo 5, en X 232 y linea 80
;   0x52b0..0x52b4  (4 bytes)
DATA_trozo_52B0:
	defb 005h,0e8h,000h,00ah	; 52b0

; ----------------------------------------------------------------------
; DATOS trozo_52B4: El dibujo 11, en X 104 y linea 40
;   0x52b4..0x52b8  (4 bytes)
DATA_trozo_52B4:
	defb 00bh,068h,000h,005h	; 52b4

; ----------------------------------------------------------------------
; DATOS trozo_52B8: El dibujo 1, en X 344 y linea 128
;   0x52b8..0x52bc  (4 bytes)
DATA_trozo_52B8:
	defb 001h,058h,001h,010h	; 52b8

; ----------------------------------------------------------------------
; DATOS trozo_52BC: El dibujo 0, en X 344 y linea 112
;   0x52bc..0x52c0  (4 bytes)
DATA_trozo_52BC:
	defb 000h,058h,001h,00eh	; 52bc

; ----------------------------------------------------------------------
; DATOS trozo_52C0: El dibujo 0, en X 392 y linea 112, repetido
;   0x52c0..0x52c6  (6 bytes)
DATA_trozo_52C0:
	defb 000h,088h,081h,00eh,012h,004h	; 52c0

; ----------------------------------------------------------------------
; DATOS trozo_52C6: El dibujo 1, en X 536 y linea 112
;   0x52c6..0x52ca  (4 bytes)
DATA_trozo_52C6:
	defb 001h,018h,002h,00eh	; 52c6

; ----------------------------------------------------------------------
; DATOS trozo_52CA: El dibujo 0, en X 536 y linea 128
;   0x52ca..0x52ce  (4 bytes)
DATA_trozo_52CA:
	defb 000h,018h,002h,010h	; 52ca

; ----------------------------------------------------------------------
; DATOS trozo_52CE: El dibujo 1, en X 728 y linea 128
;   0x52ce..0x52d2  (4 bytes)
DATA_trozo_52CE:
	defb 001h,0d8h,002h,010h	; 52ce

; ----------------------------------------------------------------------
; DATOS trozo_52D2: El dibujo 0, en X 728 y linea 112
;   0x52d2..0x52d6  (4 bytes)
DATA_trozo_52D2:
	defb 000h,0d8h,002h,00eh	; 52d2

; ----------------------------------------------------------------------
; DATOS trozo_52D6: El dibujo 8, en X 624 y linea 48
;   0x52d6..0x52da  (4 bytes)
DATA_trozo_52D6:
	defb 008h,070h,002h,006h	; 52d6

; ----------------------------------------------------------------------
; DATOS trozo_52DA: El dibujo 5, en X 624 y linea 80
;   0x52da..0x52de  (4 bytes)
DATA_trozo_52DA:
	defb 005h,070h,002h,00ah	; 52da

; ----------------------------------------------------------------------
; DATOS trozo_52DE: El dibujo 1, en X 792 y linea 96
;   0x52de..0x52e2  (4 bytes)
DATA_trozo_52DE:
	defb 001h,018h,003h,00ch	; 52de

; ----------------------------------------------------------------------
; DATOS trozo_52E2: El dibujo 3, en X 776 y linea 96
;   0x52e2..0x52e6  (4 bytes)
DATA_trozo_52E2:
	defb 003h,008h,003h,00ch	; 52e2

; ----------------------------------------------------------------------
; DATOS trozo_52E6: El dibujo 2, en X 768 y linea 16, repetido
;   0x52e6..0x52ec  (6 bytes)
DATA_trozo_52E6:
	defb 002h,000h,083h,002h,001h,00ch	; 52e6

; ----------------------------------------------------------------------
; DATOS trozo_52EC: El dibujo 6, en X 1088 y linea 8, repetido
;   0x52ec..0x52f2  (6 bytes)
DATA_trozo_52EC:
	defb 006h,040h,084h,001h,001h,00ch	; 52ec

; ----------------------------------------------------------------------
; DATOS trozo_52F2: El dibujo 7, en X 1088 y linea 104
;   0x52f2..0x52f6  (4 bytes)
DATA_trozo_52F2:
	defb 007h,040h,004h,00dh	; 52f2

; ----------------------------------------------------------------------
; DATOS trozo_52F6: El dibujo 1, en X 1112 y linea 128
;   0x52f6..0x52fa  (4 bytes)
DATA_trozo_52F6:
	defb 001h,058h,004h,010h	; 52f6

; ----------------------------------------------------------------------
; DATOS trozo_52FA: El dibujo 0, en X 1160 y linea 112, repetido
;   0x52fa..0x5300  (6 bytes)
DATA_trozo_52FA:
	defb 000h,088h,084h,00eh,01eh,004h	; 52fa

; ----------------------------------------------------------------------
; DATOS trozo_5300: El dibujo 7, en X 1440 y linea 104
;   0x5300..0x5304  (4 bytes)
DATA_trozo_5300:
	defb 007h,0a0h,005h,00dh	; 5300

; ----------------------------------------------------------------------
; DATOS trozo_5304: El dibujo 6, en X 1440 y linea 8, repetido
;   0x5304..0x530a  (6 bytes)
DATA_trozo_5304:
	defb 006h,0a0h,085h,001h,001h,00ch	; 5304

; ----------------------------------------------------------------------
; DATOS trozo_530A: El dibujo 11, en X 1072 y linea 40
;   0x530a..0x530e  (4 bytes)
DATA_trozo_530A:
	defb 00bh,030h,004h,005h	; 530a

; ----------------------------------------------------------------------
; DATOS trozo_530E: El dibujo 11, en X 1424 y linea 40
;   0x530e..0x5312  (4 bytes)
DATA_trozo_530E:
	defb 00bh,090h,005h,005h	; 530e

; ----------------------------------------------------------------------
; DATOS trozo_5312: El dibujo 1, en X 1520 y linea 128
;   0x5312..0x5316  (4 bytes)
DATA_trozo_5312:
	defb 001h,0f0h,005h,010h	; 5312

; ----------------------------------------------------------------------
; DATOS trozo_5316: El dibujo 0, en X 1520 y linea 112
;   0x5316..0x531a  (4 bytes)
DATA_trozo_5316:
	defb 000h,0f0h,005h,00eh	; 5316

; ----------------------------------------------------------------------
; DATOS trozo_531A: El dibujo 6, en X 40 y linea 8, repetido
;   0x531a..0x5320  (6 bytes)
DATA_trozo_531A:
	defb 006h,028h,080h,001h,001h,00ch	; 531a

; ----------------------------------------------------------------------
; DATOS trozo_5320: El dibujo 7, en X 40 y linea 104
;   0x5320..0x5324  (4 bytes)
DATA_trozo_5320:
	defb 007h,028h,000h,00dh	; 5320

; ----------------------------------------------------------------------
; DATOS trozo_5324: El dibujo 11, en X 24 y linea 40
;   0x5324..0x5328  (4 bytes)
DATA_trozo_5324:
	defb 00bh,018h,000h,005h	; 5324

; ----------------------------------------------------------------------
; DATOS trozo_5328: El dibujo 32, en X 24 y linea 56, repetido
;   0x5328..0x532e  (6 bytes)
DATA_trozo_5328:
	defb 020h,018h,080h,007h,002h,008h	; 5328

; ----------------------------------------------------------------------
; DATOS trozo_532E: El dibujo 34, en X 48 y linea 48
;   0x532e..0x5332  (4 bytes)
DATA_trozo_532E:
	defb 022h,030h,000h,006h	; 532e

; ----------------------------------------------------------------------
; DATOS trozo_5332: El dibujo 26, en X 48 y linea 80
;   0x5332..0x5336  (4 bytes)
DATA_trozo_5332:
	defb 01ah,030h,000h,00ah	; 5332

; ----------------------------------------------------------------------
; DATOS trozo_5336: El dibujo 26, en X 48 y linea 16
;   0x5336..0x533a  (4 bytes)
DATA_trozo_5336:
	defb 01ah,030h,000h,002h	; 5336

; ----------------------------------------------------------------------
; DATOS trozo_533A: El dibujo 23, en X 160 y linea 48
;   0x533a..0x533e  (4 bytes)
DATA_trozo_533A:
	defb 017h,0a0h,000h,006h	; 533a

; ----------------------------------------------------------------------
; DATOS trozo_533E: El dibujo 34, en X 480 y linea 48
;   0x533e..0x5342  (4 bytes)
DATA_trozo_533E:
	defb 022h,0e0h,001h,006h	; 533e

; ----------------------------------------------------------------------
; DATOS trozo_5342: El dibujo 27, en X 480 y linea 16
;   0x5342..0x5346  (4 bytes)
DATA_trozo_5342:
	defb 01bh,0e0h,001h,002h	; 5342

; ----------------------------------------------------------------------
; DATOS trozo_5346: El dibujo 26, en X 512 y linea 16
;   0x5346..0x534a  (4 bytes)
DATA_trozo_5346:
	defb 01ah,000h,002h,002h	; 5346

; ----------------------------------------------------------------------
; DATOS trozo_534A: El dibujo 36, en X 512 y linea 48
;   0x534a..0x534e  (4 bytes)
DATA_trozo_534A:
	defb 024h,000h,002h,006h	; 534a

; ----------------------------------------------------------------------
; DATOS trozo_534E: El dibujo 37, en X 512 y linea 80
;   0x534e..0x5352  (4 bytes)
DATA_trozo_534E:
	defb 025h,000h,002h,00ah	; 534e

; ----------------------------------------------------------------------
; DATOS trozo_5352: El dibujo 36, en X 448 y linea 48
;   0x5352..0x5356  (4 bytes)
DATA_trozo_5352:
	defb 024h,0c0h,001h,006h	; 5352

; ----------------------------------------------------------------------
; DATOS trozo_5356: El dibujo 37, en X 448 y linea 80
;   0x5356..0x535a  (4 bytes)
DATA_trozo_5356:
	defb 025h,0c0h,001h,00ah	; 5356

; ----------------------------------------------------------------------
; DATOS trozo_535A: El dibujo 31, en X 944 y linea 32
;   0x535a..0x535e  (4 bytes)
DATA_trozo_535A:
	defb 01fh,0b0h,003h,004h	; 535a

; ----------------------------------------------------------------------
; DATOS trozo_535E: El dibujo 34, en X 1016 y linea 16
;   0x535e..0x5362  (4 bytes)
DATA_trozo_535E:
	defb 022h,0f8h,003h,002h	; 535e

; ----------------------------------------------------------------------
; DATOS trozo_5362: El dibujo 27, en X 1016 y linea 80
;   0x5362..0x5366  (4 bytes)
DATA_trozo_5362:
	defb 01bh,0f8h,003h,00ah	; 5362

; ----------------------------------------------------------------------
; DATOS trozo_5366: El dibujo 26, en X 1016 y linea 48
;   0x5366..0x536a  (4 bytes)
DATA_trozo_5366:
	defb 01ah,0f8h,003h,006h	; 5366

; ----------------------------------------------------------------------
; DATOS trozo_536A: El dibujo 33, en X 1480 y linea 48
;   0x536a..0x536e  (4 bytes)
DATA_trozo_536A:
	defb 021h,0c8h,005h,006h	; 536a

; ----------------------------------------------------------------------
; DATOS trozo_536E: El dibujo 33, en X 1544 y linea 48
;   0x536e..0x5372  (4 bytes)
DATA_trozo_536E:
	defb 021h,008h,006h,006h	; 536e

; ----------------------------------------------------------------------
; DATOS trozo_5372: El dibujo 37, en X 1336 y linea 80
;   0x5372..0x5376  (4 bytes)
DATA_trozo_5372:
	defb 025h,038h,005h,00ah	; 5372

; ----------------------------------------------------------------------
; DATOS trozo_5376: El dibujo 36, en X 1192 y linea 48
;   0x5376..0x537a  (4 bytes)
DATA_trozo_5376:
	defb 024h,0a8h,004h,006h	; 5376

; ----------------------------------------------------------------------
; DATOS trozo_537A: El dibujo 36, en X 1336 y linea 48
;   0x537a..0x537e  (4 bytes)
DATA_trozo_537A:
	defb 024h,038h,005h,006h	; 537a

; ----------------------------------------------------------------------
; DATOS trozo_537E: El dibujo 8, en X 1240 y linea 32
;   0x537e..0x5382  (4 bytes)
DATA_trozo_537E:
	defb 008h,0d8h,004h,004h	; 537e

; ----------------------------------------------------------------------
; DATOS trozo_5382: El dibujo 34, en X 1096 y linea 16
;   0x5382..0x5386  (4 bytes)
DATA_trozo_5382:
	defb 022h,048h,004h,002h	; 5382

; ----------------------------------------------------------------------
; DATOS trozo_5386: El dibujo 34, en X 1160 y linea 48
;   0x5386..0x538a  (4 bytes)
DATA_trozo_5386:
	defb 022h,088h,004h,006h	; 5386

; ----------------------------------------------------------------------
; DATOS trozo_538A: El dibujo 34, en X 1096 y linea 80
;   0x538a..0x538e  (4 bytes)
DATA_trozo_538A:
	defb 022h,048h,004h,00ah	; 538a

; ----------------------------------------------------------------------
; DATOS trozo_538E: El dibujo 26, en X 1096 y linea 48
;   0x538e..0x5392  (4 bytes)
DATA_trozo_538E:
	defb 01ah,048h,004h,006h	; 538e

; ----------------------------------------------------------------------
; DATOS trozo_5392: El dibujo 26, en X 1160 y linea 16
;   0x5392..0x5396  (4 bytes)
DATA_trozo_5392:
	defb 01ah,088h,004h,002h	; 5392

; ----------------------------------------------------------------------
; DATOS trozo_5396: El dibujo 27, en X 1128 y linea 16
;   0x5396..0x539a  (4 bytes)
DATA_trozo_5396:
	defb 01bh,068h,004h,002h	; 5396

; ----------------------------------------------------------------------
; DATOS trozo_539A: El dibujo 27, en X 1128 y linea 80, repetido
;   0x539a..0x53a0  (6 bytes)
DATA_trozo_539A:
	defb 01bh,068h,084h,00ah,008h,004h	; 539a

; ----------------------------------------------------------------------
; DATOS trozo_53A0: El dibujo 27, en X 1192 y linea 16
;   0x53a0..0x53a4  (4 bytes)
DATA_trozo_53A0:
	defb 01bh,0a8h,004h,002h	; 53a0

; ----------------------------------------------------------------------
; DATOS trozo_53A4: El dibujo 12, en X 1296 y linea 64
;   0x53a4..0x53a8  (4 bytes)
DATA_trozo_53A4:
	defb 00ch,010h,005h,008h	; 53a4

; ----------------------------------------------------------------------
; DATOS trozo_53A8: El dibujo 34, en X 1368 y linea 48
;   0x53a8..0x53ac  (4 bytes)
DATA_trozo_53A8:
	defb 022h,058h,005h,006h	; 53a8

; ----------------------------------------------------------------------
; DATOS trozo_53AC: El dibujo 34, en X 1336 y linea 16
;   0x53ac..0x53b0  (4 bytes)
DATA_trozo_53AC:
	defb 022h,038h,005h,002h	; 53ac

; ----------------------------------------------------------------------
; DATOS trozo_53B0: El dibujo 27, en X 1368 y linea 16
;   0x53b0..0x53b4  (4 bytes)
DATA_trozo_53B0:
	defb 01bh,058h,005h,002h	; 53b0

; ----------------------------------------------------------------------
; DATOS trozo_53B4: El dibujo 27, en X 1368 y linea 80
;   0x53b4..0x53b8  (4 bytes)
DATA_trozo_53B4:
	defb 01bh,058h,005h,00ah	; 53b4

; ----------------------------------------------------------------------
; DATOS trozo_53B8: El dibujo 23, en X 1128 y linea 48
;   0x53b8..0x53bc  (4 bytes)
DATA_trozo_53B8:
	defb 017h,068h,004h,006h	; 53b8

; ----------------------------------------------------------------------
; DATOS trozo_53BC: El dibujo 39, en X 328 y linea 112
;   0x53bc..0x53c0  (4 bytes)
DATA_trozo_53BC:
	defb 027h,048h,001h,00eh	; 53bc

; ----------------------------------------------------------------------
; DATOS trozo_53C0: El dibujo 40, en X 248 y linea 128
;   0x53c0..0x53c4  (4 bytes)
DATA_trozo_53C0:
	defb 028h,0f8h,000h,010h	; 53c0

; ----------------------------------------------------------------------
; DATOS trozo_53C4: El dibujo 21, en X 904 y linea 128
;   0x53c4..0x53c8  (4 bytes)
DATA_trozo_53C4:
	defb 015h,088h,003h,010h	; 53c4

; ----------------------------------------------------------------------
; DATOS trozo_53C8: El dibujo 40, en X 840 y linea 112, repetido
;   0x53c8..0x53ce  (6 bytes)
DATA_trozo_53C8:
	defb 028h,048h,083h,00eh,002h,004h	; 53c8

; ----------------------------------------------------------------------
; DATOS trozo_53CE: El dibujo 40, en X 824 y linea 128
;   0x53ce..0x53d2  (4 bytes)
DATA_trozo_53CE:
	defb 028h,038h,003h,010h	; 53ce

; ----------------------------------------------------------------------
; DATOS trozo_53D2: El dibujo 39, en X 904 y linea 96, repetido
;   0x53d2..0x53d8  (6 bytes)
DATA_trozo_53D2:
	defb 027h,088h,083h,00ch,002h,004h	; 53d2

; ----------------------------------------------------------------------
; DATOS trozo_53D8: El dibujo 39, en X 920 y linea 96
;   0x53d8..0x53dc  (4 bytes)
DATA_trozo_53D8:
	defb 027h,098h,003h,00ch	; 53d8

; ----------------------------------------------------------------------
; DATOS trozo_53DC: El dibujo 35, en X 448 y linea 112
;   0x53dc..0x53e0  (4 bytes)
DATA_trozo_53DC:
	defb 0a3h,0c0h,001h,00eh	; 53dc

; ----------------------------------------------------------------------
; DATOS trozo_53E0: El dibujo 35, en X 512 y linea 112
;   0x53e0..0x53e4  (4 bytes)
DATA_trozo_53E0:
	defb 0a3h,000h,002h,00eh	; 53e0

; ----------------------------------------------------------------------
; DATOS trozo_53E4: El dibujo 35, en X 1192 y linea 112
;   0x53e4..0x53e8  (4 bytes)
DATA_trozo_53E4:
	defb 0a3h,0a8h,004h,00eh	; 53e4

; ----------------------------------------------------------------------
; DATOS trozo_53E8: El dibujo 35, en X 1336 y linea 112
;   0x53e8..0x53ec  (4 bytes)
DATA_trozo_53E8:
	defb 0a3h,038h,005h,00eh	; 53e8

; ----------------------------------------------------------------------
; DATOS trozo_53EC: El dibujo 22, en X 1240 y linea 64
;   0x53ec..0x53f0  (4 bytes)
DATA_trozo_53EC:
	defb 016h,0d8h,004h,008h	; 53ec

; ----------------------------------------------------------------------
; DATOS trozo_53F0: El dibujo 10, en X 1296 y linea 80
;   0x53f0..0x53f4  (4 bytes)
DATA_trozo_53F0:
	defb 00ah,010h,005h,00ah	; 53f0

; ----------------------------------------------------------------------
; DATOS trozo_53F4: El dibujo 15, en X 1240 y linea 80
;   0x53f4..0x53f8  (4 bytes)
DATA_trozo_53F4:
	defb 00fh,0d8h,004h,00ah	; 53f4

; ----------------------------------------------------------------------
; DATOS trozo_53F8: El dibujo 17, en X 1272 y linea 128
;   0x53f8..0x53fc  (4 bytes)
DATA_trozo_53F8:
	defb 011h,0f8h,004h,010h	; 53f8

; ----------------------------------------------------------------------
; DATOS trozo_53FC: El dibujo 17, en X 696 y linea 112
;   0x53fc..0x5400  (4 bytes)
DATA_trozo_53FC:
	defb 011h,0b8h,002h,00eh	; 53fc

; ----------------------------------------------------------------------
; DATOS trozo_5400: El dibujo 21, en X 344 y linea 112
;   0x5400..0x5404  (4 bytes)
DATA_trozo_5400:
	defb 015h,058h,001h,00eh	; 5400

; ----------------------------------------------------------------------
; DATOS trozo_5404: El dibujo 21, en X 328 y linea 128
;   0x5404..0x5408  (4 bytes)
DATA_trozo_5404:
	defb 015h,048h,001h,010h	; 5404

; ----------------------------------------------------------------------
; DATOS trozo_5408: El dibujo 39, en X 264 y linea 112, repetido
;   0x5408..0x540e  (6 bytes)
DATA_trozo_5408:
	defb 027h,008h,081h,00eh,008h,004h	; 5408

; ----------------------------------------------------------------------
; DATOS trozo_540E: El dibujo 20, en X 248 y linea 112
;   0x540e..0x5412  (4 bytes)
DATA_trozo_540E:
	defb 014h,0f8h,000h,00eh	; 540e

; ----------------------------------------------------------------------
; DATOS trozo_5412: El dibujo 20, en X 232 y linea 128
;   0x5412..0x5416  (4 bytes)
DATA_trozo_5412:
	defb 014h,0e8h,000h,010h	; 5412

; ----------------------------------------------------------------------
; DATOS trozo_5416: El dibujo 20, en X 824 y linea 112
;   0x5416..0x541a  (4 bytes)
DATA_trozo_5416:
	defb 014h,038h,003h,00eh	; 5416

; ----------------------------------------------------------------------
; DATOS trozo_541A: El dibujo 20, en X 840 y linea 96
;   0x541a..0x541e  (4 bytes)
DATA_trozo_541A:
	defb 014h,048h,003h,00ch	; 541a

; ----------------------------------------------------------------------
; DATOS trozo_541E: El dibujo 20, en X 808 y linea 128
;   0x541e..0x5422  (4 bytes)
DATA_trozo_541E:
	defb 014h,028h,003h,010h	; 541e

; ----------------------------------------------------------------------
; DATOS trozo_5422: El dibujo 21, en X 920 y linea 112
;   0x5422..0x5426  (4 bytes)
DATA_trozo_5422:
	defb 015h,098h,003h,00eh	; 5422

; ----------------------------------------------------------------------
; DATOS trozo_5426: El dibujo 21, en X 936 y linea 96
;   0x5426..0x542a  (4 bytes)
DATA_trozo_5426:
	defb 015h,0a8h,003h,00ch	; 5426

; ----------------------------------------------------------------------
; DATOS trozo_542A: El dibujo 17, en X 936 y linea 128
;   0x542a..0x542e  (4 bytes)
DATA_trozo_542A:
	defb 011h,0a8h,003h,010h	; 542a

; ----------------------------------------------------------------------
; DATOS trozo_542E: El dibujo 18, en X 1568 y linea 112
;   0x542e..0x5432  (4 bytes)
DATA_trozo_542E:
	defb 012h,020h,006h,00eh	; 542e

; ----------------------------------------------------------------------
; DATOS trozo_5432: El dibujo 14, en X 1568 y linea 128
;   0x5432..0x5436  (4 bytes)
DATA_trozo_5432:
	defb 00eh,020h,006h,010h	; 5432

; ----------------------------------------------------------------------
; DATOS trozo_5436: El dibujo 14, en X 1592 y linea 112
;   0x5436..0x543a  (4 bytes)
DATA_trozo_5436:
	defb 00eh,038h,006h,00eh	; 5436

; ----------------------------------------------------------------------
; DATOS trozo_543A: El dibujo 14, en X 1616 y linea 96
;   0x543a..0x543e  (4 bytes)
DATA_trozo_543A:
	defb 00eh,050h,006h,00ch	; 543a

; ----------------------------------------------------------------------
; DATOS trozo_543E: El dibujo 14, en X 1640 y linea 80
;   0x543e..0x5442  (4 bytes)
DATA_trozo_543E:
	defb 00eh,068h,006h,00ah	; 543e

; ----------------------------------------------------------------------
; DATOS trozo_5442: El dibujo 14, en X 1664 y linea 64
;   0x5442..0x5446  (4 bytes)
DATA_trozo_5442:
	defb 00eh,080h,006h,008h	; 5442

; ----------------------------------------------------------------------
; DATOS trozo_5446: El dibujo 14, en X 1688 y linea 48
;   0x5446..0x544a  (4 bytes)
DATA_trozo_5446:
	defb 00eh,098h,006h,006h	; 5446

; ----------------------------------------------------------------------
; DATOS trozo_544A: El dibujo 14, en X 1712 y linea 32
;   0x544a..0x544e  (4 bytes)
DATA_trozo_544A:
	defb 00eh,0b0h,006h,004h	; 544a

; ----------------------------------------------------------------------
; DATOS trozo_544E: El dibujo 16, en X 1688 y linea 32
;   0x544e..0x5452  (4 bytes)
DATA_trozo_544E:
	defb 010h,098h,006h,004h	; 544e

; ----------------------------------------------------------------------
; DATOS trozo_5452: El dibujo 16, en X 1664 y linea 48
;   0x5452..0x5456  (4 bytes)
DATA_trozo_5452:
	defb 010h,080h,006h,006h	; 5452

; ----------------------------------------------------------------------
; DATOS trozo_5456: El dibujo 16, en X 1640 y linea 64
;   0x5456..0x545a  (4 bytes)
DATA_trozo_5456:
	defb 010h,068h,006h,008h	; 5456

; ----------------------------------------------------------------------
; DATOS trozo_545A: El dibujo 16, en X 1616 y linea 80
;   0x545a..0x545e  (4 bytes)
DATA_trozo_545A:
	defb 010h,050h,006h,00ah	; 545a

; ----------------------------------------------------------------------
; DATOS trozo_545E: El dibujo 16, en X 1592 y linea 96
;   0x545e..0x5462  (4 bytes)
DATA_trozo_545E:
	defb 010h,038h,006h,00ch	; 545e

; ----------------------------------------------------------------------
; DATOS trozo_5462: El dibujo 19, en X 1264 y linea 64, repetido
;   0x5462..0x5468  (6 bytes)
DATA_trozo_5462:
	defb 093h,0f0h,084h,008h,004h,006h	; 5462

; ----------------------------------------------------------------------
; DATOS trozo_5468: El dibujo 32, en X 0 y linea 16, repetido
;   0x5468..0x546e  (6 bytes)
DATA_trozo_5468:
	defb 020h,000h,080h,002h,002h,010h	; 5468

; ----------------------------------------------------------------------
; DATOS trozo_546E: El dibujo 32, en X 80 y linea 16, repetido
;   0x546e..0x5474  (6 bytes)
DATA_trozo_546E:
	defb 020h,050h,080h,002h,002h,010h	; 546e

; ----------------------------------------------------------------------
; DATOS trozo_5474: El dibujo 32, en X 1048 y linea 16, repetido
;   0x5474..0x547a  (6 bytes)
DATA_trozo_5474:
	defb 020h,018h,084h,002h,002h,010h	; 5474

; ----------------------------------------------------------------------
; DATOS trozo_547A: El dibujo 32, en X 1400 y linea 16, repetido
;   0x547a..0x5480  (6 bytes)
DATA_trozo_547A:
	defb 020h,078h,085h,002h,002h,010h	; 547a

; ----------------------------------------------------------------------
; DATOS trozo_5480: El dibujo 9, en X 1416 y linea 32
;   0x5480..0x5484  (4 bytes)
DATA_trozo_5480:
	defb 009h,088h,005h,004h	; 5480

; ----------------------------------------------------------------------
; DATOS trozo_5484: El dibujo 6, en X 1416 y linea 64, repetido
;   0x5484..0x548a  (6 bytes)
DATA_trozo_5484:
	defb 006h,088h,085h,008h,001h,008h	; 5484

; ----------------------------------------------------------------------
; DATOS trozo_548A: El dibujo 4, en X 1416 y linea 128
;   0x548a..0x548e  (4 bytes)
DATA_trozo_548A:
	defb 004h,088h,005h,010h	; 548a

; ----------------------------------------------------------------------
; DATOS trozo_548E: El dibujo 13, en X 1424 y linea 32
;   0x548e..0x5492  (4 bytes)
DATA_trozo_548E:
	defb 00dh,090h,005h,004h	; 548e

; ----------------------------------------------------------------------
; DATOS trozo_5492: El dibujo 9, en X 1064 y linea 32
;   0x5492..0x5496  (4 bytes)
DATA_trozo_5492:
	defb 009h,028h,004h,004h	; 5492

; ----------------------------------------------------------------------
; DATOS trozo_5496: El dibujo 13, en X 1072 y linea 32
;   0x5496..0x549a  (4 bytes)
DATA_trozo_5496:
	defb 00dh,030h,004h,004h	; 5496

; ----------------------------------------------------------------------
; DATOS trozo_549A: El dibujo 6, en X 1064 y linea 64, repetido
;   0x549a..0x54a0  (6 bytes)
DATA_trozo_549A:
	defb 006h,028h,084h,008h,001h,008h	; 549a

; ----------------------------------------------------------------------
; DATOS trozo_54A0: El dibujo 4, en X 1064 y linea 128
;   0x54a0..0x54a4  (4 bytes)
DATA_trozo_54A0:
	defb 004h,028h,004h,010h	; 54a0

; ----------------------------------------------------------------------
; DATOS trozo_54A4: El dibujo 4, en X 16 y linea 128
;   0x54a4..0x54a8  (4 bytes)
DATA_trozo_54A4:
	defb 004h,010h,000h,010h	; 54a4

; ----------------------------------------------------------------------
; DATOS trozo_54A8: El dibujo 4, en X 96 y linea 128
;   0x54a8..0x54ac  (4 bytes)
DATA_trozo_54A8:
	defb 004h,060h,000h,010h	; 54a8

; ----------------------------------------------------------------------
; DATOS trozo_54AC: El dibujo 6, en X 16 y linea 64, repetido
;   0x54ac..0x54b2  (6 bytes)
DATA_trozo_54AC:
	defb 006h,010h,080h,008h,001h,008h	; 54ac

; ----------------------------------------------------------------------
; DATOS trozo_54B2: El dibujo 6, en X 96 y linea 64, repetido
;   0x54b2..0x54b8  (6 bytes)
DATA_trozo_54B2:
	defb 006h,060h,080h,008h,001h,008h	; 54b2

; ----------------------------------------------------------------------
; DATOS trozo_54B8: El dibujo 9, en X 96 y linea 32
;   0x54b8..0x54bc  (4 bytes)
DATA_trozo_54B8:
	defb 009h,060h,000h,004h	; 54b8

; ----------------------------------------------------------------------
; DATOS trozo_54BC: El dibujo 9, en X 16 y linea 32
;   0x54bc..0x54c0  (4 bytes)
DATA_trozo_54BC:
	defb 009h,010h,000h,004h	; 54bc

; ----------------------------------------------------------------------
; DATOS trozo_54C0: El dibujo 13, en X 104 y linea 32
;   0x54c0..0x54c4  (4 bytes)
DATA_trozo_54C0:
	defb 00dh,068h,000h,004h	; 54c0

; ----------------------------------------------------------------------
; DATOS trozo_54C4: El dibujo 13, en X 24 y linea 32
;   0x54c4..0x54c8  (4 bytes)
DATA_trozo_54C4:
	defb 00dh,018h,000h,004h	; 54c4

; ----------------------------------------------------------------------
; DATOS trozo_54C8: El dibujo 27, en X 1320 y linea 80
;   0x54c8..0x54cc  (4 bytes)
DATA_trozo_54C8:
	defb 01bh,028h,005h,00ah	; 54c8

; ----------------------------------------------------------------------
; DATOS trozo_54CC: El dibujo 27, en X 32 y linea 16
;   0x54cc..0x54d0  (4 bytes)
DATA_trozo_54CC:
	defb 01bh,020h,000h,002h	; 54cc

; ----------------------------------------------------------------------
; DATOS trozo_54D0: El dibujo 26, en X 32 y linea 48
;   0x54d0..0x54d4  (4 bytes)
DATA_trozo_54D0:
	defb 01ah,020h,000h,006h	; 54d0

; ----------------------------------------------------------------------
; DATOS trozo_54D4: El dibujo 34, en X 32 y linea 80
;   0x54d4..0x54d8  (4 bytes)
DATA_trozo_54D4:
	defb 022h,020h,000h,00ah	; 54d4

; ----------------------------------------------------------------------
; DATOS trozo_54D8: El dibujo 0, en X 24 y linea 112, repetido
;   0x54d8..0x54de  (6 bytes)
DATA_trozo_54D8:
	defb 000h,018h,080h,00eh,006h,004h	; 54d8

; ----------------------------------------------------------------------
; DATOS trozo_54DE: El dibujo 34, en X 1384 y linea 16
;   0x54de..0x54e2  (4 bytes)
DATA_trozo_54DE:
	defb 022h,068h,005h,002h	; 54de

; ----------------------------------------------------------------------
; DATOS trozo_54E2: El dibujo 27, en X 1384 y linea 80
;   0x54e2..0x54e6  (4 bytes)
DATA_trozo_54E2:
	defb 01bh,068h,005h,00ah	; 54e2

; ----------------------------------------------------------------------
; DATOS trozo_54E6: El dibujo 26, en X 1384 y linea 48
;   0x54e6..0x54ea  (4 bytes)
DATA_trozo_54E6:
	defb 01ah,068h,005h,006h	; 54e6

; ----------------------------------------------------------------------
; DATOS trozo_54EA: El dibujo 0, en X 1720 y linea 112, repetido
;   0x54ea..0x54f0  (6 bytes)
DATA_trozo_54EA:
	defb 000h,0b8h,086h,00eh,006h,004h	; 54ea

; ----------------------------------------------------------------------
; DATOS trozo_54F0: El dibujo 0, en X 840 y linea 96
;   0x54f0..0x54f4  (4 bytes)
DATA_trozo_54F0:
	defb 000h,048h,003h,00ch	; 54f0

; ----------------------------------------------------------------------
; DATOS trozo_54F4: El dibujo 0, en X 120 y linea 112, repetido
;   0x54f4..0x54fa  (6 bytes)
DATA_trozo_54F4:
	defb 000h,078h,080h,00eh,006h,004h	; 54f4

; ----------------------------------------------------------------------
; DATOS trozo_54FA: El dibujo 0, en X 1432 y linea 112, repetido
;   0x54fa..0x5500  (6 bytes)
DATA_trozo_54FA:
	defb 000h,098h,085h,00eh,00ch,004h	; 54fa

; ----------------------------------------------------------------------
; DATOS trozo_5500: El dibujo 0, en X 1032 y linea 112, repetido
;   0x5500..0x5506  (6 bytes)
DATA_trozo_5500:
	defb 000h,008h,084h,00eh,00ch,004h	; 5500

; ----------------------------------------------------------------------
; DATOS trozo_5506: El dibujo 0, en X 216 y linea 112, repetido
;   0x5506..0x550c  (6 bytes)
DATA_trozo_5506:
	defb 000h,0d8h,080h,00eh,012h,004h	; 5506

; ----------------------------------------------------------------------
; DATOS trozo_550C: El dibujo 27, en X 192 y linea 80, repetido
;   0x550c..0x5512  (6 bytes)
DATA_trozo_550C:
	defb 01bh,0c0h,080h,00ah,008h,004h	; 550c

; ----------------------------------------------------------------------
; DATOS trozo_5512: El dibujo 34, en X 608 y linea 80
;   0x5512..0x5516  (4 bytes)
DATA_trozo_5512:
	defb 022h,060h,002h,00ah	; 5512

; ----------------------------------------------------------------------
; DATOS trozo_5516: El dibujo 27, en X 448 y linea 80
;   0x5516..0x551a  (4 bytes)
DATA_trozo_5516:
	defb 01bh,0c0h,001h,00ah	; 5516

; ----------------------------------------------------------------------
; DATOS trozo_551A: El dibujo 27, en X 416 y linea 48, repetido
;   0x551a..0x5520  (6 bytes)
DATA_trozo_551A:
	defb 01bh,0a0h,081h,006h,008h,004h	; 551a

; ----------------------------------------------------------------------
; DATOS trozo_5520: El dibujo 27, en X 1024 y linea 16, repetido
;   0x5520..0x5526  (6 bytes)
DATA_trozo_5520:
	defb 01bh,000h,084h,002h,004h,00ch	; 5520

; ----------------------------------------------------------------------
; DATOS trozo_5526: El dibujo 26, en X 384 y linea 16, repetido
;   0x5526..0x552c  (6 bytes)
DATA_trozo_5526:
	defb 01ah,080h,081h,002h,008h,004h	; 5526

; ----------------------------------------------------------------------
; DATOS trozo_552C: El dibujo 26, en X 288 y linea 80
;   0x552c..0x5530  (4 bytes)
DATA_trozo_552C:
	defb 01ah,020h,001h,00ah	; 552c

; ----------------------------------------------------------------------
; DATOS trozo_5530: El dibujo 27, en X 256 y linea 80
;   0x5530..0x5534  (4 bytes)
DATA_trozo_5530:
	defb 01bh,000h,001h,00ah	; 5530

; ----------------------------------------------------------------------
; DATOS trozo_5534: El dibujo 27, en X 544 y linea 16, repetido
;   0x5534..0x553a  (6 bytes)
DATA_trozo_5534:
	defb 01bh,020h,082h,002h,008h,004h	; 5534

; ----------------------------------------------------------------------
; DATOS trozo_553A: El dibujo 26, en X 288 y linea 16
;   0x553a..0x553e  (4 bytes)
DATA_trozo_553A:
	defb 01ah,020h,001h,002h	; 553a

; ----------------------------------------------------------------------
; DATOS trozo_553E: El dibujo 27, en X 128 y linea 16
;   0x553e..0x5542  (4 bytes)
DATA_trozo_553E:
	defb 01bh,080h,000h,002h	; 553e

; ----------------------------------------------------------------------
; DATOS trozo_5542: El dibujo 27, en X 320 y linea 16
;   0x5542..0x5546  (4 bytes)
DATA_trozo_5542:
	defb 01bh,040h,001h,002h	; 5542

; ----------------------------------------------------------------------
; DATOS trozo_5546: El dibujo 27, en X 192 y linea 48, repetido
;   0x5546..0x554c  (6 bytes)
DATA_trozo_5546:
	defb 01bh,0c0h,080h,006h,008h,004h	; 5546

; ----------------------------------------------------------------------
; DATOS trozo_554C: El dibujo 26, en X 192 y linea 16, repetido
;   0x554c..0x5552  (6 bytes)
DATA_trozo_554C:
	defb 01ah,0c0h,080h,002h,008h,004h	; 554c

; ----------------------------------------------------------------------
; DATOS trozo_5552: El dibujo 24, en X 208 y linea 48
;   0x5552..0x5556  (4 bytes)
DATA_trozo_5552:
	defb 018h,0d0h,000h,006h	; 5552

; ----------------------------------------------------------------------
; DATOS trozo_5556: El dibujo 25, en X 200 y linea 32
;   0x5556..0x555a  (4 bytes)
DATA_trozo_5556:
	defb 019h,0c8h,000h,004h	; 5556

; ----------------------------------------------------------------------
; DATOS trozo_555A: El dibujo 26, en X 672 y linea 16
;   0x555a..0x555e  (4 bytes)
DATA_trozo_555A:
	defb 01ah,0a0h,002h,002h	; 555a

; ----------------------------------------------------------------------
; DATOS trozo_555E: El dibujo 27, en X 384 y linea 48
;   0x555e..0x5562  (4 bytes)
DATA_trozo_555E:
	defb 01bh,080h,001h,006h	; 555e

; ----------------------------------------------------------------------
; DATOS trozo_5562: El dibujo 24, en X 400 y linea 48
;   0x5562..0x5566  (4 bytes)
DATA_trozo_5562:
	defb 018h,090h,001h,006h	; 5562

; ----------------------------------------------------------------------
; DATOS trozo_5566: El dibujo 25, en X 392 y linea 32
;   0x5566..0x556a  (4 bytes)
DATA_trozo_5566:
	defb 019h,088h,001h,004h	; 5566

; ----------------------------------------------------------------------
; DATOS trozo_556A: El dibujo 27, en X 352 y linea 80
;   0x556a..0x556e  (4 bytes)
DATA_trozo_556A:
	defb 01bh,060h,001h,00ah	; 556a

; ----------------------------------------------------------------------
; DATOS trozo_556E: El dibujo 26, en X 384 y linea 80
;   0x556e..0x5572  (4 bytes)
DATA_trozo_556E:
	defb 01ah,080h,001h,00ah	; 556e

; ----------------------------------------------------------------------
; DATOS trozo_5572: El dibujo 27, en X 704 y linea 16, repetido
;   0x5572..0x5578  (6 bytes)
DATA_trozo_5572:
	defb 01bh,0c0h,082h,002h,008h,004h	; 5572

; ----------------------------------------------------------------------
; DATOS trozo_5578: El dibujo 27, en X 576 y linea 48
;   0x5578..0x557c  (4 bytes)
DATA_trozo_5578:
	defb 01bh,040h,002h,006h	; 5578

; ----------------------------------------------------------------------
; DATOS trozo_557C: El dibujo 26, en X 576 y linea 16
;   0x557c..0x5580  (4 bytes)
DATA_trozo_557C:
	defb 01ah,040h,002h,002h	; 557c

; ----------------------------------------------------------------------
; DATOS trozo_5580: El dibujo 24, en X 592 y linea 48
;   0x5580..0x5584  (4 bytes)
DATA_trozo_5580:
	defb 018h,050h,002h,006h	; 5580

; ----------------------------------------------------------------------
; DATOS trozo_5584: El dibujo 25, en X 584 y linea 32
;   0x5584..0x5588  (4 bytes)
DATA_trozo_5584:
	defb 019h,048h,002h,004h	; 5584

; ----------------------------------------------------------------------
; DATOS trozo_5588: El dibujo 27, en X 544 y linea 80
;   0x5588..0x558c  (4 bytes)
DATA_trozo_5588:
	defb 01bh,020h,002h,00ah	; 5588

; ----------------------------------------------------------------------
; DATOS trozo_558C: El dibujo 26, en X 544 y linea 48
;   0x558c..0x5590  (4 bytes)
DATA_trozo_558C:
	defb 01ah,020h,002h,006h	; 558c

; ----------------------------------------------------------------------
; DATOS trozo_5590: El dibujo 26, en X 576 y linea 80
;   0x5590..0x5594  (4 bytes)
DATA_trozo_5590:
	defb 01ah,040h,002h,00ah	; 5590

; ----------------------------------------------------------------------
; DATOS trozo_5594: El dibujo 27, en X 640 y linea 16
;   0x5594..0x5598  (4 bytes)
DATA_trozo_5594:
	defb 01bh,080h,002h,002h	; 5594

; ----------------------------------------------------------------------
; DATOS trozo_5598: El dibujo 27, en X 640 y linea 80, repetido
;   0x5598..0x559e  (6 bytes)
DATA_trozo_5598:
	defb 01bh,080h,082h,00ah,008h,004h	; 5598

; ----------------------------------------------------------------------
; DATOS trozo_559E: El dibujo 26, en X 608 y linea 16, repetido
;   0x559e..0x55a4  (6 bytes)
DATA_trozo_559E:
	defb 01ah,060h,082h,002h,004h,008h	; 559e

; ----------------------------------------------------------------------
; DATOS trozo_55A4: El dibujo 27, en X 896 y linea 16, repetido
;   0x55a4..0x55aa  (6 bytes)
DATA_trozo_55A4:
	defb 01bh,080h,083h,002h,004h,008h	; 55a4

; ----------------------------------------------------------------------
; DATOS trozo_55AA: El dibujo 29, en X 888 y linea 16, repetido
;   0x55aa..0x55b0  (6 bytes)
DATA_trozo_55AA:
	defb 01dh,078h,083h,002h,001h,00ch	; 55aa

; ----------------------------------------------------------------------
; DATOS trozo_55B0: El dibujo 26, en X 928 y linea 16
;   0x55b0..0x55b4  (4 bytes)
DATA_trozo_55B0:
	defb 01ah,0a0h,003h,002h	; 55b0

; ----------------------------------------------------------------------
; DATOS trozo_55B4: El dibujo 26, en X 928 y linea 80
;   0x55b4..0x55b8  (4 bytes)
DATA_trozo_55B4:
	defb 01ah,0a0h,003h,00ah	; 55b4

; ----------------------------------------------------------------------
; DATOS trozo_55B8: El dibujo 30, en X 880 y linea 96
;   0x55b8..0x55bc  (4 bytes)
DATA_trozo_55B8:
	defb 01eh,070h,003h,00ch	; 55b8

; ----------------------------------------------------------------------
; DATOS trozo_55BC: El dibujo 28, en X 792 y linea 32, repetido
;   0x55bc..0x55c2  (6 bytes)
DATA_trozo_55BC:
	defb 01ch,018h,083h,004h,00ch,008h	; 55bc

; ----------------------------------------------------------------------
; DATOS trozo_55C2: El dibujo 31, en X 848 y linea 32
;   0x55c2..0x55c6  (4 bytes)
DATA_trozo_55C2:
	defb 01fh,050h,003h,004h	; 55c2

; ----------------------------------------------------------------------
; DATOS trozo_55C6: El dibujo 32, en X 1072 y linea 56, repetido
;   0x55c6..0x55cc  (6 bytes)
DATA_trozo_55C6:
	defb 020h,030h,084h,007h,002h,008h	; 55c6

; ----------------------------------------------------------------------
; DATOS trozo_55CC: El dibujo 32, en X 1432 y linea 56, repetido
;   0x55cc..0x55d2  (6 bytes)
DATA_trozo_55CC:
	defb 020h,098h,085h,007h,002h,008h	; 55cc

; ----------------------------------------------------------------------
; DATOS trozo_55D2: El dibujo 26, en X 320 y linea 80
;   0x55d2..0x55d6  (4 bytes)
DATA_trozo_55D2:
	defb 01ah,040h,001h,00ah	; 55d2

; ----------------------------------------------------------------------
; DATOS trozo_55D6: El dibujo 26, en X 360 y linea 48
;   0x55d6..0x55da  (4 bytes)
DATA_trozo_55D6:
	defb 01ah,068h,001h,006h	; 55d6

; ----------------------------------------------------------------------
; DATOS trozo_55DA: El dibujo 34, en X 312 y linea 48
;   0x55da..0x55de  (4 bytes)
DATA_trozo_55DA:
	defb 022h,038h,001h,006h	; 55da

; ----------------------------------------------------------------------
; DATOS trozo_55DE: El dibujo 34, en X 352 y linea 16
;   0x55de..0x55e2  (4 bytes)
DATA_trozo_55DE:
	defb 022h,060h,001h,002h	; 55de

; ----------------------------------------------------------------------
; DATOS trozo_55E2: El dibujo 34, en X 256 y linea 16
;   0x55e2..0x55e6  (4 bytes)
DATA_trozo_55E2:
	defb 022h,000h,001h,002h	; 55e2

; ----------------------------------------------------------------------
; DATOS trozo_55E6: El dibujo 34, en X 160 y linea 16
;   0x55e6..0x55ea  (4 bytes)
DATA_trozo_55E6:
	defb 022h,0a0h,000h,002h	; 55e6

; ----------------------------------------------------------------------
; DATOS trozo_55EA: El dibujo 34, en X 128 y linea 48
;   0x55ea..0x55ee  (4 bytes)
DATA_trozo_55EA:
	defb 022h,080h,000h,006h	; 55ea

; ----------------------------------------------------------------------
; DATOS trozo_55EE: El dibujo 27, en X 96 y linea 80, repetido
;   0x55ee..0x55f4  (6 bytes)
DATA_trozo_55EE:
	defb 01bh,060h,080h,00ah,00ch,004h	; 55ee

; ----------------------------------------------------------------------
; DATOS trozo_55F4: El dibujo 26, en X 992 y linea 16
;   0x55f4..0x55f8  (4 bytes)
DATA_trozo_55F4:
	defb 01ah,0e0h,003h,002h	; 55f4

; ----------------------------------------------------------------------
; DATOS trozo_55F8: El dibujo 26, en X 992 y linea 80
;   0x55f8..0x55fc  (4 bytes)
DATA_trozo_55F8:
	defb 01ah,0e0h,003h,00ah	; 55f8

; ----------------------------------------------------------------------
; DATOS trozo_55FC: El dibujo 34, en X 992 y linea 48
;   0x55fc..0x5600  (4 bytes)
DATA_trozo_55FC:
	defb 022h,0e0h,003h,006h	; 55fc

; ----------------------------------------------------------------------
; DATOS trozo_5600: El dibujo 34, en X 960 y linea 16
;   0x5600..0x5604  (4 bytes)
DATA_trozo_5600:
	defb 022h,0c0h,003h,002h	; 5600

; ----------------------------------------------------------------------
; DATOS trozo_5604: El dibujo 34, en X 928 y linea 48
;   0x5604..0x5608  (4 bytes)
DATA_trozo_5604:
	defb 022h,0a0h,003h,006h	; 5604

; ----------------------------------------------------------------------
; DATOS trozo_5608: El dibujo 34, en X 896 y linea 80
;   0x5608..0x560c  (4 bytes)
DATA_trozo_5608:
	defb 022h,080h,003h,00ah	; 5608

; ----------------------------------------------------------------------
; DATOS trozo_560C: El dibujo 33, en X 960 y linea 48
;   0x560c..0x5610  (4 bytes)
DATA_trozo_560C:
	defb 021h,0c0h,003h,006h	; 560c

; ----------------------------------------------------------------------
; DATOS trozo_5610: El dibujo 34, en X 448 y linea 16
;   0x5610..0x5614  (4 bytes)
DATA_trozo_5610:
	defb 022h,0c0h,001h,002h	; 5610

; ----------------------------------------------------------------------
; DATOS trozo_5614: El dibujo 34, en X 416 y linea 80
;   0x5614..0x5618  (4 bytes)
DATA_trozo_5614:
	defb 022h,0a0h,001h,00ah	; 5614

; ----------------------------------------------------------------------
; DATOS trozo_5618: El dibujo 34, en X 704 y linea 80
;   0x5618..0x561c  (4 bytes)
DATA_trozo_5618:
	defb 022h,0c0h,002h,00ah	; 5618

; ----------------------------------------------------------------------
; DATOS trozo_561C: El dibujo 34, en X 736 y linea 48
;   0x561c..0x5620  (4 bytes)
DATA_trozo_561C:
	defb 022h,0e0h,002h,006h	; 561c

; ----------------------------------------------------------------------
; DATOS trozo_5620: El dibujo 27, en X 704 y linea 48
;   0x5620..0x5624  (4 bytes)
DATA_trozo_5620:
	defb 01bh,0c0h,002h,006h	; 5620

; ----------------------------------------------------------------------
; DATOS trozo_5624: El dibujo 26, en X 736 y linea 80
;   0x5624..0x5628  (4 bytes)
DATA_trozo_5624:
	defb 01ah,0e0h,002h,00ah	; 5624

; ----------------------------------------------------------------------
; DATOS trozo_5628: El dibujo 32, en X 24 y linea 56, repetido
;   0x5628..0x562e  (6 bytes)
DATA_trozo_5628:
	defb 020h,018h,080h,007h,002h,008h	; 5628

; ----------------------------------------------------------------------
; DATOS trozo_562E: El dibujo 0, en X 168 y linea 128
;   0x562e..0x5632  (4 bytes)
DATA_trozo_562E:
	defb 000h,0a8h,000h,010h	; 562e

; ----------------------------------------------------------------------
; DATOS trozo_5632: El dibujo 0, en X 600 y linea 112, repetido
;   0x5632..0x5638  (6 bytes)
DATA_trozo_5632:
	defb 000h,058h,082h,00eh,012h,004h	; 5632

; ----------------------------------------------------------------------
; DATOS trozo_5638: El dibujo 0, en X 1128 y linea 112
;   0x5638..0x563c  (4 bytes)
DATA_trozo_5638:
	defb 000h,068h,004h,00eh	; 5638

; ----------------------------------------------------------------------
; DATOS trozo_563C: El dibujo 23, en X 344 y linea 48
;   0x563c..0x5640  (4 bytes)
DATA_trozo_563C:
	defb 017h,058h,001h,006h	; 563c

; ----------------------------------------------------------------------
; DATOS trozo_5640: El dibujo 7, en X 40 y linea 104
;   0x5640..0x5644  (4 bytes)
DATA_trozo_5640:
	defb 007h,028h,000h,00dh	; 5640

; ----------------------------------------------------------------------
; DATOS trozo_5644: El dibujo 1, en X 168 y linea 112
;   0x5644..0x5648  (4 bytes)
DATA_trozo_5644:
	defb 001h,0a8h,000h,00eh	; 5644

; ----------------------------------------------------------------------
; DATOS trozo_5648: El dibujo 6, en X 40 y linea 8, repetido
;   0x5648..0x564e  (6 bytes)
DATA_trozo_5648:
	defb 006h,028h,080h,001h,001h,00ch	; 5648

; ----------------------------------------------------------------------
; DATOS trozo_564E: El dibujo 8, en X 232 y linea 48
;   0x564e..0x5652  (4 bytes)
DATA_trozo_564E:
	defb 008h,0e8h,000h,006h	; 564e

; ----------------------------------------------------------------------
; DATOS trozo_5652: El dibujo 5, en X 232 y linea 80
;   0x5652..0x5656  (4 bytes)
DATA_trozo_5652:
	defb 005h,0e8h,000h,00ah	; 5652

; ----------------------------------------------------------------------
; DATOS trozo_5656: El dibujo 11, en X 24 y linea 40
;   0x5656..0x565a  (4 bytes)
DATA_trozo_5656:
	defb 00bh,018h,000h,005h	; 5656

; ----------------------------------------------------------------------
; DATOS trozo_565A: El dibujo 1, en X 360 y linea 128
;   0x565a..0x565e  (4 bytes)
DATA_trozo_565A:
	defb 001h,068h,001h,010h	; 565a

; ----------------------------------------------------------------------
; DATOS trozo_565E: El dibujo 0, en X 360 y linea 112
;   0x565e..0x5662  (4 bytes)
DATA_trozo_565E:
	defb 000h,068h,001h,00eh	; 565e

; ----------------------------------------------------------------------
; DATOS trozo_5662: El dibujo 0, en X 408 y linea 112, repetido
;   0x5662..0x5668  (6 bytes)
DATA_trozo_5662:
	defb 000h,098h,081h,00eh,012h,004h	; 5662

; ----------------------------------------------------------------------
; DATOS trozo_5668: El dibujo 8, en X 472 y linea 32
;   0x5668..0x566c  (4 bytes)
DATA_trozo_5668:
	defb 008h,0d8h,001h,004h	; 5668

; ----------------------------------------------------------------------
; DATOS trozo_566C: El dibujo 12, en X 528 y linea 64
;   0x566c..0x5670  (4 bytes)
DATA_trozo_566C:
	defb 00ch,010h,002h,008h	; 566c

; ----------------------------------------------------------------------
; DATOS trozo_5670: El dibujo 10, en X 528 y linea 80
;   0x5670..0x5674  (4 bytes)
DATA_trozo_5670:
	defb 00ah,010h,002h,00ah	; 5670

; ----------------------------------------------------------------------
; DATOS trozo_5674: El dibujo 1, en X 552 y linea 112
;   0x5674..0x5678  (4 bytes)
DATA_trozo_5674:
	defb 001h,028h,002h,00eh	; 5674

; ----------------------------------------------------------------------
; DATOS trozo_5678: El dibujo 0, en X 552 y linea 128
;   0x5678..0x567c  (4 bytes)
DATA_trozo_5678:
	defb 000h,028h,002h,010h	; 5678

; ----------------------------------------------------------------------
; DATOS trozo_567C: El dibujo 8, en X 624 y linea 48
;   0x567c..0x5680  (4 bytes)
DATA_trozo_567C:
	defb 008h,070h,002h,006h	; 567c

; ----------------------------------------------------------------------
; DATOS trozo_5680: El dibujo 5, en X 624 y linea 80
;   0x5680..0x5684  (4 bytes)
DATA_trozo_5680:
	defb 005h,070h,002h,00ah	; 5680

; ----------------------------------------------------------------------
; DATOS trozo_5684: El dibujo 1, en X 792 y linea 96
;   0x5684..0x5688  (4 bytes)
DATA_trozo_5684:
	defb 001h,018h,003h,00ch	; 5684

; ----------------------------------------------------------------------
; DATOS trozo_5688: El dibujo 3, en X 776 y linea 96
;   0x5688..0x568c  (4 bytes)
DATA_trozo_5688:
	defb 003h,008h,003h,00ch	; 5688

; ----------------------------------------------------------------------
; DATOS trozo_568C: El dibujo 2, en X 768 y linea 16, repetido
;   0x568c..0x5692  (6 bytes)
DATA_trozo_568C:
	defb 002h,000h,083h,002h,001h,00ch	; 568c

; ----------------------------------------------------------------------
; DATOS trozo_5692: El dibujo 6, en X 1088 y linea 8, repetido
;   0x5692..0x5698  (6 bytes)
DATA_trozo_5692:
	defb 006h,040h,084h,001h,001h,00ch	; 5692

; ----------------------------------------------------------------------
; DATOS trozo_5698: El dibujo 7, en X 1088 y linea 104
;   0x5698..0x569c  (4 bytes)
DATA_trozo_5698:
	defb 007h,040h,004h,00dh	; 5698

; ----------------------------------------------------------------------
; DATOS trozo_569C: El dibujo 1, en X 1128 y linea 128
;   0x569c..0x56a0  (4 bytes)
DATA_trozo_569C:
	defb 001h,068h,004h,010h	; 569c

; ----------------------------------------------------------------------
; DATOS trozo_56A0: El dibujo 0, en X 1176 y linea 112, repetido
;   0x56a0..0x56a6  (6 bytes)
DATA_trozo_56A0:
	defb 000h,098h,084h,00eh,01eh,004h	; 56a0

; ----------------------------------------------------------------------
; DATOS trozo_56A6: El dibujo 7, en X 1448 y linea 104
;   0x56a6..0x56aa  (4 bytes)
DATA_trozo_56A6:
	defb 007h,0a8h,005h,00dh	; 56a6

; ----------------------------------------------------------------------
; DATOS trozo_56AA: El dibujo 6, en X 1448 y linea 8, repetido
;   0x56aa..0x56b0  (6 bytes)
DATA_trozo_56AA:
	defb 006h,0a8h,085h,001h,001h,00ch	; 56aa

; ----------------------------------------------------------------------
; DATOS trozo_56B0: El dibujo 11, en X 1072 y linea 40
;   0x56b0..0x56b4  (4 bytes)
DATA_trozo_56B0:
	defb 00bh,030h,004h,005h	; 56b0

; ----------------------------------------------------------------------
; DATOS trozo_56B4: El dibujo 11, en X 1432 y linea 40
;   0x56b4..0x56b8  (4 bytes)
DATA_trozo_56B4:
	defb 00bh,098h,005h,005h	; 56b4

; ----------------------------------------------------------------------
; DATOS trozo_56B8: El dibujo 1, en X 1528 y linea 128
;   0x56b8..0x56bc  (4 bytes)
DATA_trozo_56B8:
	defb 001h,0f8h,005h,010h	; 56b8

; ----------------------------------------------------------------------
; DATOS trozo_56BC: El dibujo 0, en X 1528 y linea 112
;   0x56bc..0x56c0  (4 bytes)
DATA_trozo_56BC:
	defb 000h,0f8h,005h,00eh	; 56bc

; ----------------------------------------------------------------------
; DATOS trozo_56C0: El dibujo 3, en X 1464 y linea 96
;   0x56c0..0x56c4  (4 bytes)
DATA_trozo_56C0:
	defb 003h,0b8h,005h,00ch	; 56c0

; ----------------------------------------------------------------------
; DATOS trozo_56C4: El dibujo 2, en X 1456 y linea 16, repetido
;   0x56c4..0x56ca  (6 bytes)
DATA_trozo_56C4:
	defb 002h,0b0h,085h,002h,001h,00ch	; 56c4

; ----------------------------------------------------------------------
; DATOS trozo_56CA: El dibujo 28, en X 1480 y linea 32, repetido
;   0x56ca..0x56d0  (6 bytes)
DATA_trozo_56CA:
	defb 01ch,0c8h,085h,004h,024h,008h	; 56ca

; ----------------------------------------------------------------------
; DATOS trozo_56D0: El dibujo 0, en X 1576 y linea 112, repetido
;   0x56d0..0x56d6  (6 bytes)
DATA_trozo_56D0:
	defb 000h,028h,086h,00eh,00ch,004h	; 56d0

; ----------------------------------------------------------------------
; DATOS trozo_56D6: El dibujo 1, en X 1672 y linea 112
;   0x56d6..0x56da  (4 bytes)
DATA_trozo_56D6:
	defb 001h,088h,006h,00eh	; 56d6

; ----------------------------------------------------------------------
; DATOS trozo_56DA: El dibujo 0, en X 1672 y linea 128
;   0x56da..0x56de  (4 bytes)
DATA_trozo_56DA:
	defb 000h,088h,006h,010h	; 56da

; ----------------------------------------------------------------------
; DATOS trozo_56DE: El dibujo 0, en X 1480 y linea 96, repetido
;   0x56de..0x56e4  (6 bytes)
DATA_trozo_56DE:
	defb 000h,0c8h,085h,00ch,00ch,002h	; 56de

; ----------------------------------------------------------------------
; DATOS trozo_56E4: El dibujo 1, en X 1576 y linea 96
;   0x56e4..0x56e8  (4 bytes)
DATA_trozo_56E4:
	defb 001h,028h,006h,00ch	; 56e4

; ----------------------------------------------------------------------
; DATOS trozo_56E8: El dibujo 0, en X 1624 y linea 96, repetido
;   0x56e8..0x56ee  (6 bytes)
DATA_trozo_56E8:
	defb 000h,058h,086h,00ch,012h,002h	; 56e8

; ----------------------------------------------------------------------
; DATOS trozo_56EE: El dibujo 31, en X 1528 y linea 32
;   0x56ee..0x56f2  (4 bytes)
DATA_trozo_56EE:
	defb 01fh,0f8h,005h,004h	; 56ee

; ----------------------------------------------------------------------
; DATOS trozo_56F2: El dibujo 31, en X 1624 y linea 32
;   0x56f2..0x56f6  (4 bytes)
DATA_trozo_56F2:
	defb 01fh,058h,006h,004h	; 56f2

; ----------------------------------------------------------------------
; DATOS trozo_56F6: El dibujo 31, en X 1720 y linea 32
;   0x56f6..0x56fa  (4 bytes)
DATA_trozo_56F6:
	defb 01fh,0b8h,006h,004h	; 56f6

; ----------------------------------------------------------------------
; DATOS trozo_56FA: El dibujo 26, en X 1096 y linea 16
;   0x56fa..0x56fe  (4 bytes)
DATA_trozo_56FA:
	defb 01ah,048h,004h,002h	; 56fa

; ----------------------------------------------------------------------
; DATOS trozo_56FE: El dibujo 26, en X 1192 y linea 48
;   0x56fe..0x5702  (4 bytes)
DATA_trozo_56FE:
	defb 01ah,0a8h,004h,006h	; 56fe

; ----------------------------------------------------------------------
; DATOS trozo_5702: El dibujo 26, en X 1224 y linea 16, repetido
;   0x5702..0x5708  (6 bytes)
DATA_trozo_5702:
	defb 01ah,0c8h,084h,002h,008h,004h	; 5702

; ----------------------------------------------------------------------
; DATOS trozo_5708: El dibujo 26, en X 1288 y linea 80
;   0x5708..0x570c  (4 bytes)
DATA_trozo_5708:
	defb 01ah,008h,005h,00ah	; 5708

; ----------------------------------------------------------------------
; DATOS trozo_570C: El dibujo 26, en X 1352 y linea 16
;   0x570c..0x5710  (4 bytes)
DATA_trozo_570C:
	defb 01ah,048h,005h,002h	; 570c

; ----------------------------------------------------------------------
; DATOS trozo_5710: El dibujo 27, en X 1096 y linea 80, repetido
;   0x5710..0x5716  (6 bytes)
DATA_trozo_5710:
	defb 01bh,048h,084h,00ah,008h,004h	; 5710

; ----------------------------------------------------------------------
; DATOS trozo_5716: El dibujo 27, en X 1160 y linea 16
;   0x5716..0x571a  (4 bytes)
DATA_trozo_5716:
	defb 01bh,088h,004h,002h	; 5716

; ----------------------------------------------------------------------
; DATOS trozo_571A: El dibujo 27, en X 1224 y linea 80
;   0x571a..0x571e  (4 bytes)
DATA_trozo_571A:
	defb 01bh,0c8h,004h,00ah	; 571a

; ----------------------------------------------------------------------
; DATOS trozo_571E: El dibujo 27, en X 1288 y linea 16, repetido
;   0x571e..0x5724  (6 bytes)
DATA_trozo_571E:
	defb 01bh,008h,085h,002h,008h,004h	; 571e

; ----------------------------------------------------------------------
; DATOS trozo_5724: El dibujo 34, en X 1096 y linea 48
;   0x5724..0x5728  (4 bytes)
DATA_trozo_5724:
	defb 022h,048h,004h,006h	; 5724

; ----------------------------------------------------------------------
; DATOS trozo_5728: El dibujo 34, en X 1128 y linea 16
;   0x5728..0x572c  (4 bytes)
DATA_trozo_5728:
	defb 022h,068h,004h,002h	; 5728

; ----------------------------------------------------------------------
; DATOS trozo_572C: El dibujo 34, en X 1192 y linea 16
;   0x572c..0x5730  (4 bytes)
DATA_trozo_572C:
	defb 022h,0a8h,004h,002h	; 572c

; ----------------------------------------------------------------------
; DATOS trozo_5730: El dibujo 34, en X 1192 y linea 80
;   0x5730..0x5734  (4 bytes)
DATA_trozo_5730:
	defb 022h,0a8h,004h,00ah	; 5730

; ----------------------------------------------------------------------
; DATOS trozo_5734: El dibujo 34, en X 1288 y linea 48
;   0x5734..0x5738  (4 bytes)
DATA_trozo_5734:
	defb 022h,008h,005h,006h	; 5734

; ----------------------------------------------------------------------
; DATOS trozo_5738: El dibujo 36, en X 1160 y linea 48
;   0x5738..0x573c  (4 bytes)
DATA_trozo_5738:
	defb 024h,088h,004h,006h	; 5738

; ----------------------------------------------------------------------
; DATOS trozo_573C: El dibujo 36, en X 1256 y linea 48
;   0x573c..0x5740  (4 bytes)
DATA_trozo_573C:
	defb 024h,0e8h,004h,006h	; 573c

; ----------------------------------------------------------------------
; DATOS trozo_5740: El dibujo 36, en X 1352 y linea 48
;   0x5740..0x5744  (4 bytes)
DATA_trozo_5740:
	defb 024h,048h,005h,006h	; 5740

; ----------------------------------------------------------------------
; DATOS trozo_5744: El dibujo 37, en X 1160 y linea 80
;   0x5744..0x5748  (4 bytes)
DATA_trozo_5744:
	defb 025h,088h,004h,00ah	; 5744

; ----------------------------------------------------------------------
; DATOS trozo_5748: El dibujo 37, en X 1352 y linea 80
;   0x5748..0x574c  (4 bytes)
DATA_trozo_5748:
	defb 025h,048h,005h,00ah	; 5748

; ----------------------------------------------------------------------
; DATOS trozo_574C: El dibujo 37, en X 1256 y linea 80
;   0x574c..0x5750  (4 bytes)
DATA_trozo_574C:
	defb 025h,0e8h,004h,00ah	; 574c

; ----------------------------------------------------------------------
; DATOS trozo_5750: El dibujo 23, en X 1128 y linea 48
;   0x5750..0x5754  (4 bytes)
DATA_trozo_5750:
	defb 017h,068h,004h,006h	; 5750

; ----------------------------------------------------------------------
; DATOS trozo_5754: El dibujo 23, en X 1224 y linea 48
;   0x5754..0x5758  (4 bytes)
DATA_trozo_5754:
	defb 017h,0c8h,004h,006h	; 5754

; ----------------------------------------------------------------------
; DATOS trozo_5758: El dibujo 23, en X 1320 y linea 48
;   0x5758..0x575c  (4 bytes)
DATA_trozo_5758:
	defb 017h,028h,005h,006h	; 5758

; ----------------------------------------------------------------------
; DATOS trozo_575C: El dibujo 27, en X 960 y linea 80
;   0x575c..0x5760  (4 bytes)
DATA_trozo_575C:
	defb 01bh,0c0h,003h,00ah	; 575c

; ----------------------------------------------------------------------
; DATOS trozo_5760: El dibujo 23, en X 160 y linea 48
;   0x5760..0x5764  (4 bytes)
DATA_trozo_5760:
	defb 017h,0a0h,000h,006h	; 5760

; ----------------------------------------------------------------------
; DATOS trozo_5764: El dibujo 0, en X 72 y linea 112
;   0x5764..0x5768  (4 bytes)
DATA_trozo_5764:
	defb 000h,048h,000h,00eh	; 5764

; ----------------------------------------------------------------------
; DATOS trozo_5768: El dibujo 1, en X 72 y linea 128
;   0x5768..0x576c  (4 bytes)
DATA_trozo_5768:
	defb 001h,048h,000h,010h	; 5768

; ----------------------------------------------------------------------
; DATOS trozo_576C: El dibujo 27, en X 64 y linea 48
;   0x576c..0x5770  (4 bytes)
DATA_trozo_576C:
	defb 01bh,040h,000h,006h	; 576c

; ----------------------------------------------------------------------
; DATOS trozo_5770: El dibujo 34, en X 96 y linea 16
;   0x5770..0x5774  (4 bytes)
DATA_trozo_5770:
	defb 022h,060h,000h,002h	; 5770

; ----------------------------------------------------------------------
; DATOS trozo_5774: El dibujo 26, en X 64 y linea 16
;   0x5774..0x5778  (4 bytes)
DATA_trozo_5774:
	defb 01ah,040h,000h,002h	; 5774

; ----------------------------------------------------------------------
; DATOS trozo_5778: El dibujo 26, en X 96 y linea 48
;   0x5778..0x577c  (4 bytes)
DATA_trozo_5778:
	defb 01ah,060h,000h,006h	; 5778

; ----------------------------------------------------------------------
; DATOS trozo_577C: El dibujo 26, en X 64 y linea 80
;   0x577c..0x5780  (4 bytes)
DATA_trozo_577C:
	defb 01ah,040h,000h,00ah	; 577c

; ----------------------------------------------------------------------
; DATOS trozo_5780: El dibujo 22, en X 472 y linea 64
;   0x5780..0x5784  (4 bytes)
DATA_trozo_5780:
	defb 016h,0d8h,001h,008h	; 5780

; ----------------------------------------------------------------------
; DATOS trozo_5784: El dibujo 15, en X 472 y linea 80
;   0x5784..0x5788  (4 bytes)
DATA_trozo_5784:
	defb 00fh,0d8h,001h,00ah	; 5784

; ----------------------------------------------------------------------
; DATOS trozo_5788: El dibujo 17, en X 232 y linea 128
;   0x5788..0x578c  (4 bytes)
DATA_trozo_5788:
	defb 011h,0e8h,000h,010h	; 5788

; ----------------------------------------------------------------------
; DATOS trozo_578C: El dibujo 17, en X 472 y linea 128
;   0x578c..0x5790  (4 bytes)
DATA_trozo_578C:
	defb 011h,0d8h,001h,010h	; 578c

; ----------------------------------------------------------------------
; DATOS trozo_5790: El dibujo 17, en X 616 y linea 128
;   0x5790..0x5794  (4 bytes)
DATA_trozo_5790:
	defb 011h,068h,002h,010h	; 5790

; ----------------------------------------------------------------------
; DATOS trozo_5794: El dibujo 17, en X 1496 y linea 112
;   0x5794..0x5798  (4 bytes)
DATA_trozo_5794:
	defb 011h,0d8h,005h,00eh	; 5794

; ----------------------------------------------------------------------
; DATOS trozo_5798: El dibujo 17, en X 1192 y linea 128
;   0x5798..0x579c  (4 bytes)
DATA_trozo_5798:
	defb 011h,0a8h,004h,010h	; 5798

; ----------------------------------------------------------------------
; DATOS trozo_579C: El dibujo 17, en X 1288 y linea 128
;   0x579c..0x57a0  (4 bytes)
DATA_trozo_579C:
	defb 011h,008h,005h,010h	; 579c

; ----------------------------------------------------------------------
; DATOS trozo_57A0: El dibujo 21, en X 1032 y linea 112
;   0x57a0..0x57a4  (4 bytes)
DATA_trozo_57A0:
	defb 015h,008h,004h,00eh	; 57a0

; ----------------------------------------------------------------------
; DATOS trozo_57A4: El dibujo 21, en X 1016 y linea 128
;   0x57a4..0x57a8  (4 bytes)
DATA_trozo_57A4:
	defb 015h,0f8h,003h,010h	; 57a4

; ----------------------------------------------------------------------
; DATOS trozo_57A8: El dibujo 20, en X 936 y linea 112
;   0x57a8..0x57ac  (4 bytes)
DATA_trozo_57A8:
	defb 014h,0a8h,003h,00eh	; 57a8

; ----------------------------------------------------------------------
; DATOS trozo_57AC: El dibujo 20, en X 920 y linea 128
;   0x57ac..0x57b0  (4 bytes)
DATA_trozo_57AC:
	defb 014h,098h,003h,010h	; 57ac

; ----------------------------------------------------------------------
; DATOS trozo_57B0: El dibujo 21, en X 872 y linea 112
;   0x57b0..0x57b4  (4 bytes)
DATA_trozo_57B0:
	defb 015h,068h,003h,00eh	; 57b0

; ----------------------------------------------------------------------
; DATOS trozo_57B4: El dibujo 21, en X 856 y linea 128
;   0x57b4..0x57b8  (4 bytes)
DATA_trozo_57B4:
	defb 015h,058h,003h,010h	; 57b4

; ----------------------------------------------------------------------
; DATOS trozo_57B8: El dibujo 0, en X 888 y linea 112
;   0x57b8..0x57bc  (4 bytes)
DATA_trozo_57B8:
	defb 000h,078h,003h,00eh	; 57b8

; ----------------------------------------------------------------------
; DATOS trozo_57BC: El dibujo 0, en X 872 y linea 128
;   0x57bc..0x57c0  (4 bytes)
DATA_trozo_57BC:
	defb 000h,068h,003h,010h	; 57bc

; ----------------------------------------------------------------------
; DATOS trozo_57C0: El dibujo 40, en X 936 y linea 128
;   0x57c0..0x57c4  (4 bytes)
DATA_trozo_57C0:
	defb 028h,0a8h,003h,010h	; 57c0

; ----------------------------------------------------------------------
; DATOS trozo_57C4: El dibujo 39, en X 952 y linea 112, repetido
;   0x57c4..0x57ca  (6 bytes)
DATA_trozo_57C4:
	defb 027h,0b8h,083h,00eh,008h,004h	; 57c4

; ----------------------------------------------------------------------
; DATOS trozo_57CA: El dibujo 39, en X 1016 y linea 112
;   0x57ca..0x57ce  (4 bytes)
DATA_trozo_57CA:
	defb 027h,0f8h,003h,00eh	; 57ca

; ----------------------------------------------------------------------
; DATOS trozo_57CE: El dibujo 0, en X 744 y linea 112
;   0x57ce..0x57d2  (4 bytes)
DATA_trozo_57CE:
	defb 000h,0e8h,002h,00eh	; 57ce

; ----------------------------------------------------------------------
; DATOS trozo_57D2: El dibujo 20, en X 760 y linea 112
;   0x57d2..0x57d6  (4 bytes)
DATA_trozo_57D2:
	defb 014h,0f8h,002h,00eh	; 57d2

; ----------------------------------------------------------------------
; DATOS trozo_57D6: El dibujo 20, en X 744 y linea 128
;   0x57d6..0x57da  (4 bytes)
DATA_trozo_57D6:
	defb 014h,0e8h,002h,010h	; 57d6

; ----------------------------------------------------------------------
; DATOS trozo_57DA: El dibujo 40, en X 760 y linea 128
;   0x57da..0x57de  (4 bytes)
DATA_trozo_57DA:
	defb 028h,0f8h,002h,010h	; 57da

; ----------------------------------------------------------------------
; DATOS trozo_57DE: El dibujo 39, en X 776 y linea 112, repetido
;   0x57de..0x57e4  (6 bytes)
DATA_trozo_57DE:
	defb 027h,008h,083h,00eh,00ah,004h	; 57de

; ----------------------------------------------------------------------
; DATOS trozo_57E4: El dibujo 19, en X 496 y linea 64, repetido
;   0x57e4..0x57ea  (6 bytes)
DATA_trozo_57E4:
	defb 093h,0f0h,081h,008h,004h,006h	; 57e4

; ----------------------------------------------------------------------
; DATOS trozo_57EA: El dibujo 35, en X 1160 y linea 112
;   0x57ea..0x57ee  (4 bytes)
DATA_trozo_57EA:
	defb 0a3h,088h,004h,00eh	; 57ea

; ----------------------------------------------------------------------
; DATOS trozo_57EE: El dibujo 35, en X 1256 y linea 112
;   0x57ee..0x57f2  (4 bytes)
DATA_trozo_57EE:
	defb 0a3h,0e8h,004h,00eh	; 57ee

; ----------------------------------------------------------------------
; DATOS trozo_57F2: El dibujo 35, en X 1352 y linea 112
;   0x57f2..0x57f6  (4 bytes)
DATA_trozo_57F2:
	defb 0a3h,048h,005h,00eh	; 57f2

; ----------------------------------------------------------------------
; DATOS trozo_57F6: El dibujo 39, en X 856 y linea 112
;   0x57f6..0x57fa  (4 bytes)
DATA_trozo_57F6:
	defb 027h,058h,003h,00eh	; 57f6

; ----------------------------------------------------------------------
; DATOS trozo_57FA: El dibujo 32, en X 1768 y linea 16, repetido
;   0x57fa..0x5800  (6 bytes)
DATA_trozo_57FA:
	defb 020h,0e8h,086h,002h,004h,010h	; 57fa

; ----------------------------------------------------------------------
; DATOS trozo_5800: El dibujo 32, en X 1408 y linea 16, repetido
;   0x5800..0x5806  (6 bytes)
DATA_trozo_5800:
	defb 020h,080h,085h,002h,002h,010h	; 5800

; ----------------------------------------------------------------------
; DATOS trozo_5806: El dibujo 9, en X 1424 y linea 32
;   0x5806..0x580a  (4 bytes)
DATA_trozo_5806:
	defb 009h,090h,005h,004h	; 5806

; ----------------------------------------------------------------------
; DATOS trozo_580A: El dibujo 6, en X 1424 y linea 64, repetido
;   0x580a..0x5810  (6 bytes)
DATA_trozo_580A:
	defb 006h,090h,085h,008h,001h,008h	; 580a

; ----------------------------------------------------------------------
; DATOS trozo_5810: El dibujo 4, en X 1424 y linea 128
;   0x5810..0x5814  (4 bytes)
DATA_trozo_5810:
	defb 004h,090h,005h,010h	; 5810

; ----------------------------------------------------------------------
; DATOS trozo_5814: El dibujo 13, en X 1432 y linea 32
;   0x5814..0x5818  (4 bytes)
DATA_trozo_5814:
	defb 00dh,098h,005h,004h	; 5814

; ----------------------------------------------------------------------
; DATOS trozo_5818: El dibujo 32, en X 1048 y linea 16, repetido
;   0x5818..0x581e  (6 bytes)
DATA_trozo_5818:
	defb 020h,018h,084h,002h,002h,010h	; 5818

; ----------------------------------------------------------------------
; DATOS trozo_581E: El dibujo 9, en X 1064 y linea 32
;   0x581e..0x5822  (4 bytes)
DATA_trozo_581E:
	defb 009h,028h,004h,004h	; 581e

; ----------------------------------------------------------------------
; DATOS trozo_5822: El dibujo 6, en X 1064 y linea 64, repetido
;   0x5822..0x5828  (6 bytes)
DATA_trozo_5822:
	defb 006h,028h,084h,008h,001h,008h	; 5822

; ----------------------------------------------------------------------
; DATOS trozo_5828: El dibujo 4, en X 1064 y linea 128
;   0x5828..0x582c  (4 bytes)
DATA_trozo_5828:
	defb 004h,028h,004h,010h	; 5828

; ----------------------------------------------------------------------
; DATOS trozo_582C: El dibujo 13, en X 1072 y linea 32
;   0x582c..0x5830  (4 bytes)
DATA_trozo_582C:
	defb 00dh,030h,004h,004h	; 582c

; ----------------------------------------------------------------------
; DATOS trozo_5830: El dibujo 32, en X 0 y linea 16, repetido
;   0x5830..0x5836  (6 bytes)
DATA_trozo_5830:
	defb 020h,000h,080h,002h,002h,010h	; 5830

; ----------------------------------------------------------------------
; DATOS trozo_5836: El dibujo 9, en X 16 y linea 32
;   0x5836..0x583a  (4 bytes)
DATA_trozo_5836:
	defb 009h,010h,000h,004h	; 5836

; ----------------------------------------------------------------------
; DATOS trozo_583A: El dibujo 6, en X 16 y linea 64, repetido
;   0x583a..0x5840  (6 bytes)
DATA_trozo_583A:
	defb 006h,010h,080h,008h,001h,008h	; 583a

; ----------------------------------------------------------------------
; DATOS trozo_5840: El dibujo 4, en X 16 y linea 128
;   0x5840..0x5844  (4 bytes)
DATA_trozo_5840:
	defb 004h,010h,000h,010h	; 5840

; ----------------------------------------------------------------------
; DATOS trozo_5844: El dibujo 13, en X 24 y linea 32
;   0x5844..0x5848  (4 bytes)
DATA_trozo_5844:
	defb 00dh,018h,000h,004h	; 5844

; ----------------------------------------------------------------------
; DATOS lista_5848: Lo que hay en una pantalla de la capa 1
;   0x5848..0x58bf  (119 bytes)
DATA_lista_5848:
	defb 03bh,08ch,04dh,09eh,04dh,0a4h,04dh,0aah,04dh,0aeh,04dh,0b8h,04dh,0bch,04dh,0e4h	; 5848  ;.M.M.M.M.M.M.M.
	defb 04dh,0eah,04dh,0eeh,04dh,002h,04eh,006h,04eh,00ah,04eh,00eh,04eh,014h,04eh,01ah	; 5858  M.M.M.N.N.N.N.N.
	defb 04eh,01eh,04eh,026h,04eh,02ah,04eh,02eh,04eh,032h,04eh,036h,04eh,0ceh,04eh,0d2h	; 5868  N.N&N*N.N2N6N.N.
	defb 04eh,0d6h,04eh,0dah,04eh,0e0h,04eh,0e6h,04eh,0eah,04eh,0f0h,04eh,0f4h,04eh,000h	; 5878  N.N.N.N.N.N.N.N.
	defb 04fh,004h,04fh,008h,04fh,00ch,04fh,010h,04fh,014h,04fh,018h,04fh,068h,04fh,06ch	; 5888  O.O.O.O.O.O.OhOl
	defb 04fh,084h,04fh,080h,04fh,09ah,04fh,09eh,04fh,0a2h,04fh,0a6h,04fh,0aah,04fh,0aeh	; 5898  O.O.O.O.O.O.O.O.
	defb 04fh,0b2h,04fh,0b6h,04fh,0bch,04fh,0c0h,04fh,0c4h,04fh,0c8h,04fh,0cch,04fh,0d0h	; 58a8  O.O.O.O.O.O.O.O.
	defb 04fh,0d6h,04fh,0e2h,04fh,08ch,050h	; 58b8

; ----------------------------------------------------------------------
; DATOS lista_58BF: Lo que hay en una pantalla de la capa 1
;   0x58bf..0x5932  (115 bytes)
DATA_lista_58BF:
	defb 039h,09eh,04dh,0aeh,04dh,0b4h,04dh,0b8h,04dh,0bch,04dh,0e4h,04dh,0eah,04dh,0eeh	; 58bf  9.M.M.M.M.M.M.M.
	defb 04dh,0fch,04dh,002h,04eh,00ah,04eh,00eh,04eh,014h,04eh,01eh,04eh,022h,04eh,026h	; 58cf  M.M.N.N.N.N.N"N&
	defb 04eh,02ah,04eh,02eh,04eh,032h,04eh,036h,04eh,03ah,04eh,040h,04eh,044h,04eh,048h	; 58df  N*N.N2N6N:N@NDNH
	defb 04eh,04ch,04eh,050h,04eh,054h,04eh,058h,04eh,05ch,04eh,062h,04eh,0ceh,04eh,0d2h	; 58ef  NLNPNTNXN\NbN.N.
	defb 04eh,000h,04fh,004h,04fh,00ch,04fh,068h,04fh,06ch,04fh,070h,04fh,078h,04fh,08ah	; 58ff  N.O.O.OhOlOpOxO.
	defb 04fh,09ah,04fh,0bch,04fh,0c0h,04fh,0c8h,04fh,0cch,04fh,0d0h,04fh,0d6h,04fh,0dah	; 590f  O.O.O.O.O.O.O.O.
	defb 04fh,0deh,04fh,0e2h,04fh,0e6h,04fh,0eah,04fh,0f6h,04fh,0fah,04fh,08ch,050h,090h	; 591f  O.O.O.O.O.O.O.P.
	defb 050h,096h,050h	; 592f

; ----------------------------------------------------------------------
; DATOS lista_5932: Lo que hay en una pantalla de la capa 1
;   0x5932..0x597b  (73 bytes)
DATA_lista_5932:
	defb 024h,084h,04dh,092h,04dh,098h,04dh,0c2h,04dh,088h,04eh,08eh,04eh,092h,04eh,098h	; 5932  $.M.M.M.M.N.N.N.
	defb 04eh,09ch,04eh,0a2h,04eh,0a6h,04eh,0aah,04eh,0b0h,04eh,0b4h,04eh,0c0h,04eh,0c4h	; 5942  N.N.N.N.N.N.N.N.
	defb 04eh,02ch,04fh,030h,04fh,04ch,04fh,050h,04fh,054h,04fh,090h,04fh,094h,04fh,00ch	; 5952  N,O0OLOPOTO.O.O.
	defb 050h,010h,050h,016h,050h,01ah,050h,020h,050h,024h,050h,028h,050h,02ch,050h,032h	; 5962  P.P.P.P P$P(P,P2
	defb 050h,036h,050h,03ch,050h,040h,050h,080h,050h	; 5972  P6P<P@P.P

; ----------------------------------------------------------------------
; DATOS lista_597B: Lo que hay en una pantalla de la capa 1
;   0x597b..0x59e4  (105 bytes)
DATA_lista_597B:
	defb 034h,088h,04dh,098h,04dh,0b4h,04dh,0fch,04dh,022h,04eh,03ah,04eh,040h,04eh,044h	; 597b  4.M.M.M.M"N:N@ND
	defb 04eh,048h,04eh,04ch,04eh,050h,04eh,054h,04eh,058h,04eh,05ch,04eh,062h,04eh,068h	; 598b  NHNLNPNTNXN\NbNh
	defb 04eh,06ch,04eh,072h,04eh,076h,04eh,07ah,04eh,07eh,04eh,084h,04eh,0f8h,04eh,0fch	; 599b  NlNrNvNzN~N.N.N.
	defb 04eh,058h,04fh,05ch,04fh,060h,04fh,064h,04fh,070h,04fh,074h,04fh,078h,04fh,07ch	; 59ab  NXO\O`OdOpOtOxO|
	defb 04fh,08ah,04fh,0d0h,04fh,0d6h,04fh,0dah,04fh,0deh,04fh,0e2h,04fh,0e6h,04fh,0eah	; 59bb  O.O.O.O.O.O.O.O.
	defb 04fh,0eeh,04fh,0f2h,04fh,0f6h,04fh,0fah,04fh,0feh,04fh,002h,050h,006h,050h,084h	; 59cb  O.O.O.O.O.O.P.P.
	defb 050h,088h,050h,08ch,050h,090h,050h,096h,050h	; 59db  P.P.P.P.P

; ----------------------------------------------------------------------
; DATOS lista_59E4: Lo que hay en una pantalla de la capa 1
;   0x59e4..0x5a3f  (91 bytes)
DATA_lista_59E4:
	defb 02dh,088h,04dh,098h,04dh,0c2h,04dh,03ah,04eh,068h,04eh,06ch,04eh,072h,04eh,076h	; 59e4  -.M.M.M:NhNlNrNv
	defb 04eh,07ah,04eh,07eh,04eh,084h,04eh,088h,04eh,08eh,04eh,09ch,04eh,0a2h,04eh,0f8h	; 59f4  NzN~N.N.N.N.N.N.
	defb 04eh,0fch,04eh,04ch,04fh,050h,04fh,054h,04fh,058h,04fh,05ch,04fh,060h,04fh,064h	; 5a04  N.NLOPOTOXO\O`Od
	defb 04fh,074h,04fh,07ch,04fh,08ah,04fh,090h,04fh,094h,04fh,0eeh,04fh,0f2h,04fh,0feh	; 5a14  OtO|O.O.O.O.O.O.
	defb 04fh,002h,050h,006h,050h,00ch,050h,010h,050h,016h,050h,01ah,050h,020h,050h,028h	; 5a24  O.P.P.P.P.P.P P(
	defb 050h,02ch,050h,03ch,050h,080h,050h,084h,050h,088h,050h	; 5a34  P,P<P.P.P.P

; ----------------------------------------------------------------------
; DATOS lista_5A3F: Lo que hay en una pantalla de la capa 1
;   0x5a3f..0x5aae  (111 bytes)
DATA_lista_5A3F:
	defb 037h,084h,04dh,092h,04dh,0c8h,04dh,0ceh,04dh,0d2h,04dh,0d8h,04dh,0deh,04dh,0f2h	; 5a3f  7.M.M.M.M.M.M.M.
	defb 04dh,0f6h,04dh,092h,04eh,098h,04eh,09ch,04eh,0a6h,04eh,0aah,04eh,0b0h,04eh,0b4h	; 5a4f  M.M.N.N.N.N.N.N.
	defb 04eh,0b8h,04eh,0bch,04eh,0c0h,04eh,0c4h,04eh,0c8h,04eh,01ch,04fh,020h,04fh,024h	; 5a5f  N.N.N.N.N.N.O O$
	defb 04fh,028h,04fh,02ch,04fh,030h,04fh,034h,04fh,038h,04fh,03ch,04fh,040h,04fh,044h	; 5a6f  O(O,O0O4O8O<O@OD
	defb 04fh,048h,04fh,094h,04fh,024h,050h,02ch,050h,032h,050h,036h,050h,040h,050h,044h	; 5a7f  OHO.O$P,P2P6P@PD
	defb 050h,048h,050h,04ch,050h,050h,050h,054h,050h,058h,050h,05ch,050h,060h,050h,064h	; 5a8f  PHPLPPPTPXP\P`Pd
	defb 050h,068h,050h,06ch,050h,070h,050h,074h,050h,078h,050h,07ch,050h,080h,050h	; 5a9f  PhPlPpPtPxP|P.P

; ----------------------------------------------------------------------
; DATOS capa_1_1: Que lista toca en cada pantalla
;   0x5aae..0x5aba  (12 bytes)
DATA_capa_1_1:
	defb 048h,058h,0bfh,058h,07bh,059h,0e4h,059h,032h,059h,03fh,05ah	; 5aae  HX.X{Y.Y2Y?Z

; ----------------------------------------------------------------------
; DATOS lista_5ABA: Lo que hay en una pantalla de la capa 2
;   0x5aba..0x5ac5  (11 bytes)
DATA_lista_5ABA:
	defb 005h,09ah,050h,0a0h,050h,0a4h,050h,0aah,050h,0aeh,050h	; 5aba  ..P.P.P.P.P

; ----------------------------------------------------------------------
; DATOS lista_5AC5: Lo que hay en una pantalla de la capa 2
;   0x5ac5..0x5ad0  (11 bytes)
DATA_lista_5AC5:
	defb 005h,0b2h,050h,0b8h,050h,0bch,050h,0c2h,050h,0c6h,050h	; 5ac5  ..P.P.P.P.P

; ----------------------------------------------------------------------
; DATOS lista_5AD0: Lo que hay en una pantalla de la capa 2
;   0x5ad0..0x5ae5  (21 bytes)
DATA_lista_5AD0:
	defb 00ah,0b2h,050h,0b8h,050h,0bch,050h,0c2h,050h,0c6h,050h,0cah,050h,0d0h,050h,0d4h	; 5ad0  ..P.P.P.P.P.P.P.
	defb 050h,0dah,050h,0deh,050h	; 5ae0

; ----------------------------------------------------------------------
; DATOS lista_5AE5: Lo que hay en una pantalla de la capa 2
;   0x5ae5..0x5af0  (11 bytes)
DATA_lista_5AE5:
	defb 005h,0cah,050h,0d0h,050h,0d4h,050h,0dah,050h,0deh,050h	; 5ae5  ..P.P.P.P.P

; ----------------------------------------------------------------------
; DATOS capa_1_2: Que lista toca en cada pantalla
;   0x5af0..0x5afc  (12 bytes)
DATA_capa_1_2:
	defb 0bah,05ah,000h,000h,000h,000h,0c5h,05ah,0d0h,05ah,0e5h,05ah	; 5af0  .Z.....Z.Z.Z

; ----------------------------------------------------------------------
; DATOS lista_5AFC: Lo que hay en una pantalla de la capa 1
;   0x5afc..0x5b77  (123 bytes)
DATA_lista_5AFC:
	defb 03dh,0e2h,050h,008h,051h,028h,051h,046h,051h,04ch,051h,050h,051h,056h,051h,05ch	; 5afc  =.P.Q(QFQLQPQVQ\
	defb 051h,070h,051h,074h,051h,0feh,051h,004h,052h,008h,052h,00ch,052h,010h,052h,014h	; 5b0c  QpQtQ.Q.R.R.R.R.
	defb 052h,018h,052h,03eh,052h,042h,052h,046h,052h,04ah,052h,04eh,052h,052h,052h,056h	; 5b1c  R.R>RBRFRJRNRRRV
	defb 052h,05ah,052h,05eh,052h,062h,052h,066h,052h,0fah,052h,000h,053h,004h,053h,00eh	; 5b2c  RZR^RbRfR.R.S.S.
	defb 053h,012h,053h,016h,053h,06ah,053h,06eh,053h,072h,053h,07ah,053h,07eh,053h,0a4h	; 5b3c  S.S.SjSnSrSzS~S.
	defb 053h,0a8h,053h,0ach,053h,0b0h,053h,0b4h,053h,0e8h,053h,0f0h,053h,0f8h,053h,02eh	; 5b4c  S.S.S.S.S.S.S.S.
	defb 054h,032h,054h,036h,054h,03ah,054h,03eh,054h,042h,054h,046h,054h,04ah,054h,04eh	; 5b5c  T2T6T:T>TBTFTJTN
	defb 054h,052h,054h,056h,054h,05ah,054h,05eh,054h,062h,054h	; 5b6c  TRTVTZT^TbT

; ----------------------------------------------------------------------
; DATOS lista_5B77: Lo que hay en una pantalla de la capa 1
;   0x5b77..0x5bfc  (133 bytes)
DATA_lista_5B77:
	defb 042h,018h,051h,0feh,050h,004h,051h,014h,051h,022h,051h,034h,051h,03eh,051h,042h	; 5b77  B.Q.P.Q.Q"Q4Q>QB
	defb 051h,062h,051h,068h,051h,06ch,051h,080h,051h,084h,051h,088h,051h,08ch,051h,092h	; 5b87  QbQhQlQ.Q.Q.Q.Q.
	defb 051h,098h,051h,09ch,051h,0a4h,051h,0a8h,051h,0ach,051h,0b0h,051h,0b4h,051h,01eh	; 5b97  Q.Q.Q.Q.Q.Q.Q.Q.
	defb 052h,022h,052h,026h,052h,02ah,052h,02eh,052h,032h,052h,036h,052h,03ah,052h,06ah	; 5ba7  R"R&R*R.R2R6R:Rj
	defb 052h,06eh,052h,082h,052h,088h,052h,096h,052h,09ah,052h,09eh,052h,0a2h,052h,0a6h	; 5bb7  RnR.R.R.R.R.R.R.
	defb 052h,0ach,052h,0b0h,052h,0b4h,052h,0b8h,052h,0bch,052h,0c0h,052h,01ah,053h,020h	; 5bc7  R.R.R.R.R.R.R.S 
	defb 053h,024h,053h,028h,053h,02eh,053h,032h,053h,036h,053h,03ah,053h,03eh,053h,042h	; 5bd7  S$S(S.S2S6S:S>SB
	defb 053h,052h,053h,056h,053h,0bch,053h,0c0h,053h,0dch,053h,000h,054h,004h,054h,008h	; 5be7  SRSVS.S.S.S.T.T.
	defb 054h,00eh,054h,012h,054h	; 5bf7

; ----------------------------------------------------------------------
; DATOS lista_5BFC: Lo que hay en una pantalla de la capa 1
;   0x5bfc..0x5c81  (133 bytes)
DATA_lista_5BFC:
	defb 042h,03ah,051h,03eh,051h,042h,051h,062h,051h,068h,051h,06ch,051h,07ah,051h,080h	; 5bfc  B:Q>QBQbQhQlQzQ.
	defb 051h,088h,051h,0a0h,051h,0a4h,051h,0a8h,051h,0ach,051h,0b0h,051h,0b4h,051h,0b8h	; 5c0c  Q.Q.Q.Q.Q.Q.Q.Q.
	defb 051h,0beh,051h,0c2h,051h,0c6h,051h,0cah,051h,0ceh,051h,0d2h,051h,0d6h,051h,0dah	; 5c1c  Q.Q.Q.Q.Q.Q.Q.Q.
	defb 051h,0deh,051h,0e4h,051h,01eh,052h,022h,052h,026h,052h,02ah,052h,02eh,052h,06ah	; 5c2c  Q.Q.Q.R"R&R*R.Rj
	defb 052h,06eh,052h,072h,052h,076h,052h,07ah,052h,07eh,052h,08ch,052h,096h,052h,0ach	; 5c3c  RnRrRvRzR~R.R.R.
	defb 052h,0b0h,052h,0b8h,052h,0bch,052h,0c0h,052h,0c6h,052h,0cah,052h,0ceh,052h,0d2h	; 5c4c  R.R.R.R.R.R.R.R.
	defb 052h,0d6h,052h,0dah,052h,03eh,053h,042h,053h,046h,053h,04ah,053h,04eh,053h,052h	; 5c5c  R.R.R>SBSFSJSNSR
	defb 053h,056h,053h,0bch,053h,0c0h,053h,0dch,053h,0e0h,053h,0fch,053h,000h,054h,004h	; 5c6c  SVS.S.S.S.S.S.T.
	defb 054h,008h,054h,00eh,054h	; 5c7c

; ----------------------------------------------------------------------
; DATOS lista_5C81: Lo que hay en una pantalla de la capa 1
;   0x5c81..0x5cf4  (115 bytes)
DATA_lista_5C81:
	defb 039h,0f2h,050h,0f8h,050h,00eh,051h,01eh,051h,02eh,051h,03ah,051h,07ah,051h,0a0h	; 5c81  9.P.P.Q.Q.Q:QzQ.
	defb 051h,0b8h,051h,0beh,051h,0c2h,051h,0c6h,051h,0cah,051h,0ceh,051h,0d2h,051h,0d6h	; 5c91  Q.Q.Q.Q.Q.Q.Q.Q.
	defb 051h,0dah,051h,0deh,051h,0e4h,051h,0eah,051h,0f0h,051h,0f4h,051h,072h,052h,076h	; 5ca1  Q.Q.Q.Q.Q.Q.QrRv
	defb 052h,07ah,052h,07eh,052h,08ch,052h,0c0h,052h,0c6h,052h,0cah,052h,0ceh,052h,0d2h	; 5cb1  RzR~R.R.R.R.R.R.
	defb 052h,0d6h,052h,0dah,052h,0deh,052h,0e2h,052h,0e6h,052h,046h,053h,04ah,053h,04eh	; 5cc1  R.R.R.R.R.RFSJSN
	defb 053h,05ah,053h,05eh,053h,062h,053h,066h,053h,0c4h,053h,0c8h,053h,0ceh,053h,0d2h	; 5cd1  SZS^SbSfS.S.S.S.
	defb 053h,0d8h,053h,0e0h,053h,0fch,053h,016h,054h,01ah,054h,01eh,054h,022h,054h,026h	; 5ce1  S.S.S.S.T.T.T"T&
	defb 054h,02ah,054h	; 5cf1

; ----------------------------------------------------------------------
; DATOS lista_5CF4: Lo que hay en una pantalla de la capa 1
;   0x5cf4..0x5d61  (109 bytes)
DATA_lista_5CF4:
	defb 036h,0e2h,050h,0e8h,050h,0ech,050h,0f2h,050h,0f8h,050h,00eh,051h,01eh,051h,02eh	; 5cf4  6.P.P.P.P.P.Q.Q.
	defb 051h,0eah,051h,0f0h,051h,0f4h,051h,0f8h,051h,092h,052h,0ceh,052h,0d2h,052h,0deh	; 5d04  Q.Q.Q.Q.Q.R.R.R.
	defb 052h,0e2h,052h,0e6h,052h,0ech,052h,0f2h,052h,0f6h,052h,0fah,052h,00ah,053h,05ah	; 5d14  R.R.R.R.R.R.R.SZ
	defb 053h,05eh,053h,062h,053h,066h,053h,076h,053h,07eh,053h,082h,053h,086h,053h,08ah	; 5d24  S^SbSfSvS~S.S.S.
	defb 053h,08eh,053h,092h,053h,096h,053h,09ah,053h,0a0h,053h,0b8h,053h,0c4h,053h,0c8h	; 5d34  S.S.S.S.S.S.S.S.
	defb 053h,0ceh,053h,0d2h,053h,0d8h,053h,0e4h,053h,0ech,053h,0f4h,053h,0f8h,053h,016h	; 5d44  S.S.S.S.S.S.S.S.
	defb 054h,01ah,054h,01eh,054h,022h,054h,026h,054h,02ah,054h,062h,054h	; 5d54  T.T.T"T&T*TbT

; ----------------------------------------------------------------------
; DATOS lista_5D61: Lo que hay en una pantalla de la capa 1
;   0x5d61..0x5dd2  (113 bytes)
DATA_lista_5D61:
	defb 038h,0e2h,050h,0e8h,050h,0ech,050h,0f8h,050h,008h,051h,028h,051h,0f8h,051h,0feh	; 5d61  8.P.P.P.P.Q(Q.Q.
	defb 051h,004h,052h,008h,052h,00ch,052h,010h,052h,014h,052h,04ah,052h,04eh,052h,052h	; 5d71  Q.R.R.R.R.RJRNRR
	defb 052h,092h,052h,0ech,052h,0f2h,052h,0f6h,052h,0fah,052h,000h,053h,004h,053h,00ah	; 5d81  R.R.R.R.R.R.S.S.
	defb 053h,00eh,053h,012h,053h,016h,053h,05eh,053h,062h,053h,066h,053h,06ah,053h,072h	; 5d91  S.S.S.S^SbSfSjSr
	defb 053h,076h,053h,07ah,053h,07eh,053h,082h,053h,086h,053h,08ah,053h,08eh,053h,092h	; 5da1  SvSzS~S.S.S.S.S.
	defb 053h,096h,053h,09ah,053h,0a0h,053h,0a4h,053h,0a8h,053h,0ach,053h,0b0h,053h,0b4h	; 5db1  S.S.S.S.S.S.S.S.
	defb 053h,0b8h,053h,0e4h,053h,0e8h,053h,0ech,053h,0f0h,053h,0f4h,053h,0f8h,053h,062h	; 5dc1  S.S.S.S.S.S.S.Sb
	defb 054h	; 5dd1

; ----------------------------------------------------------------------
; DATOS capa_2_1: Que lista toca en cada pantalla
;   0x5dd2..0x5dde  (12 bytes)
DATA_capa_2_1:
	defb 077h,05bh,0fch,05bh,081h,05ch,0f4h,05ch,061h,05dh,0fch,05ah	; 5dd2  w[.[.\.\a].Z

; ----------------------------------------------------------------------
; DATOS lista_5DDE: Lo que hay en una pantalla de la capa 2
;   0x5dde..0x5df3  (21 bytes)
DATA_lista_5DDE:
	defb 00ah,068h,054h,06eh,054h,0a4h,054h,0a8h,054h,0ach,054h,0b2h,054h,0b8h,054h,0bch	; 5dde  .hTnT.T.T.T.T.T.
	defb 054h,0c0h,054h,0c4h,054h	; 5dee

; ----------------------------------------------------------------------
; DATOS lista_5DF3: Lo que hay en una pantalla de la capa 2
;   0x5df3..0x5dfe  (11 bytes)
DATA_lista_5DF3:
	defb 005h,074h,054h,092h,054h,096h,054h,09ah,054h,0a0h,054h	; 5df3  .tT.T.T.T.T

; ----------------------------------------------------------------------
; DATOS lista_5DFE: Lo que hay en una pantalla de la capa 2
;   0x5dfe..0x5e13  (21 bytes)
DATA_lista_5DFE:
	defb 00ah,074h,054h,07ah,054h,080h,054h,084h,054h,08ah,054h,08eh,054h,092h,054h,096h	; 5dfe  .tTzT.T.T.T.T.T.
	defb 054h,09ah,054h,0a0h,054h	; 5e0e

; ----------------------------------------------------------------------
; DATOS lista_5E13: Lo que hay en una pantalla de la capa 2
;   0x5e13..0x5e1e  (11 bytes)
DATA_lista_5E13:
	defb 005h,07ah,054h,080h,054h,084h,054h,08ah,054h,08eh,054h	; 5e13  .zT.T.T.T.T

; ----------------------------------------------------------------------
; DATOS capa_2_2: Que lista toca en cada pantalla
;   0x5e1e..0x5e2a  (12 bytes)
DATA_capa_2_2:
	defb 0deh,05dh,000h,000h,000h,000h,0f3h,05dh,0feh,05dh,013h,05eh	; 5e1e  .].....].].^

; ----------------------------------------------------------------------
; DATOS lista_5E2A: Lo que hay en una pantalla de la capa 1
;   0x5e2a..0x5e79  (79 bytes)
DATA_lista_5E2A:
	defb 027h,0c8h,054h,0deh,054h,0e2h,054h,0e6h,054h,0eah,054h,0fah,054h,0cch,055h,0a0h	; 5e2a  '.T.T.T.T.T.T.U.
	defb 056h,0a6h,056h,0aah,056h,0b4h,056h,0b8h,056h,0bch,056h,0c0h,056h,0c4h,056h,0cah	; 5e3a  V.V.V.V.V.V.V.V.
	defb 056h,0d0h,056h,0d6h,056h,0dah,056h,0deh,056h,0e4h,056h,0e8h,056h,0eeh,056h,0f2h	; 5e4a  V.V.V.V.V.V.V.V.
	defb 056h,0f6h,056h,002h,057h,008h,057h,00ch,057h,01eh,057h,034h,057h,03ch,057h,040h	; 5e5a  V.V.W.W.W.W4W<W@
	defb 057h,048h,057h,04ch,057h,058h,057h,094h,057h,09ch,057h,0eeh,057h,0f2h,057h	; 5e6a  WHWLWXW.W.W.W.W

; ----------------------------------------------------------------------
; DATOS lista_5E79: Lo que hay en una pantalla de la capa 1
;   0x5e79..0x5ef2  (121 bytes)
DATA_lista_5E79:
	defb 03ch,0cch,054h,0d0h,054h,0d4h,054h,0d8h,054h,0f4h,054h,006h,055h,00ch,055h,016h	; 5e79  <.T.T.T.T.T.U.U.
	defb 055h,01ah,055h,026h,055h,02ch,055h,030h,055h,03ah,055h,03eh,055h,042h,055h,046h	; 5e89  U.U&U,U0U:U>UBUF
	defb 055h,04ch,055h,052h,055h,056h,055h,05eh,055h,062h,055h,066h,055h,06ah,055h,06eh	; 5e99  ULURUVU^UbUfUjUn
	defb 055h,0d2h,055h,0d6h,055h,0dah,055h,0deh,055h,0e2h,055h,0e6h,055h,0eah,055h,0eeh	; 5ea9  U.U.U.U.U.U.U.U.
	defb 055h,010h,056h,014h,056h,028h,056h,02eh,056h,03ch,056h,040h,056h,044h,056h,048h	; 5eb9  U.V.V(V.V<V@VDVH
	defb 056h,04eh,056h,052h,056h,056h,056h,05ah,056h,05eh,056h,062h,056h,068h,056h,060h	; 5ec9  VNVRVVVZV^VbVhV`
	defb 057h,064h,057h,068h,057h,06ch,057h,070h,057h,074h,057h,078h,057h,07ch,057h,080h	; 5ed9  WdWhWlWpWtWxW|W.
	defb 057h,084h,057h,088h,057h,08ch,057h,0e4h,057h	; 5ee9  W.W.W.W.W

; ----------------------------------------------------------------------
; DATOS lista_5EF2: Lo que hay en una pantalla de la capa 1
;   0x5ef2..0x5f6f  (125 bytes)
DATA_lista_5EF2:
	defb 03eh,006h,055h,012h,055h,016h,055h,01ah,055h,026h,055h,02ch,055h,030h,055h,034h	; 5ef2  >.U.U.U.U&U,U0U4
	defb 055h,03ah,055h,042h,055h,05ah,055h,05eh,055h,062h,055h,066h,055h,06ah,055h,06eh	; 5f02  U:UBUZU^UbUfUjUn
	defb 055h,072h,055h,078h,055h,07ch,055h,080h,055h,084h,055h,088h,055h,08ch,055h,090h	; 5f12  UrUxU|U.U.U.U.U.
	defb 055h,094h,055h,098h,055h,09eh,055h,0d2h,055h,0d6h,055h,0dah,055h,0deh,055h,0e2h	; 5f22  U.U.U.U.U.U.U.U.
	defb 055h,010h,056h,014h,056h,018h,056h,01ch,056h,020h,056h,024h,056h,032h,056h,03ch	; 5f32  U.V.V.V.V V$V2V<
	defb 056h,04eh,056h,052h,056h,05ah,056h,05eh,056h,062h,056h,068h,056h,06ch,056h,070h	; 5f42  VNVRVZV^VbVhVlVp
	defb 056h,074h,056h,078h,056h,07ch,056h,080h,056h,080h,057h,084h,057h,088h,057h,08ch	; 5f52  VtVxV|V.V.W.W.W.
	defb 057h,090h,057h,0ceh,057h,0d2h,057h,0d6h,057h,0dah,057h,0e4h,057h	; 5f62  W.W.W.W.W.W.W

; ----------------------------------------------------------------------
; DATOS lista_5F6F: Lo que hay en una pantalla de la capa 1
;   0x5f6f..0x5ff2  (131 bytes)
DATA_lista_5F6F:
	defb 041h,0f0h,054h,012h,055h,034h,055h,05ah,055h,072h,055h,078h,055h,07ch,055h,080h	; 5f6f  A.T.U4UZUrUxU|U.
	defb 055h,084h,055h,088h,055h,08ch,055h,090h,055h,094h,055h,098h,055h,09eh,055h,0a4h	; 5f7f  U.U.U.U.U.U.U.U.
	defb 055h,0aah,055h,0b0h,055h,0b4h,055h,0b8h,055h,0bch,055h,0c2h,055h,0f4h,055h,0f8h	; 5f8f  U.U.U.U.U.U.U.U.
	defb 055h,0fch,055h,000h,056h,004h,056h,008h,056h,00ch,056h,018h,056h,01ch,056h,020h	; 5f9f  U.U.V.V.V.V.V.V 
	defb 056h,024h,056h,032h,056h,062h,056h,068h,056h,06ch,056h,070h,056h,074h,056h,078h	; 5faf  V$V2VbVhVlVpVtVx
	defb 056h,07ch,056h,080h,056h,084h,056h,088h,056h,08ch,056h,05ch,057h,08ch,057h,090h	; 5fbf  V|V.V.V.V.V\W.W.
	defb 057h,0a4h,057h,0a8h,057h,0ach,057h,0b0h,057h,0b4h,057h,0b8h,057h,0bch,057h,0c0h	; 5fcf  W.W.W.W.W.W.W.W.
	defb 057h,0c4h,057h,0cah,057h,0ceh,057h,0d2h,057h,0d6h,057h,0dah,057h,0deh,057h,0e4h	; 5fdf  W.W.W.W.W.W.W.W.
	defb 057h,0f6h,057h	; 5fef

; ----------------------------------------------------------------------
; DATOS lista_5FF2: Lo que hay en una pantalla de la capa 1
;   0x5ff2..0x6071  (127 bytes)
DATA_lista_5FF2:
	defb 03fh,0f0h,054h,000h,055h,020h,055h,0a4h,055h,0aah,055h,0b0h,055h,0b4h,055h,0b8h	; 5ff2  ?.T.U U.U.U.U.U.
	defb 055h,0bch,055h,0c2h,055h,0c6h,055h,0f4h,055h,0f8h,055h,0fch,055h,000h,056h,004h	; 6002  U.U.U.U.U.U.U.V.
	defb 056h,008h,056h,00ch,056h,038h,056h,084h,056h,088h,056h,08ch,056h,092h,056h,098h	; 6012  V.V.V8V.V.V.V.V.
	defb 056h,09ch,056h,0a0h,056h,0b0h,056h,0fah,056h,0feh,056h,002h,057h,010h,057h,016h	; 6022  V.V.V.V.V.V.W.W.
	defb 057h,01ah,057h,024h,057h,028h,057h,02ch,057h,030h,057h,038h,057h,03ch,057h,044h	; 6032  W.W$W(W,W0W8W<WD
	defb 057h,04ch,057h,050h,057h,054h,057h,05ch,057h,098h,057h,0a0h,057h,0a4h,057h,0a8h	; 6042  WLWPWTW\W.W.W.W.
	defb 057h,0ach,057h,0b0h,057h,0b4h,057h,0b8h,057h,0bch,057h,0c0h,057h,0c4h,057h,0cah	; 6052  W.W.W.W.W.W.W.W.
	defb 057h,0ceh,057h,0d2h,057h,0dah,057h,0deh,057h,0eah,057h,0eeh,057h,0f6h,057h	; 6062  W.W.W.W.W.W.W.W

; ----------------------------------------------------------------------
; DATOS lista_6071: Lo que hay en una pantalla de la capa 1
;   0x6071..0x60e4  (115 bytes)
DATA_lista_6071:
	defb 039h,0c8h,054h,0deh,054h,0e2h,054h,0e6h,054h,0fah,054h,000h,055h,020h,055h,0c6h	; 6071  9.T.T.T.T.T.U U.
	defb 055h,0cch,055h,038h,056h,092h,056h,098h,056h,09ch,056h,0a0h,056h,0a6h,056h,0aah	; 6081  U.U8V.V.V.V.V.V.
	defb 056h,0b0h,056h,0b4h,056h,0b8h,056h,0bch,056h,0c0h,056h,0c4h,056h,0cah,056h,0deh	; 6091  V.V.V.V.V.V.V.V.
	defb 056h,0eeh,056h,0fah,056h,0feh,056h,002h,057h,008h,057h,00ch,057h,010h,057h,016h	; 60a1  V.V.V.V.W.W.W.W.
	defb 057h,01ah,057h,01eh,057h,024h,057h,028h,057h,02ch,057h,030h,057h,034h,057h,038h	; 60b1  W.W.W$W(W,W0W4W8
	defb 057h,03ch,057h,040h,057h,044h,057h,048h,057h,04ch,057h,050h,057h,054h,057h,058h	; 60c1  W<W@WDWHWLWPWTWX
	defb 057h,094h,057h,098h,057h,09ch,057h,0a0h,057h,0a4h,057h,0cah,057h,0eah,057h,0eeh	; 60d1  W.W.W.W.W.W.W.W.
	defb 057h,0f2h,057h	; 60e1

; ----------------------------------------------------------------------
; DATOS lista_60E4: Lo que hay en una pantalla de la capa 1
;   0x60e4..0x6101  (29 bytes)
DATA_lista_60E4:
	defb 00eh,0eah,054h,0b8h,056h,0bch,056h,0cah,056h,0d0h,056h,0d6h,056h,0dah,056h,0deh	; 60e4  ..T.V.V.V.V.V.V.
	defb 056h,0e4h,056h,0e8h,056h,0eeh,056h,0f2h,056h,0f6h,056h,094h,057h	; 60f4  V.V.V.V.V.V.W

; ----------------------------------------------------------------------
; DATOS capa_3_1: Que lista toca en cada pantalla
;   0x6101..0x610f  (14 bytes)
DATA_capa_3_1:
	defb 079h,05eh,0f2h,05eh,06fh,05fh,0f2h,05fh,071h,060h,02ah,05eh,0e4h,060h	; 6101  y^.^o_._q`*^.`

; ----------------------------------------------------------------------
; DATOS lista_610F: Lo que hay en una pantalla de la capa 2
;   0x610f..0x611a  (11 bytes)
DATA_lista_610F:
	defb 005h,030h,058h,036h,058h,03ah,058h,040h,058h,044h,058h	; 610f  .0X6X:X@XDX

; ----------------------------------------------------------------------
; DATOS lista_611A: Lo que hay en una pantalla de la capa 2
;   0x611a..0x6125  (11 bytes)
DATA_lista_611A:
	defb 005h,018h,058h,01eh,058h,022h,058h,028h,058h,02ch,058h	; 611a  ..X.X"X(X,X

; ----------------------------------------------------------------------
; DATOS lista_6125: Lo que hay en una pantalla de la capa 2
;   0x6125..0x613a  (21 bytes)
DATA_lista_6125:
	defb 00ah,000h,058h,006h,058h,00ah,058h,010h,058h,014h,058h,018h,058h,01eh,058h,022h	; 6125  ..X.X.X.X.X.X.X"
	defb 058h,028h,058h,02ch,058h	; 6135

; ----------------------------------------------------------------------
; DATOS lista_613A: Lo que hay en una pantalla de la capa 2
;   0x613a..0x6147  (13 bytes)
DATA_lista_613A:
	defb 006h,0fah,057h,000h,058h,006h,058h,00ah,058h,010h,058h,014h,058h	; 613a  ..W.X.X.X.X.X

; ----------------------------------------------------------------------
; DATOS lista_6147: Lo que hay en una pantalla de la capa 2
;   0x6147..0x614a  (3 bytes)
DATA_lista_6147:
	defb 001h,0fah,057h	; 6147

; ----------------------------------------------------------------------
; DATOS capa_3_2: Que lista toca en cada pantalla
;   0x614a..0x6158  (14 bytes)
DATA_capa_3_2:
	defb 00fh,061h,000h,000h,000h,000h,01ah,061h,025h,061h,03ah,061h,047h,061h	; 614a  .a.....a%a:aGa

; ----------------------------------------------------------------------
; DATOS trozo_6158: El dibujo 54, en X 0 y linea 24, repetido
;   0x6158..0x615e  (6 bytes)
DATA_trozo_6158:
	defb 036h,000h,080h,003h,006h,001h	; 6158

; ----------------------------------------------------------------------
; DATOS trozo_615E: El dibujo 41, en X 128 y linea 128
;   0x615e..0x6162  (4 bytes)
DATA_trozo_615E:
	defb 029h,080h,000h,010h	; 615e

; ----------------------------------------------------------------------
; DATOS trozo_6162: El dibujo 42, en X 136 y linea 112
;   0x6162..0x6166  (4 bytes)
DATA_trozo_6162:
	defb 02ah,088h,000h,00eh	; 6162

; ----------------------------------------------------------------------
; DATOS trozo_6166: El dibujo 43, en X 128 y linea 120
;   0x6166..0x616a  (4 bytes)
DATA_trozo_6166:
	defb 0abh,080h,000h,00fh	; 6166

; ----------------------------------------------------------------------
; DATOS trozo_616A: El dibujo 44, en X 168 y linea 120
;   0x616a..0x616e  (4 bytes)
DATA_trozo_616A:
	defb 0ach,0a8h,000h,00fh	; 616a

; ----------------------------------------------------------------------
; DATOS trozo_616E: El dibujo 45, en X 136 y linea 64, repetido
;   0x616e..0x6174  (6 bytes)
DATA_trozo_616E:
	defb 02dh,088h,080h,008h,004h,006h	; 616e

; ----------------------------------------------------------------------
; DATOS trozo_6174: El dibujo 48, en X 136 y linea 56
;   0x6174..0x6178  (4 bytes)
DATA_trozo_6174:
	defb 030h,088h,000h,007h	; 6174

; ----------------------------------------------------------------------
; DATOS trozo_6178: El dibujo 47, en X 120 y linea 40
;   0x6178..0x617c  (4 bytes)
DATA_trozo_6178:
	defb 0afh,078h,000h,005h	; 6178

; ----------------------------------------------------------------------
; DATOS trozo_617C: El dibujo 46, en X 96 y linea 32
;   0x617c..0x6180  (4 bytes)
DATA_trozo_617C:
	defb 0aeh,060h,000h,004h	; 617c

; ----------------------------------------------------------------------
; DATOS trozo_6180: El dibujo 49, en X 120 y linea 32
;   0x6180..0x6184  (4 bytes)
DATA_trozo_6180:
	defb 031h,078h,000h,004h	; 6180

; ----------------------------------------------------------------------
; DATOS trozo_6184: El dibujo 50, en X 136 y linea 40
;   0x6184..0x6188  (4 bytes)
DATA_trozo_6184:
	defb 032h,088h,000h,005h	; 6184

; ----------------------------------------------------------------------
; DATOS trozo_6188: El dibujo 51, en X 168 y linea 40
;   0x6188..0x618c  (4 bytes)
DATA_trozo_6188:
	defb 0b3h,0a8h,000h,005h	; 6188

; ----------------------------------------------------------------------
; DATOS trozo_618C: El dibujo 52, en X 184 y linea 32
;   0x618c..0x6190  (4 bytes)
DATA_trozo_618C:
	defb 0b4h,0b8h,000h,004h	; 618c

; ----------------------------------------------------------------------
; DATOS trozo_6190: El dibujo 53, en X 192 y linea 24
;   0x6190..0x6194  (4 bytes)
DATA_trozo_6190:
	defb 035h,0c0h,000h,003h	; 6190

; ----------------------------------------------------------------------
; DATOS trozo_6194: El dibujo 54, en X 256 y linea 24, repetido
;   0x6194..0x619a  (6 bytes)
DATA_trozo_6194:
	defb 036h,000h,081h,003h,006h,001h	; 6194

; ----------------------------------------------------------------------
; DATOS trozo_619A: El dibujo 55, en X 48 y linea 24
;   0x619a..0x619e  (4 bytes)
DATA_trozo_619A:
	defb 037h,030h,000h,003h	; 619a

; ----------------------------------------------------------------------
; DATOS trozo_619E: El dibujo 56, en X 112 y linea 24
;   0x619e..0x61a2  (4 bytes)
DATA_trozo_619E:
	defb 038h,070h,000h,003h	; 619e

; ----------------------------------------------------------------------
; DATOS trozo_61A2: El dibujo 56, en X 176 y linea 24
;   0x61a2..0x61a6  (4 bytes)
DATA_trozo_61A2:
	defb 038h,0b0h,000h,003h	; 61a2

; ----------------------------------------------------------------------
; DATOS trozo_61A6: El dibujo 57, en X 128 y linea 24
;   0x61a6..0x61aa  (4 bytes)
DATA_trozo_61A6:
	defb 039h,080h,000h,003h	; 61a6

; ----------------------------------------------------------------------
; DATOS trozo_61AA: El dibujo 58, en X 0 y linea 0, repetido
;   0x61aa..0x61b0  (6 bytes)
DATA_trozo_61AA:
	defb 03ah,000h,080h,000h,040h,003h	; 61aa

; ----------------------------------------------------------------------
; DATOS trozo_61B0: El dibujo 60, en X 280 y linea 32
;   0x61b0..0x61b4  (4 bytes)
DATA_trozo_61B0:
	defb 0bch,018h,001h,004h	; 61b0

; ----------------------------------------------------------------------
; DATOS trozo_61B4: El dibujo 59, en X 280 y linea 40
;   0x61b4..0x61b8  (4 bytes)
DATA_trozo_61B4:
	defb 03bh,018h,001h,005h	; 61b4

; ----------------------------------------------------------------------
; DATOS trozo_61B8: El dibujo 59, en X 256 y linea 40
;   0x61b8..0x61bc  (4 bytes)
DATA_trozo_61B8:
	defb 03bh,000h,001h,005h	; 61b8

; ----------------------------------------------------------------------
; DATOS trozo_61BC: El dibujo 59, en X 304 y linea 40
;   0x61bc..0x61c0  (4 bytes)
DATA_trozo_61BC:
	defb 03bh,030h,001h,005h	; 61bc

; ----------------------------------------------------------------------
; DATOS trozo_61C0: El dibujo 61, en X 264 y linea 56
;   0x61c0..0x61c4  (4 bytes)
DATA_trozo_61C0:
	defb 03dh,008h,001h,007h	; 61c0

; ----------------------------------------------------------------------
; DATOS trozo_61C4: El dibujo 61, en X 288 y linea 56
;   0x61c4..0x61c8  (4 bytes)
DATA_trozo_61C4:
	defb 03dh,020h,001h,007h	; 61c4

; ----------------------------------------------------------------------
; DATOS trozo_61C8: El dibujo 55, en X 304 y linea 24
;   0x61c8..0x61cc  (4 bytes)
DATA_trozo_61C8:
	defb 037h,030h,001h,003h	; 61c8

; ----------------------------------------------------------------------
; DATOS trozo_61CC: El dibujo 56, en X 368 y linea 24
;   0x61cc..0x61d0  (4 bytes)
DATA_trozo_61CC:
	defb 038h,070h,001h,003h	; 61cc

; ----------------------------------------------------------------------
; DATOS trozo_61D0: El dibujo 57, en X 384 y linea 24
;   0x61d0..0x61d4  (4 bytes)
DATA_trozo_61D0:
	defb 039h,080h,001h,003h	; 61d0

; ----------------------------------------------------------------------
; DATOS trozo_61D4: El dibujo 56, en X 432 y linea 24
;   0x61d4..0x61d8  (4 bytes)
DATA_trozo_61D4:
	defb 038h,0b0h,001h,003h	; 61d4

; ----------------------------------------------------------------------
; DATOS trozo_61D8: El dibujo 49, en X 376 y linea 32
;   0x61d8..0x61dc  (4 bytes)
DATA_trozo_61D8:
	defb 031h,078h,001h,004h	; 61d8

; ----------------------------------------------------------------------
; DATOS trozo_61DC: El dibujo 46, en X 352 y linea 32
;   0x61dc..0x61e0  (4 bytes)
DATA_trozo_61DC:
	defb 0aeh,060h,001h,004h	; 61dc

; ----------------------------------------------------------------------
; DATOS trozo_61E0: El dibujo 47, en X 376 y linea 40
;   0x61e0..0x61e4  (4 bytes)
DATA_trozo_61E0:
	defb 0afh,078h,001h,005h	; 61e0

; ----------------------------------------------------------------------
; DATOS trozo_61E4: El dibujo 50, en X 392 y linea 40
;   0x61e4..0x61e8  (4 bytes)
DATA_trozo_61E4:
	defb 032h,088h,001h,005h	; 61e4

; ----------------------------------------------------------------------
; DATOS trozo_61E8: El dibujo 51, en X 424 y linea 40
;   0x61e8..0x61ec  (4 bytes)
DATA_trozo_61E8:
	defb 0b3h,0a8h,001h,005h	; 61e8

; ----------------------------------------------------------------------
; DATOS trozo_61EC: El dibujo 52, en X 440 y linea 32
;   0x61ec..0x61f0  (4 bytes)
DATA_trozo_61EC:
	defb 0b4h,0b8h,001h,004h	; 61ec

; ----------------------------------------------------------------------
; DATOS trozo_61F0: El dibujo 48, en X 392 y linea 56
;   0x61f0..0x61f4  (4 bytes)
DATA_trozo_61F0:
	defb 030h,088h,001h,007h	; 61f0

; ----------------------------------------------------------------------
; DATOS trozo_61F4: El dibujo 45, en X 392 y linea 64, repetido
;   0x61f4..0x61fa  (6 bytes)
DATA_trozo_61F4:
	defb 02dh,088h,081h,008h,004h,006h	; 61f4

; ----------------------------------------------------------------------
; DATOS trozo_61FA: El dibujo 42, en X 392 y linea 112
;   0x61fa..0x61fe  (4 bytes)
DATA_trozo_61FA:
	defb 02ah,088h,001h,00eh	; 61fa

; ----------------------------------------------------------------------
; DATOS trozo_61FE: El dibujo 41, en X 384 y linea 128
;   0x61fe..0x6202  (4 bytes)
DATA_trozo_61FE:
	defb 029h,080h,001h,010h	; 61fe

; ----------------------------------------------------------------------
; DATOS trozo_6202: El dibujo 43, en X 384 y linea 120
;   0x6202..0x6206  (4 bytes)
DATA_trozo_6202:
	defb 0abh,080h,001h,00fh	; 6202

; ----------------------------------------------------------------------
; DATOS trozo_6206: El dibujo 44, en X 424 y linea 120
;   0x6206..0x620a  (4 bytes)
DATA_trozo_6206:
	defb 0ach,0a8h,001h,00fh	; 6206

; ----------------------------------------------------------------------
; DATOS trozo_620A: El dibujo 53, en X 448 y linea 24
;   0x620a..0x620e  (4 bytes)
DATA_trozo_620A:
	defb 035h,0c0h,001h,003h	; 620a

; ----------------------------------------------------------------------
; DATOS trozo_620E: El dibujo 54, en X 512 y linea 24, repetido
;   0x620e..0x6214  (6 bytes)
DATA_trozo_620E:
	defb 036h,000h,082h,003h,006h,001h	; 620e

; ----------------------------------------------------------------------
; DATOS trozo_6214: El dibujo 41, en X 640 y linea 128
;   0x6214..0x6218  (4 bytes)
DATA_trozo_6214:
	defb 029h,080h,002h,010h	; 6214

; ----------------------------------------------------------------------
; DATOS trozo_6218: El dibujo 42, en X 648 y linea 112
;   0x6218..0x621c  (4 bytes)
DATA_trozo_6218:
	defb 02ah,088h,002h,00eh	; 6218

; ----------------------------------------------------------------------
; DATOS trozo_621C: El dibujo 43, en X 640 y linea 120
;   0x621c..0x6220  (4 bytes)
DATA_trozo_621C:
	defb 0abh,080h,002h,00fh	; 621c

; ----------------------------------------------------------------------
; DATOS trozo_6220: El dibujo 44, en X 680 y linea 120
;   0x6220..0x6224  (4 bytes)
DATA_trozo_6220:
	defb 0ach,0a8h,002h,00fh	; 6220

; ----------------------------------------------------------------------
; DATOS trozo_6224: El dibujo 45, en X 648 y linea 64, repetido
;   0x6224..0x622a  (6 bytes)
DATA_trozo_6224:
	defb 02dh,088h,082h,008h,004h,006h	; 6224

; ----------------------------------------------------------------------
; DATOS trozo_622A: El dibujo 48, en X 648 y linea 56
;   0x622a..0x622e  (4 bytes)
DATA_trozo_622A:
	defb 030h,088h,002h,007h	; 622a

; ----------------------------------------------------------------------
; DATOS trozo_622E: El dibujo 47, en X 632 y linea 40
;   0x622e..0x6232  (4 bytes)
DATA_trozo_622E:
	defb 0afh,078h,002h,005h	; 622e

; ----------------------------------------------------------------------
; DATOS trozo_6232: El dibujo 46, en X 608 y linea 32
;   0x6232..0x6236  (4 bytes)
DATA_trozo_6232:
	defb 0aeh,060h,002h,004h	; 6232

; ----------------------------------------------------------------------
; DATOS trozo_6236: El dibujo 49, en X 632 y linea 32
;   0x6236..0x623a  (4 bytes)
DATA_trozo_6236:
	defb 031h,078h,002h,004h	; 6236

; ----------------------------------------------------------------------
; DATOS trozo_623A: El dibujo 50, en X 648 y linea 40
;   0x623a..0x623e  (4 bytes)
DATA_trozo_623A:
	defb 032h,088h,002h,005h	; 623a

; ----------------------------------------------------------------------
; DATOS trozo_623E: El dibujo 51, en X 680 y linea 40
;   0x623e..0x6242  (4 bytes)
DATA_trozo_623E:
	defb 0b3h,0a8h,002h,005h	; 623e

; ----------------------------------------------------------------------
; DATOS trozo_6242: El dibujo 52, en X 696 y linea 32
;   0x6242..0x6246  (4 bytes)
DATA_trozo_6242:
	defb 0b4h,0b8h,002h,004h	; 6242

; ----------------------------------------------------------------------
; DATOS trozo_6246: El dibujo 53, en X 704 y linea 24
;   0x6246..0x624a  (4 bytes)
DATA_trozo_6246:
	defb 035h,0c0h,002h,003h	; 6246

; ----------------------------------------------------------------------
; DATOS trozo_sin_uso_624A: Un trozo del decorado que no esta en ninguna lista
;   0x624a..0x624e  (4 bytes)
DATA_trozo_sin_uso_624A:
	defb 036h,000h,003h,003h	; 624a

; ----------------------------------------------------------------------
; DATOS trozo_624E: El dibujo 55, en X 560 y linea 24
;   0x624e..0x6252  (4 bytes)
DATA_trozo_624E:
	defb 037h,030h,002h,003h	; 624e

; ----------------------------------------------------------------------
; DATOS trozo_6252: El dibujo 56, en X 624 y linea 24
;   0x6252..0x6256  (4 bytes)
DATA_trozo_6252:
	defb 038h,070h,002h,003h	; 6252

; ----------------------------------------------------------------------
; DATOS trozo_6256: El dibujo 56, en X 688 y linea 24
;   0x6256..0x625a  (4 bytes)
DATA_trozo_6256:
	defb 038h,0b0h,002h,003h	; 6256

; ----------------------------------------------------------------------
; DATOS trozo_625A: El dibujo 57, en X 640 y linea 24
;   0x625a..0x625e  (4 bytes)
DATA_trozo_625A:
	defb 039h,080h,002h,003h	; 625a

; ----------------------------------------------------------------------
; DATOS trozo_625E: El dibujo 58, en X 512 y linea 0, repetido
;   0x625e..0x6264  (6 bytes)
DATA_trozo_625E:
	defb 03ah,000h,082h,000h,024h,003h	; 625e

; ----------------------------------------------------------------------
; DATOS trozo_sin_uso_6264: Un trozo del decorado que no esta en ninguna lista
;   0x6264..0x6268  (4 bytes)
DATA_trozo_sin_uso_6264:
	defb 03bh,000h,003h,005h	; 6264

; ----------------------------------------------------------------------
; DATOS lista_6268: Lo que hay en una pantalla de la capa 3
;   0x6268..0x62bf  (87 bytes)
DATA_lista_6268:
	defb 02bh,058h,061h,05eh,061h,062h,061h,066h,061h,06ah,061h,06eh,061h,074h,061h,078h	; 6268  +Xa^abafajanatax
	defb 061h,07ch,061h,080h,061h,084h,061h,088h,061h,08ch,061h,090h,061h,094h,061h,09ah	; 6278  a|a.a.a.a.a.a.a.
	defb 061h,09eh,061h,0a2h,061h,0a6h,061h,0aah,061h,0b0h,061h,0b4h,061h,0b8h,061h,0bch	; 6288  a.a.a.a.a.a.a.a.
	defb 061h,0c0h,061h,0c4h,061h,0c8h,061h,0cch,061h,0d0h,061h,0d4h,061h,0d8h,061h,0dch	; 6298  a.a.a.a.a.a.a.a.
	defb 061h,0e0h,061h,0e4h,061h,0e8h,061h,0ech,061h,0f0h,061h,0f4h,061h,0fah,061h,0feh	; 62a8  a.a.a.a.a.a.a.a.
	defb 061h,002h,062h,006h,062h,00ah,062h	; 62b8

; ----------------------------------------------------------------------
; DATOS lista_62BF: Lo que hay en una pantalla de la capa 3
;   0x62bf..0x6318  (89 bytes)
DATA_lista_62BF:
	defb 02ch,094h,061h,0aah,061h,0b0h,061h,0b4h,061h,0b8h,061h,0bch,061h,0c0h,061h,0c4h	; 62bf  ,.a.a.a.a.a.a.a.
	defb 061h,0c8h,061h,0cch,061h,0d0h,061h,0d4h,061h,0d8h,061h,0dch,061h,0e0h,061h,0e4h	; 62cf  a.a.a.a.a.a.a.a.
	defb 061h,0e8h,061h,0ech,061h,0f0h,061h,0f4h,061h,0fah,061h,0feh,061h,002h,062h,006h	; 62df  a.a.a.a.a.a.a.b.
	defb 062h,00ah,062h,00eh,062h,014h,062h,018h,062h,01ch,062h,020h,062h,024h,062h,02ah	; 62ef  b.b.b.b.b.b b$b*
	defb 062h,02eh,062h,032h,062h,036h,062h,03ah,062h,03eh,062h,042h,062h,046h,062h,04eh	; 62ff  b.b2b6b:b>bBbFbN
	defb 062h,052h,062h,056h,062h,05ah,062h,05eh,062h	; 630f  bRbVbZb^b

; ----------------------------------------------------------------------
; DATOS capa_1_3: Que lista toca en cada pantalla
;   0x6318..0x6334  (28 bytes)
DATA_capa_1_3:
	defb 068h,062h,0bfh,062h,068h,062h,0bfh,062h,068h,062h,0bfh,062h,068h,062h,0bfh,062h	; 6318  hb.bhb.bhb.bhb.b
	defb 068h,062h,0bfh,062h,068h,062h,0bfh,062h,068h,062h,0bfh,062h	; 6328  hb.bhb.bhb.b

; ======================================================================
; CODIGO 0x6334..0x6498  (356 bytes)
; ======================================================================


pinta_capa:		; La A del decorado, de la pantalla en que esta
	call lista_de_la_capa		;6334   ; IX, lo que hay en esta pantalla
	ret z			;6337   ; sale de pinta_capa si lista_de_la_capa vuelve con Z
pinta_capa_1:
	push bc			;6338   ; guarda BC mientras llama a pinta_trozo
	push ix		;6339   ; guarda IX mientras llama a pinta_trozo
	ld e,(ix+000h)		;633b   ; un trozo
	ld d,(ix+001h)		;633e   ; un trozo, byte alto
	ld iy,00000h		;6341
	add iy,de		;6345   ; IY + DE
	call pinta_trozo		;6347   ; un dibujo del decorado, solo o repetido
	pop ix		;634a   ; IX otra vez, como en 0x6339
	inc ix		;634c   ; IX al byte siguiente
	inc ix		;634e   ; IX al byte siguiente
	pop bc			;6350   ; BC otra vez, como en 0x6338
	djnz pinta_capa_1		;6351   ; repite desde 0x6338, B vueltas: un trozo
	ret			;6353   ; fin de pinta_capa
pinta_trozo:		; Un dibujo del decorado, solo o repetido
	ld e,(iy+001h)		;6354   ; su X
	ld d,(iy+002h)		;6357   ; su X, byte alto, y si se repite
	res 7,d		;635a   ; quita el bit 7 de su X, byte alto, y si se repite
	ld a,(09065h)		;635c   ; la pantalla donde empieza la que se repite
	add a,d			;635f   ; la pantalla donde empieza la que se + su X, byte alto, y si se repite
	ld d,a			;6360   ; la pantalla donde empieza la + su X, a D
	ld (09043h),de		;6361   ; guarda la X de lo que se pinta
	ld l,(iy+003h)		;6365   ; su linea, en caracteres
	ld h,000h		;6368   ; H a cero, para multiplicar solo L
	add hl,hl			;636a   ; x 8: su linea, en caracteres
	add hl,hl			;636b   ; x 8: su linea, en caracteres
	add hl,hl			;636c   ; x 8: su linea, en caracteres
	ld (09045h),hl		;636d   ; guarda la Y de lo que se pinta
	ld l,(iy+000h)		;6370   ; que dibujo es
	res 7,l		;6373   ; quita el bit 7 de que dibujo es
	ld h,000h		;6375   ; H a cero, para multiplicar solo L
	add hl,hl			;6377   ; x 2: que dibujo es
	ld de,04d08h		;6378   ; los del decorado
	add hl,de			;637b   ; HL + los del decorado
	ld a,(hl)			;637c   ; lee el byte que toca
	inc hl			;637d   ; HL al byte siguiente, que es el que toca
	ld h,(hl)			;637e   ; H, de los del decorado
	ld l,a			;637f   ; los del decorado, a L
	xor a			;6380   ; A a cero, y sin acarreo
	bit 7,h		;6381   ; bit 7 de los del decorado?
	jr z,pinta_trozo_1		;6383   ; no: adelante, a 0x6387: si va del reves
	ld a,004h		;6385   ; 4, para si va del reves
pinta_trozo_1:
	ld (0905eh),a		;6387   ; guarda si va del reves
	res 7,h		;638a   ; quita el bit 7 de los del decorado
	call medidas_del_dibujo		;638c   ; ancho, alto y si lleva colores
	bit 7,(iy+002h)		;638f   ; mira el bit 7: su X, byte alto, y si se repite
	jr nz,pinta_trozo_2		;6393   ; no: adelante, a 0x63BC: alto del dibujo que se repite
	call recorta_el_dibujo		;6395   ; lo que cae dentro
	ret c			;6398   ; sale de pinta_trozo si recorta_el_dibujo vuelve con C
	push hl			;6399   ; guarda HL, que saldra en BC
	push de			;639a   ; guarda DE mientras llama a desde_donde_se_ve y desde_donde_el_color
	call desde_donde_se_ve		;639b   ; HL, lo que se salta del dibujo por estar fuera
	push hl			;639e   ; guarda HL mientras llama a desde_donde_el_color
	call desde_donde_el_color		;639f   ; lo mismo, para los colores
	ld de,(09062h)		;63a2   ; el color, o donde estan
	add hl,de			;63a6   ; HL + el color, o donde estan
	ld (09053h),hl		;63a7   ; guarda los colores que tocan
	pop hl			;63aa   ; HL otra vez: ancho del dibujo, en medias columnas
	pop de			;63ab   ; DE otra vez: ancho del dibujo, en medias columnas
	pop bc			;63ac   ; BC, con lo que habia en HL
	add hl,bc			;63ad   ; HL + BC
	ld a,(0905bh)		;63ae   ; ancho del dibujo, en medias columnas
	ld c,a			;63b1   ; ancho del dibujo, en medias columnas, a C
	ld a,(09041h)		;63b2   ; alto que se ve
	ld b,a			;63b5   ; alto que se ve, a B
	ld a,(0903fh)		;63b6   ; ancho que se ve
	jp pinta_lo_recortado		;63b9   ; puntos y colores, de frente o encima
pinta_trozo_2:
	ld (09057h),bc		;63bc   ; guarda alto del dibujo que se repite
	ld a,b			;63c0
	ld (0905bh),a		;63c1   ; guarda ancho del dibujo, en medias columnas
	ld (09051h),hl		;63c4   ; guarda el dibujo que se repite
	ld l,(iy+004h)		;63c7   ; ancho del rectangulo
	ld h,000h		;63ca   ; H a cero, para multiplicar solo L
	add hl,hl			;63cc   ; x 8: ancho del rectangulo
	add hl,hl			;63cd   ; x 8: ancho del rectangulo
	add hl,hl			;63ce   ; x 8: ancho del rectangulo
	ld (09037h),hl		;63cf   ; guarda ancho del dibujo, en puntos
	ld l,(iy+005h)		;63d2   ; alto del rectangulo
	ld h,000h		;63d5   ; H a cero, para multiplicar solo L
	add hl,hl			;63d7   ; x 8: alto del rectangulo
	add hl,hl			;63d8   ; x 8: alto del rectangulo
	add hl,hl			;63d9   ; x 8: alto del rectangulo
	ld (09039h),hl		;63da   ; guarda alto del dibujo
	call recorta_a_la_ventana		;63dd   ; por los cuatro lados
	ret c			;63e0   ; sale de pinta_trozo si recorta_a_la_ventana vuelve con C
	ld de,(0903fh)		;63e1   ; ancho que se ve
	ld hl,(07827h)		;63e5   ; ancho de la ventana, en puntos
	sbc hl,de		;63e8   ; ancho de la ventana, en puntos - ancho que se ve
	jr nc,pinta_trozo_3		;63ea   ; no: adelante, a 0x63F0: ancho del dibujo, en puntos
	ld de,(07827h)		;63ec   ; ancho de la ventana, en puntos
pinta_trozo_3:
	srl d		;63f0   ; ancho de la ventana, en puntos, byte alto: entre 2
	rr e		;63f2   ; ancho de la ventana, en puntos, byte bajo: a la derecha, con el acarreo
	srl d		;63f4   ; ancho de la ventana, en puntos, byte alto: entre 2
	rr e		;63f6   ; ancho de la ventana, en puntos, byte bajo: a la derecha, con el acarreo
	ld (09037h),de		;63f8   ; guarda ancho del dibujo, en puntos
	or a			;63fc   ; sin acarreo
	ld hl,(09041h)		;63fd   ; alto que se ve
	ld (09039h),hl		;6400   ; guarda alto del dibujo
	ld de,(07829h)		;6403   ; alto de la ventana, en puntos
	sbc hl,de		;6407   ; alto que se ve - alto de la ventana, en puntos
	jr c,pinta_trozo_4		;6409   ; si: adelante, a 0x640F: puntos que se quedan fuera por la izquierda
	ld (09039h),de		;640b   ; guarda alto del dibujo
pinta_trozo_4:
	ld c,000h		;640f
	ld de,(0904bh)		;6411   ; puntos que se quedan fuera por la izquierda
	srl d		;6415   ; puntos que se quedan fuera por la izquierda: entre 2
	rr e		;6417   ; puntos que se quedan fuera por la izquierda: a la derecha, con el acarreo
	srl d		;6419   ; puntos que se quedan fuera por la izquierda: entre 2
	rr e		;641b   ; puntos que se quedan fuera por la izquierda: a la derecha, con el acarreo
	ld a,(09058h)		;641d   ; ancho del dibujo que se repite
	call resto		;6420   ; C, el resto de dividir DE entre A
	ld b,000h		;6423
	ld (09033h),bc		;6425   ; guarda columnas que se recortan del trozo
	ld a,(09058h)		;6429   ; ancho del dibujo que se repite
	sub c			;642c   ; ancho del dibujo que se repite - C
	ld (0903fh),a		;642d   ; guarda ancho que se ve
	ld c,a			;6430
	ld a,(09037h)		;6431   ; ancho del dibujo, en puntos
	sub c			;6434   ; ancho del dibujo, en puntos - C
	jr nc,pinta_trozo_5		;6435   ; no: adelante, a 0x643C: ancho del dibujo, en puntos
	add a,c			;6437
	ld (0903fh),a		;6438   ; guarda ancho que se ve
	xor a			;643b   ; A a cero, para ancho del dibujo, en puntos
pinta_trozo_5:
	ld (09037h),a		;643c   ; guarda ancho del dibujo, en puntos
	ld c,000h		;643f
	ld de,(0904dh)		;6441   ; lineas que se quedan fuera por arriba
	ld a,(09057h)		;6445   ; alto del dibujo que se repite
	call resto		;6448   ; C, el resto de dividir DE entre A
	ld a,(09057h)		;644b   ; alto del dibujo que se repite
	sub c			;644e   ; alto del dibujo que se repite - C
	ld (09041h),a		;644f   ; guarda alto que se ve
	ld e,a			;6452
	ld a,(09039h)		;6453   ; alto del dibujo
	sub e			;6456   ; alto del dibujo - E
	jr nc,pinta_trozo_6		;6457   ; no: adelante, a 0x645E: alto del dibujo
	add a,e			;6459
	ld (09041h),a		;645a   ; guarda alto que se ve
	xor a			;645d   ; A a cero, para alto del dibujo
pinta_trozo_6:
	ld (09039h),a		;645e   ; guarda alto del dibujo
	ld e,c			;6461
	ld d,000h		;6462
	ld (0904dh),de		;6464   ; guarda lineas que se quedan fuera por arriba
	ld a,(09058h)		;6468   ; ancho del dibujo que se repite
	call multiplica		;646b   ; HL = A x DE
	ld (09035h),hl		;646e   ; guarda lineas que se recortan del trozo
	ld hl,(09033h)		;6471   ; columnas que se recortan del trozo
	add hl,hl			;6474   ; x 4: columnas que se recortan del trozo
	add hl,hl			;6475   ; x 4: columnas que se recortan del trozo
	ld (0904bh),hl		;6476   ; guarda puntos que se quedan fuera por la izquierda
	ld a,(09060h)		;6479   ; si es un dibujo de fondo
	and 010h		;647c   ; si es un dibujo de fondo: solo los bits de 0x10
	jp z,repite_el_dibujo		;647e   ; si: hasta llenar su rectangulo
	ld hl,(09033h)		;6481   ; columnas que se recortan del trozo
	srl h		;6484   ; entre 2: columnas que se recortan del trozo
	rr l		;6486   ; columnas que se recortan del trozo, byte bajo: a la derecha, con el acarreo
	ld (09033h),hl		;6488   ; guarda columnas que se recortan del trozo
	ld hl,(09035h)		;648b   ; lineas que se recortan del trozo
	srl h		;648e   ; entre 2: lineas que se recortan del trozo
	rr l		;6490   ; lineas que se recortan del trozo, byte bajo: a la derecha, con el acarreo
	ld (09035h),hl		;6492   ; guarda lineas que se recortan del trozo
	jp repite_el_dibujo		;6495   ; hasta llenar su rectangulo

; ----------------------------------------------------------------------
; DATOS cada_cuantas_pantallas: De cada capa, los bits de la pantalla que
;   cuentan
;   0x6498..0x649c  (4 bytes)
DATA_cada_cuantas_pantallas:
	defb 000h,000h,0feh,000h	; 6498

; ======================================================================
; CODIGO 0x649c..0x6a7d  (1505 bytes)
; ======================================================================


lista_de_la_capa:		; IX, lo que hay en esta pantalla; Z si nada
	ld e,a			;649c
	ld d,000h		;649d   ; D a cero: solo cuenta E
	ld hl,06498h		;649f   ; de cada capa, los bits de la pantalla que cuentan
	add hl,de			;64a2   ; de cada capa + DE
	ld c,(hl)			;64a3   ; C, de de cada capa, los bits de la pantalla que cuentan
	add a,a			;64a4   ; x 2, lo que ocupa cada uno en la tabla
	ld e,a			;64a5
	ld hl,(07815h)		;64a6   ; las cuatro capas del decorado
	add hl,de			;64a9   ; las cuatro capas del decorado + DE
	ld a,(hl)			;64aa   ; lee las cuatro capas del decorado
	inc hl			;64ab   ; HL al byte siguiente de las cuatro capas del decorado
	ld h,(hl)			;64ac   ; H, de las cuatro capas del decorado
	ld l,a			;64ad   ; las cuatro capas del decorado, a L
	ld de,(09030h)		;64ae   ; X de la esquina, byte alto: la pantalla
	ld a,e			;64b2   ; X de la esquina, byte alto: la pantalla, byte bajo, a A
	sla e		;64b3   ; x 2: X de la esquina, byte alto: la pantalla
	ld d,000h		;64b5   ; D a cero: solo cuenta E
	add hl,de			;64b7   ; HL + DE
	and c			;64b8   ; X de la esquina, solo lo comun con de cada capa
	ld (09065h),a		;64b9   ; guarda la pantalla donde empieza la que se repite
	ld e,(hl)			;64bc   ; E, byte bajo de la direccion leida
	inc hl			;64bd   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;64be   ; D, byte alto de la direccion leida
	ld a,d			;64bf   ; DE es cero?
	or e			;64c0   ; cero si los dos bytes de DE lo son
	ret z			;64c1   ; sale de lista_de_la_capa si es cero
	push de			;64c2   ; DE pasa a IX
	pop ix		;64c3   ; y ya esta en IX
	ld b,(ix+000h)		;64c5   ; cuantos trozos
	inc ix		;64c8   ; IX al byte siguiente
	ret			;64ca   ; fin de lista_de_la_capa
mira_losetas:		; Con que ha topado, en los bits altos de +1
	xor a			;64cb   ; A a cero, para los obstaculos de esta pantalla
	bit 1,(ix+001h)		;64cc   ; no mira obstaculos?
	ret nz			;64d0   ; si: sale de mira_losetas
	call mira_obstaculos		;64d1   ; los obstaculos de esta pantalla
	ld a,(ix+001h)		;64d4   ; marcas de lado
	and 00fh		;64d7   ; marcas de lado: solo los bits de 0x0F
	or c			;64d9   ; marcas de lado, junto con C
	ld (ix+001h),a		;64da   ; guarda marcas de lado
	ret			;64dd   ; fin de mira_losetas
mira_sin_mover:		; Mira sin corregir la posicion
	ld a,001h		;64de   ; 1, para que se busca: obstaculos o lo otro
mira_obstaculos:		; Los obstaculos de esta pantalla
	ld (09018h),a		;64e0   ; guarda que se busca: obstaculos o lo otro
	call medidas_de_la_ficha		;64e3   ; ancho y alto para chocar
	ld bc,(07819h)		;64e6   ; los obstaculos de cada pantalla
	call lista_de_la_pantalla		;64ea   ; la de la pantalla donde esta la ficha
	ld c,000h		;64ed
	ret z			;64ef   ; sale de mira_obstaculos si es cero: la de la pantalla donde esta la ficha
mira_los_obstaculos:		; Uno a uno
	jp recorre_obstaculos		;64f0   ; uno a uno
mira_las_puertas:		; Si topa con una, hace lo suyo
	ld a,001h		;64f3
	call que_hay_aqui		;64f5   ; en la otra lista de rectangulos
	ld a,c			;64f8
	and 0c0h		;64f9   ; A: solo los bits de 0xC0
	jr z,puerta_del_lado		;64fb   ; si: la de los lados
	ld iy,(09019h)		;64fd   ; el suelo con que ha topado
	push bc			;6501   ; guarda BC mientras llama a rutina_de_la_puerta
	call rutina_de_la_puerta		;6502   ; la que lleva apuntada, con su dato
	pop bc			;6505   ; BC otra vez: la pared con que ha topado
puerta_del_lado:		; La de los lados
	ld a,c			;6506
	and 030h		;6507   ; A: solo los bits de 0x30
	ret z			;6509   ; sale de puerta_del_lado si es cero
	ld iy,(0901bh)		;650a   ; la pared con que ha topado
rutina_de_la_puerta:		; La que lleva apuntada, con su dato
	ld a,(iy+009h)		;650e   ; X
	ld l,(iy+00ah)		;6511   ; X, byte alto
	ld h,(iy+00bh)		;6514   ; velocidad en X
	jp (hl)			;6517   ; salta a donde diga HL
hay_algo:		; Que hay donde esta
	ld a,002h		;6518
	call que_hay_aqui		;651a   ; en la otra lista de rectangulos
	ld a,c			;651d
	or a			;651e   ; A es cero?
	ret z			;651f   ; sale de hay_algo si es cero
	ld a,(iy+009h)		;6520   ; lo que da
	scf			;6523   ; acarreo: hay_algo dice que no
	ret			;6524   ; sale con acarreo de hay_algo
que_hay_aqui:		; En la otra lista de rectangulos
	ld (09018h),a		;6525   ; guarda que se busca: obstaculos o lo otro
	call medidas_de_la_ficha		;6528   ; ancho y alto para chocar
	ld hl,(0781bh)		;652b   ; lo que no son obstaculos, de cada pantalla
	call abre_lista		;652e   ; IY, la lista
	ld c,000h		;6531
	ret z			;6533   ; sale de que_hay_aqui si es cero: IY, la lista
	jp recorre_obstaculos		;6534   ; uno a uno
lista_de_la_pantalla:		; La de la pantalla donde esta la ficha
	ld a,c			;6537
	or b			;6538
	ret z			;6539   ; sale de lista_de_la_pantalla si es cero
	ld l,(ix+00ah)		;653a   ; X, byte alto
	srl l		;653d   ; entre 8: X, byte alto
	srl l		;653f   ; entre 8: X, byte alto
lista_de_la_pantalla_2:		; Lo mismo, de la pantalla que diga L
	srl l		;6541   ; L: entre 2
	ld h,000h		;6543   ; H a cero, para multiplicar solo L
	add hl,hl			;6545   ; HL x 2, y ya esta
	add hl,bc			;6546   ; HL + BC
abre_lista:		; IY, la lista; B, cuantos lleva
	ld a,(hl)			;6547   ; lee el byte que toca
	inc hl			;6548   ; HL al byte siguiente, que es el que toca
	ld h,(hl)			;6549
	ld l,a			;654a
	ld a,(hl)			;654b   ; lee el byte que toca
	ld b,a			;654c
	inc hl			;654d   ; HL al byte siguiente, para la proxima
	push hl			;654e   ; HL pasa a IY
	pop iy		;654f   ; y ya esta en IY
	or a			;6551   ; sin acarreo; Z si A es cero
	ret			;6552   ; fin de abre_lista
se_cortan:		; Acarreo si no se cortan dos tramos
	or a			;6553   ; sin acarreo, para restar bien
	sbc hl,de		;6554   ; HL - DE
	ret c			;6556   ; sale de se_cortan si hay acarreo
	add a,e			;6557
	ld e,a			;6558
	jr nc,se_cortan_1		;6559   ; no: adelante, a 0x655C
	inc d			;655b
se_cortan_1:
	ex de,hl			;655c   ; HL pasa a DE, y al reves
	or a			;655d   ; sin acarreo, para restar bien
	sbc hl,bc		;655e   ; HL - BC
	ret			;6560   ; fin de se_cortan
recorre_obstaculos:		; Uno a uno: acarreo si lo corta en X y en Y
	push iy		;6561   ; guarda IY mientras llama a se_cortan
	push bc			;6563   ; guarda BC mientras llama a se_cortan
	ld c,(iy+000h)		;6564   ; X de la izquierda
	ld b,(iy+001h)		;6567   ; X de la izquierda, byte alto
	ld iy,00000h		;656a
	add iy,bc		;656e   ; IY + BC
	ld a,(iy+008h)		;6570   ; por que lados no estorba
	and 00ch		;6573   ; por que lados no estorba: solo los bits de 0x0C
	jr nz,obstaculo_siguiente		;6575   ; no: pasa al siguiente, o acaba si ya ha topado por los dos lados
	ld l,(iy+002h)		;6577   ; X de la derecha
	ld h,(iy+003h)		;657a   ; X de la derecha, byte alto
	ld e,(ix+009h)		;657d   ; X
	ld d,(ix+00ah)		;6580   ; X, byte alto
	ld c,(iy+000h)		;6583   ; X de la izquierda
	ld b,(iy+001h)		;6586   ; X de la izquierda, byte alto
	ld a,(09017h)		;6589   ; ancho del que se mira
	call se_cortan		;658c   ; acarreo si no se cortan dos tramos
	jr c,obstaculo_siguiente		;658f   ; si: pasa al siguiente, o acaba si ya ha topado por los dos lados
	ld l,(iy+006h)		;6591   ; Y de abajo
	ld h,(iy+007h)		;6594   ; Y de abajo, byte alto
	ld e,(ix+007h)		;6597   ; Y
	ld d,(ix+008h)		;659a   ; Y, byte alto
	ld c,(iy+004h)		;659d   ; Y de arriba
	ld b,(iy+005h)		;65a0   ; Y de arriba, byte alto
	ld a,(09016h)		;65a3   ; alto del que se mira
	call se_cortan		;65a6   ; acarreo si no se cortan dos tramos
	jp nc,topa_con_este		;65a9   ; no: lo corta
obstaculo_siguiente:		; Pasa al siguiente, o acaba si ya ha topado por los dos lados
	pop bc			;65ac   ; BC otra vez, como en 0x6563
	pop iy		;65ad   ; IY otra vez, como en 0x6561
	inc iy		;65af   ; IY al byte siguiente
	inc iy		;65b1   ; IY al byte siguiente
	ld a,c			;65b3
	and 0c0h		;65b4   ; A: solo los bits de 0xC0
	jr z,obstaculo_siguiente_1		;65b6   ; si: adelante, a 0x65BC
	ld a,c			;65b8
	and 030h		;65b9   ; A: solo los bits de 0x30
	ret nz			;65bb   ; sale de obstaculo_siguiente si no es cero
obstaculo_siguiente_1:
	djnz recorre_obstaculos		;65bc   ; repite desde 0x6561, B vueltas: X de la izquierda
	ret			;65be   ; fin de obstaculo_siguiente
topa_con_este:		; Lo corta: por que lado ha entrado
	pop bc			;65bf   ; saca BC, que se guardo antes de llegar aqui
	ld a,(09018h)		;65c0   ; que se busca: obstaculos o lo otro
	bit 1,a		;65c3   ; bit 1 de que se busca: obstaculos o lo otro?
	jr nz,topa_a_los_lados_2		;65c5   ; si: adelante, a 0x662E
	call topa_arriba_o_abajo		;65c7   ; segun hacia donde va
	call nc,topa_a_los_lados		;65ca   ; segun hacia donde va
	push bc			;65cd   ; guarda BC: se saca mas adelante, en otra parte
	jp obstaculo_siguiente		;65ce   ; pasa al siguiente, o acaba si ya ha topado por los dos lados
topa_arriba_o_abajo:		; Segun hacia donde va
	or a			;65d1   ; sin acarreo
	bit 7,(ix+00ch)		;65d2   ; mira el bit 7: velocidad en Y
	jr z,topa_arriba_o_abajo_1		;65d6   ; si: adelante, a 0x65EF: mira el bit 6: por que lados no estorba
	bit 7,(iy+008h)		;65d8   ; mira el bit 7: por que lados no estorba
	ret nz			;65dc   ; sale de topa_arriba_o_abajo si no es cero: mira el bit 7: por que lados no estorba
	bit 7,c		;65dd   ; bit 7 de C?
	ret nz			;65df   ; sale de topa_arriba_o_abajo si no es cero
	ld l,(iy+006h)		;65e0   ; Y de abajo
	ld h,(iy+007h)		;65e3   ; Y de abajo, byte alto
	call da_con_el_techo		;65e6   ; se queda debajo
	bit 7,c		;65e9   ; bit 7 de C?
	scf			;65eb   ; acarreo: topa_arriba_o_abajo dice que no
	ret nz			;65ec   ; sale de topa_arriba_o_abajo si no es cero: se queda debajo
	or a			;65ed   ; sin acarreo; Z si A es cero
	ret			;65ee   ; fin de topa_arriba_o_abajo
topa_arriba_o_abajo_1:
	bit 6,(iy+008h)		;65ef   ; mira el bit 6: por que lados no estorba
	ret nz			;65f3   ; sale de topa_arriba_o_abajo si no es cero: mira el bit 6: por que lados no estorba
	bit 6,c		;65f4   ; bit 6 de C?
	ret nz			;65f6   ; sale de topa_arriba_o_abajo si no es cero
	ld l,(iy+004h)		;65f7   ; Y de arriba
	ld h,(iy+005h)		;65fa   ; Y de arriba, byte alto
	call pisa_el_suelo		;65fd   ; se queda encima
	bit 6,c		;6600   ; bit 6 de C?
	scf			;6602   ; acarreo: topa_arriba_o_abajo dice que no
	ret nz			;6603   ; sale de topa_arriba_o_abajo si no es cero: se queda encima
	or a			;6604   ; sin acarreo; Z si A es cero
	ret			;6605   ; fin de topa_arriba_o_abajo
topa_a_los_lados:		; Segun hacia donde va
	bit 7,(ix+00bh)		;6606   ; mira el bit 7: velocidad en X
	jr nz,topa_a_los_lados_1		;660a   ; no: adelante, a 0x661D: mira el bit 4: por que lados no estorba
	bit 5,(iy+008h)		;660c   ; mira el bit 5: por que lados no estorba
	ret nz			;6610   ; sale de topa_a_los_lados si no es cero: mira el bit 5: por que lados no estorba
	bit 5,c		;6611   ; bit 5 de C?
	ret nz			;6613   ; sale de topa_a_los_lados si no es cero
	ld l,(iy+000h)		;6614   ; X de la izquierda
	ld h,(iy+001h)		;6617   ; X de la izquierda, byte alto
	jp pared_a_la_derecha		;661a   ; se queda al lado
topa_a_los_lados_1:
	bit 4,(iy+008h)		;661d   ; mira el bit 4: por que lados no estorba
	ret nz			;6621   ; sale de topa_a_los_lados si no es cero: mira el bit 4: por que lados no estorba
	bit 4,c		;6622   ; bit 4 de C?
	ret nz			;6624   ; sale de topa_a_los_lados si no es cero
	ld l,(iy+002h)		;6625   ; X de la derecha
	ld h,(iy+003h)		;6628   ; X de la derecha, byte alto
	jp pared_a_la_izquierda		;662b   ; se queda al lado
topa_a_los_lados_2:
	ld c,0f0h		;662e
	pop hl			;6630   ; saca HL, que se guardo antes de llegar aqui
	ret			;6631   ; fin de topa_a_los_lados
pisa_el_suelo:		; Se queda encima
	push hl			;6632   ; guarda HL: hace falta para otra cosa (alto del que se mira)
	ld a,(09016h)		;6633   ; alto del que se mira
	add a,(ix+007h)		;6636   ; Y
	ld e,a			;6639   ; alto del que se mira, a E
	ld a,000h		;663a
	adc a,(ix+008h)		;663c   ; Y, byte alto
	ld d,a			;663f
	ex de,hl			;6640   ; HL pasa a DE: Y, byte alto
	sbc hl,de		;6641   ; HL - DE
	ld a,h			;6643
	or a			;6644   ; A es cero?
	jr nz,pisa_el_suelo_1		;6645   ; no: adelante, a 0x664F
	ld a,l			;6647
	cp (ix+00ch)		;6648   ; velocidad en Y
	jr z,pisa_el_suelo_2		;664b   ; si: adelante, a 0x6652: el suelo con que ha topado
	jr c,pisa_el_suelo_2		;664d   ; si: adelante, a 0x6652: el suelo con que ha topado
pisa_el_suelo_1:
	pop hl			;664f   ; HL otra vez, como en 0x6632
	scf			;6650   ; acarreo: pisa_el_suelo dice que no
	ret			;6651   ; sale con acarreo de pisa_el_suelo
pisa_el_suelo_2:
	pop hl			;6652   ; saca HL, que se guardo antes de llegar aqui
	set 6,c		;6653   ; pone el bit 6 de C
	ld (09019h),iy		;6655   ; guarda el suelo con que ha topado
	ld a,(09018h)		;6659   ; que se busca: obstaculos o lo otro
	bit 0,a		;665c   ; bit 0 de que se busca: obstaculos o lo otro?
	ret nz			;665e   ; sale de pisa_el_suelo si no es cero: que se busca: obstaculos o lo otro
	ld de,(09016h)		;665f   ; alto del que se mira
	ld d,000h		;6663
	or a			;6665   ; sin acarreo, para restar bien
	sbc hl,de		;6666   ; HL - DE
	ld (ix+007h),l		;6668   ; guarda Y
	ld (ix+008h),h		;666b   ; guarda Y, byte alto
	ret			;666e   ; fin de pisa_el_suelo
da_con_el_techo:		; Se queda debajo
	push hl			;666f   ; guarda HL: hace falta para otra cosa (Y)
	ld e,(ix+007h)		;6670   ; Y
	ld d,(ix+008h)		;6673   ; Y, byte alto
	or a			;6676   ; sin acarreo, para restar bien
	sbc hl,de		;6677   ; HL - DE
	ld a,h			;6679
	or a			;667a   ; A es cero?
	jr nz,da_con_el_techo_1		;667b   ; no: adelante, a 0x6685
	ld a,l			;667d
	add a,(ix+00ch)		;667e   ; velocidad en Y
	jr z,da_con_el_techo_2		;6681   ; si: adelante, a 0x6688: el suelo con que ha topado
	jr nc,da_con_el_techo_2		;6683   ; no: adelante, a 0x6688: el suelo con que ha topado
da_con_el_techo_1:
	pop hl			;6685   ; HL otra vez, como en 0x666F
	scf			;6686   ; acarreo: da_con_el_techo dice que no
	ret			;6687   ; sale con acarreo de da_con_el_techo
da_con_el_techo_2:
	pop hl			;6688   ; saca HL, que se guardo antes de llegar aqui
	set 7,c		;6689   ; pone el bit 7 de C
	ld (09019h),iy		;668b   ; guarda el suelo con que ha topado
	ld a,(09018h)		;668f   ; que se busca: obstaculos o lo otro
	bit 0,a		;6692   ; bit 0 de que se busca: obstaculos o lo otro?
	ret nz			;6694   ; sale de da_con_el_techo si no es cero: que se busca: obstaculos o lo otro
	ld (ix+007h),l		;6695   ; guarda Y
	ld (ix+008h),h		;6698   ; guarda Y, byte alto
	ret			;669b   ; fin de da_con_el_techo
pared_a_la_izquierda:		; Se queda al lado
	push hl			;669c   ; guarda HL: hace falta para otra cosa (X)
	ld e,(ix+009h)		;669d   ; X
	ld d,(ix+00ah)		;66a0   ; X, byte alto
	or a			;66a3   ; sin acarreo, para restar bien
	sbc hl,de		;66a4   ; HL - DE
	ld a,h			;66a6   ; X de la derecha, byte alto, a A
	or a			;66a7   ; X de la derecha, byte alto: es cero?
	jr nz,pared_a_la_izquierda_1		;66a8   ; no: adelante, a 0x66B2
	ld a,l			;66aa   ; X de la derecha, a A
	add a,(ix+00bh)		;66ab   ; velocidad en X
	jr z,pared_a_la_izquierda_2		;66ae   ; si: adelante, a 0x66B5: la pared con que ha topado
	jr nc,pared_a_la_izquierda_2		;66b0   ; no: adelante, a 0x66B5: la pared con que ha topado
pared_a_la_izquierda_1:
	pop hl			;66b2   ; HL otra vez, como en 0x669C
	scf			;66b3   ; acarreo: pared_a_la_izquierda dice que no
	ret			;66b4   ; sale con acarreo de pared_a_la_izquierda
pared_a_la_izquierda_2:
	pop hl			;66b5   ; saca HL, que se guardo antes de llegar aqui
	set 4,c		;66b6   ; pone el bit 4 de C
	ld (0901bh),iy		;66b8   ; guarda la pared con que ha topado
	ld a,(09018h)		;66bc   ; que se busca: obstaculos o lo otro
	bit 0,a		;66bf   ; bit 0 de que se busca: obstaculos o lo otro?
	ret nz			;66c1   ; sale de pared_a_la_izquierda si no es cero: que se busca: obstaculos o lo otro
	ld (ix+009h),l		;66c2   ; guarda X
	ld (ix+00ah),h		;66c5   ; guarda X, byte alto
	ret			;66c8   ; fin de pared_a_la_izquierda
pared_a_la_derecha:		; Se queda al lado
	push hl			;66c9   ; guarda HL: hace falta para otra cosa (ancho del que se mira)
	ld a,(09017h)		;66ca   ; ancho del que se mira
	add a,(ix+009h)		;66cd   ; X
	ld e,a			;66d0   ; ancho del que se mira, a E
	ld a,000h		;66d1
	adc a,(ix+00ah)		;66d3   ; X, byte alto
	ld d,a			;66d6
	ex de,hl			;66d7   ; HL pasa a DE: X, byte alto
	sbc hl,de		;66d8   ; HL - DE
	ld a,h			;66da
	or a			;66db   ; A es cero?
	jr nz,pared_a_la_derecha_1		;66dc   ; no: adelante, a 0x66E6
	ld a,l			;66de
	cp (ix+00bh)		;66df   ; velocidad en X
	jr z,pared_a_la_derecha_2		;66e2   ; si: adelante, a 0x66E9: la pared con que ha topado
	jr c,pared_a_la_derecha_2		;66e4   ; si: adelante, a 0x66E9: la pared con que ha topado
pared_a_la_derecha_1:
	pop hl			;66e6   ; HL otra vez, como en 0x66C9
	scf			;66e7   ; acarreo: pared_a_la_derecha dice que no
	ret			;66e8   ; sale con acarreo de pared_a_la_derecha
pared_a_la_derecha_2:
	pop hl			;66e9   ; saca HL, que se guardo antes de llegar aqui
	set 5,c		;66ea   ; pone el bit 5 de C
	ld (0901bh),iy		;66ec   ; guarda la pared con que ha topado
	ld a,(09018h)		;66f0   ; que se busca: obstaculos o lo otro
	bit 0,a		;66f3   ; bit 0 de que se busca: obstaculos o lo otro?
	ret nz			;66f5   ; sale de pared_a_la_derecha si no es cero: que se busca: obstaculos o lo otro
	ld de,(09017h)		;66f6   ; ancho del que se mira
	ld d,000h		;66fa
	or a			;66fc   ; sin acarreo, para restar bien
	sbc hl,de		;66fd   ; HL - DE
	ld (ix+009h),l		;66ff   ; guarda X
	ld (ix+00ah),h		;6702   ; guarda X, byte alto
	ret			;6705   ; fin de pared_a_la_derecha
multiplica:		; HL = A x DE
	push bc			;6706   ; guarda BC: el bucle lo gasta
	ld hl,00000h		;6707   ; 0: a lo que se suma
	ld b,008h		;670a   ; 8 vueltas
multiplica_1:
	rra			;670c   ; A: a la derecha: el bit 0 sale al acarreo
	jr nc,multiplica_2		;670d   ; no: adelante, a 0x6710
	add hl,de			;670f   ; 0: a lo que se suma + DE
multiplica_2:
	rl e		;6710   ; E: a la izquierda, con el acarreo
	rl d		;6712   ; D: a la izquierda, con el acarreo
	djnz multiplica_1		;6714   ; repite desde 0x670C, 8 vueltas
	pop bc			;6716   ; BC otra vez, como en 0x6706
	ret			;6717   ; fin de multiplica
resto:		; C, el resto de dividir DE entre A
	push hl			;6718   ; guarda HL: el bucle lo gasta
divide:		; DE entre A; el resto, en C
	ld b,010h		;6719   ; 16 vueltas
	ld c,000h		;671b
	ld l,a			;671d
divide_1:
	rl e		;671e   ; E: a la izquierda, con el acarreo
	rl d		;6720   ; D: a la izquierda, con el acarreo
	rl c		;6722   ; C: a la izquierda, con el acarreo
	ld a,c			;6724
	sub l			;6725
	jr c,divide_2		;6726   ; si: adelante, a 0x6729
	ld c,a			;6728
divide_2:
	djnz divide_1		;6729   ; repite desde 0x671E, 16 vueltas
	pop hl			;672b   ; HL otra vez, como en 0x6718
	ret			;672c   ; fin de divide
azar:		; Un numero al azar en A
	push hl			;672d   ; guarda HL: hace falta para otra cosa (la semilla del azar)
	push de			;672e   ; guarda DE: hace falta para otra cosa (la semilla del azar)
	ld de,(09010h)		;672f   ; la semilla del azar
	ld h,e			;6733   ; la semilla del azar, byte bajo, a H
	ld l,0fdh		;6734
	ld a,d			;6736   ; la semilla del azar, byte alto, a A
	sbc hl,de		;6737   ; HL - la semilla del azar
	sbc a,000h		;6739   ; la semilla del azar, byte alto - 0, con el acarreo
	sbc hl,de		;673b   ; HL - la semilla del azar
	sbc a,000h		;673d   ; la semilla del azar, byte alto - 0, con el acarreo
	ld e,a			;673f   ; la semilla del azar, byte alto, a E
	ld d,000h		;6740
	sbc hl,de		;6742   ; HL - DE
	jr nc,azar_1		;6744   ; no: adelante, a 0x6747: la semilla del azar
	inc hl			;6746   ; HL al byte siguiente, para la proxima
azar_1:
	ld (09010h),hl		;6747   ; guarda la semilla del azar
	ld a,l			;674a
	pop de			;674b   ; DE otra vez, como en 0x672E
	pop hl			;674c   ; HL otra vez, como en 0x672D
	ret			;674d   ; fin de azar
mezcla_azar:		; La postura siguiente
	inc b			;674e
	ld a,(ix+004h)		;674f   ; postura
	cp c			;6752   ; postura, contra C
	jr c,mezcla_azar_1		;6753   ; si: adelante, a 0x6758: postura
	cp b			;6755   ; postura, contra B
	jr c,paso_de_animacion		;6756   ; si: cuando toca
mezcla_azar_1:
	ld (ix+004h),c		;6758   ; guarda postura
	xor a			;675b   ; A a cero, para cuadros de esta postura
	ld (ix+003h),a		;675c   ; guarda cuadros de esta postura
	scf			;675f   ; acarreo: mezcla_azar dice que no
	ret			;6760   ; sale con acarreo de mezcla_azar
paso_de_animacion:		; Cuando toca
	ld a,(ix+003h)		;6761   ; cuadros de esta postura
	cp e			;6764   ; cuadros de esta postura, contra E
	jr nc,paso_de_animacion_1		;6765   ; no: adelante, a 0x676C: postura
	inc (ix+003h)		;6767   ; cuadros de esta postura, uno mas
	xor a			;676a   ; A a cero y Z
	ret			;676b   ; sale con A a cero y Z de paso_de_animacion
paso_de_animacion_1:
	ld a,(ix+004h)		;676c   ; postura
	inc a			;676f   ; postura + 1
	cp b			;6770   ; postura, contra B
	jr nc,paso_de_animacion_2		;6771   ; no: adelante, a 0x677C: postura
	ld (ix+004h),a		;6773   ; guarda postura
	xor a			;6776   ; A a cero, para cuadros de esta postura
	ld (ix+003h),a		;6777   ; guarda cuadros de esta postura
	scf			;677a   ; acarreo: paso_de_animacion dice que no
	ret			;677b   ; sale con acarreo de paso_de_animacion
paso_de_animacion_2:
	dec b			;677c
	ld a,b			;677d
	ld (ix+004h),c		;677e   ; guarda postura
	ld (ix+003h),000h		;6781   ; cuadros de esta postura, a cero
	scf			;6785   ; acarreo: paso_de_animacion dice que no
	ret			;6786   ; sale con acarreo de paso_de_animacion
resta_x:		; Lo que falta en X hasta el borde
	ld hl,(09423h)		;6787   ; la X del heroe
cuanto_falta_en_x:		; HL, sin signo; acarreo si esta a la izquierda
	ld e,(ix+009h)		;678a   ; X
	ld d,(ix+00ah)		;678d   ; X, byte alto
	or a			;6790   ; sin acarreo, para restar bien
	sbc hl,de		;6791   ; la X del heroe - DE
	ret nc			;6793   ; sale de cuanto_falta_en_x si no hay acarreo
	ex de,hl			;6794   ; HL pasa a DE: la X del heroe
	ld hl,00000h		;6795
	or a			;6798   ; sin acarreo, para restar bien
	sbc hl,de		;6799   ; HL - la X del heroe
	ret			;679b   ; fin de cuanto_falta_en_x
suelto_cuanto_falta_en_y:		; HL, hasta el heroe; nadie la llama
	ld hl,(09421h)		;679c   ; la Y del heroe
	ld e,(ix+007h)		;679f   ; Y
	ld d,(ix+008h)		;67a2   ; Y, byte alto
	or a			;67a5   ; sin acarreo, para restar bien
	sbc hl,de		;67a6   ; la Y del heroe - DE
	ret nc			;67a8   ; sale de suelto_cuanto_falta_en_y si no hay acarreo
	ex de,hl			;67a9   ; HL pasa a DE: la Y del heroe
	ld hl,00000h		;67aa
	or a			;67ad   ; sin acarreo, para restar bien
	sbc hl,de		;67ae   ; HL - la Y del heroe
	ret			;67b0   ; fin de suelto_cuanto_falta_en_y
se_tocan_en_x:		; Acarreo si los dos anchos se cortan
	ld l,(ix+009h)		;67b1   ; X
	ld h,(ix+00ah)		;67b4   ; X, byte alto
	ld e,a			;67b7
	ld d,000h		;67b8   ; D a cero: solo cuenta E
	add hl,de			;67ba   ; HL + DE
	ld e,(iy+009h)		;67bb   ; X
	ld d,(iy+00ah)		;67be   ; X, byte alto
	sbc hl,de		;67c1   ; HL - DE
	jr c,se_tocan_en_x_1		;67c3   ; si: adelante, a 0x67D1
	ld l,c			;67c5
	ld h,000h		;67c6
	add hl,de			;67c8   ; HL + DE
	ld e,(ix+009h)		;67c9   ; X
	ld d,(ix+00ah)		;67cc   ; X, byte alto
	sbc hl,de		;67cf   ; HL - DE
se_tocan_en_x_1:
	ccf			;67d1   ; el acarreo, del reves: ahora avisa de lo contrario
	ret			;67d2   ; sale con el acarreo del reves de se_tocan_en_x
se_tocan_en_y:		; Acarreo si los dos altos se cortan
	ld l,(ix+007h)		;67d3   ; Y
	ld h,(ix+008h)		;67d6   ; Y, byte alto
	ld e,a			;67d9
	ld d,000h		;67da   ; D a cero: solo cuenta E
	add hl,de			;67dc   ; HL + DE
	ld e,(iy+007h)		;67dd   ; Y
	ld d,(iy+008h)		;67e0   ; Y, byte alto
	sbc hl,de		;67e3   ; HL - DE
	jr c,se_tocan_en_y_1		;67e5   ; si: adelante, a 0x67F3
	ld l,c			;67e7
	ld h,000h		;67e8
	add hl,de			;67ea   ; HL + DE
	ld e,(ix+007h)		;67eb   ; Y
	ld d,(ix+008h)		;67ee   ; Y, byte alto
	sbc hl,de		;67f1   ; HL - DE
se_tocan_en_y_1:
	ccf			;67f3   ; el acarreo, del reves: ahora avisa de lo contrario
	ret			;67f4   ; sale con el acarreo del reves de se_tocan_en_y
medidas_de_la_ficha:		; Ancho y alto para chocar
	ld l,(ix+005h)		;67f5   ; tipo
medidas_de_l:		; Lo mismo, del tipo L
	ld h,000h		;67f8   ; H a cero, para multiplicar solo L
	add hl,hl			;67fa   ; HL x 2, y ya esta
	ld de,049c9h		;67fb   ; alto y ancho de cada tipo, para los choques
	add hl,de			;67fe   ; HL + alto y ancho de cada tipo
	ld a,(hl)			;67ff   ; lee el byte que toca: alto del que se mira
	ld (09016h),a		;6800   ; guarda alto del que se mira
	inc hl			;6803   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;6804   ; lee el byte que toca: ancho del que se mira
	ld (09017h),a		;6805   ; guarda ancho del que se mira
	ret			;6808   ; fin de medidas_de_l
tamano_a_bc:		; Lo mismo, en BC
	push iy		;6809   ; guarda IY, que saldra en HL
	exx			;680b   ; cambia al otro juego de registros
	pop hl			;680c   ; HL, con lo que habia en IY
	ld (hl),000h		;680d
	ld d,h			;680f
	ld e,l			;6810
	inc de			;6811   ; DE al byte siguiente, para la proxima
	ld bc,00017h		;6812   ; 23 bytes
	ldir		;6815   ; copia BC bytes de HL a DE
	exx			;6817   ; vuelve a los de antes: pone la marca: en uso
	set 7,(iy+000h)		;6818   ; pone la marca: en uso
	ret			;681c   ; fin de tamano_a_bc
crea_ficha:		; De los bytes de HL, al lado de IX
	call tamano_a_bc		;681d   ; lo mismo, en BC
	ld c,(hl)			;6820
	call extiende_c		;6821   ; B, el signo de C
	ld e,(ix+007h)		;6824   ; Y
	ld d,(ix+008h)		;6827   ; Y, byte alto
	ex de,hl			;682a   ; HL pasa a DE: Y, byte alto
	add hl,bc			;682b   ; HL + BC
	ex de,hl			;682c   ; HL pasa a DE, y al reves
	ld (iy+007h),e		;682d   ; guarda Y
	ld (iy+008h),d		;6830   ; guarda Y, byte alto
	ld e,(ix+009h)		;6833   ; X
	ld d,(ix+00ah)		;6836   ; X, byte alto
	inc hl			;6839   ; HL al byte siguiente, que es el que toca
	ld c,(hl)			;683a
	call extiende_c		;683b   ; B, el signo de C
	ex de,hl			;683e   ; HL pasa a DE: B, el signo de C
	add hl,bc			;683f   ; HL + BC
	ex de,hl			;6840   ; HL pasa a DE, y al reves
	ld (iy+009h),e		;6841   ; guarda X
	ld (iy+00ah),d		;6844   ; guarda X, byte alto
	inc hl			;6847   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;6848   ; lee el byte que toca: velocidad en Y
	ld (iy+00ch),a		;6849   ; guarda velocidad en Y
	inc hl			;684c   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;684d   ; lee el byte que toca: velocidad en X
	ld (iy+00bh),a		;684e   ; guarda velocidad en X
	set 2,(iy+001h)		;6851   ; pone la marca: mira a la izquierda
	bit 7,a		;6855   ; bit 7 de A?
	jr nz,crea_ficha_1		;6857   ; si: adelante, a 0x685D: tipo
	res 2,(iy+001h)		;6859   ; quita la marca: mira a la izquierda
crea_ficha_1:
	inc hl			;685d   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;685e   ; lee el byte que toca: tipo
	ld (iy+005h),a		;685f   ; guarda tipo
	inc hl			;6862   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;6863   ; lee el byte que toca: postura
	ld (iy+004h),a		;6864   ; guarda postura
	ret			;6867   ; fin de crea_ficha
busca_hueco_2:		; Un hueco entre las ultimas fichas
	ld iy,09432h		;6868   ; las fichas de los demas
	ld b,00ch		;686c   ; 12 vueltas
donde_nace:		; El sitio donde sale, segun quien lo suelta
	ld de,00018h		;686e   ; 24: para sumarlo
	or a			;6871   ; sin acarreo
libre_mira:		; Mira si la ficha esta en uso
	bit 7,(iy+000h)		;6872   ; en uso?
	ret z			;6876   ; no: sale de libre_mira
	add iy,de		;6877   ; IY, 24 mas: a lo que sigue
	djnz libre_mira		;6879   ; repite desde 0x6872, 12 vueltas: en uso
	scf			;687b   ; acarreo: libre_mira dice que no
	ret			;687c   ; sale con acarreo de libre_mira
suelta_algo:		; Crea una ficha en un hueco de los que hay desde IY
	call donde_nace		;687d   ; el sitio donde sale, segun quien lo suelta
	ret c			;6880   ; sale de suelta_algo si donde_nace vuelve con C
	call crea_ficha		;6881   ; de los bytes de HL, al lado de IX
	set 2,(iy+001h)		;6884   ; pone la marca: mira a la izquierda
	call resta_x		;6888   ; lo que falta en X hasta el borde
	jr c,suelta_algo_1		;688b   ; si: adelante, a 0x6891
	res 2,(iy+001h)		;688d   ; quita la marca: mira a la izquierda
suelta_algo_1:
	or a			;6891   ; sin acarreo; Z si A es cero
	ret			;6892   ; fin de suelta_algo
suelto_suma_de:		; Restos de otra rutina; nadie la llama
	add iy,de		;6893   ; IY + DE
extiende_c:		; B, el signo de C
	ld b,000h		;6895
	bit 7,c		;6897   ; bit 7 de C?
	ret z			;6899   ; sale de extiende_c si es cero
	dec b			;689a
	ret			;689b   ; fin de extiende_c
pinta_los_puntos:		; Los puntos y el record
	push af			;689c   ; guarda A y banderas mientras llama a a_cinco_cifras
pinta_los_puntos_2:		; Los puntos y el record
	push iy		;689d   ; guarda IY mientras llama a a_cinco_cifras
	ld hl,(095f6h)		;689f   ; los puntos
	ld iy,089a4h		;68a2   ; las cifras de los puntos
	call a_cinco_cifras		;68a6   ; en la cadena IY
	ld hl,(095f8h)		;68a9   ; el record
	ld iy,089aeh		;68ac   ; las cifras del record
	call a_cinco_cifras		;68b0   ; en la cadena IY
	pop iy		;68b3   ; IY otra vez, como en 0x689D
	pop af			;68b5   ; A y banderas otra vez, como en 0x689C
	ret			;68b6   ; fin de pinta_los_puntos_2
a_cinco_cifras:		; En la cadena IY
	xor a			;68b7   ; A a cero, y sin acarreo
	dec a			;68b8
	ld bc,02710h		;68b9   ; 10000: para restarlo
a_cinco_cifras_1:
	inc a			;68bc
	sbc hl,bc		;68bd   ; HL - 10000: para restarlo
	jr nc,a_cinco_cifras_1		;68bf   ; no: atras, a 0x68BC: decenas de mil
	add a,030h		;68c1   ; A + 0x30
	ld (iy+000h),a		;68c3   ; guarda decenas de mil
	add hl,bc			;68c6   ; HL + 10000: para restarlo
	xor a			;68c7   ; A a cero, y sin acarreo
	ld bc,003e8h		;68c8   ; 1000: para restarlo
	dec a			;68cb
a_cinco_cifras_2:
	inc a			;68cc
	sbc hl,bc		;68cd   ; 10000: para restarlo - 1000: para restarlo
	jr nc,a_cinco_cifras_2		;68cf   ; no: atras, a 0x68CC
	add hl,bc			;68d1   ; 10000: para restarlo + 1000: para restarlo
	add a,030h		;68d2   ; A + 0x30
	ld (iy+001h),a		;68d4   ; guarda millares
	xor a			;68d7   ; A a cero, y sin acarreo
	ld de,00064h		;68d8   ; 100: para restarlo
	dec a			;68db
a_cinco_cifras_3:
	inc a			;68dc
	sbc hl,de		;68dd   ; 10000: para restarlo - 100: para restarlo
	jr nc,a_cinco_cifras_3		;68df   ; no: atras, a 0x68DC
	add hl,de			;68e1   ; 10000: para restarlo + 100: para restarlo
	add a,030h		;68e2   ; A + 0x30
	ld (iy+002h),a		;68e4   ; guarda centenas
	xor a			;68e7   ; A a cero, y sin acarreo
	ld de,0000ah		;68e8   ; 10: para restarlo
	dec a			;68eb
a_cinco_cifras_4:
	inc a			;68ec
	sbc hl,de		;68ed   ; 10000: para restarlo - 10: para restarlo
	jr nc,a_cinco_cifras_4		;68ef   ; no: atras, a 0x68EC
	add hl,de			;68f1   ; 10000: para restarlo + 10: para restarlo
	add a,030h		;68f2   ; A + 0x30
	ld (iy+003h),a		;68f4   ; guarda decenas
	ld a,l			;68f7   ; 10000: para restarlo, byte bajo, a A
	add a,030h		;68f8   ; 10000: para restarlo, byte bajo + 0x30
	ld (iy+004h),a		;68fa   ; guarda unidades
	ret			;68fd   ; fin de a_cinco_cifras
letrero_press_fire:		; Baja hasta su sitio
	bit 3,(ix+001h)		;68fe   ; ya ha empezado?
	ret nz			;6902   ; si: sale de letrero_press_fire
	ld iy,04b7fh		;6903   ; tramos
	call mueve_por_tramos		;6907   ; una lista de tramos
	ret nc			;690a   ; sale de letrero_press_fire si mueve_por_tramos vuelve con NC
	set 3,(ix+001h)		;690b   ; pone la marca: ya ha empezado
	ret			;690f   ; fin de letrero_press_fire
dragon_de_la_portada:		; El que se mueve solo; con el disparo, a jugar
	ld a,(0900dh)		;6910   ; las teclas de ahora
	bit 4,a		;6913   ; disparo?
	jp nz,cambia_de_modo		;6915   ; si: de la portada al juego, y al reves
	ret			;6918   ; fin de dragon_de_la_portada
dragon_entra:		; Primer recorrido
	bit 7,(ix+011h)		;6919   ; mira el bit 7: lo que suelta y cuantos quedan
	jr nz,dragon_entra_1		;691d   ; no: adelante, a 0x6933: tramos
	set 1,(ix+001h)		;691f   ; pone la marca: no mira obstaculos
	ld hl,04c2fh		;6923   ; de que cuelga
	ld de,0fe80h		;6926   ; cuanto se aparta en X: 0xFE80
	ld bc,0fea0h		;6929   ; cuanto se aparta en Y: 0xFEA0
	call cuelga_de		;692c   ; guarda de donde cuelga, y se aparta DE y BC
	set 7,(ix+011h)		;692f   ; pone el bit 7: lo que suelta y cuantos quedan
dragon_entra_1:
	ld iy,04bd4h		;6933   ; tramos
	call mueve_por_tramos		;6937   ; una lista de tramos
	ret nc			;693a   ; sale de dragon_entra si mueve_por_tramos vuelve con NC
	inc (ix+002h)		;693b   ; estado, uno mas
dragon_su_curva:		; Los tramos que siguen
	ld hl,04c3eh		;693e   ; tramos
	ld (ix+016h),l		;6941   ; guarda la cadena de la que cuelga
	ld (ix+017h),h		;6944   ; guarda la cadena, byte alto
dragon_baila:		; Segundo recorrido
	ld iy,04bdeh		;6947   ; tramos
	call mueve_por_tramos		;694b   ; una lista de tramos
	jr nc,dragon_baila_1		;694e   ; no: adelante, a 0x6958: su segunda cuenta
	inc (ix+002h)		;6950   ; estado, uno mas
	ld (ix+006h),002h		;6953   ; los golpes que aguanta, o cuantos tiene fuera: 2
	ret			;6957   ; fin de dragon_baila
dragon_baila_1:
	ld a,(ix+010h)		;6958   ; su segunda cuenta
	cp 001h		;695b   ; su segunda cuenta: 1?
	jr z,dragon_arrastra		;695d   ; si: mueve tambien de donde cuelga
	cp 006h		;695f   ; su segunda cuenta: 6?
	ret nz			;6961   ; sale de dragon_baila si no es igual
dragon_arrastra:		; Mueve tambien de donde cuelga
	ld c,(ix+00bh)		;6962   ; velocidad en X
	call extiende_c		;6965   ; B, el signo de C
	call mueve_el_ancla_en_x		;6968   ; BC mas
	ld c,(ix+00ch)		;696b   ; velocidad en Y
	call extiende_c		;696e   ; B, el signo de C
	jp mueve_el_ancla_en_y		;6971   ; BC mas
dragon_espera:		; Unas cuantas veces
	ld a,(ix+006h)		;6974   ; los golpes que aguanta, o cuantos tiene fuera
	or a			;6977   ; los golpes que aguanta, o cuantos tiene fuera: es cero?
	jr z,dragon_espera_1		;6978   ; si: adelante, a 0x6986: tramos
	ld iy,04bf7h		;697a   ; tramos
	call mueve_por_tramos		;697e   ; una lista de tramos
	ret nc			;6981   ; sale de dragon_espera si mueve_por_tramos vuelve con NC
	dec (ix+006h)		;6982   ; los golpes que aguanta, o cuantos tiene fuera, uno menos
	ret			;6985   ; fin de dragon_espera
dragon_espera_1:
	ld iy,04c28h		;6986   ; tramos
	call mueve_por_tramos		;698a   ; una lista de tramos
	jr c,dragon_espera_2		;698d   ; si: adelante, a 0x6997: de que cuelga
	ld a,(ix+010h)		;698f   ; su segunda cuenta
	cp 002h		;6992   ; su segunda cuenta: 2?
	jr z,dragon_arrastra		;6994   ; si: mueve tambien de donde cuelga
	ret			;6996   ; fin de dragon_espera
dragon_espera_2:
	ld hl,04c2fh		;6997   ; de que cuelga
	ld (ix+016h),l		;699a   ; guarda la cadena de la que cuelga
	ld (ix+017h),h		;699d   ; guarda la cadena, byte alto
	ld (ix+006h),002h		;69a0   ; los golpes que aguanta, o cuantos tiene fuera: 2
	inc (ix+002h)		;69a4   ; estado, uno mas
dragon_espera_3:
	ld iy,04bf7h		;69a7   ; tramos
	call mueve_por_tramos		;69ab   ; una lista de tramos
	ret nc			;69ae   ; sale de dragon_espera si mueve_por_tramos vuelve con NC
	dec (ix+006h)		;69af   ; los golpes que aguanta, o cuantos tiene fuera, uno menos
	ret nz			;69b2   ; sale de dragon_espera si no es cero: una lista de tramos
	ld (ix+002h),001h		;69b3   ; estado: 1
	jr dragon_su_curva		;69b7   ; los tramos que siguen
el_final_del_heroe:		; Se tumba, y a la portada
	ld a,(ix+010h)		;69b9   ; su segunda cuenta
	or a			;69bc   ; su segunda cuenta: es cero?
	jr nz,el_final_del_heroe_1		;69bd   ; no: adelante, a 0x69D0: su segunda cuenta, uno menos
	ld iy,04b83h		;69bf   ; cuanto dura cada postura, y de cual a cual, mirando a cada lado
	call anima_marcha_atras		;69c3   ; A, la postura siguiente, negada
	jr nc,el_final_del_heroe_2		;69c6   ; no: adelante, a 0x69D6: se deja a medias la vuelta por las fichas
	ld (ix+010h),020h		;69c8   ; su segunda cuenta: 0x20
	ld (ix+004h),005h		;69cc   ; postura: 5
el_final_del_heroe_1:
	dec (ix+010h)		;69d0   ; su segunda cuenta, uno menos
	jp z,acaba_el_programa		;69d3   ; si: pasa a la portada, o al reves
el_final_del_heroe_2:
	ld a,0ffh		;69d6   ; 0xFF, para se deja a medias la vuelta por las fichas
	ld (0900fh),a		;69d8   ; guarda se deja a medias la vuelta por las fichas
	ret			;69db   ; fin de el_final_del_heroe
pon_el_letrero_de_nivel:		; El dibujo de LEVEL, en medio
	ld (iy+005h),017h		;69dc   ; tipo: 0x17
	ld (iy+004h),000h		;69e0   ; postura, a cero
	ld de,00050h		;69e4   ; 80: para sumarlo
	ld bc,00020h		;69e7   ; 32: una fila del mapa mas abajo
pon_en_la_ventana:		; DE y BC desde la esquina de la ventana
	ld hl,(077ffh)		;69ea   ; X de la ventana
	add hl,de			;69ed   ; X de la ventana + DE
	ld (iy+009h),l		;69ee   ; guarda X
	ld (iy+00ah),h		;69f1   ; guarda X, byte alto
	ld hl,(07801h)		;69f4   ; Y de la ventana
	add hl,bc			;69f7   ; Y de la ventana + BC
	ld (iy+007h),l		;69f8   ; guarda Y
	ld (iy+008h),h		;69fb   ; guarda Y, byte alto
	ld (iy+010h),00ah		;69fe   ; su segunda cuenta: 0x0A
	ret			;6a02   ; fin de pon_en_la_ventana
empieza_el_nivel:		; Quita a todos y saca el letrero de LEVEL con su numero
	ld hl,09432h		;6a03   ; las fichas de los demas
	call limpia_fichas		;6a06   ; las fichas desde HL, a cero
	ld iy,0941ah		;6a09   ; la ficha del heroe
	call pon_el_letrero_de_nivel		;6a0d   ; el dibujo de LEVEL, en medio
	xor a			;6a10   ; A a cero, para la portada (0) o el juego (1)
	ld (095e7h),a		;6a11   ; guarda la portada (0) o el juego (1)
	ld a,(095e8h)		;6a14   ; la zona del nivel
	call numero_del_nivel		;6a17   ; el dibujo del 1, el 2 o el 3, en el letrero
	jr todo_parado		;6a1a   ; los demas, quietos
letrero_de_nivel:		; Unas imagenes, y a la zona siguiente
	dec (ix+010h)		;6a1c   ; su segunda cuenta, uno menos
	jr nz,todo_parado		;6a1f   ; no: los demas, quietos
	ld a,001h		;6a21   ; 1, para la portada (0) o el juego (1)
	ld (095e7h),a		;6a23   ; guarda la portada (0) o el juego (1)
	jp zona_siguiente		;6a26   ; LEVEL 1, 2
todo_parado:		; Los demas, quietos
	ld a,0ffh		;6a29   ; 0xFF, para se deja a medias la vuelta por las fichas
	ld (0900fh),a		;6a2b   ; guarda se deja a medias la vuelta por las fichas
	ret			;6a2e   ; fin de todo_parado
arma_en_el_suelo:		; Al cogerla, cambia la del heroe
	ld (ix+00ch),008h		;6a2f   ; velocidad en Y: 8
arma_en_el_suelo_2:		; Al cogerla, cambia la del heroe
	call cae_al_suelo		;6a33   ; Z si no ha llegado
	ld a,(ix+000h)		;6a36   ; marcas de la ficha
	xor 020h		;6a39   ; marcas de la ficha, con los bits de 0x20 del reves
	ld (ix+000h),a		;6a3b   ; guarda marcas de la ficha
	call toca_al_heroe		;6a3e   ; acarreo si la ficha IX lo toca
	ret nc			;6a41   ; sale de arma_en_el_suelo_2 si toca_al_heroe vuelve con NC
	set 2,(ix+000h)		;6a42   ; pone la marca: hay que quitarla
	ld a,(ix+004h)		;6a46   ; postura
	inc a			;6a49   ; postura + 1
	ld (095efh),a		;6a4a   ; guarda el arma del heroe
	jp sonido_de_coger		;6a4d   ; suena en dos voces
arma_recta:		; Sale a media altura
	ld iy,04b70h		;6a50   ; cuanto dura cada postura, y de cual a cual, mirando a cada lado
arma_recta_1:
	call vuela_recto		;6a54   ; hasta que topa con algo
	jp c,chispa		;6a57   ; si: deja de ser lo que era
	bit 7,(ix+016h)		;6a5a   ; mira el bit 7: la cadena de la que cuelga
	ret nz			;6a5e   ; sale de arma_recta si no es cero: hasta que topa con algo
	ld c,002h		;6a5f
	bit 7,(ix+00ch)		;6a61   ; mira el bit 7: velocidad en Y
	jr nz,arma_recta_2		;6a65   ; no: adelante, a 0x6A69: velocidad en Y
	ld c,004h		;6a67
arma_recta_2:
	ld a,(ix+00ch)		;6a69   ; velocidad en Y
	add a,c			;6a6c   ; velocidad en Y + C
	ld (ix+00ch),a		;6a6d   ; guarda velocidad en Y
	ret			;6a70   ; fin de arma_recta
arma_recta_3:
	ld iy,04b75h		;6a71   ; cuanto dura cada postura, y de cual a cual, mirando a cada lado
	jr arma_recta_1		;6a75   ; atras, a 0x6A54: hasta que topa con algo
arma_recta_4:
	ld iy,04b7ah		;6a77   ; cuanto dura cada postura, y de cual a cual, mirando a cada lado
	jr arma_recta_1		;6a7b   ; atras, a 0x6A54: hasta que topa con algo

; ----------------------------------------------------------------------
; DATOS cosas: Tipo y postura de lo que se suelta: objeto, frascos, armas y
;   reloj
;   0x6a7d..0x6a91  (20 bytes)
DATA_cosas:
	defb 000h,000h,007h,000h,008h,000h,000h,000h,002h,000h,002h,001h,002h,002h,009h,000h	; 6a7d  ................
	defb 01ch,000h,01ch,001h	; 6a8d

; ======================================================================
; CODIGO 0x6a91..0x7119  (1672 bytes)
; ======================================================================


nube_de_humo:		; Al acabar, deja o no una cosa
	ld iy,04b83h		;6a91   ; cuanto dura cada postura, y de cual a cual, mirando a cada lado
	call anima_marcha_atras		;6a95   ; A, la postura siguiente, negada
	jp nc,suma_velocidad		;6a98   ; no: la velocidad, a la posicion
	ld a,(ix+011h)		;6a9b   ; lo que suelta y cuantos quedan
	bit 7,a		;6a9e   ; bit 7 de lo que suelta y cuantos quedan?
	jr nz,nube_de_humo_1		;6aa0   ; si: adelante, a 0x6AA9: pone la marca: hay que quitarla
	or a			;6aa2   ; lo que suelta y cuantos quedan: es cero?
	call z,que_cosa_deja		;6aa3   ; al azar
	or a			;6aa6   ; A es cero?
	jr nz,deja_una_cosa		;6aa7   ; no: escudo, frasco o reloj
nube_de_humo_1:
	set 2,(ix+000h)		;6aa9   ; pone la marca: hay que quitarla
	ret			;6aad   ; fin de nube_de_humo
deja_una_cosa:		; Escudo, frasco o reloj
	add a,a			;6aae   ; dos bytes por cosa
	ld e,a			;6aaf
	ld d,000h		;6ab0   ; D a cero: solo cuenta E
	ld hl,06a7dh		;6ab2   ; tipo y postura de lo que se suelta
	add hl,de			;6ab5   ; tipo y postura de lo que se suelta + DE
	ld c,(ix+009h)		;6ab6   ; X
	ld b,(ix+00ah)		;6ab9   ; X, byte alto
	ld e,(ix+007h)		;6abc   ; Y
	ld d,(ix+008h)		;6abf   ; Y, byte alto
	push ix		;6ac2   ; IX pasa a IY
	pop iy		;6ac4   ; y ya esta en IY
	call tamano_a_bc		;6ac6   ; lo mismo, en BC
	ld a,(hl)			;6ac9   ; lee el byte que toca: tipo
	ld (ix+005h),a		;6aca   ; guarda tipo
	inc hl			;6acd   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;6ace   ; lee el byte que toca: postura
	ld (ix+004h),a		;6acf   ; guarda postura
	ld (ix+009h),c		;6ad2   ; guarda X
	ld (ix+00ah),b		;6ad5   ; guarda X, byte alto
	ld (ix+007h),e		;6ad8   ; guarda Y
	ld (ix+008h),d		;6adb   ; guarda Y, byte alto
	ret			;6ade   ; fin de deja_una_cosa
que_cosa_deja:		; Al azar
	call azar		;6adf   ; un numero al azar en A
	cp 0dch		;6ae2   ; numero al azar: 0xDC?
	jr c,que_cosa_deja_1		;6ae4   ; si: adelante, a 0x6AE9
	ld a,002h		;6ae6
	ret			;6ae8   ; fin de que_cosa_deja
que_cosa_deja_1:
	cp 06eh		;6ae9   ; numero al azar: 0x6E?
	jr c,que_cosa_deja_2		;6aeb   ; si: adelante, a 0x6AF0
	ld a,001h		;6aed
	ret			;6aef   ; fin de que_cosa_deja
que_cosa_deja_2:
	ld a,000h		;6af0
	ret			;6af2   ; fin de que_cosa_deja
nube_sin_nada:		; Solo el humo
	ld iy,04b88h		;6af3   ; cuanto dura cada postura, y de cual a cual, mirando a cada lado
	call anima_marcha_atras		;6af7   ; A, la postura siguiente, negada
	ret nc			;6afa   ; sale de nube_sin_nada si anima_marcha_atras vuelve con NC
	set 2,(ix+000h)		;6afb   ; pone la marca: hay que quitarla
	ret			;6aff   ; fin de nube_sin_nada
nube_que_sube:		; Se va para arriba
	ld iy,04b83h		;6b00   ; cuanto dura cada postura, y de cual a cual, mirando a cada lado
	call anima_quieto		;6b04   ; solo la postura
	ld iy,04b8bh		;6b07   ; tramos
	call mueve_por_tramos		;6b0b   ; una lista de tramos
	ret nc			;6b0e   ; sale de nube_que_sube si mueve_por_tramos vuelve con NC
	set 2,(ix+000h)		;6b0f   ; pone la marca: hay que quitarla
	ret			;6b13   ; fin de nube_que_sube
objeto_quieto:		; Cae y se queda quieto
	bit 6,(ix+001h)		;6b14   ; pisa suelo?
	ret nz			;6b18   ; si: sale de objeto_quieto
	ld (ix+00ch),008h		;6b19   ; velocidad en Y: 8
	jp cae_al_suelo		;6b1d   ; Z si no ha llegado
cosa_cae:		; Y espera un poco
	bit 6,(ix+001h)		;6b20   ; pisa suelo?
	jr nz,cosa_cae_1		;6b24   ; si: adelante, a 0x6B32: su segunda cuenta, uno menos
	ld (ix+00ch),008h		;6b26   ; velocidad en Y: 8
	call cae_al_suelo		;6b2a   ; Z si no ha llegado
	ret z			;6b2d   ; sale de cosa_cae si cae_al_suelo vuelve con Z
	ld (ix+010h),008h		;6b2e   ; su segunda cuenta: 8
cosa_cae_1:
	dec (ix+010h)		;6b32   ; su segunda cuenta, uno menos
	ret nz			;6b35   ; sale de cosa_cae si no es cero: su segunda cuenta, uno menos
	ld (ix+00fh),002h		;6b36   ; su primera cuenta: 2
	ld (ix+010h),004h		;6b3a   ; su segunda cuenta: 4
	inc (ix+002h)		;6b3e   ; estado, uno mas
	ret			;6b41   ; fin de cosa_cae
cosa_parpadea:		; Ya es un frasco malo, y se va a ir
	ld (ix+004h),001h		;6b42   ; postura: 1
	inc (ix+010h)		;6b46   ; su segunda cuenta, uno mas
	ld a,(ix+010h)		;6b49   ; su segunda cuenta
	cp 00ch		;6b4c   ; su segunda cuenta: 0x0C?
	ret c			;6b4e   ; sale de cosa_parpadea si es menor (su segunda cuenta)
	set 2,(ix+000h)		;6b4f   ; pone la marca: hay que quitarla
	ret			;6b53   ; fin de cosa_parpadea
suelta_un_perro:		; Una tanda de tres
	ld a,(ix+006h)		;6b54   ; los golpes que aguanta, o cuantos tiene fuera
	or a			;6b57   ; los golpes que aguanta, o cuantos tiene fuera: es cero?
	jr z,suelta_un_perro_1		;6b58   ; si: adelante, a 0x6B5E: lo que suelta
	dec (ix+006h)		;6b5a   ; los golpes que aguanta, o cuantos tiene fuera, uno menos
	ret			;6b5d   ; fin de suelta_un_perro
suelta_un_perro_1:
	ld bc,00200h		;6b5e
	ld hl,04bafh		;6b61   ; lo que suelta
	ld d,003h		;6b64
	call suelta_si_toca		;6b66   ; HL, a quien
	ret c			;6b69   ; sale de suelta_un_perro si suelta_si_toca vuelve con C
	ld (ix+006h),014h		;6b6a   ; los golpes que aguanta, o cuantos tiene fuera: 0x14
	ret			;6b6e   ; fin de suelta_un_perro
suelta_si_toca:		; HL, a quien; D, cuanto aguanta
	set 5,(ix+000h)		;6b6f   ; pone la marca: sin pintar
	bit 6,(ix+000h)		;6b73   ; no se ve en la ventana?
	scf			;6b77   ; acarreo: suelta_si_toca dice que no
	ret z			;6b78   ; sale de suelta_si_toca si es cero: no se ve en la ventana
	push de			;6b79   ; guarda DE mientras llama a le_toca_salir_a_uno
	ld e,000h		;6b7a
	call le_toca_salir_a_uno		;6b7c   ; suelta uno y pone musica
	pop de			;6b7f   ; DE otra vez: lo que suelta y cuantos quedan
	ret c			;6b80   ; sale de suelta_si_toca si hay acarreo: suelta uno y pone musica
	ld (iy+011h),a		;6b81   ; guarda lo que suelta y cuantos quedan
	ld (iy+00fh),004h		;6b84   ; su primera cuenta: 4
	ld (iy+006h),d		;6b88   ; guarda los golpes que aguanta, o cuantos tiene fuera
	ret			;6b8b   ; fin de suelta_si_toca
le_toca_salir_a_uno:		; Suelta uno y pone musica; acarreo si no toca
	ld a,(ix+011h)		;6b8c   ; lo que suelta y cuantos quedan
	or a			;6b8f   ; lo que suelta y cuantos quedan: es cero?
	jr z,le_toca_salir_a_uno_1		;6b90   ; si: adelante, a 0x6BB6
	push hl			;6b92   ; guarda HL mientras llama a heroe_mas_alla_de
	push de			;6b93   ; guarda DE mientras llama a heroe_mas_alla_de
	call heroe_mas_alla_de		;6b94   ; acarreo si el heroe esta a menos de BC, a cualquier lado
	pop de			;6b97   ; DE otra vez: cada E imagenes
	pop hl			;6b98   ; HL otra vez: cada E imagenes
	jr nc,le_toca_salir_a_uno_1		;6b99   ; no: adelante, a 0x6BB6
	call cada_tantas		;6b9b   ; cada E imagenes
	jr nz,le_toca_salir_a_uno_1		;6b9e   ; no: adelante, a 0x6BB6
	call suelta_esto		;6ba0   ; suelta lo que diga HL, en un hueco de los normales
	ret c			;6ba3   ; sale de le_toca_salir_a_uno si suelta_esto vuelve con C
	inc (ix+006h)		;6ba4   ; los golpes que aguanta, o cuantos tiene fuera, uno mas
	push ix		;6ba7   ; IX pasa a HL
	pop hl			;6ba9   ; y ya esta en HL
	ld (iy+00dh),l		;6baa   ; guarda quien lo solto, o su sitio en la lista
	ld (iy+00eh),h		;6bad   ; guarda quien lo solto, byte alto
	call musica_de_peligro		;6bb0   ; suenan las tres voces
	jp uno_menos_de_la_tanda		;6bb3   ; descuenta uno de los que salen seguidos
le_toca_salir_a_uno_1:
	scf			;6bb6   ; acarreo: le_toca_salir_a_uno dice que no
	ret			;6bb7   ; sale con acarreo de le_toca_salir_a_uno
perro_corre:		; Hacia el heroe
	ld iy,04bb5h		;6bb8   ; cuanto dura cada postura, y de cual a cual, mirando a cada lado
	call anda_y_se_vuelve		;6bbc   ; en los bordes
	call le_da_la_espalda		;6bbf   ; Z si no mira al heroe
	ret z			;6bc2   ; sale de perro_corre si le_da_la_espalda vuelve con Z
	ld bc,00040h		;6bc3   ; 64: para restarlo
	sbc hl,bc		;6bc6   ; HL - 64: para restarlo
	jr nc,perro_se_va		;6bc8   ; no: si queda muy abajo
	inc (ix+002h)		;6bca   ; estado, uno mas
perro_salta:		; Al tenerlo cerca
	ld c,004h		;6bcd   ; lo que dura la subida: 4
	ld iy,04bc0h		;6bcf   ; cuanto dura cada postura, y de cual a cual, mirando a cada lado
	call salta_con_curva		;6bd3   ; sube por su curva y cae al suelo
	ret nc			;6bd6   ; sale de perro_salta si salta_con_curva vuelve con NC
	ld (ix+002h),000h		;6bd7   ; estado, a cero
	ret			;6bdb   ; fin de perro_salta
perro_se_va:		; Si queda muy abajo
	ld l,(ix+007h)		;6bdc   ; Y
	ld h,(ix+008h)		;6bdf   ; Y, byte alto
	ld de,000a0h		;6be2   ; 160: para restarlo
	sbc hl,de		;6be5   ; HL - 160: para restarlo
	ret c			;6be7   ; sale de perro_se_va si hay acarreo
	set 2,(ix+000h)		;6be8   ; pone la marca: hay que quitarla
	ret			;6bec   ; fin de perro_se_va
brazo_quieto:		; El de la armadura, esperando
	ld (ix+004h),000h		;6bed   ; postura, a cero
	ld hl,(095f0h)		;6bf1   ; tope por la izquierda: ya no se vuelve atras
	ld a,l			;6bf4   ; tope por la izquierda, a A
	or h			;6bf5   ; tope por la izquierda, junto con tope por la izquierda
	ret nz			;6bf6   ; sale de brazo_quieto si no es cero
	ld a,(ix+010h)		;6bf7   ; su segunda cuenta
	or a			;6bfa   ; su segunda cuenta: es cero?
	jr z,brazo_se_mueve		;6bfb   ; si: el de la armadura, hacia fuera
	dec (ix+010h)		;6bfd   ; su segunda cuenta, uno menos
	ret			;6c00   ; fin de brazo_quieto
brazo_se_mueve:		; El de la armadura, hacia fuera
	ld (ix+002h),001h		;6c01   ; estado: 1
	ld iy,04bcbh		;6c05   ; cuanto dura cada postura, y de cual a cual, mirando a cada lado
	call anima_marcha_atras		;6c09   ; A, la postura siguiente, negada
	ret nc			;6c0c   ; sale de brazo_se_mueve si anima_marcha_atras vuelve con NC
	ld (ix+004h),a		;6c0d   ; guarda postura
	ld (ix+002h),000h		;6c10   ; estado, a cero
	ld c,007h		;6c14
	ld a,(095e8h)		;6c16   ; la zona del nivel
	cp 002h		;6c19   ; la zona del nivel: 2?
	jr nz,cuanto_espera		;6c1b   ; no: al azar
	ld c,00fh		;6c1d
cuanto_espera:		; Al azar
	call azar		;6c1f   ; un numero al azar en A
	and c			;6c22   ; numero al azar, solo lo comun con C
	or 004h		;6c23   ; numero al azar, con los bits de 4 puestos
	ld (ix+010h),a		;6c25   ; guarda su segunda cuenta
	ret			;6c28   ; fin de cuanto_espera
suelta_tres_duendes:		; Uno detras de otro
	ld a,(ix+006h)		;6c29   ; los golpes que aguanta, o cuantos tiene fuera
	or a			;6c2c   ; los golpes que aguanta, o cuantos tiene fuera: es cero?
	ret nz			;6c2d   ; sale de suelta_tres_duendes si no es cero: los golpes que aguanta, o cuantos tiene fuera
	ld (ix+016h),018h		;6c2e   ; la cadena de la que cuelga: 0x18
	xor a			;6c32   ; A a cero, y sin acarreo
	ld b,003h		;6c33   ; 3 vueltas
suelta_tres_duendes_1:
	push bc			;6c35   ; guarda BC mientras llama a suelta_si_toca y extiende_c
	push af			;6c36   ; guarda A y banderas mientras llama a suelta_si_toca
	ld bc,00200h		;6c37
	ld hl,04c78h		;6c3a   ; lo que suelta
	ld d,002h		;6c3d
	call suelta_si_toca		;6c3f   ; HL, a quien
	jr c,suelta_tres_duendes_3		;6c42   ; si: adelante, a 0x6C73
	ld a,(ix+016h)		;6c44   ; la cadena de la que cuelga
	ld (iy+010h),a		;6c47   ; guarda su segunda cuenta
	add a,007h		;6c4a   ; la cadena de la que cuelga + 7
	ld (ix+016h),a		;6c4c   ; guarda la cadena de la que cuelga
	pop af			;6c4f   ; A y banderas otra vez: la cadena de la que cuelga
	ld (iy+016h),a		;6c50   ; guarda la cadena de la que cuelga
	ld c,a			;6c53
	call extiende_c		;6c54   ; B, el signo de C
	ld l,(iy+009h)		;6c57   ; X
	ld h,(iy+00ah)		;6c5a   ; X, byte alto
	add hl,bc			;6c5d   ; HL + BC
	ld (iy+009h),l		;6c5e   ; guarda X
	ld (iy+00ah),h		;6c61   ; guarda X, byte alto
	ld e,038h		;6c64
	bit 2,(iy+001h)		;6c66   ; mira a la izquierda?
	jr nz,suelta_tres_duendes_2		;6c6a   ; si: adelante, a 0x6C6E
	ld e,0c8h		;6c6c
suelta_tres_duendes_2:
	add a,e			;6c6e
	pop bc			;6c6f   ; BC otra vez, como en 0x6C35
	djnz suelta_tres_duendes_1		;6c70   ; repite desde 0x6C35, 3 vueltas: lo que suelta
	ret			;6c72   ; fin de suelta_tres_duendes
suelta_tres_duendes_3:
	pop af			;6c73   ; saca A y banderas, que se guardo antes de llegar aqui
	pop bc			;6c74   ; saca BC, que se guardo antes de llegar aqui
	ret			;6c75   ; fin de suelta_tres_duendes
duende:		; Anda, con su escudo o su baston
	call postura_del_duende		;6c76   ; segun cual de los tres
	or a			;6c79   ; A es cero?
	jr z,duende_que_sigue		;6c7a   ; si: al de delante
	call anda_y_se_vuelve		;6c7c   ; en los bordes
	jr nc,duende_tira		;6c7f   ; no: su baston
	ld (ix+010h),018h		;6c81   ; su segunda cuenta: 0x18
	set 2,(ix+001h)		;6c85   ; pone la marca: mira a la izquierda
	ld a,(095f4h)		;6c89   ; cuantos duendes van delante
	bit 2,a		;6c8c   ; bit 2 de cuantos duendes van delante?
	ret nz			;6c8e   ; sale de duende si no es cero: cuantos duendes van delante
	res 2,(ix+001h)		;6c8f   ; quita la marca: mira a la izquierda
	ret			;6c93   ; fin de duende
duende_que_sigue:		; Al de delante
	call anda_y_se_vuelve		;6c94   ; en los bordes
	ret nc			;6c97   ; sale de duende_que_sigue si anda_y_se_vuelve vuelve con NC
	ld (ix+010h),018h		;6c98   ; su segunda cuenta: 0x18
	ld a,(ix+001h)		;6c9c   ; marcas de lado
	ld (095f4h),a		;6c9f   ; guarda cuantos duendes van delante
	ret			;6ca2   ; fin de duende_que_sigue
duende_tira:		; Su baston
	call le_da_la_espalda		;6ca3   ; Z si no mira al heroe
	ret z			;6ca6   ; sale de duende_tira si le_da_la_espalda vuelve con Z
	call azar		;6ca7   ; un numero al azar en A
	cp 0f0h		;6caa   ; numero al azar: 0xF0?
	ret c			;6cac   ; sale de duende_tira si es menor (un numero al azar en A)
	ld hl,04c99h		;6cad   ; lo que suelta
	call suelta_esto		;6cb0   ; suelta lo que diga HL, en un hueco de los normales
	ret c			;6cb3   ; sale de duende_tira si suelta_esto vuelve con C
	set 1,(iy+000h)		;6cb4   ; pone la marca: no se guarda al salir
	ld e,003h		;6cb8   ; 3, para la cadena de la que cuelga
	ld a,(ix+016h)		;6cba   ; la cadena de la que cuelga
	cp 038h		;6cbd   ; la cadena de la que cuelga: 0x38?
	jr z,duende_tira_1		;6cbf   ; si: adelante, a 0x6CC3: la cadena de la que cuelga
	ld e,005h		;6cc1   ; 5, para la cadena de la que cuelga
duende_tira_1:
	ld (iy+016h),e		;6cc3   ; guarda la cadena de la que cuelga
	ld iy,04c94h		;6cc6   ; cuanto dura cada postura, y de cual a cual, mirando a cada lado
	jp anima_quieto		;6cca   ; solo la postura
postura_del_duende:		; Segun cual de los tres
	ld iy,04c7eh		;6ccd   ; cuanto dura cada postura, y de cual a cual, mirando a cada lado
	ld a,(ix+016h)		;6cd1   ; la cadena de la que cuelga
	or a			;6cd4   ; la cadena de la que cuelga: es cero?
	ret z			;6cd5   ; sale de postura_del_duende si es cero: la cadena de la que cuelga
	ld iy,04c89h		;6cd6   ; cuanto dura cada postura, y de cual a cual, mirando a cada lado
	ret			;6cda   ; fin de postura_del_duende
baston_vuela:		; Con su curva
	ld c,(ix+016h)		;6cdb   ; la cadena de la que cuelga
	ld iy,04c9fh		;6cde   ; cuanto dura cada postura, y de cual a cual, mirando a cada lado
	call salta_con_curva		;6ce2   ; sube por su curva y cae al suelo
	ret nc			;6ce5   ; sale de baston_vuela si salta_con_curva vuelve con NC
	jp chispa		;6ce6   ; deja de ser lo que era
ogro_aparece:		; Y ya no se vuelve atras
	set 3,(ix+000h)		;6ce9   ; pone la marca: se queda donde estaba
	call tope_del_jefe		;6ced   ; ya no se puede volver atras
	ld bc,000a0h		;6cf0   ; a cuanto: 0x00A0
	call heroe_mas_alla_de		;6cf3   ; acarreo si el heroe esta a menos de BC, a cualquier lado
	jr nc,ogro_lanza_la_bola		;6cf6   ; no: con su cadena
	ld (ix+010h),006h		;6cf8   ; su segunda cuenta: 6
	inc (ix+002h)		;6cfc   ; estado, uno mas
ogro_avanza:		; Hasta que lanza
	set 2,(ix+001h)		;6cff   ; pone la marca: mira a la izquierda
	call tope_del_jefe		;6d03   ; ya no se puede volver atras
	ld iy,04b8fh		;6d06   ; cuanto dura cada postura, y de cual a cual, mirando a cada lado
	call anda_y_se_vuelve		;6d0a   ; en los bordes
	ret nc			;6d0d   ; sale de ogro_avanza si anda_y_se_vuelve vuelve con NC
	ld (ix+010h),006h		;6d0e   ; su segunda cuenta: 6
	inc (ix+002h)		;6d12   ; estado, uno mas
	jr ogro_lanza_la_bola		;6d15   ; con su cadena
ogro_recula:		; Hasta que lanza
	res 2,(ix+001h)		;6d17   ; quita la marca: mira a la izquierda
	call tope_del_jefe		;6d1b   ; ya no se puede volver atras
	ld iy,04b8fh		;6d1e   ; cuanto dura cada postura, y de cual a cual, mirando a cada lado
	call anda_y_se_vuelve		;6d22   ; en los bordes
	ret nc			;6d25   ; sale de ogro_recula si anda_y_se_vuelve vuelve con NC
	ld (ix+002h),000h		;6d26   ; estado, a cero
	ret			;6d2a   ; fin de ogro_recula
ogro_sin_bola:		; Espera a que vuelva
	ld (ix+004h),004h		;6d2b   ; postura: 4
	ret			;6d2f   ; fin de ogro_sin_bola
ogro_lanza_la_bola:		; Con su cadena
	ld hl,04ba5h		;6d30   ; lo que suelta
	call suelta_esto		;6d33   ; suelta lo que diga HL, en un hueco de los normales
	ret c			;6d36   ; sale de ogro_lanza_la_bola si suelta_esto vuelve con C
	ld a,(ix+002h)		;6d37   ; estado
	ld (iy+006h),a		;6d3a   ; guarda los golpes que aguanta, o cuantos tiene fuera
	ld (ix+002h),003h		;6d3d   ; estado: 3
	push ix		;6d41   ; IX pasa a DE
	pop de			;6d43   ; y ya esta en DE
	ld (iy+00dh),e		;6d44   ; guarda quien lo solto, o su sitio en la lista
	ld (iy+00eh),d		;6d47   ; guarda quien lo solto, byte alto
	ret			;6d4a   ; fin de ogro_lanza_la_bola
bola_sale:		; De la mano
	ld bc,00000h		;6d4b   ; cuanto se aparta en Y: 0
	ld de,00000h		;6d4e   ; cuanto se aparta en X: 0
	ld hl,04b9ah		;6d51   ; de que cuelga
	call cuelga_de		;6d54   ; guarda de donde cuelga, y se aparta DE y BC
	set 2,(ix+001h)		;6d57   ; pone la marca: mira a la izquierda
	inc (ix+002h)		;6d5b   ; estado, uno mas
bola_va:		; Por sus tramos
	ld iy,04babh		;6d5e   ; tramos
	call mueve_por_tramos		;6d62   ; una lista de tramos
	ret nc			;6d65   ; sale de bola_va si mueve_por_tramos vuelve con NC
	res 2,(ix+001h)		;6d66   ; quita la marca: mira a la izquierda
	inc (ix+002h)		;6d6a   ; estado, uno mas
bola_vuelve:		; A la mano
	ld iy,04babh		;6d6d   ; tramos
	call mueve_por_tramos		;6d71   ; una lista de tramos
	ret nc			;6d74   ; sale de bola_vuelve si mueve_por_tramos vuelve con NC
	set 2,(ix+000h)		;6d75   ; pone la marca: hay que quitarla
	call quien_lo_solto		;6d79   ; IY
	ld a,(iy+005h)		;6d7c   ; tipo
	cp 00dh		;6d7f   ; tipo: el ogro?
	ret nz			;6d81   ; sale de bola_vuelve si no es igual (tipo)
	ld a,(ix+006h)		;6d82   ; los golpes que aguanta, o cuantos tiene fuera
	ld (iy+002h),a		;6d85   ; guarda estado
	ret			;6d88   ; fin de bola_vuelve
suelta_un_arquero:		; Una tanda de cuatro
	ld a,(ix+006h)		;6d89   ; los golpes que aguanta, o cuantos tiene fuera
	or a			;6d8c   ; los golpes que aguanta, o cuantos tiene fuera: es cero?
	ret nz			;6d8d   ; sale de suelta_un_arquero si no es cero: los golpes que aguanta, o cuantos tiene fuera
	ld bc,00200h		;6d8e
	ld hl,04caah		;6d91   ; lo que suelta
	ld d,004h		;6d94
	jp suelta_si_toca		;6d96   ; HL, a quien
uno_menos_del_grupo:		; Descuenta en quien lo solto
	call quien_lo_solto		;6d99   ; IY
	ld a,(iy+006h)		;6d9c   ; los golpes que aguanta, o cuantos tiene fuera
	or a			;6d9f   ; los golpes que aguanta, o cuantos tiene fuera: es cero?
	ret z			;6da0   ; sale de uno_menos_del_grupo si es cero: los golpes que aguanta, o cuantos tiene fuera
	dec (iy+006h)		;6da1   ; los golpes que aguanta, o cuantos tiene fuera, uno menos
	ret			;6da4   ; fin de uno_menos_del_grupo
quien_lo_solto:		; IY
	ld l,(ix+00dh)		;6da5   ; quien lo solto, o su sitio en la lista
	ld h,(ix+00eh)		;6da8   ; quien lo solto, byte alto
	push hl			;6dab   ; HL pasa a IY
	pop iy		;6dac   ; y ya esta en IY
	ret			;6dae   ; fin de quien_lo_solto
arquero:		; Anda y dispara
	ld iy,04cb0h		;6daf   ; cuanto dura cada postura, y de cual a cual, mirando a cada lado
	call anda_y_se_vuelve		;6db3   ; en los bordes
	call le_da_la_espalda		;6db6   ; Z si no mira al heroe
	ret z			;6db9   ; sale de arquero si le_da_la_espalda vuelve con Z
	call azar		;6dba   ; un numero al azar en A
	cp 0dch		;6dbd   ; numero al azar: 0xDC?
	ret c			;6dbf   ; sale de arquero si es menor (un numero al azar en A)
	ld hl,04cc0h		;6dc0   ; lo que suelta
	bit 2,(ix+000h)		;6dc3   ; hay que quitarla?
	jr z,arquero_1		;6dc7   ; no: adelante, a 0x6DCC: suelta lo que diga HL
	ld hl,04cc6h		;6dc9   ; lo que suelta
arquero_1:
	call suelta_esto		;6dcc   ; suelta lo que diga HL, en un hueco de los normales
	ret c			;6dcf   ; sale de arquero si suelta_esto vuelve con C
	set 1,(iy+000h)		;6dd0   ; pone la marca: no se guarda al salir
	ld iy,04cbbh		;6dd4   ; cuanto dura cada postura, y de cual a cual, mirando a cada lado
	jp anima_quieto		;6dd8   ; solo la postura
flecha:		; Recta
	ld iy,04ccch		;6ddb   ; cuanto dura cada postura, y de cual a cual, mirando a cada lado
	jp arma_recta_1		;6ddf   ; atras, a 0x6A54: hasta que topa con algo
suelta_un_caballero:		; Una tanda de tres
	ld a,(ix+006h)		;6de2   ; los golpes que aguanta, o cuantos tiene fuera
	or a			;6de5   ; los golpes que aguanta, o cuantos tiene fuera: es cero?
	ret nz			;6de6   ; sale de suelta_un_caballero si no es cero: los golpes que aguanta, o cuantos tiene fuera
	ld bc,00200h		;6de7
	ld hl,04cd1h		;6dea   ; lo que suelta
	ld d,003h		;6ded
	call suelta_si_toca		;6def   ; HL, a quien
	ret c			;6df2   ; sale de suelta_un_caballero si suelta_si_toca vuelve con C
	ld (iy+010h),010h		;6df3   ; su segunda cuenta: 0x10
	ld (iy+00fh),002h		;6df7   ; su primera cuenta: 2
	ret			;6dfb   ; fin de suelta_un_caballero
caballero_vuela:		; Subiendo y bajando
	ld iy,04cd7h		;6dfc   ; cuanto dura cada postura, y de cual a cual, mirando a cada lado
	call anima_quieto		;6e00   ; solo la postura
	ld a,010h		;6e03   ; 0x10, para velocidad en X
	bit 2,(ix+001h)		;6e05   ; mira a la izquierda?
	jr z,caballero_vuela_1		;6e09   ; no: adelante, a 0x6E0D: velocidad en X
	neg		;6e0b   ; 0x10, para velocidad en X, con el signo cambiado
caballero_vuela_1:
	ld (ix+00bh),a		;6e0d   ; guarda velocidad en X
	ld c,008h		;6e10
	bit 7,(ix+00fh)		;6e12   ; mira el bit 7: su primera cuenta
	jr z,caballero_vuela_2		;6e16   ; si: adelante, a 0x6E1A: velocidad en Y
	ld c,0f8h		;6e18
caballero_vuela_2:
	ld a,(ix+00ch)		;6e1a   ; velocidad en Y
	add a,(ix+00fh)		;6e1d   ; su primera cuenta
	ld (ix+00ch),a		;6e20   ; guarda velocidad en Y
	cp c			;6e23   ; velocidad en Y, contra C
	jr nz,caballero_vuela_3		;6e24   ; no: adelante, a 0x6E2E: la velocidad, a la posicion
	ld a,(ix+00fh)		;6e26   ; su primera cuenta
	neg		;6e29   ; su primera cuenta, con el signo cambiado
	ld (ix+00fh),a		;6e2b   ; guarda su primera cuenta
caballero_vuela_3:
	call suma_velocidad		;6e2e   ; la velocidad, a la posicion
	call mira_losetas		;6e31   ; con que ha topado, en los bits altos de +1
	dec (ix+010h)		;6e34   ; su segunda cuenta, uno menos
	ret nz			;6e37   ; sale de caballero_vuela si no es cero: con que ha topado, en los bits altos de +1
	jp mira_al_heroe		;6e38   ; hacia donde este
encapuchado:		; Vuela rebotando, y tira anillos
	ld a,(ix+010h)		;6e3b   ; su segunda cuenta
	or a			;6e3e   ; su segunda cuenta: es cero?
	jr nz,encapuchado_1		;6e3f   ; no: adelante, a 0x6E4C: cuanto dura cada postura
	call mira_al_heroe		;6e41   ; hacia donde este
	ld (ix+00ch),004h		;6e44   ; velocidad en Y: 4
	ld (ix+00bh),008h		;6e48   ; velocidad en X: 8
encapuchado_1:
	ld iy,04cdch		;6e4c   ; cuanto dura cada postura, y de cual a cual, mirando a cada lado
	call vuela_recto		;6e50   ; hasta que topa con algo
	ld a,(ix+007h)		;6e53   ; Y
	cp 018h		;6e56   ; Y: 0x18?
	jr c,rebota		;6e58   ; si: hacia el otro lado
	bit 6,(ix+001h)		;6e5a   ; pisa suelo?
	jr z,encapuchado_tira		;6e5e   ; no: hacia el heroe
rebota:		; Hacia el otro lado
	ld a,(ix+00ch)		;6e60   ; velocidad en Y
	neg		;6e63   ; velocidad en Y, con el signo cambiado
	ld (ix+00ch),a		;6e65   ; guarda velocidad en Y
encapuchado_tira:		; Hacia el heroe
	dec (ix+010h)		;6e68   ; su segunda cuenta, uno menos
	call le_da_la_espalda		;6e6b   ; Z si no mira al heroe
	ret z			;6e6e   ; sale de encapuchado_tira si le_da_la_espalda vuelve con Z
	call azar		;6e6f   ; un numero al azar en A
	cp 030h		;6e72   ; numero al azar: 0x30?
	ret nc			;6e74   ; sale de encapuchado_tira si es mayor o igual (un numero al azar en A)
	ld hl,04ce6h		;6e75   ; lo que suelta
	call suelta_esto		;6e78   ; suelta lo que diga HL, en un hueco de los normales
	ret c			;6e7b   ; sale de encapuchado_tira si suelta_esto vuelve con C
	set 1,(iy+000h)		;6e7c   ; pone la marca: no se guarda al salir
	ld iy,04ce1h		;6e80   ; cuanto dura cada postura, y de cual a cual, mirando a cada lado
	jp anima_quieto		;6e84   ; solo la postura
anillo:		; Recto
	ld iy,04cech		;6e87   ; cuanto dura cada postura, y de cual a cual, mirando a cada lado
	jp vuela_recto		;6e8b   ; hasta que topa con algo
la_salida:		; Con las seis cosas, se abre la zona siguiente
	ld a,(095f3h)		;6e8e   ; los objetos cogidos
	cp 006h		;6e91   ; los objetos cogidos: 6?
	ret nz			;6e93   ; sale de la_salida si no es igual (los objetos cogidos)
	call ventana_a_la_salida		;6e94   ; se mueve sola hasta alli
	ret c			;6e97   ; sale de la_salida si ventana_a_la_salida vuelve con C
	ld a,(0941fh)		;6e98   ; el tipo de la primera ficha: 0 si es el heroe
	or a			;6e9b   ; el tipo de la primera ficha: 0 si es el heroe: es cero?
	jr nz,pon_la_salida		;6e9c   ; no: el letrero
	call musica_en_marcha		;6e9e   ; las tres partituras
	ld ix,0941ah		;6ea1   ; la ficha del heroe
	ld (ix+011h),008h		;6ea5   ; lo que suelta y cuantos quedan: 8
	jr pon_la_salida_1		;6ea9   ; adelante, a 0x6EB6: X
pon_la_salida:		; El letrero
	call suelta_esto		;6eab   ; suelta lo que diga HL, en un hueco de los normales
	push iy		;6eae   ; IY pasa a IX
	pop ix		;6eb0   ; y ya esta en IX
	ld (ix+011h),009h		;6eb2   ; lo que suelta y cuantos quedan: 9
pon_la_salida_1:
	ld hl,00640h		;6eb6
	ld (ix+009h),l		;6eb9   ; guarda X
	ld (ix+00ah),h		;6ebc   ; guarda X, byte alto
	ld hl,00020h		;6ebf
	ld (ix+007h),l		;6ec2   ; guarda Y
	ld (ix+008h),h		;6ec5   ; guarda Y, byte alto
	call humo_que_sube		;6ec8   ; con dos trozos
	xor a			;6ecb   ; A a cero, para los objetos cogidos
	ld (ix+00ch),000h		;6ecc   ; velocidad en Y, a cero
	ld (095f3h),a		;6ed0   ; guarda los objetos cogidos
	ret			;6ed3   ; fin de pon_la_salida
ventana_a_la_salida:		; Se mueve sola hasta alli
	ld hl,077fah		;6ed4   ; marcas de la ventana
	set 7,(hl)		;6ed7   ; pone el bit 7 de marcas de la ventana
	ld de,(077ffh)		;6ed9   ; X de la ventana
	ld hl,005e0h		;6edd
	ld bc,00008h		;6ee0
	or a			;6ee3   ; sin acarreo, para restar bien
	sbc hl,de		;6ee4   ; HL - X de la ventana
	ret z			;6ee6   ; sale de ventana_a_la_salida si es cero
	jr nc,ventana_a_la_salida_1		;6ee7   ; no: adelante, a 0x6EEC: X de la ventana
	ld bc,0fff8h		;6ee9   ; 8 menos, al sumarlo
ventana_a_la_salida_1:
	ex de,hl			;6eec   ; HL pasa a DE, y al reves
	add hl,bc			;6eed   ; X de la ventana + 8 menos, al sumarlo
	ld (077ffh),hl		;6eee   ; guarda X de la ventana
	scf			;6ef1   ; acarreo: ventana_a_la_salida dice que no
	ret			;6ef2   ; sale con acarreo de ventana_a_la_salida
mago_vencido:		; Cae, espera, y el final
	bit 6,(ix+001h)		;6ef3   ; pisa suelo?
	jr nz,mago_vencido_1		;6ef7   ; si: adelante, a 0x6F04: si los rayos del mago estan en marcha
	ld (ix+010h),020h		;6ef9   ; su segunda cuenta: 0x20
	ld (ix+00ch),008h		;6efd   ; velocidad en Y: 8
	jp cae_al_suelo		;6f01   ; Z si no ha llegado
mago_vencido_1:
	ld a,001h		;6f04   ; 1, para si los rayos del mago estan en marcha
	ld (095f5h),a		;6f06   ; guarda si los rayos del mago estan en marcha
	dec (ix+010h)		;6f09   ; su segunda cuenta, uno menos
	ret nz			;6f0c   ; sale de mago_vencido si no es cero: su segunda cuenta, uno menos
	call suelta_esto		;6f0d   ; suelta lo que diga HL, en un hueco de los normales
	ld de,00070h		;6f10
	ld bc,00040h		;6f13
	call pon_en_la_ventana		;6f16   ; DE y BC desde la esquina de la ventana
	push iy		;6f19   ; IY pasa a IX
	pop ix		;6f1b   ; y ya esta en IX
	jp muere_esta_ficha		;6f1d   ; todo se para
anda_y_se_vuelve:		; En los bordes
	ld a,(ix+010h)		;6f20   ; su segunda cuenta
	or a			;6f23   ; su segunda cuenta: es cero?
	jr nz,anda_hasta_el_borde_y_vuelve		;6f24   ; no: acarreo si ha girado
	call mira_al_heroe		;6f26   ; hacia donde este
	call anda_hasta_el_borde_y_vuelve		;6f29   ; acarreo si ha girado
	scf			;6f2c   ; acarreo: anda_y_se_vuelve dice que no
	ret			;6f2d   ; sale con acarreo de anda_y_se_vuelve
anda_hasta_el_borde_y_vuelve:		; Acarreo si ha girado
	call anda_hasta_el_borde		;6f2e   ; Y cae si se acaba el suelo
	jp c,da_la_vuelta		;6f31   ; si: mira hacia el otro lado
	bit 6,(ix+001h)		;6f34   ; pisa suelo?
	ret z			;6f38   ; no: sale de anda_hasta_el_borde_y_vuelve
	ld bc,00020h		;6f39
	call cerca_del_borde		;6f3c   ; acarreo si se le acaba el suelo
	jp c,da_la_vuelta		;6f3f   ; si: mira hacia el otro lado
	or a			;6f42   ; sin acarreo; Z si A es cero
	ret			;6f43   ; fin de anda_hasta_el_borde_y_vuelve
le_da_la_espalda:		; Z si no mira al heroe
	xor a			;6f44   ; A a cero, para lo que falta en X hasta el borde
	call resta_x		;6f45   ; lo que falta en X hasta el borde
	jr c,le_da_la_espalda_1		;6f48   ; si: adelante, a 0x6F4C: marcas de lado
	ld a,004h		;6f4a
le_da_la_espalda_1:
	xor (ix+001h)		;6f4c   ; marcas de lado
	bit 2,a		;6f4f   ; bit 2 de A?
	ret			;6f51   ; fin de le_da_la_espalda
da_la_vuelta:		; Mira hacia el otro lado
	ld a,(ix+001h)		;6f52   ; marcas de lado
	xor 004h		;6f55   ; marcas de lado, con los bits de 4 del reves
	ld (ix+001h),a		;6f57   ; guarda marcas de lado
	jr mira_al_heroe_1		;6f5a   ; adelante, a 0x6F69: un numero al azar en A
mira_al_heroe:		; Hacia donde este
	res 2,(ix+001h)		;6f5c   ; quita la marca: mira a la izquierda
	call resta_x		;6f60   ; lo que falta en X hasta el borde
	jr nc,mira_al_heroe_1		;6f63   ; no: adelante, a 0x6F69: un numero al azar en A
	set 2,(ix+001h)		;6f65   ; pone la marca: mira a la izquierda
mira_al_heroe_1:
	call azar		;6f69   ; un numero al azar en A
	and 011h		;6f6c   ; numero al azar: solo los bits de 0x11
	add a,007h		;6f6e   ; numero al azar + 7
	ld (ix+010h),a		;6f70   ; guarda su segunda cuenta
	scf			;6f73   ; acarreo: mira_al_heroe dice que no
	ret			;6f74   ; sale con acarreo de mira_al_heroe
cerca_del_borde:		; Acarreo si se le acaba el suelo
	ld l,(ix+009h)		;6f75   ; X
	ld h,(ix+00ah)		;6f78   ; X, byte alto
	ld iy,(09019h)		;6f7b   ; el suelo con que ha topado
	bit 2,(ix+001h)		;6f7f   ; mira a la izquierda?
	jr z,cerca_del_borde_1		;6f83   ; no: adelante, a 0x6F8F: X de la derecha
	ld e,(iy+000h)		;6f85   ; X de la izquierda
	ld d,(iy+001h)		;6f88   ; X de la izquierda, byte alto
	or a			;6f8b   ; sin acarreo, para restar bien
	sbc hl,de		;6f8c   ; HL - DE
	ret			;6f8e   ; fin de cerca_del_borde
cerca_del_borde_1:
	add hl,bc			;6f8f   ; HL + BC
	ld e,(iy+002h)		;6f90   ; X de la derecha
	ld d,(iy+003h)		;6f93   ; X de la derecha, byte alto
	sbc hl,de		;6f96   ; HL - DE
	ccf			;6f98   ; el acarreo, del reves: ahora avisa de lo contrario
	ret			;6f99   ; sale con el acarreo del reves de cerca_del_borde
uno_menos_de_la_tanda:		; Descuenta uno de los que salen seguidos
	ld a,(ix+011h)		;6f9a   ; lo que suelta y cuantos quedan
	and 00fh		;6f9d   ; lo que suelta y cuantos quedan: solo los bits de 0x0F
	dec a			;6f9f   ; lo que suelta y cuantos quedan - 1
	jr z,uno_menos_de_la_tanda_1		;6fa0   ; si: adelante, a 0x6FAE: lo que suelta y cuantos quedan
	ld c,a			;6fa2   ; lo que suelta y cuantos quedan, a C
	ld a,(ix+011h)		;6fa3   ; lo que suelta y cuantos quedan
	and 0f0h		;6fa6   ; lo que suelta y cuantos quedan: solo los bits de 0xF0
	or c			;6fa8   ; lo que suelta y cuantos quedan, junto con lo que suelta y cuantos quedan
	ld (ix+011h),a		;6fa9   ; guarda lo que suelta y cuantos quedan
	xor a			;6fac   ; A a cero y Z
	ret			;6fad   ; sale con A a cero y Z de uno_menos_de_la_tanda
uno_menos_de_la_tanda_1:
	ld a,(ix+011h)		;6fae   ; lo que suelta y cuantos quedan
alto_de_la_tanda:		; Los cuatro bits de arriba
	ld (ix+011h),000h		;6fb1   ; lo que suelta y cuantos quedan, a cero
	srl a		;6fb5   ; entre 16: lo que suelta y cuantos quedan
	srl a		;6fb7   ; entre 16: lo que suelta y cuantos quedan
	srl a		;6fb9   ; entre 16: lo que suelta y cuantos quedan
	srl a		;6fbb   ; entre 16: lo que suelta y cuantos quedan
	or a			;6fbd   ; sin acarreo; Z si A es cero
	ret			;6fbe   ; fin de alto_de_la_tanda
tope_del_jefe:		; Ya no se puede volver atras
	ld l,(ix+009h)		;6fbf   ; X
	ld h,(ix+00ah)		;6fc2   ; X, byte alto
	ld (095f0h),hl		;6fc5   ; guarda tope por la izquierda: ya no se vuelve atras
	ret			;6fc8   ; fin de tope_del_jefe
cae_al_suelo:		; Z si no ha llegado
	ld (ix+00bh),000h		;6fc9   ; velocidad en X, a cero
	call suma_velocidad		;6fcd   ; la velocidad, a la posicion
	call mira_losetas		;6fd0   ; con que ha topado, en los bits altos de +1
	bit 6,(ix+001h)		;6fd3   ; pisa suelo?
	ret			;6fd7   ; fin de cae_al_suelo
parpadea:		; Se ve y no se ve
	ld a,(ix+000h)		;6fd8   ; marcas de la ficha
	xor 020h		;6fdb   ; marcas de la ficha, con los bits de 0x20 del reves
	ld (ix+000h),a		;6fdd   ; guarda marcas de la ficha
	dec (ix+010h)		;6fe0   ; su segunda cuenta, uno menos
	ret nz			;6fe3   ; sale de parpadea si no es cero: su segunda cuenta, uno menos
	ld a,(ix+00fh)		;6fe4   ; su primera cuenta
	ld (ix+002h),a		;6fe7   ; guarda estado
	ret			;6fea   ; fin de parpadea
suelto_se_quita_por_detras:		; Si el heroe ya ha pasado y no se ve; nadie la llama
	call resta_x		;6feb   ; lo que falta en X hasta el borde
	ret c			;6fee   ; sale de suelto_se_quita_por_detras si resta_x vuelve con C
	bit 6,(ix+000h)		;6fef   ; no se ve en la ventana?
	ret z			;6ff3   ; no: sale de suelto_se_quita_por_detras
	set 2,(ix+000h)		;6ff4   ; pone la marca: hay que quitarla
	ret			;6ff8   ; fin de suelto_se_quita_por_detras
suelto_a_menos_de:		; Acarreo si el heroe esta a menos de BC por la derecha; nadie la llama
	call resta_x		;6ff9   ; lo que falta en X hasta el borde
	ret nc			;6ffc   ; sale de suelto_a_menos_de si resta_x vuelve con NC
	or a			;6ffd   ; sin acarreo, para restar bien
	sbc hl,bc		;6ffe   ; lo lejos que esta el heroe - BC
	ret			;7000   ; fin de suelto_a_menos_de
heroe_mas_alla_de:		; Acarreo si el heroe esta a menos de BC, a cualquier lado
	call resta_x		;7001   ; lo que falta en X hasta el borde
	or a			;7004   ; sin acarreo, para restar bien
	sbc hl,bc		;7005   ; lo lejos que esta el heroe - BC
	ret			;7007   ; fin de heroe_mas_alla_de
suelta_esto:		; Suelta lo que diga HL, en un hueco de los normales
	ld iy,09432h		;7008   ; las fichas de los demas
	ld b,00ch		;700c   ; cuantas fichas hay: 0x0C
	jp suelta_algo		;700e   ; crea una ficha en un hueco de los que hay desde IY
cada_tantas:		; Cada E imagenes; Z cuando toca
	bit 3,(ix+001h)		;7011   ; ya ha empezado?
	jr z,cada_tantas_1		;7015   ; no: adelante, a 0x7021: pone la marca: ya ha empezado
	ld a,(ix+010h)		;7017   ; su segunda cuenta
	cp e			;701a   ; su segunda cuenta, contra E
	jr nc,cada_tantas_1		;701b   ; no: adelante, a 0x7021: pone la marca: ya ha empezado
	inc (ix+010h)		;701d   ; su segunda cuenta, uno mas
	ret			;7020   ; fin de cada_tantas
cada_tantas_1:
	set 3,(ix+001h)		;7021   ; pone la marca: ya ha empezado
	xor a			;7025   ; A a cero, para su segunda cuenta
	ld (ix+010h),a		;7026   ; guarda su segunda cuenta
	ret			;7029   ; fin de cada_tantas
cuelga_de:		; Guarda de donde cuelga, y se aparta DE y BC
	ld (ix+016h),l		;702a   ; guarda la cadena de la que cuelga
	ld (ix+017h),h		;702d   ; guarda la cadena, byte alto
	ld l,(ix+009h)		;7030   ; X
	ld h,(ix+00ah)		;7033   ; X, byte alto
	ld (ix+014h),l		;7036   ; guarda X de donde cuelga
	ld (ix+015h),h		;7039   ; guarda X de donde cuelga, byte alto
	add hl,de			;703c   ; HL + DE
	ld (ix+009h),l		;703d   ; guarda X
	ld (ix+00ah),h		;7040   ; guarda X, byte alto
	ld l,(ix+007h)		;7043   ; Y
	ld h,(ix+008h)		;7046   ; Y, byte alto
	ld (ix+012h),l		;7049   ; guarda Y de donde cuelga
	ld (ix+013h),h		;704c   ; guarda Y de donde cuelga, byte alto
	add hl,bc			;704f   ; HL + BC
	ld (ix+007h),l		;7050   ; guarda Y
	ld (ix+008h),h		;7053   ; guarda Y, byte alto
	ret			;7056   ; fin de cuelga_de
mueve_el_ancla_en_x:		; BC mas
	ld l,(ix+014h)		;7057   ; X de donde cuelga
	ld h,(ix+015h)		;705a   ; X de donde cuelga, byte alto
	add hl,bc			;705d   ; HL + BC
	ld (ix+014h),l		;705e   ; guarda X de donde cuelga
	ld (ix+015h),h		;7061   ; guarda X de donde cuelga, byte alto
	ret			;7064   ; fin de mueve_el_ancla_en_x
mueve_el_ancla_en_y:		; BC mas
	ld l,(ix+012h)		;7065   ; Y de donde cuelga
	ld h,(ix+013h)		;7068   ; Y de donde cuelga, byte alto
	add hl,bc			;706b   ; HL + BC
	ld (ix+012h),l		;706c   ; guarda Y de donde cuelga
	ld (ix+013h),h		;706f   ; guarda Y de donde cuelga, byte alto
	ret			;7072   ; fin de mueve_el_ancla_en_y
el_arma_ha_dado:		; Se deshace, con su ruido
	push ix		;7073   ; guarda IX mientras llama a chispa
	push iy		;7075   ; IY pasa a IX
	pop ix		;7077   ; y ya esta en IX
	call chispa		;7079   ; deja de ser lo que era
	pop ix		;707c   ; IX otra vez: al dar, o al recibir
	ld hl,08f77h		;707e   ; al dar, o al recibir
	jp pon_efecto_libre		;7081   ; en el primer canal callado
se_hace_humo:		; Con el ruido de la explosion
	push hl			;7084   ; guarda HL mientras llama a pon_efecto_libre
	ld hl,08f29h		;7085   ; al deshacerse alguien
	call pon_efecto_libre		;7088   ; en el primer canal callado
	pop hl			;708b   ; HL otra vez: tipo: 6
	ld (ix+005h),006h		;708c   ; tipo: 6
	xor a			;7090   ; A a cero, para postura
	ld (ix+004h),a		;7091   ; guarda postura
	ld (ix+002h),a		;7094   ; guarda estado
	ld (ix+00bh),a		;7097   ; guarda velocidad en X
	ld (ix+00ch),0fch		;709a   ; velocidad en Y: 0xFC
	set 1,(ix+001h)		;709e   ; pone la marca: no mira obstaculos
	ret			;70a2   ; fin de se_hace_humo
chispa:		; Deja de ser lo que era
	ld (ix+005h),006h		;70a3   ; tipo: 6
	ld (ix+004h),005h		;70a7   ; postura: 5
	ld (ix+002h),001h		;70ab   ; estado: 1
	ret			;70af   ; fin de chispa
humo_que_sube:		; Con dos trozos
	ld hl,04c6bh		;70b0   ; de que cuelga
humo_colgado:		; De HL
	call se_hace_humo		;70b3   ; con el ruido de la explosion
	ld de,00010h		;70b6   ; cuanto se aparta en X: 0x0010
	ld bc,00018h		;70b9   ; cuanto se aparta en Y: 0x0018
	jp cuelga_de		;70bc   ; guarda de donde cuelga, y se aparta DE y BC
muere_el_heroe:		; Todo se para
	ld ix,0941ah		;70bf   ; la ficha del heroe
muere_esta_ficha:		; Todo se para
	call se_hace_humo		;70c3   ; con el ruido de la explosion
	ld (ix+010h),a		;70c6   ; guarda su segunda cuenta
	ld (ix+005h),005h		;70c9   ; tipo: 5
	ld a,0ffh		;70cd   ; 0xFF, para se deja a medias la vuelta por las fichas
	ld (0900fh),a		;70cf   ; guarda se deja a medias la vuelta por las fichas
	ld de,0ffe0h		;70d2   ; cuanto se aparta en X: 0xFFE0
	ld bc,0ffe0h		;70d5   ; cuanto se aparta en Y: 0xFFE0
	ld hl,04c4dh		;70d8   ; de que cuelga
	jp cuelga_de		;70db   ; guarda de donde cuelga, y se aparta DE y BC
revienta_todo:		; El reloj de arena: limpia la pantalla
	ld hl,(09421h)		;70de   ; la Y del heroe
	ld (ix+007h),l		;70e1   ; guarda Y
	ld (ix+008h),h		;70e4   ; guarda Y, byte alto
	ld hl,04c60h		;70e7   ; de que cuelga
	call humo_colgado		;70ea   ; de HL
	ld (ix+00fh),000h		;70ed   ; su primera cuenta, a cero
	ld (ix+010h),000h		;70f1   ; su segunda cuenta, a cero
	ld (ix+002h),002h		;70f5   ; estado: 2
	ld b,00ch		;70f9   ; 12 vueltas
	ld ix,09432h		;70fb   ; las fichas de los demas
mira_uno_a_uno:		; Los doce
	push bc			;70ff   ; guarda BC mientras llama a rutina_al_reventar
	push ix		;7100   ; guarda IX mientras llama a rutina_al_reventar
	bit 7,(ix+000h)		;7102   ; en uso?
	jr z,mira_uno_a_uno_1		;7106   ; no: adelante, a 0x710E
	ld c,(ix+005h)		;7108   ; tipo
	call rutina_al_reventar		;710b   ; segun el tipo
mira_uno_a_uno_1:
	pop ix		;710e   ; IX otra vez, como en 0x7100
	ld bc,00018h		;7110   ; 24: para sumarlo
	add ix,bc		;7113   ; IX, 24 mas: a lo que sigue
	pop bc			;7115   ; BC otra vez, como en 0x70FF
	djnz mira_uno_a_uno		;7116   ; repite desde 0x70FF, 12 vueltas: en uso
	ret			;7118   ; fin de mira_uno_a_uno

; ----------------------------------------------------------------------
; DATOS revientan: Tipo y rutina: lo que pasa a cada uno con el reloj de arena
;   0x7119..0x7126  (13 bytes)
DATA_revientan:
	defb 00bh,0b0h,070h,011h,040h,071h,015h,040h,071h,019h,040h,071h,000h	; 7119  ..p.@q.@q.@q.

; ======================================================================
; CODIGO 0x7126..0x7598  (1138 bytes)
; ======================================================================


rutina_al_reventar:		; Segun el tipo
	ld iy,07119h		;7126   ; tipo y rutina
rutina_al_reventar_1:
	ld a,(iy+000h)		;712a   ; un tipo
	or a			;712d   ; un tipo: es cero?
	ret z			;712e   ; sale de rutina_al_reventar si es cero: un tipo
	cp c			;712f   ; un tipo, contra C
	jr z,rutina_al_reventar_2		;7130   ; si: adelante, a 0x7139: su rutina
	ld de,00003h		;7132   ; 3: para sumarlo
	add iy,de		;7135   ; IY, 3 mas: a lo que sigue
	jr rutina_al_reventar_1		;7137   ; atras, a 0x712A: un tipo
rutina_al_reventar_2:
	ld l,(iy+001h)		;7139   ; su rutina
	ld h,(iy+002h)		;713c   ; su rutina, byte alto
	jp (hl)			;713f   ; salta a donde diga HL
revienta_al_de_la_tanda:		; Humo, y uno menos
	call humo_que_sube		;7140   ; con dos trozos
	jp uno_menos_del_grupo		;7143   ; descuenta en quien lo solto
musica_de_peligro:		; Suenan las tres voces
	ld hl,08fa1h		;7146   ; cuando sale alguien, canal A
	ld de,08fb1h		;7149   ; cuando sale alguien, canal B
	ld bc,08fc1h		;714c
	jp pon_musica		;714f   ; HL, DE y BC, las tres partituras
entra_en_otro_nivel:		; Si la zona ha cambiado, el letrero de nivel
	call ha_cambiado_de_zona		;7152   ; acarreo si el obstaculo que pisa lleva a otra zona
	ret nc			;7155   ; sale de entra_en_otro_nivel si ha_cambiado_de_zona vuelve con NC
	push ix		;7156   ; guarda IX mientras llama a empieza_el_nivel
	call empieza_el_nivel		;7158   ; quita a todos y saca el letrero de LEVEL con su numero
	pop ix		;715b   ; IX otra vez, como en 0x7156
	ret			;715d   ; fin de entra_en_otro_nivel
ha_cambiado_de_zona:		; Acarreo si el obstaculo que pisa lleva a otra zona
	ld e,a			;715e
	and 0f0h		;715f   ; A: solo los bits de 0xF0
	and c			;7161
	ret z			;7162   ; sale de ha_cambiado_de_zona si es cero
	ld a,e			;7163
	and 00fh		;7164   ; A: solo los bits de 0x0F
	ld bc,(095e8h)		;7166   ; la zona del nivel
	cp c			;716a   ; A, contra la zona del nivel, byte bajo
	ret z			;716b   ; sale de ha_cambiado_de_zona si es igual
	ld (095e8h),a		;716c   ; guarda la zona del nivel
	ld a,c			;716f   ; la zona del nivel, byte bajo, a A
	ld (095e9h),a		;7170   ; guarda la zona de los que se quedan
	scf			;7173   ; acarreo: ha_cambiado_de_zona dice que no
	ret			;7174   ; sale con acarreo de ha_cambiado_de_zona
trampilla:		; Se cae por ella al nivel que diga
	call ha_cambiado_de_zona		;7175   ; acarreo si el obstaculo que pisa lleva a otra zona
	ret nc			;7178   ; sale de trampilla si ha_cambiado_de_zona vuelve con NC
	ld a,0e8h		;7179
	call suma_a_la_x		;717b   ; A, con su signo
	set 1,(ix+001h)		;717e   ; pone la marca: no mira obstaculos
	res 6,(ix+001h)		;7182   ; quita la marca: pisa suelo
	jp dispara_en_el_aire_1		;7186   ; adelante, a 0x7511: estado: 3
toca_al_heroe:		; Acarreo si la ficha IX lo toca
	ld a,(095eah)		;7189   ; si nadie toca al heroe: no lo enciende ninguna rutina
	or a			;718c   ; si nadie toca al heroe: es cero?
	ret nz			;718d   ; sale de toca_al_heroe si no es cero: si nadie toca al heroe
	ld a,(0941ch)		;718e   ; el estado del heroe
	cp 001h		;7191   ; el estado del heroe: agachado?
	jr nz,toca_con_el_cuerpo		;7193   ; no: sin agacharse
	ld hl,(09421h)		;7195   ; la Y del heroe
	push hl			;7198   ; guarda HL mientras llama a toca_con_el_cuerpo
	ld de,0000ch		;7199   ; 12: para sumarlo
	add hl,de			;719c   ; la Y del heroe + 12: para sumarlo
	ld (09421h),hl		;719d   ; guarda la Y del heroe
	call toca_con_el_cuerpo		;71a0   ; sin agacharse
	pop hl			;71a3   ; HL otra vez: la Y del heroe
	ld (09421h),hl		;71a4   ; guarda la Y del heroe
	ret			;71a7   ; fin de toca_al_heroe
toca_con_el_cuerpo:		; Sin agacharse
	ld bc,(049c9h)		;71a8   ; alto y ancho de cada tipo, para los choques
	ld iy,0941ah		;71ac   ; la ficha del heroe
	jr se_tocan		;71b0   ; acarreo si las dos fichas se cortan
le_da_un_arma:		; Acarreo si una de las cuatro toca a IX
	ld b,004h		;71b2   ; 4 vueltas
	ld iy,09552h		;71b4   ; las fichas de las armas que vuelan
le_da_un_arma_1:
	bit 7,(iy+000h)		;71b8   ; en uso?
	jr z,le_da_un_arma_2		;71bc   ; no: adelante, a 0x71CF
	ld a,(iy+005h)		;71be   ; tipo
	cp 001h		;71c1   ; tipo: un arma lanzada?
	jr nz,le_da_un_arma_2		;71c3   ; no: adelante, a 0x71CF
	push bc			;71c5   ; guarda BC mientras llama a se_tocan
	ld bc,(049cbh)		;71c6
	call se_tocan		;71ca   ; acarreo si las dos fichas se cortan
	pop bc			;71cd   ; BC otra vez, como en 0x71C5
	ret c			;71ce   ; sale de le_da_un_arma si hay acarreo: acarreo si las dos fichas se cortan
le_da_un_arma_2:
	ld de,00018h		;71cf   ; 24: para sumarlo
	add iy,de		;71d2   ; IY, 24 mas: a lo que sigue
	djnz le_da_un_arma_1		;71d4   ; repite desde 0x71B8, 4 vueltas: en uso
	or a			;71d6   ; sin acarreo; Z si A es cero
	ret			;71d7   ; fin de le_da_un_arma
se_tocan:		; Acarreo si las dos fichas se cortan
	push bc			;71d8   ; guarda BC mientras llama a medidas_de_la_ficha
	call medidas_de_la_ficha		;71d9   ; ancho y alto para chocar
	pop bc			;71dc   ; BC otra vez: ancho del que se mira
	push bc			;71dd   ; guarda BC mientras llama a se_tocan_en_x
	ld c,b			;71de
	ld a,(09017h)		;71df   ; ancho del que se mira
	call se_tocan_en_x		;71e2   ; acarreo si los dos anchos se cortan
	pop bc			;71e5   ; BC otra vez: alto del que se mira
	ret nc			;71e6   ; sale de se_tocan si no hay acarreo: acarreo si los dos anchos se cortan
	ld a,(09016h)		;71e7   ; alto del que se mira
	jp se_tocan_en_y		;71ea   ; acarreo si los dos altos se cortan
golpe_del_brazo:		; Hiere si esta fuera
	ld a,(ix+004h)		;71ed   ; postura
	cp 004h		;71f0   ; postura: 4?
	ret nz			;71f2   ; sale de golpe_del_brazo si no es igual (postura)
	call toca_al_heroe		;71f3   ; acarreo si la ficha IX lo toca
	ret nc			;71f6   ; sale de golpe_del_brazo si toca_al_heroe vuelve con NC
	ld c,004h		;71f7   ; cuanta: 4
	call quita_energia		;71f9   ; C
	ld hl,04bceh		;71fc   ; lo que suelta
	call suelta_esto		;71ff   ; suelta lo que diga HL, en un hueco de los normales
	jp nc,el_arma_ha_dado		;7202   ; no: se deshace, con su ruido
	ret			;7205   ; fin de golpe_del_brazo
vida_del_encapuchado:		; El jefe del final
	call toca_al_heroe		;7206   ; acarreo si la ficha IX lo toca
	jr nc,vida_del_jefe_final		;7209   ; no: hace falta el arma 3
	ld c,001h		;720b   ; cuanta: 1
	call quita_energia		;720d   ; C
vida_del_jefe_final:		; Hace falta el arma 3
	ld b,003h		;7210
	call hace_falta_el_arma		;7212   ; B, la clase
	ld a,(ix+005h)		;7215   ; tipo
	cp 013h		;7218   ; tipo: el encapuchado?
	ret z			;721a   ; sale de vida_del_jefe_final si es igual (tipo)
	ld a,(095f3h)		;721b   ; los objetos cogidos
	cp 005h		;721e   ; los objetos cogidos: 5?
	ret z			;7220   ; sale de vida_del_jefe_final si es igual (los objetos cogidos)
	ld a,006h		;7221   ; 6, para los objetos cogidos
	ld (095f3h),a		;7223   ; guarda los objetos cogidos
	ld (ix+011h),080h		;7226   ; lo que suelta y cuantos quedan: 0x80
	ld ix,0941ah		;722a   ; la ficha del heroe
	ld (ix+011h),080h		;722e   ; lo que suelta y cuantos quedan: 0x80
	jp humo_que_sube		;7232   ; con dos trozos
vida_del_ogro:		; Hace falta el arma 2
	call toca_al_heroe		;7235   ; acarreo si la ficha IX lo toca
	jr nc,vida_del_ogro_1		;7238   ; no: adelante, a 0x723F: B, la clase
	ld c,004h		;723a   ; cuanta: 4
	jp quita_energia		;723c   ; C
vida_del_ogro_1:
	ld b,002h		;723f
	ld a,010h		;7241
	ld (049e3h),a		;7243
	call hace_falta_el_arma		;7246   ; B, la clase
	ld a,048h		;7249
	ld (049e3h),a		;724b
	ret			;724e   ; fin de vida_del_ogro
vida_de_la_bola:		; Hiere, y no muere
	call toca_al_heroe		;724f   ; acarreo si la ficha IX lo toca
	ret nc			;7252   ; sale de vida_de_la_bola si toca_al_heroe vuelve con NC
	ld c,004h		;7253   ; cuanta: 4
	jp quita_energia		;7255   ; C
hace_falta_el_arma:		; B, la clase; si no, nada
	push bc			;7258   ; guarda BC mientras llama a le_da_un_arma
	call le_da_un_arma		;7259   ; acarreo si una de las cuatro toca a IX
	pop bc			;725c   ; BC otra vez: el arma del heroe
	ret nc			;725d   ; sale de hace_falta_el_arma si no hay acarreo: acarreo si una de las cuatro toca a IX
	ld a,(095efh)		;725e   ; el arma del heroe
	cp b			;7261   ; el arma del heroe, contra B
	ret nz			;7262   ; sale de hace_falta_el_arma si no es igual (el arma del heroe)
	call el_arma_ha_dado		;7263   ; se deshace, con su ruido
	call uno_menos_de_la_tanda		;7266   ; descuenta uno de los que salen seguidos
	ret z			;7269   ; sale de hace_falta_el_arma si uno_menos_de_la_tanda vuelve con Z
	ld hl,00000h		;726a
	ld (095f0h),hl		;726d   ; guarda tope por la izquierda: ya no se vuelve atras
	ld (ix+011h),a		;7270   ; guarda lo que suelta y cuantos quedan
	call humo_que_sube		;7273   ; con dos trozos
	ld c,00ah		;7276   ; centenas: 0x0A
	jp suma_puntos		;7278   ; C centenas
vida_del_duende:		; De frente, su escudo lo para
	call toca_al_heroe		;727b   ; acarreo si la ficha IX lo toca
	ld c,001h		;727e
	jp c,quita_energia		;7280   ; si: C
	ld a,(ix+016h)		;7283   ; la cadena de la que cuelga
	or a			;7286   ; la cadena de la que cuelga: es cero?
	jr nz,vida_del_arquero		;7287   ; no: muere con unas cuantas
	call le_da_un_arma		;7289   ; acarreo si una de las cuatro toca a IX
	ret nc			;728c   ; sale de vida_del_duende si le_da_un_arma vuelve con NC
	ld a,(ix+001h)		;728d   ; marcas de lado
	xor (iy+001h)		;7290   ; marcas de lado
	bit 2,a		;7293   ; mira a la izquierda?
	jp nz,el_arma_ha_dado		;7295   ; si: se deshace, con su ruido
	call uno_de_vida_menos		;7298   ; acarreo si se acaba
	ret nc			;729b   ; sale de vida_del_duende si uno_de_vida_menos vuelve con NC
	ld c,002h		;729c   ; centenas: 2
	call suma_puntos		;729e   ; C centenas
	jp uno_menos_del_grupo		;72a1   ; descuenta en quien lo solto
vida_del_arquero:		; Muere con unas cuantas
	call muere_a_golpes		;72a4   ; acarreo si se acaba
	ret nc			;72a7   ; sale de vida_del_arquero si muere_a_golpes vuelve con NC
	jp uno_menos_del_grupo		;72a8   ; descuenta en quien lo solto
vida_del_caballero:		; Empuja al heroe
	call toca_al_heroe		;72ab   ; acarreo si la ficha IX lo toca
	jr nc,vida_del_arquero		;72ae   ; no: muere con unas cuantas
	ld a,(0941ch)		;72b0   ; el estado del heroe
	cp 004h		;72b3   ; el estado del heroe: 4?
	ret z			;72b5   ; sale de vida_del_caballero si es igual (el estado del heroe)
	ld c,004h		;72b6   ; cuanta: 4
	call quita_energia		;72b8   ; C
	call lo_empuja		;72bb   ; hacia el lado contrario
	push iy		;72be   ; IY pasa a IX
	pop ix		;72c0   ; y ya esta en IX
	res 3,(ix+001h)		;72c2   ; quita la marca: ya ha empezado
	ld (ix+002h),004h		;72c6   ; estado: 4
	jp heroe_golpeado		;72ca   ; sale despedido
vida_del_perro:		; Hiere poco
	call toca_al_heroe		;72cd   ; acarreo si la ficha IX lo toca
	ld c,001h		;72d0
	jp c,quita_energia		;72d2   ; si: C
muere_a_golpes:		; Acarreo si se acaba
	call le_da_un_arma		;72d5   ; acarreo si una de las cuatro toca a IX
	ret nc			;72d8   ; sale de muere_a_golpes si le_da_un_arma vuelve con NC
uno_de_vida_menos:		; Acarreo si se acaba
	call el_arma_ha_dado		;72d9   ; se deshace, con su ruido
	or a			;72dc   ; sin acarreo
	dec (ix+006h)		;72dd   ; los golpes que aguanta, o cuantos tiene fuera, uno menos
	ret nz			;72e0   ; sale de uno_de_vida_menos si no es cero: los golpes que aguanta
	call humo_que_sube		;72e1   ; con dos trozos
	ld c,002h		;72e4   ; centenas: 2
	call suma_puntos		;72e6   ; C centenas
	scf			;72e9   ; acarreo: uno_de_vida_menos dice que no
	ret			;72ea   ; sale con acarreo de uno_de_vida_menos
cosa_mala_o_explosion:		; El reloj de arena revienta a todos; si ya se ha vuelto frasco, hiere
	call toca_al_heroe		;72eb   ; acarreo si la ficha IX lo toca
	ret nc			;72ee   ; sale de cosa_mala_o_explosion si toca_al_heroe vuelve con NC
	ld c,008h		;72ef
	ld a,(ix+004h)		;72f1   ; postura
	or a			;72f4   ; postura: es cero?
	jp nz,quita_energia		;72f5   ; no: C
	ld hl,08fd1h		;72f8   ; el reloj de arena
	call pon_efecto_libre		;72fb   ; en el primer canal callado
	ld c,001h		;72fe   ; centenas: 1
	call suma_puntos		;7300   ; C centenas
	jp revienta_todo		;7303   ; el reloj de arena
coge_el_objeto:		; Uno mas de los seis
	call toca_al_heroe		;7306   ; acarreo si la ficha IX lo toca
	ret nc			;7309   ; sale de coge_el_objeto si toca_al_heroe vuelve con NC
	set 2,(ix+000h)		;730a   ; pone la marca: hay que quitarla
	ld c,0f8h		;730e   ; cuanta: 0xF8
	call quita_energia		;7310   ; C
	call sonido_de_coger		;7313   ; suena en dos voces
	ld c,001h		;7316   ; centenas: 1
	call suma_puntos		;7318   ; C centenas
	jp pinta_el_objeto		;731b   ; uno mas de los seis
coge_la_cosa:		; Energia y puntos; si ya se ha vuelto frasco, los quita
	call toca_al_heroe		;731e   ; acarreo si la ficha IX lo toca
	ret nc			;7321   ; sale de coge_la_cosa si toca_al_heroe vuelve con NC
	set 2,(ix+000h)		;7322   ; pone la marca: hay que quitarla
	ld b,084h		;7326
	ld c,008h		;7328
	ld a,(ix+004h)		;732a   ; postura
	or a			;732d   ; postura: es cero?
	jr nz,coge_la_cosa_1		;732e   ; no: adelante, a 0x7337: C
	call sonido_de_coger		;7330   ; suena en dos voces
	ld c,0f4h		;7333   ; cuanta: 0xF4
	ld b,002h		;7335
coge_la_cosa_1:
	push bc			;7337   ; guarda BC mientras llama a quita_energia
	call quita_energia		;7338   ; C
	pop bc			;733b   ; BC otra vez, como en 0x7337
	ld c,b			;733c   ; centenas para suma_puntos
	jp suma_puntos		;733d   ; C centenas
sonido_de_coger:		; Suena en dos voces
	ld hl,08f83h		;7340   ; al coger algo
	call pon_efecto_libre		;7343   ; en el primer canal callado
	ld hl,08f8fh		;7346   ; al coger algo, la otra voz
	jp pon_efecto_libre		;7349   ; en el primer canal callado
hiere_y_se_deshace:		; Flechas y bastones
	ld c,004h		;734c
	push bc			;734e   ; guarda BC mientras llama a toca_al_heroe
	call toca_al_heroe		;734f   ; acarreo si la ficha IX lo toca
	pop bc			;7352   ; BC otra vez: deja de ser lo que era
	ret nc			;7353   ; sale de hiere_y_se_deshace si no hay acarreo: acarreo si la ficha IX lo toca
	call chispa		;7354   ; deja de ser lo que era
	jr quita_energia		;7357   ; C
quita_energia:		; C; si se acaba, muere
	ld a,(095f2h)		;7359   ; la energia
	sub c			;735c   ; la energia - cuanta: 4
	bit 7,a		;735d   ; bit 7 de la energia - cuanta: 4?
	jp nz,muere_el_heroe		;735f   ; si: todo se para
	bit 7,c		;7362   ; bit 7 de cuanta: 4?
	jr z,quita_energia_1		;7364   ; no: adelante, a 0x7372: la energia
	cp 030h		;7366   ; la energia - cuanta: 4: 0x30?
	jr c,quita_energia_1		;7368   ; si: adelante, a 0x7372: la energia
	ld a,030h		;736a   ; 0x30, para la energia
	ld (095f2h),a		;736c   ; guarda la energia
	jp pinta_la_energia		;736f   ; la raya, de derecha a izquierda
quita_energia_1:
	ld (095f2h),a		;7372   ; guarda la energia
	ld hl,08f77h		;7375   ; al dar, o al recibir
	call pon_efecto_libre		;7378   ; en el primer canal callado
	jp pinta_la_energia		;737b   ; la raya, de derecha a izquierda
suma_puntos:		; C centenas; con el bit 7, las resta
	ld hl,(095f6h)		;737e   ; los puntos
	ld b,000h		;7381   ; B a cero: solo cuenta C
	bit 7,c		;7383   ; bit 7 de centenas: 0x0A?
	jr nz,suma_puntos_1		;7385   ; si: adelante, a 0x738A
	add hl,bc			;7387   ; los puntos + BC
	jr suma_puntos_2		;7388   ; adelante, a 0x7394: los puntos
suma_puntos_1:
	res 7,c		;738a   ; quita el bit 7 de centenas: 0x0A
	or a			;738c   ; sin acarreo, para restar bien
	sbc hl,bc		;738d   ; los puntos - BC
	jr nc,suma_puntos_2		;738f   ; no: adelante, a 0x7394: los puntos
	ld hl,00000h		;7391
suma_puntos_2:
	ld (095f6h),hl		;7394   ; guarda los puntos
	ld de,(095f8h)		;7397   ; el record
	or a			;739b   ; sin acarreo, para restar bien
	sbc hl,de		;739c   ; HL - el record
	jp c,pinta_los_puntos		;739e   ; si: los puntos y el record
	ld hl,(095f6h)		;73a1   ; los puntos
	ld (095f8h),hl		;73a4   ; guarda el record
	jp pinta_los_puntos		;73a7   ; los puntos y el record
el_heroe:		; Mira en que puerta esta; si se cae, muere
	ld de,(09421h)		;73aa   ; la Y del heroe
	bit 7,d		;73ae   ; bit 7 de la Y del heroe, byte alto?
	jp nz,mira_las_puertas		;73b0   ; si: si topa con una, hace lo suyo
	ld hl,00090h		;73b3
	sbc hl,de		;73b6   ; HL - la Y del heroe
	jp nc,mira_las_puertas		;73b8   ; no: si topa con una, hace lo suyo
	jp empieza_el_nivel		;73bb   ; quita a todos y saca el letrero de LEVEL con su numero
heroe_en_pie:		; Disparo, salto, agacharse, andar
	res 3,(ix+001h)		;73be   ; quita la marca: ya ha empezado
heroe_en_pie_2:		; Disparo, salto, agacharse, andar
	ld a,(0900dh)		;73c2   ; las teclas de ahora
	or a			;73c5   ; las teclas de ahora: es cero?
	jr z,heroe_quieto		;73c6   ; si: se queda quieto, y cae si no hay suelo
	bit 4,a		;73c8   ; disparo?
	jp nz,dispara_de_pie		;73ca   ; si: tira el arma
	bit 1,a		;73cd   ; abajo?
	jp nz,heroe_agachado		;73cf   ; si: agachado, y puede disparar
	bit 0,a		;73d2   ; arriba?
	jp nz,heroe_salta		;73d4   ; si: coge impulso y sube
	bit 3,a		;73d7   ; derecha?
	jp nz,anda_a_la_derecha		;73d9   ; si: mira hacia alli
	bit 2,a		;73dc   ; izquierda?
	jp nz,anda_a_la_izquierda		;73de   ; si: mira hacia alli
heroe_quieto:		; Se queda quieto, y cae si no hay suelo
	xor a			;73e1   ; A a cero, para lo que avanza al saltar: 0 parado, 3 andando
	ld (095edh),a		;73e2   ; guarda lo que avanza al saltar: 0 parado, 3 andando
	bit 6,(ix+001h)		;73e5   ; pisa suelo?
	jp z,dispara_en_el_aire_1		;73e9   ; no: adelante, a 0x7511: estado: 3
	ld c,001h		;73ec   ; 1, para postura
	bit 2,(ix+001h)		;73ee   ; mira a la izquierda?
	jr z,heroe_quieto_1		;73f2   ; no: adelante, a 0x73F6: postura
	ld c,005h		;73f4   ; 5, para postura
heroe_quieto_1:
	ld (ix+004h),c		;73f6   ; guarda postura
	jp mira_losetas		;73f9   ; con que ha topado, en los bits altos de +1
anda_a_la_derecha:		; Mira hacia alli
	res 2,(ix+001h)		;73fc   ; quita la marca: mira a la izquierda
	jr anda		;7400   ; hasta el borde
anda_a_la_izquierda:		; Mira hacia alli
	set 2,(ix+001h)		;7402   ; pone la marca: mira a la izquierda
	jr anda		;7406   ; hasta el borde
anda:		; Hasta el borde; sube las escaleras
	ld a,003h		;7408   ; 3, para lo que avanza al saltar: 0 parado, 3 andando
	ld (095edh),a		;740a   ; guarda lo que avanza al saltar: 0 parado, 3 andando
	ld iy,04b3fh		;740d   ; cuanto dura cada postura, y de cual a cual, mirando a cada lado
	call anda_hasta_el_borde		;7411   ; Y cae si se acaba el suelo
	call c,sube_el_escalon		;7414   ; si es bajo
	bit 0,(ix+004h)		;7417   ; mira el bit 0: postura
	ret z			;741b   ; sale de anda si es cero: Y cae si se acaba el suelo
	ld hl,08f38h		;741c   ; un paso del heroe
	jp pon_efecto_libre		;741f   ; en el primer canal callado
dispara_de_pie:		; Tira el arma
	ld iy,04b5ah		;7422   ; cuanto dura cada postura, y de cual a cual, mirando a cada lado
tira_el_arma:		; Si queda hueco para otra
	push iy		;7426   ; guarda IY mientras llama a pon_el_arma
	call pon_el_arma		;7428   ; de la clase que tenga
	pop iy		;742b   ; IY otra vez: solo la postura
	ret c			;742d   ; sale de tira_el_arma si hay acarreo: de la clase que tenga
	call anima_quieto		;742e   ; solo la postura
	or a			;7431   ; sin acarreo; Z si A es cero
	ret			;7432   ; fin de tira_el_arma
pon_el_arma:		; De la clase que tenga
	ld a,(095efh)		;7433   ; el arma del heroe
	or a			;7436   ; el arma del heroe: es cero?
	jr z,pon_el_arma_2		;7437   ; si: adelante, a 0x746C
	ld hl,04b64h		;7439   ; lo que suelta
	bit 2,(ix+001h)		;743c   ; mira a la izquierda?
	jr z,pon_el_arma_1		;7440   ; no: adelante, a 0x7445: las fichas de las armas que vuelan
	ld hl,04b6ah		;7442   ; lo que suelta
pon_el_arma_1:
	ld b,004h		;7445   ; cuantas fichas hay: 4
	ld iy,09552h		;7447   ; las fichas de las armas que vuelan
	call suelta_algo		;744b   ; crea una ficha en un hueco de los que hay desde IY
	ret c			;744e   ; sale de pon_el_arma si suelta_algo vuelve con C
	ld a,(ix+001h)		;744f   ; marcas de lado
	ld (iy+001h),a		;7452   ; guarda marcas de lado
	set 1,(iy+000h)		;7455   ; pone la marca: no se guarda al salir
	ld (09427h),iy		;7459   ; guarda el arma que acaba de salir
	ld a,(095efh)		;745d   ; el arma del heroe
	dec a			;7460   ; el arma del heroe - 1
	ld (iy+002h),a		;7461   ; guarda estado
	ld hl,08f49h		;7464   ; al lanzar el arma
	call pon_efecto_libre		;7467   ; en el primer canal callado
	or a			;746a   ; sin acarreo; Z si A es cero
	ret			;746b   ; fin de pon_el_arma
pon_el_arma_2:
	scf			;746c   ; acarreo: pon_el_arma dice que no
	ret			;746d   ; sale con acarreo de pon_el_arma
heroe_agachado:		; Agachado, y puede disparar
	ld (ix+002h),001h		;746e   ; estado: 1
	ld iy,04b4ah		;7472   ; cuanto dura cada postura, y de cual a cual, mirando a cada lado
	call anima_quieto		;7476   ; solo la postura
	call gira		;7479   ; segun el mando
	bit 4,a		;747c   ; bit 4 de las teclas?
	jr nz,heroe_agachado_1		;747e   ; si: adelante, a 0x7488: cuanto dura cada postura
	bit 1,a		;7480   ; bit 1 de las teclas?
	ret nz			;7482   ; sale de heroe_agachado si no es cero
	ld (ix+002h),000h		;7483   ; estado, a cero
	ret			;7487   ; fin de heroe_agachado
heroe_agachado_1:
	ld iy,04b5fh		;7488   ; cuanto dura cada postura, y de cual a cual, mirando a cada lado
	call tira_el_arma		;748c   ; si queda hueco para otra
	ret c			;748f   ; sale de heroe_agachado si tira_el_arma vuelve con C
	ld iy,(09427h)		;7490   ; el arma que acaba de salir
	ld (iy+00ch),000h		;7494   ; velocidad en Y, a cero
	ld (iy+016h),0ffh		;7498   ; la cadena de la que cuelga: 0xFF
	ld l,(iy+007h)		;749c   ; Y
	ld h,(iy+008h)		;749f   ; Y, byte alto
	ld de,00008h		;74a2   ; 8: para sumarlo
	add hl,de			;74a5   ; HL + 8: para sumarlo
	ld (iy+007h),l		;74a6   ; guarda Y
	ld (iy+008h),h		;74a9   ; guarda Y, byte alto
	ret			;74ac   ; fin de heroe_agachado
gira:		; Segun el mando
	ld a,(0900dh)		;74ad   ; las teclas de ahora
	bit 3,a		;74b0   ; derecha?
	jr z,gira_1		;74b2   ; no: adelante, a 0x74B9: pone la marca: mira a la izquierda
	res 2,(ix+001h)		;74b4   ; quita la marca: mira a la izquierda
	ret			;74b8   ; fin de gira
gira_1:
	bit 2,a		;74b9   ; izquierda?
	ret z			;74bb   ; sale de gira si es cero
	set 2,(ix+001h)		;74bc   ; pone la marca: mira a la izquierda
	ret			;74c0   ; fin de gira
heroe_salta:		; Coge impulso y sube
	ld iy,04b4ah		;74c1   ; cuanto dura cada postura, y de cual a cual, mirando a cada lado
	bit 7,(ix+016h)		;74c5   ; mira el bit 7: la cadena de la que cuelga
	jr nz,heroe_salta_1		;74c9   ; no: adelante, a 0x74D7: las posturas del salto y lo que avanza
	ld (ix+002h),002h		;74cb   ; estado: 2
	call anima_quieto		;74cf   ; solo la postura
	set 7,(ix+016h)		;74d2   ; pone el bit 7: la cadena de la que cuelga
	ret			;74d6   ; fin de heroe_salta
heroe_salta_1:
	ld iy,04b4fh		;74d7   ; las posturas del salto y lo que avanza
	ld (iy+00ah),010h		;74db   ; X, byte alto: 0x10
	ld a,(095edh)		;74df   ; lo que avanza al saltar: 0 parado, 3 andando
	or a			;74e2   ; lo que avanza al saltar: 0 parado, 3 andando: es cero?
	jr nz,heroe_salta_2		;74e3   ; no: adelante, a 0x74E9: sube por su curva y cae al suelo
	ld (iy+00ah),000h		;74e5   ; X, byte alto, a cero
heroe_salta_2:
	ld c,003h		;74e9   ; lo que dura la subida: 3
	call salta_con_curva		;74eb   ; sube por su curva y cae al suelo
	jr nc,dispara_en_el_aire		;74ee   ; no: lo mismo que de pie
	res 7,(ix+016h)		;74f0   ; quita el bit 7: la cadena de la que cuelga
heroe_salta_3:
	ld a,(04b4bh)		;74f4   ; lo que sube el heroe
	bit 2,(ix+001h)		;74f7   ; mira a la izquierda?
	jr z,heroe_salta_4		;74fb   ; no: adelante, a 0x7500: postura
	ld a,(04b4dh)		;74fd   ; lo que sube el heroe corriendo
heroe_salta_4:
	ld (ix+004h),a		;7500   ; guarda postura
	ld (ix+002h),000h		;7503   ; estado, a cero
	ret			;7507   ; fin de heroe_salta
dispara_en_el_aire:		; Lo mismo que de pie
	ld a,(0900dh)		;7508   ; las teclas de ahora
	bit 4,a		;750b   ; disparo?
	jp nz,dispara_de_pie		;750d   ; si: tira el arma
	ret			;7510   ; fin de dispara_en_el_aire
dispara_en_el_aire_1:
	ld (ix+002h),003h		;7511   ; estado: 3
	ld iy,04b3fh		;7515   ; cuanto dura cada postura, y de cual a cual, mirando a cada lado
	call anda_hasta_el_borde		;7519   ; Y cae si se acaba el suelo
	bit 6,(ix+001h)		;751c   ; pisa suelo?
	jr nz,heroe_salta_3		;7520   ; si: atras, a 0x74F4: lo que sube el heroe
	ret			;7522   ; fin de dispara_en_el_aire
heroe_golpeado:		; Sale despedido
	ld iy,04b4fh		;7523   ; las posturas del salto y lo que avanza
	ld c,002h		;7527   ; lo que dura la subida: 2
	call salta_con_curva		;7529   ; sube por su curva y cae al suelo
	ret nc			;752c   ; sale de heroe_golpeado si salta_con_curva vuelve con NC
	ld a,010h		;752d   ; 0x10, para lo que dura el empujon de un golpe
	ld (04b59h),a		;752f   ; lo que dura el empujon de un golpe
	ld (ix+002h),000h		;7532   ; estado, a cero
	ret			;7536   ; fin de heroe_golpeado
lo_empuja:		; Hacia el lado contrario
	ld a,(ix+001h)		;7537   ; marcas de lado
	xor (iy+001h)		;753a   ; X de la izquierda, byte alto
	bit 2,a		;753d   ; mira a la izquierda?
	ret z			;753f   ; sale de lo_empuja si es cero: X de la izquierda, byte alto
	ld a,0f0h		;7540   ; 0xF0, para lo que dura el empujon de un golpe
	ld (04b59h),a		;7542   ; lo que dura el empujon de un golpe
	ret			;7545   ; fin de lo_empuja
sube_el_escalon:		; Si es bajo
	call alto_del_escalon		;7546   ; acarreo si es demasiado
	ret c			;7549   ; sale de sube_el_escalon si alto_del_escalon vuelve con C
	call sube_bc		;754a   ; puntos hacia arriba
	ld a,008h		;754d
	call avanza_ocho		;754f   ; hacia donde mira
	or a			;7552   ; sin acarreo; Z si A es cero
	ret			;7553   ; fin de sube_el_escalon
avanza_ocho:		; Hacia donde mira
	bit 2,(ix+001h)		;7554   ; mira a la izquierda?
	jr z,suma_a_la_x		;7558   ; no: A, con su signo
	neg		;755a   ; A, con el signo cambiado
suma_a_la_x:		; A, con su signo
	ld c,a			;755c
	call extiende_c		;755d   ; B, el signo de C
	ld l,(ix+009h)		;7560   ; X
	ld h,(ix+00ah)		;7563   ; X, byte alto
	add hl,bc			;7566   ; HL + BC
	ld (ix+009h),l		;7567   ; guarda X
	ld (ix+00ah),h		;756a   ; guarda X, byte alto
	ret			;756d   ; fin de suma_a_la_x
sube_bc:		; Puntos hacia arriba
	ld l,(ix+007h)		;756e   ; Y
	ld h,(ix+008h)		;7571   ; Y, byte alto
	sbc hl,bc		;7574   ; HL - BC
	ld (ix+007h),l		;7576   ; guarda Y
	ld (ix+008h),h		;7579   ; guarda Y, byte alto
	ret			;757c   ; fin de sube_bc
alto_del_escalon:		; Acarreo si es demasiado
	push ix		;757d   ; guarda IX: hace falta para otra cosa (la pared con que ha topado)
	ld iy,(0901bh)		;757f   ; la pared con que ha topado
	ld ix,(09019h)		;7583   ; el suelo con que ha topado
	ld a,(ix+004h)		;7587   ; postura
	sub (iy+004h)		;758a   ; postura
	ld c,a			;758d   ; postura, a C
	ld b,000h		;758e
	ld hl,0001ch		;7590
	sbc hl,bc		;7593   ; HL - BC
	pop ix		;7595   ; IX otra vez, como en 0x757D
	ret			;7597   ; fin de alto_del_escalon

; ----------------------------------------------------------------------
; DATOS cifras: Los dibujos del 0 al 9, ocho lineas cada uno
;   0x7598..0x75e8  (80 bytes)
DATA_cifras:
	defb 03ch,066h,066h,066h,066h,066h,03ch,000h,018h,038h,018h,018h,018h,018h,03ch,000h	; 7598  <fffff<..8....<.
	defb 03ch,066h,006h,01ch,030h,060h,07eh,000h,03ch,066h,006h,00ch,006h,066h,03ch,000h	; 75a8  <f..0`~.<f...f<.
	defb 066h,066h,066h,03eh,006h,006h,006h,000h,07eh,060h,07ch,006h,006h,066h,03ch,000h	; 75b8  fff>....~`|..f<.
	defb 03ch,066h,060h,07ch,066h,066h,03ch,000h,03eh,066h,00ch,00ch,018h,018h,018h,000h	; 75c8  <f`|ff<.>f......
	defb 03ch,066h,066h,03ch,066h,066h,03ch,000h,03ch,066h,066h,03eh,006h,066h,03ch,000h	; 75d8  <ff<ff<.<ff>.f<.

; ----------------------------------------------------------------------
; DATOS letras: Cuatro dibujos: la S y la C de los puntos, y los dos del HI
;   del record
;   0x75e8..0x7608  (32 bytes)
DATA_letras:
	defb 07ch,0e6h,0e0h,07ch,00eh,0ceh,07ch,000h,07ch,0e6h,0c0h,0c0h,0c0h,0e6h,07ch,000h	; 75e8  |..|..|.|.....|.
	defb 07bh,031h,031h,03fh,031h,031h,07bh,000h,0cch,080h,09eh,08ch,08ch,08ch,0deh,000h	; 75f8  {11?11{.........

; ----------------------------------------------------------------------
; DATOS obstaculos_7608: Que lista toca, cada 1024 puntos del nivel
;   0x7608..0x760a  (2 bytes)
DATA_obstaculos_7608:
	defb 00ah,076h	; 7608

; ----------------------------------------------------------------------
; DATOS lista_760A: Los obstaculos de ese trozo: 13
;   0x760a..0x7625  (27 bytes)
DATA_lista_760A:
	defb 00dh,025h,076h,02eh,076h,037h,076h,040h,076h,049h,076h,052h,076h,05bh,076h,064h	; 760a  .%v.v7v@vIvRv[vd
	defb 076h,06dh,076h,076h,076h,07fh,076h,088h,076h,091h,076h	; 761a  vmvvv.v.v.v

; ----------------------------------------------------------------------
; DATOS obstaculo_7625: X 0 a 40, Y 0 a 144, y por que lados no estorba
;   0x7625..0x762e  (9 bytes)
DATA_obstaculo_7625:
	defb 000h,000h,028h,000h,000h,000h,090h,000h,000h	; 7625  ..(......

; ----------------------------------------------------------------------
; DATOS obstaculo_762E: X 144 a 176, Y 32 a 48, y por que lados no estorba
;   0x762e..0x7637  (9 bytes)
DATA_obstaculo_762E:
	defb 090h,000h,0b0h,000h,020h,000h,030h,000h,000h	; 762e  .... .0..

; ----------------------------------------------------------------------
; DATOS obstaculo_7637: X 1096 a 1128, Y 32 a 48, y por que lados no estorba
;   0x7637..0x7640  (9 bytes)
DATA_obstaculo_7637:
	defb 048h,004h,068h,004h,020h,000h,030h,000h,000h	; 7637  H.h. .0..

; ----------------------------------------------------------------------
; DATOS obstaculo_7640: X 1464 a 1496, Y 32 a 48, y por que lados no estorba
;   0x7640..0x7649  (9 bytes)
DATA_obstaculo_7640:
	defb 0b8h,005h,0d8h,005h,020h,000h,030h,000h,000h	; 7640  .... .0..

; ----------------------------------------------------------------------
; DATOS obstaculo_7649: X 0 a 1616, Y 128 a 144, y por que lados no estorba
;   0x7649..0x7652  (9 bytes)
DATA_obstaculo_7649:
	defb 000h,000h,050h,006h,080h,000h,090h,000h,000h	; 7649  ..P......

; ----------------------------------------------------------------------
; DATOS obstaculo_7652: X 1616 a 1640, Y 120 a 144, y por que lados no estorba
;   0x7652..0x765b  (9 bytes)
DATA_obstaculo_7652:
	defb 050h,006h,068h,006h,078h,000h,090h,000h,000h	; 7652  P.h.x....

; ----------------------------------------------------------------------
; DATOS obstaculo_765B: X 1640 a 1664, Y 104 a 128, y por que lados no estorba
;   0x765b..0x7664  (9 bytes)
DATA_obstaculo_765B:
	defb 068h,006h,080h,006h,068h,000h,080h,000h,000h	; 765b  h...h....

; ----------------------------------------------------------------------
; DATOS obstaculo_7664: X 1664 a 1688, Y 88 a 112, y por que lados no estorba
;   0x7664..0x766d  (9 bytes)
DATA_obstaculo_7664:
	defb 080h,006h,098h,006h,058h,000h,070h,000h,000h	; 7664  ....X.p..

; ----------------------------------------------------------------------
; DATOS obstaculo_766D: X 1688 a 1712, Y 72 a 96, y por que lados no estorba
;   0x766d..0x7676  (9 bytes)
DATA_obstaculo_766D:
	defb 098h,006h,0b0h,006h,048h,000h,060h,000h,000h	; 766d  ....H.`..

; ----------------------------------------------------------------------
; DATOS obstaculo_7676: X 1712 a 1736, Y 56 a 80, y por que lados no estorba
;   0x7676..0x767f  (9 bytes)
DATA_obstaculo_7676:
	defb 0b0h,006h,0c8h,006h,038h,000h,050h,000h,000h	; 7676  ....8.P..

; ----------------------------------------------------------------------
; DATOS obstaculo_767F: X 1736 a 1760, Y 40 a 64, y por que lados no estorba
;   0x767f..0x7688  (9 bytes)
DATA_obstaculo_767F:
	defb 0c8h,006h,0e0h,006h,028h,000h,040h,000h,000h	; 767f  ....(.@..

; ----------------------------------------------------------------------
; DATOS obstaculo_7688: X 1760 a 1784, Y 24 a 48, y por que lados no estorba
;   0x7688..0x7691  (9 bytes)
DATA_obstaculo_7688:
	defb 0e0h,006h,0f8h,006h,018h,000h,030h,000h,000h	; 7688  ......0..

; ----------------------------------------------------------------------
; DATOS obstaculo_7691: X 1784 a 1824, Y 0 a 144, y por que lados no estorba
;   0x7691..0x769a  (9 bytes)
DATA_obstaculo_7691:
	defb 0f8h,006h,020h,007h,000h,000h,090h,000h,000h	; 7691  .. ......

; ----------------------------------------------------------------------
; DATOS obstaculos_769A: Que lista toca, cada 1024 puntos del nivel
;   0x769a..0x769c  (2 bytes)
DATA_obstaculos_769A:
	defb 09ch,076h	; 769a

; ----------------------------------------------------------------------
; DATOS lista_769C: Los obstaculos de ese trozo: 15
;   0x769c..0x76bb  (31 bytes)
DATA_lista_769C:
	defb 00fh,0bbh,076h,0c4h,076h,0cdh,076h,0d6h,076h,0dfh,076h,0e8h,076h,0f1h,076h,0fah	; 769c  ..v.v.v.v.v.v.v.
	defb 076h,003h,077h,00ch,077h,015h,077h,01eh,077h,027h,077h,030h,077h,039h,077h	; 76ac  v.w.w.w.w'w0w9w

; ----------------------------------------------------------------------
; DATOS obstaculo_76BB: X 96 a 128, Y 32 a 48, y por que lados no estorba
;   0x76bb..0x76c4  (9 bytes)
DATA_obstaculo_76BB:
	defb 060h,000h,080h,000h,020h,000h,030h,000h,000h	; 76bb  `... .0..

; ----------------------------------------------------------------------
; DATOS obstaculo_76C4: X 0 a 16, Y 0 a 144, y por que lados no estorba
;   0x76c4..0x76cd  (9 bytes)
DATA_obstaculo_76C4:
	defb 000h,000h,010h,000h,000h,000h,090h,000h,000h	; 76c4  .........

; ----------------------------------------------------------------------
; DATOS obstaculo_76CD: X 0 a 248, Y 128 a 144, y por que lados no estorba
;   0x76cd..0x76d6  (9 bytes)
DATA_obstaculo_76CD:
	defb 000h,000h,0f8h,000h,080h,000h,090h,000h,000h	; 76cd  .........

; ----------------------------------------------------------------------
; DATOS obstaculo_76D6: X 344 a 824, Y 128 a 144, y por que lados no estorba
;   0x76d6..0x76df  (9 bytes)
DATA_obstaculo_76D6:
	defb 058h,001h,038h,003h,080h,000h,090h,000h,000h	; 76d6  X.8......

; ----------------------------------------------------------------------
; DATOS obstaculo_76DF: X 920 a 1784, Y 128 a 144, y por que lados no estorba
;   0x76df..0x76e8  (9 bytes)
DATA_obstaculo_76DF:
	defb 098h,003h,0f8h,006h,080h,000h,090h,000h,000h	; 76df  .........

; ----------------------------------------------------------------------
; DATOS obstaculo_76E8: X 1064 a 1096, Y 32 a 48, y por que lados no estorba
;   0x76e8..0x76f1  (9 bytes)
DATA_obstaculo_76E8:
	defb 028h,004h,048h,004h,020h,000h,030h,000h,000h	; 76e8  (.H. .0..

; ----------------------------------------------------------------------
; DATOS obstaculo_76F1: X 1416 a 1448, Y 32 a 48, y por que lados no estorba
;   0x76f1..0x76fa  (9 bytes)
DATA_obstaculo_76F1:
	defb 088h,005h,0a8h,005h,020h,000h,030h,000h,000h	; 76f1  .... .0..

; ----------------------------------------------------------------------
; DATOS obstaculo_76FA: X 1568 a 1592, Y 120 a 144, y por que lados no estorba
;   0x76fa..0x7703  (9 bytes)
DATA_obstaculo_76FA:
	defb 020h,006h,038h,006h,078h,000h,090h,000h,000h	; 76fa   .8.x....

; ----------------------------------------------------------------------
; DATOS obstaculo_7703: X 1592 a 1616, Y 104 a 128, y por que lados no estorba
;   0x7703..0x770c  (9 bytes)
DATA_obstaculo_7703:
	defb 038h,006h,050h,006h,068h,000h,080h,000h,000h	; 7703  8.P.h....

; ----------------------------------------------------------------------
; DATOS obstaculo_770C: X 1616 a 1640, Y 88 a 112, y por que lados no estorba
;   0x770c..0x7715  (9 bytes)
DATA_obstaculo_770C:
	defb 050h,006h,068h,006h,058h,000h,070h,000h,000h	; 770c  P.h.X.p..

; ----------------------------------------------------------------------
; DATOS obstaculo_7715: X 1640 a 1664, Y 72 a 96, y por que lados no estorba
;   0x7715..0x771e  (9 bytes)
DATA_obstaculo_7715:
	defb 068h,006h,080h,006h,048h,000h,060h,000h,000h	; 7715  h...H.`..

; ----------------------------------------------------------------------
; DATOS obstaculo_771E: X 1664 a 1688, Y 56 a 80, y por que lados no estorba
;   0x771e..0x7727  (9 bytes)
DATA_obstaculo_771E:
	defb 080h,006h,098h,006h,038h,000h,050h,000h,000h	; 771e  ....8.P..

; ----------------------------------------------------------------------
; DATOS obstaculo_7727: X 1688 a 1712, Y 40 a 64, y por que lados no estorba
;   0x7727..0x7730  (9 bytes)
DATA_obstaculo_7727:
	defb 098h,006h,0b0h,006h,028h,000h,040h,000h,000h	; 7727  ....(.@..

; ----------------------------------------------------------------------
; DATOS obstaculo_7730: X 1712 a 1736, Y 24 a 48, y por que lados no estorba
;   0x7730..0x7739  (9 bytes)
DATA_obstaculo_7730:
	defb 0b0h,006h,0c8h,006h,018h,000h,030h,000h,000h	; 7730  ......0..

; ----------------------------------------------------------------------
; DATOS obstaculo_7739: X 1736 a 1776, Y 0 a 144, y por que lados no estorba
;   0x7739..0x7742  (9 bytes)
DATA_obstaculo_7739:
	defb 0c8h,006h,0f0h,006h,000h,000h,090h,000h,000h	; 7739  .........

; ----------------------------------------------------------------------
; DATOS obstaculos_7742: Que lista toca, cada 1024 puntos del nivel
;   0x7742..0x7744  (2 bytes)
DATA_obstaculos_7742:
	defb 044h,077h	; 7742

; ----------------------------------------------------------------------
; DATOS lista_7744: Los obstaculos de ese trozo: 8
;   0x7744..0x7755  (17 bytes)
DATA_lista_7744:
	defb 008h,055h,077h,05eh,077h,067h,077h,070h,077h,079h,077h,082h,077h,08bh,077h,094h	; 7744  .Uw^wgwpwyw.w.w.
	defb 077h	; 7754

; ----------------------------------------------------------------------
; DATOS obstaculo_7755: X 0 a 16, Y 0 a 144, y por que lados no estorba
;   0x7755..0x775e  (9 bytes)
DATA_obstaculo_7755:
	defb 000h,000h,010h,000h,000h,000h,090h,000h,000h	; 7755  .........

; ----------------------------------------------------------------------
; DATOS obstaculo_775E: X 1064 a 1096, Y 32 a 48, y por que lados no estorba
;   0x775e..0x7767  (9 bytes)
DATA_obstaculo_775E:
	defb 028h,004h,048h,004h,020h,000h,030h,000h,000h	; 775e  (.H. .0..

; ----------------------------------------------------------------------
; DATOS obstaculo_7767: X 16 a 48, Y 32 a 48, y por que lados no estorba
;   0x7767..0x7770  (9 bytes)
DATA_obstaculo_7767:
	defb 010h,000h,030h,000h,020h,000h,030h,000h,000h	; 7767  ..0. .0..

; ----------------------------------------------------------------------
; DATOS obstaculo_7770: X 0 a 760, Y 128 a 144, y por que lados no estorba
;   0x7770..0x7779  (9 bytes)
DATA_obstaculo_7770:
	defb 000h,000h,0f8h,002h,080h,000h,090h,000h,000h	; 7770  .........

; ----------------------------------------------------------------------
; DATOS obstaculo_7779: X 872 a 936, Y 128 a 144, y por que lados no estorba
;   0x7779..0x7782  (9 bytes)
DATA_obstaculo_7779:
	defb 068h,003h,0a8h,003h,080h,000h,090h,000h,000h	; 7779  h........

; ----------------------------------------------------------------------
; DATOS obstaculo_7782: X 1032 a 1808, Y 128 a 144, y por que lados no estorba
;   0x7782..0x778b  (9 bytes)
DATA_obstaculo_7782:
	defb 008h,004h,010h,007h,080h,000h,090h,000h,000h	; 7782  .........

; ----------------------------------------------------------------------
; DATOS obstaculo_778B: X 1784 a 1824, Y 0 a 144, y por que lados no estorba
;   0x778b..0x7794  (9 bytes)
DATA_obstaculo_778B:
	defb 0f8h,006h,020h,007h,000h,000h,090h,000h,000h	; 778b  .. ......

; ----------------------------------------------------------------------
; DATOS obstaculo_7794: X 1424 a 1456, Y 32 a 48, y por que lados no estorba
;   0x7794..0x779d  (9 bytes)
DATA_obstaculo_7794:
	defb 090h,005h,0b0h,005h,020h,000h,030h,000h,000h	; 7794  .... .0..

; ----------------------------------------------------------------------
; DATOS salidas_779D: Que lista toca, cada 1024 puntos del nivel
;   0x779d..0x779f  (2 bytes)
DATA_salidas_779D:
	defb 09fh,077h	; 779d

; ----------------------------------------------------------------------
; DATOS lista_779F: Los que no estorban de ese trozo: 1
;   0x779f..0x77a2  (3 bytes)
DATA_lista_779F:
	defb 001h,0b2h,077h	; 779f

; ----------------------------------------------------------------------
; DATOS salidas_77A2: Que lista toca, cada 1024 puntos del nivel
;   0x77a2..0x77a4  (2 bytes)
DATA_salidas_77A2:
	defb 0a4h,077h	; 77a2

; ----------------------------------------------------------------------
; DATOS lista_77A4: Los que no estorban de ese trozo: 3
;   0x77a4..0x77ab  (7 bytes)
DATA_lista_77A4:
	defb 003h,0beh,077h,0cah,077h,0d6h,077h	; 77a4

; ----------------------------------------------------------------------
; DATOS salidas_77AB: Que lista toca, cada 1024 puntos del nivel
;   0x77ab..0x77ad  (2 bytes)
DATA_salidas_77AB:
	defb 0adh,077h	; 77ab

; ----------------------------------------------------------------------
; DATOS lista_77AD: Los que no estorban de ese trozo: 2
;   0x77ad..0x77b2  (5 bytes)
DATA_lista_77AD:
	defb 002h,0e2h,077h,0eeh,077h	; 77ad

; ----------------------------------------------------------------------
; DATOS zona_77B2: X 1744 a 1768, Y 0 a 65535, y a que nivel lleva
;   0x77b2..0x77be  (12 bytes)
DATA_zona_77B2:
	defb 0d0h,006h,0e8h,006h,000h,000h,0ffh,0ffh,000h,021h,052h,071h	; 77b2  .........!Rq

; ----------------------------------------------------------------------
; DATOS zona_77BE: X 1696 a 1720, Y 0 a 65535, y a que nivel lleva
;   0x77be..0x77ca  (12 bytes)
DATA_zona_77BE:
	defb 0a0h,006h,0b8h,006h,000h,000h,0ffh,0ffh,000h,022h,052h,071h	; 77be  ........."Rq

; ----------------------------------------------------------------------
; DATOS zona_77CA: X 304 a 320, Y 128 a 144, y a que nivel lleva
;   0x77ca..0x77d6  (12 bytes)
DATA_zona_77CA:
	defb 030h,001h,040h,001h,080h,000h,090h,000h,000h,040h,075h,071h	; 77ca  0.@......@uq

; ----------------------------------------------------------------------
; DATOS zona_77D6: X 880 a 896, Y 128 a 144, y a que nivel lleva
;   0x77d6..0x77e2  (12 bytes)
DATA_zona_77D6:
	defb 070h,003h,080h,003h,080h,000h,090h,000h,000h,040h,075h,071h	; 77d6  p........@uq

; ----------------------------------------------------------------------
; DATOS zona_77E2: X 824 a 840, Y 128 a 144, y a que nivel lleva
;   0x77e2..0x77ee  (12 bytes)
DATA_zona_77E2:
	defb 038h,003h,048h,003h,080h,000h,090h,000h,000h,041h,075h,071h	; 77e2  8.H......Auq

; ----------------------------------------------------------------------
; DATOS zona_77EE: X 992 a 1008, Y 128 a 144, y a que nivel lleva
;   0x77ee..0x77fa  (12 bytes)
DATA_zona_77EE:
	defb 0e0h,003h,0f0h,003h,080h,000h,090h,000h,000h,040h,075h,071h	; 77ee  .........@uq

; ----------------------------------------------------------------------
; DATOS marcas_de_la_ventana: Marcas de la ventana
;   0x77fa..0x77fb  (1 bytes)
DATA_marcas_de_la_ventana:
	defb 000h	; 77fa

; ----------------------------------------------------------------------
; DATOS columna_donde_se_quiere_al_heroe: Columna donde se quiere al heroe
;   0x77fb..0x77fc  (1 bytes)
DATA_columna_donde_se_quiere_al_heroe:
	defb 050h	; 77fb

; ----------------------------------------------------------------------
; DATOS columna_donde_se_quiere_al_heroe_yendo: Columna donde se quiere al
;   heroe, yendo a la izquierda
;   0x77fc..0x77fd  (1 bytes)
DATA_columna_donde_se_quiere_al_heroe_yendo:
	defb 050h	; 77fc

; ----------------------------------------------------------------------
; DATOS fila_donde_se_quiere_al_heroe: Fila donde se quiere al heroe
;   0x77fd..0x77fe  (1 bytes)
DATA_fila_donde_se_quiere_al_heroe:
	defb 010h	; 77fd

; ----------------------------------------------------------------------
; DATOS fila_donde_se_quiere_al_heroe_yendo_ha: Fila donde se quiere al heroe,
;   yendo hacia arriba
;   0x77fe..0x77ff  (1 bytes)
DATA_fila_donde_se_quiere_al_heroe_yendo_ha:
	defb 050h	; 77fe

; ----------------------------------------------------------------------
; DATOS x_de_la_ventana: X de la ventana
;   0x77ff..0x7801  (2 bytes)
DATA_x_de_la_ventana:
	defb 000h,000h	; 77ff

; ----------------------------------------------------------------------
; DATOS y_de_la_ventana: Y de la ventana
;   0x7801..0x7803  (2 bytes)
DATA_y_de_la_ventana:
	defb 000h,000h	; 7801

; ----------------------------------------------------------------------
; DATOS a_quien_sigue_la_ventana: A quien sigue la ventana
;   0x7803..0x7809  (6 bytes)
DATA_a_quien_sigue_la_ventana:
	defb 01ah,094h,000h,000h,040h,000h	; 7803

; ----------------------------------------------------------------------
; DATOS tope_de_la_ventana_por_la_izquierda: Tope de la ventana por la
;   izquierda
;   0x7809..0x780b  (2 bytes)
DATA_tope_de_la_ventana_por_la_izquierda:
	defb 000h,000h	; 7809

; ----------------------------------------------------------------------
; DATOS tope_de_la_ventana_por_arriba: Tope de la ventana por arriba
;   0x780b..0x780d  (2 bytes)
DATA_tope_de_la_ventana_por_arriba:
	defb 000h,000h	; 780b

; ----------------------------------------------------------------------
; DATOS tope_de_la_ventana_por_la_derecha: Tope de la ventana por la derecha
;   0x780d..0x780f  (2 bytes)
DATA_tope_de_la_ventana_por_la_derecha:
	defb 058h,015h	; 780d

; ----------------------------------------------------------------------
; DATOS tope_de_la_ventana_por_abajo: Tope de la ventana por abajo
;   0x780f..0x7815  (6 bytes)
DATA_tope_de_la_ventana_por_abajo:
	defb 080h,001h,014h,000h,002h,000h	; 780f

; ----------------------------------------------------------------------
; DATOS las_cuatro_capas_del_decorado: Las cuatro capas del decorado
;   0x7815..0x7817  (2 bytes)
DATA_las_cuatro_capas_del_decorado:
	defb 0f6h,04ch	; 7815

; ----------------------------------------------------------------------
; DATOS las_zonas_de_color: Las zonas de color
;   0x7817..0x7819  (2 bytes)
DATA_las_zonas_de_color:
	defb 000h,000h	; 7817

; ----------------------------------------------------------------------
; DATOS los_obstaculos_de_cada_pantalla: Los obstaculos de cada pantalla
;   0x7819..0x781b  (2 bytes)
DATA_los_obstaculos_de_cada_pantalla:
	defb 008h,076h	; 7819

; ----------------------------------------------------------------------
; DATOS lo_que_no_son_obstaculos_de_cada_panta: Lo que no son obstaculos, de
;   cada pantalla
;   0x781b..0x781f  (4 bytes)
DATA_lo_que_no_son_obstaculos_de_cada_panta:
	defb 09dh,077h,000h,000h	; 781b

; ----------------------------------------------------------------------
; DATOS la_lista_de_fichas_que_se_esta_poniend: La lista de fichas que se esta
;   poniendo
;   0x781f..0x7821  (2 bytes)
DATA_la_lista_de_fichas_que_se_esta_poniend:
	defb 04ah,04ah	; 781f

; ----------------------------------------------------------------------
; DATOS la_lista_de_las_que_esperan: La lista de las que esperan
;   0x7821..0x7823  (2 bytes)
DATA_la_lista_de_las_que_esperan:
	defb 0f5h,090h	; 7821

; ----------------------------------------------------------------------
; DATOS columna_de_la_ventana_en_la_pantalla: Columna de la ventana en la
;   pantalla
;   0x7823..0x7825  (2 bytes)
DATA_columna_de_la_ventana_en_la_pantalla:
	defb 000h,000h	; 7823

; ----------------------------------------------------------------------
; DATOS linea_de_la_ventana_en_la_pantalla: Linea de la ventana en la pantalla
;   0x7825..0x7827  (2 bytes)
DATA_linea_de_la_ventana_en_la_pantalla:
	defb 000h,000h	; 7825

; ----------------------------------------------------------------------
; DATOS ancho_de_la_ventana_en_puntos: Ancho de la ventana, en puntos
;   0x7827..0x7829  (2 bytes)
DATA_ancho_de_la_ventana_en_puntos:
	defb 000h,001h	; 7827

; ----------------------------------------------------------------------
; DATOS alto_de_la_ventana_en_puntos: Alto de la ventana, en puntos
;   0x7829..0x782b  (2 bytes)
DATA_alto_de_la_ventana_en_puntos:
	defb 090h,000h	; 7829

; ======================================================================
; CODIGO 0x782b..0x7f9d  (1906 bytes)
; ======================================================================


una_imagen:		; Mueve a todos, el decorado, y a la pantalla
	call mueve_a_todos		;782b   ; recorre las fichas y llama a la rutina de cada una
	call mueve_el_agua		;782e   ; aqui no se mueve nada
	call mueve_la_ventana		;7831   ; detras del heroe
	call rayos_del_mago		;7834   ; siete, con puntos borrados al azar
	call pinta_el_letrero		;7837   ; puntos y record, arriba
	call mira_la_lista		;783a   ; saca a los del nivel que entran en la ventana
	jp vuelca_en_la_vram		;783d   ; el cuadro a la pantalla, fila a fila
mueve_la_ventana:		; Detras del heroe
	ld iy,077fah		;7840   ; marcas de la ventana
	ld ix,(07803h)		;7844   ; a quien sigue la ventana
	call sitio_de_la_figura		;7848   ; su X y su Y
	call ventana_a_lo_ancho		;784b   ; con sus dos topes
	call ventana_a_lo_alto		;784e   ; con sus dos topes
	call no_vuelve_atras		;7851   ; tope del jefe
	call pinta_la_escena		;7854   ; las tres capas, y las fichas entre la primera y la segunda
	xor a			;7857   ; A a cero, para un byte que se borra y no mira nadie
	ld (0905ch),a		;7858   ; guarda un byte que se borra y no mira nadie
	ret			;785b   ; fin de mueve_la_ventana
no_vuelve_atras:		; Tope del jefe: el heroe no puede retroceder
	ld de,(095f0h)		;785c   ; tope por la izquierda: ya no se vuelve atras
	ld a,e			;7860   ; DE es cero? (tope por la izquierda)
	or d			;7861   ; cero si los dos bytes de DE lo son
	ret z			;7862   ; sale de no_vuelve_atras si es cero
	ld hl,(09043h)		;7863   ; la X de lo que se pinta
	sbc hl,de		;7866   ; la X de lo que se pinta - tope por la izquierda
	ret c			;7868   ; sale de no_vuelve_atras si hay acarreo: la X de lo que se pinta
	ld (ix+009h),e		;7869   ; guarda X
	ld (ix+00ah),d		;786c   ; guarda X, byte alto
	ret			;786f   ; fin de no_vuelve_atras
ventana_a_lo_ancho:		; Con sus dos topes
	ld a,(077fah)		;7870   ; marcas de la ventana
	and 080h		;7873   ; marcas de la ventana: solo los bits de 0x80
	jr nz,no_vuelve_atras		;7875   ; no: tope del jefe
	ld de,(077ffh)		;7877   ; X de la ventana
	ld hl,(09043h)		;787b   ; la X de lo que se pinta
	sbc hl,de		;787e   ; la X de lo que se pinta - X de la ventana
	jp m,ventana_a_lo_ancho_2		;7880   ; la diferencia es negativa: quien se sigue va por el otro lado
	ld bc,(077fbh)		;7883   ; columna donde se quiere al heroe
	ld b,000h		;7887
	push hl			;7889   ; guarda HL, que saldra en BC
	sbc hl,bc		;788a   ; la X de lo que se pinta - BC
	pop bc			;788c   ; BC, con lo que habia en HL
	ret z			;788d   ; sale de ventana_a_lo_ancho si es cero
	jr c,ventana_a_lo_ancho_2		;788e   ; si: adelante, a 0x78BA: quita el bit 4: marcas de la ventana
	ld l,c			;7890
	ld h,b			;7891
	res 5,(iy+000h)		;7892   ; quita el bit 5: marcas de la ventana
	ld bc,(077fch)		;7896   ; columna donde se quiere al heroe, yendo a la izquierda
	ld b,000h		;789a
	sbc hl,bc		;789c   ; HL - BC
	ret c			;789e   ; sale de ventana_a_lo_ancho si hay acarreo
	add hl,de			;789f   ; HL + X de la ventana
	ex de,hl			;78a0   ; HL pasa a DE, y al reves
	ld hl,(0780dh)		;78a1   ; tope de la ventana por la derecha
	ld bc,(07827h)		;78a4   ; ancho de la ventana, en puntos
	sbc hl,bc		;78a8   ; tope de la ventana por la derecha - ancho de la ventana, en puntos
	push hl			;78aa   ; guarda HL: hace falta para otra cosa (pone el bit 5: marcas de la ventana)
	sbc hl,de		;78ab   ; tope de la ventana por la derecha - X de la ventana
	pop hl			;78ad   ; HL otra vez: pone el bit 5: marcas de la ventana
	jr nc,ventana_a_lo_ancho_1		;78ae   ; no: adelante, a 0x78B5: X de la ventana
	ex de,hl			;78b0   ; HL pasa a DE, y al reves
	set 5,(iy+000h)		;78b1   ; pone el bit 5: marcas de la ventana
ventana_a_lo_ancho_1:
	ld (077ffh),de		;78b5   ; guarda X de la ventana
	ret			;78b9   ; fin de ventana_a_lo_ancho
ventana_a_lo_ancho_2:
	res 4,(iy+000h)		;78ba   ; quita el bit 4: marcas de la ventana
	add hl,de			;78be   ; la X de lo que se pinta + X de la ventana
	ex de,hl			;78bf   ; HL pasa a DE: quita el bit 4: marcas de la ventana
	ld hl,(07809h)		;78c0   ; tope de la ventana por la izquierda
	or a			;78c3   ; sin acarreo, para restar bien
	sbc hl,de		;78c4   ; tope de la ventana por la izquierda - la X de lo que se pinta
	jp m,ventana_a_lo_ancho_3		;78c6   ; la diferencia es negativa: quien se sigue va por el otro lado
	ld de,(07809h)		;78c9   ; tope de la ventana por la izquierda
	set 4,(iy+000h)		;78cd   ; pone el bit 4: marcas de la ventana
ventana_a_lo_ancho_3:
	ld (077ffh),de		;78d1   ; guarda X de la ventana
	ret			;78d5   ; fin de ventana_a_lo_ancho
ventana_a_lo_alto:		; Con sus dos topes
	ld a,(077fah)		;78d6   ; marcas de la ventana
	and 040h		;78d9   ; marcas de la ventana: solo los bits de 0x40
	ret nz			;78db   ; sale de ventana_a_lo_alto si no es cero: marcas de la ventana
	ld de,(07801h)		;78dc   ; Y de la ventana
	ld hl,(09045h)		;78e0   ; la Y de lo que se pinta
	sbc hl,de		;78e3   ; la Y de lo que se pinta - Y de la ventana
	jp m,ventana_a_lo_alto_2		;78e5   ; la diferencia es negativa: quien se sigue va por el otro lado
	ld bc,(077fdh)		;78e8   ; fila donde se quiere al heroe
	ld b,000h		;78ec
	push hl			;78ee   ; guarda HL, que saldra en BC
	sbc hl,bc		;78ef   ; la Y de lo que se pinta - BC
	pop bc			;78f1   ; BC, con lo que habia en HL
	ret z			;78f2   ; sale de ventana_a_lo_alto si es cero
	jr c,ventana_a_lo_alto_2		;78f3   ; si: adelante, a 0x791F: quita el bit 3: marcas de la ventana
	ld l,c			;78f5
	ld h,b			;78f6
	res 2,(iy+000h)		;78f7   ; quita el bit 2: marcas de la ventana
	ld bc,(077feh)		;78fb   ; fila donde se quiere al heroe, yendo hacia arriba
	ld b,000h		;78ff
	sbc hl,bc		;7901   ; HL - BC
	ret c			;7903   ; sale de ventana_a_lo_alto si hay acarreo
	add hl,de			;7904   ; HL + Y de la ventana
	ex de,hl			;7905   ; HL pasa a DE, y al reves
	ld hl,(0780fh)		;7906   ; tope de la ventana por abajo
	ld bc,(07829h)		;7909   ; alto de la ventana, en puntos
	sbc hl,bc		;790d   ; tope de la ventana por abajo - alto de la ventana, en puntos
	push hl			;790f   ; guarda HL: hace falta para otra cosa (pone el bit 2: marcas de la ventana)
	sbc hl,de		;7910   ; tope de la ventana por abajo - Y de la ventana
	pop hl			;7912   ; HL otra vez: pone el bit 2: marcas de la ventana
	jr nc,ventana_a_lo_alto_1		;7913   ; no: adelante, a 0x791A: Y de la ventana
	ex de,hl			;7915   ; HL pasa a DE, y al reves
	set 2,(iy+000h)		;7916   ; pone el bit 2: marcas de la ventana
ventana_a_lo_alto_1:
	ld (07801h),de		;791a   ; guarda Y de la ventana
	ret			;791e   ; fin de ventana_a_lo_alto
ventana_a_lo_alto_2:
	res 3,(iy+000h)		;791f   ; quita el bit 3: marcas de la ventana
	add hl,de			;7923   ; la Y de lo que se pinta + Y de la ventana
	ex de,hl			;7924   ; HL pasa a DE: quita el bit 3: marcas de la ventana
	ld hl,(0780bh)		;7925   ; tope de la ventana por arriba
	or a			;7928   ; marcas de la ventana: es cero?
	push hl			;7929   ; guarda HL: hace falta para otra cosa (la diferencia es negativa)
	sbc hl,de		;792a   ; tope de la ventana por arriba - la Y de lo que se pinta
	pop hl			;792c   ; HL otra vez: la diferencia es negativa
	jp m,ventana_a_lo_alto_3		;792d   ; la diferencia es negativa: quien se sigue va por el otro lado
	ld de,(0780bh)		;7930   ; tope de la ventana por arriba
	set 3,(iy+000h)		;7934   ; pone el bit 3: marcas de la ventana
ventana_a_lo_alto_3:
	ld (07801h),de		;7938   ; guarda Y de la ventana
	ret			;793c   ; fin de ventana_a_lo_alto
pinta_la_escena:		; Las tres capas, y las fichas entre la primera y la segunda
	call borra_el_cuadro		;793d   ; de negro
	ld a,(095e7h)		;7940   ; la portada (0) o el juego (1)
	or a			;7943   ; la portada (0) o el juego (1): es cero?
	jp z,pinta_las_fichas		;7944   ; si: de atras adelante
	xor a			;7947   ; A a cero, para si va sin mascara
	ld (0905dh),a		;7948   ; guarda si va sin mascara
	ld (0905eh),a		;794b   ; guarda si va del reves
	call donde_mira_la_ventana		;794e   ; la X y la Y de su esquina
	xor a			;7951   ; A a cero, para la A del decorado, de la pantalla en que esta
	call pinta_capa		;7952   ; la A del decorado, de la pantalla en que esta
	call pinta_las_fichas		;7955   ; de atras adelante
	ld a,001h		;7958
	call pinta_capa		;795a   ; la A del decorado, de la pantalla en que esta
	ld hl,(0902fh)		;795d   ; X de la esquina de la ventana, en puntos
	add hl,hl			;7960   ; x 2: X de la esquina de la ventana, en puntos
	ld (0902fh),hl		;7961   ; guarda X de la esquina de la ventana, en puntos
	ld a,002h		;7964
	call pinta_capa		;7966   ; la A del decorado, de la pantalla en que esta
	ld a,(095eeh)		;7969   ; imagenes que faltan para dejar de pintar el techo
	or a			;796c   ; imagenes que faltan para dejar de pintar el techo: es cero?
	ret z			;796d   ; sale de pinta_la_escena si es cero: imagenes que faltan para dejar de pintar
	dec a			;796e   ; imagenes que faltan para dejar de pintar el techo - 1
	ld (095eeh),a		;796f   ; guarda imagenes que faltan para dejar de pintar el techo
	ret nz			;7972   ; sale de pinta_la_escena si no es cero: imagenes que faltan para dejar de pintar
	ld hl,00018h		;7973
	ld (07801h),hl		;7976   ; guarda Y de la ventana
	ld (07825h),hl		;7979   ; guarda linea de la ventana en la pantalla
	ld hl,00078h		;797c
	ld (07829h),hl		;797f   ; guarda alto de la ventana, en puntos
	ret			;7982   ; fin de pinta_la_escena
pinta_las_fichas:		; De atras adelante
	call donde_mira_la_ventana		;7983   ; la X y la Y de su esquina
pinta_por_orden:		; De los de mas atras a los de mas adelante
	call ordena_por_y		;7986   ; hace la lista de los que hay, por la Y de los pies
	ld iy,095b3h		;7989   ; cuantos hay en la lista de pintar
	ld a,(iy+000h)		;798d   ; que ficha, o cuantas
	or a			;7990   ; que ficha, o cuantas: es cero?
	ret z			;7991   ; sale de pinta_por_orden si es cero: que ficha, o cuantas
	inc iy		;7992   ; IY al byte siguiente: que ficha, o cuantas
	ld b,a			;7994   ; que ficha, o cuantas, a B
pinta_uno_a_uno:		; Los de la lista
	push bc			;7995   ; guarda BC mientras llama a pinta_una_ficha
	push iy		;7996   ; guarda IY mientras llama a pinta_una_ficha
	ld e,(iy+000h)		;7998   ; que ficha, o cuantas
	ld d,(iy+001h)		;799b   ; que ficha, byte alto
	ld ix,00000h		;799e
	add ix,de		;79a2   ; IX + DE
	call pinta_una_ficha		;79a4   ; la de IX
	pop iy		;79a7   ; IY otra vez, como en 0x7996
	ld bc,00003h		;79a9   ; 3: para sumarlo
	add iy,bc		;79ac   ; IY, 3 mas: a lo que sigue
	pop bc			;79ae   ; BC otra vez, como en 0x7995
	djnz pinta_uno_a_uno		;79af   ; repite desde 0x7995, B vueltas: que ficha, o cuantas
	ret			;79b1   ; fin de pinta_uno_a_uno
ordena_por_y:		; Hace la lista de los que hay, por la Y de los pies
	ld ix,0941ah		;79b2   ; la ficha del heroe
	xor a			;79b6   ; A a cero, para cuantos hay en la lista de pintar
	ld (095b3h),a		;79b7   ; guarda cuantos hay en la lista de pintar
ordena_por_y_1:
	ld a,(ix+000h)		;79ba   ; marcas de la ficha
	cp 0ffh		;79bd   ; es 0xFF? (marcas de la ficha)
	ret z			;79bf   ; sale de ordena_por_y si es igual (marcas de la ficha)
	bit 7,a		;79c0   ; en uso?
	jr z,ordena_por_y_3		;79c2   ; no: adelante, a 0x79DF
	bit 2,a		;79c4   ; hay que quitarla?
	jr z,ordena_por_y_2		;79c6   ; no: adelante, a 0x79CE: pone la marca: no se ve en la ventana
	ld (ix+000h),000h		;79c8   ; marcas de la ficha, a cero
	jr ordena_por_y_3		;79cc   ; adelante, a 0x79DF
ordena_por_y_2:
	set 6,(ix+000h)		;79ce   ; pone la marca: no se ve en la ventana
	ld e,(ix+005h)		;79d2   ; tipo
	ld d,000h		;79d5   ; D a cero: solo cuenta E
	ld hl,04a03h		;79d7   ; lo que se suma a la Y de los pies de cada tipo
	add hl,de			;79da   ; lo que se suma a la Y de los pies de + DE
	ld e,(hl)			;79db   ; E, de lo que se suma a la Y de los pies de cada tipo
	call mete_en_orden		;79dc   ; mete uno en su sitio de la lista
ordena_por_y_3:
	ld de,00018h		;79df   ; 24: para sumarlo
	add ix,de		;79e2   ; IX, 24 mas: a lo que sigue
	jr ordena_por_y_1		;79e4   ; atras, a 0x79BA: marcas de la ficha
mete_en_orden:		; Mete uno en su sitio de la lista
	ld iy,095b3h		;79e6   ; cuantos hay en la lista de pintar
	ld a,(iy+000h)		;79ea   ; que ficha, o cuantas
	inc iy		;79ed   ; IY al byte siguiente: la Y de sus pies
	or a			;79ef   ; que ficha, o cuantas: es cero?
	jr z,mete_en_orden_3		;79f0   ; si: adelante, a 0x7A24: la Y de sus pies
	ld b,a			;79f2   ; que ficha, o cuantas, a B
mete_en_orden_1:
	push bc			;79f3   ; guarda BC: hace falta para otra cosa (la Y de sus pies)
	ld a,(iy+002h)		;79f4   ; la Y de sus pies
	sub e			;79f7   ; la Y de sus pies - E
	jr c,mete_en_orden_2		;79f8   ; si: adelante, a 0x7A04: cuantos hay en la lista de pintar
	ld bc,00003h		;79fa   ; 3: para sumarlo
	add iy,bc		;79fd   ; IY, 3 mas: a lo que sigue
	pop bc			;79ff   ; BC otra vez, como en 0x79F3
	djnz mete_en_orden_1		;7a00   ; repite desde 0x79F3, B vueltas: la Y de sus pies
	jr mete_en_orden_3		;7a02   ; adelante, a 0x7A24: la Y de sus pies
mete_en_orden_2:
	pop bc			;7a04   ; saca BC, que se guardo antes de llegar aqui
	push iy		;7a05   ; IY pasa a BC
	pop bc			;7a07   ; y ya esta en BC
	push de			;7a08   ; guarda DE: hace falta para otra cosa (cuantos hay en la lista de pintar)
	ld hl,(095b3h)		;7a09   ; cuantos hay en la lista de pintar
	ld e,l			;7a0c   ; cuantos hay en la lista de pintar, byte bajo, a E
	ld h,000h		;7a0d   ; H a cero, para multiplicar solo L
	ld d,h			;7a0f   ; H a cero, para multiplicar solo L, a D
	add hl,hl			;7a10   ; x 2: cuantos hay en la lista de pintar
	add hl,de			;7a11   ; HL + DE
	ld de,095b4h		;7a12   ; la lista de pintar, por la Y de los pies
	add hl,de			;7a15   ; HL + la lista de pintar, por la Y de los pies
	push hl			;7a16   ; guarda HL: hace falta para otra cosa
	sbc hl,bc		;7a17   ; la lista de pintar, por la Y de los pies - BC
	ld c,l			;7a19   ; la lista de pintar, a C
	ld b,h			;7a1a   ; la lista de pintar, a B
	pop hl			;7a1b   ; HL otra vez, como en 0x7A16
	ld e,l			;7a1c
	ld d,h			;7a1d
	inc de			;7a1e   ; DE al byte siguiente, para la proxima
	inc de			;7a1f   ; DE al byte siguiente, para la proxima
	dec hl			;7a20   ; HL, al byte de antes
	lddr		;7a21
	pop de			;7a23   ; DE otra vez: la Y de sus pies
mete_en_orden_3:
	ld (iy+002h),e		;7a24   ; guarda la Y de sus pies
	push ix		;7a27   ; IX pasa a DE
	pop de			;7a29   ; y ya esta en DE
	ld (iy+000h),e		;7a2a   ; guarda que ficha, o cuantas
	ld (iy+001h),d		;7a2d   ; guarda que ficha, byte alto
	ld hl,095b3h		;7a30   ; cuantos hay en la lista de pintar
	inc (hl)			;7a33   ; cuantos hay en la lista de pintar + 1
	ret			;7a34   ; fin de mete_en_orden
pinta_una_ficha:		; La de IX
	xor a			;7a35   ; A a cero, y sin acarreo
	bit 4,(ix+000h)		;7a36   ; sin mascara?
	jr z,pinta_una_ficha_1		;7a3a   ; no: adelante, a 0x7A3E: si va sin mascara
	ld a,008h		;7a3c   ; 8, para si va sin mascara
pinta_una_ficha_1:
	ld (0905dh),a		;7a3e   ; guarda si va sin mascara
	call sitio_de_la_figura		;7a41   ; su X y su Y
	ld l,(ix+005h)		;7a44   ; tipo
	ld c,(ix+004h)		;7a47   ; postura
	call busca_dibujo		;7a4a   ; HL, el dibujo del tipo L y la postura C
	bit 7,b		;7a4d   ; bit 7 de B?
	jp z,pinta_un_dibujo		;7a4f   ; no: si cae dentro de la ventana
	res 7,b		;7a52   ; quita el bit 7 de B
	ld a,b			;7a54
	and 03fh		;7a55   ; A: solo los bits de 0x3F
	jp z,pinta_por_piezas_1		;7a57   ; si: adelante, a 0x7B74: X de donde cuelga
	jp pinta_por_piezas		;7a5a   ; una figura hecha de varias
busca_dibujo:		; HL, el dibujo del tipo L y la postura C
	xor a			;7a5d   ; A a cero, para si va del reves
	ld (0905eh),a		;7a5e   ; guarda si va del reves
	ld h,a			;7a61
	add hl,hl			;7a62   ; x 8: si va del reves
	add hl,hl			;7a63   ; x 8: si va del reves
	add hl,hl			;7a64   ; x 8: si va del reves
	ld de,0476ch		;7a65   ; 18284: para sumarlo
	add hl,de			;7a68   ; HL + 18284: para sumarlo
	ld e,(hl)			;7a69   ; E, byte bajo de la direccion leida
	inc hl			;7a6a   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;7a6b   ; D, byte alto de la direccion leida
	ld l,c			;7a6c
	ld h,a			;7a6d
	add hl,hl			;7a6e   ; x 2: D, byte alto de la direccion leida
	add hl,de			;7a6f   ; HL + DE
	ld a,(hl)			;7a70   ; lee el byte que toca
	inc hl			;7a71   ; HL al byte siguiente, que es el que toca
	ld h,(hl)			;7a72
	ld l,a			;7a73
	bit 7,h		;7a74   ; bit 7 de H?
	jr z,medidas_del_dibujo		;7a76   ; no: ancho, alto y si lleva colores
	ld a,004h		;7a78   ; 4, para si va del reves
	ld (0905eh),a		;7a7a   ; guarda si va del reves
	res 7,h		;7a7d   ; quita el bit 7 de H
medidas_del_dibujo:		; Ancho, alto y si lleva colores
	ld b,(hl)			;7a7f
	inc hl			;7a80   ; HL al byte siguiente, que es el que toca
	ld c,(hl)			;7a81
	inc hl			;7a82   ; HL al byte siguiente, para la proxima
	bit 7,b		;7a83   ; bit 7 de B?
	ret nz			;7a85   ; sale de medidas_del_dibujo si no es cero
	xor a			;7a86   ; A a cero, para si lleva sus colores
	ld (09064h),a		;7a87   ; guarda si lleva sus colores
	bit 7,c		;7a8a   ; bit 7 de C?
	jr z,medidas_del_dibujo_1		;7a8c   ; no: adelante, a 0x7A90: si es un dibujo de fondo
	ld a,010h		;7a8e   ; 0x10, para si es un dibujo de fondo
medidas_del_dibujo_1:
	ld (09060h),a		;7a90   ; guarda si es un dibujo de fondo
	res 7,c		;7a93   ; quita el bit 7 de C
	bit 6,b		;7a95   ; bit 6 de B?
	jr z,medidas_del_dibujo_3		;7a97   ; no: adelante, a 0x7AB7: el de su tipo, o segun donde este
	res 6,b		;7a99   ; quita el bit 6 de B
	push de			;7a9b   ; guarda DE: hace falta para otra cosa
	ld e,(hl)			;7a9c   ; E, byte bajo de la direccion leida
	inc hl			;7a9d   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;7a9e   ; D, byte alto: el color, o donde estan
	inc hl			;7a9f   ; HL al byte siguiente, para la proxima
	bit 7,d		;7aa0   ; bit 7 de D?
	jr nz,medidas_del_dibujo_2		;7aa2   ; si: adelante, a 0x7AAF: el color, o donde estan
	ld (09062h),de		;7aa4   ; guarda el color, o donde estan
	ld a,0ffh		;7aa8   ; 0xFF, para si lleva sus colores
	ld (09064h),a		;7aaa   ; guarda si lleva sus colores
	pop de			;7aad   ; DE otra vez, como en 0x7A9B
	ret			;7aae   ; fin de medidas_del_dibujo
medidas_del_dibujo_2:
	res 7,d		;7aaf   ; quita el bit 7 de D
	ld a,(de)			;7ab1   ; lee el byte que toca: el color, o donde estan
	ld (09062h),a		;7ab2   ; guarda el color, o donde estan
	pop de			;7ab5   ; saca DE, que se guardo antes de llegar aqui
	ret			;7ab6   ; fin de medidas_del_dibujo
medidas_del_dibujo_3:
	push hl			;7ab7   ; guarda HL mientras llama a color_de_la_ficha
	push de			;7ab8   ; guarda DE mientras llama a color_de_la_ficha
	call color_de_la_ficha		;7ab9   ; el de su tipo, o segun donde este
	ld (09062h),a		;7abc   ; guarda el color, o donde estan
	pop de			;7abf   ; DE otra vez, como en 0x7AB8
	pop hl			;7ac0   ; HL otra vez, como en 0x7AB7
	ret			;7ac1   ; fin de medidas_del_dibujo
color_de_la_ficha:		; El de su tipo, o segun donde este
	ld l,(ix+005h)		;7ac2   ; tipo
	ld h,000h		;7ac5
	ld de,04984h		;7ac7   ; el color de cada tipo de ficha
	add hl,de			;7aca   ; HL + el color de cada tipo de ficha
	ld a,(hl)			;7acb   ; lee el byte que toca
	bit 1,a		;7acc   ; bit 1 del color de cada tipo de ficha?
	ret z			;7ace   ; sale de color_de_la_ficha si es cero
	push iy		;7acf   ; guarda IY: hace falta para otra cosa (X)
	push bc			;7ad1   ; guarda BC: hace falta para otra cosa (X)
	ld e,(ix+009h)		;7ad2   ; X
	ld d,(ix+00ah)		;7ad5   ; X, byte alto
	ld bc,00003h		;7ad8
	ld iy,(07817h)		;7adb   ; las zonas de color
busca_el_color:		; Segun la X
	ld l,(iy+000h)		;7adf   ; hasta que X
	ld a,(iy+001h)		;7ae2   ; hasta que X, byte alto
	or a			;7ae5   ; hasta que X, byte alto: es cero?
	jr z,busca_el_color_2		;7ae6   ; si: adelante, a 0x7AF4
	ld h,a			;7ae8   ; hasta que X, byte alto, a H
	sbc hl,de		;7ae9   ; HL - DE
	jr nc,busca_el_color_1		;7aeb   ; no: adelante, a 0x7AF1: el color
	add iy,bc		;7aed   ; IY + BC
	jr busca_el_color		;7aef   ; segun la X
busca_el_color_1:
	ld a,(iy+002h)		;7af1   ; el color
busca_el_color_2:
	pop bc			;7af4   ; BC otra vez, como en 0x7AD1
	pop iy		;7af5   ; IY otra vez, como en 0x7ACF
	ret			;7af7   ; fin de busca_el_color
pinta_un_dibujo:		; Si cae dentro de la ventana
	call recorta_el_dibujo		;7af8   ; lo que cae dentro
	ret c			;7afb   ; sale de pinta_un_dibujo si recorta_el_dibujo vuelve con C
	res 6,(ix+000h)		;7afc   ; quita la marca: no se ve en la ventana
	bit 5,(ix+000h)		;7b00   ; sin pintar?
	ret nz			;7b04   ; si: sale de pinta_un_dibujo
	push hl			;7b05   ; guarda HL, que saldra en BC
	push de			;7b06   ; guarda DE mientras llama a desde_donde_el_color y desde_donde_se_ve
	call desde_donde_el_color		;7b07   ; lo mismo, para los colores
	ld de,(09062h)		;7b0a   ; el color, o donde estan
	add hl,de			;7b0e   ; HL + el color, o donde estan
	ld (09053h),hl		;7b0f   ; guarda los colores que tocan
	call desde_donde_se_ve		;7b12   ; HL, lo que se salta del dibujo por estar fuera
	pop de			;7b15   ; DE otra vez: ancho del dibujo, en medias columnas
	pop bc			;7b16   ; BC, con lo que habia en HL
	add hl,bc			;7b17   ; HL + BC
	ld bc,(0905bh)		;7b18   ; ancho del dibujo, en medias columnas
	ld a,(09060h)		;7b1c   ; si es un dibujo de fondo
	bit 4,a		;7b1f   ; bit 4 de si es un dibujo de fondo?
	jr z,pinta_un_dibujo_1		;7b21   ; no: adelante, a 0x7B25: alto que se ve
	srl c		;7b23   ; entre 2: si es un dibujo de fondo
pinta_un_dibujo_1:
	ld a,(09041h)		;7b25   ; alto que se ve
	ld b,a			;7b28   ; alto que se ve, a B
	ld a,(0903fh)		;7b29   ; ancho que se ve
	jp pinta_puntos_y_colores		;7b2c   ; los dos
recorta_el_dibujo:		; Lo que cae dentro
	ld a,b			;7b2f
	ld (0905bh),a		;7b30   ; guarda ancho del dibujo, en medias columnas
	ld b,000h		;7b33
	ld (09039h),bc		;7b35   ; guarda alto del dibujo
	ld c,a			;7b39
	sla c		;7b3a   ; C: x 2
	rl b		;7b3c   ; B: a la izquierda, con el acarreo
	sla c		;7b3e   ; C: x 2
	rl b		;7b40   ; B: a la izquierda, con el acarreo
	ld (09037h),bc		;7b42   ; guarda ancho del dibujo, en puntos
donde_se_pinta:		; DE, su sitio en el cuadro; acarreo si no se ve
	push hl			;7b46   ; guarda HL mientras llama a recorta_a_la_ventana y dir_en_la_ventana
	call recorta_a_la_ventana		;7b47   ; por los cuatro lados
	jr c,donde_se_pinta_1		;7b4a   ; si: adelante, a 0x7B5A
	ld a,(0903dh)		;7b4c   ; linea donde se pinta
	ld b,a			;7b4f   ; linea donde se pinta, a B
	ld a,(0903bh)		;7b50   ; columna donde se pinta
	ld c,a			;7b53   ; columna donde se pinta, a C
	call dir_en_la_ventana		;7b54   ; DE, la direccion en el cuadro
	pop hl			;7b57   ; HL otra vez, como en 0x7B46
	or a			;7b58   ; sin acarreo; Z si A es cero
	ret			;7b59   ; fin de donde_se_pinta
donde_se_pinta_1:
	pop hl			;7b5a   ; saca HL, que se guardo antes de llegar aqui
	scf			;7b5b   ; acarreo: donde_se_pinta dice que no
	ret			;7b5c   ; sale con acarreo de donde_se_pinta
pinta_por_piezas:		; Una figura hecha de varias
	dec hl			;7b5d   ; HL, al byte de antes del dibujo
	push hl			;7b5e   ; HL pasa a IY
	pop iy		;7b5f   ; y ya esta en IY
	ld l,(iy+000h)		;7b61   ; cuantas piezas
	ld h,(iy+001h)		;7b64   ; la lista de piezas, byte alto
	ld b,a			;7b67
	call ultima_parte		;7b68   ; si va del reves, empieza por la ultima
	push hl			;7b6b   ; HL pasa a IY
	pop iy		;7b6c   ; y ya esta en IY
	ld a,(0905eh)		;7b6e   ; si va del reves
	jp pinta_partes_1		;7b71   ; una a una
pinta_por_piezas_1:
	exx			;7b74   ; cambia al otro juego de registros: X de donde cuelga
	ld e,(ix+014h)		;7b75   ; X de donde cuelga
	ld d,(ix+015h)		;7b78   ; X de donde cuelga, byte alto
	ld (09047h),de		;7b7b   ; guarda la X de la figura entera
	ld l,(ix+009h)		;7b7f   ; X
	ld h,(ix+00ah)		;7b82   ; X, byte alto
	or a			;7b85   ; sin acarreo, para restar bien
	sbc hl,de		;7b86   ; HL - DE
	ld (09033h),hl		;7b88   ; guarda columnas que se recortan del trozo
	ld e,(ix+012h)		;7b8b   ; Y de donde cuelga
	ld d,(ix+013h)		;7b8e   ; Y de donde cuelga, byte alto
	ld (09049h),de		;7b91   ; guarda la Y de la figura entera
	ld l,(ix+007h)		;7b95   ; Y
	ld h,(ix+008h)		;7b98   ; Y, byte alto
	or a			;7b9b   ; sin acarreo, para restar bien
	sbc hl,de		;7b9c   ; HL - DE
	ld (09035h),hl		;7b9e   ; guarda lineas que se recortan del trozo
	exx			;7ba1   ; vuelve a los de antes: la cadena de la que cuelga
pinta_por_piezas_2:
	ld e,(ix+016h)		;7ba2   ; la cadena de la que cuelga
	ld d,(ix+017h)		;7ba5   ; la cadena, byte alto
	ld a,e			;7ba8   ; DE es cero? (la cadena, byte alto)
	or d			;7ba9   ; cero si los dos bytes de DE lo son
	ret z			;7baa   ; sale de pinta_por_piezas si es cero
	push de			;7bab   ; DE pasa a IY
	pop iy		;7bac   ; y ya esta en IY
	dec hl			;7bae   ; HL, al byte de antes
	ld c,b			;7baf
	ld b,(iy+000h)		;7bb0   ; cuantas piezas
	inc iy		;7bb3   ; IY al byte siguiente
	ld de,(0905eh)		;7bb5   ; si va del reves
	push hl			;7bb9   ; guarda HL mientras llama a pieza_de_la_cadena
	call pieza_de_la_cadena		;7bba   ; cada pieza, en su parte del camino del ancla a la punta
	ld b,001h		;7bbd   ; 1 vueltas
	pop hl			;7bbf   ; HL otra vez, como en 0x7BB9
	inc hl			;7bc0   ; HL al byte siguiente, para la proxima
	inc hl			;7bc1   ; HL al byte siguiente, para la proxima
	bit 6,c		;7bc2   ; bit 6 de C?
	ret nz			;7bc4   ; sale de pinta_por_piezas si no es cero
pieza_de_la_cadena:		; Cada pieza, en su parte del camino del ancla a la punta
	push bc			;7bc5   ; guarda BC mientras llama a parte_del_camino y medidas_del_dibujo
	push iy		;7bc6   ; guarda IY mientras llama a parte_del_camino y medidas_del_dibujo
	push ix		;7bc8   ; guarda IX mientras llama a parte_del_camino y medidas_del_dibujo
	push hl			;7bca   ; guarda HL mientras llama a parte_del_camino y medidas_del_dibujo
	push de			;7bcb   ; guarda DE mientras llama a parte_del_camino y medidas_del_dibujo
	ld a,(hl)			;7bcc   ; lee el byte que toca
	inc hl			;7bcd   ; HL al byte siguiente, que es el que toca
	ld h,(hl)			;7bce
	ld l,a			;7bcf
	xor a			;7bd0   ; A a cero, y sin acarreo
	bit 7,h		;7bd1   ; bit 7 de H?
	jr z,pieza_de_la_cadena_1		;7bd3   ; no: adelante, a 0x7BD7: si va del reves
	ld a,004h		;7bd5   ; 4, para si va del reves
pieza_de_la_cadena_1:
	xor e			;7bd7   ; 4, para si va del reves, comparado, bit a bit, con E
	ld (0905eh),a		;7bd8   ; guarda si va del reves
	ld (09059h),hl		;7bdb   ; guarda la lista de piezas
	ld de,(09033h)		;7bde   ; columnas que se recortan del trozo
	ld a,(iy+000h)		;7be2   ; en que parte del camino, a lo ancho
	call parte_del_camino		;7be5   ; DE, A 64avos de DE
	ld hl,(09047h)		;7be8   ; la X de la figura entera
	add hl,de			;7beb   ; la X de la figura entera + DE
	ld (09043h),hl		;7bec   ; guarda la X de lo que se pinta
	ld de,(09035h)		;7bef   ; lineas que se recortan del trozo
	ld a,(iy+001h)		;7bf3   ; en que parte del camino, a lo alto
	call parte_del_camino		;7bf6   ; DE, A 64avos de DE
	ld hl,(09049h)		;7bf9   ; la Y de la figura entera
	add hl,de			;7bfc   ; la Y de la figura entera + DE
	ld (09045h),hl		;7bfd   ; guarda la Y de lo que se pinta
	ld hl,(09059h)		;7c00   ; la lista de piezas
	call medidas_del_dibujo		;7c03   ; ancho, alto y si lleva colores
	call pinta_un_dibujo		;7c06   ; si cae dentro de la ventana
	pop de			;7c09   ; DE otra vez, como en 0x7BCB
	pop hl			;7c0a   ; HL otra vez, como en 0x7BCA
	pop ix		;7c0b   ; IX otra vez, como en 0x7BC8
	pop iy		;7c0d   ; IY otra vez, como en 0x7BC6
	inc iy		;7c0f   ; IY al byte siguiente
	inc iy		;7c11   ; IY al byte siguiente
	pop bc			;7c13   ; BC otra vez, como en 0x7BC5
	bit 6,c		;7c14   ; bit 6 de C?
	jr z,pieza_de_la_cadena_2		;7c16   ; no: adelante, a 0x7C1A
	inc hl			;7c18   ; HL al byte siguiente, para la proxima
	inc hl			;7c19   ; HL al byte siguiente, para la proxima
pieza_de_la_cadena_2:
	djnz pieza_de_la_cadena		;7c1a   ; repite desde 0x7BC5, 1 vueltas
	ret			;7c1c   ; fin de pieza_de_la_cadena
parte_del_camino:		; DE, A 64avos de DE
	ld c,a			;7c1d
	and 07fh		;7c1e   ; A: solo los bits de 0x7F
	bit 7,d		;7c20   ; bit 7 de D?
	jr nz,parte_del_camino_1		;7c22   ; si: adelante, a 0x7C3B: HL = A x DE
	call multiplica		;7c24   ; HL = A x DE
	ld d,000h		;7c27
	add hl,hl			;7c29   ; x 2: HL = A x DE
	rl d		;7c2a   ; D: a la izquierda, con el acarreo
	add hl,hl			;7c2c   ; x 2: HL = A x DE
	rl d		;7c2d   ; D: a la izquierda, con el acarreo
	ld e,h			;7c2f   ; el producto, byte alto, a E
	bit 7,c		;7c30   ; bit 7 de C?
	ret z			;7c32   ; sale de parte_del_camino si es cero
	ld hl,00000h		;7c33
	or a			;7c36   ; sin acarreo, para restar bien
	sbc hl,de		;7c37   ; HL - DE
	ex de,hl			;7c39   ; HL pasa a DE, y al reves
	ret			;7c3a   ; fin de parte_del_camino
parte_del_camino_1:
	ld hl,00000h		;7c3b
	or a			;7c3e   ; sin acarreo, para restar bien
	sbc hl,de		;7c3f   ; HL - DE
	ex de,hl			;7c41   ; HL pasa a DE, y al reves
	call multiplica		;7c42   ; HL = A x DE
	ld d,000h		;7c45
	add hl,hl			;7c47   ; x 2: HL = A x DE
	rl d		;7c48   ; D: a la izquierda, con el acarreo
	add hl,hl			;7c4a   ; x 2: HL = A x DE
	rl d		;7c4b   ; D: a la izquierda, con el acarreo
	ld e,h			;7c4d   ; el producto, byte alto, a E
	bit 7,c		;7c4e   ; bit 7 de C?
	ret nz			;7c50   ; sale de parte_del_camino si no es cero
	ld hl,00000h		;7c51
	sbc hl,de		;7c54   ; HL - DE
	ex de,hl			;7c56   ; HL pasa a DE, y al reves
	ret			;7c57   ; fin de parte_del_camino
pinta_partes_1:		; Una a una
	push bc			;7c58   ; guarda BC mientras llama a solo_la_x y medidas_del_dibujo
	push iy		;7c59   ; guarda IY mientras llama a solo_la_x y medidas_del_dibujo
	push ix		;7c5b   ; guarda IX mientras llama a solo_la_x y medidas_del_dibujo
	push af			;7c5d   ; guarda A y banderas mientras llama a solo_la_x y medidas_del_dibujo
	ld c,(iy+001h)		;7c5e   ; X de la pieza
	ld e,a			;7c61   ; si va del reves, a E
	or a			;7c62   ; si va del reves: es cero?
	jr z,pinta_partes_1_1		;7c63   ; si: adelante, a 0x7C68: Y de la pieza
	ld c,(iy+002h)		;7c65   ; X de la pieza, del reves
pinta_partes_1_1:
	ld a,(iy+000h)		;7c68   ; Y de la pieza
	push bc			;7c6b   ; guarda BC: hace falta para otra cosa
	ld c,a			;7c6c   ; Y de la pieza, a C
	ld b,000h		;7c6d   ; B a cero: solo cuenta C
	and 080h		;7c6f   ; Y de la pieza: solo los bits de 0x80
	jr z,pinta_partes_1_2		;7c71   ; si: adelante, a 0x7C74: Y
	dec b			;7c73   ; B a cero: solo cuenta C - 1
pinta_partes_1_2:
	ld l,(ix+007h)		;7c74   ; Y
	ld h,(ix+008h)		;7c77   ; Y, byte alto
	add hl,bc			;7c7a   ; HL + BC
	ld (09045h),hl		;7c7b   ; guarda la Y de lo que se pinta
	pop bc			;7c7e   ; BC otra vez, como en 0x7C6B
	ld b,000h		;7c7f
	bit 7,c		;7c81   ; bit 7 de C?
	jr z,pinta_partes_1_3		;7c83   ; no: adelante, a 0x7C86: solo su X
	dec b			;7c85
pinta_partes_1_3:
	call solo_la_x		;7c86   ; solo su X
	add hl,bc			;7c89   ; HL + BC
	ld (09043h),hl		;7c8a   ; guarda la X de lo que se pinta
	ld l,(iy+003h)		;7c8d   ; su dibujo
	ld h,(iy+004h)		;7c90   ; su dibujo, byte alto
	xor a			;7c93   ; A a cero, y sin acarreo
	bit 7,h		;7c94   ; bit 7 de su dibujo, byte alto?
	jr z,pinta_partes_1_4		;7c96   ; no: adelante, a 0x7C9C: si va del reves
	ld a,004h		;7c98   ; 4, para si va del reves
	res 7,h		;7c9a   ; quita el bit 7 de su dibujo, byte alto
pinta_partes_1_4:
	xor e			;7c9c   ; 4, para si va del reves, comparado, bit a bit, con E
	ld (0905eh),a		;7c9d   ; guarda si va del reves
	call medidas_del_dibujo		;7ca0   ; ancho, alto y si lleva colores
	call pinta_la_del_reves		;7ca3   ; con su sitio propio
	pop af			;7ca6   ; A y banderas otra vez: sin mascara
	pop ix		;7ca7   ; IX otra vez: sin mascara
	pop iy		;7ca9   ; IY otra vez: sin mascara
	ld de,00005h		;7cab   ; 5: para sumarlo
	bit 4,(ix+000h)		;7cae   ; sin mascara?
	jr z,pinta_partes_1_5		;7cb2   ; no: adelante, a 0x7CB7
	ld de,0fffbh		;7cb4   ; 5 menos, al sumarlo
pinta_partes_1_5:
	add iy,de		;7cb7   ; IY, 5 menos: a lo que sigue
	pop bc			;7cb9   ; BC otra vez, como en 0x7C58
	djnz pinta_partes_1		;7cba   ; repite desde 0x7C58, B vueltas: X de la pieza
	ret			;7cbc   ; fin de pinta_partes_1
pinta_la_del_reves:		; Con su sitio propio
	bit 7,b		;7cbd   ; bit 7 de B?
	jp z,pinta_un_dibujo		;7cbf   ; no: si cae dentro de la ventana
	res 7,b		;7cc2   ; quita el bit 7 de B
	ld de,(09043h)		;7cc4   ; la X de lo que se pinta
	ld (09047h),de		;7cc8   ; guarda la X de la figura entera
	ld de,(09045h)		;7ccc   ; la Y de lo que se pinta
	ld (09049h),de		;7cd0   ; guarda la Y de la figura entera
	ld e,(ix+014h)		;7cd4   ; X de donde cuelga
	ld d,(ix+015h)		;7cd7   ; X de donde cuelga, byte alto
	ld (09033h),de		;7cda   ; guarda columnas que se recortan del trozo
	ld e,(ix+012h)		;7cde   ; Y de donde cuelga
	ld d,(ix+013h)		;7ce1   ; Y de donde cuelga, byte alto
	ld (09035h),de		;7ce4   ; guarda lineas que se recortan del trozo
	jp pinta_por_piezas_2		;7ce8   ; atras, a 0x7BA2: la cadena de la que cuelga
ultima_parte:		; Si va del reves, empieza por la ultima
	bit 4,(ix+000h)		;7ceb   ; sin mascara?
	ret z			;7cef   ; no: sale de ultima_parte
	ld a,b			;7cf0
	dec a			;7cf1
	ld e,a			;7cf2
	add a,a			;7cf3   ; cada pieza son cinco bytes
	add a,a			;7cf4   ; cada pieza son cinco bytes
	add a,e			;7cf5
	ld e,a			;7cf6
	ld d,000h		;7cf7   ; D a cero: solo cuenta E
	add hl,de			;7cf9   ; HL + DE
	ret			;7cfa   ; fin de ultima_parte
sitio_de_la_figura:		; Su X y su Y
	ld l,(ix+007h)		;7cfb   ; Y
	ld h,(ix+008h)		;7cfe   ; Y, byte alto
	ld (09045h),hl		;7d01   ; guarda la Y de lo que se pinta
solo_la_x:		; Solo su X
	ld l,(ix+009h)		;7d04   ; X
	ld h,(ix+00ah)		;7d07   ; X, byte alto
	ld (09043h),hl		;7d0a   ; guarda la X de lo que se pinta
	ret			;7d0d   ; fin de solo_la_x
recorta_a_la_ventana:		; Por los cuatro lados
	ld a,(09043h)		;7d0e   ; la X de lo que se pinta
	and 0fch		;7d11   ; la X de lo que se pinta: solo los bits de 0xFC
	ld (09043h),a		;7d13   ; guarda la X de lo que se pinta
	ld hl,00000h		;7d16
	ld (0904bh),hl		;7d19   ; guarda puntos que se quedan fuera por la izquierda
	ld (0904dh),hl		;7d1c   ; guarda lineas que se quedan fuera por arriba
	call recorta_a_lo_ancho		;7d1f   ; acarreo si no se ve nada
	ret c			;7d22   ; sale de recorta_a_la_ventana si recorta_a_lo_ancho vuelve con C
	jr recorta_a_lo_ancho_3		;7d23   ; adelante, a 0x7D70: la Y de lo que se pinta
recorta_a_lo_ancho:		; Acarreo si no se ve nada
	ld hl,(09043h)		;7d25   ; la X de lo que se pinta
	ld de,(0902fh)		;7d28   ; X de la esquina de la ventana, en puntos
	xor a			;7d2c   ; A a cero, y sin acarreo
	sbc hl,de		;7d2d   ; la X de lo que se pinta - X de la esquina de la ventana, en puntos
	jp p,recorta_a_lo_ancho_1		;7d2f   ; la diferencia es positiva: empieza dentro de la ventana
	ld de,(09037h)		;7d32   ; ancho del dibujo, en puntos
	add hl,de			;7d36   ; la X de lo que se pinta + ancho del dibujo, en puntos
	ccf			;7d37   ; el acarreo, del reves: ahora avisa de lo contrario
	ret c			;7d38   ; sale de recorta_a_lo_ancho si hay acarreo
	ld a,l			;7d39   ; la X de lo que se pinta, byte bajo, a A
	or h			;7d3a   ; la X de lo que se pinta, byte bajo, junto con la X de lo que se pinta, byte alto
	scf			;7d3b   ; acarreo: recorta_a_lo_ancho dice que no
	ret z			;7d3c   ; sale de recorta_a_lo_ancho si es cero
	ld bc,00000h		;7d3d
	ld (0903bh),bc		;7d40   ; guarda columna donde se pinta
	ld (0903fh),hl		;7d44   ; guarda ancho que se ve
	ex de,hl			;7d47   ; HL pasa a DE: la X de lo que se pinta
	or a			;7d48   ; sin acarreo, para restar bien
	sbc hl,de		;7d49   ; ancho del dibujo, en puntos - la X de lo que se pinta
	ld (0904bh),hl		;7d4b   ; guarda puntos que se quedan fuera por la izquierda
	ret			;7d4e   ; fin de recorta_a_lo_ancho
recorta_a_lo_ancho_1:
	ex de,hl			;7d4f   ; HL pasa a DE, y al reves
	ld hl,(07827h)		;7d50   ; ancho de la ventana, en puntos
	or a			;7d53   ; sin acarreo, para restar bien
	sbc hl,de		;7d54   ; ancho de la ventana, en puntos - la X de lo que se pinta
	ret c			;7d56   ; sale de recorta_a_lo_ancho si hay acarreo
	scf			;7d57   ; acarreo: recorta_a_lo_ancho dice que no
	ret z			;7d58   ; sale de recorta_a_lo_ancho si es cero
	ld (0903bh),de		;7d59   ; guarda columna donde se pinta
	ld (0903fh),hl		;7d5d   ; guarda ancho que se ve
	ld de,(09037h)		;7d60   ; ancho del dibujo, en puntos
	or a			;7d64   ; sin acarreo, para restar bien
	sbc hl,de		;7d65   ; ancho de la ventana, en puntos - ancho del dibujo, en puntos
	jr c,recorta_a_lo_ancho_2		;7d67   ; si: adelante, a 0x7D6E
	ld (0903fh),de		;7d69   ; guarda ancho que se ve
	ret			;7d6d   ; fin de recorta_a_lo_ancho
recorta_a_lo_ancho_2:
	or a			;7d6e   ; sin acarreo; Z si A es cero
	ret			;7d6f   ; fin de recorta_a_lo_ancho
recorta_a_lo_ancho_3:
	ld hl,(09045h)		;7d70   ; la Y de lo que se pinta
	ld de,(09031h)		;7d73   ; Y de la esquina de la ventana, en puntos
	xor a			;7d77   ; A a cero, y sin acarreo
	sbc hl,de		;7d78   ; la Y de lo que se pinta - Y de la esquina de la ventana, en puntos
	jp p,recorta_a_lo_ancho_4		;7d7a   ; la diferencia es positiva: empieza dentro de la ventana
	ld de,(09039h)		;7d7d   ; alto del dibujo
	add hl,de			;7d81   ; la Y de lo que se pinta + alto del dibujo
	ccf			;7d82   ; el acarreo, del reves: ahora avisa de lo contrario
	ret c			;7d83   ; sale de recorta_a_lo_ancho si hay acarreo
	ld a,l			;7d84   ; la Y de lo que se pinta, byte bajo, a A
	or h			;7d85   ; la Y de lo que se pinta, byte bajo, junto con la Y de lo que se pinta, byte alto
	scf			;7d86   ; acarreo: recorta_a_lo_ancho dice que no
	ret z			;7d87   ; sale de recorta_a_lo_ancho si es cero
	ld bc,00000h		;7d88
	ld (0903dh),bc		;7d8b   ; guarda linea donde se pinta
	ld (09041h),hl		;7d8f   ; guarda alto que se ve
	ex de,hl			;7d92   ; HL pasa a DE: la Y de lo que se pinta
	or a			;7d93   ; sin acarreo, para restar bien
	sbc hl,de		;7d94   ; alto del dibujo - la Y de lo que se pinta
	ld (0904dh),hl		;7d96   ; guarda lineas que se quedan fuera por arriba
	ret			;7d99   ; fin de recorta_a_lo_ancho
recorta_a_lo_ancho_4:
	ex de,hl			;7d9a   ; HL pasa a DE, y al reves
	ld hl,(07829h)		;7d9b   ; alto de la ventana, en puntos
	or a			;7d9e   ; sin acarreo, para restar bien
	sbc hl,de		;7d9f   ; alto de la ventana, en puntos - la Y de lo que se pinta
	ret c			;7da1   ; sale de recorta_a_lo_ancho si hay acarreo
	scf			;7da2   ; acarreo: recorta_a_lo_ancho dice que no
	ret z			;7da3   ; sale de recorta_a_lo_ancho si es cero
	ld (0903dh),de		;7da4   ; guarda linea donde se pinta
	ld (09041h),hl		;7da8   ; guarda alto que se ve
	ld de,(09039h)		;7dab   ; alto del dibujo
	xor a			;7daf   ; A a cero, y sin acarreo
	sbc hl,de		;7db0   ; alto de la ventana, en puntos - alto del dibujo
	jr c,recorta_a_lo_ancho_5		;7db2   ; si: adelante, a 0x7DB9
	ld (09041h),de		;7db4   ; guarda alto que se ve
	ret			;7db8   ; fin de recorta_a_lo_ancho
recorta_a_lo_ancho_5:
	or a			;7db9   ; sin acarreo; Z si A es cero
	ret			;7dba   ; fin de recorta_a_lo_ancho
donde_mira_la_ventana:		; La X y la Y de su esquina
	ld hl,(07801h)		;7dbb   ; Y de la ventana
	ld (09031h),hl		;7dbe   ; guarda Y de la esquina de la ventana, en puntos
	ld hl,(077ffh)		;7dc1   ; X de la ventana
	ld a,l			;7dc4   ; X de la ventana, byte bajo, a A
	and 0fch		;7dc5   ; X de la ventana, byte bajo: solo los bits de 0xFC
	ld l,a			;7dc7   ; X de la ventana, byte bajo, a L
	ld (0902fh),hl		;7dc8   ; guarda X de la esquina de la ventana, en puntos
	ret			;7dcb   ; fin de donde_mira_la_ventana
vuelca_en_la_vram:		; El cuadro a la pantalla, fila a fila
	exx			;7dcc   ; cambia al otro juego de registros: los colores del cuadro
	ld de,02000h		;7dcd
	ld hl,091aah		;7dd0   ; los colores del cuadro
	exx			;7dd3   ; vuelve a los de antes: el cuadro donde se monta la imagen
	ld hl,0a800h		;7dd4   ; el cuadro donde se monta la imagen
	ld de,00000h		;7dd7
	ld a,(08379h)		;7dda   ; cada numero, con sus bits al reves
	ld b,a			;7ddd   ; cada numero, con sus bits al reves, a B
vuelca_una_fila:		; Ocho lineas y sus colores
	push bc			;7dde   ; guarda BC: el bucle lo gasta
	push hl			;7ddf   ; guarda HL: el bucle lo gasta
	di			;7de0   ; sin interrupciones mientras: al VDP
	ld a,e			;7de1   ; la direccion de la VRAM, byte bajo
	out (099h),a		;7de2   ; al VDP
	ld a,d			;7de4   ; la direccion de la VRAM, byte alto
	and 03fh		;7de5   ; solo 14 bits de direccion
	or 040h		;7de7   ; bit 6: es para escribir
	out (099h),a		;7de9   ; al VDP
	ex (sp),hl			;7deb   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;7dec   ; tiempo muerto: el VDP no va mas deprisa
	ld bc,00020h		;7ded   ; 32: una fila del mapa mas abajo
	ld a,c			;7df0   ; 32: una fila del mapa mas abajo, byte bajo, a A
vuelca_una_fila_1:
	ex af,af'			;7df1   ; guarda A en el otro juego: a la VRAM
	push hl			;7df2   ; guarda HL: hace falta para otra cosa (a la VRAM)
	ld a,(hl)			;7df3   ; lee el cuadro donde se monta la imagen
	out (098h),a		;7df4   ; a la VRAM
	add hl,bc			;7df6   ; HL + 32: una fila del mapa mas abajo
	ld a,(hl)			;7df7   ; lee el cuadro donde se monta la imagen
	out (098h),a		;7df8   ; a la VRAM
	add hl,bc			;7dfa   ; 32: una fila del mapa mas abajo + 32: una fila del mapa mas abajo
	ld a,(hl)			;7dfb   ; lee el cuadro donde se monta la imagen
	out (098h),a		;7dfc   ; a la VRAM
	add hl,bc			;7dfe   ; 32: una fila del mapa mas abajo + 32: una fila del mapa mas abajo
	ld a,(hl)			;7dff   ; lee el cuadro donde se monta la imagen
	out (098h),a		;7e00   ; a la VRAM
	add hl,bc			;7e02   ; 32: una fila del mapa mas abajo + 32: una fila del mapa mas abajo
	ld a,(hl)			;7e03   ; lee el cuadro donde se monta la imagen
	out (098h),a		;7e04   ; a la VRAM
	add hl,bc			;7e06   ; 32: una fila del mapa mas abajo + 32: una fila del mapa mas abajo
	ld a,(hl)			;7e07   ; lee el cuadro donde se monta la imagen
	out (098h),a		;7e08   ; a la VRAM
	add hl,bc			;7e0a   ; 32: una fila del mapa mas abajo + 32: una fila del mapa mas abajo
	ld a,(hl)			;7e0b   ; lee el cuadro donde se monta la imagen
	out (098h),a		;7e0c   ; a la VRAM
	add hl,bc			;7e0e   ; 32: una fila del mapa mas abajo + 32: una fila del mapa mas abajo
	ld a,(hl)			;7e0f   ; lee el cuadro donde se monta la imagen
	out (098h),a		;7e10   ; a la VRAM
	add hl,bc			;7e12   ; 32: una fila del mapa mas abajo + 32: una fila del mapa mas abajo
	pop hl			;7e13   ; HL otra vez, como en 0x7DF2
	inc hl			;7e14   ; HL al byte siguiente, para la proxima
	ex af,af'			;7e15   ; recupera el A guardado
	dec a			;7e16   ; 32: una fila del mapa mas abajo, byte bajo - 1
	jr nz,vuelca_una_fila_1		;7e17   ; no: atras, a 0x7DF1: a la VRAM
	exx			;7e19   ; cambia al otro juego de registros: al VDP
	ld a,e			;7e1a   ; la direccion de la VRAM, byte bajo
	out (099h),a		;7e1b   ; al VDP
	ld a,d			;7e1d   ; la direccion de la VRAM, byte alto
	and 03fh		;7e1e   ; solo 14 bits de direccion
	or 040h		;7e20   ; bit 6: es para escribir
	out (099h),a		;7e22   ; al VDP
	ld c,020h		;7e24
	push hl			;7e26   ; guarda HL: el bucle lo gasta
vuelca_una_fila_2:
	ld b,008h		;7e27   ; 8 vueltas
	ld a,(hl)			;7e29   ; lee el byte que toca: a la VRAM
vuelca_una_fila_3:
	out (098h),a		;7e2a   ; a la VRAM
	djnz vuelca_una_fila_3		;7e2c   ; repite desde 0x7E2A, 8 vueltas: a la VRAM
	inc hl			;7e2e   ; HL al byte siguiente, para la proxima
	dec c			;7e2f
	jr nz,vuelca_una_fila_2		;7e30   ; no: atras, a 0x7E27: 8 vueltas
	pop hl			;7e32   ; HL otra vez, como en 0x7E26
	ld c,020h		;7e33
	add hl,bc			;7e35   ; HL + BC
	inc d			;7e36
	exx			;7e37   ; vuelve a los de antes
	ei			;7e38   ; vuelven las interrupciones, y con ellas la musica
	pop hl			;7e39   ; HL otra vez, como en 0x7DDF
	inc h			;7e3a
	inc d			;7e3b
	pop bc			;7e3c   ; BC otra vez, como en 0x7DDE
	djnz vuelca_una_fila		;7e3d   ; repite desde 0x7DDE, B vueltas: al VDP
	ret			;7e3f   ; fin de vuelca_una_fila
dir_en_la_ventana:		; DE, la direccion en el cuadro
	ld a,(07823h)		;7e40   ; columna de la ventana en la pantalla
	add a,c			;7e43   ; columna de la ventana en la pantalla + C
	ld c,a			;7e44
	ld a,(07825h)		;7e45   ; linea de la ventana en la pantalla
	add a,b			;7e48   ; linea de la ventana en la pantalla + B
	ld b,a			;7e49
dir_cuadro:		; DE, la direccion en el cuadro de B y C
	xor a			;7e4a   ; A a cero, para si cae en media columna
	ld e,a			;7e4b
	srl c		;7e4c   ; C: entre 2
	srl c		;7e4e   ; C: entre 2
	srl c		;7e50   ; C: entre 2
	adc a,000h		;7e52   ; A + 0, con el acarreo
	ld (0905fh),a		;7e54   ; guarda si cae en media columna
	ld a,b			;7e57
	srl a		;7e58   ; A: entre 2
	rr e		;7e5a   ; E: a la derecha, con el acarreo
	srl a		;7e5c   ; A: entre 2
	rr e		;7e5e   ; E: a la derecha, con el acarreo
	srl a		;7e60   ; A: entre 2
	rr e		;7e62   ; E: a la derecha, con el acarreo
	add a,0a8h		;7e64   ; A + 0xA8
	ld d,a			;7e66
	ld a,c			;7e67
	add a,e			;7e68
	ld e,a			;7e69
	ret			;7e6a   ; fin de dir_cuadro
suelto_suma_sin_cuadrar:		; B y C con el sitio de la ventana; nadie la llama
	ld a,(07823h)		;7e6b   ; columna de la ventana en la pantalla
	add a,c			;7e6e   ; columna de la ventana en la pantalla + C
	ld c,a			;7e6f
	ld a,(07825h)		;7e70   ; linea de la ventana en la pantalla
	add a,b			;7e73   ; linea de la ventana en la pantalla + B
	ld b,a			;7e74
dir_vram:		; DE, la direccion de B y C en la pantalla
	xor a			;7e75   ; A a cero, para si cae en media columna
	srl c		;7e76   ; C: entre 2
	srl c		;7e78   ; C: entre 2
	srl c		;7e7a   ; C: entre 2
	adc a,000h		;7e7c   ; A + 0, con el acarreo
	ld (0905fh),a		;7e7e   ; guarda si cae en media columna
	ld a,b			;7e81
	and 007h		;7e82   ; A: solo los bits de 7
	sla c		;7e84   ; C: x 2
	sla c		;7e86   ; C: x 2
	sla c		;7e88   ; C: x 2
	add a,c			;7e8a
	ld e,a			;7e8b
	ld a,b			;7e8c
	rra			;7e8d   ; A: a la derecha: el bit 0 sale al acarreo
	rra			;7e8e   ; A: a la derecha: el bit 0 sale al acarreo
	rra			;7e8f   ; A: a la derecha: el bit 0 sale al acarreo
	and 01fh		;7e90   ; A: solo los bits de 0x1F
	ld d,a			;7e92
	ret			;7e93   ; fin de dir_vram
color_en_la_ventana:		; DE, la direccion de los colores
	call suma_la_ventana		;7e94   ; B y C, con su sitio
	jr dir_color		;7e97   ; DE, la direccion de los colores de B y C
suelto_color_en_vram:		; Nadie la llama
	call suma_la_ventana		;7e99   ; B y C, con su sitio
	jr color_en_vram		;7e9c   ; lo mismo, 0x2000 mas alla
suma_la_ventana:		; B y C, con su sitio
	ld a,(07823h)		;7e9e   ; columna de la ventana en la pantalla
	add a,c			;7ea1   ; columna de la ventana en la pantalla + C
	ld c,a			;7ea2
	ld a,(07825h)		;7ea3   ; linea de la ventana en la pantalla
	add a,b			;7ea6   ; linea de la ventana en la pantalla + B
	and 0f8h		;7ea7   ; A: solo los bits de 0xF8
	ld b,a			;7ea9
	ret			;7eaa   ; fin de suma_la_ventana
color_en_vram:		; Lo mismo, 0x2000 mas alla
	call dir_vram		;7eab   ; DE, la direccion de B y C en la pantalla
	set 5,d		;7eae   ; pone el bit 5 de direccion de la VRAM, byte alto
	ret			;7eb0   ; fin de color_en_vram
dir_color:		; DE, la direccion de los colores de B y C
	ld de,091aah		;7eb1   ; los colores del cuadro
	srl c		;7eb4   ; entre 8: los colores del cuadro
	srl c		;7eb6   ; entre 8: los colores del cuadro
	srl c		;7eb8   ; entre 8: los colores del cuadro
	ld l,b			;7eba
	ld h,000h		;7ebb   ; H a cero, para multiplicar solo L
	add hl,hl			;7ebd   ; x 4: los colores del cuadro
	add hl,hl			;7ebe   ; HL x 2, y ya esta
	add hl,de			;7ebf   ; HL + los colores del cuadro
	ld e,c			;7ec0
	ld b,000h		;7ec1   ; B a cero: solo cuenta C
	add hl,bc			;7ec3   ; los colores del cuadro + BC
	ex de,hl			;7ec4   ; HL pasa a DE, y al reves
	ret			;7ec5   ; fin de dir_color
desde_donde_se_ve:		; HL, lo que se salta del dibujo por estar fuera
	ld a,(09060h)		;7ec6   ; si es un dibujo de fondo
	bit 4,a		;7ec9   ; bit 4 de si es un dibujo de fondo?
	jr nz,salta_lo_recortado_2		;7ecb   ; si: HL, lo que hay que saltarse del dibujo
salta_lo_recortado:		; HL, lo que hay que saltarse del dibujo
	ld hl,00000h		;7ecd
	ld de,(0904dh)		;7ed0   ; lineas que se quedan fuera por arriba
	or a			;7ed4   ; sin acarreo, para restar bien
	sbc hl,de		;7ed5   ; HL - lineas que se quedan fuera por arriba
	jr z,salta_lo_recortado_1		;7ed7   ; si: adelante, a 0x7EDF: ancho que se ve
	ld a,(0905bh)		;7ed9   ; ancho del dibujo, en medias columnas
	call multiplica		;7edc   ; HL = A x DE
salta_lo_recortado_1:
	ld a,(0903fh)		;7edf   ; ancho que se ve
	srl a		;7ee2   ; entre 4: ancho que se ve
	srl a		;7ee4   ; entre 4: ancho que se ve
	ld (0903fh),a		;7ee6   ; guarda ancho que se ve
	ld de,(0904bh)		;7ee9   ; puntos que se quedan fuera por la izquierda
	ld d,000h		;7eed   ; D a cero: solo cuenta E
	srl e		;7eef   ; E: entre 2
	srl e		;7ef1   ; E: entre 2
	ld a,(0905eh)		;7ef3   ; si va del reves
	and 004h		;7ef6   ; si va del reves: solo los bits de 4
	jr nz,salta_lo_recortado_3		;7ef8   ; no: adelante, a 0x7EFC: ancho del dibujo, en medias columnas
	add hl,de			;7efa   ; el producto + DE
	ret			;7efb   ; fin de salta_lo_recortado
salta_lo_recortado_3:
	ld bc,(0905bh)		;7efc   ; ancho del dibujo, en medias columnas
	ld b,d			;7f00   ; D a cero: solo cuenta E, a B
	dec c			;7f01
	add hl,bc			;7f02   ; el producto + BC
	sbc hl,de		;7f03   ; el producto - DE
	ret			;7f05   ; fin de salta_lo_recortado
salta_lo_recortado_2:		; HL, lo que hay que saltarse del dibujo
	ld hl,00000h		;7f06
	ld de,(0904dh)		;7f09   ; lineas que se quedan fuera por arriba
	or a			;7f0d   ; sin acarreo, para restar bien
	sbc hl,de		;7f0e   ; HL - lineas que se quedan fuera por arriba
	jr z,salta_lo_recortado_2_1		;7f10   ; si: adelante, a 0x7F1A: ancho que se ve
	ld a,(0905bh)		;7f12   ; ancho del dibujo, en medias columnas
	srl a		;7f15   ; entre 2: ancho del dibujo, en medias columnas
	call multiplica		;7f17   ; HL = A x DE
salta_lo_recortado_2_1:
	ld a,(0903fh)		;7f1a   ; ancho que se ve
	srl a		;7f1d   ; entre 4: ancho que se ve
	srl a		;7f1f   ; entre 4: ancho que se ve
	ld (0903fh),a		;7f21   ; guarda ancho que se ve
	xor a			;7f24   ; A a cero, y sin acarreo
	ld de,(0904bh)		;7f25   ; puntos que se quedan fuera por la izquierda
	ld d,000h		;7f29
	srl e		;7f2b   ; E: entre 2
	srl e		;7f2d   ; E: entre 2
	srl e		;7f2f   ; E: entre 2
	adc a,000h		;7f31   ; A + 0, con el acarreo
	ld (09061h),a		;7f33   ; guarda si empieza en media columna
	ld a,(0905eh)		;7f36   ; si va del reves
	and 004h		;7f39   ; si va del reves: solo los bits de 4
	jr nz,salta_lo_recortado_2_2		;7f3b   ; no: adelante, a 0x7F3F: ancho del dibujo, en medias columnas
	add hl,de			;7f3d   ; el producto + DE
	ret			;7f3e   ; fin de salta_lo_recortado_2
salta_lo_recortado_2_2:
	ld bc,(0905bh)		;7f3f   ; ancho del dibujo, en medias columnas
	srl c		;7f43   ; entre 2: ancho del dibujo, en medias columnas
	ld b,d			;7f45
	dec c			;7f46
	add hl,bc			;7f47   ; el producto + BC
	sbc hl,de		;7f48   ; el producto - DE
	ret			;7f4a   ; fin de salta_lo_recortado_2
desde_donde_el_color:		; Lo mismo, para los colores
	ld a,(0903dh)		;7f4b   ; linea donde se pinta
	ld b,a			;7f4e   ; linea donde se pinta, a B
	ld a,(0903bh)		;7f4f   ; columna donde se pinta
	ld c,a			;7f52   ; columna donde se pinta, a C
	call color_en_la_ventana		;7f53   ; DE, la direccion de los colores
	ld (09055h),de		;7f56   ; guarda donde van los colores en el cuadro
	ld a,(09064h)		;7f5a   ; si lleva sus colores
	or a			;7f5d   ; si lleva sus colores: es cero?
	ret z			;7f5e   ; sale de desde_donde_el_color si es cero: si lleva sus colores
	ld hl,00000h		;7f5f
	ld de,(0904dh)		;7f62   ; lineas que se quedan fuera por arriba
	srl e		;7f66   ; lineas que se quedan fuera por arriba, byte bajo: entre 2
	srl e		;7f68   ; lineas que se quedan fuera por arriba, byte bajo: entre 2
	srl e		;7f6a   ; lineas que se quedan fuera por arriba, byte bajo: entre 2
	or a			;7f6c   ; sin acarreo, para restar bien
	sbc hl,de		;7f6d   ; HL - lineas que se quedan fuera por arriba
	jr z,desde_donde_el_color_1		;7f6f   ; si: adelante, a 0x7F79: lo que se salta de los colores
	ld a,(0905bh)		;7f71   ; ancho del dibujo, en medias columnas
	srl a		;7f74   ; entre 2: ancho del dibujo, en medias columnas
	call multiplica		;7f76   ; HL = A x DE
desde_donde_el_color_1:
	ld (0904fh),hl		;7f79   ; guarda lo que se salta de los colores
	ld de,(0904bh)		;7f7c   ; puntos que se quedan fuera por la izquierda
	ld d,000h		;7f80   ; D a cero: solo cuenta E
	srl e		;7f82   ; E: entre 2
	srl e		;7f84   ; E: entre 2
	srl e		;7f86   ; E: entre 2
	ld a,(0905eh)		;7f88   ; si va del reves
	and 004h		;7f8b   ; si va del reves: solo los bits de 4
	jr nz,desde_donde_el_color_2		;7f8d   ; no: adelante, a 0x7F91: ancho del dibujo, en medias columnas
	add hl,de			;7f8f   ; el producto + DE
	ret			;7f90   ; fin de desde_donde_el_color
desde_donde_el_color_2:
	ld bc,(0905bh)		;7f91   ; ancho del dibujo, en medias columnas
	srl c		;7f95   ; entre 2: ancho del dibujo, en medias columnas
	ld b,d			;7f97   ; D a cero: solo cuenta E, a B
	dec c			;7f98
	add hl,bc			;7f99   ; el producto + BC
	sbc hl,de		;7f9a   ; el producto - DE
	ret			;7f9c   ; fin de desde_donde_el_color

; ----------------------------------------------------------------------
; DATOS pintores: Las 32 rutinas de pintar: con mascara o sin ella, del reves,
;   y en media columna
;   0x7f9d..0x7fdd  (64 bytes)
DATA_pintores:
	defb 04fh,080h,04fh,080h,062h,080h,062h,080h,076h,080h,076h,080h,094h,080h,094h,080h	; 7f9d  O.O.b.b.v.v.....
	defb 0b3h,080h,0b3h,080h,0b3h,080h,0b3h,080h,0b3h,080h,0b3h,080h,0b3h,080h,0b3h,080h	; 7fad  ................
	defb 0cdh,080h,0b3h,080h,0c0h,080h,0d5h,080h,005h,081h,0dfh,080h,0f1h,080h,014h,081h	; 7fbd  ................
	defb 0cdh,080h,0b3h,080h,0c0h,080h,0d5h,080h,005h,081h,0dfh,080h,0f1h,080h,014h,081h	; 7fcd  ................

; ======================================================================
; CODIGO 0x7fdd..0x8379  (924 bytes)
; ======================================================================


pinta_puntos_y_colores:		; Los dos
	push af			;7fdd   ; guarda A y banderas mientras llama a pinta_figura
	push bc			;7fde   ; guarda BC mientras llama a pinta_figura
	call pinta_figura		;7fdf   ; elige una de las rutinas de pintar
	pop bc			;7fe2   ; BC otra vez: si lleva sus colores
	ld a,(09064h)		;7fe3   ; si lleva sus colores
	or a			;7fe6   ; si lleva sus colores: es cero?
	jr nz,pinta_puntos_y_colores_1		;7fe7   ; no: adelante, a 0x7FF0: donde van los colores en el cuadro
	pop af			;7fe9   ; A y banderas otra vez: donde van los colores en el cuadro
	ld hl,(09055h)		;7fea   ; donde van los colores en el cuadro
	jp color_igual_3		;7fed   ; adelante, a 0x82D2: el color, o donde estan
pinta_puntos_y_colores_1:
	pop af			;7ff0   ; saca A y banderas, que se guardo antes de llegar aqui
	ld de,(09055h)		;7ff1   ; donde van los colores en el cuadro
	ld hl,(09053h)		;7ff5   ; los colores que tocan
	srl b		;7ff8   ; B: entre 2
	srl b		;7ffa   ; B: entre 2
	srl b		;7ffc   ; B: entre 2
	jp copia_trozo_4		;7ffe   ; adelante, a 0x8296
pinta_figura:		; Elige una de las rutinas de pintar
	ld (08039h),a		;8001   ; guarda el ancho, dentro de la instruccion
	exx			;8004   ; cambia al otro juego de registros: si va del reves
	ld a,(0905eh)		;8005   ; si va del reves
	ld de,(0905fh)		;8008   ; si cae en media columna
	sla e		;800c   ; x 2: si cae en media columna
	add a,e			;800e   ; si va del reves + si cae en media columna, byte bajo
	ld e,a			;800f   ; si va del reves + si cae en media columna, a E
	ld a,(09061h)		;8010   ; si empieza en media columna
	or e			;8013   ; si empieza en media columna, junto con si va del reves + si cae en media
	ld e,a			;8014   ; si empieza en media columna, a E
	ld a,(0905dh)		;8015   ; si va sin mascara
	add a,e			;8018   ; si va sin mascara + si empieza en media columna
	ld de,(09060h)		;8019   ; si es un dibujo de fondo
	add a,e			;801d   ; si va sin mascara + si empieza en media + si es un dibujo de fondo, byte bajo
	ld e,a			;801e   ; si va sin mascara + si + si es un dibujo de fondo, a E
	ld d,000h		;801f   ; D a cero: solo cuenta E
	sla e		;8021   ; x 2: si es un dibujo de fondo
	ld hl,07f9dh		;8023   ; las 32 rutinas de pintar
	add hl,de			;8026   ; las 32 rutinas de pintar + DE
	ld a,(hl)			;8027   ; lee las 32 rutinas de pintar
	ld (0803ch),a		;8028   ; guarda la rutina de pintar, dentro de la instruccion
	inc hl			;802b   ; HL al byte siguiente de las 32 rutinas de pintar
	ld a,(hl)			;802c   ; lee las 32 rutinas de pintar
	ld (0803dh),a		;802d   ; guarda la rutina de pintar, byte alto
	exx			;8030   ; vuelve a los de antes: cada byte de mascara y tinta
	ld ix,083fah		;8031   ; cada byte de mascara y tinta, pasado a lo que se pinta
pinta_linea:		; Una linea de la figura
	push bc			;8035   ; guarda BC mientras llama a la BIOS
	push hl			;8036   ; guarda HL mientras llama a la BIOS
	push de			;8037   ; guarda DE, que saldra en HL
	ld b,000h		;8038   ; el numero se escribe aqui desde 0x8001
	ex de,hl			;803a   ; HL pasa a DE, y al reves
	call 00000h		;803b   ; BIOS CHKRAM - Tests RAM and sets RAM slot for the system  [alias: STARTUP, RESET, BOOT]
	pop hl			;803e   ; HL, con lo que habia en DE
	ld de,00020h		;803f   ; 32: una fila del mapa mas abajo
	add hl,de			;8042   ; HL + 32: una fila del mapa mas abajo
	ex de,hl			;8043   ; HL pasa a DE, y al reves
	pop hl			;8044   ; HL otra vez, como en 0x8036
	pop bc			;8045   ; BC otra vez, como en 0x8035
	ld a,c			;8046
	add a,l			;8047
	ld l,a			;8048
	jr nc,pinta_linea_1		;8049   ; no: adelante, a 0x804C
	inc h			;804b
pinta_linea_1:
	djnz pinta_linea		;804c   ; repite desde 0x8035, B vueltas
	ret			;804e   ; fin de pinta_linea
pinta_a:		; Media celda con mascara, del derecho
	ld a,(de)			;804f   ; lee el byte que toca
	and 00fh		;8050   ; A: solo los bits de 0x0F
	cpl			;8052
	rlca			;8053   ; A: gira a la izquierda
	rlca			;8054   ; A: gira a la izquierda
	rlca			;8055   ; A: gira a la izquierda
	rlca			;8056   ; A: gira a la izquierda
	and (hl)			;8057
	ld c,a			;8058
	ld a,(de)			;8059   ; lee el byte que toca
	and 0f0h		;805a   ; A: solo los bits de 0xF0
	or c			;805c
	ld (hl),a			;805d   ; lo guarda donde apunta HL
	inc de			;805e   ; DE al byte siguiente, para la proxima
	djnz pinta_a2		;805f   ; repite desde 0x7F62, B vueltas: lineas que se quedan fuera por arriba
	ret			;8061   ; fin de pinta_a
pinta_a2:		; La otra media
	ld a,(de)			;8062   ; lee el byte que toca
	and 00fh		;8063   ; A: solo los bits de 0x0F
	cpl			;8065
	and (hl)			;8066
	ld c,a			;8067
pinta_c2:		; La otra media
	ld a,(de)			;8068   ; lee el byte que toca
	rlca			;8069   ; A: gira a la izquierda
	rlca			;806a   ; A: gira a la izquierda
	rlca			;806b   ; A: gira a la izquierda
	rlca			;806c   ; A: gira a la izquierda
	and 00fh		;806d   ; A: solo los bits de 0x0F
	or c			;806f
	ld (hl),a			;8070   ; lo guarda donde apunta HL
	inc de			;8071   ; DE al byte siguiente, para la proxima
	inc hl			;8072   ; HL al byte siguiente, para la proxima
	djnz pinta_a		;8073   ; repite desde 0x804F, B vueltas
	ret			;8075   ; fin de pinta_c2
pinta_b:		; Media celda con mascara, del reves
	ld a,(de)			;8076   ; lee el byte que toca
	ld (0807fh),a		;8077   ; lo escribe dentro de la instruccion de 0x807D
	ld (0808bh),a		;807a   ; lo escribe dentro de la instruccion de 0x8089
	ld a,(ix+000h)		;807d   ; un byte del dibujo
	and 00fh		;8080   ; un byte del dibujo: solo los bits de 0x0F
	cpl			;8082
	rlca			;8083   ; un byte del dibujo: gira a la izquierda
	rlca			;8084   ; un byte del dibujo: gira a la izquierda
	rlca			;8085   ; un byte del dibujo: gira a la izquierda
	rlca			;8086   ; un byte del dibujo: gira a la izquierda
	and (hl)			;8087   ; un byte del dibujo, solo lo comun con .
	ld c,a			;8088   ; un byte del dibujo, a C
	ld a,(ix+000h)		;8089   ; un byte del dibujo
	and 0f0h		;808c   ; un byte del dibujo: solo los bits de 0xF0
	or c			;808e   ; un byte del dibujo, junto con un byte del dibujo
	ld (hl),a			;808f   ; lo guarda donde apunta HL: un byte del dibujo
	dec de			;8090   ; DE, al byte de antes
	djnz pinta_b2		;8091   ; la otra media celda
	ret			;8093   ; fin de pinta_b
pinta_b2:		; La otra media
	ld a,(de)			;8094   ; lee el byte que toca
	ld (0809dh),a		;8095   ; lo escribe dentro de la instruccion de 0x809B
	ld (080a5h),a		;8098   ; lo escribe dentro de la instruccion de 0x80A3
	ld a,(ix+000h)		;809b   ; un byte del dibujo
	and 00fh		;809e   ; un byte del dibujo: solo los bits de 0x0F
	cpl			;80a0
	and (hl)			;80a1   ; un byte del dibujo, solo lo comun con .
	ld c,a			;80a2   ; un byte del dibujo, a C
	ld a,(ix+000h)		;80a3   ; un byte del dibujo
	rlca			;80a6   ; los bits altos, abajo: un byte del dibujo
	rlca			;80a7   ; los bits altos, abajo: un byte del dibujo
	rlca			;80a8   ; los bits altos, abajo: un byte del dibujo
	rlca			;80a9   ; los bits altos, abajo: un byte del dibujo
	and 00fh		;80aa   ; un byte del dibujo: solo los bits de 0x0F
	or c			;80ac   ; un byte del dibujo, junto con un byte del dibujo
	ld (hl),a			;80ad   ; lo guarda donde apunta HL
	dec de			;80ae   ; DE, al byte de antes
	inc hl			;80af   ; HL al byte siguiente, para la proxima
	djnz pinta_b		;80b0   ; repite desde 0x8076, B vueltas: un byte del dibujo
	ret			;80b2   ; fin de pinta_b2
pinta_g:		; Encima, corrida y del reves
	ld a,(de)			;80b3   ; lee el byte que toca
	rlca			;80b4   ; A: gira a la izquierda
	rlca			;80b5   ; A: gira a la izquierda
	rlca			;80b6   ; A: gira a la izquierda
	rlca			;80b7   ; A: gira a la izquierda
	and 0f0h		;80b8   ; A: solo los bits de 0xF0
	or (hl)			;80ba
	ld (hl),a			;80bb   ; lo guarda donde apunta HL
	inc de			;80bc   ; DE al byte siguiente, para la proxima
	djnz pinta_e2		;80bd   ; la otra media celda
	ret			;80bf   ; fin de pinta_g
pinta_e2:		; La otra media
	ld a,(de)			;80c0   ; lee el byte que toca
	rlca			;80c1   ; A: gira a la izquierda
	rlca			;80c2   ; A: gira a la izquierda
	rlca			;80c3   ; A: gira a la izquierda
	rlca			;80c4   ; A: gira a la izquierda
	and 00fh		;80c5   ; A: solo los bits de 0x0F
	or (hl)			;80c7
	ld (hl),a			;80c8   ; lo guarda donde apunta HL
	inc hl			;80c9   ; HL al byte siguiente, para la proxima
	djnz pinta_g		;80ca   ; repite desde 0x80B3, B vueltas
	ret			;80cc   ; fin de pinta_e2
pinta_e2_1:
	ld a,(de)			;80cd   ; lee el byte que toca
	and 0f0h		;80ce   ; A: solo los bits de 0xF0
	or (hl)			;80d0
	ld (hl),a			;80d1   ; lo guarda donde apunta HL
	djnz pinta_f2		;80d2   ; la otra media celda
	ret			;80d4   ; fin de pinta_e2
pinta_f2:		; La otra media
	ld a,(de)			;80d5   ; lee el byte que toca
	and 00fh		;80d6   ; A: solo los bits de 0x0F
	or (hl)			;80d8
	ld (hl),a			;80d9   ; lo guarda donde apunta HL
	inc hl			;80da   ; HL al byte siguiente, para la proxima
	inc de			;80db   ; DE al byte siguiente, para la proxima
	djnz pinta_e2_1		;80dc   ; repite desde 0x80CD, B vueltas: la otra media celda
	ret			;80de   ; fin de pinta_f2
pinta_fondo_del_reves:		; Media columna, dada la vuelta
	ld a,(de)			;80df   ; lee el byte que toca
	ld (080e5h),a		;80e0   ; lo escribe dentro de la instruccion de 0x80E3
	ld a,(ix+000h)		;80e3   ; un byte del dibujo
	rlca			;80e6   ; los bits altos, abajo: un byte del dibujo
	rlca			;80e7   ; los bits altos, abajo: un byte del dibujo
	rlca			;80e8   ; los bits altos, abajo: un byte del dibujo
	rlca			;80e9   ; los bits altos, abajo: un byte del dibujo
	and 0f0h		;80ea   ; un byte del dibujo: solo los bits de 0xF0
	or (hl)			;80ec   ; un byte del dibujo, junto con .
	ld (hl),a			;80ed   ; lo guarda donde apunta HL
	djnz pinta_fondo_del_reves_2		;80ee   ; repite desde 0x7FF1, B vueltas: donde van los colores en el cuadro
	ret			;80f0   ; fin de pinta_fondo_del_reves
pinta_fondo_del_reves_2:		; La otra media
	ld a,(de)			;80f1   ; lee el byte que toca
	ld (080f7h),a		;80f2   ; lo escribe dentro de la instruccion de 0x80F5
	ld a,(ix+000h)		;80f5   ; un byte del dibujo
	rlca			;80f8   ; los bits altos, abajo: un byte del dibujo
	rlca			;80f9   ; los bits altos, abajo: un byte del dibujo
	rlca			;80fa   ; los bits altos, abajo: un byte del dibujo
	rlca			;80fb   ; los bits altos, abajo: un byte del dibujo
	and 00fh		;80fc   ; un byte del dibujo: solo los bits de 0x0F
	or (hl)			;80fe   ; un byte del dibujo, junto con .
	ld (hl),a			;80ff   ; lo guarda donde apunta HL
	dec de			;8100   ; DE, al byte de antes
	inc hl			;8101   ; HL al byte siguiente, para la proxima
	djnz pinta_fondo_del_reves		;8102   ; repite desde 0x80DF, B vueltas: un byte del dibujo
	ret			;8104   ; fin de pinta_fondo_del_reves_2
pinta_fondo_del_reves_3:		; Lo mismo, cuadrado con la columna
	ld a,(de)			;8105   ; lee el byte que toca
	ld (0810bh),a		;8106   ; lo escribe dentro de la instruccion de 0x8109
	ld a,(ix+000h)		;8109   ; un byte del dibujo
	and 0f0h		;810c   ; un byte del dibujo: solo los bits de 0xF0
	or (hl)			;810e   ; un byte del dibujo, junto con .
	ld (hl),a			;810f   ; lo guarda donde apunta HL: un byte del dibujo
	dec de			;8110   ; DE, al byte de antes
	djnz pinta_fondo_del_reves_4		;8111   ; repite desde 0x8014, B vueltas: si va sin mascara
	ret			;8113   ; fin de pinta_fondo_del_reves_3
pinta_fondo_del_reves_4:		; La otra media
	ld a,(de)			;8114   ; lee el byte que toca
	ld (0811ah),a		;8115   ; lo escribe dentro de la instruccion de 0x8118
	ld a,(ix+000h)		;8118   ; un byte del dibujo
	and 00fh		;811b   ; un byte del dibujo: solo los bits de 0x0F
	or (hl)			;811d   ; un byte del dibujo, junto con .
	ld (hl),a			;811e   ; lo guarda donde apunta HL: un byte del dibujo
	inc hl			;811f   ; HL al byte siguiente, para la proxima
	djnz pinta_fondo_del_reves_3		;8120   ; repite desde 0x8105, B vueltas: un byte del dibujo
	ret			;8122   ; fin de pinta_fondo_del_reves_4
borra_el_cuadro:		; De negro
	ld a,(095e7h)		;8123   ; la portada (0) o el juego (1)
	or a			;8126   ; la portada (0) o el juego (1): es cero?
	jr nz,borra_el_cuadro_1		;8127   ; no: adelante, a 0x813F: 120 vueltas
	ld hl,0ba00h		;8129   ; el final del trozo: 0xBA00
	ld b,090h		;812c   ; 144 vueltas
	ld de,00000h		;812e   ; con que: 0
	call llena_con_la_pila		;8131   ; B veces 32 bytes, a golpe de push
	ld hl,093eah		;8134   ; los colores del cuadro, la ultima fila
	ld b,012h		;8137   ; 18 vueltas
	ld d,071h		;8139
	ld e,d			;813b
	jp llena_con_la_pila		;813c   ; B veces 32 bytes, a golpe de push
borra_el_cuadro_1:
	ld b,078h		;813f   ; 120 vueltas
	ld hl,0ba00h		;8141   ; el final del trozo: 0xBA00
	ld de,00000h		;8144   ; con que: 0
	call llena_con_la_pila		;8147   ; B veces 32 bytes, a golpe de push
	ld hl,093eah		;814a   ; los colores del cuadro, la ultima fila
	ld b,00fh		;814d   ; 15 vueltas
	ld d,0a1h		;814f
	ld e,d			;8151
llena_con_la_pila:		; B veces 32 bytes, a golpe de push
	di			;8152   ; sin interrupciones mientras: la pila, guardada en la propia instruccion
	ld (0816fh),sp		;8153   ; guarda la pila, guardada en la propia instruccion
	ld sp,hl			;8157
llena_con_la_pila_1:
	push de			;8158   ; guarda DE: se saca mas adelante, en otra parte
	push de			;8159   ; guarda DE: se saca mas adelante, en otra parte
	push de			;815a   ; guarda DE: se saca mas adelante, en otra parte
	push de			;815b   ; guarda DE: se saca mas adelante, en otra parte
	push de			;815c   ; guarda DE: se saca mas adelante, en otra parte
	push de			;815d   ; guarda DE: se saca mas adelante, en otra parte
	push de			;815e   ; guarda DE: se saca mas adelante, en otra parte
	push de			;815f   ; guarda DE: se saca mas adelante, en otra parte
	push de			;8160   ; guarda DE: se saca mas adelante, en otra parte
	push de			;8161   ; guarda DE: se saca mas adelante, en otra parte
	push de			;8162   ; guarda DE: se saca mas adelante, en otra parte
	push de			;8163   ; guarda DE: se saca mas adelante, en otra parte
	push de			;8164   ; guarda DE: se saca mas adelante, en otra parte
	push de			;8165   ; guarda DE: se saca mas adelante, en otra parte
	push de			;8166   ; guarda DE: se saca mas adelante, en otra parte
	push de			;8167   ; guarda DE: se saca mas adelante, en otra parte
	djnz llena_con_la_pila_1		;8168   ; repite desde 0x8158, 15 vueltas
	ld (08172h),sp		;816a   ; lo escribe dentro de la instruccion de 0x8171
	ld sp,00000h		;816e   ; el numero se escribe aqui desde 0x8153
	ld hl,00000h		;8171
	ei			;8174   ; vuelven las interrupciones, y con ellas la musica
	ret			;8175   ; fin de llena_con_la_pila
repite_el_dibujo:		; Hasta llenar su rectangulo
	call desde_donde_el_color		;8176   ; lo mismo, para los colores
	ld de,(09062h)		;8179   ; el color, o donde estan
	add hl,de			;817d   ; HL + el color, o donde estan
	ld (09053h),hl		;817e   ; guarda los colores que tocan
	ld hl,(09051h)		;8181   ; el dibujo que se repite
	ld de,(09033h)		;8184   ; columnas que se recortan del trozo
	add hl,de			;8188   ; el dibujo que se repite + columnas que se recortan del trozo
	ld de,(09035h)		;8189   ; lineas que se recortan del trozo
	add hl,de			;818d   ; el dibujo que se repite + lineas que se recortan del trozo
	ld a,(09037h)		;818e   ; ancho del dibujo, en puntos
	ld (09038h),a		;8191   ; guarda ancho que falta por llenar
	ld a,(0903dh)		;8194   ; linea donde se pinta
	ld b,a			;8197   ; linea donde se pinta, a B
	ld a,(0903bh)		;8198   ; columna donde se pinta
	ld c,a			;819b   ; columna donde se pinta, a C
	call dir_en_la_ventana		;819c   ; DE, la direccion en el cuadro
	ld bc,(0903fh)		;819f   ; ancho que se ve
repite_el_dibujo_1:
	push de			;81a3   ; guarda DE, que saldra en HL
	push bc			;81a4   ; guarda BC mientras llama a pinta_lo_recortado
	ld a,c			;81a5   ; ancho que se ve, byte bajo, a A
	ex af,af'			;81a6   ; guarda A en el otro juego: alto que se ve
	ld a,(09041h)		;81a7   ; alto que se ve
	ld b,a			;81aa   ; alto que se ve, a B
	ld a,(09058h)		;81ab   ; ancho del dibujo que se repite
	ld c,a			;81ae   ; ancho del dibujo que se repite, a C
	ex af,af'			;81af   ; recupera el A guardado: puntos y colores, de frente o encima
	call pinta_lo_recortado		;81b0   ; puntos y colores, de frente o encima
	pop bc			;81b3   ; BC otra vez: donde van los colores en el cuadro
	ld b,000h		;81b4   ; B a cero: solo cuenta C
	srl c		;81b6   ; entre 2: puntos y colores, de frente o encima
	ld hl,(09055h)		;81b8   ; donde van los colores en el cuadro
	add hl,bc			;81bb   ; donde van los colores en el cuadro + BC
	ld (09055h),hl		;81bc   ; guarda donde van los colores en el cuadro
	pop hl			;81bf   ; HL, con lo que habia en DE
	add hl,bc			;81c0   ; HL + BC
	ex de,hl			;81c1   ; HL pasa a DE, y al reves
	ld hl,(09062h)		;81c2   ; el color, o donde estan
	ld bc,(0904fh)		;81c5   ; lo que se salta de los colores
	add hl,bc			;81c9   ; el color, o donde estan + lo que se salta de los colores
	ld (09053h),hl		;81ca   ; guarda los colores que tocan
	ld hl,(09051h)		;81cd   ; el dibujo que se repite
	ld bc,(09035h)		;81d0   ; lineas que se recortan del trozo
	add hl,bc			;81d4   ; el dibujo que se repite + lineas que se recortan del trozo
	ld bc,(09058h)		;81d5   ; ancho del dibujo que se repite
	ld a,(09038h)		;81d9   ; ancho que falta por llenar
	or a			;81dc   ; ancho que falta por llenar: es cero?
	jr z,repite_el_dibujo_2		;81dd   ; si: adelante, a 0x81EF: lineas que se quedan fuera por arriba
	sub c			;81df   ; ancho que falta por llenar - ancho del dibujo que se repite
	ld (09038h),a		;81e0   ; guarda ancho que falta por llenar
	jr nc,repite_el_dibujo_1		;81e3   ; no: atras, a 0x81A3: alto que se ve
	add a,c			;81e5   ; ancho que falta por llenar - ancho del + ancho del dibujo que se repite
	ld c,a			;81e6   ; ancho que falta por llenar - + ancho del dibujo, a C
	jr z,repite_el_dibujo_2		;81e7   ; si: adelante, a 0x81EF: lineas que se quedan fuera por arriba
	xor a			;81e9   ; A a cero, para ancho que falta por llenar
	ld (09038h),a		;81ea   ; guarda ancho que falta por llenar
	jr repite_el_dibujo_1		;81ed   ; atras, a 0x81A3: alto que se ve
repite_el_dibujo_2:
	ld hl,00000h		;81ef
	ld (0904dh),hl		;81f2   ; guarda lineas que se quedan fuera por arriba
	ld (09035h),hl		;81f5   ; guarda lineas que se recortan del trozo
	ld bc,(09041h)		;81f8   ; alto que se ve
	ld a,(0903dh)		;81fc   ; linea donde se pinta
	add a,c			;81ff   ; linea donde se pinta + alto que se ve, byte bajo
	ld (0903dh),a		;8200   ; guarda linea donde se pinta
	ld bc,(09057h)		;8203   ; alto del dibujo que se repite
	ld (09041h),bc		;8207   ; guarda alto que se ve
	ld a,(09039h)		;820b   ; alto del dibujo
	or a			;820e   ; alto del dibujo: es cero?
	ret z			;820f   ; sale de repite_el_dibujo si es cero: alto del dibujo
	sub c			;8210   ; alto del dibujo - alto del dibujo que se repite, byte bajo
	ld (09039h),a		;8211   ; guarda alto del dibujo
	jp nc,repite_el_dibujo		;8214   ; no: hasta llenar su rectangulo
	add a,c			;8217   ; alto del dibujo - alto del dibujo que + alto del dibujo que se repite, byte bajo
	ld (09041h),a		;8218   ; guarda alto que se ve
	ret z			;821b   ; sale de repite_el_dibujo si es cero: alto que se ve
	xor a			;821c   ; A a cero, para alto del dibujo
	ld (09039h),a		;821d   ; guarda alto del dibujo
	jp repite_el_dibujo		;8220   ; hasta llenar su rectangulo
pinta_lo_recortado:		; Puntos y colores, de frente o encima
	bit 7,(iy+000h)		;8223   ; mira el bit 7: que dibujo es
	jp nz,pinta_lo_recortado_2		;8227   ; no: adelante, a 0x824D: elige una de las rutinas de pintar
	push af			;822a   ; guarda A y banderas mientras llama a copia_trozo
	push bc			;822b   ; guarda BC mientras llama a copia_trozo
	call copia_trozo		;822c   ; linea a linea, saltando dentro de una tira de LDI
	pop bc			;822f   ; BC otra vez: si lleva sus colores
	srl b		;8230   ; B: entre 2
	srl b		;8232   ; B: entre 2
	srl b		;8234   ; B: entre 2
	ld a,(09064h)		;8236   ; si lleva sus colores
	or a			;8239   ; si lleva sus colores: es cero?
	jr nz,pinta_lo_recortado_1		;823a   ; no: adelante, a 0x8243: donde van los colores en el cuadro
	pop af			;823c   ; A y banderas otra vez: donde van los colores en el cuadro
	ld hl,(09055h)		;823d   ; donde van los colores en el cuadro
	jp color_igual		;8240   ; todo de un color
pinta_lo_recortado_1:
	pop af			;8243   ; saca A y banderas, que se guardo antes de llegar aqui
	ld de,(09055h)		;8244   ; donde van los colores en el cuadro
	ld hl,(09053h)		;8248   ; los colores que tocan
	jr copia_trozo_1		;824b   ; adelante, a 0x827D
pinta_lo_recortado_2:
	push af			;824d   ; guarda A y banderas mientras llama a pinta_figura
	push bc			;824e   ; guarda BC mientras llama a pinta_figura
	call pinta_figura		;824f   ; elige una de las rutinas de pintar
	pop bc			;8252   ; BC otra vez: si lleva sus colores
	srl b		;8253   ; B: entre 2
	srl b		;8255   ; B: entre 2
	srl b		;8257   ; B: entre 2
	ld a,(09064h)		;8259   ; si lleva sus colores
	or a			;825c   ; si lleva sus colores: es cero?
	jr nz,pinta_lo_recortado_3		;825d   ; no: adelante, a 0x8266: donde van los colores en el cuadro
	pop af			;825f   ; A y banderas otra vez: donde van los colores en el cuadro
	ld hl,(09055h)		;8260   ; donde van los colores en el cuadro
	jp color_igual		;8263   ; todo de un color
pinta_lo_recortado_3:
	pop af			;8266   ; saca A y banderas, que se guardo antes de llegar aqui
	ld de,(09055h)		;8267   ; donde van los colores en el cuadro
	ld hl,(09053h)		;826b   ; los colores que tocan
	jr copia_trozo_4		;826e   ; adelante, a 0x8296
copia_trozo:		; Linea a linea, saltando dentro de una tira de LDI
	exx			;8270   ; cambia al otro juego de registros: 0 vueltas
	ld c,a			;8271
	ld b,000h		;8272   ; 0 vueltas
	ld hl,l836bh		;8274   ; el final de la tira de LDI
	sbc hl,bc		;8277   ; el final de la tira de LDI - BC
	ld (08283h),hl		;8279   ; guarda a donde se entra en la tira de LDI
	exx			;827c   ; vuelve a los de antes
copia_trozo_1:
	srl c		;827d   ; C: entre 2
copia_trozo_2:
	push bc			;827f   ; guarda BC mientras llama a la BIOS
	push hl			;8280   ; guarda HL mientras llama a la BIOS
	push de			;8281   ; guarda DE, que saldra en HL
	call 00000h		;8282   ; BIOS CHKRAM - Tests RAM and sets RAM slot for the system  [alias: STARTUP, RESET, BOOT]
	pop hl			;8285   ; HL, con lo que habia en DE
	ld de,00020h		;8286   ; 32: una fila del mapa mas abajo
	add hl,de			;8289   ; HL + 32: una fila del mapa mas abajo
	ex de,hl			;828a   ; HL pasa a DE, y al reves
	pop hl			;828b   ; HL otra vez, como en 0x8280
	pop bc			;828c   ; BC otra vez, como en 0x827F
	ld a,l			;828d
	add a,c			;828e
	ld l,a			;828f
	jr nc,copia_trozo_3		;8290   ; no: adelante, a 0x8293
	inc h			;8292
copia_trozo_3:
	djnz copia_trozo_2		;8293   ; repite desde 0x827F, 256 vueltas
	ret			;8295   ; fin de copia_trozo
copia_trozo_4:
	srl a		;8296   ; A: entre 2
	srl c		;8298   ; C: entre 2
copia_trozo_5:
	push af			;829a   ; guarda A y banderas: el bucle lo gasta
	push bc			;829b   ; guarda BC: el bucle lo gasta
	push hl			;829c   ; guarda HL: el bucle lo gasta
	push de			;829d   ; guarda DE, que saldra en HL
	ld b,a			;829e
copia_trozo_6:
	ld a,(hl)			;829f   ; lee el byte que toca
	cp 001h		;82a0   ; los colores que tocan: 1?
	jr z,copia_trozo_7		;82a2   ; si: adelante, a 0x82A6
	ld a,(hl)			;82a4   ; lee el byte que toca
	ld (de),a			;82a5   ; lo guarda donde apunta DE
copia_trozo_7:
	inc hl			;82a6   ; HL al byte siguiente, para la proxima
	inc de			;82a7   ; DE al byte siguiente, para la proxima
	djnz copia_trozo_6		;82a8   ; repite desde 0x829F, B vueltas
	pop hl			;82aa   ; HL, con lo que habia en DE
	ld de,00020h		;82ab   ; 32: una fila del mapa mas abajo
	add hl,de			;82ae   ; HL + 32: una fila del mapa mas abajo
	ex de,hl			;82af   ; HL pasa a DE, y al reves
	pop hl			;82b0   ; HL otra vez, como en 0x829C
	pop bc			;82b1   ; BC otra vez, como en 0x829B
	ld a,l			;82b2
	add a,c			;82b3
	ld l,a			;82b4
	jr nc,copia_trozo_8		;82b5   ; no: adelante, a 0x82B8
	inc h			;82b7
copia_trozo_8:
	pop af			;82b8   ; A y banderas otra vez, como en 0x829A
	djnz copia_trozo_5		;82b9   ; repite desde 0x829A, B vueltas
	ret			;82bb   ; fin de copia_trozo
color_igual:		; Todo de un color
	ld c,b			;82bc
	srl a		;82bd   ; A: entre 2
	ld b,a			;82bf
color_igual_1:
	push bc			;82c0   ; guarda BC: el bucle lo gasta
	push hl			;82c1   ; guarda HL: el bucle lo gasta
	ld a,(09062h)		;82c2   ; el color, o donde estan
color_igual_2:
	ld (hl),a			;82c5   ; lo guarda donde apunta HL
	inc hl			;82c6   ; HL al byte siguiente, para la proxima
	djnz color_igual_2		;82c7   ; repite desde 0x82C5, B vueltas
	pop hl			;82c9   ; HL otra vez, como en 0x82C1
	ld c,020h		;82ca
	add hl,bc			;82cc   ; HL + BC
	pop bc			;82cd   ; BC otra vez, como en 0x82C0
	dec c			;82ce
	jr nz,color_igual_1		;82cf   ; no: atras, a 0x82C0: el color, o donde estan
	ret			;82d1   ; fin de color_igual
color_igual_3:
	ld c,b			;82d2
	ld b,a			;82d3
	ld a,(09062h)		;82d4   ; el color, o donde estan
	or a			;82d7   ; el color, o donde estan: es cero?
	ret z			;82d8   ; sale de color_igual si es cero: el color, o donde estan
	srl b		;82d9   ; B: entre 2
	jr c,color_igual_4		;82db   ; si: adelante, a 0x82E3: linea donde se pinta
	ld a,(0905fh)		;82dd   ; si cae en media columna
	or a			;82e0   ; si cae en media columna: es cero?
	jr z,color_igual_5		;82e1   ; si: adelante, a 0x82E4: linea donde se pinta
color_igual_4:
	inc b			;82e3
color_igual_5:
	ld a,(0903dh)		;82e4   ; linea donde se pinta
	and 007h		;82e7   ; linea donde se pinta: solo los bits de 7
	add a,c			;82e9   ; linea donde se pinta + C
	ld c,a			;82ea
	and 007h		;82eb   ; A: solo los bits de 7
	jr z,color_igual_6		;82ed   ; si: adelante, a 0x82F1
	ld a,001h		;82ef
color_igual_6:
	srl c		;82f1   ; C: entre 2
	srl c		;82f3   ; C: entre 2
	srl c		;82f5   ; C: entre 2
	add a,c			;82f7
	ld c,a			;82f8
	ld de,(09062h)		;82f9   ; el color, o donde estan
	ld d,e			;82fd   ; el color, o donde estan, byte bajo, a D
	ld a,(0905dh)		;82fe   ; si va sin mascara
	or a			;8301   ; si va sin mascara: es cero?
	jr z,color_igual_7		;8302   ; si: adelante, a 0x8306
	set 0,d		;8304   ; pone el bit 0 del color, o donde estan, byte bajo
color_igual_7:
	res 0,e		;8306   ; quita el bit 0 de E
color_igual_8:
	push bc			;8308   ; guarda BC: el bucle lo gasta
	push hl			;8309   ; guarda HL: el bucle lo gasta
color_igual_9:
	bit 0,d		;830a   ; bit 0 del color, o donde estan, byte bajo?
	jr z,color_igual_10		;830c   ; no: adelante, a 0x8313
	ld a,(hl)			;830e   ; lee el byte que toca
	and 00fh		;830f   ; donde van los colores en el cuadro: solo los bits de 0x0F
	jr nz,color_igual_11		;8311   ; no: adelante, a 0x8318
color_igual_10:
	ld a,(hl)			;8313   ; lee el byte que toca
	and 00fh		;8314   ; donde van los colores en el cuadro: solo los bits de 0x0F
	or e			;8316   ; donde van los colores en el cuadro, junto con E
	ld (hl),a			;8317   ; lo guarda donde apunta HL
color_igual_11:
	inc hl			;8318   ; HL al byte siguiente, para la proxima
	djnz color_igual_9		;8319   ; repite desde 0x830A, B vueltas
	pop hl			;831b   ; HL otra vez, como en 0x8309
	ld c,020h		;831c
	add hl,bc			;831e   ; HL + BC
	pop bc			;831f   ; BC otra vez, como en 0x8308
	dec c			;8320
	jr nz,color_igual_8		;8321   ; no: atras, a 0x8308
	ret			;8323   ; fin de color_igual
suelto_copia_y_baja:		; Copia una fila y pasa a la siguiente; nadie la llama
	push de			;8324   ; guarda DE mientras llama a copia_una_fila
	call copia_una_fila		;8325   ; treinta y dos bytes
	pop de			;8328   ; DE otra vez, como en 0x8324
	inc d			;8329
	ret			;832a   ; fin de suelto_copia_y_baja
copia_una_fila:		; Treinta y dos bytes
	ldi		;832b   ; copia un byte
	ldi		;832d   ; copia un byte
	ldi		;832f   ; copia un byte
	ldi		;8331   ; copia un byte
	ldi		;8333   ; copia un byte
	ldi		;8335   ; copia un byte
	ldi		;8337   ; copia un byte
	ldi		;8339   ; copia un byte
	ldi		;833b   ; copia un byte
	ldi		;833d   ; copia un byte
	ldi		;833f   ; copia un byte
	ldi		;8341   ; copia un byte
	ldi		;8343   ; copia un byte
	ldi		;8345   ; copia un byte
	ldi		;8347   ; copia un byte
	ldi		;8349   ; copia un byte
	ldi		;834b   ; copia un byte
	ldi		;834d   ; copia un byte
	ldi		;834f   ; copia un byte
	ldi		;8351   ; copia un byte
	ldi		;8353   ; copia un byte
	ldi		;8355   ; copia un byte
	ldi		;8357   ; copia un byte
	ldi		;8359   ; copia un byte
copia_ocho:		; Ocho bytes
	ldi		;835b   ; copia un byte
	ldi		;835d   ; copia un byte
	ldi		;835f   ; copia un byte
	ldi		;8361   ; copia un byte
	ldi		;8363   ; copia un byte
	ldi		;8365   ; copia un byte
	ldi		;8367   ; copia un byte
	ldi		;8369   ; copia un byte
L_836B:
	ret			;836b   ; fin de copia_ocho
cuantas_filas_hay:		; El alto, entre ocho
	ld a,(07829h)		;836c   ; alto de la ventana, en puntos
	srl a		;836f   ; entre 8: alto de la ventana, en puntos
	srl a		;8371   ; entre 8: alto de la ventana, en puntos
	srl a		;8373   ; entre 8: alto de la ventana, en puntos
	ld (08379h),a		;8375   ; cada numero, con sus bits al reves
	ret			;8378   ; fin de cuantas_filas_hay

; ----------------------------------------------------------------------
; DATOS bits_del_reves: Cada numero, con sus bits al reves; los dos nibbles
;   por separado
;   0x8379..0x83fa  (129 bytes)
DATA_bits_del_reves:
	defb 000h,010h,018h,014h,01ch,012h,01ah,016h,01eh,011h,019h,015h,01dh,013h,01bh,017h	; 8379  ................
	defb 01fh,090h,098h,094h,09ch,092h,09ah,096h,09eh,091h,099h,095h,09dh,093h,09bh,097h	; 8389  ................
	defb 09fh,050h,058h,054h,05ch,052h,05ah,056h,05eh,051h,059h,055h,05dh,053h,05bh,057h	; 8399  .PXT\RZV^QYU]S[W
	defb 05fh,0d0h,0d8h,0d4h,0dch,0d2h,0dah,0d6h,0deh,0d1h,0d9h,0d5h,0ddh,0d3h,0dbh,0d7h	; 83a9  _...............
	defb 0dfh,030h,038h,034h,03ch,032h,03ah,036h,03eh,031h,039h,035h,03dh,033h,03bh,037h	; 83b9  .084<2:6>195=3;7
	defb 03fh,0b0h,0b8h,0b4h,0bch,0b2h,0bah,0b6h,0beh,0b1h,0b9h,0b5h,0bdh,0b3h,0bbh,0b7h	; 83c9  ?...............
	defb 0bfh,070h,078h,074h,07ch,072h,07ah,076h,07eh,071h,079h,075h,07dh,073h,07bh,077h	; 83d9  .pxt|rzv~qyu}s{w
	defb 07fh,0f0h,0f8h,0f4h,0fch,0f2h,0fah,0f6h,0feh,0f1h,0f9h,0f5h,0fdh,0f3h,0fbh,0f7h	; 83e9  ................
	defb 0ffh	; 83f9

; ----------------------------------------------------------------------
; DATOS nibble_a_puntos: Cada byte de mascara y tinta, pasado a lo que se
;   pinta
;   0x83fa..0x847a  (128 bytes)
DATA_nibble_a_puntos:
	defb 000h,008h,004h,00ch,002h,00ah,006h,00eh,001h,009h,005h,00dh,003h,00bh,007h,00fh	; 83fa  ................
	defb 080h,088h,084h,08ch,082h,08ah,086h,08eh,081h,089h,085h,08dh,083h,08bh,087h,08fh	; 840a  ................
	defb 040h,048h,044h,04ch,042h,04ah,046h,04eh,041h,049h,045h,04dh,043h,04bh,047h,04fh	; 841a  @HDLBJFNAIEMCKGO
	defb 0c0h,0c8h,0c4h,0cch,0c2h,0cah,0c6h,0ceh,0c1h,0c9h,0c5h,0cdh,0c3h,0cbh,0c7h,0cfh	; 842a  ................
	defb 020h,028h,024h,02ch,022h,02ah,026h,02eh,021h,029h,025h,02dh,023h,02bh,027h,02fh	; 843a   ($,"*&.!)%-#+'/
	defb 0a0h,0a8h,0a4h,0ach,0a2h,0aah,0a6h,0aeh,0a1h,0a9h,0a5h,0adh,0a3h,0abh,0a7h,0afh	; 844a  ................
	defb 060h,068h,064h,06ch,062h,06ah,066h,06eh,061h,069h,065h,06dh,063h,06bh,067h,06fh	; 845a  `hdlbjfnaiemckgo
	defb 0e0h,0e8h,0e4h,0ech,0e2h,0eah,0e6h,0eeh,0e1h,0e9h,0e5h,0edh,0e3h,0ebh,0e7h,0efh	; 846a  ................

; ----------------------------------------------------------------------
; DATOS h_timi_la_direccion: H.TIMI, la direccion
;   0x847a..0x847c  (2 bytes)
DATA_h_timi_la_direccion:
	defb 000h,000h	; 847a

; ======================================================================
; CODIGO 0x847c..0x851e  (162 bytes)
; ======================================================================


la_interrupcion:		; Guarda todo y llama a la rutina 0x0038 de la BIOS
	di			;847c   ; sin interrupciones: va a usar la pila o el VDP
interrupcion:		; Guarda todo y llama a la rutina 0x0038 de la BIOS
	push ix		;847d   ; guarda IX mientras llama a llama_bios
	push iy		;847f   ; guarda IY mientras llama a llama_bios
	push hl			;8481   ; guarda HL mientras llama a llama_bios
	push bc			;8482   ; guarda BC mientras llama a llama_bios
	push de			;8483   ; guarda DE mientras llama a llama_bios
	push af			;8484   ; guarda A y banderas mientras llama a llama_bios
	exx			;8485   ; cambia al otro juego de registros
	push hl			;8486   ; guarda HL mientras llama a llama_bios
	push bc			;8487   ; guarda BC mientras llama a llama_bios
	push de			;8488   ; guarda DE mientras llama a llama_bios
	ex af,af'			;8489   ; guarda A en el otro juego: la rutina IX de la BIOS
	push af			;848a   ; guarda A y banderas mientras llama a llama_bios
	ld ix,00038h		;848b
	call llama_bios		;848f   ; la rutina IX de la BIOS
	pop af			;8492   ; A y banderas otra vez, como en 0x848A
	ex af,af'			;8493   ; recupera el A guardado
	pop de			;8494   ; DE otra vez, como en 0x8488
	pop bc			;8495   ; BC otra vez, como en 0x8487
	pop hl			;8496   ; HL otra vez, como en 0x8486
	exx			;8497   ; vuelve a los de antes
	pop af			;8498   ; A y banderas otra vez, como en 0x8484
	pop de			;8499   ; DE otra vez, como en 0x8483
	pop bc			;849a   ; BC otra vez, como en 0x8482
	pop hl			;849b   ; HL otra vez, como en 0x8481
	pop iy		;849c   ; IY otra vez, como en 0x847F
	pop ix		;849e   ; IX otra vez, como en 0x847D
	ret			;84a0   ; fin de interrupcion
suelto_quita_gancho:		; Devolveria el gancho a la BIOS; nadie la llama
	di			;84a1   ; sin interrupciones mientras: H.TIMI: el gancho de la interrupcion
	ld hl,089d5h		;84a2
	ld de,0fd9fh		;84a5   ; H.TIMI: el gancho de la interrupcion
	ld bc,00005h		;84a8   ; 5 bytes
	ldir		;84ab   ; copia BC bytes de HL a DE en: H.TIMI: el gancho de la interrupcion
	ret			;84ad   ; fin de suelto_quita_gancho
cada_cuadro:		; Cuenta el cuadro y lleva la musica
	ld a,(0901dh)		;84ae   ; cuadros que han pasado
	inc a			;84b1   ; cuadros que han pasado + 1
	ld (0901dh),a		;84b2   ; guarda cuadros que han pasado
	call toca		;84b5   ; un cuadro de musica
	jp cuenta_cuadros		;84b8   ; en cada interrupcion
lee_mando:		; Teclas y palancas, a la vez
	ld hl,049a1h		;84bb   ; fila, tecla y mando, de tres en tres
	ld e,000h		;84be
	call lee_teclas		;84c0   ; C, las teclas de la lista HL
	push bc			;84c3   ; guarda BC mientras llama a lee_palancas
	call lee_palancas		;84c4   ; las dos palancas y el cursor
	pop bc			;84c7   ; BC otra vez: las teclas de ahora
	or c			;84c8   ; la palanca, junto con C
	ld (0900dh),a		;84c9   ; guarda las teclas de ahora
	ret			;84cc   ; fin de lee_mando
lee_teclas:		; C, las teclas de la lista HL
	ld c,000h		;84cd
	ld b,(hl)			;84cf
lee_teclas_1:
	push de			;84d0   ; guarda DE mientras llama a fila_del_teclado
	inc hl			;84d1   ; HL al byte siguiente, que es el que toca
	ld e,(hl)			;84d2   ; bit de la tecla para fila_del_teclado
	inc hl			;84d3   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;84d4   ; lee el byte que toca
	inc hl			;84d5   ; HL al byte siguiente, para la proxima
	push bc			;84d6   ; guarda BC mientras llama a fila_del_teclado
	push hl			;84d7   ; guarda HL mientras llama a fila_del_teclado
	call fila_del_teclado		;84d8   ; A, las teclas de esa fila que se miran
	pop hl			;84db   ; HL otra vez, como en 0x84D7
	pop bc			;84dc   ; BC otra vez, como en 0x84D6
	pop de			;84dd   ; DE otra vez, como en 0x84D0
	jr z,lee_teclas_3		;84de   ; si: adelante, a 0x84E7
	ld a,(hl)			;84e0   ; lee el byte que toca
	bit 7,e		;84e1   ; bit 7 de E?
	jr nz,lee_teclas_2		;84e3   ; si: adelante, a 0x84E6
	or c			;84e5
lee_teclas_2:
	ld c,a			;84e6
lee_teclas_3:
	djnz lee_teclas_1		;84e7   ; repite desde 0x84D0, B vueltas
	ld a,c			;84e9
	ret			;84ea   ; fin de lee_teclas
lee_palancas:		; Las dos palancas y el cursor
	ld b,003h		;84eb   ; 3 vueltas
	ld c,000h		;84ed
lee_palancas_1:
	ld a,b			;84ef   ; 3 vueltas, a A
	dec a			;84f0   ; 3 vueltas - 1
	push bc			;84f1   ; guarda BC mientras llama a llama_bios
	ld ix,000d5h		;84f2   ; GTSTCK: la palanca
	call llama_bios		;84f6   ; la rutina IX de la BIOS
	pop bc			;84f9   ; BC otra vez: los bits de una direccion de la palanca
	or a			;84fa   ; sin acarreo
	call nz,suma_direccion		;84fb   ; los bits de una direccion de la palanca
	ld a,b			;84fe
	dec a			;84ff
	push bc			;8500   ; guarda BC mientras llama a llama_bios
	ld ix,000d8h		;8501   ; GTTRIG: el disparo
	call llama_bios		;8505   ; la rutina IX de la BIOS
	pop bc			;8508   ; BC otra vez, como en 0x8500
	or a			;8509   ; A es cero?
	jr z,lee_palancas_2		;850a   ; si: adelante, a 0x850E
	set 4,c		;850c   ; pone el bit 4 de C
lee_palancas_2:
	djnz lee_palancas_1		;850e   ; repite desde 0x84EF, 3 vueltas: la rutina IX de la BIOS
	ld a,c			;8510
	ret			;8511   ; fin de lee_palancas
suma_direccion:		; Los bits de una direccion de la palanca
	ld hl,l851dh		;8512
	add a,l			;8515
	ld l,a			;8516
	jr nc,suma_direccion_1		;8517   ; no: adelante, a 0x851A
	inc h			;8519
suma_direccion_1:
	ld a,(hl)			;851a   ; lee el byte que toca
	or c			;851b
	ld c,a			;851c
L_851D:
	ret			;851d   ; fin de suma_direccion

; ----------------------------------------------------------------------
; DATOS direcciones: Los bits de cada direccion de la palanca
;   0x851e..0x8526  (8 bytes)
DATA_direcciones:
	defb 001h,009h,008h,00ah,002h,006h,004h,005h	; 851e  ........

; ======================================================================
; CODIGO 0x8526..0x869b  (373 bytes)
; ======================================================================


fila_del_teclado:		; A, las teclas de esa fila que se miran
	ld ix,00141h		;8526   ; SNSMAT: una fila del teclado
	call llama_bios		;852a   ; la rutina IX de la BIOS
	xor 0ffh		;852d   ; A, con los bits de 0xFF del reves
	and e			;852f
	ret			;8530   ; fin de fila_del_teclado
calla_el_psg:		; Los catorce registros, a cero
	ld b,00eh		;8531   ; 14 vueltas
	ld c,000h		;8533   ; valor: 0
calla_el_psg_1:
	ld a,b			;8535   ; 14 vueltas, a A
	dec a			;8536   ; 14 vueltas - 1
	call al_chip		;8537   ; el registro A del PSG, con C
	djnz calla_el_psg_1		;853a   ; repite desde 0x8535, 14 vueltas: el registro A del PSG, con C
	ld c,03fh		;853c   ; valor: 0x3F
	ld a,007h		;853e   ; registro del PSG: 7
	jr al_chip		;8540   ; el registro A del PSG, con C
al_chip:		; El registro A del PSG, con C
	out (0a0h),a		;8542   ; elige el registro del PSG
	push af			;8544   ; guarda A y banderas: hace falta para otra cosa (su valor)
	ld a,c			;8545   ; valor: 0x3F, a A
	out (0a1h),a		;8546   ; su valor
	pop af			;8548   ; A y banderas otra vez, como en 0x8544
	ret			;8549   ; fin de al_chip
llama_bios:		; La rutina IX de la BIOS
	ex af,af'			;854a   ; guarda A en el otro juego
	push af			;854b   ; guarda A y banderas mientras llama a la BIOS
	ex af,af'			;854c   ; recupera el A guardado: EXPTBL: la ranura de la BIOS
	push iy		;854d   ; guarda IY mientras llama a la BIOS
	ld iy,(0fcc0h)		;854f   ; EXPTBL: la ranura de la BIOS
	call 0001ch		;8553   ; BIOS CALSLT - Executes inter-slot call | CALSLT: llama a otra ranura
	pop iy		;8556   ; IY otra vez, como en 0x854D
	ex af,af'			;8558   ; guarda A en el otro juego
	pop af			;8559   ; A y banderas otra vez, como en 0x854B
	ex af,af'			;855a   ; recupera el A guardado
	ret			;855b   ; fin de llama_bios
a_vram:		; A en la direccion HL de la VRAM
	di			;855c   ; sin interrupciones mientras: al VDP
	push af			;855d   ; guarda A y banderas: hace falta para otra cosa (al VDP)
	ld a,l			;855e
	out (099h),a		;855f   ; al VDP
	ld a,h			;8561
	and 03fh		;8562   ; solo 14 bits de direccion
	or 040h		;8564   ; bit 6: es para escribir
	out (099h),a		;8566   ; al VDP
	ex (sp),hl			;8568   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;8569   ; tiempo muerto: el VDP no va mas deprisa
	pop af			;856a   ; A y banderas otra vez: a la VRAM
	out (098h),a		;856b   ; a la VRAM
	ei			;856d   ; vuelven las interrupciones, y con ellas la musica
	ret			;856e   ; fin de a_vram
de_vram:		; A, lo que hay en la direccion HL
	di			;856f   ; sin interrupciones mientras: al VDP
	ld a,l			;8570
	out (099h),a		;8571   ; al VDP
	ld a,h			;8573
	and 03fh		;8574   ; solo 14 bits de direccion
	out (099h),a		;8576   ; al VDP
	ex (sp),hl			;8578   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;8579   ; tiempo muerto: el VDP no va mas deprisa
	in a,(098h)		;857a   ; a la VRAM
	ei			;857c   ; vuelven las interrupciones, y con ellas la musica
	ret			;857d   ; fin de de_vram
suelto_sin_interrupciones:		; Un DI antes de la copia; nadie entra por aqui
	di			;857e   ; sin interrupciones mientras: al VDP
a_la_vram:		; BC bytes de HL a la direccion DE
	ld a,e			;857f   ; la direccion de la VRAM, byte bajo
	out (099h),a		;8580   ; al VDP
	ld a,d			;8582   ; la direccion de la VRAM, byte alto
	and 03fh		;8583   ; solo 14 bits de direccion
	or 040h		;8585   ; bit 6: es para escribir
	out (099h),a		;8587   ; al VDP
	ex (sp),hl			;8589   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;858a   ; tiempo muerto: el VDP no va mas deprisa
copia_vram_byte:		; Copia un byte
	ld a,(hl)			;858b   ; lee el byte que toca: a la VRAM
	out (098h),a		;858c   ; a la VRAM
	inc hl			;858e   ; HL al byte siguiente, para la proxima
	dec bc			;858f   ; BC, al byte de antes
	ld a,c			;8590
	or b			;8591
	jr nz,copia_vram_byte		;8592   ; no: copia un byte
	ei			;8594   ; vuelven las interrupciones, y con ellas la musica
	ret			;8595   ; fin de copia_vram_byte
copia_a_vram:		; BC bytes de HL a la VRAM
	di			;8596   ; sin interrupciones mientras: H.TIMI: el gancho de la interrupcion
	ld hl,0fd9fh		;8597   ; H.TIMI: el gancho de la interrupcion
	ld de,089d5h		;859a
	ld bc,00005h		;859d   ; 5 bytes
	ldir		;85a0   ; copia H.TIMI: el gancho de la interrupcion
	ld a,0c3h		;85a2   ; 0xC3, para H.TIMI: el gancho de la interrupcion
	ld hl,084aeh		;85a4   ; la rutina: cuenta el cuadro y lleva la musica
	ld (0fd9fh),a		;85a7   ; guarda H.TIMI: el gancho de la interrupcion
	ld (0fda0h),hl		;85aa   ; guarda H.TIMI, la direccion
	ld hl,(00039h)		;85ad
	ld (0847ah),hl		;85b0   ; guarda H.TIMI, la direccion
	ld hl,0847ch		;85b3   ; la rutina: guarda todo y llama a la rutina 0x0038 de la BIOS
	ld (00038h),a		;85b6
	ld (00039h),hl		;85b9
	ei			;85bc   ; vuelven las interrupciones, y con ellas la musica
	ret			;85bd   ; fin de copia_a_vram
bordes_negros:		; El color del borde
	ld a,000h		;85be   ; 0, para BDRCLR: el color del borde
	ld (0f3ebh),a		;85c0   ; guarda BDRCLR: el color del borde
	ld ix,00062h		;85c3   ; CHGCLR: cambia los colores
	call llama_bios		;85c7   ; la rutina IX de la BIOS
	ret			;85ca   ; fin de bordes_negros
pon_pantalla:		; SCREEN 2, sprites de 16 y la VRAM a cero
	ld a,(0f3e0h)		;85cb   ; RG1SAV: el registro 1 del VDP
	or 002h		;85ce   ; RG1SAV: el registro 1 del VDP, con los bits de 2 puestos
	ld (0f3e0h),a		;85d0   ; guarda RG1SAV: el registro 1 del VDP
	ld a,002h		;85d3
	ld ix,0005fh		;85d5   ; CHGMOD: cambia de pantalla
	call llama_bios		;85d9   ; la rutina IX de la BIOS
	ld hl,00000h		;85dc
	ld bc,01800h		;85df
	ld a,000h		;85e2
	ld ix,00056h		;85e4   ; FILVRM: llena un trozo de VRAM
	call llama_bios		;85e8   ; la rutina IX de la BIOS
	ld hl,02000h		;85eb
	ld bc,01800h		;85ee
	ld a,0e0h		;85f1
	ld ix,00056h		;85f3   ; FILVRM: llena un trozo de VRAM
	jp llama_bios		;85f7   ; la rutina IX de la BIOS
prepara_todo:		; Variables, pantalla y marcador
	ld hl,095fah		;85fa   ; el final de las variables
	ld de,0900dh		;85fd   ; las teclas de ahora
	call borra_de_a		;8600   ; de DE a HL, a cero
	call pantalla_y_gancho		;8603   ; SCREEN 2 y la interrupcion
	jp pinta_el_marcador		;8606   ; el dibujo de abajo
pantalla_y_gancho:		; SCREEN 2 y la interrupcion
	call bordes_negros		;8609   ; el color del borde
	call pon_pantalla		;860c   ; SCREEN 2, sprites de 16 y la VRAM a cero
	jp copia_a_vram		;860f   ; BC bytes de HL a la VRAM
borra_de_a:		; De DE a HL, a cero
	or a			;8612   ; sin acarreo, para restar bien
	sbc hl,de		;8613   ; HL - DE
	ld c,l			;8615
	ld b,h			;8616
	dec bc			;8617   ; BC, al byte de antes
	push de			;8618   ; DE pasa a HL
	pop hl			;8619   ; y ya esta en HL
	ld (hl),000h		;861a
	inc de			;861c   ; DE al byte siguiente, para la proxima
	ldir		;861d   ; copia BC bytes de HL a DE
	ret			;861f   ; fin de borra_de_a
pinta_el_marcador:		; El dibujo de abajo
	ld b,090h		;8620   ; 144 vueltas
	ld c,000h		;8622
	call sitio_del_marcador		;8624   ; en la VRAM, puntos y colores
	ld hl,096fah		;8627   ; ancho, alto y colores
	ld b,(hl)			;862a   ; B, de ancho, alto y colores
	inc hl			;862b   ; HL al byte siguiente de ancho, alto y colores
	srl b		;862c   ; ancho, alto y colores: entre 2
	ld c,(hl)			;862e   ; C, de ancho, alto y colores
	inc hl			;862f   ; HL al byte siguiente de ancho, alto y colores
	ld e,(hl)			;8630   ; E, byte bajo de ancho, alto y colores
	inc hl			;8631   ; HL al byte siguiente de ancho, alto y colores
	ld d,(hl)			;8632   ; D, byte alto de ancho, alto y colores
	inc hl			;8633   ; HL al byte siguiente de ancho, alto y colores
	push de			;8634   ; guarda DE, que saldra en HL
	push bc			;8635   ; guarda BC: hace falta para otra cosa (donde va el marcador, los puntos)
	ld de,(0869bh)		;8636   ; donde va el marcador, los puntos
	exx			;863a   ; cambia al otro juego de registros
	pop bc			;863b   ; BC otra vez, como en 0x8635
	pop hl			;863c   ; HL, con lo que habia en DE
	srl c		;863d   ; entre 8: donde va el marcador, los puntos
	srl c		;863f   ; entre 8: donde va el marcador, los puntos
	srl c		;8641   ; entre 8: donde va el marcador, los puntos
	jr nz,pinta_el_marcador_1		;8643   ; no: adelante, a 0x8646: donde va el marcador, los colores
	inc c			;8645
pinta_el_marcador_1:
	ld de,(0869dh)		;8646   ; donde va el marcador, los colores
	exx			;864a   ; vuelve a los de antes: A bytes a la VRAM, uno cada ocho
filas_dobles:		; Cada fila, dos veces
	push bc			;864b   ; guarda BC mientras llama a copia_salteado y linea_de_abajo
	push hl			;864c   ; guarda HL mientras llama a copia_salteado y linea_de_abajo
	push de			;864d   ; guarda DE, que saldra en HL
	call copia_salteado		;864e   ; A bytes a la VRAM, uno cada ocho
	pop hl			;8651   ; HL, con lo que habia en DE
	call linea_de_abajo		;8652   ; HL, la linea siguiente de la pantalla
	ex de,hl			;8655   ; HL pasa a DE: HL, la linea siguiente de la pantalla
	pop hl			;8656   ; HL otra vez, como en 0x864C
	pop bc			;8657   ; BC otra vez, como en 0x864B
	ld a,l			;8658
	add a,b			;8659
	ld l,a			;865a
	ld a,h			;865b
	adc a,000h		;865c   ; A + 0, con el acarreo
	ld h,a			;865e
	dec c			;865f
	jr nz,filas_dobles		;8660   ; no: cada fila, dos veces
	exx			;8662   ; cambia al otro juego de registros
	ex de,hl			;8663   ; HL pasa a DE, y al reves
filas_dobles_1:
	push bc			;8664   ; guarda BC mientras llama a ocho_colores
	push hl			;8665   ; guarda HL mientras llama a ocho_colores
filas_dobles_2:
	ld a,(de)			;8666   ; lee el byte que toca
	inc de			;8667   ; DE al byte siguiente, para la proxima
	call ocho_colores		;8668   ; ocho lineas del mismo color
	ld a,l			;866b
	add a,008h		;866c   ; A + 8
	ld l,a			;866e
	ld a,h			;866f
	adc a,000h		;8670   ; A + 0, con el acarreo
	ld h,a			;8672
	djnz filas_dobles_2		;8673   ; repite desde 0x8666, B vueltas: ocho lineas del mismo color
	pop hl			;8675   ; HL otra vez, como en 0x8665
	inc h			;8676
	pop bc			;8677   ; BC otra vez, como en 0x8664
	dec c			;8678
	jr nz,filas_dobles_1		;8679   ; no: atras, a 0x8664: ocho lineas del mismo color
	exx			;867b   ; vuelve a los de antes
	ret			;867c   ; fin de filas_dobles
copia_salteado:		; A bytes a la VRAM, uno cada ocho
	di			;867d   ; sin interrupciones mientras: al VDP
	ld a,b			;867e
	ld bc,00008h		;867f
	ex de,hl			;8682   ; HL pasa a DE, y al reves
copia_salteado_1:
	ex af,af'			;8683   ; guarda A en el otro juego: al VDP
	ld a,l			;8684
	out (099h),a		;8685   ; al VDP
	ld a,h			;8687
	and 03fh		;8688   ; solo 14 bits de direccion
	or 040h		;868a   ; bit 6: es para escribir
	out (099h),a		;868c   ; al VDP
	ex (sp),hl			;868e   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;868f   ; tiempo muerto: el VDP no va mas deprisa
	ld a,(de)			;8690   ; lee el byte que toca: a la VRAM
	out (098h),a		;8691   ; a la VRAM
	add hl,bc			;8693   ; HL + BC
	ex af,af'			;8694   ; recupera el A guardado
	inc de			;8695   ; DE al byte siguiente, para la proxima
	dec a			;8696
	jr nz,copia_salteado_1		;8697   ; no: atras, a 0x8683: al VDP
	ei			;8699   ; vuelven las interrupciones, y con ellas la musica
	ret			;869a   ; fin de copia_salteado

; ----------------------------------------------------------------------
; DATOS donde_va_el_marcador_los_puntos: Donde va el marcador, los puntos
;   0x869b..0x869d  (2 bytes)
DATA_donde_va_el_marcador_los_puntos:
	defb 0ffh,0ffh	; 869b

; ----------------------------------------------------------------------
; DATOS donde_va_el_marcador_los_colores: Donde va el marcador, los colores
;   0x869d..0x869f  (2 bytes)
DATA_donde_va_el_marcador_los_colores:
	defb 0ffh,0ffh	; 869d

; ======================================================================
; CODIGO 0x869f..0x87bf  (288 bytes)
; ======================================================================


ocho_colores:		; Ocho lineas del mismo color
	di			;869f   ; sin interrupciones mientras: al VDP
	ex af,af'			;86a0   ; guarda A en el otro juego: al VDP
	ld a,l			;86a1
	and 0f8h		;86a2   ; A: solo los bits de 0xF8
	out (099h),a		;86a4   ; al VDP
	ld a,h			;86a6
	and 03fh		;86a7   ; solo 14 bits de direccion
	or 040h		;86a9   ; bit 6: es para escribir
	out (099h),a		;86ab   ; al VDP
	ex af,af'			;86ad   ; recupera el A guardado: a la VRAM
	out (098h),a		;86ae   ; a la VRAM
	ex (sp),hl			;86b0   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;86b1   ; tiempo muerto: el VDP no va mas deprisa
	out (098h),a		;86b2   ; a la VRAM
	ex (sp),hl			;86b4   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;86b5   ; tiempo muerto: el VDP no va mas deprisa
	out (098h),a		;86b6   ; a la VRAM
	ex (sp),hl			;86b8   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;86b9   ; tiempo muerto: el VDP no va mas deprisa
	out (098h),a		;86ba   ; a la VRAM
	ex (sp),hl			;86bc   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;86bd   ; tiempo muerto: el VDP no va mas deprisa
	out (098h),a		;86be   ; a la VRAM
	ex (sp),hl			;86c0   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;86c1   ; tiempo muerto: el VDP no va mas deprisa
	out (098h),a		;86c2   ; a la VRAM
	ex (sp),hl			;86c4   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;86c5   ; tiempo muerto: el VDP no va mas deprisa
	out (098h),a		;86c6   ; a la VRAM
	ex (sp),hl			;86c8   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;86c9   ; tiempo muerto: el VDP no va mas deprisa
	out (098h),a		;86ca   ; a la VRAM
	ei			;86cc   ; vuelven las interrupciones, y con ellas la musica
	ret			;86cd   ; fin de ocho_colores
sitio_del_marcador:		; En la VRAM, puntos y colores
	call dir_vram		;86ce   ; DE, la direccion de B y C en la pantalla
	ld (0869bh),de		;86d1   ; guarda donde va el marcador, los puntos
	set 5,d		;86d5   ; pone el bit 5 de direccion de la VRAM, byte alto
	ld (0869dh),de		;86d7   ; guarda donde va el marcador, los colores
	ret			;86db   ; fin de sitio_del_marcador
suelto_letra_a_vram:		; Ocho lineas de una letra a la VRAM; nadie la llama
	di			;86dc   ; sin interrupciones mientras: al VDP
	ld a,e			;86dd   ; la direccion de la VRAM, byte bajo
	out (099h),a		;86de   ; al VDP
	ld a,d			;86e0   ; la direccion de la VRAM, byte alto
	and 03fh		;86e1   ; solo 14 bits de direccion
	or 040h		;86e3   ; bit 6: es para escribir
	out (099h),a		;86e5   ; al VDP
	ex (sp),hl			;86e7   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;86e8   ; tiempo muerto: el VDP no va mas deprisa
	ld b,008h		;86e9   ; 8 vueltas
suelto_letra_a_vram_1:
	ld a,(hl)			;86eb   ; lee el byte que toca: a la VRAM
	out (098h),a		;86ec   ; a la VRAM
	inc hl			;86ee   ; HL al byte siguiente, para la proxima
	djnz suelto_letra_a_vram_1		;86ef   ; repite desde 0x86EB, 8 vueltas: a la VRAM
	ei			;86f1   ; vuelven las interrupciones, y con ellas la musica
	ret			;86f2   ; fin de suelto_letra_a_vram
letra_en_el_cuadro:		; Ocho lineas de una letra
	ld b,008h		;86f3   ; 8 vueltas
letra_en_el_cuadro_1:
	ld a,(hl)			;86f5   ; lee el byte que toca
	ld (de),a			;86f6   ; lo guarda donde apunta DE
	inc hl			;86f7   ; HL al byte siguiente, para la proxima
	ld a,020h		;86f8
	add a,e			;86fa
	ld e,a			;86fb
	djnz letra_en_el_cuadro_1		;86fc   ; repite desde 0x86F5, 8 vueltas
	ret			;86fe   ; fin de letra_en_el_cuadro
llena_rectangulo:		; De medias columnas
	push bc			;86ff   ; guarda BC mientras llama a media_columna_izquierda y media_columna_derecha
	ld e,a			;8700
llena_rectangulo_1:
	push bc			;8701   ; guarda BC mientras llama a media_columna_izquierda y media_columna_derecha
	push hl			;8702   ; guarda HL mientras llama a media_columna_izquierda y media_columna_derecha
	ld a,(0905fh)		;8703   ; si cae en media columna
	or a			;8706   ; si cae en media columna: es cero?
	jr nz,llena_rectangulo_2		;8707   ; no: adelante, a 0x870E: la otra
	call media_columna_izquierda		;8709   ; pinta la izquierda
	jr llena_rectangulo_3		;870c   ; adelante, a 0x8711: HL, la linea siguiente de la pantalla
llena_rectangulo_2:
	call media_columna_derecha		;870e   ; la otra
llena_rectangulo_3:
	pop hl			;8711   ; HL otra vez: HL, la linea siguiente de la pantalla
	call linea_de_abajo		;8712   ; HL, la linea siguiente de la pantalla
	pop bc			;8715   ; BC otra vez, como en 0x8701
	dec c			;8716
	jr nz,llena_rectangulo_1		;8717   ; no: atras, a 0x8701: si cae en media columna
	pop bc			;8719   ; BC otra vez, como en 0x86FF
	ret			;871a   ; fin de llena_rectangulo
media_columna_izquierda:		; Pinta la izquierda
	call de_vram		;871b   ; A, lo que hay en la direccion HL
	and 00fh		;871e   ; lo que hay en la VRAM: solo los bits de 0x0F
	ld c,a			;8720   ; lo que hay en la VRAM, a C
	ld a,e			;8721   ; el byte para a_vram
	and 0f0h		;8722   ; el byte: solo los bits de 0xF0
	or c			;8724   ; el byte, junto con lo que hay en la VRAM
	call a_vram		;8725   ; A en la direccion HL de la VRAM
	djnz media_columna_derecha		;8728   ; repite desde 0x862B, 144 vueltas
	ret			;872a   ; fin de media_columna_izquierda
media_columna_derecha:		; La otra
	call de_vram		;872b   ; A, lo que hay en la direccion HL
	and 0f0h		;872e   ; lo que hay en la VRAM: solo los bits de 0xF0
	ld c,a			;8730   ; lo que hay en la VRAM, a C
	ld a,e			;8731   ; el byte para a_vram
	and 00fh		;8732   ; el byte: solo los bits de 0x0F
	or c			;8734   ; el byte, junto con lo que hay en la VRAM
	call a_vram		;8735   ; A en la direccion HL de la VRAM
	ld a,l			;8738
	add a,008h		;8739   ; A + 8
	ld l,a			;873b
	djnz media_columna_izquierda		;873c   ; repite desde 0x871B, B vueltas: A, lo que hay en la direccion HL
	ret			;873e   ; fin de media_columna_derecha
suelto_fila_siguiente:		; 32 mas; nadie la llama
	push bc			;873f   ; guarda BC: hace falta para otra cosa
	ld bc,00020h		;8740   ; 32: una fila del mapa mas abajo
	add hl,bc			;8743   ; HL + 32: una fila del mapa mas abajo
	pop bc			;8744   ; BC otra vez, como en 0x873F
	ret			;8745   ; fin de suelto_fila_siguiente
linea_de_abajo:		; HL, la linea siguiente de la pantalla
	inc l			;8746
	ld a,l			;8747
	and 007h		;8748   ; A: solo los bits de 7
	ret nz			;874a   ; sale de linea_de_abajo si no es cero
	dec l			;874b
	ld a,l			;874c
	and 0f8h		;874d   ; A: solo los bits de 0xF8
	ld l,a			;874f
	inc h			;8750
	ret			;8751   ; fin de linea_de_abajo
letra_o_nada:		; Acarreo si es un espacio
	cp 020h		;8752   ; 0x20?
	scf			;8754   ; acarreo: letra_o_nada dice que no
	ret z			;8755   ; sale de letra_o_nada si es cero
dibujo_de_letra:		; HL, el dibujo de la letra A
	ld h,000h		;8756   ; H a cero, para multiplicar solo L
	cp 041h		;8758   ; 0x41?
	jr nc,dibujo_de_letra_2		;875a   ; no: adelante, a 0x8767
	ld bc,07598h		;875c
	sub 030h		;875f   ; A - 0x30
dibujo_de_letra_1:
	ld l,a			;8761
	add hl,hl			;8762   ; HL x 2, y quedan 2
	add hl,hl			;8763   ; HL x 2, y quedan 1
	add hl,hl			;8764   ; HL x 2, y ya esta
	add hl,bc			;8765   ; HL + los dibujos del 0 al 9
	ret			;8766   ; fin de dibujo_de_letra
dibujo_de_letra_2:
	sub 041h		;8767   ; A - 0x41
	ld bc,075e8h		;8769
	jr dibujo_de_letra_1		;876c   ; atras, a 0x8761
pinta_en_la_pantalla:		; Un dibujo de medias columnas
	ld (08776h),a		;876e   ; lo escribe dentro de la instruccion de 0x8775
pinta_en_la_pantalla_1:
	push bc			;8771   ; guarda BC mientras llama a media_celda_1 y media_celda_2
	push hl			;8772   ; guarda HL mientras llama a media_celda_1 y media_celda_2
	push de			;8773   ; guarda DE, que saldra en HL
	ex de,hl			;8774   ; HL pasa a DE, y al reves
	ld b,000h		;8775   ; el numero se escribe aqui desde 0x876E
	ld a,(0905fh)		;8777   ; si cae en media columna
	or a			;877a   ; si cae en media columna: es cero?
	jr nz,pinta_en_la_pantalla_2		;877b   ; no: adelante, a 0x8782: Y la otra
	call media_celda_1		;877d   ; del dibujo a la pantalla
	jr pinta_en_la_pantalla_3		;8780   ; adelante, a 0x8785: HL, la linea siguiente de la pantalla
pinta_en_la_pantalla_2:
	call media_celda_2		;8782   ; Y la otra
pinta_en_la_pantalla_3:
	pop hl			;8785   ; HL, con lo que habia en DE
	call linea_de_abajo		;8786   ; HL, la linea siguiente de la pantalla
	ex de,hl			;8789   ; HL pasa a DE: HL, la linea siguiente de la pantalla
	pop hl			;878a   ; HL otra vez, como en 0x8772
	pop bc			;878b   ; BC otra vez, como en 0x8771
	ld a,c			;878c
	add a,l			;878d
	ld l,a			;878e
	jr nc,pinta_en_la_pantalla_4		;878f   ; no: adelante, a 0x8792
	inc h			;8791
pinta_en_la_pantalla_4:
	djnz pinta_en_la_pantalla_1		;8792   ; repite desde 0x8771, B vueltas
	ret			;8794   ; fin de pinta_en_la_pantalla
media_celda_1:		; Del dibujo a la pantalla
	ld a,(de)			;8795   ; lee el byte que toca
	and 0f0h		;8796   ; A: solo los bits de 0xF0
	ld c,a			;8798
	call de_vram		;8799   ; A, lo que hay en la direccion HL
	and 00fh		;879c   ; lo que hay en la VRAM: solo los bits de 0x0F
	or c			;879e   ; lo que hay en la VRAM, junto con C
	call a_vram		;879f   ; A en la direccion HL de la VRAM
	inc de			;87a2   ; DE al byte siguiente, para la proxima
	djnz media_celda_2		;87a3   ; repite desde 0x86A6, B vueltas: al VDP
	ret			;87a5   ; fin de media_celda_1
media_celda_2:		; Y la otra
	ld a,(de)			;87a6   ; lee el byte que toca
	rlca			;87a7   ; A: gira a la izquierda
	rlca			;87a8   ; A: gira a la izquierda
	rlca			;87a9   ; A: gira a la izquierda
	rlca			;87aa   ; A: gira a la izquierda
	and 00fh		;87ab   ; A: solo los bits de 0x0F
	ld c,a			;87ad
	call de_vram		;87ae   ; A, lo que hay en la direccion HL
	and 0f0h		;87b1   ; lo que hay en la VRAM: solo los bits de 0xF0
	or c			;87b3   ; lo que hay en la VRAM, junto con C
	call a_vram		;87b4   ; A en la direccion HL de la VRAM
	inc de			;87b7   ; DE al byte siguiente, para la proxima
	ld a,l			;87b8
	add a,008h		;87b9   ; A + 8
	ld l,a			;87bb
	djnz media_celda_1		;87bc   ; repite desde 0x8795, B vueltas: A, lo que hay en la direccion HL
	ret			;87be   ; fin de media_celda_2

; ----------------------------------------------------------------------
; DATOS agua: El dibujo del decorado al que se daria la vuelta
;   0x87bf..0x87c1  (2 bytes)
DATA_agua:
	defb 001h,019h	; 87bf

; ======================================================================
; CODIGO 0x87c1..0x886b  (170 bytes)
; ======================================================================


mueve_el_agua:		; Aqui no se mueve nada
	ret			;87c1   ; no hay agua en el castillo
suelto_da_la_vuelta:		; Le daria la vuelta al dibujo que diga la lista; nadie la llama
	ld ix,087bfh		;87c2   ; el dibujo del decorado al que se daria la vuelta
	jr da_la_vuelta_a_dibujos		;87c6   ; los que diga la lista
suelto_rueda_un_dibujo:		; Cada linea, un byte a un lado; nadie la llama
	ld c,(hl)			;87c8
	res 6,c		;87c9   ; quita el bit 6 de C
	srl c		;87cb   ; C: entre 2
	inc hl			;87cd   ; HL al byte siguiente, que es el que toca
	ld b,(hl)			;87ce
	res 7,b		;87cf   ; quita el bit 7 de B
	inc hl			;87d1   ; HL al byte siguiente, para la proxima
	inc hl			;87d2   ; HL al byte siguiente, para la proxima
	inc hl			;87d3   ; HL al byte siguiente, para la proxima
suelto_rueda_un_dibujo_1:
	push bc			;87d4   ; guarda BC: el bucle lo gasta
	push hl			;87d5   ; guarda HL: el bucle lo gasta
	ld e,l			;87d6
	ld d,h			;87d7
	ld a,(hl)			;87d8   ; lee el byte que toca
	inc hl			;87d9   ; HL al byte siguiente, para la proxima
	dec c			;87da
	ld b,000h		;87db   ; 0 vueltas
	ldir		;87dd   ; copia BC bytes de HL a DE
	ld (de),a			;87df   ; lo guarda donde apunta DE: 0 vueltas
	pop hl			;87e0   ; HL otra vez: 0 vueltas
	pop bc			;87e1   ; BC otra vez: 0 vueltas
	ld a,b			;87e2
	ld b,000h		;87e3   ; 0 vueltas
	add hl,bc			;87e5   ; HL + BC
	ld b,a			;87e6
	djnz suelto_rueda_un_dibujo_1		;87e7   ; repite desde 0x87D4, B vueltas
	ret			;87e9   ; fin de suelto_rueda_un_dibujo
suelto_rueda_hacia_abajo:		; Las cuatro ultimas lineas, arriba; nadie la llama
	push hl			;87ea   ; guarda HL: el bucle lo gasta
	push bc			;87eb   ; guarda BC: el bucle lo gasta
	push de			;87ec   ; guarda DE: el bucle lo gasta
	ld de,095b3h		;87ed   ; cuantos hay en la lista de pintar
	ld b,000h		;87f0   ; 0 vueltas
	sla c		;87f2   ; C: x 2
	sla c		;87f4   ; C: x 2
	ldir		;87f6   ; copia BC bytes de HL a DE en: cuantos hay en la lista de pintar
	pop de			;87f8   ; DE otra vez, como en 0x87EC
	pop bc			;87f9   ; BC otra vez: 0 vueltas
	pop hl			;87fa   ; HL otra vez: 0 vueltas
	dec hl			;87fb   ; HL, al byte de antes
suelto_rueda_hacia_abajo_1:
	push bc			;87fc   ; guarda BC: hace falta para otra cosa (0 vueltas)
	ld b,000h		;87fd   ; 0 vueltas
	lddr		;87ff
	pop bc			;8801   ; BC otra vez: cuantos hay en la lista de pintar
	djnz suelto_rueda_hacia_abajo_1		;8802   ; repite desde 0x87FC, B vueltas: 0 vueltas
	inc hl			;8804   ; HL al byte siguiente, para la proxima
	ex de,hl			;8805   ; HL pasa a DE, y al reves
	ld hl,095b3h		;8806   ; cuantos hay en la lista de pintar
	sla c		;8809   ; C: x 2
	sla c		;880b   ; C: x 2
	ldir		;880d   ; copia cuantos hay en la lista de pintar
	ret			;880f   ; fin de suelto_rueda_hacia_abajo
da_la_vuelta_a_dibujos:		; Los que diga la lista
	ld b,(ix+000h)		;8810   ; que dibujo
	ld de,04d08h		;8813   ; los del decorado
da_la_vuelta_a_dibujos_1:
	inc ix		;8816   ; IX al byte siguiente: que dibujo
	ld l,(ix+000h)		;8818   ; que dibujo
	ld h,000h		;881b   ; H a cero, para multiplicar solo L
	add hl,hl			;881d   ; x 2: que dibujo
	add hl,de			;881e   ; HL + los del decorado
	inc hl			;881f   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;8820   ; lee el byte que toca
	xor 080h		;8821   ; los del decorado, con los bits de 0x80 del reves
	ld (hl),a			;8823   ; lo guarda donde apunta HL
	djnz da_la_vuelta_a_dibujos_1		;8824   ; repite desde 0x8816, B vueltas: que dibujo
	ret			;8826   ; fin de da_la_vuelta_a_dibujos
pinta_la_energia:		; La raya, de derecha a izquierda
	ld b,0b0h		;8827   ; linea: 0xB0
	ld c,020h		;8829   ; columna: 0x20
	call dir_vram		;882b   ; DE, la direccion de B y C en la pantalla
	ex de,hl			;882e   ; HL pasa a DE: DE, la direccion de B y C en la pantalla
	ld a,00ch		;882f   ; 0x0C menos C
	ld bc,(095f2h)		;8831   ; la energia
	ld b,000h		;8835
	srl c		;8837   ; entre 4: la energia
	srl c		;8839   ; entre 4: la energia
	sub c			;883b   ; 0x0C menos C - C
	jr z,pinta_la_energia_1		;883c   ; si: adelante, a 0x8848: si cae en media columna
	ld b,a			;883e   ; ancho, en medias columnas para llena_rectangulo
	ld c,008h		;883f   ; alto: 8
	ld a,000h		;8841   ; con que: 0
	push hl			;8843   ; guarda HL mientras llama a llena_rectangulo
	call llena_rectangulo		;8844   ; de medias columnas
	pop hl			;8847   ; HL otra vez: si cae en media columna
pinta_la_energia_1:
	ld a,b			;8848
	and 001h		;8849   ; A: solo los bits de 1
	ld (0905fh),a		;884b   ; guarda si cae en media columna
	ld a,b			;884e
	srl a		;884f   ; A: entre 2
	add a,a			;8851   ; ocho puntos por caracter
	add a,a			;8852   ; ocho puntos por caracter
	add a,a			;8853   ; ocho puntos por caracter
	ld e,a			;8854
	ld d,000h		;8855   ; D a cero: solo cuenta E
	add hl,de			;8857   ; HL + DE
	ex de,hl			;8858   ; HL pasa a DE, y al reves
	ld a,00ch		;8859   ; 0x0C menos B
	sub b			;885b   ; 0x0C menos B - B
	ret z			;885c   ; sale de pinta_la_energia si es cero
	ld c,b			;885d
	ld b,000h		;885e   ; B a cero: solo cuenta C
	ld hl,0309eh		;8860   ; 0x309E: a lo que se suma
	add hl,bc			;8863   ; 0x309E: a lo que se suma + BC
	ld c,00ch		;8864
	ld b,008h		;8866
pinta_la_energia_2:
	jp pinta_en_la_pantalla		;8868   ; un dibujo de medias columnas

; ----------------------------------------------------------------------
; DATOS sitio_de_cada_objeto: La X de los seis huecos del marcador
;   0x886b..0x8871  (6 bytes)
DATA_sitio_de_cada_objeto:
	defb 010h,028h,040h,0b0h,0c8h,0e0h	; 886b

; ======================================================================
; CODIGO 0x8871..0x88cc  (91 bytes)
; ======================================================================


pinta_el_objeto:		; Uno mas de los seis
	ld de,(095f3h)		;8871   ; los objetos cogidos
	ld c,000h		;8875   ; 0x70, si la suelta: 0
	call marca_quien_lo_lleva		;8877   ; apunta que la ficha que llevaba ese objeto lo suelte
	call sitio_del_objeto		;887a   ; en el marcador
	ld hl,095f3h		;887d   ; los objetos cogidos
	inc (hl)			;8880   ; los objetos cogidos + 1
	ld hl,0058eh		;8881   ; el tipo 9
	ld a,(hl)			;8884   ; lee el tipo 9
	ld c,a			;8885   ; el tipo 9, a C
	inc hl			;8886   ; HL al byte siguiente de el tipo 9
	ld b,(hl)			;8887   ; B, del tipo 9
	inc hl			;8888   ; HL al byte siguiente de el tipo 9
	jp pinta_la_energia_2		;8889   ; atras, a 0x8868: un dibujo de medias columnas
borra_los_objetos:		; Los seis huecos
	ld b,006h		;888c   ; 6 vueltas
	ld c,070h		;888e   ; 0x70, si la suelta: 0x70
borra_los_objetos_1:
	push bc			;8890   ; guarda BC mientras llama a marca_quien_lo_lleva y sitio_del_objeto
	ld e,b			;8891   ; 6 vueltas, a E
	dec e			;8892   ; 6 vueltas - 1
	call marca_quien_lo_lleva		;8893   ; apunta que la ficha que llevaba ese objeto lo suelte
	call sitio_del_objeto		;8896   ; en el marcador
	ex de,hl			;8899   ; HL pasa a DE: en el marcador
	ld a,000h		;889a   ; con que: 0
	ld b,004h		;889c   ; ancho, en medias columnas: 4
	ld c,010h		;889e   ; alto: 0x10
	call llena_rectangulo		;88a0   ; de medias columnas
	pop bc			;88a3   ; BC otra vez, como en 0x8890
	djnz borra_los_objetos_1		;88a4   ; repite desde 0x8890, 6 vueltas: apunta que la ficha que llevaba ese
	ret			;88a6   ; fin de borra_los_objetos
sitio_del_objeto:		; En el marcador
	ld d,000h		;88a7   ; D a cero: solo cuenta E
	ld hl,0886bh		;88a9   ; la X de los seis huecos del marcador
	add hl,de			;88ac   ; la X de los seis huecos del marcador + DE
	ld c,(hl)			;88ad   ; C, de la X de los seis huecos del marcador
	ld b,0a0h		;88ae   ; linea: 0xA0
	jp dir_vram		;88b0   ; DE, la direccion de B y C en la pantalla
marca_quien_lo_lleva:		; Apunta que la ficha que llevaba ese objeto lo suelte (0x70) o ya no (0)
	ld iy,04a3eh		;88b3   ; las seis fichas que sueltan un objeto de los seis
	sla e		;88b7   ; x 2: las seis fichas que sueltan un objeto
	ld d,000h		;88b9   ; D a cero: solo cuenta E
	add iy,de		;88bb   ; IY + DE
	srl e		;88bd   ; E: entre 2
	ld l,(iy+000h)		;88bf   ; la ficha que lleva ese objeto
	ld h,(iy+001h)		;88c2   ; la ficha, byte alto
	inc hl			;88c5   ; HL al byte siguiente de la X de los seis huecos del marcador
	ld a,(hl)			;88c6   ; lee la X de los seis huecos del marcador
	and 00fh		;88c7   ; A: solo los bits de 0x0F
	or c			;88c9
	ld (hl),a			;88ca   ; lo guarda en la X de los seis huecos del marcador
	ret			;88cb   ; fin de marca_quien_lo_lleva

; ----------------------------------------------------------------------
; DATOS cifras_del_nivel: Los dibujos del 1, el 2 y el 3
;   0x88cc..0x88d2  (6 bytes)
DATA_cifras_del_nivel:
	defb 08ah,021h,048h,021h,006h,021h	; 88cc

; ======================================================================
; CODIGO 0x88d2..0x88e4  (18 bytes)
; ======================================================================


numero_del_nivel:		; El dibujo del 1, el 2 o el 3, en el letrero
	add a,a			;88d2   ; x 2, lo que ocupa cada uno en la tabla
	ld e,a			;88d3
	ld d,000h		;88d4   ; D a cero: solo cuenta E
	ld hl,088cch		;88d6   ; los dibujos del 1, el 2 y el 3
	add hl,de			;88d9   ; los dibujos del 1, el 2 y el 3 + DE
	ld a,(hl)			;88da   ; lee los dibujos del 1, el 2 y el 3
	ld (00362h),a		;88db   ; guarda alto del que se mira
	inc hl			;88de   ; HL al byte siguiente de los dibujos del 1, el 2 y el 3
	ld a,(hl)			;88df   ; lee los dibujos del 1, el 2 y el 3
	ld (00363h),a		;88e0   ; guarda ancho del que se mira
	ret			;88e3   ; fin de numero_del_nivel

; ----------------------------------------------------------------------
; DATOS un_punto_menos: Cada mascara borra un punto de los ocho
;   0x88e4..0x88ec  (8 bytes)
DATA_un_punto_menos:
	defb 07fh,0bfh,0dfh,0efh,0f7h,0fbh,0fdh,0feh	; 88e4  ........

; ----------------------------------------------------------------------
; DATOS pendientes_de_los_rayos: Siete: lo que avanza cada rayo
;   0x88ec..0x88fa  (14 bytes)
DATA_pendientes_de_los_rayos:
	defb 0c0h,0ffh,0e0h,0ffh,0f0h,0ffh,000h,000h,010h,000h,020h,000h,040h,000h	; 88ec  .......... .@.

; ======================================================================
; CODIGO 0x88fa..0x89a1  (167 bytes)
; ======================================================================


rayos_del_mago:		; Siete, con puntos borrados al azar
	ld a,(095f5h)		;88fa   ; si los rayos del mago estan en marcha
	or a			;88fd   ; si los rayos del mago estan en marcha: es cero?
	ret z			;88fe   ; sale de rayos_del_mago si es cero: si los rayos del mago estan en marcha
	ld b,007h		;88ff   ; 7 vueltas
	ld iy,088ech		;8901   ; siete
rayos_del_mago_1:
	push bc			;8905   ; guarda BC mientras llama a azar y borra_un_punto
	ld hl,08400h		;8906
	ld (0903bh),hl		;8909   ; guarda columna donde se pinta
	ld a,030h		;890c   ; 0x30, para linea donde se pinta
	ld (0903dh),a		;890e   ; guarda linea donde se pinta
	call azar		;8911   ; un numero al azar en A
	and 03fh		;8914   ; numero al azar: solo los bits de 0x3F
	add a,018h		;8916   ; numero al azar + 0x18
	ld b,a			;8918   ; numero al azar, a B
	ld e,(iy+000h)		;8919   ; lo que avanza el rayo
	ld d,(iy+001h)		;891c   ; lo que baja el rayo
	inc iy		;891f   ; IY al byte siguiente
	inc iy		;8921   ; IY al byte siguiente
rayos_del_mago_2:
	push bc			;8923   ; guarda BC mientras llama a borra_un_punto
	push de			;8924   ; guarda DE mientras llama a borra_un_punto
	ld a,(0903dh)		;8925   ; linea donde se pinta
	ld b,a			;8928   ; linea donde se pinta, a B
	ld a,(0903ch)		;8929   ; linea donde se pinta, byte alto
	ld c,a			;892c   ; linea donde se pinta, byte alto, a C
	and 007h		;892d   ; linea donde se pinta, byte alto: solo los bits de 7
	ld l,a			;892f   ; linea donde se pinta, byte alto, a L
	ld h,000h		;8930
	ld de,088e4h		;8932   ; cada mascara borra un punto de los ocho
	add hl,de			;8935   ; HL + cada mascara borra un punto de los ocho
	call borra_un_punto		;8936   ; del cuadro, con esa mascara
	pop de			;8939   ; DE otra vez: columna donde se pinta
	ld hl,(0903bh)		;893a   ; columna donde se pinta
	add hl,de			;893d   ; columna donde se pinta + DE
	ld (0903bh),hl		;893e   ; guarda columna donde se pinta
	ld a,(0903dh)		;8941   ; linea donde se pinta
	inc a			;8944   ; linea donde se pinta + 1
	ld (0903dh),a		;8945   ; guarda linea donde se pinta
	pop bc			;8948   ; BC otra vez, como en 0x8923
	djnz rayos_del_mago_2		;8949   ; repite desde 0x8923, B vueltas: linea donde se pinta
	pop bc			;894b   ; BC otra vez, como en 0x8905
	djnz rayos_del_mago_1		;894c   ; repite desde 0x8905, 7 vueltas: columna donde se pinta
	ret			;894e   ; fin de rayos_del_mago
borra_un_punto:		; Del cuadro, con esa mascara
	push bc			;894f   ; guarda BC mientras llama a dir_cuadro
	push hl			;8950   ; guarda HL mientras llama a dir_cuadro
	call dir_cuadro		;8951   ; DE, la direccion en el cuadro de B y C
	pop hl			;8954   ; HL otra vez, como en 0x8950
	pop bc			;8955   ; BC otra vez, como en 0x894F
	ld a,(de)			;8956   ; lee el byte que toca
	and (hl)			;8957
	ld c,a			;8958
	ld a,(hl)			;8959   ; lee el byte que toca
	cpl			;895a
	or c			;895b
	ld (de),a			;895c   ; lo guarda donde apunta DE
	ret			;895d   ; fin de borra_un_punto
pinta_el_letrero:		; Puntos y record, arriba
	ld de,091aah		;895e   ; los colores del cuadro
	call pon_nueve_colores		;8961   ; los de la lista
	ld de,091c1h		;8964   ; los colores del cuadro, donde va el record
	call pon_nueve_colores		;8967   ; los de la lista
	ld c,000h		;896a
	ld iy,089a1h		;896c   ; las dos letras de delante de los puntos
	call escribe_en_el_cuadro		;8970   ; una cadena acabada en cero
	ld c,0b8h		;8973   ; columna: 0xB8
	ld iy,089abh		;8975   ; las dos letras de delante del record
escribe_en_el_cuadro:		; Una cadena acabada en cero
	ld b,000h		;8979   ; 0 vueltas
	call dir_cuadro		;897b   ; DE, la direccion en el cuadro de B y C
escribe_en_el_cuadro_1:
	ld a,(iy+000h)		;897e   ; la letra, o cero
	or a			;8981   ; la letra, o cero: es cero?
	ret z			;8982   ; sale de escribe_en_el_cuadro si es cero: la letra, o cero
	call letra_o_nada		;8983   ; acarreo si es un espacio
	jr c,escribe_en_el_cuadro_2		;8986   ; si: adelante, a 0x898D
	push de			;8988   ; guarda DE mientras llama a letra_en_el_cuadro
	call letra_en_el_cuadro		;8989   ; ocho lineas de una letra
	pop de			;898c   ; DE otra vez, como en 0x8988
escribe_en_el_cuadro_2:
	inc de			;898d   ; DE al byte siguiente, para la proxima
	inc iy		;898e   ; IY al byte siguiente
	jr escribe_en_el_cuadro_1		;8990   ; atras, a 0x897E: la letra, o cero
pon_nueve_colores:		; Los de la lista
	ld hl,089b5h		;8992   ; nueve, uno por caracter
	ld b,009h		;8995   ; 9 vueltas
pon_nueve_colores_1:
	ld a,(hl)			;8997   ; lee nueve, uno por caracter
	or a			;8998   ; nueve, uno por caracter: es cero?
	jr z,pon_nueve_colores_2		;8999   ; si: adelante, a 0x899C
	ld (de),a			;899b   ; lo guarda donde apunta DE
pon_nueve_colores_2:
	inc de			;899c   ; DE al byte siguiente, para la proxima
	inc hl			;899d   ; HL al byte siguiente de nueve, uno por caracter
	djnz pon_nueve_colores_1		;899e   ; repite desde 0x8997, 9 vueltas
	ret			;89a0   ; fin de pon_nueve_colores

; ----------------------------------------------------------------------
; DATOS letrero_puntos: Las dos letras de delante de los puntos
;   0x89a1..0x89a4  (3 bytes)
DATA_letrero_puntos:
	defb 041h,042h,020h	; 89a1

; ----------------------------------------------------------------------
; DATOS las_cifras_de_los_puntos: Las cifras de los puntos
;   0x89a4..0x89ab  (7 bytes)
DATA_las_cifras_de_los_puntos:
	defb 030h,030h,030h,030h,030h,030h,000h	; 89a4

; ----------------------------------------------------------------------
; DATOS letrero_record: Las dos letras de delante del record
;   0x89ab..0x89ae  (3 bytes)
DATA_letrero_record:
	defb 043h,044h,020h	; 89ab

; ----------------------------------------------------------------------
; DATOS las_cifras_del_record: Las cifras del record
;   0x89ae..0x89b5  (7 bytes)
DATA_las_cifras_del_record:
	defb 030h,030h,030h,030h,030h,030h,000h	; 89ae

; ----------------------------------------------------------------------
; DATOS colores_del_letrero: Nueve, uno por caracter
;   0x89b5..0x89be  (9 bytes)
DATA_colores_del_letrero:
	defb 020h,020h,000h,070h,070h,070h,070h,070h,070h	; 89b5    .pppppp

; ======================================================================
; CODIGO 0x89be..0x89db  (29 bytes)
; ======================================================================


cuenta_cuadros:		; En cada interrupcion
	ld a,(095ebh)		;89be   ; cuadros de este segundo
	inc a			;89c1   ; cuadros de este segundo + 1
	ld (095ebh),a		;89c2   ; guarda cuadros de este segundo
	cp 032h		;89c5   ; cuadros de este segundo: 0x32?
	ret nz			;89c7   ; sale de cuenta_cuadros si no es igual
	xor a			;89c8   ; A a cero, para cuadros de este segundo
	ld (095ebh),a		;89c9   ; guarda cuadros de este segundo
	ld a,(095ech)		;89cc   ; segundos que faltan
	or a			;89cf   ; segundos que faltan: es cero?
	ret z			;89d0   ; sale de cuenta_cuadros si es cero: segundos que faltan
	dec a			;89d1   ; segundos que faltan - 1
	ld (095ech),a		;89d2   ; guarda segundos que faltan
	rst 38h			;89d5
	rst 38h			;89d6
	rst 38h			;89d7
	rst 38h			;89d8
	rst 38h			;89d9
	ret			;89da   ; fin de cuenta_cuadros

; ----------------------------------------------------------------------
; DATOS musica_voz_1: La musica, canal A
;   0x89db..0x8a9e  (195 bytes)
DATA_musica_voz_1:
	defb 086h,00dh,08eh,001h,00fh,08bh,090h,002h,015h,08bh,098h,002h,000h,078h,00ch,000h	; 89db  .............x..
	defb 000h,08eh,00ch,000h,000h,078h,00ch,000h,000h,05eh,018h,000h,000h,06ah,006h,000h	; 89eb  .....x...^...j..
	defb 000h,078h,006h,000h,000h,06ah,012h,000h,000h,050h,036h,000h,000h,048h,006h,000h	; 89fb  .x...j...P6..H..
	defb 000h,050h,006h,000h,000h,05ah,006h,000h,000h,050h,006h,000h,000h,05ah,006h,000h	; 8a0b  .P...Z...P...Z..
	defb 000h,05eh,006h,000h,000h,05ah,006h,000h,000h,05eh,006h,000h,000h,06ah,006h,000h	; 8a1b  .^...Z...^...j..
	defb 000h,05eh,006h,000h,000h,06ah,006h,000h,000h,078h,006h,000h,09ch,06bh,08ah,000h	; 8a2b  .^...j...x...k..
	defb 04ch,006h,000h,000h,050h,006h,000h,000h,05ah,006h,000h,000h,050h,006h,000h,000h	; 8a3b  L...P...Z...P...
	defb 05ah,006h,000h,000h,064h,006h,000h,000h,05ah,006h,000h,000h,064h,006h,000h,000h	; 8a4b  Z...d...Z...d...
	defb 06ah,006h,000h,000h,064h,006h,000h,000h,06ah,006h,000h,000h,07eh,006h,000h,09ah	; 8a5b  j...d...j...~...
	defb 000h,07eh,006h,000h,000h,08eh,006h,000h,000h,096h,006h,000h,000h,08eh,006h,000h	; 8a6b  .~..............
	defb 000h,096h,006h,000h,000h,0a8h,006h,000h,000h,096h,006h,000h,000h,0a8h,006h,000h	; 8a7b  ................
	defb 000h,0beh,006h,000h,000h,0a8h,006h,000h,000h,0beh,006h,000h,000h,0c8h,006h,000h	; 8a8b  ................
	defb 092h,0dbh,089h	; 8a9b

; ----------------------------------------------------------------------
; DATOS musica_voz_2: La musica, canal C
;   0x8a9e..0x8ad9  (59 bytes)
DATA_musica_voz_2:
	defb 086h,00eh,08eh,001h,00fh,08bh,090h,001h,012h,08bh,098h,002h,004h,070h,048h,000h	; 8a9e  .............pH.
	defb 004h,0fch,048h,000h,005h,098h,024h,000h,004h,070h,024h,000h,09ch,0c2h,08ah,004h	; 8aae  ..H...$..p$.....
	defb 0b4h,048h,000h,09ah,004h,0b4h,012h,000h,003h,0f4h,006h,000h,005h,0ech,006h,000h	; 8abe  .H..............
	defb 005h,048h,006h,000h,004h,0b4h,024h,000h,092h,09eh,08ah	; 8ace  .H....$....

; ----------------------------------------------------------------------
; DATOS musica_voz_3: La musica, canal B
;   0x8ad9..0x8b29  (80 bytes)
DATA_musica_voz_3:
	defb 086h,00fh,082h,0edh,08ah,092h,0dbh,08ah,098h,004h,004h,070h,00ch,000h,004h,070h	; 8ad9  ...........p...p
	defb 006h,000h,09ah,094h,08eh,001h,010h,08bh,088h,098h,002h,08ch,00fh,000h,000h,006h	; 8ae9  ................
	defb 000h,08ch,000h,098h,002h,000h,000h,006h,000h,09ah,09ah,08ch,00fh,098h,003h,000h	; 8af9  ................
	defb 000h,00ch,000h,09ah,08ah,094h,080h,0feh,080h,002h,0feh,080h,000h,000h,000h,001h	; 8b09  ................
	defb 0ffh,001h,0ffh,001h,0ffh,001h,0ffh,001h,0ffh,001h,0ffh,001h,0ffh,001h,0ffh,081h	; 8b19  ................

; ----------------------------------------------------------------------
; DATOS ordenes_de_musica: Las quince rutinas
;   0x8b29..0x8b47  (30 bytes)
DATA_ordenes_de_musica:
	defb 01fh,08fh,096h,08dh,0a6h,08dh,0f9h,08eh,0dch,08eh,002h,08fh,0f2h,08dh,0fdh,08dh	; 8b29  ................
	defb 010h,08eh,023h,08eh,045h,08eh,06ah,08eh,0a1h,08eh,0aeh,08eh,02fh,08eh	; 8b39  ..#.E.j...../.

; ----------------------------------------------------------------------
; DATOS envolvente_vacia: 0x80: no hace nada
;   0x8b47..0x8b48  (1 bytes)
DATA_envolvente_vacia:
	defb 080h	; 8b47

; ======================================================================
; CODIGO 0x8b48..0x8f29  (993 bytes)
; ======================================================================


pon_musica:		; HL, DE y BC, las tres partituras
	di			;8b48   ; sin interrupciones mientras: el canal A de la musica
	push hl			;8b49   ; guarda HL: el bucle lo gasta
	push de			;8b4a   ; guarda DE: el bucle lo gasta
	push bc			;8b4b   ; guarda BC: el bucle lo gasta
	ld hl,09068h		;8b4c   ; el canal A de la musica
	ld (hl),000h		;8b4f   ; 0, en el canal A de la musica
	ld de,09069h		;8b51   ; el canal A, desde el segundo byte
	ld bc,0004eh		;8b54   ; 78 bytes
	ldir		;8b57   ; copia el canal A de la musica en: el canal A, desde el segundo byte
	ld a,038h		;8b59   ; en que canal: 0x38
	ld (090b7h),a		;8b5b   ; guarda la mezcla del PSG
	pop bc			;8b5e   ; BC otra vez, como en 0x8B4B
	pop de			;8b5f   ; DE otra vez: la partitura HL en el canal A
	pop hl			;8b60   ; HL otra vez: la partitura HL en el canal A
	xor a			;8b61   ; A a cero, para la partitura HL en el canal A
	push af			;8b62   ; guarda A y banderas mientras llama a pon_canal
	call pon_canal		;8b63   ; la partitura HL en el canal A
	pop af			;8b66   ; A y banderas otra vez, como en 0x8B62
	push bc			;8b67   ; BC pasa a BC
	pop bc			;8b68   ; y ya esta en BC
	push de			;8b69   ; DE pasa a HL
	pop hl			;8b6a   ; y ya esta en HL
	ld a,001h		;8b6b   ; en que canal: 1
	push af			;8b6d   ; guarda A y banderas mientras llama a pon_canal
	call pon_canal		;8b6e   ; la partitura HL en el canal A
	pop af			;8b71   ; A y banderas otra vez, como en 0x8B6D
	push bc			;8b72   ; BC pasa a HL
	pop hl			;8b73   ; y ya esta en HL
	ld a,002h		;8b74   ; en que canal: 2
	push af			;8b76   ; guarda A y banderas mientras llama a pon_canal
	call pon_canal		;8b77   ; la partitura HL en el canal A
	pop af			;8b7a   ; A y banderas otra vez, como en 0x8B76
	ei			;8b7b   ; vuelven las interrupciones, y con ellas la musica
	ret			;8b7c   ; fin de pon_musica
pon_efecto_libre:		; En el primer canal callado
	xor a			;8b7d   ; A a cero, para Z si el canal A calla
	call esta_libre		;8b7e   ; Z si el canal A calla
	jp z,pon_canal		;8b81   ; si: la partitura HL en el canal A
	inc a			;8b84
	call esta_libre		;8b85   ; Z si el canal A calla
	jp z,pon_canal		;8b88   ; si: la partitura HL en el canal A
	inc a			;8b8b
	call esta_libre		;8b8c   ; Z si el canal A calla
	jp z,pon_canal		;8b8f   ; si: la partitura HL en el canal A
	ret			;8b92   ; fin de pon_efecto_libre
esta_libre:		; Z si el canal A calla
	ld c,a			;8b93
	or a			;8b94   ; A es cero?
	jr z,esta_libre_2		;8b95   ; si: adelante, a 0x8BA8: el canal A de la musica
	dec a			;8b97
	jr z,esta_libre_1		;8b98   ; si: adelante, a 0x8BA1: el canal B de la musica
	ld a,(0909ch)		;8b9a   ; el canal C de la musica
	bit 7,a		;8b9d   ; bit 7 del canal C de la musica?
	ld a,c			;8b9f
	ret			;8ba0   ; fin de esta_libre
esta_libre_1:
	ld a,(09082h)		;8ba1   ; el canal B de la musica
	bit 7,a		;8ba4   ; bit 7 del canal B de la musica?
	ld a,c			;8ba6
	ret			;8ba7   ; fin de esta_libre
esta_libre_2:
	ld a,(09068h)		;8ba8   ; el canal A de la musica
	bit 7,a		;8bab   ; bit 7 del canal A de la musica?
	ld a,c			;8bad
	ret			;8bae   ; fin de esta_libre
pon_canal:		; La partitura HL en el canal A
	push af			;8baf   ; guarda A y banderas: hace falta para otra cosa (el canal A de la musica)
prepara_canal:		; Pone el guion HL en el canal A: envolventes vacias, pila, en marcha
	push ix		;8bb0   ; guarda IX: hace falta para otra cosa (el canal A de la musica)
	push de			;8bb2   ; guarda DE: hace falta para otra cosa (el canal A de la musica)
	or a			;8bb3   ; A es cero?
	jr nz,prepara_canal_1		;8bb4   ; no: adelante, a 0x8BBF: el canal B de la musica
	ld ix,09068h		;8bb6   ; el canal A de la musica
	ld de,090b9h		;8bba   ; la pila del canal A
	jr prepara_canal_3		;8bbd   ; adelante, a 0x8BD2: la partitura
prepara_canal_1:
	dec a			;8bbf
	jr nz,prepara_canal_2		;8bc0   ; no: adelante, a 0x8BCB: el canal C de la musica
	ld ix,09082h		;8bc2   ; el canal B de la musica
	ld de,090cdh		;8bc6   ; la pila del canal B
	jr prepara_canal_3		;8bc9   ; adelante, a 0x8BD2: la partitura
prepara_canal_2:
	ld ix,0909ch		;8bcb   ; el canal C de la musica
	ld de,090e1h		;8bcf   ; la pila del canal C
prepara_canal_3:
	ld (ix+011h),l		;8bd2   ; guarda la partitura
	ld (ix+012h),h		;8bd5   ; guarda la partitura, byte alto
	ld hl,08b47h		;8bd8   ; 0x80
	ld (ix+005h),l		;8bdb   ; guarda envolvente de volumen
	ld (ix+006h),h		;8bde   ; guarda envolvente de volumen, byte alto
	ld (ix+00bh),l		;8be1   ; guarda envolvente de tono
	ld (ix+00ch),h		;8be4   ; guarda envolvente de tono, byte alto
	ld (ix+013h),e		;8be7   ; guarda su pila
	ld (ix+017h),e		;8bea   ; guarda fondo de su pila
	ld (ix+014h),d		;8bed   ; guarda su pila, byte alto
	ld (ix+018h),d		;8bf0   ; guarda fondo de su pila, byte alto
	xor a			;8bf3   ; A a cero, para marcas del canal
	set 7,a		;8bf4   ; pone el bit 7 de A
	ld (ix+000h),a		;8bf6   ; guarda marcas del canal
	xor a			;8bf9   ; A a cero, para cuadros de esta nota
	ld (ix+003h),a		;8bfa   ; guarda cuadros de esta nota
	ld (ix+004h),a		;8bfd   ; guarda cuadros de la nota, byte alto
	pop de			;8c00   ; DE otra vez, como en 0x8BB2
	pop ix		;8c01   ; IX otra vez, como en 0x8BB0
	pop af			;8c03   ; A y banderas otra vez, como en 0x8BAF
	ret			;8c04   ; fin de prepara_canal
toca:		; Un cuadro de musica: los tres canales, y al PSG
	push ix		;8c05   ; guarda IX mientras llama a lleva_canal y al_psg
	ld ix,09068h		;8c07   ; el canal A de la musica
	ld a,001h		;8c0b
	call lleva_canal		;8c0d   ; un canal
	ld ix,09082h		;8c10   ; el canal B de la musica
	ld a,002h		;8c14
	call lleva_canal		;8c16   ; un canal
	ld ix,0909ch		;8c19   ; el canal C de la musica
	ld a,003h		;8c1d
	call lleva_canal		;8c1f   ; un canal
	call al_psg		;8c22   ; tono, volumen y ruido, a los registros
	pop ix		;8c25   ; IX otra vez, como en 0x8C05
	ret			;8c27   ; fin de toca
al_psg:		; Tono, volumen y ruido, a los registros
	ld ix,09068h		;8c28   ; el canal A de la musica
	bit 6,(ix+000h)		;8c2c   ; en silencio?
	jr nz,al_psg_1		;8c30   ; si: adelante, a 0x8C4A: el canal B de la musica
	ld a,00ah		;8c32   ; registro del PSG: 0x0A
	ld c,(ix+015h)		;8c34   ; volumen
	call al_chip		;8c37   ; el registro A del PSG, con C
	ld a,004h		;8c3a   ; registro del PSG: 4
	ld c,(ix+001h)		;8c3c   ; periodo
	call al_chip		;8c3f   ; el registro A del PSG, con C
	ld a,005h		;8c42   ; registro del PSG: 5
	ld c,(ix+002h)		;8c44   ; periodo, byte alto
	call al_chip		;8c47   ; el registro A del PSG, con C
al_psg_1:
	ld ix,09082h		;8c4a   ; el canal B de la musica
	bit 6,(ix+000h)		;8c4e   ; en silencio?
	jr nz,al_psg_2		;8c52   ; si: adelante, a 0x8C6C: el canal C de la musica
	ld a,009h		;8c54   ; registro del PSG: 9
	ld c,(ix+015h)		;8c56   ; volumen
	call al_chip		;8c59   ; el registro A del PSG, con C
	ld a,002h		;8c5c   ; registro del PSG: 2
	ld c,(ix+001h)		;8c5e   ; periodo
	call al_chip		;8c61   ; el registro A del PSG, con C
	ld a,003h		;8c64   ; registro del PSG: 3
	ld c,(ix+002h)		;8c66   ; periodo, byte alto
	call al_chip		;8c69   ; el registro A del PSG, con C
al_psg_2:
	ld ix,0909ch		;8c6c   ; el canal C de la musica
	bit 6,(ix+000h)		;8c70   ; en silencio?
	jr nz,al_psg_3		;8c74   ; si: adelante, a 0x8C8E: la mezcla del PSG
	ld a,008h		;8c76   ; registro del PSG: 8
	ld c,(ix+015h)		;8c78   ; volumen
	call al_chip		;8c7b   ; el registro A del PSG, con C
	ld a,000h		;8c7e   ; registro del PSG: 0
	ld c,(ix+001h)		;8c80   ; periodo
	call al_chip		;8c83   ; el registro A del PSG, con C
	ld a,001h		;8c86   ; registro del PSG: 1
	ld c,(ix+002h)		;8c88   ; periodo, byte alto
	call al_chip		;8c8b   ; el registro A del PSG, con C
al_psg_3:
	ld a,(090b7h)		;8c8e   ; la mezcla del PSG
	ld c,a			;8c91   ; la mezcla del PSG, a C
	ld a,007h		;8c92   ; registro del PSG: 7
	call al_chip		;8c94   ; el registro A del PSG, con C
	ld a,(090b6h)		;8c97   ; periodo del ruido, si ha cambiado
	bit 7,a		;8c9a   ; bit 7 de periodo del ruido, si ha cambiado?
	ret z			;8c9c   ; sale de al_psg si es cero: periodo del ruido, si ha cambiado
	res 7,a		;8c9d   ; quita el bit 7 de periodo del ruido, si ha cambiado
	ld (090b6h),a		;8c9f   ; guarda periodo del ruido, si ha cambiado
	ld c,a			;8ca2   ; periodo del ruido, si ha cambiado, a C
	ld a,006h		;8ca3   ; registro del PSG: 6
	call al_chip		;8ca5   ; el registro A del PSG, con C
	ret			;8ca8   ; fin de al_psg
lleva_canal:		; Un canal: la nota que suena, o la orden siguiente
	bit 7,(ix+000h)		;8ca9   ; sonando?
	jr nz,lleva_canal_1		;8cad   ; si: adelante, a 0x8CB4: que canal se esta llevando
	set 6,(ix+000h)		;8caf   ; pone la marca: en silencio
	ret			;8cb3   ; fin de lleva_canal
lleva_canal_1:
	ld (090b8h),a		;8cb4   ; guarda que canal se esta llevando
	ld c,(ix+003h)		;8cb7   ; cuadros de esta nota
	ld b,(ix+004h)		;8cba   ; cuadros de la nota, byte alto
	ld a,c			;8cbd   ; cuadros de esta nota, a A
	or b			;8cbe   ; cuadros de esta nota, junto con cuadros de la nota, byte alto
	jr z,lleva_canal_2		;8cbf   ; si: adelante, a 0x8CCF: partitura acabada
	dec bc			;8cc1   ; BC, al byte de antes
	ld (ix+003h),c		;8cc2   ; guarda cuadros de esta nota
	ld (ix+004h),b		;8cc5   ; guarda cuadros de la nota, byte alto
	call mueve_volumen		;8cc8   ; un paso de la envolvente de volumen
	call mueve_tono		;8ccb   ; un paso de la envolvente de tono
	ret			;8cce   ; fin de lleva_canal
lleva_canal_2:
	bit 0,(ix+000h)		;8ccf   ; partitura acabada?
	jr nz,lleva_canal_3		;8cd3   ; si: adelante, a 0x8CDA: quita la marca: partitura acabada
	call lee_partitura		;8cd5   ; la orden o la nota siguiente
	jr lleva_canal_2		;8cd8   ; atras, a 0x8CCF: partitura acabada
lleva_canal_3:
	res 0,(ix+000h)		;8cda   ; quita la marca: partitura acabada
	ret			;8cde   ; fin de lleva_canal
mueve_volumen:		; Un paso de la envolvente de volumen
	bit 1,(ix+000h)		;8cdf   ; envolvente de volumen acabada?
	ret nz			;8ce3   ; si: sale de mueve_volumen
	ld a,(ix+009h)		;8ce4   ; cuadros hasta el paso de volumen
	or a			;8ce7   ; cuadros hasta el paso de volumen: es cero?
	jr z,mueve_volumen_1		;8ce8   ; si: adelante, a 0x8CEE: cada cuantos cuadros, el volumen
	dec (ix+009h)		;8cea   ; cuadros hasta el paso de volumen, uno menos
	ret			;8ced   ; fin de mueve_volumen
mueve_volumen_1:
	ld a,(ix+00ah)		;8cee   ; cada cuantos cuadros, el volumen
	ld (ix+009h),a		;8cf1   ; guarda cuadros hasta el paso de volumen
	ld l,(ix+007h)		;8cf4   ; por donde va la de volumen
	ld h,(ix+008h)		;8cf7   ; por donde va, byte alto
	ld a,080h		;8cfa
	cp (hl)			;8cfc
	jr nz,mueve_volumen_2		;8cfd   ; no: adelante, a 0x8D09: pone la marca: envolvente de volumen acabada
	ld l,(ix+005h)		;8cff   ; envolvente de volumen
	ld h,(ix+006h)		;8d02   ; envolvente de volumen, byte alto
	cp (hl)			;8d05
	ret z			;8d06   ; sale de mueve_volumen si es igual
	jr mueve_volumen_3		;8d07   ; adelante, a 0x8D13: por donde va la de volumen
mueve_volumen_2:
	ld a,081h		;8d09
	cp (hl)			;8d0b
	jr nz,mueve_volumen_3		;8d0c   ; no: adelante, a 0x8D13: por donde va la de volumen
	set 1,(ix+000h)		;8d0e   ; pone la marca: envolvente de volumen acabada
	ret			;8d12   ; fin de mueve_volumen
mueve_volumen_3:
	ld c,(hl)			;8d13
	inc hl			;8d14   ; HL al byte siguiente, para la proxima
	ld (ix+007h),l		;8d15   ; guarda por donde va la de volumen
	ld (ix+008h),h		;8d18   ; guarda por donde va, byte alto
	ld a,(ix+015h)		;8d1b   ; volumen
	add a,c			;8d1e   ; volumen + C
	ld c,a			;8d1f
	bit 7,a		;8d20   ; bit 7 de A?
	jr z,mueve_volumen_4		;8d22   ; no: adelante, a 0x8D25: volumen
	xor a			;8d24   ; A a cero, para volumen
mueve_volumen_4:
	ld (ix+015h),a		;8d25   ; guarda volumen
	ret			;8d28   ; fin de mueve_volumen
mueve_tono:		; Un paso de la envolvente de tono
	bit 2,(ix+000h)		;8d29   ; envolvente de tono acabada?
	ret nz			;8d2d   ; si: sale de mueve_tono
	ld a,(ix+00fh)		;8d2e   ; cuadros hasta el paso de tono
	or a			;8d31   ; cuadros hasta el paso de tono: es cero?
	jr z,mueve_tono_1		;8d32   ; si: adelante, a 0x8D38: cada cuantos cuadros, el tono
	dec (ix+00fh)		;8d34   ; cuadros hasta el paso de tono, uno menos
	ret			;8d37   ; fin de mueve_tono
mueve_tono_1:
	ld a,(ix+010h)		;8d38   ; cada cuantos cuadros, el tono
	ld (ix+00fh),a		;8d3b   ; guarda cuadros hasta el paso de tono
	ld l,(ix+00dh)		;8d3e   ; por donde va la de tono
	ld h,(ix+00eh)		;8d41   ; por donde va, byte alto
	ld a,080h		;8d44
	cp (hl)			;8d46
	jr nz,mueve_tono_2		;8d47   ; no: adelante, a 0x8D53: pone la marca: envolvente de tono acabada
	ld l,(ix+00bh)		;8d49   ; envolvente de tono
	ld h,(ix+00ch)		;8d4c   ; envolvente de tono, byte alto
	cp (hl)			;8d4f
	ret z			;8d50   ; sale de mueve_tono si es igual
	jr mueve_tono_3		;8d51   ; adelante, a 0x8D5D: por donde va la de tono
mueve_tono_2:
	ld a,081h		;8d53
	cp (hl)			;8d55
	jr nz,mueve_tono_3		;8d56   ; no: adelante, a 0x8D5D: por donde va la de tono
	set 2,(ix+000h)		;8d58   ; pone la marca: envolvente de tono acabada
	ret			;8d5c   ; fin de mueve_tono
mueve_tono_3:
	ld c,(hl)			;8d5d
	inc hl			;8d5e   ; HL al byte siguiente, para la proxima
	ld (ix+00dh),l		;8d5f   ; guarda por donde va la de tono
	ld (ix+00eh),h		;8d62   ; guarda por donde va, byte alto
	ld l,(ix+001h)		;8d65   ; periodo
	ld h,(ix+002h)		;8d68   ; periodo, byte alto
	ld b,000h		;8d6b   ; B a cero: solo cuenta C
	bit 7,c		;8d6d   ; bit 7 de C?
	jr z,mueve_tono_4		;8d6f   ; no: adelante, a 0x8D72: periodo
	dec b			;8d71   ; B a cero: solo cuenta C - 1
mueve_tono_4:
	add hl,bc			;8d72   ; HL + BC
	ld (ix+001h),l		;8d73   ; guarda periodo
	ld (ix+002h),h		;8d76   ; guarda periodo, byte alto
	ret			;8d79   ; fin de mueve_tono
lee_partitura:		; La orden o la nota siguiente
	ld l,(ix+011h)		;8d7a   ; la partitura
	ld h,(ix+012h)		;8d7d   ; la partitura, byte alto
	ld e,(hl)			;8d80
	ld d,000h		;8d81
	bit 7,e		;8d83   ; bit 7 de E?
	jr nz,lee_partitura_1		;8d85   ; si: adelante, a 0x8D8A: las quince rutinas
	dec hl			;8d87   ; HL, al byte de antes
	ld e,084h		;8d88
lee_partitura_1:
	res 7,e		;8d8a   ; quita el bit 7 de E
	push hl			;8d8c   ; guarda HL: hace falta para otra cosa (las quince rutinas)
	ld hl,08b29h		;8d8d   ; las quince rutinas
	add hl,de			;8d90   ; las quince rutinas + DE
	ld e,(hl)			;8d91   ; E, byte bajo de las quince rutinas
	inc hl			;8d92   ; HL al byte siguiente de las quince rutinas
	ld d,(hl)			;8d93   ; D, byte alto de las quince rutinas
	ex de,hl			;8d94   ; HL pasa a DE: las quince rutinas
	jp (hl)			;8d95   ; salta a donde diga HL
orden_salta:		; La partitura sigue en otro sitio
	pop hl			;8d96   ; HL otra vez, como en 0x8D8C
	inc hl			;8d97   ; HL al byte siguiente, que es el que toca
	ld e,(hl)			;8d98   ; E, byte bajo de la direccion leida
	inc hl			;8d99   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;8d9a   ; D, byte alto: la partitura
	inc hl			;8d9b   ; HL al byte siguiente, para la proxima
	ex de,hl			;8d9c   ; HL pasa a DE, y al reves
	ld (ix+011h),l		;8d9d   ; guarda la partitura
	ld (ix+012h),h		;8da0   ; guarda la partitura, byte alto
	jp guarda_vuelta		;8da3   ; guarda DE en la pila del canal
orden_periodo:		; Una nota con su periodo y su duracion
	pop hl			;8da6   ; saca HL, que se guardo antes de llegar aqui
	ld (ix+000h),081h		;8da7   ; marcas del canal: 0x81
	inc hl			;8dab   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;8dac
	inc hl			;8dad   ; HL al byte siguiente, que es el que toca
	ld e,(hl)			;8dae
	ld (ix+001h),e		;8daf   ; guarda periodo
	ld (ix+002h),d		;8db2   ; guarda periodo, byte alto
	inc hl			;8db5   ; HL al byte siguiente, que es el que toca
	ld e,(hl)			;8db6   ; E, byte bajo: cuadros de esta nota
	inc hl			;8db7   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;8db8   ; D, byte alto: cuadros de esta nota
	dec de			;8db9   ; DE, al byte de antes
	ld (ix+003h),e		;8dba   ; guarda cuadros de esta nota
	ld (ix+004h),d		;8dbd   ; guarda cuadros de la nota, byte alto
	ld a,(ix+016h)		;8dc0   ; volumen de salida
	bit 7,a		;8dc3   ; bit 7 de volumen de salida?
	jr z,orden_periodo_1		;8dc5   ; no: adelante, a 0x8DC8: volumen
	xor a			;8dc7   ; A a cero, para volumen
orden_periodo_1:
	ld (ix+015h),a		;8dc8   ; guarda volumen
	ld e,(ix+005h)		;8dcb   ; envolvente de volumen
	ld d,(ix+006h)		;8dce   ; envolvente de volumen, byte alto
	ld (ix+007h),e		;8dd1   ; guarda por donde va la de volumen
	ld (ix+008h),d		;8dd4   ; guarda por donde va, byte alto
	ld a,(ix+00ah)		;8dd7   ; cada cuantos cuadros, el volumen
	ld (ix+009h),a		;8dda   ; guarda cuadros hasta el paso de volumen
	ld e,(ix+00bh)		;8ddd   ; envolvente de tono
	ld d,(ix+00ch)		;8de0   ; envolvente de tono, byte alto
	ld (ix+00dh),e		;8de3   ; guarda por donde va la de tono
	ld (ix+00eh),d		;8de6   ; guarda por donde va, byte alto
	ld a,(ix+010h)		;8de9   ; cada cuantos cuadros, el tono
	ld (ix+00fh),a		;8dec   ; guarda cuadros hasta el paso de tono
	jp orden_volumen_2_1		;8def   ; adelante, a 0x8E77: la partitura
orden_periodo_2:
	pop hl			;8df2   ; saca HL, que se guardo antes de llegar aqui
	inc hl			;8df3   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;8df4   ; lee el byte que toca
	or 080h		;8df5   ; A, con los bits de 0x80 puestos
	ld (090b6h),a		;8df7   ; guarda periodo del ruido, si ha cambiado
	jp orden_volumen_2_1		;8dfa   ; adelante, a 0x8E77: la partitura
orden_volumen:		; La envolvente de volumen, y su paso
	pop hl			;8dfd   ; saca HL, que se guardo antes de llegar aqui
	inc hl			;8dfe   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;8dff   ; lee el byte que toca: cada cuantos cuadros, el volumen
	ld (ix+00ah),a		;8e00   ; guarda cada cuantos cuadros, el volumen
	inc hl			;8e03   ; HL al byte siguiente, que es el que toca
	ld e,(hl)			;8e04   ; E, byte bajo: envolvente de volumen
	inc hl			;8e05   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;8e06   ; D, byte alto: envolvente de volumen
	ld (ix+005h),e		;8e07   ; guarda envolvente de volumen
	ld (ix+006h),d		;8e0a   ; guarda envolvente de volumen, byte alto
	jp orden_volumen_2_1		;8e0d   ; adelante, a 0x8E77: la partitura
orden_tono:		; La envolvente de tono, y su paso
	pop hl			;8e10   ; saca HL, que se guardo antes de llegar aqui
	inc hl			;8e11   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;8e12   ; lee el byte que toca: cada cuantos cuadros, el tono
	ld (ix+010h),a		;8e13   ; guarda cada cuantos cuadros, el tono
	inc hl			;8e16   ; HL al byte siguiente, que es el que toca
	ld e,(hl)			;8e17   ; E, byte bajo: envolvente de tono
	inc hl			;8e18   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;8e19   ; D, byte alto: envolvente de tono
	ld (ix+00bh),e		;8e1a   ; guarda envolvente de tono
	ld (ix+00ch),d		;8e1d   ; guarda envolvente de tono, byte alto
	jp orden_volumen_2_1		;8e20   ; adelante, a 0x8E77: la partitura
orden_sigue:		; La partitura sigue en la direccion que viene
	pop hl			;8e23   ; saca HL, que se guardo antes de llegar aqui
	inc hl			;8e24   ; HL al byte siguiente, que es el que toca
	ld e,(hl)			;8e25   ; E, byte bajo: la partitura
	inc hl			;8e26   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;8e27   ; D, byte alto: la partitura
	ld (ix+011h),e		;8e28   ; guarda la partitura
	ld (ix+012h),d		;8e2b   ; guarda la partitura, byte alto
	ret			;8e2e   ; fin de orden_sigue
orden_sale:		; Sale de la repeticion en la ultima vuelta
	call saca_cuenta		;8e2f   ; saca B de la pila del canal
	call saca_vuelta		;8e32   ; saca DE de la pila del canal
	dec b			;8e35
	jr z,orden_sigue		;8e36   ; si: la partitura sigue en la direccion que viene
	inc b			;8e38
	call guarda_vuelta		;8e39   ; guarda DE en la pila del canal
	call guarda_cuenta		;8e3c   ; guarda B en la pila del canal
	pop hl			;8e3f   ; saca HL, que se guardo antes de llegar aqui
	inc hl			;8e40   ; HL al byte siguiente, para la proxima
	inc hl			;8e41   ; HL al byte siguiente, para la proxima
	jp orden_volumen_2_1		;8e42   ; adelante, a 0x8E77: la partitura
orden_vuelve:		; Vuelve de un trozo; sin trozo, se acaba
	pop hl			;8e45   ; saca HL, que se guardo antes de llegar aqui
	ld l,(ix+013h)		;8e46   ; su pila
	ld h,(ix+014h)		;8e49   ; su pila, byte alto
	ld e,(ix+017h)		;8e4c   ; fondo de su pila
	ld d,(ix+018h)		;8e4f   ; fondo de su pila, byte alto
	or a			;8e52   ; sin acarreo, para restar bien
	sbc hl,de		;8e53   ; HL - DE
	jr z,orden_vuelve_1		;8e55   ; si: adelante, a 0x8E61: marcas del canal: 1
	call saca_vuelta		;8e57   ; saca DE de la pila del canal
	ld (ix+011h),e		;8e5a   ; guarda la partitura
	ld (ix+012h),d		;8e5d   ; guarda la partitura, byte alto
	ret			;8e60   ; fin de orden_vuelve
orden_vuelve_1:
	ld (ix+000h),001h		;8e61   ; marcas del canal: 1
	ld (ix+015h),000h		;8e65   ; volumen, a cero
	ret			;8e69   ; fin de orden_vuelve
orden_vuelve_2:
	pop hl			;8e6a   ; saca HL, que se guardo antes de llegar aqui
	inc hl			;8e6b   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;8e6c   ; lee el byte que toca
	inc hl			;8e6d   ; HL al byte siguiente, que es el que toca
	ld c,(hl)			;8e6e   ; valor para al_chip
	push hl			;8e6f   ; guarda HL: se saca mas adelante, en otra parte
	call al_chip		;8e70   ; el registro A del PSG, con C
	jp orden_volumen_2		;8e73   ; la envolvente de volumen, y su paso
orden_volumen_2:		; La envolvente de volumen, y su paso
	pop hl			;8e76   ; saca HL, que se guardo antes de llegar aqui
orden_volumen_2_1:
	inc hl			;8e77   ; HL al byte siguiente, para la proxima
	ld (ix+011h),l		;8e78   ; guarda la partitura
	ld (ix+012h),h		;8e7b   ; guarda la partitura, byte alto
	ret			;8e7e   ; fin de orden_volumen_2
guarda_vuelta:		; Guarda DE en la pila del canal
	ld l,(ix+013h)		;8e7f   ; su pila
	ld h,(ix+014h)		;8e82   ; su pila, byte alto
	ld (hl),e			;8e85
	inc hl			;8e86   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;8e87
	inc hl			;8e88   ; HL al byte siguiente, para la proxima
	ld (ix+013h),l		;8e89   ; guarda su pila
	ld (ix+014h),h		;8e8c   ; guarda su pila, byte alto
	ret			;8e8f   ; fin de guarda_vuelta
saca_vuelta:		; Saca DE de la pila del canal
	ld l,(ix+013h)		;8e90   ; su pila
	ld h,(ix+014h)		;8e93   ; su pila, byte alto
	dec hl			;8e96   ; HL, al byte de antes
	ld d,(hl)			;8e97
	dec hl			;8e98   ; HL, al byte de antes
	ld e,(hl)			;8e99
	ld (ix+013h),l		;8e9a   ; guarda su pila
	ld (ix+014h),h		;8e9d   ; guarda su pila, byte alto
	ret			;8ea0   ; fin de saca_vuelta
saca_vuelta_1:
	pop hl			;8ea1   ; saca HL, que se guardo antes de llegar aqui
	inc hl			;8ea2   ; HL al byte siguiente, que es el que toca
	ld b,(hl)			;8ea3
	ex de,hl			;8ea4   ; HL pasa a DE, y al reves
	call guarda_vuelta		;8ea5   ; guarda DE en la pila del canal
	call guarda_cuenta		;8ea8   ; guarda B en la pila del canal
	ex de,hl			;8eab   ; HL pasa a DE: B en la pila del canal
	jr orden_volumen_2_1		;8eac   ; atras, a 0x8E77: la partitura
orden_otra_vez:		; Otra vuelta de la repeticion
	call saca_cuenta		;8eae   ; saca B de la pila del canal
	call saca_vuelta		;8eb1   ; saca DE de la pila del canal
	dec b			;8eb4
	jr z,orden_volumen_2		;8eb5   ; si: la envolvente de volumen, y su paso
	pop hl			;8eb7   ; saca HL, que se guardo antes de llegar aqui
	ld l,e			;8eb8
	ld h,d			;8eb9
	push hl			;8eba   ; guarda HL: se saca mas adelante, en otra parte
	call guarda_vuelta		;8ebb   ; guarda DE en la pila del canal
	call guarda_cuenta		;8ebe   ; guarda B en la pila del canal
	jr orden_volumen_2		;8ec1   ; la envolvente de volumen, y su paso
guarda_cuenta:		; Guarda B en la pila del canal
	ld l,(ix+013h)		;8ec3   ; su pila
	ld h,(ix+014h)		;8ec6   ; su pila, byte alto
	ld (hl),b			;8ec9
	inc hl			;8eca   ; HL al byte siguiente, para la proxima
	jr saca_cuenta_1		;8ecb   ; adelante, a 0x8ED5: su pila
saca_cuenta:		; Saca B de la pila del canal
	ld l,(ix+013h)		;8ecd   ; su pila
	ld h,(ix+014h)		;8ed0   ; su pila, byte alto
	dec hl			;8ed3   ; HL, al byte de antes
	ld b,(hl)			;8ed4
saca_cuenta_1:
	ld (ix+013h),l		;8ed5   ; guarda su pila
	ld (ix+014h),h		;8ed8   ; guarda su pila, byte alto
	ret			;8edb   ; fin de saca_cuenta
saca_cuenta_2:
	ld hl,090b7h		;8edc   ; la mezcla del PSG
	ld a,(090b8h)		;8edf   ; que canal se esta llevando
	cp 003h		;8ee2   ; que canal se esta llevando: 3?
	jr nz,saca_cuenta_3		;8ee4   ; no: adelante, a 0x8EEB
	res 3,(hl)		;8ee6   ; quita el bit 3 de la mezcla del PSG
	jp orden_volumen_2		;8ee8   ; la envolvente de volumen, y su paso
saca_cuenta_3:
	cp 002h		;8eeb   ; que canal se esta llevando: 2?
	jr nz,saca_cuenta_4		;8eed   ; no: adelante, a 0x8EF4
	res 4,(hl)		;8eef   ; quita el bit 4 de la mezcla del PSG
	jp orden_volumen_2		;8ef1   ; la envolvente de volumen, y su paso
saca_cuenta_4:
	res 5,(hl)		;8ef4   ; quita el bit 5 de la mezcla del PSG
	jp orden_volumen_2		;8ef6   ; la envolvente de volumen, y su paso
saca_cuenta_5:
	pop hl			;8ef9   ; saca HL, que se guardo antes de llegar aqui
	inc hl			;8efa   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;8efb   ; lee el byte que toca: volumen de salida
	ld (ix+016h),a		;8efc   ; guarda volumen de salida
	jp orden_volumen_2_1		;8eff   ; atras, a 0x8E77: la partitura
saca_cuenta_6:
	ld hl,090b7h		;8f02   ; la mezcla del PSG
	ld a,(090b8h)		;8f05   ; que canal se esta llevando
	cp 003h		;8f08   ; que canal se esta llevando: 3?
	jr nz,saca_cuenta_7		;8f0a   ; no: adelante, a 0x8F11
	set 3,(hl)		;8f0c   ; pone el bit 3 de la mezcla del PSG
	jp orden_volumen_2		;8f0e   ; la envolvente de volumen, y su paso
saca_cuenta_7:
	cp 002h		;8f11   ; que canal se esta llevando: 2?
	jr nz,saca_cuenta_8		;8f13   ; no: adelante, a 0x8F1A
	set 4,(hl)		;8f15   ; pone el bit 4 de la mezcla del PSG
	jp orden_volumen_2		;8f17   ; la envolvente de volumen, y su paso
saca_cuenta_8:
	set 5,(hl)		;8f1a   ; pone el bit 5 de la mezcla del PSG
	jp orden_volumen_2		;8f1c   ; la envolvente de volumen, y su paso
orden_fin:		; Se acaba la partitura
	pop hl			;8f1f   ; saca HL, que se guardo antes de llegar aqui
	ld (ix+000h),001h		;8f20   ; marcas del canal: 1
	ld (ix+015h),000h		;8f24   ; volumen, a cero
	ret			;8f28   ; fin de orden_fin

; ----------------------------------------------------------------------
; DATOS sonido_humo: Al deshacerse alguien
;   0x8f29..0x8f34  (11 bytes)
DATA_sonido_humo:
	defb 086h,00ch,08ah,090h,001h,035h,08fh,000h,048h,019h,000h	; 8f29  .....5..H..

; ----------------------------------------------------------------------
; DATOS partitura_vacia: Apaga el volumen y acaba
;   0x8f34..0x8f38  (4 bytes)
DATA_partitura_vacia:
	defb 080h,014h,0f6h,080h	; 8f34

; ----------------------------------------------------------------------
; DATOS sonido_paso: Un paso del heroe
;   0x8f38..0x8f49  (17 bytes)
DATA_sonido_paso:
	defb 086h,00ch,08ch,00fh,08eh,001h,047h,08fh,088h,000h,000h,004h,000h,08ah,080h,0fah	; 8f38  ......G.........
	defb 080h	; 8f48

; ----------------------------------------------------------------------
; DATOS sonido_arma: Al lanzar el arma
;   0x8f49..0x8f77  (46 bytes)
DATA_sonido_arma:
	defb 086h,00fh,08ch,01eh,088h,000h,000h,001h,000h,08ch,019h,000h,000h,001h,000h,08ch	; 8f49  ................
	defb 014h,000h,000h,001h,000h,08ch,00fh,000h,000h,001h,000h,08ch,00ah,000h,000h,001h	; 8f59  ................
	defb 000h,08ch,005h,000h,000h,001h,000h,08ch,000h,000h,000h,001h,000h,080h	; 8f69  ..............

; ----------------------------------------------------------------------
; DATOS sonido_golpe: Al dar, o al recibir
;   0x8f77..0x8f83  (12 bytes)
DATA_sonido_golpe:
	defb 086h,00fh,08ah,090h,001h,09fh,08fh,000h,0eeh,00ah,000h,080h	; 8f77  ............

; ----------------------------------------------------------------------
; DATOS sonido_coger_1: Al coger algo
;   0x8f83..0x8f8f  (12 bytes)
DATA_sonido_coger_1:
	defb 086h,00fh,08ah,090h,002h,09bh,08fh,000h,08eh,032h,000h,080h	; 8f83  .........2..

; ----------------------------------------------------------------------
; DATOS sonido_coger_2: Al coger algo, la otra voz
;   0x8f8f..0x8fa1  (18 bytes)
DATA_sonido_coger_2:
	defb 086h,00fh,08ah,090h,002h,09dh,08fh,001h,0deh,032h,000h,080h,0fah,080h,0f4h,080h	; 8f8f  .........2......
	defb 0e5h,080h	; 8f9f

; ----------------------------------------------------------------------
; DATOS peligro_voz_1: Cuando sale alguien, canal A
;   0x8fa1..0x8fb1  (16 bytes)
DATA_peligro_voz_1:
	defb 086h,00fh,08ah,08eh,001h,00bh,090h,090h,002h,0f9h,08fh,000h,08eh,019h,000h,080h	; 8fa1  ................

; ----------------------------------------------------------------------
; DATOS peligro_voz_2: Cuando sale alguien, canal B
;   0x8fb1..0x8fc1  (16 bytes)
DATA_peligro_voz_2:
	defb 086h,00fh,08ah,08eh,001h,00bh,090h,090h,002h,0ffh,08fh,000h,050h,019h,000h,080h	; 8fb1  ............P...

; ----------------------------------------------------------------------
; DATOS peligro_voz_3: Cuando sale alguien, canal C
;   0x8fc1..0x8fd1  (16 bytes)
DATA_peligro_voz_3:
	defb 086h,00fh,08ah,08eh,001h,00bh,090h,090h,002h,005h,090h,001h,066h,019h,000h,080h	; 8fc1  ............f...

; ----------------------------------------------------------------------
; DATOS sonido_explosion: El reloj de arena: limpia la pantalla
;   0x8fd1..0x900d  (60 bytes)
DATA_sonido_explosion:
	defb 086h,00fh,08ch,000h,088h,000h,000h,006h,000h,08ch,005h,000h,000h,006h,000h,08ch	; 8fd1  ................
	defb 00ah,000h,000h,006h,000h,08ch,00fh,000h,000h,006h,000h,08ch,014h,000h,000h,006h	; 8fe1  ................
	defb 000h,08ch,019h,000h,000h,006h,000h,080h,01eh,0efh,023h,0ebh,028h,080h,0fbh,007h	; 8ff1  ..........#.(...
	defb 0f7h,00bh,0f3h,080h,0f4h,0f1h,0ech,0e2h,0d3h,080h,0ffh,080h	; 9001  ............

; ----------------------------------------------------------------------
; DATOS las_teclas_de_ahora: Las teclas de ahora
;   0x900d..0x900e  (1 bytes)
DATA_las_teclas_de_ahora:
	defb 0ffh	; 900d

; ----------------------------------------------------------------------
; DATOS las_teclas_de_antes: Las teclas de antes
;   0x900e..0x900f  (1 bytes)
DATA_las_teclas_de_antes:
	defb 0ffh	; 900e

; ----------------------------------------------------------------------
; DATOS se_deja_a_medias_la_vuelta_por_las_fic: Se deja a medias la vuelta por
;   las fichas
;   0x900f..0x9010  (1 bytes)
DATA_se_deja_a_medias_la_vuelta_por_las_fic:
	defb 0ffh	; 900f

; ----------------------------------------------------------------------
; DATOS la_semilla_del_azar: La semilla del azar
;   0x9010..0x9012  (2 bytes)
DATA_la_semilla_del_azar:
	defb 0ffh,0ffh	; 9010

; ----------------------------------------------------------------------
; DATOS su_x_antes_de_moverse: Su X, antes de moverse
;   0x9012..0x9014  (2 bytes)
DATA_su_x_antes_de_moverse:
	defb 0ffh,0ffh	; 9012

; ----------------------------------------------------------------------
; DATOS su_y_antes_de_moverse: Su Y, antes de moverse
;   0x9014..0x9016  (2 bytes)
DATA_su_y_antes_de_moverse:
	defb 0ffh,0ffh	; 9014

; ----------------------------------------------------------------------
; DATOS alto_del_que_se_mira: Alto del que se mira
;   0x9016..0x9017  (1 bytes)
DATA_alto_del_que_se_mira:
	defb 0ffh	; 9016

; ----------------------------------------------------------------------
; DATOS ancho_del_que_se_mira: Ancho del que se mira
;   0x9017..0x9018  (1 bytes)
DATA_ancho_del_que_se_mira:
	defb 0ffh	; 9017

; ----------------------------------------------------------------------
; DATOS que_se_busca_obstaculos_o_lo_otro: Que se busca: obstaculos o lo otro
;   0x9018..0x9019  (1 bytes)
DATA_que_se_busca_obstaculos_o_lo_otro:
	defb 0ffh	; 9018

; ----------------------------------------------------------------------
; DATOS el_suelo_con_que_ha_topado: El suelo con que ha topado
;   0x9019..0x901b  (2 bytes)
DATA_el_suelo_con_que_ha_topado:
	defb 0ffh,0ffh	; 9019

; ----------------------------------------------------------------------
; DATOS la_pared_con_que_ha_topado: La pared con que ha topado
;   0x901b..0x901d  (2 bytes)
DATA_la_pared_con_que_ha_topado:
	defb 0ffh,0ffh	; 901b

; ----------------------------------------------------------------------
; DATOS cuadros_que_han_pasado: Cuadros que han pasado
;   0x901d..0x902f  (18 bytes)
DATA_cuadros_que_han_pasado:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 901d  ................
	defb 0ffh,0ffh	; 902d

; ----------------------------------------------------------------------
; DATOS x_de_la_esquina_de_la_ventana_en_punto: X de la esquina de la ventana,
;   en puntos
;   0x902f..0x9030  (1 bytes)
DATA_x_de_la_esquina_de_la_ventana_en_punto:
	defb 0ffh	; 902f

; ----------------------------------------------------------------------
; DATOS x_de_la_esquina_byte_alto_la_pantalla: X de la esquina, byte alto: la
;   pantalla
;   0x9030..0x9031  (1 bytes)
DATA_x_de_la_esquina_byte_alto_la_pantalla:
	defb 0ffh	; 9030

; ----------------------------------------------------------------------
; DATOS y_de_la_esquina_de_la_ventana_en_punto: Y de la esquina de la ventana,
;   en puntos
;   0x9031..0x9033  (2 bytes)
DATA_y_de_la_esquina_de_la_ventana_en_punto:
	defb 0ffh,0ffh	; 9031

; ----------------------------------------------------------------------
; DATOS columnas_que_se_recortan_del_trozo: Columnas que se recortan del trozo
;   0x9033..0x9035  (2 bytes)
DATA_columnas_que_se_recortan_del_trozo:
	defb 0ffh,0ffh	; 9033

; ----------------------------------------------------------------------
; DATOS lineas_que_se_recortan_del_trozo: Lineas que se recortan del trozo
;   0x9035..0x9037  (2 bytes)
DATA_lineas_que_se_recortan_del_trozo:
	defb 0ffh,0ffh	; 9035

; ----------------------------------------------------------------------
; DATOS ancho_del_dibujo_en_puntos: Ancho del dibujo, en puntos
;   0x9037..0x9038  (1 bytes)
DATA_ancho_del_dibujo_en_puntos:
	defb 0ffh	; 9037

; ----------------------------------------------------------------------
; DATOS ancho_que_falta_por_llenar: Ancho que falta por llenar
;   0x9038..0x9039  (1 bytes)
DATA_ancho_que_falta_por_llenar:
	defb 0ffh	; 9038

; ----------------------------------------------------------------------
; DATOS alto_del_dibujo: Alto del dibujo
;   0x9039..0x903b  (2 bytes)
DATA_alto_del_dibujo:
	defb 0ffh,0ffh	; 9039

; ----------------------------------------------------------------------
; DATOS columna_donde_se_pinta: Columna donde se pinta
;   0x903b..0x903c  (1 bytes)
DATA_columna_donde_se_pinta:
	defb 0ffh	; 903b

; ----------------------------------------------------------------------
; DATOS linea_donde_se_pinta_byte_alto: Linea donde se pinta, byte alto
;   0x903c..0x903d  (1 bytes)
DATA_linea_donde_se_pinta_byte_alto:
	defb 0ffh	; 903c

; ----------------------------------------------------------------------
; DATOS linea_donde_se_pinta: Linea donde se pinta
;   0x903d..0x903f  (2 bytes)
DATA_linea_donde_se_pinta:
	defb 0ffh,0ffh	; 903d

; ----------------------------------------------------------------------
; DATOS ancho_que_se_ve: Ancho que se ve
;   0x903f..0x9041  (2 bytes)
DATA_ancho_que_se_ve:
	defb 0ffh,0ffh	; 903f

; ----------------------------------------------------------------------
; DATOS alto_que_se_ve: Alto que se ve
;   0x9041..0x9043  (2 bytes)
DATA_alto_que_se_ve:
	defb 0ffh,0ffh	; 9041

; ----------------------------------------------------------------------
; DATOS la_x_de_lo_que_se_pinta: La X de lo que se pinta
;   0x9043..0x9045  (2 bytes)
DATA_la_x_de_lo_que_se_pinta:
	defb 0ffh,0ffh	; 9043

; ----------------------------------------------------------------------
; DATOS la_y_de_lo_que_se_pinta: La Y de lo que se pinta
;   0x9045..0x9047  (2 bytes)
DATA_la_y_de_lo_que_se_pinta:
	defb 0ffh,0ffh	; 9045

; ----------------------------------------------------------------------
; DATOS la_x_de_la_figura_entera: La X de la figura entera
;   0x9047..0x9049  (2 bytes)
DATA_la_x_de_la_figura_entera:
	defb 0ffh,0ffh	; 9047

; ----------------------------------------------------------------------
; DATOS la_y_de_la_figura_entera: La Y de la figura entera
;   0x9049..0x904b  (2 bytes)
DATA_la_y_de_la_figura_entera:
	defb 0ffh,0ffh	; 9049

; ----------------------------------------------------------------------
; DATOS puntos_que_se_quedan_fuera_por_la_izqu: Puntos que se quedan fuera por
;   la izquierda
;   0x904b..0x904d  (2 bytes)
DATA_puntos_que_se_quedan_fuera_por_la_izqu:
	defb 0ffh,0ffh	; 904b

; ----------------------------------------------------------------------
; DATOS lineas_que_se_quedan_fuera_por_arriba: Lineas que se quedan fuera por
;   arriba
;   0x904d..0x904f  (2 bytes)
DATA_lineas_que_se_quedan_fuera_por_arriba:
	defb 0ffh,0ffh	; 904d

; ----------------------------------------------------------------------
; DATOS lo_que_se_salta_de_los_colores: Lo que se salta de los colores
;   0x904f..0x9051  (2 bytes)
DATA_lo_que_se_salta_de_los_colores:
	defb 0ffh,0ffh	; 904f

; ----------------------------------------------------------------------
; DATOS el_dibujo_que_se_repite: El dibujo que se repite
;   0x9051..0x9053  (2 bytes)
DATA_el_dibujo_que_se_repite:
	defb 0ffh,0ffh	; 9051

; ----------------------------------------------------------------------
; DATOS los_colores_que_tocan: Los colores que tocan
;   0x9053..0x9055  (2 bytes)
DATA_los_colores_que_tocan:
	defb 0ffh,0ffh	; 9053

; ----------------------------------------------------------------------
; DATOS donde_van_los_colores_en_el_cuadro: Donde van los colores en el cuadro
;   0x9055..0x9057  (2 bytes)
DATA_donde_van_los_colores_en_el_cuadro:
	defb 0ffh,0ffh	; 9055

; ----------------------------------------------------------------------
; DATOS alto_del_dibujo_que_se_repite: Alto del dibujo que se repite
;   0x9057..0x9058  (1 bytes)
DATA_alto_del_dibujo_que_se_repite:
	defb 0ffh	; 9057

; ----------------------------------------------------------------------
; DATOS ancho_del_dibujo_que_se_repite: Ancho del dibujo que se repite
;   0x9058..0x9059  (1 bytes)
DATA_ancho_del_dibujo_que_se_repite:
	defb 0ffh	; 9058

; ----------------------------------------------------------------------
; DATOS la_lista_de_piezas: La lista de piezas
;   0x9059..0x905b  (2 bytes)
DATA_la_lista_de_piezas:
	defb 0ffh,0ffh	; 9059

; ----------------------------------------------------------------------
; DATOS ancho_del_dibujo_en_medias_columnas: Ancho del dibujo, en medias
;   columnas
;   0x905b..0x905c  (1 bytes)
DATA_ancho_del_dibujo_en_medias_columnas:
	defb 0ffh	; 905b

; ----------------------------------------------------------------------
; DATOS un_byte_que_se_borra_y_no_mira_nadie: Un byte que se borra y no mira
;   nadie
;   0x905c..0x905d  (1 bytes)
DATA_un_byte_que_se_borra_y_no_mira_nadie:
	defb 0ffh	; 905c

; ----------------------------------------------------------------------
; DATOS si_va_sin_mascara: Si va sin mascara
;   0x905d..0x905e  (1 bytes)
DATA_si_va_sin_mascara:
	defb 0ffh	; 905d

; ----------------------------------------------------------------------
; DATOS si_va_del_reves: Si va del reves
;   0x905e..0x905f  (1 bytes)
DATA_si_va_del_reves:
	defb 0ffh	; 905e

; ----------------------------------------------------------------------
; DATOS si_cae_en_media_columna: Si cae en media columna
;   0x905f..0x9060  (1 bytes)
DATA_si_cae_en_media_columna:
	defb 0ffh	; 905f

; ----------------------------------------------------------------------
; DATOS si_es_un_dibujo_de_fondo: Si es un dibujo de fondo
;   0x9060..0x9061  (1 bytes)
DATA_si_es_un_dibujo_de_fondo:
	defb 0ffh	; 9060

; ----------------------------------------------------------------------
; DATOS si_empieza_en_media_columna: Si empieza en media columna
;   0x9061..0x9062  (1 bytes)
DATA_si_empieza_en_media_columna:
	defb 0ffh	; 9061

; ----------------------------------------------------------------------
; DATOS el_color_o_donde_estan: El color, o donde estan
;   0x9062..0x9064  (2 bytes)
DATA_el_color_o_donde_estan:
	defb 0ffh,0ffh	; 9062

; ----------------------------------------------------------------------
; DATOS si_lleva_sus_colores: Si lleva sus colores
;   0x9064..0x9065  (1 bytes)
DATA_si_lleva_sus_colores:
	defb 0ffh	; 9064

; ----------------------------------------------------------------------
; DATOS la_pantalla_donde_empieza_la_que_se_re: La pantalla donde empieza la
;   que se repite
;   0x9065..0x9068  (3 bytes)
DATA_la_pantalla_donde_empieza_la_que_se_re:
	defb 0ffh,0ffh,0ffh	; 9065

; ----------------------------------------------------------------------
; DATOS el_canal_a_de_la_musica: El canal A de la musica
;   0x9068..0x9069  (1 bytes)
DATA_el_canal_a_de_la_musica:
	defb 0ffh	; 9068

; ----------------------------------------------------------------------
; DATOS el_canal_a_desde_el_segundo_byte: El canal A, desde el segundo byte
;   0x9069..0x9082  (25 bytes)
DATA_el_canal_a_desde_el_segundo_byte:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9069  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9079  .........

; ----------------------------------------------------------------------
; DATOS el_canal_b_de_la_musica: El canal B de la musica
;   0x9082..0x909c  (26 bytes)
DATA_el_canal_b_de_la_musica:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9082  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9092  ..........

; ----------------------------------------------------------------------
; DATOS el_canal_c_de_la_musica: El canal C de la musica
;   0x909c..0x90b6  (26 bytes)
DATA_el_canal_c_de_la_musica:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 909c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 90ac  ..........

; ----------------------------------------------------------------------
; DATOS periodo_del_ruido_si_ha_cambiado: Periodo del ruido, si ha cambiado
;   0x90b6..0x90b7  (1 bytes)
DATA_periodo_del_ruido_si_ha_cambiado:
	defb 0ffh	; 90b6

; ----------------------------------------------------------------------
; DATOS la_mezcla_del_psg: La mezcla del PSG
;   0x90b7..0x90b8  (1 bytes)
DATA_la_mezcla_del_psg:
	defb 0ffh	; 90b7

; ----------------------------------------------------------------------
; DATOS que_canal_se_esta_llevando: Que canal se esta llevando
;   0x90b8..0x90b9  (1 bytes)
DATA_que_canal_se_esta_llevando:
	defb 0ffh	; 90b8

; ----------------------------------------------------------------------
; DATOS la_pila_del_canal_a: La pila del canal A
;   0x90b9..0x90cd  (20 bytes)
DATA_la_pila_del_canal_a:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 90b9  ................
	defb 0ffh,0ffh,0ffh,0ffh	; 90c9

; ----------------------------------------------------------------------
; DATOS la_pila_del_canal_b: La pila del canal B
;   0x90cd..0x90e1  (20 bytes)
DATA_la_pila_del_canal_b:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 90cd  ................
	defb 0ffh,0ffh,0ffh,0ffh	; 90dd

; ----------------------------------------------------------------------
; DATOS la_pila_del_canal_c: La pila del canal C
;   0x90e1..0x91aa  (201 bytes)
DATA_la_pila_del_canal_c:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 90e1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 90f1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9101  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9111  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9121  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9131  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9141  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9151  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9161  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9171  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9181  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9191  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 91a1  .........

; ----------------------------------------------------------------------
; DATOS los_colores_del_cuadro: Los colores del cuadro
;   0x91aa..0x91c1  (23 bytes)
DATA_los_colores_del_cuadro:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 91aa  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 91ba

; ----------------------------------------------------------------------
; DATOS los_colores_del_cuadro_donde_va_el_rec: Los colores del cuadro, donde
;   va el record
;   0x91c1..0x93ea  (553 bytes)
DATA_los_colores_del_cuadro_donde_va_el_rec:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 91c1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 91d1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 91e1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 91f1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9201  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9211  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9221  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9231  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9241  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9251  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9261  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9271  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9281  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9291  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 92a1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 92b1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 92c1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 92d1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 92e1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 92f1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9301  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9311  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9321  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9331  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9341  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9351  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9361  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9371  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9381  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9391  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 93a1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 93b1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 93c1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 93d1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 93e1  .........

; ----------------------------------------------------------------------
; DATOS los_colores_del_cuadro_la_ultima_fila: Los colores del cuadro, la
;   ultima fila
;   0x93ea..0x9402  (24 bytes)
DATA_los_colores_del_cuadro_la_ultima_fila:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 93ea  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 93fa  ........

; ----------------------------------------------------------------------
; DATOS la_marca_de_antes_de_las_fichas: La marca de antes de las fichas
;   0x9402..0x941a  (24 bytes)
DATA_la_marca_de_antes_de_las_fichas:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9402  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9412  ........

; ----------------------------------------------------------------------
; DATOS la_ficha_del_heroe: La ficha del heroe
;   0x941a..0x941c  (2 bytes)
DATA_la_ficha_del_heroe:
	defb 0ffh,0ffh	; 941a

; ----------------------------------------------------------------------
; DATOS el_estado_del_heroe: El estado del heroe
;   0x941c..0x941f  (3 bytes)
DATA_el_estado_del_heroe:
	defb 0ffh,0ffh,0ffh	; 941c

; ----------------------------------------------------------------------
; DATOS el_tipo_de_la_primera_ficha_0_si_es_el: El tipo de la primera ficha: 0
;   si es el heroe
;   0x941f..0x9421  (2 bytes)
DATA_el_tipo_de_la_primera_ficha_0_si_es_el:
	defb 0ffh,0ffh	; 941f

; ----------------------------------------------------------------------
; DATOS la_y_del_heroe: La Y del heroe
;   0x9421..0x9423  (2 bytes)
DATA_la_y_del_heroe:
	defb 0ffh,0ffh	; 9421

; ----------------------------------------------------------------------
; DATOS la_x_del_heroe: La X del heroe
;   0x9423..0x9427  (4 bytes)
DATA_la_x_del_heroe:
	defb 0ffh,0ffh,0ffh,0ffh	; 9423

; ----------------------------------------------------------------------
; DATOS el_arma_que_acaba_de_salir: El arma que acaba de salir
;   0x9427..0x9432  (11 bytes)
DATA_el_arma_que_acaba_de_salir:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9427  ...........

; ----------------------------------------------------------------------
; DATOS las_fichas_de_los_demas: Las fichas de los demas
;   0x9432..0x9552  (288 bytes)
DATA_las_fichas_de_los_demas:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9432  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9442  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9452  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9462  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9472  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9482  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9492  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 94a2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 94b2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 94c2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 94d2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 94e2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 94f2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9502  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9512  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9522  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9532  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9542  ................

; ----------------------------------------------------------------------
; DATOS las_fichas_de_las_armas_que_vuelan: Las fichas de las armas que vuelan
;   0x9552..0x95b2  (96 bytes)
DATA_las_fichas_de_las_armas_que_vuelan:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9552  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9562  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9572  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9582  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9592  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 95a2  ................

; ----------------------------------------------------------------------
; DATOS la_marca_de_despues_de_las_fichas: La marca de despues de las fichas
;   0x95b2..0x95b3  (1 bytes)
DATA_la_marca_de_despues_de_las_fichas:
	defb 0ffh	; 95b2

; ----------------------------------------------------------------------
; DATOS cuantos_hay_en_la_lista_de_pintar: Cuantos hay en la lista de pintar
;   0x95b3..0x95b4  (1 bytes)
DATA_cuantos_hay_en_la_lista_de_pintar:
	defb 0ffh	; 95b3

; ----------------------------------------------------------------------
; DATOS la_lista_de_pintar_por_la_y_de_los_pie: La lista de pintar, por la Y
;   de los pies
;   0x95b4..0x95e7  (51 bytes)
DATA_la_lista_de_pintar_por_la_y_de_los_pie:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 95b4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 95c4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 95d4  ................
	defb 0ffh,0ffh,0ffh	; 95e4

; ----------------------------------------------------------------------
; DATOS la_portada_0_o_el_juego_1: La portada (0) o el juego (1)
;   0x95e7..0x95e8  (1 bytes)
DATA_la_portada_0_o_el_juego_1:
	defb 0ffh	; 95e7

; ----------------------------------------------------------------------
; DATOS la_zona_del_nivel: La zona del nivel
;   0x95e8..0x95e9  (1 bytes)
DATA_la_zona_del_nivel:
	defb 0ffh	; 95e8

; ----------------------------------------------------------------------
; DATOS zona_de_los_que_se_quedan: La zona de los que se quedan
;   0x95e9..0x95ea  (1 bytes)
DATA_zona_de_los_que_se_quedan:
	defb 0ffh	; 95e9

; ----------------------------------------------------------------------
; DATOS si_nadie_toca_al_heroe_no_lo_enciende: Si nadie toca al heroe: no lo
;   enciende ninguna rutina
;   0x95ea..0x95eb  (1 bytes)
DATA_si_nadie_toca_al_heroe_no_lo_enciende:
	defb 0ffh	; 95ea

; ----------------------------------------------------------------------
; DATOS cuadros_de_este_segundo: Cuadros de este segundo
;   0x95eb..0x95ec  (1 bytes)
DATA_cuadros_de_este_segundo:
	defb 0ffh	; 95eb

; ----------------------------------------------------------------------
; DATOS segundos_que_faltan: Segundos que faltan
;   0x95ec..0x95ed  (1 bytes)
DATA_segundos_que_faltan:
	defb 0ffh	; 95ec

; ----------------------------------------------------------------------
; DATOS lo_que_avanza_al_saltar_0_parado_3_and: Lo que avanza al saltar: 0
;   parado, 3 andando
;   0x95ed..0x95ee  (1 bytes)
DATA_lo_que_avanza_al_saltar_0_parado_3_and:
	defb 0ffh	; 95ed

; ----------------------------------------------------------------------
; DATOS techo_por_pintar: Imagenes que faltan para dejar de pintar el techo
;   0x95ee..0x95ef  (1 bytes)
DATA_techo_por_pintar:
	defb 0ffh	; 95ee

; ----------------------------------------------------------------------
; DATOS el_arma_del_heroe: El arma del heroe
;   0x95ef..0x95f0  (1 bytes)
DATA_el_arma_del_heroe:
	defb 0ffh	; 95ef

; ----------------------------------------------------------------------
; DATOS tope_por_la_izquierda_ya_no_se_vuelve: Tope por la izquierda: ya no se
;   vuelve atras
;   0x95f0..0x95f2  (2 bytes)
DATA_tope_por_la_izquierda_ya_no_se_vuelve:
	defb 0ffh,0ffh	; 95f0

; ----------------------------------------------------------------------
; DATOS la_energia: La energia
;   0x95f2..0x95f3  (1 bytes)
DATA_la_energia:
	defb 0ffh	; 95f2

; ----------------------------------------------------------------------
; DATOS los_objetos_cogidos: Los objetos cogidos
;   0x95f3..0x95f4  (1 bytes)
DATA_los_objetos_cogidos:
	defb 0ffh	; 95f3

; ----------------------------------------------------------------------
; DATOS cuantos_duendes_van_delante: Cuantos duendes van delante
;   0x95f4..0x95f5  (1 bytes)
DATA_cuantos_duendes_van_delante:
	defb 0ffh	; 95f4

; ----------------------------------------------------------------------
; DATOS la_zona_de_los_que_se_quedan: La zona de los que se quedan
;   0x95f5..0x95f6  (1 bytes)
DATA_la_zona_de_los_que_se_quedan:
	defb 0ffh	; 95f5

; ----------------------------------------------------------------------
; DATOS los_puntos: Los puntos
;   0x95f6..0x95f8  (2 bytes)
DATA_los_puntos:
	defb 0ffh,0ffh	; 95f6

; ----------------------------------------------------------------------
; DATOS el_record: El record
;   0x95f8..0x95fa  (2 bytes)
DATA_el_record:
	defb 0ffh,0ffh	; 95f8

; ----------------------------------------------------------------------
; DATOS el_final_de_las_variables: El final de las variables
;   0x95fa..0x96fa  (256 bytes)
DATA_el_final_de_las_variables:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 95fa  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 960a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 961a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 962a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 963a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 964a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 965a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 966a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 967a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 968a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 969a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 96aa  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 96ba  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 96ca  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 96da  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 96ea  ................

; ----------------------------------------------------------------------
; DATOS marcador_medidas: Ancho, alto y colores
;   0x96fa..0x96fe  (4 bytes)
DATA_marcador_medidas:
	defb 040h,030h,0feh,09ch	; 96fa

; ----------------------------------------------------------------------
; DATOS marcador: El dibujo de abajo: 32 por 6 caracteres
;   0x96fe..0x9cfe  (1536 bytes)
DATA_marcador:
	defb 000h,000h,0feh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,01fh,0d1h	; 96fe  ................
	defb 045h,0f8h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,07fh,000h,000h	; 970e  E...............
	defb 000h,003h,073h,080h,02ch,000h,034h,010h,00bh,00ch,000h,000h,015h,054h,077h,0eah	; 971e  ..s.,.4......Tw.
	defb 0abh,0eeh,02ah,0a8h,000h,000h,030h,0d0h,008h,02ch,000h,034h,001h,0ceh,0c0h,000h	; 972e  ..*...0..,.4....
	defb 000h,00dh,0e0h,0ceh,0d3h,041h,04bh,06ch,0b4h,092h,0d0h,003h,0aah,0a8h,0afh,0f4h	; 973e  .....AKl........
	defb 05fh,0f5h,015h,055h,0c0h,00bh,049h,02dh,036h,0d2h,082h,0cbh,073h,007h,0b0h,000h	; 974e  _..U..I-6...s...
	defb 000h,037h,070h,071h,000h,0b2h,090h,083h,048h,061h,02ah,01fh,0d5h,050h,067h,0eah	; 975e  .7pq....Ha*..Pg.
	defb 08fh,0e6h,00ah,0abh,0f8h,054h,086h,012h,0c1h,009h,04dh,000h,08eh,00eh,0ech,000h	; 976e  .....T....M.....
	defb 000h,0ceh,0bch,080h,00ah,00dh,02ah,020h,094h,010h,004h,07fh,0eah,0a0h,0f3h,0fdh	; 977e  ......* ........
	defb 05fh,0cfh,005h,057h,0feh,020h,008h,029h,004h,054h,0b0h,050h,001h,03dh,073h,000h	; 978e  _..W. .).T.P.=s.
	defb 003h,038h,07bh,01ah,005h,022h,0ddh,015h,06ah,0a9h,030h,0ffh,0f5h,040h,05fh,0fbh	; 979e  .8{.."..j.0..@_.
	defb 0bfh,0fah,002h,0afh,0ffh,00ch,095h,056h,0a8h,0bbh,044h,0a0h,058h,0deh,01ch,0c0h	; 97ae  .......V..D.X...
	defb 00ch,0b0h,0ech,06dh,0a2h,0b7h,0eah,0dbh,0b5h,052h,0c0h,07fh,0eah,080h,000h,03fh	; 97be  ...m.....R.....?
	defb 07eh,000h,005h,057h,0feh,003h,04ah,0adh,0dbh,057h,0edh,045h,0b6h,037h,00dh,030h	; 97ce  ~..W..J..W.E.7.0
	defb 031h,063h,0b1h,0bbh,055h,05ah,0bfh,06eh,0d8h,0edh,080h,03fh,0fdh,040h,000h,003h	; 97de  1c..UZ.n...?.@..
	defb 0e0h,000h,002h,0bfh,0fch,001h,0b7h,01bh,076h,0fdh,05ah,0aah,0ddh,08dh,0c6h,08ch	; 97ee  ........v.Z.....
	defb 062h,0ceh,0ceh,0ddh,0beh,0f5h,0d5h,0d5h,0fdh,0bbh,040h,03fh,0fah,080h,03fh,080h	; 97fe  b.........@?..?.
	defb 000h,0f8h,001h,05fh,0fch,002h,0ddh,0bfh,0abh,0abh,0afh,07dh,0bbh,073h,073h,046h	; 980e  ..._.......}.ssF
	defb 0c5h,0bbh,017h,0ffh,0ffh,0efh,07bh,0bfh,0f7h,0fdh,0e0h,01fh,0fdh,000h,05fh,078h	; 981e  ......{......._x
	defb 00fh,054h,002h,0bfh,0f8h,007h,0bfh,0efh,0fdh,0deh,0f7h,0ffh,0ffh,0e8h,0ddh,0a3h	; 982e  .T..............
	defb 08bh,0ech,06dh,0d7h,0f7h,0d7h,0beh,0f7h,0dfh,0f8h,0b0h,01fh,0feh,080h,0ffh,0f5h	; 983e  ..m.............
	defb 057h,0e0h,001h,07fh,0f8h,00dh,01fh,0fbh,0efh,07dh,0ebh,0efh,0ebh,0b6h,037h,0d1h	; 984e  W........}....7.
	defb 095h,030h,0beh,0ffh,0beh,0efh,0efh,0feh,0fbh,0ddh,0e8h,00fh,0fdh,000h,0beh,0feh	; 985e  .0..............
	defb 0beh,08dh,002h,0bfh,0f0h,017h,0bbh,0dfh,07fh,0f7h,0f7h,07dh,0ffh,07dh,00ch,0a9h	; 986e  ...........}.}..
	defb 088h,0c1h,06dh,0edh,0dbh,0fdh,0ffh,0bfh,0feh,0feh,0f8h,00fh,0feh,080h,041h,0bdh	; 987e  ..m...........A.
	defb 07dh,017h,001h,07fh,0f0h,01fh,07fh,07fh,0fdh,0ffh,0bfh,0dbh,0b7h,0b6h,083h,011h	; 988e  }...............
	defb 083h,002h,0d7h,0bfh,0afh,0dfh,0ffh,0f7h,0ffh,0ffh,0dch,007h,0ffh,000h,01ch,06fh	; 989e  ...............o
	defb 0beh,03dh,002h,0ffh,0e0h,03bh,0ffh,0ffh,0efh,0ffh,0fbh,0f5h,0fdh,0ebh,040h,0c1h	; 98ae  .=...;........@.
	defb 044h,005h,000h,000h,0ffh,000h,000h,0fbh,000h,000h,0fch,003h,0feh,080h,067h,016h	; 98be  D.............g.
	defb 0f4h,066h,005h,07fh,0c0h,03fh,000h,000h,0dfh,000h,000h,0ffh,000h,000h,0a0h,022h	; 98ce  .f...?........."
	defb 02ah,00ah,0ffh,0ffh,06ah,0ffh,0ffh,07eh,0ffh,0ffh,076h,001h,0ffh,040h,059h,08fh	; 98de  *...j..~..v..@Y.
	defb 079h,098h,002h,0ffh,080h,06eh,0ffh,0ffh,07eh,0ffh,0ffh,056h,0ffh,0ffh,050h,054h	; 98ee  y....n..~..V..PT
	defb 011h,005h,000h,000h,0b5h,000h,000h,02dh,000h,000h,0beh,000h,0ffh,080h,026h,066h	; 98fe  .......-......&f
	defb 0a6h,064h,005h,0ffh,000h,07dh,000h,000h,0b4h,000h,000h,0adh,000h,000h,0a0h,088h	; 990e  .d...}..........
	defb 000h,08dh,000h,000h,0bdh,000h,000h,0bdh,000h,000h,0bbh,000h,07fh,0c0h,001h,09bh	; 991e  ................
	defb 049h,080h,00bh,0feh,000h,0ddh,000h,000h,0bdh,000h,000h,0bdh,000h,000h,0b1h,000h	; 992e  I...............
	defb 001h,015h,000h,000h,0adh,000h,000h,0bdh,000h,000h,0bfh,080h,03fh,0a0h,004h,0c5h	; 993e  ............?...
	defb 0d3h,020h,007h,0fch,001h,0fdh,000h,000h,0bdh,000h,000h,0b5h,000h,000h,0a8h,080h	; 994e  . ..............
	defb 000h,089h,000h,000h,085h,000h,000h,0adh,000h,000h,0bdh,0c0h,01fh,0d0h,00ah,00bh	; 995e  ................
	defb 0e6h,050h,00bh,0f8h,003h,0bdh,000h,000h,0b5h,000h,000h,0a1h,000h,000h,091h,000h	; 996e  .P..............
	defb 000h,05dh,000h,000h,0adh,000h,000h,095h,000h,000h,0a8h,0e0h,00fh,0e8h,004h,017h	; 997e  .]..............
	defb 0d8h,020h,017h,0f0h,007h,015h,000h,000h,0a9h,000h,000h,0b5h,000h,000h,0bah,000h	; 998e  . ..............
	defb 000h,095h,000h,000h,0bdh,000h,000h,0adh,000h,000h,0bdh,070h,007h,0f4h,030h,066h	; 999e  ...........p..0f
	defb 0e6h,00ch,02fh,0e0h,00eh,0bdh,000h,000h,0b5h,000h,000h,0bdh,000h,000h,0a9h,000h	; 99ae  ../.............
	defb 001h,021h,000h,000h,09dh,000h,000h,0bdh,000h,000h,0bfh,0f8h,003h,0fah,06fh,09bh	; 99be  .!............o.
	defb 059h,0f6h,05fh,0c0h,01fh,0fdh,000h,000h,0bdh,000h,000h,0b9h,000h,000h,084h,080h	; 99ce  Y._.............
	defb 000h,095h,000h,000h,0b9h,000h,000h,0b5h,000h,000h,000h,0fch,001h,0fch,0d0h,05eh	; 99de  ...............^
	defb 0fah,00bh,03fh,080h,03fh,0edh,000h,000h,0adh,000h,000h,09dh,000h,000h,0a9h,000h	; 99ee  ..?.?...........
	defb 000h,0adh,000h,000h,0bdh,000h,000h,09dh,000h,000h,0bfh,06eh,000h,0feh,0ffh,0dfh	; 99fe  ...........n....
	defb 07bh,0ffh,07fh,000h,077h,079h,000h,000h,0b9h,000h,000h,0bdh,000h,000h,0b5h,000h	; 9a0e  {...wy..........
	defb 001h,019h,000h,000h,0adh,000h,000h,0bdh,000h,000h,055h,07fh,000h,0fch,0efh,0efh	; 9a1e  ..........U.....
	defb 0f7h,0efh,03fh,000h,0ffh,0bdh,000h,000h,0bdh,000h,000h,0b5h,000h,000h,098h,080h	; 9a2e  ..?.............
	defb 000h,08dh,000h,000h,0b5h,000h,000h,0adh,000h,000h,000h,0fbh,080h,07eh,0deh,057h	; 9a3e  .............~.W
	defb 0eeh,077h,07eh,001h,0dfh,0fdh,000h,000h,0b5h,000h,000h,0adh,000h,000h,0b1h,000h	; 9a4e  .w~.............
	defb 000h,059h,000h,000h,09dh,000h,000h,0bdh,000h,000h,07eh,0dfh,0c0h,07eh,0b9h,0a8h	; 9a5e  .Y........~..~..
	defb 015h,01fh,07eh,003h,0fbh,0d9h,000h,000h,0bdh,000h,000h,0b9h,000h,000h,09ah,000h	; 9a6e  ..~.............
	defb 000h,08dh,000h,000h,0b9h,000h,000h,0b5h,000h,000h,05ah,0f7h,0e0h,03eh,0f2h,0deh	; 9a7e  ..........Z..>..
	defb 0bah,08dh,07ch,007h,0efh,0b5h,000h,000h,0adh,000h,000h,09dh,000h,000h,0b1h,000h	; 9a8e  ..|.............
	defb 000h,055h,000h,000h,0bdh,000h,000h,0bdh,000h,000h,075h,06dh,0b0h,01eh,073h,07fh	; 9a9e  .U........um..s.
	defb 07fh,04eh,078h,00dh,0b6h,0f9h,000h,000h,0bdh,000h,000h,0bdh,000h,000h,0aah,000h	; 9aae  .Nx.............
	defb 000h,089h,000h,000h,081h,000h,000h,081h,000h,000h,068h,0ffh,0fch,00fh,065h,0e7h	; 9abe  ..........h...e.
	defb 0e6h,0a6h,0f0h,03fh,0fdh,06dh,000h,000h,081h,000h,000h,081h,000h,000h,091h,000h	; 9ace  ...?.m..........
	defb 000h,085h,000h,000h,0ffh,000h,000h,0ffh,000h,000h,059h,055h,081h,002h,02bh,091h	; 9ade  ..........YU..+.
	defb 089h,0d4h,040h,000h,000h,001h,000h,000h,0ffh,000h,000h,0ffh,000h,000h,0a1h,000h	; 9aee  ..@.............
	defb 005h,00ah,0ffh,0ffh,000h,000h,000h,000h,000h,000h,068h,000h,03ch,0c0h,02fh,000h	; 9afe  ..........h.<./.
	defb 000h,0b4h,002h,000h,000h,000h,000h,000h,000h,007h,083h,081h,000h,01fh,050h,0a0h	; 9b0e  ..............P.
	defb 01ah,005h,000h,001h,007h,0ffh,0ffh,0ffh,0ffh,0fdh,054h,0aah,072h,070h,016h,001h	; 9b1e  ..........T.rp..
	defb 000h,068h,00eh,03ch,07ch,03eh,07ch,03ch,07dh,0f3h,079h,07ch,0ffh,0e0h,0a0h,058h	; 9b2e  .h.<|>|<}.y|...X
	defb 061h,002h,0ebh,06dh,01fh,0ffh,0ffh,0ffh,0ffh,0f2h,06ah,0aah,0bdh,068h,01ch,002h	; 9b3e  a..m......j..h..
	defb 080h,038h,016h,066h,066h,060h,066h,066h,05bh,00eh,0cch,0c1h,01ch,017h,040h,086h	; 9b4e  .8.ff`ff[.....@.
	defb 0c6h,0c1h,051h,0f9h,07fh,0ffh,0ffh,0ffh,0ffh,0cdh,056h,0aah,09fh,07ch,00ch,001h	; 9b5e  ..Q.......V..|..
	defb 000h,030h,03eh,066h,066h,078h,066h,066h,035h,0e5h,08ch,0f3h,0b1h,0fah,083h,063h	; 9b6e  .0>ffxff5......c
	defb 08bh,0b0h,0f8h,0bdh,000h,000h,000h,000h,000h,000h,06ah,0aah,0abh,05ch,00ch,01ah	; 9b7e  ..........j..\..
	defb 0b0h,030h,07ah,066h,07ch,060h,07ch,07eh,05ch,031h,08ch,0c5h,0b3h,0bfh,00dh,0d1h	; 9b8e  .0zf|`|~\1......
	defb 08fh,0ech,05bh,0d5h,01ah,0aah,0aah,0aah,0aah,0a0h,052h,000h,095h,076h,006h,034h	; 9b9e  ..[.......R..v.4
	defb 05ch,060h,056h,066h,060h,060h,066h,066h,07bh,0e6h,0f8h,0cfh,0b2h,0ech,037h,0f1h	; 9bae  \`Vf``ff{.....7.
	defb 087h,0bbh,036h,0f9h,005h,055h,055h,055h,055h,057h,064h,0aah,042h,06eh,002h,05ah	; 9bbe  ..6..UUUUWd.Bn.Z
	defb 0bah,040h,0fah,03ch,060h,03eh,066h,066h,07ch,00fh,003h,01eh,0c5h,058h,0ddh,0e1h	; 9bce  .@.<`>ff|....X..
	defb 085h,08eh,0cdh,05dh,000h,000h,000h,000h,000h,000h,048h,000h,03ch,095h,001h,02ch	; 9bde  ...]......H.<..,
	defb 074h,080h,0b2h,000h,000h,000h,000h,000h,05fh,0b5h,0feh,0e9h,07ah,0e3h,071h,0a1h	; 9bee  t......._...z.q.
	defb 042h,0e7h,0b2h,0a9h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,069h,055h,041h,03bh,080h,010h	; 9bfe  B.........iUA;..
	defb 008h,005h,041h,000h,000h,000h,000h,000h,0a4h,06fh,055h,054h,095h,04dh,0e7h,042h	; 9c0e  ..A......oUT.M.B
	defb 031h,0d3h,0ech,054h,000h,000h,000h,000h,000h,000h,048h,0a9h,02eh,0cch,0d0h,06bh	; 9c1e  1..T......H....k
	defb 0d6h,00bh,022h,09ah,0f5h,0edh,0deh,0dfh,05ah,0bdh,0eeh,0eah,02ah,037h,0cbh,08ch	; 9c2e  ..".....Z...*7..
	defb 00ch,0e9h,0fbh,00ah,0edh,0ebh,06eh,0a5h,0adh,094h,055h,010h,0e5h,031h,068h,035h	; 9c3e  ......n...U..1h5
	defb 06ch,000h,08ch,025h,00bh,05ah,02bh,0b5h,0a5h,056h,0d5h,095h,050h,0dfh,097h,030h	; 9c4e  l..%.Z+..V..P..0
	defb 003h,03ch,0fch,0a0h,053h,057h,0bdh,00bh,004h,008h,042h,02dh,05ah,0cah,080h,040h	; 9c5e  .<..SW....B-Z..@
	defb 002h,001h,053h,05ah,0b4h,0adh,010h,0c8h,0d0h,0bdh,0eah,0cah,005h,03fh,03ch,0c0h	; 9c6e  ..SZ.........?<.
	defb 000h,0cfh,078h,00dh,024h,0bah,0d0h,001h,0b0h,0d3h,07eh,0d2h,005h,004h,000h,03dh	; 9c7e  ..x.$.....~....=
	defb 0bch,000h,020h,0a0h,04bh,072h,0cbh,00dh,080h,00bh,05dh,024h,0b0h,01eh,0f3h,000h	; 9c8e  .. .Kr....]$....
	defb 000h,033h,0f0h,03ah,0cbh,04dh,000h,000h,0cbh,02ch,000h,000h,000h,000h,000h,02ah	; 9c9e  .3.:.M...,.....*
	defb 0d4h,000h,000h,000h,000h,020h,034h,0d3h,000h,000h,0b2h,0d3h,05ch,00fh,0cch,000h	; 9cae  ..... 4.....\...
	defb 000h,00ch,0d8h,0e0h,030h,000h,000h,000h,004h,000h,0bfh,000h,000h,000h,000h,015h	; 9cbe  ....0...........
	defb 068h,000h,000h,000h,000h,000h,000h,020h,000h,000h,000h,00ch,007h,01bh,030h,000h	; 9cce  h...... ......0.
	defb 000h,003h,07fh,080h,000h,000h,000h,000h,000h,000h,055h,000h,000h,000h,000h,004h	; 9cde  ..........U.....
	defb 0e0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,0feh,0c0h,000h	; 9cee  ................

; ----------------------------------------------------------------------
; DATOS marcador_colores: Sus colores
;   0x9cfe..0x9dbe  (192 bytes)
DATA_marcador_colores:
	defb 0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,081h,081h,081h,041h,041h	; 9cfe  ..............AA
	defb 041h,041h,081h,081h,081h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h	; 9d0e  AA..............
	defb 0a1h,0a1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,081h,081h,081h,091h,091h	; 9d1e  ................
	defb 091h,091h,081h,081h,081h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0a1h,0a1h	; 9d2e  ................
	defb 0a1h,0a1h,0e1h,0f1h,0b1h,0e1h,0f1h,0b1h,0e1h,0f1h,0b1h,0b1h,081h,081h,091h,091h	; 9d3e  ................
	defb 091h,091h,081h,081h,0b1h,0b1h,001h,001h,0b1h,001h,001h,0b1h,001h,001h,0a1h,0a1h	; 9d4e  ................
	defb 0a1h,0a1h,0e1h,0f1h,0b1h,0e1h,0f1h,0b1h,0e1h,0f1h,0f1h,0b1h,0b1h,081h,091h,091h	; 9d5e  ................
	defb 091h,091h,081h,0b1h,0b1h,0b1h,001h,001h,0b1h,001h,001h,0b1h,001h,001h,0a1h,0a1h	; 9d6e  ................
	defb 0a1h,0a1h,0b1h,0b1h,071h,071h,071h,071h,071h,071h,0f1h,071h,0d1h,0b1h,091h,081h	; 9d7e  ....qqqqqq.q....
	defb 081h,091h,0b1h,0f8h,0f8h,0f8h,0f8h,0f8h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0a1h,0a1h	; 9d8e  ................
	defb 0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0e1h,0a1h,0a1h,0a1h,0a1h,091h	; 9d9e  ................
	defb 091h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h	; 9dae  ................

; ----------------------------------------------------------------------
; DATOS vacio_del_final: Sin usar: 0xFF
;   0x9dbe..0xa800  (2626 bytes)
DATA_vacio_del_final:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9dbe  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9dce  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9dde  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9dee  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9dfe  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9e0e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9e1e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9e2e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9e3e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9e4e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9e5e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9e6e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9e7e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9e8e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9e9e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9eae  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9ebe  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9ece  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9ede  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9eee  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9efe  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9f0e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9f1e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9f2e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9f3e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9f4e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9f5e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9f6e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9f7e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9f8e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9f9e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9fae  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9fbe  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9fce  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9fde  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9fee  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9ffe  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a00e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a01e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a02e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a03e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a04e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a05e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a06e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a07e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a08e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a09e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a0ae  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a0be  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a0ce  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a0de  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a0ee  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a0fe  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a10e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a11e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a12e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a13e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a14e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a15e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a16e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a17e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a18e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a19e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a1ae  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a1be  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a1ce  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a1de  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a1ee  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a1fe  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a20e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a21e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a22e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a23e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a24e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a25e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a26e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a27e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a28e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a29e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a2ae  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a2be  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a2ce  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a2de  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a2ee  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a2fe  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a30e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a31e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a32e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a33e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a34e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a35e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a36e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a37e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a38e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a39e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a3ae  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a3be  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a3ce  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a3de  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a3ee  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a3fe  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a40e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a41e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a42e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a43e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a44e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a45e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a46e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a47e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a48e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a49e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a4ae  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a4be  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a4ce  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a4de  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a4ee  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a4fe  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a50e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a51e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a52e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a53e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a54e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a55e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a56e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a57e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a58e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a59e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a5ae  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a5be  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a5ce  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a5de  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a5ee  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a5fe  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a60e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a61e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a62e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a63e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a64e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a65e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a66e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a67e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a68e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a69e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a6ae  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a6be  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a6ce  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a6de  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a6ee  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a6fe  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a70e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a71e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a72e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a73e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a74e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a75e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a76e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a77e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a78e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a79e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a7ae  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a7be  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a7ce  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a7de  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a7ee  ................
	defb 0ffh,0ffh	; a7fe
