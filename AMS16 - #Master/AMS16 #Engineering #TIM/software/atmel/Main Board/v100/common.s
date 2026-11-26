	.module common.c
	.area text(rom, con, rel)
	.dbfile H:\AMS16\software\atmel\v100w\common.c
	.dbfunc e wait _wait fV
;           time -> R16,R17
	.even
_wait::
	.dbline -1
	.dbline 11
; #include "common.h"
; 
; void wait(int time);
; unsigned char INVERT_DATA(unsigned char data);
; unsigned char MIRROR(unsigned char data);
; 
; /****************************************************************/
; /*	This section for initialization and useful subroutines  	*/
; /****************************************************************/
; void wait(int time)
; {
	xjmp L3
L2:
	.dbline 12
; 	while(time){
	.dbline 13
; 		WDR();
	wdr
	.dbline 14
; 		time--;
	subi R16,1
	sbci R17,0
	.dbline 15
; 		}
L3:
	.dbline 12
	cpi R16,0
	cpc R16,R17
	brne L2
X0:
	.dbline -2
L1:
	.dbline 0 ; func end
	ret
	.dbsym r time 16 I
	.dbend
	.dbfunc e INVERT_DATA _INVERT_DATA fc
;              i -> R10
;           data -> R16
	.even
_INVERT_DATA::
	st -y,R10
	st -y,R11
	.dbline -1
	.dbline 20
; 			  
; }	 
; /**************************************************************/
; unsigned char INVERT_DATA(unsigned char data)
; {
	.dbline 23
;  unsigned char i;
;  
;  i = data ^ 0xFF;				   //invert data
	ldi R24,255
	ldi R25,0
	mov R10,R16
	clr R11
	eor R10,R24
	eor R11,R25
	.dbline 25
; 
;  return i;
	mov R16,R10
	.dbline -2
L5:
	.dbline 0 ; func end
	ld R11,y+
	ld R10,y+
	ret
	.dbsym r i 10 c
	.dbsym r data 16 c
	.dbend
	.dbfunc e MIRROR _MIRROR fc
;          data1 -> R20
;           data -> R16
	.even
_MIRROR::
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 29
; }  
; /*****************************************************************/
; unsigned char MIRROR(unsigned char data)
; {
	.dbline 32
;  unsigned char data1;
;  
;  if ((data & BIT0) == 0)	  // moving bit 0
	sbrc R16,0
	rjmp L7
X1:
	.dbline 33
;  	data1 &= ~BIT7;
	andi R20,127
	xjmp L8
L7:
	.dbline 35
;  else
;  	data1 |= BIT7;
	ori R20,128
L8:
	.dbline 37
; 
;  if ((data & BIT1) == 0)	  // moving bit 1
	sbrc R16,1
	rjmp L9
X2:
	.dbline 38
;  	data1 &= ~BIT6;
	andi R20,191
	xjmp L10
L9:
	.dbline 40
;  else
;  	data1 |= BIT6;
	ori R20,64
L10:
	.dbline 42
; 	
;  if ((data & BIT2) == 0)	  // moving bit 2
	sbrc R16,2
	rjmp L11
X3:
	.dbline 43
;  	data1 &= ~BIT5;
	andi R20,223
	xjmp L12
L11:
	.dbline 45
;  else
;  	data1 |= BIT5;
	ori R20,32
L12:
	.dbline 47
; 	
;  if ((data & BIT3) == 0)	  // moving bit 3
	sbrc R16,3
	rjmp L13
X4:
	.dbline 48
;  	data1 &= ~BIT4;
	andi R20,239
	xjmp L14
L13:
	.dbline 50
;  else
;  	data1 |= BIT4;
	ori R20,16
L14:
	.dbline 52
; 
;  if ((data & BIT4) == 0)	  // moving bit 4
	sbrc R16,4
	rjmp L15
X5:
	.dbline 53
;  	data1 &= ~BIT3;
	andi R20,247
	xjmp L16
L15:
	.dbline 55
;  else
;  	data1 |= BIT3;
	ori R20,8
L16:
	.dbline 57
; 	
;  if ((data & BIT5) == 0)	  // moving bit 5
	sbrc R16,5
	rjmp L17
X6:
	.dbline 58
;  	data1 &= ~BIT2;
	andi R20,251
	xjmp L18
L17:
	.dbline 60
;  else
;  	data1 |= BIT2;
	ori R20,4
L18:
	.dbline 62
; 
; if ((data & BIT6) == 0)	  	  // moving bit 6
	sbrc R16,6
	rjmp L19
X7:
	.dbline 63
;  	data1 &= ~BIT1;
	andi R20,253
	xjmp L20
L19:
	.dbline 65
;  else
;  	data1 |= BIT1;
	ori R20,2
L20:
	.dbline 67
; 
;  if ((data & BIT7) == 0)	  // moving bit 7
	sbrc R16,7
	rjmp L21
X8:
	.dbline 68
;  	data1 &= ~BIT0;
	andi R20,254
	xjmp L22
L21:
	.dbline 70
;  else
;  	data1 |= BIT0;
	ori R20,1
L22:
	.dbline 72
; 	
;  return data1;
	mov R16,R20
	.dbline -2
L6:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r data1 20 c
	.dbsym r data 16 c
	.dbend
; }
; /**************************************************************/
