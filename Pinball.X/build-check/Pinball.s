subtitle "Microchip MPLAB XC8 C Compiler v3.00 (Free license) build 20241204225717 Og1 "

pagewidth 120

	opt flic

	processor	18F4520
include "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc\18f4520.cgen.inc"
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
# 52 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
PORTA equ 0F80h ;# 
# 271 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
PORTB equ 0F81h ;# 
# 450 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
PORTC equ 0F82h ;# 
# 632 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
PORTD equ 0F83h ;# 
# 774 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
PORTE equ 0F84h ;# 
# 977 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
LATA equ 0F89h ;# 
# 1089 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
LATB equ 0F8Ah ;# 
# 1201 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
LATC equ 0F8Bh ;# 
# 1313 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
LATD equ 0F8Ch ;# 
# 1425 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
LATE equ 0F8Dh ;# 
# 1477 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
TRISA equ 0F92h ;# 
# 1482 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
DDRA equ 0F92h ;# 
# 1699 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
TRISB equ 0F93h ;# 
# 1704 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
DDRB equ 0F93h ;# 
# 1921 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
TRISC equ 0F94h ;# 
# 1926 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
DDRC equ 0F94h ;# 
# 2143 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
TRISD equ 0F95h ;# 
# 2148 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
DDRD equ 0F95h ;# 
# 2365 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
TRISE equ 0F96h ;# 
# 2370 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
DDRE equ 0F96h ;# 
# 2529 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
OSCTUNE equ 0F9Bh ;# 
# 2594 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
PIE1 equ 0F9Dh ;# 
# 2671 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
PIR1 equ 0F9Eh ;# 
# 2748 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
IPR1 equ 0F9Fh ;# 
# 2825 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
PIE2 equ 0FA0h ;# 
# 2891 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
PIR2 equ 0FA1h ;# 
# 2957 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
IPR2 equ 0FA2h ;# 
# 3023 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
EECON1 equ 0FA6h ;# 
# 3089 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
EECON2 equ 0FA7h ;# 
# 3096 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
EEDATA equ 0FA8h ;# 
# 3103 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
EEADR equ 0FA9h ;# 
# 3110 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
RCSTA equ 0FABh ;# 
# 3115 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
RCSTA1 equ 0FABh ;# 
# 3320 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
TXSTA equ 0FACh ;# 
# 3325 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
TXSTA1 equ 0FACh ;# 
# 3576 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
TXREG equ 0FADh ;# 
# 3581 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
TXREG1 equ 0FADh ;# 
# 3588 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
RCREG equ 0FAEh ;# 
# 3593 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
RCREG1 equ 0FAEh ;# 
# 3600 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
SPBRG equ 0FAFh ;# 
# 3605 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
SPBRG1 equ 0FAFh ;# 
# 3612 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
SPBRGH equ 0FB0h ;# 
# 3619 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
T3CON equ 0FB1h ;# 
# 3731 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
TMR3 equ 0FB2h ;# 
# 3738 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
TMR3L equ 0FB2h ;# 
# 3745 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
TMR3H equ 0FB3h ;# 
# 3752 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
CMCON equ 0FB4h ;# 
# 3842 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
CVRCON equ 0FB5h ;# 
# 3921 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
ECCP1AS equ 0FB6h ;# 
# 3926 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
ECCPAS equ 0FB6h ;# 
# 4083 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
PWM1CON equ 0FB7h ;# 
# 4088 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
ECCP1DEL equ 0FB7h ;# 
# 4221 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
BAUDCON equ 0FB8h ;# 
# 4226 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
BAUDCTL equ 0FB8h ;# 
# 4401 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
CCP2CON equ 0FBAh ;# 
# 4480 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
CCPR2 equ 0FBBh ;# 
# 4487 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
CCPR2L equ 0FBBh ;# 
# 4494 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
CCPR2H equ 0FBCh ;# 
# 4501 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
CCP1CON equ 0FBDh ;# 
# 4598 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
CCPR1 equ 0FBEh ;# 
# 4605 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
CCPR1L equ 0FBEh ;# 
# 4612 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
CCPR1H equ 0FBFh ;# 
# 4619 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
ADCON2 equ 0FC0h ;# 
# 4690 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
ADCON1 equ 0FC1h ;# 
# 4775 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
ADCON0 equ 0FC2h ;# 
# 4894 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
ADRES equ 0FC3h ;# 
# 4901 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
ADRESL equ 0FC3h ;# 
# 4908 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
ADRESH equ 0FC4h ;# 
# 4915 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
SSPCON2 equ 0FC5h ;# 
# 5010 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
SSPCON1 equ 0FC6h ;# 
# 5080 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
SSPSTAT equ 0FC7h ;# 
# 5301 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
SSPADD equ 0FC8h ;# 
# 5308 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
SSPBUF equ 0FC9h ;# 
# 5315 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
T2CON equ 0FCAh ;# 
# 5413 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
PR2 equ 0FCBh ;# 
# 5418 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
MEMCON equ 0FCBh ;# 
# 5523 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
TMR2 equ 0FCCh ;# 
# 5530 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
T1CON equ 0FCDh ;# 
# 5633 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
TMR1 equ 0FCEh ;# 
# 5640 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
TMR1L equ 0FCEh ;# 
# 5647 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
TMR1H equ 0FCFh ;# 
# 5654 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
RCON equ 0FD0h ;# 
# 5787 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
WDTCON equ 0FD1h ;# 
# 5815 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
HLVDCON equ 0FD2h ;# 
# 5820 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
LVDCON equ 0FD2h ;# 
# 6085 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
OSCCON equ 0FD3h ;# 
# 6168 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
T0CON equ 0FD5h ;# 
# 6251 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
TMR0 equ 0FD6h ;# 
# 6258 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
TMR0L equ 0FD6h ;# 
# 6265 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
TMR0H equ 0FD7h ;# 
# 6272 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
STATUS equ 0FD8h ;# 
# 6343 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
FSR2 equ 0FD9h ;# 
# 6350 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
FSR2L equ 0FD9h ;# 
# 6357 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
FSR2H equ 0FDAh ;# 
# 6364 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
PLUSW2 equ 0FDBh ;# 
# 6371 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
PREINC2 equ 0FDCh ;# 
# 6378 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
POSTDEC2 equ 0FDDh ;# 
# 6385 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
POSTINC2 equ 0FDEh ;# 
# 6392 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
INDF2 equ 0FDFh ;# 
# 6399 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
BSR equ 0FE0h ;# 
# 6406 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
FSR1 equ 0FE1h ;# 
# 6413 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
FSR1L equ 0FE1h ;# 
# 6420 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
FSR1H equ 0FE2h ;# 
# 6427 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
PLUSW1 equ 0FE3h ;# 
# 6434 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
PREINC1 equ 0FE4h ;# 
# 6441 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
POSTDEC1 equ 0FE5h ;# 
# 6448 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
POSTINC1 equ 0FE6h ;# 
# 6455 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
INDF1 equ 0FE7h ;# 
# 6462 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
WREG equ 0FE8h ;# 
# 6474 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
FSR0 equ 0FE9h ;# 
# 6481 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
FSR0L equ 0FE9h ;# 
# 6488 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
FSR0H equ 0FEAh ;# 
# 6495 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
PLUSW0 equ 0FEBh ;# 
# 6502 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
PREINC0 equ 0FECh ;# 
# 6509 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
POSTDEC0 equ 0FEDh ;# 
# 6516 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
POSTINC0 equ 0FEEh ;# 
# 6523 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
INDF0 equ 0FEFh ;# 
# 6530 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
INTCON3 equ 0FF0h ;# 
# 6622 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
INTCON2 equ 0FF1h ;# 
# 6692 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
INTCON equ 0FF2h ;# 
# 6809 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
PROD equ 0FF3h ;# 
# 6816 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
PRODL equ 0FF3h ;# 
# 6823 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
PRODH equ 0FF4h ;# 
# 6830 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
TABLAT equ 0FF5h ;# 
# 6839 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
TBLPTR equ 0FF6h ;# 
# 6846 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
TBLPTRL equ 0FF6h ;# 
# 6853 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
TBLPTRH equ 0FF7h ;# 
# 6860 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
TBLPTRU equ 0FF8h ;# 
# 6869 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
PCLAT equ 0FF9h ;# 
# 6876 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
PC equ 0FF9h ;# 
# 6883 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
PCL equ 0FF9h ;# 
# 6890 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
PCLATH equ 0FFAh ;# 
# 6897 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
PCLATU equ 0FFBh ;# 
# 6904 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
STKPTR equ 0FFCh ;# 
# 6978 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
TOS equ 0FFDh ;# 
# 6985 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
TOSL equ 0FFDh ;# 
# 6992 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
TOSH equ 0FFEh ;# 
# 6999 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
TOSU equ 0FFFh ;# 
# 52 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
PORTA equ 0F80h ;# 
# 271 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
PORTB equ 0F81h ;# 
# 450 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
PORTC equ 0F82h ;# 
# 632 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
PORTD equ 0F83h ;# 
# 774 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
PORTE equ 0F84h ;# 
# 977 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
LATA equ 0F89h ;# 
# 1089 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
LATB equ 0F8Ah ;# 
# 1201 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
LATC equ 0F8Bh ;# 
# 1313 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
LATD equ 0F8Ch ;# 
# 1425 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
LATE equ 0F8Dh ;# 
# 1477 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
TRISA equ 0F92h ;# 
# 1482 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
DDRA equ 0F92h ;# 
# 1699 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
TRISB equ 0F93h ;# 
# 1704 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
DDRB equ 0F93h ;# 
# 1921 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
TRISC equ 0F94h ;# 
# 1926 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
DDRC equ 0F94h ;# 
# 2143 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
TRISD equ 0F95h ;# 
# 2148 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
DDRD equ 0F95h ;# 
# 2365 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
TRISE equ 0F96h ;# 
# 2370 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
DDRE equ 0F96h ;# 
# 2529 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
OSCTUNE equ 0F9Bh ;# 
# 2594 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
PIE1 equ 0F9Dh ;# 
# 2671 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
PIR1 equ 0F9Eh ;# 
# 2748 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
IPR1 equ 0F9Fh ;# 
# 2825 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
PIE2 equ 0FA0h ;# 
# 2891 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
PIR2 equ 0FA1h ;# 
# 2957 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
IPR2 equ 0FA2h ;# 
# 3023 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
EECON1 equ 0FA6h ;# 
# 3089 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
EECON2 equ 0FA7h ;# 
# 3096 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
EEDATA equ 0FA8h ;# 
# 3103 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
EEADR equ 0FA9h ;# 
# 3110 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
RCSTA equ 0FABh ;# 
# 3115 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
RCSTA1 equ 0FABh ;# 
# 3320 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
TXSTA equ 0FACh ;# 
# 3325 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
TXSTA1 equ 0FACh ;# 
# 3576 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
TXREG equ 0FADh ;# 
# 3581 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
TXREG1 equ 0FADh ;# 
# 3588 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
RCREG equ 0FAEh ;# 
# 3593 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
RCREG1 equ 0FAEh ;# 
# 3600 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
SPBRG equ 0FAFh ;# 
# 3605 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
SPBRG1 equ 0FAFh ;# 
# 3612 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
SPBRGH equ 0FB0h ;# 
# 3619 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
T3CON equ 0FB1h ;# 
# 3731 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
TMR3 equ 0FB2h ;# 
# 3738 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
TMR3L equ 0FB2h ;# 
# 3745 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
TMR3H equ 0FB3h ;# 
# 3752 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
CMCON equ 0FB4h ;# 
# 3842 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
CVRCON equ 0FB5h ;# 
# 3921 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
ECCP1AS equ 0FB6h ;# 
# 3926 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
ECCPAS equ 0FB6h ;# 
# 4083 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
PWM1CON equ 0FB7h ;# 
# 4088 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
ECCP1DEL equ 0FB7h ;# 
# 4221 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
BAUDCON equ 0FB8h ;# 
# 4226 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
BAUDCTL equ 0FB8h ;# 
# 4401 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
CCP2CON equ 0FBAh ;# 
# 4480 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
CCPR2 equ 0FBBh ;# 
# 4487 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
CCPR2L equ 0FBBh ;# 
# 4494 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
CCPR2H equ 0FBCh ;# 
# 4501 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
CCP1CON equ 0FBDh ;# 
# 4598 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
CCPR1 equ 0FBEh ;# 
# 4605 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
CCPR1L equ 0FBEh ;# 
# 4612 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
CCPR1H equ 0FBFh ;# 
# 4619 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
ADCON2 equ 0FC0h ;# 
# 4690 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
ADCON1 equ 0FC1h ;# 
# 4775 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
ADCON0 equ 0FC2h ;# 
# 4894 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
ADRES equ 0FC3h ;# 
# 4901 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
ADRESL equ 0FC3h ;# 
# 4908 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
ADRESH equ 0FC4h ;# 
# 4915 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
SSPCON2 equ 0FC5h ;# 
# 5010 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
SSPCON1 equ 0FC6h ;# 
# 5080 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
SSPSTAT equ 0FC7h ;# 
# 5301 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
SSPADD equ 0FC8h ;# 
# 5308 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
SSPBUF equ 0FC9h ;# 
# 5315 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
T2CON equ 0FCAh ;# 
# 5413 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
PR2 equ 0FCBh ;# 
# 5418 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
MEMCON equ 0FCBh ;# 
# 5523 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
TMR2 equ 0FCCh ;# 
# 5530 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
T1CON equ 0FCDh ;# 
# 5633 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
TMR1 equ 0FCEh ;# 
# 5640 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
TMR1L equ 0FCEh ;# 
# 5647 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
TMR1H equ 0FCFh ;# 
# 5654 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
RCON equ 0FD0h ;# 
# 5787 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
WDTCON equ 0FD1h ;# 
# 5815 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
HLVDCON equ 0FD2h ;# 
# 5820 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
LVDCON equ 0FD2h ;# 
# 6085 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
OSCCON equ 0FD3h ;# 
# 6168 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
T0CON equ 0FD5h ;# 
# 6251 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
TMR0 equ 0FD6h ;# 
# 6258 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
TMR0L equ 0FD6h ;# 
# 6265 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
TMR0H equ 0FD7h ;# 
# 6272 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
STATUS equ 0FD8h ;# 
# 6343 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
FSR2 equ 0FD9h ;# 
# 6350 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
FSR2L equ 0FD9h ;# 
# 6357 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
FSR2H equ 0FDAh ;# 
# 6364 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
PLUSW2 equ 0FDBh ;# 
# 6371 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
PREINC2 equ 0FDCh ;# 
# 6378 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
POSTDEC2 equ 0FDDh ;# 
# 6385 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
POSTINC2 equ 0FDEh ;# 
# 6392 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
INDF2 equ 0FDFh ;# 
# 6399 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
BSR equ 0FE0h ;# 
# 6406 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
FSR1 equ 0FE1h ;# 
# 6413 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
FSR1L equ 0FE1h ;# 
# 6420 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
FSR1H equ 0FE2h ;# 
# 6427 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
PLUSW1 equ 0FE3h ;# 
# 6434 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
PREINC1 equ 0FE4h ;# 
# 6441 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
POSTDEC1 equ 0FE5h ;# 
# 6448 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
POSTINC1 equ 0FE6h ;# 
# 6455 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
INDF1 equ 0FE7h ;# 
# 6462 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
WREG equ 0FE8h ;# 
# 6474 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
FSR0 equ 0FE9h ;# 
# 6481 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
FSR0L equ 0FE9h ;# 
# 6488 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
FSR0H equ 0FEAh ;# 
# 6495 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
PLUSW0 equ 0FEBh ;# 
# 6502 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
PREINC0 equ 0FECh ;# 
# 6509 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
POSTDEC0 equ 0FEDh ;# 
# 6516 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
POSTINC0 equ 0FEEh ;# 
# 6523 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
INDF0 equ 0FEFh ;# 
# 6530 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
INTCON3 equ 0FF0h ;# 
# 6622 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
INTCON2 equ 0FF1h ;# 
# 6692 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
INTCON equ 0FF2h ;# 
# 6809 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
PROD equ 0FF3h ;# 
# 6816 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
PRODL equ 0FF3h ;# 
# 6823 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
PRODH equ 0FF4h ;# 
# 6830 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
TABLAT equ 0FF5h ;# 
# 6839 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
TBLPTR equ 0FF6h ;# 
# 6846 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
TBLPTRL equ 0FF6h ;# 
# 6853 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
TBLPTRH equ 0FF7h ;# 
# 6860 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
TBLPTRU equ 0FF8h ;# 
# 6869 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
PCLAT equ 0FF9h ;# 
# 6876 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
PC equ 0FF9h ;# 
# 6883 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
PCL equ 0FF9h ;# 
# 6890 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
PCLATH equ 0FFAh ;# 
# 6897 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
PCLATU equ 0FFBh ;# 
# 6904 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
STKPTR equ 0FFCh ;# 
# 6978 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
TOS equ 0FFDh ;# 
# 6985 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
TOSL equ 0FFDh ;# 
# 6992 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
TOSH equ 0FFEh ;# 
# 6999 "C:\Program Files\Microchip\xc8\v3.00\pic\include\proc/pic18f4520.h"
TOSU equ 0FFFh ;# 
	debug_source C
	FNCALL	_main,_display
	FNCALL	_display,___lwdiv
	FNCALL	_display,___lwmod
	FNCALL	_display,_sprintf
	FNCALL	_sprintf,_vfprintf
	FNCALL	_vfprintf,_vfpfcnvrt
	FNCALL	_vfpfcnvrt,_ctoa
	FNCALL	_vfpfcnvrt,_fputc
	FNCALL	_vfpfcnvrt,_read_prec_or_width
	FNCALL	_vfpfcnvrt,_stoa
	FNCALL	_vfpfcnvrt,_utoa
	FNCALL	_utoa,___lldiv
	FNCALL	_utoa,___llmod
	FNCALL	_utoa,_pad
	FNCALL	_pad,_fputc
	FNCALL	_pad,_fputs
	FNCALL	_pad,_strlen
	FNCALL	_fputs,_fputc
	FNCALL	_stoa,_fputc
	FNCALL	_ctoa,_fputc
	FNCALL	_fputc,_putch
	FNROOT	_main
	FNCALL	_interrupt_handler,_receive
	FNCALL	_interrupt_handler,_tick
	FNCALL	_tick,_finish
	FNCALL	_tick,_scan
	FNCALL	intlevel2,_interrupt_handler
	global	intlevel2
	FNROOT	intlevel2
	global	_screen
psect	idataBANK0,class=CODE,space=0,delta=1,noexec
global __pidataBANK0
__pidataBANK0:
	file	"display.c"
	line	16

;initializer for _screen
	db	low(0FFh)
	global	_points
psect	mediumconst,class=MEDIUMCONST,space=0,reloc=2,noexec
global __pmediumconst
__pmediumconst:
	db	0
	file	"display.c"
	line	18
_points:
	dw	(0)&0ffffh
	dw	(064h)&0ffffh
	dw	(012Ch)&0ffffh
	dw	(01F4h)&0ffffh
	global __end_of_points
__end_of_points:
	global	_status
psect	mediumconst
	file	"display.c"
	line	17
_status:
		db	low(STR_1)
	db	high(STR_1)

		db	low(STR_2)
	db	high(STR_2)

		db	low(STR_3)
	db	high(STR_3)

		db	low(STR_4)
	db	high(STR_4)

	global __end_of_status
__end_of_status:
	global	_points
	global	_status
	global	_debounce
	global	_nout
	global	_width
	global	_prec
	global	_ready_ms
	global	_elapsed
	global	_flags
	global	_down
	global	_buf
	global	_old
	global	_game
	global	_records
	global	_pos
	global	_force
	global	_dbuf
	global	_TXREG
_TXREG	set	0xFAD
	global	_T2CON
_T2CON	set	0xFCA
	global	_INTCONbits
_INTCONbits	set	0xFF2
	global	_PIE1bits
_PIE1bits	set	0xF9D
	global	_PR2
_PR2	set	0xFCB
	global	_TMR2
_TMR2	set	0xFCC
	global	_RCONbits
_RCONbits	set	0xFD0
	global	_RCSTA
_RCSTA	set	0xFAB
	global	_TXSTA
_TXSTA	set	0xFAC
	global	_SPBRG
_SPBRG	set	0xFAF
	global	_SPBRGH
_SPBRGH	set	0xFB0
	global	_BAUDCONbits
_BAUDCONbits	set	0xFB8
	global	_TRISCbits
_TRISCbits	set	0xF94
	global	_INTCON2bits
_INTCON2bits	set	0xFF1
	global	_TRISB
_TRISB	set	0xF93
	global	_ADCON1
_ADCON1	set	0xFC1
	global	_OSCCON
_OSCCON	set	0xFD3
	global	_PORTB
_PORTB	set	0xF81
	global	_RCREG
_RCREG	set	0xFAE
	global	_PIR1bits
_PIR1bits	set	0xF9E
	global	_RCSTAbits
_RCSTAbits	set	0xFAB
	
STR_14:
	db	27
	db	91	;'['
	db	48	;'0'
	db	109	;'m'
	db	27
	db	91	;'['
	db	63	;'?'
	db	50	;'2'
	db	53	;'5'
	db	108	;'l'
	db	27
	db	91	;'['
	db	50	;'2'
	db	74	;'J'
	db	27
	db	91	;'['
	db	72	;'H'
	db	27
	db	91	;'['
	db	51	;'3'
	db	54	;'6'
	db	109	;'m'
	db	43
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	43
	db	13
	db	10
	db	124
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
	db	80	;'P'
	db	32
	db	73	;'I'
	db	32
	db	78	;'N'
	db	32
	db	66	;'B'
	db	32
	db	65	;'A'
	db	32
	db	76	;'L'
	db	32
	db	76	;'L'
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
	db	124
	db	13
	db	10
	db	43
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	43
	db	13
	db	10
	db	27
	db	91	;'['
	db	48	;'0'
	db	109	;'m'
	db	27
	db	91	;'['
	db	75	;'K'
	db	13
	db	10
	db	27
	db	91	;'['
	db	51	;'3'
	db	54	;'6'
	db	109	;'m'
	db	32
	db	32
	db	32
	db	32
	db	37
	db	115	;'s'
	db	27
	db	91	;'['
	db	48	;'0'
	db	109	;'m'
	db	27
	db	91	;'['
	db	75	;'K'
	db	13
	db	10
	db	13
	db	10
	db	32
	db	32
	db	32
	db	32
	db	83	;'S'
	db	67	;'C'
	db	79	;'O'
	db	82	;'R'
	db	69	;'E'
	db	32
	db	32
	db	32
	db	32
	db	32
	db	32
	db	32
	db	58	;':'
	db	13
	db	10
	db	13
	db	10
	db	32
	db	32
	db	32
	db	32
	db	37
	db	45
	db	49	;'1'
	db	50	;'2'
	db	115	;'s'
	db	58	;':'
	db	13
	db	10
	db	13
	db	10
	db	32
	db	32
	db	32
	db	32
	db	72	;'H'
	db	73	;'I'
	db	71	;'G'
	db	72	;'H'
	db	32
	db	83	;'S'
	db	67	;'C'
	db	79	;'O'
	db	82	;'R'
	db	69	;'E'
	db	32
	db	32
	db	58	;':'
	db	32
	db	37
	db	48	;'0'
	db	54	;'6'
	db	108	;'l'
	db	117	;'u'
	db	13
	db	10
	db	13
	db	10
	db	43
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	43
	db	13
	db	10
	db	32
	db	32
	db	32
	db	32
	db	72	;'H'
	db	79	;'O'
	db	76	;'L'
	db	69	;'E'
	db	32
	db	49	;'1'
	db	32
	db	32
	db	32
	db	32
	db	32
	db	32
	db	58	;':'
	db	32
	db	43
	db	37
	db	117	;'u'
	db	13
	db	10
	db	32
	db	32
	db	32
	db	32
	db	72	;'H'
	db	79	;'O'
	db	76	;'L'
	db	69	;'E'
	db	32
	db	50	;'2'
	db	32
	db	32
	db	32
	db	32
	db	32
	db	32
	db	58	;':'
	db	32
	db	43
	db	37
	db	117	;'u'
	db	13
	db	10
	db	32
	db	32
	db	32
	db	32
	db	72	;'H'
	db	79	;'O'
	db	76	;'L'
	db	69	;'E'
	db	32
	db	51	;'3'
	db	32
	db	32
	db	32
	db	32
	db	32
	db	32
	db	58	;':'
	db	32
	db	43
	db	37
	db	117	;'u'
	db	13
	db	10
	db	43
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	43
	db	13
	db	10
	db	13
	db	10
	db	32
	db	32
	db	32
	db	32
	db	83	;'S'
	db	84	;'T'
	db	65	;'A'
	db	84	;'T'
	db	85	;'U'
	db	83	;'S'
	db	32
	db	32
	db	32
	db	32
	db	32
	db	32
	db	58	;':'
	db	13
	db	10
	db	32
	db	32
	db	32
	db	32
	db	76	;'L'
	db	65	;'A'
	db	83	;'S'
	db	84	;'T'
	db	32
	db	69	;'E'
	db	86	;'V'
	db	69	;'E'
	db	78	;'N'
	db	84	;'T'
	db	32
	db	32
	db	58	;':'
	db	13
	db	10
	db	13
	db	10
	db	32
	db	32
	db	32
	db	32
	db	91	;'['
	db	81	;'Q'
	db	93	;']'
	db	32
	db	81	;'Q'
	db	117	;'u'
	db	105	;'i'
	db	116	;'t'
	db	32
	db	71	;'G'
	db	97	;'a'
	db	109	;'m'
	db	101	;'e'
	db	0
	
