; ==========================================================================
; Marine Battle - ROM de 16 KB
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x08000


; ----------------------------------------------------------------------
; DATOS cabecera: "AB", sin INIT ni nada mas que la direccion del programa en
;   BASIC, 0x8012
;   0x8000..0x8010  (16 bytes)
DATA_cabecera:
	defb 041h,042h,000h,000h,000h,000h,000h,000h,012h,080h,000h,000h,000h,000h,000h,000h	; 8000  AB..............

; ----------------------------------------------------------------------
; DATOS donde_la_firma: 0x96F0: donde esta la marca "ASCII-MSX". No lo lee
;   nadie
;   0x8010..0x8012  (2 bytes)
DATA_donde_la_firma:
	defb 0f0h,096h	; 8010

; ----------------------------------------------------------------------
; DATOS cero_del_basic: El cero que el BASIC exige delante del programa
;   0x8012..0x8013  (1 bytes)
DATA_cero_del_basic:
	defb 000h	; 8012

; ===== EL PROGRAMA EN BASIC: 284 lineas. En texto, src/marinebattle.bas =====
; Cada linea: donde empieza la siguiente, su numero, lo que dice (partido aqui en ordenes) y un 0
;
; LAS VARIABLES
;   A    un numero al azar, lo que devuelve USR, o la columna de un trozo del barco
;   A$   una letra, en hexadecimal
;   AD   donde estan los submarinos
;   B    la fila de cada trozo del barco
;   BA   donde estan los disparos de los submarinos
;   BB   donde esta el plazo de las bombas
;   BK   una direccion que no se usa
;   BL   donde estan los tiros que quedan
;   C    hacia donde salta cada trozo, en horizontal
;   D    y en vertical
;   DB   donde esta el ruido del tiro
;   FA   una direccion que no se usa: la de las bombas
;   FB   donde esta el plazo de los disparos
;   FF   donde esta si hay municion
;   FT   donde esta el plazo de la municion
;   FY   donde esta el tiro hacia arriba
;   GC   donde esta la velocidad del barco fantasma
;   GD   donde estan los barcos fantasma hundidos
;   GF   donde esta como va el barco fantasma
;   GP   donde esta hacia donde va el barco fantasma
;   GQ   donde esta su velocidad
;   GS   donde esta su paso
;   GT   donde esta su plazo
;   GV   donde esta su casilla
;   GX   donde esta su columna
;   H    el record
;   HF   donde esta como va el barco
;   HM   donde esta la musica de la municion
;   HV   donde esta la casilla del barco
;   HX   donde esta el barco
;   I    un contador
;   J    un contador
;   K    un contador
;   LE   donde estan los barcos que quedan
;   LV   el nivel, de 1 a 4
;   MC   donde esta la cuenta de las vueltas
;   PC   donde esta la musica del paracaidista
;   PD   donde estan los aviones derribados
;   PE   donde esta que avion es
;   PF   donde esta como va el avion
;   PM   donde esta si lo han recogido
;   PP   donde esta hacia donde va el avion
;   PT   donde esta su plazo
;   PV   donde esta su casilla
;   PX   donde esta su columna
;   QF   donde esta cuanto lleva en el agua el paracaidista
;   QY   donde esta el paracaidista
;   RD   donde esta el azar
;   S    los puntos, sin el ultimo cero
;   SA   donde estan las cargas
;   SB   donde esta el ruido de las cargas
;   SC   donde estan los puntos
;   SD   donde estan los submarinos hundidos
;   SF   donde esta si ya se ha dado el barco de regalo
;   ST   donde esta con que se juega
;   SV   donde esta por donde va la barra de los submarinos
;   TC   donde esta el tiempo
;   TM   donde esta la dificultad
;   TV   donde esta por donde va la barra del tiempo
;   Y    lo que queda del premio por pasar
;   Z    el premio, de diez en diez puntos

programa:

; ===== EL ARRANQUE =====
; Memoria hasta EFFF, todo entero y cuatro listas para el naufragio
l2:
	defw l2_fin,2		;8013   2
	defb 092h,01ch,02ch,001h,02ch,00ch,0ffh,0efh,03ah	;8017   CLEAR300,&HEFFF:
	defb 0ach,041h,0f2h,05ah,03ah	;8020   DEFINTA-Z:
	defb 086h,041h,028h,016h,029h,02ch,042h,028h,016h,029h,02ch,043h,028h,016h,029h,02ch,044h,028h,016h,029h	;8025   DIMA(5),B(5),C(5),D(5)
	defb 000h	;8039
l2_fin:
; Donde esta cada cosa en la memoria: son las direcciones que usa el codigo maquina
l4:
	defw l4_fin,4		;803a   4
	defb 04dh,043h,0efh,00ch,000h,0e0h,03ah	;803e   MC=&HE000:
	defb 054h,04dh,0efh,00ch,002h,0e0h,03ah	;8045   TM=&HE002:
	defb 04ch,056h,0efh,011h	;804c   LV=0
	defb 000h	;8050
l4_fin:
; Donde esta cada cosa en la memoria: son las direcciones que usa el codigo maquina
l6:
	defw l6_fin,6		;8051   6
	defb 054h,043h,0efh,00ch,003h,0e0h,03ah	;8055   TC=&HE003:
	defb 04ch,045h,0efh,00ch,004h,0e0h,03ah	;805c   LE=&HE004:
	defb 053h,046h,0efh,00ch,005h,0e0h	;8063   SF=&HE005
	defb 000h	;8069
l6_fin:
; Donde esta cada cosa en la memoria: son las direcciones que usa el codigo maquina
l8:
	defw l8_fin,8		;806a   8
	defb 053h,054h,0efh,00ch,006h,0e0h,03ah	;806e   ST=&HE006:
	defb 053h,043h,0efh,00ch,007h,0e0h,03ah	;8075   SC=&HE007:
	defb 048h,046h,0efh,00ch,00ch,0e0h	;807c   HF=&HE00C
	defb 000h	;8082
l8_fin:
; Donde esta cada cosa en la memoria: son las direcciones que usa el codigo maquina
l10:
	defw l10_fin,10		;8083   10
	defb 048h,058h,0efh,00ch,00dh,0e0h,03ah	;8087   HX=&HE00D:
	defb 048h,056h,0efh,00ch,00eh,0e0h,03ah	;808e   HV=&HE00E:
	defb 046h,059h,0efh,00ch,010h,0e0h	;8095   FY=&HE010
	defb 000h	;809b
l10_fin:
; Donde esta cada cosa en la memoria: son las direcciones que usa el codigo maquina
l12:
	defw l12_fin,12		;809c   12
	defb 050h,050h,0efh,00ch,012h,0e0h,03ah	;80a0   PP=&HE012:
	defb 050h,058h,0efh,00ch,013h,0e0h,03ah	;80a7   PX=&HE013:
	defb 050h,056h,0efh,00ch,014h,0e0h	;80ae   PV=&HE014
	defb 000h	;80b4
l12_fin:
; Donde esta cada cosa en la memoria: son las direcciones que usa el codigo maquina
l14:
	defw l14_fin,14		;80b5   14
	defb 050h,054h,0efh,00ch,016h,0e0h,03ah	;80b9   PT=&HE016:
	defb 050h,046h,0efh,00ch,017h,0e0h,03ah	;80c0   PF=&HE017:
	defb 053h,041h,0efh,00ch,018h,0e0h	;80c7   SA=&HE018
	defb 000h	;80cd
l14_fin:
; Donde esta cada cosa en la memoria: son las direcciones que usa el codigo maquina
l16:
	defw l16_fin,16		;80ce   16
	defb 042h,041h,0efh,00ch,020h,0e0h,03ah	;80d2   BA=&HE020:
	defb 046h,041h,0efh,00ch,040h,0e0h,03ah	;80d9   FA=&HE040:
	defb 041h,044h,0efh,00ch,048h,0e0h	;80e0   AD=&HE048
	defb 000h	;80e6
l16_fin:
; Donde esta cada cosa en la memoria: son las direcciones que usa el codigo maquina
l18:
	defw l18_fin,18		;80e7   18
	defb 047h,050h,0efh,00ch,088h,0e0h,03ah	;80eb   GP=&HE088:
	defb 047h,058h,0efh,00ch,089h,0e0h,03ah	;80f2   GX=&HE089:
	defb 047h,056h,0efh,00ch,08ah,0e0h	;80f9   GV=&HE08A
	defb 000h	;80ff
l18_fin:
; Donde esta cada cosa en la memoria: son las direcciones que usa el codigo maquina
l20:
	defw l20_fin,20		;8100   20
	defb 047h,054h,0efh,00ch,08ch,0e0h,03ah	;8104   GT=&HE08C:
	defb 047h,046h,0efh,00ch,08dh,0e0h,03ah	;810b   GF=&HE08D:
	defb 047h,053h,0efh,00ch,08eh,0e0h	;8112   GS=&HE08E
	defb 000h	;8118
l20_fin:
; Donde esta cada cosa en la memoria: son las direcciones que usa el codigo maquina
l22:
	defw l22_fin,22		;8119   22
	defb 052h,044h,0efh,00ch,08fh,0e0h,03ah	;811d   RD=&HE08F:
	defb 053h,042h,0efh,00ch,090h,0e0h,03ah	;8124   SB=&HE090:
	defb 046h,042h,0efh,00ch,091h,0e0h	;812b   FB=&HE091
	defb 000h	;8131
l22_fin:
; Donde esta cada cosa en la memoria: son las direcciones que usa el codigo maquina
l24:
	defw l24_fin,24		;8132   24
	defb 042h,042h,0efh,00ch,092h,0e0h,03ah	;8136   BB=&HE092:
	defb 050h,045h,0efh,00ch,093h,0e0h,03ah	;813d   PE=&HE093:
	defb 047h,043h,0efh,00ch,094h,0e0h	;8144   GC=&HE094
	defb 000h	;814a
l24_fin:
; Donde esta cada cosa en la memoria: son las direcciones que usa el codigo maquina
l26:
	defw l26_fin,26		;814b   26
	defb 047h,051h,0efh,00ch,095h,0e0h,03ah	;814f   GQ=&HE095:
	defb 044h,042h,0efh,00ch,096h,0e0h,03ah	;8156   DB=&HE096:
	defb 042h,04bh,0efh,00ch,097h,0e0h	;815d   BK=&HE097
	defb 000h	;8163
l26_fin:
; Donde esta cada cosa en la memoria: son las direcciones que usa el codigo maquina
l28:
	defw l28_fin,28		;8164   28
	defb 046h,054h,0efh,00ch,098h,0e0h,03ah	;8168   FT=&HE098:
	defb 046h,046h,0efh,00ch,099h,0e0h,03ah	;816f   FF=&HE099:
	defb 042h,04ch,0efh,00ch,09ch,0e0h	;8176   BL=&HE09C
	defb 000h	;817c
l28_fin:
; Donde esta cada cosa en la memoria: son las direcciones que usa el codigo maquina
l30:
	defw l30_fin,30		;817d   30
	defb 051h,059h,0efh,00ch,09eh,0e0h,03ah	;8181   QY=&HE09E:
	defb 051h,046h,0efh,00ch,0a0h,0e0h,03ah	;8188   QF=&HE0A0:
	defb 048h,04dh,0efh,00ch,0a1h,0e0h	;818f   HM=&HE0A1
	defb 000h	;8195
l30_fin:
; Donde esta cada cosa en la memoria: son las direcciones que usa el codigo maquina
l32:
	defw l32_fin,32		;8196   32
	defb 050h,04dh,0efh,00ch,0a2h,0e0h,03ah	;819a   PM=&HE0A2:
	defb 050h,043h,0efh,00ch,0a3h,0e0h,03ah	;81a1   PC=&HE0A3:
	defb 047h,044h,0efh,00ch,0a4h,0e0h	;81a8   GD=&HE0A4
	defb 000h	;81ae
l32_fin:
; Donde esta cada cosa en la memoria: son las direcciones que usa el codigo maquina
l34:
	defw l34_fin,34		;81af   34
	defb 050h,044h,0efh,00ch,0a5h,0e0h,03ah	;81b3   PD=&HE0A5:
	defb 053h,044h,0efh,00ch,0a6h,0e0h,03ah	;81ba   SD=&HE0A6:
	defb 054h,056h,0efh,00ch,0a7h,0e0h	;81c1   TV=&HE0A7
	defb 000h	;81c7
l34_fin:
; Donde esta cada cosa en la memoria: son las direcciones que usa el codigo maquina
l36:
	defw l36_fin,36		;81c8   36
	defb 053h,056h,0efh,00ch,0a9h,0e0h	;81cc   SV=&HE0A9
	defb 000h	;81d2
l36_fin:
; Los datos, desde la linea 528
l38:
	defw l38_fin,38		;81d3   38
	defb 08ch,00eh,010h,002h	;81d7   RESTORE528
	defb 000h	;81db
l38_fin:
; Las cinco rutinas en codigo maquina
l40:
	defw l40_fin,40		;81dc   40
	defb 097h,0ddh,011h,0efh,00ch,099h,099h	;81e0   DEFUSR0=&H9999
	defb 000h	;81e7
l40_fin:
; Las cinco rutinas en codigo maquina
l42:
	defw l42_fin,42		;81e8   42
	defb 097h,0ddh,012h,0efh,00ch,0eeh,099h	;81ec   DEFUSR1=&H99EE
	defb 000h	;81f3
l42_fin:
; Las cinco rutinas en codigo maquina
l44:
	defw l44_fin,44		;81f4   44
	defb 097h,0ddh,013h,0efh,00ch,022h,09ah	;81f8   DEFUSR2=&H9A22
	defb 000h	;81ff
l44_fin:
; Las cinco rutinas en codigo maquina
l46:
	defw l46_fin,46		;8200   46
	defb 097h,0ddh,014h,0efh,00ch,032h,09ah	;8204   DEFUSR3=&H9A32
	defb 000h	;820b
l46_fin:
; Las cinco rutinas en codigo maquina
l48:
	defw l48_fin,48		;820c   48
	defb 097h,0ddh,015h,0efh,00ch,04bh,09ah	;8210   DEFUSR4=&H9A4B
	defb 000h	;8217
l48_fin:
; Pantalla grafica en negro
l50:
	defw l50_fin,50		;8218   50
	defb 0c5h,013h,02ch,011h,02ch,011h,03ah	;821c   SCREEN2,0,0:
	defb 0bdh,00fh,00fh,02ch,012h,02ch,012h,03ah	;8223   COLOR15,1,1:
	defb 09fh	;822b   CLS
	defb 000h	;822c
l50_fin:
; Los dibujos, los colores y la pantalla
l52:
	defw l52_fin,52		;822d   52
	defb 041h,0efh,0ddh,011h,028h,011h,029h	;8231   A=USR0(0)
	defb 000h	;8238
l52_fin:
; Las variables, a cero
l54:
	defw l54_fin,54		;8239   54
	defb 082h,049h,0efh,011h,0d9h,00fh,0ffh,03ah	;823d   FORI=0TO255:
	defb 098h,00ch,000h,0e0h,0f1h,049h,02ch,011h,03ah	;8245   POKE&HE000+I,0:
	defb 083h	;824e   NEXT
	defb 000h	;824f
l54_fin:
; El tope de los puntos
l56:
	defw l56_fin,56		;8250   56
	defb 098h,053h,043h,02ch,00fh,0ffh	;8254   POKESC,255
	defb 000h	;825a
l56_fin:
; Los ocho submarinos: a que profundidad va cada uno y cuanto vale
l58:
	defw l58_fin,58		;825b   58
	defb 082h,049h,0efh,011h,0d9h,018h	;825f   FORI=0TO7
	defb 000h	;8265
l58_fin:
; Los ocho submarinos: a que profundidad va cada uno y cuanto vale
l60:
	defw l60_fin,60		;8266   60
	defb 098h,041h,044h,0f1h,049h,0f3h,019h,02ch,049h,0f3h,00fh,010h,0f1h,00fh,03ch	;826a   POKEAD+I*8,I*16+60
	defb 000h	;8279
l60_fin:
; Los ocho submarinos: a que profundidad va cada uno y cuanto vale
l62:
	defw l62_fin,62		;827a   62
	defb 098h,041h,044h,0f1h,049h,0f3h,019h,0f1h,017h,02ch,0ffh,085h,028h,049h,0f4h,013h,029h	;827e   POKEAD+I*8+6,INT(I/2)
	defb 000h	;828f
l62_fin:
; Los ocho submarinos: a que profundidad va cada uno y cuanto vale
l64:
	defw l64_fin,64		;8290   64
	defb 083h	;8294   NEXT
	defb 000h	;8295
l64_fin:
; Dieciseis sprites
l66:
	defw l66_fin,66		;8296   66
	defb 082h,049h,0efh,011h,0d9h,00fh,07fh	;829a   FORI=0TO127
	defb 000h	;82a1
l66_fin:
; Dieciseis sprites
l68:
	defw l68_fin,68		;82a2   68
	defb 087h,041h,03ah	;82a6   READA:
	defb 0c6h,00ch,000h,038h,0f1h,049h,02ch,041h	;82a9   VPOKE&H3800+I,A
	defb 000h	;82b1
l68_fin:
; Dieciseis sprites
l70:
	defw l70_fin,70		;82b2   70
	defb 083h	;82b6   NEXT
	defb 000h	;82b7
l70_fin:
; El dibujo y el color del tiro y del paracaidista
l72:
	defw l72_fin,72		;82b8   72
	defb 0c6h,00ch,002h,01bh,02ch,013h,03ah	;82bc   VPOKE&H1B02,2:
	defb 0c6h,00ch,007h,01bh,02ch,00fh,00ch	;82c3   VPOKE&H1B07,12
	defb 000h	;82ca
l72_fin:
; El dibujo de las cargas
l74:
	defw l74_fin,74		;82cb   74
	defb 082h,049h,0efh,011h,0d9h,014h	;82cf   FORI=0TO3
	defb 000h	;82d5
l74_fin:
; El dibujo de las cargas
l76:
	defw l76_fin,76		;82d6   76
	defb 0c6h,00ch,022h,01bh,0f1h,049h,0f3h,015h,02ch,049h,0fbh,013h	;82da   VPOKE&H1B22+I*4,IMOD2
	defb 000h	;82e6
l76_fin:
; El dibujo de las cargas
l78:
	defw l78_fin,78		;82e7   78
	defb 083h	;82eb   NEXT
	defb 000h	;82ec
l78_fin:
; El de las bombas
l80:
	defw l80_fin,80		;82ed   80
	defb 082h,049h,0efh,011h,0d9h,014h	;82f1   FORI=0TO3
	defb 000h	;82f7
l80_fin:
; El de las bombas
l82:
	defw l82_fin,82		;82f8   82
	defb 0c6h,00ch,032h,01bh,0f1h,049h,0f3h,015h,02ch,049h,0fbh,013h,0f1h,015h	;82fc   VPOKE&H1B32+I*4,IMOD2+4
	defb 000h	;830a
l82_fin:
; El de las bombas
l84:
	defw l84_fin,84		;830b   84
	defb 083h	;830f   NEXT
	defb 000h	;8310
l84_fin:
; Y el de los disparos
l86:
	defw l86_fin,86		;8311   86
	defb 082h,049h,0efh,011h,0d9h,018h	;8315   FORI=0TO7
	defb 000h	;831b
l86_fin:
; Y el de los disparos
l88:
	defw l88_fin,88		;831c   88
	defb 0c6h,00ch,042h,01bh,0f1h,049h,0f3h,015h,02ch,049h,0fbh,013h,0f1h,017h	;8320   VPOKE&H1B42+I*4,IMOD2+6
	defb 000h	;832e
l88_fin:
; Y el de los disparos
l90:
	defw l90_fin,90		;832f   90
	defb 083h	;8333   NEXT
	defb 000h	;8334
l90_fin:
; Los registros del sonido
l92:
	defw l92_fin,92		;8335   92
	defb 082h,049h,0efh,011h,0d9h,00fh,00dh	;8339   FORI=0TO13
	defb 000h	;8340
l92_fin:
; Los registros del sonido
l94:
	defw l94_fin,94		;8341   94
	defb 087h,041h,03ah	;8345   READA:
	defb 0c4h,049h,02ch,041h	;8348   SOUNDI,A
	defb 000h	;834c
l94_fin:
; Los registros del sonido
l96:
	defw l96_fin,96		;834d   96
	defb 083h	;8351   NEXT
	defb 000h	;8352
l96_fin:
; Como salta cada trozo del barco
l98:
	defw l98_fin,98		;8353   98
	defb 082h,049h,0efh,011h,0d9h,016h	;8357   FORI=0TO5
	defb 000h	;835d
l98_fin:
; Como salta cada trozo del barco
l100:
	defw l100_fin,100		;835e   100
	defb 087h,043h,028h,049h,029h,02ch,044h,028h,049h,029h	;8362   READC(I),D(I)
	defb 000h	;836c
l100_fin:
; Como salta cada trozo del barco
l102:
	defw l102_fin,102		;836d   102
	defb 083h	;8371   NEXT
	defb 000h	;8372
l102_fin:

; ===== LA PORTADA =====
; El mar, vacio
l104:
	defw l104_fin,104		;8373   104
	defb 041h,0efh,0ddh,012h,028h,011h,029h	;8377   A=USR1(0)
	defb 000h	;837e
l104_fin:
; El motor del avion
l106:
	defw l106_fin,106		;837f   106
	defb 0c4h,00fh,00ah,02ch,011h,03ah	;8383   SOUND10,0:
	defb 0c4h,00fh,00bh,02ch,011h,03ah	;8389   SOUND11,0:
	defb 0c4h,00fh,00ch,02ch,00fh,040h	;838f   SOUND12,64
	defb 000h	;8395
l106_fin:
; El motor del avion
l108:
	defw l108_fin,108		;8396   108
	defb 0c4h,015h,02ch,00fh,080h,03ah	;839a   SOUND4,128:
	defb 0c4h,016h,02ch,011h	;83a0   SOUND5,0
	defb 000h	;83a4
l108_fin:
; Un rato
l110:
	defw l110_fin,110		;83a5   110
	defb 082h,049h,0efh,011h,0d9h,01ch,0ffh,003h,03ah	;83a9   FORI=0TO1023:
	defb 083h	;83b2   NEXT
	defb 000h	;83b3
l110_fin:
; MARINE, letra a letra
l112:
	defw l112_fin,112		;83b4   112
	defb 082h,049h,0efh,011h,0d9h,016h	;83b8   FORI=0TO5
	defb 000h	;83be
l112_fin:
; MARINE, letra a letra
l114:
	defw l114_fin,114		;83bf   114
	defb 0c6h,00ch,0c9h,018h,0f1h,049h,02ch,0ffh,097h,028h,00ch,040h,0ach,0f1h,049h,029h	;83c3   VPOKE&H18C9+I,PEEK(&HAC40+I)
	defb 000h	;83d3
l114_fin:
; MARINE, letra a letra
l116:
	defw l116_fin,116		;83d4   116
	defb 082h,04ah,0efh,011h,0d9h,00fh,07fh,03ah	;83d8   FORJ=0TO127:
	defb 083h	;83e0   NEXT
	defb 000h	;83e1
l116_fin:
; MARINE, letra a letra
l118:
	defw l118_fin,118		;83e2   118
	defb 083h	;83e6   NEXT
	defb 000h	;83e7
l118_fin:
; MARINE, letra a letra
l120:
	defw l120_fin,120		;83e8   120
	defb 082h,049h,0efh,011h,0d9h,01ch,0ffh,003h,03ah	;83ec   FORI=0TO1023:
	defb 083h	;83f5   NEXT
	defb 000h	;83f6
l120_fin:
; BATTLE, en grande, columna a columna
l122:
	defw l122_fin,122		;83f7   122
	defb 082h,049h,0efh,011h,0d9h,00fh,011h,03ah	;83fb   FORI=0TO17:
	defb 082h,04ah,0efh,011h,0d9h,013h	;8403   FORJ=0TO2
	defb 000h	;8409
l122_fin:
; BATTLE, en grande, columna a columna
l124:
	defw l124_fin,124		;840a   124
	defb 0c6h,00ch,003h,019h,0f1h,049h,0f1h,04ah,0f3h,00fh,020h,02ch,0ffh,097h,028h,00ch,046h,0ach,0f1h,049h,0f1h,04ah,0f3h,00fh	;840e   VPOKE&H1903+I+J*32,PEEK(&HAC46+I+J*18)
	defb 012h,029h	;8426
	defb 000h	;8428
l124_fin:
; BATTLE, en grande, columna a columna
l126:
	defw l126_fin,126		;8429   126
	defb 083h	;842d   NEXT
	defb 000h	;842e
l126_fin:
; BATTLE, en grande, columna a columna
l128:
	defw l128_fin,128		;842f   128
	defb 082h,04bh,0efh,011h,0d9h,00fh,07fh,03ah	;8433   FORK=0TO127:
	defb 083h	;843b   NEXT
	defb 000h	;843c
l128_fin:
; BATTLE, en grande, columna a columna
l130:
	defw l130_fin,130		;843d   130
	defb 083h	;8441   NEXT
	defb 000h	;8442
l130_fin:
; BATTLE, en grande, columna a columna
l132:
	defw l132_fin,132		;8443   132
	defb 082h,049h,0efh,011h,0d9h,01ch,0ffh,003h,03ah	;8447   FORI=0TO1023:
	defb 083h	;8450   NEXT
	defb 000h	;8451
l132_fin:
; BY K.INAKI
l134:
	defw l134_fin,134		;8452   134
	defb 082h,049h,0efh,011h,0d9h,01ah	;8456   FORI=0TO9
	defb 000h	;845c
l134_fin:
; BY K.INAKI
l136:
	defw l136_fin,136		;845d   136
	defb 0c6h,00ch,087h,019h,0f1h,049h,02ch,0ffh,097h,028h,00ch,07ch,0ach,0f1h,049h,029h	;8461   VPOKE&H1987+I,PEEK(&HAC7C+I)
	defb 000h	;8471
l136_fin:
; BY K.INAKI
l138:
	defw l138_fin,138		;8472   138
	defb 082h,04ah,0efh,011h,0d9h,00fh,07fh,03ah	;8476   FORJ=0TO127:
	defb 083h	;847e   NEXT
	defb 000h	;847f
l138_fin:
; BY K.INAKI
l140:
	defw l140_fin,140		;8480   140
	defb 083h	;8484   NEXT
	defb 000h	;8485
l140_fin:
; BY K.INAKI
l142:
	defw l142_fin,142		;8486   142
	defb 082h,049h,0efh,011h,0d9h,01ch,0ffh,003h,03ah	;848a   FORI=0TO1023:
	defb 083h	;8493   NEXT
	defb 000h	;8494
l142_fin:
; (C) 1983 ASCII
l144:
	defw l144_fin,144		;8495   144
	defb 082h,049h,0efh,011h,0d9h,00fh,00dh	;8499   FORI=0TO13
	defb 000h	;84a0
l144_fin:
; (C) 1983 ASCII
l146:
	defw l146_fin,146		;84a1   146
	defb 0c6h,00ch,0c5h,019h,0f1h,049h,02ch,0ffh,097h,028h,00ch,086h,0ach,0f1h,049h,029h	;84a5   VPOKE&H19C5+I,PEEK(&HAC86+I)
	defb 000h	;84b5
l146_fin:
; (C) 1983 ASCII
l148:
	defw l148_fin,148		;84b6   148
	defb 082h,04ah,0efh,011h,0d9h,00fh,07fh,03ah	;84ba   FORJ=0TO127:
	defb 083h	;84c2   NEXT
	defb 000h	;84c3
l148_fin:
; (C) 1983 ASCII
l150:
	defw l150_fin,150		;84c4   150
	defb 083h	;84c8   NEXT
	defb 000h	;84c9
l150_fin:
; (C) 1983 ASCII
l152:
	defw l152_fin,152		;84ca   152
	defb 082h,049h,0efh,011h,0d9h,01ch,0ffh,003h,03ah	;84ce   FORI=0TO1023:
	defb 083h	;84d7   NEXT
	defb 000h	;84d8
l152_fin:
; Sin nivel todavia
l154:
	defw l154_fin,154		;84d9   154
	defb 098h,054h,04dh,02ch,011h	;84dd   POKETM,0
	defb 000h	;84e2
l154_fin:
; Nada en el aire ni en el agua
l156:
	defw l156_fin,156		;84e3   156
	defb 098h,046h,059h,02ch,00fh,0d1h	;84e7   POKEFY,209
	defb 000h	;84ed
l156_fin:
; Nada en el aire ni en el agua
l158:
	defw l158_fin,158		;84ee   158
	defb 082h,049h,0efh,011h,0d9h,00fh,017h,03ah	;84f2   FORI=0TO23:
	defb 098h,053h,041h,0f1h,049h,0f3h,013h,02ch,00fh,0d1h,03ah	;84fa   POKESA+I*2,209:
	defb 083h	;8505   NEXT
	defb 000h	;8506
l158_fin:
; El barco fantasma, dentro de un rato
l160:
	defw l160_fin,160		;8507   160
	defb 098h,047h,050h,02ch,012h,03ah	;850b   POKEGP,1:
	defb 098h,047h,058h,02ch,00ch,0fbh,000h	;8511   POKEGX,&HFB
	defb 000h	;8518
l160_fin:
; El barco fantasma, dentro de un rato
l162:
	defw l162_fin,162		;8519   162
	defb 098h,047h,056h,02ch,00ch,0bdh,000h,03ah	;851d   POKEGV,&HBD:
	defb 098h,047h,056h,0f1h,012h,02ch,00ch,01ah,000h	;8525   POKEGV+1,&H1A
	defb 000h	;852e
l162_fin:
; El barco fantasma, dentro de un rato
l164:
	defw l164_fin,164		;852f   164
	defb 098h,047h,054h,02ch,00fh,0ffh,03ah	;8533   POKEGT,255:
	defb 098h,047h,046h,02ch,011h	;853a   POKEGF,0
	defb 000h	;853f
l164_fin:
; El barco fantasma, dentro de un rato
l166:
	defw l166_fin,166		;8540   166
	defb 098h,047h,053h,02ch,012h,03ah	;8544   POKEGS,1:
	defb 098h,047h,051h,02ch,012h,03ah	;854a   POKEGQ,1:
	defb 098h,047h,043h,02ch,012h	;8550   POKEGC,1
	defb 000h	;8555
l166_fin:
; El avion
l168:
	defw l168_fin,168		;8556   168
	defb 098h,050h,050h,02ch,012h,03ah	;855a   POKEPP,1:
	defb 098h,050h,058h,02ch,00ch,0fbh,000h	;8560   POKEPX,&HFB
	defb 000h	;8567
l168_fin:
; El avion
l170:
	defw l170_fin,170		;8568   170
	defb 098h,050h,056h,02ch,00ch,0fdh,000h,03ah	;856c   POKEPV,&HFD:
	defb 098h,050h,056h,0f1h,012h,02ch,00ch,017h,000h	;8574   POKEPV+1,&H17
	defb 000h	;857d
