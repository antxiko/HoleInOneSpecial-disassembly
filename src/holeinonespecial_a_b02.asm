; ==========================================================================
; Hole in One Special - HAL Laboratory (1987) - MSX2 - MegaROM de 128 KB (ASCII 16 KB) - la otra version - banco 02
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x04000


; ======================================================================
; CODIGO 0x4000..0x417e  (382 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== LA PORTADA =====
; ----------------------------------------------------------------------
e_portada:
	jp portada_empieza		;4000   ; todo a cero y sube el rotulo
e_felicita:
	jp felicitacion		;4003   ; CONGRATULATIONS, el que ha ganado y lo que hizo cada dia
e_menu:
	jp vuelve_al_menu		;4006   ; despues de la demostracion
portada_empieza:		; Todo a cero y sube el rotulo
	xor a			;4009
	ld (0d17fh),a		;400a   ; 0xD17F que golfista lleva el ordenador
	ld (0d0abh),a		;400d   ; 0xD0AB handicap del 1
	ld (0d0ach),a		;4010   ; 0xD0AC handicap del 2
	ld bc,00067h		;4013   ; los totales, a cero
	ld hl,0dc72h		;4016   ; 0xDC72 el total de cada golfista
	ld (hl),000h		;4019
	ld d,h			;401b
	ld e,l			;401c
	inc de			;401d
	ldir		;401e   ; copiado
	call portada_sube		;4020   ; el rotulo, subiendo
	call 08022h		;4023   ; b00 k_con_scroll: la fila de una casilla, contando con lo que ha corrido
	call portada_a_cero		;4026   ; las opciones, a la primera
	call pinta_portada		;4029   ; los bordes, el rotulo y la firma
portada_menu:		; Espera el boton
	ld a,002h		;402c   ; la musica de la portada
	call 0801fh		;402e   ; la musica de la portada
	ld bc,00384h		;4031   ; 900 cuadros: 15 segundos
portada_espera:		; 15 segundos
	call 08019h		;4034   ; b00 k_mando: lo que se pulsa
	inc a			;4037
	jp z,menu		;4038   ; corre un poco y salen las tres lineas
	call 08031h		;403b   ; b00 k_cuadro: espera uno
	dec bc			;403e
	ld a,b			;403f
	or c			;4040
	jr nz,portada_espera		;4041   ; nadie toca nada: la demostracion
	ld a,0ffh		;4043   ; la demostracion
	ld (0d329h),a		;4045   ; 0xD329 si es la demostracion
portada_sale:		; Calla y vuelve
	xor a			;4048
	jp 0801fh		;4049   ; b00 k_suena: una pista
portada_con_nombres:		; Con F1: tambien se escriben los nombres
	ld a,0ffh		;404c
	ld (0d3b7h),a		;404e   ; 0xD3B7 si se han escrito los nombres
	jr portada_sale		;4051   ; calla y vuelve
sin_uso_portada:		; No la llama nadie
	ld a,(0d07bh)		;4053   ; 0xD07B juego: 0 por golpes, 1 por hoyos, 2 a 5 torneo de 1 a 4 dias
	cp 002h		;4056   ; ¿un torneo?
	jr nc,portada_con_nombres		;4058   ; con F1
	jr portada_sale		;405a   ; calla y vuelve
portada_sube:		; 128 pasos de dos lineas
	call portada_monta		;405c   ; el rotulo y la firma, en la memoria
	ld b,080h		;405f   ; 256 lineas
portada_sube_paso:		; Dos lineas
	ld a,(0c0ebh)		;4061   ; 0xC0EB la linea que se ve arriba
	sub 008h		;4064
	ld c,a			;4066
	and 007h		;4067   ; una fila entera?
	push bc			;4069
	call z,portada_fila		;406a   ; la fila que asoma
	pop bc			;406d
	call 08031h		;406e   ; b00 k_cuadro: espera uno
	xor a			;4071
	call 0801ch		;4072   ; b00 k_corre_dos: el campo, dos lineas
	djnz portada_sube_paso		;4075   ; dos lineas
	ret			;4077
portada_fila:		; La fila que asoma
	ld de,(0cc79h)		;4078   ; 0xCC79 por donde va el texto de la portada
	ld a,c			;407c
	rrca			;407d
	rrca			;407e
	rrca			;407f
	ld h,a			;4080
	ld l,000h		;4081
	ld b,020h		;4083   ; 32 casillas
portada_fila_casilla:		; 32 casillas
	ld a,(de)			;4085
	call 08013h		;4086   ; b00 k_casilla: una casilla de la hoja
	inc de			;4089
	inc l			;408a
	djnz portada_fila_casilla		;408b   ; 32 casillas
	ex de,hl			;408d
	ld de,00040h		;408e
	and a			;4091
	sbc hl,de		;4092
	ld (0cc79h),hl		;4094   ; 0xCC79 por donde va el texto de la portada
	ret			;4097
portada_monta:		; El rotulo y la firma, en la memoria
	ld hl,0d05bh		;4098
	ld (0cc79h),hl		;409b   ; 0xCC79 por donde va el texto de la portada
	ld hl,0cc7bh		;409e   ; 0xCC7B el texto de la portada, desplegado
	ld d,h			;40a1
	ld e,l			;40a2
	inc de			;40a3
	ld (hl),020h		;40a4   ; todo blancos
	ld bc,003ffh		;40a6   ; 1.024 casillas
	ldir		;40a9   ; copiado
	ld hl,0cc7bh		;40ab   ; 0xCC7B el texto de la portada, desplegado
	ld a,05fh		;40ae   ; la raya de los dos lados
	ld b,020h		;40b0
	ld de,00020h		;40b2
portada_monta_40B5:
	ld (hl),a			;40b5
	add hl,de			;40b6
	dec hl			;40b7
	ld (hl),a			;40b8
	inc hl			;40b9
	djnz portada_monta_40B5		;40ba
	ld hl,0cd1ch		;40bc   ; el rotulo, 13 filas de 30
	ld de,04558h		;40bf
	ld bc,00d1eh		;40c2   ; 13 filas de 30
	call copia_bloque		;40c5   ; el rotulo, en su sitio del texto
	ld hl,(0cc79h)		;40c8   ; 0xCC79 por donde va el texto de la portada
	push hl			;40cb
	ld a,(0c0ebh)		;40cc   ; 0xC0EB la linea que se ve arriba
	sub 008h		;40cf
	ld c,a			;40d1
	and 007h		;40d2
	call nz,portada_fila		;40d4   ; la fila que asoma
	pop hl			;40d7
	ld (0cc79h),hl		;40d8   ; 0xCC79 por donde va el texto de la portada
	ld hl,043c6h		;40db
	ld de,0cee1h		;40de   ; y debajo, @1987 HAL LABORATORY
portada_monta_40E1:
	ld a,(hl)			;40e1
	inc hl			;40e2
	cp 024h		;40e3   ; un $ acaba el texto
	ret z			;40e5
	ld (de),a			;40e6
	inc de			;40e7
	jr portada_monta_40E1		;40e8
copia_bloque:		; El rotulo, en su sitio del texto
	push de			;40ea
	exx			;40eb   ; cambia de registros
	pop hl			;40ec
	exx			;40ed   ; cambia de registros
	ld de,00020h		;40ee
copia_bloque_fila:		; Y salta a la fila siguiente
	push bc			;40f1
	push hl			;40f2
	ld b,c			;40f3
copia_bloque_fila_40F4:
	exx			;40f4   ; cambia de registros
	ld a,(hl)			;40f5
	inc hl			;40f6
	exx			;40f7   ; cambia de registros
	ld (hl),a			;40f8
	inc hl			;40f9
	djnz copia_bloque_fila_40F4		;40fa
	pop hl			;40fc
	pop bc			;40fd
	add hl,de			;40fe
	djnz copia_bloque_fila		;40ff   ; y salta a la fila siguiente
	ret			;4101
menu:		; Corre un poco y salen las tres lineas
	xor a			;4102
	call 0801fh		;4103   ; b00 k_suena: una pista
	ld b,008h		;4106
	ld a,001h		;4108
menu_corre:		; 16 lineas, para hacer sitio
	call 0801ch		;410a   ; b00 k_corre_dos: el campo, dos lineas
	push af			;410d
	call 08031h		;410e   ; b00 k_cuadro: espera uno
	pop af			;4111
	djnz menu_corre		;4112   ; 16 lineas, para hacer sitio
	xor a			;4114
menu_lineas:		; PLAYER, GAME y COURSE
	push af			;4115
	push af			;4116
	ld hl,04292h		;4117
	call palabra_a_de		;411a   ; DE = la palabra A de HL
	pop af			;411d
	push de			;411e
	ld hl,0428ch		;411f
	call palabra_a_de		;4122   ; DE = la palabra A de HL
	ex de,hl			;4125
	inc hl			;4126
	pop de			;4127
	call k_texto		;4128   ; DE
	pop af			;412b
	inc a			;412c
	cp 003h		;412d
	jr nz,menu_lineas		;412f   ; PLAYER, GAME y COURSE
	call menu_pinta_todo		;4131   ; las tres
menu_tecla:		; Arriba, abajo, izquierda y derecha
	call menu_mando		;4134   ; solo cuando cambia
	inc a			;4137
	jp z,menu_elegido		;4138   ; se empieza
	dec a			;413b
	cp 00ah		;413c   ; F1
	jp z,portada_con_nombres		;413e   ; con F1
	ld hl,menu_tecla		;4141   ; F1
	push hl			;4144
	cp 001h		;4145   ; arriba
	jr z,$+96		;4147
	cp 005h		;4149   ; abajo
	jp z,menu_baja		;414b   ; a la linea siguiente
	cp 003h		;414e   ; derecha
	jp z,menu_derecha		;4150   ; la opcion siguiente
	cp 007h		;4153   ; izquierda
	jp z,menu_izquierda		;4155   ; la opcion de antes
	ret			;4158
menu_elegido:		; Se empieza
	call 08016h		;4159   ; b00 k_azar: un numero al azar
	ld a,(0c0dch)		;415c   ; el dia que va a hacer, segun el nivel
	rrca			;415f   ; acarreo si juegan dos
	ld l,a			;4160
	ld h,000h		;4161
	ld d,h			;4163
	ld e,l			;4164
	add hl,hl			;4165
	add hl,de			;4166
	ld de,0417eh		;4167
	add hl,de			;416a
	ld c,000h		;416b
	ld a,(0d31ah)		;416d   ; 0xD31A el azar
	cp (hl)			;4170   ; sol?
	jr c,menu_elegido_ya		;4171
	inc hl			;4173
	inc c			;4174
	cp (hl)			;4175   ; nubes?
	jr c,menu_elegido_ya		;4176
	inc c			;4178
menu_elegido_ya:
	ld a,c			;4179
	ld (0d67fh),a		;417a   ; 0xD67F el dia que hace: 0, 1 o 2
	ret			;417d

; ----------------------------------------------------------------------
; DATOS t_dia_que_hace_menu: Por nivel: 70, 20 y 10 por ciento; 60, 25 y 15; y
;   50, 30 y 20. Pero se comparan como si fueran sumando: el segundo no sale
;   nunca
;   0x417e..0x4187  (9 bytes)
DATA_t_dia_que_hace_menu:
	defb 0b3h,033h,01ah,09ah,040h,026h,080h,04dh,033h	; 417e  .3..@&.M3

; ======================================================================
; CODIGO 0x4187..0x428c  (261 bytes)
; ======================================================================


menu_mando:		; Solo cuando cambia
	push bc			;4187
	call 08019h		;4188   ; b00 k_mando: lo que se pulsa
	jr nz,menu_mando_419A		;418b
	ld a,006h		;418d
	call 00141h		;418f   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix | SNSMAT
	bit 5,a		;4192   ; la fila 6, bit 5: F1
	ld a,000h		;4194
	jr nz,menu_mando_419A		;4196
	ld a,00ah		;4198   ; F1
menu_mando_419A:
	ld c,a			;419a
	ld a,(0cc78h)		;419b   ; 0xCC78 la tecla de antes
	cp c			;419e   ; la misma de antes?
	ld a,c			;419f
	ld (0cc78h),a		;41a0   ; 0xCC78 la tecla de antes
	pop bc			;41a3
	ret nz			;41a4
	xor a			;41a5
	ret			;41a6
menu_sube:		; A la linea de antes
	ld a,(0cc77h)		;41a7   ; 0xCC77 opcion del menu
	push af			;41aa
	dec a			;41ab
	jp p,menu_sube_41B1		;41ac
	ld a,002h		;41af   ; la tercera
menu_sube_41B1:
	ld (0cc77h),a		;41b1   ; 0xCC77 opcion del menu
	pop af			;41b4
	call menu_quita_senal		;41b5   ; con un blanco
	ld a,(0cc77h)		;41b8   ; 0xCC77 opcion del menu
menu_senala:		; Con el boton rojo
	ld c,05eh		;41bb   ; el boton rojo
menu_senala_41BD:
	ld hl,0428ch		;41bd
	call palabra_a_de		;41c0   ; DE = la palabra A de HL
	ex de,hl			;41c3
	ld a,c			;41c4
	call 08022h		;41c5   ; b00 k_con_scroll: la fila de una casilla, contando con lo que ha corrido
	jp 08013h		;41c8   ; b00 k_casilla: una casilla de la hoja
menu_quita_senal:		; Con un blanco
	ld c,020h		;41cb   ; un blanco
	jr menu_senala_41BD		;41cd
menu_baja:		; A la linea siguiente
	ld a,(0cc77h)		;41cf   ; 0xCC77 opcion del menu
	push af			;41d2
	inc a			;41d3
	cp 003h		;41d4   ; tres lineas
	jr c,menu_baja_41D9		;41d6
	xor a			;41d8
menu_baja_41D9:
	jr menu_sube_41B1		;41d9
menu_pinta_todo:		; Las tres
	ld a,(0cc77h)		;41db   ; 0xCC77 opcion del menu
	call menu_senala		;41de   ; con el boton rojo
	ld a,(0c0dch)		;41e1   ; 0xC0DC jugadores y nivel: el bit 0, dos jugadores; el resto, el nivel
	call jugadores_pon		;41e4   ; la apunta y la pinta
	ld a,(0d07bh)		;41e7   ; 0xD07B juego: 0 por golpes, 1 por hoyos, 2 a 5 torneo de 1 a 4 dias
	call juego_pon		;41ea   ; la apunta y la pinta
	ld a,(0d07ch)		;41ed   ; 0xD07C campo: 0 EAST, 1 WEST
	jr campo_pon		;41f0   ; lo apunta y lo pinta
menu_derecha:		; La opcion siguiente
	ld a,(0cc77h)		;41f2   ; 0xCC77 opcion del menu
	and a			;41f5   ; ¿la primera linea?
	jr z,jugadores_mas		;41f6   ; de seis
	dec a			;41f8
	jr z,juego_mas		;41f9   ; de seis
	jr campo_cambia		;41fb   ; EAST o WEST
jugadores_mas:		; De seis
	ld a,(0c0dch)		;41fd   ; 0xC0DC jugadores y nivel: el bit 0, dos jugadores; el resto, el nivel
	inc a			;4200
	cp 006h		;4201   ; seis opciones
	jr c,jugadores_pon		;4203   ; la apunta y la pinta
	xor a			;4205
jugadores_pon:		; La apunta y la pinta
	ld (0c0dch),a		;4206   ; 0xC0DC jugadores y nivel: el bit 0, dos jugadores; el resto, el nivel
	ld de,042b3h		;4209
	ld hl,0130dh		;420c
	call opcion_pinta		;420f   ; borra 17 letras y escribe la que toca
contra_el_ordenador:		; Un jugador y no es por golpes: juega el ordenador
	ld a,(0c0dch)		;4212   ; 0xC0DC jugadores y nivel: el bit 0, dos jugadores; el resto, el nivel
	rrca			;4215   ; acarreo si juegan dos
	ld a,000h		;4216
	jr c,contra_el_ordenador_4222		;4218
	ld a,(0d07bh)		;421a   ; 0xD07B juego: 0 por golpes, 1 por hoyos, 2 a 5 torneo de 1 a 4 dias
	and a			;421d   ; ¿por golpes?
	jr z,contra_el_ordenador_4222		;421e
	ld a,001h		;4220   ; contra el ordenador
contra_el_ordenador_4222:
	ld (0d31fh),a		;4222   ; 0xD31F contra el ordenador
	ret			;4225
juego_mas:		; De seis
	ld a,(0d07bh)		;4226   ; 0xD07B juego: 0 por golpes, 1 por hoyos, 2 a 5 torneo de 1 a 4 dias
	inc a			;4229
	cp 006h		;422a   ; seis
	jr c,juego_pon		;422c   ; la apunta y la pinta
	xor a			;422e   ; por golpes
juego_pon:		; La apunta y la pinta
	ld (0d07bh),a		;422f   ; 0xD07B juego: 0 por golpes, 1 por hoyos, 2 a 5 torneo de 1 a 4 dias
	ld de,0431ah		;4232
	ld hl,0140dh		;4235
	call opcion_pinta		;4238   ; borra 17 letras y escribe la que toca
	jr contra_el_ordenador		;423b   ; un jugador y no es por golpes
campo_cambia:		; EAST o WEST
	ld a,(0d07ch)		;423d   ; 0xD07C campo: 0 EAST, 1 WEST
	xor 001h		;4240   ; el otro
campo_pon:		; Lo apunta y lo pinta
	ld (0d07ch),a		;4242   ; 0xD07C campo: 0 EAST, 1 WEST
	ld de,0437dh		;4245
	ld hl,0150dh		;4248
opcion_pinta:		; Borra 17 letras y escribe la que toca
	push af			;424b
	call 08031h		;424c   ; b00 k_cuadro: espera uno
	pop af			;424f
	push hl			;4250
	push de			;4251
	push af			;4252
	ld b,011h		;4253   ; 17 letras
	ld a,020h		;4255
opcion_pinta_4257:
	push hl			;4257
	call 08022h		;4258   ; b00 k_con_scroll: la fila de una casilla, contando con lo que ha corrido
	call 08013h		;425b   ; b00 k_casilla: una casilla de la hoja
	pop hl			;425e
	inc l			;425f
	djnz opcion_pinta_4257		;4260
	pop af			;4262
	pop hl			;4263
	call palabra_a_de		;4264   ; DE = la palabra A de HL
	pop hl			;4267
	jp k_texto		;4268   ; DE
menu_izquierda:		; La opcion de antes
	ld a,(0cc77h)		;426b   ; 0xCC77 opcion del menu
	and a			;426e   ; ¿la primera linea?
	jr z,jugadores_menos		;426f   ; de seis
	dec a			;4271
	jr z,juego_menos		;4272   ; de seis
	jr campo_cambia		;4274   ; EAST o WEST
jugadores_menos:		; De seis
	ld a,(0c0dch)		;4276   ; 0xC0DC jugadores y nivel: el bit 0, dos jugadores; el resto, el nivel
	dec a			;4279
	jp p,jugadores_pon		;427a   ; la apunta y la pinta
	ld a,005h		;427d   ; la ultima
	jr jugadores_pon		;427f   ; la apunta y la pinta
juego_menos:		; De seis
	ld a,(0d07bh)		;4281   ; 0xD07B juego: 0 por golpes, 1 por hoyos, 2 a 5 torneo de 1 a 4 dias
	dec a			;4284
	jp p,juego_pon		;4285   ; la apunta y la pinta
	ld a,005h		;4288   ; la ultima
	jr juego_pon		;428a   ; la apunta y la pinta

; ----------------------------------------------------------------------
; DATOS t_sitios_menu: Fila y columna de las tres lineas
;   0x428c..0x4292  (6 bytes)
DATA_t_sitios_menu:
	defb 004h,013h,004h,014h,004h,015h	; 428c

; ----------------------------------------------------------------------
; DATOS x_menu: PLAYER.., GAME  .. y COURSE.., y donde estan
;   0x4292..0x42b3  (33 bytes)
DATA_x_menu:
	defb 098h,042h,0a1h,042h,0aah,042h,050h,04ch,041h,059h,045h,052h,05dh,05dh,024h,047h	; 4292  .B.B.BPLAYER]]$G
	defb 041h,04dh,045h,020h,020h,05dh,05dh,024h,043h,04fh,055h,052h,053h,045h,05dh,05dh	; 42a2  AME  ]]$COURSE]]
	defb 024h	; 42b2

; ----------------------------------------------------------------------
; DATOS x_jugadores: 1PLAYER AVERAGE a 2PLAYERS PRO., y donde estan
;   0x42b3..0x431a  (103 bytes)
DATA_x_jugadores:
	defb 0bfh,042h,0cfh,042h,0e0h,042h,0efh,042h,0ffh,042h,00ch,043h,031h,050h,04ch,041h	; 42b3  .B.B.B.B.B.C1PLA
	defb 059h,045h,052h,020h,041h,056h,045h,052h,041h,047h,045h,024h,032h,050h,04ch,041h	; 42c3  YER AVERAGE$2PLA
	defb 059h,045h,052h,053h,020h,041h,056h,045h,052h,041h,047h,045h,024h,031h,050h,04ch	; 42d3  YERS AVERAGE$1PL
	defb 041h,059h,045h,052h,020h,045h,058h,050h,045h,052h,054h,024h,032h,050h,04ch,041h	; 42e3  AYER EXPERT$2PLA
	defb 059h,045h,052h,053h,020h,045h,058h,050h,045h,052h,054h,024h,031h,050h,04ch,041h	; 42f3  YERS EXPERT$1PLA
	defb 059h,045h,052h,020h,050h,052h,04fh,03dh,024h,032h,050h,04ch,041h,059h,045h,052h	; 4303  YER PRO=$2PLAYER
	defb 053h,020h,050h,052h,04fh,03dh,024h	; 4313

; ----------------------------------------------------------------------
; DATOS x_juegos_menu: STROKE PLAY, MATCH PLAY y 1DAY a 4DAY TOURNAMENT, y
;   donde estan
;   0x431a..0x437d  (99 bytes)
DATA_x_juegos_menu:
	defb 026h,043h,032h,043h,03dh,043h,04dh,043h,05dh,043h,06dh,043h,053h,054h,052h,04fh	; 431a  &C2C=CMC]CmCSTRO
	defb 04bh,045h,020h,050h,04ch,041h,059h,024h,04dh,041h,054h,043h,048h,020h,050h,04ch	; 432a  KE PLAY$MATCH PL
	defb 041h,059h,024h,031h,044h,041h,059h,020h,054h,04fh,055h,052h,04eh,041h,04dh,045h	; 433a  AY$1DAY TOURNAME
	defb 04eh,054h,024h,032h,044h,041h,059h,020h,054h,04fh,055h,052h,04eh,041h,04dh,045h	; 434a  NT$2DAY TOURNAME
	defb 04eh,054h,024h,033h,044h,041h,059h,020h,054h,04fh,055h,052h,04eh,041h,04dh,045h	; 435a  NT$3DAY TOURNAME
	defb 04eh,054h,024h,034h,044h,041h,059h,020h,054h,04fh,055h,052h,04eh,041h,04dh,045h	; 436a  NT$4DAY TOURNAME
	defb 04eh,054h,024h	; 437a

; ----------------------------------------------------------------------
; DATOS x_campos_menu: EAST PAR 72 y WEST PAR 72, y donde estan
;   0x437d..0x4399  (28 bytes)
DATA_x_campos_menu:
	defb 081h,043h,08dh,043h,045h,041h,053h,054h,020h,050h,041h,052h,020h,037h,032h,024h	; 437d  .C.CEAST PAR 72$
	defb 057h,045h,053h,054h,020h,050h,041h,052h,020h,037h,032h,024h	; 438d  WEST PAR 72$

; ======================================================================
; CODIGO 0x4399..0x43c6  (45 bytes)
; ======================================================================


pinta_portada:		; Los bordes, el rotulo y la firma
	ld b,01eh		;4399   ; 30 filas
	ld hl,00000h		;439b
	ld de,0001fh		;439e
	ld a,05fh		;43a1
pinta_portada_43A3:
	push hl			;43a3
	call 08022h		;43a4   ; b00 k_con_scroll: la fila de una casilla, contando con lo que ha corrido
	call 08013h		;43a7   ; b00 k_casilla: una casilla de la hoja
	add hl,de			;43aa
	call 08013h		;43ab   ; b00 k_casilla: una casilla de la hoja
	pop hl			;43ae
	inc h			;43af
	djnz pinta_portada_43A3		;43b0   ; el rotulo
	ld bc,01e0dh		;43b2   ; 13 filas de 30
	ld de,04558h		;43b5
	ld hl,00501h		;43b8   ; fila 5, columna 1
	call bloque		;43bb   ; b columnas por C filas
	ld de,043c6h		;43be
	ld hl,01306h		;43c1
	jr $+23		;43c4

