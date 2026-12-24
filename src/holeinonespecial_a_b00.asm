; ==========================================================================
; Hole in One Special - HAL Laboratory (1987) - MSX2 - MegaROM de 128 KB (ASCII 16 KB) - la otra version - banco 00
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
L_A70C:	equ 0x0a70c
L_A912:	equ 0x0a912
L_AB15:	equ 0x0ab15
L_AFA3:	equ 0x0afa3
L_B77D:	equ 0x0b77d

; ----------------------------------------------------------------------
; DATOS cabecera: AB, INIT 0x4040 y nada mas
;   0x8000..0x8010  (16 bytes)
DATA_cabecera:
	defb 041h,042h,040h,040h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8000  AB@@............

; ======================================================================
; CODIGO 0x8010..0x8724  (1812 bytes)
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
	ld hl,0fd9fh		;8068   ; 0xFD9F H.TIMI
	ld de,0c0e5h		;806b
	ld bc,00005h		;806e
	ldir		;8071   ; copiado
	ld hl,0fd9ah		;8073   ; 0xFD9A H.KEYI
	ld de,0dd3eh		;8076
	ld bc,00005h		;8079
	ldir		;807c   ; copiado
	xor a			;807e
	ld (0d3b6h),a		;807f   ; 0xD3B6 dentro de la interrupcion
	ld (0f3ebh),a		;8082   ; 0xF3EB color del borde
	ld (0dd44h),a		;8085   ; 0xDD44 si se corta la pantalla
	ld (0f3dbh),a		;8088   ; 0xF3DB el clic de las teclas
	ld (0c0ebh),a		;808b   ; 0xC0EB la linea que se ve arriba
	ld (0d68ch),a		;808e   ; 0xD68C si la bola suena al volar
	ld a,008h		;8091   ; SCREEN 8
	call modo		;8093   ; CHGMOD, sin sprites, y apunta los puertos del VDP
	ld a,002h		;8096   ; banco 2
	call pon_banco		;8098   ; el banco 2
	call 04b00h		;809b   ; el sonido, callado
	ld a,001h		;809e   ; banco 1
	call pon_banco		;80a0   ; a
	ld a,0f7h		;80a3   ; un RST 30h
	ld (0fd9fh),a		;80a5   ; 0xFD9F H.TIMI
	ld (0fd9ah),a		;80a8   ; 0xFD9A H.KEYI
	pop af			;80ab
	ld (0fda0h),a		;80ac   ; 0xFDA0 H.TIMI: la ranura
	ld (0fd9bh),a		;80af   ; 0xFD9B H.KEYI: la ranura
	ld hl,09636h		;80b2   ; la interrupcion de cuadro
	ld (0fda1h),hl		;80b5   ; 0xFDA1 H.TIMI: la direccion
	ld hl,096a3h		;80b8   ; y la de linea
	ld (0fd9ch),hl		;80bb   ; 0xFD9C H.KEYI: la direccion
	ld a,(0f3dfh)		;80be   ; 0xF3DF copia de R#0
	res 4,a		;80c1   ; ya no: la interrupcion de linea
	ld (0f3dfh),a		;80c3   ; sin interrupcion de linea
	ld e,000h		;80c6   ; R#0
	call escribe_reg		;80c8   ; r#E = A
	ei			;80cb
	call carga_letras		;80cc   ; las letras
	ld a,002h		;80cf   ; la columna de la izquierda
	ld hl,00008h		;80d1
	ld bc,000f0h		;80d4
	exx			;80d7   ; al otro juego de registros
	ld hl,00000h		;80d8
	ld bc,00100h		;80db
	exx			;80de   ; cambia de registros
	call rellena		;80df   ; las tres franjas del borde, negras
	ld hl,00d0eh		;80e2   ; fila 13, columna 14
	ld de,08b32h		;80e5   ; y en vez de WAIT, MOMOKO
	call letrero		;80e8   ; DE
	call monta_tablas		;80eb   ; las tablas de cuentas
	call carga_dibujos		;80ee   ; los dibujos
otra_partida:		; Todo a cero, y a la portada
	xor a			;80f1
	ld (0d682h),a		;80f2   ; 0xD682 que campo toca en la demostracion
	ld (0d327h),a		;80f5   ; 0xD327 en el desempate
	ld (0d326h),a		;80f8   ; 0xD326 el dia del torneo
	ld (0c0ebh),a		;80fb   ; 0xC0EB la linea que se ve arriba
	ld (0d67bh),a		;80fe   ; 0xD67B apartado
	ld (0d68dh),a		;8101   ; 0xD68D si el golpe es de prueba, sin pintarlo
	ld (0d68ch),a		;8104   ; 0xD68C si la bola suena al volar
	ld hl,0d07dh		;8107   ; los dos nombres, llenos de $: vacios
	ld de,0d07eh		;810a
	ld bc,0001dh		;810d
	ld (hl),024h		;8110
	ldir		;8112   ; los palos: todos
	ld hl,0d5fbh		;8114   ; 0xD5FB los palos que lleva el 1
	ld de,0d5fch		;8117   ; 0xD5FC los palos que lleva el 1
	ld bc,00011h		;811a
	ld (hl),0ffh		;811d
	ldir		;811f   ; copiado
	xor a			;8121
	ld hl,0d5ffh		;8122   ; menos cuatro
	ld (hl),a			;8125
	inc hl			;8126
	ld (hl),a			;8127
	inc hl			;8128
	ld (hl),a			;8129
	inc hl			;812a
	ld (hl),a			;812b
	ld hl,0d5fbh		;812c   ; 0xD5FB los palos que lleva el 1
	ld de,0d60dh		;812f   ; 0xD60D los palos que lleva el 2
	ld bc,00012h		;8132
	ldir		;8135   ; copiado
portada:		; Los dibujos de la portada y el menu
	call carga_hoja_de_portada		;8137   ; a la bolsa del 2, lo mismo
	ld a,002h		;813a   ; banco 2
	call pon_banco		;813c   ; a
	xor a			;813f   ; la hoja del campo
	ld (0cc3ah),a		;8140   ; 0xCC3A de que hoja salen las casillas: 0 el campo, 1 la golfista, 2 el marcador, 3 las letras
	call 04000h		;8143   ; la portada; vuelve al elegir, o a los 15 segundos
portada_ya:		; Y si nadie toca nada, la demostracion
	call carga_hoja_del_campo		;8146   ; la de EAST o la de WEST
	ld a,(0d329h)		;8149   ; 1 si toca la demostracion
	and a			;814c   ; ¿es una partida?
	jr z,empieza_dia		;814d   ; se empieza a jugar
	call demostracion		;814f   ; la demostracion
	ld a,(0d329h)		;8152   ; 0xD329 si es la demostracion
	and a			;8155   ; ¿es una partida?
	jr nz,portada		;8156   ; los dibujos de la portada y el menu
	call carga_hoja_de_portada		;8158   ; el rotulo y el final
	call pantalla_lisa		;815b   ; todo de un color, con la raya de los lados
	ld a,002h		;815e   ; banco 2
	call pon_banco		;8160   ; a
	xor a			;8163   ; la hoja del campo
	ld (0cc3ah),a		;8164   ; 0xCC3A de que hoja salen las casillas: 0 el campo, 1 la golfista, 2 el marcador, 3 las letras
	call 04006h		;8167   ; y luego, otra vez el menu
	jr portada_ya		;816a   ; y si nadie toca nada, la demostracion
empieza_dia:		; Se empieza a jugar
	xor a			;816c   ; sin poner
	ld (0d5f1h),a		;816d   ; 0xD5F1 si esta puesta la mira

; ----------------------------------------------------------------------
; ===== UN DIA DE JUEGO =====
; ----------------------------------------------------------------------
dia_de_juego:		; 18 hoyos
	call prepara_dia		;8170   ; nombres, palos y cuentas a cero
	call carga_hoyo		;8173   ; el hoyo
	call bolas_al_tee		;8176   ; las bolas, al tee
	call marco_del_marcador		;8179   ; borra el marcador y pinta los bordes
	call pinta_campo_entero		;817c   ; lo pinta
	call pon_bandera		;817f   ; la del agujero, en el hoyo o en el green
	call viento_del_hoyo		;8182   ; el rumbo y la fuerza, al azar. Mas fuerte cuanto mas alto es el nivel
	ld a,(0d327h)		;8185   ; 0xD327 en el desempate
	and a			;8188   ; ¿no hay desempate?
	jr z,turno_cuenta		;8189   ; un golpe mas, y a jugar
	ld a,00fh		;818b   ; letrero 15
	call letrero_del_golpe		;818d   ; a
	ld b,0ffh		;8190   ; 255 cuadros
	call espera_b		;8192   ; el viento
turno_cuenta:		; Un golpe mas, y a jugar
	call un_golpe_mas		;8195   ; suma un golpe al que juega
turno:		; Quien juega, con que y como
	ld hl,0d5f9h		;8198   ; 0xD5F9 donde esta la bola del 1
	ld a,(0c0ddh)		;819b   ; 0xC0DD a quien le toca: 0 o 1
	and a			;819e   ; ¿juega el 1?
	jr z,turno_81A2		;819f
	inc hl			;81a1
turno_81A2:
	ld a,(hl)			;81a2
	ld (0cc76h),a		;81a3   ; donde tiene la bola
	ld a,(0d31fh)		;81a6   ; 0xD31F contra el ordenador
	and a			;81a9   ; ¿sin ordenador?
	jr z,turno_81C7		;81aa
	ld a,(0c0ddh)		;81ac   ; 0xC0DD a quien le toca: 0 o 1
	and a			;81af   ; ¿juega el 1?
	jr z,turno_81C7		;81b0
	ld a,(0c0dah)		;81b2   ; 0xC0DA golpes del 1 en este hoyo
	and a			;81b5
	ld a,001h		;81b6
	jr nz,turno_81C4		;81b8
	ld a,(0c0dbh)		;81ba   ; el ordenador va perdiendo o empatando?
	cp 001h		;81bd
	ld a,001h		;81bf
	jr nz,turno_81C4		;81c1
	xor a			;81c3   ; presentar el hoyo
turno_81C4:
	ld (0d328h),a		;81c4   ; 0xD328 en que paso del golpe se esta
turno_81C7:
	call apunta		;81c7   ; apunta, elige el palo y mide la fuerza
	push af			;81ca
	jr c,turno_golpe		;81cb   ; se ha cancelado
	ld a,(0d31fh)		;81cd   ; 0xD31F contra el ordenador
	and a			;81d0   ; ¿sin ordenador?
	jr z,turno_golpe		;81d1   ; se ha golpeado, o se ha pedido la tabla
	ld a,(0c0ddh)		;81d3   ; 0xC0DD a quien le toca: 0 o 1
	and a			;81d6   ; ¿juega el 1?
	jr z,turno_golpe		;81d7   ; se ha golpeado, o se ha pedido la tabla
	ld a,001h		;81d9   ; banco 1
	call pon_banco		;81db   ; a
	call 07100h		;81de   ; el ordenador decide
	call barra_del_ordenador		;81e1   ; sube y baja unas cuantas veces y para donde ha decidido
turno_golpe:		; Se ha golpeado, o se ha pedido la tabla
	call borra_marcador		;81e4   ; 64 x 256 puntos, azules
	pop af			;81e7
	jr nc,golpea		;81e8   ; la golfista y la bola
	call quita_flecha		;81ea   ; GRAPH o el boton B: la tabla de resultados
	xor a			;81ed   ; sin poner
	ld (0d684h),a		;81ee   ; 0xD684 si esta pintada la bola del 2
	ld (0d683h),a		;81f1   ; 0xD683 si esta pintada la bola del 1
	ld (0d5f3h),a		;81f4   ; la tabla
	call ensena_resultados		;81f7   ; la tarjeta, y en un torneo la clasificacion
	call apaga		;81fa   ; la pantalla
	call carga_hoja_del_campo		;81fd   ; la de EAST o la de WEST
	call marco_del_marcador		;8200   ; borra el marcador y pinta los bordes
	ld a,(0c0e4h)		;8203   ; 0xC0E4 si se ve el green de cerca
	and a			;8206   ; ¿se ve el hoyo entero?
	push af			;8207
	call nz,acerca_el_green		;8208   ; cambia a la vista de cerca
	pop af			;820b
	call z,repinta_campo		;820c   ; desde la fila que toque
	call enciende		;820f   ; la pantalla
	call pon_bandera		;8212   ; la del agujero, en el hoyo o en el green
	ld hl,0d65dh		;8215   ; 0xD65D sitio en el que se vio
	ld (hl),000h		;8218
	ld de,0d65eh		;821a   ; 0xD65E sitio en el que se vio
	ld bc,00003h		;821d
	ldir		;8220   ; copiado
	call pinta_la_bola		;8222   ; donde toque, mas grande cuanto mas alta
	jp turno		;8225   ; quien juega, con que y como
golpea:		; La golfista y la bola
	ld a,005h		;8228   ; ya golpeado
	ld (0d328h),a		;822a   ; 0xD328 en que paso del golpe se esta
	call anima_golfista		;822d   ; la golfista
	ld a,007h		;8230   ; banco 7
	call pon_banco		;8232   ; a
	call golpe		;8235   ; la bola, hasta que se para
	ld a,001h		;8238   ; apuntar
	ld (0d328h),a		;823a   ; 0xD328 en que paso del golpe se esta
	ld a,(0cc76h)		;823d   ; 0xCC76 donde esta la bola: 1 el tee, 2 rough, 3 bunker, 4 agua, 5 fuera, 7 green, 8 dentro
	cp 005h		;8240   ; ¿fuera de limites?
	push af			;8242
	call z,un_golpe_mas		;8243   ; fuera de limites: otro golpe de castigo
	pop af			;8246
	cp 004h		;8247
	call z,un_golpe_mas		;8249   ; y en el agua, tambien
	ld a,(0d07bh)		;824c   ; 0xD07B juego: 0 por golpes, 1 por hoyos, 2 a 5 torneo de 1 a 4 dias
	and a			;824f   ; ¿por golpes?
	jr z,sigue_por_golpes		;8250   ; quien va ahora, jugando por golpes
	cp 001h		;8252   ; ¿por hoyos?
	jr z,pasa_el_turno		;8254   ; al que este mas lejos
	jr sigue_por_golpes_826A		;8256
sigue_por_golpes:		; Quien va ahora, jugando por golpes
	ld a,(0c0dch)		;8258   ; 0xC0DC jugadores y nivel: el bit 0, dos jugadores; el resto, el nivel
	bit 0,a		;825b   ; con dos jugadores se turnan
	jr nz,sigue_por_golpes_826A		;825d
	ld a,(0d5f9h)		;825f   ; 0xD5F9 donde esta la bola del 1
	cp 008h		;8262   ; ha acabado?
	jp z,hoyos_que_quedan_8354		;8264
	jp turno_cuenta		;8267   ; un golpe mas, y a jugar
sigue_por_golpes_826A:
	ld a,(0d0adh)		;826a   ; 0xD0AD de quien es la ventaja
	ld (0c0ddh),a		;826d   ; 0xC0DD a quien le toca: 0 o 1
	ld a,(0d5f9h)		;8270   ; 0xD5F9 donde esta la bola del 1
	cp 008h		;8273   ; el 1 no ha acabado
	jp nz,turno_cuenta		;8275   ; un golpe mas, y a jugar
	ld a,(0d5fah)		;8278   ; 0xD5FA donde esta la bola del 2
	cp 008h		;827b   ; ni el 2
	jp z,hoyos_que_quedan_8354		;827d
	jp turno_cuenta		;8280   ; un golpe mas, y a jugar
pasa_el_turno:		; Al que este mas lejos
	ld a,(0d0adh)		;8283   ; 0xD0AD de quien es la ventaja
	ld (0c0ddh),a		;8286   ; 0xC0DD a quien le toca: 0 o 1
	ld a,(0d5f9h)		;8289   ; 0xD5F9 donde esta la bola del 1
	cp 008h		;828c   ; ¿dentro?
	jr z,pasa_el_turno_82AC		;828e
	ld a,(0d5fah)		;8290   ; 0xD5FA donde esta la bola del 2
	cp 008h		;8293   ; ¿dentro?
	jp nz,turno_cuenta		;8295   ; un golpe mas, y a jugar
	ld a,(0c0dbh)		;8298   ; 0xC0DB golpes del 2 en este hoyo
	ld b,a			;829b
	ld a,(0c0dah)		;829c   ; 0xC0DA golpes del 1 en este hoyo
	cp b			;829f
	jp c,turno_cuenta		;82a0   ; un golpe mas, y a jugar
	ld a,(0c0dah)		;82a3   ; 0xC0DA golpes del 1 en este hoyo
	inc a			;82a6
	ld (0c0dah),a		;82a7   ; 0xC0DA golpes del 1 en este hoyo
	jr hoyo_ganado		;82aa   ; ya han acabado los dos
pasa_el_turno_82AC:
	ld a,(0d5fah)		;82ac   ; 0xD5FA donde esta la bola del 2
	cp 008h		;82af   ; ¿dentro?
	jr z,hoyo_ganado		;82b1   ; ya han acabado los dos
	ld a,(0c0dah)		;82b3   ; 0xC0DA golpes del 1 en este hoyo
	ld b,a			;82b6
	ld a,(0c0dbh)		;82b7   ; 0xC0DB golpes del 2 en este hoyo
	cp b			;82ba
	jp c,turno_cuenta		;82bb   ; un golpe mas, y a jugar
	ld a,(0c0dbh)		;82be   ; 0xC0DB golpes del 2 en este hoyo
	inc a			;82c1   ; el golpe que le faltaba
	ld (0c0dbh),a		;82c2   ; 0xC0DB golpes del 2 en este hoyo
hoyo_ganado:		; Ya han acabado los dos: quien gana el hoyo
	ld a,(0c0e4h)		;82c5   ; 0xC0E4 si se ve el green de cerca
	and a			;82c8   ; ¿se ve el hoyo entero?
	call nz,aleja_el_green		;82c9   ; vuelve a la vista del hoyo entero
	ld a,(0c0dah)		;82cc   ; a ver quien ha sacado menos
	ld b,a			;82cf
	ld a,(0c0dbh)		;82d0   ; 0xC0DB golpes del 2 en este hoyo
	sub b			;82d3
	jr c,hoyo_del_2		;82d4   ; lo gana el 2
	jr z,hoyo_del_2_8328		;82d6
	ld a,(0d327h)		;82d8   ; en el desempate, el primero que gana un hoyo gana
	and a			;82db   ; ¿no hay desempate?
	jr z,hoyo_ganado_82E5		;82dc
	xor a			;82de
	ld (0d0b3h),a		;82df   ; 0xD0B3 quien gano el ultimo hoyo
	jp hoyo_acabado_2_8426		;82e2
hoyo_ganado_82E5:
	ld (0c0ddh),a		;82e5   ; 0xC0DD a quien le toca: 0 o 1
	ld (0d0adh),a		;82e8   ; 0xD0AD de quien es la ventaja
	ld a,(0d5f7h)		;82eb   ; 0xD5F7 lo del 2 contra el par, o sus hoyos
	and a			;82ee
	jr nz,hoyo_ganado_82FA		;82ef
	ld a,(0d5f5h)		;82f1   ; 0xD5F5 lo del 1 contra el par, o sus hoyos
	inc a			;82f4
	ld (0d5f5h),a		;82f5   ; 0xD5F5 lo del 1 contra el par, o sus hoyos
	jr hoyo_del_2_8328		;82f8
hoyo_ganado_82FA:
	dec a			;82fa
	ld (0d5f7h),a		;82fb   ; 0xD5F7 lo del 2 contra el par, o sus hoyos
	jr hoyo_del_2_8328		;82fe
hoyo_del_2:		; Lo gana el 2
	ld a,(0d327h)		;8300   ; 0xD327 en el desempate
	and a			;8303   ; ¿no hay desempate?
	jr z,hoyo_del_2_830E		;8304
	ld a,001h		;8306
	ld (0d0b3h),a		;8308   ; 0xD0B3 quien gano el ultimo hoyo
	jp hoyo_acabado_2_8426		;830b
hoyo_del_2_830E:
	inc a			;830e
	ld (0c0ddh),a		;830f   ; 0xC0DD a quien le toca: 0 o 1
	ld (0d0adh),a		;8312   ; 0xD0AD de quien es la ventaja
	ld a,(0d5f5h)		;8315   ; 0xD5F5 lo del 1 contra el par, o sus hoyos
	and a			;8318
	jr nz,hoyo_del_2_8324		;8319
	ld a,(0d5f7h)		;831b   ; 0xD5F7 lo del 2 contra el par, o sus hoyos
	inc a			;831e
	ld (0d5f7h),a		;831f   ; 0xD5F7 lo del 2 contra el par, o sus hoyos
	jr hoyo_del_2_8328		;8322
hoyo_del_2_8324:
	dec a			;8324
	ld (0d5f5h),a		;8325   ; 0xD5F5 lo del 1 contra el par, o sus hoyos
hoyo_del_2_8328:
	ld a,001h		;8328
	ld (0d0b3h),a		;832a   ; 0xD0B3 quien gano el ultimo hoyo
hoyos_que_quedan:		; Si la ventaja es mayor que los hoyos que quedan, se acabo
	ld a,(0d5f5h)		;832d   ; 0xD5F5 lo del 1 contra el par, o sus hoyos
	ld b,a			;8330
	ld a,(0d5f7h)		;8331   ; 0xD5F7 lo del 2 contra el par, o sus hoyos
	sub b			;8334
	jr nc,hoyos_que_quedan_833F		;8335
	push af			;8337
	xor a			;8338
	ld (0d0b3h),a		;8339   ; 0xD0B3 quien gano el ultimo hoyo
	pop af			;833c
	neg		;833d   ; en positivo
hoyos_que_quedan_833F:
	ld b,a			;833f
	ld a,(0c0edh)		;8340   ; 0xC0ED el hoyo, de 0 a 17
	ld c,a			;8343   ; 18 menos el hoyo
	ld a,011h		;8344
	sub c			;8346
	sub b			;8347
	jr nc,hoyo_acabado_2_83BA		;8348
	ld a,(0c0edh)		;834a   ; 0xC0ED el hoyo, de 0 a 17
	inc a			;834d
	ld (0c0edh),a		;834e   ; 0xC0ED el hoyo, de 0 a 17
	jp hoyo_acabado_2_8426		;8351
hoyos_que_quedan_8354:
	ld hl,0a53dh		;8354   ; el par de los 18 de EAST
	ld a,(0d07ch)		;8357   ; 0xD07C campo: 0 EAST, 1 WEST
	and a			;835a   ; ¿EAST?
	jr z,hoyos_que_quedan_8360		;835b
	ld hl,0a585h		;835d   ; y los de WEST
hoyos_que_quedan_8360:
	ld a,(0c0edh)		;8360   ; 0xC0ED el hoyo, de 0 a 17
	rlca			;8363   ; x2
	rlca			;8364   ; x4
	ld b,000h		;8365
	ld c,a			;8367
	add hl,bc			;8368
	push hl			;8369
	ld a,(0c0dah)		;836a   ; 0xC0DA golpes del 1 en este hoyo
	sub (hl)			;836d   ; golpes menos par
	ld c,a			;836e
	jr nc,hoyo_acabado_1		;836f   ; al total del 1
	dec b			;8371
hoyo_acabado_1:		; Al total del 1
	ld hl,(0d5f5h)		;8372   ; 0xD5F5 lo del 1 contra el par, o sus hoyos
	add hl,bc			;8375
	ld a,(0d0abh)		;8376   ; 0xD0AB handicap del 1
	and a			;8379
	jr z,hoyo_acabado_1_8381		;837a
	ld c,a			;837c
	ld b,0ffh		;837d
	sbc hl,bc		;837f
hoyo_acabado_1_8381:
	ld (0d5f5h),hl		;8381   ; 0xD5F5 lo del 1 contra el par, o sus hoyos
	ex de,hl			;8384
	pop hl			;8385
	ld a,(0d07bh)		;8386   ; 0xD07B juego: 0 por golpes, 1 por hoyos, 2 a 5 torneo de 1 a 4 dias
	and a			;8389   ; ¿por golpes?
	jr nz,hoyo_acabado_1_8393		;838a
	ld a,(0c0dch)		;838c   ; 0xC0DC jugadores y nivel: el bit 0, dos jugadores; el resto, el nivel
	bit 0,a		;838f
	jr z,hoyo_acabado_2_83BA		;8391
hoyo_acabado_1_8393:
	ld a,(0c0dbh)		;8393   ; 0xC0DB golpes del 2 en este hoyo
	sub (hl)			;8396
	ld b,000h		;8397
	ld c,a			;8399
	jr nc,hoyo_acabado_2		;839a   ; al total del 2
	dec b			;839c
hoyo_acabado_2:		; Al total del 2
	ld hl,(0d5f7h)		;839d   ; 0xD5F7 lo del 2 contra el par, o sus hoyos
	add hl,bc			;83a0
	ld a,(0d0ach)		;83a1   ; 0xD0AC handicap del 2
	and a			;83a4
	jr z,hoyo_acabado_2_83AC		;83a5
	ld c,a			;83a7
	ld b,0ffh		;83a8
	sbc hl,bc		;83aa
hoyo_acabado_2_83AC:
	ld (0d5f7h),hl		;83ac   ; 0xD5F7 lo del 2 contra el par, o sus hoyos
	ld a,001h		;83af
	and a			;83b1
	sbc hl,de		;83b2
	jr nc,hoyo_acabado_2_83B7		;83b4
	xor a			;83b6
hoyo_acabado_2_83B7:
	ld (0d0b3h),a		;83b7   ; 0xD0B3 quien gano el ultimo hoyo
hoyo_acabado_2_83BA:
	xor a			;83ba   ; presentar el hoyo
	ld (0d328h),a		;83bb   ; 0xD328 en que paso del golpe se esta
	ld hl,0c001h		;83be   ; 0xC001 golpes del 1: cuatro dias de 18 hoyos
	ld a,(0d326h)		;83c1   ; 0xD326 el dia del torneo
	rlca			;83c4
	ld b,a			;83c5
	rlca			;83c6   ; x2
	rlca			;83c7   ; x4
	rlca			;83c8   ; x8
	add a,b			;83c9
	ld b,000h		;83ca
	ld c,a			;83cc
	add hl,bc			;83cd
	ld a,(0c0edh)		;83ce   ; 0xC0ED el hoyo, de 0 a 17
	ld c,a			;83d1
	add hl,bc			;83d2
	ld a,(0c0dah)		;83d3   ; 0xC0DA golpes del 1 en este hoyo
	ld (hl),a			;83d6
	ld c,048h		;83d7
	add hl,bc			;83d9
	ld a,(0c0dbh)		;83da   ; 0xC0DB golpes del 2 en este hoyo
	ld (hl),a			;83dd
	call primer_palo		;83de   ; los palos con los que se sale
	xor a			;83e1   ; sin poner
	ld (0d683h),a		;83e2   ; 0xD683 si esta pintada la bola del 1
	ld (0d684h),a		;83e5   ; 0xD684 si esta pintada la bola del 2
	ld (0c0dah),a		;83e8   ; 0xC0DA golpes del 1 en este hoyo
	ld (0c0dbh),a		;83eb   ; 0xC0DB golpes del 2 en este hoyo
	ld (0c0e4h),a		;83ee   ; 0xC0E4 si se ve el green de cerca
	ld (0d694h),a		;83f1   ; 0xD694 si se acaba de ver el green de cerca
	ld (0d5f2h),a		;83f4   ; 0xD5F2 si esta puesta la bandera del 2
	inc a			;83f7
	ld (0d5f9h),a		;83f8   ; 0xD5F9 donde esta la bola del 1
	ld (0d5fah),a		;83fb   ; 0xD5FA donde esta la bola del 2
	ld (0cc76h),a		;83fe   ; 0xCC76 donde esta la bola: 1 el tee, 2 rough, 3 bunker, 4 agua, 5 fuera, 7 green, 8 dentro
	ld a,(0c0edh)		;8401   ; 0xC0ED el hoyo, de 0 a 17
	inc a			;8404
	ld (0c0edh),a		;8405   ; 0xC0ED el hoyo, de 0 a 17
	ld a,001h		;8408   ; banco 1
	call pon_banco		;840a   ; a
	ld a,(0d07bh)		;840d   ; en un torneo, los demas golfistas avanzan
	cp 002h		;8410   ; ¿un torneo?
	call nc,0400fh		;8412   ; b01 e_avanza_torneo: los demas golfistas juegan un hoyo mas
	call viento_del_hoyo		;8415   ; el campo corre hasta el hoyo siguiente
	call corre_al_hoyo_siguiente		;8418   ; sube hasta el borde y entra en el que viene
	call bolas_al_tee		;841b   ; las dos
	ld a,(0c0edh)		;841e   ; 0xC0ED el hoyo, de 0 a 17
	cp 012h		;8421   ; 18: se acabo el dia
	jp c,turno_cuenta		;8423   ; un golpe mas, y a jugar
hoyo_acabado_2_8426:
	call pinta_marcador		;8426   ; los puntos, los golpes y el viento
	ld a,00eh		;8429   ; letrero 14
	call letrero_del_golpe		;842b   ; HOLE OUT
	ld a,003h		;842e   ; pista 3
	call suena		;8430   ; a
	ld b,0f0h		;8433   ; la musica de fin de dia
	call espera_b		;8435   ; b cuadros
	xor a			;8438
	call suena		;8439   ; a
	ld a,(0d327h)		;843c   ; 0xD327 en el desempate
	and a			;843f   ; ¿no hay desempate?
	jp nz,torneo_acabado		;8440   ; hay campeon?
	ld a,(0d07bh)		;8443   ; 0xD07B juego: 0 por golpes, 1 por hoyos, 2 a 5 torneo de 1 a 4 dias
	cp 002h		;8446   ; ¿un torneo?
	jp c,corte_visto_84F7		;8448
	ld hl,0d181h		;844b   ; 0xD181 lo del 1 cada dia, contra el par
	ld a,(0d326h)		;844e   ; 0xD326 el dia del torneo
	ld (0c000h),a		;8451   ; 0xC000 que dia ensena la tabla
	ld b,000h		;8454
	ld c,a			;8456
	add hl,bc			;8457
dia_acabado_corte:		; Pasa el corte?
	ld a,(0d5f5h)		;8458   ; 0xD5F5 lo del 1 contra el par, o sus hoyos
	ld (hl),a			;845b
	ld c,004h		;845c
	add hl,bc			;845e
	ld a,(0d5f7h)		;845f   ; 0xD5F7 lo del 2 contra el par, o sus hoyos
	ld (hl),a			;8462
	ld a,(0d07bh)		;8463   ; 0xD07B juego: 0 por golpes, 1 por hoyos, 2 a 5 torneo de 1 a 4 dias
	cp 003h		;8466   ; ¿un torneo de dos dias o mas?
	jp c,corte_visto_84F7		;8468
	ld a,(0d326h)		;846b   ; 0xD326 el dia del torneo
	cp 001h		;846e   ; ¿el segundo dia?
	jr nz,corte_visto_84B4		;8470
	ld a,001h		;8472   ; banco 1
	call pon_banco		;8474   ; a
	xor a			;8477
	ld (0d324h),a		;8478   ; 0xD324 quien ha pasado el corte
	ld a,(0c0ddh)		;847b   ; a los dos dias, solo pasan los 50 primeros
	ld b,a			;847e
	push bc			;847f
	xor a			;8480   ; juega el 1
	ld (0c0ddh),a		;8481   ; 0xC0DD a quien le toca: 0 o 1
	call 04012h		;8484   ; b01 e_puesto: a = en que puesto va el que juega
	cp 033h		;8487
	jr nc,dia_acabado_corte_8490		;8489
	ld a,001h		;848b
	ld (0d324h),a		;848d   ; 0xD324 quien ha pasado el corte
dia_acabado_corte_8490:
	ld a,(0d31fh)		;8490   ; 0xD31F contra el ordenador
	and a			;8493   ; ¿sin ordenador?
	jr nz,corte_visto		;8494   ; si no lo ha pasado nadie, se acabo
	inc a			;8496
	ld (0c0ddh),a		;8497   ; 0xC0DD a quien le toca: 0 o 1
	call 04012h		;849a   ; b01 e_puesto: a = en que puesto va el que juega
	cp 033h		;849d
	jr nc,corte_visto		;849f   ; si no lo ha pasado nadie, se acabo
	ld a,(0d324h)		;84a1   ; 0xD324 quien ha pasado el corte
	add a,002h		;84a4
	ld (0d324h),a		;84a6   ; 0xD324 quien ha pasado el corte
corte_visto:		; Si no lo ha pasado nadie, se acabo
	pop bc			;84a9
	ld a,b			;84aa
	ld (0c0ddh),a		;84ab   ; 0xC0DD a quien le toca: 0 o 1
	ld a,(0d324h)		;84ae   ; 0xD324 quien ha pasado el corte
	and a			;84b1
	jr z,corte_visto_84F7		;84b2
corte_visto_84B4:
	ld a,013h		;84b4   ; la cuenta de fin de dia
	ld (0c0edh),a		;84b6   ; 0xC0ED el hoyo, de 0 a 17
	call 0400fh		;84b9   ; b01 e_avanza_torneo: los demas golfistas juegan un hoyo mas
	ld a,012h		;84bc   ; ya van los 18
	ld (0c0edh),a		;84be   ; 0xC0ED el hoyo, de 0 a 17
	ld a,(0d07bh)		;84c1   ; 0xD07B juego: 0 por golpes, 1 por hoyos, 2 a 5 torneo de 1 a 4 dias
	ld b,001h		;84c4
	sub 003h		;84c6
	jr z,corte_visto_84CE		;84c8
corte_visto_84CA:
	inc b			;84ca
	dec a			;84cb
	jr nz,corte_visto_84CA		;84cc
corte_visto_84CE:
	ld a,(0d326h)		;84ce   ; 0xD326 el dia del torneo
	cp b			;84d1
	jr nc,corte_visto_84F7		;84d2
	inc a			;84d4
	ld (0d326h),a		;84d5   ; 0xD326 el dia del torneo
	ld a,(0d07ch)		;84d8   ; 0xD07C campo: 0 EAST, 1 WEST
	and a			;84db   ; ¿EAST?
	ld a,001h		;84dc   ; WEST
	ld (0d07ch),a		;84de   ; 0xD07C campo: 0 EAST, 1 WEST
	jr z,corte_visto_84E7		;84e1
	xor a			;84e3   ; EAST
	ld (0d07ch),a		;84e4   ; el otro campo
corte_visto_84E7:
	call pinta_marcador		;84e7   ; los puntos, los golpes y el viento
	ld a,010h		;84ea   ; letrero 16
	call letrero_del_golpe		;84ec   ; a
	ld b,0ffh		;84ef   ; 255 cuadros
	call espera_b		;84f1   ; b cuadros
	jp dia_de_juego		;84f4   ; 18 hoyos
corte_visto_84F7:
	call ensena_resultados		;84f7   ; la tarjeta, y en un torneo la clasificacion
	ld a,(0d07bh)		;84fa   ; 0xD07B juego: 0 por golpes, 1 por hoyos, 2 a 5 torneo de 1 a 4 dias
	cp 002h		;84fd   ; ¿un torneo?
	jr c,a_la_portada		;84ff   ; se acabo la partida
	ld a,001h		;8501   ; banco 1
	call pon_banco		;8503   ; a
	call 04015h		;8506   ; b01 e_quien_gana: si hay empate en cabeza
	ld a,(0d327h)		;8509   ; 0xD327 en el desempate
	and a			;850c   ; ¿no hay desempate?
	jp nz,dia_de_juego		;850d   ; 18 hoyos
torneo_acabado:		; Hay campeon?
	ld a,(0d0b3h)		;8510   ; 0xD0B3 quien gano el ultimo hoyo
	inc a			;8513
	jr z,a_la_portada		;8514   ; se acabo la partida
	dec a			;8516
	jr z,felicita		;8517   ; CONGRATULATIONS, y hasta que se pulse
	ld a,(0d31fh)		;8519   ; ha ganado el ordenador: sin felicitacion
	and a			;851c   ; ¿sin ordenador?
	jr nz,a_la_portada		;851d   ; se acabo la partida
felicita:		; CONGRATULATIONS, y hasta que se pulse
	call carga_hoja_de_portada		;851f   ; el rotulo y el final
	call pantalla_lisa		;8522   ; todo de un color, con la raya de los lados
	ld a,002h		;8525   ; banco 2
	call pon_banco		;8527   ; a
	xor a			;852a   ; la hoja del campo
	ld (0cc3ah),a		;852b   ; 0xCC3A de que hoja salen las casillas: 0 el campo, 1 la golfista, 2 el marcador, 3 las letras
	call 04003h		;852e   ; b02 e_felicita
felicita_8531:
	call mando		;8531   ; a
	cp 0ffh		;8534   ; ¿el boton?
	jr nz,felicita_8531		;8536
	call espera_a_soltar		;8538   ; hasta que no se pulse nada
	xor a			;853b
	call suena		;853c   ; a
a_la_portada:		; Se acabo la partida
	call carga_hoja_del_campo		;853f   ; la de EAST o la de WEST
	ld a,001h		;8542   ; la demostracion
	ld (0d329h),a		;8544   ; 0xD329 si es la demostracion
	jp otra_partida		;8547   ; todo a cero, y a la portada

; ----------------------------------------------------------------------
; ===== LA DEMOSTRACION =====
; ----------------------------------------------------------------------
demostracion:		; Ensena los hoyos de un campo, uno tras otro. La vez siguiente, el otro campo
	xor a			;854a
	ld (0c0edh),a		;854b   ; 0xC0ED el hoyo, de 0 a 17
	ld (0d328h),a		;854e   ; 0xD328 en que paso del golpe se esta
	ld (0c0e4h),a		;8551   ; 0xC0E4 si se ve el green de cerca
	ld (0c0dah),a		;8554   ; 0xC0DA golpes del 1 en este hoyo
	ld (0d5f5h),a		;8557   ; 0xD5F5 lo del 1 contra el par, o sus hoyos
	ld (0d5f6h),a		;855a   ; 0xD5F6 lo del 1 contra el par, el signo
	ld (0c0dch),a		;855d   ; 0xC0DC jugadores y nivel: el bit 0, dos jugadores; el resto, el nivel
	ld (0c0ddh),a		;8560   ; 0xC0DD a quien le toca: 0 o 1
	ld a,(0d682h)		;8563   ; 0xD682 que campo toca en la demostracion
	ld (0d07ch),a		;8566   ; 0xD07C campo: 0 EAST, 1 WEST
	and a			;8569   ; ¿EAST?
	ld a,001h		;856a
	ld (0d682h),a		;856c   ; 0xD682 que campo toca en la demostracion
	jr z,demostracion_8575		;856f
	xor a			;8571
	ld (0d682h),a		;8572   ; 0xD682 que campo toca en la demostracion
demostracion_8575:
	call carga_hoja_del_campo		;8575   ; la de EAST o la de WEST
	call carga_hoyo		;8578   ; el mapa del hoyo, el del green y donde estan el agujero y el tee
	call campo_en_blanco		;857b   ; sube el campo de la memoria y lo deja listo
	ld a,(0d31ah)		;857e   ; 0xD31A el azar
	ld (0d3b2h),a		;8581   ; 0xD3B2 hacia donde va cambiando el viento
	ld (0d3b1h),a		;8584   ; 0xD3B1 el viento: rumbo y fuerza
demostracion_8587:
	call azar		;8587   ; un hoyo
	call apunta		;858a   ; izquierda y derecha giran, arriba y abajo cambian de palo, y el boton
	push af			;858d
	call borra_marcador		;858e   ; 64 x 256 puntos, azules
	pop af			;8591
	jp c,espera_a_soltar		;8592   ; hasta que no se pulse nada
	ld a,(0c0edh)		;8595   ; 0xC0ED el hoyo, de 0 a 17
	inc a			;8598
	ld (0c0edh),a		;8599   ; 0xC0ED el hoyo, de 0 a 17
	ld a,(0d31ah)		;859c   ; otro viento
	ld (0d3b2h),a		;859f   ; 0xD3B2 hacia donde va cambiando el viento
	ld (0d3b1h),a		;85a2   ; 0xD3B1 el viento: rumbo y fuerza
	call corre_al_hoyo_siguiente		;85a5   ; sube hasta el borde y entra en el que viene
	jr c,demostracion_85C0		;85a8
	ld a,(0c0edh)		;85aa   ; 0xC0ED el hoyo, de 0 a 17
	cp 012h		;85ad   ; ¿ya van los 18?
	jr c,demostracion_8587		;85af
	ld b,05ah		;85b1   ; 90 cuadros
demostracion_85B3:
	call espera_b_o_tecla		;85b3   ; pulsado: fuera
	cp 0ffh		;85b6
	jr z,demostracion_85C0		;85b8
	ld a,b			;85ba
	dec b			;85bb
	and a			;85bc
	jr nz,demostracion_85B3		;85bd
	ret			;85bf
demostracion_85C0:
	xor a			;85c0   ; es una partida
	ld (0d329h),a		;85c1   ; 0xD329 si es la demostracion
	jp espera_a_soltar		;85c4   ; hasta que no se pulse nada

; ----------------------------------------------------------------------
; ===== LO QUE HACE FALTA PARA UN HOYO =====
; ----------------------------------------------------------------------
prepara_dia:		; Todo a cero, el campo, y en el primer dia, los nombres y los palos
	call primer_palo		;85c7   ; el primero que lleva cada uno
	xor a			;85ca   ; juega el 1
	ld (0c0ddh),a		;85cb   ; 0xC0DD a quien le toca: 0 o 1
	ld (0d0adh),a		;85ce   ; 0xD0AD de quien es la ventaja
	ld (0d0b3h),a		;85d1   ; 0xD0B3 quien gano el ultimo hoyo
	ld (0c0edh),a		;85d4   ; 0xC0ED el hoyo, de 0 a 17
	ld (0c0e4h),a		;85d7   ; 0xC0E4 si se ve el green de cerca
	ld (0d328h),a		;85da   ; 0xD328 en que paso del golpe se esta
	ld (0d683h),a		;85dd   ; 0xD683 si esta pintada la bola del 1
	ld (0d684h),a		;85e0   ; 0xD684 si esta pintada la bola del 2
	ld (0d5f3h),a		;85e3   ; 0xD5F3 si esta puesta la marca del efecto
	ld (0d5f2h),a		;85e6   ; 0xD5F2 si esta puesta la bandera del 2
	ld (0c0dah),a		;85e9   ; 0xC0DA golpes del 1 en este hoyo
	ld (0c0dbh),a		;85ec   ; 0xC0DB golpes del 2 en este hoyo
	ld (0d694h),a		;85ef   ; 0xD694 si se acaba de ver el green de cerca
	ld h,a			;85f2
	ld l,a			;85f3
	ld (0d5f5h),hl		;85f4   ; 0xD5F5 lo del 1 contra el par, o sus hoyos
	ld (0d5f7h),hl		;85f7   ; 0xD5F7 lo del 2 contra el par, o sus hoyos
	inc a			;85fa
	ld (0cc76h),a		;85fb   ; 0xCC76 donde esta la bola: 1 el tee, 2 rough, 3 bunker, 4 agua, 5 fuera, 7 green, 8 dentro
	ld (0d5f9h),a		;85fe   ; 0xD5F9 donde esta la bola del 1
	ld (0d5fah),a		;8601   ; 0xD5FA donde esta la bola del 2
	call carga_hoja_del_campo		;8604   ; la de EAST o la de WEST
	ld a,(0d326h)		;8607   ; 0xD326 el dia del torneo
	and a			;860a   ; ¿el primer dia?
	ret nz			;860b
	ld a,(0d07ch)		;860c   ; 0xD07C campo: 0 EAST, 1 WEST
	push af			;860f
	ld c,004h		;8610
	ld de,0c091h		;8612   ; 0xC091 el par de los 18 hoyos, cuatro veces
prepara_dia_8615:
	ld hl,0a53dh		;8615   ; el par de cada hoyo, cuatro veces
	ld a,(0d07ch)		;8618   ; 0xD07C campo: 0 EAST, 1 WEST
	and a			;861b   ; ¿EAST?
	ld a,001h		;861c   ; WEST
	ld (0d07ch),a		;861e   ; 0xD07C campo: 0 EAST, 1 WEST
	jr z,prepara_dia_862A		;8621
	ld hl,0a585h		;8623   ; el campo contrario, en los dias pares
	xor a			;8626   ; EAST
	ld (0d07ch),a		;8627   ; 0xD07C campo: 0 EAST, 1 WEST
prepara_dia_862A:
	ld b,012h		;862a
prepara_dia_862C:
	ld a,(hl)			;862c
	ld (de),a			;862d
	inc de			;862e
	inc hl			;862f
	inc hl			;8630
	inc hl			;8631
	inc hl			;8632
	djnz prepara_dia_862C		;8633
	dec c			;8635
	jr nz,prepara_dia_8615		;8636
	pop af			;8638
	ld (0d07ch),a		;8639   ; 0xD07C campo: 0 EAST, 1 WEST
	ld a,(0d3b7h)		;863c   ; 0xD3B7 si se han escrito los nombres
	and a			;863f
	jr nz,prepara_dia_8648		;8640
	ld a,(0d07bh)		;8642   ; 0xD07B juego: 0 por golpes, 1 por hoyos, 2 a 5 torneo de 1 a 4 dias
	cp 002h		;8645   ; los nombres y los palos
	ret c			;8647
prepara_dia_8648:
	call carga_hoja_de_tablas		;8648   ; la tarjeta, la clasificacion y los nombres
	ld a,001h		;864b   ; banco 1
	call pon_banco		;864d   ; a
	xor a			;8650   ; la hoja del campo
	ld (0cc3ah),a		;8651   ; 0xCC3A de que hoja salen las casillas: 0 el campo, 1 la golfista, 2 el marcador, 3 las letras
	call 0401bh		;8654   ; b01 e_nombres: los nombres y los palos
	call carga_hoja_del_campo		;8657   ; la de EAST o la de WEST
	ld a,001h		;865a   ; banco 1
	call pon_banco		;865c   ; la pantalla de los nombres
	jp 04009h		;865f   ; reparte el torneo
primer_palo:		; El primero que lleva cada uno
	ld hl,0d5fah		;8662   ; 0xD5FA donde esta la bola del 2
	ld b,0ffh		;8665
	call primer_palo_busca		;8667   ; salta los que no lleva
	ld (0c0deh),a		;866a   ; 0xC0DE el palo del 1
	ld hl,0d60ch		;866d   ; 0xD60C los palos del 2, uno antes
	ld b,0ffh		;8670
	call primer_palo_busca		;8672   ; salta los que no lleva
	ld (0c0dfh),a		;8675   ; 0xC0DF el palo del 2
	ret			;8678
primer_palo_busca:		; Salta los que no lleva
	inc hl			;8679
	inc b			;867a
	ld a,(hl)			;867b
	and a			;867c
	jr z,primer_palo_busca		;867d   ; salta los que no lleva
	ld a,b			;867f
	ret			;8680
carga_hoyo:		; El mapa del hoyo, el del green y donde estan el agujero y el tee
	ld hl,08724h		;8681
	ld a,(0d07ch)		;8684   ; 0xD07C campo: 0 EAST, 1 WEST
	and a			;8687   ; ¿EAST?
	jr z,carga_hoyo_868D		;8688
	ld hl,0875ah		;868a
carga_hoyo_868D:
	ld a,(0c0edh)		;868d   ; 0xC0ED el hoyo, de 0 a 17
	ld c,a			;8690   ; tres bytes por hoyo
	rlca			;8691
	add a,c			;8692
	ld c,a			;8693
	ld b,000h		;8694
	add hl,bc			;8696
	ld a,(hl)			;8697
	ld (0d3b8h),a		;8698   ; 0xD3B8 la forma del green, de 1 a 6
	inc hl			;869b   ; la forma del green
	ld a,(hl)			;869c
	ld (0d687h),a		;869d   ; 0xD687 el green en el hoyo: X
	inc hl			;86a0
	ld a,(hl)			;86a1
	ld (0d688h),a		;86a2   ; 0xD688 el green en el hoyo: Y
	ld bc,0006ah		;86a5
	add hl,bc			;86a8   ; el tee, 0x6A mas alla
	ld de,0d689h		;86a9   ; 0xD689 el tee: X
	ld bc,00003h		;86ac
	ldir		;86af   ; copiado
	call azar		;86b1   ; el agujero, en uno de cuatro sitios
	ld hl,087fch		;86b4
	ld a,(0d3b8h)		;86b7   ; 0xD3B8 la forma del green, de 1 a 6
	dec a			;86ba   ; ocho bytes por forma de green
	rlca			;86bb   ; x2
	rlca			;86bc   ; x4
	rlca			;86bd   ; x8
	ld c,a			;86be
	ld b,000h		;86bf
	add hl,bc			;86c1
	ld a,(0d31ah)		;86c2   ; 0xD31A el azar
	and 003h		;86c5
	rlca			;86c7
	ld c,a			;86c8
	add hl,bc			;86c9
	ld a,(hl)			;86ca
	ld (0d685h),a		;86cb   ; 0xD685 el agujero en el green: X
	inc hl			;86ce
	ld a,(hl)			;86cf
	ld (0d686h),a		;86d0   ; 0xD686 el agujero en el green: Y
	ld bc,0002fh		;86d3
	add hl,bc			;86d6
	ld a,(0d687h)		;86d7   ; donde cae ese agujero en el hoyo
	add a,(hl)			;86da
	ld (0d68eh),a		;86db   ; 0xD68E el agujero en el hoyo: X
	inc hl			;86de
	ld a,(0d688h)		;86df   ; 0xD688 el green en el hoyo: Y
	add a,(hl)			;86e2
	ld (0d68fh),a		;86e3   ; 0xD68F el agujero en el hoyo: Y
	ld a,(0c0edh)		;86e6   ; 0xC0ED el hoyo, de 0 a 17
	ld b,a			;86e9
	ld c,006h		;86ea
	push af			;86ec
	ld a,(0d07ch)		;86ed   ; 0xD07C campo: 0 EAST, 1 WEST
	and a			;86f0   ; ¿EAST?
	jr z,carga_hoyo_86F8		;86f1
	ld a,012h		;86f3   ; 18 mas: los de WEST
	add a,b			;86f5
	ld b,a			;86f6
	inc c			;86f7
carga_hoyo_86F8:
	ld a,b			;86f8
	ld (0c0edh),a		;86f9   ; 0xC0ED el hoyo, de 0 a 17
	ld a,c			;86fc
	call pon_banco		;86fd   ; el banco 6 o el 7
	call despliega_hoyo		;8700   ; a 0xC0F6
	xor a			;8703
	ld (0d66ch),a		;8704   ; 0xD66C lo que ha corrido el campo hacia abajo
	ld a,(0c0eah)		;8707   ; 0xC0EA si el hoyo es alto (39 filas) o no (27)
	and a			;870a   ; ¿hoyo corto?
	jr z,carga_hoyo_8712		;870b
	ld a,060h		;870d
	ld (0d66ch),a		;870f   ; 0xD66C lo que ha corrido el campo hacia abajo
carga_hoyo_8712:
	ld a,006h		;8712   ; los greens estan en el 6
	call pon_banco		;8714   ; a
	call despliega_green		;8717   ; a 0xD3B9
	ld a,001h		;871a   ; banco 1
	call pon_banco		;871c   ; a
	pop af			;871f
	ld (0c0edh),a		;8720   ; 0xC0ED el hoyo, de 0 a 17
	ret			;8723

; ----------------------------------------------------------------------
; DATOS t_greens_este: Por hoyo de EAST: la forma del green, de 1 a 6, y donde
;   esta en el hoyo, X e Y
;   0x8724..0x875a  (54 bytes)
DATA_t_greens_este:
	defb 004h,050h,020h,005h,058h,028h,003h,068h,038h,001h,058h,010h,005h,050h,020h,004h	; 8724  .P .X(.h8.X..P .
	defb 020h,038h,006h,070h,020h,002h,050h,020h,003h,038h,030h,006h,030h,030h,003h,058h	; 8734   8.p .P .80.00.X
	defb 028h,002h,078h,020h,001h,050h,030h,006h,040h,028h,001h,030h,020h,004h,078h,010h	; 8744  (.x .P0.@(.0 .x.
	defb 002h,038h,030h,005h,060h,018h	; 8754

; ----------------------------------------------------------------------
; DATOS t_greens_oeste: Lo mismo, de WEST
;   0x875a..0x8790  (54 bytes)
DATA_t_greens_oeste:
	defb 002h,018h,020h,004h,010h,040h,002h,030h,030h,001h,030h,020h,003h,070h,018h,006h	; 875a  .. ..@.00.0 .p..
	defb 010h,040h,005h,058h,030h,001h,070h,018h,006h,048h,030h,005h,068h,010h,004h,060h	; 876a  .@.X0.p..H0.h..`
	defb 020h,003h,040h,010h,006h,020h,028h,002h,028h,030h,005h,028h,028h,003h,020h,018h	; 877a   .@.. (.(0.((. .
	defb 004h,060h,030h,001h,020h,018h	; 878a

; ----------------------------------------------------------------------
; DATOS t_tees_este: Donde esta el tee de cada hoyo de EAST: X, y la Y en dos
;   bytes
;   0x8790..0x87c6  (54 bytes)
DATA_t_tees_este:
	defb 020h,010h,001h,038h,0a8h,000h,060h,018h,001h,020h,018h,001h,048h,098h,000h,050h	; 8790   ..8..`.. ..H..P
	defb 018h,001h,080h,018h,001h,040h,018h,001h,070h,018h,001h,088h,018h,001h,068h,0a8h	; 87a0  .....@..p.....h.
	defb 000h,078h,018h,001h,058h,010h,001h,030h,008h,001h,020h,090h,000h,070h,018h,001h	; 87b0  .x..X..0.. ..p..
	defb 038h,018h,001h,038h,0b8h,000h	; 87c0

; ----------------------------------------------------------------------
; DATOS t_tees_oeste: Lo mismo, de WEST
;   0x87c6..0x87fc  (54 bytes)
DATA_t_tees_oeste:
	defb 028h,018h,001h,010h,018h,001h,008h,008h,001h,060h,098h,000h,068h,018h,001h,050h	; 87c6  (........`..h..P
	defb 010h,001h,060h,008h,001h,020h,080h,000h,038h,010h,001h,060h,090h,000h,060h,018h	; 87d6  ..`.. ..8..`..`.
	defb 001h,078h,018h,001h,078h,0f8h,000h,070h,000h,001h,060h,010h,001h,018h,0a0h,000h	; 87e6  .x..x..p..`.....
	defb 040h,018h,001h,088h,0b8h,000h	; 87f6

; ----------------------------------------------------------------------
; DATOS t_agujeros: Los cuatro sitios en los que puede estar el agujero, en
;   cada forma de green
;   0x87fc..0x882c  (48 bytes)
DATA_t_agujeros:
	defb 050h,068h,060h,048h,030h,050h,030h,080h,038h,048h,060h,048h,050h,070h,060h,080h	; 87fc  Ph`H0P0.8H`HPp`.
	defb 028h,080h,058h,080h,038h,048h,050h,058h,028h,038h,038h,058h,068h,030h,060h,080h	; 880c  (.X.8HPX(88Xh0`.
	defb 048h,060h,060h,080h,028h,048h,050h,038h,030h,038h,038h,088h,060h,060h,070h,070h	; 881c  H``.(HP8088.``pp

; ----------------------------------------------------------------------
; DATOS t_agujeros_en_el_hoyo: Los mismos sitios, vistos en el hoyo entero
;   0x882c..0x885c  (48 bytes)
DATA_t_agujeros_en_el_hoyo:
	defb 00ah,00bh,00ch,007h,006h,008h,006h,00eh,007h,007h,00ch,007h,00ah,00ch,00ch,00eh	; 882c  ................
	defb 005h,00eh,00bh,00eh,007h,007h,00ah,009h,005h,005h,007h,009h,00dh,004h,00ch,00eh	; 883c  ................
	defb 009h,00ah,00ch,00eh,005h,007h,00ah,005h,006h,005h,007h,00fh,00ch,00ah,00eh,00ch	; 884c  ................

; ======================================================================
; CODIGO 0x885c..0x8a6b  (527 bytes)
; ======================================================================


mensaje_del_golpe:		; Donde ha quedado, o lo que ha hecho en el hoyo
	call apunta		;885c   ; izquierda y derecha giran, arriba y abajo cambian de palo, y el boton
	ld a,(0c0e4h)		;885f   ; 0xC0E4 si se ve el green de cerca
	and a			;8862   ; ¿se ve el hoyo entero?
	ld a,(0cc76h)		;8863   ; 0xCC76 donde esta la bola: 1 el tee, 2 rough, 3 bunker, 4 agua, 5 fuera, 7 green, 8 dentro
	jp z,mensaje_del_suelo		;8866   ; FAIRWAY, ROUGH, BUNKER, WATER HAZARD u OB
	cp 008h		;8869   ; no ha acabado: el suelo
	jr nz,mensaje_en_el_green		;886b   ; ON y los golpes
	ld c,008h		;886d   ; el sonido del hoyo en uno
	ld b,000h		;886f
	ld hl,0c0dah		;8871   ; 0xC0DA golpes del 1 en este hoyo
	ld a,(0c0ddh)		;8874   ; 0xC0DD a quien le toca: 0 o 1
	and a			;8877   ; un solo golpe: HOLE IN ONE
	jr z,mensaje_del_golpe_887B		;8878
	inc hl			;887a
mensaje_del_golpe_887B:
	ld a,(hl)			;887b
	cp 001h		;887c   ; un golpe?
	jp z,mensaje_pon		;887e   ; lo escribe, espera y suena
	push af			;8881
	ld hl,0a53dh		;8882   ; los pares de EAST
	ld a,(0d07ch)		;8885   ; 0xD07C campo: 0 EAST, 1 WEST
	and a			;8888   ; ¿EAST?
	jr z,mensaje_del_golpe_888E		;8889
	ld hl,0a585h		;888b   ; los de WEST
mensaje_del_golpe_888E:
	ld a,(0c0edh)		;888e   ; 0xC0ED el hoyo, de 0 a 17
	rlca			;8891   ; x2
	rlca			;8892   ; x4
	ld e,a			;8893
	ld d,000h		;8894
	add hl,de			;8896   ; cuatro bytes por hoyo
	ld a,(hl)			;8897
	ld e,a			;8898
	pop af			;8899
	sub e			;889a   ; golpes menos par
	ld c,007h		;889b   ; el sonido del birdie
	jr c,mensaje_del_golpe_88B6		;889d
	ld b,004h		;889f   ; PAR
	jr z,mensaje_pon		;88a1   ; lo escribe, espera y suena
	inc b			;88a3
	ld c,000h		;88a4
	cp 001h		;88a6   ; par
	jr z,mensaje_pon		;88a8   ; lo escribe, espera y suena
	inc b			;88aa
	cp 002h		;88ab   ; dos por encima
	jr z,mensaje_pon		;88ad   ; lo escribe, espera y suena
	inc b			;88af
	cp 003h		;88b0   ; tres
	jr z,mensaje_pon		;88b2   ; lo escribe, espera y suena
	jr mensaje_quita		;88b4   ; y lo borra
mensaje_del_golpe_88B6:
	neg		;88b6   ; en positivo
	ld b,003h		;88b8   ; BIRDIE
	cp 001h		;88ba   ; uno por debajo
	jr z,mensaje_pon		;88bc   ; birdie
	ld c,008h		;88be   ; el sonido del eagle
	dec b			;88c0
	cp 002h		;88c1   ; eagle
	jr z,mensaje_pon		;88c3   ; lo escribe, espera y suena
	dec b			;88c5
	jr mensaje_pon		;88c6   ; albatros
mensaje_en_el_green:		; ON y los golpes
	ld a,(0d694h)		;88c8   ; 0xD694 si se acaba de ver el green de cerca
	and a			;88cb   ; ¿sin poner?
	ret nz			;88cc
	ld hl,0c0dah		;88cd   ; 0xC0DA golpes del 1 en este hoyo
	ld a,(0c0ddh)		;88d0   ; 0xC0DD a quien le toca: 0 o 1
	and a			;88d3   ; ¿juega el 1?
	jr z,mensaje_en_el_green_88D7		;88d4
	inc hl			;88d6
mensaje_en_el_green_88D7:
	ld a,(hl)			;88d7
	push af			;88d8
	ld a,008h		;88d9   ; letrero 8
	call letrero_del_golpe		;88db   ; a
	pop af			;88de
	ld hl,00e01h		;88df
	call con_scroll		;88e2   ; HL
	call pon_dos_cifras		;88e5   ; las decenas y las unidades
	jr mensaje_quita		;88e8   ; y lo borra
mensaje_del_suelo:		; FAIRWAY, ROUGH, BUNKER, WATER HAZARD u OB
	ld c,000h		;88ea
	ld b,009h		;88ec   ; FAIRWAY
	and a			;88ee
	jr z,mensaje_pon		;88ef   ; lo escribe, espera y suena
	inc b			;88f1
	cp 002h		;88f2   ; rough?
	jr z,mensaje_pon		;88f4   ; lo escribe, espera y suena
	inc b			;88f6
	cp 003h		;88f7   ; arena?
	jr z,mensaje_pon		;88f9   ; lo escribe, espera y suena
	inc b			;88fb
	cp 004h		;88fc   ; agua?
	jr z,mensaje_pon		;88fe   ; lo escribe, espera y suena
	inc b			;8900
mensaje_pon:		; Lo escribe, espera y suena
	ld a,b			;8901
	push bc			;8902
	call letrero_del_golpe		;8903   ; a
	pop bc			;8906
	ld b,03ch		;8907   ; un segundo
	call espera_b		;8909   ; b cuadros
	ld a,c			;890c
	and a			;890d
	call nz,suena		;890e   ; su musiquilla
mensaje_quita:		; Y lo borra
	ld b,080h		;8911   ; 128 cuadros
	call espera_b		;8913   ; b cuadros
	jp borra_marcador		;8916   ; 64 x 256 puntos, azules
un_golpe_mas:		; Suma un golpe al que juega
	ld hl,0c0dah		;8919   ; 0xC0DA golpes del 1 en este hoyo
	ld a,(0c0ddh)		;891c   ; 0xC0DD a quien le toca: 0 o 1
	and a			;891f   ; ¿juega el 1?
	jr z,un_golpe_mas_8923		;8920
	inc hl			;8922
un_golpe_mas_8923:
	ld a,(hl)			;8923
	inc a			;8924   ; 255 como mucho
	ret z			;8925
	ld (hl),a			;8926
	ret			;8927
pantalla_lisa:		; Todo de un color, con la raya de los lados
	call apaga		;8928   ; la pantalla
	xor a			;892b
	ld (0c0ebh),a		;892c   ; 0xC0EB la linea que se ve arriba
	ld b,a			;892f
	ld c,017h		;8930   ; R#23
	call 00047h		;8932   ; BIOS WRTVDP - Writes data in the VDP-register | WRTVDP
	ld hl,00000h		;8935
	ld bc,00100h		;8938
	exx			;893b   ; al otro juego de registros
	ld hl,00000h		;893c
	ld bc,00100h		;893f
	ld a,002h		;8942   ; azul
	call rellena		;8944   ; un rectangulo
	xor a			;8947   ; la hoja del campo
	ld (0cc3ah),a		;8948   ; 0xCC3A de que hoja salen las casillas: 0 el campo, 1 la golfista, 2 el marcador, 3 las letras
	ld a,05fh		;894b   ; la raya del borde
	ld hl,00000h		;894d
	call columna_de_casillas		;8950   ; 32 casillas hacia abajo
	ld hl,0001fh		;8953
	call columna_de_casillas		;8956   ; 32 casillas hacia abajo
	jp enciende		;8959   ; la pantalla
columna_de_casillas:		; 32 casillas hacia abajo
	ld b,020h		;895c
columna_de_casillas_895E:
	call casilla		;895e   ; a
	inc h			;8961
	djnz columna_de_casillas_895E		;8962
	ret			;8964

; ----------------------------------------------------------------------
; ===== EL VIENTO =====
; ----------------------------------------------------------------------
viento_del_hoyo:		; El rumbo y la fuerza, al azar. Mas fuerte cuanto mas alto es el nivel
	call azar		;8965   ; once vueltas
	ld b,004h		;8968
	ld a,(0c0dch)		;896a   ; 0xC0DC jugadores y nivel: el bit 0, dos jugadores; el resto, el nivel
	cp 002h		;896d   ; en AVERAGE, menos de 4
	jr c,viento_del_hoyo_8973		;896f
	ld b,00ch		;8971   ; y si no, menos de 12
viento_del_hoyo_8973:
	ld a,(0d31ah)		;8973   ; 0xD31A el azar
	and 00fh		;8976
	cp b			;8978   ; mas de lo que toca: otra vez
	jr nc,viento_del_hoyo		;8979   ; el rumbo y la fuerza, al azar. Mas fuerte cuanto mas alto es el nivel
	ld a,(0d31ah)		;897b   ; 0xD31A el azar
	ld (0d3b2h),a		;897e   ; 0xD3B2 hacia donde va cambiando el viento
	ld (0d3b1h),a		;8981   ; 0xD3B1 el viento: rumbo y fuerza
cuesta_del_green:		; Hacia donde cae el green, y cuanto
	call azar		;8984   ; once vueltas
	ld a,(0c0dch)		;8987   ; 0xC0DC jugadores y nivel: el bit 0, dos jugadores; el resto, el nivel
	cp 002h		;898a   ; ¿EXPERT o mas?
	ld a,(0d31ah)		;898c   ; 0xD31A el azar
	jr nc,cuesta_del_green_8995		;898f
	and 0f3h		;8991   ; de 0 a 3
	jr cuesta_del_green_8997		;8993   ; en AVERAGE, hasta 3
cuesta_del_green_8995:
	and 0f7h		;8995   ; de 0 a 7
cuesta_del_green_8997:
	ld (0d3b0h),a		;8997   ; 0xD3B0 la cuesta del green: hacia donde y cuanta
	and 00fh		;899a   ; sin cuesta no vale
	jr z,cuesta_del_green		;899c   ; hacia donde cae el green, y cuanto
	ret			;899e
cambia_el_viento:		; Cada 180 cuadros, si el azar cae cerca de lo que hay
	push af			;899f
	ex af,af'			;89a0   ; aparta A
	push af			;89a1
	push hl			;89a2
	push bc			;89a3
	exx			;89a4   ; cambia de registros
	push hl			;89a5
	call azar		;89a6   ; once vueltas
	ld a,(0d5f4h)		;89a9   ; 0xD5F4 cuadros hasta que cambie el viento
	and a			;89ac
	jr nz,cambia_el_viento_89FD		;89ad
	ld a,0b4h		;89af   ; tres segundos
	ld (0d5f4h),a		;89b1   ; 0xD5F4 cuadros hasta que cambie el viento
	ld a,(0d3b1h)		;89b4   ; 180 cuadros
	push af			;89b7
	ld a,(0d31ah)		;89b8   ; 0xD31A el azar
	and 0f0h		;89bb   ; el rumbo, en los cuatro bits altos
	ld b,a			;89bd
	ld a,(0d31ah)		;89be   ; 0xD31A el azar
	and 00fh		;89c1   ; y la fuerza, en los bajos
	ld c,a			;89c3
	ld a,(0d3b2h)		;89c4   ; 0xD3B2 hacia donde va cambiando el viento
	and 0f0h		;89c7   ; lo que cambia el rumbo
	sub b			;89c9
	jr nc,cambia_el_viento_89CE		;89ca
	neg		;89cc   ; en positivo
cambia_el_viento_89CE:
	cp 020h		;89ce   ; dos de dieciseis, como mucho
	jr nc,cambia_el_viento_89DB		;89d0
	ld a,(0d3b1h)		;89d2   ; 0xD3B1 el viento: rumbo y fuerza
	and 00fh		;89d5
	or b			;89d7
	ld (0d3b1h),a		;89d8   ; 0xD3B1 el viento: rumbo y fuerza
cambia_el_viento_89DB:
	ld a,(0d3b2h)		;89db   ; 0xD3B2 hacia donde va cambiando el viento
	and 00fh		;89de
	sub c			;89e0
	jr nc,cambia_el_viento_89E5		;89e1
	neg		;89e3   ; en positivo
cambia_el_viento_89E5:
	cp 004h		;89e5   ; y la fuerza, menos de 4
	ld a,(0d3b1h)		;89e7   ; 0xD3B1 el viento: rumbo y fuerza
	jr nc,cambia_el_viento_89F2		;89ea
	and 0f0h		;89ec   ; se queda con el rumbo
	or c			;89ee
	ld (0d3b1h),a		;89ef   ; 0xD3B1 el viento: rumbo y fuerza
cambia_el_viento_89F2:
	ld b,a			;89f2
	pop af			;89f3
	cp b			;89f4   ; no ha cambiado?
	ld a,002h		;89f5   ; la del marcador
	ld (0cc3ah),a		;89f7   ; 0xCC3A de que hoja salen las casillas: 0 el campo, 1 la golfista, 2 el marcador, 3 las letras
	call nz,pinta_viento_flecha		;89fa   ; cuatro casillas, segun el rumbo
cambia_el_viento_89FD:
	pop hl			;89fd
	exx			;89fe   ; cambia de registros
	pop bc			;89ff
	pop hl			;8a00
	pop af			;8a01
	ex af,af'			;8a02   ; aparta A
	pop af			;8a03
	ret			;8a04
pon_dos_cifras:		; Las decenas y las unidades
	push bc			;8a05
	push af			;8a06
	ld a,(0cc3ah)		;8a07   ; 0xCC3A de que hoja salen las casillas: 0 el campo, 1 la golfista, 2 el marcador, 3 las letras
	ld b,a			;8a0a
	ld a,002h		;8a0b   ; la del marcador
	ld (0cc3ah),a		;8a0d   ; 0xCC3A de que hoja salen las casillas: 0 el campo, 1 la golfista, 2 el marcador, 3 las letras
	pop af			;8a10
	push bc			;8a11
	push hl			;8a12
	push af			;8a13
	cp 064h		;8a14   ; caben dos cifras?
	jr c,pon_dos_cifras_8A1E		;8a16
	ld b,009h		;8a18
	ld a,0ffh		;8a1a   ; 99
	jr pon_dos_cifras_8A27		;8a1c
pon_dos_cifras_8A1E:
	ld b,000h		;8a1e   ; divide restando 10
pon_dos_cifras_8A20:
	sub 00ah		;8a20
	jr c,pon_dos_cifras_8A27		;8a22
	inc b			;8a24
	jr pon_dos_cifras_8A20		;8a25
pon_dos_cifras_8A27:
	add a,00ah		;8a27
	ld c,a			;8a29
	ld a,0e0h		;8a2a   ; la casilla del 0
	add a,b			;8a2c
	cp 0e0h		;8a2d
	jr nz,pon_dos_cifras_8A33		;8a2f
	ld a,09fh		;8a31   ; sin el cero de delante
pon_dos_cifras_8A33:
	call casilla		;8a33   ; a
	inc l			;8a36
	ld a,0e0h		;8a37   ; casilla 0xE0
	add a,c			;8a39
	call casilla		;8a3a   ; a
	pop af			;8a3d
	pop hl			;8a3e
	pop bc			;8a3f
	push af			;8a40
	ld a,b			;8a41
	ld (0cc3ah),a		;8a42   ; 0xCC3A de que hoja salen las casillas: 0 el campo, 1 la golfista, 2 el marcador, 3 las letras
	pop af			;8a45
	pop bc			;8a46
	ret			;8a47

; ----------------------------------------------------------------------
; ===== LOS LETREROS =====
; ----------------------------------------------------------------------
letrero_del_golpe:		; A: cual. ALBATROSS, EAGLE, BIRDIE...
	push af			;8a48
	ld hl,08a6bh		;8a49
	rlca			;8a4c
	ld e,a			;8a4d
	ld d,000h		;8a4e
	add hl,de			;8a50
	ld e,(hl)			;8a51
	inc hl			;8a52
	ld d,(hl)			;8a53
	ld hl,00e01h		;8a54   ; fila 14, columna 1
	call letrero		;8a57   ; DE
	pop af			;8a5a
	cp 006h		;8a5b   ; DOUBLE y TRIPLE llevan debajo BOGEY
	jr z,letrero_del_golpe_8A62		;8a5d
	cp 007h		;8a5f
	ret nz			;8a61
letrero_del_golpe_8A62:
	ld de,08abeh		;8a62
	ld hl,00f01h		;8a65   ; una linea mas abajo
	jp letrero		;8a68   ; DE

; ----------------------------------------------------------------------
; DATOS t_letreros: Donde esta cada uno de los 17
;   0x8a6b..0x8a8d  (34 bytes)
DATA_t_letreros:
	defb 08dh,08ah,09ah,08ah,0a8h,08ah,0b0h,08ah,0b8h,08ah,0beh,08ah,0c6h,08ah,0ceh,08ah	; 8a6b  ................
	defb 0d6h,08ah,0dch,08ah,0e5h,08ah,0edh,08ah,0f5h,08ah,005h,08bh,00bh,08bh,018h,08bh	; 8a7b  ................
	defb 025h,08bh	; 8a8b

; ----------------------------------------------------------------------
; DATOS x_letreros: HOLE IN ONE, ALBATROSS, EAGLE, BIRDIE, PAR, BOGEY, DOUBLE,
;   TRIPLE, ON, FAIRWAY, ROUGH, BUNKER, WATER HAZARD, OB, HOLE OUT, PLAY OFF y
;   NEXT DAY
;   0x8a8d..0x8b32  (165 bytes)
DATA_x_letreros:
	defb 048h,04fh,04ch,045h,00ah,09fh,049h,04eh,09fh,04fh,04eh,045h,0ffh,09fh,041h,04ch	; 8a8d  HOLE..IN.ONE..AL
	defb 042h,041h,00ah,09fh,09fh,054h,052h,04fh,053h,053h,0ffh,09fh,09fh,045h,041h,047h	; 8a9d  BA...TROSS...EAG
	defb 04ch,045h,0ffh,09fh,042h,049h,052h,044h,049h,045h,0ffh,09fh,09fh,050h,041h,052h	; 8aad  LE..BIRDIE...PAR
	defb 0ffh,09fh,09fh,042h,04fh,047h,045h,059h,0ffh,09fh,044h,04fh,055h,042h,04ch,045h	; 8abd  ...BOGEY..DOUBLE
	defb 0ffh,09fh,054h,052h,049h,050h,04ch,045h,0ffh,09fh,09fh,09fh,04fh,04eh,0ffh,09fh	; 8acd  ..TRIPLE....ON..
	defb 046h,041h,049h,052h,057h,041h,059h,0ffh,09fh,09fh,052h,04fh,055h,047h,048h,0ffh	; 8add  FAIRWAY...ROUGH.
	defb 09fh,042h,055h,04eh,04bh,045h,052h,0ffh,09fh,057h,041h,054h,045h,052h,00ah,09fh	; 8aed  .BUNKER..WATER..
	defb 09fh,048h,041h,05ah,041h,052h,044h,0ffh,09fh,09fh,09fh,04fh,042h,0ffh,09fh,048h	; 8afd  .HAZARD....OB..H
	defb 04fh,04ch,045h,00ah,09fh,09fh,09fh,04fh,055h,054h,0ffh,09fh,050h,04ch,041h,059h	; 8b0d  OLE....OUT..PLAY
	defb 00ah,09fh,09fh,09fh,04fh,046h,046h,0ffh,09fh,04eh,045h,058h,054h,00ah,09fh,09fh	; 8b1d  ....OFF..NEXT...
	defb 09fh,044h,041h,059h,0ffh	; 8b2d

; ----------------------------------------------------------------------
; DATOS x_wait: WAIT, mientras se cargan los dibujos
;   0x8b32..0x8b37  (5 bytes)
DATA_x_wait:
	defb 057h,041h,049h,054h,0ffh	; 8b32

; ======================================================================
; CODIGO 0x8b37..0x904e  (1303 bytes)
; ======================================================================


letrero:		; DE: el texto, hasta un FF. Un 0A baja de linea y un 9F es un blanco
	ld a,(0cc3ah)		;8b37   ; 0xCC3A de que hoja salen las casillas: 0 el campo, 1 la golfista, 2 el marcador, 3 las letras
	push af			;8b3a
	ld a,003h		;8b3b   ; la de las letras
	ld (0cc3ah),a		;8b3d   ; 0xCC3A de que hoja salen las casillas: 0 el campo, 1 la golfista, 2 el marcador, 3 las letras
	call con_scroll		;8b40   ; HL
letrero_linea:		; Apunta donde empieza la linea
	push hl			;8b43
letrero_letra:		; Una letra, o lo que mande
	ld a,(de)			;8b44
	inc de			;8b45
	cp 0ffh		;8b46   ; el final
	jr z,letrero_letra_8B5C		;8b48
	cp 00ah		;8b4a   ; otra linea
	jr z,letrero_letra_8B58		;8b4c
	cp 09fh		;8b4e   ; un blanco
	jr z,letrero_letra_8B62		;8b50
	call casilla		;8b52   ; a
	inc l			;8b55
	jr letrero_letra		;8b56   ; una letra, o lo que mande
letrero_letra_8B58:
	pop hl			;8b58
	inc h			;8b59
	jr letrero_linea		;8b5a   ; apunta donde empieza la linea
letrero_letra_8B5C:
	pop hl			;8b5c
	pop af			;8b5d   ; la hoja que habia
	ld (0cc3ah),a		;8b5e   ; 0xCC3A de que hoja salen las casillas: 0 el campo, 1 la golfista, 2 el marcador, 3 las letras
	ret			;8b61
letrero_letra_8B62:
	push af			;8b62
	ld a,002h		;8b63   ; casilla 0x02
	ld (0cc3ah),a		;8b65   ; 0xCC3A de que hoja salen las casillas: 0 el campo, 1 la golfista, 2 el marcador, 3 las letras
	pop af			;8b68
	call casilla		;8b69   ; a
	ld a,003h		;8b6c   ; la de las letras
	ld (0cc3ah),a		;8b6e   ; 0xCC3A de que hoja salen las casillas: 0 el campo, 1 la golfista, 2 el marcador, 3 las letras
	inc l			;8b71
	jr letrero_letra		;8b72   ; una letra, o lo que mande

; ----------------------------------------------------------------------
; ===== LAS BOLAS, LA MIRA Y LA BANDERA: DIBUJOS SUELTOS =====
; ----------------------------------------------------------------------
pon_bola:		; En L y H. A: lo alta que va, que la hace mas grande. Guarda antes lo que hay debajo
	push hl			;8b74
	push de			;8b75
	push bc			;8b76
	push af			;8b77
	ld b,a			;8b78
	ld a,(0c0ddh)		;8b79   ; 0xC0DD a quien le toca: 0 o 1
	and a			;8b7c   ; ¿juega el 1?
	jr z,pon_bola_8B8D		;8b7d
	ld a,(0d07bh)		;8b7f   ; 0xD07B juego: 0 por golpes, 1 por hoyos, 2 a 5 torneo de 1 a 4 dias
	and a			;8b82   ; ¿por golpes?
	jr nz,pon_bola_8B8D		;8b83
	ld a,(0c0dch)		;8b85   ; 0xC0DC jugadores y nivel: el bit 0, dos jugadores; el resto, el nivel
	bit 0,a		;8b88
	jp z,pon_bola_8C1B		;8b8a
pon_bola_8B8D:
	call con_scroll_y		;8b8d   ; lo mismo, con la Y en puntos
	ex de,hl			;8b90
	ld a,d			;8b91
	add a,01eh		;8b92   ; el corte, 30 lineas por debajo
	ld (0d09dh),a		;8b94   ; 0xD09D linea en la que se corta la pantalla
	ld a,b			;8b97
	call con_scroll_y		;8b98   ; lo mismo, con la Y en puntos
	call se_ve_la_linea		;8b9b   ; fuera de lo que se ve
	jr c,pon_bola_8C1B		;8b9e
	push af			;8ba0
	push de			;8ba1
	push hl			;8ba2
	call pon_linea_de_corte		;8ba3   ; por debajo de la bola, si cabe
	di			;8ba6
	ld a,(0f3dfh)		;8ba7   ; 0xF3DF copia de R#0
	set 4,a		;8baa   ; la interrupcion de linea
	ld (0f3dfh),a		;8bac   ; 0xF3DF copia de R#0
	ld e,000h		;8baf   ; R#0
	call escribe_reg		;8bb1   ; r#E = A
	ei			;8bb4
	ld a,001h		;8bb5   ; corta la pantalla por debajo de la bola, para que no parpadee
	ld (0dd44h),a		;8bb7   ; 0xDD44 si se corta la pantalla
	call espera_linea		;8bba   ; hasta que el haz pase por la linea del corte
	call quita_bola		;8bbd   ; quita la de antes
	pop hl			;8bc0
	ld (0cc3bh),hl		;8bc1   ; 0xCC3B X del dibujo suelto
	ld a,(0c0ddh)		;8bc4   ; 0xC0DD a quien le toca: 0 o 1
	and a			;8bc7   ; ¿juega el 1?
	jr nz,pon_bola_8BD2		;8bc8
	ld (0d32ah),hl		;8bca   ; 0xD32A donde esta pintada la bola del 1
	ld hl,00000h		;8bcd
	jr pon_bola_8BD8		;8bd0
pon_bola_8BD2:
	ld (0d692h),hl		;8bd2   ; 0xD692 donde esta pintada la bola del 2
	ld hl,00028h		;8bd5   ; el fondo de la del 2 se guarda aqui
pon_bola_8BD8:
	ld (0d330h),hl		;8bd8   ; 0xD330 donde se guarda el fondo
	ld a,068h		;8bdb   ; dibujo 0x68
	call tapa_y_dibujo		;8bdd   ; guarda lo que hay debajo y pinta encima
	ld a,(0c0ddh)		;8be0   ; 0xC0DD a quien le toca: 0 o 1
	and a			;8be3   ; y la guarda
	ld a,0ffh		;8be4
	jr nz,pon_bola_8BF4		;8be6
	ld (0d683h),a		;8be8   ; 0xD683 si esta pintada la bola del 1
	ld c,060h		;8beb   ; el dibujo de la bola del 1
	ld b,008h		;8bed   ; y donde se guarda lo que tapa
	ld de,0d32ch		;8bef   ; 0xD32C sitio de la bola del 1
	jr pon_bola_8BFE		;8bf2
pon_bola_8BF4:
	ld (0d684h),a		;8bf4   ; 0xD684 si esta pintada la bola del 2
	ld c,064h		;8bf7   ; el de la bola del 2
	ld b,010h		;8bf9
	ld de,0d32eh		;8bfb   ; 0xD32E sitio de la bola del 2
pon_bola_8BFE:
	xor a			;8bfe   ; la bola del 1 es blanca y la del 2, de otro color
	ld (0d331h),a		;8bff   ; 0xD331 donde se guarda el fondo, el byte alto
	ld a,b			;8c02
	ld (0d330h),a		;8c03   ; 0xD330 donde se guarda el fondo
	pop hl			;8c06
	ld (0cc3bh),hl		;8c07   ; 0xCC3B X del dibujo suelto
	ld a,l			;8c0a
	ld (de),a			;8c0b
	inc de			;8c0c
	ld a,h			;8c0d
	ld (de),a			;8c0e
	pop af			;8c0f
	and a			;8c10
	jr z,pon_bola_8C17		;8c11
pon_bola_8C13:
	inc c			;8c13
	dec a			;8c14
	jr nz,pon_bola_8C13		;8c15
pon_bola_8C17:
	ld a,c			;8c17
	call tapa_y_dibujo		;8c18   ; guarda lo que hay debajo y pinta encima
pon_bola_8C1B:
	xor a			;8c1b   ; sin corte
	ld (0dd44h),a		;8c1c   ; 0xDD44 si se corta la pantalla
	ld a,(0f3dfh)		;8c1f   ; 0xF3DF copia de R#0
	res 4,a		;8c22   ; ya no: la interrupcion de linea
	ld (0f3dfh),a		;8c24   ; 0xF3DF copia de R#0
	ld e,000h		;8c27   ; R#0
	call escribe_reg		;8c29   ; r#E = A
	pop af			;8c2c
	pop bc			;8c2d
	pop de			;8c2e
	pop hl			;8c2f
	ret			;8c30
quita_bola:		; Devuelve lo que habia debajo
	ld de,0d32ch		;8c31   ; 0xD32C sitio de la bola del 1
	ld a,(0c0ddh)		;8c34   ; 0xC0DD a quien le toca: 0 o 1
	and a			;8c37   ; ¿juega el 1?
	jr nz,quita_bola_8C47		;8c38
	ld a,(0d683h)		;8c3a   ; 0xD683 si esta pintada la bola del 1
	and a			;8c3d   ; ¿sin poner?
	ret z			;8c3e
	xor a			;8c3f   ; sin poner
	ld (0d683h),a		;8c40   ; 0xD683 si esta pintada la bola del 1
	ld b,008h		;8c43
	jr quita_bola_ya		;8c45   ; la del que se diga
quita_bola_8C47:
	ld a,(0d07bh)		;8c47   ; 0xD07B juego: 0 por golpes, 1 por hoyos, 2 a 5 torneo de 1 a 4 dias
	and a			;8c4a   ; ¿por golpes?
	jr nz,quita_bola_8C53		;8c4b
	ld a,(0c0dch)		;8c4d   ; 0xC0DC jugadores y nivel: el bit 0, dos jugadores; el resto, el nivel
	bit 0,a		;8c50   ; sin segundo jugador no hay nada que quitar
	ret z			;8c52
quita_bola_8C53:
	ld a,(0d684h)		;8c53   ; 0xD684 si esta pintada la bola del 2
	and a			;8c56   ; ¿sin poner?
	ret z			;8c57
	xor a			;8c58   ; sin poner
	ld (0d684h),a		;8c59   ; 0xD684 si esta pintada la bola del 2
	ld b,010h		;8c5c
	inc de			;8c5e
	inc de			;8c5f
quita_bola_ya:		; La del que se diga
	xor a			;8c60
	ld (0d331h),a		;8c61   ; 0xD331 donde se guarda el fondo, el byte alto
	ld a,b			;8c64
	ld (0d330h),a		;8c65   ; 0xD330 donde se guarda el fondo
	ld a,(de)			;8c68
	ld (0cc3bh),a		;8c69   ; 0xCC3B X del dibujo suelto
	inc de			;8c6c
	ld a,(de)			;8c6d
	ld (0cc3ch),a		;8c6e   ; 0xCC3C Y del dibujo suelto
	call devuelve_fondo		;8c71   ; los 8 x 8 puntos, a su sitio
	xor a			;8c74
	ld (0d331h),a		;8c75   ; 0xD331 donde se guarda el fondo, el byte alto
	ld a,(0c0ddh)		;8c78   ; 0xC0DD a quien le toca: 0 o 1
	and a			;8c7b   ; ¿juega el 1?
	jr nz,quita_bola_del_2		;8c7c   ; su fondo esta aparte
	ld (0d330h),a		;8c7e   ; 0xD330 donde se guarda el fondo
	ld a,(0d32ah)		;8c81   ; 0xD32A donde esta pintada la bola del 1
	ld (0cc3bh),a		;8c84   ; 0xCC3B X del dibujo suelto
	ld a,(0d32bh)		;8c87
	ld (0cc3ch),a		;8c8a   ; 0xCC3C Y del dibujo suelto
	jp devuelve_fondo		;8c8d   ; los 8 x 8 puntos, a su sitio
quita_bola_del_2:		; Su fondo esta aparte
	ld a,028h		;8c90
	ld (0d330h),a		;8c92   ; 0xD330 donde se guarda el fondo
	ld a,(0d692h)		;8c95   ; 0xD692 donde esta pintada la bola del 2
	ld (0cc3bh),a		;8c98   ; 0xCC3B X del dibujo suelto
	ld a,(0d693h)		;8c9b   ; 0xD693 donde esta pintada la bola del 2
	ld (0cc3ch),a		;8c9e   ; 0xCC3C Y del dibujo suelto
	jp devuelve_fondo		;8ca1   ; los 8 x 8 puntos, a su sitio
pon_mira:		; Guarda el fondo y la pinta
	call con_scroll_y		;8ca4   ; lo mismo, con la Y en puntos
	call quita_mira		;8ca7   ; devuelve lo que habia debajo
	push hl			;8caa
	ld hl,00018h		;8cab   ; su fondo, en la columna 24
	ld (0d330h),hl		;8cae   ; 0xD330 donde se guarda el fondo
	pop hl			;8cb1
	ld (0d3b3h),hl		;8cb2   ; 0xD3B3 donde esta pintada la mira
	ld (0cc3bh),hl		;8cb5   ; 0xCC3B X del dibujo suelto
	ld a,06dh		;8cb8   ; el dibujo de la mira
	ld (0d5f1h),a		;8cba   ; 0xD5F1 si esta puesta la mira
	jp tapa_y_dibujo		;8cbd   ; guarda lo que hay debajo y pinta encima
quita_mira:		; Devuelve lo que habia debajo
	ld a,(0d5f1h)		;8cc0   ; 0xD5F1 si esta puesta la mira
	and a			;8cc3   ; ¿sin poner?
	ret z			;8cc4
	xor a			;8cc5   ; sin poner
	ld (0d5f1h),a		;8cc6   ; 0xD5F1 si esta puesta la mira
	push hl			;8cc9
	ld hl,00018h		;8cca
	ld (0d330h),hl		;8ccd   ; 0xD330 donde se guarda el fondo
	ld hl,(0d3b3h)		;8cd0   ; 0xD3B3 donde esta pintada la mira
	ld (0cc3bh),hl		;8cd3   ; 0xCC3B X del dibujo suelto
	call devuelve_fondo		;8cd6   ; los 8 x 8 puntos, a su sitio
	pop hl			;8cd9
	ret			;8cda
pon_flecha:		; Hacia donde se apunta
	call con_scroll_y		;8cdb   ; lo mismo, con la Y en puntos
	call quita_flecha		;8cde   ; devuelve lo que habia debajo
	push hl			;8ce1
	ld hl,00020h		;8ce2   ; su fondo, en la 32
	ld (0d330h),hl		;8ce5   ; 0xD330 donde se guarda el fondo
	pop hl			;8ce8
	ld (0d680h),hl		;8ce9   ; 0xD680 donde esta pintada la marca
	ld (0cc3bh),hl		;8cec   ; 0xCC3B X del dibujo suelto
	ld a,06ch		;8cef   ; el dibujo de la flecha
	ld (0d5f2h),a		;8cf1   ; 0xD5F2 si esta puesta la bandera del 2
	jp tapa_y_dibujo		;8cf4   ; guarda lo que hay debajo y pinta encima
quita_flecha:		; Devuelve lo que habia debajo
	ld a,(0d5f2h)		;8cf7   ; 0xD5F2 si esta puesta la bandera del 2
	and a			;8cfa   ; ¿sin poner?
	ret z			;8cfb
	xor a			;8cfc   ; sin poner
	ld (0d5f2h),a		;8cfd   ; 0xD5F2 si esta puesta la bandera del 2
	push hl			;8d00
	ld hl,00020h		;8d01
	ld (0d330h),hl		;8d04   ; 0xD330 donde se guarda el fondo
	ld hl,(0d680h)		;8d07   ; 0xD680 donde esta pintada la marca
	ld (0cc3bh),hl		;8d0a   ; 0xCC3B X del dibujo suelto
	call devuelve_fondo		;8d0d   ; los 8 x 8 puntos, a su sitio
	pop hl			;8d10
	ret			;8d11
pon_efecto:		; La marca de donde se golpea la bola
	call con_scroll_y		;8d12   ; lo mismo, con la Y en puntos
	call quita_efecto		;8d15   ; devuelve lo que habia debajo
	push hl			;8d18
	ld hl,00018h		;8d19
	ld (0d330h),hl		;8d1c   ; 0xD330 donde se guarda el fondo
	pop hl			;8d1f
	ld (0d3b3h),hl		;8d20   ; 0xD3B3 donde esta pintada la mira
	ld (0cc3bh),hl		;8d23   ; 0xCC3B X del dibujo suelto
	ld a,069h		;8d26   ; la marca roja
	ld (0d5f3h),a		;8d28   ; 0xD5F3 si esta puesta la marca del efecto
	jp tapa_y_dibujo		;8d2b   ; guarda lo que hay debajo y pinta encima
quita_efecto:		; Devuelve lo que habia debajo
	ld a,(0d5f3h)		;8d2e   ; 0xD5F3 si esta puesta la marca del efecto
	and a			;8d31   ; ¿sin poner?
	ret z			;8d32
	xor a			;8d33   ; sin poner
	ld (0d5f3h),a		;8d34   ; 0xD5F3 si esta puesta la marca del efecto
	push hl			;8d37
	ld hl,00018h		;8d38
	ld (0d330h),hl		;8d3b   ; 0xD330 donde se guarda el fondo
	ld hl,(0d3b3h)		;8d3e   ; 0xD3B3 donde esta pintada la mira
	ld (0cc3bh),hl		;8d41   ; 0xCC3B X del dibujo suelto
	call devuelve_fondo		;8d44   ; los 8 x 8 puntos, a su sitio
	pop hl			;8d47
	ret			;8d48
pon_bandera:		; La del agujero, en el hoyo o en el green
	ld a,(0d329h)		;8d49   ; 0xD329 si es la demostracion
	and a			;8d4c   ; ¿es una partida?
	ret nz			;8d4d
	ld a,(0c0e4h)		;8d4e   ; 0xC0E4 si se ve el green de cerca
	and a			;8d51   ; ¿se ve el hoyo entero?
	jr z,pon_bandera_en_el_hoyo		;8d52   ; el palo y la tela
	ld a,(0d685h)		;8d54   ; 0xD685 el agujero en el green: X
	add a,050h		;8d57   ; el campo empieza en la columna 80
	ld l,a			;8d59
	ld a,(0d686h)		;8d5a   ; 0xD686 el agujero en el green: Y
	ld h,a			;8d5d
	call con_scroll_y		;8d5e   ; lo mismo, con la Y en puntos
	ld (0cc3bh),hl		;8d61   ; en el green es solo el agujero
	ld a,05fh		;8d64   ; el agujero
	jp dibujo		;8d66   ; una casilla en cualquier punto, calando
pon_bandera_en_el_hoyo:		; El palo y la tela
	ld a,(0d68eh)		;8d69   ; 0xD68E el agujero en el hoyo: X
	add a,050h		;8d6c
	ld l,a			;8d6e
	ld a,(0d68fh)		;8d6f   ; 0xD68F el agujero en el hoyo: Y
	sub 008h		;8d72   ; la bandera va ocho puntos por encima
	ld h,a			;8d74
	call se_ha_corrido		;8d75   ; acarreo si esa linea ya no se ve
	ret c			;8d78
	ld a,(0d66ch)		;8d79   ; 0xD66C lo que ha corrido el campo hacia abajo
	ld b,a			;8d7c
	ld a,h			;8d7d
	add a,008h		;8d7e
	sub b			;8d80   ; menos lo que ha corrido
	ld h,a			;8d81
	call con_scroll_y		;8d82   ; lo mismo, con la Y en puntos
	ld (0cc3bh),hl		;8d85   ; 0xCC3B X del dibujo suelto
	ld a,06bh		;8d88   ; dibujo 0x6B
	call dibujo		;8d8a   ; una casilla en cualquier punto, calando
	ld a,(0d68fh)		;8d8d   ; 0xD68F el agujero en el hoyo: Y
	sub 008h		;8d90
	ld h,a			;8d92
	ld a,(0d66ch)		;8d93   ; 0xD66C lo que ha corrido el campo hacia abajo
	ld b,a			;8d96
	ld a,h			;8d97
	sub b			;8d98
	ld h,a			;8d99
	call con_scroll_y		;8d9a   ; lo mismo, con la Y en puntos
	ld (0cc3bh),hl		;8d9d   ; 0xCC3B X del dibujo suelto
	ld a,06ah		;8da0   ; el palo, debajo de la tela
	jp dibujo		;8da2   ; una casilla en cualquier punto, calando
se_ve_la_linea:		; Acarreo si la Y de H esta fuera de lo que se ve
	push af			;8da5
	ld a,(0c0ebh)		;8da6   ; 0xC0EB la linea que se ve arriba
	cp 02ch		;8da9   ; 44 lineas no se ven
	jr nc,se_ve_la_linea_8DB7		;8dab
	cp h			;8dad
	jr nc,se_ve_la_linea_8DC1		;8dae
	add a,0d4h		;8db0   ; 212 lineas mas abajo
	cp h			;8db2
	jr c,se_ve_la_linea_8DC1		;8db3
	jr se_ve_la_linea_8DC4		;8db5
se_ve_la_linea_8DB7:
	add a,0d4h		;8db7
	cp h			;8db9
	jr nc,se_ve_la_linea_8DC4		;8dba
	add a,02bh		;8dbc
	cp h			;8dbe
	jr c,se_ve_la_linea_8DC4		;8dbf
se_ve_la_linea_8DC1:
	pop af			;8dc1
	scf			;8dc2   ; no se ve
	ret			;8dc3
se_ve_la_linea_8DC4:
	pop af			;8dc4
	and a			;8dc5
	ret			;8dc6
se_ha_corrido:		; Acarreo si esa linea ya no se ve
	ld a,(0d66ch)		;8dc7   ; 0xD66C lo que ha corrido el campo hacia abajo
	and a			;8dca
	ret z			;8dcb
	cp h			;8dcc
	ccf			;8dcd
	ret			;8dce

; ----------------------------------------------------------------------
; ===== LA BARRA DE FUERZA DEL ORDENADOR =====
; ----------------------------------------------------------------------
barra_del_ordenador:		; Sube y baja unas cuantas veces y para donde ha decidido
	ld a,001h		;8dcf   ; apuntar
	ld (0d328h),a		;8dd1   ; 0xD328 en que paso del golpe se esta
	call apunta		;8dd4   ; izquierda y derecha giran, arriba y abajo cambian de palo, y el boton
	ld a,(0d31ah)		;8dd7   ; 0xD31A el azar
	and 003h		;8dda
	inc a			;8ddc
	ld (0dba5h),a		;8ddd   ; de una a cuatro veces
	xor a			;8de0   ; sigue
	ld (0d67eh),a		;8de1   ; 0xD67E si se ha vuelto atras
	ld hl,00010h		;8de4   ; la barra empieza en la columna 16
	exx			;8de7   ; al otro juego de registros
	ld hl,00068h		;8de8   ; y en la fila 0x68
	ld a,(0c0ebh)		;8deb   ; 0xC0EB la linea que se ve arriba
	ld c,a			;8dee
	ld b,000h		;8def
	add hl,bc			;8df1
	push hl			;8df2
	ld bc,00100h		;8df3
	and a			;8df6
	sbc hl,bc		;8df7
	pop hl			;8df9
	jr c,barra_del_ordenador_8DFE		;8dfa
	sbc hl,bc		;8dfc
barra_del_ordenador_8DFE:
	exx			;8dfe   ; cambia de registros
	ex af,af'			;8dff   ; aparta A
	ld a,050h		;8e00   ; PSET
	ex af,af'			;8e02   ; aparta A
barra_del_ordenador_8E03:
	ld b,030h		;8e03   ; 48 puntos
	xor a			;8e05
	ld (0c0e1h),a		;8e06   ; 0xC0E1 la potencia, de 0 a 47
barra_sube:		; De vacia a llena
	push bc			;8e09
	ld de,0a37ch		;8e0a   ; siete puntos llenos
	call trozo_de_barra		;8e0d   ; siete rayitas, una debajo de otra
	inc hl			;8e10
	ld a,(0c0e1h)		;8e11   ; 0xC0E1 la potencia, de 0 a 47
	inc a			;8e14
	ld (0c0e1h),a		;8e15   ; 0xC0E1 la potencia, de 0 a 47
	ld c,a			;8e18
	ld a,(0dba5h)		;8e19   ; 0xDBA5 veces que baila la barra del ordenador
	and a			;8e1c
	jr nz,barra_sube_8E25		;8e1d
	ld a,(0db92h)		;8e1f   ; 0xDB92 la potencia que prueba
	cp c			;8e22   ; aqui es
	jr z,barra_parada		;8e23   ; ya esta en su sitio
barra_sube_8E25:
	pop bc			;8e25
	call espera_de_barra		;8e26   ; mas corta cuanto mas alto es el nivel
	djnz barra_sube		;8e29   ; de vacia a llena
	dec hl			;8e2b
	ld a,(0dba5h)		;8e2c   ; 0xDBA5 veces que baila la barra del ordenador
	dec a			;8e2f
	ld (0dba5h),a		;8e30   ; 0xDBA5 veces que baila la barra del ordenador
	ld b,030h		;8e33
	ld a,030h		;8e35
	ld (0c0e1h),a		;8e37   ; 0xC0E1 la potencia, de 0 a 47
barra_baja:		; Y de llena a vacia
	push bc			;8e3a
	ld de,0a383h		;8e3b   ; y siete vacios
	call trozo_de_barra		;8e3e   ; siete rayitas, una debajo de otra
	dec hl			;8e41
	ld a,(0c0e1h)		;8e42   ; 0xC0E1 la potencia, de 0 a 47
	dec a			;8e45
	ld (0c0e1h),a		;8e46   ; 0xC0E1 la potencia, de 0 a 47
	ld c,a			;8e49
	ld a,(0dba5h)		;8e4a   ; 0xDBA5 veces que baila la barra del ordenador
	and a			;8e4d
	jr nz,barra_baja_8E56		;8e4e
	ld a,(0db92h)		;8e50   ; 0xDB92 la potencia que prueba
	cp c			;8e53
	jr z,barra_parada		;8e54   ; ya esta en su sitio
barra_baja_8E56:
	pop bc			;8e56
	call espera_de_barra		;8e57   ; mas corta cuanto mas alto es el nivel
	djnz barra_baja		;8e5a   ; y de llena a vacia
	inc hl			;8e5c
	ld a,(0dba5h)		;8e5d   ; 0xDBA5 veces que baila la barra del ordenador
	dec a			;8e60
	ld (0dba5h),a		;8e61   ; 0xDBA5 veces que baila la barra del ordenador
	jr barra_del_ordenador_8E03		;8e64
barra_parada:		; Ya esta en su sitio
	pop bc			;8e66
	jp elige_efecto		;8e67   ; una marca que va y viene por la bola

; ----------------------------------------------------------------------
; ===== LAS TABLAS DE RESULTADOS =====
; ----------------------------------------------------------------------
ensena_resultados:		; La tarjeta, y en un torneo la clasificacion
	call carga_hoja_de_tablas		;8e6a   ; la tarjeta, la clasificacion y los nombres
	call espera_a_soltar		;8e6d   ; hasta que no se pulse nada
	xor a			;8e70
	ld (0c0ebh),a		;8e71   ; 0xC0EB la linea que se ve arriba
	ld (0cc3ah),a		;8e74   ; 0xCC3A de que hoja salen las casillas: 0 el campo, 1 la golfista, 2 el marcador, 3 las letras
	ld b,a			;8e77
	ld c,017h		;8e78
	call 00047h		;8e7a   ; BIOS WRTVDP - Writes data in the VDP-register | WRTVDP
	ld a,(0d326h)		;8e7d   ; 0xD326 el dia del torneo
	ld (0c000h),a		;8e80   ; 0xC000 que dia ensena la tabla
	ld a,001h		;8e83   ; banco 1
	call pon_banco		;8e85   ; a
ensena_resultados_8E88:
	call 04000h		;8e88   ; la tarjeta del dia
resultados_espera:		; Hasta que se pulse
	call mando		;8e8b   ; a
	cp 0ffh		;8e8e   ; ¿el boton?
	jr z,resultados_otro_dia		;8e90   ; cualquier direccion ensena el dia de antes
	cp 0feh		;8e92   ; ¿GRAPH o el boton B?
	jr nz,resultados_espera		;8e94   ; hasta que se pulse
	call espera_a_soltar		;8e96   ; hasta que no se pulse nada
	ld a,(0d07bh)		;8e99   ; el boton, y no es torneo: fuera
	cp 002h		;8e9c   ; ¿un torneo?
	jr nc,resultados_torneo		;8e9e   ; ahora, la clasificacion
	ret			;8ea0
resultados_otro_dia:		; Cualquier direccion ensena el dia de antes
	ld a,(0d07bh)		;8ea1   ; 0xD07B juego: 0 por golpes, 1 por hoyos, 2 a 5 torneo de 1 a 4 dias
	cp 003h		;8ea4   ; ¿un torneo de dos dias o mas?
	jr c,resultados_espera		;8ea6   ; hasta que se pulse
	ld a,(0c000h)		;8ea8   ; 0xC000 que dia ensena la tabla
	and a			;8eab   ; ¿el primer dia?
	jr z,resultados_espera		;8eac   ; hasta que se pulse
	dec a			;8eae
	ld (0c000h),a		;8eaf   ; 0xC000 que dia ensena la tabla
	jr ensena_resultados_8E88		;8eb2
resultados_torneo:		; Ahora, la clasificacion
	ld a,(0d327h)		;8eb4   ; 0xD327 en el desempate
	and a			;8eb7   ; ¿no hay desempate?
	ret nz			;8eb8
	ld a,(0d326h)		;8eb9   ; 0xD326 el dia del torneo
	ld (0c000h),a		;8ebc   ; 0xC000 que dia ensena la tabla
	call 04006h		;8ebf   ; la clasificacion
	ld a,007h		;8ec2   ; centrada en el 1
resultados_torneo_8EC4:
	call 0400ch		;8ec4   ; b01 e_clasificacion_mueve: a
	call resultados_tecla		;8ec7   ; arriba o abajo corren la lista
	jr nc,resultados_torneo_8EC4		;8eca
	call espera_a_soltar		;8ecc   ; hasta que no se pulse nada
	ld a,(0c0dch)		;8ecf   ; 0xC0DC jugadores y nivel: el bit 0, dos jugadores; el resto, el nivel
	rrca			;8ed2   ; acarreo si juegan dos
	ret nc			;8ed3
	ld a,003h		;8ed4   ; y luego en el 2
resultados_torneo_8ED6:
	call 0400ch		;8ed6   ; b01 e_clasificacion_mueve: a
	call resultados_tecla		;8ed9   ; arriba o abajo corren la lista
	jr nc,resultados_torneo_8ED6		;8edc
	jp espera_a_soltar		;8ede   ; hasta que no se pulse nada
resultados_tecla:		; Arriba o abajo corren la lista
	call mando		;8ee1   ; a
	jr z,resultados_tecla		;8ee4   ; arriba o abajo corren la lista
	cp 001h		;8ee6   ; ¿arriba?
	ret z			;8ee8
	cp 005h		;8ee9   ; ¿abajo?
	ret z			;8eeb
	cp 0feh		;8eec   ; ¿GRAPH o el boton B?
	scf			;8eee   ; se sale
	jr nz,resultados_tecla		;8eef   ; arriba o abajo corren la lista
	ret			;8ef1

; ----------------------------------------------------------------------
; ===== LOS MAPAS Y LOS DIBUJOS, COMPRIMIDOS =====
; ----------------------------------------------------------------------
despliega_hoyo:		; A 0xC0F6
	ld de,0905ah		;8ef2
	ld a,(0c0edh)		;8ef5   ; 0xC0ED el hoyo, de 0 a 17
	call busca_mapa		;8ef8   ; HL = el puntero de la tabla DE
	ld a,(0c0edh)		;8efb   ; 0xC0ED el hoyo, de 0 a 17
	ld e,a			;8efe
	ld d,000h		;8eff
	ld hl,090a2h		;8f01
	add hl,de			;8f04
	xor a			;8f05   ; hoyo corto
	ld (0c0eah),a		;8f06   ; 0xC0EA si el hoyo es alto (39 filas) o no (27)
	ld a,(hl)			;8f09
	ld (0db85h),a		;8f0a   ; 0xDB85 filas que faltan
	cp 027h		;8f0d   ; 39 filas en vez de 27
	jr nz,despliega_hoyo_8F16		;8f0f
	ld a,001h		;8f11   ; hoyo alto
	ld (0c0eah),a		;8f13   ; 0xC0EA si el hoyo es alto (39 filas) o no (27)
despliega_hoyo_8F16:
	ld hl,0c0f6h		;8f16   ; 0xC0F6 el mapa del hoyo, en filas de 21
	ld (0db83h),hl		;8f19   ; 0xDB83 adonde va
	jp despliega		;8f1c   ; 21 bytes por fila. BE n v
busca_mapa:		; HL = el puntero de la tabla DE
	ld l,a			;8f1f
	ld h,000h		;8f20
	add hl,hl			;8f22
	add hl,de			;8f23
	ld a,(hl)			;8f24
	ld (0db81h),a		;8f25   ; 0xDB81 de donde se lee
	inc hl			;8f28
	ld a,(hl)			;8f29
	ld (0db82h),a		;8f2a   ; 0xDB82 de donde se lee
	ret			;8f2d
despliega_green:		; A 0xD3B9
	ld de,0904eh		;8f2e
	ld a,(0d3b8h)		;8f31   ; 0xD3B8 la forma del green, de 1 a 6
	dec a			;8f34
	call busca_mapa		;8f35   ; HL = el puntero de la tabla DE
	ld hl,0d3b9h		;8f38   ; 0xD3B9 el mapa del green, de cerca
	ld (0db83h),hl		;8f3b   ; 0xDB83 adonde va
	ld a,01bh		;8f3e   ; 27 filas
	ld (0db85h),a		;8f40   ; 0xDB85 filas que faltan
	jp despliega		;8f43   ; 21 bytes por fila. BE n v
despliega:		; 21 bytes por fila. BE n v: n veces v. AF a BD: de 2 a 16 veces el 0. BF: el que sigue, tal cual. Y todo, en xor con la fila de arriba
	ld a,015h		;8f46   ; 21 bytes por fila
	ld (0db80h),a		;8f48   ; 0xDB80 ancho de la fila
	xor a			;8f4b
	ld (0db86h),a		;8f4c   ; 0xDB86 si se salta media linea
despliega_empieza:		; Con la fila de arriba a cero
	call borra_fila_de_antes		;8f4f   ; 128 ceros
	call apunta_las_dos		;8f52   ; la que se lee, y donde se escribe
despliega_otro:		; Un byte del guion
	call byte_del_guion		;8f55   ; el siguiente
	cp 0beh		;8f58   ; tantas veces el que sigue?
	jr z,despliega_repite		;8f5a   ; tantas veces el que sigue
	cp 0afh		;8f5c   ; menos de AF: el byte, tal cual
	jr c,despliega_otro_8F64		;8f5e
	cp 0beh		;8f60
	jr c,despliega_ceros		;8f62   ; el que sigue, tal cual
despliega_otro_8F64:
	cp 0bfh		;8f64   ; tal cual el que sigue
	call z,byte_del_guion		;8f66   ; el siguiente
	call pon_en_xor		;8f69   ; con el de arriba
	jr z,despliega_ceros_8F98		;8f6c
	jp despliega_otro		;8f6e   ; un byte del guion
despliega_repite:		; Tantas veces el que sigue
	call byte_del_guion		;8f71   ; el siguiente
	ld b,a			;8f74
	call byte_del_guion		;8f75   ; el siguiente
despliega_repite_8F78:
	push bc			;8f78
	push af			;8f79
	call pon_en_xor		;8f7a   ; con el de arriba
	jr z,despliega_ceros_8F96		;8f7d
	pop af			;8f7f
	pop bc			;8f80
	djnz despliega_repite_8F78		;8f81
	jp despliega_otro		;8f83   ; un byte del guion
despliega_ceros:		; De 2 a 16 ceros: lo mismo que arriba
	sub 0adh		;8f86   ; cuantos ceros
	ld b,a			;8f88
despliega_ceros_8F89:
	push bc			;8f89
	xor a			;8f8a
	call pon_en_xor		;8f8b   ; con el de arriba
	jr z,despliega_ceros_8F97		;8f8e
	pop bc			;8f90
	djnz despliega_ceros_8F89		;8f91
	jp despliega_otro		;8f93   ; un byte del guion
despliega_ceros_8F96:
	pop af			;8f96
despliega_ceros_8F97:
	pop bc			;8f97
despliega_ceros_8F98:
	ret			;8f98
byte_del_guion:		; El siguiente
	ld a,(de)			;8f99
	inc de			;8f9a
	ret			;8f9b
pon_en_xor:		; Con el de arriba
	ld hl,0db80h		;8f9c   ; 0xDB80 ancho de la fila
	ld b,(hl)			;8f9f
	exx			;8fa0   ; cambia de registros
	xor (hl)			;8fa1
	ld (hl),a			;8fa2
	ld (de),a			;8fa3
	inc de			;8fa4
	inc hl			;8fa5
	inc b			;8fa6   ; fin de la fila
	ld a,b			;8fa7
	exx			;8fa8   ; cambia de registros
	cp b			;8fa9   ; fin de la fila?
	ret c			;8faa
	exx			;8fab   ; cambia de registros
	ld a,(0db86h)		;8fac   ; 0xDB86 si se salta media linea
	and a			;8faf
	jr z,pon_en_xor_8FB7		;8fb0
	ld hl,00080h		;8fb2
	add hl,de			;8fb5   ; en las hojas, salta media linea
	ex de,hl			;8fb6
pon_en_xor_8FB7:
	ld b,000h		;8fb7
	ld hl,0db00h		;8fb9   ; 0xDB00 la fila de antes, para el xor
	exx			;8fbc   ; cambia de registros
	ld a,(0db85h)		;8fbd   ; 0xDB85 filas que faltan
	dec a			;8fc0
	ld (0db85h),a		;8fc1   ; 0xDB85 filas que faltan
	ret nz			;8fc4
	xor a			;8fc5
	ret			;8fc6
abre_hoja:		; A: cual
	push af			;8fc7
	call borra_fila_de_antes		;8fc8   ; 128 ceros
	pop af			;8fcb
	ld l,a			;8fcc
	ld h,000h		;8fcd
	add hl,hl			;8fcf
	ld de,090c6h		;8fd0
	add hl,de			;8fd3
	ld a,(hl)			;8fd4
	ld (0db87h),a		;8fd5   ; 0xDB87 por donde va la hoja
	inc hl			;8fd8
	ld a,(hl)			;8fd9
	ld (0db88h),a		;8fda   ; 0xDB88 por donde va la hoja
	xor a			;8fdd
	ld (0db89h),a		;8fde   ; 0xDB89 que trozo de la hoja
trozo_de_hoja:		; Una fila de 32 casillas. Acarreo cuando acaba
	ld hl,(0db87h)		;8fe1   ; 0xDB87 por donde va la hoja
	ld (0db81h),hl		;8fe4   ; 0xDB81 de donde se lee
	call trozo_de_hoja_ya		;8fe7   ; primero las ocho lineas de los puntos pares y luego las de los impares
	ld hl,(0db81h)		;8fea   ; 0xDB81 de donde se lee
	ld (0db87h),hl		;8fed   ; 0xDB87 por donde va la hoja
	ld a,(0db89h)		;8ff0   ; 0xDB89 que trozo de la hoja
	inc a			;8ff3   ; ocho filas
	cp 008h		;8ff4   ; ya van ocho trozos?
	jr nz,trozo_de_hoja_8FFF		;8ff6
	ld a,0ffh		;8ff8
	ld (0db89h),a		;8ffa   ; 0xDB89 que trozo de la hoja
	scf			;8ffd   ; se acabo la hoja
	ret			;8ffe
trozo_de_hoja_8FFF:
	ld (0db89h),a		;8fff   ; 0xDB89 que trozo de la hoja
	and a			;9002
	ret			;9003
trozo_de_hoja_ya:		; Primero las ocho lineas de los puntos pares y luego las de los impares
	ld a,080h		;9004   ; 128 bytes por fila
	ld (0db80h),a		;9006   ; 0xDB80 ancho de la fila
	ld a,008h		;9009
	ld (0db85h),a		;900b   ; 0xDB85 filas que faltan
	ld a,001h		;900e   ; salta de media en media linea
	ld (0db86h),a		;9010   ; 0xDB86 si se salta media linea
	ld hl,0c43ah		;9013   ; 0xC43A donde se despliega una pantalla o un dibujo
	ld (0db83h),hl		;9016   ; 0xDB83 adonde va
	call despliega_empieza		;9019   ; con la fila de arriba a cero
	ex de,hl			;901c
	ld (0db81h),hl		;901d   ; 0xDB81 de donde se lee
	ld hl,0c4bah		;9020   ; la otra mitad
	ld (0db83h),hl		;9023   ; 0xDB83 adonde va
	ld a,008h		;9026
	ld (0db85h),a		;9028   ; 0xDB85 filas que faltan
	call despliega_empieza		;902b   ; con la fila de arriba a cero
	ex de,hl			;902e
	ld (0db81h),hl		;902f   ; 0xDB81 de donde se lee
	ret			;9032
borra_fila_de_antes:		; 128 ceros
	ld hl,0db00h		;9033   ; 0xDB00 la fila de antes, para el xor
	xor a			;9036
	ld b,080h		;9037
borra_fila_de_antes_9039:
	ld (hl),a			;9039
	inc hl			;903a
	djnz borra_fila_de_antes_9039		;903b
	ret			;903d
apunta_las_dos:		; La que se lee, y donde se escribe
	ld hl,(0db81h)		;903e   ; 0xDB81 de donde se lee
	ex de,hl			;9041
	exx			;9042   ; al otro juego de registros
	ld hl,(0db83h)		;9043   ; 0xDB83 adonde va
	ex de,hl			;9046
	ld hl,0db00h		;9047   ; 0xDB00 la fila de antes, para el xor
	ld b,000h		;904a
	exx			;904c   ; cambia de registros
	ret			;904d

; ----------------------------------------------------------------------
; DATOS t_mapas_green: Donde esta el mapa de cada green, en el banco 6
;   0x904e..0x905a  (12 bytes)
DATA_t_mapas_green:
	defb 000h,040h,087h,041h,0fbh,042h,09dh,044h,00ch,046h,0d0h,047h	; 904e  .@.A.B.D.F.G

; ----------------------------------------------------------------------
; DATOS t_mapas: Donde esta cada hoyo: 18 de EAST en el banco 6 y 18 de WEST
;   en el 7
;   0x905a..0x90a2  (72 bytes)
DATA_t_mapas:
	defb 007h,05eh,02bh,05ch,0aah,059h,00fh,057h,034h,055h,07dh,052h,07ch,04fh,0b4h,04ch	; 905a  .^+\.Y.W4U}R|O.L
	defb 000h,04ah,0c5h,075h,0dbh,073h,0d7h,070h,0f7h,06dh,0ebh,06ah,013h,069h,047h,066h	; 906a  .J.u.s.p.m.j.iGf
	defb 033h,063h,000h,061h,065h,053h,08ah,051h,0f9h,04eh,033h,04dh,041h,04ah,066h,047h	; 907a  3c.aeS.Q.N3MAJfG
	defb 0b3h,044h,0f6h,042h,000h,040h,0d0h,06ah,022h,068h,09fh,065h,0bfh,062h,0c9h,05fh	; 908a  .D.B.@.j"h.e.b._
	defb 0d5h,05ch,04bh,05bh,0efh,058h,000h,057h	; 909a  .\K[.X.W

; ----------------------------------------------------------------------
; DATOS t_altos: Cuantas filas tiene: 27 o 39
;   0x90a2..0x90c6  (36 bytes)
DATA_t_altos:
	defb 027h,01bh,027h,027h,01bh,027h,027h,027h,027h,027h,01bh,027h,027h,027h,01bh,027h	; 90a2  '.''.'''''.'''.'
	defb 027h,01bh,027h,027h,027h,01bh,027h,027h,027h,01bh,027h,01bh,027h,027h,027h,027h	; 90b2  '.'''.'''.'.''''
	defb 027h,01bh,027h,01bh	; 90c2

; ----------------------------------------------------------------------
; DATOS t_hojas: Donde esta cada hoja de dibujos, en su banco
;   0x90c6..0x90d6  (16 bytes)
DATA_t_hojas:
	defb 000h,040h,000h,073h,000h,040h,000h,06bh,000h,05bh,000h,062h,000h,055h,000h,040h	; 90c6  .@.s.@.k.[.b.U.@

; ======================================================================
; CODIGO 0x90d6..0x97e5  (1807 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== EL MANDO Y EL TECLADO =====
; ----------------------------------------------------------------------
mando:		; A: 1 a 8 la direccion, FF el boton, FE la tecla GRAPH o el boton B. 0 y Z, nada
	push bc			;90d6
	push de			;90d7
	push hl			;90d8
	ld c,080h		;90d9   ; los botones
	call mando_lee		;90db   ; la barra
	jr nz,mando_9102		;90de
	call tecla_graph		;90e0   ; fila 6, bit 2
	ld a,0feh		;90e3   ; GRAPH: como el boton B
	jr z,mando_9102		;90e5
	inc c			;90e7   ; y los dos botones del mando
	call mando_lee		;90e8   ; la barra, o un boton, o una direccion
	jr nz,mando_9102		;90eb
	inc c			;90ed
	inc c			;90ee
	call mando_lee		;90ef   ; la barra, o un boton, o una direccion
	dec a			;90f2
	cp 0feh		;90f3
	jr z,mando_9102		;90f5
	ld c,000h		;90f7
	call mando_lee		;90f9   ; la barra, o un boton, o una direccion
	jr nz,mando_9102		;90fc
	inc c			;90fe
	call mando_lee		;90ff   ; la barra, o un boton, o una direccion
mando_9102:
	pop hl			;9102
	pop de			;9103
	pop bc			;9104
	and a			;9105   ; ¿nada?
	ret			;9106
mando_lee:		; La barra, o un boton, o una direccion
	push bc			;9107
	ld a,c			;9108
	and 003h		;9109   ; 0 el teclado, 1 y 2 los mandos
	bit 7,c		;910b   ; un boton o una direccion?
	jr nz,mando_lee_9115		;910d
	call 000d5h		;910f   ; BIOS GTSTCK - Returns the joystick status | el teclado o el mando 1
	pop bc			;9112
	and a			;9113
	ret			;9114
mando_lee_9115:
	call 000d8h		;9115   ; BIOS GTTRIG - Returns current trigger status | GTTRIG
	pop bc			;9118
	and a			;9119
	ret			;911a
tecla_graph:		; Fila 6, bit 2: GRAPH
	push bc			;911b
	ld a,006h		;911c   ; la fila 6
	call 00141h		;911e   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix | SNSMAT
	and 004h		;9121   ; GRAPH
	pop bc			;9123
	ret			;9124
tecla_stop:		; Fila 7, bit 4: STOP. Z si esta pulsada
	ld a,007h		;9125
	call 00141h		;9127   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix | SNSMAT
	and 010h		;912a   ; el bit 4
	ret			;912c
espera_a_soltar:		; Hasta que no se pulse nada
	push af			;912d
espera_a_soltar_912E:
	call espera_cuadro		;912e   ; hasta la siguiente interrupcion
	call mando		;9131   ; a
	jr nz,espera_a_soltar_912E		;9134
	pop af			;9136
	ret			;9137
espera_b_o_tecla:		; B cuadros, o hasta que se pulse
	call espera_cuadro		;9138   ; hasta la siguiente interrupcion
	call mando		;913b   ; a
	ret nz			;913e
	djnz espera_b_o_tecla		;913f   ; b cuadros, o hasta que se pulse
	scf			;9141   ; se acabo el tiempo
	ret			;9142

; ----------------------------------------------------------------------
; ===== EL VDP =====
; ----------------------------------------------------------------------
vdp_listo:		; Espera a que acabe la orden de antes
	di			;9143
	ld a,(0c429h)		;9144   ; 0xC429 el puerto del VDP
	inc a			;9147   ; S#2
	ld c,a			;9148
	ld a,002h		;9149   ; S#2
	out (c),a		;914b
	ld a,08fh		;914d   ; R#15
	out (c),a		;914f
vdp_listo_9151:
	in a,(c)		;9151   ; bit 0: ocupado
	rra			;9153
	jr c,vdp_listo_9151		;9154
	xor a			;9156
	out (c),a		;9157
	ld a,08fh		;9159   ; y se deja puesto el S#0, que es el que mira la BIOS
	out (c),a		;915b
	ret			;915d
vdp_orden:		; B registros desde HL, a partir del R#A
	call vdp_orden_di		;915e   ; lo mismo, con las interrupciones cortadas
	ei			;9161
	ret			;9162
vdp_orden_di:		; Lo mismo, con las interrupciones cortadas
	ld d,a			;9163
	di			;9164
	ld a,(0c429h)		;9165   ; 0xC429 el puerto del VDP
	inc a			;9168
	ld c,a			;9169
	out (c),d		;916a
	ld a,091h		;916c   ; R#17
	out (c),a		;916e
	inc c			;9170
	inc c			;9171
vdp_orden_di_9172:
	outi		;9172
	jr nz,vdp_orden_di_9172		;9174
	ret			;9176
sin_uso_lee_s2:		; No la llama nadie: lee S#A
	di			;9177
	push bc			;9178
	ld b,a			;9179
	ld a,(0c429h)		;917a   ; 0xC429 el puerto del VDP
	inc a			;917d
	ld c,a			;917e
	ld a,b			;917f
	out (c),a		;9180
	ld a,08fh		;9182
	out (c),a		;9184
	in a,(c)		;9186
	ld b,a			;9188
	xor a			;9189
	out (c),a		;918a
	ld a,08fh		;918c
	out (c),a		;918e
	ld a,b			;9190
	pop bc			;9191
	ei			;9192
	ret			;9193
escribe_reg:		; R#E = A
	di			;9194
	ld b,a			;9195
	ld a,(0c429h)		;9196   ; 0xC429 el puerto del VDP
	inc a			;9199
	ld c,a			;919a
	ld a,b			;919b
	out (c),a		;919c   ; el valor
	ld a,080h		;919e   ; y el registro
	or e			;91a0
	out (c),a		;91a1
	ei			;91a3
	ret			;91a4
punto_de_barra:		; Una rayita vertical de la barra de fuerza
	push af			;91a5   ; guarda los registros
	push bc			;91a6
	push de			;91a7
	push hl			;91a8
	ld (0c42fh),hl		;91a9   ; 0xC42F orden: X de destino
	exx			;91ac   ; cambia de registros
	ld (0c431h),hl		;91ad   ; 0xC431 orden: Y de destino
	exx			;91b0   ; cambia de registros
	ld (0c437h),a		;91b1   ; 0xC437 orden: color
	ex af,af'			;91b4   ; PSET
	and 050h		;91b5
	ld (0c439h),a		;91b7   ; 0xC439 orden: cual
	ex af,af'			;91ba   ; aparta A
	xor a			;91bb
	ld (0c438h),a		;91bc   ; 0xC438 orden: hacia donde
	call vdp_listo		;91bf   ; espera a que acabe la orden de antes
	ld hl,0c42fh		;91c2   ; 0xC42F orden: X de destino
	ld a,024h		;91c5   ; desde el R#36
	ld b,00bh		;91c7
	call vdp_orden		;91c9   ; b registros desde HL, a partir del R#A
	pop hl			;91cc   ; los recupera
	pop de			;91cd
	pop bc			;91ce
	pop af			;91cf
	ret			;91d0
sin_uso_point:		; No la llama nadie: lee un punto
	ld (0c42bh),de		;91d1   ; 0xC42B orden del VDP: X de origen
	exx			;91d5   ; cambia de registros
	ld (0c42dh),de		;91d6   ; 0xC42D orden: Y de origen
	xor a			;91da
	ld (0c438h),a		;91db   ; 0xC438 orden: hacia donde
	ld a,040h		;91de
	ld (0c439h),a		;91e0   ; 0xC439 orden: cual
	call vdp_listo		;91e3   ; espera a que acabe la orden de antes
	ld hl,0c42bh		;91e6   ; 0xC42B orden del VDP: X de origen
	ld b,004h		;91e9
	ld a,020h		;91eb
	call vdp_orden_di		;91ed   ; lo mismo, con las interrupciones cortadas
	ld hl,0c438h		;91f0   ; 0xC438 orden: hacia donde
	ld b,002h		;91f3
	ld a,02dh		;91f5
	call vdp_orden_di		;91f7   ; lo mismo, con las interrupciones cortadas
	call vdp_listo		;91fa   ; espera a que acabe la orden de antes
	ld a,007h		;91fd
	jp sin_uso_lee_s2		;91ff   ; no la llama nadie
sin_uso_linea:		; No la llama nadie: una linea entre dos puntos
	ld (0c437h),a		;9202   ; 0xC437 orden: color
	ex af,af'			;9205   ; aparta A
	and 00fh		;9206
	or 070h		;9208
	ld (0c439h),a		;920a   ; 0xC439 orden: cual
	ex af,af'			;920d   ; aparta A
	call sin_uso_linea_mide		;920e   ; solo la llama la de antes
	ld (0c438h),a		;9211   ; 0xC438 orden: hacia donde
	ld (0c42fh),hl		;9214   ; 0xC42F orden: X de destino
	exx			;9217   ; cambia de registros
	ld (0c431h),hl		;9218   ; 0xC431 orden: Y de destino
	and 001h		;921b
	jr z,sin_uso_linea_9220		;921d
	exx			;921f   ; cambia de registros
sin_uso_linea_9220:
	ld (0c435h),bc		;9220   ; 0xC435 orden: alto
	exx			;9224   ; cambia de registros
	ld (0c433h),bc		;9225   ; 0xC433 orden: ancho
	call vdp_listo		;9229   ; espera a que acabe la orden de antes
	ld hl,0c42fh		;922c   ; 0xC42F orden: X de destino
	ld b,00bh		;922f
	ld a,024h		;9231
	jp vdp_orden		;9233   ; b registros desde HL, a partir del R#A
sin_uso_linea_mide:		; Solo la llama la de antes
	xor a			;9236
	call sin_uso_resta		;9237
	jr c,sin_uso_linea_mide_923E		;923a
	or 004h		;923c
sin_uso_linea_mide_923E:
	exx			;923e   ; cambia de registros
	call sin_uso_resta		;923f
	push bc			;9242
	jr c,sin_uso_linea_mide_9247		;9243
	or 008h		;9245
sin_uso_linea_mide_9247:
	exx			;9247   ; cambia de registros
	ex (sp),hl			;9248
	and a			;9249
	sbc hl,bc		;924a
	pop hl			;924c
	ret c			;924d
	or 001h		;924e
	ret			;9250
sin_uso_resta:
	push hl			;9251
	and a			;9252
	sbc hl,de		;9253
	call c,sin_uso_neg		;9255
	ld b,h			;9258
	ld c,l			;9259
	pop hl			;925a
	ret			;925b
sin_uso_neg:
	push af			;925c
	xor a			;925d
	sub l			;925e
	ld l,a			;925f
	sbc a,h			;9260
	sub l			;9261
	ld h,a			;9262
	pop af			;9263
	ret			;9264
rellena:		; Un rectangulo: HL y BC, X y ancho; HL' y BC', Y y alto; A, el color
	ld (0c437h),a		;9265   ; 0xC437 orden: color
	ld (0c42fh),hl		;9268   ; 0xC42F orden: X de destino
	ld (0c433h),bc		;926b   ; 0xC433 orden: ancho
	exx			;926f   ; cambia de registros
	ld (0c431h),hl		;9270   ; 0xC431 orden: Y de destino
	ld (0c435h),bc		;9273   ; 0xC435 orden: alto
	exx			;9277   ; cambia de registros
	ld a,0c0h		;9278   ; HMMV: rellenar deprisa
	ld (0c439h),a		;927a   ; HMMV
	xor a			;927d
	ld (0c438h),a		;927e   ; 0xC438 orden: hacia donde
	call vdp_listo		;9281   ; espera a que acabe la orden de antes
	ld hl,0c42fh		;9284   ; 0xC42F orden: X de destino
	ld a,024h		;9287
	ld b,00bh		;9289
	jp vdp_orden		;928b   ; b registros desde HL, a partir del R#A
copia:		; Un rectangulo de la pantalla a otro sitio
	ld a,0d0h		;928e   ; HMMM
	ld (0c439h),a		;9290   ; 0xC439 orden: cual
	ld (0c42fh),hl		;9293   ; 0xC42F orden: X de destino
	ld (0c42bh),de		;9296   ; 0xC42B orden del VDP: X de origen
	ld (0c433h),bc		;929a   ; 0xC433 orden: ancho
	exx			;929e   ; cambia de registros
	ld (0c431h),hl		;929f   ; 0xC431 orden: Y de destino
	ld (0c42dh),de		;92a2   ; 0xC42D orden: Y de origen
	ld (0c435h),bc		;92a6   ; 0xC435 orden: alto
	xor a			;92aa
	ld (0c438h),a		;92ab   ; 0xC438 orden: hacia donde
	call vdp_listo		;92ae   ; espera a que acabe la orden de antes
	ld hl,0c42bh		;92b1   ; 0xC42B orden del VDP: X de origen
	ld b,00fh		;92b4
	ld a,020h		;92b6   ; desde el R#32
	jp vdp_orden		;92b8   ; b registros desde HL, a partir del R#A
copia_calando:		; Lo mismo, pero el color 0 no se copia
	ld a,098h		;92bb   ; LMMM con TIMP
	ld (0c439h),a		;92bd   ; 0xC439 orden: cual
	ld (0c42fh),hl		;92c0   ; 0xC42F orden: X de destino
	ld (0c42bh),de		;92c3   ; 0xC42B orden del VDP: X de origen
	ld (0c433h),bc		;92c7   ; 0xC433 orden: ancho
	exx			;92cb   ; cambia de registros
	ld (0c431h),hl		;92cc   ; 0xC431 orden: Y de destino
	ld (0c42dh),de		;92cf   ; 0xC42D orden: Y de origen
	ld (0c435h),bc		;92d3   ; 0xC435 orden: alto
	xor a			;92d7
	ld (0c438h),a		;92d8   ; 0xC438 orden: hacia donde
	call vdp_listo		;92db   ; espera a que acabe la orden de antes
	ld hl,0c42bh		;92de   ; 0xC42B orden del VDP: X de origen
	ld b,00fh		;92e1
	ld a,020h		;92e3
	jp vdp_orden		;92e5   ; b registros desde HL, a partir del R#A
modo:		; CHGMOD, sin sprites, y apunta los puertos del VDP
	push af			;92e8
	ld a,(0ffe7h)		;92e9   ; 0xFFE7 copia de R#8
	or 002h		;92ec   ; el bit que quita los sprites
	ld (0ffe7h),a		;92ee   ; sin sprites
	pop af			;92f1
	call 0005fh		;92f2   ; BIOS CHGMOD - Switches to given screen mode | CHGMOD
	ld a,(00006h)		;92f5   ; el puerto de leer del VDP, que lo dice la BIOS
	ld (0c429h),a		;92f8   ; 0xC429 el puerto del VDP
	ld a,(00007h)		;92fb
	ld (0c42ah),a		;92fe   ; 0xC42A el puerto de escribir del VDP
	ret			;9301
sube:		; Un rectangulo, desde la memoria, byte a byte
	ld a,0f0h		;9302   ; HMMC
	ld (0c439h),a		;9304   ; 0xC439 orden: cual
	ld (0c42fh),hl		;9307   ; 0xC42F orden: X de destino
	ld (0c433h),bc		;930a   ; 0xC433 orden: ancho
	exx			;930e   ; cambia de registros
	ld (0c431h),hl		;930f   ; 0xC431 orden: Y de destino
	ld (0c435h),bc		;9312   ; 0xC435 orden: alto
	exx			;9316   ; cambia de registros
	xor a			;9317
	ld (0c438h),a		;9318   ; 0xC438 orden: hacia donde
	ld a,(de)			;931b
	inc de			;931c
	ld (0c437h),a		;931d   ; 0xC437 orden: color
	push de			;9320
	call vdp_listo		;9321   ; espera a que acabe la orden de antes
	ld hl,0c42fh		;9324   ; 0xC42F orden: X de destino
	ld b,00bh		;9327
	ld a,024h		;9329   ; desde el R#36
	call vdp_orden_di		;932b   ; R#44, sin avanzar
	ld a,(0c429h)		;932e   ; 0xC429 el puerto del VDP
	inc a			;9331
	ld c,a			;9332
	ld a,0ach		;9333   ; R#17 en el 44, sin que avance
	out (c),a		;9335
	ld a,091h		;9337
	out (c),a		;9339
	ld a,002h		;933b   ; S#2
	out (c),a		;933d
	ld a,08fh		;933f   ; R#15
	out (c),a		;9341
	ld a,(0c42ah)		;9343   ; 0xC42A el puerto de escribir del VDP
	add a,003h		;9346   ; el puerto por el que van los datos
	exx			;9348   ; cambia de registros
	pop hl			;9349
	ld c,a			;934a
sube_bucle:		; Espera a que el VDP pida otro byte
	exx			;934b   ; cambia de registros
sube_bucle_934C:
	in a,(c)		;934c   ; el estado
	and 081h		;934e   ; pide otro byte y sigue ocupado?
	cp 081h		;9350
	jr nz,sube_otro		;9352   ; aun no
	exx			;9354   ; cambia de registros
	ld a,(hl)			;9355
	out (c),a		;9356
	inc hl			;9358
	jr sube_bucle		;9359   ; espera a que el VDP pida otro byte
sube_otro:		; Aun no: ha acabado la orden?
	and 001h		;935b   ; ha acabado?
	jr nz,sube_bucle_934C		;935d
	xor a			;935f
	exx			;9360   ; cambia de registros
	out (c),a		;9361
	exx			;9363   ; cambia de registros
	out (c),a		;9364
	ld a,08fh		;9366   ; otra vez el S#0
	out (c),a		;9368
	ei			;936a
	ret			;936b
enciende:		; La pantalla
	push af			;936c
	push bc			;936d
	ld a,(0f3e0h)		;936e   ; 0xF3E0 copia de R#1
	or 040h		;9371   ; el bit 6 de R#1
	ld (0f3e0h),a		;9373   ; 0xF3E0 copia de R#1
	ld b,a			;9376
	ld c,001h		;9377
	call 00047h		;9379   ; BIOS WRTVDP - Writes data in the VDP-register | WRTVDP
	pop bc			;937c
	pop af			;937d
	ret			;937e
apaga:		; La pantalla
	push af			;937f
	push bc			;9380
	ld a,(0f3e0h)		;9381   ; 0xF3E0 copia de R#1
	and 0bfh		;9384
	ld (0f3e0h),a		;9386   ; 0xF3E0 copia de R#1
	ld b,a			;9389
	ld c,001h		;938a
	call 00047h		;938c   ; BIOS WRTVDP - Writes data in the VDP-register | WRTVDP
	pop bc			;938f
	pop af			;9390
	ret			;9391
carga_dibujos:		; Las hojas: el campo, la golfista, el marcador y las letras
	call carga_hoja_del_campo		;9392   ; la de EAST o la de WEST
	ld hl,00140h		;9395   ; desde la linea 0x140
	ld (0d690h),hl		;9398   ; 0xD690 linea de la hoja que se escribe
	ld b,005h		;939b   ; banco 5
	ld a,003h		;939d   ; hoja 3
	call carga_hoja_en		;939f   ; en la linea que se diga
	ld hl,00178h		;93a2   ; 0x178
	ld (0d690h),hl		;93a5   ; 0xD690 linea de la hoja que se escribe
	ld b,001h		;93a8   ; banco 1
	ld a,004h		;93aa   ; hoja 4
	call carga_hoja_en		;93ac   ; en la linea que se diga
carga_letras:		; 0x1B8
	ld hl,001b8h		;93af
	ld (0d690h),hl		;93b2   ; 0xD690 linea de la hoja que se escribe
	ld b,003h		;93b5   ; banco 3
	ld a,001h		;93b7   ; hoja 1
	call carga_hoja_en		;93b9   ; en la linea que se diga
	ld a,001h		;93bc
	jp pon_banco		;93be   ; a
carga_hoja_del_campo:		; La de EAST o la de WEST
	ld b,003h		;93c1
	ld a,(0d07ch)		;93c3   ; 0xD07C campo: 0 EAST, 1 WEST
	and a			;93c6   ; ¿EAST?
	ld a,000h		;93c7
	jr z,carga_hoja_en_100		;93c9   ; en la linea 0x100 de la memoria de video
	inc b			;93cb
	ld a,002h		;93cc
	jr carga_hoja_en_100		;93ce   ; en la linea 0x100 de la memoria de video
carga_hoja_de_tablas:		; La tarjeta, la clasificacion y los nombres
	ld a,006h		;93d0
	ld b,005h		;93d2
	jr carga_hoja_en_100		;93d4   ; en la linea 0x100 de la memoria de video
carga_hoja_de_portada:		; El rotulo y el final
	ld a,005h		;93d6
	ld b,002h		;93d8
	jr carga_hoja_en_100		;93da   ; en la linea 0x100 de la memoria de video
carga_hoja_del_green:		; Las casillas de la vista de cerca
	ld a,007h		;93dc
	ld b,005h		;93de
carga_hoja_en_100:		; En la linea 0x100 de la memoria de video
	ld hl,00100h		;93e0
	ld (0d690h),hl		;93e3   ; 0xD690 linea de la hoja que se escribe
carga_hoja_en:		; En la linea que se diga
	push af			;93e6
	ld a,b			;93e7
	call pon_banco		;93e8   ; a
	pop af			;93eb
	call abre_hoja		;93ec   ; a
	call sube_trozo		;93ef   ; 256 x 8 puntos
	ld b,007h		;93f2   ; siete trozos mas
carga_hoja_trozo:		; Ocho veces
	push bc			;93f4
	call trozo_de_hoja		;93f5   ; una fila de 32 casillas. Acarreo cuando acaba
	push af			;93f8
	call sube_trozo		;93f9   ; 256 x 8 puntos
	pop af			;93fc
	pop bc			;93fd
	ret c			;93fe
	djnz carga_hoja_trozo		;93ff   ; ocho veces
	ret			;9401
sube_trozo:		; 256 x 8 puntos
	ld de,0c43ah		;9402   ; 0xC43A donde se despliega una pantalla o un dibujo
	ld hl,00000h		;9405
	ld bc,00100h		;9408
	exx			;940b   ; al otro juego de registros
	ld hl,(0d690h)		;940c   ; 0xD690 linea de la hoja que se escribe
	push hl			;940f
	ld bc,00008h		;9410   ; ocho lineas
	add hl,bc			;9413
	ld (0d690h),hl		;9414   ; 0xD690 linea de la hoja que se escribe
	pop hl			;9417
	exx			;9418   ; cambia de registros
	jp sube		;9419   ; un rectangulo, desde la memoria, byte a byte
sin_uso_punto:		; No la llama nadie: un punto
	push hl			;941c
	push de			;941d
	push bc			;941e
	push af			;941f
	ld (0c42fh),hl		;9420   ; 0xC42F orden: X de destino
	exx			;9423   ; cambia de registros
	ld (0c431h),hl		;9424   ; 0xC431 orden: Y de destino
	exx			;9427   ; cambia de registros
	ld (0c437h),a		;9428   ; 0xC437 orden: color
	ld hl,00001h		;942b
	ld (0c433h),hl		;942e   ; 0xC433 orden: ancho
	ld (0c435h),hl		;9431   ; 0xC435 orden: alto
	ld a,0f0h		;9434
	ld (0c439h),a		;9436   ; 0xC439 orden: cual
	xor a			;9439
	ld (0c438h),a		;943a   ; 0xC438 orden: hacia donde
	call vdp_listo		;943d   ; espera a que acabe la orden de antes
	ld hl,0c42fh		;9440   ; 0xC42F orden: X de destino
	ld b,00bh		;9443
	ld a,024h		;9445
	call vdp_orden		;9447   ; b registros desde HL, a partir del R#A
	pop af			;944a
	pop bc			;944b
	pop de			;944c
	pop hl			;944d
	ret			;944e
sin_uso_lee_punto:		; No la llama nadie
	push hl			;944f
	push de			;9450
	push bc			;9451
	ex de,hl			;9452
	exx			;9453   ; cambia de registros
	ex de,hl			;9454
	exx			;9455   ; cambia de registros
	call sin_uso_point		;9456   ; no la llama nadie
	pop bc			;9459
	pop de			;945a
	pop hl			;945b
	ret			;945c
con_scroll:		; HL: fila y columna. Le suma lo que ha corrido la pantalla
	push af			;945d
	push bc			;945e
	ld a,(0c0ebh)		;945f   ; 0xC0EB la linea que se ve arriba
	and 0f8h		;9462   ; en casillas
	jr z,con_scroll_ya		;9464   ; no ha corrido nada
	rra			;9466   ; entre 2
	rra			;9467   ; entre 4
	rra			;9468   ; entre 8
	ld b,a			;9469
	ld c,000h		;946a
	add hl,bc			;946c
	push hl			;946d
	ld bc,02000h		;946e   ; 32 filas, y vuelta a empezar
	and a			;9471
	sbc hl,bc		;9472
	pop hl			;9474
	jr c,con_scroll_ya		;9475   ; no ha corrido nada
	sbc hl,bc		;9477
con_scroll_ya:		; No ha corrido nada
	pop bc			;9479
	pop af			;947a
	ret			;947b
con_scroll_y:		; Lo mismo, con la Y en puntos
	push af			;947c
	push bc			;947d
	ld a,(0c0ebh)		;947e   ; 0xC0EB la linea que se ve arriba
	and 0f8h		;9481
	jr z,con_scroll_y_9489		;9483
	ld b,a			;9485
	ld c,000h		;9486
	add hl,bc			;9488
con_scroll_y_9489:
	pop bc			;9489
	pop af			;948a
	ret			;948b
casilla:		; A: cual. H, la fila, y L, la columna. La copia de la hoja que diga CC3A
	push af			;948c   ; guarda los registros
	push bc			;948d
	push de			;948e
	push hl			;948f
	push hl			;9490
	push af			;9491
	and 01fh		;9492   ; la columna
	ld c,a			;9494
	ld de,00000h		;9495   ; las cinco bits bajos, la columna de la hoja
	exx			;9498   ; al otro juego de registros
	ld hl,00100h		;9499   ; el campo y las pantallas, desde la 0x100
	ld a,(0cc3ah)		;949c   ; las del campo, en la linea 0x100
	and a			;949f   ; ¿la hoja del campo?
	jr z,casilla_94B3		;94a0
	ld hl,00140h		;94a2   ; la golfista, desde la 0x140
	cp 001h		;94a5   ; ¿la de la golfista?
	jr z,casilla_94B3		;94a7
	ld hl,00178h		;94a9   ; el marcador, desde la 0x178
	cp 002h		;94ac   ; ¿la del marcador?
	jr z,casilla_94B3		;94ae
	ld hl,001b8h		;94b0   ; las letras, desde la 0x1B8
casilla_94B3:
	pop af			;94b3
	and 0e0h		;94b4   ; la fila de la hoja
	rra			;94b6
	rra			;94b7
	ld c,a			;94b8
	ld b,000h		;94b9
	add hl,bc			;94bb
	ex de,hl			;94bc
	ld bc,00008h		;94bd   ; 8 puntos de ancho y 8 de alto
	exx			;94c0   ; cambia de registros
	rl c		;94c1   ; x2
	rl c		;94c3   ; x4
	rl c		;94c5   ; x8
	ld b,000h		;94c7
	ex de,hl			;94c9
	add hl,bc			;94ca
	ex de,hl			;94cb
	ld bc,00008h		;94cc
	exx			;94cf   ; cambia de registros
	pop hl			;94d0
	ld a,l			;94d1
	push af			;94d2
	ld a,h			;94d3
	rla			;94d4   ; x2
	rla			;94d5   ; x4
	rla			;94d6   ; x8
	ld h,000h		;94d7
	ld l,a			;94d9
	exx			;94da   ; cambia de registros
	pop af			;94db
	rla			;94dc   ; x2
	rla			;94dd   ; x4
	rla			;94de   ; x8
	ld h,000h		;94df
	ld l,a			;94e1
	call copia		;94e2   ; un rectangulo de la pantalla a otro sitio
	pop hl			;94e5   ; los recupera
	pop de			;94e6
	pop bc			;94e7
	pop af			;94e8
	ret			;94e9
tapa_y_dibujo:		; Guarda lo que hay debajo y pinta encima
	call guarda_fondo		;94ea   ; 8 x 8 puntos, aparte
dibujo:		; Una casilla en cualquier punto, calando
	push af			;94ed   ; guarda los registros
	push bc			;94ee
	push de			;94ef
	push hl			;94f0
	push af			;94f1
	and 01fh		;94f2
	ld c,a			;94f4
	pop af			;94f5
	ld de,00000h		;94f6
	exx			;94f9   ; al otro juego de registros
	ld hl,001b8h		;94fa   ; siempre de la hoja de las letras
	and 0e0h		;94fd
	rra			;94ff
	rra			;9500
	ld c,a			;9501
	ld b,000h		;9502
	add hl,bc			;9504
	ex de,hl			;9505
	ld bc,00008h		;9506
	exx			;9509   ; cambia de registros
	rl c		;950a   ; x2
	rl c		;950c   ; x4
	rl c		;950e   ; x8
	ld b,000h		;9510
	ex de,hl			;9512
	add hl,bc			;9513
	ex de,hl			;9514
	ld bc,00008h		;9515
	exx			;9518   ; cambia de registros
	ld a,(0cc3ch)		;9519   ; 0xCC3C Y del dibujo suelto
	ld h,000h		;951c   ; parte de abajo sale por arriba?
	ld l,a			;951e
	cp 0f9h		;951f   ; a menos de ocho del final de la pagina?
	jr nc,dibujo_partido		;9521   ; la mitad arriba y la mitad abajo
	exx			;9523   ; cambia de registros
	ld a,(0cc3bh)		;9524   ; 0xCC3B X del dibujo suelto
	ld h,000h		;9527
	ld l,a			;9529
	call copia_calando		;952a   ; lo mismo, pero el color 0 no se copia
	pop hl			;952d   ; los recupera
	pop de			;952e
	pop bc			;952f
	pop af			;9530
	ret			;9531
dibujo_partido:		; La mitad arriba y la mitad abajo
	exx			;9532   ; cambia de registros
	push de			;9533
	exx			;9534   ; cambia de registros
	ld c,a			;9535
	ld a,0ffh		;9536
	sub c			;9538   ; lo que cabe
	inc a			;9539
	ld c,a			;953a
	push de			;953b
	exx			;953c   ; cambia de registros
	ld a,(0cc3bh)		;953d   ; 0xCC3B X del dibujo suelto
	ld h,000h		;9540
	ld l,a			;9542
	call copia_calando		;9543   ; lo mismo, pero el color 0 no se copia
	pop hl			;9546
	ld bc,00009h		;9547
	add hl,bc			;954a
	ld a,(0cc3ch)		;954b   ; 0xCC3C Y del dibujo suelto
	sub 0f8h		;954e   ; y lo que falta, por arriba
	ld c,a			;9550
	sbc hl,bc		;9551
	ex de,hl			;9553
	ld hl,00000h		;9554
	exx			;9557   ; cambia de registros
	ld a,(0cc3bh)		;9558   ; 0xCC3B X del dibujo suelto
	ld h,000h		;955b
	ld l,a			;955d
	ld bc,00008h		;955e
	pop de			;9561
	call copia_calando		;9562   ; lo mismo, pero el color 0 no se copia
	pop hl			;9565   ; los recupera
	pop de			;9566
	pop bc			;9567
	pop af			;9568
	ret			;9569
guarda_fondo:		; 8 x 8 puntos, aparte
	push af			;956a   ; guarda los registros
	push bc			;956b
	push de			;956c
	push hl			;956d
	ld a,(0cc3ch)		;956e   ; 0xCC3C Y del dibujo suelto
	ld hl,001f8h		;9571   ; donde se guardan los fondos
	ld bc,00008h		;9574
	ld e,a			;9577
	ld d,000h		;9578
	cp 0f9h		;957a   ; cae en el borde?
	jr nc,guarda_fondo_partido		;957c   ; por si cae en el borde de la pagina
	exx			;957e   ; cambia de registros
	ld a,(0cc3bh)		;957f   ; 0xCC3B X del dibujo suelto
	ld e,a			;9582
	ld d,000h		;9583
	ld bc,00008h		;9585
	ld hl,(0d330h)		;9588   ; 0xD330 donde se guarda el fondo
	call copia		;958b   ; un rectangulo de la pantalla a otro sitio
	pop hl			;958e   ; los recupera
	pop de			;958f
	pop bc			;9590
	pop af			;9591
	ret			;9592
guarda_fondo_partido:		; Por si cae en el borde de la pagina
	ld c,a			;9593
	ld a,0ffh		;9594
	sub c			;9596
	inc a			;9597
	ld c,a			;9598
	exx			;9599   ; cambia de registros
	ld a,(0cc3bh)		;959a   ; 0xCC3B X del dibujo suelto
	ld e,a			;959d
	ld d,000h		;959e
	ld bc,00008h		;95a0
	ld hl,(0d330h)		;95a3   ; 0xD330 donde se guarda el fondo
	call copia		;95a6   ; un rectangulo de la pantalla a otro sitio
	ld a,(0cc3ch)		;95a9   ; 0xCC3C Y del dibujo suelto
	sub 0f8h		;95ac
	ld c,a			;95ae
	ld b,000h		;95af
	ld hl,00200h		;95b1
	sbc hl,bc		;95b4
	ld de,00000h		;95b6
	exx			;95b9   ; cambia de registros
	ld a,(0cc3bh)		;95ba   ; 0xCC3B X del dibujo suelto
	ld e,a			;95bd
	ld d,000h		;95be
	ld bc,00008h		;95c0
	ld hl,(0d330h)		;95c3   ; 0xD330 donde se guarda el fondo
	call copia		;95c6   ; un rectangulo de la pantalla a otro sitio
	pop hl			;95c9   ; los recupera
	pop de			;95ca
	pop bc			;95cb
	pop af			;95cc
	ret			;95cd
devuelve_fondo:		; Los 8 x 8 puntos, a su sitio
	push af			;95ce   ; guarda los registros
	push bc			;95cf
	push de			;95d0
	push hl			;95d1
	ld a,(0cc3ch)		;95d2   ; 0xCC3C Y del dibujo suelto
	ld de,001f8h		;95d5
	ld bc,00008h		;95d8
	ld l,a			;95db
	ld h,000h		;95dc
	cp 0f9h		;95de   ; cae en el borde?
	jr nc,devuelve_fondo_partido		;95e0   ; por si cae en el borde de la pagina
	exx			;95e2   ; cambia de registros
	ld a,(0cc3bh)		;95e3   ; 0xCC3B X del dibujo suelto
	ld e,a			;95e6
	ld d,000h		;95e7
	ld bc,00008h		;95e9
	ld hl,(0d330h)		;95ec   ; 0xD330 donde se guarda el fondo
	ex de,hl			;95ef
	call copia		;95f0   ; un rectangulo de la pantalla a otro sitio
	pop hl			;95f3   ; los recupera
	pop de			;95f4
	pop bc			;95f5
	pop af			;95f6
	ret			;95f7
devuelve_fondo_partido:		; Por si cae en el borde de la pagina
	ld c,a			;95f8
	ld a,0ffh		;95f9
	sub c			;95fb
	inc a			;95fc
	ld c,a			;95fd
	exx			;95fe   ; cambia de registros
	ld a,(0cc3bh)		;95ff   ; 0xCC3B X del dibujo suelto
	ld e,a			;9602
	ld d,000h		;9603
	ld bc,00008h		;9605
	ld hl,(0d330h)		;9608   ; 0xD330 donde se guarda el fondo
	ex de,hl			;960b
	call copia		;960c   ; un rectangulo de la pantalla a otro sitio
	ld a,(0cc3ch)		;960f   ; 0xCC3C Y del dibujo suelto
	sub 0f8h		;9612
	ld c,a			;9614
	ld b,000h		;9615
	ld hl,00200h		;9617
	sbc hl,bc		;961a
	ex de,hl			;961c
	ld hl,00000h		;961d
	exx			;9620   ; cambia de registros
	ld a,(0cc3bh)		;9621   ; 0xCC3B X del dibujo suelto
	ld e,a			;9624
	ld d,000h		;9625
	ld bc,00008h		;9627
	ld hl,(0d330h)		;962a   ; 0xD330 donde se guarda el fondo
	ex de,hl			;962d
	call copia		;962e   ; un rectangulo de la pantalla a otro sitio
	pop hl			;9631   ; los recupera
	pop de			;9632
	pop bc			;9633
	pop af			;9634
	ret			;9635

; ----------------------------------------------------------------------
; ===== LAS INTERRUPCIONES =====
; ----------------------------------------------------------------------
cada_cuadro:		; H.TIMI
	di			;9636
	push af			;9637
	ld a,(0d3b6h)		;9638   ; ya estaba dentro
	and a			;963b
	jr nz,cada_cuadro_nada		;963c   ; ya se estaba dentro
	ld a,001h		;963e
	ld (0d3b6h),a		;9640   ; 0xD3B6 dentro de la interrupcion
	push bc			;9643
	push de			;9644
	ld a,(0f3dfh)		;9645   ; 0xF3DF copia de R#0
	res 4,a		;9648   ; ya no: la interrupcion de linea
	ld (0f3dfh),a		;964a   ; 0xF3DF copia de R#0
	ld e,000h		;964d
	call escribe_reg_di		;964f   ; sin tocar las interrupciones
	pop de			;9652   ; y los registros de repuesto
	pop bc			;9653
	ex af,af'			;9654   ; aparta A
	push af			;9655
	push hl			;9656
	push de			;9657
	push bc			;9658
	exx			;9659   ; cambia de registros
	push hl			;965a
	push de			;965b
	push bc			;965c
	push ix		;965d
	push iy		;965f
	ld a,001h		;9661
	ld (0cc3dh),a		;9663   ; que ha pasado un cuadro
	ld a,(0d5f4h)		;9666   ; 0xD5F4 cuadros hasta que cambie el viento
	sub 001h		;9669   ; uno menos
	jr c,cada_cuadro_9670		;966b
	ld (0d5f4h),a		;966d   ; la cuenta del viento
cada_cuadro_9670:
	ld a,002h		;9670
	ld (06000h),a		;9672   ; el banco 2
	call 04b09h		;9675   ; la musica
	call vuelve_al_banco		;9678   ; y el que hubiera
	ld a,(0dd44h)		;967b   ; 0xDD44 si se corta la pantalla
	and a			;967e   ; ¿sin corte?
	jr z,cada_cuadro_fin		;967f   ; devuelve los registros
	ld a,(0f3dfh)		;9681   ; 0xF3DF copia de R#0
	set 4,a		;9684   ; la interrupcion de linea
	ld (0f3dfh),a		;9686   ; 0xF3DF copia de R#0
	ld e,000h		;9689
	call escribe_reg_di		;968b   ; sin tocar las interrupciones
cada_cuadro_fin:		; Devuelve los registros
	pop iy		;968e
	pop ix		;9690
	pop bc			;9692
	pop de			;9693
	pop hl			;9694
	exx			;9695   ; cambia de registros
	pop bc			;9696
	pop de			;9697
	pop hl			;9698
	pop af			;9699
	ex af,af'			;969a   ; aparta A
	xor a			;969b
	ld (0d3b6h),a		;969c   ; 0xD3B6 dentro de la interrupcion
cada_cuadro_nada:		; Ya se estaba dentro
	pop af			;969f
	jp 0c0e5h		;96a0
linea_de_corte:		; H.KEYI
	di			;96a3
	push af			;96a4
	push bc			;96a5
	ld a,(0d3b6h)		;96a6   ; 0xD3B6 dentro de la interrupcion
	and a			;96a9
	jr nz,linea_de_corte_fin		;96aa   ; devuelve los registros
	ld a,(0dd44h)		;96ac   ; 0xDD44 si se corta la pantalla
	and a			;96af   ; ¿sin corte?
	jr z,linea_de_corte_fin		;96b0   ; devuelve los registros
	ld a,001h		;96b2
	ld (0d3b6h),a		;96b4   ; 0xD3B6 dentro de la interrupcion
	ld e,00fh		;96b7   ; S#1
	ld b,a			;96b9
	ld a,(0c429h)		;96ba   ; 0xC429 el puerto del VDP
	inc a			;96bd
	ld c,a			;96be
	ld a,b			;96bf
	out (c),a		;96c0
	ld a,080h		;96c2
	or e			;96c4
	out (c),a		;96c5
	in a,(c)		;96c7   ; el estado
	bit 0,a		;96c9   ; bit 0: es la de linea
	jr z,linea_de_corte_no		;96cb   ; vuelve a mirar S#0
	ld a,001h		;96cd   ; avisa
	ld (0dd43h),a		;96cf   ; 0xDD43 ha pasado por la linea del corte
linea_de_corte_no:		; Vuelve a mirar S#0
	xor a			;96d2
	ld e,00fh		;96d3   ; R#15
	out (c),a		;96d5
	ld a,080h		;96d7
	or e			;96d9
	out (c),a		;96da
	xor a			;96dc
	ld (0d3b6h),a		;96dd   ; 0xD3B6 dentro de la interrupcion
linea_de_corte_fin:		; Devuelve los registros
	pop bc			;96e0
	pop af			;96e1
	jp 0dd3eh		;96e2
escribe_reg_di:		; Sin tocar las interrupciones
	ld b,a			;96e5
	ld a,(0c429h)		;96e6   ; 0xC429 el puerto del VDP
	inc a			;96e9
	ld c,a			;96ea
	ld a,b			;96eb
	out (c),a		;96ec
	ld a,080h		;96ee
	or e			;96f0
	out (c),a		;96f1
	ret			;96f3
espera_cuadro:		; Hasta la siguiente interrupcion
	push af			;96f4
	xor a			;96f5
	ld (0cc3dh),a		;96f6   ; 0xCC3D ha pasado un cuadro
espera_cuadro_96F9:
	ld a,(0cc3dh)		;96f9   ; 0xCC3D ha pasado un cuadro
	and a			;96fc
	jr z,espera_cuadro_96F9		;96fd
	pop af			;96ff
	ret			;9700
espera_linea:		; Hasta que el haz pase por la linea del corte
	push af			;9701
	xor a			;9702
	ld (0dd43h),a		;9703   ; 0xDD43 ha pasado por la linea del corte
espera_linea_9706:
	ld a,(0dd43h)		;9706   ; 0xDD43 ha pasado por la linea del corte
	and a			;9709
	jr z,espera_linea_9706		;970a
	pop af			;970c
pon_linea_de_corte:		; Por debajo de la bola, si cabe
	di			;970d
	push af			;970e   ; guarda los registros
	push bc			;970f
	push de			;9710
	push hl			;9711
	ld a,(0d09dh)		;9712   ; 0xD09D linea en la que se corta la pantalla
	ld h,a			;9715
	call se_ve_la_linea		;9716   ; acarreo si la Y de H esta fuera de lo que se ve
	jr c,pon_linea_de_corte_9739		;9719
	ld a,(0d09dh)		;971b   ; 0xD09D linea en la que se corta la pantalla
	ld b,a			;971e
	ld a,(0c0ebh)		;971f   ; 0xC0EB la linea que se ve arriba
	sub b			;9722
	jr nc,pon_linea_de_corte_9727		;9723
	neg		;9725   ; en positivo
pon_linea_de_corte_9727:
	cp 019h		;9727   ; la bola esta cerca del borde de arriba?
	jr c,pon_linea_de_corte_9739		;9729
	ld a,(0c0ebh)		;972b   ; 0xC0EB la linea que se ve arriba
	add a,0d4h		;972e
	sub b			;9730
	jr nc,pon_linea_de_corte_9735		;9731
	neg		;9733   ; en positivo
pon_linea_de_corte_9735:
	cp 019h		;9735   ; o del de abajo?
	jr nc,pon_linea_de_corte_9741		;9737
pon_linea_de_corte_9739:
	ld a,(0c0ebh)		;9739   ; 0xC0EB la linea que se ve arriba
	add a,019h		;973c   ; entonces, en la linea 25
	ld (0d09dh),a		;973e   ; 0xD09D linea en la que se corta la pantalla
pon_linea_de_corte_9741:
	ld a,(0d09dh)		;9741   ; 0xD09D linea en la que se corta la pantalla
	ld e,013h		;9744   ; R#19
	call escribe_reg		;9746   ; r#E = A
	ei			;9749
	pop hl			;974a   ; los recupera
	pop de			;974b
	pop bc			;974c
	pop af			;974d
	ret			;974e
espera_b:		; B cuadros
	call espera_cuadro		;974f   ; hasta la siguiente interrupcion
	djnz espera_b		;9752   ; b cuadros
	ret			;9754
pon_banco:		; A: el que se ve en 0x4000
	di			;9755
	ld (0d3b5h),a		;9756   ; 0xD3B5 el banco que hay en 0x4000
	ld (06000h),a		;9759   ; 0x6000 el banco de 0x4000
	ei			;975c
	ret			;975d
vuelve_al_banco:		; El que habia antes de la interrupcion
	di			;975e
	push af			;975f
	ld a,(0d3b5h)		;9760   ; 0xD3B5 el banco que hay en 0x4000
	ld (06000h),a		;9763   ; 0x6000 el banco de 0x4000
	pop af			;9766
	ei			;9767
	ret			;9768
suena:		; A: la pista. Salta al banco 2 y vuelve
	push bc			;9769
	ld b,a			;976a
	ld a,(0d3b5h)		;976b   ; 0xD3B5 el banco que hay en 0x4000
	push af			;976e
	ld a,002h		;976f   ; banco 2
	call pon_banco		;9771   ; a
	ld a,b			;9774
	call 04b03h		;9775   ; b02 e_suena
	pop af			;9778
	call pon_banco		;9779   ; a
	pop bc			;977c
	ret			;977d
azar:		; Once vueltas: cada una mete un bit que sale de otros cuatro
	push bc			;977e
	push hl			;977f
	ld b,00bh		;9780   ; once bits
	ld hl,(0d31ah)		;9782   ; 0xD31A el azar
azar_9785:
	add hl,hl			;9785
	rla			;9786
	rla			;9787
	xor l			;9788
	rla			;9789
	xor l			;978a
	srl a		;978b   ; entre 2
	srl a		;978d   ; entre 4
	cpl			;978f
	and 001h		;9790
	or l			;9792
	ld l,a			;9793
	djnz azar_9785		;9794
	ld (0d31ah),hl		;9796   ; 0xD31A el azar
	pop hl			;9799
	pop bc			;979a
	ret			;979b

; ----------------------------------------------------------------------
; ===== EL CAMPO, QUE CORRE =====
; ----------------------------------------------------------------------
campo_en_blanco:		; Sube el campo de la memoria y lo deja listo
	ld de,0c429h		;979c   ; 0xC429 el puerto del VDP
	ld (0c0f2h),de		;979f   ; 0xC0F2 por que fila va el mapa
	ld a,001h		;97a3   ; hoyo alto
	ld (0c0eah),a		;97a5   ; 0xC0EA si el hoyo es alto (39 filas) o no (27)
	ld l,000h		;97a8
	ld b,01bh		;97aa   ; 27 filas
campo_en_blanco_fila:		; Una fila cada vez
	ld a,(0c0ebh)		;97ac   ; 0xC0EB la linea que se ve arriba
	sub 008h		;97af
	srl a		;97b1   ; entre 2
	srl a		;97b3   ; entre 4
	srl a		;97b5   ; entre 8
	ld h,a			;97b7
	call columna_del_marcador		;97b8   ; diez casillas lisas
	xor a			;97bb
	call corre_ocho		;97bc   ; una fila de casillas. Acarreo si no hay mas campo
	djnz campo_en_blanco_fila		;97bf   ; una fila cada vez
	call marco_del_marcador		;97c1   ; borra el marcador y pinta los bordes
	and a			;97c4
	ret			;97c5
columna_del_marcador:		; Diez casillas lisas
	ld a,(0cc3ah)		;97c6   ; 0xCC3A de que hoja salen las casillas: 0 el campo, 1 la golfista, 2 el marcador, 3 las letras
	push af			;97c9
	push bc			;97ca
	push hl			;97cb
	ld a,002h		;97cc   ; la del marcador
	ld (0cc3ah),a		;97ce   ; 0xCC3A de que hoja salen las casillas: 0 el campo, 1 la golfista, 2 el marcador, 3 las letras
	ld de,097e5h		;97d1
	ld b,00ah		;97d4   ; diez casillas
columna_del_marcador_97D6:
	ld a,(de)			;97d6
	call casilla		;97d7   ; a
	inc de			;97da
	inc l			;97db
	djnz columna_del_marcador_97D6		;97dc
	pop hl			;97de
	pop bc			;97df
	pop af			;97e0
	ld (0cc3ah),a		;97e1   ; 0xCC3A de que hoja salen las casillas: 0 el campo, 1 la golfista, 2 el marcador, 3 las letras
	ret			;97e4

; ----------------------------------------------------------------------
; DATOS x_fila_vacia: Una fila del marcador, vacia
;   0x97e5..0x97ef  (10 bytes)
DATA_x_fila_vacia:
	defb 0f2h,09fh,09fh,09fh,09fh,09fh,09fh,09fh,09fh,00fh	; 97e5  ..........

; ======================================================================
; CODIGO 0x97ef..0x99ce  (479 bytes)
; ======================================================================


repinta_campo:		; Desde la fila que toque
	xor a			;97ef
	ld (0c0ebh),a		;97f0   ; 0xC0EB la linea que se ve arriba
	ld (0cc3ah),a		;97f3   ; 0xCC3A de que hoja salen las casillas: 0 el campo, 1 la golfista, 2 el marcador, 3 las letras
	call apaga		;97f6   ; la pantalla
	ld b,000h		;97f9
	ld c,017h		;97fb   ; R#23
	call 00047h		;97fd   ; BIOS WRTVDP - Writes data in the VDP-register | WRTVDP
	ld de,(0c0f2h)		;9800   ; 0xC0F2 por que fila va el mapa
	call pinta_mapa		;9804   ; 27 filas de 21 casillas, desde DE
	call enciende		;9807   ; la pantalla
	jp pon_bandera		;980a   ; la del agujero, en el hoyo o en el green
pinta_campo_entero:		; Desde arriba, sin correr
	xor a			;980d
	ld (0c0ebh),a		;980e   ; 0xC0EB la linea que se ve arriba
	ld (0cc3ah),a		;9811   ; 0xCC3A de que hoja salen las casillas: 0 el campo, 1 la golfista, 2 el marcador, 3 las letras
	ld (0d66ch),a		;9814   ; 0xD66C lo que ha corrido el campo hacia abajo
	ld b,a			;9817
	ld c,017h		;9818
	call 00047h		;981a   ; BIOS WRTVDP - Writes data in the VDP-register | WRTVDP
	ld de,0c0f6h		;981d   ; 0xC0F6 el mapa del hoyo, en filas de 21
	ld (0c0f2h),de		;9820   ; 0xC0F2 por que fila va el mapa
	ld a,(0c0eah)		;9824   ; 0xC0EA si el hoyo es alto (39 filas) o no (27)
	and a			;9827   ; ¿hoyo corto?
	jr z,pinta_mapa		;9828   ; 27 filas de 21 casillas, desde DE
	ld a,060h		;982a   ; los altos empiezan 96 lineas mas abajo
	ld (0d66ch),a		;982c   ; 0xD66C lo que ha corrido el campo hacia abajo
	ld de,0c1f2h		;982f   ; 0xC1F2 el mapa del hoyo, desde la fila 12
	ld (0c0f2h),de		;9832   ; 0xC0F2 por que fila va el mapa
pinta_mapa:		; 27 filas de 21 casillas, desde DE
	ld hl,0000ah		;9836   ; fila 0, columna 10
	ld c,01bh		;9839   ; 27 filas
pinta_filas:		; C filas de 21
	ld b,015h		;983b   ; 21 casillas
pinta_filas_983D:
	ld a,(de)			;983d
	call casilla		;983e   ; a
	inc de			;9841
	inc l			;9842
	djnz pinta_filas_983D		;9843
	inc h			;9845
	ld l,00ah		;9846   ; desde la columna 10
	dec c			;9848
	jr nz,pinta_filas		;9849   ; c filas de 21
	ret			;984b
corre_al_hoyo_siguiente:		; Sube hasta el borde y entra en el que viene
	xor a			;984c   ; la hoja del campo
	ld (0cc3ah),a		;984d   ; 0xCC3A de que hoja salen las casillas: 0 el campo, 1 la golfista, 2 el marcador, 3 las letras
corre_hasta_arriba:		; Lo que quede de este
	call corre_ocho		;9850   ; una fila de casillas. Acarreo si no hay mas campo
	jr nc,corre_hasta_arriba		;9853   ; lo que quede de este
	ld a,(0c0edh)		;9855   ; 0xC0ED el hoyo, de 0 a 17
	cp 012h		;9858   ; ¿ya van los 18?
	ret nc			;985a
	ld a,(0d329h)		;985b   ; 0xD329 si es la demostracion
	and a			;985e   ; ¿es una partida?
	jr z,corre_carga_el_siguiente		;985f   ; ya no queda
	ld a,(0c0eah)		;9861   ; 0xC0EA si el hoyo es alto (39 filas) o no (27)
	and a			;9864   ; ¿hoyo corto?
	jr z,corre_carga_el_siguiente		;9865   ; ya no queda
	ld b,05ah		;9867   ; 90 cuadros
corre_hasta_arriba_9869:
	call espera_b_o_tecla		;9869   ; b cuadros, o hasta que se pulse
	cp 0ffh		;986c
	scf			;986e   ; se ha pulsado
	ret z			;986f
	ld a,b			;9870
	dec b			;9871
	and a			;9872
	jr nz,corre_hasta_arriba_9869		;9873
corre_carga_el_siguiente:		; Ya no queda: el otro
	call carga_hoyo		;9875   ; el mapa del hoyo, el del green y donde estan el agujero y el tee
	ld hl,0c32dh		;9878   ; 0xC32D el mapa, la ultima fila de un hoyo corto
	ld a,(0c0eah)		;987b   ; 0xC0EA si el hoyo es alto (39 filas) o no (27)
	and a			;987e   ; ¿hoyo corto?
	push af			;987f
	jr z,corre_carga_el_siguiente_9885		;9880
	ld hl,0c429h		;9882   ; 0xC429 el puerto del VDP
corre_carga_el_siguiente_9885:
	ld (0c0f2h),hl		;9885   ; 0xC0F2 por que fila va el mapa
	ld b,01bh		;9888
	ld a,001h		;988a   ; hoyo alto
	ld (0c0eah),a		;988c   ; 0xC0EA si el hoyo es alto (39 filas) o no (27)
	dec a			;988f
corre_27_filas:		; Una pantalla entera
	call corre_ocho		;9890   ; una fila de casillas. Acarreo si no hay mas campo
	djnz corre_27_filas		;9893   ; una pantalla entera
	pop af			;9895
	ld (0c0eah),a		;9896   ; 0xC0EA si el hoyo es alto (39 filas) o no (27)
	ld a,000h		;9899
	jr z,corre_27_filas_989F		;989b
	ld a,060h		;989d
corre_27_filas_989F:
	ld (0d66ch),a		;989f   ; 0xD66C lo que ha corrido el campo hacia abajo
	call pon_bandera		;98a2   ; la del agujero, en el hoyo o en el green
	and a			;98a5
	ret			;98a6
corre_ocho:		; Una fila de casillas. Acarreo si no hay mas campo
	push bc			;98a7
	ld b,a			;98a8
	xor a			;98a9   ; la hoja del campo
	ld (0cc3ah),a		;98aa   ; 0xCC3A de que hoja salen las casillas: 0 el campo, 1 la golfista, 2 el marcador, 3 las letras
	ld a,(0c0eah)		;98ad   ; 0xC0EA si el hoyo es alto (39 filas) o no (27)
	and a			;98b0   ; ¿hoyo corto?
	ld a,b			;98b1
	pop bc			;98b2
	scf			;98b3
	ret z			;98b4
	push hl			;98b5
	push de			;98b6
	push bc			;98b7
	push af			;98b8
	and a			;98b9
	jr z,corre_ocho_98C3		;98ba
	call corre_abajo		;98bc   ; una fila mas abajo, si la hay
	jr c,corre_ocho_98DB		;98bf
	jr corre_ocho_98C8		;98c1
corre_ocho_98C3:
	call corre_arriba		;98c3   ; una fila mas arriba, si la hay
	jr c,corre_ocho_98DB		;98c6
corre_ocho_98C8:
	pop af			;98c8
	ld c,004h		;98c9   ; cuatro veces dos lineas
corre_ocho_98CB:
	ld b,001h		;98cb   ; 1 cuadros
	call espera_b		;98cd   ; b cuadros
	call corre_dos		;98d0   ; dos lineas
	dec c			;98d3
	jr nz,corre_ocho_98CB		;98d4
	pop bc			;98d6
	pop de			;98d7
	pop hl			;98d8
	and a			;98d9
	ret			;98da
corre_ocho_98DB:
	pop af			;98db
	pop bc			;98dc
	pop de			;98dd
	pop hl			;98de
	scf			;98df   ; no hay mas campo
	ret			;98e0
corre_abajo:		; Una fila mas abajo, si la hay
	ld hl,(0c0f2h)		;98e1   ; 0xC0F2 por que fila va el mapa
	push hl			;98e4
	ld bc,0c1f2h		;98e5   ; 0xC1F2 el mapa del hoyo, desde la fila 12
	and a			;98e8
	sbc hl,bc		;98e9
	pop hl			;98eb
	scf			;98ec
	ret z			;98ed
	ld bc,00015h		;98ee   ; una fila de 21
	add hl,bc			;98f1
	ld (0c0f2h),hl		;98f2   ; 0xC0F2 por que fila va el mapa
	ld de,00222h		;98f5   ; 26 filas mas abajo: la que asoma
	add hl,de			;98f8
	ex de,hl			;98f9
	ld a,(0c0ebh)		;98fa   ; 0xC0EB la linea que se ve arriba
	add a,0d8h		;98fd   ; 216 lineas
	ld l,00ah		;98ff
	srl a		;9901   ; entre 2
	srl a		;9903   ; entre 4
	srl a		;9905   ; entre 8
	ld h,a			;9907
	ld c,001h		;9908
	call pinta_filas		;990a   ; c filas de 21
	and a			;990d
	ret			;990e
corre_arriba:		; Una fila mas arriba, si la hay
	ld hl,(0c0f2h)		;990f   ; 0xC0F2 por que fila va el mapa
	push hl			;9912
	ld bc,0c0f6h		;9913   ; 0xC0F6 el mapa del hoyo, en filas de 21
	sbc hl,bc		;9916
	pop hl			;9918
	scf			;9919   ; ya esta arriba del todo
	ret z			;991a
	ld bc,00015h		;991b
	and a			;991e
	sbc hl,bc		;991f
	ld (0c0f2h),hl		;9921   ; 0xC0F2 por que fila va el mapa
	ex de,hl			;9924
	ld a,(0c0ebh)		;9925   ; 0xC0EB la linea que se ve arriba
	sub 008h		;9928
	ld l,00ah		;992a
	srl a		;992c   ; entre 2
	srl a		;992e   ; entre 4
	srl a		;9930   ; entre 8
	ld h,a			;9932
	ld c,001h		;9933
	call pinta_filas		;9935   ; c filas de 21
	and a			;9938
	ret			;9939
corre_dos:		; Dos lineas: R#23
	push af			;993a
	push bc			;993b
	push hl			;993c
	and a			;993d
	ld a,(0c0ebh)		;993e   ; 0xC0EB la linea que se ve arriba
	jr z,corre_dos_9951		;9941
	inc a			;9943
	inc a			;9944
	push af			;9945
	ld a,(0d66ch)		;9946   ; 0xD66C lo que ha corrido el campo hacia abajo
	inc a			;9949
	inc a			;994a
	ld (0d66ch),a		;994b   ; 0xD66C lo que ha corrido el campo hacia abajo
	pop af			;994e
	jr corre_dos_995D		;994f
corre_dos_9951:
	dec a			;9951
	dec a			;9952
	push af			;9953
	ld a,(0d66ch)		;9954   ; 0xD66C lo que ha corrido el campo hacia abajo
	dec a			;9957
	dec a			;9958
	ld (0d66ch),a		;9959   ; 0xD66C lo que ha corrido el campo hacia abajo
	pop af			;995c
corre_dos_995D:
	ld (0c0ebh),a		;995d   ; 0xC0EB la linea que se ve arriba
	ld b,a			;9960
	ld c,017h		;9961   ; R#23
	call 00047h		;9963   ; BIOS WRTVDP - Writes data in the VDP-register | WRTVDP
	pop hl			;9966
	pop bc			;9967
	pop af			;9968
	ret			;9969
mira_el_campo:		; Con la direccion hacia abajo desde el ultimo palo: ensena el hoyo hasta el final, y espera
	call quita_flecha		;996a   ; devuelve lo que habia debajo
	ld a,(0c0ddh)		;996d   ; 0xC0DD a quien le toca: 0 o 1
	push af			;9970
	xor a			;9971   ; juega el 1
	ld (0c0ddh),a		;9972   ; 0xC0DD a quien le toca: 0 o 1
	call quita_bola		;9975   ; devuelve lo que habia debajo
	ld a,001h		;9978   ; juega el 2
	ld (0c0ddh),a		;997a   ; 0xC0DD a quien le toca: 0 o 1
	call quita_bola		;997d   ; devuelve lo que habia debajo
	pop af			;9980
	ld (0c0ddh),a		;9981   ; 0xC0DD a quien le toca: 0 o 1
mira_el_campo_9984:
	xor a			;9984
	call corre_ocho		;9985   ; una fila de casillas. Acarreo si no hay mas campo
	jr nc,mira_el_campo_9984		;9988
	xor a			;998a
	ld (0d66ch),a		;998b   ; 0xD66C lo que ha corrido el campo hacia abajo
	call pon_bandera		;998e   ; la del agujero, en el hoyo o en el green
	call pinta_marcador		;9991   ; los puntos, los golpes y el viento
	ld de,099ceh		;9994   ; PUSH TRIGER KEY
	ld hl,00e02h		;9997   ; fila 14, columna 2
	call letrero		;999a   ; DE
mira_el_campo_999D:
	call cambia_el_viento		;999d   ; cada 180 cuadros, si el azar cae cerca de lo que hay
	call mando		;99a0   ; a
	jr z,mira_el_campo_999D		;99a3
	cp 0ffh		;99a5   ; ¿el boton?
	jr nz,mira_el_campo_999D		;99a7
	call borra_marcador		;99a9   ; 64 x 256 puntos, azules
mira_el_campo_99AC:
	ld a,001h		;99ac
	call corre_ocho		;99ae   ; una fila de casillas. Acarreo si no hay mas campo
	jr nc,mira_el_campo_99AC		;99b1
	ld a,060h		;99b3
	ld (0d66ch),a		;99b5   ; 0xD66C lo que ha corrido el campo hacia abajo
	ld hl,0d65dh		;99b8   ; 0xD65D sitio en el que se vio
	ld (hl),000h		;99bb
	ld de,0d65eh		;99bd   ; 0xD65E sitio en el que se vio
	ld bc,00003h		;99c0
	ldir		;99c3   ; copiado
	call pinta_la_bola		;99c5   ; donde toque, mas grande cuanto mas alta
	call gira_A70D		;99c8
	jp espera_a_soltar		;99cb   ; hasta que no se pulse nada

; ----------------------------------------------------------------------
; DATOS x_push_triger: "PUSH TRIGER KEY", con una G de menos
;   0x99ce..0x99e1  (19 bytes)
DATA_x_push_triger:
	defb 09fh,050h,055h,053h,048h,00ah,054h,052h,049h,047h,045h,052h,00ah,09fh,09fh,04bh	; 99ce  .PUSH.TRIGER...K
	defb 045h,059h,0ffh	; 99de

; ======================================================================
; CODIGO 0x99e1..0x9b0d  (300 bytes)
; ======================================================================


acerca_el_green:		; Cambia a la vista de cerca
	ld a,(0d3b5h)		;99e1   ; 0xD3B5 el banco que hay en 0x4000
	push af			;99e4
	xor a			;99e5   ; la hoja del campo
	ld (0cc3ah),a		;99e6   ; 0xCC3A de que hoja salen las casillas: 0 el campo, 1 la golfista, 2 el marcador, 3 las letras
	ld (0d683h),a		;99e9   ; 0xD683 si esta pintada la bola del 1
	ld (0d684h),a		;99ec   ; 0xD684 si esta pintada la bola del 2
	inc a			;99ef
	ld (0c0e4h),a		;99f0   ; 0xC0E4 si se ve el green de cerca
	call carga_hoja_del_green		;99f3   ; las casillas de la vista de cerca
	call apaga		;99f6   ; la pantalla
	ld de,0d3b9h		;99f9   ; 0xD3B9 el mapa del green, de cerca
	ld hl,0000ah		;99fc
	call con_scroll		;99ff   ; HL
	ld c,01bh		;9a02
	call pinta_filas		;9a04   ; c filas de 21
	call enciende		;9a07   ; la pantalla
	call pon_bandera		;9a0a   ; la del agujero, en el hoyo o en el green
	call pinta_marcador		;9a0d   ; los puntos, los golpes y el viento
	pop af			;9a10
	jp pon_banco		;9a11   ; a
aleja_el_green:		; Vuelve a la vista del hoyo entero
	ld a,(0d3b5h)		;9a14   ; 0xD3B5 el banco que hay en 0x4000
	push af			;9a17
	call carga_hoja_del_campo		;9a18   ; la de EAST o la de WEST
	xor a			;9a1b   ; la hoja del campo
	ld (0cc3ah),a		;9a1c   ; 0xCC3A de que hoja salen las casillas: 0 el campo, 1 la golfista, 2 el marcador, 3 las letras
	ld (0d683h),a		;9a1f   ; 0xD683 si esta pintada la bola del 1
	ld (0d684h),a		;9a22   ; 0xD684 si esta pintada la bola del 2
	ld (0c0e4h),a		;9a25   ; 0xC0E4 si se ve el green de cerca
	ld (0d694h),a		;9a28   ; 0xD694 si se acaba de ver el green de cerca
	call marco_del_marcador		;9a2b   ; borra el marcador y pinta los bordes
	call repinta_campo		;9a2e   ; desde la fila que toque
	pop af			;9a31
	jp pon_banco		;9a32   ; a
corre_varias:		; B filas
	push af			;9a35
	push bc			;9a36
	ld a,(0c0ddh)		;9a37   ; 0xC0DD a quien le toca: 0 o 1
	push af			;9a3a
	xor a			;9a3b   ; juega el 1
	ld (0c0ddh),a		;9a3c   ; 0xC0DD a quien le toca: 0 o 1
	call quita_bola		;9a3f   ; devuelve lo que habia debajo
	ld a,001h		;9a42   ; juega el 2
	ld (0c0ddh),a		;9a44   ; 0xC0DD a quien le toca: 0 o 1
	call quita_bola		;9a47   ; devuelve lo que habia debajo
	pop af			;9a4a
	ld (0c0ddh),a		;9a4b   ; 0xC0DD a quien le toca: 0 o 1
	call borra_marcador		;9a4e   ; 64 x 256 puntos, azules
	pop bc			;9a51
	pop af			;9a52
corre_varias_9A53:
	call corre_ocho		;9a53   ; una fila de casillas. Acarreo si no hay mas campo
	jr c,corre_varias_9A5A		;9a56
	djnz corre_varias_9A53		;9a58
corre_varias_9A5A:
	call pon_bandera		;9a5a   ; la del agujero, en el hoyo o en el green
	ld a,(0c0ddh)		;9a5d   ; 0xC0DD a quien le toca: 0 o 1
	push af			;9a60
	and a			;9a61   ; ¿juega el 1?
	ld a,000h		;9a62
	jr nz,corre_varias_9A67		;9a64
	inc a			;9a66
corre_varias_9A67:
	ld (0c0ddh),a		;9a67   ; 0xC0DD a quien le toca: 0 o 1
	call pinta_la_bola		;9a6a   ; donde toque, mas grande cuanto mas alta
	pop af			;9a6d
	ld (0c0ddh),a		;9a6e   ; 0xC0DD a quien le toca: 0 o 1
	call pinta_la_bola		;9a71   ; donde toque, mas grande cuanto mas alta
	jp gira_A70D		;9a74

; ----------------------------------------------------------------------
; ===== LA GOLFISTA =====
; ----------------------------------------------------------------------
marco_de_la_golfista:		; El hueco en el que sale
	call borra_marcador		;9a77   ; 64 x 256 puntos, azules
	call pinta_marcador		;9a7a   ; los puntos, los golpes y el viento
	call pinta_la_barra_y_el_palo		;9a7d   ; POWER, CURVE, CLUB y LIE
	ld hl,0cc3eh		;9a80   ; 0xCC3E lo que hay puesto de la golfista
	ld de,0cc3fh		;9a83
	ld bc,00037h		;9a86   ; 56 casillas
	ld (hl),0ffh		;9a89   ; ninguna puesta
	ldir		;9a8b   ; copiado
	call marco_arriba_y_abajo		;9a8d   ; el cielo y la hierba
	call quita_flecha		;9a90   ; devuelve lo que habia debajo
	xor a			;9a93   ; sin poner
	ld (0d5f3h),a		;9a94   ; 0xD5F3 si esta puesta la marca del efecto
	inc a			;9a97
	ld (0cc3ah),a		;9a98   ; 0xCC3A de que hoja salen las casillas: 0 el campo, 1 la golfista, 2 el marcador, 3 las letras
	ret			;9a9b
anima_golfista:		; Cuatro series: el putter, el sand wedge, el golpe flojo y el fuerte
	call marco_de_la_golfista		;9a9c   ; el hueco en el que sale
	ld hl,09b42h		;9a9f   ; el putter
	ld a,(0c0e0h)		;9aa2   ; 0xC0E0 el palo
	cp 011h		;9aa5   ; el 17 y el 18
	jr nc,anima_otra		;9aa7   ; dibujo y cuadros, hasta un FF
	ld hl,09b33h		;9aa9   ; el wedge pequeno
	cp 00fh		;9aac   ; ¿el PW?
	jr nc,anima_otra		;9aae   ; dibujo y cuadros, hasta un FF
	ld a,(0c0e1h)		;9ab0   ; con menos de 20 de potencia
	cp 014h		;9ab3   ; menos de 20?
	jr c,anima_otra		;9ab5   ; dibujo y cuadros, hasta un FF
	ld hl,09b22h		;9ab7
	cp 023h		;9aba   ; con menos de 35
	jr c,anima_otra		;9abc   ; dibujo y cuadros, hasta un FF
	ld hl,09b0dh		;9abe
anima_otra:		; Dibujo y cuadros, hasta un FF
	push hl			;9ac1
	ld a,(hl)			;9ac2
	call pinta_golfista		;9ac3   ; a
	pop hl			;9ac6
	inc hl			;9ac7
	ld b,(hl)			;9ac8
	inc hl			;9ac9
	call espera_b		;9aca   ; b cuadros
	ld a,(hl)			;9acd
	inc a			;9ace
	jr nz,anima_otra		;9acf   ; dibujo y cuadros, hasta un FF
	ld a,002h		;9ad1   ; banco 2
	call pon_banco		;9ad3   ; y al dar, el sonido del golpe
	ld b,00fh		;9ad6   ; el de la arena
	ld a,(0cc76h)		;9ad8   ; 0xCC76 donde esta la bola: 1 el tee, 2 rough, 3 bunker, 4 agua, 5 fuera, 7 green, 8 dentro
	cp 003h		;9adb   ; en la arena suena distinto
	jr z,anima_otra_9B04		;9add
	ld b,014h		;9adf   ; el del putter
	ld a,(0c0e0h)		;9ae1   ; 0xC0E0 el palo
	cp 011h		;9ae4   ; ¿el putter?
	jr nc,anima_otra_9B04		;9ae6   ; y con el putter
	ld b,00eh		;9ae8   ; el de las maderas
	cp 006h		;9aea   ; ¿un hierro?
	jr c,anima_otra_9AF0		;9aec
	ld b,012h		;9aee   ; con efecto hacia atras suena mas seco
anima_otra_9AF0:
	ld a,(0c0e1h)		;9af0   ; 0xC0E1 la potencia, de 0 a 47
	cp 014h		;9af3   ; menos de 20?
	jr c,anima_otra_9B04		;9af5
	ld a,(0d66eh)		;9af7   ; 0xD66E la barra del efecto
	cp 014h		;9afa   ; sin efecto hacia atras
	jr nc,anima_otra_9B04		;9afc
	dec b			;9afe
	cp 008h		;9aff   ; mucho efecto
	jr c,anima_otra_9B04		;9b01
	dec b			;9b03
anima_otra_9B04:
	ld a,b			;9b04
	call suena		;9b05   ; a
	ld a,001h		;9b08
	jp pon_banco		;9b0a   ; a

; ----------------------------------------------------------------------
; DATOS t_golpe_fuerte: La golfista: dibujo y cuadros, hasta un FF
;   0x9b0d..0x9b22  (21 bytes)
DATA_t_golpe_fuerte:
	defb 000h,010h,001h,008h,002h,008h,003h,00ch,004h,012h,005h,004h,006h,004h,007h,004h	; 9b0d  ................
	defb 008h,004h,009h,001h,0ffh	; 9b1d

; ----------------------------------------------------------------------
; DATOS t_golpe_medio: Lo mismo, con menos vuelta
;   0x9b22..0x9b33  (17 bytes)
DATA_t_golpe_medio:
	defb 000h,010h,001h,008h,002h,00ah,003h,012h,005h,004h,006h,005h,007h,006h,008h,001h	; 9b22  ................
	defb 0ffh	; 9b32

; ----------------------------------------------------------------------
; DATOS t_golpe_corto: Lo mismo, para el golpe flojo
;   0x9b33..0x9b42  (15 bytes)
DATA_t_golpe_corto:
	defb 000h,010h,001h,008h,002h,00ah,003h,012h,005h,007h,006h,006h,007h,001h,0ffh	; 9b33  ...............

; ----------------------------------------------------------------------
; DATOS t_golpe_putter: Lo mismo, con el putter
;   0x9b42..0x9b4b  (9 bytes)
DATA_t_golpe_putter:
	defb 00ah,018h,00bh,012h,00ah,006h,00ch,001h,0ffh	; 9b42  .........

; ======================================================================
; CODIGO 0x9b4b..0x9bab  (96 bytes)
; ======================================================================


pinta_golfista:		; A: el dibujo. Solo cambia las casillas distintas
	add a,a			;9b4b   ; x2
	ld e,a			;9b4c
	ld d,000h		;9b4d
	ld hl,09babh		;9b4f
	add hl,de			;9b52   ; dos bytes por dibujo
	ld e,(hl)			;9b53
	inc hl			;9b54
	ld d,(hl)			;9b55
	ld hl,00d01h		;9b56   ; fila 13, columna 1
	call con_scroll		;9b59   ; HL
	ld c,007h		;9b5c   ; siete filas
	ld ix,0cc3eh		;9b5e   ; 0xCC3E lo que hay puesto de la golfista
pinta_golfista_9B62:
	ld b,008h		;9b62   ; de ocho casillas
pinta_golfista_9B64:
	ld a,(de)			;9b64
	cp (ix+000h)		;9b65   ; ¿ya esta puesta?
	jr z,pinta_golfista_9B70		;9b68
	ld (ix+000h),a		;9b6a
	call casilla		;9b6d   ; a
pinta_golfista_9B70:
	inc de			;9b70
	inc ix		;9b71
	inc l			;9b73
	djnz pinta_golfista_9B64		;9b74
	ld l,001h		;9b76
	inc h			;9b78
	ld a,h			;9b79
	cp 020h		;9b7a   ; da la vuelta a la pagina?
	jr c,pinta_golfista_9B80		;9b7c
	ld h,000h		;9b7e
pinta_golfista_9B80:
	dec c			;9b80
	jr nz,pinta_golfista_9B62		;9b81
	ret			;9b83
marco_arriba_y_abajo:		; El cielo y la hierba
	ld a,001h		;9b84   ; la de la golfista
	ld (0cc3ah),a		;9b86   ; 0xCC3A de que hoja salen las casillas: 0 el campo, 1 la golfista, 2 el marcador, 3 las letras
	ld hl,00c01h		;9b89
	call con_scroll		;9b8c   ; HL
	ld b,008h		;9b8f
	xor a			;9b91
	call ocho_iguales		;9b92   ; ocho veces la misma casilla
	ld a,002h		;9b95   ; la del marcador
	ld (0cc3ah),a		;9b97   ; 0xCC3A de que hoja salen las casillas: 0 el campo, 1 la golfista, 2 el marcador, 3 las letras
	ld hl,01401h		;9b9a
	call con_scroll		;9b9d   ; HL
	ld b,008h		;9ba0
	ld a,02ch		;9ba2   ; casilla 0x2C
ocho_iguales:		; Ocho veces la misma casilla
	call casilla		;9ba4   ; a
	inc l			;9ba7
	djnz ocho_iguales		;9ba8   ; ocho veces la misma casilla
	ret			;9baa

; ----------------------------------------------------------------------
; DATOS t_golfista: Donde esta cada uno de los 13 dibujos
;   0x9bab..0x9bc5  (26 bytes)
DATA_t_golfista:
	defb 0c5h,09bh,0fdh,09bh,035h,09ch,06dh,09ch,0a5h,09ch,0ddh,09ch,015h,09dh,04dh,09dh	; 9bab  ....5.m.......M.
	defb 085h,09dh,0bdh,09dh,0f5h,09dh,02dh,09eh,065h,09eh	; 9bbb  ......-.e.

; ----------------------------------------------------------------------
; DATOS d_golfista: Los 13, de 7 filas de 8 casillas de su hoja
;   0x9bc5..0x9e9d  (728 bytes)
DATA_d_golfista:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,002h,000h,000h,000h	; 9bc5  ................
	defb 000h,000h,000h,003h,004h,005h,000h,000h,000h,000h,000h,006h,007h,008h,000h,000h	; 9bd5  ................
	defb 000h,000h,000h,009h,00ah,00bh,000h,000h,000h,000h,000h,00ch,00dh,00eh,000h,000h	; 9be5  ................
	defb 000h,000h,000h,00fh,010h,011h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9bf5  ................
	defb 000h,000h,000h,001h,002h,000h,000h,000h,000h,000h,000h,012h,013h,014h,000h,000h	; 9c05  ................
	defb 000h,000h,000h,015h,016h,017h,000h,000h,000h,000h,000h,018h,019h,000h,000h,000h	; 9c15  ................
	defb 000h,000h,01ah,01bh,01ch,01dh,000h,000h,000h,01eh,01fh,020h,021h,011h,000h,000h	; 9c25  ........... !...
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,002h,000h,000h,000h	; 9c35  ................
	defb 022h,023h,000h,024h,025h,026h,000h,000h,000h,027h,028h,029h,02ah,02bh,000h,000h	; 9c45  "#.$%&...'()*+..
	defb 000h,000h,000h,02ch,02dh,000h,000h,000h,000h,000h,000h,02eh,02fh,030h,000h,000h	; 9c55  ...,-......./0..
	defb 000h,000h,000h,020h,021h,011h,000h,000h,000h,000h,000h,000h,031h,032h,000h,000h	; 9c65  ... !.......12..
	defb 000h,000h,033h,034h,035h,000h,000h,000h,000h,000h,036h,037h,038h,026h,000h,000h	; 9c75  ..345.....678&..
	defb 000h,000h,000h,039h,03ah,02bh,000h,000h,000h,000h,000h,02ch,03bh,000h,000h,000h	; 9c85  ...9:+.....,....
	defb 000h,000h,000h,03ch,03dh,000h,000h,000h,000h,000h,000h,020h,03eh,03fh,000h,000h	; 9c95  ...<=...... >?..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,040h,041h,042h,042h,043h	; 9ca5  ...........@ABBC
	defb 000h,000h,000h,044h,045h,026h,000h,000h,000h,000h,000h,046h,047h,02bh,000h,000h	; 9cb5  ...DE&.....FG+..
	defb 000h,000h,000h,02ch,049h,000h,000h,000h,000h,000h,000h,04ah,04bh,000h,000h,000h	; 9cc5  ...,I......JK...
	defb 000h,000h,000h,020h,04ch,04dh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9cd5  ... LM..........
	defb 000h,04eh,000h,000h,04fh,000h,000h,000h,000h,000h,050h,051h,052h,053h,000h,000h	; 9ce5  .N..O.....PQRS..
	defb 000h,000h,054h,055h,056h,057h,000h,000h,000h,000h,000h,058h,059h,05ah,000h,000h	; 9cf5  ..TUVW.....XYZ..
	defb 000h,000h,000h,05bh,05ch,05dh,000h,000h,000h,000h,000h,05eh,05fh,060h,000h,000h	; 9d05  ...[\].....^_`..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0c5h,000h,000h,000h	; 9d15  ................
	defb 000h,000h,000h,061h,062h,000h,000h,000h,000h,000h,000h,063h,064h,065h,000h,000h	; 9d25  ...ab......cde..
	defb 000h,000h,000h,066h,067h,068h,000h,000h,000h,000h,000h,069h,06ah,06bh,000h,000h	; 9d35  ...fgh.....ijk..
	defb 000h,000h,000h,06ch,06dh,06eh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9d45  ...lmn..........
	defb 000h,000h,000h,000h,0c6h,000h,000h,06fh,000h,000h,000h,070h,071h,000h,072h,073h	; 9d55  .......o...pq.rs
	defb 000h,000h,000h,074h,075h,076h,077h,000h,000h,000h,000h,000h,078h,079h,000h,000h	; 9d65  ...tuvw.....xy..
	defb 000h,000h,000h,000h,07ah,07bh,000h,000h,000h,000h,000h,07ch,07dh,07eh,000h,000h	; 9d75  ....z{.....|}~..
	defb 000h,000h,07fh,080h,081h,000h,000h,000h,000h,000h,000h,082h,083h,084h,085h,000h	; 9d85  ................
	defb 000h,000h,000h,086h,087h,088h,000h,000h,000h,000h,000h,089h,08ah,08bh,000h,000h	; 9d95  ................
	defb 000h,000h,000h,000h,08ch,08dh,000h,000h,000h,000h,000h,000h,08eh,08fh,000h,000h	; 9da5  ................
	defb 000h,000h,000h,090h,091h,07eh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9db5  .....~..........
	defb 000h,000h,092h,093h,094h,000h,000h,000h,000h,000h,000h,095h,096h,097h,000h,000h	; 9dc5  ................
	defb 000h,000h,000h,098h,099h,09ah,000h,000h,000h,000h,000h,000h,09bh,09ch,000h,000h	; 9dd5  ................
	defb 000h,000h,000h,000h,09dh,09eh,000h,000h,000h,000h,000h,09fh,0a0h,07eh,000h,000h	; 9de5  .............~..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9df5  ................
	defb 000h,000h,000h,0a1h,0a2h,0a3h,000h,000h,000h,000h,000h,0a4h,0a5h,0a6h,000h,000h	; 9e05  ................
	defb 000h,000h,000h,0a7h,0a8h,0a9h,000h,000h,000h,000h,000h,0aah,0abh,000h,000h,000h	; 9e15  ................
	defb 000h,000h,000h,0ach,0adh,0aeh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9e25  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0a1h,0a2h,0a3h,000h,000h	; 9e35  ................
	defb 000h,000h,000h,0afh,0b0h,0b1h,000h,000h,000h,000h,000h,0b2h,0b3h,0a9h,000h,000h	; 9e45  ................
	defb 000h,000h,000h,0b4h,0b5h,0b6h,000h,000h,000h,000h,000h,0b7h,0b8h,0aeh,000h,000h	; 9e55  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9e65  ................
	defb 000h,000h,000h,0b9h,0bah,0bbh,000h,000h,000h,000h,000h,0bch,0bdh,0beh,000h,000h	; 9e75  ................
	defb 000h,000h,000h,0a7h,0bfh,0c0h,000h,000h,000h,000h,000h,0c1h,0c2h,0c3h,000h,000h	; 9e85  ................
	defb 000h,000h,000h,0ach,0b8h,0c4h,000h,000h	; 9e95  ........

; ======================================================================
; CODIGO 0x9e9d..0xa04c  (431 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== EL MARCADOR =====
; ----------------------------------------------------------------------
pinta_marcador:		; Los puntos, los golpes y el viento
	ld a,002h		;9e9d   ; la del marcador
	ld (0cc3ah),a		;9e9f   ; 0xCC3A de que hoja salen las casillas: 0 el campo, 1 la golfista, 2 el marcador, 3 las letras
	ld de,0a04ch		;9ea2   ; el marco y los letreros
	ld hl,00001h		;9ea5
	ld c,00ch		;9ea8   ; doce filas
	call con_scroll		;9eaa   ; HL
	call c_filas_de_ocho		;9ead   ; c filas de ocho casillas
	call pinta_viento		;9eb0   ; o la cuesta, en el green
	call pinta_puntos		;9eb3   ; lo de cada uno contra el par, con su signo
	jp pinta_golpes		;9eb6   ; los de este hoyo
pinta_viento:		; O la cuesta, en el green
	ld de,0a0ach		;9eb9   ; GREEN
	ld a,(0c0e4h)		;9ebc   ; 0xC0E4 si se ve el green de cerca
	and a			;9ebf   ; ¿se ve el hoyo entero?
	jr z,pinta_viento_9EC5		;9ec0
	ld de,0a0b4h		;9ec2   ; WIND
pinta_viento_9EC5:
	ld hl,00904h		;9ec5
	call con_scroll		;9ec8   ; HL
	ld a,002h		;9ecb   ; la del marcador
	ld (0cc3ah),a		;9ecd   ; 0xCC3A de que hoja salen las casillas: 0 el campo, 1 la golfista, 2 el marcador, 3 las letras
	ld b,004h		;9ed0
	call b_casillas		;9ed2   ; b casillas seguidas, desde DE
	ld a,(0c0e4h)		;9ed5   ; 0xC0E4 si se ve el green de cerca
	and a			;9ed8   ; ¿se ve el hoyo entero?
	jr nz,pinta_viento_flecha		;9ed9   ; cuatro casillas, segun el rumbo
	dec l			;9edb
	inc h			;9edc
	ld a,h			;9edd
	cp 020h		;9ede
	jr c,pinta_viento_9EE4		;9ee0
	ld h,000h		;9ee2
pinta_viento_9EE4:
	ld a,0edh		;9ee4   ; casilla 0xED
	call casilla		;9ee6   ; a
pinta_viento_flecha:		; Cuatro casillas, segun el rumbo
	ld a,002h		;9ee9   ; la del marcador
	ld (0cc3ah),a		;9eeb   ; 0xCC3A de que hoja salen las casillas: 0 el campo, 1 la golfista, 2 el marcador, 3 las letras
	ld hl,00902h		;9eee   ; el circulo
	ld de,0a0b0h		;9ef1
	ld a,(0c0e4h)		;9ef4   ; 0xC0E4 si se ve el green de cerca
	and a			;9ef7   ; ¿se ve el hoyo entero?
	jr z,pinta_viento_flecha_9EFD		;9ef8
	ld de,0a0b8h		;9efa
pinta_viento_flecha_9EFD:
	call con_scroll		;9efd   ; HL
	call cuatro_casillas_ya		;9f00   ; dos arriba y dos abajo
	ld hl,0d3b0h		;9f03   ; 0xD3B0 la cuesta del green: hacia donde y cuanta
	ld a,(0c0e4h)		;9f06   ; 0xC0E4 si se ve el green de cerca
	and a			;9f09   ; ¿se ve el hoyo entero?
	jr nz,pinta_viento_flecha_9F0F		;9f0a
	ld hl,0d3b1h		;9f0c   ; 0xD3B1 el viento: rumbo y fuerza
pinta_viento_flecha_9F0F:
	ld a,(hl)			;9f0f
	push af			;9f10
	and 00fh		;9f11   ; la fuerza
	ld hl,00a05h		;9f13
	call con_scroll		;9f16   ; HL
	call pon_dos_cifras		;9f19   ; las decenas y las unidades
	ld a,003h		;9f1c   ; la de las letras
	ld (0cc3ah),a		;9f1e   ; sin viento no hay flecha
	pop af			;9f21
	ld b,a			;9f22
	and 00fh		;9f23   ; sin fuerza no hay flecha
	ret z			;9f25
	ld a,b			;9f26
	and 0f0h		;9f27   ; el rumbo, en dieciseis
	rrca			;9f29
	rrca			;9f2a
	rrca			;9f2b
	cp 010h		;9f2c
	jr c,pinta_viento_flecha_9F32		;9f2e
	add a,010h		;9f30   ; la segunda fila de dibujos
pinta_viento_flecha_9F32:
	ld hl,04810h		;9f32
	call con_scroll_y		;9f35   ; lo mismo, con la Y en puntos
	ld (0cc3bh),hl		;9f38   ; 0xCC3B X del dibujo suelto
	ld b,004h		;9f3b
	push af			;9f3d
	call dibujo		;9f3e   ; una casilla en cualquier punto, calando
	ld a,(0cc3bh)		;9f41   ; 0xCC3B X del dibujo suelto
	add a,008h		;9f44   ; la mitad de la derecha
	ld (0cc3bh),a		;9f46   ; 0xCC3B X del dibujo suelto
	pop af			;9f49
	inc a			;9f4a
	push af			;9f4b
	call dibujo		;9f4c   ; una casilla en cualquier punto, calando
	ld a,(0cc3ch)		;9f4f   ; 0xCC3C Y del dibujo suelto
	add a,008h		;9f52
	ld (0cc3ch),a		;9f54   ; 0xCC3C Y del dibujo suelto
	pop af			;9f57
	add a,010h		;9f58   ; la de abajo
	push af			;9f5a
	call dibujo		;9f5b   ; una casilla en cualquier punto, calando
	ld a,(0cc3bh)		;9f5e   ; 0xCC3B X del dibujo suelto
	sub 008h		;9f61
	ld (0cc3bh),a		;9f63   ; 0xCC3B X del dibujo suelto
	pop af			;9f66
	dec a			;9f67
	jp dibujo		;9f68   ; una casilla en cualquier punto, calando
b_casillas:		; B casillas seguidas, desde DE
	ld a,(de)			;9f6b
	call casilla		;9f6c   ; a
	inc de			;9f6f
	inc l			;9f70
	djnz b_casillas		;9f71   ; b casillas seguidas, desde DE
	ret			;9f73
pinta_puntos:		; Lo de cada uno contra el par, con su signo
	ld a,(0cc3ah)		;9f74   ; 0xCC3A de que hoja salen las casillas: 0 el campo, 1 la golfista, 2 el marcador, 3 las letras
	push af			;9f77
	ld a,002h		;9f78   ; la del marcador
	ld (0cc3ah),a		;9f7a   ; 0xCC3A de que hoja salen las casillas: 0 el campo, 1 la golfista, 2 el marcador, 3 las letras
	ld hl,00205h		;9f7d   ; 1UP
	call con_scroll		;9f80   ; HL
	ld a,(0d07bh)		;9f83   ; 0xD07B juego: 0 por golpes, 1 por hoyos, 2 a 5 torneo de 1 a 4 dias
	cp 001h		;9f86   ; ¿por hoyos?
	jr z,pinta_puntos_9F9F		;9f88
	ld a,(0d5f6h)		;9f8a   ; 0xD5F6 lo del 1 contra el par, el signo
	bit 7,a		;9f8d   ; por debajo del par?
	ld b,0ech		;9f8f   ; el signo menos
	jr nz,pinta_puntos_9F9B		;9f91
	dec b			;9f93
	ld a,(0d5f5h)		;9f94   ; 0xD5F5 lo del 1 contra el par, o sus hoyos
	and a			;9f97
	jr z,pinta_puntos_9F9B		;9f98
	dec b			;9f9a
pinta_puntos_9F9B:
	ld a,b			;9f9b
	call casilla		;9f9c   ; a
pinta_puntos_9F9F:
	inc l			;9f9f
	push hl			;9fa0
	ld hl,(0d5f5h)		;9fa1   ; 0xD5F5 lo del 1 contra el par, o sus hoyos
	bit 7,h		;9fa4
	jr z,pinta_puntos_9FAC		;9fa6
	ld a,l			;9fa8
	neg		;9fa9   ; en positivo
	ld l,a			;9fab
pinta_puntos_9FAC:
	ld a,l			;9fac
	pop hl			;9fad
	call pon_dos_cifras		;9fae   ; las decenas y las unidades
	ld a,(0c0dch)		;9fb1   ; 0xC0DC jugadores y nivel: el bit 0, dos jugadores; el resto, el nivel
	rrca			;9fb4   ; acarreo si juegan dos
	jr c,pinta_puntos_9FBD		;9fb5
	ld a,(0d07bh)		;9fb7   ; 0xD07B juego: 0 por golpes, 1 por hoyos, 2 a 5 torneo de 1 a 4 dias
	and a			;9fba   ; ¿por golpes?
	jr z,pinta_puntos_9FFE		;9fbb
pinta_puntos_9FBD:
	ld hl,00302h		;9fbd   ; 2UP
	call con_scroll		;9fc0   ; HL
	ld a,002h		;9fc3   ; la del marcador
	ld (0cc3ah),a		;9fc5   ; 0xCC3A de que hoja salen las casillas: 0 el campo, 1 la golfista, 2 el marcador, 3 las letras
	ld de,0a0bch		;9fc8   ; el 2UP
	ld b,003h		;9fcb
	call b_casillas		;9fcd   ; b casillas seguidas, desde DE
	ld a,(0d07bh)		;9fd0   ; 0xD07B juego: 0 por golpes, 1 por hoyos, 2 a 5 torneo de 1 a 4 dias
	cp 001h		;9fd3   ; ¿por hoyos?
	jr z,pinta_puntos_9FEC		;9fd5
	ld a,(0d5f8h)		;9fd7   ; 0xD5F8 lo del 2 contra el par, el signo
	bit 7,a		;9fda
	ld b,0ech		;9fdc
	jr nz,pinta_puntos_9FE8		;9fde
	dec b			;9fe0
	ld a,(0d5f7h)		;9fe1   ; 0xD5F7 lo del 2 contra el par, o sus hoyos
	and a			;9fe4
	jr z,pinta_puntos_9FE8		;9fe5
	dec b			;9fe7
pinta_puntos_9FE8:
	ld a,b			;9fe8
	call casilla		;9fe9   ; a
pinta_puntos_9FEC:
	inc l			;9fec
	push hl			;9fed
	ld hl,(0d5f7h)		;9fee   ; 0xD5F7 lo del 2 contra el par, o sus hoyos
	bit 7,h		;9ff1
	jr z,pinta_puntos_9FF9		;9ff3
	ld a,l			;9ff5
	neg		;9ff6   ; en positivo
	ld l,a			;9ff8
pinta_puntos_9FF9:
	ld a,l			;9ff9
	pop hl			;9ffa
	call pon_dos_cifras		;9ffb   ; las decenas y las unidades
pinta_puntos_9FFE:
	pop af			;9ffe
	ld (0cc3ah),a		;9fff   ; 0xCC3A de que hoja salen las casillas: 0 el campo, 1 la golfista, 2 el marcador, 3 las letras
	ret			;a002
pinta_golpes:		; Los de este hoyo
	ld hl,00602h		;a003   ; el boton rojo, al lado del que juega
	ld a,(0c0ddh)		;a006   ; 0xC0DD a quien le toca: 0 o 1
	and a			;a009   ; ¿juega el 1?
	jr z,pinta_golpes_A00D		;a00a
	inc h			;a00c
pinta_golpes_A00D:
	call con_scroll		;a00d   ; HL
	ld a,002h		;a010   ; la del marcador
	ld (0cc3ah),a		;a012   ; 0xCC3A de que hoja salen las casillas: 0 el campo, 1 la golfista, 2 el marcador, 3 las letras
	ld a,00eh		;a015   ; casilla 0x0E
	call casilla		;a017   ; a
	ld hl,00606h		;a01a
	ld a,(0c0dah)		;a01d   ; 0xC0DA golpes del 1 en este hoyo
	call con_scroll		;a020   ; HL
	push hl			;a023
	call pon_dos_cifras		;a024   ; las decenas y las unidades
	pop hl			;a027
	ld a,(0c0dch)		;a028   ; 0xC0DC jugadores y nivel: el bit 0, dos jugadores; el resto, el nivel
	rrca			;a02b   ; acarreo si juegan dos
	jr c,pinta_golpes_A033		;a02c
	ld a,(0d07bh)		;a02e   ; 0xD07B juego: 0 por golpes, 1 por hoyos, 2 a 5 torneo de 1 a 4 dias
	and a			;a031   ; ¿por golpes?
	ret z			;a032
pinta_golpes_A033:
	ld hl,00703h		;a033   ; la linea del 2
	call con_scroll		;a036   ; HL
	ld de,0a0bch		;a039
	ld b,003h		;a03c
	ld a,002h		;a03e   ; la del marcador
	ld (0cc3ah),a		;a040   ; 0xCC3A de que hoja salen las casillas: 0 el campo, 1 la golfista, 2 el marcador, 3 las letras
	call b_casillas		;a043   ; b casillas seguidas, desde DE
	ld a,(0c0dbh)		;a046   ; 0xC0DB golpes del 2 en este hoyo
	jp pon_dos_cifras		;a049   ; las decenas y las unidades

; ----------------------------------------------------------------------
; DATOS x_marcador: Las doce filas del marcador
;   0xa04c..0xa0ac  (96 bytes)
DATA_x_marcador:
	defb 0c0h,0c2h,0c2h,0c2h,0c2h,0c2h,0c2h,0c1h,0c3h,09fh,0d4h,0d5h,0d6h,0d7h,09fh,0c3h	; a04c  ................
	defb 0c3h,0eeh,0f0h,0f1h,09fh,09fh,09fh,0c3h,0c3h,09fh,09fh,09fh,09fh,09fh,09fh,0c3h	; a05c  ................
	defb 0d2h,0c2h,0c2h,0c2h,0c2h,0c2h,0c2h,0d3h,0c3h,09fh,0d8h,0d9h,0dah,0dbh,09fh,0c3h	; a06c  ................
	defb 0c3h,09fh,0eeh,0f0h,0f1h,09fh,09fh,0c3h,0c3h,09fh,09fh,09fh,09fh,09fh,09fh,0c3h	; a07c  ................
	defb 0d2h,0c2h,0c2h,0c2h,0c2h,0c2h,0c2h,0d3h,0c3h,09fh,09fh,09fh,09fh,09fh,09fh,0c3h	; a08c  ................
	defb 0c3h,09fh,09fh,09fh,09fh,09fh,09fh,0c3h,0d0h,0c2h,0c2h,0c2h,0c2h,0c2h,0c2h,0d1h	; a09c  ................

; ----------------------------------------------------------------------
; DATOS x_viento: Las casillas del viento y del COM
;   0xa0ac..0xa0bf  (19 bytes)
DATA_x_viento:
	defb 0c4h,0c5h,0c6h,0c7h,0cch,0cdh,0dch,0ddh,0c8h,0c9h,0cah,0cbh,0ceh,0cfh,0deh,0dfh	; a0ac  ................
	defb 0efh,0f0h,0f1h	; a0bc

; ======================================================================
; CODIGO 0xa0bf..0xa37c  (701 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== APUNTAR Y MEDIR LA FUERZA =====
; ----------------------------------------------------------------------
prepara_turno:		; Sin perder el paso en el que se estaba
	ld a,(0d328h)		;a0bf   ; 0xD328 en que paso del golpe se esta
	push af			;a0c2
	call prepara_golpe		;a0c3   ; pone la ayuda y la flecha
	pop af			;a0c6
	ld (0d328h),a		;a0c7   ; 0xD328 en que paso del golpe se esta
	ret			;a0ca
ensena_el_hoyo:		; Numero, par y metros, 210 cuadros o hasta que se pulse
	call borra_marcador		;a0cb   ; 64 x 256 puntos, azules
	call pinta_marcador		;a0ce   ; los puntos, los golpes y el viento
	call pinta_ficha_del_hoyo		;a0d1   ; HOLE, los metros y el par
	ld b,0d2h		;a0d4   ; 210 cuadros
ensena_el_hoyo_A0D6:
	call espera_b_o_tecla		;a0d6   ; b cuadros, o hasta que se pulse
	ld c,a			;a0d9
	ld a,(0d329h)		;a0da   ; 0xD329 si es la demostracion
	and a			;a0dd   ; ¿es una partida?
	ld a,c			;a0de
	jr nz,ensena_el_hoyo_A0E7		;a0df
	cp 0feh		;a0e1   ; GRAPH?
	jr z,sale		;a0e3   ; con acarreo
	jr ensena_el_hoyo_A0EB		;a0e5
ensena_el_hoyo_A0E7:
	cp 0ffh		;a0e7   ; el boton?
	jr z,sale		;a0e9   ; con acarreo
ensena_el_hoyo_A0EB:
	ld a,b			;a0eb
	dec b			;a0ec
	and a			;a0ed
	jr nz,ensena_el_hoyo_A0D6		;a0ee
	ld a,(0d329h)		;a0f0   ; 0xD329 si es la demostracion
	and a			;a0f3   ; ¿es una partida?
	ret nz			;a0f4
	call gira_A75E		;a0f5
prepara_golpe:		; Pone la ayuda y la flecha
	ld a,(0c0ddh)		;a0f8   ; 0xC0DD a quien le toca: 0 o 1
	and a			;a0fb   ; ¿juega el 1?
	jr z,prepara_golpe_A104		;a0fc
	ld a,(0d31fh)		;a0fe   ; 0xD31F contra el ordenador
	and a			;a101   ; ¿sin ordenador?
	jr nz,prepara_golpe_A10C		;a102
prepara_golpe_A104:
	ld a,(0d328h)		;a104   ; 0xD328 en que paso del golpe se esta
	cp 001h		;a107   ; ¿apuntar?
	call z,gira_A75E		;a109
prepara_golpe_A10C:
	ld a,(0c0e4h)		;a10c   ; 0xC0E4 si se ve el green de cerca
	and a			;a10f   ; ¿se ve el hoyo entero?
	ld a,011h		;a110   ; en el green, siempre el putter
	jr nz,prepara_golpe_A11F		;a112
	ld hl,0c0deh		;a114   ; 0xC0DE el palo del 1
	ld a,(0c0ddh)		;a117   ; 0xC0DD a quien le toca: 0 o 1
	and a			;a11a   ; ¿juega el 1?
	jr z,prepara_golpe_A11E		;a11b
	inc hl			;a11d
prepara_golpe_A11E:
	ld a,(hl)			;a11e
prepara_golpe_A11F:
	ld (0c0e0h),a		;a11f   ; 0xC0E0 el palo
	call borra_marcador		;a122   ; 64 x 256 puntos, azules
	call pinta_marcador		;a125   ; los puntos, los golpes y el viento
	call pinta_la_ayuda		;a128   ; la bola en grande, la barra y el palo
	ld a,(0d328h)		;a12b   ; 0xD328 en que paso del golpe se esta
	cp 003h		;a12e   ; ¿elegir el efecto?
	call z,repinta_barra		;a130   ; la barra, llena hasta donde estaba
	ld a,(0d328h)		;a133   ; 0xD328 en que paso del golpe se esta
	cp 004h		;a136   ; ¿golpear?
	ret nc			;a138
	call gira_A70D		;a139
	call pinta_la_bola		;a13c   ; donde toque, mas grande cuanto mas alta
	ld a,001h		;a13f   ; apuntar
	ld (0d328h),a		;a141   ; 0xD328 en que paso del golpe se esta
	and a			;a144   ; ¿presentar el hoyo?
	ret			;a145
sale:		; Con acarreo
	xor a			;a146   ; es una partida
	ld (0d329h),a		;a147   ; 0xD329 si es la demostracion
	scf			;a14a   ; se sale
	ret			;a14b
apunta:		; Izquierda y derecha giran, arriba y abajo cambian de palo, y el boton pasa a la fuerza. Acarreo si se sale
	ld a,(0d328h)		;a14c   ; 0xD328 en que paso del golpe se esta
	and a			;a14f   ; ¿presentar el hoyo?
	jr nz,apunta_A168		;a150
	call ensena_el_hoyo		;a152   ; numero, par y metros, 210 cuadros o hasta que se pulse
	ret c			;a155
	ld a,(0c0ddh)		;a156   ; 0xC0DD a quien le toca: 0 o 1
	and a			;a159   ; ¿juega el 1?
	jr z,apunta_A161		;a15a
	ld a,(0d31fh)		;a15c   ; 0xD31F contra el ordenador
	and a			;a15f   ; ¿sin ordenador?
	ret nz			;a160
apunta_A161:
	ld a,(0d329h)		;a161   ; 0xD329 si es la demostracion
	and a			;a164   ; ¿es una partida?
	jr z,apunta_espera		;a165   ; mira que se pulsa
	ret			;a167
apunta_A168:
	call prepara_turno		;a168   ; sin perder el paso en el que se estaba
	ld a,(0d328h)		;a16b   ; 0xD328 en que paso del golpe se esta
	cp 002h		;a16e   ; ¿medir la fuerza?
	jp z,mide_fuerza		;a170   ; la barra sube y baja 48 puntos hasta que se pulsa
	cp 003h		;a173   ; ¿elegir el efecto?
	jp z,mide_efecto		;a175   ; la fuerza ya esta
	cp 004h		;a178   ; ¿golpear?
	ret nc			;a17a
	ld a,(0d31fh)		;a17b   ; 0xD31F contra el ordenador
	and a			;a17e   ; ¿sin ordenador?
	jr z,apunta_espera		;a17f   ; mira que se pulsa
	ld a,(0c0ddh)		;a181   ; 0xC0DD a quien le toca: 0 o 1
	and a			;a184   ; ¿juega el 1?
	ret nz			;a185
apunta_espera:		; Mira que se pulsa
	call cambia_el_viento		;a186   ; cada 180 cuadros, si el azar cae cerca de lo que hay
	call espera_cuadro		;a189   ; hasta la siguiente interrupcion
	call mando		;a18c   ; a
	jr z,apunta_espera		;a18f   ; mira que se pulsa
	cp 0ffh		;a191   ; ¿el boton?
	jp z,apunta_boton		;a193   ; a medir la fuerza
	cp 001h		;a196   ; ¿arriba?
	jr z,apunta_palo_menos		;a198   ; el anterior que lleve
	cp 003h		;a19a   ; ¿derecha?
	jr z,apunta_gira		;a19c   ; izquierda o derecha
	ld c,001h		;a19e   ; a la derecha
	cp 005h		;a1a0   ; ¿abajo?
	jr z,apunta_palo_mas		;a1a2   ; el siguiente que lleve
	cp 007h		;a1a4   ; ¿izquierda?
	jr z,apunta_gira		;a1a6   ; izquierda o derecha
	cp 0feh		;a1a8   ; ¿GRAPH o el boton B?
	jr nz,apunta_espera		;a1aa   ; mira que se pulsa
	scf			;a1ac   ; a la tabla
	ret			;a1ad
apunta_gira:		; Izquierda o derecha
	call gira		;a1ae   ; un paso de los 256 del circulo
	jr apunta_espera		;a1b1   ; mira que se pulsa
apunta_palo_menos:		; El anterior que lleve
	ld a,(0c0e4h)		;a1b3   ; 0xC0E4 si se ve el green de cerca
	and a			;a1b6   ; ¿se ve el hoyo entero?
	jr nz,apunta_espera		;a1b7   ; mira que se pulsa
	ld hl,0d5fbh		;a1b9   ; 0xD5FB los palos que lleva el 1
	ld a,(0c0ddh)		;a1bc   ; 0xC0DD a quien le toca: 0 o 1
	and a			;a1bf   ; ¿juega el 1?
	jr z,apunta_palo_menos_A1C5		;a1c0
	ld hl,0d60dh		;a1c2   ; 0xD60D los palos que lleva el 2
apunta_palo_menos_A1C5:
	ld a,(0c0e0h)		;a1c5   ; 0xC0E0 el palo
	ld b,000h		;a1c8
	ld c,a			;a1ca
	add hl,bc			;a1cb
	dec hl			;a1cc
	sub 001h		;a1cd
	jr c,apunta_palo_menos_A1D8		;a1cf
apunta_palo_menos_A1D1:
	call lleva_ese_palo		;a1d1   ; z si no lo lleva
	jr z,apunta_palo_menos		;a1d4   ; el anterior que lleve
	jr apunta_palo_ya		;a1d6   ; se apunta y se pinta
apunta_palo_menos_A1D8:
	ld bc,00012h		;a1d8   ; desde el primero, al ultimo
	add hl,bc			;a1db
	ld a,(0cc76h)		;a1dc   ; en el tee?
	cp 001h		;a1df   ; ¿el tee?
	ld a,011h		;a1e1   ; al putter
	jr nz,apunta_palo_menos_A1D1		;a1e3
	ld a,(0c0eah)		;a1e5   ; 0xC0EA si el hoyo es alto (39 filas) o no (27)
	and a			;a1e8   ; ¿hoyo corto?
	ld a,011h		;a1e9
	jr z,apunta_palo_menos_A1D1		;a1eb
	inc a			;a1ed
	ld (0c0e0h),a		;a1ee   ; 0xC0E0 el palo
	jr apunta_palo_ya		;a1f1   ; se apunta y se pinta
apunta_palo_mas:		; El siguiente que lleve
	ld a,(0c0e4h)		;a1f3   ; 0xC0E4 si se ve el green de cerca
	and a			;a1f6   ; ¿se ve el hoyo entero?
	jr nz,apunta_espera		;a1f7   ; mira que se pulsa
	ld hl,0d5fbh		;a1f9   ; 0xD5FB los palos que lleva el 1
	ld a,(0c0ddh)		;a1fc   ; 0xC0DD a quien le toca: 0 o 1
	and a			;a1ff   ; ¿juega el 1?
	jr z,apunta_palo_mas_A205		;a200
	ld hl,0d60dh		;a202   ; 0xD60D los palos que lleva el 2
apunta_palo_mas_A205:
	ld a,(0c0e0h)		;a205   ; 0xC0E0 el palo
	ld c,a			;a208
	ld b,000h		;a209
	add hl,bc			;a20b
	inc hl			;a20c
	inc a			;a20d
	ld b,a			;a20e
	ld a,(0cc76h)		;a20f   ; 0xCC76 donde esta la bola: 1 el tee, 2 rough, 3 bunker, 4 agua, 5 fuera, 7 green, 8 dentro
	cp 001h		;a212   ; ¿el tee?
	ld a,b			;a214
	jr nz,apunta_palo_mas_A230		;a215
	ld a,(0c0eah)		;a217   ; 0xC0EA si el hoyo es alto (39 filas) o no (27)
	and a			;a21a   ; ¿hoyo corto?
	ld a,b			;a21b
	jr z,apunta_palo_mas_A230		;a21c
	cp 013h		;a21e   ; ya estaba en el ultimo?
	jr nc,apunta_palo_mas_A234		;a220
	cp 012h		;a222   ; el de mirar el campo
	ld (0c0e0h),a		;a224   ; 0xC0E0 el palo
	jr z,apunta_palo_ya		;a227   ; se apunta y se pinta
apunta_palo_mas_A229:
	call lleva_ese_palo		;a229   ; z si no lo lleva
	jr z,apunta_palo_mas		;a22c   ; el siguiente que lleve
	jr apunta_palo_ya		;a22e   ; se apunta y se pinta
apunta_palo_mas_A230:
	cp 012h		;a230   ; despues del putter?
	jr c,apunta_palo_mas_A229		;a232
apunta_palo_mas_A234:
	ld hl,0d5fbh		;a234   ; 0xD5FB los palos que lleva el 1
	xor a			;a237
	call lleva_ese_palo		;a238   ; z si no lo lleva
	jr z,apunta_palo_mas		;a23b   ; el siguiente que lleve
apunta_palo_ya:		; Se apunta y se pinta
	ld hl,0c0deh		;a23d   ; 0xC0DE el palo del 1
	ld a,(0c0ddh)		;a240   ; 0xC0DD a quien le toca: 0 o 1
	and a			;a243   ; ¿juega el 1?
	jr z,apunta_palo_ya_A247		;a244
	inc hl			;a246
apunta_palo_ya_A247:
	ld a,(0c0e0h)		;a247   ; 0xC0E0 el palo
	ld (hl),a			;a24a
	call pinta_palo		;a24b   ; la madera, el hierro, el wedge o el putter, y su numero
	ld bc,00000h		;a24e
apunta_repite:		; Un rato antes de seguir, si se mantiene
	inc bc			;a251
	ld a,b			;a252
	cp 001h		;a253   ; 256 y 128 vueltas
	jr nz,apunta_repite_A25D		;a255
	ld a,c			;a257
	cp 080h		;a258
	jp z,apunta_espera		;a25a   ; mira que se pulsa
apunta_repite_A25D:
	call mando		;a25d   ; a
	jr nz,apunta_repite		;a260   ; un rato antes de seguir, si se mantiene
	jp apunta_espera		;a262   ; mira que se pulsa
lleva_ese_palo:		; Z si no lo lleva
	ld (0c0e0h),a		;a265   ; 0xC0E0 el palo
	ld a,(hl)			;a268
	and a			;a269
	ret			;a26a
apunta_boton:		; A medir la fuerza
	ld a,(0c0e0h)		;a26b   ; 0xC0E0 el palo
	cp 012h		;a26e   ; el hueco de despues del putter: mirar el campo
	jr c,mide_fuerza		;a270   ; la barra sube y baja 48 puntos hasta que se pulsa
	call borra_marcador		;a272   ; 64 x 256 puntos, azules
	call mira_el_campo		;a275   ; con la direccion hacia abajo desde el ultimo palo
	call pinta_marcador		;a278   ; los puntos, los golpes y el viento
	call pinta_la_ayuda		;a27b   ; la bola en grande, la barra y el palo
	jp apunta_palo_mas		;a27e   ; el siguiente que lleve
mide_fuerza:		; La barra sube y baja 48 puntos hasta que se pulsa
	xor a			;a281   ; sigue
	ld (0d67eh),a		;a282   ; 0xD67E si se ha vuelto atras
	ld a,002h		;a285   ; medir la fuerza
	ld (0d328h),a		;a287   ; 0xD328 en que paso del golpe se esta
	call espera_a_soltar		;a28a   ; hasta que no se pulse nada
	ld hl,00010h		;a28d   ; la barra empieza en la columna 16
	exx			;a290   ; al otro juego de registros
	ld hl,00068h		;a291
	ld a,(0c0ebh)		;a294   ; 0xC0EB la linea que se ve arriba
	ld c,a			;a297
	ld b,000h		;a298
	add hl,bc			;a29a
	push hl			;a29b
	ld bc,00100h		;a29c
	and a			;a29f
	sbc hl,bc		;a2a0
	pop hl			;a2a2
	jr c,mide_fuerza_A2A7		;a2a3
	sbc hl,bc		;a2a5
mide_fuerza_A2A7:
	exx			;a2a7   ; cambia de registros
	ex af,af'			;a2a8   ; aparta A
	ld a,050h		;a2a9
	ex af,af'			;a2ab   ; aparta A
mide_fuerza_A2AC:
	ld b,030h		;a2ac   ; 48 puntos
	xor a			;a2ae
	ld (0c0e1h),a		;a2af   ; 0xC0E1 la potencia, de 0 a 47
mide_sube:		; Un punto mas
	push bc			;a2b2
	ld de,0a37ch		;a2b3   ; siete puntos llenos
	call trozo_de_barra		;a2b6   ; siete rayitas, una debajo de otra
	inc hl			;a2b9
	ld a,(0c0e1h)		;a2ba   ; 0xC0E1 la potencia, de 0 a 47
	inc a			;a2bd
	ld (0c0e1h),a		;a2be   ; 0xC0E1 la potencia, de 0 a 47
	pop bc			;a2c1
	call tecla_stop		;a2c2   ; fila 7, bit 4
	jr z,mide_efecto_A330		;a2c5
	call cambia_el_viento		;a2c7   ; cada 180 cuadros, si el azar cae cerca de lo que hay
	call mando		;a2ca   ; a
	cp 0ffh		;a2cd   ; ¿el boton?
	jr z,mide_efecto		;a2cf   ; la fuerza ya esta
	cp 0feh		;a2d1   ; ¿GRAPH o el boton B?
	scf			;a2d3
	ret z			;a2d4
	call espera_de_barra		;a2d5   ; mas corta cuanto mas alto es el nivel
	djnz mide_sube		;a2d8   ; un punto mas
	dec hl			;a2da
	ld b,030h		;a2db
	ld a,030h		;a2dd   ; llena
	ld (0c0e1h),a		;a2df   ; 0xC0E1 la potencia, de 0 a 47
mide_baja:		; Un punto menos
	push bc			;a2e2
	ld de,0a383h		;a2e3   ; siete vacios
	call trozo_de_barra		;a2e6   ; siete rayitas, una debajo de otra
	dec hl			;a2e9
	ld a,(0c0e1h)		;a2ea   ; 0xC0E1 la potencia, de 0 a 47
	dec a			;a2ed
	ld (0c0e1h),a		;a2ee   ; 0xC0E1 la potencia, de 0 a 47
	pop bc			;a2f1
	call cambia_el_viento		;a2f2   ; cada 180 cuadros, si el azar cae cerca de lo que hay
	call mando		;a2f5   ; a
	cp 0ffh		;a2f8   ; ¿el boton?
	jr z,mide_efecto		;a2fa   ; la fuerza ya esta
	call espera_de_barra		;a2fc   ; mas corta cuanto mas alto es el nivel
	djnz mide_baja		;a2ff   ; un punto menos
	inc hl			;a301
	jr mide_fuerza_A2AC		;a302
mide_efecto:		; La fuerza ya esta: ahora, donde se golpea la bola
	ld a,003h		;a304   ; elegir el efecto
	ld (0d328h),a		;a306   ; 0xD328 en que paso del golpe se esta
	call elige_efecto		;a309   ; una marca que va y viene por la bola
	ld a,(0d67eh)		;a30c   ; 0xD67E si se ha vuelto atras
	and a			;a30f   ; ¿sigue?
	jr z,mide_efecto_A329		;a310
	cp 001h		;a312   ; ¿se ha cancelado?
	scf			;a314   ; sale
	ret z			;a315
	call quita_efecto		;a316   ; devuelve lo que habia debajo
	ld a,002h		;a319   ; medir la fuerza
	ld (0d328h),a		;a31b   ; 0xD328 en que paso del golpe se esta
	call pinta_la_ayuda		;a31e   ; la bola en grande, la barra y el palo
mide_efecto_A321:
	call tecla_stop		;a321   ; fila 7, bit 4
	jr z,mide_efecto_A321		;a324
	jp mide_fuerza		;a326   ; la barra sube y baja 48 puntos hasta que se pulsa
mide_efecto_A329:
	ld a,004h		;a329   ; golpear
	ld (0d328h),a		;a32b   ; 0xD328 en que paso del golpe se esta
	and a			;a32e   ; ¿presentar el hoyo?
	ret			;a32f
mide_efecto_A330:
	ld a,(0d328h)		;a330   ; 0xD328 en que paso del golpe se esta
	and a			;a333   ; ¿presentar el hoyo?
	dec a			;a334
	ld (0d328h),a		;a335   ; 0xD328 en que paso del golpe se esta
	call pinta_la_ayuda		;a338   ; la bola en grande, la barra y el palo
	jp apunta_espera		;a33b   ; mira que se pulsa
trozo_de_barra:		; Siete rayitas, una debajo de otra
	ld b,007h		;a33e   ; siete lineas
trozo_de_barra_A340:
	ld a,(de)			;a340
	call punto_de_barra		;a341   ; una rayita vertical de la barra de fuerza
	exx			;a344   ; cambia de registros
	inc hl			;a345
	push hl			;a346
	ld bc,00100h		;a347   ; da la vuelta a la pagina?
	and a			;a34a
	sbc hl,bc		;a34b
	pop hl			;a34d
	jr c,trozo_de_barra_A353		;a34e
	ld hl,00000h		;a350
trozo_de_barra_A353:
	exx			;a353   ; cambia de registros
	inc de			;a354
	djnz trozo_de_barra_A340		;a355
	exx			;a357   ; cambia de registros
	ld bc,00007h		;a358
	and a			;a35b
	sbc hl,bc		;a35c
	exx			;a35e   ; cambia de registros
	ret			;a35f
espera_de_barra:		; Mas corta cuanto mas alto es el nivel
	push hl			;a360
	push bc			;a361
	push af			;a362
	ld a,(0c0dch)		;a363   ; 0xC0DC jugadores y nivel: el bit 0, dos jugadores; el resto, el nivel
	and a			;a366
	rra			;a367
	ld hl,0a38ah		;a368
	ld c,a			;a36b
	ld b,000h		;a36c
	add hl,bc			;a36e
	ld a,(hl)			;a36f
espera_de_barra_A370:
	ld b,0ffh		;a370   ; 255 vueltas
espera_de_barra_A372:
	dec b			;a372
	jr nz,espera_de_barra_A372		;a373
	dec a			;a375
	jr nz,espera_de_barra_A370		;a376
	pop af			;a378
	pop bc			;a379
	pop hl			;a37a
	ret			;a37b

; ----------------------------------------------------------------------
; DATOS t_barra_llena: Los siete colores de la barra
;   0xa37c..0xa383  (7 bytes)
DATA_t_barra_llena:
	defb 014h,03ch,07ch,09ch,07ch,03ch,014h	; a37c

; ----------------------------------------------------------------------
; DATOS t_barra_vacia: Y los de cuando esta vacia
;   0xa383..0xa38a  (7 bytes)
DATA_t_barra_vacia:
	defb 0b7h,0dbh,0ffh,0ffh,0ffh,0dbh,0b7h	; a383

; ----------------------------------------------------------------------
; DATOS t_ritmo_barra: Lo que tarda cada punto en AVERAGE, EXPERT y PRO: a mas
;   nivel, el doble de deprisa
;   0xa38a..0xa38d  (3 bytes)
DATA_t_ritmo_barra:
	defb 00ah,005h,002h	; a38a

; ======================================================================
; CODIGO 0xa38d..0xa52d  (416 bytes)
; ======================================================================


repinta_barra:		; La barra, llena hasta donde estaba
	ld hl,00010h		;a38d
	exx			;a390   ; al otro juego de registros
	ld hl,00068h		;a391
	ld a,(0c0ebh)		;a394   ; 0xC0EB la linea que se ve arriba
	ld c,a			;a397
	ld b,000h		;a398
	add hl,bc			;a39a
	push hl			;a39b
	ld bc,00100h		;a39c
	and a			;a39f
	sbc hl,bc		;a3a0
	pop hl			;a3a2
	jr c,repinta_barra_A3A7		;a3a3
	sbc hl,bc		;a3a5
repinta_barra_A3A7:
	exx			;a3a7   ; cambia de registros
	ex af,af'			;a3a8   ; aparta A
	ld a,050h		;a3a9
	ex af,af'			;a3ab   ; aparta A
	ld a,(0c0e1h)		;a3ac   ; 0xC0E1 la potencia, de 0 a 47
	and a			;a3af
	ret z			;a3b0
repinta_barra_A3B1:
	push af			;a3b1
	ld de,0a37ch		;a3b2   ; llenos
	call trozo_de_barra		;a3b5   ; siete rayitas, una debajo de otra
	inc hl			;a3b8
	pop af			;a3b9
	dec a			;a3ba
	jr nz,repinta_barra_A3B1		;a3bb
	ret			;a3bd
pinta_la_ayuda:		; La bola en grande, la barra y el palo
	ld a,002h		;a3be   ; la del marcador
	ld (0cc3ah),a		;a3c0   ; 0xCC3A de que hoja salen las casillas: 0 el campo, 1 la golfista, 2 el marcador, 3 las letras
	ld a,(0d328h)		;a3c3   ; 0xD328 en que paso del golpe se esta
	cp 005h		;a3c6   ; ¿ya golpeado?
	jr z,pinta_la_barra_y_el_palo		;a3c8   ; POWER, CURVE, CLUB y LIE
	ld de,0a5cah		;a3ca
	ld hl,00c01h		;a3cd
	call con_scroll		;a3d0   ; HL
	ld c,009h		;a3d3   ; nueve filas
	call c_filas_de_ocho		;a3d5   ; c filas de ocho casillas
pinta_la_barra_y_el_palo:		; POWER, CURVE, CLUB y LIE
	ld a,002h		;a3d8   ; la del marcador
	ld (0cc3ah),a		;a3da   ; 0xCC3A de que hoja salen las casillas: 0 el campo, 1 la golfista, 2 el marcador, 3 las letras
	ld hl,01601h		;a3dd
	ld de,0a612h		;a3e0
	call con_scroll		;a3e3   ; HL
	ld c,001h		;a3e6
	call c_filas_de_ocho		;a3e8   ; c filas de ocho casillas
	call pinta_el_suelo		;a3eb   ; el dibujo de donde esta la bola
pinta_palo:		; La madera, el hierro, el wedge o el putter, y su numero
	ld c,000h		;a3ee
	ld a,(0c0e0h)		;a3f0   ; 0xC0E0 el palo
	cp 006h		;a3f3   ; ¿un hierro?
	jr c,pinta_palo_ya		;a3f5   ; cuatro casillas y dos letras
	inc c			;a3f7
	cp 00fh		;a3f8   ; ¿el PW?
	jr c,pinta_palo_ya		;a3fa   ; cuatro casillas y dos letras
	inc c			;a3fc
	cp 011h		;a3fd   ; ¿el putter?
	jr c,pinta_palo_ya		;a3ff   ; cuatro casillas y dos letras
	inc c			;a401
	cp 012h		;a402   ; ¿mirar el campo?
	jr c,pinta_palo_ya		;a404   ; cuatro casillas y dos letras
	inc c			;a406
pinta_palo_ya:		; Cuatro casillas y dos letras
	ld a,002h		;a407   ; la del marcador
	ld (0cc3ah),a		;a409   ; 0xCC3A de que hoja salen las casillas: 0 el campo, 1 la golfista, 2 el marcador, 3 las letras
	ld a,c			;a40c
	ld de,0a61ah		;a40d
	ld hl,01702h		;a410
	call con_scroll		;a413   ; HL
	call cuatro_casillas		;a416   ; de una tabla, la A
	ld a,(0c0e0h)		;a419   ; 0xC0E0 el palo
	rlca			;a41c
	ld c,a			;a41d
	ld b,000h		;a41e
	ld hl,0a62eh		;a420
	add hl,bc			;a423   ; dos letras por palo
	ex de,hl			;a424
	ld a,002h		;a425   ; la del marcador
	ld (0cc3ah),a		;a427   ; 0xCC3A de que hoja salen las casillas: 0 el campo, 1 la golfista, 2 el marcador, 3 las letras
	ld hl,01704h		;a42a
	call con_scroll		;a42d   ; HL
	ld a,(de)			;a430
	call casilla		;a431   ; a
	inc h			;a434
	ld a,h			;a435
	cp 020h		;a436   ; da la vuelta?
	jr c,pinta_palo_ya_A43C		;a438
	ld h,000h		;a43a
pinta_palo_ya_A43C:
	inc de			;a43c
	ld a,(de)			;a43d
	jp casilla		;a43e   ; a
pinta_el_suelo:		; El dibujo de donde esta la bola
	ld a,002h		;a441   ; la del marcador
	ld (0cc3ah),a		;a443   ; 0xCC3A de que hoja salen las casillas: 0 el campo, 1 la golfista, 2 el marcador, 3 las letras
	ld hl,0d5f9h		;a446   ; 0xD5F9 donde esta la bola del 1
	ld a,(0c0ddh)		;a449   ; 0xC0DD a quien le toca: 0 o 1
	and a			;a44c   ; ¿juega el 1?
	jr z,pinta_el_suelo_A450		;a44d
	inc hl			;a44f
pinta_el_suelo_A450:
	ld a,(hl)			;a450
	ld de,0a654h		;a451
	ld hl,01706h		;a454
	call con_scroll		;a457   ; HL
cuatro_casillas:		; De una tabla, la A
	and a			;a45a
	rla			;a45b
	rla			;a45c
	ld c,a			;a45d
	ld b,000h		;a45e
	ex de,hl			;a460
	add hl,bc			;a461   ; cuatro por dibujo
	ex de,hl			;a462
cuatro_casillas_ya:		; Dos arriba y dos abajo
	ld a,(de)			;a463
	call casilla		;a464   ; a
	inc l			;a467
	inc de			;a468
	ld a,(de)			;a469
	call casilla		;a46a   ; a
	dec l			;a46d
	inc h			;a46e
	ld a,h			;a46f
	cp 020h		;a470
	jr c,cuatro_casillas_ya_A476		;a472
	ld h,000h		;a474
cuatro_casillas_ya_A476:
	inc de			;a476
	ld a,(de)			;a477
	call casilla		;a478   ; a
	inc l			;a47b
	inc de			;a47c
	ld a,(de)			;a47d
	jp casilla		;a47e   ; a
c_filas_de_ocho:		; C filas de ocho casillas
	ld b,008h		;a481   ; ocho por fila
c_filas_de_ocho_A483:
	ld a,(de)			;a483
	call casilla		;a484   ; a
	inc de			;a487
	inc l			;a488
	djnz c_filas_de_ocho_A483		;a489
	ld l,001h		;a48b
	inc h			;a48d
	ld a,h			;a48e
	cp 020h		;a48f
	jr c,c_filas_de_ocho_A495		;a491
	ld h,000h		;a493
c_filas_de_ocho_A495:
	dec c			;a495
	jr nz,c_filas_de_ocho		;a496   ; c filas de ocho casillas
	ret			;a498
pinta_ficha_del_hoyo:		; HOLE, los metros y el par
	ld a,002h		;a499   ; la del marcador
	ld (0cc3ah),a		;a49b   ; 0xCC3A de que hoja salen las casillas: 0 el campo, 1 la golfista, 2 el marcador, 3 las letras
	ld hl,01101h		;a49e
	ld de,0a678h		;a4a1
	call con_scroll		;a4a4   ; HL
	ld c,00ah		;a4a7   ; diez filas
	call c_filas_de_ocho		;a4a9   ; c filas de ocho casillas
	ld a,(0c0edh)		;a4ac   ; 0xC0ED el hoyo, de 0 a 17
	ld b,a			;a4af
	inc b			;a4b0
	cp 009h		;a4b1   ; del 10 en adelante, dos cifras
	ld a,00ch		;a4b3
	jr c,pinta_ficha_del_hoyo_A4BD		;a4b5
	ld a,b			;a4b7
	sub 00ah		;a4b8   ; la segunda
	ld b,a			;a4ba
	ld a,001h		;a4bb
pinta_ficha_del_hoyo_A4BD:
	ld hl,01206h		;a4bd
	call con_scroll		;a4c0   ; HL
	call casilla		;a4c3   ; a
	inc l			;a4c6
	ld a,b			;a4c7
	call casilla		;a4c8   ; a
	ld a,(0c0edh)		;a4cb   ; 0xC0ED el hoyo, de 0 a 17
	rlca			;a4ce   ; x2
	rlca			;a4cf   ; x4
	ld c,a			;a4d0
	ld b,000h		;a4d1
	ld hl,0a53ah		;a4d3   ; los metros
	ld a,(0d07ch)		;a4d6   ; 0xD07C campo: 0 EAST, 1 WEST
	and a			;a4d9   ; ¿EAST?
	jr z,pinta_ficha_del_hoyo_A4DF		;a4da
	ld hl,0a582h		;a4dc
pinta_ficha_del_hoyo_A4DF:
	add hl,bc			;a4df   ; cuatro bytes por hoyo
	ex de,hl			;a4e0
	ld hl,01303h		;a4e1
	call con_scroll		;a4e4   ; HL
	ld b,003h		;a4e7   ; tres cifras
pinta_ficha_del_hoyo_A4E9:
	ld a,(de)			;a4e9
	call casilla		;a4ea   ; a
	inc l			;a4ed
	inc de			;a4ee
	djnz pinta_ficha_del_hoyo_A4E9		;a4ef
	inc h			;a4f1
	ld a,(de)			;a4f2
	call casilla		;a4f3   ; a
	ld a,(0d329h)		;a4f6   ; 0xD329 si es la demostracion
	and a			;a4f9   ; en match play, si con este se acaba, DORMY HOLE
	ret nz			;a4fa
	ld a,(0c0edh)		;a4fb   ; 0xC0ED el hoyo, de 0 a 17
	cp 011h		;a4fe   ; ¿el ultimo hoyo?
	ret z			;a500
	ld a,(0d07bh)		;a501   ; 0xD07B juego: 0 por golpes, 1 por hoyos, 2 a 5 torneo de 1 a 4 dias
	cp 001h		;a504   ; ¿por hoyos?
	ret nz			;a506
	ld hl,(0d5f5h)		;a507   ; 0xD5F5 lo del 1 contra el par, o sus hoyos
	ex de,hl			;a50a
	ld hl,(0d5f7h)		;a50b   ; 0xD5F7 lo del 2 contra el par, o sus hoyos
	and a			;a50e   ; ¿por golpes?
	sbc hl,de		;a50f
	bit 7,h		;a511
	jr z,pinta_ficha_del_hoyo_A519		;a513
	ld a,l			;a515
	neg		;a516   ; en positivo
	ld l,a			;a518
pinta_ficha_del_hoyo_A519:
	ld a,(0c0edh)		;a519   ; 0xC0ED el hoyo, de 0 a 17
	sub 012h		;a51c
	neg		;a51e   ; en positivo
	sub l			;a520   ; menos la ventaja
	cp 002h		;a521
	ret nc			;a523
	ld hl,00e02h		;a524
	ld de,0a52dh		;a527
	jp letrero		;a52a   ; DE

; ----------------------------------------------------------------------
; DATOS x_dormy: DORMY HOLE
;   0xa52d..0xa53a  (13 bytes)
DATA_x_dormy:
	defb 044h,04fh,052h,04dh,059h,00ah,09fh,09fh,048h,04fh,04ch,045h,0ffh	; a52d  DORMY...HOLE.

; ----------------------------------------------------------------------
; DATOS t_metros_y_par: Por hoyo: tres cifras de metros y el par. 18 de EAST y
;   18 de WEST
;   0xa53a..0xa5ca  (144 bytes)
DATA_t_metros_y_par:
	defb 003h,007h,004h,004h,001h,008h,007h,003h,003h,003h,007h,004h,004h,003h,001h,005h	; a53a  ................
	defb 001h,006h,007h,003h,003h,004h,003h,004h,004h,003h,002h,005h,003h,006h,006h,004h	; a54a  ................
	defb 003h,006h,000h,004h,003h,006h,000h,004h,001h,008h,002h,003h,004h,006h,000h,005h	; a55a  ................
	defb 003h,004h,003h,004h,003h,004h,001h,004h,001h,005h,007h,003h,004h,006h,000h,005h	; a56a  ................
	defb 003h,003h,004h,004h,002h,003h,005h,004h,004h,003h,002h,005h,003h,002h,004h,004h	; a57a  ................
	defb 003h,003h,000h,004h,001h,009h,003h,003h,004h,006h,006h,005h,003h,003h,002h,004h	; a58a  ................
	defb 003h,004h,009h,004h,001h,009h,005h,003h,003h,003h,009h,004h,001h,007h,009h,003h	; a59a  ................
	defb 003h,007h,005h,004h,004h,003h,004h,005h,003h,003h,007h,004h,003h,002h,008h,004h	; a5aa  ................
	defb 004h,003h,001h,005h,001h,009h,001h,003h,003h,005h,005h,004h,002h,008h,008h,004h	; a5ba  ................

; ----------------------------------------------------------------------
; DATOS x_bola_grande: La bola en la que se marca el efecto
;   0xa5ca..0xa612  (72 bytes)
DATA_x_bola_grande:
	defb 09fh,0aah,0abh,0ach,0adh,0aeh,0afh,09fh,09fh,0f3h,0f3h,0f3h,0f3h,0f3h,0f3h,09fh	; a5ca  ................
	defb 09fh,0bah,0bbh,0bch,0bdh,0beh,0bfh,09fh,09fh,04ah,04bh,04ch,04dh,04eh,04fh,09fh	; a5da  .........JKLMNO.
	defb 09fh,05ah,05bh,05ch,05dh,05eh,05fh,09fh,09fh,06ah,06bh,06ch,06dh,06eh,06fh,09fh	; a5ea  .Z[\]^_..jklmno.
	defb 09fh,07ah,07bh,07ch,07dh,07eh,07fh,09fh,09fh,08ah,08bh,08ch,08dh,08eh,08fh,09fh	; a5fa  .z{|}~..........
	defb 09fh,09ah,09bh,09ch,09dh,09eh,09fh,09fh	; a60a  ........

; ----------------------------------------------------------------------
; DATOS x_club: La linea del palo
;   0xa612..0xa61a  (8 bytes)
DATA_x_club:
	defb 09fh,01dh,01eh,01fh,09fh,01bh,01ch,09fh	; a612  ........

; ----------------------------------------------------------------------
; DATOS x_dibujos_palo: La madera, el hierro, el wedge, el putter y el ojo de
;   mirar el campo
;   0xa61a..0xa62e  (20 bytes)
DATA_x_dibujos_palo:
	defb 040h,041h,050h,051h,042h,043h,052h,053h,044h,045h,054h,055h,046h,047h,056h,057h	; a61a  @APQBCRSDETUFGVW
	defb 02dh,02eh,03dh,03eh	; a62a

; ----------------------------------------------------------------------
; DATOS x_nombres_palo: Las dos letras de cada palo
;   0xa62e..0xa654  (38 bytes)
DATA_x_nombres_palo:
	defb 020h,030h,021h,031h,022h,032h,023h,033h,024h,034h,025h,035h,020h,030h,021h,031h	; a62e   0!1"2#3$4%5 0!1
	defb 022h,032h,023h,033h,024h,034h,025h,035h,026h,036h,027h,037h,028h,038h,029h,039h	; a63e  "2#3$4%5&6'7(8)9
	defb 02ah,03ah,02bh,03bh,02fh,03fh	; a64e

; ----------------------------------------------------------------------
; DATOS x_dibujos_suelo: El suelo: tee, rough, bunker...
;   0xa654..0xa678  (36 bytes)
DATA_x_dibujos_suelo:
	defb 068h,069h,078h,079h,048h,049h,058h,059h,062h,063h,072h,073h,082h,083h,092h,093h	; a654  hixyHIXYbcrs....
	defb 0a4h,0a5h,0b4h,0b5h,066h,067h,076h,077h,0ffh,0ffh,0ffh,0ffh,088h,089h,098h,099h	; a664  ....fgvw........
	defb 0a8h,0a9h,0b8h,0b9h	; a674

; ----------------------------------------------------------------------
; DATOS x_ficha: La ficha del hoyo
;   0xa678..0xa6c8  (80 bytes)
DATA_x_ficha:
	defb 00bh,00ch,00ch,00ch,00ch,00ch,00ch,00dh,00bh,014h,015h,016h,017h,00ch,00ch,00dh	; a678  ................
	defb 00bh,00ch,00ch,00ch,00ch,00ah,00ch,00dh,00bh,00ch,018h,019h,01ah,00ch,00ch,00dh	; a688  ................
	defb 00bh,00ch,00ch,00ch,00ch,00ch,00ch,00dh,09fh,09fh,09fh,010h,011h,09fh,09fh,09fh	; a698  ................
	defb 09fh,09fh,09fh,012h,013h,09fh,09fh,09fh,02ch,02ch,02ch,02ch,02ch,02ch,02ch,02ch	; a6a8  ........,,,,,,,,
	defb 03ch,03ch,03ch,03ch,03ch,03ch,03ch,03ch,0f2h,0f2h,0f2h,0f2h,0f2h,0f2h,0f2h,0f2h	; a6b8  <<<<<<<<........

; ======================================================================
; CODIGO 0xa6c8..0xacce  (1542 bytes)
; ======================================================================


marco_del_marcador:		; Borra el marcador y pinta los bordes
	call borra_marcador		;a6c8   ; 64 x 256 puntos, azules
	ld a,002h		;a6cb   ; la del marcador
	ld (0cc3ah),a		;a6cd   ; 0xCC3A de que hoja salen las casillas: 0 el campo, 1 la golfista, 2 el marcador, 3 las letras
	ld a,00fh		;a6d0   ; la raya de la derecha
	ld hl,00009h		;a6d2
	ld b,020h		;a6d5
	call b_casillas_abajo		;a6d7   ; b veces la misma, hacia abajo
	ld a,0f2h		;a6da   ; y los bordes
	ld hl,00000h		;a6dc
	ld b,020h		;a6df
	call b_casillas_abajo		;a6e1   ; b veces la misma, hacia abajo
	ld hl,0001fh		;a6e4   ; fila 0, columna 31
	ld b,020h		;a6e7
b_casillas_abajo:		; B veces la misma, hacia abajo
	call casilla		;a6e9   ; a
	inc h			;a6ec
	djnz b_casillas_abajo		;a6ed   ; b veces la misma, hacia abajo
	ret			;a6ef
borra_marcador:		; 64 x 256 puntos, azules
	ld a,002h		;a6f0   ; azul
	ld hl,00008h		;a6f2
	ld bc,00040h		;a6f5   ; 64 puntos de ancho
	exx			;a6f8   ; al otro juego de registros
	ld hl,00000h		;a6f9
	ld bc,00100h		;a6fc
	exx			;a6ff   ; cambia de registros
	jp rellena		;a700   ; un rectangulo
gira:		; Un paso de los 256 del circulo
	ld hl,0d654h		;a703   ; 0xD654 hacia donde
	cp 003h		;a706   ; a la derecha?
	jr z,$+4		;a708
	dec (hl)			;a70a
	cp 034h		;a70b
gira_A70D:
	ld a,(0c0ddh)		;a70d   ; 0xC0DD a quien le toca: 0 o 1
	and a			;a710   ; ¿juega el 1?
	jr nz,gira_A718		;a711
	call trae_la_bola_del_1		;a713   ; once bytes
	jr gira_A71B		;a716
gira_A718:
	call trae_la_bola_del_2		;a718   ; once bytes
gira_A71B:
	ld a,(0d654h)		;a71b   ; 0xD654 hacia donde
	push af			;a71e
	call coseno		;a71f   ; el seno, un cuarto de vuelta antes
	ld a,010h		;a722   ; a 16 puntos
	call por_el_seno		;a724   ; a por lo que haya salido de la tabla del seno
	pop af			;a727
	push hl			;a728
	call seno		;a729   ; DE, con signo
	ld a,010h		;a72c
	call por_el_seno		;a72e   ; a por lo que haya salido de la tabla del seno
	push af			;a731
	ld a,(0c0e4h)		;a732   ; 0xC0E4 si se ve el green de cerca
	and a			;a735   ; ¿se ve el hoyo entero?
	jr z,gira_A740		;a736
	call sitio_en_el_green		;a738   ; c y L
	ld de,00000h		;a73b
	jr gira_A74B		;a73e
gira_A740:
	ld bc,(0d622h)		;a740   ; 0xD622 la bola: X, en puntos
	ld hl,(0d625h)		;a744   ; 0xD625 la bola: Y, en puntos
	ld de,(0d66ch)		;a747   ; 0xD66C lo que ha corrido el campo hacia abajo
gira_A74B:
	xor a			;a74b
	ld d,a			;a74c
	sbc hl,de		;a74d
	pop af			;a74f
	add a,c			;a750
	add a,04dh		;a751   ; el campo empieza en la columna 80, y la flecha se centra
	ld e,a			;a753
	ld a,l			;a754
	pop bc			;a755
	add a,b			;a756
	add a,0fch		;a757
	ld h,a			;a759
	ld l,e			;a75a
	jp pon_flecha		;a75b   ; hacia donde se apunta
gira_A75E:
	ld a,(0c0e4h)		;a75e   ; 0xC0E4 si se ve el green de cerca
	and a			;a761   ; ¿se ve el hoyo entero?
	jr z,gira_A783		;a762
	call sitio_en_el_green		;a764   ; c y L
	ld a,l			;a767
	srl a		;a768
	ld hl,0d686h		;a76a   ; 0xD686 el agujero en el green: Y
	ld b,(hl)			;a76d
	inc b			;a76e
	inc b			;a76f
	srl b		;a770
	sub b			;a772
	ld e,a			;a773
	ld a,c			;a774
	srl a		;a775
	ld hl,0d685h		;a777   ; 0xD685 el agujero en el green: X
	ld b,(hl)			;a77a
	inc b			;a77b
	inc b			;a77c
	srl b		;a77d
	sub b			;a77f
	ld l,a			;a780
	jr gira_A7A9		;a781
gira_A783:
	ld a,(0d622h)		;a783   ; 0xD622 la bola: X, en puntos
	srl a		;a786   ; entre 2
	srl a		;a788   ; entre 4
	ld hl,0d68eh		;a78a   ; 0xD68E el agujero en el hoyo: X
	ld b,(hl)			;a78d
	srl b		;a78e   ; entre 2
	srl b		;a790   ; entre 4
	sub b			;a792
	ld b,a			;a793
	ld hl,(0d625h)		;a794   ; 0xD625 la bola: Y, en puntos
	srl h		;a797
	rr l		;a799
	srl l		;a79b
	ld a,l			;a79d
	ld hl,0d68fh		;a79e   ; 0xD68F el agujero en el hoyo: Y
	ld e,(hl)			;a7a1
	srl e		;a7a2   ; entre 2
	srl e		;a7a4   ; entre 4
	sub e			;a7a6
	ld e,a			;a7a7
	ld l,b			;a7a8
gira_A7A9:
	call rumbo		;a7a9   ; el rumbo que va de la bola a la bandera
	add a,080h		;a7ac   ; desde la bola hacia el agujero
	ld (0d654h),a		;a7ae   ; 0xD654 hacia donde
	ret			;a7b1
elige_efecto:		; Una marca que va y viene por la bola: arriba o abajo cambian el efecto hacia atras; a los lados, la curva
	ld a,(0c0e0h)		;a7b2   ; 0xC0E0 el palo
	sub 011h		;a7b5   ; el putter no lleva efecto
	jr nz,elige_efecto_empieza		;a7b7   ; la marca, en el centro
	inc a			;a7b9
	ld (0d673h),a		;a7ba   ; 0xD673 si es el putter
	jp corre_antes_de_golpear		;a7bd   ; si se tira hacia arriba, ensena la mitad de arriba
elige_efecto_empieza:		; La marca, en el centro
	ld a,(0d67eh)		;a7c0   ; 0xD67E si se ha vuelto atras
	dec a			;a7c3
	jr z,elige_efecto_empieza_A7F5		;a7c4
	ld a,040h		;a7c6   ; empieza en el centro
	ld (0d66fh),a		;a7c8   ; 0xD66F hacia donde va el efecto
	xor a			;a7cb
	ld (0d672h),a		;a7cc   ; 0xD672 si la barra baja
	ld (0d670h),a		;a7cf   ; 0xD670 la marca del efecto: X
	ld (0d671h),a		;a7d2   ; 0xD671 la marca del efecto: Y
	ld (0d665h),a		;a7d5   ; 0xD665 cuenta de paso
	ld a,018h		;a7d8   ; en medio
	ld (0d66eh),a		;a7da   ; 0xD66E la barra del efecto
	ld a,(0d31fh)		;a7dd   ; 0xD31F contra el ordenador
	and a			;a7e0   ; ¿sin ordenador?
	jr z,elige_efecto_empieza_A7F5		;a7e1
	ld a,(0c0ddh)		;a7e3   ; 0xC0DD a quien le toca: 0 o 1
	and a			;a7e6   ; ¿juega el 1?
	jr z,elige_efecto_empieza_A7F5		;a7e7
	ld (0d665h),a		;a7e9   ; 0xD665 cuenta de paso
	call azar		;a7ec   ; once vueltas
	and 003h		;a7ef   ; de una a cuatro vueltas
	inc a			;a7f1
	ld (0d666h),a		;a7f2   ; 0xD666 cuenta de paso
elige_efecto_empieza_A7F5:
	call mando		;a7f5   ; a
	ld (0d66dh),a		;a7f8   ; 0xD66D la tecla de antes
elige_efecto_cuadro:		; Un paso de la marca
	call espera_cuadro		;a7fb   ; hasta la siguiente interrupcion
	ld a,(0d671h)		;a7fe   ; 0xD671 la marca del efecto: Y
	add a,08ch		;a801   ; el centro de la bola grande
	ld h,a			;a803
	ld a,(0d670h)		;a804   ; 0xD670 la marca del efecto: X
	add a,025h		;a807
	ld l,a			;a809
	call pon_efecto		;a80a   ; la marca de donde se golpea la bola
	ld a,(0d665h)		;a80d   ; 0xD665 cuenta de paso
	and a			;a810
	jr z,elige_efecto_cuadro_A81C		;a811
	ld a,(0d666h)		;a813   ; 0xD666 cuenta de paso
	and a			;a816
	jp z,elige_efecto_ya		;a817   ; donde se haya parado
	jr elige_efecto_mueve		;a81a   ; va y viene
elige_efecto_cuadro_A81C:
	ld a,(0d66fh)		;a81c   ; 0xD66F hacia donde va el efecto
	call tuerce_efecto		;a81f   ; izquierda y derecha
	jr nz,elige_efecto_cuadro_A844		;a822
	ld hl,0d66dh		;a824   ; 0xD66D la tecla de antes
	ld a,(hl)			;a827
	ld (hl),c			;a828
	inc a			;a829
	jr z,elige_efecto_cuadro_A839		;a82a
	ld a,c			;a82c
	inc a			;a82d
	jp z,elige_efecto_ya		;a82e   ; donde se haya parado
	inc a			;a831
	jr nz,elige_efecto_cuadro_A839		;a832
	inc a			;a834
	ld (0d67eh),a		;a835   ; 0xD67E si se ha vuelto atras
	ret			;a838
elige_efecto_cuadro_A839:
	call tecla_stop		;a839   ; fila 7, bit 4
	jr nz,elige_efecto_mueve		;a83c   ; va y viene
	ld a,002h		;a83e   ; otra vez la barra
	ld (0d67eh),a		;a840   ; 0xD67E si se ha vuelto atras
	ret			;a843
elige_efecto_cuadro_A844:
	cp 0ffh		;a844   ; ha dado la vuelta por la izquierda?
	jr nz,elige_efecto_cuadro_A84B		;a846
	inc a			;a848
	jr elige_efecto_cuadro_A850		;a849
elige_efecto_cuadro_A84B:
	cp 081h		;a84b   ; y por la derecha?
	jr nz,elige_efecto_cuadro_A850		;a84d
	dec a			;a84f
elige_efecto_cuadro_A850:
	ld (0d66fh),a		;a850   ; 0xD66F hacia donde va el efecto
elige_efecto_mueve:		; Va y viene
	ld a,(0c0dch)		;a853   ; 0xC0DC jugadores y nivel: el bit 0, dos jugadores; el resto, el nivel
	ld b,001h		;a856   ; en PRO va el doble de deprisa
	bit 2,a		;a858   ; PRO
	jr z,elige_efecto_mueve_A85D		;a85a
	inc b			;a85c
elige_efecto_mueve_A85D:
	ld a,(0d672h)		;a85d   ; 0xD672 si la barra baja
	and a			;a860
	ld hl,0d66eh		;a861   ; 0xD66E la barra del efecto
	ld a,(hl)			;a864
	jr z,elige_efecto_mueve_A86F		;a865
	sub b			;a867
	jr nz,elige_efecto_mueve_A87B		;a868
	ld (0d672h),a		;a86a   ; 0xD672 si la barra baja
	jr elige_efecto_mueve_A87B		;a86d
elige_efecto_mueve_A86F:
	add a,b			;a86f
	cp 030h		;a870   ; ha llegado al borde?
	jr nz,elige_efecto_mueve_A87B		;a872
	ld a,001h		;a874
	ld (0d672h),a		;a876   ; 0xD672 si la barra baja
	ld a,030h		;a879
elige_efecto_mueve_A87B:
	ld (hl),a			;a87b
	cp 018h		;a87c   ; pasa por el centro?
	jr nz,elige_efecto_mueve_A88C		;a87e
	ld c,a			;a880
	ld a,(0d665h)		;a881   ; 0xD665 cuenta de paso
	and a			;a884
	ld a,c			;a885
	jr z,elige_efecto_mueve_A88C		;a886
	ld hl,0d666h		;a888   ; 0xD666 cuenta de paso
	dec (hl)			;a88b
elige_efecto_mueve_A88C:
	sub 018h		;a88c   ; contando desde el centro
	ld b,000h		;a88e
	jp p,elige_efecto_mueve_A897		;a890
	neg		;a893   ; en positivo
	ld b,080h		;a895   ; al otro lado
elige_efecto_mueve_A897:
	ld c,a			;a897
	ld a,(0d66fh)		;a898   ; 0xD66F hacia donde va el efecto
	add a,b			;a89b
	push af			;a89c
	call seno		;a89d   ; DE, con signo
	ld a,c			;a8a0
	push bc			;a8a1
	call por_el_seno		;a8a2   ; a por lo que haya salido de la tabla del seno
	ld (0d670h),a		;a8a5   ; 0xD670 la marca del efecto: X
	pop bc			;a8a8
	pop af			;a8a9
	call coseno		;a8aa   ; el seno, un cuarto de vuelta antes
	ld a,c			;a8ad
	call por_el_seno		;a8ae   ; a por lo que haya salido de la tabla del seno
	ld (0d671h),a		;a8b1   ; 0xD671 la marca del efecto: Y
	jp elige_efecto_cuadro		;a8b4   ; un paso de la marca
elige_efecto_ya:		; Donde se haya parado
	ld (0d67eh),a		;a8b7   ; 0xD67E si se ha vuelto atras
corre_antes_de_golpear:		; Si se tira hacia arriba, ensena la mitad de arriba
	ld a,(0d68dh)		;a8ba   ; 0xD68D si el golpe es de prueba, sin pintarlo
	and a			;a8bd   ; ¿un golpe de verdad?
	ret nz			;a8be
	ld a,(0c0e4h)		;a8bf   ; 0xC0E4 si se ve el green de cerca
	and a			;a8c2   ; ¿se ve el hoyo entero?
	ret nz			;a8c3
	ld a,(0d654h)		;a8c4   ; 0xD654 hacia donde
	cp 0c0h		;a8c7   ; hacia abajo no hace falta
	ret nc			;a8c9
	cp 041h		;a8ca
	ret c			;a8cc
	call corrido_maximo		;a8cd   ; 96 lineas en los hoyos altos y ninguna en los otros
	ld bc,(0d66ch)		;a8d0   ; 0xD66C lo que ha corrido el campo hacia abajo
	cp c			;a8d4
	ret z			;a8d5
	ld d,a			;a8d6
	ld hl,(0d625h)		;a8d7   ; 0xD625 la bola: Y, en puntos
	xor a			;a8da
	ld b,a			;a8db
	sbc hl,bc		;a8dc
	ld a,l			;a8de
	add a,007h		;a8df
	and 0f8h		;a8e1   ; en filas de ocho
	sub 018h		;a8e3   ; tres filas de margen
	ret c			;a8e5
	ret z			;a8e6
	ld b,a			;a8e7
	ld a,d			;a8e8
	ld hl,0d66ch		;a8e9   ; 0xD66C lo que ha corrido el campo hacia abajo
	sub (hl)			;a8ec
	ret z			;a8ed
	cp b			;a8ee
	jr nc,corre_antes_de_golpear_A8F2		;a8ef
	ld b,a			;a8f1
corre_antes_de_golpear_A8F2:
	srl b		;a8f2   ; entre 2
	srl b		;a8f4   ; entre 4
	srl b		;a8f6   ; entre 8
	jp golpe_corre_ya		;a8f8   ; tantas filas
tuerce_efecto:		; Izquierda y derecha
	ld b,a			;a8fb
	push bc			;a8fc
	call mando		;a8fd   ; a
	pop bc			;a900
	ld c,a			;a901
	ld a,b			;a902
	ret z			;a903
	ld a,c			;a904
	cp 003h		;a905   ; a la derecha
	jr z,tuerce_efecto_A910		;a907
	cp 007h		;a909   ; a la izquierda
	jr z,$+7		;a90b
	xor a			;a90d
	ld a,b			;a90e
	ret			;a90f
tuerce_efecto_A910:
	inc b			;a910
	cp 005h		;a911
	or 0ffh		;a913
	ld a,b			;a915
	ret			;a916
sin_uso_corrido:		; No la llama nadie
	call corrido_maximo		;a917   ; 96 lineas en los hoyos altos y ninguna en los otros
	ld (0d66ch),a		;a91a   ; 0xD66C lo que ha corrido el campo hacia abajo
	ret			;a91d
corrido_maximo:		; 96 lineas en los hoyos altos y ninguna en los otros
	ld a,(0c0eah)		;a91e   ; 0xC0EA si el hoyo es alto (39 filas) o no (27)
	and a			;a921   ; ¿hoyo corto?
	ld a,000h		;a922
	ret z			;a924
	ld a,060h		;a925   ; 96 lineas
	ret			;a927
bolas_al_tee:		; Las dos
	xor a			;a928
	ld (0d654h),a		;a929   ; 0xD654 hacia donde
	ld (0d661h),a		;a92c   ; 0xD661 si el 1 ha acabado el hoyo
	ld (0d662h),a		;a92f   ; 0xD662 si el 2 ha acabado el hoyo
	ld (0d675h),a		;a932   ; 0xD675 si le ha dado a un arbol
	ld h,a			;a935
	ld l,a			;a936
	ld (0d620h),hl		;a937   ; 0xD620 la bola: X, tres bytes
	ld (0d623h),hl		;a93a   ; 0xD623 la bola: Y, cuatro bytes
	ld (0d627h),hl		;a93d   ; 0xD627 la bola: altura, cuatro bytes
	ld (0d65dh),hl		;a940   ; 0xD65D sitio en el que se vio
	ld (0d65fh),hl		;a943   ; 0xD65F sitio en el que se vio el 2
	ld (0d629h),hl		;a946   ; 0xD629 la bola: altura, en puntos
	inc a			;a949
	ld (0d676h),a		;a94a   ; 0xD676 lo que hay debajo de la bola
	ld (0d677h),a		;a94d   ; 0xD677 lo que habia debajo
	ld a,(0d689h)		;a950   ; 0xD689 el tee: X
	add a,00bh		;a953   ; en medio del tee
	ld (0d622h),a		;a955   ; 0xD622 la bola: X, en puntos
	ld bc,000d8h		;a958   ; 216 lineas de campo
	ld a,(0c0eah)		;a95b   ; 0xC0EA si el hoyo es alto (39 filas) o no (27)
	and a			;a95e   ; ¿hoyo corto?
	jr z,bolas_al_tee_A964		;a95f
	ld bc,00138h		;a961   ; o 312
bolas_al_tee_A964:
	ld (0d663h),bc		;a964   ; 0xD663 hasta que Y llega el campo
	ld hl,(0d68ah)		;a968   ; 0xD68A el tee: Y
	ld de,00007h		;a96b
	add hl,de			;a96e
	ld (0d625h),hl		;a96f   ; 0xD625 la bola: Y, en puntos
	call guarda_la_bola_del_1		;a972   ; once bytes
	jp guarda_la_bola_del_2		;a975   ; once bytes

; ----------------------------------------------------------------------
; ===== EL GOLPE: LA FISICA =====
; ----------------------------------------------------------------------
golpe:		; La bola, cuadro a cuadro, hasta que se para. Con D68D a 1 no pinta ni espera: es el ordenador probando
	xor a			;a978   ; por golpear
	ld (0d61fh),a		;a979   ; 0xD61F la bola: 0 preparada, 1 en marcha, 2 parada
golpe_cuadro:		; Un cuadro de la bola
	call bola_paso		;a97c   ; prepara el golpe la primera vez y luego da un paso por cuadro
	ld a,(0c0ddh)		;a97f   ; 0xC0DD a quien le toca: 0 o 1
	and a			;a982   ; ¿juega el 1?
	jr nz,golpe_cuadro_A98A		;a983
	call guarda_la_bola_del_1		;a985   ; once bytes
	jr golpe_pinta		;a988   ; el que juega es el de siempre
golpe_cuadro_A98A:
	call guarda_la_bola_del_2		;a98a   ; once bytes
golpe_pinta:		; El que juega es el de siempre
	ld a,(0d68dh)		;a98d   ; 0xD68D si el golpe es de prueba, sin pintarlo
	and a			;a990   ; si no es de prueba, se pinta
	call z,pinta_la_bola		;a991   ; donde toque, mas grande cuanto mas alta
	ld a,(0d61fh)		;a994   ; 0xD61F la bola: 0 preparada, 1 en marcha, 2 parada
	cp 002h		;a997   ; ¿parada?
	jr nz,golpe_cuadro		;a999   ; un cuadro de la bola
	ld hl,0ffffh		;a99b   ; para que la siguiente se pinte seguro
	ld (0d65dh),hl		;a99e   ; 0xD65D sitio en el que se vio
	ld (0d65fh),hl		;a9a1   ; 0xD65F sitio en el que se vio el 2
	ld a,(0d68dh)		;a9a4   ; 0xD68D si el golpe es de prueba, sin pintarlo
	and a			;a9a7   ; ¿un golpe de verdad?
	jr z,golpe_acabado		;a9a8   ; que se ha encontrado, y a quien le toca
	ld a,(0c0e4h)		;a9aa   ; 0xC0E4 si se ve el green de cerca
	and a			;a9ad   ; ¿se ve el hoyo entero?
	jr z,golpe_pinta_A9B8		;a9ae
	call sitio_en_el_green		;a9b0   ; c y L
	ld a,c			;a9b3   ; el resultado de la prueba
	ld h,000h		;a9b4
	jr golpe_pinta_A9BE		;a9b6
golpe_pinta_A9B8:
	ld a,(0d622h)		;a9b8   ; 0xD622 la bola: X, en puntos
	ld hl,(0d625h)		;a9bb   ; 0xD625 la bola: Y, en puntos
golpe_pinta_A9BE:
	ld (0db98h),a		;a9be   ; 0xDB98 donde ha caido la prueba: X
	ld (0db99h),hl		;a9c1   ; 0xDB99 donde ha caido la prueba: Y
	ld a,(0d676h)		;a9c4   ; 0xD676 lo que hay debajo de la bola
	ld hl,0db9bh		;a9c7   ; 0xDB9B que habia donde ha caido
	or (hl)			;a9ca
	ld (hl),a			;a9cb
	ld a,(0d678h)		;a9cc   ; 0xD678 lo que habia debajo, apartado
	ld (0d676h),a		;a9cf   ; 0xD676 lo que hay debajo de la bola
	ld a,(0d67ah)		;a9d2   ; 0xD67A apartado
	ld (0d677h),a		;a9d5   ; 0xD677 lo que habia debajo
	ld a,(0d67bh)		;a9d8   ; 0xD67B apartado
	ld (0d662h),a		;a9db   ; 0xD662 si el 2 ha acabado el hoyo
	ld hl,0d641h		;a9de   ; y todo como estaba
	ld de,0d636h		;a9e1   ; 0xD636 la bola del 2, guardada
	ld bc,00007h		;a9e4
	ldir		;a9e7   ; copiado
	ld hl,00000h		;a9e9
	ld (0d63dh),hl		;a9ec   ; 0xD63D la altura de la del 2
	ld (0d63fh),hl		;a9ef   ; 0xD63F la altura de la del 2
	jp trae_la_bola_del_2		;a9f2   ; once bytes
golpe_acabado:		; Que se ha encontrado, y a quien le toca
	ld a,(0c0ddh)		;a9f5   ; 0xC0DD a quien le toca: 0 o 1
	ld hl,0d5f9h		;a9f8   ; 0xD5F9 donde esta la bola del 1
	and a			;a9fb   ; ¿juega el 1?
	jr z,golpe_acabado_A9FF		;a9fc
	inc hl			;a9fe
golpe_acabado_A9FF:
	ld a,(0d676h)		;a9ff   ; 0xD676 lo que hay debajo de la bola
	ld (0cc76h),a		;aa02   ; 0xCC76 donde esta la bola: 1 el tee, 2 rough, 3 bunker, 4 agua, 5 fuera, 7 green, 8 dentro
	ld (hl),a			;aa05
	call mensaje_del_golpe		;aa06   ; donde ha quedado, o lo que ha hecho en el hoyo
	ld a,(0c0e4h)		;aa09   ; 0xC0E4 si se ve el green de cerca
	ld (0d694h),a		;aa0c   ; 0xD694 si se acaba de ver el green de cerca
	ld hl,0d661h		;aa0f   ; 0xD661 si el 1 ha acabado el hoyo
	ld a,(0c0ddh)		;aa12   ; 0xC0DD a quien le toca: 0 o 1
	and a			;aa15   ; ¿juega el 1?
	jr z,golpe_acabado_AA1D		;aa16
	ld b,(hl)			;aa18
	inc hl			;aa19
	ld a,(hl)			;aa1a
	jr golpe_acabado_AA20		;aa1b
golpe_acabado_AA1D:
	ld a,(hl)			;aa1d
	inc hl			;aa1e
	ld b,(hl)			;aa1f
golpe_acabado_AA20:
	and a			;aa20
	jr z,golpe_castigo		;aa21   ; agua o fuera de limites
	call juegan_dos		;aa23   ; NZ si juegan dos
	ld a,008h		;aa26   ; ha acabado el hoyo
	jr z,golpe_acabado_AA33		;aa28
	ld a,b			;aa2a
	and a			;aa2b
	jr z,golpe_castigo		;aa2c   ; agua o fuera de limites
	ld a,008h		;aa2e   ; dentro
	ld (0d5fah),a		;aa30   ; 0xD5FA donde esta la bola del 2
golpe_acabado_AA33:
	ld (0d5f9h),a		;aa33   ; 0xD5F9 donde esta la bola del 1
	jp aleja_el_green		;aa36   ; vuelve a la vista del hoyo entero
golpe_castigo:		; Agua o fuera de limites
	ld a,(0d676h)		;aa39   ; 0xD676 lo que hay debajo de la bola
	ld b,a			;aa3c
	ld a,(0d679h)		;aa3d   ; 0xD679 si esta en el aire
	and a			;aa40   ; ¿en el suelo?
	ld a,b			;aa41
	jr nz,golpe_guarda		;aa42   ; la bola del que ha golpeado
	cp 005h		;aa44   ; en el agua vuelve al ultimo sitio bueno
	jr z,golpe_castigo_AA51		;aa46
	cp 004h		;aa48   ; al agua?
	jr nz,golpe_guarda		;aa4a   ; la bola del que ha golpeado
	call vuelve_al_sitio_bueno		;aa4c   ; el ultimo en seco
	jr golpe_castigo_AA54		;aa4f
golpe_castigo_AA51:
	call vuelve_al_sitio_del_golpe		;aa51   ; fuera de limites, a donde se golpeo
golpe_castigo_AA54:
	call terreno		;aa54   ; pregunta al banco 7
	ld b,a			;aa57
	ld hl,0d5f9h		;aa58   ; 0xD5F9 donde esta la bola del 1
	ld a,(0c0ddh)		;aa5b   ; 0xC0DD a quien le toca: 0 o 1
	and a			;aa5e   ; ¿juega el 1?
	jr z,golpe_castigo_AA62		;aa5f
	inc hl			;aa61
golpe_castigo_AA62:
	ld (hl),b			;aa62
	call pinta_la_bola		;aa63   ; donde toque, mas grande cuanto mas alta
golpe_guarda:		; La bola del que ha golpeado
	ld a,(0c0ddh)		;aa66   ; 0xC0DD a quien le toca: 0 o 1
	and a			;aa69   ; ¿juega el 1?
	push af			;aa6a
	jr z,golpe_guarda_AA72		;aa6b
	call guarda_la_bola_del_2		;aa6d   ; once bytes
	jr golpe_guarda_AA75		;aa70
golpe_guarda_AA72:
	call guarda_la_bola_del_1		;aa72   ; once bytes
golpe_guarda_AA75:
	pop af			;aa75
	ld (0d0adh),a		;aa76   ; 0xD0AD de quien es la ventaja
	call juegan_dos		;aa79   ; NZ si juegan dos
	call nz,a_quien_le_toca		;aa7c   ; si ninguno ha acabado, al que esta mas lejos del agujero
	ld hl,0d5f9h		;aa7f   ; 0xD5F9 donde esta la bola del 1
	ld a,(0d0adh)		;aa82   ; 0xD0AD de quien es la ventaja
	and a			;aa85
	jr z,golpe_guarda_AA8F		;aa86
	inc hl			;aa88
	push hl			;aa89
	call trae_la_bola_del_2		;aa8a   ; once bytes
	jr golpe_guarda_AA93		;aa8d
golpe_guarda_AA8F:
	push hl			;aa8f
	call trae_la_bola_del_1		;aa90   ; once bytes
golpe_guarda_AA93:
	pop hl			;aa93
	ld a,(hl)			;aa94
	ld (0d676h),a		;aa95   ; 0xD676 lo que hay debajo de la bola
	ld (0d677h),a		;aa98   ; 0xD677 lo que habia debajo
	ld (0cc76h),a		;aa9b   ; 0xCC76 donde esta la bola: 1 el tee, 2 rough, 3 bunker, 4 agua, 5 fuera, 7 green, 8 dentro
	ld a,(0c0e4h)		;aa9e   ; 0xC0E4 si se ve el green de cerca
	and a			;aaa1   ; ¿se ve el hoyo entero?
	jr z,golpe_corre		;aaa2   ; si la bola se ha ido de lo que se ve, el campo la sigue
	call juegan_dos		;aaa4   ; NZ si juegan dos
	jr z,golpe_corre		;aaa7   ; si la bola se ha ido de lo que se ve, el campo la sigue
	ld a,(hl)			;aaa9
	cp 007h		;aaaa   ; en el green?
	call nz,aleja_el_green		;aaac   ; vuelve a la vista del hoyo entero
golpe_corre:		; Si la bola se ha ido de lo que se ve, el campo la sigue
	ld hl,(0d68ah)		;aaaf   ; 0xD68A el tee: Y
	ld de,00007h		;aab2
	add hl,de			;aab5
	ld de,(0d625h)		;aab6   ; 0xD625 la bola: Y, en puntos
	and a			;aaba
	sbc hl,de		;aabb   ; esta en el tee?
	jr nz,golpe_corre_AAC9		;aabd
	ld a,(0d689h)		;aabf   ; 0xD689 el tee: X
	add a,00bh		;aac2
	ld hl,0d622h		;aac4   ; 0xD622 la bola: X, en puntos
	sub (hl)			;aac7
	ret z			;aac8
golpe_corre_AAC9:
	ld a,(0c0e4h)		;aac9   ; 0xC0E4 si se ve el green de cerca
	and a			;aacc   ; ¿se ve el hoyo entero?
	ret nz			;aacd
	ld a,(0d66ch)		;aace   ; 0xD66C lo que ha corrido el campo hacia abajo
	ld hl,(0d625h)		;aad1   ; 0xD625 la bola: Y, en puntos
	ld e,a			;aad4
	xor a			;aad5
	ld d,a			;aad6
	sbc hl,de		;aad7
	ld a,l			;aad9
	add a,007h		;aada
	and 0f8h		;aadc
	sub 0b8h		;aade   ; 184 lineas: por debajo de lo que se ve
	jr c,golpe_corre_abajo		;aae0   ; o hacia abajo
	ret z			;aae2
	cp 032h		;aae3   ; demasiado lejos
	jr nc,golpe_corre_abajo		;aae5   ; o hacia abajo
	ld b,a			;aae7
	push bc			;aae8
	call corrido_maximo		;aae9   ; 96 lineas en los hoyos altos y ninguna en los otros
	pop bc			;aaec
	ld hl,0d66ch		;aaed   ; 0xD66C lo que ha corrido el campo hacia abajo
	sub (hl)			;aaf0
	ret z			;aaf1
	cp b			;aaf2
	jr nc,golpe_corre_AAF6		;aaf3
	ld b,a			;aaf5
golpe_corre_AAF6:
	srl b		;aaf6   ; entre 2
	srl b		;aaf8   ; entre 4
	srl b		;aafa   ; entre 8
	jr golpe_corre_ya		;aafc   ; tantas filas
golpe_corre_abajo:		; O hacia abajo
	neg		;aafe   ; en positivo
	ld b,a			;ab00
	ld hl,0d66ch		;ab01   ; 0xD66C lo que ha corrido el campo hacia abajo
	ld a,(hl)			;ab04
	cp b			;ab05
	jr nc,golpe_corre_abajo_AB09		;ab06
	ld b,a			;ab08
golpe_corre_abajo_AB09:
	sub b			;ab09
	srl b		;ab0a   ; entre 2
	srl b		;ab0c   ; entre 4
	srl b		;ab0e   ; entre 8
	jr $+5		;ab10
golpe_corre_ya:		; Tantas filas
	ld a,001h		;ab12
	cp 0afh		;ab14   ; el AF de dentro de este cp es un `xor a`: 0xAC21 salta ahi para correr al reves
	jp corre_varias		;ab16   ; b filas
juegan_dos:		; NZ si juegan dos
	ld a,(0c0dch)		;ab19   ; 0xC0DC jugadores y nivel: el bit 0, dos jugadores; el resto, el nivel
	bit 0,a		;ab1c   ; dos jugadores
	ret nz			;ab1e
	ld a,(0d07bh)		;ab1f   ; 0xD07B juego: 0 por golpes, 1 por hoyos, 2 a 5 torneo de 1 a 4 dias
	and a			;ab22   ; ¿por golpes?
	ret			;ab23
a_quien_le_toca:		; Si ninguno ha acabado, al que esta mas lejos del agujero
	ld hl,0d661h		;ab24   ; 0xD661 si el 1 ha acabado el hoyo
	ld a,(hl)			;ab27
	inc hl			;ab28
	ld b,(hl)			;ab29
	cp b			;ab2a   ; los dos igual?
	jp nz,a_quien_ya		;ab2b   ; se trae su bola
	and a			;ab2e
	ret nz			;ab2f
	ld hl,0d5f9h		;ab30   ; 0xD5F9 donde esta la bola del 1
	ld a,(hl)			;ab33
	inc hl			;ab34
	ld b,(hl)			;ab35
	cp b			;ab36   ; en el mismo suelo?
	jr z,a_quien_le_toca_AB49		;ab37
	cp 007h		;ab39   ; el que esta en el green espera
	ld a,001h		;ab3b
	jp z,a_quien_ya		;ab3d   ; se trae su bola
	ld a,b			;ab40
	cp 007h		;ab41
	ld a,000h		;ab43
	jr z,a_quien_ya		;ab45   ; se trae su bola
	jr a_quien_le_toca_AB4D		;ab47
a_quien_le_toca_AB49:
	cp 007h		;ab49
	jr z,a_quien_le_toca_AB7F		;ab4b
a_quien_le_toca_AB4D:
	ld hl,(0d630h)		;ab4d
	ld de,(0d63bh)		;ab50
	xor a			;ab54
	sbc hl,de		;ab55
	jp p,a_quien_le_toca_AB60		;ab57
	ex de,hl			;ab5a
	ld h,a			;ab5b
	ld l,a			;ab5c
	and a			;ab5d
	sbc hl,de		;ab5e
a_quien_le_toca_AB60:
	ld a,h			;ab60
	and a			;ab61
	jr nz,a_quien_le_toca_ABB0		;ab62
	ld b,l			;ab64
	ld a,(0d62dh)		;ab65
	ld hl,0d638h		;ab68
	sub (hl)			;ab6b
	jp p,a_quien_le_toca_AB71		;ab6c
	neg		;ab6f   ; en positivo
a_quien_le_toca_AB71:
	cp 009h		;ab71
	jr nc,a_quien_le_toca_ABB0		;ab73
	ld c,a			;ab75
	ld a,b			;ab76
	cp 009h		;ab77
	jr nc,a_quien_le_toca_ABB0		;ab79
	ld e,b			;ab7b
	ld l,c			;ab7c
	jr a_quien_le_toca_ABA6		;ab7d
a_quien_le_toca_AB7F:
	call trae_la_bola_del_1		;ab7f   ; once bytes
	call sitio_en_el_green		;ab82   ; c y L
	ld h,c			;ab85
	push hl			;ab86
	call trae_la_bola_del_2		;ab87   ; once bytes
	call sitio_en_el_green		;ab8a   ; c y L
	pop de			;ab8d
	ld a,e			;ab8e
	sub l			;ab8f
	jp p,a_quien_le_toca_AB95		;ab90
	neg		;ab93   ; en positivo
a_quien_le_toca_AB95:
	cp 009h		;ab95
	jr nc,a_quien_le_toca_ABB0		;ab97
	ld e,a			;ab99
	ld a,d			;ab9a
	sub c			;ab9b
	jp p,a_quien_le_toca_ABA1		;ab9c
	neg		;ab9f   ; en positivo
a_quien_le_toca_ABA1:
	cp 009h		;aba1
	jr nc,a_quien_le_toca_ABB0		;aba3
	ld l,a			;aba5
a_quien_le_toca_ABA6:
	call distancia		;aba6   ; la raiz de la suma de los cuadrados, hasta 127
	cp 009h		;aba9
	ld a,(0d0adh)		;abab   ; 0xD0AD de quien es la ventaja
	jr c,a_quien_ya		;abae   ; se trae su bola
a_quien_le_toca_ABB0:
	xor a			;abb0
	call distancia_al_agujero		;abb1   ; la de uno de los dos
	push af			;abb4
	ld a,001h		;abb5
	call distancia_al_agujero		;abb7   ; la de uno de los dos
	ld b,a			;abba
	pop af			;abbb
	cp b			;abbc
	ld a,000h		;abbd
	jr nc,a_quien_ya		;abbf   ; se trae su bola
	inc a			;abc1
a_quien_ya:		; Se trae su bola
	ld (0d0adh),a		;abc2   ; 0xD0AD de quien es la ventaja
	and a			;abc5
	jp z,trae_la_bola_del_1		;abc6   ; once bytes
	jp trae_la_bola_del_2		;abc9   ; once bytes
distancia_al_agujero:		; La de uno de los dos
	and a			;abcc
	jr nz,distancia_al_agujero_ABD4		;abcd
	call trae_la_bola_del_1		;abcf   ; once bytes
	jr distancia_al_agujero_ABD7		;abd2
distancia_al_agujero_ABD4:
	call trae_la_bola_del_2		;abd4   ; once bytes
distancia_al_agujero_ABD7:
	ld a,(0c0e4h)		;abd7   ; 0xC0E4 si se ve el green de cerca
	and a			;abda   ; ¿se ve el hoyo entero?
	jr z,distancia_al_agujero_ABEB		;abdb
	call sitio_en_el_green		;abdd   ; c y L
	ld a,(0d685h)		;abe0   ; 0xD685 el agujero en el green: X
	ld e,a			;abe3
	ld a,(0d686h)		;abe4   ; 0xD686 el agujero en el green: Y
	ld d,a			;abe7
	ld a,c			;abe8
	jr distancia_larga		;abe9   ; la raiz de 16 bits, buscada por mitades
distancia_al_agujero_ABEB:
	ld a,(0d68eh)		;abeb   ; 0xD68E el agujero en el hoyo: X
	ld e,a			;abee
	ld a,(0d68fh)		;abef   ; 0xD68F el agujero en el hoyo: Y
	ld d,a			;abf2
	ld hl,(0d625h)		;abf3   ; 0xD625 la bola: Y, en puntos
	ld a,(0d622h)		;abf6   ; 0xD622 la bola: X, en puntos
distancia_larga:		; La raiz de 16 bits, buscada por mitades
	sub e			;abf9
	bit 7,a		;abfa
	jr z,distancia_larga_AC00		;abfc
	neg		;abfe   ; en positivo
distancia_larga_AC00:
	ld c,a			;ac00
	xor a			;ac01
	ld e,d			;ac02
	ld d,a			;ac03
	sbc hl,de		;ac04
	bit 7,h		;ac06
	jr z,distancia_larga_AC10		;ac08
	ex de,hl			;ac0a
	ld l,a			;ac0b
	ld h,a			;ac0c
	and a			;ac0d
	sbc hl,de		;ac0e
distancia_larga_AC10:
	ld a,(0c0e4h)		;ac10   ; 0xC0E4 si se ve el green de cerca
	and a			;ac13   ; ¿se ve el hoyo entero?
	jr nz,distancia_larga_AC20		;ac14
	srl h		;ac16
	rr l		;ac18
	srl l		;ac1a
	srl c		;ac1c
	srl c		;ac1e
distancia_larga_AC20:
	ld e,l			;ac20
	ld l,c			;ac21
	jp distancia		;ac22   ; la raiz de la suma de los cuadrados, hasta 127
bola_paso:		; Prepara el golpe la primera vez y luego da un paso por cuadro
	ld a,(0d61fh)		;ac25   ; 0xD61F la bola: 0 preparada, 1 en marcha, 2 parada
	and a			;ac28   ; ¿por golpear?
	jp nz,bola_avanza		;ac29   ; suma las tres velocidades al sitio
	xor a			;ac2c
	ld (0d67ch),a		;ac2d   ; 0xD67C si ha dado en el borde del hoyo
	ld (0d675h),a		;ac30   ; 0xD675 si le ha dado a un arbol
	inc a			;ac33
	ld (0d68ch),a		;ac34   ; 0xD68C si la bola suena al volar
	ld a,010h		;ac37   ; lejos del agujero, para empezar
	ld (0d66bh),a		;ac39   ; 0xD66B lo mas cerca que ha pasado del hoyo
	call guarda_sitio_del_golpe		;ac3c   ; por si se va fuera
	call guarda_sitio_bueno		;ac3f   ; por si cae al agua
	ld a,(0d68dh)		;ac42   ; 0xD68D si el golpe es de prueba, sin pintarlo
	and a			;ac45   ; ¿un golpe de verdad?
	jr z,bola_paso_AC6B		;ac46
	xor a			;ac48   ; callada
	ld (0d68ch),a		;ac49   ; 0xD68C si la bola suena al volar
	ld (0db9bh),a		;ac4c   ; 0xDB9B que habia donde ha caido
	ld a,(0d676h)		;ac4f   ; 0xD676 lo que hay debajo de la bola
	ld (0d678h),a		;ac52   ; 0xD678 lo que habia debajo, apartado
	ld a,(0d677h)		;ac55   ; 0xD677 lo que habia debajo
	ld (0d67ah),a		;ac58   ; 0xD67A apartado
	ld a,(0d662h)		;ac5b   ; 0xD662 si el 2 ha acabado el hoyo
	ld (0d67bh),a		;ac5e   ; 0xD67B apartado
	ld a,018h		;ac61   ; la marca, en el centro
	ld (0d66eh),a		;ac63   ; 0xD66E la barra del efecto
	ld a,040h		;ac66
	ld (0d66fh),a		;ac68   ; 0xD66F hacia donde va el efecto
bola_paso_AC6B:
	ld a,(0c0e0h)		;ac6b   ; 0xC0E0 el palo
	cp 011h		;ac6e   ; el putter, el 17
	ld a,000h		;ac70
	jr nz,bola_paso_AC75		;ac72
	inc a			;ac74
bola_paso_AC75:
	ld (0d673h),a		;ac75   ; 0xD673 si es el putter
	ld a,(0d676h)		;ac78   ; 0xD676 lo que hay debajo de la bola
	push af			;ac7b
	add a,a			;ac7c   ; x2
	ld b,a			;ac7d
	ld a,(0d67fh)		;ac7e   ; 0xD67F el dia que hace: 0, 1 o 2
	and 002h		;ac81   ; solo cuenta si llueve
	srl a		;ac83
	add a,b			;ac85
	ld hl,0acceh		;ac86   ; la fuerza que quita el suelo
	call lee_de_tabla		;ac89   ; a =
	ld e,a			;ac8c
	pop af			;ac8d
	cp 002h		;ac8e   ; desde la arena, y en los niveles altos, quita mas
	jr nz,bola_paso_AC9C		;ac90
	ld a,(0c0dch)		;ac92   ; 0xC0DC jugadores y nivel: el bit 0, dos jugadores; el resto, el nivel
	and 006h		;ac95
	add a,a			;ac97   ; x2
	neg		;ac98   ; en positivo
	add a,e			;ac9a   ; a mas nivel, menos fuerza desde el rough
	ld e,a			;ac9b
bola_paso_AC9C:
	ld a,(0c0e1h)		;ac9c   ; 0xC0E1 la potencia, de 0 a 47
	add a,008h		;ac9f   ; la potencia mas 8, por lo que quita el suelo
	call por		;aca1   ; HL = A x E
	ld e,a			;aca4
	ld a,(0c0e0h)		;aca5   ; 0xC0E0 el palo
	ld hl,0b748h		;aca8   ; y por la fuerza del palo
	call lee_de_tabla		;acab   ; a =
	call con_cuatro_teclas		;acae   ; con STOP, BS, SELECT y RETURN pulsadas a la vez, el palo pega 11 mas
	call por		;acb1   ; HL = A x E
	add hl,hl			;acb4
	ld a,h			;acb5
	ld (0d66ah),a		;acb6   ; 0xD66A fuerza del golpe
	jr $+37		;acb9
con_cuatro_teclas:		; Con STOP, BS, SELECT y RETURN pulsadas a la vez, el palo pega 11 mas
	push af			;acbb
	push de			;acbc
	ld a,007h		;acbd
	call 00141h		;acbf   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix | la fila 7
	xor 00fh		;acc2   ; cero solo con los bits 4 a 7 pulsados y los otros no
	ld b,00bh		;acc4
	jr z,con_cuatro_teclas_ACCA		;acc6
	ld b,000h		;acc8
con_cuatro_teclas_ACCA:
	pop de			;acca
	pop af			;accb
	add a,b			;accc
	ret			;accd

; ----------------------------------------------------------------------
; DATOS t_fuerza_suelo: Lo que queda del golpe segun el suelo y el dia
;   0xacce..0xacde  (16 bytes)
DATA_t_fuerza_suelo:
	defb 0ffh,0fdh,0ffh,0fdh,0fdh,0fch,0cch,0cbh,000h,000h,000h,000h,000h,000h,0ffh,0fdh	; acce  ................

; ======================================================================
; CODIGO 0xacde..0xaf42  (612 bytes)
; ======================================================================


bola_paso_efecto:		; Lo que se ha elegido en la bola grande
	ld a,(0d673h)		;acde   ; 0xD673 si es el putter
	and a			;ace1   ; ¿no es el putter?
	jr z,bola_efecto		;ace2   ; el putter no lleva efecto
	ld a,004h		;ace4   ; el angulo de siempre
	ld (0d656h),a		;ace6   ; 0xD656 el efecto hacia atras
	xor a			;ace9
	ld (0d655h),a		;acea   ; 0xD655 el efecto a los lados
	jr bola_sube		;aced   ; el angulo del palo reparte la fuerza entre adelante y arriba
bola_efecto:		; La marca, en una parte de lado y otra hacia atras
	ld a,(0d66eh)		;acef   ; 0xD66E la barra del efecto
	sub 018h		;acf2   ; contando desde el centro
	ld b,000h		;acf4
	jp p,bola_efecto_ACFD		;acf6
	neg		;acf9   ; en positivo
	ld b,080h		;acfb
bola_efecto_ACFD:
	ld c,a			;acfd
	ld a,(0d66fh)		;acfe   ; 0xD66F hacia donde va el efecto
	add a,b			;ad01
	push af			;ad02
	call seno		;ad03   ; DE, con signo
	ld a,c			;ad06
	push bc			;ad07
	call por_el_seno		;ad08   ; a por lo que haya salido de la tabla del seno
	neg		;ad0b   ; en positivo
	ld (0d655h),a		;ad0d   ; 0xD655 el efecto a los lados
	pop bc			;ad10
	pop af			;ad11
	call coseno		;ad12   ; el seno, un cuarto de vuelta antes
	ld a,c			;ad15
	call por_el_seno		;ad16   ; a por lo que haya salido de la tabla del seno
	ld a,h			;ad19
	add a,004h		;ad1a   ; ya con el angulo del palo
	ld (0d656h),a		;ad1c   ; 0xD656 el efecto hacia atras
	ld a,(0d676h)		;ad1f   ; 0xD676 lo que hay debajo de la bola
	cp 002h		;ad22   ; ¿rough?
	jr z,bola_efecto_arena		;ad24   ; desde el rough y el bunker no hay efecto hacia atras
	cp 003h		;ad26   ; ¿arena?
	jr nz,bola_efecto_fuerza		;ad28   ; con efecto hacia delante pega menos
bola_efecto_arena:		; Desde el rough y el bunker no hay efecto hacia atras
	xor a			;ad2a
	ld (0d656h),a		;ad2b   ; 0xD656 el efecto hacia atras
bola_efecto_fuerza:		; Con efecto hacia delante pega menos
	ld a,(0d656h)		;ad2e   ; 0xD656 el efecto hacia atras
	and a			;ad31
	jp p,bola_sube		;ad32   ; el angulo del palo reparte la fuerza entre adelante y arriba
	ld hl,0d66ah		;ad35   ; 0xD66A fuerza del golpe
	ld a,(hl)			;ad38
	sra (hl)		;ad39
	sra (hl)		;ad3b
	sub (hl)			;ad3d
	ld (hl),a			;ad3e
bola_sube:		; El angulo del palo reparte la fuerza entre adelante y arriba
	ld a,(0d656h)		;ad3f   ; 0xD656 el efecto hacia atras
	sub 004h		;ad42   ; lo que se ha apartado del centro
	jp p,bola_sube_AD49		;ad44
	neg		;ad47   ; en positivo
bola_sube_AD49:
	ld e,a			;ad49
	ld a,(0d66ah)		;ad4a   ; 0xD66A fuerza del golpe
	call por_signo		;ad4d   ; lo mismo, con signo
	add hl,hl			;ad50
	ld b,h			;ad51
	ld hl,0d66ah		;ad52   ; 0xD66A fuerza del golpe
	ld a,(hl)			;ad55
	sub b			;ad56
	ld (hl),a			;ad57
	ld a,(0d673h)		;ad58   ; 0xD673 si es el putter
	and a			;ad5b   ; ¿no es el putter?
	ld a,000h		;ad5c
	jr nz,bola_sube_AD76		;ad5e
	ld a,(0c0e0h)		;ad60   ; 0xC0E0 el palo
	ld hl,0b736h		;ad63   ; lo tumbado que esta el palo
	call lee_de_tabla		;ad66   ; a =
	ld b,a			;ad69
	ld a,(0d656h)		;ad6a   ; 0xD656 el efecto hacia atras
	sub 004h		;ad6d
	sra a		;ad6f
	sra a		;ad71
	sra a		;ad73
	add a,b			;ad75
bola_sube_AD76:
	add a,040h		;ad76   ; el angulo, desde la vertical
	push af			;ad78
	call seno		;ad79   ; DE, con signo
	ld a,(0d66ah)		;ad7c   ; 0xD66A fuerza del golpe
	call por_el_seno		;ad7f   ; a por lo que haya salido de la tabla del seno
	ld (0d652h),hl		;ad82   ; 0xD652 fuerza del golpe
	pop af			;ad85
	call coseno		;ad86   ; el seno, un cuarto de vuelta antes
	ld a,(0d66ah)		;ad89   ; 0xD66A fuerza del golpe
	call por_el_seno		;ad8c   ; a por lo que haya salido de la tabla del seno
	xor a			;ad8f
	ld (0d651h),a		;ad90   ; 0xD651 velocidad hacia arriba, el signo
	add hl,hl			;ad93
	rl a		;ad94
	add hl,hl			;ad96
	rl a		;ad97
	add hl,hl			;ad99
	rl a		;ad9a
	ld (0d650h),a		;ad9c   ; 0xD650 velocidad hacia arriba
	ld (0d64eh),hl		;ad9f   ; 0xD64E velocidad hacia arriba
	ld a,h			;ada2   ; ¿HL = 0?
	or l			;ada3
	jr z,bola_sube_ADA8		;ada4
	ld a,001h		;ada6   ; en el aire
bola_sube_ADA8:
	ld (0d679h),a		;ada8   ; 0xD679 si esta en el aire
	ld a,001h		;adab   ; en marcha
	ld (0d61fh),a		;adad   ; 0xD61F la bola: 0 preparada, 1 en marcha, 2 parada
bola_reparte:		; La fuerza de adelante, en X y en Y segun el rumbo
	ld a,(0d654h)		;adb0   ; 0xD654 hacia donde
	push af			;adb3
	call seno		;adb4   ; DE, con signo
	ld hl,(0d652h)		;adb7   ; 0xD652 fuerza del golpe
	call por_con_signo		;adba   ; 16 bits por 8, con signo
	xor a			;adbd
	bit 7,h		;adbe
	jr z,bola_reparte_ADC3		;adc0
	dec a			;adc2
bola_reparte_ADC3:
	add hl,hl			;adc3
	adc a,a			;adc4
	ld (0d648h),hl		;adc5   ; 0xD648 velocidad a lo ancho
	ld (0d64ah),a		;adc8
	pop af			;adcb
	call coseno		;adcc   ; el seno, un cuarto de vuelta antes
	ld hl,(0d652h)		;adcf   ; 0xD652 fuerza del golpe
	call por_con_signo		;add2   ; 16 bits por 8, con signo
	xor a			;add5
	bit 7,h		;add6
	jr z,bola_reparte_ADDB		;add8
	dec a			;adda
bola_reparte_ADDB:
	add hl,hl			;addb
	rl a		;addc
	ld (0d64bh),hl		;adde   ; 0xD64B velocidad a lo alto
	ld (0d64dh),a		;ade1   ; 0xD64D velocidad a lo alto, el signo
	ret			;ade4
bola_avanza:		; Suma las tres velocidades al sitio
	ld hl,0d648h		;ade5   ; 0xD648 velocidad a lo ancho
	ld de,0d620h		;ade8   ; 0xD620 la bola: X, tres bytes
	call suma_3		;adeb
	ld a,(0d64dh)		;adee   ; 0xD64D velocidad a lo alto, el signo
	bit 7,a		;adf1
	ld b,000h		;adf3
	jr z,bola_avanza_ADF8		;adf5
	dec b			;adf7
bola_avanza_ADF8:
	push bc			;adf8
	ld hl,0d64bh		;adf9   ; 0xD64B velocidad a lo alto
	ld de,0d623h		;adfc   ; 0xD623 la bola: Y, cuatro bytes
	call suma_3		;adff
	ld a,(de)			;ae02
	pop bc			;ae03
	adc a,b			;ae04
	ld (de),a			;ae05
	ld hl,0d64eh		;ae06   ; 0xD64E velocidad hacia arriba
	ld de,0d627h		;ae09   ; 0xD627 la bola: altura, cuatro bytes
	call suma_4		;ae0c   ; lo mismo, cuatro
	ld a,(0d679h)		;ae0f   ; 0xD679 si esta en el aire
	and a			;ae12   ; ¿en el suelo?
	jp z,bola_rueda		;ae13   ; en el suelo rueda
	ld hl,0b72eh		;ae16   ; en el aire, el peso
	ld de,0d64eh		;ae19   ; 0xD64E velocidad hacia arriba
	call resta_4		;ae1c   ; cae un poco mas deprisa cada cuadro
	ld a,(0d62ah)		;ae1f   ; 0xD62A la bola: altura, el signo
	and a			;ae22
	jp p,vuela		;ae23   ; aun no ha tocado el suelo
	xor a			;ae26   ; callada
	ld (0d68ch),a		;ae27   ; 0xD68C si la bola suena al volar
	ld hl,0d627h		;ae2a   ; 0xD627 la bola: altura, cuatro bytes
	ld b,004h		;ae2d
bola_avanza_AE2F:
	ld (hl),a			;ae2f
	inc hl			;ae30
	djnz bola_avanza_AE2F		;ae31
	call terreno		;ae33   ; pregunta al banco 7
	cp 003h		;ae36   ; ¿arena?
	jr nz,bola_avanza_AE3E		;ae38
	ld a,006h		;ae3a   ; en la arena se clava, con su ruido
	jr bola_avanza_AE46		;ae3c
bola_avanza_AE3E:
	cp 004h		;ae3e
	ld b,00bh		;ae40   ; el ruido del bote
	jr nz,bola_bota		;ae42   ; fuera del agua y de la arena, bota
	ld a,00ah		;ae44   ; el chapuzon
bola_avanza_AE46:
	call quieta		;ae46   ; y ahi se queda
	ld b,a			;ae49
bola_bota:		; Toca el suelo
	ld a,(0d68dh)		;ae4a   ; 0xD68D si el golpe es de prueba, sin pintarlo
	and a			;ae4d   ; ¿un golpe de verdad?
	ld a,b			;ae4e
	call z,suena		;ae4f   ; a
	ld de,0d64eh		;ae52   ; 0xD64E velocidad hacia arriba
	call niega_4		;ae55   ; al botar, la velocidad cambia de signo
	ld a,002h		;ae58   ; y se queda en la cuarta parte
bola_bota_entre_4:		; Lo parte en cuatro
	ld hl,0d651h		;ae5a   ; 0xD651 velocidad hacia arriba, el signo
	sra (hl)		;ae5d
	dec hl			;ae5f
	ld b,003h		;ae60   ; cuatro bytes
bola_bota_entre_4_AE62:
	rr (hl)		;ae62
	dec hl			;ae64
	djnz bola_bota_entre_4_AE62		;ae65
	dec a			;ae67
	jr nz,bola_bota_entre_4		;ae68   ; lo parte en cuatro
	ld hl,0d651h		;ae6a   ; 0xD651 velocidad hacia arriba, el signo
	ld a,(hl)			;ae6d
	dec hl			;ae6e
	or (hl)			;ae6f
	ld a,001h		;ae70
	jr nz,bola_bota_ya		;ae72   ; sigue en el aire o ya rueda
	dec hl			;ae74
	ld a,(hl)			;ae75
	cp 010h		;ae76   ; muy poca cosa ya?
	ld a,001h		;ae78
	jr nc,bola_bota_ya		;ae7a   ; sigue en el aire o ya rueda
	push hl			;ae7c
	call rumbo_de_la_bola		;ae7d   ; el de sus dos velocidades
	add a,080h		;ae80   ; el efecto tira hacia atras
	ld (0d655h),a		;ae82   ; 0xD655 el efecto a los lados
	pop hl			;ae85
	xor a			;ae86
	ld (hl),a			;ae87   ; ya no bota
	dec hl			;ae88
	ld (hl),a			;ae89
	ld hl,0d656h		;ae8a   ; al rodar, el efecto se nota cuatro veces mas
	sla (hl)		;ae8d
	sla (hl)		;ae8f
bola_bota_ya:		; Sigue en el aire o ya rueda
	ld (0d679h),a		;ae91   ; 0xD679 si esta en el aire
	jp donde_esta		;ae94   ; mira si se ha salido y que hay debajo
bola_rueda:		; En el suelo
	ld a,(0d676h)		;ae97   ; 0xD676 lo que hay debajo de la bola
	cp 007h		;ae9a   ; ¿el green?
	jr nz,bola_rueda_fuera		;ae9c   ; en el green tira la cuesta
	call velocidad		;ae9e   ; la raiz de la suma de los cuadrados
	ld c,a			;aea1
	ld a,(0d3b0h)		;aea2   ; 0xD3B0 la cuesta del green: hacia donde y cuanta
	push af			;aea5
	and 00fh		;aea6
	ld b,a			;aea8
	ld a,c			;aea9
	cp 003h		;aeaa   ; va despacio?
	ld a,b			;aeac
	jr c,bola_rueda_con_la_cuesta		;aead   ; la fuerza de la cuesta
	add a,a			;aeaf   ; x2
	add a,a			;aeb0   ; x4
	add a,a			;aeb1   ; x8
bola_rueda_con_la_cuesta:		; La fuerza de la cuesta
	ld b,a			;aeb2
	pop af			;aeb3
	and 0f0h		;aeb4   ; hacia donde cae el green
	push af			;aeb6
	call seno		;aeb7   ; DE, con signo
	ld a,b			;aeba
	push bc			;aebb
	call por_el_seno		;aebc   ; a por lo que haya salido de la tabla del seno
	ld hl,00000h		;aebf
	bit 7,a		;aec2
	jr z,bola_rueda_con_la_cuesta_AEC7		;aec4
	dec hl			;aec6
bola_rueda_con_la_cuesta_AEC7:
	ld (0d665h),a		;aec7   ; 0xD665 cuenta de paso
	ld (0d666h),hl		;aeca   ; 0xD666 cuenta de paso
	ld hl,0d665h		;aecd   ; 0xD665 cuenta de paso
	ld de,0d648h		;aed0   ; 0xD648 velocidad a lo ancho
	call suma_3		;aed3
	pop bc			;aed6
	pop af			;aed7
	call coseno		;aed8   ; el seno, un cuarto de vuelta antes
	ld a,b			;aedb
	call por_el_seno		;aedc   ; a por lo que haya salido de la tabla del seno
	ld hl,00000h		;aedf
	bit 7,a		;aee2
	jr z,bola_rueda_con_la_cuesta_AEE7		;aee4
	dec hl			;aee6
bola_rueda_con_la_cuesta_AEE7:
	ld (0d665h),a		;aee7   ; 0xD665 cuenta de paso
	ld (0d666h),hl		;aeea   ; 0xD666 cuenta de paso
	ld hl,0d665h		;aeed   ; 0xD665 cuenta de paso
	ld de,0d64bh		;aef0   ; 0xD64B velocidad a lo alto
	call suma_3		;aef3
	ld a,(0d67fh)		;aef6   ; 0xD67F el dia que hace: 0, 1 o 2
	and 002h		;aef9   ; solo cuenta si llueve
	ld hl,0af4ah		;aefb
	call lee_de_tabla		;aefe   ; a =
	inc hl			;af01
	ld c,(hl)			;af02
	push bc			;af03
	call frena		;af04   ; le quita a cada velocidad una parte
	call tira_del_efecto		;af07   ; al rodar, el efecto hacia atras y el de lado empujan
	ld b,001h		;af0a
	call gasta_el_efecto		;af0c   ; b pasos menos de efecto hacia atras
	pop bc			;af0f
	call se_para		;af10   ; si va mas despacio que C, se acabo
	call mira_el_agujero		;af13   ; a menos de tres puntos, puede entrar
	jp donde_esta		;af16   ; mira si se ha salido y que hay debajo
bola_rueda_fuera:		; En el hoyo entero
	ld b,a			;af19
	ld a,(0d675h)		;af1a   ; 0xD675 si le ha dado a un arbol
	cp 002h		;af1d   ; ¿ya frenada por el arbol?
	ld a,b			;af1f   ; contra un arbol
	jp z,donde_esta		;af20   ; mira si se ha salido y que hay debajo
	add a,a			;af23   ; x2
	push af			;af24
	ld hl,0af42h		;af25
	call lee_de_tabla		;af28   ; a =
	inc hl			;af2b
	ld h,(hl)			;af2c
	ld l,a			;af2d
	ex de,hl			;af2e
	pop af			;af2f
	add a,a			;af30   ; x2
	ld b,a			;af31
	ld a,(0d67fh)		;af32   ; 0xD67F el dia que hace: 0, 1 o 2
	and 002h		;af35   ; solo cuenta si llueve
	add a,b			;af37
	ld hl,0af4eh		;af38
	call lee_de_tabla		;af3b   ; a =
	inc hl			;af3e
	ld c,(hl)			;af3f
	ex de,hl			;af40
	jp (hl)			;af41   ; a la suya

; ----------------------------------------------------------------------
; DATOS t_ruedan: Que rutina la frena: calle y rough, bunker o green
;   0xaf42..0xaf4a  (8 bytes)
DATA_t_ruedan:
	defb 05eh,0afh,05eh,0afh,071h,0afh,084h,0afh	; af42  ^.^.q...

; ----------------------------------------------------------------------
; DATOS t_roces: Lo que frena el suelo y con cuanta velocidad se da por
;   parada, segun el dia
;   0xaf4a..0xaf5e  (20 bytes)
DATA_t_roces:
	defb 004h,003h,004h,003h,004h,002h,005h,003h,004h,002h,005h,003h,008h,004h,00ah,006h	; af4a  ................
	defb 010h,008h,014h,00ch	; af5a

; ======================================================================
; CODIGO 0xaf5e..0xb058  (250 bytes)
; ======================================================================


rueda_en_la_hierba:		; Poco roce
	push bc			;af5e
	call frena		;af5f   ; le quita a cada velocidad una parte
	call tira_del_efecto		;af62   ; al rodar, el efecto hacia atras y el de lado empujan
	ld b,001h		;af65   ; un paso
	call gasta_el_efecto		;af67   ; b pasos menos de efecto hacia atras
	pop bc			;af6a
	call se_para		;af6b   ; si va mas despacio que C, se acabo
	jp donde_esta		;af6e   ; mira si se ha salido y que hay debajo
rueda_en_la_arena:		; Mas roce
	push bc			;af71
	call frena		;af72   ; le quita a cada velocidad una parte
	call tira_del_efecto		;af75   ; al rodar, el efecto hacia atras y el de lado empujan
	ld b,005h		;af78   ; cinco pasos
	call gasta_el_efecto		;af7a   ; b pasos menos de efecto hacia atras
	pop bc			;af7d
	call se_para		;af7e   ; si va mas despacio que C, se acabo
	jp donde_esta		;af81   ; mira si se ha salido y que hay debajo
rueda_en_el_agua:		; El que falta: se queda sin efecto
	push bc			;af84
	call frena		;af85   ; le quita a cada velocidad una parte
	xor a			;af88
	ld (0d656h),a		;af89   ; 0xD656 el efecto hacia atras
	pop bc			;af8c
	call se_para		;af8d   ; si va mas despacio que C, se acabo
	jp donde_esta		;af90   ; mira si se ha salido y que hay debajo
gasta_el_efecto:		; B pasos menos de efecto hacia atras
	ld a,(0d673h)		;af93   ; 0xD673 si es el putter
	and a			;af96   ; ¿no es el putter?
	ret nz			;af97
	ld hl,0d656h		;af98   ; 0xD656 el efecto hacia atras
gasta_el_efecto_AF9B:
	ld a,(hl)			;af9b
	and a			;af9c
	ret z			;af9d
	jp p,L_AFA3		;af9e
	inc (hl)			;afa1
	cp 035h		;afa2
	djnz gasta_el_efecto_AF9B		;afa4
	ret			;afa6
se_para:		; Si va mas despacio que C, se acabo
	ld a,(0d673h)		;afa7   ; 0xD673 si es el putter
	and a			;afaa   ; ¿no es el putter?
	jr nz,se_para_AFB2		;afab
	ld a,(0d656h)		;afad   ; 0xD656 el efecto hacia atras
	and a			;afb0
	ret nz			;afb1
se_para_AFB2:
	ld hl,(0d649h)		;afb2   ; 0xD649 velocidad a lo ancho
	bit 7,h		;afb5
	jr z,se_para_AFBF		;afb7
	ex de,hl			;afb9
	ld hl,00000h		;afba
	sbc hl,de		;afbd
se_para_AFBF:
	ld a,h			;afbf
	and a			;afc0
	ret nz			;afc1
	ld a,l			;afc2
	cp c			;afc3   ; mas deprisa que eso: sigue
	ret nc			;afc4
	ld hl,(0d64ch)		;afc5   ; 0xD64C velocidad a lo alto
	bit 7,h		;afc8
	jr z,se_para_AFD2		;afca
	ex de,hl			;afcc
	ld hl,00000h		;afcd
	sbc hl,de		;afd0
se_para_AFD2:
	ld a,h			;afd2
	and a			;afd3
	ret nz			;afd4
	ld a,l			;afd5
	cp c			;afd6   ; y a lo alto tambien
	ret nc			;afd7
	ld b,003h		;afd8   ; tres bytes
	ld hl,0d648h		;afda   ; 0xD648 velocidad a lo ancho
	ld de,0d64bh		;afdd   ; 0xD64B velocidad a lo alto
	xor a			;afe0
se_para_ya:		; Las dos velocidades a cero
	ld (hl),a			;afe1
	ld (de),a			;afe2
	inc hl			;afe3
	inc de			;afe4
	djnz se_para_ya		;afe5   ; las dos velocidades a cero
	ld a,002h		;afe7   ; parada
	ld (0d61fh),a		;afe9   ; 0xD61F la bola: 0 preparada, 1 en marcha, 2 parada
	ret			;afec
mira_el_agujero:		; A menos de tres puntos, puede entrar
	ld a,(0d67ch)		;afed   ; 0xD67C si ha dado en el borde del hoyo
	and a			;aff0
	ret nz			;aff1
	call distancia_en_el_green		;aff2   ; lo que falta hasta el agujero
	cp 003h		;aff5   ; a menos de tres puntos?
	jp nc,mira_el_agujero_cerca		;aff7   ; pasa rozando
	call velocidad_en_el_green		;affa   ; en puntos de la vista de cerca
	ld b,a			;affd
	ld a,(0c0dch)		;affe   ; segun el nivel, hasta cuanta velocidad entra
	res 0,a		;b001   ; el nivel
	ld hl,0b058h		;b003
	call lee_de_tabla		;b006   ; a =
	ld a,b			;b009
	cp (hl)			;b00a   ; despacio: entra
	jr c,$+83		;b00b   ; entra
	inc hl			;b00d
	cp (hl)			;b00e   ; demasiado deprisa: pasa por encima
	ret nc			;b00f
	ld b,a			;b010   ; da en el borde y sale torcida
	ld hl,0d67ch		;b011   ; 0xD67C si ha dado en el borde del hoyo
	ld a,(hl)			;b014
	and a			;b015
	ret nz			;b016
	inc (hl)			;b017
	ld h,b			;b018
	ld l,000h		;b019
	ld (0d652h),hl		;b01b   ; 0xD652 fuerza del golpe
	call sitio_en_el_green		;b01e   ; c y L
	ld e,l			;b021
	ld a,(0d685h)		;b022   ; 0xD685 el agujero en el green: X
	add a,002h		;b025   ; el centro del agujero
	sub c			;b027
	ld l,a			;b028
	ld a,(0d686h)		;b029   ; 0xD686 el agujero en el green: Y
	add a,002h		;b02c
	sub e			;b02e
	ld e,a			;b02f
	call rumbo		;b030   ; de L y E
	push af			;b033
	call rumbo_de_la_bola		;b034   ; el de sus dos velocidades
	ld b,a			;b037
	pop af			;b038
	cp b			;b039
	jr nc,mira_el_agujero_B03F		;b03a
	ld c,a			;b03c
	ld a,b			;b03d
	ld b,c			;b03e
mira_el_agujero_B03F:
	sub b			;b03f
	jp p,mira_el_agujero_B045		;b040
	neg		;b043   ; en positivo
mira_el_agujero_B045:
	srl a		;b045
	add a,b			;b047   ; sale por la mitad de los dos rumbos
	ld (0d654h),a		;b048   ; 0xD654 hacia donde
	call bola_reparte		;b04b   ; la fuerza de adelante, en X y en Y segun el rumbo
	ld a,(0d68dh)		;b04e   ; 0xD68D si el golpe es de prueba, sin pintarlo
	and a			;b051   ; ¿un golpe de verdad?
	ret nz			;b052
	ld a,015h		;b053   ; el ruido del borde
	jp suena		;b055   ; a

; ----------------------------------------------------------------------
; DATOS t_borde_agujero: Por nivel: con que velocidad entra y con cual da en
;   el borde. En EXPERT y PRO cuesta mas
;   0xb058..0xb05e  (6 bytes)
DATA_t_borde_agujero:
	defb 006h,00eh,005h,00ch,004h,00ah	; b058

; ======================================================================
; CODIGO 0xb05e..0xb72e  (1744 bytes)
; ======================================================================


bola_dentro:		; Ha entrado
	ld a,(0d68dh)		;b05e   ; 0xD68D si el golpe es de prueba, sin pintarlo
	and a			;b061   ; ¿un golpe de verdad?
	jr nz,bola_dentro_B069		;b062
	ld a,005h		;b064   ; pista 5
	call suena		;b066   ; el ruido de entrar
bola_dentro_B069:
	ld a,002h		;b069   ; parada
	ld (0d61fh),a		;b06b   ; 0xD61F la bola: 0 preparada, 1 en marcha, 2 parada
	ld a,(0d676h)		;b06e   ; 0xD676 lo que hay debajo de la bola
	ld (0d677h),a		;b071   ; 0xD677 lo que habia debajo
	ld a,008h		;b074   ; dentro
	ld (0d676h),a		;b076   ; 0xD676 lo que hay debajo de la bola
	ld hl,0d661h		;b079   ; 0xD661 si el 1 ha acabado el hoyo
	ld a,(0c0ddh)		;b07c   ; 0xC0DD a quien le toca: 0 o 1
	and a			;b07f   ; ¿juega el 1?
	jr z,bola_dentro_B083		;b080
	inc hl			;b082
bola_dentro_B083:
	ld (hl),001h		;b083   ; este ha acabado
	jp quita_bola		;b085   ; devuelve lo que habia debajo
mira_el_agujero_cerca:		; Pasa rozando: el uyyy
	cp 010h		;b088   ; a menos de 16 puntos?
	ret nc			;b08a
	ld b,a			;b08b
	ld a,(0d68dh)		;b08c   ; 0xD68D si el golpe es de prueba, sin pintarlo
	and a			;b08f   ; ¿un golpe de verdad?
	ret nz			;b090
	ld a,(0c0ddh)		;b091   ; 0xC0DD a quien le toca: 0 o 1
	ld hl,0d5f9h		;b094   ; 0xD5F9 donde esta la bola del 1
	and a			;b097   ; ¿juega el 1?
	jr z,mira_el_agujero_cerca_B09B		;b098   ; solo en el green
	inc hl			;b09a
mira_el_agujero_cerca_B09B:
	ld a,(hl)			;b09b
	cp 007h		;b09c   ; estaba en el green?
	ret z			;b09e
	ld hl,0d66bh		;b09f   ; 0xD66B lo mas cerca que ha pasado del hoyo
	ld a,(hl)			;b0a2
	cp 0ffh		;b0a3   ; ya ha sonado
	ret z			;b0a5
	cp b			;b0a6   ; se esta alejando?
	ld (hl),b			;b0a7
	ret nc			;b0a8
	ld (hl),0ffh		;b0a9
	ld a,015h		;b0ab   ; el del borde
	jp suena		;b0ad   ; a
velocidad_en_el_green:		; En puntos de la vista de cerca
	ld hl,(0d64ch)		;b0b0   ; 0xD64C velocidad a lo alto
	add hl,hl			;b0b3   ; x2
	add hl,hl			;b0b4   ; x4
	add hl,hl			;b0b5   ; x8
	add hl,hl			;b0b6   ; x16
	add hl,hl			;b0b7   ; x32
	add hl,hl			;b0b8
	ld e,h			;b0b9
	ld hl,(0d649h)		;b0ba   ; 0xD649 velocidad a lo ancho
	add hl,hl			;b0bd   ; x2
	add hl,hl			;b0be   ; x4
	add hl,hl			;b0bf   ; x8
	add hl,hl			;b0c0   ; x16
	add hl,hl			;b0c1   ; x32
	add hl,hl			;b0c2
	ld l,h			;b0c3
	jp distancia		;b0c4   ; la raiz de la suma de los cuadrados, hasta 127
distancia_en_el_green:		; Lo que falta hasta el agujero
	call sitio_en_el_green		;b0c7   ; c y L
	ld a,(0d685h)		;b0ca   ; 0xD685 el agujero en el green: X
	add a,002h		;b0cd
	sub c			;b0cf
	ld e,a			;b0d0
	ld a,(0d686h)		;b0d1   ; 0xD686 el agujero en el green: Y
	add a,002h		;b0d4
	sub l			;b0d6
	ld l,a			;b0d7
	ex de,hl			;b0d8
	call distancia		;b0d9   ; la raiz de la suma de los cuadrados, hasta 127
	bit 7,a		;b0dc   ; hasta 127
	ret z			;b0de
	neg		;b0df   ; en positivo
	ret			;b0e1
frena:		; Le quita a cada velocidad una parte
	ld hl,(0d649h)		;b0e2   ; 0xD649 velocidad a lo ancho
	ld de,(0d648h)		;b0e5   ; 0xD648 velocidad a lo ancho
	push af			;b0e9
	call parte_de		;b0ea   ; HL por A entre 65536, con signo
	ld (0d665h),a		;b0ed   ; 0xD665 cuenta de paso
	ld (0d666h),hl		;b0f0   ; 0xD666 cuenta de paso
	ld hl,0d665h		;b0f3   ; 0xD665 cuenta de paso
	ld de,0d648h		;b0f6   ; 0xD648 velocidad a lo ancho
	call resta_3		;b0f9
	pop af			;b0fc
	ld hl,(0d64ch)		;b0fd   ; 0xD64C velocidad a lo alto
	ld de,(0d64bh)		;b100   ; 0xD64B velocidad a lo alto
	call parte_de		;b104   ; HL por A entre 65536, con signo
	ld (0d665h),a		;b107   ; 0xD665 cuenta de paso
	ld (0d666h),hl		;b10a   ; 0xD666 cuenta de paso
	ld hl,0d665h		;b10d   ; 0xD665 cuenta de paso
	ld de,0d64bh		;b110   ; 0xD64B velocidad a lo alto
	jp resta_3		;b113
parte_de:		; HL por A entre 65536, con signo
	ld b,a			;b116
	xor h			;b117
	push af			;b118
	bit 7,h		;b119
	call nz,cambia_el_signo		;b11b   ; de tres bytes
	ld a,b			;b11e
	call por_16_y_8		;b11f   ; 16 bits por 8
	ld e,a			;b122
	pop af			;b123
	ld a,e			;b124
	ret p			;b125
	call cambia_el_signo		;b126   ; de tres bytes
	ld a,e			;b129
	ret			;b12a
cambia_el_signo:		; De tres bytes
	ld a,e			;b12b
	cpl			;b12c
	ex de,hl			;b12d
	ld hl,0ffffh		;b12e
	and a			;b131
	sbc hl,de		;b132
	add a,001h		;b134
	ld e,a			;b136
	ret nc			;b137
	inc hl			;b138
	ret			;b139
por_16_y_8:		; 16 bits por 8
	ld ix,00000h		;b13a
	ld iy,00000h		;b13e
	ld d,008h		;b142   ; ocho bits
por_16_y_8_B144:
	add iy,iy		;b144
	add ix,ix		;b146
	jr nc,por_16_y_8_B14C		;b148
	inc iy		;b14a
por_16_y_8_B14C:
	add a,a			;b14c   ; x2
	jr nc,por_16_y_8_B15C		;b14d
	ld b,l			;b14f
	ld c,e			;b150
	add ix,bc		;b151
	jr nc,por_16_y_8_B157		;b153
	inc iy		;b155
por_16_y_8_B157:
	ld b,000h		;b157
	ld c,h			;b159
	add iy,bc		;b15a
por_16_y_8_B15C:
	dec d			;b15c
	jr nz,por_16_y_8_B144		;b15d
	push iy		;b15f
	pop hl			;b161
	push ix		;b162
	pop de			;b164
	ld a,d			;b165
	ret			;b166
sin_uso_por:		; No la llama nadie
	push de			;b167
	push af			;b168
	call por		;b169   ; HL = A x E
	ld l,h			;b16c
	ld h,000h		;b16d
	pop af			;b16f
	pop de			;b170
	push hl			;b171
	ld e,d			;b172
	call por		;b173   ; HL = A x E
	pop de			;b176
	xor a			;b177
	add hl,de			;b178
	ld (0d665h),hl		;b179   ; 0xD665 cuenta de paso
	rla			;b17c
	ld (0d667h),a		;b17d   ; 0xD667 cuenta de paso
	ld hl,0d665h		;b180   ; 0xD665 cuenta de paso
	ret			;b183
tira_del_efecto:		; Al rodar, el efecto hacia atras y el de lado empujan
	ld a,(0d673h)		;b184   ; 0xD673 si es el putter
	and a			;b187   ; ¿no es el putter?
	ret nz			;b188
	ld a,(0d655h)		;b189   ; 0xD655 el efecto a los lados
	call coseno		;b18c   ; el seno, un cuarto de vuelta antes
	ld a,(0d656h)		;b18f   ; 0xD656 el efecto hacia atras
	add a,a			;b192   ; x2
	add a,a			;b193   ; x4
	push af			;b194
	call por_el_seno		;b195   ; a por lo que haya salido de la tabla del seno
	ld hl,00000h		;b198
	and a			;b19b
	jp p,tira_del_efecto_B1A0		;b19c
	dec hl			;b19f
tira_del_efecto_B1A0:
	ld (0d665h),a		;b1a0   ; 0xD665 cuenta de paso
	ld (0d666h),hl		;b1a3   ; 0xD666 cuenta de paso
	ld hl,0d665h		;b1a6   ; 0xD665 cuenta de paso
	ld de,0d64bh		;b1a9   ; 0xD64B velocidad a lo alto
	call suma_3		;b1ac
	ld a,(0d655h)		;b1af   ; 0xD655 el efecto a los lados
	call seno		;b1b2   ; DE, con signo
	pop af			;b1b5
	call por_el_seno		;b1b6   ; a por lo que haya salido de la tabla del seno
	ld hl,00000h		;b1b9
	and a			;b1bc
	jp p,tira_del_efecto_B1C1		;b1bd
	dec hl			;b1c0
tira_del_efecto_B1C1:
	ld (0d665h),a		;b1c1   ; 0xD665 cuenta de paso
	ld (0d666h),hl		;b1c4   ; 0xD666 cuenta de paso
	ld hl,0d665h		;b1c7   ; 0xD665 cuenta de paso
	ld de,0d648h		;b1ca   ; 0xD648 velocidad a lo ancho
	jp suma_3		;b1cd
vuela:		; En el aire: se frena, la lleva el viento y la curva el efecto
	xor a			;b1d0
	ld hl,(0d649h)		;b1d1   ; 0xD649 velocidad a lo ancho
	bit 7,h		;b1d4
	jr z,vuela_B1D9		;b1d6
	dec a			;b1d8
vuela_B1D9:
	ld (0d665h),hl		;b1d9   ; 0xD665 cuenta de paso
	ld (0d667h),a		;b1dc   ; 0xD667 cuenta de paso
	ld hl,0d665h		;b1df   ; 0xD665 cuenta de paso
	ld de,0d648h		;b1e2   ; 0xD648 velocidad a lo ancho
	call resta_3		;b1e5
	xor a			;b1e8
	ld hl,(0d64ch)		;b1e9   ; 0xD64C velocidad a lo alto
	bit 7,h		;b1ec
	jr z,vuela_B1F1		;b1ee
	dec a			;b1f0
vuela_B1F1:
	ld (0d665h),hl		;b1f1   ; 0xD665 cuenta de paso
	ld (0d667h),a		;b1f4   ; 0xD667 cuenta de paso
	ld hl,0d665h		;b1f7   ; 0xD665 cuenta de paso
	ld de,0d64bh		;b1fa   ; 0xD64B velocidad a lo alto
	call resta_3		;b1fd
	ld a,(0d629h)		;b200   ; 0xD629 la bola: altura, en puntos
	sra a		;b203
	cp 011h		;b205   ; a 17 puntos de alto, como mucho
	ld e,a			;b207
	jr c,vuela_B20C		;b208   ; el viento empuja mas cuanto mas alta va
	ld e,011h		;b20a
vuela_B20C:
	ld a,(0d3b1h)		;b20c   ; 0xD3B1 el viento: rumbo y fuerza
	push af			;b20f
	and 00fh		;b210   ; la fuerza del viento
	call por		;b212   ; HL = A x E
	ld b,l			;b215
	pop af			;b216
	and 0f0h		;b217   ; y hacia donde sopla
	push af			;b219
	call seno		;b21a   ; DE, con signo
	ld a,b			;b21d
	push bc			;b21e
	call por_el_seno		;b21f   ; a por lo que haya salido de la tabla del seno
	ld hl,00000h		;b222
	bit 7,a		;b225
	jr z,vuela_B22A		;b227
	dec hl			;b229
vuela_B22A:
	call entre_2_y_a_0		;b22a   ; hasta quedarse en nada
	ld (0d665h),a		;b22d   ; 0xD665 cuenta de paso
	ld (0d666h),hl		;b230   ; 0xD666 cuenta de paso
	ld hl,0d665h		;b233   ; 0xD665 cuenta de paso
	ld de,0d648h		;b236   ; 0xD648 velocidad a lo ancho
	call suma_3		;b239
	pop bc			;b23c
	pop af			;b23d
	call coseno		;b23e   ; el seno, un cuarto de vuelta antes
	ld a,b			;b241
	call por_el_seno		;b242   ; a por lo que haya salido de la tabla del seno
	ld hl,00000h		;b245
	bit 7,a		;b248
	jr z,vuela_B24D		;b24a
	dec hl			;b24c
vuela_B24D:
	call entre_2_y_a_0		;b24d   ; hasta quedarse en nada
	ld (0d665h),a		;b250   ; 0xD665 cuenta de paso
	ld (0d666h),hl		;b253   ; 0xD666 cuenta de paso
	ld hl,0d665h		;b256   ; 0xD665 cuenta de paso
	ld de,0d64bh		;b259   ; 0xD64B velocidad a lo alto
	call suma_3		;b25c
vuela_efecto:		; El efecto hacia atras la sostiene
	call velocidad		;b25f   ; la raiz de la suma de los cuadrados
	ld e,a			;b262
	ld a,(0d656h)		;b263   ; 0xD656 el efecto hacia atras
	call por_signo		;b266   ; lo mismo, con signo
	ld bc,00000h		;b269
	and a			;b26c
	jp p,vuela_efecto_B271		;b26d
	dec bc			;b270
vuela_efecto_B271:
	sra h		;b271   ; entre 2, con signo
	rr l		;b273
	sra h		;b275   ; entre 2, con signo
	rr l		;b277
	ld (0d665h),hl		;b279   ; 0xD665 cuenta de paso
	ld (0d667h),bc		;b27c   ; 0xD667 cuenta de paso
	ld hl,0d665h		;b280   ; 0xD665 cuenta de paso
	ld de,0d64eh		;b283   ; 0xD64E velocidad hacia arriba
	call suma_4		;b286   ; lo mismo, cuatro
	ld a,(0d651h)		;b289   ; 0xD651 velocidad hacia arriba, el signo
	and a			;b28c
	jp p,donde_esta		;b28d   ; mira si se ha salido y que hay debajo
	ld a,(0d655h)		;b290   ; 0xD655 el efecto a los lados
	ld d,000h		;b293
	bit 7,a		;b295
	jr z,vuela_efecto_B29C		;b297
	neg		;b299   ; en positivo
	dec d			;b29b
vuela_efecto_B29C:
	ld e,a			;b29c
	push de			;b29d
	ld hl,(0d64ch)		;b29e   ; 0xD64C velocidad a lo alto
	bit 7,h		;b2a1
	push af			;b2a3
	jr z,vuela_efecto_B2AF		;b2a4
	push de			;b2a6
	ex de,hl			;b2a7
	ld hl,00000h		;b2a8
	and a			;b2ab
	sbc hl,de		;b2ac
	pop de			;b2ae
vuela_efecto_B2AF:
	call por_con_signo		;b2af   ; 16 bits por 8, con signo
	call entre_2_y_a_0		;b2b2   ; hasta quedarse en nada
	call entre_2_y_a_0		;b2b5   ; hasta quedarse en nada
	ld b,a			;b2b8
	pop af			;b2b9
	ld a,b			;b2ba
	jr z,vuela_efecto_B2C7		;b2bb
	ld b,a			;b2bd
	ld a,000h		;b2be
	sub b			;b2c0
	ex de,hl			;b2c1
	ld hl,00000h		;b2c2
	sbc hl,de		;b2c5
vuela_efecto_B2C7:
	ld (0d665h),a		;b2c7   ; 0xD665 cuenta de paso
	ld (0d666h),hl		;b2ca   ; 0xD666 cuenta de paso
	ld hl,0d665h		;b2cd   ; 0xD665 cuenta de paso
	ld de,0d648h		;b2d0   ; 0xD648 velocidad a lo ancho
	call resta_3		;b2d3
	pop de			;b2d6
	ld hl,(0d649h)		;b2d7   ; 0xD649 velocidad a lo ancho
	bit 7,h		;b2da
	push af			;b2dc
	jr z,vuela_efecto_B2E8		;b2dd
	push de			;b2df
	ex de,hl			;b2e0
	ld hl,00000h		;b2e1
	and a			;b2e4
	sbc hl,de		;b2e5
	pop de			;b2e7
vuela_efecto_B2E8:
	call por_con_signo		;b2e8   ; 16 bits por 8, con signo
	call entre_2_y_a_0		;b2eb   ; hasta quedarse en nada
	call entre_2_y_a_0		;b2ee   ; hasta quedarse en nada
	ld b,a			;b2f1
	pop af			;b2f2
	ld a,b			;b2f3
	jr z,vuela_efecto_B300		;b2f4
	ld b,a			;b2f6
	ld a,000h		;b2f7
	sub b			;b2f9
	ex de,hl			;b2fa
	ld hl,00000h		;b2fb
	sbc hl,de		;b2fe
vuela_efecto_B300:
	ld (0d665h),a		;b300   ; 0xD665 cuenta de paso
	ld (0d666h),hl		;b303   ; 0xD666 cuenta de paso
	ld hl,0d665h		;b306   ; 0xD665 cuenta de paso
	ld de,0d64bh		;b309   ; 0xD64B velocidad a lo alto
	call suma_3		;b30c
donde_esta:		; Mira si se ha salido y que hay debajo
	ld a,(0d622h)		;b30f   ; 0xD622 la bola: X, en puntos
	cp 0a8h		;b312   ; el ancho del campo
	jr nc,se_ha_ido		;b314   ; por la derecha
	ld de,(0d663h)		;b316   ; 0xD663 hasta que Y llega el campo
	ld hl,(0d625h)		;b31a   ; 0xD625 la bola: Y, en puntos
	bit 7,h		;b31d
	jr nz,se_ha_ido		;b31f   ; fuera
	and a			;b321
	sbc hl,de		;b322   ; se ha pasado por abajo?
	jr c,mira_el_suelo		;b324   ; un arbol, el agua, la arena o el green
se_ha_ido:		; Fuera
	xor a			;b326   ; en el suelo
	ld (0d679h),a		;b327   ; 0xD679 si esta en el aire
	ld a,005h		;b32a   ; fuera de limites
	ld (0d676h),a		;b32c   ; 0xD676 lo que hay debajo de la bola
	jp y_se_para		;b32f   ; se acabo el golpe
mira_el_suelo:		; Un arbol, el agua, la arena o el green
	call que_hay_debajo		;b332   ; y guarda lo de antes
	ld a,(0d676h)		;b335   ; 0xD676 lo que hay debajo de la bola
	cp 005h		;b338   ; ¿fuera de limites?
	jp z,y_se_para		;b33a   ; se acabo el golpe
	cp 004h		;b33d   ; ¿agua?
	jp z,al_agua		;b33f   ; y se queda
	call guarda_sitio_bueno		;b342   ; por si cae al agua
	ld a,(0d676h)		;b345   ; 0xD676 lo que hay debajo de la bola
	ld b,006h		;b348   ; un arbol
	cp b			;b34a   ; un arbol
	jr nz,mira_el_agua_y_la_arena		;b34b   ; lo que habia y lo que hay
	ld a,(0d677h)		;b34d   ; 0xD677 lo que habia debajo
	cp b			;b350
	jr z,mira_el_agua_y_la_arena		;b351   ; lo que habia y lo que hay
	ld hl,0db9bh		;b353   ; 0xDB9B que habia donde ha caido
	set 7,(hl)		;b356   ; lo apunta para el ordenador
	xor a			;b358
	ld (0d655h),a		;b359   ; 0xD655 el efecto a los lados
	ld (0d656h),a		;b35c   ; 0xD656 el efecto hacia atras
	ld (0d68ch),a		;b35f   ; rebota hacia un lado cualquiera, menos recto o al reves
	call velocidad		;b362   ; la raiz de la suma de los cuadrados
	ld h,a			;b365
	ld l,000h		;b366
	ld (0d652h),hl		;b368   ; 0xD652 fuerza del golpe
mira_el_suelo_B36B:
	call azar		;b36b   ; once vueltas
	cp 030h		;b36e   ; hasta 0x30, vale
	jr c,rebota_ya		;b370   ; en esa direccion
	cp 050h		;b372   ; de 0x30 a 0x4F, otra vez
	jr c,mira_el_suelo_B36B		;b374
	cp 0d0h		;b376
	jr nc,rebota_ya		;b378   ; en esa direccion
	cp 0b0h		;b37a
	jr nc,mira_el_suelo_B36B		;b37c
rebota_ya:		; En esa direccion
	ld (0d654h),a		;b37e   ; 0xD654 hacia donde
	call bola_reparte		;b381   ; la fuerza de adelante, en X y en Y segun el rumbo
	ld a,(0d68dh)		;b384   ; 0xD68D si el golpe es de prueba, sin pintarlo
	and a			;b387   ; el golpe en las ramas
	ret nz			;b388
	ld a,009h		;b389   ; el ruido de las hojas
	jp suena		;b38b   ; a
mira_el_agua_y_la_arena:		; Lo que habia y lo que hay
	ld a,(0d676h)		;b38e   ; 0xD676 lo que hay debajo de la bola
	ld hl,0d677h		;b391   ; 0xD677 lo que habia debajo
	cp 003h		;b394   ; en la arena se queda clavada
	jr nz,sale_de_la_arena		;b396   ; venia de la arena
	cp (hl)			;b398
	ret z			;b399
	ld a,(0d679h)		;b39a   ; 0xD679 si esta en el aire
	and a			;b39d   ; ¿en el suelo?
	ret nz			;b39e
	call quieta		;b39f   ; las tres velocidades a cero
	ld a,(0d68dh)		;b3a2   ; 0xD68D si el golpe es de prueba, sin pintarlo
	and a			;b3a5   ; ¿un golpe de verdad?
	ret nz			;b3a6
	ld a,006h		;b3a7   ; el de la arena
	jp suena		;b3a9   ; a
quieta:		; Las tres velocidades a cero
	ld b,00ah		;b3ac   ; diez bytes: las tres
	ld hl,0d648h		;b3ae   ; 0xD648 velocidad a lo ancho
quieta_B3B1:
	ld (hl),000h		;b3b1
	inc hl			;b3b3
	djnz quieta_B3B1		;b3b4
	ret			;b3b6
sale_de_la_arena:		; Venia de la arena
	ld a,(hl)			;b3b7
	cp 003h		;b3b8   ; venia de la arena?
	jr nz,mira_el_green		;b3ba   ; al entrar o salir, cambia de vista
	ld a,(0d629h)		;b3bc   ; 0xD629 la bola: altura, en puntos
	cp 004h		;b3bf   ; a menos de 4 de altura?
	jr nc,mira_el_green		;b3c1   ; al entrar o salir, cambia de vista
	ld a,(0d673h)		;b3c3   ; 0xD673 si es el putter
	and a			;b3c6   ; ¿no es el putter?
	jr nz,no_sale_de_la_arena		;b3c7   ; rueda hacia abajo
	ld a,(0c0e0h)		;b3c9   ; con un wedge y poca fuerza no sale
	sub 00dh		;b3cc   ; del 8I en adelante
	jr c,no_sale_de_la_arena		;b3ce   ; rueda hacia abajo
	ld hl,0b732h		;b3d0
	call lee_de_tabla		;b3d3   ; a =
	ld a,(0c0e1h)		;b3d6   ; 0xC0E1 la potencia, de 0 a 47
	cp (hl)			;b3d9   ; con bastante fuerza?
	jr nc,mira_el_green		;b3da   ; al entrar o salir, cambia de vista
no_sale_de_la_arena:		; Rueda hacia abajo
	xor a			;b3dc   ; callada
	ld (0d68ch),a		;b3dd   ; 0xD68C si la bola suena al volar
	ld h,a			;b3e0
	ld l,a			;b3e1
	ld (0d627h),hl		;b3e2   ; 0xD627 la bola: altura, cuatro bytes
	ld (0d629h),hl		;b3e5   ; 0xD629 la bola: altura, en puntos
	ld (0d64eh),hl		;b3e8   ; 0xD64E velocidad hacia arriba
	ld (0d650h),hl		;b3eb   ; 0xD650 velocidad hacia arriba
	call rumbo_de_la_bola		;b3ee   ; el de sus dos velocidades
	add a,080h		;b3f1   ; cuesta abajo, hacia donde venia
	ld (0d654h),a		;b3f3   ; 0xD654 hacia donde
	call velocidad		;b3f6   ; la raiz de la suma de los cuadrados
	ld h,a			;b3f9
	ld l,000h		;b3fa
	ld (0d652h),hl		;b3fc   ; 0xD652 fuerza del golpe
	call bola_reparte		;b3ff   ; la fuerza de adelante, en X y en Y segun el rumbo
	ld hl,0db9bh		;b402   ; 0xDB9B que habia donde ha caido
	set 6,(hl)		;b405   ; lo apunta para el ordenador
	ret			;b407
mira_el_green:		; Al entrar o salir, cambia de vista
	ld a,(0d679h)		;b408   ; 0xD679 si esta en el aire
	and a			;b40b   ; ¿en el suelo?
	ret nz			;b40c
	ld a,(0d68dh)		;b40d   ; 0xD68D si el golpe es de prueba, sin pintarlo
	and a			;b410   ; ¿un golpe de verdad?
	ret nz			;b411
	ld a,(0d676h)		;b412   ; 0xD676 lo que hay debajo de la bola
	cp 007h		;b415   ; ¿el green?
	jr nz,mira_el_green_B421		;b417
	ld a,(0c0e4h)		;b419   ; 0xC0E4 si se ve el green de cerca
	and a			;b41c   ; ¿se ve el hoyo entero?
	jp z,acerca_el_green		;b41d   ; cambia a la vista de cerca
	ret			;b420
mira_el_green_B421:
	cp 002h		;b421   ; ha salido al rough?
	ret nz			;b423
	ld a,(0c0e4h)		;b424   ; 0xC0E4 si se ve el green de cerca
	and a			;b427   ; ¿se ve el hoyo entero?
	jp nz,aleja_el_green		;b428   ; vuelve a la vista del hoyo entero
	ret			;b42b
al_agua:		; Y se queda
	ld b,a			;b42c
	ld a,(0d679h)		;b42d   ; 0xD679 si esta en el aire
	and a			;b430   ; ¿en el suelo?
	ret nz			;b431
	ld a,(0d677h)		;b432   ; 0xD677 lo que habia debajo
	cp b			;b435   ; ya estaba en el agua
	jr z,y_se_para		;b436   ; se acabo el golpe
	ld a,(0d68dh)		;b438   ; 0xD68D si el golpe es de prueba, sin pintarlo
	and a			;b43b   ; ¿un golpe de verdad?
	ld a,00ah		;b43c   ; pista 10
	call z,suena		;b43e   ; el chapuzon
y_se_para:		; Se acabo el golpe
	ld a,(0d679h)		;b441   ; 0xD679 si esta en el aire
	and a			;b444   ; ¿en el suelo?
	ret nz			;b445
	ld a,002h		;b446   ; parada
	ld (0d61fh),a		;b448   ; 0xD61F la bola: 0 preparada, 1 en marcha, 2 parada
	xor a			;b44b   ; callada
	ld (0d68ch),a		;b44c   ; 0xD68C si la bola suena al volar
	ret			;b44f
sin_uso_suma_4:		; No la llama nadie: mira si la altura es 0
	ld hl,0d627h		;b450   ; 0xD627 la bola: altura, cuatro bytes
	xor a			;b453
	ld b,004h		;b454
sin_uso_suma_4_B456:
	or (hl)			;b456
	inc hl			;b457
	djnz sin_uso_suma_4_B456		;b458
	ret			;b45a
entre_2_y_a_0:		; Hasta quedarse en nada
	sra h		;b45b   ; entre 2, con signo
	rr l		;b45d
	rr a		;b45f
	cp 0ffh		;b461
	jr nz,entre_2_y_a_0_B46E		;b463
	cp h			;b465
	jr nz,entre_2_y_a_0_B46E		;b466
	cp l			;b468
	jr nz,entre_2_y_a_0_B46E		;b469
	inc a			;b46b
	inc hl			;b46c
	ret			;b46d
entre_2_y_a_0_B46E:
	sra h		;b46e   ; entre 2, con signo
	rr l		;b470
	rr a		;b472
	ret			;b474
guarda_sitio_del_golpe:		; Por si se va fuera
	ld hl,0d620h		;b475   ; 0xD620 la bola: X, tres bytes
	ld de,0d641h		;b478   ; 0xD641 donde estaba antes del golpe
	ld bc,00007h		;b47b   ; siete bytes
	ldir		;b47e   ; copiado
	ret			;b480
guarda_sitio_bueno:		; Por si cae al agua
	ld hl,0d620h		;b481   ; 0xD620 la bola: X, tres bytes
	ld de,0d657h		;b484   ; 0xD657 el ultimo sitio bueno
	ld bc,00006h		;b487
	ldir		;b48a   ; copiado
	ld a,(0d626h)		;b48c   ; 0xD626 la bola: Y, el byte alto
	ld (0d674h),a		;b48f   ; 0xD674 el ultimo sitio bueno: Y, el byte alto
	ret			;b492
vuelve_al_sitio_bueno:		; El ultimo en seco
	ld hl,0d657h		;b493   ; 0xD657 el ultimo sitio bueno
	ld de,0d620h		;b496   ; 0xD620 la bola: X, tres bytes
	ld bc,00006h		;b499
	ldir		;b49c   ; copiado
	ld a,(0d674h)		;b49e   ; 0xD674 el ultimo sitio bueno: Y, el byte alto
	ld (0d626h),a		;b4a1   ; 0xD626 la bola: Y, el byte alto
	jr vuelve_en_el_suelo		;b4a4   ; sin altura
vuelve_al_sitio_del_golpe:		; Desde donde se golpeo
	ld hl,0d641h		;b4a6   ; 0xD641 donde estaba antes del golpe
	ld de,0d620h		;b4a9   ; 0xD620 la bola: X, tres bytes
	ld bc,00007h		;b4ac
	ldir		;b4af   ; copiado
vuelve_en_el_suelo:		; Sin altura
	ld hl,00000h		;b4b1
	ld (0d627h),hl		;b4b4   ; 0xD627 la bola: altura, cuatro bytes
	ld (0d629h),hl		;b4b7   ; 0xD629 la bola: altura, en puntos
	ld a,(0c0ddh)		;b4ba   ; 0xC0DD a quien le toca: 0 o 1
	and a			;b4bd   ; ¿juega el 1?
	jp nz,guarda_la_bola_del_2		;b4be   ; once bytes
	jp guarda_la_bola_del_1		;b4c1   ; once bytes
pinta_la_bola:		; Donde toque, mas grande cuanto mas alta
	ld a,(0d675h)		;b4c4   ; 0xD675 si le ha dado a un arbol
	and a			;b4c7   ; ¿sin arboles?
	jp nz,espera_cuadro		;b4c8   ; hasta la siguiente interrupcion
	ld hl,0d661h		;b4cb   ; 0xD661 si el 1 ha acabado el hoyo
	ld a,(0c0ddh)		;b4ce   ; 0xC0DD a quien le toca: 0 o 1
	and a			;b4d1   ; ¿juega el 1?
	jr nz,pinta_la_bola_B4DC		;b4d2
	ld a,(hl)			;b4d4
	and a			;b4d5
	ret nz			;b4d6
	call trae_la_bola_del_1		;b4d7   ; once bytes
	jr pinta_la_bola_B4E3		;b4da
pinta_la_bola_B4DC:
	inc hl			;b4dc
	ld a,(hl)			;b4dd
	and a			;b4de
	ret nz			;b4df
	call trae_la_bola_del_2		;b4e0   ; once bytes
pinta_la_bola_B4E3:
	ld a,(0c0e4h)		;b4e3   ; 0xC0E4 si se ve el green de cerca
	and a			;b4e6   ; ¿se ve el hoyo entero?
	jr z,pinta_la_bola_B4F6		;b4e7
	call sitio_en_el_green		;b4e9   ; c y L
	ld a,050h		;b4ec   ; el campo empieza en la columna 80
	add a,c			;b4ee
	ld h,l			;b4ef
	ld l,a			;b4f0
	dec l			;b4f1
	push hl			;b4f2
	pop de			;b4f3
	jr pinta_la_bola_B52D		;b4f4
pinta_la_bola_B4F6:
	ld hl,(0d625h)		;b4f6   ; 0xD625 la bola: Y, en puntos
	ld bc,(0d622h)		;b4f9   ; 0xD622 la bola: X, en puntos
	ld de,(0d66ch)		;b4fd   ; 0xD66C lo que ha corrido el campo hacia abajo
	xor a			;b501
	ld d,a			;b502
	sbc hl,de		;b503   ; menos lo que ha corrido
	ld d,l			;b505
	ld a,c			;b506
	add a,050h		;b507
	ld e,a			;b509
	ld bc,(0d629h)		;b50a   ; 0xD629 la bola: altura, en puntos
	sra b		;b50e
	rr c		;b510
	and a			;b512
	sbc hl,bc		;b513   ; y menos la altura
	ld h,l			;b515
	ld l,a			;b516
	dec h			;b517
	dec h			;b518
	dec d			;b519
	dec d			;b51a
	ld a,c			;b51b
	ld b,000h		;b51c
	cp 00ah		;b51e   ; diez puntos de altura
	jr c,pinta_la_bola_B52D		;b520
	inc b			;b522
	cp 014h		;b523   ; veinte
	jr c,pinta_la_bola_B52D		;b525
	inc b			;b527
	cp 01eh		;b528
	jr c,pinta_la_bola_B52D		;b52a   ; y treinta
	inc b			;b52c
pinta_la_bola_B52D:
	push hl			;b52d
	ld hl,(0d65fh)		;b52e   ; 0xD65F sitio en el que se vio el 2
	ld (0d65fh),de		;b531   ; 0xD65F sitio en el que se vio el 2
	and a			;b535
	sbc hl,de		;b536
	pop hl			;b538
	jr nz,pinta_la_bola_B54C		;b539
	ex de,hl			;b53b
	push hl			;b53c
	ld hl,(0d65dh)		;b53d   ; 0xD65D sitio en el que se vio
	ld (0d65dh),de		;b540   ; 0xD65D sitio en el que se vio
	and a			;b544
	sbc hl,de		;b545
	pop hl			;b547
	ex de,hl			;b548
	jp z,espera_cuadro		;b549   ; hasta la siguiente interrupcion
pinta_la_bola_B54C:
	ld a,b			;b54c
	jp pon_bola		;b54d   ; en L y H. A
velocidad:		; La raiz de la suma de los cuadrados
	ld hl,(0d64ch)		;b550   ; 0xD64C velocidad a lo alto
	add hl,hl			;b553   ; x2
	add hl,hl			;b554   ; x4
	add hl,hl			;b555   ; x8
	add hl,hl			;b556   ; x16
	add hl,hl			;b557   ; x32
	ld e,h			;b558
	ld hl,(0d649h)		;b559   ; 0xD649 velocidad a lo ancho
	add hl,hl			;b55c   ; x2
	add hl,hl			;b55d   ; x4
	add hl,hl			;b55e   ; x8
	add hl,hl			;b55f   ; x16
	add hl,hl			;b560   ; x32
	ld l,h			;b561
	jp distancia		;b562   ; la raiz de la suma de los cuadrados, hasta 127
rumbo_de_la_bola:		; El de sus dos velocidades
	ld a,(0d64bh)		;b565   ; 0xD64B velocidad a lo alto
	ld hl,(0d64ch)		;b568   ; 0xD64C velocidad a lo alto
	call cuantos_ceros_delante		;b56b   ; cuanto se puede subir sin perder nada
	push bc			;b56e
	ld a,(0d648h)		;b56f   ; 0xD648 velocidad a lo ancho
	ld hl,(0d649h)		;b572   ; 0xD649 velocidad a lo ancho
	call cuantos_ceros_delante		;b575   ; cuanto se puede subir sin perder nada
	ld a,c			;b578
	pop bc			;b579
	cp c			;b57a
	jr c,rumbo_de_la_bola_B57E		;b57b
	ld a,c			;b57d
rumbo_de_la_bola_B57E:
	ld b,a			;b57e
	push bc			;b57f
	ld a,(0d64bh)		;b580   ; 0xD64B velocidad a lo alto
	ld hl,(0d64ch)		;b583   ; 0xD64C velocidad a lo alto
	call b_veces_x2		;b586   ; a y HL, B veces por 2
	ld e,h			;b589
	pop bc			;b58a
	ld a,(0d648h)		;b58b   ; 0xD648 velocidad a lo ancho
	ld hl,(0d649h)		;b58e   ; 0xD649 velocidad a lo ancho
	call b_veces_x2		;b591   ; a y HL, B veces por 2
	ld l,h			;b594
	jp rumbo		;b595   ; de L y E
b_veces_x2:		; A y HL, B veces por 2
	inc b			;b598
b_veces_x2_B599:
	dec b			;b599
	ret z			;b59a
	add a,a			;b59b   ; x2
	adc hl,hl		;b59c
	jr b_veces_x2_B599		;b59e
cuantos_ceros_delante:		; Cuanto se puede subir sin perder nada
	ld c,000h		;b5a0
	ld b,018h		;b5a2   ; 24 bits
	bit 7,h		;b5a4
	jr z,cuantos_ceros_delante_B5B0		;b5a6
cuantos_ceros_delante_B5A8:
	add a,a			;b5a8   ; x2
	adc hl,hl		;b5a9
	ret p			;b5ab
	inc c			;b5ac
	djnz cuantos_ceros_delante_B5A8		;b5ad
	ret			;b5af
cuantos_ceros_delante_B5B0:
	add a,a			;b5b0   ; x2
	adc hl,hl		;b5b1
	ret m			;b5b3
	inc c			;b5b4
	djnz cuantos_ceros_delante_B5B0		;b5b5
	ret			;b5b7
sitio_en_el_green:		; C y L: la bola en la vista de cerca, que es ocho veces mas grande
	ld hl,(0d621h)		;b5b8   ; 0xD621 la bola: X
	ld de,(0d686h)		;b5bb   ; 0xD686 el agujero en el green: Y
	xor a			;b5bf
	ld e,a			;b5c0
	sbc hl,de		;b5c1
	add hl,hl			;b5c3   ; x2
	add hl,hl			;b5c4   ; x4
	add hl,hl			;b5c5   ; x8
	ld c,h			;b5c6
	ld hl,(0d624h)		;b5c7   ; 0xD624 la bola: Y
	ld de,(0d687h)		;b5ca   ; 0xD687 el green en el hoyo: X
	ld e,a			;b5ce
	and a			;b5cf
	sbc hl,de		;b5d0
	add hl,hl			;b5d2   ; x2
	add hl,hl			;b5d3   ; x4
	add hl,hl			;b5d4   ; x8
	ld l,h			;b5d5
	ld h,a			;b5d6
	ret			;b5d7
guarda_la_bola_del_1:		; Once bytes
	ld de,0d62bh		;b5d8   ; 0xD62B la bola del 1, guardada
	jr guarda_la_bola_del_2_B5E0		;b5db
guarda_la_bola_del_2:		; Once bytes
	ld de,0d636h		;b5dd   ; 0xD636 la bola del 2, guardada
guarda_la_bola_del_2_B5E0:
	ld hl,0d620h		;b5e0   ; 0xD620 la bola: X, tres bytes
	ld bc,0000bh		;b5e3   ; once bytes
	ldir		;b5e6   ; copiado
	ret			;b5e8
trae_la_bola_del_1:		; Once bytes
	ld hl,0d62bh		;b5e9   ; 0xD62B la bola del 1, guardada
	jr trae_la_bola_del_2_B5F1		;b5ec
trae_la_bola_del_2:		; Once bytes
	ld hl,0d636h		;b5ee   ; 0xD636 la bola del 2, guardada
trae_la_bola_del_2_B5F1:
	ld de,0d620h		;b5f1   ; 0xD620 la bola: X, tres bytes
	ld bc,0000bh		;b5f4   ; once bytes
	ldir		;b5f7   ; copiado
	ret			;b5f9
lee_de_tabla:		; A = (HL + A)
	push bc			;b5fa
	ld c,a			;b5fb
	ld b,000h		;b5fc
	add hl,bc			;b5fe
	ld a,(hl)			;b5ff
	pop bc			;b600
	ret			;b601
que_hay_debajo:		; Y guarda lo de antes
	ld hl,0d661h		;b602   ; 0xD661 si el 1 ha acabado el hoyo
	ld a,(0c0ddh)		;b605   ; 0xC0DD a quien le toca: 0 o 1
	and a			;b608   ; ¿juega el 1?
	jr z,que_hay_debajo_B60C		;b609
	inc hl			;b60b
que_hay_debajo_B60C:
	ld a,(hl)			;b60c
	and a			;b60d
	ld a,008h		;b60e   ; dentro
	ret nz			;b610
	ld a,(0d676h)		;b611   ; 0xD676 lo que hay debajo de la bola
	ld (0d677h),a		;b614   ; 0xD677 lo que habia debajo
	call terreno		;b617   ; pregunta al banco 7
	ld (0d676h),a		;b61a   ; 0xD676 lo que hay debajo de la bola
	ret			;b61d
terreno:		; Pregunta al banco 7
	ld a,(0d3b5h)		;b61e   ; 0xD3B5 el banco que hay en 0x4000
	push af			;b621
	ld a,007h		;b622   ; banco 7
	call pon_banco		;b624   ; a
	ld a,(0c0e4h)		;b627   ; 0xC0E4 si se ve el green de cerca
	and a			;b62a   ; ¿se ve el hoyo entero?
	jr nz,terreno_B63D		;b62b
	call terreno_donde		;b62d   ; el sitio y la altura
	call 06d00h		;b630   ; b07 e_terreno_hoyo
	call choca_con_un_arbol		;b633   ; al pasar por la copa, casi se para
	cp 001h		;b636   ; el tee se juega como la calle
	jr nz,terreno_B64E		;b638
	xor a			;b63a
	jr terreno_B64E		;b63b
terreno_B63D:
	call sitio_en_el_green		;b63d   ; en el green, con sus propias casillas
	ld h,c			;b640
	call 06d03h		;b641   ; b07 e_terreno_green
	cp 002h		;b644   ; fuera del green, por si hay un arbol
	jr nz,terreno_B64E		;b646
	call terreno_donde		;b648   ; el sitio y la altura
	call 06d00h		;b64b   ; b07 e_terreno_hoyo
terreno_B64E:
	ld b,a			;b64e
	pop af			;b64f
	push bc			;b650
	call pon_banco		;b651   ; a
	pop bc			;b654
	ld a,b			;b655
	ret			;b656
terreno_donde:		; El sitio y la altura
	ld a,(0d629h)		;b657   ; 0xD629 la bola: altura, en puntos
	sra a		;b65a
	ld c,a			;b65c
	ld hl,(0d625h)		;b65d   ; 0xD625 la bola: Y, en puntos
	ld a,(0d622h)		;b660   ; 0xD622 la bola: X, en puntos
	ld b,a			;b663
	ret			;b664
choca_con_un_arbol:		; Al pasar por la copa, casi se para
	push af			;b665
	ld hl,0d675h		;b666   ; 0xD675 si le ha dado a un arbol
	ld a,(hl)			;b669
	jr nc,sale_del_arbol		;b66a   ; y al salir recupera lo que llevaba
	and a			;b66c
	jr z,choca_con_un_arbol_B673		;b66d
	cp 002h		;b66f   ; ya se la habia frenado
	jr z,sale_del_arbol_B6B3		;b671
choca_con_un_arbol_B673:
	ld (hl),001h		;b673   ; la primera vez
	ld a,(0d679h)		;b675   ; 0xD679 si esta en el aire
	and a			;b678   ; ¿en el suelo?
	jr nz,choca_con_un_arbol_B697		;b679
	ld (hl),002h		;b67b
	ld hl,0d648h		;b67d   ; 0xD648 velocidad a lo ancho
	ld de,0d66dh		;b680   ; 0xD66D la tecla de antes
	ld bc,00006h		;b683   ; las dos velocidades
	ldir		;b686   ; copiado
	call rumbo_de_la_bola		;b688   ; el de sus dos velocidades
	ld (0d654h),a		;b68b   ; 0xD654 hacia donde
	ld hl,01000h		;b68e   ; casi parada
	ld (0d652h),hl		;b691   ; 0xD652 fuerza del golpe
	call bola_reparte		;b694   ; la fuerza de adelante, en X y en Y segun el rumbo
choca_con_un_arbol_B697:
	ld a,(0d68dh)		;b697   ; 0xD68D si el golpe es de prueba, sin pintarlo
	and a			;b69a   ; ¿un golpe de verdad?
	call z,quita_bola		;b69b   ; devuelve lo que habia debajo
	jr sale_del_arbol_B6B3		;b69e
sale_del_arbol:		; Y al salir recupera lo que llevaba
	and a			;b6a0
	jr z,sale_del_arbol_B6B3		;b6a1
	ld (hl),000h		;b6a3
	dec a			;b6a5
	jr z,sale_del_arbol_B6B3		;b6a6
	ld hl,0d66dh		;b6a8   ; 0xD66D la tecla de antes
	ld de,0d648h		;b6ab   ; 0xD648 velocidad a lo ancho
	ld bc,00006h		;b6ae
	ldir		;b6b1   ; copiado
sale_del_arbol_B6B3:
	pop af			;b6b3
	ret			;b6b4
por_con_signo:		; 16 bits por 8, con signo
	ld a,d			;b6b5
	push af			;b6b6
	push hl			;b6b7
	ld a,l			;b6b8
	push de			;b6b9
	call por		;b6ba   ; HL = A x E
	pop de			;b6bd
	pop af			;b6be
	push hl			;b6bf
	call por		;b6c0   ; HL = A x E
	pop de			;b6c3
	ld b,e			;b6c4
	ld e,d			;b6c5
	ld d,000h		;b6c6
	add hl,de			;b6c8
	pop af			;b6c9
	and a			;b6ca
	ld a,b			;b6cb
	ret p			;b6cc
	ex de,hl			;b6cd
	ld hl,0ffffh		;b6ce
	and a			;b6d1
	sbc hl,de		;b6d2
	cpl			;b6d4
	add a,001h		;b6d5
	ret nc			;b6d7
	inc hl			;b6d8
	ret			;b6d9
sin_uso_suma_2:
	ld b,002h		;b6da
	jr suma_b		;b6dc   ; b bytes, con acarreo
suma_3:		; (DE) = (DE) + (HL), tres bytes
	ld b,003h		;b6de
	jr suma_b		;b6e0   ; b bytes, con acarreo
suma_4:		; Lo mismo, cuatro
	ld b,004h		;b6e2
suma_b:		; B bytes, con acarreo
	and a			;b6e4
suma_b_B6E5:
	ld a,(de)			;b6e5
	adc a,(hl)			;b6e6
	ld (de),a			;b6e7
	inc hl			;b6e8
	inc de			;b6e9
	djnz suma_b_B6E5		;b6ea
	ret			;b6ec
sin_uso_resta_2:
	ld b,002h		;b6ed
	jr resta_b		;b6ef   ; b bytes, con acarreo
resta_3:		; (DE) = (DE) - (HL), tres bytes
	ld b,003h		;b6f1
	jr resta_b		;b6f3   ; b bytes, con acarreo
resta_4:		; Lo mismo, cuatro
	ld b,004h		;b6f5
resta_b:		; B bytes, con acarreo
	and a			;b6f7
resta_b_B6F8:
	ld a,(de)			;b6f8
	sbc a,(hl)			;b6f9
	ld (de),a			;b6fa
	inc hl			;b6fb
	inc de			;b6fc
	djnz resta_b_B6F8		;b6fd
	ret			;b6ff
sin_uso_niega_3:
	ld b,003h		;b700
	jr niega_b		;b702   ; 0 menos lo que haya
niega_4:		; Cambia el signo de cuatro bytes
	ld b,004h		;b704
niega_b:		; 0 menos lo que haya
	push bc			;b706
	push de			;b707
	call cuenta_a_cero		;b708   ; cuatro bytes
	ex de,hl			;b70b
	ld de,0d665h		;b70c   ; 0xD665 cuenta de paso
	push de			;b70f
	call resta_b		;b710   ; b bytes, con acarreo
	pop hl			;b713
	pop de			;b714
	pop bc			;b715
	ld c,b			;b716
	ld b,000h		;b717
	ldir		;b719   ; copiado
	ret			;b71b
sin_uso_a_en_la_cuenta:
	call cuenta_a_cero		;b71c   ; cuatro bytes
	ld hl,0d665h		;b71f   ; 0xD665 cuenta de paso
	ld (hl),a			;b722
	ret			;b723
cuenta_a_cero:		; Cuatro bytes
	ld hl,00000h		;b724
	ld (0d665h),hl		;b727   ; 0xD665 cuenta de paso
	ld (0d667h),hl		;b72a   ; 0xD667 cuenta de paso
	ret			;b72d

; ----------------------------------------------------------------------
; DATOS n_peso: Lo que cae la bola en cada cuadro
;   0xb72e..0xb732  (4 bytes)
DATA_n_peso:
	defb 000h,002h,000h,000h	; b72e

; ----------------------------------------------------------------------
; DATOS t_sale_de_la_arena: La potencia que hace falta para salir de la arena
;   con el 8I, el 9I, el PW y el SW
;   0xb732..0xb736  (4 bytes)
DATA_t_sale_de_la_arena:
	defb 01eh,023h,028h,02dh	; b732

; ----------------------------------------------------------------------
; DATOS t_angulos: Lo tumbado que esta cada palo
;   0xb736..0xb748  (18 bytes)
DATA_t_angulos:
	defb 00bh,00ch,00dh,00eh,00fh,010h,011h,012h,013h,014h,015h,016h,017h,018h,019h,01ah	; b736  ................
	defb 01bh,000h	; b746

; ----------------------------------------------------------------------
; DATOS t_fuerzas: Lo fuerte que pega cada palo
;   0xb748..0xb75a  (18 bytes)
DATA_t_fuerzas:
	defb 0f4h,0edh,0e2h,0dch,0d5h,0d0h,0e1h,0dah,0cfh,0c9h,0bfh,0b6h,0a1h,09ah,08fh,088h	; b748  ................
	defb 073h,04ah	; b758

; ======================================================================
; CODIGO 0xb75a..0xb858  (254 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== CUENTAS =====
; ----------------------------------------------------------------------
en_positivo:		; L y E
	ld a,l			;b75a
	and a			;b75b
	jp p,en_positivo_e		;b75c   ; solo E
	neg		;b75f   ; en positivo
	ld l,a			;b761
en_positivo_e:		; Solo E
	ld a,e			;b762
	and a			;b763
	ret p			;b764
	neg		;b765   ; en positivo
	ld e,a			;b767
	ret			;b768
cuadrados:		; HL y DE = los cuadrados de L y de E
	ld h,0d7h		;b769   ; en 0xD700
	ld d,h			;b76b
	ld a,(hl)			;b76c
	inc h			;b76d
	ld h,(hl)			;b76e
	ld l,a			;b76f
	ld a,(de)			;b770
	ld c,a			;b771
	inc d			;b772
	ld a,(de)			;b773
	ld d,a			;b774
	ld e,c			;b775
	ret			;b776
raiz:		; A = la raiz de DE, buscada por mitades en la tabla de cuadrados
	xor a			;b777
	ld b,080h		;b778   ; la mitad de 256
	ex de,hl			;b77a
raiz_mitad:		; La mitad de lo que falta
	sub b			;b77b
	cp 080h		;b77c   ; el 80 de este cp es un `add a,b`: 0xB8B1 salta ahi para subir
	ld l,a			;b77e
	ld h,0d7h		;b77f
	ld a,e			;b781
	sub (hl)			;b782   ; el cuadrado, contra lo que se busca
	ld c,a			;b783
	inc h			;b784
	ld a,d			;b785
	sbc a,(hl)			;b786
	jr nc,raiz_sube		;b787   ; se ha quedado corta
	or c			;b789
	ld a,l			;b78a
	ret z			;b78b
	srl b		;b78c
	jr nz,raiz_mitad		;b78e   ; la mitad de lo que falta
	dec a			;b790
	ret			;b791
raiz_sube:		; Se ha quedado corta
	or c			;b792
	ld a,l			;b793
	ret z			;b794
	srl b		;b795
	jr nz,$-26		;b797
	ret			;b799
rumbo:		; De L y E: 256 pasos por vuelta
	ld a,e			;b79a
	rla			;b79b
	ld a,l			;b79c
	rla			;b79d
	rla			;b79e
	and 003h		;b79f   ; el cuadrante, en dos bits
	ex af,af'			;b7a1   ; aparta A
	call en_positivo		;b7a2   ; l y E
	ld a,e			;b7a5
	cp l			;b7a6
	jr z,rumbo_iguales		;b7a7   ; 45 grados
	jr c,rumbo_divide		;b7a9   ; la tangente
	ex de,hl			;b7ab
rumbo_divide:		; La tangente: el menor entre el mayor
	push af			;b7ac
	ld bc,00800h		;b7ad
	ld a,e			;b7b0
rumbo_divide_bit:		; Ocho bits
	sla c		;b7b1
	add a,a			;b7b3   ; x2
	jr c,rumbo_divide_bit_B7B9		;b7b4
	cp l			;b7b6   ; cabe?
	jr c,rumbo_divide_bit_B7BB		;b7b7
rumbo_divide_bit_B7B9:
	sub l			;b7b9
	inc c			;b7ba
rumbo_divide_bit_B7BB:
	djnz rumbo_divide_bit		;b7bb   ; ocho bits
	pop af			;b7bd
	ld b,0dah		;b7be   ; en 0xDA00
	ld a,(bc)			;b7c0
	jr nc,rumbo_cuadrante		;b7c1   ; segun los dos signos
	sub 040h		;b7c3   ; por el otro lado
	neg		;b7c5   ; en positivo
rumbo_cuadrante:		; Segun los dos signos
	ld c,a			;b7c7
	ex af,af'			;b7c8   ; aparta A
	jr z,rumbo_resta		;b7c9   ; angulo hacia atras
	dec a			;b7cb
	jr z,rumbo_suma		;b7cc   ; angulo hacia delante
	dec a			;b7ce
	ld a,080h		;b7cf
	jr z,rumbo_suma		;b7d1   ; angulo hacia delante
rumbo_resta:		; Angulo hacia atras
	sub c			;b7d3
	add a,080h		;b7d4
	ret			;b7d6
rumbo_suma:		; Angulo hacia delante
	add a,c			;b7d7
	add a,080h		;b7d8
	ret			;b7da
rumbo_iguales:		; 45 grados
	and a			;b7db
	jr z,rumbo_recto		;b7dc   ; 90 grados
	ld a,020h		;b7de   ; 45 grados
	jr rumbo_cuadrante		;b7e0   ; segun los dos signos
rumbo_recto:		; 90 grados
	ld a,040h		;b7e2   ; 90 grados
	ret			;b7e4
distancia:		; La raiz de la suma de los cuadrados, hasta 127
	call en_positivo		;b7e5   ; l y E
	call cuadrados		;b7e8   ; HL y DE = los cuadrados de L y de E
	add hl,de			;b7eb
	call raiz		;b7ec   ; a = la raiz de DE, buscada por mitades en la tabla de cuadrados
	and a			;b7ef
	ret p			;b7f0
	ld a,07fh		;b7f1   ; no pasa de ahi
	ret			;b7f3
por:		; HL = A x E
	ld l,a			;b7f4
	xor a			;b7f5
	ex af,af'			;b7f6   ; aparta A
	jr por_ordena		;b7f7   ; el menor, abajo
por_signo:		; Lo mismo, con signo
	ld l,a			;b7f9
	xor e			;b7fa
	ex af,af'			;b7fb   ; aparta A
	call en_positivo		;b7fc   ; l y E
por_ordena:		; El menor, abajo
	ld a,e			;b7ff
	cp l			;b800
	jr c,por_ordena_B805		;b801
	ex de,hl			;b803
	ld a,e			;b804
por_ordena_B805:
	ld e,l			;b805
	ld h,000h		;b806
	ld d,h			;b808
	ld b,008h		;b809   ; ocho bits
por_salta_ceros:		; Los de delante no suman
	add a,a			;b80b   ; x2
	jr c,por_bit		;b80c   ; el siguiente
	djnz por_salta_ceros		;b80e   ; los de delante no suman
	ld l,h			;b810
	jr por_pone_el_signo		;b811   ; si tocaba
por_suma:		; Dobla y suma
	add hl,hl			;b813
	rla			;b814
	jr nc,por_bit		;b815   ; el siguiente
	add hl,de			;b817
por_bit:		; El siguiente
	djnz por_suma		;b818   ; dobla y suma
por_pone_el_signo:		; Si tocaba
	ex af,af'			;b81a   ; aparta A
	jp p,por_pone_el_signo_B825		;b81b
	xor a			;b81e
	sub l			;b81f
	ld l,a			;b820
	sbc a,a			;b821
	sub h			;b822
	ld h,a			;b823
	ret			;b824
por_pone_el_signo_B825:
	ld a,h			;b825
	ret			;b826
por_el_seno:		; A por lo que haya salido de la tabla del seno
	ld l,a			;b827
	ld a,d			;b828
	and a			;b829
	ex af,af'			;b82a   ; aparta A
	jr por_ordena		;b82b   ; el menor, abajo
sin_uso_por_16:		; No la llama nadie: HL x DE
	ld c,l			;b82d
	ld a,h			;b82e
	ld hl,00000h		;b82f
	ld b,010h		;b832
sin_uso_por_16_B834:
	add hl,hl			;b834
	sla c		;b835
	rla			;b837
	jr nc,sin_uso_por_16_B83B		;b838
	add hl,de			;b83a
sin_uso_por_16_B83B:
	djnz sin_uso_por_16_B834		;b83b
	ret			;b83d
sin_uso_entre_16:		; No la llama nadie: HL entre DE
	ld c,h			;b83e
	ld a,l			;b83f
	ld hl,00000h		;b840
	ld b,010h		;b843
sin_uso_entre_16_B845:
	add a,a			;b845   ; x2
	rl c		;b846
	adc hl,hl		;b848
	push hl			;b84a
	and a			;b84b
	sbc hl,de		;b84c
	jr c,sin_uso_entre_16_B852		;b84e
	inc a			;b850
	ex (sp),hl			;b851
sin_uso_entre_16_B852:
	pop hl			;b852
	djnz sin_uso_entre_16_B845		;b853
	ld l,a			;b855
	ld h,c			;b856
sin_uso_fin:		; Aqui acaba la de antes
	ret			;b857

; ----------------------------------------------------------------------
; DATOS sin_uso_entre: Otra division, sin que nadie llegue a ella
;   0xb858..0xb86c  (20 bytes)
DATA_sin_uso_entre:
	defb 0c5h,01eh,000h,006h,008h,029h,0a7h,0edh,052h,023h,0f2h,068h,0b8h,019h,0cbh,085h	; b858  .....)..R#.h....
	defb 010h,0f3h,0c1h,0c9h	; b868

; ======================================================================
; CODIGO 0xb86c..0xb8b6  (74 bytes)
; ======================================================================


coseno:		; El seno, un cuarto de vuelta antes
	sub 040h		;b86c   ; un cuarto de vuelta
seno:		; DE, con signo
	ld l,a			;b86e
	ld h,0d9h		;b86f   ; en 0xD900
	ld e,(hl)			;b871
	ld d,000h		;b872
	and a			;b874
	ret p			;b875
	dec d			;b876
	ret			;b877
monta_tablas:		; Los cuadrados, los arcotangentes y el seno
	ld hl,0d700h		;b878   ; 0xD700 los cuadrados, la parte baja
monta_tablas_B87B:
	push hl			;b87b
	ld a,l			;b87c
	ld e,a			;b87d
	call por		;b87e   ; HL = A x E
	ex de,hl			;b881
	pop hl			;b882
	ld (hl),e			;b883
	inc h			;b884
	ld (hl),d			;b885
	dec h			;b886
	inc l			;b887
	jr nz,monta_tablas_B87B		;b888
	xor a			;b88a
	ld de,0da00h		;b88b   ; 0xDA00 los arcotangentes
	ld hl,0b8b6h		;b88e
monta_arcotangente:		; Cada angulo, las veces que toque
	ld b,(hl)			;b891
monta_arcotangente_B892:
	ld (de),a			;b892
	inc e			;b893
	djnz monta_arcotangente_B892		;b894
	inc hl			;b896
	inc a			;b897
	cp 021h		;b898   ; 33 angulos
	jr nz,monta_arcotangente		;b89a   ; cada angulo, las veces que toque
	and a			;b89c
	ld bc,0b916h		;b89d
	ld de,0d940h		;b8a0
	ld hl,0d93fh		;b8a3
monta_seno:		; Un cuarto de vuelta y su espejo
	ld a,(bc)			;b8a6
	ld (de),a			;b8a7
	ld (hl),a			;b8a8
	dec bc			;b8a9
	inc de			;b8aa
	jr z,monta_seno_B8B0		;b8ab
	dec l			;b8ad
	jr monta_seno		;b8ae   ; un cuarto de vuelta y su espejo
monta_seno_B8B0:
	ld bc,00080h		;b8b0   ; la otra media vuelta
	ldir		;b8b3   ; copiado
	ret			;b8b5

; ----------------------------------------------------------------------
; DATOS t_arcotangente: Cuantas veces seguidas sale cada angulo
;   0xb8b6..0xb8d7  (33 bytes)
DATA_t_arcotangente:
	defb 004h,006h,006h,007h,006h,006h,007h,006h,007h,006h,007h,007h,007h,007h,007h,007h	; b8b6  ................
	defb 007h,008h,007h,008h,008h,009h,008h,009h,009h,00ah,009h,00ah,00bh,00bh,00bh,00ch	; b8c6  ................
	defb 006h	; b8d6

; ----------------------------------------------------------------------
; DATOS t_seno: Un cuarto de vuelta
;   0xb8d7..0xb917  (64 bytes)
DATA_t_seno:
	defb 000h,006h,00dh,013h,019h,01fh,026h,02ch,032h,038h,03eh,044h,04ah,050h,056h,05ch	; b8d7  ......&,28>DJPV\
	defb 062h,068h,06dh,073h,079h,07eh,084h,089h,08eh,093h,098h,09dh,0a2h,0a7h,0ach,0b1h	; b8e7  bhmsy~..........
	defb 0b5h,0b9h,0beh,0c2h,0c6h,0cah,0ceh,0d1h,0d5h,0d8h,0dch,0dfh,0e2h,0e5h,0e7h,0eah	; b8f7  ................
	defb 0edh,0efh,0f1h,0f3h,0f5h,0f7h,0f8h,0fah,0fbh,0fch,0fdh,0feh,0ffh,0ffh,0ffh,0ffh	; b907  ................

; ----------------------------------------------------------------------
; DATOS resto_simbolos: Restos de la lista de nombres de la BIOS que usaba el
;   ensamblador: FETCHC, STOREC, SETATR, READC, SETC, NSETCX... cada uno tres
;   veces. La otra version no los lleva
;   0xb917..0xba00  (233 bytes)
DATA_resto_simbolos:
	defb 054h,043h,048h,043h,001h,014h,046h,045h,054h,043h,048h,043h,001h,017h,053h,054h	; b917  TCHC..FETCHC..ST
	defb 04fh,052h,045h,043h,001h,017h,053h,054h,04fh,052h,045h,043h,001h,017h,053h,054h	; b927  OREC..STOREC..ST
	defb 04fh,052h,045h,043h,001h,01ah,053h,045h,054h,041h,054h,052h,001h,01ah,053h,045h	; b937  OREC..SETATR..SE
	defb 054h,041h,054h,052h,001h,01ah,053h,045h,054h,041h,054h,052h,001h,01dh,052h,045h	; b947  TATR..SETATR..RE
	defb 041h,044h,043h,020h,001h,01dh,052h,045h,041h,044h,043h,020h,001h,01dh,052h,045h	; b957  ADC ..READC ..RE
	defb 041h,044h,043h,020h,001h,020h,053h,045h,054h,043h,020h,020h,001h,020h,053h,045h	; b967  ADC . SETC  . SE
	defb 054h,043h,020h,020h,001h,020h,053h,045h,054h,043h,020h,020h,001h,023h,04eh,053h	; b977  TC  . SETC  .#NS
	defb 045h,054h,043h,058h,001h,023h,04eh,053h,045h,054h,043h,058h,001h,023h,04eh,053h	; b987  ETCX.#NSETCX.#NS
	defb 045h,054h,043h,058h,001h,026h,047h,054h,041h,053h,050h,043h,001h,026h,047h,054h	; b997  ETCX.&GTASPC.&GT
	defb 041h,053h,050h,043h,001h,026h,047h,054h,041h,053h,050h,043h,001h,029h,050h,04eh	; b9a7  ASPC.&GTASPC.)PN
	defb 054h,049h,04eh,049h,001h,029h,050h,04eh,054h,049h,04eh,049h,001h,029h,050h,04eh	; b9b7  TINI.)PNTINI.)PN
	defb 054h,049h,04eh,049h,001h,02ch,053h,043h,041h,04eh,052h,020h,001h,02ch,053h,043h	; b9c7  TINI.,SCANR .,SC
	defb 041h,04eh,052h,020h,001h,02ch,053h,043h,041h,04eh,052h,020h,001h,02fh,053h,043h	; b9d7  ANR .,SCANR ./SC
	defb 041h,04eh,04ch,020h,001h,02fh,053h,043h,041h,04eh,04ch,020h,001h,02fh,053h,043h	; b9e7  ANL ./SCANL ./SC
	defb 041h,04eh,04ch,020h,001h,032h,043h,048h,047h	; b9f7  ANL .2CHG

; ----------------------------------------------------------------------
; DATOS relleno_b00: Sin usar: todo FF
;   0xba00..0xbfce  (1486 bytes)
DATA_relleno_b00:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba00  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba10  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba20  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba30  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba40  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba50  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba60  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba70  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba80  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba90  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; baa0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bab0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bac0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bad0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bae0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; baf0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb00  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb10  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb20  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb30  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb40  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb50  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb60  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb70  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb80  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb90  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bba0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bbb0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bbc0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bbd0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bbe0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bbf0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc00  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc10  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc20  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc30  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc40  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc50  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc60  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc70  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc80  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc90  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bca0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bcb0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bcc0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bcd0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bce0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bcf0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd00  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd10  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd20  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd30  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd40  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd50  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd60  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd70  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd80  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd90  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bda0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bdb0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bdc0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bdd0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bde0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bdf0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be00  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be10  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be20  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be30  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be40  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be50  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be60  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be70  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be80  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be90  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bea0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; beb0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bec0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bed0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bee0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bef0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf00  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf10  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf20  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf30  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf40  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf50  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf60  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf70  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf80  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf90  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfa0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfb0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfc0  ..............

; ----------------------------------------------------------------------
; DATOS relleno_b00_2: Sin usar: todo FF
;   0xbfce..0xc000  (50 bytes)
DATA_relleno_b00_2:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfce  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfde  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfee  ................
	defb 0ffh,0ffh	; bffe