l170_fin:
; El avion
l172:
	defw l172_fin,172		;857e   172
	defb 098h,050h,054h,02ch,0ffh,097h,028h,054h,04dh,029h,0f8h,00fh,0ffh,0f6h,00fh,03fh,0f1h,0ffh,085h,028h,0ffh,088h,028h,012h	;8582   POKEPT,PEEK(TM)XOR255AND63+INT(RND(1)*32)
	defb 029h,0f3h,00fh,020h,029h	;859a
	defb 000h	;859f
l172_fin:
; El avion
l174:
	defw l174_fin,174		;85a0   174
	defb 098h,050h,046h,02ch,011h,03ah	;85a4   POKEPF,0:
	defb 098h,050h,045h,02ch,011h	;85aa   POKEPE,0
	defb 000h	;85af
l174_fin:
; Los submarinos: cuanto falta para que salga cada uno
l176:
	defw l176_fin,176		;85b0   176
	defb 082h,049h,0efh,011h,0d9h,018h	;85b4   FORI=0TO7
	defb 000h	;85ba
l176_fin:
; Los submarinos: cuanto falta para que salga cada uno
l178:
	defw l178_fin,178		;85bb   178
	defb 098h,041h,044h,0f1h,049h,0f3h,019h,0f1h,015h,02ch,011h,03ah	;85bf   POKEAD+I*8+4,0:
	defb 098h,041h,044h,0f1h,049h,0f3h,019h,0f1h,018h,02ch,011h	;85cb   POKEAD+I*8+7,0
	defb 000h	;85d6
l178_fin:
; Los submarinos: cuanto falta para que salga cada uno
l180:
	defw l180_fin,180		;85d7   180
	defb 098h,041h,044h,0f1h,049h,0f3h,019h,0f1h,016h,02ch,0ffh,097h,028h,054h,04dh,029h,0f8h,00fh,0ffh,0f6h,00fh,01fh,0f1h,0ffh	;85db   POKEAD+I*8+5,PEEK(TM)XOR255AND31+INT(RND(1)*32)
	defb 085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,020h,029h	;85f3
	defb 000h	;85fe
l180_fin:
; Por que lado
l182:
	defw l182_fin,182		;85ff   182
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,013h,029h,03ah	;8603   A=INT(RND(1)*2):
	defb 08bh,041h,089h,00dh,093h,086h	;8611   IFAGOTO192
	defb 000h	;8617
l182_fin:
; Por la izquierda
l184:
	defw l184_fin,184		;8618   184
	defb 098h,041h,044h,0f1h,049h,0f3h,019h,0f1h,017h,02ch,0ffh,097h,028h,041h,044h,0f1h,049h,0f3h,019h,0f1h,017h,029h,0f6h,014h	;861c   POKEAD+I*8+6,PEEK(AD+I*8+6)AND3OR16:
	defb 0f7h,00fh,010h,03ah	;8634
	defb 098h,041h,044h,0f1h,049h,0f3h,019h,0f1h,012h,02ch,00fh,0fbh	;8638   POKEAD+I*8+1,251
	defb 000h	;8644
l184_fin:
; Por la izquierda
l186:
	defw l186_fin,186		;8645   186
	defb 098h,041h,044h,0f1h,049h,0f3h,019h,0f1h,013h,02ch,0ffh,085h,028h,028h,00ch,0c0h,018h,0f1h,049h,0f3h,00fh,040h,0f2h,014h	;8649   POKEAD+I*8+2,INT((&H18C0+I*64-3)MOD256)
	defb 029h,0fbh,01ch,000h,001h,029h	;8661
	defb 000h	;8667
l186_fin:
; Por la izquierda
l188:
	defw l188_fin,188		;8668   188
	defb 098h,041h,044h,0f1h,049h,0f3h,019h,0f1h,014h,02ch,0ffh,085h,028h,028h,00ch,0c0h,018h,0f1h,049h,0f3h,00fh,040h,0f2h,014h	;866c   POKEAD+I*8+3,INT((&H18C0+I*64-3)/256)
	defb 029h,0f4h,01ch,000h,001h,029h	;8684
	defb 000h	;868a
l188_fin:
; Por la izquierda
l190:
	defw l190_fin,190		;868b   190
	defb 089h,00dh,008h,087h	;868f   GOTO198
	defb 000h	;8693
l190_fin:
; Por la derecha
l192:
	defw l192_fin,192		;8694   192
	defb 098h,041h,044h,0f1h,049h,0f3h,019h,0f1h,017h,02ch,0ffh,097h,028h,041h,044h,0f1h,049h,0f3h,019h,0f1h,017h,029h,0f6h,014h	;8698   POKEAD+I*8+6,PEEK(AD+I*8+6)AND3OR32:
	defb 0f7h,00fh,020h,03ah	;86b0
	defb 098h,041h,044h,0f1h,049h,0f3h,019h,0f1h,012h,02ch,00fh,030h	;86b4   POKEAD+I*8+1,48
	defb 000h	;86c0
l192_fin:
; Por la derecha
l194:
	defw l194_fin,194		;86c1   194
	defb 098h,041h,044h,0f1h,049h,0f3h,019h,0f1h,013h,02ch,0ffh,085h,028h,028h,00ch,0c0h,018h,0f1h,049h,0f3h,00fh,040h,0f1h,00fh	;86c5   POKEAD+I*8+2,INT((&H18C0+I*64+24)MOD256)
	defb 018h,029h,0fbh,01ch,000h,001h,029h	;86dd
	defb 000h	;86e4
l194_fin:
; Por la derecha
l196:
	defw l196_fin,196		;86e5   196
	defb 098h,041h,044h,0f1h,049h,0f3h,019h,0f1h,014h,02ch,0ffh,085h,028h,028h,00ch,0c0h,018h,0f1h,049h,0f3h,00fh,040h,0f1h,00fh	;86e9   POKEAD+I*8+3,INT((&H18C0+I*64+24)/256)
	defb 018h,029h,0f4h,01ch,000h,001h,029h	;8701
	defb 000h	;8708
l196_fin:
; El siguiente
l198:
	defw l198_fin,198		;8709   198
	defb 083h	;870d   NEXT
	defb 000h	;870e
l198_fin:
; El volumen del motor
l200:
	defw l200_fin,200		;870f   200
	defb 0c4h,00fh,00ah,02ch,00fh,010h	;8713   SOUND10,16
	defb 000h	;8719
l200_fin:
; Una vuelta de la portada
l202:
	defw l202_fin,202		;871a   202
	defb 041h,0efh,0ddh,013h,028h,011h,029h	;871e   A=USR2(0)
	defb 000h	;8725
l202_fin:
; El mando con que se aprieta es con el que se juega
l204:
	defw l204_fin,204		;8726   204
	defb 041h,0efh,0ffh,0a3h,028h,011h,029h,03ah	;872a   A=STRIG(0):
	defb 08bh,041h,0dah	;8732   IFATHEN
	defb 098h,053h,054h,02ch,011h,03ah	;8735   POKEST,0:
	defb 089h,00dh,0a0h,087h	;873b   GOTO214
	defb 000h	;873f
l204_fin:
; El mando con que se aprieta es con el que se juega
l206:
	defw l206_fin,206		;8740   206
	defb 041h,0efh,0ffh,0a3h,028h,012h,029h,03ah	;8744   A=STRIG(1):
	defb 08bh,041h,0dah	;874c   IFATHEN
	defb 098h,053h,054h,02ch,012h,03ah	;874f   POKEST,1:
	defb 089h,00dh,0a0h,087h	;8755   GOTO214
	defb 000h	;8759
l206_fin:
; El mando con que se aprieta es con el que se juega
l208:
	defw l208_fin,208		;875a   208
	defb 041h,0efh,0ffh,0a3h,028h,013h,029h,03ah	;875e   A=STRIG(2):
	defb 08bh,041h,0dah	;8766   IFATHEN
	defb 098h,053h,054h,02ch,013h,03ah	;8769   POKEST,2:
	defb 089h,00dh,0a0h,087h	;876f   GOTO214
	defb 000h	;8773
l208_fin:
; Un rato, y un numero al azar para el codigo maquina
l210:
	defw l210_fin,210		;8774   210
	defb 082h,049h,0efh,011h,0d9h,00fh,07fh,03ah	;8778   FORI=0TO127:
	defb 083h	;8780   NEXT
	defb 000h	;8781
l210_fin:
; Un rato, y un numero al azar para el codigo maquina
l212:
	defw l212_fin,212		;8782   212
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,01ch,000h,001h,029h,03ah	;8786   A=INT(RND(1)*256):
	defb 098h,052h,044h,02ch,041h,03ah	;8796   POKERD,A:
	defb 089h,00dh,019h,087h	;879c   GOTO202
	defb 000h	;87a0
l212_fin:

; ===== EMPIEZA LA PARTIDA =====
; El mar, vacio
l214:
	defw l214_fin,214		;87a1   214
	defb 041h,0efh,0ddh,012h,028h,011h,029h	;87a5   A=USR1(0)
	defb 000h	;87ac
l214_fin:
; El motor del avion
l216:
	defw l216_fin,216		;87ad   216
	defb 0c4h,015h,02ch,00fh,080h,03ah	;87b1   SOUND4,128:
	defb 0c4h,016h,02ch,011h	;87b7   SOUND5,0
	defb 000h	;87bb
l216_fin:
; El motor del avion
l218:
	defw l218_fin,218		;87bc   218
	defb 0c4h,00fh,00bh,02ch,011h,03ah	;87c0   SOUND11,0:
	defb 0c4h,00fh,00ch,02ch,00fh,040h	;87c6   SOUND12,64
	defb 000h	;87cc
l218_fin:
; El azar sale del reloj
l220:
	defw l220_fin,220		;87cd   220
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,0f2h,0cbh,029h,0f3h,01ch,000h,001h,029h,03ah	;87d1   A=INT(RND(-TIME)*256):
	defb 098h,052h,044h,02ch,041h	;87e2   POKERD,A
	defb 000h	;87e7
l220_fin:
; Borra los barcos que quedan
l222:
	defw l222_fin,222		;87e8   222
	defb 082h,049h,0efh,011h,0d9h,016h,03ah	;87ec   FORI=0TO5:
	defb 0c6h,00ch,0d9h,018h,0f1h,049h,02ch,00ch,027h,000h,03ah	;87f3   VPOKE&H18D9+I,&H27:
	defb 083h	;87fe   NEXT
	defb 000h	;87ff
l222_fin:
; Los puntos a cero, y cuatro barcos
l224:
	defw l224_fin,224		;8800   224
	defb 082h,049h,0efh,011h,0d9h,014h	;8804   FORI=0TO3
	defb 000h	;880a
l224_fin:
; Los puntos a cero, y cuatro barcos
l226:
	defw l226_fin,226		;880b   226
	defb 098h,053h,043h,0f1h,049h,0f1h,012h,02ch,011h,03ah	;880f   POKESC+I+1,0:
	defb 0c6h,00ch,09ah,018h,0f1h,049h,02ch,011h,03ah	;8819   VPOKE&H189A+I,0:
	defb 0c6h,00ch,0dbh,018h,0f1h,049h,02ch,00ch,029h,000h	;8822   VPOKE&H18DB+I,&H29
	defb 000h	;882c
l226_fin:
; Los puntos a cero, y cuatro barcos
l228:
	defw l228_fin,228		;882d   228
	defb 083h	;8831   NEXT
	defb 000h	;8832
l228_fin:
; Cuatro barcos, y aun no se ha dado el de regalo
l230:
	defw l230_fin,230		;8833   230
	defb 098h,04ch,045h,02ch,015h,03ah	;8837   POKELE,4:
	defb 098h,053h,046h,02ch,011h,03ah	;883d   POKESF,0:
	defb 098h,048h,046h,02ch,012h	;8843   POKEHF,1
	defb 000h	;8848
l230_fin:
; El nivel
l232:
	defw l232_fin,232		;8849   232
	defb 04ch,056h,0efh,011h	;884d   LV=0
	defb 000h	;8851
l232_fin:
; GAME START
l234:
	defw l234_fin,234		;8852   234
	defb 082h,049h,0efh,011h,0d9h,01ah	;8856   FORI=0TO9
	defb 000h	;885c
l234_fin:
; GAME START
l236:
	defw l236_fin,236		;885d   236
	defb 0c6h,00ch,047h,019h,0f1h,049h,02ch,0ffh,097h,028h,00ch,094h,0ach,0f1h,049h,029h	;8861   VPOKE&H1947+I,PEEK(&HAC94+I)
	defb 000h	;8871
l236_fin:
; GAME START
l238:
	defw l238_fin,238		;8872   238
	defb 082h,04ah,0efh,011h,0d9h,00fh,07fh,03ah	;8876   FORJ=0TO127:
	defb 083h	;887e   NEXT
	defb 000h	;887f
l238_fin:
; GAME START
l240:
	defw l240_fin,240		;8880   240
	defb 083h	;8884   NEXT
	defb 000h	;8885
l240_fin:
; GAME START
l242:
	defw l242_fin,242		;8886   242
	defb 082h,049h,0efh,011h,0d9h,01ch,0ffh,00fh,03ah	;888a   FORI=0TO4095:
	defb 083h	;8893   NEXT
	defb 000h	;8894
l242_fin:

; ===== CADA NIVEL =====
; El mar, vacio
l244:
	defw l244_fin,244		;8895   244
	defb 041h,0efh,0ddh,012h,028h,011h,029h	;8899   A=USR1(0)
	defb 000h	;88a0
l244_fin:
; El motor del avion
l246:
	defw l246_fin,246		;88a1   246
	defb 0c4h,015h,02ch,00fh,080h,03ah	;88a5   SOUND4,128:
	defb 0c4h,016h,02ch,011h	;88ab   SOUND5,0
	defb 000h	;88af
l246_fin:
; El motor del avion
l248:
	defw l248_fin,248		;88b0   248
	defb 0c4h,00fh,00bh,02ch,011h,03ah	;88b4   SOUND11,0:
	defb 0c4h,00fh,00ch,02ch,00fh,040h	;88ba   SOUND12,64
	defb 000h	;88c0
l248_fin:
; El siguiente; despues del cuarto, otra vez el primero
l250:
	defw l250_fin,250		;88c1   250
	defb 04ch,056h,0efh,04ch,056h,0f1h,012h,03ah	;88c5   LV=LV+1:
	defb 08bh,04ch,056h,0efh,016h,0dah	;88cd   IFLV=5THEN
	defb 04ch,056h,0efh,012h	;88d3   LV=1
	defb 000h	;88d7
l250_fin:
; La dificultad, y que avion sale
l252:
	defw l252_fin,252		;88d8   252
	defb 098h,054h,04dh,02ch,04ch,056h,0f3h,015h,0f2h,012h,03ah	;88dc   POKETM,LV*4-1:
	defb 098h,050h,045h,02ch,04ch,056h,0f2h,012h	;88e7   POKEPE,LV-1
	defb 000h	;88ef
l252_fin:
; LEVEL y el numero, letra a letra
l254:
	defw l254_fin,254		;88f0   254
	defb 08ch,00eh,008h,001h,03ah	;88f4   RESTORE264:
	defb 082h,049h,0efh,011h,0d9h,016h	;88f9   FORI=0TO5
	defb 000h	;88ff
l254_fin:
; LEVEL y el numero, letra a letra
l256:
	defw l256_fin,256		;8900   256
	defb 087h,041h,024h,03ah	;8904   READA$:
	defb 0c6h,00ch,048h,019h,0f1h,049h,02ch,0ffh,094h,028h,022h,026h,048h,022h,0f1h,041h,024h,029h	;8908   VPOKE&H1948+I,VAL("&H"+A$)
	defb 000h	;891a
l256_fin:
; LEVEL y el numero, letra a letra
l258:
	defw l258_fin,258		;891b   258
	defb 082h,04ah,0efh,011h,0d9h,00fh,07fh,03ah	;891f   FORJ=0TO127:
	defb 083h	;8927   NEXT
	defb 000h	;8928
l258_fin:
; LEVEL y el numero, letra a letra
l260:
	defw l260_fin,260		;8929   260
	defb 083h,03ah	;892d   NEXT:
	defb 082h,049h,0efh,011h,0d9h,01ch,0ffh,007h,03ah	;892f   FORI=0TO2047:
	defb 083h	;8938   NEXT
	defb 000h	;8939
l260_fin:
; LEVEL y el numero, letra a letra
l262:
	defw l262_fin,262		;893a   262
	defb 0c6h,00ch,04eh,019h,02ch,04ch,056h	;893e   VPOKE&H194E,LV
	defb 000h	;8945
l262_fin:
; LEVEL, en los numeros de sus dibujos
l264:
	defw l264_fin,264		;8946   264
	defb 084h,031h,035h,02ch,030h,045h,02ch,031h,046h,02ch,030h,045h,02ch,031h,035h,02ch,032h,037h	;894a   DATA15,0E,1F,0E,15,27
	defb 000h	;895c
l264_fin:
; Un rato
l266:
	defw l266_fin,266		;895d   266
	defb 082h,049h,0efh,011h,0d9h,01ch,0ffh,00fh,03ah	;8961   FORI=0TO4095:
	defb 083h	;896a   NEXT
	defb 000h	;896b
l266_fin:

; ===== CADA BARCO =====
; El mar, vacio
l268:
	defw l268_fin,268		;896c   268
	defb 041h,0efh,0ddh,012h,028h,011h,029h	;8970   A=USR1(0)
	defb 000h	;8977
l268_fin:
; El tiempo, entero
l270:
	defw l270_fin,270		;8978   270
	defb 098h,04dh,043h,02ch,011h,03ah	;897c   POKEMC,0:
	defb 098h,054h,043h,02ch,014h	;8982   POKETC,3
	defb 000h	;8987
l270_fin:
; El barco, en el centro
l272:
	defw l272_fin,272		;8988   272
	defb 098h,048h,058h,02ch,00fh,016h	;898c   POKEHX,22
	defb 000h	;8992
l272_fin:
; El barco, en el centro
l274:
	defw l274_fin,274		;8993   274
	defb 098h,048h,056h,02ch,00ch,08bh,000h,03ah	;8997   POKEHV,&H8B:
	defb 098h,048h,056h,0f1h,012h,02ch,00ch,018h,000h	;899f   POKEHV+1,&H18
	defb 000h	;89a8
l274_fin:
; Nada en el aire
l276:
	defw l276_fin,276		;89a9   276
	defb 098h,046h,059h,02ch,00fh,0d1h,03ah	;89ad   POKEFY,209:
	defb 0c6h,00ch,000h,01bh,02ch,00fh,0d1h	;89b4   VPOKE&H1B00,209
	defb 000h	;89bb
l276_fin:
; Nada en el aire
l278:
	defw l278_fin,278		;89bc   278
	defb 098h,051h,059h,02ch,00fh,0d1h,03ah	;89c0   POKEQY,209:
	defb 0c6h,00ch,004h,01bh,02ch,00fh,0d1h	;89c7   VPOKE&H1B04,209
	defb 000h	;89ce
l278_fin:
; Nada en el aire
l280:
	defw l280_fin,280		;89cf   280
	defb 098h,051h,046h,02ch,011h	;89d3   POKEQF,0
	defb 000h	;89d8
l280_fin:
; Veinte tiros
l282:
	defw l282_fin,282		;89d9   282
	defb 098h,042h,04ch,02ch,00fh,014h,03ah	;89dd   POKEBL,20:
	defb 0c6h,00ch,05dh,019h,02ch,013h,03ah	;89e4   VPOKE&H195D,2:
	defb 0c6h,00ch,05eh,019h,02ch,011h	;89eb   VPOKE&H195E,0
	defb 000h	;89f1
l282_fin:
; Nada pendiente, y ningun acierto
l284:
	defw l284_fin,284		;89f2   284
	defb 098h,053h,042h,02ch,011h,03ah	;89f6   POKESB,0:
	defb 098h,046h,042h,02ch,011h,03ah	;89fc   POKEFB,0:
	defb 098h,042h,042h,02ch,011h,03ah	;8a02   POKEBB,0:
	defb 098h,044h,042h,02ch,011h	;8a08   POKEDB,0
	defb 000h	;8a0d
l284_fin:
; Nada pendiente, y ningun acierto
l286:
	defw l286_fin,286		;8a0e   286
	defb 098h,047h,044h,02ch,011h,03ah	;8a12   POKEGD,0:
	defb 098h,050h,044h,02ch,011h,03ah	;8a18   POKEPD,0:
	defb 098h,053h,044h,02ch,011h	;8a1e   POKESD,0
	defb 000h	;8a23
l286_fin:
; Nada pendiente, y ningun acierto
l288:
	defw l288_fin,288		;8a24   288
	defb 098h,048h,04dh,02ch,011h,03ah	;8a28   POKEHM,0:
	defb 098h,050h,04dh,02ch,011h,03ah	;8a2e   POKEPM,0:
	defb 098h,050h,043h,02ch,011h	;8a34   POKEPC,0
	defb 000h	;8a39
l288_fin:
; Nada pendiente, y ningun acierto
l290:
	defw l290_fin,290		;8a3a   290
	defb 098h,046h,054h,02ch,00fh,0ffh,03ah	;8a3e   POKEFT,255:
	defb 098h,046h,046h,02ch,011h	;8a45   POKEFF,0
	defb 000h	;8a4a
l290_fin:
; Borra los tiros y la barra
l292:
	defw l292_fin,292		;8a4b   292
	defb 082h,049h,0efh,011h,0d9h,00fh,017h	;8a4f   FORI=0TO23
	defb 000h	;8a56
l292_fin:
; Borra los tiros y la barra
l294:
	defw l294_fin,294		;8a57   294
	defb 098h,053h,041h,0f1h,049h,0f3h,013h,02ch,00fh,0d1h,03ah	;8a5b   POKESA+I*2,209:
	defb 0c6h,00ch,020h,01bh,0f1h,049h,0f3h,015h,02ch,00fh,0d1h,03ah	;8a66   VPOKE&H1B20+I*4,209:
	defb 0c6h,00ch,018h,018h,0f1h,049h,0f3h,00fh,020h,02ch,00ch,027h,000h	;8a72   VPOKE&H1818+I*32,&H27
	defb 000h	;8a7f
l294_fin:
; Borra los tiros y la barra
l296:
	defw l296_fin,296		;8a80   296
	defb 083h	;8a84   NEXT
	defb 000h	;8a85
l296_fin:
; Las dos barras: la del tiempo y la de los submarinos
l298:
	defw l298_fin,298		;8a86   298
	defb 0c6h,00ch,018h,01ah,02ch,00ch,0d0h,000h	;8a8a   VPOKE&H1A18,&HD0
	defb 000h	;8a92
l298_fin:
; Las dos barras: la del tiempo y la de los submarinos
l300:
	defw l300_fin,300		;8a93   300
	defb 098h,054h,056h,02ch,00ch,078h,000h,03ah	;8a97   POKETV,&H78:
	defb 098h,054h,056h,0f1h,012h,02ch,00ch,019h,000h	;8a9f   POKETV+1,&H19
	defb 000h	;8aa8
l300_fin:
; Las dos barras: la del tiempo y la de los submarinos
l302:
	defw l302_fin,302		;8aa9   302
	defb 098h,053h,056h,02ch,00ch,0f8h,000h,03ah	;8aad   POKESV,&HF8:
	defb 098h,053h,056h,0f1h,012h,02ch,00ch,01ah,000h	;8ab5   POKESV+1,&H1A
	defb 000h	;8abe
l302_fin:
; El barco fantasma
l304:
	defw l304_fin,304		;8abf   304
	defb 098h,047h,050h,02ch,012h,03ah	;8ac3   POKEGP,1:
	defb 098h,047h,058h,02ch,00ch,0fbh,000h	;8ac9   POKEGX,&HFB
	defb 000h	;8ad0
l304_fin:
; El barco fantasma
l306:
	defw l306_fin,306		;8ad1   306
	defb 098h,047h,056h,02ch,00ch,0bdh,000h,03ah	;8ad5   POKEGV,&HBD:
	defb 098h,047h,056h,0f1h,012h,02ch,00ch,01ah,000h	;8add   POKEGV+1,&H1A
	defb 000h	;8ae6
l306_fin:
; El barco fantasma
l308:
	defw l308_fin,308		;8ae7   308
	defb 098h,047h,054h,02ch,00fh,0ffh,03ah	;8aeb   POKEGT,255:
	defb 098h,047h,046h,02ch,011h	;8af2   POKEGF,0
	defb 000h	;8af7
l308_fin:
; El barco fantasma
l310:
	defw l310_fin,310		;8af8   310
	defb 098h,047h,053h,02ch,012h,03ah	;8afc   POKEGS,1:
	defb 098h,047h,051h,02ch,012h,03ah	;8b02   POKEGQ,1:
	defb 098h,047h,043h,02ch,012h	;8b08   POKEGC,1
	defb 000h	;8b0d
l310_fin:
; El avion
l312:
	defw l312_fin,312		;8b0e   312
	defb 098h,050h,050h,02ch,012h,03ah	;8b12   POKEPP,1:
	defb 098h,050h,058h,02ch,00ch,0fbh,000h	;8b18   POKEPX,&HFB
	defb 000h	;8b1f
l312_fin:
; El avion
l314:
	defw l314_fin,314		;8b20   314
	defb 098h,050h,056h,02ch,00ch,0fdh,000h,03ah	;8b24   POKEPV,&HFD:
	defb 098h,050h,056h,0f1h,012h,02ch,00ch,017h,000h	;8b2c   POKEPV+1,&H17
	defb 000h	;8b35
l314_fin:
; El avion
l316:
	defw l316_fin,316		;8b36   316
	defb 098h,050h,054h,02ch,0ffh,097h,028h,054h,04dh,029h,0f8h,00fh,0ffh,0f6h,00fh,03fh,0f1h,0ffh,085h,028h,0ffh,088h,028h,012h	;8b3a   POKEPT,PEEK(TM)XOR255AND63+INT(RND(1)*32)
	defb 029h,0f3h,00fh,020h,029h	;8b52
	defb 000h	;8b57
l316_fin:
; El avion
l318:
	defw l318_fin,318		;8b58   318
	defb 098h,050h,046h,02ch,011h	;8b5c   POKEPF,0
	defb 000h	;8b61
l318_fin:
; Los submarinos
l320:
	defw l320_fin,320		;8b62   320
	defb 082h,049h,0efh,011h,0d9h,018h	;8b66   FORI=0TO7
	defb 000h	;8b6c
l320_fin:
; Los submarinos
l322:
	defw l322_fin,322		;8b6d   322
	defb 098h,041h,044h,0f1h,049h,0f3h,019h,0f1h,015h,02ch,011h,03ah	;8b71   POKEAD+I*8+4,0:
	defb 098h,041h,044h,0f1h,049h,0f3h,019h,0f1h,018h,02ch,011h	;8b7d   POKEAD+I*8+7,0
	defb 000h	;8b88
l322_fin:
; Los submarinos
l324:
	defw l324_fin,324		;8b89   324
	defb 098h,041h,044h,0f1h,049h,0f3h,019h,0f1h,016h,02ch,0ffh,097h,028h,054h,04dh,029h,0f8h,00fh,0ffh,0f6h,00fh,01fh,0f1h,0ffh	;8b8d   POKEAD+I*8+5,PEEK(TM)XOR255AND31+INT(RND(1)*32)
	defb 085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,020h,029h	;8ba5
	defb 000h	;8bb0
l324_fin:
; Por que lado
l326:
	defw l326_fin,326		;8bb1   326
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,013h,029h,03ah	;8bb5   A=INT(RND(1)*2):
	defb 08bh,041h,089h,00dh,045h,08ch	;8bc3   IFAGOTO336
	defb 000h	;8bc9
l326_fin:
; Por la izquierda
l328:
	defw l328_fin,328		;8bca   328
	defb 098h,041h,044h,0f1h,049h,0f3h,019h,0f1h,017h,02ch,0ffh,097h,028h,041h,044h,0f1h,049h,0f3h,019h,0f1h,017h,029h,0f6h,014h	;8bce   POKEAD+I*8+6,PEEK(AD+I*8+6)AND3OR16:
	defb 0f7h,00fh,010h,03ah	;8be6
	defb 098h,041h,044h,0f1h,049h,0f3h,019h,0f1h,012h,02ch,00fh,0fbh	;8bea   POKEAD+I*8+1,251
	defb 000h	;8bf6
l328_fin:
; Por la izquierda
l330:
	defw l330_fin,330		;8bf7   330
	defb 098h,041h,044h,0f1h,049h,0f3h,019h,0f1h,013h,02ch,0ffh,085h,028h,028h,00ch,0c0h,018h,0f1h,049h,0f3h,00fh,040h,0f2h,014h	;8bfb   POKEAD+I*8+2,INT((&H18C0+I*64-3)MOD256)
	defb 029h,0fbh,01ch,000h,001h,029h	;8c13
	defb 000h	;8c19
l330_fin:
; Por la izquierda
l332:
	defw l332_fin,332		;8c1a   332
	defb 098h,041h,044h,0f1h,049h,0f3h,019h,0f1h,014h,02ch,0ffh,085h,028h,028h,00ch,0c0h,018h,0f1h,049h,0f3h,00fh,040h,0f2h,014h	;8c1e   POKEAD+I*8+3,INT((&H18C0+I*64-3)/256)
	defb 029h,0f4h,01ch,000h,001h,029h	;8c36
	defb 000h	;8c3c
l332_fin:
; Por la izquierda
l334:
	defw l334_fin,334		;8c3d   334
	defb 089h,00dh,0bah,08ch	;8c41   GOTO342
	defb 000h	;8c45
l334_fin:
; Por la derecha
l336:
	defw l336_fin,336		;8c46   336
	defb 098h,041h,044h,0f1h,049h,0f3h,019h,0f1h,017h,02ch,0ffh,097h,028h,041h,044h,0f1h,049h,0f3h,019h,0f1h,017h,029h,0f6h,014h	;8c4a   POKEAD+I*8+6,PEEK(AD+I*8+6)AND3OR32:
	defb 0f7h,00fh,020h,03ah	;8c62
	defb 098h,041h,044h,0f1h,049h,0f3h,019h,0f1h,012h,02ch,00fh,030h	;8c66   POKEAD+I*8+1,48
	defb 000h	;8c72
l336_fin:
; Por la derecha
l338:
	defw l338_fin,338		;8c73   338
	defb 098h,041h,044h,0f1h,049h,0f3h,019h,0f1h,013h,02ch,0ffh,085h,028h,028h,00ch,0c0h,018h,0f1h,049h,0f3h,00fh,040h,0f1h,00fh	;8c77   POKEAD+I*8+2,INT((&H18C0+I*64+24)MOD256)
	defb 018h,029h,0fbh,01ch,000h,001h,029h	;8c8f
	defb 000h	;8c96
l338_fin:
; Por la derecha
l340:
	defw l340_fin,340		;8c97   340
	defb 098h,041h,044h,0f1h,049h,0f3h,019h,0f1h,014h,02ch,0ffh,085h,028h,028h,00ch,0c0h,018h,0f1h,049h,0f3h,00fh,040h,0f1h,00fh	;8c9b   POKEAD+I*8+3,INT((&H18C0+I*64+24)/256)
	defb 018h,029h,0f4h,01ch,000h,001h,029h	;8cb3
	defb 000h	;8cba
