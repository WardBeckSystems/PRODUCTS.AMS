	.module gennum.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\RD\RD23AMS163GSDIUpgrade\Adam\AMS16\software\atmel\MAINBO~1\v600\gennum.c
	.area data(ram, con, rel)
	.dbfile H:\Engineering\RD\RD23AMS163GSDIUpgrade\Adam\AMS16\software\atmel\MAINBO~1\v600\gennum.c
_CD::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\RD\RD23AMS163GSDIUpgrade\Adam\AMS16\software\atmel\MAINBO~1\v600\gennum.c
	.dbsym e CD _CD c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\RD\RD23AMS163GSDIUpgrade\Adam\AMS16\software\atmel\MAINBO~1\v600\gennum.c
	.dbfunc e PROCESS_SDI_LOCK_STATUS _PROCESS_SDI_LOCK_STATUS fV
	.even
_PROCESS_SDI_LOCK_STATUS::
	.dbline -1
	.dbline 14
; #include <iom128v.h>	//The ATMEGA128 header file supplied by ICC AVR
; #include <macros.h>		//The Asm-to-C header file for common functions such as NOP, WDR etc.
; 
; #include "common.h"
; #include "gennum.h"
; 
; unsigned char smpte;
; unsigned char CD = NO;
; unsigned char sd_hd;
; unsigned char sdi_format;
; 
; 
; void PROCESS_SDI_LOCK_STATUS(void)
; {
	.dbline 15
;    if (smpte != NO_LOCK)
	lds R2,_smpte
	tst R2
	breq L2
X0:
	.dbline 16
;    {
	.dbline 17
;       CD = 1;
	ldi R24,1
	sts _CD,R24
	.dbline 18
; 	  if (sd_hd != 0)
	lds R2,_sd_hd
	tst R2
	breq L4
X1:
	.dbline 19
; 	  {
	.dbline 20
; 	     sdi_format = SD_FORMAT;
	sts _sdi_format,R24
	.dbline 21
; 	  }
	xjmp L3
L4:
	.dbline 23
; 	  else
; 	  {
	.dbline 24
; 	     sdi_format = HD_FORMAT;
	ldi R24,2
	sts _sdi_format,R24
	.dbline 25
; 	  }
	.dbline 26
;    }	 	  	 	   	  	  
	xjmp L3
L2:
	.dbline 28
;    else
;    {
	.dbline 29
;       CD = 0;
	clr R2
	sts _CD,R2
	.dbline 30
; 	  sdi_format = NO_LOCK;
	sts _sdi_format,R2
	.dbline 31
;    }	 
L3:
	.dbline -2
L1:
	.dbline 0 ; func end
	ret
	.dbend
	.area bss(ram, con, rel)
	.dbfile H:\Engineering\RD\RD23AMS163GSDIUpgrade\Adam\AMS16\software\atmel\MAINBO~1\v600\gennum.c
_smpte::
	.blkb 1
	.dbsym e smpte _smpte c
_sd_hd::
	.blkb 1
	.dbsym e sd_hd _sd_hd c
_sdi_format::
	.blkb 1
	.dbsym e sdi_format _sdi_format c
; }
