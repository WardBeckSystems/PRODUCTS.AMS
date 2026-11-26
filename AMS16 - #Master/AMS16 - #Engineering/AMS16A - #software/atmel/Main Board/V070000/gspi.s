	.module gspi.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\RD\RD23AMS163GSDIUpgrade\Adam\AMS16\software\atmel\MAINBO~1\v600\gspi.c
	.dbfunc e gspiSelect _gspiSelect fV
;         device -> R10
	.even
_gspiSelect::
	st -y,R10
	mov R10,R16
	.dbline -1
	.dbline 16
; #include "gspi.h"
; #include "altspi.h"
; 
; #define GSPI_SCLK_HIGH     ALTERA_SCLK_HIGH
; #define GSPI_SCLK_LOW      ALTERA_SCLK_LOW
; 
; #define GSPI_MOSI_HIGH     ALTERA_MOSI_HIGH
; #define GSPI_MOSI_LOW      ALTERA_MOSI_LOW
; 
; #define GSPI_MISO_READ     ALTERA_MISO_READ
; 
; /**
;  *  chip select is done by setting a register in the Altera FPGA
;  */
; void gspiSelect(unsigned char device)
; {
	.dbline 17
;    alteraSpiWrite(ALTERA_REG_EXT_CS, device);
	mov R18,R10
	ldi R16,17
	xcall _alteraSpiWrite
	.dbline -2
L1:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r device 10 c
	.dbend
	.dbfunc e gspiWriteByte _gspiWriteByte fc
;             ix -> R22
;        in_data -> R20
;           data -> R16
	.even
_gspiWriteByte::
	st -y,R20
	st -y,R22
	.dbline -1
	.dbline 24
; }
; 
; /**
;  *  write a byte to the selected gspi device.
;  */
; unsigned char gspiWriteByte(unsigned char data)
; {
	.dbline 26
;    unsigned char ix;
;    unsigned char in_data = 0;
	clr R20
	.dbline 28
;    // clock in data on rising edge, MSB first
;    for (ix = 0; ix < 8; ix++)
	clr R22
	xjmp L6
L3:
	.dbline 29
;    {
	.dbline 30
;       if ((data & BIT7) != 0)
	sbrs R16,7
	rjmp L7
X0:
	.dbline 31
;          GSPI_MOSI_HIGH;
	sbi 0x1b,1
	xjmp L8
L7:
	.dbline 33
;       else
;          GSPI_MOSI_LOW;
	cbi 0x1b,1
L8:
	.dbline 35
; 
;       data <<= 1;
	lsl R16
	.dbline 38
; 
;       //wait(1000); //Ali-Add
;       GSPI_SCLK_HIGH;
	sbi 0x1b,2
	.dbline 39
;       NOP(); //Ali-Add
	nop
	.dbline 41
; 	  //wait(500); //Ali-Add
; 	  GSPI_SCLK_LOW;
	cbi 0x1b,2
	.dbline 43
; 
;       in_data <<= 1;
	lsl R20
	.dbline 44
;       if (GSPI_MISO_READ != 0)
	sbis 0x19,0
	rjmp L9
X1:
	.dbline 45
;          in_data |= 0x01;
	ori R20,1
	xjmp L10
L9:
	.dbline 47
;       else
;          in_data |= 0x00;
L10:
	.dbline 48
;    }
L4:
	.dbline 28
	inc R22
L6:
	.dbline 28
	cpi R22,8
	brlo L3
X2:
	.dbline 50
; 
;    return in_data;
	mov R16,R20
	.dbline -2
L2:
	.dbline 0 ; func end
	ld R22,y+
	ld R20,y+
	ret
	.dbsym r ix 22 c
	.dbsym r in_data 20 c
	.dbsym r data 16 c
	.dbend
	.dbfunc e gspiReadByte _gspiReadByte fc
;             ix -> R18
;           data -> R16
	.even
_gspiReadByte::
	.dbline -1
	.dbline 57
; }
; 
; /**
;  *  read a byte from the selected gspi device.
;  */
; unsigned char gspiReadByte(void)
; {
	.dbline 59
;    unsigned char ix;
;    unsigned char data = 0;
	clr R16
	.dbline 63
; 
;    // MSB of output is ready following trailing edge of last write cycle
;    // Therefore, we should read before cycling the clock
;    for (ix = 0; ix < 8; ix++)
	clr R18
	xjmp L15
L12:
	.dbline 64
;    {
	.dbline 65
;       data <<= 1;
	lsl R16
	.dbline 67
; 
;       if (GSPI_MISO_READ != 0)
	sbis 0x19,0
	rjmp L16
X3:
	.dbline 68
;          data |= 0x01;
	ori R16,1
	xjmp L17
L16:
	.dbline 70
;       else
;          data |= 0x00;
L17:
	.dbline 73
; 
;       //wait(1000); //Ali-Add
;       GSPI_SCLK_HIGH;
	sbi 0x1b,2
	.dbline 74
;       NOP(); //Ali-Add
	nop
	.dbline 76
; 	  //wait(500); //Ali-Add
;       GSPI_SCLK_LOW;
	cbi 0x1b,2
	.dbline 77
;    }
L13:
	.dbline 63
	inc R18
L15:
	.dbline 63
	cpi R18,8
	brlo L12
X4:
	.dbline 78
;    return data;
	.dbline -2
L11:
	.dbline 0 ; func end
	ret
	.dbsym r ix 18 c
	.dbsym r data 16 c
	.dbend
	.dbfunc e gspiWriteWord _gspiWriteWord fV
;          lsbin -> R10
;          msbin -> R12
;            lsb -> R10
;            msb -> R12
;           data -> R10,R11
	.even
_gspiWriteWord::
	xcall push_xgset003C
	movw R10,R16
	.dbline -1
	.dbline 85
; }
; 
; /**
;  *  write a 16-bit word to the selected gspi device.
;  */
; void gspiWriteWord(unsigned int data)
; {
	.dbline 86
;    unsigned char msb = (unsigned char) (data >> 8);
	movw R12,R10
	mov R12,R13
	clr R13
	.dbline 87
;    unsigned char lsb = (unsigned char) data;
	.dbline 88
;    unsigned char msbin = gspiWriteByte(msb);
	mov R16,R12
	xcall _gspiWriteByte
	mov R12,R16
	.dbline 89
;    unsigned char lsbin = gspiWriteByte(lsb);
	mov R16,R10
	xcall _gspiWriteByte
	mov R10,R16
	.dbline -2
L18:
	.dbline 0 ; func end
	xjmp pop_xgset003C
	.dbsym r lsbin 10 c
	.dbsym r msbin 12 c
	.dbsym r lsb 10 c
	.dbsym r msb 12 c
	.dbsym r data 10 i
	.dbend
	.dbfunc e gspiReadWord _gspiReadWord fi
;            lsb -> R10
;            msb -> R12
	.even
_gspiReadWord::
	st -y,R10
	st -y,R12
	.dbline -1
	.dbline 96
; }
; 
; /**
;  *  write a 16-bit word to the selected gspi device.
;  */
; unsigned int gspiReadWord(void)
; {
	.dbline 97
;    unsigned char msb = gspiReadByte();
	xcall _gspiReadByte
	mov R12,R16
	.dbline 98
;    unsigned char lsb = gspiReadByte();
	xcall _gspiReadByte
	mov R10,R16
	.dbline 100
; 
;    return lsb | (((unsigned int) msb) << 8);
	mov R2,R12
	clr R3
	mov R3,R2
	clr R2
	clr R17
	or R16,R2
	or R17,R3
	.dbline -2
L19:
	.dbline 0 ; func end
	ld R12,y+
	ld R10,y+
	ret
	.dbsym r lsb 10 c
	.dbsym r msb 12 c
	.dbend
	.dbfunc e gspiWrite _gspiWrite fV
;           data -> y+4
;           addr -> R20,R21
;         device -> R10
	.even
_gspiWrite::
	xcall push_xgset300C
	movw R20,R18
	mov R10,R16
	.dbline -1
	.dbline 112
; }
; 
; /**
;  *  write a 16-bit word to the selected gspi device.
;  *
;  *  Params:
;  *     device - device to be selected
;  *     addr   - address on device
;  *     data   - value to be written
;  */
; void gspiWrite(unsigned char device, unsigned int addr, unsigned int data)
; {
	.dbline 114
;    // clear all control bits out of the command word
;    addr = addr & GSPI_ADDR_MASK;
	andi R21,15
	.dbline 116
; 
;    gspiSelect(device);
	mov R16,R10
	xcall _gspiSelect
	.dbline 119
; 
;    // clock idles low
;    GSPI_SCLK_LOW;
	cbi 0x1b,2
	.dbline 121
; 
;    gspiWriteWord(addr);
	movw R16,R20
	xcall _gspiWriteWord
	.dbline 122
;    gspiWriteWord(data);
	ldd R16,y+4
	ldd R17,y+5
	xcall _gspiWriteWord
	.dbline 125
; 
;    // deselect the device
;    gspiSelect(ALTERA_CS_NONE);
	clr R16
	xcall _gspiSelect
	.dbline -2
L20:
	.dbline 0 ; func end
	xjmp pop_xgset300C
	.dbsym l data 4 i
	.dbsym r addr 20 i
	.dbsym r device 10 c
	.dbend
	.dbfunc e gspiRead _gspiRead fi
;           data -> R10,R11
;           addr -> R20,R21
;         device -> R10
	.even
_gspiRead::
	xcall push_xgset300C
	movw R20,R18
	mov R10,R16
	.dbline -1
	.dbline 144
; }
; 
; /**
;  *  read a 16-bit word from the selected gspi device.
;  *
;  *  Params:
;  *     device - device to be selected
;  *     addr   - address on device
;  *
;  *  Return:
;  *     value read from the specified device and address
;  *
;  *  Comment:
;  *     Gennum datasheet says we must read at least 2 words
;  *     using autoincrement in order to reliably read the LSB.
;  *     So, we read 2 words and discard the second.
;  */
; unsigned int gspiRead(unsigned char device, unsigned int addr)
; {
	.dbline 148
;    unsigned int data;
; 
;    // clear all control bits out of the command word
;    addr = addr & GSPI_ADDR_MASK;
	andi R21,15
	.dbline 150
; 
;    gspiSelect(device);
	mov R16,R10
	xcall _gspiSelect
	.dbline 153
; 
;    // clock idles low
;    GSPI_SCLK_LOW;
	cbi 0x1b,2
	.dbline 155
; 
;    gspiWriteWord(addr | GSPI_READ_FLAG | GSPI_AUTO_FLAG);
	movw R16,R20
	ori R17,144
	xcall _gspiWriteWord
	.dbline 156
;    data = gspiReadWord();
	xcall _gspiReadWord
	movw R10,R16
	.dbline 159
; 
;    // read a second work to work around Gennum bug
;    gspiReadWord();
	xcall _gspiReadWord
	.dbline 162
; 
;    // deselect the device
;    gspiSelect(ALTERA_CS_NONE);
	clr R16
	xcall _gspiSelect
	.dbline 164
; 
;    return data;
	movw R16,R10
	.dbline -2
L21:
	.dbline 0 ; func end
	xjmp pop_xgset300C
	.dbsym r data 10 i
	.dbsym r addr 20 i
	.dbsym r device 10 c
	.dbend
; }
; 