STR_7:
	db	27
	db	91	;'['
	db	48	;'0'
	db	109	;'m'
	db	27
	db	91	;'['
	db	63	;'?'
	db	50	;'2'
	db	53	;'5'
	db	108	;'l'
	db	27
	db	91	;'['
	db	50	;'2'
	db	74	;'J'
	db	27
	db	91	;'['
	db	72	;'H'
	db	27
	db	91	;'['
	db	51	;'3'
	db	54	;'6'
	db	109	;'m'
	db	43
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	43
	db	13
	db	10
	db	124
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
	db	80	;'P'
	db	32
	db	73	;'I'
	db	32
	db	78	;'N'
	db	32
	db	66	;'B'
	db	32
	db	65	;'A'
	db	32
	db	76	;'L'
	db	32
	db	76	;'L'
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
	db	124
	db	13
	db	10
	db	43
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	43
	db	13
	db	10
	db	27
	db	91	;'['
	db	48	;'0'
	db	109	;'m'
	db	27
	db	91	;'['
	db	75	;'K'
	db	13
	db	10
	db	32
	db	32
	db	32
	db	91	;'['
	db	49	;'1'
	db	93	;']'
	db	32
	db	67	;'C'
	db	76	;'L'
	db	65	;'A'
	db	83	;'S'
	db	83	;'S'
	db	73	;'I'
	db	67	;'C'
	db	32
	db	77	;'M'
	db	79	;'O'
	db	68	;'D'
	db	69	;'E'
	db	13
	db	10
	db	32
	db	32
	db	32
	db	32
	db	32
	db	32
	db	32
	db	37
	db	117	;'u'
	db	32
	db	76	;'L'
	db	105	;'i'
	db	118	;'v'
	db	101	;'e'
	db	115	;'s'
	db	32
	db	47
	db	32
	db	78	;'N'
	db	111	;'o'
	db	32
	db	84	;'T'
	db	105	;'i'
	db	109	;'m'
	db	101	;'e'
	db	32
	db	76	;'L'
	db	105	;'i'
	db	109	;'m'
	db	105	;'i'
	db	116	;'t'
	db	13
	db	10
	db	13
	db	10
	db	32
	db	32
	db	32
	db	91	;'['
	db	50	;'2'
	db	93	;']'
	db	32
	db	84	;'T'
	db	73	;'I'
	db	77	;'M'
	db	69	;'E'
	db	32
	db	65	;'A'
	db	84	;'T'
	db	84	;'T'
	db	65	;'A'
	db	67	;'C'
	db	75	;'K'
	db	13
	db	10
	db	32
	db	32
	db	32
	db	32
	db	32
	db	32
	db	32
	db	37
	db	117	;'u'
	db	32
	db	83	;'S'
	db	101	;'e'
	db	99	;'c'
	db	111	;'o'
	db	110	;'n'
	db	100	;'d'
	db	115	;'s'
	db	32
	db	47
	db	32
	db	85	;'U'
	db	110	;'n'
	db	108	;'l'
	db	105	;'i'
	db	109	;'m'
	db	105	;'i'
	db	116	;'t'
	db	101	;'e'
	db	100	;'d'
	db	32
	db	76	;'L'
	db	105	;'i'
	db	118	;'v'
	db	101	;'e'
	db	115	;'s'
	db	13
	db	10
	db	13
	db	10
	db	43
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	43
	db	13
	db	10
	db	13
	db	10
	db	83	;'S'
	db	101	;'e'
	db	108	;'l'
	db	101	;'e'
	db	99	;'c'
	db	116	;'t'
	db	32
	db	77	;'M'
	db	111	;'o'
	db	100	;'d'
	db	101	;'e'
	db	58	;':'
	db	32
	db	95	;'_'
	db	0
	
STR_8:
	db	27
	db	91	;'['
	db	48	;'0'
	db	109	;'m'
	db	27
	db	91	;'['
	db	63	;'?'
	db	50	;'2'
	db	53	;'5'
	db	108	;'l'
	db	27
	db	91	;'['
	db	50	;'2'
	db	74	;'J'
	db	27
	db	91	;'['
	db	72	;'H'
	db	27
	db	91	;'['
	db	51	;'3'
	db	49	;'1'
	db	109	;'m'
	db	43
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	43
	db	13
	db	10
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
	db	32
	db	71	;'G'
	db	65	;'A'
	db	77	;'M'
	db	69	;'E'
	db	32
	db	79	;'O'
	db	86	;'V'
	db	69	;'E'
	db	82	;'R'
	db	13
	db	10
	db	43
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	61	;'='
	db	43
	db	13
	db	10
	db	27
	db	91	;'['
	db	48	;'0'
	db	109	;'m'
	db	27
	db	91	;'['
	db	75	;'K'
	db	13
	db	10
	db	32
	db	32
	db	32
	db	32
	db	77	;'M'
	db	79	;'O'
	db	68	;'D'
	db	69	;'E'
	db	32
	db	32
	db	32
	db	32
	db	32
	db	32
	db	32
	db	32
	db	58	;':'
	db	32
	db	37
	db	115	;'s'
	db	13
	db	10
	db	32
	db	32
	db	32
	db	32
	db	70	;'F'
	db	73	;'I'
	db	78	;'N'
	db	65	;'A'
	db	76	;'L'
	db	32
	db	83	;'S'
	db	67	;'C'
	db	79	;'O'
	db	82	;'R'
	db	69	;'E'
	db	32
	db	58	;':'
	db	32
	db	37
	db	48	;'0'
	db	54	;'6'
	db	108	;'l'
	db	117	;'u'
	db	13
	db	10
	db	32
	db	32
	db	32
	db	32
	db	72	;'H'
	db	73	;'I'
	db	71	;'G'
	db	72	;'H'
	db	32
	db	83	;'S'
	db	67	;'C'
	db	79	;'O'
	db	82	;'R'
	db	69	;'E'
	db	32
	db	32
	db	58	;':'
	db	32
	db	37
	db	48	;'0'
	db	54	;'6'
	db	108	;'l'
	db	117	;'u'
	db	13
	db	10
	db	13
	db	10
	db	27
	db	91	;'['
	db	51	;'3'
	db	49	;'1'
	db	109	;'m'
	db	32
	db	32
	db	32
	db	32
	db	37
	db	115	;'s'
	db	13
	db	10
	db	27
	db	91	;'['
	db	51	;'3'
	db	51	;'3'
	db	109	;'m'
	db	32
	db	32
	db	32
	db	32
	db	37
	db	115	;'s'
	db	13
	db	10
	db	27
	db	91	;'['
	db	48	;'0'
	db	109	;'m'
	db	27
	db	91	;'['
	db	75	;'K'
	db	13
	db	10
	db	32
	db	32
	db	32
	db	32
	db	82	;'R'
	db	101	;'e'
	db	116	;'t'
	db	117	;'u'
	db	114	;'r'
	db	110	;'n'
	db	105	;'i'
	db	110	;'n'
	db	103	;'g'
	db	32
	db	116	;'t'
	db	111	;'o'
	db	32
	db	109	;'m'
	db	101	;'e'
	db	110	;'n'
	db	117	;'u'
	db	32
	db	105	;'i'
	db	110	;'n'
	db	32
	db	37
	db	117	;'u'
	db	32
	db	115	;'s'
	db	101	;'e'
	db	99	;'c'
	db	111	;'o'
	db	110	;'n'
	db	100	;'d'
	db	115	;'s'
	db	46
	db	46
	db	46
	db	0
	
STR_25:
	db	27
	db	91	;'['
	db	50	;'2'
	db	48	;'0'
	db	59	;';'
	db	49	;'1'
	db	57	;'9'
	db	72	;'H'
	db	27
	db	91	;'['
	db	51	;'3'
	db	49	;'1'
	db	109	;'m'
	db	66	;'B'
	db	65	;'A'
	db	76	;'L'
	db	76	;'L'
	db	32
	db	76	;'L'
	db	79	;'O'
	db	83	;'S'
	db	84	;'T'
	db	33
	db	37
	db	115	;'s'
	db	27
	db	91	;'['
	db	48	;'0'
	db	109	;'m'
	db	27
	db	91	;'['
	db	75	;'K'
	db	0
	
STR_28:
	db	27
	db	91	;'['
	db	50	;'2'
	db	48	;'0'
	db	59	;';'
	db	49	;'1'
	db	57	;'9'
	db	72	;'H'
	db	27
	db	91	;'['
	db	51	;'3'
	db	50	;'2'
	db	109	;'m'
	db	43
	db	37
	db	117	;'u'
	db	32
	db	80	;'P'
	db	79	;'O'
	db	73	;'I'
	db	78	;'N'
	db	84	;'T'
	db	83	;'S'
	db	33
	db	27
	db	91	;'['
	db	48	;'0'
	db	109	;'m'
	db	27
	db	91	;'['
	db	75	;'K'
	db	0
	
STR_21:
	db	27
	db	91	;'['
	db	57	;'9'
	db	59	;';'
	db	49	;'1'
	db	57	;'9'
	db	72	;'H'
	db	37
	db	115	;'s'
	db	37
	db	48	;'0'
	db	50	;'2'
	db	117	;'u'
	db	58	;':'
	db	37
	db	48	;'0'
	db	50	;'2'
	db	117	;'u'
	db	27
	db	91	;'['
	db	48	;'0'
	db	109	;'m'
	db	27
	db	91	;'['
	db	75	;'K'
	db	0
	
STR_17:
	db	27
	db	91	;'['
	db	55	;'7'
	db	59	;';'
	db	49	;'1'
	db	57	;'9'
	db	72	;'H'
	db	27
	db	91	;'['
	db	51	;'3'
	db	51	;'3'
	db	109	;'m'
	db	37
	db	48	;'0'
	db	54	;'6'
	db	108	;'l'
	db	117	;'u'
	db	27
	db	91	;'['
	db	48	;'0'
	db	109	;'m'
	db	27
	db	91	;'['
	db	75	;'K'
	db	0
	
STR_3:
	db	66	;'B'
	db	65	;'A'
	db	76	;'L'
	db	76	;'L'
	db	32
	db	82	;'R'
	db	69	;'E'
	db	84	;'T'
	db	85	;'U'
	db	82	;'R'
	db	78	;'N'
	db	73	;'I'
	db	78	;'N'
	db	71	;'G'
	db	46
	db	46
	db	46
	db	0
	
STR_29:
	db	27
	db	91	;'['
	db	50	;'2'
	db	48	;'0'
	db	59	;';'
	db	49	;'1'
	db	57	;'9'
	db	72	;'H'
	db	45
	db	45
	db	27
	db	91	;'['
	db	48	;'0'
	db	109	;'m'
	db	27
	db	91	;'['
	db	75	;'K'
	db	0
	
STR_24:
	db	27
	db	91	;'['
	db	49	;'1'
	db	57	;'9'
	db	59	;';'
	db	49	;'1'
	db	57	;'9'
	db	72	;'H'
	db	37
	db	115	;'s'
	db	27
	db	91	;'['
	db	48	;'0'
	db	109	;'m'
	db	27
	db	91	;'['
	db	75	;'K'
	db	0
	
STR_1:
	db	82	;'R'
	db	69	;'E'
	db	65	;'A'
	db	68	;'D'
	db	89	;'Y'
	db	32
	db	84	;'T'
	db	79	;'O'
	db	32
	db	76	;'L'
	db	65	;'A'
	db	85	;'U'
	db	78	;'N'
	db	67	;'C'
	db	72	;'H'
	db	33
	db	0
	
STR_12:
	db	78	;'N'
	db	69	;'E'
	db	87	;'W'
	db	32
	db	72	;'H'
	db	73	;'I'
	db	71	;'G'
	db	72	;'H'
	db	32
	db	83	;'S'
	db	67	;'C'
	db	79	;'O'
	db	82	;'R'
	db	69	;'E'
	db	33
	db	0
	
STR_4:
	db	66	;'B'
	db	65	;'A'
	db	76	;'L'
	db	76	;'L'
	db	32
	db	67	;'C'
	db	79	;'O'
	db	76	;'L'
	db	76	;'L'
	db	69	;'E'
	db	67	;'C'
	db	84	;'T'
	db	69	;'E'
	db	68	;'D'
	db	0
	
STR_5:
	db	67	;'C'
	db	76	;'L'
	db	65	;'A'
	db	83	;'S'
	db	83	;'S'
	db	73	;'I'
	db	67	;'C'
	db	32
	db	77	;'M'
	db	79	;'O'
	db	68	;'D'
	db	69	;'E'
	db	0
	
STR_2:
	db	66	;'B'
	db	65	;'A'
	db	76	;'L'
	db	76	;'L'
	db	32
	db	73	;'I'
	db	78	;'N'
	db	32
	db	80	;'P'
	db	76	;'L'
	db	65	;'A'
	db	89	;'Y'
	db	0
	
STR_6:
	db	84	;'T'
	db	73	;'I'
	db	77	;'M'
	db	69	;'E'
	db	32
	db	65	;'A'
	db	84	;'T'
	db	84	;'T'
	db	65	;'A'
	db	67	;'C'
	db	75	;'K'
	db	0
	
STR_9:
	db	84	;'T'
	db	73	;'I'
	db	77	;'M'
	db	69	;'E'
	db	39
	db	83	;'S'
	db	32
	db	85	;'U'
	db	80	;'P'
	db	33
	db	0
	
STR_10:
	db	66	;'B'
	db	65	;'A'
	db	76	;'L'
	db	76	;'L'
	db	32
	db	76	;'L'
	db	79	;'O'
	db	83	;'S'
	db	84	;'T'
	db	33
	db	0
	
STR_11:
	db	71	;'G'
	db	65	;'A'
	db	77	;'M'
	db	69	;'E'
	db	32
	db	69	;'E'
	db	78	;'N'
	db	68	;'D'
	db	69	;'E'
	db	68	;'D'
	db	0
	
STR_16:
	db	84	;'T'
	db	73	;'I'
	db	77	;'M'
	db	69	;'E'
	db	32
	db	76	;'L'
	db	69	;'E'
	db	70	;'F'
	db	84	;'T'
	db	0
	
STR_26:
	db	32
	db	45
	db	49	;'1'
	db	32
	db	76	;'L'
	db	73	;'I'
	db	70	;'F'
	db	69	;'E'
	db	0
	
STR_18:
	db	27
	db	91	;'['
	db	57	;'9'
	db	59	;';'
	db	49	;'1'
	db	57	;'9'
	db	72	;'H'
	db	0
	
STR_30:
	db	40
	db	110	;'n'
	db	117	;'u'
	db	108	;'l'
	db	108	;'l'
	db	41
	db	0
	
STR_19:
	db	91	;'['
	db	37
	db	99	;'c'
	db	93	;']'
	db	32
	db	0
	
STR_15:
	db	76	;'L'
	db	73	;'I'
	db	86	;'V'
	db	69	;'E'
	db	83	;'S'
	db	0
	
STR_22:
	db	27
	db	91	;'['
	db	51	;'3'
	db	49	;'1'
	db	109	;'m'
	db	0
	
STR_23:
	db	27
	db	91	;'['
	db	51	;'3'
	db	54	;'6'
	db	109	;'m'
	db	0
STR_20	equ	STR_28+24
STR_13	equ	STR_19+5
STR_27	equ	STR_19+5
; #config settings
	config pad_punits      = on
	config apply_mask      = off
	config ignore_cmsgs    = off
	config default_configs = off
	config default_idlocs  = off
	config OSC = "INTIO67"
	config FCMEN = "OFF"
	config IESO = "OFF"
	config PWRT = "ON"
	config BOREN = "ON"
	config BORV = "3"
	config WDT = "OFF"
	config PBADEN = "OFF"
	config MCLRE = "ON"
	config LVP = "OFF"
	config XINST = "OFF"
	file	"Pinball.s"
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
_debounce:
       ds      8
_nout:
       ds      2
_width:
       ds      2
_prec:
       ds      2
_ready_ms:
       ds      2
_elapsed:
       ds      2
_flags:
       ds      1
_down:
       ds      1
psect	bssBANK0,class=BANK0,space=1,noexec,lowdata
global __pbssBANK0
__pbssBANK0:
_old:
       ds      16
	global	_game
_game:
       ds      16
_records:
       ds      12
_pos:
       ds      2
_force:
       ds      1
_dbuf:
       ds      32
psect	dataBANK0,class=BANK0,space=1,noexec,lowdata
global __pdataBANK0
__pdataBANK0:
	file	"display.c"
	line	16
_screen:
       ds      1
psect	bssBIGRAM,class=BIGRAM,space=1,noexec
global __pbssBIGRAM
__pbssBIGRAM:
_buf:
       ds      480
	file	"Pinball.s"
	line	#
psect	cinit
; Initialize objects allocated to BANK0 (1 bytes)
	global __pidataBANK0
	; load TBLPTR registers with __pidataBANK0
	movlw	low (__pidataBANK0)
	movwf	tblptrl
	movlw	high(__pidataBANK0)
	movwf	tblptrh
	movlw	low highword(__pidataBANK0)
	movwf	tblptru
	tblrd*+ ;fetch initializer
	movff	tablat, __pdataBANK0+0		
	line	#
; Clear objects allocated to BIGRAM (480 bytes)
	global __pbssBIGRAM
lfsr	0,__pbssBIGRAM
lfsr	1,480
clear_0:
clrf	postinc0,c
movf	postdec1,w
movf	fsr1l,w
bnz	clear_0
movf	fsr1h,w
bnz	clear_0
; Clear objects allocated to BANK0 (79 bytes)
	global __pbssBANK0
lfsr	0,__pbssBANK0
movlw	79
clear_1:
clrf	postinc0,c
decf	wreg
bnz	clear_1
; Clear objects allocated to COMRAM (20 bytes)
	global __pbssCOMRAM
lfsr	0,__pbssCOMRAM
movlw	20
clear_2:
clrf	postinc0,c
decf	wreg
bnz	clear_2
psect cinit,class=CODE,delta=1
global end_of_initialization,__end_of__initialization

;End of C runtime variable initialization code

end_of_initialization:
__end_of__initialization:
	bcf int$flags,0,c ;clear compiler interrupt flag (level 1)
	bcf int$flags,1,c ;clear compiler interrupt flag (level 2)
	GLOBAL	__Lmediumconst
	movlw	low highword(__Lmediumconst)
	movwf	tblptru
movlb 0
goto _main	;jump to C main() function
psect	cstackBANK1,class=BANK1,space=1,noexec,lowdata
global __pcstackBANK1
__pcstackBANK1:
	global	_display$624
_display$624:	; 2 bytes @ 0x0
	ds   2
	global	_display$635
_display$635:	; 2 bytes @ 0x2
	ds   2
	global	_display$636
_display$636:	; 2 bytes @ 0x4
	ds   2
	global	_display$637
_display$637:	; 2 bytes @ 0x6
	ds   2
	global	_display$642
_display$642:	; 2 bytes @ 0x8
	ds   2
	global	_display$648
_display$648:	; 2 bytes @ 0xA
	ds   2
	global	_display$654
_display$654:	; 2 bytes @ 0xC
	ds   2
	global	_display$660
_display$660:	; 2 bytes @ 0xE
	ds   2
	global	display@mode
display@mode:	; 2 bytes @ 0x10
	ds   2
	global	display@n
display@n:	; 2 bytes @ 0x12
	ds   2
	global	display@i
display@i:	; 2 bytes @ 0x14
	ds   2
	global	display@g
display@g:	; 16 bytes @ 0x16
	ds   16
psect	cstackBANK0,class=BANK0,space=1,noexec,lowdata
global __pcstackBANK0
__pcstackBANK0:
	global	sprintf@ret
sprintf@ret:	; 2 bytes @ 0x0
	ds   2
	global	sprintf@ap
sprintf@ap:	; 1 bytes @ 0x2
	ds   1
	global	sprintf@f
sprintf@f:	; 11 bytes @ 0x3
	ds   11
??_display:	; 1 bytes @ 0xE
	ds   2
psect	cstackCOMRAM,class=COMRAM,space=1,noexec,lowdata
global __pcstackCOMRAM
__pcstackCOMRAM:
?_display:	; 1 bytes @ 0x0
?_putch:	; 1 bytes @ 0x0
?_receive:	; 1 bytes @ 0x0
?_interrupt_handler:	; 1 bytes @ 0x0
?_main:	; 1 bytes @ 0x0
?_scan:	; 1 bytes @ 0x0
?_finish:	; 1 bytes @ 0x0
putch@c:	; 1 bytes @ 0x0
	global	_receive$416
_receive$416:	; 2 bytes @ 0x0
??_receive:	; 1 bytes @ 0x0
??_scan:	; 1 bytes @ 0x0
??_finish:	; 1 bytes @ 0x0
	ds   1
	global	scan@raw
scan@raw:	; 1 bytes @ 0x1
	ds   1
	global	receive@bad
receive@bad:	; 1 bytes @ 0x2
	global	scan@edges
scan@edges:	; 1 bytes @ 0x2
	ds   1
	global	receive@key
receive@key:	; 1 bytes @ 0x3
	global	scan@bit
scan@bit:	; 1 bytes @ 0x3
	ds   1
	global	scan@i
scan@i:	; 1 bytes @ 0x4
	ds   1
?_tick:	; 1 bytes @ 0x5
	global	tick@key
tick@key:	; 1 bytes @ 0x5
	ds   1
	global	tick@port
tick@port:	; 1 bytes @ 0x6
??_tick:	; 1 bytes @ 0x6
	ds   1
	global	_tick$518
_tick$518:	; 1 bytes @ 0x7
	ds   1
	global	_tick$520
_tick$520:	; 1 bytes @ 0x8
	ds   1
	global	tick@raw
tick@raw:	; 1 bytes @ 0x9
	ds   1
	global	tick@i
tick@i:	; 1 bytes @ 0xA
	ds   1
	global	tick@hit
tick@hit:	; 1 bytes @ 0xB
	ds   1
??_interrupt_handler:	; 1 bytes @ 0xC
	ds   6
?_fputc:	; 2 bytes @ 0x12
	global	?_strlen
?_strlen:	; 2 bytes @ 0x12
	global	?___lwdiv
?___lwdiv:	; 2 bytes @ 0x12
	global	?___lwmod
?___lwmod:	; 2 bytes @ 0x12
	global	?_read_prec_or_width
?_read_prec_or_width:	; 2 bytes @ 0x12
	global	?___lldiv
?___lldiv:	; 4 bytes @ 0x12
	global	?___llmod
?___llmod:	; 4 bytes @ 0x12
	global	read_prec_or_width@fmt
read_prec_or_width@fmt:	; 1 bytes @ 0x12
	global	strlen@s
strlen@s:	; 1 bytes @ 0x12
	global	___lwdiv@dividend
___lwdiv@dividend:	; 2 bytes @ 0x12
	global	___lwmod@dividend
___lwmod@dividend:	; 2 bytes @ 0x12
	global	fputc@c
fputc@c:	; 2 bytes @ 0x12
	global	___lldiv@dividend
___lldiv@dividend:	; 4 bytes @ 0x12
	global	___llmod@dividend
___llmod@dividend:	; 4 bytes @ 0x12
??_putch:	; 1 bytes @ 0x12
	ds   1
	global	read_prec_or_width@ap
read_prec_or_width@ap:	; 1 bytes @ 0x13
	ds   1
	global	fputc@fp
fputc@fp:	; 1 bytes @ 0x14
	global	strlen@a
strlen@a:	; 1 bytes @ 0x14
	global	___lwdiv@divisor
___lwdiv@divisor:	; 2 bytes @ 0x14
	global	___lwmod@divisor
___lwmod@divisor:	; 2 bytes @ 0x14
??_strlen:	; 1 bytes @ 0x14
??_read_prec_or_width:	; 1 bytes @ 0x14
	ds   1
??_fputc:	; 1 bytes @ 0x15
	ds   1
	global	___lwdiv@counter
___lwdiv@counter:	; 1 bytes @ 0x16
	global	___lwmod@counter
___lwmod@counter:	; 1 bytes @ 0x16
	global	read_prec_or_width@c
read_prec_or_width@c:	; 1 bytes @ 0x16
	global	___lldiv@divisor
___lldiv@divisor:	; 4 bytes @ 0x16
	global	___llmod@divisor
___llmod@divisor:	; 4 bytes @ 0x16
??___lwdiv:	; 1 bytes @ 0x16
??___lwmod:	; 1 bytes @ 0x16
	ds   1
	global	___lwdiv@quotient
___lwdiv@quotient:	; 2 bytes @ 0x17
	global	read_prec_or_width@n
read_prec_or_width@n:	; 2 bytes @ 0x17
	ds   3
?_fputs:	; 2 bytes @ 0x1A
	global	?_ctoa
?_ctoa:	; 2 bytes @ 0x1A
	global	?_stoa
?_stoa:	; 2 bytes @ 0x1A
	global	___llmod@counter
___llmod@counter:	; 1 bytes @ 0x1A
	global	ctoa@fp
ctoa@fp:	; 1 bytes @ 0x1A
	global	stoa@fp
stoa@fp:	; 1 bytes @ 0x1A
	global	fputs@s
fputs@s:	; 1 bytes @ 0x1A
	global	___lldiv@quotient
___lldiv@quotient:	; 4 bytes @ 0x1A
??___lldiv:	; 1 bytes @ 0x1A
??___llmod:	; 1 bytes @ 0x1A
	ds   1
	global	ctoa@c
ctoa@c:	; 1 bytes @ 0x1B
	global	fputs@fp
fputs@fp:	; 1 bytes @ 0x1B
	global	stoa@s
stoa@s:	; 2 bytes @ 0x1B
	ds   1
	global	fputs@c
fputs@c:	; 1 bytes @ 0x1C
??_fputs:	; 1 bytes @ 0x1C
??_ctoa:	; 1 bytes @ 0x1C
	ds   1
	global	ctoa@l
ctoa@l:	; 2 bytes @ 0x1D
	global	fputs@i
fputs@i:	; 2 bytes @ 0x1D
??_stoa:	; 1 bytes @ 0x1D
	ds   1
	global	___lldiv@counter
___lldiv@counter:	; 1 bytes @ 0x1E
	ds   1
	global	?_pad
?_pad:	; 2 bytes @ 0x1F
	global	pad@fp
pad@fp:	; 1 bytes @ 0x1F
	global	ctoa@w
ctoa@w:	; 2 bytes @ 0x1F
	global	stoa@p
stoa@p:	; 2 bytes @ 0x1F
	ds   1
	global	pad@buf
pad@buf:	; 1 bytes @ 0x20
	ds   1
	global	pad@p
pad@p:	; 2 bytes @ 0x21
	global	stoa@w
stoa@w:	; 2 bytes @ 0x21
	ds   2
	global	stoa@cp
stoa@cp:	; 2 bytes @ 0x23
??_pad:	; 1 bytes @ 0x23
	ds   1
	global	pad@i
pad@i:	; 2 bytes @ 0x24
	ds   1
	global	stoa@l
stoa@l:	; 2 bytes @ 0x25
	ds   1
	global	?_utoa
?_utoa:	; 2 bytes @ 0x26
	global	utoa@fp
utoa@fp:	; 1 bytes @ 0x26
	ds   1
	global	utoa@d
utoa@d:	; 4 bytes @ 0x27
	ds   4
	global	utoa@p
utoa@p:	; 1 bytes @ 0x2B
??_utoa:	; 1 bytes @ 0x2B
	ds   1
	global	utoa@w
utoa@w:	; 2 bytes @ 0x2C
	ds   2
	global	utoa@i
utoa@i:	; 2 bytes @ 0x2E
	ds   2
	global	?_vfpfcnvrt
?_vfpfcnvrt:	; 2 bytes @ 0x30
	global	vfpfcnvrt@fp
vfpfcnvrt@fp:	; 1 bytes @ 0x30
	ds   1
	global	vfpfcnvrt@fmt
vfpfcnvrt@fmt:	; 1 bytes @ 0x31
	ds   1
	global	vfpfcnvrt@ap
vfpfcnvrt@ap:	; 2 bytes @ 0x32
	ds   2
??_vfpfcnvrt:	; 1 bytes @ 0x34
	ds   2
	global	vfpfcnvrt@convarg
