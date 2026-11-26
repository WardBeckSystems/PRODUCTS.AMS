	.module altera.c
	.area text(rom, con, rel)
	.dbfile altera.c
	.area data(ram, con, rel)
	.dbfile altera.c
_pALTERA13::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile altera.c
	.dbfile H:\AMS16\software\ams16-9\altera.c
	.dbsym e pALTERA13 _pALTERA13 c
	.area text(rom, con, rel)
	.dbfile H:\AMS16\software\ams16-9\altera.c
	.dbfunc e ALTERA_RESET _ALTERA_RESET fV
;          delay -> R16,R17
	.even
_ALTERA_RESET::
	.dbline -1
	.dbline 23
; #include "common.h"
; #include "altera.h"
; 
; unsigned char read_data(void);//read byte from altera , used by altera read
; unsigned char read_data1(void);//read byte from altera , used by altera read
; unsigned char read_data2(void);//read byte from altera , used by altera read
; void write_data(unsigned char data_out);
; void ALTERA_RESET(unsigned int delay);
; void ALTERA_read_write(void);
; unsigned char ALTERA_read_write_data(unsigned char data_out);
; 
; unsigned char ALTERA_BUFFER_out[ALTERA_BUFFER], ALTERA_BUFFER_in[ALTERA_BUFFER];
; //unsigned int error_checker = 0;
; //unsigned char error0 = 1;
; unsigned char ALTERA1, ALTERA2, ALTERA3, ALTERA4, ALTERA5, ALTERA6;
; unsigned char ALTERA7, ALTERA8, ALTERA9, ALTERA10, ALTERA11, ALTERA12;
; unsigned char ALTERA13, ALTERA14, ALTERA15, ALTERA16, ALTERA17, ALTERA18, ALTERA19;
; 
; unsigned char pALTERA13 = 0x00;
; 
; /**************************************************************/
; void ALTERA_RESET(unsigned int delay)
; {
	.dbline 25
;  
;  (ALTERA_RESET_PORT) |= (altera_reset);	   	 // altera in reset
	lds R24,101
	ori R24,4
	sts 101,R24
	xjmp L3
L2:
	.dbline 27
;  
;  while (delay != 0){
	.dbline 28
;   WDR();
	wdr
	.dbline 29
;   delay--;
	subi R16,1
	sbci R17,0
	.dbline 30
;   }
L3:
	.dbline 27
	cpi R16,0
	cpc R16,R17
	brne L2
X0:
	.dbline 32
;  
;   (ALTERA_RESET_PORT) &= ~(altera_reset);	// altera out of reset
	lds R24,101
	andi R24,251
	sts 101,R24
	.dbline -2
L1:
	.dbline 0 ; func end
	ret
	.dbsym r delay 16 i
	.dbend
	.dbfunc e write_data _write_data fV
;              i -> R20
;       data_out -> R16
	.even
_write_data::
	st -y,R20
	.dbline -1
	.dbline 38
; }
; 
; /*****************************************************************/
; // call this routine to write data  
; void write_data(unsigned char data_out)
; {
	.dbline 41
;  unsigned char i;
;  
;  ALTERA_CLOCK_LOW;		  	  	  // have clock low
	cbi 0x1b,2
	.dbline 43
;  
;  for (i=0;i<BIT_COUNTER;i++) 	  			  //BIT COUNTER = 8
	clr R20
	xjmp L9
L6:
	.dbline 44
;  {
	.dbline 45
;   if ((data_out & BIT7) == 0)
	sbrc R16,7
	rjmp L10
X1:
	.dbline 46
;   	 ALTERA_DATA_WRITE_LOW;		   	      // send 0 for data
	cbi 0x1b,7
	xjmp L11
L10:
	.dbline 48
;   else
;   	 ALTERA_DATA_WRITE_HIGH;			  // send 1 for data
	sbi 0x1b,7
L11:
	.dbline 50
;   
;   data_out = data_out << 1;	 	  // left shift 1 place
	lsl R16
	.dbline 52
; 
;   ALTERA_CLOCK_HIGH;
	sbi 0x1b,2
	.dbline 53
;   ALTERA_CLOCK_LOW;
	cbi 0x1b,2
	.dbline 54
;  }
L7:
	.dbline 43
	inc R20
L9:
	.dbline 43
	cpi R20,8
	brlo L6
X2:
	.dbline -2
L5:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r i 20 c
	.dbsym r data_out 16 c
	.dbend
	.dbfunc e read_data _read_data fc
;              i -> R18
;        data_in -> R16
	.even
_read_data::
	.dbline -1
	.dbline 59
; }
; /*****************************************************************/
; // call this routine to read data  
; unsigned char read_data(void)
; {
	.dbline 62
;  unsigned char i,data_in;
; 
;  ALTERA_CLOCK_LOW;		  	 // have clock low
	cbi 0x1b,2
	.dbline 63
;  data_in = 0;			  	 // reset the data register
	clr R16
	.dbline 65
;  
;  for (i=0;i<BIT_COUNTER;i++) 			 // BIT_COUNTER = 8 
	clr R18
	xjmp L16
L13:
	.dbline 66
;  {
	.dbline 67
;   ALTERA_CLOCK_HIGH; 		// CLOCK HIGH
	sbi 0x1b,2
	.dbline 68
;   ALTERA_CLOCK_LOW;	 		// CLOCK LOW
	cbi 0x1b,2
	.dbline 70
;   
;   data_in = data_in << 1;	 // left shift 1 place
	lsl R16
	.dbline 72
;   
;   if ((DATA_READ) == 0) 
	sbic 0x19,6
	rjmp L17
X3:
	.dbline 73
;   	 data_in &= ~BIT0;	  	 // read 0 for data
	andi R16,254
	xjmp L18
L17:
	.dbline 75
;   else
;   	 data_in |= BIT0;	  	 // read 1 for data
	ori R16,1
L18:
	.dbline 76
;  }
L14:
	.dbline 65
	inc R18
L16:
	.dbline 65
	cpi R18,8
	brlo L13
X4:
	.dbline 77
;  return data_in;
	.dbline -2
L12:
	.dbline 0 ; func end
	ret
	.dbsym r i 18 c
	.dbsym r data_in 16 c
	.dbend
	.dbfunc e read_data1 _read_data1 fc
;              i -> R18
;        data_in -> R16
	.even
_read_data1::
	.dbline -1
	.dbline 82
; }
; /*****************************************************************/
; // call this routine to read data  
; unsigned char read_data1(void)
; {
	.dbline 85
;  unsigned char i,data_in;
; 
;  ALTERA_CLOCK_LOW;		  	 // have clock low
	cbi 0x1b,2
	.dbline 86
;  data_in = 0;			  	 // reset the data register
	clr R16
	.dbline 88
;  
;  for (i=0;i<BIT_COUNTER;i++) 			 // BIT_COUNTER = 8 
	clr R18
	xjmp L23
L20:
	.dbline 89
;  {
	.dbline 90
;   ALTERA_CLOCK_HIGH; 		// CLOCK HIGH
	sbi 0x1b,2
	.dbline 91
;   ALTERA_CLOCK_LOW;	 		// CLOCK LOW
	cbi 0x1b,2
	.dbline 93
;   
;   data_in = data_in << 1;	 // left shift 1 place
	lsl R16
	.dbline 95
;   
;   if ((DATA_READ1) == 0) 
	sbic 0x19,4
	rjmp L24
X5:
	.dbline 96
;   	 data_in &= ~BIT0;	  	 // read 0 for data
	andi R16,254
	xjmp L25
L24:
	.dbline 98
;   else
;   	 data_in |= BIT0;	  	 // read 1 for data
	ori R16,1
L25:
	.dbline 99
;  }
L21:
	.dbline 88
	inc R18
L23:
	.dbline 88
	cpi R18,8
	brlo L20
X6:
	.dbline 100
;  return data_in;
	.dbline -2
L19:
	.dbline 0 ; func end
	ret
	.dbsym r i 18 c
	.dbsym r data_in 16 c
	.dbend
	.dbfunc e read_data2 _read_data2 fc
;              i -> R18
;        data_in -> R16
	.even
_read_data2::
	.dbline -1
	.dbline 105
; }
; /*****************************************************************/
; // call this routine to read data  
; unsigned char read_data2(void)
; {
	.dbline 108
;  unsigned char i,data_in;
; 
;  ALTERA_CLOCK_LOW;		  	 // have clock low
	cbi 0x1b,2
	.dbline 109
;  data_in = 0;			  	 // reset the data register
	clr R16
	.dbline 111
;  
;  for (i=0;i<BIT_COUNTER;i++) 			 // BIT_COUNTER = 8 
	clr R18
	xjmp L30
L27:
	.dbline 112
;  {
	.dbline 113
;   ALTERA_CLOCK_HIGH; 		// CLOCK HIGH
	sbi 0x1b,2
	.dbline 114
;   ALTERA_CLOCK_LOW;	 		// CLOCK LOW
	cbi 0x1b,2
	.dbline 116
;   
;   data_in = data_in << 1;	 // left shift 1 place
	lsl R16
	.dbline 118
;   
;   if ((DATA_READ2) == 0) 
	sbic 0x19,3
	rjmp L31
X7:
	.dbline 119
;   	 data_in &= ~BIT0;	  	 // read 0 for data
	andi R16,254
	xjmp L32
L31:
	.dbline 121
;   else
;   	 data_in |= BIT0;	  	 // read 1 for data
	ori R16,1
L32:
	.dbline 122
;  }
L28:
	.dbline 111
	inc R18
L30:
	.dbline 111
	cpi R18,8
	brlo L27
X8:
	.dbline 123
;  return data_in;
	.dbline -2
L26:
	.dbline 0 ; func end
	ret
	.dbsym r i 18 c
	.dbsym r data_in 16 c
	.dbend
	.dbfunc e ALTERA_read_write _ALTERA_read_write fV
;          index -> R20
	.even
_ALTERA_read_write::
	st -y,R20
	.dbline -1
	.dbline 130
; }
; /*****************************************************************/
; // This is a multi byte write routine to the ALTERA that also reads
; // data at the same time from the ALTERA.
; 
; void ALTERA_read_write(void)
; {
	.dbline 131
;  unsigned char index = 0;
	clr R20
	xjmp L35
L34:
	.dbline 138
;  
;  //ALTERA_CLOCK_HIGH;		  	  	  // have clock high
;  //ALTERA_FSYNCH_LOW;
;  //ALTERA_CLOCK_LOW;		  	  	  // have clock high
;  //ALTERA_CLOCK_HIGH;		  	  	  // have clock high
;  
;  while (index < ALTERA_BUFFER){
	.dbline 139
;  	   ALTERA_BUFFER_in[index] = ALTERA_read_write_data(ALTERA_BUFFER_out[index]);
	ldi R24,<_ALTERA_BUFFER_out
	ldi R25,>_ALTERA_BUFFER_out
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	ldd R16,z+0
	xcall _ALTERA_read_write_data
	ldi R24,<_ALTERA_BUFFER_in
	ldi R25,>_ALTERA_BUFFER_in
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R16
	.dbline 140
;  	   index++;
	inc R20
	.dbline 141
; 	   }
L35:
	.dbline 138
	cpi R20,80
	brlo L34
X9:
	.dbline 143
; 
;  ALTERA_FSYNCH_HIGH;
	sbi 0x1b,0
	.dbline 144
;  index = 0;
	clr R20
	.dbline 145
;  ALTERA_FSYNCH_LOW;
	cbi 0x1b,0
	xjmp L38
L37:
	.dbline 147
; 
;  while (index < ALTERA_BUFFER){
	.dbline 148
;  	   ALTERA_BUFFER_in[index] = ALTERA_read_write_data(ALTERA_BUFFER_out[index]);
	ldi R24,<_ALTERA_BUFFER_out
	ldi R25,>_ALTERA_BUFFER_out
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	ldd R16,z+0
	xcall _ALTERA_read_write_data
	ldi R24,<_ALTERA_BUFFER_in
	ldi R25,>_ALTERA_BUFFER_in
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R16
	.dbline 149
;  	   index++;
	inc R20
	.dbline 150
; 	   }
L38:
	.dbline 147
	cpi R20,80
	brlo L37
X10:
	.dbline -2
L33:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r index 20 c
	.dbend
	.dbfunc e ALTERA_read _ALTERA_read fV
	.even
_ALTERA_read::
	st -y,R10
	.dbline -1
	.dbline 179
;  
;  //ALTERA_FSYNCH_HIGH;
;  
; }
; /******************************************************************/
;  // call this routine to reads the ALTERA data
;  // 18 BYTES of data
;  // ALTERA 1-6 are for the first group of audio
;  
;  // ALTERA 1-4 are audio sample counts
;  // ALTERA 5 
;  // ALTERA 6 is alignment check
;  
;  // ALTERA 7-12 are for the second group of audio
;  
;  // ALTERA 7-10 are audio sample counts
;  // ALTERA 11 
;  // ALTERA 12 is alignment check
;  
;  // ALTERA 13-18 aux
;  
;  // ALTERA 13 is the DIP SWITCH settings
;  // ALTERA 14-16 
;  // ALTERA 17 
;  // ALTERA 18 is alignment check
;  
;  
; void ALTERA_read(void)
; {
	.dbline 182
; #ifdef ALTERA1_read
;  
;  STROBE_READ_LOW;
	cbi 0x1b,1
	.dbline 183
;  STROBE_READ_HIGH;
	sbi 0x1b,1
	.dbline 184
;  STROBE_READ_LOW;
	cbi 0x1b,1
	.dbline 186
;  
;  ALTERA1 = read_data();
	xcall _read_data
	sts _ALTERA1,R16
	.dbline 187
;  ALTERA2 = read_data();
	xcall _read_data
	sts _ALTERA2,R16
	.dbline 188
;  ALTERA3 = read_data();
	xcall _read_data
	mov R10,R16
	sts _ALTERA3,R10
	.dbline 189
;  ALTERA4 = read_data();
	xcall _read_data
	mov R10,R16
	sts _ALTERA4,R10
	.dbline 190
;  ALTERA5 = read_data();
	xcall _read_data
	mov R10,R16
	sts _ALTERA5,R10
	.dbline 191
;  ALTERA6 = read_data();
	xcall _read_data
	mov R10,R16
	sts _ALTERA6,R10
	.dbline 196
;  
; #endif
; #ifdef ALTERA2_read
;  
;  STROBE_READ_LOW;
	cbi 0x1b,1
	.dbline 197
;  STROBE_READ_HIGH;
	sbi 0x1b,1
	.dbline 198
;  STROBE_READ_LOW;
	cbi 0x1b,1
	.dbline 200
;  
;  ALTERA7 = read_data1();
	xcall _read_data1
	mov R10,R16
	sts _ALTERA7,R10
	.dbline 201
;  ALTERA8 = read_data1();
	xcall _read_data1
	mov R10,R16
	sts _ALTERA8,R10
	.dbline 202
;  ALTERA9 = read_data1();
	xcall _read_data1
	mov R10,R16
	sts _ALTERA9,R10
	.dbline 203
;  ALTERA10 = read_data1();
	xcall _read_data1
	mov R10,R16
	sts _ALTERA10,R10
	.dbline 204
;  ALTERA11 = read_data1();
	xcall _read_data1
	mov R10,R16
	sts _ALTERA11,R10
	.dbline 205
;  ALTERA12 = read_data1();
	xcall _read_data1
	mov R10,R16
	sts _ALTERA12,R10
	.dbline 209
; #endif
; #ifdef ALTERA3_read
;  
;  STROBE_READ_LOW;
	cbi 0x1b,1
	.dbline 210
;  STROBE_READ_HIGH;
	sbi 0x1b,1
	.dbline 211
;  STROBE_READ_LOW;
	cbi 0x1b,1
	.dbline 213
;  
;  ALTERA13 = read_data2();
	xcall _read_data2
	mov R10,R16
	sts _ALTERA13,R10
	.dbline 214
;  ALTERA14 = read_data2();
	xcall _read_data2
	mov R10,R16
	sts _ALTERA14,R10
	.dbline 215
;  ALTERA15 = read_data2();
	xcall _read_data2
	mov R10,R16
	sts _ALTERA15,R10
	.dbline 216
;  ALTERA16 = read_data2();
	xcall _read_data2
	mov R10,R16
	sts _ALTERA16,R10
	.dbline 217
;  ALTERA17 = read_data2();
	xcall _read_data2
	mov R10,R16
	sts _ALTERA17,R10
	.dbline 218
;  ALTERA18 = read_data2();
	xcall _read_data2
	mov R10,R16
	sts _ALTERA18,R10
	.dbline 219
;  ALTERA19 = read_data2();
	xcall _read_data2
	mov R10,R16
	sts _ALTERA19,R10
	.dbline -2
L40:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbend
	.dbfunc e ALTERA_read_write_data _ALTERA_read_write_data fc
;              i -> R22
;        data_in -> R20
;       data_out -> R16
	.even
_ALTERA_read_write_data::
	st -y,R20
	st -y,R22
	.dbline -1
	.dbline 230
; #endif
;  
; }
; /*****************************************************************/
; // Call this routine to write data to the ALTERA one bit at a time.
; // The number of bit shifted in are limited by constant BIT_COUNTER.
; // MSB is shifted out first.
; // e.g. write_data(DIP_SWITCHES);
;  
; unsigned char ALTERA_read_write_data(unsigned char data_out)
; {
	.dbline 231
;  unsigned char i, data_in = 0;
	clr R20
	.dbline 234
;  
;  //ALTERA_FSYNCH_HIGH;
;  ALTERA_CLOCK_LOW;		  	  	  // have clock low
	cbi 0x1b,2
	.dbline 236
;   
;  for (i = 0; i < BIT_COUNTER; i++) 	  //BIT COUNTER = 8
	clr R22
	xjmp L45
L42:
	.dbline 237
;  {
	.dbline 238
;   if ((data_out & BIT7) == 0)
	sbrc R16,7
	rjmp L46
X11:
	.dbline 239
;   	 ALTERA_WRITE_LOW;		   	  // send 0 for data
	cbi 0x1b,7
	xjmp L47
L46:
	.dbline 241
;   else
;   	 ALTERA_WRITE_HIGH;			  // send 1 for data
	sbi 0x1b,7
L47:
	.dbline 243
;   
;   data_out = data_out << 1;	 	  // left shift 1 place
	lsl R16
	.dbline 245
;   
;   ALTERA_CLOCK_HIGH;
	sbi 0x1b,2
	.dbline 248
;   //ALTERA_FSYNCH_LOW;
;    
;   data_in = data_in << 1;	 	  // left shift 1 place
	lsl R20
	.dbline 250
;   
;   if ((ALTERA_DATA_READ) != 0)
	sbis 0x19,5
	rjmp L48
X12:
	.dbline 251
;   	 data_in |= BIT0;  	 		  // received 1 for data
	ori R20,1
	xjmp L49
L48:
	.dbline 253
;   else
;   	 data_in &= ~BIT0;			  // received 0 for data
	andi R20,254
L49:
	.dbline 255
;   
;   ALTERA_CLOCK_LOW;
	cbi 0x1b,2
	.dbline 258
;   
;   
;    }
L43:
	.dbline 236
	inc R22
L45:
	.dbline 236
	cpi R22,8
	brlo L42
X13:
	.dbline 260
; 
;  return data_in;
	mov R16,R20
	.dbline -2
L41:
	.dbline 0 ; func end
	ld R22,y+
	ld R20,y+
	ret
	.dbsym r i 22 c
	.dbsym r data_in 20 c
	.dbsym r data_out 16 c
	.dbend
	.area bss(ram, con, rel)
	.dbfile H:\AMS16\software\ams16-9\altera.c
_ALTERA19::
	.blkb 1
	.dbsym e ALTERA19 _ALTERA19 c
_ALTERA18::
	.blkb 1
	.dbsym e ALTERA18 _ALTERA18 c
_ALTERA17::
	.blkb 1
	.dbsym e ALTERA17 _ALTERA17 c
_ALTERA16::
	.blkb 1
	.dbsym e ALTERA16 _ALTERA16 c
_ALTERA15::
	.blkb 1
	.dbsym e ALTERA15 _ALTERA15 c
_ALTERA14::
	.blkb 1
	.dbsym e ALTERA14 _ALTERA14 c
_ALTERA13::
	.blkb 1
	.dbsym e ALTERA13 _ALTERA13 c
_ALTERA12::
	.blkb 1
	.dbsym e ALTERA12 _ALTERA12 c
_ALTERA11::
	.blkb 1
	.dbsym e ALTERA11 _ALTERA11 c
_ALTERA10::
	.blkb 1
	.dbsym e ALTERA10 _ALTERA10 c
_ALTERA9::
	.blkb 1
	.dbsym e ALTERA9 _ALTERA9 c
_ALTERA8::
	.blkb 1
	.dbsym e ALTERA8 _ALTERA8 c
_ALTERA7::
	.blkb 1
	.dbsym e ALTERA7 _ALTERA7 c
_ALTERA6::
	.blkb 1
	.dbsym e ALTERA6 _ALTERA6 c
_ALTERA5::
	.blkb 1
	.dbsym e ALTERA5 _ALTERA5 c
_ALTERA4::
	.blkb 1
	.dbsym e ALTERA4 _ALTERA4 c
_ALTERA3::
	.blkb 1
	.dbsym e ALTERA3 _ALTERA3 c
_ALTERA2::
	.blkb 1
	.dbsym e ALTERA2 _ALTERA2 c
_ALTERA1::
	.blkb 1
	.dbsym e ALTERA1 _ALTERA1 c
_ALTERA_BUFFER_in::
	.blkb 80
	.dbsym e ALTERA_BUFFER_in _ALTERA_BUFFER_in A[80:80]c
_ALTERA_BUFFER_out::
	.blkb 80
	.dbsym e ALTERA_BUFFER_out _ALTERA_BUFFER_out A[80:80]c
; }
; 
