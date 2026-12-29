; ==========================================================================
; SIRWOOD - MSX (Opera Soft) - el cargador de la tercera fase, el castillo
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0d000


; ======================================================================
; CODIGO 0xd000..0xd0ae  (174 bytes)
; ======================================================================


arranque:		; Busca 64 KB de RAM y prepara la ranura de la BIOS
	ld hl,arranque		;d000   ; la rutina: busca 64 KB de RAM y prepara la ranura de la BIOS
	ld sp,0f000h		;d003   ; la pagina 1, en 0x4000
	ld h,040h		;d006
	call busca_ram		;d008   ; A, la ranura con RAM en la pagina de H
	jp c,00000h		;d00b   ; BIOS CHKRAM - Tests RAM and sets RAM slot for the system  [alias: STARTUP, RESET, BOOT] | sin RAM en la pagina 1, reinicia el ordenador
	ld h,040h		;d00e   ; la pagina 1
	call cambia_pagina		;d010   ; pone la ranura A en la pagina de HL
	ld h,000h		;d013   ; la pagina 0
	call busca_ram		;d015   ; A, la ranura con RAM en la pagina de H
	jp c,00000h		;d018   ; BIOS CHKRAM - Tests RAM and sets RAM slot for the system  [alias: STARTUP, RESET, BOOT] | sin RAM en la pagina 0, reinicia
	ld (0d1a1h),a		;d01b   ; la ranura con RAM en la pagina 0
	call pone_ram		;d01e   ; RAM en la pagina 0
	ld a,0c3h		;d021   ; el codigo de jp
	ld hl,calslt		;d023   ; la rutina: llama a la rutina IX de la BIOS con la RAM puesta en la pagina 0
	ld (0001ch),a		;d026   ; en 0x001C, donde la BIOS tiene CALSLT
	ld (0001dh),hl		;d029   ; y su direccion
	ld a,0c9h		;d02c   ; el codigo de ret
	ld (00038h),a		;d02e   ; la interrupcion, en 0x0038, no hace nada
	jp carga		;d031   ; lee los tres trozos de la cinta y entra en el juego
busca_ram:		; A, la ranura con RAM en la pagina de H; acarreo si no hay
	ld b,010h		;d034   ; 16 vueltas
busca_ram_1:
	push bc			;d036   ; guarda BC mientras llama a la BIOS
	ld a,b			;d037   ; de 15 a 0
	dec a			;d038   ; cuatro ranuras, con cuatro secundarias
	cp 004h		;d039   ; las cuatro primeras, sin secundaria
	jr c,busca_ram_2		;d03b   ; si: adelante, a 0xD03F: la ranura que se esta probando
	set 7,a		;d03d   ; ranura expandida
busca_ram_2:
	ld (0d1a2h),a		;d03f   ; la ranura que se esta probando
	ld e,0aah		;d042   ; el byte de prueba
	call 00014h		;d044   ; BIOS WRSLT - Writes a value to an address in another slot | WRSLT: escribe un byte en otra ranura
	ld a,(0d1a2h)		;d047   ; la ranura que se esta probando
	call 0000ch		;d04a   ; BIOS RDSLT - Reads the value of an address in another slot | RDSLT: lee un byte de otra ranura
	cp 0aah		;d04d   ; se ha escrito?
	pop bc			;d04f   ; BC otra vez, como en 0xD036
	jr z,busca_ram_3		;d050   ; si: adelante, a 0xD056: la ranura que se esta probando
	djnz busca_ram_1		;d052   ; repite desde 0xD036, 16 vueltas: de 15 a 0
	scf			;d054   ; acarreo: busca_ram dice que no
	ret			;d055   ; sale con acarreo de busca_ram
busca_ram_3:
	ld a,(0d1a2h)		;d056   ; la ranura que se esta probando
	or a			;d059   ; sin acarreo: hay RAM
	ret			;d05a   ; fin de busca_ram
