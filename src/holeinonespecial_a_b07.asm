; ==========================================================================
; Hole in One Special - HAL Laboratory (1987) - MSX2 - MegaROM de 128 KB (ASCII 16 KB) - la otra version - banco 07
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x04000


; ----------------------------------------------------------------------
; DATOS m_oeste_09: WEST 9: par 4, 339 metros. 39 filas de 21 casillas
;   0x4000..0x42f6  (758 bytes)

; ----------------------------------------------------------------------
; ===== LOS HOYOS DE WEST =====
; ----------------------------------------------------------------------
DATA_m_oeste_09:
	defb 03eh,03eh,04eh,03eh,04eh,04eh,03eh,04eh,001h,0beh,004h,03eh,04eh,03eh,04eh,001h	; 4000  >>N>NN>N...>N>N.
	defb 0beh,003h,03eh,04eh,0afh,070h,03fh,000h,04fh,070h,070h,007h,070h,0b0h,070h,03fh	; 4010  ..>N.p?.Opp.p.p?
	defb 04fh,010h,070h,03fh,000h,070h,0b0h,010h,070h,010h,070h,03fh,017h,070h,0b1h,003h	; 4020  O.p?.p..p.p?.p..
	defb 012h,02fh,070h,010h,000h,070h,070h,000h,070h,02fh,03fh,010h,070h,010h,067h,070h	; 4030  ./p..pp.p/?.p.gp
	defb 070h,0b0h,013h,02dh,03fh,000h,010h,0afh,070h,03fh,04fh,070h,013h,002h,000h,055h	; 4040  p..-?...p?Op...U
	defb 023h,070h,070h,008h,009h,000h,02fh,000h,010h,03fh,010h,03fh,0afh,003h,012h,070h	; 4050  #pp.../..?.?...p
	defb 05ch,012h,00ah,011h,06bh,0afh,070h,064h,05bh,000h,070h,010h,010h,02fh,007h,0afh	; 4060  \...k.pd[.p../..
	defb 013h,012h,0afh,010h,0c3h,06bh,000h,034h,092h,0ebh,007h,020h,0afh,010h,010h,03fh	; 4070  .....k.4... ...?
	defb 017h,04fh,03fh,02fh,010h,000h,070h,010h,0c9h,0afh,020h,087h,081h,0ffh,0c2h,000h	; 4080  .O?/..p... .....
	defb 070h,02fh,003h,002h,02fh,007h,010h,000h,010h,03fh,03fh,02fh,070h,0afh,030h,097h	; 4090  p/../....??/p.0.
	defb 030h,095h,0bfh,0b9h,000h,03fh,03fh,001h,012h,000h,017h,010h,000h,013h,014h,012h	; 40a0  0....??.........
	defb 03fh,070h,0afh,024h,082h,022h,0b0h,013h,005h,000h,010h,03fh,02fh,010h,000h,013h	; 40b0  ?p.$.".....?/...
	defb 02bh,012h,012h,0b3h,070h,000h,03fh,02ch,006h,016h,014h,012h,070h,02fh,03fh,010h	; 40c0  +...p.?,....p/?.
	defb 03fh,010h,012h,070h,000h,006h,066h,066h,0bfh,0b6h,070h,000h,010h,000h,013h,05bh	; 40d0  ?..p..ff..p....[
	defb 014h,05dh,0afh,010h,05fh,010h,05fh,010h,03fh,070h,041h,003h,067h,0e2h,066h,007h	; 40e0  .].._._.?pA.g.f.
	defb 02fh,070h,02fh,04fh,007h,070h,000h,03fh,02fh,04fh,02fh,000h,02fh,010h,070h,047h	; 40f0  /p/O.p.?/O/./.pG
	defb 033h,000h,06ah,067h,060h,0b0h,003h,002h,03fh,070h,010h,070h,010h,03fh,04fh,000h	; 4100  3.jg`...?p.p.?O.
	defb 02fh,008h,009h,020h,064h,010h,03fh,0afh,049h,000h,010h,001h,002h,03fh,010h,070h	; 4110  /.. d.?.I....?.p
	defb 010h,003h,002h,03fh,000h,070h,064h,07fh,033h,05fh,010h,0afh,039h,000h,02ch,017h	; 4120  ...?.pd.3_..9.,.
	defb 006h,005h,002h,03fh,003h,007h,006h,002h,03fh,041h,035h,060h,000h,070h,05fh,000h	; 4130  ...?....?A5`.p_.
	defb 070h,000h,070h,000h,013h,014h,006h,042h,004h,007h,044h,044h,006h,002h,039h,020h	; 4140  p.p....B..DD..9
	defb 010h,000h,070h,070h,000h,070h,0afh,070h,010h,05fh,010h,044h,044h,000h,044h,042h	; 4150  ..pp.p.p._.DD.DB
	defb 014h,007h,03fh,078h,079h,000h,070h,070h,033h,007h,000h,070h,070h,02fh,04fh,05ch	; 4160  ..?xy.pp3..pp/O\
	defb 000h,044h,000h,044h,000h,02fh,016h,012h,03fh,0afh,070h,000h,025h,060h,016h,0b0h	; 4170  .D.D./..?.p.%`..
	defb 010h,000h,010h,011h,011h,055h,010h,03fh,013h,012h,010h,0b0h,070h,015h,010h,016h	; 4180  .....U.?....p...
	defb 0b0h,010h,000h,014h,0beh,003h,015h,02dh,013h,005h,002h,02fh,016h,000h,04fh,065h	; 4190  .......-.../..Oe
	defb 022h,077h,008h,009h,000h,070h,007h,000h,0beh,004h,005h,03fh,02ch,016h,010h,070h	; 41a0  "w...p.....?,..p
	defb 066h,000h,010h,003h,046h,008h,065h,070h,070h,04fh,000h,04fh,0b1h,005h,03fh,050h	; 41b0  f...F.eppO.O..?P
	defb 021h,0bfh,0b5h,070h,000h,05fh,0afh,050h,004h,079h,070h,003h,002h,005h,0b2h,005h	; 41c0  !..p._.P.yp.....
	defb 0aah,073h,012h,070h,000h,04fh,033h,007h,020h,0afh,070h,010h,034h,034h,0b3h,010h	; 41d0  .s.p.O3. .p.44..
	defb 0afh,070h,000h,010h,055h,060h,06fh,014h,000h,070h,013h,00eh,00eh,0e3h,001h,0b0h	; 41e0  .p..U`o..p......
	defb 001h,0fdh,0a6h,013h,017h,000h,02fh,070h,000h,067h,0c4h,0afh,007h,03fh,070h,010h	; 41f0  ....../p.g...?p.
	defb 0e3h,0beh,003h,045h,044h,0efh,010h,003h,011h,003h,0b0h,070h,0bfh,0b9h,03fh,000h	; 4200  ...ED......p..?.
	defb 014h,012h,000h,002h,010h,044h,0abh,0bfh,0b7h,0bfh,0b7h,013h,0c9h,070h,053h,024h	; 4210  .....D.......pS$
	defb 070h,070h,0b0h,010h,03fh,05ch,012h,000h,0cbh,003h,0fdh,013h,0bfh,0b8h,0bfh,0b8h	; 4220  pp..?\..........
	defb 0c7h,006h,0e2h,024h,070h,000h,065h,010h,000h,070h,010h,007h,04fh,007h,04fh,03fh	; 4230  ...$p.e..p..O.O?
	defb 0cbh,0c6h,0c7h,070h,070h,000h,050h,024h,070h,070h,015h,022h,077h,070h,04fh,003h	; 4240  ...pp.P$pp."wpO.
	defb 002h,014h,005h,013h,010h,000h,070h,03fh,000h,03fh,070h,020h,026h,056h,026h,013h	; 4250  ......p?.?p &V&.
	defb 036h,000h,070h,013h,017h,000h,011h,007h,013h,02fh,03fh,070h,010h,03fh,010h,070h	; 4260  6.p....../?p.?.p
	defb 076h,057h,027h,057h,007h,070h,000h,03fh,02ch,014h,000h,007h,016h,014h,000h,007h	; 4270  vW'W.p.?,.......
	defb 000h,010h,010h,02fh,0b0h,070h,000h,070h,000h,03fh,003h,03fh,005h,0afh,02ch,05bh	; 4280  .../.p.p.?.?..,[
	defb 03fh,000h,070h,007h,010h,03fh,03fh,098h,099h,096h,000h,03fh,03fh,003h,006h,005h	; 4290  ?.p..??....??...
	defb 000h,007h,012h,03fh,000h,005h,005h,04fh,002h,005h,002h,0beh,004h,010h,000h,007h	; 42a0  ...?...O........
	defb 013h,017h,0afh,011h,000h,05fh,010h,0afh,007h,005h,011h,007h,012h,02fh,0bfh,0b7h	; 42b0  ....._......./..
	defb 089h,0bfh,0b9h,03fh,017h,013h,014h,0afh,011h,010h,070h,010h,000h,011h,011h,000h	; 42c0  ...?......p.....
	defb 011h,000h,010h,070h,007h,000h,010h,007h,02fh,007h,013h,011h,011h,017h,012h,000h	; 42d0  ...p..../.......
	defb 007h,070h,02bh,014h,007h,016h,016h,012h,04fh,017h,000h,02fh,0afh,017h,02ch,02bh	; 42e0  .p+.....O../..,+
	defb 014h,012h,010h,000h,017h,000h	; 42f0

; ----------------------------------------------------------------------
; DATOS m_oeste_08: WEST 8: par 3, 195 metros. 27 filas de 21 casillas
;   0x42f6..0x44b3  (445 bytes)
DATA_m_oeste_08:
	defb 04eh,006h,011h,001h,03eh,001h,011h,04eh,03eh,03eh,011h,03eh,04eh,03eh,03eh,011h	; 42f6  N...>..N>>.>N>>.
	defb 011h,03eh,04eh,03eh,04eh,04fh,017h,010h,010h,03fh,005h,010h,04fh,000h,070h,02fh	; 4306  .>N>NO...?..O.p/
	defb 070h,070h,0afh,02fh,05fh,070h,000h,070h,000h,010h,02fh,007h,010h,002h,016h,014h	; 4316  pp./_p.p../.....
	defb 002h,000h,070h,000h,070h,070h,048h,0afh,0beh,004h,070h,000h,02fh,03fh,014h,031h	; 4326  ..p.ppH...p./?.1
	defb 000h,013h,02bh,012h,0b1h,00ah,023h,034h,035h,032h,0afh,070h,0afh,010h,013h,00eh	; 4336  ..+...#452.p....
	defb 011h,012h,000h,02fh,0b1h,007h,06bh,020h,020h,005h,0b1h,070h,010h,007h,000h,02ch	; 4346  .../..k  ..p...,
	defb 05dh,070h,070h,0b1h,0c5h,000h,083h,023h,037h,0afh,070h,000h,070h,013h,015h,070h	; 4356  ]pp....#7.p.p..p
	defb 000h,0beh,003h,070h,000h,070h,006h,066h,0bfh,0bfh,000h,097h,03eh,068h,009h,0b0h	; 4366  ...p.p.f....>h..
	defb 03fh,02ch,05dh,0beh,003h,070h,000h,070h,000h,0c7h,053h,067h,053h,007h,000h,070h	; 4376  ?,]..p.p..SgS..p
	defb 031h,060h,0b0h,010h,000h,070h,0afh,070h,070h,049h,006h,0e2h,024h,000h,055h,060h	; 4386  1`...p.ppI..$.U`
	defb 000h,002h,003h,002h,0afh,070h,02fh,0b0h,070h,000h,070h,08eh,053h,024h,04fh,000h	; 4396  .....p/.p.p.S$O.
	defb 070h,0afh,0c3h,05ah,06bh,0b6h,006h,0e2h,024h,070h,010h,070h,015h,010h,070h,0bfh	; 43a6  p..Zk...$p.p..p.
	defb 0b9h,0b1h,0beh,003h,070h,0afh,016h,0bfh,0b7h,053h,024h,06bh,000h,05fh,015h,022h	; 43b6  ....p....S$k._."
	defb 077h,070h,0b0h,070h,0afh,070h,0afh,070h,016h,0e1h,024h,000h,034h,000h,015h,013h	; 43c6  wp.p.p.p..$.4...
	defb 046h,0b0h,070h,070h,000h,070h,0b1h,070h,000h,020h,026h,026h,079h,056h,022h,077h	; 43d6  F.pp.p.p. &&yV"w
	defb 039h,070h,000h,0beh,005h,070h,0b3h,076h,027h,0beh,003h,057h,046h,000h,039h,0beh	; 43e6  9p...p.v'..WF.9.
	defb 003h,070h,0b2h,070h,070h,000h,070h,0b5h,070h,000h,070h,000h,070h,000h,070h,0afh	; 43f6  .p.pp.p.p.p.p.p.
	defb 0beh,004h,070h,098h,099h,0e6h,0afh,016h,000h,0beh,003h,070h,0b0h,070h,04fh,070h	; 4406  ..p........p.pOp
	defb 0afh,070h,0afh,0beh,003h,010h,070h,000h,016h,000h,070h,0afh,03fh,000h,070h,070h	; 4416  .p....p...p.?.pp
	defb 010h,070h,000h,0beh,004h,070h,088h,0f9h,086h,0b2h,070h,000h,010h,000h,070h,000h	; 4426  .p...p....p...p.
	defb 010h,000h,0beh,007h,070h,000h,070h,0b1h,070h,070h,02fh,000h,070h,000h,010h,000h	; 4436  ....p.p.pp/.p...
	defb 070h,0bah,070h,03fh,0b0h,02fh,03fh,000h,070h,000h,0beh,006h,070h,000h,070h,0afh	; 4446  p.p?./?.p...p.p.
	defb 070h,070h,010h,000h,070h,000h,03fh,007h,04fh,070h,0b2h,0beh,003h,070h,0afh,070h	; 4456  pp..p.?.Op...p.p
	defb 070h,000h,02fh,03fh,000h,03fh,013h,013h,012h,0afh,0beh,003h,070h,0afh,0beh,003h	; 4466  p./?.?......p...
	defb 070h,000h,070h,000h,03fh,000h,007h,070h,010h,02ch,02bh,05dh,0afh,070h,0afh,070h	; 4476  p.p.?..p.,+].p.p
	defb 03fh,070h,000h,070h,0afh,03fh,007h,03fh,0afh,010h,000h,03fh,070h,0b1h,070h,000h	; 4486  ?p.p.?.?...?p.p.
	defb 010h,0afh,070h,03fh,000h,010h,004h,014h,003h,03fh,010h,03fh,010h,0b0h,03fh,0b0h	; 4496  ..p?.....?.?..?.
	defb 02fh,0b0h,010h,03fh,02fh,013h,014h,017h,012h,02fh,010h,010h,070h	; 44a6  /..?/..../..p

