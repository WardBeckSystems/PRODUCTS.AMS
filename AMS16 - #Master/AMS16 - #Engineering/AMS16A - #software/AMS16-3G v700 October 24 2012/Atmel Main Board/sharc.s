	.module sharc.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\RD\RD23AMS163GSDIUpgrade\Adam\AMS16\software\atmel\MAINBO~1\v600\sharc.c
	.dbfunc e SHARC_RESET _SHARC_RESET fV
;          delay -> R10,R11
	.even
_SHARC_RESET::
	st -y,R10
	st -y,R11
	movw R10,R16
	.dbline -1
	.dbline 11
; #include <iom128v.h>	//The ATMEGA128 header file supplied by ICC AVR
; #include <macros.h>		//The Asm-to-C header file for common functions such as NOP, WDR etc.
; 
; #include "common.h"
; #include "sharc.h"
; 
; /**
;  * reset SHARC for a period
;  */
; void SHARC_RESET(unsigned int delay)
; {
	.dbline 12
;    (SHARC_RESET_PORT) &= ~(sharc_reset);	  // reset the SHARC
	cbi 0x12,7
	.dbline 13
;    wait(delay);
	movw R16,R10
	xcall _wait
	.dbline 14
;    (SHARC_RESET_PORT) |= (sharc_reset);		  // take the SHARC out of reset
	sbi 0x12,7
	.dbline -2
L1:
	.dbline 0 ; func end
	ld R11,y+
	ld R10,y+
	ret
	.dbsym r delay 10 i
	.dbend
; }
