; ==========================================================================
; Hole in One Special - HAL Laboratory (1987) - MSX2 - MegaROM de 128 KB (ASCII 16 KB) - banco 00
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x08000


; ----------------------------------------------------------------------
; Etiquetas que no caen en ninguna posicion emitida del listado
; (destinos fuera del binario o dentro de una instruccion).
; ----------------------------------------------------------------------
L_A805:	equ 0x0a805
L_AA25:	equ 0x0aa25
L_AC26:	equ 0x0ac26
L_B0C3:	equ 0x0b0c3
L_B898:	equ 0x0b898

; ----------------------------------------------------------------------
; DATOS cabecera: AB, INIT 0x4040 y nada mas
;   0x8000..0x8010  (16 bytes)
DATA_cabecera:
	defb 041h,042h,040h,040h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8000  AB@@............

; ======================================================================
; CODIGO 0x8010..0x87db  (1995 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== LAS ENTRADAS QUE USAN LOS OTROS BANCOS =====
; ----------------------------------------------------------------------
k_rellena:		; Un rectangulo de un color
	jp rellena		;8010   ; un rectangulo
k_casilla:		; Una casilla de la hoja
	jp casilla		;8013   ; a
k_azar:		; Un numero al azar
	jp azar		;8016   ; once vueltas
k_mando:		; Lo que se pulsa: direccion, FF el boton, FE la tecla GRAPH o el boton B
	jp mando		;8019   ; a
k_corre_dos:		; El campo, dos lineas
	jp corre_dos		;801c   ; dos lineas
k_suena:		; Una pista
	jp suena		;801f   ; a
k_con_scroll:		; La fila de una casilla, contando con lo que ha corrido
	jp con_scroll		;8022   ; HL
k_enciende:		; La pantalla
	jp enciende		;8025   ; la pantalla
k_apaga:		; La pantalla
	jp apaga		;8028   ; la pantalla
k_pon_mira:		; El recuadro de elegir
	jp pon_mira		;802b   ; guarda el fondo y la pinta
k_quita_mira:		; Y quitarlo
	jp quita_mira		;802e   ; devuelve lo que habia debajo
k_cuadro:		; Espera uno
	jp espera_cuadro		;8031   ; hasta la siguiente interrupcion
k_distancia:		; La raiz de la suma de los cuadrados
	jp distancia		;8034   ; la raiz de la suma de los cuadrados, hasta 127
k_rumbo:		; El rumbo de dos componentes
	jp rumbo		;8037   ; de L y E
k_golpe:		; Un golpe, de prueba
	jp golpe		;803a   ; la bola, cuadro a cuadro, hasta que se para. Con D68D a 1 no pinta ni
k_banco:		; Pone un banco
	jp pon_banco		;803d   ; a

; ----------------------------------------------------------------------
; ===== EL ARRANQUE =====
; ----------------------------------------------------------------------
init:		; INIT: la cabecera apunta a 0x4040, que al encender es este mismo banco. Pone el cartucho tambien en 0x8000 y salta alli
	call 00138h		;8040   ; BIOS RSLREG - Reads the primary slot register | en que ranura esta el programa
	rrca			;8043
	rrca			;8044
	and 003h		;8045   ; los dos bits de la pagina 1
	ld c,a			;8047
	ld b,000h		;8048
	ld hl,0fcc1h		;804a   ; 0xFCC1 si la ranura esta expandida
	add hl,bc			;804d
	or (hl)			;804e
	ld c,a			;804f
	inc hl			;8050
	inc hl			;8051
	inc hl			;8052
	inc hl			;8053
	ld a,(hl)			;8054   ; la subranura
	and 00ch		;8055
	or c			;8057
	ld hl,08000h		;8058   ; la pagina 2
	push af			;805b
	call 00024h		;805c   ; BIOS ENASLT - Switches to specified slot and page definitively | ENASLT
	pop af			;805f
	jp arranca		;8060   ; a partir de aqui, en 0x8000
arranca:		; Todo a cero, los ganchos y los dibujos
	di			;8063
	ld sp,0f380h		;8064   ; 0xF380 la pila
	push af			;8067
	xor a			;8068
	ld (0d3b6h),a		;8069   ; 0xD3B6 dentro de la interrupcion
	ld (0f3ebh),a		;806c   ; 0xF3EB color del borde
	ld (0dd44h),a		;806f   ; 0xDD44 si se corta la pantalla
	ld (0f3dbh),a		;8072   ; 0xF3DB el clic de las teclas
	ld (0c0ebh),a		;8075   ; 0xC0EB la linea que se ve arriba
	ld (0d68ch),a		;8078   ; 0xD68C si la bola suena al volar
	ld (0d669h),a		;807b   ; 0xD669 en que hoyo se empieza
	ld a,002h		;807e   ; banco 2
	call pon_banco		;8080   ; el banco 2
	call 04b00h		;8083   ; el sonido, callado
	ld a,001h		;8086   ; banco 1
	call pon_banco		;8088   ; a
	ld a,0f7h		;808b   ; un RST 30h
	ld (0fd9fh),a		;808d   ; 0xFD9F H.TIMI
	ld (0fd9ah),a		;8090   ; 0xFD9A H.KEYI
	pop af			;8093
	ld (0fda0h),a		;8094   ; 0xFDA0 H.TIMI: la ranura
	ld (0fd9bh),a		;8097   ; 0xFD9B H.KEYI: la ranura
	ld hl,0971ch		;809a   ; la interrupcion de cuadro
	ld (0fda1h),hl		;809d   ; 0xFDA1 H.TIMI: la direccion
	ld hl,09787h		;80a0   ; y la de linea
	ld (0fd9ch),hl		;80a3   ; 0xFD9C H.KEYI: la direccion
	ld a,008h		;80a6   ; SCREEN 8
	call modo		;80a8   ; SCREEN 8: 256 colores
	ld a,(0f3dfh)		;80ab   ; 0xF3DF copia de R#0
	res 4,a		;80ae   ; ya no: la interrupcion de linea
	ld (0f3dfh),a		;80b0   ; sin interrupcion de linea
	ld e,000h		;80b3   ; R#0
	call escribe_reg		;80b5   ; r#E = A
	ei			;80b8
	call carga_letras		;80b9   ; las letras
	ld a,002h		;80bc   ; la columna de la izquierda
	ld hl,00008h		;80be
	ld bc,000f0h		;80c1
	exx			;80c4   ; al otro juego de registros
	ld hl,00000h		;80c5
	ld bc,00100h		;80c8
	exx			;80cb   ; cambia de registros
	call rellena		;80cc   ; las tres franjas del borde, negras
	xor a			;80cf
	ld hl,00000h		;80d0
	ld bc,00100h		;80d3
	exx			;80d6   ; al otro juego de registros
	ld hl,00000h		;80d7
	ld bc,00008h		;80da
	call rellena		;80dd   ; un rectangulo
	xor a			;80e0
	ld hl,00000h		;80e1
	ld bc,00100h		;80e4
	exx			;80e7   ; al otro juego de registros
	ld hl,000f8h		;80e8
	ld bc,00008h		;80eb
	call rellena		;80ee   ; un rectangulo
	ld hl,00d0eh		;80f1
	ld de,08be9h		;80f4   ; WAIT
	ld a,008h		;80f7   ; fila 8 del teclado
	call 00141h		;80f9   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix | SNSMAT
	xor 0ffh		;80fc
	cp 00fh		;80fe   ; pulsadas a la vez la barra, HOME, INS y DEL?
	jr nz,arranca_8108		;8100
	call empieza_en_el_18		;8102   ; si: se empezara en el hoyo 18
	ld de,08beeh		;8105   ; y en vez de WAIT, MOMOKO
arranca_8108:
	call letrero		;8108   ; DE
	call monta_tablas		;810b   ; las tablas de cuentas
	call carga_dibujos		;810e   ; los dibujos
otra_partida:		; Todo a cero, y a la portada
	xor a			;8111
	ld (0d682h),a		;8112   ; 0xD682 que campo toca en la demostracion
	ld (0d327h),a		;8115   ; 0xD327 en el desempate
	ld (0d326h),a		;8118   ; 0xD326 el dia del torneo
	ld (0c0ebh),a		;811b   ; 0xC0EB la linea que se ve arriba
	ld (0d67bh),a		;811e   ; 0xD67B apartado
	ld (0d68dh),a		;8121   ; 0xD68D si el golpe es de prueba, sin pintarlo
	ld (0d68ch),a		;8124   ; 0xD68C si la bola suena al volar
	ld (0d67dh),a		;8127   ; 0xD67D si el 2 lo lleva ya el ordenador
	ld hl,0d07dh		;812a   ; los dos nombres, llenos de $: vacios
	ld de,0d07eh		;812d
	ld bc,0001dh		;8130
	ld (hl),024h		;8133
	ldir		;8135   ; los palos: todos
	ld hl,0d5fbh		;8137   ; 0xD5FB los palos que lleva el 1
	ld de,0d5fch		;813a   ; 0xD5FC los palos que lleva el 1
	ld bc,00011h		;813d
	ld (hl),0ffh		;8140
	ldir		;8142   ; copiado
	xor a			;8144
	ld hl,0d5ffh		;8145   ; menos cuatro
	ld (hl),a			;8148
	inc hl			;8149
	ld (hl),a			;814a
	inc hl			;814b
	ld (hl),a			;814c
	inc hl			;814d
	ld (hl),a			;814e
	ld hl,0d5fbh		;814f   ; 0xD5FB los palos que lleva el 1
	ld de,0d60dh		;8152   ; 0xD60D los palos que lleva el 2
	ld bc,00012h		;8155
	ldir		;8158   ; copiado
portada:		; Los dibujos de la portada y el menu
	call carga_hoja_de_portada		;815a   ; a la bolsa del 2, lo mismo
	ld a,002h		;815d   ; banco 2
	call pon_banco		;815f   ; a
	xor a			;8162   ; la hoja del campo
	ld (0cc3ah),a		;8163   ; 0xCC3A de que hoja salen las casillas: 0 el campo, 1 la golfista, 2 el marcador, 3 las letras
	ld hl,(0fc9eh)		;8166   ; 0xFC9E JIFFY, de semilla del azar
	ld (0d31ah),hl		;8169   ; el azar empieza por lo que haya tardado en pulsarse
	call 04000h		;816c   ; la portada; vuelve al elegir, o a los 15 segundos
portada_ya:		; Y si nadie toca nada, la demostracion
	call carga_hoja_del_campo		;816f   ; la de EAST o la de WEST
	ld a,(0d329h)		;8172   ; 1 si toca la demostracion
	and a			;8175   ; ¿es una partida?
	jr z,empieza_dia		;8176   ; se empieza a jugar
	call demostracion		;8178   ; la demostracion
	ld a,(0d329h)		;817b   ; 0xD329 si es la demostracion
	and a			;817e   ; ¿es una partida?
	jr nz,portada		;817f   ; los dibujos de la portada y el menu
	call carga_hoja_de_portada		;8181   ; el rotulo y el final
	call pantalla_lisa		;8184   ; todo de un color, con la raya de los lados
	ld a,002h		;8187   ; banco 2
	call pon_banco		;8189   ; a
	xor a			;818c   ; la hoja del campo
	ld (0cc3ah),a		;818d   ; 0xCC3A de que hoja salen las casillas: 0 el campo, 1 la golfista, 2 el marcador, 3 las letras
	call 04006h		;8190   ; y luego, otra vez el menu
	jr portada_ya		;8193   ; y si nadie toca nada, la demostracion
empieza_dia:		; Se empieza a jugar
	xor a			;8195   ; sin poner
	ld (0d5f1h),a		;8196   ; 0xD5F1 si esta puesta la mira

; ----------------------------------------------------------------------
; ===== UN DIA DE JUEGO =====
; ----------------------------------------------------------------------
dia_de_juego:		; 18 hoyos
	call prepara_dia		;8199   ; nombres, palos y cuentas a cero
	call carga_hoyo		;819c   ; el hoyo
	call bolas_al_tee		;819f   ; las bolas, al tee
	call marco_del_marcador		;81a2   ; borra el marcador y pinta los bordes
	call pinta_campo_entero		;81a5   ; lo pinta
	call pon_bandera		;81a8   ; la del agujero, en el hoyo o en el green
	call viento_del_hoyo		;81ab   ; el viento
turno_cuenta:		; Un golpe mas, y a jugar
	call un_golpe_mas		;81ae   ; suma un golpe al que juega
turno:		; Quien juega, con que y como
	ld hl,0d5f9h		;81b1   ; 0xD5F9 donde esta la bola del 1
	ld a,(0c0ddh)		;81b4   ; 0xC0DD a quien le toca: 0 o 1
	and a			;81b7   ; ¿juega el 1?
	jr z,turno_81BB		;81b8
	inc hl			;81ba
turno_81BB:
	ld a,(hl)			;81bb
	ld (0cc76h),a		;81bc   ; donde tiene la bola
	ld a,(0d31fh)		;81bf   ; 0xD31F contra el ordenador
	and a			;81c2   ; ¿sin ordenador?
	jr z,turno_81E0		;81c3
	ld a,(0c0ddh)		;81c5   ; 0xC0DD a quien le toca: 0 o 1
	and a			;81c8   ; ¿juega el 1?
	jr z,turno_81E0		;81c9
	ld a,(0c0dah)		;81cb   ; 0xC0DA golpes del 1 en este hoyo
	and a			;81ce
	ld a,001h		;81cf
	jr nz,turno_81DD		;81d1
	ld a,(0c0dbh)		;81d3   ; el ordenador va perdiendo o empatando?
	cp 001h		;81d6
	ld a,001h		;81d8
	jr nz,turno_81DD		;81da
	xor a			;81dc   ; presentar el hoyo
turno_81DD:
	ld (0d328h),a		;81dd   ; 0xD328 en que paso del golpe se esta
turno_81E0:
	call apunta		;81e0   ; apunta, elige el palo y mide la fuerza
	push af			;81e3
	jr c,turno_golpe		;81e4   ; se ha cancelado
	ld a,(0d31fh)		;81e6   ; 0xD31F contra el ordenador
	and a			;81e9   ; ¿sin ordenador?
	jr z,turno_golpe		;81ea   ; se ha golpeado, o se ha pedido la tabla
	ld a,(0c0ddh)		;81ec   ; 0xC0DD a quien le toca: 0 o 1
	and a			;81ef   ; ¿juega el 1?
	jr z,turno_golpe		;81f0   ; se ha golpeado, o se ha pedido la tabla
	ld a,001h		;81f2   ; banco 1
	call pon_banco		;81f4   ; a
	call 07a00h		;81f7   ; el ordenador decide
	call barra_del_ordenador		;81fa   ; sube y baja unas cuantas veces y para donde ha decidido
turno_golpe:		; Se ha golpeado, o se ha pedido la tabla
	call borra_marcador		;81fd   ; 64 x 256 puntos, azules
	pop af			;8200
	jr nc,golpea		;8201   ; la golfista y la bola
	call quita_flecha		;8203   ; GRAPH o el boton B: la tabla de resultados
	xor a			;8206   ; sin poner
	ld (0d684h),a		;8207   ; 0xD684 si esta pintada la bola del 2
	ld (0d683h),a		;820a   ; 0xD683 si esta pintada la bola del 1
	ld (0d5f3h),a		;820d   ; la tabla
	call ensena_resultados		;8210   ; la tarjeta, y en un torneo la clasificacion
	call apaga		;8213   ; la pantalla
	call carga_hoja_del_campo		;8216   ; la de EAST o la de WEST
	call marco_del_marcador		;8219   ; borra el marcador y pinta los bordes
	ld a,(0c0e4h)		;821c   ; 0xC0E4 si se ve el green de cerca
	and a			;821f   ; ¿se ve el hoyo entero?
	push af			;8220
	call nz,acerca_el_green		;8221   ; cambia a la vista de cerca
	pop af			;8224
	call z,repinta_campo		;8225   ; desde la fila que toque
	call enciende		;8228   ; la pantalla
	call pon_bandera		;822b   ; la del agujero, en el hoyo o en el green
	ld hl,0d65dh		;822e   ; 0xD65D sitio en el que se vio
	ld (hl),000h		;8231
	ld de,0d65eh		;8233   ; 0xD65E sitio en el que se vio
	ld bc,00003h		;8236
	ldir		;8239   ; copiado
	call pinta_la_bola		;823b   ; donde toque, mas grande cuanto mas alta
	jp turno		;823e   ; quien juega, con que y como
empieza_en_el_18:		; Con las cuatro teclas pulsadas: los tres primeros dias, todo a 4 golpes, y se empieza en el hoyo 18
	push de			;8241
	push hl			;8242
	ld de,0c001h		;8243   ; 0xC001 golpes del 1: cuatro dias de 18 hoyos
	ld a,004h		;8246
	ld (de),a			;8248
	ld h,d			;8249   ; el truco: rellena desde lo que haya en BC por encima
	ld l,e			;824a
	inc de			;824b
	ld bc,0008fh		;824c
	ldir		;824f   ; los golpes ya dados
	ld a,011h		;8251   ; el hoyo 18
	ld (0d669h),a		;8253   ; 0xD669 en que hoyo se empieza
	pop hl			;8256
	pop de			;8257
	ret			;8258
golpea:		; La golfista y la bola
	ld a,005h		;8259   ; ya golpeado
	ld (0d328h),a		;825b   ; 0xD328 en que paso del golpe se esta
	call anima_golfista		;825e   ; la golfista
	ld a,007h		;8261   ; banco 7
	call pon_banco		;8263   ; a
	call golpe		;8266   ; la bola, hasta que se para
	ld a,001h		;8269   ; apuntar
	ld (0d328h),a		;826b   ; 0xD328 en que paso del golpe se esta
	ld a,(0cc76h)		;826e   ; 0xCC76 donde esta la bola: 1 el tee, 2 rough, 3 bunker, 4 agua, 5 fuera, 7 green, 8 dentro
	cp 005h		;8271   ; ¿fuera de limites?
	push af			;8273
	call z,un_golpe_mas		;8274   ; fuera de limites: otro golpe de castigo
	pop af			;8277
	cp 004h		;8278
	call z,un_golpe_mas		;827a   ; y en el agua, tambien
	ld a,(0d07bh)		;827d   ; 0xD07B juego: 0 por golpes, 1 por hoyos, 2 a 5 torneo de 1 a 4 dias
	and a			;8280   ; ¿por golpes?
	jr z,sigue_por_golpes		;8281   ; quien va ahora, jugando por golpes
	cp 001h		;8283   ; ¿por hoyos?
	jr z,sigue_por_hoyos		;8285   ; match play
	jr sigue_dos		;8287   ; el que este mas lejos
sigue_por_golpes:		; Quien va ahora, jugando por golpes
	ld a,(0c0dch)		;8289   ; 0xC0DC jugadores y nivel: el bit 0, dos jugadores; el resto, el nivel
	bit 0,a		;828c   ; con dos jugadores se turnan
	jr nz,sigue_dos		;828e   ; el que este mas lejos
	ld a,(0d5f9h)		;8290   ; 0xD5F9 donde esta la bola del 1
	cp 008h		;8293   ; ha acabado?
	jp z,hoyo_acabado		;8295   ; lo suma al total
	jp turno_cuenta		;8298   ; un golpe mas, y a jugar
sigue_dos:		; El que este mas lejos
	call pasa_el_turno		;829b   ; al que este mas lejos
	ld a,(0d5f9h)		;829e   ; 0xD5F9 donde esta la bola del 1
	cp 008h		;82a1   ; el 1 no ha acabado
	jp nz,turno_cuenta		;82a3   ; un golpe mas, y a jugar
	ld a,(0d5fah)		;82a6   ; 0xD5FA donde esta la bola del 2
	cp 008h		;82a9   ; ni el 2
	jp z,hoyo_acabado		;82ab   ; lo suma al total
	jp turno_cuenta		;82ae   ; un golpe mas, y a jugar
pasa_el_turno:		; Al que este mas lejos
	ld a,(0d0adh)		;82b1   ; 0xD0AD de quien es la ventaja
	ld hl,0c0ddh		;82b4   ; 0xC0DD a quien le toca: 0 o 1
	cp (hl)			;82b7
	jr z,pasa_el_turno_82DC		;82b8
	push af			;82ba
	ld a,(hl)			;82bb
	push af			;82bc   ; quita y pone las dos bolas
	call quita_bola		;82bd   ; devuelve lo que habia debajo
	pop af			;82c0
	push af			;82c1
	xor 001h		;82c2
	ld (0c0ddh),a		;82c4   ; 0xC0DD a quien le toca: 0 o 1
	call quita_bola		;82c7   ; devuelve lo que habia debajo
	pop af			;82ca
	push af			;82cb
	ld (0c0ddh),a		;82cc   ; 0xC0DD a quien le toca: 0 o 1
	call pinta_la_bola		;82cf   ; donde toque, mas grande cuanto mas alta
	pop af			;82d2
	xor 001h		;82d3
	ld (0c0ddh),a		;82d5   ; 0xC0DD a quien le toca: 0 o 1
	call pinta_la_bola		;82d8   ; donde toque, mas grande cuanto mas alta
	pop af			;82db
pasa_el_turno_82DC:
	ld (0c0ddh),a		;82dc   ; 0xC0DD a quien le toca: 0 o 1
	ret			;82df
sigue_por_hoyos:		; Match play: se acaba en cuanto uno ya no puede empatar
	call pasa_el_turno		;82e0   ; al que este mas lejos
	ld a,(0d5f9h)		;82e3   ; 0xD5F9 donde esta la bola del 1
	cp 008h		;82e6   ; ¿dentro?
	jr z,sigue_por_hoyos_8306		;82e8
	ld a,(0d5fah)		;82ea   ; 0xD5FA donde esta la bola del 2
	cp 008h		;82ed   ; ¿dentro?
	jp nz,turno_cuenta		;82ef   ; un golpe mas, y a jugar
	ld a,(0c0dbh)		;82f2   ; 0xC0DB golpes del 2 en este hoyo
	ld b,a			;82f5
	ld a,(0c0dah)		;82f6   ; 0xC0DA golpes del 1 en este hoyo
	cp b			;82f9
	jp c,turno_cuenta		;82fa   ; un golpe mas, y a jugar
	ld a,(0c0dah)		;82fd   ; 0xC0DA golpes del 1 en este hoyo
	inc a			;8300
	ld (0c0dah),a		;8301   ; 0xC0DA golpes del 1 en este hoyo
	jr hoyo_ganado		;8304   ; ya han acabado los dos
sigue_por_hoyos_8306:
	ld a,(0d5fah)		;8306   ; 0xD5FA donde esta la bola del 2
	cp 008h		;8309   ; ¿dentro?
	jr z,hoyo_ganado		;830b   ; ya han acabado los dos
	ld a,(0c0dah)		;830d   ; 0xC0DA golpes del 1 en este hoyo
	ld b,a			;8310
	ld a,(0c0dbh)		;8311   ; 0xC0DB golpes del 2 en este hoyo
	cp b			;8314
	jp c,turno_cuenta		;8315   ; un golpe mas, y a jugar
	ld a,(0c0dbh)		;8318   ; 0xC0DB golpes del 2 en este hoyo
	inc a			;831b   ; el golpe que le faltaba
	ld (0c0dbh),a		;831c   ; 0xC0DB golpes del 2 en este hoyo
hoyo_ganado:		; Ya han acabado los dos: quien gana el hoyo
	ld a,(0c0e4h)		;831f   ; 0xC0E4 si se ve el green de cerca
	and a			;8322   ; ¿se ve el hoyo entero?
	call nz,aleja_el_green		;8323   ; vuelve a la vista del hoyo entero
	ld a,(0c0dah)		;8326   ; a ver quien ha sacado menos
	ld b,a			;8329
	ld a,(0c0dbh)		;832a   ; 0xC0DB golpes del 2 en este hoyo
	sub b			;832d
	jr c,hoyo_del_2		;832e   ; lo gana el 2
	jr z,hoyos_que_quedan		;8330   ; si la ventaja es mayor que los hoyos que quedan, se acabo
	ld a,(0d327h)		;8332   ; en el desempate, el primero que gana un hoyo gana
	and a			;8335   ; ¿no hay desempate?
	jr z,hoyo_ganado_833F		;8336
	xor a			;8338
	ld (0d0b3h),a		;8339   ; 0xD0B3 quien gano el ultimo hoyo
	jp dia_acabado		;833c   ; los 18, o ya no se puede empatar
hoyo_ganado_833F:
	ld (0c0ddh),a		;833f   ; 0xC0DD a quien le toca: 0 o 1
	ld (0d0b3h),a		;8342   ; 0xD0B3 quien gano el ultimo hoyo
	ld a,(0d5f7h)		;8345   ; 0xD5F7 lo del 2 contra el par, o sus hoyos
	and a			;8348
	jr nz,hoyo_ganado_8354		;8349
	ld a,(0d5f5h)		;834b   ; 0xD5F5 lo del 1 contra el par, o sus hoyos
	inc a			;834e
	ld (0d5f5h),a		;834f   ; 0xD5F5 lo del 1 contra el par, o sus hoyos
	jr hoyos_que_quedan		;8352   ; si la ventaja es mayor que los hoyos que quedan, se acabo
hoyo_ganado_8354:
	dec a			;8354
	ld (0d5f7h),a		;8355   ; 0xD5F7 lo del 2 contra el par, o sus hoyos
	jr hoyos_que_quedan		;8358   ; si la ventaja es mayor que los hoyos que quedan, se acabo
hoyo_del_2:		; Lo gana el 2
	ld a,(0d327h)		;835a   ; 0xD327 en el desempate
	and a			;835d   ; ¿no hay desempate?
	jr z,hoyo_del_2_8368		;835e
	ld a,001h		;8360
	ld (0d0b3h),a		;8362   ; 0xD0B3 quien gano el ultimo hoyo
	jp dia_acabado		;8365   ; los 18, o ya no se puede empatar
hoyo_del_2_8368:
	inc a			;8368
	ld (0c0ddh),a		;8369   ; 0xC0DD a quien le toca: 0 o 1
	ld (0d0b3h),a		;836c   ; 0xD0B3 quien gano el ultimo hoyo
	ld a,(0d5f5h)		;836f   ; 0xD5F5 lo del 1 contra el par, o sus hoyos
	and a			;8372
	jr nz,hoyo_del_2_837E		;8373
	ld a,(0d5f7h)		;8375   ; 0xD5F7 lo del 2 contra el par, o sus hoyos
	inc a			;8378
	ld (0d5f7h),a		;8379   ; 0xD5F7 lo del 2 contra el par, o sus hoyos
	jr hoyos_que_quedan		;837c   ; si la ventaja es mayor que los hoyos que quedan, se acabo
hoyo_del_2_837E:
	dec a			;837e
	ld (0d5f5h),a		;837f   ; 0xD5F5 lo del 1 contra el par, o sus hoyos
hoyos_que_quedan:		; Si la ventaja es mayor que los hoyos que quedan, se acabo
	ld a,(0d5f5h)		;8382   ; 0xD5F5 lo del 1 contra el par, o sus hoyos
	ld b,a			;8385
	ld a,(0d5f7h)		;8386   ; 0xD5F7 lo del 2 contra el par, o sus hoyos
	sub b			;8389
	jr nc,hoyos_que_quedan_838E		;838a
	neg		;838c   ; en positivo
hoyos_que_quedan_838E:
	ld b,a			;838e
	ld a,(0c0edh)		;838f   ; 0xC0ED el hoyo, de 0 a 17
	ld c,a			;8392   ; 18 menos el hoyo
	ld a,011h		;8393
	sub c			;8395
	sub b			;8396
	jr nc,hoyo_siguiente		;8397   ; el que toca
	call apunta_golpes		;8399   ; los del hoyo, en la tabla de los dias
	ld a,(0c0edh)		;839c   ; 0xC0ED el hoyo, de 0 a 17
	inc a			;839f
	ld (0c0edh),a		;83a0   ; 0xC0ED el hoyo, de 0 a 17
	jp dia_acabado		;83a3   ; los 18, o ya no se puede empatar
hoyo_acabado:		; Lo suma al total
	ld a,(0d327h)		;83a6   ; 0xD327 en el desempate
	and a			;83a9   ; ¿no hay desempate?
	jr nz,hoyo_siguiente_8405		;83aa
	ld hl,0a636h		;83ac   ; el par de los 18 de EAST
	ld a,(0d07ch)		;83af   ; 0xD07C campo: 0 EAST, 1 WEST
	and a			;83b2   ; ¿EAST?
	jr z,hoyo_acabado_83B8		;83b3
	ld hl,0a67eh		;83b5   ; y los de WEST
hoyo_acabado_83B8:
	ld a,(0c0edh)		;83b8   ; 0xC0ED el hoyo, de 0 a 17
	rlca			;83bb   ; x2
	rlca			;83bc   ; x4
	ld b,000h		;83bd
	ld c,a			;83bf
	add hl,bc			;83c0
	push hl			;83c1
	ld a,(0c0dah)		;83c2   ; 0xC0DA golpes del 1 en este hoyo
	sub (hl)			;83c5   ; golpes menos par
	ld c,a			;83c6
	jr nc,hoyo_acabado_1		;83c7   ; al total del 1
	dec b			;83c9
hoyo_acabado_1:		; Al total del 1
	ld hl,(0d5f5h)		;83ca   ; 0xD5F5 lo del 1 contra el par, o sus hoyos
	add hl,bc			;83cd
	ld (0d5f5h),hl		;83ce   ; 0xD5F5 lo del 1 contra el par, o sus hoyos
	ex de,hl			;83d1
	pop hl			;83d2
	ld a,(0d07bh)		;83d3   ; 0xD07B juego: 0 por golpes, 1 por hoyos, 2 a 5 torneo de 1 a 4 dias
	and a			;83d6   ; ¿por golpes?
	jr nz,hoyo_acabado_1_83E0		;83d7
	ld a,(0c0dch)		;83d9   ; 0xC0DC jugadores y nivel: el bit 0, dos jugadores; el resto, el nivel
	bit 0,a		;83dc
	jr z,hoyo_siguiente		;83de   ; el que toca
hoyo_acabado_1_83E0:
	ld a,(0c0dbh)		;83e0   ; 0xC0DB golpes del 2 en este hoyo
	sub (hl)			;83e3
	ld b,000h		;83e4
	ld c,a			;83e6
	jr nc,hoyo_acabado_2		;83e7   ; al total del 2
	dec b			;83e9
hoyo_acabado_2:		; Al total del 2
	ld hl,(0d5f7h)		;83ea   ; 0xD5F7 lo del 2 contra el par, o sus hoyos
	add hl,bc			;83ed
	ld (0d5f7h),hl		;83ee   ; 0xD5F7 lo del 2 contra el par, o sus hoyos
	ld a,(0c0dah)		;83f1   ; 0xC0DA golpes del 1 en este hoyo
	ld hl,0c0dbh		;83f4   ; 0xC0DB golpes del 2 en este hoyo
	cp (hl)			;83f7
	ld a,000h		;83f8
	jr z,hoyo_siguiente		;83fa   ; el que toca
	jr c,hoyo_acabado_2_83FF		;83fc
	inc a			;83fe
hoyo_acabado_2_83FF:
	ld (0d0b3h),a		;83ff   ; 0xD0B3 quien gano el ultimo hoyo
hoyo_siguiente:		; El que toca
	call apunta_golpes		;8402   ; los del hoyo, en la tabla de los dias
hoyo_siguiente_8405:
	call primer_palo		;8405   ; los palos con los que se sale
	xor a			;8408
	ld (0c0dah),a		;8409   ; 0xC0DA golpes del 1 en este hoyo
	ld (0c0dbh),a		;840c   ; 0xC0DB golpes del 2 en este hoyo
	ld (0c0e4h),a		;840f   ; 0xC0E4 si se ve el green de cerca
	ld (0d694h),a		;8412   ; 0xD694 si se acaba de ver el green de cerca
	ld (0d5f2h),a		;8415   ; 0xD5F2 si esta puesta la bandera del 2
	inc a			;8418
	ld (0d5f9h),a		;8419   ; 0xD5F9 donde esta la bola del 1
	ld (0d5fah),a		;841c   ; 0xD5FA donde esta la bola del 2
	ld (0cc76h),a		;841f   ; 0xCC76 donde esta la bola: 1 el tee, 2 rough, 3 bunker, 4 agua, 5 fuera, 7 green, 8 dentro
	ld a,(0c0edh)		;8422   ; 0xC0ED el hoyo, de 0 a 17
	inc a			;8425
	ld (0c0edh),a		;8426   ; 0xC0ED el hoyo, de 0 a 17
	ld a,001h		;8429   ; banco 1
	call pon_banco		;842b   ; a
	ld a,(0d07bh)		;842e   ; en un torneo, los demas golfistas avanzan
	cp 002h		;8431   ; ¿un torneo?
	jr c,hoyo_siguiente_843C		;8433
	ld a,(0d327h)		;8435   ; 0xD327 en el desempate
	and a			;8438   ; ¿no hay desempate?
	call z,0400fh		;8439   ; b01 e_avanza_torneo: los demas golfistas juegan un hoyo mas
hoyo_siguiente_843C:
	call viento_del_hoyo		;843c   ; el rumbo y la fuerza, al azar. Mas fuerte cuanto mas alto es el nivel
	call quita_las_dos_bolas		;843f   ; el campo corre hasta el hoyo siguiente
	call corre_al_hoyo_siguiente		;8442   ; sube hasta el borde y entra en el que viene
	call bolas_al_tee		;8445   ; las dos
	ld a,(0d0b3h)		;8448   ; 0xD0B3 quien gano el ultimo hoyo
	ld (0c0ddh),a		;844b   ; 0xC0DD a quien le toca: 0 o 1
	ld a,(0c0edh)		;844e   ; 0xC0ED el hoyo, de 0 a 17
	cp 012h		;8451   ; 18: se acabo el dia
	jp c,turno_cuenta		;8453   ; un golpe mas, y a jugar
	ld a,(0d07bh)		;8456   ; 0xD07B juego: 0 por golpes, 1 por hoyos, 2 a 5 torneo de 1 a 4 dias
	and a			;8459   ; ¿por golpes?
	jr z,dia_acabado		;845a   ; los 18, o ya no se puede empatar
	dec a			;845c   ; por hoyos y empatados: desempate
	jr nz,dia_acabado		;845d   ; los 18, o ya no se puede empatar
	ld hl,0d5f5h		;845f   ; 0xD5F5 lo del 1 contra el par, o sus hoyos
	ld a,(hl)			;8462
	inc hl			;8463
	cp (hl)			;8464
	jr nz,dia_acabado		;8465   ; los 18, o ya no se puede empatar
desempate:		; PLAY OFF, desde el hoyo 16
	ld hl,0d327h		;8467   ; 0xD327 en el desempate
	ld a,(hl)			;846a
	and a			;846b
	jr nz,desempate_8486		;846c
	call pinta_marcador		;846e   ; los puntos, los golpes y el viento
	ld (hl),001h		;8471
	ld a,00fh		;8473   ; letrero 15
	call letrero_del_golpe		;8475   ; a
	ld hl,00000h		;8478
	ld (0d5f5h),hl		;847b   ; 0xD5F5 lo del 1 contra el par, o sus hoyos
	ld (0d5f7h),hl		;847e   ; un rato
	ld b,0ffh		;8481   ; 255 cuadros
	call espera_b		;8483   ; b cuadros
desempate_8486:
	ld a,00fh		;8486
	ld (0c0edh),a		;8488   ; el hoyo 16
	call carga_hoyo		;848b   ; el mapa del hoyo, el del green y donde estan el agujero y el tee
	call pinta_campo_entero		;848e   ; desde arriba, sin correr
	call pinta_marcador		;8491   ; los puntos, los golpes y el viento
	call pon_bandera		;8494   ; la del agujero, en el hoyo o en el green
	call bolas_al_tee		;8497   ; las dos
	jp turno_cuenta		;849a   ; un golpe mas, y a jugar
dia_acabado:		; Los 18, o ya no se puede empatar
	call pinta_marcador		;849d   ; los puntos, los golpes y el viento
	ld a,(0d07bh)		;84a0   ; 0xD07B juego: 0 por golpes, 1 por hoyos, 2 a 5 torneo de 1 a 4 dias
	sub 002h		;84a3
	jr c,dia_acabado_84C4		;84a5
	ld b,a			;84a7
	ld a,(0d326h)		;84a8   ; 0xD326 el dia del torneo
	cp b			;84ab
	jr c,dia_acabado_84C4		;84ac
	ld a,001h		;84ae   ; banco 1
	call pon_banco		;84b0   ; a
	ld a,(0d327h)		;84b3   ; 0xD327 en el desempate
	push af			;84b6
	call 04015h		;84b7   ; b01 e_quien_gana: si hay empate en cabeza
	pop af			;84ba   ; en el torneo: hay empate en cabeza?
	ld b,a			;84bb
	ld hl,0d327h		;84bc   ; 0xD327 en el desempate
	ld a,(hl)			;84bf
	and a			;84c0
	ld (hl),b			;84c1
	jr nz,desempate		;84c2   ; PLAY OFF, desde el hoyo 16
dia_acabado_84C4:
	ld a,00eh		;84c4   ; letrero 14
	call letrero_del_golpe		;84c6   ; HOLE OUT
	ld a,003h		;84c9   ; pista 3
	call suena		;84cb   ; a
	ld b,0f0h		;84ce   ; la musica de fin de dia
	call espera_b		;84d0   ; b cuadros
	xor a			;84d3
	call suena		;84d4   ; a
	ld a,(0d07bh)		;84d7   ; 0xD07B juego: 0 por golpes, 1 por hoyos, 2 a 5 torneo de 1 a 4 dias
	and a			;84da   ; ¿por golpes?
	jp z,otro_dia_8597		;84db
	ld a,(0d326h)		;84de   ; 0xD326 el dia del torneo
	cp 003h		;84e1   ; ¿el cuarto dia?
	jr nz,dia_acabado_corte		;84e3   ; pasa el corte?
	ld a,(0d327h)		;84e5   ; 0xD327 en el desempate
	and a			;84e8   ; ¿no hay desempate?
	call z,ensena_resultados		;84e9   ; la tarjeta, y en un torneo la clasificacion
	ld a,013h		;84ec   ; la cuenta de fin de dia
	ld (0c0edh),a		;84ee   ; 0xC0ED el hoyo, de 0 a 17
	ld a,001h		;84f1   ; banco 1
	call pon_banco		;84f3   ; a
	call 0400fh		;84f6   ; b01 e_avanza_torneo: los demas golfistas juegan un hoyo mas
	ld a,012h		;84f9   ; ya van los 18
	ld (0c0edh),a		;84fb   ; 0xC0ED el hoyo, de 0 a 17
	jp torneo_acabado		;84fe   ; hay campeon?
dia_acabado_corte:		; Pasa el corte?
	ld a,(0d327h)		;8501   ; 0xD327 en el desempate
	and a			;8504   ; ¿no hay desempate?
	jp nz,a_la_portada		;8505   ; se acabo la partida
	ld a,(0d07bh)		;8508   ; 0xD07B juego: 0 por golpes, 1 por hoyos, 2 a 5 torneo de 1 a 4 dias
	cp 003h		;850b   ; ¿un torneo de dos dias o mas?
	jp c,otro_dia_8597		;850d
	ld a,(0d326h)		;8510   ; 0xD326 el dia del torneo
	cp 001h		;8513   ; ¿el segundo dia?
	jr nz,otro_dia		;8515   ; NEXT DAY
	ld a,(0d07bh)		;8517   ; 0xD07B juego: 0 por golpes, 1 por hoyos, 2 a 5 torneo de 1 a 4 dias
	cp 003h		;851a   ; ¿un torneo de dos dias o mas?
	jr z,otro_dia_8597		;851c
	ld a,001h		;851e   ; banco 1
	call pon_banco		;8520   ; a
	xor a			;8523
	ld (0d324h),a		;8524   ; 0xD324 quien ha pasado el corte
	ld a,(0c0ddh)		;8527   ; a los dos dias, solo pasan los 50 primeros
	ld b,a			;852a
	push bc			;852b
	xor a			;852c   ; juega el 1
	ld (0c0ddh),a		;852d   ; 0xC0DD a quien le toca: 0 o 1
	call 04012h		;8530   ; b01 e_puesto: a = en que puesto va el que juega
	cp 032h		;8533   ; esta entre los 50?
	jr nc,dia_acabado_corte_853C		;8535
	ld a,001h		;8537
	ld (0d324h),a		;8539   ; 0xD324 quien ha pasado el corte
dia_acabado_corte_853C:
	ld a,(0d31fh)		;853c   ; 0xD31F contra el ordenador
	and a			;853f   ; ¿sin ordenador?
	jr nz,corte_visto		;8540   ; si no lo ha pasado nadie, se acabo
	inc a			;8542
	ld (0c0ddh),a		;8543   ; 0xC0DD a quien le toca: 0 o 1
	call 04012h		;8546   ; b01 e_puesto: a = en que puesto va el que juega
	cp 032h		;8549
	jr nc,corte_visto		;854b   ; si no lo ha pasado nadie, se acabo
	ld a,(0d324h)		;854d   ; 0xD324 quien ha pasado el corte
	add a,002h		;8550
	ld (0d324h),a		;8552   ; 0xD324 quien ha pasado el corte
corte_visto:		; Si no lo ha pasado nadie, se acabo
	pop bc			;8555
	ld a,b			;8556
	ld (0c0ddh),a		;8557   ; 0xC0DD a quien le toca: 0 o 1
	ld a,(0d324h)		;855a   ; 0xD324 quien ha pasado el corte
	and a			;855d
	jr z,otro_dia_8597		;855e
otro_dia:		; NEXT DAY
	ld hl,(0fc9eh)		;8560   ; 0xFC9E JIFFY, de semilla del azar
	ld (0d31ah),hl		;8563   ; 0xD31A el azar
	ld a,013h		;8566   ; la cuenta de fin de dia
	ld (0c0edh),a		;8568   ; 0xC0ED el hoyo, de 0 a 17
	call 0400fh		;856b   ; b01 e_avanza_torneo: los demas golfistas juegan un hoyo mas
	ld a,012h		;856e   ; ya van los 18
	ld (0c0edh),a		;8570   ; 0xC0ED el hoyo, de 0 a 17
	ld a,(0d07bh)		;8573   ; 0xD07B juego: 0 por golpes, 1 por hoyos, 2 a 5 torneo de 1 a 4 dias
	sub 002h		;8576
	ld hl,0d326h		;8578   ; 0xD326 el dia del torneo
	cp (hl)			;857b
	jr z,otro_dia_8597		;857c
	inc (hl)			;857e
	ld a,(0d07ch)		;857f   ; 0xD07C campo: 0 EAST, 1 WEST
	xor 001h		;8582
	ld (0d07ch),a		;8584   ; el otro campo
	call pinta_marcador		;8587   ; los puntos, los golpes y el viento
	ld a,010h		;858a   ; letrero 16
	call letrero_del_golpe		;858c   ; a
	ld b,0ffh		;858f   ; 255 cuadros
	call espera_b		;8591   ; b cuadros
	jp dia_de_juego		;8594   ; 18 hoyos
otro_dia_8597:
	call ensena_resultados		;8597   ; la tarjeta, y en un torneo la clasificacion
	jr a_la_portada		;859a   ; se acabo la partida
torneo_acabado:		; Hay campeon?
	ld a,(0d0b3h)		;859c   ; 0xD0B3 quien gano el ultimo hoyo
	inc a			;859f
	jr z,a_la_portada		;85a0   ; se acabo la partida
	dec a			;85a2
	jr z,felicita		;85a3   ; CONGRATULATIONS, y hasta que se pulse
	ld a,(0d31fh)		;85a5   ; ha ganado el ordenador: sin felicitacion
	and a			;85a8   ; ¿sin ordenador?
	jr nz,a_la_portada		;85a9   ; se acabo la partida
felicita:		; CONGRATULATIONS, y hasta que se pulse
	call carga_hoja_de_portada		;85ab   ; el rotulo y el final
	call pantalla_lisa		;85ae   ; todo de un color, con la raya de los lados
	ld a,002h		;85b1   ; banco 2
	call pon_banco		;85b3   ; a
	xor a			;85b6   ; la hoja del campo
	ld (0cc3ah),a		;85b7   ; 0xCC3A de que hoja salen las casillas: 0 el campo, 1 la golfista, 2 el marcador, 3 las letras
	call 04003h		;85ba   ; b02 e_felicita
felicita_85BD:
	call mando		;85bd   ; a
	cp 0ffh		;85c0   ; ¿el boton?
	jr nz,felicita_85BD		;85c2
	call espera_a_soltar		;85c4   ; hasta que no se pulse nada
	xor a			;85c7
	call suena		;85c8   ; a
a_la_portada:		; Se acabo la partida
	call carga_hoja_del_campo		;85cb   ; la de EAST o la de WEST
	ld a,001h		;85ce   ; la demostracion
	ld (0d329h),a		;85d0   ; 0xD329 si es la demostracion
	jp otra_partida		;85d3   ; todo a cero, y a la portada
apunta_golpes:		; Los del hoyo, en la tabla de los dias
	xor a			;85d6   ; presentar el hoyo
	ld (0d328h),a		;85d7   ; 0xD328 en que paso del golpe se esta
	ld hl,0c001h		;85da   ; 0xC001 golpes del 1: cuatro dias de 18 hoyos
	ld a,(0d326h)		;85dd   ; 0xD326 el dia del torneo
	rlca			;85e0   ; el dia, por 18
	ld b,a			;85e1
	rlca			;85e2   ; x2
	rlca			;85e3   ; x4
	rlca			;85e4   ; x8
	add a,b			;85e5
	ld b,000h		;85e6
	ld c,a			;85e8
	add hl,bc			;85e9
	ld a,(0c0edh)		;85ea   ; 0xC0ED el hoyo, de 0 a 17
	ld c,a			;85ed
	add hl,bc			;85ee
	ld a,(0c0dah)		;85ef   ; 0xC0DA golpes del 1 en este hoyo
	ld (hl),a			;85f2
	ld c,048h		;85f3
	add hl,bc			;85f5   ; el del 2, 72 mas alla
	ld a,(0c0dbh)		;85f6   ; 0xC0DB golpes del 2 en este hoyo
	ld (hl),a			;85f9
	ret			;85fa

; ----------------------------------------------------------------------
; ===== LA DEMOSTRACION =====
; ----------------------------------------------------------------------
demostracion:		; Ensena los hoyos de un campo, uno tras otro. La vez siguiente, el otro campo
	xor a			;85fb
	ld (0c0edh),a		;85fc   ; 0xC0ED el hoyo, de 0 a 17
	ld (0d328h),a		;85ff   ; 0xD328 en que paso del golpe se esta
	ld (0c0e4h),a		;8602   ; 0xC0E4 si se ve el green de cerca
	ld (0c0dah),a		;8605   ; 0xC0DA golpes del 1 en este hoyo
	ld (0d5f5h),a		;8608   ; 0xD5F5 lo del 1 contra el par, o sus hoyos
	ld (0d5f6h),a		;860b   ; 0xD5F6 lo del 1 contra el par, el signo
	ld (0c0dch),a		;860e   ; 0xC0DC jugadores y nivel: el bit 0, dos jugadores; el resto, el nivel
	ld (0c0ddh),a		;8611   ; 0xC0DD a quien le toca: 0 o 1
	ld a,(0d682h)		;8614   ; 0xD682 que campo toca en la demostracion
	ld (0d07ch),a		;8617   ; 0xD07C campo: 0 EAST, 1 WEST
	and a			;861a   ; ¿EAST?
	ld a,001h		;861b
	ld (0d682h),a		;861d   ; 0xD682 que campo toca en la demostracion
	jr z,demostracion_8626		;8620
	xor a			;8622
	ld (0d682h),a		;8623   ; 0xD682 que campo toca en la demostracion
demostracion_8626:
	call carga_hoja_del_campo		;8626   ; la de EAST o la de WEST
	call carga_hoyo		;8629   ; el mapa del hoyo, el del green y donde estan el agujero y el tee
	call campo_en_blanco		;862c   ; sube el campo de la memoria y lo deja listo
	ld a,(0d31ah)		;862f   ; 0xD31A el azar
	ld (0d3b2h),a		;8632   ; 0xD3B2 hacia donde va cambiando el viento
	ld (0d3b1h),a		;8635   ; 0xD3B1 el viento: rumbo y fuerza
demostracion_8638:
	call azar		;8638   ; un hoyo
	call apunta		;863b   ; izquierda y derecha giran, arriba y abajo cambian de palo, y el boton
	push af			;863e
	call borra_marcador		;863f   ; 64 x 256 puntos, azules
	pop af			;8642
	jp c,espera_a_soltar		;8643   ; hasta que no se pulse nada
	ld a,(0c0edh)		;8646   ; 0xC0ED el hoyo, de 0 a 17
	inc a			;8649
	ld (0c0edh),a		;864a   ; 0xC0ED el hoyo, de 0 a 17
	ld a,(0d31ah)		;864d   ; otro viento
	ld (0d3b2h),a		;8650   ; 0xD3B2 hacia donde va cambiando el viento
	ld (0d3b1h),a		;8653   ; 0xD3B1 el viento: rumbo y fuerza
	call corre_al_hoyo_siguiente		;8656   ; sube hasta el borde y entra en el que viene
	jr c,demostracion_8671		;8659
	ld a,(0c0edh)		;865b   ; 0xC0ED el hoyo, de 0 a 17
	cp 012h		;865e   ; ¿ya van los 18?
	jr c,demostracion_8638		;8660
	ld b,05ah		;8662   ; 90 cuadros
demostracion_8664:
	call espera_b_o_tecla		;8664   ; pulsado: fuera
	cp 0ffh		;8667
	jr z,demostracion_8671		;8669
	ld a,b			;866b
	dec b			;866c
	and a			;866d
	jr nz,demostracion_8664		;866e
	ret			;8670
demostracion_8671:
	xor a			;8671   ; es una partida
	ld (0d329h),a		;8672   ; 0xD329 si es la demostracion
	jp espera_a_soltar		;8675   ; hasta que no se pulse nada

; ----------------------------------------------------------------------
; ===== LO QUE HACE FALTA PARA UN HOYO =====
; ----------------------------------------------------------------------
prepara_dia:		; Todo a cero, el campo, y en el primer dia, los nombres y los palos
	call primer_palo		;8678   ; el primero que lleva cada uno
	xor a			;867b   ; juega el 1
	ld (0c0ddh),a		;867c   ; 0xC0DD a quien le toca: 0 o 1
	ld (0d0adh),a		;867f   ; 0xD0AD de quien es la ventaja
	ld (0d0b3h),a		;8682   ; 0xD0B3 quien gano el ultimo hoyo
	ld (0c0edh),a		;8685   ; 0xC0ED el hoyo, de 0 a 17
	ld (0c0e4h),a		;8688   ; 0xC0E4 si se ve el green de cerca
	ld (0d328h),a		;868b   ; 0xD328 en que paso del golpe se esta
	ld (0d683h),a		;868e   ; 0xD683 si esta pintada la bola del 1
	ld (0d684h),a		;8691   ; 0xD684 si esta pintada la bola del 2
	ld (0d5f3h),a		;8694   ; 0xD5F3 si esta puesta la marca del efecto
	ld (0d5f2h),a		;8697   ; 0xD5F2 si esta puesta la bandera del 2
	ld (0c0dah),a		;869a   ; 0xC0DA golpes del 1 en este hoyo
	ld (0c0dbh),a		;869d   ; 0xC0DB golpes del 2 en este hoyo
	ld (0d694h),a		;86a0   ; 0xD694 si se acaba de ver el green de cerca
	ld h,a			;86a3
	ld l,a			;86a4
	ld (0d5f5h),hl		;86a5   ; 0xD5F5 lo del 1 contra el par, o sus hoyos
	ld (0d5f7h),hl		;86a8   ; 0xD5F7 lo del 2 contra el par, o sus hoyos
	inc a			;86ab
	ld (0cc76h),a		;86ac   ; 0xCC76 donde esta la bola: 1 el tee, 2 rough, 3 bunker, 4 agua, 5 fuera, 7 green, 8 dentro
	ld (0d5f9h),a		;86af   ; 0xD5F9 donde esta la bola del 1
	ld (0d5fah),a		;86b2   ; 0xD5FA donde esta la bola del 2
	call carga_hoja_del_campo		;86b5   ; la de EAST o la de WEST
	ld a,(0d669h)		;86b8   ; 0xD669 en que hoyo se empieza
	ld (0c0edh),a		;86bb   ; 0xC0ED el hoyo, de 0 a 17
	ld a,(0d326h)		;86be   ; 0xD326 el dia del torneo
	and a			;86c1   ; ¿el primer dia?
	ret nz			;86c2
	ld a,(0d07ch)		;86c3   ; 0xD07C campo: 0 EAST, 1 WEST
	push af			;86c6
	ld c,004h		;86c7
	ld de,0c091h		;86c9   ; 0xC091 el par de los 18 hoyos, cuatro veces
prepara_dia_86CC:
	ld hl,0a636h		;86cc   ; el par de cada hoyo, cuatro veces
	ld a,(0d07ch)		;86cf   ; 0xD07C campo: 0 EAST, 1 WEST
	and a			;86d2   ; ¿EAST?
	ld a,001h		;86d3   ; WEST
	ld (0d07ch),a		;86d5   ; 0xD07C campo: 0 EAST, 1 WEST
	jr z,prepara_dia_86E1		;86d8
	ld hl,0a67eh		;86da   ; el campo contrario, en los dias pares
	xor a			;86dd   ; EAST
	ld (0d07ch),a		;86de   ; 0xD07C campo: 0 EAST, 1 WEST
prepara_dia_86E1:
	ld b,012h		;86e1
prepara_dia_86E3:
	ld a,(hl)			;86e3
	ld (de),a			;86e4
	inc de			;86e5
	inc hl			;86e6
	inc hl			;86e7
	inc hl			;86e8
	inc hl			;86e9
	djnz prepara_dia_86E3		;86ea
	dec c			;86ec
	jr nz,prepara_dia_86CC		;86ed
	pop af			;86ef
	ld (0d07ch),a		;86f0   ; 0xD07C campo: 0 EAST, 1 WEST
	ld a,(0d3b7h)		;86f3   ; 0xD3B7 si se han escrito los nombres
	and a			;86f6
	jr nz,prepara_dia_86FF		;86f7
	ld a,(0d07bh)		;86f9   ; 0xD07B juego: 0 por golpes, 1 por hoyos, 2 a 5 torneo de 1 a 4 dias
	cp 002h		;86fc   ; los nombres y los palos
	ret c			;86fe
prepara_dia_86FF:
	call carga_hoja_de_tablas		;86ff   ; la tarjeta, la clasificacion y los nombres
	ld a,001h		;8702   ; banco 1
	call pon_banco		;8704   ; a
	xor a			;8707   ; la hoja del campo
	ld (0cc3ah),a		;8708   ; 0xCC3A de que hoja salen las casillas: 0 el campo, 1 la golfista, 2 el marcador, 3 las letras
	call 0401bh		;870b   ; b01 e_nombres: los nombres y los palos
	call carga_hoja_del_campo		;870e   ; la de EAST o la de WEST
	ld a,001h		;8711   ; banco 1
	call pon_banco		;8713   ; la pantalla de los nombres
	jp 04009h		;8716   ; reparte el torneo
primer_palo:		; El primero que lleva cada uno
	ld hl,0d5fah		;8719   ; 0xD5FA donde esta la bola del 2
	ld b,0ffh		;871c
	call primer_palo_busca		;871e   ; salta los que no lleva
	ld (0c0deh),a		;8721   ; 0xC0DE el palo del 1
	ld hl,0d60ch		;8724   ; 0xD60C los palos del 2, uno antes
	ld b,0ffh		;8727
	call primer_palo_busca		;8729   ; salta los que no lleva
	ld (0c0dfh),a		;872c   ; 0xC0DF el palo del 2
	ret			;872f
primer_palo_busca:		; Salta los que no lleva
	inc hl			;8730
	inc b			;8731
	ld a,(hl)			;8732
	and a			;8733
	jr z,primer_palo_busca		;8734   ; salta los que no lleva
	ld a,b			;8736
	ret			;8737
carga_hoyo:		; El mapa del hoyo, el del green y donde estan el agujero y el tee
	ld hl,087dbh		;8738
	ld a,(0d07ch)		;873b   ; 0xD07C campo: 0 EAST, 1 WEST
	and a			;873e   ; ¿EAST?
	jr z,carga_hoyo_8744		;873f
	ld hl,08811h		;8741
carga_hoyo_8744:
	ld a,(0c0edh)		;8744   ; 0xC0ED el hoyo, de 0 a 17
	ld c,a			;8747   ; tres bytes por hoyo
	rlca			;8748
	add a,c			;8749
	ld c,a			;874a
	ld b,000h		;874b
	add hl,bc			;874d
	ld a,(hl)			;874e
	ld (0d3b8h),a		;874f   ; 0xD3B8 la forma del green, de 1 a 6
	inc hl			;8752   ; la forma del green
	ld a,(hl)			;8753
	ld (0d687h),a		;8754   ; 0xD687 el green en el hoyo: X
	inc hl			;8757
	ld a,(hl)			;8758
	ld (0d688h),a		;8759   ; 0xD688 el green en el hoyo: Y
	ld bc,0006ah		;875c
	add hl,bc			;875f   ; el tee, 0x6A mas alla
	ld de,0d689h		;8760   ; 0xD689 el tee: X
	ld bc,00003h		;8763
	ldir		;8766   ; copiado
	call azar		;8768   ; el agujero, en uno de cuatro sitios
	ld hl,088b3h		;876b
	ld a,(0d3b8h)		;876e   ; 0xD3B8 la forma del green, de 1 a 6
	dec a			;8771   ; ocho bytes por forma de green
	rlca			;8772   ; x2
	rlca			;8773   ; x4
	rlca			;8774   ; x8
	ld c,a			;8775
	ld b,000h		;8776
	add hl,bc			;8778
	ld a,(0d31ah)		;8779   ; 0xD31A el azar
	and 003h		;877c
	rlca			;877e
	ld c,a			;877f
	add hl,bc			;8780
	ld a,(hl)			;8781
	ld (0d685h),a		;8782   ; 0xD685 el agujero en el green: X
	inc hl			;8785
	ld a,(hl)			;8786
	ld (0d686h),a		;8787   ; 0xD686 el agujero en el green: Y
	ld bc,0002fh		;878a
	add hl,bc			;878d
	ld a,(0d687h)		;878e   ; donde cae ese agujero en el hoyo
	add a,(hl)			;8791
	ld (0d68eh),a		;8792   ; 0xD68E el agujero en el hoyo: X
	inc hl			;8795
	ld a,(0d688h)		;8796   ; 0xD688 el green en el hoyo: Y
	add a,(hl)			;8799
	ld (0d68fh),a		;879a   ; 0xD68F el agujero en el hoyo: Y
	ld a,(0c0edh)		;879d   ; 0xC0ED el hoyo, de 0 a 17
	ld b,a			;87a0
	ld c,006h		;87a1
	push af			;87a3
	ld a,(0d07ch)		;87a4   ; 0xD07C campo: 0 EAST, 1 WEST
	and a			;87a7   ; ¿EAST?
	jr z,carga_hoyo_87AF		;87a8
	ld a,012h		;87aa   ; 18 mas: los de WEST
	add a,b			;87ac
	ld b,a			;87ad
	inc c			;87ae
carga_hoyo_87AF:
	ld a,b			;87af
	ld (0c0edh),a		;87b0   ; 0xC0ED el hoyo, de 0 a 17
	ld a,c			;87b3
	call pon_banco		;87b4   ; el banco 6 o el 7
	call despliega_hoyo		;87b7   ; a 0xC0F6
	xor a			;87ba
	ld (0d66ch),a		;87bb   ; 0xD66C lo que ha corrido el campo hacia abajo
	ld a,(0c0eah)		;87be   ; 0xC0EA si el hoyo es alto (39 filas) o no (27)
	and a			;87c1   ; ¿hoyo corto?
	jr z,carga_hoyo_87C9		;87c2
	ld a,060h		;87c4
	ld (0d66ch),a		;87c6   ; 0xD66C lo que ha corrido el campo hacia abajo
carga_hoyo_87C9:
	ld a,006h		;87c9   ; los greens estan en el 6
	call pon_banco		;87cb   ; a
	call despliega_green		;87ce   ; a 0xD3B9
	ld a,001h		;87d1   ; banco 1
	call pon_banco		;87d3   ; a
	pop af			;87d6
	ld (0c0edh),a		;87d7   ; 0xC0ED el hoyo, de 0 a 17
	ret			;87da

; ----------------------------------------------------------------------
; DATOS t_greens_este: Por hoyo de EAST: la forma del green, de 1 a 6, y donde
;   esta en el hoyo, X e Y
;   0x87db..0x8811  (54 bytes)
DATA_t_greens_este:
	defb 004h,050h,020h,005h,058h,028h,003h,068h,038h,001h,058h,010h,005h,050h,020h,004h	; 87db  .P .X(.h8.X..P .
	defb 020h,038h,006h,070h,020h,002h,050h,020h,003h,038h,030h,006h,030h,030h,003h,058h	; 87eb   8.p .P .80.00.X
	defb 028h,002h,078h,020h,001h,050h,030h,006h,040h,028h,001h,030h,020h,004h,078h,010h	; 87fb  (.x .P0.@(.0 .x.
	defb 002h,038h,030h,005h,060h,018h	; 880b

; ----------------------------------------------------------------------
; DATOS t_greens_oeste: Lo mismo, de WEST
;   0x8811..0x8847  (54 bytes)
DATA_t_greens_oeste:
	defb 002h,018h,020h,004h,010h,040h,002h,030h,030h,001h,030h,020h,003h,070h,018h,006h	; 8811  .. ..@.00.0 .p..
	defb 010h,040h,005h,058h,030h,001h,070h,018h,006h,048h,030h,005h,068h,010h,004h,060h	; 8821  .@.X0.p..H0.h..`
	defb 020h,003h,040h,010h,006h,020h,028h,002h,028h,030h,005h,028h,028h,003h,020h,018h	; 8831   .@.. (.(0.((. .
	defb 004h,060h,030h,001h,020h,018h	; 8841

; ----------------------------------------------------------------------
; DATOS t_tees_este: Donde esta el tee de cada hoyo de EAST: X, y la Y en dos
;   bytes
;   0x8847..0x887d  (54 bytes)
DATA_t_tees_este:
	defb 020h,010h,001h,038h,0a8h,000h,060h,018h,001h,020h,018h,001h,048h,098h,000h,050h	; 8847   ..8..`.. ..H..P
	defb 018h,001h,080h,018h,001h,040h,018h,001h,070h,018h,001h,088h,018h,001h,068h,0a8h	; 8857  .....@..p.....h.
	defb 000h,078h,018h,001h,058h,010h,001h,030h,008h,001h,020h,090h,000h,070h,018h,001h	; 8867  .x..X..0.. ..p..
	defb 038h,018h,001h,038h,0b8h,000h	; 8877

; ----------------------------------------------------------------------
; DATOS t_tees_oeste: Lo mismo, de WEST
;   0x887d..0x88b3  (54 bytes)
DATA_t_tees_oeste:
	defb 028h,018h,001h,010h,018h,001h,008h,008h,001h,060h,098h,000h,068h,018h,001h,050h	; 887d  (........`..h..P
	defb 010h,001h,060h,008h,001h,020h,080h,000h,038h,010h,001h,060h,090h,000h,060h,018h	; 888d  ..`.. ..8..`..`.
	defb 001h,078h,018h,001h,078h,0f8h,000h,070h,000h,001h,060h,010h,001h,018h,0a0h,000h	; 889d  .x..x..p..`.....
	defb 040h,018h,001h,088h,0b8h,000h	; 88ad

; ----------------------------------------------------------------------
; DATOS t_agujeros: Los cuatro sitios en los que puede estar el agujero, en
;   cada forma de green
;   0x88b3..0x88e3  (48 bytes)
DATA_t_agujeros:
	defb 050h,068h,060h,048h,030h,050h,030h,080h,038h,048h,060h,048h,050h,070h,060h,080h	; 88b3  Ph`H0P0.8H`HPp`.
	defb 028h,080h,058h,080h,038h,048h,050h,058h,028h,038h,038h,058h,068h,030h,060h,080h	; 88c3  (.X.8HPX(88Xh0`.
	defb 048h,060h,060h,080h,028h,048h,050h,038h,030h,038h,038h,088h,060h,060h,070h,070h	; 88d3  H``.(HP8088.``pp

; ----------------------------------------------------------------------
; DATOS t_agujeros_en_el_hoyo: Los mismos sitios, vistos en el hoyo entero
;   0x88e3..0x8913  (48 bytes)
DATA_t_agujeros_en_el_hoyo:
	defb 00ah,00bh,00ch,007h,006h,008h,006h,00eh,007h,007h,00ch,007h,00ah,00ch,00ch,00eh	; 88e3  ................
	defb 005h,00eh,00bh,00eh,007h,007h,00ah,009h,005h,005h,007h,009h,00dh,004h,00ch,00eh	; 88f3  ................
	defb 009h,00ah,00ch,00eh,005h,007h,00ah,005h,006h,005h,007h,00fh,00ch,00ah,00eh,00ch	; 8903  ................

; ======================================================================
; CODIGO 0x8913..0x8b22  (527 bytes)
; ======================================================================


mensaje_del_golpe:		; Donde ha quedado, o lo que ha hecho en el hoyo
	call apunta		;8913   ; izquierda y derecha giran, arriba y abajo cambian de palo, y el boton
	ld a,(0c0e4h)		;8916   ; 0xC0E4 si se ve el green de cerca
	and a			;8919   ; ¿se ve el hoyo entero?
	ld a,(0cc76h)		;891a   ; 0xCC76 donde esta la bola: 1 el tee, 2 rough, 3 bunker, 4 agua, 5 fuera, 7 green, 8 dentro
	jp z,mensaje_del_suelo		;891d   ; FAIRWAY, ROUGH, BUNKER, WATER HAZARD u OB
	cp 008h		;8920   ; no ha acabado: el suelo
	jr nz,mensaje_en_el_green		;8922   ; ON y los golpes
	ld c,008h		;8924   ; el sonido del hoyo en uno
	ld b,000h		;8926
	ld hl,0c0dah		;8928   ; 0xC0DA golpes del 1 en este hoyo
	ld a,(0c0ddh)		;892b   ; 0xC0DD a quien le toca: 0 o 1
	and a			;892e   ; un solo golpe: HOLE IN ONE
	jr z,mensaje_del_golpe_8932		;892f
	inc hl			;8931
mensaje_del_golpe_8932:
	ld a,(hl)			;8932
	cp 001h		;8933   ; un golpe?
	jp z,mensaje_pon		;8935   ; lo escribe, espera y suena
	push af			;8938
	ld hl,0a636h		;8939   ; los pares de EAST
	ld a,(0d07ch)		;893c   ; 0xD07C campo: 0 EAST, 1 WEST
	and a			;893f   ; ¿EAST?
	jr z,mensaje_del_golpe_8945		;8940
	ld hl,0a67eh		;8942   ; los de WEST
mensaje_del_golpe_8945:
	ld a,(0c0edh)		;8945   ; 0xC0ED el hoyo, de 0 a 17
	rlca			;8948   ; x2
	rlca			;8949   ; x4
	ld e,a			;894a
	ld d,000h		;894b
	add hl,de			;894d   ; cuatro bytes por hoyo
	ld a,(hl)			;894e
	ld e,a			;894f
	pop af			;8950
	sub e			;8951   ; golpes menos par
	ld c,007h		;8952   ; el sonido del birdie
	jr c,mensaje_del_golpe_896D		;8954
	ld b,004h		;8956   ; PAR
	jr z,mensaje_pon		;8958   ; lo escribe, espera y suena
	inc b			;895a
	ld c,000h		;895b
	cp 001h		;895d   ; par
	jr z,mensaje_pon		;895f   ; lo escribe, espera y suena
	inc b			;8961
	cp 002h		;8962   ; dos por encima
	jr z,mensaje_pon		;8964   ; lo escribe, espera y suena
	inc b			;8966
	cp 003h		;8967   ; tres
	jr z,mensaje_pon		;8969   ; lo escribe, espera y suena
	jr mensaje_quita		;896b   ; y lo borra
mensaje_del_golpe_896D:
	neg		;896d   ; en positivo
	ld b,003h		;896f   ; BIRDIE
	cp 001h		;8971   ; uno por debajo
	jr z,mensaje_pon		;8973   ; birdie
	ld c,008h		;8975   ; el sonido del eagle
	dec b			;8977
	cp 002h		;8978   ; eagle
	jr z,mensaje_pon		;897a   ; lo escribe, espera y suena
	dec b			;897c
	jr mensaje_pon		;897d   ; albatros
mensaje_en_el_green:		; ON y los golpes
	ld a,(0d694h)		;897f   ; 0xD694 si se acaba de ver el green de cerca
	and a			;8982   ; ¿sin poner?
	ret nz			;8983
	ld hl,0c0dah		;8984   ; 0xC0DA golpes del 1 en este hoyo
	ld a,(0c0ddh)		;8987   ; 0xC0DD a quien le toca: 0 o 1
	and a			;898a   ; ¿juega el 1?
	jr z,mensaje_en_el_green_898E		;898b
	inc hl			;898d
mensaje_en_el_green_898E:
	ld a,(hl)			;898e
	push af			;898f
	ld a,008h		;8990   ; letrero 8
	call letrero_del_golpe		;8992   ; a
	pop af			;8995
	ld hl,00e01h		;8996
	call con_scroll		;8999   ; HL
	call pon_dos_cifras		;899c   ; las decenas y las unidades
	jr mensaje_quita		;899f   ; y lo borra
mensaje_del_suelo:		; FAIRWAY, ROUGH, BUNKER, WATER HAZARD u OB
	ld c,000h		;89a1
	ld b,009h		;89a3   ; FAIRWAY
	and a			;89a5
	jr z,mensaje_pon		;89a6   ; lo escribe, espera y suena
	inc b			;89a8
	cp 002h		;89a9   ; rough?
	jr z,mensaje_pon		;89ab   ; lo escribe, espera y suena
	inc b			;89ad
	cp 003h		;89ae   ; arena?
	jr z,mensaje_pon		;89b0   ; lo escribe, espera y suena
	inc b			;89b2
	cp 004h		;89b3   ; agua?
	jr z,mensaje_pon		;89b5   ; lo escribe, espera y suena
	inc b			;89b7
mensaje_pon:		; Lo escribe, espera y suena
	ld a,b			;89b8
	push bc			;89b9
	call letrero_del_golpe		;89ba   ; a
	pop bc			;89bd
	ld b,03ch		;89be   ; un segundo
	call espera_b		;89c0   ; b cuadros
	ld a,c			;89c3
	and a			;89c4
	call nz,suena		;89c5   ; su musiquilla
mensaje_quita:		; Y lo borra
	ld b,080h		;89c8   ; 128 cuadros
	call espera_b		;89ca   ; b cuadros
	jp borra_marcador		;89cd   ; 64 x 256 puntos, azules
un_golpe_mas:		; Suma un golpe al que juega
	ld hl,0c0dah		;89d0   ; 0xC0DA golpes del 1 en este hoyo
	ld a,(0c0ddh)		;89d3   ; 0xC0DD a quien le toca: 0 o 1
	and a			;89d6   ; ¿juega el 1?
	jr z,un_golpe_mas_89DA		;89d7
	inc hl			;89d9
un_golpe_mas_89DA:
	ld a,(hl)			;89da
	inc a			;89db   ; 255 como mucho
	ret z			;89dc
	ld (hl),a			;89dd
	ret			;89de
pantalla_lisa:		; Todo de un color, con la raya de los lados
	call apaga		;89df   ; la pantalla
	xor a			;89e2
	ld (0c0ebh),a		;89e3   ; 0xC0EB la linea que se ve arriba
	ld b,a			;89e6
	ld c,017h		;89e7   ; R#23
	call 00047h		;89e9   ; BIOS WRTVDP - Writes data in the VDP-register | WRTVDP
	ld hl,00000h		;89ec
	ld bc,00100h		;89ef
	exx			;89f2   ; al otro juego de registros
	ld hl,00000h		;89f3
	ld bc,00100h		;89f6
	ld a,002h		;89f9   ; azul
	call rellena		;89fb   ; un rectangulo
	xor a			;89fe   ; la hoja del campo
	ld (0cc3ah),a		;89ff   ; 0xCC3A de que hoja salen las casillas: 0 el campo, 1 la golfista, 2 el marcador, 3 las letras
	ld a,05fh		;8a02   ; la raya del borde
	ld hl,00000h		;8a04
	call columna_de_casillas		;8a07   ; 32 casillas hacia abajo
	ld hl,0001fh		;8a0a
	call columna_de_casillas		;8a0d   ; 32 casillas hacia abajo
	jp enciende		;8a10   ; la pantalla
columna_de_casillas:		; 32 casillas hacia abajo
	ld b,020h		;8a13
columna_de_casillas_8A15:
	call casilla		;8a15   ; a
	inc h			;8a18
	djnz columna_de_casillas_8A15		;8a19
	ret			;8a1b

; ----------------------------------------------------------------------
; ===== EL VIENTO =====
; ----------------------------------------------------------------------
viento_del_hoyo:		; El rumbo y la fuerza, al azar. Mas fuerte cuanto mas alto es el nivel
	call azar		;8a1c   ; once vueltas
	ld b,004h		;8a1f
	ld a,(0c0dch)		;8a21   ; 0xC0DC jugadores y nivel: el bit 0, dos jugadores; el resto, el nivel
	cp 002h		;8a24   ; en AVERAGE, menos de 4
	jr c,viento_del_hoyo_8A2A		;8a26
	ld b,00ch		;8a28   ; y si no, menos de 12
viento_del_hoyo_8A2A:
	ld a,(0d31ah)		;8a2a   ; 0xD31A el azar
	and 00fh		;8a2d
	cp b			;8a2f   ; mas de lo que toca: otra vez
	jr nc,viento_del_hoyo		;8a30   ; el rumbo y la fuerza, al azar. Mas fuerte cuanto mas alto es el nivel
	ld a,(0d31ah)		;8a32   ; 0xD31A el azar
	ld (0d3b2h),a		;8a35   ; 0xD3B2 hacia donde va cambiando el viento
	ld (0d3b1h),a		;8a38   ; 0xD3B1 el viento: rumbo y fuerza
cuesta_del_green:		; Hacia donde cae el green, y cuanto
	call azar		;8a3b   ; once vueltas
	ld a,(0c0dch)		;8a3e   ; 0xC0DC jugadores y nivel: el bit 0, dos jugadores; el resto, el nivel
	cp 002h		;8a41   ; ¿EXPERT o mas?
	ld a,(0d31ah)		;8a43   ; 0xD31A el azar
	jr nc,cuesta_del_green_8A4C		;8a46
	and 0f3h		;8a48   ; de 0 a 3
	jr cuesta_del_green_8A4E		;8a4a   ; en AVERAGE, hasta 3
cuesta_del_green_8A4C:
	and 0f7h		;8a4c   ; de 0 a 7
cuesta_del_green_8A4E:
	ld (0d3b0h),a		;8a4e   ; 0xD3B0 la cuesta del green: hacia donde y cuanta
	and 00fh		;8a51   ; sin cuesta no vale
	jr z,cuesta_del_green		;8a53   ; hacia donde cae el green, y cuanto
	ret			;8a55
cambia_el_viento:		; Cada 180 cuadros, si el azar cae cerca de lo que hay
	push af			;8a56
	ex af,af'			;8a57   ; aparta A
	push af			;8a58
	push hl			;8a59
	push bc			;8a5a
	exx			;8a5b   ; cambia de registros
	push hl			;8a5c
	call azar		;8a5d   ; once vueltas
	ld a,(0d5f4h)		;8a60   ; 0xD5F4 cuadros hasta que cambie el viento
	and a			;8a63
	jr nz,cambia_el_viento_8AB4		;8a64
	ld a,0b4h		;8a66   ; tres segundos
	ld (0d5f4h),a		;8a68   ; 0xD5F4 cuadros hasta que cambie el viento
	ld a,(0d3b1h)		;8a6b   ; 180 cuadros
	push af			;8a6e
	ld a,(0d31ah)		;8a6f   ; 0xD31A el azar
	and 0f0h		;8a72   ; el rumbo, en los cuatro bits altos
	ld b,a			;8a74
	ld a,(0d31ah)		;8a75   ; 0xD31A el azar
	and 00fh		;8a78   ; y la fuerza, en los bajos
	ld c,a			;8a7a
	ld a,(0d3b2h)		;8a7b   ; 0xD3B2 hacia donde va cambiando el viento
	and 0f0h		;8a7e   ; lo que cambia el rumbo
	sub b			;8a80
	jr nc,cambia_el_viento_8A85		;8a81
	neg		;8a83   ; en positivo
cambia_el_viento_8A85:
	cp 020h		;8a85   ; dos de dieciseis, como mucho
	jr nc,cambia_el_viento_8A92		;8a87
	ld a,(0d3b1h)		;8a89   ; 0xD3B1 el viento: rumbo y fuerza
	and 00fh		;8a8c
	or b			;8a8e
	ld (0d3b1h),a		;8a8f   ; 0xD3B1 el viento: rumbo y fuerza
cambia_el_viento_8A92:
	ld a,(0d3b2h)		;8a92   ; 0xD3B2 hacia donde va cambiando el viento
	and 00fh		;8a95
	sub c			;8a97
	jr nc,cambia_el_viento_8A9C		;8a98
	neg		;8a9a   ; en positivo
cambia_el_viento_8A9C:
	cp 004h		;8a9c   ; y la fuerza, menos de 4
	ld a,(0d3b1h)		;8a9e   ; 0xD3B1 el viento: rumbo y fuerza
	jr nc,cambia_el_viento_8AA9		;8aa1
	and 0f0h		;8aa3   ; se queda con el rumbo
	or c			;8aa5
	ld (0d3b1h),a		;8aa6   ; 0xD3B1 el viento: rumbo y fuerza
cambia_el_viento_8AA9:
	ld b,a			;8aa9
	pop af			;8aaa
	cp b			;8aab   ; no ha cambiado?
	ld a,002h		;8aac   ; la del marcador
	ld (0cc3ah),a		;8aae   ; 0xCC3A de que hoja salen las casillas: 0 el campo, 1 la golfista, 2 el marcador, 3 las letras
	call nz,pinta_viento_flecha		;8ab1   ; cuatro casillas, segun el rumbo
cambia_el_viento_8AB4:
	pop hl			;8ab4
	exx			;8ab5   ; cambia de registros
	pop bc			;8ab6
	pop hl			;8ab7
	pop af			;8ab8
	ex af,af'			;8ab9   ; aparta A
	pop af			;8aba
	ret			;8abb
pon_dos_cifras:		; Las decenas y las unidades
	push bc			;8abc
	push af			;8abd
	ld a,(0cc3ah)		;8abe   ; 0xCC3A de que hoja salen las casillas: 0 el campo, 1 la golfista, 2 el marcador, 3 las letras
	ld b,a			;8ac1
	ld a,002h		;8ac2   ; la del marcador
	ld (0cc3ah),a		;8ac4   ; 0xCC3A de que hoja salen las casillas: 0 el campo, 1 la golfista, 2 el marcador, 3 las letras
	pop af			;8ac7
	push bc			;8ac8
	push hl			;8ac9
	push af			;8aca
	cp 064h		;8acb   ; caben dos cifras?
	jr c,pon_dos_cifras_8AD5		;8acd
	ld b,009h		;8acf
	ld a,0ffh		;8ad1   ; 99
	jr pon_dos_cifras_8ADE		;8ad3
pon_dos_cifras_8AD5:
	ld b,000h		;8ad5   ; divide restando 10
pon_dos_cifras_8AD7:
	sub 00ah		;8ad7
	jr c,pon_dos_cifras_8ADE		;8ad9
	inc b			;8adb
	jr pon_dos_cifras_8AD7		;8adc
pon_dos_cifras_8ADE:
	add a,00ah		;8ade
	ld c,a			;8ae0
	ld a,0e0h		;8ae1   ; la casilla del 0
	add a,b			;8ae3
	cp 0e0h		;8ae4
	jr nz,pon_dos_cifras_8AEA		;8ae6
	ld a,09fh		;8ae8   ; sin el cero de delante
pon_dos_cifras_8AEA:
	call casilla		;8aea   ; a
	inc l			;8aed
	ld a,0e0h		;8aee   ; casilla 0xE0
	add a,c			;8af0
	call casilla		;8af1   ; a
	pop af			;8af4
	pop hl			;8af5
	pop bc			;8af6
	push af			;8af7
	ld a,b			;8af8
	ld (0cc3ah),a		;8af9   ; 0xCC3A de que hoja salen las casillas: 0 el campo, 1 la golfista, 2 el marcador, 3 las letras
	pop af			;8afc
	pop bc			;8afd
	ret			;8afe

; ----------------------------------------------------------------------
; ===== LOS LETREROS =====
; ----------------------------------------------------------------------
letrero_del_golpe:		; A: cual. ALBATROSS, EAGLE, BIRDIE...
	push af			;8aff
	ld hl,08b22h		;8b00
	rlca			;8b03
	ld e,a			;8b04
	ld d,000h		;8b05
	add hl,de			;8b07
	ld e,(hl)			;8b08
	inc hl			;8b09
	ld d,(hl)			;8b0a
	ld hl,00e01h		;8b0b   ; fila 14, columna 1
	call letrero		;8b0e   ; DE
	pop af			;8b11
	cp 006h		;8b12   ; DOUBLE y TRIPLE llevan debajo BOGEY
	jr z,letrero_del_golpe_8B19		;8b14
	cp 007h		;8b16
	ret nz			;8b18
letrero_del_golpe_8B19:
	ld de,08b75h		;8b19
	ld hl,00f01h		;8b1c   ; una linea mas abajo
	jp letrero		;8b1f   ; DE

; ----------------------------------------------------------------------
; DATOS t_letreros: Donde esta cada uno de los 17
;   0x8b22..0x8b44  (34 bytes)
DATA_t_letreros:
	defb 044h,08bh,051h,08bh,05fh,08bh,067h,08bh,06fh,08bh,075h,08bh,07dh,08bh,085h,08bh	; 8b22  D.Q._.g.o.u.}...
	defb 08dh,08bh,093h,08bh,09ch,08bh,0a4h,08bh,0ach,08bh,0bch,08bh,0c2h,08bh,0cfh,08bh	; 8b32  ................
	defb 0dch,08bh	; 8b42

; ----------------------------------------------------------------------
; DATOS x_letreros: HOLE IN ONE, ALBATROSS, EAGLE, BIRDIE, PAR, BOGEY, DOUBLE,
;   TRIPLE, ON, FAIRWAY, ROUGH, BUNKER, WATER HAZARD, OB, HOLE OUT, PLAY OFF y
;   NEXT DAY
;   0x8b44..0x8be9  (165 bytes)
DATA_x_letreros:
	defb 048h,04fh,04ch,045h,00ah,09fh,049h,04eh,09fh,04fh,04eh,045h,0ffh,09fh,041h,04ch	; 8b44  HOLE..IN.ONE..AL
	defb 042h,041h,00ah,09fh,09fh,054h,052h,04fh,053h,053h,0ffh,09fh,09fh,045h,041h,047h	; 8b54  BA...TROSS...EAG
	defb 04ch,045h,0ffh,09fh,042h,049h,052h,044h,049h,045h,0ffh,09fh,09fh,050h,041h,052h	; 8b64  LE..BIRDIE...PAR
	defb 0ffh,09fh,09fh,042h,04fh,047h,045h,059h,0ffh,09fh,044h,04fh,055h,042h,04ch,045h	; 8b74  ...BOGEY..DOUBLE
	defb 0ffh,09fh,054h,052h,049h,050h,04ch,045h,0ffh,09fh,09fh,09fh,04fh,04eh,0ffh,09fh	; 8b84  ..TRIPLE....ON..
	defb 046h,041h,049h,052h,057h,041h,059h,0ffh,09fh,09fh,052h,04fh,055h,047h,048h,0ffh	; 8b94  FAIRWAY...ROUGH.
	defb 09fh,042h,055h,04eh,04bh,045h,052h,0ffh,09fh,057h,041h,054h,045h,052h,00ah,09fh	; 8ba4  .BUNKER..WATER..
	defb 09fh,048h,041h,05ah,041h,052h,044h,0ffh,09fh,09fh,09fh,04fh,042h,0ffh,09fh,048h	; 8bb4  .HAZARD....OB..H
	defb 04fh,04ch,045h,00ah,09fh,09fh,09fh,04fh,055h,054h,0ffh,09fh,050h,04ch,041h,059h	; 8bc4  OLE....OUT..PLAY
	defb 00ah,09fh,09fh,09fh,04fh,046h,046h,0ffh,09fh,04eh,045h,058h,054h,00ah,09fh,09fh	; 8bd4  ....OFF..NEXT...
	defb 09fh,044h,041h,059h,0ffh	; 8be4

; ----------------------------------------------------------------------
; DATOS x_wait: WAIT, mientras se cargan los dibujos
;   0x8be9..0x8bee  (5 bytes)
DATA_x_wait:
	defb 057h,041h,049h,054h,0ffh	; 8be9

; ----------------------------------------------------------------------
; DATOS x_momoko: MOMOKO: sale en vez de WAIT con la barra, HOME, INS y DEL
;   pulsadas al encender
;   0x8bee..0x8bf5  (7 bytes)
DATA_x_momoko:
	defb 04dh,04fh,04dh,04fh,04bh,04fh,0ffh	; 8bee

; ======================================================================
; CODIGO 0x8bf5..0x9134  (1343 bytes)
; ======================================================================


letrero:		; DE: el texto, hasta un FF. Un 0A baja de linea y un 9F es un blanco
	ld a,(0cc3ah)		;8bf5   ; 0xCC3A de que hoja salen las casillas: 0 el campo, 1 la golfista, 2 el marcador, 3 las letras
	push af			;8bf8
	ld a,003h		;8bf9   ; la de las letras
	ld (0cc3ah),a		;8bfb   ; 0xCC3A de que hoja salen las casillas: 0 el campo, 1 la golfista, 2 el marcador, 3 las letras
	call con_scroll		;8bfe   ; HL
letrero_linea:		; Apunta donde empieza la linea
	push hl			;8c01
letrero_letra:		; Una letra, o lo que mande
	ld a,(de)			;8c02
	inc de			;8c03
	cp 0ffh		;8c04   ; el final
	jr z,letrero_letra_8C1A		;8c06
	cp 00ah		;8c08   ; otra linea
	jr z,letrero_letra_8C16		;8c0a
	cp 09fh		;8c0c   ; un blanco
	jr z,letrero_letra_8C20		;8c0e
	call casilla		;8c10   ; a
	inc l			;8c13
	jr letrero_letra		;8c14   ; una letra, o lo que mande
letrero_letra_8C16:
	pop hl			;8c16
	inc h			;8c17
	jr letrero_linea		;8c18   ; apunta donde empieza la linea
letrero_letra_8C1A:
	pop hl			;8c1a
	pop af			;8c1b   ; la hoja que habia
	ld (0cc3ah),a		;8c1c   ; 0xCC3A de que hoja salen las casillas: 0 el campo, 1 la golfista, 2 el marcador, 3 las letras
	ret			;8c1f
letrero_letra_8C20:
	push af			;8c20
	ld a,002h		;8c21   ; casilla 0x02
	ld (0cc3ah),a		;8c23   ; 0xCC3A de que hoja salen las casillas: 0 el campo, 1 la golfista, 2 el marcador, 3 las letras
	pop af			;8c26
	call casilla		;8c27   ; a
	ld a,003h		;8c2a   ; la de las letras
	ld (0cc3ah),a		;8c2c   ; 0xCC3A de que hoja salen las casillas: 0 el campo, 1 la golfista, 2 el marcador, 3 las letras
	inc l			;8c2f
	jr letrero_letra		;8c30   ; una letra, o lo que mande

; ----------------------------------------------------------------------
; ===== LAS BOLAS, LA MIRA Y LA BANDERA: DIBUJOS SUELTOS =====
; ----------------------------------------------------------------------
pon_bola:		; En L y H. A: lo alta que va, que la hace mas grande. Guarda antes lo que hay debajo
	push hl			;8c32
	push de			;8c33
	push bc			;8c34
	push af			;8c35
	ld b,a			;8c36
	push bc			;8c37
	ld bc,(0c0dah)		;8c38   ; nadie ha golpeado aun?
	ld a,b			;8c3c
	or c			;8c3d
	pop bc			;8c3e
	jp z,pon_bola_8CF5		;8c3f
	ld a,(0c0ddh)		;8c42   ; 0xC0DD a quien le toca: 0 o 1
	and a			;8c45   ; ¿juega el 1?
	jr z,pon_bola_8C56		;8c46
	ld a,(0d07bh)		;8c48   ; 0xD07B juego: 0 por golpes, 1 por hoyos, 2 a 5 torneo de 1 a 4 dias
	and a			;8c4b   ; ¿por golpes?
	jr nz,pon_bola_8C56		;8c4c
	ld a,(0c0dch)		;8c4e   ; 0xC0DC jugadores y nivel: el bit 0, dos jugadores; el resto, el nivel
	bit 0,a		;8c51
	jp z,pon_bola_8CE4		;8c53
pon_bola_8C56:
	call con_scroll_y		;8c56   ; lo mismo, con la Y en puntos
	ex de,hl			;8c59
	ld a,d			;8c5a
	add a,01eh		;8c5b   ; el corte, 30 lineas por debajo
	ld (0d09dh),a		;8c5d   ; 0xD09D linea en la que se corta la pantalla
	ld a,b			;8c60
	call con_scroll_y		;8c61   ; lo mismo, con la Y en puntos
	call se_ve_la_linea		;8c64   ; fuera de lo que se ve
	jr c,pon_bola_8CE4		;8c67
	push af			;8c69
	push de			;8c6a
	push hl			;8c6b
	call pon_linea_de_corte		;8c6c   ; por debajo de la bola, si cabe
	di			;8c6f
	ld a,(0f3dfh)		;8c70   ; 0xF3DF copia de R#0
	set 4,a		;8c73   ; la interrupcion de linea
	ld (0f3dfh),a		;8c75   ; 0xF3DF copia de R#0
	ld e,000h		;8c78   ; R#0
	call escribe_reg		;8c7a   ; r#E = A
	ei			;8c7d
	ld a,001h		;8c7e   ; corta la pantalla por debajo de la bola, para que no parpadee
	ld (0dd44h),a		;8c80   ; 0xDD44 si se corta la pantalla
	call espera_linea		;8c83   ; hasta que el haz pase por la linea del corte
	call quita_bola		;8c86   ; quita la de antes
	pop hl			;8c89
	ld (0cc3bh),hl		;8c8a   ; 0xCC3B X del dibujo suelto
	ld a,(0c0ddh)		;8c8d   ; 0xC0DD a quien le toca: 0 o 1
	and a			;8c90   ; ¿juega el 1?
	jr nz,pon_bola_8C9B		;8c91
	ld (0d32ah),hl		;8c93   ; 0xD32A donde esta pintada la bola del 1
	ld hl,00000h		;8c96
	jr pon_bola_8CA1		;8c99
pon_bola_8C9B:
	ld (0d692h),hl		;8c9b   ; 0xD692 donde esta pintada la bola del 2
	ld hl,00028h		;8c9e   ; el fondo de la del 2 se guarda aqui
pon_bola_8CA1:
	ld (0d330h),hl		;8ca1   ; 0xD330 donde se guarda el fondo
	ld a,068h		;8ca4   ; dibujo 0x68
	call tapa_y_dibujo		;8ca6   ; guarda lo que hay debajo y pinta encima
	ld a,(0c0ddh)		;8ca9   ; 0xC0DD a quien le toca: 0 o 1
	and a			;8cac   ; y la guarda
	ld a,0ffh		;8cad
	jr nz,pon_bola_8CBD		;8caf
	ld (0d683h),a		;8cb1   ; 0xD683 si esta pintada la bola del 1
	ld c,060h		;8cb4   ; el dibujo de la bola del 1
	ld b,008h		;8cb6   ; y donde se guarda lo que tapa
	ld de,0d32ch		;8cb8   ; 0xD32C sitio de la bola del 1
	jr pon_bola_8CC7		;8cbb
pon_bola_8CBD:
	ld (0d684h),a		;8cbd   ; 0xD684 si esta pintada la bola del 2
	ld c,064h		;8cc0   ; el de la bola del 2
	ld b,010h		;8cc2
	ld de,0d32eh		;8cc4   ; 0xD32E sitio de la bola del 2
pon_bola_8CC7:
	xor a			;8cc7   ; la bola del 1 es blanca y la del 2, de otro color
	ld (0d331h),a		;8cc8   ; 0xD331 donde se guarda el fondo, el byte alto
	ld a,b			;8ccb
	ld (0d330h),a		;8ccc   ; 0xD330 donde se guarda el fondo
	pop hl			;8ccf
	ld (0cc3bh),hl		;8cd0   ; 0xCC3B X del dibujo suelto
	ld a,l			;8cd3
	ld (de),a			;8cd4
	inc de			;8cd5
	ld a,h			;8cd6
	ld (de),a			;8cd7
	pop af			;8cd8
	and a			;8cd9
	jr z,pon_bola_8CE0		;8cda
pon_bola_8CDC:
	inc c			;8cdc
	dec a			;8cdd
	jr nz,pon_bola_8CDC		;8cde
pon_bola_8CE0:
	ld a,c			;8ce0
	call tapa_y_dibujo		;8ce1   ; guarda lo que hay debajo y pinta encima
pon_bola_8CE4:
	xor a			;8ce4   ; sin corte
	ld (0dd44h),a		;8ce5   ; 0xDD44 si se corta la pantalla
	ld a,(0f3dfh)		;8ce8   ; 0xF3DF copia de R#0
	res 4,a		;8ceb   ; ya no: la interrupcion de linea
	ld (0f3dfh),a		;8ced   ; 0xF3DF copia de R#0
	ld e,000h		;8cf0   ; R#0
	call escribe_reg		;8cf2   ; r#E = A
pon_bola_8CF5:
	pop af			;8cf5
	pop bc			;8cf6
	pop de			;8cf7
	pop hl			;8cf8
	ret			;8cf9
quita_bola:		; Devuelve lo que habia debajo
	ld de,0d32ch		;8cfa   ; 0xD32C sitio de la bola del 1
	ld a,(0c0ddh)		;8cfd   ; 0xC0DD a quien le toca: 0 o 1
	and a			;8d00   ; ¿juega el 1?
	jr nz,quita_bola_8D10		;8d01
	ld a,(0d683h)		;8d03   ; 0xD683 si esta pintada la bola del 1
	and a			;8d06   ; ¿sin poner?
	ret z			;8d07
	xor a			;8d08   ; sin poner
	ld (0d683h),a		;8d09   ; 0xD683 si esta pintada la bola del 1
	ld b,008h		;8d0c
	jr quita_bola_ya		;8d0e   ; la del que se diga
quita_bola_8D10:
	ld a,(0d07bh)		;8d10   ; 0xD07B juego: 0 por golpes, 1 por hoyos, 2 a 5 torneo de 1 a 4 dias
	and a			;8d13   ; ¿por golpes?
	jr nz,quita_bola_8D1C		;8d14
	ld a,(0c0dch)		;8d16   ; 0xC0DC jugadores y nivel: el bit 0, dos jugadores; el resto, el nivel
	bit 0,a		;8d19   ; sin segundo jugador no hay nada que quitar
	ret z			;8d1b
quita_bola_8D1C:
	ld a,(0d684h)		;8d1c   ; 0xD684 si esta pintada la bola del 2
	and a			;8d1f   ; ¿sin poner?
	ret z			;8d20
	xor a			;8d21   ; sin poner
	ld (0d684h),a		;8d22   ; 0xD684 si esta pintada la bola del 2
	ld b,010h		;8d25
	inc de			;8d27
	inc de			;8d28
quita_bola_ya:		; La del que se diga
	xor a			;8d29
	ld (0d331h),a		;8d2a   ; 0xD331 donde se guarda el fondo, el byte alto
	ld a,b			;8d2d
	ld (0d330h),a		;8d2e   ; 0xD330 donde se guarda el fondo
	ld a,(de)			;8d31
	ld (0cc3bh),a		;8d32   ; 0xCC3B X del dibujo suelto
	inc de			;8d35
	ld a,(de)			;8d36
	ld (0cc3ch),a		;8d37   ; 0xCC3C Y del dibujo suelto
	call devuelve_fondo		;8d3a   ; los 8 x 8 puntos, a su sitio
	xor a			;8d3d
	ld (0d331h),a		;8d3e   ; 0xD331 donde se guarda el fondo, el byte alto
	ld a,(0c0ddh)		;8d41   ; 0xC0DD a quien le toca: 0 o 1
	and a			;8d44   ; ¿juega el 1?
	jr nz,quita_bola_del_2		;8d45   ; su fondo esta aparte
	ld (0d330h),a		;8d47   ; 0xD330 donde se guarda el fondo
	ld a,(0d32ah)		;8d4a   ; 0xD32A donde esta pintada la bola del 1
	ld (0cc3bh),a		;8d4d   ; 0xCC3B X del dibujo suelto
	ld a,(0d32bh)		;8d50
	ld (0cc3ch),a		;8d53   ; 0xCC3C Y del dibujo suelto
	jp devuelve_fondo		;8d56   ; los 8 x 8 puntos, a su sitio
quita_bola_del_2:		; Su fondo esta aparte
	ld a,028h		;8d59
	ld (0d330h),a		;8d5b   ; 0xD330 donde se guarda el fondo
	ld a,(0d692h)		;8d5e   ; 0xD692 donde esta pintada la bola del 2
	ld (0cc3bh),a		;8d61   ; 0xCC3B X del dibujo suelto
	ld a,(0d693h)		;8d64   ; 0xD693 donde esta pintada la bola del 2
	ld (0cc3ch),a		;8d67   ; 0xCC3C Y del dibujo suelto
	jp devuelve_fondo		;8d6a   ; los 8 x 8 puntos, a su sitio
quita_las_dos_bolas:		; Y la flecha
	call quita_flecha		;8d6d   ; devuelve lo que habia debajo
	ld a,(0c0ddh)		;8d70   ; 0xC0DD a quien le toca: 0 o 1
	push af			;8d73
	xor a			;8d74   ; juega el 1
	ld (0c0ddh),a		;8d75   ; 0xC0DD a quien le toca: 0 o 1
	call quita_bola		;8d78   ; devuelve lo que habia debajo
	ld a,001h		;8d7b   ; juega el 2
	ld (0c0ddh),a		;8d7d   ; 0xC0DD a quien le toca: 0 o 1
	call quita_bola		;8d80   ; devuelve lo que habia debajo
	pop af			;8d83
	ld (0c0ddh),a		;8d84   ; 0xC0DD a quien le toca: 0 o 1
	ret			;8d87
pon_mira:		; Guarda el fondo y la pinta
	call con_scroll_y		;8d88   ; lo mismo, con la Y en puntos
	call quita_mira		;8d8b   ; devuelve lo que habia debajo
	push hl			;8d8e
	ld hl,00018h		;8d8f   ; su fondo, en la columna 24
	ld (0d330h),hl		;8d92   ; 0xD330 donde se guarda el fondo
	pop hl			;8d95
	ld (0d3b3h),hl		;8d96   ; 0xD3B3 donde esta pintada la mira
	ld (0cc3bh),hl		;8d99   ; 0xCC3B X del dibujo suelto
	ld a,06dh		;8d9c   ; el dibujo de la mira
	ld (0d5f1h),a		;8d9e   ; 0xD5F1 si esta puesta la mira
	jp tapa_y_dibujo		;8da1   ; guarda lo que hay debajo y pinta encima
quita_mira:		; Devuelve lo que habia debajo
	ld a,(0d5f1h)		;8da4   ; 0xD5F1 si esta puesta la mira
	and a			;8da7   ; ¿sin poner?
	ret z			;8da8
	xor a			;8da9   ; sin poner
	ld (0d5f1h),a		;8daa   ; 0xD5F1 si esta puesta la mira
	push hl			;8dad
	ld hl,00018h		;8dae
	ld (0d330h),hl		;8db1   ; 0xD330 donde se guarda el fondo
	ld hl,(0d3b3h)		;8db4   ; 0xD3B3 donde esta pintada la mira
	ld (0cc3bh),hl		;8db7   ; 0xCC3B X del dibujo suelto
	call devuelve_fondo		;8dba   ; los 8 x 8 puntos, a su sitio
	pop hl			;8dbd
	ret			;8dbe
pon_flecha:		; Hacia donde se apunta
	call con_scroll_y		;8dbf   ; lo mismo, con la Y en puntos
	call quita_flecha		;8dc2   ; devuelve lo que habia debajo
	push hl			;8dc5
	ld hl,00020h		;8dc6   ; su fondo, en la 32
	ld (0d330h),hl		;8dc9   ; 0xD330 donde se guarda el fondo
	pop hl			;8dcc
	ld (0d680h),hl		;8dcd   ; 0xD680 donde esta pintada la marca
	ld (0cc3bh),hl		;8dd0   ; 0xCC3B X del dibujo suelto
	ld a,06ch		;8dd3   ; el dibujo de la flecha
	ld (0d5f2h),a		;8dd5   ; 0xD5F2 si esta puesta la bandera del 2
	jp tapa_y_dibujo		;8dd8   ; guarda lo que hay debajo y pinta encima
quita_flecha:		; Devuelve lo que habia debajo
	ld a,(0d5f2h)		;8ddb   ; 0xD5F2 si esta puesta la bandera del 2
	and a			;8dde   ; ¿sin poner?
	ret z			;8ddf
	xor a			;8de0   ; sin poner
	ld (0d5f2h),a		;8de1   ; 0xD5F2 si esta puesta la bandera del 2
	push hl			;8de4
	ld hl,00020h		;8de5
	ld (0d330h),hl		;8de8   ; 0xD330 donde se guarda el fondo
	ld hl,(0d680h)		;8deb   ; 0xD680 donde esta pintada la marca
	ld (0cc3bh),hl		;8dee   ; 0xCC3B X del dibujo suelto
	call devuelve_fondo		;8df1   ; los 8 x 8 puntos, a su sitio
	pop hl			;8df4
	ret			;8df5
pon_efecto:		; La marca de donde se golpea la bola
	call con_scroll_y		;8df6   ; lo mismo, con la Y en puntos
	call quita_efecto		;8df9   ; devuelve lo que habia debajo
	push hl			;8dfc
	ld hl,00018h		;8dfd
	ld (0d330h),hl		;8e00   ; 0xD330 donde se guarda el fondo
	pop hl			;8e03
	ld (0d3b3h),hl		;8e04   ; 0xD3B3 donde esta pintada la mira
	ld (0cc3bh),hl		;8e07   ; 0xCC3B X del dibujo suelto
	ld a,069h		;8e0a   ; la marca roja
	ld (0d5f3h),a		;8e0c   ; 0xD5F3 si esta puesta la marca del efecto
	jp tapa_y_dibujo		;8e0f   ; guarda lo que hay debajo y pinta encima
quita_efecto:		; Devuelve lo que habia debajo
	ld a,(0d5f3h)		;8e12   ; 0xD5F3 si esta puesta la marca del efecto
	and a			;8e15   ; ¿sin poner?
	ret z			;8e16
	xor a			;8e17   ; sin poner
	ld (0d5f3h),a		;8e18   ; 0xD5F3 si esta puesta la marca del efecto
	push hl			;8e1b
	ld hl,00018h		;8e1c
	ld (0d330h),hl		;8e1f   ; 0xD330 donde se guarda el fondo
	ld hl,(0d3b3h)		;8e22   ; 0xD3B3 donde esta pintada la mira
	ld (0cc3bh),hl		;8e25   ; 0xCC3B X del dibujo suelto
	call devuelve_fondo		;8e28   ; los 8 x 8 puntos, a su sitio
	pop hl			;8e2b
	ret			;8e2c
pon_bandera:		; La del agujero, en el hoyo o en el green
	ld a,(0d329h)		;8e2d   ; 0xD329 si es la demostracion
	and a			;8e30   ; ¿es una partida?
	ret nz			;8e31
	ld a,(0c0e4h)		;8e32   ; 0xC0E4 si se ve el green de cerca
	and a			;8e35   ; ¿se ve el hoyo entero?
	jr z,pon_bandera_en_el_hoyo		;8e36   ; el palo y la tela
	ld a,(0d685h)		;8e38   ; 0xD685 el agujero en el green: X
	add a,050h		;8e3b   ; el campo empieza en la columna 80
	ld l,a			;8e3d
	ld a,(0d686h)		;8e3e   ; 0xD686 el agujero en el green: Y
	ld h,a			;8e41
	call con_scroll_y		;8e42   ; lo mismo, con la Y en puntos
	ld (0cc3bh),hl		;8e45   ; en el green es solo el agujero
	ld a,05fh		;8e48   ; el agujero
	jp dibujo		;8e4a   ; una casilla en cualquier punto, calando
pon_bandera_en_el_hoyo:		; El palo y la tela
	ld a,(0d68eh)		;8e4d   ; 0xD68E el agujero en el hoyo: X
	add a,050h		;8e50
	ld l,a			;8e52
	ld a,(0d68fh)		;8e53   ; 0xD68F el agujero en el hoyo: Y
	sub 008h		;8e56   ; la bandera va ocho puntos por encima
	ld h,a			;8e58
	call se_ha_corrido		;8e59   ; acarreo si esa linea ya no se ve
	ret c			;8e5c
	ld a,(0d66ch)		;8e5d   ; 0xD66C lo que ha corrido el campo hacia abajo
	ld b,a			;8e60
	ld a,h			;8e61
	add a,008h		;8e62
	sub b			;8e64   ; menos lo que ha corrido
	ld h,a			;8e65
	call con_scroll_y		;8e66   ; lo mismo, con la Y en puntos
	ld (0cc3bh),hl		;8e69   ; 0xCC3B X del dibujo suelto
	ld a,06bh		;8e6c   ; dibujo 0x6B
	call dibujo		;8e6e   ; una casilla en cualquier punto, calando
	ld a,(0d68fh)		;8e71   ; 0xD68F el agujero en el hoyo: Y
	sub 008h		;8e74
	ld h,a			;8e76
	ld a,(0d66ch)		;8e77   ; 0xD66C lo que ha corrido el campo hacia abajo
	ld b,a			;8e7a
	ld a,h			;8e7b
	sub b			;8e7c
	ld h,a			;8e7d
	call con_scroll_y		;8e7e   ; lo mismo, con la Y en puntos
	ld (0cc3bh),hl		;8e81   ; 0xCC3B X del dibujo suelto
	ld a,06ah		;8e84   ; el palo, debajo de la tela
	jp dibujo		;8e86   ; una casilla en cualquier punto, calando
se_ve_la_linea:		; Acarreo si la Y de H esta fuera de lo que se ve
	push af			;8e89
	ld a,(0c0ebh)		;8e8a   ; 0xC0EB la linea que se ve arriba
	cp 02ch		;8e8d   ; 44 lineas no se ven
	jr nc,se_ve_la_linea_8E9B		;8e8f
	cp h			;8e91
	jr nc,se_ve_la_linea_8EA5		;8e92
	add a,0d4h		;8e94   ; 212 lineas mas abajo
	cp h			;8e96
	jr c,se_ve_la_linea_8EA5		;8e97
	jr se_ve_la_linea_8EA8		;8e99
se_ve_la_linea_8E9B:
	add a,0d4h		;8e9b
	cp h			;8e9d
	jr nc,se_ve_la_linea_8EA8		;8e9e
	add a,02bh		;8ea0
	cp h			;8ea2
	jr c,se_ve_la_linea_8EA8		;8ea3
se_ve_la_linea_8EA5:
	pop af			;8ea5
	scf			;8ea6   ; no se ve
	ret			;8ea7
se_ve_la_linea_8EA8:
	pop af			;8ea8
	and a			;8ea9
	ret			;8eaa
se_ha_corrido:		; Acarreo si esa linea ya no se ve
	ld a,(0d66ch)		;8eab   ; 0xD66C lo que ha corrido el campo hacia abajo
	and a			;8eae
	ret z			;8eaf
	cp h			;8eb0
	ccf			;8eb1
	ret			;8eb2

; ----------------------------------------------------------------------
; ===== LA BARRA DE FUERZA DEL ORDENADOR =====
; ----------------------------------------------------------------------
barra_del_ordenador:		; Sube y baja unas cuantas veces y para donde ha decidido
	ld a,001h		;8eb3   ; apuntar
	ld (0d328h),a		;8eb5   ; 0xD328 en que paso del golpe se esta
	call apunta		;8eb8   ; izquierda y derecha giran, arriba y abajo cambian de palo, y el boton
	ld a,(0d31ah)		;8ebb   ; 0xD31A el azar
	and 003h		;8ebe
	inc a			;8ec0
	ld (0dba5h),a		;8ec1   ; de una a cuatro veces
	xor a			;8ec4   ; sigue
	ld (0d67eh),a		;8ec5   ; 0xD67E si se ha vuelto atras
	ld hl,00010h		;8ec8   ; la barra empieza en la columna 16
	exx			;8ecb   ; al otro juego de registros
	ld hl,00068h		;8ecc   ; y en la fila 0x68
	ld a,(0c0ebh)		;8ecf   ; 0xC0EB la linea que se ve arriba
	ld c,a			;8ed2
	ld b,000h		;8ed3
	add hl,bc			;8ed5
	push hl			;8ed6
	ld bc,00100h		;8ed7
	and a			;8eda
	sbc hl,bc		;8edb
	pop hl			;8edd
	jr c,barra_del_ordenador_8EE2		;8ede
	sbc hl,bc		;8ee0
barra_del_ordenador_8EE2:
	exx			;8ee2   ; cambia de registros
	ex af,af'			;8ee3   ; aparta A
	ld a,050h		;8ee4   ; PSET
	ex af,af'			;8ee6   ; aparta A
barra_del_ordenador_8EE7:
	ld b,030h		;8ee7   ; 48 puntos
	xor a			;8ee9
	ld (0c0e1h),a		;8eea   ; 0xC0E1 la potencia, de 0 a 47
barra_sube:		; De vacia a llena
	push bc			;8eed
	ld de,0a477h		;8eee   ; siete puntos llenos
	call trozo_de_barra		;8ef1   ; siete rayitas, una debajo de otra
	inc hl			;8ef4
	ld a,(0c0e1h)		;8ef5   ; 0xC0E1 la potencia, de 0 a 47
	ld c,a			;8ef8
	ld a,(0dba5h)		;8ef9   ; 0xDBA5 veces que baila la barra del ordenador
	and a			;8efc
	jr nz,barra_sube_8F05		;8efd
	ld a,(0db92h)		;8eff   ; 0xDB92 la potencia que prueba
	cp c			;8f02   ; aqui es
	jr z,barra_parada		;8f03   ; ya esta en su sitio
barra_sube_8F05:
	inc c			;8f05
	ld a,c			;8f06
	ld (0c0e1h),a		;8f07   ; 0xC0E1 la potencia, de 0 a 47
	pop bc			;8f0a
	call espera_de_barra		;8f0b   ; mas corta cuanto mas alto es el nivel
	djnz barra_sube		;8f0e   ; de vacia a llena
	dec hl			;8f10
	ld a,(0dba5h)		;8f11   ; 0xDBA5 veces que baila la barra del ordenador
	dec a			;8f14
	ld (0dba5h),a		;8f15   ; 0xDBA5 veces que baila la barra del ordenador
	ld b,030h		;8f18
	ld a,02fh		;8f1a
	ld (0c0e1h),a		;8f1c   ; 0xC0E1 la potencia, de 0 a 47
barra_baja:		; Y de llena a vacia
	push bc			;8f1f
	ld de,0a47eh		;8f20   ; y siete vacios
	call trozo_de_barra		;8f23   ; siete rayitas, una debajo de otra
	dec hl			;8f26
	ld a,(0c0e1h)		;8f27   ; 0xC0E1 la potencia, de 0 a 47
	ld c,a			;8f2a
	ld a,(0dba5h)		;8f2b   ; 0xDBA5 veces que baila la barra del ordenador
	and a			;8f2e
	jr nz,barra_baja_8F37		;8f2f
	ld a,(0db92h)		;8f31   ; 0xDB92 la potencia que prueba
	cp c			;8f34
	jr z,barra_parada		;8f35   ; ya esta en su sitio
barra_baja_8F37:
	dec c			;8f37
	ld a,c			;8f38
	ld (0c0e1h),a		;8f39   ; 0xC0E1 la potencia, de 0 a 47
	pop bc			;8f3c
	call espera_de_barra		;8f3d   ; mas corta cuanto mas alto es el nivel
	djnz barra_baja		;8f40   ; y de llena a vacia
	inc hl			;8f42
	ld a,(0dba5h)		;8f43   ; 0xDBA5 veces que baila la barra del ordenador
	dec a			;8f46
	ld (0dba5h),a		;8f47   ; 0xDBA5 veces que baila la barra del ordenador
	jr barra_del_ordenador_8EE7		;8f4a
barra_parada:		; Ya esta en su sitio
	pop bc			;8f4c
	jp elige_efecto		;8f4d   ; una marca que va y viene por la bola

; ----------------------------------------------------------------------
; ===== LAS TABLAS DE RESULTADOS =====
; ----------------------------------------------------------------------
ensena_resultados:		; La tarjeta, y en un torneo la clasificacion
	call carga_hoja_de_tablas		;8f50   ; la tarjeta, la clasificacion y los nombres
	call espera_a_soltar		;8f53   ; hasta que no se pulse nada
	xor a			;8f56
	ld (0c0ebh),a		;8f57   ; 0xC0EB la linea que se ve arriba
	ld (0cc3ah),a		;8f5a   ; 0xCC3A de que hoja salen las casillas: 0 el campo, 1 la golfista, 2 el marcador, 3 las letras
	ld b,a			;8f5d
	ld c,017h		;8f5e
	call 00047h		;8f60   ; BIOS WRTVDP - Writes data in the VDP-register | WRTVDP
	ld a,(0d326h)		;8f63   ; 0xD326 el dia del torneo
	ld (0c000h),a		;8f66   ; 0xC000 que dia ensena la tabla
	ld a,001h		;8f69   ; banco 1
	call pon_banco		;8f6b   ; a
ensena_resultados_8F6E:
	call 04000h		;8f6e   ; la tarjeta del dia
resultados_espera:		; Hasta que se pulse
	call mando		;8f71   ; a
	cp 0ffh		;8f74   ; ¿el boton?
	jr z,resultados_otro_dia		;8f76   ; cualquier direccion ensena el dia de antes
	cp 0feh		;8f78   ; ¿GRAPH o el boton B?
	jr nz,resultados_espera		;8f7a   ; hasta que se pulse
	call espera_a_soltar		;8f7c   ; hasta que no se pulse nada
	ld a,(0d07bh)		;8f7f   ; el boton, y no es torneo: fuera
	cp 002h		;8f82   ; ¿un torneo?
	jr nc,resultados_torneo		;8f84   ; ahora, la clasificacion
	ret			;8f86
resultados_otro_dia:		; Cualquier direccion ensena el dia de antes
	ld a,(0d07bh)		;8f87   ; 0xD07B juego: 0 por golpes, 1 por hoyos, 2 a 5 torneo de 1 a 4 dias
	cp 003h		;8f8a   ; ¿un torneo de dos dias o mas?
	jr c,resultados_espera		;8f8c   ; hasta que se pulse
	ld a,(0c000h)		;8f8e   ; 0xC000 que dia ensena la tabla
	and a			;8f91   ; ¿el primer dia?
	jr z,resultados_espera		;8f92   ; hasta que se pulse
	dec a			;8f94
	ld (0c000h),a		;8f95   ; 0xC000 que dia ensena la tabla
	jr ensena_resultados_8F6E		;8f98
resultados_torneo:		; Ahora, la clasificacion
	ld a,(0d327h)		;8f9a   ; 0xD327 en el desempate
	and a			;8f9d   ; ¿no hay desempate?
	ret nz			;8f9e
	ld a,(0d326h)		;8f9f   ; 0xD326 el dia del torneo
	ld (0c000h),a		;8fa2   ; 0xC000 que dia ensena la tabla
	call 04006h		;8fa5   ; la clasificacion
	ld a,007h		;8fa8   ; centrada en el 1
resultados_torneo_8FAA:
	call 0400ch		;8faa   ; b01 e_clasificacion_mueve: a
	call resultados_tecla		;8fad   ; arriba o abajo corren la lista
	jr nc,resultados_torneo_8FAA		;8fb0
	call espera_a_soltar		;8fb2   ; hasta que no se pulse nada
	ld a,(0c0dch)		;8fb5   ; 0xC0DC jugadores y nivel: el bit 0, dos jugadores; el resto, el nivel
	rrca			;8fb8   ; acarreo si juegan dos
	ret nc			;8fb9
	ld a,003h		;8fba   ; y luego en el 2
resultados_torneo_8FBC:
	call 0400ch		;8fbc   ; b01 e_clasificacion_mueve: a
	call resultados_tecla		;8fbf   ; arriba o abajo corren la lista
	jr nc,resultados_torneo_8FBC		;8fc2
	jp espera_a_soltar		;8fc4   ; hasta que no se pulse nada
resultados_tecla:		; Arriba o abajo corren la lista
	call mando		;8fc7   ; a
	jr z,resultados_tecla		;8fca   ; arriba o abajo corren la lista
	cp 001h		;8fcc   ; ¿arriba?
	ret z			;8fce
	cp 005h		;8fcf   ; ¿abajo?
	ret z			;8fd1
	cp 0feh		;8fd2   ; ¿GRAPH o el boton B?
	scf			;8fd4   ; se sale
	jr nz,resultados_tecla		;8fd5   ; arriba o abajo corren la lista
	ret			;8fd7

; ----------------------------------------------------------------------
; ===== LOS MAPAS Y LOS DIBUJOS, COMPRIMIDOS =====
; ----------------------------------------------------------------------
despliega_hoyo:		; A 0xC0F6
	ld de,09140h		;8fd8
	ld a,(0c0edh)		;8fdb   ; 0xC0ED el hoyo, de 0 a 17
	call busca_mapa		;8fde   ; HL = el puntero de la tabla DE
	ld a,(0c0edh)		;8fe1   ; 0xC0ED el hoyo, de 0 a 17
	ld e,a			;8fe4
	ld d,000h		;8fe5
	ld hl,09188h		;8fe7
	add hl,de			;8fea
	xor a			;8feb   ; hoyo corto
	ld (0c0eah),a		;8fec   ; 0xC0EA si el hoyo es alto (39 filas) o no (27)
	ld a,(hl)			;8fef
	ld (0db85h),a		;8ff0   ; 0xDB85 filas que faltan
	cp 027h		;8ff3   ; 39 filas en vez de 27
	jr nz,despliega_hoyo_8FFC		;8ff5
	ld a,001h		;8ff7   ; hoyo alto
	ld (0c0eah),a		;8ff9   ; 0xC0EA si el hoyo es alto (39 filas) o no (27)
despliega_hoyo_8FFC:
	ld hl,0c0f6h		;8ffc   ; 0xC0F6 el mapa del hoyo, en filas de 21
	ld (0db83h),hl		;8fff   ; 0xDB83 adonde va
	jp despliega		;9002   ; 21 bytes por fila. BE n v
busca_mapa:		; HL = el puntero de la tabla DE
	ld l,a			;9005
	ld h,000h		;9006
	add hl,hl			;9008
	add hl,de			;9009
	ld a,(hl)			;900a
	ld (0db81h),a		;900b   ; 0xDB81 de donde se lee
	inc hl			;900e
	ld a,(hl)			;900f
	ld (0db82h),a		;9010   ; 0xDB82 de donde se lee
	ret			;9013
despliega_green:		; A 0xD3B9
	ld de,09134h		;9014
	ld a,(0d3b8h)		;9017   ; 0xD3B8 la forma del green, de 1 a 6
	dec a			;901a
	call busca_mapa		;901b   ; HL = el puntero de la tabla DE
	ld hl,0d3b9h		;901e   ; 0xD3B9 el mapa del green, de cerca
	ld (0db83h),hl		;9021   ; 0xDB83 adonde va
	ld a,01bh		;9024   ; 27 filas
	ld (0db85h),a		;9026   ; 0xDB85 filas que faltan
	jp despliega		;9029   ; 21 bytes por fila. BE n v
despliega:		; 21 bytes por fila. BE n v: n veces v. AF a BD: de 2 a 16 veces el 0. BF: el que sigue, tal cual. Y todo, en xor con la fila de arriba
	ld a,015h		;902c   ; 21 bytes por fila
	ld (0db80h),a		;902e   ; 0xDB80 ancho de la fila
	xor a			;9031
	ld (0db86h),a		;9032   ; 0xDB86 si se salta media linea
despliega_empieza:		; Con la fila de arriba a cero
	call borra_fila_de_antes		;9035   ; 128 ceros
	call apunta_las_dos		;9038   ; la que se lee, y donde se escribe
despliega_otro:		; Un byte del guion
	call byte_del_guion		;903b   ; el siguiente
	cp 0beh		;903e   ; tantas veces el que sigue?
	jr z,despliega_repite		;9040   ; tantas veces el que sigue
	cp 0afh		;9042   ; menos de AF: el byte, tal cual
	jr c,despliega_otro_904A		;9044
	cp 0beh		;9046
	jr c,despliega_ceros		;9048   ; el que sigue, tal cual
despliega_otro_904A:
	cp 0bfh		;904a   ; tal cual el que sigue
	call z,byte_del_guion		;904c   ; el siguiente
	call pon_en_xor		;904f   ; con el de arriba
	jr z,despliega_ceros_907E		;9052
	jp despliega_otro		;9054   ; un byte del guion
despliega_repite:		; Tantas veces el que sigue
	call byte_del_guion		;9057   ; el siguiente
	ld b,a			;905a
	call byte_del_guion		;905b   ; el siguiente
despliega_repite_905E:
	push bc			;905e
	push af			;905f
	call pon_en_xor		;9060   ; con el de arriba
	jr z,despliega_ceros_907C		;9063
	pop af			;9065
	pop bc			;9066
	djnz despliega_repite_905E		;9067
	jp despliega_otro		;9069   ; un byte del guion
despliega_ceros:		; De 2 a 16 ceros: lo mismo que arriba
	sub 0adh		;906c   ; cuantos ceros
	ld b,a			;906e
despliega_ceros_906F:
	push bc			;906f
	xor a			;9070
	call pon_en_xor		;9071   ; con el de arriba
	jr z,despliega_ceros_907D		;9074
	pop bc			;9076
	djnz despliega_ceros_906F		;9077
	jp despliega_otro		;9079   ; un byte del guion
despliega_ceros_907C:
	pop af			;907c
despliega_ceros_907D:
	pop bc			;907d
despliega_ceros_907E:
	ret			;907e
byte_del_guion:		; El siguiente
	ld a,(de)			;907f
	inc de			;9080
	ret			;9081
pon_en_xor:		; Con el de arriba
	ld hl,0db80h		;9082   ; 0xDB80 ancho de la fila
	ld b,(hl)			;9085
	exx			;9086   ; cambia de registros
	xor (hl)			;9087
	ld (hl),a			;9088
	ld (de),a			;9089
	inc de			;908a
	inc hl			;908b
	inc b			;908c   ; fin de la fila
	ld a,b			;908d
	exx			;908e   ; cambia de registros
	cp b			;908f   ; fin de la fila?
	ret c			;9090
	exx			;9091   ; cambia de registros
	ld a,(0db86h)		;9092   ; 0xDB86 si se salta media linea
	and a			;9095
	jr z,pon_en_xor_909D		;9096
	ld hl,00080h		;9098
	add hl,de			;909b   ; en las hojas, salta media linea
	ex de,hl			;909c
pon_en_xor_909D:
	ld b,000h		;909d
	ld hl,0db00h		;909f   ; 0xDB00 la fila de antes, para el xor
	exx			;90a2   ; cambia de registros
	ld a,(0db85h)		;90a3   ; 0xDB85 filas que faltan
	dec a			;90a6
	ld (0db85h),a		;90a7   ; 0xDB85 filas que faltan
	ret nz			;90aa
	xor a			;90ab
	ret			;90ac
abre_hoja:		; A: cual
	push af			;90ad
	call borra_fila_de_antes		;90ae   ; 128 ceros
	pop af			;90b1
	ld l,a			;90b2
	ld h,000h		;90b3
	add hl,hl			;90b5
	ld de,091ach		;90b6
	add hl,de			;90b9
	ld a,(hl)			;90ba
	ld (0db87h),a		;90bb   ; 0xDB87 por donde va la hoja
	inc hl			;90be
	ld a,(hl)			;90bf
	ld (0db88h),a		;90c0   ; 0xDB88 por donde va la hoja
	xor a			;90c3
	ld (0db89h),a		;90c4   ; 0xDB89 que trozo de la hoja
trozo_de_hoja:		; Una fila de 32 casillas. Acarreo cuando acaba
	ld hl,(0db87h)		;90c7   ; 0xDB87 por donde va la hoja
	ld (0db81h),hl		;90ca   ; 0xDB81 de donde se lee
	call trozo_de_hoja_ya		;90cd   ; primero las ocho lineas de los puntos pares y luego las de los impares
	ld hl,(0db81h)		;90d0   ; 0xDB81 de donde se lee
	ld (0db87h),hl		;90d3   ; 0xDB87 por donde va la hoja
	ld a,(0db89h)		;90d6   ; 0xDB89 que trozo de la hoja
	inc a			;90d9   ; ocho filas
	cp 008h		;90da   ; ya van ocho trozos?
	jr nz,trozo_de_hoja_90E5		;90dc
	ld a,0ffh		;90de
	ld (0db89h),a		;90e0   ; 0xDB89 que trozo de la hoja
	scf			;90e3   ; se acabo la hoja
	ret			;90e4
trozo_de_hoja_90E5:
	ld (0db89h),a		;90e5   ; 0xDB89 que trozo de la hoja
	and a			;90e8
	ret			;90e9
trozo_de_hoja_ya:		; Primero las ocho lineas de los puntos pares y luego las de los impares
	ld a,080h		;90ea   ; 128 bytes por fila
	ld (0db80h),a		;90ec   ; 0xDB80 ancho de la fila
	ld a,008h		;90ef
	ld (0db85h),a		;90f1   ; 0xDB85 filas que faltan
	ld a,001h		;90f4   ; salta de media en media linea
	ld (0db86h),a		;90f6   ; 0xDB86 si se salta media linea
	ld hl,0c43ah		;90f9   ; 0xC43A donde se despliega una pantalla o un dibujo
	ld (0db83h),hl		;90fc   ; 0xDB83 adonde va
	call despliega_empieza		;90ff   ; con la fila de arriba a cero
	ex de,hl			;9102
	ld (0db81h),hl		;9103   ; 0xDB81 de donde se lee
	ld hl,0c4bah		;9106   ; la otra mitad
	ld (0db83h),hl		;9109   ; 0xDB83 adonde va
	ld a,008h		;910c
	ld (0db85h),a		;910e   ; 0xDB85 filas que faltan
	call despliega_empieza		;9111   ; con la fila de arriba a cero
	ex de,hl			;9114
	ld (0db81h),hl		;9115   ; 0xDB81 de donde se lee
	ret			;9118
borra_fila_de_antes:		; 128 ceros
	ld hl,0db00h		;9119   ; 0xDB00 la fila de antes, para el xor
	xor a			;911c
	ld b,080h		;911d
borra_fila_de_antes_911F:
	ld (hl),a			;911f
	inc hl			;9120
	djnz borra_fila_de_antes_911F		;9121
	ret			;9123
apunta_las_dos:		; La que se lee, y donde se escribe
	ld hl,(0db81h)		;9124   ; 0xDB81 de donde se lee
	ex de,hl			;9127
	exx			;9128   ; al otro juego de registros
	ld hl,(0db83h)		;9129   ; 0xDB83 adonde va
	ex de,hl			;912c
	ld hl,0db00h		;912d   ; 0xDB00 la fila de antes, para el xor
	ld b,000h		;9130
	exx			;9132   ; cambia de registros
	ret			;9133

; ----------------------------------------------------------------------
; DATOS t_mapas_green: Donde esta el mapa de cada green, en el banco 6
;   0x9134..0x9140  (12 bytes)
DATA_t_mapas_green:
	defb 000h,040h,087h,041h,0fbh,042h,09dh,044h,00ch,046h,0d0h,047h	; 9134  .@.A.B.D.F.G

; ----------------------------------------------------------------------
; DATOS t_mapas: Donde esta cada hoyo: 18 de EAST en el banco 6 y 18 de WEST
;   en el 7
;   0x9140..0x9188  (72 bytes)
DATA_t_mapas:
	defb 007h,05eh,02bh,05ch,0aah,059h,00fh,057h,034h,055h,07dh,052h,07ch,04fh,0b4h,04ch	; 9140  .^+\.Y.W4U}R|O.L
	defb 000h,04ah,0c5h,075h,0dbh,073h,0d7h,070h,0f7h,06dh,0ebh,06ah,013h,069h,047h,066h	; 9150  .J.u.s.p.m.j.iGf
	defb 033h,063h,000h,061h,065h,053h,08ah,051h,0f9h,04eh,033h,04dh,041h,04ah,066h,047h	; 9160  3c.aeS.Q.N3MAJfG
	defb 0b3h,044h,0f6h,042h,000h,040h,0d0h,06ah,022h,068h,09fh,065h,0bfh,062h,0c9h,05fh	; 9170  .D.B.@.j"h.e.b._
	defb 0d5h,05ch,04bh,05bh,0efh,058h,000h,057h	; 9180  .\K[.X.W

; ----------------------------------------------------------------------
; DATOS t_altos: Cuantas filas tiene: 27 o 39
;   0x9188..0x91ac  (36 bytes)
DATA_t_altos:
	defb 027h,01bh,027h,027h,01bh,027h,027h,027h,027h,027h,01bh,027h,027h,027h,01bh,027h	; 9188  '.''.'''''.'''.'
	defb 027h,01bh,027h,027h,027h,01bh,027h,027h,027h,01bh,027h,01bh,027h,027h,027h,027h	; 9198  '.'''.'''.'.''''
	defb 027h,01bh,027h,01bh	; 91a8

; ----------------------------------------------------------------------
; DATOS t_hojas: Donde esta cada hoja de dibujos, en su banco
;   0x91ac..0x91bc  (16 bytes)
DATA_t_hojas:
	defb 000h,040h,000h,073h,000h,040h,000h,06bh,000h,064h,000h,062h,000h,055h,000h,040h	; 91ac  .@.s.@.k.d.b.U.@

; ======================================================================
; CODIGO 0x91bc..0x98c7  (1803 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== EL MANDO Y EL TECLADO =====
; ----------------------------------------------------------------------
mando:		; A: 1 a 8 la direccion, FF el boton, FE la tecla GRAPH o el boton B. 0 y Z, nada
	push bc			;91bc
	push de			;91bd
	push hl			;91be
	ld c,080h		;91bf   ; los botones
	call mando_lee		;91c1   ; la barra
	jr nz,mando_91E8		;91c4
	call tecla_graph		;91c6   ; fila 6, bit 2
	ld a,0feh		;91c9   ; GRAPH: como el boton B
	jr z,mando_91E8		;91cb
	inc c			;91cd   ; y los dos botones del mando
	call mando_lee		;91ce   ; la barra, o un boton, o una direccion
	jr nz,mando_91E8		;91d1
	inc c			;91d3
	inc c			;91d4
	call mando_lee		;91d5   ; la barra, o un boton, o una direccion
	dec a			;91d8
	cp 0feh		;91d9
	jr z,mando_91E8		;91db
	ld c,000h		;91dd
	call mando_lee		;91df   ; la barra, o un boton, o una direccion
	jr nz,mando_91E8		;91e2
	inc c			;91e4
	call mando_lee		;91e5   ; la barra, o un boton, o una direccion
mando_91E8:
	pop hl			;91e8
	pop de			;91e9
	pop bc			;91ea
	and a			;91eb   ; ¿nada?
	ret			;91ec
mando_lee:		; La barra, o un boton, o una direccion
	push bc			;91ed
	ld a,c			;91ee
	and 003h		;91ef   ; 0 el teclado, 1 y 2 los mandos
	bit 7,c		;91f1   ; un boton o una direccion?
	jr nz,mando_lee_91FB		;91f3
	call 000d5h		;91f5   ; BIOS GTSTCK - Returns the joystick status | el teclado o el mando 1
	pop bc			;91f8
	and a			;91f9
	ret			;91fa
mando_lee_91FB:
	call 000d8h		;91fb   ; BIOS GTTRIG - Returns current trigger status | GTTRIG
	pop bc			;91fe
	and a			;91ff
	ret			;9200
tecla_graph:		; Fila 6, bit 2: GRAPH
	push bc			;9201
	ld a,006h		;9202   ; la fila 6
	call 00141h		;9204   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix | SNSMAT
	and 004h		;9207   ; GRAPH
	pop bc			;9209
	ret			;920a
tecla_stop:		; Fila 7, bit 4: STOP. Z si esta pulsada
	ld a,007h		;920b
	call 00141h		;920d   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix | SNSMAT
	and 010h		;9210   ; el bit 4
	ret			;9212
espera_a_soltar:		; Hasta que no se pulse nada
	push af			;9213
espera_a_soltar_9214:
	call espera_cuadro		;9214   ; hasta la siguiente interrupcion
	call mando		;9217   ; a
	jr nz,espera_a_soltar_9214		;921a
	pop af			;921c
	ret			;921d
espera_b_o_tecla:		; B cuadros, o hasta que se pulse
	call espera_cuadro		;921e   ; hasta la siguiente interrupcion
	call mando		;9221   ; a
	ret nz			;9224
	djnz espera_b_o_tecla		;9225   ; b cuadros, o hasta que se pulse
	scf			;9227   ; se acabo el tiempo
	ret			;9228

; ----------------------------------------------------------------------
; ===== EL VDP =====
; ----------------------------------------------------------------------
vdp_listo:		; Espera a que acabe la orden de antes
	di			;9229
	ld a,(0c429h)		;922a   ; 0xC429 el puerto del VDP
	inc a			;922d   ; S#2
	ld c,a			;922e
	ld a,002h		;922f   ; S#2
	out (c),a		;9231
	ld a,08fh		;9233   ; R#15
	out (c),a		;9235
vdp_listo_9237:
	in a,(c)		;9237   ; bit 0: ocupado
	rra			;9239
	jr c,vdp_listo_9237		;923a
	xor a			;923c
	out (c),a		;923d
	ld a,08fh		;923f   ; y se deja puesto el S#0, que es el que mira la BIOS
	out (c),a		;9241
	ret			;9243
vdp_orden:		; B registros desde HL, a partir del R#A
	call vdp_orden_di		;9244   ; lo mismo, con las interrupciones cortadas
	ei			;9247
	ret			;9248
vdp_orden_di:		; Lo mismo, con las interrupciones cortadas
	ld d,a			;9249
	di			;924a
	ld a,(0c429h)		;924b   ; 0xC429 el puerto del VDP
	inc a			;924e
	ld c,a			;924f
	out (c),d		;9250
	ld a,091h		;9252   ; R#17
	out (c),a		;9254
	inc c			;9256
	inc c			;9257
vdp_orden_di_9258:
	outi		;9258
	jr nz,vdp_orden_di_9258		;925a
	ret			;925c
sin_uso_lee_s2:		; No la llama nadie: lee S#A
	di			;925d
	push bc			;925e
	ld b,a			;925f
	ld a,(0c429h)		;9260   ; 0xC429 el puerto del VDP
	inc a			;9263
	ld c,a			;9264
	ld a,b			;9265
	out (c),a		;9266
	ld a,08fh		;9268
	out (c),a		;926a
	in a,(c)		;926c
	ld b,a			;926e
	xor a			;926f
	out (c),a		;9270
	ld a,08fh		;9272
	out (c),a		;9274
	ld a,b			;9276
	pop bc			;9277
	ei			;9278
	ret			;9279
escribe_reg:		; R#E = A
	di			;927a
	ld b,a			;927b
	ld a,(0c429h)		;927c   ; 0xC429 el puerto del VDP
	inc a			;927f
	ld c,a			;9280
	ld a,b			;9281
	out (c),a		;9282   ; el valor
	ld a,080h		;9284   ; y el registro
	or e			;9286
	out (c),a		;9287
	ei			;9289
	ret			;928a
punto_de_barra:		; Una rayita vertical de la barra de fuerza
	push af			;928b   ; guarda los registros
	push bc			;928c
	push de			;928d
	push hl			;928e
	ld (0c42fh),hl		;928f   ; 0xC42F orden: X de destino
	exx			;9292   ; cambia de registros
	ld (0c431h),hl		;9293   ; 0xC431 orden: Y de destino
	exx			;9296   ; cambia de registros
	ld (0c437h),a		;9297   ; 0xC437 orden: color
	ex af,af'			;929a   ; PSET
	and 050h		;929b
	ld (0c439h),a		;929d   ; 0xC439 orden: cual
	ex af,af'			;92a0   ; aparta A
	xor a			;92a1
	ld (0c438h),a		;92a2   ; 0xC438 orden: hacia donde
	call vdp_listo		;92a5   ; espera a que acabe la orden de antes
	ld hl,0c42fh		;92a8   ; 0xC42F orden: X de destino
	ld a,024h		;92ab   ; desde el R#36
	ld b,00bh		;92ad
	call vdp_orden		;92af   ; b registros desde HL, a partir del R#A
	pop hl			;92b2   ; los recupera
	pop de			;92b3
	pop bc			;92b4
	pop af			;92b5
	ret			;92b6
sin_uso_point:		; No la llama nadie: lee un punto
	ld (0c42bh),de		;92b7   ; 0xC42B orden del VDP: X de origen
	exx			;92bb   ; cambia de registros
	ld (0c42dh),de		;92bc   ; 0xC42D orden: Y de origen
	xor a			;92c0
	ld (0c438h),a		;92c1   ; 0xC438 orden: hacia donde
	ld a,040h		;92c4
	ld (0c439h),a		;92c6   ; 0xC439 orden: cual
	call vdp_listo		;92c9   ; espera a que acabe la orden de antes
	ld hl,0c42bh		;92cc   ; 0xC42B orden del VDP: X de origen
	ld b,004h		;92cf
	ld a,020h		;92d1
	call vdp_orden_di		;92d3   ; lo mismo, con las interrupciones cortadas
	ld hl,0c438h		;92d6   ; 0xC438 orden: hacia donde
	ld b,002h		;92d9
	ld a,02dh		;92db
	call vdp_orden_di		;92dd   ; lo mismo, con las interrupciones cortadas
	call vdp_listo		;92e0   ; espera a que acabe la orden de antes
	ld a,007h		;92e3
	jp sin_uso_lee_s2		;92e5   ; no la llama nadie
sin_uso_linea:		; No la llama nadie: una linea entre dos puntos
	ld (0c437h),a		;92e8   ; 0xC437 orden: color
	ex af,af'			;92eb   ; aparta A
	and 00fh		;92ec
	or 070h		;92ee
	ld (0c439h),a		;92f0   ; 0xC439 orden: cual
	ex af,af'			;92f3   ; aparta A
	call sin_uso_linea_mide		;92f4   ; solo la llama la de antes
	ld (0c438h),a		;92f7   ; 0xC438 orden: hacia donde
	ld (0c42fh),hl		;92fa   ; 0xC42F orden: X de destino
	exx			;92fd   ; cambia de registros
	ld (0c431h),hl		;92fe   ; 0xC431 orden: Y de destino
	and 001h		;9301
	jr z,sin_uso_linea_9306		;9303
	exx			;9305   ; cambia de registros
sin_uso_linea_9306:
	ld (0c435h),bc		;9306   ; 0xC435 orden: alto
	exx			;930a   ; cambia de registros
	ld (0c433h),bc		;930b   ; 0xC433 orden: ancho
	call vdp_listo		;930f   ; espera a que acabe la orden de antes
	ld hl,0c42fh		;9312   ; 0xC42F orden: X de destino
	ld b,00bh		;9315
	ld a,024h		;9317
	jp vdp_orden		;9319   ; b registros desde HL, a partir del R#A
sin_uso_linea_mide:		; Solo la llama la de antes
	xor a			;931c
	call sin_uso_resta		;931d
	jr c,sin_uso_linea_mide_9324		;9320
	or 004h		;9322
sin_uso_linea_mide_9324:
	exx			;9324   ; cambia de registros
	call sin_uso_resta		;9325
	push bc			;9328
	jr c,sin_uso_linea_mide_932D		;9329
	or 008h		;932b
sin_uso_linea_mide_932D:
	exx			;932d   ; cambia de registros
	ex (sp),hl			;932e
	and a			;932f
	sbc hl,bc		;9330
	pop hl			;9332
	ret c			;9333
	or 001h		;9334
	ret			;9336
sin_uso_resta:
	push hl			;9337
	and a			;9338
	sbc hl,de		;9339
	call c,sin_uso_neg		;933b
	ld b,h			;933e
	ld c,l			;933f
	pop hl			;9340
	ret			;9341
sin_uso_neg:
	push af			;9342
	xor a			;9343
	sub l			;9344
	ld l,a			;9345
	sbc a,h			;9346
	sub l			;9347
	ld h,a			;9348
	pop af			;9349
	ret			;934a
rellena:		; Un rectangulo: HL y BC, X y ancho; HL' y BC', Y y alto; A, el color
	ld (0c437h),a		;934b   ; 0xC437 orden: color
	ld (0c42fh),hl		;934e   ; 0xC42F orden: X de destino
	ld (0c433h),bc		;9351   ; 0xC433 orden: ancho
	exx			;9355   ; cambia de registros
	ld (0c431h),hl		;9356   ; 0xC431 orden: Y de destino
	ld (0c435h),bc		;9359   ; 0xC435 orden: alto
	exx			;935d   ; cambia de registros
	ld a,0c0h		;935e   ; HMMV: rellenar deprisa
	ld (0c439h),a		;9360   ; HMMV
	xor a			;9363
	ld (0c438h),a		;9364   ; 0xC438 orden: hacia donde
	call vdp_listo		;9367   ; espera a que acabe la orden de antes
	ld hl,0c42fh		;936a   ; 0xC42F orden: X de destino
	ld a,024h		;936d
	ld b,00bh		;936f
	jp vdp_orden		;9371   ; b registros desde HL, a partir del R#A
copia:		; Un rectangulo de la pantalla a otro sitio
	ld a,0d0h		;9374   ; HMMM
	ld (0c439h),a		;9376   ; 0xC439 orden: cual
	ld (0c42fh),hl		;9379   ; 0xC42F orden: X de destino
	ld (0c42bh),de		;937c   ; 0xC42B orden del VDP: X de origen
	ld (0c433h),bc		;9380   ; 0xC433 orden: ancho
	exx			;9384   ; cambia de registros
	ld (0c431h),hl		;9385   ; 0xC431 orden: Y de destino
	ld (0c42dh),de		;9388   ; 0xC42D orden: Y de origen
	ld (0c435h),bc		;938c   ; 0xC435 orden: alto
	xor a			;9390
	ld (0c438h),a		;9391   ; 0xC438 orden: hacia donde
	call vdp_listo		;9394   ; espera a que acabe la orden de antes
	ld hl,0c42bh		;9397   ; 0xC42B orden del VDP: X de origen
	ld b,00fh		;939a
	ld a,020h		;939c   ; desde el R#32
	jp vdp_orden		;939e   ; b registros desde HL, a partir del R#A
copia_calando:		; Lo mismo, pero el color 0 no se copia
	ld a,098h		;93a1   ; LMMM con TIMP
	ld (0c439h),a		;93a3   ; 0xC439 orden: cual
	ld (0c42fh),hl		;93a6   ; 0xC42F orden: X de destino
	ld (0c42bh),de		;93a9   ; 0xC42B orden del VDP: X de origen
	ld (0c433h),bc		;93ad   ; 0xC433 orden: ancho
	exx			;93b1   ; cambia de registros
	ld (0c431h),hl		;93b2   ; 0xC431 orden: Y de destino
	ld (0c42dh),de		;93b5   ; 0xC42D orden: Y de origen
	ld (0c435h),bc		;93b9   ; 0xC435 orden: alto
	xor a			;93bd
	ld (0c438h),a		;93be   ; 0xC438 orden: hacia donde
	call vdp_listo		;93c1   ; espera a que acabe la orden de antes
	ld hl,0c42bh		;93c4   ; 0xC42B orden del VDP: X de origen
	ld b,00fh		;93c7
	ld a,020h		;93c9
	jp vdp_orden		;93cb   ; b registros desde HL, a partir del R#A
modo:		; CHGMOD, sin sprites, y apunta los puertos del VDP
	push af			;93ce
	ld a,(0ffe7h)		;93cf   ; 0xFFE7 copia de R#8
	or 002h		;93d2   ; el bit que quita los sprites
	ld (0ffe7h),a		;93d4   ; sin sprites
	pop af			;93d7
	call 0005fh		;93d8   ; BIOS CHGMOD - Switches to given screen mode | CHGMOD
	ld a,(00006h)		;93db   ; el puerto de leer del VDP, que lo dice la BIOS
	ld (0c429h),a		;93de   ; 0xC429 el puerto del VDP
	ld a,(00007h)		;93e1
	ld (0c42ah),a		;93e4   ; 0xC42A el puerto de escribir del VDP
	ret			;93e7
sube:		; Un rectangulo, desde la memoria, byte a byte
	ld a,0f0h		;93e8   ; HMMC
	ld (0c439h),a		;93ea   ; 0xC439 orden: cual
	ld (0c42fh),hl		;93ed   ; 0xC42F orden: X de destino
	ld (0c433h),bc		;93f0   ; 0xC433 orden: ancho
	exx			;93f4   ; cambia de registros
	ld (0c431h),hl		;93f5   ; 0xC431 orden: Y de destino
	ld (0c435h),bc		;93f8   ; 0xC435 orden: alto
	exx			;93fc   ; cambia de registros
	xor a			;93fd
	ld (0c438h),a		;93fe   ; 0xC438 orden: hacia donde
	ld a,(de)			;9401
	inc de			;9402
	ld (0c437h),a		;9403   ; 0xC437 orden: color
	push de			;9406
	call vdp_listo		;9407   ; espera a que acabe la orden de antes
	ld hl,0c42fh		;940a   ; 0xC42F orden: X de destino
	ld b,00bh		;940d
	ld a,024h		;940f   ; desde el R#36
	call vdp_orden_di		;9411   ; R#44, sin avanzar
	ld a,(0c429h)		;9414   ; 0xC429 el puerto del VDP
	inc a			;9417
	ld c,a			;9418
	ld a,0ach		;9419   ; R#17 en el 44, sin que avance
	out (c),a		;941b
	ld a,091h		;941d
	out (c),a		;941f
	ld a,002h		;9421   ; S#2
	out (c),a		;9423
	ld a,08fh		;9425   ; R#15
	out (c),a		;9427
	ld a,(0c42ah)		;9429   ; 0xC42A el puerto de escribir del VDP
	add a,003h		;942c   ; el puerto por el que van los datos
	exx			;942e   ; cambia de registros
	pop hl			;942f
	ld c,a			;9430
sube_bucle:		; Espera a que el VDP pida otro byte
	exx			;9431   ; cambia de registros
sube_bucle_9432:
	in a,(c)		;9432   ; el estado
	and 081h		;9434   ; pide otro byte y sigue ocupado?
	cp 081h		;9436
	jr nz,sube_otro		;9438   ; aun no
	exx			;943a   ; cambia de registros
	ld a,(hl)			;943b
	out (c),a		;943c
	inc hl			;943e
	jr sube_bucle		;943f   ; espera a que el VDP pida otro byte
sube_otro:		; Aun no: ha acabado la orden?
	and 001h		;9441   ; ha acabado?
	jr nz,sube_bucle_9432		;9443
	xor a			;9445
	exx			;9446   ; cambia de registros
	out (c),a		;9447
	exx			;9449   ; cambia de registros
	out (c),a		;944a
	ld a,08fh		;944c   ; otra vez el S#0
	out (c),a		;944e
	ei			;9450
	ret			;9451
enciende:		; La pantalla
	push af			;9452
	push bc			;9453
	ld a,(0f3e0h)		;9454   ; 0xF3E0 copia de R#1
	or 040h		;9457   ; el bit 6 de R#1
	ld (0f3e0h),a		;9459   ; 0xF3E0 copia de R#1
	ld b,a			;945c
	ld c,001h		;945d
	call 00047h		;945f   ; BIOS WRTVDP - Writes data in the VDP-register | WRTVDP
	pop bc			;9462
	pop af			;9463
	ret			;9464
apaga:		; La pantalla
	push af			;9465
	push bc			;9466
	ld a,(0f3e0h)		;9467   ; 0xF3E0 copia de R#1
	and 0bfh		;946a
	ld (0f3e0h),a		;946c   ; 0xF3E0 copia de R#1
	ld b,a			;946f
	ld c,001h		;9470
	call 00047h		;9472   ; BIOS WRTVDP - Writes data in the VDP-register | WRTVDP
	pop bc			;9475
	pop af			;9476
	ret			;9477
carga_dibujos:		; Las hojas: el campo, la golfista, el marcador y las letras
	call carga_hoja_del_campo		;9478   ; la de EAST o la de WEST
	ld hl,00140h		;947b   ; desde la linea 0x140
	ld (0d690h),hl		;947e   ; 0xD690 linea de la hoja que se escribe
	ld b,005h		;9481   ; banco 5
	ld a,003h		;9483   ; hoja 3
	call carga_hoja_en		;9485   ; en la linea que se diga
	ld hl,00178h		;9488   ; 0x178
	ld (0d690h),hl		;948b   ; 0xD690 linea de la hoja que se escribe
	ld b,001h		;948e   ; banco 1
	ld a,004h		;9490   ; hoja 4
	call carga_hoja_en		;9492   ; en la linea que se diga
carga_letras:		; 0x1B8
	ld hl,001b8h		;9495
	ld (0d690h),hl		;9498   ; 0xD690 linea de la hoja que se escribe
	ld b,003h		;949b   ; banco 3
	ld a,001h		;949d   ; hoja 1
	call carga_hoja_en		;949f   ; en la linea que se diga
	ld a,001h		;94a2
	jp pon_banco		;94a4   ; a
carga_hoja_del_campo:		; La de EAST o la de WEST
	ld b,003h		;94a7
	ld a,(0d07ch)		;94a9   ; 0xD07C campo: 0 EAST, 1 WEST
	and a			;94ac   ; ¿EAST?
	ld a,000h		;94ad
	jr z,carga_hoja_en_100		;94af   ; en la linea 0x100 de la memoria de video
	inc b			;94b1
	ld a,002h		;94b2
	jr carga_hoja_en_100		;94b4   ; en la linea 0x100 de la memoria de video
carga_hoja_de_tablas:		; La tarjeta, la clasificacion y los nombres
	ld a,006h		;94b6
	ld b,005h		;94b8
	jr carga_hoja_en_100		;94ba   ; en la linea 0x100 de la memoria de video
carga_hoja_de_portada:		; El rotulo y el final
	ld a,005h		;94bc
	ld b,002h		;94be
	jr carga_hoja_en_100		;94c0   ; en la linea 0x100 de la memoria de video
carga_hoja_del_green:		; Las casillas de la vista de cerca
	ld a,007h		;94c2
	ld b,005h		;94c4
carga_hoja_en_100:		; En la linea 0x100 de la memoria de video
	ld hl,00100h		;94c6
	ld (0d690h),hl		;94c9   ; 0xD690 linea de la hoja que se escribe
carga_hoja_en:		; En la linea que se diga
	push af			;94cc
	ld a,b			;94cd
	call pon_banco		;94ce   ; a
	pop af			;94d1
	call abre_hoja		;94d2   ; a
	call sube_trozo		;94d5   ; 256 x 8 puntos
	ld b,007h		;94d8   ; siete trozos mas
carga_hoja_trozo:		; Ocho veces
	push bc			;94da
	call trozo_de_hoja		;94db   ; una fila de 32 casillas. Acarreo cuando acaba
	push af			;94de
	call sube_trozo		;94df   ; 256 x 8 puntos
	pop af			;94e2
	pop bc			;94e3
	ret c			;94e4
	djnz carga_hoja_trozo		;94e5   ; ocho veces
	ret			;94e7
sube_trozo:		; 256 x 8 puntos
	ld de,0c43ah		;94e8   ; 0xC43A donde se despliega una pantalla o un dibujo
	ld hl,00000h		;94eb
	ld bc,00100h		;94ee
	exx			;94f1   ; al otro juego de registros
	ld hl,(0d690h)		;94f2   ; 0xD690 linea de la hoja que se escribe
	push hl			;94f5
	ld bc,00008h		;94f6   ; ocho lineas
	add hl,bc			;94f9
	ld (0d690h),hl		;94fa   ; 0xD690 linea de la hoja que se escribe
	pop hl			;94fd
	exx			;94fe   ; cambia de registros
	jp sube		;94ff   ; un rectangulo, desde la memoria, byte a byte
sin_uso_punto:		; No la llama nadie: un punto
	push hl			;9502
	push de			;9503
	push bc			;9504
	push af			;9505
	ld (0c42fh),hl		;9506   ; 0xC42F orden: X de destino
	exx			;9509   ; cambia de registros
	ld (0c431h),hl		;950a   ; 0xC431 orden: Y de destino
	exx			;950d   ; cambia de registros
	ld (0c437h),a		;950e   ; 0xC437 orden: color
	ld hl,00001h		;9511
	ld (0c433h),hl		;9514   ; 0xC433 orden: ancho
	ld (0c435h),hl		;9517   ; 0xC435 orden: alto
	ld a,0f0h		;951a
	ld (0c439h),a		;951c   ; 0xC439 orden: cual
	xor a			;951f
	ld (0c438h),a		;9520   ; 0xC438 orden: hacia donde
	call vdp_listo		;9523   ; espera a que acabe la orden de antes
	ld hl,0c42fh		;9526   ; 0xC42F orden: X de destino
	ld b,00bh		;9529
	ld a,024h		;952b
	call vdp_orden		;952d   ; b registros desde HL, a partir del R#A
	pop af			;9530
	pop bc			;9531
	pop de			;9532
	pop hl			;9533
	ret			;9534
sin_uso_lee_punto:		; No la llama nadie
	push hl			;9535
	push de			;9536
	push bc			;9537
	ex de,hl			;9538
	exx			;9539   ; cambia de registros
	ex de,hl			;953a
	exx			;953b   ; cambia de registros
	call sin_uso_point		;953c   ; no la llama nadie
	pop bc			;953f
	pop de			;9540
	pop hl			;9541
	ret			;9542
con_scroll:		; HL: fila y columna. Le suma lo que ha corrido la pantalla
	push af			;9543
	push bc			;9544
	ld a,(0c0ebh)		;9545   ; 0xC0EB la linea que se ve arriba
	and 0f8h		;9548   ; en casillas
	jr z,con_scroll_ya		;954a   ; no ha corrido nada
	rra			;954c   ; entre 2
	rra			;954d   ; entre 4
	rra			;954e   ; entre 8
	ld b,a			;954f
	ld c,000h		;9550
	add hl,bc			;9552
	push hl			;9553
	ld bc,02000h		;9554   ; 32 filas, y vuelta a empezar
	and a			;9557
	sbc hl,bc		;9558
	pop hl			;955a
	jr c,con_scroll_ya		;955b   ; no ha corrido nada
	sbc hl,bc		;955d
con_scroll_ya:		; No ha corrido nada
	pop bc			;955f
	pop af			;9560
	ret			;9561
con_scroll_y:		; Lo mismo, con la Y en puntos
	push af			;9562
	push bc			;9563
	ld a,(0c0ebh)		;9564   ; 0xC0EB la linea que se ve arriba
	and 0f8h		;9567
	jr z,con_scroll_y_956F		;9569
	ld b,a			;956b
	ld c,000h		;956c
	add hl,bc			;956e
con_scroll_y_956F:
	pop bc			;956f
	pop af			;9570
	ret			;9571
casilla:		; A: cual. H, la fila, y L, la columna. La copia de la hoja que diga CC3A
	push af			;9572   ; guarda los registros
	push bc			;9573
	push de			;9574
	push hl			;9575
	push hl			;9576
	push af			;9577
	and 01fh		;9578   ; la columna
	ld c,a			;957a
	ld de,00000h		;957b   ; las cinco bits bajos, la columna de la hoja
	exx			;957e   ; al otro juego de registros
	ld hl,00100h		;957f   ; el campo y las pantallas, desde la 0x100
	ld a,(0cc3ah)		;9582   ; las del campo, en la linea 0x100
	and a			;9585   ; ¿la hoja del campo?
	jr z,casilla_9599		;9586
	ld hl,00140h		;9588   ; la golfista, desde la 0x140
	cp 001h		;958b   ; ¿la de la golfista?
	jr z,casilla_9599		;958d
	ld hl,00178h		;958f   ; el marcador, desde la 0x178
	cp 002h		;9592   ; ¿la del marcador?
	jr z,casilla_9599		;9594
	ld hl,001b8h		;9596   ; las letras, desde la 0x1B8
casilla_9599:
	pop af			;9599
	and 0e0h		;959a   ; la fila de la hoja
	rra			;959c
	rra			;959d
	ld c,a			;959e
	ld b,000h		;959f
	add hl,bc			;95a1
	ex de,hl			;95a2
	ld bc,00008h		;95a3   ; 8 puntos de ancho y 8 de alto
	exx			;95a6   ; cambia de registros
	rl c		;95a7   ; x2
	rl c		;95a9   ; x4
	rl c		;95ab   ; x8
	ld b,000h		;95ad
	ex de,hl			;95af
	add hl,bc			;95b0
	ex de,hl			;95b1
	ld bc,00008h		;95b2
	exx			;95b5   ; cambia de registros
	pop hl			;95b6
	ld a,l			;95b7
	push af			;95b8
	ld a,h			;95b9
	rla			;95ba   ; x2
	rla			;95bb   ; x4
	rla			;95bc   ; x8
	ld h,000h		;95bd
	ld l,a			;95bf
	exx			;95c0   ; cambia de registros
	pop af			;95c1
	rla			;95c2   ; x2
	rla			;95c3   ; x4
	rla			;95c4   ; x8
	ld h,000h		;95c5
	ld l,a			;95c7
	call copia		;95c8   ; un rectangulo de la pantalla a otro sitio
	pop hl			;95cb   ; los recupera
	pop de			;95cc
	pop bc			;95cd
	pop af			;95ce
	ret			;95cf
tapa_y_dibujo:		; Guarda lo que hay debajo y pinta encima
	call guarda_fondo		;95d0   ; 8 x 8 puntos, aparte
dibujo:		; Una casilla en cualquier punto, calando
	push af			;95d3   ; guarda los registros
	push bc			;95d4
	push de			;95d5
	push hl			;95d6
	push af			;95d7
	and 01fh		;95d8
	ld c,a			;95da
	pop af			;95db
	ld de,00000h		;95dc
	exx			;95df   ; al otro juego de registros
	ld hl,001b8h		;95e0   ; siempre de la hoja de las letras
	and 0e0h		;95e3
	rra			;95e5
	rra			;95e6
	ld c,a			;95e7
	ld b,000h		;95e8
	add hl,bc			;95ea
	ex de,hl			;95eb
	ld bc,00008h		;95ec
	exx			;95ef   ; cambia de registros
	rl c		;95f0   ; x2
	rl c		;95f2   ; x4
	rl c		;95f4   ; x8
	ld b,000h		;95f6
	ex de,hl			;95f8
	add hl,bc			;95f9
	ex de,hl			;95fa
	ld bc,00008h		;95fb
	exx			;95fe   ; cambia de registros
	ld a,(0cc3ch)		;95ff   ; 0xCC3C Y del dibujo suelto
	ld h,000h		;9602   ; parte de abajo sale por arriba?
	ld l,a			;9604
	cp 0f9h		;9605   ; a menos de ocho del final de la pagina?
	jr nc,dibujo_partido		;9607   ; la mitad arriba y la mitad abajo
	exx			;9609   ; cambia de registros
	ld a,(0cc3bh)		;960a   ; 0xCC3B X del dibujo suelto
	ld h,000h		;960d
	ld l,a			;960f
	call copia_calando		;9610   ; lo mismo, pero el color 0 no se copia
	pop hl			;9613   ; los recupera
	pop de			;9614
	pop bc			;9615
	pop af			;9616
	ret			;9617
dibujo_partido:		; La mitad arriba y la mitad abajo
	exx			;9618   ; cambia de registros
	push de			;9619
	exx			;961a   ; cambia de registros
	ld c,a			;961b
	ld a,0ffh		;961c
	sub c			;961e   ; lo que cabe
	inc a			;961f
	ld c,a			;9620
	push de			;9621
	exx			;9622   ; cambia de registros
	ld a,(0cc3bh)		;9623   ; 0xCC3B X del dibujo suelto
	ld h,000h		;9626
	ld l,a			;9628
	call copia_calando		;9629   ; lo mismo, pero el color 0 no se copia
	pop hl			;962c
	ld bc,00009h		;962d
	add hl,bc			;9630
	ld a,(0cc3ch)		;9631   ; 0xCC3C Y del dibujo suelto
	sub 0f8h		;9634   ; y lo que falta, por arriba
	ld c,a			;9636
	sbc hl,bc		;9637
	ex de,hl			;9639
	ld hl,00000h		;963a
	exx			;963d   ; cambia de registros
	ld a,(0cc3bh)		;963e   ; 0xCC3B X del dibujo suelto
	ld h,000h		;9641
	ld l,a			;9643
	ld bc,00008h		;9644
	pop de			;9647
	call copia_calando		;9648   ; lo mismo, pero el color 0 no se copia
	pop hl			;964b   ; los recupera
	pop de			;964c
	pop bc			;964d
	pop af			;964e
	ret			;964f
guarda_fondo:		; 8 x 8 puntos, aparte
	push af			;9650   ; guarda los registros
	push bc			;9651
	push de			;9652
	push hl			;9653
	ld a,(0cc3ch)		;9654   ; 0xCC3C Y del dibujo suelto
	ld hl,001f8h		;9657   ; donde se guardan los fondos
	ld bc,00008h		;965a
	ld e,a			;965d
	ld d,000h		;965e
	cp 0f9h		;9660   ; cae en el borde?
	jr nc,guarda_fondo_partido		;9662   ; por si cae en el borde de la pagina
	exx			;9664   ; cambia de registros
	ld a,(0cc3bh)		;9665   ; 0xCC3B X del dibujo suelto
	ld e,a			;9668
	ld d,000h		;9669
	ld bc,00008h		;966b
	ld hl,(0d330h)		;966e   ; 0xD330 donde se guarda el fondo
	call copia		;9671   ; un rectangulo de la pantalla a otro sitio
	pop hl			;9674   ; los recupera
	pop de			;9675
	pop bc			;9676
	pop af			;9677
	ret			;9678
guarda_fondo_partido:		; Por si cae en el borde de la pagina
	ld c,a			;9679
	ld a,0ffh		;967a
	sub c			;967c
	inc a			;967d
	ld c,a			;967e
	exx			;967f   ; cambia de registros
	ld a,(0cc3bh)		;9680   ; 0xCC3B X del dibujo suelto
	ld e,a			;9683
	ld d,000h		;9684
	ld bc,00008h		;9686
	ld hl,(0d330h)		;9689   ; 0xD330 donde se guarda el fondo
	call copia		;968c   ; un rectangulo de la pantalla a otro sitio
	ld a,(0cc3ch)		;968f   ; 0xCC3C Y del dibujo suelto
	sub 0f8h		;9692
	ld c,a			;9694
	ld b,000h		;9695
	ld hl,00200h		;9697
	sbc hl,bc		;969a
	ld de,00000h		;969c
	exx			;969f   ; cambia de registros
	ld a,(0cc3bh)		;96a0   ; 0xCC3B X del dibujo suelto
	ld e,a			;96a3
	ld d,000h		;96a4
	ld bc,00008h		;96a6
	ld hl,(0d330h)		;96a9   ; 0xD330 donde se guarda el fondo
	call copia		;96ac   ; un rectangulo de la pantalla a otro sitio
	pop hl			;96af   ; los recupera
	pop de			;96b0
	pop bc			;96b1
	pop af			;96b2
	ret			;96b3
devuelve_fondo:		; Los 8 x 8 puntos, a su sitio
	push af			;96b4   ; guarda los registros
	push bc			;96b5
	push de			;96b6
	push hl			;96b7
	ld a,(0cc3ch)		;96b8   ; 0xCC3C Y del dibujo suelto
	ld de,001f8h		;96bb
	ld bc,00008h		;96be
	ld l,a			;96c1
	ld h,000h		;96c2
	cp 0f9h		;96c4   ; cae en el borde?
	jr nc,devuelve_fondo_partido		;96c6   ; por si cae en el borde de la pagina
	exx			;96c8   ; cambia de registros
	ld a,(0cc3bh)		;96c9   ; 0xCC3B X del dibujo suelto
	ld e,a			;96cc
	ld d,000h		;96cd
	ld bc,00008h		;96cf
	ld hl,(0d330h)		;96d2   ; 0xD330 donde se guarda el fondo
	ex de,hl			;96d5
	call copia		;96d6   ; un rectangulo de la pantalla a otro sitio
	pop hl			;96d9   ; los recupera
	pop de			;96da
	pop bc			;96db
	pop af			;96dc
	ret			;96dd
devuelve_fondo_partido:		; Por si cae en el borde de la pagina
	ld c,a			;96de
	ld a,0ffh		;96df
	sub c			;96e1
	inc a			;96e2
	ld c,a			;96e3
	exx			;96e4   ; cambia de registros
	ld a,(0cc3bh)		;96e5   ; 0xCC3B X del dibujo suelto
	ld e,a			;96e8
	ld d,000h		;96e9
	ld bc,00008h		;96eb
	ld hl,(0d330h)		;96ee   ; 0xD330 donde se guarda el fondo
	ex de,hl			;96f1
	call copia		;96f2   ; un rectangulo de la pantalla a otro sitio
	ld a,(0cc3ch)		;96f5   ; 0xCC3C Y del dibujo suelto
	sub 0f8h		;96f8
	ld c,a			;96fa
	ld b,000h		;96fb
	ld hl,00200h		;96fd
	sbc hl,bc		;9700
	ex de,hl			;9702
	ld hl,00000h		;9703
	exx			;9706   ; cambia de registros
	ld a,(0cc3bh)		;9707   ; 0xCC3B X del dibujo suelto
	ld e,a			;970a
	ld d,000h		;970b
	ld bc,00008h		;970d
	ld hl,(0d330h)		;9710   ; 0xD330 donde se guarda el fondo
	ex de,hl			;9713
	call copia		;9714   ; un rectangulo de la pantalla a otro sitio
	pop hl			;9717   ; los recupera
	pop de			;9718
	pop bc			;9719
	pop af			;971a
	ret			;971b

; ----------------------------------------------------------------------
; ===== LAS INTERRUPCIONES =====
; ----------------------------------------------------------------------
cada_cuadro:		; H.TIMI
	di			;971c
	push af			;971d
	ld a,(0d3b6h)		;971e   ; ya estaba dentro
	and a			;9721
	jr nz,cada_cuadro_nada		;9722   ; ya se estaba dentro
	ld a,001h		;9724
	ld (0d3b6h),a		;9726   ; 0xD3B6 dentro de la interrupcion
	push bc			;9729
	push de			;972a
	ld a,(0f3dfh)		;972b   ; 0xF3DF copia de R#0
	res 4,a		;972e   ; ya no: la interrupcion de linea
	ld (0f3dfh),a		;9730   ; 0xF3DF copia de R#0
	ld e,000h		;9733
	call escribe_reg_di		;9735   ; sin tocar las interrupciones
	pop de			;9738   ; y los registros de repuesto
	pop bc			;9739
	ex af,af'			;973a   ; aparta A
	push af			;973b
	push hl			;973c
	push de			;973d
	push bc			;973e
	exx			;973f   ; cambia de registros
	push hl			;9740
	push de			;9741
	push bc			;9742
	push ix		;9743
	push iy		;9745
	ld a,001h		;9747
	ld (0cc3dh),a		;9749   ; que ha pasado un cuadro
	ld a,(0d5f4h)		;974c   ; 0xD5F4 cuadros hasta que cambie el viento
	sub 001h		;974f   ; uno menos
	jr c,cada_cuadro_9756		;9751
	ld (0d5f4h),a		;9753   ; la cuenta del viento
cada_cuadro_9756:
	ld a,002h		;9756
	ld (06000h),a		;9758   ; el banco 2
	call 04b09h		;975b   ; la musica
	call vuelve_al_banco		;975e   ; y el que hubiera
	ld a,(0dd44h)		;9761   ; 0xDD44 si se corta la pantalla
	and a			;9764   ; ¿sin corte?
	jr z,cada_cuadro_fin		;9765   ; devuelve los registros
	ld a,(0f3dfh)		;9767   ; 0xF3DF copia de R#0
	set 4,a		;976a   ; la interrupcion de linea
	ld (0f3dfh),a		;976c   ; 0xF3DF copia de R#0
	ld e,000h		;976f
	call escribe_reg_di		;9771   ; sin tocar las interrupciones
cada_cuadro_fin:		; Devuelve los registros
	pop iy		;9774
	pop ix		;9776
	pop bc			;9778
	pop de			;9779
	pop hl			;977a
	exx			;977b   ; cambia de registros
	pop bc			;977c
	pop de			;977d
	pop hl			;977e
	pop af			;977f
	ex af,af'			;9780   ; aparta A
	xor a			;9781
	ld (0d3b6h),a		;9782   ; 0xD3B6 dentro de la interrupcion
cada_cuadro_nada:		; Ya se estaba dentro
	pop af			;9785
	ret			;9786
linea_de_corte:		; H.KEYI
	di			;9787
	push af			;9788
	push bc			;9789
	ld a,(0d3b6h)		;978a   ; 0xD3B6 dentro de la interrupcion
	and a			;978d
	jr nz,linea_de_corte_fin		;978e   ; devuelve los registros
	ld a,(0dd44h)		;9790   ; 0xDD44 si se corta la pantalla
	and a			;9793   ; ¿sin corte?
	jr z,linea_de_corte_fin		;9794   ; devuelve los registros
	ld a,001h		;9796
	ld (0d3b6h),a		;9798   ; 0xD3B6 dentro de la interrupcion
	ld e,00fh		;979b   ; S#1
	ld b,a			;979d
	ld a,(0c429h)		;979e   ; 0xC429 el puerto del VDP
	inc a			;97a1
	ld c,a			;97a2
	ld a,b			;97a3
	out (c),a		;97a4
	ld a,080h		;97a6
	or e			;97a8
	out (c),a		;97a9
	in a,(c)		;97ab   ; el estado
	bit 0,a		;97ad   ; bit 0: es la de linea
	jr z,linea_de_corte_no		;97af   ; vuelve a mirar S#0
	ld a,001h		;97b1   ; avisa
	ld (0dd43h),a		;97b3   ; 0xDD43 ha pasado por la linea del corte
linea_de_corte_no:		; Vuelve a mirar S#0
	xor a			;97b6
	ld e,00fh		;97b7   ; R#15
	out (c),a		;97b9
	ld a,080h		;97bb
	or e			;97bd
	out (c),a		;97be
	xor a			;97c0
	ld (0d3b6h),a		;97c1   ; 0xD3B6 dentro de la interrupcion
linea_de_corte_fin:		; Devuelve los registros
	pop bc			;97c4
	pop af			;97c5
	ret			;97c6
escribe_reg_di:		; Sin tocar las interrupciones
	ld b,a			;97c7
	ld a,(0c429h)		;97c8   ; 0xC429 el puerto del VDP
	inc a			;97cb
	ld c,a			;97cc
	ld a,b			;97cd
	out (c),a		;97ce
	ld a,080h		;97d0
	or e			;97d2
	out (c),a		;97d3
	ret			;97d5
espera_cuadro:		; Hasta la siguiente interrupcion
	push af			;97d6
	xor a			;97d7
	ld (0cc3dh),a		;97d8   ; 0xCC3D ha pasado un cuadro
espera_cuadro_97DB:
	ld a,(0cc3dh)		;97db   ; 0xCC3D ha pasado un cuadro
	and a			;97de
	jr z,espera_cuadro_97DB		;97df
	pop af			;97e1
	ret			;97e2
espera_linea:		; Hasta que el haz pase por la linea del corte
	push af			;97e3
	xor a			;97e4
	ld (0dd43h),a		;97e5   ; 0xDD43 ha pasado por la linea del corte
espera_linea_97E8:
	ld a,(0dd43h)		;97e8   ; 0xDD43 ha pasado por la linea del corte
	and a			;97eb
	jr z,espera_linea_97E8		;97ec
	pop af			;97ee
pon_linea_de_corte:		; Por debajo de la bola, si cabe
	di			;97ef
	push af			;97f0   ; guarda los registros
	push bc			;97f1
	push de			;97f2
	push hl			;97f3
	ld a,(0d09dh)		;97f4   ; 0xD09D linea en la que se corta la pantalla
	ld h,a			;97f7
	call se_ve_la_linea		;97f8   ; acarreo si la Y de H esta fuera de lo que se ve
	jr c,pon_linea_de_corte_981B		;97fb
	ld a,(0d09dh)		;97fd   ; 0xD09D linea en la que se corta la pantalla
	ld b,a			;9800
	ld a,(0c0ebh)		;9801   ; 0xC0EB la linea que se ve arriba
	sub b			;9804
	jr nc,pon_linea_de_corte_9809		;9805
	neg		;9807   ; en positivo
pon_linea_de_corte_9809:
	cp 019h		;9809   ; la bola esta cerca del borde de arriba?
	jr c,pon_linea_de_corte_981B		;980b
	ld a,(0c0ebh)		;980d   ; 0xC0EB la linea que se ve arriba
	add a,0d4h		;9810
	sub b			;9812
	jr nc,pon_linea_de_corte_9817		;9813
	neg		;9815   ; en positivo
pon_linea_de_corte_9817:
	cp 019h		;9817   ; o del de abajo?
	jr nc,pon_linea_de_corte_9823		;9819
pon_linea_de_corte_981B:
	ld a,(0c0ebh)		;981b   ; 0xC0EB la linea que se ve arriba
	add a,019h		;981e   ; entonces, en la linea 25
	ld (0d09dh),a		;9820   ; 0xD09D linea en la que se corta la pantalla
pon_linea_de_corte_9823:
	ld a,(0d09dh)		;9823   ; 0xD09D linea en la que se corta la pantalla
	ld e,013h		;9826   ; R#19
	call escribe_reg		;9828   ; r#E = A
	ei			;982b
	pop hl			;982c   ; los recupera
	pop de			;982d
	pop bc			;982e
	pop af			;982f
	ret			;9830
espera_b:		; B cuadros
	call espera_cuadro		;9831   ; hasta la siguiente interrupcion
	djnz espera_b		;9834   ; b cuadros
	ret			;9836
pon_banco:		; A: el que se ve en 0x4000
	di			;9837
	ld (0d3b5h),a		;9838   ; 0xD3B5 el banco que hay en 0x4000
	ld (06000h),a		;983b   ; 0x6000 el banco de 0x4000
	ei			;983e
	ret			;983f
vuelve_al_banco:		; El que habia antes de la interrupcion
	di			;9840
	push af			;9841
	ld a,(0d3b5h)		;9842   ; 0xD3B5 el banco que hay en 0x4000
	ld (06000h),a		;9845   ; 0x6000 el banco de 0x4000
	pop af			;9848
	ei			;9849
	ret			;984a
suena:		; A: la pista. Salta al banco 2 y vuelve
	push bc			;984b
	ld b,a			;984c
	ld a,(0d3b5h)		;984d   ; 0xD3B5 el banco que hay en 0x4000
	push af			;9850
	ld a,002h		;9851   ; banco 2
	call pon_banco		;9853   ; a
	ld a,b			;9856
	call 04b03h		;9857   ; b02 e_suena
	pop af			;985a
	call pon_banco		;985b   ; a
	pop bc			;985e
	ret			;985f
azar:		; Once vueltas: cada una mete un bit que sale de otros cuatro
	push bc			;9860
	push hl			;9861
	ld b,00bh		;9862   ; once bits
	ld hl,(0d31ah)		;9864   ; 0xD31A el azar
azar_9867:
	add hl,hl			;9867
	rla			;9868
	rla			;9869
	xor l			;986a
	rla			;986b
	xor l			;986c
	srl a		;986d   ; entre 2
	srl a		;986f   ; entre 4
	cpl			;9871
	and 001h		;9872
	or l			;9874
	ld l,a			;9875
	djnz azar_9867		;9876
	ld (0d31ah),hl		;9878   ; 0xD31A el azar
	pop hl			;987b
	pop bc			;987c
	ret			;987d

; ----------------------------------------------------------------------
; ===== EL CAMPO, QUE CORRE =====
; ----------------------------------------------------------------------
campo_en_blanco:		; Sube el campo de la memoria y lo deja listo
	ld de,0c429h		;987e   ; 0xC429 el puerto del VDP
	ld (0c0f2h),de		;9881   ; 0xC0F2 por que fila va el mapa
	ld a,001h		;9885   ; hoyo alto
	ld (0c0eah),a		;9887   ; 0xC0EA si el hoyo es alto (39 filas) o no (27)
	ld l,000h		;988a
	ld b,01bh		;988c   ; 27 filas
campo_en_blanco_fila:		; Una fila cada vez
	ld a,(0c0ebh)		;988e   ; 0xC0EB la linea que se ve arriba
	sub 008h		;9891
	srl a		;9893   ; entre 2
	srl a		;9895   ; entre 4
	srl a		;9897   ; entre 8
	ld h,a			;9899
	call columna_del_marcador		;989a   ; diez casillas lisas
	xor a			;989d
	call corre_ocho		;989e   ; una fila de casillas. Acarreo si no hay mas campo
	djnz campo_en_blanco_fila		;98a1   ; una fila cada vez
	call marco_del_marcador		;98a3   ; borra el marcador y pinta los bordes
	and a			;98a6
	ret			;98a7
columna_del_marcador:		; Diez casillas lisas
	ld a,(0cc3ah)		;98a8   ; 0xCC3A de que hoja salen las casillas: 0 el campo, 1 la golfista, 2 el marcador, 3 las letras
	push af			;98ab
	push bc			;98ac
	push hl			;98ad
	ld a,002h		;98ae   ; la del marcador
	ld (0cc3ah),a		;98b0   ; 0xCC3A de que hoja salen las casillas: 0 el campo, 1 la golfista, 2 el marcador, 3 las letras
	ld de,098c7h		;98b3
	ld b,00ah		;98b6   ; diez casillas
columna_del_marcador_98B8:
	ld a,(de)			;98b8
	call casilla		;98b9   ; a
	inc de			;98bc
	inc l			;98bd
	djnz columna_del_marcador_98B8		;98be
	pop hl			;98c0
	pop bc			;98c1
	pop af			;98c2
	ld (0cc3ah),a		;98c3   ; 0xCC3A de que hoja salen las casillas: 0 el campo, 1 la golfista, 2 el marcador, 3 las letras
	ret			;98c6

; ----------------------------------------------------------------------
; DATOS x_fila_vacia: Una fila del marcador, vacia
;   0x98c7..0x98d1  (10 bytes)
DATA_x_fila_vacia:
	defb 0f2h,09fh,09fh,09fh,09fh,09fh,09fh,09fh,09fh,00fh	; 98c7  ..........

; ======================================================================
; CODIGO 0x98d1..0x9aae  (477 bytes)
; ======================================================================


repinta_campo:		; Desde la fila que toque
	xor a			;98d1
	ld (0c0ebh),a		;98d2   ; 0xC0EB la linea que se ve arriba
	ld (0cc3ah),a		;98d5   ; 0xCC3A de que hoja salen las casillas: 0 el campo, 1 la golfista, 2 el marcador, 3 las letras
	call apaga		;98d8   ; la pantalla
	ld b,000h		;98db
	ld c,017h		;98dd   ; R#23
	call 00047h		;98df   ; BIOS WRTVDP - Writes data in the VDP-register | WRTVDP
	ld de,(0c0f2h)		;98e2   ; 0xC0F2 por que fila va el mapa
	call pinta_mapa		;98e6   ; 27 filas de 21 casillas, desde DE
	call enciende		;98e9   ; la pantalla
	jp pon_bandera		;98ec   ; la del agujero, en el hoyo o en el green
pinta_campo_entero:		; Desde arriba, sin correr
	xor a			;98ef
	ld (0c0ebh),a		;98f0   ; 0xC0EB la linea que se ve arriba
	ld (0cc3ah),a		;98f3   ; 0xCC3A de que hoja salen las casillas: 0 el campo, 1 la golfista, 2 el marcador, 3 las letras
	ld (0d66ch),a		;98f6   ; 0xD66C lo que ha corrido el campo hacia abajo
	ld b,a			;98f9
	ld c,017h		;98fa
	call 00047h		;98fc   ; BIOS WRTVDP - Writes data in the VDP-register | WRTVDP
	ld de,0c0f6h		;98ff   ; 0xC0F6 el mapa del hoyo, en filas de 21
	ld (0c0f2h),de		;9902   ; 0xC0F2 por que fila va el mapa
	ld a,(0c0eah)		;9906   ; 0xC0EA si el hoyo es alto (39 filas) o no (27)
	and a			;9909   ; ¿hoyo corto?
	jr z,pinta_mapa		;990a   ; 27 filas de 21 casillas, desde DE
	ld a,060h		;990c   ; los altos empiezan 96 lineas mas abajo
	ld (0d66ch),a		;990e   ; 0xD66C lo que ha corrido el campo hacia abajo
	ld de,0c1f2h		;9911   ; 0xC1F2 el mapa del hoyo, desde la fila 12
	ld (0c0f2h),de		;9914   ; 0xC0F2 por que fila va el mapa
pinta_mapa:		; 27 filas de 21 casillas, desde DE
	ld hl,0000ah		;9918   ; fila 0, columna 10
	ld c,01bh		;991b   ; 27 filas
pinta_filas:		; C filas de 21
	ld b,015h		;991d   ; 21 casillas
pinta_filas_991F:
	ld a,(de)			;991f
	call casilla		;9920   ; a
	inc de			;9923
	inc l			;9924
	djnz pinta_filas_991F		;9925
	inc h			;9927
	ld l,00ah		;9928   ; desde la columna 10
	dec c			;992a
	jr nz,pinta_filas		;992b   ; c filas de 21
	ret			;992d
corre_al_hoyo_siguiente:		; Sube hasta el borde y entra en el que viene
	xor a			;992e   ; la hoja del campo
	ld (0cc3ah),a		;992f   ; 0xCC3A de que hoja salen las casillas: 0 el campo, 1 la golfista, 2 el marcador, 3 las letras
corre_hasta_arriba:		; Lo que quede de este
	call corre_ocho		;9932   ; una fila de casillas. Acarreo si no hay mas campo
	jr nc,corre_hasta_arriba		;9935   ; lo que quede de este
	ld a,(0c0edh)		;9937   ; 0xC0ED el hoyo, de 0 a 17
	cp 012h		;993a   ; ¿ya van los 18?
	ret nc			;993c
	ld a,(0d329h)		;993d   ; 0xD329 si es la demostracion
	and a			;9940   ; ¿es una partida?
	jr z,corre_carga_el_siguiente		;9941   ; ya no queda
	ld a,(0c0eah)		;9943   ; 0xC0EA si el hoyo es alto (39 filas) o no (27)
	and a			;9946   ; ¿hoyo corto?
	jr z,corre_carga_el_siguiente		;9947   ; ya no queda
	ld b,05ah		;9949   ; 90 cuadros
corre_hasta_arriba_994B:
	call espera_b_o_tecla		;994b   ; b cuadros, o hasta que se pulse
	cp 0ffh		;994e
	scf			;9950   ; se ha pulsado
	ret z			;9951
	ld a,b			;9952
	dec b			;9953
	and a			;9954
	jr nz,corre_hasta_arriba_994B		;9955
corre_carga_el_siguiente:		; Ya no queda: el otro
	call carga_hoyo		;9957   ; el mapa del hoyo, el del green y donde estan el agujero y el tee
	ld hl,0c32dh		;995a   ; 0xC32D el mapa, la ultima fila de un hoyo corto
	ld a,(0c0eah)		;995d   ; 0xC0EA si el hoyo es alto (39 filas) o no (27)
	and a			;9960   ; ¿hoyo corto?
	push af			;9961
	jr z,corre_carga_el_siguiente_9967		;9962
	ld hl,0c429h		;9964   ; 0xC429 el puerto del VDP
corre_carga_el_siguiente_9967:
	ld (0c0f2h),hl		;9967   ; 0xC0F2 por que fila va el mapa
	ld b,01bh		;996a
	ld a,001h		;996c   ; hoyo alto
	ld (0c0eah),a		;996e   ; 0xC0EA si el hoyo es alto (39 filas) o no (27)
	dec a			;9971
corre_27_filas:		; Una pantalla entera
	call corre_ocho		;9972   ; una fila de casillas. Acarreo si no hay mas campo
	djnz corre_27_filas		;9975   ; una pantalla entera
	pop af			;9977
	ld (0c0eah),a		;9978   ; 0xC0EA si el hoyo es alto (39 filas) o no (27)
	ld a,000h		;997b
	jr z,corre_27_filas_9981		;997d
	ld a,060h		;997f
corre_27_filas_9981:
	ld (0d66ch),a		;9981   ; 0xD66C lo que ha corrido el campo hacia abajo
	call pon_bandera		;9984   ; la del agujero, en el hoyo o en el green
	and a			;9987
	ret			;9988
corre_ocho:		; Una fila de casillas. Acarreo si no hay mas campo
	push bc			;9989
	ld b,a			;998a
	xor a			;998b   ; la hoja del campo
	ld (0cc3ah),a		;998c   ; 0xCC3A de que hoja salen las casillas: 0 el campo, 1 la golfista, 2 el marcador, 3 las letras
	ld a,(0c0eah)		;998f   ; 0xC0EA si el hoyo es alto (39 filas) o no (27)
	and a			;9992   ; ¿hoyo corto?
	ld a,b			;9993
	pop bc			;9994
	scf			;9995
	ret z			;9996
	push hl			;9997
	push de			;9998
	push bc			;9999
	push af			;999a
	and a			;999b
	jr z,corre_ocho_99A5		;999c
	call corre_abajo		;999e   ; una fila mas abajo, si la hay
	jr c,corre_ocho_99BD		;99a1
	jr corre_ocho_99AA		;99a3
corre_ocho_99A5:
	call corre_arriba		;99a5   ; una fila mas arriba, si la hay
	jr c,corre_ocho_99BD		;99a8
corre_ocho_99AA:
	pop af			;99aa
	ld c,004h		;99ab   ; cuatro veces dos lineas
corre_ocho_99AD:
	ld b,001h		;99ad   ; 1 cuadros
	call espera_b		;99af   ; b cuadros
	call corre_dos		;99b2   ; dos lineas
	dec c			;99b5
	jr nz,corre_ocho_99AD		;99b6
	pop bc			;99b8
	pop de			;99b9
	pop hl			;99ba
	and a			;99bb
	ret			;99bc
corre_ocho_99BD:
	pop af			;99bd
	pop bc			;99be
	pop de			;99bf
	pop hl			;99c0
	scf			;99c1   ; no hay mas campo
	ret			;99c2
corre_abajo:		; Una fila mas abajo, si la hay
	ld hl,(0c0f2h)		;99c3   ; 0xC0F2 por que fila va el mapa
	push hl			;99c6
	ld bc,0c1f2h		;99c7   ; 0xC1F2 el mapa del hoyo, desde la fila 12
	and a			;99ca
	sbc hl,bc		;99cb
	pop hl			;99cd
	scf			;99ce
	ret z			;99cf
	ld bc,00015h		;99d0   ; una fila de 21
	add hl,bc			;99d3
	ld (0c0f2h),hl		;99d4   ; 0xC0F2 por que fila va el mapa
	ld de,00222h		;99d7   ; 26 filas mas abajo: la que asoma
	add hl,de			;99da
	ex de,hl			;99db
	ld a,(0c0ebh)		;99dc   ; 0xC0EB la linea que se ve arriba
	add a,0d8h		;99df   ; 216 lineas
	ld l,00ah		;99e1
	srl a		;99e3   ; entre 2
	srl a		;99e5   ; entre 4
	srl a		;99e7   ; entre 8
	ld h,a			;99e9
	ld c,001h		;99ea
	call pinta_filas		;99ec   ; c filas de 21
	and a			;99ef
	ret			;99f0
corre_arriba:		; Una fila mas arriba, si la hay
	ld hl,(0c0f2h)		;99f1   ; 0xC0F2 por que fila va el mapa
	push hl			;99f4
	ld bc,0c0f6h		;99f5   ; 0xC0F6 el mapa del hoyo, en filas de 21
	sbc hl,bc		;99f8
	pop hl			;99fa
	scf			;99fb   ; ya esta arriba del todo
	ret z			;99fc
	ld bc,00015h		;99fd
	and a			;9a00
	sbc hl,bc		;9a01
	ld (0c0f2h),hl		;9a03   ; 0xC0F2 por que fila va el mapa
	ex de,hl			;9a06
	ld a,(0c0ebh)		;9a07   ; 0xC0EB la linea que se ve arriba
	sub 008h		;9a0a
	ld l,00ah		;9a0c
	srl a		;9a0e   ; entre 2
	srl a		;9a10   ; entre 4
	srl a		;9a12   ; entre 8
	ld h,a			;9a14
	ld c,001h		;9a15
	call pinta_filas		;9a17   ; c filas de 21
	and a			;9a1a
	ret			;9a1b
corre_dos:		; Dos lineas: R#23
	push af			;9a1c
	push bc			;9a1d
	push hl			;9a1e
	and a			;9a1f
	ld a,(0c0ebh)		;9a20   ; 0xC0EB la linea que se ve arriba
	jr z,corre_dos_9A33		;9a23
	inc a			;9a25
	inc a			;9a26
	push af			;9a27
	ld a,(0d66ch)		;9a28   ; 0xD66C lo que ha corrido el campo hacia abajo
	inc a			;9a2b
	inc a			;9a2c
	ld (0d66ch),a		;9a2d   ; 0xD66C lo que ha corrido el campo hacia abajo
	pop af			;9a30
	jr corre_dos_9A3F		;9a31
corre_dos_9A33:
	dec a			;9a33
	dec a			;9a34
	push af			;9a35
	ld a,(0d66ch)		;9a36   ; 0xD66C lo que ha corrido el campo hacia abajo
	dec a			;9a39
	dec a			;9a3a
	ld (0d66ch),a		;9a3b   ; 0xD66C lo que ha corrido el campo hacia abajo
	pop af			;9a3e
corre_dos_9A3F:
	ld (0c0ebh),a		;9a3f   ; 0xC0EB la linea que se ve arriba
	ld b,a			;9a42
	ld c,017h		;9a43   ; R#23
	call 00047h		;9a45   ; BIOS WRTVDP - Writes data in the VDP-register | WRTVDP
	pop hl			;9a48
	pop bc			;9a49
	pop af			;9a4a
	ret			;9a4b
mira_el_campo:		; Con la direccion hacia abajo desde el ultimo palo: ensena el hoyo hasta el final, y espera
	call quita_flecha		;9a4c   ; devuelve lo que habia debajo
	ld a,(0c0ddh)		;9a4f   ; 0xC0DD a quien le toca: 0 o 1
	push af			;9a52
	call quita_bola		;9a53   ; devuelve lo que habia debajo
	pop af			;9a56
	push af			;9a57
	xor 001h		;9a58   ; el otro
	ld (0c0ddh),a		;9a5a   ; 0xC0DD a quien le toca: 0 o 1
	call quita_bola		;9a5d   ; devuelve lo que habia debajo
	pop af			;9a60
	ld (0c0ddh),a		;9a61   ; 0xC0DD a quien le toca: 0 o 1
mira_el_campo_9A64:
	xor a			;9a64
	call corre_ocho		;9a65   ; una fila de casillas. Acarreo si no hay mas campo
	jr nc,mira_el_campo_9A64		;9a68
	xor a			;9a6a
	ld (0d66ch),a		;9a6b   ; 0xD66C lo que ha corrido el campo hacia abajo
	call pon_bandera		;9a6e   ; la del agujero, en el hoyo o en el green
	call pinta_marcador		;9a71   ; los puntos, los golpes y el viento
	ld de,09aaeh		;9a74   ; PUSH TRIGER KEY
	ld hl,00e02h		;9a77   ; fila 14, columna 2
	call letrero		;9a7a   ; DE
mira_el_campo_9A7D:
	call cambia_el_viento		;9a7d   ; cada 180 cuadros, si el azar cae cerca de lo que hay
	call mando		;9a80   ; a
	jr z,mira_el_campo_9A7D		;9a83
	cp 0ffh		;9a85   ; ¿el boton?
	jr nz,mira_el_campo_9A7D		;9a87
	call borra_marcador		;9a89   ; 64 x 256 puntos, azules
mira_el_campo_9A8C:
	ld a,001h		;9a8c
	call corre_ocho		;9a8e   ; una fila de casillas. Acarreo si no hay mas campo
	jr nc,mira_el_campo_9A8C		;9a91
	ld a,060h		;9a93
	ld (0d66ch),a		;9a95   ; 0xD66C lo que ha corrido el campo hacia abajo
	ld hl,0d65dh		;9a98   ; 0xD65D sitio en el que se vio
	ld (hl),000h		;9a9b
	ld de,0d65eh		;9a9d   ; 0xD65E sitio en el que se vio
	ld bc,00003h		;9aa0
	ldir		;9aa3   ; copiado
	call pinta_la_bola		;9aa5   ; donde toque, mas grande cuanto mas alta
	call pinta_flecha		;9aa8   ; a 16 puntos de la bola
	jp espera_a_soltar		;9aab   ; hasta que no se pulse nada

; ----------------------------------------------------------------------
; DATOS x_push_triger: "PUSH TRIGER KEY", con una G de menos
;   0x9aae..0x9ac1  (19 bytes)
DATA_x_push_triger:
	defb 09fh,050h,055h,053h,048h,00ah,054h,052h,049h,047h,045h,052h,00ah,09fh,09fh,04bh	; 9aae  .PUSH.TRIGER...K
	defb 045h,059h,0ffh	; 9abe

; ======================================================================
; CODIGO 0x9ac1..0x9beb  (298 bytes)
; ======================================================================


acerca_el_green:		; Cambia a la vista de cerca
	ld a,(0d3b5h)		;9ac1   ; 0xD3B5 el banco que hay en 0x4000
	push af			;9ac4
	xor a			;9ac5   ; la hoja del campo
	ld (0cc3ah),a		;9ac6   ; 0xCC3A de que hoja salen las casillas: 0 el campo, 1 la golfista, 2 el marcador, 3 las letras
	ld (0d683h),a		;9ac9   ; 0xD683 si esta pintada la bola del 1
	ld (0d684h),a		;9acc   ; 0xD684 si esta pintada la bola del 2
	inc a			;9acf
	ld (0c0e4h),a		;9ad0   ; 0xC0E4 si se ve el green de cerca
	call carga_hoja_del_green		;9ad3   ; las casillas de la vista de cerca
	call apaga		;9ad6   ; la pantalla
	ld de,0d3b9h		;9ad9   ; 0xD3B9 el mapa del green, de cerca
	ld hl,0000ah		;9adc
	call con_scroll		;9adf   ; HL
	ld c,01bh		;9ae2
	call pinta_filas		;9ae4   ; c filas de 21
	call enciende		;9ae7   ; la pantalla
	call pon_bandera		;9aea   ; la del agujero, en el hoyo o en el green
	call pinta_marcador		;9aed   ; los puntos, los golpes y el viento
	pop af			;9af0
	jp pon_banco		;9af1   ; a
aleja_el_green:		; Vuelve a la vista del hoyo entero
	ld a,(0d3b5h)		;9af4   ; 0xD3B5 el banco que hay en 0x4000
	push af			;9af7
	call carga_hoja_del_campo		;9af8   ; la de EAST o la de WEST
	xor a			;9afb   ; la hoja del campo
	ld (0cc3ah),a		;9afc   ; 0xCC3A de que hoja salen las casillas: 0 el campo, 1 la golfista, 2 el marcador, 3 las letras
	ld (0d683h),a		;9aff   ; 0xD683 si esta pintada la bola del 1
	ld (0d684h),a		;9b02   ; 0xD684 si esta pintada la bola del 2
	ld (0c0e4h),a		;9b05   ; 0xC0E4 si se ve el green de cerca
	ld (0d694h),a		;9b08   ; 0xD694 si se acaba de ver el green de cerca
	call marco_del_marcador		;9b0b   ; borra el marcador y pinta los bordes
	call repinta_campo		;9b0e   ; desde la fila que toque
	pop af			;9b11
	jp pon_banco		;9b12   ; a
corre_varias:		; B filas
	push af			;9b15
	push bc			;9b16
	ld a,(0c0ddh)		;9b17   ; 0xC0DD a quien le toca: 0 o 1
	push af			;9b1a
	call quita_bola		;9b1b   ; devuelve lo que habia debajo
	pop af			;9b1e
	push af			;9b1f
	xor 001h		;9b20
	ld (0c0ddh),a		;9b22   ; 0xC0DD a quien le toca: 0 o 1
	call quita_bola		;9b25   ; devuelve lo que habia debajo
	pop af			;9b28
	ld (0c0ddh),a		;9b29   ; 0xC0DD a quien le toca: 0 o 1
	call borra_marcador		;9b2c   ; 64 x 256 puntos, azules
	pop bc			;9b2f
	pop af			;9b30
corre_varias_9B31:
	call corre_ocho		;9b31   ; una fila de casillas. Acarreo si no hay mas campo
	jr c,corre_varias_9B38		;9b34
	djnz corre_varias_9B31		;9b36
corre_varias_9B38:
	call pon_bandera		;9b38   ; la del agujero, en el hoyo o en el green
	ld a,(0c0ddh)		;9b3b   ; 0xC0DD a quien le toca: 0 o 1
	push af			;9b3e
	and a			;9b3f   ; ¿juega el 1?
	ld a,000h		;9b40
	jr nz,corre_varias_9B45		;9b42
	inc a			;9b44
corre_varias_9B45:
	ld (0c0ddh),a		;9b45   ; 0xC0DD a quien le toca: 0 o 1
	call pinta_la_bola		;9b48   ; donde toque, mas grande cuanto mas alta
	pop af			;9b4b
	ld (0c0ddh),a		;9b4c   ; 0xC0DD a quien le toca: 0 o 1
	call pinta_la_bola		;9b4f   ; donde toque, mas grande cuanto mas alta
	jp pinta_flecha		;9b52   ; a 16 puntos de la bola

; ----------------------------------------------------------------------
; ===== LA GOLFISTA =====
; ----------------------------------------------------------------------
marco_de_la_golfista:		; El hueco en el que sale
	call borra_marcador		;9b55   ; 64 x 256 puntos, azules
	call pinta_marcador		;9b58   ; los puntos, los golpes y el viento
	call pinta_la_barra_y_el_palo		;9b5b   ; POWER, CURVE, CLUB y LIE
	ld hl,0cc3eh		;9b5e   ; 0xCC3E lo que hay puesto de la golfista
	ld de,0cc3fh		;9b61
	ld bc,00037h		;9b64   ; 56 casillas
	ld (hl),0ffh		;9b67   ; ninguna puesta
	ldir		;9b69   ; copiado
	call marco_arriba_y_abajo		;9b6b   ; el cielo y la hierba
	call quita_flecha		;9b6e   ; devuelve lo que habia debajo
	xor a			;9b71   ; sin poner
	ld (0d5f3h),a		;9b72   ; 0xD5F3 si esta puesta la marca del efecto
	inc a			;9b75
	ld (0cc3ah),a		;9b76   ; 0xCC3A de que hoja salen las casillas: 0 el campo, 1 la golfista, 2 el marcador, 3 las letras
	ret			;9b79
anima_golfista:		; Cuatro series: el putter, el sand wedge, el golpe flojo y el fuerte
	call marco_de_la_golfista		;9b7a   ; el hueco en el que sale
	ld hl,09c20h		;9b7d   ; el putter
	ld a,(0c0e0h)		;9b80   ; 0xC0E0 el palo
	cp 011h		;9b83   ; el 17 y el 18
	jr nc,anima_otra		;9b85   ; dibujo y cuadros, hasta un FF
	ld hl,09c11h		;9b87   ; el wedge pequeno
	cp 00fh		;9b8a   ; ¿el PW?
	jr nc,anima_otra		;9b8c   ; dibujo y cuadros, hasta un FF
	ld a,(0c0e1h)		;9b8e   ; con menos de 20 de potencia
	cp 014h		;9b91   ; menos de 20?
	jr c,anima_otra		;9b93   ; dibujo y cuadros, hasta un FF
	ld hl,09c00h		;9b95
	cp 023h		;9b98   ; con menos de 35
	jr c,anima_otra		;9b9a   ; dibujo y cuadros, hasta un FF
	ld hl,09bebh		;9b9c
anima_otra:		; Dibujo y cuadros, hasta un FF
	push hl			;9b9f
	ld a,(hl)			;9ba0
	call pinta_golfista		;9ba1   ; a
	pop hl			;9ba4
	inc hl			;9ba5
	ld b,(hl)			;9ba6
	inc hl			;9ba7
	call espera_b		;9ba8   ; b cuadros
	ld a,(hl)			;9bab
	inc a			;9bac
	jr nz,anima_otra		;9bad   ; dibujo y cuadros, hasta un FF
	ld a,002h		;9baf   ; banco 2
	call pon_banco		;9bb1   ; y al dar, el sonido del golpe
	ld b,00fh		;9bb4   ; el de la arena
	ld a,(0cc76h)		;9bb6   ; 0xCC76 donde esta la bola: 1 el tee, 2 rough, 3 bunker, 4 agua, 5 fuera, 7 green, 8 dentro
	cp 003h		;9bb9   ; en la arena suena distinto
	jr z,anima_otra_9BE2		;9bbb
	ld b,014h		;9bbd   ; el del putter
	ld a,(0c0e0h)		;9bbf   ; 0xC0E0 el palo
	cp 011h		;9bc2   ; ¿el putter?
	jr nc,anima_otra_9BE2		;9bc4   ; y con el putter
	ld b,00eh		;9bc6   ; el de las maderas
	cp 006h		;9bc8   ; ¿un hierro?
	jr c,anima_otra_9BCE		;9bca
	ld b,012h		;9bcc   ; con efecto hacia atras suena mas seco
anima_otra_9BCE:
	ld a,(0c0e1h)		;9bce   ; 0xC0E1 la potencia, de 0 a 47
	cp 014h		;9bd1   ; menos de 20?
	jr c,anima_otra_9BE2		;9bd3
	ld a,(0d66eh)		;9bd5   ; 0xD66E la barra del efecto
	cp 014h		;9bd8   ; sin efecto hacia atras
	jr nc,anima_otra_9BE2		;9bda
	dec b			;9bdc
	cp 008h		;9bdd   ; mucho efecto
	jr c,anima_otra_9BE2		;9bdf
	dec b			;9be1
anima_otra_9BE2:
	ld a,b			;9be2
	call suena		;9be3   ; a
	ld a,001h		;9be6
	jp pon_banco		;9be8   ; a

; ----------------------------------------------------------------------
; DATOS t_golpe_fuerte: La golfista: dibujo y cuadros, hasta un FF
;   0x9beb..0x9c00  (21 bytes)
DATA_t_golpe_fuerte:
	defb 000h,010h,001h,008h,002h,008h,003h,00ch,004h,012h,005h,004h,006h,004h,007h,004h	; 9beb  ................
	defb 008h,004h,009h,001h,0ffh	; 9bfb

; ----------------------------------------------------------------------
; DATOS t_golpe_medio: Lo mismo, con menos vuelta
;   0x9c00..0x9c11  (17 bytes)
DATA_t_golpe_medio:
	defb 000h,010h,001h,008h,002h,00ah,003h,012h,005h,004h,006h,005h,007h,006h,008h,001h	; 9c00  ................
	defb 0ffh	; 9c10

; ----------------------------------------------------------------------
; DATOS t_golpe_corto: Lo mismo, para el golpe flojo
;   0x9c11..0x9c20  (15 bytes)
DATA_t_golpe_corto:
	defb 000h,010h,001h,008h,002h,00ah,003h,012h,005h,007h,006h,006h,007h,001h,0ffh	; 9c11  ...............

; ----------------------------------------------------------------------
; DATOS t_golpe_putter: Lo mismo, con el putter
;   0x9c20..0x9c29  (9 bytes)
DATA_t_golpe_putter:
	defb 00ah,018h,00bh,012h,00ah,006h,00ch,001h,0ffh	; 9c20  .........

; ======================================================================
; CODIGO 0x9c29..0x9c89  (96 bytes)
; ======================================================================


pinta_golfista:		; A: el dibujo. Solo cambia las casillas distintas
	add a,a			;9c29   ; x2
	ld e,a			;9c2a
	ld d,000h		;9c2b
	ld hl,09c89h		;9c2d
	add hl,de			;9c30   ; dos bytes por dibujo
	ld e,(hl)			;9c31
	inc hl			;9c32
	ld d,(hl)			;9c33
	ld hl,00d01h		;9c34   ; fila 13, columna 1
	call con_scroll		;9c37   ; HL
	ld c,007h		;9c3a   ; siete filas
	ld ix,0cc3eh		;9c3c   ; 0xCC3E lo que hay puesto de la golfista
pinta_golfista_9C40:
	ld b,008h		;9c40   ; de ocho casillas
pinta_golfista_9C42:
	ld a,(de)			;9c42
	cp (ix+000h)		;9c43   ; ¿ya esta puesta?
	jr z,pinta_golfista_9C4E		;9c46
	ld (ix+000h),a		;9c48
	call casilla		;9c4b   ; a
pinta_golfista_9C4E:
	inc de			;9c4e
	inc ix		;9c4f
	inc l			;9c51
	djnz pinta_golfista_9C42		;9c52
	ld l,001h		;9c54
	inc h			;9c56
	ld a,h			;9c57
	cp 020h		;9c58   ; da la vuelta a la pagina?
	jr c,pinta_golfista_9C5E		;9c5a
	ld h,000h		;9c5c
pinta_golfista_9C5E:
	dec c			;9c5e
	jr nz,pinta_golfista_9C40		;9c5f
	ret			;9c61
marco_arriba_y_abajo:		; El cielo y la hierba
	ld a,001h		;9c62   ; la de la golfista
	ld (0cc3ah),a		;9c64   ; 0xCC3A de que hoja salen las casillas: 0 el campo, 1 la golfista, 2 el marcador, 3 las letras
	ld hl,00c01h		;9c67
	call con_scroll		;9c6a   ; HL
	ld b,008h		;9c6d
	xor a			;9c6f
	call ocho_iguales		;9c70   ; ocho veces la misma casilla
	ld a,002h		;9c73   ; la del marcador
	ld (0cc3ah),a		;9c75   ; 0xCC3A de que hoja salen las casillas: 0 el campo, 1 la golfista, 2 el marcador, 3 las letras
	ld hl,01401h		;9c78
	call con_scroll		;9c7b   ; HL
	ld b,008h		;9c7e
	ld a,02ch		;9c80   ; casilla 0x2C
ocho_iguales:		; Ocho veces la misma casilla
	call casilla		;9c82   ; a
	inc l			;9c85
	djnz ocho_iguales		;9c86   ; ocho veces la misma casilla
	ret			;9c88

; ----------------------------------------------------------------------
; DATOS t_golfista: Donde esta cada uno de los 13 dibujos
;   0x9c89..0x9ca3  (26 bytes)
DATA_t_golfista:
	defb 0a3h,09ch,0dbh,09ch,013h,09dh,04bh,09dh,083h,09dh,0bbh,09dh,0f3h,09dh,02bh,09eh	; 9c89  ......K.......+.
	defb 063h,09eh,09bh,09eh,0d3h,09eh,00bh,09fh,043h,09fh	; 9c99  c.......C.

; ----------------------------------------------------------------------
; DATOS d_golfista: Los 13, de 7 filas de 8 casillas de su hoja
;   0x9ca3..0x9f7b  (728 bytes)
DATA_d_golfista:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,002h,000h,000h,000h	; 9ca3  ................
	defb 000h,000h,000h,003h,004h,005h,000h,000h,000h,000h,000h,006h,007h,008h,000h,000h	; 9cb3  ................
	defb 000h,000h,000h,009h,00ah,00bh,000h,000h,000h,000h,000h,00ch,00dh,00eh,000h,000h	; 9cc3  ................
	defb 000h,000h,000h,00fh,010h,011h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9cd3  ................
	defb 000h,000h,000h,001h,002h,000h,000h,000h,000h,000h,000h,012h,013h,014h,000h,000h	; 9ce3  ................
	defb 000h,000h,000h,015h,016h,017h,000h,000h,000h,000h,000h,018h,019h,000h,000h,000h	; 9cf3  ................
	defb 000h,000h,01ah,01bh,01ch,01dh,000h,000h,000h,01eh,01fh,020h,021h,011h,000h,000h	; 9d03  ........... !...
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,002h,000h,000h,000h	; 9d13  ................
	defb 022h,023h,000h,024h,025h,026h,000h,000h,000h,027h,028h,029h,02ah,02bh,000h,000h	; 9d23  "#.$%&...'()*+..
	defb 000h,000h,000h,02ch,02dh,000h,000h,000h,000h,000h,000h,02eh,02fh,030h,000h,000h	; 9d33  ...,-......./0..
	defb 000h,000h,000h,020h,021h,011h,000h,000h,000h,000h,000h,000h,031h,032h,000h,000h	; 9d43  ... !.......12..
	defb 000h,000h,033h,034h,035h,000h,000h,000h,000h,000h,036h,037h,038h,026h,000h,000h	; 9d53  ..345.....678&..
	defb 000h,000h,000h,039h,03ah,02bh,000h,000h,000h,000h,000h,02ch,03bh,000h,000h,000h	; 9d63  ...9:+.....,....
	defb 000h,000h,000h,03ch,03dh,000h,000h,000h,000h,000h,000h,020h,03eh,03fh,000h,000h	; 9d73  ...<=...... >?..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,040h,041h,042h,042h,043h	; 9d83  ...........@ABBC
	defb 000h,000h,000h,044h,045h,026h,000h,000h,000h,000h,000h,046h,047h,02bh,000h,000h	; 9d93  ...DE&.....FG+..
	defb 000h,000h,000h,02ch,049h,000h,000h,000h,000h,000h,000h,04ah,04bh,000h,000h,000h	; 9da3  ...,I......JK...
	defb 000h,000h,000h,020h,04ch,04dh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9db3  ... LM..........
	defb 000h,04eh,000h,000h,04fh,000h,000h,000h,000h,000h,050h,051h,052h,053h,000h,000h	; 9dc3  .N..O.....PQRS..
	defb 000h,000h,054h,055h,056h,057h,000h,000h,000h,000h,000h,058h,059h,05ah,000h,000h	; 9dd3  ..TUVW.....XYZ..
	defb 000h,000h,000h,05bh,05ch,05dh,000h,000h,000h,000h,000h,05eh,05fh,060h,000h,000h	; 9de3  ...[\].....^_`..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0c5h,000h,000h,000h	; 9df3  ................
	defb 000h,000h,000h,061h,062h,000h,000h,000h,000h,000h,000h,063h,064h,065h,000h,000h	; 9e03  ...ab......cde..
	defb 000h,000h,000h,066h,067h,068h,000h,000h,000h,000h,000h,069h,06ah,06bh,000h,000h	; 9e13  ...fgh.....ijk..
	defb 000h,000h,000h,06ch,06dh,06eh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9e23  ...lmn..........
	defb 000h,000h,000h,000h,0c6h,000h,000h,06fh,000h,000h,000h,070h,071h,000h,072h,073h	; 9e33  .......o...pq.rs
	defb 000h,000h,000h,074h,075h,076h,077h,000h,000h,000h,000h,000h,078h,079h,000h,000h	; 9e43  ...tuvw.....xy..
	defb 000h,000h,000h,000h,07ah,07bh,000h,000h,000h,000h,000h,07ch,07dh,07eh,000h,000h	; 9e53  ....z{.....|}~..
	defb 000h,000h,07fh,080h,081h,000h,000h,000h,000h,000h,000h,082h,083h,084h,085h,000h	; 9e63  ................
	defb 000h,000h,000h,086h,087h,088h,000h,000h,000h,000h,000h,089h,08ah,08bh,000h,000h	; 9e73  ................
	defb 000h,000h,000h,000h,08ch,08dh,000h,000h,000h,000h,000h,000h,08eh,08fh,000h,000h	; 9e83  ................
	defb 000h,000h,000h,090h,091h,07eh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9e93  .....~..........
	defb 000h,000h,092h,093h,094h,000h,000h,000h,000h,000h,000h,095h,096h,097h,000h,000h	; 9ea3  ................
	defb 000h,000h,000h,098h,099h,09ah,000h,000h,000h,000h,000h,000h,09bh,09ch,000h,000h	; 9eb3  ................
	defb 000h,000h,000h,000h,09dh,09eh,000h,000h,000h,000h,000h,09fh,0a0h,07eh,000h,000h	; 9ec3  .............~..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9ed3  ................
	defb 000h,000h,000h,0a1h,0a2h,0a3h,000h,000h,000h,000h,000h,0a4h,0a5h,0a6h,000h,000h	; 9ee3  ................
	defb 000h,000h,000h,0a7h,0a8h,0a9h,000h,000h,000h,000h,000h,0aah,0abh,000h,000h,000h	; 9ef3  ................
	defb 000h,000h,000h,0ach,0adh,0aeh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9f03  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0a1h,0a2h,0a3h,000h,000h	; 9f13  ................
	defb 000h,000h,000h,0afh,0b0h,0b1h,000h,000h,000h,000h,000h,0b2h,0b3h,0a9h,000h,000h	; 9f23  ................
	defb 000h,000h,000h,0b4h,0b5h,0b6h,000h,000h,000h,000h,000h,0b7h,0b8h,0aeh,000h,000h	; 9f33  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9f43  ................
	defb 000h,000h,000h,0b9h,0bah,0bbh,000h,000h,000h,000h,000h,0bch,0bdh,0beh,000h,000h	; 9f53  ................
	defb 000h,000h,000h,0a7h,0bfh,0c0h,000h,000h,000h,000h,000h,0c1h,0c2h,0c3h,000h,000h	; 9f63  ................
	defb 000h,000h,000h,0ach,0b8h,0c4h,000h,000h	; 9f73  ........

; ======================================================================
; CODIGO 0x9f7b..0xa12a  (431 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== EL MARCADOR =====
; ----------------------------------------------------------------------
pinta_marcador:		; Los puntos, los golpes y el viento
	ld a,002h		;9f7b   ; la del marcador
	ld (0cc3ah),a		;9f7d   ; 0xCC3A de que hoja salen las casillas: 0 el campo, 1 la golfista, 2 el marcador, 3 las letras
	ld de,0a12ah		;9f80   ; el marco y los letreros
	ld hl,00001h		;9f83
	ld c,00ch		;9f86   ; doce filas
	call con_scroll		;9f88   ; HL
	call c_filas_de_ocho		;9f8b   ; c filas de ocho casillas
	call pinta_viento		;9f8e   ; o la cuesta, en el green
	call pinta_puntos		;9f91   ; lo de cada uno contra el par, con su signo
	jp pinta_golpes		;9f94   ; los de este hoyo
pinta_viento:		; O la cuesta, en el green
	ld de,0a18ah		;9f97   ; GREEN
	ld a,(0c0e4h)		;9f9a   ; 0xC0E4 si se ve el green de cerca
	and a			;9f9d   ; ¿se ve el hoyo entero?
	jr z,pinta_viento_9FA3		;9f9e
	ld de,0a192h		;9fa0   ; WIND
pinta_viento_9FA3:
	ld hl,00904h		;9fa3
	call con_scroll		;9fa6   ; HL
	ld a,002h		;9fa9   ; la del marcador
	ld (0cc3ah),a		;9fab   ; 0xCC3A de que hoja salen las casillas: 0 el campo, 1 la golfista, 2 el marcador, 3 las letras
	ld b,004h		;9fae
	call b_casillas		;9fb0   ; b casillas seguidas, desde DE
	ld a,(0c0e4h)		;9fb3   ; 0xC0E4 si se ve el green de cerca
	and a			;9fb6   ; ¿se ve el hoyo entero?
	jr nz,pinta_viento_flecha		;9fb7   ; cuatro casillas, segun el rumbo
	dec l			;9fb9
	inc h			;9fba
	ld a,h			;9fbb
	cp 020h		;9fbc
	jr c,pinta_viento_9FC2		;9fbe
	ld h,000h		;9fc0
pinta_viento_9FC2:
	ld a,0edh		;9fc2   ; casilla 0xED
	call casilla		;9fc4   ; a
pinta_viento_flecha:		; Cuatro casillas, segun el rumbo
	ld a,002h		;9fc7   ; la del marcador
	ld (0cc3ah),a		;9fc9   ; 0xCC3A de que hoja salen las casillas: 0 el campo, 1 la golfista, 2 el marcador, 3 las letras
	ld hl,00902h		;9fcc   ; el circulo
	ld de,0a18eh		;9fcf
	ld a,(0c0e4h)		;9fd2   ; 0xC0E4 si se ve el green de cerca
	and a			;9fd5   ; ¿se ve el hoyo entero?
	jr z,pinta_viento_flecha_9FDB		;9fd6
	ld de,0a196h		;9fd8
pinta_viento_flecha_9FDB:
	call con_scroll		;9fdb   ; HL
	call cuatro_casillas_ya		;9fde   ; dos arriba y dos abajo
	ld hl,0d3b0h		;9fe1   ; 0xD3B0 la cuesta del green: hacia donde y cuanta
	ld a,(0c0e4h)		;9fe4   ; 0xC0E4 si se ve el green de cerca
	and a			;9fe7   ; ¿se ve el hoyo entero?
	jr nz,pinta_viento_flecha_9FED		;9fe8
	ld hl,0d3b1h		;9fea   ; 0xD3B1 el viento: rumbo y fuerza
pinta_viento_flecha_9FED:
	ld a,(hl)			;9fed
	push af			;9fee
	and 00fh		;9fef   ; la fuerza
	ld hl,00a05h		;9ff1
	call con_scroll		;9ff4   ; HL
	call pon_dos_cifras		;9ff7   ; las decenas y las unidades
	ld a,003h		;9ffa   ; la de las letras
	ld (0cc3ah),a		;9ffc   ; sin viento no hay flecha
	pop af			;9fff
	ld b,a			;a000
	and 00fh		;a001   ; sin fuerza no hay flecha
	ret z			;a003
	ld a,b			;a004
	and 0f0h		;a005   ; el rumbo, en dieciseis
	rrca			;a007
	rrca			;a008
	rrca			;a009
	cp 010h		;a00a
	jr c,pinta_viento_flecha_A010		;a00c
	add a,010h		;a00e   ; la segunda fila de dibujos
pinta_viento_flecha_A010:
	ld hl,04810h		;a010
	call con_scroll_y		;a013   ; lo mismo, con la Y en puntos
	ld (0cc3bh),hl		;a016   ; 0xCC3B X del dibujo suelto
	ld b,004h		;a019
	push af			;a01b
	call dibujo		;a01c   ; una casilla en cualquier punto, calando
	ld a,(0cc3bh)		;a01f   ; 0xCC3B X del dibujo suelto
	add a,008h		;a022   ; la mitad de la derecha
	ld (0cc3bh),a		;a024   ; 0xCC3B X del dibujo suelto
	pop af			;a027
	inc a			;a028
	push af			;a029
	call dibujo		;a02a   ; una casilla en cualquier punto, calando
	ld a,(0cc3ch)		;a02d   ; 0xCC3C Y del dibujo suelto
	add a,008h		;a030
	ld (0cc3ch),a		;a032   ; 0xCC3C Y del dibujo suelto
	pop af			;a035
	add a,010h		;a036   ; la de abajo
	push af			;a038
	call dibujo		;a039   ; una casilla en cualquier punto, calando
	ld a,(0cc3bh)		;a03c   ; 0xCC3B X del dibujo suelto
	sub 008h		;a03f
	ld (0cc3bh),a		;a041   ; 0xCC3B X del dibujo suelto
	pop af			;a044
	dec a			;a045
	jp dibujo		;a046   ; una casilla en cualquier punto, calando
b_casillas:		; B casillas seguidas, desde DE
	ld a,(de)			;a049
	call casilla		;a04a   ; a
	inc de			;a04d
	inc l			;a04e
	djnz b_casillas		;a04f   ; b casillas seguidas, desde DE
	ret			;a051
pinta_puntos:		; Lo de cada uno contra el par, con su signo
	ld a,(0cc3ah)		;a052   ; 0xCC3A de que hoja salen las casillas: 0 el campo, 1 la golfista, 2 el marcador, 3 las letras
	push af			;a055
	ld a,002h		;a056   ; la del marcador
	ld (0cc3ah),a		;a058   ; 0xCC3A de que hoja salen las casillas: 0 el campo, 1 la golfista, 2 el marcador, 3 las letras
	ld hl,00205h		;a05b   ; 1UP
	call con_scroll		;a05e   ; HL
	ld a,(0d07bh)		;a061   ; 0xD07B juego: 0 por golpes, 1 por hoyos, 2 a 5 torneo de 1 a 4 dias
	cp 001h		;a064   ; ¿por hoyos?
	jr z,pinta_puntos_A07D		;a066
	ld a,(0d5f6h)		;a068   ; 0xD5F6 lo del 1 contra el par, el signo
	bit 7,a		;a06b   ; por debajo del par?
	ld b,0ech		;a06d   ; el signo menos
	jr nz,pinta_puntos_A079		;a06f
	dec b			;a071
	ld a,(0d5f5h)		;a072   ; 0xD5F5 lo del 1 contra el par, o sus hoyos
	and a			;a075
	jr z,pinta_puntos_A079		;a076
	dec b			;a078
pinta_puntos_A079:
	ld a,b			;a079
	call casilla		;a07a   ; a
pinta_puntos_A07D:
	inc l			;a07d
	push hl			;a07e
	ld hl,(0d5f5h)		;a07f   ; 0xD5F5 lo del 1 contra el par, o sus hoyos
	bit 7,h		;a082
	jr z,pinta_puntos_A08A		;a084
	ld a,l			;a086
	neg		;a087   ; en positivo
	ld l,a			;a089
pinta_puntos_A08A:
	ld a,l			;a08a
	pop hl			;a08b
	call pon_dos_cifras		;a08c   ; las decenas y las unidades
	ld a,(0c0dch)		;a08f   ; 0xC0DC jugadores y nivel: el bit 0, dos jugadores; el resto, el nivel
	rrca			;a092   ; acarreo si juegan dos
	jr c,pinta_puntos_A09B		;a093
	ld a,(0d07bh)		;a095   ; 0xD07B juego: 0 por golpes, 1 por hoyos, 2 a 5 torneo de 1 a 4 dias
	and a			;a098   ; ¿por golpes?
	jr z,pinta_puntos_A0DC		;a099
pinta_puntos_A09B:
	ld hl,00302h		;a09b   ; 2UP
	call con_scroll		;a09e   ; HL
	ld a,002h		;a0a1   ; la del marcador
	ld (0cc3ah),a		;a0a3   ; 0xCC3A de que hoja salen las casillas: 0 el campo, 1 la golfista, 2 el marcador, 3 las letras
	ld de,0a19ah		;a0a6   ; el 2UP
	ld b,003h		;a0a9
	call b_casillas		;a0ab   ; b casillas seguidas, desde DE
	ld a,(0d07bh)		;a0ae   ; 0xD07B juego: 0 por golpes, 1 por hoyos, 2 a 5 torneo de 1 a 4 dias
	cp 001h		;a0b1   ; ¿por hoyos?
	jr z,pinta_puntos_A0CA		;a0b3
	ld a,(0d5f8h)		;a0b5   ; 0xD5F8 lo del 2 contra el par, el signo
	bit 7,a		;a0b8
	ld b,0ech		;a0ba
	jr nz,pinta_puntos_A0C6		;a0bc
	dec b			;a0be
	ld a,(0d5f7h)		;a0bf   ; 0xD5F7 lo del 2 contra el par, o sus hoyos
	and a			;a0c2
	jr z,pinta_puntos_A0C6		;a0c3
	dec b			;a0c5
pinta_puntos_A0C6:
	ld a,b			;a0c6
	call casilla		;a0c7   ; a
pinta_puntos_A0CA:
	inc l			;a0ca
	push hl			;a0cb
	ld hl,(0d5f7h)		;a0cc   ; 0xD5F7 lo del 2 contra el par, o sus hoyos
	bit 7,h		;a0cf
	jr z,pinta_puntos_A0D7		;a0d1
	ld a,l			;a0d3
	neg		;a0d4   ; en positivo
	ld l,a			;a0d6
pinta_puntos_A0D7:
	ld a,l			;a0d7
	pop hl			;a0d8
	call pon_dos_cifras		;a0d9   ; las decenas y las unidades
pinta_puntos_A0DC:
	pop af			;a0dc
	ld (0cc3ah),a		;a0dd   ; 0xCC3A de que hoja salen las casillas: 0 el campo, 1 la golfista, 2 el marcador, 3 las letras
	ret			;a0e0
pinta_golpes:		; Los de este hoyo
	ld hl,00602h		;a0e1   ; el boton rojo, al lado del que juega
	ld a,(0c0ddh)		;a0e4   ; 0xC0DD a quien le toca: 0 o 1
	and a			;a0e7   ; ¿juega el 1?
	jr z,pinta_golpes_A0EB		;a0e8
	inc h			;a0ea
pinta_golpes_A0EB:
	call con_scroll		;a0eb   ; HL
	ld a,002h		;a0ee   ; la del marcador
	ld (0cc3ah),a		;a0f0   ; 0xCC3A de que hoja salen las casillas: 0 el campo, 1 la golfista, 2 el marcador, 3 las letras
	ld a,00eh		;a0f3   ; casilla 0x0E
	call casilla		;a0f5   ; a
	ld hl,00606h		;a0f8
	ld a,(0c0dah)		;a0fb   ; 0xC0DA golpes del 1 en este hoyo
	call con_scroll		;a0fe   ; HL
	push hl			;a101
	call pon_dos_cifras		;a102   ; las decenas y las unidades
	pop hl			;a105
	ld a,(0c0dch)		;a106   ; 0xC0DC jugadores y nivel: el bit 0, dos jugadores; el resto, el nivel
	rrca			;a109   ; acarreo si juegan dos
	jr c,pinta_golpes_A111		;a10a
	ld a,(0d07bh)		;a10c   ; 0xD07B juego: 0 por golpes, 1 por hoyos, 2 a 5 torneo de 1 a 4 dias
	and a			;a10f   ; ¿por golpes?
	ret z			;a110
pinta_golpes_A111:
	ld hl,00703h		;a111   ; la linea del 2
	call con_scroll		;a114   ; HL
	ld de,0a19ah		;a117
	ld b,003h		;a11a
	ld a,002h		;a11c   ; la del marcador
	ld (0cc3ah),a		;a11e   ; 0xCC3A de que hoja salen las casillas: 0 el campo, 1 la golfista, 2 el marcador, 3 las letras
	call b_casillas		;a121   ; b casillas seguidas, desde DE
	ld a,(0c0dbh)		;a124   ; 0xC0DB golpes del 2 en este hoyo
	jp pon_dos_cifras		;a127   ; las decenas y las unidades

; ----------------------------------------------------------------------
; DATOS x_marcador: Las doce filas del marcador
;   0xa12a..0xa18a  (96 bytes)
DATA_x_marcador:
	defb 0c0h,0c2h,0c2h,0c2h,0c2h,0c2h,0c2h,0c1h,0c3h,09fh,0d4h,0d5h,0d6h,0d7h,09fh,0c3h	; a12a  ................
	defb 0c3h,0eeh,0f0h,0f1h,09fh,09fh,09fh,0c3h,0c3h,09fh,09fh,09fh,09fh,09fh,09fh,0c3h	; a13a  ................
	defb 0d2h,0c2h,0c2h,0c2h,0c2h,0c2h,0c2h,0d3h,0c3h,09fh,0d8h,0d9h,0dah,0dbh,09fh,0c3h	; a14a  ................
	defb 0c3h,09fh,0eeh,0f0h,0f1h,09fh,09fh,0c3h,0c3h,09fh,09fh,09fh,09fh,09fh,09fh,0c3h	; a15a  ................
	defb 0d2h,0c2h,0c2h,0c2h,0c2h,0c2h,0c2h,0d3h,0c3h,09fh,09fh,09fh,09fh,09fh,09fh,0c3h	; a16a  ................
	defb 0c3h,09fh,09fh,09fh,09fh,09fh,09fh,0c3h,0d0h,0c2h,0c2h,0c2h,0c2h,0c2h,0c2h,0d1h	; a17a  ................

; ----------------------------------------------------------------------
; DATOS x_viento: Las casillas del viento y del COM
;   0xa18a..0xa19d  (19 bytes)
DATA_x_viento:
	defb 0c4h,0c5h,0c6h,0c7h,0cch,0cdh,0dch,0ddh,0c8h,0c9h,0cah,0cbh,0ceh,0cfh,0deh,0dfh	; a18a  ................
	defb 0efh,0f0h,0f1h	; a19a

; ======================================================================
; CODIGO 0xa19d..0xa477  (730 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== APUNTAR Y MEDIR LA FUERZA =====
; ----------------------------------------------------------------------
prepara_turno:		; Sin perder el paso en el que se estaba
	ld a,(0d328h)		;a19d   ; 0xD328 en que paso del golpe se esta
	push af			;a1a0
	call prepara_golpe		;a1a1   ; pone la ayuda y la flecha
	pop af			;a1a4
	ld (0d328h),a		;a1a5   ; 0xD328 en que paso del golpe se esta
	ret			;a1a8
ensena_el_hoyo:		; Numero, par y metros, 210 cuadros o hasta que se pulse
	call borra_marcador		;a1a9   ; 64 x 256 puntos, azules
	call pinta_marcador		;a1ac   ; los puntos, los golpes y el viento
	call pinta_ficha_del_hoyo		;a1af   ; HOLE, los metros y el par
	ld b,0d2h		;a1b2   ; 210 cuadros
ensena_el_hoyo_A1B4:
	call espera_b_o_tecla		;a1b4   ; b cuadros, o hasta que se pulse
	ld c,a			;a1b7
	ld a,(0d329h)		;a1b8   ; 0xD329 si es la demostracion
	and a			;a1bb   ; ¿es una partida?
	ld a,c			;a1bc
	jr nz,ensena_el_hoyo_A1C5		;a1bd
	cp 0feh		;a1bf   ; GRAPH?
	jr z,prepara_golpe_A224		;a1c1
	jr ensena_el_hoyo_A1C9		;a1c3
ensena_el_hoyo_A1C5:
	cp 0ffh		;a1c5   ; el boton?
	jr z,sale		;a1c7   ; con acarreo
ensena_el_hoyo_A1C9:
	ld a,b			;a1c9
	dec b			;a1ca
	and a			;a1cb
	jr nz,ensena_el_hoyo_A1B4		;a1cc
	ld a,(0d329h)		;a1ce   ; 0xD329 si es la demostracion
	and a			;a1d1   ; ¿es una partida?
	ret nz			;a1d2
	call apunta_al_agujero		;a1d3   ; el rumbo hasta el
prepara_golpe:		; Pone la ayuda y la flecha
	ld a,(0c0ddh)		;a1d6   ; 0xC0DD a quien le toca: 0 o 1
	and a			;a1d9   ; ¿juega el 1?
	jr z,prepara_golpe_A1E2		;a1da
	ld a,(0d31fh)		;a1dc   ; 0xD31F contra el ordenador
	and a			;a1df   ; ¿sin ordenador?
	jr nz,prepara_golpe_A1EA		;a1e0
prepara_golpe_A1E2:
	ld a,(0d328h)		;a1e2   ; 0xD328 en que paso del golpe se esta
	cp 001h		;a1e5   ; ¿apuntar?
	call z,apunta_al_agujero		;a1e7   ; el rumbo hasta el
prepara_golpe_A1EA:
	ld a,(0c0e4h)		;a1ea   ; 0xC0E4 si se ve el green de cerca
	and a			;a1ed   ; ¿se ve el hoyo entero?
	ld a,011h		;a1ee   ; en el green, siempre el putter
	jr nz,prepara_golpe_A1FD		;a1f0
	ld hl,0c0deh		;a1f2   ; 0xC0DE el palo del 1
	ld a,(0c0ddh)		;a1f5   ; 0xC0DD a quien le toca: 0 o 1
	and a			;a1f8   ; ¿juega el 1?
	jr z,prepara_golpe_A1FC		;a1f9
	inc hl			;a1fb
prepara_golpe_A1FC:
	ld a,(hl)			;a1fc
prepara_golpe_A1FD:
	ld (0c0e0h),a		;a1fd   ; 0xC0E0 el palo
	call borra_marcador		;a200   ; 64 x 256 puntos, azules
	call pinta_marcador		;a203   ; los puntos, los golpes y el viento
	call pinta_la_ayuda		;a206   ; la bola en grande, la barra y el palo
	ld a,(0d328h)		;a209   ; 0xD328 en que paso del golpe se esta
	cp 003h		;a20c   ; ¿elegir el efecto?
	call z,repinta_barra		;a20e   ; la barra, llena hasta donde estaba
	ld a,(0d328h)		;a211   ; 0xD328 en que paso del golpe se esta
	cp 004h		;a214   ; ¿golpear?
	ret nc			;a216
	call pinta_flecha		;a217   ; a 16 puntos de la bola
	call pinta_la_bola		;a21a   ; donde toque, mas grande cuanto mas alta
	ld a,001h		;a21d   ; apuntar
	ld (0d328h),a		;a21f   ; 0xD328 en que paso del golpe se esta
	and a			;a222   ; ¿presentar el hoyo?
	ret			;a223
prepara_golpe_A224:
	ld a,(0d327h)		;a224   ; 0xD327 en el desempate
	and a			;a227   ; ¿no hay desempate?
	jr nz,ensena_el_hoyo_A1C9		;a228
sale:		; Con acarreo
	xor a			;a22a   ; es una partida
	ld (0d329h),a		;a22b   ; 0xD329 si es la demostracion
	scf			;a22e   ; se sale
	ret			;a22f
apunta:		; Izquierda y derecha giran, arriba y abajo cambian de palo, y el boton pasa a la fuerza. Acarreo si se sale
	ld a,(0d328h)		;a230   ; 0xD328 en que paso del golpe se esta
	and a			;a233   ; ¿presentar el hoyo?
	jr nz,apunta_A24C		;a234
	call ensena_el_hoyo		;a236   ; numero, par y metros, 210 cuadros o hasta que se pulse
	ret c			;a239
	ld a,(0c0ddh)		;a23a   ; 0xC0DD a quien le toca: 0 o 1
	and a			;a23d   ; ¿juega el 1?
	jr z,apunta_A245		;a23e
	ld a,(0d31fh)		;a240   ; 0xD31F contra el ordenador
	and a			;a243   ; ¿sin ordenador?
	ret nz			;a244
apunta_A245:
	ld a,(0d329h)		;a245   ; 0xD329 si es la demostracion
	and a			;a248   ; ¿es una partida?
	jr z,apunta_espera		;a249   ; mira que se pulsa
	ret			;a24b
apunta_A24C:
	call prepara_turno		;a24c   ; sin perder el paso en el que se estaba
	ld a,(0d328h)		;a24f   ; 0xD328 en que paso del golpe se esta
	cp 002h		;a252   ; ¿medir la fuerza?
	jp z,mide_fuerza		;a254   ; la barra sube y baja 48 puntos hasta que se pulsa
	cp 003h		;a257   ; ¿elegir el efecto?
	jp z,mide_efecto		;a259   ; la fuerza ya esta
	cp 004h		;a25c   ; ¿golpear?
	ret nc			;a25e
	ld a,(0d31fh)		;a25f   ; 0xD31F contra el ordenador
	and a			;a262   ; ¿sin ordenador?
	jr z,apunta_espera		;a263   ; mira que se pulsa
	ld a,(0c0ddh)		;a265   ; 0xC0DD a quien le toca: 0 o 1
	and a			;a268   ; ¿juega el 1?
	ret nz			;a269
apunta_espera:		; Mira que se pulsa
	call cambia_el_viento		;a26a   ; cada 180 cuadros, si el azar cae cerca de lo que hay
	call espera_cuadro		;a26d   ; hasta la siguiente interrupcion
	call mando		;a270   ; a
	jr z,apunta_espera		;a273   ; mira que se pulsa
	cp 0ffh		;a275   ; ¿el boton?
	jp z,apunta_boton		;a277   ; a medir la fuerza
	cp 001h		;a27a   ; ¿arriba?
	jr z,apunta_palo_menos		;a27c   ; el anterior que lleve
	cp 003h		;a27e   ; ¿derecha?
	jr z,apunta_gira		;a280   ; izquierda o derecha
	ld c,001h		;a282   ; a la derecha
	cp 005h		;a284   ; ¿abajo?
	jr z,apunta_palo_mas		;a286   ; el siguiente que lleve
	cp 007h		;a288   ; ¿izquierda?
	jr z,apunta_gira		;a28a   ; izquierda o derecha
	cp 0feh		;a28c   ; ¿GRAPH o el boton B?
	jr nz,apunta_espera		;a28e   ; mira que se pulsa
	ld a,(0d327h)		;a290   ; GRAPH o el boton B: la tabla
	and a			;a293   ; ¿no hay desempate?
	jr nz,apunta_espera		;a294   ; mira que se pulsa
	scf			;a296   ; a la tabla
	ret			;a297
apunta_gira:		; Izquierda o derecha
	call gira		;a298   ; un paso de los 256 del circulo
	jr apunta_espera		;a29b   ; mira que se pulsa
apunta_palo_menos:		; El anterior que lleve
	ld a,(0c0e4h)		;a29d   ; 0xC0E4 si se ve el green de cerca
	and a			;a2a0   ; ¿se ve el hoyo entero?
	jr nz,apunta_espera		;a2a1   ; mira que se pulsa
	ld hl,0d5fbh		;a2a3   ; 0xD5FB los palos que lleva el 1
	ld a,(0c0ddh)		;a2a6   ; 0xC0DD a quien le toca: 0 o 1
	and a			;a2a9   ; ¿juega el 1?
	jr z,apunta_palo_menos_A2AF		;a2aa
	ld hl,0d60dh		;a2ac   ; 0xD60D los palos que lleva el 2
apunta_palo_menos_A2AF:
	ld a,(0c0e0h)		;a2af   ; 0xC0E0 el palo
	ld b,000h		;a2b2
	ld c,a			;a2b4
	add hl,bc			;a2b5
	dec hl			;a2b6
	sub 001h		;a2b7
	jr c,apunta_palo_menos_A2C2		;a2b9
apunta_palo_menos_A2BB:
	call lleva_ese_palo		;a2bb   ; z si no lo lleva
	jr z,apunta_palo_menos		;a2be   ; el anterior que lleve
	jr apunta_palo_ya		;a2c0   ; se apunta y se pinta
apunta_palo_menos_A2C2:
	ld bc,00012h		;a2c2   ; desde el primero, al ultimo
	add hl,bc			;a2c5
	ld a,(0cc76h)		;a2c6   ; en el tee?
	cp 001h		;a2c9   ; ¿el tee?
	ld a,011h		;a2cb   ; al putter
	jr nz,apunta_palo_menos_A2BB		;a2cd
	ld a,(0c0eah)		;a2cf   ; 0xC0EA si el hoyo es alto (39 filas) o no (27)
	and a			;a2d2   ; ¿hoyo corto?
	ld a,011h		;a2d3
	jr z,apunta_palo_menos_A2BB		;a2d5
	inc a			;a2d7
	ld (0c0e0h),a		;a2d8   ; 0xC0E0 el palo
	jr apunta_palo_ya		;a2db   ; se apunta y se pinta
apunta_palo_mas:		; El siguiente que lleve
	ld a,(0c0e4h)		;a2dd   ; 0xC0E4 si se ve el green de cerca
	and a			;a2e0   ; ¿se ve el hoyo entero?
	jr nz,apunta_espera		;a2e1   ; mira que se pulsa
	ld hl,0d5fbh		;a2e3   ; 0xD5FB los palos que lleva el 1
	ld a,(0c0ddh)		;a2e6   ; 0xC0DD a quien le toca: 0 o 1
	and a			;a2e9   ; ¿juega el 1?
	jr z,apunta_palo_mas_A2EF		;a2ea
	ld hl,0d60dh		;a2ec   ; 0xD60D los palos que lleva el 2
apunta_palo_mas_A2EF:
	ld a,(0c0e0h)		;a2ef   ; 0xC0E0 el palo
	ld c,a			;a2f2
	ld b,000h		;a2f3
	add hl,bc			;a2f5
	inc hl			;a2f6
	inc a			;a2f7
	ld b,a			;a2f8
	ld a,(0cc76h)		;a2f9   ; 0xCC76 donde esta la bola: 1 el tee, 2 rough, 3 bunker, 4 agua, 5 fuera, 7 green, 8 dentro
	cp 001h		;a2fc   ; ¿el tee?
	ld a,b			;a2fe
	jr nz,apunta_palo_mas_A31A		;a2ff
	ld a,(0c0eah)		;a301   ; 0xC0EA si el hoyo es alto (39 filas) o no (27)
	and a			;a304   ; ¿hoyo corto?
	ld a,b			;a305
	jr z,apunta_palo_mas_A31A		;a306
	cp 013h		;a308   ; ya estaba en el ultimo?
	jr nc,apunta_palo_mas_A31E		;a30a
	cp 012h		;a30c   ; el de mirar el campo
	ld (0c0e0h),a		;a30e   ; 0xC0E0 el palo
	jr z,apunta_palo_ya		;a311   ; se apunta y se pinta
apunta_palo_mas_A313:
	call lleva_ese_palo		;a313   ; z si no lo lleva
	jr z,apunta_palo_mas		;a316   ; el siguiente que lleve
	jr apunta_palo_ya		;a318   ; se apunta y se pinta
apunta_palo_mas_A31A:
	cp 012h		;a31a   ; despues del putter?
	jr c,apunta_palo_mas_A313		;a31c
apunta_palo_mas_A31E:
	ld hl,0d5fbh		;a31e   ; 0xD5FB los palos que lleva el 1
	ld a,(0c0ddh)		;a321   ; 0xC0DD a quien le toca: 0 o 1
	and a			;a324   ; ¿juega el 1?
	jr z,apunta_palo_mas_A32A		;a325
	ld hl,0d60dh		;a327   ; 0xD60D los palos que lleva el 2
apunta_palo_mas_A32A:
	xor a			;a32a
	call lleva_ese_palo		;a32b   ; z si no lo lleva
	jr z,apunta_palo_mas		;a32e   ; el siguiente que lleve
apunta_palo_ya:		; Se apunta y se pinta
	ld hl,0c0deh		;a330   ; 0xC0DE el palo del 1
	ld a,(0c0ddh)		;a333   ; 0xC0DD a quien le toca: 0 o 1
	and a			;a336   ; ¿juega el 1?
	jr z,apunta_palo_ya_A33A		;a337
	inc hl			;a339
apunta_palo_ya_A33A:
	ld a,(0c0e0h)		;a33a   ; 0xC0E0 el palo
	ld (hl),a			;a33d
	call pinta_palo		;a33e   ; la madera, el hierro, el wedge o el putter, y su numero
	ld bc,00000h		;a341
apunta_repite:		; Un rato antes de seguir, si se mantiene
	inc bc			;a344
	ld a,b			;a345
	cp 001h		;a346   ; 256 y 128 vueltas
	jr nz,apunta_repite_A350		;a348
	ld a,c			;a34a
	cp 080h		;a34b
	jp z,apunta_espera		;a34d   ; mira que se pulsa
apunta_repite_A350:
	call mando		;a350   ; a
	jr nz,apunta_repite		;a353   ; un rato antes de seguir, si se mantiene
	jp apunta_espera		;a355   ; mira que se pulsa
lleva_ese_palo:		; Z si no lo lleva
	ld (0c0e0h),a		;a358   ; 0xC0E0 el palo
	ld a,(hl)			;a35b
	and a			;a35c
	ret			;a35d
apunta_boton:		; A medir la fuerza
	ld a,(0c0e0h)		;a35e   ; 0xC0E0 el palo
	cp 012h		;a361   ; el hueco de despues del putter: mirar el campo
	jr c,mide_fuerza		;a363   ; la barra sube y baja 48 puntos hasta que se pulsa
	call borra_marcador		;a365   ; 64 x 256 puntos, azules
	call mira_el_campo		;a368   ; con la direccion hacia abajo desde el ultimo palo
	call pinta_marcador		;a36b   ; los puntos, los golpes y el viento
	call pinta_la_ayuda		;a36e   ; la bola en grande, la barra y el palo
	jp apunta_palo_mas		;a371   ; el siguiente que lleve
mide_fuerza:		; La barra sube y baja 48 puntos hasta que se pulsa
	xor a			;a374   ; sigue
	ld (0d67eh),a		;a375   ; 0xD67E si se ha vuelto atras
	ld a,002h		;a378   ; medir la fuerza
	ld (0d328h),a		;a37a   ; 0xD328 en que paso del golpe se esta
	call espera_a_soltar		;a37d   ; hasta que no se pulse nada
	ld hl,00010h		;a380   ; la barra empieza en la columna 16
	exx			;a383   ; al otro juego de registros
	ld hl,00068h		;a384
	ld a,(0c0ebh)		;a387   ; 0xC0EB la linea que se ve arriba
	ld c,a			;a38a
	ld b,000h		;a38b
	add hl,bc			;a38d
	push hl			;a38e
	ld bc,00100h		;a38f
	and a			;a392
	sbc hl,bc		;a393
	pop hl			;a395
	jr c,mide_fuerza_A39A		;a396
	sbc hl,bc		;a398
mide_fuerza_A39A:
	exx			;a39a   ; cambia de registros
	ex af,af'			;a39b   ; aparta A
	ld a,050h		;a39c
	ex af,af'			;a39e   ; aparta A
mide_fuerza_A39F:
	ld b,030h		;a39f   ; 48 puntos
	xor a			;a3a1
	ld (0c0e1h),a		;a3a2   ; 0xC0E1 la potencia, de 0 a 47
mide_sube:		; Un punto mas
	push bc			;a3a5
	ld de,0a477h		;a3a6   ; siete puntos llenos
	call trozo_de_barra		;a3a9   ; siete rayitas, una debajo de otra
	inc hl			;a3ac
	ld a,(0c0e1h)		;a3ad   ; 0xC0E1 la potencia, de 0 a 47
	inc a			;a3b0
	ld (0c0e1h),a		;a3b1   ; 0xC0E1 la potencia, de 0 a 47
	pop bc			;a3b4
	call tecla_stop		;a3b5   ; fila 7, bit 4
	jr z,mide_efecto_A42B		;a3b8
	call cambia_el_viento		;a3ba   ; cada 180 cuadros, si el azar cae cerca de lo que hay
	call mando		;a3bd   ; a
	cp 0ffh		;a3c0   ; ¿el boton?
	jr z,mide_efecto		;a3c2   ; la fuerza ya esta
	cp 0feh		;a3c4   ; ¿GRAPH o el boton B?
	jr z,mide_baja_A3F7		;a3c6
mide_sube_A3C8:
	call espera_de_barra		;a3c8   ; mas corta cuanto mas alto es el nivel
	djnz mide_sube		;a3cb   ; un punto mas
	dec hl			;a3cd
	ld b,030h		;a3ce
	ld a,030h		;a3d0   ; llena
	ld (0c0e1h),a		;a3d2   ; 0xC0E1 la potencia, de 0 a 47
mide_baja:		; Un punto menos
	push bc			;a3d5
	ld de,0a47eh		;a3d6   ; siete vacios
	call trozo_de_barra		;a3d9   ; siete rayitas, una debajo de otra
	dec hl			;a3dc
	ld a,(0c0e1h)		;a3dd   ; 0xC0E1 la potencia, de 0 a 47
	dec a			;a3e0
	ld (0c0e1h),a		;a3e1   ; 0xC0E1 la potencia, de 0 a 47
	pop bc			;a3e4
	call cambia_el_viento		;a3e5   ; cada 180 cuadros, si el azar cae cerca de lo que hay
	call mando		;a3e8   ; a
	cp 0ffh		;a3eb   ; ¿el boton?
	jr z,mide_efecto		;a3ed   ; la fuerza ya esta
	call espera_de_barra		;a3ef   ; mas corta cuanto mas alto es el nivel
	djnz mide_baja		;a3f2   ; un punto menos
	inc hl			;a3f4
	jr mide_fuerza_A39F		;a3f5
mide_baja_A3F7:
	ld a,(0d327h)		;a3f7   ; 0xD327 en el desempate
	and a			;a3fa   ; ¿no hay desempate?
	jr nz,mide_sube_A3C8		;a3fb
	scf			;a3fd   ; sale
	ret			;a3fe
mide_efecto:		; La fuerza ya esta: ahora, donde se golpea la bola
	ld a,003h		;a3ff   ; elegir el efecto
	ld (0d328h),a		;a401   ; 0xD328 en que paso del golpe se esta
	call elige_efecto		;a404   ; una marca que va y viene por la bola
	ld a,(0d67eh)		;a407   ; 0xD67E si se ha vuelto atras
	and a			;a40a   ; ¿sigue?
	jr z,mide_efecto_A424		;a40b
	cp 001h		;a40d   ; ¿se ha cancelado?
	scf			;a40f   ; sale
	ret z			;a410
	call quita_efecto		;a411   ; devuelve lo que habia debajo
	ld a,002h		;a414   ; medir la fuerza
	ld (0d328h),a		;a416   ; 0xD328 en que paso del golpe se esta
	call pinta_la_ayuda		;a419   ; la bola en grande, la barra y el palo
mide_efecto_A41C:
	call tecla_stop		;a41c   ; fila 7, bit 4
	jr z,mide_efecto_A41C		;a41f
	jp mide_fuerza		;a421   ; la barra sube y baja 48 puntos hasta que se pulsa
mide_efecto_A424:
	ld a,004h		;a424   ; golpear
	ld (0d328h),a		;a426   ; 0xD328 en que paso del golpe se esta
	and a			;a429   ; ¿presentar el hoyo?
	ret			;a42a
mide_efecto_A42B:
	ld a,(0d328h)		;a42b   ; 0xD328 en que paso del golpe se esta
	and a			;a42e   ; ¿presentar el hoyo?
	dec a			;a42f
	ld (0d328h),a		;a430   ; 0xD328 en que paso del golpe se esta
	call pinta_la_ayuda		;a433   ; la bola en grande, la barra y el palo
	jp apunta_espera		;a436   ; mira que se pulsa
trozo_de_barra:		; Siete rayitas, una debajo de otra
	ld b,007h		;a439   ; siete lineas
trozo_de_barra_A43B:
	ld a,(de)			;a43b
	call punto_de_barra		;a43c   ; una rayita vertical de la barra de fuerza
	exx			;a43f   ; cambia de registros
	inc hl			;a440
	push hl			;a441
	ld bc,00100h		;a442   ; da la vuelta a la pagina?
	and a			;a445
	sbc hl,bc		;a446
	pop hl			;a448
	jr c,trozo_de_barra_A44E		;a449
	ld hl,00000h		;a44b
trozo_de_barra_A44E:
	exx			;a44e   ; cambia de registros
	inc de			;a44f
	djnz trozo_de_barra_A43B		;a450
	exx			;a452   ; cambia de registros
	ld bc,00007h		;a453
	and a			;a456
	sbc hl,bc		;a457
	exx			;a459   ; cambia de registros
	ret			;a45a
espera_de_barra:		; Mas corta cuanto mas alto es el nivel
	push hl			;a45b
	push bc			;a45c
	push af			;a45d
	ld a,(0c0dch)		;a45e   ; 0xC0DC jugadores y nivel: el bit 0, dos jugadores; el resto, el nivel
	and a			;a461
	rra			;a462
	ld hl,0a485h		;a463
	ld c,a			;a466
	ld b,000h		;a467
	add hl,bc			;a469
	ld a,(hl)			;a46a
espera_de_barra_A46B:
	ld b,0ffh		;a46b   ; 255 vueltas
espera_de_barra_A46D:
	dec b			;a46d
	jr nz,espera_de_barra_A46D		;a46e
	dec a			;a470
	jr nz,espera_de_barra_A46B		;a471
	pop af			;a473
	pop bc			;a474
	pop hl			;a475
	ret			;a476

; ----------------------------------------------------------------------
; DATOS t_barra_llena: Los siete colores de la barra
;   0xa477..0xa47e  (7 bytes)
DATA_t_barra_llena:
	defb 014h,03ch,07ch,09ch,07ch,03ch,014h	; a477

; ----------------------------------------------------------------------
; DATOS t_barra_vacia: Y los de cuando esta vacia
;   0xa47e..0xa485  (7 bytes)
DATA_t_barra_vacia:
	defb 0b7h,0dbh,0ffh,0ffh,0ffh,0dbh,0b7h	; a47e

; ----------------------------------------------------------------------
; DATOS t_ritmo_barra: Lo que tarda cada punto en AVERAGE, EXPERT y PRO: a mas
;   nivel, el doble de deprisa
;   0xa485..0xa488  (3 bytes)
DATA_t_ritmo_barra:
	defb 00ah,005h,002h	; a485

; ======================================================================
; CODIGO 0xa488..0xa626  (414 bytes)
; ======================================================================


repinta_barra:		; La barra, llena hasta donde estaba
	ld hl,00010h		;a488
	exx			;a48b   ; al otro juego de registros
	ld hl,00068h		;a48c
	ld a,(0c0ebh)		;a48f   ; 0xC0EB la linea que se ve arriba
	ld c,a			;a492
	ld b,000h		;a493
	add hl,bc			;a495
	push hl			;a496
	ld bc,00100h		;a497
	and a			;a49a
	sbc hl,bc		;a49b
	pop hl			;a49d
	jr c,repinta_barra_A4A2		;a49e
	sbc hl,bc		;a4a0
repinta_barra_A4A2:
	exx			;a4a2   ; cambia de registros
	ex af,af'			;a4a3   ; aparta A
	ld a,050h		;a4a4
	ex af,af'			;a4a6   ; aparta A
	ld a,(0c0e1h)		;a4a7   ; 0xC0E1 la potencia, de 0 a 47
	and a			;a4aa
	ret z			;a4ab
repinta_barra_A4AC:
	push af			;a4ac
	ld de,0a477h		;a4ad   ; llenos
	call trozo_de_barra		;a4b0   ; siete rayitas, una debajo de otra
	inc hl			;a4b3
	pop af			;a4b4
	dec a			;a4b5
	jr nz,repinta_barra_A4AC		;a4b6
	ret			;a4b8
pinta_la_ayuda:		; La bola en grande, la barra y el palo
	ld a,002h		;a4b9   ; la del marcador
	ld (0cc3ah),a		;a4bb   ; 0xCC3A de que hoja salen las casillas: 0 el campo, 1 la golfista, 2 el marcador, 3 las letras
	ld a,(0d328h)		;a4be   ; 0xD328 en que paso del golpe se esta
	cp 005h		;a4c1   ; ¿ya golpeado?
	jr z,pinta_la_barra_y_el_palo		;a4c3   ; POWER, CURVE, CLUB y LIE
	ld de,0a6c3h		;a4c5
	ld hl,00c01h		;a4c8
	call con_scroll		;a4cb   ; HL
	ld c,009h		;a4ce   ; nueve filas
	call c_filas_de_ocho		;a4d0   ; c filas de ocho casillas
pinta_la_barra_y_el_palo:		; POWER, CURVE, CLUB y LIE
	ld a,002h		;a4d3   ; la del marcador
	ld (0cc3ah),a		;a4d5   ; 0xCC3A de que hoja salen las casillas: 0 el campo, 1 la golfista, 2 el marcador, 3 las letras
	ld hl,01601h		;a4d8
	ld de,0a70bh		;a4db
	call con_scroll		;a4de   ; HL
	ld c,001h		;a4e1
	call c_filas_de_ocho		;a4e3   ; c filas de ocho casillas
	call pinta_el_suelo		;a4e6   ; el dibujo de donde esta la bola
pinta_palo:		; La madera, el hierro, el wedge o el putter, y su numero
	ld c,000h		;a4e9
	ld a,(0c0e0h)		;a4eb   ; 0xC0E0 el palo
	cp 006h		;a4ee   ; ¿un hierro?
	jr c,pinta_palo_ya		;a4f0   ; cuatro casillas y dos letras
	inc c			;a4f2
	cp 00fh		;a4f3   ; ¿el PW?
	jr c,pinta_palo_ya		;a4f5   ; cuatro casillas y dos letras
	inc c			;a4f7
	cp 011h		;a4f8   ; ¿el putter?
	jr c,pinta_palo_ya		;a4fa   ; cuatro casillas y dos letras
	inc c			;a4fc
	cp 012h		;a4fd   ; ¿mirar el campo?
	jr c,pinta_palo_ya		;a4ff   ; cuatro casillas y dos letras
	inc c			;a501
pinta_palo_ya:		; Cuatro casillas y dos letras
	ld a,002h		;a502   ; la del marcador
	ld (0cc3ah),a		;a504   ; 0xCC3A de que hoja salen las casillas: 0 el campo, 1 la golfista, 2 el marcador, 3 las letras
	ld a,c			;a507
	ld de,0a713h		;a508
	ld hl,01702h		;a50b
	call con_scroll		;a50e   ; HL
	call cuatro_casillas		;a511   ; de una tabla, la A
	ld a,(0c0e0h)		;a514   ; 0xC0E0 el palo
	rlca			;a517
	ld c,a			;a518
	ld b,000h		;a519
	ld hl,0a727h		;a51b
	add hl,bc			;a51e   ; dos letras por palo
	ex de,hl			;a51f
	ld a,002h		;a520   ; la del marcador
	ld (0cc3ah),a		;a522   ; 0xCC3A de que hoja salen las casillas: 0 el campo, 1 la golfista, 2 el marcador, 3 las letras
	ld hl,01704h		;a525
	call con_scroll		;a528   ; HL
	ld a,(de)			;a52b
	call casilla		;a52c   ; a
	inc h			;a52f
	ld a,h			;a530
	cp 020h		;a531   ; da la vuelta?
	jr c,pinta_palo_ya_A537		;a533
	ld h,000h		;a535
pinta_palo_ya_A537:
	inc de			;a537
	ld a,(de)			;a538
	jp casilla		;a539   ; a
pinta_el_suelo:		; El dibujo de donde esta la bola
	ld a,002h		;a53c   ; la del marcador
	ld (0cc3ah),a		;a53e   ; 0xCC3A de que hoja salen las casillas: 0 el campo, 1 la golfista, 2 el marcador, 3 las letras
	ld hl,0d5f9h		;a541   ; 0xD5F9 donde esta la bola del 1
	ld a,(0c0ddh)		;a544   ; 0xC0DD a quien le toca: 0 o 1
	and a			;a547   ; ¿juega el 1?
	jr z,pinta_el_suelo_A54B		;a548
	inc hl			;a54a
pinta_el_suelo_A54B:
	ld a,(hl)			;a54b
	ld de,0a74dh		;a54c
	ld hl,01706h		;a54f
	call con_scroll		;a552   ; HL
cuatro_casillas:		; De una tabla, la A
	and a			;a555
	rla			;a556
	rla			;a557
	ld c,a			;a558
	ld b,000h		;a559
	ex de,hl			;a55b
	add hl,bc			;a55c   ; cuatro por dibujo
	ex de,hl			;a55d
cuatro_casillas_ya:		; Dos arriba y dos abajo
	ld a,(de)			;a55e
	call casilla		;a55f   ; a
	inc l			;a562
	inc de			;a563
	ld a,(de)			;a564
	call casilla		;a565   ; a
	dec l			;a568
	inc h			;a569
	ld a,h			;a56a
	cp 020h		;a56b
	jr c,cuatro_casillas_ya_A571		;a56d
	ld h,000h		;a56f
cuatro_casillas_ya_A571:
	inc de			;a571
	ld a,(de)			;a572
	call casilla		;a573   ; a
	inc l			;a576
	inc de			;a577
	ld a,(de)			;a578
	jp casilla		;a579   ; a
c_filas_de_ocho:		; C filas de ocho casillas
	ld b,008h		;a57c   ; ocho por fila
c_filas_de_ocho_A57E:
	ld a,(de)			;a57e
	call casilla		;a57f   ; a
	inc de			;a582
	inc l			;a583
	djnz c_filas_de_ocho_A57E		;a584
	ld l,001h		;a586
	inc h			;a588
	ld a,h			;a589
	cp 020h		;a58a
	jr c,c_filas_de_ocho_A590		;a58c
	ld h,000h		;a58e
c_filas_de_ocho_A590:
	dec c			;a590
	jr nz,c_filas_de_ocho		;a591   ; c filas de ocho casillas
	ret			;a593
pinta_ficha_del_hoyo:		; HOLE, los metros y el par
	ld a,002h		;a594   ; la del marcador
	ld (0cc3ah),a		;a596   ; 0xCC3A de que hoja salen las casillas: 0 el campo, 1 la golfista, 2 el marcador, 3 las letras
	ld hl,01101h		;a599
	ld de,0a771h		;a59c
	call con_scroll		;a59f   ; HL
	ld c,00ah		;a5a2   ; diez filas
	call c_filas_de_ocho		;a5a4   ; c filas de ocho casillas
	ld a,(0c0edh)		;a5a7   ; 0xC0ED el hoyo, de 0 a 17
	ld b,a			;a5aa
	inc b			;a5ab
	cp 009h		;a5ac   ; del 10 en adelante, dos cifras
	ld a,00ch		;a5ae
	jr c,pinta_ficha_del_hoyo_A5B8		;a5b0
	ld a,b			;a5b2
	sub 00ah		;a5b3   ; la segunda
	ld b,a			;a5b5
	ld a,001h		;a5b6
pinta_ficha_del_hoyo_A5B8:
	ld hl,01206h		;a5b8
	call con_scroll		;a5bb   ; HL
	call casilla		;a5be   ; a
	inc l			;a5c1
	ld a,b			;a5c2
	call casilla		;a5c3   ; a
	ld a,(0c0edh)		;a5c6   ; 0xC0ED el hoyo, de 0 a 17
	rlca			;a5c9   ; x2
	rlca			;a5ca   ; x4
	ld c,a			;a5cb
	ld b,000h		;a5cc
	ld hl,0a633h		;a5ce   ; los metros
	ld a,(0d07ch)		;a5d1   ; 0xD07C campo: 0 EAST, 1 WEST
	and a			;a5d4   ; ¿EAST?
	jr z,pinta_ficha_del_hoyo_A5DA		;a5d5
	ld hl,0a67bh		;a5d7
pinta_ficha_del_hoyo_A5DA:
	add hl,bc			;a5da   ; cuatro bytes por hoyo
	ex de,hl			;a5db
	ld hl,01303h		;a5dc
	call con_scroll		;a5df   ; HL
	ld b,003h		;a5e2   ; tres cifras
pinta_ficha_del_hoyo_A5E4:
	ld a,(de)			;a5e4
	call casilla		;a5e5   ; a
	inc l			;a5e8
	inc de			;a5e9
	djnz pinta_ficha_del_hoyo_A5E4		;a5ea
	inc h			;a5ec
	ld a,(de)			;a5ed
	call casilla		;a5ee   ; a
	ld a,(0d329h)		;a5f1   ; 0xD329 si es la demostracion
	and a			;a5f4   ; en match play, si con este se acaba, DORMY HOLE
	ret nz			;a5f5
	ld a,(0c0edh)		;a5f6   ; 0xC0ED el hoyo, de 0 a 17
	cp 011h		;a5f9   ; ¿el ultimo hoyo?
	ret z			;a5fb
	ld a,(0d07bh)		;a5fc   ; 0xD07B juego: 0 por golpes, 1 por hoyos, 2 a 5 torneo de 1 a 4 dias
	cp 001h		;a5ff   ; ¿por hoyos?
	ret nz			;a601
	ld hl,(0d5f5h)		;a602   ; 0xD5F5 lo del 1 contra el par, o sus hoyos
	ex de,hl			;a605
	ld hl,(0d5f7h)		;a606   ; 0xD5F7 lo del 2 contra el par, o sus hoyos
	and a			;a609   ; ¿por golpes?
	sbc hl,de		;a60a
	bit 7,h		;a60c
	jr z,pinta_ficha_del_hoyo_A614		;a60e
	ld a,l			;a610
	neg		;a611   ; en positivo
	ld l,a			;a613
pinta_ficha_del_hoyo_A614:
	ld a,(0c0edh)		;a614   ; 0xC0ED el hoyo, de 0 a 17
	sub 011h		;a617   ; los hoyos que quedan
	neg		;a619   ; en positivo
	sub l			;a61b   ; menos la ventaja
	ret nc			;a61c
	ld hl,00e02h		;a61d
	ld de,0a626h		;a620
	jp letrero		;a623   ; DE

; ----------------------------------------------------------------------
; DATOS x_dormy: DORMY HOLE
;   0xa626..0xa633  (13 bytes)
DATA_x_dormy:
	defb 044h,04fh,052h,04dh,059h,00ah,09fh,09fh,048h,04fh,04ch,045h,0ffh	; a626  DORMY...HOLE.

; ----------------------------------------------------------------------
; DATOS t_metros_y_par: Por hoyo: tres cifras de metros y el par. 18 de EAST y
;   18 de WEST
;   0xa633..0xa6c3  (144 bytes)
DATA_t_metros_y_par:
	defb 003h,007h,004h,004h,001h,008h,007h,003h,003h,003h,007h,004h,004h,003h,001h,005h	; a633  ................
	defb 001h,006h,007h,003h,003h,004h,003h,004h,004h,003h,002h,005h,003h,006h,006h,004h	; a643  ................
	defb 003h,006h,000h,004h,003h,006h,000h,004h,001h,008h,002h,003h,004h,006h,000h,005h	; a653  ................
	defb 003h,004h,003h,004h,003h,004h,001h,004h,001h,005h,007h,003h,004h,006h,000h,005h	; a663  ................
	defb 003h,003h,004h,004h,002h,003h,005h,004h,004h,003h,002h,005h,003h,002h,004h,004h	; a673  ................
	defb 003h,003h,000h,004h,001h,009h,003h,003h,004h,006h,006h,005h,003h,003h,002h,004h	; a683  ................
	defb 003h,004h,009h,004h,001h,009h,005h,003h,003h,003h,009h,004h,001h,007h,009h,003h	; a693  ................
	defb 003h,007h,005h,004h,004h,003h,004h,005h,003h,003h,007h,004h,003h,002h,008h,004h	; a6a3  ................
	defb 004h,003h,001h,005h,001h,009h,001h,003h,003h,005h,005h,004h,002h,008h,008h,004h	; a6b3  ................

; ----------------------------------------------------------------------
; DATOS x_bola_grande: La bola en la que se marca el efecto
;   0xa6c3..0xa70b  (72 bytes)
DATA_x_bola_grande:
	defb 09fh,0aah,0abh,0ach,0adh,0aeh,0afh,09fh,09fh,0f3h,0f3h,0f3h,0f3h,0f3h,0f3h,09fh	; a6c3  ................
	defb 09fh,0bah,0bbh,0bch,0bdh,0beh,0bfh,09fh,09fh,04ah,04bh,04ch,04dh,04eh,04fh,09fh	; a6d3  .........JKLMNO.
	defb 09fh,05ah,05bh,05ch,05dh,05eh,05fh,09fh,09fh,06ah,06bh,06ch,06dh,06eh,06fh,09fh	; a6e3  .Z[\]^_..jklmno.
	defb 09fh,07ah,07bh,07ch,07dh,07eh,07fh,09fh,09fh,08ah,08bh,08ch,08dh,08eh,08fh,09fh	; a6f3  .z{|}~..........
	defb 09fh,09ah,09bh,09ch,09dh,09eh,09fh,09fh	; a703  ........

; ----------------------------------------------------------------------
; DATOS x_club: La linea del palo
;   0xa70b..0xa713  (8 bytes)
DATA_x_club:
	defb 09fh,01dh,01eh,01fh,09fh,01bh,01ch,09fh	; a70b  ........

; ----------------------------------------------------------------------
; DATOS x_dibujos_palo: La madera, el hierro, el wedge, el putter y el ojo de
;   mirar el campo
;   0xa713..0xa727  (20 bytes)
DATA_x_dibujos_palo:
	defb 040h,041h,050h,051h,042h,043h,052h,053h,044h,045h,054h,055h,046h,047h,056h,057h	; a713  @APQBCRSDETUFGVW
	defb 02dh,02eh,03dh,03eh	; a723

; ----------------------------------------------------------------------
; DATOS x_nombres_palo: Las dos letras de cada palo
;   0xa727..0xa74d  (38 bytes)
DATA_x_nombres_palo:
	defb 020h,030h,021h,031h,022h,032h,023h,033h,024h,034h,025h,035h,020h,030h,021h,031h	; a727   0!1"2#3$4%5 0!1
	defb 022h,032h,023h,033h,024h,034h,025h,035h,026h,036h,027h,037h,028h,038h,029h,039h	; a737  "2#3$4%5&6'7(8)9
	defb 02ah,03ah,02bh,03bh,02fh,03fh	; a747

; ----------------------------------------------------------------------
; DATOS x_dibujos_suelo: El suelo: tee, rough, bunker...
;   0xa74d..0xa771  (36 bytes)
DATA_x_dibujos_suelo:
	defb 068h,069h,078h,079h,048h,049h,058h,059h,062h,063h,072h,073h,082h,083h,092h,093h	; a74d  hixyHIXYbcrs....
	defb 0a4h,0a5h,0b4h,0b5h,066h,067h,076h,077h,0ffh,0ffh,0ffh,0ffh,088h,089h,098h,099h	; a75d  ....fgvw........
	defb 0a8h,0a9h,0b8h,0b9h	; a76d

; ----------------------------------------------------------------------
; DATOS x_ficha: La ficha del hoyo
;   0xa771..0xa7c1  (80 bytes)
DATA_x_ficha:
	defb 00bh,00ch,00ch,00ch,00ch,00ch,00ch,00dh,00bh,014h,015h,016h,017h,00ch,00ch,00dh	; a771  ................
	defb 00bh,00ch,00ch,00ch,00ch,00ah,00ch,00dh,00bh,00ch,018h,019h,01ah,00ch,00ch,00dh	; a781  ................
	defb 00bh,00ch,00ch,00ch,00ch,00ch,00ch,00dh,09fh,09fh,09fh,010h,011h,09fh,09fh,09fh	; a791  ................
	defb 09fh,09fh,09fh,012h,013h,09fh,09fh,09fh,02ch,02ch,02ch,02ch,02ch,02ch,02ch,02ch	; a7a1  ........,,,,,,,,
	defb 03ch,03ch,03ch,03ch,03ch,03ch,03ch,03ch,0f2h,0f2h,0f2h,0f2h,0f2h,0f2h,0f2h,0f2h	; a7b1  <<<<<<<<........

; ======================================================================
; CODIGO 0xa7c1..0xadee  (1581 bytes)
; ======================================================================


marco_del_marcador:		; Borra el marcador y pinta los bordes
	call borra_marcador		;a7c1   ; 64 x 256 puntos, azules
	ld a,002h		;a7c4   ; la del marcador
	ld (0cc3ah),a		;a7c6   ; 0xCC3A de que hoja salen las casillas: 0 el campo, 1 la golfista, 2 el marcador, 3 las letras
	ld a,00fh		;a7c9   ; la raya de la derecha
	ld hl,00009h		;a7cb
	ld b,020h		;a7ce
	call b_casillas_abajo		;a7d0   ; b veces la misma, hacia abajo
	ld a,0f2h		;a7d3   ; y los bordes
	ld hl,00000h		;a7d5
	ld b,020h		;a7d8
	call b_casillas_abajo		;a7da   ; b veces la misma, hacia abajo
	ld hl,0001fh		;a7dd   ; fila 0, columna 31
	ld b,020h		;a7e0
b_casillas_abajo:		; B veces la misma, hacia abajo
	call casilla		;a7e2   ; a
	inc h			;a7e5
	djnz b_casillas_abajo		;a7e6   ; b veces la misma, hacia abajo
	ret			;a7e8
borra_marcador:		; 64 x 256 puntos, azules
	ld a,002h		;a7e9   ; azul
	ld hl,00008h		;a7eb
	ld bc,00040h		;a7ee   ; 64 puntos de ancho
	exx			;a7f1   ; al otro juego de registros
	ld hl,00000h		;a7f2
	ld bc,00100h		;a7f5
	exx			;a7f8   ; cambia de registros
	jp rellena		;a7f9   ; un rectangulo
gira:		; Un paso de los 256 del circulo
	ld hl,0d654h		;a7fc   ; 0xD654 hacia donde
	cp 003h		;a7ff   ; a la derecha?
	jr z,$+4		;a801
	dec (hl)			;a803
	cp 034h		;a804
pinta_flecha:		; A 16 puntos de la bola
	ld bc,(0c0dah)		;a806   ; 0xC0DA golpes del 1 en este hoyo
	ld a,b			;a80a
	or c			;a80b
	ret z			;a80c
	ld a,(0c0ddh)		;a80d   ; 0xC0DD a quien le toca: 0 o 1
	and a			;a810   ; ¿juega el 1?
	jr nz,pinta_flecha_A818		;a811
	call trae_la_bola_del_1		;a813   ; once bytes
	jr pinta_flecha_A81B		;a816
pinta_flecha_A818:
	call trae_la_bola_del_2		;a818   ; once bytes
pinta_flecha_A81B:
	ld a,(0d654h)		;a81b   ; 0xD654 hacia donde
	push af			;a81e
	call coseno		;a81f   ; el seno, un cuarto de vuelta antes
	ld a,010h		;a822   ; a 16 puntos
	call por_el_seno		;a824   ; a por lo que haya salido de la tabla del seno
	pop af			;a827
	push hl			;a828
	call seno		;a829   ; DE, con signo
	ld a,010h		;a82c
	call por_el_seno		;a82e   ; a por lo que haya salido de la tabla del seno
	push af			;a831
	ld a,(0c0e4h)		;a832   ; 0xC0E4 si se ve el green de cerca
	and a			;a835   ; ¿se ve el hoyo entero?
	jr z,pinta_flecha_A840		;a836
	call sitio_en_el_green		;a838   ; c y L
	ld de,00000h		;a83b
	jr pinta_flecha_A84B		;a83e
pinta_flecha_A840:
	ld bc,(0d622h)		;a840   ; 0xD622 la bola: X, en puntos
	ld hl,(0d625h)		;a844   ; 0xD625 la bola: Y, en puntos
	ld de,(0d66ch)		;a847   ; 0xD66C lo que ha corrido el campo hacia abajo
pinta_flecha_A84B:
	xor a			;a84b
	ld d,a			;a84c
	sbc hl,de		;a84d
	pop af			;a84f
	add a,c			;a850
	add a,04dh		;a851   ; el campo empieza en la columna 80, y la flecha se centra
	ld e,a			;a853
	ld a,l			;a854
	pop bc			;a855
	add a,b			;a856
	add a,0feh		;a857   ; dos lineas mas arriba
	ld h,a			;a859
	ld l,e			;a85a
	jp pon_flecha		;a85b   ; hacia donde se apunta
apunta_al_agujero:		; El rumbo hasta el
	ld a,(0c0ddh)		;a85e   ; 0xC0DD a quien le toca: 0 o 1
	and a			;a861   ; ¿juega el 1?
	jr nz,apunta_al_agujero_A869		;a862
	call trae_la_bola_del_1		;a864   ; once bytes
	jr apunta_al_agujero_A86C		;a867
apunta_al_agujero_A869:
	call trae_la_bola_del_2		;a869   ; once bytes
apunta_al_agujero_A86C:
	ld a,(0c0e4h)		;a86c   ; 0xC0E4 si se ve el green de cerca
	and a			;a86f   ; ¿se ve el hoyo entero?
	jr z,apunta_al_agujero_A890		;a870
	call sitio_en_el_green		;a872   ; c y L
	ld a,l			;a875
	srl a		;a876
	ld hl,0d686h		;a878   ; 0xD686 el agujero en el green: Y
	ld b,(hl)			;a87b
	inc b			;a87c
	srl b		;a87d
	sub b			;a87f
	ld e,a			;a880
	ld a,c			;a881
	srl a		;a882
	ld hl,0d685h		;a884   ; 0xD685 el agujero en el green: X
	ld b,(hl)			;a887
	inc b			;a888
	inc b			;a889
	srl b		;a88a
	sub b			;a88c
	ld l,a			;a88d
	jr apunta_al_agujero_A8B6		;a88e
apunta_al_agujero_A890:
	ld a,(0d622h)		;a890   ; 0xD622 la bola: X, en puntos
	srl a		;a893   ; entre 2
	srl a		;a895   ; entre 4
	ld hl,0d68eh		;a897   ; 0xD68E el agujero en el hoyo: X
	ld b,(hl)			;a89a
	srl b		;a89b   ; entre 2
	srl b		;a89d   ; entre 4
	sub b			;a89f
	ld b,a			;a8a0
	ld hl,(0d625h)		;a8a1   ; 0xD625 la bola: Y, en puntos
	srl h		;a8a4
	rr l		;a8a6
	srl l		;a8a8
	ld a,l			;a8aa
	ld hl,0d68fh		;a8ab   ; 0xD68F el agujero en el hoyo: Y
	ld e,(hl)			;a8ae
	srl e		;a8af   ; entre 2
	srl e		;a8b1   ; entre 4
	sub e			;a8b3
	ld e,a			;a8b4
	ld l,b			;a8b5
apunta_al_agujero_A8B6:
	call rumbo		;a8b6   ; el rumbo que va de la bola a la bandera
	add a,080h		;a8b9   ; desde la bola hacia el agujero
	ld (0d654h),a		;a8bb   ; 0xD654 hacia donde
	ret			;a8be
elige_efecto:		; Una marca que va y viene por la bola: arriba o abajo cambian el efecto hacia atras; a los lados, la curva
	ld a,(0c0e0h)		;a8bf   ; 0xC0E0 el palo
	sub 011h		;a8c2   ; el putter no lleva efecto
	jr nz,elige_efecto_empieza		;a8c4   ; la marca, en el centro
	inc a			;a8c6
	ld (0d673h),a		;a8c7   ; 0xD673 si es el putter
	jp corre_antes_de_golpear		;a8ca   ; si se tira hacia arriba, ensena la mitad de arriba
elige_efecto_empieza:		; La marca, en el centro
	ld a,(0d67eh)		;a8cd   ; 0xD67E si se ha vuelto atras
	dec a			;a8d0
	jr z,elige_efecto_empieza_A902		;a8d1
	ld a,040h		;a8d3   ; empieza en el centro
	ld (0d66fh),a		;a8d5   ; 0xD66F hacia donde va el efecto
	xor a			;a8d8
	ld (0d672h),a		;a8d9   ; 0xD672 si la barra baja
	ld (0d670h),a		;a8dc   ; 0xD670 la marca del efecto: X
	ld (0d671h),a		;a8df   ; 0xD671 la marca del efecto: Y
	ld (0d665h),a		;a8e2   ; 0xD665 cuenta de paso
	ld a,018h		;a8e5   ; en medio
	ld (0d66eh),a		;a8e7   ; 0xD66E la barra del efecto
	ld a,(0d31fh)		;a8ea   ; 0xD31F contra el ordenador
	and a			;a8ed   ; ¿sin ordenador?
	jr z,elige_efecto_empieza_A902		;a8ee
	ld a,(0c0ddh)		;a8f0   ; 0xC0DD a quien le toca: 0 o 1
	and a			;a8f3   ; ¿juega el 1?
	jr z,elige_efecto_empieza_A902		;a8f4
	ld (0d665h),a		;a8f6   ; 0xD665 cuenta de paso
	call azar		;a8f9   ; once vueltas
	and 003h		;a8fc   ; de una a cuatro vueltas
	inc a			;a8fe
	ld (0d666h),a		;a8ff   ; 0xD666 cuenta de paso
elige_efecto_empieza_A902:
	call mando		;a902   ; a
	ld (0d66dh),a		;a905   ; 0xD66D la tecla de antes
elige_efecto_cuadro:		; Un paso de la marca
	call espera_cuadro		;a908   ; hasta la siguiente interrupcion
	ld a,(0d671h)		;a90b   ; 0xD671 la marca del efecto: Y
	add a,08ch		;a90e   ; el centro de la bola grande
	ld h,a			;a910
	ld a,(0d670h)		;a911   ; 0xD670 la marca del efecto: X
	add a,025h		;a914
	ld l,a			;a916
	call pon_efecto		;a917   ; la marca de donde se golpea la bola
	ld a,(0d665h)		;a91a   ; 0xD665 cuenta de paso
	and a			;a91d
	jr z,elige_efecto_cuadro_A929		;a91e
	ld a,(0d666h)		;a920   ; 0xD666 cuenta de paso
	and a			;a923
	jp z,elige_efecto_ya		;a924   ; donde se haya parado
	jr elige_efecto_mueve		;a927   ; va y viene
elige_efecto_cuadro_A929:
	ld a,(0d66fh)		;a929   ; 0xD66F hacia donde va el efecto
	call tuerce_efecto		;a92c   ; izquierda y derecha
	jr nz,elige_efecto_cuadro_A957		;a92f
	ld hl,0d66dh		;a931   ; 0xD66D la tecla de antes
	ld a,(hl)			;a934
	ld (hl),c			;a935
	inc a			;a936
	jr z,elige_efecto_cuadro_A94C		;a937
	ld a,c			;a939
	inc a			;a93a
	jp z,elige_efecto_ya		;a93b   ; donde se haya parado
	inc a			;a93e
	jr nz,elige_efecto_cuadro_A94C		;a93f
	ld a,(0d327h)		;a941   ; 0xD327 en el desempate
	and a			;a944   ; ¿no hay desempate?
	jr nz,elige_efecto_cuadro_A94C		;a945
	inc a			;a947
	ld (0d67eh),a		;a948   ; 0xD67E si se ha vuelto atras
	ret			;a94b
elige_efecto_cuadro_A94C:
	call tecla_stop		;a94c   ; fila 7, bit 4
	jr nz,elige_efecto_mueve		;a94f   ; va y viene
	ld a,002h		;a951   ; otra vez la barra
	ld (0d67eh),a		;a953   ; 0xD67E si se ha vuelto atras
	ret			;a956
elige_efecto_cuadro_A957:
	cp 0ffh		;a957   ; ha dado la vuelta por la izquierda?
	jr nz,elige_efecto_cuadro_A95E		;a959
	inc a			;a95b
	jr elige_efecto_cuadro_A963		;a95c
elige_efecto_cuadro_A95E:
	cp 081h		;a95e   ; y por la derecha?
	jr nz,elige_efecto_cuadro_A963		;a960
	dec a			;a962
elige_efecto_cuadro_A963:
	ld (0d66fh),a		;a963   ; 0xD66F hacia donde va el efecto
elige_efecto_mueve:		; Va y viene
	ld a,(0c0dch)		;a966   ; 0xC0DC jugadores y nivel: el bit 0, dos jugadores; el resto, el nivel
	ld b,001h		;a969   ; en PRO va el doble de deprisa
	bit 2,a		;a96b   ; PRO
	jr z,elige_efecto_mueve_A970		;a96d
	inc b			;a96f
elige_efecto_mueve_A970:
	ld a,(0d672h)		;a970   ; 0xD672 si la barra baja
	and a			;a973
	ld hl,0d66eh		;a974   ; 0xD66E la barra del efecto
	ld a,(hl)			;a977
	jr z,elige_efecto_mueve_A982		;a978
	sub b			;a97a
	jr nz,elige_efecto_mueve_A98E		;a97b
	ld (0d672h),a		;a97d   ; 0xD672 si la barra baja
	jr elige_efecto_mueve_A98E		;a980
elige_efecto_mueve_A982:
	add a,b			;a982
	cp 030h		;a983   ; ha llegado al borde?
	jr nz,elige_efecto_mueve_A98E		;a985
	ld a,001h		;a987
	ld (0d672h),a		;a989   ; 0xD672 si la barra baja
	ld a,030h		;a98c
elige_efecto_mueve_A98E:
	ld (hl),a			;a98e
	cp 018h		;a98f   ; pasa por el centro?
	jr nz,elige_efecto_mueve_A99F		;a991
	ld c,a			;a993
	ld a,(0d665h)		;a994   ; 0xD665 cuenta de paso
	and a			;a997
	ld a,c			;a998
	jr z,elige_efecto_mueve_A99F		;a999
	ld hl,0d666h		;a99b   ; 0xD666 cuenta de paso
	dec (hl)			;a99e
elige_efecto_mueve_A99F:
	sub 018h		;a99f   ; contando desde el centro
	ld b,000h		;a9a1
	jp p,elige_efecto_mueve_A9AA		;a9a3
	neg		;a9a6   ; en positivo
	ld b,080h		;a9a8   ; al otro lado
elige_efecto_mueve_A9AA:
	ld c,a			;a9aa
	ld a,(0d66fh)		;a9ab   ; 0xD66F hacia donde va el efecto
	add a,b			;a9ae
	push af			;a9af
	call seno		;a9b0   ; DE, con signo
	ld a,c			;a9b3
	push bc			;a9b4
	call por_el_seno		;a9b5   ; a por lo que haya salido de la tabla del seno
	ld (0d670h),a		;a9b8   ; 0xD670 la marca del efecto: X
	pop bc			;a9bb
	pop af			;a9bc
	call coseno		;a9bd   ; el seno, un cuarto de vuelta antes
	ld a,c			;a9c0
	call por_el_seno		;a9c1   ; a por lo que haya salido de la tabla del seno
	ld (0d671h),a		;a9c4   ; 0xD671 la marca del efecto: Y
	jp elige_efecto_cuadro		;a9c7   ; un paso de la marca
elige_efecto_ya:		; Donde se haya parado
	ld (0d67eh),a		;a9ca   ; 0xD67E si se ha vuelto atras
corre_antes_de_golpear:		; Si se tira hacia arriba, ensena la mitad de arriba
	ld a,(0d68dh)		;a9cd   ; 0xD68D si el golpe es de prueba, sin pintarlo
	and a			;a9d0   ; ¿un golpe de verdad?
	ret nz			;a9d1
	ld a,(0c0e4h)		;a9d2   ; 0xC0E4 si se ve el green de cerca
	and a			;a9d5   ; ¿se ve el hoyo entero?
	ret nz			;a9d6
	ld a,(0d654h)		;a9d7   ; 0xD654 hacia donde
	cp 0c0h		;a9da   ; hacia abajo no hace falta
	ret nc			;a9dc
	cp 041h		;a9dd
	ret c			;a9df
	call corrido_maximo		;a9e0   ; 96 lineas en los hoyos altos y ninguna en los otros
	ld bc,(0d66ch)		;a9e3   ; 0xD66C lo que ha corrido el campo hacia abajo
	cp c			;a9e7
	ret z			;a9e8
	ld d,a			;a9e9
	ld hl,(0d625h)		;a9ea   ; 0xD625 la bola: Y, en puntos
	xor a			;a9ed
	ld b,a			;a9ee
	sbc hl,bc		;a9ef
	ld a,l			;a9f1
	add a,007h		;a9f2
	and 0f8h		;a9f4   ; en filas de ocho
	sub 018h		;a9f6   ; tres filas de margen
	ret c			;a9f8
	ret z			;a9f9
	ld b,a			;a9fa
	ld a,d			;a9fb
	ld hl,0d66ch		;a9fc   ; 0xD66C lo que ha corrido el campo hacia abajo
	sub (hl)			;a9ff
	ret z			;aa00
	cp b			;aa01
	jr nc,corre_antes_de_golpear_AA05		;aa02
	ld b,a			;aa04
corre_antes_de_golpear_AA05:
	srl b		;aa05   ; entre 2
	srl b		;aa07   ; entre 4
	srl b		;aa09   ; entre 8
	jp golpe_corre_ya		;aa0b   ; tantas filas
tuerce_efecto:		; Izquierda y derecha
	ld b,a			;aa0e
	push bc			;aa0f
	call mando		;aa10   ; a
	pop bc			;aa13
	ld c,a			;aa14
	ld a,b			;aa15
	ret z			;aa16
	ld a,c			;aa17
	cp 003h		;aa18   ; a la derecha
	jr z,tuerce_efecto_AA23		;aa1a
	cp 007h		;aa1c   ; a la izquierda
	jr z,$+7		;aa1e
	xor a			;aa20
	ld a,b			;aa21
	ret			;aa22
tuerce_efecto_AA23:
	inc b			;aa23
	cp 005h		;aa24
	or 0ffh		;aa26
	ld a,b			;aa28
	ret			;aa29
sin_uso_corrido:		; No la llama nadie
	call corrido_maximo		;aa2a   ; 96 lineas en los hoyos altos y ninguna en los otros
	ld (0d66ch),a		;aa2d   ; 0xD66C lo que ha corrido el campo hacia abajo
	ret			;aa30
corrido_maximo:		; 96 lineas en los hoyos altos y ninguna en los otros
	ld a,(0c0eah)		;aa31   ; 0xC0EA si el hoyo es alto (39 filas) o no (27)
	and a			;aa34   ; ¿hoyo corto?
	ld a,000h		;aa35
	ret z			;aa37
	ld a,060h		;aa38   ; 96 lineas
	ret			;aa3a
bolas_al_tee:		; Las dos
	xor a			;aa3b
	ld (0d654h),a		;aa3c   ; 0xD654 hacia donde
	ld (0d661h),a		;aa3f   ; 0xD661 si el 1 ha acabado el hoyo
	ld (0d662h),a		;aa42   ; 0xD662 si el 2 ha acabado el hoyo
	ld (0d675h),a		;aa45   ; 0xD675 si le ha dado a un arbol
	ld h,a			;aa48
	ld l,a			;aa49
	ld (0d620h),hl		;aa4a   ; 0xD620 la bola: X, tres bytes
	ld (0d623h),hl		;aa4d   ; 0xD623 la bola: Y, cuatro bytes
	ld (0d627h),hl		;aa50   ; 0xD627 la bola: altura, cuatro bytes
	ld (0d65dh),hl		;aa53   ; 0xD65D sitio en el que se vio
	ld (0d65fh),hl		;aa56   ; 0xD65F sitio en el que se vio el 2
	ld (0d629h),hl		;aa59   ; 0xD629 la bola: altura, en puntos
	inc a			;aa5c
	ld (0d676h),a		;aa5d   ; 0xD676 lo que hay debajo de la bola
	ld (0d677h),a		;aa60   ; 0xD677 lo que habia debajo
	ld a,(0d689h)		;aa63   ; 0xD689 el tee: X
	add a,00bh		;aa66   ; en medio del tee
	ld (0d622h),a		;aa68   ; 0xD622 la bola: X, en puntos
	ld bc,000d8h		;aa6b   ; 216 lineas de campo
	ld a,(0c0eah)		;aa6e   ; 0xC0EA si el hoyo es alto (39 filas) o no (27)
	and a			;aa71   ; ¿hoyo corto?
	jr z,bolas_al_tee_AA77		;aa72
	ld bc,00138h		;aa74   ; o 312
bolas_al_tee_AA77:
	ld (0d663h),bc		;aa77   ; 0xD663 hasta que Y llega el campo
	ld hl,(0d68ah)		;aa7b   ; 0xD68A el tee: Y
	ld de,00007h		;aa7e
	add hl,de			;aa81
	ld (0d625h),hl		;aa82   ; 0xD625 la bola: Y, en puntos
	call guarda_la_bola_del_1		;aa85   ; once bytes
	jp guarda_la_bola_del_2		;aa88   ; once bytes

; ----------------------------------------------------------------------
; ===== EL GOLPE: LA FISICA =====
; ----------------------------------------------------------------------
golpe:		; La bola, cuadro a cuadro, hasta que se para. Con D68D a 1 no pinta ni espera: es el ordenador probando
	xor a			;aa8b   ; por golpear
	ld (0d61fh),a		;aa8c   ; 0xD61F la bola: 0 preparada, 1 en marcha, 2 parada
golpe_cuadro:		; Un cuadro de la bola
	call bola_paso		;aa8f   ; prepara el golpe la primera vez y luego da un paso por cuadro
	ld a,(0c0ddh)		;aa92   ; 0xC0DD a quien le toca: 0 o 1
	and a			;aa95   ; ¿juega el 1?
	jr nz,golpe_cuadro_AA9D		;aa96
	call guarda_la_bola_del_1		;aa98   ; once bytes
	jr golpe_pinta		;aa9b   ; el que juega es el de siempre
golpe_cuadro_AA9D:
	call guarda_la_bola_del_2		;aa9d   ; once bytes
golpe_pinta:		; El que juega es el de siempre
	ld a,(0d68dh)		;aaa0   ; 0xD68D si el golpe es de prueba, sin pintarlo
	and a			;aaa3   ; si no es de prueba, se pinta
	call z,pinta_la_bola		;aaa4   ; donde toque, mas grande cuanto mas alta
	ld a,(0d61fh)		;aaa7   ; 0xD61F la bola: 0 preparada, 1 en marcha, 2 parada
	cp 002h		;aaaa   ; ¿parada?
	jr nz,golpe_cuadro		;aaac   ; un cuadro de la bola
	ld hl,0ffffh		;aaae   ; para que la siguiente se pinte seguro
	ld (0d65dh),hl		;aab1   ; 0xD65D sitio en el que se vio
	ld (0d65fh),hl		;aab4   ; 0xD65F sitio en el que se vio el 2
	ld a,(0d68dh)		;aab7   ; 0xD68D si el golpe es de prueba, sin pintarlo
	and a			;aaba   ; ¿un golpe de verdad?
	jr z,golpe_acabado		;aabb   ; que se ha encontrado, y a quien le toca
	ld a,(0c0e4h)		;aabd   ; 0xC0E4 si se ve el green de cerca
	and a			;aac0   ; ¿se ve el hoyo entero?
	jr z,golpe_pinta_AACB		;aac1
	call sitio_en_el_green		;aac3   ; c y L
	ld a,c			;aac6   ; el resultado de la prueba
	ld h,000h		;aac7
	jr golpe_pinta_AAD1		;aac9
golpe_pinta_AACB:
	ld a,(0d622h)		;aacb   ; 0xD622 la bola: X, en puntos
	ld hl,(0d625h)		;aace   ; 0xD625 la bola: Y, en puntos
golpe_pinta_AAD1:
	ld (0db98h),a		;aad1   ; 0xDB98 donde ha caido la prueba: X
	ld (0db99h),hl		;aad4   ; 0xDB99 donde ha caido la prueba: Y
	ld a,(0d676h)		;aad7   ; 0xD676 lo que hay debajo de la bola
	ld hl,0db9bh		;aada   ; 0xDB9B que habia donde ha caido
	or (hl)			;aadd
	ld (hl),a			;aade
	ld a,(0d678h)		;aadf   ; 0xD678 lo que habia debajo, apartado
	ld (0d676h),a		;aae2   ; 0xD676 lo que hay debajo de la bola
	ld a,(0d67ah)		;aae5   ; 0xD67A apartado
	ld (0d677h),a		;aae8   ; 0xD677 lo que habia debajo
	ld a,(0d67bh)		;aaeb   ; 0xD67B apartado
	ld (0d662h),a		;aaee   ; 0xD662 si el 2 ha acabado el hoyo
	ld hl,0d641h		;aaf1   ; y todo como estaba
	ld de,0d636h		;aaf4   ; 0xD636 la bola del 2, guardada
	ld bc,00007h		;aaf7
	ldir		;aafa   ; copiado
	ld hl,00000h		;aafc
	ld (0d63dh),hl		;aaff   ; 0xD63D la altura de la del 2
	ld (0d63fh),hl		;ab02   ; 0xD63F la altura de la del 2
	jp trae_la_bola_del_2		;ab05   ; once bytes
golpe_acabado:		; Que se ha encontrado, y a quien le toca
	ld a,(0c0ddh)		;ab08   ; 0xC0DD a quien le toca: 0 o 1
	ld hl,0d5f9h		;ab0b   ; 0xD5F9 donde esta la bola del 1
	and a			;ab0e   ; ¿juega el 1?
	jr z,golpe_acabado_AB12		;ab0f
	inc hl			;ab11
golpe_acabado_AB12:
	ld a,(0d676h)		;ab12   ; 0xD676 lo que hay debajo de la bola
	ld (0cc76h),a		;ab15   ; 0xCC76 donde esta la bola: 1 el tee, 2 rough, 3 bunker, 4 agua, 5 fuera, 7 green, 8 dentro
	ld (hl),a			;ab18
	call mensaje_del_golpe		;ab19   ; donde ha quedado, o lo que ha hecho en el hoyo
	ld a,(0c0e4h)		;ab1c   ; 0xC0E4 si se ve el green de cerca
	ld (0d694h),a		;ab1f   ; 0xD694 si se acaba de ver el green de cerca
	ld hl,0d661h		;ab22   ; 0xD661 si el 1 ha acabado el hoyo
	ld a,(0c0ddh)		;ab25   ; 0xC0DD a quien le toca: 0 o 1
	and a			;ab28   ; ¿juega el 1?
	jr z,golpe_acabado_AB30		;ab29
	ld b,(hl)			;ab2b
	inc hl			;ab2c
	ld a,(hl)			;ab2d
	jr golpe_acabado_AB33		;ab2e
golpe_acabado_AB30:
	ld a,(hl)			;ab30
	inc hl			;ab31
	ld b,(hl)			;ab32
golpe_acabado_AB33:
	and a			;ab33
	jr z,golpe_castigo		;ab34   ; agua o fuera de limites
	call juegan_dos		;ab36   ; NZ si juegan dos
	ld a,008h		;ab39   ; ha acabado el hoyo
	jr z,golpe_acabado_AB46		;ab3b
	ld a,b			;ab3d
	and a			;ab3e
	jr z,golpe_castigo		;ab3f   ; agua o fuera de limites
	ld a,008h		;ab41   ; dentro
	ld (0d5fah),a		;ab43   ; 0xD5FA donde esta la bola del 2
golpe_acabado_AB46:
	ld (0d5f9h),a		;ab46   ; 0xD5F9 donde esta la bola del 1
	jp aleja_el_green		;ab49   ; vuelve a la vista del hoyo entero
golpe_castigo:		; Agua o fuera de limites
	ld a,(0d676h)		;ab4c   ; 0xD676 lo que hay debajo de la bola
	ld b,a			;ab4f
	ld a,(0d679h)		;ab50   ; 0xD679 si esta en el aire
	and a			;ab53   ; ¿en el suelo?
	ld a,b			;ab54
	jr nz,golpe_guarda		;ab55   ; la bola del que ha golpeado
	cp 005h		;ab57   ; en el agua vuelve al ultimo sitio bueno
	jr z,golpe_castigo_AB64		;ab59
	cp 004h		;ab5b   ; al agua?
	jr nz,golpe_guarda		;ab5d   ; la bola del que ha golpeado
	call vuelve_al_sitio_bueno		;ab5f   ; el ultimo en seco
	jr golpe_castigo_AB67		;ab62
golpe_castigo_AB64:
	call vuelve_al_sitio_del_golpe		;ab64   ; fuera de limites, a donde se golpeo
golpe_castigo_AB67:
	call terreno		;ab67   ; pregunta al banco 7
	ld b,a			;ab6a
	ld hl,0d5f9h		;ab6b   ; 0xD5F9 donde esta la bola del 1
	ld a,(0c0ddh)		;ab6e   ; 0xC0DD a quien le toca: 0 o 1
	and a			;ab71   ; ¿juega el 1?
	jr z,golpe_castigo_AB75		;ab72
	inc hl			;ab74
golpe_castigo_AB75:
	ld (hl),b			;ab75
	call pinta_la_bola		;ab76   ; donde toque, mas grande cuanto mas alta
golpe_guarda:		; La bola del que ha golpeado
	ld a,(0c0ddh)		;ab79   ; 0xC0DD a quien le toca: 0 o 1
	and a			;ab7c   ; ¿juega el 1?
	push af			;ab7d
	jr z,golpe_guarda_AB85		;ab7e
	call guarda_la_bola_del_2		;ab80   ; once bytes
	jr golpe_guarda_AB88		;ab83
golpe_guarda_AB85:
	call guarda_la_bola_del_1		;ab85   ; once bytes
golpe_guarda_AB88:
	pop af			;ab88
	ld (0d0adh),a		;ab89   ; 0xD0AD de quien es la ventaja
	call juegan_dos		;ab8c   ; NZ si juegan dos
	call nz,a_quien_le_toca		;ab8f   ; si ninguno ha acabado, al que esta mas lejos del agujero
	ld hl,0d5f9h		;ab92   ; 0xD5F9 donde esta la bola del 1
	ld a,(0d0adh)		;ab95   ; 0xD0AD de quien es la ventaja
	and a			;ab98
	jr z,golpe_guarda_ABA2		;ab99
	inc hl			;ab9b
	push hl			;ab9c
	call trae_la_bola_del_2		;ab9d   ; once bytes
	jr golpe_guarda_ABA6		;aba0
golpe_guarda_ABA2:
	push hl			;aba2
	call trae_la_bola_del_1		;aba3   ; once bytes
golpe_guarda_ABA6:
	pop hl			;aba6
	ld a,(hl)			;aba7
	ld (0d676h),a		;aba8   ; 0xD676 lo que hay debajo de la bola
	ld (0d677h),a		;abab   ; 0xD677 lo que habia debajo
	ld a,(0c0e4h)		;abae   ; 0xC0E4 si se ve el green de cerca
	and a			;abb1   ; ¿se ve el hoyo entero?
	jr z,golpe_corre		;abb2   ; si la bola se ha ido de lo que se ve, el campo la sigue
	call juegan_dos		;abb4   ; NZ si juegan dos
	jr z,golpe_corre		;abb7   ; si la bola se ha ido de lo que se ve, el campo la sigue
	ld a,(hl)			;abb9
	cp 007h		;abba   ; en el green?
	call nz,aleja_el_green		;abbc   ; vuelve a la vista del hoyo entero
golpe_corre:		; Si la bola se ha ido de lo que se ve, el campo la sigue
	ld hl,(0d68ah)		;abbf   ; 0xD68A el tee: Y
	ld de,00007h		;abc2
	add hl,de			;abc5
	ld de,(0d625h)		;abc6   ; 0xD625 la bola: Y, en puntos
	and a			;abca
	sbc hl,de		;abcb   ; esta en el tee?
	jr nz,golpe_corre_ABD9		;abcd
	ld a,(0d689h)		;abcf   ; 0xD689 el tee: X
	add a,00bh		;abd2
	ld hl,0d622h		;abd4   ; 0xD622 la bola: X, en puntos
	sub (hl)			;abd7
	ret z			;abd8
golpe_corre_ABD9:
	ld a,(0c0e4h)		;abd9   ; 0xC0E4 si se ve el green de cerca
	and a			;abdc   ; ¿se ve el hoyo entero?
	ret nz			;abdd
	ld a,(0d66ch)		;abde   ; 0xD66C lo que ha corrido el campo hacia abajo
	ld hl,(0d625h)		;abe1   ; 0xD625 la bola: Y, en puntos
	ld e,a			;abe4
	xor a			;abe5
	ld d,a			;abe6
	sbc hl,de		;abe7
	ld a,l			;abe9
	add a,007h		;abea
	and 0f8h		;abec
	sub 0b8h		;abee   ; 184 lineas: por debajo de lo que se ve
	jr c,golpe_corre_abajo		;abf0   ; o hacia abajo
	ret z			;abf2
	cp 032h		;abf3   ; demasiado lejos
	jr nc,golpe_corre_abajo		;abf5   ; o hacia abajo
	ld b,a			;abf7
	push bc			;abf8
	call corrido_maximo		;abf9   ; 96 lineas en los hoyos altos y ninguna en los otros
	pop bc			;abfc
	ld hl,0d66ch		;abfd   ; 0xD66C lo que ha corrido el campo hacia abajo
	sub (hl)			;ac00
	ret z			;ac01
	cp b			;ac02
	jr nc,golpe_corre_AC06		;ac03
	ld b,a			;ac05
golpe_corre_AC06:
	srl b		;ac06   ; entre 2
	srl b		;ac08   ; entre 4
	srl b		;ac0a   ; entre 8
	jr golpe_corre_ya		;ac0c   ; tantas filas
golpe_corre_abajo:		; O hacia abajo
	neg		;ac0e   ; en positivo
	ld b,a			;ac10
	ld hl,0d66ch		;ac11   ; 0xD66C lo que ha corrido el campo hacia abajo
	ld a,(hl)			;ac14
	and a			;ac15
	ret z			;ac16
	sub b			;ac17
	jr nc,golpe_corre_abajo_AC1B		;ac18
	ld b,a			;ac1a
golpe_corre_abajo_AC1B:
	srl b		;ac1b   ; entre 2
	srl b		;ac1d   ; entre 4
	srl b		;ac1f   ; entre 8
	jr $+5		;ac21
golpe_corre_ya:		; Tantas filas
	ld a,001h		;ac23
	cp 0afh		;ac25   ; el AF de dentro de este cp es un `xor a`: 0xAC21 salta ahi para correr al reves
	jp corre_varias		;ac27   ; b filas
juegan_dos:		; NZ si juegan dos
	ld a,(0c0dch)		;ac2a   ; 0xC0DC jugadores y nivel: el bit 0, dos jugadores; el resto, el nivel
	bit 0,a		;ac2d   ; dos jugadores
	ret nz			;ac2f
	ld a,(0d07bh)		;ac30   ; 0xD07B juego: 0 por golpes, 1 por hoyos, 2 a 5 torneo de 1 a 4 dias
	and a			;ac33   ; ¿por golpes?
	ret			;ac34
a_quien_le_toca:		; Si ninguno ha acabado, al que esta mas lejos del agujero
	ld hl,0d661h		;ac35   ; 0xD661 si el 1 ha acabado el hoyo
	ld a,(hl)			;ac38
	inc hl			;ac39
	ld b,(hl)			;ac3a
	cp b			;ac3b   ; los dos igual?
	jp nz,a_quien_ya		;ac3c   ; se trae su bola
	and a			;ac3f
	ret nz			;ac40
	ld hl,0d5f9h		;ac41   ; 0xD5F9 donde esta la bola del 1
	ld a,(hl)			;ac44
	inc hl			;ac45
	ld b,(hl)			;ac46
	cp b			;ac47   ; en el mismo suelo?
	jr z,a_quien_le_toca_AC58		;ac48
	cp 007h		;ac4a   ; el que esta en el green espera
	ld a,001h		;ac4c
	jp z,a_quien_ya		;ac4e   ; se trae su bola
	ld a,b			;ac51
	cp 007h		;ac52
	ld a,000h		;ac54
	jr z,a_quien_ya		;ac56   ; se trae su bola
a_quien_le_toca_AC58:
	ld hl,0c0dah		;ac58   ; 0xC0DA golpes del 1 en este hoyo
	ld a,(0c0ddh)		;ac5b   ; 0xC0DD a quien le toca: 0 o 1
	xor 001h		;ac5e
	ld b,a			;ac60
	jr z,a_quien_le_toca_AC64		;ac61
	inc hl			;ac63
a_quien_le_toca_AC64:
	ld a,(hl)			;ac64
	and a			;ac65
	jr nz,a_quien_le_toca_AC6B		;ac66
	ld a,b			;ac68
	jr a_quien_ya		;ac69   ; se trae su bola
a_quien_le_toca_AC6B:
	xor a			;ac6b
	call distancia_al_agujero		;ac6c   ; la de uno de los dos
	push hl			;ac6f
	ld a,001h		;ac70
	call distancia_al_agujero		;ac72   ; la de uno de los dos
	ex de,hl			;ac75
	pop hl			;ac76
	xor a			;ac77
	sbc hl,de		;ac78   ; cual esta mas lejos
	jr nc,a_quien_ya		;ac7a   ; se trae su bola
	inc a			;ac7c
a_quien_ya:		; Se trae su bola
	ld (0d0adh),a		;ac7d   ; 0xD0AD de quien es la ventaja
	and a			;ac80
	jp z,trae_la_bola_del_1		;ac81   ; once bytes
	jp trae_la_bola_del_2		;ac84   ; once bytes
distancia_al_agujero:		; La de uno de los dos
	and a			;ac87
	jr nz,distancia_al_agujero_AC8F		;ac88
	call trae_la_bola_del_1		;ac8a   ; once bytes
	jr distancia_al_agujero_AC92		;ac8d
distancia_al_agujero_AC8F:
	call trae_la_bola_del_2		;ac8f   ; once bytes
distancia_al_agujero_AC92:
	ld a,(0c0e4h)		;ac92   ; 0xC0E4 si se ve el green de cerca
	and a			;ac95   ; ¿se ve el hoyo entero?
	jr z,distancia_al_agujero_ACA9		;ac96
	call sitio_en_el_green		;ac98   ; c y L
	ld a,(0d685h)		;ac9b   ; 0xD685 el agujero en el green: X
	add a,002h		;ac9e   ; el centro del agujero
	ld e,a			;aca0
	ld a,(0d686h)		;aca1   ; 0xD686 el agujero en el green: Y
	inc a			;aca4
	ld d,a			;aca5
	ld a,c			;aca6
	jr distancia_larga		;aca7   ; la raiz de 16 bits, buscada por mitades
distancia_al_agujero_ACA9:
	ld a,(0d68eh)		;aca9   ; 0xD68E el agujero en el hoyo: X
	ld e,a			;acac
	ld a,(0d68fh)		;acad   ; 0xD68F el agujero en el hoyo: Y
	ld d,a			;acb0
	ld hl,(0d625h)		;acb1   ; 0xD625 la bola: Y, en puntos
	ld a,(0d622h)		;acb4   ; 0xD622 la bola: X, en puntos
distancia_larga:		; La raiz de 16 bits, buscada por mitades
	sub e			;acb7
	jp p,distancia_larga_ACBD		;acb8
	neg		;acbb   ; en positivo
distancia_larga_ACBD:
	ld c,a			;acbd
	xor a			;acbe
	ld e,d			;acbf
	ld d,a			;acc0
	sbc hl,de		;acc1
	jp p,distancia_larga_ACCC		;acc3
	ex de,hl			;acc6
	ld l,a			;acc7
	ld h,a			;acc8
	and a			;acc9
	sbc hl,de		;acca
distancia_larga_ACCC:
	ld b,000h		;accc
	push bc			;acce
	ld a,h			;accf
	call cuadrado_largo		;acd0   ; de un numero de 9 bits
	pop de			;acd3
	push af			;acd4
	push hl			;acd5
	ex de,hl			;acd6
	ld a,h			;acd7
	call cuadrado_largo		;acd8   ; de un numero de 9 bits
	pop de			;acdb
	pop bc			;acdc
	add hl,de			;acdd
	adc a,b			;acde
	and a			;acdf
	jr nz,raiz_larga		;ace0   ; cuando no cabe en 16 bits
	call raiz		;ace2   ; a = la raiz de DE, buscada por mitades en la tabla de cuadrados
	ld l,a			;ace5
	ld h,000h		;ace6
	ret			;ace8
raiz_larga:		; Cuando no cabe en 16 bits
	exx			;ace9   ; cambia de registros
	ex af,af'			;acea   ; aparta A
	ld hl,001ffh		;aceb   ; hasta 511
	ld de,00000h		;acee
	ld b,d			;acf1
	ld c,e			;acf2
raiz_larga_mitad:		; Parte la distancia que queda
	push hl			;acf3
	and a			;acf4
	sbc hl,de		;acf5
	sra h		;acf7   ; entre 2, con signo
	rr l		;acf9
	ld a,h			;acfb   ; ¿HL = 0?
	or l			;acfc
	jr nz,raiz_larga_mitad_AD03		;acfd
	pop hl			;acff
	ld h,b			;ad00
	ld l,c			;ad01
	ret			;ad02
raiz_larga_mitad_AD03:
	add hl,de			;ad03
	ld a,h			;ad04
	push hl			;ad05
	push bc			;ad06
	call cuadrado_largo		;ad07   ; de un numero de 9 bits
	pop bc			;ad0a
	push hl			;ad0b
	exx			;ad0c   ; cambia de registros
	pop de			;ad0d
	ld b,a			;ad0e
	ex af,af'			;ad0f   ; aparta A
	call compara_17_bits		;ad10   ; el que sobra y los 16
	exx			;ad13   ; cambia de registros
	pop de			;ad14
	pop hl			;ad15
	jr nz,raiz_larga_mitad_AD1C		;ad16
	ex af,af'			;ad18   ; aparta A
	ld h,b			;ad19
	ld l,c			;ad1a
	ret			;ad1b
raiz_larga_mitad_AD1C:
	jr c,raiz_larga_mitad_AD22		;ad1c
	ld b,d			;ad1e
	ld c,e			;ad1f
	jr raiz_larga_mitad		;ad20   ; parte la distancia que queda
raiz_larga_mitad_AD22:
	ld h,d			;ad22
	ld l,e			;ad23
	jr raiz_larga_mitad		;ad24   ; parte la distancia que queda
compara_17_bits:		; El que sobra y los 16
	cp b			;ad26   ; el bit que sobra
	ret c			;ad27
	jr z,compara_17_bits_AD2B		;ad28
	ret			;ad2a
compara_17_bits_AD2B:
	push hl			;ad2b
	and a			;ad2c
	sbc hl,de		;ad2d
	pop hl			;ad2f
	ret			;ad30
cuadrado_largo:		; De un numero de 9 bits
	ld b,l			;ad31
	and a			;ad32
	push af			;ad33
	call cuadrados		;ad34   ; HL y DE = los cuadrados de L y de E
	pop af			;ad37
	ret z			;ad38
	ld a,b			;ad39
	add a,a			;ad3a   ; x2
	ld d,a			;ad3b
	ld e,000h		;ad3c
	ld a,001h		;ad3e
	adc a,a			;ad40
	add hl,de			;ad41
	adc a,000h		;ad42
	ret			;ad44
bola_paso:		; Prepara el golpe la primera vez y luego da un paso por cuadro
	ld a,(0d61fh)		;ad45   ; 0xD61F la bola: 0 preparada, 1 en marcha, 2 parada
	and a			;ad48   ; ¿por golpear?
	jp nz,bola_avanza		;ad49   ; suma las tres velocidades al sitio
	xor a			;ad4c
	ld (0d67ch),a		;ad4d   ; 0xD67C si ha dado en el borde del hoyo
	ld (0d675h),a		;ad50   ; 0xD675 si le ha dado a un arbol
	inc a			;ad53
	ld (0d68ch),a		;ad54   ; 0xD68C si la bola suena al volar
	ld a,010h		;ad57   ; lejos del agujero, para empezar
	ld (0d66bh),a		;ad59   ; 0xD66B lo mas cerca que ha pasado del hoyo
	call guarda_sitio_del_golpe		;ad5c   ; por si se va fuera
	call guarda_sitio_bueno		;ad5f   ; por si cae al agua
	ld a,(0d68dh)		;ad62   ; 0xD68D si el golpe es de prueba, sin pintarlo
	and a			;ad65   ; ¿un golpe de verdad?
	jr z,bola_paso_AD8B		;ad66
	xor a			;ad68   ; callada
	ld (0d68ch),a		;ad69   ; 0xD68C si la bola suena al volar
	ld (0db9bh),a		;ad6c   ; 0xDB9B que habia donde ha caido
	ld a,(0d676h)		;ad6f   ; 0xD676 lo que hay debajo de la bola
	ld (0d678h),a		;ad72   ; 0xD678 lo que habia debajo, apartado
	ld a,(0d677h)		;ad75   ; 0xD677 lo que habia debajo
	ld (0d67ah),a		;ad78   ; 0xD67A apartado
	ld a,(0d662h)		;ad7b   ; 0xD662 si el 2 ha acabado el hoyo
	ld (0d67bh),a		;ad7e   ; 0xD67B apartado
	ld a,018h		;ad81   ; la marca, en el centro
	ld (0d66eh),a		;ad83   ; 0xD66E la barra del efecto
	ld a,040h		;ad86
	ld (0d66fh),a		;ad88   ; 0xD66F hacia donde va el efecto
bola_paso_AD8B:
	ld a,(0c0e0h)		;ad8b   ; 0xC0E0 el palo
	cp 011h		;ad8e   ; el putter, el 17
	ld a,000h		;ad90
	jr nz,bola_paso_AD95		;ad92
	inc a			;ad94
bola_paso_AD95:
	ld (0d673h),a		;ad95   ; 0xD673 si es el putter
	ld a,(0d676h)		;ad98   ; 0xD676 lo que hay debajo de la bola
	push af			;ad9b
	add a,a			;ad9c   ; x2
	ld b,a			;ad9d
	ld a,(0d67fh)		;ad9e   ; 0xD67F el dia que hace: 0, 1 o 2
	and 002h		;ada1   ; solo cuenta si llueve
	srl a		;ada3
	add a,b			;ada5
	ld hl,0adeeh		;ada6   ; la fuerza que quita el suelo
	call lee_de_tabla		;ada9   ; a =
	ld e,a			;adac
	pop af			;adad
	cp 002h		;adae   ; desde la arena, y en los niveles altos, quita mas
	jr nz,bola_paso_ADBC		;adb0
	ld a,(0c0dch)		;adb2   ; 0xC0DC jugadores y nivel: el bit 0, dos jugadores; el resto, el nivel
	and 006h		;adb5
	add a,a			;adb7   ; x2
	neg		;adb8   ; en positivo
	add a,e			;adba   ; a mas nivel, menos fuerza desde el rough
	ld e,a			;adbb
bola_paso_ADBC:
	ld a,(0c0e1h)		;adbc   ; 0xC0E1 la potencia, de 0 a 47
	add a,008h		;adbf   ; la potencia mas 8, por lo que quita el suelo
	call por		;adc1   ; HL = A x E
	ld e,a			;adc4
	ld a,(0c0e0h)		;adc5   ; 0xC0E0 el palo
	ld hl,0b863h		;adc8   ; y por la fuerza del palo
	call lee_de_tabla		;adcb   ; a =
	call con_cuatro_teclas		;adce   ; con STOP, BS, SELECT y RETURN pulsadas a la vez, el palo pega 11 mas
	call por		;add1   ; HL = A x E
	add hl,hl			;add4
	ld a,h			;add5
	ld (0d66ah),a		;add6   ; 0xD66A fuerza del golpe
	jr $+37		;add9
con_cuatro_teclas:		; Con STOP, BS, SELECT y RETURN pulsadas a la vez, el palo pega 11 mas
	push af			;addb
	push de			;addc
	ld a,007h		;addd
	call 00141h		;addf   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix | la fila 7
	xor 00fh		;ade2   ; cero solo con los bits 4 a 7 pulsados y los otros no
	ld b,00bh		;ade4
	jr z,con_cuatro_teclas_ADEA		;ade6
	ld b,000h		;ade8
con_cuatro_teclas_ADEA:
	pop de			;adea
	pop af			;adeb
	add a,b			;adec
	ret			;aded

; ----------------------------------------------------------------------
; DATOS t_fuerza_suelo: Lo que queda del golpe segun el suelo y el dia
;   0xadee..0xadfe  (16 bytes)
DATA_t_fuerza_suelo:
	defb 0ffh,0fdh,0ffh,0fdh,0fdh,0fch,0cch,0cbh,000h,000h,000h,000h,000h,000h,0ffh,0fdh	; adee  ................

; ======================================================================
; CODIGO 0xadfe..0xb062  (612 bytes)
; ======================================================================


bola_paso_efecto:		; Lo que se ha elegido en la bola grande
	ld a,(0d673h)		;adfe   ; 0xD673 si es el putter
	and a			;ae01   ; ¿no es el putter?
	jr z,bola_efecto		;ae02   ; el putter no lleva efecto
	ld a,004h		;ae04   ; el angulo de siempre
	ld (0d656h),a		;ae06   ; 0xD656 el efecto hacia atras
	xor a			;ae09
	ld (0d655h),a		;ae0a   ; 0xD655 el efecto a los lados
	jr bola_sube		;ae0d   ; el angulo del palo reparte la fuerza entre adelante y arriba
bola_efecto:		; La marca, en una parte de lado y otra hacia atras
	ld a,(0d66eh)		;ae0f   ; 0xD66E la barra del efecto
	sub 018h		;ae12   ; contando desde el centro
	ld b,000h		;ae14
	jp p,bola_efecto_AE1D		;ae16
	neg		;ae19   ; en positivo
	ld b,080h		;ae1b
bola_efecto_AE1D:
	ld c,a			;ae1d
	ld a,(0d66fh)		;ae1e   ; 0xD66F hacia donde va el efecto
	add a,b			;ae21
	push af			;ae22
	call seno		;ae23   ; DE, con signo
	ld a,c			;ae26
	push bc			;ae27
	call por_el_seno		;ae28   ; a por lo que haya salido de la tabla del seno
	neg		;ae2b   ; en positivo
	ld (0d655h),a		;ae2d   ; 0xD655 el efecto a los lados
	pop bc			;ae30
	pop af			;ae31
	call coseno		;ae32   ; el seno, un cuarto de vuelta antes
	ld a,c			;ae35
	call por_el_seno		;ae36   ; a por lo que haya salido de la tabla del seno
	ld a,h			;ae39
	add a,004h		;ae3a   ; ya con el angulo del palo
	ld (0d656h),a		;ae3c   ; 0xD656 el efecto hacia atras
	ld a,(0d676h)		;ae3f   ; 0xD676 lo que hay debajo de la bola
	cp 002h		;ae42   ; ¿rough?
	jr z,bola_efecto_arena		;ae44   ; desde el rough y el bunker no hay efecto hacia atras
	cp 003h		;ae46   ; ¿arena?
	jr nz,bola_efecto_fuerza		;ae48   ; con efecto hacia delante pega menos
bola_efecto_arena:		; Desde el rough y el bunker no hay efecto hacia atras
	xor a			;ae4a
	ld (0d656h),a		;ae4b   ; 0xD656 el efecto hacia atras
bola_efecto_fuerza:		; Con efecto hacia delante pega menos
	ld a,(0d656h)		;ae4e   ; 0xD656 el efecto hacia atras
	and a			;ae51
	jp p,bola_sube		;ae52   ; el angulo del palo reparte la fuerza entre adelante y arriba
	ld hl,0d66ah		;ae55   ; 0xD66A fuerza del golpe
	ld a,(hl)			;ae58
	sra (hl)		;ae59
	sra (hl)		;ae5b
	sub (hl)			;ae5d
	ld (hl),a			;ae5e
bola_sube:		; El angulo del palo reparte la fuerza entre adelante y arriba
	ld a,(0d656h)		;ae5f   ; 0xD656 el efecto hacia atras
	sub 004h		;ae62   ; lo que se ha apartado del centro
	jp p,bola_sube_AE69		;ae64
	neg		;ae67   ; en positivo
bola_sube_AE69:
	ld e,a			;ae69
	ld a,(0d66ah)		;ae6a   ; 0xD66A fuerza del golpe
	call por_signo		;ae6d   ; lo mismo, con signo
	add hl,hl			;ae70
	ld b,h			;ae71
	ld hl,0d66ah		;ae72   ; 0xD66A fuerza del golpe
	ld a,(hl)			;ae75
	sub b			;ae76
	ld (hl),a			;ae77
	ld a,(0d673h)		;ae78   ; 0xD673 si es el putter
	and a			;ae7b   ; ¿no es el putter?
	ld a,000h		;ae7c
	jr nz,bola_sube_AE96		;ae7e
	ld a,(0c0e0h)		;ae80   ; 0xC0E0 el palo
	ld hl,0b851h		;ae83   ; lo tumbado que esta el palo
	call lee_de_tabla		;ae86   ; a =
	ld b,a			;ae89
	ld a,(0d656h)		;ae8a   ; 0xD656 el efecto hacia atras
	sub 004h		;ae8d
	sra a		;ae8f
	sra a		;ae91
	sra a		;ae93
	add a,b			;ae95
bola_sube_AE96:
	add a,040h		;ae96   ; el angulo, desde la vertical
	push af			;ae98
	call seno		;ae99   ; DE, con signo
	ld a,(0d66ah)		;ae9c   ; 0xD66A fuerza del golpe
	call por_el_seno		;ae9f   ; a por lo que haya salido de la tabla del seno
	ld (0d652h),hl		;aea2   ; 0xD652 fuerza del golpe
	pop af			;aea5
	call coseno		;aea6   ; el seno, un cuarto de vuelta antes
	ld a,(0d66ah)		;aea9   ; 0xD66A fuerza del golpe
	call por_el_seno		;aeac   ; a por lo que haya salido de la tabla del seno
	xor a			;aeaf
	ld (0d651h),a		;aeb0   ; 0xD651 velocidad hacia arriba, el signo
	add hl,hl			;aeb3
	rl a		;aeb4
	add hl,hl			;aeb6
	rl a		;aeb7
	add hl,hl			;aeb9
	rl a		;aeba
	ld (0d650h),a		;aebc   ; 0xD650 velocidad hacia arriba
	ld (0d64eh),hl		;aebf   ; 0xD64E velocidad hacia arriba
	ld a,h			;aec2   ; ¿HL = 0?
	or l			;aec3
	jr z,bola_sube_AEC8		;aec4
	ld a,001h		;aec6   ; en el aire
bola_sube_AEC8:
	ld (0d679h),a		;aec8   ; 0xD679 si esta en el aire
	ld a,001h		;aecb   ; en marcha
	ld (0d61fh),a		;aecd   ; 0xD61F la bola: 0 preparada, 1 en marcha, 2 parada
bola_reparte:		; La fuerza de adelante, en X y en Y segun el rumbo
	ld a,(0d654h)		;aed0   ; 0xD654 hacia donde
	push af			;aed3
	call seno		;aed4   ; DE, con signo
	ld hl,(0d652h)		;aed7   ; 0xD652 fuerza del golpe
	call por_con_signo		;aeda   ; 16 bits por 8, con signo
	xor a			;aedd
	bit 7,h		;aede
	jr z,bola_reparte_AEE3		;aee0
	dec a			;aee2
bola_reparte_AEE3:
	add hl,hl			;aee3
	adc a,a			;aee4
	ld (0d648h),hl		;aee5   ; 0xD648 velocidad a lo ancho
	ld (0d64ah),a		;aee8
	pop af			;aeeb
	call coseno		;aeec   ; el seno, un cuarto de vuelta antes
	ld hl,(0d652h)		;aeef   ; 0xD652 fuerza del golpe
	call por_con_signo		;aef2   ; 16 bits por 8, con signo
	xor a			;aef5
	bit 7,h		;aef6
	jr z,bola_reparte_AEFB		;aef8
	dec a			;aefa
bola_reparte_AEFB:
	add hl,hl			;aefb
	rl a		;aefc
	ld (0d64bh),hl		;aefe   ; 0xD64B velocidad a lo alto
	ld (0d64dh),a		;af01   ; 0xD64D velocidad a lo alto, el signo
	ret			;af04
bola_avanza:		; Suma las tres velocidades al sitio
	ld hl,0d648h		;af05   ; 0xD648 velocidad a lo ancho
	ld de,0d620h		;af08   ; 0xD620 la bola: X, tres bytes
	call suma_3		;af0b
	ld a,(0d64dh)		;af0e   ; 0xD64D velocidad a lo alto, el signo
	bit 7,a		;af11
	ld b,000h		;af13
	jr z,bola_avanza_AF18		;af15
	dec b			;af17
bola_avanza_AF18:
	push bc			;af18
	ld hl,0d64bh		;af19   ; 0xD64B velocidad a lo alto
	ld de,0d623h		;af1c   ; 0xD623 la bola: Y, cuatro bytes
	call suma_3		;af1f
	ld a,(de)			;af22
	pop bc			;af23
	adc a,b			;af24
	ld (de),a			;af25
	ld hl,0d64eh		;af26   ; 0xD64E velocidad hacia arriba
	ld de,0d627h		;af29   ; 0xD627 la bola: altura, cuatro bytes
	call suma_4		;af2c   ; lo mismo, cuatro
	ld a,(0d679h)		;af2f   ; 0xD679 si esta en el aire
	and a			;af32   ; ¿en el suelo?
	jp z,bola_rueda		;af33   ; en el suelo rueda
	ld hl,0b849h		;af36   ; en el aire, el peso
	ld de,0d64eh		;af39   ; 0xD64E velocidad hacia arriba
	call resta_4		;af3c   ; cae un poco mas deprisa cada cuadro
	ld a,(0d62ah)		;af3f   ; 0xD62A la bola: altura, el signo
	and a			;af42
	jp p,vuela		;af43   ; aun no ha tocado el suelo
	xor a			;af46   ; callada
	ld (0d68ch),a		;af47   ; 0xD68C si la bola suena al volar
	ld hl,0d627h		;af4a   ; 0xD627 la bola: altura, cuatro bytes
	ld b,004h		;af4d
bola_avanza_AF4F:
	ld (hl),a			;af4f
	inc hl			;af50
	djnz bola_avanza_AF4F		;af51
	call terreno		;af53   ; pregunta al banco 7
	cp 003h		;af56   ; ¿arena?
	jr nz,bola_avanza_AF5E		;af58
	ld a,006h		;af5a   ; en la arena se clava, con su ruido
	jr bola_avanza_AF66		;af5c
bola_avanza_AF5E:
	cp 004h		;af5e
	ld b,00bh		;af60   ; el ruido del bote
	jr nz,bola_bota		;af62   ; fuera del agua y de la arena, bota
	ld a,00ah		;af64   ; el chapuzon
bola_avanza_AF66:
	call quieta		;af66   ; y ahi se queda
	ld b,a			;af69
bola_bota:		; Toca el suelo
	ld a,(0d68dh)		;af6a   ; 0xD68D si el golpe es de prueba, sin pintarlo
	and a			;af6d   ; ¿un golpe de verdad?
	ld a,b			;af6e
	call z,suena		;af6f   ; a
	ld de,0d64eh		;af72   ; 0xD64E velocidad hacia arriba
	call niega_4		;af75   ; al botar, la velocidad cambia de signo
	ld a,002h		;af78   ; y se queda en la cuarta parte
bola_bota_entre_4:		; Lo parte en cuatro
	ld hl,0d651h		;af7a   ; 0xD651 velocidad hacia arriba, el signo
	sra (hl)		;af7d
	dec hl			;af7f
	ld b,003h		;af80   ; cuatro bytes
bola_bota_entre_4_AF82:
	rr (hl)		;af82
	dec hl			;af84
	djnz bola_bota_entre_4_AF82		;af85
	dec a			;af87
	jr nz,bola_bota_entre_4		;af88   ; lo parte en cuatro
	ld hl,0d651h		;af8a   ; 0xD651 velocidad hacia arriba, el signo
	ld a,(hl)			;af8d
	dec hl			;af8e
	or (hl)			;af8f
	ld a,001h		;af90
	jr nz,bola_bota_ya		;af92   ; sigue en el aire o ya rueda
	dec hl			;af94
	ld a,(hl)			;af95
	cp 010h		;af96   ; muy poca cosa ya?
	ld a,001h		;af98
	jr nc,bola_bota_ya		;af9a   ; sigue en el aire o ya rueda
	push hl			;af9c
	call rumbo_de_la_bola		;af9d   ; el de sus dos velocidades
	add a,080h		;afa0   ; el efecto tira hacia atras
	ld (0d655h),a		;afa2   ; 0xD655 el efecto a los lados
	pop hl			;afa5
	xor a			;afa6
	ld (hl),a			;afa7   ; ya no bota
	dec hl			;afa8
	ld (hl),a			;afa9
	ld hl,0d656h		;afaa   ; al rodar, el efecto se nota cuatro veces mas
	sla (hl)		;afad
	sla (hl)		;afaf
bola_bota_ya:		; Sigue en el aire o ya rueda
	ld (0d679h),a		;afb1   ; 0xD679 si esta en el aire
	jp donde_esta		;afb4   ; mira si se ha salido y que hay debajo
bola_rueda:		; En el suelo
	ld a,(0d676h)		;afb7   ; 0xD676 lo que hay debajo de la bola
	cp 007h		;afba   ; ¿el green?
	jr nz,bola_rueda_fuera		;afbc   ; en el green tira la cuesta
	call velocidad		;afbe   ; la raiz de la suma de los cuadrados
	ld c,a			;afc1
	ld a,(0d3b0h)		;afc2   ; 0xD3B0 la cuesta del green: hacia donde y cuanta
	push af			;afc5
	and 00fh		;afc6
	ld b,a			;afc8
	ld a,c			;afc9
	cp 003h		;afca   ; va despacio?
	ld a,b			;afcc
	jr c,bola_rueda_con_la_cuesta		;afcd   ; la fuerza de la cuesta
	add a,a			;afcf   ; x2
	add a,a			;afd0   ; x4
	add a,a			;afd1   ; x8
bola_rueda_con_la_cuesta:		; La fuerza de la cuesta
	ld b,a			;afd2
	pop af			;afd3
	and 0f0h		;afd4   ; hacia donde cae el green
	push af			;afd6
	call seno		;afd7   ; DE, con signo
	ld a,b			;afda
	push bc			;afdb
	call por_el_seno		;afdc   ; a por lo que haya salido de la tabla del seno
	ld hl,00000h		;afdf
	bit 7,a		;afe2
	jr z,bola_rueda_con_la_cuesta_AFE7		;afe4
	dec hl			;afe6
bola_rueda_con_la_cuesta_AFE7:
	ld (0d665h),a		;afe7   ; 0xD665 cuenta de paso
	ld (0d666h),hl		;afea   ; 0xD666 cuenta de paso
	ld hl,0d665h		;afed   ; 0xD665 cuenta de paso
	ld de,0d648h		;aff0   ; 0xD648 velocidad a lo ancho
	call suma_3		;aff3
	pop bc			;aff6
	pop af			;aff7
	call coseno		;aff8   ; el seno, un cuarto de vuelta antes
	ld a,b			;affb
	call por_el_seno		;affc   ; a por lo que haya salido de la tabla del seno
	ld hl,00000h		;afff
	bit 7,a		;b002
	jr z,bola_rueda_con_la_cuesta_B007		;b004
	dec hl			;b006
bola_rueda_con_la_cuesta_B007:
	ld (0d665h),a		;b007   ; 0xD665 cuenta de paso
	ld (0d666h),hl		;b00a   ; 0xD666 cuenta de paso
	ld hl,0d665h		;b00d   ; 0xD665 cuenta de paso
	ld de,0d64bh		;b010   ; 0xD64B velocidad a lo alto
	call suma_3		;b013
	ld a,(0d67fh)		;b016   ; 0xD67F el dia que hace: 0, 1 o 2
	and 002h		;b019   ; solo cuenta si llueve
	ld hl,0b06ah		;b01b
	call lee_de_tabla		;b01e   ; a =
	inc hl			;b021
	ld c,(hl)			;b022
	push bc			;b023
	call frena		;b024   ; le quita a cada velocidad una parte
	call tira_del_efecto		;b027   ; al rodar, el efecto hacia atras y el de lado empujan
	ld b,001h		;b02a
	call gasta_el_efecto		;b02c   ; b pasos menos de efecto hacia atras
	pop bc			;b02f
	call se_para		;b030   ; si va mas despacio que C, se acabo
	call mira_el_agujero		;b033   ; a menos de tres puntos, puede entrar
	jp donde_esta		;b036   ; mira si se ha salido y que hay debajo
bola_rueda_fuera:		; En el hoyo entero
	ld b,a			;b039
	ld a,(0d675h)		;b03a   ; 0xD675 si le ha dado a un arbol
	cp 002h		;b03d   ; ¿ya frenada por el arbol?
	ld a,b			;b03f   ; contra un arbol
	jp z,donde_esta		;b040   ; mira si se ha salido y que hay debajo
	add a,a			;b043   ; x2
	push af			;b044
	ld hl,0b062h		;b045
	call lee_de_tabla		;b048   ; a =
	inc hl			;b04b
	ld h,(hl)			;b04c
	ld l,a			;b04d
	ex de,hl			;b04e
	pop af			;b04f
	add a,a			;b050   ; x2
	ld b,a			;b051
	ld a,(0d67fh)		;b052   ; 0xD67F el dia que hace: 0, 1 o 2
	and 002h		;b055   ; solo cuenta si llueve
	add a,b			;b057
	ld hl,0b06eh		;b058
	call lee_de_tabla		;b05b   ; a =
	inc hl			;b05e
	ld c,(hl)			;b05f
	ex de,hl			;b060
	jp (hl)			;b061   ; a la suya

; ----------------------------------------------------------------------
; DATOS t_ruedan: Que rutina la frena: calle y rough, bunker o green
;   0xb062..0xb06a  (8 bytes)
DATA_t_ruedan:
	defb 07eh,0b0h,07eh,0b0h,091h,0b0h,0a4h,0b0h	; b062  ~.~.....

; ----------------------------------------------------------------------
; DATOS t_roces: Lo que frena el suelo y con cuanta velocidad se da por
;   parada, segun el dia
;   0xb06a..0xb07e  (20 bytes)
DATA_t_roces:
	defb 004h,003h,004h,003h,004h,002h,005h,003h,004h,002h,005h,003h,008h,004h,00ah,006h	; b06a  ................
	defb 010h,008h,014h,00ch	; b07a

; ======================================================================
; CODIGO 0xb07e..0xb177  (249 bytes)
; ======================================================================


rueda_en_la_hierba:		; Poco roce
	push bc			;b07e
	call frena		;b07f   ; le quita a cada velocidad una parte
	call tira_del_efecto		;b082   ; al rodar, el efecto hacia atras y el de lado empujan
	ld b,001h		;b085   ; un paso
	call gasta_el_efecto		;b087   ; b pasos menos de efecto hacia atras
	pop bc			;b08a
	call se_para		;b08b   ; si va mas despacio que C, se acabo
	jp donde_esta		;b08e   ; mira si se ha salido y que hay debajo
rueda_en_la_arena:		; Mas roce
	push bc			;b091
	call frena		;b092   ; le quita a cada velocidad una parte
	call tira_del_efecto		;b095   ; al rodar, el efecto hacia atras y el de lado empujan
	ld b,005h		;b098   ; cinco pasos
	call gasta_el_efecto		;b09a   ; b pasos menos de efecto hacia atras
	pop bc			;b09d
	call se_para		;b09e   ; si va mas despacio que C, se acabo
	jp donde_esta		;b0a1   ; mira si se ha salido y que hay debajo
rueda_en_el_agua:		; El que falta: se queda sin efecto
	push bc			;b0a4
	call frena		;b0a5   ; le quita a cada velocidad una parte
	xor a			;b0a8
	ld (0d656h),a		;b0a9   ; 0xD656 el efecto hacia atras
	pop bc			;b0ac
	call se_para		;b0ad   ; si va mas despacio que C, se acabo
	jp donde_esta		;b0b0   ; mira si se ha salido y que hay debajo
gasta_el_efecto:		; B pasos menos de efecto hacia atras
	ld a,(0d673h)		;b0b3   ; 0xD673 si es el putter
	and a			;b0b6   ; ¿no es el putter?
	ret nz			;b0b7
	ld hl,0d656h		;b0b8   ; 0xD656 el efecto hacia atras
gasta_el_efecto_B0BB:
	ld a,(hl)			;b0bb
	and a			;b0bc
	ret z			;b0bd
	jp p,L_B0C3		;b0be
	inc (hl)			;b0c1
	cp 035h		;b0c2
	djnz gasta_el_efecto_B0BB		;b0c4
	ret			;b0c6
se_para:		; Si va mas despacio que C, se acabo
	ld a,(0d673h)		;b0c7   ; 0xD673 si es el putter
	and a			;b0ca   ; ¿no es el putter?
	jr nz,se_para_B0D2		;b0cb
	ld a,(0d656h)		;b0cd   ; 0xD656 el efecto hacia atras
	and a			;b0d0
	ret nz			;b0d1
se_para_B0D2:
	ld hl,(0d649h)		;b0d2   ; 0xD649 velocidad a lo ancho
	bit 7,h		;b0d5
	jr z,se_para_B0DF		;b0d7
	ex de,hl			;b0d9
	ld hl,00000h		;b0da
	sbc hl,de		;b0dd
se_para_B0DF:
	ld a,h			;b0df
	and a			;b0e0
	ret nz			;b0e1
	ld a,l			;b0e2
	cp c			;b0e3   ; mas deprisa que eso: sigue
	ret nc			;b0e4
	ld hl,(0d64ch)		;b0e5   ; 0xD64C velocidad a lo alto
	bit 7,h		;b0e8
	jr z,se_para_B0F2		;b0ea
	ex de,hl			;b0ec
	ld hl,00000h		;b0ed
	sbc hl,de		;b0f0
se_para_B0F2:
	ld a,h			;b0f2
	and a			;b0f3
	ret nz			;b0f4
	ld a,l			;b0f5
	cp c			;b0f6   ; y a lo alto tambien
	ret nc			;b0f7
	ld b,003h		;b0f8   ; tres bytes
	ld hl,0d648h		;b0fa   ; 0xD648 velocidad a lo ancho
	ld de,0d64bh		;b0fd   ; 0xD64B velocidad a lo alto
	xor a			;b100
se_para_ya:		; Las dos velocidades a cero
	ld (hl),a			;b101
	ld (de),a			;b102
	inc hl			;b103
	inc de			;b104
	djnz se_para_ya		;b105   ; las dos velocidades a cero
	ld a,002h		;b107   ; parada
	ld (0d61fh),a		;b109   ; 0xD61F la bola: 0 preparada, 1 en marcha, 2 parada
	ret			;b10c
mira_el_agujero:		; A menos de tres puntos, puede entrar
	ld a,(0d67ch)		;b10d   ; 0xD67C si ha dado en el borde del hoyo
	and a			;b110
	ret nz			;b111
	call distancia_en_el_green		;b112   ; lo que falta hasta el agujero
	cp 003h		;b115   ; a menos de tres puntos?
	jp nc,mira_el_agujero_cerca		;b117   ; pasa rozando
	call velocidad_en_el_green		;b11a   ; en puntos de la vista de cerca
	ld b,a			;b11d
	ld a,(0c0dch)		;b11e   ; segun el nivel, hasta cuanta velocidad entra
	res 0,a		;b121   ; el nivel
	ld hl,0b177h		;b123
	call lee_de_tabla		;b126   ; a =
	ld a,b			;b129
	cp (hl)			;b12a   ; despacio: entra
	jr c,$+82		;b12b   ; entra
	inc hl			;b12d
	cp (hl)			;b12e   ; demasiado deprisa: pasa por encima
	ret nc			;b12f
	ld b,a			;b130   ; da en el borde y sale torcida
	ld hl,0d67ch		;b131   ; 0xD67C si ha dado en el borde del hoyo
	ld a,(hl)			;b134
	and a			;b135
	ret nz			;b136
	inc (hl)			;b137
	ld h,b			;b138
	ld l,000h		;b139
	ld (0d652h),hl		;b13b   ; 0xD652 fuerza del golpe
	call sitio_en_el_green		;b13e   ; c y L
	ld e,l			;b141
	ld a,(0d685h)		;b142   ; 0xD685 el agujero en el green: X
	add a,002h		;b145   ; el centro del agujero
	sub c			;b147
	ld l,a			;b148
	ld a,(0d686h)		;b149   ; 0xD686 el agujero en el green: Y
	inc a			;b14c
	sub e			;b14d
	ld e,a			;b14e
	call rumbo		;b14f   ; de L y E
	push af			;b152
	call rumbo_de_la_bola		;b153   ; el de sus dos velocidades
	ld b,a			;b156
	pop af			;b157
	cp b			;b158
	jr nc,mira_el_agujero_B15E		;b159
	ld c,a			;b15b
	ld a,b			;b15c
	ld b,c			;b15d
mira_el_agujero_B15E:
	sub b			;b15e
	jp p,mira_el_agujero_B164		;b15f
	neg		;b162   ; en positivo
mira_el_agujero_B164:
	srl a		;b164
	add a,b			;b166   ; sale por la mitad de los dos rumbos
	ld (0d654h),a		;b167   ; 0xD654 hacia donde
	call bola_reparte		;b16a   ; la fuerza de adelante, en X y en Y segun el rumbo
	ld a,(0d68dh)		;b16d   ; 0xD68D si el golpe es de prueba, sin pintarlo
	and a			;b170   ; ¿un golpe de verdad?
	ret nz			;b171
	ld a,015h		;b172   ; el ruido del borde
	jp suena		;b174   ; a

; ----------------------------------------------------------------------
; DATOS t_borde_agujero: Por nivel: con que velocidad entra y con cual da en
;   el borde. En EXPERT y PRO cuesta mas
;   0xb177..0xb17d  (6 bytes)
DATA_t_borde_agujero:
	defb 006h,00eh,005h,00eh,005h,00eh	; b177

; ======================================================================
; CODIGO 0xb17d..0xb849  (1740 bytes)
; ======================================================================


bola_dentro:		; Ha entrado
	ld a,(0d68dh)		;b17d   ; 0xD68D si el golpe es de prueba, sin pintarlo
	and a			;b180   ; ¿un golpe de verdad?
	jr nz,bola_dentro_B188		;b181
	ld a,005h		;b183   ; pista 5
	call suena		;b185   ; el ruido de entrar
bola_dentro_B188:
	ld a,002h		;b188   ; parada
	ld (0d61fh),a		;b18a   ; 0xD61F la bola: 0 preparada, 1 en marcha, 2 parada
	ld a,(0d676h)		;b18d   ; 0xD676 lo que hay debajo de la bola
	ld (0d677h),a		;b190   ; 0xD677 lo que habia debajo
	ld a,008h		;b193   ; dentro
	ld (0d676h),a		;b195   ; 0xD676 lo que hay debajo de la bola
	ld hl,0d661h		;b198   ; 0xD661 si el 1 ha acabado el hoyo
	ld a,(0c0ddh)		;b19b   ; 0xC0DD a quien le toca: 0 o 1
	and a			;b19e   ; ¿juega el 1?
	jr z,bola_dentro_B1A2		;b19f
	inc hl			;b1a1
bola_dentro_B1A2:
	ld (hl),001h		;b1a2   ; este ha acabado
	jp quita_bola		;b1a4   ; devuelve lo que habia debajo
mira_el_agujero_cerca:		; Pasa rozando: el uyyy
	cp 010h		;b1a7   ; a menos de 16 puntos?
	ret nc			;b1a9
	ld b,a			;b1aa
	ld a,(0d68dh)		;b1ab   ; 0xD68D si el golpe es de prueba, sin pintarlo
	and a			;b1ae   ; ¿un golpe de verdad?
	ret nz			;b1af
	ld a,(0c0ddh)		;b1b0   ; 0xC0DD a quien le toca: 0 o 1
	ld hl,0d5f9h		;b1b3   ; 0xD5F9 donde esta la bola del 1
	and a			;b1b6   ; ¿juega el 1?
	jr z,mira_el_agujero_cerca_B1BA		;b1b7   ; solo en el green
	inc hl			;b1b9
mira_el_agujero_cerca_B1BA:
	ld a,(hl)			;b1ba
	cp 007h		;b1bb   ; estaba en el green?
	ret z			;b1bd
	ld hl,0d66bh		;b1be   ; 0xD66B lo mas cerca que ha pasado del hoyo
	ld a,(hl)			;b1c1
	cp 0ffh		;b1c2   ; ya ha sonado
	ret z			;b1c4
	cp b			;b1c5   ; se esta alejando?
	ld (hl),b			;b1c6
	ret nc			;b1c7
	ld (hl),0ffh		;b1c8
	ld a,015h		;b1ca   ; el del borde
	jp suena		;b1cc   ; a
velocidad_en_el_green:		; En puntos de la vista de cerca
	ld hl,(0d64ch)		;b1cf   ; 0xD64C velocidad a lo alto
	add hl,hl			;b1d2   ; x2
	add hl,hl			;b1d3   ; x4
	add hl,hl			;b1d4   ; x8
	add hl,hl			;b1d5   ; x16
	add hl,hl			;b1d6   ; x32
	add hl,hl			;b1d7
	ld e,h			;b1d8
	ld hl,(0d649h)		;b1d9   ; 0xD649 velocidad a lo ancho
	add hl,hl			;b1dc   ; x2
	add hl,hl			;b1dd   ; x4
	add hl,hl			;b1de   ; x8
	add hl,hl			;b1df   ; x16
	add hl,hl			;b1e0   ; x32
	add hl,hl			;b1e1
	ld l,h			;b1e2
	jp distancia		;b1e3   ; la raiz de la suma de los cuadrados, hasta 127
distancia_en_el_green:		; Lo que falta hasta el agujero
	call sitio_en_el_green		;b1e6   ; c y L
	ld a,(0d685h)		;b1e9   ; 0xD685 el agujero en el green: X
	add a,002h		;b1ec
	sub c			;b1ee
	ld e,a			;b1ef
	ld a,(0d686h)		;b1f0   ; 0xD686 el agujero en el green: Y
	inc a			;b1f3
	sub l			;b1f4
	ld l,a			;b1f5
	ex de,hl			;b1f6
	call distancia		;b1f7   ; la raiz de la suma de los cuadrados, hasta 127
	bit 7,a		;b1fa   ; hasta 127
	ret z			;b1fc
	neg		;b1fd   ; en positivo
	ret			;b1ff
frena:		; Le quita a cada velocidad una parte
	ld hl,(0d649h)		;b200   ; 0xD649 velocidad a lo ancho
	ld de,(0d648h)		;b203   ; 0xD648 velocidad a lo ancho
	push af			;b207
	call parte_de		;b208   ; HL por A entre 65536, con signo
	ld (0d665h),a		;b20b   ; 0xD665 cuenta de paso
	ld (0d666h),hl		;b20e   ; 0xD666 cuenta de paso
	ld hl,0d665h		;b211   ; 0xD665 cuenta de paso
	ld de,0d648h		;b214   ; 0xD648 velocidad a lo ancho
	call resta_3		;b217
	pop af			;b21a
	ld hl,(0d64ch)		;b21b   ; 0xD64C velocidad a lo alto
	ld de,(0d64bh)		;b21e   ; 0xD64B velocidad a lo alto
	call parte_de		;b222   ; HL por A entre 65536, con signo
	ld (0d665h),a		;b225   ; 0xD665 cuenta de paso
	ld (0d666h),hl		;b228   ; 0xD666 cuenta de paso
	ld hl,0d665h		;b22b   ; 0xD665 cuenta de paso
	ld de,0d64bh		;b22e   ; 0xD64B velocidad a lo alto
	jp resta_3		;b231
parte_de:		; HL por A entre 65536, con signo
	ld b,a			;b234
	xor h			;b235
	push af			;b236
	bit 7,h		;b237
	call nz,cambia_el_signo		;b239   ; de tres bytes
	ld a,b			;b23c
	call por_16_y_8		;b23d   ; 16 bits por 8
	ld e,a			;b240
	pop af			;b241
	ld a,e			;b242
	ret p			;b243
	call cambia_el_signo		;b244   ; de tres bytes
	ld a,e			;b247
	ret			;b248
cambia_el_signo:		; De tres bytes
	ld a,e			;b249
	cpl			;b24a
	ex de,hl			;b24b
	ld hl,0ffffh		;b24c
	and a			;b24f
	sbc hl,de		;b250
	add a,001h		;b252
	ld e,a			;b254
	ret nc			;b255
	inc hl			;b256
	ret			;b257
por_16_y_8:		; 16 bits por 8
	ld ix,00000h		;b258
	ld iy,00000h		;b25c
	ld d,008h		;b260   ; ocho bits
por_16_y_8_B262:
	add iy,iy		;b262
	add ix,ix		;b264
	jr nc,por_16_y_8_B26A		;b266
	inc iy		;b268
por_16_y_8_B26A:
	add a,a			;b26a   ; x2
	jr nc,por_16_y_8_B27A		;b26b
	ld b,l			;b26d
	ld c,e			;b26e
	add ix,bc		;b26f
	jr nc,por_16_y_8_B275		;b271
	inc iy		;b273
por_16_y_8_B275:
	ld b,000h		;b275
	ld c,h			;b277
	add iy,bc		;b278
por_16_y_8_B27A:
	dec d			;b27a
	jr nz,por_16_y_8_B262		;b27b
	push iy		;b27d
	pop hl			;b27f
	push ix		;b280
	pop de			;b282
	ld a,d			;b283
	ret			;b284
sin_uso_por:		; No la llama nadie
	push de			;b285
	push af			;b286
	call por		;b287   ; HL = A x E
	ld l,h			;b28a
	ld h,000h		;b28b
	pop af			;b28d
	pop de			;b28e
	push hl			;b28f
	ld e,d			;b290
	call por		;b291   ; HL = A x E
	pop de			;b294
	xor a			;b295
	add hl,de			;b296
	ld (0d665h),hl		;b297   ; 0xD665 cuenta de paso
	rla			;b29a
	ld (0d667h),a		;b29b   ; 0xD667 cuenta de paso
	ld hl,0d665h		;b29e   ; 0xD665 cuenta de paso
	ret			;b2a1
tira_del_efecto:		; Al rodar, el efecto hacia atras y el de lado empujan
	ld a,(0d673h)		;b2a2   ; 0xD673 si es el putter
	and a			;b2a5   ; ¿no es el putter?
	ret nz			;b2a6
	ld a,(0d655h)		;b2a7   ; 0xD655 el efecto a los lados
	call coseno		;b2aa   ; el seno, un cuarto de vuelta antes
	ld a,(0d656h)		;b2ad   ; 0xD656 el efecto hacia atras
	add a,a			;b2b0   ; x2
	add a,a			;b2b1   ; x4
	push af			;b2b2
	call por_el_seno		;b2b3   ; a por lo que haya salido de la tabla del seno
	ld hl,00000h		;b2b6
	and a			;b2b9
	jp p,tira_del_efecto_B2BE		;b2ba
	dec hl			;b2bd
tira_del_efecto_B2BE:
	ld (0d665h),a		;b2be   ; 0xD665 cuenta de paso
	ld (0d666h),hl		;b2c1   ; 0xD666 cuenta de paso
	ld hl,0d665h		;b2c4   ; 0xD665 cuenta de paso
	ld de,0d64bh		;b2c7   ; 0xD64B velocidad a lo alto
	call suma_3		;b2ca
	ld a,(0d655h)		;b2cd   ; 0xD655 el efecto a los lados
	call seno		;b2d0   ; DE, con signo
	pop af			;b2d3
	call por_el_seno		;b2d4   ; a por lo que haya salido de la tabla del seno
	ld hl,00000h		;b2d7
	and a			;b2da
	jp p,tira_del_efecto_B2DF		;b2db
	dec hl			;b2de
tira_del_efecto_B2DF:
	ld (0d665h),a		;b2df   ; 0xD665 cuenta de paso
	ld (0d666h),hl		;b2e2   ; 0xD666 cuenta de paso
	ld hl,0d665h		;b2e5   ; 0xD665 cuenta de paso
	ld de,0d648h		;b2e8   ; 0xD648 velocidad a lo ancho
	jp suma_3		;b2eb
vuela:		; En el aire: se frena, la lleva el viento y la curva el efecto
	xor a			;b2ee
	ld hl,(0d649h)		;b2ef   ; 0xD649 velocidad a lo ancho
	bit 7,h		;b2f2
	jr z,vuela_B2F7		;b2f4
	dec a			;b2f6
vuela_B2F7:
	ld (0d665h),hl		;b2f7   ; 0xD665 cuenta de paso
	ld (0d667h),a		;b2fa   ; 0xD667 cuenta de paso
	ld hl,0d665h		;b2fd   ; 0xD665 cuenta de paso
	ld de,0d648h		;b300   ; 0xD648 velocidad a lo ancho
	call resta_3		;b303
	xor a			;b306
	ld hl,(0d64ch)		;b307   ; 0xD64C velocidad a lo alto
	bit 7,h		;b30a
	jr z,vuela_B30F		;b30c
	dec a			;b30e
vuela_B30F:
	ld (0d665h),hl		;b30f   ; 0xD665 cuenta de paso
	ld (0d667h),a		;b312   ; 0xD667 cuenta de paso
	ld hl,0d665h		;b315   ; 0xD665 cuenta de paso
	ld de,0d64bh		;b318   ; 0xD64B velocidad a lo alto
	call resta_3		;b31b
	ld a,(0d629h)		;b31e   ; 0xD629 la bola: altura, en puntos
	sra a		;b321
	cp 011h		;b323   ; a 17 puntos de alto, como mucho
	ld e,a			;b325
	jr c,vuela_B32A		;b326   ; el viento empuja mas cuanto mas alta va
	ld e,011h		;b328
vuela_B32A:
	ld a,(0d3b1h)		;b32a   ; 0xD3B1 el viento: rumbo y fuerza
	push af			;b32d
	and 00fh		;b32e   ; la fuerza del viento
	call por		;b330   ; HL = A x E
	srl l		;b333
	ld b,l			;b335
	pop af			;b336
	and 0f0h		;b337   ; y hacia donde sopla
	push af			;b339
	call seno		;b33a   ; DE, con signo
	ld a,b			;b33d
	push bc			;b33e
	call por_el_seno		;b33f   ; a por lo que haya salido de la tabla del seno
	ld hl,00000h		;b342
	bit 7,a		;b345
	jr z,vuela_B34A		;b347
	dec hl			;b349
vuela_B34A:
	call entre_2_si_no_es_menos_1		;b34a   ; sin quedarse atascado en -1
	ld (0d665h),a		;b34d   ; 0xD665 cuenta de paso
	ld (0d666h),hl		;b350   ; 0xD666 cuenta de paso
	ld hl,0d665h		;b353   ; 0xD665 cuenta de paso
	ld de,0d648h		;b356   ; 0xD648 velocidad a lo ancho
	call suma_3		;b359
	pop bc			;b35c
	pop af			;b35d
	call coseno		;b35e   ; el seno, un cuarto de vuelta antes
	ld a,b			;b361
	call por_el_seno		;b362   ; a por lo que haya salido de la tabla del seno
	ld hl,00000h		;b365
	bit 7,a		;b368
	jr z,vuela_B36D		;b36a
	dec hl			;b36c
vuela_B36D:
	call entre_2_si_no_es_menos_1		;b36d   ; sin quedarse atascado en -1
	ld (0d665h),a		;b370   ; 0xD665 cuenta de paso
	ld (0d666h),hl		;b373   ; 0xD666 cuenta de paso
	ld hl,0d665h		;b376   ; 0xD665 cuenta de paso
	ld de,0d64bh		;b379   ; 0xD64B velocidad a lo alto
	call suma_3		;b37c
	jr vuela_efecto		;b37f   ; el efecto hacia atras la sostiene
entre_2_si_no_es_menos_1:		; Sin quedarse atascado en -1
	cp 0ffh		;b381   ; -1 entre 2 es -1: mejor 0
	jr nz,entre_2_si_no_es_menos_1_B38E		;b383
	cp h			;b385
	jr nz,entre_2_si_no_es_menos_1_B38E		;b386
	cp l			;b388
	jr nz,entre_2_si_no_es_menos_1_B38E		;b389
	xor a			;b38b
	ld l,a			;b38c
	ld h,a			;b38d
entre_2_si_no_es_menos_1_B38E:
	sra h		;b38e   ; entre 2, con signo
	rr l		;b390
	rr a		;b392
	ret			;b394
vuela_efecto:		; El efecto hacia atras la sostiene
	call velocidad		;b395   ; la raiz de la suma de los cuadrados
	ld e,a			;b398
	ld a,(0d656h)		;b399   ; 0xD656 el efecto hacia atras
	call por_signo		;b39c   ; lo mismo, con signo
	ld bc,00000h		;b39f
	and a			;b3a2
	jp p,vuela_efecto_B3A7		;b3a3
	dec bc			;b3a6
vuela_efecto_B3A7:
	sra h		;b3a7   ; entre 2, con signo
	rr l		;b3a9
	sra h		;b3ab   ; entre 2, con signo
	rr l		;b3ad
	ld (0d665h),hl		;b3af   ; 0xD665 cuenta de paso
	ld (0d667h),bc		;b3b2   ; 0xD667 cuenta de paso
	ld hl,0d665h		;b3b6   ; 0xD665 cuenta de paso
	ld de,0d64eh		;b3b9   ; 0xD64E velocidad hacia arriba
	call suma_4		;b3bc   ; lo mismo, cuatro
	ld a,(0d651h)		;b3bf   ; 0xD651 velocidad hacia arriba, el signo
	and a			;b3c2
	jp p,donde_esta		;b3c3   ; mira si se ha salido y que hay debajo
	ld a,(0d655h)		;b3c6   ; 0xD655 el efecto a los lados
	ld d,000h		;b3c9
	bit 7,a		;b3cb
	jr z,vuela_efecto_B3D2		;b3cd
	neg		;b3cf   ; en positivo
	dec d			;b3d1
vuela_efecto_B3D2:
	ld e,a			;b3d2
	push de			;b3d3
	ld hl,(0d64ch)		;b3d4   ; 0xD64C velocidad a lo alto
	bit 7,h		;b3d7
	push af			;b3d9
	jr z,vuela_efecto_B3E5		;b3da
	push de			;b3dc
	ex de,hl			;b3dd
	ld hl,00000h		;b3de
	and a			;b3e1
	sbc hl,de		;b3e2
	pop de			;b3e4
vuela_efecto_B3E5:
	call por_con_signo		;b3e5   ; 16 bits por 8, con signo
	call entre_2_y_a_0		;b3e8   ; hasta quedarse en nada
	call entre_2_y_a_0		;b3eb   ; hasta quedarse en nada
	ld b,a			;b3ee
	pop af			;b3ef
	ld a,b			;b3f0
	jr z,vuela_efecto_B3FD		;b3f1
	ld b,a			;b3f3
	ld a,000h		;b3f4
	sub b			;b3f6
	ex de,hl			;b3f7
	ld hl,00000h		;b3f8
	sbc hl,de		;b3fb
vuela_efecto_B3FD:
	ld (0d665h),a		;b3fd   ; 0xD665 cuenta de paso
	ld (0d666h),hl		;b400   ; 0xD666 cuenta de paso
	ld hl,0d665h		;b403   ; 0xD665 cuenta de paso
	ld de,0d648h		;b406   ; 0xD648 velocidad a lo ancho
	call resta_3		;b409
	pop de			;b40c
	ld hl,(0d649h)		;b40d   ; 0xD649 velocidad a lo ancho
	bit 7,h		;b410
	push af			;b412
	jr z,vuela_efecto_B41E		;b413
	push de			;b415
	ex de,hl			;b416
	ld hl,00000h		;b417
	and a			;b41a
	sbc hl,de		;b41b
	pop de			;b41d
vuela_efecto_B41E:
	call por_con_signo		;b41e   ; 16 bits por 8, con signo
	call entre_2_y_a_0		;b421   ; hasta quedarse en nada
	call entre_2_y_a_0		;b424   ; hasta quedarse en nada
	ld b,a			;b427
	pop af			;b428
	ld a,b			;b429
	jr z,vuela_efecto_B436		;b42a
	ld b,a			;b42c
	ld a,000h		;b42d
	sub b			;b42f
	ex de,hl			;b430
	ld hl,00000h		;b431
	sbc hl,de		;b434
vuela_efecto_B436:
	ld (0d665h),a		;b436   ; 0xD665 cuenta de paso
	ld (0d666h),hl		;b439   ; 0xD666 cuenta de paso
	ld hl,0d665h		;b43c   ; 0xD665 cuenta de paso
	ld de,0d64bh		;b43f   ; 0xD64B velocidad a lo alto
	call suma_3		;b442
donde_esta:		; Mira si se ha salido y que hay debajo
	ld a,(0d622h)		;b445   ; 0xD622 la bola: X, en puntos
	cp 0a8h		;b448   ; el ancho del campo
	jr nc,se_ha_ido		;b44a   ; por la derecha
	ld de,(0d663h)		;b44c   ; 0xD663 hasta que Y llega el campo
	ld hl,(0d625h)		;b450   ; 0xD625 la bola: Y, en puntos
	bit 7,h		;b453
	jr nz,se_ha_ido		;b455   ; fuera
	dec de			;b457
	dec de			;b458
	dec de			;b459
	dec de			;b45a
	and a			;b45b
	sbc hl,de		;b45c   ; se ha pasado por abajo?
	jr c,mira_el_suelo		;b45e   ; un arbol, el agua, la arena o el green
se_ha_ido:		; Fuera
	xor a			;b460   ; en el suelo
	ld (0d679h),a		;b461   ; 0xD679 si esta en el aire
	ld a,005h		;b464   ; fuera de limites
	ld (0d676h),a		;b466   ; 0xD676 lo que hay debajo de la bola
	jp y_se_para		;b469   ; se acabo el golpe
mira_el_suelo:		; Un arbol, el agua, la arena o el green
	call que_hay_debajo		;b46c   ; y guarda lo de antes
	ld a,(0d676h)		;b46f   ; 0xD676 lo que hay debajo de la bola
	cp 005h		;b472   ; ¿fuera de limites?
	jp z,y_se_para		;b474   ; se acabo el golpe
	cp 004h		;b477   ; ¿agua?
	jp z,al_agua		;b479   ; y se queda
	call guarda_sitio_bueno		;b47c   ; por si cae al agua
	ld a,(0d676h)		;b47f   ; 0xD676 lo que hay debajo de la bola
	ld b,006h		;b482   ; un arbol
	cp b			;b484   ; un arbol
	jr nz,mira_el_agua_y_la_arena		;b485   ; lo que habia y lo que hay
	ld a,(0d677h)		;b487   ; 0xD677 lo que habia debajo
	cp b			;b48a
	jr z,mira_el_agua_y_la_arena		;b48b   ; lo que habia y lo que hay
	ld hl,0db9bh		;b48d   ; 0xDB9B que habia donde ha caido
	set 7,(hl)		;b490   ; lo apunta para el ordenador
	xor a			;b492
	ld (0d655h),a		;b493   ; 0xD655 el efecto a los lados
	ld (0d656h),a		;b496   ; 0xD656 el efecto hacia atras
	ld (0d68ch),a		;b499   ; rebota hacia un lado cualquiera, menos recto o al reves
	call velocidad		;b49c   ; la raiz de la suma de los cuadrados
	ld h,a			;b49f
	ld l,000h		;b4a0
	ld (0d652h),hl		;b4a2   ; 0xD652 fuerza del golpe
mira_el_suelo_B4A5:
	call azar		;b4a5   ; once vueltas
	cp 030h		;b4a8   ; hasta 0x30, vale
	jr c,rebota_ya		;b4aa   ; en esa direccion
	cp 050h		;b4ac   ; de 0x30 a 0x4F, otra vez
	jr c,mira_el_suelo_B4A5		;b4ae
	cp 0d0h		;b4b0
	jr nc,rebota_ya		;b4b2   ; en esa direccion
	cp 0b0h		;b4b4
	jr nc,mira_el_suelo_B4A5		;b4b6
rebota_ya:		; En esa direccion
	ld (0d654h),a		;b4b8   ; 0xD654 hacia donde
	call bola_reparte		;b4bb   ; la fuerza de adelante, en X y en Y segun el rumbo
	ld a,(0d68dh)		;b4be   ; 0xD68D si el golpe es de prueba, sin pintarlo
	and a			;b4c1   ; el golpe en las ramas
	ret nz			;b4c2
	ld a,009h		;b4c3   ; el ruido de las hojas
	jp suena		;b4c5   ; a
mira_el_agua_y_la_arena:		; Lo que habia y lo que hay
	ld a,(0d676h)		;b4c8   ; 0xD676 lo que hay debajo de la bola
	ld hl,0d677h		;b4cb   ; 0xD677 lo que habia debajo
	cp 003h		;b4ce   ; en la arena se queda clavada
	jr nz,sale_de_la_arena		;b4d0   ; venia de la arena
	cp (hl)			;b4d2
	ret z			;b4d3
	ld a,(0d679h)		;b4d4   ; 0xD679 si esta en el aire
	and a			;b4d7   ; ¿en el suelo?
	ret nz			;b4d8
	call quieta		;b4d9   ; las tres velocidades a cero
	ld a,(0d68dh)		;b4dc   ; 0xD68D si el golpe es de prueba, sin pintarlo
	and a			;b4df   ; ¿un golpe de verdad?
	ret nz			;b4e0
	ld a,006h		;b4e1   ; el de la arena
	jp suena		;b4e3   ; a
quieta:		; Las tres velocidades a cero
	ld b,00ah		;b4e6   ; diez bytes: las tres
	ld hl,0d648h		;b4e8   ; 0xD648 velocidad a lo ancho
quieta_B4EB:
	ld (hl),000h		;b4eb
	inc hl			;b4ed
	djnz quieta_B4EB		;b4ee
	ret			;b4f0
sale_de_la_arena:		; Venia de la arena
	ld a,(hl)			;b4f1
	cp 003h		;b4f2   ; venia de la arena?
	jr nz,mira_el_green		;b4f4   ; al entrar o salir, cambia de vista
	ld a,(0d629h)		;b4f6   ; 0xD629 la bola: altura, en puntos
	cp 004h		;b4f9   ; a menos de 4 de altura?
	jr nc,mira_el_green		;b4fb   ; al entrar o salir, cambia de vista
	ld a,(0d673h)		;b4fd   ; 0xD673 si es el putter
	and a			;b500   ; ¿no es el putter?
	jr nz,no_sale_de_la_arena		;b501   ; rueda hacia abajo
	ld a,(0c0e0h)		;b503   ; con un wedge y poca fuerza no sale
	sub 00dh		;b506   ; del 8I en adelante
	jr c,no_sale_de_la_arena		;b508   ; rueda hacia abajo
	ld hl,0b84dh		;b50a
	call lee_de_tabla		;b50d   ; a =
	ld a,(0c0e1h)		;b510   ; 0xC0E1 la potencia, de 0 a 47
	cp (hl)			;b513   ; con bastante fuerza?
	jr nc,mira_el_green		;b514   ; al entrar o salir, cambia de vista
no_sale_de_la_arena:		; Rueda hacia abajo
	xor a			;b516   ; callada
	ld (0d68ch),a		;b517   ; 0xD68C si la bola suena al volar
	ld h,a			;b51a
	ld l,a			;b51b
	ld (0d627h),hl		;b51c   ; 0xD627 la bola: altura, cuatro bytes
	ld (0d629h),hl		;b51f   ; 0xD629 la bola: altura, en puntos
	ld (0d64eh),hl		;b522   ; 0xD64E velocidad hacia arriba
	ld (0d650h),hl		;b525   ; 0xD650 velocidad hacia arriba
	call rumbo_de_la_bola		;b528   ; el de sus dos velocidades
	add a,080h		;b52b   ; cuesta abajo, hacia donde venia
	ld (0d654h),a		;b52d   ; 0xD654 hacia donde
	call velocidad		;b530   ; la raiz de la suma de los cuadrados
	ld h,a			;b533
	ld l,000h		;b534
	ld (0d652h),hl		;b536   ; 0xD652 fuerza del golpe
	call bola_reparte		;b539   ; la fuerza de adelante, en X y en Y segun el rumbo
	ld hl,0db9bh		;b53c   ; 0xDB9B que habia donde ha caido
	set 6,(hl)		;b53f   ; lo apunta para el ordenador
	ret			;b541
mira_el_green:		; Al entrar o salir, cambia de vista
	ld a,(0d679h)		;b542   ; 0xD679 si esta en el aire
	and a			;b545   ; ¿en el suelo?
	ret nz			;b546
	ld a,(0d68dh)		;b547   ; 0xD68D si el golpe es de prueba, sin pintarlo
	and a			;b54a   ; ¿un golpe de verdad?
	ret nz			;b54b
	ld a,(0d676h)		;b54c   ; 0xD676 lo que hay debajo de la bola
	cp 007h		;b54f   ; ¿el green?
	jr nz,mira_el_green_B55B		;b551
	ld a,(0c0e4h)		;b553   ; 0xC0E4 si se ve el green de cerca
	and a			;b556   ; ¿se ve el hoyo entero?
	jp z,acerca_el_green		;b557   ; cambia a la vista de cerca
	ret			;b55a
mira_el_green_B55B:
	cp 002h		;b55b   ; ha salido al rough?
	ret nz			;b55d
	ld a,(0c0e4h)		;b55e   ; 0xC0E4 si se ve el green de cerca
	and a			;b561   ; ¿se ve el hoyo entero?
	jp nz,aleja_el_green		;b562   ; vuelve a la vista del hoyo entero
	ret			;b565
al_agua:		; Y se queda
	ld b,a			;b566
	ld a,(0d679h)		;b567   ; 0xD679 si esta en el aire
	and a			;b56a   ; ¿en el suelo?
	ret nz			;b56b
	ld a,(0d677h)		;b56c   ; 0xD677 lo que habia debajo
	cp b			;b56f   ; ya estaba en el agua
	jr z,y_se_para		;b570   ; se acabo el golpe
	ld a,(0d68dh)		;b572   ; 0xD68D si el golpe es de prueba, sin pintarlo
	and a			;b575   ; ¿un golpe de verdad?
	ld a,00ah		;b576   ; pista 10
	call z,suena		;b578   ; el chapuzon
y_se_para:		; Se acabo el golpe
	ld a,(0d679h)		;b57b   ; 0xD679 si esta en el aire
	and a			;b57e   ; ¿en el suelo?
	ret nz			;b57f
	ld a,002h		;b580   ; parada
	ld (0d61fh),a		;b582   ; 0xD61F la bola: 0 preparada, 1 en marcha, 2 parada
	xor a			;b585   ; callada
	ld (0d68ch),a		;b586   ; 0xD68C si la bola suena al volar
	ret			;b589
sin_uso_suma_4:		; No la llama nadie: mira si la altura es 0
	ld hl,0d627h		;b58a   ; 0xD627 la bola: altura, cuatro bytes
	xor a			;b58d
	ld b,004h		;b58e
sin_uso_suma_4_B590:
	or (hl)			;b590
	inc hl			;b591
	djnz sin_uso_suma_4_B590		;b592
	ret			;b594
entre_2_y_a_0:		; Hasta quedarse en nada
	sra h		;b595   ; entre 2, con signo
	rr l		;b597
	rr a		;b599
	cp 0ffh		;b59b
	jr nz,entre_2_y_a_0_B5A8		;b59d
	cp h			;b59f
	jr nz,entre_2_y_a_0_B5A8		;b5a0
	cp l			;b5a2
	jr nz,entre_2_y_a_0_B5A8		;b5a3
	inc a			;b5a5
	inc hl			;b5a6
	ret			;b5a7
entre_2_y_a_0_B5A8:
	sra h		;b5a8   ; entre 2, con signo
	rr l		;b5aa
	rr a		;b5ac
	ret			;b5ae
guarda_sitio_del_golpe:		; Por si se va fuera
	ld hl,0d620h		;b5af   ; 0xD620 la bola: X, tres bytes
	ld de,0d641h		;b5b2   ; 0xD641 donde estaba antes del golpe
	ld bc,00007h		;b5b5   ; siete bytes
	ldir		;b5b8   ; copiado
	ret			;b5ba
guarda_sitio_bueno:		; Por si cae al agua
	ld hl,0d620h		;b5bb   ; 0xD620 la bola: X, tres bytes
	ld de,0d657h		;b5be   ; 0xD657 el ultimo sitio bueno
	ld bc,00006h		;b5c1
	ldir		;b5c4   ; copiado
	ld a,(0d626h)		;b5c6   ; 0xD626 la bola: Y, el byte alto
	ld (0d674h),a		;b5c9   ; 0xD674 el ultimo sitio bueno: Y, el byte alto
	ret			;b5cc
vuelve_al_sitio_bueno:		; El ultimo en seco
	ld hl,0d657h		;b5cd   ; 0xD657 el ultimo sitio bueno
	ld de,0d620h		;b5d0   ; 0xD620 la bola: X, tres bytes
	ld bc,00006h		;b5d3
	ldir		;b5d6   ; copiado
	ld a,(0d674h)		;b5d8   ; 0xD674 el ultimo sitio bueno: Y, el byte alto
	ld (0d626h),a		;b5db   ; 0xD626 la bola: Y, el byte alto
	jr vuelve_en_el_suelo		;b5de   ; sin altura
vuelve_al_sitio_del_golpe:		; Desde donde se golpeo
	ld hl,0d641h		;b5e0   ; 0xD641 donde estaba antes del golpe
	ld de,0d620h		;b5e3   ; 0xD620 la bola: X, tres bytes
	ld bc,00007h		;b5e6
	ldir		;b5e9   ; copiado
vuelve_en_el_suelo:		; Sin altura
	ld hl,00000h		;b5eb
	ld (0d627h),hl		;b5ee   ; 0xD627 la bola: altura, cuatro bytes
	ld (0d629h),hl		;b5f1   ; 0xD629 la bola: altura, en puntos
	ld a,(0c0ddh)		;b5f4   ; 0xC0DD a quien le toca: 0 o 1
	and a			;b5f7   ; ¿juega el 1?
	jp nz,guarda_la_bola_del_2		;b5f8   ; once bytes
	jp guarda_la_bola_del_1		;b5fb   ; once bytes
pinta_la_bola:		; Donde toque, mas grande cuanto mas alta
	ld a,(0d675h)		;b5fe   ; 0xD675 si le ha dado a un arbol
	and a			;b601   ; ¿sin arboles?
	jp nz,espera_cuadro		;b602   ; hasta la siguiente interrupcion
	ld hl,0d661h		;b605   ; 0xD661 si el 1 ha acabado el hoyo
	ld a,(0c0ddh)		;b608   ; 0xC0DD a quien le toca: 0 o 1
	and a			;b60b   ; ¿juega el 1?
	jr nz,pinta_la_bola_B616		;b60c
	ld a,(hl)			;b60e
	and a			;b60f
	ret nz			;b610
	call trae_la_bola_del_1		;b611   ; once bytes
	jr pinta_la_bola_B61D		;b614
pinta_la_bola_B616:
	inc hl			;b616
	ld a,(hl)			;b617
	and a			;b618
	ret nz			;b619
	call trae_la_bola_del_2		;b61a   ; once bytes
pinta_la_bola_B61D:
	ld a,(0c0e4h)		;b61d   ; 0xC0E4 si se ve el green de cerca
	and a			;b620   ; ¿se ve el hoyo entero?
	jr z,pinta_la_bola_B632		;b621
	call sitio_en_el_green		;b623   ; c y L
	ld a,050h		;b626   ; el campo empieza en la columna 80
	add a,c			;b628
	ld h,l			;b629
	ld l,a			;b62a
	dec l			;b62b
	push hl			;b62c
	pop de			;b62d
	ld b,000h		;b62e
	jr pinta_la_bola_B667		;b630
pinta_la_bola_B632:
	ld hl,(0d625h)		;b632   ; 0xD625 la bola: Y, en puntos
	ld bc,(0d622h)		;b635   ; 0xD622 la bola: X, en puntos
	ld de,(0d66ch)		;b639   ; 0xD66C lo que ha corrido el campo hacia abajo
	xor a			;b63d
	ld d,a			;b63e
	sbc hl,de		;b63f   ; menos lo que ha corrido
	ld d,l			;b641
	ld a,c			;b642
	add a,050h		;b643
	ld e,a			;b645
	ld bc,(0d629h)		;b646   ; 0xD629 la bola: altura, en puntos
	sra b		;b64a
	rr c		;b64c
	and a			;b64e
	sbc hl,bc		;b64f   ; y menos la altura
	ld h,l			;b651
	ld l,a			;b652
	ld a,c			;b653
	ld b,000h		;b654
	cp 00ah		;b656   ; diez puntos de altura
	jr c,pinta_la_bola_B667		;b658
	inc b			;b65a
	cp 014h		;b65b   ; veinte
	jr c,pinta_la_bola_B667		;b65d
	inc b			;b65f
	dec h			;b660
	dec l			;b661
	cp 01eh		;b662
	jr c,pinta_la_bola_B667		;b664   ; y treinta
	inc b			;b666
pinta_la_bola_B667:
	ld a,b			;b667
	jp pon_bola		;b668   ; en L y H. A
velocidad:		; La raiz de la suma de los cuadrados
	ld hl,(0d64ch)		;b66b   ; 0xD64C velocidad a lo alto
	add hl,hl			;b66e   ; x2
	add hl,hl			;b66f   ; x4
	add hl,hl			;b670   ; x8
	add hl,hl			;b671   ; x16
	add hl,hl			;b672   ; x32
	ld e,h			;b673
	ld hl,(0d649h)		;b674   ; 0xD649 velocidad a lo ancho
	add hl,hl			;b677   ; x2
	add hl,hl			;b678   ; x4
	add hl,hl			;b679   ; x8
	add hl,hl			;b67a   ; x16
	add hl,hl			;b67b   ; x32
	ld l,h			;b67c
	jp distancia		;b67d   ; la raiz de la suma de los cuadrados, hasta 127
rumbo_de_la_bola:		; El de sus dos velocidades
	ld a,(0d64bh)		;b680   ; 0xD64B velocidad a lo alto
	ld hl,(0d64ch)		;b683   ; 0xD64C velocidad a lo alto
	call cuantos_ceros_delante		;b686   ; cuanto se puede subir sin perder nada
	push bc			;b689
	ld a,(0d648h)		;b68a   ; 0xD648 velocidad a lo ancho
	ld hl,(0d649h)		;b68d   ; 0xD649 velocidad a lo ancho
	call cuantos_ceros_delante		;b690   ; cuanto se puede subir sin perder nada
	ld a,c			;b693
	pop bc			;b694
	cp c			;b695
	jr c,rumbo_de_la_bola_B699		;b696
	ld a,c			;b698
rumbo_de_la_bola_B699:
	ld b,a			;b699
	push bc			;b69a
	ld a,(0d64bh)		;b69b   ; 0xD64B velocidad a lo alto
	ld hl,(0d64ch)		;b69e   ; 0xD64C velocidad a lo alto
	call b_veces_x2		;b6a1   ; a y HL, B veces por 2
	ld e,h			;b6a4
	pop bc			;b6a5
	ld a,(0d648h)		;b6a6   ; 0xD648 velocidad a lo ancho
	ld hl,(0d649h)		;b6a9   ; 0xD649 velocidad a lo ancho
	call b_veces_x2		;b6ac   ; a y HL, B veces por 2
	ld l,h			;b6af
	jp rumbo		;b6b0   ; de L y E
b_veces_x2:		; A y HL, B veces por 2
	inc b			;b6b3
b_veces_x2_B6B4:
	dec b			;b6b4
	ret z			;b6b5
	add a,a			;b6b6   ; x2
	adc hl,hl		;b6b7
	jr b_veces_x2_B6B4		;b6b9
cuantos_ceros_delante:		; Cuanto se puede subir sin perder nada
	ld c,000h		;b6bb
	ld b,018h		;b6bd   ; 24 bits
	bit 7,h		;b6bf
	jr z,cuantos_ceros_delante_B6CB		;b6c1
cuantos_ceros_delante_B6C3:
	add a,a			;b6c3   ; x2
	adc hl,hl		;b6c4
	ret p			;b6c6
	inc c			;b6c7
	djnz cuantos_ceros_delante_B6C3		;b6c8
	ret			;b6ca
cuantos_ceros_delante_B6CB:
	add a,a			;b6cb   ; x2
	adc hl,hl		;b6cc
	ret m			;b6ce
	inc c			;b6cf
	djnz cuantos_ceros_delante_B6CB		;b6d0
	ret			;b6d2
sitio_en_el_green:		; C y L: la bola en la vista de cerca, que es ocho veces mas grande
	ld hl,(0d621h)		;b6d3   ; 0xD621 la bola: X
	ld de,(0d686h)		;b6d6   ; 0xD686 el agujero en el green: Y
	xor a			;b6da
	ld e,a			;b6db
	sbc hl,de		;b6dc
	add hl,hl			;b6de   ; x2
	add hl,hl			;b6df   ; x4
	add hl,hl			;b6e0   ; x8
	ld c,h			;b6e1
	ld hl,(0d624h)		;b6e2   ; 0xD624 la bola: Y
	ld de,(0d687h)		;b6e5   ; 0xD687 el green en el hoyo: X
	ld e,a			;b6e9
	and a			;b6ea
	sbc hl,de		;b6eb
	add hl,hl			;b6ed   ; x2
	add hl,hl			;b6ee   ; x4
	add hl,hl			;b6ef   ; x8
	ld l,h			;b6f0
	ld h,a			;b6f1
	ret			;b6f2
guarda_la_bola_del_1:		; Once bytes
	ld de,0d62bh		;b6f3   ; 0xD62B la bola del 1, guardada
	jr guarda_la_bola_del_2_B6FB		;b6f6
guarda_la_bola_del_2:		; Once bytes
	ld de,0d636h		;b6f8   ; 0xD636 la bola del 2, guardada
guarda_la_bola_del_2_B6FB:
	ld hl,0d620h		;b6fb   ; 0xD620 la bola: X, tres bytes
	ld bc,0000bh		;b6fe   ; once bytes
	ldir		;b701   ; copiado
	ret			;b703
trae_la_bola_del_1:		; Once bytes
	ld hl,0d62bh		;b704   ; 0xD62B la bola del 1, guardada
	jr trae_la_bola_del_2_B70C		;b707
trae_la_bola_del_2:		; Once bytes
	ld hl,0d636h		;b709   ; 0xD636 la bola del 2, guardada
trae_la_bola_del_2_B70C:
	ld de,0d620h		;b70c   ; 0xD620 la bola: X, tres bytes
	ld bc,0000bh		;b70f   ; once bytes
	ldir		;b712   ; copiado
	ret			;b714
lee_de_tabla:		; A = (HL + A)
	push bc			;b715
	ld c,a			;b716
	ld b,000h		;b717
	add hl,bc			;b719
	ld a,(hl)			;b71a
	pop bc			;b71b
	ret			;b71c
que_hay_debajo:		; Y guarda lo de antes
	ld hl,0d661h		;b71d   ; 0xD661 si el 1 ha acabado el hoyo
	ld a,(0c0ddh)		;b720   ; 0xC0DD a quien le toca: 0 o 1
	and a			;b723   ; ¿juega el 1?
	jr z,que_hay_debajo_B727		;b724
	inc hl			;b726
que_hay_debajo_B727:
	ld a,(hl)			;b727
	and a			;b728
	ld a,008h		;b729   ; dentro
	ret nz			;b72b
	ld a,(0d676h)		;b72c   ; 0xD676 lo que hay debajo de la bola
	ld (0d677h),a		;b72f   ; 0xD677 lo que habia debajo
	call terreno		;b732   ; pregunta al banco 7
	ld (0d676h),a		;b735   ; 0xD676 lo que hay debajo de la bola
	ret			;b738
terreno:		; Pregunta al banco 7
	ld a,(0d3b5h)		;b739   ; 0xD3B5 el banco que hay en 0x4000
	push af			;b73c
	ld a,007h		;b73d   ; banco 7
	call pon_banco		;b73f   ; a
	ld a,(0c0e4h)		;b742   ; 0xC0E4 si se ve el green de cerca
	and a			;b745   ; ¿se ve el hoyo entero?
	jr nz,terreno_B758		;b746
	call terreno_donde		;b748   ; el sitio y la altura
	call 06d00h		;b74b   ; b07 e_terreno_hoyo
	call choca_con_un_arbol		;b74e   ; al pasar por la copa, casi se para
	cp 001h		;b751   ; el tee se juega como la calle
	jr nz,terreno_B769		;b753
	xor a			;b755
	jr terreno_B769		;b756
terreno_B758:
	call sitio_en_el_green		;b758   ; en el green, con sus propias casillas
	ld h,c			;b75b
	call 06d03h		;b75c   ; b07 e_terreno_green
	cp 002h		;b75f   ; fuera del green, por si hay un arbol
	jr nz,terreno_B769		;b761
	call terreno_donde		;b763   ; el sitio y la altura
	call 06d00h		;b766   ; b07 e_terreno_hoyo
terreno_B769:
	ld b,a			;b769
	pop af			;b76a
	push bc			;b76b
	call pon_banco		;b76c   ; a
	pop bc			;b76f
	ld a,b			;b770
	ret			;b771
terreno_donde:		; El sitio y la altura
	ld a,(0d629h)		;b772   ; 0xD629 la bola: altura, en puntos
	sra a		;b775
	ld c,a			;b777
	ld hl,(0d625h)		;b778   ; 0xD625 la bola: Y, en puntos
	ld a,(0d622h)		;b77b   ; 0xD622 la bola: X, en puntos
	ld b,a			;b77e
	ret			;b77f
choca_con_un_arbol:		; Al pasar por la copa, casi se para
	push af			;b780
	ld hl,0d675h		;b781   ; 0xD675 si le ha dado a un arbol
	ld a,(hl)			;b784
	jr nc,sale_del_arbol		;b785   ; y al salir recupera lo que llevaba
	and a			;b787
	jr z,choca_con_un_arbol_B78E		;b788
	cp 002h		;b78a   ; ya se la habia frenado
	jr z,sale_del_arbol_B7CE		;b78c
choca_con_un_arbol_B78E:
	ld (hl),001h		;b78e   ; la primera vez
	ld a,(0d679h)		;b790   ; 0xD679 si esta en el aire
	and a			;b793   ; ¿en el suelo?
	jr nz,choca_con_un_arbol_B7B2		;b794
	ld (hl),002h		;b796
	ld hl,0d648h		;b798   ; 0xD648 velocidad a lo ancho
	ld de,0d66dh		;b79b   ; 0xD66D la tecla de antes
	ld bc,00006h		;b79e   ; las dos velocidades
	ldir		;b7a1   ; copiado
	call rumbo_de_la_bola		;b7a3   ; el de sus dos velocidades
	ld (0d654h),a		;b7a6   ; 0xD654 hacia donde
	ld hl,01000h		;b7a9   ; casi parada
	ld (0d652h),hl		;b7ac   ; 0xD652 fuerza del golpe
	call bola_reparte		;b7af   ; la fuerza de adelante, en X y en Y segun el rumbo
choca_con_un_arbol_B7B2:
	ld a,(0d68dh)		;b7b2   ; 0xD68D si el golpe es de prueba, sin pintarlo
	and a			;b7b5   ; ¿un golpe de verdad?
	call z,quita_bola		;b7b6   ; devuelve lo que habia debajo
	jr sale_del_arbol_B7CE		;b7b9
sale_del_arbol:		; Y al salir recupera lo que llevaba
	and a			;b7bb
	jr z,sale_del_arbol_B7CE		;b7bc
	ld (hl),000h		;b7be
	dec a			;b7c0
	jr z,sale_del_arbol_B7CE		;b7c1
	ld hl,0d66dh		;b7c3   ; 0xD66D la tecla de antes
	ld de,0d648h		;b7c6   ; 0xD648 velocidad a lo ancho
	ld bc,00006h		;b7c9
	ldir		;b7cc   ; copiado
sale_del_arbol_B7CE:
	pop af			;b7ce
	ret			;b7cf
por_con_signo:		; 16 bits por 8, con signo
	ld a,d			;b7d0
	push af			;b7d1
	push hl			;b7d2
	ld a,l			;b7d3
	push de			;b7d4
	call por		;b7d5   ; HL = A x E
	pop de			;b7d8
	pop af			;b7d9
	push hl			;b7da
	call por		;b7db   ; HL = A x E
	pop de			;b7de
	ld b,e			;b7df
	ld e,d			;b7e0
	ld d,000h		;b7e1
	add hl,de			;b7e3
	pop af			;b7e4
	and a			;b7e5
	ld a,b			;b7e6
	ret p			;b7e7
	ex de,hl			;b7e8
	ld hl,0ffffh		;b7e9
	and a			;b7ec
	sbc hl,de		;b7ed
	cpl			;b7ef
	add a,001h		;b7f0
	ret nc			;b7f2
	inc hl			;b7f3
	ret			;b7f4
sin_uso_suma_2:
	ld b,002h		;b7f5
	jr suma_b		;b7f7   ; b bytes, con acarreo
suma_3:		; (DE) = (DE) + (HL), tres bytes
	ld b,003h		;b7f9
	jr suma_b		;b7fb   ; b bytes, con acarreo
suma_4:		; Lo mismo, cuatro
	ld b,004h		;b7fd
suma_b:		; B bytes, con acarreo
	and a			;b7ff
suma_b_B800:
	ld a,(de)			;b800
	adc a,(hl)			;b801
	ld (de),a			;b802
	inc hl			;b803
	inc de			;b804
	djnz suma_b_B800		;b805
	ret			;b807
sin_uso_resta_2:
	ld b,002h		;b808
	jr resta_b		;b80a   ; b bytes, con acarreo
resta_3:		; (DE) = (DE) - (HL), tres bytes
	ld b,003h		;b80c
	jr resta_b		;b80e   ; b bytes, con acarreo
resta_4:		; Lo mismo, cuatro
	ld b,004h		;b810
resta_b:		; B bytes, con acarreo
	and a			;b812
resta_b_B813:
	ld a,(de)			;b813
	sbc a,(hl)			;b814
	ld (de),a			;b815
	inc hl			;b816
	inc de			;b817
	djnz resta_b_B813		;b818
	ret			;b81a
sin_uso_niega_3:
	ld b,003h		;b81b
	jr niega_b		;b81d   ; 0 menos lo que haya
niega_4:		; Cambia el signo de cuatro bytes
	ld b,004h		;b81f
niega_b:		; 0 menos lo que haya
	push bc			;b821
	push de			;b822
	call cuenta_a_cero		;b823   ; cuatro bytes
	ex de,hl			;b826
	ld de,0d665h		;b827   ; 0xD665 cuenta de paso
	push de			;b82a
	call resta_b		;b82b   ; b bytes, con acarreo
	pop hl			;b82e
	pop de			;b82f
	pop bc			;b830
	ld c,b			;b831
	ld b,000h		;b832
	ldir		;b834   ; copiado
	ret			;b836
sin_uso_a_en_la_cuenta:
	call cuenta_a_cero		;b837   ; cuatro bytes
	ld hl,0d665h		;b83a   ; 0xD665 cuenta de paso
	ld (hl),a			;b83d
	ret			;b83e
cuenta_a_cero:		; Cuatro bytes
	ld hl,00000h		;b83f
	ld (0d665h),hl		;b842   ; 0xD665 cuenta de paso
	ld (0d667h),hl		;b845   ; 0xD667 cuenta de paso
	ret			;b848

; ----------------------------------------------------------------------
; DATOS n_peso: Lo que cae la bola en cada cuadro
;   0xb849..0xb84d  (4 bytes)
DATA_n_peso:
	defb 000h,002h,000h,000h	; b849

; ----------------------------------------------------------------------
; DATOS t_sale_de_la_arena: La potencia que hace falta para salir de la arena
;   con el 8I, el 9I, el PW y el SW
;   0xb84d..0xb851  (4 bytes)
DATA_t_sale_de_la_arena:
	defb 01eh,021h,024h,027h	; b84d

; ----------------------------------------------------------------------
; DATOS t_angulos: Lo tumbado que esta cada palo
;   0xb851..0xb863  (18 bytes)
DATA_t_angulos:
	defb 00bh,00ch,00dh,00eh,00fh,010h,011h,012h,013h,014h,015h,016h,017h,018h,019h,01ah	; b851  ................
	defb 01bh,000h	; b861

; ----------------------------------------------------------------------
; DATOS t_fuerzas: Lo fuerte que pega cada palo
;   0xb863..0xb875  (18 bytes)
DATA_t_fuerzas:
	defb 0f4h,0edh,0e2h,0dch,0d5h,0d0h,0e1h,0dah,0cfh,0c9h,0bfh,0b6h,0a1h,09ah,08fh,088h	; b863  ................
	defb 073h,04ah	; b873

; ======================================================================
; CODIGO 0xb875..0xb973  (254 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== CUENTAS =====
; ----------------------------------------------------------------------
en_positivo:		; L y E
	ld a,l			;b875
	and a			;b876
	jp p,en_positivo_e		;b877   ; solo E
	neg		;b87a   ; en positivo
	ld l,a			;b87c
en_positivo_e:		; Solo E
	ld a,e			;b87d
	and a			;b87e
	ret p			;b87f
	neg		;b880   ; en positivo
	ld e,a			;b882
	ret			;b883
cuadrados:		; HL y DE = los cuadrados de L y de E
	ld h,0d7h		;b884   ; en 0xD700
	ld d,h			;b886
	ld a,(hl)			;b887
	inc h			;b888
	ld h,(hl)			;b889
	ld l,a			;b88a
	ld a,(de)			;b88b
	ld c,a			;b88c
	inc d			;b88d
	ld a,(de)			;b88e
	ld d,a			;b88f
	ld e,c			;b890
	ret			;b891
raiz:		; A = la raiz de DE, buscada por mitades en la tabla de cuadrados
	xor a			;b892
	ld b,080h		;b893   ; la mitad de 256
	ex de,hl			;b895
raiz_mitad:		; La mitad de lo que falta
	sub b			;b896
	cp 080h		;b897   ; el 80 de este cp es un `add a,b`: 0xB8B1 salta ahi para subir
	ld l,a			;b899
	ld h,0d7h		;b89a
	ld a,e			;b89c
	sub (hl)			;b89d   ; el cuadrado, contra lo que se busca
	ld c,a			;b89e
	inc h			;b89f
	ld a,d			;b8a0
	sbc a,(hl)			;b8a1
	jr nc,raiz_sube		;b8a2   ; se ha quedado corta
	or c			;b8a4
	ld a,l			;b8a5
	ret z			;b8a6
	srl b		;b8a7
	jr nz,raiz_mitad		;b8a9   ; la mitad de lo que falta
	dec a			;b8ab
	ret			;b8ac
raiz_sube:		; Se ha quedado corta
	or c			;b8ad
	ld a,l			;b8ae
	ret z			;b8af
	srl b		;b8b0
	jr nz,$-26		;b8b2
	ret			;b8b4
rumbo:		; De L y E: 256 pasos por vuelta
	ld a,e			;b8b5
	rla			;b8b6
	ld a,l			;b8b7
	rla			;b8b8
	rla			;b8b9
	and 003h		;b8ba   ; el cuadrante, en dos bits
	ex af,af'			;b8bc   ; aparta A
	call en_positivo		;b8bd   ; l y E
	ld a,e			;b8c0
	cp l			;b8c1
	jr z,rumbo_iguales		;b8c2   ; 45 grados
	jr c,rumbo_divide		;b8c4   ; la tangente
	ex de,hl			;b8c6
rumbo_divide:		; La tangente: el menor entre el mayor
	push af			;b8c7
	ld bc,00800h		;b8c8
	ld a,e			;b8cb
rumbo_divide_bit:		; Ocho bits
	sla c		;b8cc
	add a,a			;b8ce   ; x2
	jr c,rumbo_divide_bit_B8D4		;b8cf
	cp l			;b8d1   ; cabe?
	jr c,rumbo_divide_bit_B8D6		;b8d2
rumbo_divide_bit_B8D4:
	sub l			;b8d4
	inc c			;b8d5
rumbo_divide_bit_B8D6:
	djnz rumbo_divide_bit		;b8d6   ; ocho bits
	pop af			;b8d8
	ld b,0dah		;b8d9   ; en 0xDA00
	ld a,(bc)			;b8db
	jr nc,rumbo_cuadrante		;b8dc   ; segun los dos signos
	sub 040h		;b8de   ; por el otro lado
	neg		;b8e0   ; en positivo
rumbo_cuadrante:		; Segun los dos signos
	ld c,a			;b8e2
	ex af,af'			;b8e3   ; aparta A
	jr z,rumbo_resta		;b8e4   ; angulo hacia atras
	dec a			;b8e6
	jr z,rumbo_suma		;b8e7   ; angulo hacia delante
	dec a			;b8e9
	ld a,080h		;b8ea
	jr z,rumbo_suma		;b8ec   ; angulo hacia delante
rumbo_resta:		; Angulo hacia atras
	sub c			;b8ee
	add a,080h		;b8ef
	ret			;b8f1
rumbo_suma:		; Angulo hacia delante
	add a,c			;b8f2
	add a,080h		;b8f3
	ret			;b8f5
rumbo_iguales:		; 45 grados
	and a			;b8f6
	jr z,rumbo_recto		;b8f7   ; 90 grados
	ld a,020h		;b8f9   ; 45 grados
	jr rumbo_cuadrante		;b8fb   ; segun los dos signos
rumbo_recto:		; 90 grados
	ld a,040h		;b8fd   ; 90 grados
	ret			;b8ff
distancia:		; La raiz de la suma de los cuadrados, hasta 127
	call en_positivo		;b900   ; l y E
	call cuadrados		;b903   ; HL y DE = los cuadrados de L y de E
	add hl,de			;b906
	call raiz		;b907   ; a = la raiz de DE, buscada por mitades en la tabla de cuadrados
	and a			;b90a
	ret p			;b90b
	ld a,07fh		;b90c   ; no pasa de ahi
	ret			;b90e
por:		; HL = A x E
	ld l,a			;b90f
	xor a			;b910
	ex af,af'			;b911   ; aparta A
	jr por_ordena		;b912   ; el menor, abajo
por_signo:		; Lo mismo, con signo
	ld l,a			;b914
	xor e			;b915
	ex af,af'			;b916   ; aparta A
	call en_positivo		;b917   ; l y E
por_ordena:		; El menor, abajo
	ld a,e			;b91a
	cp l			;b91b
	jr c,por_ordena_B920		;b91c
	ex de,hl			;b91e
	ld a,e			;b91f
por_ordena_B920:
	ld e,l			;b920
	ld h,000h		;b921
	ld d,h			;b923
	ld b,008h		;b924   ; ocho bits
por_salta_ceros:		; Los de delante no suman
	add a,a			;b926   ; x2
	jr c,por_bit		;b927   ; el siguiente
	djnz por_salta_ceros		;b929   ; los de delante no suman
	ld l,h			;b92b
	jr por_pone_el_signo		;b92c   ; si tocaba
por_suma:		; Dobla y suma
	add hl,hl			;b92e
	rla			;b92f
	jr nc,por_bit		;b930   ; el siguiente
	add hl,de			;b932
por_bit:		; El siguiente
	djnz por_suma		;b933   ; dobla y suma
por_pone_el_signo:		; Si tocaba
	ex af,af'			;b935   ; aparta A
	jp p,por_pone_el_signo_B940		;b936
	xor a			;b939
	sub l			;b93a
	ld l,a			;b93b
	sbc a,a			;b93c
	sub h			;b93d
	ld h,a			;b93e
	ret			;b93f
por_pone_el_signo_B940:
	ld a,h			;b940
	ret			;b941
por_el_seno:		; A por lo que haya salido de la tabla del seno
	ld l,a			;b942
	ld a,d			;b943
	and a			;b944
	ex af,af'			;b945   ; aparta A
	jr por_ordena		;b946   ; el menor, abajo
sin_uso_por_16:		; No la llama nadie: HL x DE
	ld c,l			;b948
	ld a,h			;b949
	ld hl,00000h		;b94a
	ld b,010h		;b94d
sin_uso_por_16_B94F:
	add hl,hl			;b94f
	sla c		;b950
	rla			;b952
	jr nc,sin_uso_por_16_B956		;b953
	add hl,de			;b955
sin_uso_por_16_B956:
	djnz sin_uso_por_16_B94F		;b956
	ret			;b958
sin_uso_entre_16:		; No la llama nadie: HL entre DE
	ld c,h			;b959
	ld a,l			;b95a
	ld hl,00000h		;b95b
	ld b,010h		;b95e
sin_uso_entre_16_B960:
	add a,a			;b960   ; x2
	rl c		;b961
	adc hl,hl		;b963
	push hl			;b965
	and a			;b966
	sbc hl,de		;b967
	jr c,sin_uso_entre_16_B96D		;b969
	inc a			;b96b
	ex (sp),hl			;b96c
sin_uso_entre_16_B96D:
	pop hl			;b96d
	djnz sin_uso_entre_16_B960		;b96e
	ld l,a			;b970
	ld h,c			;b971
sin_uso_fin:		; Aqui acaba la de antes
	ret			;b972

; ----------------------------------------------------------------------
; DATOS sin_uso_entre: Otra division, sin que nadie llegue a ella
;   0xb973..0xb987  (20 bytes)
DATA_sin_uso_entre:
	defb 0c5h,01eh,000h,006h,008h,029h,0a7h,0edh,052h,023h,0f2h,083h,0b9h,019h,0cbh,085h	; b973  .....)..R#......
	defb 010h,0f3h,0c1h,0c9h	; b983

; ======================================================================
; CODIGO 0xb987..0xb9d1  (74 bytes)
; ======================================================================


coseno:		; El seno, un cuarto de vuelta antes
	sub 040h		;b987   ; un cuarto de vuelta
seno:		; DE, con signo
	ld l,a			;b989
	ld h,0d9h		;b98a   ; en 0xD900
	ld e,(hl)			;b98c
	ld d,000h		;b98d
	and a			;b98f
	ret p			;b990
	dec d			;b991
	ret			;b992
monta_tablas:		; Los cuadrados, los arcotangentes y el seno
	ld hl,0d700h		;b993   ; 0xD700 los cuadrados, la parte baja
monta_tablas_B996:
	push hl			;b996
	ld a,l			;b997
	ld e,a			;b998
	call por		;b999   ; HL = A x E
	ex de,hl			;b99c
	pop hl			;b99d
	ld (hl),e			;b99e
	inc h			;b99f
	ld (hl),d			;b9a0
	dec h			;b9a1
	inc l			;b9a2
	jr nz,monta_tablas_B996		;b9a3
	xor a			;b9a5
	ld de,0da00h		;b9a6   ; 0xDA00 los arcotangentes
	ld hl,0b9d1h		;b9a9
monta_arcotangente:		; Cada angulo, las veces que toque
	ld b,(hl)			;b9ac
monta_arcotangente_B9AD:
	ld (de),a			;b9ad
	inc e			;b9ae
	djnz monta_arcotangente_B9AD		;b9af
	inc hl			;b9b1
	inc a			;b9b2
	cp 021h		;b9b3   ; 33 angulos
	jr nz,monta_arcotangente		;b9b5   ; cada angulo, las veces que toque
	and a			;b9b7
	ld bc,0ba31h		;b9b8
	ld de,0d940h		;b9bb
	ld hl,0d93fh		;b9be
monta_seno:		; Un cuarto de vuelta y su espejo
	ld a,(bc)			;b9c1
	ld (de),a			;b9c2
	ld (hl),a			;b9c3
	dec bc			;b9c4
	inc de			;b9c5
	jr z,monta_seno_B9CB		;b9c6
	dec l			;b9c8
	jr monta_seno		;b9c9   ; un cuarto de vuelta y su espejo
monta_seno_B9CB:
	ld bc,00080h		;b9cb   ; la otra media vuelta
	ldir		;b9ce   ; copiado
	ret			;b9d0

; ----------------------------------------------------------------------
; DATOS t_arcotangente: Cuantas veces seguidas sale cada angulo
;   0xb9d1..0xb9f2  (33 bytes)
DATA_t_arcotangente:
	defb 004h,006h,006h,007h,006h,006h,007h,006h,007h,006h,007h,007h,007h,007h,007h,007h	; b9d1  ................
	defb 007h,008h,007h,008h,008h,009h,008h,009h,009h,00ah,009h,00ah,00bh,00bh,00bh,00ch	; b9e1  ................
	defb 006h	; b9f1

; ----------------------------------------------------------------------
; DATOS t_seno: Un cuarto de vuelta
;   0xb9f2..0xba32  (64 bytes)
DATA_t_seno:
	defb 000h,006h,00dh,013h,019h,01fh,026h,02ch,032h,038h,03eh,044h,04ah,050h,056h,05ch	; b9f2  ......&,28>DJPV\
	defb 062h,068h,06dh,073h,079h,07eh,084h,089h,08eh,093h,098h,09dh,0a2h,0a7h,0ach,0b1h	; ba02  bhmsy~..........
	defb 0b5h,0b9h,0beh,0c2h,0c6h,0cah,0ceh,0d1h,0d5h,0d8h,0dch,0dfh,0e2h,0e5h,0e7h,0eah	; ba12  ................
	defb 0edh,0efh,0f1h,0f3h,0f5h,0f7h,0f8h,0fah,0fbh,0fch,0fdh,0feh,0ffh,0ffh,0ffh,0ffh	; ba22  ................

; ----------------------------------------------------------------------
; DATOS relleno_b00: Sin usar: todo FF
;   0xba32..0xc000  (1486 bytes)
DATA_relleno_b00:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba32  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba42  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba52  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba62  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba72  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba82  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba92  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; baa2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bab2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bac2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bad2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bae2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; baf2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb02  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb12  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb22  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb32  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb42  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb52  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb62  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb72  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb82  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb92  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bba2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bbb2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bbc2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bbd2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bbe2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bbf2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc02  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc12  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc22  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc32  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc42  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc52  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc62  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc72  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc82  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc92  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bca2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bcb2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bcc2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bcd2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bce2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bcf2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd02  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd12  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd22  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd32  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd42  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd52  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd62  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd72  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd82  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd92  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bda2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bdb2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bdc2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bdd2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bde2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bdf2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be02  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be12  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be22  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be32  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be42  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be52  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be62  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be72  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be82  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be92  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bea2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; beb2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bec2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bed2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bee2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bef2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf02  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf12  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf22  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf32  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf42  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf52  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf62  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf72  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf82  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf92  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfa2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfb2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfc2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfd2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfe2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bff2  ..............