vfpfcnvrt@convarg:	; 4 bytes @ 0x36
	ds   4
	global	vfpfcnvrt@done
vfpfcnvrt@done:	; 1 bytes @ 0x3A
	ds   1
	global	vfpfcnvrt@c
vfpfcnvrt@c:	; 1 bytes @ 0x3B
	ds   1
	global	vfpfcnvrt@cp
vfpfcnvrt@cp:	; 2 bytes @ 0x3C
	ds   2
	global	?_vfprintf
?_vfprintf:	; 2 bytes @ 0x3E
	global	vfprintf@fp
vfprintf@fp:	; 1 bytes @ 0x3E
	ds   1
	global	vfprintf@fmt
vfprintf@fmt:	; 2 bytes @ 0x3F
	ds   2
	global	vfprintf@ap
vfprintf@ap:	; 1 bytes @ 0x41
	ds   1
	global	vfprintf@cfmt
vfprintf@cfmt:	; 2 bytes @ 0x42
??_vfprintf:	; 1 bytes @ 0x42
	ds   2
	global	?_sprintf
?_sprintf:	; 2 bytes @ 0x44
	global	sprintf@s
sprintf@s:	; 2 bytes @ 0x44
	ds   2
	global	sprintf@fmt
sprintf@fmt:	; 2 bytes @ 0x46
	ds   18
??_sprintf:	; 1 bytes @ 0x58
??_main:	; 1 bytes @ 0x58
;!
;!Data Sizes:
;!    Strings     1444
;!    Constant    16
;!    Data        1
;!    BSS         579
;!    Persistent  0
;!    Stack       0
;!
;!Auto Spaces:
;!    Space          Size  Autos    Used
;!    COMRAM          126     88     108
;!    BANK0           128     16      96
;!    BANK1           256     38      38
;!    BANK2           256      0       0
;!    BANK3           256      0       0
;!    BANK4           256      0       0
;!    BANK5           256      0       0

;!
;!Pointer List with Targets:
;!
;!    ctoa@fp	PTR struct _IO_FILE size(1) Largest target is 11
;!		 -> sprintf@f(BANK0[11]), 
;!
;!    display$624	PTR const unsigned char  size(2) Largest target is 13
;!		 -> STR_5(CODE[13]), STR_6(CODE[12]), 
;!
;!    display$635	PTR const unsigned char  size(2) Largest target is 16
;!		 -> STR_12(CODE[16]), STR_13(CODE[1]), 
;!
;!    display$636	PTR const unsigned char  size(2) Largest target is 11
;!		 -> STR_10(CODE[11]), STR_11(CODE[11]), STR_9(CODE[11]), 
;!
;!    display$637	PTR const unsigned char  size(2) Largest target is 11
;!		 -> STR_10(CODE[11]), STR_11(CODE[11]), 
;!
;!    display$642	PTR const unsigned char  size(2) Largest target is 10
;!		 -> STR_15(CODE[6]), STR_16(CODE[10]), 
;!
;!    display$654	PTR const unsigned char  size(2) Largest target is 6
;!		 -> STR_22(CODE[6]), STR_23(CODE[6]), 
;!
;!    display$660	PTR const unsigned char  size(2) Largest target is 9
;!		 -> STR_26(CODE[9]), STR_27(CODE[1]), 
;!
;!    display@mode	PTR const unsigned char  size(2) Largest target is 13
;!		 -> STR_5(CODE[13]), STR_6(CODE[12]), 
;!
;!    f$.$buffer	PTR unsigned char  size(2) Largest target is 480
;!		 -> buf(BIGRAM[480]), 
;!
;!    f$.$source	PTR const unsigned char  size(2) Largest target is 0
;!
;!    fputc@fp	PTR struct _IO_FILE size(1) Largest target is 11
;!		 -> sprintf@f(BANK0[11]), 
;!
;!    fputc@fp$.$buffer	PTR unsigned char  size(2) Largest target is 480
;!		 -> buf(BIGRAM[480]), 
;!
;!    fputc@fp$.$source	PTR const unsigned char  size(2) Largest target is 0
;!
;!    fputs@fp	PTR struct _IO_FILE size(1) Largest target is 11
;!		 -> sprintf@f(BANK0[11]), 
;!
;!    fputs@s	PTR const unsigned char  size(1) Largest target is 32
;!		 -> dbuf(BANK0[32]), 
;!
;!    pad@buf	PTR unsigned char  size(1) Largest target is 32
;!		 -> dbuf(BANK0[32]), 
;!
;!    pad@fp	PTR struct _IO_FILE size(1) Largest target is 11
;!		 -> sprintf@f(BANK0[11]), 
;!
;!    read_prec_or_width@ap	PTR PTR void [1] size(1) Largest target is 1
;!		 -> sprintf@ap(BANK0[1]), 
;!
;!    read_prec_or_width@fmt	PTR PTR const unsigned char  size(1) Largest target is 2
;!		 -> vfprintf@cfmt(COMRAM[2]), 
;!
;!    S1100$buffer	PTR unsigned char  size(2) Largest target is 480
;!		 -> buf(BIGRAM[480]), 
;!
;!    S1100$source	PTR const unsigned char  size(2) Largest target is 0
;!
;!    sprintf@ap	PTR void [1] size(1) Largest target is 2
;!		 -> ?_sprintf(COMRAM[2]), 
;!
;!    sprintf@fmt	PTR const unsigned char  size(2) Largest target is 464
;!		 -> STR_14(CODE[464]), STR_17(CODE[25]), STR_18(CODE[8]), STR_19(CODE[6]), 
;!		 -> STR_20(CODE[8]), STR_21(CODE[26]), STR_24(CODE[18]), STR_25(CODE[33]), 
;!		 -> STR_28(CODE[32]), STR_29(CODE[18]), STR_7(CODE[339]), STR_8(CODE[294]), 
;!
;!    sprintf@s	PTR unsigned char  size(2) Largest target is 480
;!		 -> buf(BIGRAM[480]), 
;!
;!    status	const PTR const unsigned char [4] size(2) Largest target is 18
;!		 -> STR_1(CODE[17]), STR_2(CODE[13]), STR_3(CODE[18]), STR_4(CODE[15]), 
;!
;!    stoa@cp	PTR unsigned char  size(2) Largest target is 18
;!		 -> ?_sprintf(COMRAM[2]), STR_1(CODE[17]), STR_10(CODE[11]), STR_11(CODE[11]), 
;!		 -> STR_12(CODE[16]), STR_13(CODE[1]), STR_15(CODE[6]), STR_16(CODE[10]), 
;!		 -> STR_2(CODE[13]), STR_22(CODE[6]), STR_23(CODE[6]), STR_26(CODE[9]), 
;!		 -> STR_27(CODE[1]), STR_3(CODE[18]), STR_30(CODE[7]), STR_4(CODE[15]), 
;!		 -> STR_5(CODE[13]), STR_6(CODE[12]), STR_9(CODE[11]), 
;!
;!    stoa@fp	PTR struct _IO_FILE size(1) Largest target is 11
;!		 -> sprintf@f(BANK0[11]), 
;!
;!    stoa@s	PTR unsigned char  size(2) Largest target is 18
;!		 -> ?_sprintf(COMRAM[2]), STR_1(CODE[17]), STR_10(CODE[11]), STR_11(CODE[11]), 
;!		 -> STR_12(CODE[16]), STR_13(CODE[1]), STR_15(CODE[6]), STR_16(CODE[10]), 
;!		 -> STR_2(CODE[13]), STR_22(CODE[6]), STR_23(CODE[6]), STR_26(CODE[9]), 
;!		 -> STR_27(CODE[1]), STR_3(CODE[18]), STR_4(CODE[15]), STR_5(CODE[13]), 
;!		 -> STR_6(CODE[12]), STR_9(CODE[11]), 
;!
;!    strlen@a	PTR const unsigned char  size(1) Largest target is 32
;!		 -> dbuf(BANK0[32]), 
;!
;!    strlen@s	PTR const unsigned char  size(1) Largest target is 32
;!		 -> dbuf(BANK0[32]), 
;!
;!    utoa@fp	PTR struct _IO_FILE size(1) Largest target is 11
;!		 -> sprintf@f(BANK0[11]), 
;!
;!    vfpfcnvrt@ap	PTR PTR void  size(2) Largest target is 1
;!		 -> sprintf@ap(BANK0[1]), 
;!
;!    vfpfcnvrt@cp	PTR unsigned char  size(2) Largest target is 464
;!		 -> STR_14(CODE[464]), STR_17(CODE[25]), STR_18(CODE[8]), STR_19(CODE[6]), 
;!		 -> STR_20(CODE[8]), STR_21(CODE[26]), STR_24(CODE[18]), STR_25(CODE[33]), 
;!		 -> STR_28(CODE[32]), STR_29(CODE[18]), STR_7(CODE[339]), STR_8(CODE[294]), 
;!
;!    vfpfcnvrt@fmt	PTR PTR unsigned char  size(1) Largest target is 2
;!		 -> vfprintf@cfmt(COMRAM[2]), 
;!
;!    vfpfcnvrt@fp	PTR struct _IO_FILE size(1) Largest target is 11
;!		 -> sprintf@f(BANK0[11]), 
;!
;!    vfprintf@ap	PTR PTR void  size(1) Largest target is 1
;!		 -> sprintf@ap(BANK0[1]), 
;!
;!    vfprintf@cfmt	PTR unsigned char  size(2) Largest target is 464
;!		 -> STR_14(CODE[464]), STR_17(CODE[25]), STR_18(CODE[8]), STR_19(CODE[6]), 
;!		 -> STR_20(CODE[8]), STR_21(CODE[26]), STR_24(CODE[18]), STR_25(CODE[33]), 
;!		 -> STR_28(CODE[32]), STR_29(CODE[18]), STR_7(CODE[339]), STR_8(CODE[294]), 
;!
;!    vfprintf@fmt	PTR const unsigned char  size(2) Largest target is 464
;!		 -> STR_14(CODE[464]), STR_17(CODE[25]), STR_18(CODE[8]), STR_19(CODE[6]), 
;!		 -> STR_20(CODE[8]), STR_21(CODE[26]), STR_24(CODE[18]), STR_25(CODE[33]), 
;!		 -> STR_28(CODE[32]), STR_29(CODE[18]), STR_7(CODE[339]), STR_8(CODE[294]), 
;!
;!    vfprintf@fp	PTR struct _IO_FILE size(1) Largest target is 11
;!		 -> sprintf@f(BANK0[11]), 
;!


;!
;!Critical Paths under _main in COMRAM
;!
;!    _display->_sprintf
;!    _sprintf->_vfprintf
;!    _vfprintf->_vfpfcnvrt
;!    _vfpfcnvrt->_utoa
;!    _utoa->_pad
;!    _pad->_fputs
;!    _fputs->_fputc
;!    _stoa->_fputc
;!    _ctoa->_fputc
;!
;!Critical Paths under _interrupt_handler in COMRAM
;!
;!    _interrupt_handler->_tick
;!    _tick->_scan
;!
;!Critical Paths under _main in BANK0
;!
;!    _main->_display
;!    _display->_sprintf
;!
;!Critical Paths under _interrupt_handler in BANK0
;!
;!    None.
;!
;!Critical Paths under _main in BANK1
;!
;!    _main->_display
;!
;!Critical Paths under _interrupt_handler in BANK1
;!
;!    None.
;!
;!Critical Paths under _main in BANK2
;!
;!    None.
;!
;!Critical Paths under _interrupt_handler in BANK2
;!
;!    None.
;!
;!Critical Paths under _main in BANK3
;!
;!    None.
;!
;!Critical Paths under _interrupt_handler in BANK3
;!
;!    None.
;!
;!Critical Paths under _main in BANK4
;!
;!    None.
;!
;!Critical Paths under _interrupt_handler in BANK4
;!
;!    None.
;!
;!Critical Paths under _main in BANK5
;!
;!    None.
;!
;!Critical Paths under _interrupt_handler in BANK5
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
;! (0) _main                                                 0     0      0    8367
;!                            _display
;! ---------------------------------------------------------------------------------
;! (1) _display                                             40    40      0    8367
;!                                             14 BANK0      2     2      0
;!                                              0 BANK1     38    38      0
;!                            ___lwdiv
;!                            ___lwmod
;!                            _sprintf
;! ---------------------------------------------------------------------------------
;! (2) _sprintf                                             34    14     20    6303
;!                                             68 COMRAM    20     0     20
;!                                              0 BANK0     14    14      0
;!                            ___lwdiv (ARG)
;!                            ___lwmod (ARG)
;!                           _vfprintf
;! ---------------------------------------------------------------------------------
;! (3) _vfprintf                                             6     2      4    5877
;!                                             62 COMRAM     6     2      4
;!                          _vfpfcnvrt
;! ---------------------------------------------------------------------------------
;! (4) _vfpfcnvrt                                           14    10      4    5611
;!                                             48 COMRAM    14    10      4
;!                               _ctoa
;!                              _fputc
;!                 _read_prec_or_width
;!                               _stoa
;!                               _utoa
;! ---------------------------------------------------------------------------------
;! (5) _utoa                                                10     5      5    2208
;!                                             38 COMRAM    10     5      5
;!                            ___lldiv
;!                            ___llmod
;!                                _pad
;! ---------------------------------------------------------------------------------
;! (6) _pad                                                  7     3      4    1355
;!                                             31 COMRAM     7     3      4
;!                              _fputc
;!                              _fputs
;!                             _strlen
;! ---------------------------------------------------------------------------------
;! (7) _strlen                                               3     1      2     133
;!                                             18 COMRAM     3     1      2
;! ---------------------------------------------------------------------------------
;! (7) _fputs                                                5     3      2     523
;!                                             26 COMRAM     5     3      2
;!                              _fputc
;! ---------------------------------------------------------------------------------
;! (6) ___llmod                                              9     1      8     238
;!                                             18 COMRAM     9     1      8
;! ---------------------------------------------------------------------------------
;! (6) ___lldiv                                             13     5      8     247
;!                                             18 COMRAM    13     5      8
;! ---------------------------------------------------------------------------------
;! (5) _stoa                                                13    10      3     869
;!                                             26 COMRAM    13    10      3
;!                              _fputc
;! ---------------------------------------------------------------------------------
;! (5) _read_prec_or_width                                   7     5      2     266
;!                                             18 COMRAM     7     5      2
;! ---------------------------------------------------------------------------------
;! (5) _ctoa                                                 7     5      2     671
;!                                             26 COMRAM     7     5      2
;!                              _fputc
;! ---------------------------------------------------------------------------------
;! (8) _fputc                                                8     5      3     371
;!                                             18 COMRAM     8     5      3
;!                              _putch
;! ---------------------------------------------------------------------------------
;! (9) _putch                                                1     1      0       0
;! ---------------------------------------------------------------------------------
;! (2) ___lwmod                                              5     1      4     238
;!                                             18 COMRAM     5     1      4
;! ---------------------------------------------------------------------------------
;! (2) ___lwdiv                                              7     3      4     247
;!                                             18 COMRAM     7     3      4
;! ---------------------------------------------------------------------------------
;! Estimated maximum stack depth 9
;! ---------------------------------------------------------------------------------
;! (Depth) Function   	        Calls       Base Space   Used Autos Params    Refs
;! ---------------------------------------------------------------------------------
;! (10) _interrupt_handler                                   6     6      0     693
;!                                             12 COMRAM     6     6      0
;!                            _receive
;!                               _tick
;! ---------------------------------------------------------------------------------
;! (11) _tick                                                7     6      1     623
;!                                              5 COMRAM     7     6      1
;!                             _finish
;!                            _receive (ARG)
;!                               _scan
;! ---------------------------------------------------------------------------------
;! (12) _scan                                                5     5      0     233
;!                                              0 COMRAM     5     5      0
;! ---------------------------------------------------------------------------------
;! (12) _finish                                              0     0      0       0
;! ---------------------------------------------------------------------------------
;! (11) _receive                                             4     4      0      70
;!                                              0 COMRAM     4     4      0
;! ---------------------------------------------------------------------------------
;! Estimated maximum stack depth 12
;! ---------------------------------------------------------------------------------
;!
;! Call Graph Graphs:
;!
;! _main (ROOT)
;!   _display
;!     ___lwdiv
;!     ___lwmod
;!     _sprintf
;!       ___lwdiv (ARG)
;!       ___lwmod (ARG)
;!       _vfprintf (ARG)
;!         _vfpfcnvrt
;!           _ctoa
;!             _fputc
;!               _putch
;!           _fputc
;!           _read_prec_or_width
;!           _stoa
;!             _fputc
;!           _utoa
;!             ___lldiv
;!             ___llmod
;!             _pad
;!               _fputc
;!               _fputs
;!                 _fputc
;!               _strlen
;!
;! _interrupt_handler (ROOT)
;!   _receive
;!   _tick
;!     _finish
;!     _receive (ARG)
;!     _scan (ARG)
;!

;!Address spaces:

;!Name               Size   Autos  Total    Usage
;!BIGRAM            1535      0     480     31.3%
;!BITBANK5           256      0       0      0.0%
;!BANK5              256      0       0      0.0%
;!BITBANK4           256      0       0      0.0%
;!BANK4              256      0       0      0.0%
;!BITBANK3           256      0       0      0.0%
;!BANK3              256      0       0      0.0%
;!BITBANK2           256      0       0      0.0%
;!BANK2              256      0       0      0.0%
;!BITBANK1           256      0       0      0.0%
;!BANK1              256     38      38     14.8%
;!BITBANK0           128      0       0      0.0%
;!BANK0              128     16      96     75.0%
;!BITCOMRAM          126      0       0      0.0%
;!COMRAM             126     88     108     85.7%
;!BITBIGSFRh          82      0       0      0.0%
;!BITBIGSFRllh        22      0       0      0.0%
;!BITBIGSFRlllh       18      0       0      0.0%
;!BITBIGSFRlh          1      0       0      0.0%
;!BITBIGSFRllll        1      0       0      0.0%
;!STACK                0      0       0      0.0%
;!DATA                 0      0     722      0.0%

	global	_main

;; *************** function _main *****************
;; Defined at:
;;		line 25 in file "main.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, fsr1l, fsr1h, fsr2l, fsr2h, status,2, status,0, tblptrl, tblptrh, tblptru, prodl, prodh, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5
;;      Params:         0       0       0       0       0       0       0
;;      Locals:         0       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0
;;      Totals:         0       0       0       0       0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels required when called: 12
;; This function calls:
;;		_display
;; This function is called by:
;;		Startup code after reset
;; This function uses a non-reentrant model
;;
psect	text0,class=CODE,space=0,reloc=2,group=0
	file	"main.c"
	line	25
global __ptext0
__ptext0:
psect	text0
	file	"main.c"
	line	25
	
_main:
;incstack = 0
	callstack 19
	line	26
	
l3039:
	movlw	low(072h)
	movwf	((c:4051))^0f00h,c	;volatile
	line	27
	movlw	low(0Fh)
	movwf	((c:4033))^0f00h,c	;volatile
	line	28
	
l3041:
	setf	((c:3987))^0f00h,c	;volatile
	line	29
	
l3043:
	bcf	((c:4081))^0f00h,c,7	;volatile
	line	30
	
l3045:
	bsf	((c:3988))^0f00h,c,6	;volatile
	line	31
	
l3047:
	bsf	((c:3988))^0f00h,c,7	;volatile
	line	32
	
l3049:
	bsf	((c:4024))^0f00h,c,3	;volatile
	line	33
	
l3051:
	clrf	((c:4016))^0f00h,c	;volatile
	line	34
	movlw	low(0CFh)
	movwf	((c:4015))^0f00h,c	;volatile
	line	35
	movlw	low(024h)
	movwf	((c:4012))^0f00h,c	;volatile
	line	36
	movlw	low(090h)
	movwf	((c:4011))^0f00h,c	;volatile
	line	37
	
l3053:
	bcf	((c:4048))^0f00h,c,7	;volatile
	line	38
	
l3055:
	clrf	((c:4044))^0f00h,c	;volatile
	line	39
	movlw	low(07Ch)
	movwf	((c:4043))^0f00h,c	;volatile
	line	40
	
l3057:
	bcf	((c:3998))^0f00h,c,1	;volatile
	line	41
	
l3059:
	bsf	((c:3997))^0f00h,c,1	;volatile
	line	42
	
l3061:
	bsf	((c:4082))^0f00h,c,6	;volatile
	line	43
	
l3063:
	bsf	((c:4082))^0f00h,c,7	;volatile
	line	44
	movlw	low(07h)
	movwf	((c:4042))^0f00h,c	;volatile
	line	45
	
l3065:
	call	_display	;wreg free
	goto	l3065
	global	start
	goto	start
	callstack 0
	line	46
GLOBAL	__end_of_main
	__end_of_main:
	signat	_main,89
	global	_display

;; *************** function _display *****************
;; Defined at:
;;		line 20 in file "display.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;  i               2   20[BANK1 ] unsigned int 
;;  n               2   18[BANK1 ] int 
;;  g              16   22[BANK1 ] struct .
;;  mode            2   16[BANK1 ] PTR const unsigned char 
;;		 -> STR_6(12), STR_5(13), 
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, fsr1l, fsr1h, fsr2l, fsr2h, status,2, status,0, tblptrl, tblptrh, tblptru, prodl, prodh, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5
;;      Params:         0       0       0       0       0       0       0
;;      Locals:         0       0      38       0       0       0       0
;;      Temps:          0       2       0       0       0       0       0
;;      Totals:         0       2      38       0       0       0       0
;;Total ram usage:       40 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 11
;; This function calls:
;;		___lwdiv
;;		___lwmod
;;		_sprintf
;; This function is called by:
;;		_main
;; This function uses a non-reentrant model
;;
psect	text1,class=CODE,space=0,reloc=2,group=0
	file	"display.c"
	line	20
global __ptext1
__ptext1:
psect	text1
	file	"display.c"
	line	20
	
_display:
;incstack = 0
	callstack 19
	line	21
	
l2897:
	movlw	low(_buf)
	movlb	0	; () banked
	addwf	((_pos))&0ffh,w
	movwf	c:fsr2l
	movlw	high(_buf)
	addwfc	((_pos+1))&0ffh,w
	movwf	1+c:fsr2l
	movf	indf2,w
	btfsc	status,2
	goto	u2941
	goto	u2940
u2941:
	goto	l154
u2940:
	line	22
	
l2899:; BSR set to: 0

	btfss	((c:3998))^0f00h,c,4	;volatile
	goto	u2951
	goto	u2950
u2951:
	goto	l156
u2950:
	
l2901:; BSR set to: 0

	movlw	low(_buf)
	addwf	((_pos))&0ffh,w
	movwf	c:fsr2l
	movlw	high(_buf)
	addwfc	((_pos+1))&0ffh,w
	movwf	1+c:fsr2l
	movf	indf2,w
	movwf	((c:4013))^0f00h,c	;volatile
	
l2903:; BSR set to: 0

	infsnz	((_pos))&0ffh
	incf	((_pos+1))&0ffh
	goto	l156
	line	23
	
l2905:; BSR set to: 0

	goto	l156
	line	24
	
l154:; BSR set to: 0

	line	26
	bcf	((c:4082))^0f00h,c,7	;volatile
	line	27
	
l2907:; BSR set to: 0

	lfsr	2,(_game)	;volatile
	lfsr	1,(display@g)
	movlw	16-1
u2961:
	movff	plusw2,plusw1
	decf	wreg
	bc	u2961

	line	28
	
l2909:; BSR set to: 0

	bsf	((c:4082))^0f00h,c,7	;volatile
	line	29
	
l2911:; BSR set to: 0

	movlw	high(0)
	movwf	((_pos+1))&0ffh
	movlw	low(0)
	movwf	((_pos))&0ffh
	line	30
	
l2913:; BSR set to: 0

	movlw	low(0)
	movff	wreg,_buf

	line	31
	
l2915:; BSR set to: 0

	movlb	1	; () banked
		decf	(0+(display@g+01h))&0ffh,w
	btfsc	status,2
	goto	u2971
	goto	u2970

u2971:
	goto	l2919
u2970:
	
l2917:; BSR set to: 1

		movlw	low(STR_6)
	movwf	((_display$624))&0ffh
	movlw	high(STR_6)
	movwf	((_display$624+1))&0ffh

	goto	l160
	
l2919:; BSR set to: 1

		movlw	low(STR_5)
	movwf	((_display$624))&0ffh
	movlw	high(STR_5)
	movwf	((_display$624+1))&0ffh

	
l160:; BSR set to: 1

		movff	(_display$624),(display@mode)
	movff	(_display$624+1),(display@mode+1)

	line	32
	movlb	0	; () banked
	movf	((_screen))&0ffh,w
	movlb	1	; () banked
xorwf	((display@g))&0ffh,w
	btfsc	status,2
	goto	u2981
	goto	u2980

u2981:
	goto	l2955
u2980:
	line	33
	
l2921:; BSR set to: 1

	movff	(display@g),(_screen)
	line	34
	
l2923:; BSR set to: 1

	movlw	low(0Fh)
	movlb	0	; () banked
	movwf	((_force))&0ffh
	line	35
	movf	((_screen))&0ffh,w
	btfss	status,2
	goto	u2991
	goto	u2990
u2991:
	goto	l2927
u2990:
	line	36
	
l2925:; BSR set to: 0

		movlw	low(_buf)
	movwf	((c:sprintf@s))^00h,c
	movlw	high(_buf)
	movwf	((c:sprintf@s+1))^00h,c

		movlw	low(STR_7)
	movwf	((c:sprintf@fmt))^00h,c
	movlw	high(STR_7)
	movwf	((c:sprintf@fmt+1))^00h,c

	movlw	high(03h)
	movwf	(1+((c:?_sprintf)+04h))^00h,c
	movlw	low(03h)
	movwf	(0+((c:?_sprintf)+04h))^00h,c
	movlw	high(0B4h)
	movwf	(1+((c:?_sprintf)+06h))^00h,c
	movlw	low(0B4h)
	movwf	(0+((c:?_sprintf)+06h))^00h,c
	call	_sprintf	;wreg free
	goto	l156
	line	37
	
l2927:; BSR set to: 0

		movlw	3
	xorwf	((_screen))&0ffh,w
	btfss	status,2
	goto	u3001
	goto	u3000

u3001:
	goto	l2945
u3000:
	line	38
	
l2929:; BSR set to: 0

	movlb	1	; () banked
	movf	(0+(display@g+05h))&0ffh,w
	btfss	status,2
	goto	u3011
	goto	u3010
u3011:
	goto	l2933
u3010:
	
l2931:; BSR set to: 1

		movlw	low(STR_13)
	movwf	((_display$635))&0ffh
	movlw	high(STR_13)
	movwf	((_display$635+1))&0ffh

	goto	l168
	
l2933:; BSR set to: 1

		movlw	low(STR_12)
	movwf	((_display$635))&0ffh
	movlw	high(STR_12)
	movwf	((_display$635+1))&0ffh

	
l168:; BSR set to: 1

	movf	(0+(display@g+06h))&0ffh,w