; ----------------------------------------------------------------------
; DATOS m_oeste_07: WEST 7: par 4, 349 metros. 39 filas de 21 casillas
;   0x44b3..0x4766  (691 bytes)
DATA_m_oeste_07:
	defb 0c6h,03eh,011h,042h,0beh,005h,03eh,04eh,03eh,011h,03eh,03eh,011h,03eh,0beh,003h	; 44b3  .>.B..>N>.>>.>..
	defb 04eh,011h,04eh,039h,0f7h,0c2h,071h,03fh,0b1h,070h,000h,02fh,0afh,02fh,000h,070h	; 44c3  N.N9..q?.p././.p
	defb 070h,04fh,02fh,070h,037h,026h,02ch,0f5h,032h,07ch,0afh,03fh,000h,070h,070h,0b2h	; 44d3  pO/p7&,.2|.?.pp.
	defb 070h,010h,0afh,037h,010h,000h,029h,0e0h,071h,03fh,000h,010h,03fh,070h,000h,070h	; 44e3  p..7..).q?..?p.p
	defb 070h,0b0h,070h,02fh,0afh,020h,037h,038h,027h,03ch,0f5h,032h,000h,010h,010h,0b2h	; 44f3  p.p/. 78'<.2....
	defb 05dh,07bh,0afh,070h,0afh,010h,00fh,010h,010h,00ch,071h,000h,010h,02fh,07ah,02ah	; 4503  ]{.p......q../z*
	defb 02bh,070h,070h,05dh,006h,000h,049h,000h,070h,017h,00fh,010h,027h,000h,01ch,071h	; 4513  +pp]..I.p...'..q
	defb 000h,02fh,000h,007h,06eh,06eh,026h,0b1h,034h,000h,070h,010h,028h,027h,000h,024h	; 4523  ./..nn&.4.p.('.$
	defb 0e8h,00dh,0b0h,0c4h,0bfh,0b3h,020h,001h,000h,008h,010h,068h,016h,0b0h,037h,010h	; 4533  ...... ....h..7.
	defb 024h,0e8h,0b0h,070h,000h,0bfh,0b9h,0a3h,030h,005h,00ah,063h,015h,001h,01bh,0afh	; 4543  $..p....0..c....
	defb 00fh,010h,025h,0e8h,00dh,000h,006h,066h,016h,007h,000h,024h,025h,022h,0c3h,06bh	; 4553  ..%....f...$%".k
	defb 078h,0d1h,000h,070h,03fh,038h,037h,011h,00dh,000h,0bfh,0b7h,053h,017h,067h,053h	; 4563  x..p?87.....S.gS
	defb 007h,0afh,070h,0bfh,0b9h,0afh,087h,070h,000h,007h,000h,034h,0e8h,000h,006h,0e2h	; 4573  ..p....p...4....
	defb 024h,070h,070h,055h,053h,007h,000h,070h,0b0h,010h,0afh,017h,034h,0e8h,00dh,000h	; 4583  $ppUS..p....4...
	defb 050h,024h,0b0h,065h,003h,070h,0b2h,05fh,03fh,000h,02fh,0e8h,00dh,000h,070h,000h	; 4593  P$.e.p._?./...p.
	defb 0beh,003h,070h,015h,013h,01fh,077h,070h,0b0h,03fh,070h,010h,0afh,00dh,0afh,070h	; 45a3  ..p...wp.?p....p
	defb 020h,056h,064h,015h,022h,00dh,025h,05ah,02bh,0b0h,010h,000h,010h,03fh,0b1h,008h	; 45b3   Vd.".%Z+....?..
	defb 07fh,06eh,033h,003h,07fh,007h,0d5h,05ah,05bh,070h,0afh,02fh,000h,003h,002h,070h	; 45c3  .n3....Z[p./...p
	defb 0afh,0beh,003h,070h,08eh,003h,033h,03eh,017h,0e2h,05bh,000h,070h,03fh,000h,03fh	; 45d3  ...p..3>..[.p?.?
	defb 03fh,010h,010h,070h,0afh,070h,078h,07fh,0bfh,0b6h,054h,055h,053h,06dh,02ah,02bh	; 45e3  ?..p.px...TUSm*+
	defb 0afh,010h,000h,003h,002h,05ch,012h,0b2h,050h,0afh,070h,025h,060h,078h,079h,016h	; 45f3  .....\..P.p%`xy.
	defb 000h,02fh,000h,010h,010h,070h,010h,0afh,03fh,016h,0bfh,0b7h,003h,070h,0afh,015h	; 4603  ./...p..?....p..
	defb 010h,070h,060h,016h,0b0h,02ch,02dh,000h,02fh,000h,03fh,010h,016h,0e1h,024h,000h	; 4613  .p`..,-./.?...$.
	defb 070h,000h,022h,007h,070h,010h,000h,070h,0b3h,0fbh,002h,02fh,0afh,070h,000h,070h	; 4623  p.".p..p.../.p.p
	defb 070h,0f0h,070h,0bfh,0b1h,079h,000h,070h,0b2h,0eah,02ah,000h,03fh,000h,020h,064h	; 4633  p.p..y.p..*.?. d
	defb 070h,0afh,0e2h,066h,0dfh,007h,0b3h,0fbh,013h,027h,023h,002h,000h,006h,013h,064h	; 4643  p..f.....'#....d
	defb 0afh,055h,067h,067h,060h,017h,0b1h,0eah,02ah,01bh,015h,035h,010h,03fh,070h,076h	; 4653  .Ugg`...*..5.?pv
	defb 022h,064h,0b2h,017h,0b0h,0fbh,00ch,032h,030h,030h,014h,02dh,010h,000h,017h,047h	; 4663  "d.....200.-...G
	defb 013h,064h,0afh,065h,021h,0b0h,0eah,01dh,037h,031h,002h,010h,010h,000h,02fh,000h	; 4673  .d.e!...71..../.
	defb 0ech,0f7h,09bh,022h,056h,056h,013h,046h,000h,0fbh,0f7h,00ch,007h,038h,033h,002h	; 4683  ..."VV.F.....83.
	defb 020h,02fh,000h,0fbh,0f7h,01dh,026h,03ch,0aah,057h,057h,077h,0fbh,0f7h,01dh,026h	; 4693   /....&<.WWw...&
	defb 00fh,007h,00fh,030h,010h,020h,000h,0eah,01dh,026h,01fh,035h,027h,03ch,0f7h,0f8h	; 46a3  ...0. ...&.5'<..
	defb 070h,01ch,015h,005h,031h,038h,01fh,01bh,02bh,03bh,022h,0fbh,00ch,037h,028h,00dh	; 46b3  p...18..+."..7(.
	defb 0e4h,00ch,027h,001h,02ah,0a3h,037h,0beh,003h,020h,028h,011h,0fdh,0fah,012h,005h	; 46c3  ..'.*.7.. (.....
	defb 00dh,010h,028h,01dh,01ch,000h,0fah,01dh,012h,010h,000h,003h,022h,023h,039h,004h	; 46d3  ..(........."#9.
	defb 0e8h,0afh,0ebh,0e4h,017h,027h,004h,0e4h,0e8h,0afh,0ebh,0e4h,029h,001h,000h,033h	; 46e3  .....'......)..3
	defb 030h,011h,0fdh,0beh,003h,070h,000h,070h,005h,039h,0fdh,0b3h,0ebh,0d2h,0d3h,0d3h	; 46f3  0....p.p.9......
	defb 0d0h,0e8h,0b2h,070h,0e4h,0e8h,0afh,070h,0b0h,0beh,004h,070h,098h,099h,096h,0b1h	; 4703  ...p...p...p....
	defb 070h,070h,0b0h,03fh,0b0h,03fh,070h,070h,000h,070h,0beh,003h,010h,0b6h,010h,070h	; 4713  pp.?.?pp.p.....p
	defb 03fh,070h,007h,03fh,000h,070h,03fh,088h,0bfh,0b6h,086h,070h,0b5h,010h,000h,007h	; 4723  ?p.?.p?....p....
	defb 04fh,014h,002h,03fh,000h,010h,000h,010h,03fh,0beh,005h,070h,000h,070h,000h,03fh	; 4733  O..?....?..p.p.?
	defb 007h,03fh,004h,014h,013h,001h,002h,000h,010h,03fh,02fh,010h,000h,03fh,000h,070h	; 4743  .?.......?/..?.p
	defb 03fh,0b0h,003h,026h,021h,011h,017h,021h,017h,0afh,013h,007h,000h,02fh,03fh,010h	; 4753  ?..&!..!...../?.
	defb 0afh,010h,000h	; 4763

; ----------------------------------------------------------------------
; DATOS m_oeste_06: WEST 6: par 4, 332 metros. 39 filas de 21 casillas
;   0x4766..0x4a41  (731 bytes)
DATA_m_oeste_06:
	defb 03eh,03eh,0beh,003h,011h,04eh,011h,011h,03eh,011h,03eh,03eh,011h,04eh,03eh,011h	; 4766  >>...N..>.>>.N>.
	defb 0beh,004h,03eh,04eh,0afh,02fh,02fh,05fh,070h,05fh,02fh,000h,05fh,0afh,02fh,070h	; 4776  ..>N.//_p_/._./p
	defb 000h,05fh,000h,070h,0afh,070h,0b1h,070h,000h,070h,0afh,070h,0afh,0beh,003h,028h	; 4786  ._.p.p.p.p.p...(
	defb 058h,028h,058h,0beh,003h,028h,0b1h,00ch,0b2h,07eh,000h,0beh,009h,030h,070h,07ch	; 4796  X(X..(...~...0p|
	defb 00ch,07ch,073h,07ch,00ch,07ch,0afh,010h,07eh,068h,0beh,003h,018h,0beh,003h,068h	; 47a6  .|s|.|..~h.....h
	defb 018h,068h,00ch,003h,0d5h,0aah,0a7h,003h,073h,003h,07ch,00ch,06eh,010h,00eh,0b3h	; 47b6  .h......s.|.n...
	defb 070h,000h,003h,0a7h,0beh,003h,010h,0a6h,000h,0a6h,0a4h,073h,00ch,06eh,010h,0beh	; 47c6  p..........s.n..
	defb 003h,07eh,00eh,0beh,003h,070h,000h,0a9h,010h,00eh,0c6h,003h,010h,0a9h,010h,010h	; 47d6  .~...p..........
	defb 0a9h,073h,0c5h,06eh,0beh,004h,010h,07eh,0b0h,010h,00fh,0f3h,092h,058h,002h,010h	; 47e6  .s.n...~.....X..
	defb 00eh,003h,010h,0a7h,012h,000h,06eh,01eh,06eh,06eh,010h,07eh,0afh,001h,053h,020h	; 47f6  ......n.nn.~..S
	defb 087h,081h,0c3h,0cfh,0bfh,0b7h,0bfh,0bbh,00dh,010h,010h,070h,000h,070h,028h,070h	; 4806  ...........p.p(p
	defb 06eh,010h,07eh,000h,0bfh,0b7h,094h,030h,097h,030h,070h,060h,0afh,0bfh,0bbh,0c8h	; 4816  n.~....0.0p`....
	defb 0bfh,0b7h,070h,03fh,03fh,030h,058h,070h,01eh,010h,00eh,070h,000h,024h,082h,022h	; 4826  ..p??0Xp...p.$."
	defb 008h,031h,00bh,070h,070h,000h,070h,000h,010h,007h,068h,030h,058h,070h,06eh,010h	; 4836  .1.pp.p...h0Xpn.
	defb 000h,008h,068h,05ah,05bh,000h,0e1h,0c3h,0b1h,03fh,010h,0afh,018h,030h,028h,000h	; 4846  ..hZ[....?...0(.
	defb 06eh,000h,070h,011h,02ah,05bh,070h,0bfh,0b9h,0c8h,0b1h,003h,021h,015h,0afh,018h	; 4856  n.p.*[p.....!...
	defb 030h,028h,0afh,078h,009h,0beh,003h,070h,0b1h,03fh,03fh,000h,033h,012h,070h,070h	; 4866  0(.x...p.??.3.pp
	defb 000h,030h,030h,070h,0afh,076h,066h,016h,016h,007h,070h,000h,03fh,003h,021h,001h	; 4876  .00p.vf...p.?.!.
	defb 05dh,007h,000h,070h,000h,030h,030h,0b0h,050h,067h,058h,067h,060h,0afh,010h,000h	; 4886  ]..p.00.PgXg`...
	defb 025h,000h,04fh,017h,000h,070h,000h,018h,030h,058h,070h,03fh,000h,070h,010h,03fh	; 4896  %.O..p..0Xp?.p.?
	defb 000h,070h,000h,010h,022h,025h,006h,002h,02fh,03fh,000h,03fh,070h,018h,030h,049h	; 48a6  .p.."%../?.?p.0I
	defb 010h,000h,04fh,05fh,010h,000h,049h,000h,013h,035h,035h,025h,000h,03fh,007h,000h	; 48b6  ..O_..I..55%.?..
	defb 007h,000h,070h,068h,039h,02fh,000h,010h,000h,010h,000h,049h,03fh,02ch,014h,014h	; 48c6  ..ph9/.....I?,..
	defb 032h,023h,014h,015h,04fh,017h,04fh,070h,0b1h,010h,070h,010h,000h,070h,010h,070h	; 48d6  2#..O.Op..p..p.p
	defb 013h,012h,013h,031h,017h,033h,002h,05fh,007h,070h,070h,03fh,0afh,010h,070h,010h	; 48e6  ...1.3._.pp?..p.
	defb 0afh,02fh,04fh,02ch,012h,010h,02fh,000h,035h,010h,070h,017h,070h,000h,010h,016h	; 48f6  ./O,../.5.p.p...
	defb 000h,010h,070h,010h,000h,016h,03fh,007h,03fh,007h,010h,03fh,016h,014h,02dh,03fh	; 4906  ..p...?.?..?..-?
	defb 010h,000h,070h,05fh,016h,000h,010h,070h,02fh,000h,066h,013h,026h,002h,014h,031h	; 4916  ..p_...p/.f.&..1
	defb 021h,011h,002h,03fh,007h,010h,0afh,070h,0afh,02fh,0b0h,04fh,02ch,026h,012h,013h	; 4926  !..?...p./.O,&..
	defb 031h,000h,025h,017h,002h,017h,05fh,070h,0b1h,070h,04fh,070h,000h,010h,0afh,010h	; 4936  1.%..._p.pOp....
	defb 021h,021h,024h,023h,015h,012h,010h,070h,070h,000h,03fh,0afh,04fh,010h,04fh,000h	; 4946  !!$#...pp.?.O.O.
	defb 02fh,000h,004h,014h,025h,024h,024h,017h,021h,010h,007h,03fh,0afh,010h,017h,000h	; 4956  /...%$$.!..?....
	defb 010h,05fh,010h,000h,017h,000h,004h,02bh,007h,024h,000h,015h,032h,012h,004h,002h	; 4966  ._.....+.$..2...
	defb 070h,000h,05fh,017h,000h,05fh,070h,05fh,000h,067h,000h,017h,03fh,010h,033h,022h	; 4976  p._.._p_.g..?.3"
	defb 021h,013h,012h,0b1h,070h,0b0h,070h,070h,033h,0c6h,000h,02fh,010h,02ch,012h,013h	; 4986  !...p.pp3../.,..
	defb 022h,021h,002h,010h,010h,0b1h,020h,014h,000h,070h,055h,0e2h,007h,000h,02fh,000h	; 4996  "!.... ..pU.../.
	defb 010h,05fh,000h,034h,023h,013h,012h,070h,000h,03fh,000h,076h,022h,014h,070h,070h	; 49a6  ._.4#..p.?.v".pp
	defb 055h,060h,0b0h,02fh,070h,000h,015h,023h,04fh,03fh,000h,070h,010h,0afh,047h,013h	; 49b6  U`./p..#O?.p..G.
	defb 064h,070h,070h,0b4h,021h,000h,04fh,000h,070h,000h,02fh,000h,03fh,000h,076h,022h	; 49c6  dpp.!.O.p./.?.v"
	defb 064h,070h,0b3h,010h,000h,010h,010h,03fh,070h,03fh,070h,000h,010h,03fh,000h,037h	; 49d6  dp.....?p?p..?.7
	defb 013h,056h,010h,000h,098h,099h,096h,000h,02ch,031h,012h,010h,021h,000h,010h,070h	; 49e6  .V......,1..!..p
	defb 03fh,02fh,010h,000h,070h,076h,027h,007h,000h,0beh,003h,010h,0afh,02fh,013h,021h	; 49f6  ?/..pv'....../.!
	defb 033h,03fh,05fh,000h,010h,070h,02fh,03fh,070h,0afh,070h,000h,088h,089h,086h,070h	; 4a06  3?_..p/?p.p....p
	defb 000h,070h,013h,031h,012h,010h,0afh,02fh,070h,000h,010h,070h,000h,04fh,0afh,03fh	; 4a16  .p.1.../p..p.O.?
	defb 000h,0beh,004h,070h,003h,010h,010h,02fh,04fh,070h,000h,070h,000h,02fh,070h,070h	; 4a26  ...p.../Op.p./pp
	defb 010h,0afh,010h,0b0h,070h,000h,010h,012h,05fh,000h,013h	; 4a36  ....p..._..

; ----------------------------------------------------------------------
; DATOS m_oeste_05: WEST 5: par 5, 466 metros. 39 filas de 21 casillas
;   0x4a41..0x4d33  (754 bytes)
DATA_m_oeste_05:
	defb 03eh,03eh,04eh,001h,04eh,001h,03eh,04eh,0beh,004h,03eh,001h,04eh,03eh,04eh,001h	; 4a41  >>N.N.>N..>.N>N.
	defb 03eh,001h,03eh,04eh,0afh,070h,010h,000h,010h,070h,04fh,000h,070h,000h,03fh,010h	; 4a51  >.>N.p...pO.p.?.
	defb 070h,0afh,010h,070h,010h,000h,070h,070h,03fh,03fh,02fh,04fh,05fh,000h,010h,03fh	; 4a61  p..p..pp??/O_..?
	defb 070h,000h,010h,02fh,000h,05dh,02bh,02fh,000h,02fh,000h,03fh,070h,007h,010h,03fh	; 4a71  p../.]+/./.?p..?
	defb 010h,04fh,04fh,02fh,010h,070h,000h,02fh,048h,000h,069h,0a9h,000h,02dh,05bh,000h	; 4a81  .OO/.p./H.i..-[.
	defb 010h,000h,017h,010h,010h,05fh,013h,012h,070h,02fh,070h,05dh,05ah,023h,000h,020h	; 4a91  ....._..p/p]Z#.
	defb 0e7h,0f3h,05dh,05bh,000h,05fh,000h,0beh,003h,010h,000h,02ch,05dh,070h,000h,006h	; 4aa1  ..][._.....,]p..
	defb 03bh,03ch,06ch,000h,030h,030h,0d1h,0afh,049h,070h,070h,010h,05fh,010h,070h,070h	; 4ab1  .<l.00..Ipp._.pp
	defb 000h,070h,0bfh,0b7h,053h,067h,017h,053h,0bfh,0b6h,024h,025h,022h,000h,07ah,022h	; 4ac1  .p..Sg.S..$%".z"
	defb 000h,070h,02fh,038h,05fh,000h,070h,070h,076h,0e2h,054h,070h,070h,025h,0e2h,007h	; 4ad1  .p/8_.ppv.Tpp%..
	defb 070h,07ah,05ah,023h,030h,070h,000h,05dh,023h,0beh,003h,070h,0bfh,0b7h,053h,024h	; 4ae1  pzZ#0p.]#..p..S$
	defb 000h,0beh,003h,070h,055h,060h,000h,0c3h,05ah,066h,064h,070h,000h,064h,06bh,006h	; 4af1  ...pU`..Zfdp.dk.
	defb 016h,016h,0e2h,054h,070h,070h,065h,026h,064h,070h,000h,070h,0bfh,0b9h,000h,003h	; 4b01  ...Tppe&dp.p....
	defb 002h,0afh,039h,0bfh,0b7h,053h,017h,067h,024h,000h,070h,015h,022h,057h,022h,026h	; 4b11  ..9..S.g$.p."W"&
	defb 010h,070h,0b0h,010h,03fh,0afh,0e1h,024h,0afh,070h,065h,026h,013h,07fh,000h,047h	; 4b21  .p..?..$.pe&...G
	defb 057h,077h,04fh,03fh,03fh,013h,02dh,010h,048h,0afh,04fh,070h,03fh,065h,013h,068h	; 4b31  WwO??.-.H.Op?e.h
	defb 048h,006h,03fh,000h,070h,000h,013h,021h,012h,010h,000h,010h,035h,0afh,010h,070h	; 4b41  H.?.p..!....5..p
	defb 010h,003h,077h,0beh,004h,010h,03fh,070h,000h,013h,026h,012h,010h,03fh,003h,000h	; 4b51  ..w...?p..&..?..
	defb 016h,000h,02fh,070h,05fh,033h,0bfh,0b6h,0beh,003h,02fh,010h,007h,000h,03fh,007h	; 4b61  ../p_3..../...?.
	defb 014h,012h,010h,007h,013h,017h,06dh,020h,0beh,003h,070h,025h,0d1h,000h,016h,000h	; 4b71  ......m ..p%....
	defb 013h,005h,03fh,003h,015h,013h,012h,021h,015h,05fh,06ah,023h,07fh,007h,014h,070h	; 4b81  ..?....!._j#...p
	defb 070h,0afh,016h,000h,013h,023h,015h,001h,012h,021h,015h,023h,012h,070h,0afh,060h	; 4b91  p....#...!.#.p.`
	defb 076h,033h,070h,000h,033h,0bfh,0b6h,0afh,010h,026h,015h,023h,021h,000h,034h,023h	; 4ba1  v3p.3....&.#!.4#
	defb 002h,03fh,0afh,010h,006h,003h,000h,070h,055h,0e2h,007h,000h,02fh,014h,021h,010h	; 4bb1  .?.....pU.../.!.
	defb 033h,026h,032h,000h,023h,012h,017h,025h,07fh,053h,024h,01bh,06bh,01bh,055h,060h	; 4bc1  3&2.#..%.S$.k.U`
	defb 017h,000h,02ch,031h,00eh,05dh,000h,05ch,032h,023h,02dh,067h,000h,050h,054h,070h	; 4bd1  ..,1.].\2#-g.PTp
	defb 0beh,003h,034h,070h,000h,017h,03fh,000h,027h,068h,079h,017h,070h,02ch,012h,000h	; 4be1  ..4p..?.'hy.p,..
	defb 070h,0c4h,000h,070h,000h,05fh,02fh,02fh,015h,010h,000h,010h,000h,050h,005h,050h	; 4bf1  p..p._//.....P.P
	defb 075h,05bh,070h,02fh,070h,000h,0bfh,0b9h,000h,070h,070h,000h,070h,065h,022h,077h	; 4c01  u[p/p....pp.pe"w
	defb 000h,02fh,008h,035h,014h,059h,05ah,05bh,070h,000h,070h,0afh,011h,064h,000h,04fh	; 4c11  ./.5.YZ[p.p..d.O
	defb 070h,003h,046h,0b0h,070h,014h,079h,0b1h,07eh,07eh,070h,000h,037h,022h,014h,010h	; 4c21  p.F.p.y.~~p.7"..
	defb 0b3h,078h,079h,07eh,0b1h,046h,010h,070h,000h,070h,037h,033h,02fh,000h,059h,0bfh	; 4c31  .xy~.F.p.p73/.Y.
	defb 0b6h,070h,000h,07eh,07eh,000h,046h,070h,07eh,000h,07eh,000h,01eh,0afh,070h,070h	; 4c41  .p.~~.Fp~.~...pp
	defb 0b0h,010h,0e2h,077h,000h,010h,010h,07eh,056h,00eh,046h,07eh,010h,056h,0b0h,070h	; 4c51  ...w...~V.F~.V.p
	defb 000h,020h,064h,000h,02fh,055h,053h,0bfh,0b6h,06eh,06eh,010h,010h,046h,000h,046h	; 4c61  . d./US..nn..F.F
	defb 010h,06eh,070h,000h,07eh,070h,07eh,006h,022h,064h,000h,03fh,055h,0e2h,007h,000h	; 4c71  .np.~p~."d.?U...
	defb 01eh,042h,005h,056h,056h,010h,07eh,070h,000h,010h,00eh,010h,000h,047h,013h,064h	; 4c81  .B.VV.~p.....G.d
	defb 010h,000h,055h,053h,0bfh,0b6h,000h,052h,053h,06eh,01eh,06eh,010h,070h,070h,051h	; 4c91  ..US...RSn.n.ppQ
	defb 043h,06eh,070h,070h,006h,033h,02fh,0afh,055h,0d1h,070h,06eh,06eh,0b0h,06eh,000h	; 4ca1  Cnpp.3/.U.pnn.n.
	defb 070h,003h,000h,070h,000h,070h,070h,0b7h,070h,0afh,070h,03fh,000h,010h,04fh,03fh	; 4cb1  p..p.pp.p.p?..O?
	defb 070h,000h,020h,064h,0b5h,070h,000h,070h,070h,010h,013h,02dh,013h,002h,070h,000h	; 4cc1  p. d.p.pp..-..p.
	defb 076h,022h,064h,000h,065h,021h,0b1h,070h,000h,070h,000h,02fh,010h,070h,013h,000h	; 4cd1  v"d.e!.p.p./.p..
	defb 03fh,03fh,070h,047h,013h,056h,013h,046h,0b4h,070h,000h,010h,04fh,003h,023h,021h	; 4ce1  ??pG.V.F.p..O.#!
	defb 002h,070h,000h,006h,057h,077h,000h,098h,099h,096h,0b0h,03fh,070h,000h,02fh,003h	; 4cf1  .p..Ww.....?p./.
	defb 016h,010h,000h,010h,070h,03fh,070h,0b0h,0beh,003h,010h,0b0h,010h,070h,0afh,010h	; 4d01  ....p?p......p..
	defb 034h,034h,023h,02dh,04fh,010h,03fh,03fh,0afh,088h,089h,086h,070h,000h,03fh,02fh	; 4d11  44#-O.??....p.?/
	defb 070h,070h,000h,013h,032h,011h,0afh,010h,02fh,013h,012h,03fh,0b1h,070h,000h,010h	; 4d21  pp..2.../..?.p..
	defb 03fh,000h	; 4d31

; ----------------------------------------------------------------------
; DATOS m_oeste_04: WEST 4: par 3, 193 metros. 27 filas de 21 casillas
;   0x4d33..0x4ef9  (454 bytes)
DATA_m_oeste_04:
	defb 03eh,03eh,011h,03eh,04eh,011h,03eh,04eh,0beh,003h,03eh,011h,0beh,007h,03eh,011h	; 4d33  >>.>N.>N..>...>.
	defb 03eh,0afh,02fh,000h,070h,02fh,0b2h,02fh,0b4h,02fh,0b0h,070h,0afh,070h,05dh,018h	; 4d43  >./.p/././.p.p].
	defb 009h,0b1h,070h,000h,05dh,05ah,009h,0afh,070h,000h,028h,070h,000h,048h,070h,05dh	; 4d53  ..p.]Z..p.(p.Hp]
	defb 010h,070h,0afh,006h,066h,077h,000h,02dh,05ah,071h,009h,000h,070h,028h,030h,070h	; 4d63  .p..fw.-Zq..p(0p
	defb 000h,035h,000h,034h,04dh,04bh,000h,0bfh,0b7h,053h,017h,053h,007h,0afh,078h,071h	; 4d73  .5.4MK...S.S..xq
	defb 009h,070h,030h,018h,058h,000h,0c5h,000h,020h,020h,005h,006h,0e2h,054h,000h,055h	; 4d83  .p0.X...  ...T.U
	defb 053h,016h,007h,070h,070h,060h,070h,04bh,000h,030h,028h,0bfh,0b8h,000h,083h,023h	; 4d93  S..pp`pK.0(....#
	defb 037h,050h,054h,070h,070h,03fh,055h,017h,053h,0c6h,070h,010h,000h,0e3h,061h,018h	; 4da3  7PTpp?U.S.p...a.
	defb 030h,028h,000h,097h,065h,053h,020h,056h,014h,070h,010h,070h,070h,055h,0e2h,07fh	; 4db3  0(..eS V.p.ppU..
	defb 079h,070h,081h,0d1h,0bfh,0b4h,018h,030h,070h,060h,0e2h,013h,017h,057h,022h,014h	; 4dc3  yp.....0p`...W".
	defb 05fh,04fh,070h,070h,055h,060h,000h,06dh,000h,081h,004h,061h,04bh,0c5h,0d1h,080h	; 4dd3  _OppU`.m...aK...
	defb 0f0h,0d3h,0bfh,0b4h,047h,033h,000h,010h,000h,070h,070h,0afh,010h,0afh,081h,0d1h	; 4de3  ....G3...pp.....
	defb 0e1h,004h,080h,071h,0f4h,0f7h,0f6h,061h,011h,014h,02fh,0beh,003h,070h,033h,0bfh	; 4df3  ...q...a../..p3.
	defb 0b6h,07dh,0b0h,081h,083h,080h,000h,002h,027h,07ah,012h,030h,047h,013h,056h,064h	; 4e03  .}......'z.0G.Vd
	defb 070h,070h,055h,0d1h,070h,0afh,071h,070h,0b0h,073h,0d7h,010h,06fh,051h,060h,017h	; 4e13  ppU.p.qp.s..oQ`.
	defb 057h,022h,056h,014h,0afh,070h,000h,071h,004h,004h,070h,0b0h,004h,04eh,010h,039h	; 4e23  W"V..p.q..p..N.9
	defb 0d1h,0d1h,0bfh,0b4h,037h,057h,022h,064h,000h,070h,071h,011h,034h,045h,011h,082h	; 4e33  ....7W"d.pq.4E..
	defb 070h,000h,081h,0d1h,09bh,08ch,080h,081h,004h,011h,000h,047h,033h,0afh,004h,051h	; 4e43  p..........G3..Q
	defb 058h,070h,050h,0e1h,011h,070h,071h,003h,006h,004h,000h,071h,0f1h,023h,063h,000h	; 4e53  XpP..pq....q.#c.
	defb 020h,010h,070h,044h,028h,030h,070h,028h,022h,050h,004h,0f3h,0f7h,0e0h,0f4h,070h	; 4e63   .pD(0p("P.....p
	defb 0f0h,0f2h,013h,063h,000h,076h,077h,070h,000h,030h,018h,000h,030h,058h,000h,058h	; 4e73  ...c.vwp.0..0X.X
	defb 0e3h,044h,022h,045h,011h,0f3h,0f7h,047h,0b2h,028h,018h,01dh,000h,068h,030h,000h	; 4e83  .D"E...G.(...h0.
	defb 010h,050h,070h,000h,016h,050h,043h,044h,016h,0b1h,070h,030h,000h,010h,0afh,018h	; 4e93  .Pp..PCD..p0....
	defb 028h,00dh,000h,070h,070h,016h,098h,099h,096h,0b2h,070h,068h,01dh,07dh,07eh,070h	; 4ea3  (..pp.....ph.}~p
	defb 070h,030h,070h,0b1h,0beh,003h,010h,0b3h,06dh,010h,070h,010h,07eh,070h,018h,070h	; 4eb3  p0p.....m.p.~p.p
	defb 0b1h,088h,089h,086h,0b2h,07eh,010h,00dh,070h,06eh,010h,0bch,010h,07dh,01dh,000h	; 4ec3  .....~..pn...}..
	defb 07eh,06eh,0bch,06eh,06dh,010h,070h,010h,07eh,0b0h,01dh,0b8h,07eh,010h,00dh,070h	; 4ed3  ~n.nm.p.~...~..p
	defb 06eh,010h,07eh,000h,070h,010h,0b7h,07eh,010h,00dh,000h,00eh,000h,06eh,010h,07eh	; 4ee3  n.~.p..~.....n.~
	defb 070h,00dh,0b6h,07eh,010h,06eh	; 4ef3

; ----------------------------------------------------------------------
; DATOS m_oeste_03: WEST 3: par 4, 330 metros. 39 filas de 21 casillas
;   0x4ef9..0x518a  (657 bytes)
DATA_m_oeste_03:
	defb 03eh,040h,050h,04eh,03eh,03eh,050h,03eh,03eh,04eh,03eh,04eh,03eh,04eh,03eh,04eh	; 4ef9  >@PN>>P>>N>N>N>N
	defb 04eh,040h,050h,03eh,016h,07eh,010h,01eh,00eh,070h,000h,01eh,0afh,0beh,004h,070h	; 4f09  N@P>.~...p.....p
	defb 0b0h,00eh,010h,01eh,028h,030h,010h,06eh,00eh,010h,0b2h,0beh,005h,070h,000h,00eh	; 4f19  ....(0.n.....p..
	defb 010h,06eh,058h,030h,018h,06eh,07eh,010h,06eh,070h,070h,078h,009h,000h,070h,000h	; 4f29  .nX0.n~.nppx..p.
	defb 070h,000h,070h,000h,010h,01eh,028h,030h,018h,002h,0afh,06eh,0afh,078h,065h,070h	; 4f39  p.p...(0...n.xep
	defb 000h,070h,0b0h,070h,000h,046h,070h,030h,018h,075h,0a6h,07eh,010h,070h,000h,008h	; 4f49  .p.p.Fp0.u.~.p..
	defb 051h,014h,009h,084h,02dh,05ah,05bh,0afh,028h,030h,000h,0a5h,002h,0d1h,025h,010h	; 4f59  Q...-Z[.(0....%.
	defb 06eh,070h,05dh,063h,029h,04dh,045h,0bfh,0b6h,02dh,05ah,02bh,000h,070h,030h,068h	; 4f69  np]c)ME..-Z+.p0h
	defb 002h,019h,0a6h,025h,0ceh,06eh,006h,007h,02dh,06bh,000h,0c1h,020h,020h,070h,008h	; 4f79  ...%.n..-k..  p.
	defb 018h,009h,070h,030h,0cah,0a6h,000h,025h,0ceh,0f1h,000h,050h,053h,077h,000h,070h	; 4f89  ..p0...%...PSw.p
	defb 0f5h,0e0h,030h,000h,050h,031h,070h,000h,030h,092h,0d6h,000h,02ah,0e7h,025h,070h	; 4f99  ..0.P1p.0...*.%p
	defb 000h,055h,053h,007h,070h,000h,0f5h,022h,07ah,033h,059h,079h,000h,018h,030h,072h	; 4fa9  .US.p.."z3Yy..0r
	defb 0a1h,00fh,017h,010h,070h,020h,064h,055h,053h,016h,007h,0afh,022h,031h,05bh,000h	; 4fb9  ....p dUS..."1[.
	defb 070h,000h,068h,028h,0bfh,0bfh,000h,02eh,034h,000h,049h,022h,064h,055h,017h,053h	; 4fc9  p.h(....4.I"dU.S
	defb 007h,000h,025h,05ah,05bh,0b0h,058h,030h,0cfh,000h,035h,02eh,03fh,010h,047h,033h	; 4fd9  ..%Z[.X0..5.?.G3
	defb 070h,070h,030h,070h,000h,017h,05bh,0b0h,028h,030h,01ah,0d1h,0afh,010h,010h,02fh	; 4fe9  pp0p..[.(0...../
	defb 0bfh,0b7h,003h,070h,065h,022h,048h,000h,06ah,05bh,0afh,058h,030h,06dh,0a6h,0afh	; 4ff9  ...pe"H.j[.X0m..
	defb 025h,0ceh,02fh,000h,0e1h,024h,000h,003h,046h,010h,0b0h,070h,028h,030h,01ah,0d1h	; 5009  %./..$..F..p(0..
	defb 0afh,025h,0ceh,0f1h,000h,039h,000h,070h,070h,0afh,05fh,03fh,0afh,070h,030h,0a2h	; 5019  .%...9.pp._?.p0.
	defb 0a6h,0afh,025h,0ceh,0f1h,023h,03fh,039h,000h,070h,000h,033h,007h,049h,010h,0b0h	; 5029  ..%..#?9.p.3.I..
	defb 018h,092h,0d6h,0afh,02ah,0e7h,025h,0ach,010h,070h,0afh,070h,025h,060h,049h,02fh	; 5039  ....*.%..p.p%`I/
	defb 0b0h,028h,030h,007h,0b3h,02fh,070h,000h,070h,0b1h,03fh,070h,0afh,030h,018h,007h	; 5049  .(0../p.p.?p.0..
	defb 0afh,03ah,017h,010h,0bfh,0bch,03fh,070h,000h,070h,000h,015h,010h,04fh,010h,070h	; 5059  .:....?p.p...O.p
	defb 0afh,018h,028h,072h,0a1h,000h,035h,014h,023h,016h,010h,066h,000h,070h,03fh,003h	; 5069  ..(r..5.#..f.p?.
	defb 061h,010h,02fh,070h,000h,070h,028h,030h,000h,070h,0b2h,02fh,029h,0afh,010h,033h	; 5079  a./p.p(0.p./)..3
	defb 0a0h,05fh,000h,070h,070h,058h,030h,018h,002h,0d1h,0b3h,010h,000h,03fh,010h,06ah	; 5089  ._.ppX0......?.j
	defb 0e2h,016h,066h,007h,000h,030h,018h,075h,0a6h,0afh,025h,0e4h,016h,006h,070h,05fh	; 5099  ..f..0.u..%...p_
	defb 000h,0beh,003h,010h,025h,067h,017h,060h,058h,018h,002h,0d1h,0afh,025h,0ceh,0f1h	; 50a9  ....%g.`X....%..
	defb 023h,0ach,070h,076h,003h,02fh,02fh,05fh,070h,070h,015h,010h,030h,000h,0a6h,0afh	; 50b9  #.pv.//_pp..0...
	defb 025h,0ceh,0f1h,023h,0ach,000h,017h,050h,024h,0b1h,015h,022h,060h,018h,028h,0d6h	; 50c9  %..#...P$.."`.(.
	defb 000h,025h,0ceh,0f1h,023h,0ach,0afh,017h,0b2h,065h,013h,046h,017h,028h,030h,007h	; 50d9  .%..#....e.F.(0.
	defb 000h,02ah,0e7h,025h,0ach,0b4h,070h,015h,022h,007h,070h,028h,030h,06dh,0d1h,0b9h	; 50e9  .*.%..p.".p(0m..
	defb 070h,003h,036h,070h,058h,030h,01ah,0d1h,000h,025h,0e4h,016h,006h,0b1h,070h,020h	; 50f9  p.6pX0...%....p
	defb 04fh,056h,03fh,010h,000h,028h,030h,06dh,0a6h,000h,025h,0ceh,0f1h,023h,0ach,0b1h	; 5109  OV?..(0m..%..#..
	defb 070h,076h,011h,027h,011h,007h,070h,030h,01ah,0d1h,000h,025h,0ceh,0f1h,023h,0ach	; 5119  pv.'..p0...%..#.
	defb 0b2h,070h,000h,02fh,070h,05fh,058h,000h,06dh,0a6h,0afh,02ah,0e7h,025h,0ach,0b3h	; 5129  .p./p_X.m..*.%..
	defb 070h,0afh,070h,070h,030h,002h,0d1h,0bah,070h,098h,099h,0e6h,000h,0a2h,0a6h,0b1h	; 5139  p.pp0...p.......
	defb 03ah,017h,010h,0bfh,0bch,0b3h,070h,0beh,003h,010h,028h,0bfh,0bah,0d6h,0b1h,035h	; 5149  :.....p...(....5
	defb 02eh,034h,006h,0bfh,0bch,0b3h,088h,0bfh,0b6h,0f6h,030h,070h,072h,0a1h,0b1h,035h	; 5159  .4........0pr..5
	defb 014h,023h,016h,0b3h,03fh,010h,04fh,068h,000h,028h,005h,0d6h,0b9h,070h,010h,05fh	; 5169  .#..?.Oh.(...p._
	defb 010h,04fh,000h,030h,070h,0c8h,0b9h,070h,02fh,070h,05fh,010h,070h,018h,058h,0b9h	; 5179  .O.0p..p/p_.p.X.
	defb 000h	; 5189

; ----------------------------------------------------------------------
; DATOS m_oeste_02: WEST 2: par 4, 324 metros. 39 filas de 21 casillas
;   0x518a..0x5365  (475 bytes)
DATA_m_oeste_02:
	defb 03eh,03eh,04eh,03eh,040h,04eh,03eh,026h,084h,0beh,004h,09ah,095h,096h,0a5h,0beh	; 518a  >>N>@N>&........
	defb 005h,00fh,0afh,070h,000h,010h,00eh,07eh,018h,0bfh,0bah,0d6h,0b0h,00fh,017h,010h	; 519a  ...p...~........
	defb 0bfh,0bch,0b1h,070h,0b0h,01eh,010h,010h,070h,028h,072h,0a1h,0b0h,014h,023h,016h	; 51aa  ...p....p(r...#.
	defb 0b1h,070h,008h,068h,009h,070h,06eh,06eh,070h,030h,028h,0bfh,0bfh,0b8h,070h,005h	; 51ba  .p.h.pnnp0(...p.
	defb 060h,000h,070h,0afh,018h,030h,0b9h,078h,015h,004h,009h,070h,0afh,070h,030h,0bfh	; 51ca  `.p..0.x...p.p0.
	defb 0bah,0d6h,0afh,03ah,017h,010h,0bfh,0bch,0b2h,078h,015h,070h,095h,000h,070h,070h	; 51da  ...:.....x.p..pp
	defb 030h,028h,072h,0a1h,000h,035h,014h,023h,016h,0b0h,07ah,05bh,070h,078h,079h,0e5h	; 51ea  0(r..5.#..z[pxy.
	defb 070h,070h,000h,068h,030h,028h,0bfh,0bfh,0b5h,007h,05bh,044h,035h,032h,070h,039h	; 51fa  pp.h0(....[D52p9
	defb 000h,070h,00eh,018h,030h,0b8h,010h,020h,020h,095h,0f0h,000h,070h,010h,000h,030h	; 520a  .p..0..  ...p..0
	defb 0b8h,024h,0bfh,0bch,0bfh,0b4h,095h,0bfh,0b9h,03fh,07eh,06eh,070h,030h,0b6h,0c5h	; 521a  .$.......?~np0..
	defb 000h,070h,0bfh,0afh,0a1h,0afh,010h,010h,000h,070h,030h,0b6h,0bfh,0b8h,006h,016h	; 522a  .p.......p0.....
	defb 053h,053h,007h,070h,051h,06eh,03fh,070h,030h,0b7h,050h,017h,054h,06ah,060h,070h	; 523a  SS.pQn?p0.P.Tj`p
	defb 010h,000h,010h,04fh,018h,0b6h,070h,0b0h,010h,000h,070h,01eh,07eh,02fh,010h,01dh	; 524a  ...O..p...p.~/..
	defb 0b6h,070h,0afh,03fh,05fh,000h,038h,070h,010h,070h,032h,010h,0cfh,0b7h,070h,010h	; 525a  .p.?_.8p.p2...p.
	defb 070h,000h,035h,070h,06eh,070h,010h,00fh,0d1h,000h,025h,0e4h,016h,006h,0b2h,03fh	; 526a  p.5pnp....%....?
	defb 05fh,070h,0afh,070h,000h,01dh,0bfh,0b7h,0a6h,000h,025h,0ceh,0f1h,023h,0ach,0b0h	; 527a  _p.p......%..#..
	defb 039h,000h,010h,070h,070h,000h,0c5h,039h,000h,010h,0b0h,02ah,0e7h,025h,0ach,0b1h	; 528a  9..pp..9...*.%..
	defb 039h,000h,010h,000h,03fh,000h,0bfh,0b8h,039h,07eh,010h,0bah,010h,070h,010h,0afh	; 529a  9...?...9~...p..
	defb 070h,010h,010h,0bah,05fh,070h,05fh,0afh,00eh,06eh,010h,0b8h,016h,000h,070h,03fh	; 52aa  p..._p_..n....p?
	defb 070h,000h,016h,010h,070h,010h,0b8h,016h,0afh,010h,070h,000h,016h,06eh,070h,010h	; 52ba  p...p.....p..np.
	defb 0bah,03fh,02fh,04fh,0afh,070h,070h,010h,0b8h,07eh,000h,010h,000h,010h,000h,070h	; 52ca  .?/O.pp..~.....p
	defb 00eh,070h,010h,0b8h,010h,000h,010h,070h,010h,0afh,010h,070h,010h,0b8h,079h,000h	; 52da  .p.....p...p..y.
	defb 010h,070h,010h,000h,067h,06eh,00eh,010h,0b8h,017h,000h,010h,000h,010h,000h,017h	; 52ea  .p..gn..........
	defb 070h,010h,010h,0b8h,070h,000h,010h,070h,010h,0afh,070h,06eh,010h,0b8h,070h,020h	; 52fa  p...p..p..pn..p
	defb 079h,026h,079h,010h,000h,070h,000h,010h,0b8h,070h,076h,027h,057h,027h,007h,070h	; 530a  y&y..p...pv'W'.p
	defb 058h,000h,010h,0bdh,0afh,030h,028h,010h,0cfh,0b7h,070h,0b2h,058h,018h,030h,00fh	; 531a  X....0(...p.X.0.
	defb 0d1h,0b8h,070h,0b1h,030h,070h,01ah,0a6h,0afh,025h,0e4h,016h,006h,0b2h,07ch,070h	; 532a  ..p.0p...%....|p
	defb 0e8h,099h,0e6h,070h,030h,0cah,0a6h,0afh,025h,0ceh,0f1h,023h,0ach,0b2h,012h,000h	; 533a  ...p0...%..#....
	defb 0beh,003h,010h,070h,030h,0b1h,02ah,0e7h,025h,0ach,0b3h,06eh,07ch,088h,0f9h,086h	; 534a  ...p0.*.%..n|...
	defb 000h,030h,0bch,012h,0beh,003h,070h,000h,030h,0bah,000h	; 535a  .0....p.0..

; ----------------------------------------------------------------------
; DATOS m_oeste_01: WEST 1: par 5, 432 metros. 39 filas de 21 casillas
;   0x5365..0x561a  (693 bytes)
DATA_m_oeste_01:
	defb 03eh,03eh,042h,03eh,04eh,04eh,03eh,084h,0beh,003h,09ah,095h,096h,0a5h,0beh,007h	; 5365  >>B>NN>.........
	defb 00fh,07ch,000h,012h,0b1h,0cah,0d6h,0b9h,012h,07ch,0fah,05dh,02ah,00bh,0afh,072h	; 5375  .|.......|.]*..r
	defb 0a1h,000h,03ah,017h,010h,0bfh,0bch,0b3h,06eh,012h,094h,05dh,0cfh,0c3h,000h,070h	; 5385  ..:.....n..]...p
	defb 000h,005h,0a1h,035h,02eh,034h,006h,0bfh,0bch,0b3h,06eh,000h,034h,0a0h,08ah,000h	; 5395  ...5.4....n.4...
	defb 049h,0afh,005h,000h,035h,02eh,034h,006h,0bfh,0bch,0b4h,0c1h,020h,020h,000h,034h	; 53a5  I...5.4.....  .4
	defb 0b2h,035h,01bh,034h,006h,0bfh,0bch,0b0h,070h,000h,070h,0f5h,0e0h,030h,0b1h,0bfh	; 53b5  .5.4....p.p..0..
	defb 0bah,0b1h,02eh,034h,006h,0bfh,0bch,0afh,070h,006h,016h,007h,0f5h,022h,000h,0c4h	; 53c5  ...4....p...."..
	defb 000h,07ch,0cah,0d6h,0b0h,035h,02eh,034h,006h,0bfh,0bch,0afh,070h,003h,053h,007h	; 53d5  .|...5.4....p.S.
	defb 070h,0bfh,0b7h,0dfh,007h,012h,070h,05ah,0a1h,0b0h,035h,014h,023h,016h,0afh,076h	; 53e5  p.....pZ..5.#..v
	defb 022h,031h,053h,016h,0e2h,017h,053h,069h,000h,030h,075h,0e9h,08ch,0e9h,0a1h,00fh	; 53f5  "1S...Si.0u.....
	defb 017h,010h,0bfh,0bch,0afh,037h,013h,031h,067h,06bh,070h,06ah,060h,070h,068h,058h	; 5405  .....7.1gkpj`phX
	defb 04dh,030h,050h,0bfh,0bfh,000h,02eh,034h,006h,0afh,04fh,076h,022h,064h,010h,000h	; 5415  M0P....4..Ov"d..
	defb 010h,000h,070h,049h,030h,070h,030h,010h,0cfh,000h,035h,02eh,034h,03fh,03fh,010h	; 5425  ..pI0p0...5.4??.
	defb 000h,047h,013h,04bh,03fh,02fh,033h,0bfh,0b6h,049h,018h,058h,030h,00fh,0d1h,0afh	; 5435  .G.K?/3..I.X0...
	defb 035h,014h,021h,002h,02fh,03fh,000h,076h,022h,010h,000h,06ah,0e2h,077h,000h,030h	; 5445  5.!./?.v"..j.w.0
	defb 018h,070h,0b2h,032h,000h,03fh,010h,03fh,000h,07eh,078h,070h,010h,025h,053h,0bfh	; 5455  .p.2.?.?.~xp.%S.
	defb 0b6h,018h,000h,05ah,0a1h,0b1h,02ch,011h,002h,010h,010h,000h,039h,0afh,02fh,04fh	; 5465  ...Z..,.....9./O
	defb 025h,0d1h,070h,016h,030h,005h,0d6h,0b0h,03fh,013h,023h,012h,027h,009h,000h,020h	; 5475  %.p.0...?.#.'..
	defb 014h,000h,010h,070h,033h,0c6h,016h,050h,028h,0c8h,0afh,03ah,015h,021h,033h,02dh	; 5485  ...p3..P(..:.!3-
	defb 050h,060h,000h,006h,022h,064h,02fh,070h,055h,0e2h,007h,035h,030h,0b0h,035h,034h	; 5495  P`.."d/pU..50.54
	defb 033h,05dh,000h,020h,030h,009h,070h,051h,013h,056h,014h,070h,025h,060h,000h,018h	; 54a5  3]. 0.pQ.V.p%`..
	defb 0bfh,0bah,0d6h,0afh,033h,02dh,076h,066h,07fh,059h,071h,009h,01eh,07fh,057h,033h	; 54b5  ....3-vf.Yq...W3
	defb 000h,070h,0afh,008h,009h,072h,0a1h,000h,05dh,006h,053h,017h,053h,0bfh,0b6h,008h	; 54c5  .p...r..].S.S...
	defb 071h,065h,060h,0afh,070h,0afh,005h,065h,060h,000h,0bfh,0bfh,000h,070h,050h,024h	; 54d5  qe`.p..e`....pP$
	defb 070h,025h,0e2h,016h,07fh,015h,010h,017h,0afh,070h,000h,06fh,035h,0b5h,070h,055h	; 54e5  p%.......p.o5.pU
	defb 017h,053h,0ceh,009h,0a0h,003h,0b0h,017h,020h,010h,000h,0cfh,0afh,020h,014h,0afh	; 54f5  .S...... .... ..
	defb 070h,070h,055h,0e2h,016h,0e2h,024h,000h,015h,010h,070h,078h,079h,002h,0d1h,0afh	; 5505  ppU...$...pxy...
	defb 076h,022h,056h,064h,0b0h,055h,017h,024h,070h,065h,022h,077h,070h,028h,0bfh,0bah	; 5515  v"Vd.U.$pe"wp(..
	defb 0a6h,0b0h,03fh,047h,057h,022h,026h,064h,0beh,005h,070h,003h,046h,000h,028h,030h	; 5525  ..?GW"&d..p.F.(0
	defb 0bfh,0bah,0a1h,000h,025h,070h,010h,070h,070h,037h,057h,022h,026h,014h,070h,0b1h	; 5535  ....%p.pp7W"&.p.
	defb 028h,030h,018h,000h,070h,025h,0ceh,070h,02fh,04fh,070h,04fh,000h,047h,027h,022h	; 5545  (0..p%.p/OpO.G'"
	defb 014h,070h,070h,000h,070h,030h,068h,000h,002h,0d1h,02ah,0e7h,000h,03fh,007h,000h	; 5555  .pp.p0h...*..?..
	defb 010h,03fh,070h,070h,037h,033h,0b0h,070h,030h,070h,075h,0a6h,0b0h,03fh,003h,015h	; 5565  .?pp73.p0pu..?..
	defb 03fh,010h,007h,070h,000h,070h,000h,070h,070h,0afh,030h,002h,0d1h,0b1h,021h,022h	; 5575  ?..p.p.pp.0...!"
	defb 012h,013h,021h,005h,0afh,0bfh,0b7h,003h,070h,070h,000h,028h,0a2h,0a6h,0afh,025h	; 5585  ..!.....pp.(...%
	defb 0e4h,016h,010h,000h,012h,013h,032h,010h,070h,006h,0e2h,024h,070h,070h,000h,030h	; 5595  ......2.p..$pp.0
	defb 0b0h,025h,0ceh,0f1h,08fh,00eh,022h,033h,002h,05ch,05dh,076h,053h,054h,070h,070h	; 55a5  .%...."3.\]vSTpp
	defb 015h,010h,018h,0cfh,000h,025h,0ceh,0f1h,08fh,0afh,010h,035h,010h,0afh,070h,002h	; 55b5  .....%.....5..p.
	defb 056h,056h,026h,022h,077h,002h,0d1h,025h,0ceh,0f1h,023h,0afh,03fh,02ch,05bh,02dh	; 55c5  VV&"w..%..#.?,[-
	defb 0afh,006h,0beh,004h,027h,036h,075h,0a6h,000h,02ah,0e7h,025h,0ach,0afh,010h,0afh	; 55d5  ....'6u..*.%....
	defb 070h,000h,0e8h,0e9h,0e6h,0afh,070h,0cah,0d1h,0b5h,02fh,0b1h,0beh,003h,010h,0b0h	; 55e5  p.....p.../.....
	defb 0cfh,0afh,025h,0e4h,016h,006h,0b0h,03fh,0afh,070h,000h,0f8h,0f9h,0f6h,000h,070h	; 55f5  ..%....?.p.....p
	defb 002h,0d1h,000h,025h,0ceh,0f1h,023h,0ach,0b0h,010h,0b5h,0bfh,0bah,0a6h,0afh,0ceh	; 5605  ...%..#.........
	defb 0f1h,023h,0ach,0b0h,000h	; 5615

; ----------------------------------------------------------------------
; DATOS resto_b07_1: Restos: lo que habia en la memoria al preparar la ROM.
;   Nada los lee. Un trozo de un hoyo
;   0x561a..0x5700  (230 bytes)
DATA_resto_b07_1:
	defb 036h,01fh,0e0h,0b4h,0f1h,011h,0b4h,070h,0afh,0c1h,0afh,02eh,0b0h,0f1h,0bfh,0afh	; 561a  6......p........
	defb 05eh,0bfh,0beh,011h,0afh,03eh,0b0h,070h,000h,0d1h,002h,0afh,02eh,0afh,0f1h,02eh	; 562a  ^....>.p........
	defb 0bfh,0b7h,066h,007h,0ceh,011h,000h,03eh,0b0h,070h,000h,0d1h,013h,0b2h,032h,076h	; 563a  ..f....>.p....2v
	defb 0e2h,017h,053h,0c6h,0ceh,05eh,05eh,0b0h,070h,033h,0c6h,0d0h,0b3h,050h,031h,026h	; 564a  ..S..^^.p3...P1&
	defb 031h,0d1h,000h,04eh,05eh,000h,02eh,000h,070h,025h,0e2h,068h,0f0h,0f0h,011h,0afh	; 565a  1..N^...p%.h....
	defb 022h,020h,013h,027h,022h,010h,000h,0cfh,0f0h,011h,02eh,03eh,070h,070h,055h,060h	; 566a  " .'"......>ppU`
	defb 0eeh,05fh,0d1h,0afh,0e1h,03ah,02bh,02ch,01bh,0d9h,03eh,0eeh,0c0h,0f1h,000h,03eh	; 567a  ._...:+,..>....>
	defb 070h,070h,065h,010h,0bfh,0b1h,070h,06fh,010h,0afh,0e3h,0beh,003h,0f3h,001h,0e1h	; 568a  ppe...po........
	defb 010h,010h,0e0h,000h,02eh,014h,000h,003h,007h,000h,070h,070h,0bfh,0bfh,011h,0b4h	; 569a  ..........pp....
	defb 070h,070h,0f0h,011h,02eh,013h,014h,033h,0c6h,070h,0afh,070h,010h,0b4h,051h,0bfh	; 56aa  pp.....3.p.p..Q.
	defb 0b1h,05fh,0bfh,0beh,010h,006h,033h,055h,0e2h,077h,070h,000h,070h,011h,0b5h,0e1h	; 56ba  ._....3U.wp.p...
	defb 04ch,070h,0bfh,0bfh,0afh,070h,055h,053h,016h,077h,070h,0bfh,0bfh,0beh,004h,0dfh	; 56ca  Lp...pUS.wp.....
	defb 011h,0b1h,0f0h,0beh,003h,070h,000h,070h,070h,055h,067h,053h,016h,007h,000h,0c7h	; 56da  .....p.ppUgS....
	defb 077h,000h,0bfh,0beh,0dfh,0beh,003h,0afh,0bfh,0bch,0afh,070h,000h,070h,000h,070h	; 56ea  w..........p.p.p
	defb 070h,025h,067h,053h,016h,0e2h	; 56fa

; ----------------------------------------------------------------------
; DATOS m_oeste_18: WEST 18: par 4, 288 metros. 27 filas de 21 casillas
;   0x5700..0x58ef  (495 bytes)
DATA_m_oeste_18:
	defb 00fh,07eh,06fh,03eh,001h,023h,001h,03eh,023h,03eh,03eh,050h,0f4h,0e3h,0e0h,0e1h	; 5700  .~o>.#.>#>>P....
	defb 0e2h,0f0h,0f1h,0e1h,0e2h,071h,004h,079h,000h,010h,032h,010h,000h,010h,000h,070h	; 5710  .....q.y..2....p
	defb 06eh,0a4h,017h,0beh,003h,010h,003h,001h,001h,003h,002h,027h,030h,000h,0beh,003h	; 5720  n..........'0...
	defb 02fh,000h,00dh,000h,04fh,000h,06eh,0a4h,004h,012h,016h,012h,012h,010h,010h,0afh	; 5730  /...O.n.........
	defb 018h,03fh,034h,035h,032h,0b0h,010h,03fh,000h,06eh,0a4h,017h,014h,010h,010h,05eh	; 5740  .?452..?.n.....^
	defb 0f4h,013h,013h,03fh,002h,020h,020h,005h,0b0h,010h,002h,03fh,03fh,06eh,0a4h,0ceh	; 5750  ...?.  ....??n..
	defb 0cfh,0cch,090h,031h,021h,000h,003h,000h,083h,023h,037h,006h,007h,000h,003h,042h	; 5760  ...1!....#7....B
	defb 021h,004h,03fh,01eh,070h,070h,0afh,00ah,070h,00eh,000h,033h,097h,036h,000h,050h	; 5770  !.?.pp..p..3.6.P
	defb 060h,01dh,000h,044h,010h,000h,002h,04fh,0beh,003h,070h,0b0h,051h,000h,071h,07ch	; 5780  `..D...O..p.Q.q|
	defb 03fh,0b2h,001h,012h,035h,006h,002h,03fh,000h,070h,0afh,061h,02fh,010h,045h,003h	; 5790  ?...5..?.p.a/.E.
	defb 002h,03fh,000h,059h,010h,010h,000h,013h,012h,007h,007h,002h,000h,070h,000h,070h	; 57a0  .?.Y.........p.p
	defb 023h,063h,02ch,016h,044h,000h,010h,000h,010h,00ah,02ch,016h,034h,013h,022h,001h	; 57b0  #c,.D.....,.4.".
	defb 000h,03fh,070h,070h,0b0h,028h,02ch,007h,000h,010h,000h,05fh,053h,0bfh,0b6h,02ch	; 57c0  .?pp.(,...._S..,
	defb 017h,025h,024h,000h,007h,002h,000h,070h,070h,0afh,030h,000h,010h,000h,010h,0afh	; 57d0  .%$....pp.0.....
	defb 025h,0e2h,007h,05ch,015h,006h,000h,034h,000h,03fh,03fh,070h,0f2h,0d7h,018h,028h	; 57e0  %..\...4.??p...(
	defb 004h,005h,016h,0afh,04fh,025h,060h,049h,010h,010h,001h,035h,0ebh,002h,010h,000h	; 57f0  ....O%`I...5....
	defb 081h,004h,061h,030h,000h,004h,006h,020h,014h,010h,000h,033h,03eh,02fh,02ch,016h	; 5800  ..a0... ...3>/,.
	defb 001h,0d8h,033h,010h,0afh,081h,023h,07bh,014h,007h,002h,049h,013h,04bh,000h,025h	; 5810  ..3...#{...I.K.%
	defb 053h,03fh,000h,013h,006h,034h,031h,010h,078h,0b2h,035h,007h,002h,076h,013h,014h	; 5820  S?...41.x.5..v..
	defb 000h,025h,011h,000h,010h,000h,045h,002h,02fh,070h,0b2h,034h,045h,000h,03fh,060h	; 5830  .%....E./p.4E.?`
	defb 013h,014h,070h,07ah,007h,039h,010h,045h,0afh,008h,0afh,0f2h,0d7h,010h,000h,044h	; 5840  ..pz.9.E.......D
	defb 007h,002h,029h,049h,013h,056h,031h,053h,0a0h,02ch,016h,010h,03fh,04fh,0afh,081h	; 5850  ..)I.V1S.,..?O..
	defb 0f6h,04fh,016h,011h,000h,006h,040h,021h,079h,068h,013h,003h,0e2h,007h,02ch,02dh	; 5860  .O....@!yh....,-
	defb 010h,010h,0b2h,02ch,02ah,006h,044h,044h,025h,070h,002h,049h,040h,022h,053h,007h	; 5870  ...,*.DD%p.I@"S.
	defb 017h,02fh,02fh,0afh,071h,013h,013h,028h,028h,010h,045h,001h,035h,044h,007h,002h	; 5880  .//.q..((.E.5D..
	defb 028h,049h,06ah,053h,071h,007h,0b0h,004h,051h,000h,030h,030h,02ch,016h,010h,034h	; 5890  (IjSq...Q.00,..4
	defb 001h,010h,017h,005h,002h,011h,022h,031h,070h,0afh,081h,0f0h,070h,070h,068h,018h	; 58a0  ......"1p...pph.
	defb 070h,05ch,02ah,016h,017h,002h,02ah,016h,010h,02fh,076h,057h,077h,0afh,081h,004h	; 58b0  p\*...*../vWw...
	defb 0c4h,053h,0c5h,061h,023h,070h,000h,02ch,02dh,030h,000h,05ch,02dh,000h,098h,099h	; 58c0  .S.a#p.,-0.\-...
	defb 096h,0b0h,081h,004h,0e1h,007h,0d3h,0e1h,061h,0b0h,018h,000h,070h,0afh,0beh,003h	; 58d0  ........a...p...
	defb 010h,0b1h,081h,0beh,004h,083h,023h,063h,0b4h,088h,089h,086h,0bdh,0b2h,060h	; 58e0  ......#c......`

; ----------------------------------------------------------------------
; DATOS m_oeste_17: WEST 17: par 4, 355 metros. 39 filas de 21 casillas
;   0x58ef..0x5b4b  (604 bytes)
DATA_m_oeste_17:
	defb 0beh,008h,00fh,07ch,05dh,03eh,040h,03eh,03eh,04eh,03eh,03eh,016h,03eh,08bh,08fh	; 58ef  ...|]>@>>N>>.>..
	defb 0b4h,071h,013h,013h,028h,010h,070h,028h,070h,028h,070h,030h,060h,004h,080h,0b3h	; 58ff  .q..(.p(p(p0`...
	defb 071h,004h,051h,058h,030h,073h,070h,030h,000h,030h,058h,07ah,023h,080h,0b4h,002h	; 590f  q.QX0sp0.0Xz#...
	defb 027h,070h,030h,066h,010h,028h,068h,01dh,068h,030h,0b6h,071h,013h,013h,058h,018h	; 591f  'p0f.(h.h0.q..X.
	defb 010h,00dh,030h,070h,010h,058h,018h,04ah,013h,070h,0b2h,071h,004h,051h,058h,030h	; 592f  ..0p.X.J.p.q.QX0
	defb 000h,06eh,000h,018h,000h,00dh,030h,01dh,030h,032h,002h,0b2h,002h,027h,000h,030h	; 593f  .n....0.02...'.0
	defb 018h,0b0h,034h,035h,032h,018h,010h,030h,062h,013h,070h,0b1h,0f2h,0d7h,070h,068h	; 594f  ..452..0b.p...ph
	defb 028h,0b0h,010h,020h,020h,000h,07dh,030h,01dh,078h,004h,0b1h,081h,004h,011h,070h	; 595f  (..  .}0.x.....p
	defb 030h,0b0h,024h,0bfh,0bch,0bfh,0b4h,000h,070h,018h,010h,030h,035h,0b2h,081h,050h	; 596f  0.$.....p..05..P
	defb 0bfh,0b4h,04bh,060h,061h,0afh,0a9h,0a6h,0bfh,0b7h,066h,066h,00ah,018h,058h,0b4h	; 597f  ..K`a.....ff..X.
	defb 004h,0e1h,0d1h,0d1h,063h,000h,006h,066h,0e2h,067h,067h,060h,070h,030h,0b4h,081h	; 598f  ....c..f.gg`p0..
	defb 083h,080h,0f2h,0afh,050h,067h,054h,03fh,070h,000h,070h,068h,0b6h,071h,013h,063h	; 599f  ....PgT?p.ph.q.c
	defb 0b0h,070h,010h,015h,021h,000h,04fh,0b6h,002h,032h,000h,006h,003h,000h,070h,04ah	; 59af  .p..!.O..2....pJ
	defb 013h,046h,000h,010h,0b6h,0f2h,0d7h,000h,070h,030h,0afh,003h,007h,0afh,05fh,0b5h	; 59bf  .F......p0...._.
	defb 071h,0f1h,0e5h,000h,0c1h,030h,0b0h,070h,070h,03fh,0b6h,0f0h,005h,068h,006h,0e2h	; 59cf  q....0.pp?...h..
	defb 06bh,0afh,033h,007h,049h,010h,0b6h,0f0h,027h,039h,050h,054h,010h,070h,000h,06ah	; 59df  k.3.I...'9PT.p.j
	defb 060h,049h,02fh,0b5h,071h,011h,04bh,000h,020h,064h,02fh,0afh,010h,0afh,070h,0b5h	; 59ef  `I/.q.K. d/...p.
	defb 002h,032h,030h,000h,076h,022h,064h,070h,070h,02fh,033h,0c6h,070h,0b5h,0f2h,0d7h	; 59ff  .20.v"dpp/3.p...
	defb 068h,028h,000h,047h,013h,064h,070h,070h,055h,0e2h,007h,070h,0b4h,081h,004h,011h	; 5a0f  h(.G.dppU..p....
	defb 030h,028h,016h,076h,033h,000h,070h,000h,055h,060h,016h,0b5h,081h,023h,07bh,030h	; 5a1f  0(.v3.p.U`...#{0
	defb 016h,0b0h,070h,000h,065h,010h,066h,0b8h,018h,070h,006h,003h,070h,070h,065h,022h	; 5a2f  ..p.e.f..p..ppe"
	defb 077h,0b6h,071h,013h,063h,000h,0c7h,053h,024h,000h,065h,013h,046h,0b6h,071h,004h	; 5a3f  w.q.c..S$.e.F.q.
	defb 079h,017h,006h,0e2h,06bh,0afh,003h,060h,070h,03fh,0b4h,071h,011h,06ch,030h,017h	; 5a4f  y...k..`p?.q.l0.
	defb 050h,054h,010h,070h,000h,033h,0a1h,000h,010h,000h,071h,082h,070h,070h,0afh,0f0h	; 5a5f  PT.p.3....q.pp..
	defb 032h,030h,005h,0afh,070h,05fh,03fh,000h,025h,0d1h,070h,02fh,058h,002h,0f7h,013h	; 5a6f  20..p_?.%.p/X...
	defb 004h,0afh,0f0h,0d7h,005h,010h,006h,003h,0afh,010h,000h,070h,0b0h,007h,0f2h,0f0h	; 5a7f  ...........p....
	defb 052h,06dh,061h,082h,0f3h,0e5h,010h,07dh,050h,024h,070h,070h,05fh,070h,070h,0b0h	; 5a8f  Rma....}P$pp_pp.
	defb 02fh,0f1h,004h,061h,030h,050h,0e1h,0e1h,079h,00dh,076h,003h,0afh,070h,015h,056h	; 5a9f  /..a0P..y.v..p.V
	defb 026h,010h,028h,000h,070h,0f2h,0f1h,023h,005h,000h,07ah,022h,030h,000h,050h,024h	; 5aaf  &.(.p..#..z"0.P$
	defb 000h,070h,015h,022h,057h,027h,077h,030h,000h,010h,0e3h,0f2h,013h,010h,000h,030h	; 5abf  .p."W'w0.......0
	defb 070h,018h,000h,020h,0beh,003h,026h,013h,036h,028h,070h,028h,018h,0bfh,0b5h,0d1h	; 5acf  p.. ..&.6(p(....
	defb 04dh,09bh,021h,025h,028h,068h,070h,070h,000h,076h,057h,057h,027h,077h,070h,030h	; 5adf  M.!%(hpp.vWW'wp0
	defb 070h,030h,060h,004h,080h,010h,030h,070h,030h,030h,0beh,003h,070h,000h,070h,000h	; 5aef  p0`...0p00..p.p.
	defb 070h,070h,000h,028h,018h,000h,0adh,0d1h,080h,000h,00dh,030h,070h,068h,068h,070h	; 5aff  pp.(.......0phhp
	defb 070h,000h,098h,0e9h,096h,070h,000h,070h,030h,028h,012h,004h,080h,0b0h,030h,058h	; 5b0f  p....p.p0(....0X
	defb 070h,000h,0beh,003h,070h,0beh,003h,010h,000h,028h,070h,018h,030h,0d7h,0f2h,0b0h	; 5b1f  p...p....(p.0...
	defb 028h,018h,030h,070h,070h,0afh,070h,088h,089h,086h,0b0h,028h,07ah,0f6h,0f2h,0b0h	; 5b2f  (.0pp.p....(z...
	defb 030h,000h,018h,070h,070h,0b6h,030h,0d7h,0f2h,080h,0afh,000h	; 5b3f  0..pp.0.....

; ----------------------------------------------------------------------
; DATOS m_oeste_16: WEST 16: par 3, 191 metros. 27 filas de 21 casillas
;   0x5b4b..0x5cd5  (394 bytes)
DATA_m_oeste_16:
	defb 03eh,016h,0beh,009h,03eh,016h,016h,03eh,05eh,08fh,0beh,005h,00fh,028h,030h,070h	; 5b4b  >...>..>^....(0p
	defb 070h,000h,0beh,003h,070h,0b2h,062h,0d1h,080h,0b2h,030h,018h,070h,070h,000h,0beh	; 5b5b  p...p.b...0.pp..
	defb 003h,070h,000h,070h,000h,030h,030h,000h,0f0h,0b3h,018h,000h,028h,000h,034h,0f2h	; 5b6b  .p.p.00.....(.4.
	defb 0b0h,070h,028h,018h,018h,0d7h,0f0h,0b5h,030h,000h,020h,0e7h,0f3h,000h,028h,028h	; 5b7b  .p(.....0. ...((
	defb 0afh,0bfh,0b5h,004h,080h,0b5h,030h,028h,030h,030h,0d1h,000h,0beh,003h,030h,062h	; 5b8b  ......0(00....0b
	defb 0f6h,080h,0b5h,028h,030h,030h,024h,025h,01dh,000h,0beh,003h,018h,04ah,013h,070h	; 5b9b  ...(00$%.....J.p
	defb 0b4h,070h,030h,068h,018h,006h,066h,011h,007h,0afh,028h,030h,078h,004h,070h,0b3h	; 5bab  .p0h..f...(0x.p.
	defb 070h,018h,070h,0bfh,0b7h,038h,017h,05fh,060h,028h,000h,0beh,003h,030h,027h,0f0h	; 5bbb  p.p..8._`(...0'.
	defb 0b3h,070h,000h,006h,0e2h,010h,070h,015h,010h,030h,000h,068h,030h,068h,0d7h,0f0h	; 5bcb  .p....p..0.h0h..
	defb 0b3h,070h,006h,053h,024h,02fh,065h,022h,077h,018h,070h,023h,04bh,010h,0f6h,0f0h	; 5bdb  .p.S$/e"w.p#K...
	defb 0b4h,050h,024h,070h,070h,003h,046h,028h,028h,010h,0e2h,0e1h,0d2h,0f2h,080h,0b5h	; 5beb  .P$pp.F((.......
	defb 070h,03fh,0afh,070h,030h,030h,023h,080h,083h,083h,080h,0b4h,039h,020h,064h,010h	; 5bfb  p?.p00#.....9 d.
	defb 04fh,000h,049h,018h,018h,013h,070h,0b7h,039h,076h,022h,04bh,010h,000h,039h,000h	; 5c0b  O.I...p.9v"K..9.
	defb 028h,050h,004h,070h,0b6h,070h,000h,037h,033h,05fh,000h,070h,028h,030h,000h,027h	; 5c1b  (P.p.p.73_.p(0.'
	defb 002h,0b6h,070h,000h,076h,003h,070h,033h,077h,030h,018h,028h,062h,013h,082h,082h	; 5c2b  ..p.v.p3w0.(b...
	defb 070h,0b3h,070h,000h,070h,030h,070h,055h,060h,068h,0b0h,050h,0c3h,0f6h,002h,0b3h	; 5c3b  p.p.p0pU`h.P....
	defb 070h,016h,076h,013h,026h,056h,010h,058h,016h,030h,000h,028h,070h,027h,0b5h,016h	; 5c4b  p.v.&V.X.0.(p'..
	defb 000h,076h,057h,057h,077h,030h,016h,018h,000h,030h,000h,0d7h,0f2h,0b6h,098h,099h	; 5c5b  .vWWw0...0......
	defb 096h,070h,018h,028h,070h,028h,018h,060h,004h,080h,0b6h,0beh,003h,010h,0afh,030h	; 5c6b  .p.(p(.`.......0
	defb 070h,030h,000h,030h,0f0h,0b7h,088h,089h,086h,0afh,018h,028h,018h,000h,078h,004h	; 5c7b  p0.0.......(..x.
	defb 070h,0afh,071h,082h,080h,000h,070h,000h,070h,0b1h,070h,000h,030h,0afh,030h,027h	; 5c8b  p.q...p.p.p.0.0'
	defb 002h,000h,071h,004h,0e1h,0f4h,070h,070h,000h,070h,0b0h,070h,070h,000h,018h,0afh	; 5c9b  ..q...pp.p.pp...
	defb 018h,0b0h,002h,027h,022h,035h,011h,0b1h,01dh,000h,01dh,000h,03fh,0b1h,062h,013h	; 5cab  ...'"5......?.b.
	defb 082h,013h,063h,070h,000h,020h,070h,000h,070h,01dh,020h,01dh,062h,03fh,003h,03fh	; 5cbb  ..cp. p.p. .b?.?
	defb 01dh,00ch,0afh,050h,0e1h,06eh,03fh,03fh,000h,000h	; 5ccb  ...P.n??..

; ----------------------------------------------------------------------
; DATOS m_oeste_15: WEST 15: par 5, 431 metros. 39 filas de 21 casillas
;   0x5cd5..0x5fc9  (756 bytes)
DATA_m_oeste_15:
	defb 03eh,03eh,023h,005h,041h,0e6h,005h,041h,0e8h,041h,0e7h,041h,0e9h,03eh,001h,001h	; 5cd5  >>#.A..A.A.A.>..
	defb 005h,004h,003h,04eh,03eh,07eh,0d5h,0cbh,001h,0a6h,00ch,0e3h,0a6h,002h,0a7h,0a6h	; 5ce5  ...N>~..........
	defb 000h,0abh,000h,003h,004h,001h,024h,006h,07fh,070h,051h,00eh,0a9h,0e3h,0beh,006h	; 5cf5  ......$..pQ.....
	defb 010h,0bfh,0b9h,045h,003h,07ch,010h,000h,024h,061h,000h,070h,07fh,02fh,0a5h,0a9h	; 5d05  ...E.|..$a.p./..
	defb 010h,0c9h,0c4h,0c8h,0c9h,0c4h,0c8h,01dh,045h,000h,003h,0e9h,017h,024h,045h,000h	; 5d15  ........E....$E.
	defb 071h,034h,000h,051h,00eh,01eh,0b5h,0a9h,0a9h,012h,0f7h,001h,001h,006h,012h,015h	; 5d25  q4.Q............
	defb 000h,0e4h,010h,010h,070h,034h,035h,026h,000h,048h,00eh,000h,002h,010h,010h,0dbh	; 5d35  ....p45&.H......
	defb 000h,044h,000h,01ch,02eh,03fh,0bfh,0bbh,0d5h,0dah,070h,0bfh,0b3h,020h,001h,000h	; 5d45  .D...?....p.. ..
	defb 035h,00eh,0a7h,003h,0bfh,0b6h,0f8h,000h,017h,044h,000h,01ch,03fh,002h,06dh,062h	; 5d55  5........D..?.mb
	defb 0dah,070h,0a3h,030h,005h,05dh,014h,0beh,003h,010h,070h,010h,0d5h,033h,000h,006h	; 5d65  .p.0.]....p..3..
	defb 013h,005h,042h,062h,0afh,078h,02dh,055h,022h,02dh,003h,091h,093h,0c7h,000h,02fh	; 5d75  ..Bb.x-U"-...../
	defb 00eh,024h,044h,025h,070h,024h,061h,052h,072h,0c7h,070h,050h,02bh,049h,000h,06ch	; 5d85  .$D%p$aRr.pP+I.l
	defb 03ch,05ch,0b0h,0e4h,000h,061h,010h,061h,025h,033h,02dh,00dh,070h,078h,033h,001h	; 5d95  <\...a.a%3-.px3.
	defb 022h,076h,053h,067h,053h,0bfh,0b6h,000h,03fh,040h,000h,033h,00eh,030h,000h,017h	; 5da5  "vSgS...?@.3.0..
	defb 03ah,00fh,06dh,070h,06ah,05ah,01bh,070h,030h,000h,025h,0d1h,000h,040h,061h,001h	; 5db5  :.mpjZ.p0.%..@a.
	defb 052h,00fh,02eh,015h,045h,045h,035h,062h,070h,006h,066h,077h,049h,013h,056h,014h	; 5dc5  R...EE5bp.fwI.V.
	defb 0afh,053h,025h,000h,044h,035h,00fh,02eh,061h,061h,024h,052h,000h,050h,017h,060h	; 5dd5  .S%.D5..aa$R.P.`
	defb 010h,006h,068h,033h,0afh,02ch,017h,010h,000h,001h,032h,07eh,0afh,033h,02dh,000h	; 5de5  ..h3.,....2~.3-.
	defb 020h,014h,033h,049h,077h,010h,000h,033h,007h,070h,02ch,02ah,017h,000h,033h,045h	; 5df5   .3Iw..3.p,*..3E
	defb 010h,033h,02dh,070h,070h,04fh,013h,031h,017h,053h,049h,003h,025h,060h,049h,0fbh	; 5e05  .3-ppO.1.SI.%`I.
	defb 0f8h,02ch,014h,00eh,014h,00eh,02dh,0fbh,087h,088h,039h,006h,013h,014h,025h,067h	; 5e15  .,....-...9...%g
	defb 024h,0afh,039h,010h,019h,0f8h,02fh,000h,02fh,0f7h,0f7h,01dh,026h,029h,0edh,070h	; 5e25  $.9..././...&).p
	defb 076h,033h,000h,070h,000h,070h,0afh,0ebh,01bh,019h,0beh,003h,0f7h,026h,026h,037h	; 5e35  v3.p.p.......&&7
	defb 0afh,03ch,0f8h,0b3h,033h,007h,000h,0fah,006h,0beh,003h,026h,0b1h,037h,000h,00ch	; 5e45  .<..3......&.7..
	defb 016h,000h,0beh,004h,070h,055h,060h,016h,0fbh,001h,0b4h,037h,0afh,066h,020h,056h	; 5e55  ....pU`....7.f V
	defb 01bh,01bh,0b0h,016h,01ch,037h,0b5h,037h,01ch,070h,006h,057h,074h,074h,026h,064h	; 5e65  .....7.7.p.Wtt&d
	defb 033h,0bfh,0b6h,00ch,0b0h,035h,034h,034h,0afh,035h,00eh,098h,0b0h,073h,051h,057h	; 5e75  3....544.5...sQW
	defb 013h,031h,0e2h,0ech,03ah,035h,039h,094h,0deh,0deh,034h,039h,094h,098h,070h,070h	; 5e85  .1..:59...49..pp
	defb 06dh,03fh,026h,004h,070h,061h,033h,055h,060h,0fch,094h,098h,04fh,001h,025h,0fbh	; 5e95  m?&.pa3U`...O.%.
	defb 0e7h,07fh,070h,070h,04fh,026h,005h,000h,016h,070h,0a0h,003h,03fh,033h,010h,04fh	; 5ea5  ..ppO&...p..?3.O
	defb 04fh,003h,0beh,003h,024h,011h,034h,00fh,070h,003h,025h,001h,016h,02dh,006h,0e2h	; 5eb5  O...$.4.p.%..-..
	defb 024h,010h,030h,070h,003h,040h,007h,000h,001h,001h,025h,000h,011h,00fh,007h,000h	; 5ec5  $.0p.@....%.....
	defb 016h,02dh,000h,050h,054h,000h,02fh,003h,077h,000h,045h,000h,025h,044h,010h,001h	; 5ed5  .-.PT./.w.E.%D..
	defb 025h,024h,034h,025h,023h,02dh,0b1h,070h,0b0h,010h,001h,000h,025h,042h,037h,006h	; 5ee5  %$4%#-.p....%B7.
	defb 025h,024h,001h,000h,006h,000h,070h,006h,003h,070h,000h,070h,000h,070h,02ch,007h	; 5ef5  %$....p..p.p.p,.
	defb 025h,025h,010h,01ch,010h,0afh,024h,025h,016h,070h,070h,050h,024h,0beh,003h,070h	; 5f05  %%....$%.ppP$..p
	defb 0afh,070h,000h,025h,025h,012h,070h,02ch,007h,025h,025h,016h,02dh,070h,070h,020h	; 5f15  .p.%%.p,.%%.-pp
	defb 014h,070h,000h,070h,000h,070h,070h,010h,000h,025h,012h,070h,070h,010h,000h,016h	; 5f25  .p.p.pp..%.pp...
	defb 02dh,000h,070h,000h,006h,022h,014h,0b0h,070h,000h,013h,007h,016h,012h,070h,070h	; 5f35  -.p.."..p.....pp
	defb 02ch,03bh,02dh,0b1h,070h,047h,013h,026h,026h,010h,070h,03fh,004h,017h,02dh,010h	; 5f45  ,.-.pG.&&.p?..-.
	defb 070h,000h,03fh,03fh,0b0h,070h,070h,0afh,076h,057h,057h,077h,000h,013h,000h,014h	; 5f55  p.??.pp.vWWw....
	defb 070h,02fh,070h,03fh,003h,002h,070h,070h,000h,070h,000h,070h,098h,099h,096h,000h	; 5f65  p/p?..pp.p.p....
	defb 070h,000h,05ch,017h,004h,04fh,03fh,070h,013h,017h,010h,04fh,070h,000h,070h,000h	; 5f75  p.\..O?p...Op.p.
	defb 070h,0beh,003h,010h,0afh,070h,000h,013h,007h,012h,010h,070h,013h,05bh,05dh,010h	; 5f85  p....p.....p.[].
	defb 070h,0b0h,070h,088h,089h,086h,0beh,003h,070h,04fh,003h,017h,02dh,02fh,04fh,010h	; 5f95  p.p.....pO..-/O.
	defb 070h,04fh,02fh,070h,070h,000h,070h,070h,0afh,070h,04fh,0afh,003h,001h,05bh,070h	; 5fa5  pO/pp.pp.pO...[p
	defb 03fh,003h,031h,03fh,007h,03fh,03fh,04fh,000h,04fh,0beh,003h,03fh,04fh,007h,03fh	; 5fb5  ?.1?.??O.O..?O.?
	defb 01dh,010h,010h,000h	; 5fc5

; ----------------------------------------------------------------------
; DATOS m_oeste_14: WEST 14: par 4, 328 metros. 39 filas de 21 casillas
;   0x5fc9..0x62bf  (758 bytes)
DATA_m_oeste_14:
	defb 001h,012h,0beh,003h,014h,0beh,003h,030h,013h,04eh,012h,030h,020h,020h,005h,005h	; 5fc9  .......0.N.0  ..
	defb 003h,033h,03eh,002h,020h,010h,0d7h,0beh,003h,0ddh,0beh,003h,0f9h,0dah,087h,0d4h	; 5fd9  .3>. ...........
	defb 07eh,032h,035h,025h,025h,010h,00dh,070h,0afh,0c5h,03ah,036h,0beh,005h,013h,011h	; 5fe9  ~25%%..p..:6....
	defb 036h,039h,087h,0d4h,02bh,022h,000h,031h,01ch,06dh,007h,000h,02bh,000h,03ch,0beh	; 5ff9  69..+".1.m..+.<.
	defb 005h,0e4h,01ch,027h,000h,036h,010h,000h,010h,000h,013h,013h,026h,025h,000h,037h	; 6009  ...'.6......&%.7
	defb 035h,08dh,0b2h,08ah,001h,000h,035h,098h,07ch,05ch,000h,011h,034h,025h,034h,034h	; 6019  5.....5.|\..4%44
	defb 01fh,035h,09dh,084h,0b4h,035h,09dh,071h,000h,032h,0b0h,007h,02ah,00fh,000h,02ch	; 6029  .5...5.q.2..*..,
	defb 07ch,000h,034h,035h,032h,0afh,038h,037h,02ch,0f5h,000h,05ch,032h,006h,013h,012h	; 6039  |.452.87,..\2...
	defb 070h,002h,038h,038h,00eh,0f8h,0c1h,020h,020h,09ah,026h,000h,017h,000h,00ch,000h	; 6049  p.88...  .&.....
	defb 04fh,031h,000h,010h,021h,06fh,094h,012h,018h,010h,039h,018h,0e0h,030h,00dh,020h	; 6059  O1..!o....9..0.
	defb 018h,007h,000h,035h,09dh,013h,037h,023h,003h,031h,001h,04fh,09bh,01bh,027h,000h	; 6069  ...5..7#.1.O..'.
	defb 02ch,00dh,022h,00ch,008h,008h,000h,027h,028h,019h,05ch,05ah,034h,033h,05fh,031h	; 6079  ,."....'(.\Z43_1
	defb 032h,04fh,08ah,026h,0afh,010h,006h,0ech,013h,028h,027h,027h,00dh,01ch,04fh,000h	; 6089  2O.&.....(''..O.
	defb 05ah,05dh,000h,05fh,0f5h,010h,04fh,00ch,025h,03ch,098h,050h,053h,04ch,02ah,025h	; 6099  Z]._..O.%<.PSL*%
	defb 029h,098h,098h,010h,0b2h,029h,0c2h,010h,09bh,094h,0fdh,076h,003h,06ah,0e2h,0ech	; 60a9  )....).....v.j..
	defb 0e4h,098h,071h,000h,05fh,000h,06dh,000h,070h,070h,000h,03ch,0d7h,070h,06dh,039h	; 60b9  ..q._.m.pp.<.pm9
	defb 050h,024h,010h,06ah,053h,0bfh,0b6h,070h,07dh,000h,076h,077h,010h,08bh,0f7h,0f8h	; 60c9  P$.jS..p}.vw....
	defb 032h,031h,029h,0edh,010h,024h,020h,026h,04bh,010h,06ah,0e2h,066h,077h,076h,077h	; 60d9  21)..$ &K.j.fwvw
	defb 060h,034h,01ch,036h,039h,030h,030h,027h,03ch,0f5h,010h,006h,027h,033h,05fh,010h	; 60e9  `4.6900'<...'3_.
	defb 025h,067h,006h,077h,015h,010h,049h,000h,038h,000h,0beh,004h,010h,00ch,00dh,000h	; 60f9  %g.w..I.8.......
	defb 070h,020h,014h,05fh,070h,070h,0afh,003h,077h,08bh,026h,010h,027h,002h,029h,0afh	; 6109  p ._pp..w.&.'.).
	defb 035h,0edh,070h,000h,006h,013h,026h,064h,070h,0b1h,01ch,000h,028h,002h,03bh,00dh	; 6119  5.p...&dp...(...
	defb 027h,010h,000h,02ch,0f7h,0f7h,088h,006h,041h,013h,064h,070h,070h,000h,016h,0afh	; 6129  '..,....A.dpp...
	defb 03ch,0dbh,08ah,0e4h,03bh,010h,000h,025h,036h,036h,039h,09dh,016h,076h,013h,014h	; 6139  <......%669..v..
	defb 065h,058h,016h,000h,029h,08dh,010h,06dh,01dh,08ah,02ah,029h,0e4h,03bh,0afh,02ch	; 6149  eX..)..m..*)...,
	defb 0f7h,0f8h,076h,013h,013h,010h,0fbh,01ah,094h,04fh,032h,010h,010h,000h,0f6h,098h	; 6159  ..v......O2.....
	defb 000h,0fah,026h,0afh,00eh,00eh,017h,076h,077h,038h,00fh,0fdh,000h,010h,021h,07dh	; 6169  ..&....vw8....!}
	defb 07dh,000h,010h,0afh,0eah,026h,0afh,018h,010h,0fah,0afh,0fdh,0afh,071h,02fh,007h	; 6179  }....&.......q/.
	defb 0b0h,00dh,08bh,0f7h,02bh,0afh,010h,018h,01fh,01bh,0f7h,0f7h,00ch,035h,0edh,00dh	; 6189  ....+........5..
	defb 07ch,017h,04fh,0b0h,010h,013h,025h,0b1h,018h,017h,00eh,036h,027h,010h,02ch,0f8h	; 6199  |.O...%....6'.,.
	defb 071h,05ch,010h,0b0h,0ebh,0e4h,0e4h,03bh,000h,010h,018h,007h,030h,018h,037h,010h	; 61a9  q\..........0.7.
	defb 010h,000h,039h,0e0h,070h,02fh,0afh,070h,0beh,003h,01dh,0fah,026h,000h,030h,037h	; 61b9  ..9.p/.p....&.07
	defb 000h,030h,0beh,003h,010h,0afh,02ch,0f7h,070h,070h,000h,070h,010h,000h,010h,0eah	; 61c9  .0....,.pp.p....
	defb 026h,010h,000h,0beh,003h,010h,027h,0b0h,025h,000h,036h,06dh,0beh,003h,070h,07dh	; 61d9  &.....'.%.6m..p}
	defb 010h,0f6h,02bh,038h,010h,027h,0afh,025h,0afh,010h,03ch,0e4h,03bh,000h,003h,07fh	; 61e9  ..+8.'.%..<.....
	defb 000h,04fh,000h,00dh,01ch,038h,028h,020h,010h,000h,03ch,094h,03bh,025h,029h,0fdh	; 61f9  .O...8( ..<..%).
	defb 000h,0fah,02ah,025h,001h,01dh,010h,08bh,0f7h,026h,010h,030h,000h,010h,035h,08dh	; 6209  ..*%.....&.0..5.
	defb 06dh,08ah,094h,098h,0beh,003h,070h,09bh,025h,010h,026h,020h,010h,036h,010h,028h	; 6219  m.....p.%.& .6.(
	defb 007h,008h,010h,000h,04fh,010h,0b1h,04fh,000h,04fh,024h,025h,025h,035h,0e4h,03bh	; 6229  ....O..O.O$%%5..
	defb 010h,010h,027h,028h,002h,01ch,010h,07dh,0e8h,0e9h,0e6h,000h,010h,04fh,010h,001h	; 6239  ..'(...}.....O..
	defb 000h,024h,034h,022h,0fah,02ah,010h,000h,035h,094h,098h,05fh,000h,0beh,003h,010h	; 6249  .$4".*..5.._....
	defb 000h,05fh,010h,05fh,001h,010h,017h,00eh,02dh,000h,0f6h,02ah,025h,01ch,04fh,04fh	; 6259  ._._....-..*%.OO
	defb 0afh,0f8h,0f9h,0f6h,0afh,010h,000h,015h,05bh,02dh,070h,000h,01dh,010h,09bh,094h	; 6269  ........[-p.....
	defb 0d7h,003h,002h,070h,000h,0beh,003h,04fh,070h,04fh,010h,000h,02fh,070h,03fh,0afh	; 6279  ...p...OpO../p?.
	defb 010h,00dh,070h,070h,013h,016h,010h,000h,070h,013h,015h,012h,070h,010h,05fh,0b0h	; 6289  ..pp....p...p._.
	defb 010h,070h,03fh,07dh,000h,03fh,000h,02ch,02ah,02dh,03fh,070h,05ch,05ah,05dh,070h	; 6299  .p?}.?.,*-?p\Z]p
	defb 02fh,070h,04fh,0afh,02fh,000h,010h,070h,070h,010h,03fh,070h,0afh,010h,070h,070h	; 62a9  /pO./..pp.?p..pp
	defb 000h,070h,070h,03fh,000h,010h	; 62b9

; ----------------------------------------------------------------------
; DATOS m_oeste_13: WEST 13: par 4, 337 metros. 39 filas de 21 casillas
;   0x62bf..0x659f  (736 bytes)
DATA_m_oeste_13:
	defb 0beh,003h,03eh,04eh,0beh,004h,03eh,011h,04eh,03eh,04eh,0beh,004h,03eh,04eh,04eh	; 62bf  ..>N..>.N>N..>NN
	defb 011h,04eh,04eh,0afh,0beh,004h,070h,000h,070h,02fh,070h,000h,070h,000h,070h,000h	; 62cf  .NN...p.p/p.p.p.
	defb 070h,04fh,04fh,02fh,070h,0afh,03fh,070h,03fh,04fh,04fh,000h,04fh,0beh,003h,03fh	; 62df  pOO/p.?p?OO.O..?
	defb 070h,000h,070h,03fh,04fh,003h,002h,03fh,03fh,04fh,000h,010h,000h,0beh,003h,010h	; 62ef  p.p?O..??O......
	defb 000h,003h,005h,021h,002h,070h,0afh,013h,021h,006h,023h,0beh,003h,004h,000h,02fh	; 62ff  ...!.p..!.#..../
	defb 000h,0beh,003h,02fh,000h,010h,000h,024h,0b1h,02ch,022h,0afh,001h,025h,025h,000h	; 630f  .../...$.,"..%%.
	defb 049h,0afh,034h,092h,093h,02ch,006h,001h,023h,00fh,0b1h,024h,025h,000h,034h,034h	; 631f  I.4..,..#..$%.44
	defb 000h,023h,07bh,000h,020h,087h,081h,048h,010h,001h,024h,032h,0b0h,010h,0afh,007h	; 632f  .#{. ..H..$2....
	defb 02ah,05ah,000h,014h,023h,07bh,030h,097h,030h,035h,02ch,006h,001h,023h,00fh,0afh	; 633f  *Z..#{0.05,..#..
	defb 05ch,032h,001h,010h,0b0h,010h,0e1h,0c3h,024h,082h,022h,0afh,010h,025h,000h,032h	; 634f  \2......$."..%.2
	defb 0afh,04fh,02ch,002h,030h,03fh,070h,000h,06eh,0bfh,0b9h,0bfh,0b8h,000h,05dh,05ah	; 635f  .O,.0?p.n.....]Z
	defb 016h,03fh,02ch,032h,000h,023h,00fh,00fh,013h,000h,004h,003h,010h,0b0h,008h,009h	; 636f  .?,2.#..........
	defb 000h,05bh,03ch,06ch,010h,000h,02ch,032h,000h,034h,022h,05ch,070h,016h,033h,02fh	; 637f  .[<l..,2.4"\p.3/
	defb 01dh,0afh,070h,064h,009h,041h,003h,053h,049h,007h,000h,02ch,022h,001h,022h,070h	; 638f  ..pd.A.SI..,"."p
	defb 000h,05ah,02dh,01dh,010h,0afh,078h,015h,070h,047h,013h,031h,017h,053h,0bfh,0b6h	; 639f  .Z-...x.pG.1.S..
	defb 000h,010h,034h,011h,00fh,000h,070h,01dh,010h,00dh,0b0h,078h,079h,000h,076h,022h	; 63af  ..4...p....xy.v"
	defb 014h,025h,0e2h,007h,05ch,00eh,032h,032h,000h,01dh,010h,00dh,0b5h,047h,033h,070h	; 63bf  .%..\.22.....G3p
	defb 055h,053h,0c6h,000h,02ch,012h,070h,000h,00dh,0b6h,039h,000h,070h,070h,055h,0e2h	; 63cf  US..,.p...9.ppU.
	defb 007h,039h,02fh,0b5h,053h,0b0h,039h,000h,0beh,003h,070h,055h,060h,039h,000h,07eh	; 63df  .9/.S.9...pU`9.~
	defb 0b3h,060h,0e1h,0bfh,0b4h,053h,000h,070h,0afh,070h,070h,0b0h,049h,010h,0b1h,053h	; 63ef  .`...S.p.pp.I..S
	defb 0bfh,0b5h,023h,083h,004h,0e1h,061h,0b0h,04fh,070h,070h,0afh,034h,06eh,010h,01dh	; 63ff  ..#...a.Opp.4n..
	defb 0afh,0e1h,007h,0f2h,000h,081h,083h,0d1h,013h,0afh,010h,070h,04fh,0afh,025h,009h	; 640f  ...........pO.%.
	defb 00dh,0b0h,0f2h,0f3h,0f1h,070h,0afh,0f0h,075h,011h,064h,02fh,000h,010h,033h,007h	; 641f  .....p..u.d/..3.
	defb 020h,070h,016h,010h,01dh,000h,0f3h,005h,010h,002h,070h,000h,002h,075h,047h,013h	; 642f   p........p..uG.
	defb 056h,064h,05fh,055h,053h,07fh,079h,066h,010h,010h,060h,0e2h,044h,050h,011h,004h	; 643f  Vd_US.yf..`.DP..
	defb 070h,0f2h,002h,070h,006h,027h,022h,014h,070h,055h,060h,01dh,06dh,010h,06fh,0d1h	; 644f  p..p.'".pU`.m.o.
	defb 051h,0afh,052h,035h,011h,0f1h,0d1h,013h,0afh,047h,013h,026h,056h,010h,0c5h,0dbh	; 645f  Q.R5.....G.&V...
	defb 0cah,0d7h,080h,0b1h,00eh,050h,004h,0f1h,0d7h,070h,067h,053h,076h,027h,040h,0bfh	; 646f  .....P...pgSv'@.
	defb 0bch,010h,0dah,0a7h,004h,071h,0afh,01dh,070h,073h,07eh,027h,002h,004h,061h,077h	; 647f  .....q..ps~'..aw
	defb 0e1h,061h,0efh,067h,098h,09bh,0a9h,023h,0f1h,011h,053h,053h,010h,000h,07dh,073h	; 648f  .a.g...#..SS..}s
	defb 0d7h,000h,081h,0d1h,0d2h,083h,0d1h,010h,010h,0e1h,0e3h,007h,0f0h,004h,04ch,0e3h	; 649f  ..............L.
	defb 0e1h,06ch,023h,023h,0bfh,0b8h,007h,0f2h,000h,081h,083h,000h,081h,028h,0d1h,0f2h	; 64af  .l##.........(..
	defb 003h,0e3h,0e1h,059h,010h,081h,083h,0d1h,0e1h,0e0h,004h,0f2h,0f0h,071h,082h,070h	; 64bf  ...Y.........q.p
	defb 000h,071h,058h,0f1h,011h,0e1h,04ch,04fh,010h,032h,0afh,0f0h,0f6h,0e1h,0f4h,003h	; 64cf  .qX...LO.2......
	defb 0f0h,004h,0e1h,011h,082h,011h,010h,010h,032h,052h,010h,010h,032h,003h,070h,000h	; 64df  ........2R..2.p.
	defb 002h,027h,022h,058h,013h,002h,027h,052h,020h,0e1h,051h,0efh,050h,063h,070h,00dh	; 64ef  .'"X..'R .Q.Pcp.
	defb 00dh,010h,000h,011h,070h,0f2h,0d7h,000h,010h,04dh,0e1h,063h,000h,04fh,06dh,03fh	; 64ff  ....p....M.c.Om?
	defb 03fh,000h,098h,0e9h,096h,000h,02fh,000h,050h,004h,0f1h,0f6h,011h,07dh,010h,06dh	; 650f  ?...../.P....}.m
	defb 03fh,03fh,010h,013h,021h,021h,03fh,0beh,003h,010h,000h,03fh,022h,000h,045h,011h	; 651f  ??..!!?....?".E.
	defb 0f1h,030h,070h,00dh,0beh,003h,010h,05fh,05ch,032h,034h,012h,0f8h,089h,086h,03fh	; 652f  .0p...._\24....?
	defb 003h,0b0h,050h,0e1h,021h,0afh,02fh,05fh,02fh,070h,070h,02ch,02ah,05dh,070h,0afh	; 653f  ..P.!./_/pp,*]p.
	defb 003h,006h,024h,070h,000h,070h,052h,070h,070h,03fh,070h,070h,0afh,03fh,070h,000h	; 654f  ..$p.pRpp?pp.?p.
	defb 070h,000h,070h,03fh,010h,000h,011h,070h,000h,070h,000h,070h,070h,010h,070h,000h	; 655f  p.p?...p.p.pp.p.
	defb 03fh,03fh,007h,070h,03fh,000h,070h,070h,010h,02ch,015h,014h,0b1h,04fh,000h,02fh	; 656f  ??.p?.pp.,...O./
	defb 0afh,010h,003h,005h,000h,010h,000h,070h,000h,02fh,000h,02fh,010h,000h,03fh,070h	; 657f  .......p././..?p
	defb 000h,007h,03fh,03fh,070h,000h,02fh,010h,010h,000h,05fh,000h,070h,070h,0b0h,05fh	; 658f  ..??p./..._.pp._

; ----------------------------------------------------------------------
; DATOS m_oeste_12: WEST 12: par 5, 434 metros. 39 filas de 21 casillas
;   0x659f..0x6822  (643 bytes)
DATA_m_oeste_12:
	defb 04eh,011h,04eh,03eh,011h,012h,013h,04eh,0beh,004h,03eh,04eh,0beh,003h,03eh,04eh	; 659f  N.N>...N..>N..>N
	defb 03eh,04eh,03eh,04eh,058h,02fh,070h,070h,02fh,02ch,02dh,070h,0b1h,070h,0b1h,070h	; 65af  >N>NX/pp/,-p.p.p
	defb 000h,070h,000h,030h,000h,028h,0beh,003h,070h,048h,000h,034h,0f2h,000h,008h,068h	; 65bf  .p.0.(..pH.4...h
	defb 009h,0afh,0beh,004h,070h,00eh,018h,000h,030h,0afh,070h,035h,000h,020h,0e7h,0f3h	; 65cf  ....p...0.p5. ..
	defb 070h,031h,064h,009h,070h,07eh,070h,07eh,000h,010h,003h,000h,018h,028h,070h,028h	; 65df  p1d.p~p~.....(p(
	defb 017h,07bh,030h,030h,0d1h,078h,059h,015h,060h,000h,010h,000h,010h,000h,06eh,0a7h	; 65ef  .{00.xY.`.....n.
	defb 074h,000h,030h,000h,030h,06ah,0c3h,024h,025h,022h,006h,066h,0ceh,003h,02ah,035h	; 65ff  t.0.0j.$%".f..*5
	defb 000h,01eh,000h,070h,0fbh,0d0h,003h,018h,070h,068h,028h,0c8h,0afh,006h,053h,017h	; 660f  ...p....ph(...S.
	defb 0e2h,00ch,05dh,02bh,070h,00eh,0afh,013h,0fbh,0a7h,04ah,070h,000h,030h,070h,000h	; 661f  ..]+p.....Jp.0p.
	defb 070h,041h,030h,000h,055h,067h,060h,000h,07eh,010h,070h,000h,020h,013h,0fbh,03eh	; 662f  pA0.Ug`.~.p. ..>
	defb 070h,070h,018h,070h,028h,070h,047h,033h,04fh,070h,070h,000h,070h,010h,06eh,00eh	; 663f  pp.p(pG3Opp.p.n.
	defb 000h,0f6h,020h,013h,02bh,073h,0bfh,0bdh,070h,070h,030h,0afh,020h,010h,04fh,000h	; 664f  .. .+s..pp0. .O.
	defb 033h,0bfh,0b6h,06eh,000h,010h,000h,0abh,0f6h,020h,013h,05ch,019h,073h,000h,018h	; 665f  3..n..... .\.s..
	defb 028h,000h,076h,069h,010h,04fh,025h,0e2h,007h,048h,06eh,0afh,010h,030h,0f0h,030h	; 666f  (.vi.O%..Hn..0.0
	defb 000h,0a7h,04ah,028h,030h,0afh,07eh,078h,010h,04fh,025h,060h,022h,009h,049h,000h	; 667f  ..J(0.~x.O%`".I.
	defb 0a3h,045h,013h,0cbh,0b0h,030h,068h,000h,028h,039h,000h,05fh,010h,04fh,000h,01ah	; 668f  .E...0h.(9._.O..
	defb 071h,042h,000h,0bfh,0b3h,075h,0e3h,0fbh,0afh,03eh,0a5h,070h,000h,030h,000h,020h	; 669f  qB...u...>.p.0.
	defb 014h,05fh,010h,033h,0c6h,078h,006h,000h,0abh,0f6h,020h,013h,0fbh,000h,0d0h,019h	; 66af  ._.3.x.... .....
	defb 003h,0bfh,0bdh,018h,000h,05eh,022h,014h,05fh,025h,0d1h,000h,0c4h,0afh,0abh,0f6h	; 66bf  .....^"._%......
	defb 020h,013h,0fbh,0afh,0a7h,019h,003h,000h,030h,047h,033h,000h,070h,0afh,0bfh,0b9h	; 66cf   .......0G3.p...
	defb 0b0h,0abh,0f6h,020h,013h,0fbh,0b0h,0a7h,04ah,030h,016h,000h,070h,070h,000h,016h	; 66df  ... ....J0..pp..
	defb 070h,0b1h,0abh,0f6h,020h,013h,0fbh,0afh,0d7h,062h,030h,016h,011h,064h,070h,033h	; 66ef  p... ....b0..dp3
	defb 0a0h,0b3h,0abh,045h,055h,0f0h,0afh,039h,030h,018h,028h,047h,033h,000h,055h,0e2h	; 66ff  ...EU..90.(G3.U.
	defb 077h,0b8h,03eh,018h,070h,030h,070h,000h,070h,000h,025h,060h,0b2h,0bfh,0bbh,075h	; 670f  w.>.p0p.p.%`...u
	defb 0a5h,0c0h,0afh,0d0h,003h,058h,068h,067h,020h,014h,070h,070h,0b3h,0a3h,045h,013h	; 671f  .....Xhg .pp..E.
	defb 0cbh,0b0h,070h,030h,070h,017h,05eh,022h,014h,070h,0b3h,0bfh,0b3h,075h,0e3h,0fbh	; 672f  ..p0p.^".p...u..
	defb 0afh,0a0h,003h,018h,070h,000h,030h,037h,033h,0b4h,0abh,0f6h,020h,013h,0fbh,000h	; 673f  ....p.073... ...
	defb 070h,0cdh,075h,073h,070h,018h,058h,000h,070h,0b4h,0abh,0f6h,020h,013h,0fbh,0d0h	; 674f  p.usp.X.p... ...
	defb 019h,0d1h,0a7h,03ah,070h,030h,0b7h,0abh,045h,055h,0f0h,0b1h,03eh,070h,018h,011h	; 675f  ...:p0..EU..>p..
	defb 064h,0b6h,0bfh,0b3h,075h,0e3h,0b1h,0d0h,04ah,028h,047h,033h,0b6h,010h,030h,0f0h	; 676f  d...u...J(G3..0.
	defb 0b1h,0d7h,03ah,030h,0bfh,0b7h,032h,010h,0b4h,0bfh,0bbh,0d6h,0e0h,0d3h,0b0h,0a0h	; 677f  ..:0..2.........
	defb 073h,058h,01eh,0e2h,003h,007h,0b3h,0bfh,0bbh,0d6h,0e0h,0d3h,0cbh,0afh,0d7h,004h	; 678f  sX..............
	defb 028h,030h,041h,030h,0b4h,0bfh,0bbh,0d6h,0e0h,0d3h,0cbh,0afh,0a0h,073h,028h,030h	; 679f  (0A0.........s(0
	defb 018h,037h,013h,010h,070h,0b2h,0a3h,045h,013h,0cbh,0b0h,04eh,000h,030h,018h,0afh	; 67af  .7..p..E...N.0..
	defb 006h,007h,0b2h,0bfh,0bbh,075h,0a5h,0c0h,0b0h,0d7h,03ah,028h,068h,0afh,0beh,004h	; 67bf  .....u....:(h...
	defb 070h,0b0h,0bfh,0bbh,0d6h,0e0h,0d3h,0cbh,0b0h,039h,000h,030h,070h,0b5h,0bfh,0bbh	; 67cf  p........9.0p...
	defb 0d6h,0e0h,0d3h,0cbh,0b0h,0a0h,062h,070h,018h,0b6h,0a3h,045h,013h,0cbh,0b0h,0d7h	; 67df  ......bp...E....
	defb 004h,030h,0b0h,098h,099h,096h,0afh,070h,000h,0bfh,0bbh,075h,0a5h,0c0h,0b1h,039h	; 67ef  .0.....p...u...9
	defb 028h,018h,0b0h,0beh,003h,010h,0b1h,0a3h,045h,013h,0cbh,0b0h,0d7h,04ah,030h,000h	; 67ff  (.......E....J0.
	defb 070h,0afh,088h,089h,086h,0afh,070h,0b4h,0a0h,073h,028h,018h,070h,070h,0b0h,0beh	; 680f  p.....p..s(.pp..
	defb 004h,070h,000h	; 681f

; ----------------------------------------------------------------------
; DATOS m_oeste_11: WEST 11: par 4, 375 metros. 39 filas de 21 casillas
;   0x6822..0x6ad0  (686 bytes)
DATA_m_oeste_11:
	defb 00fh,0a4h,052h,072h,0beh,003h,09ah,074h,03eh,026h,0beh,004h,03eh,04eh,0beh,005h	; 6822  ..Rr...t>&..>N..
	defb 03eh,04eh,000h,0abh,045h,055h,00bh,0b0h,028h,018h,0afh,07ah,05bh,070h,03fh,070h	; 6832  >N..EU..(..z[p?p
	defb 000h,070h,000h,070h,000h,0bfh,0bbh,075h,0a5h,00bh,000h,0a0h,04ah,030h,0afh,008h	; 6842  .p.p...u....J0..
	defb 003h,05bh,070h,010h,070h,070h,04fh,000h,070h,000h,0a3h,045h,013h,000h,0d7h,074h	; 6852  .[p.ppO.p..E...t
	defb 028h,018h,0afh,050h,023h,05ah,02bh,02fh,070h,070h,010h,070h,0b3h,039h,000h,030h	; 6862  (..P#Z+/pp.p.9.0
	defb 000h,070h,07ah,033h,06eh,06fh,069h,000h,072h,009h,02fh,070h,04fh,0b2h,03eh,070h	; 6872  .pz3noi.r./pO.>p
	defb 068h,028h,070h,0c2h,06bh,010h,020h,020h,000h,07ah,064h,009h,000h,010h,000h,0bfh	; 6882  h(p.k.  .zd.....
	defb 0b3h,075h,0e3h,000h,0d0h,003h,070h,030h,000h,0bfh,0b8h,000h,024h,0bfh,0bch,0bfh	; 6892  .u....p0....$...
	defb 0b4h,000h,078h,015h,070h,000h,05fh,000h,0abh,0f6h,020h,0e8h,000h,0a7h,003h,018h	; 68a2  ..x.p._... .....
	defb 028h,0b0h,0a9h,0a0h,007h,000h,078h,079h,0b1h,0abh,045h,055h,00bh,000h,0a7h,04ah	; 68b2  (.....xy..EU...J
	defb 030h,000h,070h,000h,006h,053h,053h,066h,0bfh,0b6h,070h,070h,0b5h,0d7h,04ah,030h	; 68c2  0.p..SSf..pp..J0
	defb 000h,070h,070h,050h,024h,003h,031h,0e2h,077h,070h,0b0h,0bfh,0bbh,075h,0a5h,00bh	; 68d2  .ppP$.1.wp...u..
	defb 000h,039h,000h,030h,000h,070h,070h,000h,016h,05fh,05eh,002h,060h,070h,0b0h,010h	; 68e2  .9.0.pp.._^.`p..
	defb 030h,0f0h,0afh,03eh,0bfh,0bdh,018h,000h,058h,0b0h,070h,070h,0afh,070h,0b0h,0abh	; 68f2  0..>....X.pp.p..
	defb 0f6h,020h,0e8h,000h,0d0h,019h,003h,000h,030h,000h,020h,002h,01eh,01fh,027h,0afh	; 6902  . ......0. ...'.
	defb 070h,0b0h,0abh,045h,055h,00bh,0afh,070h,070h,018h,000h,076h,033h,067h,017h,015h	; 6912  p..EU..pp..v3g..
	defb 010h,0b7h,0a0h,073h,070h,028h,000h,039h,000h,070h,070h,003h,04eh,000h,070h,0b0h	; 6922  ...sp(.9.pp.N.p.
	defb 0bfh,0bbh,075h,0a5h,00bh,000h,04eh,000h,028h,030h,070h,039h,020h,014h,070h,000h	; 6932  ..u...N.(0p9 .p.
	defb 049h,0b2h,0a3h,045h,013h,0b0h,028h,030h,068h,058h,000h,076h,033h,000h,033h,0c6h	; 6942  I..E..(0hX.v3.3.
	defb 070h,0b7h,030h,018h,000h,030h,070h,028h,020h,014h,025h,0e2h,077h,0b1h,0bfh,0b3h	; 6952  p.0..0p( .%.w...
	defb 075h,0e3h,0afh,03eh,068h,000h,070h,018h,066h,030h,006h,033h,070h,025h,060h,066h	; 6962  u..>h.p.f0.3p%`f
	defb 0b0h,0abh,0f6h,020h,0e8h,008h,0d0h,073h,0bfh,0bdh,075h,003h,016h,018h,0afh,070h	; 6972  ... ...s..u....p
	defb 070h,000h,066h,0b1h,0abh,0f6h,020h,0e2h,0e8h,0a7h,019h,0d1h,007h,000h,028h,070h	; 6982  p.f... .......(p
	defb 000h,070h,0b5h,0abh,0f6h,010h,020h,0e8h,0afh,04eh,000h,030h,0b0h,070h,0b5h,0abh	; 6992  .p.... ..N.0.p..
	defb 06fh,045h,055h,00bh,000h,049h,000h,030h,0afh,070h,070h,0b6h,0bfh,0bbh,075h,0a5h	; 69a2  oEU..I.0.pp...u.
	defb 00bh,000h,070h,070h,030h,017h,000h,070h,0afh,067h,0b3h,0bfh,0bbh,0d6h,0e0h,018h	; 69b2  ..pp0..p.g......
	defb 000h,0a0h,073h,058h,068h,0a0h,003h,000h,065h,010h,067h,0b2h,0bfh,0bbh,0d6h,0e0h	; 69c2  ..sXh...e.g.....
	defb 018h,0d7h,0e9h,004h,028h,030h,070h,0e1h,024h,000h,003h,077h,0b2h,0bfh,0bbh,0d6h	; 69d2  ....(0p.$..w....
	defb 0e0h,0bfh,0b8h,0e9h,05bh,04dh,028h,030h,018h,0afh,04fh,070h,000h,070h,0b1h,0bfh	; 69e2  ....[M(0..Op.p..
	defb 0bbh,0d6h,0e0h,018h,04eh,04dh,030h,000h,030h,068h,0b0h,010h,070h,000h,070h,0b1h	; 69f2  ....NM0.0h..p.p.
	defb 0a3h,045h,013h,000h,03eh,000h,068h,028h,068h,070h,0afh,020h,079h,056h,010h,070h	; 6a02  .E..>.h(hp. yV.p
	defb 00ch,0b0h,0bfh,0b3h,075h,0e3h,000h,0d0h,003h,070h,030h,058h,0b0h,006h,027h,027h	; 6a12  ....u....p0X..''
	defb 00bh,00ch,0bfh,0b4h,0b0h,0abh,0f6h,020h,0e8h,000h,0a7h,04ah,018h,030h,070h,03fh	; 6a22  ....... ...J.0p?
	defb 000h,070h,070h,04fh,003h,0bfh,0bah,00fh,0b1h,0abh,045h,055h,00bh,0b0h,018h,070h	; 6a32  .ppO......EU...p
	defb 010h,0afh,0dbh,040h,000h,003h,0f8h,0b1h,0bfh,0bbh,075h,0a5h,00bh,0d7h,04ah,028h	; 6a42  ...@......u...J(
	defb 03fh,03fh,02fh,03fh,03fh,0e4h,0afh,011h,004h,0b0h,0bfh,0bbh,0d6h,0e0h,018h,0a0h	; 6a52  ??/??...........
	defb 073h,028h,030h,010h,010h,000h,0beh,003h,010h,045h,000h,0efh,0b0h,0bfh,0bbh,0d6h	; 6a62  s(0......E......
	defb 0e0h,018h,0a0h,004h,028h,030h,018h,05fh,02fh,000h,02fh,02fh,0f4h,045h,000h,044h	; 6a72  ....(0._/.//.E.D
	defb 001h,0afh,0a3h,045h,013h,000h,04eh,070h,030h,018h,000h,070h,098h,099h,096h,0b0h	; 6a82  ...E..Np0..p....
	defb 0a9h,0a9h,0edh,0afh,0bfh,0b3h,075h,0e3h,000h,03eh,000h,030h,0b0h,0beh,003h,010h	; 6a92  ......u..>.0....
	defb 000h,00eh,000h,002h,010h,010h,0afh,0abh,045h,055h,000h,0d0h,03ah,030h,028h,0afh	; 6aa2  ........EU..:0(.
	defb 088h,089h,086h,000h,00eh,0a7h,003h,0bfh,0b6h,0bfh,0b9h,0afh,0bfh,0bbh,075h,0a5h	; 6ab2  ..............u.
	defb 000h,0d7h,03ah,018h,030h,0afh,0beh,004h,070h,0beh,003h,010h,070h,051h	; 6ac2  ..:.0...p...pQ

; ----------------------------------------------------------------------
; DATOS m_oeste_10: WEST 10: par 3, 179 metros. 27 filas de 21 casillas
;   0x6ad0..0x6cb5  (485 bytes)
DATA_m_oeste_10:
	defb 00fh,0bfh,0b4h,062h,082h,09ah,09ah,04ah,03eh,03eh,016h,04eh,03eh,03eh,04eh,03eh	; 6ad0  ...b...J>>.N>>N>
	defb 04eh,0beh,004h,03eh,04eh,000h,010h,030h,0f0h,0fbh,000h,0d0h,074h,000h,030h,0b0h	; 6ae0  N..>N..0....t.0.
	defb 070h,000h,070h,000h,070h,0afh,058h,000h,0abh,045h,055h,0f0h,0afh,0d0h,04ah,018h	; 6af0  p.p.p.X..EU...J.
	defb 070h,0afh,034h,035h,026h,000h,070h,070h,000h,030h,000h,0bfh,0bbh,075h,0a5h,00bh	; 6b00  p.45&.pp.0...u..
	defb 0afh,0d7h,04ah,028h,000h,070h,000h,0bfh,0b3h,020h,001h,000h,070h,000h,028h,068h	; 6b10  ..J(.p... ..p.(h
	defb 000h,0a3h,045h,013h,0afh,0a0h,003h,028h,030h,000h,070h,000h,0a3h,030h,005h,000h	; 6b20  ..E....(0.p..0..
	defb 070h,058h,030h,0b4h,04eh,070h,030h,018h,028h,000h,070h,099h,098h,022h,070h,000h	; 6b30  pX0.Np0.(.p.."p.
	defb 030h,018h,0afh,0bfh,0b3h,075h,0e3h,0fbh,000h,03eh,0bfh,0bdh,0a5h,000h,030h,000h	; 6b40  0....u...>....0.
	defb 072h,019h,019h,003h,0cdh,000h,068h,000h,072h,000h,0abh,0f6h,020h,013h,0fbh,0d0h	; 6b50  r.....h.r... ...
	defb 019h,019h,003h,018h,070h,007h,0afh,0a7h,019h,074h,0cdh,075h,0a6h,0afh,0abh,0f6h	; 6b60  ....p....t.u....
	defb 020h,013h,0fbh,0afh,0a7h,074h,0cdh,070h,0b1h,0d0h,019h,0d1h,0b1h,0abh,0f6h,020h	; 6b70   ....t.p.......
	defb 013h,008h,0afh,0d0h,019h,0d1h,008h,008h,0fbh,0b6h,0abh,0f6h,020h,0e2h,0e8h,0beh	; 6b80  ............ ...
	defb 003h,008h,0ebh,0e2h,0e2h,013h,0beh,003h,008h,0b0h,071h,082h,070h,000h,0abh,0f6h	; 6b90  ..........q.p...
	defb 010h,020h,0beh,003h,0e2h,0f1h,010h,010h,020h,0e2h,0e2h,0e0h,0afh,071h,011h,0e1h	; 6ba0  . ...... ....q..
	defb 004h,070h,000h,0abh,06fh,0f6h,0beh,003h,010h,023h,06fh,06fh,0f6h,010h,0e0h,055h	; 6bb0  .p..o....#oo...U
	defb 0afh,004h,021h,052h,035h,011h,070h,0afh,0abh,01eh,01fh,06fh,0ach,0afh,0abh,0d4h	; 6bc0  ..!R5.p....o....
	defb 003h,0bfh,0b3h,0cbh,0d7h,034h,0beh,003h,070h,020h,004h,070h,071h,070h,004h,004h	; 6bd0  .....4..p .pqp..
	defb 071h,082h,070h,071h,070h,0c8h,0e9h,0e7h,022h,003h,0beh,005h,070h,035h,013h,010h	; 6be0  q.pqp..."...p5..
	defb 010h,044h,0f0h,0f0h,0f7h,013h,005h,002h,000h,025h,04dh,04dh,000h,0beh,006h,070h	; 6bf0  .D.......%MM...p
	defb 052h,050h,051h,062h,0f6h,0f2h,027h,052h,035h,013h,0f1h,030h,0b0h,070h,0b1h,070h	; 6c00  RPQb..'R5..0.p.p
	defb 000h,070h,000h,062h,013h,013h,075h,070h,070h,046h,0e1h,051h,0b2h,04fh,0b0h,070h	; 6c10  .p.b..uppF.Q.O.p
	defb 000h,070h,070h,020h,051h,08eh,0e9h,096h,066h,052h,070h,0afh,070h,0afh,010h,000h	; 6c20  .pp Q...fRp.p...
	defb 070h,000h,070h,0b0h,070h,000h,0beh,003h,010h,0afh,070h,000h,03fh,070h,070h,000h	; 6c30  p.p.p.....p.?pp.
	defb 05fh,000h,070h,000h,070h,0b0h,070h,070h,0f8h,0f9h,0f6h,070h,070h,03fh,070h,010h	; 6c40  _.p.p.pp...pp?p.
	defb 000h,070h,03fh,070h,03fh,000h,070h,070h,000h,0beh,006h,070h,000h,070h,000h,010h	; 6c50  .p?p?.pp...p.p..
	defb 000h,05fh,04fh,000h,010h,03fh,010h,000h,070h,070h,000h,0beh,006h,070h,000h,070h	; 6c60  ._O..?..pp...p.p
	defb 070h,02fh,04fh,070h,010h,03fh,02fh,010h,02fh,0afh,070h,0afh,0beh,004h,070h,000h	; 6c70  p/Op.?/./.p...p.
	defb 070h,03fh,000h,03fh,010h,000h,02fh,010h,000h,02fh,000h,070h,070h,0afh,070h,0b1h	; 6c80  p?.?../../.pp.p.
	defb 070h,000h,010h,000h,010h,02fh,0afh,02fh,000h,03fh,000h,070h,0b0h,070h,000h,070h	; 6c90  p...././.?.p.p.p
	defb 0afh,070h,000h,010h,000h,02fh,0b2h,010h,000h,070h,0afh,070h,070h,000h,070h,0afh	; 6ca0  .p.../...p.pp.p.
	defb 070h,000h,010h,0b1h,000h	; 6cb0

; ----------------------------------------------------------------------
; DATOS resto_b07_2: Restos: lo que habia en la memoria al preparar la ROM.
;   Nada los lee
;   0x6cb5..0x6d00  (75 bytes)
DATA_resto_b07_2:
	defb 015h,010h,018h,0cfh,000h,025h,0ceh,0f1h,08fh,0afh,010h,035h,010h,0afh,070h,002h	; 6cb5  .....%.....5..p.
	defb 056h,056h,026h,022h,077h,002h,0d1h,025h,0ceh,0f1h,023h,0afh,03fh,02ch,05bh,02dh	; 6cc5  VV&"w..%..#.?,[-
	defb 0afh,006h,0beh,004h,027h,036h,075h,0a6h,000h,02ah,0e7h,025h,0ach,0afh,010h,0afh	; 6cd5  ....'6u..*.%....
	defb 070h,000h,0e8h,0e9h,0e6h,0afh,070h,0cah,0d1h,0b5h,02fh,0b1h,0beh,003h,010h,0b0h	; 6ce5  p.....p.../.....
	defb 0cfh,0afh,025h,0e4h,016h,006h,0b0h,03fh,0afh,070h,000h	; 6cf5  ..%....?.p.

; ======================================================================
; CODIGO 0x6d00..0x6e33  (307 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== QUE HAY DEBAJO DE LA BOLA =====
; ----------------------------------------------------------------------
e_terreno_hoyo:
	jp terreno_hoyo		;6d00   ; b y HL, el sitio
e_terreno_green:
	jp terreno_green		;6d03   ; lo mismo, en la vista de cerca
terreno_hoyo:		; B y HL, el sitio; C, la altura. A: 1 calle, 2 rough... Acarreo si le da a un arbol
	call terreno_de		;6d06   ; la casilla, y lo que es
	cp 009h		;6d09   ; hasta 8, el suelo y ya esta
	jp c,terreno_bien		;6d0b   ; sin acarreo
	call es_copa		;6d0e   ; 0A, 0C y 0E: la copa de un arbol, segun en que suelo
	ld d,a			;6d11
	jp z,terreno_hoyo_copa		;6d12   ; a ver si la altura le vale
	ld a,00eh		;6d15   ; a mas de 14, solo cuenta el suelo
	cp c			;6d17
	ld a,d			;6d18
	jp c,terreno_hoyo_suelo		;6d19   ; el que tape el arbol
	call es_tronco		;6d1c   ; con altura, mira tambien donde se ve la bola
	jp nz,terreno_hoyo_suelo		;6d1f   ; el que tape el arbol
	push hl			;6d22
	push de			;6d23
	ld e,c			;6d24
	ld d,000h		;6d25
	and a			;6d27
	sbc hl,de		;6d28   ; donde se ve la bola, no donde esta
	call terreno_de		;6d2a   ; la casilla, y lo que es
	pop de			;6d2d
	pop hl			;6d2e
	call es_tronco		;6d2f   ; z si lo es
	jp nz,terreno_hoyo_suelo		;6d32   ; el que tape el arbol
	call suelo_del_tronco		;6d35   ; el que hay al pie
	jp terreno_arbol		;6d38   ; con acarreo
terreno_hoyo_suelo:		; El que tape el arbol
	ld a,d			;6d3b
	call suelo_del_tronco		;6d3c   ; el que hay al pie
	call suelo_de_la_copa		;6d3f   ; el que hay debajo
	jp terreno_bien		;6d42   ; sin acarreo
terreno_hoyo_copa:		; A ver si la altura le vale
	inc c			;6d45
	dec c			;6d46
	jp z,terreno_hoyo_suelo		;6d47   ; el que tape el arbol
	ld a,00eh		;6d4a   ; a 14 puntos o mas pasa por encima
	cp c			;6d4c
	jp c,terreno_hoyo_suelo		;6d4d   ; el que tape el arbol
	push hl			;6d50
	push de			;6d51
	ld e,c			;6d52
	ld d,000h		;6d53
	and a			;6d55
	sbc hl,de		;6d56   ; lo mismo
	call terreno_de		;6d58   ; la casilla, y lo que es
	pop de			;6d5b
	pop hl			;6d5c
	call es_tronco		;6d5d   ; z si lo es
	jp nz,terreno_hoyo_suelo		;6d60   ; el que tape el arbol
	ld a,006h		;6d63   ; un arbol
	jr terreno_arbol		;6d65   ; le ha dado: 6
terreno_bien:		; Sin acarreo
	and a			;6d67
	ret			;6d68
terreno_arbol:		; Con acarreo
	scf			;6d69   ; le ha dado
	ret			;6d6a
es_copa:		; Z si lo es
	cp 00ah		;6d6b
	ret z			;6d6d
	cp 00ch		;6d6e
	ret z			;6d70
	cp 00eh		;6d71
	ret			;6d73
es_tronco:		; Z si lo es
	cp 00bh		;6d74
	ret z			;6d76
	cp 00dh		;6d77
	ret z			;6d79
	cp 00fh		;6d7a
	ret			;6d7c
suelo_del_tronco:		; El que hay al pie
	cp 00bh		;6d7d
	jr z,es_arena		;6d7f   ; 3
	cp 00dh		;6d81
	jr z,es_calle		;6d83   ; 0
	cp 00fh		;6d85
	ret nz			;6d87
es_rough:		; 2
	ld a,002h		;6d88
	ret			;6d8a
es_calle:		; 0
	ld a,000h		;6d8b
	ret			;6d8d
es_arena:		; 3
	ld a,003h		;6d8e
	ret			;6d90
suelo_de_la_copa:		; El que hay debajo
	cp 00ah		;6d91
	jr z,es_arena		;6d93   ; 3
	cp 00ch		;6d95
	jr z,es_calle		;6d97   ; 0
	cp 00eh		;6d99
	ret nz			;6d9b
	jr es_rough		;6d9c   ; 2
terreno_de:		; La casilla, y lo que es
	push de			;6d9e
	ld de,06e33h		;6d9f   ; la tabla de EAST
	ld a,(0d07ch)		;6da2   ; los dibujos de EAST y los de WEST no valen lo mismo
	and a			;6da5   ; ¿EAST?
	jr z,terreno_de_casilla		;6da6   ; en la tabla del campo
	ld de,06f33h		;6da8   ; la de WEST
terreno_de_casilla:		; En la tabla del campo
	push bc			;6dab
	push hl			;6dac
	push de			;6dad
	call casilla_de		;6dae   ; HL = fila por 21 mas columna
	ld de,0c0f6h		;6db1   ; 0xC0F6 el mapa del hoyo, en filas de 21
	add hl,de			;6db4
	ld a,(hl)			;6db5
	ld e,a			;6db6
	ld d,000h		;6db7
	pop hl			;6db9
	add hl,de			;6dba
	ld a,(hl)			;6dbb
	pop hl			;6dbc
	pop bc			;6dbd
	pop de			;6dbe
	cp 010h		;6dbf   ; de 10 en adelante, la casilla tiene de todo: hay que mirar dentro
	ret c			;6dc1
	ld de,07033h		;6dc2   ; las que van a trozos
	jp terreno_dentro		;6dc5   ; cada casilla partida en 4 x 4 trozos de dos puntos
casilla_de:		; HL = fila por 21 mas columna
	push af			;6dc8
	push de			;6dc9
	ld a,b			;6dca
	and 0f8h		;6dcb   ; en filas de ocho lineas
	rra			;6dcd   ; entre 2
	rra			;6dce   ; entre 4
	rra			;6dcf   ; entre 8
	push af			;6dd0
	ld a,l			;6dd1
	and 0f8h		;6dd2
	rr h		;6dd4
	rra			;6dd6   ; entre 2
	rra			;6dd7   ; entre 4
	rra			;6dd8   ; entre 8
	ld e,a			;6dd9
	ld d,000h		;6dda
	ld h,d			;6ddc
	ld l,e			;6ddd
	add hl,hl			;6dde   ; x2
	add hl,hl			;6ddf   ; x4
	add hl,de			;6de0   ; por 5
	ex de,hl			;6de1
	add hl,hl			;6de2   ; x2
	add hl,hl			;6de3   ; x4
	add hl,hl			;6de4   ; x8
	add hl,hl			;6de5   ; x16
	add hl,de			;6de6   ; por 21
	pop de			;6de7
	ld e,d			;6de8
	ld d,000h		;6de9
	add hl,de			;6deb
	pop de			;6dec
	pop af			;6ded
	ret			;6dee
terreno_dentro:		; Cada casilla partida en 4 x 4 trozos de dos puntos
	push hl			;6def
	push de			;6df0
	sub 010h		;6df1   ; cual de ellas
	ld e,a			;6df3
	ld d,000h		;6df4
	ex de,hl			;6df6
	add hl,hl			;6df7   ; x2
	add hl,hl			;6df8   ; x4
	add hl,hl			;6df9   ; x8
	add hl,hl			;6dfa   ; x16
	ld a,e			;6dfb
	and 006h		;6dfc   ; de dos en dos puntos
	add a,a			;6dfe   ; x2
	ld e,a			;6dff
	ld a,b			;6e00
	and 006h		;6e01   ; de dos en dos lineas
	rra			;6e03
	add a,e			;6e04
	ld e,a			;6e05
	ld d,000h		;6e06
	add hl,de			;6e08
	pop de			;6e09
	add hl,de			;6e0a
	ld a,(hl)			;6e0b
	pop hl			;6e0c
	ret			;6e0d
terreno_green:		; Lo mismo, en la vista de cerca
	ld de,07a13h		;6e0e
	push bc			;6e11
	push hl			;6e12
	push de			;6e13
	ld b,h			;6e14
	ld h,000h		;6e15
	call casilla_de		;6e17   ; HL = fila por 21 mas columna
	ld de,0d3b9h		;6e1a   ; 0xD3B9 el mapa del green, de cerca
	add hl,de			;6e1d
	ld a,(hl)			;6e1e
	ld e,a			;6e1f
	ld d,000h		;6e20
	pop hl			;6e22
	add hl,de			;6e23
	ld a,(hl)			;6e24
	pop hl			;6e25
	pop bc			;6e26
	cp 010h		;6e27   ; lisa?
	ret c			;6e29
	ld de,07b13h		;6e2a
	ld b,h			;6e2d
	ld h,000h		;6e2e
	jp terreno_dentro		;6e30   ; cada casilla partida en 4 x 4 trozos de dos puntos

; ----------------------------------------------------------------------
; DATOS t_terreno_este: Que es cada casilla de EAST: 0 calle, 2 rough, 3
;   arena, 4 agua, 5 fuera... o, de 10 en adelante, cual de las que van a
;   trozos
;   0x6e33..0x6f33  (256 bytes)
DATA_t_terreno_este:
	defb 010h,011h,012h,013h,005h,005h,014h,0a3h,087h,088h,015h,016h,017h,018h,019h,004h	; 6e33  ................
	defb 01ah,01bh,01ch,01dh,01eh,01eh,00fh,0a4h,089h,08ah,01fh,020h,021h,022h,023h,0adh	; 6e43  ........... !"#.
	defb 005h,024h,002h,025h,026h,005h,027h,0a5h,0a6h,0a7h,0a1h,007h,0a2h,002h,028h,002h	; 6e53  .$.%&.'.......(.
	defb 01eh,029h,02ah,02bh,02ch,0ffh,02dh,02eh,02fh,030h,0a8h,001h,001h,001h,002h,000h	; 6e63  .)*+,.-./0......
	defb 031h,005h,032h,033h,034h,035h,036h,037h,038h,039h,0a9h,001h,001h,001h,002h,000h	; 6e73  1.23456789......
	defb 03ah,03bh,03ch,003h,03dh,03eh,03fh,003h,040h,041h,042h,043h,044h,045h,046h,047h	; 6e83  :.<.=>?.@ABCDEFG
	defb 048h,049h,04ah,04bh,04ch,04dh,04eh,04fh,050h,051h,052h,053h,054h,055h,056h,057h	; 6e93  HIJKLMNOPQRSTUVW
	defb 058h,059h,05ah,002h,002h,002h,05bh,05ch,05dh,05eh,0aah,0abh,004h,004h,004h,0ffh	; 6ea3  XYZ...[\]^......
	defb 05fh,060h,061h,002h,002h,002h,062h,063h,064h,065h,0ach,0ffh,0ffh,0ffh,004h,002h	; 6eb3  _`a...bcde......
	defb 066h,004h,004h,005h,005h,005h,002h,002h,002h,0ffh,0ffh,0ffh,0ffh,0ffh,002h,002h	; 6ec3  f...............
	defb 067h,002h,068h,069h,06ah,002h,002h,002h,002h,002h,002h,005h,005h,005h,005h,006h	; 6ed3  g.hij...........
	defb 004h,06bh,06ch,06dh,06eh,005h,005h,002h,002h,002h,002h,005h,005h,005h,005h,004h	; 6ee3  .klmn...........
	defb 004h,06fh,070h,071h,072h,073h,074h,003h,003h,075h,076h,005h,005h,005h,005h,004h	; 6ef3  .opqrst..uv.....
	defb 002h,002h,002h,077h,078h,079h,07ah,003h,003h,07bh,07ch,07dh,003h,003h,003h,003h	; 6f03  ...wxyz..{|}....
	defb 005h,005h,005h,005h,005h,07eh,005h,005h,005h,07fh,080h,081h,003h,003h,003h,003h	; 6f13  .....~..........
	defb 005h,005h,005h,005h,005h,082h,083h,084h,085h,086h,002h,002h,003h,003h,003h,003h	; 6f23  ................

; ----------------------------------------------------------------------
; DATOS t_terreno_oeste: Lo mismo, de WEST
;   0x6f33..0x7033  (256 bytes)
DATA_t_terreno_oeste:
	defb 010h,011h,012h,013h,005h,005h,014h,002h,087h,088h,015h,016h,017h,018h,019h,004h	; 6f33  ................
	defb 01ah,01bh,01ch,01dh,01eh,01eh,00fh,004h,089h,08ah,01fh,020h,021h,022h,023h,0adh	; 6f43  ........... !"#.
	defb 005h,024h,002h,025h,026h,005h,027h,004h,002h,002h,0a1h,007h,0a2h,002h,028h,002h	; 6f53  .$.%&.'.......(.
	defb 01eh,029h,02ah,02bh,02ch,0ffh,02dh,02eh,02fh,030h,08bh,08ch,08dh,08eh,002h,000h	; 6f63  .)*+,.-./0......
	defb 031h,005h,032h,033h,034h,035h,036h,037h,038h,039h,08fh,090h,091h,092h,002h,000h	; 6f73  1.23456789......
	defb 03ah,003h,004h,003h,03dh,03eh,03fh,003h,040h,041h,042h,043h,044h,045h,046h,047h	; 6f83  :...=>?.@ABCDEFG
	defb 004h,003h,004h,04bh,04ch,04dh,04eh,04fh,050h,051h,052h,053h,054h,055h,056h,057h	; 6f93  ...KLMNOPQRSTUVW
	defb 004h,093h,094h,095h,096h,002h,05bh,05ch,05dh,05eh,097h,098h,004h,004h,004h,004h	; 6fa3  ......[\]^......
	defb 004h,099h,09ah,09bh,09ch,002h,062h,063h,064h,065h,09dh,09eh,004h,004h,004h,004h	; 6fb3  ......bcde......
	defb 004h,003h,003h,004h,09fh,003h,004h,0a8h,0a9h,004h,003h,002h,002h,002h,002h,06dh	; 6fc3  ...............m
	defb 067h,002h,068h,004h,004h,004h,001h,001h,001h,0a3h,002h,002h,0aah,0abh,005h,003h	; 6fd3  g.h.............
	defb 004h,06bh,06ch,004h,004h,004h,001h,001h,001h,0a4h,002h,002h,0ach,0ffh,005h,003h	; 6fe3  .kl.............
	defb 004h,06fh,070h,071h,072h,073h,074h,003h,003h,075h,076h,0a5h,0a6h,0a7h,005h,004h	; 6ff3  .opqrst..uv.....
	defb 002h,002h,002h,077h,078h,079h,07ah,003h,003h,07bh,07ch,07dh,003h,003h,003h,003h	; 7003  ...wxyz..{|}....
	defb 005h,005h,005h,005h,005h,07eh,005h,005h,005h,07fh,080h,081h,003h,003h,003h,003h	; 7013  .....~..........
	defb 005h,005h,005h,005h,005h,082h,083h,084h,085h,086h,002h,002h,003h,003h,003h,003h	; 7023  ................

; ----------------------------------------------------------------------
; DATOS t_trozos: Las que van a trozos: 16 por casilla
;   0x7033..0x7a13  (2528 bytes)
DATA_t_trozos:
	defb 000h,00dh,00dh,000h,000h,00dh,00dh,000h,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh	; 7033  ................
	defb 002h,00fh,00fh,002h,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 7043  ................
	defb 00fh,00fh,00fh,00fh,002h,00fh,00fh,00fh,002h,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 7053  ................
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,002h,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 7063  ................
	defb 00fh,00fh,00fh,00fh,002h,00fh,00fh,002h,002h,00fh,00fh,002h,00fh,00fh,00fh,00fh	; 7073  ................
	defb 002h,002h,002h,002h,002h,002h,002h,002h,002h,007h,007h,007h,002h,007h,007h,007h	; 7083  ................
	defb 002h,002h,002h,002h,002h,002h,002h,002h,007h,007h,007h,007h,007h,007h,007h,007h	; 7093  ................
	defb 002h,002h,002h,002h,002h,002h,002h,002h,007h,002h,002h,002h,007h,002h,002h,002h	; 70a3  ................
	defb 000h,000h,000h,002h,000h,002h,002h,002h,000h,002h,002h,002h,002h,002h,002h,002h	; 70b3  ................
	defb 002h,000h,000h,000h,002h,002h,002h,000h,002h,002h,002h,000h,002h,002h,002h,002h	; 70c3  ................
	defb 00dh,00dh,00dh,00dh,000h,00dh,00dh,000h,00ch,00dh,00dh,00ch,00ch,00ch,00ch,00ch	; 70d3  ................
	defb 00fh,00fh,00fh,00fh,002h,00fh,00fh,002h,00eh,00fh,00fh,00eh,00eh,00eh,00eh,00eh	; 70e3  ................
	defb 00fh,00fh,00fh,00fh,002h,00fh,00fh,00eh,00eh,00fh,00fh,00eh,00eh,00eh,00eh,00eh	; 70f3  ................
	defb 00fh,00fh,00fh,00fh,00fh,00eh,00eh,002h,00eh,00fh,00fh,00eh,00eh,00eh,00eh,00eh	; 7103  ................
	defb 00fh,00fh,00fh,00fh,00fh,00eh,00eh,00fh,00eh,00fh,00fh,00eh,00eh,00eh,00eh,00eh	; 7113  ................
	defb 002h,007h,007h,007h,002h,007h,007h,007h,002h,007h,007h,007h,002h,002h,002h,002h	; 7123  ................
	defb 007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,002h,002h,002h,002h	; 7133  ................
	defb 007h,002h,002h,002h,007h,002h,002h,002h,007h,002h,002h,002h,002h,002h,002h,002h	; 7143  ................
	defb 002h,002h,002h,002h,000h,002h,002h,002h,000h,002h,002h,002h,000h,000h,000h,002h	; 7153  ................
	defb 002h,002h,002h,002h,002h,002h,002h,000h,002h,002h,002h,000h,002h,000h,000h,000h	; 7163  ................
	defb 000h,00dh,00dh,000h,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh	; 7173  ................
	defb 002h,00fh,00fh,002h,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 7183  ................
	defb 000h,00dh,00dh,000h,000h,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh	; 7193  ................
	defb 00fh,00fh,00fh,00fh,002h,00fh,00fh,002h,00eh,00fh,00fh,00eh,00eh,00eh,00eh,00eh	; 71a3  ................
	defb 000h,002h,002h,002h,000h,002h,002h,002h,000h,002h,002h,002h,000h,002h,002h,002h	; 71b3  ................
	defb 00fh,00fh,00fh,002h,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 71c3  ................
	defb 002h,002h,002h,002h,002h,00fh,00fh,002h,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 71d3  ................
	defb 00eh,00eh,00eh,00eh,002h,00eh,00eh,002h,002h,002h,002h,002h,002h,002h,002h,002h	; 71e3  ................
	defb 000h,00dh,00dh,000h,000h,00dh,00dh,000h,00ch,00dh,00dh,00ch,00ch,00ch,00ch,00ch	; 71f3  ................
	defb 002h,002h,002h,002h,002h,002h,003h,003h,002h,003h,003h,003h,003h,003h,003h,003h	; 7203  ................
	defb 002h,002h,002h,002h,003h,003h,002h,002h,003h,003h,003h,002h,003h,003h,003h,003h	; 7213  ................
	defb 002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,000h,002h,002h,002h,000h	; 7223  ................
	defb 002h,002h,002h,002h,002h,002h,002h,002h,000h,002h,002h,002h,000h,002h,002h,002h	; 7233  ................
	defb 002h,00fh,00fh,002h,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,002h	; 7243  ................
	defb 002h,00fh,00fh,002h,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 7253  ................
	defb 002h,003h,003h,002h,002h,003h,003h,002h,002h,003h,003h,002h,002h,003h,003h,002h	; 7263  ................
	defb 002h,002h,002h,002h,002h,002h,002h,003h,002h,002h,003h,003h,002h,003h,003h,003h	; 7273  ................
	defb 002h,002h,002h,002h,003h,003h,002h,002h,003h,003h,003h,002h,003h,003h,003h,002h	; 7283  ................
	defb 002h,003h,003h,003h,002h,003h,003h,003h,002h,002h,003h,003h,002h,002h,002h,002h	; 7293  ................
	defb 003h,003h,003h,002h,003h,003h,003h,002h,003h,003h,002h,002h,002h,002h,002h,002h	; 72a3  ................
	defb 002h,002h,002h,000h,002h,002h,002h,000h,002h,002h,002h,002h,002h,002h,002h,002h	; 72b3  ................
	defb 000h,002h,002h,002h,000h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h	; 72c3  ................
	defb 002h,00fh,00fh,002h,002h,00fh,00fh,002h,00eh,00fh,00fh,00eh,00eh,00eh,00eh,00eh	; 72d3  ................
	defb 002h,002h,002h,002h,002h,002h,002h,004h,002h,002h,002h,002h,002h,002h,002h,004h	; 72e3  ................
	defb 002h,002h,002h,002h,004h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h	; 72f3  ................
	defb 002h,003h,003h,003h,002h,002h,003h,003h,002h,002h,003h,003h,002h,002h,002h,002h	; 7303  ................
	defb 003h,003h,003h,002h,003h,003h,003h,002h,003h,003h,002h,002h,002h,002h,002h,002h	; 7313  ................
	defb 003h,002h,002h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h	; 7323  ................
	defb 002h,002h,002h,002h,002h,002h,002h,002h,000h,002h,002h,000h,000h,000h,000h,000h	; 7333  ................
	defb 000h,000h,002h,002h,000h,000h,002h,002h,000h,000h,002h,002h,000h,000h,002h,002h	; 7343  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,002h,000h,000h,002h,002h	; 7353  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,002h,000h,000h,000h,002h,002h,000h,000h	; 7363  ................
	defb 002h,002h,002h,002h,002h,002h,002h,004h,002h,002h,002h,002h,002h,002h,002h,004h	; 7373  ................
	defb 002h,002h,002h,002h,004h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h	; 7383  ................
	defb 002h,002h,002h,002h,002h,002h,004h,004h,002h,004h,004h,004h,004h,004h,004h,004h	; 7393  ................
	defb 002h,002h,002h,002h,004h,004h,002h,002h,004h,004h,002h,002h,004h,004h,004h,002h	; 73a3  ................
	defb 004h,004h,004h,002h,004h,002h,002h,002h,004h,002h,002h,002h,002h,002h,002h,002h	; 73b3  ................
	defb 002h,004h,002h,004h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h	; 73c3  ................
	defb 002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,004h,004h,002h,004h	; 73d3  ................
	defb 002h,003h,003h,003h,002h,003h,003h,003h,002h,003h,003h,003h,002h,002h,002h,003h	; 73e3  ................
	defb 002h,003h,003h,002h,003h,003h,003h,003h,003h,003h,003h,003h,002h,002h,003h,003h	; 73f3  ................
	defb 003h,003h,002h,002h,003h,003h,003h,002h,003h,003h,003h,002h,002h,003h,002h,002h	; 7403  ................
	defb 002h,003h,003h,003h,002h,003h,003h,003h,003h,003h,003h,003h,002h,003h,003h,003h	; 7413  ................
	defb 003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,002h,002h,002h,002h	; 7423  ................
	defb 002h,002h,002h,000h,002h,002h,002h,000h,002h,002h,002h,000h,002h,002h,000h,000h	; 7433  ................
	defb 000h,000h,000h,000h,000h,000h,002h,000h,002h,002h,002h,002h,002h,002h,002h,002h	; 7443  ................
	defb 000h,000h,002h,002h,000h,000h,000h,002h,000h,000h,000h,002h,000h,000h,000h,000h	; 7453  ................
	defb 002h,002h,000h,000h,002h,000h,000h,000h,002h,000h,000h,000h,000h,000h,000h,000h	; 7463  ................
	defb 002h,003h,002h,003h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h	; 7473  ................
	defb 002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,004h,004h,002h,004h	; 7483  ................
	defb 002h,004h,004h,004h,002h,002h,004h,004h,002h,002h,004h,004h,002h,002h,002h,002h	; 7493  ................
	defb 004h,004h,004h,002h,004h,004h,002h,002h,004h,004h,002h,002h,004h,002h,002h,002h	; 74a3  ................
	defb 004h,002h,002h,002h,004h,002h,002h,002h,004h,004h,002h,002h,004h,004h,004h,004h	; 74b3  ................
	defb 002h,002h,002h,004h,002h,004h,004h,004h,002h,004h,004h,004h,004h,004h,004h,004h	; 74c3  ................
	defb 004h,002h,002h,002h,004h,004h,002h,002h,004h,004h,004h,002h,004h,004h,004h,002h	; 74d3  ................
	defb 002h,003h,003h,003h,002h,003h,003h,003h,002h,003h,003h,003h,002h,003h,003h,003h	; 74e3  ................
	defb 003h,003h,003h,002h,003h,003h,003h,003h,002h,003h,003h,002h,003h,003h,003h,002h	; 74f3  ................
	defb 000h,000h,002h,002h,000h,002h,002h,002h,000h,002h,002h,002h,002h,002h,002h,002h	; 7503  ................
	defb 002h,002h,000h,000h,002h,002h,002h,000h,002h,002h,002h,002h,002h,002h,002h,002h	; 7513  ................
	defb 002h,004h,004h,004h,002h,002h,004h,004h,002h,002h,002h,004h,002h,002h,002h,002h	; 7523  ................
	defb 002h,004h,004h,004h,002h,004h,004h,004h,002h,002h,004h,004h,002h,002h,002h,002h	; 7533  ................
	defb 004h,004h,004h,002h,004h,004h,004h,002h,004h,004h,002h,002h,004h,002h,002h,002h	; 7543  ................
	defb 003h,003h,003h,002h,002h,003h,003h,003h,002h,002h,003h,003h,002h,002h,003h,002h	; 7553  ................
	defb 002h,003h,003h,003h,003h,003h,003h,002h,003h,003h,003h,002h,002h,003h,002h,002h	; 7563  ................
	defb 002h,002h,002h,002h,002h,002h,002h,002h,000h,002h,002h,002h,000h,000h,000h,002h	; 7573  ................
	defb 002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,000h,002h,002h,000h,000h	; 7583  ................
	defb 002h,002h,002h,002h,002h,002h,002h,004h,002h,002h,004h,004h,004h,004h,004h,004h	; 7593  ................
	defb 002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,004h,004h,002h,002h	; 75a3  ................
	defb 002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,004h,004h,002h	; 75b3  ................
	defb 002h,002h,002h,004h,002h,002h,004h,004h,002h,004h,004h,004h,004h,004h,004h,004h	; 75c3  ................
	defb 004h,002h,002h,002h,004h,004h,004h,002h,004h,004h,004h,002h,004h,004h,004h,004h	; 75d3  ................
	defb 002h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h	; 75e3  ................
	defb 002h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h	; 75f3  ................
	defb 004h,004h,004h,004h,002h,004h,004h,004h,002h,004h,004h,004h,002h,002h,002h,004h	; 7603  ................
	defb 004h,004h,004h,004h,004h,004h,004h,002h,004h,004h,004h,002h,004h,002h,002h,002h	; 7613  ................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,002h,004h,004h,004h	; 7623  ................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,002h,004h,004h,004h,002h,002h,004h,004h	; 7633  ................
	defb 003h,003h,003h,002h,003h,002h,002h,002h,003h,002h,002h,002h,002h,002h,002h,002h	; 7643  ................
	defb 002h,003h,003h,003h,002h,002h,003h,003h,002h,002h,002h,003h,002h,002h,002h,002h	; 7653  ................
	defb 002h,002h,002h,003h,002h,002h,003h,003h,002h,003h,003h,003h,003h,003h,003h,003h	; 7663  ................
	defb 003h,002h,002h,002h,003h,003h,002h,002h,003h,003h,003h,002h,003h,003h,003h,003h	; 7673  ................
	defb 003h,002h,002h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h	; 7683  ................
	defb 003h,003h,003h,003h,003h,003h,003h,002h,003h,003h,003h,002h,003h,003h,003h,003h	; 7693  ................
	defb 003h,002h,002h,002h,003h,002h,002h,002h,003h,003h,002h,002h,003h,003h,003h,003h	; 76a3  ................
	defb 002h,002h,002h,003h,002h,002h,002h,003h,002h,002h,003h,003h,003h,003h,003h,003h	; 76b3  ................
	defb 002h,003h,003h,003h,002h,003h,003h,003h,002h,002h,003h,003h,002h,002h,002h,002h	; 76c3  ................
	defb 003h,003h,003h,003h,003h,003h,003h,002h,003h,003h,002h,002h,003h,002h,002h,002h	; 76d3  ................
	defb 002h,003h,003h,003h,002h,003h,003h,003h,002h,003h,003h,003h,003h,003h,003h,003h	; 76e3  ................
	defb 003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,002h,002h,002h,002h	; 76f3  ................
	defb 003h,00bh,00bh,003h,00bh,00bh,00bh,00bh,00bh,00bh,00bh,00bh,00bh,00bh,00bh,00bh	; 7703  ................
	defb 002h,005h,005h,005h,002h,005h,005h,005h,002h,005h,005h,005h,002h,002h,005h,005h	; 7713  ................
	defb 005h,005h,005h,002h,005h,005h,005h,002h,005h,005h,002h,002h,002h,002h,002h,002h	; 7723  ................
	defb 005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,002h,002h,002h,005h	; 7733  ................
	defb 002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,005h	; 7743  ................
	defb 002h,002h,002h,00eh,002h,002h,002h,00eh,002h,002h,002h,00eh,002h,002h,002h,002h	; 7753  ................
	defb 00fh,00eh,00fh,00fh,00fh,00eh,00fh,00fh,00eh,00eh,00fh,00eh,00eh,00eh,00eh,00eh	; 7763  ................
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00eh,00eh,00eh,00eh,00eh	; 7773  ................
	defb 00eh,00fh,00fh,00fh,00eh,00eh,00fh,00fh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh	; 7783  ................
	defb 00eh,00eh,00eh,002h,00eh,00eh,00eh,002h,00eh,00eh,002h,002h,00eh,00eh,002h,002h	; 7793  ................
	defb 002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h	; 77a3  ................
	defb 007h,002h,002h,002h,007h,002h,002h,002h,007h,002h,002h,002h,007h,002h,002h,002h	; 77b3  ................
	defb 002h,002h,002h,002h,002h,002h,002h,002h,007h,002h,002h,002h,007h,002h,002h,002h	; 77c3  ................
	defb 007h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h	; 77d3  ................
	defb 003h,003h,003h,003h,003h,002h,002h,002h,003h,002h,002h,002h,003h,003h,003h,003h	; 77e3  ................
	defb 002h,003h,003h,003h,002h,002h,003h,003h,002h,002h,002h,003h,002h,002h,002h,002h	; 77f3  ................
	defb 002h,002h,002h,003h,002h,003h,003h,003h,002h,003h,003h,003h,003h,003h,003h,003h	; 7803  ................
	defb 003h,002h,002h,002h,003h,003h,003h,002h,003h,003h,003h,002h,003h,003h,003h,003h	; 7813  ................
	defb 003h,002h,002h,002h,003h,002h,002h,002h,003h,003h,002h,002h,003h,003h,003h,003h	; 7823  ................
	defb 002h,002h,002h,002h,002h,002h,002h,003h,002h,002h,003h,003h,003h,003h,003h,003h	; 7833  ................
	defb 002h,003h,003h,003h,002h,003h,003h,003h,002h,002h,003h,003h,002h,002h,002h,002h	; 7843  ................
	defb 003h,003h,003h,003h,003h,003h,003h,002h,003h,003h,003h,002h,003h,002h,002h,002h	; 7853  ................
	defb 003h,003h,003h,003h,003h,003h,004h,004h,003h,004h,004h,004h,003h,004h,004h,004h	; 7863  ................
	defb 003h,003h,003h,003h,004h,004h,003h,003h,004h,004h,004h,003h,004h,004h,004h,004h	; 7873  ................
	defb 003h,003h,003h,003h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h	; 7883  ................
	defb 003h,002h,002h,002h,003h,002h,002h,002h,003h,002h,002h,002h,003h,002h,002h,002h	; 7893  ................
	defb 004h,004h,004h,002h,004h,004h,002h,002h,004h,002h,002h,002h,002h,002h,002h,002h	; 78a3  ................
	defb 002h,004h,004h,004h,002h,002h,004h,004h,002h,002h,002h,004h,002h,002h,002h,002h	; 78b3  ................
	defb 003h,004h,004h,004h,004h,004h,004h,004h,003h,004h,004h,004h,003h,003h,003h,004h	; 78c3  ................
	defb 004h,004h,004h,004h,004h,004h,004h,003h,004h,004h,004h,003h,004h,004h,003h,003h	; 78d3  ................
	defb 002h,002h,002h,002h,002h,002h,002h,002h,002h,003h,002h,002h,003h,003h,003h,003h	; 78e3  ................
	defb 002h,002h,002h,003h,002h,002h,002h,003h,002h,002h,002h,002h,002h,002h,002h,003h	; 78f3  ................
	defb 004h,002h,002h,002h,004h,002h,002h,002h,004h,004h,002h,002h,004h,004h,004h,004h	; 7903  ................
	defb 002h,002h,002h,004h,002h,002h,002h,004h,002h,002h,004h,004h,004h,004h,004h,004h	; 7913  ................
	defb 004h,004h,004h,004h,004h,004h,004h,003h,004h,004h,003h,003h,004h,004h,003h,003h	; 7923  ................
	defb 004h,002h,002h,002h,004h,002h,002h,002h,004h,002h,002h,002h,004h,002h,002h,002h	; 7933  ................
	defb 002h,007h,007h,007h,002h,007h,007h,007h,002h,007h,007h,007h,002h,007h,007h,007h	; 7943  ................
	defb 007h,002h,002h,002h,007h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h	; 7953  ................
	defb 002h,007h,007h,002h,002h,007h,007h,002h,002h,007h,007h,002h,002h,002h,002h,002h	; 7963  ................
	defb 002h,007h,007h,007h,002h,002h,002h,007h,002h,002h,002h,007h,002h,002h,002h,007h	; 7973  ................
	defb 002h,007h,007h,007h,002h,002h,007h,007h,002h,002h,002h,007h,002h,002h,002h,002h	; 7983  ................
	defb 002h,002h,002h,002h,002h,002h,002h,002h,007h,002h,002h,002h,007h,007h,002h,002h	; 7993  ................
	defb 002h,002h,002h,002h,002h,002h,002h,002h,007h,002h,002h,002h,007h,002h,002h,002h	; 79a3  ................
	defb 002h,002h,007h,007h,002h,002h,007h,007h,002h,002h,002h,007h,002h,002h,002h,002h	; 79b3  ................
	defb 002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h	; 79c3  ................
	defb 002h,002h,002h,002h,002h,002h,002h,002h,007h,002h,002h,007h,007h,002h,002h,007h	; 79d3  ................
	defb 002h,002h,002h,002h,002h,002h,002h,002h,007h,002h,002h,002h,007h,002h,002h,002h	; 79e3  ................
	defb 007h,002h,002h,007h,007h,002h,002h,007h,007h,002h,002h,007h,002h,002h,002h,002h	; 79f3  ................
	defb 002h,007h,007h,007h,002h,007h,007h,007h,002h,007h,007h,007h,002h,007h,007h,007h	; 7a03  ................

; ----------------------------------------------------------------------
; DATOS t_terreno_green: Que es cada casilla de la vista de cerca
;   0x7a13..0x7b13  (256 bytes)
DATA_t_terreno_green:
	defb 002h,0ffh,002h,007h,007h,007h,010h,010h,010h,011h,012h,002h,013h,014h,015h,007h	; 7a13  ................
	defb 016h,016h,016h,0ffh,002h,017h,018h,002h,002h,011h,012h,016h,019h,014h,002h,01ah	; 7a23  ................
	defb 016h,002h,0ffh,002h,01bh,040h,041h,01ch,002h,011h,012h,002h,01dh,014h,002h,0ffh	; 7a33  .....@A.........
	defb 007h,01eh,0ffh,01fh,042h,007h,020h,043h,021h,007h,022h,007h,023h,024h,025h,0ffh	; 7a43  ....B. C!.".#$%.
	defb 026h,002h,0ffh,027h,044h,028h,002h,045h,029h,02ah,002h,02bh,002h,011h,012h,0ffh	; 7a53  &..'D(.E)*.+....
	defb 010h,02ch,0ffh,002h,02dh,046h,047h,02eh,002h,0ffh,02fh,002h,002h,007h,030h,007h	; 7a63  .,..-FG.../...0.
	defb 0ffh,031h,032h,0ffh,002h,033h,034h,002h,0ffh,0ffh,035h,007h,036h,0ffh,002h,037h	; 7a73  .12..34...5.6..7
	defb 0ffh,0ffh,038h,039h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,03ah,0ffh,0ffh,0ffh,0ffh,0ffh	; 7a83  ..89......:.....
	defb 0ffh,0ffh,0ffh,03bh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,002h,03ch,0ffh,0ffh,0ffh,0ffh	; 7a93  ...........<....
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,03dh,03eh,0ffh,0ffh,0ffh	; 7aa3  ...........=>...
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,03fh,040h,0ffh,0ffh	; 7ab3  ............?@..
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7ac3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7ad3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7ae3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7af3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7b03  ................

; ----------------------------------------------------------------------
; DATOS t_trozos_green: Y sus trozos
;   0x7b13..0x7f00  (1005 bytes)
DATA_t_trozos_green:
	defb 002h,002h,002h,002h,002h,002h,002h,002h,007h,007h,007h,007h,007h,007h,007h,007h	; 7b13  ................
	defb 002h,002h,007h,007h,002h,002h,007h,007h,002h,002h,007h,007h,002h,002h,007h,007h	; 7b23  ................
	defb 007h,007h,002h,002h,007h,007h,002h,002h,007h,007h,002h,002h,007h,007h,002h,002h	; 7b33  ................
	defb 002h,002h,002h,002h,002h,002h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h	; 7b43  ................
	defb 007h,002h,002h,002h,007h,007h,002h,002h,007h,007h,002h,002h,007h,007h,002h,002h	; 7b53  ................
	defb 007h,007h,007h,007h,002h,007h,007h,007h,002h,002h,002h,002h,002h,002h,002h,002h	; 7b63  ................
	defb 007h,007h,007h,007h,007h,007h,007h,007h,002h,002h,002h,002h,002h,002h,002h,002h	; 7b73  ................
	defb 002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,007h,007h,007h,007h,007h	; 7b83  ................
	defb 002h,002h,002h,002h,002h,002h,002h,002h,007h,007h,002h,002h,007h,007h,007h,007h	; 7b93  ................
	defb 007h,007h,002h,002h,007h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h	; 7ba3  ................
	defb 002h,007h,007h,007h,002h,002h,007h,007h,002h,002h,007h,007h,002h,002h,002h,007h	; 7bb3  ................
	defb 002h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h	; 7bc3  ................
	defb 007h,002h,002h,002h,007h,007h,002h,002h,007h,007h,007h,002h,007h,007h,007h,002h	; 7bd3  ................
	defb 002h,002h,007h,007h,002h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h	; 7be3  ................
	defb 007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,002h,007h,007h,002h,002h	; 7bf3  ................
	defb 002h,002h,002h,007h,002h,002h,002h,007h,002h,002h,007h,007h,002h,002h,007h,007h	; 7c03  ................
	defb 007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,002h,007h,007h,002h,002h	; 7c13  ................
	defb 007h,002h,002h,002h,007h,002h,002h,002h,007h,007h,002h,002h,007h,007h,007h,002h	; 7c23  ................
	defb 007h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h	; 7c33  ................
	defb 007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,002h,002h,002h,002h,002h,002h	; 7c43  ................
	defb 002h,002h,002h,007h,002h,002h,002h,007h,002h,002h,007h,007h,002h,002h,007h,007h	; 7c53  ................
	defb 002h,002h,002h,002h,007h,002h,002h,002h,007h,007h,002h,002h,007h,007h,002h,002h	; 7c63  ................
	defb 007h,007h,007h,002h,007h,007h,007h,002h,007h,007h,002h,002h,007h,007h,002h,002h	; 7c73  ................
	defb 002h,002h,007h,007h,002h,002h,007h,007h,002h,002h,002h,007h,002h,002h,002h,007h	; 7c83  ................
	defb 007h,007h,002h,002h,007h,007h,002h,002h,007h,007h,002h,002h,007h,007h,002h,002h	; 7c93  ................
	defb 007h,007h,002h,002h,007h,007h,002h,002h,007h,002h,002h,002h,007h,002h,002h,002h	; 7ca3  ................
	defb 007h,007h,007h,002h,007h,007h,007h,002h,007h,007h,002h,002h,007h,002h,002h,002h	; 7cb3  ................
	defb 007h,007h,002h,002h,007h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h	; 7cc3  ................
	defb 002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,007h,002h,002h,002h	; 7cd3  ................
	defb 007h,007h,007h,007h,007h,007h,007h,007h,002h,002h,007h,007h,002h,002h,007h,007h	; 7ce3  ................
	defb 007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,002h	; 7cf3  ................
	defb 007h,007h,007h,002h,007h,007h,007h,002h,007h,007h,007h,002h,007h,007h,007h,002h	; 7d03  ................
	defb 007h,007h,007h,007h,007h,007h,007h,007h,002h,002h,007h,007h,002h,002h,002h,007h	; 7d13  ................
	defb 007h,007h,002h,002h,007h,007h,007h,002h,007h,007h,007h,007h,007h,007h,007h,007h	; 7d23  ................
	defb 002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,007h,002h,002h,002h	; 7d33  ................
	defb 007h,007h,007h,007h,002h,002h,007h,007h,002h,002h,002h,002h,002h,002h,002h,002h	; 7d43  ................
	defb 007h,007h,007h,007h,007h,007h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h	; 7d53  ................
	defb 007h,007h,002h,002h,007h,002h,002h,002h,007h,002h,002h,002h,007h,002h,002h,002h	; 7d63  ................
	defb 007h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h	; 7d73  ................
	defb 007h,007h,007h,007h,007h,007h,007h,007h,002h,002h,007h,007h,002h,002h,007h,007h	; 7d83  ................
	defb 007h,007h,002h,002h,007h,007h,007h,002h,007h,007h,007h,007h,007h,007h,007h,007h	; 7d93  ................
	defb 002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,007h,002h,002h,002h	; 7da3  ................
	defb 007h,007h,007h,007h,007h,007h,007h,007h,002h,007h,007h,007h,002h,002h,007h,007h	; 7db3  ................
	defb 007h,007h,002h,002h,007h,007h,007h,002h,007h,007h,007h,007h,007h,007h,007h,007h	; 7dc3  ................
	defb 007h,007h,007h,007h,007h,007h,007h,007h,002h,007h,007h,007h,002h,002h,007h,007h	; 7dd3  ................
	defb 002h,002h,007h,007h,002h,002h,002h,007h,002h,002h,002h,002h,002h,002h,002h,002h	; 7de3  ................
	defb 007h,007h,007h,007h,007h,007h,007h,007h,002h,007h,007h,007h,002h,002h,007h,007h	; 7df3  ................
	defb 002h,002h,007h,007h,002h,002h,002h,007h,002h,002h,002h,002h,002h,002h,002h,002h	; 7e03  ................
	defb 007h,007h,007h,007h,007h,007h,007h,007h,002h,007h,007h,007h,002h,002h,007h,007h	; 7e13  ................
	defb 007h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h	; 7e23  ................
	defb 002h,002h,002h,007h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h	; 7e33  ................
	defb 007h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h	; 7e43  ................
	defb 002h,002h,002h,007h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h	; 7e53  ................
	defb 002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,007h,002h,002h,002h	; 7e63  ................
	defb 002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,007h	; 7e73  ................
	defb 002h,002h,002h,002h,002h,002h,002h,002h,007h,002h,002h,002h,002h,002h,002h,002h	; 7e83  ................
	defb 002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,007h	; 7e93  ................
	defb 000h,078h,015h,070h,000h,05fh,000h,0abh,0f6h,020h,0e8h,000h,0a7h,003h,018h,028h	; 7ea3  .x.p._... .....(
	defb 0b0h,0a9h,0a0h,007h,000h,078h,079h,0b1h,0abh,045h,055h,00bh,000h,0a7h,04ah,030h	; 7eb3  .....xy..EU...J0
	defb 000h,070h,000h,006h,053h,053h,066h,0bfh,0b6h,070h,070h,0b5h,0d7h,04ah,030h,000h	; 7ec3  .p..SSf..pp..J0.
	defb 070h,070h,050h,024h,003h,031h,0e2h,077h,070h,0b0h,0bfh,0bbh,075h,0a5h,00bh,000h	; 7ed3  ppP$.1.wp...u...
	defb 039h,000h,030h,000h,070h,070h,000h,016h,05fh,05eh,002h,060h,070h,0b0h,010h,030h	; 7ee3  9.0.pp.._^.`p..0
	defb 0f0h,0afh,03eh,0bfh,0bdh,018h,000h,058h,0b0h,070h,070h,0afh,070h	; 7ef3  ..>....X.pp.p

; ----------------------------------------------------------------------
; DATOS relleno_b07: Sin usar: todo FF
;   0x7f00..0x8000  (256 bytes)
DATA_relleno_b07:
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
