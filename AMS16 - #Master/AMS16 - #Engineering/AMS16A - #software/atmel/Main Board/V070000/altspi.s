	.module altspi.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\RD\RD23AMS163GSDIUpgrade\Adam\AMS16\software\atmel\MAINBO~1\v600\altspi.c
	.dbfunc e initAlteraSpi _initAlteraSpi fV
	.even
_initAlteraSpi::
	.dbline -1
	.dbline 7
; #include "altspi.h"
; 
; /**
;  *  initialize the io pins to talk to the altera
;  */
; void  initAlteraSpi(void)
; {
	.dbline 9
;    // MOSI on PA1
;    PORTA &= ~BIT1;
	cbi 0x1b,1
	.dbline 10
;    DDRA |= BIT1;
	sbi 0x1a,1
	.dbline 13
;    
;    // SCLK on PA2
;    PORTA &= ~BIT2;
	cbi 0x1b,2
	.dbline 14
;    DDRA |= BIT2;
	sbi 0x1a,2
	.dbline 17
;    
;    // CS on PA3, active high 
;    PORTA &= ~BIT3;
	cbi 0x1b,3
	.dbline 18
;    DDRA |= BIT3;
	sbi 0x1a,3
	.dbline 21
;    
;    // MISO on PA0
;    PORTA &= ~BIT0;
	cbi 0x1b,0
	.dbline 22
;    DDRA &= ~BIT0;
	cbi 0x1a,0
	.dbline -2
L1:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e alteraSpiRWByte _alteraSpiRWByte fc
;             ix -> R22
;          idata -> R20
;          odata -> R16
	.even
_alteraSpiRWByte::
	st -y,R20
	st -y,R22
	.dbline -1
	.dbline 29
; }
; 
; /**
;  *  single byte read/write to the fpga.
;  */
; unsigned char alteraSpiRWByte(unsigned char odata)
; {
	.dbline 31
;    unsigned char ix;
;    unsigned char idata = 0;
	clr R20
	.dbline 33
; 
;    for (ix = 0; ix < 8; ix++)
	clr R22
	xjmp L6
L3:
	.dbline 34
;    {
	.dbline 36
;       // clock out data on leading edge, MSB first
;       if ((odata & BIT7) != 0)
	sbrs R16,7
	rjmp L7
X0:
	.dbline 37
;          ALTERA_MOSI_HIGH;
	sbi 0x1b,1
	xjmp L8
L7:
	.dbline 39
;       else
;          ALTERA_MOSI_LOW;
	cbi 0x1b,1
L8:
	.dbline 41
; 
;       odata <<= 1;
	lsl R16
	.dbline 43
; 
;       ALTERA_SCLK_HIGH;
	sbi 0x1b,2
	.dbline 44
;       NOP();
	nop
	.dbline 45
; 	  ALTERA_SCLK_LOW;
	cbi 0x1b,2
	.dbline 48
; 
;       // clock in data following trailing edge, MSB first
;       idata <<= 1;
	lsl R20
	.dbline 49
;       if ((ALTERA_MISO_READ) != 0)
	sbis 0x19,0
	rjmp L9
X1:
	.dbline 50
;          idata |= 0x01;
	ori R20,1
	xjmp L10
L9:
	.dbline 52
;       else
;          idata |= 0x00;
L10:
	.dbline 53
;    }
L4:
	.dbline 33
	inc R22
L6:
	.dbline 33
	cpi R22,8
	brlo L3
X2:
	.dbline 54
;    return idata;
	mov R16,R20
	.dbline -2
L2:
	.dbline 0 ; func end
	ld R22,y+
	ld R20,y+
	ret
	.dbsym r ix 22 c
	.dbsym r idata 20 c
	.dbsym r odata 16 c
	.dbend
	.dbfunc e alteraSpiReadWrite _alteraSpiReadWrite fc
;         regval -> R10
;           data -> R10
;           addr -> R12
	.even
_alteraSpiReadWrite::
	st -y,R10
	st -y,R12
	mov R10,R18
	mov R12,R16
	.dbline -1
	.dbline 61
; }
; 
; /**
;  *  single register read/write operation to the fpga.
;  */
; unsigned char alteraSpiReadWrite(unsigned char addr, unsigned char data)
; {
	.dbline 65
;    // value stored in the register
;    unsigned char regval;
; 
;    ALTERA_CS_HIGH;                     // chip select
	sbi 0x1b,3
	.dbline 66
;    ALTERA_SCLK_LOW;                   // clock to idle
	cbi 0x1b,2
	.dbline 68
; 
;    alteraSpiRWByte(addr);                 // write the address
	mov R16,R12
	xcall _alteraSpiRWByte
	.dbline 69
;    regval = alteraSpiRWByte(data);        // write the data
	mov R16,R10
	xcall _alteraSpiRWByte
	mov R10,R16
	.dbline 72
; 
;    // leave output pin in consistent state
;    ALTERA_MOSI_LOW;
	cbi 0x1b,1
	.dbline 73
;    ALTERA_CS_LOW;                      // deselect
	cbi 0x1b,3
	.dbline 75
; 
;    return regval;
	.dbline -2
L11:
	.dbline 0 ; func end
	ld R12,y+
	ld R10,y+
	ret
	.dbsym r regval 10 c
	.dbsym r data 10 c
	.dbsym r addr 12 c
	.dbend
	.dbfunc e alteraSpiWrite _alteraSpiWrite fV
;         regval -> R10
;        address -> R20
	.even
_alteraSpiWrite::
	st -y,R10
	st -y,R20
	mov R10,R18
	mov R20,R16
	.dbline -1
	.dbline 82
; }
; 
; /**
;  *  write an 8-bit regval to the specified address
;  */
; void alteraSpiWrite(unsigned char address, unsigned char regval)
; {
	.dbline 83
;    alteraSpiReadWrite(address & ~ALTERA_READ_FLAG, regval);
	mov R18,R10
	mov R16,R20
	andi R16,127
	xcall _alteraSpiReadWrite
	.dbline -2
L12:
	.dbline 0 ; func end
	ld R20,y+
	ld R10,y+
	ret
	.dbsym r regval 10 c
	.dbsym r address 20 c
	.dbend
	.dbfunc e alteraSpiRead _alteraSpiRead fc
;        address -> R20
	.even
_alteraSpiRead::
	st -y,R20
	mov R20,R16
	.dbline -1
	.dbline 90
; }
; 
; /**
;  *  read an 8-bit register value from the specified address
;  */
; unsigned char alteraSpiRead(unsigned char address)
; {
	.dbline 91
;    return alteraSpiReadWrite(address | ALTERA_READ_FLAG, 0);
	clr R18
	mov R16,R20
	ori R16,128
	xcall _alteraSpiReadWrite
	.dbline -2
L13:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r address 20 c
	.dbend
; }
; 