l340_fin:
; El siguiente
l342:
	defw l342_fin,342		;8cbb   342
	defb 083h	;8cbf   NEXT
	defb 000h	;8cc0
l342_fin:
; Si no lo acaban de hundir, sigue
l344:
	defw l344_fin,344		;8cc1   344
	defb 041h,0efh,0ffh,097h,028h,048h,046h,029h,03ah	;8cc5   A=PEEK(HF):
	defb 08bh,041h,0efh,011h,089h,00dh,047h,08dh	;8cce   IFA=0GOTO360
	defb 000h	;8cd6
l344_fin:
; Un barco menos
l346:
	defw l346_fin,346		;8cd7   346
	defb 098h,048h,046h,02ch,011h	;8cdb   POKEHF,0
	defb 000h	;8ce0
l346_fin:
; Un barco menos
l348:
	defw l348_fin,348		;8ce1   348
	defb 041h,0efh,0ffh,097h,028h,04ch,045h,029h,03ah	;8ce5   A=PEEK(LE):
	defb 041h,0efh,041h,0f2h,012h,03ah	;8cee   A=A-1:
	defb 098h,04ch,045h,02ch,041h,03ah	;8cf4   POKELE,A:
	defb 0c6h,00ch,0deh,018h,0f2h,041h,02ch,00ch,027h,000h	;8cfa   VPOKE&H18DE-A,&H27
	defb 000h	;8d04
l348_fin:
; READY
l350:
	defw l350_fin,350		;8d05   350
	defb 082h,049h,0efh,011h,0d9h,015h	;8d09   FORI=0TO4
	defb 000h	;8d0f
l350_fin:
; READY
l352:
	defw l352_fin,352		;8d10   352
	defb 0c6h,00ch,049h,019h,0f1h,049h,02ch,0ffh,097h,028h,00ch,09eh,0ach,0f1h,049h,029h	;8d14   VPOKE&H1949+I,PEEK(&HAC9E+I)
	defb 000h	;8d24
l352_fin:
; READY
l354:
	defw l354_fin,354		;8d25   354
	defb 082h,04ah,0efh,011h,0d9h,00fh,07fh,03ah	;8d29   FORJ=0TO127:
	defb 083h	;8d31   NEXT
	defb 000h	;8d32
l354_fin:
; READY
l356:
	defw l356_fin,356		;8d33   356
	defb 083h	;8d37   NEXT
	defb 000h	;8d38
l356_fin:
; READY
l358:
	defw l358_fin,358		;8d39   358
	defb 082h,049h,0efh,011h,0d9h,01ch,0ffh,00fh,03ah	;8d3d   FORI=0TO4095:
	defb 083h	;8d46   NEXT
	defb 000h	;8d47
l358_fin:

; ===== EL JUEGO =====
; El mar, vacio
l360:
	defw l360_fin,360		;8d48   360
	defb 041h,0efh,0ddh,012h,028h,011h,029h	;8d4c   A=USR1(0)
	defb 000h	;8d53
l360_fin:
; Una vuelta, en codigo maquina
l362:
	defw l362_fin,362		;8d54   362
	defb 041h,0efh,0ddh,014h,028h,011h,029h	;8d58   A=USR3(0)
	defb 000h	;8d5f
l362_fin:
; Un rato
l364:
	defw l364_fin,364		;8d60   364
	defb 082h,049h,0efh,011h,0d9h,00fh,07fh,03ah	;8d64   FORI=0TO127:
	defb 083h	;8d6c   NEXT
	defb 000h	;8d6d
l364_fin:
; Un numero al azar
l366:
	defw l366_fin,366		;8d6e   366
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,01ch,000h,001h,029h,03ah	;8d72   A=INT(RND(1)*256):
	defb 098h,052h,044h,02ch,041h	;8d82   POKERD,A
	defb 000h	;8d87
l366_fin:
; Se ha acabado el tiempo
l368:
	defw l368_fin,368		;8d88   368
	defb 041h,0efh,0ffh,097h,028h,054h,043h,029h,03ah	;8d8c   A=PEEK(TC):
	defb 08bh,041h,0efh,011h,089h,00dh,014h,08fh	;8d95   IFA=0GOTO414
	defb 000h	;8d9d
l368_fin:
; El barco sigue entero
l370:
	defw l370_fin,370		;8d9e   370
	defb 041h,0efh,0ffh,097h,028h,048h,046h,029h,03ah	;8da2   A=PEEK(HF):
	defb 08bh,041h,0efh,011h,089h,00dh,053h,08dh	;8dab   IFA=0GOTO362
	defb 000h	;8db3
l370_fin:

; ===== EL NAUFRAGIO =====
; Seis trozos, donde estaba el barco
l372:
	defw l372_fin,372		;8db4   372
	defb 082h,049h,0efh,011h,0d9h,016h	;8db8   FORI=0TO5
	defb 000h	;8dbe
l372_fin:
; Seis trozos, donde estaba el barco
l374:
	defw l374_fin,374		;8dbf   374
	defb 041h,028h,049h,029h,0efh,0ffh,097h,028h,048h,058h,029h,0f3h,015h,0f1h,019h,03ah	;8dc3   A(I)=PEEK(HX)*4+8:
	defb 042h,028h,049h,029h,0efh,00fh,028h	;8dd3   B(I)=40
	defb 000h	;8dda
l374_fin:
; Seis trozos, donde estaba el barco
l376:
	defw l376_fin,376		;8ddb   376
	defb 083h	;8ddf   NEXT
	defb 000h	;8de0
l376_fin:
; Ocho pasos, con todo lo demas en marcha y el ruido que se apaga
l378:
	defw l378_fin,378		;8de1   378
	defb 082h,049h,0efh,011h,0d9h,018h	;8de5   FORI=0TO7
	defb 000h	;8deb
l378_fin:
; Ocho pasos, con todo lo demas en marcha y el ruido que se apaga
l380:
	defw l380_fin,380		;8dec   380
	defb 041h,0efh,0ddh,014h,028h,011h,029h	;8df0   A=USR3(0)
	defb 000h	;8df7
l380_fin:
; Ocho pasos, con todo lo demas en marcha y el ruido que se apaga
l382:
	defw l382_fin,382		;8df8   382
	defb 0c4h,019h,02ch,011h,03ah	;8dfc   SOUND8,0:
	defb 0c4h,01ah,02ch,00fh,00fh,0f2h,049h,0f3h,013h,0f1h,012h	;8e01   SOUND9,15-I*2+1
	defb 000h	;8e0c
l382_fin:
; Ocho pasos, con todo lo demas en marcha y el ruido que se apaga
l384:
	defw l384_fin,384		;8e0d   384
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,01ch,000h,001h,029h,03ah	;8e11   A=INT(RND(1)*256):
	defb 098h,052h,044h,02ch,041h	;8e21   POKERD,A
	defb 000h	;8e26
l384_fin:
; Cada trozo salta a su manera, con algo de azar
l386:
	defw l386_fin,386		;8e27   386
	defb 082h,04ah,0efh,011h,0d9h,016h	;8e2b   FORJ=0TO5
	defb 000h	;8e31
l386_fin:
; Cada trozo salta a su manera, con algo de azar
l388:
	defw l388_fin,388		;8e32   388
	defb 041h,028h,04ah,029h,0efh,041h,028h,04ah,029h,0f1h,043h,028h,04ah,029h,0f1h,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h	;8e36   A(J)=A(J)+C(J)+INT(RND(1)*5)-2:
	defb 016h,029h,0f2h,013h,03ah	;8e4e
	defb 042h,028h,04ah,029h,0efh,042h,028h,04ah,029h,0f1h,044h,028h,04ah,029h	;8e53   B(J)=B(J)+D(J)
	defb 000h	;8e61
l388_fin:
; Cada trozo salta a su manera, con algo de azar
l390:
	defw l390_fin,390		;8e62   390
	defb 08bh,041h,028h,04ah,029h,0eeh,0efh,00fh,0bch,0dah	;8e66   IFA(J)>=188THEN
	defb 042h,028h,04ah,029h,0efh,00fh,0d1h	;8e70   B(J)=209
	defb 000h	;8e77
l390_fin:
; Cada trozo salta a su manera, con algo de azar
l392:
	defw l392_fin,392		;8e78   392
	defb 0b3h,0c7h,013h,0f1h,04ah,02ch,028h,041h,028h,04ah,029h,02ch,042h,028h,04ah,029h,029h,02ch,017h,02ch,0ffh,085h,028h,0ffh	;8e7c   PUTSPRITE2+J,(A(J),B(J)),6,INT(RND(1)*8)
	defb 088h,028h,012h,029h,0f3h,019h,029h	;8e94
	defb 000h	;8e9b
l392_fin:
; Cada trozo salta a su manera, con algo de azar
l394:
	defw l394_fin,394		;8e9c   394
	defb 083h	;8ea0   NEXT
	defb 000h	;8ea1
l394_fin:
; El siguiente paso
l396:
	defw l396_fin,396		;8ea2   396
	defb 083h	;8ea6   NEXT
	defb 000h	;8ea7
l396_fin:
; Quita los sprites
l398:
	defw l398_fin,398		;8ea8   398
	defb 082h,049h,0efh,011h,0d9h,00fh,01fh	;8eac   FORI=0TO31
	defb 000h	;8eb3
l398_fin:
; Quita los sprites
l400:
	defw l400_fin,400		;8eb4   400
	defb 0c6h,00ch,000h,01bh,0f1h,049h,0f3h,015h,02ch,00fh,0d1h	;8eb8   VPOKE&H1B00+I*4,209
	defb 000h	;8ec3
l400_fin:
; Quita los sprites
l402:
	defw l402_fin,402		;8ec4   402
	defb 083h	;8ec8   NEXT
	defb 000h	;8ec9
l402_fin:
; El mar, vacio
l404:
	defw l404_fin,404		;8eca   404
	defb 041h,0efh,0ddh,012h,028h,011h,029h	;8ece   A=USR1(0)
	defb 000h	;8ed5
l404_fin:
; El motor del avion
l406:
	defw l406_fin,406		;8ed6   406
	defb 0c4h,015h,02ch,00fh,080h,03ah	;8eda   SOUND4,128:
	defb 0c4h,016h,02ch,011h	;8ee0   SOUND5,0
	defb 000h	;8ee4
l406_fin:
; El motor del avion
l408:
	defw l408_fin,408		;8ee5   408
	defb 0c4h,00fh,00bh,02ch,011h,03ah	;8ee9   SOUND11,0:
	defb 0c4h,00fh,00ch,02ch,00fh,040h	;8eef   SOUND12,64
	defb 000h	;8ef5
l408_fin:
; No quedan barcos
l410:
	defw l410_fin,410		;8ef6   410
	defb 041h,0efh,0ffh,097h,028h,04ch,045h,029h,03ah	;8efa   A=PEEK(LE):
	defb 08bh,041h,0efh,011h,089h,00dh,0d4h,092h	;8f03   IFA=0GOTO484
	defb 000h	;8f0b
l410_fin:
; Otro barco
l412:
	defw l412_fin,412		;8f0c   412
	defb 089h,00dh,06bh,089h	;8f10   GOTO268
	defb 000h	;8f14
l412_fin:

; ===== SE ACABA EL TIEMPO =====
; El mar, vacio, y sin sonido
l414:
	defw l414_fin,414		;8f15   414
	defb 041h,0efh,0ddh,012h,028h,011h,029h	;8f19   A=USR1(0)
	defb 000h	;8f20
l414_fin:
; El mar, vacio, y sin sonido
l416:
	defw l416_fin,416		;8f21   416
	defb 0c4h,019h,02ch,011h,03ah	;8f25   SOUND8,0:
	defb 0c4h,01ah,02ch,011h	;8f2a   SOUND9,0
	defb 000h	;8f2e
l416_fin:
; El mar, vacio, y sin sonido
l418:
	defw l418_fin,418		;8f2f   418
	defb 0c4h,015h,02ch,00fh,080h,03ah	;8f33   SOUND4,128:
	defb 0c4h,016h,02ch,011h	;8f39   SOUND5,0
	defb 000h	;8f3d
l418_fin:
; El mar, vacio, y sin sonido
l420:
	defw l420_fin,420		;8f3e   420
	defb 0c4h,00fh,00bh,02ch,011h,03ah	;8f42   SOUND11,0:
	defb 0c4h,00fh,00ch,02ch,00fh,040h	;8f48   SOUND12,64
	defb 000h	;8f4e
l420_fin:
; El mar, vacio, y sin sonido
l422:
	defw l422_fin,422		;8f4f   422
	defb 082h,049h,0efh,011h,0d9h,00fh,01fh,03ah	;8f53   FORI=0TO31:
	defb 0c6h,00ch,000h,01bh,0f1h,049h,0f3h,015h,02ch,00fh,0d1h,03ah	;8f5b   VPOKE&H1B00+I*4,209:
	defb 083h	;8f67   NEXT
	defb 000h	;8f68
l422_fin:
; Hacen falta quince submarinos
l424:
	defw l424_fin,424		;8f69   424
	defb 041h,0efh,0ffh,097h,028h,053h,044h,029h,03ah	;8f6d   A=PEEK(SD):
	defb 08bh,041h,0f0h,00fh,00fh,089h,00dh,073h,092h	;8f76   IFA<15GOTO474
	defb 000h	;8f7f
l424_fin:
; COMPLETE
l426:
	defw l426_fin,426		;8f80   426
	defb 08ch,00eh,0ceh,001h,03ah	;8f84   RESTORE462:
	defb 082h,049h,0efh,011h,0d9h,018h	;8f89   FORI=0TO7
	defb 000h	;8f8f
l426_fin:
; COMPLETE
l428:
	defw l428_fin,428		;8f90   428
	defb 087h,041h,024h,03ah	;8f94   READA$:
	defb 0c6h,00ch,048h,019h,0f1h,049h,02ch,0ffh,094h,028h,022h,026h,048h,022h,0f1h,041h,024h,029h	;8f98   VPOKE&H1948+I,VAL("&H"+A$)
	defb 000h	;8faa
l428_fin:
; COMPLETE
l430:
	defw l430_fin,430		;8fab   430
	defb 082h,04ah,0efh,011h,0d9h,00fh,07fh,03ah	;8faf   FORJ=0TO127:
	defb 083h,03ah	;8fb7   NEXT:
	defb 083h	;8fb9   NEXT
	defb 000h	;8fba
l430_fin:
; GHOST SHIP, PLANE y SUBMARINE
l432:
	defw l432_fin,432		;8fbb   432
	defb 082h,049h,0efh,011h,0d9h,013h,03ah	;8fbf   FORI=0TO2:
	defb 082h,04ah,0efh,011h,0d9h,00fh,00ah	;8fc6   FORJ=0TO10
	defb 000h	;8fcd
l432_fin:
; GHOST SHIP, PLANE y SUBMARINE
l434:
	defw l434_fin,434		;8fce   434
	defb 087h,041h,024h,03ah	;8fd2   READA$:
	defb 0c6h,00ch,085h,019h,0f1h,049h,0f3h,00fh,040h,0f1h,04ah,02ch,0ffh,094h,028h,022h,026h,048h,022h,0f1h,041h,024h,029h	;8fd6   VPOKE&H1985+I*64+J,VAL("&H"+A$)
	defb 000h	;8fed
l434_fin:
; GHOST SHIP, PLANE y SUBMARINE
l436:
	defw l436_fin,436		;8fee   436
	defb 082h,04bh,0efh,011h,0d9h,00fh,07fh,03ah	;8ff2   FORK=0TO127:
	defb 083h,03ah	;8ffa   NEXT:
	defb 083h	;8ffc   NEXT
	defb 000h	;8ffd
l436_fin:
; Cuantos han caido de cada uno; el premio, dos por cada uno
l438:
	defw l438_fin,438		;8ffe   438
	defb 0c6h,00ch,090h,019h,0f1h,049h,0f3h,00fh,040h,02ch,0ffh,085h,028h,0ffh,097h,028h,047h,044h,0f1h,049h,029h,0f4h,00fh,00ah	;9002   VPOKE&H1990+I*64,INT(PEEK(GD+I)/10)
	defb 029h	;901a
	defb 000h	;901b
l438_fin:
; Cuantos han caido de cada uno; el premio, dos por cada uno
l440:
	defw l440_fin,440		;901c   440
	defb 082h,04ah,0efh,011h,0d9h,00fh,07fh,03ah	;9020   FORJ=0TO127:
	defb 083h	;9028   NEXT
	defb 000h	;9029
l440_fin:
; Cuantos han caido de cada uno; el premio, dos por cada uno
l442:
	defw l442_fin,442		;902a   442
	defb 0c6h,00ch,091h,019h,0f1h,049h,0f3h,00fh,040h,02ch,0ffh,097h,028h,047h,044h,0f1h,049h,029h,0fbh,00fh,00ah	;902e   VPOKE&H1991+I*64,PEEK(GD+I)MOD10
	defb 000h	;9043
l442_fin:
; Cuantos han caido de cada uno; el premio, dos por cada uno
l444:
	defw l444_fin,444		;9044   444
	defb 083h,03ah	;9048   NEXT:
	defb 05ah,0efh,028h,0ffh,097h,028h,047h,044h,029h,0f1h,0ffh,097h,028h,050h,044h,029h,0f1h,0ffh,097h,028h,053h,044h,029h,029h	;904a   Z=(PEEK(GD)+PEEK(PD)+PEEK(SD))*2
	defb 0f3h,013h	;9062
	defb 000h	;9064
l444_fin:
; BONUS, el numero y PTS
l446:
	defw l446_fin,446		;9065   446
	defb 082h,049h,0efh,011h,0d9h,016h,03ah	;9069   FORI=0TO5:
	defb 087h,041h,024h,03ah	;9070   READA$:
	defb 0c6h,00ch,045h,01ah,0f1h,049h,02ch,0ffh,094h,028h,022h,026h,048h,022h,0f1h,041h,024h,029h,03ah	;9074   VPOKE&H1A45+I,VAL("&H"+A$):
	defb 082h,04ah,0efh,011h,0d9h,00fh,07fh,03ah	;9087   FORJ=0TO127:
	defb 083h,03ah	;908f   NEXT:
	defb 083h	;9091   NEXT
	defb 000h	;9092
l446_fin:
; BONUS, el numero y PTS
l448:
	defw l448_fin,448		;9093   448
	defb 082h,049h,0efh,011h,0d9h,012h,03ah	;9097   FORI=0TO1:
	defb 0c6h,00ch,04bh,01ah,0f1h,049h,02ch,0ffh,095h,028h,0ffh,083h,028h,0ffh,082h,028h,0ffh,093h,028h,05ah,029h,02ch,0ffh,092h	;909e   VPOKE&H1A4B+I,ASC(MID$(RIGHT$(STR$(Z),LEN(STR$(Z))-1),I+1,1))-&H30
	defb 028h,0ffh,093h,028h,05ah,029h,029h,0f2h,012h,029h,02ch,049h,0f1h,012h,02ch,012h,029h,029h,0f2h,00ch,030h,000h	;90b6
	defb 000h	;90cc
l448_fin:
; BONUS, el numero y PTS
l450:
	defw l450_fin,450		;90cd   450
	defb 082h,04ah,0efh,011h,0d9h,00fh,07fh,03ah	;90d1   FORJ=0TO127:
	defb 083h,03ah	;90d9   NEXT:
	defb 083h	;90db   NEXT
	defb 000h	;90dc
l450_fin:
; BONUS, el numero y PTS
l452:
	defw l452_fin,452		;90dd   452
	defb 082h,049h,0efh,011h,0d9h,015h,03ah	;90e1   FORI=0TO4:
	defb 087h,041h,024h,03ah	;90e8   READA$:
	defb 0c6h,00ch,04dh,01ah,0f1h,049h,02ch,0ffh,094h,028h,022h,026h,048h,022h,0f1h,041h,024h,029h,03ah	;90ec   VPOKE&H1A4D+I,VAL("&H"+A$):
	defb 082h,04ah,0efh,011h,0d9h,00fh,07fh,03ah	;90ff   FORJ=0TO127:
	defb 083h,03ah	;9107   NEXT:
	defb 083h	;9109   NEXT
	defb 000h	;910a
l452_fin:
; BONUS, el numero y PTS
l454:
	defw l454_fin,454		;910b   454
	defb 082h,049h,0efh,011h,0d9h,01ch,0ffh,007h,03ah	;910f   FORI=0TO2047:
	defb 083h	;9118   NEXT
	defb 000h	;9119
l454_fin:
; Los pasa a los puntos, de diez en diez, con una nota
l456:
	defw l456_fin,456		;911a   456
	defb 059h,0efh,05ah,03ah	;911e   Y=Z:
	defb 082h,049h,0efh,012h,0d9h,05ah,03ah	;9122   FORI=1TOZ:
	defb 082h,04ah,0efh,011h,0d9h,012h,03ah	;9129   FORJ=0TO1:
	defb 0c6h,00ch,04bh,01ah,0f1h,04ah,02ch,0ffh,095h,028h,0ffh,083h,028h,0ffh,082h,028h,022h,030h,022h,0f1h,0ffh,082h,028h,0ffh	;9130   VPOKE&H1A4B+J,ASC(MID$(RIGHT$("0"+RIGHT$(STR$(Y),LEN(STR$(Y))-1),2),J+1,1))-&H30
	defb 093h,028h,059h,029h,02ch,0ffh,092h,028h,0ffh,093h,028h,059h,029h,029h,0f2h,012h,029h,02ch,013h,029h,02ch,04ah,0f1h,012h	;9148
	defb 02ch,012h,029h,029h,0f2h,00ch,030h,000h	;9160
	defb 000h	;9168
l456_fin:
; Los pasa a los puntos, de diez en diez, con una nota
l458:
	defw l458_fin,458		;9169   458
	defb 083h,03ah	;916d   NEXT:
	defb 059h,0efh,059h,0f2h,012h,03ah	;916f   Y=Y-1:
	defb 041h,0efh,0ddh,015h,028h,011h,029h,03ah	;9175   A=USR4(0):
	defb 0c1h,022h,056h,031h,033h,06fh,036h,063h,036h,034h,022h	;917d   PLAY"V13o6c64"
	defb 000h	;9188
l458_fin:
; Los pasa a los puntos, de diez en diez, con una nota
l459:
	defw l459_fin,459		;9189   459
	defb 08bh,0c1h,028h,011h,029h,089h,00dh,088h,091h	;918d   IFPLAY(0)GOTO459
	defb 000h	;9196
l459_fin:
; Los pasa a los puntos, de diez en diez, con una nota
l460:
	defw l460_fin,460		;9197   460
	defb 083h,03ah	;919b   NEXT:
	defb 0c6h,00ch,04ch,01ah,02ch,011h,03ah	;919d   VPOKE&H1A4C,0:
	defb 0c4h,00fh,00ah,02ch,00fh,010h,03ah	;91a4   SOUND10,16:
	defb 082h,049h,0efh,011h,0d9h,01ch,0ffh,00fh,03ah	;91ab   FORI=0TO4095:
	defb 083h	;91b4   NEXT
	defb 000h	;91b5
l460_fin:
; Los letreros, en los numeros de sus dibujos
l462:
	defw l462_fin,462		;91b6   462
	defb 084h,030h,043h,02ch,031h,038h,02ch,031h,036h,02ch,031h,039h,02ch,031h,035h,02ch,030h,045h,02ch,031h,044h,02ch,030h,045h	;91ba   DATA0C,18,16,19,15,0E,1D,0E
	defb 000h	;91d2
l462_fin:
; Los letreros, en los numeros de sus dibujos
l464:
	defw l464_fin,464		;91d3   464
	defb 084h,031h,030h,02ch,031h,031h,02ch,031h,038h,02ch,031h,043h,02ch,031h,044h,02ch,032h,037h,02ch,031h,043h,02ch,031h,031h	;91d7   DATA10,11,18,1C,1D,27,1C,11,12,19,27
	defb 02ch,031h,032h,02ch,031h,039h,02ch,032h,037h	;91ef
	defb 000h	;91f8
l464_fin:
; Los letreros, en los numeros de sus dibujos
l466:
	defw l466_fin,466		;91f9   466
	defb 084h,031h,039h,02ch,031h,035h,02ch,030h,041h,02ch,031h,037h,02ch,030h,045h,02ch,032h,037h,02ch,032h,037h,02ch,032h,037h	;91fd   DATA19,15,0A,17,0E,27,27,27,27,27,27
	defb 02ch,032h,037h,02ch,032h,037h,02ch,032h,037h	;9215
	defb 000h	;921e
l466_fin:
; Los letreros, en los numeros de sus dibujos
l468:
	defw l468_fin,468		;921f   468
	defb 084h,031h,043h,02ch,031h,045h,02ch,030h,042h,02ch,031h,036h,02ch,030h,041h,02ch,031h,042h,02ch,031h,032h,02ch,031h,037h	;9223   DATA1C,1E,0B,16,0A,1B,12,17,0E,27,27
	defb 02ch,030h,045h,02ch,032h,037h,02ch,032h,037h	;923b
	defb 000h	;9244
l468_fin:
; Los letreros, en los numeros de sus dibujos
l470:
	defw l470_fin,470		;9245   470
	defb 084h,030h,042h,02ch,031h,038h,02ch,031h,037h,02ch,031h,045h,02ch,031h,043h,02ch,032h,037h,02ch,030h,030h,02ch,032h,037h	;9249   DATA0B,18,17,1E,1C,27,00,27,19,1D,1C
	defb 02ch,031h,039h,02ch,031h,044h,02ch,031h,043h	;9261
	defb 000h	;926a
l470_fin:
; El nivel siguiente
l472:
	defw l472_fin,472		;926b   472
	defb 089h,00dh,094h,088h	;926f   GOTO244
	defb 000h	;9273
l472_fin:
; TIME OUT: no ha llegado a quince, y se acaba la partida
l474:
	defw l474_fin,474		;9274   474
	defb 08ch,00eh,0e2h,001h,03ah	;9278   RESTORE482:
	defb 082h,049h,0efh,011h,0d9h,018h	;927d   FORI=0TO7
	defb 000h	;9283
l474_fin:
; TIME OUT: no ha llegado a quince, y se acaba la partida
l476:
	defw l476_fin,476		;9284   476
	defb 087h,041h,024h,03ah	;9288   READA$:
	defb 0c6h,00ch,048h,019h,0f1h,049h,02ch,0ffh,094h,028h,022h,026h,048h,022h,0f1h,041h,024h,029h	;928c   VPOKE&H1948+I,VAL("&H"+A$)
	defb 000h	;929e
l476_fin:
; TIME OUT: no ha llegado a quince, y se acaba la partida
l478:
	defw l478_fin,478		;929f   478
	defb 082h,04ah,0efh,011h,0d9h,00fh,07fh,03ah	;92a3   FORJ=0TO127:
	defb 083h,03ah	;92ab   NEXT:
	defb 083h	;92ad   NEXT
	defb 000h	;92ae
l478_fin:
; TIME OUT: no ha llegado a quince, y se acaba la partida
l480:
	defw l480_fin,480		;92af   480
	defb 089h,00dh,0a9h,093h	;92b3   GOTO502
	defb 000h	;92b7
l480_fin:
; TIME OUT
l482:
	defw l482_fin,482		;92b8   482
	defb 084h,031h,044h,02ch,031h,032h,02ch,031h,036h,02ch,030h,045h,02ch,032h,037h,02ch,031h,038h,02ch,031h,045h,02ch,031h,044h	;92bc   DATA1D,12,16,0E,27,18,1E,1D
	defb 000h	;92d4
l482_fin:

; ===== SE ACABA LA PARTIDA =====
; ALL YOUR SHIPS WERE DESTROYED
l484:
	defw l484_fin,484		;92d5   484
	defb 08ch,00eh,0f0h,001h,03ah	;92d9   RESTORE496:
	defb 082h,049h,0efh,011h,0d9h,00fh,012h	;92de   FORI=0TO18
	defb 000h	;92e5
l484_fin:
; ALL YOUR SHIPS WERE DESTROYED
l486:
	defw l486_fin,486		;92e6   486
	defb 087h,041h,024h,03ah	;92ea   READA$:
	defb 0c6h,00ch,042h,019h,0f1h,049h,02ch,0ffh,094h,028h,022h,026h,048h,022h,0f1h,041h,024h,029h	;92ee   VPOKE&H1942+I,VAL("&H"+A$)
	defb 000h	;9300
l486_fin:
; ALL YOUR SHIPS WERE DESTROYED
l488:
	defw l488_fin,488		;9301   488
	defb 082h,04ah,0efh,011h,0d9h,00fh,07fh,03ah	;9305   FORJ=0TO127:
	defb 083h,03ah	;930d   NEXT:
	defb 083h	;930f   NEXT
	defb 000h	;9310
l488_fin:
; ALL YOUR SHIPS WERE DESTROYED
l490:
	defw l490_fin,490		;9311   490
	defb 082h,049h,0efh,011h,0d9h,019h	;9315   FORI=0TO8
	defb 000h	;931b
l490_fin:
; ALL YOUR SHIPS WERE DESTROYED
l492:
	defw l492_fin,492		;931c   492
	defb 087h,041h,024h,03ah	;9320   READA$:
	defb 0c6h,00ch,087h,019h,0f1h,049h,02ch,0ffh,094h,028h,022h,026h,048h,022h,0f1h,041h,024h,029h	;9324   VPOKE&H1987+I,VAL("&H"+A$)
	defb 000h	;9336
l492_fin:
; ALL YOUR SHIPS WERE DESTROYED
l494:
	defw l494_fin,494		;9337   494
	defb 082h,04ah,0efh,011h,0d9h,00fh,07fh,03ah	;933b   FORJ=0TO127:
	defb 083h,03ah	;9343   NEXT:
	defb 083h	;9345   NEXT
	defb 000h	;9346
l494_fin:
; Las letras
l496:
	defw l496_fin,496		;9347   496
	defb 084h,030h,041h,02ch,031h,035h,02ch,031h,035h,02ch,032h,037h,02ch,032h,032h,02ch,031h,038h,02ch,031h,045h,02ch,031h,042h	;934b   DATA0A,15,15,27,22,18,1E,1B,27
	defb 02ch,032h,037h	;9363
	defb 000h	;9366
l496_fin:
; Las letras
l498:
	defw l498_fin,498		;9367   498
	defb 084h,031h,043h,02ch,031h,031h,02ch,031h,032h,02ch,031h,039h,02ch,031h,043h,02ch,032h,037h,02ch,032h,030h,02ch,030h,045h	;936b   DATA1C,11,12,19,1C,27,20,0E,1B,0E
	defb 02ch,031h,042h,02ch,030h,045h	;9383
	defb 000h	;9389
l498_fin:
; Las letras
l500:
	defw l500_fin,500		;938a   500
	defb 084h,030h,044h,02ch,030h,045h,02ch,031h,043h,02ch,031h,044h,02ch,031h,042h,02ch,031h,038h,02ch,032h,032h,02ch,030h,045h	;938e   DATA0D,0E,1C,1D,1B,18,22,0E,0D
	defb 02ch,030h,044h	;93a6
	defb 000h	;93a9