calslt:		; Llama a la rutina IX de la BIOS con la RAM puesta en la pagina 0
	call pone_bios		;d05b   ; la BIOS en la pagina 0
	call salta_ix		;d05e   ; jp
	call pone_ram		;d061   ; RAM en la pagina 0
	ei			;d064   ; vuelven las interrupciones, y con ellas la musica
	ret			;d065   ; fin de calslt
salta_ix:		; jp (ix)
	jp (ix)		;d066   ; la rutina de la BIOS que se ha pedido
pone_ram:		; RAM en la pagina 0
	di			;d068   ; sin interrupciones mientras: la pagina 0
	push hl			;d069   ; guarda HL mientras llama a cambia_pagina
	push de			;d06a   ; guarda DE mientras llama a cambia_pagina
	push bc			;d06b   ; guarda BC mientras llama a cambia_pagina
	push af			;d06c   ; guarda A y banderas mientras llama a cambia_pagina
	ld hl,00000h		;d06d   ; la pagina 0
	ld a,(0d1a1h)		;d070   ; la ranura con RAM en la pagina 0
	call cambia_pagina		;d073   ; pone la ranura A en la pagina de HL
	pop af			;d076   ; A y banderas otra vez, como en 0xD06C
	pop bc			;d077   ; BC otra vez, como en 0xD06B
	pop de			;d078   ; DE otra vez, como en 0xD06A
	pop hl			;d079   ; HL otra vez, como en 0xD069
	ret			;d07a   ; fin de pone_ram
pone_bios:		; La BIOS en la pagina 0
	di			;d07b   ; sin interrupciones mientras: la pagina 0
	push hl			;d07c   ; guarda HL mientras llama a cambia_pagina
	push bc			;d07d   ; guarda BC mientras llama a cambia_pagina
	push de			;d07e   ; guarda DE mientras llama a cambia_pagina
	push af			;d07f   ; guarda A y banderas mientras llama a cambia_pagina
	ld hl,00000h		;d080   ; la pagina 0
	ld a,(0fcc1h)		;d083   ; la ranura de la BIOS
	call cambia_pagina		;d086   ; pone la ranura A en la pagina de HL
	pop af			;d089   ; A y banderas otra vez, como en 0xD07F
	pop de			;d08a   ; DE otra vez, como en 0xD07E
	pop bc			;d08b   ; BC otra vez, como en 0xD07D
	pop hl			;d08c   ; HL otra vez, como en 0xD07C
	ret			;d08d   ; fin de pone_bios
cambia_pagina:		; Pone la ranura A en la pagina de HL
	call mascaras		;d08e   ; B, C, D y E
	jp m,cambia_pagina_1		;d091   ; expandida: hay que cambiar tambien la secundaria
	in a,(0a8h)		;d094   ; las ranuras de las cuatro paginas
	and c			;d096   ; quita la pagina que cambia
	or b			;d097   ; y pone la ranura nueva
	out (0a8h),a		;d098   ; las ranuras de las cuatro paginas
	ret			;d09a   ; fin de cambia_pagina
cambia_pagina_1:
	push hl			;d09b   ; guarda HL mientras llama a subranura
	call subranura		;d09c   ; cambia la ranura secundaria, en 0xFFFF
	ld c,a			;d09f   ; C, la ranura primaria
	ld b,000h		;d0a0   ; BC, para sumarlo
	ld a,l			;d0a2   ; lo que habia en las demas paginas
	and h			;d0a3   ; sin tocarlas
	or d			;d0a4   ; mas la secundaria nueva
	ld hl,0fcc5h		;d0a5   ; SLTTBL: la copia de las ranuras secundarias
	add hl,bc			;d0a8   ; la de esta ranura
	ld (hl),a			;d0a9   ; lo guarda en SLTTBL: la copia de las ranuras secundarias
	pop hl			;d0aa   ; HL otra vez: A, la primaria, ya sin el bit 7
	ld a,c			;d0ab   ; A, la primaria, ya sin el bit 7
	jr cambia_pagina		;d0ac   ; pone la ranura A en la pagina de HL

