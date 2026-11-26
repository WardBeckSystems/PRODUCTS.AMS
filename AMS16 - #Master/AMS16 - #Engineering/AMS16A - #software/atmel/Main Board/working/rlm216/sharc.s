	.module sharc.c
	.area text(rom, con, rel)
	.dbfile H:\AMS16\software\atmel\MAINBO~1\working\rlm216\sharc.c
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
;          delay -> R10,R11
	.even
_SHARC_RESET::
	st -y,R10
	st -y,R11
	movw R10,R16
	.dbline -1
	.dbline 13
; }
; /*****************************************************************/
; void SHARC_RESET(unsigned int delay)
; {
	.dbline 14
;  (SHARC_RESET_PORT) &= ~(sharc_reset);	  // reset the SHARC
	cbi 0x12,7
	.dbline 15
;  wait(delay);
	movw R16,R10
	xcall _wait
	.dbline 16
;  (SHARC_RESET_PORT) |= (sharc_reset);		  // take the SHARC out of reset
	sbi 0x12,7
	.dbline -2
L2:
	.dbline 0 ; func end
	ld R11,y+
	ld R10,y+
	ret
	.dbsym r delay 10 i
	.dbend
; }
; /*****************************************************************/
; 
; 
