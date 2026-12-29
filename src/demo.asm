; ==========================================================================
; SIRWOOD - MSX (Opera Soft) - el cuento del principio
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
l863ah:	equ 0x0863a
l87ech:	equ 0x087ec

; ----------------------------------------------------------------------
; DATOS jp_viejo: Un salto a 0xC000 que no se usa
;   0x0100..0x0103  (3 bytes)
DATA_jp_viejo:
	defb 0c3h,000h,0c0h	; 0100

; ======================================================================
; CODIGO 0x0103..0x0119  (22 bytes)
; ======================================================================


entrada:		; La pantalla, y a empezar
	di			;0103   ; sin interrupciones mientras: variables, pantalla y gancho
	ld sp,09872h		;0104
	call prepara_todo		;0107   ; variables, pantalla y gancho
otra_vez:		; Desde el principio
	ld sp,09872h		;010a
	call empieza		;010d   ; los personajes del poblado y la musica
vuelta:		; Llama una y otra vez a la rutina de cada imagen
	call salta_al_estado		;0110   ; salta a la rutina que diga 0x0119
	jr vuelta		;0113   ; llama una y otra vez a la rutina de cada imagen
salta_al_estado:		; Salta a la rutina que diga 0x0119
	ld hl,(00119h)		;0115   ; la rutina de cada vuelta
	jp (hl)			;0118   ; salta a la rutina de cada vuelta

; ----------------------------------------------------------------------
; DATOS rutina_de_cada_imagen: La rutina de cada imagen
;   0x0119..0x011b  (2 bytes)
DATA_rutina_de_cada_imagen:
	defb 034h,015h	; 0119

; ----------------------------------------------------------------------
; DATOS vacio_011B: Sin usar: 0xFF
;   0x011b..0x0121  (6 bytes)
DATA_vacio_011B:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 011b

; ----------------------------------------------------------------------
; DATOS vacio_del_principio: Sin usar: 0xFF
;   0x0121..0x151b  (5114 bytes)
DATA_vacio_del_principio:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0121  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0131  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0141  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0151  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0161  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0171  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0181  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0191  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 01a1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 01b1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 01c1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 01d1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 01e1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 01f1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0201  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0211  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0221  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0231  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0241  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0251  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0261  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0271  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0281  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0291  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 02a1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 02b1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 02c1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 02d1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 02e1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 02f1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0301  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0311  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0321  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0331  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0341  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0351  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0361  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0371  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0381  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0391  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 03a1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 03b1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 03c1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 03d1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 03e1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 03f1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0401  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0411  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0421  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0431  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0441  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0451  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0461  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0471  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0481  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0491  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 04a1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 04b1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 04c1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 04d1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 04e1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 04f1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0501  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0511  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0521  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0531  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0541  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0551  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0561  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0571  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0581  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0591  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 05a1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 05b1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 05c1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 05d1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 05e1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 05f1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0601  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0611  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0621  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0631  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0641  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0651  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0661  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0671  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0681  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0691  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 06a1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 06b1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 06c1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 06d1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 06e1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 06f1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0701  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0711  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0721  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0731  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0741  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0751  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0761  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0771  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0781  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0791  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 07a1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 07b1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 07c1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 07d1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 07e1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 07f1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0801  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0811  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0821  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0831  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0841  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0851  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0861  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0871  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0881  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0891  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 08a1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 08b1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 08c1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 08d1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 08e1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 08f1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0901  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0911  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0921  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0931  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0941  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0951  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0961  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0971  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0981  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0991  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 09a1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 09b1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 09c1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 09d1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 09e1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 09f1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0a01  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0a11  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0a21  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0a31  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0a41  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0a51  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0a61  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0a71  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0a81  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0a91  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0aa1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0ab1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0ac1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0ad1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0ae1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0af1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0b01  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0b11  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0b21  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0b31  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0b41  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0b51  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0b61  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0b71  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0b81  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0b91  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0ba1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0bb1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0bc1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0bd1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0be1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0bf1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0c01  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0c11  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0c21  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0c31  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0c41  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0c51  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0c61  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0c71  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0c81  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0c91  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0ca1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0cb1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0cc1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0cd1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0ce1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0cf1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0d01  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0d11  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0d21  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0d31  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0d41  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0d51  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0d61  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0d71  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0d81  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0d91  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0da1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0db1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0dc1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0dd1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0de1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0df1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0e01  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0e11  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0e21  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0e31  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0e41  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0e51  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0e61  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0e71  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0e81  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0e91  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0ea1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0eb1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0ec1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0ed1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0ee1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0ef1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0f01  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0f11  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0f21  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0f31  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0f41  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0f51  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0f61  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0f71  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0f81  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0f91  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0fa1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0fb1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0fc1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0fd1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0fe1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0ff1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1001  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1011  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1021  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1031  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1041  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1051  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1061  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1071  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1081  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1091  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 10a1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 10b1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 10c1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 10d1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 10e1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 10f1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1101  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1111  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1121  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1131  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1141  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1151  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1161  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1171  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1181  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1191  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 11a1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 11b1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 11c1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 11d1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 11e1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 11f1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1201  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1211  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1221  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1231  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1241  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1251  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1261  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1271  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1281  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1291  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 12a1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 12b1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 12c1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 12d1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 12e1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 12f1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1301  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1311  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1321  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1331  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1341  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1351  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1361  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1371  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1381  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1391  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 13a1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 13b1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 13c1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 13d1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 13e1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 13f1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1401  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1411  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1421  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1431  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1441  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1451  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1461  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1471  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1481  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1491  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 14a1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 14b1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 14c1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 14d1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 14e1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 14f1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1501  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1511  ..........

; ======================================================================
; CODIGO 0x151b..0x15cb  (176 bytes)
; ======================================================================


empieza:		; Los personajes del poblado y la musica
	call cuantas_filas_hay		;151b   ; el alto, entre ocho
	call el_cuento_al_principio		;151e   ; en su primera escena
	call musica_en_marcha		;1521   ; las tres partituras
	ld hl,095deh		;1524   ; la marca de antes de las fichas
	call limpia_fichas		;1527   ; las fichas desde HL, a cero
	xor a			;152a   ; A a cero, para A cada uno en su sitio
	ld hl,07699h		;152b   ; los que salen al empezar
	ld (07d85h),hl		;152e   ; guarda las fichas que se ponen
	jp pon_la_lista		;1531   ; A cada uno en su sitio
una_imagen:		; El mando, la pausa y todo lo que se mueve
	ld a,(090bdh)		;1534   ; las teclas de ahora
	ld (090beh),a		;1537   ; guarda las teclas de antes
	call lee_mando		;153a   ; teclas y palancas, a la vez
	call mira_pausa		;153d   ; abandonar y parar
	call mueve_y_pinta		;1540   ; todo
	ld e,00ah		;1543
	jr al_mismo_ritmo		;1545   ; diez interrupciones por imagen
al_mismo_ritmo:		; Diez interrupciones por imagen
	ld a,(090cdh)		;1547   ; cuadros que han pasado
	cp e			;154a   ; cuadros que han pasado, contra E
	jr c,al_mismo_ritmo		;154b   ; si: diez interrupciones por imagen
	xor a			;154d   ; A a cero, para cuadros que han pasado
	ld (090cdh),a		;154e   ; guarda cuadros que han pasado
	ret			;1551   ; fin de al_mismo_ritmo
el_cuento_al_principio:		; En su primera escena
	xor a			;1552   ; A a cero, para el arma del heroe
	ld (0976eh),a		;1553   ; guarda el arma del heroe
	ld (0976fh),a		;1556   ; guarda los objetos cogidos
	ld hl,00100h		;1559
	ld (07d65h),hl		;155c   ; guarda X de la ventana
	ld hl,00000h		;155f
	ld (07d67h),hl		;1562   ; guarda Y de la ventana
	ld a,050h		;1565   ; 0x50, para cuadros que se espera entre imagenes
	ld (07d60h),a		;1567   ; guarda cuadros que se espera entre imagenes
	ld a,01eh		;156a   ; 0x1E, para segundos que faltan
	ld (0976bh),a		;156c   ; guarda segundos que faltan
	ret			;156f   ; fin de el_cuento_al_principio
limpia_fichas:		; Las fichas desde HL, a cero
	ld e,l			;1570
	ld d,h			;1571
	inc de			;1572   ; DE al byte siguiente, para la proxima
	push hl			;1573   ; guarda HL: hace falta para otra cosa (la marca de despues de las fichas)
	ld c,e			;1574
	ld b,d			;1575
	ld hl,09728h		;1576   ; la marca de despues de las fichas
	or a			;1579   ; sin acarreo, para restar bien
	sbc hl,bc		;157a   ; la marca de despues de las fichas - BC
	ld c,l			;157c   ; la marca de despues de las fichas, byte bajo, a C
	ld b,h			;157d   ; la marca de despues de las fichas, byte alto, a B
	pop hl			;157e   ; HL otra vez: la marca de antes de las fichas
	ld (hl),000h		;157f
	ldir		;1581   ; copia BC bytes de HL a DE
	ld a,0ffh		;1583   ; 0xFF, para la marca de antes de las fichas
	ld (095deh),a		;1585   ; guarda la marca de antes de las fichas
	ld (09728h),a		;1588   ; guarda la marca de despues de las fichas
	ret			;158b   ; fin de limpia_fichas
mira_pausa:		; Abandonar y parar
	ld a,(090bdh)		;158c   ; las teclas de ahora
	bit 7,a		;158f   ; abandonar?
	jr nz,abandona		;1591   ; si: vuelve al principio
	bit 6,a		;1593   ; parar?
	ret z			;1595   ; sale de mira_pausa si es cero
	call espera_soltar		;1596   ; hasta que se suelte
	call espera_pausa		;1599   ; hasta que se vuelva a pulsar
espera_soltar:		; Hasta que se suelte
	call lee_mando		;159c   ; teclas y palancas, a la vez
	bit 6,a		;159f   ; bit 6 de las teclas?
	jr nz,espera_soltar		;15a1   ; si: hasta que se suelte
	ret			;15a3   ; fin de espera_soltar
espera_pausa:		; Hasta que se vuelva a pulsar
	call lee_mando		;15a4   ; teclas y palancas, a la vez
	bit 6,a		;15a7   ; bit 6 de las teclas?
	jr z,espera_pausa		;15a9   ; no: hasta que se vuelva a pulsar
	ret			;15ab   ; fin de espera_pausa
abandona:		; Vuelve al principio
	xor a			;15ac   ; A a cero, para si nadie toca al heroe
	ld (09769h),a		;15ad   ; guarda si nadie toca al heroe: no lo enciende ninguna rutina
	jp otra_vez		;15b0   ; desde el principio
calla_la_musica:		; Las tres voces, a nada
	ld hl,08a00h		;15b3   ; fin de partitura
	ld de,08a00h		;15b6   ; fin de partitura
	ld bc,08a00h		;15b9
	jp pon_musica		;15bc   ; HL, DE y BC, las tres partituras
musica_en_marcha:		; Las tres partituras
	ld hl,08a2ah		;15bf   ; la musica, canal A
	ld bc,08b89h		;15c2
	ld de,08c47h		;15c5   ; la musica, canal B
	jp pon_musica		;15c8   ; HL, DE y BC, las tres partituras

; ----------------------------------------------------------------------
; DATOS fondo_puntos: El poblado, el rio y la montana: 256 por 192
;   0x15cb..0x2dcb  (6144 bytes)
DATA_fondo_puntos:
	defb 0ffh,0ffh,0ffh,0ffh,001h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 15cb  ................
	defb 0f5h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 15db  ................
	defb 0ffh,0ffh,0ffh,0feh,07ch,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 15eb  ....|...........
	defb 0f5h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 15fb  ................
	defb 0ffh,0ffh,0ffh,0feh,0ceh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 160b  ................
	defb 0eeh,0feh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 161b  ................
	defb 0ffh,0ffh,0ffh,0feh,09ah,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 162b  ................
	defb 0ech,0fdh,0bfh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 163b  ................
	defb 0ffh,0ffh,0ffh,0feh,0aeh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 164b  ................
	defb 0eeh,0fbh,05fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 165b  .._.............
	defb 0ffh,0ffh,0ffh,0feh,096h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 166b  ................
	defb 0ddh,077h,0afh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 167b  .w..............
	defb 0ffh,0ffh,0ffh,0feh,0aeh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 168b  ................
	defb 0deh,06fh,057h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 169b  .oW.............
	defb 0ffh,0ffh,0ffh,0f6h,09eh,0ffh,0ffh,0ffh,0e0h,007h,0ffh,0ffh,0ffh,0ffh,0ffh,076h	; 16ab  ...............v
	defb 0d5h,070h,00fh,0ffh,0ffh,081h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 16bb  .p..............
	defb 0ffh,0ffh,0ffh,0eah,0aeh,087h,0ffh,0ffh,08fh,0f1h,0ffh,0ffh,0ffh,0ffh,0feh,089h	; 16cb  ................
	defb 060h,0fbh,0bfh,0ffh,0ffh,03ch,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 16db  `....<..........
	defb 0ffh,0ffh,0ffh,084h,096h,021h,0ffh,0ffh,030h,07ch,0ffh,0ffh,0ffh,0ffh,0feh,0bdh	; 16eb  .....!..0|......
	defb 06ah,0fbh,05fh,0ffh,0feh,056h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 16fb  j._..V..........
	defb 0ffh,0ffh,0ffh,030h,0ach,0cch,0ffh,0ffh,040h,0feh,0ffh,0ffh,0ffh,0ffh,0ffh,076h	; 170b  ...0....@......v
	defb 064h,0fbh,09fh,0ffh,0feh,08fh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 171b  d...............
	defb 0ffh,0ffh,0feh,0eeh,013h,099h,0ffh,0feh,041h,07eh,07fh,0ffh,0ffh,0ffh,0feh,0fbh	; 172b  ........A~......
	defb 02eh,0fbh,05fh,0ffh,0feh,09fh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 173b  .._.............
	defb 0ffh,0ffh,0ffh,073h,027h,030h,0ffh,0feh,085h,0ffh,07fh,0ffh,0ffh,0ffh,0feh,0fdh	; 174b  ...s'0..........
	defb 02ah,0fbh,09fh,0ffh,0feh,0afh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 175b  *...............
	defb 0ffh,0ffh,0feh,09dh,0ceh,073h,07fh,0feh,082h,0ffh,07fh,0ffh,0ffh,0ffh,0ffh,07ah	; 176b  .....s.........z
	defb 04ch,0fbh,05fh,0ffh,0feh,09fh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 177b  L._.............
	defb 0ffh,0ffh,0feh,0ceh,0dch,0cch,0ffh,0feh,085h,0ffh,07fh,0ffh,0ffh,0ffh,0feh,0bdh	; 178b  ................
	defb 04ah,0f0h,00fh,0ffh,0feh,04eh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 179b  J....N..........
	defb 0ffh,0ffh,0ffh,066h,0e9h,0b8h,0ffh,0feh,083h,0ffh,07fh,0ffh,0ffh,0ffh,0feh,081h	; 17ab  ...f............
	defb 000h,0eah,0b7h,0ffh,0ffh,03ch,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 17bb  .....<..........
	defb 0ffh,0ffh,0ffh,063h,063h,072h,0ffh,0feh,083h,0ffh,07fh,0ffh,0ffh,0ffh,0ffh,0bch	; 17cb  ...ccr..........
	defb 018h,0efh,0f7h,0ffh,0ffh,081h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 17db  ................
	defb 0ffh,0ffh,0ffh,0adh,0b7h,067h,07fh,0feh,085h,0ffh,07fh,0ffh,0ffh,0ffh,0ffh,0bah	; 17eb  .....g..........
	defb 018h,0f7h,0e7h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 17fb  ................
	defb 0ffh,0ffh,0ffh,0b3h,0dah,06dh,07fh,0feh,08bh,0ffh,07fh,0ffh,0ffh,0ffh,0ffh,0bch	; 180b  .....m..........
	defb 034h,0f8h,001h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 181b  4...............
	defb 0ffh,0ffh,0ffh,05dh,05eh,0dch,0ffh,0feh,081h,0ffh,07fh,0ffh,0ffh,0ffh,0ffh,0b6h	; 182b  ...]^...........
	defb 03ch,0fbh,04dh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 183b  <.M.............
	defb 0ffh,0ffh,0feh,0aeh,0adh,0f9h,0ffh,0feh,041h,0feh,07fh,0ffh,0ffh,0ffh,0ffh,0a2h	; 184b  ........A.......
	defb 07ah,0fbh,08dh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 185b  z...............
	defb 0ffh,0ffh,0ffh,05eh,0ddh,0d3h,0ffh,0ffh,042h,0feh,0ffh,0ffh,0ffh,0ffh,0ffh,0a2h	; 186b  ...^....B.......
	defb 07eh,0fbh,04dh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 187b  ~.M.............
	defb 0ffh,0ffh,0ffh,087h,0ffh,081h,0ffh,0ffh,030h,07ch,0ffh,0ffh,0ffh,0ffh,0ffh,0a2h	; 188b  ........0|......
	defb 0abh,07bh,08dh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 189b  .{..............
	defb 0ffh,0ffh,0ffh,051h,06ch,014h,0ffh,0ffh,08fh,0f1h,0ffh,0ffh,0ffh,0ffh,0ffh,088h	; 18ab  ...Ql...........
	defb 000h,07bh,04dh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 18bb  .{M.............
	defb 0ffh,0ffh,0fch,02ah,002h,0a8h,03fh,0ffh,0e0h,007h,0ffh,0ffh,0ffh,0ffh,0ffh,01ch	; 18cb  ...*..?.........
	defb 052h,003h,08dh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 18db  R...............
	defb 0ffh,0ffh,0c3h,015h,055h,042h,0cfh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,01ch	; 18eb  ....UB..........
	defb 07ch,0dbh,049h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 18fb  |.I.............
	defb 0ffh,0ffh,03ch,000h,0aah,005h,033h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,03ah	; 190b  ..<...3........:
	defb 06ah,073h,093h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 191b  js..............
	defb 0ffh,0feh,0c0h,000h,000h,02eh,00ch,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,03ch	; 192b  ...............<
	defb 044h,003h,047h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 193b  D.G.............
	defb 0ffh,0fdh,000h,02ch,00dh,0f8h,003h,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,07ah	; 194b  ...,...?.......z
	defb 042h,0fbh,08fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 195b  B...............
	defb 0ffh,0fah,000h,013h,0bfh,0fch,000h,0dfh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,075h	; 196b  ...............u
	defb 044h,003h,04fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 197b  D.O.............
	defb 0ffh,0f4h,000h,05fh,0ffh,0fdh,000h,02fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,07ah	; 198b  ..._.../.......z
	defb 042h,0ebh,08fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 199b  B...............
	defb 0ffh,0e8h,000h,0ffh,0ffh,0feh,000h,017h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0d5h	; 19ab  ................
	defb 0fch,0f3h,04fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 19bb  ..O.............
	defb 0ffh,0d0h,003h,07fh,0ffh,0ffh,082h,00bh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,000h	; 19cb  ................
	defb 07ah,0ebh,08fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 19db  z...............
	defb 0ffh,0a0h,005h,0ffh,0ffh,0ffh,050h,005h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0efh,014h	; 19eb  ......P.........
	defb 07ch,0d3h,04fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 19fb  |.O.............
	defb 0ffh,040h,017h,0ffh,0ffh,0ffh,080h,002h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0d7h,0b8h	; 1a0b  .@..............
	defb 07ah,0ebh,08fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1a1b  z...............
	defb 0ffh,040h,02fh,0ffh,0ffh,0ffh,0e4h,001h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0d7h,0b4h	; 1a2b  .@/.............
	defb 074h,0f3h,04fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1a3b  t.O.............
	defb 0feh,080h,05fh,0ffh,0ffh,0ffh,0fah,000h,0bfh,0ffh,0ffh,0ffh,0ffh,0ffh,0d7h,0b8h	; 1a4b  .._.............
	defb 06ah,0ebh,08fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1a5b  j...............
	defb 0fdh,000h,07fh,0ffh,0ffh,0ffh,0f4h,000h,0bfh,0ffh,0ffh,0ffh,0ffh,0ffh,0d7h,0b4h	; 1a6b  ................
	defb 054h,0f3h,047h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1a7b  T.G.............
	defb 0fdh,000h,0bfh,0ffh,0ffh,0ffh,0feh,000h,05fh,0ffh,0ffh,0c7h,0ffh,0ffh,0bbh,0a8h	; 1a8b  ........_.......
	defb 000h,01bh,0b3h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1a9b  ................
	defb 0fah,000h,07fh,0ffh,0ffh,0ffh,0fdh,000h,02fh,0ffh,0ffh,081h,0ffh,0ffh,0b1h,097h	; 1aab  ......../.......
	defb 0bdh,0e3h,04dh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1abb  ..M.............
	defb 0fah,001h,05fh,0ffh,0ffh,0ffh,0ffh,092h,02fh,0ffh,0ffh,008h,0ffh,0ffh,0b9h,020h	; 1acb  .._...../...... 
	defb 000h,00bh,082h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1adb  ................
	defb 0f4h,002h,0ffh,0ffh,0ffh,0ffh,0ffh,040h,017h,0ffh,0ffh,014h,0ffh,0ffh,074h,013h	; 1aeb  .......@......t.
	defb 018h,0d3h,042h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1afb  ..B.............
	defb 0ech,003h,0ffh,0ffh,0ffh,0ffh,0ffh,090h,00bh,0ffh,0ffh,02ch,0ffh,0ffh,078h,023h	; 1b0b  ...........,..x#
	defb 0ffh,0cbh,082h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1b1b  ................
	defb 0e8h,001h,07fh,0ffh,0ffh,0ffh,0ffh,000h,00bh,0ffh,0ffh,01eh,0ffh,0ffh,074h,010h	; 1b2b  ..............t.
	defb 000h,030h,03ch,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1b3b  .0<.............
	defb 0d8h,007h,0ffh,0ffh,0ffh,0ffh,0ffh,091h,005h,0ffh,0ffh,03eh,0ffh,0feh,0eah,023h	; 1b4b  ...........>...#
	defb 033h,003h,0fah,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1b5b  3...............
	defb 0b0h,00ah,0ffh,0ffh,0ffh,0ffh,0ffh,0e8h,002h,0ffh,0ffh,01eh,0ffh,0feh,0d4h,013h	; 1b6b  ................
	defb 0feh,09fh,0fch,0e7h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1b7b  ................
	defb 0a0h,023h,0ffh,0ffh,0ffh,0ffh,0ffh,0f1h,002h,0ffh,0ffh,036h,0ffh,0f0h,0f2h,003h	; 1b8b  .#.........6....
	defb 0f5h,03fh,0fah,0c3h,0ffh,0ffh,0f0h,01fh,0ffh,0fdh,0e7h,07fh,0c7h,0ffh,0ffh,0ffh	; 1b9b  .?..............
	defb 060h,015h,0ffh,0ffh,0ffh,0ffh,0ffh,0f8h,002h,0ffh,0feh,05eh,061h,080h,0aah,001h	; 1bab  `..........^a...
	defb 0eah,07fh,0fch,081h,0ffh,0ffh,0c0h,003h,0ffh,098h,0c2h,031h,081h,0ffh,0ffh,0ffh	; 1bbb  ...........1....
	defb 040h,02bh,0ffh,0ffh,0ffh,0ffh,0ffh,0f0h,001h,07fh,0feh,03bh,00ch,038h,054h,010h	; 1bcb  @+.........;.8T.
	defb 0d4h,0ffh,0fah,018h,0ffh,0ffh,00dh,0e0h,0feh,042h,008h,084h,038h,0ffh,0ffh,0ffh	; 1bdb  .........B..8...
	defb 0c0h,007h,0ffh,0ffh,0ffh,0ffh,0ffh,0fah,000h,0bfh,0feh,07fh,09eh,0c6h,07ch,038h	; 1beb  ..............|8
	defb 0a9h,0ffh,0fch,02ch,0ffh,0ffh,033h,0f8h,0feh,089h,010h,0a8h,03ch,0ffh,0ffh,0ffh	; 1bfb  ...,..3.....<...
	defb 080h,0abh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,000h,09fh,0feh,03fh,0e1h,09eh,07ch,074h	; 1c0b  ...........?..|t
	defb 053h,0ffh,0b2h,05eh,07fh,0feh,065h,0dch,07eh,0a8h,0a5h,059h,01eh,07fh,0ffh,0ffh	; 1c1b  S..^..e.~..Y....
	defb 000h,001h,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,000h,05fh,0feh,077h,0fbh,03fh,054h,0f8h	; 1c2b  ........._.w.?T.
	defb 007h,0feh,0b8h,026h,07fh,0fch,0cbh,0fch,07eh,0a8h,04bh,053h,00eh,07fh,0ffh,0ffh	; 1c3b  ...&....~.KS....
	defb 000h,04bh,0ffh,0ffh,0ffh,0ffh,0ffh,0f9h,000h,02fh,0fch,0abh,0fah,07eh,0aah,0f6h	; 1c4b  .K......./...~..
	defb 00fh,0fdh,09ah,00eh,07fh,0fch,085h,0f6h,03eh,0b4h,055h,056h,017h,03fh,0ffh,0ffh	; 1c5b  ........>.UV.?..
	defb 000h,027h,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,000h,02fh,0fch,077h,0f5h,0fdh,0feh,0aah	; 1c6b  .'......./.w....
	defb 01fh,0feh,01ch,006h,07fh,0f8h,003h,0fbh,03eh,05ah,0a9h,056h,00fh,03fh,0ffh,0fch	; 1c7b  ........>Z.V.?..
	defb 000h,00bh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,000h,02fh,084h,0bfh,0cah,0fah,07ch,000h	; 1c8b  ........./....|.
	defb 03dh,0fdh,00ch,00eh,07fh,0f0h,040h,0fdh,01fh,025h,052h,004h,017h,038h,03fh,0e0h	; 1c9b  =.....@..%R..8?.
	defb 000h,017h,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,000h,02fh,000h,07fh,037h,0f4h,054h,0feh	; 1cab  ........./..7.T.
	defb 03dh,0feh,00ch,017h,03fh,0c0h,0e0h,0bfh,00eh,015h,044h,028h,08bh,020h,003h,080h	; 1cbb  =...?.....D(. ..
	defb 000h,00bh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,040h,010h,078h,0bch,0cfh,0a1h,028h,0b4h	; 1ccb  ........@.x...(.
	defb 03dh,0fdh,006h,00bh,080h,007h,038h,00fh,000h,000h,000h,000h,007h,082h,0e0h,01fh	; 1cdb  =.....8.........
	defb 000h,021h,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0a0h,010h,0bch,073h,0dfh,050h,074h,0b6h	; 1ceb  .!.........s.Pt.
	defb 038h,0fah,004h,017h,0e0h,03eh,01ch,014h,000h,000h,000h,000h,007h,0c5h,0fch,075h	; 1cfb  8....>.........u
	defb 000h,00bh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,080h,010h,07eh,08eh,07eh,000h,078h,0b4h	; 1d0b  ..........~.~.x.
	defb 03ch,07ch,003h,03bh,0fah,0f9h,07fh,007h,000h,000h,000h,000h,00bh,0a7h,0ffh,0eeh	; 1d1b  <|.;............
	defb 000h,085h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0d0h,008h,02fh,031h,0f4h,040h,070h,0b6h	; 1d2b  ........../1.@p.
	defb 030h,0b8h,002h,066h,0afh,0e2h,0fbh,0c0h,000h,000h,000h,000h,003h,079h,0bfh,085h	; 1d3b  0..f.........y..
	defb 000h,009h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e4h,008h,04fh,0c7h,0c2h,000h,078h,0b4h	; 1d4b  ..........O...x.
	defb 038h,074h,001h,047h,095h,08ch,0fch,060h,000h,000h,000h,000h,005h,06eh,01fh,003h	; 1d5b  8t.G...`.....n..
	defb 000h,022h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0c0h,008h,097h,0f3h,020h,000h,050h,0f2h	; 1d6b  .".......... .P.
	defb 020h,038h,000h,003h,04fh,030h,032h,038h,000h,000h,000h,000h,000h,001h,008h,000h	; 1d7b   8..O028........
	defb 001h,011h,0bfh,0ffh,0ffh,0ffh,0ffh,0ffh,0e8h,008h,003h,0fch,000h,000h,060h,0e0h	; 1d8b  ..............`.
	defb 030h,010h,000h,002h,004h,000h,008h,006h,000h,000h,000h,000h,000h,000h,000h,000h	; 1d9b  0...............
	defb 002h,002h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0f0h,004h,000h,032h,000h,000h,040h,0c0h	; 1dab  ...........2..@.
	defb 020h,008h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1dbb   ...............
	defb 000h,040h,0dfh,0ffh,0ffh,0ffh,0ffh,0ffh,0ech,004h,000h,000h,000h,000h,000h,000h	; 1dcb  .@..............
	defb 000h,000h,000h,002h,000h,008h,000h,020h,000h,000h,000h,000h,020h,080h,081h,008h	; 1ddb  ....... .... ...
	defb 000h,008h,0bfh,0ffh,0ffh,0ffh,0ffh,0ffh,0f2h,004h,000h,000h,000h,000h,000h,000h	; 1deb  ................
	defb 000h,000h,000h,002h,000h,008h,008h,020h,000h,000h,000h,000h,020h,080h,081h,018h	; 1dfb  ....... .... ...
	defb 001h,000h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0f8h,002h,000h,000h,000h,000h,000h,000h	; 1e0b  ................
	defb 020h,000h,000h,003h,004h,008h,088h,030h,000h,000h,000h,000h,021h,0c1h,0e3h,08ch	; 1e1b   ......0....!...
	defb 000h,012h,09fh,0ffh,0ffh,0ffh,0ffh,0ffh,0f6h,002h,001h,000h,000h,000h,040h,000h	; 1e2b  ..............@.
	defb 020h,000h,002h,006h,004h,00ch,088h,030h,000h,000h,000h,000h,053h,0a1h,0c3h,09ch	; 1e3b   ......0....S...
	defb 049h,021h,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,002h,001h,000h,000h,020h,040h,004h	; 1e4b  I!?.......... @.
	defb 030h,008h,002h,007h,086h,01ch,08ch,071h,000h,000h,000h,000h,07bh,0e2h,0e5h,0deh	; 1e5b  0......q....{...
	defb 000h,092h,017h,0ffh,0ffh,0ffh,0ffh,0ffh,0f8h,002h,001h,000h,020h,020h,0e0h,004h	; 1e6b  ............  ..
	defb 0b0h,008h,082h,00eh,08eh,09dh,0ceh,0f9h,000h,000h,000h,000h,073h,0e7h,0f3h,0bch	; 1e7b  ............s...
	defb 011h,040h,08fh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,006h,001h,080h,020h,020h,0d4h,08ch	; 1e8b  .@..........  ..
	defb 068h,018h,083h,00fh,04eh,09eh,0cch,0bdh,000h,000h,000h,000h,0bfh,0d3h,0ebh,0deh	; 1e9b  h...N...........
	defb 000h,088h,04bh,0ffh,0ffh,0ffh,0ffh,0ffh,0f0h,002h,013h,040h,030h,031h,0e4h,09eh	; 1eab  ..K........@01..
	defb 074h,008h,083h,016h,09eh,0bdh,0f6h,07dh,000h,000h,000h,000h,0f3h,0f1h,0f7h,03dh	; 1ebb  t......}.......=
	defb 000h,040h,007h,0ffh,0ffh,0ffh,0ffh,0ffh,0e8h,000h,017h,080h,030h,078h,0eeh,0ach	; 1ecb  .@..........0x..
	defb 0fah,018h,0c6h,08fh,0beh,0c9h,0ech,0fdh,000h,000h,000h,000h,07ah,0d3h,0b6h,09fh	; 1edb  ............z...
	defb 048h,004h,022h,0ffh,0ffh,07fh,0ffh,0feh,0e0h,000h,015h,0c0h,070h,071h,05eh,05fh	; 1eeb  H.".........pq^_
	defb 0f4h,03ch,0c7h,05fh,07eh,0e3h,0f6h,07bh,000h,000h,000h,000h,0fch,063h,0f3h,033h	; 1efb  .<._~..{.....c.3
	defb 081h,008h,00dh,0ffh,0feh,03fh,0ffh,0ech,040h,020h,03ah,0f1h,078h,0f9h,03dh,0cch	; 1f0b  .....?..@ :.x.=.
	defb 0fah,05dh,0efh,08fh,0bdh,0c3h,0fbh,077h,000h,000h,000h,000h,0b8h,085h,0bfh,0aeh	; 1f1b  .].....w........
	defb 002h,024h,080h,0ffh,0feh,03fh,0ffh,0c4h,000h,000h,03ah,0e0h,0f8h,0fdh,08bh,0a5h	; 1f2b  .$...?....:.....
	defb 0f4h,03bh,0dfh,077h,01bh,0f7h,0f6h,0a7h,000h,000h,000h,000h,078h,041h,0f3h,084h	; 1f3b  .;.w........xA..
	defb 001h,000h,045h,08eh,0deh,03bh,0fdh,0c4h,000h,020h,073h,060h,0fdh,07bh,0d3h,0d2h	; 1f4b  ..E..;... s`.{..
	defb 0fbh,03bh,0efh,0afh,0bbh,0ebh,0eeh,06fh,000h,000h,000h,000h,010h,0c2h,0c5h,04ch	; 1f5b  .;.....o.......L
	defb 000h,000h,000h,084h,0ceh,031h,0dch,080h,000h,050h,0f7h,089h,0b0h,075h,08fh,0ach	; 1f6b  .....1...P...u..
	defb 034h,06dh,0e7h,0dfh,077h,0f7h,0f5h,035h,000h,000h,000h,000h,030h,080h,000h,008h	; 1f7b  4m..w..5....0...
	defb 000h,000h,000h,000h,084h,011h,086h,000h,000h,000h,0f7h,0cbh,0e8h,003h,0c7h,0d0h	; 1f8b  ................
	defb 00eh,0b3h,0f7h,056h,0f5h,0bbh,0d0h,003h,000h,000h,000h,000h,020h,0c0h,000h,000h	; 1f9b  ...V........ ...
	defb 000h,000h,000h,000h,000h,001h,000h,000h,000h,010h,0efh,09dh,084h,005h,0efh,0c0h	; 1fab  ................
	defb 000h,001h,0eah,08ch,059h,051h,060h,000h,000h,000h,000h,000h,010h,000h,000h,000h	; 1fbb  ....YQ`.........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,062h,0dfh,0ddh,000h,000h,0c5h,00ah	; 1fcb  .........b......
	defb 0e0h,008h,001h,001h,000h,000h,080h,000h,000h,000h,000h,000h,000h,06fh,0bbh,0ffh	; 1fdb  .............o..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,005h,0f2h,0efh,0ech,00bh,080h,0f2h,024h	; 1feb  ...............$
	defb 0f8h,000h,042h,003h,000h,020h,041h,0e0h,000h,000h,000h,000h,003h,0d6h,077h,0dfh	; 1ffb  ..B.. A.......w.
	defb 000h,00eh,000h,000h,000h,000h,000h,000h,06bh,0eah,05fh,0deh,011h,0e0h,040h,053h	; 200b  ........k._...@S
	defb 0fch,008h,041h,00ah,008h,040h,086h,078h,000h,000h,000h,000h,00fh,0ffh,0ffh,0ffh	; 201b  ..A..@.x........
	defb 000h,017h,044h,000h,000h,000h,000h,042h,0bfh,0f2h,0bfh,0dch,041h,0f8h,000h,081h	; 202b  ..D....B....A...
	defb 0ffh,007h,000h,035h,004h,020h,048h,0bch,000h,000h,000h,000h,03fh,0feh,0ffh,0ffh	; 203b  ...5. H.....?...
	defb 000h,03fh,0b0h,040h,000h,001h,004h,0d7h,0ffh,0fah,01fh,0ech,083h,0fch,000h,093h	; 204b  .?.@............
	defb 0feh,03fh,0c0h,0aeh,00ch,040h,091h,07eh,000h,000h,000h,000h,07eh,0ffh,0feh,0ffh	; 205b  .?...@.~....~...
	defb 000h,05fh,0fah,0cch,00ch,0c8h,0cfh,07fh,0ffh,0f2h,02fh,0f0h,007h,0feh,000h,041h	; 206b  ._......../....A
	defb 0fch,0cfh,0f0h,01fh,0c8h,020h,010h,0bch,000h,000h,000h,000h,0bfh,0ffh,0ffh,0feh	; 207b  ..... ..........
	defb 000h,0ffh,0ffh,0ffh,073h,0b7h,077h,0ffh,0ffh,0fah,003h,020h,003h,0efh,000h,023h	; 208b  ....s.w.... ...#
	defb 0a3h,017h,068h,00fh,0f4h,000h,022h,072h,000h,000h,000h,000h,07fh,0ffh,07fh,0ffh	; 209b  ..h..."r........
	defb 001h,0ffh,0ffh,0ffh,080h,000h,0bfh,0ffh,0ffh,0fah,004h,080h,006h,0c4h,000h,011h	; 20ab  ................
	defb 001h,028h,0d0h,003h,0f9h,000h,000h,001h,000h,000h,000h,000h,0bfh,0ffh,0ffh,0feh	; 20bb  .(..............
	defb 003h,0ffh,0ffh,0feh,000h,000h,00fh,0ffh,0ffh,0f2h,013h,000h,000h,030h,000h,00ch	; 20cb  .............0..
	defb 0fch,046h,020h,000h,0feh,0d1h,008h,026h,000h,000h,000h,000h,07fh,0efh,0ffh,0f9h	; 20db  .F ....&........
	defb 003h,0ffh,0ffh,0f8h,000h,000h,003h,0ffh,0ffh,0fah,013h,000h,080h,0c8h,015h,027h	; 20eb  ...............'
	defb 0cch,0f9h,0c0h,000h,03bh,0fah,000h,0e6h,000h,000h,000h,000h,0afh,0ffh,0ffh,0d4h	; 20fb  ....;...........
	defb 007h,0ffh,0ffh,0f0h,010h,002h,001h,0ffh,0ffh,0fah,012h,000h,06dh,0cch,06ah,0d3h	; 210b  ............m.j.
	defb 0c8h,0d9h,0a0h,000h,00fh,0fch,009h,026h,000h,000h,000h,000h,05fh,0ffh,0f7h,043h	; 211b  .......&...._..C
	defb 007h,0ffh,0ffh,0e0h,058h,006h,000h,0ffh,0ffh,0f2h,0e9h,0d0h,0bfh,0fch,0ffh,028h	; 212b  ....X..........(
	defb 000h,0cfh,040h,000h,007h,07ch,005h,03eh,000h,000h,000h,000h,0abh,0ffh,0eah,03fh	; 213b  ..@..|.>.......?
	defb 007h,0ffh,0ffh,0c0h,078h,006h,000h,0ffh,0ffh,0fah,05fh,080h,05ch,0f8h,05eh,0d5h	; 214b  ....x....._.\.^.
	defb 050h,04fh,0a0h,000h,003h,0dch,00bh,03ch,000h,000h,000h,000h,055h,0ddh,0b0h,0feh	; 215b  PO.....<....U...
	defb 00fh,0ffh,0ffh,0c0h,0e8h,00eh,000h,07fh,0ffh,0fah,03fh,0c8h,03ch,0f0h,0ffh,0ffh	; 216b  ..........?.<...
	defb 0b8h,00fh,040h,000h,000h,0eeh,005h,038h,000h,000h,000h,000h,02ah,0bah,0c3h,0ffh	; 217b  ..@....8....*...
	defb 00fh,0ffh,0ffh,080h,0ech,00dh,000h,07fh,0ffh,0f2h,00fh,070h,00ch,0c0h,0e3h,06ah	; 218b  ...........p...j
	defb 0dah,006h,000h,0c0h,000h,03fh,000h,000h,000h,000h,000h,000h,001h,06ch,08eh,0d7h	; 219b  .....?.......l..
	defb 01fh,0ffh,0ffh,080h,0ech,00dh,000h,07fh,0ffh,0fah,003h,0ech,000h,000h,000h,087h	; 21ab  ................
	defb 00ch,000h,000h,0b0h,000h,00fh,000h,000h,000h,000h,000h,000h,000h,000h,001h,02ah	; 21bb  ...............*
	defb 01fh,0ffh,0ffh,009h,0ech,00dh,080h,07fh,0ffh,0f2h,000h,0feh,000h,043h,060h,030h	; 21cb  .............C`0
	defb 002h,0c0h,001h,068h,000h,000h,0d4h,000h,0abh,0ffh,0ffh,084h,000h,000h,000h,00ch	; 21db  ...h............
	defb 01fh,0ffh,0ffh,009h,0ech,00dh,0c8h,07fh,0ffh,0fah,000h,03fh,0d0h,04dh,096h,008h	; 21eb  ...........?.M..
	defb 072h,000h,046h,0f4h,000h,000h,07ah,0a2h,057h,0ffh,0ffh,0a8h,000h,000h,000h,09ah	; 21fb  r.F...z.W.......
	defb 01fh,0ffh,0ffh,01dh,0ech,00dh,0e8h,07fh,0ffh,0f2h,000h,00fh,07ah,086h,0adh,08ch	; 220b  ............z...
	defb 0c1h,00ah,0afh,05ch,000h,000h,00dh,0f4h,08fh,0ffh,0ffh,0c4h,000h,000h,000h,053h	; 221b  ...\...........S
	defb 03fh,0ffh,0ffh,01dh,0ech,00dh,0e4h,07fh,0ffh,0eah,000h,000h,01ch,0b3h,05bh,035h	; 222b  ?.............[5
	defb 091h,037h,07ah,0bdh,0ceh,000h,003h,0feh,057h,0ffh,0ffh,0a8h,000h,000h,012h,061h	; 223b  .7z.....W......a
	defb 03fh,0ffh,0ffh,01dh,0ech,00dh,0ech,07fh,0ffh,0f2h,000h,000h,008h,091h,056h,065h	; 224b  ?.............Ve
	defb 00bh,07bh,0ddh,056h,073h,080h,003h,05ah,02bh,0ffh,0ffh,090h,03ah,001h,09bh,035h	; 225b  .{.Vs..Z+...:..5
	defb 03fh,0ffh,0ffh,03dh,0ech,005h,0eah,07fh,0ffh,0e2h,000h,000h,000h,019h,012h,0d9h	; 226b  ?..=............
	defb 04ah,0edh,0ffh,0edh,01ch,0e0h,000h,06eh,057h,0ffh,0ffh,028h,00dh,00ch,0c9h,094h	; 227b  J......nW..(....
	defb 03fh,0ffh,0ffh,03dh,0ech,005h,0eeh,07fh,0ffh,0f2h,000h,000h,000h,048h,000h,084h	; 228b  ?..=.........H..
	defb 028h,03fh,0b6h,0beh,007h,038h,000h,03eh,08bh,0cfh,0ffh,050h,056h,030h,068h,088h	; 229b  (?...8.>...PV0h.
	defb 01fh,0ffh,0ffh,03dh,0ech,005h,0edh,07fh,0ffh,0e2h,000h,000h,000h,046h,000h,002h	; 22ab  ...=.........F..
	defb 024h,007h,079h,048h,001h,0ceh,000h,01ch,055h,0ffh,0feh,0b8h,023h,023h,0b4h,000h	; 22bb  $.yH....U...##..
	defb 03fh,0ffh,0ffh,03dh,0ech,005h,0eeh,07fh,0ffh,0d2h,0c1h,000h,0c0h,028h,000h,000h	; 22cb  ?..=.........(..
	defb 000h,088h,084h,003h,0b0h,073h,080h,003h,0a2h,07fh,0ebh,07ch,000h,066h,045h,000h	; 22db  .....s.....|.fE.
	defb 01fh,0ffh,0ffh,03dh,0ech,005h,0edh,07fh,0ffh,0e2h,062h,025h,01bh,018h,000h,000h	; 22eb  ...=......b%....
	defb 000h,053h,008h,084h,098h,01ch,0e0h,01fh,015h,0abh,0dfh,0feh,000h,044h,009h,000h	; 22fb  .S...........D..
	defb 01fh,0ffh,0ffh,03dh,0ech,001h,0eeh,07fh,0ffh,0a2h,036h,043h,02dh,090h,000h,000h	; 230b  ...=......6C-...
	defb 000h,036h,0dah,046h,04bh,007h,038h,07eh,0cbh,05fh,0ffh,0feh,000h,030h,02bh,00fh	; 231b  .6.FK.8~._...0+.
	defb 00fh,0ffh,0ffh,03dh,0ech,001h,0d5h,07fh,0ffh,0d2h,014h,0d9h,064h,0c0h,000h,000h	; 232b  ...=........d...
	defb 000h,024h,069h,022h,044h,001h,0c0h,0fch,046h,0aah,0eah,0ffh,000h,01ch,072h,031h	; 233b  .$i"D...F.....r1
	defb 00fh,0ffh,0ffh,03dh,0e8h,000h,0ceh,07fh,0ffh,0c2h,054h,084h,0c6h,040h,01fh,0ffh	; 234b  ...=......T..@..
	defb 000h,0a8h,035h,0b3h,010h,000h,073h,0fah,0b0h,055h,055h,07fh,000h,02eh,0dah,04bh	; 235b  ..5...s..UU....K
	defb 00fh,0ffh,0ffh,03dh,0e0h,000h,055h,07fh,0ffh,0a2h,082h,0c2h,092h,000h,07fh,0ffh	; 236b  ...=..U.........
	defb 0c0h,0c4h,000h,095h,020h,000h,007h,0f5h,000h,008h,002h,0bfh,080h,012h,08ah,097h	; 237b  .... ...........
	defb 007h,0ffh,0ffh,03dh,0e0h,000h,04eh,07fh,0ffh,0c0h,0c0h,040h,0a0h,000h,0f0h,00fh	; 238b  ...=..N....@....
	defb 0e0h,066h,068h,08dh,023h,000h,00fh,0e8h,000h,000h,000h,057h,0c0h,034h,088h,08bh	; 239b  .fh.#......W.4..
	defb 007h,0ffh,0ffh,03dh,0e0h,000h,015h,07fh,0feh,080h,0e0h,004h,060h,000h,0e0h,007h	; 23ab  ...=........`...
	defb 0e0h,022h,084h,00ch,012h,000h,008h,0e0h,000h,000h,000h,02fh,0c0h,060h,000h,065h	; 23bb  ."........./.`.e
	defb 007h,0ffh,0ffh,03dh,0e0h,000h,01eh,07fh,0ffh,001h,0c0h,00ah,040h,000h,0f0h,00fh	; 23cb  ...=........@...
	defb 0c0h,000h,000h,008h,00ah,005h,00ch,000h,008h,04dh,080h,013h,0e0h,0c3h,000h,01fh	; 23db  .........M......
	defb 003h,0ffh,0ffh,03dh,0e0h,000h,00dh,07fh,0fah,004h,080h,063h,046h,000h,07fh,0feh	; 23eb  ...=.......cF...
	defb 000h,000h,000h,018h,00ch,003h,018h,000h,008h,030h,0d8h,005h,0e0h,036h,000h,000h	; 23fb  .........0...6..
	defb 001h,0ffh,0ffh,03dh,0e0h,000h,00eh,07fh,0fch,00dh,000h,091h,0ach,000h,01fh,0f1h	; 240b  ...=............
	defb 0c0h,000h,000h,010h,004h,002h,030h,046h,030h,040h,0b0h,000h,0a0h,064h,000h,000h	; 241b  ......0F0@...d..
	defb 000h,0ffh,0ffh,03dh,0e0h,000h,005h,07fh,0e8h,006h,0b0h,009h,068h,000h,0e0h,00eh	; 242b  ...=........h...
	defb 0a0h,000h,000h,010h,000h,000h,000h,0e3h,008h,08ch,060h,000h,0c0h,0cch,000h,000h	; 243b  ..........`.....
	defb 000h,07fh,0ffh,03dh,0e0h,000h,002h,07fh,0f0h,012h,0e0h,02ah,040h,001h,0c5h,07fh	; 244b  ...=.......*@...
	defb 050h,000h,000h,000h,000h,000h,00ch,031h,084h,01ah,040h,000h,000h,086h,000h,000h	; 245b  P......1..@.....
	defb 000h,03fh,0ffh,03dh,0c0h,000h,000h,07fh,040h,012h,080h,001h,040h,003h,08bh,0ffh	; 246b  .?.=....@...@...
	defb 030h,000h,000h,000h,000h,000h,018h,010h,0c3h,013h,00ch,000h,000h,026h,000h,000h	; 247b  0............&..
	defb 000h,007h,0fbh,03ch,080h,000h,000h,05dh,080h,089h,030h,00dh,080h,003h,017h,0ffh	; 248b  ...<...]..0.....
	defb 008h,000h,000h,000h,000h,000h,010h,000h,046h,001h,0b0h,000h,000h,053h,000h,000h	; 249b  ........F....S..
	defb 000h,000h,015h,03ch,000h,000h,000h,02ah,000h,0a4h,0c0h,004h,080h,002h,02fh,0ffh	; 24ab  ...<...*....../.
	defb 09ch,000h,000h,000h,000h,000h,000h,000h,00ch,010h,003h,000h,000h,0c9h,000h,000h	; 24bb  ................
	defb 040h,000h,000h,03ch,000h,000h,000h,000h,031h,025h,000h,000h,000h,004h,017h,0ffh	; 24cb  @..<....1%......
	defb 084h,000h,000h,000h,000h,000h,000h,000h,000h,008h,000h,081h,099h,080h,000h,000h	; 24db  ................
	defb 028h,000h,000h,03ch,000h,000h,000h,048h,04ch,088h,000h,000h,000h,004h,03fh,0ffh	; 24eb  (..<...HL.....?.
	defb 0c8h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,083h,00dh,000h,000h,001h	; 24fb  ................
	defb 0c4h,000h,004h,03ch,000h,000h,000h,0deh,080h,0cch,000h,000h,000h,006h,05fh,0ffh	; 250b  ...<.........._.
	defb 0ech,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,012h,033h,000h,000h,000h	; 251b  ............3...
	defb 064h,000h,020h,038h,000h,000h,000h,09ah,023h,080h,000h,000h,000h,003h,01fh,0ffh	; 252b  d. 8....#.......
	defb 0f8h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,038h,0cch,000h,000h,005h	; 253b  ...........8....
	defb 034h,040h,009h,038h,000h,000h,000h,088h,014h,0d0h,000h,000h,000h,001h,08fh,0ffh	; 254b  4@.8............
	defb 0f0h,000h,000h,000h,040h,000h,000h,000h,000h,000h,000h,004h,010h,000h,000h,003h	; 255b  ....@...........
	defb 050h,0cah,053h,030h,000h,000h,000h,0d1h,0b1h,000h,000h,000h,000h,000h,0ffh,0ffh	; 256b  P.S0............
	defb 0c0h,000h,000h,008h,080h,000h,000h,000h,000h,000h,000h,070h,02ch,000h,000h,02ah	; 257b  ...........p,..*
	defb 001h,09bh,036h,000h,000h,000h,001h,06bh,000h,000h,000h,000h,000h,000h,01fh,0feh	; 258b  ..6....k........
	defb 000h,000h,000h,01ch,0a0h,000h,000h,000h,000h,000h,000h,008h,044h,000h,000h,019h	; 259b  ............D...
	defb 00bh,031h,020h,000h,000h,000h,000h,04ah,000h,000h,000h,000h,000h,000h,000h,000h	; 25ab  .1 ....J........
	defb 000h,000h,000h,0c6h,08ch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,013h	; 25bb  ................
	defb 002h,020h,01fh,0e0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 25cb  . ..............
	defb 000h,000h,000h,023h,018h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 25db  ...#............
	defb 000h,020h,060h,0bch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 25eb  . `.............
	defb 000h,000h,000h,091h,050h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,03fh	; 25fb  ....P..........?
	defb 000h,008h,085h,07eh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 260b  ...~............
	defb 000h,000h,000h,014h,090h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0c5h	; 261b  ................
	defb 000h,005h,003h,0ffh,042h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 262b  ....B...........
	defb 000h,000h,000h,002h,084h,000h,000h,000h,000h,00eh,020h,000h,000h,000h,001h,00ah	; 263b  .......... .....
	defb 000h,005h,049h,0ffh,024h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 264b  ..I.$...........
	defb 000h,000h,000h,049h,0a8h,000h,000h,000h,004h,037h,040h,000h,000h,000h,006h,014h	; 265b  ...I.....7@.....
	defb 000h,001h,015h,0feh,044h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 266b  ....D...........
	defb 000h,000h,000h,021h,000h,000h,000h,000h,003h,05fh,06ah,000h,000h,000h,018h,0a2h	; 267b  ...!....._j.....
	defb 000h,010h,08ah,0bch,090h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 268b  ................
	defb 000h,000h,000h,0b0h,050h,000h,000h,000h,001h,07fh,04dh,000h,000h,000h,030h,055h	; 269b  ....P.....M...0U
	defb 000h,002h,07fh,0f0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 26ab  ................
	defb 000h,000h,000h,014h,080h,000h,000h,000h,004h,03eh,0b0h,000h,000h,000h,01fh,0ffh	; 26bb  .........>......
	defb 000h,000h,040h,005h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 26cb  ..@.............
	defb 000h,000h,000h,002h,080h,000h,000h,000h,011h,0c1h,0d0h,000h,000h,000h,000h,000h	; 26db  ................
	defb 000h,000h,024h,092h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 26eb  ..$.............
	defb 000h,000h,000h,001h,080h,000h,000h,000h,003h,06ch,08dh,000h,000h,001h,0ffh,0ffh	; 26fb  .........l......
	defb 000h,000h,002h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 270b  ................
	defb 000h,000h,000h,001h,000h,000h,000h,000h,000h,019h,022h,000h,000h,006h,017h,075h	; 271b  .........."....u
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,038h,002h,000h,000h,000h,000h	; 272b  ..........8.....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,030h,000h,000h,000h,008h,0aeh,03ah	; 273b  .........0.....:
	defb 000h,01eh,000h,000h,000h,000h,000h,000h,000h,000h,04ch,009h,020h,000h,000h,000h	; 274b  ..........L. ...
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,044h,020h,000h,000h,031h,055h,07fh	; 275b  .........D ..1U.
	defb 000h,033h,000h,000h,000h,000h,000h,000h,000h,000h,004h,0b1h,040h,000h,000h,000h	; 276b  .3..........@...
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,008h,040h,000h,000h,042h,08ah,0aah	; 277b  ..........@..B..
	defb 000h,03fh,000h,000h,000h,000h,000h,000h,000h,003h,084h,060h,0e0h,000h,000h,000h	; 278b  .?.........`....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0e1h,055h,055h	; 279b  ..............UU
	defb 000h,01eh,000h,000h,000h,000h,000h,000h,000h,000h,0d1h,042h,0c8h,000h,000h,000h	; 27ab  ...........B....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,07fh,0ffh,0ffh	; 27bb  ................
	defb 000h,021h,000h,00fh,0e0h,000h,000h,000h,000h,000h,022h,007h,050h,000h,000h,000h	; 27cb  .!........".P...
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 27db  ................
	defb 000h,027h,000h,03fh,0f8h,000h,000h,000h,000h,000h,00ah,04ah,0a0h,000h,000h,000h	; 27eb  .'.?.......J....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,01fh,0ffh,0ffh,0ffh	; 27fb  ................
	defb 000h,04ah,080h,07fh,0f0h,000h,000h,000h,000h,000h,000h,011h,060h,000h,000h,000h	; 280b  .J..........`...
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,072h,05bh,075h,0b7h	; 281b  ............r[u.
	defb 000h,097h,040h,0ffh,0c4h,000h,000h,000h,000h,000h,000h,030h,040h,000h,000h,000h	; 282b  ..@........0@...
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,0c4h,0afh,0ebh,0fdh	; 283b  ................
	defb 000h,0a2h,0c0h,0ffh,0a8h,000h,000h,000h,000h,000h,000h,008h,000h,000h,000h,000h	; 284b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,007h,029h,015h,0f7h,067h	; 285b  ............)..g
	defb 000h,057h,080h,0ffh,054h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 286b  .W..T...........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,01ch,052h,0aah,0bfh,0ffh	; 287b  ............R...
	defb 000h,03fh,000h,0ffh,088h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 288b  .?..............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,030h,005h,055h,055h,055h	; 289b  ...........0.UUU
	defb 000h,000h,000h,03fh,0e4h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 28ab  ...?............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,01fh,0ffh,0ffh,0ffh,0ffh	; 28bb  ................
	defb 000h,000h,000h,0cfh,0f8h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 28cb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 28db  ................
	defb 000h,000h,000h,0f0h,0ech,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 28eb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,0ffh,0ffh,0ffh,0ffh,0ffh	; 28fb  ................
	defb 000h,000h,000h,0ffh,01ch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 290b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,006h,015h,0b5h,0fdh,06fh,0bdh	; 291b  ..............o.
	defb 000h,000h,000h,07fh,0f8h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 292b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,018h,0a3h,0fbh,06eh,0b5h,0efh	; 293b  .............n..
	defb 000h,000h,000h,01fh,0e0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 294b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,024h,055h,05fh,0fbh,0ffh,056h	; 295b  ..........$U_..V
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 296b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,04ah,08ah,02ah,0afh,0ffh,0ffh	; 297b  ..........J.*...
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 298b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,004h,065h,055h,055h,055h,055h,055h	; 299b  ..........eUUUUU
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 29ab  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,02ah,03fh,0ffh,0ffh,0ffh,0ffh,0ffh	; 29bb  .........*?.....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 29cb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,05fh,000h,000h,000h,000h,000h,000h	; 29db  ........._......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 29eb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,002h,0f6h,001h,03eh,000h,000h,000h,000h	; 29fb  ...........>....
	defb 000h,000h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2a0b  ................
	defb 000h,000h,001h,000h,000h,000h,000h,000h,009h,07fh,030h,0afh,001h,000h,000h,000h	; 2a1b  ..........0.....
	defb 000h,000h,022h,000h,000h,00eh,020h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2a2b  .."... .........
	defb 000h,000h,022h,000h,000h,000h,000h,000h,097h,0dah,078h,05fh,010h,044h,000h,000h	; 2a3b  ..".......x_.D..
	defb 000h,000h,052h,000h,004h,037h,040h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2a4b  ..R..7@.........
	defb 000h,000h,052h,000h,000h,000h,000h,009h,06bh,0ach,0f4h,02bh,02ah,0bbh,030h,000h	; 2a5b  ..R.....k..+*.0.
	defb 000h,003h,00ah,030h,003h,05fh,06ah,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2a6b  ...0._j.........
	defb 000h,003h,00ah,030h,000h,000h,000h,005h,0dfh,050h,07eh,016h,03dh,0feh,0edh,0cch	; 2a7b  ...0.....P~.=...
	defb 000h,000h,08ch,060h,001h,07fh,04dh,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2a8b  ...`..M.........
	defb 000h,000h,0ach,060h,000h,000h,000h,02fh,06bh,080h,0bdh,028h,07fh,0ffh,0ffh,0b7h	; 2a9b  ...`.../k..(....
	defb 000h,000h,045h,040h,004h,03eh,0b0h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2aab  ..E@.>..........
	defb 000h,000h,045h,040h,000h,000h,000h,01ah,0c4h,000h,01eh,000h,0ffh,0ffh,0ffh,0ffh	; 2abb  ..E@............
	defb 000h,000h,052h,000h,011h,0c1h,0d0h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2acb  ..R.............
	defb 000h,000h,052h,000h,000h,000h,000h,02fh,000h,050h,02fh,003h,000h,000h,000h,000h	; 2adb  ..R..../.P/.....
	defb 00fh,0c0h,00ah,000h,003h,06eh,08dh,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2aeb  .....n..........
	defb 000h,000h,02ah,000h,000h,000h,001h,056h,000h,0ach,00ah,007h,000h,000h,000h,000h	; 2afb  ..*....V........
	defb 030h,070h,024h,000h,000h,019h,022h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2b0b  0p$...".........
	defb 000h,000h,024h,000h,000h,000h,000h,0fdh,005h,07fh,014h,00fh,000h,000h,000h,000h	; 2b1b  ..$.............
	defb 042h,0e8h,004h,000h,000h,030h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2b2b  B....0..........
	defb 000h,000h,004h,000h,000h,000h,005h,0deh,003h,0feh,081h,00fh,000h,000h,000h,000h	; 2b3b  ................
	defb 085h,0fch,000h,000h,000h,044h,020h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2b4b  .....D .........
	defb 000h,000h,000h,000h,000h,000h,00bh,078h,003h,0f7h,04ah,00fh,000h,000h,000h,000h	; 2b5b  .......x..J.....
	defb 00ah,0deh,000h,000h,000h,008h,040h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2b6b  ......@.........
	defb 000h,000h,000h,000h,000h,000h,015h,0ech,001h,0ebh,0c0h,00fh,000h,000h,000h,000h	; 2b7b  ................
	defb 004h,07fh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2b8b  ................
	defb 000h,000h,000h,000h,000h,000h,02ah,0b0h,012h,0f6h,0c0h,03fh,000h,000h,000h,000h	; 2b9b  ......*....?....
	defb 00ah,0fbh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2bab  ................
	defb 000h,000h,000h,000h,000h,000h,01dh,040h,081h,07fh,080h,0ffh,000h,000h,000h,000h	; 2bbb  .......@........
	defb 015h,075h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2bcb  .u..............
	defb 000h,000h,000h,000h,000h,000h,03ah,000h,0c0h,0ffh,003h,0ffh,000h,000h,000h,000h	; 2bdb  ......:.........
	defb 022h,0fbh,0c0h,03ch,000h,000h,003h,0f0h,000h,000h,000h,000h,000h,000h,000h,000h	; 2beb  "..<............
	defb 000h,000h,000h,000h,000h,000h,04dh,001h,0e0h,055h,007h,0ffh,000h,000h,000h,000h	; 2bfb  ......M..U......
	defb 015h,07fh,0c0h,0c3h,000h,000h,00ch,01ch,000h,000h,000h,000h,000h,000h,000h,000h	; 2c0b  ................
	defb 000h,001h,0f0h,000h,000h,000h,0aah,003h,0e0h,00ah,00fh,0ffh,000h,000h,000h,000h	; 2c1b  ................
	defb 02ah,05fh,0a1h,017h,0c0h,000h,012h,0bbh,000h,000h,000h,000h,000h,000h,000h,000h	; 2c2b  *_..............
	defb 000h,002h,058h,000h,000h,000h,057h,00fh,0d0h,044h,00fh,0ffh,000h,000h,000h,000h	; 2c3b  ..X...W..D......
	defb 054h,03fh,0f2h,02fh,0e0h,000h,025h,07fh,080h,000h,000h,000h,000h,000h,000h,000h	; 2c4b  T?./..%.........
	defb 000h,004h,0f6h,000h,000h,001h,0b5h,017h,0f8h,020h,00fh,0ffh,000h,000h,000h,000h	; 2c5b  ......... ......
	defb 00ah,02fh,0fch,03fh,0f0h,070h,04ah,0ffh,0c0h,000h,000h,000h,000h,000h,000h,000h	; 2c6b  ./.?.pJ.........
	defb 000h,009h,0ffh,000h,000h,003h,05ah,00fh,0f4h,000h,01fh,0ffh,000h,000h,000h,000h	; 2c7b  ......Z.........
	defb 055h,01fh,0feh,07dh,0e8h,088h,085h,0f7h,0e0h,000h,000h,001h,0f0h,000h,000h,0ffh	; 2c8b  U..}............
	defb 000h,00ah,0fdh,080h,000h,002h,0b4h,01dh,0fch,000h,03fh,0ffh,000h,000h,000h,000h	; 2c9b  ..........?.....
	defb 02ah,097h,0dfh,05fh,0fdh,055h,02ah,0fbh,0e0h,000h,0ffh,006h,01ch,000h,003h,00bh	; 2cab  *.._.U*.........
	defb 0c0h,011h,06fh,040h,000h,005h,0fch,03ah,0fah,000h,0ffh,0ffh,000h,000h,000h,000h	; 2cbb  ..o@...:........
	defb 055h,04ah,0ffh,0bfh,0feh,02ah,015h,07fh,0d0h,003h,003h,088h,02fh,000h,00ch,05fh	; 2ccb  UJ...*....../.._
	defb 0b0h,012h,0d6h,0a0h,000h,003h,0a8h,05dh,0fch,007h,0ffh,0ffh,000h,000h,000h,000h	; 2cdb  .......]........
	defb 022h,0a5h,0efh,05fh,0bfh,002h,022h,0ffh,0f8h,00ch,05fh,0d0h,05fh,080h,030h,0bfh	; 2ceb  ".._.."..._._.0.
	defb 0f8h,025h,0eeh,010h,000h,00eh,0d0h,0bfh,0eeh,01fh,0ffh,0ffh,000h,000h,000h,000h	; 2cfb  .%..............
	defb 055h,053h,07fh,0bfh,0feh,084h,055h,0feh,0fch,030h,0bfh,0a0h,030h,007h,000h,07dh	; 2d0b  US....U..0..0..}
	defb 0fch,020h,0feh,0a8h,000h,017h,0f0h,06fh,0fch,03fh,0ffh,0ffh,000h,000h,000h,000h	; 2d1b  . .....o.?......
	defb 02ah,0a8h,0bfh,0f7h,0ffh,048h,02ah,0fdh,07bh,045h,077h,0f0h,04fh,0cbh,0c0h,03eh	; 2d2b  *....H*.{Ew.O..>
	defb 0fch,045h,07ch,054h,000h,05ah,0a0h,03fh,0feh,03fh,0ffh,0ffh,000h,000h,000h,000h	; 2d3b  .E|T.Z.?.?......
	defb 055h,051h,05fh,0fdh,0feh,091h,055h,05eh,0feh,08ah,0fbh,0f8h,033h,0b5h,0a0h,07fh	; 2d4b  UQ_...U^....3...
	defb 0fah,04ah,0fah,023h,0e0h,02fh,0c0h,05eh,0fch,03fh,0ffh,0ffh,000h,000h,000h,000h	; 2d5b  .J.#./.^.?......
	defb 00ah,0aah,08fh,0fah,0f9h,022h,0a8h,0bfh,0fdh,011h,07fh,0bch,04fh,0fbh,0f0h,0bfh	; 2d6b  ....."......O...
	defb 0deh,091h,07ch,048h,078h,0d6h,080h,03fh,0e8h,07fh,0ffh,0ffh,000h,000h,000h,000h	; 2d7b  ..|Hx..?........
	defb 055h,055h,057h,0ffh,0f4h,041h,055h,057h,0f2h,02ah,0afh,058h,017h,0ech,0ech,05fh	; 2d8b  UUW..AUW.*.X..._
	defb 07eh,08ah,03ah,022h,0b4h,06bh,000h,017h,0a0h,07fh,0ffh,0ffh,000h,000h,000h,000h	; 2d9b  ~.:".k..........
	defb 02ah,0aah,0aah,0ffh,0aah,0a2h,08ah,0aah,0cch,015h,055h,0bdh,02dh,0d7h,03bh,02bh	; 2dab  *.........U.-.;+
	defb 0f7h,045h,054h,085h,05eh,0d4h,080h,02ah,0c0h,0ffh,0ffh,0ffh,000h,000h,000h,000h	; 2dbb  .ET.^..*........

; ----------------------------------------------------------------------
; DATOS fondo_colores: Sus colores, uno por caracter
;   0x2dcb..0x30cb  (768 bytes)
DATA_fondo_colores:
	defb 070h,070h,070h,071h,0a1h,070h,070h,070h,071h,071h,070h,070h,070h,070h,070h,071h	; 2dcb  pppq.pppqqpppppq
	defb 071h,071h,071h,070h,070h,071h,070h,070h,070h,070h,070h,070h,070h,070h,070h,070h	; 2ddb  qqqppqpppppppppp
	defb 070h,070h,071h,0a1h,0a1h,0b1h,071h,071h,021h,021h,071h,070h,070h,070h,071h,081h	; 2deb  ppq...qq!!qpppq.
	defb 071h,071h,071h,070h,071h,081h,071h,070h,070h,070h,070h,070h,070h,070h,070h,070h	; 2dfb  qqqpq.qppppppppp
	defb 070h,070h,071h,0a1h,0a1h,0b1h,071h,071h,021h,021h,071h,070h,070h,070h,070h,071h	; 2e0b  ppq...qq!!qppppq
	defb 081h,071h,071h,070h,070h,071h,070h,070h,070h,070h,070h,070h,070h,070h,070h,070h	; 2e1b  .qqppqpppppppppp
	defb 070h,071h,071h,0a1h,0a1h,0b1h,071h,071h,071h,071h,070h,070h,070h,070h,071h,081h	; 2e2b  pqq...qqqqppppq.
	defb 071h,071h,071h,070h,070h,070h,070h,070h,070h,070h,070h,070h,070h,070h,070h,070h	; 2e3b  qqqppppppppppppp
	defb 071h,071h,0a1h,0a1h,0a0h,0b0h,0b1h,071h,071h,070h,070h,071h,070h,070h,071h,071h	; 2e4b  qq.....qqppqppqq
	defb 071h,071h,071h,070h,070h,070h,070h,070h,070h,070h,070h,070h,070h,070h,070h,070h	; 2e5b  qqqppppppppppppp
	defb 071h,0a1h,0a1h,0a0h,0a0h,0b0h,0b0h,0b1h,071h,070h,071h,081h,071h,071h,071h,071h	; 2e6b  q.......qpq.qqqq
	defb 071h,071h,071h,071h,070h,070h,071h,071h,070h,071h,071h,071h,071h,070h,070h,070h	; 2e7b  qqqqppqqpqqqqppp
	defb 071h,0a1h,0a0h,0a0h,0a0h,0b0h,0b0h,0b1h,071h,071h,071h,081h,081h,081h,071h,081h	; 2e8b  q.......qqq...q.
	defb 071h,071h,071h,081h,071h,071h,081h,081h,071h,031h,031h,031h,081h,071h,071h,071h	; 2e9b  qqq.qq..q111.qqq
	defb 0a1h,0a1h,0a1h,0a0h,0a0h,0b0h,0b0h,0b1h,0b1h,071h,081h,081h,081h,081h,071h,071h	; 2eab  .........q....qq
	defb 071h,071h,071h,081h,081h,081h,081h,081h,0b1h,0b1h,0b1h,0b1h,081h,081h,081h,081h	; 2ebb  qqq.............
	defb 0a1h,0a1h,0a1h,0a0h,0a0h,0b0h,0b0h,0b0h,0b1h,071h,0c1h,0c1h,0c1h,0c1h,0c1h,0c1h	; 2ecb  .........q......
	defb 0c1h,0c1h,0c1h,0c1h,0c1h,0c1h,0c1h,0c1h,0b1h,0b1h,0b1h,0b1h,0c1h,0c1h,0c1h,0c1h	; 2edb  ................
	defb 0a1h,0a1h,0a1h,0a1h,0a1h,0b1h,0b1h,0b1h,0b1h,0f1h,0c1h,0c1h,0c1h,0c1h,0c1h,0c1h	; 2eeb  ................
	defb 0c1h,0c1h,0c1h,0c1h,0c1h,0c1h,0c1h,0c1h,0b1h,0b1h,0b1h,0b1h,0c1h,0c1h,0c1h,0c1h	; 2efb  ................
	defb 0e1h,0e1h,0e1h,0e1h,0e1h,0f1h,0f1h,0f1h,0f1h,0f1h,0c1h,0c1h,081h,081h,0c1h,081h	; 2f0b  ................
	defb 081h,081h,081h,061h,061h,081h,081h,081h,0b1h,0b1h,0b1h,0b1h,061h,061h,061h,061h	; 2f1b  ...aa.......aaaa
	defb 0e1h,0e0h,0e0h,0e1h,051h,051h,0f1h,0f1h,0f0h,0f1h,061h,061h,0e1h,0e1h,061h,061h	; 2f2b  ....QQ....aa..aa
	defb 061h,0e1h,0e1h,061h,061h,061h,0e1h,0e1h,0b1h,0b1h,0b1h,0b1h,061h,061h,061h,061h	; 2f3b  a..aaa......aaaa
	defb 0e1h,0e0h,0e0h,051h,051h,051h,051h,0f1h,0f0h,0f1h,0b1h,061h,061h,021h,021h,021h	; 2f4b  ...QQQQ....aa!!!
	defb 021h,061h,061h,061h,081h,081h,061h,061h,081h,081h,081h,081h,021h,021h,021h,021h	; 2f5b  !aaa..aa....!!!!
	defb 0e1h,0e0h,0e0h,051h,051h,051h,051h,0f1h,0f1h,0f1h,021h,021h,021h,021h,0f1h,0f1h	; 2f6b  ...QQQQ...!!!!..
	defb 0f1h,021h,021h,021h,021h,081h,081h,081h,081h,081h,081h,081h,081h,021h,021h,0f1h	; 2f7b  .!!!!........!!.
	defb 0e1h,0e1h,0e1h,051h,051h,0b1h,051h,0f1h,0f1h,031h,031h,031h,031h,0f1h,0f1h,0f1h	; 2f8b  ...QQ.Q..1111...
	defb 0f1h,0b1h,0b1h,021h,021h,021h,021h,021h,021h,021h,021h,081h,081h,021h,0b1h,0f1h	; 2f9b  ...!!!!!!!!..!..
	defb 031h,031h,031h,051h,0b1h,0b1h,031h,031h,031h,031h,0b1h,0b1h,0b1h,0f1h,0f1h,0f1h	; 2fab  111Q..1111......
	defb 0f1h,0b1h,0b1h,031h,031h,0b1h,0b1h,0b1h,0b1h,021h,0b1h,021h,021h,021h,0b1h,0c1h	; 2fbb  ...11....!.!!!..
	defb 031h,031h,0e1h,0f1h,031h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h	; 2fcb  11..1...........
	defb 0b1h,0b1h,0b1h,031h,031h,0b1h,0b1h,0b1h,031h,0f1h,031h,0b1h,0b1h,0b1h,081h,081h	; 2fdb  ...11...1.1.....
	defb 0b1h,051h,031h,031h,0b1h,0b1h,0b1h,0b1h,0b1h,031h,031h,031h,031h,0b1h,0b1h,0b1h	; 2feb  .Q11.....1111...
	defb 0b1h,0b1h,0b1h,031h,031h,0b1h,0b1h,0b1h,031h,031h,031h,0b1h,0b1h,081h,081h,081h	; 2ffb  ...11...111.....
	defb 0b1h,071h,071h,0a1h,0a1h,0b1h,0b1h,0b1h,0b1h,0b1h,031h,031h,031h,0b1h,0b1h,0b1h	; 300b  .qq.......111...
	defb 0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,081h,081h,081h,081h,081h	; 301b  ................
	defb 0b1h,0b1h,0b1h,0a1h,0a1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h	; 302b  ................
	defb 0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,031h,081h,081h,081h,081h,081h,081h	; 303b  .........1......
	defb 0b1h,031h,031h,031h,031h,0f1h,031h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h	; 304b  .1111.1.........
	defb 0b1h,031h,031h,031h,0b1h,0b1h,0b1h,031h,031h,031h,0a1h,0a1h,051h,051h,051h,051h	; 305b  .111...111..QQQQ
	defb 0e1h,0f1h,031h,0b1h,031h,031h,031h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h	; 306b  ..1.111.........
	defb 0b1h,0b1h,031h,0b1h,0b1h,0b1h,031h,031h,0a1h,0a1h,0a1h,051h,005h,005h,005h,005h	; 307b  ..1...11...Q....
	defb 0e1h,0f1h,0f1h,0f1h,0f1h,0e1h,0e1h,0f1h,0f1h,0b1h,0f1h,0f1h,0e1h,0b1h,0e1h,0f1h	; 308b  ................
	defb 0f1h,0e1h,0f1h,0f1h,0b1h,031h,031h,0a1h,0a1h,0a1h,051h,050h,005h,005h,005h,005h	; 309b  .....11...QP....
	defb 0e1h,0e1h,0f1h,0f1h,0f1h,0e1h,0e1h,0f1h,0f1h,0e1h,0f1h,0f1h,0e1h,0e1h,0e1h,0f1h	; 30ab  ................
	defb 0f1h,0e1h,0f1h,0e1h,0f1h,031h,031h,0a1h,0a1h,051h,050h,050h,005h,005h,005h,005h	; 30bb  .....11..QPP....

; ----------------------------------------------------------------------
; DATOS figura_30CB: el tipo 1: 3 piezas
;   0x30cb..0x30ce  (3 bytes)
DATA_figura_30CB:
	defb 083h,0ceh,030h	; 30cb

; ----------------------------------------------------------------------
; DATOS piezas_30CE: Las de el tipo 1: Y, X, X del reves y dibujo
;   0x30ce..0x30dd  (15 bytes)
DATA_piezas_30CE:
	defb 000h,000h,000h,007h,051h,008h,0d8h,000h,023h,04fh,010h,020h,020h,023h,0cfh	; 30ce  ....Q...#O.  #.

; ----------------------------------------------------------------------
; DATOS figura_30DD: el tipo 1: 3 piezas
;   0x30dd..0x30e0  (3 bytes)
DATA_figura_30DD:
	defb 083h,0e0h,030h	; 30dd

; ----------------------------------------------------------------------
; DATOS piezas_30E0: Las de el tipo 1: Y, X, X del reves y dibujo
;   0x30e0..0x30ef  (15 bytes)
DATA_piezas_30E0:
	defb 000h,000h,000h,049h,052h,008h,0d8h,000h,015h,050h,010h,020h,020h,015h,0d0h	; 30e0  ...IR....P.  ..

; ----------------------------------------------------------------------
; DATOS figura_30EF: el tipo 4: 3 piezas
;   0x30ef..0x30f2  (3 bytes)
DATA_figura_30EF:
	defb 083h,0f2h,030h	; 30ef

; ----------------------------------------------------------------------
; DATOS piezas_30F2: Las de el tipo 4: Y, X, X del reves y dibujo
;   0x30f2..0x3101  (15 bytes)
DATA_piezas_30F2:
	defb 000h,000h,000h,069h,065h,000h,028h,000h,069h,065h,000h,010h,000h,0ebh,065h	; 30f2  ...ie.(.ie....e

; ----------------------------------------------------------------------
; DATOS figura_3101: el tipo 4: 3 piezas
;   0x3101..0x3104  (3 bytes)
DATA_figura_3101:
	defb 083h,004h,031h	; 3101

; ----------------------------------------------------------------------
; DATOS piezas_3104: Las de el tipo 4: Y, X, X del reves y dibujo
;   0x3104..0x3113  (15 bytes)
DATA_piezas_3104:
	defb 000h,000h,000h,069h,065h,000h,028h,000h,069h,065h,000h,010h,000h,04dh,066h	; 3104  ...ie.(.ie...Mf

; ----------------------------------------------------------------------
; DATOS figura_3113: el tipo 4: 3 piezas
;   0x3113..0x3116  (3 bytes)
DATA_figura_3113:
	defb 083h,016h,031h	; 3113

; ----------------------------------------------------------------------
; DATOS piezas_3116: Las de el tipo 4: Y, X, X del reves y dibujo
;   0x3116..0x3125  (15 bytes)
DATA_piezas_3116:
	defb 000h,000h,000h,069h,065h,000h,028h,000h,069h,065h,000h,010h,000h,0afh,066h	; 3116  ...ie.(.ie....f

; ----------------------------------------------------------------------
; DATOS figura_3125: el tipo 4: 3 piezas
;   0x3125..0x3128  (3 bytes)
DATA_figura_3125:
	defb 083h,028h,031h	; 3125

; ----------------------------------------------------------------------
; DATOS piezas_3128: Las de el tipo 4: Y, X, X del reves y dibujo
;   0x3128..0x3137  (15 bytes)
DATA_piezas_3128:
	defb 000h,000h,000h,069h,065h,000h,028h,000h,069h,065h,000h,010h,000h,011h,067h	; 3128  ...ie.(.ie....g

; ----------------------------------------------------------------------
; DATOS figura_3137: el tipo 5: 5 piezas
;   0x3137..0x313a  (3 bytes)
DATA_figura_3137:
	defb 085h,03ah,031h	; 3137

; ----------------------------------------------------------------------
; DATOS piezas_313A: Las de el tipo 5: Y, X, X del reves y dibujo
;   0x313a..0x3153  (25 bytes)
DATA_piezas_313A:
	defb 000h,018h,000h,0c1h,05fh,008h,000h,000h,0d5h,060h,010h,000h,000h,0b3h,060h,020h	; 313a  ...._....`....` 
	defb 000h,000h,0b3h,060h,030h,000h,000h,0b3h,060h	; 314a  ...`0...`

; ----------------------------------------------------------------------
; DATOS figura_3153: el tipo 5: 5 piezas
;   0x3153..0x3156  (3 bytes)
DATA_figura_3153:
	defb 085h,056h,031h	; 3153

; ----------------------------------------------------------------------
; DATOS piezas_3156: Las de el tipo 5: Y, X, X del reves y dibujo
;   0x3156..0x316f  (25 bytes)
DATA_piezas_3156:
	defb 000h,018h,000h,0c1h,05fh,008h,000h,000h,007h,061h,010h,000h,000h,0b3h,060h,020h	; 3156  ...._....a....` 
	defb 000h,000h,0b3h,060h,030h,000h,000h,0b3h,060h	; 3166  ...`0...`

; ----------------------------------------------------------------------
; DATOS figura_316F: el tipo 0: 1 piezas
;   0x316f..0x3172  (3 bytes)
DATA_figura_316F:
	defb 081h,078h,031h	; 316f

; ----------------------------------------------------------------------
; DATOS figura_3172: el tipo 0: 2 piezas
;   0x3172..0x3175  (3 bytes)
DATA_figura_3172:
	defb 082h,078h,031h	; 3172

; ----------------------------------------------------------------------
; DATOS figura_3175: el tipo 0: 3 piezas
;   0x3175..0x3178  (3 bytes)
DATA_figura_3175:
	defb 083h,078h,031h	; 3175

; ----------------------------------------------------------------------
; DATOS piezas_3178: Las de el tipo 0: Y, X, X del reves y dibujo
;   0x3178..0x3187  (15 bytes)
DATA_piezas_3178:
	defb 000h,000h,000h,07fh,03eh,010h,000h,000h,07fh,0beh,020h,000h,000h,001h,03fh	; 3178  ....>..... ...?

; ----------------------------------------------------------------------
; DATOS figura_3187: el tipo 16: 2 piezas
;   0x3187..0x318a  (3 bytes)
DATA_figura_3187:
	defb 082h,08ah,031h	; 3187

; ----------------------------------------------------------------------
; DATOS piezas_318A: Las de el tipo 16: Y, X, X del reves y dibujo
;   0x318a..0x3194  (10 bytes)
DATA_piezas_318A:
	defb 000h,018h,000h,0afh,059h,008h,008h,000h,01dh,059h	; 318a  ....Y....Y

; ----------------------------------------------------------------------
; DATOS figura_3194: el tipo 16: 2 piezas
;   0x3194..0x3197  (3 bytes)
DATA_figura_3194:
	defb 082h,097h,031h	; 3194

; ----------------------------------------------------------------------
; DATOS piezas_3197: Las de el tipo 16: Y, X, X del reves y dibujo
;   0x3197..0x31a1  (10 bytes)
DATA_piezas_3197:
	defb 000h,018h,000h,0afh,059h,010h,000h,000h,09bh,058h	; 3197  ....Y....X

; ----------------------------------------------------------------------
; DATOS figura_31A1: el tipo 17: 1 piezas
;   0x31a1..0x31a4  (3 bytes)
DATA_figura_31A1:
	defb 081h,0a4h,031h	; 31a1

; ----------------------------------------------------------------------
; DATOS piezas_31A4: Las de el tipo 17: Y, X, X del reves y dibujo
;   0x31a4..0x31a9  (5 bytes)
DATA_piezas_31A4:
	defb 00ch,00ch,000h,0c5h,06ch	; 31a4

; ----------------------------------------------------------------------
; DATOS figura_31A9: el tipo 17: 1 piezas
;   0x31a9..0x31ac  (3 bytes)
DATA_figura_31A9:
	defb 081h,0ach,031h	; 31a9

; ----------------------------------------------------------------------
; DATOS piezas_31AC: Las de el tipo 17: Y, X, X del reves y dibujo
;   0x31ac..0x31b1  (5 bytes)
DATA_piezas_31AC:
	defb 008h,008h,000h,007h,06dh	; 31ac

; ----------------------------------------------------------------------
; DATOS figura_31B1: el tipo 17: 1 piezas
;   0x31b1..0x31b4  (3 bytes)
DATA_figura_31B1:
	defb 081h,0b4h,031h	; 31b1

; ----------------------------------------------------------------------
; DATOS piezas_31B4: Las de el tipo 17: Y, X, X del reves y dibujo
;   0x31b4..0x31b9  (5 bytes)
DATA_piezas_31B4:
	defb 004h,004h,000h,099h,06dh	; 31b4

; ----------------------------------------------------------------------
; DATOS figura_31B9: el tipo 17: 1 piezas
;   0x31b9..0x31bc  (3 bytes)
DATA_figura_31B9:
	defb 081h,0bch,031h	; 31b9

; ----------------------------------------------------------------------
; DATOS piezas_31BC: Las de el tipo 17: Y, X, X del reves y dibujo
;   0x31bc..0x31c1  (5 bytes)
DATA_piezas_31BC:
	defb 004h,004h,000h,02dh,070h	; 31bc

; ----------------------------------------------------------------------
; DATOS figura_31C1: el tipo 15: 2 piezas
;   0x31c1..0x31c4  (3 bytes)
DATA_figura_31C1:
	defb 082h,0c4h,031h	; 31c1

; ----------------------------------------------------------------------
; DATOS piezas_31C4: Las de el tipo 15: Y, X, X del reves y dibujo
;   0x31c4..0x31ce  (10 bytes)
DATA_piezas_31C4:
	defb 000h,000h,000h,0dbh,040h,000h,00ch,000h,0dbh,0c0h	; 31c4  ....@.....

; ----------------------------------------------------------------------
; DATOS figura_31CE: el tipo 15: 2 piezas
;   0x31ce..0x31d1  (3 bytes)
DATA_figura_31CE:
	defb 082h,0d1h,031h	; 31ce

; ----------------------------------------------------------------------
; DATOS piezas_31D1: Las de el tipo 15: Y, X, X del reves y dibujo
;   0x31d1..0x31db  (10 bytes)
DATA_piezas_31D1:
	defb 000h,000h,000h,0f5h,040h,000h,00ch,000h,0f5h,0c0h	; 31d1  ....@.....

; ----------------------------------------------------------------------
; DATOS figura_31DB: el tipo 15: 2 piezas
;   0x31db..0x31de  (3 bytes)
DATA_figura_31DB:
	defb 082h,0deh,031h	; 31db

; ----------------------------------------------------------------------
; DATOS piezas_31DE: Las de el tipo 15: Y, X, X del reves y dibujo
;   0x31de..0x31e8  (10 bytes)
DATA_piezas_31DE:
	defb 000h,000h,000h,00fh,041h,000h,00ch,000h,00fh,0c1h	; 31de  ....A.....

; ----------------------------------------------------------------------
; DATOS figura_31E8: el tipo 15: 2 piezas
;   0x31e8..0x31eb  (3 bytes)
DATA_figura_31E8:
	defb 082h,0ebh,031h	; 31e8

; ----------------------------------------------------------------------
; DATOS piezas_31EB: Las de el tipo 15: Y, X, X del reves y dibujo
;   0x31eb..0x31f5  (10 bytes)
DATA_piezas_31EB:
	defb 000h,000h,000h,029h,041h,000h,010h,000h,029h,0c1h	; 31eb  ...)A...).

; ----------------------------------------------------------------------
; DATOS figura_31F5: el tipo 15: 2 piezas
;   0x31f5..0x31f8  (3 bytes)
DATA_figura_31F5:
	defb 082h,0f8h,031h	; 31f5

; ----------------------------------------------------------------------
; DATOS piezas_31F8: Las de el tipo 15: Y, X, X del reves y dibujo
;   0x31f8..0x3202  (10 bytes)
DATA_piezas_31F8:
	defb 000h,000h,000h,06bh,041h,000h,010h,000h,06bh,0c1h	; 31f8  ...kA...k.

; ----------------------------------------------------------------------
; DATOS figura_3202: el tipo 15: 2 piezas
;   0x3202..0x3205  (3 bytes)
DATA_figura_3202:
	defb 082h,005h,032h	; 3202

; ----------------------------------------------------------------------
; DATOS piezas_3205: Las de el tipo 15: Y, X, X del reves y dibujo
;   0x3205..0x320f  (10 bytes)
DATA_piezas_3205:
	defb 000h,000h,000h,0adh,041h,000h,010h,000h,0adh,0c1h	; 3205  ....A.....

; ----------------------------------------------------------------------
; DATOS figura_320F: el tipo 15: 2 piezas
;   0x320f..0x3212  (3 bytes)
DATA_figura_320F:
	defb 082h,012h,032h	; 320f

; ----------------------------------------------------------------------
; DATOS piezas_3212: Las de el tipo 15: Y, X, X del reves y dibujo
;   0x3212..0x321c  (10 bytes)
DATA_piezas_3212:
	defb 000h,000h,000h,0efh,041h,000h,014h,000h,0efh,0c1h	; 3212  ....A.....

; ----------------------------------------------------------------------
; DATOS figura_321C: el tipo 15: 2 piezas
;   0x321c..0x321f  (3 bytes)
DATA_figura_321C:
	defb 082h,01fh,032h	; 321c

; ----------------------------------------------------------------------
; DATOS piezas_321F: Las de el tipo 15: Y, X, X del reves y dibujo
;   0x321f..0x3229  (10 bytes)
DATA_piezas_321F:
	defb 000h,000h,000h,041h,042h,000h,014h,000h,041h,0c2h	; 321f  ...AB...A.

; ----------------------------------------------------------------------
; DATOS figura_3229: el tipo 15: 2 piezas
;   0x3229..0x322c  (3 bytes)
DATA_figura_3229:
	defb 082h,02ch,032h	; 3229

; ----------------------------------------------------------------------
; DATOS piezas_322C: Las de el tipo 15: Y, X, X del reves y dibujo
;   0x322c..0x3236  (10 bytes)
DATA_piezas_322C:
	defb 000h,000h,000h,093h,042h,000h,014h,000h,093h,0c2h	; 322c  ....B.....

; ----------------------------------------------------------------------
; DATOS figura_3236: el tipo 15: 2 piezas
;   0x3236..0x3239  (3 bytes)
DATA_figura_3236:
	defb 082h,039h,032h	; 3236

; ----------------------------------------------------------------------
; DATOS piezas_3239: Las de el tipo 15: Y, X, X del reves y dibujo
;   0x3239..0x3243  (10 bytes)
DATA_piezas_3239:
	defb 000h,000h,000h,0e5h,042h,000h,00ch,000h,0e5h,0c2h	; 3239  ....B.....

; ----------------------------------------------------------------------
; DATOS figura_3243: el tipo 15: 2 piezas
;   0x3243..0x3246  (3 bytes)
DATA_figura_3243:
	defb 082h,046h,032h	; 3243

; ----------------------------------------------------------------------
; DATOS piezas_3246: Las de el tipo 15: Y, X, X del reves y dibujo
;   0x3246..0x3250  (10 bytes)
DATA_piezas_3246:
	defb 000h,000h,000h,0ffh,042h,000h,00ch,000h,0ffh,0c2h	; 3246  ....B.....

; ----------------------------------------------------------------------
; DATOS figura_3250: el tipo 15: 2 piezas
;   0x3250..0x3253  (3 bytes)
DATA_figura_3250:
	defb 082h,053h,032h	; 3250

; ----------------------------------------------------------------------
; DATOS piezas_3253: Las de el tipo 15: Y, X, X del reves y dibujo
;   0x3253..0x325d  (10 bytes)
DATA_piezas_3253:
	defb 000h,000h,000h,019h,043h,000h,00ch,000h,019h,0c3h	; 3253  ....C.....

; ----------------------------------------------------------------------
; DATOS figura_325D: el tipo 15: 2 piezas
;   0x325d..0x3260  (3 bytes)
DATA_figura_325D:
	defb 082h,060h,032h	; 325d

; ----------------------------------------------------------------------
; DATOS piezas_3260: Las de el tipo 15: Y, X, X del reves y dibujo
;   0x3260..0x326a  (10 bytes)
DATA_piezas_3260:
	defb 000h,000h,000h,033h,043h,000h,010h,000h,033h,0c3h	; 3260  ...3C...3.

; ----------------------------------------------------------------------
; DATOS figura_326A: el tipo 15: 2 piezas
;   0x326a..0x326d  (3 bytes)
DATA_figura_326A:
	defb 082h,06dh,032h	; 326a

; ----------------------------------------------------------------------
; DATOS piezas_326D: Las de el tipo 15: Y, X, X del reves y dibujo
;   0x326d..0x3277  (10 bytes)
DATA_piezas_326D:
	defb 000h,000h,000h,075h,043h,000h,010h,000h,075h,0c3h	; 326d  ...uC...u.

; ----------------------------------------------------------------------
; DATOS figura_3277: el tipo 15: 2 piezas
;   0x3277..0x327a  (3 bytes)
DATA_figura_3277:
	defb 082h,07ah,032h	; 3277

; ----------------------------------------------------------------------
; DATOS piezas_327A: Las de el tipo 15: Y, X, X del reves y dibujo
;   0x327a..0x3284  (10 bytes)
DATA_piezas_327A:
	defb 000h,000h,000h,0b7h,043h,000h,010h,000h,0b7h,0c3h	; 327a  ....C.....

; ----------------------------------------------------------------------
; DATOS figura_3284: el tipo 15: 2 piezas
;   0x3284..0x3287  (3 bytes)
DATA_figura_3284:
	defb 082h,087h,032h	; 3284

; ----------------------------------------------------------------------
; DATOS piezas_3287: Las de el tipo 15: Y, X, X del reves y dibujo
;   0x3287..0x3291  (10 bytes)
DATA_piezas_3287:
	defb 000h,000h,000h,0f9h,043h,000h,014h,000h,0f9h,0c3h	; 3287  ....C.....

; ----------------------------------------------------------------------
; DATOS figura_3291: el tipo 15: 2 piezas
;   0x3291..0x3294  (3 bytes)
DATA_figura_3291:
	defb 082h,094h,032h	; 3291

; ----------------------------------------------------------------------
; DATOS piezas_3294: Las de el tipo 15: Y, X, X del reves y dibujo
;   0x3294..0x329e  (10 bytes)
DATA_piezas_3294:
	defb 000h,000h,000h,04bh,044h,000h,014h,000h,04bh,0c4h	; 3294  ...KD...K.

; ----------------------------------------------------------------------
; DATOS figura_329E: el tipo 15: 2 piezas
;   0x329e..0x32a1  (3 bytes)
DATA_figura_329E:
	defb 082h,0a1h,032h	; 329e

; ----------------------------------------------------------------------
; DATOS piezas_32A1: Las de el tipo 15: Y, X, X del reves y dibujo
;   0x32a1..0x32ab  (10 bytes)
DATA_piezas_32A1:
	defb 000h,000h,000h,09dh,044h,000h,014h,000h,09dh,0c4h	; 32a1  ....D.....

; ----------------------------------------------------------------------
; DATOS figura_32AB: el tipo 18: 2 piezas
;   0x32ab..0x32ae  (3 bytes)
DATA_figura_32AB:
	defb 082h,0aeh,032h	; 32ab

; ----------------------------------------------------------------------
; DATOS piezas_32AE: Las de el tipo 18: Y, X, X del reves y dibujo
;   0x32ae..0x32b8  (10 bytes)
DATA_piezas_32AE:
	defb 000h,000h,010h,0fdh,061h,000h,018h,000h,039h,061h	; 32ae  ....a...9a

; ----------------------------------------------------------------------
; DATOS figura_32B8: el tipo 18: 2 piezas
;   0x32b8..0x32bb  (3 bytes)
DATA_figura_32B8:
	defb 082h,0bbh,032h	; 32b8

; ----------------------------------------------------------------------
; DATOS piezas_32BB: Las de el tipo 18: Y, X, X del reves y dibujo
;   0x32bb..0x32c5  (10 bytes)
DATA_piezas_32BB:
	defb 000h,000h,010h,08fh,062h,000h,018h,000h,09bh,061h	; 32bb  ....b....a

; ----------------------------------------------------------------------
; DATOS figura_32C5: el tipo 18: 2 piezas
;   0x32c5..0x32c8  (3 bytes)
DATA_figura_32C5:
	defb 082h,0c8h,032h	; 32c5

; ----------------------------------------------------------------------
; DATOS piezas_32C8: Las de el tipo 18: Y, X, X del reves y dibujo
;   0x32c8..0x32d2  (10 bytes)
DATA_piezas_32C8:
	defb 000h,000h,010h,021h,063h,000h,018h,000h,039h,061h	; 32c8  ...!c...9a

; ----------------------------------------------------------------------
; DATOS figura_32D2: el tipo 18: 2 piezas
;   0x32d2..0x32d5  (3 bytes)
DATA_figura_32D2:
	defb 082h,0d5h,032h	; 32d2

; ----------------------------------------------------------------------
; DATOS piezas_32D5: Las de el tipo 18: Y, X, X del reves y dibujo
;   0x32d5..0x32df  (10 bytes)
DATA_piezas_32D5:
	defb 000h,000h,010h,0b3h,063h,000h,018h,000h,09bh,061h	; 32d5  ....c....a

; ----------------------------------------------------------------------
; DATOS figura_32DF: el tipo 18: 2 piezas
;   0x32df..0x32e2  (3 bytes)
DATA_figura_32DF:
	defb 082h,0e2h,032h	; 32df

; ----------------------------------------------------------------------
; DATOS piezas_32E2: Las de el tipo 18: Y, X, X del reves y dibujo
;   0x32e2..0x32ec  (10 bytes)
DATA_piezas_32E2:
	defb 000h,000h,010h,045h,064h,000h,018h,000h,039h,061h	; 32e2  ...Ed...9a

; ----------------------------------------------------------------------
; DATOS figura_32EC: el tipo 18: 2 piezas
;   0x32ec..0x32ef  (3 bytes)
DATA_figura_32EC:
	defb 082h,0efh,032h	; 32ec

; ----------------------------------------------------------------------
; DATOS piezas_32EF: Las de el tipo 18: Y, X, X del reves y dibujo
;   0x32ef..0x32f9  (10 bytes)
DATA_piezas_32EF:
	defb 000h,000h,010h,0d7h,064h,000h,018h,000h,09bh,061h	; 32ef  ....d....a

; ----------------------------------------------------------------------
; DATOS figura_32F9: el tipo 19: 3 piezas
;   0x32f9..0x32fc  (3 bytes)
DATA_figura_32F9:
	defb 083h,0fch,032h	; 32f9

; ----------------------------------------------------------------------
; DATOS piezas_32FC: Las de el tipo 19: Y, X, X del reves y dibujo
;   0x32fc..0x330b  (15 bytes)
DATA_piezas_32FC:
	defb 000h,000h,000h,0b5h,048h,0e8h,000h,000h,055h,04bh,0ech,008h,000h,0f7h,049h	; 32fc  ....H...UK....I

; ----------------------------------------------------------------------
; DATOS figura_330B: el tipo 19: 3 piezas
;   0x330b..0x330e  (3 bytes)
DATA_figura_330B:
	defb 083h,00eh,033h	; 330b

; ----------------------------------------------------------------------
; DATOS piezas_330E: Las de el tipo 19: Y, X, X del reves y dibujo
;   0x330e..0x331d  (15 bytes)
DATA_piezas_330E:
	defb 000h,000h,000h,0b5h,048h,0e8h,000h,000h,055h,04bh,0ech,008h,000h,03dh,04ah	; 330e  ....H...UK...=J

; ----------------------------------------------------------------------
; DATOS figura_331D: el tipo 19: 3 piezas
;   0x331d..0x3320  (3 bytes)
DATA_figura_331D:
	defb 083h,020h,033h	; 331d

; ----------------------------------------------------------------------
; DATOS piezas_3320: Las de el tipo 19: Y, X, X del reves y dibujo
;   0x3320..0x332f  (15 bytes)
DATA_piezas_3320:
	defb 000h,000h,000h,0b5h,048h,0e8h,000h,000h,055h,04bh,0ech,008h,000h,083h,04ah	; 3320  ....H...UK....J

; ----------------------------------------------------------------------
; DATOS figura_332F: el tipo 19: 3 piezas
;   0x332f..0x3332  (3 bytes)
DATA_figura_332F:
	defb 083h,032h,033h	; 332f

; ----------------------------------------------------------------------
; DATOS piezas_3332: Las de el tipo 19: Y, X, X del reves y dibujo
;   0x3332..0x3341  (15 bytes)
DATA_piezas_3332:
	defb 000h,000h,000h,0b5h,048h,0e8h,000h,000h,055h,04bh,0ech,008h,000h,0c9h,04ah	; 3332  ....H...UK....J

; ----------------------------------------------------------------------
; DATOS figura_3341: el tipo 19: 3 piezas
;   0x3341..0x3344  (3 bytes)
DATA_figura_3341:
	defb 083h,044h,033h	; 3341

; ----------------------------------------------------------------------
; DATOS piezas_3344: Las de el tipo 19: Y, X, X del reves y dibujo
;   0x3344..0x3353  (15 bytes)
DATA_piezas_3344:
	defb 000h,000h,000h,0b5h,048h,0e8h,000h,000h,055h,04bh,0ech,008h,000h,00fh,04bh	; 3344  ....H...UK....K

; ----------------------------------------------------------------------
; DATOS figura_3353: el tipo 19: 1 piezas
;   0x3353..0x3356  (3 bytes)
DATA_figura_3353:
	defb 081h,056h,033h	; 3353

; ----------------------------------------------------------------------
; DATOS piezas_3356: Las de el tipo 19: Y, X, X del reves y dibujo
;   0x3356..0x335b  (5 bytes)
DATA_piezas_3356:
	defb 0c0h,000h,000h,05bh,033h	; 3356

; ----------------------------------------------------------------------
; DATOS dibujo_335B: el tipo 19: 200 por 48 puntos, con su mascara
;   0x335b..0x3cbf  (2404 bytes)
DATA_dibujo_335B:
	defb 072h,030h,0bfh,03ch,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 335b  r0.<............
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 336b  ................
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 337b  ................
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 338b  ................
	defb 03ch,0f0h,0f0h,0f0h,0e1h,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 339b  <...............
	defb 00fh,00fh,00fh,00fh,00fh,00fh,03ch,0f0h,0f0h,0f0h,0f0h,00fh,00fh,00fh,00fh,00fh	; 33ab  ......<.........
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 33bb  ................
	defb 00fh,00fh,078h,0f0h,0f0h,0f0h,0e1h,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 33cb  ..x.............
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,03ch,0f0h,0f0h,0f0h,0f0h,0e1h,00fh,00fh	; 33db  ........<.......
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 33eb  ................
	defb 00fh,00fh,00fh,00fh,0f0h,0f0h,0f0h,0f0h,0e1h,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 33fb  ................
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,03ch,0f0h,0f0h,0f0h,0f0h,0f0h	; 340b  ..........<.....
	defb 087h,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 341b  ................
	defb 00fh,00fh,00fh,00fh,00fh,01eh,0f0h,0f0h,0f0h,0f0h,0e1h,00fh,00fh,00fh,00fh,00fh	; 342b  ................
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,03ch,0f0h,0f0h,0f0h	; 343b  ............<...
	defb 0f0h,0f0h,0e1h,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 344b  ................
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,03ch,0f0h,0f0h,0f0h,0f0h,0e1h,0f0h,0f0h,0b4h	; 345b  .......<........
	defb 0f0h,0f0h,078h,0f0h,087h,0f0h,0e1h,00fh,0f0h,0e1h,03ch,087h,00fh,00fh,00fh,00fh	; 346b  ..x.......<.....
	defb 00fh,03ch,0f0h,0f0h,0f0h,087h,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 347b  .<..............
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,078h,0f0h,0f0h,0f0h,0f0h,0e1h,0f0h	; 348b  .........x......
	defb 0f0h,0b4h,0f0h,0f0h,0b4h,0f0h,0c3h,078h,0f0h,01eh,0f0h,0c3h,078h,078h,0f0h,00fh	; 349b  .......x....xx..
	defb 01eh,0f0h,0c3h,03ch,0f0h,0f0h,0f0h,0e1h,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 34ab  ...<............
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,0f0h,0f0h,0c3h,00fh,00fh	; 34bb  ................
	defb 00fh,0f0h,0f0h,0b4h,087h,00fh,0d2h,0f0h,0e1h,03ch,0f0h,0f0h,0f0h,087h,0e1h,0f0h	; 34cb  .........<......
	defb 0f0h,087h,03ch,0f0h,0e1h,03ch,0f0h,0f0h,0f0h,0f0h,087h,00fh,00fh,00fh,00fh,00fh	; 34db  ..<..<..........
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,01eh,078h,0f0h,087h	; 34eb  .............x..
	defb 00fh,00fh,00fh,00fh,00fh,02dh,0e1h,087h,069h,0a5h,0f0h,01eh,0f0h,0f0h,0f0h,01eh	; 34fb  .....-..i.......
	defb 0d2h,0f0h,0f0h,0c3h,078h,0f0h,0f0h,02dh,0f0h,0f0h,0f0h,0f0h,0e1h,00fh,00fh,00fh	; 350b  ....x..-........
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,0f0h	; 351b  ................
	defb 0f0h,087h,00fh,00fh,00fh,0b4h,0f0h,096h,0f0h,0e1h,03ch,05ah,078h,087h,0f0h,0f0h	; 352b  ..........<Zx...
	defb 0e1h,03ch,0d2h,0f0h,0f0h,0c3h,078h,0f0h,0f0h,01eh,0f0h,0f0h,0f0h,0f0h,0f0h,00fh	; 353b  .<....x.........
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 354b  ................
	defb 01eh,078h,0f0h,00fh,00fh,00fh,00fh,078h,0f0h,0a5h,0f0h,0f0h,0b4h,02dh,0b4h,0c3h	; 355b  .x.....x.....-..
	defb 078h,0f0h,0c3h,078h,0a5h,0f0h,0f0h,0e1h,0b4h,0f0h,0f0h,0a5h,0f0h,0f0h,0f0h,0f0h	; 356b  x..x............
	defb 0f0h,087h,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 357b  ................
	defb 00fh,00fh,00fh,0f0h,0f0h,0f0h,0f0h,0f0h,0e1h,0b4h,0f0h,096h,0f0h,0f0h,078h,01eh	; 358b  ..............x.
	defb 078h,0e1h,03ch,0f0h,087h,0f0h,096h,0f0h,0f0h,0e1h,078h,0f0h,0f0h,096h,0f0h,01eh	; 359b  x.<.......x.....
	defb 0b4h,0f0h,0f0h,0c3h,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 35ab  ................
	defb 00fh,00fh,00fh,00fh,01eh,078h,0f0h,0f0h,0f0h,0f0h,0e1h,078h,0f0h,0a5h,0f0h,0f0h	; 35bb  .....x.....x....
	defb 0f0h,00fh,0b4h,0f0h,03ch,0f0h,0d2h,0f0h,0a5h,0f0h,0f0h,0e1h,0b4h,0f0h,0f0h,0a5h	; 35cb  ....<...........
	defb 0e1h,00fh,05ah,0f0h,0f0h,0e1h,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 35db  ..Z.............
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,0f0h,0f0h,0f0h,0f0h,0f0h,0e1h,0b4h,0f0h,096h	; 35eb  ................
	defb 0f0h,0f0h,0e1h,00fh,05ah,0f0h,0f0h,0f0h,0f0h,0f0h,096h,0f0h,0f0h,0e1h,078h,0f0h	; 35fb  ....Z.........x.
	defb 0f0h,096h,0e1h,00fh,02dh,0f0h,0f0h,0f0h,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 360b  ....-...........
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,01eh,078h,0f0h,0f0h,0f0h,0d2h,0e1h,078h	; 361b  .........x.....x
	defb 078h,0a5h,0d2h,078h,0f0h,00fh,02dh,0e1h,0f0h,0f0h,0f0h,0f0h,0a5h,0d2h,0e1h,0e1h	; 362b  x..x..-.........
	defb 0a5h,0f0h,0f0h,0a5h,0c3h,00fh,01eh,078h,0d2h,0f0h,087h,00fh,00fh,00fh,00fh,00fh	; 363b  .......x........
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,0f0h,0f0h,0f0h,01eh,087h	; 364b  ................
	defb 0c3h,087h,01eh,096h,087h,03ch,096h,087h,01eh,00fh,069h,05ah,03ch,03ch,01eh,087h	; 365b  .....<....iZ<<..
	defb 0c3h,069h,04bh,069h,069h,096h,087h,00fh,00fh,0a5h,00fh,0c3h,0c3h,00fh,00fh,00fh	; 366b  .iKii...........
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 367b  ................
	defb 0c3h,03ch,02dh,03ch,087h,00fh,069h,00fh,069h,00fh,00fh,078h,01eh,0a5h,04bh,0c3h	; 368b  .<-<..i.i..x..K.
	defb 00fh,078h,03ch,00fh,01eh,096h,096h,02dh,069h,00fh,00fh,00fh,0e1h,03ch,00fh,00fh	; 369b  .x<....-i....<..
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 36ab  ................
	defb 00fh,00fh,0f0h,078h,0e1h,0f0h,0f0h,03ch,0f0h,00fh,0f0h,0e1h,00fh,078h,0f0h,01eh	; 36bb  ...x...<.....x..
	defb 0f0h,0c3h,01eh,0f0h,0f0h,0c3h,078h,0f0h,0f0h,078h,0f0h,00fh,00fh,03ch,0f0h,0f0h	; 36cb  ......x..x...<..
	defb 0f0h,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 36db  ................
	defb 00fh,00fh,00fh,00fh,0f0h,0f0h,0e1h,0f0h,0f0h,0b4h,0f0h,00fh,078h,0f0h,00fh,03ch	; 36eb  ............x..<
	defb 0e1h,00fh,0f0h,087h,00fh,0f0h,0f0h,087h,03ch,0f0h,0e1h,0f0h,0f0h,087h,00fh,01eh	; 36fb  ........<.......
	defb 0f0h,0f0h,0f0h,087h,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 370b  ................
	defb 00fh,01eh,0f0h,0f0h,0f0h,0f0h,078h,0f0h,0e1h,0f0h,0f0h,0b4h,0f0h,00fh,03ch,0f0h	; 371b  ......x.......<.
	defb 087h,01eh,0c3h,00fh,078h,00fh,00fh,078h,0f0h,00fh,01eh,0f0h,0d2h,0f0h,0f0h,0c3h	; 372b  ....x..x........
	defb 00fh,00fh,0f0h,0f0h,0f0h,0c3h,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,01eh,0b4h	; 373b  ................
	defb 069h,0d2h,0b4h,078h,0f0h,0f0h,0f0h,0f0h,078h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; 374b  i..x....x.......
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; 375b  ................
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,078h,0b4h,0e1h,00fh,01eh,078h	; 376b  ..........x....x
	defb 0b4h,0f0h,0f0h,0f0h,0f0h,0d2h,0f0h,0f0h,0f0h,0f0h,078h,0f0h,0f0h,0f0h,0f0h,0f0h	; 377b  ..........x.....
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; 378b  ................
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,087h	; 379b  ................
	defb 03ch,0f0h,0f0h,0b4h,069h,0d2h,0b4h,078h,0f0h,0f0h,0f0h,0f0h,078h,0f0h,0f0h,0f0h	; 37ab  <...i..x....x...
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; 37bb  ................
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; 37cb  ................
	defb 0f0h,0e1h,03ch,0f0h,0b4h,0b4h,069h,0d2h,0b4h,069h,01eh,01eh,00fh,00fh,078h,0f0h	; 37db  ..<...i..i....x.
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; 37eb  ................
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; 37fb  ................
	defb 0f0h,0f0h,0f0h,0f0h,03ch,0f0h,0b4h,0b4h,069h,0d2h,0b4h,069h,0c3h,0a5h,0a5h,096h	; 380b  ....<...i..i....
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 381b  ................
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 382b  ................
	defb 00fh,00fh,00fh,00fh,00fh,00fh,03ch,0f0h,0b4h,0b4h,069h,0d2h,0b4h,069h,0d2h,0b4h	; 383b  ......<...i..i..
	defb 04bh,0f0h,01eh,05ah,05ah,05ah,05ah,05ah,05ah,05ah,05ah,05ah,05ah,05ah,05ah,05ah	; 384b  K..ZZZZZZZZZZZZZ
	defb 05ah,05ah,05ah,05ah,05ah,05ah,05ah,05ah,05ah,05ah,05ah,05ah,05ah,05ah,05ah,05ah	; 385b  ZZZZZZZZZZZZZZZZ
	defb 05ah,05ah,05ah,05ah,05ah,05ah,05ah,05ah,01eh,078h,0b4h,0b4h,069h,0d2h,0b4h,069h	; 386b  ZZZZZZZZ.x..i..i
	defb 0d2h,0b4h,069h,0f0h,02dh,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; 387b  ..i.-...........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; 388b  ................
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0e1h,00fh,00fh,01eh,0b4h,069h,0d2h	; 389b  ..............i.
	defb 0b4h,069h,0d2h,0b4h,069h,0f0h,01eh,078h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; 38ab  .i..i..x........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; 38bb  ................
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,087h,00fh,00fh,00fh,00fh	; 38cb  ................
	defb 0f0h,0e1h,00fh,00fh,00fh,00fh,01eh,0f0h,02dh,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; 38db  ........-.......
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; 38eb  ................
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,078h,0d2h,0f0h,00fh,00fh,00fh	; 38fb  ..........x.....
	defb 00fh,00fh,078h,0e1h,00fh,00fh,00fh,00fh,01eh,0f0h,01eh,0f0h,0e1h,00fh,00fh,00fh	; 390b  ..x.............
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 391b  ................
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,0b4h,0f0h,0f0h,087h,00fh,00fh,00fh,00fh,00fh	; 392b  ................
	defb 00fh,00fh,00fh,00fh,03ch,0e1h,00fh,00fh,00fh,00fh,03ch,0f0h,02dh,0f0h,00fh,00fh	; 393b  ....<.....<.-...
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 394b  ................
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,078h,0f0h,0c3h,00fh,00fh,00fh,00fh	; 395b  .........x......
	defb 00fh,00fh,00fh,00fh,00fh,00fh,03ch,0f0h,00fh,00fh,00fh,00fh,078h,0f0h,01eh,0c3h	; 396b  ......<.....x...
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 397b  ................
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,03ch,0f0h,00fh,00fh,00fh	; 398b  ...........<....
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,01eh,0f0h,087h,00fh,00fh,00fh,0f0h,0f0h	; 399b  ................
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 39ab  ................
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,078h,0c3h,00fh	; 39bb  .............x..
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,0f0h,0c3h,00fh,00fh,01eh	; 39cb  ................
	defb 0f0h,0f0h,00fh,00fh,078h,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 39db  ....x...........
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,0f0h	; 39eb  ................
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,078h,0f0h,00fh	; 39fb  .............x..
	defb 00fh,078h,0f0h,0f0h,00fh,00fh,0f0h,087h,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 3a0b  .x..............
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 3a1b  ................
	defb 01eh,0c3h,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,01eh	; 3a2b  ................
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,00fh,00fh,078h,087h,00fh,00fh,00fh,00fh,00fh,00fh	; 3a3b  ........x.......
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 3a4b  ................
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 3a5b  ................
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,078h,00fh,00fh,03ch,00fh,00fh,00fh,00fh,00fh	; 3a6b  .......x..<.....
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 3a7b  ................
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 3a8b  ................
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,03ch,00fh,00fh,069h,00fh,00fh,00fh	; 3a9b  .........<..i...
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 3aab  ................
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 3abb  ................
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,01eh,087h,00fh,0e1h,00fh	; 3acb  ................
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 3adb  ................
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 3aeb  ................
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,01eh,0c3h,01eh	; 3afb  ................
	defb 0c3h,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 3b0b  ................
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 3b1b  ................
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,03ch	; 3b2b  ...............<
	defb 0e1h,078h,087h,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 3b3b  .x..............
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 3b4b  ................
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 3b5b  ................
	defb 01eh,0f0h,0d2h,0e1h,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 3b6b  ................
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 3b7b  ................
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 3b8b  ................
	defb 00fh,00fh,03ch,0f0h,0f0h,0c3h,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 3b9b  ..<.............
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 3bab  ................
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 3bbb  ................
	defb 00fh,00fh,00fh,00fh,01eh,0f0h,0f0h,087h,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 3bcb  ................
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 3bdb  ................
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 3beb  ................
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 3bfb  ................
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 3c0b  ................
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 3c1b  ................
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 3c2b  ................
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 3c3b  ................
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 3c4b  ................
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 3c5b  ................
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 3c6b  ................
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 3c7b  ................
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 3c8b  ................
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 3c9b  ................
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 3cab  ................
	defb 00fh,00fh,00fh,00fh	; 3cbb

; ----------------------------------------------------------------------
; DATOS colores_3CBF: Los colores de el tipo 19, uno por caracter
;   0x3cbf..0x3d55  (150 bytes)
DATA_colores_3CBF:
	defb 000h,000h,000h,000h,0b0h,0b0h,0b0h,0b0h,0b0h,0b0h,0b0h,0b0h,0b0h,0b0h,0b0h,0b0h	; 3cbf  ................
	defb 0b0h,0b0h,0b0h,0b0h,0b0h,000h,000h,000h,000h,000h,000h,000h,000h,0a0h,0a0h,0a0h	; 3ccf  ................
	defb 0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,000h	; 3cdf  ................
	defb 000h,000h,0b0h,0b0h,0b0h,0b0h,0b0h,0b0h,070h,070h,070h,070h,070h,070h,070h,070h	; 3cef  ........pppppppp
	defb 070h,070h,070h,070h,070h,070h,070h,070h,070h,070h,070h,0a0h,0a0h,0a0h,0a0h,0a0h	; 3cff  ppppppppppp.....
	defb 0a0h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h	; 3d0f  .PPPPPPPPPPPPPPP
	defb 050h,050h,050h,050h,000h,000h,0b0h,0b0h,0b0h,0b0h,0b0h,0b0h,000h,000h,000h,000h	; 3d1f  PPPP............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,050h,050h,000h,000h,000h,000h,000h,000h	; 3d2f  ........PP......
	defb 000h,000h,0b0h,0b0h,0b0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3d3f  ................
	defb 000h,000h,000h,000h,000h,000h	; 3d4f

; ----------------------------------------------------------------------
; DATOS dibujo_3D55: el tipo 3: 24 por 24 puntos, con su mascara
;   0x3d55..0x3de7  (146 bytes)
DATA_dibujo_3D55:
	defb 006h,018h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3d55  ................
	defb 001h,000h,000h,000h,000h,000h,012h,008h,000h,000h,000h,000h,025h,084h,008h,000h	; 3d65  ............%...
	defb 000h,000h,012h,00dh,084h,000h,000h,000h,00bh,04ah,008h,000h,000h,001h,0a5h,005h	; 3d75  .........J......
	defb 000h,000h,000h,000h,01ah,01ah,008h,000h,000h,000h,03ch,00bh,000h,000h,000h,001h	; 3d85  ..........<.....
	defb 0e1h,0a5h,008h,000h,000h,012h,0b4h,0c3h,084h,000h,001h,03ch,0f0h,0f0h,00ch,000h	; 3d95  ...........<....
	defb 012h,05ah,0f0h,078h,04bh,000h,001h,0b4h,0e1h,0a5h,096h,008h,000h,02dh,0d2h,01eh	; 3da5  .Z.xK........-..
	defb 0a5h,084h,001h,0d2h,0e1h,0a5h,0b4h,008h,012h,04bh,0d2h,078h,00fh,000h,001h,0b4h	; 3db5  .........K.x....
	defb 069h,0c3h,04ah,000h,000h,04bh,087h,01eh,0a5h,000h,001h,087h,078h,03ch,05ah,008h	; 3dc5  i.J..K......x<Z.
	defb 001h,0d2h,078h,03ch,096h,008h,000h,078h,0c3h,012h,0e1h,000h,000h,007h,00ch,001h	; 3dd5  ..x<...x........
	defb 00eh,000h	; 3de5

; ----------------------------------------------------------------------
; DATOS dibujo_3DE7: el tipo 3: 24 por 24 puntos, con su mascara
;   0x3de7..0x3e79  (146 bytes)
DATA_dibujo_3DE7:
	defb 006h,018h,000h,000h,002h,000h,000h,000h,000h,000h,025h,000h,000h,000h,000h,000h	; 3de7  ..........%.....
	defb 002h,008h,008h,000h,000h,000h,009h,085h,084h,000h,000h,001h,096h,04bh,008h,000h	; 3df7  .............K..
	defb 000h,000h,009h,096h,008h,000h,000h,002h,001h,009h,000h,000h,000h,025h,016h,008h	; 3e07  .............%..
	defb 008h,000h,000h,002h,04bh,005h,084h,000h,000h,000h,01eh,04ah,009h,000h,000h,005h	; 3e17  ....K......J....
	defb 0a5h,0a5h,01ah,008h,000h,05ah,0f0h,04bh,087h,000h,001h,02dh,0f0h,0f0h,02dh,000h	; 3e27  .....Z.K...-..-.
	defb 012h,05ah,0e1h,0f0h,0c3h,000h,001h,096h,0d2h,05ah,096h,008h,000h,02dh,0e1h,03ch	; 3e37  .Z.......Z...-.<
	defb 02dh,084h,001h,0d2h,0d2h,05ah,0b4h,008h,012h,04bh,0a5h,0b4h,00fh,000h,001h,0b4h	; 3e47  -....Z...K......
	defb 078h,04bh,04ah,000h,000h,04bh,087h,01eh,0a5h,000h,001h,087h,078h,03ch,05ah,008h	; 3e57  xKJ..K......x<Z.
	defb 001h,0d2h,078h,03ch,096h,008h,000h,078h,0c3h,012h,0e1h,000h,000h,007h,00ch,001h	; 3e67  ..x<...x........
	defb 00eh,000h	; 3e77

; ----------------------------------------------------------------------
; DATOS restos_3E79: Nadie lo lee
;   0x3e79..0x3e7f  (6 bytes)
DATA_restos_3E79:
	defb 001h,001h,000h,001h,001h,000h	; 3e79

; ----------------------------------------------------------------------
; DATOS dibujo_3E7F: el tipo 0: 32 por 16 puntos, con su mascara
;   0x3e7f..0x3f01  (130 bytes)
DATA_dibujo_3E7F:
	defb 008h,010h,084h,000h,000h,000h,008h,000h,000h,000h,04ah,000h,000h,003h,084h,000h	; 3e7f  ..........J.....
	defb 000h,000h,025h,000h,000h,03ch,04ah,000h,000h,000h,012h,008h,003h,0c3h,025h,000h	; 3e8f  ..%..<J.......%.
	defb 000h,000h,001h,084h,03ch,00ch,012h,008h,000h,000h,000h,04bh,0c3h,000h,001h,084h	; 3e9f  ....<......K....
	defb 000h,000h,000h,034h,00ch,000h,000h,04ah,000h,000h,000h,003h,000h,000h,000h,025h	; 3eaf  ...4...J.......%
	defb 007h,002h,000h,000h,000h,000h,000h,03ch,078h,02dh,000h,000h,000h,000h,003h,0e1h	; 3ebf  .......<x-......
	defb 087h,0c2h,000h,000h,000h,000h,03ch,00eh,04ah,00ch,000h,000h,000h,003h,0c3h,000h	; 3ecf  ......<.J.......
	defb 025h,000h,000h,000h,000h,034h,02dh,000h,012h,008h,000h,000h,000h,04bh,012h,008h	; 3edf  %....4-......K..
	defb 001h,084h,000h,000h,000h,004h,001h,084h,000h,04ah,000h,000h,000h,000h,000h,008h	; 3eef  .........J......
	defb 000h,025h	; 3eff

; ----------------------------------------------------------------------
; DATOS dibujo_3F01: el tipo 0: 32 por 8 puntos, con su mascara
;   0x3f01..0x3f43  (66 bytes)
DATA_dibujo_3F01:
	defb 008h,008h,04ah,000h,000h,000h,000h,007h,00eh,004h,025h,000h,000h,000h,001h,078h	; 3f01  ..J.......%....x
	defb 0e1h,04ah,012h,008h,000h,000h,016h,0c3h,03ch,084h,001h,084h,000h,000h,078h,00ch	; 3f11  .J......<.....x.
	defb 003h,008h,000h,04bh,000h,007h,0d2h,087h,008h,002h,000h,034h,00fh,078h,085h,0f0h	; 3f21  ...K.......4.x..
	defb 087h,02dh,000h,003h,0f0h,0c3h,008h,00fh,0f0h,0c2h,000h,000h,00fh,00ch,000h,000h	; 3f31  .-..............
	defb 00fh,00ch	; 3f41

; ----------------------------------------------------------------------
; DATOS dibujo_3F43: el tipo 11: 32 por 32 puntos, con su mascara
;   0x3f43..0x4045  (258 bytes)
DATA_dibujo_3F43:
	defb 008h,020h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,00fh,00fh,008h	; 3f43  . ..............
	defb 000h,000h,000h,000h,01eh,0f0h,0f0h,087h,000h,000h,000h,003h,0e1h,00fh,00fh,078h	; 3f53  ...............x
	defb 00ch,000h,000h,034h,00fh,00fh,0a5h,087h,0c2h,000h,000h,04bh,00fh,05ah,078h,0f0h	; 3f63  ...4.......K.Zx.
	defb 069h,000h,001h,0a5h,02dh,0b4h,0f0h,0f0h,0b4h,008h,012h,01eh,04bh,078h,0d2h,0f0h	; 3f73  i...-.......Kx..
	defb 05ah,084h,012h,00fh,0a5h,0b4h,0a5h,0e1h,096h,084h,025h,00fh,05ah,0f0h,0f0h,0d2h	; 3f83  Z.........%.Z...
	defb 04bh,0c2h,025h,01eh,02dh,0f0h,0d2h,0a5h,0e1h,0c2h,025h,02dh,01eh,078h,0f0h,05ah	; 3f93  K.%.-.....%-.x.Z
	defb 0e1h,0c2h,04bh,01eh,04bh,0b4h,0e1h,0b4h,0d2h,069h,04bh,00fh,0a5h,05ah,05ah,05ah	; 3fa3  ..K.K....iK..ZZZ
	defb 0f0h,069h,04bh,01eh,01eh,02dh,0a5h,0f0h,0f0h,069h,04bh,02dh,0a5h,096h,0d2h,0f0h	; 3fb3  .iK..-...iK-....
	defb 0f0h,069h,04bh,01eh,05ah,01eh,0d2h,0f0h,0f0h,069h,04bh,02dh,02dh,02dh,0a5h,0f0h	; 3fc3  .iK.Z....iK---..
	defb 0f0h,069h,04bh,01eh,04bh,05ah,05ah,078h,0f0h,069h,04bh,02dh,087h,0b4h,0e1h,0a5h	; 3fd3  .iK.KZZx.iK-....
	defb 0d2h,069h,025h,01eh,01eh,05ah,0f0h,05ah,0e1h,0c2h,025h,00fh,02dh,0f0h,0b4h,0a5h	; 3fe3  .i%..Z.Z..%.-...
	defb 0e1h,0c2h,025h,00fh,05ah,078h,0d2h,0d2h,04bh,0c2h,012h,00fh,0a5h,0f0h,0f0h,0e1h	; 3ff3  ..%.Zx..K.......
	defb 096h,084h,012h,01eh,01eh,078h,078h,0f0h,05ah,084h,001h,0a5h,087h,0f0h,0f0h,078h	; 4003  .....xx.Z......x
	defb 0b4h,008h,000h,04bh,05ah,05ah,0f0h,0e1h,069h,000h,000h,034h,00fh,02dh,0b4h,01eh	; 4013  ...KZZ..i..4.-..
	defb 0c2h,000h,000h,003h,0e1h,00fh,00fh,078h,00ch,000h,000h,000h,01eh,0f0h,0f0h,087h	; 4023  .......x........
	defb 000h,000h,000h,000h,001h,00fh,00fh,008h,000h,000h,000h,000h,000h,000h,000h,000h	; 4033  ................
	defb 000h,000h	; 4043

; ----------------------------------------------------------------------
; DATOS dibujo_4045: el tipo 12: 24 por 8 puntos, con su mascara
;   0x4045..0x4077  (50 bytes)
DATA_dibujo_4045:
	defb 006h,008h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4045  ................
	defb 001h,000h,000h,000h,000h,000h,012h,008h,000h,000h,000h,000h,025h,084h,000h,000h	; 4055  ............%...
	defb 000h,000h,012h,008h,000h,000h,000h,000h,001h,000h,000h,000h,000h,000h,000h,000h	; 4065  ................
	defb 000h,000h	; 4075

; ----------------------------------------------------------------------
; DATOS dibujo_4077: el tipo 12: 24 por 8 puntos, con su mascara
;   0x4077..0x40a9  (50 bytes)
DATA_dibujo_4077:
	defb 006h,008h,000h,000h,001h,000h,000h,000h,000h,000h,012h,008h,000h,000h,000h,000h	; 4077  ................
	defb 012h,008h,000h,000h,000h,007h,01eh,00fh,00eh,000h,000h,078h,0e1h,0f0h,0e1h,000h	; 4087  ...........x....
	defb 000h,007h,01eh,00fh,00eh,000h,000h,000h,012h,008h,000h,000h,000h,000h,001h,000h	; 4097  ................
	defb 000h,000h	; 40a7

; ----------------------------------------------------------------------
; DATOS dibujo_40A9: el tipo 12: 24 por 8 puntos, con su mascara
;   0x40a9..0x40db  (50 bytes)
DATA_dibujo_40A9:
	defb 006h,008h,000h,000h,001h,000h,000h,000h,000h,000h,012h,008h,000h,000h,000h,000h	; 40a9  ................
	defb 012h,008h,000h,000h,007h,00fh,01eh,00fh,00fh,00eh,078h,0f0h,0e1h,0f0h,0f0h,0e1h	; 40b9  ..........x.....
	defb 007h,00fh,01eh,00fh,00fh,00eh,000h,000h,012h,008h,000h,000h,000h,000h,001h,000h	; 40c9  ................
	defb 000h,000h	; 40d9

; ----------------------------------------------------------------------
; DATOS dibujo_40DB: el tipo 15: 12 por 8 puntos, con su mascara
;   0x40db..0x40f5  (26 bytes)
DATA_dibujo_40DB:
	defb 003h,008h,000h,00eh,000h,001h,0e1h,00bh,012h,0b4h,0b4h,034h,00bh,0d2h,003h,000h	; 40db  ...........4....
	defb 02dh,000h,000h,012h,000h,000h,012h,000h,000h,001h	; 40eb  -.........

; ----------------------------------------------------------------------
; DATOS dibujo_40F5: el tipo 15: 12 por 8 puntos, con su mascara
;   0x40f5..0x410f  (26 bytes)
DATA_dibujo_40F5:
	defb 003h,008h,000h,000h,000h,000h,000h,003h,003h,00fh,03ch,034h,0f0h,0d2h,003h,00fh	; 40f5  ..........<4....
	defb 02dh,000h,000h,012h,000h,000h,012h,000h,000h,001h	; 4105  -.........

; ----------------------------------------------------------------------
; DATOS dibujo_410F: el tipo 15: 12 por 8 puntos, con su mascara
;   0x410f..0x4129  (26 bytes)
DATA_dibujo_410F:
	defb 003h,008h,000h,000h,000h,000h,000h,003h,000h,003h,03ch,000h,03ch,0d2h,001h,0e1h	; 410f  ..........<.<...
	defb 02dh,012h,086h,012h,025h,008h,012h,002h,000h,001h	; 411f  -...%.....

; ----------------------------------------------------------------------
; DATOS dibujo_4129: el tipo 15: 16 por 16 puntos, con su mascara
;   0x4129..0x416b  (66 bytes)
DATA_dibujo_4129:
	defb 004h,010h,000h,000h,000h,000h,000h,000h,000h,000h,000h,007h,000h,000h,001h,078h	; 4129  ...............x
	defb 00ch,000h,012h,0f0h,0c3h,003h,034h,0f0h,0f0h,03ch,034h,0c3h,0f0h,0d2h,012h,00ch	; 4139  ......4..<4.....
	defb 03ch,0a5h,001h,000h,003h,0d2h,000h,000h,000h,03ch,000h,000h,000h,012h,000h,000h	; 4149  <........<......
	defb 000h,012h,000h,000h,000h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4159  ................
	defb 000h,000h	; 4169

; ----------------------------------------------------------------------
; DATOS dibujo_416B: el tipo 15: 16 por 16 puntos, con su mascara
;   0x416b..0x41ad  (66 bytes)
DATA_dibujo_416B:
	defb 004h,010h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 416b  ................
	defb 000h,000h,000h,000h,000h,003h,000h,000h,000h,034h,000h,003h,00fh,05ah,003h,03ch	; 417b  .........4...Z.<
	defb 0f0h,0a5h,034h,0f0h,00fh,05ah,003h,00fh,000h,034h,000h,000h,000h,012h,000h,000h	; 418b  ..4..Z...4......
	defb 000h,012h,000h,000h,000h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 419b  ................
	defb 000h,000h	; 41ab

; ----------------------------------------------------------------------
; DATOS dibujo_41AD: el tipo 15: 16 por 16 puntos, con su mascara
;   0x41ad..0x41ef  (66 bytes)
DATA_dibujo_41AD:
	defb 004h,010h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 41ad  ................
	defb 000h,000h,000h,000h,000h,003h,000h,000h,000h,034h,000h,000h,00fh,05ah,000h,003h	; 41bd  .........4...Z..
	defb 0f0h,0a5h,000h,03ch,0e1h,05ah,001h,0f0h,086h,034h,012h,0f0h,008h,012h,034h,0e1h	; 41cd  ...<.Z...4....4.
	defb 000h,012h,034h,0c2h,000h,001h,034h,084h,000h,000h,012h,008h,000h,000h,001h,000h	; 41dd  ..4...4.........
	defb 000h,000h	; 41ed

; ----------------------------------------------------------------------
; DATOS dibujo_41EF: el tipo 15: 20 por 16 puntos, con su mascara
;   0x41ef..0x4241  (82 bytes)
DATA_dibujo_41EF:
	defb 005h,010h,000h,003h,000h,000h,000h,000h,034h,086h,000h,000h,000h,078h,0e1h,008h	; 41ef  ........4....x..
	defb 000h,001h,0f0h,0f0h,084h,003h,012h,0f0h,0f0h,0c3h,034h,034h,0e1h,01eh,0f0h,05ah	; 41ff  ..........44...Z
	defb 034h,086h,001h,078h,0a5h,012h,008h,000h,007h,0c3h,001h,000h,000h,000h,05ah,000h	; 420f  4..x..........Z.
	defb 000h,000h,000h,034h,000h,000h,000h,000h,034h,000h,000h,000h,000h,034h,000h,000h	; 421f  ...4....4....4..
	defb 000h,000h,012h,000h,000h,000h,000h,001h,000h,000h,000h,000h,000h,000h,000h,000h	; 422f  ................
	defb 000h,000h	; 423f

; ----------------------------------------------------------------------
; DATOS dibujo_4241: el tipo 15: 20 por 16 puntos, con su mascara
;   0x4241..0x4293  (82 bytes)
DATA_dibujo_4241:
	defb 005h,010h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4241  ................
	defb 000h,000h,000h,000h,000h,003h,000h,000h,000h,000h,034h,000h,007h,00fh,00fh,05ah	; 4251  ..........4....Z
	defb 001h,078h,0f0h,0f0h,0a5h,012h,0c3h,00fh,01eh,0c3h,034h,00ch,000h,001h,05ah,003h	; 4261  .x........4...Z.
	defb 000h,000h,000h,034h,000h,000h,000h,000h,034h,000h,000h,000h,000h,034h,000h,000h	; 4271  ...4....4....4..
	defb 000h,000h,012h,000h,000h,000h,000h,001h,000h,000h,000h,000h,000h,000h,000h,000h	; 4281  ................
	defb 000h,000h	; 4291

; ----------------------------------------------------------------------
; DATOS dibujo_4293: el tipo 15: 20 por 16 puntos, con su mascara
;   0x4293..0x42e5  (82 bytes)
DATA_dibujo_4293:
	defb 005h,010h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4293  ................
	defb 000h,000h,000h,000h,000h,003h,000h,000h,000h,000h,034h,000h,000h,000h,000h,05ah	; 42a3  ..........4....Z
	defb 000h,000h,001h,00fh,02dh,000h,001h,01eh,0f0h,0c3h,000h,016h,0f0h,0e1h,05ah,000h	; 42b3  ....-.........Z.
	defb 078h,0f0h,086h,034h,001h,0f0h,0e1h,008h,034h,012h,0f0h,086h,000h,034h,012h,0e1h	; 42c3  x..4....4....4..
	defb 008h,000h,012h,012h,0c2h,000h,000h,001h,001h,084h,000h,000h,000h,000h,008h,000h	; 42d3  ................
	defb 000h,000h	; 42e3

; ----------------------------------------------------------------------
; DATOS dibujo_42E5: el tipo 15: 12 por 8 puntos, con su mascara
;   0x42e5..0x42ff  (26 bytes)
DATA_dibujo_42E5:
	defb 003h,008h,000h,00eh,000h,001h,0e1h,00bh,012h,0b4h,0b4h,034h,00bh,0f0h,003h,000h	; 42e5  ...........4....
	defb 03ch,000h,000h,003h,000h,000h,012h,000h,000h,001h	; 42f5  <.........

; ----------------------------------------------------------------------
; DATOS dibujo_42FF: el tipo 15: 12 por 8 puntos, con su mascara
;   0x42ff..0x4319  (26 bytes)
DATA_dibujo_42FF:
	defb 003h,008h,000h,000h,000h,000h,000h,003h,003h,00fh,03ch,034h,0f0h,0f0h,003h,00fh	; 42ff  ..........<4....
	defb 03ch,000h,000h,003h,000h,000h,012h,000h,000h,001h	; 430f  <.........

; ----------------------------------------------------------------------
; DATOS dibujo_4319: el tipo 15: 12 por 8 puntos, con su mascara
;   0x4319..0x4333  (26 bytes)
DATA_dibujo_4319:
	defb 003h,008h,000h,000h,000h,000h,000h,003h,000h,003h,03ch,000h,03ch,0f0h,001h,0e1h	; 4319  ..........<.<...
	defb 03ch,012h,086h,003h,025h,008h,012h,002h,000h,001h	; 4329  <...%.....

; ----------------------------------------------------------------------
; DATOS dibujo_4333: el tipo 15: 16 por 16 puntos, con su mascara
;   0x4333..0x4375  (66 bytes)
DATA_dibujo_4333:
	defb 004h,010h,000h,000h,000h,000h,000h,000h,000h,000h,000h,007h,000h,000h,001h,078h	; 4333  ...............x
	defb 00ch,000h,012h,0f0h,0c3h,003h,034h,0f0h,0f0h,03ch,034h,0c3h,0f0h,0f0h,012h,00ch	; 4343  ......4..<4.....
	defb 03ch,0f0h,001h,000h,003h,0f0h,000h,000h,000h,03ch,000h,000h,000h,003h,000h,000h	; 4353  <........<......
	defb 000h,012h,000h,000h,000h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4363  ................
	defb 000h,000h	; 4373

; ----------------------------------------------------------------------
; DATOS dibujo_4375: el tipo 15: 16 por 16 puntos, con su mascara
;   0x4375..0x43b7  (66 bytes)
DATA_dibujo_4375:
	defb 004h,010h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4375  ................
	defb 000h,000h,000h,000h,000h,003h,000h,000h,000h,034h,000h,003h,00fh,078h,003h,03ch	; 4385  .........4...x.<
	defb 0f0h,0f0h,034h,0f0h,00fh,078h,003h,00fh,000h,034h,000h,000h,000h,003h,000h,000h	; 4395  ..4..x...4......
	defb 000h,012h,000h,000h,000h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 43a5  ................
	defb 000h,000h	; 43b5

; ----------------------------------------------------------------------
; DATOS dibujo_43B7: el tipo 15: 16 por 16 puntos, con su mascara
;   0x43b7..0x43f9  (66 bytes)
DATA_dibujo_43B7:
	defb 004h,010h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 43b7  ................
	defb 000h,000h,000h,000h,000h,003h,000h,000h,000h,034h,000h,000h,00fh,078h,000h,003h	; 43c7  .........4...x..
	defb 0f0h,0f0h,000h,03ch,0f0h,078h,001h,0f0h,0c3h,034h,012h,0f0h,00ch,003h,034h,0e1h	; 43d7  ...<.x...4....4.
	defb 000h,012h,034h,0c2h,000h,001h,034h,084h,000h,000h,012h,008h,000h,000h,001h,000h	; 43e7  ..4...4.........
	defb 000h,000h	; 43f7

; ----------------------------------------------------------------------
; DATOS dibujo_43F9: el tipo 15: 20 por 16 puntos, con su mascara
;   0x43f9..0x444b  (82 bytes)
DATA_dibujo_43F9:
	defb 005h,010h,000h,003h,008h,000h,000h,000h,034h,086h,000h,000h,000h,078h,0e1h,008h	; 43f9  ........4....x..
	defb 000h,001h,0f0h,0f0h,084h,003h,012h,0f0h,0f0h,0c3h,034h,034h,0e1h,01eh,0f0h,078h	; 4409  ..........44...x
	defb 034h,086h,001h,078h,0f0h,012h,008h,000h,007h,0f0h,001h,000h,000h,000h,078h,000h	; 4419  4..x..........x.
	defb 000h,000h,000h,034h,000h,000h,000h,000h,007h,000h,000h,000h,000h,034h,000h,000h	; 4429  ...4.........4..
	defb 000h,000h,012h,000h,000h,000h,000h,001h,000h,000h,000h,000h,000h,000h,000h,000h	; 4439  ................
	defb 000h,000h	; 4449

; ----------------------------------------------------------------------
; DATOS dibujo_444B: el tipo 15: 20 por 16 puntos, con su mascara
;   0x444b..0x449d  (82 bytes)
DATA_dibujo_444B:
	defb 005h,010h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 444b  ................
	defb 000h,000h,000h,000h,000h,003h,000h,000h,000h,000h,034h,000h,007h,00fh,00fh,078h	; 445b  ..........4....x
	defb 001h,078h,0f0h,0f0h,0f0h,012h,0c3h,00fh,01eh,0f0h,034h,00ch,000h,001h,078h,003h	; 446b  .x........4...x.
	defb 000h,000h,000h,034h,000h,000h,000h,000h,007h,000h,000h,000h,000h,034h,000h,000h	; 447b  ...4.........4..
	defb 000h,000h,012h,000h,000h,000h,000h,001h,000h,000h,000h,000h,000h,000h,000h,000h	; 448b  ................
	defb 000h,000h	; 449b

; ----------------------------------------------------------------------
; DATOS dibujo_449D: el tipo 15: 20 por 16 puntos, con su mascara
;   0x449d..0x44ef  (82 bytes)
DATA_dibujo_449D:
	defb 005h,010h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 449d  ................
	defb 000h,000h,000h,000h,000h,003h,000h,000h,000h,000h,034h,000h,000h,000h,000h,078h	; 44ad  ..........4....x
	defb 000h,000h,001h,00fh,0f0h,000h,001h,01eh,0f0h,0f0h,000h,016h,0f0h,0e1h,078h,000h	; 44bd  ..............x.
	defb 078h,0f0h,086h,034h,001h,0f0h,0e1h,008h,007h,012h,0f0h,086h,000h,034h,012h,0e1h	; 44cd  x..4.........4..
	defb 008h,000h,012h,012h,0c2h,000h,000h,001h,001h,084h,000h,000h,000h,000h,008h,000h	; 44dd  ................
	defb 000h,000h	; 44ed

; ----------------------------------------------------------------------
; DATOS dibujo_44EF: el tipo 19: 32 por 40 puntos, con su mascara
;   0x44ef..0x4631  (322 bytes)
DATA_dibujo_44EF:
	defb 008h,028h,000h,000h,000h,004h,008h,000h,000h,000h,000h,000h,003h,00fh,00eh,000h	; 44ef  .(..............
	defb 000h,000h,000h,000h,00fh,04bh,087h,008h,000h,000h,000h,001h,03ch,0f0h,0e1h,00ch	; 44ff  .....K......<...
	defb 000h,000h,000h,003h,0d2h,0f0h,0f0h,087h,000h,000h,000h,016h,0f0h,0f0h,0b4h,0c3h	; 450f  ................
	defb 008h,000h,000h,03ch,0f0h,0f0h,05ah,0d2h,00ch,000h,000h,016h,0f0h,05ah,0a5h,069h	; 451f  ...<..Z......Z.i
	defb 008h,000h,000h,03ch,0e1h,0a5h,078h,087h,000h,000h,001h,078h,0d2h,0f0h,0b4h,00eh	; 452f  ...<..x....x....
	defb 000h,000h,000h,03ch,0d2h,0f0h,0f0h,086h,000h,000h,001h,069h,0e1h,078h,0f0h,00ch	; 453f  ...<.......i.x..
	defb 000h,000h,003h,0d2h,096h,0f0h,0c3h,00ch,000h,000h,001h,02dh,05ah,0b4h,0e1h,086h	; 454f  ...........-Z...
	defb 000h,000h,003h,0d2h,0e1h,0c3h,01eh,04bh,000h,000h,016h,0f0h,078h,03ch,0d2h,04bh	; 455f  .......K....x<.K
	defb 000h,000h,03ch,0f0h,0f0h,0c3h,03ch,04bh,001h,00ch,007h,0f0h,0f0h,0f0h,0e1h,0c3h	; 456f  ..<...<K........
	defb 003h,00eh,03ch,03ch,0b4h,0f0h,096h,0a5h,01eh,0c3h,05ah,0d2h,078h,0f0h,05ah,069h	; 457f  ..<<......Z.x.Zi
	defb 03ch,0c3h,03ch,0e1h,078h,0e1h,0e1h,0e1h,0b4h,0c3h,05ah,0e1h,0b4h,0d2h,05ah,078h	; 458f  <.<.x.....Z...Zx
	defb 0b4h,0c3h,03ch,0d2h,05ah,03ch,03ch,078h,0d2h,086h,078h,0e1h,087h,0e1h,0f0h,03ch	; 459f  ..<.Z<<x..x....<
	defb 00fh,00ch,02dh,0e1h,078h,05ah,0e1h,087h,00dh,008h,016h,0f0h,0a5h,0a5h,0b4h,0c3h	; 45af  ..-.xZ..........
	defb 000h,000h,003h,0f0h,05ah,0b4h,0f0h,0c3h,000h,000h,003h,0f0h,0d2h,0b4h,0f0h,0a5h	; 45bf  ....Z...........
	defb 008h,000h,001h,078h,0b4h,069h,0e1h,0c3h,000h,000h,000h,00fh,04bh,0d2h,05ah,00eh	; 45cf  ...x.i......K.Z.
	defb 000h,000h,000h,007h,01eh,03ch,0b4h,0c3h,000h,000h,000h,001h,02dh,0c3h,0f0h,0c3h	; 45df  .....<......-...
	defb 008h,000h,000h,003h,078h,02dh,078h,03ch,00ch,000h,000h,016h,0b4h,0c3h,00fh,0e1h	; 45ef  ....x-x<........
	defb 00eh,000h,000h,03ch,0f0h,087h,03ch,0d2h,0c3h,000h,000h,03ch,0f0h,02dh,01eh,0f0h	; 45ff  ...<..<....<.-..
	defb 0c3h,000h,000h,016h,0f0h,0e1h,03ch,0f0h,086h,000h,000h,003h,078h,0c3h,016h,0f0h	; 460f  ......<.....x...
	defb 00ch,000h,000h,001h,00fh,00eh,03ch,0c3h,008h,000h,000h,000h,007h,00ch,007h,00fh	; 461f  ......<.........
	defb 000h,000h	; 462f

; ----------------------------------------------------------------------
; DATOS dibujo_4631: el tipo 19: 32 por 40 puntos, con su mascara
;   0x4631..0x4773  (322 bytes)
DATA_dibujo_4631:
	defb 008h,028h,000h,000h,003h,00fh,00eh,000h,000h,000h,000h,000h,00fh,087h,087h,008h	; 4631  .(..............
	defb 000h,000h,000h,001h,03ch,0f0h,0e1h,00ch,000h,000h,000h,003h,0d2h,0f0h,0f0h,087h	; 4641  ....<...........
	defb 000h,000h,000h,016h,0f0h,0f0h,0b4h,0c3h,008h,000h,000h,03ch,0f0h,0f0h,05ah,0d2h	; 4651  ...........<..Z.
	defb 00ch,000h,000h,016h,0f0h,05ah,0a5h,069h,008h,000h,000h,03ch,0e1h,0a5h,078h,087h	; 4661  .....Z.i...<..x.
	defb 000h,000h,001h,078h,0d2h,0f0h,0b4h,00eh,000h,000h,000h,03ch,0d2h,0f0h,0f0h,086h	; 4671  ...x.......<....
	defb 000h,000h,000h,02dh,0e1h,078h,0f0h,00ch,000h,000h,000h,00fh,096h,0f0h,0c3h,00ch	; 4681  ...-.x..........
	defb 000h,000h,001h,03ch,05ah,0b4h,0e1h,086h,000h,000h,003h,0f0h,0a5h,0c3h,01eh,04bh	; 4691  ...<Z..........K
	defb 000h,000h,016h,0f0h,0f0h,03ch,0d2h,04bh,000h,000h,003h,0f0h,0d2h,0c3h,03ch,04bh	; 46a1  .....<.K......<K
	defb 000h,000h,001h,03ch,0f0h,0f0h,0e1h,0c3h,000h,000h,001h,04bh,05ah,0f0h,096h,0a5h	; 46b1  ...<.......KZ...
	defb 00bh,000h,003h,0b4h,096h,078h,05ah,069h,00fh,008h,001h,078h,0a5h,0e1h,0e1h,0d2h	; 46c1  .....xZi...x....
	defb 0b4h,00ch,003h,0b4h,01eh,01eh,05ah,078h,078h,00ch,003h,0f0h,087h,069h,0b4h,03ch	; 46d1  ......Zxx....i.<
	defb 078h,00ch,001h,05ah,0b4h,096h,0e1h,087h,0f0h,00ch,000h,03ch,0f0h,04bh,0b4h,0c3h	; 46e1  x..Z.......<.K..
	defb 069h,008h,000h,016h,0f0h,0d2h,0f0h,086h,00fh,000h,000h,02dh,0f0h,0d2h,0f0h,0c3h	; 46f1  i..........-....
	defb 006h,000h,000h,016h,078h,0b4h,0b4h,0a5h,008h,000h,000h,003h,087h,01eh,05ah,00fh	; 4701  ....x.........Z.
	defb 000h,000h,000h,001h,01eh,069h,069h,086h,000h,000h,000h,000h,00bh,0f0h,078h,00ch	; 4711  .....ii.......x.
	defb 000h,000h,000h,000h,016h,069h,0c3h,086h,000h,000h,000h,000h,02dh,05ah,03ch,00ch	; 4721  .....i......-Z<.
	defb 000h,000h,000h,001h,03ch,0a5h,0e1h,086h,000h,000h,000h,003h,0f0h,0e1h,0d2h,04bh	; 4731  ....<..........K
	defb 000h,000h,000h,003h,078h,0d2h,078h,0e1h,008h,000h,000h,016h,0e1h,0a5h,0f0h,0e1h	; 4741  ....x.x.........
	defb 008h,000h,000h,003h,0d2h,0f0h,078h,0c3h,000h,000h,000h,016h,0f0h,0f0h,00fh,00eh	; 4751  ......x.........
	defb 000h,000h,000h,003h,0f0h,0e1h,00fh,00ch,000h,000h,000h,001h,00fh,00fh,000h,000h	; 4761  ................
	defb 000h,000h	; 4771

; ----------------------------------------------------------------------
; DATOS dibujo_4773: el tipo 19: 32 por 40 puntos, con su mascara
;   0x4773..0x48b5  (322 bytes)
DATA_dibujo_4773:
	defb 008h,028h,000h,000h,000h,008h,008h,000h,000h,000h,000h,000h,003h,00fh,00eh,000h	; 4773  .(..............
	defb 000h,000h,000h,000h,00fh,087h,087h,008h,000h,000h,000h,001h,03ch,0f0h,0e1h,00ch	; 4783  ............<...
	defb 000h,000h,000h,003h,0d2h,0f0h,0f0h,087h,000h,000h,000h,016h,0f0h,0f0h,0b4h,0c3h	; 4793  ................
	defb 008h,000h,000h,03ch,0f0h,0f0h,05ah,0d2h,00ch,000h,000h,016h,0f0h,05ah,0a5h,069h	; 47a3  ...<..Z......Z.i
	defb 008h,000h,000h,03ch,0e1h,0a5h,078h,087h,000h,000h,000h,03ch,0d2h,0f0h,0b4h,00eh	; 47b3  ...<..x....<....
	defb 000h,000h,001h,078h,0d2h,0f0h,0f0h,086h,000h,000h,000h,03ch,0a5h,078h,0f0h,00ch	; 47c3  ...x.......<.x..
	defb 000h,000h,001h,05ah,01eh,0f0h,0c3h,00ch,000h,000h,000h,00fh,0d2h,0b4h,0e1h,086h	; 47d3  ...Z............
	defb 000h,000h,000h,03ch,069h,0c3h,01eh,04bh,000h,000h,001h,078h,0d2h,03ch,0d2h,04bh	; 47e3  ...<i..K...x.<.K
	defb 000h,000h,003h,0f0h,0f0h,0c3h,03ch,04bh,000h,000h,001h,078h,0e1h,0f0h,0e1h,0a5h	; 47f3  ......<K...x....
	defb 008h,000h,003h,087h,0e1h,0f0h,0c3h,0a5h,008h,000h,003h,0f0h,01eh,0f0h,0a5h,02dh	; 4803  ...............-
	defb 008h,000h,003h,0b4h,0d2h,0c3h,078h,04bh,000h,000h,001h,078h,087h,0b4h,02dh,069h	; 4813  ......xK...x..-i
	defb 00ch,000h,000h,03ch,0f0h,069h,0d2h,078h,00eh,000h,001h,05ah,0f0h,0f0h,0d2h,0a5h	; 4823  ...<.i.x...Z....
	defb 0c3h,000h,000h,02dh,0b4h,0f0h,0d2h,096h,0c3h,000h,000h,007h,00fh,078h,0b4h,05ah	; 4833  ...-.........x.Z
	defb 0c3h,000h,000h,003h,0f0h,087h,078h,0a5h,086h,000h,000h,016h,087h,078h,0e1h,0c3h	; 4843  ......x......x..
	defb 00ch,000h,000h,03ch,078h,078h,05ah,00eh,008h,000h,000h,007h,02dh,0a5h,03ch,0c3h	; 4853  ...<xxZ.....-.<.
	defb 000h,000h,000h,003h,01eh,0d2h,05ah,0c3h,008h,000h,000h,003h,069h,0e1h,02dh,096h	; 4863  ......Z.....i.-.
	defb 00fh,000h,000h,016h,078h,0c3h,016h,078h,087h,008h,001h,02dh,096h,086h,003h,0f0h	; 4873  ....x..x...-....
	defb 078h,00ch,003h,078h,0e1h,00ch,003h,0f0h,0f0h,086h,016h,0b4h,04bh,008h,001h,078h	; 4883  x..x........K..x
	defb 0f0h,086h,02dh,0e1h,0e1h,008h,003h,0b4h,0f0h,00ch,03ch,0f0h,0f0h,00ch,001h,078h	; 4893  ..-.......<....x
	defb 0c3h,008h,016h,0f0h,0e1h,008h,000h,00fh,00fh,000h,003h,00fh,00fh,000h,000h,007h	; 48a3  ................
	defb 00ch,000h	; 48b3

; ----------------------------------------------------------------------
; DATOS dibujo_48B5: el tipo 19: 32 por 40 puntos, con su mascara
;   0x48b5..0x49f7  (322 bytes)
DATA_dibujo_48B5:
	defb 008h,028h,000h,000h,003h,007h,006h,004h,000h,000h,000h,000h,025h,03ch,04bh,00eh	; 48b5  .(..........%<K.
	defb 007h,008h,000h,000h,01eh,0d2h,0f0h,04bh,00fh,00ch,000h,001h,078h,0f0h,0f0h,0a5h	; 48c5  .......K....x...
	defb 03ch,086h,000h,001h,0f0h,0f0h,0f0h,0e1h,0d2h,0c3h,000h,003h,0f0h,0f0h,0f0h,0d2h	; 48d5  <...............
	defb 078h,0c3h,000h,016h,078h,0f0h,0f0h,0f0h,078h,086h,000h,003h,0f0h,0f0h,0f0h,0e1h	; 48e5  x...x...x.......
	defb 03ch,00eh,000h,016h,0f0h,0f0h,0f0h,0f0h,078h,086h,000h,016h,078h,0f0h,0f0h,0d2h	; 48f5  <.......x...x...
	defb 078h,04bh,000h,003h,0f0h,0f0h,0f0h,0e1h,03ch,0c3h,000h,003h,078h,0f0h,0e1h,0c3h	; 4905  xK......<...x...
	defb 0d2h,0c3h,000h,016h,0a5h,0f0h,0f0h,03ch,0f0h,04bh,000h,03ch,0d2h,03ch,04bh,0d2h	; 4915  .......<.K.<.<K.
	defb 0f0h,086h,001h,078h,0a5h,0c3h,0b4h,0e1h,0d2h,00ch,000h,03ch,0f0h,0f0h,0e1h,0e1h	; 4925  ...x.......<....
	defb 069h,008h,001h,04bh,0b4h,0e1h,0f0h,0e1h,087h,000h,003h,0b4h,05ah,0f0h,0f0h,078h	; 4935  i..K........Z..x
	defb 00eh,000h,003h,078h,02dh,0f0h,0f0h,0e1h,008h,000h,003h,0b4h,05ah,069h,0f0h,0c3h	; 4945  ...x-.......Zi..
	defb 000h,000h,001h,069h,069h,0b4h,0f0h,0e1h,008h,000h,003h,0f0h,078h,05ah,0f0h,0c3h	; 4955  ...ii.......xZ..
	defb 000h,000h,003h,0f0h,03ch,0a5h,0f0h,00fh,000h,000h,016h,0d2h,069h,0d2h,069h,0e1h	; 4965  ....<.......i.i.
	defb 008h,000h,016h,0e1h,0f0h,0e1h,096h,0d2h,00ch,000h,003h,0d2h,0e1h,0d2h,03ch,096h	; 4975  ..............<.
	defb 084h,000h,001h,00fh,078h,0e1h,0b4h,03ch,084h,000h,000h,007h,0b4h,0d2h,0c3h,078h	; 4985  ....x..<.......x
	defb 00ch,000h,000h,003h,0c3h,0e1h,05ah,00fh,008h,000h,000h,016h,069h,02dh,0a5h,0c3h	; 4995  ......Z.....i-..
	defb 000h,000h,000h,034h,0f0h,00fh,078h,087h,000h,000h,000h,01eh,03ch,00ch,02dh,04bh	; 49a5  ...4..x.....<.-K
	defb 000h,000h,001h,069h,0c3h,009h,05ah,087h,000h,000h,000h,03ch,0e1h,009h,078h,0e1h	; 49b5  ...i..Z....<..x.
	defb 008h,000h,001h,078h,0d2h,00ch,03ch,0d2h,00ch,000h,003h,0b4h,0f0h,087h,078h,0f0h	; 49c5  ...x..<.......x.
	defb 086h,000h,003h,078h,0f0h,087h,0f0h,0f0h,086h,000h,003h,0a5h,0f0h,00fh,0b4h,0f0h	; 49d5  ...x............
	defb 00ch,000h,001h,05ah,069h,009h,05ah,069h,008h,000h,000h,00fh,00fh,000h,00fh,00fh	; 49e5  ...Zi.Zi........
	defb 000h,000h	; 49f5

; ----------------------------------------------------------------------
; DATOS dibujo_49F7: el tipo 19: 16 por 17 puntos, con su mascara
;   0x49f7..0x4a3d  (70 bytes)
DATA_dibujo_49F7:
	defb 004h,011h,000h,007h,00eh,000h,001h,078h,0e1h,008h,012h,096h,096h,084h,025h,0e1h	; 49f7  .......x......%.
	defb 078h,04ah,04bh,03ch,0c3h,069h,02dh,05ah,0a5h,069h,05ah,01eh,087h,0e1h,025h,0e1h	; 4a07  xJK<.i-Z.iZ...%.
	defb 078h,0c2h,012h,05ah,0b4h,084h,001h,0f0h,0f0h,008h,001h,0a5h,096h,008h,001h,01eh	; 4a17  x..Z............
	defb 02dh,008h,000h,078h,0e1h,000h,000h,007h,00eh,000h,000h,000h,000h,000h,000h,000h	; 4a27  -..x............
	defb 000h,000h,000h,000h,000h,000h	; 4a37

; ----------------------------------------------------------------------
; DATOS dibujo_4A3D: el tipo 19: 16 por 17 puntos, con su mascara
;   0x4a3d..0x4a83  (70 bytes)
DATA_dibujo_4A3D:
	defb 004h,011h,000h,00eh,003h,000h,001h,0e1h,034h,008h,012h,0f0h,069h,084h,034h,0f0h	; 4a3d  ........4...i.4.
	defb 096h,0c2h,034h,0f0h,03ch,0c2h,034h,0e1h,078h,0c2h,034h,0f0h,03ch,0c2h,012h,0f0h	; 4a4d  ..4.<.4.x.4.<...
	defb 087h,084h,012h,0f0h,01eh,084h,001h,0c3h,078h,008h,001h,01eh,0e1h,000h,000h,078h	; 4a5d  ........x......x
	defb 0c2h,000h,000h,034h,084h,000h,000h,012h,008h,000h,000h,001h,000h,000h,000h,000h	; 4a6d  ...4............
	defb 000h,000h,000h,000h,000h,000h	; 4a7d

; ----------------------------------------------------------------------
; DATOS dibujo_4A83: el tipo 19: 16 por 17 puntos, con su mascara
;   0x4a83..0x4ac9  (70 bytes)
DATA_dibujo_4A83:
	defb 004h,011h,000h,000h,007h,008h,000h,000h,05ah,084h,000h,001h,0c3h,0c2h,000h,001h	; 4a83  ........Z.......
	defb 0f0h,00eh,000h,001h,0f0h,0c2h,000h,001h,0d2h,084h,000h,001h,0e1h,008h,000h,000h	; 4a93  ................
	defb 069h,000h,000h,00ch,05ah,008h,001h,0c3h,034h,008h,012h,078h,02dh,008h,025h,0b4h	; 4aa3  i...Z...4..x-.%.
	defb 0f0h,008h,034h,01ah,0a5h,000h,025h,009h,00eh,000h,034h,008h,000h,000h,012h,008h	; 4ab3  ..4...%...4.....
	defb 000h,000h,001h,000h,000h,000h	; 4ac3

; ----------------------------------------------------------------------
; DATOS dibujo_4AC9: el tipo 19: 16 por 17 puntos, con su mascara
;   0x4ac9..0x4b0f  (70 bytes)
DATA_dibujo_4AC9:
	defb 004h,011h,000h,004h,000h,000h,000h,04ah,000h,008h,000h,04ah,001h,084h,001h,0e1h	; 4ac9  .......J...J....
	defb 001h,084h,001h,0e1h,012h,0c2h,012h,0f0h,01ah,0c2h,012h,0f0h,03ch,0e1h,034h,0f0h	; 4ad9  ............<.4.
	defb 0b4h,0e1h,034h,0b4h,0f0h,0e1h,078h,01ah,0f0h,0c2h,069h,001h,0f0h,084h,04ah,000h	; 4ae9  ..4...x...i...J.
	defb 078h,008h,004h,000h,025h,000h,000h,000h,002h,000h,000h,000h,000h,000h,000h,000h	; 4af9  x...%...........
	defb 000h,000h,000h,000h,000h,000h	; 4b09

; ----------------------------------------------------------------------
; DATOS dibujo_4B0F: el tipo 19: 16 por 17 puntos, con su mascara
;   0x4b0f..0x4b55  (70 bytes)
DATA_dibujo_4B0F:
	defb 004h,011h,001h,000h,000h,000h,012h,008h,000h,000h,034h,087h,000h,000h,012h,03ch	; 4b0f  ..........4....<
	defb 00ch,000h,001h,078h,0c3h,000h,000h,034h,0f0h,00ch,000h,003h,0f0h,0c2h,000h,000h	; 4b1f  ...x...4........
	defb 03ch,0e1h,000h,000h,003h,0c2h,007h,007h,000h,00ch,02dh,02dh,008h,000h,078h,0f0h	; 4b2f  <.........--..x.
	defb 008h,000h,025h,02dh,000h,000h,02dh,02dh,008h,000h,078h,0f0h,008h,000h,02dh,025h	; 4b3f  ..%-..--..x...-%
	defb 008h,000h,007h,007h,000h,000h	; 4b4f

; ----------------------------------------------------------------------
; DATOS dibujo_4B55: el tipo 19: 32 por 24 puntos, con su mascara
;   0x4b55..0x4c17  (194 bytes)
DATA_dibujo_4B55:
	defb 008h,018h,000h,001h,00fh,00fh,00fh,008h,000h,000h,000h,016h,0f0h,0f0h,0f0h,086h	; 4b55  ................
	defb 000h,000h,000h,078h,0f0h,0f0h,0f0h,0e1h,000h,000h,001h,0f0h,0f0h,0f0h,0f0h,0f0h	; 4b65  ...x............
	defb 008h,000h,012h,0f0h,0f0h,0f0h,0f0h,0f0h,084h,000h,034h,0f0h,0f0h,0f0h,0f0h,0f0h	; 4b75  ..........4.....
	defb 0c2h,000h,034h,0f0h,0f0h,0f0h,0f0h,0f0h,0c2h,000h,078h,0f0h,0f0h,0f0h,0f0h,0f0h	; 4b85  ..4.......x.....
	defb 0e1h,000h,078h,0f0h,0f0h,0f0h,0f0h,0f0h,0e1h,000h,078h,0f0h,0f0h,0f0h,0f0h,0f0h	; 4b95  ..x.......x.....
	defb 0e1h,000h,078h,0f0h,0f0h,0f0h,0f0h,0f0h,0e1h,000h,078h,0f0h,0f0h,0f0h,0f0h,0f0h	; 4ba5  ..x.......x.....
	defb 0e1h,000h,078h,0f0h,0f0h,0f0h,0f0h,0f0h,0e1h,000h,034h,0f0h,0f0h,0f0h,0f0h,0f0h	; 4bb5  ..x.......4.....
	defb 0d2h,008h,034h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,084h,012h,0f0h,0f0h,0f0h,0f0h,0f0h	; 4bc5  ..4.............
	defb 0f0h,084h,001h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0c2h,000h,078h,0f0h,0f0h,0f0h,0d2h	; 4bd5  ...........x....
	defb 0f0h,0c2h,000h,016h,0f0h,0f0h,0f0h,03ch,0f0h,0c2h,000h,001h,00fh,00fh,00fh,012h	; 4be5  .......<........
	defb 0f0h,0c2h,000h,000h,000h,000h,000h,001h,0f0h,084h,000h,000h,000h,000h,000h,012h	; 4bf5  ................
	defb 0f0h,008h,000h,000h,000h,000h,000h,034h,0c3h,000h,000h,000h,000h,000h,000h,003h	; 4c05  .......4........
	defb 00ch,000h	; 4c15

; ----------------------------------------------------------------------
; DATOS dibujo_4C17: el tipo 19: 8 por 8 puntos, con su mascara
;   0x4c17..0x4c29  (18 bytes)
DATA_dibujo_4C17:
	defb 002h,008h,001h,008h,003h,084h,012h,04ah,001h,084h,003h,0c2h,012h,04ah,025h,086h	; 4c17  .......J.....J%.
	defb 04bh,069h	; 4c27

; ----------------------------------------------------------------------
; DATOS dibujo_4C29: el tipo 19: 8 por 8 puntos, con su mascara
;   0x4c29..0x4c3b  (18 bytes)
DATA_dibujo_4C29:
	defb 002h,008h,003h,084h,012h,04ah,001h,084h,012h,04ah,012h,04ah,001h,084h,001h,084h	; 4c29  .....J...J.J....
	defb 012h,00ch	; 4c39

; ----------------------------------------------------------------------
; DATOS dibujo_4C3B: el tipo 19: 8 por 8 puntos, con su mascara
;   0x4c3b..0x4c4d  (18 bytes)
DATA_dibujo_4C3B:
	defb 002h,008h,001h,008h,003h,084h,012h,04ah,001h,084h,012h,04ah,025h,04ah,007h,0c2h	; 4c3b  .......J...J%J..
	defb 04ah,02dh	; 4c4b

; ----------------------------------------------------------------------
; DATOS suelto_dibujo_4C4D: 40 por 24 puntos: no lo usa nadie
;   0x4c4d..0x4d3f  (242 bytes)
DATA_suelto_dibujo_4C4D:
	defb 00ah,018h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4c4d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,002h,002h,000h,000h,000h	; 4c5d  ................
	defb 000h,000h,000h,001h,016h,02dh,025h,004h,000h,000h,000h,000h,003h,01ah,069h,0f0h	; 4c6d  .....-%.......i.
	defb 05ah,04ah,008h,000h,000h,000h,03ch,0a5h,0f0h,0f0h,0f0h,0a5h,084h,000h,000h,001h	; 4c7d  ZJ....<.........
	defb 0d2h,0d2h,0f0h,0f0h,0f0h,0f0h,008h,000h,000h,012h,0d2h,0d2h,0f0h,0f0h,0f0h,0f0h	; 4c8d  ................
	defb 084h,000h,000h,034h,069h,0b4h,0f0h,0f0h,0f0h,0f0h,04ah,000h,000h,078h,0f0h,078h	; 4c9d  ...4i.....J..x.x
	defb 0f0h,0f0h,0f0h,0f0h,0e1h,008h,000h,078h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0d2h,084h	; 4cad  .......x........
	defb 001h,0f0h,0f0h,0b4h,0f0h,0f0h,0f0h,0f0h,0b4h,084h,000h,05ah,0f0h,078h,0f0h,0f0h	; 4cbd  ...........Z.x..
	defb 0f0h,0f0h,0f0h,008h,000h,034h,087h,0b4h,0f0h,078h,0f0h,0e1h,087h,000h,000h,003h	; 4ccd  .....4...x......
	defb 008h,04bh,0c3h,0f0h,069h,0f0h,008h,000h,000h,000h,000h,034h,00ch,04bh,096h,04bh	; 4cdd  .K..i......4.K.K
	defb 000h,000h,000h,000h,000h,069h,000h,004h,009h,0a5h,000h,000h,000h,000h,001h,04ah	; 4ced  .....i.........J
	defb 000h,000h,000h,078h,008h,000h,000h,000h,012h,0e1h,000h,000h,000h,034h,084h,000h	; 4cfd  ...x.........4..
	defb 000h,000h,034h,086h,000h,000h,000h,078h,008h,000h,000h,000h,003h,008h,000h,000h	; 4d0d  ..4....x........
	defb 000h,007h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4d1d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4d2d  ................
	defb 000h,000h	; 4d3d

; ----------------------------------------------------------------------
; DATOS dibujo_4D3F: el tipo 20: 40 por 24 puntos, con su mascara
;   0x4d3f..0x4e31  (242 bytes)
DATA_dibujo_4D3F:
	defb 00ah,018h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4d3f  ................
	defb 001h,002h,002h,000h,000h,000h,000h,000h,000h,001h,016h,02dh,025h,004h,000h,000h	; 4d4f  ...........-%...
	defb 000h,000h,003h,01ah,069h,0f0h,05ah,04ah,008h,000h,000h,000h,03ch,0a5h,0f0h,0f0h	; 4d5f  ....i.ZJ....<...
	defb 0f0h,0a5h,084h,000h,000h,001h,0d2h,0d2h,0f0h,0f0h,0f0h,0f0h,008h,000h,000h,012h	; 4d6f  ................
	defb 0d2h,0d2h,0f0h,0f0h,0f0h,0f0h,086h,000h,000h,034h,069h,0b4h,0f0h,0f0h,0f0h,0f0h	; 4d7f  .........4i.....
	defb 069h,000h,000h,078h,0f0h,078h,0f0h,0f0h,0f0h,0f0h,0c2h,000h,000h,078h,0f0h,0f0h	; 4d8f  i..x.x.......x..
	defb 0f0h,0f0h,0f0h,0f0h,0a5h,000h,001h,0f0h,0f0h,0b4h,0f0h,0f0h,0f0h,0f0h,0e1h,008h	; 4d9f  ................
	defb 000h,05ah,0f0h,078h,0f0h,0f0h,0f0h,0f0h,0f0h,084h,000h,034h,087h,034h,0f0h,078h	; 4daf  .Z.x.......4.4.x
	defb 0f0h,0e1h,0d2h,0c2h,000h,003h,008h,04bh,0c3h,0f0h,069h,0f0h,00dh,084h,000h,000h	; 4dbf  .......K..i.....
	defb 000h,016h,02dh,04bh,096h,04bh,000h,008h,000h,000h,000h,001h,0c2h,004h,009h,084h	; 4dcf  ..-K.K..........
	defb 000h,000h,000h,000h,000h,001h,0c2h,000h,001h,0c2h,000h,000h,000h,000h,000h,001h	; 4ddf  ................
	defb 084h,000h,001h,084h,000h,000h,000h,000h,000h,012h,0c2h,000h,012h,0c2h,000h,000h	; 4def  ................
	defb 000h,000h,000h,034h,084h,000h,034h,084h,000h,000h,000h,000h,000h,003h,008h,000h	; 4dff  ...4..4.........
	defb 003h,008h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4e0f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4e1f  ................
	defb 000h,000h	; 4e2f

; ----------------------------------------------------------------------
; DATOS suelto_dibujo_4E31: 40 por 24 puntos: no lo usa nadie
;   0x4e31..0x4f23  (242 bytes)
DATA_suelto_dibujo_4E31:
	defb 00ah,018h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h	; 4e31  ................
	defb 001h,002h,002h,000h,000h,000h,000h,000h,000h,012h,01eh,02dh,025h,004h,000h,000h	; 4e41  ...........-%...
	defb 000h,000h,000h,00bh,0e1h,0f0h,05ah,04ah,008h,000h,000h,000h,001h,0b4h,0f0h,0f0h	; 4e51  ......ZJ........
	defb 0f0h,0a5h,084h,000h,000h,000h,000h,078h,0f0h,0f0h,0f0h,0f0h,008h,000h,000h,000h	; 4e61  .......x........
	defb 001h,0f0h,0f0h,0f0h,0f0h,0f0h,086h,000h,000h,000h,003h,078h,0f0h,0f0h,0f0h,0f0h	; 4e71  ...........x....
	defb 069h,000h,000h,000h,034h,0b4h,0f0h,0f0h,0f0h,0f0h,0c2h,00ch,000h,000h,078h,0d2h	; 4e81  i...4.........x.
	defb 0f0h,0f0h,0f0h,0f0h,0a5h,0c2h,000h,001h,0b4h,0d2h,0f0h,0f0h,0f0h,0f0h,0f0h,0c2h	; 4e91  ................
	defb 000h,012h,0c3h,0b4h,0f0h,0f0h,0f0h,0f0h,0e1h,084h,000h,012h,078h,078h,0f0h,078h	; 4ea1  ............xx.x
	defb 0f0h,0e1h,0c2h,008h,000h,012h,0f0h,0e1h,0c3h,0f0h,069h,0f0h,00ch,000h,000h,034h	; 4eb1  ..........i....4
	defb 0f0h,0d2h,02dh,04bh,096h,04bh,000h,000h,000h,034h,0f0h,0c3h,0c2h,004h,009h,084h	; 4ec1  ..-K.K...4......
	defb 000h,000h,000h,025h,0b4h,085h,0c2h,000h,001h,0c2h,000h,000h,000h,012h,03ch,009h	; 4ed1  ...%..........<.
	defb 084h,000h,001h,084h,000h,000h,000h,001h,04bh,012h,0c2h,000h,012h,0c2h,000h,000h	; 4ee1  ........K.......
	defb 000h,012h,02dh,034h,084h,000h,034h,084h,000h,000h,000h,001h,086h,003h,008h,000h	; 4ef1  ..-4..4.........
	defb 003h,008h,000h,000h,000h,000h,008h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4f01  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4f11  ................
	defb 000h,000h	; 4f21

; ----------------------------------------------------------------------
; DATOS dibujo_4F23: el tipo 1: 40 por 24 puntos, con su mascara
;   0x4f23..0x5015  (242 bytes)
DATA_dibujo_4F23:
	defb 00ah,018h,000h,000h,000h,000h,000h,001h,00fh,00ch,000h,001h,000h,000h,000h,000h	; 4f23  ................
	defb 000h,016h,0f0h,0c3h,000h,001h,000h,000h,000h,000h,001h,078h,0f0h,0f0h,00fh,012h	; 4f33  ...........x....
	defb 000h,000h,000h,000h,012h,0f0h,0a5h,0e1h,0f0h,03ch,000h,000h,000h,000h,034h,0d2h	; 4f43  .........<....4.
	defb 05ah,078h,0f0h,0d2h,000h,000h,000h,000h,078h,0a5h,0b4h,0f0h,0b4h,0f0h,000h,000h	; 4f53  Zx......x.......
	defb 000h,001h,0f0h,05ah,0f0h,0d2h,0d2h,05ah,000h,000h,000h,012h,0f0h,0f0h,0c3h,03ch	; 4f63  ...Z...Z.......<
	defb 0e1h,0b4h,000h,000h,000h,03ch,0f0h,0f0h,00ch,012h,0d2h,05ah,000h,000h,003h,0d2h	; 4f73  .....<.....Z....
	defb 0e1h,0c3h,000h,001h,0f0h,0a5h,000h,000h,034h,0f0h,0f0h,00ch,000h,001h,0e1h,0d2h	; 4f83  ........4.......
	defb 000h,000h,05ah,0f0h,0f0h,084h,000h,000h,078h,0b4h,000h,001h,0f0h,0f0h,0f0h,04ah	; 4f93  ..Z.....x......J
	defb 000h,000h,034h,0d2h,000h,001h,0f0h,0d2h,0f0h,0c2h,000h,000h,003h,0f0h,000h,001h	; 4fa3  ..4.............
	defb 0f0h,0b4h,0b4h,0e1h,000h,000h,000h,02dh,000h,001h,0b4h,05ah,0d2h,069h,000h,000h	; 4fb3  .......-...Z.i..
	defb 000h,012h,000h,000h,078h,0b4h,0c3h,0e1h,000h,000h,000h,001h,000h,000h,078h,0b4h	; 4fc3  ....x.........x.
	defb 0e1h,0c3h,000h,000h,000h,001h,000h,000h,078h,0b4h,0e1h,0a5h,000h,000h,000h,001h	; 4fd3  ........x.......
	defb 000h,000h,078h,0a5h,0f0h,069h,000h,000h,000h,001h,000h,000h,05ah,0d2h,0f0h,087h	; 4fe3  ..x..i......Z...
	defb 000h,000h,000h,001h,000h,000h,034h,069h,0d2h,0b4h,008h,000h,000h,001h,000h,000h	; 4ff3  ......4i........
	defb 003h,0d2h,03ch,04bh,000h,000h,000h,001h,000h,000h,000h,00fh,003h,00ch,000h,000h	; 5003  ..<K............
	defb 000h,000h	; 5013

; ----------------------------------------------------------------------
; DATOS dibujo_5015: el tipo 1: 40 por 24 puntos, con su mascara
;   0x5015..0x5107  (242 bytes)
DATA_dibujo_5015:
	defb 00ah,018h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,000h,000h,000h,000h	; 5015  ................
	defb 000h,000h,00fh,00ch,000h,001h,000h,000h,000h,000h,000h,003h,0f0h,0c3h,000h,012h	; 5025  ................
	defb 000h,000h,000h,000h,000h,03ch,0f0h,0f0h,00fh,03ch,000h,000h,000h,000h,003h,0f0h	; 5035  .....<...<......
	defb 0d2h,078h,0f0h,0d2h,000h,000h,000h,000h,03ch,0e1h,0a5h,0f0h,078h,0f0h,000h,000h	; 5045  .x......<...x...
	defb 000h,003h,0f0h,05ah,078h,0d2h,0a5h,0f0h,000h,000h,003h,03ch,0f0h,0b4h,0f0h,078h	; 5055  ...Zx......<...x
	defb 0d2h,0f0h,000h,000h,03ch,0d2h,0e1h,0f0h,00fh,0f0h,0a5h,0b4h,000h,003h,0f0h,0f0h	; 5065  ....<...........
	defb 0f0h,00fh,000h,03ch,0d2h,05ah,000h,03ch,078h,0f0h,0e1h,000h,000h,012h,0e1h,0b4h	; 5075  ...<.Z.<x.......
	defb 001h,0f0h,0f0h,0f0h,0e1h,000h,000h,001h,0f0h,0d2h,012h,078h,0b4h,0f0h,0a5h,000h	; 5085  ...........x....
	defb 000h,000h,03ch,0f0h,012h,0f0h,0f0h,0f0h,0c2h,000h,000h,000h,003h,0f0h,012h,0e1h	; 5095  ..<.............
	defb 0f0h,0b4h,0c2h,000h,000h,000h,000h,02dh,025h,0d2h,0f0h,078h,0c2h,000h,000h,000h	; 50a5  .......-%..x....
	defb 000h,012h,034h,0d2h,0e1h,0f0h,084h,000h,000h,000h,000h,001h,034h,0d2h,0e1h,096h	; 50b5  ..4.........4...
	defb 008h,000h,000h,000h,000h,001h,034h,0d2h,0f0h,069h,000h,000h,000h,000h,000h,001h	; 50c5  ......4..i......
	defb 034h,0d2h,0f0h,04bh,000h,000h,000h,000h,000h,001h,025h,0e1h,0d2h,0b4h,008h,000h	; 50d5  4..K......%.....
	defb 000h,000h,000h,001h,012h,0b4h,03ch,0c3h,084h,000h,000h,000h,000h,001h,001h,069h	; 50e5  ......<........i
	defb 0c3h,0b4h,008h,000h,000h,000h,000h,001h,000h,007h,00ch,00fh,000h,000h,000h,000h	; 50f5  ................
	defb 000h,000h	; 5105

; ----------------------------------------------------------------------
; DATOS dibujo_5107: el tipo 1: 32 por 40 puntos, con su mascara
;   0x5107..0x5249  (322 bytes)
DATA_dibujo_5107:
	defb 008h,028h,01eh,03ch,0a5h,02dh,0c3h,0d2h,0f0h,0c3h,02dh,0d2h,0f0h,0d2h,03ch,02dh	; 5107  .(.<.-....-...<-
	defb 078h,00fh,05ah,078h,078h,0f0h,0f0h,0f0h,087h,0a5h,02dh,0e1h,0f0h,0a5h,0f0h,0f0h	; 5117  x.Zxx.....-.....
	defb 0b4h,0d2h,03ch,0d2h,078h,0d2h,0b4h,03ch,04bh,0e1h,069h,0e1h,0c3h,0f0h,04bh,0d2h	; 5127  ..<.x..<K.i...K.
	defb 0b4h,05ah,05ah,0f0h,0f0h,05ah,0b4h,078h,0e1h,0e1h,0b4h,0f0h,03ch,0b4h,0f0h,0c3h	; 5137  .ZZ..Z.x....<...
	defb 01eh,0d2h,05ah,0a5h,096h,0d2h,0f0h,01eh,0c3h,0e1h,0b4h,0d2h,0c3h,0d2h,0e1h,078h	; 5147  ..Z............x
	defb 0a5h,05ah,078h,05ah,0e1h,069h,0d2h,0c3h,0d2h,02dh,0b4h,0b4h,0e1h,078h,0b4h,01eh	; 5157  .ZxZ.i...-...x..
	defb 069h,0c3h,078h,0b4h,0f0h,03ch,069h,03ch,0b4h,0a5h,0f0h,03ch,0f0h,03ch,0c3h,078h	; 5167  i.x..<i<...<.<.x
	defb 0b4h,0c3h,069h,0b4h,0b4h,096h,087h,0f0h,0b4h,0a5h,0f0h,05ah,096h,0d2h,03ch,0f0h	; 5177  ..i........Z..<.
	defb 0b4h,04bh,0e1h,0a5h,0f0h,00fh,0f0h,078h,0b4h,0a5h,0f0h,0d2h,00fh,0f0h,078h,03ch	; 5187  .K.....x......x<
	defb 05ah,05ah,0f0h,0a5h,096h,0f0h,0b4h,0c3h,0b4h,0a5h,0f0h,0f0h,03ch,078h,0c3h,03ch	; 5197  ZZ..........<x.<
	defb 078h,0d2h,0f0h,0f0h,0e1h,0a5h,0d2h,0a5h,0b4h,0a5h,069h,0e1h,0b4h,0d2h,078h,05ah	; 51a7  x.........i...xZ
	defb 0f0h,05ah,078h,05ah,078h,0f0h,0e1h,0b4h,0f0h,0a5h,02dh,0b4h,0f0h,0f0h,0f0h,05ah	; 51b7  .ZxZx.....-....Z
	defb 0f0h,078h,05ah,078h,00fh,00fh,0f0h,0a5h,0e1h,0f0h,02dh,0e1h,0c3h,0c3h,03ch,0d2h	; 51c7  .xZx......-...<.
	defb 0f0h,078h,05ah,0e1h,04bh,0a5h,0d2h,0e1h,0e1h,0f0h,03ch,0c3h,00fh,04bh,087h,0f0h	; 51d7  .xZ.K.....<..K..
	defb 078h,078h,05ah,0c3h,00fh,02dh,00fh,069h,0f0h,0b4h,03ch,087h,03ch,0c3h,00fh,03ch	; 51e7  xxZ..-.i..<.<..<
	defb 078h,05ah,078h,096h,078h,096h,087h,01eh,0b4h,02dh,03ch,0b4h,078h,078h,04bh,01eh	; 51f7  xZx.x....-<.xxK.
	defb 0e1h,01eh,078h,0c3h,00fh,0e1h,0a5h,01eh,0c3h,0a5h,03ch,0f0h,0f0h,01eh,0b4h,03ch	; 5207  ..x.......<....<
	defb 096h,05ah,05ah,078h,0f0h,0c3h,00fh,078h,02dh,0a5h,00fh,0a5h,0f0h,0f0h,0f0h,0e1h	; 5217  .ZZx...x-.......
	defb 05ah,05ah,04bh,05ah,078h,0f0h,0f0h,0c3h,0a5h,0a5h,02dh,00fh,0a5h,0a5h,0a5h,096h	; 5227  ZZKZx.....-.....
	defb 05ah,05ah,05ah,04bh,00fh,00fh,00fh,02dh,0a5h,0a5h,02dh,0a5h,0f0h,0f0h,0f0h,0f0h	; 5237  ZZZK...-..-.....
	defb 05ah,04bh	; 5247

; ----------------------------------------------------------------------
; DATOS dibujo_5249: el tipo 1: 32 por 40 puntos, con su mascara
;   0x5249..0x538b  (322 bytes)
DATA_dibujo_5249:
	defb 008h,028h,01eh,03ch,0a5h,02dh,0c3h,0d2h,0f0h,0c3h,02dh,0d2h,0f0h,0d2h,03ch,02dh	; 5249  .(.<.-....-...<-
	defb 078h,00fh,05ah,0f0h,0f0h,0f0h,0f0h,0f0h,087h,0a5h,02dh,0d2h,03ch,0f0h,0f0h,0f0h	; 5259  x.Z.......-.<...
	defb 0f0h,0d2h,03ch,0a5h,04bh,0f0h,0f0h,05ah,078h,0e1h,05ah,0c3h,0a5h,078h,087h,02dh	; 5269  ..<.K..Zx.Z..x.-
	defb 03ch,0f0h,078h,0a5h,0d2h,03ch,05ah,05ah,05ah,0e1h,0a5h,0f0h,0f0h,0e1h,0b4h,0e1h	; 5279  <.x..<ZZZ.......
	defb 0a5h,05ah,05ah,0f0h,0f0h,0f0h,0f0h,0f0h,0d2h,02dh,0a5h,0f0h,0f0h,0f0h,0f0h,0f0h	; 5289  .ZZ......-......
	defb 0f0h,096h,05ah,0e1h,0b4h,0f0h,0f0h,0f0h,0f0h,0a5h,0b4h,05ah,05ah,0b4h,0f0h,05ah	; 5299  ..Z........ZZ..Z
	defb 0f0h,04bh,069h,0a5h,0a5h,0d2h,0a5h,0a5h,0b4h,0a5h,0b4h,078h,05ah,078h,05ah,05ah	; 52a9  .Ki........xZxZZ
	defb 05ah,0c3h,069h,0f0h,0e1h,0f0h,0a5h,0a5h,0b4h,0a5h,0f0h,0c3h,0f0h,0d2h,0d2h,078h	; 52b9  Z.i............x
	defb 05ah,0c3h,0f0h,0a5h,00fh,03ch,0f0h,0f0h,0b4h,0a5h,0d2h,0d2h,05ah,078h,0b4h,0c3h	; 52c9  Z....<......Zx..
	defb 0f0h,05ah,0e1h,0f0h,0a5h,00fh,0c3h,01eh,078h,0a5h,0d2h,0f0h,0e1h,0f0h,02dh,0a5h	; 52d9  .Z......x.....-.
	defb 0f0h,0d2h,0e1h,0f0h,05ah,0f0h,096h,078h,0f0h,0a5h,078h,0f0h,03ch,0f0h,0d2h,0f0h	; 52e9  ....Z..x..x.<...
	defb 0f0h,05ah,078h,0a5h,0b4h,078h,0d2h,0a5h,0e1h,0a5h,03ch,05ah,0e1h,0a5h,0f0h,0d2h	; 52f9  .Zx..x....<Z....
	defb 078h,078h,078h,0b4h,0f0h,0d2h,078h,0e1h,0e1h,0f0h,03ch,078h,0f0h,0f0h,0f0h,0f0h	; 5309  xxx...x...<x....
	defb 05ah,078h,069h,0f0h,0f0h,0b4h,0f0h,0f0h,0e1h,0f0h,03ch,0f0h,0f0h,05ah,0f0h,0f0h	; 5319  Zxi.......<..Z..
	defb 0b4h,078h,05ah,0e1h,0f0h,0f0h,0f0h,078h,0f0h,03ch,03ch,0f0h,03ch,0f0h,0c3h,0f0h	; 5329  .xZ....x.<<.<...
	defb 0e1h,05ah,05ah,0d2h,0c3h,00fh,03ch,0f0h,0c3h,0a5h,02dh,0b4h,078h,0f0h,0f0h,0e1h	; 5339  .ZZ...<...-.x...
	defb 096h,05ah,05ah,04bh,0d2h,05ah,0f0h,0b4h,02dh,0a5h,02dh,0a5h,02dh,0a5h,0a5h,0c3h	; 5349  .ZZK.Z..-.-.-...
	defb 05ah,05ah,05ah,05ah,04bh,00fh,00fh,00fh,0a5h,0a5h,02dh,0b4h,0a5h,0a5h,0a5h,096h	; 5359  ZZZZK.....-.....
	defb 05ah,05ah,05ah,05ah,05ah,05ah,05ah,02dh,0a5h,0a5h,02dh,0f0h,0e1h,0e1h,0e1h,0d2h	; 5369  ZZZZZZZ-..-.....
	defb 05ah,05ah,05ah,078h,0f0h,0f0h,0f0h,0e1h,0a5h,0a5h,02dh,0b4h,0f0h,0f0h,0f0h,0f0h	; 5379  ZZZx......-.....
	defb 05ah,04bh	; 5389

; ----------------------------------------------------------------------
; DATOS dibujo_538B: el tipo 8: 16 por 16 puntos, con su mascara
;   0x538b..0x53cd  (66 bytes)
DATA_dibujo_538B:
	defb 004h,010h,000h,000h,04ah,000h,000h,001h,0e1h,000h,000h,001h,0e1h,000h,000h,003h	; 538b  ....J...........
	defb 0c2h,000h,000h,02dh,084h,000h,001h,0c3h,087h,000h,012h,00fh,0b4h,008h,025h,025h	; 539b  ...-..........%%
	defb 087h,084h,025h,025h,084h,04ah,025h,025h,086h,04ah,025h,003h,084h,04ah,012h,00fh	; 53ab  ..%%.J%%.J%..J..
	defb 087h,084h,001h,0e1h,0b4h,008h,000h,00fh,087h,000h,000h,012h,084h,000h,000h,034h	; 53bb  ...............4
	defb 008h,000h	; 53cb

; ----------------------------------------------------------------------
; DATOS dibujo_53CD: el tipo 8: 16 por 16 puntos, con su mascara
;   0x53cd..0x540f  (66 bytes)
DATA_dibujo_53CD:
	defb 004h,010h,000h,000h,007h,000h,000h,000h,078h,008h,000h,000h,078h,086h,000h,000h	; 53cd  ........x...x...
	defb 069h,0e1h,000h,000h,069h,00eh,000h,000h,069h,000h,000h,000h,069h,000h,000h,000h	; 53dd  i...i...i...i...
	defb 069h,000h,001h,00eh,069h,000h,012h,0e1h,069h,000h,034h,0f0h,069h,000h,034h,0f0h	; 53ed  i...i...i.4.i.4.
	defb 0e1h,000h,034h,0f0h,0e1h,000h,034h,0f0h,0c2h,000h,012h,0f0h,00ch,000h,001h,00fh	; 53fd  ..4...4.........
	defb 000h,000h	; 540d

; ----------------------------------------------------------------------
; DATOS dibujo_540F: el tipo 8: 16 por 16 puntos, con su mascara
;   0x540f..0x5451  (66 bytes)
DATA_dibujo_540F:
	defb 004h,010h,000h,000h,007h,000h,000h,000h,078h,008h,000h,000h,078h,086h,000h,000h	; 540f  ........x...x...
	defb 069h,0e1h,000h,000h,069h,00eh,000h,000h,078h,008h,000h,000h,078h,086h,000h,000h	; 541f  i...i...x...x...
	defb 069h,0e1h,001h,00eh,069h,00eh,012h,0e1h,069h,000h,034h,0f0h,069h,000h,034h,0f0h	; 542f  i...i...i.4.i.4.
	defb 0e1h,000h,034h,0f0h,0e1h,000h,034h,0f0h,0c2h,000h,012h,0f0h,00ch,000h,001h,00fh	; 543f  ..4...4.........
	defb 000h,000h	; 544f

; ----------------------------------------------------------------------
; DATOS dibujo_5451: el tipo 8: 16 por 16 puntos, con su mascara
;   0x5451..0x5493  (66 bytes)
DATA_dibujo_5451:
	defb 004h,010h,000h,000h,000h,000h,003h,00fh,00fh,00fh,034h,0f0h,0f0h,0e1h,003h,087h	; 5451  ..........4.....
	defb 00fh,02dh,001h,084h,000h,025h,001h,084h,000h,025h,001h,084h,000h,025h,001h,084h	; 5461  .-...%...%...%..
	defb 000h,025h,001h,084h,000h,025h,001h,084h,000h,025h,003h,084h,000h,02dh,034h,00ch	; 5471  .%...%...%...-4.
	defb 001h,0c3h,078h,084h,012h,0e1h,078h,084h,012h,0e1h,034h,008h,001h,0c2h,003h,000h	; 5481  ..x...x...4.....
	defb 000h,00ch	; 5491

; ----------------------------------------------------------------------
; DATOS dibujo_5493: el tipo 7: 32 por 32 puntos, con su mascara
;   0x5493..0x5595  (258 bytes)
DATA_dibujo_5493:
	defb 008h,020h,000h,000h,003h,006h,00ch,000h,000h,000h,000h,000h,03ch,069h,0c3h,000h	; 5493  . ..........<i..
	defb 000h,000h,000h,001h,0f0h,0f0h,0f0h,008h,000h,000h,000h,012h,0f0h,0f0h,0f0h,084h	; 54a3  ................
	defb 000h,000h,000h,034h,0f0h,0b4h,0f0h,0c2h,000h,000h,000h,05ah,0f0h,05ah,0c3h,0c2h	; 54b3  ...4.......Z.Z..
	defb 000h,000h,000h,03ch,0e1h,0d2h,02dh,02dh,000h,000h,001h,0f0h,0e1h,0e1h,05ah,04ah	; 54c3  ...<..--......ZJ
	defb 000h,000h,000h,078h,0f0h,078h,0b4h,00fh,000h,000h,000h,034h,0e1h,0f0h,0c3h,069h	; 54d3  ...x.x.....4...i
	defb 008h,000h,000h,007h,0c3h,0f0h,0a5h,00fh,00fh,00eh,000h,078h,00fh,078h,0c3h,0c3h	; 54e3  ...........x.x..
	defb 0f0h,0e1h,001h,0f0h,096h,087h,01eh,0b4h,02dh,0a5h,001h,0f0h,04bh,03ch,078h,0f0h	; 54f3  ........-...K<x.
	defb 00fh,00eh,001h,0e1h,0b4h,0c3h,0f0h,0e1h,000h,000h,000h,05ah,078h,0f0h,0f0h,00eh	; 5503  ...........Zx...
	defb 000h,000h,000h,025h,0d2h,0f0h,0c3h,084h,000h,000h,000h,012h,02dh,0b4h,03ch,008h	; 5513  ...%........-.<.
	defb 000h,000h,000h,001h,04bh,00fh,0f0h,084h,000h,000h,000h,000h,03ch,0f0h,0f0h,087h	; 5523  ....K.......<...
	defb 00fh,000h,000h,000h,05ah,0f0h,0b4h,078h,078h,00ch,000h,000h,03ch,0f0h,04bh,0e1h	; 5533  ....Z..xx...<.K.
	defb 0f0h,0c2h,000h,001h,04bh,00fh,0e1h,0e1h,0b4h,0c2h,000h,001h,0b4h,0f0h,05ah,096h	; 5543  ....K.........Z.
	defb 05ah,084h,000h,012h,078h,0f0h,03ch,078h,0d2h,008h,000h,001h,0c3h,02dh,0c3h,0f0h	; 5553  Z...x.<x.....-..
	defb 0a5h,008h,000h,001h,03ch,0d2h,0f0h,03ch,0f0h,084h,000h,001h,0f0h,0b4h,0f0h,0d2h	; 5563  ....<..<........
	defb 0f0h,084h,000h,012h,0f0h,04bh,0b4h,0e1h,069h,008h,000h,012h,0f0h,0f0h,078h,0e1h	; 5573  .....K..i.....x.
	defb 006h,000h,000h,001h,0f0h,087h,007h,0c2h,000h,000h,000h,000h,00fh,008h,000h,00ch	; 5583  ................
	defb 000h,000h	; 5593

; ----------------------------------------------------------------------
; DATOS dibujo_5595: el tipo 7: 32 por 32 puntos, con su mascara
;   0x5595..0x5697  (258 bytes)
DATA_dibujo_5595:
	defb 008h,020h,000h,000h,003h,006h,00ch,000h,000h,000h,000h,000h,03ch,069h,0c3h,000h	; 5595  . ..........<i..
	defb 000h,000h,000h,001h,0f0h,0f0h,0f0h,008h,000h,000h,000h,012h,0f0h,0f0h,0f0h,084h	; 55a5  ................
	defb 000h,000h,000h,034h,0f0h,0b4h,0f0h,0c2h,000h,000h,000h,05ah,0f0h,05ah,0c3h,0c2h	; 55b5  ...4.......Z.Z..
	defb 000h,000h,000h,03ch,0e1h,0d2h,02dh,02dh,000h,000h,001h,0f0h,0e1h,0e1h,05ah,04bh	; 55c5  ...<..--......ZK
	defb 000h,000h,000h,078h,0f0h,078h,0b4h,02dh,008h,000h,000h,034h,0e1h,0f0h,0e1h,00fh	; 55d5  ...x.x.-...4....
	defb 00fh,00eh,000h,007h,0c3h,0f0h,0c3h,096h,0f0h,0e1h,000h,078h,00fh,078h,0b4h,0c3h	; 55e5  ...........x.x..
	defb 0a5h,0a5h,001h,0f0h,096h,087h,03ch,0f0h,00fh,00eh,001h,0f0h,04bh,03ch,078h,0e1h	; 55f5  ......<.....K<x.
	defb 008h,000h,001h,0e1h,0b4h,0c3h,0f0h,00fh,000h,000h,000h,05ah,078h,0f0h,0e1h,04ah	; 5605  ...........Zx..J
	defb 000h,000h,000h,025h,0d2h,0f0h,096h,084h,000h,000h,000h,012h,02dh,0b4h,078h,008h	; 5615  ...%........-.x.
	defb 000h,000h,000h,001h,04bh,00fh,0f0h,084h,000h,000h,000h,000h,03ch,0f0h,0f0h,087h	; 5625  ....K.......<...
	defb 00fh,000h,000h,000h,05ah,0f0h,0b4h,078h,078h,00ch,000h,000h,03ch,0f0h,04bh,0e1h	; 5635  ....Z..xx...<.K.
	defb 0f0h,0c2h,000h,001h,04bh,00fh,0e1h,0e1h,0b4h,0c2h,000h,001h,0b4h,0f0h,05ah,096h	; 5645  ....K.........Z.
	defb 05ah,084h,000h,012h,078h,0f0h,03ch,078h,0d2h,008h,000h,001h,0c3h,02dh,0c3h,0f0h	; 5655  Z...x.<x.....-..
	defb 0a5h,008h,000h,001h,03ch,0d2h,0f0h,03ch,0f0h,084h,000h,001h,0f0h,0b4h,0f0h,0d2h	; 5665  ....<..<........
	defb 0f0h,084h,000h,012h,0f0h,04bh,0b4h,0e1h,069h,008h,000h,012h,0f0h,0f0h,078h,0e1h	; 5675  .....K..i.....x.
	defb 006h,000h,000h,001h,0f0h,087h,007h,0c2h,000h,000h,000h,000h,00fh,008h,000h,00ch	; 5685  ................
	defb 000h,000h	; 5695

; ----------------------------------------------------------------------
; DATOS dibujo_5697: el tipo 10: 32 por 32 puntos, con su mascara
;   0x5697..0x5799  (258 bytes)
DATA_dibujo_5697:
	defb 008h,020h,000h,000h,000h,000h,003h,000h,000h,000h,000h,000h,000h,003h,03ch,00ch	; 5697  . ............<.
	defb 000h,000h,000h,000h,000h,03ch,0d2h,0c3h,000h,000h,000h,000h,001h,0f0h,0f0h,0f0h	; 56a7  .....<..........
	defb 008h,000h,000h,000h,012h,0f0h,0f0h,0f0h,084h,000h,000h,000h,034h,0d2h,0f0h,0f0h	; 56b7  ............4...
	defb 0c2h,000h,000h,000h,034h,03ch,0f0h,0f0h,084h,000h,000h,000h,003h,04bh,0f0h,0f0h	; 56c7  ....4<.......K..
	defb 0c2h,000h,000h,000h,001h,0d2h,05ah,0f0h,0a5h,000h,000h,000h,001h,0f0h,0a5h,0f0h	; 56d7  ......Z.........
	defb 0c2h,000h,000h,000h,000h,078h,0f0h,078h,0c2h,000h,000h,000h,000h,034h,0e1h,00fh	; 56e7  .....x.x.....4..
	defb 084h,000h,000h,000h,000h,078h,0c3h,078h,00ch,000h,000h,000h,001h,00fh,02dh,0a5h	; 56f7  .....x.x......-.
	defb 0c3h,000h,000h,000h,012h,05ah,0d2h,0d2h,0f0h,008h,003h,008h,025h,0c3h,096h,0b4h	; 5707  .....Z......%...
	defb 0f0h,084h,034h,086h,05ah,0e1h,069h,096h,0c3h,084h,078h,0e1h,034h,0f0h,0f0h,05ah	; 5717  ..4.Z.i...x.4..Z
	defb 03ch,04ah,078h,0f0h,02dh,0f0h,0f0h,0e1h,0f0h,084h,034h,0f0h,01eh,0d2h,0e1h,0e1h	; 5727  <Jx.-.....4.....
	defb 0f0h,084h,012h,03ch,0c3h,00fh,0d2h,04bh,0f0h,084h,001h,0c3h,0f0h,03ch,069h,096h	; 5737  ...<...K.....<i.
	defb 0f0h,008h,001h,0f0h,03ch,0c3h,087h,03ch,0e1h,000h,000h,078h,04bh,0f0h,00fh,0d2h	; 5747  ....<..<...xK...
	defb 0c2h,000h,000h,007h,0f0h,03ch,0b4h,0f0h,00ch,000h,000h,078h,03ch,096h,0b4h,0e1h	; 5757  .....<.....x<...
	defb 04ah,000h,001h,0f0h,096h,0d2h,0d2h,0c3h,0a5h,000h,001h,0f0h,0c3h,0e1h,0e1h,03ch	; 5767  J..............<
	defb 0e1h,000h,001h,0f0h,087h,069h,0b4h,0f0h,0e1h,000h,000h,078h,078h,03ch,069h,0b4h	; 5777  .....i.....xx<i.
	defb 04ah,000h,000h,007h,01eh,0c3h,016h,05ah,084h,000h,000h,000h,003h,00fh,009h,00fh	; 5787  J......Z........
	defb 008h,000h	; 5797

; ----------------------------------------------------------------------
; DATOS dibujo_5799: el tipo 10: 32 por 32 puntos, con su mascara
;   0x5799..0x589b  (258 bytes)
DATA_dibujo_5799:
	defb 008h,020h,000h,000h,000h,000h,003h,000h,000h,000h,000h,000h,000h,003h,03ch,00ch	; 5799  . ............<.
	defb 000h,000h,000h,000h,000h,03ch,0d2h,0c3h,000h,000h,000h,000h,001h,0f0h,0f0h,0f0h	; 57a9  .....<..........
	defb 008h,000h,000h,000h,012h,0f0h,0f0h,0f0h,084h,000h,000h,000h,034h,0d2h,0f0h,0f0h	; 57b9  ............4...
	defb 0c2h,000h,000h,000h,034h,03ch,0f0h,0f0h,084h,000h,000h,000h,003h,04bh,0f0h,0f0h	; 57c9  ....4<.......K..
	defb 0c2h,000h,000h,000h,001h,0d2h,05ah,0f0h,0a5h,000h,000h,000h,001h,0f0h,0a5h,0f0h	; 57d9  ......Z.........
	defb 0c2h,000h,000h,000h,000h,078h,0f0h,078h,0c2h,000h,000h,000h,000h,078h,0e1h,00fh	; 57e9  .....x.x.....x..
	defb 084h,000h,000h,000h,000h,078h,0c3h,078h,00ch,000h,000h,000h,001h,00fh,02dh,0a5h	; 57f9  .....x.x......-.
	defb 0c3h,000h,000h,000h,012h,05ah,0d2h,0d2h,0f0h,008h,003h,008h,025h,0e1h,0d2h,0b4h	; 5809  .....Z......%...
	defb 0f0h,084h,034h,086h,05ah,0f0h,02dh,0b4h,0c3h,084h,078h,0e1h,034h,0f0h,0f0h,01eh	; 5819  ..4.Z.-...x.4...
	defb 0b4h,04ah,078h,0f0h,02dh,0f0h,0f0h,0d2h,078h,084h,034h,0f0h,01eh,0d2h,0f0h,069h	; 5829  .Jx.-...x.4....i
	defb 0f0h,084h,012h,03ch,0c3h,00fh,0e1h,0a5h,0f0h,084h,001h,0c3h,0f0h,03ch,078h,04bh	; 5839  ...<.........<xK
	defb 0f0h,008h,001h,0f0h,03ch,0c3h,087h,02dh,078h,008h,000h,078h,04bh,0f0h,078h,0d2h	; 5849  ....<..-x..xK.x.
	defb 0e1h,000h,000h,007h,0f0h,03ch,0f0h,0d2h,0e1h,000h,000h,078h,03ch,096h,0f0h,03ch	; 5859  .....<.....x<..<
	defb 0c2h,000h,001h,0f0h,096h,0d2h,069h,078h,0e1h,000h,001h,0f0h,0c3h,0e1h,0f0h,03ch	; 5869  ......ix.......<
	defb 0c3h,000h,001h,0f0h,087h,069h,0b4h,0d2h,0a5h,000h,000h,078h,078h,03ch,069h,0a5h	; 5879  .....i.....xx<i.
	defb 04ah,000h,000h,007h,01eh,0c3h,016h,05ah,084h,000h,000h,000h,003h,00fh,009h,00fh	; 5889  J......Z........
	defb 008h,000h	; 5899

; ----------------------------------------------------------------------
; DATOS dibujo_589B: el tipo 16: 32 por 16 puntos, con su mascara
;   0x589b..0x591d  (130 bytes)
DATA_dibujo_589B:
	defb 008h,010h,000h,000h,000h,003h,008h,003h,00fh,0f0h,000h,003h,00fh,02dh,087h,03ch	; 589b  .............-.<
	defb 0f0h,000h,000h,03ch,0f0h,096h,05ah,0d2h,0a5h,080h,003h,0f0h,0f0h,0d2h,078h,02dh	; 58ab  ...<..Z.......x-
	defb 078h,000h,034h,00fh,03ch,0c3h,0c3h,087h,0f0h,000h,003h,001h,0f0h,01eh,05ah,03ch	; 58bb  x.4.<.........Z<
	defb 087h,000h,000h,000h,00fh,007h,0e1h,0c3h,008h,000h,000h,000h,000h,003h,086h,00ch	; 58cb  ................
	defb 000h,000h,000h,000h,000h,001h,00ch,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 58db  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 58eb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 58fb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 590b  ................
	defb 000h,000h	; 591b

; ----------------------------------------------------------------------
; DATOS dibujo_591D: el tipo 16: 24 por 24 puntos, con su mascara
;   0x591d..0x59af  (146 bytes)
DATA_dibujo_591D:
	defb 006h,018h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 591d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 592d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,001h,00fh,000h,000h,000h,000h,012h,0f0h,008h	; 593d  ................
	defb 000h,008h,000h,034h,0e1h,000h,001h,080h,000h,078h,0e1h,00ch,012h,080h,000h,078h	; 594d  ...4.....x.....x
	defb 0c3h,086h,012h,080h,000h,034h,02dh,04bh,012h,080h,000h,003h,0f0h,069h,02dh,080h	; 595d  .....4-K.....i-.
	defb 000h,001h,078h,0a5h,0d2h,048h,000h,001h,03ch,04bh,0f0h,0c0h,000h,001h,087h,05ah	; 596d  ..x..H..<K.....Z
	defb 078h,080h,000h,000h,04bh,096h,0b4h,048h,000h,000h,03ch,03ch,00fh,00ch,000h,000h	; 597d  x...K..H..<<....
	defb 007h,02dh,087h,084h,000h,000h,003h,0f0h,03ch,008h,000h,000h,000h,03ch,0c3h,000h	; 598d  .-......<....<..
	defb 000h,000h,000h,003h,00ch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 599d  ................
	defb 000h,000h	; 59ad

; ----------------------------------------------------------------------
; DATOS dibujo_59AF: el tipo 16: 32 por 56 puntos, con su mascara
;   0x59af..0x5b71  (450 bytes)
DATA_dibujo_59AF:
	defb 008h,038h,000h,000h,003h,000h,000h,000h,000h,000h,000h,000h,02dh,00ch,000h,000h	; 59af  .8..........-...
	defb 000h,000h,000h,001h,0f0h,087h,000h,000h,000h,000h,000h,012h,0c3h,0e1h,008h,000h	; 59bf  ................
	defb 000h,000h,000h,034h,03ch,03ch,00ch,000h,000h,000h,000h,025h,0f0h,0c3h,086h,000h	; 59cf  ...4<<.....%....
	defb 000h,000h,000h,05ah,0f0h,0d2h,069h,000h,000h,000h,000h,04bh,04bh,02dh,0e1h,008h	; 59df  ...Z..i....KK-..
	defb 000h,000h,001h,069h,0a5h,0d2h,0b4h,00ch,000h,000h,001h,0d2h,0b4h,0e1h,0b4h,086h	; 59ef  ...i............
	defb 000h,000h,001h,0d2h,0b4h,0e1h,0e1h,0c2h,000h,000h,001h,069h,087h,0d2h,078h,00fh	; 59ff  ...........i..x.
	defb 000h,000h,000h,01eh,078h,069h,0f0h,03ch,00ch,000h,000h,025h,0c3h,0d2h,04bh,0d2h	; 5a0f  ....xi.<...%..K.
	defb 086h,000h,000h,003h,03ch,02dh,01eh,0e1h,0c3h,000h,000h,03ch,078h,087h,0b4h,03ch	; 5a1f  ....<-.....<x..<
	defb 0a5h,008h,000h,0f0h,0b4h,01eh,04bh,096h,0f0h,008h,000h,0b4h,0c3h,0f0h,0a5h,00fh	; 5a2f  ......K.........
	defb 0d2h,008h,000h,0d2h,0f0h,0e1h,0c3h,01eh,078h,00ch,000h,0b4h,05ah,0b4h,00fh,00fh	; 5a3f  ........x...Z...
	defb 078h,084h,000h,069h,087h,0e1h,069h,069h,02dh,084h,000h,069h,05ah,0d2h,0f0h,01eh	; 5a4f  x..i..ii-..iZ...
	defb 01eh,04ah,000h,034h,03ch,0b4h,0f0h,087h,0c3h,0c2h,000h,012h,0a5h,0b4h,0f0h,0c3h	; 5a5f  .J.4<...........
	defb 0d2h,04bh,000h,003h,0f0h,0d2h,078h,0e1h,0e1h,0e1h,000h,001h,078h,04bh,0c3h,0e1h	; 5a6f  .K....x.....xK..
	defb 0f0h,069h,000h,000h,00fh,078h,01eh,04bh,0b4h,0e1h,000h,001h,087h,0f0h,03ch,01eh	; 5a7f  .i...x.K......<.
	defb 04bh,0a5h,000h,001h,0f0h,078h,02dh,0b4h,01eh,069h,000h,000h,04bh,0a5h,01eh,04bh	; 5a8f  K....x-..i..K..K
	defb 04bh,0c2h,000h,000h,069h,00fh,04bh,0e1h,0b4h,00ch,000h,000h,034h,01eh,0e1h,078h	; 5a9f  K...i.K.....4..x
	defb 0c3h,000h,000h,000h,034h,02dh,0f0h,087h,02dh,000h,000h,000h,05ah,096h,0d2h,0f0h	; 5aaf  ....4-..-...Z...
	defb 0a5h,000h,000h,000h,078h,0d2h,087h,0f0h,02dh,000h,000h,001h,0b4h,0b4h,01eh,0e1h	; 5abf  ....x...-.......
	defb 078h,008h,000h,001h,0b4h,0e1h,078h,0c3h,0f0h,008h,000h,001h,0c3h,0c3h,0f0h,00fh	; 5acf  x.....x.........
	defb 0c3h,000h,000h,001h,0a5h,01eh,0c3h,01eh,0e1h,008h,000h,001h,0d2h,078h,00fh,03ch	; 5adf  .............x.<
	defb 096h,008h,000h,000h,078h,0c3h,00fh,0f0h,03ch,084h,000h,001h,0f0h,0e1h,078h,0e1h	; 5aef  ....x...<.....x.
	defb 078h,084h,000h,001h,0d2h,0f0h,0f0h,0c3h,0e1h,0c2h,000h,012h,087h,0f0h,0c3h,03ch	; 5aff  x..............<
	defb 087h,0c2h,000h,012h,0c3h,00fh,00fh,0f0h,01eh,0c2h,000h,001h,0e1h,00fh,078h,0e1h	; 5b0f  ..............x.
	defb 03ch,084h,000h,012h,078h,087h,0f0h,00fh,0f0h,04ah,000h,034h,0f0h,0f0h,0c3h,03ch	; 5b1f  <...x....J.4...<
	defb 0e1h,0e1h,000h,034h,0f0h,0f0h,00fh,0f0h,0b4h,069h,000h,05ah,0d2h,0c3h,03ch,00fh	; 5b2f  ...4.....i.Z..<.
	defb 069h,02dh,001h,0b4h,03ch,00fh,0c3h,078h,096h,069h,012h,04bh,04bh,03ch,096h,0f0h	; 5b3f  i-..<..x.i.KK<..
	defb 069h,0c2h,034h,0b4h,00fh,0f0h,03ch,0f0h,0f0h,00ch,025h,0c3h,0f0h,0c3h,03ch,0f0h	; 5b4f  i.4...<...%...<.
	defb 05ah,008h,012h,078h,00fh,00fh,01eh,0a5h,0a5h,000h,001h,00fh,000h,000h,001h,00fh	; 5b5f  Z..x............
	defb 00eh,000h	; 5b6f

; ----------------------------------------------------------------------
; DATOS dibujo_5B71: el tipo 9: 32 por 32 puntos, con su mascara
;   0x5b71..0x5c73  (258 bytes)
DATA_dibujo_5B71:
	defb 008h,020h,000h,000h,000h,002h,00ch,000h,00fh,008h,000h,000h,001h,02dh,0c3h,001h	; 5b71  . ...........-..
	defb 0f0h,084h,000h,000h,012h,0f0h,0f0h,00ch,03ch,0c2h,000h,000h,025h,0f0h,0f0h,0c2h	; 5b81  ........<...%...
	defb 078h,0c2h,000h,000h,078h,0f0h,0f0h,0e1h,0f0h,084h,000h,001h,0f0h,0f0h,0f0h,0f0h	; 5b91  x...x...........
	defb 03ch,0c2h,000h,003h,0f0h,0f0h,0f0h,0e1h,012h,086h,000h,034h,078h,0f0h,0f0h,0f0h	; 5ba1  <..........4x...
	defb 03ch,04ah,000h,069h,0b4h,0f0h,0f0h,0f0h,0b4h,086h,000h,069h,0f0h,0f0h,0f0h,0f0h	; 5bb1  <J.i.......i....
	defb 078h,04ah,001h,0e1h,0f0h,0f0h,0f0h,0e1h,0e1h,084h,001h,05ah,078h,078h,0f0h,0d2h	; 5bc1  xJ.........Zxx..
	defb 078h,084h,001h,0e1h,0a5h,0f0h,0d2h,02dh,0b4h,008h,000h,05ah,0d2h,02dh,04bh,0d2h	; 5bd1  x......-...Z.-K.
	defb 0c3h,000h,000h,034h,0f0h,0d2h,0b4h,0f0h,0c2h,000h,000h,012h,0f0h,0f0h,0f0h,0f0h	; 5be1  ...4............
	defb 084h,000h,000h,001h,0d2h,0e1h,0f0h,0f0h,008h,000h,000h,000h,03ch,0f0h,0f0h,0a5h	; 5bf1  ............<...
	defb 000h,000h,000h,001h,078h,0f0h,0f0h,0c2h,000h,000h,000h,016h,078h,0f0h,0f0h,0c2h	; 5c01  ....x.......x...
	defb 000h,000h,000h,069h,0b4h,0e1h,0f0h,086h,000h,000h,001h,0f0h,078h,0f0h,0f0h,0a5h	; 5c11  ...i........x...
	defb 008h,000h,001h,0e1h,03ch,0f0h,0f0h,05ah,084h,000h,001h,0d2h,087h,0f0h,0c3h,03ch	; 5c21  ....<..Z.......<
	defb 0c2h,000h,000h,05ah,0e1h,00fh,01eh,0c3h,0c2h,000h,000h,025h,0f0h,0f0h,0f0h,0e1h	; 5c31  ...Z.......%....
	defb 084h,000h,000h,003h,0f0h,0f0h,0f0h,0e1h,008h,000h,000h,000h,03ch,0f0h,0f0h,0c2h	; 5c41  ............<...
	defb 000h,000h,000h,000h,003h,0c3h,0d2h,00ch,000h,000h,000h,000h,000h,00ch,00dh,000h	; 5c51  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5c61  ................
	defb 000h,000h	; 5c71

; ----------------------------------------------------------------------
; DATOS dibujo_5C73: el tipo 9: 32 por 32 puntos, con su mascara
;   0x5c73..0x5d75  (258 bytes)
DATA_dibujo_5C73:
	defb 008h,020h,000h,000h,000h,002h,00ch,000h,000h,000h,000h,000h,001h,02dh,0c3h,000h	; 5c73  . ...........-..
	defb 000h,000h,000h,000h,012h,0f0h,0f0h,00ch,000h,000h,000h,000h,025h,0f0h,0f0h,0c2h	; 5c83  ............%...
	defb 000h,000h,000h,000h,078h,0f0h,0f0h,0e1h,000h,000h,000h,001h,0f0h,0f0h,0f0h,0f0h	; 5c93  ....x...........
	defb 008h,000h,000h,001h,0f0h,0f0h,0f0h,0e1h,000h,000h,000h,000h,078h,0f0h,0f0h,0f0h	; 5ca3  ............x...
	defb 008h,000h,000h,001h,0b4h,0f0h,0f0h,0f0h,084h,000h,000h,001h,0f0h,0f0h,0f0h,0f0h	; 5cb3  ................
	defb 008h,000h,000h,001h,0f0h,0f0h,0f0h,0e1h,000h,000h,000h,012h,078h,078h,0f0h,0d2h	; 5cc3  ............xx..
	defb 008h,000h,000h,001h,025h,0f0h,0d2h,02dh,000h,000h,000h,001h,05ah,02dh,04bh,0d2h	; 5cd3  ....%..-....Z-K.
	defb 00ch,000h,000h,016h,0f0h,0d2h,0b4h,0f0h,0c2h,000h,001h,05ah,0f0h,0f0h,0f0h,0f0h	; 5ce3  ...........Z....
	defb 086h,000h,012h,0e1h,0d2h,0e1h,0f0h,0f0h,04ah,000h,034h,0f0h,03ch,0f0h,0f0h,0a5h	; 5cf3  ........J.4.<...
	defb 086h,000h,034h,0b4h,078h,0f0h,0f0h,0d2h,04ah,000h,012h,04bh,078h,0f0h,0f0h,0d2h	; 5d03  ..4.x...J..Kx...
	defb 084h,000h,001h,02dh,0b4h,0e1h,0f0h,0b4h,008h,000h,001h,0f0h,078h,0f0h,0f0h,0a5h	; 5d13  ...-........x...
	defb 008h,000h,001h,0e1h,03ch,0f0h,0f0h,05ah,084h,000h,001h,0d2h,087h,0f0h,0c3h,03ch	; 5d23  ....<..Z.......<
	defb 0c2h,000h,000h,05ah,0e1h,00fh,01eh,0c3h,0c2h,000h,000h,025h,0f0h,0f0h,0f0h,0e1h	; 5d33  ...Z.......%....
	defb 084h,000h,000h,003h,0f0h,0f0h,0f0h,0e1h,008h,000h,000h,000h,03ch,0f0h,0f0h,0c2h	; 5d43  ............<...
	defb 000h,000h,000h,000h,003h,0c3h,0d2h,00ch,000h,000h,000h,000h,000h,00ch,00dh,000h	; 5d53  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5d63  ................
	defb 000h,000h	; 5d73

; ----------------------------------------------------------------------
; DATOS dibujo_5D75: el tipo 2: 24 por 16 puntos, con su mascara
;   0x5d75..0x5dd7  (98 bytes)
DATA_dibujo_5D75:
	defb 006h,010h,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 5d75  ................
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 5d85  ................
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 5d95  ................
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,02dh,00fh,00fh,00fh,04bh,05ah,087h,00fh,00fh	; 5da5  .......-...KZ...
	defb 00fh,01eh,0e1h,0e1h,00fh,00fh,00fh,03ch,05ah,078h,00fh,00fh,00fh,01eh,0e1h,0f0h	; 5db5  .......<Zx......
	defb 00fh,00fh,00fh,02dh,078h,0a5h,00fh,00fh,00fh,00fh,00fh,01eh,00fh,00fh,00fh,00fh	; 5dc5  ...-x...........
	defb 00fh,087h	; 5dd5

; ----------------------------------------------------------------------
; DATOS dibujo_5DD7: el tipo 2: 24 por 16 puntos, con su mascara
;   0x5dd7..0x5e39  (98 bytes)
DATA_dibujo_5DD7:
	defb 006h,010h,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 5dd7  ................
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 5de7  ................
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,01eh,0e1h,00fh,00fh,00fh,00fh,03ch	; 5df7  ...............<
	defb 0f0h,00fh,00fh,00fh,00fh,05ah,078h,0a5h,00fh,00fh,00fh,078h,0d2h,0d2h,00fh,00fh	; 5e07  .....Zx....x....
	defb 00fh,03ch,03ch,0b4h,00fh,00fh,00fh,096h,0f0h,069h,00fh,00fh,00fh,02dh,0a5h,0e1h	; 5e17  .<<......i...-..
	defb 00fh,00fh,00fh,078h,05ah,0c3h,00fh,00fh,00fh,02dh,0a5h,02dh,00fh,00fh,00fh,00fh	; 5e27  ...xZ....-.-....
	defb 00fh,00fh	; 5e37

; ----------------------------------------------------------------------
; DATOS dibujo_5E39: el tipo 2: 24 por 16 puntos, con su mascara
;   0x5e39..0x5e9b  (98 bytes)
DATA_dibujo_5E39:
	defb 006h,010h,00fh,00fh,078h,0c3h,00fh,00fh,00fh,00fh,0d2h,0f0h,0c3h,00fh,00fh,01eh	; 5e39  ....x...........
	defb 078h,078h,0e1h,00fh,00fh,01eh,0f0h,078h,087h,087h,00fh,00fh,0e1h,0d2h,0e1h,00fh	; 5e49  xx.....x........
	defb 00fh,00fh,078h,0e1h,0f0h,0c3h,00fh,00fh,03ch,0c3h,0f0h,0e1h,00fh,00fh,00fh,0f0h	; 5e59  ..x.....<.......
	defb 0e1h,0c3h,00fh,00fh,00fh,00fh,078h,00fh,00fh,00fh,00fh,02dh,02dh,02dh,00fh,00fh	; 5e69  ......x....---..
	defb 02dh,00fh,096h,0c3h,00fh,00fh,00fh,01eh,069h,0f0h,00fh,00fh,00fh,03ch,0f0h,0a5h	; 5e79  -.......i....<..
	defb 00fh,00fh,00fh,01eh,0f0h,04bh,00fh,00fh,00fh,00fh,0d2h,0a5h,00fh,00fh,00fh,00fh	; 5e89  .....K..........
	defb 00fh,00fh	; 5e99

; ----------------------------------------------------------------------
; DATOS dibujo_5E9B: el tipo 2: 24 por 16 puntos, con su mascara
;   0x5e9b..0x5efd  (98 bytes)
DATA_dibujo_5E9B:
	defb 006h,010h,00fh,03ch,0c3h,04bh,00fh,00fh,00fh,078h,0b4h,00fh,00fh,00fh,00fh,0f0h	; 5e9b  ...<.K...x......
	defb 078h,0c3h,0c3h,00fh,00fh,0f0h,0f0h,0f0h,0e1h,00fh,01eh,0f0h,096h,0f0h,0c3h,087h	; 5eab  x...............
	defb 01eh,096h,0e1h,0f0h,00fh,00fh,03ch,0e1h,0d2h,0f0h,087h,00fh,03ch,078h,0f0h,03ch	; 5ebb  ......<.....<x.<
	defb 087h,00fh,03ch,0f0h,0c3h,01eh,00fh,00fh,01eh,0f0h,087h,00fh,04bh,00fh,00fh,0d2h	; 5ecb  ..<.........K...
	defb 00fh,00fh,0b4h,069h,00fh,00fh,01eh,01eh,05ah,0d2h,00fh,00fh,00fh,01eh,0f0h,078h	; 5edb  ...i....Z......x
	defb 00fh,00fh,00fh,03ch,05ah,0e1h,00fh,00fh,00fh,00fh,0e1h,087h,00fh,00fh,00fh,00fh	; 5eeb  ...<Z...........
	defb 00fh,00fh	; 5efb

; ----------------------------------------------------------------------
; DATOS dibujo_5EFD: el tipo 2: 24 por 16 puntos, con su mascara
;   0x5efd..0x5f5f  (98 bytes)
DATA_dibujo_5EFD:
	defb 006h,010h,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 5efd  ................
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,02dh,00fh,00fh,00fh	; 5f0d  ............-...
	defb 00fh,00fh,0e1h,087h,00fh,00fh,00fh,03ch,096h,0c3h,00fh,00fh,00fh,078h,078h,087h	; 5f1d  .......<.....xx.
	defb 00fh,00fh,00fh,0f0h,0f0h,00fh,00fh,00fh,01eh,0f0h,0c3h,087h,00fh,00fh,02dh,0f0h	; 5f2d  ..............-.
	defb 0d2h,087h,02dh,04bh,03ch,078h,03ch,00fh,05ah,087h,05ah,087h,0e1h,087h,0d2h,04bh	; 5f3d  ..-K<x<.Z.Z....K
	defb 03ch,0f0h,04bh,00fh,069h,087h,00fh,087h,087h,00fh,01eh,00fh,00fh,00fh,00fh,00fh	; 5f4d  <.K.i...........
	defb 00fh,00fh	; 5f5d

; ----------------------------------------------------------------------
; DATOS dibujo_5F5F: el tipo 2: 24 por 16 puntos, con su mascara
;   0x5f5f..0x5fc1  (98 bytes)
DATA_dibujo_5F5F:
	defb 006h,010h,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 5f5f  ................
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 5f6f  ................
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 5f7f  ................
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,078h	; 5f8f  ...............x
	defb 04bh,00fh,00fh,00fh,01eh,0d2h,0e1h,00fh,00fh,00fh,00fh,0f0h,0c3h,00fh,00fh,00fh	; 5f9f  K...............
	defb 01eh,03ch,02dh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 5faf  .<-.............
	defb 00fh,00fh	; 5fbf

; ----------------------------------------------------------------------
; DATOS dibujo_5FC1: el tipo 5: 24 por 40 puntos, con su mascara
;   0x5fc1..0x60b3  (242 bytes)
DATA_dibujo_5FC1:
	defb 006h,028h,000h,000h,000h,00ch,008h,000h,000h,000h,00fh,0c3h,086h,000h,000h,003h	; 5fc1  .(..............
	defb 0f0h,0f0h,02dh,000h,000h,034h,078h,0f0h,0c2h,000h,000h,078h,0f0h,0f0h,0e1h,000h	; 5fd1  ..-..4x....x....
	defb 001h,0f0h,0f0h,0b4h,0f0h,008h,001h,0e1h,0f0h,05ah,0f0h,084h,000h,03ch,02dh,0d2h	; 5fe1  .........Z...<-.
	defb 0f0h,00ch,000h,003h,05ah,0d2h,0f0h,0c2h,00ch,012h,0f0h,0b4h,0f0h,084h,0c3h,001h	; 5ff1  ....Z...........
	defb 0f0h,0d2h,0b4h,008h,078h,00fh,078h,04bh,0c3h,084h,016h,069h,0f0h,0b4h,03ch,008h	; 6001  ....x.xK...i..<.
	defb 025h,0b4h,069h,078h,0f0h,084h,034h,078h,01eh,00fh,0f0h,0c2h,012h,0f0h,0c3h,0f0h	; 6011  %.ix..4x........
	defb 078h,04ah,025h,0f0h,0f0h,0f0h,0a5h,084h,034h,087h,0f0h,0f0h,0c3h,00ch,012h,0d2h	; 6021  xJ%.....4.......
	defb 03ch,0e1h,02dh,084h,001h,0e1h,0c3h,01eh,05ah,008h,000h,00fh,0e1h,0e1h,0a5h,000h	; 6031  <.-.....Z.......
	defb 001h,05ah,069h,0d2h,04ah,000h,012h,0a5h,03ch,0e1h,00ch,000h,025h,0e1h,0c3h,01eh	; 6041  .Zi.J...<...%...
	defb 086h,000h,078h,0f0h,03ch,0f0h,04ah,000h,04bh,0f0h,0f0h,0f0h,0c2h,000h,034h,03ch	; 6051  ..x.<.J.K.....4<
	defb 0d2h,0c3h,084h,000h,034h,0c3h,02dh,03ch,008h,000h,025h,0e1h,0f0h,0e1h,000h,000h	; 6061  ....4.-<..%.....
	defb 012h,0c3h,0f0h,086h,000h,000h,001h,0e1h,0f0h,00ch,000h,000h,000h,04bh,078h,0c2h	; 6071  .............Kx.
	defb 000h,000h,000h,03ch,04bh,02dh,000h,000h,000h,05ah,03ch,0c2h,000h,000h,001h,03ch	; 6081  ...<K-...Z<....<
	defb 03ch,0a5h,000h,000h,012h,0c3h,0d2h,0f0h,008h,000h,025h,0b4h,0f0h,0e1h,000h,000h	; 6091  <.........%.....
	defb 034h,0b4h,0f0h,086h,000h,000h,012h,0d2h,0e1h,008h,000h,000h,001h,00dh,00eh,000h	; 60a1  4...............
	defb 000h,000h	; 60b1

; ----------------------------------------------------------------------
; DATOS dibujo_60B3: el tipo 5: 8 por 16 puntos, con su mascara
;   0x60b3..0x60d5  (34 bytes)
DATA_dibujo_60B3:
	defb 002h,010h,001h,084h,001h,084h,001h,084h,001h,084h,001h,084h,001h,084h,001h,084h	; 60b3  ................
	defb 001h,084h,001h,084h,001h,084h,001h,084h,001h,084h,001h,084h,001h,084h,001h,084h	; 60c3  ................
	defb 001h,084h	; 60d3

; ----------------------------------------------------------------------
; DATOS dibujo_60D5: el tipo 5: 24 por 8 puntos, con su mascara
;   0x60d5..0x6107  (50 bytes)
DATA_dibujo_60D5:
	defb 006h,008h,000h,000h,000h,000h,00fh,00fh,000h,000h,003h,00fh,0f0h,0f0h,000h,000h	; 60d5  ................
	defb 03ch,0f0h,0c3h,00fh,000h,003h,0f0h,00fh,00ch,000h,001h,03ch,0c3h,000h,000h,000h	; 60e5  <..........<....
	defb 012h,0f0h,00ch,000h,000h,000h,001h,0c3h,000h,000h,000h,000h,000h,00ch,000h,000h	; 60f5  ................
	defb 000h,000h	; 6105

; ----------------------------------------------------------------------
; DATOS dibujo_6107: el tipo 5: 24 por 8 puntos, con su mascara
;   0x6107..0x6139  (50 bytes)
DATA_dibujo_6107:
	defb 006h,008h,000h,000h,000h,000h,00fh,00fh,000h,000h,003h,00fh,0f0h,0f0h,000h,003h	; 6107  ................
	defb 03ch,0f0h,0c3h,00fh,001h,03ch,0f0h,00fh,00ch,000h,012h,0f0h,00fh,000h,000h,000h	; 6117  <....<..........
	defb 034h,04bh,000h,000h,000h,000h,003h,084h,000h,000h,000h,000h,001h,084h,000h,000h	; 6127  4K..............
	defb 000h,000h	; 6137

; ----------------------------------------------------------------------
; DATOS dibujo_6139: el tipo 18: 16 por 24 puntos, con su mascara
;   0x6139..0x619b  (98 bytes)
DATA_dibujo_6139:
	defb 004h,018h,000h,000h,000h,000h,000h,000h,000h,000h,00fh,000h,000h,000h,0f0h,00ch	; 6139  ................
	defb 000h,000h,0f0h,0c3h,000h,000h,0f0h,0f0h,00bh,000h,0f0h,0f0h,0b4h,00ch,0f0h,0f0h	; 6149  ................
	defb 0d2h,0c2h,0f0h,0f0h,0e1h,084h,0f0h,0f0h,0f0h,008h,0f0h,0f0h,0f0h,008h,0f0h,0f0h	; 6159  ................
	defb 0f0h,008h,0e1h,0f0h,0f0h,008h,0d2h,0f0h,0f0h,008h,0d2h,0f0h,0f0h,008h,0b4h,0f0h	; 6169  ................
	defb 0e1h,000h,0b4h,0f0h,0c2h,000h,0b4h,0f0h,084h,000h,0b4h,0e1h,008h,000h,0d2h,0c2h	; 6179  ................
	defb 000h,000h,01eh,0e1h,000h,000h,001h,0f0h,008h,000h,000h,03ch,008h,000h,000h,003h	; 6189  ...........<....
	defb 000h,000h	; 6199

; ----------------------------------------------------------------------
; DATOS dibujo_619B: el tipo 18: 16 por 24 puntos, con su mascara
;   0x619b..0x61fd  (98 bytes)
DATA_dibujo_619B:
	defb 004h,018h,00fh,000h,001h,008h,0f0h,00ch,012h,084h,0f0h,0c3h,034h,008h,0f0h,0f0h	; 619b  ............4...
	defb 01ah,084h,0f0h,0f0h,0b4h,008h,0f0h,0f0h,0d2h,008h,0f0h,0f0h,0e1h,000h,0f0h,0f0h	; 61ab  ................
	defb 0e1h,000h,0f0h,0f0h,0f0h,008h,0f0h,0f0h,0f0h,008h,0f0h,0f0h,0f0h,008h,0d2h,0f0h	; 61bb  ................
	defb 0f0h,00ah,0e1h,0f0h,0f0h,02dh,0f0h,078h,0e1h,0e1h,0f0h,0b4h,0f0h,0c2h,0f0h,0d2h	; 61cb  .....-.x........
	defb 0f0h,084h,0f0h,00dh,078h,008h,0c3h,000h,007h,000h,00ch,000h,000h,000h,000h,000h	; 61db  ....x...........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 61eb  ................
	defb 000h,000h	; 61fb

; ----------------------------------------------------------------------
; DATOS dibujo_61FD: el tipo 18: 24 por 24 puntos, con su mascara
;   0x61fd..0x628f  (146 bytes)
DATA_dibujo_61FD:
	defb 006h,018h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 61fd  ................
	defb 000h,000h,003h,00fh,000h,000h,000h,003h,03ch,0f0h,000h,000h,000h,03ch,0f0h,0f0h	; 620d  ........<....<..
	defb 000h,003h,00fh,0f0h,0f0h,0f0h,000h,03ch,0e1h,03ch,0f0h,0f0h,001h,0e1h,0d2h,0c3h	; 621d  .......<.<......
	defb 0f0h,0f0h,012h,0d2h,03ch,0f0h,078h,0f0h,034h,0a5h,0d2h,0f0h,0b4h,0f0h,034h,05ah	; 622d  ....<.x.4.....4Z
	defb 0a5h,0f0h,0d2h,0f0h,003h,03ch,0d2h,03ch,03ch,0f0h,034h,0c3h,0f0h,0c3h,0d2h,0f0h	; 623d  .....<.<<.4.....
	defb 069h,078h,078h,0d2h,0e1h,0f0h,034h,03ch,078h,0e1h,0d2h,0f0h,003h,0e1h,0f0h,0d2h	; 624d  ixx...4<x.......
	defb 03ch,0f0h,000h,01eh,0f0h,02dh,0d2h,078h,000h,001h,078h,0e1h,0e1h,0b4h,000h,000h	; 625d  <....-.x..x.....
	defb 00fh,0f0h,078h,05ah,000h,000h,05ah,078h,087h,0f0h,000h,000h,034h,078h,0f0h,00fh	; 626d  ..xZ..Zx....4x..
	defb 000h,000h,003h,05ah,0f0h,008h,000h,000h,000h,025h,0a5h,000h,000h,000h,000h,003h	; 627d  ...Z.....%......
	defb 00eh,000h	; 628d

; ----------------------------------------------------------------------
; DATOS dibujo_628F: el tipo 18: 24 por 24 puntos, con su mascara
;   0x628f..0x6321  (146 bytes)
DATA_dibujo_628F:
	defb 006h,018h,000h,000h,000h,000h,007h,00fh,000h,000h,000h,003h,078h,0f0h,000h,000h	; 628f  ............x...
	defb 000h,03ch,0f0h,0f0h,000h,003h,00fh,0f0h,0f0h,0f0h,000h,03ch,0e1h,03ch,0f0h,0f0h	; 629f  .<.........<.<..
	defb 001h,0e1h,0d2h,0c3h,0f0h,0f0h,012h,0d2h,03ch,0f0h,078h,0f0h,034h,0a5h,0d2h,0f0h	; 62af  ........<.x.4...
	defb 0b4h,0f0h,034h,05ah,0a5h,0f0h,0d2h,0f0h,003h,03ch,0d2h,03ch,01eh,0f0h,034h,0c3h	; 62bf  ..4Z.....<.<..4.
	defb 0f0h,0c3h,0c3h,0f0h,069h,078h,078h,0d2h,0e1h,0f0h,034h,03ch,078h,0e1h,0d2h,05ah	; 62cf  ....ixx...4<x..Z
	defb 003h,0e1h,0f0h,0d2h,03ch,0a5h,000h,01eh,0f0h,03ch,0b4h,0e1h,000h,025h,078h,0f0h	; 62df  ....<....<...%x.
	defb 0d2h,0d2h,000h,078h,087h,0f0h,0e1h,03ch,001h,0f0h,0c2h,078h,0f0h,078h,001h,0b4h	; 62ef  ...x...<...x.x..
	defb 085h,0f0h,0e1h,00fh,000h,05ah,01ah,0f0h,0c2h,000h,000h,007h,012h,078h,084h,000h	; 62ff  .....Z.......x..
	defb 000h,000h,001h,0d2h,008h,000h,000h,000h,000h,00fh,000h,000h,000h,000h,000h,000h	; 630f  ................
	defb 000h,000h	; 631f

; ----------------------------------------------------------------------
; DATOS dibujo_6321: el tipo 18: 24 por 24 puntos, con su mascara
;   0x6321..0x63b3  (146 bytes)
DATA_dibujo_6321:
	defb 006h,018h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6321  ................
	defb 000h,000h,003h,00fh,000h,000h,000h,003h,03ch,0f0h,000h,000h,000h,03ch,0f0h,0f0h	; 6331  ........<....<..
	defb 000h,003h,00fh,0f0h,0f0h,0f0h,000h,03ch,0f0h,03ch,0f0h,0f0h,001h,0f0h,0f0h,0c3h	; 6341  .......<.<......
	defb 0f0h,0f0h,012h,0d2h,0f0h,0f0h,078h,0f0h,034h,0b4h,0d2h,0f0h,0b4h,0f0h,025h,0f0h	; 6351  ......x.4.....%.
	defb 0e1h,0f0h,0d2h,0f0h,003h,03ch,0f0h,0f0h,0d2h,0f0h,034h,0c3h,0f0h,0d2h,0e1h,0f0h	; 6361  .....<....4.....
	defb 069h,0f0h,078h,0d2h,0e1h,0f0h,034h,0b4h,069h,0e1h,0d2h,0f0h,003h,0e1h,0d2h,05ah	; 6371  i.x...4.i......Z
	defb 03ch,0f0h,000h,01eh,0e1h,0b4h,0f0h,0f0h,001h,096h,078h,0f0h,0f0h,0f0h,000h,02dh	; 6381  <.........x....-
	defb 087h,0f0h,0f0h,078h,000h,002h,05ah,078h,0e1h,0f0h,000h,000h,034h,078h,0f0h,00fh	; 6391  ...x..Zx....4x..
	defb 000h,000h,003h,05ah,0f0h,008h,000h,000h,000h,025h,0a5h,000h,000h,000h,000h,003h	; 63a1  ...Z.....%......
	defb 00eh,000h	; 63b1

; ----------------------------------------------------------------------
; DATOS dibujo_63B3: el tipo 18: 24 por 24 puntos, con su mascara
;   0x63b3..0x6445  (146 bytes)
DATA_dibujo_63B3:
	defb 006h,018h,002h,000h,000h,000h,007h,00fh,025h,000h,002h,003h,078h,0f0h,012h,008h	; 63b3  ........%...x...
	defb 025h,03ch,0f0h,0f0h,005h,007h,05ah,078h,0f0h,0f0h,04ah,078h,0a5h,03ch,0f0h,0f0h	; 63c3  %<....Zx..Jx.<..
	defb 005h,0f0h,0d2h,0c3h,0f0h,0f0h,012h,0d2h,0f0h,0f0h,078h,0f0h,034h,0b4h,0d2h,0f0h	; 63d3  ..........x.4...
	defb 0b4h,0f0h,025h,0f0h,0e1h,0f0h,0d2h,0f0h,003h,03ch,0f0h,0f0h,0d2h,0f0h,034h,0c3h	; 63e3  ..%......<....4.
	defb 0d2h,0d2h,0e1h,0f0h,069h,0f0h,02dh,0d2h,0e1h,0f0h,034h,0b4h,05ah,0e1h,0d2h,0f0h	; 63f3  ....i.-...4.Z...
	defb 003h,0e1h,0f0h,0d2h,03ch,0f0h,006h,01eh,0f0h,0b4h,0f0h,0f0h,069h,025h,078h,0f0h	; 6403  ....<.......i%x.
	defb 0f0h,0f0h,04ah,078h,087h,0f0h,0f0h,0d2h,005h,0f0h,0c2h,078h,0f0h,078h,001h,0b4h	; 6413  ..Jx.......x.x..
	defb 085h,0f0h,0e1h,00fh,000h,078h,01ah,0f0h,0c2h,000h,000h,007h,012h,078h,084h,000h	; 6423  .....x.......x..
	defb 000h,000h,001h,0d2h,008h,000h,000h,000h,000h,00fh,000h,000h,000h,000h,000h,000h	; 6433  ................
	defb 000h,000h	; 6443

; ----------------------------------------------------------------------
; DATOS dibujo_6445: el tipo 18: 24 por 24 puntos, con su mascara
;   0x6445..0x64d7  (146 bytes)
DATA_dibujo_6445:
	defb 006h,018h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6445  ................
	defb 000h,000h,003h,00fh,000h,000h,000h,003h,03ch,0f0h,000h,000h,000h,03ch,0f0h,0f0h	; 6455  ........<....<..
	defb 000h,003h,00fh,0f0h,0f0h,0f0h,000h,03ch,0f0h,03ch,0f0h,0f0h,001h,0f0h,0f0h,0c3h	; 6465  .......<.<......
	defb 0f0h,0f0h,012h,0f0h,0f0h,0f0h,078h,0f0h,034h,0d2h,0f0h,0f0h,0b4h,0f0h,034h,078h	; 6475  ......x.4.....4x
	defb 0d2h,0f0h,0d2h,0f0h,003h,03ch,0f0h,0f0h,0d2h,0f0h,034h,0c3h,0f0h,0d2h,0e1h,0f0h	; 6485  .....<....4.....
	defb 069h,0f0h,078h,0d2h,0e1h,0f0h,034h,0b4h,078h,0e1h,0d2h,0f0h,003h,0e1h,0f0h,0d2h	; 6495  i.x...4.x.......
	defb 03ch,0f0h,000h,01eh,0f0h,0b4h,0f0h,0f0h,000h,001h,078h,0f0h,0f0h,0d2h,000h,000h	; 64a5  <.........x.....
	defb 00fh,0f0h,0f0h,078h,000h,000h,05ah,078h,0e1h,0f0h,000h,000h,034h,078h,0f0h,00fh	; 64b5  ...x..Zx....4x..
	defb 000h,000h,003h,05ah,0f0h,008h,000h,000h,000h,025h,0a5h,000h,000h,000h,000h,003h	; 64c5  ...Z.....%......
	defb 00eh,000h	; 64d5

; ----------------------------------------------------------------------
; DATOS dibujo_64D7: el tipo 18: 24 por 24 puntos, con su mascara
;   0x64d7..0x6569  (146 bytes)
DATA_dibujo_64D7:
	defb 006h,018h,000h,000h,000h,000h,007h,00fh,000h,000h,000h,003h,078h,0f0h,000h,000h	; 64d7  ............x...
	defb 000h,03ch,0f0h,0f0h,000h,003h,00fh,0f0h,0f0h,0f0h,000h,03ch,0f0h,03ch,0f0h,0f0h	; 64e7  .<.........<.<..
	defb 001h,0f0h,0f0h,0c3h,0f0h,0f0h,012h,0f0h,0f0h,0f0h,078h,0f0h,034h,0d2h,0f0h,0f0h	; 64f7  ..........x.4...
	defb 0b4h,0f0h,034h,078h,0d2h,0f0h,0d2h,0f0h,003h,03ch,0f0h,0f0h,0d2h,0f0h,034h,0c3h	; 6507  ..4x.....<....4.
	defb 0f0h,0d2h,0e1h,0f0h,069h,0f0h,078h,0d2h,0e1h,0f0h,034h,0b4h,078h,0e1h,0d2h,0f0h	; 6517  ....i.x...4.x...
	defb 003h,0e1h,0f0h,0d2h,03ch,0f0h,000h,01eh,0f0h,03ch,0f0h,0f0h,000h,025h,078h,0f0h	; 6527  ....<....<...%x.
	defb 0f0h,0f0h,000h,078h,087h,0f0h,0f0h,0d2h,001h,0f0h,0c2h,078h,0f0h,078h,001h,0b4h	; 6537  ...x.......x.x..
	defb 085h,0f0h,0e1h,00fh,000h,05ah,01ah,0f0h,0c2h,000h,000h,007h,012h,078h,084h,000h	; 6547  .....Z.......x..
	defb 000h,000h,001h,0b4h,008h,000h,000h,000h,000h,00fh,000h,000h,000h,000h,000h,000h	; 6557  ................
	defb 000h,000h	; 6567

; ----------------------------------------------------------------------
; DATOS dibujo_6569: el tipo 4: 16 por 32 puntos, con su mascara
;   0x6569..0x65eb  (130 bytes)
DATA_dibujo_6569:
	defb 004h,020h,001h,000h,000h,008h,012h,008h,001h,084h,034h,008h,001h,0c2h,034h,008h	; 6569  . ........4...4.
	defb 001h,0c2h,034h,084h,001h,0c2h,03ch,0c3h,00fh,00fh,0d2h,0e1h,0f0h,0f0h,00fh,0f0h	; 6579  ..4...<.........
	defb 00fh,00fh,000h,078h,0d2h,008h,000h,034h,0a5h,000h,000h,034h,04ah,000h,000h,034h	; 6589  ...x...4...4J..4
	defb 086h,000h,000h,034h,04ah,000h,000h,034h,086h,000h,000h,034h,04ah,000h,000h,034h	; 6599  ...4J..4...4J..4
	defb 086h,000h,000h,034h,04ah,000h,000h,034h,086h,000h,000h,034h,04ah,000h,000h,034h	; 65a9  ...4J..4...4J..4
	defb 086h,000h,000h,034h,04ah,000h,000h,034h,086h,000h,000h,034h,04ah,000h,000h,034h	; 65b9  ...4J..4...4J..4
	defb 086h,000h,000h,034h,04ah,000h,000h,034h,086h,000h,001h,034h,04ah,00ch,012h,03ch	; 65c9  ...4J..4...4J..<
	defb 087h,0c2h,025h,0a5h,05ah,086h,012h,0d2h,0b4h,069h,001h,069h,0d2h,0c2h,000h,006h	; 65d9  ..%.Z....i.i....
	defb 00dh,00ch	; 65e9

; ----------------------------------------------------------------------
; DATOS dibujo_65EB: el tipo 4: 24 por 16 puntos, con su mascara
;   0x65eb..0x664d  (98 bytes)
DATA_dibujo_65EB:
	defb 006h,010h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 65eb  ................
	defb 000h,00fh,00ch,000h,000h,007h,003h,0f0h,0c3h,000h,000h,078h,03ch,0f0h,0f0h,00ch	; 65fb  ...........x<...
	defb 00fh,0f0h,0f0h,0f0h,078h,0c3h,0e1h,0f0h,0e1h,0c3h,0b4h,0f0h,00fh,078h,0f0h,03ch	; 660b  ....x........x.<
	defb 05ah,069h,000h,034h,0f0h,0e1h,0a5h,0c2h,000h,012h,0a5h,0d2h,05ah,084h,000h,001h	; 661b  Zi.4........Z...
	defb 0d2h,02dh,0b4h,008h,000h,000h,03ch,0f0h,0c3h,000h,000h,000h,003h,00fh,00ch,000h	; 662b  .-....<.........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 663b  ................
	defb 000h,000h	; 664b

; ----------------------------------------------------------------------
; DATOS dibujo_664D: el tipo 4: 24 por 16 puntos, con su mascara
;   0x664d..0x66af  (98 bytes)
DATA_dibujo_664D:
	defb 006h,010h,000h,000h,000h,00fh,00ch,000h,000h,000h,007h,0f0h,0c2h,000h,000h,001h	; 664d  ................
	defb 078h,0f0h,02dh,008h,000h,016h,0f0h,0e1h,0f0h,084h,000h,078h,0f0h,0d2h,0f0h,0c2h	; 665d  x.-........x....
	defb 00fh,0f0h,0f0h,0f0h,0f0h,0e1h,0e1h,0f0h,0f0h,0f0h,0f0h,0b4h,00fh,078h,0f0h,0f0h	; 666d  .............x..
	defb 05ah,04bh,000h,016h,0a5h,0a5h,0a5h,084h,000h,001h,05ah,05ah,04bh,008h,000h,000h	; 667d  ZK........ZZK...
	defb 007h,00fh,00eh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 668d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 669d  ................
	defb 000h,000h	; 66ad

; ----------------------------------------------------------------------
; DATOS dibujo_66AF: el tipo 4: 24 por 16 puntos, con su mascara
;   0x66af..0x6711  (98 bytes)
DATA_dibujo_66AF:
	defb 006h,010h,000h,000h,003h,00fh,00ch,000h,000h,000h,03ch,0f0h,0c3h,000h,000h,001h	; 66af  ..........<.....
	defb 0f0h,02dh,0f0h,008h,000h,012h,0a5h,0d2h,05ah,084h,000h,034h,05ah,0e1h,0a5h,0c2h	; 66bf  .-......Z..4Z...
	defb 00fh,078h,0f0h,03ch,05ah,0e1h,0e1h,0f0h,0e1h,0c3h,0b4h,0f0h,00fh,0f0h,0f0h,0f0h	; 66cf  .x.<Z...........
	defb 078h,0c3h,000h,078h,03ch,0f0h,0f0h,00ch,000h,007h,003h,0f0h,0c3h,000h,000h,000h	; 66df  x..x<...........
	defb 000h,00fh,00ch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 66ef  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 66ff  ................
	defb 000h,000h	; 670f

; ----------------------------------------------------------------------
; DATOS dibujo_6711: el tipo 4: 24 por 16 puntos, con su mascara
;   0x6711..0x6773  (98 bytes)
DATA_dibujo_6711:
	defb 006h,010h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6711  ................
	defb 007h,00fh,00eh,000h,000h,001h,05ah,05ah,04bh,008h,000h,016h,0a5h,0a5h,0a5h,084h	; 6721  ......ZZK.......
	defb 00fh,078h,0f0h,0f0h,0d2h,04bh,0e1h,0f0h,0f0h,0f0h,0f0h,0f0h,00fh,0f0h,0f0h,0f0h	; 6731  .x...K..........
	defb 0f0h,0e1h,000h,078h,0f0h,0d2h,0f0h,0c2h,000h,016h,0f0h,0e1h,0f0h,084h,000h,001h	; 6741  ...x............
	defb 078h,0f0h,02dh,008h,000h,000h,007h,0f0h,0c2h,000h,000h,000h,000h,00fh,00ch,000h	; 6751  x.-.............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6761  ................
	defb 000h,000h	; 6771

; ----------------------------------------------------------------------
; DATOS dibujo_6773: el tipo 6: 32 por 32 puntos, con su mascara
;   0x6773..0x6875  (258 bytes)
DATA_dibujo_6773:
	defb 008h,020h,001h,00eh,00ch,000h,00fh,00ch,000h,000h,012h,0e1h,0c2h,003h,0f0h,0c3h	; 6773  . ..............
	defb 000h,000h,034h,0f0h,069h,034h,0f0h,0f0h,00ch,000h,078h,0f0h,0b4h,078h,0f0h,0e1h	; 6783  ..4.i4....x..x..
	defb 0c2h,000h,02dh,05ah,04bh,0c3h,0f0h,0f0h,0e1h,000h,078h,0f0h,0c3h,03ch,03ch,0f0h	; 6793  ..-ZK.....x..<<.
	defb 0f0h,008h,034h,0e1h,00ch,02dh,00fh,0f0h,0e1h,000h,003h,0d2h,0c3h,078h,078h,078h	; 67a3  ..4..-.......xxx
	defb 0f0h,008h,000h,00fh,0f0h,03ch,0f0h,0b4h,0e1h,084h,000h,069h,00fh,003h,0f0h,0d2h	; 67b3  .....<.....i....
	defb 0f0h,008h,000h,078h,084h,00dh,078h,0c3h,0e1h,000h,001h,0f0h,0c3h,096h,0f0h,087h	; 67c3  ...x..x.........
	defb 04bh,000h,001h,0b4h,0b4h,0c3h,0f0h,02dh,0b4h,008h,000h,069h,0e1h,0a5h,00fh,0d2h	; 67d3  K......-...i....
	defb 0f0h,084h,000h,016h,05ah,078h,078h,03ch,078h,0c2h,000h,001h,00fh,05ah,087h,0f0h	; 67e3  ....Zxx<x....Z..
	defb 0f0h,0a5h,000h,000h,001h,0b4h,0f0h,0f0h,0b4h,00eh,000h,000h,000h,078h,0f0h,0e1h	; 67f3  .............x..
	defb 04bh,0c3h,000h,000h,001h,078h,0f0h,0d2h,078h,0a5h,000h,000h,016h,0b4h,0e1h,0a5h	; 6803  K....x..x.......
	defb 0b4h,0c3h,000h,007h,078h,0c3h,05ah,05ah,03ch,0a5h,000h,078h,0b4h,0e1h,0a5h,087h	; 6813  ....x.ZZ<..x....
	defb 0f0h,04ah,001h,0f0h,0d2h,0f0h,04bh,03ch,0e1h,084h,001h,0f0h,0e1h,0f0h,0e1h,0f0h	; 6823  .J....K<........
	defb 0b4h,008h,000h,04bh,087h,078h,0e1h,0f0h,0c3h,000h,000h,03ch,008h,034h,0f0h,078h	; 6833  ...K.x.....<.4.x
	defb 0b4h,008h,001h,0c3h,084h,003h,0f0h,0b4h,03ch,084h,000h,03ch,04ah,012h,03ch,0c3h	; 6843  ........<..<J.<.
	defb 0b4h,0c2h,003h,0f0h,0c2h,012h,0c3h,0f0h,069h,0e1h,034h,078h,0c2h,012h,0b4h,00fh	; 6853  ........i.4x....
	defb 096h,0e1h,034h,0f0h,00ch,001h,0e1h,0c3h,009h,0c2h,003h,00fh,000h,000h,00fh,00ch	; 6863  ..4.............
	defb 000h,00ch	; 6873

; ----------------------------------------------------------------------
; DATOS dibujo_6875: el tipo 6: 32 por 32 puntos, con su mascara
;   0x6875..0x6977  (258 bytes)
DATA_dibujo_6875:
	defb 008h,020h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00fh,00ch	; 6875  . ..............
	defb 000h,000h,000h,000h,000h,003h,0f0h,0c2h,008h,000h,000h,000h,00ch,034h,0f0h,0e1h	; 6885  .............4..
	defb 084h,000h,000h,001h,0c2h,078h,0f0h,0f0h,0c2h,000h,001h,00fh,0e1h,078h,078h,0f0h	; 6895  .....x.......xx.
	defb 0e1h,000h,012h,0f0h,069h,0c3h,0f0h,0f0h,0c2h,000h,025h,04bh,087h,0b4h,03ch,0f0h	; 68a5  ....i.....%K..<.
	defb 0e1h,000h,034h,0f0h,00fh,02dh,02dh,0f0h,0e1h,000h,034h,0e1h,0c3h,078h,078h,078h	; 68b5  ..4..--...4..xxx
	defb 0d2h,008h,012h,0f0h,0f0h,03ch,0f0h,0a5h,0e1h,000h,001h,00fh,00fh,03ch,0f0h,087h	; 68c5  .....<.......<..
	defb 04bh,000h,012h,0f0h,00fh,096h,0f0h,02dh,0b4h,008h,034h,0e1h,0f0h,02dh,00fh,0d2h	; 68d5  K......-..4..-..
	defb 0f0h,084h,034h,0f0h,0a5h,078h,078h,03ch,078h,0c2h,012h,05ah,05ah,05ah,087h,0f0h	; 68e5  ..4..xx<x..ZZZ..
	defb 0f0h,0a5h,001h,00fh,00fh,0b4h,0f0h,0f0h,03ch,00eh,000h,000h,000h,078h,0f0h,0e1h	; 68f5  ........<....x..
	defb 04bh,0c3h,000h,000h,001h,078h,0f0h,0d2h,078h,0a5h,000h,000h,016h,0b4h,0e1h,0a5h	; 6905  K....x..x.......
	defb 0b4h,0c3h,000h,007h,078h,0c3h,05ah,04bh,078h,0a5h,000h,078h,0b4h,0e1h,0a5h,01eh	; 6915  ....x.ZKx..x....
	defb 0e1h,0c2h,001h,0f0h,0d2h,0f0h,04bh,078h,0b4h,00ch,001h,0f0h,0e1h,0f0h,0e1h,0f0h	; 6925  ......Kx........
	defb 0c3h,000h,000h,04bh,087h,078h,0f0h,078h,0a5h,000h,000h,03ch,008h,034h,0f0h,0b4h	; 6935  ...K.x.x...<.4..
	defb 078h,008h,001h,0c3h,084h,003h,0f0h,0c3h,0b4h,084h,000h,03ch,04ah,012h,03ch,0f0h	; 6945  x..........<J.<.
	defb 0b4h,0c2h,003h,0f0h,0c2h,012h,0c3h,0f0h,069h,0e1h,034h,078h,0c2h,012h,0b4h,00fh	; 6955  ........i.4x....
	defb 096h,0e1h,034h,0f0h,00ch,001h,0e1h,0c3h,009h,0c2h,003h,00fh,000h,000h,00fh,00ch	; 6965  ..4.............
	defb 000h,00ch	; 6975

; ----------------------------------------------------------------------
; DATOS dibujo_6977: el tipo 13: 16 por 16 puntos, con su mascara
;   0x6977..0x69b9  (66 bytes)
DATA_dibujo_6977:
	defb 004h,010h,000h,000h,000h,000h,000h,00eh,000h,000h,001h,0e1h,000h,000h,016h,078h	; 6977  ...............x
	defb 008h,000h,069h,0f0h,086h,000h,016h,0e1h,0e1h,000h,001h,069h,0f0h,008h,001h,0f0h	; 6987  ..i........i....
	defb 078h,084h,001h,0b4h,0b4h,086h,000h,05ah,05ah,0a5h,000h,025h,0a5h,069h,000h,007h	; 6997  x......ZZ..%.i..
	defb 00eh,006h,000h,069h,04ah,000h,000h,016h,0a5h,000h,000h,001h,00ah,000h,000h,000h	; 69a7  ...iJ...........
	defb 000h,000h	; 69b7

; ----------------------------------------------------------------------
; DATOS dibujo_69B9: el tipo 13: 16 por 16 puntos, con su mascara
;   0x69b9..0x69fb  (66 bytes)
DATA_dibujo_69B9:
	defb 004h,010h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h	; 69b9  ................
	defb 00eh,004h,000h,01eh,0e1h,04ah,003h,0e1h,0d2h,0a5h,034h,078h,0f0h,0e1h,078h,0f0h	; 69c9  .....J....4x..x.
	defb 0e1h,04ah,05ah,0d2h,0f0h,086h,078h,0e1h,0f0h,0e1h,025h,0c3h,078h,0c2h,012h,01eh	; 69d9  .JZ...x...%.x...
	defb 00fh,00ch,001h,069h,04ah,000h,000h,016h,0a5h,000h,000h,001h,00ah,000h,000h,000h	; 69e9  ...iJ...........
	defb 000h,000h	; 69f9

; ----------------------------------------------------------------------
; DATOS dibujo_69FB: el tipo 13: 16 por 16 puntos, con su mascara
;   0x69fb..0x6a3d  (66 bytes)
DATA_dibujo_69FB:
	defb 004h,010h,000h,000h,000h,000h,001h,00eh,000h,000h,012h,0e1h,000h,000h,034h,078h	; 69fb  ..............4x
	defb 00ch,000h,05ah,0f0h,0c3h,000h,034h,0f0h,0f0h,008h,012h,0b4h,0f0h,084h,001h,05ah	; 6a0b  ..Z...4........Z
	defb 0e1h,0c2h,000h,016h,0f0h,069h,000h,001h,0f0h,03ch,000h,000h,078h,00bh,000h,001h	; 6a1b  .....i...<..x...
	defb 087h,000h,000h,000h,008h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6a2b  ................
	defb 000h,000h	; 6a3b

; ----------------------------------------------------------------------
; DATOS dibujo_6A3D: el tipo 13: 16 por 16 puntos, con su mascara
;   0x6a3d..0x6a7f  (66 bytes)
DATA_dibujo_6A3D:
	defb 004h,010h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6a3d  ................
	defb 000h,000h,001h,00eh,000h,000h,012h,0e1h,000h,000h,034h,078h,00eh,000h,05ah,0f0h	; 6a4d  ..........4x..Z.
	defb 0e1h,008h,034h,0c3h,0f0h,084h,012h,069h,078h,0c2h,001h,0d2h,00fh,02dh,000h,03ch	; 6a5d  ..4....ix....-.<
	defb 03ch,0c2h,000h,003h,0c3h,00ch,000h,000h,02dh,000h,000h,000h,002h,000h,000h,000h	; 6a6d  <.......-.......
	defb 000h,000h	; 6a7d

; ----------------------------------------------------------------------
; DATOS dibujo_6A7F: el tipo 13: 16 por 16 puntos, con su mascara
;   0x6a7f..0x6ac1  (66 bytes)
DATA_dibujo_6A7F:
	defb 004h,010h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6a7f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,000h,000h,000h,012h,008h,001h,00eh	; 6a8f  ................
	defb 034h,084h,012h,0e1h,078h,0c2h,034h,078h,078h,084h,05ah,0e1h,0f0h,084h,034h,0f0h	; 6a9f  4...x.4xx.Z...4.
	defb 0f0h,04ah,012h,078h,0c3h,0e1h,001h,0d2h,096h,0c2h,000h,02dh,0a5h,084h,000h,003h	; 6aaf  .J.x.......-....
	defb 00fh,008h	; 6abf

; ----------------------------------------------------------------------
; DATOS dibujo_6AC1: el tipo 14: 32 por 32 puntos, con su mascara
;   0x6ac1..0x6bc3  (258 bytes)
DATA_dibujo_6AC1:
	defb 008h,020h,000h,000h,003h,0e1h,0e1h,008h,000h,000h,000h,000h,034h,01eh,01eh,084h	; 6ac1  . ..........4...
	defb 000h,000h,000h,000h,04bh,00fh,00fh,04ah,000h,000h,000h,001h,087h,00fh,00fh,02dh	; 6ad1  ....K..J.......-
	defb 000h,000h,000h,012h,00fh,00fh,00fh,01eh,008h,000h,000h,001h,087h,069h,0e1h,02dh	; 6ae1  .............i.-
	defb 084h,000h,000h,012h,00fh,0f0h,0f0h,01eh,008h,000h,000h,025h,01eh,0b4h,0a5h,01eh	; 6af1  ...........%....
	defb 008h,000h,000h,012h,03ch,0f0h,0f0h,087h,084h,000h,000h,025h,096h,0c3h,0f0h,01eh	; 6b01  ....<......%....
	defb 008h,000h,000h,012h,00fh,0b4h,069h,00fh,084h,000h,000h,001h,087h,04bh,087h,01eh	; 6b11  ......i......K..
	defb 04ah,000h,000h,012h,00fh,03ch,0c3h,00fh,084h,000h,000h,012h,069h,02dh,02dh,03ch	; 6b21  J....<......i--<
	defb 00ch,000h,000h,001h,0f0h,01eh,0c3h,078h,0c2h,000h,000h,001h,0e1h,0b4h,0e1h,02dh	; 6b31  .......x.......-
	defb 0e1h,000h,000h,012h,078h,0b4h,0f0h,0c3h,00eh,000h,000h,012h,05ah,0d2h,0d2h,0e1h	; 6b41  ....x.......Z...
	defb 0c2h,000h,000h,025h,0b4h,0e1h,03ch,078h,0c2h,000h,000h,05ah,0b4h,0f0h,0c3h,0d2h	; 6b51  ...%..<x...Z....
	defb 04ah,000h,000h,078h,0b4h,0f0h,0f0h,02dh,084h,000h,001h,0f0h,05ah,0d2h,0e1h,00fh	; 6b61  J..x...-....Z...
	defb 008h,000h,012h,069h,0e1h,02dh,01eh,084h,000h,000h,034h,0c3h,078h,0d2h,0f0h,0c2h	; 6b71  ...i.-....4.x...
	defb 000h,000h,034h,0b4h,0b4h,0f0h,0f0h,00fh,000h,000h,025h,078h,0d2h,00fh,0c3h,0e1h	; 6b81  ..4.......%x....
	defb 008h,000h,012h,0f0h,04bh,0f0h,02dh,0f0h,084h,000h,034h,0f0h,0b4h,0e1h,0d2h,078h	; 6b91  ....K.-...4....x
	defb 0c2h,000h,034h,0f0h,078h,0f0h,0e1h,0f0h,0c2h,000h,003h,0f0h,078h,0b4h,0a5h,0f0h	; 6ba1  ..4.x.......x...
	defb 084h,000h,000h,00fh,03ch,0c3h,01eh,00fh,008h,000h,000h,000h,003h,00ch,001h,000h	; 6bb1  ....<...........
	defb 000h,000h	; 6bc1

; ----------------------------------------------------------------------
; DATOS dibujo_6BC3: el tipo 14: 32 por 32 puntos, con su mascara
;   0x6bc3..0x6cc5  (258 bytes)
DATA_dibujo_6BC3:
	defb 008h,020h,000h,000h,003h,0e1h,0e1h,008h,000h,000h,000h,000h,034h,01eh,01eh,084h	; 6bc3  . ..........4...
	defb 000h,000h,000h,000h,04bh,00fh,00fh,04ah,000h,000h,000h,001h,087h,00fh,00fh,02dh	; 6bd3  ....K..J.......-
	defb 000h,000h,000h,012h,00fh,00fh,00fh,01eh,008h,000h,000h,001h,087h,069h,0e1h,02dh	; 6be3  .............i.-
	defb 084h,000h,000h,012h,00fh,0f0h,0f0h,01eh,008h,000h,000h,025h,01eh,0b4h,0a5h,01eh	; 6bf3  ...........%....
	defb 008h,000h,000h,012h,03ch,0f0h,0f0h,087h,084h,000h,000h,025h,096h,0c3h,0f0h,01eh	; 6c03  ....<......%....
	defb 008h,000h,000h,012h,00fh,087h,069h,00fh,084h,000h,000h,001h,087h,03ch,087h,01eh	; 6c13  ......i......<..
	defb 04ah,000h,000h,012h,00fh,00fh,00fh,00fh,084h,000h,000h,012h,069h,00fh,00fh,03ch	; 6c23  J...........i..<
	defb 00ch,000h,000h,001h,0f0h,03ch,0c3h,078h,0c2h,000h,000h,001h,0e1h,069h,02dh,0a5h	; 6c33  .....<.x.....i-.
	defb 069h,000h,000h,012h,078h,05ah,0e1h,01eh,086h,000h,000h,012h,05ah,0b4h,0f0h,0e1h	; 6c43  i...xZ......Z...
	defb 0c2h,000h,000h,025h,0b4h,0b4h,0b4h,078h,0c2h,000h,000h,05ah,0b4h,0d2h,0c3h,0d2h	; 6c53  ...%...x...Z....
	defb 04ah,000h,000h,078h,0b4h,0e1h,03ch,02dh,084h,000h,003h,0f0h,05ah,0d2h,0c3h,00fh	; 6c63  J..x..<-....Z...
	defb 008h,000h,034h,069h,0e1h,02dh,01eh,084h,000h,000h,078h,0c3h,078h,0d2h,0f0h,0c2h	; 6c73  ..4i.-....x.x...
	defb 000h,000h,078h,0b4h,0b4h,0f0h,0f0h,00fh,000h,000h,025h,078h,0d2h,00fh,0c3h,0e1h	; 6c83  ..x.......%x....
	defb 008h,000h,012h,0f0h,04bh,0f0h,02dh,0f0h,084h,000h,034h,0f0h,0b4h,0e1h,0d2h,078h	; 6c93  ....K.-...4....x
	defb 0c2h,000h,034h,0f0h,078h,0f0h,0e1h,0f0h,0c2h,000h,003h,0f0h,078h,0b4h,0a5h,0f0h	; 6ca3  ..4.x.......x...
	defb 084h,000h,000h,00fh,03ch,0c3h,01eh,00fh,008h,000h,000h,000h,003h,00ch,001h,000h	; 6cb3  ....<...........
	defb 000h,000h	; 6cc3

; ----------------------------------------------------------------------
; DATOS dibujo_6CC5: el tipo 17: 16 por 16 puntos, con su mascara
;   0x6cc5..0x6d07  (66 bytes)
DATA_dibujo_6CC5:
	defb 004h,010h,001h,003h,00ch,000h,012h,03ch,0c3h,000h,001h,0f0h,078h,008h,012h,0c3h	; 6cc5  .......<....x...
	defb 034h,084h,034h,00ch,034h,04ah,034h,084h,05ah,0c2h,034h,04ah,005h,0c2h,012h,0c2h	; 6cd5  4.4.4J4.Z.4J....
	defb 012h,0c2h,001h,0c2h,034h,084h,012h,084h,05ah,008h,034h,00ah,034h,084h,016h,0a5h	; 6ce5  ....4...Z.4.4...
	defb 012h,0c2h,034h,0c2h,003h,0c2h,012h,0e1h,03ch,084h,001h,078h,0e1h,04ah,000h,007h	; 6cf5  ..4.....<..x.J..
	defb 00eh,004h	; 6d05

; ----------------------------------------------------------------------
; DATOS dibujo_6D07: el tipo 17: 24 por 24 puntos, con su mascara
;   0x6d07..0x6d99  (146 bytes)
DATA_dibujo_6D07:
	defb 006h,018h,000h,000h,003h,00ch,000h,000h,000h,000h,03ch,0c3h,002h,000h,001h,003h	; 6d07  ..........<.....
	defb 0f0h,0f0h,02dh,000h,012h,03ch,0f0h,078h,0c2h,000h,001h,0f0h,0c3h,0d2h,0e1h,000h	; 6d17  ..-..<.x........
	defb 012h,0d2h,00ch,03ch,0b4h,008h,034h,0e1h,000h,003h,078h,008h,034h,0c2h,000h,000h	; 6d27  ...<..4...x.4...
	defb 034h,084h,078h,0a5h,000h,000h,05ah,0c2h,078h,0d2h,008h,001h,0f0h,0c2h,078h,0e1h	; 6d37  4.x...Z.x.....x.
	defb 008h,012h,078h,0c2h,078h,0d2h,008h,025h,0f0h,084h,078h,0e1h,084h,034h,078h,084h	; 6d47  ..x.x..%..x..4x.
	defb 078h,04ah,008h,012h,0f0h,084h,034h,084h,000h,001h,0b4h,0c2h,034h,084h,000h,008h	; 6d57  xJ....4.....4...
	defb 078h,0c2h,05ah,0c2h,003h,084h,034h,0c2h,016h,0c2h,03ch,00dh,012h,0c2h,034h,0a5h	; 6d67  x.Z...4...<...4.
	defb 0d2h,0d2h,01ah,0c2h,012h,0f0h,0f0h,0b4h,0b4h,084h,001h,0f0h,0d2h,0f0h,078h,008h	; 6d77  ..............x.
	defb 000h,03ch,085h,0f0h,0e1h,084h,000h,003h,008h,03ch,0c2h,008h,000h,000h,000h,003h	; 6d87  .<.......<......
	defb 00ch,000h	; 6d97

; ----------------------------------------------------------------------
; DATOS dibujo_6D99: el tipo 17: 32 por 32 puntos, con su mascara
;   0x6d99..0x6e9b  (258 bytes)
DATA_dibujo_6D99:
	defb 008h,020h,000h,001h,00ch,000h,00fh,008h,000h,000h,000h,016h,0c2h,001h,0f0h,087h	; 6d99  . ..............
	defb 000h,000h,002h,078h,0a5h,012h,0f0h,0f0h,00ch,000h,025h,0f0h,0d2h,01ah,078h,0f0h	; 6da9  ...x......%...x.
	defb 0c2h,008h,012h,0f0h,0a5h,001h,0d2h,0f0h,0e1h,084h,012h,0f0h,0c2h,000h,03ch,078h	; 6db9  ..............<x
	defb 0f0h,008h,034h,0e1h,084h,000h,04bh,0f0h,0f0h,084h,034h,0f0h,009h,000h,004h,05ah	; 6dc9  ..4...K...4....Z
	defb 0f0h,0c2h,034h,0e1h,012h,008h,000h,034h,0f0h,0c2h,034h,0a5h,016h,00ch,000h,025h	; 6dd9  ..4....4..4....%
	defb 0f0h,0c2h,034h,0c2h,069h,0c2h,000h,05ah,0f0h,0c2h,012h,086h,016h,00dh,000h,005h	; 6de9  ..4.i..Z........
	defb 0b4h,0c2h,012h,04ah,012h,01ah,008h,000h,05ah,084h,001h,084h,001h,012h,008h,000h	; 6df9  ...J....Z.......
	defb 034h,008h,000h,008h,000h,012h,008h,000h,003h,000h,000h,00fh,001h,01eh,00fh,000h	; 6e09  4...............
	defb 000h,000h,001h,0f0h,01ah,0e1h,0f0h,008h,007h,000h,012h,0e1h,085h,01eh,00fh,000h	; 6e19  ................
	defb 05ah,008h,012h,0f0h,04ah,012h,008h,001h,0b4h,084h,034h,0f0h,0c2h,012h,008h,012h	; 6e29  Z...J.....4.....
	defb 078h,0c2h,034h,0f0h,04ah,012h,008h,012h,0f0h,0c2h,034h,0f0h,084h,001h,000h,025h	; 6e39  x.4.J.....4....%
	defb 0f0h,0c2h,012h,0f0h,04bh,000h,001h,034h,0f0h,084h,012h,0f0h,0b4h,00ch,012h,078h	; 6e49  ....K..4.......x
	defb 0f0h,084h,001h,0f0h,0e1h,0c3h,00fh,0b4h,0f0h,008h,012h,078h,0f0h,0b4h,0f0h,078h	; 6e59  ...........x...x
	defb 0e1h,000h,001h,034h,0f0h,0f0h,0f0h,0f0h,0d2h,008h,000h,012h,0f0h,0f0h,0f0h,0f0h	; 6e69  ...4............
	defb 085h,000h,000h,001h,0f0h,0f0h,0f0h,0f0h,008h,000h,000h,000h,03ch,0f0h,0f0h,0c3h	; 6e79  ............<...
	defb 000h,000h,000h,000h,003h,078h,0e1h,02dh,000h,000h,000h,000h,000h,007h,00eh,002h	; 6e89  .....x.-........
	defb 000h,000h	; 6e99

; ----------------------------------------------------------------------
; DATOS dibujo_6E9B: el tipo 17: 40 por 40 puntos, con su mascara
;   0x6e9b..0x702d  (402 bytes)
DATA_dibujo_6E9B:
	defb 00ah,028h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6e9b  .(..............
	defb 000h,000h,007h,00ch,000h,000h,000h,000h,000h,001h,00ch,001h,078h,0c3h,000h,000h	; 6eab  ............x...
	defb 000h,000h,000h,016h,0c2h,012h,0f0h,0f0h,00ch,000h,000h,000h,000h,078h,0e1h,034h	; 6ebb  .............x.4
	defb 0f0h,0f0h,04ah,008h,000h,000h,001h,0f0h,0f0h,02dh,0f0h,0e1h,0a5h,084h,000h,000h	; 6ecb  ..J......-......
	defb 012h,0f0h,0f0h,01ah,0f0h,0f0h,05ah,008h,000h,001h,034h,0f0h,0a5h,001h,0d2h,0f0h	; 6edb  ......Z...4.....
	defb 0b4h,008h,000h,012h,078h,0f0h,0c2h,000h,03ch,078h,0f0h,084h,000h,025h,0b4h,0f0h	; 6eeb  ....x...<x...%..
	defb 0c2h,000h,003h,0d2h,0f0h,084h,000h,012h,078h,0f0h,04ah,000h,000h,03ch,0f0h,0c2h	; 6efb  ........x.J..<..
	defb 000h,001h,0f0h,0f0h,085h,000h,002h,05ah,078h,0c2h,000h,012h,0f0h,0e1h,096h,008h	; 6f0b  .......Zx.......
	defb 025h,005h,0f0h,0c2h,000h,03ch,0f0h,0f0h,01ah,008h,025h,001h,0f0h,0c2h,001h,0b4h	; 6f1b  %....<....%.....
	defb 0f0h,0a5h,012h,00fh,02dh,00fh,0b4h,0c2h,000h,078h,0e1h,0c2h,012h,078h,0d2h,0f0h	; 6f2b  ....-....x...x..
	defb 05ah,084h,000h,078h,0f0h,00ch,012h,00fh,02dh,00fh,034h,008h,001h,0f0h,0f0h,008h	; 6f3b  Z..x....-.4.....
	defb 012h,008h,025h,000h,003h,000h,001h,0f0h,0e1h,000h,012h,008h,025h,000h,000h,000h	; 6f4b  ..%.........%...
	defb 001h,0f0h,0e1h,00fh,03ch,087h,00fh,00ch,003h,000h,012h,0f0h,0d2h,0f0h,0e1h,0f0h	; 6f5b  ....<...........
	defb 0f0h,0c2h,034h,008h,012h,0f0h,0e1h,00fh,03ch,087h,00fh,00ch,05ah,084h,012h,0f0h	; 6f6b  ..4.....<...Z...
	defb 0d2h,008h,012h,008h,000h,001h,0f0h,0c2h,012h,0f0h,0f0h,084h,012h,008h,000h,012h	; 6f7b  ................
	defb 078h,0c2h,012h,0f0h,0f0h,04ah,012h,008h,000h,016h,0f0h,0c2h,001h,0f0h,0f0h,0c2h	; 6f8b  x....J..........
	defb 012h,008h,000h,05ah,0f0h,0c2h,001h,0f0h,0f0h,084h,012h,008h,000h,025h,0f0h,0c2h	; 6f9b  ...Z.........%..
	defb 001h,0f0h,0f0h,084h,012h,008h,000h,05ah,0f0h,0c2h,000h,078h,0f0h,04ah,012h,00ch	; 6fab  .......Z...x.J..
	defb 001h,0f0h,0f0h,084h,000h,078h,0f0h,0e1h,001h,000h,016h,078h,0f0h,084h,001h,0b4h	; 6fbb  .....x.....x....
	defb 0f0h,0d2h,008h,001h,078h,0f0h,0b4h,008h,012h,05ah,0f0h,0f0h,008h,016h,0b4h,0f0h	; 6fcb  ....x....Z......
	defb 05ah,008h,001h,085h,0f0h,0e1h,001h,069h,0f0h,0e1h,0a5h,000h,000h,008h,03ch,0c2h	; 6fdb  Z......i......<.
	defb 012h,0b4h,0f0h,0f0h,04ah,000h,000h,000h,003h,00ch,025h,0f0h,0f0h,0f0h,084h,000h	; 6feb  ....J.....%.....
	defb 000h,000h,000h,000h,034h,0f0h,0f0h,0f0h,008h,000h,000h,000h,000h,000h,012h,0f0h	; 6ffb  ....4...........
	defb 0f0h,0c3h,000h,000h,000h,000h,000h,000h,001h,078h,0f0h,00ch,000h,000h,000h,000h	; 700b  .........x......
	defb 000h,000h,000h,007h,00fh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 701b  ................
	defb 000h,000h	; 702b

; ----------------------------------------------------------------------
; DATOS dibujo_702D: el tipo 17: 32 por 32 puntos, con su mascara
;   0x702d..0x712f  (258 bytes)
DATA_dibujo_702D:
	defb 008h,020h,000h,000h,004h,007h,00eh,000h,000h,000h,000h,000h,04bh,078h,0e1h,00ch	; 702d  . ..........Kx..
	defb 000h,000h,000h,000h,03ch,0f0h,0f0h,0c3h,000h,000h,000h,001h,0f0h,0f0h,0f0h,0f0h	; 703d  ....<...........
	defb 008h,000h,000h,01ah,0f0h,0f0h,0f0h,0f0h,084h,000h,001h,0b4h,0f0h,0f0h,0f0h,0f0h	; 704d  ................
	defb 0c2h,008h,000h,078h,0e1h,0f0h,0d2h,0f0h,0e1h,084h,001h,0f0h,0f0h,00fh,03ch,078h	; 705d  ...x..........<x
	defb 0f0h,008h,012h,0f0h,0a5h,084h,003h,0f0h,0f0h,084h,012h,0f0h,0c2h,008h,000h,02dh	; 706d  ...............-
	defb 0f0h,084h,034h,0f0h,04ah,000h,008h,012h,0f0h,0c2h,034h,0f0h,084h,001h,084h,025h	; 707d  ..4.J.....4....%
	defb 0f0h,0c2h,034h,0e1h,084h,001h,084h,016h,0f0h,0c2h,012h,05ah,008h,001h,084h,034h	; 708d  ..4........Z...4
	defb 0f0h,084h,001h,0a5h,000h,00fh,087h,01ah,069h,084h,000h,00eh,001h,0f0h,078h,085h	; 709d  ........i.....x.
	defb 0f0h,008h,000h,000h,000h,00fh,087h,008h,00fh,000h,000h,00ch,000h,001h,084h,000h	; 70ad  ................
	defb 001h,000h,001h,0c2h,000h,001h,084h,008h,012h,008h,012h,0a5h,000h,001h,085h,084h	; 70bd  ................
	defb 025h,084h,034h,0f0h,00ah,000h,00bh,086h,016h,084h,034h,0e1h,0a5h,000h,034h,069h	; 70cd  %.4.......4...4i
	defb 034h,0c2h,034h,0f0h,0c2h,000h,003h,086h,05ah,0c2h,034h,0f0h,0c2h,000h,001h,084h	; 70dd  4.4.....Z.4.....
	defb 078h,0c2h,034h,0f0h,0a5h,002h,000h,009h,0b4h,0c2h,012h,0f0h,0f0h,02dh,000h,012h	; 70ed  x.4..........-..
	defb 078h,0c2h,001h,0f0h,0e1h,0c3h,000h,034h,0f0h,084h,012h,078h,0f0h,0b4h,008h,05ah	; 70fd  x......4...x...Z
	defb 0f0h,084h,001h,034h,0f0h,0e1h,085h,0f0h,0f0h,04ah,000h,003h,0f0h,0f0h,084h,078h	; 710d  ...4.....J.....x
	defb 0e1h,004h,000h,000h,01eh,0f0h,008h,034h,086h,000h,000h,000h,001h,00fh,000h,003h	; 711d  .......4........
	defb 008h,000h	; 712d

; ----------------------------------------------------------------------
; DATOS dibujo_712F: el tipo 17: 40 por 40 puntos, con su mascara
;   0x712f..0x72c1  (402 bytes)
DATA_dibujo_712F:
	defb 00ah,028h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00fh	; 712f  .(..............
	defb 00eh,000h,000h,000h,000h,000h,000h,000h,003h,0f0h,0e1h,008h,000h,000h,000h,000h	; 713f  ................
	defb 000h,000h,03ch,0f0h,0f0h,084h,000h,000h,000h,000h,000h,001h,0f0h,0f0h,0f0h,0c2h	; 714f  ..<.............
	defb 000h,000h,000h,000h,000h,012h,0f0h,0f0h,0f0h,04ah,003h,00ch,000h,000h,000h,025h	; 715f  .........J.....%
	defb 0f0h,0f0h,0d2h,084h,034h,0c3h,001h,000h,000h,05ah,078h,0f0h,0e1h,008h,05ah,0f0h	; 716f  ....4....Zx...Z.
	defb 01ah,008h,001h,0a5h,0f0h,0d2h,086h,001h,0f0h,0f0h,0a5h,084h,001h,0d2h,0f0h,0e1h	; 717f  ................
	defb 008h,001h,0b4h,0f0h,0d2h,008h,012h,0f0h,0e1h,086h,000h,008h,078h,0f0h,0e1h,000h	; 718f  ............x...
	defb 012h,0f0h,0f0h,008h,003h,084h,025h,0f0h,0e1h,000h,034h,0f0h,0e1h,000h,001h,084h	; 719f  ......%...4.....
	defb 012h,0f0h,0f0h,008h,034h,0f0h,04ah,000h,001h,084h,012h,0f0h,0f0h,008h,034h,0f0h	; 71af  ....4.J.......4.
	defb 0a5h,000h,001h,084h,034h,0f0h,0f0h,008h,034h,0f0h,086h,000h,001h,084h,025h,0f0h	; 71bf  ....4...4.....%.
	defb 0f0h,084h,034h,0e1h,084h,000h,001h,084h,012h,0f0h,0f0h,084h,034h,0f0h,008h,000h	; 71cf  ..4.........4...
	defb 001h,084h,001h,0b4h,0f0h,084h,012h,0a5h,003h,00fh,01eh,0c3h,00fh,00fh,0f0h,084h	; 71df  ................
	defb 001h,0c2h,034h,0f0h,0f0h,078h,0f0h,0f0h,078h,084h,000h,00ch,003h,00fh,01eh,0c3h	; 71ef  ..4..x..x.......
	defb 00fh,00fh,0f0h,008h,000h,000h,000h,04ah,001h,084h,000h,078h,0f0h,008h,000h,00ch	; 71ff  .......J...x....
	defb 000h,04ah,001h,084h,001h,0b4h,0f0h,008h,001h,0c2h,00fh,04bh,00fh,084h,003h,0f0h	; 720f  .J.........K....
	defb 0e1h,000h,012h,0a5h,0f0h,0b4h,0e1h,084h,034h,078h,0e1h,000h,034h,0d2h,00fh,04bh	; 721f  ........4x..4..K
	defb 00fh,084h,078h,0f0h,0d2h,008h,034h,0f0h,008h,04ah,001h,085h,0b4h,0f0h,0c3h,000h	; 722f  ..x...4..J......
	defb 034h,0f0h,00ah,04ah,001h,096h,0f0h,0f0h,084h,000h,034h,0e1h,0a5h,004h,000h,01ah	; 723f  4..J......4.....
	defb 0f0h,0f0h,008h,000h,034h,0f0h,0c3h,000h,000h,025h,0f0h,0e1h,084h,000h,012h,0f0h	; 724f  ....4....%......
	defb 0f0h,00ch,000h,034h,0f0h,0d2h,04ah,000h,012h,0f0h,0e1h,0c3h,000h,034h,0f0h,0e1h	; 725f  ...4..J......4..
	defb 084h,000h,001h,0d2h,0f0h,0b4h,008h,05ah,0f0h,0c2h,008h,000h,001h,0a5h,0f0h,0e1h	; 726f  .......Z........
	defb 085h,0b4h,0f0h,084h,000h,000h,012h,05ah,078h,0f0h,04bh,0f0h,0f0h,008h,000h,000h	; 727f  .......Zx.K.....
	defb 001h,025h,0f0h,0f0h,0c2h,078h,0e1h,000h,000h,000h,000h,003h,0f0h,0f0h,084h,034h	; 728f  .%...x.........4
	defb 086h,000h,000h,000h,000h,000h,03ch,0e1h,008h,003h,008h,000h,000h,000h,000h,000h	; 729f  ......<.........
	defb 003h,00eh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 72af  ................
	defb 000h,000h	; 72bf

; ======================================================================
; CODIGO 0x72c1..0x7471  (432 bytes)
; ======================================================================


anima_sin_mover:		; Solo la postura
	ld c,000h		;72c1   ; desde que postura: 0
	jp elige_lado		;72c3   ; dos posturas mas alla si mira a la izquierda
mueve_por_tramos:		; Una lista de tramos: cuanto dura y hacia donde
	ld c,000h		;72c6   ; desde que postura: 0
	call elige_lado		;72c8   ; dos posturas mas alla si mira a la izquierda
	ret nc			;72cb   ; sale de mueve_por_tramos si elige_lado vuelve con NC
	ld a,(ix+00dh)		;72cc   ; su primera cuenta
	or a			;72cf   ; su primera cuenta: es cero?
	jr nz,mueve_por_tramos_1		;72d0   ; no: adelante, a 0x72D9: su primera cuenta, uno menos
	ld a,(ix+00eh)		;72d2   ; su segunda cuenta
	call tramo_siguiente		;72d5   ; de la lista IY
	ret c			;72d8   ; sale de mueve_por_tramos si tramo_siguiente vuelve con C
mueve_por_tramos_1:
	dec (ix+00dh)		;72d9   ; su primera cuenta, uno menos
	call suma_velocidad		;72dc   ; la velocidad, a la posicion
	call no_mira_nada		;72df   ; aqui no hay con que topar
	ld a,001h		;72e2
	or a			;72e4   ; sin acarreo; Z si A es cero
	ret			;72e5   ; fin de mueve_por_tramos
suelto_avanza_mirando:		; Nadie la llama
	bit 2,(ix+001h)		;72e6   ; mira a la izquierda?
	jr z,suelto_avanza_mirando_1		;72ea   ; no: adelante, a 0x72EE: velocidad en X
	neg		;72ec   ; A, con el signo cambiado
suelto_avanza_mirando_1:
	ld (ix+00bh),a		;72ee   ; guarda velocidad en X
	jp suma_velocidad		;72f1   ; la velocidad, a la posicion
tramo_siguiente:		; De la lista IY; acarreo si se ha acabado
	push iy		;72f4   ; guarda IY: hace falta para otra cosa (cada tramo son tres bytes)
	ld c,a			;72f6
	add a,a			;72f7   ; cada tramo son tres bytes
	add a,c			;72f8
	add a,007h		;72f9   ; A + 7
	ld c,a			;72fb
	ld b,000h		;72fc
	add iy,bc		;72fe   ; IY + BC
	ld a,(iy+000h)		;7300   ; cuanto dura el tramo, o 0xFF
	cp 0ffh		;7303   ; es 0xFF? (cuanto dura el tramo,)
	jr z,tramo_siguiente_2		;7305   ; si: adelante, a 0x7325: su segunda cuenta, a cero
	ld (ix+00dh),a		;7307   ; guarda su primera cuenta
	ld a,(iy+001h)		;730a   ; velocidad en Y del tramo
	ld (ix+00ch),a		;730d   ; guarda velocidad en Y
	ld a,(iy+002h)		;7310   ; velocidad en X del tramo
	bit 2,(ix+001h)		;7313   ; mira a la izquierda?
	jr z,tramo_siguiente_1		;7317   ; no: adelante, a 0x731B: velocidad en X
	neg		;7319   ; velocidad en X del tramo, con el signo cambiado
tramo_siguiente_1:
	ld (ix+00bh),a		;731b   ; guarda velocidad en X
	inc (ix+00eh)		;731e   ; su segunda cuenta, uno mas
	pop iy		;7321   ; IY otra vez, como en 0x72F4
	or a			;7323   ; sin acarreo; Z si A es cero
	ret			;7324   ; fin de tramo_siguiente
tramo_siguiente_2:
	pop iy		;7325   ; saca IY, que se guardo antes de llegar aqui
	ld (ix+00eh),000h		;7327   ; su segunda cuenta, a cero
	scf			;732b   ; acarreo: tramo_siguiente dice que no
	ret			;732c   ; sale con acarreo de tramo_siguiente
suelto_segun_velocidad:		; Elegiria lado por el signo de la velocidad; nadie la llama
	bit 7,(ix+00bh)		;732d   ; mira el bit 7: velocidad en X
	jr z,anima_y_anda		;7331   ; si: la postura siguiente, con lo que dura cada una
	jr elige_lado_1		;7333   ; adelante, a 0x733B: cuanto dura cada postura
elige_lado:		; Dos posturas mas alla si mira a la izquierda
	bit 2,(ix+001h)		;7335   ; mira a la izquierda?
	jr z,anima_y_anda		;7339   ; no: la postura siguiente, con lo que dura cada una
elige_lado_1:
	inc c			;733b   ; desde que postura: 0 + 1
	inc c			;733c   ; desde que postura: 0 + 1
anima_y_anda:		; La postura siguiente, con lo que dura cada una
	push iy		;733d   ; guarda IY mientras llama a mezcla_azar
	ld e,(iy+000h)		;733f   ; cuanto dura cada postura
	inc iy		;7342   ; IY al byte siguiente: cuanto dura cada postura
	ld b,000h		;7344   ; ultima postura: 0
	add iy,bc		;7346   ; IY + BC
	ld c,(iy+000h)		;7348   ; cuanto dura cada postura
	ld b,(iy+001h)		;734b   ; primera postura
	call mezcla_azar		;734e   ; la postura siguiente
	pop iy		;7351   ; IY otra vez, como en 0x733D
	ret			;7353   ; fin de anima_y_anda
suma_velocidad:		; La velocidad, a la posicion
	ld l,(ix+009h)		;7354   ; X
	ld h,(ix+00ah)		;7357   ; X, byte alto
	ld (090c2h),hl		;735a   ; guarda su X, antes de moverse
	ld l,(ix+007h)		;735d   ; Y
	ld h,(ix+008h)		;7360   ; Y, byte alto
	ld (090c4h),hl		;7363   ; guarda su Y, antes de moverse
	ld c,(ix+00ch)		;7366   ; velocidad en Y
	call extiende_c		;7369   ; B, el signo de C
	add hl,bc			;736c   ; HL + BC
	ld (ix+007h),l		;736d   ; guarda Y
	ld (ix+008h),h		;7370   ; guarda Y, byte alto
	ld hl,(090c2h)		;7373   ; su X, antes de moverse
	ld c,(ix+00bh)		;7376   ; velocidad en X
	call extiende_c		;7379   ; B, el signo de C
	add hl,bc			;737c   ; HL + BC
	ld (ix+009h),l		;737d   ; guarda X
	ld (ix+00ah),h		;7380   ; guarda X, byte alto
	ret			;7383   ; fin de suma_velocidad
no_mira_nada:		; Aqui no hay con que topar
	ret			;7384   ; nada que hacer
mueve_a_todos:		; Recorre las fichas y llama a la rutina de cada una
	ld ix,095edh		;7385   ; la ficha del heroe
mueve_uno_a_uno:		; Hasta el 0xFF del final
	ld a,(ix+000h)		;7389   ; marcas de la ficha
	cp 0ffh		;738c   ; es 0xFF? (marcas de la ficha)
	ret z			;738e   ; sale de mueve_uno_a_uno si es igual (marcas de la ficha)
	bit 7,a		;738f   ; en uso?
	jr z,mueve_uno_a_uno_1		;7391   ; no: adelante, a 0x73A4
	push ix		;7393   ; guarda IX mientras llama a mueve_a_uno
	call mueve_a_uno		;7395   ; su rutina, y despues la de su estado
	pop ix		;7398   ; IX otra vez: se deja a medias la vuelta por las fichas
	ld hl,090bfh		;739a   ; se deja a medias la vuelta por las fichas
	bit 7,(hl)		;739d   ; bit 7 de se deja a medias la vuelta por las fichas?
	jr z,mueve_uno_a_uno_1		;739f   ; no: adelante, a 0x73A4
	ld (hl),000h		;73a1   ; 0, en se deja a medias la vuelta por las fichas
	ret			;73a3   ; fin de mueve_uno_a_uno
mueve_uno_a_uno_1:
	ld de,0000fh		;73a4   ; 15: para sumarlo
	add ix,de		;73a7   ; IX, 15 mas: a lo que sigue
	jr mueve_uno_a_uno		;73a9   ; hasta el 0xFF del final
suelto_solo_el_estado:		; Llamaria solo a la rutina del estado; nadie la llama
	call datos_del_tipo		;73ab   ; IY, los ocho bytes de su tipo
	inc iy		;73ae   ; IY al byte siguiente: estado
	inc iy		;73b0   ; IY al byte siguiente: estado
	ld a,(ix+002h)		;73b2   ; estado
	jr mueve_a_uno_3		;73b5   ; adelante, a 0x73EB: sus estados
mueve_a_uno:		; Su rutina, y despues la de su estado
	call datos_del_tipo		;73b7   ; IY, los ocho bytes de su tipo
	cp 0ffh		;73ba   ; es 0xFF? (IY, los ocho bytes de su tipo)
	jr z,mueve_a_uno_2		;73bc   ; si: adelante, a 0x73D2: estado
	or a			;73be   ; A es cero?
	jr nz,mueve_a_uno_1		;73bf   ; no: adelante, a 0x73CA: nunca acarreo
	bit 6,(ix+000h)		;73c1   ; no se ve en la ventana?
	jr z,mueve_a_uno_2		;73c5   ; no: adelante, a 0x73D2: estado
	jp siempre_a_la_vista		;73c7   ; nunca acarreo
mueve_a_uno_1:
	call siempre_a_la_vista		;73ca   ; nunca acarreo
	jr nc,mueve_a_uno_2		;73cd   ; no: adelante, a 0x73D2: estado
	jp siempre_a_la_vista		;73cf   ; nunca acarreo
mueve_a_uno_2:
	ld a,(ix+002h)		;73d2   ; estado
	cp 0ffh		;73d5   ; es 0xFF? (estado)
	ret z			;73d7   ; sale de mueve_a_uno si es igual (estado)
	inc iy		;73d8   ; IY al byte siguiente: tipo
	inc iy		;73da   ; IY al byte siguiente: tipo
	ld a,(ix+005h)		;73dc   ; tipo
	push af			;73df   ; guarda A y banderas mientras llama a llama_a_su_rutina
	call llama_a_su_rutina		;73e0   ; salta a la de IY
	pop af			;73e3   ; A y banderas otra vez: tipo
	cp (ix+005h)		;73e4   ; tipo
	ret nz			;73e7   ; sale de mueve_a_uno si no es igual (tipo)
	ld a,(ix+002h)		;73e8   ; estado
mueve_a_uno_3:
	ld e,(iy+002h)		;73eb   ; sus estados
	ld d,(iy+003h)		;73ee   ; sus estados, byte alto
	ld l,a			;73f1   ; estado, a L
	ld h,000h		;73f2   ; H a cero, para multiplicar solo L
	ld a,d			;73f4   ; DE es cero? (sus estados, byte alto)
	or e			;73f5   ; cero si los dos bytes de DE lo son
	ret z			;73f6   ; sale de mueve_a_uno si es cero
	add hl,hl			;73f7   ; x 2: sus estados, byte alto
	add hl,de			;73f8   ; HL + DE
	ld a,(hl)			;73f9   ; lee el byte que toca
	inc hl			;73fa   ; HL al byte siguiente, que es el que toca
	ld h,(hl)			;73fb
	ld l,a			;73fc
	push iy		;73fd   ; guarda IY mientras llama a salta_a_hl
	call salta_a_hl		;73ff   ; si no es cero
	pop iy		;7402   ; IY otra vez, como en 0x73FD
	ret			;7404   ; fin de mueve_a_uno
llama_a_su_rutina:		; Salta a la de IY
	push iy		;7405   ; guarda IY mientras llama a salta_a_hl
	ld l,(iy+000h)		;7407   ; la rutina del tipo
	ld h,(iy+001h)		;740a   ; la rutina, byte alto
	call salta_a_hl		;740d   ; si no es cero
	pop iy		;7410   ; IY otra vez, como en 0x7405
	ret			;7412   ; fin de llama_a_su_rutina
salta_a_hl:		; Si no es cero
	ld a,l			;7413
	or h			;7414
	ret z			;7415   ; sale de salta_a_hl si es cero
	jp (hl)			;7416   ; salta a donde diga HL
datos_del_tipo:		; IY, los ocho bytes de su tipo
	ld l,(ix+005h)		;7417   ; tipo
datos_de_tipo_l:		; Lo mismo, del tipo L
	ld h,000h		;741a   ; H a cero, para multiplicar solo L
	add hl,hl			;741c   ; HL x 2, y quedan 2
	add hl,hl			;741d   ; HL x 2, y quedan 1
	add hl,hl			;741e   ; HL x 2, y ya esta
	ld iy,07471h		;741f   ; ocho bytes por tipo
	ex de,hl			;7423   ; HL pasa a DE: ocho bytes por tipo
	add iy,de		;7424   ; IY + DE
	ld a,(iy+000h)		;7426   ; margenes, o si no se quita
	ret			;7429   ; fin de datos_de_tipo_l
siempre_a_la_vista:		; Nunca acarreo
	or a			;742a   ; sin acarreo; Z si A es cero
	ret			;742b   ; fin de siempre_a_la_vista
pon_la_lista:		; A cada uno en su sitio
	ld de,0000fh		;742c   ; lo que se multiplica: 0x000F
	call multiplica		;742f   ; HL = A x DE
	ex de,hl			;7432   ; HL pasa a DE: HL = A x DE
	ld ix,095edh		;7433   ; la ficha del heroe
	add ix,de		;7437   ; IX, 15 mas: a lo que sigue
	ld iy,(07d85h)		;7439   ; las fichas que se ponen
pon_la_lista_1:
	ld a,(iy+000h)		;743d   ; tipo, o 0xFF
	cp 0ffh		;7440   ; es 0xFF? (tipo,)
	ret z			;7442   ; sale de pon_la_lista si es igual (tipo,)
	set 7,(ix+000h)		;7443   ; pone la marca: en uso
	ld a,(iy+000h)		;7447   ; tipo, o 0xFF
	ld (ix+005h),a		;744a   ; guarda tipo
	ld a,(iy+001h)		;744d   ; Y donde nace
	ld (ix+007h),a		;7450   ; guarda Y
	ld a,(iy+002h)		;7453   ; Y, byte alto
	ld (ix+008h),a		;7456   ; guarda Y, byte alto
	ld a,(iy+003h)		;7459   ; X donde nace
	ld (ix+009h),a		;745c   ; guarda X
	ld a,(iy+004h)		;745f   ; X, byte alto
	ld (ix+00ah),a		;7462   ; guarda X, byte alto
	ld de,0000fh		;7465   ; 15: para sumarlo
	add ix,de		;7468   ; IX, 15 mas: a lo que sigue
	ld de,00005h		;746a   ; 5: para sumarlo
	add iy,de		;746d   ; IY, 5 mas: a lo que sigue
	jr pon_la_lista_1		;746f   ; atras, a 0x743D: tipo,

; ----------------------------------------------------------------------
; DATOS tipos: Ocho bytes por tipo: margenes, rutina, estados y posturas
;   0x7471..0x7519  (168 bytes)
DATA_tipos:
	defb 0ffh,0ffh,000h,000h,019h,075h,0bdh,075h,0ffh,0ffh,000h,000h,01fh,075h,057h,075h	; 7471  .....u.u.....uWu
	defb 0ffh,0ffh,000h,000h,023h,075h,05bh,075h,0ffh,0ffh,014h,079h,000h,000h,073h,075h	; 7481  ....#u[u...y..su
	defb 0ffh,0ffh,038h,079h,000h,000h,077h,075h,0ffh,0ffh,000h,000h,02bh,075h,07fh,075h	; 7491  ..8y..wu....+u.u
	defb 0ffh,0ffh,000h,000h,02bh,075h,083h,075h,0ffh,0ffh,000h,000h,027h,075h,087h,075h	; 74a1  ....+u.u....'u.u
	defb 0ffh,0ffh,077h,079h,000h,000h,08bh,075h,0ffh,0ffh,000h,000h,029h,075h,093h,075h	; 74b1  ..wy...u....)u.u
	defb 0ffh,0ffh,000h,000h,033h,075h,097h,075h,0ffh,0ffh,0a2h,079h,000h,000h,09bh,075h	; 74c1  ....3u.u...y...u
	defb 0ffh,0ffh,0bch,079h,000h,000h,09dh,075h,0ffh,0ffh,000h,000h,02dh,075h,0a5h,075h	; 74d1  ...y...u....-u.u
	defb 0ffh,0ffh,000h,000h,031h,075h,0b9h,075h,0ffh,0ffh,000h,000h,035h,075h,0c3h,075h	; 74e1  ....1u.u....5u.u
	defb 0ffh,0ffh,000h,000h,039h,075h,0f3h,075h,0ffh,0ffh,0cbh,079h,000h,000h,0f7h,075h	; 74f1  ....9u.u...y...u
	defb 0ffh,0ffh,000h,000h,03dh,075h,017h,076h,0ffh,0ffh,000h,000h,045h,075h,02fh,076h	; 7501  ....=u.v....Eu/v
	defb 0ffh,0ffh,000h,000h,053h,075h,053h,076h	; 7511  ....SuSv

; ----------------------------------------------------------------------
; DATOS estados_0: Las rutinas de los estados del tipo 0
;   0x7519..0x751f  (6 bytes)
DATA_estados_0:
	defb 0f9h,077h,013h,078h,038h,078h	; 7519

; ----------------------------------------------------------------------
; DATOS estados_1: Las rutinas de los estados del tipo 1
;   0x751f..0x7523  (4 bytes)
DATA_estados_1:
	defb 0e9h,078h,005h,079h	; 751f

; ----------------------------------------------------------------------
; DATOS estados_2: Las rutinas de los estados del tipo 2
;   0x7523..0x7527  (4 bytes)
DATA_estados_2:
	defb 0bbh,078h,0d8h,078h	; 7523

; ----------------------------------------------------------------------
; DATOS estados_7: Las rutinas de los estados del tipo 7
;   0x7527..0x7529  (2 bytes)
DATA_estados_7:
	defb 055h,079h	; 7527

; ----------------------------------------------------------------------
; DATOS estados_9: Las rutinas de los estados del tipo 9
;   0x7529..0x752b  (2 bytes)
DATA_estados_9:
	defb 04ch,079h	; 7529

; ----------------------------------------------------------------------
; DATOS estados_5: Las rutinas de los estados del tipo 5
;   0x752b..0x752d  (2 bytes)
DATA_estados_5:
	defb 01bh,079h	; 752b

; ----------------------------------------------------------------------
; DATOS estados_13: Las rutinas de los estados del tipo 13
;   0x752d..0x7531  (4 bytes)
DATA_estados_13:
	defb 0f3h,079h,03fh,07ah	; 752d

; ----------------------------------------------------------------------
; DATOS estados_14: Las rutinas de los estados del tipo 14
;   0x7531..0x7533  (2 bytes)
DATA_estados_14:
	defb 0fbh,079h	; 7531

; ----------------------------------------------------------------------
; DATOS estados_10: Las rutinas de los estados del tipo 10
;   0x7533..0x7535  (2 bytes)
DATA_estados_10:
	defb 03fh,079h	; 7533

; ----------------------------------------------------------------------
; DATOS estados_15: Las rutinas de los estados del tipo 15
;   0x7535..0x7539  (4 bytes)
DATA_estados_15:
	defb 06fh,078h,084h,078h	; 7535

; ----------------------------------------------------------------------
; DATOS estados_16: Las rutinas de los estados del tipo 16
;   0x7539..0x753d  (4 bytes)
DATA_estados_16:
	defb 050h,07ah,07eh,07ah	; 7539

; ----------------------------------------------------------------------
; DATOS estados_18: Las rutinas de los estados del tipo 18
;   0x753d..0x7545  (8 bytes)
DATA_estados_18:
	defb 08dh,07ah,098h,07ah,0a3h,07ah,0aeh,07ah	; 753d  .z.z.z.z

; ----------------------------------------------------------------------
; DATOS estados_19: Las rutinas de los estados del tipo 19
;   0x7545..0x7553  (14 bytes)
DATA_estados_19:
	defb 0c6h,07ah,0d7h,07ah,0e2h,07ah,002h,07bh,00dh,07bh,02ah,07bh,039h,07bh	; 7545  .z.z.z.{.{*{9{

; ----------------------------------------------------------------------
; DATOS estados_20: Las rutinas de los estados del tipo 20
;   0x7553..0x7557  (4 bytes)
DATA_estados_20:
	defb 03eh,07bh,0fbh,079h	; 7553

; ----------------------------------------------------------------------
; DATOS posturas_1: Los dibujos del tipo 1
;   0x7557..0x755b  (4 bytes)
DATA_posturas_1:
	defb 0ddh,030h,0cbh,030h	; 7557

; ----------------------------------------------------------------------
; DATOS posturas_2: Los dibujos del tipo 2
;   0x755b..0x7573  (24 bytes)
DATA_posturas_2:
	defb 075h,05dh,0d7h,05dh,039h,05eh,09bh,05eh,0fdh,05eh,05fh,05fh,075h,0ddh,0d7h,0ddh	; 755b  u].]9^.^.^__u...
	defb 039h,0deh,09bh,0deh,0fdh,0deh,05fh,0dfh	; 756b  9....._.

; ----------------------------------------------------------------------
; DATOS posturas_3: Los dibujos del tipo 3
;   0x7573..0x7577  (4 bytes)
DATA_posturas_3:
	defb 055h,03dh,0e7h,03dh	; 7573

; ----------------------------------------------------------------------
; DATOS posturas_4: Los dibujos del tipo 4
;   0x7577..0x757f  (8 bytes)
DATA_posturas_4:
	defb 0efh,030h,001h,031h,013h,031h,025h,031h	; 7577  .0.1.1%1

; ----------------------------------------------------------------------
; DATOS posturas_5: Los dibujos del tipo 5
;   0x757f..0x7583  (4 bytes)
DATA_posturas_5:
	defb 037h,031h,053h,031h	; 757f

; ----------------------------------------------------------------------
; DATOS posturas_6: Los dibujos del tipo 6
;   0x7583..0x7587  (4 bytes)
DATA_posturas_6:
	defb 073h,067h,075h,068h	; 7583

; ----------------------------------------------------------------------
; DATOS posturas_7: Los dibujos del tipo 7
;   0x7587..0x758b  (4 bytes)
DATA_posturas_7:
	defb 093h,054h,095h,055h	; 7587

; ----------------------------------------------------------------------
; DATOS posturas_8: Los dibujos del tipo 8
;   0x758b..0x7593  (8 bytes)
DATA_posturas_8:
	defb 08bh,053h,0cdh,053h,00fh,054h,051h,054h	; 758b  .S.S.TQT

; ----------------------------------------------------------------------
; DATOS posturas_9: Los dibujos del tipo 9
;   0x7593..0x7597  (4 bytes)
DATA_posturas_9:
	defb 073h,05ch,071h,05bh	; 7593

; ----------------------------------------------------------------------
; DATOS posturas_10: Los dibujos del tipo 10
;   0x7597..0x759b  (4 bytes)
DATA_posturas_10:
	defb 097h,056h,099h,057h	; 7597

; ----------------------------------------------------------------------
; DATOS posturas_11: Los dibujos del tipo 11
;   0x759b..0x759d  (2 bytes)
DATA_posturas_11:
	defb 043h,03fh	; 759b

; ----------------------------------------------------------------------
; DATOS posturas_12: Los dibujos del tipo 12
;   0x759d..0x75a5  (8 bytes)
DATA_posturas_12:
	defb 045h,040h,077h,040h,0a9h,040h,077h,040h	; 759d  E@w@.@w@

; ----------------------------------------------------------------------
; DATOS posturas_13: Los dibujos del tipo 13
;   0x75a5..0x75b9  (20 bytes)
DATA_posturas_13:
	defb 077h,069h,0b9h,069h,0fbh,069h,03dh,06ah,07fh,06ah,03dh,06ah,0fbh,0e9h,03dh,0eah	; 75a5  wi.i.i=j.j=j..=.
	defb 07fh,0eah,03dh,0eah	; 75b5

; ----------------------------------------------------------------------
; DATOS posturas_14: Los dibujos del tipo 14
;   0x75b9..0x75bd  (4 bytes)
DATA_posturas_14:
	defb 0c1h,06ah,0c3h,06bh	; 75b9

; ----------------------------------------------------------------------
; DATOS posturas_0: Los dibujos del tipo 0
;   0x75bd..0x75c3  (6 bytes)
DATA_posturas_0:
	defb 06fh,031h,072h,031h,075h,031h	; 75bd

; ----------------------------------------------------------------------
; DATOS posturas_15: Los dibujos del tipo 15
;   0x75c3..0x75f3  (48 bytes)
DATA_posturas_15:
	defb 0c1h,031h,0ceh,031h,0dbh,031h,0ceh,031h,0e8h,031h,0f5h,031h,002h,032h,0f5h,031h	; 75c3  .1.1.1.1.1.1.2.1
	defb 00fh,032h,01ch,032h,029h,032h,01ch,032h,036h,032h,043h,032h,050h,032h,043h,032h	; 75d3  .2.2)2.262C2P2C2
	defb 05dh,032h,06ah,032h,077h,032h,06ah,032h,084h,032h,091h,032h,09eh,032h,091h,032h	; 75e3  ]2j2w2j2.2.2.2.2

; ----------------------------------------------------------------------
; DATOS posturas_16: Los dibujos del tipo 16
;   0x75f3..0x75f7  (4 bytes)
DATA_posturas_16:
	defb 087h,031h,094h,031h	; 75f3

; ----------------------------------------------------------------------
; DATOS posturas_17: Los dibujos del tipo 17
;   0x75f7..0x7617  (32 bytes)
DATA_posturas_17:
	defb 0a1h,031h,0a9h,031h,0a1h,031h,0a9h,031h,0b1h,031h,09bh,06eh,0b9h,031h,02fh,071h	; 75f7  .1.1.1.1.1.n.1/q
	defb 0b1h,031h,09bh,06eh,0b9h,031h,02fh,071h,0b1h,031h,09bh,06eh,0b9h,031h,02fh,071h	; 7607  .1.n.1/q.1.n.1/q

; ----------------------------------------------------------------------
; DATOS posturas_18: Los dibujos del tipo 18
;   0x7617..0x762f  (24 bytes)
DATA_posturas_18:
	defb 0abh,032h,0b8h,032h,0abh,0b2h,0b8h,0b2h,0c5h,032h,0d2h,032h,0c5h,0b2h,0d2h,0b2h	; 7617  .2.2.....2.2....
	defb 0dfh,032h,0ech,032h,0dfh,0b2h,0ech,0b2h	; 7627  .2.2....

; ----------------------------------------------------------------------
; DATOS posturas_19: Los dibujos del tipo 19
;   0x762f..0x7653  (36 bytes)
DATA_posturas_19:
	defb 0efh,044h,031h,046h,073h,047h,031h,046h,0efh,0c4h,031h,0c6h,073h,0c7h,031h,0c6h	; 762f  .D1FsG1F..1.s.1.
	defb 0f9h,032h,00bh,033h,01dh,033h,02fh,033h,041h,033h,017h,04ch,029h,04ch,03bh,04ch	; 763f  .2.3.3/3A3.L)L;L
	defb 029h,04ch,053h,033h	; 764f

; ----------------------------------------------------------------------
; DATOS posturas_20: Los dibujos del tipo 20
;   0x7653..0x7655  (2 bytes)
DATA_posturas_20:
	defb 03fh,0cdh	; 7653

; ----------------------------------------------------------------------
; DATOS restos_7655: Direcciones de otro montaje
;   0x7655..0x765b  (6 bytes)
DATA_restos_7655:
	defb 031h,0ceh,04dh,0cch,03fh,0cdh	; 7655

; ----------------------------------------------------------------------
; DATOS colores_de_cada_tipo: El color de cada tipo de ficha; 0, el de la zona
;   0x765b..0x7670  (21 bytes)
DATA_colores_de_cada_tipo:
	defb 000h,060h,070h,000h,000h,0b0h,0b0h,000h,000h,000h,000h,0b0h,0b0h,000h,000h,000h	; 765b  .`p.............
	defb 0b0h,0f0h,0b0h,0b0h,0f0h	; 766b

; ----------------------------------------------------------------------
; DATOS teclas: Fila, tecla y mando, de tres en tres: parar, abandonar,
;   direcciones y disparo
;   0x7670..0x7698  (40 bytes)
DATA_teclas:
	defb 00dh,020h,007h,080h,010h,007h,040h,080h,007h,020h,008h,007h,020h,001h,008h,010h	; 7670  . ....@.. .. ...
	defb 020h,004h,008h,010h,004h,004h,040h,002h,002h,040h,004h,001h,080h,008h,008h,010h	; 7680   .....@..@......
	defb 008h,004h,040h,008h,002h,020h,008h,001h	; 7690  ..@.. ..

; ----------------------------------------------------------------------
; DATOS medidas: Alto de cada tipo; aqui no choca nadie
;   0x7698..0x7699  (1 bytes)
DATA_medidas:
	defb 028h	; 7698

; ----------------------------------------------------------------------
; DATOS fichas_del_poblado: Los que salen al empezar: tipo, dato, Y y X
;   0x7699..0x76f9  (96 bytes)
DATA_fichas_del_poblado:
	defb 00bh,050h,000h,068h,001h,000h,000h,000h,070h,001h,001h,038h,000h,0c0h,001h,002h	; 7699  .P.h....p..8....
	defb 0b0h,000h,0e8h,001h,003h,088h,000h,070h,001h,004h,080h,000h,060h,001h,005h,080h	; 76a9  .......p....`...
	defb 000h,0d0h,001h,006h,060h,000h,0c0h,001h,007h,080h,000h,030h,001h,009h,098h,000h	; 76b9  ....`......0....
	defb 070h,001h,00ah,080h,000h,0a8h,001h,00dh,070h,000h,0a0h,001h,00dh,000h,000h,028h	; 76c9  p.......p......(
	defb 001h,00dh,0a0h,000h,048h,001h,00dh,0a0h,000h,0a8h,001h,00eh,070h,000h,078h,001h	; 76d9  ....H.......p.x.
	defb 013h,068h,000h,0e0h,000h,014h,078h,000h,0c8h,000h,014h,090h,000h,0c8h,000h,0ffh	; 76e9  .h....x.........

; ----------------------------------------------------------------------
; DATOS pasos_rayo_cae: Cuanto dura cada postura, y de cual a cual, mirando a
;   cada lado
;   0x76f9..0x76fe  (5 bytes)
DATA_pasos_rayo_cae:
	defb 000h,000h,002h,000h,002h	; 76f9

; ----------------------------------------------------------------------
; DATOS pasos_pez_salta: Cuanto dura cada postura, y de cual a cual, mirando a
;   cada lado
;   0x76fe..0x7703  (5 bytes)
DATA_pasos_pez_salta:
	defb 000h,000h,005h,006h,00bh	; 76fe

; ----------------------------------------------------------------------
; DATOS pasos_dos_posturas: Cuanto dura cada postura, y de cual a cual,
;   mirando a cada lado
;   0x7703..0x7708  (5 bytes)
DATA_pasos_dos_posturas:
	defb 000h,000h,001h,000h,001h	; 7703

; ----------------------------------------------------------------------
; DATOS pasos_hoguera: Cuanto dura cada postura, y de cual a cual, mirando a
;   cada lado
;   0x7708..0x770d  (5 bytes)
DATA_pasos_hoguera:
	defb 000h,000h,003h,000h,003h	; 7708

; ----------------------------------------------------------------------
; DATOS suelta_el_del_cuerno: Lo que suelta: Y, X, velocidad en Y y en X, tipo
;   y postura
;   0x770d..0x7713  (6 bytes)
DATA_suelta_el_del_cuerno:
	defb 0f8h,018h,0f8h,000h,008h,000h	; 770d

; ----------------------------------------------------------------------
; DATOS suelta_el_que_toca: Lo que suelta: Y, X, velocidad en Y y en X, tipo y
;   postura
;   0x7713..0x7719  (6 bytes)
DATA_suelta_el_que_toca:
	defb 000h,008h,0f8h,000h,008h,000h	; 7713

; ----------------------------------------------------------------------
; DATOS suelta_chimenea: Lo que suelta: Y, X, velocidad en Y y en X, tipo y
;   postura
;   0x7719..0x771f  (6 bytes)
DATA_suelta_chimenea:
	defb 008h,008h,000h,000h,00ch,000h	; 7719

; ----------------------------------------------------------------------
; DATOS pasos_humo_se_deshace: Cuanto dura cada postura, y de cual a cual,
;   mirando a cada lado
;   0x771f..0x7724  (5 bytes)
DATA_pasos_humo_se_deshace:
	defb 000h,000h,003h,004h,007h	; 771f

; ----------------------------------------------------------------------
; DATOS tramos_pajaro_vuela: Tramos: cuantas imagenes, velocidad en Y y en X
;   0x7724..0x7732  (14 bytes)
DATA_tramos_pajaro_vuela:
	defb 000h,006h,009h,002h,005h,000h,000h,008h,0f8h,000h,064h,0f8h,008h,0ffh	; 7724  ..........d...

; ----------------------------------------------------------------------
; DATOS recorridos_de_la_paloma: Las tres listas de tramos al llegar
;   0x7732..0x773a  (8 bytes)
DATA_recorridos_de_la_paloma:
	defb 042h,077h,04dh,077h,058h,077h,000h,000h	; 7732  BwMwXw..

; ----------------------------------------------------------------------
; DATOS recorridos_de_la_paloma_al_irse: Las dos listas
;   0x773a..0x7742  (8 bytes)
DATA_recorridos_de_la_paloma_al_irse:
	defb 063h,077h,06eh,077h,079h,077h,000h,000h	; 773a  cwnwyw..

; ----------------------------------------------------------------------
; DATOS tramos_de_la_paloma: Cuanto dura cada tramo y hacia donde
;   0x7742..0x7784  (66 bytes)
DATA_tramos_de_la_paloma:
	defb 000h,000h,003h,000h,003h,000h,000h,010h,001h,004h,0ffh,000h,004h,007h,004h,007h	; 7742  ................
	defb 000h,000h,010h,002h,0fch,0ffh,000h,008h,00bh,008h,00bh,000h,000h,00ch,002h,000h	; 7752  ................
	defb 0ffh,000h,014h,017h,014h,017h,000h,000h,00ch,0feh,000h,0ffh,000h,010h,013h,010h	; 7762  ................
	defb 013h,000h,000h,010h,0feh,004h,0ffh,000h,00ch,00fh,00ch,00fh,000h,000h,010h,0ffh	; 7772  ................
	defb 0fch,0ffh	; 7782

; ----------------------------------------------------------------------
; DATOS pasos_nube_y_aparece: Cuanto dura cada postura, y de cual a cual,
;   mirando a cada lado
;   0x7784..0x7789  (5 bytes)
DATA_pasos_nube_y_aparece:
	defb 000h,000h,00fh,000h,00fh	; 7784

; ----------------------------------------------------------------------
; DATOS pasos_mago_seniala: Cuanto dura cada postura, y de cual a cual,
;   mirando a cada lado
;   0x7789..0x778e  (5 bytes)
DATA_pasos_mago_seniala:
	defb 002h,000h,001h,000h,001h	; 7789

; ----------------------------------------------------------------------
; DATOS pasos_cerdo_1: Cuanto dura cada postura, y de cual a cual, mirando a
;   cada lado
;   0x778e..0x7799  (11 bytes)
DATA_pasos_cerdo_1:
	defb 000h,002h,003h,000h,001h,000h,000h,0c8h,000h,008h,0ffh	; 778e  ...........

; ----------------------------------------------------------------------
; DATOS pasos_cerdo_2: Cuanto dura cada postura, y de cual a cual, mirando a
;   cada lado
;   0x7799..0x77a9  (16 bytes)
DATA_pasos_cerdo_2:
	defb 000h,006h,007h,004h,005h,000h,000h,008h,000h,008h,002h,008h,000h,0c8h,000h,007h	; 7799  ................

; ----------------------------------------------------------------------
; DATOS pasos_cerdo_3: Cuanto dura cada postura, y de cual a cual, mirando a
;   cada lado
;   0x77a9..0x77b4  (11 bytes)
DATA_pasos_cerdo_3:
	defb 000h,00ah,00bh,008h,009h,000h,000h,0c8h,000h,008h,0ffh	; 77a9  ...........

; ----------------------------------------------------------------------
; DATOS tramos_heroe_sale: Tramos: cuantas imagenes, velocidad en Y y en X
;   0x77b4..0x77bf  (11 bytes)
DATA_tramos_heroe_sale:
	defb 000h,000h,003h,004h,007h,000h,000h,012h,000h,008h,0ffh	; 77b4  ...........

; ----------------------------------------------------------------------
; DATOS tramos_heroe_mira: Tramos: cuantas imagenes, velocidad en Y y en X
;   0x77bf..0x77ca  (11 bytes)
DATA_tramos_heroe_mira:
	defb 002h,008h,00ch,008h,00ch,000h,000h,018h,000h,000h,0ffh	; 77bf  ...........

; ----------------------------------------------------------------------
; DATOS tramos_heroe_piensa: Tramos: cuantas imagenes, velocidad en Y y en X
;   0x77ca..0x77d5  (11 bytes)
DATA_tramos_heroe_piensa:
	defb 000h,000h,003h,004h,007h,000h,000h,012h,0feh,008h,0ffh	; 77ca  ...........

; ----------------------------------------------------------------------
; DATOS tramos_heroe_anda: Tramos: cuantas imagenes, velocidad en Y y en X
;   0x77d5..0x77e3  (14 bytes)
DATA_tramos_heroe_anda:
	defb 004h,00dh,010h,00dh,010h,000h,000h,00ch,0ffh,0feh,004h,0ffh,000h,0ffh	; 77d5  ..............

; ----------------------------------------------------------------------
; DATOS tramos_heroe_llega: Tramos: cuantas imagenes, velocidad en Y y en X
;   0x77e3..0x77ee  (11 bytes)
DATA_tramos_heroe_llega:
	defb 000h,011h,011h,011h,011h,000h,000h,00fh,008h,000h,0ffh	; 77e3  ...........

; ----------------------------------------------------------------------
; DATOS tramos_erizo: Tramos: cuantas imagenes, velocidad en Y y en X
;   0x77ee..0x77f9  (11 bytes)
DATA_tramos_erizo:
	defb 000h,002h,003h,002h,003h,000h,000h,00fh,000h,008h,0ffh	; 77ee  ...........

; ======================================================================
; CODIGO 0x77f9..0x7ba3  (938 bytes)
; ======================================================================


rayo_espera:		; Hasta que toca
	set 5,(ix+000h)		;77f9   ; pone la marca: sin pintar
	ld a,(0976bh)		;77fd   ; segundos que faltan
	or a			;7800   ; segundos que faltan: es cero?
	ret nz			;7801   ; sale de rayo_espera si no es cero: segundos que faltan
	res 5,(ix+000h)		;7802   ; quita la marca: sin pintar
	ld a,001h		;7806   ; 1, para el arma del heroe
	ld (0976eh),a		;7808   ; guarda el arma del heroe
	ld a,01eh		;780b   ; 0x1E, para segundos que faltan
	ld (0976bh),a		;780d   ; guarda segundos que faltan
	inc (ix+002h)		;7810   ; estado, uno mas
rayo_cae:		; Con su ruido
	ld iy,076f9h		;7813   ; cuanto dura cada postura, y de cual a cual, mirando a cada lado
	call anima_sin_mover		;7817   ; solo la postura
	ret nc			;781a   ; sale de rayo_cae si anima_sin_mover vuelve con NC
	or a			;781b   ; A es cero?
	ret z			;781c   ; sale de rayo_cae si es cero
	ld (ix+004h),a		;781d   ; guarda postura
	ld hl,08a01h		;7820   ; el rayo y el mago
	ld bc,08a00h		;7823
	ld de,08a00h		;7826   ; fin de partitura
	call pon_musica		;7829   ; HL, DE y BC, las tres partituras
	ld a,0ffh		;782c   ; 0xFF, para los objetos cogidos
	ld (0976fh),a		;782e   ; guarda los objetos cogidos
	inc (ix+002h)		;7831   ; estado, uno mas
	ld (ix+00eh),006h		;7834   ; su segunda cuenta: 6
rayo_parpadea:		; Unas cuantas veces
	ld a,(ix+000h)		;7838   ; marcas de la ficha
	xor 020h		;783b   ; marcas de la ficha, con los bits de 0x20 del reves
	ld (ix+000h),a		;783d   ; guarda marcas de la ficha
	call color_del_rayo		;7840   ; en el borde
	dec (ix+00eh)		;7843   ; su segunda cuenta, uno menos
	ret nz			;7846   ; sale de rayo_parpadea si no es cero: en el borde
	xor a			;7847   ; A a cero, para estado
	ld (ix+002h),a		;7848   ; guarda estado
	ld (0976eh),a		;784b   ; guarda el arma del heroe
	inc (ix+00dh)		;784e   ; su primera cuenta, uno mas
	bit 1,(ix+00dh)		;7851   ; mira el bit 1: su primera cuenta
	jr nz,rayo_ya_no		;7855   ; no: se queda en los pajaros
	ld (0976fh),a		;7857   ; guarda los objetos cogidos
	call musica_en_marcha		;785a   ; las tres partituras
	jp rayo_espera		;785d   ; hasta que toca
rayo_ya_no:		; Se queda en los pajaros
	ld (ix+005h),00fh		;7860   ; tipo: 0x0F
	xor a			;7864   ; A a cero, para su segunda cuenta
	ld (ix+00eh),a		;7865   ; guarda su segunda cuenta
	ld (ix+00dh),a		;7868   ; guarda su primera cuenta
	ld (ix+004h),a		;786b   ; guarda postura
	ret			;786e   ; fin de rayo_ya_no
paloma_va:		; Trae el mensaje
	ld iy,07732h		;786f   ; las tres listas de tramos al llegar
	call paloma_vuela		;7873   ; por la lista que toque
	ret c			;7876   ; sale de paloma_va si paloma_vuela vuelve con C
	ld hl,07ba3h		;7877   ; tipo, estado y ficha de cada enano que pasa a cerdo
	ld (09770h),hl		;787a   ; guarda donde esta el que espera la paloma
	ld c,000h		;787d
	ld a,010h		;787f
	jp en_una_nube		;7881   ; se convierte en otra cosa
paloma_se_va:		; Y vuelve la musica
	ld iy,0773ah		;7884   ; las dos listas
	call paloma_vuela		;7888   ; por la lista que toque
	ret c			;788b   ; sale de paloma_se_va si paloma_vuela vuelve con C
	set 2,(ix+000h)		;788c   ; pone la marca: hay que quitarla
	ld a,0ffh		;7890   ; 0xFF, para el arma del heroe
	ld (0976eh),a		;7892   ; guarda el arma del heroe
	jp musica_en_marcha		;7895   ; las tres partituras
paloma_vuela:		; Por la lista que toque
	ld de,(0976eh)		;7898   ; el arma del heroe
	ld d,000h		;789c   ; D a cero: solo cuenta E
	add iy,de		;789e   ; IY + DE
	ld e,(iy+000h)		;78a0   ; un tramo
	ld d,(iy+001h)		;78a3   ; un tramo, byte alto
	ld a,e			;78a6   ; DE es cero? (un tramo, byte alto)
	or d			;78a7   ; cero si los dos bytes de DE lo son
	ret z			;78a8   ; sale de paloma_vuela si es cero
	push de			;78a9   ; DE pasa a IY
	pop iy		;78aa   ; y ya esta en IY
	call mueve_por_tramos		;78ac   ; una lista de tramos
	jr nc,paloma_vuela_1		;78af   ; no: adelante, a 0x78B9
	ld a,(0976eh)		;78b1   ; el arma del heroe
	add a,002h		;78b4   ; el arma del heroe + 2
	ld (0976eh),a		;78b6   ; guarda el arma del heroe
paloma_vuela_1:
	scf			;78b9   ; acarreo: paloma_vuela dice que no
	ret			;78ba   ; sale con acarreo de paloma_vuela
pez_espera:		; Bajo el puente
	set 5,(ix+000h)		;78bb   ; pone la marca: sin pintar
	call azar		;78bf   ; un numero al azar en A
	cp 032h		;78c2   ; numero al azar: 0x32?
	ret nc			;78c4   ; sale de pez_espera si es mayor o igual (un numero al azar en A)
	res 5,(ix+000h)		;78c5   ; quita la marca: sin pintar
	set 2,(ix+001h)		;78c9   ; pone la marca: mira a la izquierda
	bit 0,a		;78cd   ; bit 0 de numero al azar?
	jr z,pez_espera_1		;78cf   ; no: adelante, a 0x78D5: estado, uno mas
	res 2,(ix+001h)		;78d1   ; quita la marca: mira a la izquierda
pez_espera_1:
	inc (ix+002h)		;78d5   ; estado, uno mas
pez_salta:		; A un lado o a otro
	ld iy,076feh		;78d8   ; cuanto dura cada postura, y de cual a cual, mirando a cada lado
	call anima_sin_mover		;78dc   ; solo la postura
	ret nc			;78df   ; sale de pez_salta si anima_sin_mover vuelve con NC
	or a			;78e0   ; A es cero?
	ret z			;78e1   ; sale de pez_salta si es cero
	ld (ix+004h),a		;78e2   ; guarda postura
	dec (ix+002h)		;78e5   ; estado, uno menos
	ret			;78e8   ; fin de pez_salta
montana_mira:		; Tranquila o enfadada
	ld a,(0976eh)		;78e9   ; el arma del heroe
	cp 002h		;78ec   ; el arma del heroe: 2?
	jr c,montana_mira_1		;78ee   ; si: adelante, a 0x78F5: postura, a cero
	ld (ix+004h),001h		;78f0   ; postura: 1
	ret			;78f4   ; fin de montana_mira
montana_mira_1:
	cp 001h		;78f5   ; el arma del heroe: 1?
	jr z,montana_mira_2		;78f7   ; si: adelante, a 0x78FE: su segunda cuenta: 4
	ld (ix+004h),000h		;78f9   ; postura, a cero
	ret			;78fd   ; fin de montana_mira
montana_mira_2:
	ld (ix+00eh),004h		;78fe   ; su segunda cuenta: 4
	inc (ix+002h)		;7902   ; estado, uno mas
montana_grita:		; Unas cuantas veces
	call dos_posturas		;7905   ; una y otra
	ret nc			;7908   ; sale de montana_grita si dos_posturas vuelve con NC
	or a			;7909   ; A es cero?
	ret z			;790a   ; sale de montana_grita si es cero
	dec (ix+00eh)		;790b   ; su segunda cuenta, uno menos
	ret nz			;790e   ; sale de montana_grita si no es cero: su segunda cuenta, uno menos
	ld (ix+002h),000h		;790f   ; estado, a cero
	ret			;7913   ; fin de montana_grita
dos_posturas:		; Una y otra
	ld iy,07703h		;7914   ; cuanto dura cada postura, y de cual a cual, mirando a cada lado
	jp anima_sin_mover		;7918   ; solo la postura
se_mueve_a_ratos:		; Al azar
	ld a,(ix+00eh)		;791b   ; su segunda cuenta
	or a			;791e   ; su segunda cuenta: es cero?
	jr z,se_mueve_a_ratos_1		;791f   ; si: adelante, a 0x7925: postura
	dec (ix+00eh)		;7921   ; su segunda cuenta, uno menos
	ret			;7924   ; fin de se_mueve_a_ratos
se_mueve_a_ratos_1:
	ld a,(ix+004h)		;7925   ; postura
	xor 001h		;7928   ; postura, con los bits de 1 del reves
	ld (ix+004h),a		;792a   ; guarda postura
cuanto_espera_ahora:		; Al azar
	call azar		;792d   ; un numero al azar en A
	and 01fh		;7930   ; numero al azar: solo los bits de 0x1F
	or 007h		;7932   ; numero al azar, con los bits de 7 puestos
	ld (ix+00eh),a		;7934   ; guarda su segunda cuenta
	ret			;7937   ; fin de cuanto_espera_ahora
hoguera:		; El fuego
	ld iy,07708h		;7938   ; cuanto dura cada postura, y de cual a cual, mirando a cada lado
	jp anima_sin_mover		;793c   ; solo la postura
el_que_toca:		; Suelta notas, si no hay peligro
	ld a,(0976fh)		;793f   ; los objetos cogidos
	or a			;7942   ; los objetos cogidos: es cero?
	ret nz			;7943   ; sale de el_que_toca si no es cero: los objetos cogidos
	call dos_posturas		;7944   ; una y otra
	ld hl,07713h		;7947   ; lo que suelta
	jr suelta_una_nota		;794a   ; A veces, una de cuatro
se_asusta:		; Cuando cae el rayo
	ld a,(0976eh)		;794c   ; el arma del heroe
	cp 002h		;794f   ; el arma del heroe: 2?
	ret c			;7951   ; sale de se_asusta si es menor (el arma del heroe)
	jp dos_posturas		;7952   ; una y otra
el_del_cuerno:		; Suelta notas al reves
	ld a,(0976fh)		;7955   ; los objetos cogidos
	cp 001h		;7958   ; los objetos cogidos: 1?
	ret nz			;795a   ; sale de el_del_cuerno si no es igual (los objetos cogidos)
	call dos_posturas		;795b   ; una y otra
	ld hl,0770dh		;795e   ; lo que suelta
suelta_una_nota:		; A veces, una de cuatro
	call azar		;7961   ; un numero al azar en A
	cp 0e6h		;7964   ; numero al azar: 0xE6?
	ret c			;7966   ; sale de suelta_una_nota si es menor (un numero al azar en A)
	ex af,af'			;7967   ; guarda A en el otro juego: tira lo que diga HL
	call suelta_esto		;7968   ; tira lo que diga HL
	ret c			;796b   ; sale de suelta_una_nota si suelta_esto vuelve con C
	ex af,af'			;796c   ; recupera el A guardado: postura
	and 003h		;796d   ; numero al azar: solo los bits de 3
	ld (iy+004h),a		;796f   ; guarda postura
	ld (iy+00dh),001h		;7972   ; su primera cuenta: 1
	ret			;7976   ; fin de suelta_una_nota
nota_sube:		; Balanceandose
	ld a,(ix+00bh)		;7977   ; velocidad en X
	add a,(ix+00dh)		;797a   ; su primera cuenta
	ld (ix+00bh),a		;797d   ; guarda velocidad en X
	ld c,004h		;7980
	bit 7,(ix+00dh)		;7982   ; mira el bit 7: su primera cuenta
	jr z,nota_sube_1		;7986   ; si: adelante, a 0x798A: su primera cuenta
	ld c,0fch		;7988
nota_sube_1:
	cp c			;798a   ; velocidad en X, contra C
	jr nz,nota_sube_2		;798b   ; no: adelante, a 0x7995: la velocidad, a la posicion
	ld a,(ix+00dh)		;798d   ; su primera cuenta
	neg		;7990   ; su primera cuenta, con el signo cambiado
	ld (ix+00dh),a		;7992   ; guarda su primera cuenta
nota_sube_2:
	call suma_velocidad		;7995   ; la velocidad, a la posicion
	bit 6,(ix+000h)		;7998   ; no se ve en la ventana?
	ret z			;799c   ; no: sale de nota_sube
	set 2,(ix+000h)		;799d   ; pone la marca: hay que quitarla
	ret			;79a1   ; fin de nota_sube
chimenea:		; Suelta humo
	ld a,(ix+00eh)		;79a2   ; su segunda cuenta
	or a			;79a5   ; su segunda cuenta: es cero?
	jr z,chimenea_1		;79a6   ; si: adelante, a 0x79AC: su segunda cuenta: 6
	dec (ix+00eh)		;79a8   ; su segunda cuenta, uno menos
	ret			;79ab   ; fin de chimenea
chimenea_1:
	ld (ix+00eh),006h		;79ac   ; su segunda cuenta: 6
	call azar		;79b0   ; un numero al azar en A
	cp 064h		;79b3   ; numero al azar: 0x64?
	ret c			;79b5   ; sale de chimenea si es menor (un numero al azar en A)
	ld hl,07719h		;79b6   ; lo que suelta
	jp suelta_esto		;79b9   ; tira lo que diga HL
humo_se_deshace:		; Y se quita
	ld iy,0771fh		;79bc   ; cuanto dura cada postura, y de cual a cual, mirando a cada lado
	call anima_sin_mover		;79c0   ; solo la postura
	ret nc			;79c3   ; sale de humo_se_deshace si anima_sin_mover vuelve con NC
	or a			;79c4   ; A es cero?
	ret z			;79c5   ; sale de humo_se_deshace si es cero
	set 2,(ix+000h)		;79c6   ; pone la marca: hay que quitarla
	ret			;79ca   ; fin de humo_se_deshace
nube_y_aparece:		; Lo que venga despues
	ld iy,07784h		;79cb   ; cuanto dura cada postura, y de cual a cual, mirando a cada lado
	call anima_sin_mover		;79cf   ; solo la postura
	ret nc			;79d2   ; sale de nube_y_aparece si anima_sin_mover vuelve con NC
	or a			;79d3   ; A es cero?
	ret z			;79d4   ; sale de nube_y_aparece si es cero
	ld a,(ix+00eh)		;79d5   ; su segunda cuenta
	bit 7,a		;79d8   ; bit 7 de su segunda cuenta?
	jr nz,nube_se_quita		;79da   ; si: sin nada detras
	ld (ix+005h),a		;79dc   ; guarda tipo
	ld a,(ix+00dh)		;79df   ; su primera cuenta
	ld (ix+002h),a		;79e2   ; guarda estado
	ld (ix+004h),000h		;79e5   ; postura, a cero
	ld (ix+00eh),000h		;79e9   ; su segunda cuenta, a cero
	ret			;79ed   ; fin de nube_y_aparece
nube_se_quita:		; Sin nada detras
	set 2,(ix+000h)		;79ee   ; pone la marca: hay que quitarla
	ret			;79f2   ; fin de nube_se_quita
pajaro:		; Picotea, o se asusta
	ld a,(0976eh)		;79f3   ; el arma del heroe
	cp 001h		;79f6   ; el arma del heroe: 1?
	jp z,pajaro_se_asusta		;79f8   ; si: echa a volar
picotea:		; Y descansa
	bit 3,(ix+001h)		;79fb   ; ya ha empezado?
	jr nz,picotea_2		;79ff   ; si: adelante, a 0x7A17: una y otra
	ld a,(ix+00eh)		;7a01   ; su segunda cuenta
	or a			;7a04   ; su segunda cuenta: es cero?
	jr z,picotea_1		;7a05   ; si: adelante, a 0x7A0F: pone la marca: ya ha empezado
	dec (ix+00eh)		;7a07   ; su segunda cuenta, uno menos
	ld (ix+004h),000h		;7a0a   ; postura, a cero
	ret			;7a0e   ; fin de picotea
picotea_1:
	set 3,(ix+001h)		;7a0f   ; pone la marca: ya ha empezado
	ld (ix+00eh),004h		;7a13   ; su segunda cuenta: 4
picotea_2:
	call dos_posturas		;7a17   ; una y otra
	ret nc			;7a1a   ; sale de picotea si dos_posturas vuelve con NC
	or a			;7a1b   ; A es cero?
	ret z			;7a1c   ; sale de picotea si es cero
	dec (ix+00eh)		;7a1d   ; su segunda cuenta, uno menos
	ret nz			;7a20   ; sale de picotea si no es cero: su segunda cuenta, uno menos
	res 3,(ix+001h)		;7a21   ; quita la marca: ya ha empezado
	jp cuanto_espera_ahora		;7a25   ; al azar
pajaro_se_asusta:		; Echa a volar
	ld (ix+00eh),000h		;7a28   ; su segunda cuenta, a cero
	ld (ix+002h),001h		;7a2c   ; estado: 1
	set 2,(ix+001h)		;7a30   ; pone la marca: mira a la izquierda
	call azar		;7a34   ; un numero al azar en A
	bit 2,a		;7a37   ; bit 2 de numero al azar?
	jr z,pajaro_vuela		;7a39   ; no: hacia un lado
	res 2,(ix+001h)		;7a3b   ; quita la marca: mira a la izquierda
pajaro_vuela:		; Hacia un lado
	ld iy,07724h		;7a3f   ; tramos
	call mueve_por_tramos		;7a43   ; una lista de tramos
	bit 6,(ix+000h)		;7a46   ; no se ve en la ventana?
	ret z			;7a4a   ; no: sale de pajaro_vuela
	set 2,(ix+000h)		;7a4b   ; pone la marca: hay que quitarla
	ret			;7a4f   ; fin de pajaro_vuela
mago_seniala:		; A cada enano, y lo convierte
	ld iy,07789h		;7a50   ; cuanto dura cada postura, y de cual a cual, mirando a cada lado
	call anima_sin_mover		;7a54   ; solo la postura
	ret nc			;7a57   ; sale de mago_seniala si anima_sin_mover vuelve con NC
	or a			;7a58   ; A es cero?
	ret z			;7a59   ; sale de mago_seniala si es cero
	ld hl,08a01h		;7a5a   ; el rayo y el mago
	call pon_efecto_libre		;7a5d   ; en el primer canal callado
	call convierte_al_que_toca		;7a60   ; segun la lista
	ld hl,(09770h)		;7a63   ; donde esta el que espera la paloma
	ld de,00003h		;7a66   ; 3: para sumarlo
	add hl,de			;7a69   ; donde esta el que espera la paloma + 3: para sumarlo
	ld (09770h),hl		;7a6a   ; guarda donde esta el que espera la paloma
	ld a,(ix+00eh)		;7a6d   ; su segunda cuenta
	inc a			;7a70   ; su segunda cuenta + 1
	ld (ix+00eh),a		;7a71   ; guarda su segunda cuenta
	cp 007h		;7a74   ; su segunda cuenta: 7?
	ret nz			;7a76   ; sale de mago_seniala si no es igual
	ld (ix+00eh),028h		;7a77   ; su segunda cuenta: 0x28
	inc (ix+002h)		;7a7b   ; estado, uno mas
mago_se_va:		; En su nube
	dec (ix+00eh)		;7a7e   ; su segunda cuenta, uno menos
	ret nz			;7a81   ; sale de mago_se_va si no es cero: su segunda cuenta, uno menos
	xor a			;7a82   ; A a cero, para el arma del heroe
	ld (0976eh),a		;7a83   ; guarda el arma del heroe
	ld a,00fh		;7a86
	ld c,001h		;7a88
	jp en_una_nube		;7a8a   ; se convierte en otra cosa
cerdo_1:		; Se va
	set 2,(ix+001h)		;7a8d   ; pone la marca: mira a la izquierda
	ld iy,0778eh		;7a91   ; cuanto dura cada postura, y de cual a cual, mirando a cada lado
	jp cerdo_corre		;7a95   ; hasta salir de la pantalla
cerdo_2:		; Se va
	set 2,(ix+001h)		;7a98   ; pone la marca: mira a la izquierda
	ld iy,07799h		;7a9c   ; cuanto dura cada postura, y de cual a cual, mirando a cada lado
	jp cerdo_corre		;7aa0   ; hasta salir de la pantalla
cerdo_3:		; Se va
	set 2,(ix+001h)		;7aa3   ; pone la marca: mira a la izquierda
	ld iy,077a9h		;7aa7   ; cuanto dura cada postura, y de cual a cual, mirando a cada lado
	jp cerdo_corre		;7aab   ; hasta salir de la pantalla
cerdo_4:		; Se va hacia el otro lado
	res 2,(ix+001h)		;7aae   ; quita la marca: mira a la izquierda
	ld iy,077a9h		;7ab2   ; cuanto dura cada postura, y de cual a cual, mirando a cada lado
	jp cerdo_corre		;7ab6   ; hasta salir de la pantalla
cerdo_corre:		; Hasta salir de la pantalla
	call mueve_por_tramos		;7ab9   ; una lista de tramos
	bit 6,(ix+000h)		;7abc   ; no se ve en la ventana?
	ret z			;7ac0   ; no: sale de cerdo_corre
	set 2,(ix+000h)		;7ac1   ; pone la marca: hay que quitarla
	ret			;7ac5   ; fin de cerdo_corre
heroe_sale:		; De la choza, cuando todo ha pasado
	ld a,(0976eh)		;7ac6   ; el arma del heroe
	cp 0ffh		;7ac9   ; es 0xFF? (el arma del heroe)
	ret nz			;7acb   ; sale de heroe_sale si no es igual (el arma del heroe)
	ld iy,077b4h		;7acc   ; tramos
	call mueve_por_tramos		;7ad0   ; una lista de tramos
	ret nc			;7ad3   ; sale de heroe_sale si mueve_por_tramos vuelve con NC
	inc (ix+002h)		;7ad4   ; estado, uno mas
heroe_mira:		; Lo que queda
	ld iy,077bfh		;7ad7   ; tramos
	call mueve_por_tramos		;7adb   ; una lista de tramos
	ret nc			;7ade   ; sale de heroe_mira si mueve_por_tramos vuelve con NC
	inc (ix+002h)		;7adf   ; estado, uno mas
heroe_piensa:		; En lo que le espera
	ld iy,077cah		;7ae2   ; tramos
	call mueve_por_tramos		;7ae6   ; una lista de tramos
	ret nc			;7ae9   ; sale de heroe_piensa si mueve_por_tramos vuelve con NC
	ld (ix+007h),060h		;7aea   ; Y: 0x60
	ld hl,001b0h		;7aee
	ld (ix+009h),l		;7af1   ; guarda X
	ld (ix+00ah),h		;7af4   ; guarda X, byte alto
	set 5,(ix+000h)		;7af7   ; pone la marca: sin pintar
	ld (ix+00eh),01eh		;7afb   ; su segunda cuenta: 0x1E
	inc (ix+002h)		;7aff   ; estado, uno mas
heroe_lejos:		; Aparece mas alla
	dec (ix+00eh)		;7b02   ; su segunda cuenta, uno menos
	ret nz			;7b05   ; sale de heroe_lejos si no es cero: su segunda cuenta, uno menos
	inc (ix+002h)		;7b06   ; estado, uno mas
	res 5,(ix+000h)		;7b09   ; quita la marca: sin pintar
heroe_anda:		; Hacia el castillo
	ld iy,077d5h		;7b0d   ; tramos
	call mueve_por_tramos		;7b11   ; una lista de tramos
	ret nc			;7b14   ; sale de heroe_anda si mueve_por_tramos vuelve con NC
	ld hl,00010h		;7b15
	ld (ix+007h),l		;7b18   ; guarda Y
	ld (ix+008h),h		;7b1b   ; guarda Y, byte alto
	ld hl,00118h		;7b1e
	ld (ix+009h),l		;7b21   ; guarda X
	ld (ix+00ah),h		;7b24   ; guarda X, byte alto
	inc (ix+002h)		;7b27   ; estado, uno mas
heroe_llega:		; Ya pequenio
	ld iy,077e3h		;7b2a   ; tramos
	call mueve_por_tramos		;7b2e   ; una lista de tramos
	ret nc			;7b31   ; sale de heroe_llega si mueve_por_tramos vuelve con NC
	ld (ix+00eh),020h		;7b32   ; su segunda cuenta: 0x20
	inc (ix+002h)		;7b36   ; estado, uno mas
fin_del_cuento:		; Ya no hace nada
	dec (ix+00eh)		;7b39   ; su segunda cuenta, uno menos
	ret nz			;7b3c   ; sale de fin_del_cuento si no es cero: su segunda cuenta, uno menos
	ret			;7b3d   ; fin de fin_del_cuento
erizo:		; Cruza cuando ya no hay nadie
	ld a,(0976eh)		;7b3e   ; el arma del heroe
	cp 0ffh		;7b41   ; es 0xFF? (el arma del heroe)
	ret nz			;7b43   ; sale de erizo si no es igual (el arma del heroe)
	ld iy,077eeh		;7b44   ; tramos
	call mueve_por_tramos		;7b48   ; una lista de tramos
	ret nc			;7b4b   ; sale de erizo si mueve_por_tramos vuelve con NC
	inc (ix+002h)		;7b4c   ; estado, uno mas
	ret			;7b4f   ; fin de erizo
suelta_esto:		; Tira lo que diga HL
	ld iy,095fch		;7b50   ; las fichas de los demas
	ld b,014h		;7b54   ; cuantas fichas hay: 0x14
	jp suelta_algo		;7b56   ; crea una ficha en un hueco de los que hay desde IY
cambia_976F:		; La otra de las dos; nadie la llama
	ld a,(0976fh)		;7b59   ; los objetos cogidos
	xor 001h		;7b5c   ; los objetos cogidos, con los bits de 1 del reves
	ld (0976fh),a		;7b5e   ; guarda los objetos cogidos
	ret			;7b61   ; fin de cambia_976F
en_una_nube:		; Se convierte en otra cosa
	ld (ix+005h),011h		;7b62   ; tipo: 0x11
	ld (ix+00eh),a		;7b66   ; guarda su segunda cuenta
	ld (ix+00dh),c		;7b69   ; guarda su primera cuenta
	ld (ix+004h),000h		;7b6c   ; postura, a cero
	ret			;7b70   ; fin de en_una_nube
convierte_al_que_toca:		; Segun la lista
	push ix		;7b71   ; guarda IX mientras llama a mira_si_es_ese
	ld ix,095edh		;7b73   ; la ficha del heroe
busca_ese_tipo:		; Entre todos
	ld a,(ix+000h)		;7b77   ; marcas de la ficha
	cp 0ffh		;7b7a   ; es 0xFF? (marcas de la ficha)
	jr z,busca_ese_tipo_2		;7b7c   ; si: adelante, a 0x7B8F
	bit 7,a		;7b7e   ; en uso?
	jr z,busca_ese_tipo_1		;7b80   ; no: adelante, a 0x7B88
	ld a,(ix+005h)		;7b82   ; tipo
	call mira_si_es_ese		;7b85   ; Y le pone la nube
busca_ese_tipo_1:
	ld de,0000fh		;7b88   ; 15: para sumarlo
	add ix,de		;7b8b   ; IX, 15 mas: a lo que sigue
	jr busca_ese_tipo		;7b8d   ; entre todos
busca_ese_tipo_2:
	pop ix		;7b8f   ; IX otra vez, como en 0x7B71
	ret			;7b91   ; fin de busca_ese_tipo
mira_si_es_ese:		; Y le pone la nube
	ld iy,(09770h)		;7b92   ; donde esta el que espera la paloma
	cp (iy+000h)		;7b96   ; el tipo que espera
	ret nz			;7b99   ; sale de mira_si_es_ese si no es igual (el tipo que espera)
	ld a,(iy+001h)		;7b9a   ; su estado siguiente
	ld c,(iy+002h)		;7b9d   ; su postura siguiente
	jp en_una_nube		;7ba0   ; se convierte en otra cosa

; ----------------------------------------------------------------------
; DATOS a_quien_senala: Tipo, estado y ficha de cada enano que pasa a cerdo
;   0x7ba3..0x7bb8  (21 bytes)
DATA_a_quien_senala:
	defb 00bh,080h,000h,007h,012h,002h,005h,012h,003h,006h,012h,001h,009h,012h,002h,00ah	; 7ba3  ................
	defb 012h,000h,00eh,012h,003h	; 7bb3

; ======================================================================
; CODIGO 0x7bb8..0x7d5f  (423 bytes)
; ======================================================================


multiplica:		; HL = A x DE
	push bc			;7bb8   ; guarda BC: el bucle lo gasta
	ld hl,00000h		;7bb9   ; 0: a lo que se suma
	ld b,008h		;7bbc   ; 8 vueltas
multiplica_1:
	rra			;7bbe   ; A: a la derecha: el bit 0 sale al acarreo
	jr nc,multiplica_2		;7bbf   ; no: adelante, a 0x7BC2
	add hl,de			;7bc1   ; 0: a lo que se suma + DE
multiplica_2:
	rl e		;7bc2   ; E: a la izquierda, con el acarreo
	rl d		;7bc4   ; D: a la izquierda, con el acarreo
	djnz multiplica_1		;7bc6   ; repite desde 0x7BBE, 8 vueltas
	pop bc			;7bc8   ; BC otra vez, como en 0x7BB8
	ret			;7bc9   ; fin de multiplica
resto:		; C, el resto de dividir DE entre A
	push hl			;7bca   ; guarda HL: el bucle lo gasta
divide:		; DE entre A; el resto, en C
	ld b,010h		;7bcb   ; 16 vueltas
	ld c,000h		;7bcd
	ld l,a			;7bcf
divide_1:
	rl e		;7bd0   ; E: a la izquierda, con el acarreo
	rl d		;7bd2   ; D: a la izquierda, con el acarreo
	rl c		;7bd4   ; C: a la izquierda, con el acarreo
	ld a,c			;7bd6
	sub l			;7bd7
	jr c,divide_2		;7bd8   ; si: adelante, a 0x7BDB
	ld c,a			;7bda
divide_2:
	djnz divide_1		;7bdb   ; repite desde 0x7BD0, 16 vueltas
	pop hl			;7bdd   ; HL otra vez, como en 0x7BCA
	ret			;7bde   ; fin de divide
azar:		; Un numero al azar en A
	push hl			;7bdf   ; guarda HL: hace falta para otra cosa (la semilla del azar)
	push de			;7be0   ; guarda DE: hace falta para otra cosa (la semilla del azar)
	ld de,(090c0h)		;7be1   ; la semilla del azar
	ld h,e			;7be5   ; la semilla del azar, byte bajo, a H
	ld l,0fdh		;7be6
	ld a,d			;7be8   ; la semilla del azar, byte alto, a A
	sbc hl,de		;7be9   ; HL - la semilla del azar
	sbc a,000h		;7beb   ; la semilla del azar, byte alto - 0, con el acarreo
	sbc hl,de		;7bed   ; HL - la semilla del azar
	sbc a,000h		;7bef   ; la semilla del azar, byte alto - 0, con el acarreo
	ld e,a			;7bf1   ; la semilla del azar, byte alto, a E
	ld d,000h		;7bf2
	sbc hl,de		;7bf4   ; HL - DE
	jr nc,azar_1		;7bf6   ; no: adelante, a 0x7BF9: la semilla del azar
	inc hl			;7bf8   ; HL al byte siguiente, para la proxima
azar_1:
	ld (090c0h),hl		;7bf9   ; guarda la semilla del azar
	ld a,l			;7bfc
	pop de			;7bfd   ; DE otra vez, como en 0x7BE0
	pop hl			;7bfe   ; HL otra vez, como en 0x7BDF
	ret			;7bff   ; fin de azar
mezcla_azar:		; La postura siguiente
	inc b			;7c00
	ld a,(ix+004h)		;7c01   ; postura
	cp c			;7c04   ; postura, contra C
	jr c,mezcla_azar_1		;7c05   ; si: adelante, a 0x7C0A: postura
	cp b			;7c07   ; postura, contra B
	jr c,paso_de_animacion		;7c08   ; si: cuando toca
mezcla_azar_1:
	ld (ix+004h),c		;7c0a   ; guarda postura
	xor a			;7c0d   ; A a cero, para cuadros de esta postura
	ld (ix+003h),a		;7c0e   ; guarda cuadros de esta postura
	scf			;7c11   ; acarreo: mezcla_azar dice que no
	ret			;7c12   ; sale con acarreo de mezcla_azar
paso_de_animacion:		; Cuando toca
	ld a,(ix+003h)		;7c13   ; cuadros de esta postura
	cp e			;7c16   ; cuadros de esta postura, contra E
	jr nc,paso_de_animacion_1		;7c17   ; no: adelante, a 0x7C1E: postura
	inc (ix+003h)		;7c19   ; cuadros de esta postura, uno mas
	xor a			;7c1c   ; A a cero y Z
	ret			;7c1d   ; sale con A a cero y Z de paso_de_animacion
paso_de_animacion_1:
	ld a,(ix+004h)		;7c1e   ; postura
	inc a			;7c21   ; postura + 1
	cp b			;7c22   ; postura, contra B
	jr nc,paso_de_animacion_2		;7c23   ; no: adelante, a 0x7C2E: postura
	ld (ix+004h),a		;7c25   ; guarda postura
	xor a			;7c28   ; A a cero, para cuadros de esta postura
	ld (ix+003h),a		;7c29   ; guarda cuadros de esta postura
	scf			;7c2c   ; acarreo: paso_de_animacion dice que no
	ret			;7c2d   ; sale con acarreo de paso_de_animacion
paso_de_animacion_2:
	dec b			;7c2e
	ld a,b			;7c2f
	ld (ix+004h),c		;7c30   ; guarda postura
	ld (ix+003h),000h		;7c33   ; cuadros de esta postura, a cero
	scf			;7c37   ; acarreo: paso_de_animacion dice que no
	ret			;7c38   ; sale con acarreo de paso_de_animacion
resta_x:		; Lo que falta en X hasta el borde
	ld hl,(095f6h)		;7c39   ; la X del heroe
cuanto_falta_en_x:		; HL, sin signo; acarreo si esta a la izquierda
	ld e,(ix+009h)		;7c3c   ; X
	ld d,(ix+00ah)		;7c3f   ; X, byte alto
	or a			;7c42   ; sin acarreo, para restar bien
	sbc hl,de		;7c43   ; la X del heroe - DE
	ret nc			;7c45   ; sale de cuanto_falta_en_x si no hay acarreo
	ex de,hl			;7c46   ; HL pasa a DE: la X del heroe
	ld hl,00000h		;7c47
	or a			;7c4a   ; sin acarreo, para restar bien
	sbc hl,de		;7c4b   ; HL - la X del heroe
	ret			;7c4d   ; fin de cuanto_falta_en_x
suelto_cuanto_falta_en_y:		; Hasta la primera ficha; nadie la llama
	ld hl,(095f4h)		;7c4e   ; la Y del heroe
	ld e,(ix+007h)		;7c51   ; Y
	ld d,(ix+008h)		;7c54   ; Y, byte alto
	or a			;7c57   ; sin acarreo, para restar bien
	sbc hl,de		;7c58   ; la Y del heroe - DE
	ret nc			;7c5a   ; sale de suelto_cuanto_falta_en_y si no hay acarreo
	ex de,hl			;7c5b   ; HL pasa a DE: la Y del heroe
	ld hl,00000h		;7c5c
	or a			;7c5f   ; sin acarreo, para restar bien
	sbc hl,de		;7c60   ; HL - la Y del heroe
	ret			;7c62   ; fin de suelto_cuanto_falta_en_y
suelto_se_tocan_en_x:		; Acarreo si los dos anchos se cortan; nadie la llama
	ld l,(ix+009h)		;7c63   ; X
	ld h,(ix+00ah)		;7c66   ; X, byte alto
	ld e,a			;7c69
	ld d,000h		;7c6a   ; D a cero: solo cuenta E
	add hl,de			;7c6c   ; HL + DE
	ld e,(iy+009h)		;7c6d   ; X
	ld d,(iy+00ah)		;7c70   ; X, byte alto
	sbc hl,de		;7c73   ; HL - DE
	jr c,suelto_se_tocan_en_x_1		;7c75   ; si: adelante, a 0x7C83
	ld l,c			;7c77
	ld h,000h		;7c78
	add hl,de			;7c7a   ; HL + DE
	ld e,(ix+009h)		;7c7b   ; X
	ld d,(ix+00ah)		;7c7e   ; X, byte alto
	sbc hl,de		;7c81   ; HL - DE
suelto_se_tocan_en_x_1:
	ccf			;7c83   ; el acarreo, del reves: ahora avisa de lo contrario
	ret			;7c84   ; sale con el acarreo del reves de suelto_se_tocan_en_x
suelto_se_tocan_en_y:		; Acarreo si los dos altos se cortan; nadie la llama
	ld l,(ix+007h)		;7c85   ; Y
	ld h,(ix+008h)		;7c88   ; Y, byte alto
	ld e,a			;7c8b
	ld d,000h		;7c8c   ; D a cero: solo cuenta E
	add hl,de			;7c8e   ; HL + DE
	ld e,(iy+007h)		;7c8f   ; Y
	ld d,(iy+008h)		;7c92   ; Y, byte alto
	sbc hl,de		;7c95   ; HL - DE
	jr c,suelto_se_tocan_en_y_1		;7c97   ; si: adelante, a 0x7CA5
	ld l,c			;7c99
	ld h,000h		;7c9a
	add hl,de			;7c9c   ; HL + DE
	ld e,(ix+007h)		;7c9d   ; Y
	ld d,(ix+008h)		;7ca0   ; Y, byte alto
	sbc hl,de		;7ca3   ; HL - DE
suelto_se_tocan_en_y_1:
	ccf			;7ca5   ; el acarreo, del reves: ahora avisa de lo contrario
	ret			;7ca6   ; sale con el acarreo del reves de suelto_se_tocan_en_y
medidas_de_la_ficha:		; Alto y ancho para chocar
	ld l,(ix+005h)		;7ca7   ; tipo
medidas_de_l:		; Lo mismo, del tipo L
	ld h,000h		;7caa   ; H a cero, para multiplicar solo L
	add hl,hl			;7cac   ; HL x 2, y ya esta
	ld de,07698h		;7cad   ; alto de cada tipo
	add hl,de			;7cb0   ; HL + alto de cada tipo
	ld a,(hl)			;7cb1   ; lee el byte que toca: alto del que se mira
	ld (090c6h),a		;7cb2   ; guarda alto del que se mira
	inc hl			;7cb5   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;7cb6   ; lee el byte que toca: ancho del que se mira
	ld (090c7h),a		;7cb7   ; guarda ancho del que se mira
	ret			;7cba   ; fin de medidas_de_l
tamano_a_bc:		; Lo mismo, en BC
	push iy		;7cbb   ; guarda IY, que saldra en HL
	exx			;7cbd   ; cambia al otro juego de registros
	pop hl			;7cbe   ; HL, con lo que habia en IY
	ld (hl),000h		;7cbf
	ld d,h			;7cc1
	ld e,l			;7cc2
	inc de			;7cc3   ; DE al byte siguiente, para la proxima
	ld bc,0000eh		;7cc4   ; 14 bytes
	ldir		;7cc7   ; copia BC bytes de HL a DE
	exx			;7cc9   ; vuelve a los de antes: pone la marca: en uso
	set 7,(iy+000h)		;7cca   ; pone la marca: en uso
	ret			;7cce   ; fin de tamano_a_bc
crea_ficha:		; De los bytes de HL, al lado de IX
	call tamano_a_bc		;7ccf   ; lo mismo, en BC
	ld c,(hl)			;7cd2
	call extiende_c		;7cd3   ; B, el signo de C
	ld e,(ix+007h)		;7cd6   ; Y
	ld d,(ix+008h)		;7cd9   ; Y, byte alto
	ex de,hl			;7cdc   ; HL pasa a DE: Y, byte alto
	add hl,bc			;7cdd   ; HL + BC
	ex de,hl			;7cde   ; HL pasa a DE, y al reves
	ld (iy+007h),e		;7cdf   ; guarda Y
	ld (iy+008h),d		;7ce2   ; guarda Y, byte alto
	ld e,(ix+009h)		;7ce5   ; X
	ld d,(ix+00ah)		;7ce8   ; X, byte alto
	inc hl			;7ceb   ; HL al byte siguiente, que es el que toca
	ld c,(hl)			;7cec
	call extiende_c		;7ced   ; B, el signo de C
	ex de,hl			;7cf0   ; HL pasa a DE: B, el signo de C
	add hl,bc			;7cf1   ; HL + BC
	ex de,hl			;7cf2   ; HL pasa a DE, y al reves
	ld (iy+009h),e		;7cf3   ; guarda X
	ld (iy+00ah),d		;7cf6   ; guarda X, byte alto
	inc hl			;7cf9   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;7cfa   ; lee el byte que toca: velocidad en Y
	ld (iy+00ch),a		;7cfb   ; guarda velocidad en Y
	inc hl			;7cfe   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;7cff   ; lee el byte que toca: velocidad en X
	ld (iy+00bh),a		;7d00   ; guarda velocidad en X
	set 2,(iy+001h)		;7d03   ; pone la marca: mira a la izquierda
	bit 7,a		;7d07   ; bit 7 de A?
	jr nz,crea_ficha_1		;7d09   ; si: adelante, a 0x7D0F: tipo
	res 2,(iy+001h)		;7d0b   ; quita la marca: mira a la izquierda
crea_ficha_1:
	inc hl			;7d0f   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;7d10   ; lee el byte que toca: tipo
	ld (iy+005h),a		;7d11   ; guarda tipo
	inc hl			;7d14   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;7d15   ; lee el byte que toca: postura
	ld (iy+004h),a		;7d16   ; guarda postura
	ret			;7d19   ; fin de crea_ficha
busca_hueco_2:		; Un hueco entre las ultimas fichas
	ld iy,095fch		;7d1a   ; las fichas de los demas
	ld b,014h		;7d1e   ; 20 vueltas
donde_nace:		; El sitio donde sale, segun quien lo suelta
	ld de,0000fh		;7d20   ; 15: para sumarlo
	or a			;7d23   ; sin acarreo
libre_mira:		; Mira si la ficha esta en uso
	bit 7,(iy+000h)		;7d24   ; en uso?
	ret z			;7d28   ; no: sale de libre_mira
	add iy,de		;7d29   ; IY, 15 mas: a lo que sigue
	djnz libre_mira		;7d2b   ; repite desde 0x7D24, 20 vueltas: en uso
	scf			;7d2d   ; acarreo: libre_mira dice que no
	ret			;7d2e   ; sale con acarreo de libre_mira
suelta_algo:		; Crea una ficha en un hueco de los que hay desde IY
	call donde_nace		;7d2f   ; el sitio donde sale, segun quien lo suelta
	ret c			;7d32   ; sale de suelta_algo si donde_nace vuelve con C
	call crea_ficha		;7d33   ; de los bytes de HL, al lado de IX
	set 2,(iy+001h)		;7d36   ; pone la marca: mira a la izquierda
	call resta_x		;7d3a   ; lo que falta en X hasta el borde
	jr c,suelta_algo_1		;7d3d   ; si: adelante, a 0x7D43
	res 2,(iy+001h)		;7d3f   ; quita la marca: mira a la izquierda
suelta_algo_1:
	or a			;7d43   ; sin acarreo; Z si A es cero
	ret			;7d44   ; fin de suelta_algo
suelto_busca_tipo:		; Buscaria una ficha del tipo A; nadie la llama
	ld de,0000fh		;7d45   ; 15: para sumarlo
suelto_busca_tipo_1:
	bit 7,(iy+000h)		;7d48   ; en uso?
	jr z,suelto_busca_tipo_2		;7d4c   ; no: adelante, a 0x7D52
	cp (iy+005h)		;7d4e   ; tipo
	ret z			;7d51   ; sale de suelto_busca_tipo si es igual (tipo)
suelto_busca_tipo_2:
	add iy,de		;7d52   ; IY, 15 mas: a lo que sigue
	djnz suelto_busca_tipo_1		;7d54   ; repite desde 0x7D48, B vueltas: en uso
	scf			;7d56   ; acarreo: suelto_busca_tipo dice que no
	ret			;7d57   ; sale con acarreo de suelto_busca_tipo
extiende_c:		; B, el signo de C
	ld b,000h		;7d58
	bit 7,c		;7d5a   ; bit 7 de C?
	ret z			;7d5c   ; sale de extiende_c si es cero
	dec b			;7d5d
	ret			;7d5e   ; fin de extiende_c

; ----------------------------------------------------------------------
; DATOS restos_7D5F: Un byte: de aqui cuentan las cifras
;   0x7d5f..0x7d60  (1 bytes)
DATA_restos_7D5F:
	defb 001h	; 7d5f

; ----------------------------------------------------------------------
; DATOS cuadros_que_se_espera_entre_imagenes: Cuadros que se espera entre
;   imagenes
;   0x7d60..0x7d65  (5 bytes)
DATA_cuadros_que_se_espera_entre_imagenes:
	defb 000h,000h,000h,000h,000h	; 7d60

; ----------------------------------------------------------------------
; DATOS x_de_la_ventana: X de la ventana
;   0x7d65..0x7d67  (2 bytes)
DATA_x_de_la_ventana:
	defb 000h,000h	; 7d65

; ----------------------------------------------------------------------
; DATOS y_de_la_ventana: Y de la ventana
;   0x7d67..0x7d7b  (20 bytes)
DATA_y_de_la_ventana:
	defb 000h,000h,0edh,095h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,0c0h,000h	; 7d67  ................
	defb 000h,000h,000h,000h	; 7d77

; ----------------------------------------------------------------------
; DATOS los_puntos_del_fondo: Los puntos del fondo
;   0x7d7b..0x7d7d  (2 bytes)
DATA_los_puntos_del_fondo:
	defb 0cbh,015h	; 7d7b

; ----------------------------------------------------------------------
; DATOS las_zonas_de_color: Las zonas de color
;   0x7d7d..0x7d85  (8 bytes)
DATA_las_zonas_de_color:
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 7d7d  ........

; ----------------------------------------------------------------------
; DATOS las_fichas_que_se_ponen: Las fichas que se ponen
;   0x7d85..0x7d89  (4 bytes)
DATA_las_fichas_que_se_ponen:
	defb 099h,076h,000h,000h	; 7d85

; ----------------------------------------------------------------------
; DATOS columna_de_la_ventana_en_la_pantalla: Columna de la ventana en la
;   pantalla
;   0x7d89..0x7d8b  (2 bytes)
DATA_columna_de_la_ventana_en_la_pantalla:
	defb 000h,000h	; 7d89

; ----------------------------------------------------------------------
; DATOS linea_de_la_ventana_en_la_pantalla: Linea de la ventana en la pantalla
;   0x7d8b..0x7d8d  (2 bytes)
DATA_linea_de_la_ventana_en_la_pantalla:
	defb 000h,000h	; 7d8b

; ----------------------------------------------------------------------
; DATOS ancho_de_la_ventana_en_puntos: Ancho de la ventana, en puntos
;   0x7d8d..0x7d8f  (2 bytes)
DATA_ancho_de_la_ventana_en_puntos:
	defb 000h,001h	; 7d8d

; ----------------------------------------------------------------------
; DATOS alto_de_la_ventana_en_puntos: Alto de la ventana, en puntos
;   0x7d8f..0x7d91  (2 bytes)
DATA_alto_de_la_ventana_en_puntos:
	defb 0c0h,000h	; 7d8f

; ======================================================================
; CODIGO 0x7d91..0x82a2  (1297 bytes)
; ======================================================================


mueve_y_pinta:		; Todo
	call mueve_a_todos		;7d91   ; recorre las fichas y llama a la rutina de cada una
	call repinta_el_fondo		;7d94   ; de la copia, al cuadro
	call pinta_las_fichas		;7d97   ; de atras adelante
	jp donde_mira_la_ventana_1		;7d9a   ; adelante, a 0x80D1: los colores del cuadro
pinta_las_fichas:		; De atras adelante
	call donde_mira_la_ventana		;7d9d   ; la X y la Y de su esquina
pinta_por_orden:		; De los de mas atras a los de mas adelante
	call ordena_por_y		;7da0   ; hace la lista de los que hay, por la Y de los pies
	ld iy,09729h		;7da3   ; cuantos hay en la lista de pintar
	ld a,(iy+000h)		;7da7   ; que ficha, o cuantas
	or a			;7daa   ; que ficha, o cuantas: es cero?
	ret z			;7dab   ; sale de pinta_por_orden si es cero: que ficha, o cuantas
	inc iy		;7dac   ; IY al byte siguiente: que ficha, o cuantas
	ld b,a			;7dae   ; que ficha, o cuantas, a B
pinta_uno_a_uno:		; Los de la lista
	push bc			;7daf   ; guarda BC mientras llama a pinta_una_ficha
	push iy		;7db0   ; guarda IY mientras llama a pinta_una_ficha
	ld e,(iy+000h)		;7db2   ; que ficha, o cuantas
	ld d,(iy+001h)		;7db5   ; que ficha, byte alto
	ld ix,00000h		;7db8
	add ix,de		;7dbc   ; IX + DE
	call pinta_una_ficha		;7dbe   ; la de IX
	pop iy		;7dc1   ; IY otra vez, como en 0x7DB0
	ld bc,00003h		;7dc3   ; 3: para sumarlo
	add iy,bc		;7dc6   ; IY, 3 mas: a lo que sigue
	pop bc			;7dc8   ; BC otra vez, como en 0x7DAF
	djnz pinta_uno_a_uno		;7dc9   ; repite desde 0x7DAF, B vueltas: que ficha, o cuantas
	ret			;7dcb   ; fin de pinta_uno_a_uno
ordena_por_y:		; Hace la lista de los que hay, por la Y de los pies
	ld ix,095edh		;7dcc   ; la ficha del heroe
	xor a			;7dd0   ; A a cero, para cuantos hay en la lista de pintar
	ld (09729h),a		;7dd1   ; guarda cuantos hay en la lista de pintar
ordena_por_y_1:
	ld a,(ix+000h)		;7dd4   ; marcas de la ficha
	cp 0ffh		;7dd7   ; es 0xFF? (marcas de la ficha)
	ret z			;7dd9   ; sale de ordena_por_y si es igual (marcas de la ficha)
	bit 7,a		;7dda   ; en uso?
	jr z,ordena_por_y_3		;7ddc   ; no: adelante, a 0x7DF2
	bit 2,a		;7dde   ; hay que quitarla?
	jr z,ordena_por_y_2		;7de0   ; no: adelante, a 0x7DE8: pone la marca: no se ve en la ventana
	ld (ix+000h),000h		;7de2   ; marcas de la ficha, a cero
	jr ordena_por_y_3		;7de6   ; adelante, a 0x7DF2
ordena_por_y_2:
	set 6,(ix+000h)		;7de8   ; pone la marca: no se ve en la ventana
	ld e,(ix+007h)		;7dec   ; Y
	call mete_en_orden		;7def   ; mete uno en su sitio de la lista
ordena_por_y_3:
	ld de,0000fh		;7df2   ; 15: para sumarlo
	add ix,de		;7df5   ; IX, 15 mas: a lo que sigue
	jr ordena_por_y_1		;7df7   ; atras, a 0x7DD4: marcas de la ficha
mete_en_orden:		; Mete uno en su sitio de la lista
	ld iy,09729h		;7df9   ; cuantos hay en la lista de pintar
	ld a,(iy+000h)		;7dfd   ; que ficha, o cuantas
	inc iy		;7e00   ; IY al byte siguiente: la Y de sus pies
	or a			;7e02   ; que ficha, o cuantas: es cero?
	jr z,mete_en_orden_3		;7e03   ; si: adelante, a 0x7E37: la Y de sus pies
	ld b,a			;7e05   ; que ficha, o cuantas, a B
mete_en_orden_1:
	push bc			;7e06   ; guarda BC: hace falta para otra cosa (la Y de sus pies)
	ld a,(iy+002h)		;7e07   ; la Y de sus pies
	sub e			;7e0a   ; la Y de sus pies - E
	jr nc,mete_en_orden_2		;7e0b   ; no: adelante, a 0x7E17: cuantos hay en la lista de pintar
	ld bc,00003h		;7e0d   ; 3: para sumarlo
	add iy,bc		;7e10   ; IY, 3 mas: a lo que sigue
	pop bc			;7e12   ; BC otra vez, como en 0x7E06
	djnz mete_en_orden_1		;7e13   ; repite desde 0x7E06, B vueltas: la Y de sus pies
	jr mete_en_orden_3		;7e15   ; adelante, a 0x7E37: la Y de sus pies
mete_en_orden_2:
	pop bc			;7e17   ; saca BC, que se guardo antes de llegar aqui
	push iy		;7e18   ; IY pasa a BC
	pop bc			;7e1a   ; y ya esta en BC
	push de			;7e1b   ; guarda DE: hace falta para otra cosa (cuantos hay en la lista de pintar)
	ld hl,(09729h)		;7e1c   ; cuantos hay en la lista de pintar
	ld e,l			;7e1f   ; cuantos hay en la lista de pintar, byte bajo, a E
	ld h,000h		;7e20   ; H a cero, para multiplicar solo L
	ld d,h			;7e22   ; H a cero, para multiplicar solo L, a D
	add hl,hl			;7e23   ; x 2: cuantos hay en la lista de pintar
	add hl,de			;7e24   ; HL + DE
	ld de,0972ah		;7e25   ; la lista de pintar, por la Y de los pies
	add hl,de			;7e28   ; HL + la lista de pintar, por la Y de los pies
	push hl			;7e29   ; guarda HL: hace falta para otra cosa
	sbc hl,bc		;7e2a   ; la lista de pintar, por la Y de los pies - BC
	ld c,l			;7e2c   ; la lista de pintar, a C
	ld b,h			;7e2d   ; la lista de pintar, a B
	pop hl			;7e2e   ; HL otra vez, como en 0x7E29
	ld e,l			;7e2f
	ld d,h			;7e30
	inc de			;7e31   ; DE al byte siguiente, para la proxima
	inc de			;7e32   ; DE al byte siguiente, para la proxima
	dec hl			;7e33   ; HL, al byte de antes
	lddr		;7e34
	pop de			;7e36   ; DE otra vez: la Y de sus pies
mete_en_orden_3:
	ld (iy+002h),e		;7e37   ; guarda la Y de sus pies
	push ix		;7e3a   ; IX pasa a DE
	pop de			;7e3c   ; y ya esta en DE
	ld (iy+000h),e		;7e3d   ; guarda que ficha, o cuantas
	ld (iy+001h),d		;7e40   ; guarda que ficha, byte alto
	ld hl,09729h		;7e43   ; cuantos hay en la lista de pintar
	inc (hl)			;7e46   ; cuantos hay en la lista de pintar + 1
	ret			;7e47   ; fin de mete_en_orden
pinta_una_ficha:		; La de IX
	xor a			;7e48   ; A a cero, y sin acarreo
	bit 4,(ix+000h)		;7e49   ; sin mascara?
	jr z,pinta_una_ficha_1		;7e4d   ; no: adelante, a 0x7E51: si va sin mascara
	ld a,008h		;7e4f   ; 8, para si va sin mascara
pinta_una_ficha_1:
	ld (0910dh),a		;7e51   ; guarda si va sin mascara
	call sitio_de_la_figura		;7e54   ; su X y su Y
	ld l,(ix+005h)		;7e57   ; tipo
	ld c,(ix+004h)		;7e5a   ; postura
	call busca_dibujo		;7e5d   ; HL, el dibujo del tipo L y la postura C
	bit 7,b		;7e60   ; bit 7 de B?
	jp z,pinta_un_dibujo		;7e62   ; no: si cae dentro de la ventana
	res 7,b		;7e65   ; quita el bit 7 de B
	ld a,b			;7e67
	and 03fh		;7e68   ; A: solo los bits de 0x3F
	jp z,pinta_por_piezas_1		;7e6a   ; si: adelante, a 0x7F87
	jp pinta_por_piezas		;7e6d   ; una figura hecha de varias
busca_dibujo:		; HL, el dibujo del tipo L y la postura C
	xor a			;7e70   ; A a cero, para si va del reves
	ld (0910eh),a		;7e71   ; guarda si va del reves
	ld h,a			;7e74
	add hl,hl			;7e75   ; x 8: si va del reves
	add hl,hl			;7e76   ; x 8: si va del reves
	add hl,hl			;7e77   ; x 8: si va del reves
	ld de,07477h		;7e78   ; 29815: para sumarlo
	add hl,de			;7e7b   ; HL + 29815: para sumarlo
	ld e,(hl)			;7e7c   ; E, byte bajo de la direccion leida
	inc hl			;7e7d   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;7e7e   ; D, byte alto de la direccion leida
	ld l,c			;7e7f
	ld h,a			;7e80
	add hl,hl			;7e81   ; x 2: D, byte alto de la direccion leida
	add hl,de			;7e82   ; HL + DE
	ld a,(hl)			;7e83   ; lee el byte que toca
	inc hl			;7e84   ; HL al byte siguiente, que es el que toca
	ld h,(hl)			;7e85
	ld l,a			;7e86
	bit 7,h		;7e87   ; bit 7 de H?
	jr z,medidas_del_dibujo		;7e89   ; no: ancho, alto y si lleva colores
	ld a,004h		;7e8b   ; 4, para si va del reves
	ld (0910eh),a		;7e8d   ; guarda si va del reves
	res 7,h		;7e90   ; quita el bit 7 de H
medidas_del_dibujo:		; Ancho, alto y si lleva colores
	ld b,(hl)			;7e92
	inc hl			;7e93   ; HL al byte siguiente, que es el que toca
	ld c,(hl)			;7e94
	inc hl			;7e95   ; HL al byte siguiente, para la proxima
	bit 7,b		;7e96   ; bit 7 de B?
	ret nz			;7e98   ; sale de medidas_del_dibujo si no es cero
	xor a			;7e99   ; A a cero, para si lleva sus colores
	ld (09114h),a		;7e9a   ; guarda si lleva sus colores
	bit 7,c		;7e9d   ; bit 7 de C?
	jr z,medidas_del_dibujo_1		;7e9f   ; no: adelante, a 0x7EA3: si es un dibujo de fondo
	ld a,010h		;7ea1   ; 0x10, para si es un dibujo de fondo
medidas_del_dibujo_1:
	ld (09110h),a		;7ea3   ; guarda si es un dibujo de fondo
	res 7,c		;7ea6   ; quita el bit 7 de C
	bit 6,b		;7ea8   ; bit 6 de B?
	jr z,medidas_del_dibujo_3		;7eaa   ; no: adelante, a 0x7ECA: el de su tipo, o segun donde este
	res 6,b		;7eac   ; quita el bit 6 de B
	push de			;7eae   ; guarda DE: hace falta para otra cosa
	ld e,(hl)			;7eaf   ; E, byte bajo de la direccion leida
	inc hl			;7eb0   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;7eb1   ; D, byte alto: el color, o donde estan
	inc hl			;7eb2   ; HL al byte siguiente, para la proxima
	bit 7,d		;7eb3   ; bit 7 de D?
	jr nz,medidas_del_dibujo_2		;7eb5   ; si: adelante, a 0x7EC2: el color, o donde estan
	ld (09112h),de		;7eb7   ; guarda el color, o donde estan
	ld a,0ffh		;7ebb   ; 0xFF, para si lleva sus colores
	ld (09114h),a		;7ebd   ; guarda si lleva sus colores
	pop de			;7ec0   ; DE otra vez, como en 0x7EAE
	ret			;7ec1   ; fin de medidas_del_dibujo
medidas_del_dibujo_2:
	res 7,d		;7ec2   ; quita el bit 7 de D
	ld a,(de)			;7ec4   ; lee el byte que toca: el color, o donde estan
	ld (09112h),a		;7ec5   ; guarda el color, o donde estan
	pop de			;7ec8   ; saca DE, que se guardo antes de llegar aqui
	ret			;7ec9   ; fin de medidas_del_dibujo
medidas_del_dibujo_3:
	push hl			;7eca   ; guarda HL mientras llama a color_de_la_ficha
	push de			;7ecb   ; guarda DE mientras llama a color_de_la_ficha
	call color_de_la_ficha		;7ecc   ; el de su tipo, o segun donde este
	ld (09112h),a		;7ecf   ; guarda el color, o donde estan
	pop de			;7ed2   ; DE otra vez, como en 0x7ECB
	pop hl			;7ed3   ; HL otra vez, como en 0x7ECA
	ret			;7ed4   ; fin de medidas_del_dibujo
color_de_la_ficha:		; El de su tipo, o segun donde este
	ld l,(ix+005h)		;7ed5   ; tipo
	ld h,000h		;7ed8
	ld de,0765bh		;7eda   ; el color de cada tipo de ficha
	add hl,de			;7edd   ; HL + el color de cada tipo de ficha
	ld a,(hl)			;7ede   ; lee el byte que toca
	bit 1,a		;7edf   ; bit 1 del color de cada tipo de ficha?
	ret z			;7ee1   ; sale de color_de_la_ficha si es cero
	push iy		;7ee2   ; guarda IY: hace falta para otra cosa (X)
	push bc			;7ee4   ; guarda BC: hace falta para otra cosa (X)
	ld e,(ix+009h)		;7ee5   ; X
	ld d,(ix+00ah)		;7ee8   ; X, byte alto
	ld bc,00003h		;7eeb
	ld iy,(07d7dh)		;7eee   ; las zonas de color
busca_el_color:		; Segun la X
	ld l,(iy+000h)		;7ef2   ; hasta que X
	ld a,(iy+001h)		;7ef5   ; hasta que X, byte alto
	or a			;7ef8   ; hasta que X, byte alto: es cero?
	jr z,busca_el_color_2		;7ef9   ; si: adelante, a 0x7F07
	ld h,a			;7efb   ; hasta que X, byte alto, a H
	sbc hl,de		;7efc   ; HL - DE
	jr nc,busca_el_color_1		;7efe   ; no: adelante, a 0x7F04: el color
	add iy,bc		;7f00   ; IY + BC
	jr busca_el_color		;7f02   ; segun la X
busca_el_color_1:
	ld a,(iy+002h)		;7f04   ; el color
busca_el_color_2:
	pop bc			;7f07   ; BC otra vez, como en 0x7EE4
	pop iy		;7f08   ; IY otra vez, como en 0x7EE2
	ret			;7f0a   ; fin de busca_el_color
pinta_un_dibujo:		; Si cae dentro de la ventana
	call recorta_el_dibujo		;7f0b   ; lo que cae dentro
	ret c			;7f0e   ; sale de pinta_un_dibujo si recorta_el_dibujo vuelve con C
	res 6,(ix+000h)		;7f0f   ; quita la marca: no se ve en la ventana
	bit 5,(ix+000h)		;7f13   ; sin pintar?
	ret nz			;7f17   ; si: sale de pinta_un_dibujo
	push hl			;7f18   ; guarda HL, que saldra en BC
	push de			;7f19   ; guarda DE mientras llama a desde_donde_el_color y desde_donde_se_ve
	call desde_donde_el_color		;7f1a   ; lo mismo, para los colores
	ld de,(09112h)		;7f1d   ; el color, o donde estan
	add hl,de			;7f21   ; HL + el color, o donde estan
	ld (09103h),hl		;7f22   ; guarda los colores que tocan
	call desde_donde_se_ve		;7f25   ; HL, lo que se salta del dibujo por estar fuera
	pop de			;7f28   ; DE otra vez: ancho del dibujo, en medias columnas
	pop bc			;7f29   ; BC, con lo que habia en HL
	add hl,bc			;7f2a   ; HL + BC
	ld bc,(0910bh)		;7f2b   ; ancho del dibujo, en medias columnas
	ld a,(09110h)		;7f2f   ; si es un dibujo de fondo
	bit 4,a		;7f32   ; bit 4 de si es un dibujo de fondo?
	jr z,pinta_un_dibujo_1		;7f34   ; no: adelante, a 0x7F38: alto que se ve
	srl c		;7f36   ; entre 2: si es un dibujo de fondo
pinta_un_dibujo_1:
	ld a,(090f1h)		;7f38   ; alto que se ve
	ld b,a			;7f3b   ; alto que se ve, a B
	ld a,(090efh)		;7f3c   ; ancho que se ve
	jp pinta_puntos_y_colores		;7f3f   ; los dos
recorta_el_dibujo:		; Lo que cae dentro
	ld a,b			;7f42
	ld (0910bh),a		;7f43   ; guarda ancho del dibujo, en medias columnas
	ld b,000h		;7f46
	ld (090e9h),bc		;7f48   ; guarda alto del dibujo
	ld c,a			;7f4c
	sla c		;7f4d   ; C: x 2
	rl b		;7f4f   ; B: a la izquierda, con el acarreo
	sla c		;7f51   ; C: x 2
	rl b		;7f53   ; B: a la izquierda, con el acarreo
	ld (090e7h),bc		;7f55   ; guarda ancho del dibujo, en puntos
donde_se_pinta:		; DE, su sitio en el cuadro; acarreo si no se ve
	push hl			;7f59   ; guarda HL mientras llama a recorta_a_la_ventana y dir_en_la_ventana
	call recorta_a_la_ventana		;7f5a   ; por los cuatro lados
	jr c,donde_se_pinta_1		;7f5d   ; si: adelante, a 0x7F6D
	ld a,(090edh)		;7f5f   ; linea donde se pinta
	ld b,a			;7f62   ; linea donde se pinta, a B
	ld a,(090ebh)		;7f63   ; columna donde se pinta
	ld c,a			;7f66   ; columna donde se pinta, a C
	call dir_en_la_ventana		;7f67   ; DE, la direccion en el cuadro
	pop hl			;7f6a   ; HL otra vez, como en 0x7F59
	or a			;7f6b   ; sin acarreo; Z si A es cero
	ret			;7f6c   ; fin de donde_se_pinta
donde_se_pinta_1:
	pop hl			;7f6d   ; saca HL, que se guardo antes de llegar aqui
	scf			;7f6e   ; acarreo: donde_se_pinta dice que no
	ret			;7f6f   ; sale con acarreo de donde_se_pinta
pinta_por_piezas:		; Una figura hecha de varias
	dec hl			;7f70   ; HL, al byte de antes del dibujo
	push hl			;7f71   ; HL pasa a IY
	pop iy		;7f72   ; y ya esta en IY
	ld l,(iy+000h)		;7f74   ; cuantas piezas
	ld h,(iy+001h)		;7f77   ; la lista de piezas, byte alto
	ld b,a			;7f7a
	call ultima_parte		;7f7b   ; si va del reves, empieza por la ultima
	push hl			;7f7e   ; HL pasa a IY
	pop iy		;7f7f   ; y ya esta en IY
	ld a,(0910eh)		;7f81   ; si va del reves
	jp pinta_partes_1		;7f84   ; una a una
pinta_por_piezas_1:
	ret			;7f87   ; fin de pinta_por_piezas
pinta_partes_1:		; Una a una
	push bc			;7f88   ; guarda BC mientras llama a solo_la_x y medidas_del_dibujo
	push iy		;7f89   ; guarda IY mientras llama a solo_la_x y medidas_del_dibujo
	push ix		;7f8b   ; guarda IX mientras llama a solo_la_x y medidas_del_dibujo
	push af			;7f8d   ; guarda A y banderas mientras llama a solo_la_x y medidas_del_dibujo
	ld c,(iy+001h)		;7f8e   ; X de la pieza
	ld e,a			;7f91   ; si va del reves, a E
	or a			;7f92   ; si va del reves: es cero?
	jr z,pinta_partes_1_1		;7f93   ; si: adelante, a 0x7F98: Y de la pieza
	ld c,(iy+002h)		;7f95   ; X de la pieza, del reves
pinta_partes_1_1:
	ld a,(iy+000h)		;7f98   ; Y de la pieza
	push bc			;7f9b   ; guarda BC: hace falta para otra cosa
	ld c,a			;7f9c   ; Y de la pieza, a C
	ld b,000h		;7f9d   ; B a cero: solo cuenta C
	and 080h		;7f9f   ; Y de la pieza: solo los bits de 0x80
	jr z,pinta_partes_1_2		;7fa1   ; si: adelante, a 0x7FA4: Y
	dec b			;7fa3   ; B a cero: solo cuenta C - 1
pinta_partes_1_2:
	ld l,(ix+007h)		;7fa4   ; Y
	ld h,(ix+008h)		;7fa7   ; Y, byte alto
	add hl,bc			;7faa   ; HL + BC
	ld (090f5h),hl		;7fab   ; guarda la Y de lo que se pinta
	pop bc			;7fae   ; BC otra vez, como en 0x7F9B
	ld b,000h		;7faf
	bit 7,c		;7fb1   ; bit 7 de C?
	jr z,pinta_partes_1_3		;7fb3   ; no: adelante, a 0x7FB6: solo su X
	dec b			;7fb5
pinta_partes_1_3:
	call solo_la_x		;7fb6   ; solo su X
	add hl,bc			;7fb9   ; HL + BC
	ld (090f3h),hl		;7fba   ; guarda la X de lo que se pinta
	ld l,(iy+003h)		;7fbd   ; su dibujo
	ld h,(iy+004h)		;7fc0   ; su dibujo, byte alto
	xor a			;7fc3   ; A a cero, y sin acarreo
	bit 7,h		;7fc4   ; bit 7 de su dibujo, byte alto?
	jr z,pinta_partes_1_4		;7fc6   ; no: adelante, a 0x7FCC: si va del reves
	ld a,004h		;7fc8   ; 4, para si va del reves
	res 7,h		;7fca   ; quita el bit 7 de su dibujo, byte alto
pinta_partes_1_4:
	xor e			;7fcc   ; 4, para si va del reves, comparado, bit a bit, con E
	ld (0910eh),a		;7fcd   ; guarda si va del reves
	call medidas_del_dibujo		;7fd0   ; ancho, alto y si lleva colores
	call pinta_la_unica		;7fd3   ; la figura es de un dibujo solo
	pop af			;7fd6   ; A y banderas otra vez: sin mascara
	pop ix		;7fd7   ; IX otra vez: sin mascara
	pop iy		;7fd9   ; IY otra vez: sin mascara
	ld de,00005h		;7fdb   ; 5: para sumarlo
	bit 4,(ix+000h)		;7fde   ; sin mascara?
	jr z,pinta_partes_1_5		;7fe2   ; no: adelante, a 0x7FE7
	ld de,0fffbh		;7fe4   ; 5 menos, al sumarlo
pinta_partes_1_5:
	add iy,de		;7fe7   ; IY, 5 menos: a lo que sigue
	pop bc			;7fe9   ; BC otra vez, como en 0x7F88
	djnz pinta_partes_1		;7fea   ; repite desde 0x7F88, B vueltas: X de la pieza
	ret			;7fec   ; fin de pinta_partes_1
pinta_la_unica:		; La figura es de un dibujo solo
	jp pinta_un_dibujo		;7fed   ; si cae dentro de la ventana
ultima_parte:		; Si va del reves, empieza por la ultima
	bit 4,(ix+000h)		;7ff0   ; sin mascara?
	ret z			;7ff4   ; no: sale de ultima_parte
	ld a,b			;7ff5
	dec a			;7ff6
	ld e,a			;7ff7
	add a,a			;7ff8   ; cada pieza son cinco bytes
	add a,a			;7ff9   ; cada pieza son cinco bytes
	add a,e			;7ffa
	ld e,a			;7ffb
	ld d,000h		;7ffc   ; D a cero: solo cuenta E
	add hl,de			;7ffe   ; HL + DE
	ret			;7fff   ; fin de ultima_parte
sitio_de_la_figura:		; Su X y su Y
	ld l,(ix+007h)		;8000   ; Y
	ld h,(ix+008h)		;8003   ; Y, byte alto
	ld (090f5h),hl		;8006   ; guarda la Y de lo que se pinta
solo_la_x:		; Solo su X
	ld l,(ix+009h)		;8009   ; X
	ld h,(ix+00ah)		;800c   ; X, byte alto
	ld (090f3h),hl		;800f   ; guarda la X de lo que se pinta
	ret			;8012   ; fin de solo_la_x
recorta_a_la_ventana:		; Por los cuatro lados
	ld a,(090f3h)		;8013   ; la X de lo que se pinta
	and 0fch		;8016   ; la X de lo que se pinta: solo los bits de 0xFC
	ld (090f3h),a		;8018   ; guarda la X de lo que se pinta
	ld hl,00000h		;801b
	ld (090fbh),hl		;801e   ; guarda puntos que se quedan fuera por la izquierda
	ld (090fdh),hl		;8021   ; guarda lineas que se quedan fuera por arriba
	call recorta_a_lo_ancho		;8024   ; acarreo si no se ve nada
	ret c			;8027   ; sale de recorta_a_la_ventana si recorta_a_lo_ancho vuelve con C
	jr recorta_a_lo_ancho_3		;8028   ; adelante, a 0x8075: la Y de lo que se pinta
recorta_a_lo_ancho:		; Acarreo si no se ve nada
	ld hl,(090f3h)		;802a   ; la X de lo que se pinta
	ld de,(090dfh)		;802d   ; X de la esquina de la ventana, en puntos
	xor a			;8031   ; A a cero, y sin acarreo
	sbc hl,de		;8032   ; la X de lo que se pinta - X de la esquina de la ventana, en puntos
	jp p,recorta_a_lo_ancho_1		;8034   ; la diferencia es positiva: empieza dentro de la ventana
	ld de,(090e7h)		;8037   ; ancho del dibujo, en puntos
	add hl,de			;803b   ; la X de lo que se pinta + ancho del dibujo, en puntos
	ccf			;803c   ; el acarreo, del reves: ahora avisa de lo contrario
	ret c			;803d   ; sale de recorta_a_lo_ancho si hay acarreo
	ld a,l			;803e   ; la X de lo que se pinta, byte bajo, a A
	or h			;803f   ; la X de lo que se pinta, byte bajo, junto con la X de lo que se pinta, byte alto
	scf			;8040   ; acarreo: recorta_a_lo_ancho dice que no
	ret z			;8041   ; sale de recorta_a_lo_ancho si es cero
	ld bc,00000h		;8042
	ld (090ebh),bc		;8045   ; guarda columna donde se pinta
	ld (090efh),hl		;8049   ; guarda ancho que se ve
	ex de,hl			;804c   ; HL pasa a DE: la X de lo que se pinta
	or a			;804d   ; sin acarreo, para restar bien
	sbc hl,de		;804e   ; ancho del dibujo, en puntos - la X de lo que se pinta
	ld (090fbh),hl		;8050   ; guarda puntos que se quedan fuera por la izquierda
	ret			;8053   ; fin de recorta_a_lo_ancho
recorta_a_lo_ancho_1:
	ex de,hl			;8054   ; HL pasa a DE, y al reves
	ld hl,(07d8dh)		;8055   ; ancho de la ventana, en puntos
	or a			;8058   ; sin acarreo, para restar bien
	sbc hl,de		;8059   ; ancho de la ventana, en puntos - la X de lo que se pinta
	ret c			;805b   ; sale de recorta_a_lo_ancho si hay acarreo
	scf			;805c   ; acarreo: recorta_a_lo_ancho dice que no
	ret z			;805d   ; sale de recorta_a_lo_ancho si es cero
	ld (090ebh),de		;805e   ; guarda columna donde se pinta
	ld (090efh),hl		;8062   ; guarda ancho que se ve
	ld de,(090e7h)		;8065   ; ancho del dibujo, en puntos
	or a			;8069   ; sin acarreo, para restar bien
	sbc hl,de		;806a   ; ancho de la ventana, en puntos - ancho del dibujo, en puntos
	jr c,recorta_a_lo_ancho_2		;806c   ; si: adelante, a 0x8073
	ld (090efh),de		;806e   ; guarda ancho que se ve
	ret			;8072   ; fin de recorta_a_lo_ancho
recorta_a_lo_ancho_2:
	or a			;8073   ; sin acarreo; Z si A es cero
	ret			;8074   ; fin de recorta_a_lo_ancho
recorta_a_lo_ancho_3:
	ld hl,(090f5h)		;8075   ; la Y de lo que se pinta
	ld de,(090e1h)		;8078   ; Y de la esquina de la ventana, en puntos
	xor a			;807c   ; A a cero, y sin acarreo
	sbc hl,de		;807d   ; la Y de lo que se pinta - Y de la esquina de la ventana, en puntos
	jp p,recorta_a_lo_ancho_4		;807f   ; la diferencia es positiva: empieza dentro de la ventana
	ld de,(090e9h)		;8082   ; alto del dibujo
	add hl,de			;8086   ; la Y de lo que se pinta + alto del dibujo
	ccf			;8087   ; el acarreo, del reves: ahora avisa de lo contrario
	ret c			;8088   ; sale de recorta_a_lo_ancho si hay acarreo
	ld a,l			;8089   ; la Y de lo que se pinta, byte bajo, a A
	or h			;808a   ; la Y de lo que se pinta, byte bajo, junto con la Y de lo que se pinta, byte alto
	scf			;808b   ; acarreo: recorta_a_lo_ancho dice que no
	ret z			;808c   ; sale de recorta_a_lo_ancho si es cero
	ld bc,00000h		;808d
	ld (090edh),bc		;8090   ; guarda linea donde se pinta
	ld (090f1h),hl		;8094   ; guarda alto que se ve
	ex de,hl			;8097   ; HL pasa a DE: la Y de lo que se pinta
	or a			;8098   ; sin acarreo, para restar bien
	sbc hl,de		;8099   ; alto del dibujo - la Y de lo que se pinta
	ld (090fdh),hl		;809b   ; guarda lineas que se quedan fuera por arriba
	ret			;809e   ; fin de recorta_a_lo_ancho
recorta_a_lo_ancho_4:
	ex de,hl			;809f   ; HL pasa a DE, y al reves
	ld hl,(07d8fh)		;80a0   ; alto de la ventana, en puntos
	or a			;80a3   ; sin acarreo, para restar bien
	sbc hl,de		;80a4   ; alto de la ventana, en puntos - la Y de lo que se pinta
	ret c			;80a6   ; sale de recorta_a_lo_ancho si hay acarreo
	scf			;80a7   ; acarreo: recorta_a_lo_ancho dice que no
	ret z			;80a8   ; sale de recorta_a_lo_ancho si es cero
	ld (090edh),de		;80a9   ; guarda linea donde se pinta
	ld (090f1h),hl		;80ad   ; guarda alto que se ve
	ld de,(090e9h)		;80b0   ; alto del dibujo
	xor a			;80b4   ; A a cero, y sin acarreo
	sbc hl,de		;80b5   ; alto de la ventana, en puntos - alto del dibujo
	jr c,recorta_a_lo_ancho_5		;80b7   ; si: adelante, a 0x80BE
	ld (090f1h),de		;80b9   ; guarda alto que se ve
	ret			;80bd   ; fin de recorta_a_lo_ancho
recorta_a_lo_ancho_5:
	or a			;80be   ; sin acarreo; Z si A es cero
	ret			;80bf   ; fin de recorta_a_lo_ancho
donde_mira_la_ventana:		; La X y la Y de su esquina
	ld hl,(07d67h)		;80c0   ; Y de la ventana
	ld (090e1h),hl		;80c3   ; guarda Y de la esquina de la ventana, en puntos
	ld hl,(07d65h)		;80c6   ; X de la ventana
	ld a,l			;80c9   ; X de la ventana, byte bajo, a A
	and 0fch		;80ca   ; X de la ventana, byte bajo: solo los bits de 0xFC
	ld l,a			;80cc   ; X de la ventana, byte bajo, a L
	ld (090dfh),hl		;80cd   ; guarda X de la esquina de la ventana, en puntos
	ret			;80d0   ; fin de donde_mira_la_ventana
donde_mira_la_ventana_1:
	exx			;80d1   ; cambia al otro juego de registros: los colores del cuadro
	ld de,02000h		;80d2
	ld hl,091f6h		;80d5   ; los colores del cuadro
	exx			;80d8   ; vuelve a los de antes: el cuadro donde se monta la imagen
	ld hl,0a800h		;80d9   ; el cuadro donde se monta la imagen
	ld de,00000h		;80dc
	ld a,(08648h)		;80df   ; cada numero, con sus bits al reves
	ld b,a			;80e2   ; cada numero, con sus bits al reves, a B
vuelca_una_fila:		; Ocho lineas y sus colores
	push bc			;80e3   ; guarda BC: el bucle lo gasta
	push hl			;80e4   ; guarda HL: el bucle lo gasta
	di			;80e5   ; sin interrupciones mientras: al VDP
	ld a,e			;80e6   ; la direccion de la VRAM, byte bajo
	out (099h),a		;80e7   ; al VDP
	ld a,d			;80e9   ; la direccion de la VRAM, byte alto
	and 03fh		;80ea   ; solo 14 bits de direccion
	or 040h		;80ec   ; bit 6: es para escribir
	out (099h),a		;80ee   ; al VDP
	ex (sp),hl			;80f0   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;80f1   ; tiempo muerto: el VDP no va mas deprisa
	ld bc,00020h		;80f2   ; 32: una fila del mapa mas abajo
	ld a,c			;80f5   ; 32: una fila del mapa mas abajo, byte bajo, a A
vuelca_una_fila_1:
	ex af,af'			;80f6   ; guarda A en el otro juego: a la VRAM
	push hl			;80f7   ; guarda HL: hace falta para otra cosa (a la VRAM)
	ld a,(hl)			;80f8   ; lee el cuadro donde se monta la imagen
	out (098h),a		;80f9   ; a la VRAM
	add hl,bc			;80fb   ; HL + 32: una fila del mapa mas abajo
	ld a,(hl)			;80fc   ; lee el cuadro donde se monta la imagen
	out (098h),a		;80fd   ; a la VRAM
	add hl,bc			;80ff   ; 32: una fila del mapa mas abajo + 32: una fila del mapa mas abajo
	ld a,(hl)			;8100   ; lee el cuadro donde se monta la imagen
	out (098h),a		;8101   ; a la VRAM
	add hl,bc			;8103   ; 32: una fila del mapa mas abajo + 32: una fila del mapa mas abajo
	ld a,(hl)			;8104   ; lee el cuadro donde se monta la imagen
	out (098h),a		;8105   ; a la VRAM
	add hl,bc			;8107   ; 32: una fila del mapa mas abajo + 32: una fila del mapa mas abajo
	ld a,(hl)			;8108   ; lee el cuadro donde se monta la imagen
	out (098h),a		;8109   ; a la VRAM
	add hl,bc			;810b   ; 32: una fila del mapa mas abajo + 32: una fila del mapa mas abajo
	ld a,(hl)			;810c   ; lee el cuadro donde se monta la imagen
	out (098h),a		;810d   ; a la VRAM
	add hl,bc			;810f   ; 32: una fila del mapa mas abajo + 32: una fila del mapa mas abajo
	ld a,(hl)			;8110   ; lee el cuadro donde se monta la imagen
	out (098h),a		;8111   ; a la VRAM
	add hl,bc			;8113   ; 32: una fila del mapa mas abajo + 32: una fila del mapa mas abajo
	ld a,(hl)			;8114   ; lee el cuadro donde se monta la imagen
	out (098h),a		;8115   ; a la VRAM
	add hl,bc			;8117   ; 32: una fila del mapa mas abajo + 32: una fila del mapa mas abajo
	pop hl			;8118   ; HL otra vez, como en 0x80F7
	inc hl			;8119   ; HL al byte siguiente, para la proxima
	ex af,af'			;811a   ; recupera el A guardado
	dec a			;811b   ; 32: una fila del mapa mas abajo, byte bajo - 1
	jr nz,vuelca_una_fila_1		;811c   ; no: atras, a 0x80F6: a la VRAM
	exx			;811e   ; cambia al otro juego de registros: al VDP
	ld a,e			;811f   ; la direccion de la VRAM, byte bajo
	out (099h),a		;8120   ; al VDP
	ld a,d			;8122   ; la direccion de la VRAM, byte alto
	and 03fh		;8123   ; solo 14 bits de direccion
	or 040h		;8125   ; bit 6: es para escribir
	out (099h),a		;8127   ; al VDP
	ld c,020h		;8129
	push hl			;812b   ; guarda HL: el bucle lo gasta
vuelca_una_fila_2:
	ld b,008h		;812c   ; 8 vueltas
	ld a,(hl)			;812e   ; lee el byte que toca: a la VRAM
vuelca_una_fila_3:
	out (098h),a		;812f   ; a la VRAM
	djnz vuelca_una_fila_3		;8131   ; repite desde 0x812F, 8 vueltas: a la VRAM
	inc hl			;8133   ; HL al byte siguiente, para la proxima
	dec c			;8134
	jr nz,vuelca_una_fila_2		;8135   ; no: atras, a 0x812C: 8 vueltas
	pop hl			;8137   ; HL otra vez, como en 0x812B
	ld c,020h		;8138
	add hl,bc			;813a   ; HL + BC
	inc d			;813b
	exx			;813c   ; vuelve a los de antes
	ei			;813d   ; vuelven las interrupciones, y con ellas la musica
	pop hl			;813e   ; HL otra vez, como en 0x80E4
	inc h			;813f
	inc d			;8140
	pop bc			;8141   ; BC otra vez, como en 0x80E3
	djnz vuelca_una_fila		;8142   ; repite desde 0x80E3, B vueltas: al VDP
	ret			;8144   ; fin de vuelca_una_fila
dir_en_la_ventana:		; DE, la direccion en el cuadro
	ld a,(07d89h)		;8145   ; columna de la ventana en la pantalla
	add a,c			;8148   ; columna de la ventana en la pantalla + C
	ld c,a			;8149
	ld a,(07d8bh)		;814a   ; linea de la ventana en la pantalla
	add a,b			;814d   ; linea de la ventana en la pantalla + B
	ld b,a			;814e
dir_cuadro:		; DE, la direccion en el cuadro de B y C
	xor a			;814f   ; A a cero, para si cae en media columna
	ld e,a			;8150
	srl c		;8151   ; C: entre 2
	srl c		;8153   ; C: entre 2
	srl c		;8155   ; C: entre 2
	adc a,000h		;8157   ; A + 0, con el acarreo
	ld (0910fh),a		;8159   ; guarda si cae en media columna
	ld a,b			;815c
	srl a		;815d   ; A: entre 2
	rr e		;815f   ; E: a la derecha, con el acarreo
	srl a		;8161   ; A: entre 2
	rr e		;8163   ; E: a la derecha, con el acarreo
	srl a		;8165   ; A: entre 2
	rr e		;8167   ; E: a la derecha, con el acarreo
	add a,0a8h		;8169   ; A + 0xA8
	ld d,a			;816b
	ld a,c			;816c
	add a,e			;816d
	ld e,a			;816e
	ret			;816f   ; fin de dir_cuadro
suelto_suma_sin_cuadrar:		; B y C con el sitio de la ventana; nadie la llama
	ld a,(07d89h)		;8170   ; columna de la ventana en la pantalla
	add a,c			;8173   ; columna de la ventana en la pantalla + C
	ld c,a			;8174
	ld a,(07d8bh)		;8175   ; linea de la ventana en la pantalla
	add a,b			;8178   ; linea de la ventana en la pantalla + B
	ld b,a			;8179
dir_vram:		; DE, la direccion de B y C en la pantalla
	xor a			;817a   ; A a cero, para si cae en media columna
	srl c		;817b   ; C: entre 2
	srl c		;817d   ; C: entre 2
	srl c		;817f   ; C: entre 2
	adc a,000h		;8181   ; A + 0, con el acarreo
	ld (0910fh),a		;8183   ; guarda si cae en media columna
	ld a,b			;8186
	and 007h		;8187   ; A: solo los bits de 7
	sla c		;8189   ; C: x 2
	sla c		;818b   ; C: x 2
	sla c		;818d   ; C: x 2
	add a,c			;818f
	ld e,a			;8190
	ld a,b			;8191
	rra			;8192   ; A: a la derecha: el bit 0 sale al acarreo
	rra			;8193   ; A: a la derecha: el bit 0 sale al acarreo
	rra			;8194   ; A: a la derecha: el bit 0 sale al acarreo
	and 01fh		;8195   ; A: solo los bits de 0x1F
	ld d,a			;8197
	ret			;8198   ; fin de dir_vram
color_en_la_ventana:		; DE, la direccion de los colores
	call suma_la_ventana		;8199   ; B y C, con su sitio
	jr dir_color		;819c   ; DE, la direccion de los colores de B y C
suelto_color_en_vram:		; Nadie la llama
	call suma_la_ventana		;819e   ; B y C, con su sitio
	jr color_en_vram		;81a1   ; lo mismo, 0x2000 mas alla
suma_la_ventana:		; B y C, con su sitio
	ld a,(07d89h)		;81a3   ; columna de la ventana en la pantalla
	add a,c			;81a6   ; columna de la ventana en la pantalla + C
	ld c,a			;81a7
	ld a,(07d8bh)		;81a8   ; linea de la ventana en la pantalla
	add a,b			;81ab   ; linea de la ventana en la pantalla + B
	and 0f8h		;81ac   ; A: solo los bits de 0xF8
	ld b,a			;81ae
	ret			;81af   ; fin de suma_la_ventana
color_en_vram:		; Lo mismo, 0x2000 mas alla
	call dir_vram		;81b0   ; DE, la direccion de B y C en la pantalla
	set 5,d		;81b3   ; pone el bit 5 de direccion de la VRAM, byte alto
	ret			;81b5   ; fin de color_en_vram
dir_color:		; DE, la direccion de los colores de B y C
	ld de,091f6h		;81b6   ; los colores del cuadro
	srl c		;81b9   ; entre 8: los colores del cuadro
	srl c		;81bb   ; entre 8: los colores del cuadro
	srl c		;81bd   ; entre 8: los colores del cuadro
	ld l,b			;81bf
	ld h,000h		;81c0   ; H a cero, para multiplicar solo L
	add hl,hl			;81c2   ; x 4: los colores del cuadro
	add hl,hl			;81c3   ; HL x 2, y ya esta
	add hl,de			;81c4   ; HL + los colores del cuadro
	ld e,c			;81c5
	ld b,000h		;81c6   ; B a cero: solo cuenta C
	add hl,bc			;81c8   ; los colores del cuadro + BC
	ex de,hl			;81c9   ; HL pasa a DE, y al reves
	ret			;81ca   ; fin de dir_color
desde_donde_se_ve:		; HL, lo que se salta del dibujo por estar fuera
	ld a,(09110h)		;81cb   ; si es un dibujo de fondo
	bit 4,a		;81ce   ; bit 4 de si es un dibujo de fondo?
	jr nz,salta_lo_recortado_2		;81d0   ; si: HL, lo que hay que saltarse del dibujo
salta_lo_recortado:		; HL, lo que hay que saltarse del dibujo
	ld hl,00000h		;81d2
	ld de,(090fdh)		;81d5   ; lineas que se quedan fuera por arriba
	or a			;81d9   ; sin acarreo, para restar bien
	sbc hl,de		;81da   ; HL - lineas que se quedan fuera por arriba
	jr z,salta_lo_recortado_1		;81dc   ; si: adelante, a 0x81E4: ancho que se ve
	ld a,(0910bh)		;81de   ; ancho del dibujo, en medias columnas
	call multiplica		;81e1   ; HL = A x DE
salta_lo_recortado_1:
	ld a,(090efh)		;81e4   ; ancho que se ve
	srl a		;81e7   ; entre 4: ancho que se ve
	srl a		;81e9   ; entre 4: ancho que se ve
	ld (090efh),a		;81eb   ; guarda ancho que se ve
	ld de,(090fbh)		;81ee   ; puntos que se quedan fuera por la izquierda
	ld d,000h		;81f2   ; D a cero: solo cuenta E
	srl e		;81f4   ; E: entre 2
	srl e		;81f6   ; E: entre 2
	ld a,(0910eh)		;81f8   ; si va del reves
	and 004h		;81fb   ; si va del reves: solo los bits de 4
	jr nz,salta_lo_recortado_3		;81fd   ; no: adelante, a 0x8201: ancho del dibujo, en medias columnas
	add hl,de			;81ff   ; el producto + DE
	ret			;8200   ; fin de salta_lo_recortado
salta_lo_recortado_3:
	ld bc,(0910bh)		;8201   ; ancho del dibujo, en medias columnas
	ld b,d			;8205   ; D a cero: solo cuenta E, a B
	dec c			;8206
	add hl,bc			;8207   ; el producto + BC
	sbc hl,de		;8208   ; el producto - DE
	ret			;820a   ; fin de salta_lo_recortado
salta_lo_recortado_2:		; HL, lo que hay que saltarse del dibujo
	ld hl,00000h		;820b
	ld de,(090fdh)		;820e   ; lineas que se quedan fuera por arriba
	or a			;8212   ; sin acarreo, para restar bien
	sbc hl,de		;8213   ; HL - lineas que se quedan fuera por arriba
	jr z,salta_lo_recortado_2_1		;8215   ; si: adelante, a 0x821F: ancho que se ve
	ld a,(0910bh)		;8217   ; ancho del dibujo, en medias columnas
	srl a		;821a   ; entre 2: ancho del dibujo, en medias columnas
	call multiplica		;821c   ; HL = A x DE
salta_lo_recortado_2_1:
	ld a,(090efh)		;821f   ; ancho que se ve
	srl a		;8222   ; entre 4: ancho que se ve
	srl a		;8224   ; entre 4: ancho que se ve
	ld (090efh),a		;8226   ; guarda ancho que se ve
	xor a			;8229   ; A a cero, y sin acarreo
	ld de,(090fbh)		;822a   ; puntos que se quedan fuera por la izquierda
	ld d,000h		;822e
	srl e		;8230   ; E: entre 2
	srl e		;8232   ; E: entre 2
	srl e		;8234   ; E: entre 2
	adc a,000h		;8236   ; A + 0, con el acarreo
	ld (09111h),a		;8238   ; guarda si empieza en media columna
	ld a,(0910eh)		;823b   ; si va del reves
	and 004h		;823e   ; si va del reves: solo los bits de 4
	jr nz,salta_lo_recortado_2_2		;8240   ; no: adelante, a 0x8244: ancho del dibujo, en medias columnas
	add hl,de			;8242   ; el producto + DE
	ret			;8243   ; fin de salta_lo_recortado_2
salta_lo_recortado_2_2:
	ld bc,(0910bh)		;8244   ; ancho del dibujo, en medias columnas
	srl c		;8248   ; entre 2: ancho del dibujo, en medias columnas
	ld b,d			;824a
	dec c			;824b
	add hl,bc			;824c   ; el producto + BC
	sbc hl,de		;824d   ; el producto - DE
	ret			;824f   ; fin de salta_lo_recortado_2
desde_donde_el_color:		; Lo mismo, para los colores
	ld a,(090edh)		;8250   ; linea donde se pinta
	ld b,a			;8253   ; linea donde se pinta, a B
	ld a,(090ebh)		;8254   ; columna donde se pinta
	ld c,a			;8257   ; columna donde se pinta, a C
	call color_en_la_ventana		;8258   ; DE, la direccion de los colores
	ld (09105h),de		;825b   ; guarda donde van los colores en el cuadro
	ld a,(09114h)		;825f   ; si lleva sus colores
	or a			;8262   ; si lleva sus colores: es cero?
	ret z			;8263   ; sale de desde_donde_el_color si es cero: si lleva sus colores
	ld hl,00000h		;8264
	ld de,(090fdh)		;8267   ; lineas que se quedan fuera por arriba
	srl e		;826b   ; lineas que se quedan fuera por arriba, byte bajo: entre 2
	srl e		;826d   ; lineas que se quedan fuera por arriba, byte bajo: entre 2
	srl e		;826f   ; lineas que se quedan fuera por arriba, byte bajo: entre 2
	or a			;8271   ; sin acarreo, para restar bien
	sbc hl,de		;8272   ; HL - lineas que se quedan fuera por arriba
	jr z,desde_donde_el_color_1		;8274   ; si: adelante, a 0x827E: lo que se salta de los colores
	ld a,(0910bh)		;8276   ; ancho del dibujo, en medias columnas
	srl a		;8279   ; entre 2: ancho del dibujo, en medias columnas
	call multiplica		;827b   ; HL = A x DE
desde_donde_el_color_1:
	ld (090ffh),hl		;827e   ; guarda lo que se salta de los colores
	ld de,(090fbh)		;8281   ; puntos que se quedan fuera por la izquierda
	ld d,000h		;8285   ; D a cero: solo cuenta E
	srl e		;8287   ; E: entre 2
	srl e		;8289   ; E: entre 2
	srl e		;828b   ; E: entre 2
	ld a,(0910eh)		;828d   ; si va del reves
	and 004h		;8290   ; si va del reves: solo los bits de 4
	jr nz,desde_donde_el_color_2		;8292   ; no: adelante, a 0x8296: ancho del dibujo, en medias columnas
	add hl,de			;8294   ; el producto + DE
	ret			;8295   ; fin de desde_donde_el_color
desde_donde_el_color_2:
	ld bc,(0910bh)		;8296   ; ancho del dibujo, en medias columnas
	srl c		;829a   ; entre 2: ancho del dibujo, en medias columnas
	ld b,d			;829c   ; D a cero: solo cuenta E, a B
	dec c			;829d
	add hl,bc			;829e   ; el producto + BC
	sbc hl,de		;829f   ; el producto - DE
	ret			;82a1   ; fin de desde_donde_el_color

; ----------------------------------------------------------------------
; DATOS pintores: Las 32 rutinas de pintar: con mascara o sin ella, del reves,
;   y en media columna
;   0x82a2..0x82e2  (64 bytes)
DATA_pintores:
	defb 054h,083h,054h,083h,067h,083h,067h,083h,07bh,083h,07bh,083h,099h,083h,099h,083h	; 82a2  T.T.g.g.{.{.....
	defb 0b8h,083h,0b8h,083h,0b8h,083h,0b8h,083h,0b8h,083h,0b8h,083h,0b8h,083h,0b8h,083h	; 82b2  ................
	defb 0d2h,083h,0b8h,083h,0c5h,083h,0dah,083h,00ah,084h,0e4h,083h,0f6h,083h,019h,084h	; 82c2  ................
	defb 0d2h,083h,0b8h,083h,0c5h,083h,0dah,083h,00ah,084h,0e4h,083h,0f6h,083h,019h,084h	; 82d2  ................

; ======================================================================
; CODIGO 0x82e2..0x8648  (870 bytes)
; ======================================================================


pinta_puntos_y_colores:		; Los dos
	push af			;82e2   ; guarda A y banderas mientras llama a pinta_figura
	push bc			;82e3   ; guarda BC mientras llama a pinta_figura
	call pinta_figura		;82e4   ; elige una de las rutinas de pintar
	pop bc			;82e7   ; BC otra vez: si lleva sus colores
	ld a,(09114h)		;82e8   ; si lleva sus colores
	or a			;82eb   ; si lleva sus colores: es cero?
	jr nz,pinta_puntos_y_colores_1		;82ec   ; no: adelante, a 0x82F5: donde van los colores en el cuadro
	pop af			;82ee   ; A y banderas otra vez: donde van los colores en el cuadro
	ld hl,(09105h)		;82ef   ; donde van los colores en el cuadro
	jp colorea_por_donde_pasa		;82f2   ; el papel de cada caracter
pinta_puntos_y_colores_1:
	pop af			;82f5   ; saca A y banderas, que se guardo antes de llegar aqui
	ld de,(09105h)		;82f6   ; donde van los colores en el cuadro
	ld hl,(09103h)		;82fa   ; los colores que tocan
	srl b		;82fd   ; B: entre 2
	srl b		;82ff   ; B: entre 2
	srl b		;8301   ; B: entre 2
	jp copia_colores_con_huecos		;8303   ; los que valen 1, no
pinta_figura:		; Elige una de las rutinas de pintar
	ld (0833eh),a		;8306   ; guarda el ancho, dentro de la instruccion
	exx			;8309   ; cambia al otro juego de registros: si va del reves
	ld a,(0910eh)		;830a   ; si va del reves
	ld de,(0910fh)		;830d   ; si cae en media columna
	sla e		;8311   ; x 2: si cae en media columna
	add a,e			;8313   ; si va del reves + si cae en media columna, byte bajo
	ld e,a			;8314   ; si va del reves + si cae en media columna, a E
	ld a,(09111h)		;8315   ; si empieza en media columna
	or e			;8318   ; si empieza en media columna, junto con si va del reves + si cae en media
	ld e,a			;8319   ; si empieza en media columna, a E
	ld a,(0910dh)		;831a   ; si va sin mascara
	add a,e			;831d   ; si va sin mascara + si empieza en media columna
	ld de,(09110h)		;831e   ; si es un dibujo de fondo
	add a,e			;8322   ; si va sin mascara + si empieza en media + si es un dibujo de fondo, byte bajo
	ld e,a			;8323   ; si va sin mascara + si + si es un dibujo de fondo, a E
	ld d,000h		;8324   ; D a cero: solo cuenta E
	sla e		;8326   ; x 2: si es un dibujo de fondo
	ld hl,082a2h		;8328   ; las 32 rutinas de pintar
	add hl,de			;832b   ; las 32 rutinas de pintar + DE
	ld a,(hl)			;832c   ; lee las 32 rutinas de pintar
	ld (08341h),a		;832d   ; guarda la rutina de pintar, dentro de la instruccion
	inc hl			;8330   ; HL al byte siguiente de las 32 rutinas de pintar
	ld a,(hl)			;8331   ; lee las 32 rutinas de pintar
	ld (08342h),a		;8332   ; guarda la rutina de pintar, byte alto
	exx			;8335   ; vuelve a los de antes: cada byte de mascara y tinta
	ld ix,086c9h		;8336   ; cada byte de mascara y tinta, pasado a lo que se pinta
pinta_linea:		; Una linea de la figura
	push bc			;833a   ; guarda BC mientras llama a la BIOS
	push hl			;833b   ; guarda HL mientras llama a la BIOS
	push de			;833c   ; guarda DE, que saldra en HL
	ld b,000h		;833d   ; el numero se escribe aqui desde 0x8306
	ex de,hl			;833f   ; HL pasa a DE, y al reves
	call 00000h		;8340   ; BIOS CHKRAM - Tests RAM and sets RAM slot for the system  [alias: STARTUP, RESET, BOOT]
	pop hl			;8343   ; HL, con lo que habia en DE
	ld de,00020h		;8344   ; 32: una fila del mapa mas abajo
	add hl,de			;8347   ; HL + 32: una fila del mapa mas abajo
	ex de,hl			;8348   ; HL pasa a DE, y al reves
	pop hl			;8349   ; HL otra vez, como en 0x833B
	pop bc			;834a   ; BC otra vez, como en 0x833A
	ld a,c			;834b
	add a,l			;834c
	ld l,a			;834d
	jr nc,pinta_linea_1		;834e   ; no: adelante, a 0x8351
	inc h			;8350
pinta_linea_1:
	djnz pinta_linea		;8351   ; repite desde 0x833A, B vueltas
	ret			;8353   ; fin de pinta_linea
pinta_a:		; Media celda con mascara, del derecho
	ld a,(de)			;8354   ; lee el byte que toca
	and 00fh		;8355   ; A: solo los bits de 0x0F
	cpl			;8357
	rlca			;8358   ; A: gira a la izquierda
	rlca			;8359   ; A: gira a la izquierda
	rlca			;835a   ; A: gira a la izquierda
	rlca			;835b   ; A: gira a la izquierda
	and (hl)			;835c
	ld c,a			;835d
	ld a,(de)			;835e   ; lee el byte que toca
	and 0f0h		;835f   ; A: solo los bits de 0xF0
	or c			;8361
	ld (hl),a			;8362   ; lo guarda donde apunta HL
	inc de			;8363   ; DE al byte siguiente, para la proxima
	djnz pinta_a2		;8364   ; repite desde 0x8267, B vueltas: lineas que se quedan fuera por arriba
	ret			;8366   ; fin de pinta_a
pinta_a2:		; La otra media
	ld a,(de)			;8367   ; lee el byte que toca
	and 00fh		;8368   ; A: solo los bits de 0x0F
	cpl			;836a
	and (hl)			;836b
	ld c,a			;836c
pinta_c2:		; La otra media
	ld a,(de)			;836d   ; lee el byte que toca
	rlca			;836e   ; A: gira a la izquierda
	rlca			;836f   ; A: gira a la izquierda
	rlca			;8370   ; A: gira a la izquierda
	rlca			;8371   ; A: gira a la izquierda
	and 00fh		;8372   ; A: solo los bits de 0x0F
	or c			;8374
	ld (hl),a			;8375   ; lo guarda donde apunta HL
	inc de			;8376   ; DE al byte siguiente, para la proxima
	inc hl			;8377   ; HL al byte siguiente, para la proxima
	djnz pinta_a		;8378   ; repite desde 0x8354, B vueltas
	ret			;837a   ; fin de pinta_c2
pinta_b:		; Media celda con mascara, del reves
	ld a,(de)			;837b   ; lee el byte que toca
	ld (08384h),a		;837c   ; lo escribe dentro de la instruccion de 0x8382
	ld (08390h),a		;837f   ; lo escribe dentro de la instruccion de 0x838E
	ld a,(ix+000h)		;8382   ; un byte del dibujo
	and 00fh		;8385   ; un byte del dibujo: solo los bits de 0x0F
	cpl			;8387
	rlca			;8388   ; un byte del dibujo: gira a la izquierda
	rlca			;8389   ; un byte del dibujo: gira a la izquierda
	rlca			;838a   ; un byte del dibujo: gira a la izquierda
	rlca			;838b   ; un byte del dibujo: gira a la izquierda
	and (hl)			;838c   ; un byte del dibujo, solo lo comun con .
	ld c,a			;838d   ; un byte del dibujo, a C
	ld a,(ix+000h)		;838e   ; un byte del dibujo
	and 0f0h		;8391   ; un byte del dibujo: solo los bits de 0xF0
	or c			;8393   ; un byte del dibujo, junto con un byte del dibujo
	ld (hl),a			;8394   ; lo guarda donde apunta HL: un byte del dibujo
	dec de			;8395   ; DE, al byte de antes
	djnz pinta_b2		;8396   ; la otra media celda
	ret			;8398   ; fin de pinta_b
pinta_b2:		; La otra media
	ld a,(de)			;8399   ; lee el byte que toca
	ld (083a2h),a		;839a   ; lo escribe dentro de la instruccion de 0x83A0
	ld (083aah),a		;839d   ; lo escribe dentro de la instruccion de 0x83A8
	ld a,(ix+000h)		;83a0   ; un byte del dibujo
	and 00fh		;83a3   ; un byte del dibujo: solo los bits de 0x0F
	cpl			;83a5
	and (hl)			;83a6   ; un byte del dibujo, solo lo comun con .
	ld c,a			;83a7   ; un byte del dibujo, a C
	ld a,(ix+000h)		;83a8   ; un byte del dibujo
	rlca			;83ab   ; los bits altos, abajo: un byte del dibujo
	rlca			;83ac   ; los bits altos, abajo: un byte del dibujo
	rlca			;83ad   ; los bits altos, abajo: un byte del dibujo
	rlca			;83ae   ; los bits altos, abajo: un byte del dibujo
	and 00fh		;83af   ; un byte del dibujo: solo los bits de 0x0F
	or c			;83b1   ; un byte del dibujo, junto con un byte del dibujo
	ld (hl),a			;83b2   ; lo guarda donde apunta HL
	dec de			;83b3   ; DE, al byte de antes
	inc hl			;83b4   ; HL al byte siguiente, para la proxima
	djnz pinta_b		;83b5   ; repite desde 0x837B, B vueltas: un byte del dibujo
	ret			;83b7   ; fin de pinta_b2
pinta_g:		; Encima, corrida y del reves
	ld a,(de)			;83b8   ; lee el byte que toca
	rlca			;83b9   ; A: gira a la izquierda
	rlca			;83ba   ; A: gira a la izquierda
	rlca			;83bb   ; A: gira a la izquierda
	rlca			;83bc   ; A: gira a la izquierda
	and 0f0h		;83bd   ; A: solo los bits de 0xF0
	or (hl)			;83bf
	ld (hl),a			;83c0   ; lo guarda donde apunta HL
	inc de			;83c1   ; DE al byte siguiente, para la proxima
	djnz pinta_e2		;83c2   ; la otra media celda
	ret			;83c4   ; fin de pinta_g
pinta_e2:		; La otra media
	ld a,(de)			;83c5   ; lee el byte que toca
	rlca			;83c6   ; A: gira a la izquierda
	rlca			;83c7   ; A: gira a la izquierda
	rlca			;83c8   ; A: gira a la izquierda
	rlca			;83c9   ; A: gira a la izquierda
	and 00fh		;83ca   ; A: solo los bits de 0x0F
	or (hl)			;83cc
	ld (hl),a			;83cd   ; lo guarda donde apunta HL
	inc hl			;83ce   ; HL al byte siguiente, para la proxima
	djnz pinta_g		;83cf   ; repite desde 0x83B8, B vueltas
	ret			;83d1   ; fin de pinta_e2
pinta_e2_1:
	ld a,(de)			;83d2   ; lee el byte que toca
	and 0f0h		;83d3   ; A: solo los bits de 0xF0
	or (hl)			;83d5
	ld (hl),a			;83d6   ; lo guarda donde apunta HL
	djnz pinta_f2		;83d7   ; la otra media celda
	ret			;83d9   ; fin de pinta_e2
pinta_f2:		; La otra media
	ld a,(de)			;83da   ; lee el byte que toca
	and 00fh		;83db   ; A: solo los bits de 0x0F
	or (hl)			;83dd
	ld (hl),a			;83de   ; lo guarda donde apunta HL
	inc hl			;83df   ; HL al byte siguiente, para la proxima
	inc de			;83e0   ; DE al byte siguiente, para la proxima
	djnz pinta_e2_1		;83e1   ; repite desde 0x83D2, B vueltas: la otra media celda
	ret			;83e3   ; fin de pinta_f2
pinta_fondo_del_reves:		; Media columna, dada la vuelta
	ld a,(de)			;83e4   ; lee el byte que toca
	ld (083eah),a		;83e5   ; lo escribe dentro de la instruccion de 0x83E8
	ld a,(ix+000h)		;83e8   ; un byte del dibujo
	rlca			;83eb   ; los bits altos, abajo: un byte del dibujo
	rlca			;83ec   ; los bits altos, abajo: un byte del dibujo
	rlca			;83ed   ; los bits altos, abajo: un byte del dibujo
	rlca			;83ee   ; los bits altos, abajo: un byte del dibujo
	and 0f0h		;83ef   ; un byte del dibujo: solo los bits de 0xF0
	or (hl)			;83f1   ; un byte del dibujo, junto con .
	ld (hl),a			;83f2   ; lo guarda donde apunta HL
	djnz pinta_fondo_del_reves_2		;83f3   ; repite desde 0x82F6, B vueltas: donde van los colores en el cuadro
	ret			;83f5   ; fin de pinta_fondo_del_reves
pinta_fondo_del_reves_2:		; La otra media
	ld a,(de)			;83f6   ; lee el byte que toca
	ld (083fch),a		;83f7   ; lo escribe dentro de la instruccion de 0x83FA
	ld a,(ix+000h)		;83fa   ; un byte del dibujo
	rlca			;83fd   ; los bits altos, abajo: un byte del dibujo
	rlca			;83fe   ; los bits altos, abajo: un byte del dibujo
	rlca			;83ff   ; los bits altos, abajo: un byte del dibujo
	rlca			;8400   ; los bits altos, abajo: un byte del dibujo
	and 00fh		;8401   ; un byte del dibujo: solo los bits de 0x0F
	or (hl)			;8403   ; un byte del dibujo, junto con .
	ld (hl),a			;8404   ; lo guarda donde apunta HL
	dec de			;8405   ; DE, al byte de antes
	inc hl			;8406   ; HL al byte siguiente, para la proxima
	djnz pinta_fondo_del_reves		;8407   ; repite desde 0x83E4, B vueltas: un byte del dibujo
	ret			;8409   ; fin de pinta_fondo_del_reves_2
pinta_fondo_del_reves_3:		; Lo mismo, cuadrado con la columna
	ld a,(de)			;840a   ; lee el byte que toca
	ld (08410h),a		;840b   ; lo escribe dentro de la instruccion de 0x840E
	ld a,(ix+000h)		;840e   ; un byte del dibujo
	and 0f0h		;8411   ; un byte del dibujo: solo los bits de 0xF0
	or (hl)			;8413   ; un byte del dibujo, junto con .
	ld (hl),a			;8414   ; lo guarda donde apunta HL: un byte del dibujo
	dec de			;8415   ; DE, al byte de antes
	djnz pinta_fondo_del_reves_4		;8416   ; repite desde 0x8319, B vueltas: si va sin mascara
	ret			;8418   ; fin de pinta_fondo_del_reves_3
pinta_fondo_del_reves_4:		; La otra media
	ld a,(de)			;8419   ; lee el byte que toca
	ld (0841fh),a		;841a   ; lo escribe dentro de la instruccion de 0x841D
	ld a,(ix+000h)		;841d   ; un byte del dibujo
	and 00fh		;8420   ; un byte del dibujo: solo los bits de 0x0F
	or (hl)			;8422   ; un byte del dibujo, junto con .
	ld (hl),a			;8423   ; lo guarda donde apunta HL: un byte del dibujo
	inc hl			;8424   ; HL al byte siguiente, para la proxima
	djnz pinta_fondo_del_reves_3		;8425   ; repite desde 0x840A, B vueltas: un byte del dibujo
	ret			;8427   ; fin de pinta_fondo_del_reves_4
repinta_el_fondo:		; De la copia, al cuadro
	ld de,0a800h		;8428   ; el cuadro donde se monta la imagen
	ld a,(07d8fh)		;842b   ; alto de la ventana, en puntos
	ld b,a			;842e   ; alto de la ventana, en puntos, a B
	ld hl,(07d7bh)		;842f   ; los puntos del fondo
	call copia_lineas		;8432   ; B veces
	ld de,091f6h		;8435   ; los colores del cuadro
	ld b,018h		;8438   ; 24 vueltas
	ld hl,02dcbh		;843a   ; sus colores, uno por caracter
copia_lineas:		; B veces
	push bc			;843d   ; guarda BC mientras llama a copia_ocho
	call copia_ocho		;843e   ; ocho bytes
	pop bc			;8441   ; BC otra vez, como en 0x843D
	djnz copia_lineas		;8442   ; repite desde 0x843D, 24 vueltas: ocho bytes
	ret			;8444   ; fin de copia_lineas
suelto_repite_el_dibujo:		; Hasta llenar un rectangulo; aqui no lo llama nadie
	call desde_donde_el_color		;8445   ; lo mismo, para los colores
	ld de,(09112h)		;8448   ; el color, o donde estan
	add hl,de			;844c   ; HL + el color, o donde estan
	ld (09103h),hl		;844d   ; guarda los colores que tocan
	ld hl,(09101h)		;8450   ; el dibujo que se repite
	ld de,(090e3h)		;8453   ; columnas que se recortan del trozo
	add hl,de			;8457   ; el dibujo que se repite + columnas que se recortan del trozo
	ld de,(090e5h)		;8458   ; lineas que se recortan del trozo
	add hl,de			;845c   ; el dibujo que se repite + lineas que se recortan del trozo
	ld a,(090e7h)		;845d   ; ancho del dibujo, en puntos
	ld (090e8h),a		;8460   ; guarda ancho que falta por llenar
	ld a,(090edh)		;8463   ; linea donde se pinta
	ld b,a			;8466   ; linea donde se pinta, a B
	ld a,(090ebh)		;8467   ; columna donde se pinta
	ld c,a			;846a   ; columna donde se pinta, a C
	call dir_en_la_ventana		;846b   ; DE, la direccion en el cuadro
	ld bc,(090efh)		;846e   ; ancho que se ve
suelto_repite_el_dibujo_1:
	push de			;8472   ; guarda DE, que saldra en HL
	push bc			;8473   ; guarda BC mientras llama a pinta_lo_recortado
	ld a,c			;8474   ; ancho que se ve, byte bajo, a A
	ex af,af'			;8475   ; guarda A en el otro juego: alto que se ve
	ld a,(090f1h)		;8476   ; alto que se ve
	ld b,a			;8479   ; alto que se ve, a B
	ld a,(09108h)		;847a   ; ancho del dibujo que se repite
	ld c,a			;847d   ; ancho del dibujo que se repite, a C
	ex af,af'			;847e   ; recupera el A guardado: puntos y colores, de frente o encima
	call pinta_lo_recortado		;847f   ; puntos y colores, de frente o encima
	pop bc			;8482   ; BC otra vez: donde van los colores en el cuadro
	ld b,000h		;8483   ; B a cero: solo cuenta C
	srl c		;8485   ; entre 2: puntos y colores, de frente o encima
	ld hl,(09105h)		;8487   ; donde van los colores en el cuadro
	add hl,bc			;848a   ; donde van los colores en el cuadro + BC
	ld (09105h),hl		;848b   ; guarda donde van los colores en el cuadro
	pop hl			;848e   ; HL, con lo que habia en DE
	add hl,bc			;848f   ; HL + BC
	ex de,hl			;8490   ; HL pasa a DE, y al reves
	ld hl,(09112h)		;8491   ; el color, o donde estan
	ld bc,(090ffh)		;8494   ; lo que se salta de los colores
	add hl,bc			;8498   ; el color, o donde estan + lo que se salta de los colores
	ld (09103h),hl		;8499   ; guarda los colores que tocan
	ld hl,(09101h)		;849c   ; el dibujo que se repite
	ld bc,(090e5h)		;849f   ; lineas que se recortan del trozo
	add hl,bc			;84a3   ; el dibujo que se repite + lineas que se recortan del trozo
	ld bc,(09108h)		;84a4   ; ancho del dibujo que se repite
	ld a,(090e8h)		;84a8   ; ancho que falta por llenar
	or a			;84ab   ; ancho que falta por llenar: es cero?
	jr z,suelto_repite_el_dibujo_2		;84ac   ; si: adelante, a 0x84BE: lineas que se quedan fuera por arriba
	sub c			;84ae   ; ancho que falta por llenar - ancho del dibujo que se repite
	ld (090e8h),a		;84af   ; guarda ancho que falta por llenar
	jr nc,suelto_repite_el_dibujo_1		;84b2   ; no: atras, a 0x8472: alto que se ve
	add a,c			;84b4   ; ancho que falta por llenar - ancho del + ancho del dibujo que se repite
	ld c,a			;84b5   ; ancho que falta por llenar - + ancho del dibujo, a C
	jr z,suelto_repite_el_dibujo_2		;84b6   ; si: adelante, a 0x84BE: lineas que se quedan fuera por arriba
	xor a			;84b8   ; A a cero, para ancho que falta por llenar
	ld (090e8h),a		;84b9   ; guarda ancho que falta por llenar
	jr suelto_repite_el_dibujo_1		;84bc   ; atras, a 0x8472: alto que se ve
suelto_repite_el_dibujo_2:
	ld hl,00000h		;84be
	ld (090fdh),hl		;84c1   ; guarda lineas que se quedan fuera por arriba
	ld (090e5h),hl		;84c4   ; guarda lineas que se recortan del trozo
	ld bc,(090f1h)		;84c7   ; alto que se ve
	ld a,(090edh)		;84cb   ; linea donde se pinta
	add a,c			;84ce   ; linea donde se pinta + alto que se ve, byte bajo
	ld (090edh),a		;84cf   ; guarda linea donde se pinta
	ld bc,(09107h)		;84d2   ; alto del dibujo que se repite
	ld (090f1h),bc		;84d6   ; guarda alto que se ve
	ld a,(090e9h)		;84da   ; alto del dibujo
	or a			;84dd   ; alto del dibujo: es cero?
	ret z			;84de   ; sale de suelto_repite_el_dibujo si es cero: alto del dibujo
	sub c			;84df   ; alto del dibujo - alto del dibujo que se repite, byte bajo
	ld (090e9h),a		;84e0   ; guarda alto del dibujo
	jp nc,suelto_repite_el_dibujo		;84e3   ; no: hasta llenar un rectangulo
	add a,c			;84e6   ; alto del dibujo - alto del dibujo que + alto del dibujo que se repite, byte bajo
	ld (090f1h),a		;84e7   ; guarda alto que se ve
	ret z			;84ea   ; sale de suelto_repite_el_dibujo si es cero: alto que se ve
	xor a			;84eb   ; A a cero, para alto del dibujo
	ld (090e9h),a		;84ec   ; guarda alto del dibujo
	jp suelto_repite_el_dibujo		;84ef   ; hasta llenar un rectangulo
pinta_lo_recortado:		; Puntos y colores, de frente o encima
	bit 7,(iy+000h)		;84f2   ; mira el bit 7: que dibujo es
	jp nz,pinta_lo_recortado_2		;84f6   ; no: adelante, a 0x851C: elige una de las rutinas de pintar
	push af			;84f9   ; guarda A y banderas mientras llama a copia_trozo
	push bc			;84fa   ; guarda BC mientras llama a copia_trozo
	call copia_trozo		;84fb   ; linea a linea, saltando dentro de una tira de LDI
	pop bc			;84fe   ; BC otra vez: si lleva sus colores
	srl b		;84ff   ; B: entre 2
	srl b		;8501   ; B: entre 2
	srl b		;8503   ; B: entre 2
	ld a,(09114h)		;8505   ; si lleva sus colores
	or a			;8508   ; si lleva sus colores: es cero?
	jr nz,pinta_lo_recortado_1		;8509   ; no: adelante, a 0x8512: donde van los colores en el cuadro
	pop af			;850b   ; A y banderas otra vez: donde van los colores en el cuadro
	ld hl,(09105h)		;850c   ; donde van los colores en el cuadro
	jp color_igual		;850f   ; todo de un color
pinta_lo_recortado_1:
	pop af			;8512   ; saca A y banderas, que se guardo antes de llegar aqui
	ld de,(09105h)		;8513   ; donde van los colores en el cuadro
	ld hl,(09103h)		;8517   ; los colores que tocan
	jr copia_trozo_1		;851a   ; adelante, a 0x854C
pinta_lo_recortado_2:
	push af			;851c   ; guarda A y banderas mientras llama a pinta_figura
	push bc			;851d   ; guarda BC mientras llama a pinta_figura
	call pinta_figura		;851e   ; elige una de las rutinas de pintar
	pop bc			;8521   ; BC otra vez: si lleva sus colores
	srl b		;8522   ; B: entre 2
	srl b		;8524   ; B: entre 2
	srl b		;8526   ; B: entre 2
	ld a,(09114h)		;8528   ; si lleva sus colores
	or a			;852b   ; si lleva sus colores: es cero?
	jr nz,pinta_lo_recortado_3		;852c   ; no: adelante, a 0x8535: donde van los colores en el cuadro
	pop af			;852e   ; A y banderas otra vez: donde van los colores en el cuadro
	ld hl,(09105h)		;852f   ; donde van los colores en el cuadro
	jp color_igual		;8532   ; todo de un color
pinta_lo_recortado_3:
	pop af			;8535   ; saca A y banderas, que se guardo antes de llegar aqui
	ld de,(09105h)		;8536   ; donde van los colores en el cuadro
	ld hl,(09103h)		;853a   ; los colores que tocan
	jr copia_colores_con_huecos		;853d   ; los que valen 1, no
copia_trozo:		; Linea a linea, saltando dentro de una tira de LDI
	exx			;853f   ; cambia al otro juego de registros: 0 vueltas
	ld c,a			;8540
	ld b,000h		;8541   ; 0 vueltas
	ld hl,l863ah		;8543   ; el final de la tira de LDI
	sbc hl,bc		;8546   ; el final de la tira de LDI - BC
	ld (08552h),hl		;8548   ; guarda a donde se entra en la tira de LDI
	exx			;854b   ; vuelve a los de antes
copia_trozo_1:
	srl c		;854c   ; C: entre 2
copia_con_ldi:		; Linea a linea
	push bc			;854e   ; guarda BC mientras llama a la BIOS
	push hl			;854f   ; guarda HL mientras llama a la BIOS
	push de			;8550   ; guarda DE, que saldra en HL
	call 00000h		;8551   ; BIOS CHKRAM - Tests RAM and sets RAM slot for the system  [alias: STARTUP, RESET, BOOT]
	pop hl			;8554   ; HL, con lo que habia en DE
	ld de,00020h		;8555   ; 32: una fila del mapa mas abajo
	add hl,de			;8558   ; HL + 32: una fila del mapa mas abajo
	ex de,hl			;8559   ; HL pasa a DE, y al reves
	pop hl			;855a   ; HL otra vez, como en 0x854F
	pop bc			;855b   ; BC otra vez, como en 0x854E
	ld a,l			;855c
	add a,c			;855d
	ld l,a			;855e
	jr nc,copia_con_ldi_1		;855f   ; no: adelante, a 0x8562
	inc h			;8561
copia_con_ldi_1:
	djnz copia_con_ldi		;8562   ; repite desde 0x854E, 256 vueltas
	ret			;8564   ; fin de copia_con_ldi
copia_colores_con_huecos:		; Los que valen 1, no
	srl a		;8565   ; A: entre 2
	srl c		;8567   ; C: entre 2
copia_colores_con_huecos_1:
	push af			;8569   ; guarda A y banderas: el bucle lo gasta
	push bc			;856a   ; guarda BC: el bucle lo gasta
	push hl			;856b   ; guarda HL: el bucle lo gasta
	push de			;856c   ; guarda DE, que saldra en HL
	ld b,a			;856d
copia_colores_con_huecos_2:
	ld a,(hl)			;856e   ; lee el byte que toca
	cp 001h		;856f   ; los colores que tocan: 1?
	jr z,copia_colores_con_huecos_3		;8571   ; si: adelante, a 0x8575
	ld a,(hl)			;8573   ; lee el byte que toca
	ld (de),a			;8574   ; lo guarda donde apunta DE
copia_colores_con_huecos_3:
	inc hl			;8575   ; HL al byte siguiente, para la proxima
	inc de			;8576   ; DE al byte siguiente, para la proxima
	djnz copia_colores_con_huecos_2		;8577   ; repite desde 0x856E, B vueltas
	pop hl			;8579   ; HL, con lo que habia en DE
	ld de,00020h		;857a   ; 32: una fila del mapa mas abajo
	add hl,de			;857d   ; HL + 32: una fila del mapa mas abajo
	ex de,hl			;857e   ; HL pasa a DE, y al reves
	pop hl			;857f   ; HL otra vez, como en 0x856B
	pop bc			;8580   ; BC otra vez, como en 0x856A
	ld a,l			;8581
	add a,c			;8582
	ld l,a			;8583
	jr nc,copia_colores_con_huecos_4		;8584   ; no: adelante, a 0x8587
	inc h			;8586
copia_colores_con_huecos_4:
	pop af			;8587   ; A y banderas otra vez, como en 0x8569
	djnz copia_colores_con_huecos_1		;8588   ; repite desde 0x8569, B vueltas
	ret			;858a   ; fin de copia_colores_con_huecos
color_igual:		; Todo de un color
	ld c,b			;858b
	srl a		;858c   ; A: entre 2
	ld b,a			;858e
color_igual_1:
	push bc			;858f   ; guarda BC: el bucle lo gasta
	push hl			;8590   ; guarda HL: el bucle lo gasta
	ld a,(09112h)		;8591   ; el color, o donde estan
color_igual_2:
	ld (hl),a			;8594   ; lo guarda donde apunta HL
	inc hl			;8595   ; HL al byte siguiente, para la proxima
	djnz color_igual_2		;8596   ; repite desde 0x8594, B vueltas
	pop hl			;8598   ; HL otra vez, como en 0x8590
	ld c,020h		;8599
	add hl,bc			;859b   ; HL + BC
	pop bc			;859c   ; BC otra vez, como en 0x858F
	dec c			;859d
	jr nz,color_igual_1		;859e   ; no: atras, a 0x858F: el color, o donde estan
	ret			;85a0   ; fin de color_igual
colorea_por_donde_pasa:		; El papel de cada caracter
	ld c,b			;85a1
	ld b,a			;85a2
	ld a,(09112h)		;85a3   ; el color, o donde estan
	or a			;85a6   ; el color, o donde estan: es cero?
	ret z			;85a7   ; sale de colorea_por_donde_pasa si es cero: el color, o donde estan
	srl b		;85a8   ; B: entre 2
	jr c,colorea_por_donde_pasa_1		;85aa   ; si: adelante, a 0x85B2: linea donde se pinta
	ld a,(0910fh)		;85ac   ; si cae en media columna
	or a			;85af   ; si cae en media columna: es cero?
	jr z,colorea_por_donde_pasa_2		;85b0   ; si: adelante, a 0x85B3: linea donde se pinta
colorea_por_donde_pasa_1:
	inc b			;85b2
colorea_por_donde_pasa_2:
	ld a,(090edh)		;85b3   ; linea donde se pinta
	and 007h		;85b6   ; linea donde se pinta: solo los bits de 7
	add a,c			;85b8   ; linea donde se pinta + C
	ld c,a			;85b9
	and 007h		;85ba   ; A: solo los bits de 7
	jr z,colorea_por_donde_pasa_3		;85bc   ; si: adelante, a 0x85C0
	ld a,001h		;85be
colorea_por_donde_pasa_3:
	srl c		;85c0   ; C: entre 2
	srl c		;85c2   ; C: entre 2
	srl c		;85c4   ; C: entre 2
	add a,c			;85c6
	ld c,a			;85c7
	ld de,(09112h)		;85c8   ; el color, o donde estan
	ld d,e			;85cc   ; el color, o donde estan, byte bajo, a D
	ld a,(0910dh)		;85cd   ; si va sin mascara
	or a			;85d0   ; si va sin mascara: es cero?
	jr z,colorea_por_donde_pasa_4		;85d1   ; si: adelante, a 0x85D5
	set 0,d		;85d3   ; pone el bit 0 del color, o donde estan, byte bajo
colorea_por_donde_pasa_4:
	res 0,e		;85d5   ; quita el bit 0 de E
colorea_por_donde_pasa_5:
	push bc			;85d7   ; guarda BC: el bucle lo gasta
	push hl			;85d8   ; guarda HL: el bucle lo gasta
colorea_por_donde_pasa_6:
	bit 0,d		;85d9   ; bit 0 del color, o donde estan, byte bajo?
	jr z,colorea_por_donde_pasa_7		;85db   ; no: adelante, a 0x85E2
	ld a,(hl)			;85dd   ; lee el byte que toca
	and 00fh		;85de   ; donde van los colores en el cuadro: solo los bits de 0x0F
	jr nz,colorea_por_donde_pasa_8		;85e0   ; no: adelante, a 0x85E7
colorea_por_donde_pasa_7:
	ld a,(hl)			;85e2   ; lee el byte que toca
	and 00fh		;85e3   ; donde van los colores en el cuadro: solo los bits de 0x0F
	or e			;85e5   ; donde van los colores en el cuadro, junto con E
	ld (hl),a			;85e6   ; lo guarda donde apunta HL
colorea_por_donde_pasa_8:
	inc hl			;85e7   ; HL al byte siguiente, para la proxima
	djnz colorea_por_donde_pasa_6		;85e8   ; repite desde 0x85D9, B vueltas
	pop hl			;85ea   ; HL otra vez, como en 0x85D8
	ld c,020h		;85eb
	add hl,bc			;85ed   ; HL + BC
	pop bc			;85ee   ; BC otra vez, como en 0x85D7
	dec c			;85ef
	jr nz,colorea_por_donde_pasa_5		;85f0   ; no: atras, a 0x85D7
	ret			;85f2   ; fin de colorea_por_donde_pasa
suelto_copia_y_baja:		; Copia ocho bytes y pasa a la fila siguiente; nadie la llama
	push de			;85f3   ; guarda DE mientras llama a copia_ocho
	call copia_ocho		;85f4   ; ocho bytes
	pop de			;85f7   ; DE otra vez, como en 0x85F3
	inc d			;85f8
	ret			;85f9   ; fin de suelto_copia_y_baja
copia_ocho:		; Ocho bytes
	ldi		;85fa   ; copia un byte
	ldi		;85fc   ; copia un byte
	ldi		;85fe   ; copia un byte
	ldi		;8600   ; copia un byte
	ldi		;8602   ; copia un byte
	ldi		;8604   ; copia un byte
	ldi		;8606   ; copia un byte
	ldi		;8608   ; copia un byte
	ldi		;860a   ; copia un byte
	ldi		;860c   ; copia un byte
	ldi		;860e   ; copia un byte
	ldi		;8610   ; copia un byte
	ldi		;8612   ; copia un byte
	ldi		;8614   ; copia un byte
	ldi		;8616   ; copia un byte
	ldi		;8618   ; copia un byte
	ldi		;861a   ; copia un byte
	ldi		;861c   ; copia un byte
	ldi		;861e   ; copia un byte
	ldi		;8620   ; copia un byte
	ldi		;8622   ; copia un byte
	ldi		;8624   ; copia un byte
	ldi		;8626   ; copia un byte
	ldi		;8628   ; copia un byte
copia_ocho_2:		; Ocho bytes
	ldi		;862a   ; copia un byte
	ldi		;862c   ; copia un byte
	ldi		;862e   ; copia un byte
	ldi		;8630   ; copia un byte
	ldi		;8632   ; copia un byte
	ldi		;8634   ; copia un byte
	ldi		;8636   ; copia un byte
	ldi		;8638   ; copia un byte
L_863A:
	ret			;863a   ; fin de copia_ocho_2
cuantas_filas_hay:		; El alto, entre ocho
	ld a,(07d8fh)		;863b   ; alto de la ventana, en puntos
	srl a		;863e   ; entre 8: alto de la ventana, en puntos
	srl a		;8640   ; entre 8: alto de la ventana, en puntos
	srl a		;8642   ; entre 8: alto de la ventana, en puntos
	ld (08648h),a		;8644   ; cada numero, con sus bits al reves
	ret			;8647   ; fin de cuantas_filas_hay

; ----------------------------------------------------------------------
; DATOS bits_del_reves: Cada numero, con sus bits al reves; los dos nibbles
;   por separado
;   0x8648..0x86c9  (129 bytes)
DATA_bits_del_reves:
	defb 000h,010h,018h,014h,01ch,012h,01ah,016h,01eh,011h,019h,015h,01dh,013h,01bh,017h	; 8648  ................
	defb 01fh,090h,098h,094h,09ch,092h,09ah,096h,09eh,091h,099h,095h,09dh,093h,09bh,097h	; 8658  ................
	defb 09fh,050h,058h,054h,05ch,052h,05ah,056h,05eh,051h,059h,055h,05dh,053h,05bh,057h	; 8668  .PXT\RZV^QYU]S[W
	defb 05fh,0d0h,0d8h,0d4h,0dch,0d2h,0dah,0d6h,0deh,0d1h,0d9h,0d5h,0ddh,0d3h,0dbh,0d7h	; 8678  _...............
	defb 0dfh,030h,038h,034h,03ch,032h,03ah,036h,03eh,031h,039h,035h,03dh,033h,03bh,037h	; 8688  .084<2:6>195=3;7
	defb 03fh,0b0h,0b8h,0b4h,0bch,0b2h,0bah,0b6h,0beh,0b1h,0b9h,0b5h,0bdh,0b3h,0bbh,0b7h	; 8698  ?...............
	defb 0bfh,070h,078h,074h,07ch,072h,07ah,076h,07eh,071h,079h,075h,07dh,073h,07bh,077h	; 86a8  .pxt|rzv~qyu}s{w
	defb 07fh,0f0h,0f8h,0f4h,0fch,0f2h,0fah,0f6h,0feh,0f1h,0f9h,0f5h,0fdh,0f3h,0fbh,0f7h	; 86b8  ................
	defb 0ffh	; 86c8

; ----------------------------------------------------------------------
; DATOS nibble_a_puntos: Cada byte de mascara y tinta, pasado a lo que se
;   pinta
;   0x86c9..0x8749  (128 bytes)
DATA_nibble_a_puntos:
	defb 000h,008h,004h,00ch,002h,00ah,006h,00eh,001h,009h,005h,00dh,003h,00bh,007h,00fh	; 86c9  ................
	defb 080h,088h,084h,08ch,082h,08ah,086h,08eh,081h,089h,085h,08dh,083h,08bh,087h,08fh	; 86d9  ................
	defb 040h,048h,044h,04ch,042h,04ah,046h,04eh,041h,049h,045h,04dh,043h,04bh,047h,04fh	; 86e9  @HDLBJFNAIEMCKGO
	defb 0c0h,0c8h,0c4h,0cch,0c2h,0cah,0c6h,0ceh,0c1h,0c9h,0c5h,0cdh,0c3h,0cbh,0c7h,0cfh	; 86f9  ................
	defb 020h,028h,024h,02ch,022h,02ah,026h,02eh,021h,029h,025h,02dh,023h,02bh,027h,02fh	; 8709   ($,"*&.!)%-#+'/
	defb 0a0h,0a8h,0a4h,0ach,0a2h,0aah,0a6h,0aeh,0a1h,0a9h,0a5h,0adh,0a3h,0abh,0a7h,0afh	; 8719  ................
	defb 060h,068h,064h,06ch,062h,06ah,066h,06eh,061h,069h,065h,06dh,063h,06bh,067h,06fh	; 8729  `hdlbjfnaiemckgo
	defb 0e0h,0e8h,0e4h,0ech,0e2h,0eah,0e6h,0eeh,0e1h,0e9h,0e5h,0edh,0e3h,0ebh,0e7h,0efh	; 8739  ................

; ----------------------------------------------------------------------
; DATOS h_timi_la_direccion: H.TIMI, la direccion
;   0x8749..0x874b  (2 bytes)
DATA_h_timi_la_direccion:
	defb 000h,000h	; 8749

; ======================================================================
; CODIGO 0x874b..0x87ed  (162 bytes)
; ======================================================================


la_interrupcion:		; Guarda todo y llama a la rutina 0x0038 de la BIOS
	di			;874b   ; sin interrupciones: va a usar la pila o el VDP
interrupcion:		; Guarda todo y llama a la rutina 0x0038 de la BIOS
	push ix		;874c   ; guarda IX mientras llama a llama_bios
	push iy		;874e   ; guarda IY mientras llama a llama_bios
	push hl			;8750   ; guarda HL mientras llama a llama_bios
	push bc			;8751   ; guarda BC mientras llama a llama_bios
	push de			;8752   ; guarda DE mientras llama a llama_bios
	push af			;8753   ; guarda A y banderas mientras llama a llama_bios
	exx			;8754   ; cambia al otro juego de registros
	push hl			;8755   ; guarda HL mientras llama a llama_bios
	push bc			;8756   ; guarda BC mientras llama a llama_bios
	push de			;8757   ; guarda DE mientras llama a llama_bios
	ex af,af'			;8758   ; guarda A en el otro juego: la rutina IX de la BIOS
	push af			;8759   ; guarda A y banderas mientras llama a llama_bios
	ld ix,00038h		;875a
	call llama_bios		;875e   ; la rutina IX de la BIOS
	pop af			;8761   ; A y banderas otra vez, como en 0x8759
	ex af,af'			;8762   ; recupera el A guardado
	pop de			;8763   ; DE otra vez, como en 0x8757
	pop bc			;8764   ; BC otra vez, como en 0x8756
	pop hl			;8765   ; HL otra vez, como en 0x8755
	exx			;8766   ; vuelve a los de antes
	pop af			;8767   ; A y banderas otra vez, como en 0x8753
	pop de			;8768   ; DE otra vez, como en 0x8752
	pop bc			;8769   ; BC otra vez, como en 0x8751
	pop hl			;876a   ; HL otra vez, como en 0x8750
	pop iy		;876b   ; IY otra vez, como en 0x874E
	pop ix		;876d   ; IX otra vez, como en 0x874C
	ret			;876f   ; fin de interrupcion
suelto_quita_gancho:		; Devolveria el gancho a la BIOS; nadie la llama
	di			;8770   ; sin interrupciones mientras: H.TIMI: el gancho de la interrupcion
	ld hl,089fah		;8771
	ld de,0fd9fh		;8774   ; H.TIMI: el gancho de la interrupcion
	ld bc,00005h		;8777   ; 5 bytes
	ldir		;877a   ; copia BC bytes de HL a DE en: H.TIMI: el gancho de la interrupcion
	ret			;877c   ; fin de suelto_quita_gancho
cada_cuadro:		; Cuenta el cuadro y lleva la musica
	ld a,(090cdh)		;877d   ; cuadros que han pasado
	inc a			;8780   ; cuadros que han pasado + 1
	ld (090cdh),a		;8781   ; guarda cuadros que han pasado
	call toca		;8784   ; un cuadro de musica
	jp cuenta_cuadros		;8787   ; en cada interrupcion
lee_mando:		; Teclas y palancas, a la vez
	ld hl,07670h		;878a   ; fila, tecla y mando, de tres en tres
	ld e,000h		;878d
	call lee_teclas		;878f   ; C, las teclas de la lista HL
	push bc			;8792   ; guarda BC mientras llama a lee_palancas
	call lee_palancas		;8793   ; las dos palancas y el cursor
	pop bc			;8796   ; BC otra vez: las teclas de ahora
	or c			;8797   ; la palanca, junto con C
	ld (090bdh),a		;8798   ; guarda las teclas de ahora
	ret			;879b   ; fin de lee_mando
lee_teclas:		; C, las teclas de la lista HL
	ld c,000h		;879c
	ld b,(hl)			;879e
lee_teclas_1:
	push de			;879f   ; guarda DE mientras llama a fila_del_teclado
	inc hl			;87a0   ; HL al byte siguiente, que es el que toca
	ld e,(hl)			;87a1   ; bit de la tecla para fila_del_teclado
	inc hl			;87a2   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;87a3   ; lee el byte que toca
	inc hl			;87a4   ; HL al byte siguiente, para la proxima
	push bc			;87a5   ; guarda BC mientras llama a fila_del_teclado
	push hl			;87a6   ; guarda HL mientras llama a fila_del_teclado
	call fila_del_teclado		;87a7   ; A, las teclas de esa fila que se miran
	pop hl			;87aa   ; HL otra vez, como en 0x87A6
	pop bc			;87ab   ; BC otra vez, como en 0x87A5
	pop de			;87ac   ; DE otra vez, como en 0x879F
	jr z,lee_teclas_3		;87ad   ; si: adelante, a 0x87B6
	ld a,(hl)			;87af   ; lee el byte que toca
	bit 7,e		;87b0   ; bit 7 de E?
	jr nz,lee_teclas_2		;87b2   ; si: adelante, a 0x87B5
	or c			;87b4
lee_teclas_2:
	ld c,a			;87b5
lee_teclas_3:
	djnz lee_teclas_1		;87b6   ; repite desde 0x879F, B vueltas
	ld a,c			;87b8
	ret			;87b9   ; fin de lee_teclas
lee_palancas:		; Las dos palancas y el cursor
	ld b,003h		;87ba   ; 3 vueltas
	ld c,000h		;87bc
lee_palancas_1:
	ld a,b			;87be   ; 3 vueltas, a A
	dec a			;87bf   ; 3 vueltas - 1
	push bc			;87c0   ; guarda BC mientras llama a llama_bios
	ld ix,000d5h		;87c1   ; GTSTCK: la palanca
	call llama_bios		;87c5   ; la rutina IX de la BIOS
	pop bc			;87c8   ; BC otra vez: los bits de una direccion de la palanca
	or a			;87c9   ; sin acarreo
	call nz,suma_direccion		;87ca   ; los bits de una direccion de la palanca
	ld a,b			;87cd
	dec a			;87ce
	push bc			;87cf   ; guarda BC mientras llama a llama_bios
	ld ix,000d8h		;87d0   ; GTTRIG: el disparo
	call llama_bios		;87d4   ; la rutina IX de la BIOS
	pop bc			;87d7   ; BC otra vez, como en 0x87CF
	or a			;87d8   ; A es cero?
	jr z,lee_palancas_2		;87d9   ; si: adelante, a 0x87DD
	set 4,c		;87db   ; pone el bit 4 de C
lee_palancas_2:
	djnz lee_palancas_1		;87dd   ; repite desde 0x87BE, 3 vueltas: la rutina IX de la BIOS
	ld a,c			;87df
	ret			;87e0   ; fin de lee_palancas
suma_direccion:		; Los bits de una direccion de la palanca
	ld hl,l87ech		;87e1
	add a,l			;87e4
	ld l,a			;87e5
	jr nc,suma_direccion_1		;87e6   ; no: adelante, a 0x87E9
	inc h			;87e8
suma_direccion_1:
	ld a,(hl)			;87e9   ; lee el byte que toca
	or c			;87ea
	ld c,a			;87eb
L_87EC:
	ret			;87ec   ; fin de suma_direccion

; ----------------------------------------------------------------------
; DATOS direcciones: Los bits de cada direccion de la palanca
;   0x87ed..0x87f5  (8 bytes)
DATA_direcciones:
	defb 001h,009h,008h,00ah,002h,006h,004h,005h	; 87ed  ........

; ======================================================================
; CODIGO 0x87f5..0x89dd  (488 bytes)
; ======================================================================


fila_del_teclado:		; A, las teclas de esa fila que se miran
	ld ix,00141h		;87f5   ; SNSMAT: una fila del teclado
	call llama_bios		;87f9   ; la rutina IX de la BIOS
	xor 0ffh		;87fc   ; A, con los bits de 0xFF del reves
	and e			;87fe
	ret			;87ff   ; fin de fila_del_teclado
calla_el_psg:		; Los catorce registros, a cero
	ld b,00eh		;8800   ; 14 vueltas
	ld c,000h		;8802   ; valor: 0
calla_el_psg_1:
	ld a,b			;8804   ; 14 vueltas, a A
	dec a			;8805   ; 14 vueltas - 1
	call al_chip		;8806   ; el registro A del PSG, con C
	djnz calla_el_psg_1		;8809   ; repite desde 0x8804, 14 vueltas: el registro A del PSG, con C
	ld c,03fh		;880b   ; valor: 0x3F
	ld a,007h		;880d   ; registro del PSG: 7
	jr al_chip		;880f   ; el registro A del PSG, con C
al_chip:		; El registro A del PSG, con C
	out (0a0h),a		;8811   ; elige el registro del PSG
	push af			;8813   ; guarda A y banderas: hace falta para otra cosa (su valor)
	ld a,c			;8814   ; valor: 0x3F, a A
	out (0a1h),a		;8815   ; su valor
	pop af			;8817   ; A y banderas otra vez, como en 0x8813
	ret			;8818   ; fin de al_chip
llama_bios:		; La rutina IX de la BIOS
	ex af,af'			;8819   ; guarda A en el otro juego
	push af			;881a   ; guarda A y banderas mientras llama a la BIOS
	ex af,af'			;881b   ; recupera el A guardado: EXPTBL: la ranura de la BIOS
	push iy		;881c   ; guarda IY mientras llama a la BIOS
	ld iy,(0fcc0h)		;881e   ; EXPTBL: la ranura de la BIOS
	call 0001ch		;8822   ; BIOS CALSLT - Executes inter-slot call | CALSLT: llama a otra ranura
	pop iy		;8825   ; IY otra vez, como en 0x881C
	ex af,af'			;8827   ; guarda A en el otro juego
	pop af			;8828   ; A y banderas otra vez, como en 0x881A
	ex af,af'			;8829   ; recupera el A guardado
	ret			;882a   ; fin de llama_bios
a_vram:		; A en la direccion HL de la VRAM
	di			;882b   ; sin interrupciones mientras: al VDP
	push af			;882c   ; guarda A y banderas: hace falta para otra cosa (al VDP)
	ld a,l			;882d
	out (099h),a		;882e   ; al VDP
	ld a,h			;8830
	and 03fh		;8831   ; solo 14 bits de direccion
	or 040h		;8833   ; bit 6: es para escribir
	out (099h),a		;8835   ; al VDP
	ex (sp),hl			;8837   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;8838   ; tiempo muerto: el VDP no va mas deprisa
	pop af			;8839   ; A y banderas otra vez: a la VRAM
	out (098h),a		;883a   ; a la VRAM
	ei			;883c   ; vuelven las interrupciones, y con ellas la musica
	ret			;883d   ; fin de a_vram
de_vram:		; A, lo que hay en la direccion HL
	di			;883e   ; sin interrupciones mientras: al VDP
	ld a,l			;883f
	out (099h),a		;8840   ; al VDP
	ld a,h			;8842
	and 03fh		;8843   ; solo 14 bits de direccion
	out (099h),a		;8845   ; al VDP
	ex (sp),hl			;8847   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;8848   ; tiempo muerto: el VDP no va mas deprisa
	in a,(098h)		;8849   ; a la VRAM
	ei			;884b   ; vuelven las interrupciones, y con ellas la musica
	ret			;884c   ; fin de de_vram
suelto_sin_interrupciones:		; Un DI antes de la copia; nadie entra por aqui
	di			;884d   ; sin interrupciones mientras: al VDP
a_la_vram:		; BC bytes de HL a la direccion DE
	ld a,e			;884e   ; la direccion de la VRAM, byte bajo
	out (099h),a		;884f   ; al VDP
	ld a,d			;8851   ; la direccion de la VRAM, byte alto
	and 03fh		;8852   ; solo 14 bits de direccion
	or 040h		;8854   ; bit 6: es para escribir
	out (099h),a		;8856   ; al VDP
	ex (sp),hl			;8858   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;8859   ; tiempo muerto: el VDP no va mas deprisa
copia_vram_byte:		; Copia un byte
	ld a,(hl)			;885a   ; lee el byte que toca: a la VRAM
	out (098h),a		;885b   ; a la VRAM
	inc hl			;885d   ; HL al byte siguiente, para la proxima
	dec bc			;885e   ; BC, al byte de antes
	ld a,c			;885f
	or b			;8860
	jr nz,copia_vram_byte		;8861   ; no: copia un byte
	ei			;8863   ; vuelven las interrupciones, y con ellas la musica
	ret			;8864   ; fin de copia_vram_byte
copia_a_vram:		; BC bytes de HL a la VRAM
	di			;8865   ; sin interrupciones mientras: H.TIMI: el gancho de la interrupcion
	ld hl,0fd9fh		;8866   ; H.TIMI: el gancho de la interrupcion
	ld de,089fah		;8869
	ld bc,00005h		;886c   ; 5 bytes
	ldir		;886f   ; copia H.TIMI: el gancho de la interrupcion
	ld a,0c3h		;8871   ; 0xC3, para H.TIMI: el gancho de la interrupcion
	ld hl,0877dh		;8873   ; la rutina: cuenta el cuadro y lleva la musica
	ld (0fd9fh),a		;8876   ; guarda H.TIMI: el gancho de la interrupcion
	ld (0fda0h),hl		;8879   ; guarda H.TIMI, la direccion
	ld hl,(00039h)		;887c
	ld (08749h),hl		;887f   ; guarda H.TIMI, la direccion
	ld hl,0874bh		;8882   ; la rutina: guarda todo y llama a la rutina 0x0038 de la BIOS
	ld (00038h),a		;8885
	ld (00039h),hl		;8888
	ei			;888b   ; vuelven las interrupciones, y con ellas la musica
	ret			;888c   ; fin de copia_a_vram
bordes_negros:		; El color del borde
	ld a,000h		;888d   ; 0, para BDRCLR: el color del borde
	ld (0f3ebh),a		;888f   ; guarda BDRCLR: el color del borde
	ld ix,00062h		;8892   ; CHGCLR: cambia los colores
	call llama_bios		;8896   ; la rutina IX de la BIOS
	ret			;8899   ; fin de bordes_negros
pon_pantalla:		; SCREEN 2, sprites de 16 y la VRAM a cero
	ld a,(0f3e0h)		;889a   ; RG1SAV: el registro 1 del VDP
	or 002h		;889d   ; RG1SAV: el registro 1 del VDP, con los bits de 2 puestos
	ld (0f3e0h),a		;889f   ; guarda RG1SAV: el registro 1 del VDP
	ld a,002h		;88a2
	ld ix,0005fh		;88a4   ; CHGMOD: cambia de pantalla
	call llama_bios		;88a8   ; la rutina IX de la BIOS
	ld hl,00000h		;88ab
	ld bc,01800h		;88ae
	ld a,000h		;88b1
	ld ix,00056h		;88b3   ; FILVRM: llena un trozo de VRAM
	call llama_bios		;88b7   ; la rutina IX de la BIOS
	ld hl,02000h		;88ba
	ld bc,01800h		;88bd
	ld a,0e0h		;88c0
	ld ix,00056h		;88c2   ; FILVRM: llena un trozo de VRAM
	jp llama_bios		;88c6   ; la rutina IX de la BIOS
prepara_todo:		; Variables, pantalla y gancho
	ld hl,09772h		;88c9   ; el final de las variables
	ld de,090bdh		;88cc   ; las teclas de ahora
	call borra_de_a		;88cf   ; de DE a HL, a cero
	jp pantalla_y_gancho		;88d2   ; SCREEN 2 y la interrupcion
pantalla_y_gancho:		; SCREEN 2 y la interrupcion
	call bordes_negros		;88d5   ; el color del borde
	call pon_pantalla		;88d8   ; SCREEN 2, sprites de 16 y la VRAM a cero
	jp copia_a_vram		;88db   ; BC bytes de HL a la VRAM
borra_de_a:		; De DE a HL, a cero
	or a			;88de   ; sin acarreo, para restar bien
	sbc hl,de		;88df   ; HL - DE
	ld c,l			;88e1
	ld b,h			;88e2
	dec bc			;88e3   ; BC, al byte de antes
	push de			;88e4   ; DE pasa a HL
	pop hl			;88e5   ; y ya esta en HL
	ld (hl),000h		;88e6
	inc de			;88e8   ; DE al byte siguiente, para la proxima
	ldir		;88e9   ; copia BC bytes de HL a DE
	ret			;88eb   ; fin de borra_de_a
suelto_letra_a_vram:		; Ocho lineas de una letra a la VRAM; nadie la llama
	di			;88ec   ; sin interrupciones mientras: al VDP
	ld a,e			;88ed   ; la direccion de la VRAM, byte bajo
	out (099h),a		;88ee   ; al VDP
	ld a,d			;88f0   ; la direccion de la VRAM, byte alto
	and 03fh		;88f1   ; solo 14 bits de direccion
	or 040h		;88f3   ; bit 6: es para escribir
	out (099h),a		;88f5   ; al VDP
	ex (sp),hl			;88f7   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;88f8   ; tiempo muerto: el VDP no va mas deprisa
	ld b,008h		;88f9   ; 8 vueltas
suelto_letra_a_vram_1:
	ld a,(hl)			;88fb   ; lee el byte que toca: a la VRAM
	out (098h),a		;88fc   ; a la VRAM
	inc hl			;88fe   ; HL al byte siguiente, para la proxima
	djnz suelto_letra_a_vram_1		;88ff   ; repite desde 0x88FB, 8 vueltas: a la VRAM
	ei			;8901   ; vuelven las interrupciones, y con ellas la musica
	ret			;8902   ; fin de suelto_letra_a_vram
suelto_letra_en_el_cuadro:		; Ocho lineas; nadie la llama
	ld b,008h		;8903   ; 8 vueltas
suelto_letra_en_el_cuadro_1:
	ld a,(hl)			;8905   ; lee el byte que toca
	ld (de),a			;8906   ; lo guarda donde apunta DE
	inc hl			;8907   ; HL al byte siguiente, para la proxima
	ld a,020h		;8908
	add a,e			;890a
	ld e,a			;890b
	djnz suelto_letra_en_el_cuadro_1		;890c   ; repite desde 0x8905, 8 vueltas
	ret			;890e   ; fin de suelto_letra_en_el_cuadro
suelto_llena_rectangulo:		; De medias columnas; nadie la llama
	push bc			;890f   ; guarda BC mientras llama a suelto_media_columna_izquierda y suelto_media_columna_derecha
	ld e,a			;8910
suelto_llena_rectangulo_1:
	push bc			;8911   ; guarda BC mientras llama a suelto_media_columna_izquierda y suelto_media_columna_derecha
	push hl			;8912   ; guarda HL mientras llama a suelto_media_columna_izquierda y suelto_media_columna_derecha
	ld a,(0910fh)		;8913   ; si cae en media columna
	or a			;8916   ; si cae en media columna: es cero?
	jr nz,suelto_llena_rectangulo_2		;8917   ; no: adelante, a 0x891E: la mitad derecha
	call suelto_media_columna_izquierda		;8919   ; la mitad izquierda
	jr suelto_llena_rectangulo_3		;891c   ; adelante, a 0x8921: HL, la linea siguiente de la pantalla
suelto_llena_rectangulo_2:
	call suelto_media_columna_derecha		;891e   ; la mitad derecha
suelto_llena_rectangulo_3:
	pop hl			;8921   ; HL otra vez: HL, la linea siguiente de la pantalla
	call linea_de_abajo		;8922   ; HL, la linea siguiente de la pantalla
	pop bc			;8925   ; BC otra vez, como en 0x8911
	dec c			;8926
	jr nz,suelto_llena_rectangulo_1		;8927   ; no: atras, a 0x8911: si cae en media columna
	pop bc			;8929   ; BC otra vez, como en 0x890F
	ret			;892a   ; fin de suelto_llena_rectangulo
suelto_media_columna_izquierda:		; La mitad izquierda; nadie la llama
	call de_vram		;892b   ; A, lo que hay en la direccion HL
	and 00fh		;892e   ; lo que hay en la VRAM: solo los bits de 0x0F
	ld c,a			;8930   ; lo que hay en la VRAM, a C
	ld a,e			;8931   ; el byte para a_vram
	and 0f0h		;8932   ; el byte: solo los bits de 0xF0
	or c			;8934   ; el byte, junto con lo que hay en la VRAM
	call a_vram		;8935   ; A en la direccion HL de la VRAM
	djnz suelto_media_columna_derecha		;8938   ; la otra media celda
	ret			;893a   ; fin de suelto_media_columna_izquierda
suelto_media_columna_derecha:		; La mitad derecha; nadie la llama
	call de_vram		;893b   ; A, lo que hay en la direccion HL
	and 0f0h		;893e   ; lo que hay en la VRAM: solo los bits de 0xF0
	ld c,a			;8940   ; lo que hay en la VRAM, a C
	ld a,e			;8941   ; el byte para a_vram
	and 00fh		;8942   ; el byte: solo los bits de 0x0F
	or c			;8944   ; el byte, junto con lo que hay en la VRAM
	call a_vram		;8945   ; A en la direccion HL de la VRAM
	ld a,l			;8948
	add a,008h		;8949   ; A + 8
	ld l,a			;894b
	djnz suelto_media_columna_izquierda		;894c   ; repite desde 0x892B, B vueltas: A, lo que hay en la direccion HL
	ret			;894e   ; fin de suelto_media_columna_derecha
suelto_fila_siguiente:		; 32 mas; nadie la llama
	push bc			;894f   ; guarda BC: hace falta para otra cosa
	ld bc,00020h		;8950   ; 32: una fila del mapa mas abajo
	add hl,bc			;8953   ; HL + 32: una fila del mapa mas abajo
	pop bc			;8954   ; BC otra vez, como en 0x894F
	ret			;8955   ; fin de suelto_fila_siguiente
linea_de_abajo:		; HL, la linea siguiente de la pantalla
	inc l			;8956
	ld a,l			;8957
	and 007h		;8958   ; A: solo los bits de 7
	ret nz			;895a   ; sale de linea_de_abajo si no es cero
	dec l			;895b
	ld a,l			;895c
	and 0f8h		;895d   ; A: solo los bits de 0xF8
	ld l,a			;895f
	inc h			;8960
	ret			;8961   ; fin de linea_de_abajo
suelto_letra_o_espacio:		; Acarreo si es un espacio; nadie la llama
	cp 020h		;8962   ; 0x20?
	scf			;8964   ; acarreo: suelto_letra_o_espacio dice que no
	ret z			;8965   ; sale de suelto_letra_o_espacio si es cero
dibujo_de_letra:		; HL, el dibujo de la letra A
	ld h,000h		;8966   ; H a cero, para multiplicar solo L
	cp 041h		;8968   ; 0x41?
	jr nc,dibujo_de_letra_2		;896a   ; no: adelante, a 0x8977
	ld bc,07d5fh		;896c
	sub 030h		;896f   ; A - 0x30
dibujo_de_letra_1:
	ld l,a			;8971
	add hl,hl			;8972   ; HL x 2, y quedan 2
	add hl,hl			;8973   ; HL x 2, y quedan 1
	add hl,hl			;8974   ; HL x 2, y ya esta
	add hl,bc			;8975   ; HL + un byte
	ret			;8976   ; fin de dibujo_de_letra
dibujo_de_letra_2:
	sub 041h		;8977   ; A - 0x41
	ld bc,07dafh		;8979
	jr dibujo_de_letra_1		;897c   ; atras, a 0x8971
suelto_pinta_en_pantalla:		; Un dibujo de medias columnas; nadie la llama
	ld (08986h),a		;897e   ; lo escribe dentro de la instruccion de 0x8985
suelto_pinta_en_pantalla_1:
	push bc			;8981   ; guarda BC mientras llama a suelto_media_celda_1 y suelto_media_celda_2
	push hl			;8982   ; guarda HL mientras llama a suelto_media_celda_1 y suelto_media_celda_2
	push de			;8983   ; guarda DE, que saldra en HL
	ex de,hl			;8984   ; HL pasa a DE, y al reves
	ld b,000h		;8985   ; el numero se escribe aqui desde 0x897E
	ld a,(0910fh)		;8987   ; si cae en media columna
	or a			;898a   ; si cae en media columna: es cero?
	jr nz,suelto_pinta_en_pantalla_2		;898b   ; no: adelante, a 0x8992: Y la otra mitad
	call suelto_media_celda_1		;898d   ; del dibujo a la pantalla
	jr suelto_pinta_en_pantalla_3		;8990   ; adelante, a 0x8995: HL, la linea siguiente de la pantalla
suelto_pinta_en_pantalla_2:
	call suelto_media_celda_2		;8992   ; Y la otra mitad
suelto_pinta_en_pantalla_3:
	pop hl			;8995   ; HL, con lo que habia en DE
	call linea_de_abajo		;8996   ; HL, la linea siguiente de la pantalla
	ex de,hl			;8999   ; HL pasa a DE: HL, la linea siguiente de la pantalla
	pop hl			;899a   ; HL otra vez, como en 0x8982
	pop bc			;899b   ; BC otra vez, como en 0x8981
	ld a,c			;899c
	add a,l			;899d
	ld l,a			;899e
	jr nc,suelto_pinta_en_pantalla_4		;899f   ; no: adelante, a 0x89A2
	inc h			;89a1
suelto_pinta_en_pantalla_4:
	djnz suelto_pinta_en_pantalla_1		;89a2   ; repite desde 0x8981, B vueltas
	ret			;89a4   ; fin de suelto_pinta_en_pantalla
suelto_media_celda_1:		; Del dibujo a la pantalla; nadie la llama
	ld a,(de)			;89a5   ; lee el byte que toca
	and 0f0h		;89a6   ; A: solo los bits de 0xF0
	ld c,a			;89a8
	call de_vram		;89a9   ; A, lo que hay en la direccion HL
	and 00fh		;89ac   ; lo que hay en la VRAM: solo los bits de 0x0F
	or c			;89ae   ; lo que hay en la VRAM, junto con C
	call a_vram		;89af   ; A en la direccion HL de la VRAM
	inc de			;89b2   ; DE al byte siguiente, para la proxima
	djnz suelto_media_celda_2		;89b3   ; la otra media celda
	ret			;89b5   ; fin de suelto_media_celda_1
suelto_media_celda_2:		; Y la otra mitad; nadie la llama
	ld a,(de)			;89b6   ; lee el byte que toca
	rlca			;89b7   ; A: gira a la izquierda
	rlca			;89b8   ; A: gira a la izquierda
	rlca			;89b9   ; A: gira a la izquierda
	rlca			;89ba   ; A: gira a la izquierda
	and 00fh		;89bb   ; A: solo los bits de 0x0F
	ld c,a			;89bd
	call de_vram		;89be   ; A, lo que hay en la direccion HL
	and 0f0h		;89c1   ; lo que hay en la VRAM: solo los bits de 0xF0
	or c			;89c3   ; lo que hay en la VRAM, junto con C
	call a_vram		;89c4   ; A en la direccion HL de la VRAM
	inc de			;89c7   ; DE al byte siguiente, para la proxima
	ld a,l			;89c8
	add a,008h		;89c9   ; A + 8
	ld l,a			;89cb
	djnz suelto_media_celda_1		;89cc   ; repite desde 0x89A5, B vueltas: A, lo que hay en la direccion HL
	ret			;89ce   ; fin de suelto_media_celda_2
color_del_rayo:		; En el borde
	ld e,(ix+00eh)		;89cf   ; su segunda cuenta
	dec e			;89d2   ; su segunda cuenta - 1
	ld d,000h		;89d3   ; D a cero: solo cuenta E
	ld hl,089ddh		;89d5   ; los seis que van pasando
	add hl,de			;89d8   ; los seis que van pasando + DE
	ld a,(hl)			;89d9   ; lee los seis que van pasando
	ld b,001h		;89da
	ret			;89dc   ; fin de color_del_rayo

; ----------------------------------------------------------------------
; DATOS colores_del_rayo: Los seis que van pasando
;   0x89dd..0x89e3  (6 bytes)
DATA_colores_del_rayo:
	defb 001h,002h,00bh,014h,00bh,002h	; 89dd

; ======================================================================
; CODIGO 0x89e3..0x8a00  (29 bytes)
; ======================================================================


cuenta_cuadros:		; En cada interrupcion
	ld a,(0976ah)		;89e3   ; cuadros de este segundo
	inc a			;89e6   ; cuadros de este segundo + 1
	ld (0976ah),a		;89e7   ; guarda cuadros de este segundo
	cp 032h		;89ea   ; cuadros de este segundo: 0x32?
	ret nz			;89ec   ; sale de cuenta_cuadros si no es igual
	xor a			;89ed   ; A a cero, para cuadros de este segundo
	ld (0976ah),a		;89ee   ; guarda cuadros de este segundo
	ld a,(0976bh)		;89f1   ; segundos que faltan
	or a			;89f4   ; segundos que faltan: es cero?
	ret z			;89f5   ; sale de cuenta_cuadros si es cero: segundos que faltan
	dec a			;89f6   ; segundos que faltan - 1
	ld (0976bh),a		;89f7   ; guarda segundos que faltan
	rst 38h			;89fa
	rst 38h			;89fb
	rst 38h			;89fc
	rst 38h			;89fd
	rst 38h			;89fe
	ret			;89ff   ; fin de cuenta_cuadros

; ----------------------------------------------------------------------
; DATOS silencio: Fin de partitura
;   0x8a00..0x8a01  (1 bytes)
DATA_silencio:
	defb 080h	; 8a00

; ----------------------------------------------------------------------
; DATOS sonido_rayo: El rayo y el mago
;   0x8a01..0x8a2a  (41 bytes)
DATA_sonido_rayo:
	defb 086h,00fh,08ch,000h,088h,000h,000h,006h,000h,08ch,005h,000h,000h,006h,000h,08ch	; 8a01  ................
	defb 00ah,000h,000h,006h,000h,08ch,00fh,000h,000h,006h,000h,08ch,014h,000h,000h,006h	; 8a11  ................
	defb 000h,08ch,019h,000h,000h,006h,000h,08ah,080h	; 8a21  .........

; ----------------------------------------------------------------------
; DATOS musica_voz_1: La musica, canal A
;   0x8a2a..0x8b89  (351 bytes)
DATA_musica_voz_1:
	defb 000h,000h,020h,001h,086h,00dh,090h,001h,091h,08ch,098h,002h,08eh,001h,08fh,08ch	; 8a2a  .. .............
	defb 000h,0beh,006h,000h,000h,0eeh,006h,000h,000h,0beh,006h,000h,08eh,003h,08fh,08ch	; 8a3a  ................
	defb 000h,0beh,012h,000h,08eh,001h,08fh,08ch,000h,0eeh,006h,000h,001h,01ch,006h,000h	; 8a4a  ................
	defb 000h,0eeh,006h,000h,08eh,003h,08fh,08ch,000h,0eeh,012h,000h,000h,0d4h,00ch,000h	; 8a5a  ................
	defb 000h,0beh,006h,000h,000h,0b2h,006h,000h,000h,0beh,00ch,000h,000h,0d4h,01eh,000h	; 8a6a  ................
	defb 000h,08eh,006h,000h,000h,0a0h,012h,000h,000h,0a0h,006h,000h,000h,0beh,006h,000h	; 8a7a  ................
	defb 000h,0b2h,006h,000h,000h,0a0h,012h,000h,000h,0eeh,00ch,000h,000h,0d4h,006h,000h	; 8a8a  ................
	defb 000h,0beh,006h,000h,000h,0a8h,006h,000h,000h,096h,006h,000h,000h,0a8h,006h,000h	; 8a9a  ................
	defb 000h,096h,006h,000h,000h,08eh,006h,000h,098h,002h,000h,096h,006h,000h,000h,08eh	; 8aaa  ................
	defb 006h,000h,000h,07eh,006h,000h,09ah,09ah,09eh,059h,07bh,08eh,001h,091h,08ch,090h	; 8aba  ...~.....Y{.....
	defb 002h,097h,08ch,098h,002h,000h,078h,00ch,000h,000h,08eh,00ch,000h,000h,078h,00ch	; 8aca  ......x.......x.
	defb 000h,000h,05eh,018h,000h,000h,06ah,006h,000h,000h,078h,006h,000h,000h,06ah,012h	; 8ada  ..^...j...x...j.
	defb 000h,000h,050h,036h,000h,000h,048h,006h,000h,000h,050h,006h,000h,000h,05ah,006h	; 8aea  ..P6..H...P...Z.
	defb 000h,000h,050h,006h,000h,000h,05ah,006h,000h,000h,05eh,006h,000h,000h,05ah,006h	; 8afa  ..P...Z...^...Z.
	defb 000h,000h,05eh,006h,000h,000h,06ah,006h,000h,000h,05eh,006h,000h,000h,06ah,006h	; 8b0a  ..^...j...^...j.
	defb 000h,000h,078h,006h,000h,09ch,053h,08bh,000h,04ch,006h,000h,000h,050h,006h,000h	; 8b1a  ..x...S..L...P..
	defb 000h,05ah,006h,000h,000h,050h,006h,000h,000h,05ah,006h,000h,000h,064h,006h,000h	; 8b2a  .Z...P...Z...d..
	defb 000h,05ah,006h,000h,000h,064h,006h,000h,000h,06ah,006h,000h,000h,064h,006h,000h	; 8b3a  .Z...d...j...d..
	defb 000h,06ah,006h,000h,000h,07eh,006h,000h,09ah,000h,07eh,006h,000h,000h,08eh,006h	; 8b4a  .j...~....~.....
	defb 000h,000h,096h,006h,000h,000h,08eh,006h,000h,000h,096h,006h,000h,000h,0a8h,006h	; 8b5a  ................
	defb 000h,000h,096h,006h,000h,000h,0a8h,006h,000h,000h,0beh,006h,000h,000h,0a8h,006h	; 8b6a  ................
	defb 000h,000h,0beh,006h,000h,000h,0c8h,006h,000h,09eh,059h,07bh,092h,02eh,08ah	; 8b7a  ..........Y{...

; ----------------------------------------------------------------------
; DATOS musica_voz_2: La musica, canal C
;   0x8b89..0x8c47  (190 bytes)
DATA_musica_voz_2:
	defb 08eh,002h,08fh,08ch,086h,008h,082h,061h,08ch,086h,00ah,082h,061h,08ch,086h,00ch	; 8b89  .......a....a...
	defb 082h,061h,08ch,086h,00eh,082h,061h,08ch,090h,001h,091h,08ch,08eh,002h,08fh,08ch	; 8b99  .a....a.........
	defb 098h,002h,004h,070h,00ch,000h,005h,0ech,006h,000h,004h,070h,012h,000h,004h,070h	; 8ba9  ...p.......p...p
	defb 00ch,000h,003h,0f4h,00ch,000h,003h,0bch,00ch,000h,003h,054h,00ch,000h,004h,070h	; 8bb9  ...........T...p
	defb 006h,000h,003h,054h,012h,000h,002h,0cch,00ch,000h,002h,0f6h,00ch,000h,003h,054h	; 8bc9  ...T...........T
	defb 00ch,000h,003h,0bch,00ch,000h,004h,0fch,006h,000h,003h,0bch,012h,000h,003h,0bch	; 8bd9  ................
	defb 00ch,000h,003h,054h,00ch,000h,003h,024h,00ch,000h,098h,002h,098h,002h,002h,0f6h	; 8be9  ...T...$........
	defb 006h,000h,09ah,003h,0f4h,006h,000h,09ah,005h,0ech,00ch,000h,005h,048h,00ch,000h	; 8bf9  .............H..
	defb 004h,0b4h,00ch,000h,09ah,08eh,001h,091h,08ch,090h,001h,094h,08ch,098h,002h,004h	; 8c09  ................
	defb 070h,048h,000h,004h,0fch,048h,000h,005h,098h,024h,000h,004h,070h,024h,000h,09ch	; 8c19  pH...H...$..p$..
	defb 030h,08ch,004h,0b4h,048h,000h,09ah,004h,0b4h,012h,000h,003h,0f4h,006h,000h,005h	; 8c29  0...H...........
	defb 0ech,006h,000h,005h,048h,006h,000h,004h,0b4h,024h,000h,092h,0a1h,08bh	; 8c39  ....H....$....

; ----------------------------------------------------------------------
; DATOS musica_voz_3: La musica, canal B
;   0x8c47..0x8cab  (100 bytes)
DATA_musica_voz_3:
	defb 086h,009h,082h,06dh,08ch,086h,00bh,082h,06dh,08ch,086h,00dh,082h,06dh,08ch,086h	; 8c47  ...m....m....m..
	defb 00fh,082h,06dh,08ch,082h,06dh,08ch,092h,05bh,08ch,098h,004h,004h,070h,00ch,000h	; 8c57  ..m..m..[....p..
	defb 004h,070h,006h,000h,09ah,094h,08eh,001h,092h,08ch,088h,098h,002h,08ch,00fh,000h	; 8c67  .p..............
	defb 000h,006h,000h,08ch,000h,098h,002h,000h,000h,006h,000h,09ah,09ah,08ch,00fh,098h	; 8c77  ................
	defb 003h,000h,000h,00ch,000h,09ah,08ah,094h,0ffh,080h,080h,0feh,080h,002h,0feh,080h	; 8c87  ................
	defb 000h,000h,000h,001h,0ffh,001h,0ffh,001h,0ffh,001h,0ffh,001h,0ffh,001h,0ffh,001h	; 8c97  ................
	defb 0ffh,001h,0ffh,081h	; 8ca7

; ----------------------------------------------------------------------
; DATOS ordenes_de_musica: Las quince rutinas
;   0x8cab..0x8ccb  (32 bytes)
DATA_ordenes_de_musica:
	defb 0a0h,090h,017h,08fh,027h,08fh,07ah,090h,05dh,090h,083h,090h,073h,08fh,07eh,08fh	; 8cab  ....'.z.]...s.~.
	defb 091h,08fh,0a4h,08fh,0c6h,08fh,0ebh,08fh,022h,090h,02fh,090h,0b0h,08fh,0aah,090h	; 8cbb  ........"./.....

; ----------------------------------------------------------------------
; DATOS envolvente_vacia: 0x80: no hace nada
;   0x8ccb..0x8ccc  (1 bytes)
DATA_envolvente_vacia:
	defb 080h	; 8ccb

; ======================================================================
; CODIGO 0x8ccc..0x90bd  (1009 bytes)
; ======================================================================


pon_musica:		; HL, DE y BC, las tres partituras
	di			;8ccc   ; sin interrupciones mientras: el canal A de la musica
	push hl			;8ccd   ; guarda HL: el bucle lo gasta
	push de			;8cce   ; guarda DE: el bucle lo gasta
	push bc			;8ccf   ; guarda BC: el bucle lo gasta
	ld hl,09118h		;8cd0   ; el canal A de la musica
	ld (hl),000h		;8cd3   ; 0, en el canal A de la musica
	ld de,09119h		;8cd5   ; el canal A, desde el segundo byte
	ld bc,0004eh		;8cd8   ; 78 bytes
	ldir		;8cdb   ; copia el canal A de la musica en: el canal A, desde el segundo byte
	ld a,038h		;8cdd   ; en que canal: 0x38
	ld (09167h),a		;8cdf   ; guarda la mezcla del PSG
	pop bc			;8ce2   ; BC otra vez, como en 0x8CCF
	pop de			;8ce3   ; DE otra vez: la partitura HL en el canal A
	pop hl			;8ce4   ; HL otra vez: la partitura HL en el canal A
	xor a			;8ce5   ; A a cero, para la partitura HL en el canal A
	push af			;8ce6   ; guarda A y banderas mientras llama a pon_canal
	call pon_canal		;8ce7   ; la partitura HL en el canal A
	pop af			;8cea   ; A y banderas otra vez, como en 0x8CE6
	push bc			;8ceb   ; BC pasa a BC
	pop bc			;8cec   ; y ya esta en BC
	push de			;8ced   ; DE pasa a HL
	pop hl			;8cee   ; y ya esta en HL
	ld a,001h		;8cef   ; en que canal: 1
	push af			;8cf1   ; guarda A y banderas mientras llama a pon_canal
	call pon_canal		;8cf2   ; la partitura HL en el canal A
	pop af			;8cf5   ; A y banderas otra vez, como en 0x8CF1
	push bc			;8cf6   ; BC pasa a HL
	pop hl			;8cf7   ; y ya esta en HL
	ld a,002h		;8cf8   ; en que canal: 2
	push af			;8cfa   ; guarda A y banderas mientras llama a pon_canal
	call pon_canal		;8cfb   ; la partitura HL en el canal A
	pop af			;8cfe   ; A y banderas otra vez, como en 0x8CFA
	ei			;8cff   ; vuelven las interrupciones, y con ellas la musica
	ret			;8d00   ; fin de pon_musica
pon_efecto_libre:		; En el primer canal callado
	xor a			;8d01   ; A a cero, para Z si el canal A calla
	call esta_libre		;8d02   ; Z si el canal A calla
	jp z,pon_canal		;8d05   ; si: la partitura HL en el canal A
	inc a			;8d08
	call esta_libre		;8d09   ; Z si el canal A calla
	jp z,pon_canal		;8d0c   ; si: la partitura HL en el canal A
	inc a			;8d0f
	call esta_libre		;8d10   ; Z si el canal A calla
	ret nz			;8d13   ; sale de pon_efecto_libre si esta_libre vuelve con NZ
pon_canal:		; La partitura HL en el canal A
	push af			;8d14   ; guarda A y banderas: hace falta para otra cosa (el canal A de la musica)
prepara_canal:		; Pone el guion HL en el canal A: envolventes vacias, pila, en marcha
	push ix		;8d15   ; guarda IX: hace falta para otra cosa (el canal A de la musica)
	push de			;8d17   ; guarda DE: hace falta para otra cosa (el canal A de la musica)
	or a			;8d18   ; A es cero?
	jr nz,prepara_canal_1		;8d19   ; no: adelante, a 0x8D24: el canal B de la musica
	ld ix,09118h		;8d1b   ; el canal A de la musica
	ld de,09169h		;8d1f   ; la pila del canal A
	jr prepara_canal_3		;8d22   ; adelante, a 0x8D37: la partitura
prepara_canal_1:
	dec a			;8d24
	jr nz,prepara_canal_2		;8d25   ; no: adelante, a 0x8D30: el canal C de la musica
	ld ix,09132h		;8d27   ; el canal B de la musica
	ld de,0917dh		;8d2b   ; la pila del canal B
	jr prepara_canal_3		;8d2e   ; adelante, a 0x8D37: la partitura
prepara_canal_2:
	ld ix,0914ch		;8d30   ; el canal C de la musica
	ld de,09191h		;8d34   ; la pila del canal C
prepara_canal_3:
	ld (ix+011h),l		;8d37   ; guarda la partitura
	ld (ix+012h),h		;8d3a   ; guarda la partitura, byte alto
	ld hl,08ccbh		;8d3d   ; 0x80
	ld (ix+005h),l		;8d40   ; guarda envolvente de volumen
	ld (ix+006h),h		;8d43   ; guarda envolvente de volumen, byte alto
	ld (ix+00bh),l		;8d46   ; guarda envolvente de tono
	ld (ix+00ch),h		;8d49   ; guarda envolvente de tono, byte alto
	ld (ix+013h),e		;8d4c   ; guarda su pila
	ld (ix+017h),e		;8d4f   ; guarda fondo de su pila
	ld (ix+014h),d		;8d52   ; guarda su pila, byte alto
	ld (ix+018h),d		;8d55   ; guarda fondo de su pila, byte alto
	xor a			;8d58   ; A a cero, para marcas del canal
	set 7,a		;8d59   ; pone el bit 7 de A
	ld (ix+000h),a		;8d5b   ; guarda marcas del canal
	xor a			;8d5e   ; A a cero, para cuadros de esta nota
	ld (ix+003h),a		;8d5f   ; guarda cuadros de esta nota
	ld (ix+004h),a		;8d62   ; guarda cuadros de la nota, byte alto
	pop de			;8d65   ; DE otra vez, como en 0x8D17
	pop ix		;8d66   ; IX otra vez, como en 0x8D15
	pop af			;8d68   ; A y banderas otra vez, como en 0x8D14
	ret			;8d69   ; fin de prepara_canal
esta_libre:		; Z si el canal A calla
	ld c,a			;8d6a
	or a			;8d6b   ; A es cero?
	jr z,esta_libre_2		;8d6c   ; si: adelante, a 0x8D7F: el canal A de la musica
	dec a			;8d6e
	jr z,esta_libre_1		;8d6f   ; si: adelante, a 0x8D78: el canal B de la musica
	ld a,(0914ch)		;8d71   ; el canal C de la musica
	bit 7,a		;8d74   ; bit 7 del canal C de la musica?
	ld a,c			;8d76
	ret			;8d77   ; fin de esta_libre
esta_libre_1:
	ld a,(09132h)		;8d78   ; el canal B de la musica
	bit 7,a		;8d7b   ; bit 7 del canal B de la musica?
	ld a,c			;8d7d
	ret			;8d7e   ; fin de esta_libre
esta_libre_2:
	ld a,(09118h)		;8d7f   ; el canal A de la musica
	bit 7,a		;8d82   ; bit 7 del canal A de la musica?
	ld a,c			;8d84
	ret			;8d85   ; fin de esta_libre
toca:		; Un cuadro de musica: los tres canales, y al PSG
	push ix		;8d86   ; guarda IX mientras llama a lleva_canal y al_psg
	ld ix,09118h		;8d88   ; el canal A de la musica
	ld a,001h		;8d8c
	call lleva_canal		;8d8e   ; un canal
	ld ix,09132h		;8d91   ; el canal B de la musica
	ld a,002h		;8d95
	call lleva_canal		;8d97   ; un canal
	ld ix,0914ch		;8d9a   ; el canal C de la musica
	ld a,003h		;8d9e
	call lleva_canal		;8da0   ; un canal
	call al_psg		;8da3   ; tono, volumen y ruido, a los registros
	pop ix		;8da6   ; IX otra vez, como en 0x8D86
	ret			;8da8   ; fin de toca
al_psg:		; Tono, volumen y ruido, a los registros
	ld ix,09118h		;8da9   ; el canal A de la musica
	bit 6,(ix+000h)		;8dad   ; en silencio?
	jr nz,al_psg_1		;8db1   ; si: adelante, a 0x8DCB: el canal B de la musica
	ld a,00ah		;8db3   ; registro del PSG: 0x0A
	ld c,(ix+015h)		;8db5   ; volumen
	call al_chip		;8db8   ; el registro A del PSG, con C
	ld a,004h		;8dbb   ; registro del PSG: 4
	ld c,(ix+001h)		;8dbd   ; periodo
	call al_chip		;8dc0   ; el registro A del PSG, con C
	ld a,005h		;8dc3   ; registro del PSG: 5
	ld c,(ix+002h)		;8dc5   ; periodo, byte alto
	call al_chip		;8dc8   ; el registro A del PSG, con C
al_psg_1:
	ld ix,09132h		;8dcb   ; el canal B de la musica
	bit 6,(ix+000h)		;8dcf   ; en silencio?
	jr nz,al_psg_2		;8dd3   ; si: adelante, a 0x8DED: el canal C de la musica
	ld a,009h		;8dd5   ; registro del PSG: 9
	ld c,(ix+015h)		;8dd7   ; volumen
	call al_chip		;8dda   ; el registro A del PSG, con C
	ld a,002h		;8ddd   ; registro del PSG: 2
	ld c,(ix+001h)		;8ddf   ; periodo
	call al_chip		;8de2   ; el registro A del PSG, con C
	ld a,003h		;8de5   ; registro del PSG: 3
	ld c,(ix+002h)		;8de7   ; periodo, byte alto
	call al_chip		;8dea   ; el registro A del PSG, con C
al_psg_2:
	ld ix,0914ch		;8ded   ; el canal C de la musica
	bit 6,(ix+000h)		;8df1   ; en silencio?
	jr nz,al_psg_3		;8df5   ; si: adelante, a 0x8E0F: la mezcla del PSG
	ld a,008h		;8df7   ; registro del PSG: 8
	ld c,(ix+015h)		;8df9   ; volumen
	call al_chip		;8dfc   ; el registro A del PSG, con C
	ld a,000h		;8dff   ; registro del PSG: 0
	ld c,(ix+001h)		;8e01   ; periodo
	call al_chip		;8e04   ; el registro A del PSG, con C
	ld a,001h		;8e07   ; registro del PSG: 1
	ld c,(ix+002h)		;8e09   ; periodo, byte alto
	call al_chip		;8e0c   ; el registro A del PSG, con C
al_psg_3:
	ld a,(09167h)		;8e0f   ; la mezcla del PSG
	ld c,a			;8e12   ; la mezcla del PSG, a C
	ld a,007h		;8e13   ; registro del PSG: 7
	call al_chip		;8e15   ; el registro A del PSG, con C
	ld a,(09166h)		;8e18   ; periodo del ruido, si ha cambiado
	bit 7,a		;8e1b   ; bit 7 de periodo del ruido, si ha cambiado?
	ret z			;8e1d   ; sale de al_psg si es cero: periodo del ruido, si ha cambiado
	res 7,a		;8e1e   ; quita el bit 7 de periodo del ruido, si ha cambiado
	ld (09166h),a		;8e20   ; guarda periodo del ruido, si ha cambiado
	ld c,a			;8e23   ; periodo del ruido, si ha cambiado, a C
	ld a,006h		;8e24   ; registro del PSG: 6
	call al_chip		;8e26   ; el registro A del PSG, con C
	ret			;8e29   ; fin de al_psg
lleva_canal:		; Un canal: la nota que suena, o la orden siguiente
	bit 7,(ix+000h)		;8e2a   ; sonando?
	jr nz,lleva_canal_1		;8e2e   ; si: adelante, a 0x8E35: que canal se esta llevando
	set 6,(ix+000h)		;8e30   ; pone la marca: en silencio
	ret			;8e34   ; fin de lleva_canal
lleva_canal_1:
	ld (09168h),a		;8e35   ; guarda que canal se esta llevando
	ld c,(ix+003h)		;8e38   ; cuadros de esta nota
	ld b,(ix+004h)		;8e3b   ; cuadros de la nota, byte alto
	ld a,c			;8e3e   ; cuadros de esta nota, a A
	or b			;8e3f   ; cuadros de esta nota, junto con cuadros de la nota, byte alto
	jr z,lleva_canal_2		;8e40   ; si: adelante, a 0x8E50: partitura acabada
	dec bc			;8e42   ; BC, al byte de antes
	ld (ix+003h),c		;8e43   ; guarda cuadros de esta nota
	ld (ix+004h),b		;8e46   ; guarda cuadros de la nota, byte alto
	call mueve_volumen		;8e49   ; un paso de la envolvente de volumen
	call mueve_tono		;8e4c   ; un paso de la envolvente de tono
	ret			;8e4f   ; fin de lleva_canal
lleva_canal_2:
	bit 0,(ix+000h)		;8e50   ; partitura acabada?
	jr nz,lleva_canal_3		;8e54   ; si: adelante, a 0x8E5B: quita la marca: partitura acabada
	call lee_partitura		;8e56   ; la orden o la nota siguiente
	jr lleva_canal_2		;8e59   ; atras, a 0x8E50: partitura acabada
lleva_canal_3:
	res 0,(ix+000h)		;8e5b   ; quita la marca: partitura acabada
	ret			;8e5f   ; fin de lleva_canal
mueve_volumen:		; Un paso de la envolvente de volumen
	bit 1,(ix+000h)		;8e60   ; envolvente de volumen acabada?
	ret nz			;8e64   ; si: sale de mueve_volumen
	ld a,(ix+009h)		;8e65   ; cuadros hasta el paso de volumen
	or a			;8e68   ; cuadros hasta el paso de volumen: es cero?
	jr z,mueve_volumen_1		;8e69   ; si: adelante, a 0x8E6F: cada cuantos cuadros, el volumen
	dec (ix+009h)		;8e6b   ; cuadros hasta el paso de volumen, uno menos
	ret			;8e6e   ; fin de mueve_volumen
mueve_volumen_1:
	ld a,(ix+00ah)		;8e6f   ; cada cuantos cuadros, el volumen
	ld (ix+009h),a		;8e72   ; guarda cuadros hasta el paso de volumen
	ld l,(ix+007h)		;8e75   ; por donde va la de volumen
	ld h,(ix+008h)		;8e78   ; por donde va, byte alto
	ld a,080h		;8e7b
	cp (hl)			;8e7d
	jr nz,mueve_volumen_2		;8e7e   ; no: adelante, a 0x8E8A: pone la marca: envolvente de volumen acabada
	ld l,(ix+005h)		;8e80   ; envolvente de volumen
	ld h,(ix+006h)		;8e83   ; envolvente de volumen, byte alto
	cp (hl)			;8e86
	ret z			;8e87   ; sale de mueve_volumen si es igual
	jr mueve_volumen_3		;8e88   ; adelante, a 0x8E94: por donde va la de volumen
mueve_volumen_2:
	ld a,081h		;8e8a
	cp (hl)			;8e8c
	jr nz,mueve_volumen_3		;8e8d   ; no: adelante, a 0x8E94: por donde va la de volumen
	set 1,(ix+000h)		;8e8f   ; pone la marca: envolvente de volumen acabada
	ret			;8e93   ; fin de mueve_volumen
mueve_volumen_3:
	ld c,(hl)			;8e94
	inc hl			;8e95   ; HL al byte siguiente, para la proxima
	ld (ix+007h),l		;8e96   ; guarda por donde va la de volumen
	ld (ix+008h),h		;8e99   ; guarda por donde va, byte alto
	ld a,(ix+015h)		;8e9c   ; volumen
	add a,c			;8e9f   ; volumen + C
	ld c,a			;8ea0
	bit 7,a		;8ea1   ; bit 7 de A?
	jr z,mueve_volumen_4		;8ea3   ; no: adelante, a 0x8EA6: volumen
	xor a			;8ea5   ; A a cero, para volumen
mueve_volumen_4:
	ld (ix+015h),a		;8ea6   ; guarda volumen
	ret			;8ea9   ; fin de mueve_volumen
mueve_tono:		; Un paso de la envolvente de tono
	bit 2,(ix+000h)		;8eaa   ; envolvente de tono acabada?
	ret nz			;8eae   ; si: sale de mueve_tono
	ld a,(ix+00fh)		;8eaf   ; cuadros hasta el paso de tono
	or a			;8eb2   ; cuadros hasta el paso de tono: es cero?
	jr z,mueve_tono_1		;8eb3   ; si: adelante, a 0x8EB9: cada cuantos cuadros, el tono
	dec (ix+00fh)		;8eb5   ; cuadros hasta el paso de tono, uno menos
	ret			;8eb8   ; fin de mueve_tono
mueve_tono_1:
	ld a,(ix+010h)		;8eb9   ; cada cuantos cuadros, el tono
	ld (ix+00fh),a		;8ebc   ; guarda cuadros hasta el paso de tono
	ld l,(ix+00dh)		;8ebf   ; por donde va la de tono
	ld h,(ix+00eh)		;8ec2   ; por donde va, byte alto
	ld a,080h		;8ec5
	cp (hl)			;8ec7
	jr nz,mueve_tono_2		;8ec8   ; no: adelante, a 0x8ED4: pone la marca: envolvente de tono acabada
	ld l,(ix+00bh)		;8eca   ; envolvente de tono
	ld h,(ix+00ch)		;8ecd   ; envolvente de tono, byte alto
	cp (hl)			;8ed0
	ret z			;8ed1   ; sale de mueve_tono si es igual
	jr mueve_tono_3		;8ed2   ; adelante, a 0x8EDE: por donde va la de tono
mueve_tono_2:
	ld a,081h		;8ed4
	cp (hl)			;8ed6
	jr nz,mueve_tono_3		;8ed7   ; no: adelante, a 0x8EDE: por donde va la de tono
	set 2,(ix+000h)		;8ed9   ; pone la marca: envolvente de tono acabada
	ret			;8edd   ; fin de mueve_tono
mueve_tono_3:
	ld c,(hl)			;8ede
	inc hl			;8edf   ; HL al byte siguiente, para la proxima
	ld (ix+00dh),l		;8ee0   ; guarda por donde va la de tono
	ld (ix+00eh),h		;8ee3   ; guarda por donde va, byte alto
	ld l,(ix+001h)		;8ee6   ; periodo
	ld h,(ix+002h)		;8ee9   ; periodo, byte alto
	ld b,000h		;8eec   ; B a cero: solo cuenta C
	bit 7,c		;8eee   ; bit 7 de C?
	jr z,mueve_tono_4		;8ef0   ; no: adelante, a 0x8EF3: periodo
	dec b			;8ef2   ; B a cero: solo cuenta C - 1
mueve_tono_4:
	add hl,bc			;8ef3   ; HL + BC
	ld (ix+001h),l		;8ef4   ; guarda periodo
	ld (ix+002h),h		;8ef7   ; guarda periodo, byte alto
	ret			;8efa   ; fin de mueve_tono
lee_partitura:		; La orden o la nota siguiente
	ld l,(ix+011h)		;8efb   ; la partitura
	ld h,(ix+012h)		;8efe   ; la partitura, byte alto
	ld e,(hl)			;8f01
	ld d,000h		;8f02
	bit 7,e		;8f04   ; bit 7 de E?
	jr nz,lee_partitura_1		;8f06   ; si: adelante, a 0x8F0B: las quince rutinas
	dec hl			;8f08   ; HL, al byte de antes
	ld e,084h		;8f09
lee_partitura_1:
	res 7,e		;8f0b   ; quita el bit 7 de E
	push hl			;8f0d   ; guarda HL: hace falta para otra cosa (las quince rutinas)
	ld hl,08cabh		;8f0e   ; las quince rutinas
	add hl,de			;8f11   ; las quince rutinas + DE
	ld e,(hl)			;8f12   ; E, byte bajo de las quince rutinas
	inc hl			;8f13   ; HL al byte siguiente de las quince rutinas
	ld d,(hl)			;8f14   ; D, byte alto de las quince rutinas
	ex de,hl			;8f15   ; HL pasa a DE: las quince rutinas
	jp (hl)			;8f16   ; salta a donde diga HL
orden_salta:		; La partitura sigue en otro sitio
	pop hl			;8f17   ; HL otra vez, como en 0x8F0D
	inc hl			;8f18   ; HL al byte siguiente, que es el que toca
	ld e,(hl)			;8f19   ; E, byte bajo de la direccion leida
	inc hl			;8f1a   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;8f1b   ; D, byte alto: la partitura
	inc hl			;8f1c   ; HL al byte siguiente, para la proxima
	ex de,hl			;8f1d   ; HL pasa a DE, y al reves
	ld (ix+011h),l		;8f1e   ; guarda la partitura
	ld (ix+012h),h		;8f21   ; guarda la partitura, byte alto
	jp guarda_vuelta		;8f24   ; guarda DE en la pila del canal
orden_periodo:		; Una nota con su periodo y su duracion
	pop hl			;8f27   ; saca HL, que se guardo antes de llegar aqui
	ld (ix+000h),081h		;8f28   ; marcas del canal: 0x81
	inc hl			;8f2c   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;8f2d
	inc hl			;8f2e   ; HL al byte siguiente, que es el que toca
	ld e,(hl)			;8f2f
	ld (ix+001h),e		;8f30   ; guarda periodo
	ld (ix+002h),d		;8f33   ; guarda periodo, byte alto
	inc hl			;8f36   ; HL al byte siguiente, que es el que toca
	ld e,(hl)			;8f37   ; E, byte bajo: cuadros de esta nota
	inc hl			;8f38   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;8f39   ; D, byte alto: cuadros de esta nota
	dec de			;8f3a   ; DE, al byte de antes
	ld (ix+003h),e		;8f3b   ; guarda cuadros de esta nota
	ld (ix+004h),d		;8f3e   ; guarda cuadros de la nota, byte alto
	ld a,(ix+016h)		;8f41   ; volumen de salida
	bit 7,a		;8f44   ; bit 7 de volumen de salida?
	jr z,orden_periodo_1		;8f46   ; no: adelante, a 0x8F49: volumen
	xor a			;8f48   ; A a cero, para volumen
orden_periodo_1:
	ld (ix+015h),a		;8f49   ; guarda volumen
	ld e,(ix+005h)		;8f4c   ; envolvente de volumen
	ld d,(ix+006h)		;8f4f   ; envolvente de volumen, byte alto
	ld (ix+007h),e		;8f52   ; guarda por donde va la de volumen
	ld (ix+008h),d		;8f55   ; guarda por donde va, byte alto
	ld a,(ix+00ah)		;8f58   ; cada cuantos cuadros, el volumen
	ld (ix+009h),a		;8f5b   ; guarda cuadros hasta el paso de volumen
	ld e,(ix+00bh)		;8f5e   ; envolvente de tono
	ld d,(ix+00ch)		;8f61   ; envolvente de tono, byte alto
	ld (ix+00dh),e		;8f64   ; guarda por donde va la de tono
	ld (ix+00eh),d		;8f67   ; guarda por donde va, byte alto
	ld a,(ix+010h)		;8f6a   ; cada cuantos cuadros, el tono
	ld (ix+00fh),a		;8f6d   ; guarda cuadros hasta el paso de tono
	jp orden_volumen_2_1		;8f70   ; adelante, a 0x8FF8: la partitura
orden_periodo_2:
	pop hl			;8f73   ; saca HL, que se guardo antes de llegar aqui
	inc hl			;8f74   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;8f75   ; lee el byte que toca
	or 080h		;8f76   ; A, con los bits de 0x80 puestos
	ld (09166h),a		;8f78   ; guarda periodo del ruido, si ha cambiado
	jp orden_volumen_2_1		;8f7b   ; adelante, a 0x8FF8: la partitura
orden_volumen:		; La envolvente de volumen, y su paso
	pop hl			;8f7e   ; saca HL, que se guardo antes de llegar aqui
	inc hl			;8f7f   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;8f80   ; lee el byte que toca: cada cuantos cuadros, el volumen
	ld (ix+00ah),a		;8f81   ; guarda cada cuantos cuadros, el volumen
	inc hl			;8f84   ; HL al byte siguiente, que es el que toca
	ld e,(hl)			;8f85   ; E, byte bajo: envolvente de volumen
	inc hl			;8f86   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;8f87   ; D, byte alto: envolvente de volumen
	ld (ix+005h),e		;8f88   ; guarda envolvente de volumen
	ld (ix+006h),d		;8f8b   ; guarda envolvente de volumen, byte alto
	jp orden_volumen_2_1		;8f8e   ; adelante, a 0x8FF8: la partitura
orden_tono:		; La envolvente de tono, y su paso
	pop hl			;8f91   ; saca HL, que se guardo antes de llegar aqui
	inc hl			;8f92   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;8f93   ; lee el byte que toca: cada cuantos cuadros, el tono
	ld (ix+010h),a		;8f94   ; guarda cada cuantos cuadros, el tono
	inc hl			;8f97   ; HL al byte siguiente, que es el que toca
	ld e,(hl)			;8f98   ; E, byte bajo: envolvente de tono
	inc hl			;8f99   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;8f9a   ; D, byte alto: envolvente de tono
	ld (ix+00bh),e		;8f9b   ; guarda envolvente de tono
	ld (ix+00ch),d		;8f9e   ; guarda envolvente de tono, byte alto
	jp orden_volumen_2_1		;8fa1   ; adelante, a 0x8FF8: la partitura
orden_sigue:		; La partitura sigue en la direccion que viene
	pop hl			;8fa4   ; saca HL, que se guardo antes de llegar aqui
	inc hl			;8fa5   ; HL al byte siguiente, que es el que toca
	ld e,(hl)			;8fa6   ; E, byte bajo: la partitura
	inc hl			;8fa7   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;8fa8   ; D, byte alto: la partitura
	ld (ix+011h),e		;8fa9   ; guarda la partitura
	ld (ix+012h),d		;8fac   ; guarda la partitura, byte alto
	ret			;8faf   ; fin de orden_sigue
orden_sale:		; Sale de la repeticion en la ultima vuelta
	call saca_cuenta		;8fb0   ; saca B de la pila del canal
	call saca_vuelta		;8fb3   ; saca DE de la pila del canal
	dec b			;8fb6
	jr z,orden_sigue		;8fb7   ; si: la partitura sigue en la direccion que viene
	inc b			;8fb9
	call guarda_vuelta		;8fba   ; guarda DE en la pila del canal
	call guarda_cuenta		;8fbd   ; guarda B en la pila del canal
	pop hl			;8fc0   ; saca HL, que se guardo antes de llegar aqui
	inc hl			;8fc1   ; HL al byte siguiente, para la proxima
	inc hl			;8fc2   ; HL al byte siguiente, para la proxima
	jp orden_volumen_2_1		;8fc3   ; adelante, a 0x8FF8: la partitura
orden_vuelve:		; Vuelve de un trozo; sin trozo, se acaba
	pop hl			;8fc6   ; saca HL, que se guardo antes de llegar aqui
	ld l,(ix+013h)		;8fc7   ; su pila
	ld h,(ix+014h)		;8fca   ; su pila, byte alto
	ld e,(ix+017h)		;8fcd   ; fondo de su pila
	ld d,(ix+018h)		;8fd0   ; fondo de su pila, byte alto
	or a			;8fd3   ; sin acarreo, para restar bien
	sbc hl,de		;8fd4   ; HL - DE
	jr z,orden_vuelve_1		;8fd6   ; si: adelante, a 0x8FE2: marcas del canal: 1
	call saca_vuelta		;8fd8   ; saca DE de la pila del canal
	ld (ix+011h),e		;8fdb   ; guarda la partitura
	ld (ix+012h),d		;8fde   ; guarda la partitura, byte alto
	ret			;8fe1   ; fin de orden_vuelve
orden_vuelve_1:
	ld (ix+000h),001h		;8fe2   ; marcas del canal: 1
	ld (ix+015h),000h		;8fe6   ; volumen, a cero
	ret			;8fea   ; fin de orden_vuelve
orden_vuelve_2:
	pop hl			;8feb   ; saca HL, que se guardo antes de llegar aqui
	inc hl			;8fec   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;8fed   ; lee el byte que toca
	inc hl			;8fee   ; HL al byte siguiente, que es el que toca
	ld c,(hl)			;8fef   ; valor para al_chip
	push hl			;8ff0   ; guarda HL: se saca mas adelante, en otra parte
	call al_chip		;8ff1   ; el registro A del PSG, con C
	jp orden_volumen_2		;8ff4   ; la envolvente de volumen, y su paso
orden_volumen_2:		; La envolvente de volumen, y su paso
	pop hl			;8ff7   ; saca HL, que se guardo antes de llegar aqui
orden_volumen_2_1:
	inc hl			;8ff8   ; HL al byte siguiente, para la proxima
	ld (ix+011h),l		;8ff9   ; guarda la partitura
	ld (ix+012h),h		;8ffc   ; guarda la partitura, byte alto
	ret			;8fff   ; fin de orden_volumen_2
guarda_vuelta:		; Guarda DE en la pila del canal
	ld l,(ix+013h)		;9000   ; su pila
	ld h,(ix+014h)		;9003   ; su pila, byte alto
	ld (hl),e			;9006
	inc hl			;9007   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;9008
	inc hl			;9009   ; HL al byte siguiente, para la proxima
	ld (ix+013h),l		;900a   ; guarda su pila
	ld (ix+014h),h		;900d   ; guarda su pila, byte alto
	ret			;9010   ; fin de guarda_vuelta
saca_vuelta:		; Saca DE de la pila del canal
	ld l,(ix+013h)		;9011   ; su pila
	ld h,(ix+014h)		;9014   ; su pila, byte alto
	dec hl			;9017   ; HL, al byte de antes
	ld d,(hl)			;9018
	dec hl			;9019   ; HL, al byte de antes
	ld e,(hl)			;901a
	ld (ix+013h),l		;901b   ; guarda su pila
	ld (ix+014h),h		;901e   ; guarda su pila, byte alto
	ret			;9021   ; fin de saca_vuelta
saca_vuelta_1:
	pop hl			;9022   ; saca HL, que se guardo antes de llegar aqui
	inc hl			;9023   ; HL al byte siguiente, que es el que toca
	ld b,(hl)			;9024
	ex de,hl			;9025   ; HL pasa a DE, y al reves
	call guarda_vuelta		;9026   ; guarda DE en la pila del canal
	call guarda_cuenta		;9029   ; guarda B en la pila del canal
	ex de,hl			;902c   ; HL pasa a DE: B en la pila del canal
	jr orden_volumen_2_1		;902d   ; atras, a 0x8FF8: la partitura
orden_otra_vez:		; Otra vuelta de la repeticion
	call saca_cuenta		;902f   ; saca B de la pila del canal
	call saca_vuelta		;9032   ; saca DE de la pila del canal
	dec b			;9035
	jr z,orden_volumen_2		;9036   ; si: la envolvente de volumen, y su paso
	pop hl			;9038   ; saca HL, que se guardo antes de llegar aqui
	ld l,e			;9039
	ld h,d			;903a
	push hl			;903b   ; guarda HL: se saca mas adelante, en otra parte
	call guarda_vuelta		;903c   ; guarda DE en la pila del canal
	call guarda_cuenta		;903f   ; guarda B en la pila del canal
	jr orden_volumen_2		;9042   ; la envolvente de volumen, y su paso
guarda_cuenta:		; Guarda B en la pila del canal
	ld l,(ix+013h)		;9044   ; su pila
	ld h,(ix+014h)		;9047   ; su pila, byte alto
	ld (hl),b			;904a
	inc hl			;904b   ; HL al byte siguiente, para la proxima
	jr saca_cuenta_1		;904c   ; adelante, a 0x9056: su pila
saca_cuenta:		; Saca B de la pila del canal
	ld l,(ix+013h)		;904e   ; su pila
	ld h,(ix+014h)		;9051   ; su pila, byte alto
	dec hl			;9054   ; HL, al byte de antes
	ld b,(hl)			;9055
saca_cuenta_1:
	ld (ix+013h),l		;9056   ; guarda su pila
	ld (ix+014h),h		;9059   ; guarda su pila, byte alto
	ret			;905c   ; fin de saca_cuenta
saca_cuenta_2:
	ld hl,09167h		;905d   ; la mezcla del PSG
	ld a,(09168h)		;9060   ; que canal se esta llevando
	cp 003h		;9063   ; que canal se esta llevando: 3?
	jr nz,saca_cuenta_3		;9065   ; no: adelante, a 0x906C
	res 3,(hl)		;9067   ; quita el bit 3 de la mezcla del PSG
	jp orden_volumen_2		;9069   ; la envolvente de volumen, y su paso
saca_cuenta_3:
	cp 002h		;906c   ; que canal se esta llevando: 2?
	jr nz,saca_cuenta_4		;906e   ; no: adelante, a 0x9075
	res 4,(hl)		;9070   ; quita el bit 4 de la mezcla del PSG
	jp orden_volumen_2		;9072   ; la envolvente de volumen, y su paso
saca_cuenta_4:
	res 5,(hl)		;9075   ; quita el bit 5 de la mezcla del PSG
	jp orden_volumen_2		;9077   ; la envolvente de volumen, y su paso
saca_cuenta_5:
	pop hl			;907a   ; saca HL, que se guardo antes de llegar aqui
	inc hl			;907b   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;907c   ; lee el byte que toca: volumen de salida
	ld (ix+016h),a		;907d   ; guarda volumen de salida
	jp orden_volumen_2_1		;9080   ; atras, a 0x8FF8: la partitura
saca_cuenta_6:
	ld hl,09167h		;9083   ; la mezcla del PSG
	ld a,(09168h)		;9086   ; que canal se esta llevando
	cp 003h		;9089   ; que canal se esta llevando: 3?
	jr nz,saca_cuenta_7		;908b   ; no: adelante, a 0x9092
	set 3,(hl)		;908d   ; pone el bit 3 de la mezcla del PSG
	jp orden_volumen_2		;908f   ; la envolvente de volumen, y su paso
saca_cuenta_7:
	cp 002h		;9092   ; que canal se esta llevando: 2?
	jr nz,saca_cuenta_8		;9094   ; no: adelante, a 0x909B
	set 4,(hl)		;9096   ; pone el bit 4 de la mezcla del PSG
	jp orden_volumen_2		;9098   ; la envolvente de volumen, y su paso
saca_cuenta_8:
	set 5,(hl)		;909b   ; pone el bit 5 de la mezcla del PSG
	jp orden_volumen_2		;909d   ; la envolvente de volumen, y su paso
orden_fin:		; Se acaba la partitura
	pop hl			;90a0   ; saca HL, que se guardo antes de llegar aqui
	ld (ix+000h),001h		;90a1   ; marcas del canal: 1
	ld (ix+015h),000h		;90a5   ; volumen, a cero
	ret			;90a9   ; fin de orden_fin
orden_llama_a:		; Una rutina, desde la partitura
	pop hl			;90aa   ; saca HL, que se guardo antes de llegar aqui
	inc hl			;90ab   ; HL al byte siguiente, que es el que toca
	ld e,(hl)			;90ac   ; E, byte bajo de la direccion leida
	inc hl			;90ad   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;90ae   ; D, byte alto: A la rutina
	push hl			;90af   ; guarda HL mientras llama a salta_a_la_orden
	push ix		;90b0   ; guarda IX mientras llama a salta_a_la_orden
	ex de,hl			;90b2   ; HL pasa a DE, y al reves
	call salta_a_la_orden		;90b3   ; A la rutina
	pop ix		;90b6   ; IX otra vez, como en 0x90B0
	pop hl			;90b8   ; HL otra vez, como en 0x90AF
	jp orden_volumen_2_1		;90b9   ; atras, a 0x8FF8: la partitura
salta_a_la_orden:		; A la rutina
	jp (hl)			;90bc   ; salta a donde diga HL

; ----------------------------------------------------------------------
; DATOS las_teclas_de_ahora: Las teclas de ahora
;   0x90bd..0x90be  (1 bytes)
DATA_las_teclas_de_ahora:
	defb 0ffh	; 90bd

; ----------------------------------------------------------------------
; DATOS las_teclas_de_antes: Las teclas de antes
;   0x90be..0x90bf  (1 bytes)
DATA_las_teclas_de_antes:
	defb 0ffh	; 90be

; ----------------------------------------------------------------------
; DATOS se_deja_a_medias_la_vuelta_por_las_fic: Se deja a medias la vuelta por
;   las fichas
;   0x90bf..0x90c0  (1 bytes)
DATA_se_deja_a_medias_la_vuelta_por_las_fic:
	defb 0ffh	; 90bf

; ----------------------------------------------------------------------
; DATOS la_semilla_del_azar: La semilla del azar
;   0x90c0..0x90c2  (2 bytes)
DATA_la_semilla_del_azar:
	defb 0ffh,0ffh	; 90c0

; ----------------------------------------------------------------------
; DATOS su_x_antes_de_moverse: Su X, antes de moverse
;   0x90c2..0x90c4  (2 bytes)
DATA_su_x_antes_de_moverse:
	defb 0ffh,0ffh	; 90c2

; ----------------------------------------------------------------------
; DATOS su_y_antes_de_moverse: Su Y, antes de moverse
;   0x90c4..0x90c6  (2 bytes)
DATA_su_y_antes_de_moverse:
	defb 0ffh,0ffh	; 90c4

; ----------------------------------------------------------------------
; DATOS alto_del_que_se_mira: Alto del que se mira
;   0x90c6..0x90c7  (1 bytes)
DATA_alto_del_que_se_mira:
	defb 0ffh	; 90c6

; ----------------------------------------------------------------------
; DATOS ancho_del_que_se_mira: Ancho del que se mira
;   0x90c7..0x90cd  (6 bytes)
DATA_ancho_del_que_se_mira:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 90c7

; ----------------------------------------------------------------------
; DATOS cuadros_que_han_pasado: Cuadros que han pasado
;   0x90cd..0x90df  (18 bytes)
DATA_cuadros_que_han_pasado:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 90cd  ................
	defb 0ffh,0ffh	; 90dd

; ----------------------------------------------------------------------
; DATOS x_de_la_esquina_de_la_ventana_en_punto: X de la esquina de la ventana,
;   en puntos
;   0x90df..0x90e1  (2 bytes)
DATA_x_de_la_esquina_de_la_ventana_en_punto:
	defb 0ffh,0ffh	; 90df

; ----------------------------------------------------------------------
; DATOS y_de_la_esquina_de_la_ventana_en_punto: Y de la esquina de la ventana,
;   en puntos
;   0x90e1..0x90e3  (2 bytes)
DATA_y_de_la_esquina_de_la_ventana_en_punto:
	defb 0ffh,0ffh	; 90e1

; ----------------------------------------------------------------------
; DATOS columnas_que_se_recortan_del_trozo: Columnas que se recortan del trozo
;   0x90e3..0x90e5  (2 bytes)
DATA_columnas_que_se_recortan_del_trozo:
	defb 0ffh,0ffh	; 90e3

; ----------------------------------------------------------------------
; DATOS lineas_que_se_recortan_del_trozo: Lineas que se recortan del trozo
;   0x90e5..0x90e7  (2 bytes)
DATA_lineas_que_se_recortan_del_trozo:
	defb 0ffh,0ffh	; 90e5

; ----------------------------------------------------------------------
; DATOS ancho_del_dibujo_en_puntos: Ancho del dibujo, en puntos
;   0x90e7..0x90e8  (1 bytes)
DATA_ancho_del_dibujo_en_puntos:
	defb 0ffh	; 90e7

; ----------------------------------------------------------------------
; DATOS ancho_que_falta_por_llenar: Ancho que falta por llenar
;   0x90e8..0x90e9  (1 bytes)
DATA_ancho_que_falta_por_llenar:
	defb 0ffh	; 90e8

; ----------------------------------------------------------------------
; DATOS alto_del_dibujo: Alto del dibujo
;   0x90e9..0x90eb  (2 bytes)
DATA_alto_del_dibujo:
	defb 0ffh,0ffh	; 90e9

; ----------------------------------------------------------------------
; DATOS columna_donde_se_pinta: Columna donde se pinta
;   0x90eb..0x90ed  (2 bytes)
DATA_columna_donde_se_pinta:
	defb 0ffh,0ffh	; 90eb

; ----------------------------------------------------------------------
; DATOS linea_donde_se_pinta: Linea donde se pinta
;   0x90ed..0x90ef  (2 bytes)
DATA_linea_donde_se_pinta:
	defb 0ffh,0ffh	; 90ed

; ----------------------------------------------------------------------
; DATOS ancho_que_se_ve: Ancho que se ve
;   0x90ef..0x90f1  (2 bytes)
DATA_ancho_que_se_ve:
	defb 0ffh,0ffh	; 90ef

; ----------------------------------------------------------------------
; DATOS alto_que_se_ve: Alto que se ve
;   0x90f1..0x90f3  (2 bytes)
DATA_alto_que_se_ve:
	defb 0ffh,0ffh	; 90f1

; ----------------------------------------------------------------------
; DATOS la_x_de_lo_que_se_pinta: La X de lo que se pinta
;   0x90f3..0x90f5  (2 bytes)
DATA_la_x_de_lo_que_se_pinta:
	defb 0ffh,0ffh	; 90f3

; ----------------------------------------------------------------------
; DATOS la_y_de_lo_que_se_pinta: La Y de lo que se pinta
;   0x90f5..0x90fb  (6 bytes)
DATA_la_y_de_lo_que_se_pinta:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 90f5

; ----------------------------------------------------------------------
; DATOS puntos_que_se_quedan_fuera_por_la_izqu: Puntos que se quedan fuera por
;   la izquierda
;   0x90fb..0x90fd  (2 bytes)
DATA_puntos_que_se_quedan_fuera_por_la_izqu:
	defb 0ffh,0ffh	; 90fb

; ----------------------------------------------------------------------
; DATOS lineas_que_se_quedan_fuera_por_arriba: Lineas que se quedan fuera por
;   arriba
;   0x90fd..0x90ff  (2 bytes)
DATA_lineas_que_se_quedan_fuera_por_arriba:
	defb 0ffh,0ffh	; 90fd

; ----------------------------------------------------------------------
; DATOS lo_que_se_salta_de_los_colores: Lo que se salta de los colores
;   0x90ff..0x9101  (2 bytes)
DATA_lo_que_se_salta_de_los_colores:
	defb 0ffh,0ffh	; 90ff

; ----------------------------------------------------------------------
; DATOS el_dibujo_que_se_repite: El dibujo que se repite
;   0x9101..0x9103  (2 bytes)
DATA_el_dibujo_que_se_repite:
	defb 0ffh,0ffh	; 9101

; ----------------------------------------------------------------------
; DATOS los_colores_que_tocan: Los colores que tocan
;   0x9103..0x9105  (2 bytes)
DATA_los_colores_que_tocan:
	defb 0ffh,0ffh	; 9103

; ----------------------------------------------------------------------
; DATOS donde_van_los_colores_en_el_cuadro: Donde van los colores en el cuadro
;   0x9105..0x9107  (2 bytes)
DATA_donde_van_los_colores_en_el_cuadro:
	defb 0ffh,0ffh	; 9105

; ----------------------------------------------------------------------
; DATOS alto_del_dibujo_que_se_repite: Alto del dibujo que se repite
;   0x9107..0x9108  (1 bytes)
DATA_alto_del_dibujo_que_se_repite:
	defb 0ffh	; 9107

; ----------------------------------------------------------------------
; DATOS ancho_del_dibujo_que_se_repite: Ancho del dibujo que se repite
;   0x9108..0x910b  (3 bytes)
DATA_ancho_del_dibujo_que_se_repite:
	defb 0ffh,0ffh,0ffh	; 9108

; ----------------------------------------------------------------------
; DATOS ancho_del_dibujo_en_medias_columnas: Ancho del dibujo, en medias
;   columnas
;   0x910b..0x910d  (2 bytes)
DATA_ancho_del_dibujo_en_medias_columnas:
	defb 0ffh,0ffh	; 910b

; ----------------------------------------------------------------------
; DATOS si_va_sin_mascara: Si va sin mascara
;   0x910d..0x910e  (1 bytes)
DATA_si_va_sin_mascara:
	defb 0ffh	; 910d

; ----------------------------------------------------------------------
; DATOS si_va_del_reves: Si va del reves
;   0x910e..0x910f  (1 bytes)
DATA_si_va_del_reves:
	defb 0ffh	; 910e

; ----------------------------------------------------------------------
; DATOS si_cae_en_media_columna: Si cae en media columna
;   0x910f..0x9110  (1 bytes)
DATA_si_cae_en_media_columna:
	defb 0ffh	; 910f

; ----------------------------------------------------------------------
; DATOS si_es_un_dibujo_de_fondo: Si es un dibujo de fondo
;   0x9110..0x9111  (1 bytes)
DATA_si_es_un_dibujo_de_fondo:
	defb 0ffh	; 9110

; ----------------------------------------------------------------------
; DATOS si_empieza_en_media_columna: Si empieza en media columna
;   0x9111..0x9112  (1 bytes)
DATA_si_empieza_en_media_columna:
	defb 0ffh	; 9111

; ----------------------------------------------------------------------
; DATOS el_color_o_donde_estan: El color, o donde estan
;   0x9112..0x9114  (2 bytes)
DATA_el_color_o_donde_estan:
	defb 0ffh,0ffh	; 9112

; ----------------------------------------------------------------------
; DATOS si_lleva_sus_colores: Si lleva sus colores
;   0x9114..0x9118  (4 bytes)
DATA_si_lleva_sus_colores:
	defb 0ffh,0ffh,0ffh,0ffh	; 9114

; ----------------------------------------------------------------------
; DATOS el_canal_a_de_la_musica: El canal A de la musica
;   0x9118..0x9119  (1 bytes)
DATA_el_canal_a_de_la_musica:
	defb 0ffh	; 9118

; ----------------------------------------------------------------------
; DATOS el_canal_a_desde_el_segundo_byte: El canal A, desde el segundo byte
;   0x9119..0x9132  (25 bytes)
DATA_el_canal_a_desde_el_segundo_byte:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9119  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9129  .........

; ----------------------------------------------------------------------
; DATOS el_canal_b_de_la_musica: El canal B de la musica
;   0x9132..0x914c  (26 bytes)
DATA_el_canal_b_de_la_musica:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9132  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9142  ..........

; ----------------------------------------------------------------------
; DATOS el_canal_c_de_la_musica: El canal C de la musica
;   0x914c..0x9166  (26 bytes)
DATA_el_canal_c_de_la_musica:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 914c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 915c  ..........

; ----------------------------------------------------------------------
; DATOS periodo_del_ruido_si_ha_cambiado: Periodo del ruido, si ha cambiado
;   0x9166..0x9167  (1 bytes)
DATA_periodo_del_ruido_si_ha_cambiado:
	defb 0ffh	; 9166

; ----------------------------------------------------------------------
; DATOS la_mezcla_del_psg: La mezcla del PSG
;   0x9167..0x9168  (1 bytes)
DATA_la_mezcla_del_psg:
	defb 0ffh	; 9167

; ----------------------------------------------------------------------
; DATOS que_canal_se_esta_llevando: Que canal se esta llevando
;   0x9168..0x9169  (1 bytes)
DATA_que_canal_se_esta_llevando:
	defb 0ffh	; 9168

; ----------------------------------------------------------------------
; DATOS la_pila_del_canal_a: La pila del canal A
;   0x9169..0x917d  (20 bytes)
DATA_la_pila_del_canal_a:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9169  ................
	defb 0ffh,0ffh,0ffh,0ffh	; 9179

; ----------------------------------------------------------------------
; DATOS la_pila_del_canal_b: La pila del canal B
;   0x917d..0x9191  (20 bytes)
DATA_la_pila_del_canal_b:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 917d  ................
	defb 0ffh,0ffh,0ffh,0ffh	; 918d

; ----------------------------------------------------------------------
; DATOS la_pila_del_canal_c: La pila del canal C
;   0x9191..0x91f6  (101 bytes)
DATA_la_pila_del_canal_c:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9191  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 91a1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 91b1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 91c1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 91d1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 91e1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh	; 91f1

; ----------------------------------------------------------------------
; DATOS los_colores_del_cuadro: Los colores del cuadro
;   0x91f6..0x95de  (1000 bytes)
DATA_los_colores_del_cuadro:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 91f6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9206  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9216  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9226  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9236  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9246  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9256  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9266  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9276  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9286  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9296  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 92a6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 92b6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 92c6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 92d6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 92e6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 92f6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9306  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9316  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9326  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9336  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9346  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9356  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9366  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9376  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9386  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9396  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 93a6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 93b6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 93c6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 93d6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 93e6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 93f6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9406  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9416  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9426  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9436  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9446  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9456  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9466  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9476  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9486  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9496  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 94a6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 94b6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 94c6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 94d6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 94e6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 94f6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9506  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9516  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9526  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9536  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9546  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9556  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9566  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9576  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9586  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9596  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 95a6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 95b6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 95c6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 95d6  ........

; ----------------------------------------------------------------------
; DATOS la_marca_de_antes_de_las_fichas: La marca de antes de las fichas
;   0x95de..0x95ed  (15 bytes)
DATA_la_marca_de_antes_de_las_fichas:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 95de  ...............

; ----------------------------------------------------------------------
; DATOS la_ficha_del_heroe: La ficha del heroe
;   0x95ed..0x95f4  (7 bytes)
DATA_la_ficha_del_heroe:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 95ed

; ----------------------------------------------------------------------
; DATOS la_y_del_heroe: La Y del heroe
;   0x95f4..0x95f6  (2 bytes)
DATA_la_y_del_heroe:
	defb 0ffh,0ffh	; 95f4

; ----------------------------------------------------------------------
; DATOS la_x_del_heroe: La X del heroe
;   0x95f6..0x95fc  (6 bytes)
DATA_la_x_del_heroe:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 95f6

; ----------------------------------------------------------------------
; DATOS las_fichas_de_los_demas: Las fichas de los demas
;   0x95fc..0x9728  (300 bytes)
DATA_las_fichas_de_los_demas:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 95fc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 960c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 961c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 962c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 963c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 964c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 965c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 966c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 967c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 968c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 969c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 96ac  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 96bc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 96cc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 96dc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 96ec  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 96fc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 970c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 971c  ............

; ----------------------------------------------------------------------
; DATOS la_marca_de_despues_de_las_fichas: La marca de despues de las fichas
;   0x9728..0x9729  (1 bytes)
DATA_la_marca_de_despues_de_las_fichas:
	defb 0ffh	; 9728

; ----------------------------------------------------------------------
; DATOS cuantos_hay_en_la_lista_de_pintar: Cuantos hay en la lista de pintar
;   0x9729..0x972a  (1 bytes)
DATA_cuantos_hay_en_la_lista_de_pintar:
	defb 0ffh	; 9729

; ----------------------------------------------------------------------
; DATOS la_lista_de_pintar_por_la_y_de_los_pie: La lista de pintar, por la Y
;   de los pies
;   0x972a..0x9769  (63 bytes)
DATA_la_lista_de_pintar_por_la_y_de_los_pie:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 972a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 973a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 974a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 975a  ...............

; ----------------------------------------------------------------------
; DATOS si_nadie_toca_al_heroe_no_lo_enciende: Si nadie toca al heroe: no lo
;   enciende ninguna rutina
;   0x9769..0x976a  (1 bytes)
DATA_si_nadie_toca_al_heroe_no_lo_enciende:
	defb 0ffh	; 9769

; ----------------------------------------------------------------------
; DATOS cuadros_de_este_segundo: Cuadros de este segundo
;   0x976a..0x976b  (1 bytes)
DATA_cuadros_de_este_segundo:
	defb 0ffh	; 976a

; ----------------------------------------------------------------------
; DATOS segundos_que_faltan: Segundos que faltan
;   0x976b..0x976e  (3 bytes)
DATA_segundos_que_faltan:
	defb 0ffh,0ffh,0ffh	; 976b

; ----------------------------------------------------------------------
; DATOS el_arma_del_heroe: El arma del heroe
;   0x976e..0x976f  (1 bytes)
DATA_el_arma_del_heroe:
	defb 0ffh	; 976e

; ----------------------------------------------------------------------
; DATOS las_letras_cogidas: Las letras cogidas
;   0x976f..0x9770  (1 bytes)
DATA_las_letras_cogidas:
	defb 0ffh	; 976f

; ----------------------------------------------------------------------
; DATOS donde_esta_el_que_espera_la_paloma: Donde esta el que espera la paloma
;   0x9770..0x9772  (2 bytes)
DATA_donde_esta_el_que_espera_la_paloma:
	defb 0ffh,0ffh	; 9770

; ----------------------------------------------------------------------
; DATOS el_final_de_las_variables: El final de las variables
;   0x9772..0xa800  (4238 bytes)
DATA_el_final_de_las_variables:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9772  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9782  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9792  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 97a2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 97b2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 97c2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 97d2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 97e2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 97f2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9802  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9812  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9822  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9832  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9842  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9852  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9862  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9872  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9882  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9892  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 98a2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 98b2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 98c2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 98d2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 98e2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 98f2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9902  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9912  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9922  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9932  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9942  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9952  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9962  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9972  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9982  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9992  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 99a2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 99b2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 99c2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 99d2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 99e2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 99f2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9a02  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9a12  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9a22  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9a32  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9a42  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9a52  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9a62  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9a72  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9a82  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9a92  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9aa2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9ab2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9ac2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9ad2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9ae2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9af2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9b02  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9b12  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9b22  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9b32  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9b42  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9b52  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9b62  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9b72  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9b82  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9b92  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9ba2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9bb2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9bc2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9bd2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9be2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9bf2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9c02  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9c12  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9c22  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9c32  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9c42  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9c52  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9c62  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9c72  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9c82  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9c92  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9ca2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9cb2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9cc2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9cd2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9ce2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9cf2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9d02  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9d12  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9d22  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9d32  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9d42  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9d52  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9d62  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9d72  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9d82  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9d92  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9da2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9db2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9dc2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9dd2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9de2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9df2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9e02  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9e12  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9e22  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9e32  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9e42  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9e52  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9e62  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9e72  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9e82  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9e92  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9ea2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9eb2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9ec2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9ed2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9ee2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9ef2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9f02  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9f12  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9f22  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9f32  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9f42  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9f52  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9f62  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9f72  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9f82  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9f92  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9fa2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9fb2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9fc2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9fd2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9fe2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9ff2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a002  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a012  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a022  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a032  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a042  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a052  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a062  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a072  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a082  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a092  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a0a2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a0b2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a0c2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a0d2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a0e2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a0f2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a102  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a112  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a122  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a132  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a142  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a152  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a162  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a172  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a182  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a192  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a1a2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a1b2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a1c2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a1d2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a1e2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a1f2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a202  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a212  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a222  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a232  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a242  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a252  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a262  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a272  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a282  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a292  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a2a2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a2b2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a2c2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a2d2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a2e2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a2f2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a302  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a312  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a322  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a332  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a342  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a352  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a362  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a372  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a382  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a392  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a3a2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a3b2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a3c2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a3d2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a3e2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a3f2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a402  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a412  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a422  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a432  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a442  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a452  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a462  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a472  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a482  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a492  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a4a2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a4b2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a4c2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a4d2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a4e2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a4f2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a502  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a512  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a522  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a532  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a542  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a552  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a562  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a572  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a582  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a592  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a5a2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a5b2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a5c2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a5d2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a5e2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a5f2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a602  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a612  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a622  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a632  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a642  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a652  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a662  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a672  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a682  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a692  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a6a2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a6b2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a6c2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a6d2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a6e2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a6f2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a702  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a712  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a722  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a732  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a742  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a752  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a762  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a772  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a782  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a792  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a7a2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a7b2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a7c2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a7d2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a7e2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a7f2  ..............
