	.module gs2970a.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\RD\RD23AMS163GSDIUpgrade\Adam\AMS16\software\atmel\MAINBO~1\v600\gs2970a.c
	.dbfunc e gs2970AWrite _gs2970AWrite fV
;           data -> R12,R13
;           addr -> R10,R11
	.even
_gs2970AWrite::
	xcall push_xgset003C
	movw R12,R18
	movw R10,R16
	sbiw R28,2
	.dbline -1
	.dbline 13
; #include "common.h"
; #include "gs2970a.h"
; #include "gspi.h"
; 
; /**
;  *  write a 16-bit word to the gs2970A.
;  *
;  *  Params:
;  *     addr   - address on device
;  *     data   - value to be written
;  */
; void gs2970AWrite(unsigned int addr, unsigned int data)
; {
	.dbline 14
;    gspiWrite(GS2970A_SELECT, addr, data);
	std y+1,R13
	std y+0,R12
	movw R18,R10
	ldi R16,1
	xcall _gspiWrite
	.dbline -2
L1:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgset003C
	.dbsym r data 12 i
	.dbsym r addr 10 i
	.dbend
	.dbfunc e gs2970ARead _gs2970ARead fi
;           addr -> R10,R11
	.even
_gs2970ARead::
	st -y,R10
	st -y,R11
	movw R10,R16
	.dbline -1
	.dbline 27
; }
; 
; /**
;  *  read a 16-bit word from the gs2970A.
;  *
;  *  Params:
;  *     addr   - address on device
;  *
;  *  Return:
;  *     value read from the specified address
;  */
; unsigned int gs2970ARead(unsigned int addr)
; {
	.dbline 28
;    return gspiRead(GS2970A_SELECT, addr);
	movw R18,R10
	ldi R16,1
	xcall _gspiRead
	.dbline -2
L2:
	.dbline 0 ; func end
	ld R11,y+
	ld R10,y+
	ret
	.dbsym r addr 10 i
	.dbend
	.dbfunc e isSdiFormat _isSdiFormat fc
;         regval -> R16,R17
	.even
_isSdiFormat::
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 35
; }
; 
; /**
;  *  check video standard register to see if video is SDI
;  */
; unsigned char isSdiFormat(unsigned int regval)
; {
	.dbline 36
;    return (regval & 0xFF) == 0x66; 
	movw R24,R16
	andi R25,0
	cpi R24,102
	ldi R30,0
	cpc R25,R30
	brne L4
X0:
	ldi R20,1
	ldi R21,0
	xjmp L5
L4:
	clr R20
	clr R21
L5:
	mov R16,R20
	.dbline -2
L3:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r regval 16 i
	.dbend
	.dbfunc e gs2970AReadVidInfo _gs2970AReadVidInfo fV
	.dbstruct 0 5 _VidInfo
	.dbfield 0 cd c
	.dbfield 1 standard c
	.dbfield 2 format c
	.dbfield 3 mValue c
	.dbfield 4 interlaced c
	.dbend
;       standard -> <dead>
;          reg07 -> R12,R13
;        rateSel -> R22
;          reg06 -> R10,R11
;         locked -> R10
;          reg22 -> R14,R15
;           info -> R20,R21
	.even
_gs2970AReadVidInfo::
	xcall push_xgsetF0FC
	movw R20,R16
	.dbline -1
	.dbline 46
; }
; 
; /**
;  *  read the video info into the structure provided.
;  *
;  *  Params:
;  *     info  - structure to store the data
;  */
; void gs2970AReadVidInfo(VidInfo *info)
; {
	.dbline 54
;    unsigned int reg06;  // register 06h: DATA_FORMAT_DS1 - format for stream 1
;    unsigned int reg07;  // register 07h: DATA_FORMAT_DS2 - format for stream 2
;    unsigned int reg22;  // register 22h: RASTER_STRUC_4 - data rate, etc.
;    unsigned char  standard;
;    unsigned char  rateSel;
;    unsigned char  locked;
; 
;    if (info == NULL)
	cpi R20,0
	cpc R20,R21
	brne L7
X1:
	.dbline 55
;       return;
	xjmp L6
L7:
	.dbline 57
;    
;    reg22  =  gs2970ARead(0x22);
	ldi R16,34
	ldi R17,0
	xcall _gs2970ARead
	movw R14,R16
	.dbline 58
;    locked = (reg22 & BIT12 ? 1 : 0);
	sbrs R17,4
	rjmp L9
X2:
	ldi R22,1
	ldi R23,0
	xjmp L10
L9:
	clr R22
	clr R23
L10:
	mov R10,R22
	.dbline 59
;    info->cd = locked;
	movw R30,R20
	std z+0,R10
	.dbline 61
;    
;    if (locked)
	tst R22
	brne X14
	xjmp L11
X14:
X3:
	.dbline 62
;    {
	.dbline 63
;       reg06 = gs2970ARead(0x06);
	ldi R16,6
	ldi R17,0
	xcall _gs2970ARead
	movw R10,R16
	.dbline 64
;       reg07 = gs2970ARead(0x07);
	ldi R16,7
	ldi R17,0
	xcall _gs2970ARead
	movw R12,R16
	.dbline 66
;       
;       rateSel = (reg22 >> 14) & 0x03;
	ldi R18,14
	ldi R19,0
	movw R16,R14
	xcall lsr16
	mov R22,R16
	andi R22,3
	andi R23,0
	.dbline 68
;       
;       if (rateSel == 0)
	tst R22
	brne L13
X4:
	.dbline 69
;          info->standard = LOCK_HD;  
	ldi R24,2
	movw R30,R20
	std z+1,R24
	xjmp L14
L13:
	.dbline 70
;       else if (rateSel == 2)
	cpi R22,2
	brne L15
X5:
	.dbline 71
;          info->standard = LOCK_3GA;  
	ldi R24,3
	movw R30,R20
	std z+1,R24
	xjmp L16
L15:
	.dbline 73
;       else 
;          info->standard = LOCK_SD;  
	ldi R24,1
	movw R30,R20
	std z+1,R24
L16:
L14:
	.dbline 75
; 
;       info->mValue     = (reg22 & BIT13 ? M_1001 : M_1000);
	sbrs R15,5
	rjmp L17
X6:
	ldi R22,1
	ldi R23,0
	xjmp L18
L17:
	clr R22
	clr R23
L18:
	movw R30,R20
	std z+3,R22
	.dbline 76
;       info->interlaced = (reg22 & BIT11 ? INTERLACED : PROGRESSIVE);
	sbrs R15,3
	rjmp L19
X7:
	ldi R22,1
	ldi R23,0
	xjmp L20
L19:
	clr R22
	clr R23
L20:
	movw R30,R20
	std z+4,R22
	.dbline 78
; 
;       info->format = (reg06 >> 8) & 0x3F;
	movw R24,R10
	mov R24,R25
	clr R25
	andi R24,63
	andi R25,0
	std z+2,R24
	.dbline 81
;       
;       // check for 3G level B
;       if ((info->standard == LOCK_3GA) && (reg06 == reg07) &&
	ldd R24,z+1
	cpi R24,3
	breq X15
	xjmp L12
X15:
X8:
	cp R10,R12
	cpc R11,R13
	breq X16
	xjmp L12
X16:
X9:
	movw R16,R10
	xcall _isSdiFormat
	mov R10,R16
	tst R16
	brne X17
	xjmp L12
X17:
X10:
	.dbline 83
;            isSdiFormat(reg06))
;       {
	.dbline 84
;          info->standard = LOCK_3GB;
	ldi R24,4
	movw R30,R20
	std z+1,R24
	.dbline 86
;          // if it is reported as interlaced, mark as progressive
;          if (info->interlaced == INTERLACED)
	ldd R24,z+4
	cpi R24,1
	brne L23
X11:
	.dbline 87
;          {
	.dbline 88
;             info->interlaced = PROGRESSIVE;
	clr R2
	std z+4,R2
	.dbline 89
;          }
L23:
	.dbline 90
;          if (info->format == GEN_1080I60)
	movw R30,R20
	ldd R24,z+2
	cpi R24,10
	brne L25
X12:
	.dbline 91
;             info->format = GEN_1080P60;
	ldi R24,43
	std z+2,R24
	xjmp L12
L25:
	.dbline 92
;          else if (info->format == GEN_1080I50)
	movw R30,R20
	ldd R24,z+2
	cpi R24,12
	brne L12
X13:
	.dbline 93
;             info->format = GEN_1080P50;
	ldi R24,45
	std z+2,R24
	.dbline 94
;       }
	.dbline 96
; 	   
;    }
	xjmp L12
L11:
	.dbline 98
;    else
;    {
	.dbline 99
;       info->standard = LOCK_NONE; 
	clr R2
	movw R30,R20
	std z+1,R2
	.dbline 100
;       info->format = 0;
	std z+2,R2
	.dbline 101
;       info->mValue = 0;
	std z+3,R2
	.dbline 102
;       info->interlaced = 0;    
	std z+4,R2
	.dbline 103
;    }
L12:
	.dbline -2
L6:
	.dbline 0 ; func end
	xjmp pop_xgsetF0FC
	.dbsym l standard 1 c
	.dbsym r reg07 12 i
	.dbsym r rateSel 22 c
	.dbsym r reg06 10 i
	.dbsym r locked 10 c
	.dbsym r reg22 14 i
	.dbsym r info 20 pS[_VidInfo]
	.dbend
	.dbfunc e gs2970AInit _gs2970AInit fV
	.even
_gs2970AInit::
	.dbline -1
	.dbline 110
; }
; 
; /**
;  *  Initialize the GS2970 registers on startup
;  */
; void gs2970AInit(void)
; {  
	.dbline 120
;    /*Adam Rem Start*/
;    // clear ioproc_2 bit 8 to enable conversion of level B to level A
;    // set ioproc_2 bit 10 to inhibit insertion of SMPTE 352M packets
;    //gs2970AWrite(GSR_IOPROC_2, 0x0400); 
;    /*Adam Rem End*/
;    
;    /*Adam Add Start*/
;    // set ioproc_2 bit 8 to disable conversion of level B to Level A
;    // set ioproc_2 bit 10 to inhibit insertion of SMPTE 352M packets (recommended in datasheet to set this bit high unless level B to level A conversion is enabled)
;    gs2970AWrite(GSR_IOPROC_2, 0x0500);
	ldi R18,1280
	ldi R19,5
	ldi R16,1
	ldi R17,0
	xcall _gs2970AWrite
	.dbline 124
;    /*Adam Add End*/
;    
;    // output RATE_DET[1:0] on STAT[5:4] and LOCKED on STAT[3] 
;    gs2970AWrite(GSR_IOCONFIG_2, (RATE_DET_1 << 10) | (RATE_DET_0 << 5) | PLL_LOCKED);
	ldi R18,12643
	ldi R19,49
	ldi R16,9
	ldi R17,0
	xcall _gs2970AWrite
	.dbline 126
;    
;    gs2970AWrite(GSR_RATE_SEL, 0x0004);
	ldi R18,4
	ldi R19,0
	ldi R16,36
	ldi R17,0
	xcall _gs2970AWrite
	.dbline 129
;    
;    // drive dout[19:0] and PCLK only 4mA
;    gs2970AWrite(GSR_IO_DRIVE_STRENGTH, 0x0008);
	ldi R18,8
	ldi R19,0
	ldi R16,109
	ldi R17,0
	xcall _gs2970AWrite
	.dbline -2
L29:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e gs2970ASetPayloadID _gs2970ASetPayloadID fV
;      frameRate -> R20,R21
;           info -> R22,R23
	.even
_gs2970ASetPayloadID::
	xcall push_xgsetF000
	movw R22,R16
	.dbline -1
	.dbline 136
; }
; 
; /**
;  * Set the 352m payload identifier
;  */
; void gs2970ASetPayloadID(VidInfo *info)
; {
	.dbline 137
;    unsigned int frameRate = SMPTE352_50;
	ldi R20,2304
	ldi R21,9
	.dbline 139
; 
;    if (info->standard == LOCK_3GA)
	movw R30,R22
	ldd R24,z+1
	cpi R24,3
	brne L31
X18:
	.dbline 140
;    {
	.dbline 141
;       if (info->format == GEN_1080P60) 
	ldd R24,z+2
	cpi R24,43
	brne L33
X19:
	.dbline 142
;          frameRate = (info->mValue == M_1001 ? SMPTE352_5994 : SMPTE352_60);
	ldd R24,z+3
	cpi R24,1
	brne L35
X20:
	ldi R22,2560
	ldi R23,10
	xjmp L36
L35:
	ldi R22,2816
	ldi R23,11
L36:
	movw R20,R22
L33:
	.dbline 143
; 	  gs2970AWrite(GSR_352M_INS_21, SMPTE352_BYTE2_A | SMPTE352_BYTE1_A | frameRate);
	movw R18,R20
	ori R18,137
	ori R19,192
	ldi R16,29
	ldi R17,0
	xcall _gs2970AWrite
	.dbline 144
; 	  gs2970AWrite(GSR_352M_INS_43, SMPTE352_BYTE4_A | SMPTE352_BYTE3_A);
	ldi R18,256
	ldi R19,1
	ldi R16,30
	ldi R17,0
	xcall _gs2970AWrite
	.dbline 145
;       gs2970AWrite(GSR_IOPROC_2, 0x0080);
	ldi R18,128
	ldi R19,0
	ldi R16,1
	ldi R17,0
	xcall _gs2970AWrite
	.dbline 146
;    }
	xjmp L32
L31:
	.dbline 148
;    else
;    {
	.dbline 151
;       // Gennum default value for this register
;       //gs2970AWrite(GSR_IOPROC_2, 0x0100); //Adam Rem
; 	  gs2970AWrite(GSR_IOPROC_2, 0x0500);
	ldi R18,1280
	ldi R19,5
	ldi R16,1
	ldi R17,0
	xcall _gs2970AWrite
	.dbline 152
;    }
L32:
	.dbline -2
L30:
	.dbline 0 ; func end
	xjmp pop_xgsetF000
	.dbsym r frameRate 20 i
	.dbsym r info 22 pS[_VidInfo]
	.dbend
; }
