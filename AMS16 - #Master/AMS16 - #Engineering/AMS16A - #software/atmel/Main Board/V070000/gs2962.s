	.module gs2962.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\RD\RD23AMS163GSDIUpgrade\Adam\AMS16\software\atmel\MAINBO~1\v600\gs2962.c
	.dbfunc e gs2962Write _gs2962Write fV
;           data -> R12,R13
;           addr -> R10,R11
	.even
_gs2962Write::
	xcall push_xgset003C
	movw R12,R18
	movw R10,R16
	sbiw R28,2
	.dbline -1
	.dbline 13
; #include "common.h"
; #include "gs2962.h"
; #include "gspi.h"
; 
; /**
;  *  write a 16-bit word to the gs2962.
;  *
;  *  Params:
;  *     addr   - address on device
;  *     data   - value to be written
;  */
; void gs2962Write(unsigned int addr, unsigned int data)
; {
	.dbline 14
;    gspiWrite(GS2962_SELECT, addr, data);
	std y+1,R13
	std y+0,R12
	movw R18,R10
	ldi R16,2
	xcall _gspiWrite
	.dbline -2
L1:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgset003C
	.dbsym r data 12 i
	.dbsym r addr 10 i
	.dbend
	.dbfunc e gs2962Read _gs2962Read fi
;           addr -> R10,R11
	.even
_gs2962Read::
	st -y,R10
	st -y,R11
	movw R10,R16
	.dbline -1
	.dbline 27
; }
; 
; /**
;  *  read a 16-bit word from the gs2962.
;  *
;  *  Params:
;  *     addr   - address on device
;  *
;  *  Return:
;  *     value read from the specified address
;  */
; unsigned int gs2962Read(unsigned int addr)
; {
	.dbline 28
;    return gspiRead(GS2962_SELECT, addr);
	movw R18,R10
	ldi R16,2
	xcall _gspiRead
	.dbline -2
L2:
	.dbline 0 ; func end
	ld R11,y+
	ld R10,y+
	ret
	.dbsym r addr 10 i
	.dbend
; }