l500_fin:
; Un rato
l502:
	defw l502_fin,502		;93aa   502
	defb 082h,049h,0efh,011h,0d9h,01ch,0ffh,00fh,03ah	;93ae   FORI=0TO4095:
	defb 083h	;93b7   NEXT
	defb 000h	;93b8
l502_fin:
; Un rato
l504:
	defw l504_fin,504		;93b9   504
	defb 041h,0efh,0ddh,012h,028h,011h,029h	;93bd   A=USR1(0)
	defb 000h	;93c4
l504_fin:
; El record
l506:
	defw l506_fin,506		;93c5   506
	defb 053h,0efh,0ffh,097h,028h,053h,043h,0f1h,012h,029h,0f3h,01ch,0e8h,003h,0f1h,0ffh,097h,028h,053h,043h,0f1h,013h,029h,0f3h	;93c9   S=PEEK(SC+1)*1000+PEEK(SC+2)*100+PEEK(SC+3)*10+PEEK(SC+4)
	defb 00fh,064h,0f1h,0ffh,097h,028h,053h,043h,0f1h,014h,029h,0f3h,00fh,00ah,0f1h,0ffh,097h,028h,053h,043h,0f1h,015h,029h	;93e1
	defb 000h	;93f8
l506_fin:
; El record
l508:
	defw l508_fin,508		;93f9   508
	defb 08bh,053h,0eeh,048h,0dah	;93fd   IFS>HTHEN
	defb 048h,0efh,053h	;9402   H=S
	defb 000h	;9405
l508_fin:
; Lo escribe
l510:
	defw l510_fin,510		;9406   510
	defb 082h,049h,0efh,011h,0d9h,014h	;940a   FORI=0TO3
	defb 000h	;9410
l510_fin:
; Lo escribe
l512:
	defw l512_fin,512		;9411   512
	defb 0c6h,00ch,0dah,019h,0f1h,049h,02ch,0ffh,095h,028h,0ffh,083h,028h,0ffh,082h,028h,022h,030h,030h,030h,022h,0f1h,0ffh,082h	;9415   VPOKE&H19DA+I,ASC(MID$(RIGHT$("000"+RIGHT$(STR$(H),LEN(STR$(H))-1),4),I+1,1))-&H30
	defb 028h,0ffh,093h,028h,048h,029h,02ch,0ffh,092h,028h,0ffh,093h,028h,048h,029h,029h,0f2h,012h,029h,02ch,015h,029h,02ch,049h	;942d
	defb 0f1h,012h,02ch,012h,029h,029h,0f2h,00ch,030h,000h	;9445
	defb 000h	;944f
l512_fin:
; Lo escribe
l514:
	defw l514_fin,514		;9450   514
	defb 083h	;9454   NEXT
	defb 000h	;9455
l514_fin:
; GAME OVER
l516:
	defw l516_fin,516		;9456   516
	defb 082h,049h,0efh,011h,0d9h,019h	;945a   FORI=0TO8
	defb 000h	;9460
l516_fin:
; GAME OVER
l518:
	defw l518_fin,518		;9461   518
	defb 0c6h,00ch,047h,019h,0f1h,049h,02ch,0ffh,097h,028h,00ch,0a3h,0ach,0f1h,049h,029h	;9465   VPOKE&H1947+I,PEEK(&HACA3+I)
	defb 000h	;9475
l518_fin:
; GAME OVER
l520:
	defw l520_fin,520		;9476   520
	defb 082h,04ah,0efh,011h,0d9h,00fh,07fh,03ah	;947a   FORJ=0TO127:
	defb 083h	;9482   NEXT
	defb 000h	;9483
l520_fin:
; GAME OVER
l522:
	defw l522_fin,522		;9484   522
	defb 083h	;9488   NEXT
	defb 000h	;9489
l522_fin:
; Un rato, y a la portada
l524:
	defw l524_fin,524		;948a   524
	defb 082h,049h,0efh,011h,0d9h,01ch,0ffh,00fh,03ah	;948e   FORI=0TO4095:
	defb 083h	;9497   NEXT
	defb 000h	;9498
l524_fin:
; Un rato, y a la portada
l526:
	defw l526_fin,526		;9499   526
	defb 089h,00dh,072h,083h	;949d   GOTO104
	defb 000h	;94a1
l526_fin:

; ===== LOS DATOS =====
; El tiro, las cargas, las bombas y los disparos
l528:
	defw l528_fin,528		;94a2   528
	defb 084h,031h,039h,032h,02ch,032h,032h,034h,02ch,031h,031h,032h,02ch,034h,038h,02ch,030h,02ch,030h,02ch,030h,02ch,030h	;94a6   DATA192,224,112,48,0,0,0,0
	defb 000h	;94bd
l528_fin:
; El tiro, las cargas, las bombas y los disparos
l530:
	defw l530_fin,530		;94be   530
	defb 084h,034h,038h,02ch,031h,031h,032h,02ch,032h,032h,034h,02ch,031h,039h,032h,02ch,030h,02ch,030h,02ch,030h,02ch,030h	;94c2   DATA48,112,224,192,0,0,0,0
	defb 000h	;94d9
l530_fin:
; El tiro, las cargas, las bombas y los disparos
l532:
	defw l532_fin,532		;94da   532
	defb 084h,039h,036h,02ch,032h,034h,030h,02ch,032h,034h,030h,02ch,031h,034h,034h,02ch,030h,02ch,030h,02ch,030h,02ch,030h	;94de   DATA96,240,240,144,0,0,0,0
	defb 000h	;94f5
l532_fin:
; El tiro, las cargas, las bombas y los disparos
l534:
	defw l534_fin,534		;94f6   534
	defb 084h,039h,036h,02ch,032h,034h,030h,02ch,032h,034h,030h,02ch,039h,036h,02ch,030h,02ch,030h,02ch,030h,02ch,030h	;94fa   DATA96,240,240,96,0,0,0,0
	defb 000h	;9510
l534_fin:
; El tiro, las cargas, las bombas y los disparos
l536:
	defw l536_fin,536		;9511   536
	defb 084h,031h,034h,034h,02ch,032h,034h,030h,02ch,032h,034h,030h,02ch,039h,036h,02ch,030h,02ch,030h,02ch,030h,02ch,030h	;9515   DATA144,240,240,96,0,0,0,0
	defb 000h	;952c
l536_fin:
; El tiro, las cargas, las bombas y los disparos
l538:
	defw l538_fin,538		;952d   538
	defb 084h,039h,036h,02ch,032h,034h,030h,02ch,032h,034h,030h,02ch,039h,036h,02ch,030h,02ch,030h,02ch,030h,02ch,030h	;9531   DATA96,240,240,96,0,0,0,0
	defb 000h	;9547
l538_fin:
; El tiro, las cargas, las bombas y los disparos
l540:
	defw l540_fin,540		;9548   540
	defb 084h,039h,036h,02ch,032h,034h,030h,02ch,032h,034h,030h,02ch,031h,034h,034h,02ch,030h,02ch,030h,02ch,030h,02ch,030h	;954c   DATA96,240,240,144,0,0,0,0
	defb 000h	;9563
l540_fin:
; El tiro, las cargas, las bombas y los disparos
l542:
	defw l542_fin,542		;9564   542
	defb 084h,039h,036h,02ch,032h,034h,030h,02ch,032h,034h,030h,02ch,039h,036h,02ch,030h,02ch,030h,02ch,030h,02ch,030h	;9568   DATA96,240,240,96,0,0,0,0
	defb 000h	;957e
l542_fin:
; Tres dibujos de explosion
l544:
	defw l544_fin,544		;957f   544
	defb 084h,030h,02ch,030h,02ch,034h,030h,02ch,038h,032h,02ch,033h,036h,02ch,031h,037h,030h,02ch,039h,032h,02ch,034h,034h	;9583   DATA0,0,40,82,36,170,92,44
	defb 000h	;959a
l544_fin:
; Tres dibujos de explosion
l546:
	defw l546_fin,546		;959b   546
	defb 084h,033h,036h,02ch,038h,02ch,038h,034h,02ch,031h,038h,02ch,039h,030h,02ch,033h,036h,02ch,035h,032h,02ch,032h,030h	;959f   DATA36,8,84,18,90,36,52,20
	defb 000h	;95b6
l546_fin:
; Tres dibujos de explosion
l548:
	defw l548_fin,548		;95b7   548
	defb 084h,033h,036h,02ch,036h,035h,02ch,033h,036h,02ch,038h,032h,02ch,038h,02ch,038h,032h,02ch,033h,036h,02ch,030h	;95bb   DATA36,65,36,82,8,82,36,0
	defb 000h	;95d1
l548_fin:
; Un hueco y el paracaidista: cae, y en el agua
l550:
	defw l550_fin,550		;95d2   550
	defb 084h,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h	;95d6   DATA0,0,0,0,0,0,0,0
	defb 000h	;95e6
l550_fin:
; Un hueco y el paracaidista: cae, y en el agua
l552:
	defw l552_fin,552		;95e7   552
	defb 084h,035h,036h,02ch,031h,038h,036h,02ch,031h,034h,036h,02ch,031h,032h,034h,02ch,031h,036h,02ch,034h,030h,02ch,036h,038h	;95eb   DATA56,186,146,124,16,40,68,130
	defb 02ch,031h,033h,030h	;9603
	defb 000h	;9607
l552_fin:
; Un hueco y el paracaidista: cae, y en el agua
l554:
	defw l554_fin,554		;9608   554
	defb 084h,035h,036h,02ch,035h,036h,02ch,031h,036h,02ch,031h,032h,034h,02ch,031h,034h,036h,02ch,031h,037h,030h,02ch,036h,038h	;960c   DATA56,56,16,124,146,170,68,130
	defb 02ch,031h,033h,030h	;9624
	defb 000h	;9628
l554_fin:
; Un hueco y el paracaidista: cae, y en el agua
l556:
	defw l556_fin,556		;9629   556
	defb 084h,035h,036h,02ch,031h,038h,036h,02ch,031h,034h,036h,02ch,031h,032h,034h,02ch,031h,036h,02ch,030h,02ch,030h,02ch,030h	;962d   DATA56,186,146,124,16,0,0,0
	defb 000h	;9645
l556_fin:
; Un hueco y el paracaidista: cae, y en el agua
l558:
	defw l558_fin,558		;9646   558
	defb 084h,035h,036h,02ch,031h,038h,036h,02ch,038h,034h,02ch,035h,036h,02ch,031h,036h,02ch,030h,02ch,030h,02ch,030h	;964a   DATA56,186,84,56,16,0,0,0
	defb 000h	;9660
l558_fin:
; Los registros del sonido
l560:
	defw l560_fin,560		;9661   560
	defb 084h,030h,02ch,030h,02ch,032h,035h,035h,02ch,031h,035h,02ch,030h,02ch,030h,02ch,033h,031h	;9665   DATA0,0,255,15,0,0,31
	defb 000h	;9677
l560_fin:
; Los registros del sonido
l562:
	defw l562_fin,562		;9678   562
	defb 084h,031h,036h,038h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,038h	;967c   DATA168,0,0,0,0,0,8
	defb 000h	;968c
l562_fin:
; Hacia donde salta cada trozo del barco
l564:
	defw l564_fin,564		;968d   564
	defb 084h,02dh,033h,02ch,02dh,031h,02ch,02dh,032h,02ch,02dh,032h,02ch,02dh,031h,02ch,02dh,033h	;9691   DATA-3,-1,-2,-2,-1,-3
	defb 000h	;96a3
l564_fin:
; Hacia donde salta cada trozo del barco
l566:
	defw l566_fin,566		;96a4   566
	defb 084h,031h,02ch,02dh,033h,02ch,032h,02ch,02dh,032h,02ch,033h,02ch,02dh,031h	;96a8   DATA1,-3,2,-2,3,-1
	defb 000h	;96b7
l566_fin:

; No hay mas lineas
	defw 00000h		;96b8

; ----------------------------------------------------------------------
; DATOS hueco_1: Las variables del BASIC de la ultima vez, la firma
;   "ASCII-MSX" encima y relleno
;   0x96ba..0x9999  (735 bytes)
DATA_hueco_1:
	defb 000h,033h,000h,043h,000h,0e0h,002h,054h,04dh,002h,0e0h,002h,04ch,056h,001h,000h	; 96ba  .3.C...TM...LV..
	defb 002h,054h,043h,003h,0e0h,002h,04ch,045h,004h,0e0h,002h,053h,046h,005h,0e0h,002h	; 96ca  .TC...LE...SF...
	defb 053h,054h,006h,0e0h,002h,053h,043h,007h,0e0h,002h,048h,046h,00ch,0e0h,002h,048h	; 96da  ST...SC...HF...H
	defb 058h,00dh,0e0h,002h,048h,056h,041h,053h,043h,049h,049h,02dh,04dh,053h,058h,011h	; 96ea  X...HVASCII-MSX.
	defb 04dh,009h,000h,00bh,000h,030h,030h,002h,050h,056h,014h,0e0h,002h,050h,054h,016h	; 96fa  M....00.PV...PT.
	defb 0e0h,002h,050h,046h,017h,0e0h,002h,053h,041h,018h,0e0h,002h,042h,041h,020h,0e0h	; 970a  ..PF...SA...BA .
	defb 002h,046h,041h,040h,0e0h,002h,041h,044h,048h,0e0h,002h,047h,050h,088h,0e0h,002h	; 971a  .FA@..ADH..GP...
	defb 047h,058h,089h,0e0h,002h,047h,056h,08ah,0e0h,002h,047h,054h,08ch,0e0h,002h,047h	; 972a  GX...GV...GT...G
	defb 046h,08dh,0e0h,002h,047h,053h,08eh,0e0h,002h,052h,044h,08fh,0e0h,002h,053h,042h	; 973a  F...GS...RD...SB
	defb 090h,0e0h,002h,046h,042h,091h,0e0h,002h,042h,042h,092h,0e0h,002h,050h,045h,093h	; 974a  ...FB...BB...PE.
	defb 0e0h,002h,047h,043h,094h,0e0h,002h,047h,051h,095h,0e0h,002h,044h,042h,096h,0e0h	; 975a  ..GC...GQ...DB..
	defb 002h,042h,04bh,097h,0e0h,002h,046h,054h,098h,0e0h,002h,046h,046h,099h,0e0h,002h	; 976a  .BK...FT...FF...
	defb 042h,04ch,09ch,0e0h,002h,051h,059h,09eh,0e0h,002h,051h,046h,0a0h,0e0h,002h,048h	; 977a  BL...QY...QF...H
	defb 04dh,0a1h,0e0h,002h,050h,04dh,0a2h,0e0h,002h,050h,043h,0a3h,0e0h,002h,047h,044h	; 978a  M...PM...PC...GD
	defb 0a4h,0e0h,002h,050h,044h,0a5h,0e0h,002h,053h,044h,0a6h,0e0h,002h,054h,056h,0a7h	; 979a  ...PD...SD...TV.
	defb 0e0h,002h,053h,056h,0a9h,0e0h,002h,041h,000h,000h,000h,002h,049h,000h,080h,000h	; 97aa  ..SV...A....I...
	defb 002h,04ah,000h,080h,000h,002h,04bh,000h,080h,000h,003h,041h,000h,002h,057h,089h	; 97ba  .J....K....A..W.
	defb 002h,041h,000h,00fh,000h,001h,006h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 97ca  .A..............
	defb 000h,000h,000h,000h,002h,042h,000h,00fh,000h,001h,006h,000h,000h,000h,000h,000h	; 97da  .....B..........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,002h,043h,000h,00fh,000h,001h,006h,000h	; 97ea  .........C......
	defb 0fdh,0ffh,0feh,0ffh,0ffh,0ffh,001h,000h,002h,000h,003h,000h,002h,044h,000h,00fh	; 97fa  .............D..
	defb 000h,001h,006h,000h,0ffh,0ffh,0feh,0ffh,0fdh,0ffh,0fdh,0ffh,0feh,0ffh,0ffh,0ffh	; 980a  ................
	defb 000h,0ffh,000h,0fbh,000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 981a  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 982a  ................
	defb 000h,0ffh,000h,0f7h,000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 983a  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 984a  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 985a  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 986a  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 987a  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,0ffh,080h,0ffh,000h,0ffh,000h,0ffh	; 988a  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 989a  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,002h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 98aa  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 98ba  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,010h,0ffh,000h,0ffh	; 98ca  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 98da  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 98ea  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 98fa  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 990a  ................
	defb 000h,0fbh,000h,0ffh,000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 991a  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 992a  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 993a  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 994a  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0fbh,000h	; 995a  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 996a  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0fbh,000h	; 997a  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h	; 998a  ...............

