; ==========================================================================
; Hole in One Special - HAL Laboratory (1987) - MSX2 - MegaROM de 128 KB (ASCII 16 KB) - banco 01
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
	jp tarjeta		;4000   ; los golpes, hoyo a hoyo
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
	jp nombres		;401b   ; la pantalla de antes de empezar

; ----------------------------------------------------------------------
; ===== LA PRESENTACION DEL DIA =====
; ----------------------------------------------------------------------
presenta_dia:		; La pantalla de los nombres y de los palos
	ld b,000h		;401e
	ld c,017h		;4020   ; R#23
	call 00047h		;4022   ; BIOS WRTVDP - Writes data in the VDP-register | WRTVDP
	xor a			;4025
	ld (0c0ebh),a		;4026   ; 0xC0EB la linea que se ve arriba
	call 08028h		;4029   ; b00 k_apaga: la pantalla
	call pinta_todo_negro		;402c   ; 256 x 256 puntos
	call presenta_pinta		;402f   ; el juego, el nivel y el dia
	jp 08025h		;4032   ; b00 k_enciende: la pantalla
presenta_pinta:		; El juego, el nivel y el dia
	ld de,0c43ah		;4035   ; 0xC43A donde se despliega una pantalla o un dibujo
	ld hl,059cch		;4038   ; la pantalla, comprimida en 0x59CC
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
	call 08028h		;4191   ; b00 k_apaga: la pantalla
	call pinta_todo_negro		;4194   ; 256 x 256 puntos
	call pinta_clasificacion		;4197   ; con el nivel y el juego
	jp 08025h		;419a   ; b00 k_enciende: la pantalla