; ----------------------------------------------------------------------
; DATOS x_firma: @1987 HAL LABORATORY
;   0x43c6..0x43db  (21 bytes)
DATA_x_firma:
	defb 040h,031h,039h,038h,037h,020h,048h,041h,04ch,020h,04ch,041h,042h,04fh,052h,041h	; 43c6  @1987 HAL LABORA
	defb 054h,04fh,052h,059h,024h	; 43d6

; ======================================================================
; CODIGO 0x43db..0x4558  (381 bytes)
; ======================================================================


k_texto:		; DE: hasta un $
	ld a,(de)			;43db
	cp 024h		;43dc   ; un $ acaba el texto
	ret z			;43de
	call casilla_corrida		;43df   ; contando con lo que ha corrido la pantalla
	jr k_texto		;43e2   ; DE
bloque:		; B columnas por C filas
	push bc			;43e4
	push hl			;43e5
bloque_casilla:		; Una casilla
	call casilla_corrida		;43e6   ; contando con lo que ha corrido la pantalla
	dec b			;43e9
	jr nz,bloque_casilla		;43ea   ; una casilla
	pop hl			;43ec
	inc h			;43ed
	pop bc			;43ee
	dec c			;43ef
	jr nz,bloque		;43f0   ; b columnas por C filas
	ret			;43f2
casilla_corrida:		; Contando con lo que ha corrido la pantalla
	ld a,(de)			;43f3
	push hl			;43f4
	call 08022h		;43f5   ; b00 k_con_scroll: la fila de una casilla, contando con lo que ha corrido
	call 08013h		;43f8   ; b00 k_casilla: una casilla de la hoja
	pop hl			;43fb
	inc de			;43fc
	inc l			;43fd
	ret			;43fe
palabra_a_de:		; DE = la palabra A de HL
	add a,a			;43ff   ; x2
	ld e,a			;4400
	ld d,000h		;4401
	add hl,de			;4403
	ld e,(hl)			;4404
	inc hl			;4405
	ld d,(hl)			;4406
	ret			;4407
vuelve_al_menu:		; Despues de la demostracion
	call 08028h		;4408   ; b00 k_apaga: la pantalla
	call portada_a_cero		;440b   ; las opciones, a la primera
	ld a,002h		;440e   ; la musica
	call 0801fh		;4410   ; b00 k_suena: una pista
	ld bc,000f0h		;4413
	ld hl,00000h		;4416
	exx			;4419   ; cambia de registros
	ld bc,000f0h		;441a
	ld hl,00008h		;441d
	ld a,002h		;4420
	call 08010h		;4422   ; b00 k_rellena: un rectangulo de un color
	call pinta_portada		;4425   ; los bordes, el rotulo y la firma
	call 08025h		;4428   ; b00 k_enciende: la pantalla
	jp portada_menu		;442b   ; espera el boton
portada_a_cero:		; Las opciones, a la primera
	xor a			;442e   ; la primera linea
	ld (0cc77h),a		;442f   ; 0xCC77 opcion del menu
	ld (0d07bh),a		;4432   ; 0xD07B juego: 0 por golpes, 1 por hoyos, 2 a 5 torneo de 1 a 4 dias
	ld (0c0dch),a		;4435   ; 0xC0DC jugadores y nivel: el bit 0, dos jugadores; el resto, el nivel
	ld (0d07ch),a		;4438   ; 0xD07C campo: 0 EAST, 1 WEST
	ld (0d329h),a		;443b   ; 0xD329 si es la demostracion
	ld (0d3b7h),a		;443e   ; 0xD3B7 si se han escrito los nombres
	ld (0d31fh),a		;4441   ; 0xD31F contra el ordenador
	ld (0d0abh),a		;4444   ; 0xD0AB handicap del 1
	ld (0d0ach),a		;4447   ; 0xD0AC handicap del 2
	ret			;444a

; ----------------------------------------------------------------------
; ===== EL FINAL =====
; ----------------------------------------------------------------------
felicitacion:		; CONGRATULATIONS, el que ha ganado y lo que hizo cada dia
	ld a,004h		;444b
	call 0801fh		;444d   ; la musica del final
	call 08028h		;4450   ; b00 k_apaga: la pantalla
	ld b,000h		;4453
	ld c,017h		;4455
	call 00047h		;4457   ; BIOS WRTVDP - Writes data in the VDP-register | WRTVDP
	xor a			;445a
	ld (0c0ebh),a		;445b   ; 0xC0EB la linea que se ve arriba
	ld bc,000f0h		;445e
	ld hl,00000h		;4461
	exx			;4464   ; cambia de registros
	ld bc,000f0h		;4465
	ld hl,00008h		;4468
	ld a,002h		;446b
	call 08010h		;446d   ; b00 k_rellena: un rectangulo de un color
	ld bc,01e11h		;4470
	ld de,048fah		;4473   ; la pantalla, 17 filas de 30
	ld hl,00401h		;4476   ; fila 4, columna 1
	call bloque		;4479   ; b columnas por C filas
	ld de,0d07dh		;447c   ; 0xD07D nombre del 1
	ld bc,(0d320h)		;447f   ; 0xD320 total del torneo del 1
	ld hl,(0d322h)		;4483   ; el que ha hecho menos
	xor a			;4486
	sbc hl,bc		;4487   ; cual lleva menos?
	ld hl,(0d320h)		;4489   ; 0xD320 total del torneo del 1
felicitacion_quien:		; El 2
	jp p,felicitacion_pinta		;448c   ; el nombre y el total
	ld de,0d08ch		;448f   ; 0xD08C nombre del 2
	ld hl,(0d322h)		;4492   ; 0xD322 total del torneo del 2
	inc a			;4495
felicitacion_pinta:		; El nombre y el total
	push af			;4496
	call hasta_99		;4497   ; como mucho
	push de			;449a
	ld de,0121ah		;449b
	call pinta_contra_par		;449e   ; con mas, con menos o con E
	pop de			;44a1
	ld hl,00c0fh		;44a2   ; el nombre
	call k_texto		;44a5   ; DE
	pop af			;44a8
	ld ix,0d181h		;44a9   ; 0xD181 lo del 1 cada dia, contra el par
	and a			;44ad
	jr z,felicitacion_dias		;44ae   ; los cuatro dias
	ld ix,0d189h		;44b0   ; los dias del 2
felicitacion_dias:		; Los cuatro dias
	ld b,004h		;44b4   ; cuatro
	ld hl,0100eh		;44b6
felicitacion_dias_44B9:
	ld e,(ix+000h)		;44b9
	ld d,(ix+001h)		;44bc
	inc ix		;44bf
	inc ix		;44c1
	push bc			;44c3
	push hl			;44c4
	ex de,hl			;44c5
	call pinta_contra_par		;44c6   ; con mas, con menos o con E
	pop hl			;44c9
	pop bc			;44ca
	ld de,00004h		;44cb   ; cuatro columnas
	add hl,de			;44ce
	djnz felicitacion_dias_44B9		;44cf
	jp 08025h		;44d1   ; b00 k_enciende: la pantalla
hasta_99:		; Como mucho
	bit 7,h		;44d4
	jr nz,hasta_menos_99		;44d6   ; como mucho
	push de			;44d8
	ld de,00063h		;44d9   ; 99
	and a			;44dc
	sbc hl,de		;44dd
	jr c,hasta_99_44E4		;44df
	ex de,hl			;44e1
	jr hasta_99_44E5		;44e2
hasta_99_44E4:
	add hl,de			;44e4
hasta_99_44E5:
	pop de			;44e5
	ret			;44e6
hasta_menos_99:		; Como mucho
	push de			;44e7
	ld de,0ff9dh		;44e8
	and a			;44eb
	sbc hl,de		;44ec
	jr nc,hasta_menos_99_44F3		;44ee
	ex de,hl			;44f0
	jr hasta_menos_99_44F4		;44f1
hasta_menos_99_44F3:
	add hl,de			;44f3
hasta_menos_99_44F4:
	pop de			;44f4
	ret			;44f5
pinta_contra_par:		; Con mas, con menos o con E
	ld a,020h		;44f6
	ex de,hl			;44f8
	call f_casilla		;44f9   ; y a la columna siguiente
	ex de,hl			;44fc
	ld a,l			;44fd
	or h			;44fe
	ld c,03bh		;44ff   ; E, de empatado con el par
	jr z,pinta_contra_par_ya		;4501   ; el numero y el signo
	dec c			;4503
	ld a,h			;4504
pinta_contra_par_menos:		; En negativo
	and a			;4505
	jp p,pinta_contra_par_menos_4511		;4506
	xor a			;4509
	sub l			;450a
	ld l,a			;450b
	sbc a,a			;450c
	sub h			;450d
	ld h,a			;450e
	ld c,03ch		;450f   ; menos
pinta_contra_par_menos_4511:
	ld a,h			;4511
	and a			;4512
	jr z,pinta_contra_par_ya		;4513   ; el numero y el signo
	ld l,063h		;4515   ; 99
pinta_contra_par_ya:		; El numero y el signo
	ld a,l			;4517
	ex de,hl			;4518
	push hl			;4519
	push af			;451a
	call f_dos_cifras		;451b   ; sin el cero de delante
	pop af			;451e
	pop hl			;451f
	cp 00ah		;4520   ; una sola cifra?
	jr c,pinta_contra_par_ya_4525		;4522
	dec hl			;4524
pinta_contra_par_ya_4525:
	ld a,c			;4525
	jp 08013h		;4526   ; b00 k_casilla: una casilla de la hoja
f_dos_cifras:		; Sin el cero de delante
	cp 064h		;4529
	jr c,f_dos_cifras_452F		;452b
	ld a,063h		;452d
f_dos_cifras_452F:
	ld d,000h		;452f
	ld e,00ah		;4531
	call f_una_cifra		;4533   ; restando
	inc d			;4536
	ld e,001h		;4537
f_una_cifra:		; Restando
	ld b,02fh		;4539
f_una_cifra_453B:
	inc b			;453b
	sub e			;453c
	jr nc,f_una_cifra_453B		;453d
	add a,e			;453f
	push af			;4540
	ld a,b			;4541
	cp 030h		;4542   ; un cero?
	jr nz,f_una_cifra_454D		;4544
	inc d			;4546
	dec d			;4547
	jr nz,f_una_cifra_454D		;4548
	ld a,020h		;454a
	dec d			;454c
f_una_cifra_454D:
	inc d			;454d
	call f_casilla		;454e   ; y a la columna siguiente
	pop af			;4551
	ret			;4552
f_casilla:		; Y a la columna siguiente
	call 08013h		;4553   ; b00 k_casilla: una casilla de la hoja
	inc l			;4556
	ret			;4557

; ----------------------------------------------------------------------
; DATOS p_rotulo: El rotulo HOLE IN ONE SPECIAL: 13 filas de 30 casillas
;   0x4558..0x46de  (390 bytes)
DATA_p_rotulo:
	defb 000h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 4558  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,002h,000h,001h	; 4568  ................
	defb 008h,009h,00ah,011h,012h,013h,008h,01eh,001h,008h,01bh,019h,001h,001h,001h,001h	; 4578  ................
	defb 001h,011h,012h,013h,011h,012h,013h,008h,01bh,019h,001h,002h,000h,001h,00bh,014h	; 4588  ................
	defb 00dh,00bh,014h,00dh,00bh,01fh,001h,00bh,01fh,001h,001h,003h,006h,007h,001h,00bh	; 4598  ................
	defb 014h,00dh,00bh,014h,00dh,00bh,01fh,001h,001h,002h,000h,001h,00bh,00ch,00dh,00bh	; 45a8  ................
	defb 014h,00dh,00bh,01fh,001h,00bh,01ch,01ah,001h,004h,004h,004h,001h,00bh,014h,00dh	; 45b8  ................
	defb 00bh,014h,00dh,00bh,01ch,01ah,001h,002h,000h,001h,00bh,014h,00dh,00bh,014h,00dh	; 45c8  ................
	defb 00bh,01fh,001h,00bh,01fh,001h,001h,004h,004h,004h,001h,00bh,014h,00dh,00bh,014h	; 45d8  ................
	defb 00dh,00bh,01fh,001h,001h,002h,000h,001h,00eh,00fh,010h,015h,016h,017h,00eh,01dh	; 45e8  ................
	defb 019h,00eh,01dh,019h,001h,005h,005h,005h,001h,015h,016h,017h,00eh,00fh,010h,00eh	; 45f8  ................
	defb 01dh,019h,001h,002h,000h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 4608  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 4618  ................
	defb 001h,002h,000h,001h,094h,095h,001h,001h,096h,097h,029h,02ah,02bh,02ch,093h,02bh	; 4628  ..........)*+,.+
	defb 02ch,093h,080h,089h,02ah,02bh,02ch,022h,026h,027h,028h,021h,083h,001h,001h,002h	; 4638  ,...*+,"&'(!....
	defb 000h,001h,098h,099h,09ah,09bh,09ch,09dh,084h,085h,023h,08fh,085h,086h,087h,085h	; 4648  ..........#.....
	defb 001h,084h,085h,023h,08fh,085h,086h,087h,085h,086h,088h,001h,001h,002h,000h,001h	; 4658  ...#............
	defb 09eh,09fh,0a0h,0a1h,0a2h,0a3h,08bh,02eh,02bh,08ah,03eh,02fh,08ch,03eh,081h,084h	; 4668  ........+.>/.>..
	defb 085h,001h,084h,085h,086h,03fh,085h,086h,088h,001h,001h,002h,000h,001h,0b0h,0b1h	; 4678  .....?..........
	defb 0b2h,0b3h,0c0h,0c1h,082h,022h,086h,087h,085h,001h,084h,085h,001h,084h,085h,021h	; 4688  .....".........!
	defb 090h,085h,086h,087h,085h,086h,088h,001h,001h,002h,000h,001h,0d2h,0c2h,0c3h,0d0h	; 4698  ................
	defb 0d1h,0d3h,08bh,02eh,02fh,08dh,025h,001h,08eh,091h,080h,02dh,02eh,02fh,08dh,025h	; 46a8  ..../.%....-./.%
	defb 023h,024h,025h,023h,092h,081h,001h,002h,000h,001h,001h,001h,001h,001h,001h,001h	; 46b8  #$%#............
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 46c8  ................
	defb 001h,001h,001h,001h,001h,002h	; 46d8

