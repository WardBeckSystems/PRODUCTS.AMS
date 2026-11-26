	.module AMS8-5.c
	.area text(rom, con, rel)
	.dbfile S:\Ali\AMS81\NEWFOL~1\c103\AMS8-5.c
	.dbfunc e SHIFT_OUT _SHIFT_OUT fV
;              i -> R20
;       data_out -> R16
	.even
_SHIFT_OUT::
	st -y,R20
	.dbline -1
	.dbline 12
; //AMS8-5 for AMS8-1B
; 
; #include <iom128v.h>	//The ATMEGA128 header file supplied by ICC AVR
; #include <macros.h>		//The Asm-to-C header file for common functions such as NOP, WDR etc.
; #include <eeprom.h>		//The EEPROM read and write functions
; #include "AMS8-5.h"
; 
; void SHIFT_OUT(unsigned char data_out);
; 
; /********************************************************************/
; void SHIFT_OUT(unsigned char data_out)
; {
	.dbline 15
;  unsigned char i;
;  
;  SHIFT_STROBE_LOW;
	cbi 0x1b,2
	.dbline 16
;  SHIFT_CLOCK_LOW;		  	  	  // have clock low
	cbi 0x1b,0
	.dbline 18
;  
;  for (i=0;i<BIT_COUNTER;i++) 	  			  //BIT COUNTER = 8
	clr R20
	xjmp L5
L2:
	.dbline 19
;  {
	.dbline 20
;   if ((data_out & BIT7) == 0)
	sbrc R16,7
	rjmp L6
X0:
	.dbline 21
;   	 SHIFT_DATA_WRITE_LOW;		   	      // send 0 for data
	cbi 0x1b,1
	xjmp L7
L6:
	.dbline 23
;   else
;   	 SHIFT_DATA_WRITE_HIGH;			  // send 1 for data
	sbi 0x1b,1
L7:
	.dbline 25
;   
;   data_out = data_out << 1;	 	  // left shift 1 place
	lsl R16
	.dbline 27
; 
;   SHIFT_CLOCK_HIGH;
	sbi 0x1b,0
	.dbline 28
;   SHIFT_CLOCK_LOW;
	cbi 0x1b,0
	.dbline 29
;   }
L3:
	.dbline 18
	inc R20
L5:
	.dbline 18
	cpi R20,8
	brlo L2
X1:
	.dbline 31
;   
;   SHIFT_STROBE_HIGH;
	sbi 0x1b,2
	.dbline -2
L1:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r i 20 c
	.dbsym r data_out 16 c
	.dbend
; }
; 
