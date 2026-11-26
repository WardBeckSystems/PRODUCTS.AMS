	.module sharc.c
	.area text(rom, con, rel)
	.dbfile C:\Ward-Beck\Products\AMS16\software\atmel\working\sharc.c
	.dbfunc e init_SHARC _init_SHARC fV
	.even
_init_SHARC::
	.dbline -1
	.dbline 8
; #include "common.h"
; 
; void init_SHARC(void);
; void SHARC_RESET(unsigned int delay);
; 
; /******************************************************************/
; void init_SHARC(void)
; {
	.dbline 9
;  (SHARC_RESET_PORT) |= (sharc_reset);		 // take the SHARC out of reset
	sbi 0x12,7
	.dbline -2
L1:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e SHARC_RESET _SHARC_RESET fV
;          delay -> R16,R17
	.even
_SHARC_RESET::
	.dbline -1
	.dbline 13
; }
; /*****************************************************************/
; void SHARC_RESET(unsigned int delay)
; {
	.dbline 14
;  SHARC_RESET_PORT &= ~sharc_reset;	  // reset the SHARC
	cbi 0x12,7
	xjmp L4
L3:
	.dbline 16
; 
;  while (delay != 0){
	.dbline 17
;   WDR();
	wdr
	.dbline 18
;   delay--;
	subi R16,1
	sbci R17,0
	.dbline 19
;   }
L4:
	.dbline 16
	cpi R16,0
	cpc R16,R17
	brne L3
X0:
	.dbline 20
; SHARC_RESET_PORT |= sharc_reset;		  // take the SHARC out of reset
	sbi 0x12,7
	.dbline -2
L2:
	.dbline 0 ; func end
	ret
	.dbsym r delay 16 i
	.dbend
; }
; /*****************************************************************/
; 
; 