; ----------------------------------------------------------------------
; DATOS p_felicitacion_vieja: Una pantalla de felicitacion que no se usa:
;   ninguna instruccion lleva su direccion
;   0x46de..0x48fa  (540 bytes)
DATA_p_felicitacion_vieja:
	defb 0a4h,0e3h,0e3h,0e3h,0e3h,0e3h,0e3h,0e3h,0e3h,0e3h,0e3h,0e3h,0e3h,0e3h,0fah,0fbh	; 46de  ................
	defb 0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0c4h,0f3h,020h	; 46ee  ...............
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 46fe
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,0f3h,0f3h,020h,0dbh,0dbh	; 470e             .. ..
	defb 0dbh,0dbh,0dbh,0dbh,0dbh,0dbh,0dbh,0dbh,020h,043h,04fh,04eh,047h,052h,041h,054h	; 471e  ........ CONGRAT
	defb 055h,04ch,041h,054h,049h,04fh,04eh,053h,020h,0f3h,0f3h,020h,0dbh,0dbh,0a5h,0a6h	; 472e  ULATIONS .. ....
	defb 0a7h,0a8h,0a9h,0aah,0abh,0dbh,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 473e  ......
	defb 020h,020h,020h,020h,020h,020h,020h,0f3h,0f3h,020h,0dbh,0dbh,0b5h,0b6h,0b7h,0b8h	; 474e         .. ......
	defb 0b9h,0bah,0bbh,0dbh,020h,034h,044h,041h,059h,020h,054h,04fh,055h,052h,04eh,041h	; 475e  .... 4DAY TOURNA
	defb 04dh,045h,04eh,054h,020h,0f3h,0f3h,020h,0dbh,0dbh,0c5h,0c6h,0c7h,0c8h,0c9h,0cah	; 476e  MENT .. ........
	defb 0cbh,0dbh,020h,020h,020h,020h,043h,048h,041h,04dh,050h,049h,04fh,04eh,05bh,020h	; 477e  ..    CHAMPION[
	defb 020h,020h,020h,0f3h,0f3h,020h,0dbh,0dbh,0d5h,0d6h,0d7h,0d8h,0d9h,0dah,0dbh,0dbh	; 478e     .. ..........
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 479e
	defb 020h,0f3h,0f3h,020h,0dbh,0e4h,0e5h,0e6h,0e7h,0e8h,0e9h,0eah,0ebh,0dbh,020h,07ch	; 47ae   .. .......... |
	defb 060h,060h,060h,060h,060h,060h,060h,060h,060h,060h,060h,060h,060h,060h,07dh,0f3h	; 47be  ``````````````}.
	defb 0f3h,020h,0dbh,0f4h,0f5h,0f6h,0f7h,0f8h,0f9h,0dbh,0dbh,0dbh,020h,07bh,020h,020h	; 47ce  . .......... {
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,07bh,0f3h,0f3h,020h	; 47de              {..
	defb 0dbh,0dbh,0ach,0adh,0aeh,0afh,0dbh,0dbh,0dbh,0dbh,020h,07eh,060h,060h,060h,060h	; 47ee  .......... ~````
	defb 060h,060h,060h,060h,060h,060h,060h,060h,060h,060h,07fh,0f3h,0f3h,020h,0dbh,0dbh	; 47fe  ``````````... ..
	defb 0bch,0bdh,0beh,0bfh,0dbh,0dbh,0dbh,0dbh,020h,020h,020h,020h,020h,020h,020h,020h	; 480e  ........
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,0f3h,0f3h,020h,0dbh,0dbh,0cch,0cdh	; 481e           .. ....
	defb 0ceh,0cfh,0dbh,0dbh,0dbh,0dbh,020h,031h,053h,054h,020h,032h,04eh,044h,020h,033h	; 482e  ...... 1ST 2ND 3
	defb 052h,044h,020h,034h,054h,048h,020h,0f3h,0f3h,020h,0dbh,0dbh,0dch,0ddh,0deh,0dfh	; 483e  RD 4TH .. ......
	defb 0dbh,0dbh,0dbh,0dbh,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 484e  ....
	defb 020h,020h,020h,020h,020h,0f3h,0f3h,020h,0dbh,0dbh,0ech,0edh,0eeh,0efh,0dbh,0dbh	; 485e       .. ........
	defb 0dbh,0dbh,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 486e  ..
	defb 020h,020h,020h,0f3h,0f3h,020h,0dbh,0dbh,0fch,0fdh,0feh,0ffh,0dbh,0dbh,0dbh,0dbh	; 487e     .. ..........
	defb 020h,054h,04fh,054h,041h,04ch,020h,053h,043h,04fh,052h,045h,05ch,020h,020h,020h	; 488e   TOTAL SCORE\
	defb 020h,0f3h,0f3h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 489e   ..
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,0f3h	; 48ae                 .
	defb 0d4h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e1h,0e2h	; 48be  ................
	defb 0e3h,0e3h,0e3h,0e3h,0e3h,0e3h,0e3h,0e3h,0e3h,0e3h,0e3h,0e3h,0e3h,0b4h,020h,020h	; 48ce  ..............
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,0f1h,0f2h,020h,020h	; 48de              ..
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 48ee

; ----------------------------------------------------------------------
; DATOS p_felicitacion (tramo): CONGRATULATIONS, 4DAY TOURNAMENT CHAMPION: 17
;   filas de 30 casillas
;   0x48fa..0x4ae3  (489 bytes)  de 0x48fa..0x4af8 (510 bytes)
DATA_p_felicitacion:
	defb 0a4h,0e3h,0e3h,0e3h,0e3h,0e3h,0e3h,0e3h,0e3h,0e3h,0e3h,0e3h,0e3h,0e3h,0fah,0fbh	; 48fa  ................
	defb 0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0c4h,0f3h,020h	; 490a  ...............
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 491a
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,0f3h,0f3h,020h,0dbh,0dbh	; 492a             .. ..
	defb 0dbh,0dbh,0dbh,0dbh,0dbh,0dbh,0dbh,0dbh,020h,043h,04fh,04eh,047h,052h,041h,054h	; 493a  ........ CONGRAT
	defb 055h,04ch,041h,054h,049h,04fh,04eh,053h,020h,0f3h,0f3h,020h,0dbh,0dbh,0a5h,0a6h	; 494a  ULATIONS .. ....
	defb 0a7h,0a8h,0a9h,0aah,0abh,0dbh,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 495a  ......
	defb 020h,020h,020h,020h,020h,020h,020h,0f3h,0f3h,020h,0dbh,0dbh,0b5h,0b6h,0b7h,0b8h	; 496a         .. ......
	defb 0b9h,0bah,0bbh,0dbh,020h,034h,044h,041h,059h,020h,054h,04fh,055h,052h,04eh,041h	; 497a  .... 4DAY TOURNA
	defb 04dh,045h,04eh,054h,020h,0f3h,0f3h,020h,0dbh,0dbh,0c5h,0c6h,0c7h,0c8h,0c9h,0cah	; 498a  MENT .. ........
	defb 0cbh,0dbh,020h,020h,020h,020h,043h,048h,041h,04dh,050h,049h,04fh,04eh,05bh,020h	; 499a  ..    CHAMPION[
	defb 020h,020h,020h,0f3h,0f3h,020h,0dbh,0dbh,0d5h,0d6h,0d7h,0d8h,0d9h,0dah,0dbh,0dbh	; 49aa     .. ..........
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 49ba
	defb 020h,0f3h,0f3h,020h,0dbh,0e4h,0e5h,0e6h,0e7h,0e8h,0e9h,0eah,0ebh,0dbh,020h,07ch	; 49ca   .. .......... |
	defb 060h,060h,060h,060h,060h,060h,060h,060h,060h,060h,060h,060h,060h,060h,07dh,0f3h	; 49da  ``````````````}.
	defb 0f3h,020h,0dbh,0f4h,0f5h,0f6h,0f7h,0f8h,0f9h,0dbh,0dbh,0dbh,020h,07bh,020h,020h	; 49ea  . .......... {
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,07bh,0f3h,0f3h,020h	; 49fa              {..
	defb 0dbh,0dbh,0ach,0adh,0aeh,0afh,0dbh,0dbh,0dbh,0dbh,020h,07eh,060h,060h,060h,060h	; 4a0a  .......... ~````
	defb 060h,060h,060h,060h,060h,060h,060h,060h,060h,060h,07fh,0f3h,0f3h,020h,0dbh,0dbh	; 4a1a  ``````````... ..
	defb 0bch,0bdh,0beh,0bfh,0dbh,0dbh,0dbh,0dbh,020h,020h,020h,020h,020h,020h,020h,020h	; 4a2a  ........
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,0f3h,0f3h,020h,0dbh,0dbh,0cch,0cdh	; 4a3a           .. ....
	defb 0ceh,0cfh,0dbh,0dbh,0dbh,0dbh,020h,031h,053h,054h,020h,032h,04eh,044h,020h,033h	; 4a4a  ...... 1ST 2ND 3
	defb 052h,044h,020h,034h,054h,048h,020h,0f3h,0f3h,020h,0dbh,0dbh,0dch,0ddh,0deh,0dfh	; 4a5a  RD 4TH .. ......
	defb 0dbh,0dbh,0dbh,0dbh,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 4a6a  ....
	defb 020h,020h,020h,020h,020h,0f3h,0f3h,020h,0dbh,0dbh,0ech,0edh,0eeh,0efh,0dbh,0dbh	; 4a7a       .. ........
	defb 0dbh,0dbh,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 4a8a  ..
	defb 020h,020h,020h,0f3h,0f3h,020h,0dbh,0dbh,0fch,0fdh,0feh,0ffh,0dbh,0dbh,0dbh,0dbh	; 4a9a     .. ..........
	defb 020h,054h,04fh,054h,041h,04ch,020h,053h,043h,04fh,052h,045h,05ch,020h,020h,020h	; 4aaa   TOTAL SCORE\
	defb 020h,0f3h,0f3h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 4aba   ..
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,0f3h	; 4aca                 .
	defb 0d4h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h	; 4ada  .........

; ----------------------------------------------------------------------
; DATOS relleno_b02_1: Sin usar: todo FF
;   0x4ae3..0x4b00  (29 bytes)
DATA_relleno_b02_1:
	defb 0e0h,0e0h,0e0h,0e0h,0e0h,0e1h,0e2h,0e3h,0e3h,0e3h,0e3h,0e3h,0e3h,0e3h,0e3h,0e3h	; 4ae3  ................
	defb 0e3h,0e3h,0e3h,0e3h,0b4h,000h,000h,000h,000h,000h,000h,000h,000h	; 4af3  .............

; ======================================================================
; CODIGO 0x4b00..0x4e89  (905 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== EL SONIDO =====
; ----------------------------------------------------------------------
e_sonido_empieza:
	jp sonido_empieza		;4b00   ; nada suena
e_suena:
	jp suena_guardando		;4b03   ; sin tocar los registros
e_espera_sonido:		; Nadie la usa desde fuera
	jp espera_sonido		;4b06   ; hasta que acabe lo que suena
e_sonido_cuadro:
	jp sonido_cuadro		;4b09   ; una vez por cuadro
sonido_empieza:		; Nada suena
	xor a			;4b0c
	ld (0d337h),a		;4b0d   ; 0xD337 efecto: cuadros que le quedan
	ld (0d35fh),a		;4b10   ; 0xD35F fondo: cuadros
	dec a			;4b13
	ld (0d332h),a		;4b14   ; 0xD332 la pista que suena
	ld (0d35ah),a		;4b17   ; 0xD35A la musica de fondo
	ld (0d338h),a		;4b1a   ; 0xD338 efecto: lo que manda
	ld a,022h		;4b1d   ; 0x22: lo que dura un tiempo
	ld (0d3aeh),a		;4b1f   ; 0xD3AE cuenta de cuadros
	ld a,0bfh		;4b22
	ld (0d377h),a		;4b24   ; 0xD377 mezclador del fondo
	ld (0d367h),a		;4b27   ; 0xD367 mezclador del efecto
	ret			;4b2a
espera_sonido:		; Hasta que acabe lo que suena
	ld a,(0d337h)		;4b2b   ; 0xD337 efecto: cuadros que le quedan
	and a			;4b2e
	jr nz,espera_sonido		;4b2f   ; hasta que acabe lo que suena
	ret			;4b31
suena_guardando:		; Sin tocar los registros
	push af			;4b32   ; guarda los registros
	push bc			;4b33
	push de			;4b34
	push hl			;4b35
	call suena_ya		;4b36   ; a
	pop hl			;4b39   ; los recupera
	pop de			;4b3a
	pop bc			;4b3b
	pop af			;4b3c
	ret			;4b3d
suena_ya:		; A: la pista. 80 o mas, nada
	and a			;4b3e
	ret m			;4b3f
	jr nz,suena_mira		;4b40   ; solo entra si manda igual o mas que lo que suena
	ld a,0ffh		;4b42
	ld (0d35ah),a		;4b44   ; 0xD35A la musica de fondo
	inc a			;4b47
suena_mira:		; Solo entra si manda igual o mas que lo que suena
	ld e,a			;4b48
	ld c,e			;4b49
	ld b,000h		;4b4a
	ld hl,04f33h		;4b4c   ; lo que manda cada una
	add hl,bc			;4b4f
	ld a,(hl)			;4b50
	cp 028h		;4b51   ; 28: seria la musica de fondo, pero ninguna pista lo lleva
	jr z,fondo_nuevo		;4b53   ; no llega nunca
	ld a,(0d338h)		;4b55   ; 0xD338 efecto: lo que manda
	cp (hl)			;4b58   ; mas o menos que lo que suena?
	ret c			;4b59
	ld a,(hl)			;4b5a
	ld (0d338h),a		;4b5b   ; 0xD338 efecto: lo que manda
	cp 01eh		;4b5e   ; una musica?
	jr c,suena_nueva		;4b60   ; desde el principio
	jr nc,suena_ya_estaba		;4b62   ; las musicas no vuelven a empezar
fondo_nuevo:		; No llega nunca
	ld a,(0d35ah)		;4b64   ; 0xD35A la musica de fondo
	cp e			;4b67
	ret z			;4b68
	ld a,e			;4b69
	ld (0d35ah),a		;4b6a   ; 0xD35A la musica de fondo
	add a,a			;4b6d   ; x2
	ld c,a			;4b6e
	ld hl,04f07h		;4b6f
	add hl,bc			;4b72
	ld e,(hl)			;4b73
	inc hl			;4b74
	ld d,(hl)			;4b75
	di			;4b76
	ld (0d35bh),de		;4b77   ; 0xD35B fondo: por donde va
	ld hl,0d3aeh		;4b7b   ; 0xD3AE cuenta de cuadros
	ld (0d35dh),hl		;4b7e   ; 0xD35D fondo: su pila
	ld a,001h		;4b81
	ld (0d35fh),a		;4b83   ; 0xD35F fondo: cuadros
	ei			;4b86
	ret			;4b87
suena_ya_estaba:		; Las musicas no vuelven a empezar
	ld a,(0d332h)		;4b88   ; 0xD332 la pista que suena
	cp e			;4b8b
	ret z			;4b8c
suena_nueva:		; Desde el principio
	ld hl,04f49h		;4b8d   ; los canales que coge
	add hl,bc			;4b90
	ld a,(hl)			;4b91   ; que canales coge
	ld (0d359h),a		;4b92   ; 0xD359 que canales coge el efecto
	ld a,e			;4b95
	ld (0d332h),a		;4b96   ; 0xD332 la pista que suena
	add a,a			;4b99   ; x2
	ld c,a			;4b9a
	ld hl,04f07h		;4b9b
	add hl,bc			;4b9e   ; donde empieza
	ld e,(hl)			;4b9f
	inc hl			;4ba0
	ld d,(hl)			;4ba1
	di			;4ba2
	ld (0d333h),de		;4ba3   ; 0xD333 efecto: por donde va
	ld hl,0d358h		;4ba7   ; 0xD358 que juego de registros se toca
	ld (0d335h),hl		;4baa   ; 0xD335 efecto: su pila
	ld a,001h		;4bad   ; empieza en el cuadro que viene
	ld (0d337h),a		;4baf   ; 0xD337 efecto: cuadros que le quedan
	ei			;4bb2
	ret			;4bb3
sonido_cuadro:		; Una vez por cuadro
	xor a			;4bb4
	ld (0d358h),a		;4bb5   ; 0xD358 que juego de registros se toca
	ld hl,0d3aeh		;4bb8   ; 0xD3AE cuenta de cuadros
	inc (hl)			;4bbb
	ld hl,0d337h		;4bbc   ; 0xD337 efecto: cuadros que le quedan
	ld a,(hl)			;4bbf
	and a			;4bc0
	jr nz,sonido_cuadro_4BCD		;4bc1
	ld a,0ffh		;4bc3
	ld (0d338h),a		;4bc5   ; 0xD338 efecto: lo que manda
	ld (0d332h),a		;4bc8   ; 0xD332 la pista que suena
	jr sonido_mezcla		;4bcb   ; junta los dos juegos de registros y los manda al PSG
sonido_cuadro_4BCD:
	dec (hl)			;4bcd   ; aun dura la nota
	jr nz,sonido_mezcla		;4bce   ; junta los dos juegos de registros y los manda al PSG
	ld hl,(0d333h)		;4bd0   ; 0xD333 efecto: por donde va
	ld ix,(0d335h)		;4bd3   ; 0xD335 efecto: su pila
	call partitura		;4bd7   ; hasta la siguiente espera
	ld (0d337h),a		;4bda   ; 0xD337 efecto: cuadros que le quedan
	ld (0d333h),hl		;4bdd   ; 0xD333 efecto: por donde va
	ld (0d335h),ix		;4be0   ; 0xD335 efecto: su pila
sonido_mezcla:		; Junta los dos juegos de registros y los manda al PSG
	ld a,001h		;4be4   ; el juego del fondo
	ld (0d358h),a		;4be6   ; 0xD358 que juego de registros se toca
	call fondo_cuadro		;4be9   ; lo que suena por debajo
	xor a			;4bec
	ld (0d358h),a		;4bed   ; 0xD358 que juego de registros se toca
	ld hl,0d36dh		;4bf0   ; 0xD36D forma de la envolvente del efecto
	call sonido_envolvente		;4bf3   ; solo si es nueva
	ld hl,0d37dh		;4bf6   ; 0xD37D forma de la envolvente del fondo
	call sonido_envolvente		;4bf9   ; solo si es nueva
	ld a,(0d359h)		;4bfc   ; 0xD359 que canales coge el efecto
	and 008h		;4bff   ; el ruido
	ld a,(0d367h)		;4c01   ; 0xD367 mezclador del efecto
	jr nz,sonido_canal_a		;4c04   ; el del efecto o el del fondo
	ld hl,0d377h		;4c06   ; 0xD377 mezclador del fondo
	and (hl)			;4c09
sonido_canal_a:		; El del efecto o el del fondo
	ld (0d387h),a		;4c0a   ; 0xD387 el mezclador que se manda
	ld a,(0d332h)		;4c0d   ; 0xD332 la pista que suena
	and a			;4c10
	jp p,sonido_canal_a_ya		;4c11
	xor a			;4c14
	ld (0d359h),a		;4c15   ; 0xD359 que canales coge el efecto
	ld a,0bfh		;4c18
	ld (0d367h),a		;4c1a   ; 0xD367 mezclador del efecto
sonido_canal_a_ya:
	ld a,(0d359h)		;4c1d   ; 0xD359 que canales coge el efecto
	rra			;4c20
	ld hl,(0d360h)		;4c21   ; 0xD360 registros del PSG del efecto
	ld de,0d368h		;4c24
	jr c,sonido_canal_b		;4c27   ; el del efecto o el del fondo
	ld hl,(0d370h)		;4c29   ; 0xD370 registros del PSG del fondo
	ld de,0d378h		;4c2c   ; 0xD378 volumen del fondo
sonido_canal_b:		; El del efecto o el del fondo
	ex af,af'			;4c2f   ; aparta A
	ld (0d380h),hl		;4c30   ; 0xD380 lo que se manda al PSG
	ld a,(de)			;4c33
	ld (0d388h),a		;4c34   ; 0xD388 el volumen que se manda
	ex af,af'			;4c37   ; aparta A
	rra			;4c38
	ld hl,(0d362h)		;4c39
	ld de,0d369h		;4c3c
	jr c,sonido_canal_c		;4c3f   ; el del efecto o el del fondo
	ld hl,(0d372h)		;4c41
	ld de,0d379h		;4c44   ; 0xD379 volumen del fondo, el segundo canal
sonido_canal_c:		; El del efecto o el del fondo
	ex af,af'			;4c47   ; aparta A
	ld (0d382h),hl		;4c48
	ld a,(de)			;4c4b
	ld (0d389h),a		;4c4c
	ex af,af'			;4c4f   ; aparta A
	rra			;4c50
	ld hl,(0d364h)		;4c51
	ld de,0d36ah		;4c54
	jr c,sonido_ruido		;4c57   ; el del efecto o el del fondo
	ld hl,(0d374h)		;4c59
	ld de,0d37ah		;4c5c
sonido_ruido:		; El del efecto o el del fondo
	ex af,af'			;4c5f   ; aparta A
	ld (0d384h),hl		;4c60
	ld a,(de)			;4c63
	ld (0d38ah),a		;4c64   ; 0xD38A el ultimo que se manda
	ex af,af'			;4c67   ; aparta A
	rra			;4c68
	ld de,0d366h		;4c69
	jr c,sonido_manda		;4c6c   ; once registros
	ld de,0d376h		;4c6e
sonido_manda:		; Once registros
	ld a,(de)			;4c71
	ld (0d386h),a		;4c72
	ld b,00bh		;4c75   ; del registro 10 al 0
	ld hl,0d38ah		;4c77   ; 0xD38A el ultimo que se manda
sonido_manda_uno:		; Un registro
	ld e,(hl)			;4c7a
	ld a,b			;4c7b
	dec a			;4c7c
	call 00093h		;4c7d   ; BIOS WRTPSG - Writes data to PSG-register | WRTPSG
	dec hl			;4c80
	djnz sonido_manda_uno		;4c81   ; un registro
	ret			;4c83
sonido_envolvente:		; Solo si es nueva: la forma y lo que dura
	ld a,(hl)			;4c84
	and a			;4c85
	ret p			;4c86
	and 07fh		;4c87
	ld (hl),a			;4c89
	ld e,a			;4c8a
	ld a,00dh		;4c8b   ; la forma
	call 00093h		;4c8d   ; BIOS WRTPSG - Writes data to PSG-register | WRTPSG
	dec hl			;4c90
	ld e,(hl)			;4c91
	ld a,00ch		;4c92   ; y lo que dura
	call 00093h		;4c94   ; BIOS WRTPSG - Writes data to PSG-register | WRTPSG
	dec hl			;4c97
	ld e,(hl)			;4c98
	ld a,00bh		;4c99
	jp 00093h		;4c9b   ; BIOS WRTPSG - Writes data to PSG-register | WRTPSG
fondo_cuadro:		; Lo que suena por debajo
	ld a,(0d68ch)		;4c9e   ; 0xD68C si la bola suena al volar
	and a			;4ca1   ; ¿callada?
	jp silbido		;4ca2   ; aqui deberia haber un salto condicionado: asi la musica de fondo no suena nunca
sin_uso_fondo:		; El motor de una musica de fondo a la que no llega nadie
	ld hl,0d35fh		;4ca5   ; 0xD35F fondo: cuadros
	ld a,(hl)			;4ca8
	and a			;4ca9
	jr nz,sin_uso_fondo_nota		;4caa
	ld a,0ffh		;4cac
	ld (0d35ah),a		;4cae   ; 0xD35A la musica de fondo
	ret			;4cb1
sin_uso_fondo_nota:
	dec (hl)			;4cb2
	ret nz			;4cb3
	ld hl,(0d35bh)		;4cb4   ; 0xD35B fondo: por donde va
	ld ix,(0d35dh)		;4cb7   ; 0xD35D fondo: su pila
	call partitura		;4cbb   ; hasta la siguiente espera
	ld (0d35fh),a		;4cbe   ; 0xD35F fondo: cuadros
	ld (0d35bh),hl		;4cc1   ; 0xD35B fondo: por donde va
	ld (0d35dh),ix		;4cc4   ; 0xD35D fondo: su pila
	ret			;4cc8
silbido:		; Lo que suena la bola al volar: la nota, por la altura
	ld a,0bch		;4cc9   ; los dos primeros canales, sin ruido
	ld (0d377h),a		;4ccb   ; 0xD377 mezclador del fondo
	ld a,(0d68ch)		;4cce   ; 0xD68C si la bola suena al volar
	and a			;4cd1   ; ¿callada?
	jr z,silbido_volumen		;4cd2   ; el de los dos canales
	ld hl,(0d628h)		;4cd4   ; 0xD628 la bola: altura
	ld a,h			;4cd7
	and a			;4cd8
	jr z,silbido_volumen		;4cd9   ; en el suelo no suena
	add hl,hl			;4cdb
	ld a,(0d3aeh)		;4cdc   ; 0xD3AE cuenta de cuadros
	and 001h		;4cdf   ; un cuadro mas fuerte y otro mas flojo
	or 00eh		;4ce1   ; volumen 14 o 15
silbido_volumen:		; El de los dos canales
	ld (0d378h),a		;4ce3   ; 0xD378 volumen del fondo
	xor 001h		;4ce6   ; el otro, al reves
	ld (0d379h),a		;4ce8   ; 0xD379 volumen del fondo, el segundo canal
	ld a,h			;4ceb
	call silbido_nota		;4cec   ; y el segundo canal, algo mas grave
	ld (0d370h),hl		;4cef   ; 0xD370 registros del PSG del fondo
	ld de,00100h		;4cf2   ; mas grave
	add hl,de			;4cf5
	ld (0d372h),hl		;4cf6
	ret			;4cf9
silbido_nota:		; 339 menos ocho veces la altura
	ld l,a			;4cfa
	ld h,000h		;4cfb
	add hl,hl			;4cfd   ; x2
	add hl,hl			;4cfe   ; x4
	add hl,hl			;4cff   ; x8
	ld e,a			;4d00
	ld d,000h		;4d01
	ld hl,00153h		;4d03
	sbc hl,de		;4d06
	ret			;4d08
partitura:		; Hasta la siguiente espera
	ld a,(hl)			;4d09
	and 0c0h		;4d0a   ; una nota?
	jr z,partitura_espera		;4d0c   ; 40, 80 y C0: una nota en el canal A, B o C
	rlca			;4d0e   ; x2
	rlca			;4d0f   ; x4
	dec a			;4d10
	add a,a			;4d11   ; x2
	push af			;4d12
	ld a,(hl)			;4d13
	and 03fh		;4d14   ; cual
	add a,a			;4d16   ; x2
	exx			;4d17   ; cambia de registros
	ld b,000h		;4d18
	ld c,a			;4d1a
	ld hl,04e89h		;4d1b   ; la nota, en la tabla
	add hl,bc			;4d1e
	ld e,(hl)			;4d1f
	pop af			;4d20
	call apunta_registro		;4d21   ; en el juego que toque
	inc a			;4d24
	inc hl			;4d25
	ld e,(hl)			;4d26
	call apunta_registro		;4d27   ; en el juego que toque
	exx			;4d2a   ; cambia de registros
	inc hl			;4d2b
	jr partitura		;4d2c   ; hasta la siguiente espera
partitura_espera:		; 00 a 1F: cuadros que dura. El 1F, un tiempo
	ld a,(hl)			;4d2e
	and 020h		;4d2f   ; un registro?
	jr nz,partitura_registro		;4d31   ; 20 a 2F
	ld a,(hl)			;4d33
	cp 01fh		;4d34   ; un tiempo?
	jr nz,partitura_espera_4D3B		;4d36
	ld a,(0d339h)		;4d38   ; 0xD339 cuadros de un tiempo
partitura_espera_4D3B:
	inc hl			;4d3b
	ret			;4d3c
partitura_registro:		; 20 a 2F: ese registro del PSG
	ld a,(hl)			;4d3d
	bit 4,a		;4d3e   ; otras ordenes?
	jr nz,partitura_ordenes		;4d40   ; las que no son notas
	and 00fh		;4d42   ; que registro
	inc hl			;4d44
	ld e,(hl)			;4d45
	cp 00dh		;4d46   ; el 2D es la forma de la envolvente
	jr nz,partitura_registro_4D4C		;4d48
	set 7,e		;4d4a
partitura_registro_4D4C:
	call apunta_registro		;4d4c   ; en el juego que toque
	inc hl			;4d4f
	jr partitura		;4d50   ; hasta la siguiente espera
partitura_ordenes:		; Las que no son notas
	cp 039h		;4d52   ; los tres canales, solo tono
	jr nz,partitura_3b		;4d54   ; 39: solo ruido
	ld e,0b8h		;4d56   ; tono en los tres
	jr partitura_mezcla		;4d58   ; al mezclador
partitura_3b:
	cp 03bh		;4d5a
	jr nz,partitura_3d		;4d5c
	ld e,0b0h		;4d5e   ; tono y ruido en el A
	jr partitura_mezcla		;4d60   ; al mezclador
partitura_3d:
	cp 03dh		;4d62
	jr nz,partitura_3f		;4d64
	ld e,0a0h		;4d66   ; tono, y ruido en el A y el B
	jr partitura_mezcla		;4d68   ; al mezclador
partitura_3f:
	cp 03fh		;4d6a
	jr nz,partitura_calla		;4d6c   ; 3E
	ld e,080h		;4d6e   ; tono y ruido en los tres
partitura_mezcla:		; Al mezclador
	ld a,007h		;4d70   ; el mezclador
	call apunta_registro		;4d72   ; en el juego que toque
	jr partitura_calla_4D87		;4d75
partitura_calla:		; 3E: los tres canales, callados
	cp 03eh		;4d77
	jr nz,partitura_salta		;4d79   ; 33
	ld e,000h		;4d7b
	ld a,000h		;4d7d
	ld b,006h		;4d7f   ; seis registros
partitura_calla_4D81:
	call apunta_registro		;4d81   ; en el juego que toque
	inc a			;4d84
	djnz partitura_calla_4D81		;4d85
partitura_calla_4D87:
	inc hl			;4d87
	jp partitura		;4d88   ; hasta la siguiente espera
partitura_salta:		; 33: sigue en otro sitio
	cp 033h		;4d8b
	jr nz,partitura_llama		;4d8d   ; 34
	inc hl			;4d8f
	ld e,(hl)			;4d90
	inc hl			;4d91
	ld d,(hl)			;4d92
	ex de,hl			;4d93
	jp partitura		;4d94   ; hasta la siguiente espera
partitura_llama:		; 34: un trozo que se repite
	cp 034h		;4d97
	jr nz,partitura_vuelve		;4d99   ; 35
	inc hl			;4d9b
	ld e,(hl)			;4d9c
	inc hl			;4d9d
	ld d,(hl)			;4d9e
	inc hl			;4d9f
	ld (ix-001h),h		;4da0
	ld (ix-002h),l		;4da3
	dec ix		;4da6
	dec ix		;4da8
	ex de,hl			;4daa
	jp partitura		;4dab   ; hasta la siguiente espera
partitura_vuelve:		; 35
	cp 035h		;4dae
	jr nz,partitura_repite		;4db0   ; 36
	inc ix		;4db2
	inc ix		;4db4
	ld h,(ix-001h)		;4db6
	ld l,(ix-002h)		;4db9
	jp partitura		;4dbc   ; hasta la siguiente espera
partitura_repite:		; 36: cuantas veces
	cp 036h		;4dbf
	jr nz,partitura_repite_fin		;4dc1   ; 37
	inc hl			;4dc3
	ld a,(hl)			;4dc4
	cp 01fh		;4dc5   ; un tiempo?
	jr nz,partitura_repite_4DCC		;4dc7
	ld a,(0d339h)		;4dc9   ; 0xD339 cuadros de un tiempo
partitura_repite_4DCC:
	inc hl			;4dcc
	ld (ix-001h),h		;4dcd
	ld (ix-002h),l		;4dd0
	ld (ix-003h),a		;4dd3
	dec ix		;4dd6
	dec ix		;4dd8
	dec ix		;4dda
	jp partitura		;4ddc   ; hasta la siguiente espera
partitura_repite_fin:		; 37
	cp 037h		;4ddf
	jr nz,partitura_volumen		;4de1   ; 30, 31, 32
	dec (ix+000h)		;4de3
	jr z,partitura_repite_ya		;4de6   ; la ultima vuelta
	ld l,(ix+001h)		;4de8
	ld h,(ix+002h)		;4deb
	jp partitura		;4dee   ; hasta la siguiente espera
partitura_repite_ya:		; La ultima vuelta
	inc ix		;4df1
	inc ix		;4df3
	inc ix		;4df5
	inc hl			;4df7
	jp partitura		;4df8   ; hasta la siguiente espera
partitura_volumen:		; 30, 31, 32: sube o baja el volumen
	bit 3,a		;4dfb
	jr nz,partitura_tono		;4dfd   ; 38, 3A, 3C
	and 003h		;4dff   ; que canal
	add a,008h		;4e01   ; su volumen
	push af			;4e03
	call lee_registro		;4e04   ; del juego que toque
	and 01fh		;4e07   ; el que tiene
	inc hl			;4e09
	add a,(hl)			;4e0a
	jp p,partitura_volumen_tope		;4e0b   ; de 0 a 16
	xor a			;4e0e
partitura_volumen_tope:		; De 0 a 16
	cp 011h		;4e0f   ; mas de 16?
	jr c,partitura_volumen_tope_4E15		;4e11
	ld a,010h		;4e13
partitura_volumen_tope_4E15:
	ld e,a			;4e15
	pop af			;4e16
	call apunta_registro		;4e17   ; en el juego que toque
	inc hl			;4e1a
	jp partitura		;4e1b   ; hasta la siguiente espera
partitura_tono:		; 38, 3A, 3C: sube o baja la nota
	and 006h		;4e1e   ; el tono de que canal
	ld c,a			;4e20
	call lee_registro		;4e21   ; del juego que toque
	ld e,a			;4e24
	ld a,c			;4e25
	inc a			;4e26
	call lee_registro		;4e27   ; del juego que toque
	ld d,a			;4e2a
	inc hl			;4e2b
	push hl			;4e2c
	ld a,(hl)			;4e2d
	ld h,000h		;4e2e
	and a			;4e30
	jp p,partitura_tono_4E35		;4e31
	dec h			;4e34
partitura_tono_4E35:
	ld l,a			;4e35
	add hl,de			;4e36
	ex de,hl			;4e37
	pop hl			;4e38
	ld a,c			;4e39
	call apunta_registro		;4e3a   ; en el juego que toque
	ld a,c			;4e3d
	inc a			;4e3e
	ld e,d			;4e3f
	call apunta_registro		;4e40   ; en el juego que toque
	inc hl			;4e43
	jp partitura		;4e44   ; hasta la siguiente espera
apunta_registro:		; En el juego que toque
	push hl			;4e47
	push bc			;4e48
	push af			;4e49
	ld a,(0d358h)		;4e4a   ; 0xD358 que juego de registros se toca
	and a			;4e4d
	jr nz,apunta_registro_fondo		;4e4e   ; en el del fondo
	pop af			;4e50
	ld hl,0d360h		;4e51   ; 0xD360 registros del PSG del efecto
	ld c,a			;4e54
	ld b,000h		;4e55
	add hl,bc			;4e57
	ld (hl),e			;4e58
	pop bc			;4e59
	pop hl			;4e5a
	ret			;4e5b
apunta_registro_fondo:		; En el del fondo
	pop af			;4e5c
	ld hl,0d370h		;4e5d   ; 0xD370 registros del PSG del fondo
	ld c,a			;4e60
	ld b,000h		;4e61
	add hl,bc			;4e63
	ld (hl),e			;4e64
	pop bc			;4e65
	pop hl			;4e66
	ret			;4e67
lee_registro:		; Del juego que toque
	push hl			;4e68
	push bc			;4e69
	push af			;4e6a
	ld a,(0d358h)		;4e6b   ; 0xD358 que juego de registros se toca
	and a			;4e6e
	jr nz,lee_registro_fondo		;4e6f   ; del del fondo
	pop af			;4e71
	ld hl,0d360h		;4e72   ; 0xD360 registros del PSG del efecto
	ld c,a			;4e75
	ld b,000h		;4e76
	add hl,bc			;4e78
	ld a,(hl)			;4e79
	pop bc			;4e7a
	pop hl			;4e7b
	ret			;4e7c
lee_registro_fondo:		; Del del fondo
	pop af			;4e7d
	ld hl,0d370h		;4e7e   ; 0xD370 registros del PSG del fondo
	ld c,a			;4e81
	ld b,000h		;4e82
	add hl,bc			;4e84
	ld a,(hl)			;4e85
	pop bc			;4e86
	pop hl			;4e87
	ret			;4e88

; ----------------------------------------------------------------------
; DATOS t_notas: Los periodos del PSG, 63 notas
;   0x4e89..0x4f07  (126 bytes)
DATA_t_notas:
	defb 0aeh,006h,04eh,006h,0f3h,005h,09eh,005h,04dh,005h,001h,005h,0b9h,004h,075h,004h	; 4e89  ..N.....M.....u.
	defb 035h,004h,0f1h,003h,0c0h,003h,08ah,003h,057h,003h,027h,003h,0f9h,002h,0cfh,002h	; 4e99  5.......W.'.....
	defb 0a6h,002h,080h,002h,05ch,002h,03ah,002h,01ah,002h,0f8h,001h,0e0h,001h,0c5h,001h	; 4ea9  ....\.:.........
	defb 0abh,001h,093h,001h,07ch,001h,067h,001h,053h,001h,040h,001h,02eh,001h,01dh,001h	; 4eb9  ....|.g.S.@.....
	defb 00dh,001h,0fch,000h,0f0h,000h,0e2h,000h,0d5h,000h,0c9h,000h,0beh,000h,0b3h,000h	; 4ec9  ................
	defb 0a9h,000h,0a0h,000h,097h,000h,08eh,000h,086h,000h,07eh,000h,078h,000h,071h,000h	; 4ed9  ..........~.x.q.
	defb 06ah,000h,064h,000h,05fh,000h,059h,000h,054h,000h,050h,000h,04bh,000h,047h,000h	; 4ee9  j.d._.Y.T.P.K.G.
	defb 02fh,000h,02ch,000h,02ah,000h,025h,000h,023h,000h,0e2h,007h,000h,000h	; 4ef9  /.,.*.%.#.....

; ----------------------------------------------------------------------
; DATOS t_pistas: Donde empieza cada una de las 22
;   0x4f07..0x4f33  (44 bytes)
DATA_t_pistas:
	defb 05fh,04fh,05fh,04fh,061h,04fh,099h,051h,022h,052h,0a7h,056h,0d4h,056h,007h,057h	; 4f07  _O_OaO.Q"R.V.V.W
	defb 050h,057h,091h,058h,033h,059h,0d3h,059h,003h,05ah,06fh,05ah,03eh,05ah,0b6h,05ah	; 4f17  PW.X3Y.Y.ZoZ>Z.Z
	defb 0f6h,05ah,033h,05bh,070h,05bh,0b9h,05bh,038h,05ch,063h,05ch	; 4f27  .Z3[p[.[8\c\

; ----------------------------------------------------------------------
; DATOS t_mandan: Lo que manda cada pista: 0A las dos primeras, 1E las musicas
;   y 14 los efectos
;   0x4f33..0x4f49  (22 bytes)
DATA_t_mandan:
	defb 00ah,00ah,01eh,01eh,01eh,00fh,014h,014h,014h,014h,014h,014h,014h,014h,014h,014h	; 4f33  ................
	defb 014h,014h,014h,014h,014h,014h	; 4f43

; ----------------------------------------------------------------------
; DATOS t_canales: Que canales coge cada una: los tres, o tambien el ruido
;   0x4f49..0x4f5f  (22 bytes)
DATA_t_canales:
	defb 000h,000h,007h,007h,007h,007h,00fh,00fh,00fh,00fh,00fh,003h,00fh,00fh,00fh,00fh	; 4f49  ................
	defb 00fh,00fh,00fh,00fh,007h,007h	; 4f59

; ----------------------------------------------------------------------
; DATOS m_pistas: Las partituras
;   0x4f5f..0x5d1a  (3515 bytes)
DATA_m_pistas:
	defb 03eh,000h,027h,0b8h,028h,010h,029h,010h,02ah,00fh,02ch,012h,066h,0a3h,0c7h,02dh	; 4f5f  >.'.(.).*.,.f..-
	defb 001h,004h,0feh,008h,0d7h,004h,0feh,002h,065h,0a2h,02dh,001h,006h,02ch,024h,066h	; 4f6f  ........e.-..,$f
	defb 0a3h,0c2h,02dh,001h,004h,0feh,008h,0d7h,004h,0feh,008h,0c7h,004h,0feh,008h,02ch	; 4f7f  ..-............,
	defb 010h,05fh,097h,0d7h,02dh,001h,004h,03eh,008h,061h,098h,0c2h,02dh,001h,004h,03eh	; 4f8f  ._..-..>.a..-..>
	defb 008h,063h,09ah,0d3h,02dh,001h,004h,03eh,008h,02ch,012h,064h,0a0h,0c8h,02dh,001h	; 4f9f  .c..-..>.,.d..-.
	defb 004h,0feh,008h,0d4h,004h,0feh,002h,066h,0a2h,02dh,001h,006h,02ch,024h,067h,0a4h	; 4faf  .......f.-..,$g.
	defb 0c3h,02dh,001h,004h,0feh,008h,0d4h,004h,0feh,008h,0c8h,004h,0feh,008h,0d4h,004h	; 4fbf  .-..............
	defb 0feh,008h,02ch,00eh,066h,09eh,0ceh,02dh,001h,004h,07eh,0beh,002h,0cch,006h,064h	; 4fcf  ..,.f..-..~....d
	defb 09eh,0cah,02dh,001h,004h,07eh,0beh,002h,0c8h,006h,066h,0a3h,0c7h,02dh,001h,004h	; 4fdf  ..-..~....f..-..
	defb 0feh,008h,0d7h,004h,0feh,002h,065h,0a2h,02dh,001h,006h,02ch,024h,066h,0a3h,0c2h	; 4fef  ......e.-..,$f..
	defb 02dh,001h,004h,0feh,008h,0d7h,004h,0feh,008h,0c7h,004h,03eh,008h,02ch,010h,063h	; 4fff  -..........>.,.c
	defb 09fh,0d3h,02dh,001h,004h,03eh,008h,064h,0a1h,0d7h,02dh,001h,004h,07eh,0beh,002h	; 500f  ..-..>.d..-..~..
	defb 055h,006h,066h,0a3h,0d3h,02dh,001h,004h,07eh,0beh,002h,0d1h,006h,028h,00fh,029h	; 501f  U.f..-..~....(.)
	defb 00fh,067h,09fh,0cfh,005h,066h,0a6h,0feh,03ah,002h,006h,067h,0a7h,03ah,002h,006h	; 502f  .g...f..:..g.:..
	defb 069h,0a9h,03ah,002h,005h,06bh,0abh,03ah,002h,004h,03eh,008h,066h,09dh,0ceh,005h	; 503f  i.:..k.:..>.f...
	defb 064h,0a4h,0feh,03ah,002h,006h,066h,0a6h,03ah,002h,006h,067h,0a7h,03ah,002h,005h	; 504f  d..:..f.:..g.:..
	defb 069h,0a9h,03ah,002h,004h,03eh,008h,064h,09bh,0c8h,005h,066h,0a6h,03ah,002h,006h	; 505f  i.:..>.d...f.:..
	defb 067h,0a7h,03ah,002h,005h,03eh,008h,028h,010h,029h,010h,02ch,018h,066h,09dh,0cah	; 506f  g.:..>.(.).,.f..
	defb 02dh,001h,004h,0feh,010h,065h,09ch,02dh,001h,004h,02ch,050h,066h,09dh,0cah,02dh	; 507f  -....e.-..,Pf..-
	defb 001h,004h,0feh,014h,0cah,004h,0feh,008h,06eh,0a6h,02dh,001h,004h,03eh,008h,06dh	; 508f  ........n.-..>.m
	defb 0a2h,0cfh,02dh,001h,004h,07eh,0beh,002h,0cah,006h,06bh,0a4h,0c7h,02dh,001h,004h	; 509f  ..-..~....k..-..
	defb 07eh,0beh,002h,0c3h,006h,06ah,0a6h,0c2h,02dh,001h,004h,0feh,002h,068h,0a5h,02dh	; 50af  ~....j..-....h.-
	defb 001h,006h,06ah,0a6h,02dh,001h,006h,06bh,0a8h,02dh,001h,006h,06dh,0aah,0c2h,02dh	; 50bf  ..j.-..k.-..m..-
	defb 001h,004h,0feh,008h,0ceh,00ch,0feh,00ch,0c9h,004h,0feh,008h,07eh,092h,0c2h,02dh	; 50cf  ............~..-
	defb 001h,004h,03eh,002h,028h,00fh,061h,006h,063h,090h,0c0h,02dh,001h,004h,0beh,0feh	; 50df  ..>.(.a.c..-....
	defb 002h,064h,006h,028h,010h,02ch,018h,066h,0a2h,0fdh,02dh,001h,004h,0feh,008h,0cah	; 50ef  .d.(.,.f..-.....
	defb 008h,065h,0a1h,02dh,001h,004h,02ch,050h,066h,0a2h,02dh,001h,00ch,0c9h,004h,0feh	; 50ff  .e.-..,Pf.-.....
	defb 008h,0c5h,004h,0feh,008h,06eh,09fh,0ceh,02dh,001h,004h,03eh,008h,06dh,09dh,0cah	; 510f  .....n..-..>.m..
	defb 02dh,001h,004h,03eh,008h,06bh,0a2h,0cfh,02dh,001h,004h,03eh,008h,02ch,024h,06ah	; 511f  -..>.k..-..>.,$j
	defb 0a1h,0ceh,02dh,001h,006h,0feh,00ch,069h,0a0h,0ceh,02dh,001h,006h,02ch,00eh,06ah	; 512f  ..-....i..-..,.j
	defb 0a1h,0cch,02dh,001h,006h,0feh,006h,061h,09eh,0c0h,02dh,001h,004h,0feh,002h,06ah	; 513f  ..-....a..-....j
	defb 0a1h,02dh,001h,006h,06bh,0a6h,0cbh,02dh,001h,004h,0feh,002h,06ah,0a6h,02dh,001h	; 514f  .-..k..-....j.-.
	defb 006h,06bh,0a6h,0d7h,02dh,001h,004h,0feh,008h,02ch,010h,06dh,0a5h,0c9h,02dh,001h	; 515f  .k..-....,.m..-.
	defb 004h,03eh,008h,06bh,0a5h,0d5h,02dh,001h,004h,03eh,008h,02ch,014h,06ah,0a1h,0ceh	; 516f  .>.k..-..>.,.j..
	defb 02dh,001h,006h,0feh,00dh,066h,09fh,0c2h,02dh,001h,004h,03eh,001h,02ch,042h,02ah	; 517f  -....f..-..>.,B*
	defb 010h,066h,09eh,0c2h,02dh,001h,01eh,01eh,03eh,000h,027h,0b8h,028h,010h,029h,010h	; 518f  .f..-...>.'.(.).
	defb 02ah,00fh,02ch,018h,06bh,0a3h,0c7h,02dh,001h,006h,06ah,0a2h,0feh,02dh,001h,006h	; 519f  *.,.k..-..j..-..
	defb 06bh,0a3h,0d3h,02dh,001h,006h,0c7h,006h,0feh,006h,02ch,00ah,063h,09fh,0d3h,02dh	; 51af  k..-......,.c..-
	defb 001h,006h,066h,0a3h,0dfh,02dh,001h,006h,068h,0a3h,0c7h,02dh,001h,006h,02ch,008h	; 51bf  ..f..-..h..-..,.
	defb 069h,0a1h,0d1h,02dh,001h,006h,07eh,095h,0feh,02dh,001h,006h,061h,098h,0d1h,02dh	; 51cf  i..-..~..-..a..-
	defb 001h,006h,069h,0a1h,0c5h,02dh,001h,006h,068h,09fh,0cch,02dh,001h,006h,05fh,09ch	; 51df  ..i..-..h..-.._.
	defb 0feh,02dh,001h,006h,068h,09fh,0d8h,02dh,001h,006h,06bh,0a8h,0cch,02dh,001h,006h	; 51ef  .-..h..-..k..-..
	defb 05fh,09ah,0d3h,02dh,001h,006h,063h,09fh,0d3h,02dh,001h,006h,064h,0a1h,0dfh,02dh	; 51ff  _..-..c..-..d..-
	defb 001h,006h,02ch,030h,066h,0a3h,0c7h,02dh,001h,028h,00fh,029h,00dh,02ah,00dh,01eh	; 520f  ..,0f..-.(.).*..
	defb 012h,03eh,000h,027h,0b8h,034h,036h,052h,034h,0b1h,052h,034h,017h,053h,034h,0b1h	; 521f  .>.'.46R4.R4.S4.
	defb 052h,034h,0b3h,054h,033h,024h,052h,028h,00fh,029h,00ch,02ah,00dh,066h,09eh,0ceh	; 522f  R4.T3$R(.).*.f..
	defb 016h,0feh,002h,02ah,010h,02ch,00eh,07eh,0beh,0ceh,02dh,001h,008h,0c2h,02dh,001h	; 523f  ...*.,.~..-...-.
	defb 008h,0c2h,02dh,001h,036h,002h,066h,09eh,003h,07eh,0beh,001h,037h,02ah,00dh,066h	; 524f  ..-.6.f..~..7*.f
	defb 09fh,0ceh,016h,0feh,002h,02ah,010h,07eh,0beh,0ceh,02dh,001h,008h,0c2h,02dh,001h	; 525f  .....*.~..-...-.
	defb 008h,0c2h,02dh,001h,036h,002h,066h,0a0h,003h,07eh,0beh,001h,037h,02ah,00fh,066h	; 526f  ..-.6.f..~..7*.f
	defb 0a1h,0ceh,003h,03eh,00dh,055h,004h,07eh,004h,055h,093h,0c9h,003h,07eh,0beh,005h	; 527f  ...>.U.~.U...~..
	defb 057h,094h,003h,07eh,0beh,005h,059h,093h,003h,07eh,0beh,005h,05ah,092h,0ceh,004h	; 528f  W..~..Y..~..Z...
	defb 03eh,00ch,036h,002h,0c2h,004h,0feh,004h,037h,0c4h,004h,0feh,004h,0c6h,004h,0feh	; 529f  >.6.....7.......
	defb 004h,035h,027h,0b8h,028h,010h,029h,010h,02ah,00fh,02ch,00eh,05ah,097h,0c7h,02dh	; 52af  .5'.(.).*.,.Z..-
	defb 001h,008h,0feh,008h,066h,0a3h,02dh,001h,008h,066h,0a3h,0c2h,02dh,001h,008h,063h	; 52bf  ....f.-..f..-..c
	defb 09ah,0feh,02dh,001h,008h,063h,09fh,02dh,001h,008h,063h,09fh,0c7h,02dh,001h,008h	; 52cf  ..-..c.-..c..-..
	defb 05fh,097h,0feh,02dh,001h,008h,05fh,09ah,02dh,001h,008h,05fh,09ah,0c2h,02dh,001h	; 52df  _..-.._.-.._..-.
	defb 008h,0feh,008h,05ah,097h,02dh,001h,008h,05ah,097h,0c7h,02dh,001h,008h,0feh,008h	; 52ef  ...Z.-..Z..-....
	defb 059h,096h,0c6h,02dh,001h,008h,02ch,040h,05ah,097h,0c7h,02dh,001h,003h,0feh,005h	; 52ff  Y..-..,@Z..-....
	defb 036h,002h,0c2h,003h,0feh,005h,037h,035h,0c7h,008h,0feh,008h,0c6h,008h,057h,093h	; 530f  6.....75......W.
	defb 0c4h,02dh,001h,008h,058h,095h,0feh,02dh,001h,008h,059h,096h,0c2h,02dh,001h,008h	; 531f  .-..X..-..Y..-..
	defb 02ch,00eh,05ah,097h,0c7h,02dh,001h,008h,0feh,008h,066h,0a3h,02dh,001h,008h,066h	; 532f  ,.Z..-....f.-..f
	defb 0a3h,0c2h,02dh,001h,008h,063h,09ah,0feh,02dh,001h,008h,063h,09fh,02dh,001h,008h	; 533f  ..-..c..-..c.-..
	defb 063h,09fh,0c7h,02dh,001h,008h,05fh,097h,0feh,02dh,001h,008h,05fh,09ah,02dh,001h	; 534f  c..-.._..-.._.-.
	defb 008h,05fh,097h,0c2h,02dh,001h,008h,0c7h,008h,05eh,09bh,0cbh,02dh,001h,008h,05ch	; 535f  ._..-....^..-..\
	defb 093h,0cch,02dh,001h,008h,0feh,008h,05bh,092h,0cbh,02dh,001h,008h,02ch,040h,05ch	; 536f  ..-....[..-..,@\
	defb 093h,0cch,02dh,001h,004h,0feh,004h,0c0h,004h,0feh,004h,0c7h,004h,0feh,004h,0cch	; 537f  ..-.............
	defb 008h,0feh,008h,0c0h,005h,0feh,003h,058h,090h,0cch,02dh,001h,008h,05ah,091h,0c7h	; 538f  .......X..-..Z..
	defb 02dh,001h,008h,05bh,092h,0cbh,02dh,001h,008h,02ch,00eh,05ch,098h,0c9h,02dh,001h	; 539f  -..[..-..,.\..-.
	defb 008h,0feh,008h,068h,0a4h,02dh,001h,008h,068h,0a1h,0c4h,02dh,001h,008h,05ch,098h	; 53af  ...h.-..h..-..\.
	defb 02dh,001h,008h,064h,09ch,02dh,001h,004h,0feh,004h,064h,09ch,0d5h,02dh,001h,008h	; 53bf  -..d.-....d..-..
	defb 07eh,0beh,0c9h,008h,063h,09ah,0cbh,02dh,001h,008h,061h,09ch,0cch,02dh,001h,008h	; 53cf  ~...c..-..a..-..
	defb 0c0h,008h,05fh,09ch,0cdh,02dh,001h,008h,02ch,032h,05eh,095h,0ceh,02dh,001h,004h	; 53df  .._..-..,2^..-..
	defb 0feh,004h,0c2h,004h,0feh,004h,0ceh,004h,0feh,004h,05fh,099h,0d0h,02dh,001h,004h	; 53ef  .........._..-..
	defb 0feh,004h,0c4h,004h,0feh,004h,0d0h,004h,0feh,004h,02ch,028h,061h,09ah,02dh,001h	; 53ff  ..........,(a.-.
	defb 036h,002h,0d2h,004h,0feh,004h,037h,0d0h,004h,0feh,004h,0ceh,005h,0feh,003h,02ch	; 540f  6.....7........,
	defb 00eh,063h,09ah,0feh,02dh,001h,008h,064h,09ch,0cch,02dh,001h,008h,02ch,024h,066h	; 541f  .c..-..d..-..,$f
	defb 09ah,02dh,001h,036h,002h,0cbh,004h,0feh,004h,037h,0d7h,004h,07eh,004h,0cbh,004h	; 542f  .-.6.....7..~...
	defb 0feh,004h,02ch,00eh,063h,09fh,02dh,001h,005h,0feh,003h,05fh,097h,0cbh,02dh,001h	; 543f  ..,.c.-...._..-.
	defb 005h,0feh,003h,05ch,093h,0c0h,02dh,001h,008h,03eh,008h,05eh,09ah,02dh,001h,008h	; 544f  ...\..-..>.^.-..
	defb 05fh,09ch,0cch,02dh,001h,004h,03eh,004h,066h,02dh,001h,004h,07eh,004h,064h,09ch	; 545f  _..-..>.f-..~.d.
	defb 02dh,001h,004h,03eh,004h,02ch,030h,063h,09fh,02dh,001h,036h,002h,0c9h,004h,0feh	; 546f  -..>.,0c.-.6....
	defb 004h,037h,0d5h,004h,0feh,004h,0c9h,004h,0feh,004h,05ch,099h,02dh,001h,008h,063h	; 547f  .7........\.-..c
	defb 09fh,0cdh,02dh,001h,004h,0feh,004h,061h,09eh,0ceh,02dh,001h,008h,0feh,008h,0c2h	; 548f  ..-....a..-.....
	defb 008h,05eh,098h,0ceh,02dh,001h,008h,05ch,0beh,0feh,02dh,001h,008h,05bh,098h,0c6h	; 549f  .^..-..\..-..[..
	defb 02dh,001h,008h,035h,0c7h,006h,02ch,00eh,0feh,00ah,0cbh,004h,0feh,004h,05ah,08eh	; 54af  -..5..,.......Z.
	defb 0ceh,02dh,001h,004h,03eh,004h,05ch,099h,02dh,001h,004h,03eh,004h,05eh,098h,0c2h	; 54bf  .-..>.\.-..>.^..
	defb 02dh,001h,004h,03eh,004h,05fh,097h,0c7h,02dh,001h,008h,03eh,008h,05ah,097h,0c7h	; 54cf  -..>._..-..>.Z..
	defb 02dh,001h,004h,0feh,004h,05fh,097h,0d3h,02dh,001h,004h,0feh,004h,063h,09ah,02dh	; 54df  -...._..-....c.-
	defb 001h,008h,066h,097h,0ceh,02dh,001h,004h,0feh,004h,06bh,0a3h,0d3h,02dh,001h,008h	; 54ef  ..f..-....k..-..
	defb 03eh,008h,06ah,0a2h,0ceh,02dh,001h,004h,0feh,004h,06bh,0a3h,0c7h,02dh,001h,004h	; 54ff  >.j..-....k..-..
	defb 0feh,004h,07eh,0beh,0c9h,02dh,001h,004h,0feh,004h,069h,09fh,0cbh,02dh,001h,004h	; 550f  ..~..-....i..-..
	defb 0feh,004h,068h,09fh,0cch,02dh,001h,004h,0feh,004h,07eh,0beh,0cch,02dh,001h,004h	; 551f  ..h..-....~..-..
	defb 0feh,004h,067h,09fh,0cbh,02dh,001h,004h,0feh,004h,02ch,030h,068h,09fh,0cch,02dh	; 552f  ..g..-....,0h..-
	defb 001h,004h,0beh,0feh,004h,093h,0d0h,004h,0beh,0feh,004h,098h,0d3h,004h,0beh,0feh	; 553f  ................
	defb 004h,09fh,0d8h,006h,03eh,00ah,02ch,00ch,05ch,098h,0d3h,02dh,001h,004h,0feh,004h	; 554f  ....>.,.\..-....
	defb 05fh,09ch,0d8h,02dh,001h,004h,0feh,004h,064h,0beh,02dh,001h,008h,068h,09fh,0cch	; 555f  _..-....d.-..h..
	defb 02dh,001h,004h,0feh,004h,02ch,030h,067h,09fh,0cfh,02dh,001h,008h,0feh,008h,0cah	; 556f  -....,0g..-.....
	defb 004h,0feh,004h,0c3h,004h,0feh,004h,05fh,09bh,0cah,02dh,001h,004h,0feh,004h,067h	; 557f  ......._..-....g
	defb 09fh,0c3h,02dh,001h,004h,0feh,004h,066h,097h,0d3h,02dh,001h,004h,0beh,0feh,004h	; 558f  ..-....f..-.....
	defb 09ah,0c7h,004h,0beh,0feh,004h,09fh,0c7h,004h,0beh,0feh,004h,0a3h,0c7h,004h,03eh	; 559f  ...............>
	defb 004h,05fh,097h,02dh,001h,008h,066h,0a3h,02dh,001h,008h,064h,09bh,0cch,02dh,001h	; 55af  ._.-..f.-..d..-.
	defb 004h,0beh,0feh,004h,0d8h,004h,0feh,004h,064h,09bh,0d3h,02dh,001h,004h,0feh,004h	; 55bf  ........d..-....
	defb 0d8h,004h,0feh,004h,05bh,098h,0c0h,02dh,001h,004h,0feh,004h,064h,09eh,0c2h,02dh	; 55cf  ....[..-....d..-
	defb 001h,004h,0feh,004h,029h,00dh,063h,09fh,0d3h,02dh,001h,004h,0beh,0feh,004h,093h	; 55df  ....).c..-......
	defb 004h,0beh,004h,09eh,0ceh,02dh,001h,004h,0feh,004h,09dh,0c7h,008h,02ch,00ch,064h	; 55ef  .....-.......,.d
	defb 0a1h,0d3h,02dh,001h,004h,0feh,004h,066h,09dh,0cbh,02dh,001h,004h,0feh,004h,029h	; 55ff  ..-....f..-....)
	defb 010h,06bh,09ch,0cch,02dh,001h,008h,0feh,008h,068h,09fh,02dh,001h,008h,064h,09ch	; 560f  .k..-....h.-..d.
	defb 0c0h,02dh,001h,008h,05fh,09ch,0feh,02dh,001h,008h,068h,09eh,0cch,02dh,001h,008h	; 561f  .-.._..-..h..-..
	defb 02ch,030h,066h,09fh,0cbh,02dh,001h,004h,0feh,004h,0d7h,004h,0feh,004h,0cbh,004h	; 562f  ,0f..-..........
	defb 0feh,004h,02ch,00eh,064h,09ch,0cch,02dh,001h,004h,0feh,004h,05ch,098h,0d3h,02dh	; 563f  ..,.d..-....\..-
	defb 001h,004h,0beh,0feh,004h,064h,09ch,0cch,02dh,001h,004h,0feh,004h,063h,09ah,0ceh	; 564f  .....d..-....c..
	defb 02dh,001h,004h,0feh,004h,05ah,0beh,02dh,001h,008h,063h,093h,0c2h,02dh,001h,004h	; 565f  -....Z.-..c..-..
	defb 0feh,004h,061h,098h,0ceh,02dh,001h,004h,0feh,004h,05ch,0beh,02dh,001h,008h,05eh	; 566f  ..a..-....\.-..^
	defb 098h,0c2h,02dh,001h,004h,0feh,004h,05fh,097h,0c7h,02dh,001h,004h,0feh,004h,05ah	; 567f  ..-...._..-....Z
	defb 0beh,0feh,02dh,001h,008h,05fh,098h,0c7h,02dh,001h,004h,0feh,004h,02ch,040h,05fh	; 568f  ..-.._..-....,@_
	defb 097h,0c7h,02dh,001h,014h,03eh,005h,035h,027h,0b8h,028h,010h,029h,010h,02ah,010h	; 569f  ..-..>.5'.(.).*.
	defb 02ch,005h,06eh,0b8h,0fbh,02dh,001h,008h,02dh,001h,007h,02dh,001h,006h,02dh,001h	; 56af  ,.n..-..-..-..-.
	defb 005h,02ch,004h,02dh,001h,004h,02ch,003h,02dh,001h,003h,02ch,002h,02dh,001h,002h	; 56bf  .,.-..,.-..,.-..
	defb 02dh,001h,011h,03eh,000h,027h,080h,028h,00fh,029h,00fh,02ah,00fh,0feh,026h,01fh	; 56cf  -..>.'.(.).*..&.
	defb 04ah,089h,002h,028h,010h,029h,010h,027h,088h,02ch,007h,02dh,001h,040h,08bh,036h	; 56df  J..(.).'.,.-.@.6
	defb 002h,026h,01fh,038h,0d0h,03ah,0d0h,001h,038h,050h,03ah,050h,001h,026h,018h,038h	; 56ef  .&.8.:..8P:P.&.8
	defb 030h,03ah,030h,001h,037h,039h,03eh,000h,027h,087h,034h,095h,057h,026h,01fh,036h	; 56ff  0:0.79>.'.4.W&.6
	defb 006h,034h,023h,058h,037h,034h,029h,058h,028h,00dh,029h,00dh,02ah,00dh,034h,029h	; 570f  .4#X74)X(.).*.4)
	defb 058h,028h,00bh,029h,00bh,02ah,00bh,034h,029h,058h,028h,009h,029h,009h,02ah,009h	; 571f  X(.).*.4)X(.).*.
	defb 034h,029h,058h,028h,007h,029h,007h,02ah,007h,034h,029h,058h,028h,005h,029h,005h	; 572f  4)X(.).*.4)X(.).
	defb 02ah,005h,034h,029h,058h,028h,003h,029h,003h,02ah,003h,034h,029h,058h,039h,03eh	; 573f  *.4)X(.).*.4)X9>
	defb 000h,034h,093h,057h,034h,048h,058h,002h,036h,002h,034h,071h,058h,037h,036h,003h	; 574f  .4.W4HX.6.4qX76.
	defb 034h,023h,058h,037h,028h,00dh,029h,00dh,02ah,00dh,034h,029h,058h,029h,00bh,02ah	; 575f  4#X7(.).*.4)X).*
	defb 00bh,026h,01eh,034h,04eh,058h,028h,00bh,029h,009h,02ah,009h,034h,029h,058h,028h	; 576f  .&.4NX(.).*.4)X(
	defb 009h,029h,007h,02ah,007h,034h,029h,058h,028h,007h,029h,005h,02ah,005h,034h,029h	; 577f  .).*.4)X(.).*.4)
	defb 058h,039h,03eh,000h,027h,087h,026h,01fh,028h,000h,029h,000h,02ah,000h,028h,001h	; 578f  X9>.'.&.(.).*.(.
	defb 029h,001h,02ah,001h,001h,026h,01ch,028h,002h,029h,002h,02ah,002h,001h,026h,01fh	; 579f  ).*..&.(.).*..&.
	defb 028h,003h,029h,003h,02ah,003h,001h,026h,01ch,028h,004h,029h,004h,02ah,004h,001h	; 57af  (.).*..&.(.).*..
	defb 026h,01fh,028h,005h,029h,005h,02ah,005h,001h,026h,01ch,028h,006h,029h,006h,02ah	; 57bf  &.(.).*..&.(.).*
	defb 006h,001h,026h,01fh,028h,007h,029h,007h,02ah,007h,001h,026h,01ch,028h,008h,029h	; 57cf  ..&.(.).*..&.(.)
	defb 008h,02ah,008h,001h,026h,01fh,028h,009h,029h,009h,02ah,009h,001h,026h,01ch,028h	; 57df  .*..&.(.).*..&.(
	defb 00ah,029h,00ah,02ah,00ah,001h,026h,01fh,028h,00bh,029h,00bh,02ah,00bh,001h,026h	; 57ef  .).*..&.(.).*..&
	defb 01ch,028h,00ch,029h,00ch,02ah,00ch,001h,026h,01fh,028h,00dh,029h,00dh,02ah,00dh	; 57ff  .(.).*..&.(.).*.
	defb 001h,026h,01ch,028h,00eh,029h,00eh,02ah,00eh,001h,026h,01fh,028h,00fh,029h,00fh	; 580f  .&.(.).*..&.(.).
	defb 02ah,00fh,001h,035h,028h,00fh,029h,00fh,02ah,00fh,026h,01eh,002h,026h,015h,001h	; 581f  *..5(.).*.&..&..
	defb 026h,01eh,002h,026h,019h,001h,026h,01eh,002h,026h,017h,001h,026h,01eh,002h,026h	; 582f  &..&..&..&..&..&
	defb 01bh,001h,026h,01eh,002h,026h,013h,001h,035h,028h,00fh,029h,00eh,02ah,00eh,027h	; 583f  ..&..&..5(.).*.'
	defb 08eh,077h,036h,007h,038h,0fbh,001h,037h,07ah,002h,036h,007h,038h,004h,001h,037h	; 584f  .w6.8..7z.6.8..7
	defb 07bh,002h,036h,007h,038h,004h,001h,037h,07ch,004h,036h,00ch,038h,002h,002h,037h	; 585f  {.6.8..7|.6.8..7
	defb 07eh,035h,028h,00fh,029h,00eh,02ah,00eh,027h,08eh,075h,001h,036h,006h,038h,0f9h	; 586f  ~5(.).*.'.u.6.8.
	defb 001h,037h,036h,003h,038h,006h,001h,037h,076h,001h,036h,007h,038h,0f9h,001h,037h	; 587f  .76.8..7v.6.8..7
	defb 07eh,035h,027h,087h,03eh,028h,010h,029h,010h,02ah,010h,02ch,004h,036h,003h,026h	; 588f  ~5'.>(.).*.,.6.&
	defb 009h,02dh,001h,001h,026h,00dh,001h,037h,036h,002h,026h,003h,02dh,001h,001h,026h	; 589f  .-..&..76.&.-..&
	defb 005h,001h,037h,028h,00ch,029h,00ch,02ah,00ch,026h,00ah,034h,02ch,059h,028h,008h	; 58af  ..7(.).*.&.4,Y(.
	defb 029h,008h,02ah,008h,034h,02ch,059h,028h,005h,029h,005h,02ah,005h,034h,02ch,059h	; 58bf  ).*.4,Y(.).*.4,Y
	defb 028h,002h,029h,002h,02ah,002h,034h,02ch,059h,028h,009h,029h,009h,02ah,009h,026h	; 58cf  (.).*.4,Y(.).*.&
	defb 01fh,001h,039h,002h,03dh,026h,010h,028h,008h,029h,008h,02ah,008h,002h,039h,003h	; 58df  ..9.=&.(.).*..9.
	defb 03dh,026h,012h,028h,007h,029h,007h,02ah,007h,002h,039h,003h,03dh,026h,014h,028h	; 58ef  =&.(.).*..9.=&.(
	defb 006h,029h,006h,02ah,006h,002h,039h,003h,03dh,026h,016h,028h,005h,029h,005h,02ah	; 58ff  .).*..9.=&.(.).*
	defb 005h,002h,039h,003h,03dh,026h,018h,028h,004h,029h,004h,02ah,004h,002h,039h,003h	; 590f  ..9.=&.(.).*..9.
	defb 03dh,026h,01ah,028h,003h,029h,003h,02ah,003h,002h,039h,03eh,000h,002h,027h,0bfh	; 591f  =&.(.).*..9>..'.
	defb 001h,027h,087h,035h,027h,08fh,028h,010h,029h,010h,02ah,010h,02ch,030h,02dh,001h	; 592f  .'.5'.(.).*.,0-.
	defb 036h,003h,026h,004h,001h,026h,006h,001h,037h,026h,001h,002h,026h,003h,002h,028h	; 593f  6.&..&..7&..&..(
	defb 00dh,029h,00dh,02ah,00dh,039h,03bh,034h,0bfh,059h,028h,00ch,029h,00ch,02ah,00ch	; 594f  .).*.9.4.Y(.).*.
	defb 034h,0c9h,059h,028h,00bh,029h,00bh,02ah,00bh,034h,0bfh,059h,028h,00ah,029h,00ah	; 595f  4.Y(.).*.4.Y(.).
	defb 02ah,00ah,034h,0c9h,059h,028h,009h,029h,009h,02ah,009h,034h,0bfh,059h,028h,008h	; 596f  *.4.Y(.).*.4.Y(.
	defb 029h,008h,02ah,008h,034h,0c9h,059h,028h,007h,029h,007h,02ah,007h,034h,0bfh,059h	; 597f  ).*.4.Y(.).*.4.Y
	defb 028h,006h,029h,006h,02ah,006h,034h,0c9h,059h,028h,005h,029h,005h,02ah,005h,034h	; 598f  (.).*.4.Y(.).*.4
	defb 0bfh,059h,028h,004h,029h,004h,02ah,004h,034h,0c9h,059h,028h,003h,029h,003h,02ah	; 599f  .Y(.).*.4.Y(.).*
	defb 003h,034h,0bfh,059h,028h,002h,029h,002h,02ah,002h,034h,0c9h,059h,039h,03eh,000h	; 59af  .4.Y(.).*.4.Y9>.
	defb 026h,003h,001h,026h,007h,001h,026h,00bh,001h,035h,026h,00fh,001h,026h,013h,001h	; 59bf  &..&..&..5&..&..
	defb 026h,017h,001h,035h,027h,0bch,028h,010h,029h,010h,02ah,010h,02ch,004h,05ch,098h	; 59cf  &..5'.(.).*.,.\.
	defb 0e8h,02dh,001h,001h,028h,00ch,029h,00ch,02ah,00ah,05ah,09bh,0e6h,001h,028h,008h	; 59df  .-..(.).*.Z...(.
	defb 029h,007h,02ah,007h,059h,093h,0e5h,001h,028h,005h,029h,004h,02ah,005h,058h,098h	; 59ef  ).*.Y...(.).*.X.
	defb 0e4h,001h,03eh,000h,027h,080h,026h,007h,028h,00fh,029h,00fh,02ah,00fh,04ch,08bh	; 59ff  ..>.'.&.(.).*.L.
	defb 0cah,001h,026h,01eh,04fh,08eh,0cch,001h,026h,00ah,05ch,09bh,0d9h,001h,026h,004h	; 5a0f  ..&.O...&.\...&.
	defb 060h,09fh,0ddh,001h,027h,088h,026h,000h,028h,00dh,029h,00dh,02ah,00dh,065h,0a4h	; 5a1f  `...'.&.(.).*.e.
	defb 0e2h,001h,028h,009h,029h,00ah,02ah,009h,069h,0a8h,0e7h,001h,039h,03eh,000h,027h	; 5a2f  ..(.).*.i...9>.'
	defb 080h,026h,01ch,028h,00fh,029h,00fh,02ah,00fh,04ch,08bh,0cah,001h,026h,01fh,042h	; 5a3f  .&.(.).*.L...&.B
	defb 081h,0c0h,001h,026h,010h,04bh,08ah,0c8h,001h,026h,006h,043h,081h,0c0h,001h,027h	; 5a4f  ...&.K...&.C...'
	defb 088h,026h,000h,054h,093h,0d1h,001h,026h,01fh,058h,097h,0d5h,001h,039h,03eh,000h	; 5a5f  .&.T...&.X...9>.
	defb 027h,080h,026h,000h,028h,00fh,029h,00fh,02ah,00fh,001h,026h,008h,001h,026h,01fh	; 5a6f  '.&.(.).*..&..&.
	defb 047h,086h,0c5h,001h,026h,018h,040h,08bh,0fdh,001h,028h,00eh,029h,00eh,02ah,00eh	; 5a7f  G...&.@...(.).*.
	defb 026h,014h,04ch,08bh,0cah,001h,028h,00ch,029h,00ch,02ah,00ch,026h,010h,058h,097h	; 5a8f  &.L...(.).*.&.X.
	defb 0d6h,001h,028h,00ah,029h,00ah,02ah,00ah,026h,008h,065h,0a3h,0e2h,001h,026h,000h	; 5a9f  ..(.).*.&.e...&.
	defb 06bh,0a8h,0e4h,001h,039h,03eh,000h,027h,080h,028h,00fh,029h,00fh,02ah,00fh,036h	; 5aaf  k...9>.'.(.).*.6
	defb 002h,026h,01fh,048h,085h,0c1h,001h,026h,01ch,042h,081h,0c2h,001h,026h,018h,054h	; 5abf  .&.H...&.B...&.T
	defb 091h,0cdh,001h,037h,036h,002h,026h,008h,028h,00bh,029h,00bh,02ah,00bh,054h,091h	; 5acf  ...76.&.(.).*.T.
	defb 0cdh,001h,026h,002h,028h,00fh,029h,00fh,02ah,00fh,060h,09dh,0d9h,001h,027h,087h	; 5adf  ..&.(.).*.`...'.
	defb 001h,027h,080h,037h,039h,03eh,000h,027h,080h,028h,00fh,029h,00fh,02ah,00fh,026h	; 5aef  .'.79>.'.(.).*.&
	defb 014h,057h,094h,0d0h,001h,026h,010h,05ch,099h,0d5h,001h,026h,01fh,061h,09eh,0dah	; 5aff  .W...&.\...&.a..
	defb 001h,026h,008h,05ch,099h,0d5h,001h,027h,088h,028h,00dh,029h,00dh,02ah,00dh,026h	; 5b0f  .&.\...'.(.).*.&
	defb 000h,063h,0a0h,0dch,001h,028h,009h,029h,00ah,02ah,009h,026h,001h,06ah,0a7h,0e3h	; 5b1f  .c...(.).*.&.j..
	defb 001h,039h,03eh,000h,027h,087h,028h,010h,029h,010h,02ah,010h,02ch,010h,02dh,001h	; 5b2f  .9>.'.(.).*.,.-.
	defb 026h,01fh,001h,026h,010h,001h,027h,080h,028h,00fh,029h,00fh,02ah,00fh,026h,008h	; 5b3f  &..&..'.(.).*.&.
	defb 053h,090h,0cch,001h,026h,004h,05ch,099h,0d5h,001h,027h,088h,028h,00dh,029h,00dh	; 5b4f  S...&.\...'.(.).
	defb 02ah,00dh,026h,000h,063h,0a0h,0dch,001h,026h,01fh,066h,0a3h,0dfh,001h,039h,03eh	; 5b5f  *.&.c...&.f...9>
	defb 000h,027h,080h,028h,00fh,029h,00fh,02ah,00fh,036h,002h,026h,014h,061h,0a0h,0dfh	; 5b6f  .'.(.).*.6.&.a..
	defb 001h,026h,000h,053h,092h,0d1h,001h,037h,028h,00eh,029h,00eh,02ah,00eh,026h,00ch	; 5b7f  .&.S...7(.).*.&.
	defb 050h,08fh,0ceh,001h,026h,006h,053h,092h,0d1h,001h,027h,088h,028h,00ch,029h,00ch	; 5b8f  P...&.S...'.(.).
	defb 02ah,00ch,026h,004h,05ah,099h,098h,001h,028h,00ah,029h,00ah,02ah,00ah,026h,000h	; 5b9f  *.&.Z...(.).*.&.
	defb 064h,0a3h,0e2h,001h,027h,087h,002h,039h,03eh,000h,027h,084h,028h,00fh,029h,00fh	; 5baf  d...'..9>.'.(.).
	defb 02ah,00fh,026h,018h,047h,084h,0c0h,001h,026h,014h,053h,090h,0cch,001h,027h,087h	; 5bbf  *.&.G...&.S...'.
	defb 026h,009h,001h,026h,006h,028h,00eh,029h,00eh,02ah,00eh,001h,026h,003h,028h,00dh	; 5bcf  &..&.(.).*..&.(.
	defb 029h,00dh,02ah,00dh,001h,026h,009h,028h,00eh,029h,00eh,02ah,00eh,001h,026h,006h	; 5bdf  ).*..&.(.).*..&.
	defb 028h,00dh,029h,00dh,02ah,00dh,001h,026h,003h,028h,00ch,029h,00ch,02ah,00ch,001h	; 5bef  (.).*..&.(.).*..
	defb 026h,009h,028h,00bh,029h,00bh,02ah,00bh,001h,026h,006h,028h,00ah,029h,00ah,02ah	; 5bff  &.(.).*..&.(.).*
	defb 00ah,001h,026h,003h,028h,009h,029h,009h,02ah,009h,001h,026h,009h,028h,008h,029h	; 5c0f  ..&.(.).*..&.(.)
	defb 008h,02ah,008h,001h,026h,006h,028h,007h,029h,007h,02ah,007h,001h,026h,003h,028h	; 5c1f  .*..&.(.).*..&.(
	defb 006h,029h,006h,02ah,006h,001h,039h,03eh,000h,027h,0b8h,028h,010h,029h,010h,02ah	; 5c2f  .).*..9>.'.(.).*
	defb 010h,02ch,003h,075h,0b4h,0f3h,02dh,001h,002h,028h,00dh,029h,00dh,02ah,00bh,034h	; 5c3f  .,.u..-..(.).*.4
	defb 05ch,05ch,028h,009h,029h,009h,02ah,007h,034h,05ch,05ch,03eh,000h,07bh,0b9h,0e8h	; 5c4f  \\(.).*.4\\>.{..
	defb 001h,03eh,001h,035h,027h,0b8h,028h,000h,029h,000h,02ah,000h,04ch,08ch,0cch,034h	; 5c5f  .>.5'.(.).*.L..4
	defb 003h,05dh,028h,002h,029h,002h,02ah,002h,034h,003h,05dh,028h,004h,029h,004h,02ah	; 5c6f  .](.).*.4.](.).*
	defb 004h,034h,003h,05dh,028h,006h,029h,006h,02ah,006h,034h,003h,05dh,028h,008h,029h	; 5c7f  .4.](.).*.4.](.)
	defb 008h,02ah,008h,034h,003h,05dh,028h,00ah,029h,00ah,02ah,00ah,034h,003h,05dh,028h	; 5c8f  .*.4.](.).*.4.](
	defb 00ch,029h,00ch,02ah,00ch,034h,003h,05dh,028h,00fh,029h,00fh,02ah,00fh,004h,036h	; 5c9f  .).*.4.](.).*..6
	defb 00ah,038h,038h,03ah,040h,03ch,0d0h,001h,038h,0e8h,03ah,0e4h,03ch,048h,001h,037h	; 5caf  .88:@<..8.:.<H.7
	defb 034h,00bh,05dh,028h,00dh,029h,00dh,02ah,00dh,034h,00bh,05dh,028h,00bh,029h,00bh	; 5cbf  4.](.).*.4.](.).
	defb 02ah,00bh,034h,00bh,05dh,028h,009h,029h,009h,02ah,009h,034h,00bh,05dh,028h,007h	; 5ccf  *.4.](.).*.4.](.
	defb 029h,007h,02ah,007h,034h,00bh,05dh,028h,005h,029h,005h,02ah,005h,034h,00bh,05dh	; 5cdf  ).*.4.](.).*.4.]
	defb 028h,003h,029h,003h,02ah,003h,034h,00bh,05dh,028h,001h,029h,001h,02ah,001h,034h	; 5cef  (.).*.4.](.).*.4
	defb 00bh,05dh,03eh,000h,038h,0f0h,03ah,0e0h,03ch,0c0h,002h,035h,038h,060h,03ah,068h	; 5cff  .]>.8.:.<..58`:h
	defb 03ch,0f0h,001h,038h,0f0h,03ah,0f0h,03ch,070h,001h,035h	; 5d0f  <..8.:.<p.5

; ----------------------------------------------------------------------
; DATOS ceros_b02: Sin usar: todo 0
;   0x5d1a..0x5e00  (230 bytes)
DATA_ceros_b02:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5d1a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5d2a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5d3a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5d4a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5d5a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5d6a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5d7a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5d8a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5d9a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5daa  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5dba  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5dca  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5dda  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5dea  ................
	defb 000h,000h,000h,000h,000h,000h	; 5dfa

; ----------------------------------------------------------------------
; DATOS relleno_b02_2: Sin usar: todo FF
;   0x5e00..0x6200  (1024 bytes)
DATA_relleno_b02_2:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5e00  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5e10  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5e20  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5e30  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5e40  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5e50  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5e60  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5e70  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5e80  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5e90  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5ea0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5eb0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5ec0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5ed0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5ee0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5ef0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5f00  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5f10  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5f20  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5f30  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5f40  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5f50  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5f60  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5f70  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5f80  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5f90  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5fa0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5fb0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5fc0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5fd0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5fe0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5ff0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6000  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6010  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6020  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6030  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6040  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6050  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6060  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6070  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6080  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6090  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 60a0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 60b0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 60c0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 60d0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 60e0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 60f0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6100  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6110  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6120  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6130  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6140  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6150  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6160  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6170  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6180  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6190  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 61a0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 61b0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 61c0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 61d0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 61e0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 61f0  ................

; ----------------------------------------------------------------------
; DATOS h_portada: La hoja 5, comprimida: el rotulo, los nombres de la portada
;   y el final
;   0x6200..0x792e  (5934 bytes)
DATA_h_portada:
	defb 0beh,003h,002h,0beh,011h,094h,04ch,0beh,003h,002h,0beh,007h,0ffh,094h,0ffh,000h	; 6200  ......L.........
	defb 0beh,004h,060h,0ffh,000h,0ffh,000h,0beh,004h,060h,0ffh,000h,0beh,004h,094h,0beh	; 6210  ..`......`......
	defb 007h,0ffh,0bfh,0b6h,0beh,004h,094h,0beh,00bh,0ffh,094h,0beh,00bh,0ffh,000h,0ffh	; 6220  ................
	defb 000h,0beh,008h,010h,0beh,003h,0ffh,000h,0beh,008h,010h,0ffh,000h,0ffh,000h,0beh	; 6230  ................
	defb 008h,010h,0ffh,000h,0ffh,000h,010h,010h,0bdh,0b2h,04eh,0b0h,0beh,005h,0ffh,000h	; 6240  ..........N.....
	defb 094h,0bdh,0afh,06bh,06bh,049h,0beh,005h,0ffh,049h,049h,06bh,0b1h,0beh,009h,0ffh	; 6250  ...kkI...IIk....
	defb 000h,094h,000h,0beh,009h,0ffh,0b9h,0efh,0ffh,0ffh,0bdh,0bdh,0bdh,0b2h,0beh,004h	; 6260  ................
	defb 060h,0bdh,0b0h,06bh,000h,0ffh,0bfh,0b6h,040h,0beh,004h,060h,0d6h,0bfh,0bfh,000h	; 6270  `..k....@..`....
	defb 06bh,0b1h,0beh,008h,010h,0b1h,0beh,008h,010h,0bah,0beh,003h,010h,0bdh,0bdh,0bdh	; 6280  k...............
	defb 0bdh,0b9h,0ffh,040h,060h,020h,0b2h,020h,09fh,000h,02eh,0bdh,0bdh,0bdh,0bdh,0bdh	; 6290  ...@` . ........
	defb 0bdh,0bdh,000h,06bh,049h,000h,020h,0b6h,049h,045h,0bdh,0bdh,0bdh,0bdh,0bdh,0bdh	; 62a0  ...kI. .IE......
	defb 0bdh,0afh,0bfh,0b6h,040h,0b7h,0d6h,000h,094h,0bdh,0bdh,0bdh,0bdh,0bdh,0bdh,0b6h	; 62b0  ....@...........
	defb 0ffh,0beh,004h,09fh,0b1h,020h,0b0h,0beh,003h,09fh,0bdh,0bdh,0b6h,0beh,003h,0efh	; 62c0  ..... ..........
	defb 0b9h,0ffh,0beh,008h,0efh,0b0h,0ffh,0efh,0efh,0b0h,0bfh,0bch,0beh,010h,0e4h,064h	; 62d0  ...............d
	defb 04eh,0bdh,0afh,06bh,0beh,006h,0ffh,0b5h,0ffh,000h,060h,0bdh,0bdh,0b6h,0ffh,000h	; 62e0  N..k......`.....
	defb 010h,0b7h,06bh,0beh,00ah,0ffh,000h,06bh,0ffh,0ffh,0ffh,0beh,006h,010h,0ffh,000h	; 62f0  ..k....k........
	defb 0beh,004h,094h,0beh,00fh,0ffh,0bfh,0b6h,0beh,004h,094h,010h,010h,0ffh,000h,0ffh	; 6300  ................
	defb 000h,010h,010h,0ffh,000h,0beh,008h,010h,0beh,003h,0ffh,000h,0beh,008h,010h,0ffh	; 6310  ................
	defb 000h,0beh,00fh,0ffh,094h,0beh,004h,0ffh,0beh,004h,094h,0beh,008h,0ffh,010h,010h	; 6320  ................
	defb 0beh,006h,0ffh,010h,010h,0beh,009h,0ffh,0beh,005h,094h,010h,010h,0ffh,000h,0beh	; 6330  ................
	defb 004h,094h,0b7h,06bh,06bh,049h,0beh,00dh,0ffh,049h,049h,06bh,0bdh,0b2h,0efh,0ffh	; 6340  ...kkI...IIk....
	defb 0ffh,0b8h,0beh,00eh,0ffh,000h,094h,0beh,003h,0ffh,000h,094h,0b0h,0beh,008h,0ffh	; 6350  ................
	defb 0afh,0efh,0beh,005h,0ffh,0afh,0efh,0beh,007h,0ffh,000h,094h,0bdh,0b2h,06bh,000h	; 6360  ..............k.
	defb 0ffh,0bfh,0b6h,00ch,0beh,00ch,010h,0a6h,0f3h,000h,06bh,0b8h,0bfh,0b6h,0b6h,0beh	; 6370  ..........k.....
	defb 003h,010h,0b4h,0a6h,0afh,0beh,00eh,010h,0afh,0beh,003h,010h,0b2h,0beh,008h,010h	; 6380  ................
	defb 0b0h,0beh,005h,010h,0b0h,0beh,007h,010h,0bdh,0b5h,0ffh,00ch,010h,01ch,0bah,01ch	; 6390  ................
	defb 0efh,000h,02eh,0b6h,049h,049h,01ch,0bdh,0afh,049h,049h,0bdh,0bdh,0bdh,0bdh,0b6h	; 63a0  ....II...II.....
	defb 06bh,049h,000h,01ch,0bdh,000h,049h,045h,094h,0b5h,022h,000h,0f3h,0bdh,000h,0efh	; 63b0  kI....IE..".....
	defb 000h,0bfh,0b6h,094h,0bdh,0bdh,0bdh,0bdh,0b6h,0bfh,0b6h,00ch,0bdh,0afh,0a6h,0b8h	; 63c0  ................
	defb 06bh,000h,0efh,0a6h,0bah,0a6h,0efh,000h,0ffh,0bdh,0bdh,0bdh,0bdh,0afh,0beh,006h	; 63d0  k...............
	defb 0efh,0b1h,01ch,0b4h,0beh,003h,0efh,0bdh,0b2h,06bh,049h,049h,0beh,00dh,0efh,049h	; 63e0  .........kII...I
	defb 049h,0ffh,000h,094h,000h,0beh,00eh,0efh,0afh,0beh,003h,0efh,0b4h,0beh,006h,0efh	; 63f0  I...............
	defb 0afh,0beh,00eh,0efh,0bdh,0beh,007h,0ffh,0b9h,0ffh,000h,010h,0bdh,0afh,0beh,003h	; 6400  ................
	defb 0e4h,0c6h,08fh,0beh,00eh,0ffh,0bfh,0b6h,070h,070h,0e4h,0e4h,0beh,00fh,0ffh,000h	; 6410  ........pp......
	defb 0beh,004h,0ffh,000h,0beh,003h,0e4h,0b0h,0beh,005h,0ffh,0b0h,0beh,00dh,0ffh,0b1h	; 6420  ................
	defb 0beh,004h,0e4h,0b1h,0beh,003h,0e4h,0e4h,0beh,008h,002h,0beh,00fh,0ffh,000h,0ffh	; 6430  ................
	defb 000h,0beh,008h,05ch,0ffh,000h,0ffh,000h,0beh,008h,05ch,0ffh,000h,0beh,004h,094h	; 6440  ...\......\.....
	defb 0beh,00fh,0ffh,0bfh,0b6h,0beh,00ch,094h,0beh,00fh,0ffh,0bfh,0b6h,0beh,004h,094h	; 6450  ................
	defb 0beh,007h,0ffh,000h,0ffh,000h,0beh,008h,05ch,0beh,003h,0ffh,000h,0beh,006h,05ch	; 6460  ........\......\
	defb 0b6h,0beh,00dh,0ffh,0bdh,0b9h,06bh,06bh,049h,0beh,00dh,0ffh,049h,049h,06bh,0b6h	; 6470  ......kkI...IIk.
	defb 06bh,06bh,049h,0beh,00dh,0ffh,049h,049h,06bh,0b1h,0beh,005h,0ffh,0b9h,0a3h,0ffh	; 6480  kkI...IIk.......
	defb 0ffh,0bdh,000h,0beh,00ch,05ch,0bdh,0b8h,06bh,000h,0ffh,0bfh,0b6h,030h,0beh,00ch	; 6490  .....\..k....0..
	defb 05ch,0eah,0cfh,000h,06bh,0b4h,06bh,000h,0ffh,0bfh,0b6h,030h,0beh,00ch,05ch,0eah	; 64a0  \...k.k....0..\.
	defb 0cfh,000h,06bh,0b1h,0beh,004h,05ch,0b0h,0bfh,0b6h,0b6h,0beh,003h,05ch,0bdh,0bdh	; 64b0  ..k...\......\..
	defb 0bdh,0b3h,022h,000h,0ffh,030h,05ch,06ch,0bah,06ch,0a3h,000h,02eh,0b2h,022h,000h	; 64c0  .."..0\l.l....".
	defb 0ffh,030h,05ch,06ch,0bah,06ch,0a3h,000h,02eh,0b6h,049h,049h,06ch,0bdh,0bdh,0bdh	; 64d0  .0\l.l....IIl...
	defb 0bdh,000h,049h,049h,000h,06ch,0bdh,000h,049h,045h,094h,0b1h,049h,049h,000h,06ch	; 64e0  ..II.l..IE..II.l
	defb 0bdh,000h,049h,045h,0b6h,022h,000h,0cfh,0bdh,0bdh,0bdh,0bdh,0afh,0bfh,0b6h,030h	; 64f0  ..IE.".........0
	defb 0bdh,0afh,0eah,0b4h,0bfh,0b6h,030h,0bdh,0afh,0eah,000h,094h,0b6h,06bh,000h,0a3h	; 6500  ......0......k..
	defb 0eah,0bah,0eah,0a3h,0bdh,0b6h,0ffh,0beh,008h,0a3h,0b0h,0ffh,0beh,008h,0a3h,0b1h	; 6510  ................
	defb 06ch,0b4h,0beh,003h,0a3h,0bdh,000h,06ch,0b4h,0beh,003h,0a3h,0bch,0a3h,0a3h,0b1h	; 6520  l......l........
	defb 06bh,049h,049h,0beh,00dh,0a3h,049h,049h,0bdh,0b5h,06bh,0beh,00ah,0ffh,000h,06bh	; 6530  kII...II..k....k
	defb 0beh,00ah,0ffh,0b9h,0ffh,000h,05ch,0b7h,0beh,004h,0e4h,0b8h,0ffh,000h,05ch,0bbh	; 6540  ......\.......\.
	defb 0beh,003h,0ffh,000h,0beh,003h,0e4h,0c6h,08fh,0beh,00eh,0ffh,0b6h,002h,002h,0beh	; 6550  ................
	defb 005h,0ffh,0beh,005h,002h,0beh,003h,0ffh,0beh,003h,002h,0beh,005h,0ffh,0beh,003h	; 6560  ................
	defb 002h,0beh,005h,0ffh,0beh,004h,002h,0beh,004h,0ffh,0beh,003h,002h,0beh,005h,0ffh	; 6570  ................
	defb 0beh,003h,002h,0beh,005h,0ffh,002h,002h,0beh,007h,0ffh,002h,002h,0beh,005h,0ffh	; 6580  ................
	defb 0beh,003h,002h,0beh,005h,0ffh,0beh,021h,002h,0beh,006h,05ch,0ffh,0ffh,05ch,05ch	; 6590  .......!...\..\\
	defb 0beh,003h,0ffh,000h,05ch,05ch,000h,0fdh,0afh,0fdh,0afh,0fdh,0b0h,0fdh,0b2h,0fdh	; 65a0  ....\\..........
	defb 0afh,0fdh,0afh,0fdh,000h,0fdh,0afh,0fdh,0afh,0fdh,0afh,0fdh,0b6h,0beh,003h,0fdh	; 65b0  ................
	defb 0afh,0fdh,0afh,0fdh,0afh,0fdh,0b1h,0fdh,0b1h,0fdh,0afh,0fdh,0afh,0fdh,000h,0fdh	; 65c0  ................
	defb 0afh,0fdh,0afh,0fdh,0b1h,0fdh,0b4h,0fdh,0bdh,0b6h,0a3h,0ffh,0afh,0a3h,0ffh,0ffh	; 65d0  ................
	defb 0bbh,0fdh,0b2h,0beh,003h,0fdh,0b2h,0beh,003h,0fdh,0b2h,0fdh,000h,0fdh,0bdh,000h	; 65e0  ................
	defb 0beh,003h,0fdh,000h,0beh,004h,0fdh,0afh,0fdh,0bdh,0bdh,0bdh,0b4h,05ch,0b0h,0beh	; 65f0  .............\..
	defb 003h,05ch,0bdh,0b3h,0fdh,0afh,0fdh,0b0h,0fdh,0fdh,0afh,0fdh,0b9h,0beh,003h,0fdh	; 6600  .\..............
	defb 0b2h,0beh,003h,0fdh,0b1h,0fdh,0afh,0fdh,0afh,0fdh,0afh,0fdh,0afh,0fdh,000h,0fdh	; 6610  ................
	defb 0afh,0fdh,0b2h,0fdh,0fdh,000h,0fdh,0fdh,0b0h,0fdh,0fdh,000h,0fdh,0fdh,0b0h,0beh	; 6620  ................
	defb 005h,0fdh,0bdh,0bdh,0b9h,0fdh,0afh,0fdh,0b1h,0fdh,0fdh,0afh,0fdh,0b7h,0beh,003h	; 6630  ................
	defb 0fdh,0afh,0fdh,0b1h,0fdh,0afh,0fdh,0b6h,0fdh,0afh,0fdh,0afh,0fdh,0afh,0beh,003h	; 6640  ................
	defb 0fdh,0b2h,0fdh,0fdh,000h,0fdh,0fdh,0b0h,0fdh,0fdh,000h,0fdh,0fdh,0b0h,0beh,005h	; 6650  ................
	defb 0fdh,0bdh,0bdh,0b8h,0fdh,0afh,0fdh,0b0h,0beh,003h,0fdh,0b4h,0fdh,0b0h,0fdh,000h	; 6660  ................
	defb 0beh,003h,0fdh,0bdh,0bah,0beh,003h,0fdh,0bdh,0bch,0fdh,0fdh,0bdh,0b1h,0fdh,0afh	; 6670  ................
	defb 0fdh,0afh,0fdh,0b0h,0fdh,0b0h,0fdh,000h,0fdh,0b0h,0beh,003h,0fdh,000h,0fdh,0afh	; 6680  ................
	defb 0fdh,0afh,0fdh,000h,0beh,003h,0fdh,0b0h,0fdh,000h,0fdh,0afh,0fdh,0afh,0fdh,000h	; 6690  ................
	defb 0fdh,0afh,0fdh,0afh,0fdh,0b6h,0fdh,0afh,0fdh,0afh,0fdh,000h,0fdh,0afh,0fdh,0afh	; 66a0  ................
	defb 0fdh,0b1h,0fdh,0b2h,0fdh,0fdh,000h,0fdh,0fdh,0bdh,0b4h,0a3h,0a3h,0afh,0beh,003h	; 66b0  ................
	defb 0a3h,0b2h,0beh,005h,0fdh,0b1h,0beh,005h,0fdh,000h,0beh,007h,0fdh,0afh,0beh,005h	; 66c0  ................
	defb 0fdh,0b2h,0beh,003h,0fdh,0b0h,0beh,005h,0fdh,0b0h,0beh,005h,0fdh,0b1h,0beh,003h	; 66d0  ................
	defb 0fdh,0b1h,0beh,005h,0fdh,0b0h,0beh,005h,0fdh,0b8h,0beh,005h,0fdh,0b9h,0fdh,0fdh	; 66e0  ................
	defb 0b7h,0ffh,0b0h,0ffh,000h,05ch,000h,000h,002h,002h,0beh,004h,0ffh,0beh,005h,002h	; 66f0  .....\..........
	defb 0beh,003h,0ffh,0beh,003h,002h,0beh,006h,0ffh,0beh,003h,002h,0beh,005h,0ffh,002h	; 6700  ................
	defb 002h,0beh,006h,0ffh,002h,002h,0beh,007h,0ffh,002h,0beh,007h,0ffh,002h,002h,0beh	; 6710  ................
	defb 005h,0ffh,002h,002h,0beh,003h,0ffh,002h,0beh,003h,0ffh,002h,002h,0beh,005h,0ffh	; 6720  ................
	defb 0beh,005h,002h,0beh,004h,0ffh,002h,0beh,003h,0ffh,002h,0beh,003h,0ffh,002h,0beh	; 6730  ................
	defb 003h,0ffh,0beh,005h,002h,0ffh,0ffh,0beh,003h,002h,0ffh,0ffh,002h,0beh,003h,0ffh	; 6740  ................
	defb 002h,002h,0ffh,0ffh,002h,002h,0beh,005h,0ffh,002h,000h,0beh,006h,0fdh,0b0h,0fdh	; 6750  ................
	defb 0b0h,0fdh,0b2h,0fdh,0afh,0fdh,000h,0fdh,0afh,0fdh,0afh,0fdh,0b1h,0fdh,0afh,0fdh	; 6760  ................
	defb 0b1h,0beh,004h,0fdh,0b1h,0beh,004h,0fdh,000h,0fdh,0afh,0fdh,0afh,0fdh,0b7h,0fdh	; 6770  ................
	defb 0b0h,0fdh,0b2h,0fdh,0bdh,0b3h,0fdh,000h,0fdh,0b3h,0fdh,0b1h,0fdh,0afh,0fdh,0afh	; 6780  ................
	defb 0beh,003h,0fdh,000h,0beh,005h,0fdh,000h,0fdh,0afh,0fdh,0afh,0fdh,0bdh,0bdh,0bah	; 6790  ................
	defb 0beh,003h,0fdh,0bdh,0b9h,0fdh,0afh,0fdh,0b9h,0fdh,0b5h,0fdh,0b9h,0fdh,000h,0fdh	; 67a0  ................
	defb 0fdh,0bbh,0fdh,0afh,0fdh,0b2h,0beh,003h,0fdh,0b9h,0beh,003h,0fdh,0b2h,0beh,003h	; 67b0  ................
	defb 0fdh,0b3h,0beh,003h,0fdh,0b1h,0fdh,0b9h,0beh,003h,0fdh,0b7h,0fdh,0bdh,0bdh,0bah	; 67c0  ................
	defb 0fdh,0b4h,0fdh,0afh,0fdh,0b2h,0beh,003h,0fdh,0b9h,0beh,003h,0fdh,0b2h,0beh,003h	; 67d0  ................
	defb 0fdh,0bah,0fdh,0bdh,0b6h,0fdh,0b9h,0fdh,000h,0fdh,0b3h,0fdh,0bah,0fdh,000h,0fdh	; 67e0  ................
	defb 0fdh,0b3h,0fdh,0bdh,0bdh,0bdh,0bdh,0bch,0fdh,0afh,0fdh,0b4h,0fdh,0b1h,0fdh,0b5h	; 67f0  ................
	defb 0fdh,0b7h,0fdh,0fdh,000h,0beh,005h,0fdh,0b9h,0fdh,0afh,0fdh,000h,0fdh,0afh,0fdh	; 6800  ................
	defb 0afh,0fdh,0b1h,0fdh,0afh,0fdh,0b1h,0beh,004h,0fdh,0b6h,0fdh,0afh,0fdh,0bah,0fdh	; 6810  ................
	defb 0b0h,0fdh,0afh,0fdh,0afh,0fdh,0afh,0fdh,0b9h,0beh,003h,0fdh,0bdh,0afh,0fdh,0afh	; 6820  ................
	defb 0fdh,0afh,0fdh,000h,0beh,006h,0fdh,0afh,0beh,003h,0fdh,000h,0beh,003h,0fdh,000h	; 6830  ................
	defb 0beh,006h,0fdh,0b0h,0beh,005h,0fdh,0afh,0beh,006h,0fdh,0afh,0beh,007h,0fdh,000h	; 6840  ................
	defb 0beh,003h,0fdh,0b3h,0beh,006h,0fdh,000h,0beh,003h,0fdh,000h,0beh,003h,0fdh,0afh	; 6850  ................
	defb 0beh,005h,0fdh,0b0h,0beh,005h,0fdh,0afh,0beh,003h,0fdh,000h,0beh,003h,0fdh,000h	; 6860  ................
	defb 0beh,007h,0fdh,000h,0fdh,0fdh,0b0h,0fdh,0fdh,000h,0beh,003h,0fdh,0afh,0fdh,0fdh	; 6870  ................
	defb 0afh,0beh,005h,0fdh,000h,002h,0beh,006h,0ffh,0beh,003h,002h,0beh,005h,0ffh,002h	; 6880  ................
	defb 002h,0beh,006h,0ffh,0beh,003h,002h,0beh,005h,0ffh,002h,002h,0beh,007h,0ffh,002h	; 6890  ................
	defb 0beh,003h,0ffh,002h,0beh,003h,0ffh,002h,0beh,003h,0ffh,002h,0beh,003h,0ffh,002h	; 68a0  ................
	defb 0ffh,0ffh,0beh,003h,002h,0ffh,0ffh,002h,0beh,003h,0ffh,002h,0beh,003h,0ffh,002h	; 68b0  ................
	defb 0beh,003h,0ffh,002h,0beh,003h,0ffh,002h,0beh,007h,0ffh,0beh,003h,002h,0ffh,0ffh	; 68c0  ................
	defb 0beh,015h,002h,0beh,004h,014h,002h,002h,0b9h,0fdh,0afh,0fdh,000h,0fdh,0afh,0fdh	; 68d0  ................
	defb 0afh,0fdh,0b1h,0fdh,0afh,0fdh,000h,0fdh,0afh,0fdh,0afh,0fdh,000h,0fdh,0fdh,0b0h	; 68e0  ................
	defb 0fdh,0fdh,0bdh,0b1h,0fdh,0bdh,0b1h,0beh,004h,0fdh,0b2h,0fdh,0afh,0fdh,0b2h,0fdh	; 68f0  ................
	defb 0fdh,0b9h,016h,0afh,0ebh,0ebh,016h,0bdh,0bdh,0b3h,0beh,003h,0fdh,0bdh,0bdh,000h	; 6900  ................
	defb 0fdh,0afh,0fdh,0afh,0fdh,0b9h,0fdh,0afh,0fdh,0bdh,0b5h,016h,0b0h,0beh,003h,0ebh	; 6910  ................
	defb 016h,0bdh,0b9h,0fdh,0afh,0fdh,000h,0fdh,0afh,0beh,003h,0fdh,0bdh,0bdh,0b0h,0fdh	; 6920  ................
	defb 0b0h,0fdh,0afh,0fdh,0afh,0fdh,0afh,0fdh,0b0h,0fdh,0afh,0fdh,0b0h,0fdh,0afh,0fdh	; 6930  ................
	defb 0b2h,0fdh,0fdh,0b1h,0feh,0feh,0afh,0feh,0feh,000h,0beh,005h,048h,000h,0ebh,0bah	; 6940  ............H...
	defb 0fdh,0afh,0fdh,0b1h,0fdh,0b4h,0fdh,0afh,0fdh,0afh,0beh,003h,0fdh,0afh,0fdh,0bdh	; 6950  ................
	defb 0b8h,0fdh,000h,0fdh,0b1h,0fdh,0b0h,0fdh,0b0h,0fdh,0b0h,0fdh,0b0h,0fdh,0afh,0fdh	; 6960  ................
	defb 0b2h,0fdh,0fdh,0b3h,0fdh,0fdh,0bdh,048h,048h,0bah,0beh,003h,0fdh,0b2h,0fdh,0b9h	; 6970  .......HH.......
	defb 0beh,003h,0fdh,0bdh,0b2h,0fdh,0afh,0fdh,0afh,0fdh,000h,0fdh,0afh,0fdh,0afh,0fdh	; 6980  ................
	defb 000h,0fdh,0afh,0fdh,0afh,0fdh,0b6h,0fdh,0afh,0fdh,0b3h,0fdh,0fdh,0b9h,0feh,0feh	; 6990  ................
	defb 0afh,0feh,0feh,0b5h,048h,0bdh,000h,0fdh,0afh,0fdh,0b9h,0fdh,0afh,0fdh,0afh,0fdh	; 69a0  ....H...........
	defb 0b6h,0fdh,0afh,0fdh,0afh,0fdh,0afh,0fdh,0b0h,0fdh,0bdh,0bah,0beh,004h,0fdh,0b8h	; 69b0  ................
	defb 0fdh,0fdh,0b8h,05eh,0b3h,05eh,0b6h,0beh,003h,0fdh,0b3h,0beh,006h,0fdh,000h,0beh	; 69c0  ...^.^..........
	defb 003h,0fdh,000h,0beh,003h,0fdh,0afh,0beh,005h,0fdh,0b1h,0beh,003h,0fdh,0b1h,0beh	; 69d0  ................
	defb 005h,0fdh,0b1h,0beh,003h,0fdh,0b1h,0fdh,0fdh,000h,0fdh,0fdh,0afh,0beh,003h,0fdh	; 69e0  ................
	defb 000h,0beh,003h,0fdh,0b0h,0beh,003h,0fdh,0b0h,0beh,007h,0fdh,0b0h,0fdh,0fdh,0bdh	; 69f0  ................
	defb 0b1h,05eh,0b1h,05eh,0b5h,000h,0beh,011h,002h,0beh,003h,0ffh,0beh,011h,002h,0beh	; 6a00  .^.^............
	defb 003h,0ffh,0beh,00ch,002h,0beh,003h,0ffh,0beh,00ah,002h,0beh,003h,0ffh,0beh,007h	; 6a10  ................
	defb 002h,0beh,003h,0ffh,0beh,007h,002h,0beh,003h,0ffh,002h,0beh,003h,0ffh,0beh,006h	; 6a20  ................
	defb 002h,0beh,004h,0ffh,0beh,01ah,002h,0bdh,0bdh,0bdh,0b0h,0fdh,0afh,0fdh,0bdh,0b1h	; 6a30  ................
	defb 0beh,003h,0fdh,0b4h,0beh,003h,0fdh,0b7h,0fdh,0bdh,0bah,0beh,008h,0deh,0afh,0beh	; 6a40  ................
	defb 005h,0fdh,0b2h,0beh,003h,0fdh,0b0h,0beh,005h,0fdh,0b0h,0beh,003h,0fdh,0b2h,0beh	; 6a50  ................
	defb 005h,0fdh,0b0h,0fdh,0b0h,0fdh,0b0h,0beh,006h,0fdh,0b1h,0beh,003h,0fdh,0b0h,0beh	; 6a60  ................
	defb 004h,0fdh,0b3h,0beh,004h,0fdh,0b2h,0beh,003h,0fdh,0b6h,0beh,006h,0fdh,0afh,0beh	; 6a70  ................
	defb 006h,0fdh,0b0h,0beh,005h,0fdh,000h,0beh,008h,040h,0afh,0beh,003h,0fdh,0afh,0fdh	; 6a80  .........@......
	defb 0b1h,0fdh,0afh,0fdh,000h,0fdh,0afh,0fdh,0afh,0fdh,000h,0fdh,0afh,0fdh,0b1h,0fdh	; 6a90  ................
	defb 0afh,0fdh,0afh,0fdh,0afh,0fdh,0b0h,0fdh,0afh,0fdh,0afh,0fdh,0b4h,0fdh,0afh,0fdh	; 6aa0  ................
	defb 0afh,0fdh,0b6h,0fdh,0b4h,0fdh,0afh,0fdh,0b8h,0fdh,000h,0fdh,000h,0fdh,0b1h,0fdh	; 6ab0  ................
	defb 0afh,0fdh,000h,0fdh,0afh,0fdh,0afh,0fdh,0beh,008h,0c0h,0afh,0beh,003h,0fdh,0bdh	; 6ac0  ................
	defb 0beh,003h,0fdh,0b9h,0fdh,0b9h,0fdh,0afh,0fdh,0bdh,0b1h,0fdh,0fdh,0b8h,0fdh,0bdh	; 6ad0  ................
	defb 0bdh,000h,0beh,008h,040h,000h,0fdh,0afh,0fdh,0bdh,0beh,003h,0fdh,0b9h,0beh,004h	; 6ae0  ....@...........
	defb 0fdh,0b7h,0beh,003h,0fdh,0bdh,0bdh,000h,0fdh,0bdh,0bdh,000h,0beh,008h,01eh,000h	; 6af0  ................
	defb 0fdh,0afh,0fdh,0b4h,0fdh,0afh,0fdh,000h,0fdh,0afh,0fdh,0afh,0fdh,000h,0fdh,0afh	; 6b00  ................
	defb 0fdh,0b1h,0fdh,0afh,0beh,003h,0fdh,0b7h,0beh,004h,0fdh,0afh,0fdh,0b7h,0fdh,0b0h	; 6b10  ................
	defb 0fdh,0afh,0fdh,000h,0fdh,0fdh,0afh,0fdh,0b1h,0fdh,0afh,0fdh,0afh,0fdh,0b0h,0fdh	; 6b20  ................
	defb 0bdh,0afh,0fdh,0afh,0fdh,0afh,0fdh,0b7h,0beh,006h,0fdh,000h,0beh,006h,0fdh,0b0h	; 6b30  ................
	defb 0beh,005h,0fdh,0b0h,0beh,006h,0fdh,0afh,0beh,005h,0fdh,0b1h,0beh,003h,0fdh,0b0h	; 6b40  ................
	defb 0beh,006h,0fdh,0afh,0beh,003h,0fdh,000h,0beh,003h,0fdh,0afh,0beh,005h,0fdh,0b0h	; 6b50  ................
	defb 0beh,005h,0fdh,0afh,0beh,003h,0fdh,000h,0beh,003h,0fdh,0afh,0beh,005h,0fdh,0afh	; 6b60  ................
	defb 0fdh,0fdh,000h,0fdh,000h,0fdh,0fdh,000h,0beh,003h,0fdh,000h,0beh,003h,0fdh,0afh	; 6b70  ................
	defb 0beh,005h,0fdh,000h,0beh,022h,002h,0beh,003h,0ffh,0beh,035h,002h,01ch,05ch,09ch	; 6b80  .....".....5..\.
	defb 0dch,0beh,014h,002h,01ch,05ch,09ch,0dch,0beh,004h,002h,01ch,05ch,09ch,0dch,002h	; 6b90  .....\......\...
	defb 002h,0bdh,0bdh,0bdh,0bdh,0bdh,0bdh,0bdh,0bdh,000h,0beh,006h,0fdh,0b0h,0beh,006h	; 6ba0  ................
	defb 0fdh,000h,0beh,003h,0fdh,000h,0fdh,0fdh,0b0h,0beh,005h,0fdh,0afh,0fdh,0b0h,0fdh	; 6bb0  ................
	defb 0b0h,0beh,003h,0fdh,000h,0beh,003h,0fdh,000h,0beh,003h,0fdh,000h,0beh,003h,0fdh	; 6bc0  ................
	defb 000h,0fdh,0fdh,0b0h,0fdh,0fdh,000h,0beh,003h,0fdh,000h,0beh,003h,0fdh,000h,0beh	; 6bd0  ................
	defb 003h,0fdh,000h,0beh,003h,0fdh,000h,0beh,007h,0fdh,0b8h,0beh,00ah,0deh,0b6h,0beh	; 6be0  ................
	defb 004h,0deh,080h,0b6h,0fdh,0afh,0fdh,000h,0fdh,0afh,0fdh,0b4h,0fdh,0afh,0fdh,000h	; 6bf0  ................
	defb 0fdh,0b0h,0fdh,0fdh,0afh,0fdh,0b0h,0fdh,0bdh,0b3h,0fdh,0b1h,0fdh,0afh,0fdh,0afh	; 6c00  ................
	defb 0fdh,0b6h,0beh,003h,0fdh,0b0h,0fdh,0b7h,01eh,0beh,00ah,040h,0deh,0b4h,0beh,005h	; 6c10  ...........@....
	defb 040h,000h,0c0h,0bdh,0b5h,0fdh,0b1h,0fdh,0b0h,0fdh,0fdh,0b4h,0fdh,0fdh,0bdh,0b7h	; 6c20  @...............
	defb 0fdh,0b0h,0fdh,0afh,0fdh,0afh,0fdh,0b3h,0fdh,0afh,0fdh,0b9h,0c0h,000h,0beh,007h	; 6c30  ................
	defb 0c0h,0b5h,0beh,008h,0c0h,0b5h,0fdh,0afh,0fdh,000h,0fdh,0afh,0fdh,0b5h,0beh,003h	; 6c40  ................
	defb 0fdh,0afh,0fdh,0fdh,0b0h,0fdh,0bdh,000h,0fdh,0afh,0fdh,0afh,0fdh,0b0h,0fdh,000h	; 6c50  ................
	defb 0fdh,0b1h,0fdh,0b0h,0fdh,0b0h,0beh,003h,0fdh,0b2h,0fdh,0afh,0fdh,0bch,0c0h,0beh	; 6c60  ................
	defb 005h,040h,0b4h,01eh,0beh,009h,040h,080h,0deh,0b3h,0beh,003h,0fdh,0b0h,0beh,003h	; 6c70  .@....@.........
	defb 0fdh,0b9h,0beh,003h,0fdh,0b0h,0fdh,0afh,0fdh,0afh,0fdh,000h,0fdh,000h,0fdh,0afh	; 6c80  ................
	defb 0fdh,0b2h,0fdh,0b0h,0fdh,0afh,0fdh,0afh,0fdh,0afh,0fdh,000h,0fdh,0afh,0fdh,0afh	; 6c90  ................
	defb 0fdh,000h,0beh,004h,0fdh,0afh,0fdh,000h,0fdh,0b0h,0beh,003h,0fdh,0bah,040h,0beh	; 6ca0  ..............@.
	defb 004h,01eh,0b6h,0beh,00ah,01eh,0b1h,0beh,003h,0fdh,0b6h,0beh,003h,0fdh,000h,0beh	; 6cb0  ................
	defb 003h,0fdh,0b2h,0beh,006h,0fdh,0b1h,0beh,004h,0fdh,0b0h,0beh,006h,0fdh,0b0h,0beh	; 6cc0  ................
	defb 003h,0fdh,0b1h,0fdh,0fdh,000h,0fdh,0fdh,0afh,0beh,003h,0fdh,000h,0beh,003h,0fdh	; 6cd0  ................
	defb 000h,0beh,006h,0fdh,0afh,0beh,007h,0fdh,0bdh,0bdh,0b4h,000h,0beh,00fh,0ffh,0beh	; 6ce0  ................
	defb 005h,094h,0beh,007h,0ffh,0beh,009h,094h,0ffh,000h,0beh,008h,05ch,0ffh,000h,0ffh	; 6cf0  ............\...
	defb 000h,0beh,008h,05ch,0ffh,000h,0ffh,000h,0beh,004h,05ch,0ffh,000h,0beh,004h,094h	; 6d00  ...\......\.....
	defb 0beh,003h,0ffh,0beh,009h,094h,0ffh,000h,05ch,05ch,0beh,004h,094h,0ffh,000h,0beh	; 6d10  ........\\......
	defb 004h,05ch,0ffh,000h,0ffh,000h,0beh,004h,05ch,0ffh,000h,0ffh,000h,05ch,05ch,0beh	; 6d20  .\......\....\\.
	defb 004h,094h,0ffh,000h,0beh,004h,05ch,0ffh,000h,0ffh,000h,05ch,05ch,0beh,00eh,0ffh	; 6d30  ......\....\\...
	defb 000h,094h,0b2h,0beh,005h,0ffh,000h,094h,0bdh,0bdh,0b9h,0ffh,0ffh,000h,094h,0afh	; 6d40  ................
	defb 0beh,003h,06bh,0bdh,0bdh,0bch,0beh,00eh,05ch,0b5h,0beh,004h,05ch,0bdh,0bdh,0bbh	; 6d50  ..k.....\...\...
	defb 05ch,05ch,0b0h,06bh,000h,0ffh,000h,06bh,0b8h,0bfh,0b6h,0b0h,0eah,0b4h,0eah,0bdh	; 6d60  \\.k...k........
	defb 0bdh,0bdh,0bdh,0bdh,0bdh,0afh,022h,000h,0ffh,030h,0a3h,000h,022h,0b6h,049h,049h	; 6d70  ......"..0..".II
	defb 06ch,0afh,049h,049h,0b3h,049h,049h,0bdh,0bdh,0bdh,0bdh,0bdh,0bdh,000h,049h,049h	; 6d80  l.II.II.......II
	defb 000h,06ch,000h,049h,049h,0b6h,022h,000h,0cfh,000h,0a3h,000h,0bfh,0b6h,094h,0b1h	; 6d90  .l.II.".........
	defb 0a3h,000h,0bfh,0b6h,094h,0bdh,0bdh,0bdh,0bdh,0bdh,0bdh,000h,0bfh,0b6h,030h,0afh	; 6da0  ..............0.
	defb 0eah,000h,094h,0b6h,06bh,000h,0a3h,000h,0ffh,0b4h,0ffh,0bdh,0b3h,0beh,00eh,0a3h	; 6db0  ....k...........
	defb 0bdh,0bdh,0bdh,0b7h,0a3h,0a3h,0b1h,06ch,0bch,06bh,049h,0ffh,000h,094h,0b2h,0ffh	; 6dc0  .......l.kI.....
	defb 000h,094h,0afh,0ffh,0a3h,0a3h,0b2h,0ffh,0beh,004h,0a3h,0b3h,0beh,00fh,0ffh,000h	; 6dd0  ................
	defb 0beh,004h,0e4h,0b5h,0beh,008h,0e4h,0bdh,0bdh,0beh,004h,0e4h,0beh,003h,0ffh,0bah	; 6de0  ................
	defb 0beh,007h,0e4h,0c6h,070h,070h,0e4h,0e4h,0b1h,070h,070h,0e4h,0e4h,08fh,0beh,003h	; 6df0  ....pp...pp.....
	defb 0ffh,0beh,004h,0e4h,08fh,0beh,006h,0ffh,0b1h,000h,0beh,003h,0ffh,094h,0ffh,000h	; 6e00  ................
	defb 0beh,008h,05ch,0ffh,0ffh,05ch,05ch,0beh,00eh,0ffh,0beh,027h,094h,0b0h,06eh,0beh	; 6e10  ..\..\\....'..n.
	defb 00ah,094h,0beh,006h,0ffh,0beh,00ah,094h,06eh,0b0h,0beh,014h,094h,0beh,005h,0ffh	; 6e20  ........n.......
	defb 000h,094h,0b7h,0a3h,0ffh,0afh,0a3h,0beh,00dh,0ffh,0bdh,0bdh,0b4h,094h,0afh,06eh	; 6e30  ...............n
	defb 0b5h,06bh,06bh,0b3h,06bh,06bh,0b5h,06eh,0afh,094h,0bdh,0b4h,05ch,05ch,0bah,05ch	; 6e40  .kk.kk.n....\\.\
	defb 0b0h,0beh,00dh,05ch,0b0h,094h,0fah,0bdh,0b3h,0fah,094h,0b8h,094h,000h,046h,023h	; 6e50  ...\..........F#
	defb 0b2h,06bh,06bh,0b7h,06bh,06bh,0b2h,023h,046h,000h,094h,0bdh,0bdh,0bdh,0b7h,094h	; 6e60  .kk.kk.#F.......
	defb 06eh,06eh,0fah,0bdh,0b1h,0fah,06eh,06eh,094h,0b8h,094h,0d2h,0f1h,023h,0b0h,06bh	; 6e70  nn....nn.....#.k
	defb 0bbh,06bh,0b0h,023h,0f1h,0d2h,094h,0bdh,0afh,06bh,0bdh,0bdh,0b5h,094h,06eh,000h	; 6e80  .k.#.....k....n.
	defb 06eh,0fah,0bdh,0afh,0fah,06eh,000h,06eh,094h,0bah,0d2h,0f1h,023h,000h,06bh,0bdh	; 6e90  n....n.n....#.k.
	defb 06bh,000h,023h,0f1h,0d2h,0bdh,0bdh,0bdh,0bbh,094h,0afh,06eh,0fah,0bdh,0fah,06eh	; 6ea0  k.#........n...n
	defb 0afh,094h,0bch,0d2h,0f1h,023h,0bdh,048h,000h,023h,0f1h,0d2h,0bdh,0afh,06bh,000h	; 6eb0  .....#.H.#....k.
	defb 06bh,0bch,0beh,010h,0a3h,0b3h,0a3h,0a3h,0b1h,094h,0afh,06eh,0fah,0bbh,0fah,06eh	; 6ec0  k..........n...n
	defb 0afh,094h,0bdh,000h,0d2h,048h,0b5h,0beh,003h,0ebh,0b2h,048h,000h,048h,0d2h,0bdh	; 6ed0  .....H.....H.H..
	defb 0b1h,06bh,0afh,06bh,0afh,06bh,0b7h,0beh,010h,0ffh,0b4h,0ffh,0beh,005h,0e4h,070h	; 6ee0  .k.k.k.........p
	defb 0afh,06eh,0fah,0beh,00ch,0e4h,0fah,06eh,0afh,070h,0beh,013h,0e4h,0b2h,0ebh,0ebh	; 6ef0  .n.....n.p......
	defb 000h,0ebh,0b0h,0ebh,000h,0ebh,0ebh,0afh,048h,048h,0beh,014h,0e4h,0b2h,0beh,003h	; 6f00  ........HH......
	defb 0e4h,048h,000h,014h,014h,0ffh,014h,014h,0ffh,014h,014h,0ffh,014h,014h,0ffh,014h	; 6f10  .H..............
	defb 014h,0beh,003h,0ffh,0bfh,0b7h,0bfh,0b7h,0beh,00dh,094h,0beh,008h,002h,0beh,02eh	; 6f20  ................
	defb 063h,0ffh,0beh,009h,063h,002h,002h,04ah,0beh,005h,002h,080h,0beh,004h,0a0h,0beh	; 6f30  c...c..J........
	defb 00dh,060h,0beh,003h,0beh,0beh,003h,09ah,0bch,048h,048h,0bdh,0afh,0e2h,0e2h,0afh	; 6f40  .`.......HH.....
	defb 0e2h,0bdh,0bah,09ch,0b7h,0bfh,0bdh,09ch,09ch,0bah,061h,0b4h,082h,020h,0b0h,0c0h	; 6f50  ..........a.. ..
	defb 0c0h,0bah,024h,0afh,0f9h,0bch,048h,0bdh,0b1h,0e2h,000h,0e2h,0b8h,0beh,003h,060h	; 6f60  ..$...H........`
	defb 0beh,004h,061h,025h,025h,0b6h,09ch,000h,09ch,0b0h,09ch,0b2h,064h,021h,0b0h,09ch	; 6f70  ..a%%.......d!..
	defb 000h,09ch,0bah,048h,0b6h,0c0h,0c0h,0b5h,0fah,024h,024h,0afh,0f9h,0b0h,0ebh,0b2h	; 6f80  ...H.....$$.....
	defb 0ebh,0b3h,048h,0b3h,06bh,0bdh,0e2h,0b5h,060h,060h,0afh,0beh,003h,001h,000h,001h	; 6f90  ..H.k...``......
	defb 044h,044h,061h,025h,0b4h,09ch,000h,09ch,0b7h,064h,045h,0afh,09ch,000h,09ch,0b1h	; 6fa0  DDa%.....dE.....
	defb 09ch,0b1h,061h,048h,048h,0b2h,082h,020h,0b3h,0beh,003h,0c0h,0b6h,0f9h,0bdh,000h	; 6fb0  ..aHH.. ........
	defb 048h,0bdh,000h,0e2h,000h,0beh,003h,0e2h,000h,0e2h,0b4h,060h,0beh,006h,001h,000h	; 6fc0  H..........`....
	defb 001h,001h,000h,001h,001h,044h,061h,025h,0b1h,061h,000h,09ch,0b0h,09ch,000h,09ch	; 6fd0  .....Da%.a......
	defb 0b1h,0d9h,044h,0d9h,0b5h,09ch,000h,09ch,0b1h,061h,029h,0bdh,0beh,005h,0c0h,0beh	; 6fe0  ..D......a).....
	defb 004h,0f9h,0b2h,0ebh,0b2h,0ebh,0b3h,048h,0b4h,06bh,000h,06bh,0b5h,0e2h,0b0h,0e2h	; 6ff0  .......H.k.k....
	defb 0e2h,0b2h,060h,060h,0afh,0beh,004h,001h,000h,0beh,006h,001h,0afh,044h,025h,0afh	; 7000  ..``.........D%.
	defb 061h,0b3h,09ch,000h,09ch,0b0h,09dh,0bfh,0b9h,001h,0bfh,0b9h,09ch,0afh,09ch,0b1h	; 7010  a...............
	defb 09ch,000h,09ch,0b3h,061h,048h,061h,0b0h,082h,020h,020h,0b4h,0beh,005h,020h,0bdh	; 7020  ....aHa..  ... .
	defb 0b2h,0ebh,0a3h,0afh,023h,0afh,06bh,0afh,06bh,0b5h,0e2h,000h,0e2h,000h,0beh,003h	; 7030  ....#.k.k.......
	defb 0e2h,0b1h,061h,000h,001h,000h,001h,000h,001h,000h,0beh,007h,001h,0b1h,044h,061h	; 7040  ..a...........Da
	defb 061h,000h,044h,000h,0beh,003h,09dh,0b2h,09dh,0bfh,0b9h,024h,024h,001h,025h,025h	; 7050  a.D........$$.%%
	defb 09ch,09ch,0b2h,09dh,001h,09dh,0b4h,061h,0b2h,082h,090h,0beh,007h,020h,0beh,004h	; 7060  .......a..... ..
	defb 090h,0e3h,0b6h,048h,0b5h,048h,0b3h,0beh,003h,0e4h,0b2h,0beh,006h,0e4h,0afh,0e2h	; 7070  ...H.H..........
	defb 0e2h,000h,0e2h,000h,0e2h,0b0h,061h,0b2h,001h,001h,000h,001h,000h,001h,000h,001h	; 7080  ......a.........
	defb 000h,001h,0b5h,025h,09dh,000h,020h,000h,09dh,000h,09ch,09dh,09dh,024h,000h,024h	; 7090  ...%.. ......$.$
	defb 0afh,001h,0beh,003h,025h,09ch,09ch,0afh,09dh,000h,020h,020h,09dh,0b5h,061h,061h	; 70a0  ....%.....  ..aa
	defb 0b0h,00ch,0beh,007h,090h,0beh,004h,00ch,0b4h,000h,0beh,006h,094h,0beh,006h,0ffh	; 70b0  ................
	defb 0beh,003h,094h,0bfh,0b7h,0beh,003h,0ffh,0beh,003h,0b7h,0ffh,0bfh,0b7h,0bfh,0b7h	; 70c0  ................
	defb 0ffh,0ffh,0beh,005h,0b7h,0beh,004h,002h,0e0h,002h,002h,0e0h,063h,063h,046h,0beh	; 70d0  ............ccF.
	defb 004h,002h,003h,002h,002h,003h,002h,002h,003h,002h,002h,003h,0beh,00ah,002h,063h	; 70e0  ...............c
	defb 0feh,0feh,063h,0deh,0feh,0beh,011h,0bah,0feh,0deh,063h,0feh,0feh,0beh,00bh,063h	; 70f0  ..c.......c....c
	defb 002h,0d8h,09ch,0beh,007h,01ch,09ch,09ch,0fch,0fch,0d6h,0beh,007h,063h,0b7h,06bh	; 7100  .............c.k
	defb 000h,06bh,0b0h,0beh,003h,048h,000h,048h,0afh,048h,000h,048h,048h,0b4h,0e2h,0b0h	; 7110  .k...H.H.H.HH...
	defb 0e2h,0b0h,044h,0b1h,001h,0afh,001h,0afh,001h,0afh,001h,0b2h,074h,0b1h,061h,0b0h	; 7120  ..D.........t.a.
	defb 0bfh,0bdh,020h,000h,0beh,00fh,064h,000h,020h,0bfh,0bdh,0bah,0bfh,0b5h,0dah,000h	; 7130  .. ...d. .......
	defb 044h,0beh,006h,0c4h,0e0h,060h,060h,0bdh,0b0h,0beh,003h,06bh,0b0h,0fbh,0b1h,048h	; 7140  D....``....k...H
	defb 000h,048h,048h,0b6h,0e2h,0b0h,0e2h,000h,0e2h,0bdh,0b0h,04ch,0afh,0ech,0bfh,0bch	; 7150  .HH........L....
	defb 0b5h,0bfh,0bdh,0afh,0beh,003h,0a0h,000h,0beh,009h,0a0h,0afh,0bfh,0bdh,0bah,0bfh	; 7160  ................
	defb 0b5h,00eh,0b2h,0beh,004h,024h,0b2h,02ah,0bfh,0b5h,0b9h,06bh,0b1h,06bh,06bh,0afh	; 7170  .....$.*...k.kk.
	defb 03ch,0fbh,0bbh,0fbh,0afh,0e2h,0e2h,000h,0e2h,0e2h,0afh,025h,0bbh,04ch,0b1h,098h	; 7180  <..........%.L..
	defb 0b8h,0d9h,0afh,0a0h,000h,0a0h,000h,0a0h,0b5h,0d9h,0bbh,00eh,0b0h,0beh,003h,024h	; 7190  ...............$
	defb 0bdh,0b6h,06bh,06bh,0afh,06bh,0afh,0e4h,097h,0f1h,0fbh,0b7h,0fbh,0f1h,097h,0e2h	; 71a0  ..kk.k..........
	defb 000h,0e2h,0b0h,0e2h,0e2h,0bdh,0afh,074h,04ch,0afh,0f4h,0d0h,0bfh,0bch,0b0h,020h	; 71b0  .......tL......
	defb 000h,0bfh,0b5h,0b2h,0a0h,0b2h,0a0h,0afh,0a0h,0b3h,0bfh,0b5h,000h,020h,0b5h,0bfh	; 71c0  ............. ..
	defb 0b5h,0bdh,000h,02ah,0bfh,0b5h,0b9h,06bh,0afh,0efh,0efh,000h,06bh,06bh,04fh,09dh	; 71d0  ...*...k....kkO.
	defb 036h,03ch,0fbh,0fbh,0b3h,0fbh,0fbh,03ch,036h,09dh,000h,0beh,003h,0e2h,000h,0e2h	; 71e0  6<.....<6.......
	defb 000h,0e2h,000h,044h,0bah,06ch,04ch,06ch,074h,074h,098h,008h,0d0h,0d0h,02ch,0b0h	; 71f0  ...D.lLltt....,.
	defb 0bfh,0bdh,000h,028h,0b1h,0beh,005h,0a0h,000h,0a0h,000h,0a0h,0a0h,000h,081h,081h	; 7200  ...(............
	defb 0b1h,028h,000h,0bfh,0bdh,0b5h,00eh,0b0h,024h,0bbh,02ah,0bah,06bh,0beh,004h,0efh	; 7210  .(......$.*.k...
	defb 0afh,024h,0bfh,0b9h,08fh,000h,03ch,03ch,0beh,006h,0fbh,03ch,03ch,000h,08fh,0bfh	; 7220  .$....<<...<<...
	defb 0b9h,000h,0e2h,0e2h,000h,0beh,003h,0e2h,0bch,06ch,06ch,098h,0f4h,06ch,0c8h,024h	; 7230  .........ll..l.$
	defb 02ch,0afh,02ch,0b1h,020h,000h,09dh,0bdh,0b0h,09dh,000h,020h,0b5h,0bfh,0b5h,0bdh	; 7240  ,.,. ...... ....
	defb 0b6h,0beh,008h,0e4h,0afh,0efh,0efh,000h,0efh,0efh,0b0h,0beh,003h,08fh,0beh,006h	; 7250  ................
	defb 0b3h,0beh,003h,08fh,0afh,0e2h,0afh,0e2h,0bdh,001h,098h,0f4h,0bfh,0bch,024h,024h	; 7260  ..............$$
	defb 0d0h,0b0h,02ah,02ah,0b0h,044h,000h,0bfh,0bdh,020h,000h,09dh,0bfh,0b5h,0bfh,0bdh	; 7270  ..**.D... ......
	defb 0b7h,021h,0afh,0bfh,0bdh,0bfh,0b5h,09dh,000h,020h,0bfh,0bdh,0b5h,00eh,0b0h,024h	; 7280  .!....... .....$
	defb 0bdh,0bfh,0b5h,0b0h,000h,0bfh,0b7h,0beh,003h,094h,0beh,006h,0ffh,0beh,006h,094h	; 7290  ................
	defb 0beh,003h,0ffh,010h,010h,0ffh,0beh,003h,010h,0beh,007h,0ffh,0beh,008h,002h,063h	; 72a0  ...............c
	defb 0beh,00ah,002h,003h,06eh,09ah,0bfh,0beh,094h,094h,0beh,005h,0beh,028h,028h,094h	; 72b0  ....n........((.
	defb 002h,002h,0beh,004h,063h,0dah,0deh,0feh,0bfh,0bah,0beh,00ah,0deh,0ffh,0ffh,0deh	; 72c0  ....c...........
	defb 0bfh,0bah,0feh,0deh,0dah,0beh,009h,063h,0d6h,0beh,004h,0d8h,0beh,012h,0fch,0beh	; 72d0  .......c........
	defb 004h,063h,0b0h,06bh,000h,06bh,0b7h,06bh,0afh,0efh,000h,0efh,0efh,0b0h,0beh,006h	; 72e0  .c.k.k.k........
	defb 0efh,000h,0e2h,0afh,0e2h,0e2h,0b9h,001h,000h,0f4h,000h,02ah,0bfh,0bch,0bfh,0bch	; 72f0  ...........*....
	defb 096h,02ah,0afh,0c8h,0afh,0bfh,0bch,000h,044h,0afh,09ch,000h,0bfh,0b9h,0bfh,0bdh	; 7300  .*......D.......
	defb 000h,044h,064h,0b6h,021h,021h,064h,044h,000h,0bfh,0bdh,0bfh,0b9h,0b6h,00eh,0bdh	; 7310  .Dd.!!dD........
	defb 0b7h,0fbh,0b0h,0beh,003h,06bh,0b7h,06bh,0afh,0beh,003h,0efh,0afh,0efh,000h,0efh	; 7320  .....k.k........
	defb 000h,0efh,000h,0efh,0afh,0e2h,000h,0e2h,0b9h,001h,000h,099h,000h,00eh,0bfh,0bch	; 7330  ................
	defb 0b4h,096h,096h,0bfh,0bch,000h,025h,000h,09ch,000h,09ch,000h,09dh,000h,020h,0b6h	; 7340  ......%....... .
	defb 021h,021h,0afh,020h,000h,09dh,0b6h,0bfh,0b5h,0b1h,024h,0bdh,0afh,0bfh,0b5h,0b0h	; 7350  !!. ......$.....
	defb 03ch,0afh,06bh,06bh,0b1h,06bh,0b4h,094h,0ffh,0b0h,0beh,003h,0efh,000h,0beh,004h	; 7360  <.kk.k..........
	defb 0efh,000h,0efh,000h,0e2h,0b4h,044h,0b2h,0beh,004h,001h,000h,024h,02ah,058h,058h	; 7370  ......D.....$*XX
	defb 096h,096h,02ah,0afh,0c8h,0c8h,000h,02ah,0b0h,09ch,000h,09ch,000h,020h,020h,000h	; 7380  ..*....*.....  .
	defb 0d9h,0b4h,021h,0b0h,0d9h,000h,020h,020h,0bdh,0bdh,0b2h,0e4h,0afh,06bh,0afh,06bh	; 7390  ..!...  .....k.k
	defb 06bh,0b5h,04fh,000h,094h,06bh,06bh,0b1h,0efh,000h,0efh,000h,0beh,003h,0efh,0e2h	; 73a0  k.O..kk.........
	defb 0e2h,000h,0beh,003h,0e2h,000h,0e2h,0b4h,001h,001h,0afh,0f4h,0afh,0ceh,0ceh,0bah	; 73b0  ................
	defb 09ch,0afh,0beh,003h,0bdh,000h,0bfh,0bdh,0afh,021h,0afh,021h,0afh,021h,0bfh,0bdh	; 73c0  .........!.!.!..
	defb 000h,0beh,003h,0bdh,0b6h,00eh,0bdh,0b4h,02ah,0b0h,04fh,06bh,06bh,000h,0efh,0b0h	; 73d0  ........*.Okk...
	defb 06bh,0b4h,048h,094h,0b0h,0beh,003h,06bh,0b5h,0beh,003h,0e2h,0b0h,0e2h,0afh,025h	; 73e0  k.H....k.......%
	defb 0b6h,06ch,0b6h,0c8h,0c8h,0b0h,025h,0b7h,0bfh,0bdh,000h,0beh,003h,021h,0afh,021h	; 73f0  .l....%......!.!
	defb 0bfh,0bdh,0b2h,09ch,0bdh,0bdh,0b1h,024h,0afh,0efh,000h,0efh,000h,06bh,0b5h,007h	; 7400  .......$.....k..
	defb 0b4h,0beh,008h,06bh,000h,0beh,003h,0e2h,000h,0e2h,000h,0e2h,0b9h,0d0h,0b3h,060h	; 7410  ...k...........`
	defb 045h,05ah,0b1h,044h,0b5h,09ch,0afh,0bfh,0bdh,000h,0beh,004h,021h,0bfh,0bdh,0b2h	; 7420  EZ.D........!...
	defb 09ch,000h,09ch,0b3h,0bfh,0b5h,0b1h,024h,0bdh,0b1h,0bfh,0b5h,0b0h,0efh,0efh,0b2h	; 7430  .......$........
	defb 0beh,018h,0e4h,000h,0e2h,000h,0e2h,000h,0e2h,0e2h,0bdh,0b0h,092h,0f2h,0d7h,0b0h	; 7440  ................
	defb 024h,0b6h,09ch,000h,09ch,0afh,0bfh,0bdh,0beh,003h,064h,0bfh,0bdh,0b3h,09ch,000h	; 7450  $.........d.....
	defb 09ch,0bdh,0bdh,0afh,000h,0beh,008h,0ffh,010h,0ffh,010h,0ffh,010h,010h,0ffh,0ffh	; 7460  ................
	defb 0beh,010h,094h,002h,0e0h,002h,002h,0e0h,0beh,003h,002h,063h,063h,0beh,00bh,002h	; 7470  ...........cc...
	defb 0beh,006h,0beh,02ch,02ch,0beh,003h,0beh,0beh,003h,002h,046h,0beh,007h,063h,0ffh	; 7480  ...,,......F..c.
	defb 063h,063h,0bfh,0beh,0bfh,0beh,06eh,06eh,09ah,09ah,0bfh,0beh,0bfh,0beh,0beh,00dh	; 7490  cc....nn........
	defb 063h,0beh,005h,0d8h,0beh,016h,0fch,063h,063h,0efh,000h,0efh,000h,0beh,003h,0efh	; 74a0  c......cc.......
	defb 000h,0efh,0efh,000h,0beh,003h,0efh,000h,06bh,0bdh,0afh,0e2h,0b0h,0e2h,0b5h,001h	; 74b0  ........k.......
	defb 0b2h,024h,0b2h,050h,050h,0afh,024h,0b8h,09ch,0b1h,0d0h,0d0h,024h,024h,0bdh,0bdh	; 74c0  .$.PP.$.....$$..
	defb 0bah,0efh,0b0h,0beh,004h,0efh,0afh,0efh,0afh,06bh,0afh,06bh,06bh,0b7h,0beh,003h	; 74d0  .........k.kk...
	defb 098h,000h,0e2h,000h,0e2h,0b0h,0e2h,0bbh,024h,024h,0b0h,0c2h,0c2h,000h,024h,098h	; 74e0  ........$$....$.
	defb 0b0h,044h,0b6h,0ddh,0bdh,0b1h,0bfh,0b5h,0bdh,0b8h,0bfh,0b5h,000h,0efh,000h,0efh	; 74f0  .D..............
	defb 0afh,0efh,0b0h,0efh,0efh,0afh,0ffh,094h,000h,06bh,000h,024h,06bh,06bh,0b3h,098h	; 7500  .........k.$kk..
	defb 098h,0b2h,0e2h,0e2h,000h,0e2h,0e2h,0afh,025h,0afh,001h,0b8h,024h,024h,0b0h,024h	; 7510  ........%...$$.$
	defb 098h,0b2h,025h,0bdh,0bdh,0afh,024h,0bdh,0b6h,0efh,0afh,0efh,0efh,000h,0efh,0efh	; 7520  ..%...$.........
	defb 0afh,06bh,06bh,094h,000h,094h,0afh,0beh,003h,024h,06bh,06bh,007h,094h,098h,098h	; 7530  .kk......$kk....
	defb 0b0h,0bfh,0b4h,0afh,0e2h,0e2h,0b0h,0e2h,0bdh,0b0h,024h,0bfh,0bch,0bfh,0bch,098h	; 7540  ..........$.....
	defb 0bbh,0ddh,0bdh,0b2h,00eh,0bdh,0bdh,0b2h,0beh,003h,06bh,0b0h,094h,0afh,0beh,006h	; 7550  ..........k.....
	defb 024h,06ch,00ch,0b1h,0bfh,0b4h,0bfh,0b4h,00ch,000h,0e2h,000h,0beh,003h,0e2h,000h	; 7560  $l..............
	defb 0e2h,000h,044h,0bbh,0beh,003h,024h,0bdh,0b6h,024h,024h,0b8h,0bfh,0b5h,0bdh,0b8h	; 7570  ..D...$..$$.....
	defb 02ah,0bfh,0b5h,000h,0beh,008h,06bh,0b4h,094h,048h,0beh,006h,024h,048h,0b2h,0bfh	; 7580  *.....k..H..$H..
	defb 0b8h,00ch,094h,0afh,0e2h,0e2h,000h,0e2h,0afh,025h,0afh,001h,001h,000h,001h,001h	; 7590  .........%......
	defb 0b1h,098h,000h,024h,024h,0b0h,0fch,0fch,0beh,004h,0a2h,0b0h,044h,0b3h,0ddh,0b1h	; 75a0  ...$$.......D...
	defb 0beh,004h,024h,000h,0f9h,0bdh,0bdh,0b2h,02ah,09fh,0bfh,0b5h,0afh,0beh,010h,0e4h	; 75b0  ..$.....*.......
	defb 0c7h,048h,048h,06ch,06ch,048h,048h,0c7h,07ch,0afh,00ch,00ch,070h,070h,0e4h,0b1h	; 75c0  .HHllHH.|...pp..
	defb 0e2h,000h,0e2h,0b3h,001h,001h,0b1h,098h,000h,024h,0b2h,040h,000h,05eh,0b0h,0a2h	; 75d0  .........$.@.^..
	defb 0b5h,0ddh,0b0h,024h,024h,0b0h,020h,065h,0b9h,0bfh,0b5h,0bfh,0bbh,00eh,00eh,0bdh	; 75e0  ...$$. e........
	defb 026h,026h,04ah,0beh,003h,08ah,0a0h,0b0h,000h,0beh,020h,002h,0beh,008h,063h,002h	; 75f0  &&J....... ...c.
	defb 002h,003h,002h,002h,003h,0beh,004h,002h,0feh,0feh,0beh,009h,0beh,0feh,0a0h,0beh	; 7600  ................
	defb 004h,0e0h,002h,002h,0beh,004h,063h,0beh,005h,0beh,09ah,09ah,0deh,0bfh,0bah,0deh	; 7610  ......c.........
	defb 0bfh,0bah,0bfh,0bah,0ffh,0beh,010h,063h,0beh,00dh,076h,0beh,004h,02eh,076h,076h	; 7620  .......c..v...vv
	defb 0beh,003h,09ah,0beh,004h,063h,0e2h,0e2h,0afh,0e2h,0e2h,0afh,0e2h,0e2h,0b9h,0e2h	; 7630  .....c..........
	defb 0e2h,0afh,0e2h,0e2h,0afh,0e2h,0e2h,0b4h,061h,0b1h,001h,001h,0afh,0a2h,0a2h,0afh	; 7640  ........a.......
	defb 040h,0b4h,024h,000h,05eh,0b0h,01fh,0fdh,0b1h,0ddh,0b1h,024h,000h,044h,0b0h,064h	; 7650  @.$.^......$.D.d
	defb 000h,045h,09ch,0bdh,0b0h,0beh,009h,0ech,058h,0afh,058h,0ech,0ech,0b4h,0e2h,000h	; 7660  .E......X.X.....
	defb 0e2h,0b0h,0e2h,000h,0e2h,000h,0e2h,0afh,0e2h,0b1h,0e2h,0afh,0e2h,0b0h,0e2h,000h	; 7670  ................
	defb 0e2h,000h,0e2h,0b7h,044h,0beh,004h,001h,000h,0a2h,0a2h,0afh,05eh,0afh,040h,0beh	; 7680  ....D.......^.@.
	defb 003h,024h,0b0h,024h,0b1h,01fh,0b2h,0ddh,0b1h,024h,000h,044h,000h,064h,0b0h,064h	; 7690  .$.$.....$.D.d.d
	defb 000h,045h,09ch,09ch,0bch,0ech,0ech,0b1h,0beh,004h,024h,020h,0ech,000h,058h,0ech	; 76a0  .E........$ ..X.
	defb 0afh,0beh,003h,024h,0b2h,0e2h,0afh,0e2h,0e2h,0b0h,0e2h,0afh,0e2h,0b3h,0e2h,0afh	; 76b0  ...$............
	defb 0e2h,0e2h,0afh,0e2h,0b0h,0e2h,0e2h,0b3h,061h,044h,044h,0b1h,0a2h,0afh,0beh,003h	; 76c0  ........aDD.....
	defb 040h,01eh,0afh,064h,024h,024h,0b5h,01fh,0b1h,0ddh,0b1h,024h,000h,09ah,0deh,0deh	; 76d0  @..d$$.....$....
	defb 0bfh,0bah,0bfh,0bah,0beh,003h,0deh,0bfh,0bah,0bfh,0bah,0ffh,0ffh,063h,0bah,0ech	; 76e0  .............c..
	defb 0b1h,024h,024h,0b1h,004h,020h,058h,0ech,0afh,024h,0b4h,0e2h,0e2h,000h,0beh,003h	; 76f0  .$$.. X..$......
	defb 0e2h,000h,0beh,003h,0e2h,000h,0e2h,000h,0e2h,0b1h,0e2h,000h,0e2h,000h,0beh,003h	; 7700  ................
	defb 0e2h,000h,0beh,003h,0e2h,000h,0e2h,0e2h,0b2h,061h,049h,044h,0beh,004h,001h,0a2h	; 7710  .........aID....
	defb 0afh,040h,0b0h,01fh,001h,001h,000h,040h,040h,0b0h,040h,0b2h,01fh,041h,000h,0ddh	; 7720  .@.....@@.@..A..
	defb 0b1h,024h,000h,09ah,0b4h,0bfh,0beh,0bfh,0beh,000h,09ah,0bfh,0beh,0bdh,0afh,024h	; 7730  .$.............$
	defb 0b4h,004h,0b0h,024h,0b5h,0beh,003h,0e2h,000h,0beh,003h,0e2h,000h,0e2h,0e2h,000h	; 7740  ...$............
	defb 0beh,004h,0e2h,0afh,0beh,004h,0e2h,000h,0e2h,0e2h,000h,0beh,003h,0e2h,000h,0beh	; 7750  ................
	defb 003h,0e2h,0b0h,061h,025h,049h,00dh,0b8h,01fh,0b0h,001h,001h,000h,0beh,003h,040h	; 7760  ...a%I.........@
	defb 0afh,01eh,0b1h,0bfh,0bch,0bfh,0bch,0b4h,0bfh,0beh,0bfh,0beh,0b2h,0bfh,0beh,0afh	; 7770  ................
	defb 09ah,024h,000h,09ah,0b9h,0ech,0b0h,024h,0b8h,020h,0b7h,0e2h,0e2h,0b0h,0e2h,0afh	; 7780  .$.....$. ......
	defb 0e2h,0b0h,0beh,006h,0e2h,0b0h,0e2h,0afh,0e2h,0e2h,0afh,0e2h,0b2h,061h,025h,028h	; 7790  .............a%(
	defb 000h,001h,001h,0bah,065h,065h,0b2h,01eh,0b2h,0bfh,0bch,0b2h,024h,000h,024h,0afh	; 77a0  ....ee......$.$.
	defb 0beh,005h,0beh,0afh,0beh,004h,024h,0f9h,0b9h,008h,0bch,004h,0b9h,0e2h,000h,0e2h	; 77b0  ......$.........
	defb 000h,0e2h,0afh,0e2h,0afh,0beh,006h,0e2h,0afh,0e2h,000h,0e2h,0e2h,0b0h,0e2h,000h	; 77c0  ................
	defb 0e2h,0b4h,044h,0b5h,040h,000h,01fh,0b0h,065h,024h,024h,0beh,003h,040h,01eh,01eh	; 77d0  ..D.@...e$$..@..
	defb 0b2h,05eh,0b2h,024h,000h,024h,0b0h,0beh,007h,024h,000h,024h,0f9h,0f9h,0bdh,020h	; 77e0  .^.$.$...$.$...
	defb 0b8h,020h,0b6h,000h,0b5h,0beh,004h,002h,0e0h,0e0h,0beh,004h,002h,0e0h,0e0h,0beh	; 77f0  . ..............
	defb 005h,002h,0e0h,002h,002h,0e0h,0beh,003h,002h,0beh,006h,063h,002h,003h,0beh,004h	; 7800  ...........c....
	defb 002h,0beh,005h,0a0h,0dbh,0ffh,0ffh,0deh,09ah,0beh,008h,0beh,0beh,003h,0e0h,0beh	; 7810  ................
	defb 007h,0beh,09ah,09ah,0beh,003h,0beh,0beh,003h,09ah,0beh,010h,002h,0beh,006h,063h	; 7820  ...............c
	defb 092h,09ah,09ah,0bfh,0bah,0beh,00ah,0beh,076h,0bfh,0bah,0beh,005h,0beh,0bfh,0b6h	; 7830  ........v.......
	defb 0beh,004h,063h,0b8h,0e2h,0b5h,0e2h,0b2h,0e2h,0b0h,0e2h,0e2h,0b9h,0a2h,0b2h,024h	; 7840  ..c............$
	defb 024h,044h,0b6h,0beh,003h,05eh,0b3h,024h,000h,024h,0afh,024h,0afh,0f9h,0bdh,0b6h	; 7850  $D...^.$.$.$....
	defb 004h,0b8h,004h,0bdh,0b1h,0e2h,0afh,0e2h,0b1h,0e2h,0afh,0e2h,0b0h,0e2h,000h,0e2h	; 7860  ................
	defb 0b8h,001h,0b4h,0c0h,0bdh,0b3h,024h,000h,024h,0afh,024h,0afh,0f9h,0bdh,0b4h,0f1h	; 7870  ......$.$.$.....
	defb 0bdh,0bdh,0b0h,0beh,003h,0e2h,0b3h,0beh,003h,0e2h,0b1h,0e2h,0e2h,000h,0e2h,000h	; 7880  ................
	defb 0e2h,0bah,0a2h,000h,0c0h,0c0h,0b2h,024h,0bbh,024h,0b1h,024h,0afh,0f9h,0b0h,0e2h	; 7890  .......$.$.$....
	defb 0e2h,0b7h,0e2h,0e2h,0bdh,0bdh,0bdh,0b7h,0e2h,0e2h,0afh,0e2h,0e2h,0b4h,044h,0b6h	; 78a0  ..............D.
	defb 0c0h,0bfh,0bbh,0b2h,024h,024h,0b8h,024h,0afh,024h,000h,024h,0afh,0f9h,0b0h,0e2h	; 78b0  ....$$.$.$.$....
	defb 0afh,0e2h,0b5h,0e2h,0afh,0e2h,0bdh,0b8h,018h,0bdh,0bdh,0b0h,0e2h,0bbh,0a2h,0afh	; 78c0  ................
	defb 0c0h,0bfh,0bbh,000h,09ah,0b1h,0beh,004h,024h,0b2h,024h,024h,0afh,024h,000h,024h	; 78d0  ........$.$$.$.$
	defb 0afh,0f9h,0b1h,0e2h,0afh,0e2h,0b5h,0e2h,0afh,0e2h,0bdh,0bdh,0bdh,0b6h,0e2h,000h	; 78e0  ................
	defb 0e2h,0afh,0e2h,0b4h,025h,0b8h,0c0h,0bfh,0bbh,060h,0fah,0fah,00ah,0b2h,0beh,005h	; 78f0  ....%....`......
	defb 024h,0b0h,024h,000h,024h,0afh,0f9h,0b3h,0e2h,0e2h,0b7h,0e2h,0e2h,0bdh,0bdh,0bdh	; 7900  $.$.$...........
	defb 0b8h,0e2h,0e2h,000h,0e2h,000h,0e2h,0bch,0a2h,0b0h,0c0h,0b0h,0f0h,0fah,0fah,00ah	; 7910  ................
	defb 00ah,0b5h,024h,000h,024h,0afh,0f9h,0bdh,0bdh,0bdh,000h,0cdh,0b0h,000h	; 7920  ..$.$.........

; ----------------------------------------------------------------------
; DATOS resto_b02: Restos: lo que habia en la memoria al preparar la ROM. Nada
;   los lee
;   0x792e..0x7996  (104 bytes)
DATA_resto_b02:
	defb 0afh,0ffh,0ffh,0afh,0ffh,0ffh,0afh,0ffh,0ffh,0afh,0ffh,0ffh,0afh,0ffh,0ffh,0afh	; 792e  ................
	defb 0ffh,0ffh,0afh,0ffh,0ffh,0afh,0ffh,0ffh,0afh,0ffh,0ffh,0afh,0ffh,0ffh,0afh,0ffh	; 793e  ................
	defb 0ffh,0afh,0ffh,0ffh,0afh,0ffh,0ffh,0afh,0ffh,0ffh,0afh,0ffh,0ffh,0afh,0ffh,0ffh	; 794e  ................
	defb 0afh,0ffh,0ffh,0afh,0ffh,0ffh,0afh,0ffh,0ffh,0afh,0ffh,0ffh,0afh,0ffh,0ffh,0afh	; 795e  ................
	defb 0ffh,0ffh,0afh,0ffh,0ffh,0afh,0ffh,0ffh,0afh,0ffh,0ffh,0afh,0ffh,0ffh,0afh,0ffh	; 796e  ................
	defb 0ffh,0afh,0ffh,0ffh,0afh,0ffh,0ffh,0afh,0ffh,0ffh,0afh,0ffh,0ffh,0afh,0ffh,0ffh	; 797e  ................
	defb 0bdh,0bdh,0bdh,0bdh,0bdh,0bdh,0bdh,0bdh	; 798e  ........

; ----------------------------------------------------------------------
; DATOS relleno_b02_3: Sin usar: todo FF
;   0x7996..0x8000  (1642 bytes)
DATA_relleno_b02_3:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7996  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 79a6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 79b6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 79c6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 79d6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 79e6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 79f6  ................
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
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7ad6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7ae6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7af6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7b06  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7b16  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7b26  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7b36  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7b46  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7b56  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7b66  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7b76  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7b86  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7b96  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7ba6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7bb6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7bc6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7bd6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7be6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7bf6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7c06  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7c16  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7c26  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7c36  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7c46  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7c56  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7c66  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7c76  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7c86  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7c96  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7ca6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7cb6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7cc6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7cd6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7ce6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7cf6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7d06  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7d16  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7d26  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7d36  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7d46  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7d56  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7d66  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7d76  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7d86  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7d96  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7da6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7db6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7dc6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7dd6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7de6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7df6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7e06  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7e16  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7e26  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7e36  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7e46  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7e56  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7e66  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7e76  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7e86  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7e96  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7ea6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7eb6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7ec6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7ed6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7ee6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7ef6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7f06  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7f16  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7f26  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7f36  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7f46  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7f56  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7f66  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7f76  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7f86  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7f96  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7fa6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7fb6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7fc6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7fd6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7fe6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7ff6  ..........