; ======================================================================
; CODIGO 0x9999..0xa45d  (2756 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== PREPARAR LA PANTALLA =====
; ----------------------------------------------------------------------
carga_pantalla:		; USR0
	ld hl,0ad00h		;9999   ; el cielo, el agua y el marcador
	ld de,01800h		;999c   ; fila 0, columna 0
	ld bc,00300h		;999f
	call 0005ch		;99a2   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld hl,0b000h		;99a5   ; los dibujos, en los tres tercios
	ld de,00000h		;99a8
	ld bc,00800h		;99ab
	call 0005ch		;99ae   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld hl,0b000h		;99b1
	ld de,00800h		;99b4
	ld bc,00800h		;99b7
	call 0005ch		;99ba   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld hl,0b000h		;99bd
	ld de,01000h		;99c0
	ld bc,00800h		;99c3
	call 0005ch		;99c6   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld hl,0b800h		;99c9   ; y los colores
	ld de,02000h		;99cc   ; en los colores de los caracteres
	ld bc,00800h		;99cf
	call 0005ch		;99d2   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld hl,0b800h		;99d5
	ld de,02800h		;99d8   ; en los colores de los caracteres
	ld bc,00800h		;99db
	call 0005ch		;99de   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld hl,0b800h		;99e1
	ld de,03000h		;99e4   ; en los colores de los caracteres
	ld bc,00800h		;99e7
	call 0005ch		;99ea   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ret			;99ed
borra_mar:		; USR1: el cielo y el agua, sin nada
	ld hl,01800h		;99ee   ; fila 0, columna 0
	ld b,005h		;99f1   ; cinco filas de cielo
borra_mar_cielo:
	push bc			;99f3
	ld bc,00018h		;99f4   ; veinticuatro columnas
	ld a,02eh		;99f7   ; cielo
	call 00056h		;99f9   ; BIOS FILVRM - Fills VRAM with value
	ld bc,00020h		;99fc   ; un renglon de la pantalla
	add hl,bc			;99ff
	pop bc			;9a00
	djnz borra_mar_cielo		;9a01
	ld bc,00018h		;9a03
	ld a,028h		;9a06   ; la superficie
	call 00056h		;9a08   ; BIOS FILVRM - Fills VRAM with value
	ld bc,00020h		;9a0b   ; un renglon de la pantalla
	add hl,bc			;9a0e
	ld b,012h		;9a0f   ; dieciocho filas de agua
borra_mar_agua:
	push bc			;9a11
	ld bc,00018h		;9a12
	ld a,02fh		;9a15   ; agua
	call 00056h		;9a17   ; BIOS FILVRM - Fills VRAM with value
	ld bc,00020h		;9a1a   ; un renglon de la pantalla
	add hl,bc			;9a1d
	pop bc			;9a1e
	djnz borra_mar_agua		;9a1f
	ret			;9a21

; ----------------------------------------------------------------------
; ===== UNA VUELTA =====
; ----------------------------------------------------------------------
vuelta_de_la_portada:		; USR2: pasan submarinos, un avion y el barco fantasma
	call nada		;9a22   ; nada: una rutina vacia
	call submarinos		;9a25   ; los submarinos
	call avion		;9a28   ; el avion
	call fantasma		;9a2b   ; el barco fantasma
	call olas		;9a2e   ; mueve el dibujo del mar
	ret			;9a31
vuelta:		; USR3
	call nada		;9a32   ; nada: una rutina vacia
	call mueve_barco		;9a35   ; el barco y los tiros
	call submarinos		;9a38   ; los submarinos
	call avion		;9a3b   ; el avion
	call fantasma		;9a3e   ; el barco fantasma
	call disparos		;9a41   ; los disparos de los submarinos
	call bombas		;9a44   ; las bombas del avion
	call lo_demas		;9a47   ; el tiempo, la municion y el paracaidista
	ret			;9a4a
diez_puntos:		; USR4, para el premio del final
	ld b,001h		;9a4b
	call suma_puntos		;9a4d   ; suma B decenas a los puntos
	ret			;9a50

; ----------------------------------------------------------------------
; ===== EL BARCO =====
; ----------------------------------------------------------------------
mueve_barco:
	ld a,(0e000h)		;9a51   ; la cuenta de las vueltas
	and 001h		;9a54
	jp nz,tiro_arriba		;9a56   ; el barco va una vuelta si y otra no
	ld a,(0e00ch)		;9a59   ; como esta el barco: 0 bien, de 1 a 4 hundiendose
	or a			;9a5c
	jr z,barco_borra		;9a5d   ; esta entero
	cp 004h		;9a5f
	jp z,tiro_arriba		;9a61   ; ya se ha hundido
	cp 003h		;9a64
	jr c,barco_revienta		;9a66
	ld hl,(0e00eh)		;9a68   ; el barco: en que casilla
	ld bc,00020h		;9a6b   ; un renglon de la pantalla
	add hl,bc			;9a6e
	ld a,028h		;9a6f   ; la superficie
	ld c,004h		;9a71   ; lo borra
	call 00056h		;9a73   ; BIOS FILVRM - Fills VRAM with value
	jp tiro_arriba		;9a76
barco_revienta:
	and 001h		;9a79
	ld a,0c0h		;9a7b   ; dos dibujos que se turnan
	jr nz,barco_revienta_pinta		;9a7d
	ld a,0c3h		;9a7f
barco_revienta_pinta:
	ld hl,(0e00eh)		;9a81   ; el barco: en que casilla
	ld bc,00020h		;9a84   ; un renglon de la pantalla
	add hl,bc			;9a87
	push af			;9a88
	call 0004dh		;9a89   ; BIOS WRTVRM - Writes data in VRAM
	pop af			;9a8c
	inc hl			;9a8d
	inc a			;9a8e
	push af			;9a8f
	call 0004dh		;9a90   ; BIOS WRTVRM - Writes data in VRAM
	pop af			;9a93
	inc hl			;9a94
	inc a			;9a95
	call 0004dh		;9a96   ; BIOS WRTVRM - Writes data in VRAM
	ld hl,0e00ch		;9a99   ; como esta el barco: 0 bien, de 1 a 4 hundiendose
	inc (hl)			;9a9c   ; un paso mas
	jp tiro_arriba		;9a9d
barco_borra:
	ld hl,(0e00eh)		;9aa0   ; el barco: en que casilla
	ld bc,00003h		;9aa3   ; tres casillas de cielo
	ld a,02eh		;9aa6   ; cielo
	call 00056h		;9aa8   ; BIOS FILVRM - Fills VRAM with value
	ld bc,00020h		;9aab   ; un renglon de la pantalla
	add hl,bc			;9aae
	ld bc,00003h		;9aaf   ; y tres de superficie
	ld a,028h		;9ab2   ; la superficie
	call 00056h		;9ab4   ; BIOS FILVRM - Fills VRAM with value
	ld hl,0e020h		;9ab7   ; los dieciseis disparos de los submarinos: linea y columna
	ld b,014h		;9aba   ; dieciseis disparos y cuatro bombas
barco_le_dan:
	push bc			;9abc
	push hl			;9abd
	ld a,(hl)			;9abe   ; los dieciseis disparos de los submarinos: linea y columna
	cp 028h		;9abf   ; ¿en la superficie?
	inc hl			;9ac1
	jr nz,barco_le_dan_otro		;9ac2   ; no esta en la superficie
	ld b,(hl)			;9ac4
	inc b			;9ac5
	inc b			;9ac6
	ld a,(0e00dh)		;9ac7   ; el barco: donde esta, de cuatro en cuatro puntos
	add a,a			;9aca
	add a,a			;9acb   ; el barco, en puntos
	sub b			;9acc
	jr z,barco_tocado		;9acd
	cp 0f0h		;9acf
	jr c,barco_le_dan_otro		;9ad1   ; no le da: tiene que estar a menos de 16 puntos
barco_tocado:
	ld a,001h		;9ad3
	ld (0e00ch),a		;9ad5   ; como esta el barco: 0 bien, de 1 a 4 hundiendose
barco_le_dan_otro:
	pop hl			;9ad8
	pop bc			;9ad9
	inc hl			;9ada
	inc hl			;9adb
	djnz barco_le_dan		;9adc
	ld a,(0e00ch)		;9ade   ; como esta el barco: 0 bien, de 1 a 4 hundiendose
	cp 001h		;9ae1
	jr z,tiro_arriba		;9ae3   ; se ha hundido: no se mueve
	ld a,(0e006h)		;9ae5   ; con que se juega: 0 cursores, 1 y 2 joysticks
	call 000d5h		;9ae8   ; BIOS GTSTCK - Returns the joystick status | la palanca
	cp 003h		;9aeb
	jr nz,barco_izquierda		;9aed   ; no es a la derecha
	ld a,(0e00dh)		;9aef   ; el barco: donde esta, de cuatro en cuatro puntos
	cp 029h		;9af2
	jr z,barco_pinta		;9af4   ; no hay mas sitio
	inc a			;9af6
	ld (0e00dh),a		;9af7   ; el barco: donde esta, de cuatro en cuatro puntos
	srl a		;9afa
	jr c,barco_pinta		;9afc   ; medio paso: solo cambia el dibujo
	ld hl,(0e00eh)		;9afe   ; el barco: en que casilla
	inc hl			;9b01
	ld (0e00eh),hl		;9b02   ; el barco: en que casilla
	jr barco_pinta		;9b05
barco_izquierda:
	cp 007h		;9b07
	jr nz,barco_pinta		;9b09
	ld a,(0e00dh)		;9b0b   ; el barco: donde esta, de cuatro en cuatro puntos
	cp 002h		;9b0e
	jr z,barco_pinta		;9b10   ; no hay mas sitio
	dec a			;9b12
	ld (0e00dh),a		;9b13   ; el barco: donde esta, de cuatro en cuatro puntos
	srl a		;9b16
	jr nc,barco_pinta		;9b18
	ld hl,(0e00eh)		;9b1a   ; el barco: en que casilla
	dec hl			;9b1d
	ld (0e00eh),hl		;9b1e   ; el barco: en que casilla
barco_pinta:		; Dos dibujos: en una casilla, o a caballo entre dos
	ld hl,(0e00eh)		;9b21   ; el barco: en que casilla
	ld a,(0e00dh)		;9b24   ; el barco: donde esta, de cuatro en cuatro puntos
	srl a		;9b27
	ld a,040h		;9b29
	jr nc,barco_pinta_2		;9b2b
	ld a,046h		;9b2d
barco_pinta_2:
	push af			;9b2f
	call 0004dh		;9b30   ; BIOS WRTVRM - Writes data in VRAM
	pop af			;9b33
	inc a			;9b34
	inc hl			;9b35
	push af			;9b36
	call 0004dh		;9b37   ; BIOS WRTVRM - Writes data in VRAM
	pop af			;9b3a
	inc a			;9b3b
	inc hl			;9b3c
	push af			;9b3d
	call 0004dh		;9b3e   ; BIOS WRTVRM - Writes data in VRAM
	pop af			;9b41
	inc a			;9b42
	ld bc,0001eh		;9b43
	add hl,bc			;9b46
	push af			;9b47
	call 0004dh		;9b48   ; BIOS WRTVRM - Writes data in VRAM
	pop af			;9b4b
	inc a			;9b4c
	inc hl			;9b4d
	push af			;9b4e
	call 0004dh		;9b4f   ; BIOS WRTVRM - Writes data in VRAM
	pop af			;9b52
	inc a			;9b53
	inc hl			;9b54
	call 0004dh		;9b55   ; BIOS WRTVRM - Writes data in VRAM
tiro_arriba:		; Solo puede haber uno
	ld a,(0e010h)		;9b58   ; el tiro hacia arriba: linea
	cp 0d1h		;9b5b   ; 209: fuera de la pantalla
	jr nz,tiro_arriba_sube		;9b5d   ; ya va por el aire
	ld a,(0e00ch)		;9b5f   ; como esta el barco: 0 bien, de 1 a 4 hundiendose
	or a			;9b62
	jp nz,cargas		;9b63   ; el barco se hunde
	ld a,(0e09ch)		;9b66   ; los tiros que quedan
	or a			;9b69
	jr z,cargas		;9b6a   ; no quedan tiros
	ld a,(0e006h)		;9b6c   ; con que se juega: 0 cursores, 1 y 2 joysticks
	call 000d5h		;9b6f   ; BIOS GTSTCK - Returns the joystick status | la palanca
	cp 001h		;9b72
	jr nz,cargas		;9b74   ; arriba
	ld hl,0e09ch		;9b76   ; los tiros que quedan
	dec (hl)			;9b79   ; los tiros que quedan
	call un_tiro_menos		;9b7a   ; un tiro menos en el marcador
	ld a,004h		;9b7d
	ld (0e096h),a		;9b7f   ; el ruido del tiro hacia arriba
	ld a,028h		;9b82   ; sale de la superficie
	ld (0e010h),a		;9b84   ; el tiro hacia arriba: linea
	ld a,(0e00dh)		;9b87   ; el barco: donde esta, de cuatro en cuatro puntos
	inc a			;9b8a
	inc a			;9b8b
	add a,a			;9b8c
	add a,a			;9b8d
	ld (0e011h),a		;9b8e   ; el tiro hacia arriba: columna
tiro_arriba_sube:
	ld a,(0e010h)		;9b91   ; el tiro hacia arriba: linea
	dec a			;9b94
	dec a			;9b95   ; dos puntos
	ld (0e010h),a		;9b96   ; el tiro hacia arriba: linea
	cp 0fch		;9b99
	jr nz,tiro_arriba_pinta		;9b9b   ; aun no ha salido por arriba
	ld a,0d1h		;9b9d   ; 209: fuera de la pantalla
	ld (0e010h),a		;9b9f   ; el tiro hacia arriba: linea
tiro_arriba_pinta:
	ld hl,0e010h		;9ba2   ; el tiro hacia arriba: linea
	ld de,01b00h		;9ba5   ; sprite 0
	ld bc,00002h		;9ba8
	call 0005ch		;9bab   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld hl,01b02h		;9bae   ; sprite 0
	call 0004ah		;9bb1   ; BIOS RDVRM - Reads the content of VRAM | el dibujo cambia cada vuelta
	cp 002h		;9bb4
	ld a,003h		;9bb6
	jr z,tiro_arriba_ruido		;9bb8
	ld a,002h		;9bba
tiro_arriba_ruido:
	call 0004dh		;9bbc   ; BIOS WRTVRM - Writes data in VRAM
	ld a,007h		;9bbf   ; que voces suenan, y cual lleva ruido
	ld e,0a8h		;9bc1   ; tono en las tres voces, y ruido en la C
	call 00093h		;9bc3   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,(0e096h)		;9bc6   ; el ruido del tiro hacia arriba
	or a			;9bc9
	jr z,cargas		;9bca
	dec a			;9bcc
	ld (0e096h),a		;9bcd   ; el ruido del tiro hacia arriba
	and 001h		;9bd0
	jr z,tiro_arriba_volumen		;9bd2
	ld a,00fh		;9bd4
tiro_arriba_volumen:
	ld e,a			;9bd6
	ld a,008h		;9bd7   ; volumen de la voz A
	call 00093h		;9bd9   ; BIOS WRTPSG - Writes data to PSG-register
	xor a			;9bdc
	ld e,0ffh		;9bdd
	call 00093h		;9bdf   ; BIOS WRTPSG - Writes data to PSG-register
	inc a			;9be2
	ld e,003h		;9be3
	call 00093h		;9be5   ; BIOS WRTPSG - Writes data to PSG-register
cargas:		; Las cuatro cargas de profundidad
	ld ix,0e018h		;9be8   ; la primera
	ld b,004h		;9bec
carga:
	push bc			;9bee
	ld a,(ix+000h)		;9bef   ; el tiro: linea
	cp 0d1h		;9bf2   ; 209: fuera de la pantalla
	jr nz,carga_cae		;9bf4   ; ya esta cayendo
	ld a,(0e00ch)		;9bf6   ; como esta el barco: 0 bien, de 1 a 4 hundiendose
	or a			;9bf9
	jr nz,carga_otra		;9bfa   ; el barco se hunde
	ld a,(0e090h)		;9bfc   ; el ruido de soltar una carga
	or a			;9bff
	jr nz,carga_otra		;9c00   ; acaba de soltar otra
	ld a,(0e09ch)		;9c02   ; los tiros que quedan
	or a			;9c05
	jr z,carga_otra		;9c06   ; no quedan tiros
	ld a,(0e006h)		;9c08   ; con que se juega: 0 cursores, 1 y 2 joysticks
	call 000d5h		;9c0b   ; BIOS GTSTCK - Returns the joystick status | la palanca
	cp 005h		;9c0e
	jr nz,carga_otra		;9c10   ; abajo
	ld hl,0e09ch		;9c12   ; los tiros que quedan
	dec (hl)			;9c15   ; los tiros que quedan
	call un_tiro_menos		;9c16   ; un tiro menos en el marcador
	ld a,008h		;9c19
	ld (0e090h),a		;9c1b   ; el ruido de soltar una carga
	ld (ix+000h),030h		;9c1e   ; el tiro: linea
	ld a,(0e00dh)		;9c22   ; el barco: donde esta, de cuatro en cuatro puntos
	inc a			;9c25
	inc a			;9c26
	add a,a			;9c27
	add a,a			;9c28
	ld (ix+001h),a		;9c29   ; el tiro: columna
carga_cae:
	ld a,(ix+000h)		;9c2c   ; el tiro: linea
	inc a			;9c2f   ; un punto por vuelta
	ld (ix+000h),a		;9c30   ; el tiro: linea
	cp 0c0h		;9c33
	jr nz,carga_otra		;9c35   ; aun no ha llegado al fondo
	ld (ix+000h),0d1h		;9c37   ; el tiro: linea
carga_otra:
	pop bc			;9c3b
	inc ix		;9c3c
	inc ix		;9c3e
	djnz carga		;9c40
	ld hl,01b20h		;9c42   ; sprite 8
	ld de,0e018h		;9c45   ; las cuatro cargas: linea y columna
	ld b,004h		;9c48
cargas_pinta:
	ld a,(de)			;9c4a
	call 0004dh		;9c4b   ; BIOS WRTVRM - Writes data in VRAM
	inc hl			;9c4e
	inc de			;9c4f
	ld a,(de)			;9c50
	call 0004dh		;9c51   ; BIOS WRTVRM - Writes data in VRAM
	inc de			;9c54
	inc hl			;9c55
	inc hl			;9c56
	inc hl			;9c57
	djnz cargas_pinta		;9c58
	ld hl,01b22h		;9c5a   ; sprite 8
	ld b,004h		;9c5d
cargas_dibujo:
	call 0004ah		;9c5f   ; BIOS RDVRM - Reads the content of VRAM
	or a			;9c62
	ld a,001h		;9c63
	jr z,cargas_dibujo_2		;9c65
	xor a			;9c67
cargas_dibujo_2:
	call 0004dh		;9c68   ; BIOS WRTVRM - Writes data in VRAM
	inc hl			;9c6b
	inc hl			;9c6c
	inc hl			;9c6d
	inc hl			;9c6e
	djnz cargas_dibujo		;9c6f
	ld a,007h		;9c71   ; que voces suenan, y cual lleva ruido
	ld e,0a8h		;9c73   ; tono en las tres voces, y ruido en la C
	call 00093h		;9c75   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,(0e090h)		;9c78   ; el ruido de soltar una carga
	or a			;9c7b
	ret z			;9c7c
	dec a			;9c7d
	ld (0e090h),a		;9c7e   ; el ruido de soltar una carga
	add a,a			;9c81
	ld e,a			;9c82
	ld a,008h		;9c83   ; volumen de la voz A
	call 00093h		;9c85   ; BIOS WRTPSG - Writes data to PSG-register
	xor a			;9c88
	ld e,0ffh		;9c89
	call 00093h		;9c8b   ; BIOS WRTPSG - Writes data to PSG-register
	inc a			;9c8e
	ld e,003h		;9c8f
	call 00093h		;9c91   ; BIOS WRTPSG - Writes data to PSG-register
	ret			;9c94
un_tiro_menos:
	ld hl,0195eh		;9c95   ; fila 10, columna 30
	call 0004ah		;9c98   ; BIOS RDVRM - Reads the content of VRAM | la cifra de las unidades
	or a			;9c9b
	jr z,un_tiro_menos_decena		;9c9c
	dec a			;9c9e
	call 0004dh		;9c9f   ; BIOS WRTVRM - Writes data in VRAM
	ret			;9ca2
un_tiro_menos_decena:
	ld a,009h		;9ca3
	call 0004dh		;9ca5   ; BIOS WRTVRM - Writes data in VRAM
	dec hl			;9ca8
	call 0004ah		;9ca9   ; BIOS RDVRM - Reads the content of VRAM
	dec a			;9cac
	call 0004dh		;9cad   ; BIOS WRTVRM - Writes data in VRAM
	ret			;9cb0

; ----------------------------------------------------------------------
; ===== LOS DISPAROS DE LOS SUBMARINOS =====
; ----------------------------------------------------------------------
disparos:
	ld ix,0e020h		;9cb1   ; el primero
	ld iy,0e048h		;9cb5   ; el primer submarino: dos disparos por cada uno
	ld b,010h		;9cb9
disparo:
	push bc			;9cbb
	pop bc			;9cbc
	push bc			;9cbd
	ld a,010h		;9cbe
	sub b			;9cc0
	add a,a			;9cc1
	add a,a			;9cc2
	ld h,000h		;9cc3
	ld l,a			;9cc5
	ld bc,01b43h		;9cc6
	add hl,bc			;9cc9
	ld a,(ix+000h)		;9cca   ; el tiro: linea
	cp 028h		;9ccd   ; ¿en la superficie?
	jr nz,disparo_sube		;9ccf   ; aun no ha llegado arriba
	ld a,009h		;9cd1   ; el color de la explosion
	call 0004dh		;9cd3   ; BIOS WRTVRM - Writes data in VRAM
	dec hl			;9cd6
	call 0004ah		;9cd7   ; BIOS RDVRM - Reads the content of VRAM
	cp 00ah		;9cda
	jr nz,disparo_revienta		;9cdc   ; tres dibujos
	ld (ix+000h),0d1h		;9cde   ; el tiro: linea
	ld a,007h		;9ce2   ; que voces suenan, y cual lleva ruido
	ld e,0a8h		;9ce4   ; tono en las tres voces, y ruido en la C
	call 00093h		;9ce6   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,009h		;9ce9   ; volumen de la voz B
	ld e,000h		;9ceb
	call 00093h		;9ced   ; BIOS WRTPSG - Writes data to PSG-register
	jp disparo_otro		;9cf0
disparo_revienta:
	inc a			;9cf3
	call 0004dh		;9cf4   ; BIOS WRTVRM - Writes data in VRAM
	ld a,007h		;9cf7   ; que voces suenan, y cual lleva ruido
	ld e,0a8h		;9cf9   ; tono en las tres voces, y ruido en la C
	call 00093h		;9cfb   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,009h		;9cfe   ; volumen de la voz B
	ld e,00fh		;9d00
	call 00093h		;9d02   ; BIOS WRTPSG - Writes data to PSG-register
	jr disparo_otro		;9d05
disparo_sube:
	ld a,00dh		;9d07   ; magenta
	call 0004dh		;9d09   ; BIOS WRTVRM - Writes data in VRAM
	ld a,(ix+000h)		;9d0c   ; el tiro: linea
	cp 0d1h		;9d0f   ; 209: fuera de la pantalla
	jr nz,disparo_sube_2		;9d11   ; ya va subiendo
	ld a,(iy+004h)		;9d13   ; 0, bien; si no, cuanto hace que le han dado
	or a			;9d16
	jr nz,disparo_otro		;9d17   ; a ese submarino le han dado
	ld a,(0e091h)		;9d19   ; lo que falta para que dispare otro submarino
	or a			;9d1c
	jr nz,disparo_otro		;9d1d   ; acaba de disparar otro
	ld a,(iy+001h)		;9d1f   ; su columna, en casillas
	cp 02ch		;9d22
	jr nc,disparo_otro		;9d24   ; esta fuera de la pantalla
	ld a,004h		;9d26
	dec hl			;9d28
	call 0004dh		;9d29   ; BIOS WRTVRM - Writes data in VRAM
	ld a,(0e002h)		;9d2c   ; la dificultad: de 3 a 15
	xor 0ffh		;9d2f
	and 00fh		;9d31
	add a,004h		;9d33   ; cuanto mas dificil, menos tarda el siguiente
	ld (0e091h),a		;9d35   ; lo que falta para que dispare otro submarino
	ld a,(iy+000h)		;9d38   ; su linea, en puntos
	ld (ix+000h),a		;9d3b   ; el tiro: linea
	ld a,(iy+001h)		;9d3e   ; su columna, en casillas
	inc a			;9d41
	inc a			;9d42   ; desde el centro del submarino
	add a,a			;9d43
	add a,a			;9d44
	ld (ix+001h),a		;9d45   ; el tiro: columna
disparo_sube_2:		; Dos puntos por vuelta
	dec (ix+000h)		;9d48   ; el tiro: linea
	dec (ix+000h)		;9d4b   ; el tiro: linea
	ld a,(ix+000h)		;9d4e   ; el tiro: linea
	cp 030h		;9d51   ; ¿por la derecha?
	jr nz,disparo_otro		;9d53   ; aun no
	ld (ix+000h),028h		;9d55   ; el tiro: linea
	dec (ix+001h)		;9d59   ; el tiro: columna
	dec (ix+001h)		;9d5c   ; el tiro: columna
	pop bc			;9d5f
	push bc			;9d60
	ld a,010h		;9d61
	sub b			;9d63
	add a,a			;9d64
	add a,a			;9d65
	ld h,000h		;9d66
	ld l,a			;9d68
	ld bc,01b42h		;9d69
	add hl,bc			;9d6c
	ld a,008h		;9d6d   ; el primer dibujo de la explosion
	call 0004dh		;9d6f   ; BIOS WRTVRM - Writes data in VRAM
disparo_otro:
	pop bc			;9d72
	inc ix		;9d73
	inc ix		;9d75
	dec b			;9d77
	ld a,b			;9d78
	and 001h		;9d79
	jr nz,disparo_otro_2		;9d7b   ; el mismo submarino, su otro disparo
	ld de,00008h		;9d7d   ; el siguiente
	add iy,de		;9d80
disparo_otro_2:
	xor a			;9d82
	or b			;9d83
	jp nz,disparo		;9d84
	ld hl,01b40h		;9d87   ; sprite 16
	ld de,0e020h		;9d8a   ; los dieciseis disparos de los submarinos: linea y columna
	ld b,010h		;9d8d
disparos_pinta:
	ld a,(de)			;9d8f
	call 0004dh		;9d90   ; BIOS WRTVRM - Writes data in VRAM
	inc de			;9d93
	inc hl			;9d94
	ld a,(de)			;9d95
	call 0004dh		;9d96   ; BIOS WRTVRM - Writes data in VRAM
	inc de			;9d99
	inc hl			;9d9a
	inc hl			;9d9b
	inc hl			;9d9c
	djnz disparos_pinta		;9d9d
	ld hl,01b42h		;9d9f   ; sprite 16
	ld b,010h		;9da2
disparos_dibujo:
	call 0004ah		;9da4   ; BIOS RDVRM - Reads the content of VRAM
	cp 008h		;9da7
	jr nc,disparos_dibujo_2		;9da9   ; es una explosion
	cp 006h		;9dab
	ld a,006h		;9dad
	jr nz,disparos_dibujo_2		;9daf
	ld a,007h		;9db1
disparos_dibujo_2:
	call 0004dh		;9db3   ; BIOS WRTVRM - Writes data in VRAM
	inc hl			;9db6
	inc hl			;9db7
	inc hl			;9db8
	inc hl			;9db9
	djnz disparos_dibujo		;9dba
	ld a,(0e091h)		;9dbc   ; lo que falta para que dispare otro submarino
	or a			;9dbf
	ret z			;9dc0
	dec a			;9dc1
	ld (0e091h),a		;9dc2   ; lo que falta para que dispare otro submarino
	ret			;9dc5
bombas:		; Las cuatro que tira el avion
	ld ix,0e040h		;9dc6   ; la primera
	ld b,004h		;9dca
bomba:
	push bc			;9dcc
	pop bc			;9dcd
	push bc			;9dce
	ld a,004h		;9dcf
	sub b			;9dd1
	add a,a			;9dd2
	add a,a			;9dd3
	ld h,000h		;9dd4
	ld l,a			;9dd6
	ld bc,01b33h		;9dd7
	add hl,bc			;9dda
	ld a,(ix+000h)		;9ddb   ; el tiro: linea
	cp 028h		;9dde   ; ¿en la superficie?
	jr nz,bomba_cae		;9de0
	ld a,009h		;9de2   ; el color de la explosion
	call 0004dh		;9de4   ; BIOS WRTVRM - Writes data in VRAM
	dec hl			;9de7
	call 0004ah		;9de8   ; BIOS RDVRM - Reads the content of VRAM
	cp 00ah		;9deb
	jr nz,bomba_revienta		;9ded   ; tres dibujos
	ld (ix+000h),0d1h		;9def   ; el tiro: linea
	ld a,007h		;9df3   ; que voces suenan, y cual lleva ruido
	ld e,0a8h		;9df5   ; tono en las tres voces, y ruido en la C
	call 00093h		;9df7   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,009h		;9dfa   ; volumen de la voz B
	ld e,000h		;9dfc
	call 00093h		;9dfe   ; BIOS WRTPSG - Writes data to PSG-register
	jp bomba_otra		;9e01
bomba_revienta:
	inc a			;9e04
	call 0004dh		;9e05   ; BIOS WRTVRM - Writes data in VRAM
	ld a,007h		;9e08   ; que voces suenan, y cual lleva ruido
	ld e,0a8h		;9e0a   ; tono en las tres voces, y ruido en la C
	call 00093h		;9e0c   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,009h		;9e0f   ; volumen de la voz B
	ld e,00fh		;9e11
	call 00093h		;9e13   ; BIOS WRTPSG - Writes data to PSG-register
	jr bomba_otra		;9e16
bomba_cae:
	ld a,002h		;9e18   ; verde
	call 0004dh		;9e1a   ; BIOS WRTVRM - Writes data in VRAM
	ld a,(ix+000h)		;9e1d   ; el tiro: linea
	cp 0d1h		;9e20   ; 209: fuera de la pantalla
	jr nz,bomba_cae_2		;9e22   ; ya va cayendo
	ld a,(0e017h)		;9e24   ; si le han dado al avion, y cuanto hace
	or a			;9e27
	jr nz,bomba_otra		;9e28   ; al avion le han dado
	ld a,(0e092h)		;9e2a   ; lo que falta para que caiga otra bomba
	or a			;9e2d
	jr nz,bomba_otra		;9e2e   ; acaba de tirar otra
	ld a,(0e013h)		;9e30   ; el avion: columna
	cp 02ch		;9e33
	jr nc,bomba_otra		;9e35   ; esta fuera de la pantalla
	ld a,006h		;9e37
	dec hl			;9e39
	call 0004dh		;9e3a   ; BIOS WRTVRM - Writes data in VRAM
	ld a,(0e002h)		;9e3d   ; la dificultad: de 3 a 15
	xor 0ffh		;9e40
	and 00fh		;9e42
	add a,004h		;9e44   ; cuanto mas dificil, menos tarda la siguiente
	ld (0e092h),a		;9e46   ; lo que falta para que caiga otra bomba
	ld (ix+000h),001h		;9e49   ; el tiro: linea
	ld a,(0e013h)		;9e4d   ; el avion: columna
	inc a			;9e50
	inc a			;9e51
	add a,a			;9e52
	add a,a			;9e53
	ld (ix+001h),a		;9e54   ; el tiro: columna
bomba_cae_2:		; Dos puntos por vuelta
	inc (ix+000h)		;9e57   ; el tiro: linea
	inc (ix+000h)		;9e5a   ; el tiro: linea
	ld a,(ix+000h)		;9e5d   ; el tiro: linea
	cp 027h		;9e60
	jr nz,bomba_otra		;9e62   ; aun no
	ld (ix+000h),028h		;9e64   ; el tiro: linea
	dec (ix+001h)		;9e68   ; el tiro: columna
	dec (ix+001h)		;9e6b   ; el tiro: columna
	pop bc			;9e6e
	push bc			;9e6f
	ld a,004h		;9e70
	sub b			;9e72
	add a,a			;9e73
	add a,a			;9e74
	ld h,000h		;9e75
	ld l,a			;9e77
	ld bc,01b32h		;9e78
	add hl,bc			;9e7b
	ld a,008h		;9e7c
	call 0004dh		;9e7e   ; BIOS WRTVRM - Writes data in VRAM
bomba_otra:
	pop bc			;9e81
	inc ix		;9e82
	inc ix		;9e84
	dec b			;9e86
	jp nz,bomba		;9e87
	ld hl,01b30h		;9e8a   ; sprite 12
	ld de,0e040h		;9e8d   ; las cuatro bombas del avion: linea y columna
	ld b,004h		;9e90
bombas_pinta:
	ld a,(de)			;9e92
	call 0004dh		;9e93   ; BIOS WRTVRM - Writes data in VRAM
	inc de			;9e96
	inc hl			;9e97
	ld a,(de)			;9e98
	call 0004dh		;9e99   ; BIOS WRTVRM - Writes data in VRAM
	inc de			;9e9c
	inc hl			;9e9d
	inc hl			;9e9e
	inc hl			;9e9f
	djnz bombas_pinta		;9ea0
	ld hl,01b32h		;9ea2   ; sprite 12
	ld b,004h		;9ea5
bombas_dibujo:
	call 0004ah		;9ea7   ; BIOS RDVRM - Reads the content of VRAM
	cp 008h		;9eaa
	jr nc,bombas_dibujo_2		;9eac
	cp 004h		;9eae
	ld a,004h		;9eb0
	jr nz,bombas_dibujo_2		;9eb2
	ld a,005h		;9eb4
bombas_dibujo_2:
	call 0004dh		;9eb6   ; BIOS WRTVRM - Writes data in VRAM
	inc hl			;9eb9
	inc hl			;9eba
	inc hl			;9ebb
	inc hl			;9ebc
	djnz bombas_dibujo		;9ebd
	ld a,(0e092h)		;9ebf   ; lo que falta para que caiga otra bomba
	or a			;9ec2
	ret z			;9ec3
	dec a			;9ec4
	ld (0e092h),a		;9ec5   ; lo que falta para que caiga otra bomba
	ret			;9ec8

; ----------------------------------------------------------------------
; ===== EL BARCO FANTASMA =====
; ----------------------------------------------------------------------
fantasma:
	ld a,(0e08ch)		;9ec9   ; lo que falta para que salga el barco fantasma
	or a			;9ecc
	jr z,fantasma_esta		;9ecd
	dec a			;9ecf
	ld (0e08ch),a		;9ed0   ; lo que falta para que salga el barco fantasma
	ret			;9ed3
fantasma_esta:
	ld a,(0e08dh)		;9ed4   ; si le han dado al barco fantasma, y cuanto hace
	or a			;9ed7
	jp z,fantasma_anda		;9ed8   ; no le han dado
	cp 010h		;9edb
	jr nz,fantasma_premio		;9edd
	ld hl,(0e08ah)		;9edf   ; el barco fantasma: en que casilla
	ld bc,00020h		;9ee2   ; un renglon de la pantalla
	add hl,bc			;9ee5
	ld bc,00003h		;9ee6   ; lo borra
	ld a,02fh		;9ee9   ; agua
	call 00056h		;9eeb   ; BIOS FILVRM - Fills VRAM with value
	jp fantasma_acaba		;9eee
fantasma_premio:
	cp 003h		;9ef1
	jr c,fantasma_revienta		;9ef3   ; aun revienta
	ld hl,(0e08ah)		;9ef5   ; el barco fantasma: en que casilla
	ld bc,00020h		;9ef8   ; un renglon de la pantalla
	add hl,bc			;9efb
	ld a,(0e09dh)		;9efc   ; lo que vale el barco fantasma, de 0 a 3
	or a			;9eff
	jr nz,fantasma_premio_pinta		;9f00
	ld a,009h		;9f02   ; no vale nada: tres ceros
fantasma_premio_pinta:
	add a,0afh		;9f04   ; 1, 2 o 3
	call 0004dh		;9f06   ; BIOS WRTVRM - Writes data in VRAM
	inc hl			;9f09
	ld a,0b8h		;9f0a   ; y dos ceros
	call 0004dh		;9f0c   ; BIOS WRTVRM - Writes data in VRAM
	inc hl			;9f0f
	ld a,0b8h		;9f10
	call 0004dh		;9f12   ; BIOS WRTVRM - Writes data in VRAM
	ld a,007h		;9f15   ; que voces suenan, y cual lleva ruido
	ld e,0a8h		;9f17   ; tono en las tres voces, y ruido en la C
	call 00093h		;9f19   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,009h		;9f1c   ; volumen de la voz B
	ld e,000h		;9f1e
	call 00093h		;9f20   ; BIOS WRTPSG - Writes data to PSG-register
	ld hl,0e08dh		;9f23   ; si le han dado al barco fantasma, y cuanto hace
	inc (hl)			;9f26   ; si le han dado al barco fantasma, y cuanto hace
	ret			;9f27
fantasma_revienta:
	ld b,a			;9f28
	add a,a			;9f29
	add a,b			;9f2a
	add a,09dh		;9f2b
	ld hl,(0e08ah)		;9f2d   ; el barco fantasma: en que casilla
	ld bc,00020h		;9f30   ; un renglon de la pantalla
	add hl,bc			;9f33
	push af			;9f34
	call 0004dh		;9f35   ; BIOS WRTVRM - Writes data in VRAM
	pop af			;9f38
	inc hl			;9f39
	inc a			;9f3a
	push af			;9f3b
	call 0004dh		;9f3c   ; BIOS WRTVRM - Writes data in VRAM
	pop af			;9f3f
	inc hl			;9f40
	inc a			;9f41
	call 0004dh		;9f42   ; BIOS WRTVRM - Writes data in VRAM
	ld a,007h		;9f45   ; que voces suenan, y cual lleva ruido
	ld e,0a8h		;9f47   ; tono en las tres voces, y ruido en la C
	call 00093h		;9f49   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,009h		;9f4c   ; volumen de la voz B
	ld e,00fh		;9f4e
	call 00093h		;9f50   ; BIOS WRTPSG - Writes data to PSG-register
	ld hl,0e08dh		;9f53   ; si le han dado al barco fantasma, y cuanto hace
	inc (hl)			;9f56   ; si le han dado al barco fantasma, y cuanto hace
	ret			;9f57
fantasma_anda:
	ld a,(0e08eh)		;9f58   ; lo que falta para su paso
	or a			;9f5b
	jr z,fantasma_borra		;9f5c
	dec a			;9f5e
	ld (0e08eh),a		;9f5f   ; lo que falta para su paso
	ret			;9f62
fantasma_borra:		; Quita solo lo suyo: lo de otros se queda
	ld a,(0e095h)		;9f63   ; su velocidad
	ld (0e08eh),a		;9f66   ; lo que falta para su paso
	ld hl,(0e08ah)		;9f69   ; el barco fantasma: en que casilla
	ld b,002h		;9f6c
	ld c,003h		;9f6e
fantasma_borra_uno:
	push bc			;9f70
	call 0004ah		;9f71   ; BIOS RDVRM - Reads the content of VRAM
	cp 040h		;9f74
	jr c,fantasma_borra_otro		;9f76
	cp 0c0h		;9f78
	jr nc,fantasma_borra_otro		;9f7a
	ld a,02fh		;9f7c   ; agua
	call 0004dh		;9f7e   ; BIOS WRTVRM - Writes data in VRAM
fantasma_borra_otro:
	pop bc			;9f81
	inc hl			;9f82
	dec c			;9f83
	jr nz,fantasma_borra_uno		;9f84
	ld de,0001dh		;9f86   ; al renglon siguiente
	add hl,de			;9f89
	ld c,003h		;9f8a
	djnz fantasma_borra_uno		;9f8c
	ld hl,0e018h		;9f8e   ; las cuatro cargas: linea y columna
	ld b,004h		;9f91
fantasma_le_dan:
	push hl			;9f93
	push bc			;9f94
	ld a,(hl)			;9f95   ; las cuatro cargas: linea y columna
	cp 0d1h		;9f96   ; 209: fuera de la pantalla
	jr z,fantasma_le_dan_otro		;9f98   ; no hay carga
	cp 0b4h		;9f9a
	jr c,fantasma_le_dan_otro		;9f9c   ; todavia no esta tan abajo
	inc hl			;9f9e
	ld b,(hl)			;9f9f
	ld a,(0e089h)		;9fa0   ; el barco fantasma: columna
	add a,a			;9fa3
	add a,a			;9fa4
	sub b			;9fa5
	jr z,fantasma_tocado		;9fa6
	cp 0f0h		;9fa8
	jr c,fantasma_le_dan_otro		;9faa   ; no le da
fantasma_tocado:
	ld a,001h		;9fac
	ld (0e08dh),a		;9fae   ; si le han dado al barco fantasma, y cuanto hace
	dec hl			;9fb1
	ld (hl),0d1h		;9fb2
	ld hl,0e0a4h		;9fb4   ; cuantos barcos fantasma han caido
	inc (hl)			;9fb7   ; cuantos barcos fantasma han caido
	call azar		;9fb8   ; A, un numero al azar
	and 003h		;9fbb   ; 0, 100, 200 o 300 puntos
	ld (0e09dh),a		;9fbd   ; lo que vale el barco fantasma, de 0 a 3
	call azar		;9fc0   ; A, un numero al azar
	and 07fh		;9fc3
	jr nz,fantasma_le_dan_otro		;9fc5   ; una de cada 128 veces, ademas, un barco
	ld hl,(0e004h)		;9fc7   ; los barcos que quedan
	inc (hl)			;9fca
	ld a,(hl)			;9fcb
	ld b,000h		;9fcc
	ld c,a			;9fce
	ld hl,018dfh		;9fcf   ; fila 6, columna 31
	or a			;9fd2
	sbc hl,bc		;9fd3
	ld a,029h		;9fd5
	call 0004dh		;9fd7   ; BIOS WRTVRM - Writes data in VRAM
fantasma_le_dan_otro:
	pop bc			;9fda
	pop hl			;9fdb
	inc hl			;9fdc
	inc hl			;9fdd
	djnz fantasma_le_dan		;9fde
	ld a,(0e08dh)		;9fe0   ; si le han dado al barco fantasma, y cuanto hace
	or a			;9fe3
	ret nz			;9fe4
	ld a,(0e088h)		;9fe5   ; el barco fantasma: hacia donde va, y a medio paso
	cp 002h		;9fe8
	jr nc,fantasma_izquierda		;9fea
	or a			;9fec
	jr nz,fantasma_derecha		;9fed
	inc a			;9fef
	ld (0e088h),a		;9ff0   ; el barco fantasma: hacia donde va, y a medio paso
	ld hl,0e089h		;9ff3   ; el barco fantasma: columna
	inc (hl)			;9ff6   ; el barco fantasma: columna
	jr fantasma_sale		;9ff7
fantasma_derecha:
	dec a			;9ff9
	ld (0e088h),a		;9ffa   ; el barco fantasma: hacia donde va, y a medio paso
	ld hl,0e089h		;9ffd   ; el barco fantasma: columna
	inc (hl)			;a000   ; el barco fantasma: columna
	ld hl,(0e08ah)		;a001   ; el barco fantasma: en que casilla
	inc hl			;a004
	ld (0e08ah),hl		;a005   ; el barco fantasma: en que casilla
	jr fantasma_sale		;a008
fantasma_izquierda:
	cp 002h		;a00a
	jr nz,fantasma_izquierda_2		;a00c
	inc a			;a00e
	ld (0e088h),a		;a00f   ; el barco fantasma: hacia donde va, y a medio paso
	ld hl,0e089h		;a012   ; el barco fantasma: columna
	dec (hl)			;a015   ; el barco fantasma: columna
	ld hl,(0e08ah)		;a016   ; el barco fantasma: en que casilla
	dec hl			;a019
	ld (0e08ah),hl		;a01a   ; el barco fantasma: en que casilla
	jr fantasma_sale		;a01d
fantasma_izquierda_2:
	dec a			;a01f
	ld (0e088h),a		;a020   ; el barco fantasma: hacia donde va, y a medio paso
	ld hl,0e089h		;a023   ; el barco fantasma: columna
	dec (hl)			;a026   ; el barco fantasma: columna
fantasma_sale:
	ld a,(0e089h)		;a027   ; el barco fantasma: columna
	cp 0fbh		;a02a   ; ¿se ha ido por la izquierda?
	jr z,fantasma_acaba		;a02c
	cp 030h		;a02e   ; ¿por la derecha?
	jr z,fantasma_acaba		;a030
	ld a,(0e094h)		;a032   ; cuanto falta para que cambie de velocidad
	or a			;a035
	jr nz,fantasma_sigue		;a036
	call azar		;a038   ; A, un numero al azar
	and 007h		;a03b   ; cada poco cambia de velocidad
	ld (0e094h),a		;a03d   ; cuanto falta para que cambie de velocidad
	call azar		;a040   ; A, un numero al azar
	and 003h		;a043
	ld (0e08eh),a		;a045   ; lo que falta para su paso
	ld (0e095h),a		;a048   ; su velocidad
	jr fantasma_pinta		;a04b
fantasma_sigue:
	dec a			;a04d
	ld (0e094h),a		;a04e   ; cuanto falta para que cambie de velocidad
fantasma_pinta:
	ld hl,(0e08ah)		;a051   ; el barco fantasma: en que casilla
	ld a,(0e089h)		;a054   ; el barco fantasma: columna
	srl a		;a057
	ld a,064h		;a059
	jr nc,fantasma_pinta_2		;a05b
	ld a,06ah		;a05d
fantasma_pinta_2:
	ld b,002h		;a05f
	ld c,003h		;a061
fantasma_pinta_uno:
	push bc			;a063
	push af			;a064
	call 0004ah		;a065   ; BIOS RDVRM - Reads the content of VRAM
	cp 02fh		;a068   ; ¿agua?
	jr nz,fantasma_pinta_otro		;a06a   ; solo encima del agua
	pop af			;a06c
	push af			;a06d
	call 0004dh		;a06e   ; BIOS WRTVRM - Writes data in VRAM
fantasma_pinta_otro:
	pop af			;a071
	pop bc			;a072
	inc hl			;a073
	inc a			;a074
	dec c			;a075
	jr nz,fantasma_pinta_uno		;a076
	ld de,0001dh		;a078   ; al renglon siguiente
	add hl,de			;a07b
	ld c,003h		;a07c
	djnz fantasma_pinta_uno		;a07e
	ret			;a080
fantasma_acaba:
	ld a,(0e08dh)		;a081   ; si le han dado al barco fantasma, y cuanto hace
	or a			;a084
	jr z,fantasma_nuevo		;a085   ; se ha ido entero
	xor a			;a087
	ld (0e08dh),a		;a088   ; si le han dado al barco fantasma, y cuanto hace
	ld a,(0e09dh)		;a08b   ; lo que vale el barco fantasma, de 0 a 3
	or a			;a08e
	jr z,fantasma_nuevo		;a08f   ; no valia nada
	add a,a			;a091
	ld b,a			;a092
	add a,a			;a093
	add a,a			;a094
	add a,b			;a095
	ld b,a			;a096
	call suma_puntos		;a097   ; suma B decenas a los puntos
fantasma_nuevo:
	ld a,0ffh		;a09a   ; dentro de 255 vueltas
	ld (0e08ch),a		;a09c   ; lo que falta para que salga el barco fantasma
	call azar		;a09f   ; A, un numero al azar
	and 007h		;a0a2
	ld (0e094h),a		;a0a4   ; cuanto falta para que cambie de velocidad
	call azar		;a0a7   ; A, un numero al azar
	and 003h		;a0aa
	ld (0e08eh),a		;a0ac   ; lo que falta para su paso
	ld (0e095h),a		;a0af   ; su velocidad
	and 001h		;a0b2
	jr z,fantasma_nuevo_2		;a0b4   ; por que lado
	ld (0e088h),a		;a0b6   ; el barco fantasma: hacia donde va, y a medio paso
	ld a,0fbh		;a0b9
	ld (0e089h),a		;a0bb   ; el barco fantasma: columna
	ld hl,01abdh		;a0be   ; fila 21, columna 29
	ld (0e08ah),hl		;a0c1   ; el barco fantasma: en que casilla
	ret			;a0c4
fantasma_nuevo_2:
	ld a,002h		;a0c5
	ld (0e088h),a		;a0c7   ; el barco fantasma: hacia donde va, y a medio paso
	ld a,030h		;a0ca
	ld (0e089h),a		;a0cc   ; el barco fantasma: columna
	ld hl,01ad8h		;a0cf   ; fila 22, columna 24
	ld (0e08ah),hl		;a0d2   ; el barco fantasma: en que casilla
	ret			;a0d5

; ----------------------------------------------------------------------
; ===== EL MAR, EL AZAR Y LOS PUNTOS =====
; ----------------------------------------------------------------------
olas:		; Ocho dibujos, en los dieciseis caracteres del barco sobre el agua
	ld a,(0e001h)		;a0d6   ; que dibujo del mar toca
	inc a			;a0d9
	and 007h		;a0da
	ld (0e001h),a		;a0dc   ; que dibujo del mar toca
	add a,a			;a0df
	add a,a			;a0e0
	add a,a			;a0e1
	ld h,0ach		;a0e2
	ld l,a			;a0e4
	ld de,02980h		;a0e5   ; en los colores de los caracteres
	ld b,010h		;a0e8
olas_uno:
	push bc			;a0ea
	push de			;a0eb
	push hl			;a0ec
	ld bc,00008h		;a0ed
	call 0005ch		;a0f0   ; BIOS LDIRVM - Block transfers to VRAM from memory
	pop hl			;a0f3
	pop de			;a0f4
	ld bc,00008h		;a0f5
	ex de,hl			;a0f8
	add hl,bc			;a0f9
	ex de,hl			;a0fa
	pop bc			;a0fb
	djnz olas_uno		;a0fc
	ret			;a0fe
azar:		; Por cinco mas uno. El BASIC le da un numero nuevo en cada vuelta
	push bc			;a0ff
	ld a,(0e08fh)		;a100   ; el azar
	ld b,a			;a103
	add a,a			;a104
	add a,a			;a105
	add a,b			;a106
	inc a			;a107
	ld (0e08fh),a		;a108   ; el azar
	pop bc			;a10b
	ret			;a10c
suma_puntos:
	ld hl,0e00bh		;a10d   ; los puntos: las decenas
suma_puntos_uno:
	push hl			;a110
suma_puntos_cifra:
	ld a,(hl)			;a111   ; los puntos: las decenas
	cp 0ffh		;a112
	jr z,suma_puntos_ya		;a114   ; no hay mas cifras
	inc (hl)			;a116   ; los puntos: las decenas
	cp 009h		;a117
	jr nz,suma_puntos_ya		;a119   ; no se lleva nada
	ld (hl),000h		;a11b
	dec hl			;a11d
	jr suma_puntos_cifra		;a11e
suma_puntos_ya:
	pop hl			;a120
	djnz suma_puntos_uno		;a121
	ld hl,0e008h		;a123   ; los puntos, una cifra por byte
	ld de,0189ah		;a126   ; fila 4, columna 26
	ld bc,00004h		;a129   ; cuatro cifras; el ultimo cero esta pintado
	call 0005ch		;a12c   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld a,(0e005h)		;a12f   ; si ya se ha dado el barco de los 3.000 puntos
	or a			;a132
	ret nz			;a133   ; ya se ha dado
	ld a,(0e009h)		;a134   ; los puntos: los miles
	cp 003h		;a137
	ret nz			;a139   ; al llegar a 3.000, un barco mas
	ld (0e005h),a		;a13a   ; si ya se ha dado el barco de los 3.000 puntos
	ld hl,0e004h		;a13d   ; los barcos que quedan
	inc (hl)			;a140   ; los barcos que quedan
	ld a,(hl)			;a141   ; los barcos que quedan
	ld b,000h		;a142
	ld c,a			;a144
	ld hl,018dfh		;a145   ; fila 6, columna 31
	or a			;a148
	sbc hl,bc		;a149
	ld a,029h		;a14b
	call 0004dh		;a14d   ; BIOS WRTVRM - Writes data in VRAM
	ret			;a150
nada:		; Vacia
	ret			;a151

; ----------------------------------------------------------------------
; ===== EL AVION =====
; ----------------------------------------------------------------------
avion:
	ld a,(0e016h)		;a152   ; lo que falta para que salga el avion
	or a			;a155
	jr z,avion_esta		;a156
	dec a			;a158
	ld (0e016h),a		;a159   ; lo que falta para que salga el avion
	ret			;a15c
avion_esta:
	ld a,(0e017h)		;a15d   ; si le han dado al avion, y cuanto hace
	or a			;a160
	jr z,avion_borra		;a161   ; no le han dado
	cp 010h		;a163
	jr nz,avion_premio		;a165
	ld hl,(0e014h)		;a167   ; el avion: en que casilla
	ld bc,00003h		;a16a
	ld a,02eh		;a16d   ; cielo
	call 00056h		;a16f   ; BIOS FILVRM - Fills VRAM with value
	jp avion_acaba		;a172
avion_premio:
	cp 003h		;a175
	jr c,avion_revienta		;a177   ; aun revienta
	ld hl,(0e014h)		;a179   ; el avion: en que casilla
	ld a,(0e093h)		;a17c   ; que avion es, de 0 a 3
	add a,0b4h		;a17f   ; 50, 60, 70 u 80
	call 0004dh		;a181   ; BIOS WRTVRM - Writes data in VRAM
	inc hl			;a184
	ld a,0b9h		;a185
	call 0004dh		;a187   ; BIOS WRTVRM - Writes data in VRAM
	inc hl			;a18a
	ld a,02eh		;a18b   ; cielo
	call 0004dh		;a18d   ; BIOS WRTVRM - Writes data in VRAM
	ld a,007h		;a190   ; que voces suenan, y cual lleva ruido
	ld e,0a8h		;a192   ; tono en las tres voces, y ruido en la C
	call 00093h		;a194   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,009h		;a197   ; volumen de la voz B
	ld e,000h		;a199
	call 00093h		;a19b   ; BIOS WRTPSG - Writes data to PSG-register
	ld hl,0e017h		;a19e   ; si le han dado al avion, y cuanto hace
	inc (hl)			;a1a1   ; si le han dado al avion, y cuanto hace
	ret			;a1a2
avion_revienta:
	ld b,a			;a1a3
	add a,a			;a1a4
	add a,b			;a1a5
	add a,0a3h		;a1a6
	ld hl,(0e014h)		;a1a8   ; el avion: en que casilla
	push af			;a1ab
	call 0004dh		;a1ac   ; BIOS WRTVRM - Writes data in VRAM
	pop af			;a1af
	inc hl			;a1b0
	inc a			;a1b1
	push af			;a1b2
	call 0004dh		;a1b3   ; BIOS WRTVRM - Writes data in VRAM
	pop af			;a1b6
	inc hl			;a1b7
	inc a			;a1b8
	call 0004dh		;a1b9   ; BIOS WRTVRM - Writes data in VRAM
	ld a,007h		;a1bc   ; que voces suenan, y cual lleva ruido
	ld e,0a8h		;a1be   ; tono en las tres voces, y ruido en la C
	call 00093h		;a1c0   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,009h		;a1c3   ; volumen de la voz B
	ld e,00fh		;a1c5
	call 00093h		;a1c7   ; BIOS WRTPSG - Writes data to PSG-register
	ld hl,0e017h		;a1ca   ; si le han dado al avion, y cuanto hace
	inc (hl)			;a1cd   ; si le han dado al avion, y cuanto hace
	ret			;a1ce
avion_borra:
	ld hl,(0e014h)		;a1cf   ; el avion: en que casilla
	ld b,003h		;a1d2
avion_borra_uno:
	call 0004ah		;a1d4   ; BIOS RDVRM - Reads the content of VRAM
	cp 040h		;a1d7
	jr c,avion_borra_otro		;a1d9
	cp 0c0h		;a1db
	jr nc,avion_borra_otro		;a1dd
	ld a,02eh		;a1df   ; cielo
	call 0004dh		;a1e1   ; BIOS WRTVRM - Writes data in VRAM
avion_borra_otro:
	inc hl			;a1e4
	djnz avion_borra_uno		;a1e5
	ld a,(0e010h)		;a1e7   ; el tiro hacia arriba: linea
	cp 008h		;a1ea
	jr nc,avion_anda		;a1ec   ; el tiro no ha llegado tan arriba
	ld a,(0e011h)		;a1ee   ; el tiro hacia arriba: columna
	ld b,a			;a1f1
	ld a,(0e013h)		;a1f2   ; el avion: columna
	add a,a			;a1f5
	add a,a			;a1f6
	sub b			;a1f7
	jr z,avion_tocado		;a1f8
	cp 0f0h		;a1fa
	jr c,avion_anda		;a1fc   ; no le da
avion_tocado:
	ld a,001h		;a1fe
	ld (0e017h),a		;a200   ; si le han dado al avion, y cuanto hace
	ld hl,0e0a5h		;a203   ; cuantos aviones
	inc (hl)			;a206   ; cuantos aviones
	ld a,0d1h		;a207   ; 209: fuera de la pantalla
	ld (0e010h),a		;a209   ; el tiro hacia arriba: linea
	ld hl,01b00h		;a20c   ; sprite 0
	call 0004dh		;a20f   ; BIOS WRTVRM - Writes data in VRAM
	ret			;a212
avion_anda:
	ld a,(0e012h)		;a213   ; el avion: hacia donde va, y a medio paso
	cp 002h		;a216
	jr nc,avion_izquierda		;a218
	or a			;a21a
	jr nz,avion_derecha		;a21b
	inc a			;a21d
	ld (0e012h),a		;a21e   ; el avion: hacia donde va, y a medio paso
	ld hl,0e013h		;a221   ; el avion: columna
	inc (hl)			;a224   ; el avion: columna
	jr avion_sale		;a225
avion_derecha:
	dec a			;a227
	ld (0e012h),a		;a228   ; el avion: hacia donde va, y a medio paso
	ld hl,0e013h		;a22b   ; el avion: columna
	inc (hl)			;a22e   ; el avion: columna
	ld hl,(0e014h)		;a22f   ; el avion: en que casilla
	inc hl			;a232
	ld (0e014h),hl		;a233   ; el avion: en que casilla
	jr avion_sale		;a236
avion_izquierda:
	cp 002h		;a238
	jr nz,avion_izquierda_2		;a23a
	inc a			;a23c
	ld (0e012h),a		;a23d   ; el avion: hacia donde va, y a medio paso
	ld hl,0e013h		;a240   ; el avion: columna
	dec (hl)			;a243   ; el avion: columna
	jr avion_sale		;a244
avion_izquierda_2:
	dec a			;a246
	ld (0e012h),a		;a247   ; el avion: hacia donde va, y a medio paso
	ld hl,0e013h		;a24a   ; el avion: columna
	dec (hl)			;a24d   ; el avion: columna
	ld hl,(0e014h)		;a24e   ; el avion: en que casilla
	dec hl			;a251
	ld (0e014h),hl		;a252   ; el avion: en que casilla
avion_sale:
	ld a,(0e013h)		;a255   ; el avion: columna
	cp 0fbh		;a258   ; ¿se ha ido por la izquierda?
	jr z,avion_acaba		;a25a
	cp 030h		;a25c   ; ¿por la derecha?
	jr z,avion_acaba		;a25e
	ld hl,(0e014h)		;a260   ; el avion: en que casilla
	ld a,(0e093h)		;a263   ; que avion es, de 0 a 3
	add a,a			;a266
	add a,a			;a267
	ld b,a			;a268
	add a,a			;a269
	add a,b			;a26a
	add a,070h		;a26b   ; doce dibujos por avion
	ld b,a			;a26d
	ld a,(0e012h)		;a26e   ; el avion: hacia donde va, y a medio paso
	ld c,a			;a271
	add a,a			;a272
	add a,c			;a273
	add a,b			;a274
	ld b,003h		;a275
avion_pinta:
	push hl			;a277
	push af			;a278
	call 0004ah		;a279   ; BIOS RDVRM - Reads the content of VRAM
	cp 02eh		;a27c   ; ¿cielo?
	jr nz,avion_pinta_otro		;a27e   ; solo encima del cielo
	pop af			;a280
	push af			;a281
	call 0004dh		;a282   ; BIOS WRTVRM - Writes data in VRAM
avion_pinta_otro:
	pop af			;a285
	pop hl			;a286
	inc hl			;a287
	inc a			;a288
	djnz avion_pinta		;a289
	ld a,007h		;a28b   ; que voces suenan, y cual lleva ruido
	ld e,0a8h		;a28d   ; tono en las tres voces, y ruido en la C
	call 00093h		;a28f   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,(0e093h)		;a292   ; que avion es, de 0 a 3
	and 001h		;a295
	jr nz,avion_ruido_2		;a297   ; dos motores: uno para los aviones 1 y 3
	ld a,004h		;a299   ; tono de la voz C, parte fina
	ld e,0ffh		;a29b
	call 00093h		;a29d   ; BIOS WRTPSG - Writes data to PSG-register
	inc a			;a2a0
	ld e,007h		;a2a1
	call 00093h		;a2a3   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,00bh		;a2a6
	call 00093h		;a2a8   ; BIOS WRTPSG - Writes data to PSG-register
	inc a			;a2ab
	ld e,002h		;a2ac
	call 00093h		;a2ae   ; BIOS WRTPSG - Writes data to PSG-register
	ret			;a2b1
avion_ruido_2:		; Y otro para el 2 y el 4
	ld a,004h		;a2b2   ; tono de la voz C, parte fina
	ld e,0ffh		;a2b4
	call 00093h		;a2b6   ; BIOS WRTPSG - Writes data to PSG-register
	inc a			;a2b9
	ld e,003h		;a2ba
	call 00093h		;a2bc   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,00bh		;a2bf
	ld e,000h		;a2c1
	call 00093h		;a2c3   ; BIOS WRTPSG - Writes data to PSG-register
	inc a			;a2c6
	inc e			;a2c7
	call 00093h		;a2c8   ; BIOS WRTPSG - Writes data to PSG-register
	ret			;a2cb
avion_acaba:
	ld a,007h		;a2cc   ; que voces suenan, y cual lleva ruido
	ld e,0a8h		;a2ce   ; tono en las tres voces, y ruido en la C
	call 00093h		;a2d0   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,004h		;a2d3   ; tono de la voz C, parte fina
	ld e,080h		;a2d5
	call 00093h		;a2d7   ; BIOS WRTPSG - Writes data to PSG-register
	inc a			;a2da
	ld e,000h		;a2db
	call 00093h		;a2dd   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,00bh		;a2e0
	call 00093h		;a2e2   ; BIOS WRTPSG - Writes data to PSG-register
	inc a			;a2e5
	ld e,040h		;a2e6
	call 00093h		;a2e8   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,(0e017h)		;a2eb   ; si le han dado al avion, y cuanto hace
	or a			;a2ee
	jr z,avion_nuevo		;a2ef   ; se ha ido entero
	xor a			;a2f1
	ld (0e017h),a		;a2f2   ; si le han dado al avion, y cuanto hace
	ld a,(0e093h)		;a2f5   ; que avion es, de 0 a 3
	add a,005h		;a2f8   ; de 50 a 80 puntos, segun el nivel
	ld b,a			;a2fa
	call suma_puntos		;a2fb   ; suma B decenas a los puntos
avion_nuevo:
	ld a,(0e002h)		;a2fe   ; la dificultad: de 3 a 15
	xor 0ffh		;a301
	and 03fh		;a303
	ld b,a			;a305
	call azar		;a306   ; A, un numero al azar
	and 01fh		;a309
	add a,b			;a30b
	ld (0e016h),a		;a30c   ; lo que falta para que salga el avion
	call azar		;a30f   ; A, un numero al azar
	and 001h		;a312
	jr z,avion_nuevo_2		;a314   ; por que lado
	ld (0e012h),a		;a316   ; el avion: hacia donde va, y a medio paso
	ld a,0fbh		;a319
	ld (0e013h),a		;a31b   ; el avion: columna
	ld hl,017fdh		;a31e
	ld (0e014h),hl		;a321   ; el avion: en que casilla
	ret			;a324
avion_nuevo_2:
	ld a,003h		;a325
	ld (0e012h),a		;a327   ; el avion: hacia donde va, y a medio paso
	ld a,030h		;a32a
	ld (0e013h),a		;a32c   ; el avion: columna
	ld hl,01818h		;a32f   ; fila 0, columna 24
	ld (0e014h),hl		;a332   ; el avion: en que casilla
	ret			;a335

; ----------------------------------------------------------------------
; ===== LOS SUBMARINOS =====
; ----------------------------------------------------------------------
submarinos:
	ld ix,0e048h		;a336   ; el primero
	ld b,008h		;a33a
submarino:
	push bc			;a33c
	ld a,(ix+005h)		;a33d   ; lo que falta para que salga
	or a			;a340
	jr z,submarino_esta		;a341   ; ya esta en el agua
	dec (ix+005h)		;a343   ; lo que falta para que salga
	jp submarino_siguiente		;a346
submarino_esta:
	ld a,(ix+004h)		;a349   ; 0, bien; si no, cuanto hace que le han dado
	or a			;a34c
	jp z,submarino_espera		;a34d   ; no le han dado
	cp 010h		;a350
	jr nz,submarino_premio		;a352
	ld l,(ix+002h)		;a354   ; en que casilla
	ld h,(ix+003h)		;a357   ; en que casilla, parte alta
	ld bc,00020h		;a35a   ; un renglon de la pantalla
	add hl,bc			;a35d
	ld bc,00003h		;a35e
	ld a,02fh		;a361   ; agua
	call 00056h		;a363   ; BIOS FILVRM - Fills VRAM with value
	jp submarino_acaba		;a366
submarino_premio:
	cp 003h		;a369
	jr c,submarino_revienta		;a36b   ; aun revienta
	ld l,(ix+002h)		;a36d   ; en que casilla
	ld h,(ix+003h)		;a370   ; en que casilla, parte alta
	ld bc,00020h		;a373   ; un renglon de la pantalla
	add hl,bc			;a376
	ld a,(ix+006h)		;a377   ; bits 4 y 5, hacia donde va; 0 y 1, cuanto vale
	and 003h		;a37a
	add a,0b0h		;a37c   ; 10, 20, 30 o 40
	call 0004dh		;a37e   ; BIOS WRTVRM - Writes data in VRAM
	inc hl			;a381
	ld a,0b8h		;a382
	call 0004dh		;a384   ; BIOS WRTVRM - Writes data in VRAM
	inc hl			;a387
	ld a,02fh		;a388   ; agua
	call 0004dh		;a38a   ; BIOS WRTVRM - Writes data in VRAM
	ld a,007h		;a38d   ; que voces suenan, y cual lleva ruido
	ld e,0a8h		;a38f   ; tono en las tres voces, y ruido en la C
	call 00093h		;a391   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,009h		;a394   ; volumen de la voz B
	ld e,000h		;a396
	call 00093h		;a398   ; BIOS WRTPSG - Writes data to PSG-register
	inc (ix+004h)		;a39b   ; 0, bien; si no, cuanto hace que le han dado
	jp submarino_siguiente		;a39e
submarino_revienta:
	ld l,(ix+002h)		;a3a1   ; en que casilla
	ld h,(ix+003h)		;a3a4   ; en que casilla, parte alta
	ld bc,00020h		;a3a7   ; un renglon de la pantalla
	add hl,bc			;a3aa
	ld b,a			;a3ab
	add a,a			;a3ac
	add a,b			;a3ad
	add a,09dh		;a3ae
	push af			;a3b0
	call 0004dh		;a3b1   ; BIOS WRTVRM - Writes data in VRAM
	pop af			;a3b4
	inc hl			;a3b5
	inc a			;a3b6
	push af			;a3b7
	call 0004dh		;a3b8   ; BIOS WRTVRM - Writes data in VRAM
	pop af			;a3bb
	inc hl			;a3bc
	inc a			;a3bd
	call 0004dh		;a3be   ; BIOS WRTVRM - Writes data in VRAM
	ld a,007h		;a3c1   ; que voces suenan, y cual lleva ruido
	ld e,0a8h		;a3c3   ; tono en las tres voces, y ruido en la C
	call 00093h		;a3c5   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,009h		;a3c8   ; volumen de la voz B
	ld e,00fh		;a3ca
	call 00093h		;a3cc   ; BIOS WRTPSG - Writes data to PSG-register
	inc (ix+004h)		;a3cf   ; 0, bien; si no, cuanto hace que le han dado
	jp submarino_siguiente		;a3d2
submarino_espera:
	ld a,(ix+007h)		;a3d5   ; lo que falta para su paso
	or a			;a3d8
	jr z,submarino_borra		;a3d9
	dec (ix+007h)		;a3db   ; lo que falta para su paso
	jp submarino_siguiente		;a3de
submarino_borra:
	pop bc			;a3e1
	push bc			;a3e2
	dec b			;a3e3
	srl b		;a3e4
	ld a,003h		;a3e6
	sub b			;a3e8   ; los de arriba andan en cada vuelta; los del fondo, una de cada cuatro
	ld (ix+007h),a		;a3e9   ; lo que falta para su paso
	ld l,(ix+002h)		;a3ec   ; en que casilla
	ld h,(ix+003h)		;a3ef   ; en que casilla, parte alta
	ld b,002h		;a3f2
	ld c,003h		;a3f4
submarino_borra_uno:
	push bc			;a3f6
	call 0004ah		;a3f7   ; BIOS RDVRM - Reads the content of VRAM
	cp 040h		;a3fa
	jr c,submarino_borra_otro		;a3fc
	cp 0c0h		;a3fe
	jr nc,submarino_borra_otro		;a400
	ld a,02fh		;a402   ; agua
	call 0004dh		;a404   ; BIOS WRTVRM - Writes data in VRAM
submarino_borra_otro:
	pop bc			;a407
	inc hl			;a408
	dec c			;a409
	jr nz,submarino_borra_uno		;a40a
	ld de,0001dh		;a40c   ; al renglon siguiente
	add hl,de			;a40f
	ld c,003h		;a410
	djnz submarino_borra_uno		;a412
	ld hl,0e018h		;a414   ; las cuatro cargas: linea y columna
	ld b,004h		;a417
submarino_le_dan:
	push hl			;a419
	push bc			;a41a
	ld a,(hl)			;a41b   ; las cuatro cargas: linea y columna
	ld b,(ix+000h)		;a41c   ; su linea, en puntos
	dec b			;a41f
	dec b			;a420
	dec b			;a421
	dec b			;a422
	sub b			;a423
	jr z,submarino_le_dan_2		;a424
	cp 00ah		;a426
	jr nc,$+63		;a428   ; la carga no esta a su altura
submarino_le_dan_2:
	inc hl			;a42a
	ld b,(hl)			;a42b
	ld a,(ix+001h)		;a42c   ; su columna, en casillas
	add a,a			;a42f
	add a,a			;a430
	sub b			;a431
	jr z,submarino_tocado		;a432
	cp 0f0h		;a434
	jr c,$+49		;a436   ; ni en su sitio
submarino_tocado:
	ld (ix+004h),001h		;a438   ; 0, bien; si no, cuanto hace que le han dado
	dec hl			;a43c
	ld (hl),0d1h		;a43d
	ld hl,0e0a6h		;a43f   ; cuantos submarinos
	inc (hl)			;a442   ; cuantos submarinos
	ld hl,(0e0a9h)		;a443   ; por donde va la barra de los submarinos
	call 0004ah		;a446   ; BIOS RDVRM - Reads the content of VRAM
	cp 0d2h		;a449
	jr nz,$+23		;a44b
	ld a,0d3h		;a44d   ; la barra de abajo, medio trozo mas
	call 0004dh		;a44f   ; BIOS WRTVRM - Writes data in VRAM
	or a			;a452
	ld bc,00020h		;a453   ; un renglon de la pantalla
	sbc hl,bc		;a456
	ld (0e0a9h),hl		;a458   ; por donde va la barra de los submarinos
	jr $+12		;a45b

; ----------------------------------------------------------------------
; DATOS codigo_saltado: CALL 4Dh y JR: una version anterior de lo de al lado.
;   No se ejecuta nunca
;   0xa45d..0xa462  (5 bytes)
DATA_codigo_saltado:
	defb 0cdh,04dh,000h,018h,005h	; a45d

; ======================================================================
; CODIGO 0xa462..0xa5a9  (327 bytes)
; ======================================================================


submarino_barra:
	ld a,0d2h		;a462
	call 0004dh		;a464   ; BIOS WRTVRM - Writes data in VRAM
submarino_le_dan_otro:
	pop bc			;a467
	pop hl			;a468
	inc hl			;a469
	inc hl			;a46a
	djnz $-82		;a46b
	ld a,(ix+004h)		;a46d   ; 0, bien; si no, cuanto hace que le han dado
	or a			;a470
	jp nz,submarino_siguiente		;a471
	ld a,(ix+006h)		;a474   ; bits 4 y 5, hacia donde va; 0 y 1, cuanto vale
	and 030h		;a477
	cp 020h		;a479
	jr nc,submarino_izquierda		;a47b   ; va hacia la izquierda
	or a			;a47d
	jr nz,submarino_derecha		;a47e
	inc (ix+001h)		;a480   ; su columna, en casillas
	ld a,003h		;a483
	and (ix+006h)		;a485   ; bits 4 y 5, hacia donde va; 0 y 1, cuanto vale
	or 010h		;a488
	ld (ix+006h),a		;a48a   ; bits 4 y 5, hacia donde va; 0 y 1, cuanto vale
	jr submarino_sale		;a48d
submarino_derecha:
	inc (ix+001h)		;a48f   ; su columna, en casillas
	ld l,(ix+002h)		;a492   ; en que casilla
	ld h,(ix+003h)		;a495   ; en que casilla, parte alta
	inc hl			;a498
	ld (ix+002h),l		;a499   ; en que casilla
	ld (ix+003h),h		;a49c   ; en que casilla, parte alta
	ld a,003h		;a49f
	and (ix+006h)		;a4a1   ; bits 4 y 5, hacia donde va; 0 y 1, cuanto vale
	ld (ix+006h),a		;a4a4   ; bits 4 y 5, hacia donde va; 0 y 1, cuanto vale
	jr submarino_sale		;a4a7
submarino_izquierda:
	cp 020h		;a4a9
	jr nz,submarino_izquierda_2		;a4ab
	dec (ix+001h)		;a4ad   ; su columna, en casillas
	ld l,(ix+002h)		;a4b0   ; en que casilla
	ld h,(ix+003h)		;a4b3   ; en que casilla, parte alta
	dec hl			;a4b6
	ld (ix+002h),l		;a4b7   ; en que casilla
	ld (ix+003h),h		;a4ba   ; en que casilla, parte alta
	ld a,003h		;a4bd
	and (ix+006h)		;a4bf   ; bits 4 y 5, hacia donde va; 0 y 1, cuanto vale
	or 030h		;a4c2
	ld (ix+006h),a		;a4c4   ; bits 4 y 5, hacia donde va; 0 y 1, cuanto vale
	jr submarino_sale		;a4c7
submarino_izquierda_2:
	dec (ix+001h)		;a4c9   ; su columna, en casillas
	ld a,003h		;a4cc
	and (ix+006h)		;a4ce   ; bits 4 y 5, hacia donde va; 0 y 1, cuanto vale
	or 020h		;a4d1
	ld (ix+006h),a		;a4d3   ; bits 4 y 5, hacia donde va; 0 y 1, cuanto vale
submarino_sale:
	ld a,(ix+001h)		;a4d6   ; su columna, en casillas
	cp 0fbh		;a4d9   ; ¿se ha ido por la izquierda?
	jr z,submarino_acaba		;a4db
	cp 030h		;a4dd   ; ¿por la derecha?
	jr z,submarino_acaba		;a4df
	ld l,(ix+002h)		;a4e1   ; en que casilla
	ld h,(ix+003h)		;a4e4   ; en que casilla, parte alta
	ld a,(ix+006h)		;a4e7   ; bits 4 y 5, hacia donde va; 0 y 1, cuanto vale
	srl a		;a4ea
	srl a		;a4ec
	srl a		;a4ee
	ld b,a			;a4f0
	add a,a			;a4f1
	add a,b			;a4f2
	add a,04ch		;a4f3   ; cuatro dibujos: dos por lado
	ld b,002h		;a4f5
	ld c,003h		;a4f7
submarino_pinta:
	push bc			;a4f9
	push af			;a4fa
	call 0004ah		;a4fb   ; BIOS RDVRM - Reads the content of VRAM
	cp 02fh		;a4fe   ; ¿agua?
	jr nz,submarino_pinta_otro		;a500
	pop af			;a502
	push af			;a503
	call 0004dh		;a504   ; BIOS WRTVRM - Writes data in VRAM
submarino_pinta_otro:
	pop af			;a507
	pop bc			;a508
	inc a			;a509
	inc hl			;a50a
	dec c			;a50b
	jr nz,submarino_pinta		;a50c
	ld de,0001dh		;a50e   ; al renglon siguiente
	add hl,de			;a511
	ld c,003h		;a512
	djnz submarino_pinta		;a514
submarino_siguiente:
	ld bc,00008h		;a516
	add ix,bc		;a519
	pop bc			;a51b
	dec b			;a51c
	jp nz,submarino		;a51d
	ret			;a520
submarino_acaba:
	ld a,(ix+004h)		;a521   ; 0, bien; si no, cuanto hace que le han dado
	or a			;a524
	jr z,submarino_nuevo		;a525   ; se ha ido entero
	ld (ix+004h),000h		;a527   ; 0, bien; si no, cuanto hace que le han dado
	ld a,(ix+006h)		;a52b   ; bits 4 y 5, hacia donde va; 0 y 1, cuanto vale
	and 003h		;a52e
	inc a			;a530   ; 10, 20, 30 o 40 puntos: cuanto mas hondo, mas
	ld b,a			;a531
	call suma_puntos		;a532   ; suma B decenas a los puntos
submarino_nuevo:
	ld (ix+007h),000h		;a535   ; lo que falta para su paso
	ld a,(0e002h)		;a539   ; la dificultad: de 3 a 15
	xor 0ffh		;a53c
	and 01fh		;a53e   ; cuanto mas dificil, antes sale otro
	ld b,a			;a540
	call azar		;a541   ; A, un numero al azar
	and 01fh		;a544
	add a,b			;a546
	ld (ix+005h),a		;a547   ; lo que falta para que salga
	pop bc			;a54a
	push bc			;a54b
	ld a,008h		;a54c
	sub b			;a54e
	ld h,000h		;a54f
	ld l,a			;a551
	add hl,hl			;a552
	add hl,hl			;a553
	add hl,hl			;a554
	add hl,hl			;a555
	add hl,hl			;a556
	add hl,hl			;a557
	ld bc,018c0h		;a558
	add hl,bc			;a55b
	ld (ix+002h),l		;a55c   ; en que casilla
	ld (ix+003h),h		;a55f   ; en que casilla, parte alta
	call azar		;a562   ; A, un numero al azar
	and 001h		;a565
	jr nz,submarino_nuevo_2		;a567   ; por que lado
	ld a,003h		;a569
	and (ix+006h)		;a56b   ; bits 4 y 5, hacia donde va; 0 y 1, cuanto vale
	or 010h		;a56e
	ld (ix+006h),a		;a570   ; bits 4 y 5, hacia donde va; 0 y 1, cuanto vale
	ld (ix+001h),0fbh		;a573   ; su columna, en casillas
	ld l,(ix+002h)		;a577   ; en que casilla
	ld h,(ix+003h)		;a57a   ; en que casilla, parte alta
	dec hl			;a57d
	dec hl			;a57e
	dec hl			;a57f
	ld (ix+002h),l		;a580   ; en que casilla
	ld (ix+003h),h		;a583   ; en que casilla, parte alta
	jr submarino_siguiente		;a586
submarino_nuevo_2:
	ld a,003h		;a588
	and (ix+006h)		;a58a   ; bits 4 y 5, hacia donde va; 0 y 1, cuanto vale
	or 020h		;a58d
	ld (ix+006h),a		;a58f   ; bits 4 y 5, hacia donde va; 0 y 1, cuanto vale
	ld (ix+001h),030h		;a592   ; su columna, en casillas
	ld l,(ix+002h)		;a596   ; en que casilla
	ld h,(ix+003h)		;a599   ; en que casilla, parte alta
	ld bc,00018h		;a59c
	add hl,bc			;a59f
	ld (ix+002h),l		;a5a0   ; en que casilla
	ld (ix+003h),h		;a5a3   ; en que casilla, parte alta
	jp submarino_siguiente		;a5a6

; ----------------------------------------------------------------------
; DATOS ret_suelto: Un RET al que no llega nadie
;   0xa5a9..0xa5aa  (1 bytes)
DATA_ret_suelto:
	defb 0c9h	; a5a9

; ======================================================================
; CODIGO 0xa5aa..0xa5ae  (4 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== EL TIEMPO Y LA MUNICION =====
; ----------------------------------------------------------------------
lo_demas:
	call lo_demas_2		;a5aa   ; el tiempo, la municion y el paracaidista
	ret			;a5ad

; ----------------------------------------------------------------------
; DATOS hueco_2: Relleno
;   0xa5ae..0xa600  (82 bytes)
DATA_hueco_2:
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; a5ae  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; a5be  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; a5ce  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; a5de  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; a5ee  ................
	defb 0ffh,000h	; a5fe

; ======================================================================
; CODIGO 0xa600..0xa6f1  (241 bytes)
; ======================================================================


lo_demas_2:
	call tiempo		;a600   ; el tiempo
	call municion		;a603   ; la municion
	call paracaidista		;a606   ; el paracaidista
	ret			;a609
tiempo:
	ld hl,0e000h		;a60a   ; la cuenta de las vueltas
	inc (hl)			;a60d   ; la cuenta de las vueltas
	ld a,(hl)			;a60e   ; la cuenta de las vueltas
	and 01fh		;a60f
	ret nz			;a611   ; cada 32 vueltas baja la barra
	ld hl,(0e0a7h)		;a612   ; por donde va la barra del tiempo
	call 0004ah		;a615   ; BIOS RDVRM - Reads the content of VRAM
	cp 027h		;a618
	jr nz,tiempo_2		;a61a
	ld a,0c8h		;a61c
	call 0004dh		;a61e   ; BIOS WRTVRM - Writes data in VRAM
	jr tiempo_4		;a621
tiempo_2:
	cp 0c8h		;a623
	jr nz,tiempo_3		;a625
	inc a			;a627
	call 0004dh		;a628   ; BIOS WRTVRM - Writes data in VRAM
	jr tiempo_4		;a62b
tiempo_3:
	dec a			;a62d
	or a			;a62e
	ld bc,00020h		;a62f   ; un renglon de la pantalla
	sbc hl,bc		;a632
	call 0004dh		;a634   ; BIOS WRTVRM - Writes data in VRAM
	ld (0e0a7h),hl		;a637   ; por donde va la barra del tiempo
tiempo_4:
	ld a,(0e000h)		;a63a   ; la cuenta de las vueltas
	or a			;a63d
	ret nz			;a63e   ; cada 256 vueltas
	ld hl,0e003h		;a63f   ; el tiempo: cuantas veces 256 vueltas quedan
	dec (hl)			;a642   ; con tres se acaba
	ret			;a643
municion:
	ld a,(0e098h)		;a644   ; lo que falta para que salga la municion
	or a			;a647
	jr z,municion_esta		;a648
	dec a			;a64a
	ld (0e098h),a		;a64b   ; lo que falta para que salga la municion
	jr municion_musica		;a64e
municion_esta:
	ld a,(0e099h)		;a650   ; si esta la municion, y cuanto hace
	cp 080h		;a653
	jr nz,municion_sale		;a655   ; espera 128 vueltas
municion_se_va:
	ld hl,(0e09ah)		;a657   ; donde esta la municion
	ld a,028h		;a65a   ; la superficie
	call 0004dh		;a65c   ; BIOS WRTVRM - Writes data in VRAM
	xor a			;a65f
	ld (0e099h),a		;a660   ; si esta la municion, y cuanto hace
	dec a			;a663
	ld (0e098h),a		;a664   ; lo que falta para que salga la municion
municion_musica:
	ld a,007h		;a667   ; que voces suenan, y cual lleva ruido
	ld e,0a8h		;a669   ; tono en las tres voces, y ruido en la C
	call 00093h		;a66b   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,(0e0a1h)		;a66e   ; la musica de la municion
	or a			;a671
	ret z			;a672
	dec a			;a673
	ld (0e0a1h),a		;a674   ; la musica de la municion
	jr nz,municion_nota		;a677
	ld a,008h		;a679   ; volumen de la voz A
	ld e,000h		;a67b
	call 00093h		;a67d   ; BIOS WRTPSG - Writes data to PSG-register
	ret			;a680
municion_nota:
	add a,a			;a681
	ld h,000h		;a682
	ld l,a			;a684
	ld bc,0a6efh		;a685
	add hl,bc			;a688
	ld a,(hl)			;a689
	ld e,a			;a68a
	xor a			;a68b   ; tono de la voz A, parte fina
	call 00093h		;a68c   ; BIOS WRTPSG - Writes data to PSG-register
	inc hl			;a68f
	ld a,(hl)			;a690
	ld e,a			;a691
	ld a,001h		;a692   ; tono de la voz A, parte gruesa
	call 00093h		;a694   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,008h		;a697   ; volumen de la voz A
	ld e,00fh		;a699
	call 00093h		;a69b   ; BIOS WRTPSG - Writes data to PSG-register
	ret			;a69e
municion_sale:
	or a			;a69f
	jr nz,municion_coge		;a6a0   ; ya esta
	inc a			;a6a2
	ld (0e099h),a		;a6a3   ; si esta la municion, y cuanto hace
	ld hl,018a0h		;a6a6   ; fila 5, columna 0
	call azar_2		;a6a9   ; A, un numero al azar
	and 001h		;a6ac
	ld a,0bbh		;a6ae
	jr z,municion_pinta		;a6b0   ; a la izquierda
	dec a			;a6b2
	ld bc,00017h		;a6b3   ; o a la derecha
	add hl,bc			;a6b6
municion_pinta:
	ld (0e09ah),hl		;a6b7   ; donde esta la municion
	call 0004dh		;a6ba   ; BIOS WRTVRM - Writes data in VRAM
	ret			;a6bd
municion_coge:
	inc a			;a6be
	ld (0e099h),a		;a6bf   ; si esta la municion, y cuanto hace
	ld a,(0e09ah)		;a6c2   ; donde esta la municion
	cp 0a0h		;a6c5
	jr z,municion_coge_izquierda		;a6c7
	ld a,(0e00dh)		;a6c9   ; el barco: donde esta, de cuatro en cuatro puntos
	cp 029h		;a6cc
	ret nz			;a6ce   ; el barco no esta en esa punta
	jr municion_cogida		;a6cf
municion_coge_izquierda:
	ld a,(0e00dh)		;a6d1   ; el barco: donde esta, de cuatro en cuatro puntos
	cp 002h		;a6d4
	ret nz			;a6d6
municion_cogida:
	ld a,014h		;a6d7   ; veinte tiros
	ld (0e09ch),a		;a6d9   ; los tiros que quedan
	ld a,002h		;a6dc
	ld hl,0195dh		;a6de   ; fila 10, columna 29
	call 0004dh		;a6e1   ; BIOS WRTVRM - Writes data in VRAM
	xor a			;a6e4
	inc hl			;a6e5
	call 0004dh		;a6e6   ; BIOS WRTVRM - Writes data in VRAM
	ld a,005h		;a6e9
	ld (0e0a1h),a		;a6eb   ; la musica de la municion
	jp municion_se_va		;a6ee

; ----------------------------------------------------------------------
; DATOS musica_municion: Cuatro tonos, de la ultima nota a la primera
;   0xa6f1..0xa6f9  (8 bytes)
DATA_musica_municion:
	defb 035h,000h,047h,000h,055h,000h,06bh,000h	; a6f1  5.G.U.k.

; ======================================================================
; CODIGO 0xa6f9..0xa828  (303 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== EL PARACAIDISTA =====
; ----------------------------------------------------------------------
paracaidista:
	ld a,(0e0a0h)		;a6f9   ; cuanto lleva en el agua
	or a			;a6fc
	jr nz,en_el_agua		;a6fd   ; esta en el agua
	ld a,(0e09eh)		;a6ff   ; el paracaidista: linea
	cp 0d1h		;a702   ; 209: fuera de la pantalla
	jr nz,baja		;a704   ; va cayendo
	ld a,(0e017h)		;a706   ; si le han dado al avion, y cuanto hace
	cp 001h		;a709
	jr z,salta		;a70b   ; al avion le acaban de dar: salta uno
	or a			;a70d
	jp nz,paracaidista_pinta		;a70e
	ld a,(0e013h)		;a711   ; el avion: columna
	cp 02ch		;a714
	jp nc,paracaidista_pinta		;a716
	call azar_2		;a719   ; A, un numero al azar
	or a			;a71c
	jp nz,paracaidista_pinta		;a71d   ; y si no, una de cada 256 veces
salta:
	ld a,008h		;a720
	ld (0e09eh),a		;a722   ; el paracaidista: linea
	ld a,00ch		;a725
	ld hl,01b06h		;a727   ; sprite 1
	call 0004dh		;a72a   ; BIOS WRTVRM - Writes data in VRAM
	ld a,(0e013h)		;a72d   ; el avion: columna
	inc a			;a730
	inc a			;a731
	add a,a			;a732
	add a,a			;a733
	ld (0e09fh),a		;a734   ; el paracaidista: columna
	ret			;a737
baja:
	ld a,(0e09eh)		;a738   ; el paracaidista: linea
	inc a			;a73b   ; un punto por vuelta
	ld (0e09eh),a		;a73c   ; el paracaidista: linea
	cp 02ah		;a73f
	jr nz,paracaidista_pinta		;a741   ; aun no ha llegado al agua
	ld a,001h		;a743
	ld (0e0a0h),a		;a745   ; cuanto lleva en el agua
	ld a,00eh		;a748
	ld hl,01b06h		;a74a   ; sprite 1
	call 0004dh		;a74d   ; BIOS WRTVRM - Writes data in VRAM
	jr paracaidista_pinta		;a750
en_el_agua:
	inc a			;a752
	ld (0e0a0h),a		;a753   ; cuanto lleva en el agua
	cp 020h		;a756
	jr nz,lo_recogen		;a758   ; aguanta 31 vueltas
	xor a			;a75a
	ld (0e0a0h),a		;a75b   ; cuanto lleva en el agua
	ld (0e0a2h),a		;a75e   ; si lo han recogido
	ld a,004h		;a761
	ld (0e0a3h),a		;a763   ; la musica del paracaidista
	ld a,0d1h		;a766   ; 209: fuera de la pantalla
	ld (0e09eh),a		;a768   ; el paracaidista: linea
	ld hl,0e008h		;a76b   ; los puntos, una cifra por byte
	ld b,003h		;a76e
	xor a			;a770
se_ahoga:		; ¿Hay puntos que quitar?
	add a,(hl)			;a771   ; los puntos, una cifra por byte
	inc hl			;a772
	djnz se_ahoga		;a773
	or a			;a775
	jr z,paracaidista_pinta		;a776   ; no
	ld hl,0e00ah		;a778   ; los puntos: las centenas
se_ahoga_cifra:
	ld a,(hl)			;a77b   ; los puntos: las centenas
	or a			;a77c
	jr nz,se_ahoga_resta		;a77d
	ld (hl),009h		;a77f   ; los puntos: las centenas
	dec hl			;a781
	jr se_ahoga_cifra		;a782
se_ahoga_resta:
	dec (hl)			;a784   ; diez puntos menos
	ld de,0189ah		;a785   ; fila 4, columna 26
	ld hl,0e008h		;a788   ; los puntos, una cifra por byte
	ld bc,00004h		;a78b
	call 0005ch		;a78e   ; BIOS LDIRVM - Block transfers to VRAM from memory
	jr paracaidista_pinta		;a791
lo_recogen:
	ld a,(0e00dh)		;a793   ; el barco: donde esta, de cuatro en cuatro puntos
	add a,a			;a796
	add a,a			;a797
	ld b,a			;a798
	ld a,(0e09fh)		;a799   ; el paracaidista: columna
	sub b			;a79c
	cp 011h		;a79d
	jr c,recogido		;a79f
	cp 0fch		;a7a1
	jr c,paracaidista_pinta		;a7a3   ; el barco no esta debajo
recogido:		; No da puntos: solo evita perder diez
	xor a			;a7a5
	ld (0e0a0h),a		;a7a6   ; cuanto lleva en el agua
	inc a			;a7a9
	ld (0e0a2h),a		;a7aa   ; si lo han recogido
	ld a,004h		;a7ad
	ld (0e0a3h),a		;a7af   ; la musica del paracaidista
	ld a,0d1h		;a7b2   ; 209: fuera de la pantalla
	ld (0e09eh),a		;a7b4   ; el paracaidista: linea
paracaidista_pinta:		; Dos dibujos que se turnan
	ld hl,01b06h		;a7b7   ; sprite 1
	call 0004ah		;a7ba   ; BIOS RDVRM - Reads the content of VRAM
	cp 00ch		;a7bd
	jr nz,paracaidista_pinta_2		;a7bf
	inc a			;a7c1
	jr paracaidista_pinta_5		;a7c2
paracaidista_pinta_2:
	cp 00dh		;a7c4
	jr nz,paracaidista_pinta_3		;a7c6
	dec a			;a7c8
	jr paracaidista_pinta_5		;a7c9
paracaidista_pinta_3:
	cp 00eh		;a7cb
	jr nz,paracaidista_pinta_4		;a7cd
	inc a			;a7cf
	jr paracaidista_pinta_5		;a7d0
paracaidista_pinta_4:
	dec a			;a7d2
paracaidista_pinta_5:
	call 0004dh		;a7d3   ; BIOS WRTVRM - Writes data in VRAM
	ld a,(0e09eh)		;a7d6   ; el paracaidista: linea
	ld hl,01b04h		;a7d9   ; sprite 1
	call 0004dh		;a7dc   ; BIOS WRTVRM - Writes data in VRAM
	ld a,(0e09fh)		;a7df   ; el paracaidista: columna
	inc hl			;a7e2
	call 0004dh		;a7e3   ; BIOS WRTVRM - Writes data in VRAM
	ld a,007h		;a7e6   ; que voces suenan, y cual lleva ruido
	ld e,0a8h		;a7e8   ; tono en las tres voces, y ruido en la C
	call 00093h		;a7ea   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,(0e0a3h)		;a7ed   ; la musica del paracaidista
	or a			;a7f0
	ret z			;a7f1
	dec a			;a7f2
	ld (0e0a3h),a		;a7f3   ; la musica del paracaidista
	jr nz,paracaidista_nota		;a7f6
	ld a,008h		;a7f8   ; volumen de la voz A
	ld e,000h		;a7fa
	call 00093h		;a7fc   ; BIOS WRTPSG - Writes data to PSG-register
	ret			;a7ff
paracaidista_nota:
	add a,a			;a800
	ld h,000h		;a801
	ld l,a			;a803
	ld bc,0a826h		;a804
	add hl,bc			;a807
	ld a,(0e0a2h)		;a808   ; si lo han recogido
	or a			;a80b
	jr z,paracaidista_nota_2		;a80c
	ld bc,00006h		;a80e   ; la otra musica
	add hl,bc			;a811
paracaidista_nota_2:
	ld a,(hl)			;a812
	ld e,a			;a813
	xor a			;a814   ; tono de la voz A, parte fina
	call 00093h		;a815   ; BIOS WRTPSG - Writes data to PSG-register
	inc hl			;a818
	ld a,(hl)			;a819
	ld e,a			;a81a
	ld a,001h		;a81b   ; tono de la voz A, parte gruesa
	call 00093h		;a81d   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,008h		;a820   ; volumen de la voz A
	ld e,00fh		;a822
	call 00093h		;a824   ; BIOS WRTPSG - Writes data to PSG-register
	ret			;a827

; ----------------------------------------------------------------------
; DATOS musica_paracaidista: Tres tonos si se pierde y tres si lo recogen, del
;   reves
;   0xa828..0xa834  (12 bytes)
DATA_musica_paracaidista:
	defb 057h,003h,03bh,002h,0ach,001h,040h,000h,050h,000h,06bh,000h	; a828  W.;...@.P.k.

; ======================================================================
; CODIGO 0xa834..0xa842  (14 bytes)
; ======================================================================


azar_2:		; Otra vez la misma rutina
	push bc			;a834
	ld a,(0e08fh)		;a835   ; el azar
	ld b,a			;a838
	add a,a			;a839
	add a,a			;a83a
	add a,b			;a83b
	inc a			;a83c
	ld (0e08fh),a		;a83d   ; el azar
	pop bc			;a840
	ret			;a841

; ----------------------------------------------------------------------
; DATOS hueco_3: Relleno
;   0xa842..0xac00  (958 bytes)
DATA_hueco_3:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a842  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a852  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a862  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a872  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a882  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a892  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a8a2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a8b2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a8c2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a8d2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a8e2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a8f2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a902  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a912  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a922  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a932  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a942  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a952  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a962  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a972  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a982  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a992  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a9a2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a9b2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a9c2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a9d2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a9e2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a9f2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aa02  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aa12  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aa22  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aa32  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aa42  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aa52  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aa62  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aa72  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aa82  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aa92  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aaa2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aab2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aac2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aad2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aae2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aaf2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ab02  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ab12  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ab22  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ab32  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ab42  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ab52  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ab62  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ab72  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ab82  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ab92  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aba2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; abb2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; abc2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; abd2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; abe2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; abf2  ..............

; ----------------------------------------------------------------------
; DATOS mar: Ocho dibujos de la superficie del agua, uno por paso
;   0xac00..0xac40  (64 bytes)
DATA_mar:
	defb 071h,071h,051h,041h,041h,051h,071h,071h,071h,051h,041h,041h,051h,071h,071h,071h	; ac00  qqQAAQqqqQAAQqqq
	defb 051h,041h,041h,051h,071h,071h,071h,071h,041h,041h,051h,071h,071h,071h,071h,051h	; ac10  QAAQqqqqAAQqqqqQ
	defb 041h,051h,071h,071h,071h,071h,051h,041h,051h,071h,071h,071h,071h,051h,041h,041h	; ac20  AQqqqqQAQqqqqQAA
	defb 071h,071h,071h,071h,051h,041h,041h,051h,071h,071h,071h,051h,041h,041h,051h,071h	; ac30  qqqqQAAQqqqQAAQq

; ----------------------------------------------------------------------
; DATOS txt_marine: MARINE
;   0xac40..0xac46  (6 bytes)
DATA_txt_marine:
	defb 016h,00ah,01bh,012h,017h,00eh	; ac40

; ----------------------------------------------------------------------
; DATOS txt_battle: BATTLE, en letras grandes: tres filas de dieciocho trozos
;   0xac46..0xac7c  (54 bytes)
DATA_txt_battle:
	defb 037h,035h,033h,037h,035h,033h,035h,03fh,035h,035h,03fh,035h,033h,030h,030h,037h	; ac46  7537535?55?53007
	defb 035h,035h,037h,035h,03dh,037h,035h,03dh,030h,03fh,030h,030h,03fh,030h,033h,030h	; ac56  5575=75=0?00?030
	defb 030h,037h,035h,035h,03bh,03ah,03eh,033h,030h,03ch,030h,03fh,030h,030h,03fh,030h	; ac66  0755;:>30<0?00?0
	defb 03bh,03ah,03ah,03bh,03ah,03ah	; ac76

; ----------------------------------------------------------------------
; DATOS txt_autor: BY K.INAKI
;   0xac7c..0xac86  (10 bytes)
DATA_txt_autor:
	defb 00bh,022h,027h,014h,024h,012h,017h,00ah,014h,012h	; ac7c  ."'.$.....

; ----------------------------------------------------------------------
; DATOS txt_copyright: (C) 1983 ASCII
;   0xac86..0xac94  (14 bytes)
DATA_txt_copyright:
	defb 025h,00ch,026h,027h,001h,009h,008h,003h,027h,00ah,01ch,00ch,012h,012h	; ac86  %.&'....'.....

; ----------------------------------------------------------------------
; DATOS txt_empieza: GAME START
;   0xac94..0xac9e  (10 bytes)
DATA_txt_empieza:
	defb 010h,00ah,016h,00eh,027h,01ch,01dh,00ah,01bh,01dh	; ac94  ....'.....

; ----------------------------------------------------------------------
; DATOS txt_preparado: READY
;   0xac9e..0xaca3  (5 bytes)
DATA_txt_preparado:
	defb 01bh,00eh,00ah,00dh,022h	; ac9e

; ----------------------------------------------------------------------
; DATOS txt_acaba: GAME OVER
;   0xaca3..0xacac  (9 bytes)
DATA_txt_acaba:
	defb 010h,00ah,016h,00eh,027h,018h,01fh,00eh,01bh	; aca3  ....'....

; ----------------------------------------------------------------------
; DATOS hueco_4: Relleno
;   0xacac..0xad00  (84 bytes)
DATA_hueco_4:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; acac  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; acbc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; accc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; acdc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; acec  ................
	defb 000h,000h,000h,000h	; acfc

; ----------------------------------------------------------------------
; DATOS pantalla: La pantalla entera: el cielo, el agua y el marcador
;   0xad00..0xb000  (768 bytes)
DATA_pantalla:
	defb 02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh	; ad00  ................
	defb 02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,027h,027h,027h,027h,027h,027h,027h,027h	; ad10  ........''''''''
	defb 02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh	; ad20  ................
	defb 02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,027h,027h,027h,027h,027h,027h,027h,027h	; ad30  ........''''''''
	defb 02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh	; ad40  ................
	defb 02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,027h,027h,01ch,00ch,018h,01bh,00eh,027h	; ad50  ........''.....'
	defb 02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh	; ad60  ................
	defb 02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,027h,027h,027h,027h,027h,027h,027h,027h	; ad70  ........''''''''
	defb 02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh	; ad80  ................
	defb 02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,027h,027h,000h,000h,000h,000h,000h,027h	; ad90  ........''.....'
	defb 028h,028h,028h,028h,028h,028h,028h,028h,028h,028h,028h,028h,028h,028h,028h,028h	; ada0  ((((((((((((((((
	defb 028h,028h,028h,028h,028h,028h,028h,028h,027h,027h,027h,027h,027h,027h,027h,027h	; adb0  ((((((((''''''''
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; adc0  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,027h,027h,027h,027h,027h,027h,027h,027h	; add0  ////////''''''''
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; ade0  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,027h,027h,027h,027h,027h,027h,027h,027h	; adf0  ////////''''''''
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; ae00  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,027h,020h,00eh,00ah,019h,018h,017h,027h	; ae10  ////////' .....'
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; ae20  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,027h,027h,027h,027h,027h,027h,027h,027h	; ae30  ////////''''''''
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; ae40  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,027h,027h,027h,027h,027h,027h,027h,027h	; ae50  ////////''''''''
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; ae60  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,027h,027h,027h,027h,027h,027h,027h,027h	; ae70  ////////''''''''
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; ae80  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,027h,027h,027h,011h,012h,010h,011h,027h	; ae90  ////////'''....'
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; aea0  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,027h,027h,027h,027h,027h,027h,027h,027h	; aeb0  ////////''''''''
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; aec0  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,027h,027h,000h,000h,000h,000h,000h,027h	; aed0  ////////''.....'
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; aee0  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,027h,027h,027h,027h,027h,027h,027h,027h	; aef0  ////////''''''''
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; af00  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,027h,00fh,012h,01bh,00eh,027h,02ah,027h	; af10  ////////'....'*'
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; af20  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,027h,00bh,018h,016h,00bh,027h,02bh,027h	; af30  ////////'....'+'
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; af40  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,027h,015h,00eh,00fh,01dh,027h,02ch,027h	; af50  ////////'....','
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; af60  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,027h,01bh,012h,010h,011h,01dh,02dh,027h	; af70  ////////'.....-'
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; af80  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,027h,027h,027h,027h,027h,027h,027h,027h	; af90  ////////''''''''
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; afa0  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,027h,027h,01ch,01dh,00ah,01bh,01dh,027h	; afb0  ////////''.....'
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; afc0  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,027h,027h,01ch,019h,00ah,00ch,00eh,027h	; afd0  ////////''.....'
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; afe0  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,027h,018h,01bh,027h,01dh,01bh,010h,027h	; aff0  ////////'..'...'

; ----------------------------------------------------------------------
; DATOS dibujos: Los 256 caracteres
;   0xb000..0xb800  (2048 bytes)
DATA_dibujos:
	defb 07ch,044h,044h,044h,044h,044h,07ch,000h,070h,010h,010h,010h,010h,010h,07ch,000h	; b000  |DDDDD|.p.....|.
	defb 07ch,004h,004h,07ch,040h,040h,07ch,000h,07ch,004h,004h,03ch,004h,004h,07ch,000h	; b010  |..|@@|.|..<..|.
	defb 048h,048h,048h,07ch,008h,008h,008h,000h,07ch,040h,040h,07ch,004h,004h,07ch,000h	; b020  HHH|....|@@|..|.
	defb 07ch,040h,040h,07ch,044h,044h,07ch,000h,07ch,004h,004h,004h,004h,004h,004h,000h	; b030  |@@|DD|.|.......
	defb 07ch,044h,044h,07ch,044h,044h,07ch,000h,07ch,044h,044h,07ch,004h,004h,07ch,000h	; b040  |DD|DD|.|DD|..|.
	defb 078h,048h,048h,07ch,044h,044h,044h,000h,078h,048h,048h,07ch,044h,044h,07ch,000h	; b050  xHH|DDD.xHH|DD|.
	defb 07ch,044h,040h,040h,040h,044h,07ch,000h,078h,044h,044h,044h,044h,044h,078h,000h	; b060  |D@@@D|.xDDDDDx.
	defb 07ch,040h,040h,078h,040h,040h,07ch,000h,07ch,040h,040h,078h,040h,040h,040h,000h	; b070  |@@x@@|.|@@x@@@.
	defb 07ch,044h,040h,040h,04ch,044h,07ch,000h,044h,044h,044h,07ch,044h,044h,044h,000h	; b080  |D@@LD|.DDD|DDD.
	defb 010h,010h,010h,010h,010h,010h,010h,000h,004h,004h,004h,004h,004h,044h,038h,000h	; b090  .............D8.
	defb 044h,044h,044h,078h,044h,044h,044h,000h,040h,040h,040h,040h,040h,040h,07ch,000h	; b0a0  DDDxDDD.@@@@@@|.
	defb 07ch,054h,054h,054h,054h,054h,054h,000h,07ch,044h,044h,044h,044h,044h,044h,000h	; b0b0  |TTTTTT.|DDDDDD.
	defb 07ch,044h,044h,044h,044h,044h,07ch,000h,07ch,044h,044h,07ch,040h,040h,040h,000h	; b0c0  |DDDDD|.|DD|@@@.
	defb 07ch,044h,044h,044h,054h,04ch,07ch,000h,07ch,044h,044h,07ch,050h,048h,044h,000h	; b0d0  |DDDTL|.|DD|PHD.
	defb 07ch,040h,040h,07ch,004h,004h,07ch,000h,07ch,010h,010h,010h,010h,010h,010h,000h	; b0e0  |@@|..|.|.......
	defb 044h,044h,044h,044h,044h,044h,07ch,000h,044h,044h,044h,044h,044h,028h,010h,000h	; b0f0  DDDDDD|.DDDDD(..
	defb 044h,054h,054h,054h,054h,054h,07ch,000h,044h,044h,044h,038h,044h,044h,044h,000h	; b100  DTTTTT|.DDD8DDD.
	defb 044h,044h,044h,07ch,010h,010h,010h,000h,07ch,004h,008h,010h,020h,040h,07ch,000h	; b110  DDD|....|... @|.
	defb 000h,000h,000h,000h,000h,030h,030h,000h,008h,010h,020h,020h,020h,010h,008h,000h	; b120  .....00...   ...
	defb 020h,010h,008h,008h,008h,010h,020h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b130   ..... .........
	defb 000h,000h,000h,000h,000h,000h,000h,0ffh,000h,000h,000h,048h,05ch,0feh,0feh,07ch	; b140  ...........H\..|
	defb 010h,038h,054h,010h,010h,010h,010h,000h,010h,010h,010h,010h,054h,038h,010h,000h	; b150  .8T.........T8..
	defb 000h,020h,040h,0feh,040h,020h,000h,000h,000h,008h,004h,0feh,004h,008h,000h,000h	; b160  . @.@ ..........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b170  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,0a0h,050h,0a0h,050h,000h,000h,000h,000h	; b180  .........P.P....
	defb 000h,000h,000h,000h,0a0h,050h,0a0h,050h,0a0h,050h,0a0h,050h,0a0h,050h,0a0h,050h	; b190  .....P.P.P.P.P.P
	defb 00ah,005h,00ah,005h,000h,000h,000h,000h,0aah,055h,0aah,055h,000h,000h,000h,000h	; b1a0  .........U.U....
	defb 00ah,005h,00ah,005h,0a0h,050h,0a0h,050h,0aah,055h,0aah,055h,0a0h,050h,0a0h,050h	; b1b0  .....P.P.U.U.P.P
	defb 000h,000h,000h,000h,00ah,005h,00ah,005h,0a0h,050h,0a0h,050h,00ah,005h,00ah,005h	; b1c0  .........P.P....
	defb 000h,000h,000h,000h,0aah,055h,0aah,055h,0a0h,050h,0a0h,050h,0aah,055h,0aah,055h	; b1d0  .....U.U.P.P.U.U
	defb 00ah,005h,00ah,005h,00ah,005h,00ah,005h,0aah,055h,0aah,055h,00ah,005h,00ah,005h	; b1e0  .........U.U....
	defb 00ah,005h,00ah,005h,0aah,055h,0aah,055h,0aah,055h,0aah,055h,0aah,055h,0aah,055h	; b1f0  .....U.U.U.U.U.U
	defb 000h,000h,000h,000h,000h,001h,003h,00bh,000h,000h,000h,000h,000h,018h,040h,05ah	; b200  ..............@Z
	defb 000h,000h,000h,000h,000h,000h,000h,000h,04bh,05fh,0ffh,0ffh,0ffh,07fh,03fh,000h	; b210  ........K_....?.
	defb 05ah,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,0a0h,0a0h,0f0h,0f0h,0f0h,0e0h,0c0h,000h	; b220  Z...............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,011h,034h,0b5h	; b230  ..............4.
	defb 000h,000h,000h,000h,000h,080h,000h,0a0h,004h,005h,00fh,00fh,00fh,007h,003h,000h	; b240  ................
	defb 0b5h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,0aah,0fah,0ffh,0ffh,0ffh,0feh,0fch,000h	; b250  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,003h	; b260  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,00fh,03fh,0ffh,0ffh,03fh,01fh,00fh	; b270  ..........?..?..
	defb 003h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,0c0h,0e0h,0f0h,0f0h,0f0h,0e0h,0c0h	; b280  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b290  ................
	defb 000h,000h,000h,000h,000h,000h,010h,030h,000h,000h,003h,00fh,00fh,003h,001h,000h	; b2a0  .......0........
	defb 000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,030h,0fch,0feh,0ffh,0ffh,0ffh,0feh,0fch	; b2b0  ........0.......
	defb 000h,000h,000h,000h,000h,000h,008h,00ch,000h,000h,000h,000h,000h,000h,000h,000h	; b2c0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,00ch,03fh,07fh,0ffh,0ffh,0ffh,07fh,03fh	; b2d0  .........?.....?
	defb 000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,0c0h,0f0h,0f0h,0c0h,080h,000h	; b2e0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,080h,0c0h	; b2f0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,003h,007h,00fh,00fh,00fh,007h,003h	; b300  ................
	defb 0c0h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,0f0h,0fch,0ffh,0ffh,0fch,0f8h,0f0h	; b310  ................
	defb 000h,000h,000h,000h,010h,014h,016h,016h,010h,030h,050h,090h,014h,014h,056h,056h	; b320  .........0P...VV
	defb 000h,000h,000h,000h,080h,080h,080h,080h,096h,0d6h,0ffh,0ffh,07fh,03fh,01fh,00fh	; b330  .............?..
	defb 056h,056h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,090h,0b0h,0f0h,0f0h,0e0h,0c0h,080h,000h	; b340  VV..............
	defb 000h,000h,000h,000h,001h,001h,001h,001h,001h,003h,005h,009h,001h,041h,065h,065h	; b350  .............Aee
	defb 000h,000h,000h,000h,048h,048h,068h,068h,009h,00dh,00fh,00fh,007h,003h,001h,000h	; b360  ....HHhh........
	defb 065h,065h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,069h,06bh,0ffh,0ffh,0feh,0fch,0f8h,0f0h	; b370  ee......ik......
	defb 080h,0c0h,0e0h,0ffh,0ffh,03fh,000h,000h,01fh,006h,0ffh,0ffh,0ffh,0ffh,0ffh,03fh	; b380  .....?.........?
	defb 0e0h,000h,0e0h,0f0h,0f0h,0f0h,0e0h,0c0h,008h,00ch,00eh,00fh,00fh,003h,000h,000h	; b390  ................
	defb 007h,000h,00fh,0ffh,0ffh,0ffh,007h,003h,0f8h,060h,0feh,0ffh,0ffh,0ffh,0feh,0fch	; b3a0  .........`......
	defb 007h,000h,007h,00fh,00fh,00fh,007h,003h,0f8h,060h,0feh,000h,000h,0ffh,0feh,0fch	; b3b0  .........`......
	defb 001h,003h,007h,000h,000h,0fch,000h,000h,01fh,006h,07fh,0ffh,0ffh,0ffh,07fh,03fh	; b3c0  ...............?
	defb 0e0h,000h,0f0h,0ffh,0ffh,0ffh,0f0h,0e0h,010h,030h,070h,0f0h,0f0h,0c0h,000h,000h	; b3d0  .........0p.....
	defb 080h,0c0h,0e0h,0f0h,0ffh,000h,00fh,000h,000h,000h,07eh,0c3h,0ffh,000h,0ffh,0ffh	; b3e0  ..........~.....
	defb 000h,000h,000h,000h,0e0h,00fh,0f0h,0e0h,008h,00ch,00eh,00fh,00fh,0f0h,000h,000h	; b3f0  ................
	defb 000h,000h,007h,00ch,0ffh,000h,0ffh,00fh,000h,000h,0e0h,030h,0feh,0ffh,0ffh,0feh	; b400  ...........0....
	defb 000h,000h,000h,000h,007h,00fh,00fh,007h,000h,000h,07eh,03ch,0ffh,0ffh,0ffh,0ffh	; b410  ..........~<....
	defb 001h,003h,007h,00fh,0ffh,0ffh,0f0h,000h,000h,000h,007h,00ch,07fh,0ffh,0ffh,07fh	; b420  ................
	defb 000h,000h,0e0h,030h,0ffh,0ffh,0ffh,0f0h,010h,030h,070h,0f0h,0f0h,0f0h,000h,000h	; b430  ...0.....0p.....
	defb 000h,000h,080h,0c0h,0ffh,0ffh,0c0h,080h,03fh,001h,00fh,0ffh,0ffh,0ffh,0ffh,00fh	; b440  ........?.......
	defb 0f0h,080h,0c0h,0e0h,0f0h,0f0h,0e0h,0c0h,000h,000h,008h,00ch,00fh,00fh,00ch,008h	; b450  ................
	defb 000h,000h,000h,00fh,0ffh,0ffh,00fh,000h,0fch,018h,0fch,0feh,0ffh,0ffh,0feh,0fch	; b460  ................
	defb 00fh,001h,003h,007h,00fh,00fh,007h,003h,0fch,080h,0f0h,0ffh,0ffh,0ffh,0ffh,0f0h	; b470  ................
	defb 000h,000h,001h,003h,0ffh,0ffh,003h,001h,03fh,018h,03fh,07fh,0ffh,0ffh,07fh,03fh	; b480  ........?.?....?
	defb 000h,000h,000h,0f0h,0ffh,0ffh,0f0h,000h,000h,000h,010h,030h,0f0h,0f0h,030h,010h	; b490  ...........0..0.
	defb 080h,0c0h,0e0h,0f0h,0ffh,0ffh,00fh,000h,000h,006h,009h,0ffh,0ffh,0ffh,0ffh,0ffh	; b4a0  ................
	defb 000h,000h,000h,0e0h,0f0h,0f0h,0f0h,0e0h,008h,00ch,00eh,00fh,00fh,00fh,000h,000h	; b4b0  ................
	defb 000h,000h,000h,00fh,0ffh,0ffh,0ffh,00fh,000h,060h,090h,0feh,0ffh,0ffh,0ffh,0feh	; b4c0  .........`......
	defb 000h,000h,000h,007h,00fh,00fh,00fh,007h,000h,060h,090h,0ffh,0ffh,0ffh,0ffh,0ffh	; b4d0  .........`......
	defb 001h,003h,007h,00fh,0ffh,0ffh,0f0h,000h,000h,006h,009h,07fh,0ffh,0ffh,0ffh,07fh	; b4e0  ................
	defb 000h,000h,000h,0f0h,0ffh,0ffh,0ffh,0f0h,010h,030h,070h,0f0h,0f0h,0f0h,000h,000h	; b4f0  .........0p.....
	defb 031h,047h,010h,0deh,008h,055h,092h,008h,0b5h,056h,088h,0d7h,02ah,05dh,0b2h,048h	; b500  1G...U...V..*].H
	defb 054h,076h,0abh,054h,08ah,057h,0a2h,054h,000h,054h,02bh,054h,08ah,011h,082h,050h	; b510  Tv.T.W.T.T+T...P
	defb 008h,054h,02bh,050h,0aeh,053h,098h,052h,048h,024h,0abh,054h,0aah,011h,0dah,042h	; b520  .T+P.S.RH$.T...B
	defb 031h,047h,010h,0deh,008h,055h,092h,008h,0b5h,056h,088h,0d7h,02ah,05dh,0b2h,048h	; b530  1G...U...V..*].H
	defb 054h,076h,0abh,054h,08ah,057h,0a2h,054h,000h,054h,02bh,054h,08ah,011h,082h,050h	; b540  Tv.T.W.T.T+T...P
	defb 008h,054h,02bh,050h,0aeh,053h,098h,052h,048h,024h,0abh,054h,0aah,011h,0dah,042h	; b550  .T+P.S.RH$.T...B
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b560  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b570  ................
	defb 00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,0fch,0fch,00ch,0fch,0fch,0c0h,0fch,0fch	; b580  ................
	defb 0fch,0fch,00ch,0fch,0fch,00ch,0fch,0fch,0cch,0cch,0cch,0fch,0fch,00ch,00ch,00ch	; b590  ................
	defb 0fch,0fch,0c0h,0fch,0fch,00ch,0fch,0fch,0fch,0fch,0c0h,0fch,0fch,0cch,0fch,0fch	; b5a0  ................
	defb 0fch,0fch,00ch,00ch,00ch,00ch,00ch,00ch,0fch,0fch,0cch,0fch,0fch,0cch,0fch,0fch	; b5b0  ................
	defb 0fch,0fch,0cch,0cch,0cch,0cch,0fch,0fch,0fch,0fch,0cch,0cch,0cch,0cch,0fch,0fch	; b5c0  ................
	defb 000h,099h,0ffh,0ffh,0ffh,07fh,03fh,0ffh,000h,099h,0ffh,0ffh,0ffh,0feh,0fch,0ffh	; b5d0  ......?.........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5e0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5f0  ................
	defb 029h,095h,05fh,03fh,0bfh,05fh,0bfh,0ffh,055h,0abh,074h,0dfh,0ffh,0ffh,0ffh,0ffh	; b600  )._?._..U.t.....
	defb 051h,0aah,0f4h,0fbh,0fch,0fah,0f5h,0ffh,054h,08ah,005h,04fh,01fh,0afh,04fh,0ffh	; b610  Q.......T..O..O.
	defb 055h,0aah,0cdh,02ah,0dfh,0ffh,0ffh,0ffh,054h,02ah,091h,02ah,0d6h,0f1h,0f4h,0ffh	; b620  U..*....T*.*....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b630  ................
	defb 000h,000h,000h,000h,07eh,07eh,07eh,000h,07eh,07eh,07eh,000h,07eh,07eh,07eh,000h	; b640  ....~~~.~~~.~~~.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b650  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b660  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b670  ................
	defb 000h,000h,000h,000h,07eh,07eh,07eh,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b680  ....~~~.........
	defb 000h,000h,000h,000h,07eh,07eh,07eh,000h,07eh,07eh,07eh,000h,07eh,07eh,07eh,000h	; b690  ....~~~.~~~.~~~.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b6a0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b6b0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b6c0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b6d0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b6e0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b6f0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b700  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b710  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b720  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b730  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b740  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b750  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b760  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b770  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b780  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b790  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b7a0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b7b0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b7c0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b7d0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b7e0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b7f0  ................

; ----------------------------------------------------------------------
; DATOS colores: Sus colores
;   0xb800..0xc000  (2048 bytes)
DATA_colores:
	defb 071h,071h,071h,051h,051h,041h,041h,001h,071h,071h,071h,051h,051h,041h,041h,001h	; b800  qqqQQAA.qqqQQAA.
	defb 071h,071h,071h,051h,051h,041h,041h,001h,071h,071h,071h,051h,051h,041h,041h,001h	; b810  qqqQQAA.qqqQQAA.
	defb 071h,071h,071h,051h,051h,041h,041h,001h,071h,071h,071h,051h,051h,041h,041h,001h	; b820  qqqQQAA.qqqQQAA.
	defb 071h,071h,071h,051h,051h,041h,041h,001h,071h,071h,071h,051h,051h,041h,041h,001h	; b830  qqqQQAA.qqqQQAA.
	defb 071h,071h,071h,051h,051h,041h,041h,001h,071h,071h,071h,051h,051h,041h,041h,001h	; b840  qqqQQAA.qqqQQAA.
	defb 071h,071h,071h,051h,051h,041h,041h,001h,071h,071h,071h,051h,051h,041h,041h,001h	; b850  qqqQQAA.qqqQQAA.
	defb 071h,071h,071h,051h,051h,041h,041h,001h,071h,071h,071h,051h,051h,041h,041h,001h	; b860  qqqQQAA.qqqQQAA.
	defb 071h,071h,071h,051h,051h,041h,041h,001h,071h,071h,071h,051h,051h,041h,041h,001h	; b870  qqqQQAA.qqqQQAA.
	defb 071h,071h,071h,051h,051h,041h,041h,001h,071h,071h,071h,051h,051h,041h,041h,001h	; b880  qqqQQAA.qqqQQAA.
	defb 071h,071h,071h,051h,051h,041h,041h,001h,071h,071h,071h,051h,051h,041h,041h,001h	; b890  qqqQQAA.qqqQQAA.
	defb 071h,071h,071h,051h,051h,041h,041h,001h,071h,071h,071h,051h,051h,041h,041h,001h	; b8a0  qqqQQAA.qqqQQAA.
	defb 071h,071h,071h,051h,051h,041h,041h,001h,071h,071h,071h,051h,051h,041h,041h,001h	; b8b0  qqqQQAA.qqqQQAA.
	defb 071h,071h,071h,051h,051h,041h,041h,001h,071h,071h,071h,051h,051h,041h,041h,001h	; b8c0  qqqQQAA.qqqQQAA.
	defb 071h,071h,071h,051h,051h,041h,041h,001h,071h,071h,071h,051h,051h,041h,041h,001h	; b8d0  qqqQQAA.qqqQQAA.
	defb 071h,071h,071h,051h,051h,041h,041h,001h,071h,071h,071h,051h,051h,041h,041h,001h	; b8e0  qqqQQAA.qqqQQAA.
	defb 071h,071h,071h,051h,051h,041h,041h,001h,071h,071h,071h,051h,051h,041h,041h,001h	; b8f0  qqqQQAA.qqqQQAA.
	defb 071h,071h,071h,051h,051h,041h,041h,001h,071h,071h,071h,051h,051h,041h,041h,001h	; b900  qqqQQAA.qqqQQAA.
	defb 071h,071h,071h,051h,051h,041h,041h,001h,071h,071h,071h,051h,051h,041h,041h,001h	; b910  qqqQQAA.qqqQQAA.
	defb 071h,071h,071h,051h,051h,041h,041h,001h,071h,071h,071h,051h,051h,041h,041h,001h	; b920  qqqQQAA.qqqQQAA.
	defb 071h,071h,071h,051h,051h,041h,041h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; b930  qqqQQAA.........
	defb 007h,007h,007h,007h,007h,007h,007h,047h,0b1h,0b1h,0b1h,041h,041h,041h,041h,041h	; b940  .......G...AAAAA
	defb 071h,071h,071h,051h,051h,041h,041h,001h,071h,071h,071h,051h,051h,041h,041h,001h	; b950  qqqQQAA.qqqQQAA.
	defb 001h,071h,071h,051h,051h,041h,001h,001h,001h,071h,071h,051h,051h,041h,001h,001h	; b960  .qqQQA...qqQQA..
	defb 007h,007h,007h,007h,007h,007h,007h,007h,004h,004h,004h,004h,004h,004h,004h,004h	; b970  ................
	defb 071h,071h,051h,041h,041h,051h,071h,071h,071h,071h,051h,041h,041h,051h,071h,071h	; b980  qqQAAQqqqqQAAQqq
	defb 071h,071h,051h,041h,041h,051h,071h,071h,071h,071h,051h,041h,041h,051h,071h,071h	; b990  qqQAAQqqqqQAAQqq
	defb 071h,071h,051h,041h,041h,051h,071h,071h,071h,071h,051h,041h,041h,051h,071h,071h	; b9a0  qqQAAQqqqqQAAQqq
	defb 071h,071h,051h,041h,041h,051h,071h,071h,071h,071h,051h,041h,041h,051h,071h,071h	; b9b0  qqQAAQqqqqQAAQqq
	defb 071h,071h,051h,041h,041h,051h,071h,071h,071h,071h,051h,041h,041h,051h,071h,071h	; b9c0  qqQAAQqqqqQAAQqq
	defb 071h,071h,051h,041h,041h,051h,071h,071h,071h,071h,051h,041h,041h,051h,071h,071h	; b9d0  qqQAAQqqqqQAAQqq
	defb 071h,071h,051h,041h,041h,051h,071h,071h,071h,071h,051h,041h,041h,051h,071h,071h	; b9e0  qqQAAQqqqqQAAQqq
	defb 071h,071h,051h,041h,041h,051h,071h,071h,071h,071h,051h,041h,041h,051h,071h,071h	; b9f0  qqQAAQqqqqQAAQqq
	defb 067h,067h,067h,067h,067h,067h,067h,067h,067h,067h,067h,067h,067h,067h,067h,067h	; ba00  gggggggggggggggg
	defb 067h,067h,067h,067h,067h,067h,067h,067h,067h,067h,067h,067h,067h,067h,067h,014h	; ba10  ggggggggggggggg.
	defb 067h,067h,067h,067h,067h,067h,067h,064h,067h,067h,067h,067h,067h,067h,067h,064h	; ba20  gggggggdgggggggd
	defb 067h,067h,067h,067h,067h,067h,067h,067h,067h,067h,067h,067h,067h,067h,067h,067h	; ba30  gggggggggggggggg
	defb 067h,067h,067h,067h,067h,067h,067h,067h,067h,067h,067h,067h,067h,067h,067h,014h	; ba40  ggggggggggggggg.
	defb 067h,067h,067h,067h,067h,067h,067h,064h,067h,067h,067h,067h,067h,067h,067h,064h	; ba50  gggggggdgggggggd
	defb 0c4h,0c4h,0c4h,0c4h,0c4h,0c4h,0c4h,0c4h,0c4h,0c4h,0c4h,0c4h,0c4h,0c4h,0c4h,0c4h	; ba60  ................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,0c4h,0c4h,0c4h,0c4h,0c4h,0c4h,0c4h,0c4h	; ba70  ................
	defb 0c4h,0c4h,0c4h,0c4h,0c4h,0c4h,0c4h,0c4h,0c4h,0c4h,0c4h,0c4h,0c4h,0c4h,0c4h,0c4h	; ba80  ................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h	; ba90  ................
	defb 004h,004h,004h,004h,004h,004h,0c4h,0c4h,0c4h,0c4h,0c4h,0c4h,0c4h,0c4h,0c4h,0c4h	; baa0  ................
	defb 0c4h,0c4h,0c4h,0c4h,0c4h,0c4h,0c4h,0c4h,0c4h,0c4h,0c4h,0c4h,0c4h,0c4h,0c4h,0c4h	; bab0  ................
	defb 0c4h,0c4h,0c4h,0c4h,0c4h,0c4h,0c4h,0c4h,004h,004h,004h,004h,004h,004h,004h,004h	; bac0  ................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,0c4h,0c4h,0c4h,0c4h,0c4h,0c4h,0c4h,0c4h	; bad0  ................
	defb 0c4h,0c4h,0c4h,0c4h,0c4h,0c4h,0c4h,0c4h,0c4h,0c4h,0c4h,0c4h,0c4h,0c4h,0c4h,0c4h	; bae0  ................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,0c4h,0c4h,0c4h,0c4h,0c4h,0c4h,0c4h,0c4h	; baf0  ................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,0c4h,0c4h,0c4h,0c4h,0c4h,0c4h,0c4h,0c4h	; bb00  ................
	defb 0c4h,0c4h,0c4h,0c4h,0c4h,0c4h,0c4h,0c4h,0c4h,0c4h,0c4h,0c4h,0c4h,0c4h,0c4h,0c4h	; bb10  ................
	defb 0c4h,004h,004h,004h,014h,014h,014h,014h,014h,014h,014h,014h,014h,014h,014h,014h	; bb20  ................
	defb 004h,004h,004h,014h,014h,014h,014h,014h,014h,014h,014h,014h,014h,014h,014h,014h	; bb30  ................
	defb 014h,014h,014h,014h,014h,014h,014h,014h,014h,014h,014h,014h,014h,014h,014h,014h	; bb40  ................
	defb 004h,004h,004h,004h,014h,014h,014h,014h,014h,014h,014h,014h,014h,014h,014h,014h	; bb50  ................
	defb 004h,004h,004h,004h,014h,014h,014h,014h,014h,014h,014h,014h,014h,014h,014h,014h	; bb60  ................
	defb 014h,014h,014h,014h,014h,014h,014h,014h,014h,014h,014h,014h,014h,014h,014h,014h	; bb70  ................
	defb 0d7h,0d7h,0d7h,0d7h,0d7h,0d7h,007h,007h,0d7h,0d7h,0d7h,0d7h,0d7h,0d7h,0d7h,0d7h	; bb80  ................
	defb 0d7h,007h,0d7h,0d7h,0d7h,0d7h,0d7h,0d7h,0d7h,0d7h,0d7h,0d7h,0d7h,0d7h,0c7h,007h	; bb90  ................
	defb 0d7h,0d7h,0d7h,0d4h,0d4h,0d7h,0d7h,0d7h,0d7h,0d7h,0d7h,0d7h,0d7h,0d7h,0d7h,0d7h	; bba0  ................
	defb 0d7h,007h,0d7h,0d7h,0d7h,0d7h,0d7h,0d7h,0d7h,0d7h,0d7h,0cdh,0cdh,0d7h,0d7h,0d7h	; bbb0  ................
	defb 0d7h,0d7h,0d7h,0cdh,0cdh,0d7h,0c7h,007h,0d7h,0d7h,0d7h,0d7h,0d7h,0d7h,0d7h,0d7h	; bbc0  ................
	defb 0d7h,0d7h,0d7h,0d7h,0d7h,0d7h,0d7h,0d7h,0d7h,0d7h,0d7h,0d7h,0d7h,0d7h,007h,007h	; bbd0  ................
	defb 067h,067h,067h,067h,067h,0d6h,067h,007h,067h,067h,067h,067h,067h,0d6h,067h,067h	; bbe0  ggggg.g.ggggg.gg
	defb 067h,067h,067h,067h,067h,076h,067h,067h,067h,067h,067h,067h,067h,076h,067h,007h	; bbf0  gggggvgggggggvg.
	defb 067h,067h,067h,067h,067h,0d6h,067h,067h,007h,007h,067h,067h,067h,067h,067h,067h	; bc00  ggggg.gg..gggggg
	defb 007h,007h,007h,007h,067h,067h,067h,067h,067h,067h,067h,076h,067h,067h,067h,067h	; bc10  ....gggggggvgggg
	defb 067h,067h,067h,067h,067h,067h,067h,007h,067h,067h,067h,067h,067h,067h,067h,067h	; bc20  ggggggg.gggggggg
	defb 067h,067h,067h,067h,067h,067h,067h,067h,067h,067h,067h,067h,067h,067h,007h,007h	; bc30  gggggggggggggg..
	defb 007h,0c7h,0c7h,0c7h,0c7h,0c7h,0c7h,0c7h,0c7h,0c7h,0c7h,0c7h,0c7h,0c7h,0c7h,0c7h	; bc40  ................
	defb 0c7h,0c7h,0c7h,0c7h,0c7h,0c7h,0c7h,0c7h,007h,007h,0c7h,0c7h,0c7h,0c7h,0c7h,0c7h	; bc50  ................
	defb 007h,007h,0c7h,0c7h,0c7h,0c7h,0c7h,0c7h,0c7h,0c7h,0c7h,0c7h,0c7h,0c7h,0c7h,0c7h	; bc60  ................
	defb 0c7h,0c7h,0c7h,0c7h,0c7h,0c7h,0c7h,0c7h,0c7h,0c7h,0c7h,0c7h,0c7h,0c7h,0c7h,0c7h	; bc70  ................
	defb 0c7h,0c7h,0c7h,0c7h,0c7h,0c7h,0c7h,0c7h,0c7h,0c7h,0c7h,0c7h,0c7h,0c7h,0c7h,0c7h	; bc80  ................
	defb 0c7h,0c7h,0c7h,0c7h,0c7h,0c7h,0c7h,0c7h,0c7h,0c7h,0c7h,0c7h,0c7h,0c7h,0c7h,0c7h	; bc90  ................
	defb 017h,017h,017h,017h,017h,017h,017h,007h,017h,017h,017h,017h,017h,017h,017h,017h	; bca0  ................
	defb 017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h	; bcb0  ................
	defb 017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h	; bcc0  ................
	defb 017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h	; bcd0  ................
	defb 017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h	; bce0  ................
	defb 017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h	; bcf0  ................
	defb 074h,074h,074h,074h,074h,074h,074h,074h,074h,074h,074h,074h,074h,074h,074h,074h	; bd00  tttttttttttttttt
	defb 074h,074h,074h,074h,074h,074h,074h,074h,074h,074h,074h,074h,074h,074h,074h,074h	; bd10  tttttttttttttttt
	defb 074h,074h,074h,074h,074h,074h,074h,074h,074h,074h,074h,074h,074h,074h,074h,074h	; bd20  tttttttttttttttt
	defb 047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h	; bd30  GGGGGGGGGGGGGGGG
	defb 047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h	; bd40  GGGGGGGGGGGGGGGG
	defb 047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h	; bd50  GGGGGGGGGGGGGGGG
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; bd60  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; bd70  ................
	defb 074h,074h,074h,074h,074h,074h,074h,074h,074h,074h,074h,074h,074h,074h,074h,074h	; bd80  tttttttttttttttt
	defb 074h,074h,074h,074h,074h,074h,074h,074h,074h,074h,074h,074h,074h,074h,074h,074h	; bd90  tttttttttttttttt
	defb 047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h	; bda0  GGGGGGGGGGGGGGGG
	defb 047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h	; bdb0  GGGGGGGGGGGGGGGG
	defb 074h,074h,074h,074h,074h,074h,074h,074h,047h,047h,047h,047h,047h,047h,047h,047h	; bdc0  ttttttttGGGGGGGG
	defb 007h,0d7h,0d7h,0d7h,0d7h,0d7h,0d7h,047h,007h,0d7h,0d7h,0d7h,0d7h,0d7h,0d7h,047h	; bdd0  .......G.......G
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; bde0  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; bdf0  ................
	defb 067h,067h,067h,067h,067h,067h,067h,047h,067h,067h,067h,067h,067h,067h,067h,047h	; be00  gggggggGgggggggG
	defb 067h,067h,067h,067h,067h,067h,067h,047h,067h,067h,067h,067h,067h,067h,067h,047h	; be10  gggggggGgggggggG
	defb 067h,067h,067h,067h,067h,067h,067h,047h,067h,067h,067h,067h,067h,067h,067h,047h	; be20  gggggggGgggggggG
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; be30  ................
	defb 001h,001h,001h,001h,0a1h,0a1h,0a1h,001h,0a1h,0a1h,0a1h,001h,0a1h,0a1h,0a1h,001h	; be40  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; be50  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; be60  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; be70  ................
	defb 001h,001h,001h,001h,081h,081h,081h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; be80  ................
	defb 001h,001h,001h,001h,0c1h,0c1h,0c1h,001h,0c1h,0c1h,0c1h,001h,0c1h,0c1h,0c1h,001h	; be90  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; bea0  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; beb0  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; bec0  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; bed0  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; bee0  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; bef0  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; bf00  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; bf10  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; bf20  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; bf30  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; bf40  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; bf50  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; bf60  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; bf70  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; bf80  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; bf90  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; bfa0  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; bfb0  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; bfc0  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; bfd0  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; bfe0  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; bff0  ................
