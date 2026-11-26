	.module common.c
	.area text(rom, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-5\v1101\common.c
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-5\v1101\common.c
_encoder_state1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-5\v1101\common.c
	.dbsym e encoder_state1 _encoder_state1 c
_encoder_state2::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-5\v1101\common.c
	.dbsym e encoder_state2 _encoder_state2 c
_encoder_state2_large::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-5\v1101\common.c
	.dbsym e encoder_state2_large _encoder_state2_large c
_encoder_state2_fine::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-5\v1101\common.c
	.dbsym e encoder_state2_fine _encoder_state2_fine c
_counter::
	.blkb 1
	.area idata
	.byte 254
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-5\v1101\common.c
	.dbsym e counter _counter c
_LARGE_change::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-5\v1101\common.c
	.dbsym e LARGE_change _LARGE_change c
_FINE_change::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-5\v1101\common.c
	.dbsym e FINE_change _FINE_change c
_FINE_counter::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-5\v1101\common.c
	.dbsym e FINE_counter _FINE_counter c
	.area text(rom, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-5\v1101\common.c
	.dbfunc e wait_ms _wait_ms fV
;              i -> R20,R21
;           time -> R16,R17
	.even
_wait_ms::
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 55
; #include <iom128v.h>	//The ATMEGA128 header file supplied by ICC AVR
; #include <macros.h>		//The Asm-to-C header file for common functions such as NOP, WDR etc.
; #include <eeprom.h>		//The EEPROM read and write functions
; 
; #define SWITCH1_DEBOUNCE   		255
; #define SWITCH2_DEBOUNCE   	  	255
; #define ENCODER_COUNTER	   	    20
; #define FINE_THRESHOLD	   	    10
; #define ENCODER_MAX		   	    254
; 
; #define UP				   	    1
; #define DOWN			   	    2
; 
; unsigned int switch1, switch2;	  	  		// these hold the status of the encoder switches
; unsigned char encoder1_data, encoder2_data;	// these hold the status of all encoder I/O
; unsigned char shaft_encoder1, shaft_encoder2;  // these hold the status of the encoder shaft
; signed char encoder_action1, encoder_action2; // these hold the appropriate action as a result of the shaft encoder
; unsigned char encoder_state1 = 0; // these hold the state machine status of the shaft encoder
; unsigned char encoder_state2 = 0, encoder_state2_large = 0, encoder_state2_fine = 0; // these hold the state machine status of the shaft encoder
; unsigned char counter = ENCODER_MAX, LARGE_change = 0, FINE_change = UP;	   	  // holds the data pertaining to the encoder counter which allows variance volume changing
; unsigned char FINE_counter = 0;		 //holds the data pertaining to how many volumes made in a time frame
; unsigned char release1, switch1_counter;
; unsigned char release2, switch2_counter;
; 
; #define AES75						1
; #define AES110						2
; #define ANALOG						3
; #define SDI12						4
; #define SDI34						5
; #define ASSIGNS						0
; #define INTERNAL					0
; #define NO							0
; #define YES							1
; #define SOURCE_SCREEN				1
; 
; extern unsigned char source;
; extern unsigned char aes75_enabled, aes110_enabled, analog_enabled, sdi12_enabled, sdi34_enabled;
; extern unsigned char inputs_enabled;
; extern unsigned char screen_display;
; extern unsigned char audio_source;
; extern unsigned char refresh;
; extern unsigned char screen;
; extern unsigned char audio_source_max, audio_source_min;
; extern unsigned char analog_available;
; 
; unsigned char READ_SHAFT_ENCODER2(void);
; void TRANSLATE_SHAFT_ENCODER2(unsigned char encoder2);
; void PROCESS_SHAFT_ENCODER2(unsigned char shaft);
; 
; 
; /****************************************************************/
; /*	This section for initialization and useful subroutines  	*/
; /****************************************************************/
; void wait_ms(int time)
; {
	xjmp L3
L2:
	.dbline 58
; 	int i;
; 	
; 	while(time){
	.dbline 59
; 	 		  for(i=0;i<100;i++)
	clr R20
	clr R21
L5:
	.dbline 60
; 			  	  WDR();		  // this loop equals one ms
	wdr
L6:
	.dbline 59
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 59
	cpi R20,100
	ldi R30,0
	cpc R21,R30
	brlt L5
X0:
	.dbline 62
; 	 		  
; 			  --time;
	subi R16,1
	sbci R17,0
	.dbline 63
; 			  }
L3:
	.dbline 58
	cpi R16,0
	cpc R16,R17
	brne L2
X1:
	.dbline -2
L1:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r i 20 I
	.dbsym r time 16 I
	.dbend
	.dbfunc e wait_us _wait_us fV
;              i -> R20,R21
;           time -> R16,R17
	.even
_wait_us::
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 68
; 			  
; }	 
; /*************************************************************/
; void wait_us(int time)
; {
	xjmp L11
L10:
	.dbline 71
; 	int i;
; 	
; 	while(time){
	.dbline 72
; 	 		  for(i=0;i<=1;i++)
	clr R20
	clr R21
L13:
	.dbline 73
; 			  	  WDR();		  // this loop equals one us
	wdr
L14:
	.dbline 72
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 72
	ldi R24,1
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brge L13
X2:
	.dbline 75
; 	 		  
; 			  --time;
	subi R16,1
	sbci R17,0
	.dbline 76
; 			  }
L11:
	.dbline 71
	cpi R16,0
	cpc R16,R17
	brne L10
X3:
	.dbline -2
L9:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r i 20 I
	.dbsym r time 16 I
	.dbend
	.dbfunc e watchdog_init _watchdog_init fV
	.even
_watchdog_init::
	.dbline -1
	.dbline 84
; 			  
; }	 		
; /****************************************************************/
; //Watchdog initialisation
; // prescale: 16K cycles
; 
; void watchdog_init(void)
; {
	.dbline 85
;  	 WDR(); 				//this prevents a timeout on enabling
	wdr
	.dbline 86
;  	 WDTCR = 0x08; 			//WATCHDOG ENABLED - dont forget to issue WDRs
	ldi R24,8
	out 0x21,R24
	.dbline -2
L17:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e EEPROM_initialization _EEPROM_initialization fV
	.even
_EEPROM_initialization::
	.dbline -1
	.dbline 92
; }
; /***************************************************************/
; /*	This is the section for the EEPROM subroutines			   */
; /***************************************************************/
; void EEPROM_initialization(void)
; {
	.dbline 94
;  // Reset the EEPROM control and data registers
;  EEDR = 0;
	clr R2
	out 0x1d,R2
	.dbline 95
;  EECR = 0;
	out 0x1c,R2
	.dbline -2
L18:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e SAVE_DATA _SAVE_DATA fV
;          data1 -> R10
;       address1 -> R12
	.even
_SAVE_DATA::
	st -y,R10
	st -y,R12
	mov R10,R18
	mov R12,R16
	.dbline -1
	.dbline 99
; }
; /*************************************************************/
; void SAVE_DATA(unsigned char address1, unsigned char data1)
; {
	xjmp L21
L20:
	.dbline 101
;  while (EEPROMwrite(address1, data1))
; 	WDR();
	wdr
L21:
	.dbline 100
	mov R18,R10
	mov R16,R12
	clr R17
	xcall _EEPROMwrite
	cpi R16,0
	cpc R16,R17
	brne L20
X4:
	.dbline -2
L19:
	.dbline 0 ; func end
	ld R12,y+
	ld R10,y+
	ret
	.dbsym r data1 10 c
	.dbsym r address1 12 c
	.dbend
	.dbfunc e READ_ENCODER1 _READ_ENCODER1 fc
;              i -> R16
	.even
_READ_ENCODER1::
	.dbline -1
	.dbline 106
; }
; /*****************************************************************/
; 
; unsigned char READ_ENCODER1(void)
; {
	.dbline 111
; 	 unsigned char i;
; 	 
; 	 /* Read Portc pins */
; 
; 	 i = PINE;
	in R16,0x1
	.dbline 113
; 	 
; 	 return i;
	.dbline -2
L23:
	.dbline 0 ; func end
	ret
	.dbsym r i 16 c
	.dbend
	.dbfunc e DEBOUNCE_ENCODER1 _DEBOUNCE_ENCODER1 fV
	.even
_DEBOUNCE_ENCODER1::
	.dbline -1
	.dbline 117
; }	 
; /**************************************************************/
; void DEBOUNCE_ENCODER1(void)
; {
	.dbline 118
;  if (release1 == 1){
	lds R24,_release1
	cpi R24,1
	brne L25
X5:
	.dbline 118
	.dbline 119
;  	if (switch1_counter < SWITCH1_DEBOUNCE)
	lds R24,_switch1_counter
	cpi R24,255
	brsh L27
X6:
	.dbline 120
; 	   ++switch1_counter;
	subi R24,255    ; addi 1
	sts _switch1_counter,R24
	xjmp L28
L27:
	.dbline 121
; 	else{
	.dbline 122
; 		switch1_counter = 0;
	clr R2
	sts _switch1_counter,R2
	.dbline 123
; 		release1 = 0;
	sts _release1,R2
	.dbline 124
; 		switch1 = 0;
	clr R3
	sts _switch1+1,R3
	sts _switch1,R2
	.dbline 125
; 		}
L28:
	.dbline 126
; 	}
L25:
	.dbline -2
L24:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e READ_SHAFT_ENCODER1 _READ_SHAFT_ENCODER1 fc
;              i -> R16
	.even
_READ_SHAFT_ENCODER1::
	.dbline -1
	.dbline 130
; }
; /****************************************************************/
; unsigned char READ_SHAFT_ENCODER1(void)
; {
	.dbline 135
; 	 unsigned char i;
; 	 
; 	 /* Read Portf pins */
; 
; 	 i = PINF;
	in R16,0x0
	.dbline 137
; 	 
; 	 return i;
	.dbline -2
L29:
	.dbline 0 ; func end
	ret
	.dbsym r i 16 c
	.dbend
	.dbfunc e TRANSLATE_SHAFT_ENCODER1 _TRANSLATE_SHAFT_ENCODER1 fV
;       encoder1 -> R16
	.even
_TRANSLATE_SHAFT_ENCODER1::
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 141
; }	
; /**************************************************************/
; void TRANSLATE_SHAFT_ENCODER1(unsigned char encoder1)
; {
	.dbline 142
; 	 switch (encoder1 & 0x03){
	mov R20,R16
	clr R21
	andi R20,3
	andi R21,0
	cpi R20,0
	cpc R20,R21
	breq L34
X7:
	cpi R20,1
	ldi R30,0
	cpc R21,R30
	breq L36
X8:
	cpi R20,2
	ldi R30,0
	cpc R21,R30
	breq L35
X9:
	xjmp L31
L34:
	.dbline 144
; 	 	case 0:
; 	 		 shaft_encoder1 = 0;	   // encoder1 switch is pressed
	clr R2
	sts _shaft_encoder1,R2
	.dbline 145
; 			 break;
	xjmp L32
L35:
	.dbline 147
; 	 	case 2:
; 	 		 shaft_encoder1 = 2;
	ldi R24,2
	sts _shaft_encoder1,R24
	.dbline 148
; 			 break;
	xjmp L32
L36:
	.dbline 150
; 	 	case 1:
; 	 		 shaft_encoder1 = 1;
	ldi R24,1
	sts _shaft_encoder1,R24
	.dbline 151
; 			 break;
	xjmp L32
L31:
	.dbline 153
; 	 	default:
; 	 		 shaft_encoder1 = 3;
	ldi R24,3
	sts _shaft_encoder1,R24
	.dbline 154
; 		}	
L32:
	.dbline -2
L30:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r encoder1 16 c
	.dbend
	.dbfunc e PROCESS_SHAFT_ENCODER1 _PROCESS_SHAFT_ENCODER1 fV
	.area  func_lit(rom, con, rel)
L72:
	.word `L41
	.word `L42
	.word `L43
	.word `L44
	.word `L45
	.word `L46
	.word `L47
	.word `L48
	.word `L49
	.word `L50
	.word `L51
	.word `L52
	.word `L53
	.word `L54
	.word `L55
	.word `L56
	.word `L57
	.word `L58
	.word `L59
	.word `L60
	.word `L61
	.word `L62
	.word `L63
	.word `L64
	.word `L65
	.word `L66
	.word `L67
	.word `L68
	.word `L69
	.word `L70
	.word `L71
	.area text(rom, con, rel)
;          shaft -> R16
	.even
_PROCESS_SHAFT_ENCODER1::
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 158
; }
; /***************************************************************/
; void PROCESS_SHAFT_ENCODER1(unsigned char shaft)
; {
	.dbline 161
; 	// i is the state machine status 
; 	 
; 	 switch (encoder_state1+shaft){
	mov R2,R16
	clr R3
	lds R20,_encoder_state1
	clr R21
	add R20,R2
	adc R21,R3
	cpi R20,0
	ldi R30,0
	cpc R21,R30
	brge X13
	xjmp L38
X13:
X10:
	ldi R24,30
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brge X14
	xjmp L38
X14:
X11:
	ldi R24,<L72
	ldi R25,>L72
	movw R30,R20
	lsl R30
	rol R31
	add R30,R24
	adc R31,R25
	elpm R2,Z+
	elpm R3,Z
	movw R30,R2
	 ijmp
X12:
	.dbfile H:\AMS8\Software\Atmel\Ams8e-5\v1101\common.c
	.dbline 161
L41:
	.dbline 163
; 	 case 0:
; 	 	  encoder_state1 = 0;
	clr R2
	sts _encoder_state1,R2
	.dbline 164
; 		  break;
	xjmp L39
L42:
	.dbline 166
; 	 case 1:
; 	 	  encoder_state1 = 20;
	ldi R24,20
	sts _encoder_state1,R24
	.dbline 167
; 		  break;
	xjmp L39
L43:
	.dbline 169
; 	 case 2: 
; 	 	  encoder_state1 = 8;
	ldi R24,8
	sts _encoder_state1,R24
	.dbline 170
; 		  encoder_action1 = 1;
	ldi R24,1
	sts _encoder_action1,R24
	.dbline 172
; 		  //SIEMENS8_lcd_display(line3);
; 	   	  break;
	xjmp L39
L44:
	.dbline 174
; 	 case 3:
; 	 	  encoder_state1 = 0;
	clr R2
	sts _encoder_state1,R2
	.dbline 175
; 		  break;
	xjmp L39
L45:
	.dbline 179
; 
; 
; 	 case 4:
; 	 	  encoder_state1 = 0;
	clr R2
	sts _encoder_state1,R2
	.dbline 180
; 		  break;
	xjmp L39
L46:
	.dbline 182
; 	 case 5:
; 	 	  encoder_state1 = 4;
	ldi R24,4
	sts _encoder_state1,R24
	.dbline 183
; 		  break;
	xjmp L39
L47:
	.dbline 185
; 	 case 6:
; 	 	  encoder_state1 = 4;
	ldi R24,4
	sts _encoder_state1,R24
	.dbline 186
; 		  break;
	xjmp L39
L48:
	.dbline 188
; 	 case 7:
; 	 	  encoder_state1 = 28;
	ldi R24,28
	sts _encoder_state1,R24
	.dbline 189
; 		  break;
	xjmp L39
L49:
	.dbline 193
; 
; 
; 	 case 8:
; 	 	  encoder_state1 = 16;
	ldi R24,16
	sts _encoder_state1,R24
	.dbline 194
; 		  break;
	xjmp L39
L50:
	.dbline 196
; 	 case 9:
; 	 	  encoder_state1 = 8;
	ldi R24,8
	sts _encoder_state1,R24
	.dbline 197
; 		  break;
	xjmp L39
L51:
	.dbline 199
; 	 case 10:
; 	 	  encoder_state1 = 8;
	ldi R24,8
	sts _encoder_state1,R24
	.dbline 200
; 		  break;
	xjmp L39
L52:
	.dbline 202
; 	 case 11:
; 	 	  encoder_state1 = 12;
	ldi R24,12
	sts _encoder_state1,R24
	.dbline 203
; 		  break;
	xjmp L39
L53:
	.dbline 207
; 
; 
; 	 case 12:
; 	 	  encoder_state1 = 12;
	ldi R24,12
	sts _encoder_state1,R24
	.dbline 208
; 		  break;
	xjmp L39
L54:
	.dbline 210
; 	 case 13:
; 	 	  encoder_state1 = 4;
	ldi R24,4
	sts _encoder_state1,R24
	.dbline 211
; 		  break;
	xjmp L39
L55:
	.dbline 213
; 	 case 14:
; 	 	  encoder_state1 = 24;
	ldi R24,24
	sts _encoder_state1,R24
	.dbline 214
; 		  break;
	xjmp L39
L56:
	.dbline 216
; 	 case 15:
; 	 	  encoder_state1 = 12;
	ldi R24,12
	sts _encoder_state1,R24
	.dbline 217
; 		  break;
	xjmp L39
L57:
	.dbline 221
; 
; 
; 	 case 16:
; 	 	  encoder_state1 = 16;
	ldi R24,16
	sts _encoder_state1,R24
	.dbline 222
; 		  break;
	xjmp L39
L58:
	.dbline 224
; 	 case 17:
; 	 	  encoder_state1 = 20;
	ldi R24,20
	sts _encoder_state1,R24
	.dbline 225
; 		  encoder_action1 = 2;
	ldi R24,2
	sts _encoder_action1,R24
	.dbline 227
; 		  //SIEMENS8_lcd_display(line1);
; 	   	  break;
	xjmp L39
L59:
	.dbline 229
; 	 case 18:
; 	 	  encoder_state1 = 8;
	ldi R24,8
	sts _encoder_state1,R24
	.dbline 230
; 		  break;
	xjmp L39
L60:
	.dbline 232
; 	 case 19:
; 	 	  encoder_state1 = 16;
	ldi R24,16
	sts _encoder_state1,R24
	.dbline 233
; 		  break;
	xjmp L39
L61:
	.dbline 237
; 
; 
; 	 case 20:
; 	 	  encoder_state1 = 0;
	clr R2
	sts _encoder_state1,R2
	.dbline 238
; 		  break;
	xjmp L39
L62:
	.dbline 240
; 	 case 21:
; 	 	  encoder_state1 = 20;
	ldi R24,20
	sts _encoder_state1,R24
	.dbline 241
; 		  break;
	xjmp L39
L63:
	.dbline 243
; 	 case 22:
; 	 	  encoder_state1 = 20;
	ldi R24,20
	sts _encoder_state1,R24
	.dbline 244
; 		  break;
	xjmp L39
L64:
	.dbline 246
; 	 case 23:
; 	 	  encoder_state1 = 28;
	ldi R24,28
	sts _encoder_state1,R24
	.dbline 247
; 		  break;
	xjmp L39
L65:
	.dbline 251
; 
; 
; 	 case 24:
; 	 	  encoder_state1 = 16;
	ldi R24,16
	sts _encoder_state1,R24
	.dbline 252
; 		  break;
	xjmp L39
L66:
	.dbline 254
; 	 case 25:
; 	 	  encoder_state1 = 24;
	ldi R24,24
	sts _encoder_state1,R24
	.dbline 255
; 		  break;
	xjmp L39
L67:
	.dbline 257
; 	 case 26:
; 	 	  encoder_state1 = 24;
	ldi R24,24
	sts _encoder_state1,R24
	.dbline 258
; 		  break;
	xjmp L39
L68:
	.dbline 260
; 	 case 27:
; 	 	  encoder_state1 = 12;
	ldi R24,12
	sts _encoder_state1,R24
	.dbline 261
; 		  break;
	xjmp L39
L69:
	.dbline 265
; 
; 
; 	 case 28:
; 	 	  encoder_state1 = 28;
	ldi R24,28
	sts _encoder_state1,R24
	.dbline 266
; 		  break;
	xjmp L39
L70:
	.dbline 268
; 	 case 29:
; 	 	  encoder_state1 = 4;
	ldi R24,4
	sts _encoder_state1,R24
	.dbline 269
; 		  break;
	xjmp L39
L71:
	.dbline 271
; 	 case 30:
; 	 	  encoder_state1 = 24;
	ldi R24,24
	sts _encoder_state1,R24
	.dbline 272
; 		  break;
	xjmp L39
L38:
	.dbline 274
; 	 default:
; 	 	  encoder_state1 = 28;
	ldi R24,28
	sts _encoder_state1,R24
	.dbline 275
; 	}
L39:
	.dbline -2
L37:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r shaft 16 c
	.dbend
	.dbfunc e READ_ENCODER2 _READ_ENCODER2 fc
;              i -> R16
	.even
_READ_ENCODER2::
	.dbline -1
	.dbline 280
; }
; /***** THIS IS THE END OF THE SHAFT ENCODER 1 SUBROUTINES ******/
; /****************************************************************/
; unsigned char READ_ENCODER2(void)
; {
	.dbline 285
; 	 unsigned char i;
; 	 
; 	  /* Read Porte pins */
; 
; 	 i = PINE;
	in R16,0x1
	.dbline 287
; 	 
; 	 return i;
	.dbline -2
L73:
	.dbline 0 ; func end
	ret
	.dbsym r i 16 c
	.dbend
	.dbfunc e DEBOUNCE_ENCODER2 _DEBOUNCE_ENCODER2 fV
	.even
_DEBOUNCE_ENCODER2::
	.dbline -1
	.dbline 291
; }	
; /**************************************************************/
; void DEBOUNCE_ENCODER2(void)
; {
	.dbline 292
;  if (release2 == 1){
	lds R24,_release2
	cpi R24,1
	brne L75
X15:
	.dbline 292
	.dbline 293
;  	if (switch2_counter < SWITCH2_DEBOUNCE)
	lds R24,_switch2_counter
	cpi R24,255
	brsh L77
X16:
	.dbline 294
; 	   ++switch2_counter;
	subi R24,255    ; addi 1
	sts _switch2_counter,R24
	xjmp L78
L77:
	.dbline 295
; 	else{
	.dbline 296
; 		switch2_counter = 0;
	clr R2
	sts _switch2_counter,R2
	.dbline 297
; 		release2 = 0;
	sts _release2,R2
	.dbline 298
; 		switch2 = 0;
	clr R3
	sts _switch2+1,R3
	sts _switch2,R2
	.dbline 299
; 		}
L78:
	.dbline 300
; 	}
L75:
	.dbline -2
L74:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e SHAFT_ENCODER2 _SHAFT_ENCODER2 fV
	.even
_SHAFT_ENCODER2::
	.dbline -1
	.dbline 304
; }
; /*****************************************************************/
; void SHAFT_ENCODER2(void)
; {
	.dbline 305
;  encoder2_data = READ_SHAFT_ENCODER2();		 //read the encoder pins
	xcall _READ_SHAFT_ENCODER2
	sts _encoder2_data,R16
	.dbline 306
;  TRANSLATE_SHAFT_ENCODER2(encoder2_data); //this routine translates the encoder data
	xcall _TRANSLATE_SHAFT_ENCODER2
	.dbline 307
;  PROCESS_SHAFT_ENCODER2(shaft_encoder2); //this routine processes the shaft encoder data
	lds R16,_shaft_encoder2
	xcall _PROCESS_SHAFT_ENCODER2
	.dbline -2
L79:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e READ_SHAFT_ENCODER2 _READ_SHAFT_ENCODER2 fc
;              i -> R16
	.even
_READ_SHAFT_ENCODER2::
	.dbline -1
	.dbline 312
; }
; 		
; /*****************************************************************/
; unsigned char READ_SHAFT_ENCODER2(void)
; {
	.dbline 317
; 	 unsigned char i;
; 	 
; 	  /* Read Portd pins */
; 
; 	 i = PIND;
	in R16,0x10
	.dbline 319
; 	 
; 	 return i;
	.dbline -2
L80:
	.dbline 0 ; func end
	ret
	.dbsym r i 16 c
	.dbend
	.dbfunc e TRANSLATE_SHAFT_ENCODER2 _TRANSLATE_SHAFT_ENCODER2 fV
;       encoder2 -> R16
	.even
_TRANSLATE_SHAFT_ENCODER2::
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 323
; }	 	
; /**************************************************************/
; void TRANSLATE_SHAFT_ENCODER2(unsigned char encoder2)
; {
	.dbline 324
; 	 switch (encoder2 & 0x03){
	mov R20,R16
	clr R21
	andi R20,3
	andi R21,0
	cpi R20,0
	cpc R20,R21
	breq L85
X17:
	cpi R20,1
	ldi R30,0
	cpc R21,R30
	breq L87
X18:
	cpi R20,2
	ldi R30,0
	cpc R21,R30
	breq L86
X19:
	xjmp L82
L85:
	.dbline 326
; 	 	case 0:
; 	 		 shaft_encoder2 = 0;	   // encoder2 switch is pressed
	clr R2
	sts _shaft_encoder2,R2
	.dbline 327
; 			 break;
	xjmp L83
L86:
	.dbline 329
; 	 	case 2:
; 	 		 shaft_encoder2 = 1;
	ldi R24,1
	sts _shaft_encoder2,R24
	.dbline 330
; 			 break;
	xjmp L83
L87:
	.dbline 332
; 	 	case 1:
; 	 		 shaft_encoder2 = 2;
	ldi R24,2
	sts _shaft_encoder2,R24
	.dbline 333
; 			 break;
	xjmp L83
L82:
	.dbline 335
; 	 	default:
; 	 		 shaft_encoder2 = 3;
	ldi R24,3
	sts _shaft_encoder2,R24
	.dbline 336
; 		}	
L83:
	.dbline -2
L81:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r encoder2 16 c
	.dbend
	.dbfunc e PROCESS_SHAFT_ENCODER2 _PROCESS_SHAFT_ENCODER2 fV
	.area  func_lit(rom, con, rel)
L123:
	.word `L92
	.word `L93
	.word `L94
	.word `L95
	.word `L96
	.word `L97
	.word `L98
	.word `L99
	.word `L100
	.word `L101
	.word `L102
	.word `L103
	.word `L104
	.word `L105
	.word `L106
	.word `L107
	.word `L108
	.word `L109
	.word `L110
	.word `L111
	.word `L112
	.word `L113
	.word `L114
	.word `L115
	.word `L116
	.word `L117
	.word `L118
	.word `L119
	.word `L120
	.word `L121
	.word `L122
	.area text(rom, con, rel)
;          shaft -> R16
	.even
_PROCESS_SHAFT_ENCODER2::
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 341
; }		
; 
; /***************************************************************/
; void PROCESS_SHAFT_ENCODER2(unsigned char shaft)
; {
	.dbline 345
;   //if (screen == MIX_GAIN_SCREEN){
; 	// i is the state machine status 
; 	 
; 	 switch (encoder_state2+shaft){
	mov R2,R16
	clr R3
	lds R20,_encoder_state2
	clr R21
	add R20,R2
	adc R21,R3
	cpi R20,0
	ldi R30,0
	cpc R21,R30
	brge X23
	xjmp L89
X23:
X20:
	ldi R24,30
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brge X24
	xjmp L89
X24:
X21:
	ldi R24,<L123
	ldi R25,>L123
	movw R30,R20
	lsl R30
	rol R31
	add R30,R24
	adc R31,R25
	elpm R2,Z+
	elpm R3,Z
	movw R30,R2
	 ijmp
X22:
	.dbfile H:\AMS8\Software\Atmel\Ams8e-5\v1101\common.c
	.dbline 345
L92:
	.dbline 347
; 	 case 0:
; 	 	  encoder_state2 = 0;
	clr R2
	sts _encoder_state2,R2
	.dbline 348
; 		  break;
	xjmp L90
L93:
	.dbline 350
; 	 case 1:
; 	 	  encoder_state2 = 20;
	ldi R24,20
	sts _encoder_state2,R24
	.dbline 351
; 		  break;
	xjmp L90
L94:
	.dbline 353
; 	 case 2: 
; 	 	  encoder_state2 = 8;
	ldi R24,8
	sts _encoder_state2,R24
	.dbline 354
; 		  encoder_action2 = 1;
	ldi R24,1
	sts _encoder_action2,R24
	.dbline 356
; 		  //SIEMENS8_lcd_display(line3);
; 	   	  break;
	xjmp L90
L95:
	.dbline 358
; 	 case 3:
; 	 	  encoder_state2 = 0;
	clr R2
	sts _encoder_state2,R2
	.dbline 359
; 		  break;
	xjmp L90
L96:
	.dbline 363
; 
; 
; 	 case 4:
; 	 	  encoder_state2 = 0;
	clr R2
	sts _encoder_state2,R2
	.dbline 364
; 		  break;
	xjmp L90
L97:
	.dbline 366
; 	 case 5:
; 	 	  encoder_state2 = 4;
	ldi R24,4
	sts _encoder_state2,R24
	.dbline 367
; 		  break;
	xjmp L90
L98:
	.dbline 369
; 	 case 6:
; 	 	  encoder_state2 = 4;
	ldi R24,4
	sts _encoder_state2,R24
	.dbline 370
; 		  break;
	xjmp L90
L99:
	.dbline 372
; 	 case 7:
; 	 	  encoder_state2 = 28;
	ldi R24,28
	sts _encoder_state2,R24
	.dbline 373
; 		  break;
	xjmp L90
L100:
	.dbline 377
; 
; 
; 	 case 8:
; 	 	  encoder_state2 = 16;
	ldi R24,16
	sts _encoder_state2,R24
	.dbline 378
; 		  break;
	xjmp L90
L101:
	.dbline 380
; 	 case 9:
; 	 	  encoder_state2 = 8;
	ldi R24,8
	sts _encoder_state2,R24
	.dbline 381
; 		  break;
	xjmp L90
L102:
	.dbline 383
; 	 case 10:
; 	 	  encoder_state2 = 8;
	ldi R24,8
	sts _encoder_state2,R24
	.dbline 384
; 		  break;
	xjmp L90
L103:
	.dbline 386
; 	 case 11:
; 	 	  encoder_state2 = 12;
	ldi R24,12
	sts _encoder_state2,R24
	.dbline 387
; 		  break;
	xjmp L90
L104:
	.dbline 391
; 
; 
; 	 case 12:
; 	 	  encoder_state2 = 12;
	ldi R24,12
	sts _encoder_state2,R24
	.dbline 392
; 		  break;
	xjmp L90
L105:
	.dbline 394
; 	 case 13:
; 	 	  encoder_state2 = 4;
	ldi R24,4
	sts _encoder_state2,R24
	.dbline 395
; 		  break;
	xjmp L90
L106:
	.dbline 397
; 	 case 14:
; 	 	  encoder_state2 = 24;
	ldi R24,24
	sts _encoder_state2,R24
	.dbline 398
; 		  break;
	xjmp L90
L107:
	.dbline 400
; 	 case 15:
; 	 	  encoder_state2 = 12;
	ldi R24,12
	sts _encoder_state2,R24
	.dbline 401
; 		  break;
	xjmp L90
L108:
	.dbline 405
; 
; 
; 	 case 16:
; 	 	  encoder_state2 = 16;
	ldi R24,16
	sts _encoder_state2,R24
	.dbline 406
; 		  break;
	xjmp L90
L109:
	.dbline 408
; 	 case 17:
; 	 	  encoder_state2 = 20;
	ldi R24,20
	sts _encoder_state2,R24
	.dbline 409
; 		  encoder_action2 = 2;
	ldi R24,2
	sts _encoder_action2,R24
	.dbline 411
; 		  //SIEMENS8_lcd_display(line1);
; 	   	  break;
	xjmp L90
L110:
	.dbline 413
; 	 case 18:
; 	 	  encoder_state2 = 8;
	ldi R24,8
	sts _encoder_state2,R24
	.dbline 414
; 		  break;
	xjmp L90
L111:
	.dbline 416
; 	 case 19:
; 	 	  encoder_state2 = 16;
	ldi R24,16
	sts _encoder_state2,R24
	.dbline 417
; 		  break;
	xjmp L90
L112:
	.dbline 421
; 
; 
; 	 case 20:
; 	 	  encoder_state2 = 0;
	clr R2
	sts _encoder_state2,R2
	.dbline 422
; 		  break;
	xjmp L90
L113:
	.dbline 424
; 	 case 21:
; 	 	  encoder_state2 = 20;
	ldi R24,20
	sts _encoder_state2,R24
	.dbline 425
; 		  break;
	xjmp L90
L114:
	.dbline 427
; 	 case 22:
; 	 	  encoder_state2 = 20;
	ldi R24,20
	sts _encoder_state2,R24
	.dbline 428
; 		  break;
	xjmp L90
L115:
	.dbline 430
; 	 case 23:
; 	 	  encoder_state2 = 28;
	ldi R24,28
	sts _encoder_state2,R24
	.dbline 431
; 		  break;
	xjmp L90
L116:
	.dbline 435
; 
; 
; 	 case 24:
; 	 	  encoder_state2 = 16;
	ldi R24,16
	sts _encoder_state2,R24
	.dbline 436
; 		  break;
	xjmp L90
L117:
	.dbline 438
; 	 case 25:
; 	 	  encoder_state2 = 24;
	ldi R24,24
	sts _encoder_state2,R24
	.dbline 439
; 		  break;
	xjmp L90
L118:
	.dbline 441
; 	 case 26:
; 	 	  encoder_state2 = 24;
	ldi R24,24
	sts _encoder_state2,R24
	.dbline 442
; 		  break;
	xjmp L90
L119:
	.dbline 444
; 	 case 27:
; 	 	  encoder_state2 = 12;
	ldi R24,12
	sts _encoder_state2,R24
	.dbline 445
; 		  break;
	xjmp L90
L120:
	.dbline 449
; 
; 
; 	 case 28:
; 	 	  encoder_state2 = 28;
	ldi R24,28
	sts _encoder_state2,R24
	.dbline 450
; 		  break;
	xjmp L90
L121:
	.dbline 452
; 	 case 29:
; 	 	  encoder_state2 = 4;
	ldi R24,4
	sts _encoder_state2,R24
	.dbline 453
; 		  break;
	xjmp L90
L122:
	.dbline 455
; 	 case 30:
; 	 	  encoder_state2 = 24;
	ldi R24,24
	sts _encoder_state2,R24
	.dbline 456
; 		  break;
	xjmp L90
L89:
	.dbline 458
; 	 default:
; 	 	  encoder_state2 = 28;
	ldi R24,28
	sts _encoder_state2,R24
	.dbline 459
; 	}
L90:
	.dbline 460
;  encoder_state2_fine = encoder_state2;
	lds R2,_encoder_state2
	sts _encoder_state2_fine,R2
	.dbline -2
L88:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r shaft 16 c
	.dbend
	.area bss(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-5\v1101\common.c
_switch2_counter::
	.blkb 1
	.dbsym e switch2_counter _switch2_counter c
_release2::
	.blkb 1
	.dbsym e release2 _release2 c
_switch1_counter::
	.blkb 1
	.dbsym e switch1_counter _switch1_counter c
_release1::
	.blkb 1
	.dbsym e release1 _release1 c
_encoder_action2::
	.blkb 1
	.dbsym e encoder_action2 _encoder_action2 C
_encoder_action1::
	.blkb 1
	.dbsym e encoder_action1 _encoder_action1 C
_shaft_encoder2::
	.blkb 1
	.dbsym e shaft_encoder2 _shaft_encoder2 c
_shaft_encoder1::
	.blkb 1
	.dbsym e shaft_encoder1 _shaft_encoder1 c
_encoder2_data::
	.blkb 1
	.dbsym e encoder2_data _encoder2_data c
_encoder1_data::
	.blkb 1
	.dbsym e encoder1_data _encoder1_data c
_switch2::
	.blkb 2
	.dbsym e switch2 _switch2 i
_switch1::
	.blkb 2
	.dbsym e switch1 _switch1 i
;  //}
; }
; /*** THIS IS THE END OF THE SHAFT ENCODER 2 SUBROUTINES ******/
; /*************************************************************
; void RETURN_FROM_INPUT_SCREEN(void)
; {  // ANALOG - AES75 - AES110 - SDI1/2 - SDI3/4 - ASSIGNS - ANALOG
;  switch(source){
;  	case ANALOG:
; 		 if (analog_enabled == NO){
; 		 	refresh = YES;
; 			screen_display = SOURCE_SCREEN;
; 			screen = SOURCE_SCREEN;
; 		 	if (aes75_enabled == YES){
; 		 	   source = AES75;
; 			   }
; 		    else if (aes110_enabled == YES){
; 		 		 source = AES110;
; 				 }
; 		    else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
; 		 	     source = SDI12;
; 			  	 }
; 		    else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
; 		 	  	 source = SDI34;
; 			  	 }
; 		    else if (audio_source_min == ASSIGNS){
; 		 	  	 source = ASSIGNS;
; 			  	 }
; 			}
; 		 break;
; 
; 	case AES75:
; 		 if (aes75_enabled == NO){
; 		 	refresh = YES;
; 			screen_display = SOURCE_SCREEN;
; 			screen = SOURCE_SCREEN;
; 		 	if (aes110_enabled == YES){
; 		 	   source = AES110;
; 			   }
; 		    else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
; 		 	  	 source = SDI12;
; 			  	 }
; 		    else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
; 		 	  	 source = SDI34;
; 			  	 }
; 		    else if (audio_source_min == ASSIGNS){
; 		 	  	 source = ASSIGNS;
; 			  	 }
; 		    else if ((analog_enabled == YES) && (analog_available == YES)){
; 		 	  	 source = ANALOG;
; 			  	 }
; 		    }
; 		 break;
; 	
; 	case AES110:
; 		 if (aes110_enabled == NO){
; 		 	refresh = YES;
; 			screen_display = SOURCE_SCREEN;
; 			screen = SOURCE_SCREEN;
; 		 	if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
; 		 	   source = SDI12;
; 			   }
; 		    else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
; 		 	  	 source = SDI34;
; 			  	 }
; 		    else if (audio_source_min == ASSIGNS){
; 		 	  	 source = ASSIGNS;
; 			  	 }
; 		    else if ((analog_enabled == YES) && (analog_available == YES)){
; 		 	  	 source = ANALOG;
; 			  	 }
; 		    else if (aes75_enabled == YES){
; 		 	 	 source = AES75;
; 			 	 }
; 		 	}
; 		 break;
; 
; 	case SDI12:
; 		 if (sdi12_enabled == NO){
; 		 	refresh = YES;
; 			screen_display = SOURCE_SCREEN;
; 			screen = SOURCE_SCREEN;
; 		 	if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
; 		 	   source = SDI34;
; 			   }
; 		    else if (audio_source_min == ASSIGNS){
; 		 	  	 source = ASSIGNS;
; 			  	 }
; 		    else if ((analog_enabled == YES) && (analog_available == YES)){
; 		 	  	 source = ANALOG;
; 			  	 }
; 		    else if (aes75_enabled == YES){
; 		 	 	 source = AES75;
; 			 	 }
; 		    else if (aes110_enabled == YES){
; 		 		 source = AES110;
; 				 }
; 		    }
; 		 break;
; 
; 	case SDI34:
; 		 if (sdi34_enabled == NO){
; 		 	refresh = YES;
; 			screen_display = SOURCE_SCREEN;
; 			screen = SOURCE_SCREEN;
; 		 	if (audio_source_min == ASSIGNS){
; 		 	   source = ASSIGNS;
; 			   }
; 		 	else if ((analog_enabled == YES) && (analog_available == YES)){
; 		 	  	 source = ANALOG;
; 			  	 }
; 		    else if (aes75_enabled == YES){
; 		 	 	 source = AES75;
; 			 	 }
; 		    else if (aes110_enabled == YES){
; 		 		 source = AES110;
; 				 }
; 		    else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
; 		 	  	 source = SDI12;
; 			  	 }
; 		 	}
; 		 break;
; 
; 	default:
; 			NOP();
; 			}
; }
; /************************************************************************/