; ----------------------------------------------------------------------
; DATOS restos_1: Codigo que nadie llama: el principio de una llamada entre
;   ranuras como la de la BIOS; acaba en jp 0xD392, fuera de este trozo
;   0xd0ae..0xd0c5  (23 bytes)
DATA_restos_1:
	defb 0d9h,008h,0fdh,0e5h,0f1h,0ddh,0e5h,0e1h,0cdh,0c5h,0d0h,0fah,0eah,0d0h,0dbh,0a8h	; d0ae  ................
	defb 0f5h,0a1h,0b0h,0d9h,0c3h,08ch,0f3h	; d0be

; ======================================================================
; CODIGO 0xd0c5..0xd0ea  (37 bytes)
; ======================================================================


mascaras:		; B, C, D y E: los bits de la ranura y de la pagina; S si es expandida
	di			;d0c5   ; sin interrupciones mientras: la direccion
	push af			;d0c6   ; guarda A y banderas: hace falta para otra cosa (la direccion)
	ld a,h			;d0c7   ; la direccion
	rlca			;d0c8   ; los bits altos, abajo: la direccion
	rlca			;d0c9   ; los bits altos, abajo: la direccion
	and 003h		;d0ca   ; la pagina, de 0 a 3
	ld e,a			;d0cc   ; E, la pagina
	ld a,0c0h		;d0cd   ; los dos bits de la pagina 3
mascaras_1:
	rlca			;d0cf   ; los dos bits de la pagina siguiente
	rlca			;d0d0   ; ya en su sitio
	dec e			;d0d1   ; una pagina menos
	jp p,mascaras_1		;d0d2   ; hasta la pagina pedida
	ld e,a			;d0d5   ; E, los dos bits de esa pagina
	cpl			;d0d6   ; los de las demas
	ld c,a			;d0d7   ; C, la mascara para conservarlas
	pop af			;d0d8   ; A y banderas otra vez: la ranura primaria
	push af			;d0d9   ; guarda A y banderas: el bucle lo gasta
	and 003h		;d0da   ; la ranura primaria
	inc a			;d0dc   ; de 1 a 4
	ld b,a			;d0dd   ; B, las vueltas
	ld a,0abh		;d0de   ; 0xAB + 0x55 = 0: la ranura 0 en las cuatro paginas
mascaras_2:
	add a,055h		;d0e0   ; la ranura siguiente en las cuatro paginas
	djnz mascaras_2		;d0e2   ; repite desde 0xD0E0, B vueltas: la ranura siguiente en las cuatro
	ld d,a			;d0e4   ; D, la ranura repetida
	and e			;d0e5   ; solo en la pagina que cambia
	ld b,a			;d0e6   ; B, los bits que hay que poner
	pop af			;d0e7   ; A y banderas otra vez, como en 0xD0D9
	and a			;d0e8   ; sale sin acarreo, y con Z si A es cero
	ret			;d0e9   ; sale con Z si A es cero, y sin acarreo de mascaras