iorwf	(1+(display@g+06h))&0ffh,w
	btfsc	status,2
	goto	u3021
	goto	u3020

u3021:
	goto	l2941
u3020:
	
l2935:; BSR set to: 1

	movf	(0+(display@g+03h))&0ffh,w
	btfsc	status,2
	goto	u3031
	goto	u3030
u3031:
	goto	l2939
u3030:
	
l2937:; BSR set to: 1

		movlw	low(STR_11)
	movwf	((_display$637))&0ffh
	movlw	high(STR_11)
	movwf	((_display$637+1))&0ffh

	goto	l176
	
l2939:; BSR set to: 1

		movlw	low(STR_10)
	movwf	((_display$637))&0ffh
	movlw	high(STR_10)
	movwf	((_display$637+1))&0ffh

	
l176:; BSR set to: 1

		movff	(_display$637),(_display$636)
	movff	(_display$637+1),(_display$636+1)

	goto	l2943
	
l2941:; BSR set to: 1

		movlw	low(STR_9)
	movwf	((_display$636))&0ffh
	movlw	high(STR_9)
	movwf	((_display$636+1))&0ffh

	
l2943:; BSR set to: 1

		movlw	low(_buf)
	movwf	((c:sprintf@s))^00h,c
	movlw	high(_buf)
	movwf	((c:sprintf@s+1))^00h,c

		movlw	low(STR_8)
	movwf	((c:sprintf@fmt))^00h,c
	movlw	high(STR_8)
	movwf	((c:sprintf@fmt+1))^00h,c

		movff	(display@mode),0+((c:?_sprintf)+04h)
	movff	(display@mode+1),1+((c:?_sprintf)+04h)

	movff	0+(display@g+08h),0+((c:?_sprintf)+06h)
	movff	1+(display@g+08h),1+((c:?_sprintf)+06h)
	movff	2+(display@g+08h),2+((c:?_sprintf)+06h)
	movff	3+(display@g+08h),3+((c:?_sprintf)+06h)
	movff	0+(display@g+0Ch),0+((c:?_sprintf)+0Ah)
	movff	1+(display@g+0Ch),1+((c:?_sprintf)+0Ah)
	movff	2+(display@g+0Ch),2+((c:?_sprintf)+0Ah)
	movff	3+(display@g+0Ch),3+((c:?_sprintf)+0Ah)
		movff	(_display$636),0+((c:?_sprintf)+0Eh)
	movff	(_display$636+1),1+((c:?_sprintf)+0Eh)

		movff	(_display$635),0+((c:?_sprintf)+010h)
	movff	(_display$635+1),1+((c:?_sprintf)+010h)

	movlw	high(05h)
	movwf	(1+((c:?_sprintf)+012h))^00h,c
	movlw	low(05h)
	movwf	(0+((c:?_sprintf)+012h))^00h,c
	call	_sprintf	;wreg free
	goto	l156
	line	40
	
l2945:; BSR set to: 0

	movlb	1	; () banked
		decf	(0+(display@g+01h))&0ffh,w
	btfsc	status,2
	goto	u3041
	goto	u3040

u3041:
	goto	l2949
u3040:
	
l2947:; BSR set to: 1

		movlw	low(STR_16)
	movwf	((_display$642))&0ffh
	movlw	high(STR_16)
	movwf	((_display$642+1))&0ffh

	goto	l2951
	
l2949:; BSR set to: 1

		movlw	low(STR_15)
	movwf	((_display$642))&0ffh
	movlw	high(STR_15)
	movwf	((_display$642+1))&0ffh

	
l2951:; BSR set to: 1

		movlw	low(_buf)
	movwf	((c:sprintf@s))^00h,c
	movlw	high(_buf)
	movwf	((c:sprintf@s+1))^00h,c

		movlw	low(STR_14)
	movwf	((c:sprintf@fmt))^00h,c
	movlw	high(STR_14)
	movwf	((c:sprintf@fmt+1))^00h,c

		movff	(display@mode),0+((c:?_sprintf)+04h)
	movff	(display@mode+1),1+((c:?_sprintf)+04h)

		movff	(_display$642),0+((c:?_sprintf)+06h)
	movff	(_display$642+1),1+((c:?_sprintf)+06h)

	movff	0+(display@g+0Ch),0+((c:?_sprintf)+08h)
	movff	1+(display@g+0Ch),1+((c:?_sprintf)+08h)
	movff	2+(display@g+0Ch),2+((c:?_sprintf)+08h)
	movff	3+(display@g+0Ch),3+((c:?_sprintf)+08h)
	movlw	low((_points)+02h)
	movwf	tblptrl
	movlw	high((_points)+02h)
	movwf	tblptrh
	if	0	;tblptru may be non-zero
	clrf	tblptru
	endif
	if	0	;tblptru may be non-zero
	global __mediumconst
movlw	low highword(__mediumconst)
	movwf	tblptru
	endif
	tblrd*+
	
	movff	tablat,0+((c:?_sprintf)+0Ch)
	tblrd*-
	
	movff	tablat,1+((c:?_sprintf)+0Ch)

	movlw	low((_points)+04h)
	movwf	tblptrl
	movlw	high((_points)+04h)
	movwf	tblptrh
	if	0	;tblptru may be non-zero
	clrf	tblptru
	endif
	if	0	;tblptru may be non-zero
	global __mediumconst
movlw	low highword(__mediumconst)
	movwf	tblptru
	endif
	tblrd*+
	
	movff	tablat,0+((c:?_sprintf)+0Eh)
	tblrd*-
	
	movff	tablat,1+((c:?_sprintf)+0Eh)

	movlw	low((_points)+06h)
	movwf	tblptrl
	movlw	high((_points)+06h)
	movwf	tblptrh
	if	0	;tblptru may be non-zero
	clrf	tblptru
	endif
	if	0	;tblptru may be non-zero
	global __mediumconst
movlw	low highword(__mediumconst)
	movwf	tblptru
	endif
	tblrd*+
	
	movff	tablat,0+((c:?_sprintf)+010h)
	tblrd*-
	
	movff	tablat,1+((c:?_sprintf)+010h)

	call	_sprintf	;wreg free
	goto	l156
	line	43
	
l2955:; BSR set to: 1

	movlb	0	; () banked
	movf	((_screen))&0ffh,w
	btfsc	status,2
	goto	u3051
	goto	u3050
u3051:
	goto	l156
u3050:
	
l2957:; BSR set to: 0

		movlw	3
	xorwf	((_screen))&0ffh,w
	btfss	status,2
	goto	u3061
	goto	u3060

u3061:
	goto	l182
u3060:
	goto	l156
	
l182:; BSR set to: 0

	line	44
	
	btfsc	((_force))&0ffh,(0)&7
	goto	u3071
	goto	u3070
u3071:
	goto	l2961
u3070:
	
l2959:; BSR set to: 0

	movlb	1	; () banked
	movf	(0+(display@g+08h))&0ffh,w
	movlb	0	; () banked
xorwf	(0+(_old+08h))&0ffh,w
	bnz	u3080
	movlb	1	; () banked
movf	(1+(display@g+08h))&0ffh,w
	movlb	0	; () banked
xorwf	(1+(_old+08h))&0ffh,w
	bnz	u3080
	movlb	1	; () banked
movf	(2+(display@g+08h))&0ffh,w
	movlb	0	; () banked
xorwf	(2+(_old+08h))&0ffh,w
	bnz	u3080
	movlb	1	; () banked
movf	(3+(display@g+08h))&0ffh,w
	movlb	0	; () banked
xorwf	(3+(_old+08h))&0ffh,w
	btfsc	status,2
	goto	u3081
	goto	u3080

u3081:
	goto	l185
u3080:
	line	45
	
l2961:; BSR set to: 0

		movlw	low(_buf)
	movwf	((c:sprintf@s))^00h,c
	movlw	high(_buf)
	movwf	((c:sprintf@s+1))^00h,c

		movlw	low(STR_17)
	movwf	((c:sprintf@fmt))^00h,c
	movlw	high(STR_17)
	movwf	((c:sprintf@fmt+1))^00h,c

	movff	0+(display@g+08h),0+((c:?_sprintf)+04h)
	movff	1+(display@g+08h),1+((c:?_sprintf)+04h)
	movff	2+(display@g+08h),2+((c:?_sprintf)+04h)
	movff	3+(display@g+08h),3+((c:?_sprintf)+04h)
	call	_sprintf	;wreg free
	line	46
	
l2963:
	movff	0+(display@g+08h),0+(_old+08h)
	movff	1+(display@g+08h),1+(_old+08h)
	movff	2+(display@g+08h),2+(_old+08h)
	movff	3+(display@g+08h),3+(_old+08h)
	
l2965:
	movlb	0	; () banked
	bcf	(0+(0/8)+(_force))&0ffh,(0)&7
	line	47
	goto	l156
	
l185:; BSR set to: 0

	
	btfsc	((_force))&0ffh,(1)&7
	goto	u3091
	goto	u3090
u3091:
	goto	l2971
u3090:
	
l2967:; BSR set to: 0

	movlb	1	; () banked
	movf	(0+(display@g+06h))&0ffh,w
	movlb	0	; () banked
xorwf	(0+(_old+06h))&0ffh,w
	bnz	u3101
	movlb	1	; () banked
movf	(1+(display@g+06h))&0ffh,w
	movlb	0	; () banked
xorwf	(1+(_old+06h))&0ffh,w
	btfss	status,2
	goto	u3101
	goto	u3100

u3101:
	goto	l2971
u3100:
	
l2969:; BSR set to: 0

	movlb	1	; () banked
	movf	(0+(display@g+03h))&0ffh,w
	movlb	0	; () banked
xorwf	(0+(_old+03h))&0ffh,w
	btfsc	status,2
	goto	u3111
	goto	u3110

u3111:
	goto	l189
u3110:
	line	48
	
l2971:; BSR set to: 0

	movlb	1	; () banked
		decf	(0+(display@g+01h))&0ffh,w
	btfss	status,2
	goto	u3121
	goto	u3120

u3121:
	goto	l2995
u3120:
	line	49
	
l2973:; BSR set to: 1

		movlw	low(_buf)
	movwf	((c:sprintf@s))^00h,c
	movlw	high(_buf)
	movwf	((c:sprintf@s+1))^00h,c

		movlw	low(STR_18)
	movwf	((c:sprintf@fmt))^00h,c
	movlw	high(STR_18)
	movwf	((c:sprintf@fmt+1))^00h,c

	call	_sprintf	;wreg free
	movff	0+?_sprintf,(display@n)
	movff	1+?_sprintf,(display@n+1)
	line	50
	
l2975:
	movlw	high(0)
	movlb	1	; () banked
	movwf	((display@i+1))&0ffh
	movlw	low(0)
	movwf	((display@i))&0ffh
	
l2981:; BSR set to: 1

	movf	(0+(display@g+03h))&0ffh,w
	movlb	0	; () banked
	movwf	(??_display+0+0)&0ffh
	clrf	(??_display+0+0+1)&0ffh

		movf	(??_display+0+0)&0ffh,w
	movlb	1	; () banked
	subwf	((display@i))&0ffh,w
	movlb	0	; () banked
	movf	(??_display+0+1)&0ffh,w
	movlb	1	; () banked
	subwfb	((display@i+1))&0ffh,w
	btfss	status,0
	goto	u3131
	goto	u3130

u3131:
	goto	l2985
u3130:
	
l2983:; BSR set to: 1

	movlw	high(058h)
	movwf	((_display$648+1))&0ffh
	movlw	low(058h)
	movwf	((_display$648))&0ffh
	goto	l2987
	
l2985:; BSR set to: 1

	movlw	high(04Fh)
	movwf	((_display$648+1))&0ffh
	movlw	low(04Fh)
	movwf	((_display$648))&0ffh
	
l2987:; BSR set to: 1

	movlw	low(_buf)
	addwf	((display@n))&0ffh,w
	movwf	((c:sprintf@s))^00h,c
	movlw	high(_buf)
	addwfc	((display@n+1))&0ffh,w
	movwf	1+((c:sprintf@s))^00h,c
		movlw	low(STR_19)
	movwf	((c:sprintf@fmt))^00h,c
	movlw	high(STR_19)
	movwf	((c:sprintf@fmt+1))^00h,c

	movff	(_display$648),0+((c:?_sprintf)+04h)
	movff	(_display$648+1),1+((c:?_sprintf)+04h)
	call	_sprintf	;wreg free
	movf	(0+?_sprintf)^00h,c,w
	movlb	1	; () banked
	addwf	((display@n))&0ffh
	movf	(1+?_sprintf)^00h,c,w
	addwfc	((display@n+1))&0ffh

	
l2989:; BSR set to: 1

	infsnz	((display@i))&0ffh
	incf	((display@i+1))&0ffh
	
l2991:; BSR set to: 1

		movf	((display@i+1))&0ffh,w
	bnz	u3140
	movlw	3
	subwf	 ((display@i))&0ffh,w
	btfss	status,0
	goto	u3141
	goto	u3140

u3141:
	goto	l2981
u3140:
	line	51
	
l2993:; BSR set to: 1

	movlw	low(_buf)
	addwf	((display@n))&0ffh,w
	movwf	((c:sprintf@s))^00h,c
	movlw	high(_buf)
	addwfc	((display@n+1))&0ffh,w
	movwf	1+((c:sprintf@s))^00h,c
		movlw	low(STR_20)
	movwf	((c:sprintf@fmt))^00h,c
	movlw	high(STR_20)
	movwf	((c:sprintf@fmt+1))^00h,c

	call	_sprintf	;wreg free
	line	52
	goto	l3003
	
l2995:; BSR set to: 1

		movf	(1+(display@g+06h))&0ffh,w
	bnz	u3150
	movlw	11
	subwf	 (0+(display@g+06h))&0ffh,w
	btfss	status,0
	goto	u3151
	goto	u3150

u3151:
	goto	l2999
u3150:
	
l2997:; BSR set to: 1

		movlw	low(STR_23)
	movwf	((_display$654))&0ffh
	movlw	high(STR_23)
	movwf	((_display$654+1))&0ffh

	goto	l3001
	
l2999:; BSR set to: 1

		movlw	low(STR_22)
	movwf	((_display$654))&0ffh
	movlw	high(STR_22)
	movwf	((_display$654+1))&0ffh

	
l3001:; BSR set to: 1

		movlw	low(_buf)
	movwf	((c:sprintf@s))^00h,c
	movlw	high(_buf)
	movwf	((c:sprintf@s+1))^00h,c

		movlw	low(STR_21)
	movwf	((c:sprintf@fmt))^00h,c
	movlw	high(STR_21)
	movwf	((c:sprintf@fmt+1))^00h,c

		movff	(_display$654),0+((c:?_sprintf)+04h)
	movff	(_display$654+1),1+((c:?_sprintf)+04h)

	movff	0+(display@g+06h),(c:___lwdiv@dividend)
	movff	1+(display@g+06h),(c:___lwdiv@dividend+1)
	movlw	high(03Ch)
	movwf	((c:___lwdiv@divisor+1))^00h,c
	movlw	low(03Ch)
	movwf	((c:___lwdiv@divisor))^00h,c
	call	___lwdiv	;wreg free
	movff	0+?___lwdiv,0+((c:?_sprintf)+06h)
	movff	1+?___lwdiv,1+((c:?_sprintf)+06h)
	movff	0+(display@g+06h),(c:___lwmod@dividend)
	movff	1+(display@g+06h),(c:___lwmod@dividend+1)
	movlw	high(03Ch)
	movwf	((c:___lwmod@divisor+1))^00h,c
	movlw	low(03Ch)
	movwf	((c:___lwmod@divisor))^00h,c
	call	___lwmod	;wreg free
	movff	0+?___lwmod,0+((c:?_sprintf)+08h)
	movff	1+?___lwmod,1+((c:?_sprintf)+08h)
	call	_sprintf	;wreg free
	line	53
	
l3003:
	movff	0+(display@g+06h),0+(_old+06h)
	movff	1+(display@g+06h),1+(_old+06h)
	
l3005:
	movff	0+(display@g+03h),0+(_old+03h)
	
l3007:
	movlb	0	; () banked
	bcf	(0+(1/8)+(_force))&0ffh,(1)&7
	line	54
	goto	l156
	
l189:; BSR set to: 0

	
	btfsc	((_force))&0ffh,(2)&7
	goto	u3161
	goto	u3160
u3161:
	goto	l3011
u3160:
	
l3009:; BSR set to: 0

	movlb	1	; () banked
	movf	(0+(display@g+02h))&0ffh,w
	movlb	0	; () banked
xorwf	(0+(_old+02h))&0ffh,w
	btfsc	status,2
	goto	u3171
	goto	u3170

u3171:
	goto	l205
u3170:
	line	55
	
l3011:; BSR set to: 0

		movlw	low(_buf)
	movwf	((c:sprintf@s))^00h,c
	movlw	high(_buf)
	movwf	((c:sprintf@s+1))^00h,c

		movlw	low(STR_24)
	movwf	((c:sprintf@fmt))^00h,c
	movlw	high(STR_24)
	movwf	((c:sprintf@fmt+1))^00h,c

	movlb	1	; () banked
	movf	(0+(display@g+02h))&0ffh,w
	mullw	02h
	movlw	low((_status))
	addwf	(prodl)^0f00h,c,w
	movwf	tblptrl
	movlw	high((_status))
	addwfc	(prodh)^0f00h,c,w
	movwf	tblptrh
	if	0	;There are less than 3 active tblptr bytes
	clrf	tblptru
	global __mediumconst
movlw	low highword(__mediumconst)
	addwfc	tblptru,f
	endif
	tblrd*+
	
	movff	tablat,0+((c:?_sprintf)+04h)
	tblrd*-
	
	movff	tablat,1+((c:?_sprintf)+04h)

	call	_sprintf	;wreg free
	line	56
	
l3013:
	movff	0+(display@g+02h),0+(_old+02h)
	
l3015:
	movlb	0	; () banked
	bcf	(0+(2/8)+(_force))&0ffh,(2)&7
	line	57
	goto	l156
	
l205:; BSR set to: 0

	
	btfsc	((_force))&0ffh,(3)&7
	goto	u3181
	goto	u3180
u3181:
	goto	l3019
u3180:
	
l3017:; BSR set to: 0

	movlb	1	; () banked
	movf	(0+(display@g+04h))&0ffh,w
	movlb	0	; () banked
xorwf	(0+(_old+04h))&0ffh,w
	btfsc	status,2
	goto	u3191
	goto	u3190

u3191:
	goto	l2905
u3190:
	line	58
	
l3019:; BSR set to: 0

		movlw	4
	movlb	1	; () banked
	xorwf	(0+(display@g+04h))&0ffh,w
	btfss	status,2
	goto	u3201
	goto	u3200

u3201:
	goto	l3029
u3200:
	
l3021:; BSR set to: 1

		decf	(0+(display@g+01h))&0ffh,w
	btfsc	status,2
	goto	u3211
	goto	u3210

u3211:
	goto	l3025
u3210:
	
l3023:; BSR set to: 1

		movlw	low(STR_27)
	movwf	((_display$660))&0ffh
	movlw	high(STR_27)
	movwf	((_display$660+1))&0ffh

	goto	l3027
	
l3025:; BSR set to: 1

		movlw	low(STR_26)
	movwf	((_display$660))&0ffh
	movlw	high(STR_26)
	movwf	((_display$660+1))&0ffh

	
l3027:; BSR set to: 1

		movlw	low(_buf)
	movwf	((c:sprintf@s))^00h,c
	movlw	high(_buf)
	movwf	((c:sprintf@s+1))^00h,c

		movlw	low(STR_25)
	movwf	((c:sprintf@fmt))^00h,c
	movlw	high(STR_25)
	movwf	((c:sprintf@fmt+1))^00h,c

		movff	(_display$660),0+((c:?_sprintf)+04h)
	movff	(_display$660+1),1+((c:?_sprintf)+04h)

	call	_sprintf	;wreg free
	goto	l3035
	line	59
	
l3029:; BSR set to: 1

	movf	(0+(display@g+04h))&0ffh,w
	btfsc	status,2
	goto	u3221
	goto	u3220
u3221:
	goto	l3033
u3220:
	
l3031:; BSR set to: 1

		movlw	low(_buf)
	movwf	((c:sprintf@s))^00h,c
	movlw	high(_buf)
	movwf	((c:sprintf@s+1))^00h,c

		movlw	low(STR_28)
	movwf	((c:sprintf@fmt))^00h,c
	movlw	high(STR_28)
	movwf	((c:sprintf@fmt+1))^00h,c

	movf	(0+(display@g+04h))&0ffh,w
	mullw	02h
	movlw	low((_points))
	addwf	(prodl)^0f00h,c,w
	movwf	tblptrl
	movlw	high((_points))
	addwfc	(prodh)^0f00h,c,w
	movwf	tblptrh
	if	0	;There are less than 3 active tblptr bytes
	clrf	tblptru
	global __mediumconst
movlw	low highword(__mediumconst)
	addwfc	tblptru,f
	endif
	tblrd*+
	
	movff	tablat,0+((c:?_sprintf)+04h)
	tblrd*-
	
	movff	tablat,1+((c:?_sprintf)+04h)

	call	_sprintf	;wreg free
	goto	l3035
	line	60
	
l3033:; BSR set to: 1

		movlw	low(_buf)
	movwf	((c:sprintf@s))^00h,c
	movlw	high(_buf)
	movwf	((c:sprintf@s+1))^00h,c

		movlw	low(STR_29)
	movwf	((c:sprintf@fmt))^00h,c
	movlw	high(STR_29)
	movwf	((c:sprintf@fmt+1))^00h,c

	call	_sprintf	;wreg free
	line	61
	
l3035:
	movff	0+(display@g+04h),0+(_old+04h)
	
l3037:
	movlb	0	; () banked
	bcf	(0+(3/8)+(_force))&0ffh,(3)&7
	line	63
	
l156:
	return	;funcret
	callstack 0
GLOBAL	__end_of_display
	__end_of_display:
	signat	_display,89
	global	_sprintf

;; *************** function _sprintf *****************
;; Defined at:
;;		line 9 in file "C:\Program Files\Microchip\xc8\v3.00\pic\sources\c99\common\nf_sprintf.c"
;; Parameters:    Size  Location     Type
;;  s               2   68[COMRAM] PTR unsigned char 
;;		 -> buf(480), 
;;  fmt             2   70[COMRAM] PTR const unsigned char 
;;		 -> STR_29(18), STR_28(32), STR_25(33), STR_24(18), 
;;		 -> STR_21(26), STR_20(8), STR_19(6), STR_18(8), 
;;		 -> STR_17(25), STR_14(464), STR_8(294), STR_7(339), 
;; Auto vars:     Size  Location     Type
;;  f              11    3[BANK0 ] struct _IO_FILE
;;  ret             2    0[BANK0 ] int 
;;  ap              1    2[BANK0 ] PTR void [1]
;;		 -> ?_sprintf(2), 
;; Return value:  Size  Location     Type
;;                  2   68[COMRAM] int 
;; Registers used:
;;		wreg, fsr1l, fsr1h, fsr2l, fsr2h, status,2, status,0, tblptrl, tblptrh, tblptru, prodl, prodh, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5
;;      Params:        20       0       0       0       0       0       0
;;      Locals:         0      14       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0
;;      Totals:        20      14       0       0       0       0       0
;;Total ram usage:       34 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 10
;; This function calls:
;;		_vfprintf
;; This function is called by:
;;		_display
;; This function uses a non-reentrant model
;;
psect	text2,class=CODE,space=0,reloc=2,group=3
	file	"C:\Program Files\Microchip\xc8\v3.00\pic\sources\c99\common\nf_sprintf.c"
	line	9
global __ptext2
__ptext2:
psect	text2
	file	"C:\Program Files\Microchip\xc8\v3.00\pic\sources\c99\common\nf_sprintf.c"
	line	9
	
_sprintf:
;incstack = 0
	callstack 19
	line	15
	
l2845:
		movlw	low(?_sprintf+04h)
	movlb	0	; () banked
	movwf	((sprintf@ap))&0ffh

	line	16
		movff	(c:sprintf@s),(sprintf@f)
	movff	(c:sprintf@s+1),(sprintf@f+1)

	line	17
	
l2847:; BSR set to: 0

	movlw	high(0)
	movwf	(1+(sprintf@f+02h))&0ffh
	movlw	low(0)
	movwf	(0+(sprintf@f+02h))&0ffh
	line	18
	
l2849:; BSR set to: 0

	movlw	high(0)
	movwf	(1+(sprintf@f+09h))&0ffh
	movlw	low(0)
	movwf	(0+(sprintf@f+09h))&0ffh
	line	19
	
l2851:; BSR set to: 0

		movlw	low(sprintf@f)
	movwf	((c:vfprintf@fp))^00h,c

		movff	(c:sprintf@fmt),(c:vfprintf@fmt)
	movff	(c:sprintf@fmt+1),(c:vfprintf@fmt+1)

		movlw	low(sprintf@ap)
	movwf	((c:vfprintf@ap))^00h,c

	call	_vfprintf	;wreg free
	movff	0+?_vfprintf,(sprintf@ret)
	movff	1+?_vfprintf,(sprintf@ret+1)
	line	20
	
l2853:
	movlb	0	; () banked
	movf	(0+(sprintf@f+02h))&0ffh,w
	addwf	((c:sprintf@s))^00h,c,w
	movwf	c:fsr2l
	movf	(1+(sprintf@f+02h))&0ffh,w
	addwfc	((c:sprintf@s+1))^00h,c,w
	movwf	1+c:fsr2l
	clrf	indf2
	line	22
	
l2855:; BSR set to: 0

	movff	(sprintf@ret),(c:?_sprintf)
	movff	(sprintf@ret+1),(c:?_sprintf+1)
	line	23
	
l900:; BSR set to: 0

	return	;funcret
	callstack 0
GLOBAL	__end_of_sprintf
	__end_of_sprintf:
	signat	_sprintf,4698
	global	_vfprintf

