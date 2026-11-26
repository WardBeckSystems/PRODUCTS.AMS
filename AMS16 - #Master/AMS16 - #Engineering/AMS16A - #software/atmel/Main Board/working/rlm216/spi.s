	.module spi.c
	.area text(rom, con, rel)
	.dbfile H:\AMS16\software\atmel\MAINBO~1\working\rlm216\spi.c
	.dbfunc e spi_init _spi_init fV
	.even
_spi_init::
	.dbline -1
	.dbline 9
; #include "common.h"
; 
; void spi_init(void);
; 
; /*******************************************************************/
; //SPI initialisation
; // clock rate: 1228799hz
; void spi_init(void)
; {
	.dbline 10
;  SPCR = 0xCC; //setup SPI
	ldi R24,204
	out 0xd,R24
	.dbline 11
;  SPSR = 0x00; //setup SPI
	clr R2
	out 0xe,R2
	.dbline -2
L1:
	.dbline 0 ; func end
	ret
	.dbend
; }
