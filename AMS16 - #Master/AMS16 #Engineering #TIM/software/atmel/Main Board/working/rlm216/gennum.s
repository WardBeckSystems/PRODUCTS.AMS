	.module gennum.c
	.area text(rom, con, rel)
	.dbfile H:\AMS16\software\atmel\MAINBO~1\working\rlm216\gennum.c
	.area data(ram, con, rel)
	.dbfile H:\AMS16\software\atmel\MAINBO~1\working\rlm216\gennum.c
_CD::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS16\software\atmel\MAINBO~1\working\rlm216\gennum.c
	.dbsym e CD _CD c
	.area text(rom, con, rel)
	.dbfile H:\AMS16\software\atmel\MAINBO~1\working\rlm216\gennum.c
	.dbfunc e READ_GS1559_STATUS _READ_GS1559_STATUS fV
	.even
_READ_GS1559_STATUS::
	.dbline -1
	.dbline 80
; #include "common.h"
; 
; unsigned char lock59, sd_hd, sdi_format, rc_byp, smpte, dvb_asi;
; unsigned int gs1531_video_standard;
; unsigned char gs1559_video_standard;
; unsigned char gs1559_interlace_progressive;
; unsigned char gs1559_locked;
; unsigned char CD = NO;
;  
; void READ_GS1560_STATUS(void);
; void PROCESS_SDI_LOCK_STATUS(void);
; void PROCESS_HD_SD_CONTROL(void);
; void READ_GS1559_STATUS(void);
; void PROCESS_SDI_LOCK_STATUS(void);
; void PROCESS_HD_SD_CONTROL(void);
; void GS1531_WRITE(unsigned int address, unsigned int data);
; void GS1559_WRITE(unsigned int address, unsigned int data);
; unsigned char GS1559_READ(unsigned int address);
; unsigned char GS1531_READ(unsigned int address);
; void GS1531_READ_REGISTER(void);
; void GS1559_READ_REGISTER(void);
; void GS1559_WRITE_REGISTER(void);
; 
; #ifdef GS1560
; /******************************************************************/
; void READ_GS1560_STATUS(void)
; {
;  rc_byp = RC_BYP_mask & PINE;		
;  lock60 = lock60_mask & PIND;		
;  smpte =  SMPTE_mask & PING;		
;  sd_hd =  SD_HD_mask & PIND;		
; }
; /******************************************************************/
; void PROCESS_SDI_LOCK_STATUS(void)
; {
;  if ((rc_byp != 0) && (lock60 != 0) && (smpte != 0)){
; 	//PORTA |= LED_Y_mask;	 //the signal is valid yellow is on
; 	//PORTA &= ~LED_R_mask;	 //red is off
; 	ERROR_LED_OFF;
; 	CD = 1;
; 	SD_LED_ON;
; 	if (sd_hd != 0){
; 	 	HD_LED_OFF;
; 		sdi_format = SD_FORMAT;
; 		}
; 	else{
; 	 	HD_LED_ON;
; 		sdi_format = HD_FORMAT;
; 		}
; 	}	 	  	 	   	  	  
;  else{
; 	//PORTA |= LED_R_mask;	 //the signal is not valid red is on
; 	//PORTA &= ~LED_Y_mask;	 //yellow is off
; 	ERROR_LED_ON;
; 	SD_LED_OFF;
; 	HD_LED_OFF;
; 	CD = 0;
; 	sdi_format = NO_LOCK;
; 	}	 
; }
; /******************************************************************/
; void PROCESS_HD_SD_CONTROL(void)
; {
;  //Is it SD(1) or HD(0) from GS1559    
;  if (sd_hd != HD){
; 	PORTC |= BIT0;					//SET ALTERA15 TO SELECT SD
; 	PORTG &= ~BIT20_10_mask;		//10 bit mode
; 	}
;  else{
; 	PORTC &= ~BIT0;					//CLEAR ALTERA15 TO SELECT HD
; 	PORTG |= BIT20_10_mask;	    	//20 bit mode
; 	}	
; }
; /******************************************************************/
; #endif
; 
; #ifdef GS1559
; /******************************************************************/
; void READ_GS1559_STATUS(void)
; {
	.dbline 84
;  //rc_byp = (PINC & BIT3) >> 3;		
;  //lock59 = PINC & BIT0;		
;  //smpte =  (PINC & BIT4) >> 4;
;  smpte = (ALTERA_BUFFER_in[24] & BIT6) >> 6;
	lds R24,_ALTERA_BUFFER_in+24
	andi R24,64
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	sts _smpte,R24
	.dbline 86
;  //sd_hd =  (PINC & BIT1) >> 1;
;  sd_hd = (ALTERA_BUFFER_in[24] & BIT7) >> 7;
	lds R24,_ALTERA_BUFFER_in+24
	andi R24,128
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	sts _sd_hd,R24
	.dbline -2
L1:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e PROCESS_SDI_LOCK_STATUS _PROCESS_SDI_LOCK_STATUS fV
	.even
_PROCESS_SDI_LOCK_STATUS::
	.dbline -1
	.dbline 91
;  //dvb_asi = (PINC & BIT5) >> 5;
; }
; /******************************************************************/
; void PROCESS_SDI_LOCK_STATUS(void)
; {
	.dbline 93
;  //if ((rc_byp != 0) && (lock59 != 0) && (smpte != 0)){
;  if (smpte != NO_LOCK){
	lds R2,_smpte
	tst R2
	breq L5
X0:
	.dbline 93
	.dbline 97
; 	//PORTA |= LED_Y_mask;	 //the signal is valid yellow is on
; 	//PORTA &= ~LED_R_mask;	 //red is off
; 	//ERROR_LED_OFF;
; 	CD = 1;
	ldi R24,1
	sts _CD,R24
	.dbline 99
; 	//SD_LED_ON;
; 	if (sd_hd != 0){
	lds R2,_sd_hd
	tst R2
	breq L7
X1:
	.dbline 99
	.dbline 101
; 	 	//HD_LED_OFF;
; 		sdi_format = SD_FORMAT;
	sts _sdi_format,R24
	.dbline 102
; 		}
	xjmp L6
L7:
	.dbline 103
; 	else{
	.dbline 105
; 	 	//HD_LED_ON;
; 		sdi_format = HD_FORMAT;
	ldi R24,2
	sts _sdi_format,R24
	.dbline 106
; 		}
	.dbline 107
; 	}	 	  	 	   	  	  
	xjmp L6
L5:
	.dbline 108
;  else{
	.dbline 114
; 	//PORTA |= LED_R_mask;	 //the signal is not valid red is on
; 	//PORTA &= ~LED_Y_mask;	 //yellow is off
; 	//ERROR_LED_ON;
; 	//SD_LED_OFF;
; 	//HD_LED_OFF;
; 	CD = 0;
	clr R2
	sts _CD,R2
	.dbline 115
; 	sdi_format = NO_LOCK;
	sts _sdi_format,R2
	.dbline 116
; 	}	 
L6:
	.dbline -2
L4:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e PROCESS_HD_SD_CONTROL _PROCESS_HD_SD_CONTROL fV
	.even
_PROCESS_HD_SD_CONTROL::
	.dbline -1
	.dbline 120
; }
; /******************************************************************/
; void PROCESS_HD_SD_CONTROL(void)
; {
	.dbline 122
;  //Is it SD(1) or HD(0) from GS1559    
;  if (sd_hd != HD){
	lds R2,_sd_hd
	tst R2
	breq L10
X2:
	.dbline 122
	.dbline 125
; 	//PORTC |= BIT0;					//SET ALTERA15 TO SELECT SD
; 	//PORTG &= ~BIT20_10_mask;			//10 bit mode
; 	NOP();
	nop
	.dbline 126
; 	}
	xjmp L11
L10:
	.dbline 127
;  else{
	.dbline 130
; 	//PORTC &= ~BIT0;					//CLEAR ALTERA15 TO SELECT HD
; 	//PORTG |= BIT20_10_mask;	    	//20 bit mode
; 	NOP();
	nop
	.dbline 131
; 	}	
L11:
	.dbline -2
L9:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e GS1559_WRITE _GS1559_WRITE fV
;              i -> R20
;       data_out -> R18,R19
;        address -> R16,R17
	.even
_GS1559_WRITE::
	st -y,R20
	.dbline -1
	.dbline 135
; }
; /*******************************************************************/
; void GS1559_WRITE(unsigned int address, unsigned int data_out)
; {
	.dbline 138
;  unsigned char i;
;  
;  GS1559_CLOCK_LOW;		  	  	    // have clock low
	cbi 0x18,3
	.dbline 140
;  
;  for (i=0;i<16;i++){ 	  			  
	clr R20
	xjmp L16
L13:
	.dbline 140
	.dbline 141
;  	 if ((address & BIT15) == 0)
	sbrc R17,7
	rjmp L17
X3:
	.dbline 142
;   	 	GS1559_DATA_WRITE_LOW;		// send 0 for data
	cbi 0x15,7
	xjmp L18
L17:
	.dbline 144
;      else
;   	 	GS1559_DATA_WRITE_HIGH;		// send 1 for data
	sbi 0x15,7
L18:
	.dbline 146
;   
;   	 address = address << 1;	 	// left shift 1 place
	lsl R16
	rol R17
	.dbline 148
; 
;   	 GS1559_CLOCK_HIGH;
	sbi 0x18,3
	.dbline 149
;   	 GS1559_CLOCK_LOW;
	cbi 0x18,3
	.dbline 150
;  	 }
L14:
	.dbline 140
	inc R20
L16:
	.dbline 140
	cpi R20,16
	brlo L13
X4:
	.dbline 152
;   
;   for (i=0;i<16;i++){ 	  			  
	clr R20
	xjmp L22
L19:
	.dbline 152
	.dbline 153
;  	 if ((data_out & BIT15) == 0)
	sbrc R19,7
	rjmp L23
X5:
	.dbline 154
;   	 	GS1559_DATA_WRITE_LOW;		// send 0 for data
	cbi 0x15,7
	xjmp L24
L23:
	.dbline 156
;      else
;   	 	GS1559_DATA_WRITE_HIGH;		// send 1 for data
	sbi 0x15,7
L24:
	.dbline 158
;   
;   	 data_out = data_out << 1;	 	// left shift 1 place
	lsl R18
	rol R19
	.dbline 160
; 
;   	 GS1559_CLOCK_HIGH;
	sbi 0x18,3
	.dbline 161
;   	 GS1559_CLOCK_LOW;
	cbi 0x18,3
	.dbline 162
;  	 }
L20:
	.dbline 152
	inc R20
L22:
	.dbline 152
	cpi R20,16
	brlo L19
X6:
	.dbline -2
L12:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r i 20 c
	.dbsym r data_out 18 i
	.dbsym r address 16 i
	.dbend
	.dbfunc e GS1559_READ _GS1559_READ fc
;        data_in -> R20
;              i -> R22
;        address -> R16,R17
	.even
_GS1559_READ::
	st -y,R20
	st -y,R22
	.dbline -1
	.dbline 166
; }	 
; /*****************************************************************/
; unsigned char GS1559_READ(unsigned int address)
; {
	.dbline 169
;  unsigned char i,data_in;
; 
;  data_in = 0;			  	 // reset the data register
	clr R20
	.dbline 171
;  
;  address |= BIT15;			 // read bit = 1
	ori R17,128
	.dbline 173
; 
;  GS1559_CLOCK_LOW;		  	  	    // have clock low
	cbi 0x18,3
	.dbline 175
;  
;  for (i=0;i<16;i++){ 	  			  
	clr R22
	xjmp L29
L26:
	.dbline 175
	.dbline 176
;  	 if ((address & BIT15) == 0)
	sbrc R17,7
	rjmp L30
X7:
	.dbline 177
;   	 	GS1559_DATA_WRITE_LOW;		// send 0 for data
	cbi 0x15,7
	xjmp L31
L30:
	.dbline 179
;      else
;   	 	GS1559_DATA_WRITE_HIGH;		// send 1 for data
	sbi 0x15,7
L31:
	.dbline 181
;   
;   	 address = address << 1;	 	// left shift 1 place
	lsl R16
	rol R17
	.dbline 183
; 
;   	 GS1559_CLOCK_HIGH;
	sbi 0x18,3
	.dbline 184
;   	 GS1559_CLOCK_LOW;
	cbi 0x18,3
	.dbline 185
;  	 }
L27:
	.dbline 175
	inc R22
L29:
	.dbline 175
	cpi R22,16
	brlo L26
X8:
	.dbline 187
; 
;  for (i=0;i<16;i++){
	clr R22
	xjmp L35
L32:
	.dbline 187
	.dbline 188
;   	 GS1559_CLOCK_HIGH; 		// CLOCK HIGH
	sbi 0x18,3
	.dbline 190
;   	 
;   	 data_in = data_in << 1;	 // left shift 1 place
	lsl R20
	.dbline 192
;   
;   	 if ((GS1559_DATA_READ) == 0) 
	sbic 0x13,6
	rjmp L36
X9:
	.dbline 193
;   	 	data_in &= ~BIT0;	  	 // read 0 for data
	andi R20,254
	xjmp L37
L36:
	.dbline 195
;   	 else
;   	 	 data_in |= BIT0;	  	 // read 1 for data
	ori R20,1
L37:
	.dbline 197
;  	 
; 	 GS1559_CLOCK_LOW;	 		// CLOCK LOW
	cbi 0x18,3
	.dbline 199
;   
; 	 }
L33:
	.dbline 187
	inc R22
L35:
	.dbline 187
	cpi R22,16
	brlo L32
X10:
	.dbline 201
; 	 
;  return data_in;
	mov R16,R20
	.dbline -2
L25:
	.dbline 0 ; func end
	ld R22,y+
	ld R20,y+
	ret
	.dbsym r data_in 20 c
	.dbsym r i 22 c
	.dbsym r address 16 i
	.dbend
	.dbfunc e GS1559_READ_REGISTER _GS1559_READ_REGISTER fV
;           temp -> R20,R21
	.even
_GS1559_READ_REGISTER::
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 205
; }
; /******************************************************************/
; void GS1559_READ_REGISTER(void)
; {
	.dbline 208
;  unsigned int temp;
;  
;  GS1559_CS_LOW;
	cbi 0x18,4
	.dbline 210
;  
;  temp = GS1559_READ(1);
	ldi R16,1
	ldi R17,0
	xcall _GS1559_READ
	mov R20,R16
	clr R21
	.dbline 212
;  
;  GS1559_CS_HIGH;
	sbi 0x18,4
	.dbline 226
;  
; /* GS1559_CS_LOW;
;  
;  temp = GS1559_READ(0x000C);
;  
;  GS1559_CS_HIGH;
; 
;  GS1559_CS_LOW;
;  
;  temp = GS1559_READ(0x000D);
;  
;  GS1559_CS_HIGH;
; */
;  GS1559_CS_LOW;
	cbi 0x18,4
	.dbline 228
;  
;  temp = GS1559_READ(4);
	ldi R16,4
	ldi R17,0
	xcall _GS1559_READ
	mov R20,R16
	clr R21
	.dbline 229
;  gs1559_video_standard = (temp & (BIT14|BIT13|BIT12|BIT11|BIT10)) >> 10;
	ldi R18,10
	ldi R19,0
	movw R16,R20
	andi R16,0
	andi R17,124
	xcall lsr16
	sts _gs1559_video_standard,R16
	.dbline 230
;  gs1559_interlace_progressive = (temp & BIT9) >> 9;
	ldi R18,9
	ldi R19,0
	movw R16,R20
	andi R16,0
	andi R17,2
	xcall lsr16
	sts _gs1559_interlace_progressive,R16
	.dbline 231
;  gs1559_locked = (temp & BIT8) >> 8;
	movw R24,R20
	andi R24,0
	andi R25,1
	mov R24,R25
	clr R25
	sts _gs1559_locked,R24
	.dbline 233
;  
;  GS1559_CS_HIGH;
	sbi 0x18,4
	.dbline -2
L38:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r temp 20 i
	.dbend
	.dbfunc e GS1559_WRITE_REGISTER _GS1559_WRITE_REGISTER fV
	.even
_GS1559_WRITE_REGISTER::
	.dbline -1
	.dbline 238
;   
; }
; /******************************************************************/
; void GS1559_WRITE_REGISTER(void)
; {
	.dbline 239
;  GS1559_CS_LOW;
	cbi 0x18,4
	.dbline 241
;  
;  GS1559_WRITE(0x001A, 0x0000);
	clr R18
	clr R19
	ldi R16,26
	ldi R17,0
	xcall _GS1559_WRITE
	.dbline 243
;  
;  GS1559_CS_HIGH;
	sbi 0x18,4
	.dbline -2
L39:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e GS1531_WRITE _GS1531_WRITE fV
;              i -> R20
;       data_out -> R18,R19
;        address -> R16,R17
	.even
_GS1531_WRITE::
	st -y,R20
	.dbline -1
	.dbline 251
;  
; }
; /******************************************************************/
; #endif
; #ifdef GS1531
; /*******************************************************************/
; void GS1531_WRITE(unsigned int address, unsigned int data_out)
; {
	.dbline 254
;  unsigned char i;
;  
;  GS1531_CLOCK_LOW;		  	  	    // have clock low
	cbi 0x18,3
	.dbline 256
;  
;  for (i=0;i<16;i++){ 	  			  
	clr R20
	xjmp L44
L41:
	.dbline 256
	.dbline 257
;  	 if ((address & BIT15) == 0)
	sbrc R17,7
	rjmp L45
X11:
	.dbline 258
;   	 	GS1531_DATA_WRITE_LOW;		// send 0 for data
	cbi 0x15,7
	xjmp L46
L45:
	.dbline 260
;      else
;   	 	GS1531_DATA_WRITE_HIGH;		// send 1 for data
	sbi 0x15,7
L46:
	.dbline 262
;   
;   	 address = address << 1;	 	// left shift 1 place
	lsl R16
	rol R17
	.dbline 264
; 
;   	 GS1531_CLOCK_HIGH;
	sbi 0x18,3
	.dbline 265
;   	 GS1531_CLOCK_LOW;
	cbi 0x18,3
	.dbline 266
;  	 }
L42:
	.dbline 256
	inc R20
L44:
	.dbline 256
	cpi R20,16
	brlo L41
X12:
	.dbline 268
;   
;   for (i=0;i<16;i++){ 	  			  
	clr R20
	xjmp L50
L47:
	.dbline 268
	.dbline 269
;  	 if ((data_out & BIT15) == 0)
	sbrc R19,7
	rjmp L51
X13:
	.dbline 270
;   	 	GS1531_DATA_WRITE_LOW;		// send 0 for data
	cbi 0x15,7
	xjmp L52
L51:
	.dbline 272
;      else
;   	 	GS1531_DATA_WRITE_HIGH;		// send 1 for data
	sbi 0x15,7
L52:
	.dbline 274
;   
;   	 data_out = data_out << 1;	 	// left shift 1 place
	lsl R18
	rol R19
	.dbline 276
; 
;   	 GS1531_CLOCK_HIGH;
	sbi 0x18,3
	.dbline 277
;   	 GS1531_CLOCK_LOW;
	cbi 0x18,3
	.dbline 278
;  	 }
L48:
	.dbline 268
	inc R20
L50:
	.dbline 268
	cpi R20,16
	brlo L47
X14:
	.dbline -2
L40:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r i 20 c
	.dbsym r data_out 18 i
	.dbsym r address 16 i
	.dbend
	.dbfunc e GS1531_READ _GS1531_READ fc
;        data_in -> R20
;              i -> R22
;        address -> R16,R17
	.even
_GS1531_READ::
	st -y,R20
	st -y,R22
	.dbline -1
	.dbline 282
; }	 
; /*****************************************************************/
; unsigned char GS1531_READ(unsigned int address)
; {
	.dbline 285
;  unsigned char i,data_in;
; 
;  data_in = 0;			  	 // reset the data register
	clr R20
	.dbline 287
;  
;  address |= BIT15;			 // read bit = 1
	ori R17,128
	.dbline 289
;  
;  GS1531_CLOCK_LOW;		  	  	    // have clock low
	cbi 0x18,3
	.dbline 291
;  
;  for (i=0;i<16;i++){ 	  			  
	clr R22
	xjmp L57
L54:
	.dbline 291
	.dbline 292
;  	 if ((address & BIT15) == 0)
	sbrc R17,7
	rjmp L58
X15:
	.dbline 293
;   	 	GS1531_DATA_WRITE_LOW;		// send 0 for data
	cbi 0x15,7
	xjmp L59
L58:
	.dbline 295
;      else
;   	 	GS1531_DATA_WRITE_HIGH;		// send 1 for data
	sbi 0x15,7
L59:
	.dbline 297
;   
;   	 address = address << 1;	 	// left shift 1 place
	lsl R16
	rol R17
	.dbline 299
; 
;   	 GS1531_CLOCK_HIGH;
	sbi 0x18,3
	.dbline 300
;   	 GS1531_CLOCK_LOW;
	cbi 0x18,3
	.dbline 301
;  	 }
L55:
	.dbline 291
	inc R22
L57:
	.dbline 291
	cpi R22,16
	brlo L54
X16:
	.dbline 303
; 
;  for (i=0;i<16;i++){
	clr R22
	xjmp L63
L60:
	.dbline 303
	.dbline 304
;   	 GS1531_CLOCK_HIGH; 		// CLOCK HIGH
	sbi 0x18,3
	.dbline 306
;   	 
;   	 data_in = data_in << 1;	 // left shift 1 place
	lsl R20
	.dbline 308
;   
;   	 if ((GS1531_DATA_READ) == 0) 
	sbic 0x16,6
	rjmp L64
X17:
	.dbline 309
;   	 	data_in &= ~BIT0;	  	 // read 0 for data
	andi R20,254
	xjmp L65
L64:
	.dbline 311
;   	 else
;   	 	 data_in |= BIT0;	  	 // read 1 for data
	ori R20,1
L65:
	.dbline 313
;  	 
; 	 GS1531_CLOCK_LOW;	 		// CLOCK LOW
	cbi 0x18,3
	.dbline 315
;   
; 	 }
L61:
	.dbline 303
	inc R22
L63:
	.dbline 303
	cpi R22,16
	brlo L60
X18:
	.dbline 317
; 	 
;  return data_in;
	mov R16,R20
	.dbline -2
L53:
	.dbline 0 ; func end
	ld R22,y+
	ld R20,y+
	ret
	.dbsym r data_in 20 c
	.dbsym r i 22 c
	.dbsym r address 16 i
	.dbend
	.dbfunc e GS1531_READ_REGISTER _GS1531_READ_REGISTER fV
	.even
_GS1531_READ_REGISTER::
	.dbline -1
	.dbline 322
; }
; 
; /******************************************************************/
; void GS1531_READ_REGISTER(void)
; {
	.dbline 323
;  GS1531_CS_LOW;
	cbi 0x18,5
	.dbline 325
;  
;  gs1531_video_standard = (GS1531_READ(4) & (BIT14|BIT13|BIT12|BIT11|BIT10)) >> 10;
	ldi R16,4
	ldi R17,0
	xcall _GS1531_READ
	ldi R18,10
	ldi R19,0
	clr R17
	andi R16,0
	andi R17,124
	xcall asr16
	sts _gs1531_video_standard+1,R17
	sts _gs1531_video_standard,R16
	.dbline 327
;  
;  GS1531_CS_HIGH;
	sbi 0x18,5
	.dbline -2
L66:
	.dbline 0 ; func end
	ret
	.dbend
	.area bss(ram, con, rel)
	.dbfile H:\AMS16\software\atmel\MAINBO~1\working\rlm216\gennum.c
_dvb_asi::
	.blkb 1
	.dbsym e dvb_asi _dvb_asi c
_smpte::
	.blkb 1
	.dbsym e smpte _smpte c
_rc_byp::
	.blkb 1
	.dbsym e rc_byp _rc_byp c
_sdi_format::
	.blkb 1
	.dbsym e sdi_format _sdi_format c
_sd_hd::
	.blkb 1
	.dbsym e sd_hd _sd_hd c
_lock59::
	.blkb 1
	.dbsym e lock59 _lock59 c
_gs1559_locked::
	.blkb 1
	.dbsym e gs1559_locked _gs1559_locked c
_gs1559_interlace_progressive::
	.blkb 1
	.dbsym e gs1559_interlace_progressive _gs1559_interlace_progressive c
_gs1559_video_standard::
	.blkb 1
	.dbsym e gs1559_video_standard _gs1559_video_standard c
_gs1531_video_standard::
	.blkb 2
	.dbsym e gs1531_video_standard _gs1531_video_standard i
; }
; 
; #endif
;  
