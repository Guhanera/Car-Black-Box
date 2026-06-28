subtitle "Microchip MPLAB XC8 C Compiler v3.10 (Free license) build 20250813170317 Og1 "

pagewidth 120

	opt flic

	processor	18F45K80
include "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc\18f45k80.cgen.inc"
getbyte	macro	val,pos
	(((val) >> (8 * pos)) and 0xff)
endm
byte0	macro	val
	(getbyte(val,0))
endm
byte1	macro	val
	(getbyte(val,1))
endm
byte2	macro	val
	(getbyte(val,2))
endm
byte3	macro	val
	(getbyte(val,3))
endm
byte4	macro	val
	(getbyte(val,4))
endm
byte5	macro	val
	(getbyte(val,5))
endm
byte6	macro	val
	(getbyte(val,6))
endm
byte7	macro	val
	(getbyte(val,7))
endm
getword	macro	val,pos
	(((val) >> (8 * pos)) and 0xffff)
endm
word0	macro	val
	(getword(val,0))
endm
word1	macro	val
	(getword(val,2))
endm
word2	macro	val
	(getword(val,4))
endm
word3	macro	val
	(getword(val,6))
endm
gettword	macro	val,pos
	(((val) >> (8 * pos)) and 0xffffff)
endm
tword0	macro	val
	(gettword(val,0))
endm
tword1	macro	val
	(gettword(val,3))
endm
tword2	macro	val
	(gettword(val,6))
endm
getdword	macro	val,pos
	(((val) >> (8 * pos)) and 0xffffffff)
endm
dword0	macro	val
	(getdword(val,0))
endm
dword1	macro	val
	(getdword(val,4))
endm
clrc   macro
	bcf	status,0
endm
setc   macro
	bsf	status,0
endm
clrz   macro
	bcf	status,2
endm
setz   macro
	bsf	status,2
endm
skipnz macro
	btfsc	status,2
endm
skipz  macro
	btfss	status,2
endm
skipnc macro
	btfsc	status,0
endm
skipc  macro
	btfss	status,0
endm
pushw macro
	movwf postinc1
endm
pushf macro arg1
	movff arg1, postinc1
endm
popw macro
	movf postdec1,f
	movf indf1,w
endm
popf macro arg1
	movf postdec1,f
	movff indf1,arg1
endm
popfc macro arg1
	movff plusw1,arg1
	decfsz fsr1,f
endm
skiprom24 macro arg1
	btfsc arg1,7
endm
	global	__ramtop
	global	__accesstop
# 54 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXERRCNT equ 0E41h ;# 
# 124 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXERRCNT equ 0E42h ;# 
# 194 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
BRGCON1 equ 0E43h ;# 
# 270 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
BRGCON2 equ 0E44h ;# 
# 355 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
BRGCON3 equ 0E45h ;# 
# 408 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFCON0 equ 0E46h ;# 
# 470 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFCON1 equ 0E47h ;# 
# 532 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF6SIDH equ 0E48h ;# 
# 652 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF6SIDL equ 0E49h ;# 
# 759 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF6EIDH equ 0E4Ah ;# 
# 879 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF6EIDL equ 0E4Bh ;# 
# 999 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF7SIDH equ 0E4Ch ;# 
# 1119 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF7SIDL equ 0E4Dh ;# 
# 1226 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF7EIDH equ 0E4Eh ;# 
# 1346 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF7EIDL equ 0E4Fh ;# 
# 1466 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF8SIDH equ 0E50h ;# 
# 1586 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF8SIDL equ 0E51h ;# 
# 1693 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF8EIDH equ 0E52h ;# 
# 1813 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF8EIDL equ 0E53h ;# 
# 1933 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF9SIDH equ 0E54h ;# 
# 2053 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF9SIDL equ 0E55h ;# 
# 2160 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF9EIDH equ 0E56h ;# 
# 2280 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF9EIDL equ 0E57h ;# 
# 2400 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF10SIDH equ 0E58h ;# 
# 2520 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF10SIDL equ 0E59h ;# 
# 2627 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF10EIDH equ 0E5Ah ;# 
# 2747 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF10EIDL equ 0E5Bh ;# 
# 2867 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF11SIDH equ 0E5Ch ;# 
# 2987 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF11SIDL equ 0E5Dh ;# 
# 3094 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF11EIDH equ 0E5Eh ;# 
# 3214 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF11EIDL equ 0E5Fh ;# 
# 3334 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF12SIDH equ 0E60h ;# 
# 3454 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF12SIDL equ 0E61h ;# 
# 3561 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF12EIDH equ 0E62h ;# 
# 3681 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF12EIDL equ 0E63h ;# 
# 3801 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF13SIDH equ 0E64h ;# 
# 3921 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF13SIDL equ 0E65h ;# 
# 4028 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF13EIDH equ 0E66h ;# 
# 4148 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF13EIDL equ 0E67h ;# 
# 4268 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF14SIDH equ 0E68h ;# 
# 4388 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF14SIDL equ 0E69h ;# 
# 4495 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF14EIDH equ 0E6Ah ;# 
# 4615 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF14EIDL equ 0E6Bh ;# 
# 4735 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF15SIDH equ 0E6Ch ;# 
# 4855 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF15SIDL equ 0E6Dh ;# 
# 4962 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF15EIDH equ 0E6Eh ;# 
# 5082 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF15EIDL equ 0E6Fh ;# 
# 5202 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SDFLC equ 0E70h ;# 
# 5254 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFBCON0 equ 0E71h ;# 
# 5338 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFBCON1 equ 0E72h ;# 
# 5422 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFBCON2 equ 0E73h ;# 
# 5506 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFBCON3 equ 0E74h ;# 
# 5590 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFBCON4 equ 0E75h ;# 
# 5674 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFBCON5 equ 0E76h ;# 
# 5758 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFBCON6 equ 0E77h ;# 
# 5842 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFBCON7 equ 0E78h ;# 
# 5926 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
MSEL0 equ 0E79h ;# 
# 6014 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
MSEL1 equ 0E7Ah ;# 
# 6102 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
MSEL2 equ 0E7Bh ;# 
# 6190 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
MSEL3 equ 0E7Ch ;# 
# 6278 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
BSEL0 equ 0E7Dh ;# 
# 6329 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
BIE0 equ 0E7Eh ;# 
# 6405 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXBIE equ 0E7Fh ;# 
# 6459 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0CON equ 0E80h ;# 
# 6721 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0SIDH equ 0E81h ;# 
# 6841 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0SIDL equ 0E82h ;# 
# 6958 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0EIDH equ 0E83h ;# 
# 7078 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0EIDL equ 0E84h ;# 
# 7198 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0DLC equ 0E85h ;# 
# 7327 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0D0 equ 0E86h ;# 
# 7397 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0D1 equ 0E87h ;# 
# 7467 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0D2 equ 0E88h ;# 
# 7537 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0D3 equ 0E89h ;# 
# 7607 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0D4 equ 0E8Ah ;# 
# 7677 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0D5 equ 0E8Bh ;# 
# 7747 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0D6 equ 0E8Ch ;# 
# 7817 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0D7 equ 0E8Dh ;# 
# 7887 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO9 equ 0E8Eh ;# 
# 7998 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO9 equ 0E8Fh ;# 
# 8090 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1CON equ 0E90h ;# 
# 8352 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1SIDH equ 0E91h ;# 
# 8472 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1SIDL equ 0E92h ;# 
# 8589 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1EIDH equ 0E93h ;# 
# 8709 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1EIDL equ 0E94h ;# 
# 8829 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1DLC equ 0E95h ;# 
# 8958 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1D0 equ 0E96h ;# 
# 9028 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1D1 equ 0E97h ;# 
# 9098 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1D2 equ 0E98h ;# 
# 9168 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1D3 equ 0E99h ;# 
# 9238 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1D4 equ 0E9Ah ;# 
# 9308 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1D5 equ 0E9Bh ;# 
# 9378 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1D6 equ 0E9Ch ;# 
# 9448 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1D7 equ 0E9Dh ;# 
# 9518 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO8 equ 0E9Eh ;# 
# 9629 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO8 equ 0E9Fh ;# 
# 9721 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2CON equ 0EA0h ;# 
# 9983 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2SIDH equ 0EA1h ;# 
# 10103 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2SIDL equ 0EA2h ;# 
# 10229 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2EIDH equ 0EA3h ;# 
# 10349 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2EIDL equ 0EA4h ;# 
# 10469 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2DLC equ 0EA5h ;# 
# 10598 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2D0 equ 0EA6h ;# 
# 10668 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2D1 equ 0EA7h ;# 
# 10738 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2D2 equ 0EA8h ;# 
# 10808 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2D3 equ 0EA9h ;# 
# 10878 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2D4 equ 0EAAh ;# 
# 10948 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2D5 equ 0EABh ;# 
# 11018 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2D6 equ 0EACh ;# 
# 11088 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2D7 equ 0EADh ;# 
# 11158 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO7 equ 0EAEh ;# 
# 11269 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO7 equ 0EAFh ;# 
# 11361 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3CON equ 0EB0h ;# 
# 11623 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3SIDH equ 0EB1h ;# 
# 11743 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3SIDL equ 0EB2h ;# 
# 11869 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3EIDH equ 0EB3h ;# 
# 11989 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3EIDL equ 0EB4h ;# 
# 12109 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3DLC equ 0EB5h ;# 
# 12238 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3D0 equ 0EB6h ;# 
# 12308 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3D1 equ 0EB7h ;# 
# 12378 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3D2 equ 0EB8h ;# 
# 12448 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3D3 equ 0EB9h ;# 
# 12518 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3D4 equ 0EBAh ;# 
# 12588 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3D5 equ 0EBBh ;# 
# 12658 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3D6 equ 0EBCh ;# 
# 12728 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3D7 equ 0EBDh ;# 
# 12798 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO6 equ 0EBEh ;# 
# 12909 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO6 equ 0EBFh ;# 
# 13001 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4CON equ 0EC0h ;# 
# 13263 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4SIDH equ 0EC1h ;# 
# 13383 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4SIDL equ 0EC2h ;# 
# 13509 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4EIDH equ 0EC3h ;# 
# 13629 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4EIDL equ 0EC4h ;# 
# 13749 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4DLC equ 0EC5h ;# 
# 13878 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4D0 equ 0EC6h ;# 
# 13948 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4D1 equ 0EC7h ;# 
# 14018 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4D2 equ 0EC8h ;# 
# 14088 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4D3 equ 0EC9h ;# 
# 14158 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4D4 equ 0ECAh ;# 
# 14228 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4D5 equ 0ECBh ;# 
# 14298 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4D6 equ 0ECCh ;# 
# 14368 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4D7 equ 0ECDh ;# 
# 14438 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO5 equ 0ECEh ;# 
# 14549 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO5 equ 0ECFh ;# 
# 14641 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5CON equ 0ED0h ;# 
# 14903 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5SIDH equ 0ED1h ;# 
# 15023 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5SIDL equ 0ED2h ;# 
# 15149 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5EIDH equ 0ED3h ;# 
# 15269 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5EIDL equ 0ED4h ;# 
# 15389 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5DLC equ 0ED5h ;# 
# 15518 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5D0 equ 0ED6h ;# 
# 15588 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5D1 equ 0ED7h ;# 
# 15658 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5D2 equ 0ED8h ;# 
# 15728 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5D3 equ 0ED9h ;# 
# 15798 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5D4 equ 0EDAh ;# 
# 15868 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5D5 equ 0EDBh ;# 
# 15938 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5D6 equ 0EDCh ;# 
# 16008 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5D7 equ 0EDDh ;# 
# 16078 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO4 equ 0EDEh ;# 
# 16189 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO4 equ 0EDFh ;# 
# 16281 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF0SIDH equ 0EE0h ;# 
# 16401 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF0SIDL equ 0EE1h ;# 
# 16508 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF0EIDH equ 0EE2h ;# 
# 16628 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF0EIDL equ 0EE3h ;# 
# 16748 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF1SIDH equ 0EE4h ;# 
# 16868 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF1SIDL equ 0EE5h ;# 
# 16975 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF1EIDH equ 0EE6h ;# 
# 17095 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF1EIDL equ 0EE7h ;# 
# 17215 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF2SIDH equ 0EE8h ;# 
# 17335 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF2SIDL equ 0EE9h ;# 
# 17442 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF2EIDH equ 0EEAh ;# 
# 17562 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF2EIDL equ 0EEBh ;# 
# 17682 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF3SIDH equ 0EECh ;# 
# 17802 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF3SIDL equ 0EEDh ;# 
# 17909 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF3EIDH equ 0EEEh ;# 
# 18029 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF3EIDL equ 0EEFh ;# 
# 18149 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF4SIDH equ 0EF0h ;# 
# 18269 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF4SIDL equ 0EF1h ;# 
# 18376 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF4EIDH equ 0EF2h ;# 
# 18496 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF4EIDL equ 0EF3h ;# 
# 18616 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF5SIDH equ 0EF4h ;# 
# 18736 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF5SIDL equ 0EF5h ;# 
# 18843 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF5EIDH equ 0EF6h ;# 
# 18963 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF5EIDL equ 0EF7h ;# 
# 19083 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXM0SIDH equ 0EF8h ;# 
# 19203 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXM0SIDL equ 0EF9h ;# 
# 19310 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXM0EIDH equ 0EFAh ;# 
# 19430 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXM0EIDL equ 0EFBh ;# 
# 19550 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXM1SIDH equ 0EFCh ;# 
# 19670 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXM1SIDL equ 0EFDh ;# 
# 19777 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXM1EIDH equ 0EFEh ;# 
# 19897 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXM1EIDL equ 0EFFh ;# 
# 20017 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2CON equ 0F00h ;# 
# 20127 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2SIDH equ 0F01h ;# 
# 20247 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2SIDL equ 0F02h ;# 
# 20359 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2EIDH equ 0F03h ;# 
# 20479 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2EIDL equ 0F04h ;# 
# 20599 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2DLC equ 0F05h ;# 
# 20685 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2D0 equ 0F06h ;# 
# 20755 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2D1 equ 0F07h ;# 
# 20825 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2D2 equ 0F08h ;# 
# 20895 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2D3 equ 0F09h ;# 
# 20965 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2D4 equ 0F0Ah ;# 
# 21035 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2D5 equ 0F0Bh ;# 
# 21105 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2D6 equ 0F0Ch ;# 
# 21175 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2D7 equ 0F0Dh ;# 
# 21245 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO3 equ 0F0Eh ;# 
# 21356 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO3 equ 0F0Fh ;# 
# 21448 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1CON equ 0F10h ;# 
# 21558 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1SIDH equ 0F11h ;# 
# 21678 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1SIDL equ 0F12h ;# 
# 21790 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1EIDH equ 0F13h ;# 
# 21910 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1EIDL equ 0F14h ;# 
# 22030 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1DLC equ 0F15h ;# 
# 22116 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1D0 equ 0F16h ;# 
# 22186 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1D1 equ 0F17h ;# 
# 22256 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1D2 equ 0F18h ;# 
# 22326 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1D3 equ 0F19h ;# 
# 22396 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1D4 equ 0F1Ah ;# 
# 22466 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1D5 equ 0F1Bh ;# 
# 22536 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1D6 equ 0F1Ch ;# 
# 22606 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1D7 equ 0F1Dh ;# 
# 22676 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO2 equ 0F1Eh ;# 
# 22787 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO2 equ 0F1Fh ;# 
# 22879 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0CON equ 0F20h ;# 
# 22989 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0SIDH equ 0F21h ;# 
# 23109 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0SIDL equ 0F22h ;# 
# 23221 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0EIDH equ 0F23h ;# 
# 23341 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0EIDL equ 0F24h ;# 
# 23461 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0DLC equ 0F25h ;# 
# 23547 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0D0 equ 0F26h ;# 
# 23617 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0D1 equ 0F27h ;# 
# 23687 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0D2 equ 0F28h ;# 
# 23757 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0D3 equ 0F29h ;# 
# 23827 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0D4 equ 0F2Ah ;# 
# 23897 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0D5 equ 0F2Bh ;# 
# 23967 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0D6 equ 0F2Ch ;# 
# 24037 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0D7 equ 0F2Dh ;# 
# 24107 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO1 equ 0F2Eh ;# 
# 24218 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO1 equ 0F2Fh ;# 
# 24310 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1CON equ 0F30h ;# 
# 24470 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1SIDH equ 0F31h ;# 
# 24590 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1SIDL equ 0F32h ;# 
# 24707 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1EIDH equ 0F33h ;# 
# 24827 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1EIDL equ 0F34h ;# 
# 24947 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1DLC equ 0F35h ;# 
# 25061 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1D0 equ 0F36h ;# 
# 25131 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1D1 equ 0F37h ;# 
# 25201 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1D2 equ 0F38h ;# 
# 25271 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1D3 equ 0F39h ;# 
# 25341 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1D4 equ 0F3Ah ;# 
# 25411 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1D5 equ 0F3Bh ;# 
# 25481 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1D6 equ 0F3Ch ;# 
# 25551 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1D7 equ 0F3Dh ;# 
# 25621 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO0 equ 0F3Eh ;# 
# 25732 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO0 equ 0F3Fh ;# 
# 25824 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PSPCON equ 0F46h ;# 
# 25863 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCP5CON equ 0F47h ;# 
# 25942 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR5 equ 0F48h ;# 
# 25949 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR5L equ 0F48h ;# 
# 25969 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR5H equ 0F49h ;# 
# 25989 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCP4CON equ 0F4Ah ;# 
# 26068 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR4 equ 0F4Bh ;# 
# 26075 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR4L equ 0F4Bh ;# 
# 26095 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR4H equ 0F4Ch ;# 
# 26115 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCP3CON equ 0F4Dh ;# 
# 26194 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR3 equ 0F4Eh ;# 
# 26201 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR3L equ 0F4Eh ;# 
# 26221 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR3H equ 0F4Fh ;# 
# 26241 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCP2CON equ 0F50h ;# 
# 26246 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ECCP2CON equ 0F50h ;# 
# 26397 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR2 equ 0F51h ;# 
# 26404 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR2L equ 0F51h ;# 
# 26424 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR2H equ 0F52h ;# 
# 26444 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CTMUICON equ 0F53h ;# 
# 26520 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CTMUCONL equ 0F54h ;# 
# 26598 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CTMUCONH equ 0F55h ;# 
# 26655 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PADCFG1 equ 0F56h ;# 
# 26696 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PMD2 equ 0F57h ;# 
# 26728 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PMD1 equ 0F58h ;# 
# 26798 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PMD0 equ 0F59h ;# 
# 26875 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
IOCB equ 0F5Ah ;# 
# 26914 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
WPUB equ 0F5Bh ;# 
# 26976 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ANCON1 equ 0F5Ch ;# 
# 27076 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ANCON0 equ 0F5Dh ;# 
# 27188 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CM2CON equ 0F5Eh ;# 
# 27193 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CM2CON1 equ 0F5Eh ;# 
# 27440 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CM1CON equ 0F5Fh ;# 
# 27445 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CM1CON1 equ 0F5Fh ;# 
# 27720 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0CON equ 0F60h ;# 
# 27904 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0SIDH equ 0F61h ;# 
# 28024 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0SIDL equ 0F62h ;# 
# 28141 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0EIDH equ 0F63h ;# 
# 28261 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0EIDL equ 0F64h ;# 
# 28381 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0DLC equ 0F65h ;# 
# 28495 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0D0 equ 0F66h ;# 
# 28565 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0D1 equ 0F67h ;# 
# 28635 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0D2 equ 0F68h ;# 
# 28705 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0D3 equ 0F69h ;# 
# 28775 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0D4 equ 0F6Ah ;# 
# 28845 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0D5 equ 0F6Bh ;# 
# 28915 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0D6 equ 0F6Ch ;# 
# 28985 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0D7 equ 0F6Dh ;# 
# 29055 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT equ 0F6Eh ;# 
# 29166 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON equ 0F6Fh ;# 
# 29258 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CIOCON equ 0F70h ;# 
# 29303 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
COMSTAT equ 0F71h ;# 
# 29398 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ECANCON equ 0F72h ;# 
# 29475 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
EEDATA equ 0F73h ;# 
# 29495 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
EEADR equ 0F74h ;# 
# 29515 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
EEADRH equ 0F75h ;# 
# 29535 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIE5 equ 0F76h ;# 
# 29618 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIR5 equ 0F77h ;# 
# 29701 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
IPR5 equ 0F78h ;# 
# 29811 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXREG2 equ 0F79h ;# 
# 29831 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RCREG2 equ 0F7Ah ;# 
# 29851 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SPBRG2 equ 0F7Bh ;# 
# 29871 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SPBRGH2 equ 0F7Ch ;# 
# 29891 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SPBRGH1 equ 0F7Dh ;# 
# 29911 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
EECON2 equ 0F7Eh ;# 
# 29931 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
EECON1 equ 0F7Fh ;# 
# 29997 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PORTA equ 0F80h ;# 
# 30076 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PORTB equ 0F81h ;# 
# 30147 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PORTC equ 0F82h ;# 
# 30233 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PORTD equ 0F83h ;# 
# 30304 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PORTE equ 0F84h ;# 
# 30403 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR4 equ 0F87h ;# 
# 30423 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
T4CON equ 0F88h ;# 
# 30494 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
LATA equ 0F89h ;# 
# 30596 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
LATB equ 0F8Ah ;# 
# 30708 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
LATC equ 0F8Bh ;# 
# 30820 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
LATD equ 0F8Ch ;# 
# 30932 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
LATE equ 0F8Dh ;# 
# 30984 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SLRCON equ 0F90h ;# 
# 31028 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ODCON equ 0F91h ;# 
# 31090 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TRISA equ 0F92h ;# 
# 31147 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TRISB equ 0F93h ;# 
# 31209 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TRISC equ 0F94h ;# 
# 31271 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TRISD equ 0F95h ;# 
# 31333 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TRISE equ 0F96h ;# 
# 31365 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPTMRS equ 0F99h ;# 
# 31409 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
REFOCON equ 0F9Ah ;# 
# 31474 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
OSCTUNE equ 0F9Bh ;# 
# 31544 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PSTR1CON equ 0F9Ch ;# 
# 31610 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIE1 equ 0F9Dh ;# 
# 31687 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIR1 equ 0F9Eh ;# 
# 31764 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
IPR1 equ 0F9Fh ;# 
# 31841 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIE2 equ 0FA0h ;# 
# 31895 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIR2 equ 0FA1h ;# 
# 31949 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
IPR2 equ 0FA2h ;# 
# 32003 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIE3 equ 0FA3h ;# 
# 32091 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIR3 equ 0FA4h ;# 
# 32152 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
IPR3 equ 0FA5h ;# 
# 32213 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RCSTA2 equ 0FA6h ;# 
# 32349 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
BAUDCON1 equ 0FA7h ;# 
# 32505 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
HLVDCON equ 0FA8h ;# 
# 32575 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PR4 equ 0FA9h ;# 
# 32595 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
T1GCON equ 0FAAh ;# 
# 32699 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RCSTA1 equ 0FABh ;# 
# 32704 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RCSTA equ 0FABh ;# 
# 33037 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXSTA1 equ 0FACh ;# 
# 33042 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXSTA equ 0FACh ;# 
# 33325 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXREG1 equ 0FADh ;# 
# 33330 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXREG equ 0FADh ;# 
# 33363 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RCREG1 equ 0FAEh ;# 
# 33368 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RCREG equ 0FAEh ;# 
# 33401 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SPBRG1 equ 0FAFh ;# 
# 33406 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SPBRG equ 0FAFh ;# 
# 33439 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
T3GCON equ 0FB0h ;# 
# 33543 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
T3CON equ 0FB1h ;# 
# 33654 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR3 equ 0FB2h ;# 
# 33661 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR3L equ 0FB2h ;# 
# 33681 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR3H equ 0FB3h ;# 
# 33701 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CMSTAT equ 0FB4h ;# 
# 33706 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CMSTATUS equ 0FB4h ;# 
# 33783 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CVRCON equ 0FB5h ;# 
# 33868 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIE4 equ 0FB6h ;# 
# 33925 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIR4 equ 0FB7h ;# 
# 33982 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
IPR4 equ 0FB8h ;# 
# 34047 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
BAUDCON2 equ 0FB9h ;# 
# 34179 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXSTA2 equ 0FBAh ;# 
# 34306 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCP1CON equ 0FBBh ;# 
# 34311 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ECCP1CON equ 0FBBh ;# 
# 34498 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR1 equ 0FBCh ;# 
# 34505 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR1L equ 0FBCh ;# 
# 34525 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR1H equ 0FBDh ;# 
# 34545 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ECCP1DEL equ 0FBEh ;# 
# 34550 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PWM1CON equ 0FBEh ;# 
# 34683 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ECCP1AS equ 0FBFh ;# 
# 34765 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ADCON2 equ 0FC0h ;# 
# 34836 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ADCON1 equ 0FC1h ;# 
# 34940 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ADCON0 equ 0FC2h ;# 
# 35065 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ADRES equ 0FC3h ;# 
# 35072 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ADRESL equ 0FC3h ;# 
# 35092 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ADRESH equ 0FC4h ;# 
# 35112 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SSPCON2 equ 0FC5h ;# 
# 35207 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SSPCON1 equ 0FC6h ;# 
# 35277 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SSPSTAT equ 0FC7h ;# 
# 35509 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SSPADD equ 0FC8h ;# 
# 35579 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SSPBUF equ 0FC9h ;# 
# 35599 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
T2CON equ 0FCAh ;# 
# 35670 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PR2 equ 0FCBh ;# 
# 35675 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
MEMCON equ 0FCBh ;# 
# 35796 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR2 equ 0FCCh ;# 
# 35816 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
T1CON equ 0FCDh ;# 
# 35918 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR1 equ 0FCEh ;# 
# 35925 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR1L equ 0FCEh ;# 
# 35945 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR1H equ 0FCFh ;# 
# 35965 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RCON equ 0FD0h ;# 
# 36118 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
WDTCON equ 0FD1h ;# 
# 36178 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
OSCCON2 equ 0FD2h ;# 
# 36250 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
OSCCON equ 0FD3h ;# 
# 36327 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
T0CON equ 0FD5h ;# 
# 36397 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR0 equ 0FD6h ;# 
# 36404 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR0L equ 0FD6h ;# 
# 36424 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR0H equ 0FD7h ;# 
# 36444 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
STATUS equ 0FD8h ;# 
# 36515 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
FSR2 equ 0FD9h ;# 
# 36522 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
FSR2L equ 0FD9h ;# 
# 36542 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
FSR2H equ 0FDAh ;# 
# 36562 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PLUSW2 equ 0FDBh ;# 
# 36582 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PREINC2 equ 0FDCh ;# 
# 36602 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
POSTDEC2 equ 0FDDh ;# 
# 36622 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
POSTINC2 equ 0FDEh ;# 
# 36642 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
INDF2 equ 0FDFh ;# 
# 36662 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
BSR equ 0FE0h ;# 
# 36682 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
FSR1 equ 0FE1h ;# 
# 36689 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
FSR1L equ 0FE1h ;# 
# 36709 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
FSR1H equ 0FE2h ;# 
# 36729 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PLUSW1 equ 0FE3h ;# 
# 36749 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PREINC1 equ 0FE4h ;# 
# 36769 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
POSTDEC1 equ 0FE5h ;# 
# 36789 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
POSTINC1 equ 0FE6h ;# 
# 36809 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
INDF1 equ 0FE7h ;# 
# 36829 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
WREG equ 0FE8h ;# 
# 36849 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
FSR0 equ 0FE9h ;# 
# 36856 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
FSR0L equ 0FE9h ;# 
# 36876 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
FSR0H equ 0FEAh ;# 
# 36896 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PLUSW0 equ 0FEBh ;# 
# 36916 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PREINC0 equ 0FECh ;# 
# 36936 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
POSTDEC0 equ 0FEDh ;# 
# 36956 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
POSTINC0 equ 0FEEh ;# 
# 36976 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
INDF0 equ 0FEFh ;# 
# 36996 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
INTCON3 equ 0FF0h ;# 
# 37108 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
INTCON2 equ 0FF1h ;# 
# 37201 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
INTCON equ 0FF2h ;# 
# 37206 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
INTCON1 equ 0FF2h ;# 
# 37433 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PROD equ 0FF3h ;# 
# 37440 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PRODL equ 0FF3h ;# 
# 37460 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PRODH equ 0FF4h ;# 
# 37480 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TABLAT equ 0FF5h ;# 
# 37502 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TBLPTR equ 0FF6h ;# 
# 37509 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TBLPTRL equ 0FF6h ;# 
# 37529 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TBLPTRH equ 0FF7h ;# 
# 37549 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TBLPTRU equ 0FF8h ;# 
# 37571 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PCLAT equ 0FF9h ;# 
# 37578 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PC equ 0FF9h ;# 
# 37585 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PCL equ 0FF9h ;# 
# 37605 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PCLATH equ 0FFAh ;# 
# 37625 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PCLATU equ 0FFBh ;# 
# 37645 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
STKPTR equ 0FFCh ;# 
# 37719 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TOS equ 0FFDh ;# 
# 37726 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TOSL equ 0FFDh ;# 
# 37746 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TOSH equ 0FFEh ;# 
# 37766 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TOSU equ 0FFFh ;# 
# 54 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXERRCNT equ 0E41h ;# 
# 124 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXERRCNT equ 0E42h ;# 
# 194 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
BRGCON1 equ 0E43h ;# 
# 270 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
BRGCON2 equ 0E44h ;# 
# 355 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
BRGCON3 equ 0E45h ;# 
# 408 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFCON0 equ 0E46h ;# 
# 470 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFCON1 equ 0E47h ;# 
# 532 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF6SIDH equ 0E48h ;# 
# 652 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF6SIDL equ 0E49h ;# 
# 759 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF6EIDH equ 0E4Ah ;# 
# 879 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF6EIDL equ 0E4Bh ;# 
# 999 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF7SIDH equ 0E4Ch ;# 
# 1119 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF7SIDL equ 0E4Dh ;# 
# 1226 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF7EIDH equ 0E4Eh ;# 
# 1346 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF7EIDL equ 0E4Fh ;# 
# 1466 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF8SIDH equ 0E50h ;# 
# 1586 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF8SIDL equ 0E51h ;# 
# 1693 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF8EIDH equ 0E52h ;# 
# 1813 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF8EIDL equ 0E53h ;# 
# 1933 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF9SIDH equ 0E54h ;# 
# 2053 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF9SIDL equ 0E55h ;# 
# 2160 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF9EIDH equ 0E56h ;# 
# 2280 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF9EIDL equ 0E57h ;# 
# 2400 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF10SIDH equ 0E58h ;# 
# 2520 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF10SIDL equ 0E59h ;# 
# 2627 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF10EIDH equ 0E5Ah ;# 
# 2747 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF10EIDL equ 0E5Bh ;# 
# 2867 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF11SIDH equ 0E5Ch ;# 
# 2987 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF11SIDL equ 0E5Dh ;# 
# 3094 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF11EIDH equ 0E5Eh ;# 
# 3214 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF11EIDL equ 0E5Fh ;# 
# 3334 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF12SIDH equ 0E60h ;# 
# 3454 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF12SIDL equ 0E61h ;# 
# 3561 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF12EIDH equ 0E62h ;# 
# 3681 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF12EIDL equ 0E63h ;# 
# 3801 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF13SIDH equ 0E64h ;# 
# 3921 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF13SIDL equ 0E65h ;# 
# 4028 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF13EIDH equ 0E66h ;# 
# 4148 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF13EIDL equ 0E67h ;# 
# 4268 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF14SIDH equ 0E68h ;# 
# 4388 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF14SIDL equ 0E69h ;# 
# 4495 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF14EIDH equ 0E6Ah ;# 
# 4615 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF14EIDL equ 0E6Bh ;# 
# 4735 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF15SIDH equ 0E6Ch ;# 
# 4855 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF15SIDL equ 0E6Dh ;# 
# 4962 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF15EIDH equ 0E6Eh ;# 
# 5082 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF15EIDL equ 0E6Fh ;# 
# 5202 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SDFLC equ 0E70h ;# 
# 5254 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFBCON0 equ 0E71h ;# 
# 5338 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFBCON1 equ 0E72h ;# 
# 5422 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFBCON2 equ 0E73h ;# 
# 5506 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFBCON3 equ 0E74h ;# 
# 5590 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFBCON4 equ 0E75h ;# 
# 5674 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFBCON5 equ 0E76h ;# 
# 5758 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFBCON6 equ 0E77h ;# 
# 5842 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFBCON7 equ 0E78h ;# 
# 5926 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
MSEL0 equ 0E79h ;# 
# 6014 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
MSEL1 equ 0E7Ah ;# 
# 6102 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
MSEL2 equ 0E7Bh ;# 
# 6190 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
MSEL3 equ 0E7Ch ;# 
# 6278 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
BSEL0 equ 0E7Dh ;# 
# 6329 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
BIE0 equ 0E7Eh ;# 
# 6405 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXBIE equ 0E7Fh ;# 
# 6459 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0CON equ 0E80h ;# 
# 6721 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0SIDH equ 0E81h ;# 
# 6841 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0SIDL equ 0E82h ;# 
# 6958 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0EIDH equ 0E83h ;# 
# 7078 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0EIDL equ 0E84h ;# 
# 7198 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0DLC equ 0E85h ;# 
# 7327 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0D0 equ 0E86h ;# 
# 7397 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0D1 equ 0E87h ;# 
# 7467 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0D2 equ 0E88h ;# 
# 7537 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0D3 equ 0E89h ;# 
# 7607 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0D4 equ 0E8Ah ;# 
# 7677 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0D5 equ 0E8Bh ;# 
# 7747 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0D6 equ 0E8Ch ;# 
# 7817 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0D7 equ 0E8Dh ;# 
# 7887 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO9 equ 0E8Eh ;# 
# 7998 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO9 equ 0E8Fh ;# 
# 8090 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1CON equ 0E90h ;# 
# 8352 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1SIDH equ 0E91h ;# 
# 8472 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1SIDL equ 0E92h ;# 
# 8589 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1EIDH equ 0E93h ;# 
# 8709 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1EIDL equ 0E94h ;# 
# 8829 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1DLC equ 0E95h ;# 
# 8958 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1D0 equ 0E96h ;# 
# 9028 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1D1 equ 0E97h ;# 
# 9098 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1D2 equ 0E98h ;# 
# 9168 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1D3 equ 0E99h ;# 
# 9238 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1D4 equ 0E9Ah ;# 
# 9308 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1D5 equ 0E9Bh ;# 
# 9378 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1D6 equ 0E9Ch ;# 
# 9448 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1D7 equ 0E9Dh ;# 
# 9518 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO8 equ 0E9Eh ;# 
# 9629 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO8 equ 0E9Fh ;# 
# 9721 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2CON equ 0EA0h ;# 
# 9983 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2SIDH equ 0EA1h ;# 
# 10103 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2SIDL equ 0EA2h ;# 
# 10229 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2EIDH equ 0EA3h ;# 
# 10349 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2EIDL equ 0EA4h ;# 
# 10469 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2DLC equ 0EA5h ;# 
# 10598 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2D0 equ 0EA6h ;# 
# 10668 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2D1 equ 0EA7h ;# 
# 10738 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2D2 equ 0EA8h ;# 
# 10808 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2D3 equ 0EA9h ;# 
# 10878 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2D4 equ 0EAAh ;# 
# 10948 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2D5 equ 0EABh ;# 
# 11018 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2D6 equ 0EACh ;# 
# 11088 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2D7 equ 0EADh ;# 
# 11158 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO7 equ 0EAEh ;# 
# 11269 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO7 equ 0EAFh ;# 
# 11361 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3CON equ 0EB0h ;# 
# 11623 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3SIDH equ 0EB1h ;# 
# 11743 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3SIDL equ 0EB2h ;# 
# 11869 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3EIDH equ 0EB3h ;# 
# 11989 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3EIDL equ 0EB4h ;# 
# 12109 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3DLC equ 0EB5h ;# 
# 12238 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3D0 equ 0EB6h ;# 
# 12308 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3D1 equ 0EB7h ;# 
# 12378 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3D2 equ 0EB8h ;# 
# 12448 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3D3 equ 0EB9h ;# 
# 12518 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3D4 equ 0EBAh ;# 
# 12588 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3D5 equ 0EBBh ;# 
# 12658 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3D6 equ 0EBCh ;# 
# 12728 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3D7 equ 0EBDh ;# 
# 12798 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO6 equ 0EBEh ;# 
# 12909 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO6 equ 0EBFh ;# 
# 13001 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4CON equ 0EC0h ;# 
# 13263 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4SIDH equ 0EC1h ;# 
# 13383 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4SIDL equ 0EC2h ;# 
# 13509 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4EIDH equ 0EC3h ;# 
# 13629 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4EIDL equ 0EC4h ;# 
# 13749 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4DLC equ 0EC5h ;# 
# 13878 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4D0 equ 0EC6h ;# 
# 13948 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4D1 equ 0EC7h ;# 
# 14018 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4D2 equ 0EC8h ;# 
# 14088 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4D3 equ 0EC9h ;# 
# 14158 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4D4 equ 0ECAh ;# 
# 14228 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4D5 equ 0ECBh ;# 
# 14298 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4D6 equ 0ECCh ;# 
# 14368 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4D7 equ 0ECDh ;# 
# 14438 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO5 equ 0ECEh ;# 
# 14549 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO5 equ 0ECFh ;# 
# 14641 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5CON equ 0ED0h ;# 
# 14903 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5SIDH equ 0ED1h ;# 
# 15023 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5SIDL equ 0ED2h ;# 
# 15149 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5EIDH equ 0ED3h ;# 
# 15269 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5EIDL equ 0ED4h ;# 
# 15389 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5DLC equ 0ED5h ;# 
# 15518 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5D0 equ 0ED6h ;# 
# 15588 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5D1 equ 0ED7h ;# 
# 15658 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5D2 equ 0ED8h ;# 
# 15728 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5D3 equ 0ED9h ;# 
# 15798 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5D4 equ 0EDAh ;# 
# 15868 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5D5 equ 0EDBh ;# 
# 15938 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5D6 equ 0EDCh ;# 
# 16008 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5D7 equ 0EDDh ;# 
# 16078 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO4 equ 0EDEh ;# 
# 16189 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO4 equ 0EDFh ;# 
# 16281 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF0SIDH equ 0EE0h ;# 
# 16401 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF0SIDL equ 0EE1h ;# 
# 16508 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF0EIDH equ 0EE2h ;# 
# 16628 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF0EIDL equ 0EE3h ;# 
# 16748 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF1SIDH equ 0EE4h ;# 
# 16868 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF1SIDL equ 0EE5h ;# 
# 16975 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF1EIDH equ 0EE6h ;# 
# 17095 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF1EIDL equ 0EE7h ;# 
# 17215 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF2SIDH equ 0EE8h ;# 
# 17335 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF2SIDL equ 0EE9h ;# 
# 17442 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF2EIDH equ 0EEAh ;# 
# 17562 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF2EIDL equ 0EEBh ;# 
# 17682 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF3SIDH equ 0EECh ;# 
# 17802 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF3SIDL equ 0EEDh ;# 
# 17909 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF3EIDH equ 0EEEh ;# 
# 18029 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF3EIDL equ 0EEFh ;# 
# 18149 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF4SIDH equ 0EF0h ;# 
# 18269 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF4SIDL equ 0EF1h ;# 
# 18376 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF4EIDH equ 0EF2h ;# 
# 18496 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF4EIDL equ 0EF3h ;# 
# 18616 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF5SIDH equ 0EF4h ;# 
# 18736 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF5SIDL equ 0EF5h ;# 
# 18843 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF5EIDH equ 0EF6h ;# 
# 18963 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF5EIDL equ 0EF7h ;# 
# 19083 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXM0SIDH equ 0EF8h ;# 
# 19203 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXM0SIDL equ 0EF9h ;# 
# 19310 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXM0EIDH equ 0EFAh ;# 
# 19430 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXM0EIDL equ 0EFBh ;# 
# 19550 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXM1SIDH equ 0EFCh ;# 
# 19670 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXM1SIDL equ 0EFDh ;# 
# 19777 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXM1EIDH equ 0EFEh ;# 
# 19897 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXM1EIDL equ 0EFFh ;# 
# 20017 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2CON equ 0F00h ;# 
# 20127 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2SIDH equ 0F01h ;# 
# 20247 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2SIDL equ 0F02h ;# 
# 20359 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2EIDH equ 0F03h ;# 
# 20479 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2EIDL equ 0F04h ;# 
# 20599 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2DLC equ 0F05h ;# 
# 20685 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2D0 equ 0F06h ;# 
# 20755 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2D1 equ 0F07h ;# 
# 20825 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2D2 equ 0F08h ;# 
# 20895 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2D3 equ 0F09h ;# 
# 20965 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2D4 equ 0F0Ah ;# 
# 21035 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2D5 equ 0F0Bh ;# 
# 21105 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2D6 equ 0F0Ch ;# 
# 21175 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2D7 equ 0F0Dh ;# 
# 21245 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO3 equ 0F0Eh ;# 
# 21356 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO3 equ 0F0Fh ;# 
# 21448 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1CON equ 0F10h ;# 
# 21558 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1SIDH equ 0F11h ;# 
# 21678 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1SIDL equ 0F12h ;# 
# 21790 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1EIDH equ 0F13h ;# 
# 21910 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1EIDL equ 0F14h ;# 
# 22030 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1DLC equ 0F15h ;# 
# 22116 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1D0 equ 0F16h ;# 
# 22186 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1D1 equ 0F17h ;# 
# 22256 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1D2 equ 0F18h ;# 
# 22326 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1D3 equ 0F19h ;# 
# 22396 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1D4 equ 0F1Ah ;# 
# 22466 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1D5 equ 0F1Bh ;# 
# 22536 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1D6 equ 0F1Ch ;# 
# 22606 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1D7 equ 0F1Dh ;# 
# 22676 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO2 equ 0F1Eh ;# 
# 22787 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO2 equ 0F1Fh ;# 
# 22879 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0CON equ 0F20h ;# 
# 22989 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0SIDH equ 0F21h ;# 
# 23109 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0SIDL equ 0F22h ;# 
# 23221 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0EIDH equ 0F23h ;# 
# 23341 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0EIDL equ 0F24h ;# 
# 23461 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0DLC equ 0F25h ;# 
# 23547 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0D0 equ 0F26h ;# 
# 23617 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0D1 equ 0F27h ;# 
# 23687 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0D2 equ 0F28h ;# 
# 23757 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0D3 equ 0F29h ;# 
# 23827 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0D4 equ 0F2Ah ;# 
# 23897 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0D5 equ 0F2Bh ;# 
# 23967 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0D6 equ 0F2Ch ;# 
# 24037 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0D7 equ 0F2Dh ;# 
# 24107 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO1 equ 0F2Eh ;# 
# 24218 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO1 equ 0F2Fh ;# 
# 24310 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1CON equ 0F30h ;# 
# 24470 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1SIDH equ 0F31h ;# 
# 24590 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1SIDL equ 0F32h ;# 
# 24707 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1EIDH equ 0F33h ;# 
# 24827 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1EIDL equ 0F34h ;# 
# 24947 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1DLC equ 0F35h ;# 
# 25061 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1D0 equ 0F36h ;# 
# 25131 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1D1 equ 0F37h ;# 
# 25201 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1D2 equ 0F38h ;# 
# 25271 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1D3 equ 0F39h ;# 
# 25341 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1D4 equ 0F3Ah ;# 
# 25411 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1D5 equ 0F3Bh ;# 
# 25481 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1D6 equ 0F3Ch ;# 
# 25551 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1D7 equ 0F3Dh ;# 
# 25621 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO0 equ 0F3Eh ;# 
# 25732 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO0 equ 0F3Fh ;# 
# 25824 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PSPCON equ 0F46h ;# 
# 25863 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCP5CON equ 0F47h ;# 
# 25942 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR5 equ 0F48h ;# 
# 25949 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR5L equ 0F48h ;# 
# 25969 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR5H equ 0F49h ;# 
# 25989 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCP4CON equ 0F4Ah ;# 
# 26068 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR4 equ 0F4Bh ;# 
# 26075 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR4L equ 0F4Bh ;# 
# 26095 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR4H equ 0F4Ch ;# 
# 26115 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCP3CON equ 0F4Dh ;# 
# 26194 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR3 equ 0F4Eh ;# 
# 26201 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR3L equ 0F4Eh ;# 
# 26221 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR3H equ 0F4Fh ;# 
# 26241 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCP2CON equ 0F50h ;# 
# 26246 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ECCP2CON equ 0F50h ;# 
# 26397 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR2 equ 0F51h ;# 
# 26404 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR2L equ 0F51h ;# 
# 26424 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR2H equ 0F52h ;# 
# 26444 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CTMUICON equ 0F53h ;# 
# 26520 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CTMUCONL equ 0F54h ;# 
# 26598 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CTMUCONH equ 0F55h ;# 
# 26655 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PADCFG1 equ 0F56h ;# 
# 26696 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PMD2 equ 0F57h ;# 
# 26728 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PMD1 equ 0F58h ;# 
# 26798 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PMD0 equ 0F59h ;# 
# 26875 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
IOCB equ 0F5Ah ;# 
# 26914 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
WPUB equ 0F5Bh ;# 
# 26976 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ANCON1 equ 0F5Ch ;# 
# 27076 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ANCON0 equ 0F5Dh ;# 
# 27188 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CM2CON equ 0F5Eh ;# 
# 27193 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CM2CON1 equ 0F5Eh ;# 
# 27440 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CM1CON equ 0F5Fh ;# 
# 27445 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CM1CON1 equ 0F5Fh ;# 
# 27720 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0CON equ 0F60h ;# 
# 27904 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0SIDH equ 0F61h ;# 
# 28024 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0SIDL equ 0F62h ;# 
# 28141 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0EIDH equ 0F63h ;# 
# 28261 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0EIDL equ 0F64h ;# 
# 28381 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0DLC equ 0F65h ;# 
# 28495 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0D0 equ 0F66h ;# 
# 28565 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0D1 equ 0F67h ;# 
# 28635 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0D2 equ 0F68h ;# 
# 28705 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0D3 equ 0F69h ;# 
# 28775 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0D4 equ 0F6Ah ;# 
# 28845 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0D5 equ 0F6Bh ;# 
# 28915 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0D6 equ 0F6Ch ;# 
# 28985 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0D7 equ 0F6Dh ;# 
# 29055 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT equ 0F6Eh ;# 
# 29166 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON equ 0F6Fh ;# 
# 29258 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CIOCON equ 0F70h ;# 
# 29303 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
COMSTAT equ 0F71h ;# 
# 29398 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ECANCON equ 0F72h ;# 
# 29475 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
EEDATA equ 0F73h ;# 
# 29495 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
EEADR equ 0F74h ;# 
# 29515 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
EEADRH equ 0F75h ;# 
# 29535 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIE5 equ 0F76h ;# 
# 29618 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIR5 equ 0F77h ;# 
# 29701 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
IPR5 equ 0F78h ;# 
# 29811 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXREG2 equ 0F79h ;# 
# 29831 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RCREG2 equ 0F7Ah ;# 
# 29851 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SPBRG2 equ 0F7Bh ;# 
# 29871 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SPBRGH2 equ 0F7Ch ;# 
# 29891 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SPBRGH1 equ 0F7Dh ;# 
# 29911 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
EECON2 equ 0F7Eh ;# 
# 29931 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
EECON1 equ 0F7Fh ;# 
# 29997 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PORTA equ 0F80h ;# 
# 30076 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PORTB equ 0F81h ;# 
# 30147 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PORTC equ 0F82h ;# 
# 30233 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PORTD equ 0F83h ;# 
# 30304 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PORTE equ 0F84h ;# 
# 30403 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR4 equ 0F87h ;# 
# 30423 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
T4CON equ 0F88h ;# 
# 30494 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
LATA equ 0F89h ;# 
# 30596 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
LATB equ 0F8Ah ;# 
# 30708 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
LATC equ 0F8Bh ;# 
# 30820 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
LATD equ 0F8Ch ;# 
# 30932 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
LATE equ 0F8Dh ;# 
# 30984 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SLRCON equ 0F90h ;# 
# 31028 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ODCON equ 0F91h ;# 
# 31090 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TRISA equ 0F92h ;# 
# 31147 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TRISB equ 0F93h ;# 
# 31209 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TRISC equ 0F94h ;# 
# 31271 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TRISD equ 0F95h ;# 
# 31333 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TRISE equ 0F96h ;# 
# 31365 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPTMRS equ 0F99h ;# 
# 31409 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
REFOCON equ 0F9Ah ;# 
# 31474 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
OSCTUNE equ 0F9Bh ;# 
# 31544 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PSTR1CON equ 0F9Ch ;# 
# 31610 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIE1 equ 0F9Dh ;# 
# 31687 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIR1 equ 0F9Eh ;# 
# 31764 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
IPR1 equ 0F9Fh ;# 
# 31841 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIE2 equ 0FA0h ;# 
# 31895 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIR2 equ 0FA1h ;# 
# 31949 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
IPR2 equ 0FA2h ;# 
# 32003 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIE3 equ 0FA3h ;# 
# 32091 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIR3 equ 0FA4h ;# 
# 32152 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
IPR3 equ 0FA5h ;# 
# 32213 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RCSTA2 equ 0FA6h ;# 
# 32349 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
BAUDCON1 equ 0FA7h ;# 
# 32505 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
HLVDCON equ 0FA8h ;# 
# 32575 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PR4 equ 0FA9h ;# 
# 32595 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
T1GCON equ 0FAAh ;# 
# 32699 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RCSTA1 equ 0FABh ;# 
# 32704 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RCSTA equ 0FABh ;# 
# 33037 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXSTA1 equ 0FACh ;# 
# 33042 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXSTA equ 0FACh ;# 
# 33325 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXREG1 equ 0FADh ;# 
# 33330 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXREG equ 0FADh ;# 
# 33363 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RCREG1 equ 0FAEh ;# 
# 33368 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RCREG equ 0FAEh ;# 
# 33401 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SPBRG1 equ 0FAFh ;# 
# 33406 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SPBRG equ 0FAFh ;# 
# 33439 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
T3GCON equ 0FB0h ;# 
# 33543 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
T3CON equ 0FB1h ;# 
# 33654 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR3 equ 0FB2h ;# 
# 33661 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR3L equ 0FB2h ;# 
# 33681 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR3H equ 0FB3h ;# 
# 33701 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CMSTAT equ 0FB4h ;# 
# 33706 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CMSTATUS equ 0FB4h ;# 
# 33783 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CVRCON equ 0FB5h ;# 
# 33868 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIE4 equ 0FB6h ;# 
# 33925 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIR4 equ 0FB7h ;# 
# 33982 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
IPR4 equ 0FB8h ;# 
# 34047 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
BAUDCON2 equ 0FB9h ;# 
# 34179 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXSTA2 equ 0FBAh ;# 
# 34306 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCP1CON equ 0FBBh ;# 
# 34311 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ECCP1CON equ 0FBBh ;# 
# 34498 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR1 equ 0FBCh ;# 
# 34505 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR1L equ 0FBCh ;# 
# 34525 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR1H equ 0FBDh ;# 
# 34545 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ECCP1DEL equ 0FBEh ;# 
# 34550 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PWM1CON equ 0FBEh ;# 
# 34683 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ECCP1AS equ 0FBFh ;# 
# 34765 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ADCON2 equ 0FC0h ;# 
# 34836 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ADCON1 equ 0FC1h ;# 
# 34940 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ADCON0 equ 0FC2h ;# 
# 35065 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ADRES equ 0FC3h ;# 
# 35072 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ADRESL equ 0FC3h ;# 
# 35092 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ADRESH equ 0FC4h ;# 
# 35112 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SSPCON2 equ 0FC5h ;# 
# 35207 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SSPCON1 equ 0FC6h ;# 
# 35277 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SSPSTAT equ 0FC7h ;# 
# 35509 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SSPADD equ 0FC8h ;# 
# 35579 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SSPBUF equ 0FC9h ;# 
# 35599 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
T2CON equ 0FCAh ;# 
# 35670 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PR2 equ 0FCBh ;# 
# 35675 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
MEMCON equ 0FCBh ;# 
# 35796 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR2 equ 0FCCh ;# 
# 35816 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
T1CON equ 0FCDh ;# 
# 35918 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR1 equ 0FCEh ;# 
# 35925 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR1L equ 0FCEh ;# 
# 35945 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR1H equ 0FCFh ;# 
# 35965 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RCON equ 0FD0h ;# 
# 36118 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
WDTCON equ 0FD1h ;# 
# 36178 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
OSCCON2 equ 0FD2h ;# 
# 36250 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
OSCCON equ 0FD3h ;# 
# 36327 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
T0CON equ 0FD5h ;# 
# 36397 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR0 equ 0FD6h ;# 
# 36404 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR0L equ 0FD6h ;# 
# 36424 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR0H equ 0FD7h ;# 
# 36444 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
STATUS equ 0FD8h ;# 
# 36515 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
FSR2 equ 0FD9h ;# 
# 36522 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
FSR2L equ 0FD9h ;# 
# 36542 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
FSR2H equ 0FDAh ;# 
# 36562 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PLUSW2 equ 0FDBh ;# 
# 36582 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PREINC2 equ 0FDCh ;# 
# 36602 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
POSTDEC2 equ 0FDDh ;# 
# 36622 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
POSTINC2 equ 0FDEh ;# 
# 36642 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
INDF2 equ 0FDFh ;# 
# 36662 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
BSR equ 0FE0h ;# 
# 36682 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
FSR1 equ 0FE1h ;# 
# 36689 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
FSR1L equ 0FE1h ;# 
# 36709 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
FSR1H equ 0FE2h ;# 
# 36729 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PLUSW1 equ 0FE3h ;# 
# 36749 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PREINC1 equ 0FE4h ;# 
# 36769 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
POSTDEC1 equ 0FE5h ;# 
# 36789 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
POSTINC1 equ 0FE6h ;# 
# 36809 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
INDF1 equ 0FE7h ;# 
# 36829 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
WREG equ 0FE8h ;# 
# 36849 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
FSR0 equ 0FE9h ;# 
# 36856 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
FSR0L equ 0FE9h ;# 
# 36876 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
FSR0H equ 0FEAh ;# 
# 36896 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PLUSW0 equ 0FEBh ;# 
# 36916 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PREINC0 equ 0FECh ;# 
# 36936 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
POSTDEC0 equ 0FEDh ;# 
# 36956 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
POSTINC0 equ 0FEEh ;# 
# 36976 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
INDF0 equ 0FEFh ;# 
# 36996 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
INTCON3 equ 0FF0h ;# 
# 37108 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
INTCON2 equ 0FF1h ;# 
# 37201 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
INTCON equ 0FF2h ;# 
# 37206 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
INTCON1 equ 0FF2h ;# 
# 37433 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PROD equ 0FF3h ;# 
# 37440 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PRODL equ 0FF3h ;# 
# 37460 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PRODH equ 0FF4h ;# 
# 37480 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TABLAT equ 0FF5h ;# 
# 37502 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TBLPTR equ 0FF6h ;# 
# 37509 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TBLPTRL equ 0FF6h ;# 
# 37529 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TBLPTRH equ 0FF7h ;# 
# 37549 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TBLPTRU equ 0FF8h ;# 
# 37571 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PCLAT equ 0FF9h ;# 
# 37578 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PC equ 0FF9h ;# 
# 37585 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PCL equ 0FF9h ;# 
# 37605 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PCLATH equ 0FFAh ;# 
# 37625 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PCLATU equ 0FFBh ;# 
# 37645 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
STKPTR equ 0FFCh ;# 
# 37719 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TOS equ 0FFDh ;# 
# 37726 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TOSL equ 0FFDh ;# 
# 37746 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TOSH equ 0FFEh ;# 
# 37766 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TOSU equ 0FFFh ;# 
# 54 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXERRCNT equ 0E41h ;# 
# 124 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXERRCNT equ 0E42h ;# 
# 194 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
BRGCON1 equ 0E43h ;# 
# 270 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
BRGCON2 equ 0E44h ;# 
# 355 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
BRGCON3 equ 0E45h ;# 
# 408 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFCON0 equ 0E46h ;# 
# 470 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFCON1 equ 0E47h ;# 
# 532 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF6SIDH equ 0E48h ;# 
# 652 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF6SIDL equ 0E49h ;# 
# 759 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF6EIDH equ 0E4Ah ;# 
# 879 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF6EIDL equ 0E4Bh ;# 
# 999 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF7SIDH equ 0E4Ch ;# 
# 1119 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF7SIDL equ 0E4Dh ;# 
# 1226 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF7EIDH equ 0E4Eh ;# 
# 1346 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF7EIDL equ 0E4Fh ;# 
# 1466 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF8SIDH equ 0E50h ;# 
# 1586 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF8SIDL equ 0E51h ;# 
# 1693 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF8EIDH equ 0E52h ;# 
# 1813 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF8EIDL equ 0E53h ;# 
# 1933 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF9SIDH equ 0E54h ;# 
# 2053 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF9SIDL equ 0E55h ;# 
# 2160 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF9EIDH equ 0E56h ;# 
# 2280 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF9EIDL equ 0E57h ;# 
# 2400 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF10SIDH equ 0E58h ;# 
# 2520 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF10SIDL equ 0E59h ;# 
# 2627 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF10EIDH equ 0E5Ah ;# 
# 2747 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF10EIDL equ 0E5Bh ;# 
# 2867 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF11SIDH equ 0E5Ch ;# 
# 2987 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF11SIDL equ 0E5Dh ;# 
# 3094 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF11EIDH equ 0E5Eh ;# 
# 3214 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF11EIDL equ 0E5Fh ;# 
# 3334 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF12SIDH equ 0E60h ;# 
# 3454 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF12SIDL equ 0E61h ;# 
# 3561 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF12EIDH equ 0E62h ;# 
# 3681 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF12EIDL equ 0E63h ;# 
# 3801 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF13SIDH equ 0E64h ;# 
# 3921 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF13SIDL equ 0E65h ;# 
# 4028 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF13EIDH equ 0E66h ;# 
# 4148 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF13EIDL equ 0E67h ;# 
# 4268 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF14SIDH equ 0E68h ;# 
# 4388 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF14SIDL equ 0E69h ;# 
# 4495 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF14EIDH equ 0E6Ah ;# 
# 4615 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF14EIDL equ 0E6Bh ;# 
# 4735 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF15SIDH equ 0E6Ch ;# 
# 4855 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF15SIDL equ 0E6Dh ;# 
# 4962 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF15EIDH equ 0E6Eh ;# 
# 5082 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF15EIDL equ 0E6Fh ;# 
# 5202 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SDFLC equ 0E70h ;# 
# 5254 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFBCON0 equ 0E71h ;# 
# 5338 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFBCON1 equ 0E72h ;# 
# 5422 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFBCON2 equ 0E73h ;# 
# 5506 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFBCON3 equ 0E74h ;# 
# 5590 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFBCON4 equ 0E75h ;# 
# 5674 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFBCON5 equ 0E76h ;# 
# 5758 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFBCON6 equ 0E77h ;# 
# 5842 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFBCON7 equ 0E78h ;# 
# 5926 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
MSEL0 equ 0E79h ;# 
# 6014 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
MSEL1 equ 0E7Ah ;# 
# 6102 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
MSEL2 equ 0E7Bh ;# 
# 6190 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
MSEL3 equ 0E7Ch ;# 
# 6278 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
BSEL0 equ 0E7Dh ;# 
# 6329 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
BIE0 equ 0E7Eh ;# 
# 6405 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXBIE equ 0E7Fh ;# 
# 6459 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0CON equ 0E80h ;# 
# 6721 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0SIDH equ 0E81h ;# 
# 6841 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0SIDL equ 0E82h ;# 
# 6958 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0EIDH equ 0E83h ;# 
# 7078 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0EIDL equ 0E84h ;# 
# 7198 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0DLC equ 0E85h ;# 
# 7327 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0D0 equ 0E86h ;# 
# 7397 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0D1 equ 0E87h ;# 
# 7467 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0D2 equ 0E88h ;# 
# 7537 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0D3 equ 0E89h ;# 
# 7607 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0D4 equ 0E8Ah ;# 
# 7677 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0D5 equ 0E8Bh ;# 
# 7747 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0D6 equ 0E8Ch ;# 
# 7817 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0D7 equ 0E8Dh ;# 
# 7887 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO9 equ 0E8Eh ;# 
# 7998 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO9 equ 0E8Fh ;# 
# 8090 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1CON equ 0E90h ;# 
# 8352 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1SIDH equ 0E91h ;# 
# 8472 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1SIDL equ 0E92h ;# 
# 8589 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1EIDH equ 0E93h ;# 
# 8709 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1EIDL equ 0E94h ;# 
# 8829 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1DLC equ 0E95h ;# 
# 8958 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1D0 equ 0E96h ;# 
# 9028 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1D1 equ 0E97h ;# 
# 9098 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1D2 equ 0E98h ;# 
# 9168 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1D3 equ 0E99h ;# 
# 9238 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1D4 equ 0E9Ah ;# 
# 9308 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1D5 equ 0E9Bh ;# 
# 9378 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1D6 equ 0E9Ch ;# 
# 9448 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1D7 equ 0E9Dh ;# 
# 9518 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO8 equ 0E9Eh ;# 
# 9629 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO8 equ 0E9Fh ;# 
# 9721 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2CON equ 0EA0h ;# 
# 9983 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2SIDH equ 0EA1h ;# 
# 10103 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2SIDL equ 0EA2h ;# 
# 10229 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2EIDH equ 0EA3h ;# 
# 10349 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2EIDL equ 0EA4h ;# 
# 10469 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2DLC equ 0EA5h ;# 
# 10598 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2D0 equ 0EA6h ;# 
# 10668 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2D1 equ 0EA7h ;# 
# 10738 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2D2 equ 0EA8h ;# 
# 10808 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2D3 equ 0EA9h ;# 
# 10878 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2D4 equ 0EAAh ;# 
# 10948 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2D5 equ 0EABh ;# 
# 11018 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2D6 equ 0EACh ;# 
# 11088 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2D7 equ 0EADh ;# 
# 11158 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO7 equ 0EAEh ;# 
# 11269 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO7 equ 0EAFh ;# 
# 11361 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3CON equ 0EB0h ;# 
# 11623 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3SIDH equ 0EB1h ;# 
# 11743 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3SIDL equ 0EB2h ;# 
# 11869 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3EIDH equ 0EB3h ;# 
# 11989 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3EIDL equ 0EB4h ;# 
# 12109 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3DLC equ 0EB5h ;# 
# 12238 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3D0 equ 0EB6h ;# 
# 12308 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3D1 equ 0EB7h ;# 
# 12378 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3D2 equ 0EB8h ;# 
# 12448 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3D3 equ 0EB9h ;# 
# 12518 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3D4 equ 0EBAh ;# 
# 12588 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3D5 equ 0EBBh ;# 
# 12658 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3D6 equ 0EBCh ;# 
# 12728 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3D7 equ 0EBDh ;# 
# 12798 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO6 equ 0EBEh ;# 
# 12909 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO6 equ 0EBFh ;# 
# 13001 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4CON equ 0EC0h ;# 
# 13263 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4SIDH equ 0EC1h ;# 
# 13383 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4SIDL equ 0EC2h ;# 
# 13509 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4EIDH equ 0EC3h ;# 
# 13629 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4EIDL equ 0EC4h ;# 
# 13749 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4DLC equ 0EC5h ;# 
# 13878 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4D0 equ 0EC6h ;# 
# 13948 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4D1 equ 0EC7h ;# 
# 14018 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4D2 equ 0EC8h ;# 
# 14088 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4D3 equ 0EC9h ;# 
# 14158 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4D4 equ 0ECAh ;# 
# 14228 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4D5 equ 0ECBh ;# 
# 14298 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4D6 equ 0ECCh ;# 
# 14368 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4D7 equ 0ECDh ;# 
# 14438 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO5 equ 0ECEh ;# 
# 14549 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO5 equ 0ECFh ;# 
# 14641 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5CON equ 0ED0h ;# 
# 14903 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5SIDH equ 0ED1h ;# 
# 15023 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5SIDL equ 0ED2h ;# 
# 15149 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5EIDH equ 0ED3h ;# 
# 15269 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5EIDL equ 0ED4h ;# 
# 15389 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5DLC equ 0ED5h ;# 
# 15518 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5D0 equ 0ED6h ;# 
# 15588 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5D1 equ 0ED7h ;# 
# 15658 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5D2 equ 0ED8h ;# 
# 15728 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5D3 equ 0ED9h ;# 
# 15798 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5D4 equ 0EDAh ;# 
# 15868 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5D5 equ 0EDBh ;# 
# 15938 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5D6 equ 0EDCh ;# 
# 16008 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5D7 equ 0EDDh ;# 
# 16078 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO4 equ 0EDEh ;# 
# 16189 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO4 equ 0EDFh ;# 
# 16281 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF0SIDH equ 0EE0h ;# 
# 16401 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF0SIDL equ 0EE1h ;# 
# 16508 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF0EIDH equ 0EE2h ;# 
# 16628 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF0EIDL equ 0EE3h ;# 
# 16748 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF1SIDH equ 0EE4h ;# 
# 16868 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF1SIDL equ 0EE5h ;# 
# 16975 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF1EIDH equ 0EE6h ;# 
# 17095 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF1EIDL equ 0EE7h ;# 
# 17215 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF2SIDH equ 0EE8h ;# 
# 17335 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF2SIDL equ 0EE9h ;# 
# 17442 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF2EIDH equ 0EEAh ;# 
# 17562 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF2EIDL equ 0EEBh ;# 
# 17682 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF3SIDH equ 0EECh ;# 
# 17802 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF3SIDL equ 0EEDh ;# 
# 17909 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF3EIDH equ 0EEEh ;# 
# 18029 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF3EIDL equ 0EEFh ;# 
# 18149 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF4SIDH equ 0EF0h ;# 
# 18269 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF4SIDL equ 0EF1h ;# 
# 18376 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF4EIDH equ 0EF2h ;# 
# 18496 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF4EIDL equ 0EF3h ;# 
# 18616 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF5SIDH equ 0EF4h ;# 
# 18736 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF5SIDL equ 0EF5h ;# 
# 18843 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF5EIDH equ 0EF6h ;# 
# 18963 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF5EIDL equ 0EF7h ;# 
# 19083 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXM0SIDH equ 0EF8h ;# 
# 19203 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXM0SIDL equ 0EF9h ;# 
# 19310 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXM0EIDH equ 0EFAh ;# 
# 19430 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXM0EIDL equ 0EFBh ;# 
# 19550 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXM1SIDH equ 0EFCh ;# 
# 19670 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXM1SIDL equ 0EFDh ;# 
# 19777 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXM1EIDH equ 0EFEh ;# 
# 19897 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXM1EIDL equ 0EFFh ;# 
# 20017 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2CON equ 0F00h ;# 
# 20127 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2SIDH equ 0F01h ;# 
# 20247 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2SIDL equ 0F02h ;# 
# 20359 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2EIDH equ 0F03h ;# 
# 20479 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2EIDL equ 0F04h ;# 
# 20599 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2DLC equ 0F05h ;# 
# 20685 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2D0 equ 0F06h ;# 
# 20755 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2D1 equ 0F07h ;# 
# 20825 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2D2 equ 0F08h ;# 
# 20895 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2D3 equ 0F09h ;# 
# 20965 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2D4 equ 0F0Ah ;# 
# 21035 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2D5 equ 0F0Bh ;# 
# 21105 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2D6 equ 0F0Ch ;# 
# 21175 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2D7 equ 0F0Dh ;# 
# 21245 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO3 equ 0F0Eh ;# 
# 21356 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO3 equ 0F0Fh ;# 
# 21448 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1CON equ 0F10h ;# 
# 21558 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1SIDH equ 0F11h ;# 
# 21678 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1SIDL equ 0F12h ;# 
# 21790 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1EIDH equ 0F13h ;# 
# 21910 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1EIDL equ 0F14h ;# 
# 22030 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1DLC equ 0F15h ;# 
# 22116 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1D0 equ 0F16h ;# 
# 22186 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1D1 equ 0F17h ;# 
# 22256 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1D2 equ 0F18h ;# 
# 22326 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1D3 equ 0F19h ;# 
# 22396 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1D4 equ 0F1Ah ;# 
# 22466 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1D5 equ 0F1Bh ;# 
# 22536 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1D6 equ 0F1Ch ;# 
# 22606 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1D7 equ 0F1Dh ;# 
# 22676 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO2 equ 0F1Eh ;# 
# 22787 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO2 equ 0F1Fh ;# 
# 22879 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0CON equ 0F20h ;# 
# 22989 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0SIDH equ 0F21h ;# 
# 23109 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0SIDL equ 0F22h ;# 
# 23221 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0EIDH equ 0F23h ;# 
# 23341 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0EIDL equ 0F24h ;# 
# 23461 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0DLC equ 0F25h ;# 
# 23547 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0D0 equ 0F26h ;# 
# 23617 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0D1 equ 0F27h ;# 
# 23687 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0D2 equ 0F28h ;# 
# 23757 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0D3 equ 0F29h ;# 
# 23827 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0D4 equ 0F2Ah ;# 
# 23897 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0D5 equ 0F2Bh ;# 
# 23967 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0D6 equ 0F2Ch ;# 
# 24037 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0D7 equ 0F2Dh ;# 
# 24107 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO1 equ 0F2Eh ;# 
# 24218 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO1 equ 0F2Fh ;# 
# 24310 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1CON equ 0F30h ;# 
# 24470 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1SIDH equ 0F31h ;# 
# 24590 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1SIDL equ 0F32h ;# 
# 24707 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1EIDH equ 0F33h ;# 
# 24827 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1EIDL equ 0F34h ;# 
# 24947 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1DLC equ 0F35h ;# 
# 25061 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1D0 equ 0F36h ;# 
# 25131 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1D1 equ 0F37h ;# 
# 25201 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1D2 equ 0F38h ;# 
# 25271 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1D3 equ 0F39h ;# 
# 25341 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1D4 equ 0F3Ah ;# 
# 25411 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1D5 equ 0F3Bh ;# 
# 25481 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1D6 equ 0F3Ch ;# 
# 25551 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1D7 equ 0F3Dh ;# 
# 25621 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO0 equ 0F3Eh ;# 
# 25732 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO0 equ 0F3Fh ;# 
# 25824 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PSPCON equ 0F46h ;# 
# 25863 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCP5CON equ 0F47h ;# 
# 25942 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR5 equ 0F48h ;# 
# 25949 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR5L equ 0F48h ;# 
# 25969 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR5H equ 0F49h ;# 
# 25989 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCP4CON equ 0F4Ah ;# 
# 26068 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR4 equ 0F4Bh ;# 
# 26075 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR4L equ 0F4Bh ;# 
# 26095 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR4H equ 0F4Ch ;# 
# 26115 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCP3CON equ 0F4Dh ;# 
# 26194 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR3 equ 0F4Eh ;# 
# 26201 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR3L equ 0F4Eh ;# 
# 26221 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR3H equ 0F4Fh ;# 
# 26241 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCP2CON equ 0F50h ;# 
# 26246 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ECCP2CON equ 0F50h ;# 
# 26397 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR2 equ 0F51h ;# 
# 26404 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR2L equ 0F51h ;# 
# 26424 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR2H equ 0F52h ;# 
# 26444 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CTMUICON equ 0F53h ;# 
# 26520 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CTMUCONL equ 0F54h ;# 
# 26598 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CTMUCONH equ 0F55h ;# 
# 26655 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PADCFG1 equ 0F56h ;# 
# 26696 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PMD2 equ 0F57h ;# 
# 26728 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PMD1 equ 0F58h ;# 
# 26798 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PMD0 equ 0F59h ;# 
# 26875 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
IOCB equ 0F5Ah ;# 
# 26914 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
WPUB equ 0F5Bh ;# 
# 26976 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ANCON1 equ 0F5Ch ;# 
# 27076 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ANCON0 equ 0F5Dh ;# 
# 27188 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CM2CON equ 0F5Eh ;# 
# 27193 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CM2CON1 equ 0F5Eh ;# 
# 27440 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CM1CON equ 0F5Fh ;# 
# 27445 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CM1CON1 equ 0F5Fh ;# 
# 27720 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0CON equ 0F60h ;# 
# 27904 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0SIDH equ 0F61h ;# 
# 28024 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0SIDL equ 0F62h ;# 
# 28141 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0EIDH equ 0F63h ;# 
# 28261 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0EIDL equ 0F64h ;# 
# 28381 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0DLC equ 0F65h ;# 
# 28495 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0D0 equ 0F66h ;# 
# 28565 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0D1 equ 0F67h ;# 
# 28635 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0D2 equ 0F68h ;# 
# 28705 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0D3 equ 0F69h ;# 
# 28775 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0D4 equ 0F6Ah ;# 
# 28845 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0D5 equ 0F6Bh ;# 
# 28915 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0D6 equ 0F6Ch ;# 
# 28985 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0D7 equ 0F6Dh ;# 
# 29055 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT equ 0F6Eh ;# 
# 29166 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON equ 0F6Fh ;# 
# 29258 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CIOCON equ 0F70h ;# 
# 29303 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
COMSTAT equ 0F71h ;# 
# 29398 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ECANCON equ 0F72h ;# 
# 29475 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
EEDATA equ 0F73h ;# 
# 29495 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
EEADR equ 0F74h ;# 
# 29515 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
EEADRH equ 0F75h ;# 
# 29535 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIE5 equ 0F76h ;# 
# 29618 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIR5 equ 0F77h ;# 
# 29701 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
IPR5 equ 0F78h ;# 
# 29811 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXREG2 equ 0F79h ;# 
# 29831 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RCREG2 equ 0F7Ah ;# 
# 29851 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SPBRG2 equ 0F7Bh ;# 
# 29871 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SPBRGH2 equ 0F7Ch ;# 
# 29891 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SPBRGH1 equ 0F7Dh ;# 
# 29911 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
EECON2 equ 0F7Eh ;# 
# 29931 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
EECON1 equ 0F7Fh ;# 
# 29997 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PORTA equ 0F80h ;# 
# 30076 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PORTB equ 0F81h ;# 
# 30147 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PORTC equ 0F82h ;# 
# 30233 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PORTD equ 0F83h ;# 
# 30304 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PORTE equ 0F84h ;# 
# 30403 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR4 equ 0F87h ;# 
# 30423 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
T4CON equ 0F88h ;# 
# 30494 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
LATA equ 0F89h ;# 
# 30596 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
LATB equ 0F8Ah ;# 
# 30708 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
LATC equ 0F8Bh ;# 
# 30820 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
LATD equ 0F8Ch ;# 
# 30932 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
LATE equ 0F8Dh ;# 
# 30984 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SLRCON equ 0F90h ;# 
# 31028 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ODCON equ 0F91h ;# 
# 31090 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TRISA equ 0F92h ;# 
# 31147 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TRISB equ 0F93h ;# 
# 31209 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TRISC equ 0F94h ;# 
# 31271 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TRISD equ 0F95h ;# 
# 31333 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TRISE equ 0F96h ;# 
# 31365 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPTMRS equ 0F99h ;# 
# 31409 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
REFOCON equ 0F9Ah ;# 
# 31474 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
OSCTUNE equ 0F9Bh ;# 
# 31544 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PSTR1CON equ 0F9Ch ;# 
# 31610 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIE1 equ 0F9Dh ;# 
# 31687 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIR1 equ 0F9Eh ;# 
# 31764 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
IPR1 equ 0F9Fh ;# 
# 31841 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIE2 equ 0FA0h ;# 
# 31895 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIR2 equ 0FA1h ;# 
# 31949 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
IPR2 equ 0FA2h ;# 
# 32003 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIE3 equ 0FA3h ;# 
# 32091 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIR3 equ 0FA4h ;# 
# 32152 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
IPR3 equ 0FA5h ;# 
# 32213 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RCSTA2 equ 0FA6h ;# 
# 32349 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
BAUDCON1 equ 0FA7h ;# 
# 32505 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
HLVDCON equ 0FA8h ;# 
# 32575 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PR4 equ 0FA9h ;# 
# 32595 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
T1GCON equ 0FAAh ;# 
# 32699 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RCSTA1 equ 0FABh ;# 
# 32704 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RCSTA equ 0FABh ;# 
# 33037 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXSTA1 equ 0FACh ;# 
# 33042 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXSTA equ 0FACh ;# 
# 33325 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXREG1 equ 0FADh ;# 
# 33330 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXREG equ 0FADh ;# 
# 33363 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RCREG1 equ 0FAEh ;# 
# 33368 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RCREG equ 0FAEh ;# 
# 33401 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SPBRG1 equ 0FAFh ;# 
# 33406 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SPBRG equ 0FAFh ;# 
# 33439 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
T3GCON equ 0FB0h ;# 
# 33543 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
T3CON equ 0FB1h ;# 
# 33654 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR3 equ 0FB2h ;# 
# 33661 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR3L equ 0FB2h ;# 
# 33681 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR3H equ 0FB3h ;# 
# 33701 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CMSTAT equ 0FB4h ;# 
# 33706 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CMSTATUS equ 0FB4h ;# 
# 33783 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CVRCON equ 0FB5h ;# 
# 33868 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIE4 equ 0FB6h ;# 
# 33925 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIR4 equ 0FB7h ;# 
# 33982 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
IPR4 equ 0FB8h ;# 
# 34047 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
BAUDCON2 equ 0FB9h ;# 
# 34179 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXSTA2 equ 0FBAh ;# 
# 34306 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCP1CON equ 0FBBh ;# 
# 34311 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ECCP1CON equ 0FBBh ;# 
# 34498 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR1 equ 0FBCh ;# 
# 34505 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR1L equ 0FBCh ;# 
# 34525 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR1H equ 0FBDh ;# 
# 34545 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ECCP1DEL equ 0FBEh ;# 
# 34550 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PWM1CON equ 0FBEh ;# 
# 34683 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ECCP1AS equ 0FBFh ;# 
# 34765 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ADCON2 equ 0FC0h ;# 
# 34836 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ADCON1 equ 0FC1h ;# 
# 34940 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ADCON0 equ 0FC2h ;# 
# 35065 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ADRES equ 0FC3h ;# 
# 35072 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ADRESL equ 0FC3h ;# 
# 35092 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ADRESH equ 0FC4h ;# 
# 35112 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SSPCON2 equ 0FC5h ;# 
# 35207 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SSPCON1 equ 0FC6h ;# 
# 35277 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SSPSTAT equ 0FC7h ;# 
# 35509 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SSPADD equ 0FC8h ;# 
# 35579 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SSPBUF equ 0FC9h ;# 
# 35599 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
T2CON equ 0FCAh ;# 
# 35670 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PR2 equ 0FCBh ;# 
# 35675 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
MEMCON equ 0FCBh ;# 
# 35796 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR2 equ 0FCCh ;# 
# 35816 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
T1CON equ 0FCDh ;# 
# 35918 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR1 equ 0FCEh ;# 
# 35925 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR1L equ 0FCEh ;# 
# 35945 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR1H equ 0FCFh ;# 
# 35965 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RCON equ 0FD0h ;# 
# 36118 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
WDTCON equ 0FD1h ;# 
# 36178 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
OSCCON2 equ 0FD2h ;# 
# 36250 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
OSCCON equ 0FD3h ;# 
# 36327 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
T0CON equ 0FD5h ;# 
# 36397 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR0 equ 0FD6h ;# 
# 36404 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR0L equ 0FD6h ;# 
# 36424 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR0H equ 0FD7h ;# 
# 36444 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
STATUS equ 0FD8h ;# 
# 36515 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
FSR2 equ 0FD9h ;# 
# 36522 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
FSR2L equ 0FD9h ;# 
# 36542 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
FSR2H equ 0FDAh ;# 
# 36562 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PLUSW2 equ 0FDBh ;# 
# 36582 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PREINC2 equ 0FDCh ;# 
# 36602 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
POSTDEC2 equ 0FDDh ;# 
# 36622 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
POSTINC2 equ 0FDEh ;# 
# 36642 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
INDF2 equ 0FDFh ;# 
# 36662 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
BSR equ 0FE0h ;# 
# 36682 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
FSR1 equ 0FE1h ;# 
# 36689 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
FSR1L equ 0FE1h ;# 
# 36709 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
FSR1H equ 0FE2h ;# 
# 36729 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PLUSW1 equ 0FE3h ;# 
# 36749 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PREINC1 equ 0FE4h ;# 
# 36769 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
POSTDEC1 equ 0FE5h ;# 
# 36789 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
POSTINC1 equ 0FE6h ;# 
# 36809 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
INDF1 equ 0FE7h ;# 
# 36829 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
WREG equ 0FE8h ;# 
# 36849 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
FSR0 equ 0FE9h ;# 
# 36856 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
FSR0L equ 0FE9h ;# 
# 36876 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
FSR0H equ 0FEAh ;# 
# 36896 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PLUSW0 equ 0FEBh ;# 
# 36916 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PREINC0 equ 0FECh ;# 
# 36936 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
POSTDEC0 equ 0FEDh ;# 
# 36956 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
POSTINC0 equ 0FEEh ;# 
# 36976 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
INDF0 equ 0FEFh ;# 
# 36996 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
INTCON3 equ 0FF0h ;# 
# 37108 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
INTCON2 equ 0FF1h ;# 
# 37201 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
INTCON equ 0FF2h ;# 
# 37206 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
INTCON1 equ 0FF2h ;# 
# 37433 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PROD equ 0FF3h ;# 
# 37440 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PRODL equ 0FF3h ;# 
# 37460 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PRODH equ 0FF4h ;# 
# 37480 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TABLAT equ 0FF5h ;# 
# 37502 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TBLPTR equ 0FF6h ;# 
# 37509 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TBLPTRL equ 0FF6h ;# 
# 37529 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TBLPTRH equ 0FF7h ;# 
# 37549 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TBLPTRU equ 0FF8h ;# 
# 37571 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PCLAT equ 0FF9h ;# 
# 37578 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PC equ 0FF9h ;# 
# 37585 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PCL equ 0FF9h ;# 
# 37605 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PCLATH equ 0FFAh ;# 
# 37625 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PCLATU equ 0FFBh ;# 
# 37645 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
STKPTR equ 0FFCh ;# 
# 37719 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TOS equ 0FFDh ;# 
# 37726 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TOSL equ 0FFDh ;# 
# 37746 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TOSH equ 0FFEh ;# 
# 37766 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TOSU equ 0FFFh ;# 
# 54 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXERRCNT equ 0E41h ;# 
# 124 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXERRCNT equ 0E42h ;# 
# 194 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
BRGCON1 equ 0E43h ;# 
# 270 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
BRGCON2 equ 0E44h ;# 
# 355 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
BRGCON3 equ 0E45h ;# 
# 408 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFCON0 equ 0E46h ;# 
# 470 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFCON1 equ 0E47h ;# 
# 532 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF6SIDH equ 0E48h ;# 
# 652 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF6SIDL equ 0E49h ;# 
# 759 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF6EIDH equ 0E4Ah ;# 
# 879 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF6EIDL equ 0E4Bh ;# 
# 999 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF7SIDH equ 0E4Ch ;# 
# 1119 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF7SIDL equ 0E4Dh ;# 
# 1226 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF7EIDH equ 0E4Eh ;# 
# 1346 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF7EIDL equ 0E4Fh ;# 
# 1466 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF8SIDH equ 0E50h ;# 
# 1586 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF8SIDL equ 0E51h ;# 
# 1693 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF8EIDH equ 0E52h ;# 
# 1813 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF8EIDL equ 0E53h ;# 
# 1933 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF9SIDH equ 0E54h ;# 
# 2053 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF9SIDL equ 0E55h ;# 
# 2160 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF9EIDH equ 0E56h ;# 
# 2280 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF9EIDL equ 0E57h ;# 
# 2400 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF10SIDH equ 0E58h ;# 
# 2520 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF10SIDL equ 0E59h ;# 
# 2627 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF10EIDH equ 0E5Ah ;# 
# 2747 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF10EIDL equ 0E5Bh ;# 
# 2867 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF11SIDH equ 0E5Ch ;# 
# 2987 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF11SIDL equ 0E5Dh ;# 
# 3094 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF11EIDH equ 0E5Eh ;# 
# 3214 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF11EIDL equ 0E5Fh ;# 
# 3334 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF12SIDH equ 0E60h ;# 
# 3454 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF12SIDL equ 0E61h ;# 
# 3561 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF12EIDH equ 0E62h ;# 
# 3681 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF12EIDL equ 0E63h ;# 
# 3801 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF13SIDH equ 0E64h ;# 
# 3921 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF13SIDL equ 0E65h ;# 
# 4028 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF13EIDH equ 0E66h ;# 
# 4148 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF13EIDL equ 0E67h ;# 
# 4268 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF14SIDH equ 0E68h ;# 
# 4388 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF14SIDL equ 0E69h ;# 
# 4495 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF14EIDH equ 0E6Ah ;# 
# 4615 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF14EIDL equ 0E6Bh ;# 
# 4735 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF15SIDH equ 0E6Ch ;# 
# 4855 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF15SIDL equ 0E6Dh ;# 
# 4962 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF15EIDH equ 0E6Eh ;# 
# 5082 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF15EIDL equ 0E6Fh ;# 
# 5202 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SDFLC equ 0E70h ;# 
# 5254 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFBCON0 equ 0E71h ;# 
# 5338 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFBCON1 equ 0E72h ;# 
# 5422 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFBCON2 equ 0E73h ;# 
# 5506 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFBCON3 equ 0E74h ;# 
# 5590 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFBCON4 equ 0E75h ;# 
# 5674 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFBCON5 equ 0E76h ;# 
# 5758 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFBCON6 equ 0E77h ;# 
# 5842 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFBCON7 equ 0E78h ;# 
# 5926 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
MSEL0 equ 0E79h ;# 
# 6014 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
MSEL1 equ 0E7Ah ;# 
# 6102 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
MSEL2 equ 0E7Bh ;# 
# 6190 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
MSEL3 equ 0E7Ch ;# 
# 6278 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
BSEL0 equ 0E7Dh ;# 
# 6329 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
BIE0 equ 0E7Eh ;# 
# 6405 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXBIE equ 0E7Fh ;# 
# 6459 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0CON equ 0E80h ;# 
# 6721 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0SIDH equ 0E81h ;# 
# 6841 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0SIDL equ 0E82h ;# 
# 6958 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0EIDH equ 0E83h ;# 
# 7078 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0EIDL equ 0E84h ;# 
# 7198 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0DLC equ 0E85h ;# 
# 7327 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0D0 equ 0E86h ;# 
# 7397 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0D1 equ 0E87h ;# 
# 7467 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0D2 equ 0E88h ;# 
# 7537 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0D3 equ 0E89h ;# 
# 7607 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0D4 equ 0E8Ah ;# 
# 7677 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0D5 equ 0E8Bh ;# 
# 7747 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0D6 equ 0E8Ch ;# 
# 7817 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0D7 equ 0E8Dh ;# 
# 7887 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO9 equ 0E8Eh ;# 
# 7998 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO9 equ 0E8Fh ;# 
# 8090 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1CON equ 0E90h ;# 
# 8352 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1SIDH equ 0E91h ;# 
# 8472 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1SIDL equ 0E92h ;# 
# 8589 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1EIDH equ 0E93h ;# 
# 8709 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1EIDL equ 0E94h ;# 
# 8829 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1DLC equ 0E95h ;# 
# 8958 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1D0 equ 0E96h ;# 
# 9028 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1D1 equ 0E97h ;# 
# 9098 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1D2 equ 0E98h ;# 
# 9168 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1D3 equ 0E99h ;# 
# 9238 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1D4 equ 0E9Ah ;# 
# 9308 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1D5 equ 0E9Bh ;# 
# 9378 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1D6 equ 0E9Ch ;# 
# 9448 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1D7 equ 0E9Dh ;# 
# 9518 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO8 equ 0E9Eh ;# 
# 9629 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO8 equ 0E9Fh ;# 
# 9721 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2CON equ 0EA0h ;# 
# 9983 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2SIDH equ 0EA1h ;# 
# 10103 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2SIDL equ 0EA2h ;# 
# 10229 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2EIDH equ 0EA3h ;# 
# 10349 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2EIDL equ 0EA4h ;# 
# 10469 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2DLC equ 0EA5h ;# 
# 10598 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2D0 equ 0EA6h ;# 
# 10668 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2D1 equ 0EA7h ;# 
# 10738 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2D2 equ 0EA8h ;# 
# 10808 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2D3 equ 0EA9h ;# 
# 10878 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2D4 equ 0EAAh ;# 
# 10948 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2D5 equ 0EABh ;# 
# 11018 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2D6 equ 0EACh ;# 
# 11088 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2D7 equ 0EADh ;# 
# 11158 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO7 equ 0EAEh ;# 
# 11269 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO7 equ 0EAFh ;# 
# 11361 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3CON equ 0EB0h ;# 
# 11623 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3SIDH equ 0EB1h ;# 
# 11743 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3SIDL equ 0EB2h ;# 
# 11869 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3EIDH equ 0EB3h ;# 
# 11989 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3EIDL equ 0EB4h ;# 
# 12109 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3DLC equ 0EB5h ;# 
# 12238 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3D0 equ 0EB6h ;# 
# 12308 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3D1 equ 0EB7h ;# 
# 12378 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3D2 equ 0EB8h ;# 
# 12448 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3D3 equ 0EB9h ;# 
# 12518 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3D4 equ 0EBAh ;# 
# 12588 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3D5 equ 0EBBh ;# 
# 12658 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3D6 equ 0EBCh ;# 
# 12728 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3D7 equ 0EBDh ;# 
# 12798 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO6 equ 0EBEh ;# 
# 12909 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO6 equ 0EBFh ;# 
# 13001 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4CON equ 0EC0h ;# 
# 13263 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4SIDH equ 0EC1h ;# 
# 13383 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4SIDL equ 0EC2h ;# 
# 13509 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4EIDH equ 0EC3h ;# 
# 13629 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4EIDL equ 0EC4h ;# 
# 13749 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4DLC equ 0EC5h ;# 
# 13878 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4D0 equ 0EC6h ;# 
# 13948 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4D1 equ 0EC7h ;# 
# 14018 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4D2 equ 0EC8h ;# 
# 14088 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4D3 equ 0EC9h ;# 
# 14158 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4D4 equ 0ECAh ;# 
# 14228 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4D5 equ 0ECBh ;# 
# 14298 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4D6 equ 0ECCh ;# 
# 14368 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4D7 equ 0ECDh ;# 
# 14438 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO5 equ 0ECEh ;# 
# 14549 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO5 equ 0ECFh ;# 
# 14641 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5CON equ 0ED0h ;# 
# 14903 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5SIDH equ 0ED1h ;# 
# 15023 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5SIDL equ 0ED2h ;# 
# 15149 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5EIDH equ 0ED3h ;# 
# 15269 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5EIDL equ 0ED4h ;# 
# 15389 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5DLC equ 0ED5h ;# 
# 15518 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5D0 equ 0ED6h ;# 
# 15588 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5D1 equ 0ED7h ;# 
# 15658 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5D2 equ 0ED8h ;# 
# 15728 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5D3 equ 0ED9h ;# 
# 15798 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5D4 equ 0EDAh ;# 
# 15868 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5D5 equ 0EDBh ;# 
# 15938 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5D6 equ 0EDCh ;# 
# 16008 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5D7 equ 0EDDh ;# 
# 16078 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO4 equ 0EDEh ;# 
# 16189 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO4 equ 0EDFh ;# 
# 16281 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF0SIDH equ 0EE0h ;# 
# 16401 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF0SIDL equ 0EE1h ;# 
# 16508 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF0EIDH equ 0EE2h ;# 
# 16628 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF0EIDL equ 0EE3h ;# 
# 16748 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF1SIDH equ 0EE4h ;# 
# 16868 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF1SIDL equ 0EE5h ;# 
# 16975 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF1EIDH equ 0EE6h ;# 
# 17095 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF1EIDL equ 0EE7h ;# 
# 17215 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF2SIDH equ 0EE8h ;# 
# 17335 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF2SIDL equ 0EE9h ;# 
# 17442 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF2EIDH equ 0EEAh ;# 
# 17562 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF2EIDL equ 0EEBh ;# 
# 17682 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF3SIDH equ 0EECh ;# 
# 17802 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF3SIDL equ 0EEDh ;# 
# 17909 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF3EIDH equ 0EEEh ;# 
# 18029 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF3EIDL equ 0EEFh ;# 
# 18149 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF4SIDH equ 0EF0h ;# 
# 18269 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF4SIDL equ 0EF1h ;# 
# 18376 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF4EIDH equ 0EF2h ;# 
# 18496 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF4EIDL equ 0EF3h ;# 
# 18616 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF5SIDH equ 0EF4h ;# 
# 18736 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF5SIDL equ 0EF5h ;# 
# 18843 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF5EIDH equ 0EF6h ;# 
# 18963 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF5EIDL equ 0EF7h ;# 
# 19083 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXM0SIDH equ 0EF8h ;# 
# 19203 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXM0SIDL equ 0EF9h ;# 
# 19310 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXM0EIDH equ 0EFAh ;# 
# 19430 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXM0EIDL equ 0EFBh ;# 
# 19550 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXM1SIDH equ 0EFCh ;# 
# 19670 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXM1SIDL equ 0EFDh ;# 
# 19777 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXM1EIDH equ 0EFEh ;# 
# 19897 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXM1EIDL equ 0EFFh ;# 
# 20017 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2CON equ 0F00h ;# 
# 20127 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2SIDH equ 0F01h ;# 
# 20247 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2SIDL equ 0F02h ;# 
# 20359 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2EIDH equ 0F03h ;# 
# 20479 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2EIDL equ 0F04h ;# 
# 20599 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2DLC equ 0F05h ;# 
# 20685 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2D0 equ 0F06h ;# 
# 20755 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2D1 equ 0F07h ;# 
# 20825 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2D2 equ 0F08h ;# 
# 20895 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2D3 equ 0F09h ;# 
# 20965 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2D4 equ 0F0Ah ;# 
# 21035 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2D5 equ 0F0Bh ;# 
# 21105 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2D6 equ 0F0Ch ;# 
# 21175 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2D7 equ 0F0Dh ;# 
# 21245 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO3 equ 0F0Eh ;# 
# 21356 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO3 equ 0F0Fh ;# 
# 21448 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1CON equ 0F10h ;# 
# 21558 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1SIDH equ 0F11h ;# 
# 21678 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1SIDL equ 0F12h ;# 
# 21790 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1EIDH equ 0F13h ;# 
# 21910 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1EIDL equ 0F14h ;# 
# 22030 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1DLC equ 0F15h ;# 
# 22116 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1D0 equ 0F16h ;# 
# 22186 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1D1 equ 0F17h ;# 
# 22256 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1D2 equ 0F18h ;# 
# 22326 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1D3 equ 0F19h ;# 
# 22396 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1D4 equ 0F1Ah ;# 
# 22466 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1D5 equ 0F1Bh ;# 
# 22536 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1D6 equ 0F1Ch ;# 
# 22606 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1D7 equ 0F1Dh ;# 
# 22676 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO2 equ 0F1Eh ;# 
# 22787 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO2 equ 0F1Fh ;# 
# 22879 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0CON equ 0F20h ;# 
# 22989 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0SIDH equ 0F21h ;# 
# 23109 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0SIDL equ 0F22h ;# 
# 23221 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0EIDH equ 0F23h ;# 
# 23341 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0EIDL equ 0F24h ;# 
# 23461 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0DLC equ 0F25h ;# 
# 23547 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0D0 equ 0F26h ;# 
# 23617 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0D1 equ 0F27h ;# 
# 23687 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0D2 equ 0F28h ;# 
# 23757 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0D3 equ 0F29h ;# 
# 23827 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0D4 equ 0F2Ah ;# 
# 23897 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0D5 equ 0F2Bh ;# 
# 23967 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0D6 equ 0F2Ch ;# 
# 24037 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0D7 equ 0F2Dh ;# 
# 24107 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO1 equ 0F2Eh ;# 
# 24218 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO1 equ 0F2Fh ;# 
# 24310 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1CON equ 0F30h ;# 
# 24470 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1SIDH equ 0F31h ;# 
# 24590 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1SIDL equ 0F32h ;# 
# 24707 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1EIDH equ 0F33h ;# 
# 24827 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1EIDL equ 0F34h ;# 
# 24947 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1DLC equ 0F35h ;# 
# 25061 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1D0 equ 0F36h ;# 
# 25131 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1D1 equ 0F37h ;# 
# 25201 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1D2 equ 0F38h ;# 
# 25271 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1D3 equ 0F39h ;# 
# 25341 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1D4 equ 0F3Ah ;# 
# 25411 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1D5 equ 0F3Bh ;# 
# 25481 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1D6 equ 0F3Ch ;# 
# 25551 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1D7 equ 0F3Dh ;# 
# 25621 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO0 equ 0F3Eh ;# 
# 25732 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO0 equ 0F3Fh ;# 
# 25824 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PSPCON equ 0F46h ;# 
# 25863 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCP5CON equ 0F47h ;# 
# 25942 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR5 equ 0F48h ;# 
# 25949 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR5L equ 0F48h ;# 
# 25969 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR5H equ 0F49h ;# 
# 25989 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCP4CON equ 0F4Ah ;# 
# 26068 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR4 equ 0F4Bh ;# 
# 26075 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR4L equ 0F4Bh ;# 
# 26095 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR4H equ 0F4Ch ;# 
# 26115 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCP3CON equ 0F4Dh ;# 
# 26194 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR3 equ 0F4Eh ;# 
# 26201 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR3L equ 0F4Eh ;# 
# 26221 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR3H equ 0F4Fh ;# 
# 26241 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCP2CON equ 0F50h ;# 
# 26246 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ECCP2CON equ 0F50h ;# 
# 26397 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR2 equ 0F51h ;# 
# 26404 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR2L equ 0F51h ;# 
# 26424 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR2H equ 0F52h ;# 
# 26444 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CTMUICON equ 0F53h ;# 
# 26520 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CTMUCONL equ 0F54h ;# 
# 26598 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CTMUCONH equ 0F55h ;# 
# 26655 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PADCFG1 equ 0F56h ;# 
# 26696 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PMD2 equ 0F57h ;# 
# 26728 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PMD1 equ 0F58h ;# 
# 26798 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PMD0 equ 0F59h ;# 
# 26875 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
IOCB equ 0F5Ah ;# 
# 26914 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
WPUB equ 0F5Bh ;# 
# 26976 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ANCON1 equ 0F5Ch ;# 
# 27076 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ANCON0 equ 0F5Dh ;# 
# 27188 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CM2CON equ 0F5Eh ;# 
# 27193 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CM2CON1 equ 0F5Eh ;# 
# 27440 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CM1CON equ 0F5Fh ;# 
# 27445 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CM1CON1 equ 0F5Fh ;# 
# 27720 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0CON equ 0F60h ;# 
# 27904 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0SIDH equ 0F61h ;# 
# 28024 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0SIDL equ 0F62h ;# 
# 28141 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0EIDH equ 0F63h ;# 
# 28261 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0EIDL equ 0F64h ;# 
# 28381 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0DLC equ 0F65h ;# 
# 28495 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0D0 equ 0F66h ;# 
# 28565 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0D1 equ 0F67h ;# 
# 28635 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0D2 equ 0F68h ;# 
# 28705 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0D3 equ 0F69h ;# 
# 28775 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0D4 equ 0F6Ah ;# 
# 28845 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0D5 equ 0F6Bh ;# 
# 28915 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0D6 equ 0F6Ch ;# 
# 28985 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0D7 equ 0F6Dh ;# 
# 29055 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT equ 0F6Eh ;# 
# 29166 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON equ 0F6Fh ;# 
# 29258 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CIOCON equ 0F70h ;# 
# 29303 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
COMSTAT equ 0F71h ;# 
# 29398 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ECANCON equ 0F72h ;# 
# 29475 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
EEDATA equ 0F73h ;# 
# 29495 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
EEADR equ 0F74h ;# 
# 29515 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
EEADRH equ 0F75h ;# 
# 29535 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIE5 equ 0F76h ;# 
# 29618 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIR5 equ 0F77h ;# 
# 29701 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
IPR5 equ 0F78h ;# 
# 29811 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXREG2 equ 0F79h ;# 
# 29831 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RCREG2 equ 0F7Ah ;# 
# 29851 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SPBRG2 equ 0F7Bh ;# 
# 29871 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SPBRGH2 equ 0F7Ch ;# 
# 29891 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SPBRGH1 equ 0F7Dh ;# 
# 29911 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
EECON2 equ 0F7Eh ;# 
# 29931 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
EECON1 equ 0F7Fh ;# 
# 29997 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PORTA equ 0F80h ;# 
# 30076 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PORTB equ 0F81h ;# 
# 30147 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PORTC equ 0F82h ;# 
# 30233 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PORTD equ 0F83h ;# 
# 30304 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PORTE equ 0F84h ;# 
# 30403 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR4 equ 0F87h ;# 
# 30423 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
T4CON equ 0F88h ;# 
# 30494 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
LATA equ 0F89h ;# 
# 30596 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
LATB equ 0F8Ah ;# 
# 30708 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
LATC equ 0F8Bh ;# 
# 30820 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
LATD equ 0F8Ch ;# 
# 30932 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
LATE equ 0F8Dh ;# 
# 30984 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SLRCON equ 0F90h ;# 
# 31028 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ODCON equ 0F91h ;# 
# 31090 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TRISA equ 0F92h ;# 
# 31147 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TRISB equ 0F93h ;# 
# 31209 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TRISC equ 0F94h ;# 
# 31271 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TRISD equ 0F95h ;# 
# 31333 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TRISE equ 0F96h ;# 
# 31365 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPTMRS equ 0F99h ;# 
# 31409 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
REFOCON equ 0F9Ah ;# 
# 31474 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
OSCTUNE equ 0F9Bh ;# 
# 31544 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PSTR1CON equ 0F9Ch ;# 
# 31610 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIE1 equ 0F9Dh ;# 
# 31687 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIR1 equ 0F9Eh ;# 
# 31764 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
IPR1 equ 0F9Fh ;# 
# 31841 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIE2 equ 0FA0h ;# 
# 31895 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIR2 equ 0FA1h ;# 
# 31949 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
IPR2 equ 0FA2h ;# 
# 32003 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIE3 equ 0FA3h ;# 
# 32091 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIR3 equ 0FA4h ;# 
# 32152 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
IPR3 equ 0FA5h ;# 
# 32213 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RCSTA2 equ 0FA6h ;# 
# 32349 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
BAUDCON1 equ 0FA7h ;# 
# 32505 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
HLVDCON equ 0FA8h ;# 
# 32575 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PR4 equ 0FA9h ;# 
# 32595 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
T1GCON equ 0FAAh ;# 
# 32699 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RCSTA1 equ 0FABh ;# 
# 32704 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RCSTA equ 0FABh ;# 
# 33037 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXSTA1 equ 0FACh ;# 
# 33042 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXSTA equ 0FACh ;# 
# 33325 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXREG1 equ 0FADh ;# 
# 33330 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXREG equ 0FADh ;# 
# 33363 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RCREG1 equ 0FAEh ;# 
# 33368 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RCREG equ 0FAEh ;# 
# 33401 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SPBRG1 equ 0FAFh ;# 
# 33406 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SPBRG equ 0FAFh ;# 
# 33439 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
T3GCON equ 0FB0h ;# 
# 33543 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
T3CON equ 0FB1h ;# 
# 33654 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR3 equ 0FB2h ;# 
# 33661 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR3L equ 0FB2h ;# 
# 33681 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR3H equ 0FB3h ;# 
# 33701 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CMSTAT equ 0FB4h ;# 
# 33706 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CMSTATUS equ 0FB4h ;# 
# 33783 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CVRCON equ 0FB5h ;# 
# 33868 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIE4 equ 0FB6h ;# 
# 33925 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIR4 equ 0FB7h ;# 
# 33982 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
IPR4 equ 0FB8h ;# 
# 34047 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
BAUDCON2 equ 0FB9h ;# 
# 34179 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXSTA2 equ 0FBAh ;# 
# 34306 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCP1CON equ 0FBBh ;# 
# 34311 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ECCP1CON equ 0FBBh ;# 
# 34498 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR1 equ 0FBCh ;# 
# 34505 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR1L equ 0FBCh ;# 
# 34525 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR1H equ 0FBDh ;# 
# 34545 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ECCP1DEL equ 0FBEh ;# 
# 34550 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PWM1CON equ 0FBEh ;# 
# 34683 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ECCP1AS equ 0FBFh ;# 
# 34765 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ADCON2 equ 0FC0h ;# 
# 34836 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ADCON1 equ 0FC1h ;# 
# 34940 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ADCON0 equ 0FC2h ;# 
# 35065 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ADRES equ 0FC3h ;# 
# 35072 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ADRESL equ 0FC3h ;# 
# 35092 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ADRESH equ 0FC4h ;# 
# 35112 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SSPCON2 equ 0FC5h ;# 
# 35207 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SSPCON1 equ 0FC6h ;# 
# 35277 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SSPSTAT equ 0FC7h ;# 
# 35509 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SSPADD equ 0FC8h ;# 
# 35579 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SSPBUF equ 0FC9h ;# 
# 35599 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
T2CON equ 0FCAh ;# 
# 35670 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PR2 equ 0FCBh ;# 
# 35675 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
MEMCON equ 0FCBh ;# 
# 35796 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR2 equ 0FCCh ;# 
# 35816 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
T1CON equ 0FCDh ;# 
# 35918 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR1 equ 0FCEh ;# 
# 35925 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR1L equ 0FCEh ;# 
# 35945 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR1H equ 0FCFh ;# 
# 35965 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RCON equ 0FD0h ;# 
# 36118 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
WDTCON equ 0FD1h ;# 
# 36178 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
OSCCON2 equ 0FD2h ;# 
# 36250 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
OSCCON equ 0FD3h ;# 
# 36327 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
T0CON equ 0FD5h ;# 
# 36397 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR0 equ 0FD6h ;# 
# 36404 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR0L equ 0FD6h ;# 
# 36424 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR0H equ 0FD7h ;# 
# 36444 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
STATUS equ 0FD8h ;# 
# 36515 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
FSR2 equ 0FD9h ;# 
# 36522 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
FSR2L equ 0FD9h ;# 
# 36542 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
FSR2H equ 0FDAh ;# 
# 36562 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PLUSW2 equ 0FDBh ;# 
# 36582 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PREINC2 equ 0FDCh ;# 
# 36602 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
POSTDEC2 equ 0FDDh ;# 
# 36622 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
POSTINC2 equ 0FDEh ;# 
# 36642 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
INDF2 equ 0FDFh ;# 
# 36662 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
BSR equ 0FE0h ;# 
# 36682 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
FSR1 equ 0FE1h ;# 
# 36689 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
FSR1L equ 0FE1h ;# 
# 36709 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
FSR1H equ 0FE2h ;# 
# 36729 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PLUSW1 equ 0FE3h ;# 
# 36749 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PREINC1 equ 0FE4h ;# 
# 36769 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
POSTDEC1 equ 0FE5h ;# 
# 36789 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
POSTINC1 equ 0FE6h ;# 
# 36809 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
INDF1 equ 0FE7h ;# 
# 36829 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
WREG equ 0FE8h ;# 
# 36849 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
FSR0 equ 0FE9h ;# 
# 36856 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
FSR0L equ 0FE9h ;# 
# 36876 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
FSR0H equ 0FEAh ;# 
# 36896 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PLUSW0 equ 0FEBh ;# 
# 36916 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PREINC0 equ 0FECh ;# 
# 36936 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
POSTDEC0 equ 0FEDh ;# 
# 36956 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
POSTINC0 equ 0FEEh ;# 
# 36976 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
INDF0 equ 0FEFh ;# 
# 36996 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
INTCON3 equ 0FF0h ;# 
# 37108 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
INTCON2 equ 0FF1h ;# 
# 37201 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
INTCON equ 0FF2h ;# 
# 37206 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
INTCON1 equ 0FF2h ;# 
# 37433 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PROD equ 0FF3h ;# 
# 37440 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PRODL equ 0FF3h ;# 
# 37460 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PRODH equ 0FF4h ;# 
# 37480 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TABLAT equ 0FF5h ;# 
# 37502 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TBLPTR equ 0FF6h ;# 
# 37509 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TBLPTRL equ 0FF6h ;# 
# 37529 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TBLPTRH equ 0FF7h ;# 
# 37549 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TBLPTRU equ 0FF8h ;# 
# 37571 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PCLAT equ 0FF9h ;# 
# 37578 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PC equ 0FF9h ;# 
# 37585 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PCL equ 0FF9h ;# 
# 37605 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PCLATH equ 0FFAh ;# 
# 37625 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PCLATU equ 0FFBh ;# 
# 37645 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
STKPTR equ 0FFCh ;# 
# 37719 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TOS equ 0FFDh ;# 
# 37726 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TOSL equ 0FFDh ;# 
# 37746 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TOSH equ 0FFEh ;# 
# 37766 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TOSU equ 0FFFh ;# 
# 54 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXERRCNT equ 0E41h ;# 
# 124 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXERRCNT equ 0E42h ;# 
# 194 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
BRGCON1 equ 0E43h ;# 
# 270 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
BRGCON2 equ 0E44h ;# 
# 355 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
BRGCON3 equ 0E45h ;# 
# 408 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFCON0 equ 0E46h ;# 
# 470 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFCON1 equ 0E47h ;# 
# 532 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF6SIDH equ 0E48h ;# 
# 652 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF6SIDL equ 0E49h ;# 
# 759 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF6EIDH equ 0E4Ah ;# 
# 879 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF6EIDL equ 0E4Bh ;# 
# 999 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF7SIDH equ 0E4Ch ;# 
# 1119 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF7SIDL equ 0E4Dh ;# 
# 1226 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF7EIDH equ 0E4Eh ;# 
# 1346 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF7EIDL equ 0E4Fh ;# 
# 1466 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF8SIDH equ 0E50h ;# 
# 1586 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF8SIDL equ 0E51h ;# 
# 1693 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF8EIDH equ 0E52h ;# 
# 1813 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF8EIDL equ 0E53h ;# 
# 1933 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF9SIDH equ 0E54h ;# 
# 2053 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF9SIDL equ 0E55h ;# 
# 2160 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF9EIDH equ 0E56h ;# 
# 2280 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF9EIDL equ 0E57h ;# 
# 2400 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF10SIDH equ 0E58h ;# 
# 2520 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF10SIDL equ 0E59h ;# 
# 2627 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF10EIDH equ 0E5Ah ;# 
# 2747 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF10EIDL equ 0E5Bh ;# 
# 2867 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF11SIDH equ 0E5Ch ;# 
# 2987 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF11SIDL equ 0E5Dh ;# 
# 3094 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF11EIDH equ 0E5Eh ;# 
# 3214 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF11EIDL equ 0E5Fh ;# 
# 3334 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF12SIDH equ 0E60h ;# 
# 3454 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF12SIDL equ 0E61h ;# 
# 3561 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF12EIDH equ 0E62h ;# 
# 3681 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF12EIDL equ 0E63h ;# 
# 3801 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF13SIDH equ 0E64h ;# 
# 3921 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF13SIDL equ 0E65h ;# 
# 4028 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF13EIDH equ 0E66h ;# 
# 4148 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF13EIDL equ 0E67h ;# 
# 4268 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF14SIDH equ 0E68h ;# 
# 4388 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF14SIDL equ 0E69h ;# 
# 4495 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF14EIDH equ 0E6Ah ;# 
# 4615 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF14EIDL equ 0E6Bh ;# 
# 4735 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF15SIDH equ 0E6Ch ;# 
# 4855 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF15SIDL equ 0E6Dh ;# 
# 4962 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF15EIDH equ 0E6Eh ;# 
# 5082 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF15EIDL equ 0E6Fh ;# 
# 5202 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SDFLC equ 0E70h ;# 
# 5254 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFBCON0 equ 0E71h ;# 
# 5338 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFBCON1 equ 0E72h ;# 
# 5422 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFBCON2 equ 0E73h ;# 
# 5506 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFBCON3 equ 0E74h ;# 
# 5590 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFBCON4 equ 0E75h ;# 
# 5674 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFBCON5 equ 0E76h ;# 
# 5758 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFBCON6 equ 0E77h ;# 
# 5842 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFBCON7 equ 0E78h ;# 
# 5926 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
MSEL0 equ 0E79h ;# 
# 6014 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
MSEL1 equ 0E7Ah ;# 
# 6102 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
MSEL2 equ 0E7Bh ;# 
# 6190 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
MSEL3 equ 0E7Ch ;# 
# 6278 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
BSEL0 equ 0E7Dh ;# 
# 6329 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
BIE0 equ 0E7Eh ;# 
# 6405 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXBIE equ 0E7Fh ;# 
# 6459 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0CON equ 0E80h ;# 
# 6721 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0SIDH equ 0E81h ;# 
# 6841 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0SIDL equ 0E82h ;# 
# 6958 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0EIDH equ 0E83h ;# 
# 7078 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0EIDL equ 0E84h ;# 
# 7198 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0DLC equ 0E85h ;# 
# 7327 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0D0 equ 0E86h ;# 
# 7397 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0D1 equ 0E87h ;# 
# 7467 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0D2 equ 0E88h ;# 
# 7537 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0D3 equ 0E89h ;# 
# 7607 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0D4 equ 0E8Ah ;# 
# 7677 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0D5 equ 0E8Bh ;# 
# 7747 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0D6 equ 0E8Ch ;# 
# 7817 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0D7 equ 0E8Dh ;# 
# 7887 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO9 equ 0E8Eh ;# 
# 7998 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO9 equ 0E8Fh ;# 
# 8090 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1CON equ 0E90h ;# 
# 8352 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1SIDH equ 0E91h ;# 
# 8472 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1SIDL equ 0E92h ;# 
# 8589 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1EIDH equ 0E93h ;# 
# 8709 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1EIDL equ 0E94h ;# 
# 8829 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1DLC equ 0E95h ;# 
# 8958 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1D0 equ 0E96h ;# 
# 9028 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1D1 equ 0E97h ;# 
# 9098 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1D2 equ 0E98h ;# 
# 9168 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1D3 equ 0E99h ;# 
# 9238 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1D4 equ 0E9Ah ;# 
# 9308 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1D5 equ 0E9Bh ;# 
# 9378 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1D6 equ 0E9Ch ;# 
# 9448 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1D7 equ 0E9Dh ;# 
# 9518 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO8 equ 0E9Eh ;# 
# 9629 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO8 equ 0E9Fh ;# 
# 9721 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2CON equ 0EA0h ;# 
# 9983 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2SIDH equ 0EA1h ;# 
# 10103 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2SIDL equ 0EA2h ;# 
# 10229 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2EIDH equ 0EA3h ;# 
# 10349 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2EIDL equ 0EA4h ;# 
# 10469 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2DLC equ 0EA5h ;# 
# 10598 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2D0 equ 0EA6h ;# 
# 10668 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2D1 equ 0EA7h ;# 
# 10738 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2D2 equ 0EA8h ;# 
# 10808 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2D3 equ 0EA9h ;# 
# 10878 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2D4 equ 0EAAh ;# 
# 10948 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2D5 equ 0EABh ;# 
# 11018 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2D6 equ 0EACh ;# 
# 11088 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2D7 equ 0EADh ;# 
# 11158 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO7 equ 0EAEh ;# 
# 11269 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO7 equ 0EAFh ;# 
# 11361 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3CON equ 0EB0h ;# 
# 11623 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3SIDH equ 0EB1h ;# 
# 11743 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3SIDL equ 0EB2h ;# 
# 11869 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3EIDH equ 0EB3h ;# 
# 11989 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3EIDL equ 0EB4h ;# 
# 12109 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3DLC equ 0EB5h ;# 
# 12238 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3D0 equ 0EB6h ;# 
# 12308 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3D1 equ 0EB7h ;# 
# 12378 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3D2 equ 0EB8h ;# 
# 12448 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3D3 equ 0EB9h ;# 
# 12518 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3D4 equ 0EBAh ;# 
# 12588 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3D5 equ 0EBBh ;# 
# 12658 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3D6 equ 0EBCh ;# 
# 12728 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3D7 equ 0EBDh ;# 
# 12798 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO6 equ 0EBEh ;# 
# 12909 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO6 equ 0EBFh ;# 
# 13001 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4CON equ 0EC0h ;# 
# 13263 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4SIDH equ 0EC1h ;# 
# 13383 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4SIDL equ 0EC2h ;# 
# 13509 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4EIDH equ 0EC3h ;# 
# 13629 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4EIDL equ 0EC4h ;# 
# 13749 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4DLC equ 0EC5h ;# 
# 13878 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4D0 equ 0EC6h ;# 
# 13948 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4D1 equ 0EC7h ;# 
# 14018 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4D2 equ 0EC8h ;# 
# 14088 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4D3 equ 0EC9h ;# 
# 14158 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4D4 equ 0ECAh ;# 
# 14228 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4D5 equ 0ECBh ;# 
# 14298 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4D6 equ 0ECCh ;# 
# 14368 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4D7 equ 0ECDh ;# 
# 14438 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO5 equ 0ECEh ;# 
# 14549 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO5 equ 0ECFh ;# 
# 14641 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5CON equ 0ED0h ;# 
# 14903 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5SIDH equ 0ED1h ;# 
# 15023 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5SIDL equ 0ED2h ;# 
# 15149 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5EIDH equ 0ED3h ;# 
# 15269 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5EIDL equ 0ED4h ;# 
# 15389 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5DLC equ 0ED5h ;# 
# 15518 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5D0 equ 0ED6h ;# 
# 15588 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5D1 equ 0ED7h ;# 
# 15658 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5D2 equ 0ED8h ;# 
# 15728 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5D3 equ 0ED9h ;# 
# 15798 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5D4 equ 0EDAh ;# 
# 15868 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5D5 equ 0EDBh ;# 
# 15938 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5D6 equ 0EDCh ;# 
# 16008 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5D7 equ 0EDDh ;# 
# 16078 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO4 equ 0EDEh ;# 
# 16189 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO4 equ 0EDFh ;# 
# 16281 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF0SIDH equ 0EE0h ;# 
# 16401 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF0SIDL equ 0EE1h ;# 
# 16508 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF0EIDH equ 0EE2h ;# 
# 16628 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF0EIDL equ 0EE3h ;# 
# 16748 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF1SIDH equ 0EE4h ;# 
# 16868 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF1SIDL equ 0EE5h ;# 
# 16975 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF1EIDH equ 0EE6h ;# 
# 17095 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF1EIDL equ 0EE7h ;# 
# 17215 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF2SIDH equ 0EE8h ;# 
# 17335 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF2SIDL equ 0EE9h ;# 
# 17442 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF2EIDH equ 0EEAh ;# 
# 17562 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF2EIDL equ 0EEBh ;# 
# 17682 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF3SIDH equ 0EECh ;# 
# 17802 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF3SIDL equ 0EEDh ;# 
# 17909 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF3EIDH equ 0EEEh ;# 
# 18029 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF3EIDL equ 0EEFh ;# 
# 18149 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF4SIDH equ 0EF0h ;# 
# 18269 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF4SIDL equ 0EF1h ;# 
# 18376 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF4EIDH equ 0EF2h ;# 
# 18496 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF4EIDL equ 0EF3h ;# 
# 18616 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF5SIDH equ 0EF4h ;# 
# 18736 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF5SIDL equ 0EF5h ;# 
# 18843 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF5EIDH equ 0EF6h ;# 
# 18963 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF5EIDL equ 0EF7h ;# 
# 19083 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXM0SIDH equ 0EF8h ;# 
# 19203 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXM0SIDL equ 0EF9h ;# 
# 19310 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXM0EIDH equ 0EFAh ;# 
# 19430 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXM0EIDL equ 0EFBh ;# 
# 19550 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXM1SIDH equ 0EFCh ;# 
# 19670 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXM1SIDL equ 0EFDh ;# 
# 19777 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXM1EIDH equ 0EFEh ;# 
# 19897 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXM1EIDL equ 0EFFh ;# 
# 20017 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2CON equ 0F00h ;# 
# 20127 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2SIDH equ 0F01h ;# 
# 20247 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2SIDL equ 0F02h ;# 
# 20359 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2EIDH equ 0F03h ;# 
# 20479 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2EIDL equ 0F04h ;# 
# 20599 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2DLC equ 0F05h ;# 
# 20685 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2D0 equ 0F06h ;# 
# 20755 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2D1 equ 0F07h ;# 
# 20825 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2D2 equ 0F08h ;# 
# 20895 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2D3 equ 0F09h ;# 
# 20965 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2D4 equ 0F0Ah ;# 
# 21035 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2D5 equ 0F0Bh ;# 
# 21105 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2D6 equ 0F0Ch ;# 
# 21175 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2D7 equ 0F0Dh ;# 
# 21245 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO3 equ 0F0Eh ;# 
# 21356 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO3 equ 0F0Fh ;# 
# 21448 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1CON equ 0F10h ;# 
# 21558 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1SIDH equ 0F11h ;# 
# 21678 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1SIDL equ 0F12h ;# 
# 21790 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1EIDH equ 0F13h ;# 
# 21910 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1EIDL equ 0F14h ;# 
# 22030 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1DLC equ 0F15h ;# 
# 22116 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1D0 equ 0F16h ;# 
# 22186 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1D1 equ 0F17h ;# 
# 22256 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1D2 equ 0F18h ;# 
# 22326 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1D3 equ 0F19h ;# 
# 22396 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1D4 equ 0F1Ah ;# 
# 22466 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1D5 equ 0F1Bh ;# 
# 22536 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1D6 equ 0F1Ch ;# 
# 22606 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1D7 equ 0F1Dh ;# 
# 22676 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO2 equ 0F1Eh ;# 
# 22787 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO2 equ 0F1Fh ;# 
# 22879 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0CON equ 0F20h ;# 
# 22989 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0SIDH equ 0F21h ;# 
# 23109 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0SIDL equ 0F22h ;# 
# 23221 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0EIDH equ 0F23h ;# 
# 23341 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0EIDL equ 0F24h ;# 
# 23461 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0DLC equ 0F25h ;# 
# 23547 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0D0 equ 0F26h ;# 
# 23617 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0D1 equ 0F27h ;# 
# 23687 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0D2 equ 0F28h ;# 
# 23757 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0D3 equ 0F29h ;# 
# 23827 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0D4 equ 0F2Ah ;# 
# 23897 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0D5 equ 0F2Bh ;# 
# 23967 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0D6 equ 0F2Ch ;# 
# 24037 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0D7 equ 0F2Dh ;# 
# 24107 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO1 equ 0F2Eh ;# 
# 24218 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO1 equ 0F2Fh ;# 
# 24310 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1CON equ 0F30h ;# 
# 24470 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1SIDH equ 0F31h ;# 
# 24590 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1SIDL equ 0F32h ;# 
# 24707 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1EIDH equ 0F33h ;# 
# 24827 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1EIDL equ 0F34h ;# 
# 24947 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1DLC equ 0F35h ;# 
# 25061 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1D0 equ 0F36h ;# 
# 25131 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1D1 equ 0F37h ;# 
# 25201 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1D2 equ 0F38h ;# 
# 25271 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1D3 equ 0F39h ;# 
# 25341 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1D4 equ 0F3Ah ;# 
# 25411 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1D5 equ 0F3Bh ;# 
# 25481 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1D6 equ 0F3Ch ;# 
# 25551 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1D7 equ 0F3Dh ;# 
# 25621 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO0 equ 0F3Eh ;# 
# 25732 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO0 equ 0F3Fh ;# 
# 25824 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PSPCON equ 0F46h ;# 
# 25863 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCP5CON equ 0F47h ;# 
# 25942 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR5 equ 0F48h ;# 
# 25949 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR5L equ 0F48h ;# 
# 25969 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR5H equ 0F49h ;# 
# 25989 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCP4CON equ 0F4Ah ;# 
# 26068 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR4 equ 0F4Bh ;# 
# 26075 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR4L equ 0F4Bh ;# 
# 26095 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR4H equ 0F4Ch ;# 
# 26115 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCP3CON equ 0F4Dh ;# 
# 26194 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR3 equ 0F4Eh ;# 
# 26201 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR3L equ 0F4Eh ;# 
# 26221 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR3H equ 0F4Fh ;# 
# 26241 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCP2CON equ 0F50h ;# 
# 26246 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ECCP2CON equ 0F50h ;# 
# 26397 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR2 equ 0F51h ;# 
# 26404 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR2L equ 0F51h ;# 
# 26424 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR2H equ 0F52h ;# 
# 26444 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CTMUICON equ 0F53h ;# 
# 26520 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CTMUCONL equ 0F54h ;# 
# 26598 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CTMUCONH equ 0F55h ;# 
# 26655 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PADCFG1 equ 0F56h ;# 
# 26696 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PMD2 equ 0F57h ;# 
# 26728 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PMD1 equ 0F58h ;# 
# 26798 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PMD0 equ 0F59h ;# 
# 26875 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
IOCB equ 0F5Ah ;# 
# 26914 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
WPUB equ 0F5Bh ;# 
# 26976 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ANCON1 equ 0F5Ch ;# 
# 27076 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ANCON0 equ 0F5Dh ;# 
# 27188 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CM2CON equ 0F5Eh ;# 
# 27193 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CM2CON1 equ 0F5Eh ;# 
# 27440 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CM1CON equ 0F5Fh ;# 
# 27445 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CM1CON1 equ 0F5Fh ;# 
# 27720 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0CON equ 0F60h ;# 
# 27904 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0SIDH equ 0F61h ;# 
# 28024 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0SIDL equ 0F62h ;# 
# 28141 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0EIDH equ 0F63h ;# 
# 28261 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0EIDL equ 0F64h ;# 
# 28381 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0DLC equ 0F65h ;# 
# 28495 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0D0 equ 0F66h ;# 
# 28565 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0D1 equ 0F67h ;# 
# 28635 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0D2 equ 0F68h ;# 
# 28705 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0D3 equ 0F69h ;# 
# 28775 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0D4 equ 0F6Ah ;# 
# 28845 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0D5 equ 0F6Bh ;# 
# 28915 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0D6 equ 0F6Ch ;# 
# 28985 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0D7 equ 0F6Dh ;# 
# 29055 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT equ 0F6Eh ;# 
# 29166 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON equ 0F6Fh ;# 
# 29258 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CIOCON equ 0F70h ;# 
# 29303 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
COMSTAT equ 0F71h ;# 
# 29398 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ECANCON equ 0F72h ;# 
# 29475 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
EEDATA equ 0F73h ;# 
# 29495 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
EEADR equ 0F74h ;# 
# 29515 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
EEADRH equ 0F75h ;# 
# 29535 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIE5 equ 0F76h ;# 
# 29618 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIR5 equ 0F77h ;# 
# 29701 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
IPR5 equ 0F78h ;# 
# 29811 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXREG2 equ 0F79h ;# 
# 29831 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RCREG2 equ 0F7Ah ;# 
# 29851 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SPBRG2 equ 0F7Bh ;# 
# 29871 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SPBRGH2 equ 0F7Ch ;# 
# 29891 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SPBRGH1 equ 0F7Dh ;# 
# 29911 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
EECON2 equ 0F7Eh ;# 
# 29931 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
EECON1 equ 0F7Fh ;# 
# 29997 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PORTA equ 0F80h ;# 
# 30076 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PORTB equ 0F81h ;# 
# 30147 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PORTC equ 0F82h ;# 
# 30233 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PORTD equ 0F83h ;# 
# 30304 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PORTE equ 0F84h ;# 
# 30403 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR4 equ 0F87h ;# 
# 30423 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
T4CON equ 0F88h ;# 
# 30494 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
LATA equ 0F89h ;# 
# 30596 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
LATB equ 0F8Ah ;# 
# 30708 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
LATC equ 0F8Bh ;# 
# 30820 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
LATD equ 0F8Ch ;# 
# 30932 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
LATE equ 0F8Dh ;# 
# 30984 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SLRCON equ 0F90h ;# 
# 31028 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ODCON equ 0F91h ;# 
# 31090 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TRISA equ 0F92h ;# 
# 31147 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TRISB equ 0F93h ;# 
# 31209 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TRISC equ 0F94h ;# 
# 31271 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TRISD equ 0F95h ;# 
# 31333 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TRISE equ 0F96h ;# 
# 31365 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPTMRS equ 0F99h ;# 
# 31409 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
REFOCON equ 0F9Ah ;# 
# 31474 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
OSCTUNE equ 0F9Bh ;# 
# 31544 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PSTR1CON equ 0F9Ch ;# 
# 31610 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIE1 equ 0F9Dh ;# 
# 31687 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIR1 equ 0F9Eh ;# 
# 31764 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
IPR1 equ 0F9Fh ;# 
# 31841 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIE2 equ 0FA0h ;# 
# 31895 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIR2 equ 0FA1h ;# 
# 31949 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
IPR2 equ 0FA2h ;# 
# 32003 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIE3 equ 0FA3h ;# 
# 32091 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIR3 equ 0FA4h ;# 
# 32152 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
IPR3 equ 0FA5h ;# 
# 32213 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RCSTA2 equ 0FA6h ;# 
# 32349 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
BAUDCON1 equ 0FA7h ;# 
# 32505 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
HLVDCON equ 0FA8h ;# 
# 32575 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PR4 equ 0FA9h ;# 
# 32595 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
T1GCON equ 0FAAh ;# 
# 32699 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RCSTA1 equ 0FABh ;# 
# 32704 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RCSTA equ 0FABh ;# 
# 33037 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXSTA1 equ 0FACh ;# 
# 33042 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXSTA equ 0FACh ;# 
# 33325 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXREG1 equ 0FADh ;# 
# 33330 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXREG equ 0FADh ;# 
# 33363 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RCREG1 equ 0FAEh ;# 
# 33368 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RCREG equ 0FAEh ;# 
# 33401 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SPBRG1 equ 0FAFh ;# 
# 33406 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SPBRG equ 0FAFh ;# 
# 33439 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
T3GCON equ 0FB0h ;# 
# 33543 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
T3CON equ 0FB1h ;# 
# 33654 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR3 equ 0FB2h ;# 
# 33661 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR3L equ 0FB2h ;# 
# 33681 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR3H equ 0FB3h ;# 
# 33701 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CMSTAT equ 0FB4h ;# 
# 33706 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CMSTATUS equ 0FB4h ;# 
# 33783 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CVRCON equ 0FB5h ;# 
# 33868 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIE4 equ 0FB6h ;# 
# 33925 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIR4 equ 0FB7h ;# 
# 33982 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
IPR4 equ 0FB8h ;# 
# 34047 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
BAUDCON2 equ 0FB9h ;# 
# 34179 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXSTA2 equ 0FBAh ;# 
# 34306 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCP1CON equ 0FBBh ;# 
# 34311 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ECCP1CON equ 0FBBh ;# 
# 34498 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR1 equ 0FBCh ;# 
# 34505 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR1L equ 0FBCh ;# 
# 34525 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR1H equ 0FBDh ;# 
# 34545 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ECCP1DEL equ 0FBEh ;# 
# 34550 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PWM1CON equ 0FBEh ;# 
# 34683 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ECCP1AS equ 0FBFh ;# 
# 34765 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ADCON2 equ 0FC0h ;# 
# 34836 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ADCON1 equ 0FC1h ;# 
# 34940 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ADCON0 equ 0FC2h ;# 
# 35065 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ADRES equ 0FC3h ;# 
# 35072 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ADRESL equ 0FC3h ;# 
# 35092 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ADRESH equ 0FC4h ;# 
# 35112 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SSPCON2 equ 0FC5h ;# 
# 35207 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SSPCON1 equ 0FC6h ;# 
# 35277 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SSPSTAT equ 0FC7h ;# 
# 35509 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SSPADD equ 0FC8h ;# 
# 35579 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SSPBUF equ 0FC9h ;# 
# 35599 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
T2CON equ 0FCAh ;# 
# 35670 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PR2 equ 0FCBh ;# 
# 35675 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
MEMCON equ 0FCBh ;# 
# 35796 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR2 equ 0FCCh ;# 
# 35816 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
T1CON equ 0FCDh ;# 
# 35918 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR1 equ 0FCEh ;# 
# 35925 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR1L equ 0FCEh ;# 
# 35945 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR1H equ 0FCFh ;# 
# 35965 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RCON equ 0FD0h ;# 
# 36118 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
WDTCON equ 0FD1h ;# 
# 36178 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
OSCCON2 equ 0FD2h ;# 
# 36250 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
OSCCON equ 0FD3h ;# 
# 36327 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
T0CON equ 0FD5h ;# 
# 36397 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR0 equ 0FD6h ;# 
# 36404 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR0L equ 0FD6h ;# 
# 36424 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR0H equ 0FD7h ;# 
# 36444 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
STATUS equ 0FD8h ;# 
# 36515 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
FSR2 equ 0FD9h ;# 
# 36522 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
FSR2L equ 0FD9h ;# 
# 36542 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
FSR2H equ 0FDAh ;# 
# 36562 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PLUSW2 equ 0FDBh ;# 
# 36582 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PREINC2 equ 0FDCh ;# 
# 36602 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
POSTDEC2 equ 0FDDh ;# 
# 36622 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
POSTINC2 equ 0FDEh ;# 
# 36642 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
INDF2 equ 0FDFh ;# 
# 36662 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
BSR equ 0FE0h ;# 
# 36682 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
FSR1 equ 0FE1h ;# 
# 36689 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
FSR1L equ 0FE1h ;# 
# 36709 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
FSR1H equ 0FE2h ;# 
# 36729 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PLUSW1 equ 0FE3h ;# 
# 36749 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PREINC1 equ 0FE4h ;# 
# 36769 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
POSTDEC1 equ 0FE5h ;# 
# 36789 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
POSTINC1 equ 0FE6h ;# 
# 36809 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
INDF1 equ 0FE7h ;# 
# 36829 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
WREG equ 0FE8h ;# 
# 36849 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
FSR0 equ 0FE9h ;# 
# 36856 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
FSR0L equ 0FE9h ;# 
# 36876 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
FSR0H equ 0FEAh ;# 
# 36896 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PLUSW0 equ 0FEBh ;# 
# 36916 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PREINC0 equ 0FECh ;# 
# 36936 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
POSTDEC0 equ 0FEDh ;# 
# 36956 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
POSTINC0 equ 0FEEh ;# 
# 36976 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
INDF0 equ 0FEFh ;# 
# 36996 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
INTCON3 equ 0FF0h ;# 
# 37108 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
INTCON2 equ 0FF1h ;# 
# 37201 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
INTCON equ 0FF2h ;# 
# 37206 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
INTCON1 equ 0FF2h ;# 
# 37433 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PROD equ 0FF3h ;# 
# 37440 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PRODL equ 0FF3h ;# 
# 37460 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PRODH equ 0FF4h ;# 
# 37480 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TABLAT equ 0FF5h ;# 
# 37502 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TBLPTR equ 0FF6h ;# 
# 37509 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TBLPTRL equ 0FF6h ;# 
# 37529 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TBLPTRH equ 0FF7h ;# 
# 37549 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TBLPTRU equ 0FF8h ;# 
# 37571 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PCLAT equ 0FF9h ;# 
# 37578 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PC equ 0FF9h ;# 
# 37585 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PCL equ 0FF9h ;# 
# 37605 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PCLATH equ 0FFAh ;# 
# 37625 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PCLATU equ 0FFBh ;# 
# 37645 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
STKPTR equ 0FFCh ;# 
# 37719 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TOS equ 0FFDh ;# 
# 37726 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TOSL equ 0FFDh ;# 
# 37746 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TOSH equ 0FFEh ;# 
# 37766 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TOSU equ 0FFFh ;# 
# 54 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXERRCNT equ 0E41h ;# 
# 124 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXERRCNT equ 0E42h ;# 
# 194 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
BRGCON1 equ 0E43h ;# 
# 270 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
BRGCON2 equ 0E44h ;# 
# 355 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
BRGCON3 equ 0E45h ;# 
# 408 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFCON0 equ 0E46h ;# 
# 470 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFCON1 equ 0E47h ;# 
# 532 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF6SIDH equ 0E48h ;# 
# 652 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF6SIDL equ 0E49h ;# 
# 759 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF6EIDH equ 0E4Ah ;# 
# 879 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF6EIDL equ 0E4Bh ;# 
# 999 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF7SIDH equ 0E4Ch ;# 
# 1119 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF7SIDL equ 0E4Dh ;# 
# 1226 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF7EIDH equ 0E4Eh ;# 
# 1346 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF7EIDL equ 0E4Fh ;# 
# 1466 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF8SIDH equ 0E50h ;# 
# 1586 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF8SIDL equ 0E51h ;# 
# 1693 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF8EIDH equ 0E52h ;# 
# 1813 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF8EIDL equ 0E53h ;# 
# 1933 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF9SIDH equ 0E54h ;# 
# 2053 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF9SIDL equ 0E55h ;# 
# 2160 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF9EIDH equ 0E56h ;# 
# 2280 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF9EIDL equ 0E57h ;# 
# 2400 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF10SIDH equ 0E58h ;# 
# 2520 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF10SIDL equ 0E59h ;# 
# 2627 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF10EIDH equ 0E5Ah ;# 
# 2747 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF10EIDL equ 0E5Bh ;# 
# 2867 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF11SIDH equ 0E5Ch ;# 
# 2987 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF11SIDL equ 0E5Dh ;# 
# 3094 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF11EIDH equ 0E5Eh ;# 
# 3214 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF11EIDL equ 0E5Fh ;# 
# 3334 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF12SIDH equ 0E60h ;# 
# 3454 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF12SIDL equ 0E61h ;# 
# 3561 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF12EIDH equ 0E62h ;# 
# 3681 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF12EIDL equ 0E63h ;# 
# 3801 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF13SIDH equ 0E64h ;# 
# 3921 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF13SIDL equ 0E65h ;# 
# 4028 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF13EIDH equ 0E66h ;# 
# 4148 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF13EIDL equ 0E67h ;# 
# 4268 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF14SIDH equ 0E68h ;# 
# 4388 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF14SIDL equ 0E69h ;# 
# 4495 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF14EIDH equ 0E6Ah ;# 
# 4615 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF14EIDL equ 0E6Bh ;# 
# 4735 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF15SIDH equ 0E6Ch ;# 
# 4855 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF15SIDL equ 0E6Dh ;# 
# 4962 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF15EIDH equ 0E6Eh ;# 
# 5082 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF15EIDL equ 0E6Fh ;# 
# 5202 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SDFLC equ 0E70h ;# 
# 5254 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFBCON0 equ 0E71h ;# 
# 5338 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFBCON1 equ 0E72h ;# 
# 5422 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFBCON2 equ 0E73h ;# 
# 5506 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFBCON3 equ 0E74h ;# 
# 5590 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFBCON4 equ 0E75h ;# 
# 5674 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFBCON5 equ 0E76h ;# 
# 5758 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFBCON6 equ 0E77h ;# 
# 5842 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFBCON7 equ 0E78h ;# 
# 5926 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
MSEL0 equ 0E79h ;# 
# 6014 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
MSEL1 equ 0E7Ah ;# 
# 6102 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
MSEL2 equ 0E7Bh ;# 
# 6190 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
MSEL3 equ 0E7Ch ;# 
# 6278 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
BSEL0 equ 0E7Dh ;# 
# 6329 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
BIE0 equ 0E7Eh ;# 
# 6405 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXBIE equ 0E7Fh ;# 
# 6459 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0CON equ 0E80h ;# 
# 6721 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0SIDH equ 0E81h ;# 
# 6841 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0SIDL equ 0E82h ;# 
# 6958 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0EIDH equ 0E83h ;# 
# 7078 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0EIDL equ 0E84h ;# 
# 7198 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0DLC equ 0E85h ;# 
# 7327 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0D0 equ 0E86h ;# 
# 7397 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0D1 equ 0E87h ;# 
# 7467 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0D2 equ 0E88h ;# 
# 7537 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0D3 equ 0E89h ;# 
# 7607 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0D4 equ 0E8Ah ;# 
# 7677 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0D5 equ 0E8Bh ;# 
# 7747 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0D6 equ 0E8Ch ;# 
# 7817 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0D7 equ 0E8Dh ;# 
# 7887 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO9 equ 0E8Eh ;# 
# 7998 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO9 equ 0E8Fh ;# 
# 8090 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1CON equ 0E90h ;# 
# 8352 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1SIDH equ 0E91h ;# 
# 8472 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1SIDL equ 0E92h ;# 
# 8589 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1EIDH equ 0E93h ;# 
# 8709 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1EIDL equ 0E94h ;# 
# 8829 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1DLC equ 0E95h ;# 
# 8958 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1D0 equ 0E96h ;# 
# 9028 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1D1 equ 0E97h ;# 
# 9098 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1D2 equ 0E98h ;# 
# 9168 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1D3 equ 0E99h ;# 
# 9238 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1D4 equ 0E9Ah ;# 
# 9308 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1D5 equ 0E9Bh ;# 
# 9378 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1D6 equ 0E9Ch ;# 
# 9448 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1D7 equ 0E9Dh ;# 
# 9518 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO8 equ 0E9Eh ;# 
# 9629 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO8 equ 0E9Fh ;# 
# 9721 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2CON equ 0EA0h ;# 
# 9983 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2SIDH equ 0EA1h ;# 
# 10103 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2SIDL equ 0EA2h ;# 
# 10229 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2EIDH equ 0EA3h ;# 
# 10349 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2EIDL equ 0EA4h ;# 
# 10469 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2DLC equ 0EA5h ;# 
# 10598 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2D0 equ 0EA6h ;# 
# 10668 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2D1 equ 0EA7h ;# 
# 10738 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2D2 equ 0EA8h ;# 
# 10808 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2D3 equ 0EA9h ;# 
# 10878 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2D4 equ 0EAAh ;# 
# 10948 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2D5 equ 0EABh ;# 
# 11018 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2D6 equ 0EACh ;# 
# 11088 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2D7 equ 0EADh ;# 
# 11158 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO7 equ 0EAEh ;# 
# 11269 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO7 equ 0EAFh ;# 
# 11361 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3CON equ 0EB0h ;# 
# 11623 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3SIDH equ 0EB1h ;# 
# 11743 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3SIDL equ 0EB2h ;# 
# 11869 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3EIDH equ 0EB3h ;# 
# 11989 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3EIDL equ 0EB4h ;# 
# 12109 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3DLC equ 0EB5h ;# 
# 12238 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3D0 equ 0EB6h ;# 
# 12308 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3D1 equ 0EB7h ;# 
# 12378 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3D2 equ 0EB8h ;# 
# 12448 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3D3 equ 0EB9h ;# 
# 12518 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3D4 equ 0EBAh ;# 
# 12588 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3D5 equ 0EBBh ;# 
# 12658 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3D6 equ 0EBCh ;# 
# 12728 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3D7 equ 0EBDh ;# 
# 12798 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO6 equ 0EBEh ;# 
# 12909 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO6 equ 0EBFh ;# 
# 13001 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4CON equ 0EC0h ;# 
# 13263 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4SIDH equ 0EC1h ;# 
# 13383 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4SIDL equ 0EC2h ;# 
# 13509 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4EIDH equ 0EC3h ;# 
# 13629 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4EIDL equ 0EC4h ;# 
# 13749 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4DLC equ 0EC5h ;# 
# 13878 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4D0 equ 0EC6h ;# 
# 13948 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4D1 equ 0EC7h ;# 
# 14018 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4D2 equ 0EC8h ;# 
# 14088 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4D3 equ 0EC9h ;# 
# 14158 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4D4 equ 0ECAh ;# 
# 14228 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4D5 equ 0ECBh ;# 
# 14298 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4D6 equ 0ECCh ;# 
# 14368 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4D7 equ 0ECDh ;# 
# 14438 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO5 equ 0ECEh ;# 
# 14549 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO5 equ 0ECFh ;# 
# 14641 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5CON equ 0ED0h ;# 
# 14903 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5SIDH equ 0ED1h ;# 
# 15023 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5SIDL equ 0ED2h ;# 
# 15149 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5EIDH equ 0ED3h ;# 
# 15269 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5EIDL equ 0ED4h ;# 
# 15389 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5DLC equ 0ED5h ;# 
# 15518 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5D0 equ 0ED6h ;# 
# 15588 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5D1 equ 0ED7h ;# 
# 15658 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5D2 equ 0ED8h ;# 
# 15728 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5D3 equ 0ED9h ;# 
# 15798 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5D4 equ 0EDAh ;# 
# 15868 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5D5 equ 0EDBh ;# 
# 15938 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5D6 equ 0EDCh ;# 
# 16008 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5D7 equ 0EDDh ;# 
# 16078 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO4 equ 0EDEh ;# 
# 16189 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO4 equ 0EDFh ;# 
# 16281 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF0SIDH equ 0EE0h ;# 
# 16401 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF0SIDL equ 0EE1h ;# 
# 16508 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF0EIDH equ 0EE2h ;# 
# 16628 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF0EIDL equ 0EE3h ;# 
# 16748 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF1SIDH equ 0EE4h ;# 
# 16868 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF1SIDL equ 0EE5h ;# 
# 16975 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF1EIDH equ 0EE6h ;# 
# 17095 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF1EIDL equ 0EE7h ;# 
# 17215 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF2SIDH equ 0EE8h ;# 
# 17335 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF2SIDL equ 0EE9h ;# 
# 17442 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF2EIDH equ 0EEAh ;# 
# 17562 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF2EIDL equ 0EEBh ;# 
# 17682 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF3SIDH equ 0EECh ;# 
# 17802 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF3SIDL equ 0EEDh ;# 
# 17909 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF3EIDH equ 0EEEh ;# 
# 18029 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF3EIDL equ 0EEFh ;# 
# 18149 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF4SIDH equ 0EF0h ;# 
# 18269 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF4SIDL equ 0EF1h ;# 
# 18376 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF4EIDH equ 0EF2h ;# 
# 18496 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF4EIDL equ 0EF3h ;# 
# 18616 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF5SIDH equ 0EF4h ;# 
# 18736 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF5SIDL equ 0EF5h ;# 
# 18843 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF5EIDH equ 0EF6h ;# 
# 18963 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF5EIDL equ 0EF7h ;# 
# 19083 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXM0SIDH equ 0EF8h ;# 
# 19203 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXM0SIDL equ 0EF9h ;# 
# 19310 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXM0EIDH equ 0EFAh ;# 
# 19430 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXM0EIDL equ 0EFBh ;# 
# 19550 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXM1SIDH equ 0EFCh ;# 
# 19670 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXM1SIDL equ 0EFDh ;# 
# 19777 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXM1EIDH equ 0EFEh ;# 
# 19897 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXM1EIDL equ 0EFFh ;# 
# 20017 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2CON equ 0F00h ;# 
# 20127 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2SIDH equ 0F01h ;# 
# 20247 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2SIDL equ 0F02h ;# 
# 20359 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2EIDH equ 0F03h ;# 
# 20479 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2EIDL equ 0F04h ;# 
# 20599 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2DLC equ 0F05h ;# 
# 20685 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2D0 equ 0F06h ;# 
# 20755 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2D1 equ 0F07h ;# 
# 20825 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2D2 equ 0F08h ;# 
# 20895 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2D3 equ 0F09h ;# 
# 20965 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2D4 equ 0F0Ah ;# 
# 21035 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2D5 equ 0F0Bh ;# 
# 21105 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2D6 equ 0F0Ch ;# 
# 21175 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2D7 equ 0F0Dh ;# 
# 21245 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO3 equ 0F0Eh ;# 
# 21356 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO3 equ 0F0Fh ;# 
# 21448 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1CON equ 0F10h ;# 
# 21558 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1SIDH equ 0F11h ;# 
# 21678 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1SIDL equ 0F12h ;# 
# 21790 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1EIDH equ 0F13h ;# 
# 21910 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1EIDL equ 0F14h ;# 
# 22030 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1DLC equ 0F15h ;# 
# 22116 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1D0 equ 0F16h ;# 
# 22186 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1D1 equ 0F17h ;# 
# 22256 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1D2 equ 0F18h ;# 
# 22326 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1D3 equ 0F19h ;# 
# 22396 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1D4 equ 0F1Ah ;# 
# 22466 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1D5 equ 0F1Bh ;# 
# 22536 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1D6 equ 0F1Ch ;# 
# 22606 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1D7 equ 0F1Dh ;# 
# 22676 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO2 equ 0F1Eh ;# 
# 22787 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO2 equ 0F1Fh ;# 
# 22879 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0CON equ 0F20h ;# 
# 22989 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0SIDH equ 0F21h ;# 
# 23109 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0SIDL equ 0F22h ;# 
# 23221 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0EIDH equ 0F23h ;# 
# 23341 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0EIDL equ 0F24h ;# 
# 23461 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0DLC equ 0F25h ;# 
# 23547 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0D0 equ 0F26h ;# 
# 23617 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0D1 equ 0F27h ;# 
# 23687 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0D2 equ 0F28h ;# 
# 23757 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0D3 equ 0F29h ;# 
# 23827 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0D4 equ 0F2Ah ;# 
# 23897 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0D5 equ 0F2Bh ;# 
# 23967 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0D6 equ 0F2Ch ;# 
# 24037 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0D7 equ 0F2Dh ;# 
# 24107 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO1 equ 0F2Eh ;# 
# 24218 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO1 equ 0F2Fh ;# 
# 24310 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1CON equ 0F30h ;# 
# 24470 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1SIDH equ 0F31h ;# 
# 24590 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1SIDL equ 0F32h ;# 
# 24707 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1EIDH equ 0F33h ;# 
# 24827 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1EIDL equ 0F34h ;# 
# 24947 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1DLC equ 0F35h ;# 
# 25061 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1D0 equ 0F36h ;# 
# 25131 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1D1 equ 0F37h ;# 
# 25201 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1D2 equ 0F38h ;# 
# 25271 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1D3 equ 0F39h ;# 
# 25341 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1D4 equ 0F3Ah ;# 
# 25411 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1D5 equ 0F3Bh ;# 
# 25481 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1D6 equ 0F3Ch ;# 
# 25551 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1D7 equ 0F3Dh ;# 
# 25621 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO0 equ 0F3Eh ;# 
# 25732 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO0 equ 0F3Fh ;# 
# 25824 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PSPCON equ 0F46h ;# 
# 25863 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCP5CON equ 0F47h ;# 
# 25942 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR5 equ 0F48h ;# 
# 25949 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR5L equ 0F48h ;# 
# 25969 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR5H equ 0F49h ;# 
# 25989 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCP4CON equ 0F4Ah ;# 
# 26068 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR4 equ 0F4Bh ;# 
# 26075 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR4L equ 0F4Bh ;# 
# 26095 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR4H equ 0F4Ch ;# 
# 26115 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCP3CON equ 0F4Dh ;# 
# 26194 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR3 equ 0F4Eh ;# 
# 26201 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR3L equ 0F4Eh ;# 
# 26221 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR3H equ 0F4Fh ;# 
# 26241 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCP2CON equ 0F50h ;# 
# 26246 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ECCP2CON equ 0F50h ;# 
# 26397 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR2 equ 0F51h ;# 
# 26404 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR2L equ 0F51h ;# 
# 26424 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR2H equ 0F52h ;# 
# 26444 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CTMUICON equ 0F53h ;# 
# 26520 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CTMUCONL equ 0F54h ;# 
# 26598 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CTMUCONH equ 0F55h ;# 
# 26655 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PADCFG1 equ 0F56h ;# 
# 26696 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PMD2 equ 0F57h ;# 
# 26728 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PMD1 equ 0F58h ;# 
# 26798 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PMD0 equ 0F59h ;# 
# 26875 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
IOCB equ 0F5Ah ;# 
# 26914 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
WPUB equ 0F5Bh ;# 
# 26976 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ANCON1 equ 0F5Ch ;# 
# 27076 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ANCON0 equ 0F5Dh ;# 
# 27188 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CM2CON equ 0F5Eh ;# 
# 27193 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CM2CON1 equ 0F5Eh ;# 
# 27440 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CM1CON equ 0F5Fh ;# 
# 27445 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CM1CON1 equ 0F5Fh ;# 
# 27720 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0CON equ 0F60h ;# 
# 27904 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0SIDH equ 0F61h ;# 
# 28024 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0SIDL equ 0F62h ;# 
# 28141 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0EIDH equ 0F63h ;# 
# 28261 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0EIDL equ 0F64h ;# 
# 28381 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0DLC equ 0F65h ;# 
# 28495 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0D0 equ 0F66h ;# 
# 28565 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0D1 equ 0F67h ;# 
# 28635 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0D2 equ 0F68h ;# 
# 28705 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0D3 equ 0F69h ;# 
# 28775 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0D4 equ 0F6Ah ;# 
# 28845 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0D5 equ 0F6Bh ;# 
# 28915 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0D6 equ 0F6Ch ;# 
# 28985 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0D7 equ 0F6Dh ;# 
# 29055 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT equ 0F6Eh ;# 
# 29166 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON equ 0F6Fh ;# 
# 29258 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CIOCON equ 0F70h ;# 
# 29303 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
COMSTAT equ 0F71h ;# 
# 29398 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ECANCON equ 0F72h ;# 
# 29475 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
EEDATA equ 0F73h ;# 
# 29495 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
EEADR equ 0F74h ;# 
# 29515 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
EEADRH equ 0F75h ;# 
# 29535 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIE5 equ 0F76h ;# 
# 29618 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIR5 equ 0F77h ;# 
# 29701 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
IPR5 equ 0F78h ;# 
# 29811 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXREG2 equ 0F79h ;# 
# 29831 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RCREG2 equ 0F7Ah ;# 
# 29851 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SPBRG2 equ 0F7Bh ;# 
# 29871 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SPBRGH2 equ 0F7Ch ;# 
# 29891 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SPBRGH1 equ 0F7Dh ;# 
# 29911 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
EECON2 equ 0F7Eh ;# 
# 29931 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
EECON1 equ 0F7Fh ;# 
# 29997 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PORTA equ 0F80h ;# 
# 30076 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PORTB equ 0F81h ;# 
# 30147 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PORTC equ 0F82h ;# 
# 30233 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PORTD equ 0F83h ;# 
# 30304 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PORTE equ 0F84h ;# 
# 30403 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR4 equ 0F87h ;# 
# 30423 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
T4CON equ 0F88h ;# 
# 30494 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
LATA equ 0F89h ;# 
# 30596 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
LATB equ 0F8Ah ;# 
# 30708 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
LATC equ 0F8Bh ;# 
# 30820 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
LATD equ 0F8Ch ;# 
# 30932 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
LATE equ 0F8Dh ;# 
# 30984 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SLRCON equ 0F90h ;# 
# 31028 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ODCON equ 0F91h ;# 
# 31090 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TRISA equ 0F92h ;# 
# 31147 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TRISB equ 0F93h ;# 
# 31209 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TRISC equ 0F94h ;# 
# 31271 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TRISD equ 0F95h ;# 
# 31333 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TRISE equ 0F96h ;# 
# 31365 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPTMRS equ 0F99h ;# 
# 31409 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
REFOCON equ 0F9Ah ;# 
# 31474 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
OSCTUNE equ 0F9Bh ;# 
# 31544 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PSTR1CON equ 0F9Ch ;# 
# 31610 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIE1 equ 0F9Dh ;# 
# 31687 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIR1 equ 0F9Eh ;# 
# 31764 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
IPR1 equ 0F9Fh ;# 
# 31841 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIE2 equ 0FA0h ;# 
# 31895 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIR2 equ 0FA1h ;# 
# 31949 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
IPR2 equ 0FA2h ;# 
# 32003 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIE3 equ 0FA3h ;# 
# 32091 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIR3 equ 0FA4h ;# 
# 32152 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
IPR3 equ 0FA5h ;# 
# 32213 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RCSTA2 equ 0FA6h ;# 
# 32349 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
BAUDCON1 equ 0FA7h ;# 
# 32505 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
HLVDCON equ 0FA8h ;# 
# 32575 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PR4 equ 0FA9h ;# 
# 32595 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
T1GCON equ 0FAAh ;# 
# 32699 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RCSTA1 equ 0FABh ;# 
# 32704 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RCSTA equ 0FABh ;# 
# 33037 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXSTA1 equ 0FACh ;# 
# 33042 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXSTA equ 0FACh ;# 
# 33325 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXREG1 equ 0FADh ;# 
# 33330 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXREG equ 0FADh ;# 
# 33363 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RCREG1 equ 0FAEh ;# 
# 33368 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RCREG equ 0FAEh ;# 
# 33401 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SPBRG1 equ 0FAFh ;# 
# 33406 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SPBRG equ 0FAFh ;# 
# 33439 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
T3GCON equ 0FB0h ;# 
# 33543 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
T3CON equ 0FB1h ;# 
# 33654 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR3 equ 0FB2h ;# 
# 33661 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR3L equ 0FB2h ;# 
# 33681 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR3H equ 0FB3h ;# 
# 33701 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CMSTAT equ 0FB4h ;# 
# 33706 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CMSTATUS equ 0FB4h ;# 
# 33783 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CVRCON equ 0FB5h ;# 
# 33868 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIE4 equ 0FB6h ;# 
# 33925 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIR4 equ 0FB7h ;# 
# 33982 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
IPR4 equ 0FB8h ;# 
# 34047 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
BAUDCON2 equ 0FB9h ;# 
# 34179 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXSTA2 equ 0FBAh ;# 
# 34306 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCP1CON equ 0FBBh ;# 
# 34311 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ECCP1CON equ 0FBBh ;# 
# 34498 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR1 equ 0FBCh ;# 
# 34505 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR1L equ 0FBCh ;# 
# 34525 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR1H equ 0FBDh ;# 
# 34545 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ECCP1DEL equ 0FBEh ;# 
# 34550 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PWM1CON equ 0FBEh ;# 
# 34683 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ECCP1AS equ 0FBFh ;# 
# 34765 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ADCON2 equ 0FC0h ;# 
# 34836 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ADCON1 equ 0FC1h ;# 
# 34940 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ADCON0 equ 0FC2h ;# 
# 35065 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ADRES equ 0FC3h ;# 
# 35072 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ADRESL equ 0FC3h ;# 
# 35092 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ADRESH equ 0FC4h ;# 
# 35112 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SSPCON2 equ 0FC5h ;# 
# 35207 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SSPCON1 equ 0FC6h ;# 
# 35277 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SSPSTAT equ 0FC7h ;# 
# 35509 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SSPADD equ 0FC8h ;# 
# 35579 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SSPBUF equ 0FC9h ;# 
# 35599 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
T2CON equ 0FCAh ;# 
# 35670 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PR2 equ 0FCBh ;# 
# 35675 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
MEMCON equ 0FCBh ;# 
# 35796 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR2 equ 0FCCh ;# 
# 35816 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
T1CON equ 0FCDh ;# 
# 35918 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR1 equ 0FCEh ;# 
# 35925 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR1L equ 0FCEh ;# 
# 35945 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR1H equ 0FCFh ;# 
# 35965 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RCON equ 0FD0h ;# 
# 36118 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
WDTCON equ 0FD1h ;# 
# 36178 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
OSCCON2 equ 0FD2h ;# 
# 36250 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
OSCCON equ 0FD3h ;# 
# 36327 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
T0CON equ 0FD5h ;# 
# 36397 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR0 equ 0FD6h ;# 
# 36404 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR0L equ 0FD6h ;# 
# 36424 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR0H equ 0FD7h ;# 
# 36444 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
STATUS equ 0FD8h ;# 
# 36515 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
FSR2 equ 0FD9h ;# 
# 36522 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
FSR2L equ 0FD9h ;# 
# 36542 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
FSR2H equ 0FDAh ;# 
# 36562 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PLUSW2 equ 0FDBh ;# 
# 36582 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PREINC2 equ 0FDCh ;# 
# 36602 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
POSTDEC2 equ 0FDDh ;# 
# 36622 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
POSTINC2 equ 0FDEh ;# 
# 36642 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
INDF2 equ 0FDFh ;# 
# 36662 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
BSR equ 0FE0h ;# 
# 36682 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
FSR1 equ 0FE1h ;# 
# 36689 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
FSR1L equ 0FE1h ;# 
# 36709 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
FSR1H equ 0FE2h ;# 
# 36729 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PLUSW1 equ 0FE3h ;# 
# 36749 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PREINC1 equ 0FE4h ;# 
# 36769 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
POSTDEC1 equ 0FE5h ;# 
# 36789 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
POSTINC1 equ 0FE6h ;# 
# 36809 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
INDF1 equ 0FE7h ;# 
# 36829 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
WREG equ 0FE8h ;# 
# 36849 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
FSR0 equ 0FE9h ;# 
# 36856 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
FSR0L equ 0FE9h ;# 
# 36876 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
FSR0H equ 0FEAh ;# 
# 36896 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PLUSW0 equ 0FEBh ;# 
# 36916 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PREINC0 equ 0FECh ;# 
# 36936 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
POSTDEC0 equ 0FEDh ;# 
# 36956 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
POSTINC0 equ 0FEEh ;# 
# 36976 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
INDF0 equ 0FEFh ;# 
# 36996 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
INTCON3 equ 0FF0h ;# 
# 37108 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
INTCON2 equ 0FF1h ;# 
# 37201 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
INTCON equ 0FF2h ;# 
# 37206 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
INTCON1 equ 0FF2h ;# 
# 37433 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PROD equ 0FF3h ;# 
# 37440 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PRODL equ 0FF3h ;# 
# 37460 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PRODH equ 0FF4h ;# 
# 37480 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TABLAT equ 0FF5h ;# 
# 37502 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TBLPTR equ 0FF6h ;# 
# 37509 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TBLPTRL equ 0FF6h ;# 
# 37529 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TBLPTRH equ 0FF7h ;# 
# 37549 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TBLPTRU equ 0FF8h ;# 
# 37571 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PCLAT equ 0FF9h ;# 
# 37578 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PC equ 0FF9h ;# 
# 37585 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PCL equ 0FF9h ;# 
# 37605 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PCLATH equ 0FFAh ;# 
# 37625 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PCLATU equ 0FFBh ;# 
# 37645 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
STKPTR equ 0FFCh ;# 
# 37719 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TOS equ 0FFDh ;# 
# 37726 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TOSL equ 0FFDh ;# 
# 37746 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TOSH equ 0FFEh ;# 
# 37766 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TOSU equ 0FFFh ;# 
# 54 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXERRCNT equ 0E41h ;# 
# 124 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXERRCNT equ 0E42h ;# 
# 194 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
BRGCON1 equ 0E43h ;# 
# 270 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
BRGCON2 equ 0E44h ;# 
# 355 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
BRGCON3 equ 0E45h ;# 
# 408 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFCON0 equ 0E46h ;# 
# 470 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFCON1 equ 0E47h ;# 
# 532 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF6SIDH equ 0E48h ;# 
# 652 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF6SIDL equ 0E49h ;# 
# 759 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF6EIDH equ 0E4Ah ;# 
# 879 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF6EIDL equ 0E4Bh ;# 
# 999 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF7SIDH equ 0E4Ch ;# 
# 1119 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF7SIDL equ 0E4Dh ;# 
# 1226 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF7EIDH equ 0E4Eh ;# 
# 1346 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF7EIDL equ 0E4Fh ;# 
# 1466 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF8SIDH equ 0E50h ;# 
# 1586 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF8SIDL equ 0E51h ;# 
# 1693 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF8EIDH equ 0E52h ;# 
# 1813 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF8EIDL equ 0E53h ;# 
# 1933 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF9SIDH equ 0E54h ;# 
# 2053 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF9SIDL equ 0E55h ;# 
# 2160 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF9EIDH equ 0E56h ;# 
# 2280 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF9EIDL equ 0E57h ;# 
# 2400 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF10SIDH equ 0E58h ;# 
# 2520 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF10SIDL equ 0E59h ;# 
# 2627 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF10EIDH equ 0E5Ah ;# 
# 2747 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF10EIDL equ 0E5Bh ;# 
# 2867 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF11SIDH equ 0E5Ch ;# 
# 2987 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF11SIDL equ 0E5Dh ;# 
# 3094 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF11EIDH equ 0E5Eh ;# 
# 3214 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF11EIDL equ 0E5Fh ;# 
# 3334 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF12SIDH equ 0E60h ;# 
# 3454 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF12SIDL equ 0E61h ;# 
# 3561 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF12EIDH equ 0E62h ;# 
# 3681 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF12EIDL equ 0E63h ;# 
# 3801 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF13SIDH equ 0E64h ;# 
# 3921 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF13SIDL equ 0E65h ;# 
# 4028 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF13EIDH equ 0E66h ;# 
# 4148 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF13EIDL equ 0E67h ;# 
# 4268 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF14SIDH equ 0E68h ;# 
# 4388 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF14SIDL equ 0E69h ;# 
# 4495 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF14EIDH equ 0E6Ah ;# 
# 4615 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF14EIDL equ 0E6Bh ;# 
# 4735 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF15SIDH equ 0E6Ch ;# 
# 4855 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF15SIDL equ 0E6Dh ;# 
# 4962 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF15EIDH equ 0E6Eh ;# 
# 5082 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF15EIDL equ 0E6Fh ;# 
# 5202 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SDFLC equ 0E70h ;# 
# 5254 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFBCON0 equ 0E71h ;# 
# 5338 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFBCON1 equ 0E72h ;# 
# 5422 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFBCON2 equ 0E73h ;# 
# 5506 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFBCON3 equ 0E74h ;# 
# 5590 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFBCON4 equ 0E75h ;# 
# 5674 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFBCON5 equ 0E76h ;# 
# 5758 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFBCON6 equ 0E77h ;# 
# 5842 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFBCON7 equ 0E78h ;# 
# 5926 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
MSEL0 equ 0E79h ;# 
# 6014 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
MSEL1 equ 0E7Ah ;# 
# 6102 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
MSEL2 equ 0E7Bh ;# 
# 6190 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
MSEL3 equ 0E7Ch ;# 
# 6278 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
BSEL0 equ 0E7Dh ;# 
# 6329 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
BIE0 equ 0E7Eh ;# 
# 6405 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXBIE equ 0E7Fh ;# 
# 6459 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0CON equ 0E80h ;# 
# 6721 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0SIDH equ 0E81h ;# 
# 6841 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0SIDL equ 0E82h ;# 
# 6958 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0EIDH equ 0E83h ;# 
# 7078 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0EIDL equ 0E84h ;# 
# 7198 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0DLC equ 0E85h ;# 
# 7327 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0D0 equ 0E86h ;# 
# 7397 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0D1 equ 0E87h ;# 
# 7467 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0D2 equ 0E88h ;# 
# 7537 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0D3 equ 0E89h ;# 
# 7607 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0D4 equ 0E8Ah ;# 
# 7677 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0D5 equ 0E8Bh ;# 
# 7747 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0D6 equ 0E8Ch ;# 
# 7817 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0D7 equ 0E8Dh ;# 
# 7887 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO9 equ 0E8Eh ;# 
# 7998 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO9 equ 0E8Fh ;# 
# 8090 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1CON equ 0E90h ;# 
# 8352 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1SIDH equ 0E91h ;# 
# 8472 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1SIDL equ 0E92h ;# 
# 8589 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1EIDH equ 0E93h ;# 
# 8709 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1EIDL equ 0E94h ;# 
# 8829 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1DLC equ 0E95h ;# 
# 8958 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1D0 equ 0E96h ;# 
# 9028 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1D1 equ 0E97h ;# 
# 9098 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1D2 equ 0E98h ;# 
# 9168 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1D3 equ 0E99h ;# 
# 9238 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1D4 equ 0E9Ah ;# 
# 9308 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1D5 equ 0E9Bh ;# 
# 9378 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1D6 equ 0E9Ch ;# 
# 9448 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1D7 equ 0E9Dh ;# 
# 9518 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO8 equ 0E9Eh ;# 
# 9629 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO8 equ 0E9Fh ;# 
# 9721 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2CON equ 0EA0h ;# 
# 9983 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2SIDH equ 0EA1h ;# 
# 10103 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2SIDL equ 0EA2h ;# 
# 10229 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2EIDH equ 0EA3h ;# 
# 10349 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2EIDL equ 0EA4h ;# 
# 10469 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2DLC equ 0EA5h ;# 
# 10598 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2D0 equ 0EA6h ;# 
# 10668 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2D1 equ 0EA7h ;# 
# 10738 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2D2 equ 0EA8h ;# 
# 10808 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2D3 equ 0EA9h ;# 
# 10878 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2D4 equ 0EAAh ;# 
# 10948 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2D5 equ 0EABh ;# 
# 11018 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2D6 equ 0EACh ;# 
# 11088 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2D7 equ 0EADh ;# 
# 11158 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO7 equ 0EAEh ;# 
# 11269 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO7 equ 0EAFh ;# 
# 11361 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3CON equ 0EB0h ;# 
# 11623 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3SIDH equ 0EB1h ;# 
# 11743 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3SIDL equ 0EB2h ;# 
# 11869 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3EIDH equ 0EB3h ;# 
# 11989 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3EIDL equ 0EB4h ;# 
# 12109 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3DLC equ 0EB5h ;# 
# 12238 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3D0 equ 0EB6h ;# 
# 12308 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3D1 equ 0EB7h ;# 
# 12378 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3D2 equ 0EB8h ;# 
# 12448 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3D3 equ 0EB9h ;# 
# 12518 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3D4 equ 0EBAh ;# 
# 12588 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3D5 equ 0EBBh ;# 
# 12658 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3D6 equ 0EBCh ;# 
# 12728 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3D7 equ 0EBDh ;# 
# 12798 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO6 equ 0EBEh ;# 
# 12909 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO6 equ 0EBFh ;# 
# 13001 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4CON equ 0EC0h ;# 
# 13263 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4SIDH equ 0EC1h ;# 
# 13383 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4SIDL equ 0EC2h ;# 
# 13509 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4EIDH equ 0EC3h ;# 
# 13629 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4EIDL equ 0EC4h ;# 
# 13749 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4DLC equ 0EC5h ;# 
# 13878 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4D0 equ 0EC6h ;# 
# 13948 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4D1 equ 0EC7h ;# 
# 14018 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4D2 equ 0EC8h ;# 
# 14088 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4D3 equ 0EC9h ;# 
# 14158 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4D4 equ 0ECAh ;# 
# 14228 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4D5 equ 0ECBh ;# 
# 14298 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4D6 equ 0ECCh ;# 
# 14368 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4D7 equ 0ECDh ;# 
# 14438 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO5 equ 0ECEh ;# 
# 14549 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO5 equ 0ECFh ;# 
# 14641 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5CON equ 0ED0h ;# 
# 14903 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5SIDH equ 0ED1h ;# 
# 15023 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5SIDL equ 0ED2h ;# 
# 15149 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5EIDH equ 0ED3h ;# 
# 15269 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5EIDL equ 0ED4h ;# 
# 15389 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5DLC equ 0ED5h ;# 
# 15518 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5D0 equ 0ED6h ;# 
# 15588 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5D1 equ 0ED7h ;# 
# 15658 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5D2 equ 0ED8h ;# 
# 15728 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5D3 equ 0ED9h ;# 
# 15798 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5D4 equ 0EDAh ;# 
# 15868 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5D5 equ 0EDBh ;# 
# 15938 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5D6 equ 0EDCh ;# 
# 16008 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5D7 equ 0EDDh ;# 
# 16078 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO4 equ 0EDEh ;# 
# 16189 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO4 equ 0EDFh ;# 
# 16281 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF0SIDH equ 0EE0h ;# 
# 16401 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF0SIDL equ 0EE1h ;# 
# 16508 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF0EIDH equ 0EE2h ;# 
# 16628 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF0EIDL equ 0EE3h ;# 
# 16748 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF1SIDH equ 0EE4h ;# 
# 16868 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF1SIDL equ 0EE5h ;# 
# 16975 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF1EIDH equ 0EE6h ;# 
# 17095 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF1EIDL equ 0EE7h ;# 
# 17215 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF2SIDH equ 0EE8h ;# 
# 17335 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF2SIDL equ 0EE9h ;# 
# 17442 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF2EIDH equ 0EEAh ;# 
# 17562 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF2EIDL equ 0EEBh ;# 
# 17682 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF3SIDH equ 0EECh ;# 
# 17802 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF3SIDL equ 0EEDh ;# 
# 17909 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF3EIDH equ 0EEEh ;# 
# 18029 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF3EIDL equ 0EEFh ;# 
# 18149 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF4SIDH equ 0EF0h ;# 
# 18269 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF4SIDL equ 0EF1h ;# 
# 18376 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF4EIDH equ 0EF2h ;# 
# 18496 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF4EIDL equ 0EF3h ;# 
# 18616 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF5SIDH equ 0EF4h ;# 
# 18736 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF5SIDL equ 0EF5h ;# 
# 18843 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF5EIDH equ 0EF6h ;# 
# 18963 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF5EIDL equ 0EF7h ;# 
# 19083 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXM0SIDH equ 0EF8h ;# 
# 19203 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXM0SIDL equ 0EF9h ;# 
# 19310 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXM0EIDH equ 0EFAh ;# 
# 19430 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXM0EIDL equ 0EFBh ;# 
# 19550 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXM1SIDH equ 0EFCh ;# 
# 19670 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXM1SIDL equ 0EFDh ;# 
# 19777 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXM1EIDH equ 0EFEh ;# 
# 19897 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXM1EIDL equ 0EFFh ;# 
# 20017 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2CON equ 0F00h ;# 
# 20127 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2SIDH equ 0F01h ;# 
# 20247 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2SIDL equ 0F02h ;# 
# 20359 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2EIDH equ 0F03h ;# 
# 20479 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2EIDL equ 0F04h ;# 
# 20599 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2DLC equ 0F05h ;# 
# 20685 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2D0 equ 0F06h ;# 
# 20755 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2D1 equ 0F07h ;# 
# 20825 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2D2 equ 0F08h ;# 
# 20895 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2D3 equ 0F09h ;# 
# 20965 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2D4 equ 0F0Ah ;# 
# 21035 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2D5 equ 0F0Bh ;# 
# 21105 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2D6 equ 0F0Ch ;# 
# 21175 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2D7 equ 0F0Dh ;# 
# 21245 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO3 equ 0F0Eh ;# 
# 21356 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO3 equ 0F0Fh ;# 
# 21448 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1CON equ 0F10h ;# 
# 21558 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1SIDH equ 0F11h ;# 
# 21678 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1SIDL equ 0F12h ;# 
# 21790 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1EIDH equ 0F13h ;# 
# 21910 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1EIDL equ 0F14h ;# 
# 22030 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1DLC equ 0F15h ;# 
# 22116 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1D0 equ 0F16h ;# 
# 22186 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1D1 equ 0F17h ;# 
# 22256 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1D2 equ 0F18h ;# 
# 22326 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1D3 equ 0F19h ;# 
# 22396 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1D4 equ 0F1Ah ;# 
# 22466 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1D5 equ 0F1Bh ;# 
# 22536 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1D6 equ 0F1Ch ;# 
# 22606 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1D7 equ 0F1Dh ;# 
# 22676 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO2 equ 0F1Eh ;# 
# 22787 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO2 equ 0F1Fh ;# 
# 22879 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0CON equ 0F20h ;# 
# 22989 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0SIDH equ 0F21h ;# 
# 23109 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0SIDL equ 0F22h ;# 
# 23221 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0EIDH equ 0F23h ;# 
# 23341 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0EIDL equ 0F24h ;# 
# 23461 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0DLC equ 0F25h ;# 
# 23547 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0D0 equ 0F26h ;# 
# 23617 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0D1 equ 0F27h ;# 
# 23687 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0D2 equ 0F28h ;# 
# 23757 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0D3 equ 0F29h ;# 
# 23827 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0D4 equ 0F2Ah ;# 
# 23897 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0D5 equ 0F2Bh ;# 
# 23967 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0D6 equ 0F2Ch ;# 
# 24037 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0D7 equ 0F2Dh ;# 
# 24107 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO1 equ 0F2Eh ;# 
# 24218 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO1 equ 0F2Fh ;# 
# 24310 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1CON equ 0F30h ;# 
# 24470 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1SIDH equ 0F31h ;# 
# 24590 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1SIDL equ 0F32h ;# 
# 24707 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1EIDH equ 0F33h ;# 
# 24827 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1EIDL equ 0F34h ;# 
# 24947 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1DLC equ 0F35h ;# 
# 25061 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1D0 equ 0F36h ;# 
# 25131 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1D1 equ 0F37h ;# 
# 25201 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1D2 equ 0F38h ;# 
# 25271 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1D3 equ 0F39h ;# 
# 25341 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1D4 equ 0F3Ah ;# 
# 25411 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1D5 equ 0F3Bh ;# 
# 25481 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1D6 equ 0F3Ch ;# 
# 25551 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1D7 equ 0F3Dh ;# 
# 25621 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO0 equ 0F3Eh ;# 
# 25732 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO0 equ 0F3Fh ;# 
# 25824 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PSPCON equ 0F46h ;# 
# 25863 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCP5CON equ 0F47h ;# 
# 25942 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR5 equ 0F48h ;# 
# 25949 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR5L equ 0F48h ;# 
# 25969 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR5H equ 0F49h ;# 
# 25989 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCP4CON equ 0F4Ah ;# 
# 26068 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR4 equ 0F4Bh ;# 
# 26075 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR4L equ 0F4Bh ;# 
# 26095 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR4H equ 0F4Ch ;# 
# 26115 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCP3CON equ 0F4Dh ;# 
# 26194 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR3 equ 0F4Eh ;# 
# 26201 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR3L equ 0F4Eh ;# 
# 26221 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR3H equ 0F4Fh ;# 
# 26241 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCP2CON equ 0F50h ;# 
# 26246 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ECCP2CON equ 0F50h ;# 
# 26397 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR2 equ 0F51h ;# 
# 26404 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR2L equ 0F51h ;# 
# 26424 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR2H equ 0F52h ;# 
# 26444 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CTMUICON equ 0F53h ;# 
# 26520 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CTMUCONL equ 0F54h ;# 
# 26598 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CTMUCONH equ 0F55h ;# 
# 26655 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PADCFG1 equ 0F56h ;# 
# 26696 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PMD2 equ 0F57h ;# 
# 26728 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PMD1 equ 0F58h ;# 
# 26798 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PMD0 equ 0F59h ;# 
# 26875 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
IOCB equ 0F5Ah ;# 
# 26914 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
WPUB equ 0F5Bh ;# 
# 26976 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ANCON1 equ 0F5Ch ;# 
# 27076 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ANCON0 equ 0F5Dh ;# 
# 27188 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CM2CON equ 0F5Eh ;# 
# 27193 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CM2CON1 equ 0F5Eh ;# 
# 27440 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CM1CON equ 0F5Fh ;# 
# 27445 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CM1CON1 equ 0F5Fh ;# 
# 27720 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0CON equ 0F60h ;# 
# 27904 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0SIDH equ 0F61h ;# 
# 28024 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0SIDL equ 0F62h ;# 
# 28141 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0EIDH equ 0F63h ;# 
# 28261 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0EIDL equ 0F64h ;# 
# 28381 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0DLC equ 0F65h ;# 
# 28495 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0D0 equ 0F66h ;# 
# 28565 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0D1 equ 0F67h ;# 
# 28635 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0D2 equ 0F68h ;# 
# 28705 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0D3 equ 0F69h ;# 
# 28775 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0D4 equ 0F6Ah ;# 
# 28845 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0D5 equ 0F6Bh ;# 
# 28915 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0D6 equ 0F6Ch ;# 
# 28985 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0D7 equ 0F6Dh ;# 
# 29055 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT equ 0F6Eh ;# 
# 29166 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON equ 0F6Fh ;# 
# 29258 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CIOCON equ 0F70h ;# 
# 29303 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
COMSTAT equ 0F71h ;# 
# 29398 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ECANCON equ 0F72h ;# 
# 29475 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
EEDATA equ 0F73h ;# 
# 29495 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
EEADR equ 0F74h ;# 
# 29515 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
EEADRH equ 0F75h ;# 
# 29535 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIE5 equ 0F76h ;# 
# 29618 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIR5 equ 0F77h ;# 
# 29701 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
IPR5 equ 0F78h ;# 
# 29811 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXREG2 equ 0F79h ;# 
# 29831 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RCREG2 equ 0F7Ah ;# 
# 29851 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SPBRG2 equ 0F7Bh ;# 
# 29871 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SPBRGH2 equ 0F7Ch ;# 
# 29891 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SPBRGH1 equ 0F7Dh ;# 
# 29911 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
EECON2 equ 0F7Eh ;# 
# 29931 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
EECON1 equ 0F7Fh ;# 
# 29997 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PORTA equ 0F80h ;# 
# 30076 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PORTB equ 0F81h ;# 
# 30147 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PORTC equ 0F82h ;# 
# 30233 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PORTD equ 0F83h ;# 
# 30304 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PORTE equ 0F84h ;# 
# 30403 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR4 equ 0F87h ;# 
# 30423 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
T4CON equ 0F88h ;# 
# 30494 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
LATA equ 0F89h ;# 
# 30596 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
LATB equ 0F8Ah ;# 
# 30708 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
LATC equ 0F8Bh ;# 
# 30820 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
LATD equ 0F8Ch ;# 
# 30932 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
LATE equ 0F8Dh ;# 
# 30984 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SLRCON equ 0F90h ;# 
# 31028 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ODCON equ 0F91h ;# 
# 31090 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TRISA equ 0F92h ;# 
# 31147 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TRISB equ 0F93h ;# 
# 31209 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TRISC equ 0F94h ;# 
# 31271 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TRISD equ 0F95h ;# 
# 31333 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TRISE equ 0F96h ;# 
# 31365 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPTMRS equ 0F99h ;# 
# 31409 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
REFOCON equ 0F9Ah ;# 
# 31474 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
OSCTUNE equ 0F9Bh ;# 
# 31544 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PSTR1CON equ 0F9Ch ;# 
# 31610 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIE1 equ 0F9Dh ;# 
# 31687 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIR1 equ 0F9Eh ;# 
# 31764 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
IPR1 equ 0F9Fh ;# 
# 31841 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIE2 equ 0FA0h ;# 
# 31895 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIR2 equ 0FA1h ;# 
# 31949 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
IPR2 equ 0FA2h ;# 
# 32003 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIE3 equ 0FA3h ;# 
# 32091 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIR3 equ 0FA4h ;# 
# 32152 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
IPR3 equ 0FA5h ;# 
# 32213 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RCSTA2 equ 0FA6h ;# 
# 32349 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
BAUDCON1 equ 0FA7h ;# 
# 32505 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
HLVDCON equ 0FA8h ;# 
# 32575 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PR4 equ 0FA9h ;# 
# 32595 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
T1GCON equ 0FAAh ;# 
# 32699 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RCSTA1 equ 0FABh ;# 
# 32704 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RCSTA equ 0FABh ;# 
# 33037 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXSTA1 equ 0FACh ;# 
# 33042 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXSTA equ 0FACh ;# 
# 33325 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXREG1 equ 0FADh ;# 
# 33330 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXREG equ 0FADh ;# 
# 33363 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RCREG1 equ 0FAEh ;# 
# 33368 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RCREG equ 0FAEh ;# 
# 33401 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SPBRG1 equ 0FAFh ;# 
# 33406 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SPBRG equ 0FAFh ;# 
# 33439 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
T3GCON equ 0FB0h ;# 
# 33543 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
T3CON equ 0FB1h ;# 
# 33654 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR3 equ 0FB2h ;# 
# 33661 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR3L equ 0FB2h ;# 
# 33681 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR3H equ 0FB3h ;# 
# 33701 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CMSTAT equ 0FB4h ;# 
# 33706 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CMSTATUS equ 0FB4h ;# 
# 33783 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CVRCON equ 0FB5h ;# 
# 33868 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIE4 equ 0FB6h ;# 
# 33925 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIR4 equ 0FB7h ;# 
# 33982 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
IPR4 equ 0FB8h ;# 
# 34047 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
BAUDCON2 equ 0FB9h ;# 
# 34179 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXSTA2 equ 0FBAh ;# 
# 34306 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCP1CON equ 0FBBh ;# 
# 34311 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ECCP1CON equ 0FBBh ;# 
# 34498 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR1 equ 0FBCh ;# 
# 34505 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR1L equ 0FBCh ;# 
# 34525 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR1H equ 0FBDh ;# 
# 34545 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ECCP1DEL equ 0FBEh ;# 
# 34550 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PWM1CON equ 0FBEh ;# 
# 34683 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ECCP1AS equ 0FBFh ;# 
# 34765 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ADCON2 equ 0FC0h ;# 
# 34836 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ADCON1 equ 0FC1h ;# 
# 34940 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ADCON0 equ 0FC2h ;# 
# 35065 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ADRES equ 0FC3h ;# 
# 35072 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ADRESL equ 0FC3h ;# 
# 35092 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ADRESH equ 0FC4h ;# 
# 35112 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SSPCON2 equ 0FC5h ;# 
# 35207 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SSPCON1 equ 0FC6h ;# 
# 35277 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SSPSTAT equ 0FC7h ;# 
# 35509 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SSPADD equ 0FC8h ;# 
# 35579 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SSPBUF equ 0FC9h ;# 
# 35599 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
T2CON equ 0FCAh ;# 
# 35670 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PR2 equ 0FCBh ;# 
# 35675 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
MEMCON equ 0FCBh ;# 
# 35796 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR2 equ 0FCCh ;# 
# 35816 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
T1CON equ 0FCDh ;# 
# 35918 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR1 equ 0FCEh ;# 
# 35925 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR1L equ 0FCEh ;# 
# 35945 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR1H equ 0FCFh ;# 
# 35965 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RCON equ 0FD0h ;# 
# 36118 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
WDTCON equ 0FD1h ;# 
# 36178 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
OSCCON2 equ 0FD2h ;# 
# 36250 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
OSCCON equ 0FD3h ;# 
# 36327 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
T0CON equ 0FD5h ;# 
# 36397 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR0 equ 0FD6h ;# 
# 36404 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR0L equ 0FD6h ;# 
# 36424 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR0H equ 0FD7h ;# 
# 36444 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
STATUS equ 0FD8h ;# 
# 36515 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
FSR2 equ 0FD9h ;# 
# 36522 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
FSR2L equ 0FD9h ;# 
# 36542 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
FSR2H equ 0FDAh ;# 
# 36562 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PLUSW2 equ 0FDBh ;# 
# 36582 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PREINC2 equ 0FDCh ;# 
# 36602 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
POSTDEC2 equ 0FDDh ;# 
# 36622 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
POSTINC2 equ 0FDEh ;# 
# 36642 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
INDF2 equ 0FDFh ;# 
# 36662 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
BSR equ 0FE0h ;# 
# 36682 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
FSR1 equ 0FE1h ;# 
# 36689 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
FSR1L equ 0FE1h ;# 
# 36709 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
FSR1H equ 0FE2h ;# 
# 36729 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PLUSW1 equ 0FE3h ;# 
# 36749 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PREINC1 equ 0FE4h ;# 
# 36769 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
POSTDEC1 equ 0FE5h ;# 
# 36789 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
POSTINC1 equ 0FE6h ;# 
# 36809 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
INDF1 equ 0FE7h ;# 
# 36829 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
WREG equ 0FE8h ;# 
# 36849 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
FSR0 equ 0FE9h ;# 
# 36856 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
FSR0L equ 0FE9h ;# 
# 36876 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
FSR0H equ 0FEAh ;# 
# 36896 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PLUSW0 equ 0FEBh ;# 
# 36916 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PREINC0 equ 0FECh ;# 
# 36936 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
POSTDEC0 equ 0FEDh ;# 
# 36956 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
POSTINC0 equ 0FEEh ;# 
# 36976 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
INDF0 equ 0FEFh ;# 
# 36996 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
INTCON3 equ 0FF0h ;# 
# 37108 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
INTCON2 equ 0FF1h ;# 
# 37201 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
INTCON equ 0FF2h ;# 
# 37206 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
INTCON1 equ 0FF2h ;# 
# 37433 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PROD equ 0FF3h ;# 
# 37440 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PRODL equ 0FF3h ;# 
# 37460 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PRODH equ 0FF4h ;# 
# 37480 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TABLAT equ 0FF5h ;# 
# 37502 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TBLPTR equ 0FF6h ;# 
# 37509 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TBLPTRL equ 0FF6h ;# 
# 37529 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TBLPTRH equ 0FF7h ;# 
# 37549 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TBLPTRU equ 0FF8h ;# 
# 37571 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PCLAT equ 0FF9h ;# 
# 37578 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PC equ 0FF9h ;# 
# 37585 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PCL equ 0FF9h ;# 
# 37605 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PCLATH equ 0FFAh ;# 
# 37625 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PCLATU equ 0FFBh ;# 
# 37645 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
STKPTR equ 0FFCh ;# 
# 37719 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TOS equ 0FFDh ;# 
# 37726 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TOSL equ 0FFDh ;# 
# 37746 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TOSH equ 0FFEh ;# 
# 37766 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TOSU equ 0FFFh ;# 
# 54 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXERRCNT equ 0E41h ;# 
# 124 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXERRCNT equ 0E42h ;# 
# 194 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
BRGCON1 equ 0E43h ;# 
# 270 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
BRGCON2 equ 0E44h ;# 
# 355 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
BRGCON3 equ 0E45h ;# 
# 408 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFCON0 equ 0E46h ;# 
# 470 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFCON1 equ 0E47h ;# 
# 532 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF6SIDH equ 0E48h ;# 
# 652 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF6SIDL equ 0E49h ;# 
# 759 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF6EIDH equ 0E4Ah ;# 
# 879 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF6EIDL equ 0E4Bh ;# 
# 999 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF7SIDH equ 0E4Ch ;# 
# 1119 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF7SIDL equ 0E4Dh ;# 
# 1226 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF7EIDH equ 0E4Eh ;# 
# 1346 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF7EIDL equ 0E4Fh ;# 
# 1466 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF8SIDH equ 0E50h ;# 
# 1586 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF8SIDL equ 0E51h ;# 
# 1693 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF8EIDH equ 0E52h ;# 
# 1813 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF8EIDL equ 0E53h ;# 
# 1933 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF9SIDH equ 0E54h ;# 
# 2053 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF9SIDL equ 0E55h ;# 
# 2160 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF9EIDH equ 0E56h ;# 
# 2280 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF9EIDL equ 0E57h ;# 
# 2400 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF10SIDH equ 0E58h ;# 
# 2520 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF10SIDL equ 0E59h ;# 
# 2627 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF10EIDH equ 0E5Ah ;# 
# 2747 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF10EIDL equ 0E5Bh ;# 
# 2867 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF11SIDH equ 0E5Ch ;# 
# 2987 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF11SIDL equ 0E5Dh ;# 
# 3094 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF11EIDH equ 0E5Eh ;# 
# 3214 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF11EIDL equ 0E5Fh ;# 
# 3334 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF12SIDH equ 0E60h ;# 
# 3454 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF12SIDL equ 0E61h ;# 
# 3561 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF12EIDH equ 0E62h ;# 
# 3681 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF12EIDL equ 0E63h ;# 
# 3801 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF13SIDH equ 0E64h ;# 
# 3921 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF13SIDL equ 0E65h ;# 
# 4028 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF13EIDH equ 0E66h ;# 
# 4148 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF13EIDL equ 0E67h ;# 
# 4268 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF14SIDH equ 0E68h ;# 
# 4388 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF14SIDL equ 0E69h ;# 
# 4495 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF14EIDH equ 0E6Ah ;# 
# 4615 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF14EIDL equ 0E6Bh ;# 
# 4735 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF15SIDH equ 0E6Ch ;# 
# 4855 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF15SIDL equ 0E6Dh ;# 
# 4962 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF15EIDH equ 0E6Eh ;# 
# 5082 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF15EIDL equ 0E6Fh ;# 
# 5202 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SDFLC equ 0E70h ;# 
# 5254 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFBCON0 equ 0E71h ;# 
# 5338 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFBCON1 equ 0E72h ;# 
# 5422 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFBCON2 equ 0E73h ;# 
# 5506 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFBCON3 equ 0E74h ;# 
# 5590 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFBCON4 equ 0E75h ;# 
# 5674 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFBCON5 equ 0E76h ;# 
# 5758 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFBCON6 equ 0E77h ;# 
# 5842 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFBCON7 equ 0E78h ;# 
# 5926 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
MSEL0 equ 0E79h ;# 
# 6014 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
MSEL1 equ 0E7Ah ;# 
# 6102 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
MSEL2 equ 0E7Bh ;# 
# 6190 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
MSEL3 equ 0E7Ch ;# 
# 6278 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
BSEL0 equ 0E7Dh ;# 
# 6329 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
BIE0 equ 0E7Eh ;# 
# 6405 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXBIE equ 0E7Fh ;# 
# 6459 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0CON equ 0E80h ;# 
# 6721 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0SIDH equ 0E81h ;# 
# 6841 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0SIDL equ 0E82h ;# 
# 6958 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0EIDH equ 0E83h ;# 
# 7078 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0EIDL equ 0E84h ;# 
# 7198 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0DLC equ 0E85h ;# 
# 7327 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0D0 equ 0E86h ;# 
# 7397 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0D1 equ 0E87h ;# 
# 7467 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0D2 equ 0E88h ;# 
# 7537 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0D3 equ 0E89h ;# 
# 7607 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0D4 equ 0E8Ah ;# 
# 7677 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0D5 equ 0E8Bh ;# 
# 7747 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0D6 equ 0E8Ch ;# 
# 7817 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0D7 equ 0E8Dh ;# 
# 7887 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO9 equ 0E8Eh ;# 
# 7998 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO9 equ 0E8Fh ;# 
# 8090 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1CON equ 0E90h ;# 
# 8352 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1SIDH equ 0E91h ;# 
# 8472 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1SIDL equ 0E92h ;# 
# 8589 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1EIDH equ 0E93h ;# 
# 8709 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1EIDL equ 0E94h ;# 
# 8829 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1DLC equ 0E95h ;# 
# 8958 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1D0 equ 0E96h ;# 
# 9028 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1D1 equ 0E97h ;# 
# 9098 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1D2 equ 0E98h ;# 
# 9168 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1D3 equ 0E99h ;# 
# 9238 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1D4 equ 0E9Ah ;# 
# 9308 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1D5 equ 0E9Bh ;# 
# 9378 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1D6 equ 0E9Ch ;# 
# 9448 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1D7 equ 0E9Dh ;# 
# 9518 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO8 equ 0E9Eh ;# 
# 9629 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO8 equ 0E9Fh ;# 
# 9721 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2CON equ 0EA0h ;# 
# 9983 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2SIDH equ 0EA1h ;# 
# 10103 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2SIDL equ 0EA2h ;# 
# 10229 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2EIDH equ 0EA3h ;# 
# 10349 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2EIDL equ 0EA4h ;# 
# 10469 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2DLC equ 0EA5h ;# 
# 10598 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2D0 equ 0EA6h ;# 
# 10668 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2D1 equ 0EA7h ;# 
# 10738 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2D2 equ 0EA8h ;# 
# 10808 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2D3 equ 0EA9h ;# 
# 10878 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2D4 equ 0EAAh ;# 
# 10948 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2D5 equ 0EABh ;# 
# 11018 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2D6 equ 0EACh ;# 
# 11088 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2D7 equ 0EADh ;# 
# 11158 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO7 equ 0EAEh ;# 
# 11269 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO7 equ 0EAFh ;# 
# 11361 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3CON equ 0EB0h ;# 
# 11623 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3SIDH equ 0EB1h ;# 
# 11743 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3SIDL equ 0EB2h ;# 
# 11869 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3EIDH equ 0EB3h ;# 
# 11989 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3EIDL equ 0EB4h ;# 
# 12109 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3DLC equ 0EB5h ;# 
# 12238 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3D0 equ 0EB6h ;# 
# 12308 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3D1 equ 0EB7h ;# 
# 12378 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3D2 equ 0EB8h ;# 
# 12448 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3D3 equ 0EB9h ;# 
# 12518 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3D4 equ 0EBAh ;# 
# 12588 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3D5 equ 0EBBh ;# 
# 12658 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3D6 equ 0EBCh ;# 
# 12728 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3D7 equ 0EBDh ;# 
# 12798 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO6 equ 0EBEh ;# 
# 12909 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO6 equ 0EBFh ;# 
# 13001 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4CON equ 0EC0h ;# 
# 13263 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4SIDH equ 0EC1h ;# 
# 13383 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4SIDL equ 0EC2h ;# 
# 13509 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4EIDH equ 0EC3h ;# 
# 13629 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4EIDL equ 0EC4h ;# 
# 13749 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4DLC equ 0EC5h ;# 
# 13878 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4D0 equ 0EC6h ;# 
# 13948 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4D1 equ 0EC7h ;# 
# 14018 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4D2 equ 0EC8h ;# 
# 14088 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4D3 equ 0EC9h ;# 
# 14158 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4D4 equ 0ECAh ;# 
# 14228 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4D5 equ 0ECBh ;# 
# 14298 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4D6 equ 0ECCh ;# 
# 14368 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4D7 equ 0ECDh ;# 
# 14438 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO5 equ 0ECEh ;# 
# 14549 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO5 equ 0ECFh ;# 
# 14641 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5CON equ 0ED0h ;# 
# 14903 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5SIDH equ 0ED1h ;# 
# 15023 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5SIDL equ 0ED2h ;# 
# 15149 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5EIDH equ 0ED3h ;# 
# 15269 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5EIDL equ 0ED4h ;# 
# 15389 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5DLC equ 0ED5h ;# 
# 15518 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5D0 equ 0ED6h ;# 
# 15588 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5D1 equ 0ED7h ;# 
# 15658 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5D2 equ 0ED8h ;# 
# 15728 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5D3 equ 0ED9h ;# 
# 15798 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5D4 equ 0EDAh ;# 
# 15868 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5D5 equ 0EDBh ;# 
# 15938 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5D6 equ 0EDCh ;# 
# 16008 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5D7 equ 0EDDh ;# 
# 16078 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO4 equ 0EDEh ;# 
# 16189 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO4 equ 0EDFh ;# 
# 16281 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF0SIDH equ 0EE0h ;# 
# 16401 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF0SIDL equ 0EE1h ;# 
# 16508 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF0EIDH equ 0EE2h ;# 
# 16628 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF0EIDL equ 0EE3h ;# 
# 16748 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF1SIDH equ 0EE4h ;# 
# 16868 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF1SIDL equ 0EE5h ;# 
# 16975 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF1EIDH equ 0EE6h ;# 
# 17095 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF1EIDL equ 0EE7h ;# 
# 17215 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF2SIDH equ 0EE8h ;# 
# 17335 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF2SIDL equ 0EE9h ;# 
# 17442 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF2EIDH equ 0EEAh ;# 
# 17562 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF2EIDL equ 0EEBh ;# 
# 17682 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF3SIDH equ 0EECh ;# 
# 17802 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF3SIDL equ 0EEDh ;# 
# 17909 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF3EIDH equ 0EEEh ;# 
# 18029 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF3EIDL equ 0EEFh ;# 
# 18149 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF4SIDH equ 0EF0h ;# 
# 18269 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF4SIDL equ 0EF1h ;# 
# 18376 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF4EIDH equ 0EF2h ;# 
# 18496 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF4EIDL equ 0EF3h ;# 
# 18616 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF5SIDH equ 0EF4h ;# 
# 18736 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF5SIDL equ 0EF5h ;# 
# 18843 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF5EIDH equ 0EF6h ;# 
# 18963 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF5EIDL equ 0EF7h ;# 
# 19083 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXM0SIDH equ 0EF8h ;# 
# 19203 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXM0SIDL equ 0EF9h ;# 
# 19310 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXM0EIDH equ 0EFAh ;# 
# 19430 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXM0EIDL equ 0EFBh ;# 
# 19550 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXM1SIDH equ 0EFCh ;# 
# 19670 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXM1SIDL equ 0EFDh ;# 
# 19777 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXM1EIDH equ 0EFEh ;# 
# 19897 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXM1EIDL equ 0EFFh ;# 
# 20017 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2CON equ 0F00h ;# 
# 20127 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2SIDH equ 0F01h ;# 
# 20247 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2SIDL equ 0F02h ;# 
# 20359 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2EIDH equ 0F03h ;# 
# 20479 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2EIDL equ 0F04h ;# 
# 20599 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2DLC equ 0F05h ;# 
# 20685 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2D0 equ 0F06h ;# 
# 20755 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2D1 equ 0F07h ;# 
# 20825 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2D2 equ 0F08h ;# 
# 20895 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2D3 equ 0F09h ;# 
# 20965 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2D4 equ 0F0Ah ;# 
# 21035 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2D5 equ 0F0Bh ;# 
# 21105 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2D6 equ 0F0Ch ;# 
# 21175 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2D7 equ 0F0Dh ;# 
# 21245 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO3 equ 0F0Eh ;# 
# 21356 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO3 equ 0F0Fh ;# 
# 21448 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1CON equ 0F10h ;# 
# 21558 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1SIDH equ 0F11h ;# 
# 21678 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1SIDL equ 0F12h ;# 
# 21790 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1EIDH equ 0F13h ;# 
# 21910 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1EIDL equ 0F14h ;# 
# 22030 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1DLC equ 0F15h ;# 
# 22116 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1D0 equ 0F16h ;# 
# 22186 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1D1 equ 0F17h ;# 
# 22256 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1D2 equ 0F18h ;# 
# 22326 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1D3 equ 0F19h ;# 
# 22396 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1D4 equ 0F1Ah ;# 
# 22466 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1D5 equ 0F1Bh ;# 
# 22536 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1D6 equ 0F1Ch ;# 
# 22606 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1D7 equ 0F1Dh ;# 
# 22676 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO2 equ 0F1Eh ;# 
# 22787 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO2 equ 0F1Fh ;# 
# 22879 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0CON equ 0F20h ;# 
# 22989 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0SIDH equ 0F21h ;# 
# 23109 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0SIDL equ 0F22h ;# 
# 23221 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0EIDH equ 0F23h ;# 
# 23341 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0EIDL equ 0F24h ;# 
# 23461 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0DLC equ 0F25h ;# 
# 23547 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0D0 equ 0F26h ;# 
# 23617 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0D1 equ 0F27h ;# 
# 23687 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0D2 equ 0F28h ;# 
# 23757 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0D3 equ 0F29h ;# 
# 23827 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0D4 equ 0F2Ah ;# 
# 23897 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0D5 equ 0F2Bh ;# 
# 23967 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0D6 equ 0F2Ch ;# 
# 24037 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0D7 equ 0F2Dh ;# 
# 24107 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO1 equ 0F2Eh ;# 
# 24218 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO1 equ 0F2Fh ;# 
# 24310 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1CON equ 0F30h ;# 
# 24470 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1SIDH equ 0F31h ;# 
# 24590 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1SIDL equ 0F32h ;# 
# 24707 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1EIDH equ 0F33h ;# 
# 24827 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1EIDL equ 0F34h ;# 
# 24947 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1DLC equ 0F35h ;# 
# 25061 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1D0 equ 0F36h ;# 
# 25131 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1D1 equ 0F37h ;# 
# 25201 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1D2 equ 0F38h ;# 
# 25271 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1D3 equ 0F39h ;# 
# 25341 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1D4 equ 0F3Ah ;# 
# 25411 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1D5 equ 0F3Bh ;# 
# 25481 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1D6 equ 0F3Ch ;# 
# 25551 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1D7 equ 0F3Dh ;# 
# 25621 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO0 equ 0F3Eh ;# 
# 25732 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO0 equ 0F3Fh ;# 
# 25824 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PSPCON equ 0F46h ;# 
# 25863 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCP5CON equ 0F47h ;# 
# 25942 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR5 equ 0F48h ;# 
# 25949 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR5L equ 0F48h ;# 
# 25969 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR5H equ 0F49h ;# 
# 25989 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCP4CON equ 0F4Ah ;# 
# 26068 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR4 equ 0F4Bh ;# 
# 26075 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR4L equ 0F4Bh ;# 
# 26095 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR4H equ 0F4Ch ;# 
# 26115 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCP3CON equ 0F4Dh ;# 
# 26194 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR3 equ 0F4Eh ;# 
# 26201 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR3L equ 0F4Eh ;# 
# 26221 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR3H equ 0F4Fh ;# 
# 26241 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCP2CON equ 0F50h ;# 
# 26246 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ECCP2CON equ 0F50h ;# 
# 26397 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR2 equ 0F51h ;# 
# 26404 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR2L equ 0F51h ;# 
# 26424 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR2H equ 0F52h ;# 
# 26444 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CTMUICON equ 0F53h ;# 
# 26520 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CTMUCONL equ 0F54h ;# 
# 26598 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CTMUCONH equ 0F55h ;# 
# 26655 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PADCFG1 equ 0F56h ;# 
# 26696 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PMD2 equ 0F57h ;# 
# 26728 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PMD1 equ 0F58h ;# 
# 26798 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PMD0 equ 0F59h ;# 
# 26875 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
IOCB equ 0F5Ah ;# 
# 26914 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
WPUB equ 0F5Bh ;# 
# 26976 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ANCON1 equ 0F5Ch ;# 
# 27076 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ANCON0 equ 0F5Dh ;# 
# 27188 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CM2CON equ 0F5Eh ;# 
# 27193 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CM2CON1 equ 0F5Eh ;# 
# 27440 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CM1CON equ 0F5Fh ;# 
# 27445 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CM1CON1 equ 0F5Fh ;# 
# 27720 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0CON equ 0F60h ;# 
# 27904 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0SIDH equ 0F61h ;# 
# 28024 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0SIDL equ 0F62h ;# 
# 28141 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0EIDH equ 0F63h ;# 
# 28261 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0EIDL equ 0F64h ;# 
# 28381 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0DLC equ 0F65h ;# 
# 28495 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0D0 equ 0F66h ;# 
# 28565 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0D1 equ 0F67h ;# 
# 28635 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0D2 equ 0F68h ;# 
# 28705 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0D3 equ 0F69h ;# 
# 28775 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0D4 equ 0F6Ah ;# 
# 28845 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0D5 equ 0F6Bh ;# 
# 28915 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0D6 equ 0F6Ch ;# 
# 28985 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0D7 equ 0F6Dh ;# 
# 29055 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT equ 0F6Eh ;# 
# 29166 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON equ 0F6Fh ;# 
# 29258 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CIOCON equ 0F70h ;# 
# 29303 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
COMSTAT equ 0F71h ;# 
# 29398 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ECANCON equ 0F72h ;# 
# 29475 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
EEDATA equ 0F73h ;# 
# 29495 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
EEADR equ 0F74h ;# 
# 29515 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
EEADRH equ 0F75h ;# 
# 29535 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIE5 equ 0F76h ;# 
# 29618 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIR5 equ 0F77h ;# 
# 29701 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
IPR5 equ 0F78h ;# 
# 29811 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXREG2 equ 0F79h ;# 
# 29831 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RCREG2 equ 0F7Ah ;# 
# 29851 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SPBRG2 equ 0F7Bh ;# 
# 29871 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SPBRGH2 equ 0F7Ch ;# 
# 29891 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SPBRGH1 equ 0F7Dh ;# 
# 29911 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
EECON2 equ 0F7Eh ;# 
# 29931 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
EECON1 equ 0F7Fh ;# 
# 29997 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PORTA equ 0F80h ;# 
# 30076 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PORTB equ 0F81h ;# 
# 30147 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PORTC equ 0F82h ;# 
# 30233 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PORTD equ 0F83h ;# 
# 30304 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PORTE equ 0F84h ;# 
# 30403 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR4 equ 0F87h ;# 
# 30423 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
T4CON equ 0F88h ;# 
# 30494 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
LATA equ 0F89h ;# 
# 30596 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
LATB equ 0F8Ah ;# 
# 30708 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
LATC equ 0F8Bh ;# 
# 30820 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
LATD equ 0F8Ch ;# 
# 30932 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
LATE equ 0F8Dh ;# 
# 30984 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SLRCON equ 0F90h ;# 
# 31028 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ODCON equ 0F91h ;# 
# 31090 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TRISA equ 0F92h ;# 
# 31147 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TRISB equ 0F93h ;# 
# 31209 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TRISC equ 0F94h ;# 
# 31271 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TRISD equ 0F95h ;# 
# 31333 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TRISE equ 0F96h ;# 
# 31365 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPTMRS equ 0F99h ;# 
# 31409 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
REFOCON equ 0F9Ah ;# 
# 31474 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
OSCTUNE equ 0F9Bh ;# 
# 31544 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PSTR1CON equ 0F9Ch ;# 
# 31610 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIE1 equ 0F9Dh ;# 
# 31687 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIR1 equ 0F9Eh ;# 
# 31764 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
IPR1 equ 0F9Fh ;# 
# 31841 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIE2 equ 0FA0h ;# 
# 31895 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIR2 equ 0FA1h ;# 
# 31949 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
IPR2 equ 0FA2h ;# 
# 32003 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIE3 equ 0FA3h ;# 
# 32091 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIR3 equ 0FA4h ;# 
# 32152 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
IPR3 equ 0FA5h ;# 
# 32213 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RCSTA2 equ 0FA6h ;# 
# 32349 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
BAUDCON1 equ 0FA7h ;# 
# 32505 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
HLVDCON equ 0FA8h ;# 
# 32575 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PR4 equ 0FA9h ;# 
# 32595 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
T1GCON equ 0FAAh ;# 
# 32699 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RCSTA1 equ 0FABh ;# 
# 32704 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RCSTA equ 0FABh ;# 
# 33037 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXSTA1 equ 0FACh ;# 
# 33042 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXSTA equ 0FACh ;# 
# 33325 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXREG1 equ 0FADh ;# 
# 33330 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXREG equ 0FADh ;# 
# 33363 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RCREG1 equ 0FAEh ;# 
# 33368 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RCREG equ 0FAEh ;# 
# 33401 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SPBRG1 equ 0FAFh ;# 
# 33406 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SPBRG equ 0FAFh ;# 
# 33439 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
T3GCON equ 0FB0h ;# 
# 33543 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
T3CON equ 0FB1h ;# 
# 33654 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR3 equ 0FB2h ;# 
# 33661 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR3L equ 0FB2h ;# 
# 33681 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR3H equ 0FB3h ;# 
# 33701 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CMSTAT equ 0FB4h ;# 
# 33706 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CMSTATUS equ 0FB4h ;# 
# 33783 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CVRCON equ 0FB5h ;# 
# 33868 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIE4 equ 0FB6h ;# 
# 33925 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIR4 equ 0FB7h ;# 
# 33982 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
IPR4 equ 0FB8h ;# 
# 34047 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
BAUDCON2 equ 0FB9h ;# 
# 34179 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXSTA2 equ 0FBAh ;# 
# 34306 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCP1CON equ 0FBBh ;# 
# 34311 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ECCP1CON equ 0FBBh ;# 
# 34498 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR1 equ 0FBCh ;# 
# 34505 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR1L equ 0FBCh ;# 
# 34525 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR1H equ 0FBDh ;# 
# 34545 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ECCP1DEL equ 0FBEh ;# 
# 34550 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PWM1CON equ 0FBEh ;# 
# 34683 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ECCP1AS equ 0FBFh ;# 
# 34765 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ADCON2 equ 0FC0h ;# 
# 34836 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ADCON1 equ 0FC1h ;# 
# 34940 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ADCON0 equ 0FC2h ;# 
# 35065 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ADRES equ 0FC3h ;# 
# 35072 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ADRESL equ 0FC3h ;# 
# 35092 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ADRESH equ 0FC4h ;# 
# 35112 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SSPCON2 equ 0FC5h ;# 
# 35207 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SSPCON1 equ 0FC6h ;# 
# 35277 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SSPSTAT equ 0FC7h ;# 
# 35509 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SSPADD equ 0FC8h ;# 
# 35579 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SSPBUF equ 0FC9h ;# 
# 35599 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
T2CON equ 0FCAh ;# 
# 35670 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PR2 equ 0FCBh ;# 
# 35675 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
MEMCON equ 0FCBh ;# 
# 35796 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR2 equ 0FCCh ;# 
# 35816 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
T1CON equ 0FCDh ;# 
# 35918 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR1 equ 0FCEh ;# 
# 35925 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR1L equ 0FCEh ;# 
# 35945 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR1H equ 0FCFh ;# 
# 35965 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RCON equ 0FD0h ;# 
# 36118 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
WDTCON equ 0FD1h ;# 
# 36178 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
OSCCON2 equ 0FD2h ;# 
# 36250 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
OSCCON equ 0FD3h ;# 
# 36327 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
T0CON equ 0FD5h ;# 
# 36397 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR0 equ 0FD6h ;# 
# 36404 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR0L equ 0FD6h ;# 
# 36424 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR0H equ 0FD7h ;# 
# 36444 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
STATUS equ 0FD8h ;# 
# 36515 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
FSR2 equ 0FD9h ;# 
# 36522 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
FSR2L equ 0FD9h ;# 
# 36542 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
FSR2H equ 0FDAh ;# 
# 36562 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PLUSW2 equ 0FDBh ;# 
# 36582 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PREINC2 equ 0FDCh ;# 
# 36602 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
POSTDEC2 equ 0FDDh ;# 
# 36622 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
POSTINC2 equ 0FDEh ;# 
# 36642 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
INDF2 equ 0FDFh ;# 
# 36662 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
BSR equ 0FE0h ;# 
# 36682 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
FSR1 equ 0FE1h ;# 
# 36689 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
FSR1L equ 0FE1h ;# 
# 36709 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
FSR1H equ 0FE2h ;# 
# 36729 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PLUSW1 equ 0FE3h ;# 
# 36749 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PREINC1 equ 0FE4h ;# 
# 36769 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
POSTDEC1 equ 0FE5h ;# 
# 36789 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
POSTINC1 equ 0FE6h ;# 
# 36809 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
INDF1 equ 0FE7h ;# 
# 36829 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
WREG equ 0FE8h ;# 
# 36849 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
FSR0 equ 0FE9h ;# 
# 36856 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
FSR0L equ 0FE9h ;# 
# 36876 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
FSR0H equ 0FEAh ;# 
# 36896 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PLUSW0 equ 0FEBh ;# 
# 36916 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PREINC0 equ 0FECh ;# 
# 36936 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
POSTDEC0 equ 0FEDh ;# 
# 36956 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
POSTINC0 equ 0FEEh ;# 
# 36976 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
INDF0 equ 0FEFh ;# 
# 36996 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
INTCON3 equ 0FF0h ;# 
# 37108 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
INTCON2 equ 0FF1h ;# 
# 37201 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
INTCON equ 0FF2h ;# 
# 37206 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
INTCON1 equ 0FF2h ;# 
# 37433 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PROD equ 0FF3h ;# 
# 37440 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PRODL equ 0FF3h ;# 
# 37460 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PRODH equ 0FF4h ;# 
# 37480 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TABLAT equ 0FF5h ;# 
# 37502 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TBLPTR equ 0FF6h ;# 
# 37509 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TBLPTRL equ 0FF6h ;# 
# 37529 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TBLPTRH equ 0FF7h ;# 
# 37549 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TBLPTRU equ 0FF8h ;# 
# 37571 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PCLAT equ 0FF9h ;# 
# 37578 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PC equ 0FF9h ;# 
# 37585 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PCL equ 0FF9h ;# 
# 37605 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PCLATH equ 0FFAh ;# 
# 37625 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PCLATU equ 0FFBh ;# 
# 37645 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
STKPTR equ 0FFCh ;# 
# 37719 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TOS equ 0FFDh ;# 
# 37726 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TOSL equ 0FFDh ;# 
# 37746 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TOSH equ 0FFEh ;# 
# 37766 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TOSU equ 0FFFh ;# 
# 54 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXERRCNT equ 0E41h ;# 
# 124 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXERRCNT equ 0E42h ;# 
# 194 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
BRGCON1 equ 0E43h ;# 
# 270 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
BRGCON2 equ 0E44h ;# 
# 355 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
BRGCON3 equ 0E45h ;# 
# 408 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFCON0 equ 0E46h ;# 
# 470 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFCON1 equ 0E47h ;# 
# 532 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF6SIDH equ 0E48h ;# 
# 652 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF6SIDL equ 0E49h ;# 
# 759 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF6EIDH equ 0E4Ah ;# 
# 879 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF6EIDL equ 0E4Bh ;# 
# 999 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF7SIDH equ 0E4Ch ;# 
# 1119 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF7SIDL equ 0E4Dh ;# 
# 1226 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF7EIDH equ 0E4Eh ;# 
# 1346 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF7EIDL equ 0E4Fh ;# 
# 1466 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF8SIDH equ 0E50h ;# 
# 1586 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF8SIDL equ 0E51h ;# 
# 1693 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF8EIDH equ 0E52h ;# 
# 1813 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF8EIDL equ 0E53h ;# 
# 1933 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF9SIDH equ 0E54h ;# 
# 2053 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF9SIDL equ 0E55h ;# 
# 2160 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF9EIDH equ 0E56h ;# 
# 2280 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF9EIDL equ 0E57h ;# 
# 2400 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF10SIDH equ 0E58h ;# 
# 2520 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF10SIDL equ 0E59h ;# 
# 2627 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF10EIDH equ 0E5Ah ;# 
# 2747 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF10EIDL equ 0E5Bh ;# 
# 2867 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF11SIDH equ 0E5Ch ;# 
# 2987 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF11SIDL equ 0E5Dh ;# 
# 3094 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF11EIDH equ 0E5Eh ;# 
# 3214 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF11EIDL equ 0E5Fh ;# 
# 3334 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF12SIDH equ 0E60h ;# 
# 3454 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF12SIDL equ 0E61h ;# 
# 3561 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF12EIDH equ 0E62h ;# 
# 3681 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF12EIDL equ 0E63h ;# 
# 3801 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF13SIDH equ 0E64h ;# 
# 3921 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF13SIDL equ 0E65h ;# 
# 4028 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF13EIDH equ 0E66h ;# 
# 4148 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF13EIDL equ 0E67h ;# 
# 4268 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF14SIDH equ 0E68h ;# 
# 4388 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF14SIDL equ 0E69h ;# 
# 4495 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF14EIDH equ 0E6Ah ;# 
# 4615 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF14EIDL equ 0E6Bh ;# 
# 4735 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF15SIDH equ 0E6Ch ;# 
# 4855 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF15SIDL equ 0E6Dh ;# 
# 4962 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF15EIDH equ 0E6Eh ;# 
# 5082 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF15EIDL equ 0E6Fh ;# 
# 5202 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SDFLC equ 0E70h ;# 
# 5254 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFBCON0 equ 0E71h ;# 
# 5338 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFBCON1 equ 0E72h ;# 
# 5422 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFBCON2 equ 0E73h ;# 
# 5506 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFBCON3 equ 0E74h ;# 
# 5590 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFBCON4 equ 0E75h ;# 
# 5674 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFBCON5 equ 0E76h ;# 
# 5758 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFBCON6 equ 0E77h ;# 
# 5842 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFBCON7 equ 0E78h ;# 
# 5926 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
MSEL0 equ 0E79h ;# 
# 6014 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
MSEL1 equ 0E7Ah ;# 
# 6102 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
MSEL2 equ 0E7Bh ;# 
# 6190 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
MSEL3 equ 0E7Ch ;# 
# 6278 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
BSEL0 equ 0E7Dh ;# 
# 6329 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
BIE0 equ 0E7Eh ;# 
# 6405 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXBIE equ 0E7Fh ;# 
# 6459 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0CON equ 0E80h ;# 
# 6721 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0SIDH equ 0E81h ;# 
# 6841 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0SIDL equ 0E82h ;# 
# 6958 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0EIDH equ 0E83h ;# 
# 7078 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0EIDL equ 0E84h ;# 
# 7198 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0DLC equ 0E85h ;# 
# 7327 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0D0 equ 0E86h ;# 
# 7397 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0D1 equ 0E87h ;# 
# 7467 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0D2 equ 0E88h ;# 
# 7537 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0D3 equ 0E89h ;# 
# 7607 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0D4 equ 0E8Ah ;# 
# 7677 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0D5 equ 0E8Bh ;# 
# 7747 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0D6 equ 0E8Ch ;# 
# 7817 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0D7 equ 0E8Dh ;# 
# 7887 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO9 equ 0E8Eh ;# 
# 7998 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO9 equ 0E8Fh ;# 
# 8090 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1CON equ 0E90h ;# 
# 8352 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1SIDH equ 0E91h ;# 
# 8472 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1SIDL equ 0E92h ;# 
# 8589 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1EIDH equ 0E93h ;# 
# 8709 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1EIDL equ 0E94h ;# 
# 8829 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1DLC equ 0E95h ;# 
# 8958 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1D0 equ 0E96h ;# 
# 9028 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1D1 equ 0E97h ;# 
# 9098 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1D2 equ 0E98h ;# 
# 9168 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1D3 equ 0E99h ;# 
# 9238 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1D4 equ 0E9Ah ;# 
# 9308 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1D5 equ 0E9Bh ;# 
# 9378 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1D6 equ 0E9Ch ;# 
# 9448 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1D7 equ 0E9Dh ;# 
# 9518 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO8 equ 0E9Eh ;# 
# 9629 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO8 equ 0E9Fh ;# 
# 9721 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2CON equ 0EA0h ;# 
# 9983 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2SIDH equ 0EA1h ;# 
# 10103 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2SIDL equ 0EA2h ;# 
# 10229 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2EIDH equ 0EA3h ;# 
# 10349 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2EIDL equ 0EA4h ;# 
# 10469 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2DLC equ 0EA5h ;# 
# 10598 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2D0 equ 0EA6h ;# 
# 10668 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2D1 equ 0EA7h ;# 
# 10738 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2D2 equ 0EA8h ;# 
# 10808 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2D3 equ 0EA9h ;# 
# 10878 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2D4 equ 0EAAh ;# 
# 10948 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2D5 equ 0EABh ;# 
# 11018 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2D6 equ 0EACh ;# 
# 11088 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2D7 equ 0EADh ;# 
# 11158 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO7 equ 0EAEh ;# 
# 11269 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO7 equ 0EAFh ;# 
# 11361 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3CON equ 0EB0h ;# 
# 11623 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3SIDH equ 0EB1h ;# 
# 11743 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3SIDL equ 0EB2h ;# 
# 11869 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3EIDH equ 0EB3h ;# 
# 11989 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3EIDL equ 0EB4h ;# 
# 12109 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3DLC equ 0EB5h ;# 
# 12238 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3D0 equ 0EB6h ;# 
# 12308 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3D1 equ 0EB7h ;# 
# 12378 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3D2 equ 0EB8h ;# 
# 12448 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3D3 equ 0EB9h ;# 
# 12518 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3D4 equ 0EBAh ;# 
# 12588 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3D5 equ 0EBBh ;# 
# 12658 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3D6 equ 0EBCh ;# 
# 12728 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3D7 equ 0EBDh ;# 
# 12798 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO6 equ 0EBEh ;# 
# 12909 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO6 equ 0EBFh ;# 
# 13001 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4CON equ 0EC0h ;# 
# 13263 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4SIDH equ 0EC1h ;# 
# 13383 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4SIDL equ 0EC2h ;# 
# 13509 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4EIDH equ 0EC3h ;# 
# 13629 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4EIDL equ 0EC4h ;# 
# 13749 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4DLC equ 0EC5h ;# 
# 13878 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4D0 equ 0EC6h ;# 
# 13948 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4D1 equ 0EC7h ;# 
# 14018 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4D2 equ 0EC8h ;# 
# 14088 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4D3 equ 0EC9h ;# 
# 14158 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4D4 equ 0ECAh ;# 
# 14228 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4D5 equ 0ECBh ;# 
# 14298 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4D6 equ 0ECCh ;# 
# 14368 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4D7 equ 0ECDh ;# 
# 14438 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO5 equ 0ECEh ;# 
# 14549 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO5 equ 0ECFh ;# 
# 14641 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5CON equ 0ED0h ;# 
# 14903 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5SIDH equ 0ED1h ;# 
# 15023 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5SIDL equ 0ED2h ;# 
# 15149 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5EIDH equ 0ED3h ;# 
# 15269 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5EIDL equ 0ED4h ;# 
# 15389 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5DLC equ 0ED5h ;# 
# 15518 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5D0 equ 0ED6h ;# 
# 15588 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5D1 equ 0ED7h ;# 
# 15658 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5D2 equ 0ED8h ;# 
# 15728 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5D3 equ 0ED9h ;# 
# 15798 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5D4 equ 0EDAh ;# 
# 15868 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5D5 equ 0EDBh ;# 
# 15938 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5D6 equ 0EDCh ;# 
# 16008 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5D7 equ 0EDDh ;# 
# 16078 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO4 equ 0EDEh ;# 
# 16189 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO4 equ 0EDFh ;# 
# 16281 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF0SIDH equ 0EE0h ;# 
# 16401 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF0SIDL equ 0EE1h ;# 
# 16508 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF0EIDH equ 0EE2h ;# 
# 16628 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF0EIDL equ 0EE3h ;# 
# 16748 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF1SIDH equ 0EE4h ;# 
# 16868 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF1SIDL equ 0EE5h ;# 
# 16975 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF1EIDH equ 0EE6h ;# 
# 17095 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF1EIDL equ 0EE7h ;# 
# 17215 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF2SIDH equ 0EE8h ;# 
# 17335 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF2SIDL equ 0EE9h ;# 
# 17442 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF2EIDH equ 0EEAh ;# 
# 17562 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF2EIDL equ 0EEBh ;# 
# 17682 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF3SIDH equ 0EECh ;# 
# 17802 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF3SIDL equ 0EEDh ;# 
# 17909 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF3EIDH equ 0EEEh ;# 
# 18029 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF3EIDL equ 0EEFh ;# 
# 18149 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF4SIDH equ 0EF0h ;# 
# 18269 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF4SIDL equ 0EF1h ;# 
# 18376 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF4EIDH equ 0EF2h ;# 
# 18496 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF4EIDL equ 0EF3h ;# 
# 18616 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF5SIDH equ 0EF4h ;# 
# 18736 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF5SIDL equ 0EF5h ;# 
# 18843 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF5EIDH equ 0EF6h ;# 
# 18963 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF5EIDL equ 0EF7h ;# 
# 19083 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXM0SIDH equ 0EF8h ;# 
# 19203 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXM0SIDL equ 0EF9h ;# 
# 19310 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXM0EIDH equ 0EFAh ;# 
# 19430 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXM0EIDL equ 0EFBh ;# 
# 19550 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXM1SIDH equ 0EFCh ;# 
# 19670 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXM1SIDL equ 0EFDh ;# 
# 19777 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXM1EIDH equ 0EFEh ;# 
# 19897 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXM1EIDL equ 0EFFh ;# 
# 20017 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2CON equ 0F00h ;# 
# 20127 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2SIDH equ 0F01h ;# 
# 20247 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2SIDL equ 0F02h ;# 
# 20359 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2EIDH equ 0F03h ;# 
# 20479 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2EIDL equ 0F04h ;# 
# 20599 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2DLC equ 0F05h ;# 
# 20685 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2D0 equ 0F06h ;# 
# 20755 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2D1 equ 0F07h ;# 
# 20825 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2D2 equ 0F08h ;# 
# 20895 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2D3 equ 0F09h ;# 
# 20965 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2D4 equ 0F0Ah ;# 
# 21035 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2D5 equ 0F0Bh ;# 
# 21105 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2D6 equ 0F0Ch ;# 
# 21175 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2D7 equ 0F0Dh ;# 
# 21245 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO3 equ 0F0Eh ;# 
# 21356 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO3 equ 0F0Fh ;# 
# 21448 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1CON equ 0F10h ;# 
# 21558 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1SIDH equ 0F11h ;# 
# 21678 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1SIDL equ 0F12h ;# 
# 21790 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1EIDH equ 0F13h ;# 
# 21910 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1EIDL equ 0F14h ;# 
# 22030 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1DLC equ 0F15h ;# 
# 22116 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1D0 equ 0F16h ;# 
# 22186 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1D1 equ 0F17h ;# 
# 22256 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1D2 equ 0F18h ;# 
# 22326 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1D3 equ 0F19h ;# 
# 22396 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1D4 equ 0F1Ah ;# 
# 22466 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1D5 equ 0F1Bh ;# 
# 22536 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1D6 equ 0F1Ch ;# 
# 22606 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1D7 equ 0F1Dh ;# 
# 22676 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO2 equ 0F1Eh ;# 
# 22787 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO2 equ 0F1Fh ;# 
# 22879 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0CON equ 0F20h ;# 
# 22989 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0SIDH equ 0F21h ;# 
# 23109 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0SIDL equ 0F22h ;# 
# 23221 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0EIDH equ 0F23h ;# 
# 23341 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0EIDL equ 0F24h ;# 
# 23461 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0DLC equ 0F25h ;# 
# 23547 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0D0 equ 0F26h ;# 
# 23617 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0D1 equ 0F27h ;# 
# 23687 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0D2 equ 0F28h ;# 
# 23757 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0D3 equ 0F29h ;# 
# 23827 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0D4 equ 0F2Ah ;# 
# 23897 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0D5 equ 0F2Bh ;# 
# 23967 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0D6 equ 0F2Ch ;# 
# 24037 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0D7 equ 0F2Dh ;# 
# 24107 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO1 equ 0F2Eh ;# 
# 24218 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO1 equ 0F2Fh ;# 
# 24310 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1CON equ 0F30h ;# 
# 24470 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1SIDH equ 0F31h ;# 
# 24590 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1SIDL equ 0F32h ;# 
# 24707 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1EIDH equ 0F33h ;# 
# 24827 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1EIDL equ 0F34h ;# 
# 24947 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1DLC equ 0F35h ;# 
# 25061 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1D0 equ 0F36h ;# 
# 25131 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1D1 equ 0F37h ;# 
# 25201 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1D2 equ 0F38h ;# 
# 25271 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1D3 equ 0F39h ;# 
# 25341 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1D4 equ 0F3Ah ;# 
# 25411 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1D5 equ 0F3Bh ;# 
# 25481 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1D6 equ 0F3Ch ;# 
# 25551 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1D7 equ 0F3Dh ;# 
# 25621 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO0 equ 0F3Eh ;# 
# 25732 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO0 equ 0F3Fh ;# 
# 25824 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PSPCON equ 0F46h ;# 
# 25863 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCP5CON equ 0F47h ;# 
# 25942 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR5 equ 0F48h ;# 
# 25949 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR5L equ 0F48h ;# 
# 25969 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR5H equ 0F49h ;# 
# 25989 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCP4CON equ 0F4Ah ;# 
# 26068 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR4 equ 0F4Bh ;# 
# 26075 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR4L equ 0F4Bh ;# 
# 26095 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR4H equ 0F4Ch ;# 
# 26115 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCP3CON equ 0F4Dh ;# 
# 26194 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR3 equ 0F4Eh ;# 
# 26201 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR3L equ 0F4Eh ;# 
# 26221 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR3H equ 0F4Fh ;# 
# 26241 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCP2CON equ 0F50h ;# 
# 26246 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ECCP2CON equ 0F50h ;# 
# 26397 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR2 equ 0F51h ;# 
# 26404 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR2L equ 0F51h ;# 
# 26424 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR2H equ 0F52h ;# 
# 26444 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CTMUICON equ 0F53h ;# 
# 26520 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CTMUCONL equ 0F54h ;# 
# 26598 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CTMUCONH equ 0F55h ;# 
# 26655 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PADCFG1 equ 0F56h ;# 
# 26696 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PMD2 equ 0F57h ;# 
# 26728 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PMD1 equ 0F58h ;# 
# 26798 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PMD0 equ 0F59h ;# 
# 26875 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
IOCB equ 0F5Ah ;# 
# 26914 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
WPUB equ 0F5Bh ;# 
# 26976 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ANCON1 equ 0F5Ch ;# 
# 27076 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ANCON0 equ 0F5Dh ;# 
# 27188 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CM2CON equ 0F5Eh ;# 
# 27193 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CM2CON1 equ 0F5Eh ;# 
# 27440 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CM1CON equ 0F5Fh ;# 
# 27445 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CM1CON1 equ 0F5Fh ;# 
# 27720 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0CON equ 0F60h ;# 
# 27904 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0SIDH equ 0F61h ;# 
# 28024 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0SIDL equ 0F62h ;# 
# 28141 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0EIDH equ 0F63h ;# 
# 28261 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0EIDL equ 0F64h ;# 
# 28381 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0DLC equ 0F65h ;# 
# 28495 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0D0 equ 0F66h ;# 
# 28565 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0D1 equ 0F67h ;# 
# 28635 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0D2 equ 0F68h ;# 
# 28705 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0D3 equ 0F69h ;# 
# 28775 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0D4 equ 0F6Ah ;# 
# 28845 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0D5 equ 0F6Bh ;# 
# 28915 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0D6 equ 0F6Ch ;# 
# 28985 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0D7 equ 0F6Dh ;# 
# 29055 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT equ 0F6Eh ;# 
# 29166 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON equ 0F6Fh ;# 
# 29258 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CIOCON equ 0F70h ;# 
# 29303 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
COMSTAT equ 0F71h ;# 
# 29398 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ECANCON equ 0F72h ;# 
# 29475 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
EEDATA equ 0F73h ;# 
# 29495 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
EEADR equ 0F74h ;# 
# 29515 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
EEADRH equ 0F75h ;# 
# 29535 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIE5 equ 0F76h ;# 
# 29618 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIR5 equ 0F77h ;# 
# 29701 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
IPR5 equ 0F78h ;# 
# 29811 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXREG2 equ 0F79h ;# 
# 29831 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RCREG2 equ 0F7Ah ;# 
# 29851 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SPBRG2 equ 0F7Bh ;# 
# 29871 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SPBRGH2 equ 0F7Ch ;# 
# 29891 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SPBRGH1 equ 0F7Dh ;# 
# 29911 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
EECON2 equ 0F7Eh ;# 
# 29931 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
EECON1 equ 0F7Fh ;# 
# 29997 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PORTA equ 0F80h ;# 
# 30076 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PORTB equ 0F81h ;# 
# 30147 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PORTC equ 0F82h ;# 
# 30233 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PORTD equ 0F83h ;# 
# 30304 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PORTE equ 0F84h ;# 
# 30403 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR4 equ 0F87h ;# 
# 30423 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
T4CON equ 0F88h ;# 
# 30494 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
LATA equ 0F89h ;# 
# 30596 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
LATB equ 0F8Ah ;# 
# 30708 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
LATC equ 0F8Bh ;# 
# 30820 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
LATD equ 0F8Ch ;# 
# 30932 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
LATE equ 0F8Dh ;# 
# 30984 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SLRCON equ 0F90h ;# 
# 31028 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ODCON equ 0F91h ;# 
# 31090 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TRISA equ 0F92h ;# 
# 31147 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TRISB equ 0F93h ;# 
# 31209 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TRISC equ 0F94h ;# 
# 31271 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TRISD equ 0F95h ;# 
# 31333 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TRISE equ 0F96h ;# 
# 31365 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPTMRS equ 0F99h ;# 
# 31409 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
REFOCON equ 0F9Ah ;# 
# 31474 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
OSCTUNE equ 0F9Bh ;# 
# 31544 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PSTR1CON equ 0F9Ch ;# 
# 31610 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIE1 equ 0F9Dh ;# 
# 31687 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIR1 equ 0F9Eh ;# 
# 31764 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
IPR1 equ 0F9Fh ;# 
# 31841 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIE2 equ 0FA0h ;# 
# 31895 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIR2 equ 0FA1h ;# 
# 31949 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
IPR2 equ 0FA2h ;# 
# 32003 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIE3 equ 0FA3h ;# 
# 32091 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIR3 equ 0FA4h ;# 
# 32152 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
IPR3 equ 0FA5h ;# 
# 32213 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RCSTA2 equ 0FA6h ;# 
# 32349 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
BAUDCON1 equ 0FA7h ;# 
# 32505 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
HLVDCON equ 0FA8h ;# 
# 32575 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PR4 equ 0FA9h ;# 
# 32595 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
T1GCON equ 0FAAh ;# 
# 32699 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RCSTA1 equ 0FABh ;# 
# 32704 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RCSTA equ 0FABh ;# 
# 33037 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXSTA1 equ 0FACh ;# 
# 33042 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXSTA equ 0FACh ;# 
# 33325 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXREG1 equ 0FADh ;# 
# 33330 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXREG equ 0FADh ;# 
# 33363 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RCREG1 equ 0FAEh ;# 
# 33368 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RCREG equ 0FAEh ;# 
# 33401 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SPBRG1 equ 0FAFh ;# 
# 33406 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SPBRG equ 0FAFh ;# 
# 33439 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
T3GCON equ 0FB0h ;# 
# 33543 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
T3CON equ 0FB1h ;# 
# 33654 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR3 equ 0FB2h ;# 
# 33661 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR3L equ 0FB2h ;# 
# 33681 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR3H equ 0FB3h ;# 
# 33701 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CMSTAT equ 0FB4h ;# 
# 33706 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CMSTATUS equ 0FB4h ;# 
# 33783 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CVRCON equ 0FB5h ;# 
# 33868 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIE4 equ 0FB6h ;# 
# 33925 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIR4 equ 0FB7h ;# 
# 33982 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
IPR4 equ 0FB8h ;# 
# 34047 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
BAUDCON2 equ 0FB9h ;# 
# 34179 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXSTA2 equ 0FBAh ;# 
# 34306 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCP1CON equ 0FBBh ;# 
# 34311 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ECCP1CON equ 0FBBh ;# 
# 34498 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR1 equ 0FBCh ;# 
# 34505 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR1L equ 0FBCh ;# 
# 34525 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR1H equ 0FBDh ;# 
# 34545 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ECCP1DEL equ 0FBEh ;# 
# 34550 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PWM1CON equ 0FBEh ;# 
# 34683 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ECCP1AS equ 0FBFh ;# 
# 34765 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ADCON2 equ 0FC0h ;# 
# 34836 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ADCON1 equ 0FC1h ;# 
# 34940 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ADCON0 equ 0FC2h ;# 
# 35065 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ADRES equ 0FC3h ;# 
# 35072 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ADRESL equ 0FC3h ;# 
# 35092 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ADRESH equ 0FC4h ;# 
# 35112 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SSPCON2 equ 0FC5h ;# 
# 35207 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SSPCON1 equ 0FC6h ;# 
# 35277 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SSPSTAT equ 0FC7h ;# 
# 35509 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SSPADD equ 0FC8h ;# 
# 35579 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SSPBUF equ 0FC9h ;# 
# 35599 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
T2CON equ 0FCAh ;# 
# 35670 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PR2 equ 0FCBh ;# 
# 35675 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
MEMCON equ 0FCBh ;# 
# 35796 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR2 equ 0FCCh ;# 
# 35816 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
T1CON equ 0FCDh ;# 
# 35918 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR1 equ 0FCEh ;# 
# 35925 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR1L equ 0FCEh ;# 
# 35945 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR1H equ 0FCFh ;# 
# 35965 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RCON equ 0FD0h ;# 
# 36118 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
WDTCON equ 0FD1h ;# 
# 36178 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
OSCCON2 equ 0FD2h ;# 
# 36250 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
OSCCON equ 0FD3h ;# 
# 36327 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
T0CON equ 0FD5h ;# 
# 36397 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR0 equ 0FD6h ;# 
# 36404 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR0L equ 0FD6h ;# 
# 36424 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR0H equ 0FD7h ;# 
# 36444 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
STATUS equ 0FD8h ;# 
# 36515 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
FSR2 equ 0FD9h ;# 
# 36522 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
FSR2L equ 0FD9h ;# 
# 36542 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
FSR2H equ 0FDAh ;# 
# 36562 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PLUSW2 equ 0FDBh ;# 
# 36582 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PREINC2 equ 0FDCh ;# 
# 36602 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
POSTDEC2 equ 0FDDh ;# 
# 36622 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
POSTINC2 equ 0FDEh ;# 
# 36642 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
INDF2 equ 0FDFh ;# 
# 36662 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
BSR equ 0FE0h ;# 
# 36682 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
FSR1 equ 0FE1h ;# 
# 36689 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
FSR1L equ 0FE1h ;# 
# 36709 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
FSR1H equ 0FE2h ;# 
# 36729 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PLUSW1 equ 0FE3h ;# 
# 36749 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PREINC1 equ 0FE4h ;# 
# 36769 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
POSTDEC1 equ 0FE5h ;# 
# 36789 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
POSTINC1 equ 0FE6h ;# 
# 36809 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
INDF1 equ 0FE7h ;# 
# 36829 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
WREG equ 0FE8h ;# 
# 36849 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
FSR0 equ 0FE9h ;# 
# 36856 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
FSR0L equ 0FE9h ;# 
# 36876 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
FSR0H equ 0FEAh ;# 
# 36896 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PLUSW0 equ 0FEBh ;# 
# 36916 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PREINC0 equ 0FECh ;# 
# 36936 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
POSTDEC0 equ 0FEDh ;# 
# 36956 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
POSTINC0 equ 0FEEh ;# 
# 36976 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
INDF0 equ 0FEFh ;# 
# 36996 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
INTCON3 equ 0FF0h ;# 
# 37108 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
INTCON2 equ 0FF1h ;# 
# 37201 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
INTCON equ 0FF2h ;# 
# 37206 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
INTCON1 equ 0FF2h ;# 
# 37433 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PROD equ 0FF3h ;# 
# 37440 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PRODL equ 0FF3h ;# 
# 37460 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PRODH equ 0FF4h ;# 
# 37480 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TABLAT equ 0FF5h ;# 
# 37502 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TBLPTR equ 0FF6h ;# 
# 37509 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TBLPTRL equ 0FF6h ;# 
# 37529 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TBLPTRH equ 0FF7h ;# 
# 37549 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TBLPTRU equ 0FF8h ;# 
# 37571 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PCLAT equ 0FF9h ;# 
# 37578 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PC equ 0FF9h ;# 
# 37585 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PCL equ 0FF9h ;# 
# 37605 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PCLATH equ 0FFAh ;# 
# 37625 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PCLATU equ 0FFBh ;# 
# 37645 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
STKPTR equ 0FFCh ;# 
# 37719 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TOS equ 0FFDh ;# 
# 37726 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TOSL equ 0FFDh ;# 
# 37746 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TOSH equ 0FFEh ;# 
# 37766 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TOSU equ 0FFFh ;# 
# 54 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXERRCNT equ 0E41h ;# 
# 124 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXERRCNT equ 0E42h ;# 
# 194 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
BRGCON1 equ 0E43h ;# 
# 270 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
BRGCON2 equ 0E44h ;# 
# 355 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
BRGCON3 equ 0E45h ;# 
# 408 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFCON0 equ 0E46h ;# 
# 470 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFCON1 equ 0E47h ;# 
# 532 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF6SIDH equ 0E48h ;# 
# 652 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF6SIDL equ 0E49h ;# 
# 759 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF6EIDH equ 0E4Ah ;# 
# 879 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF6EIDL equ 0E4Bh ;# 
# 999 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF7SIDH equ 0E4Ch ;# 
# 1119 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF7SIDL equ 0E4Dh ;# 
# 1226 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF7EIDH equ 0E4Eh ;# 
# 1346 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF7EIDL equ 0E4Fh ;# 
# 1466 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF8SIDH equ 0E50h ;# 
# 1586 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF8SIDL equ 0E51h ;# 
# 1693 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF8EIDH equ 0E52h ;# 
# 1813 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF8EIDL equ 0E53h ;# 
# 1933 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF9SIDH equ 0E54h ;# 
# 2053 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF9SIDL equ 0E55h ;# 
# 2160 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF9EIDH equ 0E56h ;# 
# 2280 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF9EIDL equ 0E57h ;# 
# 2400 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF10SIDH equ 0E58h ;# 
# 2520 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF10SIDL equ 0E59h ;# 
# 2627 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF10EIDH equ 0E5Ah ;# 
# 2747 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF10EIDL equ 0E5Bh ;# 
# 2867 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF11SIDH equ 0E5Ch ;# 
# 2987 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF11SIDL equ 0E5Dh ;# 
# 3094 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF11EIDH equ 0E5Eh ;# 
# 3214 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF11EIDL equ 0E5Fh ;# 
# 3334 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF12SIDH equ 0E60h ;# 
# 3454 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF12SIDL equ 0E61h ;# 
# 3561 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF12EIDH equ 0E62h ;# 
# 3681 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF12EIDL equ 0E63h ;# 
# 3801 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF13SIDH equ 0E64h ;# 
# 3921 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF13SIDL equ 0E65h ;# 
# 4028 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF13EIDH equ 0E66h ;# 
# 4148 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF13EIDL equ 0E67h ;# 
# 4268 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF14SIDH equ 0E68h ;# 
# 4388 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF14SIDL equ 0E69h ;# 
# 4495 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF14EIDH equ 0E6Ah ;# 
# 4615 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF14EIDL equ 0E6Bh ;# 
# 4735 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF15SIDH equ 0E6Ch ;# 
# 4855 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF15SIDL equ 0E6Dh ;# 
# 4962 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF15EIDH equ 0E6Eh ;# 
# 5082 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF15EIDL equ 0E6Fh ;# 
# 5202 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SDFLC equ 0E70h ;# 
# 5254 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFBCON0 equ 0E71h ;# 
# 5338 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFBCON1 equ 0E72h ;# 
# 5422 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFBCON2 equ 0E73h ;# 
# 5506 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFBCON3 equ 0E74h ;# 
# 5590 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFBCON4 equ 0E75h ;# 
# 5674 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFBCON5 equ 0E76h ;# 
# 5758 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFBCON6 equ 0E77h ;# 
# 5842 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFBCON7 equ 0E78h ;# 
# 5926 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
MSEL0 equ 0E79h ;# 
# 6014 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
MSEL1 equ 0E7Ah ;# 
# 6102 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
MSEL2 equ 0E7Bh ;# 
# 6190 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
MSEL3 equ 0E7Ch ;# 
# 6278 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
BSEL0 equ 0E7Dh ;# 
# 6329 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
BIE0 equ 0E7Eh ;# 
# 6405 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXBIE equ 0E7Fh ;# 
# 6459 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0CON equ 0E80h ;# 
# 6721 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0SIDH equ 0E81h ;# 
# 6841 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0SIDL equ 0E82h ;# 
# 6958 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0EIDH equ 0E83h ;# 
# 7078 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0EIDL equ 0E84h ;# 
# 7198 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0DLC equ 0E85h ;# 
# 7327 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0D0 equ 0E86h ;# 
# 7397 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0D1 equ 0E87h ;# 
# 7467 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0D2 equ 0E88h ;# 
# 7537 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0D3 equ 0E89h ;# 
# 7607 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0D4 equ 0E8Ah ;# 
# 7677 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0D5 equ 0E8Bh ;# 
# 7747 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0D6 equ 0E8Ch ;# 
# 7817 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0D7 equ 0E8Dh ;# 
# 7887 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO9 equ 0E8Eh ;# 
# 7998 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO9 equ 0E8Fh ;# 
# 8090 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1CON equ 0E90h ;# 
# 8352 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1SIDH equ 0E91h ;# 
# 8472 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1SIDL equ 0E92h ;# 
# 8589 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1EIDH equ 0E93h ;# 
# 8709 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1EIDL equ 0E94h ;# 
# 8829 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1DLC equ 0E95h ;# 
# 8958 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1D0 equ 0E96h ;# 
# 9028 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1D1 equ 0E97h ;# 
# 9098 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1D2 equ 0E98h ;# 
# 9168 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1D3 equ 0E99h ;# 
# 9238 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1D4 equ 0E9Ah ;# 
# 9308 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1D5 equ 0E9Bh ;# 
# 9378 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1D6 equ 0E9Ch ;# 
# 9448 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1D7 equ 0E9Dh ;# 
# 9518 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO8 equ 0E9Eh ;# 
# 9629 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO8 equ 0E9Fh ;# 
# 9721 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2CON equ 0EA0h ;# 
# 9983 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2SIDH equ 0EA1h ;# 
# 10103 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2SIDL equ 0EA2h ;# 
# 10229 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2EIDH equ 0EA3h ;# 
# 10349 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2EIDL equ 0EA4h ;# 
# 10469 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2DLC equ 0EA5h ;# 
# 10598 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2D0 equ 0EA6h ;# 
# 10668 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2D1 equ 0EA7h ;# 
# 10738 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2D2 equ 0EA8h ;# 
# 10808 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2D3 equ 0EA9h ;# 
# 10878 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2D4 equ 0EAAh ;# 
# 10948 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2D5 equ 0EABh ;# 
# 11018 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2D6 equ 0EACh ;# 
# 11088 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2D7 equ 0EADh ;# 
# 11158 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO7 equ 0EAEh ;# 
# 11269 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO7 equ 0EAFh ;# 
# 11361 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3CON equ 0EB0h ;# 
# 11623 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3SIDH equ 0EB1h ;# 
# 11743 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3SIDL equ 0EB2h ;# 
# 11869 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3EIDH equ 0EB3h ;# 
# 11989 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3EIDL equ 0EB4h ;# 
# 12109 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3DLC equ 0EB5h ;# 
# 12238 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3D0 equ 0EB6h ;# 
# 12308 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3D1 equ 0EB7h ;# 
# 12378 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3D2 equ 0EB8h ;# 
# 12448 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3D3 equ 0EB9h ;# 
# 12518 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3D4 equ 0EBAh ;# 
# 12588 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3D5 equ 0EBBh ;# 
# 12658 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3D6 equ 0EBCh ;# 
# 12728 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3D7 equ 0EBDh ;# 
# 12798 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO6 equ 0EBEh ;# 
# 12909 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO6 equ 0EBFh ;# 
# 13001 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4CON equ 0EC0h ;# 
# 13263 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4SIDH equ 0EC1h ;# 
# 13383 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4SIDL equ 0EC2h ;# 
# 13509 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4EIDH equ 0EC3h ;# 
# 13629 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4EIDL equ 0EC4h ;# 
# 13749 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4DLC equ 0EC5h ;# 
# 13878 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4D0 equ 0EC6h ;# 
# 13948 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4D1 equ 0EC7h ;# 
# 14018 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4D2 equ 0EC8h ;# 
# 14088 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4D3 equ 0EC9h ;# 
# 14158 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4D4 equ 0ECAh ;# 
# 14228 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4D5 equ 0ECBh ;# 
# 14298 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4D6 equ 0ECCh ;# 
# 14368 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4D7 equ 0ECDh ;# 
# 14438 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO5 equ 0ECEh ;# 
# 14549 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO5 equ 0ECFh ;# 
# 14641 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5CON equ 0ED0h ;# 
# 14903 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5SIDH equ 0ED1h ;# 
# 15023 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5SIDL equ 0ED2h ;# 
# 15149 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5EIDH equ 0ED3h ;# 
# 15269 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5EIDL equ 0ED4h ;# 
# 15389 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5DLC equ 0ED5h ;# 
# 15518 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5D0 equ 0ED6h ;# 
# 15588 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5D1 equ 0ED7h ;# 
# 15658 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5D2 equ 0ED8h ;# 
# 15728 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5D3 equ 0ED9h ;# 
# 15798 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5D4 equ 0EDAh ;# 
# 15868 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5D5 equ 0EDBh ;# 
# 15938 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5D6 equ 0EDCh ;# 
# 16008 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5D7 equ 0EDDh ;# 
# 16078 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO4 equ 0EDEh ;# 
# 16189 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO4 equ 0EDFh ;# 
# 16281 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF0SIDH equ 0EE0h ;# 
# 16401 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF0SIDL equ 0EE1h ;# 
# 16508 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF0EIDH equ 0EE2h ;# 
# 16628 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF0EIDL equ 0EE3h ;# 
# 16748 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF1SIDH equ 0EE4h ;# 
# 16868 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF1SIDL equ 0EE5h ;# 
# 16975 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF1EIDH equ 0EE6h ;# 
# 17095 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF1EIDL equ 0EE7h ;# 
# 17215 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF2SIDH equ 0EE8h ;# 
# 17335 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF2SIDL equ 0EE9h ;# 
# 17442 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF2EIDH equ 0EEAh ;# 
# 17562 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF2EIDL equ 0EEBh ;# 
# 17682 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF3SIDH equ 0EECh ;# 
# 17802 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF3SIDL equ 0EEDh ;# 
# 17909 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF3EIDH equ 0EEEh ;# 
# 18029 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF3EIDL equ 0EEFh ;# 
# 18149 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF4SIDH equ 0EF0h ;# 
# 18269 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF4SIDL equ 0EF1h ;# 
# 18376 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF4EIDH equ 0EF2h ;# 
# 18496 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF4EIDL equ 0EF3h ;# 
# 18616 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF5SIDH equ 0EF4h ;# 
# 18736 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF5SIDL equ 0EF5h ;# 
# 18843 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF5EIDH equ 0EF6h ;# 
# 18963 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF5EIDL equ 0EF7h ;# 
# 19083 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXM0SIDH equ 0EF8h ;# 
# 19203 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXM0SIDL equ 0EF9h ;# 
# 19310 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXM0EIDH equ 0EFAh ;# 
# 19430 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXM0EIDL equ 0EFBh ;# 
# 19550 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXM1SIDH equ 0EFCh ;# 
# 19670 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXM1SIDL equ 0EFDh ;# 
# 19777 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXM1EIDH equ 0EFEh ;# 
# 19897 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXM1EIDL equ 0EFFh ;# 
# 20017 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2CON equ 0F00h ;# 
# 20127 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2SIDH equ 0F01h ;# 
# 20247 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2SIDL equ 0F02h ;# 
# 20359 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2EIDH equ 0F03h ;# 
# 20479 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2EIDL equ 0F04h ;# 
# 20599 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2DLC equ 0F05h ;# 
# 20685 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2D0 equ 0F06h ;# 
# 20755 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2D1 equ 0F07h ;# 
# 20825 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2D2 equ 0F08h ;# 
# 20895 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2D3 equ 0F09h ;# 
# 20965 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2D4 equ 0F0Ah ;# 
# 21035 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2D5 equ 0F0Bh ;# 
# 21105 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2D6 equ 0F0Ch ;# 
# 21175 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2D7 equ 0F0Dh ;# 
# 21245 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO3 equ 0F0Eh ;# 
# 21356 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO3 equ 0F0Fh ;# 
# 21448 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1CON equ 0F10h ;# 
# 21558 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1SIDH equ 0F11h ;# 
# 21678 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1SIDL equ 0F12h ;# 
# 21790 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1EIDH equ 0F13h ;# 
# 21910 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1EIDL equ 0F14h ;# 
# 22030 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1DLC equ 0F15h ;# 
# 22116 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1D0 equ 0F16h ;# 
# 22186 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1D1 equ 0F17h ;# 
# 22256 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1D2 equ 0F18h ;# 
# 22326 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1D3 equ 0F19h ;# 
# 22396 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1D4 equ 0F1Ah ;# 
# 22466 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1D5 equ 0F1Bh ;# 
# 22536 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1D6 equ 0F1Ch ;# 
# 22606 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1D7 equ 0F1Dh ;# 
# 22676 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO2 equ 0F1Eh ;# 
# 22787 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO2 equ 0F1Fh ;# 
# 22879 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0CON equ 0F20h ;# 
# 22989 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0SIDH equ 0F21h ;# 
# 23109 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0SIDL equ 0F22h ;# 
# 23221 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0EIDH equ 0F23h ;# 
# 23341 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0EIDL equ 0F24h ;# 
# 23461 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0DLC equ 0F25h ;# 
# 23547 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0D0 equ 0F26h ;# 
# 23617 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0D1 equ 0F27h ;# 
# 23687 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0D2 equ 0F28h ;# 
# 23757 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0D3 equ 0F29h ;# 
# 23827 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0D4 equ 0F2Ah ;# 
# 23897 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0D5 equ 0F2Bh ;# 
# 23967 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0D6 equ 0F2Ch ;# 
# 24037 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0D7 equ 0F2Dh ;# 
# 24107 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO1 equ 0F2Eh ;# 
# 24218 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO1 equ 0F2Fh ;# 
# 24310 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1CON equ 0F30h ;# 
# 24470 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1SIDH equ 0F31h ;# 
# 24590 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1SIDL equ 0F32h ;# 
# 24707 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1EIDH equ 0F33h ;# 
# 24827 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1EIDL equ 0F34h ;# 
# 24947 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1DLC equ 0F35h ;# 
# 25061 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1D0 equ 0F36h ;# 
# 25131 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1D1 equ 0F37h ;# 
# 25201 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1D2 equ 0F38h ;# 
# 25271 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1D3 equ 0F39h ;# 
# 25341 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1D4 equ 0F3Ah ;# 
# 25411 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1D5 equ 0F3Bh ;# 
# 25481 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1D6 equ 0F3Ch ;# 
# 25551 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1D7 equ 0F3Dh ;# 
# 25621 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO0 equ 0F3Eh ;# 
# 25732 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO0 equ 0F3Fh ;# 
# 25824 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PSPCON equ 0F46h ;# 
# 25863 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCP5CON equ 0F47h ;# 
# 25942 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR5 equ 0F48h ;# 
# 25949 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR5L equ 0F48h ;# 
# 25969 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR5H equ 0F49h ;# 
# 25989 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCP4CON equ 0F4Ah ;# 
# 26068 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR4 equ 0F4Bh ;# 
# 26075 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR4L equ 0F4Bh ;# 
# 26095 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR4H equ 0F4Ch ;# 
# 26115 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCP3CON equ 0F4Dh ;# 
# 26194 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR3 equ 0F4Eh ;# 
# 26201 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR3L equ 0F4Eh ;# 
# 26221 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR3H equ 0F4Fh ;# 
# 26241 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCP2CON equ 0F50h ;# 
# 26246 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ECCP2CON equ 0F50h ;# 
# 26397 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR2 equ 0F51h ;# 
# 26404 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR2L equ 0F51h ;# 
# 26424 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR2H equ 0F52h ;# 
# 26444 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CTMUICON equ 0F53h ;# 
# 26520 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CTMUCONL equ 0F54h ;# 
# 26598 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CTMUCONH equ 0F55h ;# 
# 26655 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PADCFG1 equ 0F56h ;# 
# 26696 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PMD2 equ 0F57h ;# 
# 26728 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PMD1 equ 0F58h ;# 
# 26798 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PMD0 equ 0F59h ;# 
# 26875 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
IOCB equ 0F5Ah ;# 
# 26914 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
WPUB equ 0F5Bh ;# 
# 26976 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ANCON1 equ 0F5Ch ;# 
# 27076 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ANCON0 equ 0F5Dh ;# 
# 27188 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CM2CON equ 0F5Eh ;# 
# 27193 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CM2CON1 equ 0F5Eh ;# 
# 27440 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CM1CON equ 0F5Fh ;# 
# 27445 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CM1CON1 equ 0F5Fh ;# 
# 27720 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0CON equ 0F60h ;# 
# 27904 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0SIDH equ 0F61h ;# 
# 28024 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0SIDL equ 0F62h ;# 
# 28141 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0EIDH equ 0F63h ;# 
# 28261 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0EIDL equ 0F64h ;# 
# 28381 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0DLC equ 0F65h ;# 
# 28495 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0D0 equ 0F66h ;# 
# 28565 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0D1 equ 0F67h ;# 
# 28635 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0D2 equ 0F68h ;# 
# 28705 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0D3 equ 0F69h ;# 
# 28775 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0D4 equ 0F6Ah ;# 
# 28845 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0D5 equ 0F6Bh ;# 
# 28915 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0D6 equ 0F6Ch ;# 
# 28985 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0D7 equ 0F6Dh ;# 
# 29055 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT equ 0F6Eh ;# 
# 29166 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON equ 0F6Fh ;# 
# 29258 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CIOCON equ 0F70h ;# 
# 29303 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
COMSTAT equ 0F71h ;# 
# 29398 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ECANCON equ 0F72h ;# 
# 29475 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
EEDATA equ 0F73h ;# 
# 29495 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
EEADR equ 0F74h ;# 
# 29515 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
EEADRH equ 0F75h ;# 
# 29535 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIE5 equ 0F76h ;# 
# 29618 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIR5 equ 0F77h ;# 
# 29701 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
IPR5 equ 0F78h ;# 
# 29811 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXREG2 equ 0F79h ;# 
# 29831 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RCREG2 equ 0F7Ah ;# 
# 29851 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SPBRG2 equ 0F7Bh ;# 
# 29871 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SPBRGH2 equ 0F7Ch ;# 
# 29891 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SPBRGH1 equ 0F7Dh ;# 
# 29911 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
EECON2 equ 0F7Eh ;# 
# 29931 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
EECON1 equ 0F7Fh ;# 
# 29997 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PORTA equ 0F80h ;# 
# 30076 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PORTB equ 0F81h ;# 
# 30147 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PORTC equ 0F82h ;# 
# 30233 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PORTD equ 0F83h ;# 
# 30304 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PORTE equ 0F84h ;# 
# 30403 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR4 equ 0F87h ;# 
# 30423 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
T4CON equ 0F88h ;# 
# 30494 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
LATA equ 0F89h ;# 
# 30596 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
LATB equ 0F8Ah ;# 
# 30708 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
LATC equ 0F8Bh ;# 
# 30820 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
LATD equ 0F8Ch ;# 
# 30932 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
LATE equ 0F8Dh ;# 
# 30984 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SLRCON equ 0F90h ;# 
# 31028 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ODCON equ 0F91h ;# 
# 31090 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TRISA equ 0F92h ;# 
# 31147 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TRISB equ 0F93h ;# 
# 31209 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TRISC equ 0F94h ;# 
# 31271 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TRISD equ 0F95h ;# 
# 31333 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TRISE equ 0F96h ;# 
# 31365 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPTMRS equ 0F99h ;# 
# 31409 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
REFOCON equ 0F9Ah ;# 
# 31474 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
OSCTUNE equ 0F9Bh ;# 
# 31544 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PSTR1CON equ 0F9Ch ;# 
# 31610 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIE1 equ 0F9Dh ;# 
# 31687 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIR1 equ 0F9Eh ;# 
# 31764 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
IPR1 equ 0F9Fh ;# 
# 31841 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIE2 equ 0FA0h ;# 
# 31895 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIR2 equ 0FA1h ;# 
# 31949 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
IPR2 equ 0FA2h ;# 
# 32003 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIE3 equ 0FA3h ;# 
# 32091 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIR3 equ 0FA4h ;# 
# 32152 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
IPR3 equ 0FA5h ;# 
# 32213 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RCSTA2 equ 0FA6h ;# 
# 32349 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
BAUDCON1 equ 0FA7h ;# 
# 32505 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
HLVDCON equ 0FA8h ;# 
# 32575 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PR4 equ 0FA9h ;# 
# 32595 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
T1GCON equ 0FAAh ;# 
# 32699 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RCSTA1 equ 0FABh ;# 
# 32704 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RCSTA equ 0FABh ;# 
# 33037 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXSTA1 equ 0FACh ;# 
# 33042 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXSTA equ 0FACh ;# 
# 33325 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXREG1 equ 0FADh ;# 
# 33330 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXREG equ 0FADh ;# 
# 33363 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RCREG1 equ 0FAEh ;# 
# 33368 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RCREG equ 0FAEh ;# 
# 33401 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SPBRG1 equ 0FAFh ;# 
# 33406 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SPBRG equ 0FAFh ;# 
# 33439 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
T3GCON equ 0FB0h ;# 
# 33543 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
T3CON equ 0FB1h ;# 
# 33654 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR3 equ 0FB2h ;# 
# 33661 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR3L equ 0FB2h ;# 
# 33681 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR3H equ 0FB3h ;# 
# 33701 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CMSTAT equ 0FB4h ;# 
# 33706 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CMSTATUS equ 0FB4h ;# 
# 33783 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CVRCON equ 0FB5h ;# 
# 33868 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIE4 equ 0FB6h ;# 
# 33925 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIR4 equ 0FB7h ;# 
# 33982 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
IPR4 equ 0FB8h ;# 
# 34047 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
BAUDCON2 equ 0FB9h ;# 
# 34179 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXSTA2 equ 0FBAh ;# 
# 34306 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCP1CON equ 0FBBh ;# 
# 34311 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ECCP1CON equ 0FBBh ;# 
# 34498 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR1 equ 0FBCh ;# 
# 34505 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR1L equ 0FBCh ;# 
# 34525 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR1H equ 0FBDh ;# 
# 34545 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ECCP1DEL equ 0FBEh ;# 
# 34550 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PWM1CON equ 0FBEh ;# 
# 34683 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ECCP1AS equ 0FBFh ;# 
# 34765 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ADCON2 equ 0FC0h ;# 
# 34836 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ADCON1 equ 0FC1h ;# 
# 34940 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ADCON0 equ 0FC2h ;# 
# 35065 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ADRES equ 0FC3h ;# 
# 35072 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ADRESL equ 0FC3h ;# 
# 35092 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ADRESH equ 0FC4h ;# 
# 35112 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SSPCON2 equ 0FC5h ;# 
# 35207 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SSPCON1 equ 0FC6h ;# 
# 35277 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SSPSTAT equ 0FC7h ;# 
# 35509 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SSPADD equ 0FC8h ;# 
# 35579 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SSPBUF equ 0FC9h ;# 
# 35599 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
T2CON equ 0FCAh ;# 
# 35670 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PR2 equ 0FCBh ;# 
# 35675 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
MEMCON equ 0FCBh ;# 
# 35796 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR2 equ 0FCCh ;# 
# 35816 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
T1CON equ 0FCDh ;# 
# 35918 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR1 equ 0FCEh ;# 
# 35925 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR1L equ 0FCEh ;# 
# 35945 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR1H equ 0FCFh ;# 
# 35965 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RCON equ 0FD0h ;# 
# 36118 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
WDTCON equ 0FD1h ;# 
# 36178 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
OSCCON2 equ 0FD2h ;# 
# 36250 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
OSCCON equ 0FD3h ;# 
# 36327 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
T0CON equ 0FD5h ;# 
# 36397 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR0 equ 0FD6h ;# 
# 36404 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR0L equ 0FD6h ;# 
# 36424 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR0H equ 0FD7h ;# 
# 36444 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
STATUS equ 0FD8h ;# 
# 36515 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
FSR2 equ 0FD9h ;# 
# 36522 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
FSR2L equ 0FD9h ;# 
# 36542 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
FSR2H equ 0FDAh ;# 
# 36562 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PLUSW2 equ 0FDBh ;# 
# 36582 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PREINC2 equ 0FDCh ;# 
# 36602 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
POSTDEC2 equ 0FDDh ;# 
# 36622 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
POSTINC2 equ 0FDEh ;# 
# 36642 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
INDF2 equ 0FDFh ;# 
# 36662 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
BSR equ 0FE0h ;# 
# 36682 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
FSR1 equ 0FE1h ;# 
# 36689 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
FSR1L equ 0FE1h ;# 
# 36709 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
FSR1H equ 0FE2h ;# 
# 36729 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PLUSW1 equ 0FE3h ;# 
# 36749 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PREINC1 equ 0FE4h ;# 
# 36769 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
POSTDEC1 equ 0FE5h ;# 
# 36789 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
POSTINC1 equ 0FE6h ;# 
# 36809 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
INDF1 equ 0FE7h ;# 
# 36829 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
WREG equ 0FE8h ;# 
# 36849 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
FSR0 equ 0FE9h ;# 
# 36856 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
FSR0L equ 0FE9h ;# 
# 36876 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
FSR0H equ 0FEAh ;# 
# 36896 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PLUSW0 equ 0FEBh ;# 
# 36916 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PREINC0 equ 0FECh ;# 
# 36936 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
POSTDEC0 equ 0FEDh ;# 
# 36956 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
POSTINC0 equ 0FEEh ;# 
# 36976 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
INDF0 equ 0FEFh ;# 
# 36996 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
INTCON3 equ 0FF0h ;# 
# 37108 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
INTCON2 equ 0FF1h ;# 
# 37201 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
INTCON equ 0FF2h ;# 
# 37206 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
INTCON1 equ 0FF2h ;# 
# 37433 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PROD equ 0FF3h ;# 
# 37440 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PRODL equ 0FF3h ;# 
# 37460 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PRODH equ 0FF4h ;# 
# 37480 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TABLAT equ 0FF5h ;# 
# 37502 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TBLPTR equ 0FF6h ;# 
# 37509 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TBLPTRL equ 0FF6h ;# 
# 37529 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TBLPTRH equ 0FF7h ;# 
# 37549 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TBLPTRU equ 0FF8h ;# 
# 37571 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PCLAT equ 0FF9h ;# 
# 37578 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PC equ 0FF9h ;# 
# 37585 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PCL equ 0FF9h ;# 
# 37605 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PCLATH equ 0FFAh ;# 
# 37625 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PCLATU equ 0FFBh ;# 
# 37645 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
STKPTR equ 0FFCh ;# 
# 37719 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TOS equ 0FFDh ;# 
# 37726 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TOSL equ 0FFDh ;# 
# 37746 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TOSH equ 0FFEh ;# 
# 37766 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TOSU equ 0FFFh ;# 
# 54 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXERRCNT equ 0E41h ;# 
# 124 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXERRCNT equ 0E42h ;# 
# 194 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
BRGCON1 equ 0E43h ;# 
# 270 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
BRGCON2 equ 0E44h ;# 
# 355 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
BRGCON3 equ 0E45h ;# 
# 408 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFCON0 equ 0E46h ;# 
# 470 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFCON1 equ 0E47h ;# 
# 532 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF6SIDH equ 0E48h ;# 
# 652 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF6SIDL equ 0E49h ;# 
# 759 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF6EIDH equ 0E4Ah ;# 
# 879 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF6EIDL equ 0E4Bh ;# 
# 999 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF7SIDH equ 0E4Ch ;# 
# 1119 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF7SIDL equ 0E4Dh ;# 
# 1226 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF7EIDH equ 0E4Eh ;# 
# 1346 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF7EIDL equ 0E4Fh ;# 
# 1466 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF8SIDH equ 0E50h ;# 
# 1586 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF8SIDL equ 0E51h ;# 
# 1693 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF8EIDH equ 0E52h ;# 
# 1813 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF8EIDL equ 0E53h ;# 
# 1933 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF9SIDH equ 0E54h ;# 
# 2053 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF9SIDL equ 0E55h ;# 
# 2160 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF9EIDH equ 0E56h ;# 
# 2280 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF9EIDL equ 0E57h ;# 
# 2400 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF10SIDH equ 0E58h ;# 
# 2520 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF10SIDL equ 0E59h ;# 
# 2627 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF10EIDH equ 0E5Ah ;# 
# 2747 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF10EIDL equ 0E5Bh ;# 
# 2867 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF11SIDH equ 0E5Ch ;# 
# 2987 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF11SIDL equ 0E5Dh ;# 
# 3094 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF11EIDH equ 0E5Eh ;# 
# 3214 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF11EIDL equ 0E5Fh ;# 
# 3334 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF12SIDH equ 0E60h ;# 
# 3454 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF12SIDL equ 0E61h ;# 
# 3561 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF12EIDH equ 0E62h ;# 
# 3681 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF12EIDL equ 0E63h ;# 
# 3801 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF13SIDH equ 0E64h ;# 
# 3921 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF13SIDL equ 0E65h ;# 
# 4028 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF13EIDH equ 0E66h ;# 
# 4148 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF13EIDL equ 0E67h ;# 
# 4268 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF14SIDH equ 0E68h ;# 
# 4388 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF14SIDL equ 0E69h ;# 
# 4495 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF14EIDH equ 0E6Ah ;# 
# 4615 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF14EIDL equ 0E6Bh ;# 
# 4735 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF15SIDH equ 0E6Ch ;# 
# 4855 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF15SIDL equ 0E6Dh ;# 
# 4962 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF15EIDH equ 0E6Eh ;# 
# 5082 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF15EIDL equ 0E6Fh ;# 
# 5202 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SDFLC equ 0E70h ;# 
# 5254 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFBCON0 equ 0E71h ;# 
# 5338 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFBCON1 equ 0E72h ;# 
# 5422 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFBCON2 equ 0E73h ;# 
# 5506 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFBCON3 equ 0E74h ;# 
# 5590 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFBCON4 equ 0E75h ;# 
# 5674 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFBCON5 equ 0E76h ;# 
# 5758 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFBCON6 equ 0E77h ;# 
# 5842 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXFBCON7 equ 0E78h ;# 
# 5926 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
MSEL0 equ 0E79h ;# 
# 6014 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
MSEL1 equ 0E7Ah ;# 
# 6102 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
MSEL2 equ 0E7Bh ;# 
# 6190 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
MSEL3 equ 0E7Ch ;# 
# 6278 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
BSEL0 equ 0E7Dh ;# 
# 6329 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
BIE0 equ 0E7Eh ;# 
# 6405 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXBIE equ 0E7Fh ;# 
# 6459 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0CON equ 0E80h ;# 
# 6721 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0SIDH equ 0E81h ;# 
# 6841 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0SIDL equ 0E82h ;# 
# 6958 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0EIDH equ 0E83h ;# 
# 7078 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0EIDL equ 0E84h ;# 
# 7198 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0DLC equ 0E85h ;# 
# 7327 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0D0 equ 0E86h ;# 
# 7397 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0D1 equ 0E87h ;# 
# 7467 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0D2 equ 0E88h ;# 
# 7537 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0D3 equ 0E89h ;# 
# 7607 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0D4 equ 0E8Ah ;# 
# 7677 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0D5 equ 0E8Bh ;# 
# 7747 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0D6 equ 0E8Ch ;# 
# 7817 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B0D7 equ 0E8Dh ;# 
# 7887 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO9 equ 0E8Eh ;# 
# 7998 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO9 equ 0E8Fh ;# 
# 8090 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1CON equ 0E90h ;# 
# 8352 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1SIDH equ 0E91h ;# 
# 8472 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1SIDL equ 0E92h ;# 
# 8589 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1EIDH equ 0E93h ;# 
# 8709 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1EIDL equ 0E94h ;# 
# 8829 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1DLC equ 0E95h ;# 
# 8958 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1D0 equ 0E96h ;# 
# 9028 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1D1 equ 0E97h ;# 
# 9098 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1D2 equ 0E98h ;# 
# 9168 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1D3 equ 0E99h ;# 
# 9238 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1D4 equ 0E9Ah ;# 
# 9308 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1D5 equ 0E9Bh ;# 
# 9378 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1D6 equ 0E9Ch ;# 
# 9448 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B1D7 equ 0E9Dh ;# 
# 9518 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO8 equ 0E9Eh ;# 
# 9629 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO8 equ 0E9Fh ;# 
# 9721 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2CON equ 0EA0h ;# 
# 9983 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2SIDH equ 0EA1h ;# 
# 10103 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2SIDL equ 0EA2h ;# 
# 10229 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2EIDH equ 0EA3h ;# 
# 10349 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2EIDL equ 0EA4h ;# 
# 10469 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2DLC equ 0EA5h ;# 
# 10598 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2D0 equ 0EA6h ;# 
# 10668 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2D1 equ 0EA7h ;# 
# 10738 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2D2 equ 0EA8h ;# 
# 10808 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2D3 equ 0EA9h ;# 
# 10878 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2D4 equ 0EAAh ;# 
# 10948 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2D5 equ 0EABh ;# 
# 11018 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2D6 equ 0EACh ;# 
# 11088 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B2D7 equ 0EADh ;# 
# 11158 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO7 equ 0EAEh ;# 
# 11269 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO7 equ 0EAFh ;# 
# 11361 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3CON equ 0EB0h ;# 
# 11623 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3SIDH equ 0EB1h ;# 
# 11743 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3SIDL equ 0EB2h ;# 
# 11869 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3EIDH equ 0EB3h ;# 
# 11989 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3EIDL equ 0EB4h ;# 
# 12109 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3DLC equ 0EB5h ;# 
# 12238 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3D0 equ 0EB6h ;# 
# 12308 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3D1 equ 0EB7h ;# 
# 12378 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3D2 equ 0EB8h ;# 
# 12448 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3D3 equ 0EB9h ;# 
# 12518 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3D4 equ 0EBAh ;# 
# 12588 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3D5 equ 0EBBh ;# 
# 12658 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3D6 equ 0EBCh ;# 
# 12728 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B3D7 equ 0EBDh ;# 
# 12798 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO6 equ 0EBEh ;# 
# 12909 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO6 equ 0EBFh ;# 
# 13001 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4CON equ 0EC0h ;# 
# 13263 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4SIDH equ 0EC1h ;# 
# 13383 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4SIDL equ 0EC2h ;# 
# 13509 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4EIDH equ 0EC3h ;# 
# 13629 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4EIDL equ 0EC4h ;# 
# 13749 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4DLC equ 0EC5h ;# 
# 13878 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4D0 equ 0EC6h ;# 
# 13948 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4D1 equ 0EC7h ;# 
# 14018 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4D2 equ 0EC8h ;# 
# 14088 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4D3 equ 0EC9h ;# 
# 14158 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4D4 equ 0ECAh ;# 
# 14228 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4D5 equ 0ECBh ;# 
# 14298 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4D6 equ 0ECCh ;# 
# 14368 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B4D7 equ 0ECDh ;# 
# 14438 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO5 equ 0ECEh ;# 
# 14549 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO5 equ 0ECFh ;# 
# 14641 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5CON equ 0ED0h ;# 
# 14903 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5SIDH equ 0ED1h ;# 
# 15023 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5SIDL equ 0ED2h ;# 
# 15149 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5EIDH equ 0ED3h ;# 
# 15269 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5EIDL equ 0ED4h ;# 
# 15389 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5DLC equ 0ED5h ;# 
# 15518 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5D0 equ 0ED6h ;# 
# 15588 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5D1 equ 0ED7h ;# 
# 15658 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5D2 equ 0ED8h ;# 
# 15728 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5D3 equ 0ED9h ;# 
# 15798 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5D4 equ 0EDAh ;# 
# 15868 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5D5 equ 0EDBh ;# 
# 15938 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5D6 equ 0EDCh ;# 
# 16008 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
B5D7 equ 0EDDh ;# 
# 16078 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO4 equ 0EDEh ;# 
# 16189 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO4 equ 0EDFh ;# 
# 16281 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF0SIDH equ 0EE0h ;# 
# 16401 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF0SIDL equ 0EE1h ;# 
# 16508 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF0EIDH equ 0EE2h ;# 
# 16628 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF0EIDL equ 0EE3h ;# 
# 16748 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF1SIDH equ 0EE4h ;# 
# 16868 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF1SIDL equ 0EE5h ;# 
# 16975 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF1EIDH equ 0EE6h ;# 
# 17095 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF1EIDL equ 0EE7h ;# 
# 17215 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF2SIDH equ 0EE8h ;# 
# 17335 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF2SIDL equ 0EE9h ;# 
# 17442 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF2EIDH equ 0EEAh ;# 
# 17562 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF2EIDL equ 0EEBh ;# 
# 17682 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF3SIDH equ 0EECh ;# 
# 17802 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF3SIDL equ 0EEDh ;# 
# 17909 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF3EIDH equ 0EEEh ;# 
# 18029 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF3EIDL equ 0EEFh ;# 
# 18149 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF4SIDH equ 0EF0h ;# 
# 18269 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF4SIDL equ 0EF1h ;# 
# 18376 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF4EIDH equ 0EF2h ;# 
# 18496 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF4EIDL equ 0EF3h ;# 
# 18616 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF5SIDH equ 0EF4h ;# 
# 18736 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF5SIDL equ 0EF5h ;# 
# 18843 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF5EIDH equ 0EF6h ;# 
# 18963 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXF5EIDL equ 0EF7h ;# 
# 19083 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXM0SIDH equ 0EF8h ;# 
# 19203 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXM0SIDL equ 0EF9h ;# 
# 19310 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXM0EIDH equ 0EFAh ;# 
# 19430 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXM0EIDL equ 0EFBh ;# 
# 19550 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXM1SIDH equ 0EFCh ;# 
# 19670 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXM1SIDL equ 0EFDh ;# 
# 19777 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXM1EIDH equ 0EFEh ;# 
# 19897 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXM1EIDL equ 0EFFh ;# 
# 20017 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2CON equ 0F00h ;# 
# 20127 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2SIDH equ 0F01h ;# 
# 20247 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2SIDL equ 0F02h ;# 
# 20359 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2EIDH equ 0F03h ;# 
# 20479 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2EIDL equ 0F04h ;# 
# 20599 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2DLC equ 0F05h ;# 
# 20685 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2D0 equ 0F06h ;# 
# 20755 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2D1 equ 0F07h ;# 
# 20825 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2D2 equ 0F08h ;# 
# 20895 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2D3 equ 0F09h ;# 
# 20965 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2D4 equ 0F0Ah ;# 
# 21035 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2D5 equ 0F0Bh ;# 
# 21105 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2D6 equ 0F0Ch ;# 
# 21175 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB2D7 equ 0F0Dh ;# 
# 21245 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO3 equ 0F0Eh ;# 
# 21356 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO3 equ 0F0Fh ;# 
# 21448 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1CON equ 0F10h ;# 
# 21558 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1SIDH equ 0F11h ;# 
# 21678 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1SIDL equ 0F12h ;# 
# 21790 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1EIDH equ 0F13h ;# 
# 21910 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1EIDL equ 0F14h ;# 
# 22030 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1DLC equ 0F15h ;# 
# 22116 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1D0 equ 0F16h ;# 
# 22186 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1D1 equ 0F17h ;# 
# 22256 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1D2 equ 0F18h ;# 
# 22326 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1D3 equ 0F19h ;# 
# 22396 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1D4 equ 0F1Ah ;# 
# 22466 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1D5 equ 0F1Bh ;# 
# 22536 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1D6 equ 0F1Ch ;# 
# 22606 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB1D7 equ 0F1Dh ;# 
# 22676 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO2 equ 0F1Eh ;# 
# 22787 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO2 equ 0F1Fh ;# 
# 22879 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0CON equ 0F20h ;# 
# 22989 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0SIDH equ 0F21h ;# 
# 23109 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0SIDL equ 0F22h ;# 
# 23221 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0EIDH equ 0F23h ;# 
# 23341 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0EIDL equ 0F24h ;# 
# 23461 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0DLC equ 0F25h ;# 
# 23547 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0D0 equ 0F26h ;# 
# 23617 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0D1 equ 0F27h ;# 
# 23687 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0D2 equ 0F28h ;# 
# 23757 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0D3 equ 0F29h ;# 
# 23827 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0D4 equ 0F2Ah ;# 
# 23897 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0D5 equ 0F2Bh ;# 
# 23967 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0D6 equ 0F2Ch ;# 
# 24037 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXB0D7 equ 0F2Dh ;# 
# 24107 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO1 equ 0F2Eh ;# 
# 24218 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO1 equ 0F2Fh ;# 
# 24310 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1CON equ 0F30h ;# 
# 24470 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1SIDH equ 0F31h ;# 
# 24590 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1SIDL equ 0F32h ;# 
# 24707 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1EIDH equ 0F33h ;# 
# 24827 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1EIDL equ 0F34h ;# 
# 24947 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1DLC equ 0F35h ;# 
# 25061 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1D0 equ 0F36h ;# 
# 25131 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1D1 equ 0F37h ;# 
# 25201 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1D2 equ 0F38h ;# 
# 25271 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1D3 equ 0F39h ;# 
# 25341 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1D4 equ 0F3Ah ;# 
# 25411 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1D5 equ 0F3Bh ;# 
# 25481 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1D6 equ 0F3Ch ;# 
# 25551 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB1D7 equ 0F3Dh ;# 
# 25621 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT_RO0 equ 0F3Eh ;# 
# 25732 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON_RO0 equ 0F3Fh ;# 
# 25824 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PSPCON equ 0F46h ;# 
# 25863 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCP5CON equ 0F47h ;# 
# 25942 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR5 equ 0F48h ;# 
# 25949 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR5L equ 0F48h ;# 
# 25969 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR5H equ 0F49h ;# 
# 25989 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCP4CON equ 0F4Ah ;# 
# 26068 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR4 equ 0F4Bh ;# 
# 26075 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR4L equ 0F4Bh ;# 
# 26095 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR4H equ 0F4Ch ;# 
# 26115 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCP3CON equ 0F4Dh ;# 
# 26194 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR3 equ 0F4Eh ;# 
# 26201 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR3L equ 0F4Eh ;# 
# 26221 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR3H equ 0F4Fh ;# 
# 26241 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCP2CON equ 0F50h ;# 
# 26246 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ECCP2CON equ 0F50h ;# 
# 26397 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR2 equ 0F51h ;# 
# 26404 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR2L equ 0F51h ;# 
# 26424 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR2H equ 0F52h ;# 
# 26444 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CTMUICON equ 0F53h ;# 
# 26520 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CTMUCONL equ 0F54h ;# 
# 26598 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CTMUCONH equ 0F55h ;# 
# 26655 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PADCFG1 equ 0F56h ;# 
# 26696 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PMD2 equ 0F57h ;# 
# 26728 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PMD1 equ 0F58h ;# 
# 26798 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PMD0 equ 0F59h ;# 
# 26875 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
IOCB equ 0F5Ah ;# 
# 26914 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
WPUB equ 0F5Bh ;# 
# 26976 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ANCON1 equ 0F5Ch ;# 
# 27076 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ANCON0 equ 0F5Dh ;# 
# 27188 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CM2CON equ 0F5Eh ;# 
# 27193 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CM2CON1 equ 0F5Eh ;# 
# 27440 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CM1CON equ 0F5Fh ;# 
# 27445 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CM1CON1 equ 0F5Fh ;# 
# 27720 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0CON equ 0F60h ;# 
# 27904 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0SIDH equ 0F61h ;# 
# 28024 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0SIDL equ 0F62h ;# 
# 28141 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0EIDH equ 0F63h ;# 
# 28261 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0EIDL equ 0F64h ;# 
# 28381 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0DLC equ 0F65h ;# 
# 28495 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0D0 equ 0F66h ;# 
# 28565 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0D1 equ 0F67h ;# 
# 28635 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0D2 equ 0F68h ;# 
# 28705 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0D3 equ 0F69h ;# 
# 28775 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0D4 equ 0F6Ah ;# 
# 28845 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0D5 equ 0F6Bh ;# 
# 28915 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0D6 equ 0F6Ch ;# 
# 28985 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RXB0D7 equ 0F6Dh ;# 
# 29055 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANSTAT equ 0F6Eh ;# 
# 29166 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CANCON equ 0F6Fh ;# 
# 29258 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CIOCON equ 0F70h ;# 
# 29303 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
COMSTAT equ 0F71h ;# 
# 29398 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ECANCON equ 0F72h ;# 
# 29475 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
EEDATA equ 0F73h ;# 
# 29495 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
EEADR equ 0F74h ;# 
# 29515 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
EEADRH equ 0F75h ;# 
# 29535 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIE5 equ 0F76h ;# 
# 29618 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIR5 equ 0F77h ;# 
# 29701 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
IPR5 equ 0F78h ;# 
# 29811 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXREG2 equ 0F79h ;# 
# 29831 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RCREG2 equ 0F7Ah ;# 
# 29851 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SPBRG2 equ 0F7Bh ;# 
# 29871 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SPBRGH2 equ 0F7Ch ;# 
# 29891 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SPBRGH1 equ 0F7Dh ;# 
# 29911 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
EECON2 equ 0F7Eh ;# 
# 29931 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
EECON1 equ 0F7Fh ;# 
# 29997 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PORTA equ 0F80h ;# 
# 30076 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PORTB equ 0F81h ;# 
# 30147 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PORTC equ 0F82h ;# 
# 30233 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PORTD equ 0F83h ;# 
# 30304 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PORTE equ 0F84h ;# 
# 30403 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR4 equ 0F87h ;# 
# 30423 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
T4CON equ 0F88h ;# 
# 30494 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
LATA equ 0F89h ;# 
# 30596 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
LATB equ 0F8Ah ;# 
# 30708 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
LATC equ 0F8Bh ;# 
# 30820 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
LATD equ 0F8Ch ;# 
# 30932 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
LATE equ 0F8Dh ;# 
# 30984 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SLRCON equ 0F90h ;# 
# 31028 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ODCON equ 0F91h ;# 
# 31090 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TRISA equ 0F92h ;# 
# 31147 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TRISB equ 0F93h ;# 
# 31209 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TRISC equ 0F94h ;# 
# 31271 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TRISD equ 0F95h ;# 
# 31333 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TRISE equ 0F96h ;# 
# 31365 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPTMRS equ 0F99h ;# 
# 31409 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
REFOCON equ 0F9Ah ;# 
# 31474 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
OSCTUNE equ 0F9Bh ;# 
# 31544 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PSTR1CON equ 0F9Ch ;# 
# 31610 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIE1 equ 0F9Dh ;# 
# 31687 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIR1 equ 0F9Eh ;# 
# 31764 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
IPR1 equ 0F9Fh ;# 
# 31841 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIE2 equ 0FA0h ;# 
# 31895 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIR2 equ 0FA1h ;# 
# 31949 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
IPR2 equ 0FA2h ;# 
# 32003 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIE3 equ 0FA3h ;# 
# 32091 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIR3 equ 0FA4h ;# 
# 32152 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
IPR3 equ 0FA5h ;# 
# 32213 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RCSTA2 equ 0FA6h ;# 
# 32349 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
BAUDCON1 equ 0FA7h ;# 
# 32505 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
HLVDCON equ 0FA8h ;# 
# 32575 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PR4 equ 0FA9h ;# 
# 32595 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
T1GCON equ 0FAAh ;# 
# 32699 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RCSTA1 equ 0FABh ;# 
# 32704 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RCSTA equ 0FABh ;# 
# 33037 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXSTA1 equ 0FACh ;# 
# 33042 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXSTA equ 0FACh ;# 
# 33325 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXREG1 equ 0FADh ;# 
# 33330 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXREG equ 0FADh ;# 
# 33363 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RCREG1 equ 0FAEh ;# 
# 33368 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RCREG equ 0FAEh ;# 
# 33401 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SPBRG1 equ 0FAFh ;# 
# 33406 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SPBRG equ 0FAFh ;# 
# 33439 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
T3GCON equ 0FB0h ;# 
# 33543 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
T3CON equ 0FB1h ;# 
# 33654 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR3 equ 0FB2h ;# 
# 33661 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR3L equ 0FB2h ;# 
# 33681 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR3H equ 0FB3h ;# 
# 33701 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CMSTAT equ 0FB4h ;# 
# 33706 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CMSTATUS equ 0FB4h ;# 
# 33783 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CVRCON equ 0FB5h ;# 
# 33868 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIE4 equ 0FB6h ;# 
# 33925 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PIR4 equ 0FB7h ;# 
# 33982 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
IPR4 equ 0FB8h ;# 
# 34047 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
BAUDCON2 equ 0FB9h ;# 
# 34179 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TXSTA2 equ 0FBAh ;# 
# 34306 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCP1CON equ 0FBBh ;# 
# 34311 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ECCP1CON equ 0FBBh ;# 
# 34498 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR1 equ 0FBCh ;# 
# 34505 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR1L equ 0FBCh ;# 
# 34525 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
CCPR1H equ 0FBDh ;# 
# 34545 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ECCP1DEL equ 0FBEh ;# 
# 34550 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PWM1CON equ 0FBEh ;# 
# 34683 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ECCP1AS equ 0FBFh ;# 
# 34765 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ADCON2 equ 0FC0h ;# 
# 34836 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ADCON1 equ 0FC1h ;# 
# 34940 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ADCON0 equ 0FC2h ;# 
# 35065 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ADRES equ 0FC3h ;# 
# 35072 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ADRESL equ 0FC3h ;# 
# 35092 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
ADRESH equ 0FC4h ;# 
# 35112 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SSPCON2 equ 0FC5h ;# 
# 35207 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SSPCON1 equ 0FC6h ;# 
# 35277 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SSPSTAT equ 0FC7h ;# 
# 35509 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SSPADD equ 0FC8h ;# 
# 35579 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
SSPBUF equ 0FC9h ;# 
# 35599 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
T2CON equ 0FCAh ;# 
# 35670 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PR2 equ 0FCBh ;# 
# 35675 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
MEMCON equ 0FCBh ;# 
# 35796 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR2 equ 0FCCh ;# 
# 35816 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
T1CON equ 0FCDh ;# 
# 35918 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR1 equ 0FCEh ;# 
# 35925 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR1L equ 0FCEh ;# 
# 35945 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR1H equ 0FCFh ;# 
# 35965 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
RCON equ 0FD0h ;# 
# 36118 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
WDTCON equ 0FD1h ;# 
# 36178 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
OSCCON2 equ 0FD2h ;# 
# 36250 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
OSCCON equ 0FD3h ;# 
# 36327 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
T0CON equ 0FD5h ;# 
# 36397 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR0 equ 0FD6h ;# 
# 36404 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR0L equ 0FD6h ;# 
# 36424 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TMR0H equ 0FD7h ;# 
# 36444 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
STATUS equ 0FD8h ;# 
# 36515 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
FSR2 equ 0FD9h ;# 
# 36522 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
FSR2L equ 0FD9h ;# 
# 36542 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
FSR2H equ 0FDAh ;# 
# 36562 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PLUSW2 equ 0FDBh ;# 
# 36582 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PREINC2 equ 0FDCh ;# 
# 36602 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
POSTDEC2 equ 0FDDh ;# 
# 36622 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
POSTINC2 equ 0FDEh ;# 
# 36642 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
INDF2 equ 0FDFh ;# 
# 36662 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
BSR equ 0FE0h ;# 
# 36682 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
FSR1 equ 0FE1h ;# 
# 36689 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
FSR1L equ 0FE1h ;# 
# 36709 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
FSR1H equ 0FE2h ;# 
# 36729 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PLUSW1 equ 0FE3h ;# 
# 36749 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PREINC1 equ 0FE4h ;# 
# 36769 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
POSTDEC1 equ 0FE5h ;# 
# 36789 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
POSTINC1 equ 0FE6h ;# 
# 36809 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
INDF1 equ 0FE7h ;# 
# 36829 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
WREG equ 0FE8h ;# 
# 36849 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
FSR0 equ 0FE9h ;# 
# 36856 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
FSR0L equ 0FE9h ;# 
# 36876 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
FSR0H equ 0FEAh ;# 
# 36896 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PLUSW0 equ 0FEBh ;# 
# 36916 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PREINC0 equ 0FECh ;# 
# 36936 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
POSTDEC0 equ 0FEDh ;# 
# 36956 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
POSTINC0 equ 0FEEh ;# 
# 36976 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
INDF0 equ 0FEFh ;# 
# 36996 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
INTCON3 equ 0FF0h ;# 
# 37108 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
INTCON2 equ 0FF1h ;# 
# 37201 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
INTCON equ 0FF2h ;# 
# 37206 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
INTCON1 equ 0FF2h ;# 
# 37433 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PROD equ 0FF3h ;# 
# 37440 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PRODL equ 0FF3h ;# 
# 37460 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PRODH equ 0FF4h ;# 
# 37480 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TABLAT equ 0FF5h ;# 
# 37502 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TBLPTR equ 0FF6h ;# 
# 37509 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TBLPTRL equ 0FF6h ;# 
# 37529 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TBLPTRH equ 0FF7h ;# 
# 37549 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TBLPTRU equ 0FF8h ;# 
# 37571 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PCLAT equ 0FF9h ;# 
# 37578 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PC equ 0FF9h ;# 
# 37585 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PCL equ 0FF9h ;# 
# 37605 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PCLATH equ 0FFAh ;# 
# 37625 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
PCLATU equ 0FFBh ;# 
# 37645 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
STKPTR equ 0FFCh ;# 
# 37719 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TOS equ 0FFDh ;# 
# 37726 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TOSL equ 0FFDh ;# 
# 37746 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TOSH equ 0FFEh ;# 
# 37766 "C:/Program Files/Microchip/MPLABX/v6.15/packs/Microchip/PIC18F-K_DFP/1.11.281/xc8\pic\include\proc/pic18f45k80.h"
TOSU equ 0FFFh ;# 
	debug_source C
	FNCALL	_main,_disp_dashboard_info
	FNCALL	_main,_disp_menu
	FNCALL	_main,_enter_password
	FNCALL	_main,_init_config
	FNCALL	_main,_lcd_write
	FNCALL	_init_config,_init_adc
	FNCALL	_init_config,_init_ds1307
	FNCALL	_init_config,_init_i2c
	FNCALL	_init_config,_init_lcd
	FNCALL	_init_config,_init_mat_kp
	FNCALL	_init_config,_init_uart
	FNCALL	_init_lcd,_lcd_write
	FNCALL	_init_ds1307,_read_ds1307
	FNCALL	_init_ds1307,_write_ds1307
	FNCALL	_enter_password,_lcd_putch
	FNCALL	_enter_password,_lcd_putstr
	FNCALL	_enter_password,_lcd_write
	FNCALL	_enter_password,_read_mat_kp
	FNCALL	_disp_menu,_change_password
	FNCALL	_disp_menu,_clear_logs
	FNCALL	_disp_menu,_download_logs
	FNCALL	_disp_menu,_lcd_putch
	FNCALL	_disp_menu,_lcd_putstr
	FNCALL	_disp_menu,_lcd_write
	FNCALL	_disp_menu,_read_mat_kp
	FNCALL	_disp_menu,_set_time
	FNCALL	_disp_menu,_view_logs
	FNCALL	_view_logs,_i2c_eeprom_page_read
	FNCALL	_view_logs,_lcd_putstr
	FNCALL	_view_logs,_lcd_write
	FNCALL	_view_logs,_puts
	FNCALL	_view_logs,_read_mat_kp
	FNCALL	_set_time,___awmod
	FNCALL	_set_time,_lcd_putstr
	FNCALL	_set_time,_lcd_write
	FNCALL	_set_time,_read_mat_kp
	FNCALL	_set_time,_write_ds1307
	FNCALL	_write_ds1307,_i2c_start
	FNCALL	_write_ds1307,_i2c_stop
	FNCALL	_write_ds1307,_i2c_write
	FNCALL	_download_logs,_i2c_eeprom_page_read
	FNCALL	_download_logs,_lcd_putstr
	FNCALL	_download_logs,_lcd_write
	FNCALL	_download_logs,_puts
	FNCALL	_i2c_eeprom_page_read,_i2c_read
	FNCALL	_i2c_eeprom_page_read,_i2c_repeated_start
	FNCALL	_i2c_eeprom_page_read,_i2c_start
	FNCALL	_i2c_eeprom_page_read,_i2c_stop
	FNCALL	_i2c_eeprom_page_read,_i2c_write
	FNCALL	_clear_logs,_lcd_putstr
	FNCALL	_clear_logs,_lcd_write
	FNCALL	_change_password,_lcd_putch
	FNCALL	_change_password,_lcd_putstr
	FNCALL	_change_password,_lcd_write
	FNCALL	_change_password,_my_strcmp
	FNCALL	_change_password,_my_strcpy
	FNCALL	_change_password,_read_mat_kp
	FNCALL	_disp_dashboard_info,_disp_speed
	FNCALL	_disp_dashboard_info,_display_time
	FNCALL	_disp_dashboard_info,_get_gear_pos
	FNCALL	_disp_dashboard_info,_lcd_putch
	FNCALL	_disp_dashboard_info,_lcd_putstr
	FNCALL	_get_gear_pos,_lcd_putch
	FNCALL	_get_gear_pos,_lcd_putstr
	FNCALL	_get_gear_pos,_log_data
	FNCALL	_get_gear_pos,_putch
	FNCALL	_get_gear_pos,_puts
	FNCALL	_get_gear_pos,_read_mat_kp
	FNCALL	_read_mat_kp,_scan_keys
	FNCALL	_log_data,___lwdiv
	FNCALL	_log_data,___lwmod
	FNCALL	_log_data,_i2c_eeprom_write
	FNCALL	_i2c_eeprom_write,_i2c_start
	FNCALL	_i2c_eeprom_write,_i2c_stop
	FNCALL	_i2c_eeprom_write,_i2c_write
	FNCALL	_lcd_putch,_lcd_write
	FNCALL	_display_time,_lcd_putstr
	FNCALL	_display_time,_read_ds1307
	FNCALL	_read_ds1307,_i2c_read
	FNCALL	_read_ds1307,_i2c_repeated_start
	FNCALL	_read_ds1307,_i2c_start
	FNCALL	_read_ds1307,_i2c_stop
	FNCALL	_read_ds1307,_i2c_write
	FNCALL	_i2c_write,_i2c_wait
	FNCALL	_i2c_stop,_i2c_wait
	FNCALL	_i2c_start,_i2c_wait
	FNCALL	_i2c_repeated_start,_i2c_wait
	FNCALL	_i2c_read,_i2c_wait
	FNCALL	_disp_speed,___lldiv
	FNCALL	_disp_speed,___lmul
	FNCALL	_disp_speed,___lwdiv
	FNCALL	_disp_speed,___lwmod
	FNCALL	_disp_speed,_lcd_putstr
	FNCALL	_disp_speed,_puts
	FNCALL	_disp_speed,_read_adc
	FNCALL	_puts,_putch
	FNCALL	_lcd_putstr,_lcd_write
	FNROOT	_main
	global	disp_speed@F12488
	global	_menu_options
	global	_gear
	global	_password
psect	idataCOMRAM,class=CODE,space=0,delta=1,noexec
global __pidataCOMRAM
__pidataCOMRAM:
	file	"main.c"
	line	22

;initializer for _max_password_attempts
	db	low(03h)
psect	idataBANK0,class=CODE,space=0,delta=1,noexec
global __pidataBANK0
__pidataBANK0:
	file	"dashboard_operations.c"
	line	63

;initializer for disp_speed@F12488
	db	low(053h)
	db	low(050h)
	db	low(045h)
	db	low(045h)
	db	low(044h)
	db	low(020h)
	db	low(03Ah)
	db	low(020h)
	db	low(0)
	db   0
	db   0
	db   0
	file	"menu_operations.c"
	line	9

;initializer for _menu_options
		db	low(STR_9)
	db	high(STR_9)

		db	low(STR_10)
	db	high(STR_10)

		db	low(STR_11)
	db	high(STR_11)

		db	low(STR_12)
	db	high(STR_12)

		db	low(STR_13)
	db	high(STR_13)

	file	"dashboard_operations.c"
	line	8

;initializer for _gear
	db	low(04Eh)
	db	low(031h)
	db	low(032h)
	db	low(033h)
	db	low(034h)
	db	low(035h)
	db	low(036h)
	db	low(052h)
	db	low(043h)
	file	"password.c"
	line	3

;initializer for _password
	db	low(031h)
	db	low(031h)
	db	low(031h)
	db	low(031h)
	db	low(031h)
	db	low(031h)
	db	low(031h)
	db	low(031h)
	db	low(0)
	db   0
	global	_clock_reg
	global	set_time@delay
	global	get_gear_pos@delay
	global	disp_speed@delay
	global	_speed
	global	set_time@toggle_flag
	global	read_mat_kp@flag
	global	read_mat_kp@key
	global	_attempts
	global	log_data@idx
	global	get_gear_pos@idx
	global	_gear_pos
	global	_curr_eeprom_addr
	global	_log_count
	global	_toggle_disp_flag
	global	_collision_flag
	global	_time
	global	_TXREG
_TXREG	set	0xFAD
	global	_SPBRG
_SPBRG	set	0xFAF
	global	_RCSTAbits
_RCSTAbits	set	0xFAB
	global	_TXSTAbits
_TXSTAbits	set	0xFAC
	global	_PORTBbits
_PORTBbits	set	0xF81
	global	_PORTB
_PORTB	set	0xF81
	global	_TRISB
_TRISB	set	0xF93
	global	_TRISC
_TRISC	set	0xF94
	global	_TRISD
_TRISD	set	0xF95
	global	_PORTDbits
_PORTDbits	set	0xF83
	global	_PORTD
_PORTD	set	0xF83
	global	_PORTCbits
_PORTCbits	set	0xF82
	global	_SSPBUF
_SSPBUF	set	0xFC9
	global	_SSPADD
_SSPADD	set	0xFC8
	global	_SSPCON1
_SSPCON1	set	0xFC6
	global	_SSPCON2
_SSPCON2	set	0xFC5
	global	_ADCON0
_ADCON0	set	0xFC2
	global	_ADRESL
_ADRESL	set	0xFC3
	global	_ADRESH
_ADRESH	set	0xFC4
	global	_RCIF
_RCIF	set	0x7CF5
	global	_TXIF
_TXIF	set	0x7CF4
	global	_TRISC6
_TRISC6	set	0x7CA6
	global	_TRISC7
_TRISC7	set	0x7CA7
	global	_RBPU
_RBPU	set	0x7F8F
	global	_TRISD7
_TRISD7	set	0x7CAF
	global	_ACKEN
_ACKEN	set	0x7E2C
	global	_ACKDT
_ACKDT	set	0x7E2D
	global	_RCEN
_RCEN	set	0x7E2B
	global	_ACKSTAT
_ACKSTAT	set	0x7E2E
	global	_PEN
_PEN	set	0x7E2A
	global	_RSEN
_RSEN	set	0x7E29
	global	_SEN
_SEN	set	0x7E28
	global	_BCLIF
_BCLIF	set	0x7D0B
	global	_SSPIF
_SSPIF	set	0x7CF3
	global	_CKE
_CKE	set	0x7E3E
	global	_SMP
_SMP	set	0x7E3F
	global	_TRISC4
_TRISC4	set	0x7CA4
	global	_TRISC3
_TRISC3	set	0x7CA3
	global	_R_W
_R_W	set	0x7E3A
	global	_GO
_GO	set	0x7E11
	global	_ADON
_ADON	set	0x7E10
	global	_VCFG0
_VCFG0	set	0x7E0C
	global	_VCFG1
_VCFG1	set	0x7E0D
	global	_GODONE
_GODONE	set	0x7E11
	global	_ADCS2
_ADCS2	set	0x7E02
	global	_ADCS1
_ADCS1	set	0x7E01
	global	_ADCS0
_ADCS0	set	0x7E00
	global	_ACQT0
_ACQT0	set	0x7E03
	global	_ACQT1
_ACQT1	set	0x7E04
	global	_ACQT2
_ACQT2	set	0x7E05
	global	_ADFM
_ADFM	set	0x7E07
psect	mediumconst,class=MEDIUMCONST,space=0,reloc=2,noexec
global __pmediumconst
__pmediumconst:
	db	0
	
STR_27:
	db	76	;'L'
	db	111	;'o'
	db	103	;'g'
	db	115	;'s'
	db	32
	db	100	;'d'
	db	111	;'o'
	db	119	;'w'
	db	110	;'n'
	db	108	;'l'
	db	111	;'o'
	db	97	;'a'
	db	100	;'d'
	db	101	;'e'
	db	100	;'d'
	db	32
	db	115	;'s'
	db	117	;'u'
	db	99	;'c'
	db	99	;'c'
	db	101	;'e'
	db	115	;'s'
	db	115	;'s'
	db	102	;'f'
	db	117	;'u'
	db	108	;'l'
	db	108	;'l'
	db	121	;'y'
	db	13
	db	10
	db	0
	
STR_24:
	db	32
	db	32
	db	84	;'T'
	db	73	;'I'
	db	77	;'M'
	db	69	;'E'
	db	32
	db	32
	db	32
	db	32
	db	71	;'G'
	db	32
	db	32
	db	83	;'S'
	db	80	;'P'
	db	68	;'D'
	db	13
	db	10
	db	0
	
STR_26:
	db	32
	db	32
	db	32
	db	32
	db	32
	db	32
	db	32
	db	32
	db	32
	db	32
	db	32
	db	32
	db	32
	db	32
	db	32
	db	13
	db	10
	db	0
	
STR_44:
	db	80	;'P'
	db	97	;'a'
	db	115	;'s'
	db	115	;'s'
	db	119	;'w'
	db	111	;'o'
	db	114	;'r'
	db	100	;'d'
	db	32
	db	99	;'c'
	db	104	;'h'
	db	97	;'a'
	db	110	;'n'
	db	103	;'g'
	db	101	;'e'
	db	100	;'d'
	db	0
	
STR_17:
	db	83	;'S'
	db	69	;'E'
	db	84	;'T'
	db	32
	db	32
	db	32
	db	32
	db	32
	db	72	;'H'
	db	72	;'H'
	db	58	;':'
	db	77	;'M'
	db	77	;'M'
	db	58	;':'
	db	83	;'S'
	db	83	;'S'
	db	0
	
STR_32:
	db	69	;'E'
	db	110	;'n'
	db	116	;'t'
	db	101	;'e'
	db	114	;'r'
	db	32
	db	80	;'P'
	db	97	;'a'
	db	115	;'s'
	db	115	;'s'
	db	119	;'w'
	db	111	;'o'
	db	114	;'r'
	db	100	;'d'
	db	58	;':'
	db	0
	
STR_28:
	db	76	;'L'
	db	111	;'o'
	db	103	;'g'
	db	115	;'s'
	db	32
	db	100	;'d'
	db	111	;'o'
	db	119	;'w'
	db	110	;'n'
	db	108	;'l'
	db	111	;'o'
	db	97	;'a'
	db	100	;'d'
	db	101	;'e'
	db	100	;'d'
	db	0
	
STR_13:
	db	67	;'C'
	db	104	;'h'
	db	97	;'a'
	db	110	;'n'
	db	103	;'g'
	db	101	;'e'
	db	32
	db	80	;'P'
	db	97	;'a'
	db	115	;'s'
	db	115	;'s'
	db	119	;'w'
	db	111	;'o'
	db	114	;'r'
	db	100	;'d'
	db	0
	
STR_20:
	db	78	;'N'
	db	111	;'o'
	db	32
	db	108	;'l'
	db	111	;'o'
	db	103	;'g'
	db	115	;'s'
	db	32
	db	112	;'p'
	db	114	;'r'
	db	101	;'e'
	db	115	;'s'
	db	101	;'e'
	db	110	;'n'
	db	116	;'t'
	db	0
	
STR_39:
	db	87	;'W'
	db	114	;'r'
	db	111	;'o'
	db	110	;'n'
	db	103	;'g'
	db	32
	db	80	;'P'
	db	97	;'a'
	db	115	;'s'
	db	115	;'s'
	db	119	;'w'
	db	111	;'o'
	db	114	;'r'
	db	100	;'d'
	db	0
	
STR_33:
	db	80	;'P'
	db	97	;'a'
	db	115	;'s'
	db	115	;'s'
	db	119	;'w'
	db	111	;'o'
	db	114	;'r'
	db	100	;'d'
	db	32
	db	109	;'m'
	db	97	;'a'
	db	116	;'t'
	db	99	;'c'
	db	104	;'h'
	db	0
	
STR_42:
	db	69	;'E'
	db	110	;'n'
	db	116	;'t'
	db	101	;'e'
	db	114	;'r'
	db	32
	db	110	;'n'
	db	101	;'e'
	db	119	;'w'
	db	32
	db	80	;'P'
	db	97	;'a'
	db	115	;'s'
	db	115	;'s'
	db	0
	
STR_43:
	db	82	;'R'
	db	101	;'e'
	db	45
	db	69	;'E'
	db	110	;'n'
	db	116	;'t'
	db	101	;'e'
	db	114	;'r'
	db	32
	db	80	;'P'
	db	97	;'a'
	db	115	;'s'
	db	115	;'s'
	db	0
	
STR_35:
	db	78	;'N'
	db	111	;'o'
	db	32
	db	116	;'t'
	db	114	;'r'
	db	105	;'i'
	db	101	;'e'
	db	115	;'s'
	db	32
	db	108	;'l'
	db	101	;'e'
	db	102	;'f'
	db	116	;'t'
	db	0
	
STR_30:
	db	80	;'P'
	db	87	;'W'
	db	68	;'D'
	db	32
	db	78	;'N'
	db	79	;'O'
	db	84	;'T'
	db	32
	db	77	;'M'
	db	65	;'A'
	db	84	;'T'
	db	67	;'C'
	db	72	;'H'
	db	0
	
STR_34:
	db	83	;'S'
	db	117	;'u'
	db	99	;'c'
	db	99	;'c'
	db	101	;'e'
	db	115	;'s'
	db	115	;'s'
	db	102	;'f'
	db	117	;'u'
	db	108	;'l'
	db	108	;'l'
	db	121	;'y'
	db	0
	
STR_11:
	db	68	;'D'
	db	111	;'o'
	db	119	;'w'
	db	110	;'n'
	db	108	;'l'
	db	111	;'o'
	db	97	;'a'
	db	100	;'d'
	db	32
	db	108	;'l'
	db	111	;'o'
	db	103	;'g'
	db	0
	
STR_21:
	db	67	;'C'
	db	108	;'l'
	db	101	;'e'
	db	97	;'a'
	db	114	;'r'
	db	101	;'e'
	db	100	;'d'
	db	32
	db	76	;'L'
	db	111	;'o'
	db	103	;'g'
	db	115	;'s'
	db	0
	
STR_29:
	db	115	;'s'
	db	117	;'u'
	db	99	;'c'
	db	99	;'c'
	db	101	;'e'
	db	115	;'s'
	db	115	;'s'
	db	102	;'f'
	db	117	;'u'
	db	108	;'l'
	db	108	;'l'
	db	121	;'y'
	db	0
	
STR_36:
	db	82	;'R'
	db	101	;'e'
	db	115	;'s'
	db	101	;'e'
	db	116	;'t'
	db	32
	db	98	;'b'
	db	111	;'o'
	db	97	;'a'
	db	114	;'r'
	db	100	;'d'
	db	0
	
STR_19:
	db	78	;'N'
	db	111	;'o'
	db	32
	db	108	;'l'
	db	111	;'o'
	db	103	;'g'
	db	115	;'s'
	db	13
	db	10
	db	0
	
STR_31:
	db	84	;'T'
	db	82	;'R'
	db	89	;'Y'
	db	32
	db	65	;'A'
	db	71	;'G'
	db	65	;'A'
	db	73	;'I'
	db	78	;'N'
	db	0
	
STR_10:
	db	67	;'C'
	db	108	;'l'
	db	101	;'e'
	db	97	;'a'
	db	114	;'r'
	db	32
	db	108	;'l'
	db	111	;'o'
	db	103	;'g'
	db	0
	
STR_12:
	db	83	;'S'
	db	101	;'e'
	db	116	;'t'
	db	32
	db	84	;'T'
	db	105	;'i'
	db	109	;'m'
	db	101	;'e'
	db	0
	
STR_9:
	db	86	;'V'
	db	105	;'i'
	db	101	;'e'
	db	119	;'w'
	db	32
	db	108	;'l'
	db	111	;'o'
	db	103	;'g'
	db	0
	
STR_5:
	db	71	;'G'
	db	69	;'E'
	db	65	;'A'
	db	82	;'R'
	db	32
	db	58	;':'
	db	32
	db	0
	
STR_7:
	db	84	;'T'
	db	73	;'I'
	db	77	;'M'
	db	69	;'E'
	db	0
	
STR_4:
	db	48	;'0'
	db	32
	db	32
	db	0
	
STR_8:
	db	83	;'S'
	db	80	;'P'
	db	68	;'D'
	db	0
STR_45	equ	STR_29+0
STR_23	equ	STR_20+0
STR_37	equ	STR_35+0
STR_40	equ	STR_35+3
STR_38	equ	STR_36+0
STR_18	equ	STR_7+0
STR_41	equ	STR_32+0
STR_1	equ	STR_4+1
STR_14	equ	STR_4+1
STR_15	equ	STR_4+1
STR_16	equ	STR_4+1
STR_2	equ	STR_4+2
STR_22	equ	STR_19+0
STR_3	equ	STR_26+15
STR_6	equ	STR_26+15
STR_25	equ	STR_26+15
; #config settings
	config pad_punits      = on
	config apply_mask      = off
	config ignore_cmsgs    = off
	config default_configs = off
	config default_idlocs  = off
	file	"main.s"
	line	#
psect	cinit,class=CODE,delta=1,reloc=2
global __pcinit
__pcinit:
global start_initialization
start_initialization:

global __initialization
__initialization:
psect	bssCOMRAM,class=COMRAM,space=1,noexec,lowdata
global __pbssCOMRAM
__pbssCOMRAM:
	global	_clock_reg
_clock_reg:
       ds      3
set_time@delay:
       ds      2
read_mat_kp@delay:
       ds      2
get_gear_pos@delay:
       ds      2
disp_speed@delay:
       ds      2
	global	_speed
_speed:
       ds      2
set_time@toggle_flag:
       ds      1
read_mat_kp@flag:
       ds      1
read_mat_kp@key:
       ds      1
	global	_attempts
_attempts:
       ds      1
log_data@idx:
       ds      1
get_gear_pos@idx:
       ds      1
	global	_gear_pos
_gear_pos:
       ds      1
_curr_eeprom_addr:
       ds      1
	global	_log_count
_log_count:
       ds      1
	global	_toggle_disp_flag
_toggle_disp_flag:
       ds      1
	global	_collision_flag
_collision_flag:
       ds      1
	global	_time
_time:
       ds      9
psect	dataCOMRAM,class=COMRAM,space=1,noexec,lowdata
global __pdataCOMRAM
__pdataCOMRAM:
	file	"main.c"
	line	22
	global	_max_password_attempts
_max_password_attempts:
       ds      1
psect	dataBANK0,class=BANK0,space=1,noexec,lowdata
global __pdataBANK0
__pdataBANK0:
	file	"dashboard_operations.c"
	line	63
disp_speed@F12488:
       ds      12
psect	dataBANK0
	file	"menu_operations.c"
	line	9
	global	_menu_options
_menu_options:
       ds      10
psect	dataBANK0
	file	"dashboard_operations.c"
	line	8
	global	_gear
_gear:
       ds      9
psect	dataBANK0
	file	"password.c"
	line	3
	global	_password
_password:
       ds      10
	file	"main.s"
	line	#
psect	cinit
; Initialize objects allocated to BANK0 (41 bytes)
	global __pidataBANK0
	; load TBLPTR registers with __pidataBANK0
	movlw	low (__pidataBANK0)
	movwf	tblptrl
	movlw	high(__pidataBANK0)
	movwf	tblptrh
	movlw	low highword(__pidataBANK0)
	movwf	tblptru
	lfsr	0,__pdataBANK0
	lfsr	1,41
	copy_data0:
	tblrd	*+
	movff	tablat, postinc0
	movf	postdec1,w
	movf	fsr1l,w
	bnz	copy_data0
; Initialize objects allocated to COMRAM (1 bytes)
	global __pidataCOMRAM
	; load TBLPTR registers with __pidataCOMRAM
	movlw	low (__pidataCOMRAM)
	movwf	tblptrl
	movlw	high(__pidataCOMRAM)
	movwf	tblptrh
	movlw	low highword(__pidataCOMRAM)
	movwf	tblptru
	tblrd*+ ;fetch initializer
	movff	tablat, __pdataCOMRAM+0		
	line	#
; Clear objects allocated to COMRAM (33 bytes)
	global __pbssCOMRAM
lfsr	0,__pbssCOMRAM
movlw	33
clear_0:
clrf	postinc0,c
decf	wreg
bnz	clear_0
psect cinit,class=CODE,delta=1
global end_of_initialization,__end_of__initialization

;End of C runtime variable initialization code

end_of_initialization:
__end_of__initialization:
	GLOBAL	__Lmediumconst
	movlw	low highword(__Lmediumconst)
	movwf	tblptru
movlb 0
goto _main	;jump to C main() function
psect	cstackBANK1,class=BANK1,space=1,noexec,lowdata
global __pcstackBANK1
__pcstackBANK1:
	global	view_logs@logs
view_logs@logs:	; 170 bytes @ 0x0
	ds   170
	global	view_logs@log_buf
view_logs@log_buf:	; 11 bytes @ 0xAA
	ds   11
	global	view_logs@i
view_logs@i:	; 2 bytes @ 0xB5
	ds   2
	global	view_logs@eeprom_addr
view_logs@eeprom_addr:	; 1 bytes @ 0xB7
	ds   1
	global	view_logs@len
view_logs@len:	; 1 bytes @ 0xB8
	ds   1
	global	view_logs@key
view_logs@key:	; 1 bytes @ 0xB9
	ds   1
	global	view_logs@top
view_logs@top:	; 2 bytes @ 0xBA
	ds   2
	global	view_logs@j
view_logs@j:	; 2 bytes @ 0xBC
	ds   2
	global	view_logs@idx
view_logs@idx:	; 1 bytes @ 0xBE
	ds   1
psect	cstackCOMRAM,class=COMRAM,space=1,noexec,lowdata
global __pcstackCOMRAM
__pcstackCOMRAM:
?_read_ds1307:	; 1 bytes @ 0x0
?_read_mat_kp:	; 1 bytes @ 0x0
?_log_data:	; 1 bytes @ 0x0
?_putch:	; 1 bytes @ 0x0
?_i2c_start:	; 1 bytes @ 0x0
?_i2c_write:	; 1 bytes @ 0x0
?_i2c_stop:	; 1 bytes @ 0x0
?_i2c_repeated_start:	; 1 bytes @ 0x0
?_i2c_read:	; 1 bytes @ 0x0
?_init_uart:	; 1 bytes @ 0x0
?_init_mat_kp:	; 1 bytes @ 0x0
?_disp_menu:	; 1 bytes @ 0x0
?_my_strcpy:	; 1 bytes @ 0x0
?_init_adc:	; 1 bytes @ 0x0
?_display_time:	; 1 bytes @ 0x0
?_get_gear_pos:	; 1 bytes @ 0x0
?_disp_dashboard_info:	; 1 bytes @ 0x0
?_init_ds1307:	; 1 bytes @ 0x0
?_i2c_wait:	; 1 bytes @ 0x0
?_init_i2c:	; 1 bytes @ 0x0
?_lcd_write:	; 1 bytes @ 0x0
?_init_lcd:	; 1 bytes @ 0x0
?_init_config:	; 1 bytes @ 0x0
?_scan_keys:	; 1 bytes @ 0x0
?_set_time:	; 1 bytes @ 0x0
?_view_logs:	; 1 bytes @ 0x0
?_clear_logs:	; 1 bytes @ 0x0
?_download_logs:	; 1 bytes @ 0x0
	global	?___awmod
?___awmod:	; 2 bytes @ 0x0
	global	?___lwdiv
?___lwdiv:	; 2 bytes @ 0x0
	global	?_read_adc
?_read_adc:	; 2 bytes @ 0x0
?_disp_speed:	; 2 bytes @ 0x0
?_main:	; 2 bytes @ 0x0
	global	?_my_strcmp
?_my_strcmp:	; 2 bytes @ 0x0
	global	?___lmul
?___lmul:	; 4 bytes @ 0x0
	global	lcd_write@type
lcd_write@type:	; 1 bytes @ 0x0
	global	read_mat_kp@trig
read_mat_kp@trig:	; 1 bytes @ 0x0
	global	my_strcpy@d
my_strcpy@d:	; 1 bytes @ 0x0
	global	my_strcmp@str1
my_strcmp@str1:	; 1 bytes @ 0x0
	global	putch@byte
putch@byte:	; 1 bytes @ 0x0
	global	___awmod@dividend
___awmod@dividend:	; 2 bytes @ 0x0
	global	___lwdiv@dividend
___lwdiv@dividend:	; 2 bytes @ 0x0
	global	___lmul@multiplier
___lmul@multiplier:	; 4 bytes @ 0x0
??_read_mat_kp:	; 1 bytes @ 0x0
??_putch:	; 1 bytes @ 0x0
??_init_uart:	; 1 bytes @ 0x0
??_init_mat_kp:	; 1 bytes @ 0x0
??_init_adc:	; 1 bytes @ 0x0
??_i2c_wait:	; 1 bytes @ 0x0
??_init_i2c:	; 1 bytes @ 0x0
??_scan_keys:	; 1 bytes @ 0x0
	ds   1
?_puts:	; 2 bytes @ 0x1
	global	i2c_write@data
i2c_write@data:	; 1 bytes @ 0x1
	global	i2c_read@ack
i2c_read@ack:	; 1 bytes @ 0x1
	global	lcd_write@data
lcd_write@data:	; 1 bytes @ 0x1
	global	my_strcpy@s
my_strcpy@s:	; 1 bytes @ 0x1
	global	my_strcmp@str2
my_strcmp@str2:	; 1 bytes @ 0x1
	global	puts@s
puts@s:	; 2 bytes @ 0x1
??_i2c_start:	; 1 bytes @ 0x1
??_i2c_write:	; 1 bytes @ 0x1
??_i2c_stop:	; 1 bytes @ 0x1
??_i2c_repeated_start:	; 1 bytes @ 0x1
??_i2c_read:	; 1 bytes @ 0x1
??_lcd_write:	; 1 bytes @ 0x1
	ds   1
?_lcd_putstr:	; 1 bytes @ 0x2
?_lcd_putch:	; 1 bytes @ 0x2
?_i2c_eeprom_write:	; 1 bytes @ 0x2
?_write_ds1307:	; 1 bytes @ 0x2
	global	write_ds1307@data
write_ds1307@data:	; 1 bytes @ 0x2
	global	i2c_read@data
i2c_read@data:	; 1 bytes @ 0x2
	global	i2c_eeprom_write@data
i2c_eeprom_write@data:	; 1 bytes @ 0x2
	global	lcd_putch@line
lcd_putch@line:	; 1 bytes @ 0x2
	global	lcd_putstr@str
lcd_putstr@str:	; 2 bytes @ 0x2
	global	___awmod@divisor
___awmod@divisor:	; 2 bytes @ 0x2
	global	___lwdiv@divisor
___lwdiv@divisor:	; 2 bytes @ 0x2
??_my_strcpy:	; 1 bytes @ 0x2
??_read_adc:	; 1 bytes @ 0x2
??_init_lcd:	; 1 bytes @ 0x2
??_my_strcmp:	; 1 bytes @ 0x2
	ds   1
?_i2c_eeprom_page_read:	; 1 bytes @ 0x3
	global	write_ds1307@address
write_ds1307@address:	; 1 bytes @ 0x3
	global	read_ds1307@address
read_ds1307@address:	; 1 bytes @ 0x3
	global	lcd_putch@pos
lcd_putch@pos:	; 1 bytes @ 0x3
	global	i2c_eeprom_page_read@data
i2c_eeprom_page_read@data:	; 2 bytes @ 0x3
??_read_ds1307:	; 1 bytes @ 0x3
??_puts:	; 1 bytes @ 0x3
??_i2c_eeprom_write:	; 1 bytes @ 0x3
??_write_ds1307:	; 1 bytes @ 0x3
	ds   1
	global	read_ds1307@data
read_ds1307@data:	; 1 bytes @ 0x4
	global	i2c_eeprom_write@addr
i2c_eeprom_write@addr:	; 1 bytes @ 0x4
	global	lcd_putch@ch
lcd_putch@ch:	; 1 bytes @ 0x4
	global	lcd_putstr@line
lcd_putstr@line:	; 1 bytes @ 0x4
	global	___awmod@counter
___awmod@counter:	; 1 bytes @ 0x4
	global	read_adc@reg_val
read_adc@reg_val:	; 2 bytes @ 0x4
	global	___lwdiv@quotient
___lwdiv@quotient:	; 2 bytes @ 0x4
	global	___lmul@multiplicand
___lmul@multiplicand:	; 4 bytes @ 0x4
??_lcd_putch:	; 1 bytes @ 0x4
??___awmod:	; 1 bytes @ 0x4
??___lwdiv:	; 1 bytes @ 0x4
	ds   1
	global	init_ds1307@dummy
init_ds1307@dummy:	; 1 bytes @ 0x5
	global	lcd_putch@addr
lcd_putch@addr:	; 1 bytes @ 0x5
	global	lcd_putstr@pos
lcd_putstr@pos:	; 1 bytes @ 0x5
	global	___awmod@sign
___awmod@sign:	; 1 bytes @ 0x5
	global	i2c_eeprom_page_read@len
i2c_eeprom_page_read@len:	; 2 bytes @ 0x5
??_init_ds1307:	; 1 bytes @ 0x5
	ds   1
	global	read_adc@channel
read_adc@channel:	; 1 bytes @ 0x6
	global	lcd_putstr@addr
lcd_putstr@addr:	; 1 bytes @ 0x6
	global	___lwdiv@counter
___lwdiv@counter:	; 1 bytes @ 0x6
??_lcd_putstr:	; 1 bytes @ 0x6
??_init_config:	; 1 bytes @ 0x6
	ds   1
	global	?_enter_password
?_enter_password:	; 2 bytes @ 0x7
	global	?_change_password
?_change_password:	; 2 bytes @ 0x7
	global	?___lwmod
?___lwmod:	; 2 bytes @ 0x7
	global	i2c_eeprom_page_read@addr
i2c_eeprom_page_read@addr:	; 1 bytes @ 0x7
	global	___lwmod@dividend
___lwmod@dividend:	; 2 bytes @ 0x7
??_display_time:	; 1 bytes @ 0x7
??_i2c_eeprom_page_read:	; 1 bytes @ 0x7
??_set_time:	; 1 bytes @ 0x7
??_clear_logs:	; 1 bytes @ 0x7
	ds   1
	global	i2c_eeprom_page_read@i
i2c_eeprom_page_read@i:	; 2 bytes @ 0x8
	global	___lmul@product
___lmul@product:	; 4 bytes @ 0x8
??___lmul:	; 1 bytes @ 0x8
	ds   1
	global	set_time@second
set_time@second:	; 1 bytes @ 0x9
	global	___lwmod@divisor
___lwmod@divisor:	; 2 bytes @ 0x9
??_enter_password:	; 1 bytes @ 0x9
??_change_password:	; 1 bytes @ 0x9
	ds   1
	global	set_time@minute
set_time@minute:	; 1 bytes @ 0xA
??_view_logs:	; 1 bytes @ 0xA
??_download_logs:	; 1 bytes @ 0xA
	ds   1
	global	set_time@hour
set_time@hour:	; 1 bytes @ 0xB
	global	___lwmod@counter
___lwmod@counter:	; 1 bytes @ 0xB
	global	enter_password@temp
enter_password@temp:	; 9 bytes @ 0xB
	global	change_password@buf2
change_password@buf2:	; 10 bytes @ 0xB
??___lwmod:	; 1 bytes @ 0xB
	ds   1
	global	?___lldiv
?___lldiv:	; 4 bytes @ 0xC
	global	set_time@key
set_time@key:	; 1 bytes @ 0xC
	global	___lldiv@dividend
___lldiv@dividend:	; 4 bytes @ 0xC
	global	download_logs@buf
download_logs@buf:	; 17 bytes @ 0xC
??_log_data:	; 1 bytes @ 0xC
	ds   1
	global	set_time@field
set_time@field:	; 1 bytes @ 0xD
	global	log_data@log_buf
log_data@log_buf:	; 11 bytes @ 0xD
	ds   3
	global	___lldiv@divisor
___lldiv@divisor:	; 4 bytes @ 0x10
	ds   4
	global	enter_password@delay
enter_password@delay:	; 2 bytes @ 0x14
	global	___lldiv@quotient
___lldiv@quotient:	; 4 bytes @ 0x14
??___lldiv:	; 1 bytes @ 0x14
	ds   1
	global	change_password@buf1
change_password@buf1:	; 10 bytes @ 0x15
	ds   1
	global	enter_password@match_flag
enter_password@match_flag:	; 1 bytes @ 0x16
	ds   1
	global	enter_password@toggle_flag
enter_password@toggle_flag:	; 1 bytes @ 0x17
	ds   1
	global	enter_password@flag
enter_password@flag:	; 1 bytes @ 0x18
	global	___lldiv@counter
___lldiv@counter:	; 1 bytes @ 0x18
	global	log_data@i_125
log_data@i_125:	; 2 bytes @ 0x18
	ds   1
	global	enter_password@j
enter_password@j:	; 2 bytes @ 0x19
??_disp_speed:	; 1 bytes @ 0x19
	ds   1
	global	log_data@i
log_data@i:	; 2 bytes @ 0x1A
	ds   1
	global	enter_password@key
enter_password@key:	; 1 bytes @ 0x1B
	ds   1
	global	enter_password@i
enter_password@i:	; 1 bytes @ 0x1C
	global	log_data@k
log_data@k:	; 2 bytes @ 0x1C
	ds   1
	global	download_logs@log_buf
download_logs@log_buf:	; 11 bytes @ 0x1D
	global	disp_speed@speed_str
disp_speed@speed_str:	; 12 bytes @ 0x1D
	ds   1
??_get_gear_pos:	; 1 bytes @ 0x1E
	ds   1
	global	change_password@key_538
change_password@key_538:	; 1 bytes @ 0x1F
	ds   1
	global	get_gear_pos@key
get_gear_pos@key:	; 1 bytes @ 0x20
	global	change_password@key
change_password@key:	; 1 bytes @ 0x20
	ds   1
	global	change_password@i
change_password@i:	; 1 bytes @ 0x21
	ds   7
	global	download_logs@i
download_logs@i:	; 2 bytes @ 0x28
	ds   1
	global	disp_speed@adc_val
disp_speed@adc_val:	; 2 bytes @ 0x29
	ds   1
	global	download_logs@eeprom_addr
download_logs@eeprom_addr:	; 1 bytes @ 0x2A
	ds   1
	global	download_logs@len
download_logs@len:	; 1 bytes @ 0x2B
	global	disp_speed@sum
disp_speed@sum:	; 4 bytes @ 0x2B
	ds   1
	global	download_logs@count
download_logs@count:	; 1 bytes @ 0x2C
	ds   1
	global	download_logs@k
download_logs@k:	; 2 bytes @ 0x2D
	ds   2
	global	disp_speed@idx
disp_speed@idx:	; 2 bytes @ 0x2F
??_disp_menu:	; 1 bytes @ 0x2F
	ds   2
	global	disp_speed@digits
disp_speed@digits:	; 2 bytes @ 0x31
	global	disp_menu@option
disp_menu@option:	; 2 bytes @ 0x31
	ds   2
	global	disp_menu@key
disp_menu@key:	; 1 bytes @ 0x33
	global	disp_speed@n
disp_speed@n:	; 2 bytes @ 0x33
	ds   1
	global	disp_menu@i
disp_menu@i:	; 2 bytes @ 0x34
	ds   1
	global	disp_speed@i
disp_speed@i:	; 1 bytes @ 0x35
	ds   1
	global	disp_speed@temp
disp_speed@temp:	; 2 bytes @ 0x36
	global	disp_menu@j
disp_menu@j:	; 2 bytes @ 0x36
	ds   2
??_disp_dashboard_info:	; 1 bytes @ 0x38
??_main:	; 1 bytes @ 0x38
;!
;!Data Sizes:
;!    Strings     386
;!    Constant    0
;!    Data        42
;!    BSS         33
;!    Persistent  0
;!    Stack       0
;!
;!Auto Spaces:
;!    Space          Size  Autos    Used
;!    COMRAM           95     56      90
;!    BANK0           160      0      41
;!    BANK1           256    191     191
;!    BANK2           256      0       0
;!    BANK3           256      0       0
;!    BANK4           256      0       0
;!    BANK5           256      0       0
;!    BANK6           256      0       0
;!    BANK7           256      0       0
;!    BANK8           256      0       0
;!    BANK9           256      0       0
;!    BANK10          256      0       0
;!    BANK11          256      0       0
;!    BANK12          256      0       0
;!    BANK13          256      0       0
;!    BANK14           65      0       0

;!
;!Pointer List with Targets:
;!
;!    i2c_eeprom_page_read@data	PTR unsigned char  size(2) Largest target is 11
;!		 -> download_logs@log_buf(COMRAM[11]), view_logs@log_buf(BANK1[11]), 
;!
;!    i2c_eeprom_page_read@len	PTR unsigned char  size(2) Largest target is 1
;!		 -> download_logs@len(COMRAM[1]), view_logs@len(BANK1[1]), 
;!
;!    lcd_putstr@str	PTR unsigned char  size(2) Largest target is 170
;!		 -> disp_speed@speed_str(COMRAM[12]), STR_1(CODE[3]), STR_10(CODE[10]), STR_11(CODE[13]), 
;!		 -> STR_12(CODE[9]), STR_13(CODE[16]), STR_14(CODE[3]), STR_15(CODE[3]), 
;!		 -> STR_16(CODE[3]), STR_17(CODE[17]), STR_18(CODE[5]), STR_2(CODE[2]), 
;!		 -> STR_20(CODE[16]), STR_21(CODE[13]), STR_23(CODE[16]), STR_28(CODE[16]), 
;!		 -> STR_29(CODE[13]), STR_30(CODE[14]), STR_31(CODE[10]), STR_32(CODE[16]), 
;!		 -> STR_33(CODE[15]), STR_34(CODE[13]), STR_35(CODE[14]), STR_36(CODE[12]), 
;!		 -> STR_37(CODE[14]), STR_38(CODE[12]), STR_39(CODE[15]), STR_4(CODE[4]), 
;!		 -> STR_40(CODE[11]), STR_41(CODE[16]), STR_42(CODE[15]), STR_43(CODE[14]), 
;!		 -> STR_44(CODE[17]), STR_45(CODE[13]), STR_7(CODE[5]), STR_8(CODE[4]), 
;!		 -> STR_9(CODE[9]), time(COMRAM[9]), view_logs@logs(BANK1[170]), 
;!
;!    menu_options	PTR unsigned char [5] size(2) Largest target is 16
;!		 -> STR_10(CODE[10]), STR_11(CODE[13]), STR_12(CODE[9]), STR_13(CODE[16]), 
;!		 -> STR_9(CODE[9]), 
;!
;!    my_strcmp@str1	PTR unsigned char  size(1) Largest target is 10
;!		 -> change_password@buf1(COMRAM[10]), 
;!
;!    my_strcmp@str2	PTR unsigned char  size(1) Largest target is 10
;!		 -> change_password@buf2(COMRAM[10]), 
;!
;!    my_strcpy@d	PTR unsigned char  size(1) Largest target is 10
;!		 -> password(BANK0[10]), 
;!
;!    my_strcpy@ptr	PTR unsigned char  size(1) Largest target is 10
;!		 -> password(BANK0[10]), 
;!
;!    my_strcpy@s	PTR unsigned char  size(1) Largest target is 10
;!		 -> change_password@buf1(COMRAM[10]), 
;!
;!    puts@s	PTR const unsigned char  size(2) Largest target is 31
;!		 -> disp_speed@speed_str(COMRAM[12]), download_logs@buf(COMRAM[17]), STR_19(CODE[10]), STR_22(CODE[10]), 
;!		 -> STR_24(CODE[19]), STR_25(CODE[3]), STR_26(CODE[18]), STR_27(CODE[31]), 
;!		 -> STR_3(CODE[3]), STR_5(CODE[8]), STR_6(CODE[3]), 
;!
;!    sp__my_strcpy	PTR unsigned char  size(1) Largest target is 10
;!		 -> password(BANK0[10]), 
;!


;!
;!Critical Paths under _main in COMRAM
;!
;!    _main->_disp_menu
;!    _init_config->_init_ds1307
;!    _init_lcd->_lcd_write
;!    _init_ds1307->_read_ds1307
;!    _enter_password->_lcd_putstr
;!    _disp_menu->_download_logs
;!    _view_logs->_i2c_eeprom_page_read
;!    _set_time->_lcd_putstr
;!    _write_ds1307->_i2c_write
;!    _download_logs->_i2c_eeprom_page_read
;!    _i2c_eeprom_page_read->_i2c_read
;!    _clear_logs->_lcd_putstr
;!    _change_password->_lcd_putstr
;!    _disp_dashboard_info->_disp_speed
;!    _get_gear_pos->_log_data
;!    _log_data->___lwmod
;!    _i2c_eeprom_write->_i2c_write
;!    _lcd_putch->_lcd_write
;!    _display_time->_lcd_putstr
;!    _read_ds1307->_i2c_read
;!    _i2c_write->_i2c_wait
;!    _i2c_stop->_i2c_wait
;!    _i2c_start->_i2c_wait
;!    _i2c_repeated_start->_i2c_wait
;!    _i2c_read->_i2c_wait
;!    _disp_speed->___lldiv
;!    _puts->_putch
;!    _lcd_putstr->_lcd_write
;!    ___lwmod->___lwdiv
;!    ___lldiv->___lmul
;!
;!Critical Paths under _main in BANK0
;!
;!    None.
;!
;!Critical Paths under _main in BANK1
;!
;!    _disp_menu->_view_logs
;!
;!Critical Paths under _main in BANK2
;!
;!    None.
;!
;!Critical Paths under _main in BANK3
;!
;!    None.
;!
;!Critical Paths under _main in BANK4
;!
;!    None.
;!
;!Critical Paths under _main in BANK5
;!
;!    None.
;!
;!Critical Paths under _main in BANK6
;!
;!    None.
;!
;!Critical Paths under _main in BANK7
;!
;!    None.
;!
;!Critical Paths under _main in BANK8
;!
;!    None.
;!
;!Critical Paths under _main in BANK9
;!
;!    None.
;!
;!Critical Paths under _main in BANK10
;!
;!    None.
;!
;!Critical Paths under _main in BANK11
;!
;!    None.
;!
;!Critical Paths under _main in BANK12
;!
;!    None.
;!
;!Critical Paths under _main in BANK13
;!
;!    None.
;!
;!Critical Paths under _main in BANK14
;!
;!    None.

;;
;;Main: autosize = 0, tempsize = 0, incstack = 0, save=0
;;

;!
;!Call Graph Tables:
;!
;! ---------------------------------------------------------------------------------
;! (Depth) Function   	        Calls       Base Space   Used Autos Params    Refs
;! ---------------------------------------------------------------------------------
;! (0) _main                                                 0     0      0   13413
;!                _disp_dashboard_info
;!                          _disp_menu
;!                     _enter_password
;!                        _init_config
;!                          _lcd_write
;! ---------------------------------------------------------------------------------
;! (1) _init_config                                          0     0      0     355
;!                           _init_adc
;!                        _init_ds1307
;!                           _init_i2c
;!                           _init_lcd
;!                        _init_mat_kp
;!                          _init_uart
;! ---------------------------------------------------------------------------------
;! (2) _init_uart                                            0     0      0       0
;! ---------------------------------------------------------------------------------
;! (2) _init_mat_kp                                          0     0      0       0
;! ---------------------------------------------------------------------------------
;! (2) _init_lcd                                             1     1      0      90
;!                                              2 COMRAM     1     1      0
;!                          _lcd_write
;! ---------------------------------------------------------------------------------
;! (2) _init_i2c                                             0     0      0       0
;! ---------------------------------------------------------------------------------
;! (2) _init_ds1307                                          1     1      0     265
;!                                              5 COMRAM     1     1      0
;!                        _read_ds1307
;!                       _write_ds1307
;! ---------------------------------------------------------------------------------
;! (2) _init_adc                                             0     0      0       0
;! ---------------------------------------------------------------------------------
;! (1) _enter_password                                      22    20      2    1321
;!                                              7 COMRAM    22    20      2
;!                          _lcd_putch
;!                         _lcd_putstr
;!                          _lcd_write
;!                        _read_mat_kp
;! ---------------------------------------------------------------------------------
;! (1) _disp_menu                                            9     9      0    7380
;!                                             47 COMRAM     9     9      0
;!                    _change_password
;!                         _clear_logs
;!                      _download_logs
;!                          _lcd_putch
;!                         _lcd_putstr
;!                          _lcd_write
;!                        _read_mat_kp
;!                           _set_time
;!                          _view_logs
;! ---------------------------------------------------------------------------------
;! (2) _view_logs                                          196   196      0    1734
;!                                             10 COMRAM     5     5      0
;!                                              0 BANK1    191   191      0
;!               _i2c_eeprom_page_read
;!                         _lcd_putstr
;!                          _lcd_write
;!                               _puts
;!                        _read_mat_kp
;! ---------------------------------------------------------------------------------
;! (2) _set_time                                             9     9      0    1252
;!                                              7 COMRAM     7     7      0
;!                            ___awmod
;!                         _lcd_putstr
;!                          _lcd_write
;!                        _read_mat_kp
;!                       _write_ds1307
;! ---------------------------------------------------------------------------------
;! (3) _write_ds1307                                         2     1      1      86
;!                                              2 COMRAM     2     1      1
;!                          _i2c_start
;!                           _i2c_stop
;!                          _i2c_write
;! ---------------------------------------------------------------------------------
;! (3) ___awmod                                              6     2      4     298
;!                                              0 COMRAM     6     2      4
;! ---------------------------------------------------------------------------------
;! (2) _download_logs                                       37    37      0    1317
;!                                             10 COMRAM    37    37      0
;!               _i2c_eeprom_page_read
;!                         _lcd_putstr
;!                          _lcd_write
;!                               _puts
;! ---------------------------------------------------------------------------------
;! (3) _i2c_eeprom_page_read                                 7     3      4     248
;!                                              3 COMRAM     7     3      4
;!                           _i2c_read
;!                 _i2c_repeated_start
;!                          _i2c_start
;!                           _i2c_stop
;!                          _i2c_write
;! ---------------------------------------------------------------------------------
;! (2) _clear_logs                                           2     2      0     429
;!                                              7 COMRAM     2     2      0
;!                         _lcd_putstr
;!                          _lcd_write
;! ---------------------------------------------------------------------------------
;! (2) _change_password                                     27    25      2    1468
;!                                              7 COMRAM    27    25      2
;!                          _lcd_putch
;!                         _lcd_putstr
;!                          _lcd_write
;!                          _my_strcmp
;!                          _my_strcpy
;!                        _read_mat_kp
;! ---------------------------------------------------------------------------------
;! (3) _my_strcpy                                            3     1      2     121
;!                                              0 COMRAM     2     0      2
;! ---------------------------------------------------------------------------------
;! (3) _my_strcmp                                            4     2      2      70
;!                                              0 COMRAM     4     2      2
;! ---------------------------------------------------------------------------------
;! (1) _disp_dashboard_info                                  0     0      0    4267
;!                         _disp_speed
;!                       _display_time
;!                       _get_gear_pos
;!                          _lcd_putch
;!                         _lcd_putstr
;! ---------------------------------------------------------------------------------
;! (2) _get_gear_pos                                         3     3      0    1746
;!                                             30 COMRAM     3     3      0
;!                          _lcd_putch
;!                         _lcd_putstr
;!                           _log_data
;!                              _putch
;!                               _puts
;!                        _read_mat_kp
;! ---------------------------------------------------------------------------------
;! (3) _read_mat_kp                                          1     1      0      58
;!                                              0 COMRAM     1     1      0
;!                          _scan_keys
;! ---------------------------------------------------------------------------------
;! (4) _scan_keys                                            0     0      0       0
;! ---------------------------------------------------------------------------------
;! (3) _log_data                                            18    18      0     903
;!                                             12 COMRAM    18    18      0
;!                            ___lwdiv
;!                            ___lwmod
;!                   _i2c_eeprom_write
;! ---------------------------------------------------------------------------------
;! (4) _i2c_eeprom_write                                     3     2      1      81
;!                                              2 COMRAM     3     2      1
;!                          _i2c_start
;!                           _i2c_stop
;!                          _i2c_write
;! ---------------------------------------------------------------------------------
;! (3) _lcd_putch                                            4     2      2     243
;!                                              2 COMRAM     4     2      2
;!                          _lcd_write
;! ---------------------------------------------------------------------------------
;! (2) _display_time                                         0     0      0     472
;!                         _lcd_putstr
;!                        _read_ds1307
;! ---------------------------------------------------------------------------------
;! (3) _read_ds1307                                          2     2      0     133
;!                                              3 COMRAM     2     2      0
;!                           _i2c_read
;!                 _i2c_repeated_start
;!                          _i2c_start
;!                           _i2c_stop
;!                          _i2c_write
;! ---------------------------------------------------------------------------------
;! (5) _i2c_write                                            1     1      0      29
;!                                              1 COMRAM     1     1      0
;!                           _i2c_wait
;! ---------------------------------------------------------------------------------
;! (5) _i2c_stop                                             0     0      0       0
;!                           _i2c_wait
;! ---------------------------------------------------------------------------------
;! (5) _i2c_start                                            0     0      0       0
;!                           _i2c_wait
;! ---------------------------------------------------------------------------------
;! (4) _i2c_repeated_start                                   0     0      0       0
;!                           _i2c_wait
;! ---------------------------------------------------------------------------------
;! (4) _i2c_read                                             2     2      0      52
;!                                              1 COMRAM     2     2      0
;!                           _i2c_wait
;! ---------------------------------------------------------------------------------
;! (6) _i2c_wait                                             1     1      0       0
;!                                              0 COMRAM     1     1      0
;! ---------------------------------------------------------------------------------
;! (2) _disp_speed                                          31    31      0    1467
;!                                             25 COMRAM    31    31      0
;!                            ___lldiv
;!                             ___lmul
;!                            ___lwdiv
;!                            ___lwmod
;!                         _lcd_putstr
;!                               _puts
;!                           _read_adc
;! ---------------------------------------------------------------------------------
;! (3) _read_adc                                             7     5      2      52
;!                                              0 COMRAM     7     5      2
;! ---------------------------------------------------------------------------------
;! (3) _puts                                                 2     0      2      85
;!                                              1 COMRAM     2     0      2
;!                              _putch
;! ---------------------------------------------------------------------------------
;! (4) _putch                                                1     1      0      29
;!                                              0 COMRAM     1     1      0
;! ---------------------------------------------------------------------------------
;! (3) _lcd_putstr                                           5     1      4     339
;!                                              2 COMRAM     5     1      4
;!                          _lcd_write
;! ---------------------------------------------------------------------------------
;! (4) _lcd_write                                            2     1      1      90
;!                                              0 COMRAM     2     1      1
;! ---------------------------------------------------------------------------------
;! (4) ___lwmod                                              5     1      4     167
;!                                              7 COMRAM     5     1      4
;!                            ___lwdiv (ARG)
;! ---------------------------------------------------------------------------------
;! (4) ___lwdiv                                              7     3      4     170
;!                                              0 COMRAM     7     3      4
;! ---------------------------------------------------------------------------------
;! (3) ___lmul                                              12     4      8      94
;!                                              0 COMRAM    12     4      8
;! ---------------------------------------------------------------------------------
;! (3) ___lldiv                                             13     5      8     164
;!                                             12 COMRAM    13     5      8
;!                             ___lmul (ARG)
;! ---------------------------------------------------------------------------------
;! Estimated maximum stack depth 6
;! ---------------------------------------------------------------------------------
;!
;! Call Graph Graphs:
;!
;! _main (ROOT)
;!   _disp_dashboard_info
;!     _disp_speed
;!       ___lldiv
;!         ___lmul (ARG)
;!       ___lmul
;!       ___lwdiv
;!       ___lwmod
;!         ___lwdiv (ARG)
;!       _lcd_putstr
;!         _lcd_write
;!       _puts
;!         _putch
;!       _read_adc
;!     _display_time
;!       _lcd_putstr
;!       _read_ds1307
;!         _i2c_read
;!           _i2c_wait
;!         _i2c_repeated_start
;!           _i2c_wait
;!         _i2c_start
;!           _i2c_wait
;!         _i2c_stop
;!           _i2c_wait
;!         _i2c_write
;!           _i2c_wait
;!     _get_gear_pos
;!       _lcd_putch
;!         _lcd_write
;!       _lcd_putstr
;!       _log_data
;!         ___lwdiv
;!         ___lwmod
;!         _i2c_eeprom_write
;!           _i2c_start
;!           _i2c_stop
;!           _i2c_write
;!       _putch
;!       _puts
;!       _read_mat_kp
;!         _scan_keys
;!     _lcd_putch
;!     _lcd_putstr
;!   _disp_menu
;!     _change_password
;!       _lcd_putch
;!       _lcd_putstr
;!       _lcd_write
;!       _my_strcmp
;!       _my_strcpy
;!       _read_mat_kp
;!     _clear_logs
;!       _lcd_putstr
;!       _lcd_write
;!     _download_logs
;!       _i2c_eeprom_page_read
;!         _i2c_read
;!         _i2c_repeated_start
;!         _i2c_start
;!         _i2c_stop
;!         _i2c_write
;!       _lcd_putstr
;!       _lcd_write
;!       _puts
;!     _lcd_putch
;!     _lcd_putstr
;!     _lcd_write
;!     _read_mat_kp
;!     _set_time
;!       ___awmod
;!       _lcd_putstr
;!       _lcd_write
;!       _read_mat_kp
;!       _write_ds1307
;!         _i2c_start
;!         _i2c_stop
;!         _i2c_write
;!     _view_logs
;!       _i2c_eeprom_page_read
;!       _lcd_putstr
;!       _lcd_write
;!       _puts
;!       _read_mat_kp
;!   _enter_password
;!     _lcd_putch
;!     _lcd_putstr
;!     _lcd_write
;!     _read_mat_kp
;!   _init_config
;!     _init_adc
;!     _init_ds1307
;!       _read_ds1307
;!       _write_ds1307
;!     _init_i2c
;!     _init_lcd
;!       _lcd_write
;!     _init_mat_kp
;!     _init_uart
;!   _lcd_write
;!

;!Address spaces:

;!Name               Size   Autos  Total    Usage
;!BIGRAM            3648      0       0      0.0%
;!BITBIGSFRlll       320      0       0      0.0%
;!BITBANK13          256      0       0      0.0%
;!BANK13             256      0       0      0.0%
;!BITBANK12          256      0       0      0.0%
;!BANK12             256      0       0      0.0%
;!BITBANK11          256      0       0      0.0%
;!BANK11             256      0       0      0.0%
;!BITBANK10          256      0       0      0.0%
;!BANK10             256      0       0      0.0%
;!BITBANK9           256      0       0      0.0%
;!BANK9              256      0       0      0.0%
;!BITBANK8           256      0       0      0.0%
;!BANK8              256      0       0      0.0%
;!BITBANK7           256      0       0      0.0%
;!BANK7              256      0       0      0.0%
;!BITBANK6           256      0       0      0.0%
;!BANK6              256      0       0      0.0%
;!BITBANK5           256      0       0      0.0%
;!BANK5              256      0       0      0.0%
;!BITBANK4           256      0       0      0.0%
;!BANK4              256      0       0      0.0%
;!BITBANK3           256      0       0      0.0%
;!BANK3              256      0       0      0.0%
;!BITBANK2           256      0       0      0.0%
;!BANK2              256      0       0      0.0%
;!BITBANK1           256      0       0      0.0%
;!BANK1              256    191     191     74.6%
;!BITBANK0           160      0       0      0.0%
;!BANK0              160      0      41     25.6%
;!BITCOMRAM           95      0       0      0.0%
;!COMRAM              95     56      90     94.7%
;!BITBIGSFRh          82      0       0      0.0%
;!BITBANK14           65      0       0      0.0%
;!BANK14              65      0       0      0.0%
;!BITBIGSFRllh        28      0       0      0.0%
;!BITBIGSFRlh         14      0       0      0.0%
;!STACK                0      0       0      0.0%
;!DATA                 0      0     322      0.0%

	global	_main

;; *************** function _main *****************
;; Defined at:
;;		line 36 in file "main.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  2  334[None  ] int 
;; Registers used:
;;		wreg, fsr0l, fsr0h, fsr1l, fsr1h, fsr2l, fsr2h, status,2, status,0, tblptrl, tblptrh, tblptru, prodl, prodh, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5   BANK6   BANK7   BANK8   BANK9  BANK10  BANK11  BANK12  BANK13  BANK14
;;      Params:         0       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Locals:         0       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Totals:         0       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels required when called: 5
;; This function calls:
;;		_disp_dashboard_info
;;		_disp_menu
;;		_enter_password
;;		_init_config
;;		_lcd_write
;; This function is called by:
;;		Startup code after reset
;; This function uses a non-reentrant model
;;
psect	text0,class=CODE,space=0,reloc=2,group=0
	file	"main.c"
	line	36
global __ptext0
__ptext0:
psect	text0
	file	"main.c"
	line	36
	
_main:
;incstack = 0
	callstack 26
	line	38
	
l4088:
	call	_init_config	;wreg free
	goto	l4106
	line	46
	
l4090:
	call	_disp_dashboard_info	;wreg free
	line	48
	goto	l4106
	line	52
	
l4092:
		movlw	03h-0
	cpfslt	((c:_attempts))^00h,c
	goto	u3691
	goto	u3690

u3691:
	goto	l4102
u3690:
	line	54
	
l4094:
	call	_enter_password	;wreg free
		decf	(0+?_enter_password)^00h,c,w
iorwf	(1+?_enter_password)^00h,c,w
	btfss	status,2
	goto	u3701
	goto	u3700

u3701:
	goto	l4100
u3700:
	line	56
	
l4096:
	movlw	low(01h)
	movwf	((c:_toggle_disp_flag))^00h,c
	line	57
	
l4098:
	call	_disp_menu	;wreg free
	line	58
	goto	l4106
	line	61
	
l4100:
	movlw	low(0)
	movwf	((c:lcd_write@type))^00h,c
	movlw	(01h)&0ffh
	
	call	_lcd_write
	line	62
	
l4102:
	clrf	((c:_toggle_disp_flag))^00h,c
	line	74
	
l4106:
	movf	((c:_toggle_disp_flag))^00h,c,w
	; Switch size 1, requested type "simple"
; Number of cases is 2, Range of values is 0 to 1
; switch strategies available:
; Name         Instructions Cycles
; simple_byte            7     4 (average)
;	Chosen strategy is simple_byte

	xorlw	0^0	; case 0
	skipnz
	goto	l4090
	xorlw	1^0	; case 1
	skipnz
	goto	l4092
	goto	l4106

	global	start
	goto	start
	callstack 0
	line	76
GLOBAL	__end_of_main
	__end_of_main:
	signat	_main,90
	global	_init_config

;; *************** function _init_config *****************
;; Defined at:
;;		line 26 in file "main.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, status,2, status,0, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5   BANK6   BANK7   BANK8   BANK9  BANK10  BANK11  BANK12  BANK13  BANK14
;;      Params:         0       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Locals:         0       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Totals:         0       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 2
;; This function calls:
;;		_init_adc
;;		_init_ds1307
;;		_init_i2c
;;		_init_lcd
;;		_init_mat_kp
;;		_init_uart
;; This function is called by:
;;		_main
;; This function uses a non-reentrant model
;;
psect	text1,class=CODE,space=0,reloc=2,group=0
	line	26
global __ptext1
__ptext1:
psect	text1
	file	"main.c"
	line	26
	
_init_config:
;incstack = 0
	callstack 28
	line	28
	
l3804:
	call	_init_i2c	;wreg free
	line	29
	call	_init_uart	;wreg free
	line	30
	
l3806:
	call	_init_adc	;wreg free
	line	31
	
l3808:
	call	_init_lcd	;wreg free
	line	32
	
l3810:
	call	_init_ds1307	;wreg free
	line	33
	
l3812:
	call	_init_mat_kp	;wreg free
	line	34
	
l330:
	return	;funcret
	callstack 0
GLOBAL	__end_of_init_config
	__end_of_init_config:
	signat	_init_config,89
	global	_init_uart

;; *************** function _init_uart *****************
;; Defined at:
;;		line 3 in file "uart.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, status,2
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5   BANK6   BANK7   BANK8   BANK9  BANK10  BANK11  BANK12  BANK13  BANK14
;;      Params:         0       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Locals:         0       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Totals:         0       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels used: 1
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_init_config
;; This function uses a non-reentrant model
;;
psect	text2,class=CODE,space=0,reloc=2,group=0
	file	"uart.c"
	line	3
global __ptext2
__ptext2:
psect	text2
	file	"uart.c"
	line	3
	
_init_uart:
;incstack = 0
	callstack 29
	line	6
	
l3402:
	bsf	c:(31911/8),(31911)&7	;volatile
	line	7
	bcf	c:(31910/8),(31910)&7	;volatile
	line	11
	bcf	((c:4012))^0f00h,c,6	;volatile
	line	13
	bsf	((c:4012))^0f00h,c,5	;volatile
	line	16
	bcf	((c:4012))^0f00h,c,4	;volatile
	line	19
	bsf	((c:4012))^0f00h,c,2	;volatile
	line	23
	bsf	((c:4011))^0f00h,c,7	;volatile
	line	25
	bcf	((c:4011))^0f00h,c,6	;volatile
	line	27
	bsf	((c:4011))^0f00h,c,4	;volatile
	line	33
	
l3404:
	movlw	low(081h)
	movwf	((c:4015))^0f00h,c	;volatile
	line	37
	
l3406:
	bcf	c:(31988/8),(31988)&7	;volatile
	line	40
	
l3408:
	bcf	c:(31989/8),(31989)&7	;volatile
	line	41
	
l634:
	return	;funcret
	callstack 0
GLOBAL	__end_of_init_uart
	__end_of_init_uart:
	signat	_init_uart,89
	global	_init_mat_kp

;; *************** function _init_mat_kp *****************
;; Defined at:
;;		line 3 in file "matrix_keypad.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, status,2, status,0
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5   BANK6   BANK7   BANK8   BANK9  BANK10  BANK11  BANK12  BANK13  BANK14
;;      Params:         0       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Locals:         0       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Totals:         0       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels used: 1
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_init_config
;; This function uses a non-reentrant model
;;
psect	text3,class=CODE,space=0,reloc=2,group=0
	file	"matrix_keypad.c"
	line	3
global __ptext3
__ptext3:
psect	text3
	file	"matrix_keypad.c"
	line	3
	
_init_mat_kp:
;incstack = 0
	callstack 29
	line	5
	
l3410:
	movf	((c:3987))^0f00h,c,w	;volatile
	iorlw	low(01Eh)
	andlw	low(01Fh)
	movwf	((c:3987))^0f00h,c	;volatile
	line	6
	
l3412:
	bcf	c:(32655/8),(32655)&7	;volatile
	line	7
	movlw	(0E0h)&0ffh
	iorwf	((c:3969))^0f00h,c	;volatile
	line	8
	
l358:
	return	;funcret
	callstack 0
GLOBAL	__end_of_init_mat_kp
	__end_of_init_mat_kp:
	signat	_init_mat_kp,89
	global	_init_lcd

;; *************** function _init_lcd *****************
;; Defined at:
;;		line 28 in file "lcd.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, status,2, status,0, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5   BANK6   BANK7   BANK8   BANK9  BANK10  BANK11  BANK12  BANK13  BANK14
;;      Params:         0       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Locals:         0       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Temps:          1       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Totals:         1       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;Total ram usage:        1 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 1
;; This function calls:
;;		_lcd_write
;; This function is called by:
;;		_init_config
;; This function uses a non-reentrant model
;;
psect	text4,class=CODE,space=0,reloc=2,group=0
	file	"lcd.c"
	line	28
global __ptext4
__ptext4:
psect	text4
	file	"lcd.c"
	line	28
	
_init_lcd:
;incstack = 0
	callstack 28
	line	30
	
l3370:
	clrf	((c:3989))^0f00h,c	;volatile
	line	31
	
l3372:
	movf	((c:3988))^0f00h,c,w	;volatile
	andlw	low(0F8h)
	movwf	((c:3988))^0f00h,c	;volatile
	line	33
	
l3374:
	asmopt push
asmopt off
movlw	130
movwf	(??_init_lcd+0)^00h,c
	movlw	222
u3717:
decfsz	wreg,f
	bra	u3717
	decfsz	(??_init_lcd+0)^00h,c,f
	bra	u3717
asmopt pop

	line	34
	
l3376:
	movlw	low(0)
	movwf	((c:lcd_write@type))^00h,c
	movlw	(030h)&0ffh
	
	call	_lcd_write
	line	36
	
l3378:
	asmopt push
asmopt off
movlw	33
movwf	(??_init_lcd+0)^00h,c
	movlw	118
u3727:
decfsz	wreg,f
	bra	u3727
	decfsz	(??_init_lcd+0)^00h,c,f
	bra	u3727
	nop2
asmopt pop

	line	37
	
l3380:
	movlw	low(0)
	movwf	((c:lcd_write@type))^00h,c
	movlw	(030h)&0ffh
	
	call	_lcd_write
	line	39
	
l3382:
	asmopt push
asmopt off
	movlw	166
u3737:
decfsz	wreg,f
	bra	u3737
	nop2
asmopt pop

	line	40
	
l3384:
	movlw	low(0)
	movwf	((c:lcd_write@type))^00h,c
	movlw	(030h)&0ffh
	
	call	_lcd_write
	line	42
	
l3386:
	movlw	low(0)
	movwf	((c:lcd_write@type))^00h,c
	movlw	(038h)&0ffh
	
	call	_lcd_write
	line	43
	
l3388:
	asmopt push
asmopt off
movlw	13
movwf	(??_init_lcd+0)^00h,c
	movlw	252
u3747:
decfsz	wreg,f
	bra	u3747
	decfsz	(??_init_lcd+0)^00h,c,f
	bra	u3747
asmopt pop

	line	45
	
l3390:
	movlw	low(0)
	movwf	((c:lcd_write@type))^00h,c
	movlw	(0Ch)&0ffh
	
	call	_lcd_write
	line	46
	
l3392:
	asmopt push
asmopt off
movlw	13
movwf	(??_init_lcd+0)^00h,c
	movlw	252
u3757:
decfsz	wreg,f
	bra	u3757
	decfsz	(??_init_lcd+0)^00h,c,f
	bra	u3757
asmopt pop

	line	48
	
l3394:
	movlw	low(0)
	movwf	((c:lcd_write@type))^00h,c
	movlw	(01h)&0ffh
	
	call	_lcd_write
	line	49
	
l3396:
	asmopt push
asmopt off
movlw	13
movwf	(??_init_lcd+0)^00h,c
	movlw	252
u3767:
decfsz	wreg,f
	bra	u3767
	decfsz	(??_init_lcd+0)^00h,c,f
	bra	u3767
asmopt pop

	line	51
	
l3398:
	movlw	low(0)
	movwf	((c:lcd_write@type))^00h,c
	movlw	(06h)&0ffh
	
	call	_lcd_write
	line	52
	
l3400:
	asmopt push
asmopt off
movlw	13
movwf	(??_init_lcd+0)^00h,c
	movlw	252
u3777:
decfsz	wreg,f
	bra	u3777
	decfsz	(??_init_lcd+0)^00h,c,f
	bra	u3777
asmopt pop

	line	54
	
l286:
	return	;funcret
	callstack 0
GLOBAL	__end_of_init_lcd
	__end_of_init_lcd:
	signat	_init_lcd,89
	global	_init_i2c

;; *************** function _init_i2c *****************
;; Defined at:
;;		line 8 in file "i2c.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, status,2
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5   BANK6   BANK7   BANK8   BANK9  BANK10  BANK11  BANK12  BANK13  BANK14
;;      Params:         0       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Locals:         0       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Totals:         0       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels used: 1
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_init_config
;; This function uses a non-reentrant model
;;
psect	text5,class=CODE,space=0,reloc=2,group=0
	file	"i2c.c"
	line	8
global __ptext5
__ptext5:
psect	text5
	file	"i2c.c"
	line	8
	
_init_i2c:
;incstack = 0
	callstack 29
	line	10
	
l3356:
	bsf	c:(31907/8),(31907)&7	;volatile
	line	11
	bsf	c:(31908/8),(31908)&7	;volatile
	line	13
	
l3358:
	movlw	low(028h)
	movwf	((c:4038))^0f00h,c	;volatile
	line	14
	
l3360:
	clrf	((c:4037))^0f00h,c	;volatile
	line	16
	movlw	low(031h)
	movwf	((c:4040))^0f00h,c	;volatile
	line	18
	
l3362:
	bsf	c:(32319/8),(32319)&7	;volatile
	line	19
	
l3364:
	bcf	c:(32318/8),(32318)&7	;volatile
	line	21
	
l3366:
	bcf	c:(31987/8),(31987)&7	;volatile
	line	22
	
l3368:
	bcf	c:(32011/8),(32011)&7	;volatile
	line	23
	
l202:
	return	;funcret
	callstack 0
GLOBAL	__end_of_init_i2c
	__end_of_init_i2c:
	signat	_init_i2c,89
	global	_init_ds1307

;; *************** function _init_ds1307 *****************
;; Defined at:
;;		line 3 in file "ds1307.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;  dummy           1    5[COMRAM] unsigned char 
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, status,2, status,0, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5   BANK6   BANK7   BANK8   BANK9  BANK10  BANK11  BANK12  BANK13  BANK14
;;      Params:         0       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Locals:         1       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Totals:         1       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;Total ram usage:        1 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 1
;; This function calls:
;;		_read_ds1307
;;		_write_ds1307
;; This function is called by:
;;		_init_config
;; This function uses a non-reentrant model
;;
psect	text6,class=CODE,space=0,reloc=2,group=0
	file	"ds1307.c"
	line	3
global __ptext6
__ptext6:
psect	text6
	file	"ds1307.c"
	line	3
	
_init_ds1307:
;incstack = 0
	callstack 28
	line	8
	
l3354:
	movlw	(0)&0ffh
	
	call	_read_ds1307
	movwf	((c:init_ds1307@dummy))^00h,c
	line	9
	movf	((c:init_ds1307@dummy))^00h,c,w
	iorlw	low(080h)
	movwf	((c:write_ds1307@data))^00h,c
	movlw	(0)&0ffh
	
	call	_write_ds1307
	line	29
	movlw	low(093h)
	movwf	((c:write_ds1307@data))^00h,c
	movlw	(07h)&0ffh
	
	call	_write_ds1307
	line	32
	movlw	(0)&0ffh
	
	call	_read_ds1307
	movwf	((c:init_ds1307@dummy))^00h,c
	line	33
	movf	((c:init_ds1307@dummy))^00h,c,w
	andlw	low(07Fh)
	movwf	((c:write_ds1307@data))^00h,c
	movlw	(0)&0ffh
	
	call	_write_ds1307
	line	34
	
l151:
	return	;funcret
	callstack 0
GLOBAL	__end_of_init_ds1307
	__end_of_init_ds1307:
	signat	_init_ds1307,89
	global	_init_adc

;; *************** function _init_adc *****************
;; Defined at:
;;		line 3 in file "adc.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		None
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5   BANK6   BANK7   BANK8   BANK9  BANK10  BANK11  BANK12  BANK13  BANK14
;;      Params:         0       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Locals:         0       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Totals:         0       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels used: 1
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_init_config
;; This function uses a non-reentrant model
;;
psect	text7,class=CODE,space=0,reloc=2,group=0
	file	"adc.c"
	line	3
global __ptext7
__ptext7:
psect	text7
	file	"adc.c"
	line	3
	
_init_adc:
;incstack = 0
	callstack 29
	line	6
	
l3202:
	bsf	c:(32263/8),(32263)&7	;volatile
	line	12
	bcf	c:(32261/8),(32261)&7	;volatile
	line	13
	bsf	c:(32260/8),(32260)&7	;volatile
	line	14
	bcf	c:(32259/8),(32259)&7	;volatile
	line	20
	bcf	c:(32256/8),(32256)&7	;volatile
	line	21
	bsf	c:(32257/8),(32257)&7	;volatile
	line	22
	bcf	c:(32258/8),(32258)&7	;volatile
	line	25
	bcf	c:(32273/8),(32273)&7	;volatile
	line	29
	bcf	c:(32269/8),(32269)&7	;volatile
	line	31
	bcf	c:(32268/8),(32268)&7	;volatile
	line	34
	clrf	((c:4036))^0f00h,c	;volatile
	line	35
	clrf	((c:4035))^0f00h,c	;volatile
	line	38
	bsf	c:(32272/8),(32272)&7	;volatile
	line	39
	
l33:
	return	;funcret
	callstack 0
GLOBAL	__end_of_init_adc
	__end_of_init_adc:
	signat	_init_adc,89
	global	_enter_password

;; *************** function _enter_password *****************
;; Defined at:
;;		line 21 in file "password.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;  j               2   25[COMRAM] int 
;;  flag            1   24[COMRAM] unsigned char 
;;  key             1   27[COMRAM] unsigned char 
;;  temp            9   11[COMRAM] unsigned char [9]
;;  delay           2   20[COMRAM] unsigned int 
;;  i               1   28[COMRAM] unsigned char 
;;  toggle_flag     1   23[COMRAM] unsigned char 
;;  match_flag      1   22[COMRAM] unsigned char 
;; Return value:  Size  Location     Type
;;                  2    7[COMRAM] int 
;; Registers used:
;;		wreg, fsr0l, fsr0h, fsr1l, fsr1h, fsr2l, fsr2h, status,2, status,0, tblptrl, tblptrh, tblptru, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5   BANK6   BANK7   BANK8   BANK9  BANK10  BANK11  BANK12  BANK13  BANK14
;;      Params:         2       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Locals:        18       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Temps:          2       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Totals:        22       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;Total ram usage:       22 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 1
;; This function calls:
;;		_lcd_putch
;;		_lcd_putstr
;;		_lcd_write
;;		_read_mat_kp
;; This function is called by:
;;		_main
;; This function uses a non-reentrant model
;;
psect	text8,class=CODE,space=0,reloc=2,group=0
	file	"password.c"
	line	21
global __ptext8
__ptext8:
psect	text8
	file	"password.c"
	line	21
	
_enter_password:
;incstack = 0
	callstack 29
	line	23
	
l3814:
	movlw	low(0)
	movwf	((c:lcd_write@type))^00h,c
	movlw	(01h)&0ffh
	
	call	_lcd_write
	line	26
	
l3816:
	clrf	((c:enter_password@i))^00h,c
	line	27
	
l3818:
	clrf	((c:enter_password@match_flag))^00h,c
	line	28
	
l3820:
	clrf	((c:enter_password@delay+1))^00h,c
	movlw	low(0)
	movwf	((c:enter_password@delay))^00h,c
	line	29
	
l3822:
	clrf	((c:enter_password@toggle_flag))^00h,c
	line	31
	
l3824:
		movlw	low(STR_32)
	movwf	((c:lcd_putstr@str))^00h,c
	movlw	high(STR_32)
	movwf	((c:lcd_putstr@str+1))^00h,c

	movlw	low(0)
	movwf	((c:lcd_putstr@line))^00h,c
	movlw	low(0)
	movwf	((c:lcd_putstr@pos))^00h,c
	call	_lcd_putstr	;wreg free
	line	32
	
l3826:
	asmopt push
asmopt off
movlw  13
movwf	(??_enter_password+0+1)^00h,c
movlw	175
movwf	(??_enter_password+0)^00h,c
	movlw	182
u3787:
decfsz	wreg,f
	bra	u3787
	decfsz	(??_enter_password+0)^00h,c,f
	bra	u3787
	decfsz	(??_enter_password+0+1)^00h,c,f
	bra	u3787
	nop2
asmopt pop

	line	36
	
l3828:
	movf	((c:enter_password@match_flag))^00h,c,w
	btfsc	status,2
	goto	u3331
	goto	u3330
u3331:
	goto	l3844
u3330:
	line	38
	
l3830:
	movlw	low(0)
	movwf	((c:lcd_write@type))^00h,c
	movlw	(01h)&0ffh
	
	call	_lcd_write
	line	39
	
l3832:
	asmopt push
asmopt off
	movlw	166
u3797:
decfsz	wreg,f
	bra	u3797
	nop2
asmopt pop

	line	41
	
l3834:
		movlw	low(STR_33)
	movwf	((c:lcd_putstr@str))^00h,c
	movlw	high(STR_33)
	movwf	((c:lcd_putstr@str+1))^00h,c

	movlw	low(0)
	movwf	((c:lcd_putstr@line))^00h,c
	movlw	low(0)
	movwf	((c:lcd_putstr@pos))^00h,c
	call	_lcd_putstr	;wreg free
	line	42
	
l3836:
		movlw	low(STR_34)
	movwf	((c:lcd_putstr@str))^00h,c
	movlw	high(STR_34)
	movwf	((c:lcd_putstr@str+1))^00h,c

	movlw	low(01h)
	movwf	((c:lcd_putstr@line))^00h,c
	movlw	low(0)
	movwf	((c:lcd_putstr@pos))^00h,c
	call	_lcd_putstr	;wreg free
	line	44
	
l3838:
	asmopt push
asmopt off
movlw  26
movwf	(??_enter_password+0+1)^00h,c
movlw	94
movwf	(??_enter_password+0)^00h,c
	movlw	110
u3807:
decfsz	wreg,f
	bra	u3807
	decfsz	(??_enter_password+0)^00h,c,f
	bra	u3807
	decfsz	(??_enter_password+0+1)^00h,c,f
	bra	u3807
	nop2
asmopt pop

	line	46
	
l3840:
	clrf	((c:?_enter_password+1))^00h,c
	movlw	low(01h)
	movwf	((c:?_enter_password))^00h,c
	goto	l582
	line	49
	
l3844:
		movlw	3
	xorwf	((c:_attempts))^00h,c,w
	btfss	status,2
	goto	u3341
	goto	u3340

u3341:
	goto	l3964
u3340:
	
l3846:
	movf	((c:enter_password@match_flag))^00h,c,w
	btfss	status,2
	goto	u3351
	goto	u3350
u3351:
	goto	l3964
u3350:
	line	51
	
l3848:
	movlw	low(0)
	movwf	((c:lcd_write@type))^00h,c
	movlw	(01h)&0ffh
	
	call	_lcd_write
	line	52
	
l3850:
	asmopt push
asmopt off
	movlw	166
u3817:
decfsz	wreg,f
	bra	u3817
	nop2
asmopt pop

	line	54
	
l3852:
		movlw	low(STR_35)
	movwf	((c:lcd_putstr@str))^00h,c
	movlw	high(STR_35)
	movwf	((c:lcd_putstr@str+1))^00h,c

	movlw	low(0)
	movwf	((c:lcd_putstr@line))^00h,c
	movlw	low(0)
	movwf	((c:lcd_putstr@pos))^00h,c
	call	_lcd_putstr	;wreg free
	line	55
	
l3854:
		movlw	low(STR_36)
	movwf	((c:lcd_putstr@str))^00h,c
	movlw	high(STR_36)
	movwf	((c:lcd_putstr@str+1))^00h,c

	movlw	low(01h)
	movwf	((c:lcd_putstr@line))^00h,c
	movlw	low(0)
	movwf	((c:lcd_putstr@pos))^00h,c
	call	_lcd_putstr	;wreg free
	line	57
	
l3856:
	asmopt push
asmopt off
movlw  51
movwf	(??_enter_password+0+1)^00h,c
movlw	187
movwf	(??_enter_password+0)^00h,c
	movlw	224
u3827:
decfsz	wreg,f
	bra	u3827
	decfsz	(??_enter_password+0)^00h,c,f
	bra	u3827
	decfsz	(??_enter_password+0+1)^00h,c,f
	bra	u3827
asmopt pop

	line	59
	
l3858:
	clrf	((c:?_enter_password+1))^00h,c
	movlw	low(0)
	movwf	((c:?_enter_password))^00h,c
	goto	l582
	line	64
	
l3862:
	movf	((c:enter_password@delay))^00h,c,w
	movwf	(??_enter_password+0)^00h,c
	movf	((c:enter_password@delay+1))^00h,c,w
	movwf	1+(??_enter_password+0)^00h,c
	infsnz	((c:enter_password@delay))^00h,c
	incf	((c:enter_password@delay+1))^00h,c
		movlw	244
	subwf	 (??_enter_password+0)^00h,c,w
	movlw	1
	subwfb	(??_enter_password+0+1)^00h,c,w
	btfss	status,0
	goto	u3361
	goto	u3360

u3361:
	goto	l586
u3360:
	line	66
	
l3864:
	clrf	((c:enter_password@delay+1))^00h,c
	movlw	low(0)
	movwf	((c:enter_password@delay))^00h,c
	line	67
	movf	((c:enter_password@toggle_flag))^00h,c,w
	btfsc	status,2
	goto	u3371
	goto	u3370
u3371:
	movlw	1
	goto	u3380
u3370:
	movlw	0
u3380:
	movwf	((c:enter_password@toggle_flag))^00h,c
	line	68
	
l586:
	line	70
	movf	((c:enter_password@toggle_flag))^00h,c,w
	btfsc	status,2
	goto	u3391
	goto	u3390
u3391:
	goto	l3868
u3390:
	line	72
	
l3866:
	movlw	low(01h)
	movwf	((c:lcd_putch@line))^00h,c
	movff	(c:enter_password@i),(c:lcd_putch@pos)
	movlw	(05Fh)&0ffh
	
	call	_lcd_putch
	line	73
	goto	l588
	line	76
	
l3868:
	movlw	low(01h)
	movwf	((c:lcd_putch@line))^00h,c
	movff	(c:enter_password@i),(c:lcd_putch@pos)
	movlw	(020h)&0ffh
	
	call	_lcd_putch
	line	77
	
l588:
	line	79
	movlw	(01h)&0ffh
	
	call	_read_mat_kp
	movwf	((c:enter_password@key))^00h,c
	line	80
	
l3870:
	asmopt push
asmopt off
movlw  2
movwf	(??_enter_password+0+1)^00h,c
movlw	69
movwf	(??_enter_password+0)^00h,c
	movlw	170
u3837:
decfsz	wreg,f
	bra	u3837
	decfsz	(??_enter_password+0)^00h,c,f
	bra	u3837
	decfsz	(??_enter_password+0+1)^00h,c,f
	bra	u3837
asmopt pop

	line	82
	
l3872:
		movlw	6
	xorwf	((c:enter_password@key))^00h,c,w
	btfss	status,2
	goto	u3401
	goto	u3400

u3401:
	goto	l3880
u3400:
	line	84
	
l3874:
	movlw	low(0)
	movwf	((c:lcd_write@type))^00h,c
	movlw	(01h)&0ffh
	
	call	_lcd_write
	goto	l3858
	line	88
	
l3880:
		movlw	08h-0
	cpfslt	((c:enter_password@i))^00h,c
	goto	u3411
	goto	u3410

u3411:
	goto	l3896
u3410:
	
l3882:
	movf	((c:enter_password@key))^00h,c,w
	btfsc	status,2
	goto	u3421
	goto	u3420
u3421:
	goto	l3896
u3420:
	line	90
	
l3884:
	movf	((c:enter_password@i))^00h,c,w
	addlw	low(enter_password@temp)
	movwf	fsr2l
	clrf	fsr2h
	movf	((c:enter_password@key))^00h,c,w
	addlw	low(030h)
	movwf	indf2,c

	line	91
	
l3886:
	movlw	low(01h)
	movwf	((c:lcd_putch@line))^00h,c
	movff	(c:enter_password@i),(c:lcd_putch@pos)
	movf	((c:enter_password@key))^00h,c,w
	addlw	low(030h)
	
	call	_lcd_putch
	line	92
	
l3888:
	asmopt push
asmopt off
movlw  13
movwf	(??_enter_password+0+1)^00h,c
movlw	175
movwf	(??_enter_password+0)^00h,c
	movlw	182
u3847:
decfsz	wreg,f
	bra	u3847
	decfsz	(??_enter_password+0)^00h,c,f
	bra	u3847
	decfsz	(??_enter_password+0+1)^00h,c,f
	bra	u3847
	nop2
asmopt pop

	line	93
	
l3890:
	movlw	low(01h)
	movwf	((c:lcd_putch@line))^00h,c
	movff	(c:enter_password@i),(c:lcd_putch@pos)
	movlw	(02Ah)&0ffh
	
	call	_lcd_putch
	line	94
	
l3892:
	asmopt push
asmopt off
movlw  6
movwf	(??_enter_password+0+1)^00h,c
movlw	19
movwf	(??_enter_password+0)^00h,c
	movlw	174
u3857:
decfsz	wreg,f
	bra	u3857
	decfsz	(??_enter_password+0)^00h,c,f
	bra	u3857
	decfsz	(??_enter_password+0+1)^00h,c,f
	bra	u3857
asmopt pop

	line	95
	
l3894:
	incf	((c:enter_password@i))^00h,c
	line	98
	
l3896:
		movlw	8
	xorwf	((c:enter_password@i))^00h,c,w
	btfss	status,2
	goto	u3431
	goto	u3430

u3431:
	goto	l3964
u3430:
	line	100
	
l3898:
	movf	((c:enter_password@i))^00h,c,w
	addlw	low(enter_password@temp)
	movwf	fsr2l
	clrf	fsr2h
	clrf	indf2
	line	102
	
l3900:
	clrf	((c:enter_password@flag))^00h,c
	line	103
	
l3902:
	clrf	((c:enter_password@j+1))^00h,c
	movlw	low(0)
	movwf	((c:enter_password@j))^00h,c
	line	105
	
l3908:
	movf	((c:enter_password@j))^00h,c,w
	addlw	low(_password)
	movwf	fsr2l
	clrf	fsr2h
	movf	((c:enter_password@j))^00h,c,w
	addlw	low(enter_password@temp)
	movwf	fsr1l
	clrf	fsr1h
	movf	postinc2,w
xorwf	postinc1,w
	btfsc	status,2
	goto	u3441
	goto	u3440

u3441:
	goto	l3912
u3440:
	line	107
	
l3910:
	movlw	low(01h)
	movwf	((c:enter_password@flag))^00h,c
	line	108
	goto	l3916
	line	110
	
l3912:
	infsnz	((c:enter_password@j))^00h,c
	incf	((c:enter_password@j+1))^00h,c
	
l3914:
	btfsc	((c:enter_password@j+1))^00h,c,7
	goto	u3451
	movf	((c:enter_password@j+1))^00h,c,w
	bnz	u3450
	movlw	8
	subwf	 ((c:enter_password@j))^00h,c,w
	btfss	status,0
	goto	u3451
	goto	u3450

u3451:
	goto	l3908
u3450:
	line	112
	
l3916:
	movf	((c:enter_password@flag))^00h,c,w
	btfss	status,2
	goto	u3461
	goto	u3460
u3461:
	goto	l3920
u3460:
	line	114
	
l3918:
	movlw	low(01h)
	movwf	((c:enter_password@match_flag))^00h,c
	line	115
	goto	l3828
	line	118
	
l3920:
	movf	((c:enter_password@flag))^00h,c,w
	btfsc	status,2
	goto	u3471
	goto	u3470
u3471:
	goto	l3964
u3470:
	line	120
	
l3922:
	movlw	low(0)
	movwf	((c:lcd_write@type))^00h,c
	movlw	(01h)&0ffh
	
	call	_lcd_write
	line	121
	
l3924:
	asmopt push
asmopt off
	movlw	166
u3867:
decfsz	wreg,f
	bra	u3867
	nop2
asmopt pop

	line	123
	
l3926:
	movlw	low(02h)
	movwf	(??_enter_password+0)^00h,c
	movlw	high(02h)
	movwf	1+(??_enter_password+0)^00h,c
	movf	((c:_attempts))^00h,c,w
	subwf	(??_enter_password+0)^00h,c
	movlw	0
	subwfb	(??_enter_password+0+1)^00h,c
	movf	(??_enter_password+0)^00h,c,w
iorwf	(??_enter_password+0+1)^00h,c,w
	btfss	status,2
	goto	u3481
	goto	u3480

u3481:
	goto	l3944
u3480:
	line	125
	
l3928:
	movlw	low(0)
	movwf	((c:lcd_write@type))^00h,c
	movlw	(01h)&0ffh
	
	call	_lcd_write
	line	126
	
l3930:
	asmopt push
asmopt off
	movlw	166
u3877:
decfsz	wreg,f
	bra	u3877
	nop2
asmopt pop

	line	128
	
l3932:
		movlw	low(STR_37)
	movwf	((c:lcd_putstr@str))^00h,c
	movlw	high(STR_37)
	movwf	((c:lcd_putstr@str+1))^00h,c

	movlw	low(0)
	movwf	((c:lcd_putstr@line))^00h,c
	movlw	low(0)
	movwf	((c:lcd_putstr@pos))^00h,c
	call	_lcd_putstr	;wreg free
	line	129
	
l3934:
		movlw	low(STR_38)
	movwf	((c:lcd_putstr@str))^00h,c
	movlw	high(STR_38)
	movwf	((c:lcd_putstr@str+1))^00h,c

	movlw	low(01h)
	movwf	((c:lcd_putstr@line))^00h,c
	movlw	low(0)
	movwf	((c:lcd_putstr@pos))^00h,c
	call	_lcd_putstr	;wreg free
	line	131
	
l3936:
	asmopt push
asmopt off
movlw  51
movwf	(??_enter_password+0+1)^00h,c
movlw	187
movwf	(??_enter_password+0)^00h,c
	movlw	224
u3887:
decfsz	wreg,f
	bra	u3887
	decfsz	(??_enter_password+0)^00h,c,f
	bra	u3887
	decfsz	(??_enter_password+0+1)^00h,c,f
	bra	u3887
asmopt pop

	line	133
	
l3938:
	incf	((c:_attempts))^00h,c
	goto	l3858
	line	138
	
l3944:
		movlw	low(STR_39)
	movwf	((c:lcd_putstr@str))^00h,c
	movlw	high(STR_39)
	movwf	((c:lcd_putstr@str+1))^00h,c

	movlw	low(0)
	movwf	((c:lcd_putstr@line))^00h,c
	movlw	low(0)
	movwf	((c:lcd_putstr@pos))^00h,c
	call	_lcd_putstr	;wreg free
	line	139
	
l3946:
	movlw	low(01h)
	movwf	((c:lcd_putch@line))^00h,c
	movlw	low(0)
	movwf	((c:lcd_putch@pos))^00h,c
	movf	((c:_attempts))^00h,c,w
	sublw	low(032h)
	
	call	_lcd_putch
	line	140
	
l3948:
		movlw	low(STR_40)
	movwf	((c:lcd_putstr@str))^00h,c
	movlw	high(STR_40)
	movwf	((c:lcd_putstr@str+1))^00h,c

	movlw	low(01h)
	movwf	((c:lcd_putstr@line))^00h,c
	movlw	low(02h)
	movwf	((c:lcd_putstr@pos))^00h,c
	call	_lcd_putstr	;wreg free
	line	141
	
l3950:
	asmopt push
asmopt off
movlw  51
movwf	(??_enter_password+0+1)^00h,c
movlw	187
movwf	(??_enter_password+0)^00h,c
	movlw	224
u3897:
decfsz	wreg,f
	bra	u3897
	decfsz	(??_enter_password+0)^00h,c,f
	bra	u3897
	decfsz	(??_enter_password+0+1)^00h,c,f
	bra	u3897
asmopt pop

	line	143
	
l3952:
	movlw	low(0)
	movwf	((c:lcd_write@type))^00h,c
	movlw	(01h)&0ffh
	
	call	_lcd_write
	line	144
	
l3954:
	asmopt push
asmopt off
	movlw	166
u3907:
decfsz	wreg,f
	bra	u3907
	nop2
asmopt pop

	line	146
	
l3956:
		movlw	low(STR_41)
	movwf	((c:lcd_putstr@str))^00h,c
	movlw	high(STR_41)
	movwf	((c:lcd_putstr@str+1))^00h,c

	movlw	low(0)
	movwf	((c:lcd_putstr@line))^00h,c
	movlw	low(0)
	movwf	((c:lcd_putstr@pos))^00h,c
	call	_lcd_putstr	;wreg free
	line	147
	
l3958:
	asmopt push
asmopt off
movlw  13
movwf	(??_enter_password+0+1)^00h,c
movlw	175
movwf	(??_enter_password+0)^00h,c
	movlw	182
u3917:
decfsz	wreg,f
	bra	u3917
	decfsz	(??_enter_password+0)^00h,c,f
	bra	u3917
	decfsz	(??_enter_password+0+1)^00h,c,f
	bra	u3917
	nop2
asmopt pop

	line	149
	
l3960:
	clrf	((c:enter_password@i))^00h,c
	line	150
	
l3962:
	incf	((c:_attempts))^00h,c
	line	62
	
l3964:
		movlw	03h-1
	cpfsgt	((c:_attempts))^00h,c
	goto	u3491
	goto	u3490

u3491:
	goto	l3862
u3490:
	goto	l3828
	line	155
	
l582:
	return	;funcret
	callstack 0
GLOBAL	__end_of_enter_password
	__end_of_enter_password:
	signat	_enter_password,90
	global	_disp_menu

;; *************** function _disp_menu *****************
;; Defined at:
;;		line 337 in file "menu_operations.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;  option          2   49[COMRAM] int 
;;  key             1   51[COMRAM] unsigned char 
;;  j               2   54[COMRAM] int 
;;  i               2   52[COMRAM] int 
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, fsr0l, fsr0h, fsr1l, fsr1h, fsr2l, fsr2h, status,2, status,0, tblptrl, tblptrh, tblptru, prodl, prodh, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5   BANK6   BANK7   BANK8   BANK9  BANK10  BANK11  BANK12  BANK13  BANK14
;;      Params:         0       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Locals:         7       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Temps:          2       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Totals:         9       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;Total ram usage:        9 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 3
;; This function calls:
;;		_change_password
;;		_clear_logs
;;		_download_logs
;;		_lcd_putch
;;		_lcd_putstr
;;		_lcd_write
;;		_read_mat_kp
;;		_set_time
;;		_view_logs
;; This function is called by:
;;		_main
;; This function uses a non-reentrant model
;;
psect	text9,class=CODE,space=0,reloc=2,group=0
	file	"menu_operations.c"
	line	337
global __ptext9
__ptext9:
psect	text9
	file	"menu_operations.c"
	line	337
	
_disp_menu:
;incstack = 0
	callstack 27
	line	339
	
l3966:
	movlw	low(0)
	movwf	((c:lcd_write@type))^00h,c
	movlw	(01h)&0ffh
	
	call	_lcd_write
	line	341
	
l3968:
	clrf	((c:disp_menu@i+1))^00h,c
	movlw	low(0)
	movwf	((c:disp_menu@i))^00h,c
	line	342
	
l3970:
	clrf	((c:disp_menu@j+1))^00h,c
	movlw	low(0)
	movwf	((c:disp_menu@j))^00h,c
	line	346
	
l3972:
	movlw	(01h)&0ffh
	
	call	_read_mat_kp
	movwf	((c:disp_menu@key))^00h,c
	line	347
	
l3974:
	asmopt push
asmopt off
movlw  2
movwf	(??_disp_menu+0+1)^00h,c
movlw	69
movwf	(??_disp_menu+0)^00h,c
	movlw	170
u3927:
decfsz	wreg,f
	bra	u3927
	decfsz	(??_disp_menu+0)^00h,c,f
	bra	u3927
	decfsz	(??_disp_menu+0+1)^00h,c,f
	bra	u3927
asmopt pop

	line	349
	
l3976:
		movlw	4
	xorwf	((c:disp_menu@key))^00h,c,w
	btfss	status,2
	goto	u3501
	goto	u3500

u3501:
	goto	l3984
u3500:
	line	351
	
l3978:
	movf	((c:_toggle_disp_flag))^00h,c,w
	btfsc	status,2
	goto	u3511
	goto	u3510
u3511:
	movlw	1
	goto	u3520
u3510:
	movlw	0
u3520:
	movwf	((c:_toggle_disp_flag))^00h,c
	line	352
	
l3980:
	movlw	low(0)
	movwf	((c:lcd_write@type))^00h,c
	movlw	(01h)&0ffh
	
	call	_lcd_write
	goto	l521
	line	356
	
l3984:
		movlw	7
	xorwf	((c:disp_menu@key))^00h,c,w
	btfss	status,2
	goto	u3531
	goto	u3530

u3531:
	goto	l4002
u3530:
	line	358
	
l3986:
	movf	((c:disp_menu@i))^00h,c,w
iorwf	((c:disp_menu@i+1))^00h,c,w
	btfss	status,2
	goto	u3541
	goto	u3540

u3541:
	goto	l3990
u3540:
	
l3988:
	movf	((c:disp_menu@j))^00h,c,w
iorwf	((c:disp_menu@j+1))^00h,c,w
	btfsc	status,2
	goto	u3551
	goto	u3550

u3551:
	goto	l4056
u3550:
	line	360
	
l3990:
	decf	((c:disp_menu@j))^00h,c
	btfss	status,0
	decf	((c:disp_menu@j+1))^00h,c
	line	361
	
l3992:
	btfsc	((c:disp_menu@j+1))^00h,c,7
	goto	u3560
	goto	u3561

u3561:
	goto	l4056
u3560:
	line	363
	
l3994:
	clrf	((c:disp_menu@j+1))^00h,c
	movlw	low(01h)
	movwf	((c:disp_menu@j))^00h,c
	line	364
	
l3996:
	btfsc	((c:disp_menu@i+1))^00h,c,7
	goto	u3571
	movf	((c:disp_menu@i+1))^00h,c,w
	bnz	u3570
	decf	((c:disp_menu@i))^00h,c,w
	btfss	status,0
	goto	u3571
	goto	u3570

u3571:
	goto	l4056
u3570:
	line	366
	
l3998:
	decf	((c:disp_menu@i))^00h,c
	btfss	status,0
	decf	((c:disp_menu@i+1))^00h,c
	line	367
	
l4000:
	movlw	low(0)
	movwf	((c:lcd_write@type))^00h,c
	movlw	(01h)&0ffh
	
	call	_lcd_write
	goto	l4056
	line	372
	
l4002:
		movlw	8
	xorwf	((c:disp_menu@key))^00h,c,w
	btfss	status,2
	goto	u3581
	goto	u3580

u3581:
	goto	l4020
u3580:
	line	374
	
l4004:
		movlw	3
	xorwf	((c:disp_menu@i))^00h,c,w
iorwf	((c:disp_menu@i+1))^00h,c,w
	btfss	status,2
	goto	u3591
	goto	u3590

u3591:
	goto	l4008
u3590:
	
l4006:
		decf	((c:disp_menu@j))^00h,c,w
iorwf	((c:disp_menu@j+1))^00h,c,w
	btfsc	status,2
	goto	u3601
	goto	u3600

u3601:
	goto	l4056
u3600:
	line	376
	
l4008:
	infsnz	((c:disp_menu@j))^00h,c
	incf	((c:disp_menu@j+1))^00h,c
	line	377
	
l4010:
	btfsc	((c:disp_menu@j+1))^00h,c,7
	goto	u3611
	movf	((c:disp_menu@j+1))^00h,c,w
	bnz	u3610
	movlw	2
	subwf	 ((c:disp_menu@j))^00h,c,w
	btfss	status,0
	goto	u3611
	goto	u3610

u3611:
	goto	l4056
u3610:
	line	379
	
l4012:
	clrf	((c:disp_menu@j+1))^00h,c
	movlw	low(0)
	movwf	((c:disp_menu@j))^00h,c
	line	380
	
l4014:
	btfsc	((c:disp_menu@i+1))^00h,c,7
	goto	u3620
	movf	((c:disp_menu@i+1))^00h,c,w
	bnz	u3621
	movlw	3
	subwf	 ((c:disp_menu@i))^00h,c,w
	btfsc	status,0
	goto	u3621
	goto	u3620

u3621:
	goto	l4056
u3620:
	line	382
	
l4016:
	infsnz	((c:disp_menu@i))^00h,c
	incf	((c:disp_menu@i+1))^00h,c
	line	383
	
l4018:
	movlw	low(0)
	movwf	((c:lcd_write@type))^00h,c
	movlw	(01h)&0ffh
	
	call	_lcd_write
	goto	l4056
	line	388
	
l4020:
		movlw	5
	xorwf	((c:disp_menu@key))^00h,c,w
	btfss	status,2
	goto	u3631
	goto	u3630

u3631:
	goto	l4050
u3630:
	line	390
	
l4022:
	movf	((c:disp_menu@j))^00h,c,w
	addwf	((c:disp_menu@i))^00h,c,w
	movwf	((c:disp_menu@option))^00h,c
	movf	((c:disp_menu@j+1))^00h,c,w
	addwfc	((c:disp_menu@i+1))^00h,c,w
	movwf	1+((c:disp_menu@option))^00h,c
	line	392
	
l4024:
	movlw	low(0)
	movwf	((c:lcd_write@type))^00h,c
	movlw	(01h)&0ffh
	
	call	_lcd_write
	line	394
	goto	l4048
	line	397
	
l4026:
	call	_view_logs	;wreg free
	line	398
	goto	l4056
	line	401
	
l4028:
	call	_clear_logs	;wreg free
	line	402
	goto	l4056
	line	405
	
l4030:
	call	_download_logs	;wreg free
	line	406
	goto	l4056
	line	409
	
l4032:
	call	_set_time	;wreg free
	line	410
	goto	l4056
	line	413
	
l4034:
	call	_change_password	;wreg free
	movf	(0+?_change_password)^00h,c,w
iorwf	(1+?_change_password)^00h,c,w
	btfss	status,2
	goto	u3641
	goto	u3640

u3641:
	goto	l4056
u3640:
	line	415
	
l4036:
	movlw	low(0)
	movwf	((c:lcd_write@type))^00h,c
	movlw	(01h)&0ffh
	
	call	_lcd_write
	line	417
	
l4038:
		movlw	low(STR_30)
	movwf	((c:lcd_putstr@str))^00h,c
	movlw	high(STR_30)
	movwf	((c:lcd_putstr@str+1))^00h,c

	movlw	low(0)
	movwf	((c:lcd_putstr@line))^00h,c
	movlw	low(0)
	movwf	((c:lcd_putstr@pos))^00h,c
	call	_lcd_putstr	;wreg free
	line	418
	
l4040:
		movlw	low(STR_31)
	movwf	((c:lcd_putstr@str))^00h,c
	movlw	high(STR_31)
	movwf	((c:lcd_putstr@str+1))^00h,c

	movlw	low(01h)
	movwf	((c:lcd_putstr@line))^00h,c
	movlw	low(04h)
	movwf	((c:lcd_putstr@pos))^00h,c
	call	_lcd_putstr	;wreg free
	line	419
	
l4042:
	asmopt push
asmopt off
movlw  39
movwf	(??_disp_menu+0+1)^00h,c
movlw	13
movwf	(??_disp_menu+0)^00h,c
	movlw	38
u3937:
decfsz	wreg,f
	bra	u3937
	decfsz	(??_disp_menu+0)^00h,c,f
	bra	u3937
	decfsz	(??_disp_menu+0+1)^00h,c,f
	bra	u3937
	nop2
asmopt pop

	line	421
	
l4044:
	call	_change_password	;wreg free
	goto	l4056
	line	427
	
l4048:
	movff	(c:disp_menu@option),??_disp_menu+0
	movff	(c:disp_menu@option+1),??_disp_menu+0+1
	; Switch on 2 bytes has been partitioned into a top level switch of size 1, and 1 sub-switches
; Switch size 1, requested type "simple"
; Number of cases is 1, Range of values is 0 to 0
; switch strategies available:
; Name         Instructions Cycles
; simple_byte            4     3 (average)
;	Chosen strategy is simple_byte

	movf ??_disp_menu+0+1^00h,c,w
	xorlw	0^0	; case 0
	skipnz
	goto	l4128
	goto	l4056
	
l4128:
; Switch size 1, requested type "simple"
; Number of cases is 5, Range of values is 0 to 4
; switch strategies available:
; Name         Instructions Cycles
; simple_byte           16     9 (average)
;	Chosen strategy is simple_byte

	movf ??_disp_menu+0^00h,c,w
	xorlw	0^0	; case 0
	skipnz
	goto	l4026
	xorlw	1^0	; case 1
	skipnz
	goto	l4028
	xorlw	2^1	; case 2
	skipnz
	goto	l4030
	xorlw	3^2	; case 3
	skipnz
	goto	l4032
	xorlw	4^3	; case 4
	skipnz
	goto	l4034
	goto	l4056

	line	429
	
l4050:
		movlw	6
	xorwf	((c:disp_menu@key))^00h,c,w
	btfss	status,2
	goto	u3651
	goto	u3650

u3651:
	goto	l4056
u3650:
	line	431
	
l4052:
	movlw	low(0)
	movwf	((c:lcd_write@type))^00h,c
	movlw	(01h)&0ffh
	
	call	_lcd_write
	line	432
	
l4054:
	clrf	((c:_toggle_disp_flag))^00h,c
	line	433
	goto	l521
	line	436
	
l4056:
	movf	((c:disp_menu@i))^00h,c,w
	mullw	02h
	movf	(prodl)^0f00h,c,w
	addlw	low(_menu_options)
	movwf	fsr2l
	clrf	fsr2h
	movff	postinc2,(c:lcd_putstr@str)
	movff	postdec2,(c:lcd_putstr@str+1)
	movlw	low(0)
	movwf	((c:lcd_putstr@line))^00h,c
	movlw	low(02h)
	movwf	((c:lcd_putstr@pos))^00h,c
	call	_lcd_putstr	;wreg free
	line	437
	movf	((c:disp_menu@i))^00h,c,w
	mullw	02h
	movf	(prodl)^0f00h,c,w
	addlw	low(_menu_options+02h)
	movwf	fsr2l
	clrf	fsr2h
	movff	postinc2,(c:lcd_putstr@str)
	movff	postdec2,(c:lcd_putstr@str+1)
	movlw	low(01h)
	movwf	((c:lcd_putstr@line))^00h,c
	movlw	low(02h)
	movwf	((c:lcd_putstr@pos))^00h,c
	call	_lcd_putstr	;wreg free
	line	439
	
l4058:
	movf	((c:disp_menu@j))^00h,c,w
iorwf	((c:disp_menu@j+1))^00h,c,w
	btfss	status,2
	goto	u3661
	goto	u3660

u3661:
	goto	l4062
u3660:
	line	441
	
l4060:
	movlw	low(0)
	movwf	((c:lcd_putch@line))^00h,c
	movlw	low(0)
	movwf	((c:lcd_putch@pos))^00h,c
	movlw	(07Eh)&0ffh
	
	call	_lcd_putch
	line	442
	movlw	low(01h)
	movwf	((c:lcd_putch@line))^00h,c
	movlw	low(0)
	movwf	((c:lcd_putch@pos))^00h,c
	movlw	(020h)&0ffh
	
	call	_lcd_putch
	line	443
	goto	l3972
	line	444
	
l4062:
		decf	((c:disp_menu@j))^00h,c,w
iorwf	((c:disp_menu@j+1))^00h,c,w
	btfss	status,2
	goto	u3671
	goto	u3670

u3671:
	goto	l3972
u3670:
	line	446
	
l4064:
	movlw	low(01h)
	movwf	((c:lcd_putch@line))^00h,c
	movlw	low(0)
	movwf	((c:lcd_putch@pos))^00h,c
	movlw	(07Eh)&0ffh
	
	call	_lcd_putch
	line	447
	movlw	low(0)
	movwf	((c:lcd_putch@line))^00h,c
	movlw	low(0)
	movwf	((c:lcd_putch@pos))^00h,c
	movlw	(020h)&0ffh
	
	call	_lcd_putch
	goto	l3972
	line	450
	
l521:
	return	;funcret
	callstack 0
GLOBAL	__end_of_disp_menu
	__end_of_disp_menu:
	signat	_disp_menu,89
	global	_view_logs

;; *************** function _view_logs *****************
;; Defined at:
;;		line 180 in file "menu_operations.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;  j               2  188[BANK1 ] int 
;;  key             1  185[BANK1 ] unsigned char 
;;  log_buf        11  170[BANK1 ] unsigned char [11]
;;  i               2  181[BANK1 ] int 
;;  len             1  184[BANK1 ] unsigned char 
;;  eeprom_addr     1  183[BANK1 ] unsigned char 
;;  logs          170    0[BANK1 ] unsigned char [17][10]
;;  top             2  186[BANK1 ] int 
;;  idx             1  190[BANK1 ] unsigned char 
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, fsr0l, fsr0h, fsr1l, fsr1h, fsr2l, fsr2h, status,2, status,0, tblptrl, tblptrh, tblptru, prodl, prodh, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5   BANK6   BANK7   BANK8   BANK9  BANK10  BANK11  BANK12  BANK13  BANK14
;;      Params:         0       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Locals:         0       0     191       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Temps:          5       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Totals:         5       0     191       0       0       0       0       0       0       0       0       0       0       0       0       0
;;Total ram usage:      196 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 1
;; This function calls:
;;		_i2c_eeprom_page_read
;;		_lcd_putstr
;;		_lcd_write
;;		_puts
;;		_read_mat_kp
;; This function is called by:
;;		_disp_menu
;; This function uses a non-reentrant model
;;
psect	text10,class=CODE,space=0,reloc=2,group=0
	line	180
global __ptext10
__ptext10:
psect	text10
	file	"menu_operations.c"
	line	180
	
_view_logs:
;incstack = 0
	callstack 28
	line	182
	
l3550:
	movf	((c:_log_count))^00h,c,w
	btfss	status,2
	goto	u3041
	goto	u3040
u3041:
	goto	l471
u3040:
	line	184
	
l3552:
		movlw	low(STR_19)
	movwf	((c:puts@s))^00h,c
	movlw	high(STR_19)
	movwf	((c:puts@s+1))^00h,c

	call	_puts	;wreg free
	line	185
		movlw	low(STR_20)
	movwf	((c:lcd_putstr@str))^00h,c
	movlw	high(STR_20)
	movwf	((c:lcd_putstr@str+1))^00h,c

	movlw	low(0)
	movwf	((c:lcd_putstr@line))^00h,c
	movlw	low(01h)
	movwf	((c:lcd_putstr@pos))^00h,c
	call	_lcd_putstr	;wreg free
	line	186
	
l3554:
	asmopt push
asmopt off
movlw  26
movwf	(??_view_logs+0+1)^00h,c
movlw	94
movwf	(??_view_logs+0)^00h,c
	movlw	110
u3947:
decfsz	wreg,f
	bra	u3947
	decfsz	(??_view_logs+0)^00h,c,f
	bra	u3947
	decfsz	(??_view_logs+0+1)^00h,c,f
	bra	u3947
	nop2
asmopt pop

	line	188
	
l3556:
	movlw	low(0)
	movwf	((c:lcd_write@type))^00h,c
	movlw	(01h)&0ffh
	
	call	_lcd_write
	goto	l472
	line	190
	
l471:
	line	194
	movlb	1	; () banked
	clrf	((view_logs@idx))&0ffh
	line	196
	goto	l3602
	line	198
	
l3560:; BSR set to: 1

	movf	((view_logs@idx))&0ffh,w
	mullw	0Ah
	movff	prodl,(view_logs@eeprom_addr)
	line	203
	
l3562:; BSR set to: 1

		movlw	low(view_logs@log_buf)
	movwf	((c:i2c_eeprom_page_read@data))^00h,c
	movlw	high(view_logs@log_buf)
	movwf	((c:i2c_eeprom_page_read@data+1))^00h,c

		movlw	low(view_logs@len)
	movwf	((c:i2c_eeprom_page_read@len))^00h,c
	movlw	high(view_logs@len)
	movwf	((c:i2c_eeprom_page_read@len+1))^00h,c

	movf	((view_logs@eeprom_addr))&0ffh,w
	
	call	_i2c_eeprom_page_read
	line	204
	
l3564:
	movlb	1	; () banked
	clrf	(0+(view_logs@log_buf+0Ah))&0ffh
	line	206
	
l3566:; BSR set to: 1

	movf	((view_logs@idx))&0ffh,w
	mullw	011h
	movlw	low(view_logs@logs)
	addwf	(prodl)^0f00h,c,w
	movwf	c:fsr2l
	movlw	high(view_logs@logs)
	addwfc	prod+1,w
	movwf	1+c:fsr2l
	movf	((view_logs@idx))&0ffh,w
	addlw	low(031h)
	movwf	indf2,c

	line	207
	
l3568:; BSR set to: 1

	movf	((view_logs@idx))&0ffh,w
	mullw	011h
	movlw	01h
	addwf	(prodl)^0f00h,c
	movlw	0
	addwfc	(prodh)^0f00h,c
	movlw	low(view_logs@logs)
	addwf	(prodl)^0f00h,c,w
	movwf	c:fsr2l
	movlw	high(view_logs@logs)
	addwfc	prod+1,w
	movwf	1+c:fsr2l
	movlw	low(020h)
	movwf	indf2
	line	209
	
l3570:; BSR set to: 1

	clrf	((view_logs@i+1))&0ffh
	movlw	low(0)
	movwf	((view_logs@i))&0ffh
	line	211
	
l3572:; BSR set to: 1

	clrf	((view_logs@j+1))&0ffh
	movlw	low(02h)
	movwf	((view_logs@j))&0ffh
	line	213
	
l3578:; BSR set to: 1

		movlw	4
	xorwf	((view_logs@j))&0ffh,w
iorwf	((view_logs@j+1))&0ffh,w
	btfsc	status,2
	goto	u3051
	goto	u3050

u3051:
	goto	l3582
u3050:
	
l3580:; BSR set to: 1

		movlw	7
	xorwf	((view_logs@j))&0ffh,w
iorwf	((view_logs@j+1))&0ffh,w
	btfss	status,2
	goto	u3061
	goto	u3060

u3061:
	goto	l3584
u3060:
	line	215
	
l3582:; BSR set to: 1

	movf	((view_logs@idx))&0ffh,w
	mullw	011h
	movlw	low(view_logs@logs)
	addwf	(prodl)^0f00h,c,w
	movwf	(??_view_logs+0)^00h,c
	movlw	high(view_logs@logs)
	addwfc	prod+1,w
	movwf	1+(??_view_logs+0)^00h,c
	movf	((view_logs@j))&0ffh,w
	addwf	(??_view_logs+0)^00h,c,w
	movwf	c:fsr2l
	movf	((view_logs@j+1))&0ffh,w
	addwfc	(??_view_logs+0+1)^00h,c,w
	movwf	1+c:fsr2l
	movlw	low(03Ah)
	movwf	indf2
	line	216
	goto	l3594
	line	217
	
l3584:; BSR set to: 1

		movlw	10
	xorwf	((view_logs@j))&0ffh,w
iorwf	((view_logs@j+1))&0ffh,w
	btfsc	status,2
	goto	u3071
	goto	u3070

u3071:
	goto	l3588
u3070:
	
l3586:; BSR set to: 1

		movlw	12
	xorwf	((view_logs@j))&0ffh,w
iorwf	((view_logs@j+1))&0ffh,w
	btfss	status,2
	goto	u3081
	goto	u3080

u3081:
	goto	l3590
u3080:
	line	219
	
l3588:; BSR set to: 1

	movf	((view_logs@idx))&0ffh,w
	mullw	011h
	movlw	low(view_logs@logs)
	addwf	(prodl)^0f00h,c,w
	movwf	(??_view_logs+0)^00h,c
	movlw	high(view_logs@logs)
	addwfc	prod+1,w
	movwf	1+(??_view_logs+0)^00h,c
	movf	((view_logs@j))&0ffh,w
	addwf	(??_view_logs+0)^00h,c,w
	movwf	c:fsr2l
	movf	((view_logs@j+1))&0ffh,w
	addwfc	(??_view_logs+0+1)^00h,c,w
	movwf	1+c:fsr2l
	movlw	low(020h)
	movwf	indf2
	line	220
	goto	l3594
	line	223
	
l3590:; BSR set to: 1

	movlw	low(view_logs@log_buf)
	addwf	((view_logs@i))&0ffh,w
	movwf	c:fsr2l
	movlw	high(view_logs@log_buf)
	addwfc	((view_logs@i+1))&0ffh,w
	movwf	1+c:fsr2l
	movf	((view_logs@idx))&0ffh,w
	mullw	011h
	movlw	low(view_logs@logs)
	addwf	(prodl)^0f00h,c,w
	movwf	(??_view_logs+0)^00h,c
	movlw	high(view_logs@logs)
	addwfc	prod+1,w
	movwf	1+(??_view_logs+0)^00h,c
	movf	((view_logs@j))&0ffh,w
	addwf	(??_view_logs+0)^00h,c,w
	movwf	c:fsr1l
	movf	((view_logs@j+1))&0ffh,w
	addwfc	(??_view_logs+0+1)^00h,c,w
	movwf	1+c:fsr1l
	movff	indf2,indf1
	
l3592:; BSR set to: 1

	infsnz	((view_logs@i))&0ffh
	incf	((view_logs@i+1))&0ffh
	line	225
	
l3594:; BSR set to: 1

	infsnz	((view_logs@j))&0ffh
	incf	((view_logs@j+1))&0ffh
	
l3596:; BSR set to: 1

	btfsc	((view_logs@j+1))&0ffh,7
	goto	u3091
	movf	((view_logs@j+1))&0ffh,w
	bnz	u3090
	movlw	16
	subwf	 ((view_logs@j))&0ffh,w
	btfss	status,0
	goto	u3091
	goto	u3090

u3091:
	goto	l3578
u3090:
	line	227
	
l3598:; BSR set to: 1

	movf	((view_logs@idx))&0ffh,w
	mullw	011h
	movlw	010h
	addwf	(prodl)^0f00h,c
	movlw	0
	addwfc	(prodh)^0f00h,c
	movlw	low(view_logs@logs)
	addwf	(prodl)^0f00h,c,w
	movwf	c:fsr2l
	movlw	high(view_logs@logs)
	addwfc	prod+1,w
	movwf	1+c:fsr2l
	clrf	indf2
	line	229
	
l3600:; BSR set to: 1

	incf	((view_logs@idx))&0ffh
	line	196
	
l3602:; BSR set to: 1

		movf	((c:_log_count))^00h,c,w
	subwf	((view_logs@idx))&0ffh,w
	btfss	status,0
	goto	u3101
	goto	u3100

u3101:
	goto	l3560
u3100:
	line	232
	
l3604:; BSR set to: 1

	clrf	((view_logs@top+1))&0ffh
	movlw	low(0)
	movwf	((view_logs@top))&0ffh
	line	236
	
l3606:
	movlw	(01h)&0ffh
	
	call	_read_mat_kp
	movlb	1	; () banked
	movwf	((view_logs@key))&0ffh
	line	238
	
l3608:; BSR set to: 1

		movlw	6
	xorwf	((view_logs@key))&0ffh,w
	btfss	status,2
	goto	u3111
	goto	u3110

u3111:
	goto	l3616
u3110:
	line	240
	
l3610:; BSR set to: 1

	movlw	low(0)
	movwf	((c:lcd_write@type))^00h,c
	movlw	(01h)&0ffh
	
	call	_lcd_write
	goto	l472
	line	243
	
l3616:; BSR set to: 1

		movlw	7
	xorwf	((view_logs@key))&0ffh,w
	btfss	status,2
	goto	u3121
	goto	u3120

u3121:
	goto	l3624
u3120:
	line	245
	
l3618:; BSR set to: 1

	btfsc	((view_logs@top+1))&0ffh,7
	goto	u3131
	movf	((view_logs@top+1))&0ffh,w
	bnz	u3130
	decf	((view_logs@top))&0ffh,w
	btfss	status,0
	goto	u3131
	goto	u3130

u3131:
	goto	l3632
u3130:
	line	247
	
l3620:; BSR set to: 1

	decf	((view_logs@top))&0ffh
	btfss	status,0
	decf	((view_logs@top+1))&0ffh
	line	248
	
l3622:; BSR set to: 1

	movlw	low(0)
	movwf	((c:lcd_write@type))^00h,c
	movlw	(01h)&0ffh
	
	call	_lcd_write
	goto	l3632
	line	251
	
l3624:; BSR set to: 1

		movlw	8
	xorwf	((view_logs@key))&0ffh,w
	btfss	status,2
	goto	u3141
	goto	u3140

u3141:
	goto	l3632
u3140:
	line	253
	
l3626:; BSR set to: 1

	movlw	low(-2)
	addwf	((c:_log_count))^00h,c,w
	movwf	(??_view_logs+0)^00h,c
	clrf	1+(??_view_logs+0)^00h,c
	movlw	high(-2)
	addwfc	1+(??_view_logs+0)^00h,c
		movf	(??_view_logs+0)^00h,c,w
	subwf	((view_logs@top))&0ffh,w
	movf	((view_logs@top+1))&0ffh,w
	xorlw	80h
	movwf	(??_view_logs+2)^00h,c
	movf	(??_view_logs+0+1)^00h,c,w
	xorlw	80h
	subwfb	(??_view_logs+2)^00h,c,w
	btfsc	status,0
	goto	u3151
	goto	u3150

u3151:
	goto	l3632
u3150:
	line	255
	
l3628:; BSR set to: 1

	infsnz	((view_logs@top))&0ffh
	incf	((view_logs@top+1))&0ffh
	line	256
	
l3630:; BSR set to: 1

	movlw	low(0)
	movwf	((c:lcd_write@type))^00h,c
	movlw	(01h)&0ffh
	
	call	_lcd_write
	line	260
	
l3632:
	movlw	low(011h)
	movlb	1	; () banked
	mulwf	((view_logs@top))&0ffh
	movff	prodl,??_view_logs+0
	movff	prodh,??_view_logs+0+1
	mulwf	((view_logs@top+1))&0ffh
	movf	(prodl),c,w
	addwf	(??_view_logs+0+1)^00h,c,f
	movlw	low(view_logs@logs)
	addwf	(??_view_logs+0)^00h,c,w
	movwf	((c:lcd_putstr@str))^00h,c
	movlw	high(view_logs@logs)
	addwfc	(??_view_logs+0+1)^00h,c,w
	movwf	1+((c:lcd_putstr@str))^00h,c
	movlw	low(0)
	movwf	((c:lcd_putstr@line))^00h,c
	movlw	low(0)
	movwf	((c:lcd_putstr@pos))^00h,c
	call	_lcd_putstr	;wreg free
	line	262
	
l3634:
	movf	((c:_log_count))^00h,c,w
	movwf	(??_view_logs+0)^00h,c
	clrf	(??_view_logs+0+1)^00h,c

	movlw	01h
	movlb	1	; () banked
	addwf	((view_logs@top))&0ffh,w
	movwf	(??_view_logs+2)^00h,c
	movlw	0
	addwfc	((view_logs@top+1))&0ffh,w
	movwf	(??_view_logs+2+1)^00h,c
		movf	(??_view_logs+0)^00h,c,w
	subwf	(??_view_logs+2)^00h,c,w
	movf	(??_view_logs+2+1)^00h,c,w
	xorlw	80h
	movwf	(??_view_logs+4)^00h,c
	movf	(??_view_logs+0+1)^00h,c,w
	xorlw	80h
	subwfb	(??_view_logs+4)^00h,c,w
	btfsc	status,0
	goto	u3161
	goto	u3160

u3161:
	goto	l3606
u3160:
	line	264
	
l3636:; BSR set to: 1

	movlw	low(011h)
	mulwf	((view_logs@top))&0ffh
	movff	prodl,??_view_logs+0
	movff	prodh,??_view_logs+0+1
	mulwf	((view_logs@top+1))&0ffh
	movf	(prodl),c,w
	addwf	(??_view_logs+0+1)^00h,c,f
	movlw	011h
	addwf	(??_view_logs+0)^00h,c
	movlw	0
	addwfc	(??_view_logs+0+1)^00h,c
	movlw	low(view_logs@logs)
	addwf	(??_view_logs+0)^00h,c,w
	movwf	((c:lcd_putstr@str))^00h,c
	movlw	high(view_logs@logs)
	addwfc	(??_view_logs+0+1)^00h,c,w
	movwf	1+((c:lcd_putstr@str))^00h,c
	movlw	low(01h)
	movwf	((c:lcd_putstr@line))^00h,c
	movlw	low(0)
	movwf	((c:lcd_putstr@pos))^00h,c
	call	_lcd_putstr	;wreg free
	goto	l3606
	line	267
	
l472:
	return	;funcret
	callstack 0
GLOBAL	__end_of_view_logs
	__end_of_view_logs:
	signat	_view_logs,89
	global	_set_time

;; *************** function _set_time *****************
;; Defined at:
;;		line 25 in file "menu_operations.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;  hour            1   11[COMRAM] unsigned char 
;;  minute          1   10[COMRAM] unsigned char 
;;  second          1    9[COMRAM] unsigned char 
;;  key             1   12[COMRAM] unsigned char 
;;  blink_flag      2    0        unsigned int 
;;  field           1   13[COMRAM] unsigned char 
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, fsr0l, fsr0h, status,2, status,0, tblptrl, tblptrh, tblptru, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5   BANK6   BANK7   BANK8   BANK9  BANK10  BANK11  BANK12  BANK13  BANK14
;;      Params:         0       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Locals:         5       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Temps:          2       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Totals:         7       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;Total ram usage:        7 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 2
;; This function calls:
;;		___awmod
;;		_lcd_putstr
;;		_lcd_write
;;		_read_mat_kp
;;		_write_ds1307
;; This function is called by:
;;		_disp_menu
;; This function uses a non-reentrant model
;;
psect	text11,class=CODE,space=0,reloc=2,group=0
	line	25
global __ptext11
__ptext11:
psect	text11
	file	"menu_operations.c"
	line	25
	
_set_time:
;incstack = 0
	callstack 27
	line	27
	
l3414:
	clrf	((c:set_time@field))^00h,c
	line	28
	
l3416:
	line	32
	
l3418:
	movlw	(01h)&0ffh
	
	call	_read_mat_kp
	movwf	((c:set_time@key))^00h,c
	line	34
	
l3420:
		movlw	6
	xorwf	((c:set_time@key))^00h,c,w
	btfss	status,2
	goto	u2721
	goto	u2720

u2721:
	goto	l3432
u2720:
	line	36
	
l3422:
	movff	0+((c:_time)+06h),??_set_time+0
	swapf	(??_set_time+0)^00h,c
	movlw	(0ffh shl 4) & 0ffh
	andwf	(??_set_time+0)^00h,c
	movf	(0+((c:_time)+07h))^00h,c,w
	addlw	low(0D0h)
	iorwf	(??_set_time+0)^00h,c,w
	movwf	((c:set_time@second))^00h,c
	line	37
	movff	0+((c:_time)+03h),??_set_time+0
	swapf	(??_set_time+0)^00h,c
	movlw	(0ffh shl 4) & 0ffh
	andwf	(??_set_time+0)^00h,c
	movf	(0+((c:_time)+04h))^00h,c,w
	addlw	low(0D0h)
	iorwf	(??_set_time+0)^00h,c,w
	movwf	((c:set_time@minute))^00h,c
	line	38
	movff	(c:_time),??_set_time+0
	swapf	(??_set_time+0)^00h,c
	movlw	(0ffh shl 4) & 0ffh
	andwf	(??_set_time+0)^00h,c
	movf	(0+((c:_time)+01h))^00h,c,w
	addlw	low(0D0h)
	iorwf	(??_set_time+0)^00h,c,w
	movwf	((c:set_time@hour))^00h,c
	line	40
	
l3424:
	movff	(c:set_time@second),(c:write_ds1307@data)
	movlw	(0)&0ffh
	
	call	_write_ds1307
	line	41
	
l3426:
	movff	(c:set_time@minute),(c:write_ds1307@data)
	movlw	(01h)&0ffh
	
	call	_write_ds1307
	line	42
	
l3428:
	movff	(c:set_time@hour),(c:write_ds1307@data)
	movlw	(02h)&0ffh
	
	call	_write_ds1307
	line	44
	
l3430:
	movlw	low(0)
	movwf	((c:lcd_write@type))^00h,c
	movlw	(01h)&0ffh
	
	call	_lcd_write
	line	46
	goto	l468
	line	49
	
l3432:
		movlw	3
	xorwf	((c:set_time@key))^00h,c,w
	btfss	status,2
	goto	u2731
	goto	u2730

u2731:
	goto	l3436
u2730:
	line	51
	
l3434:
	movlw	low(01h)
	addwf	((c:set_time@field))^00h,c,w
	movwf	((c:___awmod@dividend))^00h,c
	clrf	1+((c:___awmod@dividend))^00h,c
	movlw	high(01h)
	addwfc	1+((c:___awmod@dividend))^00h,c
	clrf	((c:___awmod@divisor+1))^00h,c
	movlw	low(03h)
	movwf	((c:___awmod@divisor))^00h,c
	call	___awmod	;wreg free
	movf	(0+?___awmod)^00h,c,w
	movwf	((c:set_time@field))^00h,c
	line	54
	
l3436:
		decf	((c:set_time@key))^00h,c,w
	btfss	status,2
	goto	u2741
	goto	u2740

u2741:
	goto	l3484
u2740:
	line	56
	
l3438:
	movf	((c:set_time@field))^00h,c,w
	btfss	status,2
	goto	u2751
	goto	u2750
u2751:
	goto	l3452
u2750:
	line	58
	
l3440:
	incf	(0+((c:_time)+07h))^00h,c
	line	59
	
l3442:
		movlw	03Ah-1
	cpfsgt	(0+((c:_time)+07h))^00h,c
	goto	u2761
	goto	u2760

u2761:
	goto	l3484
u2760:
	line	61
	
l3444:
	movlw	low(030h)
	movwf	(0+((c:_time)+07h))^00h,c
	line	62
	
l3446:
	incf	(0+((c:_time)+06h))^00h,c
	line	63
	
l3448:
		movlw	036h-1
	cpfsgt	(0+((c:_time)+06h))^00h,c
	goto	u2771
	goto	u2770

u2771:
	goto	l3484
u2770:
	line	65
	
l3450:
	movlw	low(030h)
	movwf	(0+((c:_time)+06h))^00h,c
	goto	l3484
	line	69
	
l3452:
		decf	((c:set_time@field))^00h,c,w
	btfss	status,2
	goto	u2781
	goto	u2780

u2781:
	goto	l3466
u2780:
	line	71
	
l3454:
	incf	(0+((c:_time)+04h))^00h,c
	line	72
	
l3456:
		movlw	03Ah-1
	cpfsgt	(0+((c:_time)+04h))^00h,c
	goto	u2791
	goto	u2790

u2791:
	goto	l3484
u2790:
	line	74
	
l3458:
	movlw	low(030h)
	movwf	(0+((c:_time)+04h))^00h,c
	line	75
	
l3460:
	incf	(0+((c:_time)+03h))^00h,c
	line	76
	
l3462:
		movlw	036h-1
	cpfsgt	(0+((c:_time)+03h))^00h,c
	goto	u2801
	goto	u2800

u2801:
	goto	l3484
u2800:
	line	78
	
l3464:
	movlw	low(030h)
	movwf	(0+((c:_time)+03h))^00h,c
	goto	l3484
	line	82
	
l3466:
		movlw	2
	xorwf	((c:set_time@field))^00h,c,w
	btfss	status,2
	goto	u2811
	goto	u2810

u2811:
	goto	l3484
u2810:
	line	84
	
l3468:
	incf	(0+((c:_time)+01h))^00h,c
	line	85
	
l3470:
		movlw	03Ah-0
	cpfslt	(0+((c:_time)+01h))^00h,c
	goto	u2821
	goto	u2820

u2821:
	goto	l3476
u2820:
	
l3472:
		movlw	50
	xorwf	((c:_time))^00h,c,w
	btfss	status,2
	goto	u2831
	goto	u2830

u2831:
	goto	l3484
u2830:
	
l3474:
		movlw	52
	xorwf	(0+((c:_time)+01h))^00h,c,w
	btfss	status,2
	goto	u2841
	goto	u2840

u2841:
	goto	l3484
u2840:
	line	87
	
l3476:
	movlw	low(030h)
	movwf	(0+((c:_time)+01h))^00h,c
	line	88
	
l3478:
	incf	((c:_time))^00h,c
	line	89
	
l3480:
		movlw	033h-1
	cpfsgt	((c:_time))^00h,c
	goto	u2851
	goto	u2850

u2851:
	goto	l3484
u2850:
	line	91
	
l3482:
	movlw	low(030h)
	movwf	((c:_time))^00h,c
	line	97
	
l3484:
		movlw	2
	xorwf	((c:set_time@key))^00h,c,w
	btfss	status,2
	goto	u2861
	goto	u2860

u2861:
	goto	l3532
u2860:
	line	99
	
l3486:
	movf	((c:set_time@field))^00h,c,w
	btfss	status,2
	goto	u2871
	goto	u2870
u2871:
	goto	l3500
u2870:
	line	101
	
l3488:
	decf	(0+((c:_time)+07h))^00h,c
	line	102
	
l3490:
		movlw	030h-0
	cpfslt	(0+((c:_time)+07h))^00h,c
	goto	u2881
	goto	u2880

u2881:
	goto	l3532
u2880:
	line	104
	
l3492:
	movlw	low(039h)
	movwf	(0+((c:_time)+07h))^00h,c
	line	105
	
l3494:
	decf	(0+((c:_time)+06h))^00h,c
	line	106
	
l3496:
		movlw	030h-0
	cpfslt	(0+((c:_time)+06h))^00h,c
	goto	u2891
	goto	u2890

u2891:
	goto	l3532
u2890:
	line	108
	
l3498:
	movlw	low(035h)
	movwf	(0+((c:_time)+06h))^00h,c
	goto	l3532
	line	112
	
l3500:
		decf	((c:set_time@field))^00h,c,w
	btfss	status,2
	goto	u2901
	goto	u2900

u2901:
	goto	l3514
u2900:
	line	114
	
l3502:
	decf	(0+((c:_time)+04h))^00h,c
	line	115
	
l3504:
		movlw	030h-0
	cpfslt	(0+((c:_time)+04h))^00h,c
	goto	u2911
	goto	u2910

u2911:
	goto	l3532
u2910:
	line	117
	
l3506:
	movlw	low(039h)
	movwf	(0+((c:_time)+04h))^00h,c
	line	118
	
l3508:
	decf	(0+((c:_time)+03h))^00h,c
	line	119
	
l3510:
		movlw	030h-0
	cpfslt	(0+((c:_time)+03h))^00h,c
	goto	u2921
	goto	u2920

u2921:
	goto	l3532
u2920:
	line	121
	
l3512:
	movlw	low(035h)
	movwf	(0+((c:_time)+03h))^00h,c
	goto	l3532
	line	125
	
l3514:
		movlw	2
	xorwf	((c:set_time@field))^00h,c,w
	btfss	status,2
	goto	u2931
	goto	u2930

u2931:
	goto	l3532
u2930:
	line	127
	
l3516:
	decf	(0+((c:_time)+01h))^00h,c
	line	128
	
l3518:
		movlw	030h-0
	cpfslt	(0+((c:_time)+01h))^00h,c
	goto	u2941
	goto	u2940

u2941:
	goto	l3532
u2940:
	line	130
	
l3520:
		movlw	48
	xorwf	((c:_time))^00h,c,w
	btfss	status,2
	goto	u2951
	goto	u2950

u2951:
	goto	l3524
u2950:
	line	132
	
l3522:
	movlw	low(033h)
	movwf	(0+((c:_time)+01h))^00h,c
	line	133
	goto	l3526
	line	136
	
l3524:
	movlw	low(039h)
	movwf	(0+((c:_time)+01h))^00h,c
	line	138
	
l3526:
	decf	((c:_time))^00h,c
	line	139
	
l3528:
		movlw	030h-0
	cpfslt	((c:_time))^00h,c
	goto	u2961
	goto	u2960

u2961:
	goto	l3532
u2960:
	line	141
	
l3530:
	movlw	low(032h)
	movwf	((c:_time))^00h,c
	line	150
	
l3532:
	movf	((c:set_time@delay))^00h,c,w
	movwf	(??_set_time+0)^00h,c
	movf	((c:set_time@delay+1))^00h,c,w
	movwf	1+(??_set_time+0)^00h,c
	infsnz	((c:set_time@delay))^00h,c
	incf	((c:set_time@delay+1))^00h,c
		movf	(??_set_time+0+1)^00h,c,w
	bnz	u2970
	movlw	250
	subwf	 (??_set_time+0)^00h,c,w
	btfss	status,0
	goto	u2971
	goto	u2970

u2971:
	goto	l459
u2970:
	line	152
	
l3534:
	clrf	((c:set_time@delay+1))^00h,c
	movlw	low(0)
	movwf	((c:set_time@delay))^00h,c
	line	153
	movf	((c:set_time@toggle_flag))^00h,c,w
	btfsc	status,2
	goto	u2981
	goto	u2980
u2981:
	movlw	1
	goto	u2990
u2980:
	movlw	0
u2990:
	movwf	((c:set_time@toggle_flag))^00h,c
	line	154
	
l459:
	line	156
	movf	((c:set_time@toggle_flag))^00h,c,w
	btfsc	status,2
	goto	u3001
	goto	u3000
u3001:
	goto	l3548
u3000:
	line	158
	
l3536:
	movf	((c:set_time@field))^00h,c,w
	btfss	status,2
	goto	u3011
	goto	u3010
u3011:
	goto	l3540
u3010:
	line	160
	
l3538:
		movlw	low(STR_14)
	movwf	((c:lcd_putstr@str))^00h,c
	movlw	high(STR_14)
	movwf	((c:lcd_putstr@str+1))^00h,c

	movlw	low(01h)
	movwf	((c:lcd_putstr@line))^00h,c
	movlw	low(0Eh)
	movwf	((c:lcd_putstr@pos))^00h,c
	call	_lcd_putstr	;wreg free
	line	161
	goto	l3418
	line	162
	
l3540:
		decf	((c:set_time@field))^00h,c,w
	btfss	status,2
	goto	u3021
	goto	u3020

u3021:
	goto	l3544
u3020:
	line	164
	
l3542:
		movlw	low(STR_15)
	movwf	((c:lcd_putstr@str))^00h,c
	movlw	high(STR_15)
	movwf	((c:lcd_putstr@str+1))^00h,c

	movlw	low(01h)
	movwf	((c:lcd_putstr@line))^00h,c
	movlw	low(0Bh)
	movwf	((c:lcd_putstr@pos))^00h,c
	call	_lcd_putstr	;wreg free
	line	165
	goto	l3418
	line	166
	
l3544:
		movlw	2
	xorwf	((c:set_time@field))^00h,c,w
	btfss	status,2
	goto	u3031
	goto	u3030

u3031:
	goto	l3418
u3030:
	line	168
	
l3546:
		movlw	low(STR_16)
	movwf	((c:lcd_putstr@str))^00h,c
	movlw	high(STR_16)
	movwf	((c:lcd_putstr@str+1))^00h,c

	movlw	low(01h)
	movwf	((c:lcd_putstr@line))^00h,c
	movlw	low(08h)
	movwf	((c:lcd_putstr@pos))^00h,c
	call	_lcd_putstr	;wreg free
	goto	l3418
	line	172
	
l3548:
		movlw	low(STR_17)
	movwf	((c:lcd_putstr@str))^00h,c
	movlw	high(STR_17)
	movwf	((c:lcd_putstr@str+1))^00h,c

	movlw	low(0)
	movwf	((c:lcd_putstr@line))^00h,c
	movlw	low(0)
	movwf	((c:lcd_putstr@pos))^00h,c
	call	_lcd_putstr	;wreg free
	line	173
		movlw	low(STR_18)
	movwf	((c:lcd_putstr@str))^00h,c
	movlw	high(STR_18)
	movwf	((c:lcd_putstr@str+1))^00h,c

	movlw	low(01h)
	movwf	((c:lcd_putstr@line))^00h,c
	movlw	low(0)
	movwf	((c:lcd_putstr@pos))^00h,c
	call	_lcd_putstr	;wreg free
	line	174
		movlw	low(_time)
	movwf	((c:lcd_putstr@str))^00h,c
	clrf	((c:lcd_putstr@str+1))^00h,c

	movlw	low(01h)
	movwf	((c:lcd_putstr@line))^00h,c
	movlw	low(08h)
	movwf	((c:lcd_putstr@pos))^00h,c
	call	_lcd_putstr	;wreg free
	goto	l3418
	line	178
	
l468:
	return	;funcret
	callstack 0
GLOBAL	__end_of_set_time
	__end_of_set_time:
	signat	_set_time,89
	global	_write_ds1307

;; *************** function _write_ds1307 *****************
;; Defined at:
;;		line 36 in file "ds1307.c"
;; Parameters:    Size  Location     Type
;;  address         1    wreg     unsigned char 
;;  data            1    2[COMRAM] unsigned char 
;; Auto vars:     Size  Location     Type
;;  address         1    3[COMRAM] unsigned char 
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, status,2, status,0, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5   BANK6   BANK7   BANK8   BANK9  BANK10  BANK11  BANK12  BANK13  BANK14
;;      Params:         1       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Locals:         1       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Totals:         2       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;Total ram usage:        2 bytes
;; Hardware stack levels used: 1
;; This function calls:
;;		_i2c_start
;;		_i2c_stop
;;		_i2c_write
;; This function is called by:
;;		_init_ds1307
;;		_set_time
;; This function uses a non-reentrant model
;;
psect	text12,class=CODE,space=0,reloc=2,group=0
	file	"ds1307.c"
	line	36
global __ptext12
__ptext12:
psect	text12
	file	"ds1307.c"
	line	36
	
_write_ds1307:
;incstack = 0
	callstack 28
	movwf	((c:write_ds1307@address))^00h,c
	line	38
	
l3082:
	call	_i2c_start	;wreg free
	line	39
	movlw	(0D0h)&0ffh
	
	call	_i2c_write
	line	40
	movf	((c:write_ds1307@address))^00h,c,w
	
	call	_i2c_write
	line	41
	movf	((c:write_ds1307@data))^00h,c,w
	
	call	_i2c_write
	line	42
	call	_i2c_stop	;wreg free
	line	43
	
l154:
	return	;funcret
	callstack 0
GLOBAL	__end_of_write_ds1307
	__end_of_write_ds1307:
	signat	_write_ds1307,8313
	global	___awmod

;; *************** function ___awmod *****************
;; Defined at:
;;		line 7 in file "C:\Program Files\Microchip\xc8\v3.10\pic\sources\c99\common\awmod.c"
;; Parameters:    Size  Location     Type
;;  dividend        2    0[COMRAM] int 
;;  divisor         2    2[COMRAM] int 
;; Auto vars:     Size  Location     Type
;;  sign            1    5[COMRAM] unsigned char 
;;  counter         1    4[COMRAM] unsigned char 
;; Return value:  Size  Location     Type
;;                  2    0[COMRAM] int 
;; Registers used:
;;		wreg, status,2, status,0
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5   BANK6   BANK7   BANK8   BANK9  BANK10  BANK11  BANK12  BANK13  BANK14
;;      Params:         4       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Locals:         2       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Totals:         6       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;Total ram usage:        6 bytes
;; Hardware stack levels used: 1
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_set_time
;; This function uses a non-reentrant model
;;
psect	text13,class=CODE,space=0,reloc=2,group=1
	file	"C:\Program Files\Microchip\xc8\v3.10\pic\sources\c99\common\awmod.c"
	line	7
global __ptext13
__ptext13:
psect	text13
	file	"C:\Program Files\Microchip\xc8\v3.10\pic\sources\c99\common\awmod.c"
	line	7
	
___awmod:
;incstack = 0
	callstack 28
	line	12
	
l3166:
	clrf	((c:___awmod@sign))^00h,c
	line	13
	
l3168:
	btfsc	((c:___awmod@dividend+1))^00h,c,7
	goto	u2460
	goto	u2461

u2461:
	goto	l3174
u2460:
	line	14
	
l3170:
	negf	((c:___awmod@dividend))^00h,c
	comf	((c:___awmod@dividend+1))^00h,c
	btfsc	status,0
	incf	((c:___awmod@dividend+1))^00h,c
	line	15
	
l3172:
	movlw	low(01h)
	movwf	((c:___awmod@sign))^00h,c
	line	17
	
l3174:
	btfsc	((c:___awmod@divisor+1))^00h,c,7
	goto	u2470
	goto	u2471

u2471:
	goto	l3178
u2470:
	line	18
	
l3176:
	negf	((c:___awmod@divisor))^00h,c
	comf	((c:___awmod@divisor+1))^00h,c
	btfsc	status,0
	incf	((c:___awmod@divisor+1))^00h,c
	line	19
	
l3178:
	movf	((c:___awmod@divisor))^00h,c,w
iorwf	((c:___awmod@divisor+1))^00h,c,w
	btfsc	status,2
	goto	u2481
	goto	u2480

u2481:
	goto	l3194
u2480:
	line	20
	
l3180:
	movlw	low(01h)
	movwf	((c:___awmod@counter))^00h,c
	line	21
	goto	l3184
	line	22
	
l3182:
	bcf	status,0
	rlcf	((c:___awmod@divisor))^00h,c
	rlcf	((c:___awmod@divisor+1))^00h,c
	line	23
	incf	((c:___awmod@counter))^00h,c
	line	21
	
l3184:
	
	btfss	((c:___awmod@divisor+1))^00h,c,(15)&7
	goto	u2491
	goto	u2490
u2491:
	goto	l3182
u2490:
	line	26
	
l3186:
		movf	((c:___awmod@divisor))^00h,c,w
	subwf	((c:___awmod@dividend))^00h,c,w
	movf	((c:___awmod@divisor+1))^00h,c,w
	subwfb	((c:___awmod@dividend+1))^00h,c,w
	btfss	status,0
	goto	u2501
	goto	u2500

u2501:
	goto	l3190
u2500:
	line	27
	
l3188:
	movf	((c:___awmod@divisor))^00h,c,w
	subwf	((c:___awmod@dividend))^00h,c
	movf	((c:___awmod@divisor+1))^00h,c,w
	subwfb	((c:___awmod@dividend+1))^00h,c

	line	28
	
l3190:
	bcf	status,0
	rrcf	((c:___awmod@divisor+1))^00h,c
	rrcf	((c:___awmod@divisor))^00h,c
	line	29
	
l3192:
	decfsz	((c:___awmod@counter))^00h,c
	
	goto	l3186
	line	31
	
l3194:
	movf	((c:___awmod@sign))^00h,c,w
	btfsc	status,2
	goto	u2511
	goto	u2510
u2511:
	goto	l3198
u2510:
	line	32
	
l3196:
	negf	((c:___awmod@dividend))^00h,c
	comf	((c:___awmod@dividend+1))^00h,c
	btfsc	status,0
	incf	((c:___awmod@dividend+1))^00h,c
	line	33
	
l3198:
	movff	(c:___awmod@dividend),(c:?___awmod)
	movff	(c:___awmod@dividend+1),(c:?___awmod+1)
	line	34
	
l1003:
	return	;funcret
	callstack 0
GLOBAL	__end_of___awmod
	__end_of___awmod:
	signat	___awmod,8314
	global	_download_logs

;; *************** function _download_logs *****************
;; Defined at:
;;		line 277 in file "menu_operations.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;  k               2   45[COMRAM] int 
;;  log_buf        11   29[COMRAM] unsigned char [11]
;;  i               2   40[COMRAM] int 
;;  len             1   43[COMRAM] unsigned char 
;;  buf            17   12[COMRAM] unsigned char [17]
;;  count           1   44[COMRAM] unsigned char 
;;  eeprom_addr     1   42[COMRAM] unsigned char 
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, fsr0l, fsr0h, fsr1l, fsr1h, fsr2l, fsr2h, status,2, status,0, tblptrl, tblptrh, tblptru, prodl, prodh, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5   BANK6   BANK7   BANK8   BANK9  BANK10  BANK11  BANK12  BANK13  BANK14
;;      Params:         0       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Locals:        35       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Temps:          2       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Totals:        37       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;Total ram usage:       37 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 2
;; This function calls:
;;		_i2c_eeprom_page_read
;;		_lcd_putstr
;;		_lcd_write
;;		_puts
;; This function is called by:
;;		_disp_menu
;; This function uses a non-reentrant model
;;
psect	text14,class=CODE,space=0,reloc=2,group=0
	file	"menu_operations.c"
	line	277
global __ptext14
__ptext14:
psect	text14
	file	"menu_operations.c"
	line	277
	
_download_logs:
;incstack = 0
	callstack 27
	line	279
	
l3646:
	movf	((c:_log_count))^00h,c,w
	btfss	status,2
	goto	u3171
	goto	u3170
u3171:
	goto	l502
u3170:
	line	281
	
l3648:
		movlw	low(STR_22)
	movwf	((c:puts@s))^00h,c
	movlw	high(STR_22)
	movwf	((c:puts@s+1))^00h,c

	call	_puts	;wreg free
	line	282
		movlw	low(STR_23)
	movwf	((c:lcd_putstr@str))^00h,c
	movlw	high(STR_23)
	movwf	((c:lcd_putstr@str+1))^00h,c

	movlw	low(0)
	movwf	((c:lcd_putstr@line))^00h,c
	movlw	low(01h)
	movwf	((c:lcd_putstr@pos))^00h,c
	call	_lcd_putstr	;wreg free
	line	283
	
l3650:
	asmopt push
asmopt off
movlw  26
movwf	(??_download_logs+0+1)^00h,c
movlw	94
movwf	(??_download_logs+0)^00h,c
	movlw	110
u3957:
decfsz	wreg,f
	bra	u3957
	decfsz	(??_download_logs+0)^00h,c,f
	bra	u3957
	decfsz	(??_download_logs+0+1)^00h,c,f
	bra	u3957
	nop2
asmopt pop

	line	285
	
l3652:
	movlw	low(0)
	movwf	((c:lcd_write@type))^00h,c
	movlw	(01h)&0ffh
	
	call	_lcd_write
	goto	l503
	line	287
	
l502:
	line	290
	clrf	((c:download_logs@count))^00h,c
	line	292
	
l3656:
		movlw	low(STR_24)
	movwf	((c:puts@s))^00h,c
	movlw	high(STR_24)
	movwf	((c:puts@s+1))^00h,c

	call	_puts	;wreg free
	line	294
	goto	l3700
	line	298
	
l3658:
	movf	((c:download_logs@count))^00h,c,w
	mullw	0Ah
	movff	prodl,(c:download_logs@eeprom_addr)
	line	299
	
l3660:
		movlw	low(download_logs@log_buf)
	movwf	((c:i2c_eeprom_page_read@data))^00h,c
	clrf	((c:i2c_eeprom_page_read@data+1))^00h,c

		movlw	low(download_logs@len)
	movwf	((c:i2c_eeprom_page_read@len))^00h,c
	clrf	((c:i2c_eeprom_page_read@len+1))^00h,c

	movf	((c:download_logs@eeprom_addr))^00h,c,w
	
	call	_i2c_eeprom_page_read
	line	300
	
l3662:
	clrf	(0+((c:download_logs@log_buf)+0Ah))^00h,c
	line	302
	
l3664:
	clrf	((c:download_logs@i+1))^00h,c
	movlw	low(0)
	movwf	((c:download_logs@i))^00h,c
	line	304
	
l3666:
	clrf	((c:download_logs@k+1))^00h,c
	movlw	low(0)
	movwf	((c:download_logs@k))^00h,c
	line	306
	
l3672:
		movlw	2
	xorwf	((c:download_logs@k))^00h,c,w
iorwf	((c:download_logs@k+1))^00h,c,w
	btfsc	status,2
	goto	u3181
	goto	u3180

u3181:
	goto	l3676
u3180:
	
l3674:
		movlw	5
	xorwf	((c:download_logs@k))^00h,c,w
iorwf	((c:download_logs@k+1))^00h,c,w
	btfss	status,2
	goto	u3191
	goto	u3190

u3191:
	goto	l3678
u3190:
	line	308
	
l3676:
	movf	((c:download_logs@k))^00h,c,w
	addlw	low(download_logs@buf)
	movwf	fsr2l
	clrf	fsr2h
	movlw	low(03Ah)
	movwf	indf2
	line	309
	goto	l3692
	line	310
	
l3678:
		movlw	8
	xorwf	((c:download_logs@k))^00h,c,w
iorwf	((c:download_logs@k+1))^00h,c,w
	btfsc	status,2
	goto	u3201
	goto	u3200

u3201:
	goto	l3686
u3200:
	
l3680:
		movlw	9
	xorwf	((c:download_logs@k))^00h,c,w
iorwf	((c:download_logs@k+1))^00h,c,w
	btfsc	status,2
	goto	u3211
	goto	u3210

u3211:
	goto	l3686
u3210:
	
l3682:
		movlw	11
	xorwf	((c:download_logs@k))^00h,c,w
iorwf	((c:download_logs@k+1))^00h,c,w
	btfsc	status,2
	goto	u3221
	goto	u3220

u3221:
	goto	l3686
u3220:
	
l3684:
		movlw	12
	xorwf	((c:download_logs@k))^00h,c,w
iorwf	((c:download_logs@k+1))^00h,c,w
	btfss	status,2
	goto	u3231
	goto	u3230

u3231:
	goto	l3688
u3230:
	line	312
	
l3686:
	movf	((c:download_logs@k))^00h,c,w
	addlw	low(download_logs@buf)
	movwf	fsr2l
	clrf	fsr2h
	movlw	low(020h)
	movwf	indf2
	line	313
	goto	l3692
	line	316
	
l3688:
	movf	((c:download_logs@i))^00h,c,w
	addlw	low(download_logs@log_buf)
	movwf	fsr2l
	clrf	fsr2h
	movf	((c:download_logs@k))^00h,c,w
	addlw	low(download_logs@buf)
	movwf	fsr1l
	clrf	fsr1h
	movff	indf2,indf1
	
l3690:
	infsnz	((c:download_logs@i))^00h,c
	incf	((c:download_logs@i+1))^00h,c
	line	318
	
l3692:
	infsnz	((c:download_logs@k))^00h,c
	incf	((c:download_logs@k+1))^00h,c
	
l3694:
	btfsc	((c:download_logs@k+1))^00h,c,7
	goto	u3241
	movf	((c:download_logs@k+1))^00h,c,w
	bnz	u3240
	movlw	16
	subwf	 ((c:download_logs@k))^00h,c,w
	btfss	status,0
	goto	u3241
	goto	u3240

u3241:
	goto	l3672
u3240:
	
l507:
	line	319
	clrf	(0+((c:download_logs@buf)+010h))^00h,c
	line	321
	
l3696:
		movlw	low(download_logs@buf)
	movwf	((c:puts@s))^00h,c
	clrf	((c:puts@s+1))^00h,c

	call	_puts	;wreg free
	line	322
		movlw	low(STR_25)
	movwf	((c:puts@s))^00h,c
	movlw	high(STR_25)
	movwf	((c:puts@s+1))^00h,c

	call	_puts	;wreg free
	line	324
	
l3698:
	incf	((c:download_logs@count))^00h,c
	line	294
	
l3700:
		movf	((c:_log_count))^00h,c,w
	subwf	((c:download_logs@count))^00h,c,w
	btfss	status,0
	goto	u3251
	goto	u3250

u3251:
	goto	l3658
u3250:
	line	327
	
l3702:
		movlw	low(STR_26)
	movwf	((c:puts@s))^00h,c
	movlw	high(STR_26)
	movwf	((c:puts@s+1))^00h,c

	call	_puts	;wreg free
	line	328
		movlw	low(STR_27)
	movwf	((c:puts@s))^00h,c
	movlw	high(STR_27)
	movwf	((c:puts@s+1))^00h,c

	call	_puts	;wreg free
	line	330
		movlw	low(STR_28)
	movwf	((c:lcd_putstr@str))^00h,c
	movlw	high(STR_28)
	movwf	((c:lcd_putstr@str+1))^00h,c

	movlw	low(0)
	movwf	((c:lcd_putstr@line))^00h,c
	movlw	low(0)
	movwf	((c:lcd_putstr@pos))^00h,c
	call	_lcd_putstr	;wreg free
	line	331
		movlw	low(STR_29)
	movwf	((c:lcd_putstr@str))^00h,c
	movlw	high(STR_29)
	movwf	((c:lcd_putstr@str+1))^00h,c

	movlw	low(01h)
	movwf	((c:lcd_putstr@line))^00h,c
	movlw	low(0)
	movwf	((c:lcd_putstr@pos))^00h,c
	call	_lcd_putstr	;wreg free
	line	332
	
l3704:
	asmopt push
asmopt off
movlw  51
movwf	(??_download_logs+0+1)^00h,c
movlw	187
movwf	(??_download_logs+0)^00h,c
	movlw	224
u3967:
decfsz	wreg,f
	bra	u3967
	decfsz	(??_download_logs+0)^00h,c,f
	bra	u3967
	decfsz	(??_download_logs+0+1)^00h,c,f
	bra	u3967
asmopt pop

	line	334
	
l3706:
	movlw	low(0)
	movwf	((c:lcd_write@type))^00h,c
	movlw	(01h)&0ffh
	
	call	_lcd_write
	line	335
	
l503:
	return	;funcret
	callstack 0
GLOBAL	__end_of_download_logs
	__end_of_download_logs:
	signat	_download_logs,89
	global	_i2c_eeprom_page_read

;; *************** function _i2c_eeprom_page_read *****************
;; Defined at:
;;		line 29 in file "i2c_eeprom.c"
;; Parameters:    Size  Location     Type
;;  addr            1    wreg     unsigned char 
;;  data            2    3[COMRAM] PTR unsigned char 
;;		 -> download_logs@log_buf(11), view_logs@log_buf(11), 
;;  len             2    5[COMRAM] PTR unsigned char 
;;		 -> download_logs@len(1), view_logs@len(1), 
;; Auto vars:     Size  Location     Type
;;  addr            1    7[COMRAM] unsigned char 
;;  i               2    8[COMRAM] int 
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, fsr2l, fsr2h, status,2, status,0, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5   BANK6   BANK7   BANK8   BANK9  BANK10  BANK11  BANK12  BANK13  BANK14
;;      Params:         4       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Locals:         3       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Totals:         7       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;Total ram usage:        7 bytes
;; Hardware stack levels used: 1
;; This function calls:
;;		_i2c_read
;;		_i2c_repeated_start
;;		_i2c_start
;;		_i2c_stop
;;		_i2c_write
;; This function is called by:
;;		_view_logs
;;		_download_logs
;; This function uses a non-reentrant model
;;
psect	text15,class=CODE,space=0,reloc=2,group=0
	file	"i2c_eeprom.c"
	line	29
global __ptext15
__ptext15:
psect	text15
	file	"i2c_eeprom.c"
	line	29
	
_i2c_eeprom_page_read:
;incstack = 0
	callstack 28
	movwf	((c:i2c_eeprom_page_read@addr))^00h,c
	line	31
	
l3084:
	call	_i2c_start	;wreg free
	line	32
	movlw	(0A0h)&0ffh
	
	call	_i2c_write
	line	33
	movf	((c:i2c_eeprom_page_read@addr))^00h,c,w
	
	call	_i2c_write
	line	35
	call	_i2c_repeated_start	;wreg free
	line	36
	movlw	(0A1h)&0ffh
	
	call	_i2c_write
	line	38
	
l3086:
	clrf	((c:i2c_eeprom_page_read@i+1))^00h,c
	movlw	low(0)
	movwf	((c:i2c_eeprom_page_read@i))^00h,c
	line	40
	
l3092:
	movf	((c:i2c_eeprom_page_read@i))^00h,c,w
	addwf	((c:i2c_eeprom_page_read@data))^00h,c,w
	movwf	c:fsr2l
	movf	((c:i2c_eeprom_page_read@i+1))^00h,c,w
	addwfc	((c:i2c_eeprom_page_read@data+1))^00h,c,w
	movwf	1+c:fsr2l
	movlw	(01h)&0ffh
	
	call	_i2c_read
	movwf	indf2,c

	line	41
	
l3094:
	infsnz	((c:i2c_eeprom_page_read@i))^00h,c
	incf	((c:i2c_eeprom_page_read@i+1))^00h,c
	
l3096:
	btfsc	((c:i2c_eeprom_page_read@i+1))^00h,c,7
	goto	u2371
	movf	((c:i2c_eeprom_page_read@i+1))^00h,c,w
	bnz	u2370
	movlw	9
	subwf	 ((c:i2c_eeprom_page_read@i))^00h,c,w
	btfss	status,0
	goto	u2371
	goto	u2370

u2371:
	goto	l3092
u2370:
	line	42
	
l3098:
	lfsr	2,09h
	movf	((c:i2c_eeprom_page_read@data))^00h,c,w
	addwf	fsr2l
	movf	((c:i2c_eeprom_page_read@data+1))^00h,c,w
	addwfc	fsr2h
	movlw	(0)&0ffh
	
	call	_i2c_read
	movwf	indf2,c

	line	44
	
l3100:
	call	_i2c_stop	;wreg free
	line	46
	
l3102:
	movff	(c:i2c_eeprom_page_read@len),fsr2l
	movff	(c:i2c_eeprom_page_read@len+1),fsr2h
	movlw	low(0Ah)
	movwf	indf2
	line	47
	
l261:
	return	;funcret
	callstack 0
GLOBAL	__end_of_i2c_eeprom_page_read
	__end_of_i2c_eeprom_page_read:
	signat	_i2c_eeprom_page_read,12409
	global	_clear_logs

;; *************** function _clear_logs *****************
;; Defined at:
;;		line 269 in file "menu_operations.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, fsr0l, fsr0h, status,2, status,0, tblptrl, tblptrh, tblptru, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5   BANK6   BANK7   BANK8   BANK9  BANK10  BANK11  BANK12  BANK13  BANK14
;;      Params:         0       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Locals:         0       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Temps:          2       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Totals:         2       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;Total ram usage:        2 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 1
;; This function calls:
;;		_lcd_putstr
;;		_lcd_write
;; This function is called by:
;;		_disp_menu
;; This function uses a non-reentrant model
;;
psect	text16,class=CODE,space=0,reloc=2,group=0
	file	"menu_operations.c"
	line	269
global __ptext16
__ptext16:
psect	text16
	file	"menu_operations.c"
	line	269
	
_clear_logs:
;incstack = 0
	callstack 28
	line	271
	
l3638:
	clrf	((c:_log_count))^00h,c
	line	272
	
l3640:
		movlw	low(STR_21)
	movwf	((c:lcd_putstr@str))^00h,c
	movlw	high(STR_21)
	movwf	((c:lcd_putstr@str+1))^00h,c

	movlw	low(0)
	movwf	((c:lcd_putstr@line))^00h,c
	movlw	low(01h)
	movwf	((c:lcd_putstr@pos))^00h,c
	call	_lcd_putstr	;wreg free
	line	273
	
l3642:
	asmopt push
asmopt off
movlw  39
movwf	(??_clear_logs+0+1)^00h,c
movlw	13
movwf	(??_clear_logs+0)^00h,c
	movlw	38
u3977:
decfsz	wreg,f
	bra	u3977
	decfsz	(??_clear_logs+0)^00h,c,f
	bra	u3977
	decfsz	(??_clear_logs+0+1)^00h,c,f
	bra	u3977
	nop2
asmopt pop

	line	274
	
l3644:
	movlw	low(0)
	movwf	((c:lcd_write@type))^00h,c
	movlw	(01h)&0ffh
	
	call	_lcd_write
	line	275
	
l499:
	return	;funcret
	callstack 0
GLOBAL	__end_of_clear_logs
	__end_of_clear_logs:
	signat	_clear_logs,89
	global	_change_password

;; *************** function _change_password *****************
;; Defined at:
;;		line 157 in file "password.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;  key             1   31[COMRAM] unsigned char 
;;  key             1   32[COMRAM] unsigned char 
;;  buf1           10   21[COMRAM] unsigned char [10]
;;  buf2           10   11[COMRAM] unsigned char [10]
;;  i               1   33[COMRAM] unsigned char 
;; Return value:  Size  Location     Type
;;                  2    7[COMRAM] int 
;; Registers used:
;;		wreg, fsr0l, fsr0h, fsr1l, fsr1h, fsr2l, fsr2h, status,2, status,0, tblptrl, tblptrh, tblptru, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5   BANK6   BANK7   BANK8   BANK9  BANK10  BANK11  BANK12  BANK13  BANK14
;;      Params:         2       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Locals:        23       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Temps:          2       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Totals:        27       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;Total ram usage:       27 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 1
;; This function calls:
;;		_lcd_putch
;;		_lcd_putstr
;;		_lcd_write
;;		_my_strcmp
;;		_my_strcpy
;;		_read_mat_kp
;; This function is called by:
;;		_disp_menu
;; This function uses a non-reentrant model
;;
psect	text17,class=CODE,space=0,reloc=2,group=0
	file	"password.c"
	line	157
global __ptext17
__ptext17:
psect	text17
	file	"password.c"
	line	157
	
_change_password:
;incstack = 0
	callstack 28
	line	159
	
l3708:
	clrf	((c:change_password@i))^00h,c
	line	164
	
l3710:
	movlw	low(0)
	movwf	((c:lcd_write@type))^00h,c
	movlw	(01h)&0ffh
	
	call	_lcd_write
	line	165
	
l3712:
		movlw	low(STR_42)
	movwf	((c:lcd_putstr@str))^00h,c
	movlw	high(STR_42)
	movwf	((c:lcd_putstr@str+1))^00h,c

	movlw	low(0)
	movwf	((c:lcd_putstr@line))^00h,c
	movlw	low(0)
	movwf	((c:lcd_putstr@pos))^00h,c
	call	_lcd_putstr	;wreg free
	line	166
	
l3714:
	asmopt push
asmopt off
movlw  13
movwf	(??_change_password+0+1)^00h,c
movlw	175
movwf	(??_change_password+0)^00h,c
	movlw	182
u3987:
decfsz	wreg,f
	bra	u3987
	decfsz	(??_change_password+0)^00h,c,f
	bra	u3987
	decfsz	(??_change_password+0+1)^00h,c,f
	bra	u3987
	nop2
asmopt pop

	line	171
	
l3716:
	movlw	(01h)&0ffh
	
	call	_read_mat_kp
	movwf	((c:change_password@key))^00h,c
	line	173
	
l3718:
		movlw	6
	xorwf	((c:change_password@key))^00h,c,w
	btfss	status,2
	goto	u3261
	goto	u3260

u3261:
	goto	l3726
u3260:
	line	175
	
l3720:
	movlw	low(0)
	movwf	((c:lcd_write@type))^00h,c
	movlw	(01h)&0ffh
	
	call	_lcd_write
	line	176
	
l3722:
	clrf	((c:?_change_password+1))^00h,c
	movlw	low(03h)
	movwf	((c:?_change_password))^00h,c
	goto	l605
	line	179
	
l3726:
	movf	((c:change_password@key))^00h,c,w
	btfsc	status,2
	goto	u3271
	goto	u3270
u3271:
	goto	l3716
u3270:
	line	181
	
l3728:
	movf	((c:change_password@i))^00h,c,w
	addlw	low(change_password@buf1)
	movwf	fsr2l
	clrf	fsr2h
	movf	((c:change_password@key))^00h,c,w
	addlw	low(030h)
	movwf	indf2,c

	line	182
	
l3730:
	movlw	low(01h)
	movwf	((c:lcd_putch@line))^00h,c
	movff	(c:change_password@i),(c:lcd_putch@pos)
	movf	((c:change_password@key))^00h,c,w
	addlw	low(030h)
	
	call	_lcd_putch
	line	183
	
l3732:
	asmopt push
asmopt off
movlw  13
movwf	(??_change_password+0+1)^00h,c
movlw	175
movwf	(??_change_password+0)^00h,c
	movlw	182
u3997:
decfsz	wreg,f
	bra	u3997
	decfsz	(??_change_password+0)^00h,c,f
	bra	u3997
	decfsz	(??_change_password+0+1)^00h,c,f
	bra	u3997
	nop2
asmopt pop

	line	184
	
l3734:
	movlw	low(01h)
	movwf	((c:lcd_putch@line))^00h,c
	movff	(c:change_password@i),(c:lcd_putch@pos)
	movlw	(02Ah)&0ffh
	
	call	_lcd_putch
	line	185
	
l3736:
	asmopt push
asmopt off
movlw  6
movwf	(??_change_password+0+1)^00h,c
movlw	19
movwf	(??_change_password+0)^00h,c
	movlw	174
u4007:
decfsz	wreg,f
	bra	u4007
	decfsz	(??_change_password+0)^00h,c,f
	bra	u4007
	decfsz	(??_change_password+0+1)^00h,c,f
	bra	u4007
asmopt pop

	line	187
	
l3738:
	incf	((c:change_password@i))^00h,c
	line	189
	
l3740:
		movlw	8
	xorwf	((c:change_password@i))^00h,c,w
	btfss	status,2
	goto	u3281
	goto	u3280

u3281:
	goto	l3716
u3280:
	line	191
	
l3742:
	movf	((c:change_password@i))^00h,c,w
	addlw	low(change_password@buf1)
	movwf	fsr2l
	clrf	fsr2h
	clrf	indf2
	line	199
	
l3744:
	movlw	low(0)
	movwf	((c:lcd_write@type))^00h,c
	movlw	(01h)&0ffh
	
	call	_lcd_write
	line	200
	
l3746:
		movlw	low(STR_43)
	movwf	((c:lcd_putstr@str))^00h,c
	movlw	high(STR_43)
	movwf	((c:lcd_putstr@str+1))^00h,c

	movlw	low(0)
	movwf	((c:lcd_putstr@line))^00h,c
	movlw	low(0)
	movwf	((c:lcd_putstr@pos))^00h,c
	call	_lcd_putstr	;wreg free
	line	201
	
l3748:
	clrf	((c:change_password@i))^00h,c
	line	205
	
l3750:
	movlw	(01h)&0ffh
	
	call	_read_mat_kp
	movwf	((c:change_password@key_538))^00h,c
	line	207
	
l3752:
	movf	((c:change_password@key_538))^00h,c,w
	btfsc	status,2
	goto	u3291
	goto	u3290
u3291:
	goto	l3750
u3290:
	line	209
	
l3754:
	movf	((c:change_password@i))^00h,c,w
	addlw	low(change_password@buf2)
	movwf	fsr2l
	clrf	fsr2h
	movf	((c:change_password@key_538))^00h,c,w
	addlw	low(030h)
	movwf	indf2,c

	line	210
	
l3756:
	movlw	low(01h)
	movwf	((c:lcd_putch@line))^00h,c
	movff	(c:change_password@i),(c:lcd_putch@pos)
	movf	((c:change_password@key_538))^00h,c,w
	addlw	low(030h)
	
	call	_lcd_putch
	line	211
	
l3758:
	asmopt push
asmopt off
movlw  13
movwf	(??_change_password+0+1)^00h,c
movlw	175
movwf	(??_change_password+0)^00h,c
	movlw	182
u4017:
decfsz	wreg,f
	bra	u4017
	decfsz	(??_change_password+0)^00h,c,f
	bra	u4017
	decfsz	(??_change_password+0+1)^00h,c,f
	bra	u4017
	nop2
asmopt pop

	line	212
	
l3760:
	movlw	low(01h)
	movwf	((c:lcd_putch@line))^00h,c
	movff	(c:change_password@i),(c:lcd_putch@pos)
	movlw	(02Ah)&0ffh
	
	call	_lcd_putch
	line	214
	
l3762:
	incf	((c:change_password@i))^00h,c
	line	216
	
l3764:
		movlw	8
	xorwf	((c:change_password@i))^00h,c,w
	btfss	status,2
	goto	u3301
	goto	u3300

u3301:
	goto	l3750
u3300:
	line	218
	
l3766:
	movf	((c:change_password@i))^00h,c,w
	addlw	low(change_password@buf2)
	movwf	fsr2l
	clrf	fsr2h
	clrf	indf2
	line	224
	
l3768:
		movlw	low(change_password@buf1)
	movwf	((c:my_strcmp@str1))^00h,c

		movlw	low(change_password@buf2)
	movwf	((c:my_strcmp@str2))^00h,c

	call	_my_strcmp	;wreg free
		decf	(0+?_my_strcmp)^00h,c,w
iorwf	(1+?_my_strcmp)^00h,c,w
	btfss	status,2
	goto	u3311
	goto	u3310

u3311:
	goto	l3788
u3310:
	line	226
	
l3770:
	movlw	low(0)
	movwf	((c:lcd_write@type))^00h,c
	movlw	(01h)&0ffh
	
	call	_lcd_write
	line	228
	
l3772:
		movlw	low(STR_44)
	movwf	((c:lcd_putstr@str))^00h,c
	movlw	high(STR_44)
	movwf	((c:lcd_putstr@str+1))^00h,c

	movlw	low(0)
	movwf	((c:lcd_putstr@line))^00h,c
	movlw	low(0)
	movwf	((c:lcd_putstr@pos))^00h,c
	call	_lcd_putstr	;wreg free
	line	229
	
l3774:
		movlw	low(STR_45)
	movwf	((c:lcd_putstr@str))^00h,c
	movlw	high(STR_45)
	movwf	((c:lcd_putstr@str+1))^00h,c

	movlw	low(01h)
	movwf	((c:lcd_putstr@line))^00h,c
	movlw	low(0)
	movwf	((c:lcd_putstr@pos))^00h,c
	call	_lcd_putstr	;wreg free
	line	230
	
l3776:
	asmopt push
asmopt off
movlw  51
movwf	(??_change_password+0+1)^00h,c
movlw	187
movwf	(??_change_password+0)^00h,c
	movlw	224
u4027:
decfsz	wreg,f
	bra	u4027
	decfsz	(??_change_password+0)^00h,c,f
	bra	u4027
	decfsz	(??_change_password+0+1)^00h,c,f
	bra	u4027
asmopt pop

	line	232
	
l3778:
		movlw	low(_password)
	movwf	((c:my_strcpy@d))^00h,c

		movlw	low(change_password@buf1)
	movwf	((c:my_strcpy@s))^00h,c

	call	_my_strcpy	;wreg free
	line	233
	
l3780:
	clrf	((c:_attempts))^00h,c
	line	235
	
l3782:
	movlw	low(0)
	movwf	((c:lcd_write@type))^00h,c
	movlw	(01h)&0ffh
	
	call	_lcd_write
	line	237
	
l3784:
	clrf	((c:?_change_password+1))^00h,c
	movlw	low(01h)
	movwf	((c:?_change_password))^00h,c
	goto	l605
	line	239
	
l3788:
	clrf	((c:?_change_password+1))^00h,c
	movlw	low(0)
	movwf	((c:?_change_password))^00h,c
	line	241
	
l605:
	return	;funcret
	callstack 0
GLOBAL	__end_of_change_password
	__end_of_change_password:
	signat	_change_password,90
	global	_my_strcpy

;; *************** function _my_strcpy *****************
;; Defined at:
;;		line 11 in file "menu_operations.c"
;; Parameters:    Size  Location     Type
;;  d               1    0[COMRAM] PTR unsigned char 
;;		 -> password(10), 
;;  s               1    1[COMRAM] PTR unsigned char 
;;		 -> change_password@buf1(10), 
;; Auto vars:     Size  Location     Type
;;  ptr             1    0        PTR unsigned char 
;;		 -> password(10), 
;; Return value:  Size  Location     Type
;;                  1    0[COMRAM] PTR unsigned char 
;; Registers used:
;;		wreg, fsr1l, fsr1h, fsr2l, fsr2h, status,2, status,0
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5   BANK6   BANK7   BANK8   BANK9  BANK10  BANK11  BANK12  BANK13  BANK14
;;      Params:         2       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Locals:         0       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Totals:         2       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;Total ram usage:        2 bytes
;; Hardware stack levels used: 1
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_change_password
;; This function uses a non-reentrant model
;;
psect	text18,class=CODE,space=0,reloc=2,group=0
	file	"menu_operations.c"
	line	11
global __ptext18
__ptext18:
psect	text18
	file	"menu_operations.c"
	line	11
	
_my_strcpy:
;incstack = 0
	callstack 28
	line	13
	
l3104:
	line	14
	goto	l3112
	line	16
	
l3106:
	movf	((c:my_strcpy@s))^00h,c,w
	movwf	fsr2l
	clrf	fsr2h
	movf	((c:my_strcpy@d))^00h,c,w
	movwf	fsr1l
	clrf	fsr1h
	movff	indf2,indf1
	line	17
	
l3108:
	incf	((c:my_strcpy@d))^00h,c
	line	18
	
l3110:
	incf	((c:my_strcpy@s))^00h,c
	line	14
	
l3112:
	movf	((c:my_strcpy@s))^00h,c,w
	movwf	fsr2l
	clrf	fsr2h
	movf	indf2,w
	btfss	status,2
	goto	u2381
	goto	u2380
u2381:
	goto	l3106
u2380:
	line	20
	
l3114:
	movf	((c:my_strcpy@d))^00h,c,w
	movwf	fsr2l
	clrf	fsr2h
	clrf	indf2
	line	23
	
l420:
	return	;funcret
	callstack 0
GLOBAL	__end_of_my_strcpy
	__end_of_my_strcpy:
	signat	_my_strcpy,8314
	global	_my_strcmp

;; *************** function _my_strcmp *****************
;; Defined at:
;;		line 7 in file "password.c"
;; Parameters:    Size  Location     Type
;;  str1            1    0[COMRAM] PTR unsigned char 
;;		 -> change_password@buf1(10), 
;;  str2            1    1[COMRAM] PTR unsigned char 
;;		 -> change_password@buf2(10), 
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  2    0[COMRAM] int 
;; Registers used:
;;		wreg, fsr1l, fsr1h, fsr2l, fsr2h, status,2, status,0
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5   BANK6   BANK7   BANK8   BANK9  BANK10  BANK11  BANK12  BANK13  BANK14
;;      Params:         2       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Locals:         0       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Temps:          2       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Totals:         4       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;Total ram usage:        4 bytes
;; Hardware stack levels used: 1
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_change_password
;; This function uses a non-reentrant model
;;
psect	text19,class=CODE,space=0,reloc=2,group=0
	file	"password.c"
	line	7
global __ptext19
__ptext19:
psect	text19
	file	"password.c"
	line	7
	
_my_strcmp:
;incstack = 0
	callstack 28
	line	9
	
l3118:
	goto	l3128
	line	11
	
l3120:
	movf	((c:my_strcmp@str2))^00h,c,w
	movwf	fsr2l
	clrf	fsr2h
	movf	((c:my_strcmp@str1))^00h,c,w
	movwf	fsr1l
	clrf	fsr1h
	movf	postinc2,w
xorwf	postinc1,w
	btfsc	status,2
	goto	u2391
	goto	u2390

u2391:
	goto	l3126
u2390:
	line	13
	
l3122:
	clrf	((c:?_my_strcmp+1))^00h,c
	movlw	low(0)
	movwf	((c:?_my_strcmp))^00h,c
	goto	l576
	line	15
	
l3126:
	incf	((c:my_strcmp@str1))^00h,c
	line	16
	incf	((c:my_strcmp@str2))^00h,c
	line	9
	
l3128:
	movf	((c:my_strcmp@str1))^00h,c,w
	movwf	fsr2l
	clrf	fsr2h
	movf	indf2,w
	btfss	status,2
	goto	u2401
	goto	u2400
u2401:
	goto	l3120
u2400:
	line	18
	
l3130:
	clrf	((c:?_my_strcmp+1))^00h,c
	movlw	low(01h)
	movwf	((c:?_my_strcmp))^00h,c
	line	19
	
l576:
	return	;funcret
	callstack 0
GLOBAL	__end_of_my_strcmp
	__end_of_my_strcmp:
	signat	_my_strcmp,8314
	global	_disp_dashboard_info

;; *************** function _disp_dashboard_info *****************
;; Defined at:
;;		line 215 in file "dashboard_operations.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, fsr0l, fsr0h, fsr1l, fsr1h, fsr2l, fsr2h, status,2, status,0, tblptrl, tblptrh, tblptru, prodl, prodh, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5   BANK6   BANK7   BANK8   BANK9  BANK10  BANK11  BANK12  BANK13  BANK14
;;      Params:         0       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Locals:         0       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Totals:         0       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 4
;; This function calls:
;;		_disp_speed
;;		_display_time
;;		_get_gear_pos
;;		_lcd_putch
;;		_lcd_putstr
;; This function is called by:
;;		_main
;; This function uses a non-reentrant model
;;
psect	text20,class=CODE,space=0,reloc=2,group=0
	file	"dashboard_operations.c"
	line	215
global __ptext20
__ptext20:
psect	text20
	file	"dashboard_operations.c"
	line	215
	
_disp_dashboard_info:
;incstack = 0
	callstack 26
	line	217
	
l3792:
		movlw	low(STR_7)
	movwf	((c:lcd_putstr@str))^00h,c
	movlw	high(STR_7)
	movwf	((c:lcd_putstr@str+1))^00h,c

	movlw	low(0)
	movwf	((c:lcd_putstr@line))^00h,c
	movlw	low(02h)
	movwf	((c:lcd_putstr@pos))^00h,c
	call	_lcd_putstr	;wreg free
	line	218
		movlw	low(STR_8)
	movwf	((c:lcd_putstr@str))^00h,c
	movlw	high(STR_8)
	movwf	((c:lcd_putstr@str+1))^00h,c

	movlw	low(0)
	movwf	((c:lcd_putstr@line))^00h,c
	movlw	low(0Dh)
	movwf	((c:lcd_putstr@pos))^00h,c
	call	_lcd_putstr	;wreg free
	line	219
	
l3794:
	movlw	low(0)
	movwf	((c:lcd_putch@line))^00h,c
	movlw	low(0Ah)
	movwf	((c:lcd_putch@pos))^00h,c
	movlw	(047h)&0ffh
	
	call	_lcd_putch
	line	223
	
l3796:
	call	_display_time	;wreg free
	line	225
	
l3798:
	call	_disp_speed	;wreg free
	line	227
	
l3800:
	call	_get_gear_pos	;wreg free
	xorlw	04h
	btfss	status,2
	goto	u3321
	goto	u3320
u3321:
	goto	l3796
u3320:
	line	232
	
l132:
	return	;funcret
	callstack 0
GLOBAL	__end_of_disp_dashboard_info
	__end_of_disp_dashboard_info:
	signat	_disp_dashboard_info,89
	global	_get_gear_pos

;; *************** function _get_gear_pos *****************
;; Defined at:
;;		line 112 in file "dashboard_operations.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;  key             1   32[COMRAM] unsigned char 
;; Return value:  Size  Location     Type
;;                  1    wreg      unsigned char 
;; Registers used:
;;		wreg, fsr0l, fsr0h, fsr1l, fsr1h, fsr2l, fsr2h, status,2, status,0, tblptrl, tblptrh, tblptru, prodl, prodh, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5   BANK6   BANK7   BANK8   BANK9  BANK10  BANK11  BANK12  BANK13  BANK14
;;      Params:         0       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Locals:         1       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Temps:          2       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Totals:         3       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;Total ram usage:        3 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 3
;; This function calls:
;;		_lcd_putch
;;		_lcd_putstr
;;		_log_data
;;		_putch
;;		_puts
;;		_read_mat_kp
;; This function is called by:
;;		_disp_dashboard_info
;; This function uses a non-reentrant model
;;
psect	text21,class=CODE,space=0,reloc=2,group=0
	line	112
global __ptext21
__ptext21:
psect	text21
	file	"dashboard_operations.c"
	line	112
	
_get_gear_pos:
;incstack = 0
	callstack 26
	line	115
	
l3288:
	movlw	(01h)&0ffh
	
	call	_read_mat_kp
	movwf	((c:get_gear_pos@key))^00h,c
	line	117
	
l3290:
		movlw	4
	xorwf	((c:get_gear_pos@key))^00h,c,w
	btfss	status,2
	goto	u2621
	goto	u2620

u2621:
	goto	l3298
u2620:
	line	119
	
l3292:
	movf	((c:_toggle_disp_flag))^00h,c,w
	btfsc	status,2
	goto	u2631
	goto	u2630
u2631:
	movlw	1
	goto	u2640
u2630:
	movlw	0
u2640:
	movwf	((c:_toggle_disp_flag))^00h,c
	line	120
	
l3294:
	movlw	(04h)&0ffh
	goto	l105
	line	124
	
l3298:
	movf	((c:_collision_flag))^00h,c,w
	btfss	status,2
	goto	u2651
	goto	u2650
u2651:
	goto	l3338
u2650:
	line	126
	
l3300:
		decf	((c:get_gear_pos@key))^00h,c,w
	btfss	status,2
	goto	u2661
	goto	u2660

u2661:
	goto	l3312
u2660:
	
l3302:
		movlw	07h-0
	cpfslt	((c:get_gear_pos@idx))^00h,c
	goto	u2671
	goto	u2670

u2671:
	goto	l3312
u2670:
	line	128
	
l3304:
	incf	((c:get_gear_pos@idx))^00h,c
	line	129
	
l3306:
	movf	((c:get_gear_pos@idx))^00h,c,w
	addlw	low(_gear)
	movwf	fsr2l
	clrf	fsr2h
	movf	indf2,w
	movwf	((c:_gear_pos))^00h,c
	line	130
	
l3308:
	movlw	low(01h)
	movwf	((c:lcd_putch@line))^00h,c
	movlw	low(0Ah)
	movwf	((c:lcd_putch@pos))^00h,c
	movf	((c:get_gear_pos@idx))^00h,c,w
	addlw	low(_gear)
	movwf	fsr2l
	clrf	fsr2h
	movf	indf2,w
	
	call	_lcd_putch
	line	131
	
l3310:
	call	_log_data	;wreg free
	line	132
	goto	l3338
	line	133
	
l3312:
		movlw	2
	xorwf	((c:get_gear_pos@key))^00h,c,w
	btfss	status,2
	goto	u2681
	goto	u2680

u2681:
	goto	l3324
u2680:
	
l3314:
	movf	((c:get_gear_pos@idx))^00h,c,w
	btfsc	status,2
	goto	u2691
	goto	u2690
u2691:
	goto	l3324
u2690:
	line	135
	
l3316:
	decf	((c:get_gear_pos@idx))^00h,c
	line	136
	
l3318:
	movf	((c:get_gear_pos@idx))^00h,c,w
	addlw	low(_gear)
	movwf	fsr2l
	clrf	fsr2h
	movf	indf2,w
	movwf	((c:_gear_pos))^00h,c
	line	137
	
l3320:
	movlw	low(01h)
	movwf	((c:lcd_putch@line))^00h,c
	movlw	low(0Ah)
	movwf	((c:lcd_putch@pos))^00h,c
	movf	((c:get_gear_pos@idx))^00h,c,w
	addlw	low(_gear)
	movwf	fsr2l
	clrf	fsr2h
	movf	indf2,w
	
	call	_lcd_putch
	goto	l3310
	line	140
	
l3324:
		movlw	3
	xorwf	((c:get_gear_pos@key))^00h,c,w
	btfss	status,2
	goto	u2701
	goto	u2700

u2701:
	goto	l3338
u2700:
	line	142
	
l3326:
	movlw	low(043h)
	movwf	((c:_gear_pos))^00h,c
	line	143
	
l3328:
	call	_log_data	;wreg free
	line	144
	
l3330:
	movlw	low(01h)
	movwf	((c:_collision_flag))^00h,c
	line	146
	
l3332:
	clrf	((c:_speed+1))^00h,c
	movlw	low(0)
	movwf	((c:_speed))^00h,c
	line	147
	
l3334:
	clrf	((c:get_gear_pos@idx))^00h,c
	line	149
	
l3336:
		movlw	low(STR_4)
	movwf	((c:lcd_putstr@str))^00h,c
	movlw	high(STR_4)
	movwf	((c:lcd_putstr@str+1))^00h,c

	movlw	low(01h)
	movwf	((c:lcd_putstr@line))^00h,c
	movlw	low(0Dh)
	movwf	((c:lcd_putstr@pos))^00h,c
	call	_lcd_putstr	;wreg free
	line	152
	
l3338:
	movlw	low(01h)
	movwf	((c:lcd_putch@line))^00h,c
	movlw	low(0Ah)
	movwf	((c:lcd_putch@pos))^00h,c
	movf	((c:get_gear_pos@idx))^00h,c,w
	addlw	low(_gear)
	movwf	fsr2l
	clrf	fsr2h
	movf	indf2,w
	
	call	_lcd_putch
	line	158
	
l3340:
	movf	((c:get_gear_pos@delay))^00h,c,w
	movwf	(??_get_gear_pos+0)^00h,c
	movf	((c:get_gear_pos@delay+1))^00h,c,w
	movwf	1+(??_get_gear_pos+0)^00h,c
	infsnz	((c:get_gear_pos@delay))^00h,c
	incf	((c:get_gear_pos@delay+1))^00h,c
		movf	(??_get_gear_pos+0+1)^00h,c,w
	bnz	u2710
	movlw	11
	subwf	 (??_get_gear_pos+0)^00h,c,w
	btfss	status,0
	goto	u2711
	goto	u2710

u2711:
	goto	l3350
u2710:
	line	160
	
l3342:
		movlw	low(STR_5)
	movwf	((c:puts@s))^00h,c
	movlw	high(STR_5)
	movwf	((c:puts@s+1))^00h,c

	call	_puts	;wreg free
	line	161
	
l3344:
	movf	((c:get_gear_pos@idx))^00h,c,w
	addlw	low(_gear)
	movwf	fsr2l
	clrf	fsr2h
	movf	indf2,w
	
	call	_putch
	line	162
	
l3346:
		movlw	low(STR_6)
	movwf	((c:puts@s))^00h,c
	movlw	high(STR_6)
	movwf	((c:puts@s+1))^00h,c

	call	_puts	;wreg free
	line	164
	
l3348:
	clrf	((c:get_gear_pos@delay+1))^00h,c
	movlw	low(0)
	movwf	((c:get_gear_pos@delay))^00h,c
	line	167
	
l3350:
	movf	((c:get_gear_pos@idx))^00h,c,w
	line	168
	
l105:
	return	;funcret
	callstack 0
GLOBAL	__end_of_get_gear_pos
	__end_of_get_gear_pos:
	signat	_get_gear_pos,89
	global	_read_mat_kp

;; *************** function _read_mat_kp *****************
;; Defined at:
;;		line 46 in file "matrix_keypad.c"
;; Parameters:    Size  Location     Type
;;  trig            1    wreg     unsigned char 
;; Auto vars:     Size  Location     Type
;;  trig            1    0[COMRAM] unsigned char 
;; Return value:  Size  Location     Type
;;                  1    wreg      unsigned char 
;; Registers used:
;;		wreg, status,2, status,0, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5   BANK6   BANK7   BANK8   BANK9  BANK10  BANK11  BANK12  BANK13  BANK14
;;      Params:         0       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Locals:         1       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Totals:         1       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;Total ram usage:        1 bytes
;; Hardware stack levels used: 1
;; This function calls:
;;		_scan_keys
;; This function is called by:
;;		_get_gear_pos
;;		_set_time
;;		_view_logs
;;		_disp_menu
;;		_enter_password
;;		_change_password
;; This function uses a non-reentrant model
;;
psect	text22,class=CODE,space=0,reloc=2,group=0
	file	"matrix_keypad.c"
	line	46
global __ptext22
__ptext22:
psect	text22
	file	"matrix_keypad.c"
	line	46
	
_read_mat_kp:
;incstack = 0
	callstack 28
	movwf	((c:read_mat_kp@trig))^00h,c
	line	52
	
l2984:
	movf	((c:read_mat_kp@trig))^00h,c,w
	btfss	status,2
	goto	u2251
	goto	u2250
u2251:
	goto	l2992
u2250:
	line	54
	
l2986:
	call	_scan_keys	;wreg free
	goto	l383
	line	56
	
l2992:
		decf	((c:read_mat_kp@trig))^00h,c,w
	btfss	status,2
	goto	u2261
	goto	u2260

u2261:
	goto	l3010
u2260:
	line	58
	
l2994:
	call	_scan_keys	;wreg free
	movwf	((c:read_mat_kp@key))^00h,c
	line	59
	
l2996:
	movf	((c:read_mat_kp@key))^00h,c,w
	btfsc	status,2
	goto	u2271
	goto	u2270
u2271:
	goto	l3006
u2270:
	
l2998:
	movf	((c:read_mat_kp@flag))^00h,c,w
	btfss	status,2
	goto	u2281
	goto	u2280
u2281:
	goto	l3006
u2280:
	line	61
	
l3000:
	movlw	low(01h)
	movwf	((c:read_mat_kp@flag))^00h,c
	line	62
	movf	((c:read_mat_kp@key))^00h,c,w
	goto	l383
	line	64
	
l3006:
	movf	((c:read_mat_kp@key))^00h,c,w
	btfss	status,2
	goto	u2291
	goto	u2290
u2291:
	goto	l3010
u2290:
	line	66
	
l3008:
	clrf	((c:read_mat_kp@flag))^00h,c
	line	69
	
l3010:
	movlw	(0)&0ffh
	line	70
	
l383:
	return	;funcret
	callstack 0
GLOBAL	__end_of_read_mat_kp
	__end_of_read_mat_kp:
	signat	_read_mat_kp,4217
	global	_scan_keys

;; *************** function _scan_keys *****************
;; Defined at:
;;		line 10 in file "matrix_keypad.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      unsigned char 
;; Registers used:
;;		wreg
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5   BANK6   BANK7   BANK8   BANK9  BANK10  BANK11  BANK12  BANK13  BANK14
;;      Params:         0       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Locals:         0       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Totals:         0       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels used: 1
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_read_mat_kp
;; This function uses a non-reentrant model
;;
psect	text23,class=CODE,space=0,reloc=2,group=0
	line	10
global __ptext23
__ptext23:
psect	text23
	file	"matrix_keypad.c"
	line	10
	
_scan_keys:
;incstack = 0
	callstack 27
	line	12
	
l2854:
	bcf	((c:3969))^0f00h,c,5	;volatile
	bsf	((c:3969))^0f00h,c,6	;volatile
	bsf	((c:3969))^0f00h,c,7	;volatile
	line	13
	btfsc	((c:3969))^0f00h,c,1	;volatile
	goto	u1991
	goto	u1990
u1991:
	goto	l361
u1990:
	line	14
	
l2856:
	movlw	(01h)&0ffh
	goto	l362
	
l361:
	line	15
	btfsc	((c:3969))^0f00h,c,2	;volatile
	goto	u2001
	goto	u2000
u2001:
	goto	l363
u2000:
	line	16
	
l2860:
	movlw	(04h)&0ffh
	goto	l362
	
l363:
	line	17
	btfsc	((c:3969))^0f00h,c,3	;volatile
	goto	u2011
	goto	u2010
u2011:
	goto	l364
u2010:
	line	18
	
l2864:
	movlw	(07h)&0ffh
	goto	l362
	
l364:
	line	19
	btfsc	((c:3969))^0f00h,c,4	;volatile
	goto	u2021
	goto	u2020
u2021:
	goto	l365
u2020:
	line	20
	
l2868:
	movlw	(0Ah)&0ffh
	goto	l362
	
l365:
	line	22
	bcf	((c:3969))^0f00h,c,6	;volatile
	bsf	((c:3969))^0f00h,c,5	;volatile
	bsf	((c:3969))^0f00h,c,7	;volatile
	line	23
	btfsc	((c:3969))^0f00h,c,1	;volatile
	goto	u2031
	goto	u2030
u2031:
	goto	l366
u2030:
	line	24
	
l2872:
	movlw	(02h)&0ffh
	goto	l362
	
l366:
	line	25
	btfsc	((c:3969))^0f00h,c,2	;volatile
	goto	u2041
	goto	u2040
u2041:
	goto	l367
u2040:
	line	26
	
l2876:
	movlw	(05h)&0ffh
	goto	l362
	
l367:
	line	27
	btfsc	((c:3969))^0f00h,c,3	;volatile
	goto	u2051
	goto	u2050
u2051:
	goto	l368
u2050:
	line	28
	
l2880:
	movlw	(08h)&0ffh
	goto	l362
	
l368:
	line	29
	btfsc	((c:3969))^0f00h,c,4	;volatile
	goto	u2061
	goto	u2060
u2061:
	goto	l369
u2060:
	line	30
	
l2884:
	movlw	(0Bh)&0ffh
	goto	l362
	
l369:
	line	32
	bcf	((c:3969))^0f00h,c,7	;volatile
	bsf	((c:3969))^0f00h,c,5	;volatile
	bsf	((c:3969))^0f00h,c,6	;volatile
	line	33
	btfsc	((c:3969))^0f00h,c,1	;volatile
	goto	u2071
	goto	u2070
u2071:
	goto	l370
u2070:
	line	34
	
l2888:
	movlw	(03h)&0ffh
	goto	l362
	
l370:
	line	35
	btfsc	((c:3969))^0f00h,c,2	;volatile
	goto	u2081
	goto	u2080
u2081:
	goto	l371
u2080:
	line	36
	
l2892:
	movlw	(06h)&0ffh
	goto	l362
	
l371:
	line	37
	btfsc	((c:3969))^0f00h,c,3	;volatile
	goto	u2091
	goto	u2090
u2091:
	goto	l372
u2090:
	line	38
	
l2896:
	movlw	(09h)&0ffh
	goto	l362
	
l372:
	line	39
	btfsc	((c:3969))^0f00h,c,4	;volatile
	goto	u2101
	goto	u2100
u2101:
	goto	l2904
u2100:
	line	40
	
l2900:
	movlw	(0Ch)&0ffh
	goto	l362
	line	42
	
l2904:
	movlw	(0)&0ffh
	line	44
	
l362:
	return	;funcret
	callstack 0
GLOBAL	__end_of_scan_keys
	__end_of_scan_keys:
	signat	_scan_keys,89
	global	_log_data

;; *************** function _log_data *****************
;; Defined at:
;;		line 170 in file "dashboard_operations.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;  i               2   24[COMRAM] int 
;;  i               2   26[COMRAM] int 
;;  log_buf        11   13[COMRAM] unsigned char [11]
;;  k               2   28[COMRAM] int 
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, fsr1l, fsr1h, fsr2l, fsr2h, status,2, status,0, prodl, prodh, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5   BANK6   BANK7   BANK8   BANK9  BANK10  BANK11  BANK12  BANK13  BANK14
;;      Params:         0       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Locals:        17       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Temps:          1       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Totals:        18       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;Total ram usage:       18 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 2
;; This function calls:
;;		___lwdiv
;;		___lwmod
;;		_i2c_eeprom_write
;; This function is called by:
;;		_get_gear_pos
;; This function uses a non-reentrant model
;;
psect	text24,class=CODE,space=0,reloc=2,group=0
	file	"dashboard_operations.c"
	line	170
global __ptext24
__ptext24:
psect	text24
	file	"dashboard_operations.c"
	line	170
	
_log_data:
;incstack = 0
	callstack 26
	line	174
	
l3022:
	movf	((c:log_data@idx))^00h,c,w
	mullw	0Ah
	movff	prodl,(c:_curr_eeprom_addr)
	line	177
	
l3024:
	clrf	((c:log_data@k+1))^00h,c
	movlw	low(0)
	movwf	((c:log_data@k))^00h,c
	line	179
	
l3026:
	clrf	((c:log_data@i+1))^00h,c
	movlw	low(0)
	movwf	((c:log_data@i))^00h,c
	line	181
	
l3032:
		movlw	2
	xorwf	((c:log_data@i))^00h,c,w
iorwf	((c:log_data@i+1))^00h,c,w
	btfsc	status,2
	goto	u2311
	goto	u2310

u2311:
	goto	l3040
u2310:
	
l3034:
		movlw	5
	xorwf	((c:log_data@i))^00h,c,w
iorwf	((c:log_data@i+1))^00h,c,w
	btfsc	status,2
	goto	u2321
	goto	u2320

u2321:
	goto	l3040
u2320:
	line	183
	
l3036:
	movf	((c:log_data@i))^00h,c,w
	addlw	low(_time)
	movwf	fsr2l
	clrf	fsr2h
	movf	((c:log_data@k))^00h,c,w
	addlw	low(log_data@log_buf)
	movwf	fsr1l
	clrf	fsr1h
	movff	indf2,indf1
	
l3038:
	infsnz	((c:log_data@k))^00h,c
	incf	((c:log_data@k+1))^00h,c
	line	185
	
l3040:
	infsnz	((c:log_data@i))^00h,c
	incf	((c:log_data@i+1))^00h,c
	
l3042:
	btfsc	((c:log_data@i+1))^00h,c,7
	goto	u2331
	movf	((c:log_data@i+1))^00h,c,w
	bnz	u2330
	movlw	8
	subwf	 ((c:log_data@i))^00h,c,w
	btfss	status,0
	goto	u2331
	goto	u2330

u2331:
	goto	l3032
u2330:
	line	187
	
l3044:
	movf	((c:log_data@k))^00h,c,w
	addlw	low(log_data@log_buf)
	movwf	fsr2l
	clrf	fsr2h
	movff	(c:_gear_pos),indf2

	
l3046:
	infsnz	((c:log_data@k))^00h,c
	incf	((c:log_data@k+1))^00h,c
	line	188
	
l3048:
	movf	((c:log_data@k))^00h,c,w
	addlw	low(log_data@log_buf)
	movwf	fsr2l
	clrf	fsr2h
	movff	(c:_speed),(c:___lwdiv@dividend)
	movff	(c:_speed+1),(c:___lwdiv@dividend+1)
	clrf	((c:___lwdiv@divisor+1))^00h,c
	movlw	low(064h)
	movwf	((c:___lwdiv@divisor))^00h,c
	call	___lwdiv	;wreg free
	movf	(0+?___lwdiv)^00h,c,w
	addlw	low(030h)
	movwf	indf2,c

	
l3050:
	infsnz	((c:log_data@k))^00h,c
	incf	((c:log_data@k+1))^00h,c
	line	189
	
l3052:
	movf	((c:log_data@k))^00h,c,w
	addlw	low(log_data@log_buf)
	movwf	fsr2l
	clrf	fsr2h
	clrf	((c:___lwdiv@divisor+1))^00h,c
	movlw	low(0Ah)
	movwf	((c:___lwdiv@divisor))^00h,c
	movff	(c:_speed),(c:___lwdiv@dividend)
	movff	(c:_speed+1),(c:___lwdiv@dividend+1)
	call	___lwdiv	;wreg free
	movff	0+?___lwdiv,(c:___lwmod@dividend)
	movff	1+?___lwdiv,(c:___lwmod@dividend+1)
	clrf	((c:___lwmod@divisor+1))^00h,c
	movlw	low(0Ah)
	movwf	((c:___lwmod@divisor))^00h,c
	call	___lwmod	;wreg free
	movf	(0+?___lwmod)^00h,c,w
	addlw	low(030h)
	movwf	indf2,c

	
l3054:
	infsnz	((c:log_data@k))^00h,c
	incf	((c:log_data@k+1))^00h,c
	line	190
	
l3056:
	movf	((c:log_data@k))^00h,c,w
	addlw	low(log_data@log_buf)
	movwf	fsr2l
	clrf	fsr2h
	movff	(c:_speed),(c:___lwmod@dividend)
	movff	(c:_speed+1),(c:___lwmod@dividend+1)
	clrf	((c:___lwmod@divisor+1))^00h,c
	movlw	low(0Ah)
	movwf	((c:___lwmod@divisor))^00h,c
	call	___lwmod	;wreg free
	movf	(0+?___lwmod)^00h,c,w
	addlw	low(030h)
	movwf	indf2,c

	
l3058:
	infsnz	((c:log_data@k))^00h,c
	incf	((c:log_data@k+1))^00h,c
	line	192
	
l3060:
	movf	((c:log_data@k))^00h,c,w
	addlw	low(log_data@log_buf)
	movwf	fsr2l
	clrf	fsr2h
	clrf	indf2
	line	194
	
l3062:
	clrf	((c:log_data@i_125+1))^00h,c
	movlw	low(0)
	movwf	((c:log_data@i_125))^00h,c
	goto	l3070
	line	196
	
l3064:
	movf	((c:log_data@i_125))^00h,c,w
	addlw	low(log_data@log_buf)
	movwf	fsr2l
	clrf	fsr2h
	movf	indf2,w
	movwf	((c:i2c_eeprom_write@data))^00h,c
	movf	((c:_curr_eeprom_addr))^00h,c,w
	
	call	_i2c_eeprom_write
	line	197
	
l3066:
	movlw	low(01h)
	addwf	((c:_curr_eeprom_addr))^00h,c,w
	movwf	((c:___lwmod@dividend))^00h,c
	clrf	1+((c:___lwmod@dividend))^00h,c
	movlw	high(01h)
	addwfc	1+((c:___lwmod@dividend))^00h,c
	clrf	((c:___lwmod@divisor+1))^00h,c
	movlw	low(064h)
	movwf	((c:___lwmod@divisor))^00h,c
	call	___lwmod	;wreg free
	movf	(0+?___lwmod)^00h,c,w
	movwf	((c:_curr_eeprom_addr))^00h,c
	line	198
	
l3068:
	infsnz	((c:log_data@i_125))^00h,c
	incf	((c:log_data@i_125+1))^00h,c
	
l3070:
		movf	((c:log_data@k))^00h,c,w
	subwf	((c:log_data@i_125))^00h,c,w
	movf	((c:log_data@i_125+1))^00h,c,w
	xorlw	80h
	movwf	(??_log_data+0)^00h,c
	movf	((c:log_data@k+1))^00h,c,w
	xorlw	80h
	subwfb	(??_log_data+0)^00h,c,w
	btfss	status,0
	goto	u2341
	goto	u2340

u2341:
	goto	l3064
u2340:
	line	200
	
l3072:
	incf	((c:_log_count))^00h,c
	line	201
	incf	((c:log_data@idx))^00h,c
	line	203
	
l3074:
		movlw	0Bh-1
	cpfsgt	((c:log_data@idx))^00h,c
	goto	u2351
	goto	u2350

u2351:
	goto	l3078
u2350:
	line	205
	
l3076:
	clrf	((c:log_data@idx))^00h,c
	line	208
	
l3078:
		movlw	0Bh-1
	cpfsgt	((c:_log_count))^00h,c
	goto	u2361
	goto	u2360

u2361:
	goto	l127
u2360:
	line	210
	
l3080:
	movlw	low(0Ah)
	movwf	((c:_log_count))^00h,c
	line	212
	
l127:
	return	;funcret
	callstack 0
GLOBAL	__end_of_log_data
	__end_of_log_data:
	signat	_log_data,89
	global	_i2c_eeprom_write

;; *************** function _i2c_eeprom_write *****************
;; Defined at:
;;		line 3 in file "i2c_eeprom.c"
;; Parameters:    Size  Location     Type
;;  addr            1    wreg     unsigned char 
;;  data            1    2[COMRAM] unsigned char 
;; Auto vars:     Size  Location     Type
;;  addr            1    4[COMRAM] unsigned char 
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, status,2, status,0, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5   BANK6   BANK7   BANK8   BANK9  BANK10  BANK11  BANK12  BANK13  BANK14
;;      Params:         1       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Locals:         1       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Temps:          1       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Totals:         3       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;Total ram usage:        3 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 1
;; This function calls:
;;		_i2c_start
;;		_i2c_stop
;;		_i2c_write
;; This function is called by:
;;		_log_data
;; This function uses a non-reentrant model
;;
psect	text25,class=CODE,space=0,reloc=2,group=0
	file	"i2c_eeprom.c"
	line	3
global __ptext25
__ptext25:
psect	text25
	file	"i2c_eeprom.c"
	line	3
	
_i2c_eeprom_write:
;incstack = 0
	callstack 26
	movwf	((c:i2c_eeprom_write@addr))^00h,c
	line	5
	
l2808:
	call	_i2c_start	;wreg free
	line	6
	movlw	(0A0h)&0ffh
	
	call	_i2c_write
	line	7
	movf	((c:i2c_eeprom_write@addr))^00h,c,w
	
	call	_i2c_write
	line	8
	movf	((c:i2c_eeprom_write@data))^00h,c,w
	
	call	_i2c_write
	line	9
	call	_i2c_stop	;wreg free
	line	11
	
l2810:
	asmopt push
asmopt off
movlw	65
movwf	(??_i2c_eeprom_write+0)^00h,c
	movlw	238
u4037:
decfsz	wreg,f
	bra	u4037
	decfsz	(??_i2c_eeprom_write+0)^00h,c,f
	bra	u4037
	nop2
asmopt pop

	line	12
	
l250:
	return	;funcret
	callstack 0
GLOBAL	__end_of_i2c_eeprom_write
	__end_of_i2c_eeprom_write:
	signat	_i2c_eeprom_write,8313
	global	_lcd_putch

;; *************** function _lcd_putch *****************
;; Defined at:
;;		line 56 in file "lcd.c"
;; Parameters:    Size  Location     Type
;;  ch              1    wreg     unsigned char 
;;  line            1    2[COMRAM] unsigned char 
;;  pos             1    3[COMRAM] unsigned char 
;; Auto vars:     Size  Location     Type
;;  ch              1    4[COMRAM] unsigned char 
;;  addr            1    5[COMRAM] unsigned char 
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, status,2, status,0, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5   BANK6   BANK7   BANK8   BANK9  BANK10  BANK11  BANK12  BANK13  BANK14
;;      Params:         2       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Locals:         2       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Totals:         4       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;Total ram usage:        4 bytes
;; Hardware stack levels used: 1
;; This function calls:
;;		_lcd_write
;; This function is called by:
;;		_get_gear_pos
;;		_disp_dashboard_info
;;		_disp_menu
;;		_enter_password
;;		_change_password
;; This function uses a non-reentrant model
;;
psect	text26,class=CODE,space=0,reloc=2,group=0
	file	"lcd.c"
	line	56
global __ptext26
__ptext26:
psect	text26
	file	"lcd.c"
	line	56
	
_lcd_putch:
;incstack = 0
	callstack 28
	movwf	((c:lcd_putch@ch))^00h,c
	line	58
	
l3014:
	movf	((c:lcd_putch@pos))^00h,c,w
	addlw	low(080h)
	movwf	((c:lcd_putch@addr))^00h,c
	line	59
		decf	((c:lcd_putch@line))^00h,c,w
	btfss	status,2
	goto	u2301
	goto	u2300

u2301:
	goto	l3018
u2300:
	line	61
	
l3016:
	movf	((c:lcd_putch@pos))^00h,c,w
	addlw	low(0C0h)
	movwf	((c:lcd_putch@addr))^00h,c
	line	64
	
l3018:
	movlw	low(0)
	movwf	((c:lcd_write@type))^00h,c
	movf	((c:lcd_putch@addr))^00h,c,w
	
	call	_lcd_write
	line	65
	
l3020:
	movlw	low(01h)
	movwf	((c:lcd_write@type))^00h,c
	movf	((c:lcd_putch@ch))^00h,c,w
	
	call	_lcd_write
	line	66
	
l290:
	return	;funcret
	callstack 0
GLOBAL	__end_of_lcd_putch
	__end_of_lcd_putch:
	signat	_lcd_putch,12409
	global	_display_time

;; *************** function _display_time *****************
;; Defined at:
;;		line 17 in file "dashboard_operations.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, fsr0l, fsr0h, status,2, status,0, tblptrl, tblptrh, tblptru, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5   BANK6   BANK7   BANK8   BANK9  BANK10  BANK11  BANK12  BANK13  BANK14
;;      Params:         0       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Locals:         0       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Totals:         0       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 3
;; This function calls:
;;		_lcd_putstr
;;		_read_ds1307
;; This function is called by:
;;		_disp_dashboard_info
;; This function uses a non-reentrant model
;;
psect	text27,class=CODE,space=0,reloc=2,group=0
	file	"dashboard_operations.c"
	line	17
global __ptext27
__ptext27:
psect	text27
	file	"dashboard_operations.c"
	line	17
	
_display_time:
;incstack = 0
	callstack 26
	line	19
	
l3204:
	movlw	(02h)&0ffh
	
	call	_read_ds1307
	movwf	((c:_clock_reg))^00h,c
	line	20
	movlw	(01h)&0ffh
	
	call	_read_ds1307
	movwf	(0+((c:_clock_reg)+01h))^00h,c
	line	21
	movlw	(0)&0ffh
	
	call	_read_ds1307
	movwf	(0+((c:_clock_reg)+02h))^00h,c
	line	23
	
l3206:
	
	btfss	((c:_clock_reg))^00h,c,(6)&7
	goto	u2521
	goto	u2520
u2521:
	goto	l3210
u2520:
	line	25
	
l3208:
	swapf	((c:_clock_reg))^00h,c,w
	andlw	(0ffh shr 4) & 0ffh
	andlw	low(01h)
	addlw	low(030h)
	movwf	((c:_time))^00h,c
	line	26
	movf	((c:_clock_reg))^00h,c,w
	andlw	low(0Fh)
	addlw	low(030h)
	movwf	(0+((c:_time)+01h))^00h,c
	line	27
	goto	l3212
	line	30
	
l3210:
	swapf	((c:_clock_reg))^00h,c,w
	andlw	(0ffh shr 4) & 0ffh
	andlw	low(03h)
	addlw	low(030h)
	movwf	((c:_time))^00h,c
	line	31
	movf	((c:_clock_reg))^00h,c,w
	andlw	low(0Fh)
	addlw	low(030h)
	movwf	(0+((c:_time)+01h))^00h,c
	line	33
	
l3212:
	movlw	low(03Ah)
	movwf	(0+((c:_time)+02h))^00h,c
	line	34
	
l3214:
	swapf	(0+((c:_clock_reg)+01h))^00h,c,w
	andlw	(0ffh shr 4) & 0ffh
	andlw	low(0Fh)
	addlw	low(030h)
	movwf	(0+((c:_time)+03h))^00h,c
	line	35
	
l3216:
	movf	(0+((c:_clock_reg)+01h))^00h,c,w
	andlw	low(0Fh)
	addlw	low(030h)
	movwf	(0+((c:_time)+04h))^00h,c
	line	36
	
l3218:
	movlw	low(03Ah)
	movwf	(0+((c:_time)+05h))^00h,c
	line	37
	swapf	(0+((c:_clock_reg)+02h))^00h,c,w
	andlw	(0ffh shr 4) & 0ffh
	andlw	low(0Fh)
	addlw	low(030h)
	movwf	(0+((c:_time)+06h))^00h,c
	line	38
	movf	(0+((c:_clock_reg)+02h))^00h,c,w
	andlw	low(0Fh)
	addlw	low(030h)
	movwf	(0+((c:_time)+07h))^00h,c
	line	39
	
l3220:
	clrf	(0+((c:_time)+08h))^00h,c
	line	41
	
l3222:
		movlw	low(_time)
	movwf	((c:lcd_putstr@str))^00h,c
	clrf	((c:lcd_putstr@str+1))^00h,c

	movlw	low(01h)
	movwf	((c:lcd_putstr@line))^00h,c
	movlw	low(0)
	movwf	((c:lcd_putstr@pos))^00h,c
	call	_lcd_putstr	;wreg free
	line	42
	
l80:
	return	;funcret
	callstack 0
GLOBAL	__end_of_display_time
	__end_of_display_time:
	signat	_display_time,89
	global	_read_ds1307

;; *************** function _read_ds1307 *****************
;; Defined at:
;;		line 45 in file "ds1307.c"
;; Parameters:    Size  Location     Type
;;  address         1    wreg     unsigned char 
;; Auto vars:     Size  Location     Type
;;  address         1    3[COMRAM] unsigned char 
;;  data            1    4[COMRAM] unsigned char 
;; Return value:  Size  Location     Type
;;                  1    wreg      unsigned char 
;; Registers used:
;;		wreg, status,2, status,0, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5   BANK6   BANK7   BANK8   BANK9  BANK10  BANK11  BANK12  BANK13  BANK14
;;      Params:         0       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Locals:         2       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Totals:         2       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;Total ram usage:        2 bytes
;; Hardware stack levels used: 1
;; This function calls:
;;		_i2c_read
;;		_i2c_repeated_start
;;		_i2c_start
;;		_i2c_stop
;;		_i2c_write
;; This function is called by:
;;		_display_time
;;		_init_ds1307
;; This function uses a non-reentrant model
;;
psect	text28,class=CODE,space=0,reloc=2,group=0
	file	"ds1307.c"
	line	45
global __ptext28
__ptext28:
psect	text28
	file	"ds1307.c"
	line	45
	
_read_ds1307:
;incstack = 0
	callstack 28
	movwf	((c:read_ds1307@address))^00h,c
	line	49
	
l2956:
	call	_i2c_start	;wreg free
	line	51
	movlw	(0D0h)&0ffh
	
	call	_i2c_write
	line	52
	movf	((c:read_ds1307@address))^00h,c,w
	
	call	_i2c_write
	line	54
	call	_i2c_repeated_start	;wreg free
	line	55
	movlw	(0D1h)&0ffh
	
	call	_i2c_write
	line	57
	movlw	(0)&0ffh
	
	call	_i2c_read
	movwf	((c:read_ds1307@data))^00h,c
	line	59
	call	_i2c_stop	;wreg free
	line	61
	
l2958:
	movf	((c:read_ds1307@data))^00h,c,w
	line	62
	
l157:
	return	;funcret
	callstack 0
GLOBAL	__end_of_read_ds1307
	__end_of_read_ds1307:
	signat	_read_ds1307,4217
	global	_i2c_write

;; *************** function _i2c_write *****************
;; Defined at:
;;		line 55 in file "i2c.c"
;; Parameters:    Size  Location     Type
;;  data            1    wreg     unsigned char 
;; Auto vars:     Size  Location     Type
;;  data            1    1[COMRAM] unsigned char 
;; Return value:  Size  Location     Type
;;                  1    wreg      unsigned char 
;; Registers used:
;;		wreg, status,2, status,0, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5   BANK6   BANK7   BANK8   BANK9  BANK10  BANK11  BANK12  BANK13  BANK14
;;      Params:         0       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Locals:         1       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Totals:         1       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;Total ram usage:        1 bytes
;; Hardware stack levels used: 1
;; This function calls:
;;		_i2c_wait
;; This function is called by:
;;		_write_ds1307
;;		_read_ds1307
;;		_i2c_eeprom_write
;;		_i2c_eeprom_page_read
;;		_i2c_eeprom_page_write
;;		_i2c_eeprom_read
;; This function uses a non-reentrant model
;;
psect	text29,class=CODE,space=0,reloc=2,group=0
	file	"i2c.c"
	line	55
global __ptext29
__ptext29:
psect	text29
	file	"i2c.c"
	line	55
	
_i2c_write:
;incstack = 0
	callstack 26
	movwf	((c:i2c_write@data))^00h,c
	line	57
	
l2792:
	call	_i2c_wait	;wreg free
	line	59
	
l2794:
	bcf	c:(31987/8),(31987)&7	;volatile
	line	60
	
l2796:
	movff	(c:i2c_write@data),(c:4041)	;volatile
	line	62
	
l223:
	btfss	c:(31987/8),(31987)&7	;volatile
	goto	u1891
	goto	u1890
u1891:
	goto	l223
u1890:
	
l225:
	line	63
	bcf	c:(31987/8),(31987)&7	;volatile
	line	65
;	Return value of _i2c_write is never used
	line	66
	
l226:
	return	;funcret
	callstack 0
GLOBAL	__end_of_i2c_write
	__end_of_i2c_write:
	signat	_i2c_write,4217
	global	_i2c_stop

;; *************** function _i2c_stop *****************
;; Defined at:
;;		line 45 in file "i2c.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, status,2, status,0, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5   BANK6   BANK7   BANK8   BANK9  BANK10  BANK11  BANK12  BANK13  BANK14
;;      Params:         0       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Locals:         0       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Totals:         0       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels used: 1
;; This function calls:
;;		_i2c_wait
;; This function is called by:
;;		_write_ds1307
;;		_read_ds1307
;;		_i2c_eeprom_write
;;		_i2c_eeprom_page_read
;;		_i2c_eeprom_page_write
;;		_i2c_eeprom_read
;; This function uses a non-reentrant model
;;
psect	text30,class=CODE,space=0,reloc=2,group=0
	line	45
global __ptext30
__ptext30:
psect	text30
	file	"i2c.c"
	line	45
	
_i2c_stop:
;incstack = 0
	callstack 26
	line	47
	
l2798:
	call	_i2c_wait	;wreg free
	line	49
	
l2800:
	bcf	c:(31987/8),(31987)&7	;volatile
	line	50
	
l2802:
	bsf	c:(32298/8),(32298)&7	;volatile
	line	52
	
l217:
	btfsc	c:(32298/8),(32298)&7	;volatile
	goto	u1901
	goto	u1900
u1901:
	goto	l217
u1900:
	line	53
	
l220:
	return	;funcret
	callstack 0
GLOBAL	__end_of_i2c_stop
	__end_of_i2c_stop:
	signat	_i2c_stop,89
	global	_i2c_start

;; *************** function _i2c_start *****************
;; Defined at:
;;		line 25 in file "i2c.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, status,2, status,0, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5   BANK6   BANK7   BANK8   BANK9  BANK10  BANK11  BANK12  BANK13  BANK14
;;      Params:         0       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Locals:         0       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Totals:         0       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels used: 1
;; This function calls:
;;		_i2c_wait
;; This function is called by:
;;		_write_ds1307
;;		_read_ds1307
;;		_i2c_eeprom_write
;;		_i2c_eeprom_page_read
;;		_i2c_eeprom_page_write
;;		_i2c_eeprom_read
;; This function uses a non-reentrant model
;;
psect	text31,class=CODE,space=0,reloc=2,group=0
	line	25
global __ptext31
__ptext31:
psect	text31
	file	"i2c.c"
	line	25
	
_i2c_start:
;incstack = 0
	callstack 26
	line	27
	
l2786:
	call	_i2c_wait	;wreg free
	line	29
	
l2788:
	bcf	c:(31987/8),(31987)&7	;volatile
	line	30
	
l2790:
	bsf	c:(32296/8),(32296)&7	;volatile
	line	32
	
l205:
	btfsc	c:(32296/8),(32296)&7	;volatile
	goto	u1881
	goto	u1880
u1881:
	goto	l205
u1880:
	line	33
	
l208:
	return	;funcret
	callstack 0
GLOBAL	__end_of_i2c_start
	__end_of_i2c_start:
	signat	_i2c_start,89
	global	_i2c_repeated_start

;; *************** function _i2c_repeated_start *****************
;; Defined at:
;;		line 35 in file "i2c.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, status,2, status,0, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5   BANK6   BANK7   BANK8   BANK9  BANK10  BANK11  BANK12  BANK13  BANK14
;;      Params:         0       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Locals:         0       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Totals:         0       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels used: 1
;; This function calls:
;;		_i2c_wait
;; This function is called by:
;;		_read_ds1307
;;		_i2c_eeprom_page_read
;;		_i2c_eeprom_read
;; This function uses a non-reentrant model
;;
psect	text32,class=CODE,space=0,reloc=2,group=0
	line	35
global __ptext32
__ptext32:
psect	text32
	file	"i2c.c"
	line	35
	
_i2c_repeated_start:
;incstack = 0
	callstack 27
	line	37
	
l2812:
	call	_i2c_wait	;wreg free
	line	39
	
l2814:
	bcf	c:(31987/8),(31987)&7	;volatile
	line	40
	
l2816:
	bsf	c:(32297/8),(32297)&7	;volatile
	line	42
	
l211:
	btfsc	c:(32297/8),(32297)&7	;volatile
	goto	u1921
	goto	u1920
u1921:
	goto	l211
u1920:
	line	43
	
l214:
	return	;funcret
	callstack 0
GLOBAL	__end_of_i2c_repeated_start
	__end_of_i2c_repeated_start:
	signat	_i2c_repeated_start,89
	global	_i2c_read

;; *************** function _i2c_read *****************
;; Defined at:
;;		line 68 in file "i2c.c"
;; Parameters:    Size  Location     Type
;;  ack             1    wreg     unsigned char 
;; Auto vars:     Size  Location     Type
;;  ack             1    1[COMRAM] unsigned char 
;;  data            1    2[COMRAM] unsigned char 
;; Return value:  Size  Location     Type
;;                  1    wreg      unsigned char 
;; Registers used:
;;		wreg, status,2, status,0, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5   BANK6   BANK7   BANK8   BANK9  BANK10  BANK11  BANK12  BANK13  BANK14
;;      Params:         0       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Locals:         2       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Totals:         2       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;Total ram usage:        2 bytes
;; Hardware stack levels used: 1
;; This function calls:
;;		_i2c_wait
;; This function is called by:
;;		_read_ds1307
;;		_i2c_eeprom_page_read
;;		_i2c_eeprom_read
;; This function uses a non-reentrant model
;;
psect	text33,class=CODE,space=0,reloc=2,group=0
	line	68
global __ptext33
__ptext33:
psect	text33
	file	"i2c.c"
	line	68
	
_i2c_read:
;incstack = 0
	callstack 27
	movwf	((c:i2c_read@ack))^00h,c
	line	72
	
l2818:
	call	_i2c_wait	;wreg free
	line	74
	
l2820:
	bcf	c:(31987/8),(31987)&7	;volatile
	line	75
	
l2822:
	bsf	c:(32299/8),(32299)&7	;volatile
	line	77
	
l229:
	btfss	c:(31987/8),(31987)&7	;volatile
	goto	u1931
	goto	u1930
u1931:
	goto	l229
u1930:
	
l231:
	line	78
	bcf	c:(31987/8),(31987)&7	;volatile
	line	80
	movff	(c:4041),(c:i2c_read@data)	;volatile
	line	82
	
l2824:
	call	_i2c_wait	;wreg free
	line	84
	
l2826:
	movf	((c:i2c_read@ack))^00h,c,w
	btfsc	status,2
	goto	u1941
	goto	u1940
u1941:
	bsf	c:(32301/8),(32301)&7	;volatile
	goto	u1955
u1940:
	bcf	c:(32301/8),(32301)&7	;volatile
u1955:
	line	85
	
l2828:
	bsf	c:(32300/8),(32300)&7	;volatile
	line	87
	
l232:
	btfsc	c:(32300/8),(32300)&7	;volatile
	goto	u1961
	goto	u1960
u1961:
	goto	l232
u1960:
	line	89
	
l2830:
	movf	((c:i2c_read@data))^00h,c,w
	line	90
	
l235:
	return	;funcret
	callstack 0
GLOBAL	__end_of_i2c_read
	__end_of_i2c_read:
	signat	_i2c_read,4217
	global	_i2c_wait

;; *************** function _i2c_wait *****************
;; Defined at:
;;		line 3 in file "i2c.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, status,2, status,0
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5   BANK6   BANK7   BANK8   BANK9  BANK10  BANK11  BANK12  BANK13  BANK14
;;      Params:         0       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Locals:         0       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Temps:          1       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Totals:         1       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;Total ram usage:        1 bytes
;; Hardware stack levels used: 1
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_i2c_start
;;		_i2c_repeated_start
;;		_i2c_stop
;;		_i2c_write
;;		_i2c_read
;; This function uses a non-reentrant model
;;
psect	text34,class=CODE,space=0,reloc=2,group=0
	line	3
global __ptext34
__ptext34:
psect	text34
	file	"i2c.c"
	line	3
	
_i2c_wait:
;incstack = 0
	callstack 25
	line	5
	
l2780:
	
l2782:
	movff	(c:4037),??_i2c_wait+0	;volatile
	movlw	01Fh
	andwf	(??_i2c_wait+0)^00h,c
	btfss	status,2
	goto	u1861
	goto	u1860
u1861:
	goto	l2782
u1860:
	
l2784:
	btfsc	c:(32314/8),(32314)&7	;volatile
	goto	u1871
	goto	u1870
u1871:
	goto	l2782
u1870:
	line	6
	
l199:
	return	;funcret
	callstack 0
GLOBAL	__end_of_i2c_wait
	__end_of_i2c_wait:
	signat	_i2c_wait,89
	global	_disp_speed

;; *************** function _disp_speed *****************
;; Defined at:
;;		line 44 in file "dashboard_operations.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;  i               1   53[COMRAM] unsigned char 
;;  sum             4   43[COMRAM] unsigned long 
;;  adc_val         2   41[COMRAM] unsigned short 
;;  speed_str      12   29[COMRAM] unsigned char [12]
;;  temp            2   54[COMRAM] unsigned int 
;;  n               2   51[COMRAM] unsigned int 
;;  digits          2   49[COMRAM] int 
;;  idx             2   47[COMRAM] int 
;; Return value:  Size  Location     Type
;;                  2   82[None  ] unsigned short 
;; Registers used:
;;		wreg, fsr0l, fsr0h, fsr1l, fsr1h, fsr2l, fsr2h, status,2, status,0, tblptrl, tblptrh, tblptru, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5   BANK6   BANK7   BANK8   BANK9  BANK10  BANK11  BANK12  BANK13  BANK14
;;      Params:         0       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Locals:        27       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Temps:          4       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Totals:        31       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;Total ram usage:       31 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 2
;; This function calls:
;;		___lldiv
;;		___lmul
;;		___lwdiv
;;		___lwmod
;;		_lcd_putstr
;;		_puts
;;		_read_adc
;; This function is called by:
;;		_disp_dashboard_info
;; This function uses a non-reentrant model
;;
psect	text35,class=CODE,space=0,reloc=2,group=0
	file	"dashboard_operations.c"
	line	44
global __ptext35
__ptext35:
psect	text35
	file	"dashboard_operations.c"
	line	44
	
_disp_speed:
;incstack = 0
	callstack 27
	line	46
	
l3224:
	movf	((c:_collision_flag))^00h,c,w
	btfsc	status,2
	goto	u2531
	goto	u2530
u2531:
	goto	l3228
u2530:
	line	48
	
l3226:
	clrf	((c:_speed+1))^00h,c
	movlw	low(0)
	movwf	((c:_speed))^00h,c
	line	49
	goto	l3246
	line	52
	
l3228:
	movlw	low(0)
	movwf	((c:disp_speed@sum))^00h,c
	movlw	high(0)
	movwf	((c:disp_speed@sum+1))^00h,c
	movlw	low highword(0)
	movwf	((c:disp_speed@sum+2))^00h,c
	movlw	high highword(0)
	movwf	((c:disp_speed@sum+3))^00h,c
	line	55
	
l3230:
	clrf	((c:disp_speed@i))^00h,c
	line	57
	
l3236:
	movlw	(04h)&0ffh
	
	call	_read_adc
	movf	(0+?_read_adc)^00h,c,w
	addwf	((c:disp_speed@sum))^00h,c
	movf	(1+?_read_adc)^00h,c,w
	addwfc	((c:disp_speed@sum+1))^00h,c
	movlw	0
	addwfc	((c:disp_speed@sum+2))^00h,c
	movlw	0
	addwfc	((c:disp_speed@sum+3))^00h,c

	line	58
	
l3238:
	incf	((c:disp_speed@i))^00h,c
	
l3240:
		movlw	010h-1
	cpfsgt	((c:disp_speed@i))^00h,c
	goto	u2541
	goto	u2540

u2541:
	goto	l3236
u2540:
	line	60
	
l3242:
	movff	(c:disp_speed@sum),??_disp_speed+0
	movff	(c:disp_speed@sum+1),??_disp_speed+0+1
	movff	(c:disp_speed@sum+2),??_disp_speed+0+2
	movff	(c:disp_speed@sum+3),??_disp_speed+0+3
	movlw	04h+1
	goto	u2550
u2555:
	bcf	status,0
	rrcf	(??_disp_speed+0+3)^00h,c
	rrcf	(??_disp_speed+0+2)^00h,c
	rrcf	(??_disp_speed+0+1)^00h,c
	rrcf	(??_disp_speed+0)^00h,c
u2550:
	decfsz	wreg
	goto	u2555
	movff	??_disp_speed+0,(c:disp_speed@adc_val)
	movff	??_disp_speed+0+1,(c:disp_speed@adc_val+1)
	line	62
	
l3244:
	movff	(c:disp_speed@adc_val),(c:___lmul@multiplier)
	movff	(c:disp_speed@adc_val+1),(c:___lmul@multiplier+1)
	clrf	((c:___lmul@multiplier+2))^00h,c
	clrf	((c:___lmul@multiplier+3))^00h,c
	movlw	low(0FAh)
	movwf	((c:___lmul@multiplicand))^00h,c
	movlw	high(0FAh)
	movwf	((c:___lmul@multiplicand+1))^00h,c
	movlw	low highword(0FAh)
	movwf	((c:___lmul@multiplicand+2))^00h,c
	movlw	high highword(0FAh)
	movwf	((c:___lmul@multiplicand+3))^00h,c
	call	___lmul	;wreg free
	movff	0+?___lmul,(c:___lldiv@dividend)
	movff	1+?___lmul,(c:___lldiv@dividend+1)
	movff	2+?___lmul,(c:___lldiv@dividend+2)
	movff	3+?___lmul,(c:___lldiv@dividend+3)
	
	movlw	low(03FFh)
	movwf	((c:___lldiv@divisor))^00h,c
	movlw	high(03FFh)
	movwf	((c:___lldiv@divisor+1))^00h,c
	movlw	low highword(03FFh)
	movwf	((c:___lldiv@divisor+2))^00h,c
	movlw	high highword(03FFh)
	movwf	((c:___lldiv@divisor+3))^00h,c
	call	___lldiv	;wreg free
	movff	0+?___lldiv,(c:_speed)
	movff	1+?___lldiv,(c:_speed+1)
	line	66
	
l3246:
	lfsr	2,(disp_speed@F12488)
	lfsr	1,(disp_speed@speed_str)
	movlw	12-1
u2561:
	movff	plusw2,plusw1
	decf	wreg
	bc	u2561

	line	67
	
l3248:
	movff	(c:_speed),(c:disp_speed@temp)
	movff	(c:_speed+1),(c:disp_speed@temp+1)
	line	68
	
l3250:
	clrf	((c:disp_speed@digits+1))^00h,c
	movlw	low(0)
	movwf	((c:disp_speed@digits))^00h,c
	line	69
	
l3252:
	movff	(c:disp_speed@temp),(c:disp_speed@n)
	movff	(c:disp_speed@temp+1),(c:disp_speed@n+1)
	line	73
	
l3254:
	infsnz	((c:disp_speed@digits))^00h,c
	incf	((c:disp_speed@digits+1))^00h,c
	line	74
	
l3256:
	movff	(c:disp_speed@n),(c:___lwdiv@dividend)
	movff	(c:disp_speed@n+1),(c:___lwdiv@dividend+1)
	clrf	((c:___lwdiv@divisor+1))^00h,c
	movlw	low(0Ah)
	movwf	((c:___lwdiv@divisor))^00h,c
	call	___lwdiv	;wreg free
	movff	0+?___lwdiv,(c:disp_speed@n)
	movff	1+?___lwdiv,(c:disp_speed@n+1)
	line	75
	
l3258:
	movf	((c:disp_speed@n))^00h,c,w
iorwf	((c:disp_speed@n+1))^00h,c,w
	btfss	status,2
	goto	u2571
	goto	u2570

u2571:
	goto	l3254
u2570:
	line	77
	
l3260:
	movlw	low(07h)
	addwf	((c:disp_speed@digits))^00h,c,w
	movwf	((c:disp_speed@idx))^00h,c
	movlw	high(07h)
	addwfc	((c:disp_speed@digits+1))^00h,c,w
	movwf	1+((c:disp_speed@idx))^00h,c
	line	81
	
l3262:
	movf	((c:disp_speed@idx))^00h,c,w
	addlw	low(disp_speed@speed_str)
	movwf	fsr2l
	clrf	fsr2h
	movff	(c:disp_speed@temp),(c:___lwmod@dividend)
	movff	(c:disp_speed@temp+1),(c:___lwmod@dividend+1)
	clrf	((c:___lwmod@divisor+1))^00h,c
	movlw	low(0Ah)
	movwf	((c:___lwmod@divisor))^00h,c
	call	___lwmod	;wreg free
	movf	(0+?___lwmod)^00h,c,w
	addlw	low(030h)
	movwf	indf2,c

	
l3264:
	decf	((c:disp_speed@idx))^00h,c
	btfss	status,0
	decf	((c:disp_speed@idx+1))^00h,c
	line	82
	
l3266:
	movff	(c:disp_speed@temp),(c:___lwdiv@dividend)
	movff	(c:disp_speed@temp+1),(c:___lwdiv@dividend+1)
	clrf	((c:___lwdiv@divisor+1))^00h,c
	movlw	low(0Ah)
	movwf	((c:___lwdiv@divisor))^00h,c
	call	___lwdiv	;wreg free
	movff	0+?___lwdiv,(c:disp_speed@temp)
	movff	1+?___lwdiv,(c:disp_speed@temp+1)
	line	83
	
l3268:
	movf	((c:disp_speed@temp))^00h,c,w
iorwf	((c:disp_speed@temp+1))^00h,c,w
	btfss	status,2
	goto	u2581
	goto	u2580

u2581:
	goto	l3262
u2580:
	line	85
	
l3270:
	movff	(c:disp_speed@digits),??_disp_speed+0
	movlw	08h
	addwf	(??_disp_speed+0)^00h,c
	movf	(??_disp_speed+0)^00h,c,w
	addlw	low(disp_speed@speed_str)
	movwf	fsr2l
	clrf	fsr2h
	clrf	indf2
	line	88
	
l3272:
		movf	((c:_speed+1))^00h,c,w
	bnz	u2591
	movlw	9
	subwf	 ((c:_speed))^00h,c,w
	btfsc	status,0
	goto	u2591
	goto	u2590

u2591:
	goto	l3276
u2590:
	line	90
	
l3274:
		movlw	low(STR_1)
	movwf	((c:lcd_putstr@str))^00h,c
	movlw	high(STR_1)
	movwf	((c:lcd_putstr@str+1))^00h,c

	movlw	low(01h)
	movwf	((c:lcd_putstr@line))^00h,c
	movlw	low(0Eh)
	movwf	((c:lcd_putstr@pos))^00h,c
	call	_lcd_putstr	;wreg free
	line	91
	goto	l94
	line	92
	
l3276:
		movf	((c:_speed+1))^00h,c,w
	bnz	u2601
	movlw	99
	subwf	 ((c:_speed))^00h,c,w
	btfsc	status,0
	goto	u2601
	goto	u2600

u2601:
	goto	l94
u2600:
	line	94
	
l3278:
		movlw	low(STR_2)
	movwf	((c:lcd_putstr@str))^00h,c
	movlw	high(STR_2)
	movwf	((c:lcd_putstr@str+1))^00h,c

	movlw	low(01h)
	movwf	((c:lcd_putstr@line))^00h,c
	movlw	low(0Fh)
	movwf	((c:lcd_putstr@pos))^00h,c
	call	_lcd_putstr	;wreg free
	line	95
	
l94:
	line	97
		movlw	low(disp_speed@speed_str+08h)
	movwf	((c:lcd_putstr@str))^00h,c
	clrf	((c:lcd_putstr@str+1))^00h,c

	movlw	low(01h)
	movwf	((c:lcd_putstr@line))^00h,c
	movlw	low(0Dh)
	movwf	((c:lcd_putstr@pos))^00h,c
	call	_lcd_putstr	;wreg free
	line	102
	
l3280:
	movf	((c:disp_speed@delay))^00h,c,w
	movwf	(??_disp_speed+0)^00h,c
	movf	((c:disp_speed@delay+1))^00h,c,w
	movwf	1+(??_disp_speed+0)^00h,c
	infsnz	((c:disp_speed@delay))^00h,c
	incf	((c:disp_speed@delay+1))^00h,c
		movf	(??_disp_speed+0+1)^00h,c,w
	bnz	u2610
	movlw	11
	subwf	 (??_disp_speed+0)^00h,c,w
	btfss	status,0
	goto	u2611
	goto	u2610

u2611:
	goto	l99
u2610:
	line	104
	
l3282:
		movlw	low(disp_speed@speed_str)
	movwf	((c:puts@s))^00h,c
	clrf	((c:puts@s+1))^00h,c

	call	_puts	;wreg free
	line	105
		movlw	low(STR_3)
	movwf	((c:puts@s))^00h,c
	movlw	high(STR_3)
	movwf	((c:puts@s+1))^00h,c

	call	_puts	;wreg free
	line	106
	
l3284:
	clrf	((c:disp_speed@delay+1))^00h,c
	movlw	low(0)
	movwf	((c:disp_speed@delay))^00h,c
	line	110
	
l99:
	return	;funcret
	callstack 0
GLOBAL	__end_of_disp_speed
	__end_of_disp_speed:
	signat	_disp_speed,90
	global	_read_adc

;; *************** function _read_adc *****************
;; Defined at:
;;		line 41 in file "adc.c"
;; Parameters:    Size  Location     Type
;;  channel         1    wreg     unsigned char 
;; Auto vars:     Size  Location     Type
;;  channel         1    6[COMRAM] unsigned char 
;;  reg_val         2    4[COMRAM] unsigned short 
;; Return value:  Size  Location     Type
;;                  2    0[COMRAM] unsigned short 
;; Registers used:
;;		wreg, status,2, status,0
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5   BANK6   BANK7   BANK8   BANK9  BANK10  BANK11  BANK12  BANK13  BANK14
;;      Params:         2       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Locals:         3       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Temps:          2       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Totals:         7       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;Total ram usage:        7 bytes
;; Hardware stack levels used: 1
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_disp_speed
;; This function uses a non-reentrant model
;;
psect	text36,class=CODE,space=0,reloc=2,group=0
	file	"adc.c"
	line	41
global __ptext36
__ptext36:
psect	text36
	file	"adc.c"
	line	41
	
_read_adc:
;incstack = 0
	callstack 28
	movwf	((c:read_adc@channel))^00h,c
	line	46
	
l2946:
	movff	(c:read_adc@channel),??_read_adc+0
	bcf	status,0
	rlcf	(??_read_adc+0)^00h,c
	bcf	status,0
	rlcf	(??_read_adc+0)^00h,c

	movf	((c:4034))^0f00h,c,w	;volatile
	andlw	low(0C3h)
	iorwf	(??_read_adc+0)^00h,c,w
	movwf	((c:4034))^0f00h,c	;volatile
	line	49
	
l2948:
	bsf	c:(32273/8),(32273)&7	;volatile
	line	50
	
l36:
	btfsc	c:(32273/8),(32273)&7	;volatile
	goto	u2171
	goto	u2170
u2171:
	goto	l36
u2170:
	line	51
	
l2950:
	movf	((c:4035))^0f00h,c,w	;volatile
	movff	(c:4036),??_read_adc+0	;volatile
	clrf	(??_read_adc+0+1)^00h,c
	movff	??_read_adc+0,??_read_adc+0+1
	clrf	(??_read_adc+0)^00h,c
	iorwf	(??_read_adc+0)^00h,c,w
	movwf	((c:read_adc@reg_val))^00h,c
	movf	(??_read_adc+0+1)^00h,c,w
	movwf	1+((c:read_adc@reg_val))^00h,c
	line	53
	
l2952:
	movff	(c:read_adc@reg_val),(c:?_read_adc)
	movff	(c:read_adc@reg_val+1),(c:?_read_adc+1)
	line	54
	
l39:
	return	;funcret
	callstack 0
GLOBAL	__end_of_read_adc
	__end_of_read_adc:
	signat	_read_adc,4218
	global	_puts

;; *************** function _puts *****************
;; Defined at:
;;		line 55 in file "uart.c"
;; Parameters:    Size  Location     Type
;;  s               2    1[COMRAM] PTR const unsigned char 
;;		 -> STR_27(31), STR_26(18), STR_25(3), download_logs@buf(17), 
;;		 -> STR_24(19), STR_22(10), STR_19(10), STR_6(3), 
;;		 -> STR_5(8), STR_3(3), disp_speed@speed_str(12), 
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  2    1[COMRAM] int 
;; Registers used:
;;		wreg, fsr0l, fsr0h, status,2, status,0, tblptrl, tblptrh, tblptru, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5   BANK6   BANK7   BANK8   BANK9  BANK10  BANK11  BANK12  BANK13  BANK14
;;      Params:         2       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Locals:         0       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Totals:         2       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;Total ram usage:        2 bytes
;; Hardware stack levels used: 1
;; This function calls:
;;		_putch
;; This function is called by:
;;		_disp_speed
;;		_get_gear_pos
;;		_view_logs
;;		_download_logs
;; This function uses a non-reentrant model
;;
psect	text37,class=CODE,space=0,reloc=2,group=0
	file	"uart.c"
	line	55
global __ptext37
__ptext37:
psect	text37
	file	"uart.c"
	line	55
	
_puts:
;incstack = 0
	callstack 28
	line	57
	
l2976:
	goto	l2982
	line	59
	
l2978:
	movff	(c:puts@s),tblptrl
	movff	(c:puts@s+1),tblptrh
	clrf	tblptru
	
	movlw	high __ramtop-1
	cpfsgt	tblptrh
	bra	u2227

	tblrd	*
	
	movf	tablat,w
	bra	u2220
u2227:
	movff	tblptrl,fsr0l
	movff	tblptrh,fsr0h
	movf	indf0,w
u2220:
	
	call	_putch
	
l2980:
	infsnz	((c:puts@s))^00h,c
	incf	((c:puts@s+1))^00h,c
	line	57
	
l2982:
	movff	(c:puts@s),tblptrl
	movff	(c:puts@s+1),tblptrh
	clrf	tblptru
	
	movlw	high __ramtop-1
	cpfsgt	tblptrh
	bra	u2237

	tblrd	*
	
	movf	tablat,w
	bra	u2230
u2237:
	movff	tblptrl,fsr0l
	movff	tblptrh,fsr0h
	movf	indf0,w
u2230:
	iorlw	0
	btfss	status,2
	goto	u2241
	goto	u2240
u2241:
	goto	l2978
u2240:
	line	62
	
l646:
	return	;funcret
	callstack 0
GLOBAL	__end_of_puts
	__end_of_puts:
	signat	_puts,4218
	global	_putch

;; *************** function _putch *****************
;; Defined at:
;;		line 43 in file "uart.c"
;; Parameters:    Size  Location     Type
;;  byte            1    wreg     unsigned char 
;; Auto vars:     Size  Location     Type
;;  byte            1    0[COMRAM] unsigned char 
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5   BANK6   BANK7   BANK8   BANK9  BANK10  BANK11  BANK12  BANK13  BANK14
;;      Params:         0       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Locals:         1       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Totals:         1       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;Total ram usage:        1 bytes
;; Hardware stack levels used: 1
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_get_gear_pos
;;		_puts
;; This function uses a non-reentrant model
;;
psect	text38,class=CODE,space=0,reloc=2,group=0
	line	43
global __ptext38
__ptext38:
psect	text38
	file	"uart.c"
	line	43
	
_putch:
;incstack = 0
	callstack 27
	movwf	((c:putch@byte))^00h,c
	line	47
	
l2804:
	line	50
	
l637:
	line	47
	btfss	c:(31988/8),(31988)&7	;volatile
	goto	u1911
	goto	u1910
u1911:
	goto	l637
u1910:
	
l639:
	line	51
	bcf	c:(31988/8),(31988)&7	;volatile
	line	52
	
l2806:
	movff	(c:putch@byte),(c:4013)	;volatile
	line	53
	
l640:
	return	;funcret
	callstack 0
GLOBAL	__end_of_putch
	__end_of_putch:
	signat	_putch,4217
	global	_lcd_putstr

;; *************** function _lcd_putstr *****************
;; Defined at:
;;		line 68 in file "lcd.c"
;; Parameters:    Size  Location     Type
;;  str             2    2[COMRAM] PTR unsigned char 
;;		 -> STR_45(13), STR_44(17), STR_43(14), STR_42(15), 
;;		 -> STR_41(16), STR_40(11), STR_39(15), STR_38(12), 
;;		 -> STR_37(14), STR_36(12), STR_35(14), STR_34(13), 
;;		 -> STR_33(15), STR_32(16), STR_31(10), STR_30(14), 
;;		 -> STR_29(13), STR_28(16), STR_23(16), STR_21(13), 
;;		 -> view_logs@logs(170), STR_20(16), STR_18(5), STR_17(17), 
;;		 -> STR_16(3), STR_15(3), STR_14(3), STR_13(16), 
;;		 -> STR_12(9), STR_11(13), STR_10(10), STR_9(9), 
;;		 -> STR_8(4), STR_7(5), STR_4(4), STR_2(2), 
;;		 -> STR_1(3), disp_speed@speed_str(12), time(9), 
;;  line            1    4[COMRAM] unsigned char 
;;  pos             1    5[COMRAM] unsigned char 
;; Auto vars:     Size  Location     Type
;;  addr            1    6[COMRAM] unsigned char 
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, fsr0l, fsr0h, status,2, status,0, tblptrl, tblptrh, tblptru, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5   BANK6   BANK7   BANK8   BANK9  BANK10  BANK11  BANK12  BANK13  BANK14
;;      Params:         4       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Locals:         1       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Totals:         5       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;Total ram usage:        5 bytes
;; Hardware stack levels used: 1
;; This function calls:
;;		_lcd_write
;; This function is called by:
;;		_display_time
;;		_disp_speed
;;		_get_gear_pos
;;		_disp_dashboard_info
;;		_set_time
;;		_view_logs
;;		_clear_logs
;;		_download_logs
;;		_disp_menu
;;		_enter_password
;;		_change_password
;; This function uses a non-reentrant model
;;
psect	text39,class=CODE,space=0,reloc=2,group=0
	file	"lcd.c"
	line	68
global __ptext39
__ptext39:
psect	text39
	file	"lcd.c"
	line	68
	
_lcd_putstr:
;incstack = 0
	callstack 28
	line	70
	
l2962:
	movf	((c:lcd_putstr@pos))^00h,c,w
	addlw	low(080h)
	movwf	((c:lcd_putstr@addr))^00h,c
	line	71
		decf	((c:lcd_putstr@line))^00h,c,w
	btfss	status,2
	goto	u2181
	goto	u2180

u2181:
	goto	l2966
u2180:
	line	73
	
l2964:
	movf	((c:lcd_putstr@pos))^00h,c,w
	addlw	low(0C0h)
	movwf	((c:lcd_putstr@addr))^00h,c
	line	76
	
l2966:
	movlw	low(0)
	movwf	((c:lcd_write@type))^00h,c
	movf	((c:lcd_putstr@addr))^00h,c,w
	
	call	_lcd_write
	line	78
	goto	l2974
	line	80
	
l2968:
	movlw	low(01h)
	movwf	((c:lcd_write@type))^00h,c
	movff	(c:lcd_putstr@str),tblptrl
	movff	(c:lcd_putstr@str+1),tblptrh
	clrf	tblptru
	
	movlw	high __ramtop-1
	cpfsgt	tblptrh
	bra	u2197

	tblrd	*
	
	movf	tablat,w
	bra	u2190
u2197:
	movff	tblptrl,fsr0l
	movff	tblptrh,fsr0h
	movf	indf0,w
u2190:
	
	call	_lcd_write
	line	81
	
l2970:
	infsnz	((c:lcd_putstr@str))^00h,c
	incf	((c:lcd_putstr@str+1))^00h,c
	line	82
	
l2972:
	asmopt push
asmopt off
	movlw	83
u4047:
decfsz	wreg,f
	bra	u4047
	nop
asmopt pop

	line	78
	
l2974:
	movff	(c:lcd_putstr@str),tblptrl
	movff	(c:lcd_putstr@str+1),tblptrh
	clrf	tblptru
	
	movlw	high __ramtop-1
	cpfsgt	tblptrh
	bra	u2207

	tblrd	*
	
	movf	tablat,w
	bra	u2200
u2207:
	movff	tblptrl,fsr0l
	movff	tblptrh,fsr0h
	movf	indf0,w
u2200:
	iorlw	0
	btfss	status,2
	goto	u2211
	goto	u2210
u2211:
	goto	l2968
u2210:
	line	84
	
l297:
	return	;funcret
	callstack 0
GLOBAL	__end_of_lcd_putstr
	__end_of_lcd_putstr:
	signat	_lcd_putstr,12409
	global	_lcd_write

;; *************** function _lcd_write *****************
;; Defined at:
;;		line 3 in file "lcd.c"
;; Parameters:    Size  Location     Type
;;  data            1    wreg     unsigned char 
;;  type            1    0[COMRAM] unsigned char 
;; Auto vars:     Size  Location     Type
;;  data            1    1[COMRAM] unsigned char 
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5   BANK6   BANK7   BANK8   BANK9  BANK10  BANK11  BANK12  BANK13  BANK14
;;      Params:         1       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Locals:         1       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Totals:         2       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;Total ram usage:        2 bytes
;; Hardware stack levels used: 1
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_init_lcd
;;		_lcd_putch
;;		_lcd_putstr
;;		_main
;;		_set_time
;;		_view_logs
;;		_clear_logs
;;		_download_logs
;;		_disp_menu
;;		_enter_password
;;		_change_password
;; This function uses a non-reentrant model
;;
psect	text40,class=CODE,space=0,reloc=2,group=0
	line	3
global __ptext40
__ptext40:
psect	text40
	file	"lcd.c"
	line	3
	
_lcd_write:
;incstack = 0
	callstack 27
	movwf	((c:lcd_write@data))^00h,c
	line	5
	
l2834:
	btfsc	(c:lcd_write@type)^00h,c,0
	bra	u1975
	bcf	((c:3970))^0f00h,c,1	;volatile
	bra	u1976
	u1975:
	bsf	((c:3970))^0f00h,c,1	;volatile
	u1976:

	line	6
	bcf	((c:3970))^0f00h,c,0	;volatile
	line	8
	
l2836:
	movff	(c:lcd_write@data),(c:3971)	;volatile
	line	9
	
l2838:
	bsf	((c:3970))^0f00h,c,2	;volatile
	line	10
	
l2840:
	bcf	((c:3970))^0f00h,c,2	;volatile
	line	12
	
l2842:
	bsf	((c:3970))^0f00h,c,0	;volatile
	line	13
	
l2844:
	bsf	c:(31919/8),(31919)&7	;volatile
	line	14
	
l2846:
	bcf	((c:3970))^0f00h,c,1	;volatile
	line	18
	
l2848:
	bsf	((c:3970))^0f00h,c,2	;volatile
	line	19
	
l2850:
	bcf	((c:3970))^0f00h,c,2	;volatile
	line	20
	
l2852:
	btfsc	((c:3971))^0f00h,c,7	;volatile
	goto	u1981
	goto	u1980
u1981:
	goto	l2848
u1980:
	
l282:
	line	23
	bcf	((c:3970))^0f00h,c,0	;volatile
	line	24
	bcf	c:(31919/8),(31919)&7	;volatile
	line	25
	
l283:
	return	;funcret
	callstack 0
GLOBAL	__end_of_lcd_write
	__end_of_lcd_write:
	signat	_lcd_write,8313
	global	___lwmod

;; *************** function ___lwmod *****************
;; Defined at:
;;		line 7 in file "C:\Program Files\Microchip\xc8\v3.10\pic\sources\c99\common\lwmod.c"
;; Parameters:    Size  Location     Type
;;  dividend        2    7[COMRAM] unsigned int 
;;  divisor         2    9[COMRAM] unsigned int 
;; Auto vars:     Size  Location     Type
;;  counter         1   11[COMRAM] unsigned char 
;; Return value:  Size  Location     Type
;;                  2    7[COMRAM] unsigned int 
;; Registers used:
;;		wreg, status,2, status,0
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5   BANK6   BANK7   BANK8   BANK9  BANK10  BANK11  BANK12  BANK13  BANK14
;;      Params:         4       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Locals:         1       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Totals:         5       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;Total ram usage:        5 bytes
;; Hardware stack levels used: 1
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_disp_speed
;;		_log_data
;; This function uses a non-reentrant model
;;
psect	text41,class=CODE,space=0,reloc=2,group=1
	file	"C:\Program Files\Microchip\xc8\v3.10\pic\sources\c99\common\lwmod.c"
	line	7
global __ptext41
__ptext41:
psect	text41
	file	"C:\Program Files\Microchip\xc8\v3.10\pic\sources\c99\common\lwmod.c"
	line	7
	
___lwmod:
;incstack = 0
	callstack 27
	line	12
	
l2930:
	movf	((c:___lwmod@divisor))^00h,c,w
iorwf	((c:___lwmod@divisor+1))^00h,c,w
	btfsc	status,2
	goto	u2141
	goto	u2140

u2141:
	goto	l1260
u2140:
	line	13
	
l2932:
	movlw	low(01h)
	movwf	((c:___lwmod@counter))^00h,c
	line	14
	goto	l2936
	line	15
	
l2934:
	bcf	status,0
	rlcf	((c:___lwmod@divisor))^00h,c
	rlcf	((c:___lwmod@divisor+1))^00h,c
	line	16
	incf	((c:___lwmod@counter))^00h,c
	line	14
	
l2936:
	
	btfss	((c:___lwmod@divisor+1))^00h,c,(15)&7
	goto	u2151
	goto	u2150
u2151:
	goto	l2934
u2150:
	line	19
	
l2938:
		movf	((c:___lwmod@divisor))^00h,c,w
	subwf	((c:___lwmod@dividend))^00h,c,w
	movf	((c:___lwmod@divisor+1))^00h,c,w
	subwfb	((c:___lwmod@dividend+1))^00h,c,w
	btfss	status,0
	goto	u2161
	goto	u2160

u2161:
	goto	l2942
u2160:
	line	20
	
l2940:
	movf	((c:___lwmod@divisor))^00h,c,w
	subwf	((c:___lwmod@dividend))^00h,c
	movf	((c:___lwmod@divisor+1))^00h,c,w
	subwfb	((c:___lwmod@dividend+1))^00h,c

	line	21
	
l2942:
	bcf	status,0
	rrcf	((c:___lwmod@divisor+1))^00h,c
	rrcf	((c:___lwmod@divisor))^00h,c
	line	22
	
l2944:
	decfsz	((c:___lwmod@counter))^00h,c
	
	goto	l2938
	line	23
	
l1260:
	line	24
	movff	(c:___lwmod@dividend),(c:?___lwmod)
	movff	(c:___lwmod@dividend+1),(c:?___lwmod+1)
	line	25
	
l1267:
	return	;funcret
	callstack 0
GLOBAL	__end_of___lwmod
	__end_of___lwmod:
	signat	___lwmod,8314
	global	___lwdiv

;; *************** function ___lwdiv *****************
;; Defined at:
;;		line 7 in file "C:\Program Files\Microchip\xc8\v3.10\pic\sources\c99\common\lwdiv.c"
;; Parameters:    Size  Location     Type
;;  dividend        2    0[COMRAM] unsigned int 
;;  divisor         2    2[COMRAM] unsigned int 
;; Auto vars:     Size  Location     Type
;;  quotient        2    4[COMRAM] unsigned int 
;;  counter         1    6[COMRAM] unsigned char 
;; Return value:  Size  Location     Type
;;                  2    0[COMRAM] unsigned int 
;; Registers used:
;;		wreg, status,2, status,0
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5   BANK6   BANK7   BANK8   BANK9  BANK10  BANK11  BANK12  BANK13  BANK14
;;      Params:         4       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Locals:         3       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Totals:         7       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;Total ram usage:        7 bytes
;; Hardware stack levels used: 1
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_disp_speed
;;		_log_data
;; This function uses a non-reentrant model
;;
psect	text42,class=CODE,space=0,reloc=2,group=1
	file	"C:\Program Files\Microchip\xc8\v3.10\pic\sources\c99\common\lwdiv.c"
	line	7
global __ptext42
__ptext42:
psect	text42
	file	"C:\Program Files\Microchip\xc8\v3.10\pic\sources\c99\common\lwdiv.c"
	line	7
	
___lwdiv:
;incstack = 0
	callstack 27
	line	13
	
l2908:
	clrf	((c:___lwdiv@quotient+1))^00h,c
	movlw	low(0)
	movwf	((c:___lwdiv@quotient))^00h,c
	line	14
	
l2910:
	movf	((c:___lwdiv@divisor))^00h,c,w
iorwf	((c:___lwdiv@divisor+1))^00h,c,w
	btfsc	status,2
	goto	u2111
	goto	u2110

u2111:
	goto	l1250
u2110:
	line	15
	
l2912:
	movlw	low(01h)
	movwf	((c:___lwdiv@counter))^00h,c
	line	16
	goto	l2916
	line	17
	
l2914:
	bcf	status,0
	rlcf	((c:___lwdiv@divisor))^00h,c
	rlcf	((c:___lwdiv@divisor+1))^00h,c
	line	18
	incf	((c:___lwdiv@counter))^00h,c
	line	16
	
l2916:
	
	btfss	((c:___lwdiv@divisor+1))^00h,c,(15)&7
	goto	u2121
	goto	u2120
u2121:
	goto	l2914
u2120:
	line	21
	
l2918:
	bcf	status,0
	rlcf	((c:___lwdiv@quotient))^00h,c
	rlcf	((c:___lwdiv@quotient+1))^00h,c
	line	22
	
l2920:
		movf	((c:___lwdiv@divisor))^00h,c,w
	subwf	((c:___lwdiv@dividend))^00h,c,w
	movf	((c:___lwdiv@divisor+1))^00h,c,w
	subwfb	((c:___lwdiv@dividend+1))^00h,c,w
	btfss	status,0
	goto	u2131
	goto	u2130

u2131:
	goto	l2926
u2130:
	line	23
	
l2922:
	movf	((c:___lwdiv@divisor))^00h,c,w
	subwf	((c:___lwdiv@dividend))^00h,c
	movf	((c:___lwdiv@divisor+1))^00h,c,w
	subwfb	((c:___lwdiv@dividend+1))^00h,c

	line	24
	
l2924:
	bsf	(0+(0/8)+(c:___lwdiv@quotient))^00h,c,(0)&7
	line	26
	
l2926:
	bcf	status,0
	rrcf	((c:___lwdiv@divisor+1))^00h,c
	rrcf	((c:___lwdiv@divisor))^00h,c
	line	27
	
l2928:
	decfsz	((c:___lwdiv@counter))^00h,c
	
	goto	l2918
	line	28
	
l1250:
	line	29
	movff	(c:___lwdiv@quotient),(c:?___lwdiv)
	movff	(c:___lwdiv@quotient+1),(c:?___lwdiv+1)
	line	30
	
l1257:
	return	;funcret
	callstack 0
GLOBAL	__end_of___lwdiv
	__end_of___lwdiv:
	signat	___lwdiv,8314
	global	___lmul

;; *************** function ___lmul *****************
;; Defined at:
;;		line 15 in file "C:\Program Files\Microchip\xc8\v3.10\pic\sources\c99\common\Umul32.c"
;; Parameters:    Size  Location     Type
;;  multiplier      4    0[COMRAM] unsigned long 
;;  multiplicand    4    4[COMRAM] unsigned long 
;; Auto vars:     Size  Location     Type
;;  product         4    8[COMRAM] unsigned long 
;; Return value:  Size  Location     Type
;;                  4    0[COMRAM] unsigned long 
;; Registers used:
;;		wreg, status,2, status,0
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5   BANK6   BANK7   BANK8   BANK9  BANK10  BANK11  BANK12  BANK13  BANK14
;;      Params:         8       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Locals:         4       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Totals:        12       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;Total ram usage:       12 bytes
;; Hardware stack levels used: 1
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_disp_speed
;; This function uses a non-reentrant model
;;
psect	text43,class=CODE,space=0,reloc=2,group=1
	file	"C:\Program Files\Microchip\xc8\v3.10\pic\sources\c99\common\Umul32.c"
	line	15
global __ptext43
__ptext43:
psect	text43
	file	"C:\Program Files\Microchip\xc8\v3.10\pic\sources\c99\common\Umul32.c"
	line	15
	
___lmul:
;incstack = 0
	callstack 28
	line	119
	
l3134:
	movlw	low(0)
	movwf	((c:___lmul@product))^00h,c
	movlw	high(0)
	movwf	((c:___lmul@product+1))^00h,c
	movlw	low highword(0)
	movwf	((c:___lmul@product+2))^00h,c
	movlw	high highword(0)
	movwf	((c:___lmul@product+3))^00h,c
	line	121
	
l3136:
	
	btfss	((c:___lmul@multiplier))^00h,c,(0)&7
	goto	u2411
	goto	u2410
u2411:
	goto	l3140
u2410:
	line	122
	
l3138:
	movf	((c:___lmul@multiplicand))^00h,c,w
	addwf	((c:___lmul@product))^00h,c
	movf	((c:___lmul@multiplicand+1))^00h,c,w
	addwfc	((c:___lmul@product+1))^00h,c
	movf	((c:___lmul@multiplicand+2))^00h,c,w
	addwfc	((c:___lmul@product+2))^00h,c
	movf	((c:___lmul@multiplicand+3))^00h,c,w
	addwfc	((c:___lmul@product+3))^00h,c
	line	123
	
l3140:
	bcf	status,0
	rlcf	((c:___lmul@multiplicand))^00h,c
	rlcf	((c:___lmul@multiplicand+1))^00h,c
	rlcf	((c:___lmul@multiplicand+2))^00h,c
	rlcf	((c:___lmul@multiplicand+3))^00h,c
	line	124
	
l3142:
	bcf	status,0
	rrcf	((c:___lmul@multiplier+3))^00h,c
	rrcf	((c:___lmul@multiplier+2))^00h,c
	rrcf	((c:___lmul@multiplier+1))^00h,c
	rrcf	((c:___lmul@multiplier))^00h,c
	line	125
	movf	((c:___lmul@multiplier))^00h,c,w
iorwf	((c:___lmul@multiplier+1))^00h,c,w
iorwf	((c:___lmul@multiplier+2))^00h,c,w
iorwf	((c:___lmul@multiplier+3))^00h,c,w
	btfss	status,2
	goto	u2421
	goto	u2420

u2421:
	goto	l3136
u2420:
	
l660:
	line	128
	movff	(c:___lmul@product),(c:?___lmul)
	movff	(c:___lmul@product+1),(c:?___lmul+1)
	movff	(c:___lmul@product+2),(c:?___lmul+2)
	movff	(c:___lmul@product+3),(c:?___lmul+3)
	line	129
	
l661:
	return	;funcret
	callstack 0
GLOBAL	__end_of___lmul
	__end_of___lmul:
	signat	___lmul,8316
	global	___lldiv

;; *************** function ___lldiv *****************
;; Defined at:
;;		line 7 in file "C:\Program Files\Microchip\xc8\v3.10\pic\sources\c99\common\__lldiv.c"
;; Parameters:    Size  Location     Type
;;  dividend        4   12[COMRAM] unsigned long 
;;  divisor         4   16[COMRAM] unsigned long 
;; Auto vars:     Size  Location     Type
;;  quotient        4   20[COMRAM] unsigned long 
;;  counter         1   24[COMRAM] unsigned char 
;; Return value:  Size  Location     Type
;;                  4   12[COMRAM] unsigned long 
;; Registers used:
;;		wreg, status,2, status,0
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5   BANK6   BANK7   BANK8   BANK9  BANK10  BANK11  BANK12  BANK13  BANK14
;;      Params:         8       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Locals:         5       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;      Totals:        13       0       0       0       0       0       0       0       0       0       0       0       0       0       0       0
;;Total ram usage:       13 bytes
;; Hardware stack levels used: 1
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_disp_speed
;; This function uses a non-reentrant model
;;
psect	text44,class=CODE,space=0,reloc=2,group=1
	file	"C:\Program Files\Microchip\xc8\v3.10\pic\sources\c99\common\__lldiv.c"
	line	7
global __ptext44
__ptext44:
psect	text44
	file	"C:\Program Files\Microchip\xc8\v3.10\pic\sources\c99\common\__lldiv.c"
	line	7
	
___lldiv:
;incstack = 0
	callstack 28
	line	13
	
l3144:
	movlw	low(0)
	movwf	((c:___lldiv@quotient))^00h,c
	movlw	high(0)
	movwf	((c:___lldiv@quotient+1))^00h,c
	movlw	low highword(0)
	movwf	((c:___lldiv@quotient+2))^00h,c
	movlw	high highword(0)
	movwf	((c:___lldiv@quotient+3))^00h,c
	line	14
	
l3146:
	movf	((c:___lldiv@divisor))^00h,c,w
iorwf	((c:___lldiv@divisor+1))^00h,c,w
iorwf	((c:___lldiv@divisor+2))^00h,c,w
iorwf	((c:___lldiv@divisor+3))^00h,c,w
	btfsc	status,2
	goto	u2431
	goto	u2430

u2431:
	goto	l676
u2430:
	line	15
	
l3148:
	movlw	low(01h)
	movwf	((c:___lldiv@counter))^00h,c
	line	16
	goto	l3152
	line	17
	
l3150:
	bcf	status,0
	rlcf	((c:___lldiv@divisor))^00h,c
	rlcf	((c:___lldiv@divisor+1))^00h,c
	rlcf	((c:___lldiv@divisor+2))^00h,c
	rlcf	((c:___lldiv@divisor+3))^00h,c
	line	18
	incf	((c:___lldiv@counter))^00h,c
	line	16
	
l3152:
	
	btfss	((c:___lldiv@divisor+3))^00h,c,(31)&7
	goto	u2441
	goto	u2440
u2441:
	goto	l3150
u2440:
	line	21
	
l3154:
	bcf	status,0
	rlcf	((c:___lldiv@quotient))^00h,c
	rlcf	((c:___lldiv@quotient+1))^00h,c
	rlcf	((c:___lldiv@quotient+2))^00h,c
	rlcf	((c:___lldiv@quotient+3))^00h,c
	line	22
	
l3156:
		movf	((c:___lldiv@divisor))^00h,c,w
	subwf	((c:___lldiv@dividend))^00h,c,w
	movf	((c:___lldiv@divisor+1))^00h,c,w
	subwfb	((c:___lldiv@dividend+1))^00h,c,w
	movf	((c:___lldiv@divisor+2))^00h,c,w
	subwfb	((c:___lldiv@dividend+2))^00h,c,w
	movf	((c:___lldiv@divisor+3))^00h,c,w
	subwfb	((c:___lldiv@dividend+3))^00h,c,w
	btfss	status,0
	goto	u2451
	goto	u2450

u2451:
	goto	l3162
u2450:
	line	23
	
l3158:
	movf	((c:___lldiv@divisor))^00h,c,w
	subwf	((c:___lldiv@dividend))^00h,c
	movf	((c:___lldiv@divisor+1))^00h,c,w
	subwfb	((c:___lldiv@dividend+1))^00h,c
	movf	((c:___lldiv@divisor+2))^00h,c,w
	subwfb	((c:___lldiv@dividend+2))^00h,c
	movf	((c:___lldiv@divisor+3))^00h,c,w
	subwfb	((c:___lldiv@dividend+3))^00h,c
	line	24
	
l3160:
	bsf	(0+(0/8)+(c:___lldiv@quotient))^00h,c,(0)&7
	line	26
	
l3162:
	bcf	status,0
	rrcf	((c:___lldiv@divisor+3))^00h,c
	rrcf	((c:___lldiv@divisor+2))^00h,c
	rrcf	((c:___lldiv@divisor+1))^00h,c
	rrcf	((c:___lldiv@divisor))^00h,c
	line	27
	
l3164:
	decfsz	((c:___lldiv@counter))^00h,c
	
	goto	l3154
	line	28
	
l676:
	line	29
	movff	(c:___lldiv@quotient),(c:?___lldiv)
	movff	(c:___lldiv@quotient+1),(c:?___lldiv+1)
	movff	(c:___lldiv@quotient+2),(c:?___lldiv+2)
	movff	(c:___lldiv@quotient+3),(c:?___lldiv+3)
	line	30
	
l683:
	return	;funcret
	callstack 0
GLOBAL	__end_of___lldiv
	__end_of___lldiv:
	signat	___lldiv,8316
psect	mediumconst
	db 0	; dummy byte at the end
	global	__smallconst
__smallconst	set	__pmediumconst
	global	__mediumconst
__mediumconst	set	__pmediumconst
	GLOBAL	__activetblptr
__activetblptr	EQU	2
	psect	intsave_regs,class=BIGRAM,space=1,noexec
	PSECT	rparam,class=COMRAM,space=1,noexec
	GLOBAL	__Lrparam
	FNCONF	rparam,??,?
	GLOBAL	___rparam_used
	___rparam_used EQU 1
	GLOBAL	___param_bank
	___param_bank EQU 0
GLOBAL	__Lparam, __Hparam
GLOBAL	__Lrparam, __Hrparam
__Lparam	EQU	__Lrparam
__Hparam	EQU	__Hrparam
	end