pinta_clasificacion:		; Con el nivel y el juego
	ld de,0c43ah		;419d   ; 0xC43A donde se despliega una pantalla o un dibujo
	ld hl,05789h		;41a0   ; la pantalla, en 0x5789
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
; CODIGO 0x4214..0x428b  (119 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== LA TARJETA =====
; ----------------------------------------------------------------------
abre_tarjeta:		; Apaga, pinta y enciende
	call 08028h		;4214   ; b00 k_apaga: la pantalla
	call pinta_todo_negro		;4217   ; 256 x 256 puntos
	call pinta_tarjeta		;421a   ; los nombres, el campo y el dia
	jp 08025h		;421d   ; b00 k_enciende: la pantalla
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
pinta_tarjeta:		; Los nombres, el campo y el dia
	call pinta_la_tarjeta_vacia		;4233   ; la pantalla comprimida
	call pinta_juego		;4236   ; STROKE, MATCH o el dia
	call pinta_nivel		;4239   ; AVERAGE, EXPERT o PROFESSIONAL
	call pinta_los_nombres		;423c   ; en la tarjeta
	call pinta_el_par_del_campo		;423f   ; EAST o WEST, PAR 72
	ld a,(0d07bh)		;4242   ; 0xD07B juego: 0 por golpes, 1 por hoyos, 2 a 5 torneo de 1 a 4 dias
	and a			;4245   ; ¿por golpes?
	jr z,pinta_dia_que_hace		;4246   ; cuatro casillas
	dec a			;4248
	jr z,pinta_dia_que_hace		;4249   ; la senal del dia, solo el de hoy
	ld a,(0d326h)		;424b   ; 0xD326 el dia del torneo
	ld hl,0c000h		;424e   ; 0xC000 que dia ensena la tabla
	cp (hl)			;4251   ; es el dia de hoy?
	ret nz			;4252
pinta_dia_que_hace:		; Cuatro casillas
	ld a,(0d67fh)		;4253   ; 0xD67F el dia que hace: 0, 1 o 2
	ld hl,01617h		;4256
	ld c,0e0h		;4259   ; los dibujos del tiempo
	and a			;425b
	jr z,pinta_dia_que_hace_ya		;425c   ; dos arriba y dos abajo
	inc c			;425e
	inc c			;425f
	inc c			;4260
	inc c			;4261
	dec a			;4262
	jr z,pinta_dia_que_hace_ya		;4263   ; dos arriba y dos abajo
	inc c			;4265
	inc c			;4266
	inc c			;4267
	inc c			;4268
pinta_dia_que_hace_ya:		; Dos arriba y dos abajo
	ld a,c			;4269
	call casilla_y_avanza		;426a   ; una casilla, y a la columna siguiente
	inc a			;426d
	call casilla_y_avanza		;426e   ; una casilla, y a la columna siguiente
	dec l			;4271
	dec l			;4272
	inc h			;4273
	inc a			;4274
	call casilla_y_avanza		;4275   ; una casilla, y a la columna siguiente
	inc a			;4278
	jp casilla_y_avanza		;4279   ; una casilla, y a la columna siguiente
pinta_el_par_del_campo:		; EAST o WEST, PAR 72
	ld a,(0d07ch)		;427c   ; 0xD07C campo: 0 EAST, 1 WEST
	ld hl,0428bh		;427f   ; EAST o WEST
	call palabra_de_tabla		;4282   ; DE = la palabra A de la tabla HL
	ld hl,0160ah		;4285
	jp texto		;4288   ; DE

; ----------------------------------------------------------------------
; DATOS x_campos: Los dos campos, y donde estan
;   0x428b..0x42a5  (26 bytes)
DATA_x_campos:
	defb 08fh,042h,09ah,042h,085h,081h,093h,094h,021h,090h,081h,092h,0d7h,0d2h,024h,097h	; 428b  .B.B....!.....$.
	defb 085h,093h,094h,021h,090h,081h,092h,0d7h,0d2h,024h	; 429b  ...!.....$

; ======================================================================
; CODIGO 0x42a5..0x4306  (97 bytes)
; ======================================================================


pinta_los_nombres:		; En la tarjeta
	ld hl,01305h		;42a5
	ld de,0d07dh		;42a8   ; 0xD07D nombre del 1
	call pinta_diez_letras		;42ab   ; hasta un $
	ld a,(0c0dch)		;42ae   ; 0xC0DC jugadores y nivel: el bit 0, dos jugadores; el resto, el nivel
	rrca			;42b1   ; acarreo si juegan dos
	jr c,pinta_el_nombre_2		;42b2   ; si juega alguien
	ld a,(0d07bh)		;42b4   ; 0xD07B juego: 0 por golpes, 1 por hoyos, 2 a 5 torneo de 1 a 4 dias
	and a			;42b7   ; ¿por golpes?
	ret z			;42b8
pinta_el_nombre_2:		; Si juega alguien
	ld hl,01405h		;42b9
	ld de,0d08ch		;42bc   ; 0xD08C nombre del 2
pinta_diez_letras:		; Hasta un $
	ld b,00ah		;42bf
pinta_diez_letras_42C1:
	ld a,(de)			;42c1
	inc de			;42c2
	cp 024h		;42c3   ; un $ acaba el texto
	ret z			;42c5
	call casilla_y_avanza		;42c6   ; una casilla, y a la columna siguiente
	djnz pinta_diez_letras_42C1		;42c9
	ret			;42cb
pinta_la_tarjeta_vacia:		; La pantalla comprimida
	ld de,0c43ah		;42cc   ; 0xC43A donde se despliega una pantalla o un dibujo
	ld hl,05864h		;42cf   ; en 0x5864
	call desempaqueta		;42d2   ; el primer byte dice de cuatro maneras cual
	ld hl,00100h		;42d5
	ld de,0c43ah		;42d8   ; 0xC43A donde se despliega una pantalla o un dibujo
	ld bc,01820h		;42db
vuelca:		; B filas de C casillas, desde DE
	push bc			;42de
	ld b,c			;42df
vuelca_casilla:		; Una casilla
	ld a,(de)			;42e0
	call 08013h		;42e1   ; b00 k_casilla: una casilla de la hoja
	inc de			;42e4
	inc l			;42e5
	djnz vuelca_casilla		;42e6   ; una casilla
	ld l,000h		;42e8
	inc h			;42ea
	pop bc			;42eb
	djnz vuelca		;42ec   ; b filas de C casillas, desde DE
	ret			;42ee
pinta_nivel:		; AVERAGE, EXPERT o PROFESSIONAL
	ld a,(0c0dch)		;42ef   ; 0xC0DC jugadores y nivel: el bit 0, dos jugadores; el resto, el nivel
	rrca			;42f2   ; acarreo si juegan dos
	ld hl,04306h		;42f3   ; el nivel
	call palabra_de_tabla		;42f6   ; DE = la palabra A de la tabla HL
	ld hl,01709h		;42f9
texto:		; DE: hasta un $
	ld a,(de)			;42fc
	inc de			;42fd
	cp 024h		;42fe   ; un $ acaba el texto
	ret z			;4300
	call casilla_y_avanza		;4301   ; una casilla, y a la columna siguiente
	jr texto		;4304   ; DE

; ----------------------------------------------------------------------
; DATOS x_nivel: Los tres, y donde estan
;   0x4306..0x4328  (34 bytes)
DATA_x_nivel:
	defb 00ch,043h,014h,043h,01bh,043h,081h,096h,085h,092h,081h,087h,085h,024h,085h,098h	; 4306  .C.C.C.......$..
	defb 090h,085h,092h,094h,024h,090h,092h,08fh,086h,085h,093h,093h,089h,08fh,08eh,081h	; 4316  ....$...........
	defb 08ch,024h	; 4326

; ======================================================================
; CODIGO 0x4328..0x4348  (32 bytes)
; ======================================================================


pinta_juego:		; STROKE, MATCH o el dia
	ld hl,pinta_juego_ya		;4328
	push hl			;432b
	ld a,(0d07bh)		;432c   ; 0xD07B juego: 0 por golpes, 1 por hoyos, 2 a 5 torneo de 1 a 4 dias
	and a			;432f   ; ¿por golpes?
	jr z,dice_stroke		;4330   ; jugando por golpes
	dec a			;4332
	jr z,$+28		;4333
	ld a,(0c000h)		;4335   ; 0xC000 que dia ensena la tabla
	ld hl,0435ah		;4338   ; 1ST DAY...
	jp palabra_de_tabla		;433b   ; DE = la palabra A de la tabla HL
pinta_juego_ya:		; En la fila 2, columna 23
	ld hl,00217h		;433e
	jp texto		;4341   ; DE
dice_stroke:		; Jugando por golpes
	ld de,04348h		;4344
	ret			;4347

; ----------------------------------------------------------------------
; DATOS x_stroke: STROKE
;   0x4348..0x434f  (7 bytes)
DATA_x_stroke:
	defb 093h,094h,092h,08fh,08bh,085h,024h	; 4348

; ======================================================================
; CODIGO 0x434f..0x4353  (4 bytes)
; ======================================================================


dice_match:		; Jugando por hoyos
	ld de,04353h		;434f
	ret			;4352

; ----------------------------------------------------------------------
; DATOS x_match: MATCH
;   0x4353..0x435a  (7 bytes)
DATA_x_match:
	defb 021h,08dh,081h,094h,083h,088h,024h	; 4353

; ----------------------------------------------------------------------
; DATOS x_dias: 1ST DAY, 2ND DAY, 3RD DAY y 4TH DAY, y donde estan
;   0x435a..0x437e  (36 bytes)
DATA_x_dias:
	defb 062h,043h,069h,043h,070h,043h,077h,043h,0d1h,014h,015h,084h,081h,099h,024h,0d2h	; 435a  bCiCpCwC......$.
	defb 016h,017h,084h,081h,099h,024h,0d3h,018h,019h,084h,081h,099h,024h,0d4h,01ah,01bh	; 436a  .....$......$...
	defb 084h,081h,099h,024h	; 437a

; ======================================================================
; CODIGO 0x437e..0x4666  (744 bytes)
; ======================================================================


casilla_y_avanza:		; Una casilla, y a la columna siguiente
	call 08013h		;437e   ; b00 k_casilla: una casilla de la hoja
	inc l			;4381
	ret			;4382

; ----------------------------------------------------------------------
; ===== LAS PANTALLAS, COMPRIMIDAS =====
; ----------------------------------------------------------------------
desempaqueta:		; El primer byte dice de cuatro maneras cual
	ld a,(hl)			;4383   ; 0: el byte con ciertos bits lleva la cuenta
	inc hl			;4384
	and a			;4385
	jr nz,desempaqueta_1		;4386   ; lo mismo, acabando de otra forma
	push de			;4388
	exx			;4389   ; cambia de registros
	pop de			;438a
	exx			;438b   ; cambia de registros
	ld c,(hl)			;438c
	inc hl			;438d
	ld b,(hl)			;438e
	inc hl			;438f
desempaqueta_0:		; Un byte con su cuenta dentro
	push bc			;4390
	ld a,(hl)			;4391
	and c			;4392
	cp b			;4393   ; lleva la cuenta dentro?
	jr nz,desempaqueta_0_uno_43AE		;4394
	ld a,c			;4396
	cpl			;4397
	and (hl)			;4398
	inc hl			;4399
	bit 0,c		;439a
	jr z,desempaqueta_0_439F		;439c
	rra			;439e
desempaqueta_0_439F:
	cp 002h		;439f   ; de verdad, o es la orden de una letra?
	jr c,desempaqueta_dibujo		;43a1   ; una letra entera, ocho bytes, por si hiciera falta girarla
	inc a			;43a3
	ld b,a			;43a4
desempaqueta_0_uno:		; Tal cual
	ld a,(hl)			;43a5
desempaqueta_0_uno_43A6:
	ld (de),a			;43a6
	inc de			;43a7
	djnz desempaqueta_0_uno_43A6		;43a8
desempaqueta_0_uno_43AA:
	inc hl			;43aa
	pop bc			;43ab
	jr desempaqueta_0		;43ac   ; un byte con su cuenta dentro
desempaqueta_0_uno_43AE:
	ld b,001h		;43ae
	jr desempaqueta_0_uno		;43b0   ; tal cual
desempaqueta_dibujo:		; Una letra entera, ocho bytes, por si hiciera falta girarla
	and a			;43b2
	jr nz,desempaqueta_dibujo_43BB		;43b3
	ld b,(hl)			;43b5
	inc b			;43b6
	jr nz,desempaqueta_dibujo_43BB		;43b7
	pop bc			;43b9   ; dos ceros: se acabo
	ret			;43ba
desempaqueta_dibujo_43BB:
	push hl			;43bb
	ld b,a			;43bc
	ld a,(hl)			;43bd
	exx			;43be   ; cambia de registros
	ld l,a			;43bf
	ld h,000h		;43c0
	add hl,hl			;43c2   ; x2
	add hl,hl			;43c3   ; x4
	add hl,hl			;43c4   ; x8
	add hl,de			;43c5
	push hl			;43c6
	exx			;43c7   ; cambia de registros
	pop hl			;43c8
	ld a,b			;43c9
	and a			;43ca
	jr nz,desempaqueta_girado		;43cb   ; las ocho filas, giradas
	ld bc,00008h		;43cd   ; ocho bytes
	ldir		;43d0   ; copiado
desempaqueta_dibujo_43D2:
	pop hl			;43d2
	jr desempaqueta_0_uno_43AA		;43d3
desempaqueta_girado:		; Las ocho filas, giradas
	ld c,008h		;43d5
desempaqueta_girado_43D7:
	push de			;43d7
	ld a,(hl)			;43d8
	ld b,008h		;43d9   ; ocho bits
desempaqueta_girado_43DB:
	rra			;43db
	rl d		;43dc
	djnz desempaqueta_girado_43DB		;43de
	ld a,d			;43e0
	pop de			;43e1
	ld (de),a			;43e2
	inc de			;43e3
	inc hl			;43e4
	dec c			;43e5
	jr nz,desempaqueta_girado_43D7		;43e6
	jr desempaqueta_dibujo_43D2		;43e8
desempaqueta_1:		; Lo mismo, acabando de otra forma
	dec a			;43ea
	jr nz,desempaqueta_2		;43eb   ; una marca, la cuenta y el byte
	ld c,(hl)			;43ed
	inc hl			;43ee
	ld b,(hl)			;43ef
	inc hl			;43f0
desempaqueta_1_43F1:
	push bc			;43f1
	ld a,(hl)			;43f2
	and c			;43f3
	cp b			;43f4
	jr nz,desempaqueta_1_4413		;43f5
	inc hl			;43f7
	cp (hl)			;43f8
	jr nz,desempaqueta_1_43FD		;43f9
	pop bc			;43fb
	ret			;43fc
desempaqueta_1_43FD:
	ld a,c			;43fd
	cpl			;43fe
	dec hl			;43ff
	and (hl)			;4400
	inc hl			;4401
	bit 0,c		;4402
	jr z,desempaqueta_1_4407		;4404
	rra			;4406
desempaqueta_1_4407:
	add a,003h		;4407   ; tres como poco
	ld b,a			;4409
desempaqueta_1_440A:
	ld a,(hl)			;440a
desempaqueta_1_440B:
	ld (de),a			;440b
	inc de			;440c
	djnz desempaqueta_1_440B		;440d
	inc hl			;440f
	pop bc			;4410
	jr desempaqueta_1_43F1		;4411
desempaqueta_1_4413:
	ld b,001h		;4413
	jr desempaqueta_1_440A		;4415
desempaqueta_2:		; Una marca, la cuenta y el byte
	dec a			;4417
	jr nz,desempaqueta_3		;4418   ; una marca, la cuenta y dos bytes que se alternan
	ld c,(hl)			;441a
	inc hl			;441b
desempaqueta_2_441C:
	ld a,(hl)			;441c
	cp c			;441d   ; es la marca?
	jr nz,desempaqueta_2_442E		;441e
	inc hl			;4420
	cp (hl)			;4421
	ret z			;4422
	ld b,(hl)			;4423
	inc b			;4424
	inc hl			;4425
	ld a,(hl)			;4426
desempaqueta_2_4427:
	ld (de),a			;4427
	inc de			;4428
	djnz desempaqueta_2_4427		;4429
	inc hl			;442b
	jr desempaqueta_2_441C		;442c
desempaqueta_2_442E:
	ld b,001h		;442e
	jr desempaqueta_2_4427		;4430
desempaqueta_3:		; Una marca, la cuenta y dos bytes que se alternan
	ld c,(hl)			;4432
	inc hl			;4433
desempaqueta_3_4434:
	ld a,(hl)			;4434
	cp c			;4435   ; es la marca?
	jr nz,desempaqueta_3_444F		;4436
	inc hl			;4438
	cp (hl)			;4439
	ret z			;443a
	push bc			;443b
	ld b,(hl)			;443c
	inc b			;443d
	inc hl			;443e
desempaqueta_3_443F:
	ld c,(hl)			;443f
	inc hl			;4440
	ld a,(hl)			;4441
desempaqueta_3_4442:
	push af			;4442
	ld a,c			;4443
	ld (de),a			;4444
	inc de			;4445
	pop af			;4446
	ld (de),a			;4447
	inc de			;4448
	djnz desempaqueta_3_4442		;4449
	pop bc			;444b
	inc hl			;444c
	jr desempaqueta_3_4434		;444d
desempaqueta_3_444F:
	push bc			;444f
	ld b,001h		;4450
	jr desempaqueta_3_443F		;4452

; ----------------------------------------------------------------------
; ===== LOS NUMEROS DE LA TARJETA =====
; ----------------------------------------------------------------------
tarjeta:		; Los golpes, hoyo a hoyo
	ld a,(0d327h)		;4454   ; 0xD327 en el desempate
	and a			;4457   ; ¿no hay desempate?
	ret nz			;4458   ; no en el desempate
	ld a,(0c000h)		;4459   ; 0xC000 que dia ensena la tabla
	cp 002h		;445c   ; del segundo dia en adelante, siempre
	jr nc,tarjeta_4465		;445e
	ld a,(0d67dh)		;4460   ; 0xD67D si el 2 lo lleva ya el ordenador
	and a			;4463
	ret nz			;4464
tarjeta_4465:
	call abre_tarjeta		;4465   ; apaga, pinta y enciende
	xor a			;4468   ; los dos marcadores, a cero
	ld l,a			;4469
	ld h,l			;446a
	ld (0d0adh),a		;446b   ; 0xD0AD de quien es la ventaja
	ld (0d0b4h),a		;446e   ; 0xD0B4 hoyos ganados
	ld (0d0afh),a		;4471   ; 0xD0AF hoyos de ventaja
	ld (0d0a3h),hl		;4474   ; 0xD0A3 suma de los primeros nueve
	ld (0d0a5h),hl		;4477   ; 0xD0A5 suma de los segundos nueve
	ld a,(0d07bh)		;447a   ; 0xD07B juego: 0 por golpes, 1 por hoyos, 2 a 5 torneo de 1 a 4 dias
	dec a			;447d
	jr z,tarjeta_por_hoyos		;447e   ; por hoyos se cuenta de otra forma
	call pinta_pares		;4480   ; los 18
	ld a,(0c000h)		;4483   ; 0xC000 que dia ensena la tabla
	ld hl,0d326h		;4486   ; 0xD326 el dia del torneo
	cp (hl)			;4489   ; un dia que ya ha pasado: los 18
	jr z,tarjeta_golpes		;448a   ; jugando por golpes
	ld a,(0c0edh)		;448c   ; 0xC0ED el hoyo, de 0 a 17
	push af			;448f
	ld a,012h		;4490   ; ya van los 18
	ld (0c0edh),a		;4492   ; 0xC0ED el hoyo, de 0 a 17
	call tarjeta_golpes		;4495   ; jugando por golpes
	pop af			;4498
	ld (0c0edh),a		;4499   ; 0xC0ED el hoyo, de 0 a 17
	ret			;449c
tarjeta_golpes:		; Jugando por golpes
	call pinta_handicaps		;449d   ; los de los dos
	ld a,(0c0edh)		;44a0   ; 0xC0ED el hoyo, de 0 a 17
	and a			;44a3
	ret z			;44a4
	push af			;44a5
	ld hl,0c0edh		;44a6   ; 0xC0ED el hoyo, de 0 a 17
tarjeta_golpes_hoyo:		; Hacia atras, desde el ultimo jugado
	dec a			;44a9
	ld (hl),a			;44aa
	push af			;44ab
	push hl			;44ac
	call pinta_hoyo_jugado		;44ad   ; lo que ha hecho cada uno
	pop hl			;44b0
	pop af			;44b1
	jr nz,tarjeta_golpes_hoyo		;44b2   ; hacia atras, desde el ultimo jugado
	pop af			;44b4
	ld (hl),a			;44b5
	cp 012h		;44b6   ; ya estan los 18?
	jp z,pinta_total		;44b8   ; los 18: el total
	ret			;44bb
tarjeta_por_hoyos:		; Match play
	call ventaja_de_salida		;44bc   ; en match play el handicap son hoyos
	ld hl,0c000h		;44bf   ; 0xC000 que dia ensena la tabla
	ld (hl),000h		;44c2
	call pinta_pares		;44c4   ; los 18
	ld a,(0c0edh)		;44c7   ; 0xC0ED el hoyo, de 0 a 17
	and a			;44ca
	ret z			;44cb
	push af			;44cc
	dec a			;44cd
	ld b,a			;44ce
	inc b			;44cf
	ld c,000h		;44d0
tarjeta_por_hoyos_uno:		; Uno mas, hasta que alguien gane
	ld a,c			;44d2
	ld (0c0edh),a		;44d3   ; 0xC0ED el hoyo, de 0 a 17
	push bc			;44d6
	call pinta_hoyo_jugado		;44d7   ; lo que ha hecho cada uno
	pop bc			;44da
	call ya_no_se_puede		;44db   ; hoyos que quedan menos ventaja
	jp p,tarjeta_ganado		;44de   ; ha dejado de haber hoyos bastantes?
	inc c			;44e1
	djnz tarjeta_por_hoyos_uno		;44e2   ; uno mas, hasta que alguien gane
	pop af			;44e4
	ld (0c0edh),a		;44e5   ; 0xC0ED el hoyo, de 0 a 17
	cp 012h		;44e8   ; ¿ya van los 18?
	jp z,pinta_total		;44ea   ; la suma menos el handicap
	ret			;44ed
tarjeta_ganado:		; Ya no se puede empatar
	pop af			;44ee
	jp pinta_resultado_hoyos		;44ef   ; 3 AND 2
ya_no_se_puede:		; Hoyos que quedan menos ventaja
	ld a,0eeh		;44f2   ; menos 18
	ld hl,0c0edh		;44f4   ; 0xC0ED el hoyo, de 0 a 17
	add a,(hl)			;44f7
	push af			;44f8
	ld hl,0d0b4h		;44f9   ; 0xD0B4 hoyos ganados
	add a,(hl)			;44fc
	ex af,af'			;44fd   ; aparta A
	pop af			;44fe
	neg		;44ff   ; en positivo
	ld (0d0aeh),a		;4501   ; 0xD0AE lo que ha sacado en el hoyo
	ex af,af'			;4504   ; aparta A
	ret			;4505
pinta_hoyo_jugado:		; Lo que ha hecho cada uno
	ld a,(0c0edh)		;4506   ; 0xC0ED el hoyo, de 0 a 17
	ld hl,04666h		;4509
	call palabra_de_tabla		;450c   ; DE = la palabra A de la tabla HL
	ex de,hl			;450f
	ld a,(0d07bh)		;4510   ; 0xD07B juego: 0 por golpes, 1 por hoyos, 2 a 5 torneo de 1 a 4 dias
	dec a			;4513
	jr z,pinta_hoyo_ganado		;4514   ; por golpes
	push hl			;4516
	call golpes_del_1		;4517   ; en ese hoyo y ese dia
	call suma_del_1		;451a   ; al OUT o al IN
	call pinta_con_senal		;451d   ; por debajo del par lleva una flecha y por encima, otra
	pop hl			;4520   ; el del 2, cuatro columnas mas alla
	inc hl			;4521
	inc hl			;4522
	inc hl			;4523
	inc hl			;4524
	ld a,(0c0dch)		;4525   ; 0xC0DC jugadores y nivel: el bit 0, dos jugadores; el resto, el nivel
	rrca			;4528   ; acarreo si juegan dos
	call golpes_del_2		;4529   ; en ese hoyo y ese dia
	call suma_del_2		;452c   ; al OUT o al IN
	jr c,pinta_hoyo_2		;452f   ; y lo del 2
	ld a,(0d07bh)		;4531   ; 0xD07B juego: 0 por golpes, 1 por hoyos, 2 a 5 torneo de 1 a 4 dias
	cp 002h		;4534   ; ¿un torneo?
	jr c,pinta_sumas		;4536   ; OUT o IN
	ld a,(0d0aeh)		;4538   ; 0xD0AE lo que ha sacado en el hoyo
pinta_hoyo_2:		; Y lo del 2
	call pinta_con_senal		;453b   ; por debajo del par lleva una flecha y por encima, otra
pinta_sumas:		; OUT o IN
	ld hl,01009h		;453e
	ld de,0d0a3h		;4541   ; 0xD0A3 suma de los primeros nueve
	ld a,(0c0edh)		;4544   ; 0xC0ED el hoyo, de 0 a 17
	cp 009h		;4547   ; los nueve segundos
	jr c,pinta_sumas_454F		;4549
	ld hl,01017h		;454b
	inc de			;454e
pinta_sumas_454F:
	ld a,(de)			;454f
	push de			;4550
	push hl			;4551
	call dos_cifras		;4552   ; hasta 99, sin el cero de delante
	pop hl			;4555
	inc hl			;4556
	inc hl			;4557
	inc hl			;4558
	inc hl			;4559
	pop de			;455a
	inc de			;455b
	inc de			;455c
	ld a,(0c0dch)		;455d   ; 0xC0DC jugadores y nivel: el bit 0, dos jugadores; el resto, el nivel
	rrca			;4560   ; acarreo si juegan dos
	ld a,(de)			;4561
	jp c,dos_cifras		;4562   ; hasta 99, sin el cero de delante
	ld a,(0d07bh)		;4565   ; 0xD07B juego: 0 por golpes, 1 por hoyos, 2 a 5 torneo de 1 a 4 dias
	cp 002h		;4568   ; ¿un torneo?
	ld a,(de)			;456a
	jp nc,dos_cifras		;456b   ; hasta 99, sin el cero de delante
	ret			;456e
pinta_con_senal:		; Por debajo del par lleva una flecha y por encima, otra
	ld b,a			;456f
	push bc			;4570
	call par_del_hoyo		;4571   ; el del dia que se ensena
	pop bc			;4574
	sub b			;4575   ; lo que ha hecho menos el par
	ld a,0bfh		;4576   ; la senal de menos
	jp m,pinta_con_senal_4581		;4578
	ld a,020h		;457b   ; igual: un blanco
	jr z,pinta_con_senal_4581		;457d
	ld a,0beh		;457f   ; casilla 0xBE
pinta_con_senal_4581:
	call casilla_y_avanza		;4581   ; una casilla, y a la columna siguiente
	ld a,b			;4584
	jp dos_cifras		;4585   ; hasta 99, sin el cero de delante
pinta_hoyo_ganado:		; Como va la ventaja
	push hl			;4588
	call quien_gana_el_hoyo		;4589   ; 0 el 1, FF empate, 1 el 2
	ld (0d0aeh),a		;458c   ; 0xD0AE lo que ha sacado en el hoyo
	call cuenta_ventaja		;458f   ; un hoyo mas o uno menos
	and a			;4592
	jp m,pinta_hoyo_ganado_45A1		;4593
	jr z,pinta_hoyo_ganado_459C		;4596
	inc hl			;4598
	inc hl			;4599
	inc hl			;459a
	inc hl			;459b
pinta_hoyo_ganado_459C:
	ld a,0beh		;459c
	call 08013h		;459e   ; b00 k_casilla: una casilla de la hoja
pinta_hoyo_ganado_45A1:
	pop hl			;45a1
	inc hl			;45a2
	ld e,l			;45a3
	ld d,h			;45a4
	inc de			;45a5
	inc de			;45a6
	inc de			;45a7
	inc de			;45a8
	ld a,(0d0adh)		;45a9   ; 0xD0AD de quien es la ventaja
	and a			;45ac
	push af			;45ad
	jr z,pinta_hoyo_ganado_45B1		;45ae
	ex de,hl			;45b0
pinta_hoyo_ganado_45B1:
	push de			;45b1
	ld a,(0d0b4h)		;45b2   ; 0xD0B4 hoyos ganados
	call dos_cifras		;45b5   ; hasta 99, sin el cero de delante
	pop hl			;45b8
	xor a			;45b9
	call dos_cifras		;45ba   ; hasta 99, sin el cero de delante
	ld hl,01009h		;45bd
	ld de,0100dh		;45c0
	ld a,(0c0edh)		;45c3   ; 0xC0ED el hoyo, de 0 a 17
	cp 009h		;45c6
	jr c,pinta_hoyo_ganado_45D0		;45c8
	ld hl,01017h		;45ca
	ld de,0101bh		;45cd
pinta_hoyo_ganado_45D0:
	pop af			;45d0
	jr z,pinta_hoyo_ganado_45D4		;45d1
	ex de,hl			;45d3
pinta_hoyo_ganado_45D4:
	push de			;45d4
	ld a,(0d0b4h)		;45d5   ; 0xD0B4 hoyos ganados
	call dos_cifras		;45d8   ; hasta 99, sin el cero de delante
	pop hl			;45db
	xor a			;45dc
	jp dos_cifras		;45dd   ; hasta 99, sin el cero de delante
quien_gana_el_hoyo:		; 0 el 1, FF empate, 1 el 2
	call golpes_del_2		;45e0   ; en ese hoyo y ese dia
	ld b,a			;45e3
	push bc			;45e4
	call golpes_del_1		;45e5   ; en ese hoyo y ese dia
	pop bc			;45e8
	cp b			;45e9
	ld a,0ffh		;45ea   ; empate
	ret z			;45ec
	inc a			;45ed
	ret c			;45ee
	inc a			;45ef
	ret			;45f0
suma_del_2:		; Al OUT o al IN
	push af			;45f1
	push hl			;45f2
	ld hl,0d0a5h		;45f3   ; 0xD0A5 suma de los segundos nueve
	jr suma_del_1_45FD		;45f6
suma_del_1:		; Al OUT o al IN
	push af			;45f8
	push hl			;45f9
	ld hl,0d0a3h		;45fa   ; 0xD0A3 suma de los primeros nueve
suma_del_1_45FD:
	ld a,(0c0edh)		;45fd   ; 0xC0ED el hoyo, de 0 a 17
	cp 009h		;4600   ; OUT o IN?
	jr c,suma_del_1_4605		;4602
	inc hl			;4604
suma_del_1_4605:
	ld a,(0d0aeh)		;4605   ; 0xD0AE lo que ha sacado en el hoyo
	add a,(hl)			;4608
	ld (hl),a			;4609
	pop hl			;460a
	pop af			;460b
	ret			;460c
par_del_hoyo:		; El del dia que se ensena
	push af			;460d
	push bc			;460e
	push hl			;460f
	ld hl,0c091h		;4610   ; 0xC091 el par de los 18 hoyos, cuatro veces
	jr golpes_del_dia		;4613   ; 18 por dia
golpes_del_1:		; En ese hoyo y ese dia
	push af			;4615
	push bc			;4616
	push hl			;4617
	ld hl,0c001h		;4618   ; 0xC001 golpes del 1: cuatro dias de 18 hoyos
golpes_del_dia:		; 18 por dia
	ld de,00012h		;461b   ; 18 hoyos por dia
	ld a,(0c000h)		;461e   ; 0xC000 que dia ensena la tabla
	ld b,a			;4621
	and a			;4622   ; ¿el primer dia?
	jr z,golpes_del_dia_4628		;4623
golpes_del_dia_4625:
	add hl,de			;4625
	djnz golpes_del_dia_4625		;4626
golpes_del_dia_4628:
	ld a,(0c0edh)		;4628   ; 0xC0ED el hoyo, de 0 a 17
	ld e,a			;462b
	ld d,000h		;462c
	add hl,de			;462e
	ex de,hl			;462f
	pop hl			;4630
	pop bc			;4631
	pop af			;4632
	ld a,(de)			;4633
	ld (0d0aeh),a		;4634   ; 0xD0AE lo que ha sacado en el hoyo
	ret			;4637
golpes_del_2:		; En ese hoyo y ese dia
	push af			;4638
	push bc			;4639
	push hl			;463a
	ld hl,0c049h		;463b   ; 0xC049 golpes del 2: cuatro dias de 18 hoyos
	jr golpes_del_dia		;463e   ; 18 por dia
cuenta_ventaja:		; Un hoyo mas o uno menos
	push af			;4640
	push bc			;4641
	push hl			;4642
	ld c,001h		;4643
	ld a,(0d0aeh)		;4645   ; 0xD0AE lo que ha sacado en el hoyo
	and a			;4648
	jp m,cuenta_ventaja_4662		;4649
	dec a			;464c
	jr nz,cuenta_ventaja_4650		;464d
	inc a			;464f
cuenta_ventaja_4650:
	ld hl,0d0afh		;4650   ; 0xD0AF hoyos de ventaja
	add a,(hl)			;4653
	ld (hl),a			;4654
	jp p,cuenta_ventaja_465B		;4655
	neg		;4658   ; en positivo
	dec c			;465a
cuenta_ventaja_465B:
	ld (0d0b4h),a		;465b   ; 0xD0B4 hoyos ganados
	ld a,c			;465e
	ld (0d0adh),a		;465f   ; 0xD0AD de quien es la ventaja
cuenta_ventaja_4662:
	pop hl			;4662
	pop bc			;4663
	pop af			;4664
	ret			;4665

; ----------------------------------------------------------------------
; DATOS t_sitios_golpes: Fila y columna de cada hoyo
;   0x4666..0x468a  (36 bytes)
DATA_t_sitios_golpes:
	defb 008h,006h,008h,007h,008h,008h,008h,009h,008h,00ah,008h,00bh,008h,00ch,008h,00dh	; 4666  ................
	defb 008h,00eh,016h,006h,016h,007h,016h,008h,016h,009h,016h,00ah,016h,00bh,016h,00ch	; 4676  ................
	defb 016h,00dh,016h,00eh	; 4686

; ======================================================================
; CODIGO 0x468a..0x46d5  (75 bytes)
; ======================================================================


pinta_pares:		; Los 18
	ld b,012h		;468a   ; 18
	ld a,(0c0edh)		;468c   ; 0xC0ED el hoyo, de 0 a 17
	push af			;468f
	call pinta_pares_uno		;4690   ; el numero del hoyo y su par
	pop af			;4693
	ld (0c0edh),a		;4694   ; 0xC0ED el hoyo, de 0 a 17
	ret			;4697
pinta_pares_uno:		; El numero del hoyo y su par
	push bc			;4698
	ld a,b			;4699
	dec a			;469a
	ld (0c0edh),a		;469b   ; 0xC0ED el hoyo, de 0 a 17
	push af			;469e
	call par_para_pintar		;469f   ; y lo apunta
	pop af			;46a2
	push af			;46a3
	ld hl,046d5h		;46a4
	call palabra_de_tabla		;46a7   ; DE = la palabra A de la tabla HL
	ex de,hl			;46aa
	pop af			;46ab
	inc a			;46ac
	call dos_cifras		;46ad   ; hasta 99, sin el cero de delante
	call pinta_raya		;46b0   ; la raya entre columnas
	ld a,(0d0b0h)		;46b3
	or 030h		;46b6   ; la cifra
	call casilla_y_avanza		;46b8   ; una casilla, y a la columna siguiente
	call pinta_hueco		;46bb   ; dos blancos
	call pinta_hueco		;46be   ; dos blancos
	pop bc			;46c1
	djnz pinta_pares_uno		;46c2   ; el numero del hoyo y su par
	ret			;46c4
pinta_hueco:		; Dos blancos
	call pinta_raya		;46c5   ; la raya entre columnas
	ld a,020h		;46c8   ; casilla 0x20
	call casilla_y_avanza		;46ca   ; una casilla, y a la columna siguiente
	inc hl			;46cd
	inc hl			;46ce
	ret			;46cf
pinta_raya:		; La raya entre columnas
	ld a,060h		;46d0   ; la raya
	jp casilla_y_avanza		;46d2   ; una casilla, y a la columna siguiente

; ----------------------------------------------------------------------
; DATOS t_sitios_pares: Fila y columna del par de cada hoyo
;   0x46d5..0x46f9  (36 bytes)
DATA_t_sitios_pares:
	defb 003h,006h,003h,007h,003h,008h,003h,009h,003h,00ah,003h,00bh,003h,00ch,003h,00dh	; 46d5  ................
	defb 003h,00eh,011h,006h,011h,007h,011h,008h,011h,009h,011h,00ah,011h,00bh,011h,00ch	; 46e5  ................
	defb 011h,00dh,011h,00eh	; 46f5

; ======================================================================
; CODIGO 0x46f9..0x479d  (164 bytes)
; ======================================================================


par_para_pintar:		; Y lo apunta
	call par_del_hoyo		;46f9   ; el del dia que se ensena
	ld (0d0b0h),a		;46fc
	ret			;46ff
dos_cifras:		; Hasta 99, sin el cero de delante
	cp 064h		;4700   ; 99 como mucho
	jr c,dos_cifras_4706		;4702
	ld a,063h		;4704
dos_cifras_4706:
	ld d,000h		;4706
	ld e,00ah		;4708   ; las decenas
	call una_cifra		;470a   ; restando
	inc d			;470d
	ld e,001h		;470e   ; las unidades
una_cifra:		; Restando
	ld b,02fh		;4710
una_cifra_4712:
	inc b			;4712
	sub e			;4713   ; cuantas veces cabe
	jr nc,una_cifra_4712		;4714
	add a,e			;4716
	push af			;4717
	ld a,b			;4718
	cp 030h		;4719   ; un cero?
	jr nz,una_cifra_4724		;471b
	inc d			;471d
	dec d			;471e
	jr nz,una_cifra_4724		;471f
	ld a,020h		;4721   ; casilla 0x20
	dec d			;4723
una_cifra_4724:
	inc d			;4724
	call casilla_y_avanza		;4725   ; una casilla, y a la columna siguiente
	pop af			;4728
	ret			;4729
palabra_de_tabla:		; DE = la palabra A de la tabla HL
	add a,a			;472a   ; x2
	ld e,a			;472b
	ld d,000h		;472c
	add hl,de			;472e
	ld e,(hl)			;472f
	inc hl			;4730
	ld d,(hl)			;4731
	ret			;4732
ventaja_de_salida:		; En match play el handicap son hoyos
	call pinta_handicaps		;4733   ; los de los dos
	ld b,001h		;4736
	ld a,(0d0abh)		;4738   ; 0xD0AB handicap del 1
	ld c,a			;473b
	ld a,(0d0ach)		;473c   ; 0xD0AC handicap del 2
	sub c			;473f
	jp m,ventaja_de_salida_4744		;4740
	dec b			;4743
ventaja_de_salida_4744:
	ld (0d0afh),a		;4744   ; 0xD0AF hoyos de ventaja
	ld a,b			;4747
	ld (0d0adh),a		;4748   ; 0xD0AD de quien es la ventaja
	ret			;474b
pinta_handicaps:		; Los de los dos
	ld a,(0d0abh)		;474c   ; 0xD0AB handicap del 1
	ld hl,01217h		;474f
	call dos_cifras		;4752   ; hasta 99, sin el cero de delante
	ld a,(0d07bh)		;4755   ; 0xD07B juego: 0 por golpes, 1 por hoyos, 2 a 5 torneo de 1 a 4 dias
	and a			;4758   ; ¿por golpes?
	jr nz,pinta_handicaps_4760		;4759
	ld a,(0c0dch)		;475b   ; 0xC0DC jugadores y nivel: el bit 0, dos jugadores; el resto, el nivel
	rrca			;475e   ; acarreo si juegan dos
	ret nc			;475f
pinta_handicaps_4760:
	ld a,(0d0ach)		;4760   ; 0xD0AC handicap del 2
	ld hl,0121bh		;4763
	jp dos_cifras		;4766   ; hasta 99, sin el cero de delante
pinta_resultado_hoyos:		; 3 AND 2: tres de ventaja y dos por jugar
	ld a,(0d0adh)		;4769   ; 0xD0AD de quien es la ventaja
	ld hl,01417h		;476c
	and a			;476f
	push af			;4770
	ld a,(0d0b4h)		;4771   ; 0xD0B4 hoyos ganados
	jr z,pinta_resultado_hoyos_4779		;4774
	ld hl,0141bh		;4776
pinta_resultado_hoyos_4779:
	push hl			;4779
	call dos_cifras		;477a   ; hasta 99, sin el cero de delante
	ld hl,01412h		;477d
	ld de,0479dh		;4780   ; AND
	call texto_corto		;4783   ; hasta un $
	ld a,(0d0aeh)		;4786   ; 0xD0AE lo que ha sacado en el hoyo
	dec a			;4789
	pop hl			;478a
	call dos_cifras		;478b   ; hasta 99, sin el cero de delante
	pop af			;478e
	ld hl,01317h		;478f
	jr z,pinta_resultado_hoyos_4797		;4792
	ld hl,0131bh		;4794
pinta_resultado_hoyos_4797:
	ld a,(0d0b4h)		;4797   ; 0xD0B4 hoyos ganados
	jp dos_cifras		;479a   ; hasta 99, sin el cero de delante

; ----------------------------------------------------------------------
; DATOS x_and: AND
;   0x479d..0x47a1  (4 bytes)
DATA_x_and:
	defb 0c8h,0c9h,0cah,024h	; 479d

; ======================================================================
; CODIGO 0x47a1..0x4c65  (1220 bytes)
; ======================================================================


texto_corto:		; Hasta un $
	ld a,(de)			;47a1
	cp 024h		;47a2   ; un $ acaba el texto
	ret z			;47a4
	inc de			;47a5
	call casilla_y_avanza		;47a6   ; una casilla, y a la columna siguiente
	jr texto_corto		;47a9   ; hasta un $
pinta_total:		; La suma menos el handicap
	ld de,00000h		;47ab
	ld hl,00000h		;47ae
	ld a,(0d0a3h)		;47b1   ; 0xD0A3 suma de los primeros nueve
	ld e,a			;47b4
	ld a,(0d0a4h)		;47b5
	ld l,a			;47b8
	add hl,de			;47b9   ; los dos nueves
	ld a,(0d0abh)		;47ba   ; 0xD0AB handicap del 1
	neg		;47bd   ; en positivo
	call con_signo		;47bf   ; DE = A
	add hl,de			;47c2
	ld (0d0a7h),hl		;47c3
	ld a,003h		;47c6   ; tres cifras
	ld de,01316h		;47c8
	call pinta_numero		;47cb   ; a cifras, HL
	ld a,(0c0dch)		;47ce   ; 0xC0DC jugadores y nivel: el bit 0, dos jugadores; el resto, el nivel
	rrca			;47d1   ; acarreo si juegan dos
	jr c,pinta_total_2		;47d2   ; el del 2
	ld a,(0d07bh)		;47d4   ; 0xD07B juego: 0 por golpes, 1 por hoyos, 2 a 5 torneo de 1 a 4 dias
	cp 002h		;47d7   ; ¿un torneo?
	ret c			;47d9
pinta_total_2:		; El del 2
	ld de,00000h		;47da
	ld hl,00000h		;47dd
	ld a,(0d0a5h)		;47e0   ; 0xD0A5 suma de los segundos nueve
	ld e,a			;47e3
	ld a,(0d0a6h)		;47e4
	ld l,a			;47e7
	add hl,de			;47e8
	ld a,(0d0ach)		;47e9   ; 0xD0AC handicap del 2
	neg		;47ec   ; en positivo
	call con_signo		;47ee   ; DE = A
	add hl,de			;47f1
	ld (0d0a9h),hl		;47f2
	ld a,003h		;47f5
	ld de,0131ah		;47f7
pinta_numero:		; A cifras, HL
	push de			;47fa
	exx			;47fb   ; cambia de registros
	pop hl			;47fc
	exx			;47fd   ; cambia de registros
	ld c,000h		;47fe
	dec a			;4800
	jr z,pinta_numero_4824		;4801
	dec a			;4803
	jr z,pinta_numero_481E		;4804
	dec a			;4806
	jr z,pinta_numero_4818		;4807
	dec a			;4809
	jr z,pinta_numero_4812		;480a
	ld de,02710h		;480c
	call cifra_larga		;480f   ; restando, con 16 bits
pinta_numero_4812:
	ld de,003e8h		;4812   ; los millares
	call cifra_larga		;4815   ; restando, con 16 bits
pinta_numero_4818:
	ld de,00064h		;4818   ; las centenas
	call cifra_larga		;481b   ; restando, con 16 bits
pinta_numero_481E:
	ld de,0000ah		;481e
	call cifra_larga		;4821   ; restando, con 16 bits
pinta_numero_4824:
	ld de,00001h		;4824
	ld c,001h		;4827
cifra_larga:		; Restando, con 16 bits
	xor a			;4829
cifra_larga_482A:
	sbc hl,de		;482a
	inc a			;482c
	jr nc,cifra_larga_482A		;482d
	add hl,de			;482f
	dec a			;4830
	jr z,cifra_larga_4834		;4831
	inc c			;4833
cifra_larga_4834:
	inc c			;4834
	dec c			;4835
	jr nz,cifra_larga_483C		;4836
	ld a,020h		;4838   ; un blanco
	jr cifra_larga_483E		;483a
cifra_larga_483C:
	add a,030h		;483c   ; la cifra
cifra_larga_483E:
	push bc			;483e
	push hl			;483f
	exx			;4840   ; cambia de registros
	call casilla_y_avanza		;4841   ; una casilla, y a la columna siguiente
	exx			;4844   ; cambia de registros
	pop hl			;4845
	pop bc			;4846
	ret			;4847
con_signo:		; DE = A
	ld e,a			;4848
	ld d,000h		;4849
	and a			;484b
	ret p			;484c
	dec d			;484d
	ret			;484e

; ----------------------------------------------------------------------
; ===== EL TORNEO: CIEN GOLFISTAS =====
; ----------------------------------------------------------------------
puesto:		; En que puesto va el que juega
	push bc			;484f
	push de			;4850
	push hl			;4851
	ld a,(0c0ddh)		;4852   ; 100 es el 1 y 101 el 2
	and a			;4855   ; ¿juega el 1?
	ld a,064h		;4856   ; el 1
	jr z,puesto_485B		;4858
	inc a			;485a
puesto_485B:
	call puesto_de		;485b   ; a
	pop hl			;485e
	pop de			;485f
	pop bc			;4860
	ret			;4861
reparte:		; Sin perder el hoyo que tocaba
	ld a,(0c0edh)		;4862   ; 0xC0ED el hoyo, de 0 a 17
	push af			;4865
	call reparte_ya		;4866   ; niveles, salidas y dias buenos
	pop af			;4869
	ld (0c0edh),a		;486a   ; 0xC0ED el hoyo, de 0 a 17
	ret			;486d
reparte_ya:		; Niveles, salidas y dias buenos
	ld a,064h		;486e   ; 101 golfistas y los dos de casa
	ld (0d180h),a		;4870   ; 0xD180 cuantos golfistas, menos uno
	ld hl,00000h		;4873
	ld (0d0a7h),hl		;4876
	ld (0d0a9h),hl		;4879
	ld (0d320h),hl		;487c   ; 0xD320 total del torneo del 1
	ld (0d322h),hl		;487f   ; 0xD322 total del torneo del 2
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
	ld b,064h		;48e7   ; el dia que tiene cada uno, de 0 a 7
	ld hl,0d250h		;48e9   ; 0xD250 el dia que tiene cada golfista, al azar de 0 a 7
reparte_nivel_48EC:
	call 08016h		;48ec   ; b00 k_azar: un numero al azar
	and 007h		;48ef   ; de 0 a 7
	ld (hl),a			;48f1
	inc hl			;48f2
	djnz reparte_nivel_48EC		;48f3
	call totales_menos_handicap		;48f5   ; se lo quita a los dos
juegan_los_de_delante:		; Tres hoyos
	xor a			;48f8
	ld (0d318h),a		;48f9   ; 0xD318 el par del hoyo, menos 4
	ld hl,0c0edh		;48fc   ; 0xC0ED el hoyo, de 0 a 17
	ld (hl),0fdh		;48ff   ; los que salen antes llevan ya tres hoyos
juegan_los_de_delante_4901:
	push hl			;4901
	call juegan_un_hoyo		;4902   ; los golfistas del ordenador
	pop hl			;4905
	inc (hl)			;4906
	jr nz,juegan_los_de_delante_4901		;4907
	jp ordena		;4909   ; la clasificacion, de menos a mas
juegan_un_hoyo:		; Los golfistas del ordenador
	ld a,(0d327h)		;490c   ; 0xD327 en el desempate
	and a			;490f   ; ¿no hay desempate?
	ret nz			;4910
	ld a,(0c0edh)		;4911   ; no en el desempate
	ld (0d319h),a		;4914   ; 0xD319 el hoyo que se reparte
	call golpes_del_que_juega		;4917   ; contra el par, o acarreo si aun no ha llegado
	ld a,(0d180h)		;491a   ; 0xD180 cuantos golfistas, menos uno
	add a,001h		;491d
	ld b,a			;491f
	ld c,000h		;4920
	ld ix,0d11ah		;4922   ; 0xD11A en que orden salen los golfistas
juega_uno:		; Saca un numero al azar
	push bc			;4926
	ld a,(ix+000h)		;4927
	cp 064h		;492a
	jr nc,juega_uno_de_casa		;492c   ; el 1 o el 2
	ld a,c			;492e
	ld c,000h		;492f
juega_uno_4931:
	sub 009h		;4931   ; nueve por hoyo: el hoyo en el que va cada grupo
	jr c,juega_uno_4938		;4933
	inc c			;4935
	jr juega_uno_4931		;4936
juega_uno_4938:
	ld a,(0d319h)		;4938   ; 0xD319 el hoyo que se reparte
	add a,c			;493b
	cp 012h		;493c   ; aun no ha llegado, o ya ha acabado
	jr nc,juega_uno_499B		;493e   ; que par es: tres tablas
	ld hl,04c65h		;4940
	ld a,(0d318h)		;4943   ; 0xD318 el par del hoyo, menos 4
	and a			;4946
	jp m,juega_uno_4950		;4947
	jr z,juega_uno_494E		;494a
	inc hl			;494c
	inc hl			;494d
juega_uno_494E:
	inc hl			;494e
	inc hl			;494f
juega_uno_4950:
	ld e,(hl)			;4950
	inc hl			;4951
	ld d,(hl)			;4952
	call 08016h		;4953   ; el azar, menos el dia que tiene
	ld c,(ix+000h)		;4956
	ld b,000h		;4959
	ld hl,0d250h		;495b   ; 0xD250 el dia que tiene cada golfista, al azar de 0 a 7
	add hl,bc			;495e
	sub (hl)			;495f   ; un dia bueno le quita numero
	jr nc,juega_uno_4963		;4960
	xor a			;4962
juega_uno_4963:
	ld hl,0d2b4h		;4963   ; 0xD2B4 lo bueno que es cada golfista, de 9 a 0
	add hl,bc			;4966
	add a,(hl)			;4967   ; mas lo bueno que es
	jr nc,juega_uno_496C		;4968
	ld a,0ffh		;496a   ; 255 como mucho
juega_uno_496C:
	ld hl,0dba6h		;496c   ; 0xDBA6 lo de cada golfista hoy
	add hl,bc			;496f
	add hl,bc			;4970
	ex de,hl			;4971
juega_uno_4972:
	cp (hl)			;4972   ; busca en la tabla cuantos golpes saca
	inc hl			;4973
	jr z,juega_uno_497B		;4974
	jr c,juega_uno_497B		;4976
	inc hl			;4978
	jr juega_uno_4972		;4979
juega_uno_497B:
	ld c,(hl)			;497b
	inc c			;497c
	dec c			;497d
	ld b,000h		;497e
	jp p,juega_uno_4984		;4980
	dec b			;4983
juega_uno_4984:
	ex de,hl			;4984
	ld e,(hl)			;4985
	inc hl			;4986   ; lo suma a lo de hoy
	ld d,(hl)			;4987
	ex de,hl			;4988
	add hl,bc			;4989
	ex de,hl			;498a
	ld (hl),d			;498b
	dec hl			;498c
	ld (hl),e			;498d
	ld de,000cch		;498e   ; el total, 204 bytes mas alla
	add hl,de			;4991   ; y al total
	ld e,(hl)			;4992
	inc hl			;4993
	ld d,(hl)			;4994
	ex de,hl			;4995
	add hl,bc			;4996
	ex de,hl			;4997
	ld (hl),d			;4998
	dec hl			;4999
	ld (hl),e			;499a
juega_uno_499B:
	pop bc			;499b
	inc c			;499c
	inc ix		;499d
	djnz juega_uno		;499f   ; saca un numero al azar
	ret			;49a1
juega_uno_de_casa:		; El 1 o el 2
	exx			;49a2   ; cambia de registros
	push af			;49a3
	call golpes_del_que_juega		;49a4   ; contra el par, o acarreo si aun no ha llegado
	ld c,a			;49a7
	jr c,juega_uno_nada		;49a8   ; aun no ha jugado ese hoyo
	pop af			;49aa
	ld iy,0dc6eh		;49ab
	cp 064h		;49af   ; el 1 o el 2?
	jr z,juega_uno_de_casa_49B7		;49b1   ; lo que haya hecho de verdad
	ld iy,0dc70h		;49b3
juega_uno_de_casa_49B7:
	ld h,(iy+001h)		;49b7
	ld l,(iy+000h)		;49ba
	ld a,c			;49bd
	call con_signo		;49be   ; DE = A
	push de			;49c1
	add hl,de			;49c2
	ld (iy+001h),h		;49c3
	ld (iy+000h),l		;49c6
	ld de,000cch		;49c9
	add iy,de		;49cc
	ld h,(iy+001h)		;49ce
	ld l,(iy+000h)		;49d1
	pop de			;49d4
	add hl,de			;49d5
	ld (iy+001h),h		;49d6
	ld (iy+000h),l		;49d9
	exx			;49dc   ; cambia de registros
	jr juega_uno_499B		;49dd
juega_uno_nada:		; Aun no ha jugado ese hoyo
	pop af			;49df
	exx			;49e0   ; cambia de registros
	jr juega_uno_499B		;49e1
un_golfista_al_azar:		; Uno de los cien
	push bc			;49e3
	call 08016h		;49e4   ; b00 k_azar: un numero al azar
	ld b,064h		;49e7   ; de cien
	call resto		;49e9   ; lo que sobra al dividir
	ld c,a			;49ec
	ld b,000h		;49ed
	ld hl,0d11bh		;49ef
	add hl,bc			;49f2
	pop bc			;49f3
	ret			;49f4
resto:		; Lo que sobra al dividir
	cp b			;49f5
	ret c			;49f6
	sub b			;49f7
	jr resto		;49f8   ; lo que sobra al dividir
ordena:		; La clasificacion, de menos a mas
	ld a,(0d180h)		;49fa   ; 0xD180 cuantos golfistas, menos uno
	add a,001h		;49fd
	ld b,a			;49ff
	ld hl,0d0b5h		;4a00   ; 0xD0B5 la clasificacion: que golfista va en cada puesto
	ld d,h			;4a03   ; uno por uno contra los que siguen
	ld e,l			;4a04
	inc hl			;4a05
ordena_4A06:
	push bc			;4a06
	dec b			;4a07
	jr z,ordena_cambia_4A39		;4a08
ordena_4A0A:
	ld a,(de)			;4a0a
	exx			;4a0b   ; cambia de registros
	call total_de		;4a0c   ; DE = lo que lleva en todo el torneo
	ex de,hl			;4a0f
	exx			;4a10   ; cambia de registros
	ld a,(hl)			;4a11
	exx			;4a12   ; cambia de registros
	call total_de		;4a13   ; DE = lo que lleva en todo el torneo
	and a			;4a16
	sbc hl,de		;4a17   ; el que va delante lleva mas?
	exx			;4a19   ; cambia de registros
	jp m,ordena_cambia_4A36		;4a1a
	jr nz,ordena_cambia		;4a1d   ; con el mismo total va delante el que lleva mas hoyos
	ld a,(de)			;4a1f
	call hoyo_en_el_que_va		;4a20   ; por el grupo en el que salio
	ld c,a			;4a23
	ld a,(hl)			;4a24
	call hoyo_en_el_que_va		;4a25   ; por el grupo en el que salio
	cp c			;4a28   ; el mismo hoyo?
	jr c,ordena_cambia_4A36		;4a29
	jr nz,ordena_cambia		;4a2b   ; el uno por el otro
	ld a,(de)			;4a2d
	cp (hl)			;4a2e
	jr nc,ordena_cambia_4A36		;4a2f
ordena_cambia:		; El uno por el otro
	ld c,(hl)			;4a31
	ld a,(de)			;4a32
	ld (hl),a			;4a33
	ld a,c			;4a34
	ld (de),a			;4a35
ordena_cambia_4A36:
	inc hl			;4a36
	djnz ordena_4A0A		;4a37
ordena_cambia_4A39:
	pop bc			;4a39
	inc de			;4a3a
	ld h,d			;4a3b
	ld l,e			;4a3c
	inc hl			;4a3d
	djnz ordena_4A06		;4a3e
	ret			;4a40
pinta_quince:		; Quince lineas de la clasificacion
	ld a,(hl)			;4a41
	ld b,00fh		;4a42   ; quince
	ld hl,00602h		;4a44   ; fila 6, columna 2
pinta_quince_4A47:
	push af			;4a47
	push bc			;4a48
	push hl			;4a49
	call pinta_golfista_linea		;4a4a   ; el puesto, el nombre, el total, lo de hoy y el hoyo
	pop hl			;4a4d
	ld l,002h		;4a4e
	inc h			;4a50
	pop bc			;4a51
	pop af			;4a52
	inc a			;4a53
	djnz pinta_quince_4A47		;4a54
	ret			;4a56
mueve_clasificacion:		; Sin perder el hoyo que tocaba
	ex af,af'			;4a57   ; aparta A
	ld a,(0c0edh)		;4a58   ; 0xC0ED el hoyo, de 0 a 17
	push af			;4a5b
	dec a			;4a5c
	ld (0c0edh),a		;4a5d   ; 0xC0ED el hoyo, de 0 a 17
	ex af,af'			;4a60   ; aparta A
	call mueve_ya		;4a61   ; segun lo que se pida
	pop af			;4a64
	ld (0c0edh),a		;4a65   ; 0xC0ED el hoyo, de 0 a 17
	ret			;4a68
mueve_ya:		; Segun lo que se pida
	ld hl,0d31eh		;4a69   ; 0xD31E primera linea de la tabla que se ve
	cp 001h		;4a6c   ; sube
	jp z,sube_la_lista		;4a6e   ; si queda algo por encima
	cp 003h		;4a71   ; al 2
	jp z,centra_en_el_2		;4a73   ; lo mismo, con el otro
	cp 005h		;4a76   ; baja
	jp z,baja_la_lista		;4a78   ; si queda algo por debajo
	cp 007h		;4a7b   ; al 1
	jp z,centra_en_el_1		;4a7d   ; lo busca y lo deja en medio
	ret			;4a80
centra_en_el_1:		; Lo busca y lo deja en medio
	call pinta_handicap_1		;4a81   ; HCP
	ld a,064h		;4a84   ; el 1
centra_en_el_1_4A86:
	ld hl,0d0b5h		;4a86   ; 0xD0B5 la clasificacion: que golfista va en cada puesto
	ld c,000h		;4a89
centra_busca:		; En que linea va
	cp (hl)			;4a8b
	jr z,centra_busca_4A92		;4a8c
	inc hl			;4a8e
	inc c			;4a8f
	jr centra_busca		;4a90   ; en que linea va
centra_busca_4A92:
	ld a,c			;4a92
	sub 008h		;4a93   ; ocho lineas por encima
	jp p,centra_busca_4A9C		;4a95
	xor a			;4a98
	jp centra_ya		;4a99   ; sin pasarse por arriba ni por abajo
centra_busca_4A9C:
	push af			;4a9c
	ld a,(0d180h)		;4a9d   ; 0xD180 cuantos golfistas, menos uno
	sub 010h		;4aa0   ; cerca del final?
	ld c,a			;4aa2
	pop af			;4aa3
	cp c			;4aa4
	jr c,centra_ya		;4aa5   ; sin pasarse por arriba ni por abajo
	ld a,056h		;4aa7
	ld a,(0d180h)		;4aa9   ; 0xD180 cuantos golfistas, menos uno
	sub 00eh		;4aac
centra_ya:		; Sin pasarse por arriba ni por abajo
	ld (0d31eh),a		;4aae   ; 0xD31E primera linea de la tabla que se ve
	ld hl,0d31eh		;4ab1   ; 0xD31E primera linea de la tabla que se ve
	jr pinta_quince		;4ab4   ; quince lineas de la clasificacion
centra_en_el_2:		; Lo mismo, con el otro
	call pinta_handicap_2		;4ab6   ; HCP
	ld a,065h		;4ab9   ; el 2
	jr centra_en_el_1_4A86		;4abb
pinta_handicap_1:		; HCP
	ld a,(0d0abh)		;4abd   ; 0xD0AB handicap del 1
	jr pinta_handicap		;4ac0   ; 99 como mucho
pinta_handicap_2:		; HCP
	ld a,(0d0ach)		;4ac2   ; 0xD0AC handicap del 2
pinta_handicap:		; 99 como mucho
	ld hl,01717h		;4ac5
	cp 064h		;4ac8   ; 99 como mucho
	jr c,pinta_handicap_4ACE		;4aca
	ld a,063h		;4acc
pinta_handicap_4ACE:
	ld d,000h		;4ace
	ld e,00ah		;4ad0
	call pinta_handicap_cifra		;4ad2   ; con las cifras de abajo
	inc d			;4ad5
	ld e,001h		;4ad6
pinta_handicap_cifra:		; Con las cifras de abajo
	ld b,0cfh		;4ad8   ; las cifras de este letrero
pinta_handicap_cifra_4ADA:
	inc b			;4ada
	sub e			;4adb
	jr nc,pinta_handicap_cifra_4ADA		;4adc
	add a,e			;4ade
	push af			;4adf
	ld a,b			;4ae0
	cp 0d0h		;4ae1
	jr nz,pinta_handicap_cifra_4AEC		;4ae3
	inc d			;4ae5
	dec d			;4ae6
	jr nz,pinta_handicap_cifra_4AEC		;4ae7
	ld a,021h		;4ae9   ; casilla 0x21
	dec d			;4aeb
pinta_handicap_cifra_4AEC:
	inc d			;4aec
	call casilla_y_avanza		;4aed   ; una casilla, y a la columna siguiente
	pop af			;4af0
	ret			;4af1
puesto_de:		; A: que golfista
	ex af,af'			;4af2   ; aparta A
	ld a,(0c000h)		;4af3   ; 0xC000 que dia ensena la tabla
	push af			;4af6
	ld a,(0d326h)		;4af7   ; 0xD326 el dia del torneo
	ld (0c000h),a		;4afa   ; 0xC000 que dia ensena la tabla
	ex af,af'			;4afd   ; aparta A
	call puesto_con_empates		;4afe   ; los que empatan van en el mismo puesto
	ex af,af'			;4b01   ; aparta A
	pop af			;4b02
	ld (0c000h),a		;4b03   ; 0xC000 que dia ensena la tabla
	ex af,af'			;4b06   ; aparta A
	ret			;4b07
puesto_con_empates:		; Los que empatan van en el mismo puesto
	call sitio_en_la_lista		;4b08   ; en que linea va el golfista A
puesto_empatado:		; Sube mientras el de encima lleve lo mismo
	and a			;4b0b
	ret z			;4b0c
	push af			;4b0d
	call golfista_del_puesto		;4b0e   ; a = quien va en la linea A
	call total_de		;4b11   ; DE = lo que lleva en todo el torneo
	pop af			;4b14
	push af			;4b15
	push de			;4b16
	dec a			;4b17
	call golfista_del_puesto		;4b18   ; a = quien va en la linea A
	call total_de		;4b1b   ; DE = lo que lleva en todo el torneo
	pop bc			;4b1e
	ld a,b			;4b1f
	cp d			;4b20   ; el mismo total?
	jr nz,puesto_empatado_4B2B		;4b21
	ld a,c			;4b23
	cp e			;4b24
	jr nz,puesto_empatado_4B2B		;4b25
	pop af			;4b27
	dec a			;4b28
	jr puesto_empatado		;4b29   ; sube mientras el de encima lleve lo mismo
puesto_empatado_4B2B:
	pop af			;4b2b
	ret			;4b2c
sitio_en_la_lista:		; En que linea va el golfista A
	ld b,000h		;4b2d
	ld hl,0d0b5h		;4b2f   ; 0xD0B5 la clasificacion: que golfista va en cada puesto
sitio_en_la_lista_4B32:
	cp (hl)			;4b32
	jr z,sitio_en_la_lista_4B39		;4b33
	inc b			;4b35
	inc hl			;4b36
	jr sitio_en_la_lista_4B32		;4b37
sitio_en_la_lista_4B39:
	ld a,b			;4b39
	ret			;4b3a
total_de_hoy:		; DE = lo que lleva hoy el golfista A
	push hl			;4b3b
	ld hl,0dba6h		;4b3c   ; 0xDBA6 lo de cada golfista hoy
palabra_a:		; DE = la palabra A de la tabla
	add a,a			;4b3f   ; x2
	ld e,a			;4b40
	ld d,000h		;4b41
	add hl,de			;4b43
	ld e,(hl)			;4b44
	inc hl			;4b45
	ld d,(hl)			;4b46
	pop hl			;4b47
	ret			;4b48
total_de:		; DE = lo que lleva en todo el torneo
	push hl			;4b49
	ld hl,0dc72h		;4b4a   ; 0xDC72 el total de cada golfista
	jr palabra_a		;4b4d   ; DE = la palabra A de la tabla
golfista_del_puesto:		; A = quien va en la linea A
	add a,0b5h		;4b4f   ; en 0xD0B5
	ld e,a			;4b51
	ld a,0d0h		;4b52
	adc a,000h		;4b54
	ld d,a			;4b56
	ld a,(de)			;4b57
	ret			;4b58
baja_la_lista:		; Si queda algo por debajo
	inc (hl)			;4b59
	ld a,(0d180h)		;4b5a   ; 0xD180 cuantos golfistas, menos uno
	sub 00dh		;4b5d   ; quince lineas y dos de margen
	ld c,a			;4b5f
	ld a,(hl)			;4b60
	cp c			;4b61
	jp c,pinta_quince		;4b62   ; quince lineas de la clasificacion
sube_la_lista:		; Si queda algo por encima
	dec (hl)			;4b65
	jp p,pinta_quince		;4b66   ; quince lineas de la clasificacion
	jr baja_la_lista		;4b69   ; si queda algo por debajo
hoyo_en_el_que_va:		; Por el grupo en el que salio
	exx			;4b6b   ; cambia de registros
	ld b,000h		;4b6c
	ld hl,0d11ah		;4b6e   ; 0xD11A en que orden salen los golfistas
hoyo_en_el_que_va_4B71:
	cp (hl)			;4b71
	jr z,hoyo_en_el_que_va_4B78		;4b72
	inc hl			;4b74
	inc b			;4b75
	jr hoyo_en_el_que_va_4B71		;4b76
hoyo_en_el_que_va_4B78:
	ld a,b			;4b78
	ld b,000h		;4b79
hoyo_en_el_que_va_4B7B:
	sub 009h		;4b7b   ; grupos de nueve
	jr c,hoyo_en_el_que_va_4B82		;4b7d
	inc b			;4b7f
	jr hoyo_en_el_que_va_4B7B		;4b80
hoyo_en_el_que_va_4B82:
	ld a,(0d319h)		;4b82   ; 0xD319 el hoyo que se reparte
	inc a			;4b85
	add a,b			;4b86
	exx			;4b87   ; cambia de registros
	ret			;4b88
pinta_golfista_linea:		; El puesto, el nombre, el total, lo de hoy y el hoyo
	push af			;4b89
	call puesto_empatado		;4b8a   ; sube mientras el de encima lleve lo mismo
	inc a			;4b8d
	call pinta_puesto		;4b8e   ; tres cifras
	pop af			;4b91
	call golfista_del_puesto		;4b92   ; a = quien va en la linea A
	push af			;4b95
	cp 064h		;4b96   ; uno de casa?
	ld a,05eh		;4b98   ; la marca azul
	jr c,pinta_golfista_linea_4B9E		;4b9a
	ld a,05fh		;4b9c   ; los de casa llevan otra marca
pinta_golfista_linea_4B9E:
	push hl			;4b9e
	call 08013h		;4b9f   ; b00 k_casilla: una casilla de la hoja
	pop hl			;4ba2
	pop af			;4ba3
	push af			;4ba4
	call nombre_de		;4ba5   ; DE = el nombre
	inc hl			;4ba8
	ld b,00eh		;4ba9   ; catorce letras
pinta_golfista_linea_4BAB:
	ld a,(de)			;4bab
	inc de			;4bac
	cp 024h		;4bad   ; el final del nombre
	jr z,pinta_golfista_linea_4BB8		;4baf
	call casilla_y_avanza		;4bb1   ; una casilla, y a la columna siguiente
	djnz pinta_golfista_linea_4BAB		;4bb4
	jr pinta_golfista_linea_4BBF		;4bb6
pinta_golfista_linea_4BB8:
	ld a,020h		;4bb8   ; y lo que falte, en blanco
	call casilla_y_avanza		;4bba   ; una casilla, y a la columna siguiente
	djnz pinta_golfista_linea_4BB8		;4bbd
pinta_golfista_linea_4BBF:
	pop af			;4bbf
	push af			;4bc0
	call total_de_hoy		;4bc1   ; DE = lo que lleva hoy el golfista A
	push hl			;4bc4
	ex de,hl			;4bc5
	call pinta_contra_el_par		;4bc6   ; con mas, con menos o con E
	pop hl			;4bc9
	call cuatro_columnas		;4bca   ; a la derecha
	pop af			;4bcd
	push af			;4bce
	ld de,pinta_golfista_total		;4bcf
	push de			;4bd2
	call hoyo_en_el_que_va		;4bd3   ; por el grupo en el que salio
	cp 012h		;4bd6   ; F: ha acabado
	jr nc,pinta_fin		;4bd8   ; f, de que ha acabado
	and a			;4bda
	jr z,pinta_golfista_linea_4BE0		;4bdb
	jp dos_cifras		;4bdd   ; hasta 99, sin el cero de delante
pinta_golfista_linea_4BE0:
	ld b,03ch		;4be0   ; mas blanco
	jr pinta_fin_4BE6		;4be2
pinta_fin:		; F, de que ha acabado
	ld b,046h		;4be4   ; F
pinta_fin_4BE6:
	ld a,020h		;4be6   ; casilla 0x20
	call casilla_y_avanza		;4be8   ; una casilla, y a la columna siguiente
	ld a,b			;4beb
	jp casilla_y_avanza		;4bec   ; una casilla, y a la columna siguiente
cuatro_columnas:		; A la derecha
	inc l			;4bef
	inc l			;4bf0
	inc l			;4bf1
	inc l			;4bf2
	ret			;4bf3
pinta_golfista_total:		; Lo del torneo entero
	pop af			;4bf4
	call total_de		;4bf5   ; DE = lo que lleva en todo el torneo
	ex de,hl			;4bf8
	inc e			;4bf9
	jp pinta_contra_el_par		;4bfa   ; con mas, con menos o con E
nombre_de:		; DE = el nombre: el 100 y el 101 son los de casa, y los demas, los de la lista
	cp 064h		;4bfd   ; el 1?
	ld de,0d07dh		;4bff   ; 0xD07D nombre del 1
	ret z			;4c02
	cp 065h		;4c03   ; el 2?
	ld de,0d08ch		;4c05   ; 0xD08C nombre del 2
	ret z			;4c08
	ld de,04fddh		;4c09
	inc a			;4c0c
nombre_de_4C0D:
	dec a			;4c0d
	ret z			;4c0e
	push af			;4c0f
nombre_de_4C10:
	ld a,(de)			;4c10   ; pasa los que haya delante, contando $
	cp 024h		;4c11
	inc de			;4c13
	jr nz,nombre_de_4C10		;4c14
	pop af			;4c16
	jr nombre_de_4C0D		;4c17
sin_uso_ventaja:		; No la llama nadie: pintaba la ventaja
	ld a,(0d0adh)		;4c19   ; 0xD0AD de quien es la ventaja
	and a			;4c1c
	ld de,00307h		;4c1d
	ld hl,00407h		;4c20
	jr nz,sin_uso_ventaja_4C26		;4c23
	ex de,hl			;4c25
sin_uso_ventaja_4C26:
	push de			;4c26
	ld a,(0d0b4h)		;4c27   ; 0xD0B4 hoyos ganados
	call dos_cifras		;4c2a   ; hasta 99, sin el cero de delante
	pop hl			;4c2d
	xor a			;4c2e
	jp dos_cifras		;4c2f   ; hasta 99, sin el cero de delante
pinta_contra_el_par:		; Con mas, con menos o con E
	ld a,020h		;4c32   ; casilla 0x20
	ex de,hl			;4c34
	call casilla_y_avanza		;4c35   ; una casilla, y a la columna siguiente
	ex de,hl			;4c38
	ld a,l			;4c39
	or h			;4c3a
	ld c,03bh		;4c3b   ; E, de empatado con el par
	jr z,pinta_contra_el_par_4C53		;4c3d
	dec c			;4c3f
	ld a,h			;4c40
	and a			;4c41
	jp p,pinta_contra_el_par_4C4D		;4c42
	xor a			;4c45
	sub l			;4c46
	ld l,a			;4c47
	sbc a,a			;4c48
	sub h			;4c49
	ld h,a			;4c4a
	ld c,03ch		;4c4b   ; menos
pinta_contra_el_par_4C4D:
	ld a,h			;4c4d
	and a			;4c4e
	jr z,pinta_contra_el_par_4C53		;4c4f
	ld l,063h		;4c51   ; 99
pinta_contra_el_par_4C53:
	ld a,l			;4c53
	ex de,hl			;4c54
	push hl			;4c55
	push af			;4c56
	call dos_cifras		;4c57   ; hasta 99, sin el cero de delante
	pop af			;4c5a
	pop hl			;4c5b
	cp 00ah		;4c5c   ; una sola cifra?
	jr c,pinta_contra_el_par_4C61		;4c5e
	dec hl			;4c60
pinta_contra_el_par_4C61:
	ld a,c			;4c61
	jp 08013h		;4c62   ; b00 k_casilla: una casilla de la hoja

; ----------------------------------------------------------------------
; DATOS t_tablas_par: Las tres tablas: par 3, 4 y 5
;   0x4c65..0x4c6b  (6 bytes)
DATA_t_tablas_par:
	defb 06bh,04ch,075h,04ch,07fh,04ch	; 4c65

; ----------------------------------------------------------------------
; DATOS t_golpes_al_azar: Hasta que numero, y cuantos golpes contra el par:
;   +2, +1, 0, -1 y -2
;   0x4c6b..0x4c87  (28 bytes)
DATA_t_golpes_al_azar:
	defb 008h,002h,024h,001h,0b3h,000h,0fbh,0ffh,0ffh,0feh,008h,002h,031h,001h,0cah,000h	; 4c6b  ..$.........1...
	defb 0fdh,0ffh,0ffh,0feh,00dh,002h,045h,001h,0d4h,000h,0ffh,0ffh	; 4c7b  ......E.....

; ======================================================================
; CODIGO 0x4c87..0x4fd7  (848 bytes)
; ======================================================================


pinta_puesto:		; Tres cifras
	push af			;4c87
	push hl			;4c88
	ex de,hl			;4c89
	ld l,a			;4c8a
	ld h,000h		;4c8b
	ld a,003h		;4c8d   ; tres cifras
	call pinta_numero		;4c8f   ; a cifras, HL
	pop hl			;4c92
	pop af			;4c93
	inc hl			;4c94
	inc hl			;4c95
	inc hl			;4c96
	ret			;4c97
golpes_del_que_juega:		; Contra el par, o acarreo si aun no ha llegado
	push bc			;4c98
	push hl			;4c99
	ld hl,golpes_contra_el_par		;4c9a
	push hl			;4c9d
	ld hl,0c0edh		;4c9e   ; 0xC0ED el hoyo, de 0 a 17
	dec (hl)			;4ca1
	inc (hl)			;4ca2
	jp m,golpes_ninguno		;4ca3   ; acarreo
	cp 064h		;4ca6   ; el 1 o el 2?
	jp z,golpes_del_1		;4ca8   ; en ese hoyo y ese dia
	jp golpes_del_2		;4cab   ; en ese hoyo y ese dia
golpes_contra_el_par:		; Los suyos menos el par
	ld c,a			;4cae
	call par_del_hoyo		;4caf   ; el del dia que se ensena
	neg		;4cb2   ; en positivo
	add a,c			;4cb4
	ld (0d318h),a		;4cb5   ; 0xD318 el par del hoyo, menos 4
	and a			;4cb8
	pop bc			;4cb9
	pop hl			;4cba
	ret			;4cbb
golpes_ninguno:		; Acarreo: antes del primer hoyo
	pop hl			;4cbc
	pop hl			;4cbd
	pop bc			;4cbe
	scf			;4cbf   ; aun no
	ret			;4cc0
avanza_torneo:		; Un hoyo, o el fin del dia
	ld a,(0d326h)		;4cc1   ; 0xD326 el dia del torneo
	ld (0c000h),a		;4cc4   ; 0xC000 que dia ensena la tabla
	ld a,(0c0edh)		;4cc7   ; 0xC0ED el hoyo, de 0 a 17
	cp 013h		;4cca   ; ¿la cuenta de fin de dia?
	jr c,avanza_un_hoyo		;4ccc   ; y ordena la clasificacion
	ld a,(0d07bh)		;4cce   ; 0xD07B juego: 0 por golpes, 1 por hoyos, 2 a 5 torneo de 1 a 4 dias
	sub 002h		;4cd1
	ld b,a			;4cd3
	ld a,(0d326h)		;4cd4   ; el ultimo dia no hay corte
	cp b			;4cd7   ; el ultimo dia?
	jr z,avanza_ultimo_dia		;4cd8   ; ya no juega nadie mas
	call dia_que_hace		;4cda   ; 0, 1 o 2, segun el nivel. Aqui la tabla si va sumando
	ld a,(0d326h)		;4cdd   ; 0xD326 el dia del torneo
	cp 001h		;4ce0   ; ¿el segundo dia?
	push af			;4ce2
	jr nz,avanza_torneo_4CEC		;4ce3   ; despues del segundo dia
	push af			;4ce5
	ld a,031h		;4ce6   ; quedan 49 y los dos de casa
	ld (0d180h),a		;4ce8   ; 0xD180 cuantos golfistas, menos uno
	pop af			;4ceb
avanza_torneo_4CEC:
	call apunta_el_dia		;4cec   ; para la pantalla del final
	call hoy_a_cero		;4cef   ; 204 bytes
	pop af			;4cf2
	call z,el_corte		;4cf3   ; y vuelve a ordenar
	ld a,(0c0edh)		;4cf6   ; 0xC0ED el hoyo, de 0 a 17
	push af			;4cf9
	call totales_menos_handicap		;4cfa   ; se lo quita a los dos
	call juegan_los_de_delante		;4cfd   ; tres hoyos
	pop af			;4d00
	ld (0c0edh),a		;4d01   ; 0xC0ED el hoyo, de 0 a 17
	ret			;4d04
avanza_un_hoyo:		; Y ordena la clasificacion
	push af			;4d05
	dec a			;4d06
	ld (0c0edh),a		;4d07   ; 0xC0ED el hoyo, de 0 a 17
	call juegan_un_hoyo		;4d0a   ; los golfistas del ordenador
	call ordena		;4d0d   ; la clasificacion, de menos a mas
	pop af			;4d10
	ld (0c0edh),a		;4d11   ; 0xC0ED el hoyo, de 0 a 17
	ret			;4d14
avanza_ultimo_dia:		; Ya no juega nadie mas
	call apunta_el_dia		;4d15   ; para la pantalla del final
	ld hl,(0d5f5h)		;4d18   ; 0xD5F5 lo del 1 contra el par, o sus hoyos
	ld de,(0dd3ah)		;4d1b   ; 0xDD3A el total del 1, sin el handicap
	add hl,de			;4d1f
	ld (0dd3ah),hl		;4d20   ; 0xDD3A el total del 1, sin el handicap
	ld hl,(0d5f7h)		;4d23   ; 0xD5F7 lo del 2 contra el par, o sus hoyos
	ld de,(0dd3ch)		;4d26   ; 0xDD3C el total del 2, sin el handicap
	add hl,de			;4d2a
	ld (0dd3ch),hl		;4d2b   ; 0xDD3C el total del 2, sin el handicap
	jp ordena		;4d2e   ; la clasificacion, de menos a mas
apunta_el_dia:		; Para la pantalla del final
	add a,a			;4d31   ; x2
	call con_signo		;4d32   ; DE = A
	ld ix,0d181h		;4d35   ; 0xD181 lo del 1 cada dia, contra el par
	add ix,de		;4d39
	call apunta_el_dia_1		;4d3b   ; lo del 1
	ld de,00008h		;4d3e   ; los del 2, ocho bytes mas alla
	add ix,de		;4d41
	jp apunta_el_dia_2		;4d43   ; lo del 2
apunta_el_dia_1:		; Lo del 1
	ld hl,(0d5f5h)		;4d46   ; 0xD5F5 lo del 1 contra el par, o sus hoyos
	ld a,(0d0abh)		;4d49   ; 0xD0AB handicap del 1
	call menos_handicap		;4d4c   ; lo que ha hecho, menos el handicap
	ld hl,(0d320h)		;4d4f   ; 0xD320 total del torneo del 1
	add hl,de			;4d52
	ld (0d320h),hl		;4d53   ; 0xD320 total del torneo del 1
	ret			;4d56
apunta_el_dia_2:		; Lo del 2
	ld hl,(0d5f7h)		;4d57   ; 0xD5F7 lo del 2 contra el par, o sus hoyos
	ld a,(0d0ach)		;4d5a   ; 0xD0AC handicap del 2
	call menos_handicap		;4d5d   ; lo que ha hecho, menos el handicap
	ld hl,(0d322h)		;4d60   ; 0xD322 total del torneo del 2
	add hl,de			;4d63
	ld (0d322h),hl		;4d64   ; 0xD322 total del torneo del 2
	ret			;4d67
menos_handicap:		; Lo que ha hecho, menos el handicap
	call con_signo		;4d68   ; DE = A
	and a			;4d6b
	sbc hl,de		;4d6c   ; sin el handicap
	ex de,hl			;4d6e
	ld (ix+000h),e		;4d6f
	ld (ix+001h),d		;4d72
	ret			;4d75
totales_menos_handicap:		; Se lo quita a los dos
	push af			;4d76
	ld a,(0d0abh)		;4d77   ; 0xD0AB handicap del 1
	call con_signo		;4d7a   ; DE = A
	ld hl,(0dd3ah)		;4d7d   ; 0xDD3A el total del 1, sin el handicap
	sbc hl,de		;4d80
	ld (0dd3ah),hl		;4d82   ; 0xDD3A el total del 1, sin el handicap
	ld a,(0d0ach)		;4d85   ; 0xD0AC handicap del 2
	call con_signo		;4d88   ; DE = A
	ld hl,(0dd3ch)		;4d8b   ; 0xDD3C el total del 2, sin el handicap
	sbc hl,de		;4d8e
	ld (0dd3ch),hl		;4d90   ; 0xDD3C el total del 2, sin el handicap
	pop af			;4d93
	ret			;4d94
hoy_a_cero:		; 204 bytes
	ld hl,0dba6h		;4d95   ; 0xDBA6 lo de cada golfista hoy
	ld de,0dba7h		;4d98
	ld bc,000cbh		;4d9b
	ld (hl),000h		;4d9e   ; a cero
	ldir		;4da0   ; y los demas
	ret			;4da2
el_corte:		; Y vuelve a ordenar
	call el_corte_ya		;4da3   ; los de casa que no lo pasan
	jp ordena		;4da6   ; la clasificacion, de menos a mas
el_corte_ya:		; Los de casa que no lo pasan
	ld a,(0c0dch)		;4da9   ; 0xC0DC jugadores y nivel: el bit 0, dos jugadores; el resto, el nivel
	rrca			;4dac   ; acarreo si juegan dos
	jr c,el_corte_dos		;4dad   ; con dos jugadores
	ld a,064h		;4daf
	call puesto_de		;4db1   ; a
	cp 032h		;4db4   ; el 1
	ret nc			;4db6
	ld a,064h		;4db7   ; el 1
	call sitio_en_la_lista		;4db9   ; en que linea va el golfista A
	cp 032h		;4dbc   ; mas alla del puesto 50?
	call nc,cambia_con_el_50		;4dbe   ; el golfista del ordenador no se cae nunca
	ld a,065h		;4dc1   ; el 2
	call sitio_en_la_lista		;4dc3   ; el 2
	cp 032h		;4dc6
	jp nc,corte_2		;4dc8   ; si es el 2 el que no pasa
	ret			;4dcb
el_corte_dos:		; Con dos jugadores: el que no pasa deja su sitio al ordenador
	ld c,000h		;4dcc
	ld a,064h		;4dce   ; el 1
	push bc			;4dd0
	call puesto_de		;4dd1   ; a
	pop bc			;4dd4
	cp 032h		;4dd5   ; dentro de los 50?
	jr nc,el_corte_dos_4DDB		;4dd7
	set 0,c		;4dd9   ; el 1 pasa
el_corte_dos_4DDB:
	ld a,065h		;4ddb
	push bc			;4ddd
	call puesto_de		;4dde   ; a
	pop bc			;4de1
	cp 032h		;4de2
	jr nc,el_corte_dos_4DE8		;4de4
	set 1,c		;4de6   ; el 2 pasa
el_corte_dos_4DE8:
	ld a,c			;4de8
	and a			;4de9
	ret z			;4dea
	cp 003h		;4deb   ; los dos
	jp z,cortados_los_dos		;4ded   ; ninguno pasa
	push bc			;4df0
	call corte_1		;4df1   ; si es el 1 el que no pasa
	pop bc			;4df4
	bit 1,c		;4df5
	jr nz,el_2_pasa_a_ser_el_1		;4df7   ; el 1 no ha pasado
	ld a,001h		;4df9   ; contra el ordenador
	ld (0d31fh),a		;4dfb   ; 0xD31F contra el ordenador
	ld (0d67dh),a		;4dfe   ; 0xD67D si el 2 lo lleva ya el ordenador
	ld hl,0c0dch		;4e01   ; 0xC0DC jugadores y nivel: el bit 0, dos jugadores; el resto, el nivel
	dec (hl)			;4e04
el_ordenador_sigue:		; Con el golfista que va justo detras del 1
	ld a,064h		;4e05
	call sitio_en_la_lista		;4e07   ; en que linea va el golfista A
	and a			;4e0a
	jr nz,el_ordenador_sigue_4E10		;4e0b
	inc a			;4e0d
	jr el_ordenador_sigue_4E12		;4e0e
el_ordenador_sigue_4E10:
	sub 002h		;4e10   ; el que va justo delante
el_ordenador_sigue_4E12:
	ld ix,0dc72h		;4e12   ; 0xDC72 el total de cada golfista
	add a,a			;4e16   ; x2
	ld e,a			;4e17
	ld d,000h		;4e18
	add ix,de		;4e1a
	ld l,(ix+000h)		;4e1c
	ld h,(ix+001h)		;4e1f
	ld (0dd3ch),hl		;4e22   ; 0xDD3C el total del 2, sin el handicap
	rrca			;4e25
	push af			;4e26
	ld a,065h		;4e27   ; el 2
	call sitio_en_la_lista		;4e29   ; en que linea va el golfista A
	ld c,a			;4e2c
	pop af			;4e2d
	ld e,a			;4e2e
	ld d,000h		;4e2f
	ld hl,0d0b5h		;4e31   ; 0xD0B5 la clasificacion: que golfista va en cada puesto
	add hl,de			;4e34
	push hl			;4e35
	ld e,c			;4e36
	ld d,000h		;4e37
	ld hl,0d0b5h		;4e39   ; 0xD0B5 la clasificacion: que golfista va en cada puesto
	add hl,de			;4e3c
	pop de			;4e3d
	ld a,(de)			;4e3e
	ld c,(hl)			;4e3f
	ld (hl),a			;4e40
	push af			;4e41
	ld a,c			;4e42
	ld (de),a			;4e43
	pop af			;4e44
	jp nombre_al_ordenador		;4e45   ; el del golfista que lleva
el_2_pasa_a_ser_el_1:		; El 1 no ha pasado
	ld a,001h		;4e48   ; contra el ordenador
	ld (0d31fh),a		;4e4a   ; 0xD31F contra el ordenador
	ld (0d67dh),a		;4e4d   ; 0xD67D si el 2 lo lleva ya el ordenador
	ld hl,0c0dch		;4e50   ; 0xC0DC jugadores y nivel: el bit 0, dos jugadores; el resto, el nivel
	dec (hl)			;4e53
	ld a,065h		;4e54
	call sitio_en_la_lista		;4e56   ; en que linea va el golfista A
	ld c,a			;4e59
	ld a,064h		;4e5a
	call sitio_en_la_lista		;4e5c   ; en que linea va el golfista A
	ld hl,0d0b5h		;4e5f   ; 0xD0B5 la clasificacion: que golfista va en cada puesto
	ld e,a			;4e62
	ld d,000h		;4e63
	add hl,de			;4e65
	push hl			;4e66
	ld e,c			;4e67
	ld d,000h		;4e68
	ld hl,0d0b5h		;4e6a   ; 0xD0B5 la clasificacion: que golfista va en cada puesto
	add hl,de			;4e6d
	pop de			;4e6e
	ld c,(hl)			;4e6f
	ld a,(de)			;4e70
	ld (hl),a			;4e71
	ld a,c			;4e72
	ld (de),a			;4e73
	exx			;4e74   ; cambia de registros
	ld bc,0000fh		;4e75
	ld de,0d07dh		;4e78   ; 0xD07D nombre del 1
	ld hl,0d08ch		;4e7b   ; 0xD08C nombre del 2
	ldir		;4e7e   ; copiado
	ld hl,(0dd3ah)		;4e80   ; 0xDD3A el total del 1, sin el handicap
	ld de,(0dd3ch)		;4e83   ; 0xDD3C el total del 2, sin el handicap
	ld (0dd3ah),de		;4e87   ; 0xDD3A el total del 1, sin el handicap
	ld (0dd3ch),hl		;4e8b   ; 0xDD3C el total del 2, sin el handicap
	push af			;4e8e
	ld a,064h		;4e8f
	call sitio_en_la_lista		;4e91   ; en que linea va el golfista A
	call cambia_con_el_50		;4e94   ; el golfista del ordenador no se cae nunca
	pop af			;4e97
	exx			;4e98   ; cambia de registros
	jp el_ordenador_sigue		;4e99   ; con el golfista que va justo detras del 1
corte_1:		; Si es el 1 el que no pasa
	bit 0,c		;4e9c
	ret z			;4e9e
	ld a,064h		;4e9f   ; el 1
	call sitio_en_la_lista		;4ea1   ; en que linea va el golfista A
	cp 032h		;4ea4   ; fuera de los 50?
	jp nc,cambia_con_el_50		;4ea6   ; el golfista del ordenador no se cae nunca
	ret			;4ea9
cambia_con_el_50:		; El golfista del ordenador no se cae nunca
	ld e,a			;4eaa
	ld d,000h		;4eab
	ld hl,0d0b5h		;4ead   ; 0xD0B5 la clasificacion: que golfista va en cada puesto
	add hl,de			;4eb0
	ex de,hl			;4eb1
	ld hl,0d0e6h		;4eb2   ; 0xD0E6 la clasificacion: el puesto 50
	ld a,(de)			;4eb5
	ld c,(hl)			;4eb6
	push af			;4eb7
	ld (hl),a			;4eb8
	ld a,c			;4eb9
	ld (de),a			;4eba
	pop af			;4ebb
	ret			;4ebc
corte_2:		; Si es el 2 el que no pasa
	call junto_al_1		;4ebd   ; el rival, al puesto de al lado
	jp nombre_al_ordenador		;4ec0   ; el del golfista que lleva
junto_al_1:		; El rival, al puesto de al lado
	ld e,a			;4ec3
	ld d,000h		;4ec4
	ld hl,0d0b5h		;4ec6   ; 0xD0B5 la clasificacion: que golfista va en cada puesto
	add hl,de			;4ec9
	push hl			;4eca
	ld a,064h		;4ecb
	call sitio_en_la_lista		;4ecd   ; en que linea va el golfista A
	inc a			;4ed0
	cp 032h		;4ed1
	jr c,junto_al_1_4ED7		;4ed3
	sub 002h		;4ed5   ; el que va delante
junto_al_1_4ED7:
	ld e,a			;4ed7
	ld d,000h		;4ed8
	ld hl,0d0b5h		;4eda   ; 0xD0B5 la clasificacion: que golfista va en cada puesto
	add hl,de			;4edd
	pop de			;4ede
	ld a,(de)			;4edf
	ld c,(hl)			;4ee0
	ld (hl),a			;4ee1
	ld a,c			;4ee2
	ld (de),a			;4ee3
	ret			;4ee4
cortados_los_dos:		; Ninguno pasa
	ld a,064h		;4ee5
	call sitio_en_la_lista		;4ee7   ; en que linea va el golfista A
	cp 032h		;4eea
	call nc,cambia_con_el_50		;4eec   ; el golfista del ordenador no se cae nunca
	ld a,065h		;4eef
	call sitio_en_la_lista		;4ef1   ; en que linea va el golfista A
	cp 032h		;4ef4
	ret c			;4ef6
	jp junto_al_1		;4ef7   ; el rival, al puesto de al lado
quien_gana:		; Mira la cabeza de la clasificacion
	ld c,000h		;4efa
	ld a,064h		;4efc   ; el 1
	push bc			;4efe
	call puesto_de		;4eff   ; a
	pop bc			;4f02   ; el 1 va el primero?
	and a			;4f03
	jr nz,quien_gana_4F08		;4f04
	set 0,c		;4f06   ; el 1 va en cabeza
quien_gana_4F08:
	ld a,065h		;4f08   ; el 2
	push bc			;4f0a
	call puesto_de		;4f0b   ; a
	pop bc			;4f0e   ; y el 2?
	and a			;4f0f
	jr nz,quien_gana_4F14		;4f10
	set 1,c		;4f12   ; el 2 va en cabeza
quien_gana_4F14:
	ld b,000h		;4f14
quien_gana_4F16:
	push bc			;4f16   ; y alguno mas?
	ld a,b			;4f17
	call puesto_empatado		;4f18   ; sube mientras el de encima lleve lo mismo
	pop bc			;4f1b
	and a			;4f1c
	jr nz,quien_gana_4F31		;4f1d
	ld a,b			;4f1f
	push bc			;4f20
	call golfista_del_puesto		;4f21   ; a = quien va en la linea A
	pop bc			;4f24
	inc b			;4f25
	cp 064h		;4f26
	jr z,quien_gana_4F16		;4f28
	cp 065h		;4f2a
	jr z,quien_gana_4F16		;4f2c
	set 2,c		;4f2e   ; y alguno mas tambien
	ld b,a			;4f30
quien_gana_4F31:
	ld a,c			;4f31   ; uno, dos, cuatro: solo, empatados...
	and a			;4f32
	jr z,no_gana_nadie_de_casa		;4f33   ; sin felicitacion
	cp 001h		;4f35   ; solo el 1
	jr z,gana_uno		;4f37   ; se le felicita
	cp 002h		;4f39   ; solo el 2
	jr z,gana_el_2		;4f3b   ; si es una persona
	cp 004h		;4f3d   ; ninguno de los dos
	jr z,no_gana_nadie_de_casa		;4f3f   ; desempate: se juega como match play
	ld a,001h		;4f41   ; por hoyos
	ld (0d07bh),a		;4f43   ; 0xD07B juego: 0 por golpes, 1 por hoyos, 2 a 5 torneo de 1 a 4 dias
	ld (0d327h),a		;4f46   ; 0xD327 en el desempate
	ld a,c			;4f49
	cp 003h		;4f4a   ; los dos
	jr z,empatan_los_dos		;4f4c   ; desempate entre ellos
	cp 005h		;4f4e   ; el 1 y otro
	jr z,empata_con_otro		;4f50   ; el otro lo lleva el ordenador
	cp 006h		;4f52   ; el 2 y otro
	jr z,empata_el_2		;4f54   ; el 2 pasa a jugar como 1
	cp 007h		;4f56   ; los tres
	jr z,empatan_los_dos		;4f58   ; desempate entre ellos
no_gana_nadie_de_casa:		; Sin felicitacion
	xor a			;4f5a   ; no hay desempate
	ld (0d327h),a		;4f5b   ; 0xD327 en el desempate
	dec a			;4f5e
	ld (0d0b3h),a		;4f5f   ; 0xD0B3 quien gano el ultimo hoyo
	ret			;4f62
gana_uno:		; Se le felicita
	xor a			;4f63
gana_uno_4F64:
	ld (0d0b3h),a		;4f64   ; 0xD0B3 quien gano el ultimo hoyo
	xor a			;4f67   ; no hay desempate
	ld (0d327h),a		;4f68   ; 0xD327 en el desempate
	ret			;4f6b
gana_el_2:		; Si es una persona
	ld a,(0c0dch)		;4f6c   ; 0xC0DC jugadores y nivel: el bit 0, dos jugadores; el resto, el nivel
	rrca			;4f6f   ; acarreo si juegan dos
	jr nc,no_gana_nadie_de_casa		;4f70   ; sin felicitacion
	ld a,001h		;4f72
	jr gana_uno_4F64		;4f74
empatan_los_dos:		; Desempate entre ellos
	ret			;4f76
empata_con_otro:		; El otro lo lleva el ordenador
	ld a,(0c0dch)		;4f77   ; 0xC0DC jugadores y nivel: el bit 0, dos jugadores; el resto, el nivel
	dec a			;4f7a
	ld (0c0dch),a		;4f7b   ; 0xC0DC jugadores y nivel: el bit 0, dos jugadores; el resto, el nivel
	ld a,001h		;4f7e   ; contra el ordenador
	ld (0d31fh),a		;4f80   ; 0xD31F contra el ordenador
	ld a,b			;4f83
nombre_al_ordenador:		; El del golfista que lleva
	ld bc,0000eh		;4f84
	ld hl,0d08ch		;4f87   ; 0xD08C nombre del 2
	ld d,h			;4f8a
	ld e,l			;4f8b
	inc de			;4f8c
	ld (hl),024h		;4f8d   ; vacio
	ldir		;4f8f   ; copiado
	call nombre_de		;4f91   ; DE = el nombre
	ld hl,0d08ch		;4f94   ; 0xD08C nombre del 2
nombre_al_ordenador_4F97:
	ld a,(de)			;4f97
	ld (hl),a			;4f98
	cp 024h		;4f99   ; un $ acaba el texto
	ret z			;4f9b
	inc de			;4f9c
	inc hl			;4f9d
	jr nombre_al_ordenador_4F97		;4f9e
empata_el_2:		; El 2 pasa a jugar como 1
	ld a,(0c0dch)		;4fa0   ; 0xC0DC jugadores y nivel: el bit 0, dos jugadores; el resto, el nivel
	rrca			;4fa3   ; acarreo si juegan dos
	jr nc,no_gana_nadie_de_casa		;4fa4   ; sin felicitacion
	push bc			;4fa6
	ld bc,0000fh		;4fa7
	ld de,0d07dh		;4faa   ; 0xD07D nombre del 1
	ld hl,0d08ch		;4fad   ; 0xD08C nombre del 2
	ldir		;4fb0   ; copiado
	pop bc			;4fb2
	jr empata_con_otro		;4fb3   ; el otro lo lleva el ordenador
dia_que_hace:		; 0, 1 o 2, segun el nivel. Aqui la tabla si va sumando
	call 08016h		;4fb5   ; b00 k_azar: un numero al azar
	ld a,(0c0dch)		;4fb8   ; 0xC0DC jugadores y nivel: el bit 0, dos jugadores; el resto, el nivel
	and 0feh		;4fbb   ; el nivel
	ld l,a			;4fbd
	ld h,000h		;4fbe
	ld de,04fd7h		;4fc0
	add hl,de			;4fc3
	ld c,000h		;4fc4
	ld a,(0d31ah)		;4fc6   ; 0xD31A el azar
	cp (hl)			;4fc9   ; hace sol?
	jr c,dia_que_hace_4FD2		;4fca
	inc hl			;4fcc
	inc c			;4fcd
	cp (hl)			;4fce   ; esta nublado?
	jr c,dia_que_hace_4FD2		;4fcf
	inc c			;4fd1
dia_que_hace_4FD2:
	ld a,c			;4fd2
	ld (0d67fh),a		;4fd3   ; 0xD67F el dia que hace: 0, 1 o 2
	ret			;4fd6

; ----------------------------------------------------------------------
; DATOS t_dia_que_hace_bien: Por nivel: hasta 70 y 90 por ciento; 60 y 85; y
;   50 y 80
;   0x4fd7..0x4fdd  (6 bytes)
DATA_t_dia_que_hace_bien:
	defb 0b3h,0e6h,09ah,0dah,080h,0cdh	; 4fd7

; ----------------------------------------------------------------------
; DATOS x_golfistas: Los cien, separados por $. El = sale como un punto y el [
;   como un apostrofo. Los diez primeros son los mejores y los diez ultimos,
;   los peores
;   0x4fdd..0x5367  (906 bytes)
DATA_x_golfistas:
	defb 047h,03dh,04eh,06fh,072h,06dh,061h,06eh,024h,042h,03dh,054h,077h,061h,079h,024h	; 4fdd  G=Norman$B=Tway$
	defb 041h,03dh,042h,065h,061h,06eh,024h,048h,03dh,053h,075h,074h,074h,06fh,06eh,024h	; 4fed  A=Bean$H=Sutton$
	defb 050h,03dh,053h,074h,065h,077h,061h,072h,074h,024h,043h,03dh,050h,065h,065h,074h	; 4ffd  P=Stewart$C=Peet
	defb 065h,024h,04ah,03dh,04dh,061h,068h,061h,066h,066h,065h,079h,024h,044h,03dh,050h	; 500d  e$J=Mahaffey$D=P
	defb 06fh,068h,06ch,024h,052h,03dh,046h,06ch,06fh,079h,064h,024h,054h,03dh,057h,061h	; 501d  ohl$R=Floyd$T=Wa
	defb 074h,073h,06fh,06eh,024h,042h,03dh,04ch,061h,06eh,067h,065h,072h,024h,046h,03dh	; 502d  tson$B=Langer$F=
	defb 05ah,06fh,065h,06ch,06ch,065h,072h,024h,044h,03dh,054h,065h,077h,065h,06ch,06ch	; 503d  Zoeller$D=Tewell
	defb 024h,04dh,03dh,04fh,05bh,04dh,065h,061h,072h,061h,024h,04ah,03dh,043h,06fh,06fh	; 504d  $M=O[Meara$J=Coo
	defb 06bh,024h,050h,03dh,041h,07ah,069h,06eh,067h,065h,072h,024h,043h,03dh,053h,074h	; 505d  k$P=Azinger$C=St
	defb 072h,061h,06eh,067h,065h,024h,04ch,03dh,04dh,069h,07ah,065h,024h,054h,03dh,04bh	; 506d  range$L=Mize$T=K
	defb 069h,074h,065h,024h,04dh,03dh,04fh,05bh,047h,072h,061h,064h,079h,024h,049h,03dh	; 507d  ite$M=O[Grady$I=
	defb 041h,06fh,06bh,069h,024h,04ah,03dh,04eh,069h,063h,06bh,06ch,061h,075h,073h,024h	; 508d  Aoki$J=Nicklaus$
	defb 044h,03dh,050h,06fh,06fh,06ch,065h,079h,024h,053h,03dh,042h,061h,06ch,06ch,065h	; 509d  D=Pooley$S=Balle
	defb 073h,074h,065h,072h,06fh,073h,024h,043h,03dh,042h,065h,063h,06bh,024h,044h,03dh	; 50ad  steros$C=Beck$D=
	defb 048h,061h,06dh,06dh,06fh,06eh,064h,024h,052h,03dh,04dh,061h,06ch,074h,062h,069h	; 50bd  Hammond$R=Maltbi
	defb 065h,024h,04dh,03dh,057h,069h,065h,062h,065h,024h,043h,03dh,050h,061h,076h,069h	; 50cd  e$M=Wiebe$C=Pavi
	defb 06eh,024h,04ah,03dh,048h,061h,061h,073h,024h,054h,03dh,04eh,061h,06bh,061h,06ah	; 50dd  n$J=Haas$T=Nakaj
	defb 069h,06dh,061h,024h,053h,03dh,048h,06fh,063h,068h,024h,044h,03dh,046h,06fh,072h	; 50ed  ima$S=Hoch$D=For
	defb 073h,06dh,061h,06eh,024h,057h,03dh,057h,06fh,06fh,064h,024h,043h,03dh,052h,06fh	; 50fd  sman$W=Wood$C=Ro
	defb 073h,065h,024h,042h,03dh,057h,061h,064h,06bh,069h,06eh,073h,024h,042h,03dh,04dh	; 510d  se$B=Wadkins$B=M
	defb 075h,072h,070h,068h,079h,024h,053h,03dh,04ch,079h,06ch,065h,024h,054h,03dh,053h	; 511d  urphy$S=Lyle$T=S
	defb 069h,06dh,070h,073h,06fh,06eh,024h,04ch,03dh,057h,061h,064h,06bh,069h,06eh,073h	; 512d  impson$L=Wadkins
	defb 024h,04dh,03dh,04fh,07ah,061h,06bh,069h,024h,04bh,03dh,04bh,06eh,06fh,078h,024h	; 513d  $M=Ozaki$K=Knox$
	defb 054h,03dh,053h,069h,06ch,06ch,073h,024h,053h,03dh,050h,061h,074h,065h,024h,043h	; 514d  T=Sills$S=Pate$C
	defb 03dh,053h,074h,061h,064h,06ch,065h,072h,024h,054h,03dh,050h,075h,072h,074h,07ah	; 515d  =Stadler$T=Purtz
	defb 065h,072h,024h,04ah,03dh,04dh,075h,064h,064h,024h,04dh,03dh,048h,075h,06ch,062h	; 516d  er$J=Mudd$M=Hulb
	defb 065h,072h,074h,024h,047h,03dh,04bh,06fh,063h,068h,024h,04eh,03dh,050h,072h,069h	; 517d  ert$G=Koch$N=Pri
	defb 063h,065h,024h,04dh,03dh,04bh,075h,072h,061h,06dh,06fh,074h,06fh,024h,04ah,03dh	; 518d  ce$M=Kuramoto$J=
	defb 053h,069h,06eh,064h,065h,06ch,061h,072h,024h,04dh,03dh,052h,065h,069h,064h,024h	; 519d  Sindelar$M=Reid$
	defb 053h,03dh,053h,069h,06dh,070h,073h,06fh,06eh,024h,04ah,03dh,054h,068h,06fh,072h	; 51ad  S=Simpson$J=Thor
	defb 070h,065h,024h,048h,03dh,049h,072h,077h,069h,06eh,024h,04dh,03dh,053h,06dh,069h	; 51bd  pe$H=Irwin$M=Smi
	defb 074h,068h,024h,044h,03dh,041h,03dh,057h,065h,069h,062h,072h,069h,06eh,067h,024h	; 51cd  th$D=A=Weibring$
	defb 050h,03dh,04ah,061h,063h,06fh,062h,073h,065h,06eh,024h,04ch,03dh,052h,069h,06eh	; 51dd  P=Jacobsen$L=Rin
	defb 06bh,065h,072h,024h,04eh,03dh,04fh,07ah,061h,06bh,069h,024h,042h,03dh,045h,061h	; 51ed  ker$N=Ozaki$B=Ea
	defb 073h,074h,077h,06fh,06fh,064h,024h,047h,03dh,048h,061h,06ch,06ch,062h,065h,072h	; 51fd  stwood$G=Hallber
	defb 067h,024h,04ch,03dh,04eh,065h,06ch,073h,06fh,06eh,024h,04ch,03dh,054h,072h,065h	; 520d  g$L=Nelson$L=Tre
	defb 076h,069h,06eh,06fh,024h,042h,03dh,04ch,069h,065h,074h,07ah,06bh,065h,024h,048h	; 521d  vino$B=Lietzke$H
	defb 03dh,047h,072h,065h,065h,06eh,024h,042h,03dh,043h,06ch,061h,06dh,070h,065h,074h	; 522d  =Green$B=Clampet
	defb 074h,024h,044h,03dh,04ch,06fh,076h,065h,020h,049h,049h,049h,024h,052h,03dh,046h	; 523d  t$D=Love III$R=F
	defb 065h,068h,072h,024h,054h,03dh,053h,075h,067h,069h,068h,061h,072h,061h,024h,04bh	; 524d  ehr$T=Sugihara$K
	defb 03dh,046h,065h,072h,067h,075h,073h,024h,042h,03dh,047h,061h,072h,064h,06eh,065h	; 525d  =Fergus$B=Gardne
	defb 072h,024h,042h,03dh,04bh,072h,061h,074h,07ah,065h,072h,074h,024h,047h,03dh,042h	; 526d  r$B=Kratzert$G=B
	defb 075h,072h,06eh,073h,024h,04dh,03dh,04ch,079h,065h,024h,041h,03dh,04dh,069h,06ch	; 527d  urns$M=Lye$A=Mil
	defb 06ch,065h,072h,024h,057h,03dh,042h,06ch,061h,063h,06bh,062h,075h,072h,06eh,024h	; 528d  ler$W=Blackburn$
	defb 052h,03dh,053h,074h,072h,065h,063h,06bh,024h,054h,03dh,043h,03dh,043h,068h,065h	; 529d  R=Streck$T=C=Che
	defb 06eh,024h,04eh,03dh,059h,075h,068h,061h,072h,061h,024h,044h,03dh,046h,072h,06fh	; 52ad  n$N=Yuhara$D=Fro
	defb 073h,074h,024h,046h,03dh,043h,06fh,06eh,06eh,065h,072h,024h,042h,03dh,043h,06ch	; 52bd  st$F=Conner$B=Cl
	defb 061h,061h,072h,024h,044h,03dh,042h,061h,072h,072h,024h,041h,03dh,04eh,06fh,072h	; 52cd  aar$D=Barr$A=Nor
	defb 074h,068h,024h,04ah,03dh,04dh,069h,06ch,06ch,065h,072h,024h,044h,03dh,045h,064h	; 52dd  th$J=Miller$D=Ed
	defb 077h,061h,072h,064h,073h,024h,04ah,03dh,043h,06fh,06ch,062h,065h,072h,074h,024h	; 52ed  wards$J=Colbert$
	defb 042h,03dh,047h,06ch,061h,073h,073h,06fh,06eh,024h,054h,03dh,04fh,07ah,061h,06bh	; 52fd  B=Glasson$T=Ozak
	defb 069h,024h,044h,03dh,053h,074h,06fh,063h,06bh,074h,06fh,06eh,024h,050h,03dh,04dh	; 530d  i$D=Stockton$P=M
	defb 063h,047h,06fh,077h,061h,06eh,024h,04dh,03dh,04dh,063h,043h,075h,06dh,062h,065h	; 531d  cGowan$M=McCumbe
	defb 072h,024h,04ah,03dh,052h,065h,06eh,06eh,065h,072h,024h,052h,03dh,04ch,06fh,068h	; 532d  r$J=Renner$R=Loh
	defb 072h,024h,04dh,03dh,048h,061h,074h,061h,06ch,073h,06bh,079h,024h,046h,03dh,043h	; 533d  r$M=Hatalsky$F=C
	defb 06fh,075h,070h,06ch,065h,073h,024h,04dh,03dh,044h,06fh,06eh,061h,06ch,064h,024h	; 534d  ouples$M=Donald$
	defb 04ch,03dh,052h,06fh,062h,065h,072h,074h,073h,024h	; 535d  L=Roberts$

; ======================================================================
; CODIGO 0x5367..0x5426  (191 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== LOS NOMBRES Y LOS PALOS =====
; ----------------------------------------------------------------------
nombres:		; La pantalla de antes de empezar
	call presenta_dia		;5367   ; la pantalla de los nombres y de los palos
	call pinta_nombres_y_golfista		;536a   ; el del 1 y el del 2
	call pinta_los_handicaps		;536d   ; los de los dos
	call palos_de_salida		;5370   ; los pone y los pinta
	xor a			;5373   ; la primera linea
	ld (0cc77h),a		;5374   ; 0xCC77 opcion del menu
	ld (0d5f1h),a		;5377   ; empieza en SKIP
	call senala_linea		;537a   ; con el boton rojo
	call 00156h		;537d   ; BIOS KILBUF - Clears keyboard buffer | KILBUF
nombres_tecla:		; Arriba, abajo o el boton
	ld hl,nombres_tecla		;5380
	push hl			;5383
	call tecla_o_mando		;5384   ; solo cuando cambia. 0A es la tecla F1
	cp 001h		;5387   ; ¿arriba?
	jr z,nombres_sube		;5389   ; a la linea de antes
	cp 005h		;538b   ; ¿abajo?
	jr z,nombres_baja		;538d   ; a la linea siguiente
	and a			;538f   ; ¿nada?
	jp nz,nombres_boton		;5390   ; entra en esa linea
	pop hl			;5393
	jr nombres_tecla		;5394   ; arriba, abajo o el boton
tecla_o_mando:		; Solo cuando cambia. 0A es la tecla F1
	push bc			;5396
	call 08019h		;5397   ; b00 k_mando: lo que se pulsa
	jr nz,tecla_o_mando_53A9		;539a
	ld a,006h		;539c   ; la fila 6
	call 00141h		;539e   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix | SNSMAT
	bit 5,a		;53a1   ; la fila 6, bit 5: F1
	ld a,000h		;53a3
	jr nz,tecla_o_mando_53A9		;53a5
	ld a,00ah		;53a7
tecla_o_mando_53A9:
	ld c,a			;53a9
	ld a,(0cc78h)		;53aa   ; 0xCC78 la tecla de antes
	cp c			;53ad
	ld a,c			;53ae
	ld (0cc78h),a		;53af   ; 0xCC78 la tecla de antes
	pop bc			;53b2
	ret nz			;53b3
	xor a			;53b4
	ret			;53b5
nombres_baja:		; A la linea siguiente
	call quita_senal		;53b6   ; con el boton azul
	ld a,(0cc77h)		;53b9   ; 0xCC77 opcion del menu
	inc a			;53bc
	ld hl,0d31fh		;53bd   ; con el ordenador hay una linea menos
	inc (hl)			;53c0
	dec (hl)			;53c1
	ld l,004h		;53c2   ; cuatro lineas
	jr nz,nombres_baja_53D0		;53c4
	push hl			;53c6
	ld hl,0c0dch		;53c7   ; 0xC0DC jugadores y nivel: el bit 0, dos jugadores; el resto, el nivel
	bit 0,(hl)		;53ca   ; y con dos jugadores, cinco
	pop hl			;53cc
	jr z,nombres_baja_53D0		;53cd
	inc l			;53cf
nombres_baja_53D0:
	cp l			;53d0
	jr c,nombres_baja_53D4		;53d1
	xor a			;53d3
nombres_baja_53D4:
	ld hl,0d326h		;53d4   ; 0xD326 el dia del torneo
	dec (hl)			;53d7
	inc (hl)			;53d8
	jr z,nombres_baja_53E5		;53d9
	cp 001h		;53db
	jr nz,nombres_baja_53E0		;53dd
	inc a			;53df
nombres_baja_53E0:
	cp 002h		;53e0
	jr nz,nombres_baja_53E5		;53e2
	inc a			;53e4
nombres_baja_53E5:
	ld (0cc77h),a		;53e5   ; 0xCC77 opcion del menu
	jp senala_linea		;53e8   ; con el boton rojo
nombres_sube:		; A la linea de antes
	call quita_senal		;53eb   ; con el boton azul
	ld a,(0cc77h)		;53ee   ; 0xCC77 opcion del menu
	dec a			;53f1
	jp p,nombres_sube_5408		;53f2
	ld a,003h		;53f5   ; la ultima
	ld hl,0d31fh		;53f7   ; 0xD31F contra el ordenador
	inc (hl)			;53fa
	dec (hl)			;53fb
	jr nz,nombres_sube_5408		;53fc
	push hl			;53fe
	ld hl,0c0dch		;53ff   ; 0xC0DC jugadores y nivel: el bit 0, dos jugadores; el resto, el nivel
	bit 0,(hl)		;5402
	pop hl			;5404
	jr z,nombres_sube_5408		;5405
	inc a			;5407
nombres_sube_5408:
	ld hl,0d326h		;5408   ; 0xD326 el dia del torneo
	dec (hl)			;540b
	inc (hl)			;540c
	jr z,nombres_baja_53E5		;540d
	cp 002h		;540f
	jr nz,nombres_sube_5414		;5411
	dec a			;5413
nombres_sube_5414:
	cp 001h		;5414
	jr nz,nombres_baja_53E5		;5416
	dec a			;5418
	jr nombres_baja_53E5		;5419
nombres_boton:		; Entra en esa linea
	ld a,(0cc77h)		;541b   ; 0xCC77 opcion del menu
	ld hl,05426h		;541e
	call palabra_de_tabla		;5421   ; DE = la palabra A de la tabla HL
	ex de,hl			;5424
	jp (hl)			;5425

; ----------------------------------------------------------------------
; DATOS t_nombres: Lo que hace cada linea
;   0x5426..0x5430  (10 bytes)
DATA_t_nombres:
	defb 030h,054h,054h,054h,0ddh,054h,048h,055h,057h,055h	; 5426  0TTT.THUWU

; ======================================================================
; CODIGO 0x5430..0x561f  (495 bytes)
; ======================================================================


nombres_acaba:		; Y cada uno empieza con el primer palo que lleve
	ld a,(0cc78h)		;5430   ; 0xCC78 la tecla de antes
	inc a			;5433
	ret nz			;5434
	pop hl			;5435
	ld a,0ffh		;5436   ; 0: elegido
	ld hl,0d5fbh		;5438   ; 0xD5FB los palos que lleva el 1
	ld de,0c0deh		;543b   ; 0xC0DE el palo del 1
	call primer_palo_de		;543e   ; el primero que no sea 0
	ld hl,0d60dh		;5441   ; 0xD60D los palos que lleva el 2
primer_palo_de:		; El primero que no sea 0
	ld c,000h		;5444
	ld a,0ffh		;5446
primer_palo_de_5448:
	cp (hl)			;5448
	jr z,primer_palo_de_544F		;5449
	inc hl			;544b
	inc c			;544c
	jr primer_palo_de_5448		;544d
primer_palo_de_544F:
	ex de,hl			;544f
	ld (hl),c			;5450
	inc hl			;5451
	ex de,hl			;5452
	ret			;5453
escribe_nombre_1:		; Y luego su handicap
	call 00156h		;5454   ; BIOS KILBUF - Clears keyboard buffer | KILBUF
	ld hl,00a09h		;5457
	call borra_nombre		;545a   ; catorce blancos
	call pon_recuadro		;545d   ; el cursor
	ld de,0ffffh		;5460
	ld (0c43ah),hl		;5463   ; 0xC43A donde se despliega una pantalla o un dibujo
	ld hl,0d07dh		;5466   ; 0xD07D nombre del 1
	ld (0c43ch),hl		;5469
	ld a,00dh		;546c   ; trece letras
	ld (0d0aeh),a		;546e   ; 0xD0AE lo que ha sacado en el hoyo
escribe_nombre_1_5471:
	call 0009fh		;5471   ; BIOS CHGET - One character input (waiting) | CHGET
	call letra_de_nombre		;5474   ; letras, cifras, el blanco, el punto y el apostrofo
	jr c,escribe_nombre_1_547B		;5477
	jr escribe_nombre_1_5471		;5479
escribe_nombre_1_547B:
	ld de,0d0abh		;547b   ; 0xD0AB handicap del 1
	ld hl,00a1ah		;547e
escribe_handicap:		; En PRO no hay
	ld a,(0c0dch)		;5481   ; 0xC0DC jugadores y nivel: el bit 0, dos jugadores; el resto, el nivel
	cp 004h		;5484   ; ¿PRO?
	jp nc,nombres_baja		;5486   ; a la linea siguiente
	ld a,(0d07bh)		;5489   ; 0xD07B juego: 0 por golpes, 1 por hoyos, 2 a 5 torneo de 1 a 4 dias
	dec a			;548c   ; ni en match play
	jp z,nombres_baja		;548d   ; a la linea siguiente
	push hl			;5490
	push de			;5491
	push hl			;5492
	ld a,020h		;5493
	call 08013h		;5495   ; b00 k_casilla: una casilla de la hoja
	inc l			;5498
	call 08013h		;5499   ; b00 k_casilla: una casilla de la hoja
	call 00156h		;549c   ; BIOS KILBUF - Clears keyboard buffer | KILBUF
	pop hl			;549f
	call pon_recuadro		;54a0   ; el cursor
	ld de,0ffffh		;54a3
	ld (0c43ah),hl		;54a6   ; 0xC43A donde se despliega una pantalla o un dibujo
	ld hl,0c43eh		;54a9   ; lo que se escriba, aqui
	ld (0c43ch),hl		;54ac
	ld a,001h		;54af   ; dos cifras
	ld (0d0aeh),a		;54b1   ; 0xD0AE lo que ha sacado en el hoyo
escribe_handicap_54B4:
	call 0009fh		;54b4   ; BIOS CHGET - One character input (waiting) | CHGET
	call letra_de_numero		;54b7   ; solo cifras
	jr c,escribe_handicap_54BE		;54ba
	jr escribe_handicap_54B4		;54bc
escribe_handicap_54BE:
	ld hl,0c43eh		;54be
	call a_numero		;54c1   ; HL = lo escrito
	ld a,l			;54c4
	ld hl,0d07bh		;54c5   ; 0xD07B juego: 0 por golpes, 1 por hoyos, 2 a 5 torneo de 1 a 4 dias
	dec (hl)			;54c8
	ld c,024h		;54c9   ; 36
	jr nz,escribe_handicap_tope		;54cb   ; 36 como mucho, o 18 si es por hoyos
	ld c,012h		;54cd   ; 18
escribe_handicap_tope:		; 36 como mucho, o 18 si es por hoyos
	inc (hl)			;54cf
	cp c			;54d0
	jr c,escribe_handicap_tope_54D4		;54d1
	ld a,c			;54d3
escribe_handicap_tope_54D4:
	pop hl			;54d4
	ld (hl),a			;54d5
	pop hl			;54d6
	call dos_cifras		;54d7   ; hasta 99, sin el cero de delante
	jp nombres_baja		;54da   ; a la linea siguiente
escribe_nombre_2:		; O que golfista lleva el ordenador
	ld a,(0c0dch)		;54dd   ; 0xC0DC jugadores y nivel: el bit 0, dos jugadores; el resto, el nivel
	rrca			;54e0   ; acarreo si juegan dos
	jr c,elige_golfista_54FB		;54e1
elige_golfista:		; Contra el ordenador: izquierda y derecha pasan por los cien
	call tecla_o_mando		;54e3   ; solo cuando cambia. 0A es la tecla F1
	ld hl,elige_golfista		;54e6
	push hl			;54e9
	cp 003h		;54ea   ; ¿derecha?
	jr z,golfista_siguiente		;54ec   ; despues del ultimo, el primero
	cp 007h		;54ee   ; ¿izquierda?
	jr z,golfista_anterior		;54f0   ; antes del primero, el ultimo
	pop hl			;54f2
	cp 001h		;54f3   ; ¿arriba?
	ret z			;54f5
	cp 005h		;54f6   ; ¿abajo?
	ret z			;54f8
	jr elige_golfista		;54f9   ; contra el ordenador
elige_golfista_54FB:
	call 00156h		;54fb   ; BIOS KILBUF - Clears keyboard buffer | KILBUF
	ld hl,00b09h		;54fe
	call borra_nombre		;5501   ; catorce blancos
	call pon_recuadro		;5504   ; el cursor
	ld de,0ffffh		;5507
	ld (0c43ah),hl		;550a   ; 0xC43A donde se despliega una pantalla o un dibujo
	ld hl,0d08ch		;550d   ; 0xD08C nombre del 2
	ld (0c43ch),hl		;5510
	ld a,00dh		;5513   ; trece letras
	ld (0d0aeh),a		;5515   ; 0xD0AE lo que ha sacado en el hoyo
elige_golfista_5518:
	call 0009fh		;5518   ; BIOS CHGET - One character input (waiting) | CHGET
	call letra_de_nombre		;551b   ; letras, cifras, el blanco, el punto y el apostrofo
	jr c,elige_golfista_5522		;551e
	jr elige_golfista_5518		;5520
elige_golfista_5522:
	ld de,0d0ach		;5522   ; 0xD0AC handicap del 2
	ld hl,00b1ah		;5525
	jp escribe_handicap		;5528   ; en PRO no hay
golfista_siguiente:		; Despues del ultimo, el primero
	ld a,(0d17fh)		;552b   ; 0xD17F que golfista lleva el ordenador
	inc a			;552e
golfista_siguiente_552F:
	ld (0d17fh),a		;552f   ; 0xD17F que golfista lleva el ordenador
	cp 064h		;5532   ; cien
	jp c,pinta_nombre_del_ordenador		;5534   ; el que se haya elegido
	xor a			;5537
	jr golfista_siguiente_552F		;5538
golfista_anterior:		; Antes del primero, el ultimo
	ld a,(0d17fh)		;553a   ; 0xD17F que golfista lleva el ordenador
golfista_anterior_553D:
	dec a			;553d
	ld (0d17fh),a		;553e   ; 0xD17F que golfista lleva el ordenador
	jp p,pinta_nombre_del_ordenador		;5541   ; el que se haya elegido
	ld a,064h		;5544
	jr golfista_anterior_553D		;5546
palos_1:		; La bolsa del 1
	ld de,0d5fbh		;5548   ; 0xD5FB los palos que lleva el 1
	ld hl,01109h		;554b
	call pon_recuadro		;554e   ; el cursor
	call elige_palos		;5551   ; izquierda, derecha y el boton
	jp nombres_baja		;5554   ; a la linea siguiente
palos_2:		; La bolsa del 2
	ld de,0d60dh		;5557   ; 0xD60D los palos que lleva el 2
	ld hl,01209h		;555a
	call pon_recuadro		;555d   ; el cursor
	call elige_palos		;5560   ; izquierda, derecha y el boton
	jp nombres_baja		;5563   ; a la linea siguiente
elige_palos:		; Izquierda, derecha y el boton
	push hl			;5566
	call 00156h		;5567   ; BIOS KILBUF - Clears keyboard buffer | KILBUF
	pop hl			;556a
	xor a			;556b
	ld (0d0aeh),a		;556c   ; 0xD0AE lo que ha sacado en el hoyo
elige_palos_tecla:		; Hasta que se salga por arriba o por abajo
	ld bc,elige_palos_tecla		;556f
	call tecla_o_mando		;5572   ; solo cuando cambia. 0A es la tecla F1
	cp 001h		;5575   ; ¿arriba?
	jp z,quita_recuadro		;5577   ; el cursor, fuera
	cp 005h		;557a   ; ¿abajo?
	jp z,quita_recuadro		;557c   ; el cursor, fuera
	push bc			;557f
	cp 003h		;5580   ; ¿derecha?
	jr z,palo_siguiente		;5582   ; despues del ultimo, el primero
	cp 007h		;5584   ; ¿izquierda?
	jr z,palo_anterior		;5586   ; antes del primero, el ultimo
	inc a			;5588
	jr z,quita_o_pone_palo		;5589   ; trece, que con el putter hacen los catorce del reglamento
	inc a			;558b
	jr z,quita_o_pone_palo		;558c   ; trece, que con el putter hacen los catorce del reglamento
	ret			;558e
palo_siguiente:		; Despues del ultimo, el primero
	ld a,(0d0aeh)		;558f   ; 0xD0AE lo que ha sacado en el hoyo
	inc l			;5592
	inc a			;5593
	cp 011h		;5594   ; diecisiete palos
	jr c,palo_siguiente_559B		;5596
	xor a			;5598
	ld l,009h		;5599
palo_siguiente_559B:
	ld (0d0aeh),a		;559b   ; 0xD0AE lo que ha sacado en el hoyo
	jp pon_recuadro		;559e   ; el cursor
palo_anterior:		; Antes del primero, el ultimo
	ld a,(0d0aeh)		;55a1   ; 0xD0AE lo que ha sacado en el hoyo
	dec l			;55a4
	dec a			;55a5
	jp p,palo_siguiente_559B		;55a6
	ld a,010h		;55a9   ; el ultimo
	ld l,019h		;55ab
	jr palo_siguiente_559B		;55ad
quita_o_pone_palo:		; Trece, que con el putter hacen los catorce del reglamento
	push de			;55af
	push hl			;55b0
	ex de,hl			;55b1
	push hl			;55b2
	ld a,(0d0aeh)		;55b3   ; 0xD0AE lo que ha sacado en el hoyo
	call a_en_de		;55b6   ; con signo
	add hl,de			;55b9
	ld a,(hl)			;55ba
	ex de,hl			;55bb
	pop hl			;55bc
	and a			;55bd
	ld a,05ch		;55be   ; azul: no va
	ld c,000h		;55c0
	jr nz,quita_o_pone_palo_55DD		;55c2   ; cuenta los que hay
	ld bc,01100h		;55c4   ; los 17
	xor a			;55c7
quita_o_pone_palo_55C8:
	ld a,(hl)			;55c8
	inc hl			;55c9
	and a			;55ca
	jr z,quita_o_pone_palo_55CE		;55cb
	inc c			;55cd
quita_o_pone_palo_55CE:
	djnz quita_o_pone_palo_55C8		;55ce   ; ya son trece: no cabe otro
	ld a,00ch		;55d0
	cp c			;55d2
	ld a,05dh		;55d3   ; rojo: va
	ld c,0ffh		;55d5
	jr nc,quita_o_pone_palo_55DD		;55d7
	ld a,05ch		;55d9
	ld c,000h		;55db
quita_o_pone_palo_55DD:
	ex de,hl			;55dd
	ld (hl),c			;55de
	ex de,hl			;55df
	pop hl			;55e0
	call quita_recuadro		;55e1   ; el cursor, fuera
	call 08013h		;55e4   ; b00 k_casilla: una casilla de la hoja
	call pon_recuadro		;55e7   ; el cursor
	pop de			;55ea
	ret			;55eb
palos_de_salida:		; Los pone y los pinta
	ld hl,0561fh		;55ec
	ld de,0d5fbh		;55ef   ; 0xD5FB los palos que lleva el 1
	ld bc,00024h		;55f2   ; las dos bolsas
	ldir		;55f5   ; copiado
	ld hl,01109h		;55f7
	ld de,0d5fbh		;55fa   ; 0xD5FB los palos que lleva el 1
	ld b,011h		;55fd   ; 17
palos_de_salida_55FF:
	call pinta_palo_elegido		;55ff   ; rojo si va y azul si no
	djnz palos_de_salida_55FF		;5602
	ld hl,01209h		;5604
	ld de,0d60dh		;5607   ; 0xD60D los palos que lleva el 2
	ld b,011h		;560a
palos_de_salida_560C:
	call pinta_palo_elegido		;560c   ; rojo si va y azul si no
	djnz palos_de_salida_560C		;560f
	ret			;5611
pinta_palo_elegido:		; Rojo si va y azul si no
	ld a,(de)			;5612
	inc de			;5613
	and a			;5614
	ld a,05ch		;5615   ; azul
	jr z,pinta_palo_elegido_561A		;5617
	inc a			;5619
pinta_palo_elegido_561A:
	call 08013h		;561a   ; b00 k_casilla: una casilla de la hoja
	inc l			;561d
	ret			;561e

; ----------------------------------------------------------------------
; DATOS t_palos_de_salida: Los que se llevan de salida: todos menos cuatro. 17
;   y el putter, dos veces
;   0x561f..0x5643  (36 bytes)
DATA_t_palos_de_salida:
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 561f  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 562f  ................
	defb 0ffh,0ffh,0ffh,0ffh	; 563f

; ======================================================================
; CODIGO 0x5643..0x5658  (21 bytes)
; ======================================================================


senala_linea:		; Con el boton rojo
	ld a,05dh		;5643   ; rojo
senala_linea_con:		; En la linea en la que se esta
	push af			;5645
	ld a,(0cc77h)		;5646   ; 0xCC77 opcion del menu
	ld hl,05658h		;5649
	call palabra_de_tabla		;564c   ; DE = la palabra A de la tabla HL
	ex de,hl			;564f
	pop af			;5650
	jp 08013h		;5651   ; b00 k_casilla: una casilla de la hoja
quita_senal:		; Con el boton azul
	ld a,05ch		;5654   ; azul
	jr senala_linea_con		;5656   ; en la linea en la que se esta

; ----------------------------------------------------------------------
; DATOS t_sitios_lineas: Fila y columna de cada linea
;   0x5658..0x5662  (10 bytes)
DATA_t_sitios_lineas:
	defb 004h,006h,004h,00ah,004h,00bh,004h,011h,004h,012h	; 5658  ..........

; ======================================================================
; CODIGO 0x5662..0x5789  (295 bytes)
; ======================================================================


pinta_los_handicaps:		; Los de los dos
	ld hl,00a1ah		;5662
	ld a,(0d0abh)		;5665   ; 0xD0AB handicap del 1
	call dos_cifras		;5668   ; hasta 99, sin el cero de delante
	ld a,(0d0ach)		;566b   ; 0xD0AC handicap del 2
	ld hl,00b1ah		;566e
	jp dos_cifras		;5671   ; hasta 99, sin el cero de delante
pinta_nombres_y_golfista:		; El del 1 y el del 2
	ld de,0d07dh		;5674   ; 0xD07D nombre del 1
	ld hl,00a09h		;5677
	call texto		;567a   ; DE
	ld de,0d08ch		;567d   ; 0xD08C nombre del 2
	ld a,(0c0dch)		;5680   ; 0xC0DC jugadores y nivel: el bit 0, dos jugadores; el resto, el nivel
	rrca			;5683   ; acarreo si juegan dos
	jr c,pinta_nombre_del_ordenador_56A1		;5684
pinta_nombre_del_ordenador:		; El que se haya elegido
	ld hl,00b09h		;5686
	call borra_nombre		;5689   ; catorce blancos
	ld a,(0d17fh)		;568c   ; 0xD17F que golfista lleva el ordenador
	call nombre_de		;568f   ; DE = el nombre
	ld hl,0d08ch		;5692   ; 0xD08C nombre del 2
	push hl			;5695
pinta_nombre_del_ordenador_5696:
	ld a,(de)			;5696
	cp 024h		;5697
	ld (hl),a			;5699
	jr z,pinta_nombre_del_ordenador_56A0		;569a
	inc de			;569c
	inc hl			;569d
	jr pinta_nombre_del_ordenador_5696		;569e
pinta_nombre_del_ordenador_56A0:
	pop de			;56a0
pinta_nombre_del_ordenador_56A1:
	ld hl,00b09h		;56a1
	jp texto		;56a4   ; DE
borra_nombre:		; Catorce blancos
	push hl			;56a7
	ld b,00eh		;56a8   ; catorce
	ld a,020h		;56aa
borra_nombre_56AC:
	call 08013h		;56ac   ; b00 k_casilla: una casilla de la hoja
	inc l			;56af
	djnz borra_nombre_56AC		;56b0
	pop hl			;56b2
	ret			;56b3
letra_de_nombre:		; Letras, cifras, el blanco, el punto y el apostrofo
	cp 020h		;56b4   ; el blanco?
	jr z,mete_letra		;56b6   ; si cabe
	cp 02eh		;56b8   ; el punto?
	jr z,mete_punto		;56ba   ; con el dibujo del punto
	cp 027h		;56bc   ; el apostrofo?
	jr z,mete_apostrofo		;56be   ; con el dibujo del apostrofo
	ld bc,0415ah		;56c0   ; de la A a la Z
	call entre_b_y_c		;56c3   ; z si esta entre los dos
	jr z,mete_letra		;56c6   ; si cabe
	ld bc,0617ah		;56c8   ; de la a a la z
	call entre_b_y_c		;56cb   ; z si esta entre los dos
	jr z,mete_letra		;56ce   ; si cabe
letra_de_numero:		; Solo cifras
	ld bc,03039h		;56d0   ; del 0 al 9
	call entre_b_y_c		;56d3   ; z si esta entre los dos
	jr z,mete_letra		;56d6   ; si cabe
	cp 00dh		;56d8   ; RETURN
	jr z,acaba_de_escribir		;56da   ; con acarreo
	cp 008h		;56dc   ; BS
	jr z,borra_letra		;56de   ; la ultima
	and a			;56e0
	ret			;56e1
borra_letra:		; La ultima
	ld a,d			;56e2
	and e			;56e3
	inc a			;56e4
	ret z			;56e5
	ld a,020h		;56e6   ; un blanco
	ld hl,(0c43ah)		;56e8   ; 0xC43A donde se despliega una pantalla o un dibujo
	add hl,de			;56eb
	call quita_recuadro		;56ec   ; el cursor, fuera
	call 08013h		;56ef   ; b00 k_casilla: una casilla de la hoja
	call pon_recuadro		;56f2   ; el cursor
	ld hl,(0c43ch)		;56f5
	add hl,de			;56f8
	ld (hl),024h		;56f9   ; y acaba ahi
	dec de			;56fb
	ret			;56fc
acaba_de_escribir:		; Con acarreo
	call quita_recuadro		;56fd   ; el cursor, fuera
	ld a,0ffh		;5700
	and a			;5702
	scf			;5703
	ret			;5704
mete_letra:		; Si cabe
	inc de			;5705
	ld hl,(0d0aeh)		;5706   ; 0xD0AE lo que ha sacado en el hoyo
	ld h,000h		;5709
	and a			;570b
	sbc hl,de		;570c   ; cabe?
	jr nc,mete_letra_5716		;570e
	ld de,(0d0aeh)		;5710   ; 0xD0AE lo que ha sacado en el hoyo
	ld d,000h		;5714
mete_letra_5716:
	ld hl,(0c43ah)		;5716   ; 0xC43A donde se despliega una pantalla o un dibujo
	add hl,de			;5719
	call quita_recuadro		;571a   ; el cursor, fuera
	call 08013h		;571d   ; b00 k_casilla: una casilla de la hoja
	call pon_recuadro		;5720   ; el cursor
	ld hl,(0c43ch)		;5723
	add hl,de			;5726
	ld (hl),a			;5727
	inc hl			;5728
	ld (hl),024h		;5729   ; y acaba ahi
	and a			;572b
	ret			;572c
mete_punto:		; Con el dibujo del punto
	ld a,03dh		;572d
	jr mete_letra		;572f   ; si cabe
mete_apostrofo:		; Con el dibujo del apostrofo
	ld a,05bh		;5731
	jr mete_letra		;5733   ; si cabe
entre_b_y_c:		; Z si esta entre los dos
	cp b			;5735
	ret c			;5736
	inc c			;5737
	cp c			;5738
	ret nc			;5739
	ld b,a			;573a
	xor a			;573b
	ld a,b			;573c
	ret			;573d
a_numero:		; HL = lo escrito
	push hl			;573e
	ld hl,00000h		;573f
	pop bc			;5742
a_numero_5743:
	ld a,(bc)			;5743
	cp 024h		;5744   ; un $ acaba el texto
	ret z			;5746
	inc bc			;5747
	call cifra		;5748   ; acarreo si no lo es
	ret c			;574b
	call por_diez		;574c   ; HL x 10
	call a_en_de		;574f   ; con signo
	add hl,de			;5752   ; y suma la cifra
	jr a_numero_5743		;5753
cifra:		; Acarreo si no lo es
	cp 03ah		;5755
	jr nc,cifra_575F		;5757
	cp 030h		;5759
	ret c			;575b
	sub 030h		;575c
	ret			;575e
cifra_575F:
	scf			;575f   ; no es una cifra
	ret			;5760
por_diez:		; HL x 10
	add hl,hl			;5761
	ld d,h			;5762
	ld e,l			;5763
	add hl,hl			;5764   ; x2
	add hl,hl			;5765   ; x4
	add hl,de			;5766
	ret			;5767
a_en_de:		; Con signo
	ld e,a			;5768
	ld d,000h		;5769
	and a			;576b
	ret p			;576c
	dec d			;576d
	ret			;576e
pon_recuadro:		; El cursor
	push af			;576f
	push hl			;5770
	sla l		;5771
	sla l		;5773
	sla l		;5775
	sla h		;5777
	sla h		;5779
	sla h		;577b
	call 0802bh		;577d   ; b00 k_pon_mira: el recuadro de elegir
	pop hl			;5780
	pop af			;5781
	ret			;5782
quita_recuadro:		; El cursor, fuera
	push af			;5783
	call 0802eh		;5784   ; b00 k_quita_mira: y quitarlo
	pop af			;5787
	ret			;5788

; ----------------------------------------------------------------------
; DATOS p_clasificacion: La pantalla de la clasificacion, comprimida (manera
;   0)
;   0x5789..0x5864  (219 bytes)
DATA_p_clasificacion:
	defb 001h,0c0h,040h,000h,001h,059h,002h,003h,000h,000h,021h,021h,094h,08fh,095h,092h	; 5789  ..@..Y....!!....
	defb 08eh,081h,08dh,085h,08eh,094h,021h,092h,081h,08eh,08bh,089h,08eh,087h,042h,021h	; 5799  ......!.......B!
	defb 084h,081h,099h,021h,021h,000h,000h,00ah,059h,00bh,00ch,000h,000h,012h,0a0h,0a1h	; 57a9  ...!!...Y.......
	defb 0a2h,040h,09ch,0a3h,0a4h,0a5h,0a6h,0a7h,043h,09ch,0a8h,0a9h,0aah,0abh,0ach,0adh	; 57b9  .@......C.......
	defb 0aeh,0afh,09dh,09eh,09fh,013h,000h,000h,007h,059h,008h,009h,000h,000h,010h,059h	; 57c9  .........Y.....Y
	defb 020h,011h,000h,000h,010h,059h,020h,011h,000h,000h,010h,059h,020h,011h,000h,000h	; 57d9   ....Y ....Y ...
	defb 010h,059h,020h,011h,000h,000h,010h,059h,020h,011h,000h,000h,010h,059h,020h,011h	; 57e9  .Y ....Y ....Y .
	defb 000h,000h,010h,059h,020h,011h,000h,000h,010h,059h,020h,011h,000h,000h,010h,059h	; 57f9  ...Y ....Y ....Y
	defb 020h,011h,000h,000h,010h,059h,020h,011h,000h,000h,010h,059h,020h,011h,000h,000h	; 5809   ....Y ....Y ...
	defb 010h,059h,020h,011h,000h,000h,010h,059h,020h,011h,000h,000h,010h,059h,020h,011h	; 5819  .Y ....Y ....Y .
	defb 000h,000h,010h,059h,020h,011h,000h,000h,00dh,055h,00eh,022h,00eh,00eh,023h,00fh	; 5829  ...Y ....U."..#.
	defb 000h,000h,052h,021h,088h,083h,090h,021h,024h,025h,026h,027h,021h,000h,000h,021h	; 5839  ..R!...!$%&'!..!
	defb 021h,08ch,085h,096h,085h,08ch,080h,04eh,021h,028h,029h,02ah,02bh,021h,000h,000h	; 5849  !......N!()*+!..
	defb 004h,055h,005h,02ch,02dh,02eh,02fh,006h,000h,040h,040h	; 5859  .U.,-./..@@

; ----------------------------------------------------------------------
; DATOS p_tarjeta: La tarjeta, comprimida
;   0x5864..0x59cc  (360 bytes)
DATA_p_tarjeta:
	defb 000h,0e0h,0e0h,000h,001h,0e5h,002h,0e7h,002h,0e0h,001h,0e5h,002h,003h,000h,000h	; 5864  ................
	defb 021h,021h,0bdh,088h,081h,08ch,021h,083h,08fh,095h,08eh,094h,092h,099h,021h,083h	; 5874  !!....!.......!.
	defb 08ch,095h,082h,0bdh,0e2h,021h,0e6h,021h,000h,000h,021h,00ah,0e4h,00bh,0e6h,00bh	; 5884  .....!.!..!.....
	defb 00ch,00ah,0e6h,00bh,0e4h,00bh,00ch,021h,000h,000h,021h,010h,0b0h,0b1h,0b4h,0b5h	; 5894  .......!..!.....
	defb 0b6h,0b7h,0b8h,0b9h,09ch,0bah,0bbh,0bch,011h,010h,0b2h,0b3h,0b4h,0b5h,0b6h,0b7h	; 58a4  ................
	defb 0b8h,0b9h,09ch,0bah,0bbh,0bch,011h,021h,000h,000h,021h,007h,0e4h,008h,0e6h,008h	; 58b4  .......!..!.....
	defb 009h,007h,0e6h,008h,0e4h,008h,009h,021h,000h,000h,021h,010h,0e4h,020h,0e6h,020h	; 58c4  .......!..!.. .
	defb 011h,010h,0e6h,020h,0e4h,020h,011h,021h,000h,0e0h,014h,0e0h,015h,0e0h,016h,0e0h	; 58d4  ... . .!........
	defb 017h,0e0h,014h,0e0h,015h,0e0h,016h,0e0h,017h,0e0h,014h,0e0h,015h,0e0h,016h,0e0h	; 58e4  ................
	defb 017h,0e0h,014h,0e0h,015h,0e0h,016h,0e0h,017h,0e0h,014h,0e0h,015h,0e0h,016h,0e0h	; 58f4  ................
	defb 017h,0e0h,014h,0e0h,015h,0e0h,016h,0e0h,017h,0e0h,014h,0e0h,015h,0e0h,016h,0e0h	; 5904  ................
	defb 017h,0e0h,014h,0e0h,015h,0e0h,016h,0e0h,017h,0e0h,010h,0e0h,011h,0e0h,012h,0e0h	; 5914  ................
	defb 013h,000h,021h,010h,020h,04fh,055h,054h,060h,0e2h,020h,060h,0e2h,020h,011h,010h	; 5924  ..!. OUT`. `. ..
	defb 020h,049h,04eh,020h,060h,020h,020h,020h,060h,0e2h,020h,011h,021h,000h,000h,021h	; 5934   IN `   `. .!..!
	defb 00dh,0e4h,00eh,0e6h,00eh,00fh,0e0h,012h,0e0h,013h,0e0h,008h,0e0h,009h,010h,020h	; 5944  ...............
	defb 03eh,03fh,020h,060h,020h,020h,0e0h,03fh,000h,021h,010h,031h,060h,0e2h,020h,0e0h	; 5954  >? `  .?.!.1`. .
	defb 015h,010h,0c4h,0c5h,0c6h,0c7h,060h,020h,020h,0e0h,03fh,000h,021h,010h,032h,060h	; 5964  ......`  .?.!.2`
	defb 0e2h,020h,0e0h,015h,010h,0e3h,020h,060h,020h,020h,0e0h,03fh,0e0h,040h,0e0h,041h	; 5974  . .... `  .?.@.A
	defb 00dh,0e6h,00eh,00eh,022h,00eh,00eh,023h,00fh,021h,000h,000h,021h,021h,083h,08fh	; 5984  ...."..#.!..!!..
	defb 095h,092h,093h,085h,080h,0e5h,021h,0e7h,021h,021h,024h,025h,026h,027h,021h,021h	; 5994  ......!.!!$%&'!!
	defb 000h,000h,021h,021h,08ch,085h,096h,085h,08ch,080h,0e6h,021h,0e0h,056h,021h,028h	; 59a4  ..!!.......!.V!(
	defb 029h,02ah,02bh,021h,021h,000h,000h,004h,0e5h,005h,0e7h,005h,0e0h,05dh,005h,02ch	; 59b4  )*+!!........].,
	defb 02dh,02eh,02fh,005h,006h,000h,0e0h,0ffh	; 59c4  -./.....

; ----------------------------------------------------------------------
; DATOS p_nombres: La de los nombres y los palos, comprimida
;   0x59cc..0x5b58  (396 bytes)
DATA_p_nombres:
	defb 001h,0f0h,0a0h,000h,001h,0afh,002h,0a7h,002h,003h,000h,000h,021h,021h,0afh,0bdh	; 59cc  ............!!..
	defb 0a5h,0bdh,021h,021h,000h,000h,0afh,021h,0a9h,021h,000h,000h,0a0h,021h,087h,081h	; 59dc  ..!!...!.!...!..
	defb 08dh,085h,0abh,021h,0dah,0dbh,0dch,0ddh,0deh,0dfh,0a0h,021h,000h,000h,021h,021h	; 59ec  ...!.......!..!!
	defb 00ah,0abh,00bh,00ch,0a0h,021h,0e0h,0e1h,0e4h,0e5h,0e8h,0e9h,0a0h,021h,000h,000h	; 59fc  .....!.......!..
	defb 021h,021h,010h,05ch,0aah,020h,011h,0a0h,021h,0e2h,0e3h,0e6h,0e7h,0eah,0ebh,0a0h	; 5a0c  !!.\. ..!.......
	defb 021h,000h,000h,021h,021h,00dh,0abh,00eh,00fh,0a0h,021h,07ch,07dh,07ch,07dh,07ch	; 5a1c  !..!!.....!|}|}|
	defb 07dh,0a0h,021h,000h,000h,0a0h,021h,08eh,081h,08dh,085h,0afh,021h,0a2h,021h,000h	; 5a2c  }.!...!.....!.!.
	defb 000h,021h,021h,00ah,0a1h,00bh,0cbh,0abh,00bh,0cbh,0a1h,00bh,00ch,021h,021h,000h	; 5a3c  .!!..........!!.
	defb 000h,021h,021h,010h,05ch,031h,055h,050h,07bh,0abh,020h,07bh,03eh,03fh,020h,020h	; 5a4c  .!!.\1UP{. {>?
	defb 011h,021h,021h,000h,000h,021h,021h,010h,05ch,032h,055h,050h,07bh,0abh,020h,07bh	; 5a5c  .!!..!!.\2UP{. {
	defb 03eh,03fh,020h,020h,011h,021h,021h,000h,000h,021h,021h,00dh,0a1h,00eh,0cch,0abh	; 5a6c  >?  .!!..!!.....
	defb 00eh,0cch,0a1h,00eh,00fh,021h,021h,000h,000h,0a0h,021h,083h,08ch,095h,082h,0afh	; 5a7c  .....!!...!.....
	defb 021h,0a2h,021h,000h,000h,021h,021h,00ah,0a1h,00bh,0cbh,0afh,00bh,00bh,00ch,021h	; 5a8c  !.!..!!........!
	defb 021h,000h,000h,021h,021h,010h,043h,04ch,055h,042h,07bh,031h,032h,033h,034h,035h	; 5a9c  !..!!.CLUB{12345
	defb 036h,031h,032h,033h,034h,035h,036h,037h,038h,039h,050h,053h,060h,050h,011h,021h	; 5aac  6123456789PS`P.!
	defb 021h,000h,000h,021h,021h,010h,0a1h,020h,07bh,0a3h,01ch,0a6h,049h,057h,057h,060h	; 5abc  !..!!.. {...IWW`
	defb 054h,011h,021h,021h,000h,000h,021h,021h,010h,05ch,031h,055h,050h,07bh,0aeh,05ch	; 5acc  T.!!..!!.\1UP{.\
	defb 060h,05dh,011h,021h,021h,000h,000h,021h,021h,010h,05ch,032h,055h,050h,07bh,0aeh	; 5adc  `].!!..!!.\2UP{.
	defb 05ch,060h,05dh,011h,021h,021h,000h,000h,021h,021h,00dh,0a1h,00eh,0cch,0afh,00eh	; 5aec  \`].!!..!!......
	defb 00eh,00fh,021h,021h,000h,000h,0afh,021h,0a9h,021h,000h,000h,0a0h,021h,08eh,08fh	; 5afc  ..!!...!.!...!..
	defb 094h,085h,0aeh,021h,01eh,021h,021h,01fh,021h,021h,000h,000h,0a0h,021h,088h,081h	; 5b0c  ...!.!!.!!...!..
	defb 08eh,084h,089h,083h,081h,090h,080h,0d0h,09bh,0a7h,021h,024h,025h,026h,027h,021h	; 5b1c  ..........!$%&'!
	defb 021h,000h,000h,0a0h,021h,08eh,095h,08dh,082h,085h,092h,0cdh,0ceh,0cfh,083h,08ch	; 5b2c  !...!...........
	defb 095h,082h,093h,080h,0d1h,09bh,0d1h,0d4h,021h,021h,028h,029h,02ah,02bh,021h,021h	; 5b3c  ........!!()*+!!
	defb 000h,000h,004h,0afh,005h,0a2h,005h,02ch,02dh,02eh,02fh,005h	; 5b4c  .......,-./.

; ----------------------------------------------------------------------
; DATOS relleno_b01_1: Sin usar: todo FF
;   0x5b58..0x6400  (2216 bytes)
DATA_relleno_b01_1:
	defb 006h,000h,0a0h,0a0h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5b58  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5b68  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5b78  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5b88  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5b98  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5ba8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5bb8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5bc8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5bd8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5be8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5bf8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5c08  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5c18  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5c28  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5c38  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5c48  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5c58  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5c68  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5c78  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5c88  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5c98  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5ca8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5cb8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5cc8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5cd8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5ce8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5cf8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5d08  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5d18  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5d28  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5d38  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5d48  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5d58  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5d68  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5d78  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5d88  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5d98  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5da8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5db8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5dc8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5dd8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5de8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5df8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5e08  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5e18  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5e28  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5e38  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5e48  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5e58  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5e68  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5e78  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5e88  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5e98  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5ea8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5eb8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5ec8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5ed8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5ee8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5ef8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5f08  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5f18  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5f28  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5f38  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5f48  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5f58  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5f68  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5f78  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5f88  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5f98  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5fa8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5fb8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5fc8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5fd8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5fe8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5ff8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6008  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6018  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6028  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6038  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6048  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6058  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6068  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6078  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6088  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6098  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 60a8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 60b8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 60c8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 60d8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 60e8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 60f8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6108  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6118  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6128  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6138  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6148  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6158  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6168  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6178  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6188  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6198  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 61a8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 61b8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 61c8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 61d8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 61e8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 61f8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6208  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6218  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6228  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6238  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6248  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6258  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6268  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6278  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6288  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6298  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 62a8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 62b8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 62c8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 62d8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 62e8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 62f8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6308  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6318  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6328  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6338  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6348  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6358  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6368  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6378  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6388  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6398  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 63a8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 63b8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 63c8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 63d8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 63e8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 63f8  ........

; ----------------------------------------------------------------------
; DATOS h_letras_marcador: La hoja 4, comprimida: 32 x 8 casillas, a 0x178. El
;   marcador
;   0x6400..0x797c  (5500 bytes)
DATA_h_letras_marcador:
	defb 094h,094h,0beh,005h,0ffh,0beh,004h,094h,0beh,003h,0ffh,0beh,004h,094h,0beh,005h	; 6400  ................
	defb 0ffh,0beh,003h,094h,0beh,005h,0ffh,0beh,005h,094h,0beh,003h,0ffh,094h,094h,0beh	; 6410  ................
	defb 006h,0ffh,0beh,003h,094h,0beh,005h,0ffh,094h,094h,0beh,007h,0ffh,094h,094h,0beh	; 6420  ................
	defb 005h,0ffh,0beh,003h,094h,0beh,005h,0ffh,0beh,009h,094h,0beh,003h,002h,0beh,011h	; 6430  ................
	defb 094h,04ch,0beh,00bh,002h,018h,07ch,0bfh,0bch,0dch,0bfh,0bch,07ch,018h,0afh,06bh	; 6440  .L....|.....|..k
	defb 0afh,06bh,06bh,000h,06bh,0afh,06bh,0b3h,06bh,000h,06bh,06bh,0afh,06bh,000h,06bh	; 6450  .kk.k.k.k.kk.k.k
	defb 000h,06bh,06bh,0afh,06bh,0b0h,06bh,0b4h,0beh,004h,06bh,0afh,06bh,0afh,06bh,06bh	; 6460  .kk.k.k...k.k.kk
	defb 000h,06bh,0afh,0beh,004h,06bh,0b0h,06bh,0afh,06bh,06bh,000h,06bh,000h,06bh,000h	; 6470  .k...k.k.kk.k.k.
	defb 06bh,06bh,0afh,06bh,0bdh,0bah,04eh,0b1h,0beh,004h,016h,0bdh,0b1h,06bh,0b3h,06bh	; 6480  kk.k..N......k.k
	defb 06bh,0b3h,06bh,06bh,0b4h,06bh,000h,06bh,0bdh,000h,06bh,06bh,000h,06bh,0b0h,06bh	; 6490  k.kk.k.k..kk.k.k
	defb 000h,06bh,0bdh,000h,0beh,006h,06bh,0bdh,0b7h,016h,0afh,088h,088h,016h,0bdh,0bah	; 64a0  .k....k.........
	defb 06bh,0afh,06bh,0b0h,06bh,06bh,0afh,06bh,000h,06bh,000h,06bh,0b4h,0beh,004h,06bh	; 64b0  k.k.kk.k.k.k...k
	defb 0b2h,0beh,003h,06bh,0b2h,06bh,000h,06bh,0afh,06bh,0afh,06bh,06bh,000h,06bh,000h	; 64c0  ...k.k.k.k.kk.k.
	defb 06bh,000h,06bh,06bh,0b3h,06bh,000h,06bh,000h,06bh,0bdh,0b6h,0beh,003h,008h,088h	; 64d0  k.kk.k.k.k......
	defb 0bdh,0bah,06bh,06bh,000h,06bh,06bh,0b1h,06bh,06bh,0afh,06bh,0b6h,0beh,004h,06bh	; 64e0  ..kk.kk.kk.k...k
	defb 0afh,06bh,0b1h,06bh,06bh,000h,06bh,0b0h,06bh,0b2h,06bh,0afh,06bh,06bh,000h,06bh	; 64f0  .k.kk.k.k.k.kk.k
	defb 0afh,0beh,003h,06bh,0bdh,0bdh,0b4h,008h,088h,0bdh,0b8h,06bh,0afh,06bh,0b1h,06bh	; 6500  ...k.......k.k.k
	defb 06bh,0b5h,06bh,06bh,0afh,06bh,0bdh,0bdh,000h,06bh,06bh,0bdh,0bdh,0bdh,0b3h,06bh	; 6510  k.kk.k...kk....k
	defb 0afh,06bh,06bh,000h,06bh,0afh,06bh,0b0h,06bh,0b2h,0beh,004h,06bh,000h,06bh,000h	; 6520  .kk.k.k.k...k.k.
	defb 06bh,06bh,0afh,06bh,000h,0beh,004h,06bh,0afh,06bh,000h,0beh,004h,06bh,0afh,06bh	; 6530  kk.k...k.k...k.k
	defb 000h,06bh,0afh,06bh,06bh,000h,06bh,0b6h,06bh,0afh,06bh,06bh,000h,06bh,000h,06bh	; 6540  .k.kk.k.k.kk.k.k
	defb 000h,06bh,06bh,0afh,06bh,0bdh,0bdh,000h,01eh,0b1h,016h,0b6h,0e4h,0e4h,0beh,005h	; 6550  .kk.k...........
	defb 08fh,0beh,003h,0e4h,0beh,005h,08fh,0e4h,0e4h,0beh,007h,08fh,0e4h,0e4h,0beh,005h	; 6560  ................
	defb 08fh,0beh,006h,0e4h,08fh,08fh,0e4h,0e4h,0beh,006h,08fh,0beh,003h,0e4h,0beh,005h	; 6570  ................
	defb 08fh,0beh,004h,0e4h,0beh,003h,08fh,0beh,004h,0e4h,0beh,005h,08fh,0beh,003h,0e4h	; 6580  ................
	defb 0beh,005h,08fh,0e4h,0e4h,08fh,08fh,0e4h,08fh,0e4h,08fh,08fh,0b0h,0bfh,0bch,0beh	; 6590  ................
	defb 010h,0e4h,064h,04eh,0b1h,0beh,003h,01eh,016h,0b7h,0beh,004h,002h,0beh,008h,028h	; 65a0  ..dN...........(
	defb 0beh,008h,002h,04ch,0beh,003h,070h,094h,0beh,003h,0b8h,0beh,004h,002h,0beh,003h	; 65b0  ...L..p.........
	defb 0ffh,094h,094h,0ffh,0ffh,094h,094h,0beh,005h,0ffh,094h,094h,0beh,003h,0ffh,0beh	; 65c0  ................
	defb 004h,094h,0beh,006h,0ffh,0beh,003h,094h,0beh,006h,0ffh,0beh,004h,094h,0beh,003h	; 65d0  ................
	defb 0ffh,0beh,003h,094h,0beh,006h,0ffh,094h,094h,0beh,028h,002h,0bdh,0b2h,03ch,000h	; 65e0  ..........(...<.
	defb 0e4h,0bdh,06bh,0afh,06bh,06bh,000h,06bh,0b8h,0beh,003h,06bh,0b3h,06bh,06bh,000h	; 65f0  ..k.kk.k...k.kk.
	defb 06bh,0afh,06bh,0b0h,06bh,0b2h,06bh,06bh,000h,06bh,0bdh,0bdh,0bdh,058h,0bfh,0bch	; 6600  k.k.k.kk.k...X..
	defb 0bfh,0bch,090h,090h,0b6h,03ch,0b0h,02ch,0bdh,0bdh,0bbh,06bh,0afh,06bh,06bh,000h	; 6610  .....<.,...k.kk.
	defb 06bh,0b6h,0bfh,0beh,0bfh,0beh,0b1h,0beh,004h,0beh,000h,0beh,005h,0beh,000h,0beh	; 6620  k...............
	defb 004h,0beh,000h,0bfh,0beh,0bfh,0beh,0b0h,0bfh,0beh,0bfh,0beh,0afh,0bfh,0beh,0bfh	; 6630  ................
	defb 0beh,000h,0beh,005h,0beh,0b3h,064h,058h,0bbh,03ch,000h,0e4h,0b8h,06bh,06bh,0bdh	; 6640  ......dX.<...kk.
	defb 0b2h,06bh,06bh,0bdh,0bdh,0afh,0bfh,0beh,0afh,0bfh,0beh,0b0h,0beh,004h,0beh,000h	; 6650  .kk.............
	defb 0beh,003h,0beh,0bch,0bfh,0beh,0bfh,0beh,000h,0bfh,0beh,0b1h,064h,0afh,0e4h,000h	; 6660  ............d...
	defb 02ch,0bah,0e4h,000h,02ch,0b6h,06bh,06bh,0bdh,0b2h,06bh,06bh,0b4h,06bh,06bh,000h	; 6670  ,...,.kk..kk.kk.
	defb 06bh,0b1h,06bh,06bh,0b3h,06bh,06bh,000h,06bh,0bbh,0bfh,0beh,0bfh,0beh,0bdh,0b2h	; 6680  k.kk.kk.k.......
	defb 0bfh,0beh,0bfh,0beh,000h,0bfh,0beh,0b2h,03ch,0b0h,02ch,0b8h,03ch,0b0h,02ch,0bdh	; 6690  ........<.,.<.,.
	defb 0bdh,0b6h,0beh,003h,06bh,0b2h,06bh,06bh,0b3h,06bh,0bdh,000h,0bfh,0beh,0bfh,0beh	; 66a0  ....k.kk.k......
	defb 0bdh,0b2h,0bfh,0beh,0bfh,0beh,000h,0bfh,0beh,0b2h,03ch,000h,0e4h,0bah,03ch,000h	; 66b0  ..........<...<.
	defb 0e4h,0bdh,06bh,0afh,06bh,06bh,000h,06bh,0b1h,0beh,003h,06bh,0b1h,0beh,003h,06bh	; 66c0  ..k.kk.k...k...k
	defb 0bdh,0b4h,06bh,000h,06bh,0b0h,0beh,003h,0beh,000h,0bfh,0beh,0afh,0bfh,0beh,0b0h	; 66d0  ..k.k...........
	defb 0beh,004h,0beh,000h,0beh,003h,0beh,0b0h,0beh,004h,0beh,000h,0bfh,0beh,0bfh,0beh	; 66e0  ................
	defb 000h,0bfh,0beh,0b0h,0bfh,0beh,0bfh,0beh,000h,0bfh,0beh,0b2h,03ch,000h,0e4h,000h	; 66f0  ............<...
	defb 02ch,0bah,0e4h,000h,02ch,0b3h,0beh,003h,08fh,0e4h,0e4h,08fh,08fh,0e4h,0e4h,0beh	; 6700  ,...,...........
	defb 005h,08fh,0e4h,0e4h,0beh,006h,08fh,0e4h,0beh,006h,08fh,0beh,003h,0e4h,0beh,003h	; 6710  ................
	defb 08fh,0beh,005h,0e4h,0beh,003h,08fh,0e4h,0e4h,08fh,08fh,0e4h,0beh,003h,08fh,0e4h	; 6720  ................
	defb 0e4h,08fh,08fh,0e4h,0beh,005h,0beh,000h,0beh,004h,0beh,000h,0beh,005h,0beh,000h	; 6730  ................
	defb 0beh,004h,0beh,000h,0beh,005h,0beh,000h,0beh,004h,0beh,0afh,0beh,005h,0beh,000h	; 6740  ................
	defb 0beh,060h,0ffh,063h,0e0h,063h,0e0h,063h,0e0h,063h,0e0h,0beh,018h,0ffh,0beh,007h	; 6750  .`.c.c.c.c......
	defb 09ch,000h,0beh,007h,09ch,000h,0beh,007h,09ch,000h,0beh,007h,09ch,000h,0beh,007h	; 6760  ................
	defb 09ch,000h,0beh,007h,09ch,000h,0beh,007h,09ch,000h,0beh,007h,09ch,000h,0beh,007h	; 6770  ................
	defb 09ch,000h,0beh,007h,09ch,000h,0beh,007h,09ch,000h,0beh,007h,09ch,000h,083h,040h	; 6780  ...............@
	defb 083h,040h,083h,040h,083h,040h,000h,0beh,016h,07fh,0b0h,09ch,09ch,0b2h,0beh,004h	; 6790  .@.@.@..........
	defb 09ch,0b1h,0beh,004h,09ch,0b2h,0beh,003h,09ch,0b1h,0beh,005h,09ch,0b0h,0beh,004h	; 67a0  ................
	defb 09ch,0b0h,0beh,006h,09ch,0b0h,0beh,004h,09ch,0b1h,0beh,004h,09ch,0b0h,0beh,005h	; 67b0  ................
	defb 09ch,0b1h,0beh,005h,09ch,0afh,0beh,005h,09ch,0b0h,040h,000h,040h,000h,040h,000h	; 67c0  ..........@.@.@.
	defb 040h,0b9h,07fh,07fh,0b9h,09ch,0b3h,09ch,000h,09ch,09ch,000h,09ch,0afh,09ch,000h	; 67d0  @...............
	defb 09ch,09ch,000h,09ch,0b0h,09ch,0b6h,0beh,003h,09ch,0afh,09ch,000h,09ch,09ch,000h	; 67e0  ................
	defb 09ch,0afh,0beh,004h,09ch,0b1h,09ch,000h,09ch,09ch,000h,09ch,0afh,09ch,000h,09ch	; 67f0  ................
	defb 09ch,000h,09ch,0b1h,09ch,09ch,000h,09ch,0afh,09ch,0afh,0beh,003h,09ch,0b1h,09ch	; 6800  ................
	defb 09ch,000h,09ch,0bdh,0b1h,07fh,0afh,07fh,0b8h,09ch,0b3h,09ch,09ch,0b3h,09ch,09ch	; 6810  ................
	defb 0b3h,09ch,000h,09ch,0bdh,000h,09ch,09ch,0b2h,09ch,000h,09ch,0bdh,0b7h,09ch,0afh	; 6820  ................
	defb 09ch,09ch,0b8h,0beh,008h,020h,0b6h,07fh,0b1h,07fh,0bdh,0b1h,09ch,000h,09ch,0b1h	; 6830  ..... ..........
	defb 09ch,09ch,000h,09ch,0b0h,09ch,0b6h,09ch,09ch,0b2h,0beh,003h,09ch,0b2h,09ch,000h	; 6840  ................
	defb 09ch,0b0h,09ch,000h,09ch,09ch,000h,09ch,0afh,09ch,000h,09ch,09ch,0b3h,09ch,09ch	; 6850  ................
	defb 000h,09ch,0b0h,09ch,09ch,0afh,09ch,0b1h,09ch,09ch,000h,09ch,0bdh,0afh,07fh,0b3h	; 6860  ................
	defb 07fh,0bdh,0afh,09ch,000h,09ch,0b2h,09ch,09ch,000h,09ch,0b8h,0beh,003h,09ch,000h	; 6870  ................
	defb 09ch,0b1h,09ch,09ch,000h,09ch,0b7h,09ch,000h,09ch,09ch,000h,09ch,0b0h,0beh,003h	; 6880  ................
	defb 09ch,0b3h,0beh,003h,09ch,0b0h,0beh,003h,09ch,0afh,09ch,0b1h,0beh,003h,09ch,0b0h	; 6890  ................
	defb 0beh,008h,0e0h,0b5h,07fh,07fh,0b1h,07fh,07fh,0bdh,000h,09ch,000h,09ch,0b1h,09ch	; 68a0  ................
	defb 09ch,0b4h,09ch,09ch,0afh,09ch,0afh,09ch,09ch,0bdh,0bbh,09ch,09ch,0b3h,09ch,09ch	; 68b0  ................
	defb 0b3h,0beh,005h,09ch,0b0h,09ch,09ch,0bdh,0bdh,0b3h,063h,0beh,004h,0ffh,063h,063h	; 68c0  ..........c...cc
	defb 0beh,007h,0ffh,063h,0ffh,063h,0beh,004h,0ffh,063h,063h,0ffh,0beh,003h,063h,0ffh	; 68d0  ...c.c...cc...c.
	defb 0ffh,063h,063h,0ffh,063h,0beh,004h,0ffh,063h,063h,0ffh,063h,0beh,004h,0ffh,063h	; 68e0  .cc.c...cc.c...c
	defb 063h,0ffh,063h,063h,0ffh,0ffh,0beh,003h,063h,0ffh,063h,0beh,004h,0ffh,063h,063h	; 68f0  c.cc....c.c...cc
	defb 0ffh,063h,0beh,004h,0ffh,063h,063h,0beh,003h,0ffh,0beh,003h,063h,0ffh,063h,0beh	; 6900  .c...cc.....c.c.
	defb 003h,0ffh,0beh,003h,063h,0ffh,063h,0beh,007h,0ffh,063h,0ffh,0beh,008h,060h,0ffh	; 6910  ....c.c...c...`.
	defb 0beh,009h,080h,0beh,004h,0ffh,0beh,009h,080h,0ffh,000h,0beh,004h,09ch,0b0h,0beh	; 6920  ................
	defb 006h,09ch,0b0h,0beh,004h,09ch,0b3h,09ch,09ch,0b1h,0beh,004h,09ch,0b1h,0beh,004h	; 6930  ................
	defb 09ch,0b2h,09ch,09ch,0b2h,0beh,004h,09ch,0b1h,0beh,004h,09ch,0b3h,09ch,0b4h,09ch	; 6940  ................
	defb 0b1h,09ch,09ch,0afh,09ch,09ch,0afh,0beh,008h,020h,0bdh,0bdh,0bdh,0bdh,0bdh,0bdh	; 6950  ......... ......
	defb 0bdh,0bdh,0b5h,07fh,07fh,0b1h,07fh,07fh,0bdh,0bdh,0bdh,0bdh,0bdh,0afh,09ch,000h	; 6960  ................
	defb 09ch,0b2h,09ch,000h,09ch,0bdh,0b8h,07fh,0b3h,07fh,0bdh,0bdh,0bdh,0bdh,0bdh,09ch	; 6970  ................
	defb 0afh,09ch,000h,09ch,0afh,09ch,0afh,09ch,000h,09ch,0b7h,0beh,008h,060h,0b6h,07fh	; 6980  .............`..
	defb 0b1h,07fh,0bdh,0bdh,0bdh,0bdh,0bdh,0afh,09ch,09ch,000h,09ch,0b1h,09ch,09ch,000h	; 6990  ................
	defb 09ch,0b2h,09ch,09ch,0bdh,0b3h,07fh,0afh,07fh,0bdh,0bdh,0bdh,0bdh,0bdh,0bdh,0bdh	; 69a0  ................
	defb 0bah,07fh,07fh,0b8h,0beh,007h,09ch,000h,0beh,007h,09ch,000h,0beh,007h,09ch,000h	; 69b0  ................
	defb 0beh,007h,09ch,000h,0beh,007h,09ch,000h,0beh,007h,09ch,000h,0beh,007h,09ch,000h	; 69c0  ................
	defb 0beh,007h,09ch,000h,0beh,007h,09ch,000h,0beh,007h,09ch,000h,0beh,007h,09ch,000h	; 69d0  ................
	defb 0beh,007h,09ch,0b7h,0beh,016h,07fh,000h,0beh,050h,0ffh,0beh,013h,002h,0beh,00ah	; 69e0  .........P......
	defb 0ffh,0beh,013h,002h,000h,0beh,007h,09ch,06dh,024h,0beh,006h,09ch,000h,0beh,007h	; 69f0  ........m$......
	defb 09ch,06dh,024h,0beh,006h,09ch,000h,0beh,007h,09ch,06dh,024h,0beh,006h,09ch,000h	; 6a00  .m$.......m$....
	defb 0beh,007h,09ch,06dh,024h,0beh,006h,09ch,000h,0beh,00eh,09ch,0bdh,000h,0beh,003h	; 6a10  ...m$...........
	defb 0fdh,0b7h,0beh,003h,0fdh,0bdh,0bdh,0bdh,0bdh,0bdh,0bdh,0bbh,0fdh,0fdh,0bdh,0fdh	; 6a20  ................
	defb 0fdh,0bdh,0bdh,0b3h,092h,0dbh,0bdh,0bdh,0b9h,0beh,003h,09ch,0bdh,0b0h,0fdh,0fdh	; 6a30  ................
	defb 0bdh,0b1h,0fdh,0fdh,0bdh,0bdh,0bdh,0b1h,092h,0dbh,0bbh,092h,0dbh,0b8h,09ch,0b0h	; 6a40  ................
	defb 09ch,0bdh,0fdh,0fdh,0bdh,0b5h,0fdh,0fdh,0bdh,0afh,092h,0dbh,0bdh,0bdh,0bdh,0b9h	; 6a50  ................
	defb 048h,000h,048h,0bdh,0fdh,0bdh,0b8h,048h,0fdh,0bdh,0bch,09ch,000h,092h,0dbh,0bdh	; 6a60  H.H....H........
	defb 0bdh,0b9h,0beh,004h,048h,0bbh,0fdh,0bdh,0bbh,0fdh,0bdh,0bch,0d4h,0b9h,0d4h,0b0h	; 6a70  ....H...........
	defb 092h,0dbh,0bbh,092h,0dbh,0b8h,09ch,048h,000h,048h,0d4h,0bah,0fdh,0bdh,0bah,048h	; 6a80  .......H.H.....H
	defb 0afh,0bfh,0b5h,0b4h,0ffh,0beh,006h,063h,0b1h,0beh,005h,063h,0ffh,0beh,005h,063h	; 6a90  .......c...c...c
	defb 0bfh,0b7h,0ffh,092h,0dbh,0beh,006h,063h,0ffh,0beh,003h,063h,0bfh,0b7h,0bfh,0b7h	; 6aa0  .......c...c....
	defb 063h,063h,092h,0dbh,0beh,006h,063h,0ffh,0beh,007h,063h,092h,092h,0beh,006h,063h	; 6ab0  cc....c...c....c
	defb 0ffh,0beh,005h,063h,0beh,003h,0ffh,0beh,006h,063h,0ffh,0beh,006h,002h,0beh,01eh	; 6ac0  ...c.....c......
	defb 0ffh,0bfh,0b7h,0ffh,0ffh,0beh,003h,0b7h,0beh,006h,002h,0b3h,04bh,0beh,004h,028h	; 6ad0  ............K..(
	defb 04bh,0b9h,025h,049h,0b8h,048h,0d4h,0bdh,0d0h,06ch,06ch,0d0h,0b8h,09ch,06dh,09ch	; 6ae0  K.%I.H...ll...m.
	defb 0bdh,0bdh,0b8h,048h,0afh,048h,0b9h,04bh,04bh,0b3h,04bh,00dh,0b5h,03ch,000h,048h	; 6af0  ...H.H.KK.K..<.H
	defb 0b8h,0d4h,048h,048h,0d4h,0bch,04dh,001h,001h,04dh,0b9h,049h,0bah,0fdh,0bdh,0bch	; 6b00  ..HH..M..M.I....
	defb 048h,0b0h,048h,0bfh,0b5h,0b5h,04bh,0b0h,0d7h,0d7h,000h,0d7h,0afh,0fch,0b5h,0e8h	; 6b10  H.H...K.........
	defb 048h,000h,025h,0bah,048h,025h,049h,0bbh,001h,001h,0b4h,0c3h,083h,0c3h,083h,0c3h	; 6b20  H.%.H%I.........
	defb 083h,000h,083h,0c3h,083h,0c3h,083h,0c3h,083h,0bdh,0bdh,0b4h,048h,048h,0bah,028h	; 6b30  ............HH.(
	defb 028h,0ffh,0ffh,028h,0ffh,028h,028h,0b9h,048h,0b8h,0d4h,048h,000h,048h,025h,0bdh	; 6b40  (..(.((.H..H.H%.
	defb 0b5h,040h,000h,040h,000h,040h,07bh,040h,000h,040h,000h,040h,000h,040h,0b2h,0fdh	; 6b50  .@.@.@{@.@.@.@..
	defb 0bdh,0bdh,000h,048h,048h,000h,048h,000h,0bfh,0b5h,0b4h,028h,028h,0bdh,0b2h,0d4h	; 6b60  ...HH.H....((...
	defb 0bbh,048h,0d4h,0b9h,0beh,004h,024h,0b3h,0beh,00eh,020h,0bdh,0bdh,0afh,048h,048h	; 6b70  .H....$... ...HH
	defb 0afh,048h,0b1h,048h,0b5h,063h,0bdh,0b0h,038h,048h,048h,0b9h,024h,0beh,003h,048h	; 6b80  .H.H.c..8HH.$..H
	defb 0bah,0beh,004h,06ch,0b3h,0beh,00eh,0e0h,0b1h,0fdh,0bdh,0bbh,048h,000h,0beh,004h	; 6b90  ...l........H...
	defb 048h,0b1h,0bfh,0b5h,0b1h,0beh,003h,09ch,0beh,009h,0ffh,06dh,09ch,09ch,000h,0beh	; 6ba0  H..........m....
	defb 006h,09ch,070h,0beh,003h,048h,0beh,005h,09ch,000h,0beh,005h,09ch,06ch,0beh,004h	; 6bb0  ..p..H.......l..
	defb 048h,0beh,005h,09ch,000h,0beh,006h,09ch,0beh,004h,049h,0beh,005h,09ch,000h,0beh	; 6bc0  H.........I.....
	defb 00eh,09fh,0bdh,0bdh,0afh,048h,0b1h,048h,048h,0afh,048h,0b2h,0beh,050h,0ffh,0beh	; 6bd0  .....H.HH.H..P..
	defb 003h,002h,0beh,01ch,0ffh,0bfh,0b7h,0beh,008h,0ffh,0bfh,0b7h,0ffh,0beh,003h,0b7h	; 6be0  ................
	defb 0beh,003h,002h,000h,0beh,00eh,09ch,0afh,0beh,00eh,09ch,0afh,0beh,00eh,09ch,0afh	; 6bf0  ................
	defb 0beh,00eh,09ch,0afh,0beh,00eh,09ch,0b0h,0fdh,0bdh,0b8h,048h,048h,0afh,0beh,004h	; 6c00  ...........HH...
	defb 048h,000h,048h,0b2h,0bfh,0b5h,0b5h,0beh,003h,09ch,0bdh,0bdh,0bdh,0bdh,0bdh,0bdh	; 6c10  H.H.............
	defb 0b2h,048h,0b2h,0beh,003h,048h,0afh,048h,0b8h,09ch,0b0h,09ch,0bdh,0bdh,0bdh,0bdh	; 6c20  .H...H.H........
	defb 0bdh,0bdh,0afh,048h,048h,0b1h,048h,048h,0bbh,083h,000h,083h,000h,048h,000h,048h	; 6c30  ...HH.HH.....H.H
	defb 000h,083h,000h,083h,000h,083h,0b0h,083h,000h,083h,000h,0beh,003h,09ch,000h,083h	; 6c40  ................
	defb 000h,083h,000h,083h,0b0h,083h,000h,083h,0b2h,083h,000h,083h,000h,083h,0b0h,083h	; 6c50  ................
	defb 000h,083h,0b2h,083h,000h,083h,000h,083h,0bdh,0bdh,0bbh,048h,0afh,0beh,003h,048h	; 6c60  ...........H...H
	defb 0afh,048h,0afh,048h,0b5h,08bh,000h,08bh,0afh,0beh,004h,048h,000h,08bh,000h,08bh	; 6c70  .H.H.......H....
	defb 0b0h,08bh,000h,08bh,020h,09ch,0b0h,09ch,020h,08bh,000h,08bh,0b0h,08bh,000h,08bh	; 6c80  .... ... .......
	defb 0b4h,08bh,000h,08bh,0b0h,08bh,000h,08bh,0b4h,08bh,000h,08bh,0b5h,0beh,003h,09ch	; 6c90  ................
	defb 0b8h,048h,0bdh,0afh,062h,062h,0b0h,048h,0afh,048h,0b0h,048h,048h,0afh,048h,0b6h	; 6ca0  .H..bb.H.H.HH.H.
	defb 018h,020h,018h,020h,03fh,048h,000h,048h,057h,020h,018h,020h,018h,020h,0afh,018h	; 6cb0  . . ?H.HW . . ..
	defb 020h,018h,0afh,048h,000h,048h,0afh,018h,020h,018h,020h,0afh,018h,020h,018h,020h	; 6cc0   ..H.H.. . .. .
	defb 000h,0beh,003h,09ch,000h,020h,018h,020h,018h,020h,0afh,018h,020h,018h,020h,0b2h	; 6cd0  ..... . . .. . .
	defb 020h,018h,020h,018h,020h,0b3h,09ch,0b0h,09ch,0b7h,048h,0bdh,000h,062h,0afh,062h	; 6ce0   . . .....H..b.b
	defb 0b2h,0beh,005h,048h,0b0h,048h,048h,0b8h,030h,000h,0beh,003h,0d4h,020h,030h,0b8h	; 6cf0  ...H.HH.0.... 0.
	defb 0beh,004h,048h,0b8h,09ch,0b0h,09ch,0bdh,0b9h,048h,000h,048h,0bbh,048h,0bdh,0b2h	; 6d00  ..H......H.H.H..
	defb 0beh,003h,048h,0b0h,048h,0b9h,0ffh,0c0h,0f0h,0c0h,0f0h,0f0h,0c0h,063h,0c0h,0f0h	; 6d10  ..H.H........c..
	defb 0f0h,0c0h,0f0h,0c0h,0f0h,0ffh,0ffh,0c0h,0f0h,0c0h,0f0h,0a0h,0beh,003h,0b7h,0a0h	; 6d20  ................
	defb 0f0h,0c0h,0f0h,0c0h,0f0h,0ffh,0ffh,0c0h,0f0h,0c0h,0c0h,0ffh,0bfh,0b7h,0ffh,0bfh	; 6d30  ................
	defb 0b7h,0ffh,0c0h,0c0h,0f0h,0c0h,0f0h,0ffh,0ffh,0c0h,0f0h,0c0h,0c0h,063h,0beh,003h	; 6d40  .............c..
	defb 0ffh,063h,0c0h,0c0h,0f0h,0c0h,0f0h,0ffh,0ffh,0beh,004h,063h,0ffh,0ffh,0bfh,0b7h	; 6d50  .c.........c....
	defb 0ffh,0bfh,0b7h,0beh,005h,063h,0ffh,002h,002h,0ffh,0bfh,0b7h,0beh,008h,0ffh,0bfh	; 6d60  .....c..........
	defb 0b7h,0beh,00ah,0ffh,09dh,09dh,0beh,003h,0ffh,0beh,009h,0b7h,0ffh,0beh,008h,0b7h	; 6d70  ................
	defb 002h,002h,0b0h,030h,030h,0b2h,030h,030h,0b4h,030h,030h,050h,017h,0d4h,017h,050h	; 6d80  ...00.00.00P...P
	defb 030h,030h,0b4h,030h,0afh,0beh,004h,048h,000h,030h,0b4h,030h,000h,09ch,0b0h,09ch	; 6d90  00.0...H.0.0....
	defb 000h,030h,0b6h,09ch,048h,000h,048h,0d4h,0b8h,048h,0b3h,048h,0b0h,0beh,003h,048h	; 6da0  .0..H.H..H.H...H
	defb 0b0h,048h,062h,062h,0b2h,048h,048h,0b1h,048h,0b9h,030h,030h,0b1h,093h,0b1h,0beh	; 6db0  .Hbb.HH.H.00....
	defb 003h,030h,0afh,030h,030h,0b6h,0beh,003h,030h,0afh,030h,030h,0afh,05fh,048h,000h	; 6dc0  .0.00...0.00._H.
	defb 048h,017h,0afh,0beh,003h,030h,0afh,030h,030h,0b0h,048h,000h,048h,0b0h,0beh,003h	; 6dd0  H....0.00.H.H...
	defb 030h,0afh,083h,000h,083h,000h,083h,0d4h,057h,0d4h,083h,000h,083h,000h,083h,0b2h	; 6de0  0.......W.......
	defb 048h,0b0h,048h,048h,0b4h,0beh,003h,048h,0afh,048h,000h,048h,0b1h,048h,048h,0b3h	; 6df0  H.HH...H.H.H.HH.
	defb 048h,048h,0bdh,0bdh,000h,093h,0bah,050h,017h,0d4h,017h,050h,0b9h,0beh,004h,048h	; 6e00  HH.....P...P...H
	defb 0b4h,040h,083h,040h,083h,040h,083h,040h,083h,040h,083h,040h,083h,040h,083h,0b0h	; 6e10  .@.@.@.@.@.@.@..
	defb 0fdh,0afh,048h,000h,048h,048h,000h,048h,048h,0b7h,048h,048h,000h,0beh,003h,048h	; 6e20  ..H.HH.HH.HH...H
	defb 0b0h,048h,0afh,048h,0b7h,0bfh,0b5h,0b0h,018h,060h,018h,060h,018h,060h,018h,060h	; 6e30  .H.H.....`.`.`.`
	defb 018h,060h,018h,060h,018h,060h,0afh,018h,060h,018h,060h,018h,000h,018h,000h,018h	; 6e40  .`.`.`..`.`.....
	defb 060h,018h,060h,018h,060h,0afh,018h,060h,018h,060h,018h,000h,08bh,000h,018h,060h	; 6e50  `.`.`..`.`.....`
	defb 018h,060h,018h,060h,0afh,018h,060h,018h,060h,017h,048h,000h,048h,05fh,060h,018h	; 6e60  .`.`..`.`.H.H_`.
	defb 060h,018h,060h,0b0h,040h,000h,040h,000h,040h,000h,040h,000h,040h,000h,040h,000h	; 6e70  `.`.@.@.@.@.@.@.
	defb 040h,0b1h,048h,0b3h,048h,048h,0afh,048h,048h,0afh,048h,048h,000h,048h,0afh,048h	; 6e80  @.H.HH.HH.HH.H.H
	defb 0b0h,0beh,003h,048h,0afh,048h,0bch,07ch,034h,07ch,034h,07ch,034h,07ch,034h,07ch	; 6e90  ...H.H.|4|4|4|4|
	defb 034h,07ch,034h,07ch,034h,0afh,07ch,034h,07ch,034h,07ch,034h,07ch,034h,07ch,034h	; 6ea0  4|4|4.|4|4|4|4|4
	defb 07ch,034h,07ch,034h,0afh,07ch,034h,07ch,034h,07ch,034h,07ch,034h,07ch,034h,07ch	; 6eb0  |4|4.|4|4|4|4|4|
	defb 034h,07ch,034h,0afh,07ch,034h,07ch,034h,07ch,0beh,003h,023h,07ch,034h,07ch,034h	; 6ec0  4|4.|4|4|..#|4|4
	defb 07ch,034h,0afh,0beh,00eh,020h,0b3h,048h,048h,0b4h,048h,048h,000h,048h,0afh,048h	; 6ed0  |4... .HH.HH.H.H
	defb 0b0h,0beh,004h,048h,0b2h,048h,048h,0bbh,0beh,00eh,0e4h,0afh,0beh,00eh,0e4h,0afh	; 6ee0  ...H.HH.........
	defb 0beh,00eh,0e4h,0afh,0beh,00eh,0e4h,0afh,0beh,00eh,0e0h,0b1h,0bfh,0b5h,000h,048h	; 6ef0  ...............H
	defb 048h,000h,0beh,003h,048h,0b3h,0beh,004h,048h,000h,0beh,003h,048h,0afh,048h,0b0h	; 6f00  H...H...H...H.H.
	defb 048h,0b9h,0bfh,0b5h,0b1h,0beh,00eh,08fh,0afh,0beh,00eh,08fh,0afh,0beh,00eh,08fh	; 6f10  H...............
	defb 0afh,0beh,00eh,08fh,0afh,0beh,00eh,09fh,0b6h,048h,048h,000h,048h,000h,0beh,003h	; 6f20  .........HH.H...
	defb 048h,0b2h,048h,0b0h,048h,048h,0b0h,048h,0bdh,000h,0beh,050h,0ffh,0beh,005h,002h	; 6f30  H.H.HH.H...P....
	defb 0bfh,0b7h,0beh,006h,0ffh,0beh,005h,0b7h,0beh,003h,0ffh,0beh,003h,0b7h,0ffh,0ffh	; 6f40  ................
	defb 0beh,012h,0b7h,0beh,005h,002h,000h,0beh,00eh,09ch,0afh,0beh,00eh,09ch,0afh,0beh	; 6f50  ................
	defb 00eh,09ch,0afh,0beh,00eh,09ch,0afh,0beh,00eh,09ch,0b4h,0beh,004h,048h,0afh,0beh	; 6f60  .............H..
	defb 008h,048h,0afh,048h,0b2h,048h,0bdh,0bdh,0bdh,0bdh,0bdh,0bdh,0b5h,0bfh,0b5h,048h	; 6f70  .H.H.H.........H
	defb 0b0h,0beh,003h,048h,0b6h,0beh,003h,048h,0afh,048h,0bbh,0bfh,0b5h,0bdh,0bdh,0bdh	; 6f80  ...H...H.H......
	defb 0bdh,0bdh,0b8h,048h,048h,000h,048h,0b0h,0beh,004h,048h,000h,0beh,003h,048h,0b3h	; 6f90  ...HH.H...H...H.
	defb 048h,048h,0bdh,0b6h,0beh,003h,09ch,0bdh,0bdh,0bdh,0bdh,0bah,0bfh,0b5h,048h,0afh	; 6fa0  HH............H.
	defb 048h,0afh,0beh,003h,048h,0afh,0beh,003h,048h,0afh,048h,048h,0bdh,0bfh,0b5h,0b8h	; 6fb0  H...H...H.HH....
	defb 09ch,0b0h,09ch,0b9h,0beh,003h,09ch,0bdh,0bdh,0bdh,0bbh,0bfh,0b5h,000h,048h,048h	; 6fc0  ..............HH
	defb 0afh,0beh,003h,048h,0b4h,048h,048h,0bch,0bfh,0b5h,0bah,048h,000h,048h,0b9h,09ch	; 6fd0  ...H.HH....H.H..
	defb 0b0h,09ch,0b9h,0beh,003h,09ch,0bdh,0bah,0beh,003h,09ch,0bch,0bfh,0b5h,0b4h,048h	; 6fe0  ...............H
	defb 048h,0bdh,0b2h,0bfh,0b5h,0bbh,0beh,004h,048h,0b9h,048h,000h,048h,0b9h,09ch,0b0h	; 6ff0  H.......H.H.H...
	defb 09ch,0b9h,0beh,003h,09ch,0b9h,09ch,0b0h,09ch,0bch,0bfh,0b5h,0b3h,048h,048h,0bdh	; 7000  .............HH.
	defb 0b1h,0bfh,0b5h,0b6h,0ffh,0beh,003h,0dch,094h,04ch,0beh,003h,0b7h,04ch,094h,0beh	; 7010  .........L...L..
	defb 004h,0dch,0ffh,0ffh,0dch,0dch,094h,04ch,0ffh,0ffh,0bfh,0b7h,0ffh,0bfh,0b7h,04ch	; 7020  .......L.......L
	defb 094h,0beh,003h,0dch,0ffh,0ffh,0dch,094h,04ch,04ch,0ffh,0bfh,0b7h,0ffh,0bfh,0b7h	; 7030  ........LL......
	defb 0ffh,04ch,04ch,094h,0dch,0dch,0ffh,0ffh,0dch,094h,04ch,04ch,0beh,005h,0ffh,04ch	; 7040  .LL.......LL...L
	defb 04ch,094h,0dch,0dch,0ffh,0ffh,0beh,004h,063h,0ffh,0bfh,0b7h,0ffh,0bfh,0b7h,0ffh	; 7050  L.......c.......
	defb 0beh,005h,063h,0ffh,0beh,00ch,002h,0beh,018h,0b7h,0beh,00ch,002h,0afh,064h,000h	; 7060  ..c...........d.
	defb 048h,0d8h,0beh,003h,023h,0d8h,02ch,0b4h,064h,048h,0d8h,0bfh,0b3h,048h,000h,048h	; 7070  H...#.,.dH...H.H
	defb 0fbh,0d8h,048h,0b3h,02ch,0d8h,0afh,0beh,004h,048h,000h,0d8h,048h,0b2h,02ch,0d8h	; 7080  ..H.,....H..H.,.
	defb 0afh,048h,000h,048h,0afh,0d8h,048h,0b6h,0beh,004h,048h,0bdh,0afh,0bfh,0b5h,0bfh	; 7090  .H.H..H...H.....
	defb 0b5h,0bdh,0b1h,0bfh,0b5h,0bfh,0b5h,0bbh,064h,000h,064h,0beh,005h,048h,064h,0afh	; 70a0  ........d.d..Hd.
	defb 064h,0b1h,064h,000h,02ch,0d8h,0beh,003h,023h,0d8h,048h,0afh,064h,0b1h,064h,048h	; 70b0  d.d.,...#.H.d.dH
	defb 0d8h,0bfh,0b3h,048h,000h,048h,0fbh,0d8h,048h,000h,064h,0b1h,064h,0b0h,0beh,004h	; 70c0  ...H.H..H.d.d...
	defb 048h,0b0h,064h,0b4h,09ch,048h,000h,048h,0d4h,0bdh,0b1h,0bfh,0b5h,0bfh,0b5h,0bdh	; 70d0  H.d..H.H........
	defb 0bfh,0b5h,0bfh,0b5h,0bch,064h,0afh,064h,0b1h,064h,000h,064h,000h,064h,0b0h,064h	; 70e0  .....d.d.d.d.d.d
	defb 0afh,064h,0beh,004h,048h,02ch,000h,064h,000h,064h,0b0h,064h,0afh,048h,0d8h,0beh	; 70f0  .d..H,.d.d.d.H..
	defb 003h,023h,0d8h,048h,064h,000h,064h,0b0h,064h,000h,048h,0d8h,0bfh,0b3h,048h,000h	; 7100  .#.Hd.d.d.H...H.
	defb 048h,0fbh,0d8h,02ch,000h,064h,0b0h,0c3h,083h,0c3h,083h,0c3h,057h,017h,057h,0c3h	; 7110  H..,.d......W.W.
	defb 083h,0c3h,083h,0c3h,083h,0bdh,000h,0beh,003h,0b5h,0b7h,0beh,003h,0b5h,0bdh,000h	; 7120  ................
	defb 064h,0afh,064h,000h,064h,0afh,064h,000h,064h,0b2h,064h,0afh,064h,000h,064h,0afh	; 7130  d.d.d.d.d.d.d.d.
	defb 064h,000h,064h,0b2h,064h,0afh,064h,048h,02ch,0beh,003h,048h,000h,064h,0b2h,064h	; 7140  d.d.d.dH,..H.d.d
	defb 0afh,02ch,0d8h,0beh,003h,023h,0d8h,048h,064h,0b3h,040h,000h,040h,000h,040h,000h	; 7150  .,...#.Hd.@.@.@.
	defb 040h,000h,040h,000h,040h,000h,040h,0bdh,0b1h,0beh,00ah,0b5h,0bdh,0b2h,064h,000h	; 7160  @.@.@.@.......d.
	defb 064h,000h,064h,000h,064h,000h,064h,0b0h,064h,0b0h,064h,000h,064h,000h,064h,000h	; 7170  d.d.d.d.d.d.d.d.
	defb 064h,000h,064h,0b0h,064h,0b0h,064h,000h,064h,000h,064h,000h,064h,000h,064h,0b0h	; 7180  d.d.d.d.d.d.d.d.
	defb 064h,0b0h,064h,000h,064h,0beh,003h,048h,02ch,048h,064h,0b0h,064h,0afh,0beh,00eh	; 7190  d.d.d..H,Hd.d...
	defb 020h,0bdh,0bdh,0bdh,0b0h,064h,0afh,064h,0afh,064h,000h,064h,000h,064h,000h,064h	; 71a0   ....d.d.d.d.d.d
	defb 0b0h,064h,0afh,064h,0afh,064h,000h,064h,000h,064h,000h,064h,0b0h,064h,0afh,064h	; 71b0  .d.d.d.d.d.d.d.d
	defb 0afh,064h,000h,064h,000h,064h,000h,064h,0b0h,064h,0afh,064h,0afh,064h,000h,064h	; 71c0  .d.d.d.d.d.d.d.d
	defb 000h,064h,000h,064h,0afh,0beh,00eh,0e0h,0bdh,0bdh,0bdh,0afh,0beh,004h,023h,047h	; 71d0  .d.d..........#G
	defb 0beh,006h,023h,047h,023h,023h,0afh,0beh,004h,023h,047h,0beh,006h,023h,047h,023h	; 71e0  ..#G##...#G..#G#
	defb 023h,0afh,0beh,004h,023h,047h,0beh,006h,023h,047h,023h,023h,0afh,0beh,004h,023h	; 71f0  #...#G..#G##...#
	defb 047h,0beh,006h,023h,047h,023h,023h,0afh,0beh,00eh,09fh,0bdh,0bdh,0bdh,000h,0beh	; 7200  G..#G##.........
	defb 050h,0ffh,0beh,030h,002h,000h,0beh,00eh,09ch,0afh,0beh,00eh,09ch,0afh,0beh,00eh	; 7210  P..0............
	defb 09ch,0afh,0beh,00eh,03ch,0afh,0beh,00eh,09ch,0bdh,0bdh,0bdh,0bdh,0bdh,0bdh,0bdh	; 7220  ....<...........
	defb 0bdh,0b5h,0beh,005h,0beh,0b0h,0beh,004h,0beh,0afh,0bfh,0beh,0bfh,0beh,0b0h,0bfh	; 7230  ................
	defb 0beh,0bfh,0beh,000h,0beh,005h,0beh,000h,0beh,005h,0beh,0bdh,0bdh,0bdh,0bdh,0b6h	; 7240  ................
	defb 0c3h,083h,0c3h,083h,0c3h,083h,0c3h,083h,0c3h,083h,0c3h,083h,0c3h,083h,0b7h,0bfh	; 7250  ................
	defb 0beh,0bfh,0beh,000h,0bfh,0beh,000h,0bfh,0beh,000h,0bfh,0beh,0bfh,0beh,000h,0bfh	; 7260  ................
	defb 0beh,0b1h,0bfh,0beh,0b3h,0beh,003h,0beh,0b0h,0bfh,0beh,0bfh,0beh,000h,0bfh,0beh	; 7270  ................
	defb 0bdh,0bdh,0b5h,0beh,00eh,0a0h,0bdh,0b0h,040h,017h,08eh,0ceh,08eh,0ceh,08eh,0ceh	; 7280  ........@.......
	defb 08eh,0ceh,057h,000h,040h,0bdh,0bdh,0bfh,0beh,0bfh,0beh,0bdh,0bdh,0bdh,0bdh,0bdh	; 7290  ..W.@...........
	defb 0c0h,0c0h,0b7h,0c0h,0c0h,0b7h,0bfh,0beh,0bfh,0beh,000h,0bfh,0beh,0b7h,0bfh,0beh	; 72a0  ................
	defb 000h,0bfh,0beh,0b2h,0bfh,0beh,0bfh,0beh,0b1h,0bfh,0beh,0bfh,0beh,000h,0bfh,0beh	; 72b0  ................
	defb 0bdh,0bdh,0bdh,0bdh,0b5h,068h,068h,0b7h,068h,068h,0b7h,0beh,003h,0beh,0afh,0bfh	; 72c0  .....hh.hh......
	defb 0beh,000h,0bfh,0beh,0bfh,0beh,000h,0bfh,0beh,000h,0bfh,0beh,0afh,0bfh,0beh,0afh	; 72d0  ................
	defb 0bfh,0beh,0b0h,0beh,003h,0beh,0b0h,0bfh,0beh,0bfh,0beh,000h,0bfh,0beh,0bdh,0b5h	; 72e0  ................
	defb 0beh,00eh,0a0h,0bdh,0bdh,0bdh,0b5h,0bfh,0beh,0bfh,0beh,0b3h,0beh,004h,0beh,0b0h	; 72f0  ................
	defb 0bfh,0beh,0bfh,0beh,000h,0bfh,0beh,0bfh,0beh,0afh,0beh,005h,0beh,000h,0bfh,0beh	; 7300  ................
	defb 0bfh,0beh,0afh,0bfh,0beh,0bfh,0beh,0b4h,0ffh,0beh,005h,063h,0beh,003h,0ffh,0beh	; 7310  ...........c....
	defb 006h,063h,0ffh,0ffh,0beh,005h,0c3h,0beh,003h,0ffh,0beh,006h,0c3h,0ffh,0ffh,0beh	; 7320  .c..............
	defb 005h,0c3h,0beh,003h,0ffh,0beh,006h,0c3h,0ffh,0ffh,0beh,005h,0c3h,0beh,003h,0ffh	; 7330  ................
	defb 0beh,006h,0c3h,0ffh,0ffh,008h,008h,0bfh,0b7h,06eh,06eh,0beh,003h,0ffh,0beh,003h	; 7340  .........nn.....
	defb 06eh,0bfh,0b7h,008h,008h,0ffh,0beh,030h,002h,0b2h,09ch,0b0h,09ch,0b8h,03ch,0b0h	; 7350  n......0......<.
	defb 03ch,0b8h,03ch,0b0h,03ch,0b8h,03ch,0b0h,03ch,0b8h,091h,0b0h,091h,0bdh,0bdh,0bdh	; 7360  <.<.<.<.<.......
	defb 0b4h,0beh,004h,0a0h,000h,048h,000h,048h,000h,0beh,005h,0a0h,0b4h,048h,000h,048h	; 7370  .....H.H.....H.H
	defb 0bah,048h,000h,048h,0bah,048h,000h,048h,0bah,048h,000h,048h,0bch,0beh,005h,0beh	; 7380  .H.H.H.H.H.H....
	defb 000h,0bfh,0beh,0bfh,0beh,0afh,0bfh,0beh,0bfh,0beh,000h,0beh,005h,0beh,0afh,0bfh	; 7390  ................
	defb 0beh,0bfh,0beh,0afh,0bfh,0beh,0bfh,0beh,000h,0beh,006h,0beh,0bah,0beh,004h,048h	; 73a0  ...............H
	defb 0b9h,0beh,004h,048h,0b9h,0beh,004h,048h,0b9h,0beh,004h,048h,0b9h,0beh,004h,048h	; 73b0  ...H...H...H...H
	defb 0bah,0bfh,0beh,000h,0beh,004h,0beh,0b7h,0bfh,0beh,0bfh,0beh,000h,0bfh,0beh,0b7h	; 73c0  ................
	defb 0beh,004h,0beh,0b9h,03ch,048h,000h,048h,074h,0b8h,03ch,048h,000h,048h,074h,0b8h	; 73d0  ....<H.Ht.<H.Ht.
	defb 03ch,048h,000h,048h,074h,0b8h,03ch,048h,000h,048h,074h,0b8h,091h,048h,000h,048h	; 73e0  <H.Ht.<H.Ht..H.H
	defb 0d9h,0bdh,0bdh,0b8h,0beh,003h,0beh,0b6h,0beh,005h,0b3h,0beh,003h,0c7h,0beh,006h	; 73f0  ................
	defb 0b3h,0afh,0beh,005h,0b3h,0beh,003h,0c7h,0beh,006h,0b3h,0afh,0beh,005h,0b3h,0beh	; 7400  ................
	defb 003h,0c7h,0beh,006h,0b3h,0afh,0beh,005h,0b3h,0beh,003h,0c7h,0beh,006h,0b3h,0b2h	; 7410  ................
	defb 0d9h,0d9h,0b0h,0beh,003h,0d9h,0bdh,0b8h,0bfh,0beh,0bfh,0beh,000h,0bfh,0beh,000h	; 7420  ................
	defb 0bfh,0beh,000h,0bfh,0beh,0bfh,0beh,000h,0bfh,0beh,0b0h,0beh,003h,0beh,0b6h,0beh	; 7430  ................
	defb 00eh,03ch,0afh,0beh,00eh,03ch,0afh,0beh,00eh,03ch,0afh,0beh,00eh,03ch,0b1h,0beh	; 7440  .<...<...<...<..
	defb 00ah,0bfh,0b7h,0bfh,0beh,000h,0beh,004h,0beh,000h,0bfh,0beh,000h,0bfh,0beh,0bfh	; 7450  ................
	defb 0beh,000h,0bfh,0beh,0b0h,0bfh,0beh,0bfh,0beh,000h,0bfh,0beh,0afh,0bfh,0beh,0afh	; 7460  ................
	defb 0bfh,0beh,0b1h,0beh,004h,0beh,0b5h,0beh,00eh,0b3h,0afh,0beh,00eh,0b3h,0afh,0beh	; 7470  ................
	defb 00eh,0b3h,0afh,0beh,00eh,0b3h,0afh,0beh,00eh,0f7h,0b6h,0beh,005h,0beh,0afh,0beh	; 7480  ................
	defb 004h,0beh,0afh,0bfh,0beh,0bfh,0beh,0afh,0bfh,0beh,0bfh,0beh,0b0h,0bfh,0beh,0bfh	; 7490  ................
	defb 0beh,0b0h,0beh,006h,0beh,0b4h,0beh,01bh,002h,0ffh,0ffh,0beh,048h,002h,0beh,006h	; 74a0  ............H...
	defb 063h,0beh,00ah,002h,0beh,006h,080h,0beh,005h,002h,0bdh,0bdh,0b1h,0e1h,0e1h,0b0h	; 74b0  c...............
	defb 0e1h,0e1h,000h,0e1h,0e1h,000h,0e1h,0e1h,0afh,0e1h,0e1h,000h,0beh,005h,0e1h,0b3h	; 74c0  ................
	defb 0beh,005h,0e2h,000h,0beh,005h,0e2h,0afh,0beh,005h,0e2h,000h,0beh,005h,0e2h,000h	; 74d0  ................
	defb 0e2h,0e2h,0afh,0e2h,0e2h,0b0h,061h,061h,0b3h,061h,061h,0b3h,082h,082h,0b3h,082h	; 74e0  ......aa.aa.....
	defb 082h,0bdh,0bdh,0b7h,0e1h,0b6h,0e1h,0b3h,0e1h,0e1h,000h,0e1h,0b1h,0e2h,000h,0beh	; 74f0  ................
	defb 004h,0e2h,0b0h,0e2h,0e2h,000h,0e2h,0b0h,0beh,003h,0e2h,0b0h,0beh,003h,0e2h,0b0h	; 7500  ................
	defb 0e2h,0b2h,061h,0b7h,061h,0b1h,082h,0b7h,082h,0b3h,0beh,008h,0fdh,0b1h,0beh,008h	; 7510  ..a.a...........
	defb 0fdh,0bdh,0b7h,0e1h,0bdh,0beh,003h,0e2h,0b7h,0e2h,0e2h,0b1h,0e2h,0e2h,0b2h,0e2h	; 7520  ................
	defb 0b0h,061h,0b9h,061h,0afh,082h,0b9h,082h,0b1h,0fdh,0b5h,0fdh,0bdh,0b6h,0e1h,000h	; 7530  .a.a............
	defb 0e1h,0b5h,0e1h,0bdh,000h,0e2h,0b2h,0e2h,0e2h,000h,0e2h,0b0h,0e2h,0e2h,0b1h,0e2h	; 7540  ................
	defb 0e2h,0b1h,0e2h,0bdh,0bdh,0b6h,0beh,004h,0fdh,0b3h,0beh,008h,0fdh,0b9h,0e1h,0afh	; 7550  ................
	defb 0e1h,0afh,0e1h,0b4h,0e1h,0b2h,0e1h,0e1h,000h,0e1h,0b1h,0e2h,000h,0e2h,0e2h,0b2h	; 7560  ................
	defb 0e2h,0e2h,000h,0e2h,0b0h,0beh,003h,0e2h,0b0h,0beh,003h,0e2h,0b1h,0e2h,0afh,061h	; 7570  ...............a
	defb 0bbh,061h,082h,0bbh,082h,0b2h,0fdh,0b1h,0fdh,0bdh,0b7h,0e1h,0e1h,000h,0e1h,0e1h	; 7580  .a..............
	defb 0afh,0e1h,0e1h,000h,0e1h,0e1h,0afh,0e1h,0e1h,000h,0beh,005h,0e1h,0b3h,0beh,005h	; 7590  ................
	defb 0e2h,000h,0e2h,0e2h,0afh,0e2h,0e2h,000h,0beh,005h,0e2h,000h,0beh,005h,0e2h,000h	; 75a0  ................
	defb 0e2h,0e2h,0afh,0e2h,0e2h,0bdh,0bdh,0bdh,0bdh,0bdh,0bdh,0bdh,0bdh,0bdh,0bdh,0beh	; 75b0  ................
	defb 003h,002h,0ffh,0ffh,0beh,006h,002h,0ffh,0ffh,0beh,006h,002h,0ffh,0ffh,0beh,006h	; 75c0  ................
	defb 002h,0ffh,0ffh,0beh,004h,002h,0beh,005h,05ch,002h,002h,0beh,004h,05ch,002h,002h	; 75d0  ........\....\..
	defb 0beh,004h,05ch,002h,002h,0beh,005h,05ch,002h,002h,0beh,005h,05ch,002h,0beh,005h	; 75e0  ..\....\....\...
	defb 0bch,002h,0bfh,0bch,0bfh,0bch,002h,002h,0bfh,0bch,0bfh,0bch,002h,002h,0beh,004h	; 75f0  ................
	defb 0bch,002h,0beh,006h,0bch,002h,0beh,005h,0bch,0beh,010h,063h,0beh,010h,080h,0bdh	; 7600  ...........c....
	defb 0bdh,05eh,000h,0beh,004h,05eh,000h,05eh,000h,0beh,003h,05eh,000h,05eh,000h,05eh	; 7610  .^...^.^...^.^.^
	defb 05eh,000h,05eh,0b0h,05eh,05eh,000h,05eh,0b0h,0beh,003h,05eh,0bfh,0beh,0afh,0beh	; 7620  ^.^.^^.^...^....
	defb 003h,0beh,0b5h,0bfh,0beh,000h,0bfh,0beh,0bfh,0beh,000h,0beh,003h,0beh,0afh,0beh	; 7630  ................
	defb 003h,0beh,0afh,0beh,003h,0beh,0bdh,0bdh,0b2h,0fdh,0b1h,0fdh,0b7h,0fdh,0b1h,0fdh	; 7640  ................
	defb 0b2h,05eh,000h,0beh,003h,05eh,0bdh,0b5h,05eh,05eh,000h,0bfh,0beh,0afh,0bfh,0beh	; 7650  .^...^..^^......
	defb 0bfh,0beh,0b1h,0bfh,0beh,0bfh,0beh,0bch,0bfh,0beh,0afh,0bfh,0beh,0bfh,0beh,0bdh	; 7660  ................
	defb 0bdh,0b4h,0beh,004h,0fdh,0b9h,0beh,004h,0fdh,0b4h,0beh,003h,05eh,000h,05eh,0bdh	; 7670  ............^.^.
	defb 05eh,05eh,000h,05eh,0b0h,05eh,05eh,0afh,0bfh,0beh,0bfh,0beh,0afh,0bfh,0beh,0b0h	; 7680  ^^.^.^^.........
	defb 0bfh,0beh,0bfh,0beh,0bdh,0bfh,0beh,0bfh,0beh,0afh,0bfh,0beh,061h,0bbh,061h,082h	; 7690  ............a.a.
	defb 0bbh,082h,0b0h,0fdh,0b5h,0fdh,0bdh,0b0h,0beh,004h,05eh,000h,05eh,000h,05eh,000h	; 76a0  ..........^.^.^.
	defb 0beh,003h,05eh,000h,05eh,000h,05eh,05eh,000h,05eh,0b0h,05eh,05eh,000h,05eh,0b0h	; 76b0  ..^.^.^^.^.^^.^.
	defb 0beh,003h,05eh,0beh,003h,0beh,0afh,0bfh,0beh,0b5h,0bfh,0beh,000h,0bfh,0beh,0bfh	; 76c0  ..^.............
	defb 0beh,000h,0bfh,0beh,0b3h,0beh,003h,0beh,0afh,0bfh,0beh,0bdh,0bdh,0b1h,0beh,008h	; 76d0  ................
	defb 0fdh,0b7h,0beh,004h,0fdh,0b3h,0beh,005h,05eh,0b0h,0beh,004h,05eh,0afh,0beh,004h	; 76e0  ........^...^...
	defb 05eh,0afh,05eh,05eh,0afh,05eh,05eh,000h,0beh,005h,05eh,0beh,005h,0beh,0afh,0bfh	; 76f0  ^.^^.^^...^.....
	defb 0beh,0bfh,0beh,0afh,0bfh,0beh,0bfh,0beh,0afh,0beh,004h,0beh,0b0h,0bfh,0beh,0bfh	; 7700  ................
	defb 0beh,0afh,0beh,005h,0beh,0afh,061h,0b9h,061h,0afh,082h,0b9h,082h,0bdh,0b3h,0fdh	; 7710  ......a.a.......
	defb 0b1h,0fdh,0bdh,0bdh,0bdh,0bdh,0b4h,061h,0b7h,061h,0b1h,082h,0b7h,082h,0bdh,0bdh	; 7720  .......a.a......
	defb 0bdh,0bdh,0bdh,0bdh,0b2h,061h,061h,0b3h,061h,061h,0b3h,082h,082h,0b3h,082h,082h	; 7730  .....aa.aa......
	defb 0b0h,002h,002h,0beh,005h,0ffh,0beh,004h,002h,0beh,003h,0ffh,0beh,004h,002h,0beh	; 7740  ................
	defb 005h,0ffh,0beh,003h,002h,0beh,005h,0ffh,0beh,005h,002h,0beh,003h,0ffh,002h,002h	; 7750  ................
	defb 0beh,006h,0ffh,0beh,003h,002h,0beh,005h,0ffh,002h,002h,0beh,007h,0ffh,002h,002h	; 7760  ................
	defb 0beh,005h,0ffh,0beh,003h,002h,0beh,005h,0ffh,0beh,023h,002h,0cbh,0cbh,0beh,003h	; 7770  ..........#.....
	defb 002h,0cbh,002h,0beh,004h,0cbh,002h,002h,0cbh,000h,0fdh,000h,0beh,003h,0fdh,000h	; 7780  ................
	defb 0fdh,0afh,0fdh,0b3h,0fdh,000h,0fdh,0fdh,0afh,0fdh,000h,0fdh,000h,0fdh,0fdh,0afh	; 7790  ................
	defb 0fdh,0b0h,0fdh,0b4h,0beh,004h,0fdh,0afh,0fdh,0afh,0fdh,0fdh,000h,0fdh,0b0h,0beh	; 77a0  ................
	defb 003h,0fdh,0b0h,0fdh,0afh,0fdh,0fdh,000h,0fdh,000h,0fdh,000h,0fdh,0fdh,0afh,0fdh	; 77b0  ................
	defb 0b1h,0fdh,0b4h,0fdh,0bdh,0b1h,0c9h,0b3h,0c9h,000h,0c9h,0c9h,000h,0c9h,0b9h,0fdh	; 77c0  ................
	defb 0b3h,0fdh,0fdh,0b3h,0fdh,0fdh,0b4h,0fdh,000h,0fdh,0bdh,000h,0fdh,0fdh,000h,0fdh	; 77d0  ................
	defb 0fdh,0afh,0fdh,000h,0fdh,0bdh,0bdh,0b6h,0beh,006h,0c9h,0afh,0c9h,0b3h,0c9h,0c9h	; 77e0  ................
	defb 0b6h,0fdh,0bdh,0fdh,0afh,0fdh,0b0h,0fdh,0fdh,0afh,0fdh,000h,0fdh,000h,0fdh,0b4h	; 77f0  ................
	defb 0beh,004h,0fdh,0b2h,0beh,003h,0fdh,0b2h,0fdh,000h,0fdh,0afh,0fdh,0afh,0fdh,0fdh	; 7800  ................
	defb 000h,0fdh,000h,0fdh,000h,0fdh,0fdh,0b2h,0fdh,0fdh,000h,0fdh,0fdh,0b0h,0fdh,0fdh	; 7810  ................
	defb 000h,0fdh,0fdh,0b0h,0beh,005h,0fdh,0b1h,0c9h,000h,0c9h,000h,0c9h,0b7h,0c9h,0c9h	; 7820  ................
	defb 000h,0c9h,0bdh,0b1h,0fdh,0fdh,000h,0fdh,0fdh,0b1h,0fdh,0fdh,0afh,0fdh,0b6h,0beh	; 7830  ................
	defb 004h,0fdh,0afh,0fdh,0b1h,0fdh,0fdh,000h,0fdh,0b0h,0fdh,0b2h,0fdh,0afh,0fdh,0fdh	; 7840  ................
	defb 000h,0fdh,0afh,0beh,003h,0fdh,0b2h,0fdh,0fdh,000h,0fdh,0fdh,0b0h,0fdh,0fdh,000h	; 7850  ................
	defb 0fdh,0fdh,0b0h,0beh,005h,0fdh,0bdh,0afh,0c9h,000h,0c9h,0c9h,0bdh,0b1h,0fdh,0afh	; 7860  ................
	defb 0fdh,0b1h,0fdh,0fdh,0b5h,0fdh,0fdh,0afh,0fdh,0bdh,0bdh,0b4h,0fdh,0bdh,0bdh,0b5h	; 7870  ................
	defb 0c9h,000h,0c9h,0b3h,0fdh,0afh,0fdh,0fdh,000h,0fdh,0afh,0fdh,0b0h,0fdh,0b2h,0beh	; 7880  ................
	defb 004h,0fdh,000h,0fdh,000h,0fdh,0fdh,0afh,0fdh,000h,0beh,004h,0fdh,0afh,0fdh,000h	; 7890  ................
	defb 0beh,004h,0fdh,0afh,0fdh,000h,0fdh,0afh,0fdh,0fdh,000h,0fdh,0b6h,0fdh,0afh,0fdh	; 78a0  ................
	defb 0fdh,000h,0fdh,0afh,0beh,003h,0fdh,000h,0fdh,0b2h,0fdh,0b2h,0fdh,0fdh,000h,0fdh	; 78b0  ................
	defb 0fdh,0bdh,0afh,0c9h,0afh,0c9h,0afh,0c9h,0afh,0beh,004h,0c9h,000h,0c9h,0afh,0beh	; 78c0  ................
	defb 005h,0fdh,0b0h,0beh,005h,0fdh,0afh,0beh,007h,0fdh,0afh,0beh,005h,0fdh,0b3h,0fdh	; 78d0  ................
	defb 0fdh,0afh,0beh,006h,0fdh,0b0h,0beh,005h,0fdh,0b1h,0beh,003h,0fdh,0b1h,0beh,005h	; 78e0  ................
	defb 0fdh,0b0h,0beh,004h,0fdh,0b9h,0beh,005h,0fdh,0b7h,0c9h,0c9h,000h,0c9h,000h,0c9h	; 78f0  ................
	defb 0c9h,000h,0beh,004h,0c9h,0b0h,0beh,006h,0c9h,0afh,0cbh,002h,002h,0cbh,0cbh,002h	; 7900  ................
	defb 0beh,005h,0cbh,0beh,005h,002h,0b5h,0beh,008h,0b7h,0bdh,0bdh,0bdh,0bdh,0bdh,0bdh	; 7910  ................
	defb 0b5h,0c9h,0c9h,000h,0c9h,0b9h,0beh,008h,06ch,0bdh,0bdh,0bdh,0bdh,0bdh,0bdh,0bdh	; 7920  ........l.......
	defb 0b5h,0beh,008h,024h,0bdh,0bdh,0bdh,0bdh,0bdh,0bdh,0bdh,0bdh,0bdh,0bdh,0bdh,0bdh	; 7930  ...$............
	defb 0bdh,0bdh,0b5h,0c9h,0c9h,000h,0c9h,0bdh,0bdh,0bdh,0bdh,0bdh,0bdh,0bdh,0b9h,0beh	; 7940  ................
	defb 003h,0c9h,0bah,0beh,008h,024h,0bdh,0bdh,0bdh,0bdh,0bdh,0bdh,000h,0c9h,0c9h,000h	; 7950  .....$..........
	defb 0c9h,0bdh,0b0h,0beh,008h,06ch,0bdh,0bdh,0bdh,0bdh,0bdh,0bdh,0beh,004h,0c9h,0afh	; 7960  .....l..........
	defb 0c9h,0c9h,0bdh,0beh,008h,0b7h,0bdh,0bdh,0bdh,0bdh,0bdh,0bdh	; 7970  ............

; ----------------------------------------------------------------------
; DATOS resto_b01: Restos: lo que habia en la memoria al preparar la ROM. Nada
;   los lee
;   0x797c..0x7a00  (132 bytes)
DATA_resto_b01:
	defb 0afh,0ffh,0ffh,0afh,0ffh,0ffh,0afh,0ffh,0ffh,0afh,0ffh,0ffh,0afh,0ffh,0ffh,0afh	; 797c  ................
	defb 0ffh,0ffh,0afh,0ffh,0ffh,0afh,0ffh,0ffh,0afh,0ffh,0ffh,0afh,0ffh,0ffh,0afh,0ffh	; 798c  ................
	defb 0ffh,0afh,0ffh,0ffh,0afh,0ffh,0ffh,0afh,0ffh,0ffh,0afh,0ffh,0ffh,0afh,0ffh,0ffh	; 799c  ................
	defb 0afh,0ffh,0ffh,0afh,0ffh,0ffh,0afh,0ffh,0ffh,0afh,0ffh,0ffh,0afh,0ffh,0ffh,0afh	; 79ac  ................
	defb 0ffh,0ffh,0afh,0ffh,0ffh,0afh,0ffh,0ffh,0afh,0ffh,0ffh,0afh,0ffh,0ffh,0afh,0ffh	; 79bc  ................
	defb 0ffh,0afh,0ffh,0ffh,0afh,0ffh,0ffh,0afh,0ffh,0ffh,0afh,0ffh,0ffh,0afh,0ffh,0ffh	; 79cc  ................
	defb 0bdh,0bdh,0bdh,0bdh,0bdh,0bdh,0bdh,0bdh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 79dc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 79ec  ................
	defb 0ffh,0ffh,0ffh,0ffh	; 79fc

; ======================================================================
; CODIGO 0x7a00..0x7e81  (1153 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== EL ORDENADOR JUEGA =====
; ----------------------------------------------------------------------
e_ordenador:		; Con que palo, con que fuerza y hacia donde
	jp ordenador		;7a00   ; prueba golpes hasta que uno le vale, y ese es el que da
ordenador:		; Prueba golpes hasta que uno le vale, y ese es el que da
	ld c,006h		;7a03
	ld a,(0c0dbh)		;7a05   ; 0xC0DB golpes del 2 en este hoyo
	ld b,a			;7a08
	ld a,(0c0dah)		;7a09   ; cuatro pruebas si va ganando, y seis si no
	sub b			;7a0c
	jr c,ordenador_7A11		;7a0d
	dec c			;7a0f
	dec c			;7a10
ordenador_7A11:
	ld a,c			;7a11
	ld (0db8ah),a		;7a12   ; 0xDB8A pruebas que le quedan al ordenador
	xor a			;7a15
	ld (0dd45h),a		;7a16   ; 0xDD45 pruebas malas seguidas
	ld hl,0db98h		;7a19   ; 0xDB98 donde ha caido la prueba: X
	ld (hl),0ffh		;7a1c
	ld de,0db99h		;7a1e   ; el resultado de antes, borrado
	ld bc,0000ch		;7a21   ; doce bytes
	ldir		;7a24   ; copiado
	ld a,(0c0e4h)		;7a26   ; 0xC0E4 si se ve el green de cerca
	and a			;7a29   ; ¿se ve el hoyo entero?
	jp nz,ordenador_en_el_green		;7a2a   ; con el putter
	ld hl,07e81h		;7a2d   ; los de EAST
	ld a,(0d07ch)		;7a30   ; 0xD07C campo: 0 EAST, 1 WEST
	and a			;7a33   ; ¿EAST?
	jr z,ordenador_adonde		;7a34   ; los sitios a los que apunta en este hoyo
	ld hl,07f11h		;7a36   ; los de WEST
ordenador_adonde:		; Los sitios a los que apunta en este hoyo
	ld a,(0c0edh)		;7a39   ; 0xC0ED el hoyo, de 0 a 17
	rlca			;7a3c   ; x2
	rlca			;7a3d   ; x4
	rlca			;7a3e   ; x8
	ld c,a			;7a3f
	ld b,000h		;7a40
	add hl,bc			;7a42
	ld a,(0d68eh)		;7a43   ; y si no, la bandera
	ld (0db8bh),a		;7a46   ; 0xDB8B adonde apunta: X
	ld a,(0d68fh)		;7a49   ; 0xD68F el agujero en el hoyo: Y
	ld (0db8ch),a		;7a4c   ; 0xDB8C adonde apunta: Y
	xor a			;7a4f
	ld (0db8dh),a		;7a50   ; 0xDB8D adonde apunta: Y, alto
	ld a,005h		;7a53   ; a cinco puntos
	ld (0db8eh),a		;7a55   ; le vale a menos de 5
ordenador_llega:		; El primero de la lista que quede al alcance
	push hl			;7a58
	call distancia_al_objetivo		;7a59   ; HL
	ld (0db93h),hl		;7a5c   ; 0xDB93 la distancia al objetivo
	ld b,l			;7a5f
	ld d,000h		;7a60
	ld e,093h		;7a62   ; a menos de 147
	and a			;7a64
	sbc hl,de		;7a65
	pop hl			;7a67
	jr c,ordenador_palo		;7a68   ; el palo mas corto que llega
	ld de,0db8bh		;7a6a   ; 0xDB8B adonde apunta: X
	ld bc,00004h		;7a6d   ; el sitio siguiente
	ldir		;7a70   ; copiado
	jr ordenador_llega		;7a72   ; el primero de la lista que quede al alcance
ordenador_palo:		; El palo mas corto que llega
	ld hl,07fa1h		;7a74   ; del SW a la madera 1
ordenador_palo_otro:		; El que sigue
	ld c,(hl)			;7a77
	inc hl			;7a78
	ld a,(hl)			;7a79
	inc hl			;7a7a
	inc hl			;7a7b
	inc hl			;7a7c
	cp b			;7a7d   ; llega con eso?
	jr c,ordenador_palo_otro		;7a7e   ; el que sigue
	ld a,c			;7a80
	cp 004h		;7a81   ; las maderas 5 y 6 y los hierros 1 y 2 no los usa
	jr c,ordenador_palo_ya		;7a83   ; ese
	cp 008h		;7a85
	jr c,ordenador_palo_otro		;7a87   ; el que sigue
ordenador_palo_ya:		; Ese
	ld (0db91h),a		;7a89   ; 0xDB91 el palo que prueba
	ld a,(0d5fah)		;7a8c   ; 0xD5FA donde esta la bola del 2
	cp 003h		;7a8f   ; ¿arena?
	jr nz,ordenador_palo_ya_7A98		;7a91
	ld a,010h		;7a93   ; desde la arena, siempre el SW
	ld (0db91h),a		;7a95   ; 0xDB91 el palo que prueba
ordenador_palo_ya_7A98:
	dec hl			;7a98
	ld a,(hl)			;7a99
	ld (0db96h),a		;7a9a   ; 0xDB96 y las centesimas
	dec hl			;7a9d
	ld a,(hl)			;7a9e
	ld c,a			;7a9f
	ld (0db95h),a		;7aa0   ; 0xDB95 lo que da el palo por punto de potencia
	call fuerza_para		;7aa3   ; cuantos puntos de potencia hacen falta para B, a C puntos y tantas cen
	ld a,(0d5fah)		;7aa6   ; 0xD5FA donde esta la bola del 2
	cp 003h		;7aa9   ; ¿arena?
	jr nz,ordenador_palo_ya_7AB2		;7aab
	ld a,02fh		;7aad   ; y con toda la fuerza
	ld (0db92h),a		;7aaf   ; 0xDB92 la potencia que prueba
ordenador_palo_ya_7AB2:
	call rumbo_al_objetivo		;7ab2   ; desde la bola
	ld (0db90h),a		;7ab5   ; 0xDB90 el rumbo que prueba
	ld (0dd46h),a		;7ab8   ; 0xDD46 el rumbo de partida
	ld a,003h		;7abb
	ld (0dd47h),a		;7abd   ; 0xDD47 cuanto se aparta
ordenador_prueba:		; Da un golpe y mira donde cae
	call da_un_golpe_de_prueba		;7ac0   ; la fisica entera, sin pintar nada
	ld a,(0db9bh)		;7ac3   ; 0xDB9B que habia donde ha caido
	cp 005h		;7ac6   ; fuera o al agua?
	jr z,ordenador_se_aparta		;7ac8   ; gira a un lado y a otro, cada vez mas
	cp 004h		;7aca   ; ¿agua?
	jr z,ordenador_se_aparta		;7acc   ; gira a un lado y a otro, cada vez mas
	bit 7,a		;7ace   ; le ha dado a un arbol?
	jr z,ordenador_mira		;7ad0   ; ha quedado bastante cerca?
	call distancia_de_la_prueba		;7ad2   ; de donde ha caido a donde se queria
	push hl			;7ad5
	call distancia_andada		;7ad6   ; lo que ha recorrido la prueba
	pop de			;7ad9
	and a			;7ada
	sbc hl,de		;7adb   ; ha caido mas lejos de lo que estaba?
	jr c,ordenador_mira		;7add   ; ha quedado bastante cerca?
ordenador_se_aparta:		; Gira a un lado y a otro, cada vez mas
	ld a,(0dd47h)		;7adf   ; 0xDD47 cuanto se aparta
	and a			;7ae2
	jp p,ordenador_se_aparta_7AEC		;7ae3   ; a este lado o al otro?
	ld b,a			;7ae6
	neg		;7ae7   ; en positivo
	add a,a			;7ae9   ; x2
	jr ordenador_se_aparta_7AEF		;7aea
ordenador_se_aparta_7AEC:
	ld b,a			;7aec
	neg		;7aed   ; en positivo
ordenador_se_aparta_7AEF:
	ld (0dd47h),a		;7aef   ; 0xDD47 cuanto se aparta
	ld a,(0dd46h)		;7af2   ; 0xDD46 el rumbo de partida
	add a,b			;7af5
	ld (0db90h),a		;7af6   ; 0xDB90 el rumbo que prueba
	ld a,(0dd45h)		;7af9   ; 0xDD45 pruebas malas seguidas
	inc a			;7afc
	ld (0dd45h),a		;7afd   ; 0xDD45 pruebas malas seguidas
	cp 003h		;7b00   ; tres seguidas: gasta una prueba
	jr nz,ordenador_prueba		;7b02   ; da un golpe y mira donde cae
	xor a			;7b04
	ld (0dd45h),a		;7b05   ; 0xDD45 pruebas malas seguidas
	ld a,(0db8ah)		;7b08   ; 0xDB8A pruebas que le quedan al ordenador
	dec a			;7b0b
	jr z,ordenador_prueba		;7b0c   ; da un golpe y mira donde cae
	ld (0db8ah),a		;7b0e   ; 0xDB8A pruebas que le quedan al ordenador
	jr ordenador_prueba		;7b11   ; da un golpe y mira donde cae
ordenador_mira:		; Ha quedado bastante cerca?
	ld a,(0db9bh)		;7b13   ; 0xDB9B que habia donde ha caido
	cp 007h		;7b16   ; ¿el green?
	jp z,ordenador_decide		;7b18   ; en el green: ya vale
	call distancia_de_la_prueba		;7b1b   ; de donde ha caido a donde se queria
	ld a,h			;7b1e
	and a			;7b1f
	jr nz,ordenador_la_mejor		;7b20   ; se guarda la que mas se acerca
	ld a,(0db8eh)		;7b22   ; 0xDB8E a que distancia le vale
	cp l			;7b25   ; bastante cerca?
	jp nc,ordenador_decide		;7b26   ; deja puestos el palo, el rumbo y la fuerza
ordenador_la_mejor:		; Se guarda la que mas se acerca
	call distancia_de_la_prueba		;7b29   ; de donde ha caido a donde se queria
	push hl			;7b2c
	ld de,(0db9dh)		;7b2d   ; 0xDB9D a que distancia quedo la mejor
	and a			;7b31
	sbc hl,de		;7b32   ; mas cerca que la mejor?
	pop hl			;7b34
	jr nc,ordenador_repite		;7b35   ; con lo aprendido
	ld (0db9dh),hl		;7b37   ; 0xDB9D a que distancia quedo la mejor
	ld a,(0db9bh)		;7b3a   ; 0xDB9B que habia donde ha caido
	ld (0db9ch),a		;7b3d   ; 0xDB9C lo de la mejor prueba
	ld a,(0db9fh)		;7b40   ; 0xDB9F el rumbo de la prueba
	ld (0dba0h),a		;7b43   ; 0xDBA0 el rumbo de la mejor
	ld a,(0dba3h)		;7b46   ; 0xDBA3 la potencia de la prueba
	ld (0dba4h),a		;7b49   ; 0xDBA4 la potencia de la mejor
	ld a,(0dba1h)		;7b4c   ; 0xDBA1 el palo de la prueba
	ld (0dba2h),a		;7b4f   ; 0xDBA2 el palo de la mejor
ordenador_repite:		; Con lo aprendido
	ld a,(0dba2h)		;7b52   ; 0xDBA2 el palo de la mejor
	ld (0db91h),a		;7b55   ; 0xDB91 el palo que prueba
	ld a,(0dba0h)		;7b58   ; 0xDBA0 el rumbo de la mejor
	ld (0db90h),a		;7b5b   ; 0xDB90 el rumbo que prueba
	ld a,(0dba4h)		;7b5e   ; 0xDBA4 la potencia de la mejor
	ld (0db92h),a		;7b61   ; 0xDB92 la potencia que prueba
	ld a,(0db8ah)		;7b64   ; sin mas pruebas: la mejor que tenga
	dec a			;7b67
	jp z,ordenador_decide		;7b68   ; deja puestos el palo, el rumbo y la fuerza
	ld (0db8ah),a		;7b6b   ; 0xDB8A pruebas que le quedan al ordenador
	call distancia_andada		;7b6e   ; lo que ha recorrido la prueba
	ex de,hl			;7b71
	ld hl,(0db93h)		;7b72   ; 0xDB93 la distancia al objetivo
	ld a,(0dba1h)		;7b75   ; 0xDBA1 el palo de la prueba
	and a			;7b78
	sbc hl,de		;7b79   ; corta o larga?
	jr nc,ordenador_palo_mas_largo		;7b7b   ; no llega ni con todo
ordenador_palo_mas_corto:		; Se ha pasado con el minimo
	inc a			;7b7d
	cp 011h		;7b7e   ; mas corto que el SW no hay
	jr nc,ordenador_menos_fuerza		;7b80   ; se ha pasado
	cp 004h		;7b82   ; estos no los lleva
	jr z,ordenador_palo_mas_corto		;7b84   ; se ha pasado con el minimo
	cp 005h		;7b86
	jr z,ordenador_palo_mas_corto		;7b88   ; se ha pasado con el minimo
	cp 006h		;7b8a
	jr z,ordenador_palo_mas_corto		;7b8c   ; se ha pasado con el minimo
	cp 007h		;7b8e
	jr z,ordenador_palo_mas_corto		;7b90   ; se ha pasado con el minimo
	jr ordenador_otro_palo		;7b92   ; cambia
ordenador_menos_fuerza:		; Se ha pasado
	ld a,l			;7b94
	neg		;7b95   ; en positivo
	ld b,a			;7b97
	ld a,(0db95h)		;7b98   ; 0xDB95 lo que da el palo por punto de potencia
	ld c,a			;7b9b
	ld a,(0db92h)		;7b9c   ; 0xDB92 la potencia que prueba
	push af			;7b9f
	call fuerza_para		;7ba0   ; cuantos puntos de potencia hacen falta para B, a C puntos y tantas cen
	ld a,(0db92h)		;7ba3   ; 0xDB92 la potencia que prueba
	ld b,a			;7ba6
	pop af			;7ba7
	sub b			;7ba8
	jr nc,ordenador_menos_fuerza_7BAD		;7ba9
	ld a,001h		;7bab   ; por lo menos, uno
ordenador_menos_fuerza_7BAD:
	ld b,a			;7bad
	ld a,(0d5fah)		;7bae   ; 0xD5FA donde esta la bola del 2
	cp 003h		;7bb1   ; ¿arena?
	ld a,b			;7bb3
	jr nz,ordenador_menos_fuerza_7BB8		;7bb4
	ld a,027h		;7bb6   ; desde la arena, siempre 39
ordenador_menos_fuerza_7BB8:
	ld (0db92h),a		;7bb8   ; 0xDB92 la potencia que prueba
	jr ordenador_corrige_rumbo		;7bbb   ; la mitad de lo que se ha ido
ordenador_palo_mas_largo:		; No llega ni con todo
	sub 001h		;7bbd
	jr c,ordenador_mas_fuerza		;7bbf   ; se ha quedado corto
	cp 004h		;7bc1   ; estos no los lleva
	jr z,ordenador_palo_mas_largo		;7bc3   ; no llega ni con todo
	cp 005h		;7bc5
	jr z,ordenador_palo_mas_largo		;7bc7   ; no llega ni con todo
	cp 006h		;7bc9
	jr z,ordenador_palo_mas_largo		;7bcb   ; no llega ni con todo
	cp 007h		;7bcd
	jr z,ordenador_palo_mas_largo		;7bcf   ; no llega ni con todo
	jr ordenador_otro_palo		;7bd1   ; cambia
ordenador_mas_fuerza:		; Se ha quedado corto
	ld b,l			;7bd3
	ld a,(0db95h)		;7bd4   ; 0xDB95 lo que da el palo por punto de potencia
	ld c,a			;7bd7
	ld a,(0db92h)		;7bd8   ; 0xDB92 la potencia que prueba
	push af			;7bdb
	call fuerza_para		;7bdc   ; cuantos puntos de potencia hacen falta para B, a C puntos y tantas cen
	pop af			;7bdf
	ld b,a			;7be0
	ld a,(0db92h)		;7be1   ; 0xDB92 la potencia que prueba
	add a,b			;7be4
	cp 030h		;7be5   ; 47 como mucho
	jr c,ordenador_menos_fuerza_7BAD		;7be7
	ld a,02fh		;7be9
	jr ordenador_menos_fuerza_7BAD		;7beb
ordenador_otro_palo:		; Cambia
	ld b,a			;7bed
	ld a,(0d5fah)		;7bee   ; 0xD5FA donde esta la bola del 2
	cp 003h		;7bf1   ; ¿arena?
	ld a,b			;7bf3
	jr nz,ordenador_otro_palo_7BF8		;7bf4
	ld a,010h		;7bf6   ; el SW
ordenador_otro_palo_7BF8:
	ld hl,07fe1h		;7bf8
	sla a		;7bfb
	sla a		;7bfd
	ld e,a			;7bff
	ld d,000h		;7c00
	and a			;7c02
	sbc hl,de		;7c03
	ld a,(hl)			;7c05
	ld (0db91h),a		;7c06   ; 0xDB91 el palo que prueba
ordenador_corrige_rumbo:		; La mitad de lo que se ha ido
	call rumbo_andado		;7c09   ; el que ha llevado la prueba
	ld b,a			;7c0c
	ld a,(0db9fh)		;7c0d   ; 0xDB9F el rumbo de la prueba
	sub b			;7c10
	jr nc,ordenador_corrige_rumbo_7C24		;7c11
	neg		;7c13   ; en positivo
	bit 7,a		;7c15   ; por donde es mas corto
	jr z,ordenador_corrige_rumbo_7C1B		;7c17
	neg		;7c19   ; en positivo
ordenador_corrige_rumbo_7C1B:
	srl a		;7c1b
	ld b,a			;7c1d
	ld a,(0db9fh)		;7c1e   ; 0xDB9F el rumbo de la prueba
	sub b			;7c21
	jr ordenador_otra		;7c22   ; otra prueba
ordenador_corrige_rumbo_7C24:
	bit 7,a		;7c24
	jr z,ordenador_corrige_rumbo_7C2A		;7c26
	neg		;7c28   ; en positivo
ordenador_corrige_rumbo_7C2A:
	srl a		;7c2a
	ld b,a			;7c2c
	ld a,(0db9fh)		;7c2d   ; 0xDB9F el rumbo de la prueba
	add a,b			;7c30
ordenador_otra:		; Otra prueba
	ld (0db90h),a		;7c31   ; 0xDB90 el rumbo que prueba
	jp ordenador_prueba		;7c34   ; da un golpe y mira donde cae
ordenador_en_el_green:		; Con el putter: la fuerza por la distancia, y corrige
	ld a,011h		;7c37   ; el putter
	ld (0db91h),a		;7c39   ; 0xDB91 el palo que prueba
	ld a,(0d685h)		;7c3c   ; 0xD685 el agujero en el green: X
	add a,002h		;7c3f   ; el centro del agujero
	ld (0db8bh),a		;7c41   ; 0xDB8B adonde apunta: X
	ld a,(0d686h)		;7c44   ; 0xD686 el agujero en el green: Y
	inc a			;7c47
	ld (0db8ch),a		;7c48   ; 0xDB8C adonde apunta: Y
	xor a			;7c4b
	ld (0db8dh),a		;7c4c   ; 0xDB8D adonde apunta: Y, alto
	call distancia_al_objetivo		;7c4f   ; HL
	ld (0db93h),hl		;7c52   ; 0xDB93 la distancia al objetivo
	ld b,l			;7c55
	ld a,002h		;7c56   ; dos puntos y medio por punto de potencia
	ld (0db95h),a		;7c58   ; 0xDB95 lo que da el palo por punto de potencia
	ld c,a			;7c5b
	ld a,032h		;7c5c   ; y cincuenta centesimas
	ld (0db96h),a		;7c5e   ; 0xDB96 y las centesimas
	call fuerza_para		;7c61   ; cuantos puntos de potencia hacen falta para B, a C puntos y tantas cen
	call rumbo_al_objetivo		;7c64   ; desde la bola
	ld (0db90h),a		;7c67   ; 0xDB90 el rumbo que prueba
	ld (0dba0h),a		;7c6a   ; 0xDBA0 el rumbo de la mejor
ordenador_patea:		; Da un golpe de prueba en el green
	call da_un_golpe_de_prueba		;7c6d   ; la fisica entera, sin pintar nada
	ld a,(0db9bh)		;7c70   ; 0xDB9B que habia donde ha caido
	cp 008h		;7c73   ; dentro: ya vale
	jr z,ordenador_decide		;7c75   ; deja puestos el palo, el rumbo y la fuerza
	ld a,(0db8ah)		;7c77   ; 0xDB8A pruebas que le quedan al ordenador
	dec a			;7c7a
	jr z,ordenador_decide		;7c7b   ; deja puestos el palo, el rumbo y la fuerza
	ld (0db8ah),a		;7c7d   ; 0xDB8A pruebas que le quedan al ordenador
	call distancia_andada		;7c80   ; lo que ha recorrido la prueba
	ex de,hl			;7c83
	ld hl,(0db93h)		;7c84   ; 0xDB93 la distancia al objetivo
	and a			;7c87
	sbc hl,de		;7c88
	jr nc,ordenador_patea_7CA5		;7c8a
	ld a,l			;7c8c
	neg		;7c8d   ; en positivo
	ld b,a			;7c8f
	ld c,002h		;7c90
	ld a,(0db92h)		;7c92   ; 0xDB92 la potencia que prueba
	push af			;7c95
	call fuerza_para		;7c96   ; cuantos puntos de potencia hacen falta para B, a C puntos y tantas cen
	ld a,(0db92h)		;7c99   ; 0xDB92 la potencia que prueba
	ld b,a			;7c9c
	pop af			;7c9d
	sub b			;7c9e
	jr nc,ordenador_patea_fuerza		;7c9f   ; corrige la fuerza
	ld a,001h		;7ca1   ; por lo menos, uno
	jr ordenador_patea_fuerza		;7ca3   ; corrige la fuerza
ordenador_patea_7CA5:
	ld b,l			;7ca5
	ld c,002h		;7ca6
	ld a,(0db92h)		;7ca8   ; 0xDB92 la potencia que prueba
	push af			;7cab
	call fuerza_para		;7cac   ; cuantos puntos de potencia hacen falta para B, a C puntos y tantas cen
	ld a,(0db92h)		;7caf   ; 0xDB92 la potencia que prueba
	ld b,a			;7cb2
	pop af			;7cb3
	add a,b			;7cb4
	cp 030h		;7cb5   ; 47 como mucho
	jr c,ordenador_patea_fuerza		;7cb7   ; corrige la fuerza
	ld a,02fh		;7cb9
ordenador_patea_fuerza:		; Corrige la fuerza
	ld (0db92h),a		;7cbb   ; 0xDB92 la potencia que prueba
	call rumbo_andado		;7cbe   ; el que ha llevado la prueba
	ld b,a			;7cc1
	ld a,(0dba0h)		;7cc2   ; 0xDBA0 el rumbo de la mejor
	sub b			;7cc5
	jr nc,ordenador_patea_fuerza_7CD9		;7cc6
	neg		;7cc8   ; en positivo
	bit 7,a		;7cca
	jr z,ordenador_patea_fuerza_7CD0		;7ccc
	neg		;7cce   ; en positivo
ordenador_patea_fuerza_7CD0:
	srl a		;7cd0
	ld b,a			;7cd2
	ld a,(0dba0h)		;7cd3   ; 0xDBA0 el rumbo de la mejor
	sub b			;7cd6
	jr ordenador_patea_fuerza_7CE6		;7cd7
ordenador_patea_fuerza_7CD9:
	bit 7,a		;7cd9
	jr z,ordenador_patea_fuerza_7CDF		;7cdb
	neg		;7cdd   ; en positivo
ordenador_patea_fuerza_7CDF:
	srl a		;7cdf
	ld b,a			;7ce1
	ld a,(0dba0h)		;7ce2   ; 0xDBA0 el rumbo de la mejor
	add a,b			;7ce5
ordenador_patea_fuerza_7CE6:
	ld (0db90h),a		;7ce6   ; 0xDB90 el rumbo que prueba
	jp ordenador_patea		;7ce9   ; da un golpe de prueba en el green
ordenador_decide:		; Deja puestos el palo, el rumbo y la fuerza
	ld a,(0db92h)		;7cec   ; 0xDB92 la potencia que prueba
	ld (0c0e1h),a		;7cef   ; 0xC0E1 la potencia, de 0 a 47
	ld a,(0db90h)		;7cf2   ; 0xDB90 el rumbo que prueba
	ld (0d654h),a		;7cf5   ; 0xD654 hacia donde
	ld a,(0db91h)		;7cf8   ; 0xDB91 el palo que prueba
	ld (0c0e0h),a		;7cfb   ; 0xC0E0 el palo
	ld (0c0dfh),a		;7cfe   ; 0xC0DF el palo del 2
	ret			;7d01
da_un_golpe_de_prueba:		; La fisica entera, sin pintar nada
	ld a,001h		;7d02   ; un golpe de prueba
	ld (0d68dh),a		;7d04   ; 0xD68D si el golpe es de prueba, sin pintarlo
	ld a,(0db92h)		;7d07   ; 0xDB92 la potencia que prueba
	ld (0dba3h),a		;7d0a   ; 0xDBA3 la potencia de la prueba
	ld (0c0e1h),a		;7d0d   ; 0xC0E1 la potencia, de 0 a 47
	ld a,(0db91h)		;7d10   ; 0xDB91 el palo que prueba
	ld (0dba1h),a		;7d13   ; 0xDBA1 el palo de la prueba
	ld (0c0e0h),a		;7d16   ; 0xC0E0 el palo
	ld a,(0db90h)		;7d19   ; 0xDB90 el rumbo que prueba
	ld (0db9fh),a		;7d1c   ; 0xDB9F el rumbo de la prueba
	ld (0d654h),a		;7d1f   ; 0xD654 hacia donde
	call 0803ah		;7d22   ; b00 k_golpe: un golpe, de prueba
	xor a			;7d25   ; un golpe de verdad
	ld (0d68dh),a		;7d26   ; 0xD68D si el golpe es de prueba, sin pintarlo
	ret			;7d29
distancia_al_objetivo:		; HL
	call del_objetivo_a_la_bola		;7d2a   ; las dos diferencias
distancia_con_escala:		; Por si iba entre cuatro
	call 08034h		;7d2d   ; b00 k_distancia: la raiz de la suma de los cuadrados
	ld l,a			;7d30
	ld h,000h		;7d31
	ld a,(0db8fh)		;7d33   ; 0xDB8F si la distancia va entre cuatro
	and a			;7d36
	ret z			;7d37
	sla l		;7d38   ; x2
	rl h		;7d3a
	sla l		;7d3c   ; x4
	rl h		;7d3e
	ret			;7d40
distancia_de_la_prueba:		; De donde ha caido a donde se queria
	call del_objetivo_a_la_prueba		;7d41   ; las dos diferencias
	jr distancia_con_escala		;7d44   ; por si iba entre cuatro
distancia_andada:		; Lo que ha recorrido la prueba
	call de_la_prueba_a_la_bola		;7d46   ; las dos diferencias
	jr distancia_con_escala		;7d49   ; por si iba entre cuatro
rumbo_al_objetivo:		; Desde la bola
	call del_objetivo_a_la_bola		;7d4b   ; las dos diferencias
	jp 08037h		;7d4e   ; b00 k_rumbo: el rumbo de dos componentes
rumbo_andado:		; El que ha llevado la prueba
	call de_la_prueba_a_la_bola		;7d51   ; las dos diferencias
	jp 08037h		;7d54   ; b00 k_rumbo: el rumbo de dos componentes
del_objetivo_a_la_bola:		; Las dos diferencias
	ld a,(0c0e4h)		;7d57   ; 0xC0E4 si se ve el green de cerca
	and a			;7d5a   ; ¿se ve el hoyo entero?
	ld a,(0d622h)		;7d5b   ; 0xD622 la bola: X, en puntos
	jr z,del_objetivo_a_la_bola_ya		;7d5e
	ld hl,(0d621h)		;7d60   ; 0xD621 la bola: X
	ld de,(0d686h)		;7d63   ; 0xD686 el agujero en el green: Y
	xor a			;7d67
	ld e,a			;7d68
	sbc hl,de		;7d69
	add hl,hl			;7d6b   ; x2
	add hl,hl			;7d6c   ; x4
	add hl,hl			;7d6d   ; x8
	ld a,h			;7d6e
del_objetivo_a_la_bola_ya:
	ld b,a			;7d6f
	ld hl,(0db8ch)		;7d70   ; 0xDB8C adonde apunta: Y
	ld de,(0d625h)		;7d73   ; 0xD625 la bola: Y, en puntos
	ld a,(0c0e4h)		;7d77   ; 0xC0E4 si se ve el green de cerca
	and a			;7d7a   ; ¿se ve el hoyo entero?
	ld a,(0db8bh)		;7d7b   ; 0xDB8B adonde apunta: X
	jr z,resta_los_dos		;7d7e   ; lo que hay a lo ancho y a lo alto
	push hl			;7d80
	ld hl,(0d624h)		;7d81   ; 0xD624 la bola: Y
	ld de,(0d687h)		;7d84   ; 0xD687 el green en el hoyo: X
	xor a			;7d88
	ld e,a			;7d89
	sbc hl,de		;7d8a
	add hl,hl			;7d8c   ; x2
	add hl,hl			;7d8d   ; x4
	add hl,hl			;7d8e   ; x8
	ld l,h			;7d8f
	ld h,a			;7d90
	ex de,hl			;7d91
	pop hl			;7d92
	ld a,(0db8bh)		;7d93   ; 0xDB8B adonde apunta: X
resta_los_dos:		; Lo que hay a lo ancho y a lo alto
	sub b			;7d96
	jr nc,resta_los_dos_7DBC		;7d97
	neg		;7d99   ; en positivo
	and a			;7d9b
	sbc hl,de		;7d9c
	jr nc,resta_los_dos_7DB5		;7d9e
	ld de,00000h		;7da0
	ex de,hl			;7da3
	and a			;7da4
	sbc hl,de		;7da5
	call cabe_en_un_byte		;7da7   ; si no, lo parte entre cuatro
	ld de,00000h		;7daa
	ex de,hl			;7dad
	and a			;7dae
	sbc hl,de		;7daf
	neg		;7db1   ; en positivo
	jr resta_los_dos_7DD7		;7db3
resta_los_dos_7DB5:
	call cabe_en_un_byte		;7db5   ; si no, lo parte entre cuatro
	neg		;7db8   ; en positivo
	jr resta_los_dos_7DD7		;7dba
resta_los_dos_7DBC:
	and a			;7dbc
	sbc hl,de		;7dbd
	jr nc,resta_los_dos_7DD4		;7dbf
	ld de,00000h		;7dc1
	ex de,hl			;7dc4
	and a			;7dc5
	sbc hl,de		;7dc6
	call cabe_en_un_byte		;7dc8   ; si no, lo parte entre cuatro
	ld de,00000h		;7dcb
	ex de,hl			;7dce
	and a			;7dcf
	sbc hl,de		;7dd0
	jr resta_los_dos_7DD7		;7dd2
resta_los_dos_7DD4:
	call cabe_en_un_byte		;7dd4   ; si no, lo parte entre cuatro
resta_los_dos_7DD7:
	ld e,l			;7dd7
	ld l,a			;7dd8
	ret			;7dd9
del_objetivo_a_la_prueba:		; Las dos diferencias
	ld hl,(0db8ch)		;7dda   ; 0xDB8C adonde apunta: Y
	ld de,(0db99h)		;7ddd   ; 0xDB99 donde ha caido la prueba: Y
	ld a,(0db98h)		;7de1   ; 0xDB98 donde ha caido la prueba: X
	ld b,a			;7de4
	ld a,(0db8bh)		;7de5   ; 0xDB8B adonde apunta: X
	jr resta_los_dos		;7de8   ; lo que hay a lo ancho y a lo alto
de_la_prueba_a_la_bola:		; Las dos diferencias
	ld hl,(0db99h)		;7dea   ; 0xDB99 donde ha caido la prueba: Y
	ld de,(0d625h)		;7ded   ; 0xD625 la bola: Y, en puntos
	ld a,(0d622h)		;7df1   ; 0xD622 la bola: X, en puntos
	ld b,a			;7df4
	ld a,(0c0e4h)		;7df5   ; 0xC0E4 si se ve el green de cerca
	and a			;7df8   ; ¿se ve el hoyo entero?
	ld a,(0db98h)		;7df9   ; 0xDB98 donde ha caido la prueba: X
	jr z,resta_los_dos		;7dfc   ; lo que hay a lo ancho y a lo alto
	push hl			;7dfe
	push af			;7dff
	ld hl,(0d625h)		;7e00   ; 0xD625 la bola: Y, en puntos
	ld a,(0d688h)		;7e03   ; 0xD688 el green en el hoyo: Y
	ld e,a			;7e06
	ld d,000h		;7e07
	and a			;7e09
	sbc hl,de		;7e0a
	sla l		;7e0c   ; x2
	rl h		;7e0e
	sla l		;7e10   ; x4
	rl h		;7e12
	sla l		;7e14   ; x8
	rl h		;7e16
	ex de,hl			;7e18
	ld a,(0d687h)		;7e19   ; 0xD687 el green en el hoyo: X
	ld b,a			;7e1c
	ld a,(0d622h)		;7e1d   ; 0xD622 la bola: X, en puntos
	sub b			;7e20
	rlca			;7e21   ; x2
	rlca			;7e22   ; x4
	rlca			;7e23   ; x8
	ld b,a			;7e24
	pop af			;7e25
	pop hl			;7e26
	jp resta_los_dos		;7e27   ; lo que hay a lo ancho y a lo alto
cabe_en_un_byte:		; Si no, lo parte entre cuatro
	push af			;7e2a
	ld a,001h		;7e2b
	ld (0db8fh),a		;7e2d   ; 0xDB8F si la distancia va entre cuatro
	pop af			;7e30
	cp 040h		;7e31   ; cabe si es menos de 64
	jr nc,cabe_en_un_byte_7E47		;7e33
	push de			;7e35
	push hl			;7e36
	ld de,00040h		;7e37
	sbc hl,de		;7e3a
	pop hl			;7e3c
	pop de			;7e3d
	jr nc,cabe_en_un_byte_7E47		;7e3e
	push af			;7e40
	xor a			;7e41
	ld (0db8fh),a		;7e42   ; 0xDB8F si la distancia va entre cuatro
	pop af			;7e45
	ret			;7e46
cabe_en_un_byte_7E47:
	srl a		;7e47   ; entre 2
	srl a		;7e49   ; entre 4
	srl h		;7e4b   ; entre 2
	rr l		;7e4d
	srl h		;7e4f   ; entre 4
	rr l		;7e51
	ret			;7e53
fuerza_para:		; Cuantos puntos de potencia hacen falta para B, a C puntos y tantas centesimas cada uno
	ld d,000h		;7e54
	xor a			;7e56
	ld (0db97h),a		;7e57   ; 0xDB97 las centesimas que lleva
fuerza_para_otro:		; Un punto mas
	add a,c			;7e5a
	push af			;7e5b
	ld a,(0db96h)		;7e5c   ; 0xDB96 y las centesimas
	ld e,a			;7e5f
	ld a,(0db97h)		;7e60   ; 0xDB97 las centesimas que lleva
	add a,e			;7e63
	ld e,000h		;7e64
	cp 064h		;7e66   ; cien centesimas hacen una
	jr c,fuerza_para_otro_7E6D		;7e68
	sub 064h		;7e6a
	inc e			;7e6c
fuerza_para_otro_7E6D:
	ld (0db97h),a		;7e6d   ; 0xDB97 las centesimas que lleva
	pop af			;7e70
	add a,e			;7e71
	inc d			;7e72
	cp b			;7e73   ; ha llegado?
	jr c,fuerza_para_otro		;7e74   ; un punto mas
	ld a,d			;7e76
	cp 030h		;7e77   ; 47 como mucho
	jr c,fuerza_para_otro_7E7D		;7e79
	ld a,02fh		;7e7b
fuerza_para_otro_7E7D:
	ld (0db92h),a		;7e7d   ; 0xDB92 la potencia que prueba
	ret			;7e80

; ----------------------------------------------------------------------
; DATOS t_adonde_este: Por hoyo de EAST, dos sitios a los que apunta el
;   ordenador antes que a la bandera: X, Y en dos bytes y a que distancia le
;   vale
;   0x7e81..0x7f11  (144 bytes)
DATA_t_adonde_este:
	defb 058h,0a0h,000h,00ah,000h,000h,000h,000h,068h,058h,000h,00ah,000h,000h,000h,000h	; 7e81  X.......hX......
	defb 056h,0a4h,000h,008h,000h,000h,000h,000h,054h,040h,000h,006h,054h,0a0h,000h,00ah	; 7e91  V.......T@..T...
	defb 064h,04ch,000h,00ah,000h,000h,000h,000h,034h,06ch,000h,00ah,048h,0a0h,000h,008h	; 7ea1  dL......4l..H...
	defb 06ch,06ch,000h,008h,04ch,0ceh,000h,008h,064h,0aah,000h,008h,000h,000h,000h,000h	; 7eb1  ll..L...d.......
	defb 034h,0aah,000h,008h,000h,000h,000h,000h,064h,0a8h,000h,006h,000h,000h,000h,000h	; 7ec1  4.......d.......
	defb 06ch,054h,000h,00ah,000h,000h,000h,000h,064h,060h,000h,008h,02ch,0c4h,000h,008h	; 7ed1  lT......d`..,...
	defb 038h,0ach,000h,006h,000h,000h,000h,000h,020h,096h,000h,006h,000h,000h,000h,000h	; 7ee1  8....... .......
	defb 028h,018h,000h,00ah,000h,000h,000h,000h,068h,05ah,000h,00ah,04ch,0b8h,000h,00ah	; 7ef1  (.......hZ..L...
	defb 040h,0a0h,000h,00ah,000h,000h,000h,000h,05ch,050h,000h,00ah,000h,000h,000h,000h	; 7f01  @.......\P......

; ----------------------------------------------------------------------
; DATOS t_adonde_oeste: Lo mismo, de WEST
;   0x7f11..0x7fa1  (144 bytes)
DATA_t_adonde_oeste:
	defb 024h,04ch,000h,00ah,020h,0aeh,000h,00ah,02eh,0a6h,000h,006h,000h,000h,000h,000h	; 7f11  $L.. ...........
	defb 02ch,060h,000h,00ah,040h,0c0h,000h,00ah,05ch,034h,000h,00ah,000h,000h,000h,000h	; 7f21  ,`..@...\4......
	defb 035h,05ch,000h,00ah,04ch,0cch,000h,006h,01eh,0bah,000h,006h,000h,000h,000h,000h	; 7f31  5\..L...........
	defb 038h,0a4h,000h,008h,000h,000h,000h,000h,05ch,03ch,000h,00ah,000h,000h,000h,000h	; 7f41  8.......\<......
	defb 06ch,09ch,000h,00ah,000h,000h,000h,000h,05ch,03ch,000h,00ah,000h,000h,000h,000h	; 7f51  l.......\<......
	defb 082h,074h,000h,00ah,090h,0dch,000h,006h,070h,040h,000h,008h,098h,0a0h,000h,006h	; 7f61  .t......p@......
	defb 05ch,080h,000h,006h,000h,000h,000h,000h,064h,080h,000h,006h,000h,000h,000h,000h	; 7f71  \.......d.......
	defb 058h,058h,000h,00ah,06ch,0a4h,000h,00ah,030h,048h,000h,00ah,000h,000h,000h,000h	; 7f81  XX..l...0H......
	defb 080h,0a8h,000h,00ah,000h,000h,000h,000h,058h,068h,000h,006h,000h,000h,000h,000h	; 7f91  ........Xh......

; ----------------------------------------------------------------------
; DATOS t_alcances: Por palo, del ultimo al primero: cual es, hasta donde
;   llega y lo que anda por punto de potencia, en puntos y centesimas
;   0x7fa1..0x7fe5  (68 bytes)
DATA_t_alcances:
	defb 010h,02ch,000h,05ch,00fh,03bh,001h,017h,00eh,042h,001h,026h,00dh,04ah,001h,035h	; 7fa1  .,.\.....B.&.J.5
	defb 00ch,051h,001h,044h,00bh,058h,001h,054h,00ah,060h,001h,063h,009h,067h,002h,00eh	; 7fb1  .Q.D.X.T.`.c.g..
	defb 008h,06eh,002h,01eh,007h,076h,002h,02dh,006h,07dh,002h,03ch,005h,081h,002h,044h	; 7fc1  .n...v.-.}.<...D
	defb 004h,084h,002h,04ch,003h,088h,002h,053h,002h,08ch,002h,05bh,001h,08fh,002h,063h	; 7fd1  ...L...S...[...c
	defb 000h,093h,003h,006h	; 7fe1

; ----------------------------------------------------------------------
; DATOS relleno_b01_2: Sin usar: todo FF
;   0x7fe5..0x8000  (27 bytes)
DATA_relleno_b01_2:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7fe5  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7ff5  ...........
