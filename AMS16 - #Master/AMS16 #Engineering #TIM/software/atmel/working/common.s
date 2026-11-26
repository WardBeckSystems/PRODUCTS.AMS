	.module common.c
	.area text(rom, con, rel)
	.dbfile C:\Ward-Beck\Products\AMS16\software\atmel\working\common.c
	.dbfunc e INVERT_DATA _INVERT_DATA fc
;              i -> R10
;           data -> R16
	.even
_INVERT_DATA::
	st -y,R10
	st -y,R11
	.dbline -1
	.dbline 8
; #include "common.h"
; 
; unsigned char INVERT_DATA(unsigned char data);
; void wait(int time);
; 
; /**************************************************************/
; unsigned char INVERT_DATA(unsigned char data)
; {
	.dbline 11
;  unsigned char i;
;  
;  i = data ^ 0xFF;				   //invert data
	ldi R24,255
	ldi R25,0
	mov R10,R16
	clr R11
	eor R10,R24
	eor R11,R25
	.dbline 13
; 
;  return i;
	mov R16,R10
	.dbline -2
L1:
	.dbline 0 ; func end
	ld R11,y+
	ld R10,y+
	ret
	.dbsym r i 10 c
	.dbsym r data 16 c
	.dbend
	.dbfunc e wait _wait fV
;           time -> R16,R17
	.even
_wait::
	.dbline -1
	.dbline 17
; }  
; /***************************************************************/
; void wait(int time)
; {
	xjmp L4
L3:
	.dbline 18
; 	while(time){
	.dbline 19
; 		WDR();
	wdr
	.dbline 20
; 		time--;
	subi R16,1
	sbci R17,0
	.dbline 21
; 		}
L4:
	.dbline 18
	cpi R16,0
	cpc R16,R17
	brne L3
X0:
	.dbline -2
L2:
	.dbline 0 ; func end
	ret
	.dbsym r time 16 I
	.dbend
; 			  
; }	 