; ----------------------------------------------------------------------
; DATOS restos_2: Codigo que nadie llama: la misma llamada, cuando la ranura
;   es expandida
;   0xd0ea..0xd12e  (68 bytes)
DATA_restos_2:
	defb 0f5h,0e6h,003h,020h,006h,07ch,0e6h,0c0h,0cah,062h,0d1h,0f1h,0cdh,02eh,0d1h,0f5h	; d0ea  ... .|...b......
	defb 0fdh,0e1h,0e5h,0c5h,04fh,006h,000h,07dh,0a4h,0b2h,021h,0c5h,0fch,009h,077h,0e5h	; d0fa  ....O..}..!...w.
	defb 008h,0d9h,0cdh,0aeh,0d0h,0d9h,008h,0e1h,0c1h,0d1h,0edh,057h,0f5h,078h,0e6h,03fh	; d10a  ...........W.x.?
	defb 0b1h,0f3h,0d3h,0a8h,07bh,032h,0ffh,0ffh,078h,0d3h,0a8h,073h,0f1h,0e2h,02bh,0d1h	; d11a  ....{2..x..s..+.
	defb 0fbh,008h,0d9h,0c9h	; d12a

; ======================================================================
; CODIGO 0xd12e..0xd162  (52 bytes)
; ======================================================================


subranura:		; Cambia la ranura secundaria, en 0xFFFF
	push af			;d12e   ; guarda A y banderas: hace falta para otra cosa (la ranura repetida)
	ld a,d			;d12f   ; la ranura repetida
	and 0c0h		;d130   ; solo la pagina 3
	ld c,a			;d132   ; C, esos dos bits
	pop af			;d133   ; A y banderas otra vez: D, la ranura pedida, con su secundaria
	push af			;d134   ; guarda A y banderas: hace falta para otra cosa (D, la ranura pedida, con su secundaria)
	ld d,a			;d135   ; D, la ranura pedida, con su secundaria
	in a,(0a8h)		;d136   ; las ranuras de las cuatro paginas
	ld b,a			;d138   ; B, lo que habia
	and 03fh		;d139   ; quita la pagina 3
	or c			;d13b   ; la ranura que se cambia, en la pagina 3: alli se ve 0xFFFF
	out (0a8h),a		;d13c   ; las ranuras de las cuatro paginas
	ld a,d			;d13e   ; la ranura pedida
	rrca			;d13f   ; los bits bajos, arriba: la ranura pedida
	rrca			;d140   ; los bits bajos, arriba: la ranura pedida
	and 003h		;d141   ; la secundaria: bits 2 y 3
	ld d,a			;d143   ; D, las vueltas
	ld a,0abh		;d144   ; 0xAB + 0x55 = 0: la secundaria 0 en las cuatro paginas
subranura_1:
	add a,055h		;d146   ; la secundaria siguiente en las cuatro paginas
	dec d			;d148   ; una vuelta menos
	jp p,subranura_1		;d149   ; hasta la secundaria pedida
	and e			;d14c   ; solo en la pagina que cambia
	ld d,a			;d14d   ; D, los bits que hay que poner
	ld a,e			;d14e   ; la mascara de la pagina
	cpl			;d14f   ; al reves: las demas
	ld h,a			;d150   ; H, la mascara para conservarlas
	ld a,(0ffffh)		;d151   ; el registro de la secundaria
	cpl			;d154   ; se lee al reves
	ld l,a			;d155   ; L, lo que habia
	and h			;d156   ; sin la pagina que cambia
	or d			;d157   ; con la secundaria nueva
	ld (0ffffh),a		;d158   ; la pone
	ld a,b			;d15b   ; las ranuras de antes
	out (0a8h),a		;d15c   ; las ranuras de las cuatro paginas
	pop af			;d15e   ; A y banderas otra vez: solo la primaria
	and 003h		;d15f   ; solo la primaria
	ret			;d161   ; fin de subranura

; ----------------------------------------------------------------------
; DATOS restos_3: Codigo que nadie llama: el final de esa llamada, que repone
;   las ranuras
;   0xd162..0xd1a1  (63 bytes)
DATA_restos_3:
	defb 0f1h,016h,0fch,0e6h,00ch,00fh,00fh,067h,0dbh,0a8h,047h,0e6h,03fh,0d3h,0a8h,03ah	; d162  .......g..G.?..:
	defb 0ffh,0ffh,02fh,04fh,0a2h,0b4h,05fh,032h,0ffh,0ffh,078h,0a2h,0d3h,0a8h,078h,032h	; d172  ../O.._2..x...x2
	defb 0c5h,0ffh,0c5h,0d9h,008h,0cdh,098h,0f3h,0f3h,008h,0d9h,0c1h,078h,0e6h,03fh,0d3h	; d182  ............x.?.
	defb 0a8h,079h,032h,0ffh,0ffh,078h,0d3h,0a8h,079h,032h,0c5h,0fch,008h,0d9h,0c9h	; d192  .y2..x..y2.....

; ----------------------------------------------------------------------
; DATOS ranura_ram: La ranura con RAM en la pagina 0
;   0xd1a1..0xd1a2  (1 bytes)
DATA_ranura_ram:
	defb 000h	; d1a1

; ----------------------------------------------------------------------
; DATOS ranura_prueba: La ranura que se esta probando
;   0xd1a2..0xd1a3  (1 bytes)
DATA_ranura_prueba:
	defb 000h	; d1a2

; ======================================================================
; CODIGO 0xd1a3..0xd1c5  (34 bytes)
; ======================================================================


carga:		; Lee los tres trozos de la cinta y entra en el juego
	di			;d1a3   ; sin interrupciones mientras: la BIOS en la pagina 0
	ld sp,0f000h		;d1a4
	call pone_bios		;d1a7   ; la BIOS en la pagina 0
	call lee_pantalla		;d1aa   ; 12288 bytes en 0x8000
	call pinta_pantalla		;d1ad   ; pinta la pantalla de carga
	call lee_juego_bajo		;d1b0   ; 16128 bytes en 0x8000, que luego bajan a 0x0100
	call baja_el_juego		;d1b3   ; copia a 0x0100 lo leido en 0x8000
	call lee_juego_alto		;d1b6   ; 26624 bytes en 0x4000
	call para_motor		;d1b9   ; apaga el motor de la cinta
	call pone_ram		;d1bc   ; RAM en la pagina 0
	ld a,(0d1a1h)		;d1bf   ; la ranura con RAM en la pagina 0
	jp 00103h		;d1c2   ; el juego: su entrada, en 0x0103

; ----------------------------------------------------------------------
; DATOS restos_carga: Codigo que nadie llama: otra carga, sin pantalla y con
;   un trozo mas corto
;   0xd1c5..0xd1de  (25 bytes)
DATA_restos_carga:
	defb 0f3h,031h,000h,0f0h,0cdh,07bh,0d0h,0cdh,0e6h,0d1h,0cdh,014h,0d2h,0cdh,0f6h,0d1h	; d1c5  .1...{..........
	defb 0cdh,02ah,0d2h,0cdh,068h,0d0h,0c3h,003h,001h	; d1d5  .*..h....

; ======================================================================
; CODIGO 0xd1de..0xd1f6  (24 bytes)
; ======================================================================


lee_pantalla:		; 12288 bytes en 0x8000: la pantalla, ya en el formato del MSX
	ld hl,08000h		;d1de   ; la pantalla, en 0x8000
	ld bc,03000h		;d1e1   ; 12288 bytes
	jr $+26		;d1e4   ; busca la cabecera y lee BC bytes en HL
lee_juego_bajo:		; 16128 bytes en 0x8000, que luego bajan a 0x0100
	ld hl,08000h		;d1e6   ; en 0x8000
	ld bc,03f00h		;d1e9   ; 16128 bytes
	jr $+18		;d1ec   ; busca la cabecera y lee BC bytes en HL
lee_juego_alto:		; 26624 bytes en 0x4000: el resto del programa
	ld hl,04000h		;d1ee   ; en 0x4000
	ld bc,06800h		;d1f1   ; 28672 bytes
	jr $+10		;d1f4   ; busca la cabecera y lee BC bytes en HL

; ----------------------------------------------------------------------
; DATOS restos_lee: Codigo que nadie llama: leeria 16384 bytes en 0x4000
;   0xd1f6..0xd1fe  (8 bytes)
DATA_restos_lee:
	defb 021h,000h,040h,001h,000h,040h,018h,000h	; d1f6  !.@..@..

; ======================================================================
; CODIGO 0xd1fe..0xd225  (39 bytes)
; ======================================================================


lee_bloque:		; Busca la cabecera y lee BC bytes en HL
	push hl			;d1fe   ; guarda HL mientras llama a la BIOS
	push bc			;d1ff   ; guarda BC mientras llama a la BIOS
	call 000e1h		;d200   ; BIOS TAPION - Reads the header block after turning the cassette motor on | TAPION: arranca la cinta y busca la cabecera
	pop bc			;d203   ; BC otra vez: TAPIN: lee un byte de la cinta
	pop hl			;d204   ; HL otra vez: TAPIN: lee un byte de la cinta
lee_bloque_1:
	push bc			;d205   ; guarda BC mientras llama a la BIOS
	push hl			;d206   ; guarda HL mientras llama a la BIOS
	call 000e4h		;d207   ; BIOS TAPIN - Reads data from the tape | TAPIN: lee un byte de la cinta
	pop hl			;d20a   ; HL otra vez, como en 0xD206
	ld (hl),a			;d20b   ; lo guarda donde apunta HL: TAPIN: lee un byte de la cinta
	pop bc			;d20c   ; BC otra vez, como en 0xD205
	inc hl			;d20d   ; HL al byte siguiente, para la proxima
	dec bc			;d20e   ; BC, una vuelta menos
	ld a,b			;d20f   ; queda algo en BC?
	or c			;d210   ; cero si los dos bytes de BC lo son
	jr nz,lee_bloque_1		;d211   ; no: atras, a 0xD205: TAPIN: lee un byte de la cinta
	ret			;d213   ; fin de lee_bloque
baja_el_juego:		; Copia a 0x0100 lo leido en 0x8000
	call pone_ram		;d214   ; RAM en la pagina 0
	ld hl,08000h		;d217   ; lo que se ha leido
	ld de,00100h		;d21a   ; su sitio
	ld bc,03f00h		;d21d   ; 16128 bytes
	ldir		;d220   ; copia lo que se ha leido en: su sitio
	jp pone_bios		;d222   ; la BIOS en la pagina 0

; ----------------------------------------------------------------------
; DATOS restos_motor: Codigo que nadie llama: enciende el motor de la cinta
;   0xd225..0xd22a  (5 bytes)
DATA_restos_motor:
	defb 03eh,008h,0d3h,0abh,0c9h	; d225

; ======================================================================
; CODIGO 0xd22a..0xd22f  (5 bytes)
; ======================================================================


para_motor:		; Apaga el motor de la cinta
	ld a,009h		;d22a   ; PC4 a uno: motor parado
	out (0abh),a		;d22c   ; al 8255
	ret			;d22e   ; fin de para_motor

; ----------------------------------------------------------------------
; DATOS restos_vdp: Codigo que nadie llama: escribe A en el registro 7 del
;   VDP, el color del borde
;   0xd22f..0xd236  (7 bytes)
DATA_restos_vdp:
	defb 0d3h,099h,03eh,087h,0d3h,099h,0c9h	; d22f

; ======================================================================
; CODIGO 0xd236..0xd260  (42 bytes)
; ======================================================================


pinta_pantalla:		; Pinta la pantalla de carga: dibujos y colores
	xor a			;d236   ; A a cero, para BDRCLR: borde negro
	ld (0f3ebh),a		;d237   ; BDRCLR: borde negro
	call 00062h		;d23a   ; BIOS CHGCLR - Changes the screen colors | CHGCLR: cambia los colores
	ld a,002h		;d23d   ; SCREEN 2
	call 0005fh		;d23f   ; BIOS CHGMOD - Switches to given screen mode | CHGMOD: cambia de pantalla
	call 00041h		;d242   ; BIOS DISSCR - Inhibits the screen display | DISSCR: apaga la pantalla mientras pinta
	ld hl,08000h		;d245   ; los dibujos de la pantalla
	ld de,00000h		;d248   ; el principio de la VRAM
	ld bc,01800h		;d24b   ; 6144 bytes
	call 0005ch		;d24e   ; BIOS LDIRVM - Block transfers to VRAM from memory | LDIRVM: a la VRAM
	ld hl,09800h		;d251   ; los colores, detras de los dibujos
	ld de,02000h		;d254   ; la tabla de colores de la VRAM
	ld bc,01800h		;d257   ; 6144 bytes
	call 0005ch		;d25a   ; BIOS LDIRVM - Block transfers to VRAM from memory | LDIRVM: de la memoria a la VRAM
	jp 00044h		;d25d   ; BIOS ENASCR - Displays the screen | ENASCR: enciende la pantalla

; ----------------------------------------------------------------------
; DATOS restos_dos: Lo que habia en la memoria al grabar: mensajes del
;   COMMAND.COM del MSX-DOS, y un BASIC MASTER
;   0xd260..0xd400  (416 bytes)
DATA_restos_dos:
	defb 074h,065h,06eh,074h,020h,06fh,066h,020h,064h,065h,073h,074h,069h,06eh,061h,074h	; d260  tent of destinat
	defb 069h,06fh,06eh,020h,06ch,06fh,073h,074h,020h,062h,065h,066h,06fh,072h,065h,020h	; d270  ion lost before 
	defb 063h,06fh,070h,079h,00dh,00ah,024h,046h,069h,06ch,065h,020h,063h,072h,065h,061h	; d280  copy..$File crea
	defb 074h,069h,06fh,06eh,020h,065h,072h,072h,06fh,072h,024h,057h,072h,069h,074h,065h	; d290  tion error$Write
	defb 020h,065h,072h,072h,06fh,072h,024h,049h,06eh,073h,075h,066h,066h,069h,063h,069h	; d2a0   error$Insuffici
	defb 065h,06eh,074h,020h,064h,069h,073h,06bh,020h,073h,070h,061h,063h,065h,024h,020h	; d2b0  ent disk space$ 
	defb 063h,06fh,070h,069h,065h,064h,024h,043h,075h,072h,072h,065h,06eh,074h,020h,064h	; d2c0  copied$Current d
	defb 061h,074h,065h,020h,069h,073h,020h,024h,049h,06eh,076h,061h,06ch,069h,064h,020h	; d2d0  ate is $Invalid 
	defb 064h,061h,074h,065h,024h,00dh,00ah,045h,06eh,074h,065h,072h,020h,06eh,065h,077h	; d2e0  date$..Enter new
	defb 020h,064h,061h,074h,065h,03ah,020h,024h,043h,075h,072h,072h,065h,06eh,074h,020h	; d2f0   date: $Current 
	defb 074h,069h,06dh,065h,020h,069h,073h,020h,024h,049h,06eh,076h,061h,06ch,069h,064h	; d300  time is $Invalid
	defb 020h,074h,069h,06dh,065h,024h,00dh,00ah,045h,06eh,074h,065h,072h,020h,06eh,065h	; d310   time$..Enter ne
	defb 077h,020h,074h,069h,06dh,065h,03ah,020h,024h,053h,075h,06eh,04dh,06fh,06eh,054h	; d320  w time: $SunMonT
	defb 075h,065h,057h,065h,064h,054h,068h,075h,046h,072h,069h,053h,061h,074h,043h,04fh	; d330  ueWedThuFriSatCO
	defb 04dh,042h,041h,054h,01bh,079h,035h,000h,01bh,078h,035h,000h,01bh,041h,000h,000h	; d340  MBAT.y5..x5..A..
	defb 080h,012h,062h,061h,073h,069h,063h,020h,063h,06ch,06fh,061h,064h,065h,072h,034h	; d350  ..basic cloader4
	defb 02eh,062h,061h,073h,00dh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d360  .bas............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d370  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d380  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d390  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d3a0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d3b0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d3c0  ................
	defb 000h,000h,00dh,00ch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d3d0  ................
	defb 000h,00dh,008h,063h,000h,000h,000h,000h,042h,041h,053h,049h,043h,020h,020h,020h	; d3e0  ...c....BASIC   
	defb 020h,020h,020h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d3f0     .............

; ----------------------------------------------------------------------
; DATOS ultimo_byte: El byte que falta para cerrar el bloque
;   0xd400..0xd401  (1 bytes)
DATA_ultimo_byte:
	defb 000h	; d400
