	.module gennum.c
	.area text(rom, con, rel)
	.dbfile H:\AMS16\software\atmel\v100w\gennum.c
	.area data(ram, con, rel)
	.dbfile H:\AMS16\software\atmel\v100w\gennum.c
_CD::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS16\software\atmel\v100w\gennum.c
	.dbsym e CD _CD c
	.area text(rom, con, rel)
	.dbfile H:\AMS16\software\atmel\v100w\gennum.c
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
	.dbline 81
;  rc_byp = (PINC & BIT3) >> 3;		
	in R24,0x13
	andi R24,8
	lsr R24
	lsr R24
	lsr R24
	sts _rc_byp,R24
	.dbline 82
;  lock59 = PINC & BIT0;		
	in R24,0x13
	andi R24,1
	sts _lock59,R24
	.dbline 83
;  smpte =  (PINC & BIT4) >> 4;		
	in R24,0x13
	andi R24,16
	swap R24
	andi R24,#0x0F
	sts _smpte,R24
	.dbline 84
;  sd_hd =  (PINC & BIT1) >> 1;	
	in R24,0x13
	andi R24,2
	lsr R24
	sts _sd_hd,R24
	.dbline 85
;  dvb_asi = (PINC & BIT5) >> 5;
	in R24,0x13
	andi R24,32
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	sts _dvb_asi,R24
	.dbline -2
L1:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e PROCESS_SDI_LOCK_STATUS _PROCESS_SDI_LOCK_STATUS fV
	.even
_PROCESS_SDI_LOCK_STATUS::
	.dbline -1
	.dbline 89