;; *************** function _vfprintf *****************
;; Defined at:
;;		line 1817 in file "C:\Program Files\Microchip\xc8\v3.00\pic\sources\c99\common\doprnt.c"
;; Parameters:    Size  Location     Type
;;  fp              1   62[COMRAM] PTR struct _IO_FILE
;;		 -> sprintf@f(11), 
;;  fmt             2   63[COMRAM] PTR const unsigned char 
;;		 -> STR_29(18), STR_28(32), STR_25(33), STR_24(18), 
;;		 -> STR_21(26), STR_20(8), STR_19(6), STR_18(8), 
;;		 -> STR_17(25), STR_14(464), STR_8(294), STR_7(339), 
;;  ap              1   65[COMRAM] PTR PTR void 
;;		 -> sprintf@ap(1), 
;; Auto vars:     Size  Location     Type
;;  cfmt            2   66[COMRAM] PTR unsigned char 
;;		 -> STR_29(18), STR_28(32), STR_25(33), STR_24(18), 
;;		 -> STR_21(26), STR_20(8), STR_19(6), STR_18(8), 
;;		 -> STR_17(25), STR_14(464), STR_8(294), STR_7(339), 
;; Return value:  Size  Location     Type
;;                  2   62[COMRAM] int 
;; Registers used:
;;		wreg, fsr1l, fsr1h, fsr2l, fsr2h, status,2, status,0, tblptrl, tblptrh, tblptru, prodl, prodh, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5
;;      Params:         4       0       0       0       0       0       0
;;      Locals:         2       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0
;;      Totals:         6       0       0       0       0       0       0
;;Total ram usage:        6 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 9
;; This function calls:
;;		_vfpfcnvrt
;; This function is called by:
;;		_sprintf
;; This function uses a non-reentrant model
;;
psect	text3,class=CODE,space=0,reloc=2,group=1
	file	"C:\Program Files\Microchip\xc8\v3.00\pic\sources\c99\common\doprnt.c"
	line	1817
global __ptext3
__ptext3:
psect	text3
	file	"C:\Program Files\Microchip\xc8\v3.00\pic\sources\c99\common\doprnt.c"
	line	1817
	
_vfprintf:; BSR set to: 0

;incstack = 0
	callstack 19
	line	1822
	
l2837:
		movff	(c:vfprintf@fmt),(c:vfprintf@cfmt)
	movff	(c:vfprintf@fmt+1),(c:vfprintf@cfmt+1)

	line	1824
	
l2839:
	movlw	high(0)
	movwf	((c:_nout+1))^00h,c
	movlw	low(0)
	movwf	((c:_nout))^00h,c
	line	1826
	goto	l2843
	line	1828
	
l2841:
		movff	(c:vfprintf@fp),(c:vfpfcnvrt@fp)

		movlw	low(vfprintf@cfmt)
	movwf	((c:vfpfcnvrt@fmt))^00h,c

		movff	(c:vfprintf@ap),(c:vfpfcnvrt@ap)
	clrf	((c:vfpfcnvrt@ap+1))^00h,c

	call	_vfpfcnvrt	;wreg free
	movf	(0+?_vfpfcnvrt)^00h,c,w
	addwf	((c:_nout))^00h,c
	movf	(1+?_vfpfcnvrt)^00h,c,w
	addwfc	((c:_nout+1))^00h,c

	line	1826
	
l2843:
	movff	(c:vfprintf@cfmt),tblptrl
	movff	(c:vfprintf@cfmt+1),tblptrh
	if	0	;tblptru may be non-zero
	clrf	tblptru
	endif
	if	0	;tblptru may be non-zero
	global __mediumconst
movlw	low highword(__mediumconst)
	movwf	tblptru
	endif
	tblrd	*
	
	movf	tablat,w
	iorlw	0
	btfss	status,2
	goto	u2871
	goto	u2870
u2871:
	goto	l2841
u2870:
	
l1019:
	line	1833
	movff	(c:_nout),(c:?_vfprintf)
	movff	(c:_nout+1),(c:?_vfprintf+1)
	line	1840
	
l1020:
	return	;funcret
	callstack 0
GLOBAL	__end_of_vfprintf
	__end_of_vfprintf:
	signat	_vfprintf,12410
	global	_vfpfcnvrt

;; *************** function _vfpfcnvrt *****************
;; Defined at:
;;		line 1177 in file "C:\Program Files\Microchip\xc8\v3.00\pic\sources\c99\common\doprnt.c"
;; Parameters:    Size  Location     Type
;;  fp              1   48[COMRAM] PTR struct _IO_FILE
;;		 -> sprintf@f(11), 
;;  fmt             1   49[COMRAM] PTR PTR unsigned char 
;;		 -> vfprintf@cfmt(2), 
;;  ap              2   50[COMRAM] PTR PTR void 
;;		 -> sprintf@ap(1), 
;; Auto vars:     Size  Location     Type
;;  convarg         4   54[COMRAM] struct .
;;  cp              2   60[COMRAM] PTR unsigned char 
;;		 -> STR_29(18), STR_28(32), STR_25(33), STR_24(18), 
;;		 -> STR_21(26), STR_20(8), STR_19(6), STR_18(8), 
;;		 -> STR_17(25), STR_14(464), STR_8(294), STR_7(339), 
;;  c               1   59[COMRAM] unsigned char 
;;  done            1   58[COMRAM] _Bool 
;; Return value:  Size  Location     Type
;;                  2   48[COMRAM] int 
;; Registers used:
;;		wreg, fsr1l, fsr1h, fsr2l, fsr2h, status,2, status,0, tblptrl, tblptrh, tblptru, prodl, prodh, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5
;;      Params:         4       0       0       0       0       0       0
;;      Locals:         8       0       0       0       0       0       0
;;      Temps:          2       0       0       0       0       0       0
;;      Totals:        14       0       0       0       0       0       0
;;Total ram usage:       14 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 8
;; This function calls:
;;		_ctoa
;;		_fputc
;;		_read_prec_or_width
;;		_stoa
;;		_utoa
;; This function is called by:
;;		_vfprintf
;; This function uses a non-reentrant model
;;
psect	text4,class=CODE,space=0,reloc=2,group=1
	line	1177
global __ptext4
__ptext4:
psect	text4
	file	"C:\Program Files\Microchip\xc8\v3.00\pic\sources\c99\common\doprnt.c"
	line	1177
	
_vfpfcnvrt:
;incstack = 0
	callstack 19
	line	1201
	
l2725:
	movf	((c:vfpfcnvrt@fmt))^00h,c,w
	movwf	fsr2l
	clrf	fsr2h
	movff	postinc2,tblptrl
	movff	postdec2,tblptrh
	if	0	;tblptru may be non-zero
	clrf	tblptru
	endif
	if	0	;tblptru may be non-zero
	global __mediumconst
movlw	low highword(__mediumconst)
	movwf	tblptru
	endif
	tblrd	*
	
	movf	tablat,w
	xorlw	025h
	btfss	status,2
	goto	u2761
	goto	u2760
u2761:
	goto	l2829
u2760:
	line	1202
	
l2727:
	movf	((c:vfpfcnvrt@fmt))^00h,c,w
	movwf	fsr2l
	clrf	fsr2h
	incf	postinc2
	movlw	0
	addwfc	postdec2
	line	1204
	
l2729:
	movlw	high(0)
	movwf	((c:_width+1))^00h,c
	movlw	low(0)
	movwf	((c:_width))^00h,c
	movff	(c:_width),(c:_flags)
	line	1205
	
l2731:
	setf	((c:_prec))^00h,c
	setf	((c:_prec+1))^00h,c
	line	1209
	
l2733:
	clrf	((c:vfpfcnvrt@done))^00h,c
	line	1210
	goto	l2749
	line	1214
	
l2735:
	bsf	(0+(0/8)+(c:_flags))^00h,c,(0)&7
	line	1215
	
l2737:
	movf	((c:vfpfcnvrt@fmt))^00h,c,w
	movwf	fsr2l
	clrf	fsr2h
	incf	postinc2
	movlw	0
	addwfc	postdec2
	line	1216
	goto	l2749
	line	1220
	
l2739:
	bsf	(0+(1/8)+(c:_flags))^00h,c,(1)&7
	goto	l2737
	line	1243
	
l2743:
	movlw	low(01h)
	movwf	((c:vfpfcnvrt@done))^00h,c
	line	1244
	goto	l2749
	line	1245
	
l2747:
	movf	((c:vfpfcnvrt@fmt))^00h,c,w
	movwf	fsr2l
	clrf	fsr2h
	movff	postinc2,tblptrl
	movff	postdec2,tblptrh
	if	0	;tblptru may be non-zero
	clrf	tblptru
	endif
	if	0	;tblptru may be non-zero
	global __mediumconst
movlw	low highword(__mediumconst)
	movwf	tblptru
	endif
	tblrd	*
	
	movf	tablat,w
	; Switch size 1, requested type "simple"
; Number of cases is 2, Range of values is 45 to 48
; switch strategies available:
; Name         Instructions Cycles
; simple_byte            7     4 (average)
;	Chosen strategy is simple_byte

	xorlw	45^0	; case 45
	skipnz
	goto	l2735
	xorlw	48^45	; case 48
	skipnz
	goto	l2739
	goto	l2743

	line	1210
	
l2749:
	movf	((c:vfpfcnvrt@done))^00h,c,w
	btfsc	status,2
	goto	u2771
	goto	u2770
u2771:
	goto	l2747
u2770:
	
l991:
	line	1248
	
	btfss	((c:_flags))^00h,c,(0)&7
	goto	u2781
	goto	u2780
u2781:
	goto	l2753
u2780:
	line	1249
	
l2751:
	bcf	(0+(1/8)+(c:_flags))^00h,c,(1)&7
	line	1256
	
l2753:
		movff	(c:vfpfcnvrt@fmt),(c:read_prec_or_width@fmt)

		movff	(c:vfpfcnvrt@ap),(c:read_prec_or_width@ap)

	call	_read_prec_or_width	;wreg free
	movff	0+?_read_prec_or_width,(c:_width)
	movff	1+?_read_prec_or_width,(c:_width+1)
	line	1257
	
l2755:
	btfsc	((c:_width+1))^00h,c,7
	goto	u2790
	goto	u2791

u2791:
	goto	l2759
u2790:
	line	1258
	
l2757:
	bsf	(0+(0/8)+(c:_flags))^00h,c,(0)&7
	line	1259
	negf	((c:_width))^00h,c
	comf	((c:_width+1))^00h,c
	btfsc	status,0
	incf	((c:_width+1))^00h,c
	line	1273
	
l2759:
	movf	((c:vfpfcnvrt@fmt))^00h,c,w
	movwf	fsr2l
	clrf	fsr2h
	movff	postinc2,tblptrl
	movff	postdec2,tblptrh
	if	0	;tblptru may be non-zero
	clrf	tblptru
	endif
	if	0	;tblptru may be non-zero
	global __mediumconst
movlw	low highword(__mediumconst)
	movwf	tblptru
	endif
	tblrd	*
	
	movf	tablat,w
	xorlw	063h
	btfss	status,2
	goto	u2801
	goto	u2800
u2801:
	goto	l2769
u2800:
	line	1274
	
l2761:
	movf	((c:vfpfcnvrt@fmt))^00h,c,w
	movwf	fsr2l
	clrf	fsr2h
	incf	postinc2
	movlw	0
	addwfc	postdec2
	line	1275
	
l2763:
	movff	(c:vfpfcnvrt@ap),fsr2l
	movff	(c:vfpfcnvrt@ap+1),fsr2h
	movf	indf2,w
	incf	indf2
	incf	indf2
	movwf	fsr2l
	clrf	fsr2h
	movf	indf2,w
	movwf	((c:vfpfcnvrt@c))^00h,c
	line	1284
	
l2765:
		movff	(c:vfpfcnvrt@fp),(c:ctoa@fp)

	movff	(c:vfpfcnvrt@c),(c:ctoa@c)
	call	_ctoa	;wreg free
	movff	0+?_ctoa,(c:?_vfpfcnvrt)
	movff	1+?_ctoa,(c:?_vfpfcnvrt+1)
	goto	l995
	line	1291
	
l2769:
	movf	((c:vfpfcnvrt@fmt))^00h,c,w
	movwf	fsr2l
	clrf	fsr2h
	movff	postinc2,(c:vfpfcnvrt@cp)
	movff	postdec2,(c:vfpfcnvrt@cp+1)
	line	1293
	
l2771:
	movff	(c:vfpfcnvrt@cp),tblptrl
	movff	(c:vfpfcnvrt@cp+1),tblptrh
	if	0	;tblptru may be non-zero
	clrf	tblptru
	endif
	if	0	;tblptru may be non-zero
	global __mediumconst
movlw	low highword(__mediumconst)
	movwf	tblptru
	endif
	tblrd	*
	
	movff	tablat,(c:vfpfcnvrt@c)
	line	1294
	goto	l2779
	line	1309
	
l2773:
	infsnz	((c:vfpfcnvrt@cp))^00h,c
	incf	((c:vfpfcnvrt@cp+1))^00h,c
	line	1316
	goto	l2781
	line	1350
	
l2775:
	movlw	low(069h)
	movwf	((c:vfpfcnvrt@c))^00h,c
	line	1351
	goto	l2781
	line	1352
	
l1000:
	line	1353
	clrf	((c:vfpfcnvrt@c))^00h,c
	line	1354
	goto	l2781
	line	1355
	
l2779:
	movf	((c:vfpfcnvrt@c))^00h,c,w
	; Switch size 1, requested type "simple"
; Number of cases is 2, Range of values is 108 to 117
; switch strategies available:
; Name         Instructions Cycles
; simple_byte            7     4 (average)
;	Chosen strategy is simple_byte

	xorlw	108^0	; case 108
	skipnz
	goto	l2773
	xorlw	117^108	; case 117
	skipnz
	goto	l2775
	goto	l1000

	line	1439
	
l2781:
	movff	(c:vfpfcnvrt@cp),tblptrl
	movff	(c:vfpfcnvrt@cp+1),tblptrh
	if	0	;tblptru may be non-zero
	clrf	tblptru
	endif
	if	0	;tblptru may be non-zero
	global __mediumconst
movlw	low highword(__mediumconst)
	movwf	tblptru
	endif
	tblrd	*
	
	movf	tablat,w
	xorlw	075h
	btfss	status,2
	goto	u2811
	goto	u2810
u2811:
	goto	l1001
u2810:
	goto	l2789
	line	1456
	
l2783:
	movff	(c:vfpfcnvrt@ap),fsr2l
	movff	(c:vfpfcnvrt@ap+1),fsr2h
	movf	indf2,w
	incf	indf2
	incf	indf2
	movwf	fsr2l
	clrf	fsr2h
	movff	postinc2,??_vfpfcnvrt+0+0
	movff	postdec2,??_vfpfcnvrt+0+0+1
	movff	??_vfpfcnvrt+0+0,(c:vfpfcnvrt@convarg)
	movff	??_vfpfcnvrt+0+1,(c:vfpfcnvrt@convarg+1)
	clrf	((c:vfpfcnvrt@convarg+2))^00h,c
	clrf	((c:vfpfcnvrt@convarg+3))^00h,c
	line	1457
	goto	l2791
	line	1470
	
l2785:
	movff	(c:vfpfcnvrt@ap),fsr2l
	movff	(c:vfpfcnvrt@ap+1),fsr2h
	movlw	04h
	addwf	indf2,f
	subwf	indf2,w
	movwf	fsr2l
	clrf	fsr2h
	movff	postinc2,(c:vfpfcnvrt@convarg)
	movff	postinc2,(c:vfpfcnvrt@convarg+1)
	movff	postinc2,(c:vfpfcnvrt@convarg+2)
	movff	postinc2,(c:vfpfcnvrt@convarg+3)
	line	1471
	goto	l2791
	line	1493
	
l2789:
	movf	((c:vfpfcnvrt@c))^00h,c,w
	; Switch size 1, requested type "simple"
; Number of cases is 2, Range of values is 105 to 108
; switch strategies available:
; Name         Instructions Cycles
; simple_byte            7     4 (average)
;	Chosen strategy is simple_byte

	xorlw	105^0	; case 105
	skipnz
	goto	l2783
	xorlw	108^105	; case 108
	skipnz
	goto	l2785
	goto	l2791

	line	1497
	
l2791:
	movlw	01h
	addwf	((c:vfpfcnvrt@cp))^00h,c,w
	movwf	(??_vfpfcnvrt+0+0)^00h,c
	movlw	0
	addwfc	((c:vfpfcnvrt@cp+1))^00h,c,w
	movwf	(??_vfpfcnvrt+0+0+1)^00h,c
	movf	((c:vfpfcnvrt@fmt))^00h,c,w
	movwf	fsr2l
	clrf	fsr2h
	movff	??_vfpfcnvrt+0+0,postinc2
	movff	??_vfpfcnvrt+0+1,postdec2

	line	1498
	goto	l2799
	line	1542
	
l2793:
		movff	(c:vfpfcnvrt@fp),(c:utoa@fp)

	movff	(c:vfpfcnvrt@convarg),(c:utoa@d)
	movff	(c:vfpfcnvrt@convarg+1),(c:utoa@d+1)
	movff	(c:vfpfcnvrt@convarg+2),(c:utoa@d+2)
	movff	(c:vfpfcnvrt@convarg+3),(c:utoa@d+3)
	call	_utoa	;wreg free
	movff	0+?_utoa,(c:?_vfpfcnvrt)
	movff	1+?_utoa,(c:?_vfpfcnvrt+1)
	goto	l995
	line	1589
	
l2799:
	movff	(c:vfpfcnvrt@cp),tblptrl
	movff	(c:vfpfcnvrt@cp+1),tblptrh
	if	0	;tblptru may be non-zero
	clrf	tblptru
	endif
	if	0	;tblptru may be non-zero
	global __mediumconst
movlw	low highword(__mediumconst)
	movwf	tblptru
	endif
	tblrd	*
	
	movf	tablat,w
	; Switch size 1, requested type "simple"
; Number of cases is 1, Range of values is 117 to 117
; switch strategies available:
; Name         Instructions Cycles
; simple_byte            4     3 (average)
;	Chosen strategy is simple_byte

	xorlw	117^0	; case 117
	skipnz
	goto	l2793
	goto	l1001

	line	1590
	
l1001:
	line	1656
	clrf	((c:vfpfcnvrt@done))^00h,c
	line	1657
	
l2801:
	movf	((c:vfpfcnvrt@fmt))^00h,c,w
	movwf	fsr2l
	clrf	fsr2h
	movff	postinc2,tblptrl
	movff	postdec2,tblptrh
	if	0	;tblptru may be non-zero
	clrf	tblptru
	endif
	if	0	;tblptru may be non-zero
	global __mediumconst
movlw	low highword(__mediumconst)
	movwf	tblptru
	endif
	tblrd	*
	
	movf	tablat,w
	xorlw	073h
	btfss	status,2
	goto	u2821
	goto	u2820
u2821:
	goto	l2807
u2820:
	line	1658
	
l2803:
	movf	((c:vfpfcnvrt@fmt))^00h,c,w
	movwf	fsr2l
	clrf	fsr2h
	incf	postinc2
	movlw	0
	addwfc	postdec2
	line	1659
	
l2805:
	movlw	low(01h)
	movwf	((c:vfpfcnvrt@done))^00h,c
	line	1660
	goto	l2817
	line	1661
	
l2807:
	movf	((c:vfpfcnvrt@fmt))^00h,c,w
	movwf	fsr2l
	clrf	fsr2h
	movff	postinc2,tblptrl
	movff	postdec2,tblptrh
	if	0	;tblptru may be non-zero
	clrf	tblptru
	endif
	if	0	;tblptru may be non-zero
	global __mediumconst
movlw	low highword(__mediumconst)
	movwf	tblptru
	endif
	tblrd	*
	
	movf	tablat,w
	xorlw	06Ch
	btfss	status,2
	goto	u2831
	goto	u2830
u2831:
	goto	l2817
u2830:
	
l2809:
	movf	((c:vfpfcnvrt@fmt))^00h,c,w
	movwf	fsr2l
	clrf	fsr2h
	movff	postinc2,??_vfpfcnvrt+0+0
	movff	postdec2,??_vfpfcnvrt+0+0+1
	movlw	01h
	addwf	(??_vfpfcnvrt+0+0)^00h,c
	movlw	0
	addwfc	(??_vfpfcnvrt+0+1)^00h,c
	movff	??_vfpfcnvrt+0+0,tblptrl
	movff	??_vfpfcnvrt+0+1,tblptrh
	if	0	;tblptru may be non-zero
	clrf	tblptru
	endif
	if	0	;tblptru may be non-zero
	global __mediumconst
movlw	low highword(__mediumconst)
	movwf	tblptru
	endif
	tblrd	*
	
	movf	tablat,w
	xorlw	06Ch
	btfss	status,2
	goto	u2841
	goto	u2840
u2841:
	goto	l2817
u2840:
	
l2811:
	movf	((c:vfpfcnvrt@fmt))^00h,c,w
	movwf	fsr2l
	clrf	fsr2h
	movff	postinc2,??_vfpfcnvrt+0+0
	movff	postdec2,??_vfpfcnvrt+0+0+1
	movlw	02h
	addwf	(??_vfpfcnvrt+0+0)^00h,c
	movlw	0
	addwfc	(??_vfpfcnvrt+0+1)^00h,c
	movff	??_vfpfcnvrt+0+0,tblptrl
	movff	??_vfpfcnvrt+0+1,tblptrh
	if	0	;tblptru may be non-zero
	clrf	tblptru
	endif
	if	0	;tblptru may be non-zero
	global __mediumconst
movlw	low highword(__mediumconst)
	movwf	tblptru
	endif
	tblrd	*
	
	movf	tablat,w
	xorlw	073h
	btfss	status,2
	goto	u2851
	goto	u2850
u2851:
	goto	l2817
u2850:
	line	1662
	
l2813:
	movf	((c:vfpfcnvrt@fmt))^00h,c,w
	movwf	fsr2l
	clrf	fsr2h
	movlw	03h
	addwf	postinc2
	movlw	0
	addwfc	postdec2
	goto	l2805
	line	1665
	
l2817:
	movf	((c:vfpfcnvrt@done))^00h,c,w
	btfsc	status,2
	goto	u2861
	goto	u2860
u2861:
	goto	l2823
u2860:
	line	1682
	
l2819:
		movff	(c:vfpfcnvrt@fp),(c:stoa@fp)

	movff	(c:vfpfcnvrt@ap),fsr2l
	movff	(c:vfpfcnvrt@ap+1),fsr2h
	movlw	02h
	addwf	indf2,f
	subwf	indf2,w
	movwf	fsr2l
	clrf	fsr2h
	movff	postinc2,(c:stoa@s)
	movff	postinc2,(c:stoa@s+1)
	call	_stoa	;wreg free
	movff	0+?_stoa,(c:?_vfpfcnvrt)
	movff	1+?_stoa,(c:?_vfpfcnvrt+1)
	goto	l995
	line	1806
	
l2823:
	movf	((c:vfpfcnvrt@fmt))^00h,c,w
	movwf	fsr2l
	clrf	fsr2h
	incf	postinc2
	movlw	0
	addwfc	postdec2
	line	1807
	
l2825:
	movlw	high(0)
	movwf	((c:?_vfpfcnvrt+1))^00h,c
	movlw	low(0)
	movwf	((c:?_vfpfcnvrt))^00h,c
	goto	l995
	line	1811
	
l2829:
	movf	((c:vfpfcnvrt@fmt))^00h,c,w
	movwf	fsr2l
	clrf	fsr2h
	movff	postinc2,tblptrl
	movff	postdec2,tblptrh
	if	0	;tblptru may be non-zero
	clrf	tblptru
	endif
	if	0	;tblptru may be non-zero
	global __mediumconst
movlw	low highword(__mediumconst)
	movwf	tblptru
	endif
	tblrd	*
	
	movf	tablat,w

	movwf	((c:fputc@c))^00h,c
	clrf	((c:fputc@c+1))^00h,c
		movff	(c:vfpfcnvrt@fp),(c:fputc@fp)

	call	_fputc	;wreg free
	line	1812
	
l2831:
	movf	((c:vfpfcnvrt@fmt))^00h,c,w
	movwf	fsr2l
	clrf	fsr2h
	incf	postinc2
	movlw	0
	addwfc	postdec2
	line	1813
	
l2833:
	movlw	high(01h)
	movwf	((c:?_vfpfcnvrt+1))^00h,c
	movlw	low(01h)
	movwf	((c:?_vfpfcnvrt))^00h,c
	line	1814
	
l995:
	return	;funcret
	callstack 0
GLOBAL	__end_of_vfpfcnvrt
	__end_of_vfpfcnvrt:
	signat	_vfpfcnvrt,12410
	global	_utoa

;; *************** function _utoa *****************
;; Defined at:
;;		line 1001 in file "C:\Program Files\Microchip\xc8\v3.00\pic\sources\c99\common\doprnt.c"
;; Parameters:    Size  Location     Type
;;  fp              1   38[COMRAM] PTR struct _IO_FILE
;;		 -> sprintf@f(11), 
;;  d               4   39[COMRAM] unsigned long 
;; Auto vars:     Size  Location     Type
;;  i               2   46[COMRAM] int 
;;  w               2   44[COMRAM] int 
;;  p               1   43[COMRAM] _Bool 
;; Return value:  Size  Location     Type
;;                  2   38[COMRAM] int 
;; Registers used:
;;		wreg, fsr1l, fsr1h, fsr2l, fsr2h, status,2, status,0, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5
;;      Params:         5       0       0       0       0       0       0
;;      Locals:         5       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0
;;      Totals:        10       0       0       0       0       0       0
;;Total ram usage:       10 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 7
;; This function calls:
;;		___lldiv
;;		___llmod
;;		_pad
;; This function is called by:
;;		_vfpfcnvrt
;; This function uses a non-reentrant model
;;
psect	text5,class=CODE,space=0,reloc=2,group=1
	line	1001
global __ptext5
__ptext5:
psect	text5
	file	"C:\Program Files\Microchip\xc8\v3.00\pic\sources\c99\common\doprnt.c"
	line	1001
	
_utoa:
;incstack = 0
	callstack 19
	line	1007
	
l2681:
	movlw	low(01h)
	movwf	((c:utoa@p))^00h,c
	line	1019
	
l2683:
	movff	(c:_width),(c:utoa@w)
	movff	(c:_width+1),(c:utoa@w+1)
	line	1022
	movlw	high(01Fh)
	movwf	((c:utoa@i+1))^00h,c
	movlw	low(01Fh)
	movwf	((c:utoa@i))^00h,c
	line	1023
	
l2685:
	movlb	0	; () banked
	clrf	(0+(_dbuf+01Fh))&0ffh
	line	1024
	goto	l2697
	line	1034
	
l2687:
	decf	((c:utoa@i))^00h,c
	btfss	status,0
	decf	((c:utoa@i+1))^00h,c
	line	1035
	
l2689:
	movf	((c:utoa@i))^00h,c,w
	addlw	low(_dbuf)
	movwf	fsr2l
	clrf	fsr2h
	movff	(c:utoa@d),(c:___llmod@dividend)
	movff	(c:utoa@d+1),(c:___llmod@dividend+1)
	movff	(c:utoa@d+2),(c:___llmod@dividend+2)
	movff	(c:utoa@d+3),(c:___llmod@dividend+3)
	movlw	low(0Ah)
	movwf	((c:___llmod@divisor))^00h,c
	movlw	high(0Ah)
	movwf	((c:___llmod@divisor+1))^00h,c
	movlw	low highword(0Ah)
	movwf	((c:___llmod@divisor+2))^00h,c
	movlw	high highword(0Ah)
	movwf	((c:___llmod@divisor+3))^00h,c
	call	___llmod	;wreg free
	movf	(0+?___llmod)^00h,c,w
	addlw	low(030h)
	movwf	indf2,c

	line	1039
	
