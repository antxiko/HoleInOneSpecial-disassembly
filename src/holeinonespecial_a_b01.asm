; ==========================================================================
; Hole in One Special - HAL Laboratory (1987) - MSX2 - MegaROM de 128 KB (ASCII 16 KB) - la otra version - banco 01
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x04000


; ======================================================================
; CODIGO 0x4000..0x40d8  (216 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== LAS ENTRADAS DE ESTE BANCO =====
; ----------------------------------------------------------------------
e_tarjeta:		; La tarjeta de un dia
	jp tarjeta		;4000
e_tarjeta_pinta:		; Nadie la usa desde fuera
	jp abre_tarjeta		;4003   ; apaga, pinta y enciende
e_clasificacion:		; La clasificacion del torneo
	jp ensena_clasificacion		;4006   ; apaga, pinta y enciende
e_reparte:		; Prepara el torneo
	jp reparte		;4009   ; sin perder el hoyo que tocaba
e_clasificacion_mueve:		; A: 7, centrada en el 1; 3, en el 2; 1 y 5, arriba y abajo
	jp mueve_clasificacion		;400c   ; sin perder el hoyo que tocaba
e_avanza_torneo:		; Los demas golfistas juegan un hoyo mas
	jp avanza_torneo		;400f   ; un hoyo, o el fin del dia
e_puesto:		; A = en que puesto va el que juega
	jp puesto		;4012   ; en que puesto va el que juega
e_quien_gana:		; Si hay empate en cabeza
	jp quien_gana		;4015   ; mira la cabeza de la clasificacion
e_presenta:		; Nadie la usa desde fuera
	jp presenta_dia		;4018   ; la pantalla de los nombres y de los palos
e_nombres:		; Los nombres y los palos
	jp dia_que_hace		;401b   ; 0, 1 o 2, segun el nivel. Aqui la tabla si va sumando

; ----------------------------------------------------------------------
; ===== LA PRESENTACION DEL DIA =====
; ----------------------------------------------------------------------
presenta_dia:		; La pantalla de los nombres y de los palos
	ld b,000h		;401e
	ld c,017h		;4020   ; R#23
	call 00047h		;4022   ; BIOS WRTVDP - Writes data in the VDP-register | WRTVDP
	xor a			;4025
	ld (0c0ebh),a		;4026   ; 0xC0EB la linea que se ve arriba
	call pinta_todo_negro_4233		;4029
	call pinta_todo_negro		;402c   ; 256 x 256 puntos
	call presenta_pinta		;402f   ; el juego, el nivel y el dia
	jp pinta_todo_negro_423E		;4032
presenta_pinta:		; El juego, el nivel y el dia
	ld de,0c43ah		;4035   ; 0xC43A donde se despliega una pantalla o un dibujo
	ld hl,05932h		;4038   ; la pantalla, comprimida en 0x59CC
	call desempaqueta		;403b   ; el primer byte dice de cuatro maneras cual
	ld hl,00100h		;403e
	ld de,0c43ah		;4041   ; 0xC43A donde se despliega una pantalla o un dibujo
	ld bc,01820h		;4044
	call vuelca		;4047   ; 32 x 24 casillas
	ld a,(0d07bh)		;404a   ; 0xD07B juego: 0 por golpes, 1 por hoyos, 2 a 5 torneo de 1 a 4 dias
	push af			;404d
	push af			;404e
	ld hl,04185h		;404f   ; STROKE, MATCH o el dia que toca
	call palabra_de_tabla		;4052   ; DE = la palabra A de la tabla HL
	pop af			;4055
	push de			;4056
	ld hl,0414ch		;4057
	call palabra_de_tabla		;405a   ; DE = la palabra A de la tabla HL
	pop hl			;405d
	call texto		;405e   ; DE
	pop af			;4061
	sub 003h		;4062   ; los torneos
	jr c,presenta_nivel		;4064   ; de que juego se trata
	add a,0d2h		;4066   ; los torneos llevan ademas el numero de dias
	ld hl,00209h		;4068   ; fila 2, columna 9
	call casilla_y_avanza		;406b   ; una casilla, y a la columna siguiente
presenta_nivel:		; De que juego se trata
	ld c,000h		;406e
	ld a,(0c0dch)		;4070   ; 0xC0DC jugadores y nivel: el bit 0, dos jugadores; el resto, el nivel
	cp 004h		;4073   ; ¿PRO?
	jr c,presenta_nivel_4079		;4075
	ld c,001h		;4077
presenta_nivel_4079:
	ld a,(0d07bh)		;4079   ; 0xD07B juego: 0 por golpes, 1 por hoyos, 2 a 5 torneo de 1 a 4 dias
	dec a			;407c
	jr nz,presenta_golpes		;407d   ; STROKE PLAY o lo que sea
	ld c,001h		;407f   ; por hoyos hay otros textos
presenta_golpes:		; STROKE PLAY o lo que sea
	ld a,c			;4081
	ld hl,04138h		;4082
	call palabra_de_tabla		;4085   ; DE = la palabra A de la tabla HL
	ld hl,0160dh		;4088
	call texto		;408b   ; DE
	ld a,(0d07bh)		;408e   ; 0xD07B juego: 0 por golpes, 1 por hoyos, 2 a 5 torneo de 1 a 4 dias
	sub 002h		;4091
	ld de,040f5h		;4093   ; GAME START
	jr c,presenta_empieza		;4096   ; GAME START o que dia empieza
	ld a,(0d326h)		;4098   ; 0xD326 el dia del torneo
	ld hl,040edh		;409b
	call palabra_de_tabla		;409e   ; DE = la palabra A de la tabla HL
presenta_empieza:		; GAME START o que dia empieza
	ld hl,00605h		;40a1
	call texto		;40a4   ; DE
	call 08016h		;40a7   ; b00 k_azar: un numero al azar
	ld a,(0c0dch)		;40aa   ; el nivel, por tres
	rrca			;40ad   ; acarreo si juegan dos
	ld l,a			;40ae
	ld h,000h		;40af
	ld d,h			;40b1
	ld e,l			;40b2
	add hl,hl			;40b3
	add hl,de			;40b4
	ld de,040e4h		;40b5
	add hl,de			;40b8
	ld c,000h		;40b9
	ld a,(0d31ah)		;40bb   ; la tabla lleva 70, 20 y 10 por ciento sueltos, y aqui se comparan como si fueran sumando: el segundo no sale nunca
	cp (hl)			;40be   ; hasta 70 de cada 100
	jr c,presenta_dia_que_hace		;40bf   ; sol, nube o lluvia
	inc hl			;40c1
	inc c			;40c2
	cp (hl)			;40c3
	jr c,presenta_dia_que_hace		;40c4   ; sol, nube o lluvia
	inc c			;40c6
presenta_dia_que_hace:		; Sol, nube o lluvia
	ld a,c			;40c7
	ld (0d67fh),a		;40c8   ; 0xD67F el dia que hace: 0, 1 o 2
	ld hl,040d8h		;40cb
	call palabra_de_tabla		;40ce   ; DE = la palabra A de la tabla HL
	ex de,hl			;40d1
	ld de,040deh		;40d2   ; la senal del dia
	jp texto		;40d5   ; DE

; ----------------------------------------------------------------------
; DATOS t_sitios_dia: Donde se senala el dia que hace
;   0x40d8..0x40de  (6 bytes)
DATA_t_sitios_dia:
	defb 016h,007h,018h,007h,01ah,007h	; 40d8

; ----------------------------------------------------------------------
; DATOS x_senal_dia: Las casillas de la senal
;   0x40de..0x40e4  (6 bytes)
DATA_x_senal_dia:
	defb 07eh,07fh,024h,07ch,07dh,024h	; 40de

; ----------------------------------------------------------------------
; DATOS t_dia_que_hace: Por nivel: 70, 20 y 10 por ciento; 60, 25 y 15; y 50,
;   30 y 20
;   0x40e4..0x40ed  (9 bytes)
DATA_t_dia_que_hace:
	defb 0b3h,033h,01ah,09ah,040h,026h,080h,04dh,033h	; 40e4  .3..@&.M3

; ----------------------------------------------------------------------
; DATOS t_empiezan: Donde esta cada texto de los dias
;   0x40ed..0x40f5  (8 bytes)
DATA_t_empiezan:
	defb 000h,041h,00eh,041h,01ch,041h,02ah,041h	; 40ed  .A.A.A*A

; ----------------------------------------------------------------------
; DATOS x_empiezan: GAME START, 1ST DAY START, 2ND, 3RD y 4TH
;   0x40f5..0x4138  (67 bytes)
DATA_x_empiezan:
	defb 047h,041h,04dh,045h,020h,053h,054h,041h,052h,054h,024h,031h,053h,054h,020h,044h	; 40f5  GAME START$1ST D
	defb 041h,059h,020h,053h,054h,041h,052h,054h,024h,032h,04eh,044h,020h,044h,041h,059h	; 4105  AY START$2ND DAY
	defb 020h,053h,054h,041h,052h,054h,024h,033h,052h,044h,020h,044h,041h,059h,020h,053h	; 4115   START$3RD DAY S
	defb 054h,041h,052h,054h,024h,034h,054h,048h,020h,044h,041h,059h,020h,053h,054h,041h	; 4125  TART$4TH DAY STA
	defb 052h,054h,024h	; 4135

; ----------------------------------------------------------------------
; DATOS x_niveles: Los textos del nivel, y donde estan
;   0x4138..0x414c  (20 bytes)
DATA_x_niveles:
	defb 03ch,041h,049h,041h,0d0h,09bh,0d3h,0d6h,021h,093h,094h,092h,08fh,08bh,085h,093h	; 4138  <AIA....!.......
	defb 024h,0d0h,021h,024h	; 4148

; ----------------------------------------------------------------------
; DATOS x_juegos: STROKE PLAY, MATCH PLAY y DAY TOURNAMENT, y donde estan
;   0x414c..0x4185  (57 bytes)
DATA_x_juegos:
	defb 058h,041h,066h,041h,073h,041h,073h,041h,073h,041h,073h,041h,021h,093h,094h,092h	; 414c  XAfAsAsAsAsA!...
	defb 08fh,08bh,085h,021h,090h,08ch,081h,099h,021h,024h,021h,08dh,081h,094h,083h,088h	; 415c  ...!....!$!.....
	defb 021h,090h,08ch,081h,099h,021h,024h,021h,0d1h,084h,081h,099h,021h,094h,08fh,095h	; 416c  !....!$!....!...
	defb 092h,08eh,081h,08dh,085h,08eh,094h,021h,024h	; 417c  .......!$

; ----------------------------------------------------------------------
; DATOS t_sitios_juego: Donde va cada uno
;   0x4185..0x4191  (12 bytes)
DATA_t_sitios_juego:
	defb 00ah,002h,00ah,002h,008h,002h,008h,002h,008h,002h,008h,002h	; 4185  ............

; ======================================================================
; CODIGO 0x4191..0x41cc  (59 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== LA CLASIFICACION =====
; ----------------------------------------------------------------------
ensena_clasificacion:		; Apaga, pinta y enciende
	call pinta_todo_negro_4233		;4191
	call pinta_todo_negro		;4194   ; 256 x 256 puntos
	call pinta_clasificacion		;4197   ; con el nivel y el juego
	jp pinta_todo_negro_423E		;419a
pinta_clasificacion:		; Con el nivel y el juego
	ld de,0c43ah		;419d   ; 0xC43A donde se despliega una pantalla o un dibujo
	ld hl,056efh		;41a0   ; la pantalla, en 0x5789
	call desempaqueta		;41a3   ; el primer byte dice de cuatro maneras cual
	ld hl,00100h		;41a6
	ld de,0c43ah		;41a9   ; 0xC43A donde se despliega una pantalla o un dibujo
	ld bc,01820h		;41ac
	call vuelca		;41af   ; b filas de C casillas, desde DE
	call titulo_torneo		;41b2   ; de cuantos dias
	call pinta_juego		;41b5   ; STROKE, MATCH o el dia
	jp pinta_nivel		;41b8   ; AVERAGE, EXPERT o PROFESSIONAL
titulo_torneo:		; De cuantos dias
	ld a,(0d07bh)		;41bb   ; 0xD07B juego: 0 por golpes, 1 por hoyos, 2 a 5 torneo de 1 a 4 dias
	sub 002h		;41be
	ld hl,041cch		;41c0
	call palabra_de_tabla		;41c3   ; DE = la palabra A de la tabla HL
	ld hl,01603h		;41c6
	jp texto		;41c9   ; DE

; ----------------------------------------------------------------------
; DATOS x_titulos: 1DAY TOURNAMENT a 4DAY TOURNAMENT, y donde estan
;   0x41cc..0x4214  (72 bytes)
DATA_x_titulos:
	defb 0d4h,041h,0e4h,041h,0f4h,041h,004h,042h,0d1h,084h,081h,099h,021h,094h,08fh,095h	; 41cc  .A.A.A.B....!...
	defb 092h,08eh,081h,08dh,085h,08eh,094h,024h,0d2h,084h,081h,099h,021h,094h,08fh,095h	; 41dc  .......$....!...
	defb 092h,08eh,081h,08dh,085h,08eh,094h,024h,0d3h,084h,081h,099h,021h,094h,08fh,095h	; 41ec  .......$....!...
	defb 092h,08eh,081h,08dh,085h,08eh,094h,024h,0d4h,084h,081h,099h,021h,094h,08fh,095h	; 41fc  .......$....!...
	defb 092h,08eh,081h,08dh,085h,08eh,094h,024h	; 420c  .......$

; ======================================================================
; CODIGO 0x4214..0x429d  (137 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== LA TARJETA =====
; ----------------------------------------------------------------------
abre_tarjeta:		; Apaga, pinta y enciende
	call pinta_todo_negro_4233		;4214
	call pinta_todo_negro		;4217   ; 256 x 256 puntos
	call pinta_tarjeta		;421a   ; los nombres, el campo y el dia
	jp pinta_todo_negro_423E		;421d
pinta_todo_negro:		; 256 x 256 puntos
	xor a			;4220   ; la hoja del campo
	ld (0cc3ah),a		;4221   ; 0xCC3A de que hoja salen las casillas: 0 el campo, 1 la golfista, 2 el marcador, 3 las letras
	ld bc,00100h		;4224   ; 256 puntos
	ld hl,00000h		;4227
	push bc			;422a
	push hl			;422b
	exx			;422c   ; cambia de registros
	pop hl			;422d
	pop bc			;422e
	xor a			;422f
	jp 08010h		;4230   ; b00 k_rellena: un rectangulo de un color
pinta_todo_negro_4233:
	ld a,(0f3e0h)		;4233   ; 0xF3E0 copia de R#1
	and 0bfh		;4236
pinta_todo_negro_4238:
	ld b,a			;4238
	ld c,001h		;4239
	jp 00047h		;423b   ; BIOS WRTVDP - Writes data in the VDP-register | WRTVDP
pinta_todo_negro_423E:
	ld a,(0f3e0h)		;423e   ; 0xF3E0 copia de R#1
	or 040h		;4241
	jr pinta_todo_negro_4238		;4243
pinta_tarjeta:		; Los nombres, el campo y el dia
	call pinta_la_tarjeta_vacia		;4245   ; la pantalla comprimida
	call pinta_juego		;4248   ; STROKE, MATCH o el dia
	call pinta_nivel		;424b   ; AVERAGE, EXPERT o PROFESSIONAL
	call pinta_los_nombres		;424e   ; en la tarjeta
	call pinta_el_par_del_campo		;4251   ; EAST o WEST, PAR 72
	ld a,(0d07bh)		;4254   ; 0xD07B juego: 0 por golpes, 1 por hoyos, 2 a 5 torneo de 1 a 4 dias
	and a			;4257   ; ¿por golpes?
	jr z,pinta_dia_que_hace		;4258   ; cuatro casillas
	dec a			;425a
	jr z,pinta_dia_que_hace		;425b   ; la senal del dia, solo el de hoy
	ld a,(0d326h)		;425d   ; 0xD326 el dia del torneo
	ld hl,0c000h		;4260   ; 0xC000 que dia ensena la tabla
	cp (hl)			;4263   ; es el dia de hoy?
	ret nz			;4264
pinta_dia_que_hace:		; Cuatro casillas
	ld a,(0d67fh)		;4265   ; 0xD67F el dia que hace: 0, 1 o 2
	ld hl,01617h		;4268
	ld c,0e0h		;426b   ; los dibujos del tiempo
	and a			;426d
	jr z,pinta_dia_que_hace_ya		;426e   ; dos arriba y dos abajo
	inc c			;4270
	inc c			;4271
	inc c			;4272
	inc c			;4273
	dec a			;4274
	jr z,pinta_dia_que_hace_ya		;4275   ; dos arriba y dos abajo
	inc c			;4277
	inc c			;4278
	inc c			;4279
	inc c			;427a
pinta_dia_que_hace_ya:		; Dos arriba y dos abajo
	ld a,c			;427b
	call casilla_y_avanza		;427c   ; una casilla, y a la columna siguiente
	inc a			;427f
	call casilla_y_avanza		;4280   ; una casilla, y a la columna siguiente
	dec l			;4283
	dec l			;4284
	inc h			;4285
	inc a			;4286
	call casilla_y_avanza		;4287   ; una casilla, y a la columna siguiente
	inc a			;428a
	jp casilla_y_avanza		;428b   ; una casilla, y a la columna siguiente
pinta_el_par_del_campo:		; EAST o WEST, PAR 72
	ld a,(0d07ch)		;428e   ; 0xD07C campo: 0 EAST, 1 WEST
	ld hl,0429dh		;4291   ; EAST o WEST
	call palabra_de_tabla		;4294   ; DE = la palabra A de la tabla HL
	ld hl,0160ah		;4297
	jp texto		;429a   ; DE

; ----------------------------------------------------------------------
; DATOS x_campos: Los dos campos, y donde estan
;   0x429d..0x42b7  (26 bytes)
DATA_x_campos:
	defb 0a1h,042h,0ach,042h,085h,081h,093h,094h,021h,090h,081h,092h,0d7h,0d2h,024h,097h	; 429d  .B.B....!.....$.
	defb 085h,093h,094h,021h,090h,081h,092h,0d7h,0d2h,024h	; 42ad  ...!.....$

; ======================================================================
; CODIGO 0x42b7..0x4318  (97 bytes)
; ======================================================================


pinta_los_nombres:		; En la tarjeta
	ld hl,01305h		;42b7
	ld de,0d07dh		;42ba   ; 0xD07D nombre del 1
	call pinta_diez_letras		;42bd   ; hasta un $
	ld a,(0c0dch)		;42c0   ; 0xC0DC jugadores y nivel: el bit 0, dos jugadores; el resto, el nivel
	rrca			;42c3   ; acarreo si juegan dos
	jr c,pinta_el_nombre_2		;42c4   ; si juega alguien
	ld a,(0d07bh)		;42c6   ; 0xD07B juego: 0 por golpes, 1 por hoyos, 2 a 5 torneo de 1 a 4 dias
	and a			;42c9   ; ¿por golpes?
	ret z			;42ca
pinta_el_nombre_2:		; Si juega alguien
	ld hl,01405h		;42cb
	ld de,0d08ch		;42ce   ; 0xD08C nombre del 2
pinta_diez_letras:		; Hasta un $
	ld b,00ah		;42d1
pinta_diez_letras_42D3:
	ld a,(de)			;42d3
	inc de			;42d4
	cp 024h		;42d5   ; un $ acaba el texto
	ret z			;42d7
	call casilla_y_avanza		;42d8   ; una casilla, y a la columna siguiente
	djnz pinta_diez_letras_42D3		;42db
	ret			;42dd
pinta_la_tarjeta_vacia:		; La pantalla comprimida
	ld de,0c43ah		;42de   ; 0xC43A donde se despliega una pantalla o un dibujo
	ld hl,057cah		;42e1   ; en 0x5864
	call desempaqueta		;42e4   ; el primer byte dice de cuatro maneras cual
	ld hl,00100h		;42e7
	ld de,0c43ah		;42ea   ; 0xC43A donde se despliega una pantalla o un dibujo
	ld bc,01820h		;42ed
vuelca:		; B filas de C casillas, desde DE
	push bc			;42f0
	ld b,c			;42f1
vuelca_casilla:		; Una casilla
	ld a,(de)			;42f2
	call 08013h		;42f3   ; b00 k_casilla: una casilla de la hoja
	inc de			;42f6
	inc l			;42f7
	djnz vuelca_casilla		;42f8   ; una casilla
	ld l,000h		;42fa
	inc h			;42fc
	pop bc			;42fd
	djnz vuelca		;42fe   ; b filas de C casillas, desde DE
	ret			;4300
pinta_nivel:		; AVERAGE, EXPERT o PROFESSIONAL
	ld a,(0c0dch)		;4301   ; 0xC0DC jugadores y nivel: el bit 0, dos jugadores; el resto, el nivel
	rrca			;4304   ; acarreo si juegan dos
	ld hl,04318h		;4305   ; el nivel
	call palabra_de_tabla		;4308   ; DE = la palabra A de la tabla HL
	ld hl,01709h		;430b
texto:		; DE: hasta un $
	ld a,(de)			;430e
	inc de			;430f
	cp 024h		;4310   ; un $ acaba el texto
	ret z			;4312
	call casilla_y_avanza		;4313   ; una casilla, y a la columna siguiente
	jr texto		;4316   ; DE

; ----------------------------------------------------------------------
; DATOS x_nivel: Los tres, y donde estan
;   0x4318..0x433a  (34 bytes)
DATA_x_nivel:
	defb 01eh,043h,026h,043h,02dh,043h,081h,096h,085h,092h,081h,087h,085h,024h,085h,098h	; 4318  .C&C-C.......$..
	defb 090h,085h,092h,094h,024h,090h,092h,08fh,086h,085h,093h,093h,089h,08fh,08eh,081h	; 4328  ....$...........
	defb 08ch,024h	; 4338

; ======================================================================
; CODIGO 0x433a..0x435a  (32 bytes)
; ======================================================================


pinta_juego:		; STROKE, MATCH o el dia
	ld hl,pinta_juego_ya		;433a
	push hl			;433d
	ld a,(0d07bh)		;433e   ; 0xD07B juego: 0 por golpes, 1 por hoyos, 2 a 5 torneo de 1 a 4 dias
	and a			;4341   ; ¿por golpes?
	jr z,dice_stroke		;4342   ; jugando por golpes
	dec a			;4344
	jr z,$+28		;4345
	ld a,(0c000h)		;4347   ; 0xC000 que dia ensena la tabla
	ld hl,0436ch		;434a   ; 1ST DAY...
	jp palabra_de_tabla		;434d   ; DE = la palabra A de la tabla HL
pinta_juego_ya:
	ld hl,00217h		;4350
	jp texto		;4353   ; DE
dice_stroke:		; Jugando por golpes
	ld de,0435ah		;4356
	ret			;4359

; ----------------------------------------------------------------------
; DATOS x_stroke: STROKE
;   0x435a..0x4361  (7 bytes)
DATA_x_stroke:
	defb 093h,094h,092h,08fh,08bh,085h,024h	; 435a

; ======================================================================
; CODIGO 0x4361..0x4365  (4 bytes)
; ======================================================================


dice_match:		; Jugando por hoyos
	ld de,04365h		;4361
	ret			;4364

; ----------------------------------------------------------------------
; DATOS x_match: MATCH
;   0x4365..0x436c  (7 bytes)
DATA_x_match:
	defb 021h,08dh,081h,094h,083h,088h,024h	; 4365

; ----------------------------------------------------------------------
; DATOS x_dias: 1ST DAY, 2ND DAY, 3RD DAY y 4TH DAY, y donde estan
;   0x436c..0x4390  (36 bytes)
DATA_x_dias:
	defb 074h,043h,07bh,043h,082h,043h,089h,043h,0d1h,014h,015h,084h,081h,099h,024h,0d2h	; 436c  tC{C.C.C......$.
	defb 016h,017h,084h,081h,099h,024h,0d3h,018h,019h,084h,081h,099h,024h,0d4h,01ah,01bh	; 437c  .....$......$...
	defb 084h,081h,099h,024h	; 438c

; ======================================================================
; CODIGO 0x4390..0x466c  (732 bytes)
; ======================================================================


casilla_y_avanza:		; Una casilla, y a la columna siguiente
	call 08013h		;4390   ; b00 k_casilla: una casilla de la hoja
	inc l			;4393
	ret			;4394

; ----------------------------------------------------------------------
; ===== LAS PANTALLAS, COMPRIMIDAS =====
; ----------------------------------------------------------------------
desempaqueta:		; El primer byte dice de cuatro maneras cual
	ld a,(hl)			;4395   ; 0: el byte con ciertos bits lleva la cuenta
	inc hl			;4396
	and a			;4397
	jr nz,desempaqueta_1		;4398   ; lo mismo, acabando de otra forma
	push de			;439a
	exx			;439b   ; cambia de registros
	pop de			;439c
	exx			;439d   ; cambia de registros
	ld c,(hl)			;439e
	inc hl			;439f
	ld b,(hl)			;43a0
	inc hl			;43a1
desempaqueta_0:		; Un byte con su cuenta dentro
	push bc			;43a2
	ld a,(hl)			;43a3
	and c			;43a4
	cp b			;43a5   ; lleva la cuenta dentro?
	jr nz,desempaqueta_0_uno_43C0		;43a6
	ld a,c			;43a8
	cpl			;43a9
	and (hl)			;43aa
	inc hl			;43ab
	bit 0,c		;43ac
	jr z,desempaqueta_0_43B1		;43ae
	rra			;43b0
desempaqueta_0_43B1:
	cp 002h		;43b1   ; de verdad, o es la orden de una letra?
	jr c,desempaqueta_dibujo		;43b3   ; una letra entera, ocho bytes, por si hiciera falta girarla
	inc a			;43b5
	ld b,a			;43b6
desempaqueta_0_uno:		; Tal cual
	ld a,(hl)			;43b7
desempaqueta_0_uno_43B8:
	ld (de),a			;43b8
	inc de			;43b9
	djnz desempaqueta_0_uno_43B8		;43ba
desempaqueta_0_uno_43BC:
	inc hl			;43bc
	pop bc			;43bd
	jr desempaqueta_0		;43be   ; un byte con su cuenta dentro
desempaqueta_0_uno_43C0:
	ld b,001h		;43c0
	jr desempaqueta_0_uno		;43c2   ; tal cual
desempaqueta_dibujo:		; Una letra entera, ocho bytes, por si hiciera falta girarla
	and a			;43c4
	jr nz,desempaqueta_dibujo_43CD		;43c5
	ld b,(hl)			;43c7
	inc b			;43c8
	jr nz,desempaqueta_dibujo_43CD		;43c9
	pop bc			;43cb   ; dos ceros: se acabo
	ret			;43cc
desempaqueta_dibujo_43CD:
	push hl			;43cd
	ld b,a			;43ce
	ld a,(hl)			;43cf
	exx			;43d0   ; cambia de registros
	ld l,a			;43d1
	ld h,000h		;43d2
	add hl,hl			;43d4   ; x2
	add hl,hl			;43d5   ; x4
	add hl,hl			;43d6   ; x8
	add hl,de			;43d7
	push hl			;43d8
	exx			;43d9   ; cambia de registros
	pop hl			;43da
	ld a,b			;43db
	and a			;43dc
	jr nz,desempaqueta_girado		;43dd   ; las ocho filas, giradas
	ld bc,00008h		;43df   ; ocho bytes
	ldir		;43e2   ; copiado
desempaqueta_dibujo_43E4:
	pop hl			;43e4
	jr desempaqueta_0_uno_43BC		;43e5
desempaqueta_girado:		; Las ocho filas, giradas
	ld c,008h		;43e7
desempaqueta_girado_43E9:
	push de			;43e9
	ld a,(hl)			;43ea
	ld b,008h		;43eb   ; ocho bits
desempaqueta_girado_43ED:
	rra			;43ed
	rl d		;43ee
	djnz desempaqueta_girado_43ED		;43f0
	ld a,d			;43f2
	pop de			;43f3
	ld (de),a			;43f4
	inc de			;43f5
	inc hl			;43f6
	dec c			;43f7
	jr nz,desempaqueta_girado_43E9		;43f8
	jr desempaqueta_dibujo_43E4		;43fa
desempaqueta_1:		; Lo mismo, acabando de otra forma
	dec a			;43fc
	jr nz,desempaqueta_2		;43fd   ; una marca, la cuenta y el byte
	ld c,(hl)			;43ff
	inc hl			;4400
	ld b,(hl)			;4401
	inc hl			;4402
desempaqueta_1_4403:
	push bc			;4403
	ld a,(hl)			;4404
	and c			;4405
	cp b			;4406
	jr nz,desempaqueta_1_4425		;4407
	inc hl			;4409
	cp (hl)			;440a
	jr nz,desempaqueta_1_440F		;440b
	pop bc			;440d
	ret			;440e
desempaqueta_1_440F:
	ld a,c			;440f
	cpl			;4410
	dec hl			;4411
	and (hl)			;4412
	inc hl			;4413
	bit 0,c		;4414
	jr z,desempaqueta_1_4419		;4416
	rra			;4418
desempaqueta_1_4419:
	add a,003h		;4419   ; tres como poco
	ld b,a			;441b
desempaqueta_1_441C:
	ld a,(hl)			;441c
desempaqueta_1_441D:
	ld (de),a			;441d
	inc de			;441e
	djnz desempaqueta_1_441D		;441f
	inc hl			;4421
	pop bc			;4422
	jr desempaqueta_1_4403		;4423
desempaqueta_1_4425:
	ld b,001h		;4425
	jr desempaqueta_1_441C		;4427
desempaqueta_2:		; Una marca, la cuenta y el byte
	dec a			;4429
	jr nz,desempaqueta_3		;442a   ; una marca, la cuenta y dos bytes que se alternan
	ld c,(hl)			;442c
	inc hl			;442d
desempaqueta_2_442E:
	ld a,(hl)			;442e
	cp c			;442f   ; es la marca?
	jr nz,desempaqueta_2_4440		;4430
	inc hl			;4432
	cp (hl)			;4433
	ret z			;4434
	ld b,(hl)			;4435
	inc b			;4436
	inc hl			;4437
	ld a,(hl)			;4438
desempaqueta_2_4439:
	ld (de),a			;4439
	inc de			;443a
	djnz desempaqueta_2_4439		;443b
	inc hl			;443d
	jr desempaqueta_2_442E		;443e
desempaqueta_2_4440:
	ld b,001h		;4440
	jr desempaqueta_2_4439		;4442
desempaqueta_3:		; Una marca, la cuenta y dos bytes que se alternan
	ld c,(hl)			;4444
	inc hl			;4445
desempaqueta_3_4446:
	ld a,(hl)			;4446
	cp c			;4447   ; es la marca?
	jr nz,desempaqueta_3_4461		;4448
	inc hl			;444a
	cp (hl)			;444b
	ret z			;444c
	push bc			;444d
	ld b,(hl)			;444e
	inc b			;444f
	inc hl			;4450
desempaqueta_3_4451:
	ld c,(hl)			;4451
	inc hl			;4452
	ld a,(hl)			;4453
desempaqueta_3_4454:
	push af			;4454
	ld a,c			;4455
	ld (de),a			;4456
	inc de			;4457
	pop af			;4458
	ld (de),a			;4459
	inc de			;445a
	djnz desempaqueta_3_4454		;445b
	pop bc			;445d
	inc hl			;445e
	jr desempaqueta_3_4446		;445f
desempaqueta_3_4461:
	push bc			;4461
	ld b,001h		;4462
	jr desempaqueta_3_4451		;4464

; ----------------------------------------------------------------------
; ===== LOS NUMEROS DE LA TARJETA =====
; ----------------------------------------------------------------------
tarjeta:
	ld a,(0d327h)		;4466   ; 0xD327 en el desempate
	and a			;4469   ; ¿no hay desempate?
	ret nz			;446a
	call abre_tarjeta		;446b   ; apaga, pinta y enciende
	xor a			;446e   ; los dos marcadores, a cero
	ld l,a			;446f
	ld h,l			;4470
	ld (0d0adh),a		;4471   ; 0xD0AD de quien es la ventaja
	ld (0d0b4h),a		;4474   ; 0xD0B4 hoyos ganados
	ld (0d0afh),a		;4477   ; 0xD0AF hoyos de ventaja
	ld (0d0a3h),hl		;447a   ; 0xD0A3 suma de los primeros nueve
	ld (0d0a5h),hl		;447d   ; 0xD0A5 suma de los segundos nueve
	ld a,(0d07bh)		;4480   ; 0xD07B juego: 0 por golpes, 1 por hoyos, 2 a 5 torneo de 1 a 4 dias
	dec a			;4483
	jr z,tarjeta_por_hoyos		;4484   ; por hoyos se cuenta de otra forma
	call pinta_pares		;4486   ; los 18
	ld a,(0c000h)		;4489   ; 0xC000 que dia ensena la tabla
	ld hl,0d326h		;448c   ; 0xD326 el dia del torneo
	cp (hl)			;448f   ; un dia que ya ha pasado: los 18
	jr z,tarjeta_golpes		;4490   ; jugando por golpes
	ld a,(0c0edh)		;4492   ; 0xC0ED el hoyo, de 0 a 17
	push af			;4495
	ld a,012h		;4496   ; ya van los 18
	ld (0c0edh),a		;4498   ; 0xC0ED el hoyo, de 0 a 17
	call tarjeta_golpes		;449b   ; jugando por golpes
	pop af			;449e
	ld (0c0edh),a		;449f   ; 0xC0ED el hoyo, de 0 a 17
	ret			;44a2
tarjeta_golpes:		; Jugando por golpes
	call pinta_handicaps		;44a3   ; los de los dos
	ld a,(0c0edh)		;44a6   ; 0xC0ED el hoyo, de 0 a 17
	and a			;44a9
	ret z			;44aa
	push af			;44ab
	ld hl,0c0edh		;44ac   ; 0xC0ED el hoyo, de 0 a 17
tarjeta_golpes_hoyo:		; Hacia atras, desde el ultimo jugado
	dec a			;44af
	ld (hl),a			;44b0
	push af			;44b1
	push hl			;44b2
	call pinta_hoyo_jugado		;44b3   ; lo que ha hecho cada uno
	pop hl			;44b6
	pop af			;44b7
	jr nz,tarjeta_golpes_hoyo		;44b8   ; hacia atras, desde el ultimo jugado
	pop af			;44ba
	ld (hl),a			;44bb
	cp 012h		;44bc   ; ya estan los 18?
	jp z,pinta_total		;44be   ; los 18: el total
	ret			;44c1
tarjeta_por_hoyos:		; Match play
	call ventaja_de_salida		;44c2   ; en match play el handicap son hoyos
	ld hl,0c000h		;44c5   ; 0xC000 que dia ensena la tabla
	ld (hl),000h		;44c8
	call pinta_pares		;44ca   ; los 18
	ld a,(0c0edh)		;44cd   ; 0xC0ED el hoyo, de 0 a 17
	and a			;44d0
	ret z			;44d1
	push af			;44d2
	dec a			;44d3
	ld b,a			;44d4
	inc b			;44d5
	ld c,000h		;44d6
tarjeta_por_hoyos_uno:		; Uno mas, hasta que alguien gane
	ld a,c			;44d8
	ld (0c0edh),a		;44d9   ; 0xC0ED el hoyo, de 0 a 17
	push bc			;44dc
	call pinta_hoyo_jugado		;44dd   ; lo que ha hecho cada uno
	pop bc			;44e0
	call ya_no_se_puede		;44e1   ; hoyos que quedan menos ventaja
	jp p,tarjeta_ganado		;44e4   ; ha dejado de haber hoyos bastantes?
	inc c			;44e7
	djnz tarjeta_por_hoyos_uno		;44e8   ; uno mas, hasta que alguien gane
	pop af			;44ea
	ld (0c0edh),a		;44eb   ; 0xC0ED el hoyo, de 0 a 17
	cp 012h		;44ee   ; ¿ya van los 18?
	jp z,pinta_total		;44f0   ; la suma menos el handicap
	ret			;44f3
tarjeta_ganado:		; Ya no se puede empatar
	pop af			;44f4
	jp pinta_resultado_hoyos		;44f5   ; 3 AND 2
ya_no_se_puede:		; Hoyos que quedan menos ventaja
	ld a,0eeh		;44f8   ; menos 18
	ld hl,0c0edh		;44fa   ; 0xC0ED el hoyo, de 0 a 17
	add a,(hl)			;44fd
	push af			;44fe
	ld hl,0d0b4h		;44ff   ; 0xD0B4 hoyos ganados
	add a,(hl)			;4502
	ex af,af'			;4503   ; aparta A
	pop af			;4504
	neg		;4505   ; en positivo
	ld (0d0aeh),a		;4507   ; 0xD0AE lo que ha sacado en el hoyo
	ex af,af'			;450a   ; aparta A
	ret			;450b
pinta_hoyo_jugado:		; Lo que ha hecho cada uno
	ld a,(0c0edh)		;450c   ; 0xC0ED el hoyo, de 0 a 17
	ld hl,0466ch		;450f
	call palabra_de_tabla		;4512   ; DE = la palabra A de la tabla HL
	ex de,hl			;4515
	ld a,(0d07bh)		;4516   ; 0xD07B juego: 0 por golpes, 1 por hoyos, 2 a 5 torneo de 1 a 4 dias
	dec a			;4519
	jr z,pinta_hoyo_ganado		;451a   ; por golpes
	push hl			;451c
	call golpes_del_1		;451d   ; en ese hoyo y ese dia
	call suma_del_1		;4520   ; al OUT o al IN
	call pinta_con_senal		;4523   ; por debajo del par lleva una flecha y por encima, otra
	pop hl			;4526   ; el del 2, cuatro columnas mas alla
	inc hl			;4527
	inc hl			;4528
	inc hl			;4529
	inc hl			;452a
	ld a,(0c0dch)		;452b   ; 0xC0DC jugadores y nivel: el bit 0, dos jugadores; el resto, el nivel
	rrca			;452e   ; acarreo si juegan dos
	call golpes_del_2		;452f   ; en ese hoyo y ese dia
	call suma_del_2		;4532   ; al OUT o al IN
	jr c,pinta_hoyo_2		;4535   ; y lo del 2
	ld a,(0d07bh)		;4537   ; 0xD07B juego: 0 por golpes, 1 por hoyos, 2 a 5 torneo de 1 a 4 dias
	cp 002h		;453a   ; ¿un torneo?
	jr c,pinta_sumas		;453c   ; OUT o IN
	ld a,(0d0aeh)		;453e   ; 0xD0AE lo que ha sacado en el hoyo
pinta_hoyo_2:		; Y lo del 2
	call pinta_con_senal		;4541   ; por debajo del par lleva una flecha y por encima, otra
pinta_sumas:		; OUT o IN
	ld hl,01009h		;4544
	ld de,0d0a3h		;4547   ; 0xD0A3 suma de los primeros nueve
	ld a,(0c0edh)		;454a   ; 0xC0ED el hoyo, de 0 a 17
	cp 009h		;454d   ; los nueve segundos
	jr c,pinta_sumas_4555		;454f
	ld hl,01017h		;4551
	inc de			;4554
pinta_sumas_4555:
	ld a,(de)			;4555
	push de			;4556
	push hl			;4557
	call dos_cifras		;4558   ; hasta 99, sin el cero de delante
	pop hl			;455b
	inc hl			;455c
	inc hl			;455d
	inc hl			;455e
	inc hl			;455f
	pop de			;4560
	inc de			;4561
	inc de			;4562
	ld a,(0c0dch)		;4563   ; 0xC0DC jugadores y nivel: el bit 0, dos jugadores; el resto, el nivel
	rrca			;4566   ; acarreo si juegan dos
	ld a,(de)			;4567
	jp c,dos_cifras		;4568   ; hasta 99, sin el cero de delante
	ld a,(0d07bh)		;456b   ; 0xD07B juego: 0 por golpes, 1 por hoyos, 2 a 5 torneo de 1 a 4 dias
	cp 002h		;456e   ; ¿un torneo?
	ld a,(de)			;4570
	jp nc,dos_cifras		;4571   ; hasta 99, sin el cero de delante
	ret			;4574
pinta_con_senal:		; Por debajo del par lleva una flecha y por encima, otra
	ld b,a			;4575
	push bc			;4576
	call par_del_hoyo		;4577   ; el del dia que se ensena
	pop bc			;457a
	sub b			;457b   ; lo que ha hecho menos el par
	ld a,0bfh		;457c   ; la senal de menos
	jp m,pinta_con_senal_4587		;457e
	ld a,020h		;4581   ; igual: un blanco
	jr z,pinta_con_senal_4587		;4583
	ld a,0beh		;4585   ; casilla 0xBE
pinta_con_senal_4587:
	call casilla_y_avanza		;4587   ; una casilla, y a la columna siguiente
	ld a,b			;458a
	jp dos_cifras		;458b   ; hasta 99, sin el cero de delante
pinta_hoyo_ganado:		; Como va la ventaja
	push hl			;458e
	call quien_gana_el_hoyo		;458f   ; 0 el 1, FF empate, 1 el 2
	ld (0d0aeh),a		;4592   ; 0xD0AE lo que ha sacado en el hoyo
	call cuenta_ventaja		;4595   ; un hoyo mas o uno menos
	and a			;4598
	jp m,pinta_hoyo_ganado_45A7		;4599
	jr z,pinta_hoyo_ganado_45A2		;459c
	inc hl			;459e
	inc hl			;459f
	inc hl			;45a0
	inc hl			;45a1
pinta_hoyo_ganado_45A2:
	ld a,0beh		;45a2
	call 08013h		;45a4   ; b00 k_casilla: una casilla de la hoja
pinta_hoyo_ganado_45A7:
	pop hl			;45a7
	inc hl			;45a8
	ld e,l			;45a9
	ld d,h			;45aa
	inc de			;45ab
	inc de			;45ac
	inc de			;45ad
	inc de			;45ae
	ld a,(0d0adh)		;45af   ; 0xD0AD de quien es la ventaja
	and a			;45b2
	push af			;45b3
	jr z,pinta_hoyo_ganado_45B7		;45b4
	ex de,hl			;45b6
pinta_hoyo_ganado_45B7:
	push de			;45b7
	ld a,(0d0b4h)		;45b8   ; 0xD0B4 hoyos ganados
	call dos_cifras		;45bb   ; hasta 99, sin el cero de delante
	pop hl			;45be
	xor a			;45bf
	call dos_cifras		;45c0   ; hasta 99, sin el cero de delante
	ld hl,01009h		;45c3
	ld de,0100dh		;45c6
	ld a,(0c0edh)		;45c9   ; 0xC0ED el hoyo, de 0 a 17
	cp 009h		;45cc
	jr c,pinta_hoyo_ganado_45D6		;45ce
	ld hl,01017h		;45d0
	ld de,0101bh		;45d3
pinta_hoyo_ganado_45D6:
	pop af			;45d6
	jr z,pinta_hoyo_ganado_45DA		;45d7
	ex de,hl			;45d9
pinta_hoyo_ganado_45DA:
	push de			;45da
	ld a,(0d0b4h)		;45db   ; 0xD0B4 hoyos ganados
	call dos_cifras		;45de   ; hasta 99, sin el cero de delante
	pop hl			;45e1
	xor a			;45e2
	jp dos_cifras		;45e3   ; hasta 99, sin el cero de delante
quien_gana_el_hoyo:		; 0 el 1, FF empate, 1 el 2
	call golpes_del_2		;45e6   ; en ese hoyo y ese dia
	ld b,a			;45e9
	push bc			;45ea
	call golpes_del_1		;45eb   ; en ese hoyo y ese dia
	pop bc			;45ee
	cp b			;45ef
	ld a,0ffh		;45f0   ; empate
	ret z			;45f2
	inc a			;45f3
	ret c			;45f4
	inc a			;45f5
	ret			;45f6
suma_del_2:		; Al OUT o al IN
	push af			;45f7
	push hl			;45f8
	ld hl,0d0a5h		;45f9   ; 0xD0A5 suma de los segundos nueve
	jr suma_del_1_4603		;45fc
suma_del_1:		; Al OUT o al IN
	push af			;45fe
	push hl			;45ff
	ld hl,0d0a3h		;4600   ; 0xD0A3 suma de los primeros nueve
suma_del_1_4603:
	ld a,(0c0edh)		;4603   ; 0xC0ED el hoyo, de 0 a 17
	cp 009h		;4606   ; OUT o IN?
	jr c,suma_del_1_460B		;4608
	inc hl			;460a
suma_del_1_460B:
	ld a,(0d0aeh)		;460b   ; 0xD0AE lo que ha sacado en el hoyo
	add a,(hl)			;460e
	ld (hl),a			;460f
	pop hl			;4610
	pop af			;4611
	ret			;4612
par_del_hoyo:		; El del dia que se ensena
	push af			;4613
	push bc			;4614
	push hl			;4615
	ld hl,0c091h		;4616   ; 0xC091 el par de los 18 hoyos, cuatro veces
	jr golpes_del_dia		;4619   ; 18 por dia
golpes_del_1:		; En ese hoyo y ese dia
	push af			;461b
	push bc			;461c
	push hl			;461d
	ld hl,0c001h		;461e   ; 0xC001 golpes del 1: cuatro dias de 18 hoyos
golpes_del_dia:		; 18 por dia
	ld de,00012h		;4621   ; 18 hoyos por dia
	ld a,(0c000h)		;4624   ; 0xC000 que dia ensena la tabla
	ld b,a			;4627
	and a			;4628   ; ¿el primer dia?
	jr z,golpes_del_dia_462E		;4629
golpes_del_dia_462B:
	add hl,de			;462b
	djnz golpes_del_dia_462B		;462c
golpes_del_dia_462E:
	ld a,(0c0edh)		;462e   ; 0xC0ED el hoyo, de 0 a 17
	ld e,a			;4631
	ld d,000h		;4632
	add hl,de			;4634
	ex de,hl			;4635
	pop hl			;4636
	pop bc			;4637
	pop af			;4638
	ld a,(de)			;4639
	ld (0d0aeh),a		;463a   ; 0xD0AE lo que ha sacado en el hoyo
	ret			;463d
golpes_del_2:		; En ese hoyo y ese dia
	push af			;463e
	push bc			;463f
	push hl			;4640
	ld hl,0c049h		;4641   ; 0xC049 golpes del 2: cuatro dias de 18 hoyos
	jr golpes_del_dia		;4644   ; 18 por dia
cuenta_ventaja:		; Un hoyo mas o uno menos
	push af			;4646
	push bc			;4647
	push hl			;4648
	ld c,001h		;4649
	ld a,(0d0aeh)		;464b   ; 0xD0AE lo que ha sacado en el hoyo
	and a			;464e
	jp m,cuenta_ventaja_4668		;464f
	dec a			;4652
	jr nz,cuenta_ventaja_4656		;4653
	inc a			;4655
cuenta_ventaja_4656:
	ld hl,0d0afh		;4656   ; 0xD0AF hoyos de ventaja
	add a,(hl)			;4659
	ld (hl),a			;465a
	jp p,cuenta_ventaja_4661		;465b
	neg		;465e   ; en positivo
	dec c			;4660
cuenta_ventaja_4661:
	ld (0d0b4h),a		;4661   ; 0xD0B4 hoyos ganados
	ld a,c			;4664
	ld (0d0adh),a		;4665   ; 0xD0AD de quien es la ventaja
cuenta_ventaja_4668:
	pop hl			;4668
	pop bc			;4669
	pop af			;466a
	ret			;466b

; ----------------------------------------------------------------------
; DATOS t_sitios_golpes: Fila y columna de cada hoyo
;   0x466c..0x4690  (36 bytes)
DATA_t_sitios_golpes:
	defb 008h,006h,008h,007h,008h,008h,008h,009h,008h,00ah,008h,00bh,008h,00ch,008h,00dh	; 466c  ................
	defb 008h,00eh,016h,006h,016h,007h,016h,008h,016h,009h,016h,00ah,016h,00bh,016h,00ch	; 467c  ................
	defb 016h,00dh,016h,00eh	; 468c

; ======================================================================
; CODIGO 0x4690..0x46db  (75 bytes)
; ======================================================================


pinta_pares:		; Los 18
	ld b,012h		;4690   ; 18
	ld a,(0c0edh)		;4692   ; 0xC0ED el hoyo, de 0 a 17
	push af			;4695
	call pinta_pares_uno		;4696   ; el numero del hoyo y su par
	pop af			;4699
	ld (0c0edh),a		;469a   ; 0xC0ED el hoyo, de 0 a 17
	ret			;469d
pinta_pares_uno:		; El numero del hoyo y su par
	push bc			;469e
	ld a,b			;469f
	dec a			;46a0
	ld (0c0edh),a		;46a1   ; 0xC0ED el hoyo, de 0 a 17
	push af			;46a4
	call par_para_pintar		;46a5   ; y lo apunta
	pop af			;46a8
	push af			;46a9
	ld hl,046dbh		;46aa
	call palabra_de_tabla		;46ad   ; DE = la palabra A de la tabla HL
	ex de,hl			;46b0
	pop af			;46b1
	inc a			;46b2
	call dos_cifras		;46b3   ; hasta 99, sin el cero de delante
	call pinta_raya		;46b6   ; la raya entre columnas
	ld a,(0d0b0h)		;46b9
	or 030h		;46bc   ; la cifra
	call casilla_y_avanza		;46be   ; una casilla, y a la columna siguiente
	call pinta_hueco		;46c1   ; dos blancos
	call pinta_hueco		;46c4   ; dos blancos
	pop bc			;46c7
	djnz pinta_pares_uno		;46c8   ; el numero del hoyo y su par
	ret			;46ca
pinta_hueco:		; Dos blancos
	call pinta_raya		;46cb   ; la raya entre columnas
	ld a,020h		;46ce   ; casilla 0x20
	call casilla_y_avanza		;46d0   ; una casilla, y a la columna siguiente
	inc hl			;46d3
	inc hl			;46d4
	ret			;46d5
pinta_raya:		; La raya entre columnas
	ld a,060h		;46d6   ; la raya
	jp casilla_y_avanza		;46d8   ; una casilla, y a la columna siguiente

; ----------------------------------------------------------------------
; DATOS t_sitios_pares: Fila y columna del par de cada hoyo
;   0x46db..0x46ff  (36 bytes)
DATA_t_sitios_pares:
	defb 003h,006h,003h,007h,003h,008h,003h,009h,003h,00ah,003h,00bh,003h,00ch,003h,00dh	; 46db  ................
	defb 003h,00eh,011h,006h,011h,007h,011h,008h,011h,009h,011h,00ah,011h,00bh,011h,00ch	; 46eb  ................
	defb 011h,00dh,011h,00eh	; 46fb

; ======================================================================
; CODIGO 0x46ff..0x47a3  (164 bytes)
; ======================================================================


par_para_pintar:		; Y lo apunta
	call par_del_hoyo		;46ff   ; el del dia que se ensena
	ld (0d0b0h),a		;4702
	ret			;4705
dos_cifras:		; Hasta 99, sin el cero de delante
	cp 064h		;4706   ; 99 como mucho
	jr c,dos_cifras_470C		;4708
	ld a,063h		;470a
dos_cifras_470C:
	ld d,000h		;470c
	ld e,00ah		;470e   ; las decenas
	call una_cifra		;4710   ; restando
	inc d			;4713
	ld e,001h		;4714   ; las unidades
una_cifra:		; Restando
	ld b,02fh		;4716
una_cifra_4718:
	inc b			;4718
	sub e			;4719   ; cuantas veces cabe
	jr nc,una_cifra_4718		;471a
	add a,e			;471c
	push af			;471d
	ld a,b			;471e
	cp 030h		;471f   ; un cero?
	jr nz,una_cifra_472A		;4721
	inc d			;4723
	dec d			;4724
	jr nz,una_cifra_472A		;4725
	ld a,020h		;4727   ; casilla 0x20
	dec d			;4729
una_cifra_472A:
	inc d			;472a
	call casilla_y_avanza		;472b   ; una casilla, y a la columna siguiente
	pop af			;472e
	ret			;472f
palabra_de_tabla:		; DE = la palabra A de la tabla HL
	add a,a			;4730   ; x2
	ld e,a			;4731
	ld d,000h		;4732
	add hl,de			;4734
	ld e,(hl)			;4735
	inc hl			;4736
	ld d,(hl)			;4737
	ret			;4738
ventaja_de_salida:		; En match play el handicap son hoyos
	call pinta_handicaps		;4739   ; los de los dos
	ld b,001h		;473c
	ld a,(0d0abh)		;473e   ; 0xD0AB handicap del 1
	ld c,a			;4741
	ld a,(0d0ach)		;4742   ; 0xD0AC handicap del 2
	sub c			;4745
	jp m,ventaja_de_salida_474A		;4746
	dec b			;4749
ventaja_de_salida_474A:
	ld (0d0afh),a		;474a   ; 0xD0AF hoyos de ventaja
	ld a,b			;474d
	ld (0d0adh),a		;474e   ; 0xD0AD de quien es la ventaja
	ret			;4751
pinta_handicaps:		; Los de los dos
	ld a,(0d0abh)		;4752   ; 0xD0AB handicap del 1
	ld hl,01217h		;4755
	call dos_cifras		;4758   ; hasta 99, sin el cero de delante
	ld a,(0d07bh)		;475b   ; 0xD07B juego: 0 por golpes, 1 por hoyos, 2 a 5 torneo de 1 a 4 dias
	and a			;475e   ; ¿por golpes?
	jr nz,pinta_handicaps_4766		;475f
	ld a,(0c0dch)		;4761   ; 0xC0DC jugadores y nivel: el bit 0, dos jugadores; el resto, el nivel
	rrca			;4764   ; acarreo si juegan dos
	ret nc			;4765
pinta_handicaps_4766:
	ld a,(0d0ach)		;4766   ; 0xD0AC handicap del 2
	ld hl,0121bh		;4769
	jp dos_cifras		;476c   ; hasta 99, sin el cero de delante
pinta_resultado_hoyos:		; 3 AND 2: tres de ventaja y dos por jugar
	ld a,(0d0adh)		;476f   ; 0xD0AD de quien es la ventaja
	ld hl,01417h		;4772
	and a			;4775
	push af			;4776
	ld a,(0d0b4h)		;4777   ; 0xD0B4 hoyos ganados
	jr z,pinta_resultado_hoyos_477F		;477a
	ld hl,0141bh		;477c
pinta_resultado_hoyos_477F:
	push hl			;477f
	call dos_cifras		;4780   ; hasta 99, sin el cero de delante
	ld hl,01412h		;4783
	ld de,047a3h		;4786   ; AND
	call texto_corto		;4789   ; hasta un $
	ld a,(0d0aeh)		;478c   ; 0xD0AE lo que ha sacado en el hoyo
	dec a			;478f
	pop hl			;4790
	call dos_cifras		;4791   ; hasta 99, sin el cero de delante
	pop af			;4794
	ld hl,01317h		;4795
	jr z,pinta_resultado_hoyos_479D		;4798
	ld hl,0131bh		;479a
pinta_resultado_hoyos_479D:
	ld a,(0d0b4h)		;479d   ; 0xD0B4 hoyos ganados
	jp dos_cifras		;47a0   ; hasta 99, sin el cero de delante

; ----------------------------------------------------------------------
; DATOS x_and: AND
;   0x47a3..0x47a7  (4 bytes)
DATA_x_and:
	defb 0c8h,0c9h,0cah,024h	; 47a3

; ======================================================================
; CODIGO 0x47a7..0x4c7e  (1239 bytes)
; ======================================================================


texto_corto:		; Hasta un $
	ld a,(de)			;47a7
	cp 024h		;47a8   ; un $ acaba el texto
	ret z			;47aa
	inc de			;47ab
	call casilla_y_avanza		;47ac   ; una casilla, y a la columna siguiente
	jr texto_corto		;47af   ; hasta un $
pinta_total:		; La suma menos el handicap
	ld de,00000h		;47b1
	ld hl,00000h		;47b4
	ld a,(0d0a3h)		;47b7   ; 0xD0A3 suma de los primeros nueve
	ld e,a			;47ba
	ld a,(0d0a4h)		;47bb
	ld l,a			;47be
	add hl,de			;47bf   ; los dos nueves
	ld a,(0d0abh)		;47c0   ; 0xD0AB handicap del 1
	neg		;47c3   ; en positivo
	call con_signo		;47c5   ; DE = A
	add hl,de			;47c8
	ld (0d0a7h),hl		;47c9
	ld a,003h		;47cc   ; tres cifras
	ld de,01316h		;47ce
	call pinta_numero		;47d1   ; a cifras, HL
	ld a,(0c0dch)		;47d4   ; 0xC0DC jugadores y nivel: el bit 0, dos jugadores; el resto, el nivel
	rrca			;47d7   ; acarreo si juegan dos
	jr c,pinta_total_2		;47d8   ; el del 2
	ld a,(0d07bh)		;47da   ; 0xD07B juego: 0 por golpes, 1 por hoyos, 2 a 5 torneo de 1 a 4 dias
	cp 002h		;47dd   ; ¿un torneo?
	ret c			;47df
pinta_total_2:		; El del 2
	ld de,00000h		;47e0
	ld hl,00000h		;47e3
	ld a,(0d0a5h)		;47e6   ; 0xD0A5 suma de los segundos nueve
	ld e,a			;47e9
	ld a,(0d0a6h)		;47ea
	ld l,a			;47ed
	add hl,de			;47ee
	ld a,(0d0ach)		;47ef   ; 0xD0AC handicap del 2
	neg		;47f2   ; en positivo
	call con_signo		;47f4   ; DE = A
	add hl,de			;47f7
	ld (0d0a9h),hl		;47f8
	ld a,003h		;47fb
	ld de,0131ah		;47fd
pinta_numero:		; A cifras, HL
	push de			;4800
	exx			;4801   ; cambia de registros
	pop hl			;4802
	exx			;4803   ; cambia de registros
	ld c,000h		;4804
	dec a			;4806
	jr z,pinta_numero_482A		;4807
	dec a			;4809
	jr z,pinta_numero_4824		;480a
	dec a			;480c
	jr z,pinta_numero_481E		;480d
	dec a			;480f
	jr z,pinta_numero_4818		;4810
	ld de,02710h		;4812
	call cifra_larga		;4815   ; restando, con 16 bits
pinta_numero_4818:
	ld de,003e8h		;4818   ; los millares
	call cifra_larga		;481b   ; restando, con 16 bits
pinta_numero_481E:
	ld de,00064h		;481e   ; las centenas
	call cifra_larga		;4821   ; restando, con 16 bits
pinta_numero_4824:
	ld de,0000ah		;4824
	call cifra_larga		;4827   ; restando, con 16 bits
pinta_numero_482A:
	ld de,00001h		;482a
	ld c,001h		;482d
cifra_larga:		; Restando, con 16 bits
	xor a			;482f
cifra_larga_4830:
	sbc hl,de		;4830
	inc a			;4832
	jr nc,cifra_larga_4830		;4833
	add hl,de			;4835
	dec a			;4836
	jr z,cifra_larga_483A		;4837
	inc c			;4839
cifra_larga_483A:
	inc c			;483a
	dec c			;483b
	jr nz,cifra_larga_4842		;483c
	ld a,020h		;483e   ; un blanco
	jr cifra_larga_4844		;4840
cifra_larga_4842:
	add a,030h		;4842   ; la cifra
cifra_larga_4844:
	push bc			;4844
	push hl			;4845
	exx			;4846   ; cambia de registros
	call casilla_y_avanza		;4847   ; una casilla, y a la columna siguiente
	exx			;484a   ; cambia de registros
	pop hl			;484b
	pop bc			;484c
	ret			;484d
con_signo:		; DE = A
	ld e,a			;484e
	ld d,000h		;484f
	and a			;4851
	ret p			;4852
	dec d			;4853
	ret			;4854

; ----------------------------------------------------------------------
; ===== EL TORNEO: CIEN GOLFISTAS =====
; ----------------------------------------------------------------------
puesto:		; En que puesto va el que juega
	push bc			;4855
	push de			;4856
	push hl			;4857
	ld a,(0c0ddh)		;4858   ; 100 es el 1 y 101 el 2
	and a			;485b   ; ¿juega el 1?
	ld a,064h		;485c   ; el 1
	jr z,puesto_4861		;485e
	inc a			;4860
puesto_4861:
	call puesto_de		;4861   ; a
	pop hl			;4864
	pop de			;4865
	pop bc			;4866
	ret			;4867
reparte:		; Sin perder el hoyo que tocaba
	ld a,(0c0edh)		;4868   ; 0xC0ED el hoyo, de 0 a 17
	push af			;486b
	call reparte_ya		;486c   ; niveles, salidas y dias buenos
	pop af			;486f
	ld (0c0edh),a		;4870   ; 0xC0ED el hoyo, de 0 a 17
	ret			;4873
reparte_ya:		; Niveles, salidas y dias buenos
	ld a,064h		;4874   ; 101 golfistas y los dos de casa
	ld (0d180h),a		;4876   ; 0xD180 cuantos golfistas, menos uno
	ld hl,00000h		;4879
	ld (0d0a7h),hl		;487c
	ld (0d0a9h),hl		;487f
	ld a,(0fc9eh)		;4882   ; 0xFC9E JIFFY, de semilla del azar
	ld (0d31ah),a		;4885   ; los diez primeros de la lista valen 9; los diez siguientes, 8... y los diez ultimos, 0
	ld a,009h		;4888   ; los mejores
	ld hl,0d2b4h		;488a   ; 0xD2B4 lo bueno que es cada golfista, de 9 a 0
reparte_nivel:		; Diez de cada
	ld b,00ah		;488d   ; diez de cada nivel
reparte_nivel_488F:
	ld (hl),a			;488f
	inc hl			;4890
	djnz reparte_nivel_488F		;4891
	dec a			;4893
	jp p,reparte_nivel		;4894   ; diez de cada
	ld hl,0d119h		;4897   ; el orden de salida, barajado
	ld de,0d11ah		;489a   ; 0xD11A en que orden salen los golfistas
	ld b,065h		;489d   ; 101
reparte_nivel_489F:
	ld a,b			;489f
	dec a			;48a0
	ld (hl),a			;48a1
	ld (de),a			;48a2
	dec hl			;48a3
	inc de			;48a4
	djnz reparte_nivel_489F		;48a5
	ld b,096h		;48a7   ; 150 cambios
reparte_nivel_48A9:
	call un_golfista_al_azar		;48a9   ; uno de los cien
	ex de,hl			;48ac
	call un_golfista_al_azar		;48ad   ; uno de los cien
	ld a,(de)			;48b0
	ld c,(hl)			;48b1
	ld (hl),a			;48b2
	ld a,c			;48b3
	ld (de),a			;48b4
	djnz reparte_nivel_48A9		;48b5
	ld a,(0d17fh)		;48b7   ; 0xD17F que golfista lleva el ordenador
	ld hl,0d11bh		;48ba
	ld d,h			;48bd
	ld e,l			;48be
reparte_nivel_48BF:
	cp (hl)			;48bf   ; el que lleva el ordenador no sale dos veces
	jr z,reparte_nivel_48C5		;48c0
	inc hl			;48c2
	jr reparte_nivel_48BF		;48c3
reparte_nivel_48C5:
	ld a,(de)			;48c5
	ld c,(hl)			;48c6
	ld (hl),a			;48c7
	ld a,065h		;48c8   ; su sitio, para el 2
	ld (de),a			;48ca
	ld a,c			;48cb
	ld hl,0d0b5h		;48cc   ; 0xD0B5 la clasificacion: que golfista va en cada puesto
reparte_nivel_48CF:
	cp (hl)			;48cf
	jr z,reparte_nivel_48D5		;48d0
	inc hl			;48d2
	jr reparte_nivel_48CF		;48d3
reparte_nivel_48D5:
	ld (hl),065h		;48d5   ; y al reves
	call hoy_a_cero		;48d7   ; 204 bytes
	ld hl,0dc72h		;48da   ; 0xDC72 el total de cada golfista
	ld de,0dc73h		;48dd
	ld bc,000cbh		;48e0
	ld (hl),000h		;48e3   ; a cero
	ldir		;48e5   ; y los demas
	ld a,(0d0abh)		;48e7   ; 0xD0AB handicap del 1
	call con_signo		;48ea   ; DE = A
	ld hl,(0dd3ah)		;48ed   ; 0xDD3A el total del 1, sin el handicap
	sbc hl,de		;48f0
	ld (0dd3ah),hl		;48f2   ; 0xDD3A el total del 1, sin el handicap
	ld a,(0d0ach)		;48f5   ; 0xD0AC handicap del 2
	call con_signo		;48f8   ; DE = A
	ld hl,(0dd3ch)		;48fb   ; 0xDD3C el total del 2, sin el handicap
	sbc hl,de		;48fe
	ld (0dd3ch),hl		;4900   ; 0xDD3C el total del 2, sin el handicap
	ld b,064h		;4903   ; el dia que tiene cada uno, de 0 a 7
	ld hl,0d250h		;4905   ; 0xD250 el dia que tiene cada golfista, al azar de 0 a 7
reparte_nivel_4908:
	call 08016h		;4908   ; b00 k_azar: un numero al azar
	and 007h		;490b   ; de 0 a 7
	ld (hl),a			;490d
	inc hl			;490e
	djnz reparte_nivel_4908		;490f
juegan_los_de_delante:		; Tres hoyos
	xor a			;4911
	ld (0d318h),a		;4912   ; 0xD318 el par del hoyo, menos 4
	ld hl,0c0edh		;4915   ; 0xC0ED el hoyo, de 0 a 17
	ld (hl),0fdh		;4918   ; los que salen antes llevan ya tres hoyos
juegan_los_de_delante_491A:
	push hl			;491a
	call juegan_un_hoyo		;491b   ; los golfistas del ordenador
	pop hl			;491e
	inc (hl)			;491f
	jr nz,juegan_los_de_delante_491A		;4920
	jp ordena		;4922   ; la clasificacion, de menos a mas
juegan_un_hoyo:		; Los golfistas del ordenador
	ld a,(0d327h)		;4925   ; 0xD327 en el desempate
	and a			;4928   ; ¿no hay desempate?
	ret nz			;4929
	ld a,(0c0edh)		;492a   ; no en el desempate
	ld (0d319h),a		;492d   ; 0xD319 el hoyo que se reparte
	call golpes_del_que_juega		;4930   ; contra el par, o acarreo si aun no ha llegado
	ld a,(0d180h)		;4933   ; 0xD180 cuantos golfistas, menos uno
	add a,001h		;4936
	ld b,a			;4938
	ld c,000h		;4939
	ld ix,0d11ah		;493b   ; 0xD11A en que orden salen los golfistas
juega_uno:		; Saca un numero al azar
	push bc			;493f
	ld a,(ix+000h)		;4940
	cp 064h		;4943
	jr nc,juega_uno_de_casa		;4945   ; el 1 o el 2
	ld a,c			;4947
	ld c,000h		;4948
juega_uno_494A:
	sub 009h		;494a   ; nueve por hoyo: el hoyo en el que va cada grupo
	jr c,juega_uno_4951		;494c
	inc c			;494e
	jr juega_uno_494A		;494f
juega_uno_4951:
	ld a,(0d319h)		;4951   ; 0xD319 el hoyo que se reparte
	add a,c			;4954
	cp 012h		;4955   ; aun no ha llegado, o ya ha acabado
	jr nc,juega_uno_49B4		;4957   ; que par es: tres tablas
	ld hl,04c7eh		;4959
	ld a,(0d318h)		;495c   ; 0xD318 el par del hoyo, menos 4
	and a			;495f
	jp m,juega_uno_4969		;4960
	jr z,juega_uno_4967		;4963
	inc hl			;4965
	inc hl			;4966
juega_uno_4967:
	inc hl			;4967
	inc hl			;4968
juega_uno_4969:
	ld e,(hl)			;4969
	inc hl			;496a
	ld d,(hl)			;496b
	call 08016h		;496c   ; el azar, menos el dia que tiene
	ld c,(ix+000h)		;496f
	ld b,000h		;4972
	ld hl,0d250h		;4974   ; 0xD250 el dia que tiene cada golfista, al azar de 0 a 7
	add hl,bc			;4977
	sub (hl)			;4978   ; un dia bueno le quita numero
	jr nc,juega_uno_497C		;4979
	xor a			;497b
juega_uno_497C:
	ld hl,0d2b4h		;497c   ; 0xD2B4 lo bueno que es cada golfista, de 9 a 0
	add hl,bc			;497f
	add a,(hl)			;4980   ; mas lo bueno que es
	jr nc,juega_uno_4985		;4981
	ld a,0ffh		;4983   ; 255 como mucho
juega_uno_4985:
	ld hl,0dba6h		;4985   ; 0xDBA6 lo de cada golfista hoy
	add hl,bc			;4988
	add hl,bc			;4989
	ex de,hl			;498a
juega_uno_498B:
	cp (hl)			;498b   ; busca en la tabla cuantos golpes saca
	inc hl			;498c
	jr z,juega_uno_4994		;498d
	jr c,juega_uno_4994		;498f
	inc hl			;4991
	jr juega_uno_498B		;4992
juega_uno_4994:
	ld c,(hl)			;4994
	inc c			;4995
	dec c			;4996
	ld b,000h		;4997
	jp p,juega_uno_499D		;4999
	dec b			;499c
juega_uno_499D:
	ex de,hl			;499d
	ld e,(hl)			;499e
	inc hl			;499f   ; lo suma a lo de hoy
	ld d,(hl)			;49a0
	ex de,hl			;49a1
	add hl,bc			;49a2
	ex de,hl			;49a3
	ld (hl),d			;49a4
	dec hl			;49a5
	ld (hl),e			;49a6
	ld de,000cch		;49a7   ; el total, 204 bytes mas alla
	add hl,de			;49aa   ; y al total
	ld e,(hl)			;49ab
	inc hl			;49ac
	ld d,(hl)			;49ad
	ex de,hl			;49ae
	add hl,bc			;49af
	ex de,hl			;49b0
	ld (hl),d			;49b1
	dec hl			;49b2
	ld (hl),e			;49b3
juega_uno_49B4:
	pop bc			;49b4
	inc c			;49b5
	inc ix		;49b6
	djnz juega_uno		;49b8   ; saca un numero al azar
	ret			;49ba
juega_uno_de_casa:		; El 1 o el 2
	exx			;49bb   ; cambia de registros
	push af			;49bc
	call golpes_del_que_juega		;49bd   ; contra el par, o acarreo si aun no ha llegado
	ld c,a			;49c0
	jr c,juega_uno_nada		;49c1   ; aun no ha jugado ese hoyo
	pop af			;49c3
	ld iy,0dc6eh		;49c4
	cp 064h		;49c8   ; el 1 o el 2?
	jr z,juega_uno_de_casa_49D0		;49ca   ; lo que haya hecho de verdad
	ld iy,0dc70h		;49cc
juega_uno_de_casa_49D0:
	ld h,(iy+001h)		;49d0
	ld l,(iy+000h)		;49d3
	ld a,c			;49d6
	call con_signo		;49d7   ; DE = A
	push de			;49da
	add hl,de			;49db
	ld (iy+001h),h		;49dc
	ld (iy+000h),l		;49df
	ld de,000cch		;49e2
	add iy,de		;49e5
	ld h,(iy+001h)		;49e7
	ld l,(iy+000h)		;49ea
	pop de			;49ed
	add hl,de			;49ee
	ld (iy+001h),h		;49ef
	ld (iy+000h),l		;49f2
	exx			;49f5   ; cambia de registros
	jr juega_uno_49B4		;49f6
juega_uno_nada:		; Aun no ha jugado ese hoyo
	pop af			;49f8
	exx			;49f9   ; cambia de registros
	jr juega_uno_49B4		;49fa
un_golfista_al_azar:		; Uno de los cien
	push bc			;49fc
	call 08016h		;49fd   ; b00 k_azar: un numero al azar
	ld b,064h		;4a00   ; de cien
	call resto		;4a02   ; lo que sobra al dividir
	ld c,a			;4a05
	ld b,000h		;4a06
	ld hl,0d11bh		;4a08
	add hl,bc			;4a0b
	pop bc			;4a0c
	ret			;4a0d
resto:		; Lo que sobra al dividir
	cp b			;4a0e
	ret c			;4a0f
	sub b			;4a10
	jr resto		;4a11   ; lo que sobra al dividir
ordena:		; La clasificacion, de menos a mas
	ld a,(0d180h)		;4a13   ; 0xD180 cuantos golfistas, menos uno
	add a,001h		;4a16
	ld b,a			;4a18
	ld hl,0d0b5h		;4a19   ; 0xD0B5 la clasificacion: que golfista va en cada puesto
	ld d,h			;4a1c   ; uno por uno contra los que siguen
	ld e,l			;4a1d
	inc hl			;4a1e
ordena_4A1F:
	push bc			;4a1f
	dec b			;4a20
	jr z,ordena_cambia_4A52		;4a21
ordena_4A23:
	ld a,(de)			;4a23
	exx			;4a24   ; cambia de registros
	call total_de		;4a25   ; DE = lo que lleva en todo el torneo
	ex de,hl			;4a28
	exx			;4a29   ; cambia de registros
	ld a,(hl)			;4a2a
	exx			;4a2b   ; cambia de registros
	call total_de		;4a2c   ; DE = lo que lleva en todo el torneo
	and a			;4a2f
	sbc hl,de		;4a30   ; el que va delante lleva mas?
	exx			;4a32   ; cambia de registros
	jp m,ordena_cambia_4A4F		;4a33
	jr nz,ordena_cambia		;4a36   ; con el mismo total va delante el que lleva mas hoyos
	ld a,(de)			;4a38
	call hoyo_en_el_que_va		;4a39   ; por el grupo en el que salio
	ld c,a			;4a3c
	ld a,(hl)			;4a3d
	call hoyo_en_el_que_va		;4a3e   ; por el grupo en el que salio
	cp c			;4a41   ; el mismo hoyo?
	jr c,ordena_cambia_4A4F		;4a42
	jr nz,ordena_cambia		;4a44   ; el uno por el otro
	ld a,(de)			;4a46
	cp (hl)			;4a47
	jr nc,ordena_cambia_4A4F		;4a48
ordena_cambia:		; El uno por el otro
	ld c,(hl)			;4a4a
	ld a,(de)			;4a4b
	ld (hl),a			;4a4c
	ld a,c			;4a4d
	ld (de),a			;4a4e
ordena_cambia_4A4F:
	inc hl			;4a4f
	djnz ordena_4A23		;4a50
ordena_cambia_4A52:
	pop bc			;4a52
	inc de			;4a53
	ld h,d			;4a54
	ld l,e			;4a55
	inc hl			;4a56
	djnz ordena_4A1F		;4a57
	ret			;4a59
pinta_quince:		; Quince lineas de la clasificacion
	ld a,(hl)			;4a5a
	ld b,00fh		;4a5b   ; quince
	ld hl,00602h		;4a5d   ; fila 6, columna 2
pinta_quince_4A60:
	push af			;4a60
	push bc			;4a61
	push hl			;4a62
	call pinta_golfista_linea		;4a63   ; el puesto, el nombre, el total, lo de hoy y el hoyo
	pop hl			;4a66
	ld l,002h		;4a67
	inc h			;4a69
	pop bc			;4a6a
	pop af			;4a6b
	inc a			;4a6c
	djnz pinta_quince_4A60		;4a6d
	ret			;4a6f
mueve_clasificacion:		; Sin perder el hoyo que tocaba
	ex af,af'			;4a70   ; aparta A
	ld a,(0c0edh)		;4a71   ; 0xC0ED el hoyo, de 0 a 17
	push af			;4a74
	dec a			;4a75
	ld (0c0edh),a		;4a76   ; 0xC0ED el hoyo, de 0 a 17
	ex af,af'			;4a79   ; aparta A
	call mueve_ya		;4a7a   ; segun lo que se pida
	pop af			;4a7d
	ld (0c0edh),a		;4a7e   ; 0xC0ED el hoyo, de 0 a 17
	ret			;4a81
mueve_ya:		; Segun lo que se pida
	ld hl,0d31eh		;4a82   ; 0xD31E primera linea de la tabla que se ve
	cp 001h		;4a85   ; sube
	jp z,baja_la_lista		;4a87   ; si queda algo por debajo
	cp 003h		;4a8a   ; al 2
	jp z,centra_en_el_2		;4a8c   ; lo mismo, con el otro
	cp 005h		;4a8f   ; baja
	jp z,sube_la_lista		;4a91   ; si queda algo por encima
	cp 007h		;4a94   ; al 1
	jp z,centra_en_el_1		;4a96   ; lo busca y lo deja en medio
	ret			;4a99
centra_en_el_1:		; Lo busca y lo deja en medio
	call pinta_handicap_1		;4a9a   ; HCP
	ld a,064h		;4a9d   ; el 1
centra_en_el_1_4A9F:
	ld hl,0d0b5h		;4a9f   ; 0xD0B5 la clasificacion: que golfista va en cada puesto
	ld c,000h		;4aa2
centra_busca:		; En que linea va
	cp (hl)			;4aa4
	jr z,centra_busca_4AAB		;4aa5
	inc hl			;4aa7
	inc c			;4aa8
	jr centra_busca		;4aa9   ; en que linea va
centra_busca_4AAB:
	ld a,c			;4aab
	sub 008h		;4aac   ; ocho lineas por encima
	jp p,centra_busca_4AB5		;4aae
	xor a			;4ab1
	jp centra_ya		;4ab2   ; sin pasarse por arriba ni por abajo
centra_busca_4AB5:
	push af			;4ab5
	ld a,(0d180h)		;4ab6   ; 0xD180 cuantos golfistas, menos uno
	sub 010h		;4ab9   ; cerca del final?
	ld c,a			;4abb
	pop af			;4abc
	cp c			;4abd
	jr c,centra_ya		;4abe   ; sin pasarse por arriba ni por abajo
	ld a,056h		;4ac0
	ld a,(0d180h)		;4ac2   ; 0xD180 cuantos golfistas, menos uno
	sub 00eh		;4ac5
centra_ya:		; Sin pasarse por arriba ni por abajo
	ld (0d31eh),a		;4ac7   ; 0xD31E primera linea de la tabla que se ve
	ld hl,0d31eh		;4aca   ; 0xD31E primera linea de la tabla que se ve
	jr pinta_quince		;4acd   ; quince lineas de la clasificacion
centra_en_el_2:		; Lo mismo, con el otro
	call pinta_handicap_2		;4acf   ; HCP
	ld a,065h		;4ad2   ; el 2
	jr centra_en_el_1_4A9F		;4ad4
pinta_handicap_1:		; HCP
	ld a,(0d0abh)		;4ad6   ; 0xD0AB handicap del 1
	jr pinta_handicap		;4ad9   ; 99 como mucho
pinta_handicap_2:		; HCP
	ld a,(0d0ach)		;4adb   ; 0xD0AC handicap del 2
pinta_handicap:		; 99 como mucho
	ld hl,01717h		;4ade
	cp 064h		;4ae1   ; 99 como mucho
	jr c,pinta_handicap_4AE7		;4ae3
	ld a,063h		;4ae5
pinta_handicap_4AE7:
	ld d,000h		;4ae7
	ld e,00ah		;4ae9
	call pinta_handicap_cifra		;4aeb   ; con las cifras de abajo
	inc d			;4aee
	ld e,001h		;4aef
pinta_handicap_cifra:		; Con las cifras de abajo
	ld b,0cfh		;4af1   ; las cifras de este letrero
pinta_handicap_cifra_4AF3:
	inc b			;4af3
	sub e			;4af4
	jr nc,pinta_handicap_cifra_4AF3		;4af5
	add a,e			;4af7
	push af			;4af8
	ld a,b			;4af9
	cp 0d0h		;4afa
	jr nz,pinta_handicap_cifra_4B05		;4afc
	inc d			;4afe
	dec d			;4aff
	jr nz,pinta_handicap_cifra_4B05		;4b00
	ld a,021h		;4b02   ; casilla 0x21
	dec d			;4b04
pinta_handicap_cifra_4B05:
	inc d			;4b05
	call casilla_y_avanza		;4b06   ; una casilla, y a la columna siguiente
	pop af			;4b09
	ret			;4b0a
puesto_de:		; A: que golfista
	ex af,af'			;4b0b   ; aparta A
	ld a,(0c000h)		;4b0c   ; 0xC000 que dia ensena la tabla
	push af			;4b0f
	ld a,(0d326h)		;4b10   ; 0xD326 el dia del torneo
	ld (0c000h),a		;4b13   ; 0xC000 que dia ensena la tabla
	ex af,af'			;4b16   ; aparta A
	call puesto_con_empates		;4b17   ; los que empatan van en el mismo puesto
	ex af,af'			;4b1a   ; aparta A
	pop af			;4b1b
	ld (0c000h),a		;4b1c   ; 0xC000 que dia ensena la tabla
	ex af,af'			;4b1f   ; aparta A
	ret			;4b20
puesto_con_empates:		; Los que empatan van en el mismo puesto
	call sitio_en_la_lista		;4b21   ; en que linea va el golfista A
puesto_empatado:		; Sube mientras el de encima lleve lo mismo
	and a			;4b24
	ret z			;4b25
	push af			;4b26
	call golfista_del_puesto		;4b27   ; a = quien va en la linea A
	call total_de		;4b2a   ; DE = lo que lleva en todo el torneo
	pop af			;4b2d
	push af			;4b2e
	push de			;4b2f
	dec a			;4b30
	call golfista_del_puesto		;4b31   ; a = quien va en la linea A
	call total_de		;4b34   ; DE = lo que lleva en todo el torneo
	pop bc			;4b37
	ld a,b			;4b38
	cp d			;4b39   ; el mismo total?
	jr nz,puesto_empatado_4B44		;4b3a
	ld a,c			;4b3c
	cp e			;4b3d
	jr nz,puesto_empatado_4B44		;4b3e
	pop af			;4b40
	dec a			;4b41
	jr puesto_empatado		;4b42   ; sube mientras el de encima lleve lo mismo
puesto_empatado_4B44:
	pop af			;4b44
	ret			;4b45
sitio_en_la_lista:		; En que linea va el golfista A
	ld b,000h		;4b46
	ld hl,0d0b5h		;4b48   ; 0xD0B5 la clasificacion: que golfista va en cada puesto
sitio_en_la_lista_4B4B:
	cp (hl)			;4b4b
	jr z,sitio_en_la_lista_4B52		;4b4c
	inc b			;4b4e
	inc hl			;4b4f
	jr sitio_en_la_lista_4B4B		;4b50
sitio_en_la_lista_4B52:
	ld a,b			;4b52
	ret			;4b53
total_de_hoy:		; DE = lo que lleva hoy el golfista A
	push hl			;4b54
	ld hl,0dba6h		;4b55   ; 0xDBA6 lo de cada golfista hoy
palabra_a:		; DE = la palabra A de la tabla
	add a,a			;4b58   ; x2
	ld e,a			;4b59
	ld d,000h		;4b5a
	add hl,de			;4b5c
	ld e,(hl)			;4b5d
	inc hl			;4b5e
	ld d,(hl)			;4b5f
	pop hl			;4b60
	ret			;4b61
total_de:		; DE = lo que lleva en todo el torneo
	push hl			;4b62
	ld hl,0dc72h		;4b63   ; 0xDC72 el total de cada golfista
	jr palabra_a		;4b66   ; DE = la palabra A de la tabla
golfista_del_puesto:		; A = quien va en la linea A
	add a,0b5h		;4b68   ; en 0xD0B5
	ld e,a			;4b6a
	ld a,0d0h		;4b6b
	adc a,000h		;4b6d
	ld d,a			;4b6f
	ld a,(de)			;4b70
	ret			;4b71
baja_la_lista:		; Si queda algo por debajo
	inc (hl)			;4b72
	ld a,(0d180h)		;4b73   ; 0xD180 cuantos golfistas, menos uno
	sub 00dh		;4b76   ; quince lineas y dos de margen
	ld c,a			;4b78
	ld a,(hl)			;4b79
	cp c			;4b7a
	jp c,pinta_quince		;4b7b   ; quince lineas de la clasificacion
sube_la_lista:		; Si queda algo por encima
	dec (hl)			;4b7e
	jp p,pinta_quince		;4b7f   ; quince lineas de la clasificacion
	jr baja_la_lista		;4b82   ; si queda algo por debajo
hoyo_en_el_que_va:		; Por el grupo en el que salio
	exx			;4b84   ; cambia de registros
	ld b,000h		;4b85
	ld hl,0d11ah		;4b87   ; 0xD11A en que orden salen los golfistas
hoyo_en_el_que_va_4B8A:
	cp (hl)			;4b8a
	jr z,hoyo_en_el_que_va_4B91		;4b8b
	inc hl			;4b8d
	inc b			;4b8e
	jr hoyo_en_el_que_va_4B8A		;4b8f
hoyo_en_el_que_va_4B91:
	ld a,b			;4b91
	ld b,000h		;4b92
hoyo_en_el_que_va_4B94:
	sub 009h		;4b94   ; grupos de nueve
	jr c,hoyo_en_el_que_va_4B9B		;4b96
	inc b			;4b98
	jr hoyo_en_el_que_va_4B94		;4b99
hoyo_en_el_que_va_4B9B:
	ld a,(0d319h)		;4b9b   ; 0xD319 el hoyo que se reparte
	inc a			;4b9e
	add a,b			;4b9f
	exx			;4ba0   ; cambia de registros
	ret			;4ba1
pinta_golfista_linea:		; El puesto, el nombre, el total, lo de hoy y el hoyo
	push af			;4ba2
	call puesto_empatado		;4ba3   ; sube mientras el de encima lleve lo mismo
	inc a			;4ba6
	call pinta_puesto		;4ba7   ; tres cifras
	pop af			;4baa
	call golfista_del_puesto		;4bab   ; a = quien va en la linea A
	push af			;4bae
	cp 064h		;4baf   ; uno de casa?
	ld a,05eh		;4bb1   ; la marca azul
	jr c,pinta_golfista_linea_4BB7		;4bb3
	ld a,05fh		;4bb5   ; los de casa llevan otra marca
pinta_golfista_linea_4BB7:
	push hl			;4bb7
	call 08013h		;4bb8   ; b00 k_casilla: una casilla de la hoja
	pop hl			;4bbb
	pop af			;4bbc
	push af			;4bbd
	call nombre_de		;4bbe   ; DE = el nombre
	inc hl			;4bc1
	ld b,00eh		;4bc2   ; catorce letras
pinta_golfista_linea_4BC4:
	ld a,(de)			;4bc4
	inc de			;4bc5
	cp 024h		;4bc6   ; el final del nombre
	jr z,pinta_golfista_linea_4BD1		;4bc8
	call casilla_y_avanza		;4bca   ; una casilla, y a la columna siguiente
	djnz pinta_golfista_linea_4BC4		;4bcd
	jr pinta_golfista_linea_4BD8		;4bcf
pinta_golfista_linea_4BD1:
	ld a,020h		;4bd1   ; y lo que falte, en blanco
	call casilla_y_avanza		;4bd3   ; una casilla, y a la columna siguiente
	djnz pinta_golfista_linea_4BD1		;4bd6
pinta_golfista_linea_4BD8:
	pop af			;4bd8
	push af			;4bd9
	call total_de_hoy		;4bda   ; DE = lo que lleva hoy el golfista A
	push hl			;4bdd
	ex de,hl			;4bde
	call pinta_contra_el_par		;4bdf   ; con mas, con menos o con E
	pop hl			;4be2
	call cuatro_columnas		;4be3   ; a la derecha
	pop af			;4be6
	push af			;4be7
	ld de,pinta_golfista_total		;4be8
	push de			;4beb
	call hoyo_en_el_que_va		;4bec   ; por el grupo en el que salio
	cp 012h		;4bef   ; F: ha acabado
	jr nc,pinta_fin		;4bf1   ; f, de que ha acabado
	and a			;4bf3
	jr z,pinta_golfista_linea_4BF9		;4bf4
	jp dos_cifras		;4bf6   ; hasta 99, sin el cero de delante
pinta_golfista_linea_4BF9:
	ld b,03ch		;4bf9   ; mas blanco
	jr pinta_fin_4BFF		;4bfb
pinta_fin:		; F, de que ha acabado
	ld b,046h		;4bfd   ; F
pinta_fin_4BFF:
	ld a,020h		;4bff   ; casilla 0x20
	call casilla_y_avanza		;4c01   ; una casilla, y a la columna siguiente
	ld a,b			;4c04
	jp casilla_y_avanza		;4c05   ; una casilla, y a la columna siguiente
cuatro_columnas:		; A la derecha
	inc l			;4c08
	inc l			;4c09
	inc l			;4c0a
	inc l			;4c0b
	ret			;4c0c
pinta_golfista_total:		; Lo del torneo entero
	pop af			;4c0d
	call total_de		;4c0e   ; DE = lo que lleva en todo el torneo
	ex de,hl			;4c11
	inc e			;4c12
	jp pinta_contra_el_par		;4c13   ; con mas, con menos o con E
nombre_de:		; DE = el nombre: el 100 y el 101 son los de casa, y los demas, los de la lista
	cp 064h		;4c16   ; el 1?
	ld de,0d07dh		;4c18   ; 0xD07D nombre del 1
	ret z			;4c1b
	cp 065h		;4c1c   ; el 2?
	ld de,0d08ch		;4c1e   ; 0xD08C nombre del 2
	ret z			;4c21
	ld de,04f60h		;4c22
	inc a			;4c25
nombre_de_4C26:
	dec a			;4c26
	ret z			;4c27
	push af			;4c28
nombre_de_4C29:
	ld a,(de)			;4c29   ; pasa los que haya delante, contando $
	cp 024h		;4c2a
	inc de			;4c2c
	jr nz,nombre_de_4C29		;4c2d
	pop af			;4c2f
	jr nombre_de_4C26		;4c30
sin_uso_ventaja:		; No la llama nadie: pintaba la ventaja
	ld a,(0d0adh)		;4c32   ; 0xD0AD de quien es la ventaja
	and a			;4c35
	ld de,00307h		;4c36
	ld hl,00407h		;4c39
	jr nz,sin_uso_ventaja_4C3F		;4c3c
	ex de,hl			;4c3e
sin_uso_ventaja_4C3F:
	push de			;4c3f
	ld a,(0d0b4h)		;4c40   ; 0xD0B4 hoyos ganados
	call dos_cifras		;4c43   ; hasta 99, sin el cero de delante
	pop hl			;4c46
	xor a			;4c47
	jp dos_cifras		;4c48   ; hasta 99, sin el cero de delante
pinta_contra_el_par:		; Con mas, con menos o con E
	ld a,020h		;4c4b   ; casilla 0x20
	ex de,hl			;4c4d
	call casilla_y_avanza		;4c4e   ; una casilla, y a la columna siguiente
	ex de,hl			;4c51
	ld a,l			;4c52
	or h			;4c53
	ld c,03bh		;4c54   ; E, de empatado con el par
	jr z,pinta_contra_el_par_4C6C		;4c56
	dec c			;4c58
	ld a,h			;4c59
	and a			;4c5a
	jp p,pinta_contra_el_par_4C66		;4c5b
	xor a			;4c5e
	sub l			;4c5f
	ld l,a			;4c60
	sbc a,a			;4c61
	sub h			;4c62
	ld h,a			;4c63
	ld c,03ch		;4c64   ; menos
pinta_contra_el_par_4C66:
	ld a,h			;4c66
	and a			;4c67
	jr z,pinta_contra_el_par_4C6C		;4c68
	ld l,063h		;4c6a   ; 99
pinta_contra_el_par_4C6C:
	ld a,l			;4c6c
	ex de,hl			;4c6d
	push hl			;4c6e
	push af			;4c6f
	call dos_cifras		;4c70   ; hasta 99, sin el cero de delante
	pop af			;4c73
	pop hl			;4c74
	cp 00ah		;4c75   ; una sola cifra?
	jr c,pinta_contra_el_par_4C7A		;4c77
	dec hl			;4c79
pinta_contra_el_par_4C7A:
	ld a,c			;4c7a
	jp 08013h		;4c7b   ; b00 k_casilla: una casilla de la hoja

; ----------------------------------------------------------------------
; DATOS t_tablas_par: Las tres tablas: par 3, 4 y 5
;   0x4c7e..0x4c84  (6 bytes)
DATA_t_tablas_par:
	defb 084h,04ch,08eh,04ch,098h,04ch	; 4c7e

; ----------------------------------------------------------------------
; DATOS t_golpes_al_azar: Hasta que numero, y cuantos golpes contra el par:
;   +2, +1, 0, -1 y -2
;   0x4c84..0x4ca0  (28 bytes)
DATA_t_golpes_al_azar:
	defb 008h,002h,024h,001h,0b3h,000h,0fbh,0ffh,0ffh,0feh,008h,002h,031h,001h,0cah,000h	; 4c84  ..$.........1...
	defb 0fdh,0ffh,0ffh,0feh,00dh,002h,045h,001h,0d4h,000h,0ffh,0ffh	; 4c94  ......E.....

; ======================================================================
; CODIGO 0x4ca0..0x4f60  (704 bytes)
; ======================================================================


pinta_puesto:		; Tres cifras
	push af			;4ca0
	push hl			;4ca1
	ex de,hl			;4ca2
	ld l,a			;4ca3
	ld h,000h		;4ca4
	ld a,003h		;4ca6   ; tres cifras
	call pinta_numero		;4ca8   ; a cifras, HL
	pop hl			;4cab
	pop af			;4cac
	inc hl			;4cad
	inc hl			;4cae
	inc hl			;4caf
	ret			;4cb0
golpes_del_que_juega:		; Contra el par, o acarreo si aun no ha llegado
	push bc			;4cb1
	push hl			;4cb2
	ld hl,golpes_contra_el_par		;4cb3
	push hl			;4cb6
	ld hl,0c0edh		;4cb7   ; 0xC0ED el hoyo, de 0 a 17
	dec (hl)			;4cba
	inc (hl)			;4cbb
	jp m,golpes_ninguno		;4cbc   ; acarreo
	cp 064h		;4cbf   ; el 1 o el 2?
	jp z,golpes_del_1		;4cc1   ; en ese hoyo y ese dia
	jp golpes_del_2		;4cc4   ; en ese hoyo y ese dia
golpes_contra_el_par:		; Los suyos menos el par
	ld c,a			;4cc7
	call par_del_hoyo		;4cc8   ; el del dia que se ensena
	neg		;4ccb   ; en positivo
	add a,c			;4ccd
	ld (0d318h),a		;4cce   ; 0xD318 el par del hoyo, menos 4
	and a			;4cd1
	pop bc			;4cd2
	pop hl			;4cd3
	ret			;4cd4
golpes_ninguno:		; Acarreo: antes del primer hoyo
	pop hl			;4cd5
	pop hl			;4cd6
	pop bc			;4cd7
	scf			;4cd8   ; aun no
	ret			;4cd9
avanza_torneo:		; Un hoyo, o el fin del dia
	ld a,(0d326h)		;4cda   ; 0xD326 el dia del torneo
	push af			;4cdd
	ld (0c000h),a		;4cde   ; 0xC000 que dia ensena la tabla
	call avanza_torneo_4CE9		;4ce1
	pop af			;4ce4
	ld (0c000h),a		;4ce5   ; 0xC000 que dia ensena la tabla
	ret			;4ce8
avanza_torneo_4CE9:
	ld a,(0c0edh)		;4ce9   ; 0xC0ED el hoyo, de 0 a 17
	cp 013h		;4cec   ; ¿la cuenta de fin de dia?
	jr c,avanza_torneo_4D24		;4cee
	ld a,(0d326h)		;4cf0   ; 0xD326 el dia del torneo
	cp 001h		;4cf3   ; ¿el segundo dia?
	push af			;4cf5
	jr nz,avanza_torneo_4CFF		;4cf6   ; despues del segundo dia
	push af			;4cf8
	ld a,032h		;4cf9
	ld (0d180h),a		;4cfb   ; 0xD180 cuantos golfistas, menos uno
	pop af			;4cfe
avanza_torneo_4CFF:
	add a,a			;4cff   ; x2
	call con_signo		;4d00   ; DE = A
	ld hl,0d181h		;4d03   ; 0xD181 lo del 1 cada dia, contra el par
	add hl,de			;4d06
	call hoy_a_cero_4D45		;4d07
	ld de,00008h		;4d0a
	add hl,de			;4d0d
	call hoy_a_cero_4D57		;4d0e
	call hoy_a_cero		;4d11   ; 204 bytes
	pop af			;4d14
	call z,el_corte		;4d15   ; y vuelve a ordenar
	ld a,(0c0edh)		;4d18   ; 0xC0ED el hoyo, de 0 a 17
	push af			;4d1b
	call juegan_los_de_delante		;4d1c   ; tres hoyos
	pop af			;4d1f
	ld (0c0edh),a		;4d20   ; 0xC0ED el hoyo, de 0 a 17
	ret			;4d23
avanza_torneo_4D24:
	ld a,(0c0edh)		;4d24   ; 0xC0ED el hoyo, de 0 a 17
avanza_un_hoyo:		; Y ordena la clasificacion
	push af			;4d27
	dec a			;4d28
	ld (0c0edh),a		;4d29   ; 0xC0ED el hoyo, de 0 a 17
	call juegan_un_hoyo		;4d2c   ; los golfistas del ordenador
	call ordena		;4d2f   ; la clasificacion, de menos a mas
	pop af			;4d32
	ld (0c0edh),a		;4d33   ; 0xC0ED el hoyo, de 0 a 17
	ret			;4d36
hoy_a_cero:		; 204 bytes
	ld hl,0dba6h		;4d37   ; 0xDBA6 lo de cada golfista hoy
	ld de,0dba7h		;4d3a
	ld bc,000cbh		;4d3d
	ld (hl),000h		;4d40   ; a cero
	ldir		;4d42   ; y los demas
	ret			;4d44
hoy_a_cero_4D45:
	ld de,(0dc6eh)		;4d45
	ld (hl),e			;4d49
	inc hl			;4d4a
	ld (hl),d			;4d4b
	dec hl			;4d4c
	push hl			;4d4d
	ld hl,(0d0a7h)		;4d4e
	add hl,de			;4d51
	ld (0d0a7h),hl		;4d52
	pop hl			;4d55
	ret			;4d56
hoy_a_cero_4D57:
	ld de,(0dc70h)		;4d57
	ld (hl),e			;4d5b
	inc hl			;4d5c
	ld (hl),d			;4d5d
	push hl			;4d5e
	ld hl,(0d0a9h)		;4d5f
	add hl,de			;4d62
	ld (0d0a9h),hl		;4d63
	pop hl			;4d66
	ret			;4d67
el_corte:		; Y vuelve a ordenar
	call el_corte_ya		;4d68   ; los de casa que no lo pasan
	jp ordena		;4d6b   ; la clasificacion, de menos a mas
el_corte_ya:		; Los de casa que no lo pasan
	ld a,(0c0dch)		;4d6e   ; 0xC0DC jugadores y nivel: el bit 0, dos jugadores; el resto, el nivel
	rrca			;4d71   ; acarreo si juegan dos
	jr c,el_corte_dos		;4d72   ; con dos jugadores
	ld a,064h		;4d74
	call puesto_de		;4d76   ; a
	cp 033h		;4d79
	ret nc			;4d7b
	ld a,064h		;4d7c   ; el 1
	call sitio_en_la_lista		;4d7e   ; en que linea va el golfista A
	cp 033h		;4d81
	call nc,cambia_con_el_50		;4d83   ; el golfista del ordenador no se cae nunca
	ld a,065h		;4d86   ; el 2
	call sitio_en_la_lista		;4d88   ; el 2
	cp 033h		;4d8b
	jp nc,corte_2		;4d8d   ; si es el 2 el que no pasa
	ret			;4d90
el_corte_dos:		; Con dos jugadores: el que no pasa deja su sitio al ordenador
	ld c,000h		;4d91
	ld a,064h		;4d93   ; el 1
	push bc			;4d95
	call puesto_de		;4d96   ; a
	pop bc			;4d99
	cp 033h		;4d9a
	jr nc,el_corte_dos_4DA0		;4d9c
	set 0,c		;4d9e   ; el 1 pasa
el_corte_dos_4DA0:
	ld a,065h		;4da0
	push bc			;4da2
	call puesto_de		;4da3   ; a
	pop bc			;4da6
	cp 033h		;4da7
	jr nc,el_corte_dos_4DAD		;4da9
	set 1,c		;4dab   ; el 2 pasa
el_corte_dos_4DAD:
	ld a,c			;4dad
	and a			;4dae
	ret z			;4daf
	cp 003h		;4db0   ; los dos
	jp z,cortados_los_dos		;4db2   ; ninguno pasa
	push bc			;4db5
	call corte_1		;4db6   ; si es el 1 el que no pasa
	pop bc			;4db9
	bit 1,c		;4dba
	jr nz,el_2_pasa_a_ser_el_1		;4dbc   ; el 1 no ha pasado
	ld a,001h		;4dbe   ; contra el ordenador
	ld (0d31fh),a		;4dc0   ; 0xD31F contra el ordenador
	ld hl,0c0dch		;4dc3   ; 0xC0DC jugadores y nivel: el bit 0, dos jugadores; el resto, el nivel
	dec (hl)			;4dc6
el_ordenador_sigue:		; Con el golfista que va justo detras del 1
	ld a,064h		;4dc7
	call sitio_en_la_lista		;4dc9   ; en que linea va el golfista A
	and a			;4dcc
	jr nz,el_ordenador_sigue_4DD2		;4dcd
	inc a			;4dcf
	jr el_ordenador_sigue_4DD4		;4dd0
el_ordenador_sigue_4DD2:
	sub 002h		;4dd2   ; el que va justo delante
el_ordenador_sigue_4DD4:
	push af			;4dd4
	ld a,065h		;4dd5   ; el 2
	call sitio_en_la_lista		;4dd7   ; en que linea va el golfista A
	ld c,a			;4dda
	pop af			;4ddb
	ld e,a			;4ddc
	ld d,000h		;4ddd
	ld hl,0d0b5h		;4ddf   ; 0xD0B5 la clasificacion: que golfista va en cada puesto
	add hl,de			;4de2
	push hl			;4de3
	ld e,c			;4de4
	ld d,000h		;4de5
	ld hl,0d0b5h		;4de7   ; 0xD0B5 la clasificacion: que golfista va en cada puesto
	add hl,de			;4dea
	pop de			;4deb
	ld a,(de)			;4dec
	ld c,(hl)			;4ded
	ld (hl),a			;4dee
	push af			;4def
	ld a,c			;4df0
	ld (de),a			;4df1
	pop af			;4df2
	jp nombre_al_ordenador		;4df3   ; el del golfista que lleva
el_2_pasa_a_ser_el_1:		; El 1 no ha pasado
	ld a,001h		;4df6   ; contra el ordenador
	ld (0d31fh),a		;4df8   ; 0xD31F contra el ordenador
	ld hl,0c0dch		;4dfb   ; 0xC0DC jugadores y nivel: el bit 0, dos jugadores; el resto, el nivel
	dec (hl)			;4dfe
	ld a,065h		;4dff
	call sitio_en_la_lista		;4e01   ; en que linea va el golfista A
	ld c,a			;4e04
	ld a,064h		;4e05
	call sitio_en_la_lista		;4e07   ; en que linea va el golfista A
	ld hl,0d0b5h		;4e0a   ; 0xD0B5 la clasificacion: que golfista va en cada puesto
	ld e,a			;4e0d
	ld d,000h		;4e0e
	add hl,de			;4e10
	push hl			;4e11
	ld e,c			;4e12
	ld d,000h		;4e13
	ld hl,0d0b5h		;4e15   ; 0xD0B5 la clasificacion: que golfista va en cada puesto
	add hl,de			;4e18
	pop de			;4e19
	ld c,(hl)			;4e1a
	ld a,(de)			;4e1b
	ld (hl),a			;4e1c
	ld a,c			;4e1d
	ld (de),a			;4e1e
	exx			;4e1f   ; cambia de registros
	ld bc,0000fh		;4e20
	ld de,0d07dh		;4e23   ; 0xD07D nombre del 1
	ld hl,0d08ch		;4e26   ; 0xD08C nombre del 2
	ldir		;4e29   ; copiado
	ld hl,(0dd3ah)		;4e2b   ; 0xDD3A el total del 1, sin el handicap
	ld de,(0dd3ch)		;4e2e   ; 0xDD3C el total del 2, sin el handicap
	ld (0dd3ah),de		;4e32   ; 0xDD3A el total del 1, sin el handicap
	ld (0dd3ch),hl		;4e36   ; 0xDD3C el total del 2, sin el handicap
	push af			;4e39
	ld a,064h		;4e3a
	call sitio_en_la_lista		;4e3c   ; en que linea va el golfista A
	call cambia_con_el_50		;4e3f   ; el golfista del ordenador no se cae nunca
	pop af			;4e42
	exx			;4e43   ; cambia de registros
	jp el_ordenador_sigue		;4e44   ; con el golfista que va justo detras del 1
corte_1:		; Si es el 1 el que no pasa
	bit 0,c		;4e47
	ret z			;4e49
	ld a,064h		;4e4a   ; el 1
	call sitio_en_la_lista		;4e4c   ; en que linea va el golfista A
	cp 033h		;4e4f
	jp nc,cambia_con_el_50		;4e51   ; el golfista del ordenador no se cae nunca
	ret			;4e54
cambia_con_el_50:		; El golfista del ordenador no se cae nunca
	ld e,a			;4e55
	ld d,000h		;4e56
	ld hl,0d0b5h		;4e58   ; 0xD0B5 la clasificacion: que golfista va en cada puesto
	add hl,de			;4e5b
	ex de,hl			;4e5c
	ld hl,0d0e7h		;4e5d
	ld a,(de)			;4e60
	ld c,(hl)			;4e61
	push af			;4e62
	ld (hl),a			;4e63
	ld a,c			;4e64
	ld (de),a			;4e65
	pop af			;4e66
	ret			;4e67
corte_2:		; Si es el 2 el que no pasa
	call junto_al_1		;4e68   ; el rival, al puesto de al lado
	jp nombre_al_ordenador		;4e6b   ; el del golfista que lleva
junto_al_1:		; El rival, al puesto de al lado
	ld e,a			;4e6e
	ld d,000h		;4e6f
	ld hl,0d0b5h		;4e71   ; 0xD0B5 la clasificacion: que golfista va en cada puesto
	add hl,de			;4e74
	push hl			;4e75
	ld a,064h		;4e76
	call sitio_en_la_lista		;4e78   ; en que linea va el golfista A
	inc a			;4e7b
	cp 033h		;4e7c
	jr c,junto_al_1_4E82		;4e7e
	sub 002h		;4e80   ; el que va delante
junto_al_1_4E82:
	ld e,a			;4e82
	ld d,000h		;4e83
	ld hl,0d0b5h		;4e85   ; 0xD0B5 la clasificacion: que golfista va en cada puesto
	add hl,de			;4e88
	pop de			;4e89
	ld a,(de)			;4e8a
	ld c,(hl)			;4e8b
	ld (hl),a			;4e8c
	ld a,c			;4e8d
	ld (de),a			;4e8e
	ret			;4e8f
cortados_los_dos:		; Ninguno pasa
	ld a,064h		;4e90
	call sitio_en_la_lista		;4e92   ; en que linea va el golfista A
	cp 033h		;4e95
	call nc,cambia_con_el_50		;4e97   ; el golfista del ordenador no se cae nunca
	ld a,065h		;4e9a
	call sitio_en_la_lista		;4e9c   ; en que linea va el golfista A
	cp 033h		;4e9f
	ret c			;4ea1
	jp junto_al_1		;4ea2   ; el rival, al puesto de al lado
quien_gana:		; Mira la cabeza de la clasificacion
	ld c,000h		;4ea5
	ld a,064h		;4ea7   ; el 1
	push bc			;4ea9
	call puesto_de		;4eaa   ; a
	pop bc			;4ead   ; el 1 va el primero?
	and a			;4eae
	jr nz,quien_gana_4EB3		;4eaf
	set 0,c		;4eb1   ; el 1 va en cabeza
quien_gana_4EB3:
	ld a,065h		;4eb3   ; el 2
	push bc			;4eb5
	call puesto_de		;4eb6   ; a
	pop bc			;4eb9   ; y el 2?
	and a			;4eba
	jr nz,quien_gana_4EBF		;4ebb
	set 1,c		;4ebd   ; el 2 va en cabeza
quien_gana_4EBF:
	ld b,000h		;4ebf
quien_gana_4EC1:
	push bc			;4ec1   ; y alguno mas?
	ld a,b			;4ec2
	call puesto_empatado		;4ec3   ; sube mientras el de encima lleve lo mismo
	pop bc			;4ec6
	and a			;4ec7
	jr nz,quien_gana_4EDC		;4ec8
	ld a,b			;4eca
	push bc			;4ecb
	call golfista_del_puesto		;4ecc   ; a = quien va en la linea A
	pop bc			;4ecf
	inc b			;4ed0
	cp 064h		;4ed1
	jr z,quien_gana_4EC1		;4ed3
	cp 065h		;4ed5
	jr z,quien_gana_4EC1		;4ed7
	set 2,c		;4ed9   ; y alguno mas tambien
	ld b,a			;4edb
quien_gana_4EDC:
	ld a,c			;4edc   ; uno, dos, cuatro: solo, empatados...
	and a			;4edd
	jr z,no_gana_nadie_de_casa		;4ede   ; sin felicitacion
	cp 001h		;4ee0   ; solo el 1
	jr z,gana_uno		;4ee2   ; se le felicita
	cp 002h		;4ee4   ; solo el 2
	jr z,gana_el_2		;4ee6   ; si es una persona
	cp 004h		;4ee8   ; ninguno de los dos
	jr z,no_gana_nadie_de_casa		;4eea   ; desempate: se juega como match play
	ld a,001h		;4eec   ; por hoyos
	ld (0d07bh),a		;4eee   ; 0xD07B juego: 0 por golpes, 1 por hoyos, 2 a 5 torneo de 1 a 4 dias
	ld (0d327h),a		;4ef1   ; 0xD327 en el desempate
	ld a,c			;4ef4
	cp 003h		;4ef5   ; los dos
	jr z,empatan_los_dos		;4ef7   ; desempate entre ellos
	cp 005h		;4ef9   ; el 1 y otro
	jr z,empata_con_otro		;4efb   ; el otro lo lleva el ordenador
	cp 006h		;4efd   ; el 2 y otro
	jr z,empata_el_2		;4eff   ; el 2 pasa a jugar como 1
	cp 007h		;4f01   ; los tres
	jr z,empatan_los_dos		;4f03   ; desempate entre ellos
no_gana_nadie_de_casa:		; Sin felicitacion
	xor a			;4f05   ; no hay desempate
	ld (0d327h),a		;4f06   ; 0xD327 en el desempate
	dec a			;4f09
	ld (0d0b3h),a		;4f0a   ; 0xD0B3 quien gano el ultimo hoyo
	ret			;4f0d
gana_uno:		; Se le felicita
	xor a			;4f0e
gana_uno_4F0F:
	ld (0d0b3h),a		;4f0f   ; 0xD0B3 quien gano el ultimo hoyo
	xor a			;4f12   ; no hay desempate
	ld (0d327h),a		;4f13   ; 0xD327 en el desempate
	ret			;4f16
gana_el_2:		; Si es una persona
	ld a,(0c0dch)		;4f17   ; 0xC0DC jugadores y nivel: el bit 0, dos jugadores; el resto, el nivel
	rrca			;4f1a   ; acarreo si juegan dos
	jr nc,no_gana_nadie_de_casa		;4f1b   ; sin felicitacion
	ld a,001h		;4f1d
	jr gana_uno_4F0F		;4f1f
empatan_los_dos:		; Desempate entre ellos
	ret			;4f21
empata_con_otro:		; El otro lo lleva el ordenador
	ld a,(0c0dch)		;4f22   ; 0xC0DC jugadores y nivel: el bit 0, dos jugadores; el resto, el nivel
	dec a			;4f25
	ld (0c0dch),a		;4f26   ; 0xC0DC jugadores y nivel: el bit 0, dos jugadores; el resto, el nivel
	ld a,001h		;4f29   ; contra el ordenador
	ld (0d31fh),a		;4f2b   ; 0xD31F contra el ordenador
	ld a,b			;4f2e
nombre_al_ordenador:		; El del golfista que lleva
	ld bc,0000eh		;4f2f
	ld hl,0d08ch		;4f32   ; 0xD08C nombre del 2
	ld d,h			;4f35
	ld e,l			;4f36
	inc de			;4f37
	ld (hl),024h		;4f38   ; vacio
	ldir		;4f3a   ; copiado
	call nombre_de		;4f3c   ; DE = el nombre
	ld hl,0d08ch		;4f3f   ; 0xD08C nombre del 2
nombre_al_ordenador_4F42:
	ld a,(de)			;4f42
	ld (hl),a			;4f43
	cp 024h		;4f44   ; un $ acaba el texto
	ret z			;4f46
	inc de			;4f47
	inc hl			;4f48
	jr nombre_al_ordenador_4F42		;4f49
empata_el_2:		; El 2 pasa a jugar como 1
	ld a,(0c0dch)		;4f4b   ; 0xC0DC jugadores y nivel: el bit 0, dos jugadores; el resto, el nivel
	rrca			;4f4e   ; acarreo si juegan dos
	jr nc,no_gana_nadie_de_casa		;4f4f   ; sin felicitacion
	push bc			;4f51
	ld bc,0000fh		;4f52
	ld de,0d07dh		;4f55   ; 0xD07D nombre del 1
	ld hl,0d08ch		;4f58   ; 0xD08C nombre del 2
	ldir		;4f5b   ; copiado
	pop bc			;4f5d
	jr empata_con_otro		;4f5e   ; el otro lo lleva el ordenador

; ----------------------------------------------------------------------
; DATOS x_golfistas: Los cien, separados por $. El = sale como un punto y el [
;   como un apostrofo. Los diez primeros son los mejores y los diez ultimos,
;   los peores
;   0x4f60..0x52ea  (906 bytes)
DATA_x_golfistas:
	defb 047h,03dh,04eh,06fh,072h,06dh,061h,06eh,024h,042h,03dh,054h,077h,061h,079h,024h	; 4f60  G=Norman$B=Tway$
	defb 041h,03dh,042h,065h,061h,06eh,024h,048h,03dh,053h,075h,074h,074h,06fh,06eh,024h	; 4f70  A=Bean$H=Sutton$
	defb 050h,03dh,053h,074h,065h,077h,061h,072h,074h,024h,043h,03dh,050h,065h,065h,074h	; 4f80  P=Stewart$C=Peet
	defb 065h,024h,04ah,03dh,04dh,061h,068h,061h,066h,066h,065h,079h,024h,044h,03dh,050h	; 4f90  e$J=Mahaffey$D=P
	defb 06fh,068h,06ch,024h,052h,03dh,046h,06ch,06fh,079h,064h,024h,054h,03dh,057h,061h	; 4fa0  ohl$R=Floyd$T=Wa
	defb 074h,073h,06fh,06eh,024h,042h,03dh,04ch,061h,06eh,067h,065h,072h,024h,046h,03dh	; 4fb0  tson$B=Langer$F=
	defb 05ah,06fh,065h,06ch,06ch,065h,072h,024h,044h,03dh,054h,065h,077h,065h,06ch,06ch	; 4fc0  Zoeller$D=Tewell
	defb 024h,04dh,03dh,04fh,05bh,04dh,065h,061h,072h,061h,024h,04ah,03dh,043h,06fh,06fh	; 4fd0  $M=O[Meara$J=Coo
	defb 06bh,024h,050h,03dh,041h,07ah,069h,06eh,067h,065h,072h,024h,043h,03dh,053h,074h	; 4fe0  k$P=Azinger$C=St
	defb 072h,061h,06eh,067h,065h,024h,04ch,03dh,04dh,069h,07ah,065h,024h,054h,03dh,04bh	; 4ff0  range$L=Mize$T=K
	defb 069h,074h,065h,024h,04dh,03dh,04fh,05bh,047h,072h,061h,064h,079h,024h,049h,03dh	; 5000  ite$M=O[Grady$I=
	defb 041h,06fh,06bh,069h,024h,04ah,03dh,04eh,069h,063h,06bh,06ch,061h,075h,073h,024h	; 5010  Aoki$J=Nicklaus$
	defb 044h,03dh,050h,06fh,06fh,06ch,065h,079h,024h,053h,03dh,042h,061h,06ch,06ch,065h	; 5020  D=Pooley$S=Balle
	defb 073h,074h,065h,072h,06fh,073h,024h,043h,03dh,042h,065h,063h,06bh,024h,044h,03dh	; 5030  steros$C=Beck$D=
	defb 048h,061h,06dh,06dh,06fh,06eh,064h,024h,052h,03dh,04dh,061h,06ch,074h,062h,069h	; 5040  Hammond$R=Maltbi
	defb 065h,024h,04dh,03dh,057h,069h,065h,062h,065h,024h,043h,03dh,050h,061h,076h,069h	; 5050  e$M=Wiebe$C=Pavi
	defb 06eh,024h,04ah,03dh,048h,061h,061h,073h,024h,054h,03dh,04eh,061h,06bh,061h,06ah	; 5060  n$J=Haas$T=Nakaj
	defb 069h,06dh,061h,024h,053h,03dh,048h,06fh,063h,068h,024h,044h,03dh,046h,06fh,072h	; 5070  ima$S=Hoch$D=For
	defb 073h,06dh,061h,06eh,024h,057h,03dh,057h,06fh,06fh,064h,024h,043h,03dh,052h,06fh	; 5080  sman$W=Wood$C=Ro
	defb 073h,065h,024h,042h,03dh,057h,061h,064h,06bh,069h,06eh,073h,024h,042h,03dh,04dh	; 5090  se$B=Wadkins$B=M
	defb 075h,072h,070h,068h,079h,024h,053h,03dh,04ch,079h,06ch,065h,024h,054h,03dh,053h	; 50a0  urphy$S=Lyle$T=S
	defb 069h,06dh,070h,073h,06fh,06eh,024h,04ch,03dh,057h,061h,064h,06bh,069h,06eh,073h	; 50b0  impson$L=Wadkins
	defb 024h,04dh,03dh,04fh,07ah,061h,06bh,069h,024h,04bh,03dh,04bh,06eh,06fh,078h,024h	; 50c0  $M=Ozaki$K=Knox$
	defb 054h,03dh,053h,069h,06ch,06ch,073h,024h,053h,03dh,050h,061h,074h,065h,024h,043h	; 50d0  T=Sills$S=Pate$C
	defb 03dh,053h,074h,061h,064h,06ch,065h,072h,024h,054h,03dh,050h,075h,072h,074h,07ah	; 50e0  =Stadler$T=Purtz
	defb 065h,072h,024h,04ah,03dh,04dh,075h,064h,064h,024h,04dh,03dh,048h,075h,06ch,062h	; 50f0  er$J=Mudd$M=Hulb
	defb 065h,072h,074h,024h,047h,03dh,04bh,06fh,063h,068h,024h,04eh,03dh,050h,072h,069h	; 5100  ert$G=Koch$N=Pri
	defb 063h,065h,024h,04dh,03dh,04bh,075h,072h,061h,06dh,06fh,074h,06fh,024h,04ah,03dh	; 5110  ce$M=Kuramoto$J=
	defb 053h,069h,06eh,064h,065h,06ch,061h,072h,024h,04dh,03dh,052h,065h,069h,064h,024h	; 5120  Sindelar$M=Reid$
	defb 053h,03dh,053h,069h,06dh,070h,073h,06fh,06eh,024h,04ah,03dh,054h,068h,06fh,072h	; 5130  S=Simpson$J=Thor
	defb 070h,065h,024h,048h,03dh,049h,072h,077h,069h,06eh,024h,04dh,03dh,053h,06dh,069h	; 5140  pe$H=Irwin$M=Smi
	defb 074h,068h,024h,044h,03dh,041h,03dh,057h,065h,069h,062h,072h,069h,06eh,067h,024h	; 5150  th$D=A=Weibring$
	defb 050h,03dh,04ah,061h,063h,06fh,062h,073h,065h,06eh,024h,04ch,03dh,052h,069h,06eh	; 5160  P=Jacobsen$L=Rin
	defb 06bh,065h,072h,024h,04eh,03dh,04fh,07ah,061h,06bh,069h,024h,042h,03dh,045h,061h	; 5170  ker$N=Ozaki$B=Ea
	defb 073h,074h,077h,06fh,06fh,064h,024h,047h,03dh,048h,061h,06ch,06ch,062h,065h,072h	; 5180  stwood$G=Hallber
	defb 067h,024h,04ch,03dh,04eh,065h,06ch,073h,06fh,06eh,024h,04ch,03dh,054h,072h,065h	; 5190  g$L=Nelson$L=Tre
	defb 076h,069h,06eh,06fh,024h,042h,03dh,04ch,069h,065h,074h,07ah,06bh,065h,024h,048h	; 51a0  vino$B=Lietzke$H
	defb 03dh,047h,072h,065h,065h,06eh,024h,042h,03dh,043h,06ch,061h,06dh,070h,065h,074h	; 51b0  =Green$B=Clampet
	defb 074h,024h,044h,03dh,04ch,06fh,076h,065h,020h,049h,049h,049h,024h,052h,03dh,046h	; 51c0  t$D=Love III$R=F
	defb 065h,068h,072h,024h,054h,03dh,053h,075h,067h,069h,068h,061h,072h,061h,024h,04bh	; 51d0  ehr$T=Sugihara$K
	defb 03dh,046h,065h,072h,067h,075h,073h,024h,042h,03dh,047h,061h,072h,064h,06eh,065h	; 51e0  =Fergus$B=Gardne
	defb 072h,024h,042h,03dh,04bh,072h,061h,074h,07ah,065h,072h,074h,024h,047h,03dh,042h	; 51f0  r$B=Kratzert$G=B
	defb 075h,072h,06eh,073h,024h,04dh,03dh,04ch,079h,065h,024h,041h,03dh,04dh,069h,06ch	; 5200  urns$M=Lye$A=Mil
	defb 06ch,065h,072h,024h,057h,03dh,042h,06ch,061h,063h,06bh,062h,075h,072h,06eh,024h	; 5210  ler$W=Blackburn$
	defb 052h,03dh,053h,074h,072h,065h,063h,06bh,024h,054h,03dh,043h,03dh,043h,068h,065h	; 5220  R=Streck$T=C=Che
	defb 06eh,024h,04eh,03dh,059h,075h,068h,061h,072h,061h,024h,044h,03dh,046h,072h,06fh	; 5230  n$N=Yuhara$D=Fro
	defb 073h,074h,024h,046h,03dh,043h,06fh,06eh,06eh,065h,072h,024h,042h,03dh,043h,06ch	; 5240  st$F=Conner$B=Cl
	defb 061h,061h,072h,024h,044h,03dh,042h,061h,072h,072h,024h,041h,03dh,04eh,06fh,072h	; 5250  aar$D=Barr$A=Nor
	defb 074h,068h,024h,04ah,03dh,04dh,069h,06ch,06ch,065h,072h,024h,044h,03dh,045h,064h	; 5260  th$J=Miller$D=Ed
	defb 077h,061h,072h,064h,073h,024h,04ah,03dh,043h,06fh,06ch,062h,065h,072h,074h,024h	; 5270  wards$J=Colbert$
	defb 042h,03dh,047h,06ch,061h,073h,073h,06fh,06eh,024h,054h,03dh,04fh,07ah,061h,06bh	; 5280  B=Glasson$T=Ozak
	defb 069h,024h,044h,03dh,053h,074h,06fh,063h,06bh,074h,06fh,06eh,024h,050h,03dh,04dh	; 5290  i$D=Stockton$P=M
	defb 063h,047h,06fh,077h,061h,06eh,024h,04dh,03dh,04dh,063h,043h,075h,06dh,062h,065h	; 52a0  cGowan$M=McCumbe
	defb 072h,024h,04ah,03dh,052h,065h,06eh,06eh,065h,072h,024h,052h,03dh,04ch,06fh,068h	; 52b0  r$J=Renner$R=Loh
	defb 072h,024h,04dh,03dh,048h,061h,074h,061h,06ch,073h,06bh,079h,024h,046h,03dh,043h	; 52c0  r$M=Hatalsky$F=C
	defb 06fh,075h,070h,06ch,065h,073h,024h,04dh,03dh,044h,06fh,06eh,061h,06ch,064h,024h	; 52d0  ouples$M=Donald$
	defb 04ch,03dh,052h,06fh,062h,065h,072h,074h,073h,024h	; 52e0  L=Roberts$

; ======================================================================
; CODIGO 0x52ea..0x53a9  (191 bytes)
; ======================================================================


dia_que_hace:		; 0, 1 o 2, segun el nivel. Aqui la tabla si va sumando
	call presenta_dia		;52ea   ; la pantalla de los nombres y de los palos
nombres:
	call pinta_nombres_y_golfista		;52ed   ; el del 1 y el del 2
	call pinta_los_handicaps		;52f0   ; los de los dos
	call palos_de_salida		;52f3   ; los pone y los pinta
	xor a			;52f6   ; la primera linea
	ld (0cc77h),a		;52f7   ; 0xCC77 opcion del menu
	ld (0d5f1h),a		;52fa   ; empieza en SKIP
	call senala_linea		;52fd   ; con el boton rojo
	call 00156h		;5300   ; BIOS KILBUF - Clears keyboard buffer | KILBUF
nombres_5303:
	ld hl,nombres_5303		;5303
	push hl			;5306
	call tecla_o_mando		;5307   ; solo cuando cambia. 0A es la tecla F1
	cp 001h		;530a   ; ¿arriba?
	jr z,nombres_sube		;530c   ; a la linea de antes
	cp 005h		;530e   ; ¿abajo?
	jr z,nombres_baja		;5310   ; a la linea siguiente
	and a			;5312   ; ¿nada?
	jp nz,nombres_boton		;5313   ; entra en esa linea
	pop hl			;5316
	jr nombres_5303		;5317
tecla_o_mando:		; Solo cuando cambia. 0A es la tecla F1
	push bc			;5319
	call 08019h		;531a   ; b00 k_mando: lo que se pulsa
	jr nz,tecla_o_mando_532C		;531d
	ld a,006h		;531f   ; la fila 6
	call 00141h		;5321   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix | SNSMAT
	bit 5,a		;5324   ; la fila 6, bit 5: F1
	ld a,000h		;5326
	jr nz,tecla_o_mando_532C		;5328
	ld a,00ah		;532a
tecla_o_mando_532C:
	ld c,a			;532c
	ld a,(0cc78h)		;532d   ; 0xCC78 la tecla de antes
	cp c			;5330
	ld a,c			;5331
	ld (0cc78h),a		;5332   ; 0xCC78 la tecla de antes
	pop bc			;5335
	ret nz			;5336
	xor a			;5337
	ret			;5338
nombres_baja:		; A la linea siguiente
	call quita_senal		;5339   ; con el boton azul
	ld a,(0cc77h)		;533c   ; 0xCC77 opcion del menu
	inc a			;533f
	ld hl,0d31fh		;5340   ; con el ordenador hay una linea menos
	inc (hl)			;5343
	dec (hl)			;5344
	ld l,004h		;5345   ; cuatro lineas
	jr nz,nombres_baja_5353		;5347
	push hl			;5349
	ld hl,0c0dch		;534a   ; 0xC0DC jugadores y nivel: el bit 0, dos jugadores; el resto, el nivel
	bit 0,(hl)		;534d   ; y con dos jugadores, cinco
	pop hl			;534f
	jr z,nombres_baja_5353		;5350
	inc l			;5352
nombres_baja_5353:
	cp l			;5353
	jr c,nombres_baja_5357		;5354
	xor a			;5356
nombres_baja_5357:
	ld hl,0d326h		;5357   ; 0xD326 el dia del torneo
	dec (hl)			;535a
	inc (hl)			;535b
	jr z,nombres_baja_5368		;535c
	cp 001h		;535e
	jr nz,nombres_baja_5363		;5360
	inc a			;5362
nombres_baja_5363:
	cp 002h		;5363
	jr nz,nombres_baja_5368		;5365
	inc a			;5367
nombres_baja_5368:
	ld (0cc77h),a		;5368   ; 0xCC77 opcion del menu
	jp senala_linea		;536b   ; con el boton rojo
nombres_sube:		; A la linea de antes
	call quita_senal		;536e   ; con el boton azul
	ld a,(0cc77h)		;5371   ; 0xCC77 opcion del menu
	dec a			;5374
	jp p,nombres_sube_538B		;5375
	ld a,003h		;5378   ; la ultima
	ld hl,0d31fh		;537a   ; 0xD31F contra el ordenador
	inc (hl)			;537d
	dec (hl)			;537e
	jr nz,nombres_sube_538B		;537f
	push hl			;5381
	ld hl,0c0dch		;5382   ; 0xC0DC jugadores y nivel: el bit 0, dos jugadores; el resto, el nivel
	bit 0,(hl)		;5385
	pop hl			;5387
	jr z,nombres_sube_538B		;5388
	inc a			;538a
nombres_sube_538B:
	ld hl,0d326h		;538b   ; 0xD326 el dia del torneo
	dec (hl)			;538e
	inc (hl)			;538f
	jr z,nombres_baja_5368		;5390
	cp 002h		;5392
	jr nz,nombres_sube_5397		;5394
	dec a			;5396
nombres_sube_5397:
	cp 001h		;5397
	jr nz,nombres_baja_5368		;5399
	dec a			;539b
	jr nombres_baja_5368		;539c
nombres_boton:		; Entra en esa linea
	ld a,(0cc77h)		;539e   ; 0xCC77 opcion del menu
	ld hl,053a9h		;53a1
	call palabra_de_tabla		;53a4   ; DE = la palabra A de la tabla HL
	ex de,hl			;53a7
	jp (hl)			;53a8

; ----------------------------------------------------------------------
; DATOS t_nombres: Lo que hace cada linea
;   0x53a9..0x53b3  (10 bytes)
DATA_t_nombres:
	defb 0b3h,053h,0bah,053h,043h,054h,0aeh,054h,0bdh,054h	; 53a9  .S.SCT.T.T

; ======================================================================
; CODIGO 0x53b3..0x5585  (466 bytes)
; ======================================================================


nombres_acaba:		; Y cada uno empieza con el primer palo que lleve
	ld a,(0cc78h)		;53b3   ; 0xCC78 la tecla de antes
	inc a			;53b6
	ret nz			;53b7
	pop hl			;53b8
	ret			;53b9
escribe_nombre_1:		; Y luego su handicap
	call 00156h		;53ba   ; BIOS KILBUF - Clears keyboard buffer | KILBUF
	ld hl,00a09h		;53bd
	call borra_nombre		;53c0   ; catorce blancos
	call pon_recuadro		;53c3   ; el cursor
	ld de,0ffffh		;53c6
	ld (0c43ah),hl		;53c9   ; 0xC43A donde se despliega una pantalla o un dibujo
	ld hl,0d07dh		;53cc   ; 0xD07D nombre del 1
	ld (0c43ch),hl		;53cf
	ld a,00dh		;53d2   ; trece letras
	ld (0d0aeh),a		;53d4   ; 0xD0AE lo que ha sacado en el hoyo
escribe_nombre_1_53D7:
	call 0009fh		;53d7   ; BIOS CHGET - One character input (waiting) | CHGET
	call letra_de_nombre		;53da   ; letras, cifras, el blanco, el punto y el apostrofo
	jr c,escribe_nombre_1_53E1		;53dd
	jr escribe_nombre_1_53D7		;53df
escribe_nombre_1_53E1:
	ld de,0d0abh		;53e1   ; 0xD0AB handicap del 1
	ld hl,00a1ah		;53e4
escribe_handicap:		; En PRO no hay
	ld a,(0c0dch)		;53e7   ; 0xC0DC jugadores y nivel: el bit 0, dos jugadores; el resto, el nivel
	cp 004h		;53ea   ; ¿PRO?
	jp nc,nombres_baja		;53ec   ; a la linea siguiente
	ld a,(0d07bh)		;53ef   ; 0xD07B juego: 0 por golpes, 1 por hoyos, 2 a 5 torneo de 1 a 4 dias
	dec a			;53f2   ; ni en match play
	jp z,nombres_baja		;53f3   ; a la linea siguiente
	push hl			;53f6
	push de			;53f7
	push hl			;53f8
	ld a,020h		;53f9
	call 08013h		;53fb   ; b00 k_casilla: una casilla de la hoja
	inc l			;53fe
	call 08013h		;53ff   ; b00 k_casilla: una casilla de la hoja
	call 00156h		;5402   ; BIOS KILBUF - Clears keyboard buffer | KILBUF
	pop hl			;5405
	call pon_recuadro		;5406   ; el cursor
	ld de,0ffffh		;5409
	ld (0c43ah),hl		;540c   ; 0xC43A donde se despliega una pantalla o un dibujo
	ld hl,0c43eh		;540f   ; lo que se escriba, aqui
	ld (0c43ch),hl		;5412
	ld a,001h		;5415   ; dos cifras
	ld (0d0aeh),a		;5417   ; 0xD0AE lo que ha sacado en el hoyo
escribe_handicap_541A:
	call 0009fh		;541a   ; BIOS CHGET - One character input (waiting) | CHGET
	call letra_de_numero		;541d   ; solo cifras
	jr c,escribe_handicap_5424		;5420
	jr escribe_handicap_541A		;5422
escribe_handicap_5424:
	ld hl,0c43eh		;5424
	call a_numero		;5427   ; HL = lo escrito
	ld a,l			;542a
	ld hl,0d07bh		;542b   ; 0xD07B juego: 0 por golpes, 1 por hoyos, 2 a 5 torneo de 1 a 4 dias
	dec (hl)			;542e
	ld c,024h		;542f   ; 36
	jr nz,escribe_handicap_tope		;5431   ; 36 como mucho, o 18 si es por hoyos
	ld c,012h		;5433   ; 18
escribe_handicap_tope:		; 36 como mucho, o 18 si es por hoyos
	inc (hl)			;5435
	cp c			;5436
	jr c,escribe_handicap_tope_543A		;5437
	ld a,c			;5439
escribe_handicap_tope_543A:
	pop hl			;543a
	ld (hl),a			;543b
	pop hl			;543c
	call dos_cifras		;543d   ; hasta 99, sin el cero de delante
	jp nombres_baja		;5440   ; a la linea siguiente
escribe_nombre_2:		; O que golfista lleva el ordenador
	ld a,(0c0dch)		;5443   ; 0xC0DC jugadores y nivel: el bit 0, dos jugadores; el resto, el nivel
	rrca			;5446   ; acarreo si juegan dos
	jr c,elige_golfista_5461		;5447
elige_golfista:		; Contra el ordenador: izquierda y derecha pasan por los cien
	call tecla_o_mando		;5449   ; solo cuando cambia. 0A es la tecla F1
	ld hl,elige_golfista		;544c
	push hl			;544f
	cp 003h		;5450   ; ¿derecha?
	jr z,golfista_siguiente		;5452   ; despues del ultimo, el primero
	cp 007h		;5454   ; ¿izquierda?
	jr z,golfista_anterior		;5456   ; antes del primero, el ultimo
	pop hl			;5458
	cp 001h		;5459   ; ¿arriba?
	ret z			;545b
	cp 005h		;545c   ; ¿abajo?
	ret z			;545e
	jr elige_golfista		;545f   ; contra el ordenador
elige_golfista_5461:
	call 00156h		;5461   ; BIOS KILBUF - Clears keyboard buffer | KILBUF
	ld hl,00b09h		;5464
	call borra_nombre		;5467   ; catorce blancos
	call pon_recuadro		;546a   ; el cursor
	ld de,0ffffh		;546d
	ld (0c43ah),hl		;5470   ; 0xC43A donde se despliega una pantalla o un dibujo
	ld hl,0d08ch		;5473   ; 0xD08C nombre del 2
	ld (0c43ch),hl		;5476
	ld a,00dh		;5479   ; trece letras
	ld (0d0aeh),a		;547b   ; 0xD0AE lo que ha sacado en el hoyo
elige_golfista_547E:
	call 0009fh		;547e   ; BIOS CHGET - One character input (waiting) | CHGET
	call letra_de_nombre		;5481   ; letras, cifras, el blanco, el punto y el apostrofo
	jr c,elige_golfista_5488		;5484
	jr elige_golfista_547E		;5486
elige_golfista_5488:
	ld de,0d0ach		;5488   ; 0xD0AC handicap del 2
	ld hl,00b1ah		;548b
	jp escribe_handicap		;548e   ; en PRO no hay
golfista_siguiente:		; Despues del ultimo, el primero
	ld a,(0d17fh)		;5491   ; 0xD17F que golfista lleva el ordenador
	inc a			;5494
golfista_siguiente_5495:
	ld (0d17fh),a		;5495   ; 0xD17F que golfista lleva el ordenador
	cp 064h		;5498   ; cien
	jp c,pinta_nombre_del_ordenador		;549a   ; el que se haya elegido
	xor a			;549d
	jr golfista_siguiente_5495		;549e
golfista_anterior:		; Antes del primero, el ultimo
	ld a,(0d17fh)		;54a0   ; 0xD17F que golfista lleva el ordenador
golfista_anterior_54A3:
	dec a			;54a3
	ld (0d17fh),a		;54a4   ; 0xD17F que golfista lleva el ordenador
	jp p,pinta_nombre_del_ordenador		;54a7   ; el que se haya elegido
	ld a,064h		;54aa
	jr golfista_anterior_54A3		;54ac
palos_1:		; La bolsa del 1
	ld de,0d5fbh		;54ae   ; 0xD5FB los palos que lleva el 1
	ld hl,01109h		;54b1
	call pon_recuadro		;54b4   ; el cursor
	call elige_palos		;54b7   ; izquierda, derecha y el boton
	jp nombres_baja		;54ba   ; a la linea siguiente
palos_2:		; La bolsa del 2
	ld de,0d60dh		;54bd   ; 0xD60D los palos que lleva el 2
	ld hl,01209h		;54c0
	call pon_recuadro		;54c3   ; el cursor
	call elige_palos		;54c6   ; izquierda, derecha y el boton
	jp nombres_baja		;54c9   ; a la linea siguiente
elige_palos:		; Izquierda, derecha y el boton
	push hl			;54cc
	call 00156h		;54cd   ; BIOS KILBUF - Clears keyboard buffer | KILBUF
	pop hl			;54d0
	xor a			;54d1
	ld (0d0aeh),a		;54d2   ; 0xD0AE lo que ha sacado en el hoyo
elige_palos_54D5:
	ld bc,elige_palos_54D5		;54d5
	call tecla_o_mando		;54d8   ; solo cuando cambia. 0A es la tecla F1
	cp 001h		;54db   ; ¿arriba?
	jp z,quita_recuadro		;54dd   ; el cursor, fuera
	cp 005h		;54e0   ; ¿abajo?
	jp z,quita_recuadro		;54e2   ; el cursor, fuera
	push bc			;54e5
	cp 003h		;54e6   ; ¿derecha?
	jr z,palo_siguiente		;54e8   ; despues del ultimo, el primero
	cp 007h		;54ea   ; ¿izquierda?
	jr z,palo_anterior		;54ec   ; antes del primero, el ultimo
	inc a			;54ee
	jr z,quita_o_pone_palo		;54ef   ; trece, que con el putter hacen los catorce del reglamento
	inc a			;54f1
	jr z,quita_o_pone_palo		;54f2   ; trece, que con el putter hacen los catorce del reglamento
	ret			;54f4
palo_siguiente:		; Despues del ultimo, el primero
	ld a,(0d0aeh)		;54f5   ; 0xD0AE lo que ha sacado en el hoyo
	inc l			;54f8
	inc a			;54f9
	cp 011h		;54fa   ; diecisiete palos
	jr c,palo_siguiente_5501		;54fc
	xor a			;54fe
	ld l,009h		;54ff
palo_siguiente_5501:
	ld (0d0aeh),a		;5501   ; 0xD0AE lo que ha sacado en el hoyo
	jp pon_recuadro		;5504   ; el cursor
palo_anterior:		; Antes del primero, el ultimo
	ld a,(0d0aeh)		;5507   ; 0xD0AE lo que ha sacado en el hoyo
	dec l			;550a
	dec a			;550b
	jp p,palo_siguiente_5501		;550c
	ld a,010h		;550f   ; el ultimo
	ld l,019h		;5511
	jr palo_siguiente_5501		;5513
quita_o_pone_palo:		; Trece, que con el putter hacen los catorce del reglamento
	push de			;5515
	push hl			;5516
	ex de,hl			;5517
	push hl			;5518
	ld a,(0d0aeh)		;5519   ; 0xD0AE lo que ha sacado en el hoyo
	call a_en_de		;551c   ; con signo
	add hl,de			;551f
	ld a,(hl)			;5520
	ex de,hl			;5521
	pop hl			;5522
	and a			;5523
	ld a,05ch		;5524   ; azul: no va
	ld c,000h		;5526
	jr nz,quita_o_pone_palo_5543		;5528   ; cuenta los que hay
	ld bc,01100h		;552a   ; los 17
	xor a			;552d
quita_o_pone_palo_552E:
	ld a,(hl)			;552e
	inc hl			;552f
	and a			;5530
	jr z,quita_o_pone_palo_5534		;5531
	inc c			;5533
quita_o_pone_palo_5534:
	djnz quita_o_pone_palo_552E		;5534   ; ya son trece: no cabe otro
	ld a,00ch		;5536
	cp c			;5538
	ld a,05dh		;5539   ; rojo: va
	ld c,0ffh		;553b
	jr nc,quita_o_pone_palo_5543		;553d
	ld a,05ch		;553f
	ld c,000h		;5541
quita_o_pone_palo_5543:
	ex de,hl			;5543
	ld (hl),c			;5544
	ex de,hl			;5545
	pop hl			;5546
	call quita_recuadro		;5547   ; el cursor, fuera
	call 08013h		;554a   ; b00 k_casilla: una casilla de la hoja
	call pon_recuadro		;554d   ; el cursor
	pop de			;5550
	ret			;5551
palos_de_salida:		; Los pone y los pinta
	ld hl,05585h		;5552
	ld de,0d5fbh		;5555   ; 0xD5FB los palos que lleva el 1
	ld bc,00024h		;5558   ; las dos bolsas
	ldir		;555b   ; copiado
	ld hl,01109h		;555d
	ld de,0d5fbh		;5560   ; 0xD5FB los palos que lleva el 1
	ld b,011h		;5563   ; 17
palos_de_salida_5565:
	call pinta_palo_elegido		;5565   ; rojo si va y azul si no
	djnz palos_de_salida_5565		;5568
	ld hl,01209h		;556a
	ld de,0d60dh		;556d   ; 0xD60D los palos que lleva el 2
	ld b,011h		;5570
palos_de_salida_5572:
	call pinta_palo_elegido		;5572   ; rojo si va y azul si no
	djnz palos_de_salida_5572		;5575
	ret			;5577
pinta_palo_elegido:		; Rojo si va y azul si no
	ld a,(de)			;5578
	inc de			;5579
	and a			;557a
	ld a,05ch		;557b   ; azul
	jr z,pinta_palo_elegido_5580		;557d
	inc a			;557f
pinta_palo_elegido_5580:
	call 08013h		;5580   ; b00 k_casilla: una casilla de la hoja
	inc l			;5583
	ret			;5584

; ----------------------------------------------------------------------
; DATOS t_palos_de_salida: Los que se llevan de salida: todos menos cuatro. 17
;   y el putter, dos veces
;   0x5585..0x55a9  (36 bytes)
DATA_t_palos_de_salida:
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5585  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5595  ................
	defb 0ffh,0ffh,0ffh,0ffh	; 55a5

; ======================================================================
; CODIGO 0x55a9..0x55be  (21 bytes)
; ======================================================================


senala_linea:		; Con el boton rojo
	ld a,05dh		;55a9   ; rojo
senala_linea_con:		; En la linea en la que se esta
	push af			;55ab
	ld a,(0cc77h)		;55ac   ; 0xCC77 opcion del menu
	ld hl,055beh		;55af
	call palabra_de_tabla		;55b2   ; DE = la palabra A de la tabla HL
	ex de,hl			;55b5
	pop af			;55b6
	jp 08013h		;55b7   ; b00 k_casilla: una casilla de la hoja
quita_senal:		; Con el boton azul
	ld a,05ch		;55ba   ; azul
	jr senala_linea_con		;55bc   ; en la linea en la que se esta

; ----------------------------------------------------------------------
; DATOS t_sitios_lineas: Fila y columna de cada linea
;   0x55be..0x55c8  (10 bytes)
DATA_t_sitios_lineas:
	defb 004h,006h,004h,00ah,004h,00bh,004h,011h,004h,012h	; 55be  ..........

; ======================================================================
; CODIGO 0x55c8..0x56ef  (295 bytes)
; ======================================================================


pinta_los_handicaps:		; Los de los dos
	ld hl,00a1ah		;55c8
	ld a,(0d0abh)		;55cb   ; 0xD0AB handicap del 1
	call dos_cifras		;55ce   ; hasta 99, sin el cero de delante
	ld a,(0d0ach)		;55d1   ; 0xD0AC handicap del 2
	ld hl,00b1ah		;55d4
	jp dos_cifras		;55d7   ; hasta 99, sin el cero de delante
pinta_nombres_y_golfista:		; El del 1 y el del 2
	ld de,0d07dh		;55da   ; 0xD07D nombre del 1
	ld hl,00a09h		;55dd
	call texto		;55e0   ; DE
	ld de,0d08ch		;55e3   ; 0xD08C nombre del 2
	ld a,(0c0dch)		;55e6   ; 0xC0DC jugadores y nivel: el bit 0, dos jugadores; el resto, el nivel
	rrca			;55e9   ; acarreo si juegan dos
	jr c,pinta_nombre_del_ordenador_5607		;55ea
pinta_nombre_del_ordenador:		; El que se haya elegido
	ld hl,00b09h		;55ec
	call borra_nombre		;55ef   ; catorce blancos
	ld a,(0d17fh)		;55f2   ; 0xD17F que golfista lleva el ordenador
	call nombre_de		;55f5   ; DE = el nombre
	ld hl,0d08ch		;55f8   ; 0xD08C nombre del 2
	push hl			;55fb
pinta_nombre_del_ordenador_55FC:
	ld a,(de)			;55fc
	cp 024h		;55fd
	ld (hl),a			;55ff
	jr z,pinta_nombre_del_ordenador_5606		;5600
	inc de			;5602
	inc hl			;5603
	jr pinta_nombre_del_ordenador_55FC		;5604
pinta_nombre_del_ordenador_5606:
	pop de			;5606
pinta_nombre_del_ordenador_5607:
	ld hl,00b09h		;5607
	jp texto		;560a   ; DE
borra_nombre:		; Catorce blancos
	push hl			;560d
	ld b,00eh		;560e   ; catorce
	ld a,020h		;5610
borra_nombre_5612:
	call 08013h		;5612   ; b00 k_casilla: una casilla de la hoja
	inc l			;5615
	djnz borra_nombre_5612		;5616
	pop hl			;5618
	ret			;5619
letra_de_nombre:		; Letras, cifras, el blanco, el punto y el apostrofo
	cp 020h		;561a   ; el blanco?
	jr z,mete_letra		;561c   ; si cabe
	cp 02eh		;561e   ; el punto?
	jr z,mete_punto		;5620   ; con el dibujo del punto
	cp 027h		;5622   ; el apostrofo?
	jr z,mete_apostrofo		;5624   ; con el dibujo del apostrofo
	ld bc,0415ah		;5626   ; de la A a la Z
	call entre_b_y_c		;5629   ; z si esta entre los dos
	jr z,mete_letra		;562c   ; si cabe
	ld bc,0617ah		;562e   ; de la a a la z
	call entre_b_y_c		;5631   ; z si esta entre los dos
	jr z,mete_letra		;5634   ; si cabe
letra_de_numero:		; Solo cifras
	ld bc,03039h		;5636   ; del 0 al 9
	call entre_b_y_c		;5639   ; z si esta entre los dos
	jr z,mete_letra		;563c   ; si cabe
	cp 00dh		;563e   ; RETURN
	jr z,acaba_de_escribir		;5640   ; con acarreo
	cp 008h		;5642   ; BS
	jr z,borra_letra		;5644   ; la ultima
	and a			;5646
	ret			;5647
borra_letra:		; La ultima
	ld a,d			;5648
	and e			;5649
	inc a			;564a
	ret z			;564b
	ld a,020h		;564c   ; un blanco
	ld hl,(0c43ah)		;564e   ; 0xC43A donde se despliega una pantalla o un dibujo
	add hl,de			;5651
	call quita_recuadro		;5652   ; el cursor, fuera
	call 08013h		;5655   ; b00 k_casilla: una casilla de la hoja
	call pon_recuadro		;5658   ; el cursor
	ld hl,(0c43ch)		;565b
	add hl,de			;565e
	ld (hl),024h		;565f   ; y acaba ahi
	dec de			;5661
	ret			;5662
acaba_de_escribir:		; Con acarreo
	call quita_recuadro		;5663   ; el cursor, fuera
	ld a,0ffh		;5666
	and a			;5668
	scf			;5669
	ret			;566a
mete_letra:		; Si cabe
	inc de			;566b
	ld hl,(0d0aeh)		;566c   ; 0xD0AE lo que ha sacado en el hoyo
	ld h,000h		;566f
	and a			;5671
	sbc hl,de		;5672   ; cabe?
	jr nc,mete_letra_567C		;5674
	ld de,(0d0aeh)		;5676   ; 0xD0AE lo que ha sacado en el hoyo
	ld d,000h		;567a
mete_letra_567C:
	ld hl,(0c43ah)		;567c   ; 0xC43A donde se despliega una pantalla o un dibujo
	add hl,de			;567f
	call quita_recuadro		;5680   ; el cursor, fuera
	call 08013h		;5683   ; b00 k_casilla: una casilla de la hoja
	call pon_recuadro		;5686   ; el cursor
	ld hl,(0c43ch)		;5689
	add hl,de			;568c
	ld (hl),a			;568d
	inc hl			;568e
	ld (hl),024h		;568f   ; y acaba ahi
	and a			;5691
	ret			;5692
mete_punto:		; Con el dibujo del punto
	ld a,03dh		;5693
	jr mete_letra		;5695   ; si cabe
mete_apostrofo:		; Con el dibujo del apostrofo
	ld a,05bh		;5697
	jr mete_letra		;5699   ; si cabe
entre_b_y_c:		; Z si esta entre los dos
	cp b			;569b
	ret c			;569c
	inc c			;569d
	cp c			;569e
	ret nc			;569f
	ld b,a			;56a0
	xor a			;56a1
	ld a,b			;56a2
	ret			;56a3
a_numero:		; HL = lo escrito
	push hl			;56a4
	ld hl,00000h		;56a5
	pop bc			;56a8
a_numero_56A9:
	ld a,(bc)			;56a9
	cp 024h		;56aa   ; un $ acaba el texto
	ret z			;56ac
	inc bc			;56ad
	call cifra		;56ae   ; acarreo si no lo es
	ret c			;56b1
	call por_diez		;56b2   ; HL x 10
	call a_en_de		;56b5   ; con signo
	add hl,de			;56b8   ; y suma la cifra
	jr a_numero_56A9		;56b9
cifra:		; Acarreo si no lo es
	cp 03ah		;56bb
	jr nc,cifra_56C5		;56bd
	cp 030h		;56bf
	ret c			;56c1
	sub 030h		;56c2
	ret			;56c4
cifra_56C5:
	scf			;56c5   ; no es una cifra
	ret			;56c6
por_diez:		; HL x 10
	add hl,hl			;56c7
	ld d,h			;56c8
	ld e,l			;56c9
	add hl,hl			;56ca   ; x2
	add hl,hl			;56cb   ; x4
	add hl,de			;56cc
	ret			;56cd
a_en_de:		; Con signo
	ld e,a			;56ce
	ld d,000h		;56cf
	and a			;56d1
	ret p			;56d2
	dec d			;56d3
	ret			;56d4
pon_recuadro:		; El cursor
	push af			;56d5
	push hl			;56d6
	sla l		;56d7
	sla l		;56d9
	sla l		;56db
	sla h		;56dd
	sla h		;56df
	sla h		;56e1
	call 0802bh		;56e3   ; b00 k_pon_mira: el recuadro de elegir
	pop hl			;56e6
	pop af			;56e7
	ret			;56e8
quita_recuadro:		; El cursor, fuera
	push af			;56e9
	call 0802eh		;56ea   ; b00 k_quita_mira: y quitarlo
	pop af			;56ed
	ret			;56ee

; ----------------------------------------------------------------------
; DATOS p_clasificacion: La pantalla de la clasificacion, comprimida (manera
;   0)
;   0x56ef..0x57ca  (219 bytes)
DATA_p_clasificacion:
	defb 001h,0c0h,040h,000h,001h,059h,002h,003h,000h,000h,021h,021h,094h,08fh,095h,092h	; 56ef  ..@..Y....!!....
	defb 08eh,081h,08dh,085h,08eh,094h,021h,092h,081h,08eh,08bh,089h,08eh,087h,042h,021h	; 56ff  ......!.......B!
	defb 084h,081h,099h,021h,021h,000h,000h,00ah,059h,00bh,00ch,000h,000h,012h,0a0h,0a1h	; 570f  ...!!...Y.......
	defb 0a2h,040h,09ch,0a3h,0a4h,0a5h,0a6h,0a7h,043h,09ch,0a8h,0a9h,0aah,0abh,0ach,0adh	; 571f  .@......C.......
	defb 0aeh,0afh,09dh,09eh,09fh,013h,000h,000h,007h,059h,008h,009h,000h,000h,010h,059h	; 572f  .........Y.....Y
	defb 020h,011h,000h,000h,010h,059h,020h,011h,000h,000h,010h,059h,020h,011h,000h,000h	; 573f   ....Y ....Y ...
	defb 010h,059h,020h,011h,000h,000h,010h,059h,020h,011h,000h,000h,010h,059h,020h,011h	; 574f  .Y ....Y ....Y .
	defb 000h,000h,010h,059h,020h,011h,000h,000h,010h,059h,020h,011h,000h,000h,010h,059h	; 575f  ...Y ....Y ....Y
	defb 020h,011h,000h,000h,010h,059h,020h,011h,000h,000h,010h,059h,020h,011h,000h,000h	; 576f   ....Y ....Y ...
	defb 010h,059h,020h,011h,000h,000h,010h,059h,020h,011h,000h,000h,010h,059h,020h,011h	; 577f  .Y ....Y ....Y .
	defb 000h,000h,010h,059h,020h,011h,000h,000h,00dh,055h,00eh,022h,00eh,00eh,023h,00fh	; 578f  ...Y ....U."..#.
	defb 000h,000h,052h,021h,088h,083h,090h,021h,024h,025h,026h,027h,021h,000h,000h,021h	; 579f  ..R!...!$%&'!..!
	defb 021h,08ch,085h,096h,085h,08ch,080h,04eh,021h,028h,029h,02ah,02bh,021h,000h,000h	; 57af  !......N!()*+!..
	defb 004h,055h,005h,02ch,02dh,02eh,02fh,006h,000h,040h,040h	; 57bf  .U.,-./..@@

; ----------------------------------------------------------------------
; DATOS p_tarjeta: La tarjeta, comprimida
;   0x57ca..0x5932  (360 bytes)
DATA_p_tarjeta:
	defb 000h,0e0h,0e0h,000h,001h,0e5h,002h,0e7h,002h,0e0h,001h,0e5h,002h,003h,000h,000h	; 57ca  ................
	defb 021h,021h,0bdh,088h,081h,08ch,021h,083h,08fh,095h,08eh,094h,092h,099h,021h,083h	; 57da  !!....!.......!.
	defb 08ch,095h,082h,0bdh,0e2h,021h,0e6h,021h,000h,000h,021h,00ah,0e4h,00bh,0e6h,00bh	; 57ea  .....!.!..!.....
	defb 00ch,00ah,0e6h,00bh,0e4h,00bh,00ch,021h,000h,000h,021h,010h,0b0h,0b1h,0b4h,0b5h	; 57fa  .......!..!.....
	defb 0b6h,0b7h,0b8h,0b9h,09ch,0bah,0bbh,0bch,011h,010h,0b2h,0b3h,0b4h,0b5h,0b6h,0b7h	; 580a  ................
	defb 0b8h,0b9h,09ch,0bah,0bbh,0bch,011h,021h,000h,000h,021h,007h,0e4h,008h,0e6h,008h	; 581a  .......!..!.....
	defb 009h,007h,0e6h,008h,0e4h,008h,009h,021h,000h,000h,021h,010h,0e4h,020h,0e6h,020h	; 582a  .......!..!.. .
	defb 011h,010h,0e6h,020h,0e4h,020h,011h,021h,000h,0e0h,014h,0e0h,015h,0e0h,016h,0e0h	; 583a  ... . .!........
	defb 017h,0e0h,014h,0e0h,015h,0e0h,016h,0e0h,017h,0e0h,014h,0e0h,015h,0e0h,016h,0e0h	; 584a  ................
	defb 017h,0e0h,014h,0e0h,015h,0e0h,016h,0e0h,017h,0e0h,014h,0e0h,015h,0e0h,016h,0e0h	; 585a  ................
	defb 017h,0e0h,014h,0e0h,015h,0e0h,016h,0e0h,017h,0e0h,014h,0e0h,015h,0e0h,016h,0e0h	; 586a  ................
	defb 017h,0e0h,014h,0e0h,015h,0e0h,016h,0e0h,017h,0e0h,010h,0e0h,011h,0e0h,012h,0e0h	; 587a  ................
	defb 013h,000h,021h,010h,020h,04fh,055h,054h,060h,0e2h,020h,060h,0e2h,020h,011h,010h	; 588a  ..!. OUT`. `. ..
	defb 020h,049h,04eh,020h,060h,020h,020h,020h,060h,0e2h,020h,011h,021h,000h,000h,021h	; 589a   IN `   `. .!..!
	defb 00dh,0e4h,00eh,0e6h,00eh,00fh,0e0h,012h,0e0h,013h,0e0h,008h,0e0h,009h,010h,020h	; 58aa  ...............
	defb 03eh,03fh,020h,060h,020h,020h,0e0h,03fh,000h,021h,010h,031h,060h,0e2h,020h,0e0h	; 58ba  >? `  .?.!.1`. .
	defb 015h,010h,0c4h,0c5h,0c6h,0c7h,060h,020h,020h,0e0h,03fh,000h,021h,010h,032h,060h	; 58ca  ......`  .?.!.2`
	defb 0e2h,020h,0e0h,015h,010h,0e3h,020h,060h,020h,020h,0e0h,03fh,0e0h,040h,0e0h,041h	; 58da  . .... `  .?.@.A
	defb 00dh,0e6h,00eh,00eh,022h,00eh,00eh,023h,00fh,021h,000h,000h,021h,021h,083h,08fh	; 58ea  ...."..#.!..!!..
	defb 095h,092h,093h,085h,080h,0e5h,021h,0e7h,021h,021h,024h,025h,026h,027h,021h,021h	; 58fa  ......!.!!$%&'!!
	defb 000h,000h,021h,021h,08ch,085h,096h,085h,08ch,080h,0e6h,021h,0e0h,056h,021h,028h	; 590a  ..!!.......!.V!(
	defb 029h,02ah,02bh,021h,021h,000h,000h,004h,0e5h,005h,0e7h,005h,0e0h,05dh,005h,02ch	; 591a  )*+!!........].,
	defb 02dh,02eh,02fh,005h,006h,000h,0e0h,0ffh	; 592a  -./.....

; ----------------------------------------------------------------------
; DATOS p_nombres: La de los nombres y los palos, comprimida
;   0x5932..0x5abe  (396 bytes)
DATA_p_nombres:
	defb 001h,0f0h,0a0h,000h,001h,0afh,002h,0a7h,002h,003h,000h,000h,021h,021h,0afh,0bdh	; 5932  ............!!..
	defb 0a5h,0bdh,021h,021h,000h,000h,0afh,021h,0a9h,021h,000h,000h,0a0h,021h,087h,081h	; 5942  ..!!...!.!...!..
	defb 08dh,085h,0abh,021h,0dah,0dbh,0dch,0ddh,0deh,0dfh,0a0h,021h,000h,000h,021h,021h	; 5952  ...!.......!..!!
	defb 00ah,0abh,00bh,00ch,0a0h,021h,0e0h,0e1h,0e4h,0e5h,0e8h,0e9h,0a0h,021h,000h,000h	; 5962  .....!.......!..
	defb 021h,021h,010h,05ch,0aah,020h,011h,0a0h,021h,0e2h,0e3h,0e6h,0e7h,0eah,0ebh,0a0h	; 5972  !!.\. ..!.......
	defb 021h,000h,000h,021h,021h,00dh,0abh,00eh,00fh,0a0h,021h,07ch,07dh,07ch,07dh,07ch	; 5982  !..!!.....!|}|}|
	defb 07dh,0a0h,021h,000h,000h,0a0h,021h,08eh,081h,08dh,085h,0afh,021h,0a2h,021h,000h	; 5992  }.!...!.....!.!.
	defb 000h,021h,021h,00ah,0a1h,00bh,0cbh,0abh,00bh,0cbh,0a1h,00bh,00ch,021h,021h,000h	; 59a2  .!!..........!!.
	defb 000h,021h,021h,010h,05ch,031h,055h,050h,07bh,0abh,020h,07bh,03eh,03fh,020h,020h	; 59b2  .!!.\1UP{. {>?
	defb 011h,021h,021h,000h,000h,021h,021h,010h,05ch,032h,055h,050h,07bh,0abh,020h,07bh	; 59c2  .!!..!!.\2UP{. {
	defb 03eh,03fh,020h,020h,011h,021h,021h,000h,000h,021h,021h,00dh,0a1h,00eh,0cch,0abh	; 59d2  >?  .!!..!!.....
	defb 00eh,0cch,0a1h,00eh,00fh,021h,021h,000h,000h,0a0h,021h,083h,08ch,095h,082h,0afh	; 59e2  .....!!...!.....
	defb 021h,0a2h,021h,000h,000h,021h,021h,00ah,0a1h,00bh,0cbh,0afh,00bh,00bh,00ch,021h	; 59f2  !.!..!!........!
	defb 021h,000h,000h,021h,021h,010h,043h,04ch,055h,042h,07bh,031h,032h,033h,034h,035h	; 5a02  !..!!.CLUB{12345
	defb 036h,031h,032h,033h,034h,035h,036h,037h,038h,039h,050h,053h,060h,050h,011h,021h	; 5a12  6123456789PS`P.!
	defb 021h,000h,000h,021h,021h,010h,0a1h,020h,07bh,0a3h,01ch,0a6h,049h,057h,057h,060h	; 5a22  !..!!.. {...IWW`
	defb 054h,011h,021h,021h,000h,000h,021h,021h,010h,05ch,031h,055h,050h,07bh,0aeh,05ch	; 5a32  T.!!..!!.\1UP{.\
	defb 060h,05dh,011h,021h,021h,000h,000h,021h,021h,010h,05ch,032h,055h,050h,07bh,0aeh	; 5a42  `].!!..!!.\2UP{.
	defb 05ch,060h,05dh,011h,021h,021h,000h,000h,021h,021h,00dh,0a1h,00eh,0cch,0afh,00eh	; 5a52  \`].!!..!!......
	defb 00eh,00fh,021h,021h,000h,000h,0afh,021h,0a9h,021h,000h,000h,0a0h,021h,08eh,08fh	; 5a62  ..!!...!.!...!..
	defb 094h,085h,0aeh,021h,01eh,021h,021h,01fh,021h,021h,000h,000h,0a0h,021h,088h,081h	; 5a72  ...!.!!.!!...!..
	defb 08eh,084h,089h,083h,081h,090h,080h,0d0h,09bh,0a7h,021h,024h,025h,026h,027h,021h	; 5a82  ..........!$%&'!
	defb 021h,000h,000h,0a0h,021h,08eh,095h,08dh,082h,085h,092h,0cdh,0ceh,0cfh,083h,08ch	; 5a92  !...!...........
	defb 095h,082h,093h,080h,0d1h,09bh,0d1h,0d4h,021h,021h,028h,029h,02ah,02bh,021h,021h	; 5aa2  ........!!()*+!!
	defb 000h,000h,004h,0afh,005h,0a2h,005h,02ch,02dh,02eh,02fh,005h	; 5ab2  .......,-./.

; ----------------------------------------------------------------------
; DATOS cola_pantallas: Sin usar
;   0x5abe..0x5ac2  (4 bytes)
DATA_cola_pantallas:
	defb 006h,000h,0a0h,0a0h	; 5abe

; ----------------------------------------------------------------------
; DATOS resto_texto_hex: Un trozo de un fichero en hexadecimal, escrito con
;   letras: 37AFC11C3E1A... Sera de cuando se preparo la ROM. La otra version
;   no lo lleva
;   0x5ac2..0x5b00  (62 bytes)
DATA_resto_texto_hex:
	defb 033h,037h,041h,046h,043h,031h,031h,043h,033h,045h,031h,041h,046h,041h,046h,041h	; 5ac2  37AFC11C3E1AFAFA
	defb 030h,030h,031h,041h,033h,045h,030h,030h,032h,034h,034h,030h,045h,042h,030h,030h	; 5ad2  001A3E002440EB00
	defb 033h,044h,045h,030h,045h,030h,030h,030h,042h,046h,042h,037h,030h,030h,030h,038h	; 5ae2  3DE0E000BFB70008
	defb 030h,038h,044h,045h,042h,031h,038h,046h,00dh,00ah,03ah,032h,030h,035h	; 5af2  08DEB18F..:205

; ----------------------------------------------------------------------
; DATOS h_letras_marcador: La hoja 4, comprimida: el marcador
;   0x5b00..0x707c  (5500 bytes)
DATA_h_letras_marcador:
	defb 094h,094h,0beh,005h,0ffh,0beh,004h,094h,0beh,003h,0ffh,0beh,004h,094h,0beh,005h	; 5b00  ................
	defb 0ffh,0beh,003h,094h,0beh,005h,0ffh,0beh,005h,094h,0beh,003h,0ffh,094h,094h,0beh	; 5b10  ................
	defb 006h,0ffh,0beh,003h,094h,0beh,005h,0ffh,094h,094h,0beh,007h,0ffh,094h,094h,0beh	; 5b20  ................
	defb 005h,0ffh,0beh,003h,094h,0beh,005h,0ffh,0beh,009h,094h,0beh,003h,002h,0beh,011h	; 5b30  ................
	defb 094h,04ch,0beh,00bh,002h,018h,07ch,0bfh,0bch,0dch,0bfh,0bch,07ch,018h,0afh,06bh	; 5b40  .L....|.....|..k
	defb 0afh,06bh,06bh,000h,06bh,0afh,06bh,0b3h,06bh,000h,06bh,06bh,0afh,06bh,000h,06bh	; 5b50  .kk.k.k.k.kk.k.k
	defb 000h,06bh,06bh,0afh,06bh,0b0h,06bh,0b4h,0beh,004h,06bh,0afh,06bh,0afh,06bh,06bh	; 5b60  .kk.k.k...k.k.kk
	defb 000h,06bh,0afh,0beh,004h,06bh,0b0h,06bh,0afh,06bh,06bh,000h,06bh,000h,06bh,000h	; 5b70  .k...k.k.kk.k.k.
	defb 06bh,06bh,0afh,06bh,0bdh,0bah,04eh,0b1h,0beh,004h,016h,0bdh,0b1h,06bh,0b3h,06bh	; 5b80  kk.k..N......k.k
	defb 06bh,0b3h,06bh,06bh,0b4h,06bh,000h,06bh,0bdh,000h,06bh,06bh,000h,06bh,0b0h,06bh	; 5b90  k.kk.k.k..kk.k.k
	defb 000h,06bh,0bdh,000h,0beh,006h,06bh,0bdh,0b7h,016h,0afh,088h,088h,016h,0bdh,0bah	; 5ba0  .k....k.........
	defb 06bh,0afh,06bh,0b0h,06bh,06bh,0afh,06bh,000h,06bh,000h,06bh,0b4h,0beh,004h,06bh	; 5bb0  k.k.kk.k.k.k...k
	defb 0b2h,0beh,003h,06bh,0b2h,06bh,000h,06bh,0afh,06bh,0afh,06bh,06bh,000h,06bh,000h	; 5bc0  ...k.k.k.k.kk.k.
	defb 06bh,000h,06bh,06bh,0b3h,06bh,000h,06bh,000h,06bh,0bdh,0b6h,0beh,003h,008h,088h	; 5bd0  k.kk.k.k.k......
	defb 0bdh,0bah,06bh,06bh,000h,06bh,06bh,0b1h,06bh,06bh,0afh,06bh,0b6h,0beh,004h,06bh	; 5be0  ..kk.kk.kk.k...k
	defb 0afh,06bh,0b1h,06bh,06bh,000h,06bh,0b0h,06bh,0b2h,06bh,0afh,06bh,06bh,000h,06bh	; 5bf0  .k.kk.k.k.k.kk.k
	defb 0afh,0beh,003h,06bh,0bdh,0bdh,0b4h,008h,088h,0bdh,0b8h,06bh,0afh,06bh,0b1h,06bh	; 5c00  ...k.......k.k.k
	defb 06bh,0b5h,06bh,06bh,0afh,06bh,0bdh,0bdh,000h,06bh,06bh,0bdh,0bdh,0bdh,0b3h,06bh	; 5c10  k.kk.k...kk....k
	defb 0afh,06bh,06bh,000h,06bh,0afh,06bh,0b0h,06bh,0b2h,0beh,004h,06bh,000h,06bh,000h	; 5c20  .kk.k.k.k...k.k.
	defb 06bh,06bh,0afh,06bh,000h,0beh,004h,06bh,0afh,06bh,000h,0beh,004h,06bh,0afh,06bh	; 5c30  kk.k...k.k...k.k
	defb 000h,06bh,0afh,06bh,06bh,000h,06bh,0b6h,06bh,0afh,06bh,06bh,000h,06bh,000h,06bh	; 5c40  .k.kk.k.k.kk.k.k
	defb 000h,06bh,06bh,0afh,06bh,0bdh,0bdh,000h,01eh,0b1h,016h,0b6h,0e4h,0e4h,0beh,005h	; 5c50  .kk.k...........
	defb 08fh,0beh,003h,0e4h,0beh,005h,08fh,0e4h,0e4h,0beh,007h,08fh,0e4h,0e4h,0beh,005h	; 5c60  ................
	defb 08fh,0beh,006h,0e4h,08fh,08fh,0e4h,0e4h,0beh,006h,08fh,0beh,003h,0e4h,0beh,005h	; 5c70  ................
	defb 08fh,0beh,004h,0e4h,0beh,003h,08fh,0beh,004h,0e4h,0beh,005h,08fh,0beh,003h,0e4h	; 5c80  ................
	defb 0beh,005h,08fh,0e4h,0e4h,08fh,08fh,0e4h,08fh,0e4h,08fh,08fh,0b0h,0bfh,0bch,0beh	; 5c90  ................
	defb 010h,0e4h,064h,04eh,0b1h,0beh,003h,01eh,016h,0b7h,0beh,004h,002h,0beh,008h,028h	; 5ca0  ..dN...........(
	defb 0beh,008h,002h,04ch,0beh,003h,070h,094h,0beh,003h,0b8h,0beh,004h,002h,0beh,003h	; 5cb0  ...L..p.........
	defb 0ffh,094h,094h,0ffh,0ffh,094h,094h,0beh,005h,0ffh,094h,094h,0beh,003h,0ffh,0beh	; 5cc0  ................
	defb 004h,094h,0beh,006h,0ffh,0beh,003h,094h,0beh,006h,0ffh,0beh,004h,094h,0beh,003h	; 5cd0  ................
	defb 0ffh,0beh,003h,094h,0beh,006h,0ffh,094h,094h,0beh,028h,002h,0bdh,0b2h,03ch,000h	; 5ce0  ..........(...<.
	defb 0e4h,0bdh,06bh,0afh,06bh,06bh,000h,06bh,0b8h,0beh,003h,06bh,0b3h,06bh,06bh,000h	; 5cf0  ..k.kk.k...k.kk.
	defb 06bh,0afh,06bh,0b0h,06bh,0b2h,06bh,06bh,000h,06bh,0bdh,0bdh,0bdh,058h,0bfh,0bch	; 5d00  k.k.k.kk.k...X..
	defb 0bfh,0bch,090h,090h,0b6h,03ch,0b0h,02ch,0bdh,0bdh,0bbh,06bh,0afh,06bh,06bh,000h	; 5d10  .....<.,...k.kk.
	defb 06bh,0b6h,0bfh,0beh,0bfh,0beh,0b1h,0beh,004h,0beh,000h,0beh,005h,0beh,000h,0beh	; 5d20  k...............
	defb 004h,0beh,000h,0bfh,0beh,0bfh,0beh,0b0h,0bfh,0beh,0bfh,0beh,0afh,0bfh,0beh,0bfh	; 5d30  ................
	defb 0beh,000h,0beh,005h,0beh,0b3h,064h,058h,0bbh,03ch,000h,0e4h,0b8h,06bh,06bh,0bdh	; 5d40  ......dX.<...kk.
	defb 0b2h,06bh,06bh,0bdh,0bdh,0afh,0bfh,0beh,0afh,0bfh,0beh,0b0h,0beh,004h,0beh,000h	; 5d50  .kk.............
	defb 0beh,003h,0beh,0bch,0bfh,0beh,0bfh,0beh,000h,0bfh,0beh,0b1h,064h,0afh,0e4h,000h	; 5d60  ............d...
	defb 02ch,0bah,0e4h,000h,02ch,0b6h,06bh,06bh,0bdh,0b2h,06bh,06bh,0b4h,06bh,06bh,000h	; 5d70  ,...,.kk..kk.kk.
	defb 06bh,0b1h,06bh,06bh,0b3h,06bh,06bh,000h,06bh,0bbh,0bfh,0beh,0bfh,0beh,0bdh,0b2h	; 5d80  k.kk.kk.k.......
	defb 0bfh,0beh,0bfh,0beh,000h,0bfh,0beh,0b2h,03ch,0b0h,02ch,0b8h,03ch,0b0h,02ch,0bdh	; 5d90  ........<.,.<.,.
	defb 0bdh,0b6h,0beh,003h,06bh,0b2h,06bh,06bh,0b3h,06bh,0bdh,000h,0bfh,0beh,0bfh,0beh	; 5da0  ....k.kk.k......
	defb 0bdh,0b2h,0bfh,0beh,0bfh,0beh,000h,0bfh,0beh,0b2h,03ch,000h,0e4h,0bah,03ch,000h	; 5db0  ..........<...<.
	defb 0e4h,0bdh,06bh,0afh,06bh,06bh,000h,06bh,0b1h,0beh,003h,06bh,0b1h,0beh,003h,06bh	; 5dc0  ..k.kk.k...k...k
	defb 0bdh,0b4h,06bh,000h,06bh,0b0h,0beh,003h,0beh,000h,0bfh,0beh,0afh,0bfh,0beh,0b0h	; 5dd0  ..k.k...........
	defb 0beh,004h,0beh,000h,0beh,003h,0beh,0b0h,0beh,004h,0beh,000h,0bfh,0beh,0bfh,0beh	; 5de0  ................
	defb 000h,0bfh,0beh,0b0h,0bfh,0beh,0bfh,0beh,000h,0bfh,0beh,0b2h,03ch,000h,0e4h,000h	; 5df0  ............<...
	defb 02ch,0bah,0e4h,000h,02ch,0b3h,0beh,003h,08fh,0e4h,0e4h,08fh,08fh,0e4h,0e4h,0beh	; 5e00  ,...,...........
	defb 005h,08fh,0e4h,0e4h,0beh,006h,08fh,0e4h,0beh,006h,08fh,0beh,003h,0e4h,0beh,003h	; 5e10  ................
	defb 08fh,0beh,005h,0e4h,0beh,003h,08fh,0e4h,0e4h,08fh,08fh,0e4h,0beh,003h,08fh,0e4h	; 5e20  ................
	defb 0e4h,08fh,08fh,0e4h,0beh,005h,0beh,000h,0beh,004h,0beh,000h,0beh,005h,0beh,000h	; 5e30  ................
	defb 0beh,004h,0beh,000h,0beh,005h,0beh,000h,0beh,004h,0beh,0afh,0beh,005h,0beh,000h	; 5e40  ................
	defb 0beh,060h,0ffh,063h,0e0h,063h,0e0h,063h,0e0h,063h,0e0h,0beh,018h,0ffh,0beh,007h	; 5e50  .`.c.c.c.c......
	defb 09ch,000h,0beh,007h,09ch,000h,0beh,007h,09ch,000h,0beh,007h,09ch,000h,0beh,007h	; 5e60  ................
	defb 09ch,000h,0beh,007h,09ch,000h,0beh,007h,09ch,000h,0beh,007h,09ch,000h,0beh,007h	; 5e70  ................
	defb 09ch,000h,0beh,007h,09ch,000h,0beh,007h,09ch,000h,0beh,007h,09ch,000h,083h,040h	; 5e80  ...............@
	defb 083h,040h,083h,040h,083h,040h,000h,0beh,016h,07fh,0b0h,09ch,09ch,0b2h,0beh,004h	; 5e90  .@.@.@..........
	defb 09ch,0b1h,0beh,004h,09ch,0b2h,0beh,003h,09ch,0b1h,0beh,005h,09ch,0b0h,0beh,004h	; 5ea0  ................
	defb 09ch,0b0h,0beh,006h,09ch,0b0h,0beh,004h,09ch,0b1h,0beh,004h,09ch,0b0h,0beh,005h	; 5eb0  ................
	defb 09ch,0b1h,0beh,005h,09ch,0afh,0beh,005h,09ch,0b0h,040h,000h,040h,000h,040h,000h	; 5ec0  ..........@.@.@.
	defb 040h,0b9h,07fh,07fh,0b9h,09ch,0b3h,09ch,000h,09ch,09ch,000h,09ch,0afh,09ch,000h	; 5ed0  @...............
	defb 09ch,09ch,000h,09ch,0b0h,09ch,0b6h,0beh,003h,09ch,0afh,09ch,000h,09ch,09ch,000h	; 5ee0  ................
	defb 09ch,0afh,0beh,004h,09ch,0b1h,09ch,000h,09ch,09ch,000h,09ch,0afh,09ch,000h,09ch	; 5ef0  ................
	defb 09ch,000h,09ch,0b1h,09ch,09ch,000h,09ch,0afh,09ch,0afh,0beh,003h,09ch,0b1h,09ch	; 5f00  ................
	defb 09ch,000h,09ch,0bdh,0b1h,07fh,0afh,07fh,0b8h,09ch,0b3h,09ch,09ch,0b3h,09ch,09ch	; 5f10  ................
	defb 0b3h,09ch,000h,09ch,0bdh,000h,09ch,09ch,0b2h,09ch,000h,09ch,0bdh,0b7h,09ch,0afh	; 5f20  ................
	defb 09ch,09ch,0b8h,0beh,008h,020h,0b6h,07fh,0b1h,07fh,0bdh,0b1h,09ch,000h,09ch,0b1h	; 5f30  ..... ..........
	defb 09ch,09ch,000h,09ch,0b0h,09ch,0b6h,09ch,09ch,0b2h,0beh,003h,09ch,0b2h,09ch,000h	; 5f40  ................
	defb 09ch,0b0h,09ch,000h,09ch,09ch,000h,09ch,0afh,09ch,000h,09ch,09ch,0b3h,09ch,09ch	; 5f50  ................
	defb 000h,09ch,0b0h,09ch,09ch,0afh,09ch,0b1h,09ch,09ch,000h,09ch,0bdh,0afh,07fh,0b3h	; 5f60  ................
	defb 07fh,0bdh,0afh,09ch,000h,09ch,0b2h,09ch,09ch,000h,09ch,0b8h,0beh,003h,09ch,000h	; 5f70  ................
	defb 09ch,0b1h,09ch,09ch,000h,09ch,0b7h,09ch,000h,09ch,09ch,000h,09ch,0b0h,0beh,003h	; 5f80  ................
	defb 09ch,0b3h,0beh,003h,09ch,0b0h,0beh,003h,09ch,0afh,09ch,0b1h,0beh,003h,09ch,0b0h	; 5f90  ................
	defb 0beh,008h,0e0h,0b5h,07fh,07fh,0b1h,07fh,07fh,0bdh,000h,09ch,000h,09ch,0b1h,09ch	; 5fa0  ................
	defb 09ch,0b4h,09ch,09ch,0afh,09ch,0afh,09ch,09ch,0bdh,0bbh,09ch,09ch,0b3h,09ch,09ch	; 5fb0  ................
	defb 0b3h,0beh,005h,09ch,0b0h,09ch,09ch,0bdh,0bdh,0b3h,063h,0beh,004h,0ffh,063h,063h	; 5fc0  ..........c...cc
	defb 0beh,007h,0ffh,063h,0ffh,063h,0beh,004h,0ffh,063h,063h,0ffh,0beh,003h,063h,0ffh	; 5fd0  ...c.c...cc...c.
	defb 0ffh,063h,063h,0ffh,063h,0beh,004h,0ffh,063h,063h,0ffh,063h,0beh,004h,0ffh,063h	; 5fe0  .cc.c...cc.c...c
	defb 063h,0ffh,063h,063h,0ffh,0ffh,0beh,003h,063h,0ffh,063h,0beh,004h,0ffh,063h,063h	; 5ff0  c.cc....c.c...cc
	defb 0ffh,063h,0beh,004h,0ffh,063h,063h,0beh,003h,0ffh,0beh,003h,063h,0ffh,063h,0beh	; 6000  .c...cc.....c.c.
	defb 003h,0ffh,0beh,003h,063h,0ffh,063h,0beh,007h,0ffh,063h,0ffh,0beh,008h,060h,0ffh	; 6010  ....c.c...c...`.
	defb 0beh,009h,080h,0beh,004h,0ffh,0beh,009h,080h,0ffh,000h,0beh,004h,09ch,0b0h,0beh	; 6020  ................
	defb 006h,09ch,0b0h,0beh,004h,09ch,0b3h,09ch,09ch,0b1h,0beh,004h,09ch,0b1h,0beh,004h	; 6030  ................
	defb 09ch,0b2h,09ch,09ch,0b2h,0beh,004h,09ch,0b1h,0beh,004h,09ch,0b3h,09ch,0b4h,09ch	; 6040  ................
	defb 0b1h,09ch,09ch,0afh,09ch,09ch,0afh,0beh,008h,020h,0bdh,0bdh,0bdh,0bdh,0bdh,0bdh	; 6050  ......... ......
	defb 0bdh,0bdh,0b5h,07fh,07fh,0b1h,07fh,07fh,0bdh,0bdh,0bdh,0bdh,0bdh,0afh,09ch,000h	; 6060  ................
	defb 09ch,0b2h,09ch,000h,09ch,0bdh,0b8h,07fh,0b3h,07fh,0bdh,0bdh,0bdh,0bdh,0bdh,09ch	; 6070  ................
	defb 0afh,09ch,000h,09ch,0afh,09ch,0afh,09ch,000h,09ch,0b7h,0beh,008h,060h,0b6h,07fh	; 6080  .............`..
	defb 0b1h,07fh,0bdh,0bdh,0bdh,0bdh,0bdh,0afh,09ch,09ch,000h,09ch,0b1h,09ch,09ch,000h	; 6090  ................
	defb 09ch,0b2h,09ch,09ch,0bdh,0b3h,07fh,0afh,07fh,0bdh,0bdh,0bdh,0bdh,0bdh,0bdh,0bdh	; 60a0  ................
	defb 0bah,07fh,07fh,0b8h,0beh,007h,09ch,000h,0beh,007h,09ch,000h,0beh,007h,09ch,000h	; 60b0  ................
	defb 0beh,007h,09ch,000h,0beh,007h,09ch,000h,0beh,007h,09ch,000h,0beh,007h,09ch,000h	; 60c0  ................
	defb 0beh,007h,09ch,000h,0beh,007h,09ch,000h,0beh,007h,09ch,000h,0beh,007h,09ch,000h	; 60d0  ................
	defb 0beh,007h,09ch,0b7h,0beh,016h,07fh,000h,0beh,050h,0ffh,0beh,013h,002h,0beh,00ah	; 60e0  .........P......
	defb 0ffh,0beh,013h,002h,000h,0beh,007h,09ch,06dh,024h,0beh,006h,09ch,000h,0beh,007h	; 60f0  ........m$......
	defb 09ch,06dh,024h,0beh,006h,09ch,000h,0beh,007h,09ch,06dh,024h,0beh,006h,09ch,000h	; 6100  .m$.......m$....
	defb 0beh,007h,09ch,06dh,024h,0beh,006h,09ch,000h,0beh,00eh,09ch,0bdh,000h,0beh,003h	; 6110  ...m$...........
	defb 0fdh,0b7h,0beh,003h,0fdh,0bdh,0bdh,0bdh,0bdh,0bdh,0bdh,0bbh,0fdh,0fdh,0bdh,0fdh	; 6120  ................
	defb 0fdh,0bdh,0bdh,0b3h,092h,0dbh,0bdh,0bdh,0b9h,0beh,003h,09ch,0bdh,0b0h,0fdh,0fdh	; 6130  ................
	defb 0bdh,0b1h,0fdh,0fdh,0bdh,0bdh,0bdh,0b1h,092h,0dbh,0bbh,092h,0dbh,0b8h,09ch,0b0h	; 6140  ................
	defb 09ch,0bdh,0fdh,0fdh,0bdh,0b5h,0fdh,0fdh,0bdh,0afh,092h,0dbh,0bdh,0bdh,0bdh,0b9h	; 6150  ................
	defb 048h,000h,048h,0bdh,0fdh,0bdh,0b8h,048h,0fdh,0bdh,0bch,09ch,000h,092h,0dbh,0bdh	; 6160  H.H....H........
	defb 0bdh,0b9h,0beh,004h,048h,0bbh,0fdh,0bdh,0bbh,0fdh,0bdh,0bch,0d4h,0b9h,0d4h,0b0h	; 6170  ....H...........
	defb 092h,0dbh,0bbh,092h,0dbh,0b8h,09ch,048h,000h,048h,0d4h,0bah,0fdh,0bdh,0bah,048h	; 6180  .......H.H.....H
	defb 0afh,0bfh,0b5h,0b4h,0ffh,0beh,006h,063h,0b1h,0beh,005h,063h,0ffh,0beh,005h,063h	; 6190  .......c...c...c
	defb 0bfh,0b7h,0ffh,092h,0dbh,0beh,006h,063h,0ffh,0beh,003h,063h,0bfh,0b7h,0bfh,0b7h	; 61a0  .......c...c....
	defb 063h,063h,092h,0dbh,0beh,006h,063h,0ffh,0beh,007h,063h,092h,092h,0beh,006h,063h	; 61b0  cc....c...c....c
	defb 0ffh,0beh,005h,063h,0beh,003h,0ffh,0beh,006h,063h,0ffh,0beh,006h,002h,0beh,01eh	; 61c0  ...c.....c......
	defb 0ffh,0bfh,0b7h,0ffh,0ffh,0beh,003h,0b7h,0beh,006h,002h,0b3h,04bh,0beh,004h,028h	; 61d0  ............K..(
	defb 04bh,0b9h,025h,049h,0b8h,048h,0d4h,0bdh,0d0h,06ch,06ch,0d0h,0b8h,09ch,06dh,09ch	; 61e0  K.%I.H...ll...m.
	defb 0bdh,0bdh,0b8h,048h,0afh,048h,0b9h,04bh,04bh,0b3h,04bh,00dh,0b5h,03ch,000h,048h	; 61f0  ...H.H.KK.K..<.H
	defb 0b8h,0d4h,048h,048h,0d4h,0bch,04dh,001h,001h,04dh,0b9h,049h,0bah,0fdh,0bdh,0bch	; 6200  ..HH..M..M.I....
	defb 048h,0b0h,048h,0bfh,0b5h,0b5h,04bh,0b0h,0d7h,0d7h,000h,0d7h,0afh,0fch,0b5h,0e8h	; 6210  H.H...K.........
	defb 048h,000h,025h,0bah,048h,025h,049h,0bbh,001h,001h,0b4h,0c3h,083h,0c3h,083h,0c3h	; 6220  H.%.H%I.........
	defb 083h,000h,083h,0c3h,083h,0c3h,083h,0c3h,083h,0bdh,0bdh,0b4h,048h,048h,0bah,028h	; 6230  ............HH.(
	defb 028h,0ffh,0ffh,028h,0ffh,028h,028h,0b9h,048h,0b8h,0d4h,048h,000h,048h,025h,0bdh	; 6240  (..(.((.H..H.H%.
	defb 0b5h,040h,000h,040h,000h,040h,07bh,040h,000h,040h,000h,040h,000h,040h,0b2h,0fdh	; 6250  .@.@.@{@.@.@.@..
	defb 0bdh,0bdh,000h,048h,048h,000h,048h,000h,0bfh,0b5h,0b4h,028h,028h,0bdh,0b2h,0d4h	; 6260  ...HH.H....((...
	defb 0bbh,048h,0d4h,0b9h,0beh,004h,024h,0b3h,0beh,00eh,020h,0bdh,0bdh,0afh,048h,048h	; 6270  .H....$... ...HH
	defb 0afh,048h,0b1h,048h,0b5h,063h,0bdh,0b0h,038h,048h,048h,0b9h,024h,0beh,003h,048h	; 6280  .H.H.c..8HH.$..H
	defb 0bah,0beh,004h,06ch,0b3h,0beh,00eh,0e0h,0b1h,0fdh,0bdh,0bbh,048h,000h,0beh,004h	; 6290  ...l........H...
	defb 048h,0b1h,0bfh,0b5h,0b1h,0beh,003h,09ch,0beh,009h,0ffh,06dh,09ch,09ch,000h,0beh	; 62a0  H..........m....
	defb 006h,09ch,070h,0beh,003h,048h,0beh,005h,09ch,000h,0beh,005h,09ch,06ch,0beh,004h	; 62b0  ..p..H.......l..
	defb 048h,0beh,005h,09ch,000h,0beh,006h,09ch,0beh,004h,049h,0beh,005h,09ch,000h,0beh	; 62c0  H.........I.....
	defb 00eh,09fh,0bdh,0bdh,0afh,048h,0b1h,048h,048h,0afh,048h,0b2h,0beh,050h,0ffh,0beh	; 62d0  .....H.HH.H..P..
	defb 003h,002h,0beh,01ch,0ffh,0bfh,0b7h,0beh,008h,0ffh,0bfh,0b7h,0ffh,0beh,003h,0b7h	; 62e0  ................
	defb 0beh,003h,002h,000h,0beh,00eh,09ch,0afh,0beh,00eh,09ch,0afh,0beh,00eh,09ch,0afh	; 62f0  ................
	defb 0beh,00eh,09ch,0afh,0beh,00eh,09ch,0b0h,0fdh,0bdh,0b8h,048h,048h,0afh,0beh,004h	; 6300  ...........HH...
	defb 048h,000h,048h,0b2h,0bfh,0b5h,0b5h,0beh,003h,09ch,0bdh,0bdh,0bdh,0bdh,0bdh,0bdh	; 6310  H.H.............
	defb 0b2h,048h,0b2h,0beh,003h,048h,0afh,048h,0b8h,09ch,0b0h,09ch,0bdh,0bdh,0bdh,0bdh	; 6320  .H...H.H........
	defb 0bdh,0bdh,0afh,048h,048h,0b1h,048h,048h,0bbh,083h,000h,083h,000h,048h,000h,048h	; 6330  ...HH.HH.....H.H
	defb 000h,083h,000h,083h,000h,083h,0b0h,083h,000h,083h,000h,0beh,003h,09ch,000h,083h	; 6340  ................
	defb 000h,083h,000h,083h,0b0h,083h,000h,083h,0b2h,083h,000h,083h,000h,083h,0b0h,083h	; 6350  ................
	defb 000h,083h,0b2h,083h,000h,083h,000h,083h,0bdh,0bdh,0bbh,048h,0afh,0beh,003h,048h	; 6360  ...........H...H
	defb 0afh,048h,0afh,048h,0b5h,08bh,000h,08bh,0afh,0beh,004h,048h,000h,08bh,000h,08bh	; 6370  .H.H.......H....
	defb 0b0h,08bh,000h,08bh,020h,09ch,0b0h,09ch,020h,08bh,000h,08bh,0b0h,08bh,000h,08bh	; 6380  .... ... .......
	defb 0b4h,08bh,000h,08bh,0b0h,08bh,000h,08bh,0b4h,08bh,000h,08bh,0b5h,0beh,003h,09ch	; 6390  ................
	defb 0b8h,048h,0bdh,0afh,062h,062h,0b0h,048h,0afh,048h,0b0h,048h,048h,0afh,048h,0b6h	; 63a0  .H..bb.H.H.HH.H.
	defb 018h,020h,018h,020h,03fh,048h,000h,048h,057h,020h,018h,020h,018h,020h,0afh,018h	; 63b0  . . ?H.HW . . ..
	defb 020h,018h,0afh,048h,000h,048h,0afh,018h,020h,018h,020h,0afh,018h,020h,018h,020h	; 63c0   ..H.H.. . .. .
	defb 000h,0beh,003h,09ch,000h,020h,018h,020h,018h,020h,0afh,018h,020h,018h,020h,0b2h	; 63d0  ..... . . .. . .
	defb 020h,018h,020h,018h,020h,0b3h,09ch,0b0h,09ch,0b7h,048h,0bdh,000h,062h,0afh,062h	; 63e0   . . .....H..b.b
	defb 0b2h,0beh,005h,048h,0b0h,048h,048h,0b8h,030h,000h,0beh,003h,0d4h,020h,030h,0b8h	; 63f0  ...H.HH.0.... 0.
	defb 0beh,004h,048h,0b8h,09ch,0b0h,09ch,0bdh,0b9h,048h,000h,048h,0bbh,048h,0bdh,0b2h	; 6400  ..H......H.H.H..
	defb 0beh,003h,048h,0b0h,048h,0b9h,0ffh,0c0h,0f0h,0c0h,0f0h,0f0h,0c0h,063h,0c0h,0f0h	; 6410  ..H.H........c..
	defb 0f0h,0c0h,0f0h,0c0h,0f0h,0ffh,0ffh,0c0h,0f0h,0c0h,0f0h,0a0h,0beh,003h,0b7h,0a0h	; 6420  ................
	defb 0f0h,0c0h,0f0h,0c0h,0f0h,0ffh,0ffh,0c0h,0f0h,0c0h,0c0h,0ffh,0bfh,0b7h,0ffh,0bfh	; 6430  ................
	defb 0b7h,0ffh,0c0h,0c0h,0f0h,0c0h,0f0h,0ffh,0ffh,0c0h,0f0h,0c0h,0c0h,063h,0beh,003h	; 6440  .............c..
	defb 0ffh,063h,0c0h,0c0h,0f0h,0c0h,0f0h,0ffh,0ffh,0beh,004h,063h,0ffh,0ffh,0bfh,0b7h	; 6450  .c.........c....
	defb 0ffh,0bfh,0b7h,0beh,005h,063h,0ffh,002h,002h,0ffh,0bfh,0b7h,0beh,008h,0ffh,0bfh	; 6460  .....c..........
	defb 0b7h,0beh,00ah,0ffh,09dh,09dh,0beh,003h,0ffh,0beh,009h,0b7h,0ffh,0beh,008h,0b7h	; 6470  ................
	defb 002h,002h,0b0h,030h,030h,0b2h,030h,030h,0b4h,030h,030h,050h,017h,0d4h,017h,050h	; 6480  ...00.00.00P...P
	defb 030h,030h,0b4h,030h,0afh,0beh,004h,048h,000h,030h,0b4h,030h,000h,09ch,0b0h,09ch	; 6490  00.0...H.0.0....
	defb 000h,030h,0b6h,09ch,048h,000h,048h,0d4h,0b8h,048h,0b3h,048h,0b0h,0beh,003h,048h	; 64a0  .0..H.H..H.H...H
	defb 0b0h,048h,062h,062h,0b2h,048h,048h,0b1h,048h,0b9h,030h,030h,0b1h,093h,0b1h,0beh	; 64b0  .Hbb.HH.H.00....
	defb 003h,030h,0afh,030h,030h,0b6h,0beh,003h,030h,0afh,030h,030h,0afh,05fh,048h,000h	; 64c0  .0.00...0.00._H.
	defb 048h,017h,0afh,0beh,003h,030h,0afh,030h,030h,0b0h,048h,000h,048h,0b0h,0beh,003h	; 64d0  H....0.00.H.H...
	defb 030h,0afh,083h,000h,083h,000h,083h,0d4h,057h,0d4h,083h,000h,083h,000h,083h,0b2h	; 64e0  0.......W.......
	defb 048h,0b0h,048h,048h,0b4h,0beh,003h,048h,0afh,048h,000h,048h,0b1h,048h,048h,0b3h	; 64f0  H.HH...H.H.H.HH.
	defb 048h,048h,0bdh,0bdh,000h,093h,0bah,050h,017h,0d4h,017h,050h,0b9h,0beh,004h,048h	; 6500  HH.....P...P...H
	defb 0b4h,040h,083h,040h,083h,040h,083h,040h,083h,040h,083h,040h,083h,040h,083h,0b0h	; 6510  .@.@.@.@.@.@.@..
	defb 0fdh,0afh,048h,000h,048h,048h,000h,048h,048h,0b7h,048h,048h,000h,0beh,003h,048h	; 6520  ..H.HH.HH.HH...H
	defb 0b0h,048h,0afh,048h,0b7h,0bfh,0b5h,0b0h,018h,060h,018h,060h,018h,060h,018h,060h	; 6530  .H.H.....`.`.`.`
	defb 018h,060h,018h,060h,018h,060h,0afh,018h,060h,018h,060h,018h,000h,018h,000h,018h	; 6540  .`.`.`..`.`.....
	defb 060h,018h,060h,018h,060h,0afh,018h,060h,018h,060h,018h,000h,08bh,000h,018h,060h	; 6550  `.`.`..`.`.....`
	defb 018h,060h,018h,060h,0afh,018h,060h,018h,060h,017h,048h,000h,048h,05fh,060h,018h	; 6560  .`.`..`.`.H.H_`.
	defb 060h,018h,060h,0b0h,040h,000h,040h,000h,040h,000h,040h,000h,040h,000h,040h,000h	; 6570  `.`.@.@.@.@.@.@.
	defb 040h,0b1h,048h,0b3h,048h,048h,0afh,048h,048h,0afh,048h,048h,000h,048h,0afh,048h	; 6580  @.H.HH.HH.HH.H.H
	defb 0b0h,0beh,003h,048h,0afh,048h,0bch,07ch,034h,07ch,034h,07ch,034h,07ch,034h,07ch	; 6590  ...H.H.|4|4|4|4|
	defb 034h,07ch,034h,07ch,034h,0afh,07ch,034h,07ch,034h,07ch,034h,07ch,034h,07ch,034h	; 65a0  4|4|4.|4|4|4|4|4
	defb 07ch,034h,07ch,034h,0afh,07ch,034h,07ch,034h,07ch,034h,07ch,034h,07ch,034h,07ch	; 65b0  |4|4.|4|4|4|4|4|
	defb 034h,07ch,034h,0afh,07ch,034h,07ch,034h,07ch,0beh,003h,023h,07ch,034h,07ch,034h	; 65c0  4|4.|4|4|..#|4|4
	defb 07ch,034h,0afh,0beh,00eh,020h,0b3h,048h,048h,0b4h,048h,048h,000h,048h,0afh,048h	; 65d0  |4... .HH.HH.H.H
	defb 0b0h,0beh,004h,048h,0b2h,048h,048h,0bbh,0beh,00eh,0e4h,0afh,0beh,00eh,0e4h,0afh	; 65e0  ...H.HH.........
	defb 0beh,00eh,0e4h,0afh,0beh,00eh,0e4h,0afh,0beh,00eh,0e0h,0b1h,0bfh,0b5h,000h,048h	; 65f0  ...............H
	defb 048h,000h,0beh,003h,048h,0b3h,0beh,004h,048h,000h,0beh,003h,048h,0afh,048h,0b0h	; 6600  H...H...H...H.H.
	defb 048h,0b9h,0bfh,0b5h,0b1h,0beh,00eh,08fh,0afh,0beh,00eh,08fh,0afh,0beh,00eh,08fh	; 6610  H...............
	defb 0afh,0beh,00eh,08fh,0afh,0beh,00eh,09fh,0b6h,048h,048h,000h,048h,000h,0beh,003h	; 6620  .........HH.H...
	defb 048h,0b2h,048h,0b0h,048h,048h,0b0h,048h,0bdh,000h,0beh,050h,0ffh,0beh,005h,002h	; 6630  H.H.HH.H...P....
	defb 0bfh,0b7h,0beh,006h,0ffh,0beh,005h,0b7h,0beh,003h,0ffh,0beh,003h,0b7h,0ffh,0ffh	; 6640  ................
	defb 0beh,012h,0b7h,0beh,005h,002h,000h,0beh,00eh,09ch,0afh,0beh,00eh,09ch,0afh,0beh	; 6650  ................
	defb 00eh,09ch,0afh,0beh,00eh,09ch,0afh,0beh,00eh,09ch,0b4h,0beh,004h,048h,0afh,0beh	; 6660  .............H..
	defb 008h,048h,0afh,048h,0b2h,048h,0bdh,0bdh,0bdh,0bdh,0bdh,0bdh,0b5h,0bfh,0b5h,048h	; 6670  .H.H.H.........H
	defb 0b0h,0beh,003h,048h,0b6h,0beh,003h,048h,0afh,048h,0bbh,0bfh,0b5h,0bdh,0bdh,0bdh	; 6680  ...H...H.H......
	defb 0bdh,0bdh,0b8h,048h,048h,000h,048h,0b0h,0beh,004h,048h,000h,0beh,003h,048h,0b3h	; 6690  ...HH.H...H...H.
	defb 048h,048h,0bdh,0b6h,0beh,003h,09ch,0bdh,0bdh,0bdh,0bdh,0bah,0bfh,0b5h,048h,0afh	; 66a0  HH............H.
	defb 048h,0afh,0beh,003h,048h,0afh,0beh,003h,048h,0afh,048h,048h,0bdh,0bfh,0b5h,0b8h	; 66b0  H...H...H.HH....
	defb 09ch,0b0h,09ch,0b9h,0beh,003h,09ch,0bdh,0bdh,0bdh,0bbh,0bfh,0b5h,000h,048h,048h	; 66c0  ..............HH
	defb 0afh,0beh,003h,048h,0b4h,048h,048h,0bch,0bfh,0b5h,0bah,048h,000h,048h,0b9h,09ch	; 66d0  ...H.HH....H.H..
	defb 0b0h,09ch,0b9h,0beh,003h,09ch,0bdh,0bah,0beh,003h,09ch,0bch,0bfh,0b5h,0b4h,048h	; 66e0  ...............H
	defb 048h,0bdh,0b2h,0bfh,0b5h,0bbh,0beh,004h,048h,0b9h,048h,000h,048h,0b9h,09ch,0b0h	; 66f0  H.......H.H.H...
	defb 09ch,0b9h,0beh,003h,09ch,0b9h,09ch,0b0h,09ch,0bch,0bfh,0b5h,0b3h,048h,048h,0bdh	; 6700  .............HH.
	defb 0b1h,0bfh,0b5h,0b6h,0ffh,0beh,003h,0dch,094h,04ch,0beh,003h,0b7h,04ch,094h,0beh	; 6710  .........L...L..
	defb 004h,0dch,0ffh,0ffh,0dch,0dch,094h,04ch,0ffh,0ffh,0bfh,0b7h,0ffh,0bfh,0b7h,04ch	; 6720  .......L.......L
	defb 094h,0beh,003h,0dch,0ffh,0ffh,0dch,094h,04ch,04ch,0ffh,0bfh,0b7h,0ffh,0bfh,0b7h	; 6730  ........LL......
	defb 0ffh,04ch,04ch,094h,0dch,0dch,0ffh,0ffh,0dch,094h,04ch,04ch,0beh,005h,0ffh,04ch	; 6740  .LL.......LL...L
	defb 04ch,094h,0dch,0dch,0ffh,0ffh,0beh,004h,063h,0ffh,0bfh,0b7h,0ffh,0bfh,0b7h,0ffh	; 6750  L.......c.......
	defb 0beh,005h,063h,0ffh,0beh,00ch,002h,0beh,018h,0b7h,0beh,00ch,002h,0afh,064h,000h	; 6760  ..c...........d.
	defb 048h,0d8h,0beh,003h,023h,0d8h,02ch,0b4h,064h,048h,0d8h,0bfh,0b3h,048h,000h,048h	; 6770  H...#.,.dH...H.H
	defb 0fbh,0d8h,048h,0b3h,02ch,0d8h,0afh,0beh,004h,048h,000h,0d8h,048h,0b2h,02ch,0d8h	; 6780  ..H.,....H..H.,.
	defb 0afh,048h,000h,048h,0afh,0d8h,048h,0b6h,0beh,004h,048h,0bdh,0afh,0bfh,0b5h,0bfh	; 6790  .H.H..H...H.....
	defb 0b5h,0bdh,0b1h,0bfh,0b5h,0bfh,0b5h,0bbh,064h,000h,064h,0beh,005h,048h,064h,0afh	; 67a0  ........d.d..Hd.
	defb 064h,0b1h,064h,000h,02ch,0d8h,0beh,003h,023h,0d8h,048h,0afh,064h,0b1h,064h,048h	; 67b0  d.d.,...#.H.d.dH
	defb 0d8h,0bfh,0b3h,048h,000h,048h,0fbh,0d8h,048h,000h,064h,0b1h,064h,0b0h,0beh,004h	; 67c0  ...H.H..H.d.d...
	defb 048h,0b0h,064h,0b4h,09ch,048h,000h,048h,0d4h,0bdh,0b1h,0bfh,0b5h,0bfh,0b5h,0bdh	; 67d0  H.d..H.H........
	defb 0bfh,0b5h,0bfh,0b5h,0bch,064h,0afh,064h,0b1h,064h,000h,064h,000h,064h,0b0h,064h	; 67e0  .....d.d.d.d.d.d
	defb 0afh,064h,0beh,004h,048h,02ch,000h,064h,000h,064h,0b0h,064h,0afh,048h,0d8h,0beh	; 67f0  .d..H,.d.d.d.H..
	defb 003h,023h,0d8h,048h,064h,000h,064h,0b0h,064h,000h,048h,0d8h,0bfh,0b3h,048h,000h	; 6800  .#.Hd.d.d.H...H.
	defb 048h,0fbh,0d8h,02ch,000h,064h,0b0h,0c3h,083h,0c3h,083h,0c3h,057h,017h,057h,0c3h	; 6810  H..,.d......W.W.
	defb 083h,0c3h,083h,0c3h,083h,0bdh,000h,0beh,003h,0b5h,0b7h,0beh,003h,0b5h,0bdh,000h	; 6820  ................
	defb 064h,0afh,064h,000h,064h,0afh,064h,000h,064h,0b2h,064h,0afh,064h,000h,064h,0afh	; 6830  d.d.d.d.d.d.d.d.
	defb 064h,000h,064h,0b2h,064h,0afh,064h,048h,02ch,0beh,003h,048h,000h,064h,0b2h,064h	; 6840  d.d.d.dH,..H.d.d
	defb 0afh,02ch,0d8h,0beh,003h,023h,0d8h,048h,064h,0b3h,040h,000h,040h,000h,040h,000h	; 6850  .,...#.Hd.@.@.@.
	defb 040h,000h,040h,000h,040h,000h,040h,0bdh,0b1h,0beh,00ah,0b5h,0bdh,0b2h,064h,000h	; 6860  @.@.@.@.......d.
	defb 064h,000h,064h,000h,064h,000h,064h,0b0h,064h,0b0h,064h,000h,064h,000h,064h,000h	; 6870  d.d.d.d.d.d.d.d.
	defb 064h,000h,064h,0b0h,064h,0b0h,064h,000h,064h,000h,064h,000h,064h,000h,064h,0b0h	; 6880  d.d.d.d.d.d.d.d.
	defb 064h,0b0h,064h,000h,064h,0beh,003h,048h,02ch,048h,064h,0b0h,064h,0afh,0beh,00eh	; 6890  d.d.d..H,Hd.d...
	defb 020h,0bdh,0bdh,0bdh,0b0h,064h,0afh,064h,0afh,064h,000h,064h,000h,064h,000h,064h	; 68a0   ....d.d.d.d.d.d
	defb 0b0h,064h,0afh,064h,0afh,064h,000h,064h,000h,064h,000h,064h,0b0h,064h,0afh,064h	; 68b0  .d.d.d.d.d.d.d.d
	defb 0afh,064h,000h,064h,000h,064h,000h,064h,0b0h,064h,0afh,064h,0afh,064h,000h,064h	; 68c0  .d.d.d.d.d.d.d.d
	defb 000h,064h,000h,064h,0afh,0beh,00eh,0e0h,0bdh,0bdh,0bdh,0afh,0beh,004h,023h,047h	; 68d0  .d.d..........#G
	defb 0beh,006h,023h,047h,023h,023h,0afh,0beh,004h,023h,047h,0beh,006h,023h,047h,023h	; 68e0  ..#G##...#G..#G#
	defb 023h,0afh,0beh,004h,023h,047h,0beh,006h,023h,047h,023h,023h,0afh,0beh,004h,023h	; 68f0  #...#G..#G##...#
	defb 047h,0beh,006h,023h,047h,023h,023h,0afh,0beh,00eh,09fh,0bdh,0bdh,0bdh,000h,0beh	; 6900  G..#G##.........
	defb 050h,0ffh,0beh,030h,002h,000h,0beh,00eh,09ch,0afh,0beh,00eh,09ch,0afh,0beh,00eh	; 6910  P..0............
	defb 09ch,0afh,0beh,00eh,03ch,0afh,0beh,00eh,09ch,0bdh,0bdh,0bdh,0bdh,0bdh,0bdh,0bdh	; 6920  ....<...........
	defb 0bdh,0b5h,0beh,005h,0beh,0b0h,0beh,004h,0beh,0afh,0bfh,0beh,0bfh,0beh,0b0h,0bfh	; 6930  ................
	defb 0beh,0bfh,0beh,000h,0beh,005h,0beh,000h,0beh,005h,0beh,0bdh,0bdh,0bdh,0bdh,0b6h	; 6940  ................
	defb 0c3h,083h,0c3h,083h,0c3h,083h,0c3h,083h,0c3h,083h,0c3h,083h,0c3h,083h,0b7h,0bfh	; 6950  ................
	defb 0beh,0bfh,0beh,000h,0bfh,0beh,000h,0bfh,0beh,000h,0bfh,0beh,0bfh,0beh,000h,0bfh	; 6960  ................
	defb 0beh,0b1h,0bfh,0beh,0b3h,0beh,003h,0beh,0b0h,0bfh,0beh,0bfh,0beh,000h,0bfh,0beh	; 6970  ................
	defb 0bdh,0bdh,0b5h,0beh,00eh,0a0h,0bdh,0b0h,040h,017h,08eh,0ceh,08eh,0ceh,08eh,0ceh	; 6980  ........@.......
	defb 08eh,0ceh,057h,000h,040h,0bdh,0bdh,0bfh,0beh,0bfh,0beh,0bdh,0bdh,0bdh,0bdh,0bdh	; 6990  ..W.@...........
	defb 0c0h,0c0h,0b7h,0c0h,0c0h,0b7h,0bfh,0beh,0bfh,0beh,000h,0bfh,0beh,0b7h,0bfh,0beh	; 69a0  ................
	defb 000h,0bfh,0beh,0b2h,0bfh,0beh,0bfh,0beh,0b1h,0bfh,0beh,0bfh,0beh,000h,0bfh,0beh	; 69b0  ................
	defb 0bdh,0bdh,0bdh,0bdh,0b5h,068h,068h,0b7h,068h,068h,0b7h,0beh,003h,0beh,0afh,0bfh	; 69c0  .....hh.hh......
	defb 0beh,000h,0bfh,0beh,0bfh,0beh,000h,0bfh,0beh,000h,0bfh,0beh,0afh,0bfh,0beh,0afh	; 69d0  ................
	defb 0bfh,0beh,0b0h,0beh,003h,0beh,0b0h,0bfh,0beh,0bfh,0beh,000h,0bfh,0beh,0bdh,0b5h	; 69e0  ................
	defb 0beh,00eh,0a0h,0bdh,0bdh,0bdh,0b5h,0bfh,0beh,0bfh,0beh,0b3h,0beh,004h,0beh,0b0h	; 69f0  ................
	defb 0bfh,0beh,0bfh,0beh,000h,0bfh,0beh,0bfh,0beh,0afh,0beh,005h,0beh,000h,0bfh,0beh	; 6a00  ................
	defb 0bfh,0beh,0afh,0bfh,0beh,0bfh,0beh,0b4h,0ffh,0beh,005h,063h,0beh,003h,0ffh,0beh	; 6a10  ...........c....
	defb 006h,063h,0ffh,0ffh,0beh,005h,0c3h,0beh,003h,0ffh,0beh,006h,0c3h,0ffh,0ffh,0beh	; 6a20  .c..............
	defb 005h,0c3h,0beh,003h,0ffh,0beh,006h,0c3h,0ffh,0ffh,0beh,005h,0c3h,0beh,003h,0ffh	; 6a30  ................
	defb 0beh,006h,0c3h,0ffh,0ffh,008h,008h,0bfh,0b7h,06eh,06eh,0beh,003h,0ffh,0beh,003h	; 6a40  .........nn.....
	defb 06eh,0bfh,0b7h,008h,008h,0ffh,0beh,030h,002h,0b2h,09ch,0b0h,09ch,0b8h,03ch,0b0h	; 6a50  n......0......<.
	defb 03ch,0b8h,03ch,0b0h,03ch,0b8h,03ch,0b0h,03ch,0b8h,091h,0b0h,091h,0bdh,0bdh,0bdh	; 6a60  <.<.<.<.<.......
	defb 0b4h,0beh,004h,0a0h,000h,048h,000h,048h,000h,0beh,005h,0a0h,0b4h,048h,000h,048h	; 6a70  .....H.H.....H.H
	defb 0bah,048h,000h,048h,0bah,048h,000h,048h,0bah,048h,000h,048h,0bch,0beh,005h,0beh	; 6a80  .H.H.H.H.H.H....
	defb 000h,0bfh,0beh,0bfh,0beh,0afh,0bfh,0beh,0bfh,0beh,000h,0beh,005h,0beh,0afh,0bfh	; 6a90  ................
	defb 0beh,0bfh,0beh,0afh,0bfh,0beh,0bfh,0beh,000h,0beh,006h,0beh,0bah,0beh,004h,048h	; 6aa0  ...............H
	defb 0b9h,0beh,004h,048h,0b9h,0beh,004h,048h,0b9h,0beh,004h,048h,0b9h,0beh,004h,048h	; 6ab0  ...H...H...H...H
	defb 0bah,0bfh,0beh,000h,0beh,004h,0beh,0b7h,0bfh,0beh,0bfh,0beh,000h,0bfh,0beh,0b7h	; 6ac0  ................
	defb 0beh,004h,0beh,0b9h,03ch,048h,000h,048h,074h,0b8h,03ch,048h,000h,048h,074h,0b8h	; 6ad0  ....<H.Ht.<H.Ht.
	defb 03ch,048h,000h,048h,074h,0b8h,03ch,048h,000h,048h,074h,0b8h,091h,048h,000h,048h	; 6ae0  <H.Ht.<H.Ht..H.H
	defb 0d9h,0bdh,0bdh,0b8h,0beh,003h,0beh,0b6h,0beh,005h,0b3h,0beh,003h,0c7h,0beh,006h	; 6af0  ................
	defb 0b3h,0afh,0beh,005h,0b3h,0beh,003h,0c7h,0beh,006h,0b3h,0afh,0beh,005h,0b3h,0beh	; 6b00  ................
	defb 003h,0c7h,0beh,006h,0b3h,0afh,0beh,005h,0b3h,0beh,003h,0c7h,0beh,006h,0b3h,0b2h	; 6b10  ................
	defb 0d9h,0d9h,0b0h,0beh,003h,0d9h,0bdh,0b8h,0bfh,0beh,0bfh,0beh,000h,0bfh,0beh,000h	; 6b20  ................
	defb 0bfh,0beh,000h,0bfh,0beh,0bfh,0beh,000h,0bfh,0beh,0b0h,0beh,003h,0beh,0b6h,0beh	; 6b30  ................
	defb 00eh,03ch,0afh,0beh,00eh,03ch,0afh,0beh,00eh,03ch,0afh,0beh,00eh,03ch,0b1h,0beh	; 6b40  .<...<...<...<..
	defb 00ah,0bfh,0b7h,0bfh,0beh,000h,0beh,004h,0beh,000h,0bfh,0beh,000h,0bfh,0beh,0bfh	; 6b50  ................
	defb 0beh,000h,0bfh,0beh,0b0h,0bfh,0beh,0bfh,0beh,000h,0bfh,0beh,0afh,0bfh,0beh,0afh	; 6b60  ................
	defb 0bfh,0beh,0b1h,0beh,004h,0beh,0b5h,0beh,00eh,0b3h,0afh,0beh,00eh,0b3h,0afh,0beh	; 6b70  ................
	defb 00eh,0b3h,0afh,0beh,00eh,0b3h,0afh,0beh,00eh,0f7h,0b6h,0beh,005h,0beh,0afh,0beh	; 6b80  ................
	defb 004h,0beh,0afh,0bfh,0beh,0bfh,0beh,0afh,0bfh,0beh,0bfh,0beh,0b0h,0bfh,0beh,0bfh	; 6b90  ................
	defb 0beh,0b0h,0beh,006h,0beh,0b4h,0beh,01bh,002h,0ffh,0ffh,0beh,048h,002h,0beh,006h	; 6ba0  ............H...
	defb 063h,0beh,00ah,002h,0beh,006h,080h,0beh,005h,002h,0bdh,0bdh,0b1h,0e1h,0e1h,0b0h	; 6bb0  c...............
	defb 0e1h,0e1h,000h,0e1h,0e1h,000h,0e1h,0e1h,0afh,0e1h,0e1h,000h,0beh,005h,0e1h,0b3h	; 6bc0  ................
	defb 0beh,005h,0e2h,000h,0beh,005h,0e2h,0afh,0beh,005h,0e2h,000h,0beh,005h,0e2h,000h	; 6bd0  ................
	defb 0e2h,0e2h,0afh,0e2h,0e2h,0b0h,061h,061h,0b3h,061h,061h,0b3h,082h,082h,0b3h,082h	; 6be0  ......aa.aa.....
	defb 082h,0bdh,0bdh,0b7h,0e1h,0b6h,0e1h,0b3h,0e1h,0e1h,000h,0e1h,0b1h,0e2h,000h,0beh	; 6bf0  ................
	defb 004h,0e2h,0b0h,0e2h,0e2h,000h,0e2h,0b0h,0beh,003h,0e2h,0b0h,0beh,003h,0e2h,0b0h	; 6c00  ................
	defb 0e2h,0b2h,061h,0b7h,061h,0b1h,082h,0b7h,082h,0b3h,0beh,008h,0fdh,0b1h,0beh,008h	; 6c10  ..a.a...........
	defb 0fdh,0bdh,0b7h,0e1h,0bdh,0beh,003h,0e2h,0b7h,0e2h,0e2h,0b1h,0e2h,0e2h,0b2h,0e2h	; 6c20  ................
	defb 0b0h,061h,0b9h,061h,0afh,082h,0b9h,082h,0b1h,0fdh,0b5h,0fdh,0bdh,0b6h,0e1h,000h	; 6c30  .a.a............
	defb 0e1h,0b5h,0e1h,0bdh,000h,0e2h,0b2h,0e2h,0e2h,000h,0e2h,0b0h,0e2h,0e2h,0b1h,0e2h	; 6c40  ................
	defb 0e2h,0b1h,0e2h,0bdh,0bdh,0b6h,0beh,004h,0fdh,0b3h,0beh,008h,0fdh,0b9h,0e1h,0afh	; 6c50  ................
	defb 0e1h,0afh,0e1h,0b4h,0e1h,0b2h,0e1h,0e1h,000h,0e1h,0b1h,0e2h,000h,0e2h,0e2h,0b2h	; 6c60  ................
	defb 0e2h,0e2h,000h,0e2h,0b0h,0beh,003h,0e2h,0b0h,0beh,003h,0e2h,0b1h,0e2h,0afh,061h	; 6c70  ...............a
	defb 0bbh,061h,082h,0bbh,082h,0b2h,0fdh,0b1h,0fdh,0bdh,0b7h,0e1h,0e1h,000h,0e1h,0e1h	; 6c80  .a..............
	defb 0afh,0e1h,0e1h,000h,0e1h,0e1h,0afh,0e1h,0e1h,000h,0beh,005h,0e1h,0b3h,0beh,005h	; 6c90  ................
	defb 0e2h,000h,0e2h,0e2h,0afh,0e2h,0e2h,000h,0beh,005h,0e2h,000h,0beh,005h,0e2h,000h	; 6ca0  ................
	defb 0e2h,0e2h,0afh,0e2h,0e2h,0bdh,0bdh,0bdh,0bdh,0bdh,0bdh,0bdh,0bdh,0bdh,0bdh,0beh	; 6cb0  ................
	defb 003h,002h,0ffh,0ffh,0beh,006h,002h,0ffh,0ffh,0beh,006h,002h,0ffh,0ffh,0beh,006h	; 6cc0  ................
	defb 002h,0ffh,0ffh,0beh,004h,002h,0beh,005h,05ch,002h,002h,0beh,004h,05ch,002h,002h	; 6cd0  ........\....\..
	defb 0beh,004h,05ch,002h,002h,0beh,005h,05ch,002h,002h,0beh,005h,05ch,002h,0beh,005h	; 6ce0  ..\....\....\...
	defb 0bch,002h,0bfh,0bch,0bfh,0bch,002h,002h,0bfh,0bch,0bfh,0bch,002h,002h,0beh,004h	; 6cf0  ................
	defb 0bch,002h,0beh,006h,0bch,002h,0beh,005h,0bch,0beh,010h,063h,0beh,010h,080h,0bdh	; 6d00  ...........c....
	defb 0bdh,05eh,000h,0beh,004h,05eh,000h,05eh,000h,0beh,003h,05eh,000h,05eh,000h,05eh	; 6d10  .^...^.^...^.^.^
	defb 05eh,000h,05eh,0b0h,05eh,05eh,000h,05eh,0b0h,0beh,003h,05eh,0bfh,0beh,0afh,0beh	; 6d20  ^.^.^^.^...^....
	defb 003h,0beh,0b5h,0bfh,0beh,000h,0bfh,0beh,0bfh,0beh,000h,0beh,003h,0beh,0afh,0beh	; 6d30  ................
	defb 003h,0beh,0afh,0beh,003h,0beh,0bdh,0bdh,0b2h,0fdh,0b1h,0fdh,0b7h,0fdh,0b1h,0fdh	; 6d40  ................
	defb 0b2h,05eh,000h,0beh,003h,05eh,0bdh,0b5h,05eh,05eh,000h,0bfh,0beh,0afh,0bfh,0beh	; 6d50  .^...^..^^......
	defb 0bfh,0beh,0b1h,0bfh,0beh,0bfh,0beh,0bch,0bfh,0beh,0afh,0bfh,0beh,0bfh,0beh,0bdh	; 6d60  ................
	defb 0bdh,0b4h,0beh,004h,0fdh,0b9h,0beh,004h,0fdh,0b4h,0beh,003h,05eh,000h,05eh,0bdh	; 6d70  ............^.^.
	defb 05eh,05eh,000h,05eh,0b0h,05eh,05eh,0afh,0bfh,0beh,0bfh,0beh,0afh,0bfh,0beh,0b0h	; 6d80  ^^.^.^^.........
	defb 0bfh,0beh,0bfh,0beh,0bdh,0bfh,0beh,0bfh,0beh,0afh,0bfh,0beh,061h,0bbh,061h,082h	; 6d90  ............a.a.
	defb 0bbh,082h,0b0h,0fdh,0b5h,0fdh,0bdh,0b0h,0beh,004h,05eh,000h,05eh,000h,05eh,000h	; 6da0  ..........^.^.^.
	defb 0beh,003h,05eh,000h,05eh,000h,05eh,05eh,000h,05eh,0b0h,05eh,05eh,000h,05eh,0b0h	; 6db0  ..^.^.^^.^.^^.^.
	defb 0beh,003h,05eh,0beh,003h,0beh,0afh,0bfh,0beh,0b5h,0bfh,0beh,000h,0bfh,0beh,0bfh	; 6dc0  ..^.............
	defb 0beh,000h,0bfh,0beh,0b3h,0beh,003h,0beh,0afh,0bfh,0beh,0bdh,0bdh,0b1h,0beh,008h	; 6dd0  ................
	defb 0fdh,0b7h,0beh,004h,0fdh,0b3h,0beh,005h,05eh,0b0h,0beh,004h,05eh,0afh,0beh,004h	; 6de0  ........^...^...
	defb 05eh,0afh,05eh,05eh,0afh,05eh,05eh,000h,0beh,005h,05eh,0beh,005h,0beh,0afh,0bfh	; 6df0  ^.^^.^^...^.....
	defb 0beh,0bfh,0beh,0afh,0bfh,0beh,0bfh,0beh,0afh,0beh,004h,0beh,0b0h,0bfh,0beh,0bfh	; 6e00  ................
	defb 0beh,0afh,0beh,005h,0beh,0afh,061h,0b9h,061h,0afh,082h,0b9h,082h,0bdh,0b3h,0fdh	; 6e10  ......a.a.......
	defb 0b1h,0fdh,0bdh,0bdh,0bdh,0bdh,0b4h,061h,0b7h,061h,0b1h,082h,0b7h,082h,0bdh,0bdh	; 6e20  .......a.a......
	defb 0bdh,0bdh,0bdh,0bdh,0b2h,061h,061h,0b3h,061h,061h,0b3h,082h,082h,0b3h,082h,082h	; 6e30  .....aa.aa......
	defb 0b0h,002h,002h,0beh,005h,0ffh,0beh,004h,002h,0beh,003h,0ffh,0beh,004h,002h,0beh	; 6e40  ................
	defb 005h,0ffh,0beh,003h,002h,0beh,005h,0ffh,0beh,005h,002h,0beh,003h,0ffh,002h,002h	; 6e50  ................
	defb 0beh,006h,0ffh,0beh,003h,002h,0beh,005h,0ffh,002h,002h,0beh,007h,0ffh,002h,002h	; 6e60  ................
	defb 0beh,005h,0ffh,0beh,003h,002h,0beh,005h,0ffh,0beh,023h,002h,0cbh,0cbh,0beh,003h	; 6e70  ..........#.....
	defb 002h,0cbh,002h,0beh,004h,0cbh,002h,002h,0cbh,000h,0fdh,000h,0beh,003h,0fdh,000h	; 6e80  ................
	defb 0fdh,0afh,0fdh,0b3h,0fdh,000h,0fdh,0fdh,0afh,0fdh,000h,0fdh,000h,0fdh,0fdh,0afh	; 6e90  ................
	defb 0fdh,0b0h,0fdh,0b4h,0beh,004h,0fdh,0afh,0fdh,0afh,0fdh,0fdh,000h,0fdh,0b0h,0beh	; 6ea0  ................
	defb 003h,0fdh,0b0h,0fdh,0afh,0fdh,0fdh,000h,0fdh,000h,0fdh,000h,0fdh,0fdh,0afh,0fdh	; 6eb0  ................
	defb 0b1h,0fdh,0b4h,0fdh,0bdh,0b1h,0c9h,0b3h,0c9h,000h,0c9h,0c9h,000h,0c9h,0b9h,0fdh	; 6ec0  ................
	defb 0b3h,0fdh,0fdh,0b3h,0fdh,0fdh,0b4h,0fdh,000h,0fdh,0bdh,000h,0fdh,0fdh,000h,0fdh	; 6ed0  ................
	defb 0fdh,0afh,0fdh,000h,0fdh,0bdh,0bdh,0b6h,0beh,006h,0c9h,0afh,0c9h,0b3h,0c9h,0c9h	; 6ee0  ................
	defb 0b6h,0fdh,0bdh,0fdh,0afh,0fdh,0b0h,0fdh,0fdh,0afh,0fdh,000h,0fdh,000h,0fdh,0b4h	; 6ef0  ................
	defb 0beh,004h,0fdh,0b2h,0beh,003h,0fdh,0b2h,0fdh,000h,0fdh,0afh,0fdh,0afh,0fdh,0fdh	; 6f00  ................
	defb 000h,0fdh,000h,0fdh,000h,0fdh,0fdh,0b2h,0fdh,0fdh,000h,0fdh,0fdh,0b0h,0fdh,0fdh	; 6f10  ................
	defb 000h,0fdh,0fdh,0b0h,0beh,005h,0fdh,0b1h,0c9h,000h,0c9h,000h,0c9h,0b7h,0c9h,0c9h	; 6f20  ................
	defb 000h,0c9h,0bdh,0b1h,0fdh,0fdh,000h,0fdh,0fdh,0b1h,0fdh,0fdh,0afh,0fdh,0b6h,0beh	; 6f30  ................
	defb 004h,0fdh,0afh,0fdh,0b1h,0fdh,0fdh,000h,0fdh,0b0h,0fdh,0b2h,0fdh,0afh,0fdh,0fdh	; 6f40  ................
	defb 000h,0fdh,0afh,0beh,003h,0fdh,0b2h,0fdh,0fdh,000h,0fdh,0fdh,0b0h,0fdh,0fdh,000h	; 6f50  ................
	defb 0fdh,0fdh,0b0h,0beh,005h,0fdh,0bdh,0afh,0c9h,000h,0c9h,0c9h,0bdh,0b1h,0fdh,0afh	; 6f60  ................
	defb 0fdh,0b1h,0fdh,0fdh,0b5h,0fdh,0fdh,0afh,0fdh,0bdh,0bdh,0b4h,0fdh,0bdh,0bdh,0b5h	; 6f70  ................
	defb 0c9h,000h,0c9h,0b3h,0fdh,0afh,0fdh,0fdh,000h,0fdh,0afh,0fdh,0b0h,0fdh,0b2h,0beh	; 6f80  ................
	defb 004h,0fdh,000h,0fdh,000h,0fdh,0fdh,0afh,0fdh,000h,0beh,004h,0fdh,0afh,0fdh,000h	; 6f90  ................
	defb 0beh,004h,0fdh,0afh,0fdh,000h,0fdh,0afh,0fdh,0fdh,000h,0fdh,0b6h,0fdh,0afh,0fdh	; 6fa0  ................
	defb 0fdh,000h,0fdh,0afh,0beh,003h,0fdh,000h,0fdh,0b2h,0fdh,0b2h,0fdh,0fdh,000h,0fdh	; 6fb0  ................
	defb 0fdh,0bdh,0afh,0c9h,0afh,0c9h,0afh,0c9h,0afh,0beh,004h,0c9h,000h,0c9h,0afh,0beh	; 6fc0  ................
	defb 005h,0fdh,0b0h,0beh,005h,0fdh,0afh,0beh,007h,0fdh,0afh,0beh,005h,0fdh,0b3h,0fdh	; 6fd0  ................
	defb 0fdh,0afh,0beh,006h,0fdh,0b0h,0beh,005h,0fdh,0b1h,0beh,003h,0fdh,0b1h,0beh,005h	; 6fe0  ................
	defb 0fdh,0b0h,0beh,004h,0fdh,0b9h,0beh,005h,0fdh,0b7h,0c9h,0c9h,000h,0c9h,000h,0c9h	; 6ff0  ................
	defb 0c9h,000h,0beh,004h,0c9h,0b0h,0beh,006h,0c9h,0afh,0cbh,002h,002h,0cbh,0cbh,002h	; 7000  ................
	defb 0beh,005h,0cbh,0beh,005h,002h,0b5h,0beh,008h,0b7h,0bdh,0bdh,0bdh,0bdh,0bdh,0bdh	; 7010  ................
	defb 0b5h,0c9h,0c9h,000h,0c9h,0b9h,0beh,008h,06ch,0bdh,0bdh,0bdh,0bdh,0bdh,0bdh,0bdh	; 7020  ........l.......
	defb 0b5h,0beh,008h,024h,0bdh,0bdh,0bdh,0bdh,0bdh,0bdh,0bdh,0bdh,0bdh,0bdh,0bdh,0bdh	; 7030  ...$............
	defb 0bdh,0bdh,0b5h,0c9h,0c9h,000h,0c9h,0bdh,0bdh,0bdh,0bdh,0bdh,0bdh,0bdh,0b9h,0beh	; 7040  ................
	defb 003h,0c9h,0bah,0beh,008h,024h,0bdh,0bdh,0bdh,0bdh,0bdh,0bdh,000h,0c9h,0c9h,000h	; 7050  .....$..........
	defb 0c9h,0bdh,0b0h,0beh,008h,06ch,0bdh,0bdh,0bdh,0bdh,0bdh,0bdh,0beh,004h,0c9h,0afh	; 7060  .....l..........
	defb 0c9h,0c9h,0bdh,0beh,008h,0b7h,0bdh,0bdh,0bdh,0bdh,0bdh,0bdh	; 7070  ............

; ----------------------------------------------------------------------
; DATOS resto_b01_2: Restos: lo que habia en la memoria. Nada los lee
;   0x707c..0x7100  (132 bytes)
DATA_resto_b01_2:
	defb 0afh,0ffh,0ffh,0afh,0ffh,0ffh,0afh,0ffh,0ffh,0afh,0ffh,0ffh,0afh,0ffh,0ffh,0afh	; 707c  ................
	defb 0ffh,0ffh,0afh,0ffh,0ffh,0afh,0ffh,0ffh,0afh,0ffh,0ffh,0afh,0ffh,0ffh,0afh,0ffh	; 708c  ................
	defb 0ffh,0afh,0ffh,0ffh,0afh,0ffh,0ffh,0afh,0ffh,0ffh,0afh,0ffh,0ffh,0afh,0ffh,0ffh	; 709c  ................
	defb 0afh,0ffh,0ffh,0afh,0ffh,0ffh,0afh,0ffh,0ffh,0afh,0ffh,0ffh,0afh,0ffh,0ffh,0afh	; 70ac  ................
	defb 0ffh,0ffh,0afh,0ffh,0ffh,0afh,0ffh,0ffh,0afh,0ffh,0ffh,0afh,0ffh,0ffh,0afh,0ffh	; 70bc  ................
	defb 0ffh,0afh,0ffh,0ffh,0afh,0ffh,0ffh,0afh,0ffh,0ffh,0afh,0ffh,0ffh,0afh,0ffh,0ffh	; 70cc  ................
	defb 0bdh,0bdh,0bdh,0bdh,0bdh,0bdh,0bdh,0bdh,08ch,0d0h,03ah,0dch,0c0h,00fh,038h,01bh	; 70dc  ..........:...8.
	defb 021h,009h,00bh,0cdh,00dh,056h,03ah,07fh,0d1h,0cdh,016h,04ch,021h,08ch,0d0h,0e5h	; 70ec  !....V:....L!...
	defb 01ah,0feh,024h,077h	; 70fc

; ======================================================================
; CODIGO 0x7100..0x7547  (1095 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== EL ORDENADOR JUEGA =====
; ----------------------------------------------------------------------
e_ordenador:		; Con que palo, con que fuerza y hacia donde
	jp ordenador		;7100   ; prueba golpes hasta que uno le vale, y ese es el que da
ordenador:		; Prueba golpes hasta que uno le vale, y ese es el que da
	ld c,006h		;7103
	ld a,(0c0dbh)		;7105   ; 0xC0DB golpes del 2 en este hoyo
	ld b,a			;7108
	ld a,(0c0dah)		;7109   ; cuatro pruebas si va ganando, y seis si no
	sub b			;710c
	jr c,ordenador_7111		;710d
	dec c			;710f
	dec c			;7110
ordenador_7111:
	ld a,c			;7111
	ld (0db8ah),a		;7112   ; 0xDB8A pruebas que le quedan al ordenador
	xor a			;7115
	ld (0dd45h),a		;7116   ; 0xDD45 pruebas malas seguidas
	ld hl,0db98h		;7119   ; 0xDB98 donde ha caido la prueba: X
	ld (hl),0ffh		;711c
	ld de,0db99h		;711e   ; el resultado de antes, borrado
	ld bc,0000ch		;7121   ; doce bytes
	ldir		;7124   ; copiado
	ld a,(0c0e4h)		;7126   ; 0xC0E4 si se ve el green de cerca
	and a			;7129   ; ¿se ve el hoyo entero?
	jp nz,ordenador_en_el_green		;712a   ; con el putter
	ld hl,07547h		;712d   ; los de EAST
	ld a,(0d07ch)		;7130   ; 0xD07C campo: 0 EAST, 1 WEST
	and a			;7133   ; ¿EAST?
	jr z,ordenador_adonde		;7134   ; los sitios a los que apunta en este hoyo
	ld hl,075d7h		;7136   ; los de WEST
ordenador_adonde:		; Los sitios a los que apunta en este hoyo
	ld a,(0c0edh)		;7139   ; 0xC0ED el hoyo, de 0 a 17
	rlca			;713c   ; x2
	rlca			;713d   ; x4
	rlca			;713e   ; x8
	ld c,a			;713f
	ld b,000h		;7140
	add hl,bc			;7142
	ld a,(0d68eh)		;7143   ; y si no, la bandera
	ld (0db8bh),a		;7146   ; 0xDB8B adonde apunta: X
	ld a,(0d68fh)		;7149   ; 0xD68F el agujero en el hoyo: Y
	ld (0db8ch),a		;714c   ; 0xDB8C adonde apunta: Y
	xor a			;714f
	ld (0db8dh),a		;7150   ; 0xDB8D adonde apunta: Y, alto
	ld a,005h		;7153   ; a cinco puntos
	ld (0db8eh),a		;7155   ; le vale a menos de 5
ordenador_llega:		; El primero de la lista que quede al alcance
	push hl			;7158
	call distancia_al_objetivo		;7159   ; HL
	ld (0db93h),hl		;715c   ; 0xDB93 la distancia al objetivo
	ld b,l			;715f
	ld d,000h		;7160
	ld e,093h		;7162   ; a menos de 147
	and a			;7164
	sbc hl,de		;7165
	pop hl			;7167
	jr c,ordenador_palo		;7168   ; el palo mas corto que llega
	ld de,0db8bh		;716a   ; 0xDB8B adonde apunta: X
	ld bc,00004h		;716d   ; el sitio siguiente
	ldir		;7170   ; copiado
	jr ordenador_llega		;7172   ; el primero de la lista que quede al alcance
ordenador_palo:		; El palo mas corto que llega
	ld hl,07667h		;7174   ; del SW a la madera 1
ordenador_palo_otro:		; El que sigue
	ld c,(hl)			;7177
	inc hl			;7178
	ld a,(hl)			;7179
	inc hl			;717a
	inc hl			;717b
	inc hl			;717c
	cp b			;717d   ; llega con eso?
	jr c,ordenador_palo_otro		;717e   ; el que sigue
	ld a,c			;7180
	cp 004h		;7181   ; las maderas 5 y 6 y los hierros 1 y 2 no los usa
	jr c,ordenador_palo_ya		;7183   ; ese
	cp 008h		;7185
	jr c,ordenador_palo_otro		;7187   ; el que sigue
ordenador_palo_ya:		; Ese
	ld (0db91h),a		;7189   ; 0xDB91 el palo que prueba
	ld a,(0d5fah)		;718c   ; 0xD5FA donde esta la bola del 2
	cp 003h		;718f   ; ¿arena?
	jr nz,ordenador_palo_ya_7198		;7191
	ld a,010h		;7193   ; desde la arena, siempre el SW
	ld (0db91h),a		;7195   ; 0xDB91 el palo que prueba
ordenador_palo_ya_7198:
	dec hl			;7198
	ld a,(hl)			;7199
	ld (0db96h),a		;719a   ; 0xDB96 y las centesimas
	dec hl			;719d
	ld a,(hl)			;719e
	ld c,a			;719f
	ld (0db95h),a		;71a0   ; 0xDB95 lo que da el palo por punto de potencia
	call fuerza_para		;71a3   ; cuantos puntos de potencia hacen falta para B, a C puntos y tantas cen
	ld a,(0d5fah)		;71a6   ; 0xD5FA donde esta la bola del 2
	cp 003h		;71a9   ; ¿arena?
	jr nz,ordenador_palo_ya_71B2		;71ab
	ld a,02fh		;71ad   ; y con toda la fuerza
	ld (0db92h),a		;71af   ; 0xDB92 la potencia que prueba
ordenador_palo_ya_71B2:
	call rumbo_al_objetivo		;71b2   ; desde la bola
	ld (0db90h),a		;71b5   ; 0xDB90 el rumbo que prueba
ordenador_prueba:		; Da un golpe y mira donde cae
	call da_un_golpe_de_prueba		;71b8   ; la fisica entera, sin pintar nada
	ld a,(0db9bh)		;71bb   ; 0xDB9B que habia donde ha caido
	bit 7,a		;71be   ; le ha dado a un arbol?
	jr z,ordenador_se_aparta_71E4		;71c0
ordenador_se_aparta:		; Gira a un lado y a otro, cada vez mas
	ld a,(0db90h)		;71c2   ; 0xDB90 el rumbo que prueba
	add a,003h		;71c5
	ld (0db90h),a		;71c7   ; 0xDB90 el rumbo que prueba
	ld a,(0dd45h)		;71ca   ; 0xDD45 pruebas malas seguidas
	inc a			;71cd
	ld (0dd45h),a		;71ce   ; 0xDD45 pruebas malas seguidas
	cp 003h		;71d1   ; tres seguidas: gasta una prueba
	jr nz,ordenador_prueba		;71d3   ; da un golpe y mira donde cae
	xor a			;71d5
	ld (0dd45h),a		;71d6   ; 0xDD45 pruebas malas seguidas
	ld a,(0db8ah)		;71d9   ; 0xDB8A pruebas que le quedan al ordenador
	dec a			;71dc
	jr z,ordenador_prueba		;71dd   ; da un golpe y mira donde cae
	ld (0db8ah),a		;71df   ; 0xDB8A pruebas que le quedan al ordenador
	jr ordenador_prueba		;71e2   ; da un golpe y mira donde cae
ordenador_se_aparta_71E4:
	cp 005h		;71e4
	jr nz,ordenador_mira_71F2		;71e6
ordenador_mira:		; Ha quedado bastante cerca?
	ld a,(0db90h)		;71e8   ; 0xDB90 el rumbo que prueba
	add a,003h		;71eb
	ld (0db90h),a		;71ed   ; 0xDB90 el rumbo que prueba
	jr ordenador_prueba		;71f0   ; da un golpe y mira donde cae
ordenador_mira_71F2:
	cp 007h		;71f2
	jp z,ordenador_decide		;71f4   ; en el green: ya vale
	call distancia_de_la_prueba		;71f7   ; de donde ha caido a donde se queria
	ld a,h			;71fa
	and a			;71fb
	jr nz,ordenador_la_mejor		;71fc   ; se guarda la que mas se acerca
	ld a,(0db8eh)		;71fe   ; 0xDB8E a que distancia le vale
	cp l			;7201   ; bastante cerca?
	jp nc,ordenador_decide		;7202   ; deja puestos el palo, el rumbo y la fuerza
ordenador_la_mejor:		; Se guarda la que mas se acerca
	call distancia_de_la_prueba		;7205   ; de donde ha caido a donde se queria
	push hl			;7208
	ld de,(0db9dh)		;7209   ; 0xDB9D a que distancia quedo la mejor
	and a			;720d
	sbc hl,de		;720e   ; mas cerca que la mejor?
	pop hl			;7210
	jr nc,ordenador_repite		;7211   ; con lo aprendido
	ld (0db9dh),hl		;7213   ; 0xDB9D a que distancia quedo la mejor
	ld a,(0db9bh)		;7216   ; 0xDB9B que habia donde ha caido
	ld (0db9ch),a		;7219   ; 0xDB9C lo de la mejor prueba
	ld a,(0db9fh)		;721c   ; 0xDB9F el rumbo de la prueba
	ld (0dba0h),a		;721f   ; 0xDBA0 el rumbo de la mejor
	ld a,(0dba3h)		;7222   ; 0xDBA3 la potencia de la prueba
	ld (0dba4h),a		;7225   ; 0xDBA4 la potencia de la mejor
	ld a,(0dba1h)		;7228   ; 0xDBA1 el palo de la prueba
	ld (0dba2h),a		;722b   ; 0xDBA2 el palo de la mejor
ordenador_repite:		; Con lo aprendido
	ld a,(0dba2h)		;722e   ; 0xDBA2 el palo de la mejor
	ld (0db91h),a		;7231   ; 0xDB91 el palo que prueba
	ld a,(0dba0h)		;7234   ; 0xDBA0 el rumbo de la mejor
	ld (0db90h),a		;7237   ; 0xDB90 el rumbo que prueba
	ld a,(0dba4h)		;723a   ; 0xDBA4 la potencia de la mejor
	ld (0db92h),a		;723d   ; 0xDB92 la potencia que prueba
	ld a,(0db8ah)		;7240   ; sin mas pruebas: la mejor que tenga
	dec a			;7243
	jp z,ordenador_decide		;7244   ; deja puestos el palo, el rumbo y la fuerza
	ld (0db8ah),a		;7247   ; 0xDB8A pruebas que le quedan al ordenador
	call distancia_andada		;724a   ; lo que ha recorrido la prueba
	ex de,hl			;724d
	ld hl,(0db93h)		;724e   ; 0xDB93 la distancia al objetivo
	ld a,(0dba1h)		;7251   ; 0xDBA1 el palo de la prueba
	and a			;7254
	sbc hl,de		;7255   ; corta o larga?
	jr nc,ordenador_palo_mas_largo		;7257   ; no llega ni con todo
ordenador_palo_mas_corto:		; Se ha pasado con el minimo
	inc a			;7259
	cp 011h		;725a   ; mas corto que el SW no hay
	jr nc,ordenador_menos_fuerza		;725c   ; se ha pasado
	cp 004h		;725e   ; estos no los lleva
	jr z,ordenador_palo_mas_corto		;7260   ; se ha pasado con el minimo
	cp 005h		;7262
	jr z,ordenador_palo_mas_corto		;7264   ; se ha pasado con el minimo
	cp 006h		;7266
	jr z,ordenador_palo_mas_corto		;7268   ; se ha pasado con el minimo
	cp 007h		;726a
	jr z,ordenador_palo_mas_corto		;726c   ; se ha pasado con el minimo
	jr ordenador_mas_fuerza_72BE		;726e
ordenador_menos_fuerza:		; Se ha pasado
	ld a,l			;7270
	neg		;7271   ; en positivo
	ld b,a			;7273
	ld a,(0db95h)		;7274   ; 0xDB95 lo que da el palo por punto de potencia
	ld c,a			;7277
	ld a,(0dba3h)		;7278   ; 0xDBA3 la potencia de la prueba
	push af			;727b
	call fuerza_para		;727c   ; cuantos puntos de potencia hacen falta para B, a C puntos y tantas cen
	pop af			;727f
	ld b,a			;7280
	ld a,(0dba3h)		;7281   ; 0xDBA3 la potencia de la prueba
	sub b			;7284
	jr nc,ordenador_menos_fuerza_7289		;7285
	ld a,001h		;7287   ; por lo menos, uno
ordenador_menos_fuerza_7289:
	ld (0db92h),a		;7289   ; 0xDB92 la potencia que prueba
	jr ordenador_corrige_rumbo		;728c   ; la mitad de lo que se ha ido
ordenador_palo_mas_largo:		; No llega ni con todo
	sub 001h		;728e
	jr c,ordenador_mas_fuerza		;7290   ; se ha quedado corto
	cp 004h		;7292   ; estos no los lleva
	jr z,ordenador_palo_mas_largo		;7294   ; no llega ni con todo
	cp 005h		;7296
	jr z,ordenador_palo_mas_largo		;7298   ; no llega ni con todo
	cp 006h		;729a
	jr z,ordenador_palo_mas_largo		;729c   ; no llega ni con todo
	cp 007h		;729e
	jr z,ordenador_palo_mas_largo		;72a0   ; no llega ni con todo
	jr ordenador_mas_fuerza_72BE		;72a2
ordenador_mas_fuerza:		; Se ha quedado corto
	ld b,l			;72a4
	ld a,(0db95h)		;72a5   ; 0xDB95 lo que da el palo por punto de potencia
	ld c,a			;72a8
	ld a,(0dba3h)		;72a9   ; 0xDBA3 la potencia de la prueba
	push af			;72ac
	call fuerza_para		;72ad   ; cuantos puntos de potencia hacen falta para B, a C puntos y tantas cen
	pop af			;72b0
	ld b,a			;72b1
	ld a,(0dba3h)		;72b2   ; 0xDBA3 la potencia de la prueba
	add a,b			;72b5
	cp 030h		;72b6   ; 47 como mucho
	jr c,ordenador_menos_fuerza_7289		;72b8
	ld a,02fh		;72ba
	jr ordenador_menos_fuerza_7289		;72bc
ordenador_mas_fuerza_72BE:
	ld hl,076a7h		;72be
	sla a		;72c1
	sla a		;72c3
	ld e,a			;72c5
	ld d,000h		;72c6
	and a			;72c8
	sbc hl,de		;72c9
	ld a,(hl)			;72cb
	ld (0db91h),a		;72cc   ; 0xDB91 el palo que prueba
ordenador_corrige_rumbo:		; La mitad de lo que se ha ido
	call rumbo_andado		;72cf   ; el que ha llevado la prueba
	ld b,a			;72d2
	ld a,(0db9fh)		;72d3   ; 0xDB9F el rumbo de la prueba
	sub b			;72d6
	jr nc,ordenador_corrige_rumbo_72EA		;72d7
	neg		;72d9   ; en positivo
	bit 7,a		;72db   ; por donde es mas corto
	jr z,ordenador_corrige_rumbo_72E1		;72dd
	neg		;72df   ; en positivo
ordenador_corrige_rumbo_72E1:
	srl a		;72e1
	ld b,a			;72e3
	ld a,(0db9fh)		;72e4   ; 0xDB9F el rumbo de la prueba
	sub b			;72e7
	jr ordenador_otra		;72e8   ; otra prueba
ordenador_corrige_rumbo_72EA:
	bit 7,a		;72ea
	jr z,ordenador_corrige_rumbo_72F0		;72ec
	neg		;72ee   ; en positivo
ordenador_corrige_rumbo_72F0:
	srl a		;72f0
	ld b,a			;72f2
	ld a,(0db9fh)		;72f3   ; 0xDB9F el rumbo de la prueba
	add a,b			;72f6
ordenador_otra:		; Otra prueba
	ld (0db90h),a		;72f7   ; 0xDB90 el rumbo que prueba
	jp ordenador_prueba		;72fa   ; da un golpe y mira donde cae
ordenador_en_el_green:		; Con el putter: la fuerza por la distancia, y corrige
	ld a,011h		;72fd   ; el putter
	ld (0db91h),a		;72ff   ; 0xDB91 el palo que prueba
	ld a,(0d685h)		;7302   ; 0xD685 el agujero en el green: X
	ld (0db8bh),a		;7305   ; 0xDB8B adonde apunta: X
	ld a,(0d686h)		;7308   ; 0xD686 el agujero en el green: Y
	ld (0db8ch),a		;730b   ; 0xDB8C adonde apunta: Y
	xor a			;730e
	ld (0db8dh),a		;730f   ; 0xDB8D adonde apunta: Y, alto
	call distancia_al_objetivo		;7312   ; HL
	ld (0db93h),hl		;7315   ; 0xDB93 la distancia al objetivo
	ld b,l			;7318
	ld a,002h		;7319   ; dos puntos y medio por punto de potencia
	ld (0db95h),a		;731b   ; 0xDB95 lo que da el palo por punto de potencia
	ld c,a			;731e
	ld a,032h		;731f   ; y cincuenta centesimas
	ld (0db96h),a		;7321   ; 0xDB96 y las centesimas
	call fuerza_para		;7324   ; cuantos puntos de potencia hacen falta para B, a C puntos y tantas cen
	call rumbo_al_objetivo		;7327   ; desde la bola
	ld (0db90h),a		;732a   ; 0xDB90 el rumbo que prueba
	ld (0dba0h),a		;732d   ; 0xDBA0 el rumbo de la mejor
ordenador_patea:		; Da un golpe de prueba en el green
	call da_un_golpe_de_prueba		;7330   ; la fisica entera, sin pintar nada
	ld a,(0db9bh)		;7333   ; 0xDB9B que habia donde ha caido
	cp 008h		;7336   ; dentro: ya vale
	jr z,ordenador_decide		;7338   ; deja puestos el palo, el rumbo y la fuerza
	ld a,(0db8ah)		;733a   ; 0xDB8A pruebas que le quedan al ordenador
	dec a			;733d
	jr z,ordenador_decide		;733e   ; deja puestos el palo, el rumbo y la fuerza
	ld (0db8ah),a		;7340   ; 0xDB8A pruebas que le quedan al ordenador
	call distancia_andada		;7343   ; lo que ha recorrido la prueba
	ex de,hl			;7346
	ld hl,(0db93h)		;7347   ; 0xDB93 la distancia al objetivo
	and a			;734a
	sbc hl,de		;734b
	jr nc,ordenador_patea_7368		;734d
	ld a,l			;734f
	neg		;7350   ; en positivo
	ld b,a			;7352
	ld c,002h		;7353
	ld a,(0db92h)		;7355   ; 0xDB92 la potencia que prueba
	push af			;7358
	call fuerza_para		;7359   ; cuantos puntos de potencia hacen falta para B, a C puntos y tantas cen
	ld a,(0db92h)		;735c   ; 0xDB92 la potencia que prueba
	ld b,a			;735f
	pop af			;7360
	sub b			;7361
	jr nc,ordenador_patea_fuerza		;7362   ; corrige la fuerza
	ld a,001h		;7364   ; por lo menos, uno
	jr ordenador_patea_fuerza		;7366   ; corrige la fuerza
ordenador_patea_7368:
	ld b,l			;7368
	ld c,002h		;7369
	ld a,(0db92h)		;736b   ; 0xDB92 la potencia que prueba
	push af			;736e
	call fuerza_para		;736f   ; cuantos puntos de potencia hacen falta para B, a C puntos y tantas cen
	ld a,(0db92h)		;7372   ; 0xDB92 la potencia que prueba
	ld b,a			;7375
	pop af			;7376
	add a,b			;7377
	cp 030h		;7378   ; 47 como mucho
	jr c,ordenador_patea_fuerza		;737a   ; corrige la fuerza
	ld a,02fh		;737c
ordenador_patea_fuerza:		; Corrige la fuerza
	ld (0db92h),a		;737e   ; 0xDB92 la potencia que prueba
	call rumbo_andado		;7381   ; el que ha llevado la prueba
	ld b,a			;7384
	ld a,(0dba0h)		;7385   ; 0xDBA0 el rumbo de la mejor
	sub b			;7388
	jr nc,ordenador_patea_fuerza_739C		;7389
	neg		;738b   ; en positivo
	bit 7,a		;738d
	jr z,ordenador_patea_fuerza_7393		;738f
	neg		;7391   ; en positivo
ordenador_patea_fuerza_7393:
	srl a		;7393
	ld b,a			;7395
	ld a,(0dba0h)		;7396   ; 0xDBA0 el rumbo de la mejor
	sub b			;7399
	jr ordenador_patea_fuerza_73A9		;739a
ordenador_patea_fuerza_739C:
	bit 7,a		;739c
	jr z,ordenador_patea_fuerza_73A2		;739e
	neg		;73a0   ; en positivo
ordenador_patea_fuerza_73A2:
	srl a		;73a2
	ld b,a			;73a4
	ld a,(0dba0h)		;73a5   ; 0xDBA0 el rumbo de la mejor
	add a,b			;73a8
ordenador_patea_fuerza_73A9:
	ld (0db90h),a		;73a9   ; 0xDB90 el rumbo que prueba
	jp ordenador_patea		;73ac   ; da un golpe de prueba en el green
ordenador_decide:		; Deja puestos el palo, el rumbo y la fuerza
	ld a,(0db92h)		;73af   ; 0xDB92 la potencia que prueba
	ld (0c0e1h),a		;73b2   ; 0xC0E1 la potencia, de 0 a 47
	ld a,(0db90h)		;73b5   ; 0xDB90 el rumbo que prueba
	ld (0d654h),a		;73b8   ; 0xD654 hacia donde
	ld a,(0db91h)		;73bb   ; 0xDB91 el palo que prueba
	ld (0c0e0h),a		;73be   ; 0xC0E0 el palo
	ld (0c0dfh),a		;73c1   ; 0xC0DF el palo del 2
	ret			;73c4
da_un_golpe_de_prueba:		; La fisica entera, sin pintar nada
	ld a,001h		;73c5   ; un golpe de prueba
	ld (0d68dh),a		;73c7   ; 0xD68D si el golpe es de prueba, sin pintarlo
	ld a,(0db92h)		;73ca   ; 0xDB92 la potencia que prueba
	ld (0dba3h),a		;73cd   ; 0xDBA3 la potencia de la prueba
	ld (0c0e1h),a		;73d0   ; 0xC0E1 la potencia, de 0 a 47
	ld a,(0db91h)		;73d3   ; 0xDB91 el palo que prueba
	ld (0dba1h),a		;73d6   ; 0xDBA1 el palo de la prueba
	ld (0c0e0h),a		;73d9   ; 0xC0E0 el palo
	ld a,(0db90h)		;73dc   ; 0xDB90 el rumbo que prueba
	ld (0db9fh),a		;73df   ; 0xDB9F el rumbo de la prueba
	ld (0d654h),a		;73e2   ; 0xD654 hacia donde
	call 0803ah		;73e5   ; b00 k_golpe: un golpe, de prueba
	xor a			;73e8   ; un golpe de verdad
	ld (0d68dh),a		;73e9   ; 0xD68D si el golpe es de prueba, sin pintarlo
	ret			;73ec
distancia_al_objetivo:		; HL
	call del_objetivo_a_la_bola		;73ed   ; las dos diferencias
distancia_con_escala:		; Por si iba entre cuatro
	call 08034h		;73f0   ; b00 k_distancia: la raiz de la suma de los cuadrados
	ld l,a			;73f3
	ld h,000h		;73f4
	ld a,(0db8fh)		;73f6   ; 0xDB8F si la distancia va entre cuatro
	and a			;73f9
	ret z			;73fa
	sla l		;73fb   ; x2
	rl h		;73fd
	sla l		;73ff   ; x4
	rl h		;7401
	ret			;7403
distancia_de_la_prueba:		; De donde ha caido a donde se queria
	call del_objetivo_a_la_prueba		;7404   ; las dos diferencias
	jr distancia_con_escala		;7407   ; por si iba entre cuatro
distancia_andada:		; Lo que ha recorrido la prueba
	call de_la_prueba_a_la_bola		;7409   ; las dos diferencias
	jr distancia_con_escala		;740c   ; por si iba entre cuatro
rumbo_al_objetivo:		; Desde la bola
	call del_objetivo_a_la_bola		;740e   ; las dos diferencias
	jp 08037h		;7411   ; b00 k_rumbo: el rumbo de dos componentes
rumbo_andado:		; El que ha llevado la prueba
	call de_la_prueba_a_la_bola		;7414   ; las dos diferencias
	jp 08037h		;7417   ; b00 k_rumbo: el rumbo de dos componentes
del_objetivo_a_la_bola:		; Las dos diferencias
	ld a,(0c0e4h)		;741a   ; 0xC0E4 si se ve el green de cerca
	and a			;741d   ; ¿se ve el hoyo entero?
	ld a,(0d622h)		;741e   ; 0xD622 la bola: X, en puntos
	jr z,del_objetivo_a_la_bola_ya		;7421
	push af			;7423
	ld a,(0d687h)		;7424   ; 0xD687 el green en el hoyo: X
	ld b,a			;7427
	pop af			;7428
	sub b			;7429
	rlca			;742a   ; x2
	rlca			;742b   ; x4
	rlca			;742c   ; x8
del_objetivo_a_la_bola_ya:
	ld b,a			;742d
	ld hl,(0db8ch)		;742e   ; 0xDB8C adonde apunta: Y
	ld de,(0d625h)		;7431   ; 0xD625 la bola: Y, en puntos
	ld a,(0c0e4h)		;7435   ; 0xC0E4 si se ve el green de cerca
	and a			;7438   ; ¿se ve el hoyo entero?
	ld a,(0db8bh)		;7439   ; 0xDB8B adonde apunta: X
	jr z,resta_los_dos		;743c   ; lo que hay a lo ancho y a lo alto
	push hl			;743e
	ld hl,(0d625h)		;743f   ; 0xD625 la bola: Y, en puntos
	ld a,(0d688h)		;7442   ; 0xD688 el green en el hoyo: Y
	ld e,a			;7445
	ld d,000h		;7446
	and a			;7448
	sbc hl,de		;7449
	sla l		;744b   ; x2
	rl h		;744d
	sla l		;744f   ; x4
	rl h		;7451
	sla l		;7453   ; x8
	rl h		;7455
	ex de,hl			;7457
	pop hl			;7458
	ld a,(0db8bh)		;7459   ; 0xDB8B adonde apunta: X
resta_los_dos:		; Lo que hay a lo ancho y a lo alto
	sub b			;745c
	jr nc,resta_los_dos_7482		;745d
	neg		;745f   ; en positivo
	and a			;7461
	sbc hl,de		;7462
	jr nc,resta_los_dos_747B		;7464
	ld de,00000h		;7466
	ex de,hl			;7469
	and a			;746a
	sbc hl,de		;746b
	call cabe_en_un_byte		;746d   ; si no, lo parte entre cuatro
	ld de,00000h		;7470
	ex de,hl			;7473
	and a			;7474
	sbc hl,de		;7475
	neg		;7477   ; en positivo
	jr resta_los_dos_749D		;7479
resta_los_dos_747B:
	call cabe_en_un_byte		;747b   ; si no, lo parte entre cuatro
	neg		;747e   ; en positivo
	jr resta_los_dos_749D		;7480
resta_los_dos_7482:
	and a			;7482
	sbc hl,de		;7483
	jr nc,resta_los_dos_749A		;7485
	ld de,00000h		;7487
	ex de,hl			;748a
	and a			;748b
	sbc hl,de		;748c
	call cabe_en_un_byte		;748e   ; si no, lo parte entre cuatro
	ld de,00000h		;7491
	ex de,hl			;7494
	and a			;7495
	sbc hl,de		;7496
	jr resta_los_dos_749D		;7498
resta_los_dos_749A:
	call cabe_en_un_byte		;749a   ; si no, lo parte entre cuatro
resta_los_dos_749D:
	ld e,l			;749d
	ld l,a			;749e
	ret			;749f
del_objetivo_a_la_prueba:		; Las dos diferencias
	ld hl,(0db8ch)		;74a0   ; 0xDB8C adonde apunta: Y
	ld de,(0db99h)		;74a3   ; 0xDB99 donde ha caido la prueba: Y
	ld a,(0db98h)		;74a7   ; 0xDB98 donde ha caido la prueba: X
	ld b,a			;74aa
	ld a,(0db8bh)		;74ab   ; 0xDB8B adonde apunta: X
	jr resta_los_dos		;74ae   ; lo que hay a lo ancho y a lo alto
de_la_prueba_a_la_bola:		; Las dos diferencias
	ld hl,(0db99h)		;74b0   ; 0xDB99 donde ha caido la prueba: Y
	ld de,(0d625h)		;74b3   ; 0xD625 la bola: Y, en puntos
	ld a,(0d622h)		;74b7   ; 0xD622 la bola: X, en puntos
	ld b,a			;74ba
	ld a,(0c0e4h)		;74bb   ; 0xC0E4 si se ve el green de cerca
	and a			;74be   ; ¿se ve el hoyo entero?
	ld a,(0db98h)		;74bf   ; 0xDB98 donde ha caido la prueba: X
	jr z,resta_los_dos		;74c2   ; lo que hay a lo ancho y a lo alto
	push hl			;74c4
	push af			;74c5
	ld hl,(0d625h)		;74c6   ; 0xD625 la bola: Y, en puntos
	ld a,(0d688h)		;74c9   ; 0xD688 el green en el hoyo: Y
	ld e,a			;74cc
	ld d,000h		;74cd
	and a			;74cf
	sbc hl,de		;74d0
	sla l		;74d2   ; x2
	rl h		;74d4
	sla l		;74d6   ; x4
	rl h		;74d8
	sla l		;74da   ; x8
	rl h		;74dc
	ex de,hl			;74de
	ld a,(0d687h)		;74df   ; 0xD687 el green en el hoyo: X
	ld b,a			;74e2
	ld a,(0d622h)		;74e3   ; 0xD622 la bola: X, en puntos
	sub b			;74e6
	rlca			;74e7   ; x2
	rlca			;74e8   ; x4
	rlca			;74e9   ; x8
	ld b,a			;74ea
	pop af			;74eb
	pop hl			;74ec
	jp resta_los_dos		;74ed   ; lo que hay a lo ancho y a lo alto
cabe_en_un_byte:		; Si no, lo parte entre cuatro
	push af			;74f0
	ld a,001h		;74f1
	ld (0db8fh),a		;74f3   ; 0xDB8F si la distancia va entre cuatro
	pop af			;74f6
	cp 040h		;74f7   ; cabe si es menos de 64
	jr nc,cabe_en_un_byte_750D		;74f9
	push de			;74fb
	push hl			;74fc
	ld de,00040h		;74fd
	sbc hl,de		;7500
	pop hl			;7502
	pop de			;7503
	jr nc,cabe_en_un_byte_750D		;7504
	push af			;7506
	xor a			;7507
	ld (0db8fh),a		;7508   ; 0xDB8F si la distancia va entre cuatro
	pop af			;750b
	ret			;750c
cabe_en_un_byte_750D:
	srl a		;750d   ; entre 2
	srl a		;750f   ; entre 4
	srl h		;7511   ; entre 2
	rr l		;7513
	srl h		;7515   ; entre 4
	rr l		;7517
	ret			;7519
fuerza_para:		; Cuantos puntos de potencia hacen falta para B, a C puntos y tantas centesimas cada uno
	ld d,000h		;751a
	xor a			;751c
	ld (0db97h),a		;751d   ; 0xDB97 las centesimas que lleva
fuerza_para_otro:		; Un punto mas
	add a,c			;7520
	push af			;7521
	ld a,(0db96h)		;7522   ; 0xDB96 y las centesimas
	ld e,a			;7525
	ld a,(0db97h)		;7526   ; 0xDB97 las centesimas que lleva
	add a,e			;7529
	ld e,000h		;752a
	cp 064h		;752c   ; cien centesimas hacen una
	jr c,fuerza_para_otro_7533		;752e
	sub 064h		;7530
	inc e			;7532
fuerza_para_otro_7533:
	ld (0db97h),a		;7533   ; 0xDB97 las centesimas que lleva
	pop af			;7536
	add a,e			;7537
	inc d			;7538
	cp b			;7539   ; ha llegado?
	jr c,fuerza_para_otro		;753a   ; un punto mas
	ld a,d			;753c
	cp 030h		;753d   ; 47 como mucho
	jr c,fuerza_para_otro_7543		;753f
	ld a,02fh		;7541
fuerza_para_otro_7543:
	ld (0db92h),a		;7543   ; 0xDB92 la potencia que prueba
	ret			;7546

; ----------------------------------------------------------------------
; DATOS t_adonde_este: Por hoyo de EAST, dos sitios a los que apunta el
;   ordenador antes que a la bandera: X, Y en dos bytes y a que distancia le
;   vale
;   0x7547..0x75d7  (144 bytes)
DATA_t_adonde_este:
	defb 058h,0a0h,000h,00ah,000h,000h,000h,000h,068h,058h,000h,00ah,000h,000h,000h,000h	; 7547  X.......hX......
	defb 056h,0a4h,000h,008h,000h,000h,000h,000h,054h,040h,000h,006h,054h,0a0h,000h,00ah	; 7557  V.......T@..T...
	defb 064h,04ch,000h,00ah,000h,000h,000h,000h,034h,06ch,000h,00ah,04ch,0a8h,000h,008h	; 7567  dL......4l..L...
	defb 06ch,06ch,000h,008h,04ch,0ceh,000h,008h,064h,0aah,000h,008h,000h,000h,000h,000h	; 7577  ll..L...d.......
	defb 034h,0aah,000h,008h,000h,000h,000h,000h,064h,0a8h,000h,006h,000h,000h,000h,000h	; 7587  4.......d.......
	defb 06ch,054h,000h,00ah,000h,000h,000h,000h,064h,060h,000h,008h,02ch,0c4h,000h,008h	; 7597  lT......d`..,...
	defb 038h,0ach,000h,006h,000h,000h,000h,000h,020h,096h,000h,006h,000h,000h,000h,000h	; 75a7  8....... .......
	defb 028h,018h,000h,00ah,000h,000h,000h,000h,068h,05ah,000h,00ah,04ch,0b8h,000h,00ah	; 75b7  (.......hZ..L...
	defb 040h,0a0h,000h,00ah,000h,000h,000h,000h,05ch,050h,000h,00ah,000h,000h,000h,000h	; 75c7  @.......\P......

; ----------------------------------------------------------------------
; DATOS t_adonde_oeste: Lo mismo, de WEST
;   0x75d7..0x7667  (144 bytes)
DATA_t_adonde_oeste:
	defb 024h,04ch,000h,00ah,020h,0aeh,000h,00ah,02eh,0a6h,000h,006h,000h,000h,000h,000h	; 75d7  $L.. ...........
	defb 02ch,060h,000h,00ah,040h,0c0h,000h,00ah,05ch,034h,000h,00ah,000h,000h,000h,000h	; 75e7  ,`..@...\4......
	defb 058h,03ch,000h,00ah,03ch,0ach,000h,006h,01eh,0bah,000h,006h,000h,000h,000h,000h	; 75f7  X<..<...........
	defb 038h,0a4h,000h,008h,000h,000h,000h,000h,05ch,03ch,000h,00ah,000h,000h,000h,000h	; 7607  8.......\<......
	defb 06ch,09ch,000h,00ah,000h,000h,000h,000h,05ch,03ch,000h,00ah,000h,000h,000h,000h	; 7617  l.......\<......
	defb 082h,074h,000h,00ah,090h,0dch,000h,006h,070h,040h,000h,008h,098h,0a0h,000h,006h	; 7627  .t......p@......
	defb 05ch,080h,000h,006h,000h,000h,000h,000h,064h,080h,000h,006h,000h,000h,000h,000h	; 7637  \.......d.......
	defb 058h,058h,000h,00ah,06ch,0a4h,000h,00ah,030h,048h,000h,00ah,000h,000h,000h,000h	; 7647  XX..l...0H......
	defb 080h,0a8h,000h,00ah,000h,000h,000h,000h,064h,084h,000h,006h,000h,000h,000h,000h	; 7657  ........d.......

; ----------------------------------------------------------------------
; DATOS t_alcances: Por palo, del ultimo al primero: cual es, hasta donde
;   llega y lo que anda por punto de potencia, en puntos y centesimas
;   0x7667..0x76ab  (68 bytes)
DATA_t_alcances:
	defb 010h,02ch,000h,05ch,00fh,03bh,001h,017h,00eh,042h,001h,026h,00dh,04ah,001h,035h	; 7667  .,.\.....B.&.J.5
	defb 00ch,051h,001h,044h,00bh,058h,001h,054h,00ah,060h,001h,063h,009h,067h,002h,00eh	; 7677  .Q.D.X.T.`.c.g..
	defb 008h,06eh,002h,01eh,007h,076h,002h,02dh,006h,07dh,002h,03ch,005h,081h,002h,044h	; 7687  .n...v.-.}.<...D
	defb 004h,084h,002h,04ch,003h,088h,002h,053h,002h,08ch,002h,05bh,001h,08fh,002h,063h	; 7697  ...L...S...[...c
	defb 000h,093h,003h,006h	; 76a7

; ----------------------------------------------------------------------
; DATOS resto_b01_3: Restos de una hoja de dibujos, cuando estaba en otro
;   sitio
;   0x76ab..0x78e2  (567 bytes)
DATA_resto_b01_3:
	defb 0bdh,0bdh,0bdh,0bdh,0bdh,0bah,07fh,07fh,0b8h,0beh,007h,09ch,000h,0beh,007h,09ch	; 76ab  ................
	defb 000h,0beh,007h,09ch,000h,0beh,007h,09ch,000h,0beh,007h,09ch,000h,0beh,007h,09ch	; 76bb  ................
	defb 000h,0beh,007h,09ch,000h,0beh,007h,09ch,000h,0beh,007h,09ch,000h,0beh,007h,09ch	; 76cb  ................
	defb 000h,0beh,007h,09ch,000h,0beh,007h,09ch,0b7h,0beh,016h,07fh,000h,0beh,050h,0ffh	; 76db  ..............P.
	defb 0beh,013h,002h,0beh,00ah,0ffh,0beh,013h,002h,000h,0beh,007h,09ch,06dh,024h,0beh	; 76eb  .............m$.
	defb 006h,09ch,000h,0beh,007h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 76fb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 770b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 771b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 772b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 773b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 774b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 775b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 776b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 777b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 778b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 779b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 77ab  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 77bb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 77cb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 77db  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 77eb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 77fb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 780b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 781b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 782b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 783b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 784b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 785b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 786b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 787b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 788b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 789b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 78ab  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 78bb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 78cb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 78db

; ----------------------------------------------------------------------
; DATOS resto_b01: Restos: lo que habia en la memoria al preparar la ROM. Nada
;   los lee
;   0x78e2..0x7966  (132 bytes)
DATA_resto_b01:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 78e2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 78f2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7902  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7912  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7922  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7932  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7942  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7952  ................
	defb 0ffh,0ffh,0ffh,0ffh	; 7962

; ----------------------------------------------------------------------
; DATOS relleno_b01_3: Sin usar: todo FF
;   0x7966..0x7ae5  (383 bytes)
DATA_relleno_b01_3:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7966  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7976  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7986  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7996  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 79a6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 79b6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 79c6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 79d6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 79e6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 79f6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7a06  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7a16  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7a26  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7a36  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7a46  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7a56  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7a66  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7a76  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7a86  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7a96  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7aa6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7ab6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7ac6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7ad6  ...............

; ----------------------------------------------------------------------
; DATOS relleno_b01_2: Sin usar: todo FF
;   0x7ae5..0x7b00  (27 bytes)
DATA_relleno_b01_2:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7ae5  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7af5  ...........

; ----------------------------------------------------------------------
; DATOS relleno_b01_4: Sin usar: todo FF
;   0x7b00..0x8000  (1280 bytes)
DATA_relleno_b01_4:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7b00  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7b10  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7b20  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7b30  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7b40  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7b50  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7b60  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7b70  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7b80  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7b90  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7ba0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7bb0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7bc0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7bd0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7be0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7bf0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7c00  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7c10  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7c20  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7c30  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7c40  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7c50  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7c60  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7c70  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7c80  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7c90  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7ca0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7cb0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7cc0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7cd0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7ce0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7cf0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7d00  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7d10  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7d20  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7d30  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7d40  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7d50  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7d60  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7d70  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7d80  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7d90  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7da0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7db0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7dc0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7dd0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7de0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7df0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7e00  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7e10  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7e20  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7e30  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7e40  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7e50  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7e60  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7e70  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7e80  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7e90  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7ea0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7eb0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7ec0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7ed0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7ee0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7ef0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7f00  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7f10  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7f20  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7f30  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7f40  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7f50  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7f60  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7f70  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7f80  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7f90  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7fa0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7fb0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7fc0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7fd0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7fe0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7ff0  ................
