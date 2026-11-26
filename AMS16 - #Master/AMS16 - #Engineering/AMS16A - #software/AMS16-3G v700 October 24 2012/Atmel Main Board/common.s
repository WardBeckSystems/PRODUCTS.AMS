	.module common.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\RD\RD23AMS163GSDIUpgrade\Adam\AMS16\software\atmel\MAINBO~1\v600\common.c
	.dbfunc e wait _wait fV
;           time -> R16,R17
	.even
_wait::
	.dbline -1
	.dbline 10
; #include <iom128v.h>	//The ATMEGA128 header file supplied by ICC AVR
; #include <macros.h>		//The Asm-to-C header file for common functions such as NOP, WDR etc.
; 
; #include "common.h"
; 
; /**
;  * wait for some time
;  */
; void wait(unsigned int time)
; {
	xjmp L3
L2:
	.dbline 12
;    while(time)
;    {
	.dbline 13
;       WDR();
	wdr
	.dbline 14
; 	  time--;
	subi R16,1
	sbci R17,0
	.dbline 15
;    }
L3:
	.dbline 11
	cpi R16,0
	cpc R16,R17
	brne L2
X0:
	.dbline -2
L1:
	.dbline 0 ; func end
	ret
	.dbsym r time 16 i
	.dbend
	.dbfunc e waitMillis _waitMillis fV
;           time -> R10,R11
;              t -> R10
	.even
_waitMillis::
	st -y,R10
	st -y,R11
	mov R10,R16
	.dbline -1
	.dbline 23
; }	 
; 
; /**
;  * waits approximately for t milliseconds
;  * t must not be bigger than 93
;  */
; void waitMillis(unsigned char t)
; {
	.dbline 24
;    unsigned int time = t * 700;
	mov R18,R10
	clr R19
	ldi R16,700
	ldi R17,2
	xcall empy16s
	movw R10,R16
	.dbline 25
;    wait(time);
	xcall _wait
	.dbline -2
L5:
	.dbline 0 ; func end
	ld R11,y+
	ld R10,y+
	ret
	.dbsym r time 10 i
	.dbsym r t 10 c
	.dbend
	.dbfunc e INVERT_DATA _INVERT_DATA fc
;              i -> R10
;           data -> R16
	.even
_INVERT_DATA::
	st -y,R10
	st -y,R11
	.dbline -1
	.dbline 29
; }
; 
; unsigned char INVERT_DATA(unsigned char data)
; {
	.dbline 32
;    unsigned char i;
;  
;    i = data ^ 0xFF;				   //invert data
	ldi R24,255
	ldi R25,0
	mov R10,R16
	clr R11
	eor R10,R24
	eor R11,R25
	.dbline 34
; 
;    return i;
	mov R16,R10
	.dbline -2
L6:
	.dbline 0 ; func end
	ld R11,y+
	ld R10,y+
	ret
	.dbsym r i 10 c
	.dbsym r data 16 c
	.dbend
; }  