l2691:
	clrf	((c:utoa@p))^00h,c
	line	1041
	
l2693:
	decf	((c:utoa@w))^00h,c
	btfss	status,0
	decf	((c:utoa@w+1))^00h,c
	line	1042
	
l2695:
	movff	(c:utoa@d),(c:___lldiv@dividend)
	movff	(c:utoa@d+1),(c:___lldiv@dividend+1)
	movff	(c:utoa@d+2),(c:___lldiv@dividend+2)
	movff	(c:utoa@d+3),(c:___lldiv@dividend+3)
	movlw	low(0Ah)
	movwf	((c:___lldiv@divisor))^00h,c
	movlw	high(0Ah)
	movwf	((c:___lldiv@divisor+1))^00h,c
	movlw	low highword(0Ah)
	movwf	((c:___lldiv@divisor+2))^00h,c
	movlw	high highword(0Ah)
	movwf	((c:___lldiv@divisor+3))^00h,c
	call	___lldiv	;wreg free
	movff	0+?___lldiv,(c:utoa@d)
	movff	1+?___lldiv,(c:utoa@d+1)
	movff	2+?___lldiv,(c:utoa@d+2)
	movff	3+?___lldiv,(c:utoa@d+3)
	
	line	1024
	
l2697:
	movf	((c:utoa@i))^00h,c,w
iorwf	((c:utoa@i+1))^00h,c,w
	btfsc	status,2
	goto	u2691
	goto	u2690

u2691:
	goto	l2707
u2690:
	
l2699:
	movf	((c:utoa@d))^00h,c,w
iorwf	((c:utoa@d+1))^00h,c,w
iorwf	((c:utoa@d+2))^00h,c,w
iorwf	((c:utoa@d+3))^00h,c,w
	btfss	status,2
	goto	u2701
	goto	u2700

u2701:
	goto	l2687
u2700:
	
l2701:
	movf	((c:utoa@p))^00h,c,w
	btfss	status,2
	goto	u2711
	goto	u2710
u2711:
	goto	l2687
u2710:
	
l2703:
	btfsc	((c:utoa@w+1))^00h,c,7
	goto	u2721
	movf	((c:utoa@w+1))^00h,c,w
	bnz	u2720
	decf	((c:utoa@w))^00h,c,w
	btfss	status,0
	goto	u2721
	goto	u2720

u2721:
	goto	l2707
u2720:
	
l2705:
	
	btfsc	((c:_flags))^00h,c,(1)&7
	goto	u2731
	goto	u2730
u2731:
	goto	l2687
u2730:
	line	1046
	
l2707:
		movff	(c:utoa@fp),(c:pad@fp)

	movf	((c:utoa@i))^00h,c,w
	addlw	low(_dbuf)
	movwf	((c:pad@buf))^00h,c
	movff	(c:utoa@w),(c:pad@p)
	movff	(c:utoa@w+1),(c:pad@p+1)
	call	_pad	;wreg free
	movff	0+?_pad,(c:?_utoa)
	movff	1+?_pad,(c:?_utoa+1)
	line	1047
	
l972:
	return	;funcret
	callstack 0
GLOBAL	__end_of_utoa
	__end_of_utoa:
	signat	_utoa,8314
	global	_pad

;; *************** function _pad *****************
;; Defined at:
;;		line 193 in file "C:\Program Files\Microchip\xc8\v3.00\pic\sources\c99\common\doprnt.c"
;; Parameters:    Size  Location     Type
;;  fp              1   31[COMRAM] PTR struct _IO_FILE
;;		 -> sprintf@f(11), 
;;  buf             1   32[COMRAM] PTR unsigned char 
;;		 -> dbuf(32), 
;;  p               2   33[COMRAM] int 
;; Auto vars:     Size  Location     Type
;;  i               2   36[COMRAM] int 
;; Return value:  Size  Location     Type
;;                  2   31[COMRAM] int 
;; Registers used:
;;		wreg, fsr1l, fsr1h, fsr2l, fsr2h, status,2, status,0, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5
;;      Params:         4       0       0       0       0       0       0
;;      Locals:         2       0       0       0       0       0       0
;;      Temps:          1       0       0       0       0       0       0
;;      Totals:         7       0       0       0       0       0       0
;;Total ram usage:        7 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 6
;; This function calls:
;;		_fputc
;;		_fputs
;;		_strlen
;; This function is called by:
;;		_utoa
;; This function uses a non-reentrant model
;;
psect	text6,class=CODE,space=0,reloc=2,group=1
	line	193
global __ptext6
__ptext6:
psect	text6
	file	"C:\Program Files\Microchip\xc8\v3.00\pic\sources\c99\common\doprnt.c"
	line	193
	
_pad:
;incstack = 0
	callstack 19
	line	199
	
l2601:
	
	btfss	((c:_flags))^00h,c,(0)&7
	goto	u2511
	goto	u2510
u2511:
	goto	l2605
u2510:
	line	200
	
l2603:
		movff	(c:pad@buf),(c:fputs@s)

		movff	(c:pad@fp),(c:fputs@fp)

	call	_fputs	;wreg free
	line	205
	
l2605:
	btfsc	((c:pad@p+1))^00h,c,7
	goto	u2520
	goto	u2521

u2521:
	goto	l922
u2520:
	line	206
	
l2607:
	movlw	high(0)
	movwf	((c:pad@p+1))^00h,c
	movlw	low(0)
	movwf	((c:pad@p))^00h,c
	line	207
	
l922:
	line	208
	movlw	high(0)
	movwf	((c:pad@i+1))^00h,c
	movlw	low(0)
	movwf	((c:pad@i))^00h,c
	line	209
	goto	l2613
	line	210
	
l2609:
	movlw	high(020h)
	movwf	((c:fputc@c+1))^00h,c
	movlw	low(020h)
	movwf	((c:fputc@c))^00h,c
		movff	(c:pad@fp),(c:fputc@fp)

	call	_fputc	;wreg free
	line	211
	
l2611:
	infsnz	((c:pad@i))^00h,c
	incf	((c:pad@i+1))^00h,c
	line	209
	
l2613:
		movf	((c:pad@p))^00h,c,w
	subwf	((c:pad@i))^00h,c,w
	movf	((c:pad@i+1))^00h,c,w
	xorlw	80h
	movwf	(??_pad+0+0)^00h,c
	movf	((c:pad@p+1))^00h,c,w
	xorlw	80h
	subwfb	(??_pad+0+0)^00h,c,w
	btfss	status,0
	goto	u2531
	goto	u2530

u2531:
	goto	l2609
u2530:
	
l925:
	line	216
	
	btfsc	((c:_flags))^00h,c,(0)&7
	goto	u2541
	goto	u2540
u2541:
	goto	l2617
u2540:
	line	218
	
l2615:
		movff	(c:pad@buf),(c:fputs@s)

		movff	(c:pad@fp),(c:fputs@fp)

	call	_fputs	;wreg free
	line	224
	
l2617:
		movff	(c:pad@buf),(c:strlen@s)

	call	_strlen	;wreg free
	movf	((c:pad@p))^00h,c,w
	addwf	(0+?_strlen)^00h,c,w
	movwf	((c:?_pad))^00h,c
	movf	((c:pad@p+1))^00h,c,w
	addwfc	(1+?_strlen)^00h,c,w
	movwf	1+((c:?_pad))^00h,c
	line	226
	
l927:
	return	;funcret
	callstack 0
GLOBAL	__end_of_pad
	__end_of_pad:
	signat	_pad,12410
	global	_strlen

;; *************** function _strlen *****************
;; Defined at:
;;		line 5 in file "C:\Program Files\Microchip\xc8\v3.00\pic\sources\c99\common\strlen.c"
;; Parameters:    Size  Location     Type
;;  s               1   18[COMRAM] PTR const unsigned char 
;;		 -> dbuf(32), 
;; Auto vars:     Size  Location     Type
;;  a               1   20[COMRAM] PTR const unsigned char 
;;		 -> dbuf(32), 
;; Return value:  Size  Location     Type
;;                  2   18[COMRAM] unsigned int 
;; Registers used:
;;		wreg, fsr2l, fsr2h, status,2, status,0
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5
;;      Params:         2       0       0       0       0       0       0
;;      Locals:         1       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0
;;      Totals:         3       0       0       0       0       0       0
;;Total ram usage:        3 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 3
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_pad
;; This function uses a non-reentrant model
;;
psect	text7,class=CODE,space=0,reloc=2,group=3
	file	"C:\Program Files\Microchip\xc8\v3.00\pic\sources\c99\common\strlen.c"
	line	5
global __ptext7
__ptext7:
psect	text7
	file	"C:\Program Files\Microchip\xc8\v3.00\pic\sources\c99\common\strlen.c"
	line	5
	
_strlen:
;incstack = 0
	callstack 21
	line	7
	
l2553:
		movff	(c:strlen@s),(c:strlen@a)

	line	8
	goto	l2557
	line	9
	
l2555:
	incf	((c:strlen@s))^00h,c
	line	8
	
l2557:
	movf	((c:strlen@s))^00h,c,w
	movwf	fsr2l
	clrf	fsr2h
	movf	indf2,w
	btfss	status,2
	goto	u2441
	goto	u2440
u2441:
	goto	l2555
u2440:
	line	11
	
l2559:
	movf	((c:strlen@a))^00h,c,w
	subwf	((c:strlen@s))^00h,c,w
	movwf	((c:?_strlen))^00h,c
	clrf	((c:?_strlen+1))^00h,c
	btfsc	((c:?_strlen))^00h,c,7
	decf	((c:?_strlen+1))^00h,c
	line	12
	
l1049:
	return	;funcret
	callstack 0
GLOBAL	__end_of_strlen
	__end_of_strlen:
	signat	_strlen,4218
	global	_fputs

;; *************** function _fputs *****************
;; Defined at:
;;		line 8 in file "C:\Program Files\Microchip\xc8\v3.00\pic\sources\c99\common\nf_fputs.c"
;; Parameters:    Size  Location     Type
;;  s               1   26[COMRAM] PTR const unsigned char 
;;		 -> dbuf(32), 
;;  fp              1   27[COMRAM] PTR struct _IO_FILE
;;		 -> sprintf@f(11), 
;; Auto vars:     Size  Location     Type
;;  i               2   29[COMRAM] int 
;;  c               1   28[COMRAM] unsigned char 
;; Return value:  Size  Location     Type
;;                  2   26[COMRAM] int 
;; Registers used:
;;		wreg, fsr1l, fsr1h, fsr2l, fsr2h, status,2, status,0, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5
;;      Params:         2       0       0       0       0       0       0
;;      Locals:         3       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0
;;      Totals:         5       0       0       0       0       0       0
;;Total ram usage:        5 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 5
;; This function calls:
;;		_fputc
;; This function is called by:
;;		_pad
;; This function uses a non-reentrant model
;;
psect	text8,class=CODE,space=0,reloc=2,group=3
	file	"C:\Program Files\Microchip\xc8\v3.00\pic\sources\c99\common\nf_fputs.c"
	line	8
global __ptext8
__ptext8:
psect	text8
	file	"C:\Program Files\Microchip\xc8\v3.00\pic\sources\c99\common\nf_fputs.c"
	line	8
	
_fputs:
;incstack = 0
	callstack 19
	line	13
	
l2545:
	movlw	high(0)
	movwf	((c:fputs@i+1))^00h,c
	movlw	low(0)
	movwf	((c:fputs@i))^00h,c
	line	14
	goto	l2551
	line	15
	
l2547:
	movff	(c:fputs@c),(c:fputc@c)
	clrf	((c:fputc@c+1))^00h,c
		movff	(c:fputs@fp),(c:fputc@fp)

	call	_fputc	;wreg free
	line	16
	
l2549:
	infsnz	((c:fputs@i))^00h,c
	incf	((c:fputs@i+1))^00h,c
	line	14
	
l2551:
	movf	((c:fputs@s))^00h,c,w
	addwf	((c:fputs@i))^00h,c,w
	movwf	fsr2l
	clrf	fsr2h
	movf	indf2,w
	movwf	((c:fputs@c))^00h,c
	movf	((c:fputs@c))^00h,c,w
	btfss	status,2
	goto	u2431
	goto	u2430
u2431:
	goto	l2547
u2430:
	line	19
	
l1040:
	return	;funcret
	callstack 0
GLOBAL	__end_of_fputs
	__end_of_fputs:
	signat	_fputs,8314
	global	___llmod

;; *************** function ___llmod *****************
;; Defined at:
;;		line 7 in file "C:\Program Files\Microchip\xc8\v3.00\pic\sources\c99\common\llmod.c"
;; Parameters:    Size  Location     Type
;;  dividend        4   18[COMRAM] unsigned long 
;;  divisor         4   22[COMRAM] unsigned long 
;; Auto vars:     Size  Location     Type
;;  counter         1   26[COMRAM] unsigned char 
;; Return value:  Size  Location     Type
;;                  4   18[COMRAM] unsigned long 
;; Registers used:
;;		wreg, status,2, status,0
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5
;;      Params:         8       0       0       0       0       0       0
;;      Locals:         1       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0
;;      Totals:         9       0       0       0       0       0       0
;;Total ram usage:        9 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 3
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_utoa
;; This function uses a non-reentrant model
;;
psect	text9,class=CODE,space=0,reloc=2,group=2
	file	"C:\Program Files\Microchip\xc8\v3.00\pic\sources\c99\common\llmod.c"
	line	7
global __ptext9
__ptext9:
psect	text9
	file	"C:\Program Files\Microchip\xc8\v3.00\pic\sources\c99\common\llmod.c"
	line	7
	
___llmod:
;incstack = 0
	callstack 22
	line	12
	
l2585:
	movf	((c:___llmod@divisor))^00h,c,w
iorwf	((c:___llmod@divisor+1))^00h,c,w
iorwf	((c:___llmod@divisor+2))^00h,c,w
iorwf	((c:___llmod@divisor+3))^00h,c,w
	btfsc	status,2
	goto	u2481
	goto	u2480

u2481:
	goto	l642
u2480:
	line	13
	
l2587:
	movlw	low(01h)
	movwf	((c:___llmod@counter))^00h,c
	line	14
	goto	l2591
	line	15
	
l2589:
	bcf	status,0
	rlcf	((c:___llmod@divisor))^00h,c
	rlcf	((c:___llmod@divisor+1))^00h,c
	rlcf	((c:___llmod@divisor+2))^00h,c
	rlcf	((c:___llmod@divisor+3))^00h,c
	line	16
	incf	((c:___llmod@counter))^00h,c
	line	14
	
l2591:
	
	btfss	((c:___llmod@divisor+3))^00h,c,(31)&7
	goto	u2491
	goto	u2490
u2491:
	goto	l2589
u2490:
	line	19
	
l2593:
		movf	((c:___llmod@divisor))^00h,c,w
	subwf	((c:___llmod@dividend))^00h,c,w
	movf	((c:___llmod@divisor+1))^00h,c,w
	subwfb	((c:___llmod@dividend+1))^00h,c,w
	movf	((c:___llmod@divisor+2))^00h,c,w
	subwfb	((c:___llmod@dividend+2))^00h,c,w
	movf	((c:___llmod@divisor+3))^00h,c,w
	subwfb	((c:___llmod@dividend+3))^00h,c,w
	btfss	status,0
	goto	u2501
	goto	u2500

u2501:
	goto	l2597
u2500:
	line	20
	
l2595:
	movf	((c:___llmod@divisor))^00h,c,w
	subwf	((c:___llmod@dividend))^00h,c
	movf	((c:___llmod@divisor+1))^00h,c,w
	subwfb	((c:___llmod@dividend+1))^00h,c
	movf	((c:___llmod@divisor+2))^00h,c,w
	subwfb	((c:___llmod@dividend+2))^00h,c
	movf	((c:___llmod@divisor+3))^00h,c,w
	subwfb	((c:___llmod@dividend+3))^00h,c
	line	21
	
l2597:
	bcf	status,0
	rrcf	((c:___llmod@divisor+3))^00h,c
	rrcf	((c:___llmod@divisor+2))^00h,c
	rrcf	((c:___llmod@divisor+1))^00h,c
	rrcf	((c:___llmod@divisor))^00h,c
	line	22
	
l2599:
	decfsz	((c:___llmod@counter))^00h,c
	
	goto	l2593
	line	23
	
l642:
	line	24
	movff	(c:___llmod@dividend),(c:?___llmod)
	movff	(c:___llmod@dividend+1),(c:?___llmod+1)
	movff	(c:___llmod@dividend+2),(c:?___llmod+2)
	movff	(c:___llmod@dividend+3),(c:?___llmod+3)
	line	25
	
l649:
	return	;funcret
	callstack 0
GLOBAL	__end_of___llmod
	__end_of___llmod:
	signat	___llmod,8316
	global	___lldiv

;; *************** function ___lldiv *****************
;; Defined at:
;;		line 7 in file "C:\Program Files\Microchip\xc8\v3.00\pic\sources\c99\common\__lldiv.c"
;; Parameters:    Size  Location     Type
;;  dividend        4   18[COMRAM] unsigned long 
;;  divisor         4   22[COMRAM] unsigned long 
;; Auto vars:     Size  Location     Type
;;  quotient        4   26[COMRAM] unsigned long 
;;  counter         1   30[COMRAM] unsigned char 
;; Return value:  Size  Location     Type
;;                  4   18[COMRAM] unsigned long 
;; Registers used:
;;		wreg, status,2, status,0
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5
;;      Params:         8       0       0       0       0       0       0
;;      Locals:         5       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0
;;      Totals:        13       0       0       0       0       0       0
;;Total ram usage:       13 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 3
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_utoa
;; This function uses a non-reentrant model
;;
psect	text10,class=CODE,space=0,reloc=2,group=2
	file	"C:\Program Files\Microchip\xc8\v3.00\pic\sources\c99\common\__lldiv.c"
	line	7
global __ptext10
__ptext10:
psect	text10
	file	"C:\Program Files\Microchip\xc8\v3.00\pic\sources\c99\common\__lldiv.c"
	line	7
	
___lldiv:
;incstack = 0
	callstack 22
	line	13
	
l2563:
	movlw	low(0)
	movwf	((c:___lldiv@quotient))^00h,c
	movlw	high(0)
	movwf	((c:___lldiv@quotient+1))^00h,c
	movlw	low highword(0)
	movwf	((c:___lldiv@quotient+2))^00h,c
	movlw	high highword(0)
	movwf	((c:___lldiv@quotient+3))^00h,c
	line	14
	
l2565:
	movf	((c:___lldiv@divisor))^00h,c,w
iorwf	((c:___lldiv@divisor+1))^00h,c,w
iorwf	((c:___lldiv@divisor+2))^00h,c,w
iorwf	((c:___lldiv@divisor+3))^00h,c,w
	btfsc	status,2
	goto	u2451
	goto	u2450

u2451:
	goto	l249
u2450:
	line	15
	
l2567:
	movlw	low(01h)
	movwf	((c:___lldiv@counter))^00h,c
	line	16
	goto	l2571
	line	17
	
l2569:
	bcf	status,0
	rlcf	((c:___lldiv@divisor))^00h,c
	rlcf	((c:___lldiv@divisor+1))^00h,c
	rlcf	((c:___lldiv@divisor+2))^00h,c
	rlcf	((c:___lldiv@divisor+3))^00h,c
	line	18
	incf	((c:___lldiv@counter))^00h,c
	line	16
	
l2571:
	
	btfss	((c:___lldiv@divisor+3))^00h,c,(31)&7
	goto	u2461
	goto	u2460
u2461:
	goto	l2569
u2460:
	line	21
	
l2573:
	bcf	status,0
	rlcf	((c:___lldiv@quotient))^00h,c
	rlcf	((c:___lldiv@quotient+1))^00h,c
	rlcf	((c:___lldiv@quotient+2))^00h,c
	rlcf	((c:___lldiv@quotient+3))^00h,c
	line	22
	
l2575:
		movf	((c:___lldiv@divisor))^00h,c,w
	subwf	((c:___lldiv@dividend))^00h,c,w
	movf	((c:___lldiv@divisor+1))^00h,c,w
	subwfb	((c:___lldiv@dividend+1))^00h,c,w
	movf	((c:___lldiv@divisor+2))^00h,c,w
	subwfb	((c:___lldiv@dividend+2))^00h,c,w
	movf	((c:___lldiv@divisor+3))^00h,c,w
	subwfb	((c:___lldiv@dividend+3))^00h,c,w
	btfss	status,0
	goto	u2471
	goto	u2470

u2471:
	goto	l2581
u2470:
	line	23
	
l2577:
	movf	((c:___lldiv@divisor))^00h,c,w
	subwf	((c:___lldiv@dividend))^00h,c
	movf	((c:___lldiv@divisor+1))^00h,c,w
	subwfb	((c:___lldiv@dividend+1))^00h,c
	movf	((c:___lldiv@divisor+2))^00h,c,w
	subwfb	((c:___lldiv@dividend+2))^00h,c
	movf	((c:___lldiv@divisor+3))^00h,c,w
	subwfb	((c:___lldiv@dividend+3))^00h,c
	line	24
	
l2579:
	bsf	(0+(0/8)+(c:___lldiv@quotient))^00h,c,(0)&7
	line	26
	
l2581:
	bcf	status,0
	rrcf	((c:___lldiv@divisor+3))^00h,c
	rrcf	((c:___lldiv@divisor+2))^00h,c
	rrcf	((c:___lldiv@divisor+1))^00h,c
	rrcf	((c:___lldiv@divisor))^00h,c
	line	27
	
l2583:
	decfsz	((c:___lldiv@counter))^00h,c
	
	goto	l2573
	line	28
	
l249:
	line	29
	movff	(c:___lldiv@quotient),(c:?___lldiv)
	movff	(c:___lldiv@quotient+1),(c:?___lldiv+1)
	movff	(c:___lldiv@quotient+2),(c:?___lldiv+2)
	movff	(c:___lldiv@quotient+3),(c:?___lldiv+3)
	line	30
	
l256:
	return	;funcret
	callstack 0
GLOBAL	__end_of___lldiv
	__end_of___lldiv:
	signat	___lldiv,8316
	global	_stoa

;; *************** function _stoa *****************
;; Defined at:
;;		line 942 in file "C:\Program Files\Microchip\xc8\v3.00\pic\sources\c99\common\doprnt.c"
;; Parameters:    Size  Location     Type
;;  fp              1   26[COMRAM] PTR struct _IO_FILE
;;		 -> sprintf@f(11), 
;;  s               2   27[COMRAM] PTR unsigned char 
;;		 -> ?_sprintf(2), STR_27(1), STR_26(9), STR_23(6), 
;;		 -> STR_22(6), STR_16(10), STR_15(6), STR_13(1), 
;;		 -> STR_12(16), STR_11(11), STR_10(11), STR_9(11), 
;;		 -> STR_6(12), STR_5(13), STR_4(15), STR_3(18), 
;;		 -> STR_2(13), STR_1(17), 
;; Auto vars:     Size  Location     Type
;;  l               2   37[COMRAM] int 
;;  cp              2   35[COMRAM] PTR unsigned char 
;;		 -> STR_30(7), ?_sprintf(2), STR_27(1), STR_26(9), 
;;		 -> STR_23(6), STR_22(6), STR_16(10), STR_15(6), 
;;		 -> STR_13(1), STR_12(16), STR_11(11), STR_10(11), 
;;		 -> STR_9(11), STR_6(12), STR_5(13), STR_4(15), 
;;		 -> STR_3(18), STR_2(13), STR_1(17), 
;;  w               2   33[COMRAM] int 
;;  p               2   31[COMRAM] int 
;; Return value:  Size  Location     Type
;;                  2   26[COMRAM] int 
;; Registers used:
;;		wreg, fsr1l, fsr1h, fsr2l, fsr2h, status,2, status,0, tblptrl, tblptrh, tblptru, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5
;;      Params:         3       0       0       0       0       0       0
;;      Locals:         8       0       0       0       0       0       0
;;      Temps:          2       0       0       0       0       0       0
;;      Totals:        13       0       0       0       0       0       0
;;Total ram usage:       13 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 5
;; This function calls:
;;		_fputc
;; This function is called by:
;;		_vfpfcnvrt
;; This function uses a non-reentrant model
;;
psect	text11,class=CODE,space=0,reloc=2,group=1
	file	"C:\Program Files\Microchip\xc8\v3.00\pic\sources\c99\common\doprnt.c"
	line	942
global __ptext11
__ptext11:
psect	text11
	file	"C:\Program Files\Microchip\xc8\v3.00\pic\sources\c99\common\doprnt.c"
	line	942
	
_stoa:
;incstack = 0
	callstack 21
	line	951
	
l2649:
		movff	(c:stoa@s),(c:stoa@cp)
	movff	(c:stoa@s+1),(c:stoa@cp+1)

	line	952
	movf	((c:stoa@cp))^00h,c,w
iorwf	((c:stoa@cp+1))^00h,c,w
	btfss	status,2
	goto	u2601
	goto	u2600

u2601:
	goto	l2653
u2600:
	line	953
	
l2651:
		movlw	low(STR_30)
	movwf	((c:stoa@cp))^00h,c
	movlw	high(STR_30)
	movwf	((c:stoa@cp+1))^00h,c

	line	957
	
l2653:
	movlw	high(0)
	movwf	((c:stoa@l+1))^00h,c
	movlw	low(0)
	movwf	((c:stoa@l))^00h,c
	goto	l2657
	line	959
	
l2655:
	infsnz	((c:stoa@l))^00h,c
	incf	((c:stoa@l+1))^00h,c
	
l2657:
	movf	((c:stoa@l))^00h,c,w
	addwf	((c:stoa@cp))^00h,c,w
	movwf	(??_stoa+0+0)^00h,c
	movf	((c:stoa@l+1))^00h,c,w
	addwfc	((c:stoa@cp+1))^00h,c,w
	movwf	(??_stoa+0+0+1)^00h,c
	movff	??_stoa+0+0,tblptrl
	movff	??_stoa+0+1,tblptrh
	clrf	tblptru
	
	movlw	high __ramtop-1
	cpfsgt	tblptrh
	bra	u2617

	tblrd	*
	
	movf	tablat,w
	bra	u2610
u2617:
	movff	tblptrl,fsr1l
	movff	tblptrh,fsr1h
	movf	indf1,w
u2610:
	iorlw	0
	btfss	status,2
	goto	u2621
	goto	u2620
u2621:
	goto	l2655
u2620:
	
l950:
	line	965
	movff	(c:stoa@l),(c:stoa@p)
	movff	(c:stoa@l+1),(c:stoa@p+1)
	line	969
	movff	(c:_width),(c:stoa@w)
	movff	(c:_width+1),(c:stoa@w+1)
	line	970
	
	btfsc	((c:_flags))^00h,c,(0)&7
	goto	u2631
	goto	u2630
u2631:
	goto	l2671
u2630:
	goto	l2665
	line	972
	