; }
; /******************************************************************/
; void PROCESS_SDI_LOCK_STATUS(void)
; {
	.dbline 90
;  if ((rc_byp != 0) && (lock59 != 0) && (smpte != 0)){
	lds R2,_rc_byp
	tst R2
	breq L3
X0:
	lds R2,_lock59
	tst R2
	breq L3
X1:
	lds R2,_smpte
	tst R2
	breq L3
X2:
	.dbline 90
	.dbline 95
;  //if (lock59 != NO_LOCK){
; 	//PORTA |= LED_Y_mask;	 //the signal is valid yellow is on
; 	//PORTA &= ~LED_R_mask;	 //red is off
; 	//ERROR_LED_OFF;
; 	CD = 1;
	ldi R24,1
	sts _CD,R24
	.dbline 97
; 	//SD_LED_ON;
; 	if (sd_hd != 0){
	lds R2,_sd_hd
	tst R2
	breq L5
X3:
	.dbline 97
	.dbline 99
; 	 	//HD_LED_OFF;
; 		sdi_format = SD_FORMAT;
	sts _sdi_format,R24
	.dbline 100
; 		}
	xjmp L4
L5:
	.dbline 101
; 	else{
	.dbline 103
; 	 	//HD_LED_ON;
; 		sdi_format = HD_FORMAT;
	ldi R24,2
	sts _sdi_format,R24
	.dbline 104
; 		}
	.dbline 105
; 	}	 	  	 	   	  	  
	xjmp L4
L3:
	.dbline 106
;  else{
	.dbline 112
; 	//PORTA |= LED_R_mask;	 //the signal is not valid red is on
; 	//PORTA &= ~LED_Y_mask;	 //yellow is off
; 	//ERROR_LED_ON;
; 	//SD_LED_OFF;
; 	//HD_LED_OFF;
; 	CD = 0;
	clr R2
	sts _CD,R2
	.dbline 113
; 	sdi_format = NO_LOCK;
	sts _sdi_format,R2
	.dbline 114
; 	}	 
L4:
	.dbline -2
L2:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e PROCESS_HD_SD_CONTROL _PROCESS_HD_SD_CONTROL fV
	.even
_PROCESS_HD_SD_CONTROL::
	.dbline -1
	.dbline 118
; }
; /******************************************************************/
; void PROCESS_HD_SD_CONTROL(void)
; {
	.dbline 120
;  //Is it SD(1) or HD(0) from GS1559    
;  if (sd_hd != HD){
	lds R2,_sd_hd
	tst R2
	breq L8
X4:
	.dbline 120
	.dbline 123
; 	//PORTC |= BIT0;					//SET ALTERA15 TO SELECT SD
; 	//PORTG &= ~BIT20_10_mask;			//10 bit mode
; 	NOP();
	nop
	.dbline 124
; 	}
	xjmp L9
L8:
	.dbline 125
;  else{
	.dbline 128
; 	//PORTC &= ~BIT0;					//CLEAR ALTERA15 TO SELECT HD
; 	//PORTG |= BIT20_10_mask;	    	//20 bit mode
; 	NOP();
	nop
	.dbline 129
; 	}	
L9:
	.dbline -2
L7:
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
	st -y,R21
	.dbline -1
	.dbline 133
; }
; /*******************************************************************/
; void GS1559_WRITE(unsigned int address, unsigned int data_out)
; {
	.dbline 136
;  unsigned char i;
;  
;  GS1559_CLOCK_LOW;		  	  	    // have clock low
	cbi 0x18,3
	.dbline 138
;  
;  for (i=0;i<16;i++){ 	  			  
	clr R20
	xjmp L14
L11:
	.dbline 138
	.dbline 139
;  	 if ((address & BIT15) == 0)
	sbrc R17,7
	rjmp L15
X5:
	.dbline 140
;   	 	GS1559_DATA_WRITE_LOW;		// send 0 for data
	cbi 0x15,7
	xjmp L16
L15:
	.dbline 142
;      else
;   	 	GS1559_DATA_WRITE_HIGH;		// send 1 for data
	sbi 0x15,7
L16:
	.dbline 144
;   
;   	 address = address << 1;	 	// left shift 1 place
	lsl R16
	rol R17
	.dbline 146
; 
;   	 GS1559_CLOCK_HIGH;
	sbi 0x18,3
	.dbline 147
;   	 GS1559_CLOCK_LOW;
	cbi 0x18,3
	.dbline 148
;  	 }
L12:
	.dbline 138
	inc R20
L14:
	.dbline 138
	cpi R20,16
	brlo L11
X6:
	.dbline 150
;   
;   for (i=0;i<16;i++){ 	  			  
	clr R20
	xjmp L20
L17:
	.dbline 150
	.dbline 151
;  	 if ((data_out & BIT15) == 0)
	sbrc R19,7
	rjmp L21
X7:
	.dbline 152
;   	 	GS1559_DATA_WRITE_LOW;		// send 0 for data
	cbi 0x15,7
	xjmp L22
L21:
	.dbline 154
;      else
;   	 	GS1559_DATA_WRITE_HIGH;		// send 1 for data
	sbi 0x15,7
L22:
	.dbline 156
;   
;   	 data_out = data_out << 1;	 	// left shift 1 place
	lsl R18
	rol R19
	.dbline 158
; 
;   	 GS1559_CLOCK_HIGH;
	sbi 0x18,3
	.dbline 159
;   	 GS1559_CLOCK_LOW;
	cbi 0x18,3
	.dbline 160
;  	 }
L18:
	.dbline 150
	inc R20
L20:
	.dbline 150
	cpi R20,16
	brlo L17
X8:
	.dbline -2
L10:
	.dbline 0 ; func end
	ld R21,y+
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
	xcall push_xgsetF000
	.dbline -1
	.dbline 164
; }	 
; /*****************************************************************/
; unsigned char GS1559_READ(unsigned int address)
; {
	.dbline 167
;  unsigned char i,data_in;
; 
;  data_in = 0;			  	 // reset the data register
	clr R20
	.dbline 169
;  
;  address |= BIT15;			 // read bit = 1
	ori R17,128
	.dbline 171
; 
;  GS1559_CLOCK_LOW;		  	  	    // have clock low
	cbi 0x18,3
	.dbline 173
;  
;  for (i=0;i<16;i++){ 	  			  
	clr R22
	xjmp L27
L24:
	.dbline 173
	.dbline 174
;  	 if ((address & BIT15) == 0)
	sbrc R17,7
	rjmp L28
X9:
	.dbline 175
;   	 	GS1559_DATA_WRITE_LOW;		// send 0 for data
	cbi 0x15,7
	xjmp L29
L28:
	.dbline 177
;      else
;   	 	GS1559_DATA_WRITE_HIGH;		// send 1 for data
	sbi 0x15,7
L29:
	.dbline 179
;   
;   	 address = address << 1;	 	// left shift 1 place
	lsl R16
	rol R17
	.dbline 181
; 
;   	 GS1559_CLOCK_HIGH;
	sbi 0x18,3
	.dbline 182
;   	 GS1559_CLOCK_LOW;
	cbi 0x18,3
	.dbline 183
;  	 }
L25:
	.dbline 173
	inc R22
L27:
	.dbline 173
	cpi R22,16
	brlo L24
X10:
	.dbline 185
; 
;  for (i=0;i<16;i++){
	clr R22
	xjmp L33
L30:
	.dbline 185
	.dbline 186
;   	 GS1559_CLOCK_HIGH; 		// CLOCK HIGH
	sbi 0x18,3
	.dbline 188
;   	 
;   	 data_in = data_in << 1;	 // left shift 1 place
	lsl R20
	.dbline 190
;   
;   	 if ((GS1559_DATA_READ) == 0) 
	sbic 0x13,6
	rjmp L34
X11:
	.dbline 191
;   	 	data_in &= ~BIT0;	  	 // read 0 for data
	andi R20,254
	xjmp L35
L34:
	.dbline 193
;   	 else
;   	 	 data_in |= BIT0;	  	 // read 1 for data
	ori R20,1
L35:
	.dbline 195
;  	 
; 	 GS1559_CLOCK_LOW;	 		// CLOCK LOW
	cbi 0x18,3
	.dbline 197
;   
; 	 }
L31:
	.dbline 185
	inc R22
L33:
	.dbline 185
	cpi R22,16
	brlo L30
X12:
	.dbline 199
; 	 
;  return data_in;
	mov R16,R20
	.dbline -2
L23:
	.dbline 0 ; func end
	xjmp pop_xgsetF000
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
	.dbline 203
; }
; /******************************************************************/
; void GS1559_READ_REGISTER(void)
; {
	.dbline 206
;  unsigned int temp;
;  
;  GS1559_CS_LOW;
	cbi 0x18,4
	.dbline 208
;  
;  temp = GS1559_READ(1);
	ldi R16,1
	ldi R17,0
	xcall _GS1559_READ
	mov R20,R16
	clr R21
	.dbline 210
;  
;  GS1559_CS_HIGH;
	sbi 0x18,4
	.dbline 224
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
	.dbline 226
;  
;  temp = GS1559_READ(4);
	ldi R16,4
	ldi R17,0
	xcall _GS1559_READ
	mov R20,R16
	clr R21
	.dbline 227
;  gs1559_video_standard = (temp & (BIT14|BIT13|BIT12|BIT11|BIT10)) >> 10;
	ldi R18,10
	ldi R19,0
	movw R16,R20
	andi R16,0
	andi R17,124
	xcall lsr16
	sts _gs1559_video_standard,R16
	.dbline 228
;  gs1559_interlace_progressive = (temp & BIT9) >> 9;
	ldi R18,9
	ldi R19,0
	movw R16,R20
	andi R16,0
	andi R17,2
	xcall lsr16
	sts _gs1559_interlace_progressive,R16
	.dbline 229
;  gs1559_locked = (temp & BIT8) >> 8;
	movw R24,R20
	andi R24,0
	andi R25,1
	mov R24,R25
	clr R25
	sts _gs1559_locked,R24
	.dbline 231
;  
;  GS1559_CS_HIGH;
	sbi 0x18,4
	.dbline -2
L36:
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
	.dbline 236
;   
; }
; /******************************************************************/
; void GS1559_WRITE_REGISTER(void)
; {
	.dbline 237
;  GS1559_CS_LOW;
	cbi 0x18,4
	.dbline 239
;  
;  GS1559_WRITE(0x001A, 0x0000);
	clr R18
	clr R19
	ldi R16,26
	ldi R17,0
	xcall _GS1559_WRITE
	.dbline 241
;  
;  GS1559_CS_HIGH;
	sbi 0x18,4
	.dbline -2
L37:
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
	st -y,R21
	.dbline -1
	.dbline 249
;  
; }
; /******************************************************************/
; #endif
; #ifdef GS1531
; /*******************************************************************/
; void GS1531_WRITE(unsigned int address, unsigned int data_out)
; {
	.dbline 252
;  unsigned char i;
;  
;  GS1531_CLOCK_LOW;		  	  	    // have clock low
	cbi 0x18,3
	.dbline 254
;  
;  for (i=0;i<16;i++){ 	  			  
	clr R20
	xjmp L42
L39:
	.dbline 254
	.dbline 255
;  	 if ((address & BIT15) == 0)
	sbrc R17,7
	rjmp L43
X13:
	.dbline 256
;   	 	GS1531_DATA_WRITE_LOW;		// send 0 for data
	cbi 0x15,7
	xjmp L44
L43:
	.dbline 258
;      else
;   	 	GS1531_DATA_WRITE_HIGH;		// send 1 for data
	sbi 0x15,7
L44:
	.dbline 260
;   
;   	 address = address << 1;	 	// left shift 1 place
	lsl R16
	rol R17
	.dbline 262
; 
;   	 GS1531_CLOCK_HIGH;
	sbi 0x18,3
	.dbline 263
;   	 GS1531_CLOCK_LOW;
	cbi 0x18,3
	.dbline 264
;  	 }
L40:
	.dbline 254
	inc R20
L42:
	.dbline 254
	cpi R20,16
	brlo L39
X14:
	.dbline 266
;   
;   for (i=0;i<16;i++){ 	  			  
	clr R20
	xjmp L48
L45:
	.dbline 266
	.dbline 267
;  	 if ((data_out & BIT15) == 0)
	sbrc R19,7
	rjmp L49
X15:
	.dbline 268
;   	 	GS1531_DATA_WRITE_LOW;		// send 0 for data
	cbi 0x15,7
	xjmp L50
L49:
	.dbline 270
;      else
;   	 	GS1531_DATA_WRITE_HIGH;		// send 1 for data
	sbi 0x15,7
L50:
	.dbline 272
;   
;   	 data_out = data_out << 1;	 	// left shift 1 place
	lsl R18
	rol R19
	.dbline 274
; 
;   	 GS1531_CLOCK_HIGH;
	sbi 0x18,3
	.dbline 275
;   	 GS1531_CLOCK_LOW;
	cbi 0x18,3
	.dbline 276
;  	 }
L46:
	.dbline 266
	inc R20
L48:
	.dbline 266
	cpi R20,16
	brlo L45
X16:
	.dbline -2
L38:
	.dbline 0 ; func end
	ld R21,y+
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
	xcall push_xgsetF000
	.dbline -1
	.dbline 280
; }	 
; /*****************************************************************/
; unsigned char GS1531_READ(unsigned int address)
; {
	.dbline 283
;  unsigned char i,data_in;
; 
;  data_in = 0;			  	 // reset the data register
	clr R20
	.dbline 285
;  
;  address |= BIT15;			 // read bit = 1
	ori R17,128
	.dbline 287
;  
;  GS1531_CLOCK_LOW;		  	  	    // have clock low
	cbi 0x18,3
	.dbline 289
;  
;  for (i=0;i<16;i++){ 	  			  
	clr R22
	xjmp L55
L52:
	.dbline 289
	.dbline 290
;  	 if ((address & BIT15) == 0)
	sbrc R17,7
	rjmp L56
X17:
	.dbline 291
;   	 	GS1531_DATA_WRITE_LOW;		// send 0 for data
	cbi 0x15,7
	xjmp L57
L56:
	.dbline 293
;      else
;   	 	GS1531_DATA_WRITE_HIGH;		// send 1 for data
	sbi 0x15,7
L57:
	.dbline 295
;   
;   	 address = address << 1;	 	// left shift 1 place
	lsl R16
	rol R17
	.dbline 297
; 
;   	 GS1531_CLOCK_HIGH;
	sbi 0x18,3
	.dbline 298
;   	 GS1531_CLOCK_LOW;
	cbi 0x18,3
	.dbline 299
;  	 }
L53:
	.dbline 289
	inc R22
L55:
	.dbline 289
	cpi R22,16
	brlo L52
X18:
	.dbline 301
; 
;  for (i=0;i<16;i++){
	clr R22
	xjmp L61
L58:
	.dbline 301
	.dbline 302
;   	 GS1531_CLOCK_HIGH; 		// CLOCK HIGH
	sbi 0x18,3
	.dbline 304
;   	 
;   	 data_in = data_in << 1;	 // left shift 1 place
	lsl R20
	.dbline 306
;   
;   	 if ((GS1531_DATA_READ) == 0) 
	sbic 0x16,6
	rjmp L62
X19:
	.dbline 307
;   	 	data_in &= ~BIT0;	  	 // read 0 for data
	andi R20,254
	xjmp L63
L62:
	.dbline 309
;   	 else
;   	 	 data_in |= BIT0;	  	 // read 1 for data
	ori R20,1
L63:
	.dbline 311
;  	 
; 	 GS1531_CLOCK_LOW;	 		// CLOCK LOW
	cbi 0x18,3
	.dbline 313
;   
; 	 }
L59:
	.dbline 301
	inc R22
L61:
	.dbline 301
	cpi R22,16
	brlo L58
X20:
	.dbline 315
; 	 
;  return data_in;
	mov R16,R20
	.dbline -2
L51:
	.dbline 0 ; func end
	xjmp pop_xgsetF000
	.dbsym r data_in 20 c
	.dbsym r i 22 c
	.dbsym r address 16 i
	.dbend
	.dbfunc e GS1531_READ_REGISTER _GS1531_READ_REGISTER fV
	.even
_GS1531_READ_REGISTER::
	.dbline -1
	.dbline 320
; }
; 
; /******************************************************************/
; void GS1531_READ_REGISTER(void)
; {
	.dbline 321
;  GS1531_CS_LOW;
	cbi 0x18,5
	.dbline 323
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
	.dbline 325
;  
;  GS1531_CS_HIGH;
	sbi 0x18,5
	.dbline -2
L64:
	.dbline 0 ; func end
	ret
	.dbend
	.area bss(ram, con, rel)
	.dbfile H:\AMS16\software\atmel\v100w\gennum.c
_dvb_asi::
	.blkb 1
	.dbsym e dvb_asi _dvb_asi c
_smpte::
	.blkb 1
	.dbsym e smpte _smpte c
_rc_byp::
	.blkb 1
	.dbsym e rc_byp _rc_byp c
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
_sdi_format::
	.blkb 1
	.dbsym e sdi_format _sdi_format c
_sd_hd::
	.blkb 1
	.dbsym e sd_hd _sd_hd c
_lock59::
	.blkb 1
	.dbsym e lock59 _lock59 c
; }
; 
; #endif
;  