l2661:
	movlw	high(020h)
	movwf	((c:fputc@c+1))^00h,c
	movlw	low(020h)
	movwf	((c:fputc@c))^00h,c
		movff	(c:stoa@fp),(c:fputc@fp)

	call	_fputc	;wreg free
	line	973
	
l2663:
	infsnz	((c:stoa@l))^00h,c
	incf	((c:stoa@l+1))^00h,c
	line	971
	
l2665:
		movf	((c:stoa@w))^00h,c,w
	subwf	((c:stoa@l))^00h,c,w
	movf	((c:stoa@l+1))^00h,c,w
	xorlw	80h
	movwf	(??_stoa+0+0)^00h,c
	movf	((c:stoa@w+1))^00h,c,w
	xorlw	80h
	subwfb	(??_stoa+0+0)^00h,c,w
	btfss	status,0
	goto	u2641
	goto	u2640

u2641:
	goto	l2661
u2640:
	goto	l2671
	line	980
	
l2667:
	movff	(c:stoa@cp),tblptrl
	movff	(c:stoa@cp+1),tblptrh
	clrf	tblptru
	
	movlw	high __ramtop-1
	cpfsgt	tblptrh
	bra	u2657

	tblrd	*
	
	movf	tablat,w
	bra	u2650
u2657:
	movff	tblptrl,fsr1l
	movff	tblptrh,fsr1h
	movf	indf1,w
u2650:
	movwf	(??_stoa+0+0)^00h,c
	movf	((??_stoa+0+0))^00h,c,w
	movwf	((c:fputc@c))^00h,c
	clrf	((c:fputc@c+1))^00h,c
		movff	(c:stoa@fp),(c:fputc@fp)

	call	_fputc	;wreg free
	line	981
	
l2669:
	infsnz	((c:stoa@cp))^00h,c
	incf	((c:stoa@cp+1))^00h,c
	line	979
	
l2671:
	decf	((c:stoa@p))^00h,c
	btfss	status,0
	decf	((c:stoa@p+1))^00h,c
		incf	((c:stoa@p))^00h,c,w
	bnz	u2661
	incf	((c:stoa@p+1))^00h,c,w
	btfss	status,2
	goto	u2661
	goto	u2660

u2661:
	goto	l2667
u2660:
	
l957:
	line	986
	
	btfss	((c:_flags))^00h,c,(0)&7
	goto	u2671
	goto	u2670
u2671:
	goto	l958
u2670:
	goto	l2679
	line	988
	
l2675:
	movlw	high(020h)
	movwf	((c:fputc@c+1))^00h,c
	movlw	low(020h)
	movwf	((c:fputc@c))^00h,c
		movff	(c:stoa@fp),(c:fputc@fp)

	call	_fputc	;wreg free
	line	989
	
l2677:
	infsnz	((c:stoa@l))^00h,c
	incf	((c:stoa@l+1))^00h,c
	line	987
	
l2679:
		movf	((c:stoa@w))^00h,c,w
	subwf	((c:stoa@l))^00h,c,w
	movf	((c:stoa@l+1))^00h,c,w
	xorlw	80h
	movwf	(??_stoa+0+0)^00h,c
	movf	((c:stoa@w+1))^00h,c,w
	xorlw	80h
	subwfb	(??_stoa+0+0)^00h,c,w
	btfss	status,0
	goto	u2681
	goto	u2680

u2681:
	goto	l2675
u2680:
	line	991
	
l958:
	line	995
	movff	(c:stoa@l),(c:?_stoa)
	movff	(c:stoa@l+1),(c:?_stoa+1)
	line	997
	
l962:
	return	;funcret
	callstack 0
GLOBAL	__end_of_stoa
	__end_of_stoa:
	signat	_stoa,8314
	global	_read_prec_or_width

;; *************** function _read_prec_or_width *****************
;; Defined at:
;;		line 1158 in file "C:\Program Files\Microchip\xc8\v3.00\pic\sources\c99\common\doprnt.c"
;; Parameters:    Size  Location     Type
;;  fmt             1   18[COMRAM] PTR PTR const unsigned c
;;		 -> vfprintf@cfmt(2), 
;;  ap              1   19[COMRAM] PTR PTR void [1]
;;		 -> sprintf@ap(1), 
;; Auto vars:     Size  Location     Type
;;  c               1   22[COMRAM] unsigned char 
;;  n               2   23[COMRAM] int 
;; Return value:  Size  Location     Type
;;                  2   18[COMRAM] int 
;; Registers used:
;;		wreg, fsr2l, fsr2h, status,2, status,0, tblptrl, tblptrh, tblptru, prodl, prodh
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5
;;      Params:         2       0       0       0       0       0       0
;;      Locals:         3       0       0       0       0       0       0
;;      Temps:          2       0       0       0       0       0       0
;;      Totals:         7       0       0       0       0       0       0
;;Total ram usage:        7 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 3
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_vfpfcnvrt
;; This function uses a non-reentrant model
;;
psect	text12,class=CODE,space=0,reloc=2,group=1
	line	1158
global __ptext12
__ptext12:
psect	text12
	file	"C:\Program Files\Microchip\xc8\v3.00\pic\sources\c99\common\doprnt.c"
	line	1158
	
_read_prec_or_width:
;incstack = 0
	callstack 23
	line	1159
	
l2711:
	movlw	high(0)
	movwf	((c:read_prec_or_width@n+1))^00h,c
	movlw	low(0)
	movwf	((c:read_prec_or_width@n))^00h,c
	line	1160
	
l2713:
	movf	((c:read_prec_or_width@fmt))^00h,c,w
	movwf	fsr2l
	clrf	fsr2h
	movff	postinc2,tblptrl
	movff	postdec2,tblptrh
	if	0	;tblptru may be non-zero
	clrf	tblptru
	endif
	if	0	;tblptru may be non-zero
	global __mediumconst
movlw	low highword(__mediumconst)
	movwf	tblptru
	endif
	tblrd	*
	
	movf	tablat,w
	xorlw	02Ah
	btfss	status,2
	goto	u2741
	goto	u2740
u2741:
	goto	l2723
u2740:
	line	1161
	
l2715:
	movf	((c:read_prec_or_width@fmt))^00h,c,w
	movwf	fsr2l
	clrf	fsr2h
	incf	postinc2
	movlw	0
	addwfc	postdec2
	line	1162
	
l2717:
	movf	((c:read_prec_or_width@ap))^00h,c,w
	movwf	fsr2l
	clrf	fsr2h
	movlw	02h
	addwf	indf2,f
	subwf	indf2,w
	movwf	fsr2l
	clrf	fsr2h
	movff	postinc2,(c:read_prec_or_width@n)
	movff	postinc2,(c:read_prec_or_width@n+1)
	line	1163
	goto	l976
	line	1166
	
l2719:
	movlw	low(0Ah)
	mulwf	((c:read_prec_or_width@n))^00h,c
	movff	prodl,??_read_prec_or_width+0+0
	movff	prodh,??_read_prec_or_width+0+0+1
	mulwf	((c:read_prec_or_width@n+1))^00h,c
	movf	(prodl),c,w
	addwf	(??_read_prec_or_width+0+0+1)^00h,c,f
	movf	((c:read_prec_or_width@c))^00h,c,w
	addwf	(??_read_prec_or_width+0+0)^00h,c,w
	movwf	((c:read_prec_or_width@n))^00h,c
	movlw	0
	addwfc	(??_read_prec_or_width+0+1)^00h,c,w
	movwf	1+((c:read_prec_or_width@n))^00h,c
	line	1167
	
l2721:
	movf	((c:read_prec_or_width@fmt))^00h,c,w
	movwf	fsr2l
	clrf	fsr2h
	incf	postinc2
	movlw	0
	addwfc	postdec2
	line	1165
	
l2723:
	movf	((c:read_prec_or_width@fmt))^00h,c,w
	movwf	fsr2l
	clrf	fsr2h
	movff	postinc2,tblptrl
	movff	postdec2,tblptrh
	if	0	;tblptru may be non-zero
	clrf	tblptru
	endif
	if	0	;tblptru may be non-zero
	global __mediumconst
movlw	low highword(__mediumconst)
	movwf	tblptru
	endif
	tblrd	*
	
	movf	tablat,w
	addlw	low(0D0h)
	movwf	((c:read_prec_or_width@c))^00h,c
		movlw	0Ah-1
	cpfsgt	((c:read_prec_or_width@c))^00h,c
	goto	u2751
	goto	u2750

u2751:
	goto	l2719
u2750:
	line	1169
	
l976:
	line	1170
	movff	(c:read_prec_or_width@n),(c:?_read_prec_or_width)
	movff	(c:read_prec_or_width@n+1),(c:?_read_prec_or_width+1)
	line	1171
	
l980:
	return	;funcret
	callstack 0
GLOBAL	__end_of_read_prec_or_width
	__end_of_read_prec_or_width:
	signat	_read_prec_or_width,8314
	global	_ctoa

;; *************** function _ctoa *****************
;; Defined at:
;;		line 476 in file "C:\Program Files\Microchip\xc8\v3.00\pic\sources\c99\common\doprnt.c"
;; Parameters:    Size  Location     Type
;;  fp              1   26[COMRAM] PTR struct _IO_FILE
;;		 -> sprintf@f(11), 
;;  c               1   27[COMRAM] unsigned char 
;; Auto vars:     Size  Location     Type
;;  w               2   31[COMRAM] int 
;;  l               2   29[COMRAM] int 
;; Return value:  Size  Location     Type
;;                  2   26[COMRAM] int 
;; Registers used:
;;		wreg, fsr1l, fsr1h, fsr2l, fsr2h, status,2, status,0, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5
;;      Params:         2       0       0       0       0       0       0
;;      Locals:         4       0       0       0       0       0       0
;;      Temps:          1       0       0       0       0       0       0
;;      Totals:         7       0       0       0       0       0       0
;;Total ram usage:        7 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 5
;; This function calls:
;;		_fputc
;; This function is called by:
;;		_vfpfcnvrt
;; This function uses a non-reentrant model
;;
psect	text13,class=CODE,space=0,reloc=2,group=1
	line	476
global __ptext13
__ptext13:
psect	text13
	file	"C:\Program Files\Microchip\xc8\v3.00\pic\sources\c99\common\doprnt.c"
	line	476
	
_ctoa:
;incstack = 0
	callstack 21
	line	481
	
l2621:
	movf	((c:_width))^00h,c,w
iorwf	((c:_width+1))^00h,c,w
	btfss	status,2
	goto	u2551
	goto	u2550

u2551:
	goto	l2625
u2550:
	
l2623:
	movff	(c:_width),(c:ctoa@w)
	movff	(c:_width+1),(c:ctoa@w+1)
	goto	l2627
	
l2625:
	movlw	low(-1)
	addwf	((c:_width))^00h,c,w
	movwf	((c:ctoa@w))^00h,c
	movlw	high(-1)
	addwfc	((c:_width+1))^00h,c,w
	movwf	1+((c:ctoa@w))^00h,c
	line	485
	
l2627:
	
	btfss	((c:_flags))^00h,c,(0)&7
	goto	u2561
	goto	u2560
u2561:
	goto	l2631
u2560:
	line	486
	
l2629:
	movff	(c:ctoa@c),(c:fputc@c)
	clrf	((c:fputc@c+1))^00h,c
		movff	(c:ctoa@fp),(c:fputc@fp)

	call	_fputc	;wreg free
	line	491
	
l2631:
	btfsc	((c:ctoa@w+1))^00h,c,7
	goto	u2571
	goto	u2570

u2571:
	goto	l2635
u2570:
	goto	l938
	
l2635:
	movlw	high(0)
	movwf	((c:ctoa@w+1))^00h,c
	movlw	low(0)
	movwf	((c:ctoa@w))^00h,c
	
l938:
	line	492
	movlw	high(0)
	movwf	((c:ctoa@l+1))^00h,c
	movlw	low(0)
	movwf	((c:ctoa@l))^00h,c
	line	493
	goto	l2641
	line	494
	
l2637:
	movlw	high(020h)
	movwf	((c:fputc@c+1))^00h,c
	movlw	low(020h)
	movwf	((c:fputc@c))^00h,c
		movff	(c:ctoa@fp),(c:fputc@fp)

	call	_fputc	;wreg free
	line	495
	
l2639:
	infsnz	((c:ctoa@l))^00h,c
	incf	((c:ctoa@l+1))^00h,c
	line	493
	
l2641:
		movf	((c:ctoa@w))^00h,c,w
	subwf	((c:ctoa@l))^00h,c,w
	movf	((c:ctoa@l+1))^00h,c,w
	xorlw	80h
	movwf	(??_ctoa+0+0)^00h,c
	movf	((c:ctoa@w+1))^00h,c,w
	xorlw	80h
	subwfb	(??_ctoa+0+0)^00h,c,w
	btfss	status,0
	goto	u2581
	goto	u2580

u2581:
	goto	l2637
u2580:
	
l941:
	line	499
	
	btfsc	((c:_flags))^00h,c,(0)&7
	goto	u2591
	goto	u2590
u2591:
	goto	l2645
u2590:
	line	501
	
l2643:
	movff	(c:ctoa@c),(c:fputc@c)
	clrf	((c:fputc@c+1))^00h,c
		movff	(c:ctoa@fp),(c:fputc@fp)

	call	_fputc	;wreg free
	line	507
	
l2645:
	movlw	low(01h)
	addwf	((c:ctoa@l))^00h,c,w
	movwf	((c:?_ctoa))^00h,c
	movlw	high(01h)
	addwfc	((c:ctoa@l+1))^00h,c,w
	movwf	1+((c:?_ctoa))^00h,c
	line	509
	
l943:
	return	;funcret
	callstack 0
GLOBAL	__end_of_ctoa
	__end_of_ctoa:
	signat	_ctoa,8314
	global	_fputc

;; *************** function _fputc *****************
;; Defined at:
;;		line 8 in file "C:\Program Files\Microchip\xc8\v3.00\pic\sources\c99\common\nf_fputc.c"
;; Parameters:    Size  Location     Type
;;  c               2   18[COMRAM] int 
;;  fp              1   20[COMRAM] PTR struct _IO_FILE
;;		 -> sprintf@f(11), 
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  2   18[COMRAM] int 
;; Registers used:
;;		wreg, fsr1l, fsr1h, fsr2l, fsr2h, status,2, status,0, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5
;;      Params:         3       0       0       0       0       0       0
;;      Locals:         0       0       0       0       0       0       0
;;      Temps:          5       0       0       0       0       0       0
;;      Totals:         8       0       0       0       0       0       0
;;Total ram usage:        8 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 4
;; This function calls:
;;		_putch
;; This function is called by:
;;		_pad
;;		_ctoa
;;		_stoa
;;		_vfpfcnvrt
;;		_fputs
;; This function uses a non-reentrant model
;;
psect	text14,class=CODE,space=0,reloc=2,group=3
	file	"C:\Program Files\Microchip\xc8\v3.00\pic\sources\c99\common\nf_fputc.c"
	line	8
global __ptext14
__ptext14:
psect	text14
	file	"C:\Program Files\Microchip\xc8\v3.00\pic\sources\c99\common\nf_fputc.c"
	line	8
	
_fputc:
;incstack = 0
	callstack 19
	line	12
	
l2531:
	movf	((c:fputc@fp))^00h,c,w
	btfsc	status,2
	goto	u2391
	goto	u2390
u2391:
	goto	l2535
u2390:
	
l2533:
	movf	((c:fputc@fp))^00h,c,w
	btfss	status,2
	goto	u2401
	goto	u2400
u2401:
	goto	l2537
u2400:
	line	13
	
l2535:
	movf	((c:fputc@c))^00h,c,w
	
	call	_putch
	line	14
	goto	l1032
	line	15
	
l2537:
	movf	((c:fputc@fp))^00h,c,w
	movwf	fsr2l
	clrf	fsr2h
	movlw	low(09h)
	addwf	fsr2l

	movf	postinc2,w
iorwf	postinc2,w
	btfsc	status,2
	goto	u2411
	goto	u2410

u2411:
	goto	l2541
u2410:
	
l2539:
	movf	((c:fputc@fp))^00h,c,w
	movwf	fsr2l
	clrf	fsr2h
	movlw	low(09h)
	addwf	fsr2l

	movf	((c:fputc@fp))^00h,c,w
	movwf	fsr1l
	clrf	fsr1h
	movlw	low(02h)
	addwf	fsr1l

		movf	postinc2,w
	subwf	postinc1,w
	movf	postinc1,w
	xorlw	80h
	movwf	(??_fputc+4+0)^00h,c
	movf	postinc2,w
	xorlw	80h
	subwfb	(??_fputc+4+0)^00h,c,w
	btfsc	status,0
	goto	u2421
	goto	u2420

u2421:
	goto	l1032
u2420:
	line	18
	
l2541:
	movf	((c:fputc@fp))^00h,c,w
	movwf	fsr2l
	clrf	fsr2h
	movlw	low(02h)
	addwf	fsr2l

	movff	postinc2,??_fputc+0+0
	movff	postdec2,??_fputc+0+0+1
	movf	((c:fputc@fp))^00h,c,w
	movwf	fsr2l
	clrf	fsr2h
	movff	postinc2,??_fputc+2+0
	movff	postdec2,??_fputc+2+0+1
	movf	(??_fputc+0+0)^00h,c,w
	addwf	(??_fputc+2+0)^00h,c,w
	movwf	c:fsr2l
	movf	(??_fputc+0+1)^00h,c,w
	addwfc	(??_fputc+2+1)^00h,c,w
	movwf	1+c:fsr2l
	movff	(c:fputc@c),indf2

	line	20
	movf	((c:fputc@fp))^00h,c,w
	movwf	fsr2l
	clrf	fsr2h
	movlw	low(02h)
	addwf	fsr2l

	incf	postinc2
	movlw	0
	addwfc	postdec2
	line	24
	
l1032:
	return	;funcret
	callstack 0
GLOBAL	__end_of_fputc
	__end_of_fputc:
	signat	_fputc,8314
	global	_putch

;; *************** function _putch *****************
;; Defined at:
;;		line 7 in file "C:\Program Files\Microchip\xc8\v3.00\pic\sources\c99\common\putch.c"
;; Parameters:    Size  Location     Type
;;  c               1    wreg     unsigned char 
;; Auto vars:     Size  Location     Type
;;  c               1    0[COMRAM] unsigned char 
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5
;;      Params:         0       0       0       0       0       0       0
;;      Locals:         0       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0
;;      Totals:         0       0       0       0       0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 3
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_fputc
;; This function uses a non-reentrant model
;;
psect	text15,class=CODE,space=0,reloc=2,group=3
	file	"C:\Program Files\Microchip\xc8\v3.00\pic\sources\c99\common\putch.c"
	line	7
global __ptext15
__ptext15:
psect	text15
	file	"C:\Program Files\Microchip\xc8\v3.00\pic\sources\c99\common\putch.c"
	line	7
	
_putch:
;incstack = 0
	callstack 19
	line	9
	
l1043:
	return	;funcret
	callstack 0
GLOBAL	__end_of_putch
	__end_of_putch:
	signat	_putch,4217
	global	___lwmod

;; *************** function ___lwmod *****************
;; Defined at:
;;		line 7 in file "C:\Program Files\Microchip\xc8\v3.00\pic\sources\c99\common\lwmod.c"
;; Parameters:    Size  Location     Type
;;  dividend        2   18[COMRAM] unsigned int 
;;  divisor         2   20[COMRAM] unsigned int 
;; Auto vars:     Size  Location     Type
;;  counter         1   22[COMRAM] unsigned char 
;; Return value:  Size  Location     Type
;;                  2   18[COMRAM] unsigned int 
;; Registers used:
;;		wreg, status,2, status,0
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5
;;      Params:         4       0       0       0       0       0       0
;;      Locals:         1       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0
;;      Totals:         5       0       0       0       0       0       0
;;Total ram usage:        5 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 3
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_display
;; This function uses a non-reentrant model
;;
psect	text16,class=CODE,space=0,reloc=2,group=2
	file	"C:\Program Files\Microchip\xc8\v3.00\pic\sources\c99\common\lwmod.c"
	line	7
global __ptext16
__ptext16:
psect	text16
	file	"C:\Program Files\Microchip\xc8\v3.00\pic\sources\c99\common\lwmod.c"
	line	7
	
___lwmod:
;incstack = 0
	callstack 26
	line	12
	
l2881:
	movf	((c:___lwmod@divisor))^00h,c,w
iorwf	((c:___lwmod@divisor+1))^00h,c,w
	btfsc	status,2
	goto	u2911
	goto	u2910

u2911:
	goto	l723
u2910:
	line	13
	
l2883:
	movlw	low(01h)
	movwf	((c:___lwmod@counter))^00h,c
	line	14
	goto	l2887
	line	15
	
l2885:
	bcf	status,0
	rlcf	((c:___lwmod@divisor))^00h,c
	rlcf	((c:___lwmod@divisor+1))^00h,c
	line	16
	incf	((c:___lwmod@counter))^00h,c
	line	14
	
l2887:
	
	btfss	((c:___lwmod@divisor+1))^00h,c,(15)&7
	goto	u2921
	goto	u2920
u2921:
	goto	l2885
u2920:
	line	19
	
l2889:
		movf	((c:___lwmod@divisor))^00h,c,w
	subwf	((c:___lwmod@dividend))^00h,c,w
	movf	((c:___lwmod@divisor+1))^00h,c,w
	subwfb	((c:___lwmod@dividend+1))^00h,c,w
	btfss	status,0
	goto	u2931
	goto	u2930

u2931:
	goto	l2893
u2930:
	line	20
	
l2891:
	movf	((c:___lwmod@divisor))^00h,c,w
	subwf	((c:___lwmod@dividend))^00h,c
	movf	((c:___lwmod@divisor+1))^00h,c,w
	subwfb	((c:___lwmod@dividend+1))^00h,c

	line	21
	
l2893:
	bcf	status,0
	rrcf	((c:___lwmod@divisor+1))^00h,c
	rrcf	((c:___lwmod@divisor))^00h,c
	line	22
	
l2895:
	decfsz	((c:___lwmod@counter))^00h,c
	
	goto	l2889
	line	23
	
l723:
	line	24
	movff	(c:___lwmod@dividend),(c:?___lwmod)
	movff	(c:___lwmod@dividend+1),(c:?___lwmod+1)
	line	25
	
l730:
	return	;funcret
	callstack 0
GLOBAL	__end_of___lwmod
	__end_of___lwmod:
	signat	___lwmod,8314
	global	___lwdiv

;; *************** function ___lwdiv *****************
;; Defined at:
;;		line 7 in file "C:\Program Files\Microchip\xc8\v3.00\pic\sources\c99\common\lwdiv.c"
;; Parameters:    Size  Location     Type
;;  dividend        2   18[COMRAM] unsigned int 
;;  divisor         2   20[COMRAM] unsigned int 
;; Auto vars:     Size  Location     Type
;;  quotient        2   23[COMRAM] unsigned int 
;;  counter         1   22[COMRAM] unsigned char 
;; Return value:  Size  Location     Type
;;                  2   18[COMRAM] unsigned int 
;; Registers used:
;;		wreg, status,2, status,0
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5
;;      Params:         4       0       0       0       0       0       0
;;      Locals:         3       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0
;;      Totals:         7       0       0       0       0       0       0
;;Total ram usage:        7 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 3
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_display
;; This function uses a non-reentrant model
;;
psect	text17,class=CODE,space=0,reloc=2,group=2
	file	"C:\Program Files\Microchip\xc8\v3.00\pic\sources\c99\common\lwdiv.c"
	line	7
global __ptext17
__ptext17:
psect	text17
	file	"C:\Program Files\Microchip\xc8\v3.00\pic\sources\c99\common\lwdiv.c"
	line	7
	
___lwdiv:
;incstack = 0
	callstack 26
	line	13
	
l2859:
	movlw	high(0)
	movwf	((c:___lwdiv@quotient+1))^00h,c
	movlw	low(0)
	movwf	((c:___lwdiv@quotient))^00h,c
	line	14
	
l2861:
	movf	((c:___lwdiv@divisor))^00h,c,w
iorwf	((c:___lwdiv@divisor+1))^00h,c,w
	btfsc	status,2
	goto	u2881
	goto	u2880

u2881:
	goto	l713
u2880:
	line	15
	
l2863:
	movlw	low(01h)
	movwf	((c:___lwdiv@counter))^00h,c
	line	16
	goto	l2867
	line	17
	
l2865:
	bcf	status,0
	rlcf	((c:___lwdiv@divisor))^00h,c
	rlcf	((c:___lwdiv@divisor+1))^00h,c
	line	18
	incf	((c:___lwdiv@counter))^00h,c
	line	16
	
l2867:
	
	btfss	((c:___lwdiv@divisor+1))^00h,c,(15)&7
	goto	u2891
	goto	u2890
u2891:
	goto	l2865
u2890:
	line	21
	
l2869:
	bcf	status,0
	rlcf	((c:___lwdiv@quotient))^00h,c
	rlcf	((c:___lwdiv@quotient+1))^00h,c
	line	22
	
l2871:
		movf	((c:___lwdiv@divisor))^00h,c,w
	subwf	((c:___lwdiv@dividend))^00h,c,w
	movf	((c:___lwdiv@divisor+1))^00h,c,w
	subwfb	((c:___lwdiv@dividend+1))^00h,c,w
	btfss	status,0
	goto	u2901
	goto	u2900

u2901:
	goto	l2877
u2900:
	line	23
	
l2873:
	movf	((c:___lwdiv@divisor))^00h,c,w
	subwf	((c:___lwdiv@dividend))^00h,c
	movf	((c:___lwdiv@divisor+1))^00h,c,w
	subwfb	((c:___lwdiv@dividend+1))^00h,c

	line	24
	
l2875:
	bsf	(0+(0/8)+(c:___lwdiv@quotient))^00h,c,(0)&7
	line	26
	
l2877:
	bcf	status,0
	rrcf	((c:___lwdiv@divisor+1))^00h,c
	rrcf	((c:___lwdiv@divisor))^00h,c
	line	27
	
l2879:
	decfsz	((c:___lwdiv@counter))^00h,c
	
	goto	l2869
	line	28
	
l713:
	line	29
	movff	(c:___lwdiv@quotient),(c:?___lwdiv)
	movff	(c:___lwdiv@quotient+1),(c:?___lwdiv+1)
	line	30
	
l720:
	return	;funcret
	callstack 0
GLOBAL	__end_of___lwdiv
	__end_of___lwdiv:
	signat	___lwdiv,8314
	global	_interrupt_handler

;; *************** function _interrupt_handler *****************
;; Defined at:
;;		line 18 in file "main.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, fsr1l, fsr1h, fsr2l, fsr2h, status,2, status,0, prodl, prodh, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5
;;      Params:         0       0       0       0       0       0       0
;;      Locals:         0       0       0       0       0       0       0
;;      Temps:          6       0       0       0       0       0       0
;;      Totals:         6       0       0       0       0       0       0
;;Total ram usage:        6 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 2
;; This function calls:
;;		_receive
;;		_tick
;; This function is called by:
;;		Interrupt level 2
;; This function uses a non-reentrant model
;;
psect	intcode,class=CODE,space=0,reloc=2
	file	"Pinball.s"
	line	#
global __pintcode
__pintcode:
psect	intcode
	file	"main.c"
	line	18
	
_interrupt_handler:
;incstack = 0
	callstack 19
	bsf int$flags,1,c ;set compiler interrupt flag (level 2)
	global	int_func
	call	int_func,f	;refresh shadow registers
psect	intcode_body,class=CODE,space=0,reloc=2
global __pintcode_body
__pintcode_body:
int_func:

	pop	; remove dummy address from shadow register refresh
	movff	fsr1l+0,??_interrupt_handler+0
	movff	fsr1h+0,??_interrupt_handler+1
	movff	fsr2l+0,??_interrupt_handler+2
	movff	fsr2h+0,??_interrupt_handler+3
	movff	prodl+0,??_interrupt_handler+4
	movff	prodh+0,??_interrupt_handler+5
	line	19
	
i2l2497:
	btfss	((c:3998))^0f00h,c,1	;volatile
	goto	i2u238_41
	goto	i2u238_40
i2u238_41:
	goto	i2l59
i2u238_40:
	line	20
	
i2l2499:
	bcf	((c:3998))^0f00h,c,1	;volatile
	line	21
	
i2l2501:
	call	_receive	;wreg free
	movwf	((c:tick@key))^00h,c
	movf	((c:3969))^0f00h,c,w	;volatile
	
	call	_tick
	line	23
	
i2l59:
	movff	??_interrupt_handler+5,prodh+0
	movff	??_interrupt_handler+4,prodl+0
	movff	??_interrupt_handler+3,fsr2h+0
	movff	??_interrupt_handler+2,fsr2l+0
	movff	??_interrupt_handler+1,fsr1h+0
	movff	??_interrupt_handler+0,fsr1l+0
	bcf int$flags,1,c ;clear compiler interrupt flag (level 2)
	retfie f
	callstack 0
GLOBAL	__end_of_interrupt_handler
	__end_of_interrupt_handler:
	signat	_interrupt_handler,89
	global	_tick

;; *************** function _tick *****************
;; Defined at:
;;		line 28 in file "game.c"
;; Parameters:    Size  Location     Type
;;  port            1    wreg     unsigned char 
;;  key             1    5[COMRAM] unsigned char 
;; Auto vars:     Size  Location     Type
;;  port            1    6[COMRAM] unsigned char 
;;  i               1   10[COMRAM] unsigned char 
;;  hit             1   11[COMRAM] unsigned char 
;;  raw             1    9[COMRAM] unsigned char 
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, fsr1l, fsr1h, fsr2l, fsr2h, status,2, status,0, prodl, prodh, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5
;;      Params:         1       0       0       0       0       0       0
;;      Locals:         6       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0
;;      Totals:         7       0       0       0       0       0       0
;;Total ram usage:        7 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 1
;; This function calls:
;;		_finish
;;		_scan
;; This function is called by:
;;		_interrupt_handler
;; This function uses a non-reentrant model
;;
psect	text19,class=CODE,space=0,reloc=2,group=0
	file	"game.c"
	line	28
global __ptext19
__ptext19:
psect	text19
	file	"game.c"
	line	28
	
_tick:
;incstack = 0
	callstack 19
	movwf	((c:tick@port))^00h,c
	line	29
	
i2l2223:
	movf	((c:tick@port))^00h,c,w
	xorlw	0ffh
	movwf	((c:tick@raw))^00h,c
	line	30
	
i2l2225:
	movf	((c:tick@raw))^00h,c,w
	
	call	_scan
	movwf	((c:tick@hit))^00h,c
	line	31
	
i2l2227:
	movlb	0	; () banked
	movf	((_game))&0ffh,w	;volatile
	btfss	status,2
	goto	i2u184_41
	goto	i2u184_40
i2u184_41:
	goto	i2l2271
i2u184_40:
	line	32
	
i2l2229:; BSR set to: 0

		movlw	49
	xorwf	((c:tick@key))^00h,c,w
	btfsc	status,2
	goto	i2u185_41
	goto	i2u185_40

i2u185_41:
	goto	i2l2235
i2u185_40:
	
i2l2231:; BSR set to: 0

		movlw	50
	xorwf	((c:tick@key))^00h,c,w
	btfsc	status,2
	goto	i2u186_41
	goto	i2u186_40

i2u186_41:
	goto	i2l2235
i2u186_40:
	goto	i2l95
	line	33
	
i2l2235:; BSR set to: 0

	movf	((c:tick@key))^00h,c,w
	addlw	low(0D0h)
	movwf	(0+(_game+01h))&0ffh	;volatile
	movff	0+(_game+01h),(_game)	;volatile
	line	34
	
i2l2237:; BSR set to: 0

	movf	(0+(_game+01h))&0ffh,w	;volatile
	mullw	04h
	movf	(prodl)^0f00h,c,w
	addlw	low(_records)
	movwf	fsr2l
	clrf	fsr2h
	movff	postinc2,0+(_game+0Ch)	;volatile
	movff	postinc2,1+(_game+0Ch)	;volatile
	movff	postinc2,2+(_game+0Ch)	;volatile
	movff	postinc2,3+(_game+0Ch)	;volatile
	line	35
	
i2l2239:; BSR set to: 0

	movlw	low(0)
	movwf	(0+(_game+08h))&0ffh	;volatile
	movlw	high(0)
	movwf	(1+(_game+08h))&0ffh	;volatile
	movlw	low highword(0)
	movwf	(2+(_game+08h))&0ffh	;volatile
	movlw	high highword(0)
	movwf	(3+(_game+08h))&0ffh	;volatile
	line	36
	
i2l2241:; BSR set to: 0

	movlw	low(03h)
	movwf	(0+(_game+03h))&0ffh	;volatile
	line	37
	
i2l2243:; BSR set to: 0

	movlw	high(0B4h)
	movwf	(1+(_game+06h))&0ffh	;volatile
	movlw	low(0B4h)
	movwf	(0+(_game+06h))&0ffh	;volatile
	line	38
	
i2l2245:; BSR set to: 0

	clrf	(0+(_game+05h))&0ffh	;volatile
	clrf	(0+(_game+04h))&0ffh	;volatile
	line	39
	
i2l2247:; BSR set to: 0

	movlw	high(0)
	movwf	((c:_elapsed+1))^00h,c
	movlw	low(0)
	movwf	((c:_elapsed))^00h,c
	line	41
	
i2l2249:; BSR set to: 0

	movf	((c:tick@raw))^00h,c,w
	iorwf	((c:_down))^00h,c
	line	42
	
i2l2251:; BSR set to: 0

	clrf	((c:tick@i))^00h,c
	
i2l2257:
	movf	((c:tick@i))^00h,c,w
	addlw	low(_debounce)
	movwf	fsr2l
	clrf	fsr2h
	clrf	indf2
	
i2l2259:
	incf	((c:tick@i))^00h,c
	
i2l2261:
		movlw	08h-1
	cpfsgt	((c:tick@i))^00h,c
	goto	i2u187_41
	goto	i2u187_40

i2u187_41:
	goto	i2l2257
i2u187_40:
	
i2l97:
	line	43
	
	btfsc	((c:_down))^00h,c,(4)&7
	goto	i2u188_41
	goto	i2u188_40
i2u188_41:
	goto	i2l2265
i2u188_40:
	
i2l2263:
	clrf	((c:_tick$518))^00h,c
	goto	i2l2267
	
i2l2265:
	movlw	low(03h)
	movwf	((c:_tick$518))^00h,c
	
i2l2267:
	movff	(c:_tick$518),0+(_game+02h)	;volatile
	line	44
	movlw	high(03E8h)
	movwf	((c:_ready_ms+1))^00h,c
	movlw	low(03E8h)
	movwf	((c:_ready_ms))^00h,c
	goto	i2l95
	line	47
	
i2l2271:; BSR set to: 0

		movlw	3
	xorwf	((_game))&0ffh,w	;volatile
	btfss	status,2
	goto	i2u189_41
	goto	i2u189_40

i2u189_41:
	goto	i2l2277
i2u189_40:
	line	48
	
i2l2273:; BSR set to: 0

	infsnz	((c:_elapsed))^00h,c
	incf	((c:_elapsed+1))^00h,c
		movlw	136
	subwf	 ((c:_elapsed))^00h,c,w
	movlw	19
	subwfb	((c:_elapsed+1))^00h,c,w
	btfss	status,0
	goto	i2u190_41
	goto	i2u190_40

i2u190_41:
	goto	i2l95
i2u190_40:
	
i2l2275:; BSR set to: 0

	clrf	((_game))&0ffh	;volatile
	goto	i2l95
	line	51
	
i2l2277:; BSR set to: 0

		movlw	81
	xorwf	((c:tick@key))^00h,c,w
	btfsc	status,2
	goto	i2u191_41
	goto	i2u191_40

i2u191_41:
	goto	i2l2281
i2u191_40:
	
i2l2279:; BSR set to: 0

		movlw	113
	xorwf	((c:tick@key))^00h,c,w
	btfss	status,2
	goto	i2u192_41
	goto	i2u192_40

i2u192_41:
	goto	i2l2285
i2u192_40:
	
i2l2281:; BSR set to: 0

	call	_finish	;wreg free
	goto	i2l95
	line	52
	
i2l2285:; BSR set to: 0

		movlw	2
	xorwf	(0+(_game+01h))&0ffh,w	;volatile
	btfss	status,2
	goto	i2u193_41
	goto	i2u193_40

i2u193_41:
	goto	i2l2297
i2u193_40:
	
i2l2287:; BSR set to: 0

	infsnz	((c:_elapsed))^00h,c
	incf	((c:_elapsed+1))^00h,c
		movlw	232
	xorwf	((c:_elapsed))^00h,c,w
	bnz	i2u194_41
	movlw	3
	xorwf	((c:_elapsed+1))^00h,c,w
	btfss	status,2
	goto	i2u194_41
	goto	i2u194_40

i2u194_41:
	goto	i2l2297
i2u194_40:
	line	53
	
i2l2289:; BSR set to: 0

	movlw	high(0)
	movwf	((c:_elapsed+1))^00h,c
	movlw	low(0)
	movwf	((c:_elapsed))^00h,c
	line	54
	
i2l2291:; BSR set to: 0

	decf	(0+(_game+06h))&0ffh	;volatile
	btfss	status,0
	decf	(1+(_game+06h))&0ffh	;volatile
	movf	(0+(_game+06h))&0ffh,w	;volatile
iorwf	(1+(_game+06h))&0ffh,w	;volatile
	btfss	status,2
	goto	i2u195_41
	goto	i2u195_40

i2u195_41:
	goto	i2l2297
i2u195_40:
	goto	i2l2281
	line	56
	
i2l2297:; BSR set to: 0

		movlw	3
	xorwf	(0+(_game+02h))&0ffh,w	;volatile
	btfss	status,2
	goto	i2u196_41
	goto	i2u196_40

i2u196_41:
	goto	i2l2307
i2u196_40:
	line	57
	
i2l2299:; BSR set to: 0

	
	btfsc	((c:_down))^00h,c,(4)&7
	goto	i2u197_41
	goto	i2u197_40
i2u197_41:
	goto	i2l95
i2u197_40:
	
i2l2301:; BSR set to: 0

	clrf	(0+(_game+02h))&0ffh	;volatile
	
i2l2303:; BSR set to: 0

	movlw	high(03E8h)
	movwf	((c:_ready_ms+1))^00h,c
	movlw	low(03E8h)
	movwf	((c:_ready_ms))^00h,c
	goto	i2l95
	line	60
	
i2l2307:; BSR set to: 0

		movlw	2
	xorwf	(0+(_game+02h))&0ffh,w	;volatile
	btfss	status,2
	goto	i2u198_41
	goto	i2u198_40

i2u198_41:
	goto	i2l2315
i2u198_40:
	line	61
	
i2l2309:; BSR set to: 0

	
	btfss	((c:_down))^00h,c,(4)&7
	goto	i2u199_41
	goto	i2u199_40
i2u199_41:
	goto	i2l95
i2u199_40:
	
i2l2311:; BSR set to: 0

	movlw	low(03h)
	movwf	(0+(_game+02h))&0ffh	;volatile
	goto	i2l95
	line	64
	
i2l2315:; BSR set to: 0

	movf	(0+(_game+02h))&0ffh,w	;volatile
	btfss	status,2
	goto	i2u200_41
	goto	i2u200_40
i2u200_41:
	goto	i2l2321
i2u200_40:
	
i2l2317:; BSR set to: 0

	decf	((c:_ready_ms))^00h,c
	btfss	status,0
	decf	((c:_ready_ms+1))^00h,c
	movf	((c:_ready_ms))^00h,c,w
iorwf	((c:_ready_ms+1))^00h,c,w
	btfss	status,2
	goto	i2u201_41
	goto	i2u201_40

i2u201_41:
	goto	i2l2321
i2u201_40:
	
i2l2319:; BSR set to: 0

	movlw	low(01h)
	movwf	(0+(_game+02h))&0ffh	;volatile
	line	65
	
i2l2321:; BSR set to: 0

	
	btfss	((c:tick@hit))^00h,c,(0)&7
	goto	i2u202_41
	goto	i2u202_40
i2u202_41:
	goto	i2l114
i2u202_40:
	
i2l2323:; BSR set to: 0

	movlw	low(064h)
	addwf	(0+(_game+08h))&0ffh	;volatile
	movlw	0
	addwfc	(1+(_game+08h))&0ffh	;volatile
	addwfc	(2+(_game+08h))&0ffh	;volatile
	addwfc	(3+(_game+08h))&0ffh	;volatile
	
i2l2325:; BSR set to: 0

	movlw	low(01h)
	movwf	(0+(_game+04h))&0ffh	;volatile
	goto	i2l115
	line	66
	
i2l114:; BSR set to: 0

	
	btfss	((c:tick@hit))^00h,c,(1)&7
	goto	i2u203_41
	goto	i2u203_40
i2u203_41:
	goto	i2l116
i2u203_40:
	
i2l2327:; BSR set to: 0

	movlw	02Ch
	addwf	(0+(_game+08h))&0ffh	;volatile
	movlw	01h
	addwfc	(1+(_game+08h))&0ffh	;volatile
	movlw	0
	addwfc	(2+(_game+08h))&0ffh	;volatile
	movlw	0
	addwfc	(3+(_game+08h))&0ffh	;volatile
	
i2l2329:; BSR set to: 0

	movlw	low(02h)
	movwf	(0+(_game+04h))&0ffh	;volatile
	goto	i2l115
	line	67
	
i2l116:; BSR set to: 0

	
	btfss	((c:tick@hit))^00h,c,(2)&7
	goto	i2u204_41
	goto	i2u204_40
i2u204_41:
	goto	i2l118
i2u204_40:
	
i2l2331:; BSR set to: 0

	movlw	0F4h
	addwf	(0+(_game+08h))&0ffh	;volatile
	movlw	01h
	addwfc	(1+(_game+08h))&0ffh	;volatile
	movlw	0
	addwfc	(2+(_game+08h))&0ffh	;volatile
	movlw	0
	addwfc	(3+(_game+08h))&0ffh	;volatile
	
i2l2333:; BSR set to: 0

	movlw	low(03h)
	movwf	(0+(_game+04h))&0ffh	;volatile
	goto	i2l115
	line	68
	
i2l118:; BSR set to: 0

	
	btfss	((c:tick@hit))^00h,c,(3)&7
	goto	i2u205_41
	goto	i2u205_40
i2u205_41:
	goto	i2l120
i2u205_40:
	line	69
	
i2l2335:; BSR set to: 0

	movlw	low(04h)
	movwf	(0+(_game+04h))&0ffh	;volatile
	line	70
	
i2l2337:; BSR set to: 0

		decf	(0+(_game+01h))&0ffh,w	;volatile
	btfss	status,2
	goto	i2u206_41
	goto	i2u206_40

i2u206_41:
	goto	i2l119
i2u206_40:
	
i2l2339:; BSR set to: 0

	decfsz	(0+(_game+03h))&0ffh	;volatile
	
	goto	i2l119
	goto	i2l2281
	line	71
	
i2l120:; BSR set to: 0

	line	72
	
	btfss	((c:_down))^00h,c,(4)&7
	goto	i2u207_41
	goto	i2u207_40
i2u207_41:
	goto	i2l95
i2u207_40:
	goto	i2l2311
	line	74
	
i2l119:; BSR set to: 0

	
i2l115:; BSR set to: 0

	line	75
	
	btfsc	((c:_down))^00h,c,(4)&7
	goto	i2u208_41
	goto	i2u208_40
i2u208_41:
	goto	i2l2351
i2u208_40:
	
i2l2349:; BSR set to: 0

	movlw	low(02h)
	movwf	((c:_tick$520))^00h,c
	goto	i2l2353
	
i2l2351:; BSR set to: 0

	movlw	low(03h)
	movwf	((c:_tick$520))^00h,c
	
i2l2353:; BSR set to: 0

	movff	(c:_tick$520),0+(_game+02h)	;volatile
	line	76
	
i2l95:
	return	;funcret
	callstack 0
GLOBAL	__end_of_tick
	__end_of_tick:
	signat	_tick,8313
	global	_scan

;; *************** function _scan *****************
;; Defined at:
;;		line 7 in file "game.c"
;; Parameters:    Size  Location     Type
;;  raw             1    wreg     unsigned char 
;; Auto vars:     Size  Location     Type
;;  raw             1    1[COMRAM] unsigned char 
;;  i               1    4[COMRAM] unsigned char 
;;  bit             1    3[COMRAM] unsigned char 
;;  edges           1    2[COMRAM] unsigned char 
;; Return value:  Size  Location     Type
;;                  1    wreg      unsigned char 
;; Registers used:
;;		wreg, fsr2l, fsr2h, status,2, status,0
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5
;;      Params:         0       0       0       0       0       0       0
;;      Locals:         4       0       0       0       0       0       0
;;      Temps:          1       0       0       0       0       0       0
;;      Totals:         5       0       0       0       0       0       0
;;Total ram usage:        5 bytes
;; Hardware stack levels used: 1
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_tick
;; This function uses a non-reentrant model
;;
psect	text20,class=CODE,space=0,reloc=2,group=0
	line	7
global __ptext20
__ptext20:
psect	text20
	file	"game.c"
	line	7
	
_scan:
;incstack = 0
	callstack 19
	movwf	((c:scan@raw))^00h,c
	line	8
	
i2l2105:
	clrf	((c:scan@edges))^00h,c
	
i2l2107:
	movlw	low(01h)
	movwf	((c:scan@bit))^00h,c
	line	9
	
i2l2109:
	clrf	((c:scan@i))^00h,c
	line	10
	
i2l2115:
	movf	((c:scan@raw))^00h,c,w
	xorwf	((c:_down))^00h,c,w
	andwf	((c:scan@bit))^00h,c,w
	iorlw	0
	btfss	status,2
	goto	i2u169_41
	goto	i2u169_40
i2u169_41:
	goto	i2l2119
i2u169_40:
	
i2l2117:
	movf	((c:scan@i))^00h,c,w
	addlw	low(_debounce)
	movwf	fsr2l
	clrf	fsr2h
	clrf	indf2
	goto	i2l2127
	line	11
	
i2l2119:
	movf	((c:scan@i))^00h,c,w
	addlw	low(_debounce)
	movwf	fsr2l
	clrf	fsr2h
	incf	indf2

		movlw	05h-1
	cpfsgt	indf2
	goto	i2u170_41
	goto	i2u170_40

i2u170_41:
	goto	i2l2127
i2u170_40:
	line	12
	
i2l2121:
	movf	((c:scan@i))^00h,c,w
	addlw	low(_debounce)
	movwf	fsr2l
	clrf	fsr2h
	clrf	indf2
	line	13
	
i2l2123:
	movf	((c:scan@bit))^00h,c,w
	xorwf	((c:_down))^00h,c
	line	14
	
i2l2125:
	movf	((c:_down))^00h,c,w
	andwf	((c:scan@bit))^00h,c,w
	iorwf	((c:scan@edges))^00h,c
	line	16
	
i2l2127:
	incf	((c:scan@i))^00h,c
	
i2l2129:
	bcf status,0
	rlcf	((c:scan@bit))^00h,c

	
i2l2131:
		movlw	08h-1
	cpfsgt	((c:scan@i))^00h,c
	goto	i2u171_41
	goto	i2u171_40

i2u171_41:
	goto	i2l2115
i2u171_40:
	line	17
	
i2l2133:
	movf	((c:scan@edges))^00h,c,w
	line	18
	
i2l86:
	return	;funcret
	callstack 0
GLOBAL	__end_of_scan
	__end_of_scan:
	signat	_scan,4217
	global	_finish

;; *************** function _finish *****************
;; Defined at:
;;		line 20 in file "game.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, fsr1l, fsr1h, fsr2l, fsr2h, status,2, status,0, prodl, prodh
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5
;;      Params:         0       0       0       0       0       0       0
;;      Locals:         0       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0
;;      Totals:         0       0       0       0       0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels used: 1
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_tick
;; This function uses a non-reentrant model
;;
psect	text21,class=CODE,space=0,reloc=2,group=0
	line	20
global __ptext21
__ptext21:
psect	text21
	file	"game.c"
	line	20
	
_finish:
;incstack = 0
	callstack 19
	line	21
	
i2l2137:
	movlb	0	; () banked
		movf	(0+(_game+08h))&0ffh,w	;volatile
	subwf	(0+(_game+0Ch))&0ffh,w	;volatile
	movf	(1+(_game+08h))&0ffh,w	;volatile
	subwfb	(1+(_game+0Ch))&0ffh,w	;volatile
	movf	(2+(_game+08h))&0ffh,w	;volatile
	subwfb	(2+(_game+0Ch))&0ffh,w	;volatile
	movf	(3+(_game+08h))&0ffh,w	;volatile
	subwfb	(3+(_game+0Ch))&0ffh,w	;volatile
	btfss	status,0
	goto	i2u172_41
	goto	i2u172_40

i2u172_41:
	movlw	1
	goto	i2u173_40
i2u172_40:
	movlw	0
i2u173_40:
	movwf	(0+(_game+05h))&0ffh	;volatile
	line	22
	
i2l2139:; BSR set to: 0

	movf	(0+(_game+05h))&0ffh,w	;volatile
	btfsc	status,2
	goto	i2u174_41
	goto	i2u174_40
i2u174_41:
	goto	i2l2143
i2u174_40:
	
i2l2141:; BSR set to: 0

	lfsr	2,(_game)+0Ch	;volatile
	movff	0+(_game+08h),postinc2	;volatile
	movff	1+(_game+08h),postinc2	;volatile
	movff	2+(_game+08h),postinc2	;volatile
	movff	3+(_game+08h),postdec2	;volatile
	movf	postdec2
	movf	postdec2
	movf	(0+(_game+01h))&0ffh,w	;volatile
	mullw	04h
	movf	(prodl)^0f00h,c,w
	addlw	low(_records)
	movwf	fsr1l
	clrf	fsr1h
	movff	postinc2,postinc1
	movff	postinc2,postinc1
	movff	postinc2,postinc1
	movff	postinc2,postinc1

	line	23
	
i2l2143:; BSR set to: 0

	movlw	high(0)
	movwf	((c:_elapsed+1))^00h,c
	movlw	low(0)
	movwf	((c:_elapsed))^00h,c
	line	24
	
i2l2145:; BSR set to: 0

	movlw	low(03h)
	movwf	((_game))&0ffh	;volatile
	line	25
	
i2l90:; BSR set to: 0

	return	;funcret
	callstack 0
GLOBAL	__end_of_finish
	__end_of_finish:
	signat	_finish,89
	global	_receive

;; *************** function _receive *****************
;; Defined at:
;;		line 6 in file "main.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;  key             1    3[COMRAM] unsigned char 
;;  bad             1    2[COMRAM] unsigned char 
;; Return value:  Size  Location     Type
;;                  1    wreg      unsigned char 
;; Registers used:
;;		wreg, status,2
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5
;;      Params:         0       0       0       0       0       0       0
;;      Locals:         4       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0
;;      Totals:         4       0       0       0       0       0       0
;;Total ram usage:        4 bytes
;; Hardware stack levels used: 1
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_interrupt_handler
;; This function uses a non-reentrant model
;;
psect	text22,class=CODE,space=0,reloc=2,group=0
	file	"main.c"
	line	6
global __ptext22
__ptext22:
psect	text22
	file	"main.c"
	line	6
	
_receive:; BSR set to: 0

;incstack = 0
	callstack 20
	line	7
	
i2l2199:
	btfss	((c:4011))^0f00h,c,1	;volatile
	goto	i2u181_41
	goto	i2u181_40
i2u181_41:
	goto	i2l47
i2u181_40:
	line	8
	
i2l2201:
	bcf	((c:4011))^0f00h,c,4	;volatile
	line	9
	bsf	((c:4011))^0f00h,c,4	;volatile
	line	10
	
i2l2203:
	movlw	(0)&0ffh
	goto	i2l48
	line	11
	
i2l47:
	line	12
	btfsc	((c:3998))^0f00h,c,5	;volatile
	goto	i2u182_41
	goto	i2u182_40
i2u182_41:
	goto	i2l2211
i2u182_40:
	goto	i2l2203
	line	13
	
i2l2211:
	movlw	0
	btfsc	((c:4011))^0f00h,c,2	;volatile
	movlw	1
	movwf	((c:receive@bad))^00h,c
	line	14
	
i2l2213:
	movff	(c:4014),(c:receive@key)	;volatile
	line	15
	
i2l2215:
	movf	((c:receive@bad))^00h,c,w
	btfss	status,2
	goto	i2u183_41
	goto	i2u183_40
i2u183_41:
	goto	i2l2219
i2u183_40:
	
i2l2217:
	movff	(c:receive@key),(c:_receive$416)
	clrf	((c:_receive$416+1))^00h,c
	goto	i2l53
	
i2l2219:
	movlw	high(0)
	movwf	((c:_receive$416+1))^00h,c
	movlw	low(0)
	movwf	((c:_receive$416))^00h,c
	
i2l53:
	movf	((c:_receive$416))^00h,c,w
	line	16
	
i2l48:
	return	;funcret
	callstack 0
GLOBAL	__end_of_receive
	__end_of_receive:
	signat	_receive,89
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
       psect   temp,common,ovrld,class=COMRAM,space=1,lowdata
	global	btemp
btemp:
	ds	1
	global	int$flags
	int$flags	set btemp
	global	wtemp8
	wtemp8 set btemp+1
	global	ttemp5
	ttemp5 set btemp+1
	global	ttemp6
	ttemp6 set btemp+4
	global	ttemp7
	ttemp7 set btemp+8
	end
