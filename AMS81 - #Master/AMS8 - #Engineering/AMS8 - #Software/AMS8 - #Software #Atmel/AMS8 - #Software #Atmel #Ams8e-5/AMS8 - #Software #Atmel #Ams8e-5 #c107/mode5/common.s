	.module common.c
	.area text(rom, con, rel)
	.dbfile S:\Ali\AMS81\V2120\mode5\common.c
	.area data(ram, con, rel)
	.dbfile S:\Ali\AMS81\V2120\mode5\common.c
_encoder_state1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile S:\Ali\AMS81\V2120\mode5\common.c
	.dbsym e encoder_state1 _encoder_state1 c
_encoder_state2::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile S:\Ali\AMS81\V2120\mode5\common.c
	.dbsym e encoder_state2 _encoder_state2 c
_encoder_state2_large::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile S:\Ali\AMS81\V2120\mode5\common.c
	.dbsym e encoder_state2_large _encoder_state2_large c
_encoder_state2_fine::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile S:\Ali\AMS81\V2120\mode5\common.c
	.dbsym e encoder_state2_fine _encoder_state2_fine c
_counter::
	.blkb 1
	.area idata
	.byte 254
	.area data(ram, con, rel)
	.dbfile S:\Ali\AMS81\V2120\mode5\common.c
	.dbsym e counter _counter c
_LARGE_change::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile S:\Ali\AMS81\V2120\mode5\common.c
	.dbsym e LARGE_change _LARGE_change c
_FINE_change::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile S:\Ali\AMS81\V2120\mode5\common.c
	.dbsym e FINE_change _FINE_change c
_FINE_counter::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile S:\Ali\AMS81\V2120\mode5\common.c
	.dbsym e FINE_counter _FINE_counter c
	.area text(rom, con, rel)
	.dbfile S:\Ali\AMS81\V2120\mode5\common.c
	.dbfunc e wait_ms _wait_ms fV
;              i -> R20,R21
;           time -> R16,R17
	.even
_wait_ms::
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 45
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
; void SHAFT_ENCODER1(void);
; void SWITCH_ENCODER2(void);
; unsigned char READ_ENCODER1(void);
; void DEBOUNCE_ENCODER1(void);
; unsigned char READ_SHAFT_ENCODER1(void);
; void TRANSLATE_SHAFT_ENCODER1(unsigned char encoder1);
; void PROCESS_SHAFT_ENCODER1(unsigned char shaft);
; unsigned char READ_ENCODER2(void);
; void DEBOUNCE_ENCODER2(void);
; unsigned char READ_SHAFT_ENCODER2(void);
; void TRANSLATE_SHAFT_ENCODER2(unsigned char encoder2);
; void PROCESS_SHAFT_ENCODER2(unsigned char shaft);
; 
; extern void TRANSLATE_ENCODER1(unsigned char encoder1);
; extern void TRANSLATE_ENCODER2(unsigned char endcode2);
; 
; /****************************************************************/
; /*	This section for initialization and useful subroutines  	*/
; /****************************************************************/
; void wait_ms(int time)
; {
	xjmp L3
L2:
	.dbline 48
; 	int i;
; 	
; 	while(time){
	.dbline 49
; 	 		  for(i=0;i<100;i++)
	clr R20
	clr R21
L5:
	.dbline 50
; 			  	  WDR();		  // this loop equals one ms
	wdr
L6:
	.dbline 49
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 49
	cpi R20,100
	ldi R30,0
	cpc R21,R30
	brlt L5
X0:
	.dbline 52
; 	 		  
; 			  --time;
	subi R16,1
	sbci R17,0
	.dbline 53
; 			  }
L3:
	.dbline 48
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
	.dbline 58
; 			  
; }	 
; /*************************************************************/
; void wait_us(int time)
; {
	xjmp L11
L10:
	.dbline 61
; 	int i;
; 	
; 	while(time){
	.dbline 62
; 	 		  for(i=0;i<=1;i++)
	clr R20
	clr R21
L13:
	.dbline 63
; 			  	  WDR();		  // this loop equals one us
	wdr
L14:
	.dbline 62
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 62
	ldi R24,1
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brge L13
X2:
	.dbline 65
; 	 		  
; 			  --time;
	subi R16,1
	sbci R17,0
	.dbline 66
; 			  }
L11:
	.dbline 61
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
	.dbline 74
; 			  
; }	 		
; /****************************************************************/
; //Watchdog initialisation
; // prescale: 16K cycles
; 
; void watchdog_init(void)
; {
	.dbline 75
;  	 WDR(); 				//this prevents a timeout on enabling
	wdr
	.dbline 76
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
	.dbline 82
; }
; /***************************************************************/
; /*	This is the section for the EEPROM subroutines			   */
; /***************************************************************/
; void EEPROM_initialization(void)
; {
	.dbline 84
;  // Reset the EEPROM control and data registers
;  EEDR = 0;
	clr R2
	out 0x1d,R2
	.dbline 85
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
	.dbline 89
; }
; /*************************************************************/
; void SAVE_DATA(unsigned char address1, unsigned char data1)
; {
	xjmp L21
L20:
	.dbline 91
;  while (EEPROMwrite(address1, data1))
; 	WDR();
	wdr
L21:
	.dbline 90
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
	.dbfunc e SWITCH_ENCODER1 _SWITCH_ENCODER1 fV
	.even
_SWITCH_ENCODER1::
	.dbline -1
	.dbline 95
; }
; /**************************************************************/
; void SWITCH_ENCODER1(void)
; {
	.dbline 96
;  encoder1_data = READ_ENCODER1();		 //read the encoder pins
	xcall _READ_ENCODER1
	sts _encoder1_data,R16
	.dbline 97
;  TRANSLATE_ENCODER1(encoder1_data);		 //this routine translates the encoder data
	xcall _TRANSLATE_ENCODER1
	.dbline 98
;  DEBOUNCE_ENCODER1();					 //this routine debounces the encoder button 1
	xcall _DEBOUNCE_ENCODER1
	.dbline -2
L23:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e SHAFT_ENCODER1 _SHAFT_ENCODER1 fV
	.even
_SHAFT_ENCODER1::
	.dbline -1
	.dbline 102
; }
; /****************************************************************/
; void SHAFT_ENCODER1(void)
; {
	.dbline 103
;  encoder1_data = READ_SHAFT_ENCODER1();		 //read the encoder pins
	xcall _READ_SHAFT_ENCODER1
	sts _encoder1_data,R16
	.dbline 104
;  TRANSLATE_SHAFT_ENCODER1(encoder1_data); //this routine translates the encoder data
	xcall _TRANSLATE_SHAFT_ENCODER1
	.dbline 105
;  PROCESS_SHAFT_ENCODER1(shaft_encoder1); //this routine processes the shaft encoder data
	lds R16,_shaft_encoder1
	xcall _PROCESS_SHAFT_ENCODER1
	.dbline -2
L24:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e READ_ENCODER1 _READ_ENCODER1 fc
;              i -> R16
	.even
_READ_ENCODER1::
	.dbline -1
	.dbline 111
; }
; 
; /*****************************************************************/
; 
; unsigned char READ_ENCODER1(void)
; {
	.dbline 116
; 	 unsigned char i;
; 	 
; 	 /* Read Portc pins */
; 
; 	 i = PINE;
	in R16,0x1
	.dbline 118
; 	 
; 	 return i;
	.dbline -2
L25:
	.dbline 0 ; func end
	ret
	.dbsym r i 16 c
	.dbend
	.dbfunc e DEBOUNCE_ENCODER1 _DEBOUNCE_ENCODER1 fV
	.even
_DEBOUNCE_ENCODER1::
	.dbline -1
	.dbline 122
; }	 
; /**************************************************************/
; void DEBOUNCE_ENCODER1(void)
; {
	.dbline 123
;  if (release1 == 1){
	lds R24,_release1
	cpi R24,1
	brne L27
X5:
	.dbline 123
	.dbline 124
;  	if (switch1_counter < SWITCH1_DEBOUNCE)
	lds R24,_switch1_counter
	cpi R24,255
	brsh L29
X6:
	.dbline 125
; 	   ++switch1_counter;
	subi R24,255    ; addi 1
	sts _switch1_counter,R24
	xjmp L30
L29:
	.dbline 126
; 	else{
	.dbline 127
; 		switch1_counter = 0;
	clr R2
	sts _switch1_counter,R2
	.dbline 128
; 		release1 = 0;
	sts _release1,R2
	.dbline 129
; 		switch1 = 0;
	clr R3
	sts _switch1+1,R3
	sts _switch1,R2
	.dbline 130
; 		}
L30:
	.dbline 131
; 	}
L27:
	.dbline -2
L26:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e READ_SHAFT_ENCODER1 _READ_SHAFT_ENCODER1 fc
;              i -> R16
	.even
_READ_SHAFT_ENCODER1::
	.dbline -1
	.dbline 135
; }
; /****************************************************************/
; unsigned char READ_SHAFT_ENCODER1(void)
; {
	.dbline 140
; 	 unsigned char i;
; 	 
; 	 /* Read Portf pins */
; 
; 	 i = PINF;
	in R16,0x0
	.dbline 142
; 	 
; 	 return i;
	.dbline -2
L31:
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
	.dbline 146
; }	
; /**************************************************************/
; void TRANSLATE_SHAFT_ENCODER1(unsigned char encoder1)
; {
	.dbline 147
; 	 switch (encoder1 & 0x03){
	mov R20,R16
	clr R21
	andi R20,3
	andi R21,0
	cpi R20,0
	cpc R20,R21
	breq L36
X7:
	cpi R20,1
	ldi R30,0
	cpc R21,R30
	breq L38
X8:
	cpi R20,2
	ldi R30,0
	cpc R21,R30
	breq L37
X9:
	xjmp L33
L36:
	.dbline 149
; 	 	case 0:
; 	 		 shaft_encoder1 = 0;	   // encoder1 switch is pressed
	clr R2
	sts _shaft_encoder1,R2
	.dbline 150
; 			 break;
	xjmp L34
L37:
	.dbline 152
; 	 	case 2:
; 	 		 shaft_encoder1 = 2;
	ldi R24,2
	sts _shaft_encoder1,R24
	.dbline 153
; 			 break;
	xjmp L34
L38:
	.dbline 155
; 	 	case 1:
; 	 		 shaft_encoder1 = 1;
	ldi R24,1
	sts _shaft_encoder1,R24
	.dbline 156
; 			 break;
	xjmp L34
L33:
	.dbline 158
; 	 	default:
; 	 		 shaft_encoder1 = 3;
	ldi R24,3
	sts _shaft_encoder1,R24
	.dbline 159
; 		}	
L34:
	.dbline -2
L32:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r encoder1 16 c
	.dbend
	.dbfunc e PROCESS_SHAFT_ENCODER1 _PROCESS_SHAFT_ENCODER1 fV
	.area  func_lit(rom, con, rel)
L74:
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
	.word `L72
	.word `L73
	.area text(rom, con, rel)
;          shaft -> R16
	.even
_PROCESS_SHAFT_ENCODER1::
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 163
; }
; /***************************************************************/
; void PROCESS_SHAFT_ENCODER1(unsigned char shaft)
; {
	.dbline 166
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
	xjmp L40
X13:
X10:
	ldi R24,30
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brge X14
	xjmp L40
X14:
X11:
	ldi R24,<L74
	ldi R25,>L74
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
	.dbfile S:\Ali\AMS81\V2120\mode5\common.c
	.dbline 166
L43:
	.dbline 168
; 	 case 0:
; 	 	  encoder_state1 = 0;
	clr R2
	sts _encoder_state1,R2
	.dbline 169
; 		  break;
	xjmp L41
L44:
	.dbline 171
; 	 case 1:
; 	 	  encoder_state1 = 20;
	ldi R24,20
	sts _encoder_state1,R24
	.dbline 172
; 		  break;
	xjmp L41
L45:
	.dbline 174
; 	 case 2: 
; 	 	  encoder_state1 = 8;
	ldi R24,8
	sts _encoder_state1,R24
	.dbline 175
; 		  encoder_action1 = 1;
	ldi R24,1
	sts _encoder_action1,R24
	.dbline 177
; 		  //SIEMENS8_lcd_display(line3);
; 	   	  break;
	xjmp L41
L46:
	.dbline 179
; 	 case 3:
; 	 	  encoder_state1 = 0;
	clr R2
	sts _encoder_state1,R2
	.dbline 180
; 		  break;
	xjmp L41
L47:
	.dbline 184
; 
; 
; 	 case 4:
; 	 	  encoder_state1 = 0;
	clr R2
	sts _encoder_state1,R2
	.dbline 185
; 		  break;
	xjmp L41
L48:
	.dbline 187
; 	 case 5:
; 	 	  encoder_state1 = 4;
	ldi R24,4
	sts _encoder_state1,R24
	.dbline 188
; 		  break;
	xjmp L41
L49:
	.dbline 190
; 	 case 6:
; 	 	  encoder_state1 = 4;
	ldi R24,4
	sts _encoder_state1,R24
	.dbline 191
; 		  break;
	xjmp L41
L50:
	.dbline 193
; 	 case 7:
; 	 	  encoder_state1 = 28;
	ldi R24,28
	sts _encoder_state1,R24
	.dbline 194
; 		  break;
	xjmp L41
L51:
	.dbline 198
; 
; 
; 	 case 8:
; 	 	  encoder_state1 = 16;
	ldi R24,16
	sts _encoder_state1,R24
	.dbline 199
; 		  break;
	xjmp L41
L52:
	.dbline 201
; 	 case 9:
; 	 	  encoder_state1 = 8;
	ldi R24,8
	sts _encoder_state1,R24
	.dbline 202
; 		  break;
	xjmp L41
L53:
	.dbline 204
; 	 case 10:
; 	 	  encoder_state1 = 8;
	ldi R24,8
	sts _encoder_state1,R24
	.dbline 205
; 		  break;
	xjmp L41
L54:
	.dbline 207
; 	 case 11:
; 	 	  encoder_state1 = 12;
	ldi R24,12
	sts _encoder_state1,R24
	.dbline 208
; 		  break;
	xjmp L41
L55:
	.dbline 212
; 
; 
; 	 case 12:
; 	 	  encoder_state1 = 12;
	ldi R24,12
	sts _encoder_state1,R24
	.dbline 213
; 		  break;
	xjmp L41
L56:
	.dbline 215
; 	 case 13:
; 	 	  encoder_state1 = 4;
	ldi R24,4
	sts _encoder_state1,R24
	.dbline 216
; 		  break;
	xjmp L41
L57:
	.dbline 218
; 	 case 14:
; 	 	  encoder_state1 = 24;
	ldi R24,24
	sts _encoder_state1,R24
	.dbline 219
; 		  break;
	xjmp L41
L58:
	.dbline 221
; 	 case 15:
; 	 	  encoder_state1 = 12;
	ldi R24,12
	sts _encoder_state1,R24
	.dbline 222
; 		  break;
	xjmp L41
L59:
	.dbline 226
; 
; 
; 	 case 16:
; 	 	  encoder_state1 = 16;
	ldi R24,16
	sts _encoder_state1,R24
	.dbline 227
; 		  break;
	xjmp L41
L60:
	.dbline 229
; 	 case 17:
; 	 	  encoder_state1 = 20;
	ldi R24,20
	sts _encoder_state1,R24
	.dbline 230
; 		  encoder_action1 = 2;
	ldi R24,2
	sts _encoder_action1,R24
	.dbline 232
; 		  //SIEMENS8_lcd_display(line1);
; 	   	  break;
	xjmp L41
L61:
	.dbline 234
; 	 case 18:
; 	 	  encoder_state1 = 8;
	ldi R24,8
	sts _encoder_state1,R24
	.dbline 235
; 		  break;
	xjmp L41
L62:
	.dbline 237
; 	 case 19:
; 	 	  encoder_state1 = 16;
	ldi R24,16
	sts _encoder_state1,R24
	.dbline 238
; 		  break;
	xjmp L41
L63:
	.dbline 242
; 
; 
; 	 case 20:
; 	 	  encoder_state1 = 0;
	clr R2
	sts _encoder_state1,R2
	.dbline 243
; 		  break;
	xjmp L41
L64:
	.dbline 245
; 	 case 21:
; 	 	  encoder_state1 = 20;
	ldi R24,20
	sts _encoder_state1,R24
	.dbline 246
; 		  break;
	xjmp L41
L65:
	.dbline 248
; 	 case 22:
; 	 	  encoder_state1 = 20;
	ldi R24,20
	sts _encoder_state1,R24
	.dbline 249
; 		  break;
	xjmp L41
L66:
	.dbline 251
; 	 case 23:
; 	 	  encoder_state1 = 28;
	ldi R24,28
	sts _encoder_state1,R24
	.dbline 252
; 		  break;
	xjmp L41
L67:
	.dbline 256
; 
; 
; 	 case 24:
; 	 	  encoder_state1 = 16;
	ldi R24,16
	sts _encoder_state1,R24
	.dbline 257
; 		  break;
	xjmp L41
L68:
	.dbline 259
; 	 case 25:
; 	 	  encoder_state1 = 24;
	ldi R24,24
	sts _encoder_state1,R24
	.dbline 260
; 		  break;
	xjmp L41
L69:
	.dbline 262
; 	 case 26:
; 	 	  encoder_state1 = 24;
	ldi R24,24
	sts _encoder_state1,R24
	.dbline 263
; 		  break;
	xjmp L41
L70:
	.dbline 265
; 	 case 27:
; 	 	  encoder_state1 = 12;
	ldi R24,12
	sts _encoder_state1,R24
	.dbline 266
; 		  break;
	xjmp L41
L71:
	.dbline 270
; 
; 
; 	 case 28:
; 	 	  encoder_state1 = 28;
	ldi R24,28
	sts _encoder_state1,R24
	.dbline 271
; 		  break;
	xjmp L41
L72:
	.dbline 273
; 	 case 29:
; 	 	  encoder_state1 = 4;
	ldi R24,4
	sts _encoder_state1,R24
	.dbline 274
; 		  break;
	xjmp L41
L73:
	.dbline 276
; 	 case 30:
; 	 	  encoder_state1 = 24;
	ldi R24,24
	sts _encoder_state1,R24
	.dbline 277
; 		  break;
	xjmp L41
L40:
	.dbline 279
; 	 default:
; 	 	  encoder_state1 = 28;
	ldi R24,28
	sts _encoder_state1,R24
	.dbline 280
; 	}
L41:
	.dbline -2
L39:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r shaft 16 c
	.dbend
	.dbfunc e SWITCH_ENCODER2 _SWITCH_ENCODER2 fV
	.even
_SWITCH_ENCODER2::
	.dbline -1
	.dbline 284
; }
; /***** THIS IS THE END OF THE SHAFT ENCODER 1 SUBROUTINES ******/
; void SWITCH_ENCODER2(void)
; {
	.dbline 285
;  encoder2_data = READ_ENCODER2();		 //read the encoder pins
	xcall _READ_ENCODER2
	sts _encoder2_data,R16
	.dbline 286
;  TRANSLATE_ENCODER2(encoder2_data);		 //this routine translates the encoder data
	xcall _TRANSLATE_ENCODER2
	.dbline 287
;  DEBOUNCE_ENCODER2();					 //this routine debounces the encoder button 2
	xcall _DEBOUNCE_ENCODER2
	.dbline -2
L75:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e READ_ENCODER2 _READ_ENCODER2 fc
;              i -> R16
	.even
_READ_ENCODER2::
	.dbline -1
	.dbline 292
; }
; 
; /****************************************************************/
; unsigned char READ_ENCODER2(void)
; {
	.dbline 297
; 	 unsigned char i;
; 	 
; 	  /* Read Porte pins */
; 
; 	 i = PINE;
	in R16,0x1
	.dbline 299
; 	 
; 	 return i;
	.dbline -2
L76:
	.dbline 0 ; func end
	ret
	.dbsym r i 16 c
	.dbend
	.dbfunc e DEBOUNCE_ENCODER2 _DEBOUNCE_ENCODER2 fV
	.even
_DEBOUNCE_ENCODER2::
	.dbline -1
	.dbline 303
; }	
; /**************************************************************/
; void DEBOUNCE_ENCODER2(void)
; {
	.dbline 304
;  if (release2 == 1){
	lds R24,_release2
	cpi R24,1
	brne L78
X15:
	.dbline 304
	.dbline 305
;  	if (switch2_counter < SWITCH2_DEBOUNCE)
	lds R24,_switch2_counter
	cpi R24,255
	brsh L80
X16:
	.dbline 306
; 	   ++switch2_counter;
	subi R24,255    ; addi 1
	sts _switch2_counter,R24
	xjmp L81
L80:
	.dbline 307
; 	else{
	.dbline 308
; 		switch2_counter = 0;
	clr R2
	sts _switch2_counter,R2
	.dbline 309
; 		release2 = 0;
	sts _release2,R2
	.dbline 310
; 		switch2 = 0;
	clr R3
	sts _switch2+1,R3
	sts _switch2,R2
	.dbline 311
; 		}
L81:
	.dbline 312
; 	}
L78:
	.dbline -2
L77:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e SHAFT_ENCODER2 _SHAFT_ENCODER2 fV
	.even
_SHAFT_ENCODER2::
	.dbline -1
	.dbline 316
; }
; /*****************************************************************/
; void SHAFT_ENCODER2(void)
; {
	.dbline 317
;  encoder2_data = READ_SHAFT_ENCODER2();		 //read the encoder pins
	xcall _READ_SHAFT_ENCODER2
	sts _encoder2_data,R16
	.dbline 318
;  TRANSLATE_SHAFT_ENCODER2(encoder2_data); //this routine translates the encoder data
	xcall _TRANSLATE_SHAFT_ENCODER2
	.dbline 319
;  PROCESS_SHAFT_ENCODER2(shaft_encoder2); //this routine processes the shaft encoder data
	lds R16,_shaft_encoder2
	xcall _PROCESS_SHAFT_ENCODER2
	.dbline -2
L82:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e READ_SHAFT_ENCODER2 _READ_SHAFT_ENCODER2 fc
;              i -> R16
	.even
_READ_SHAFT_ENCODER2::
	.dbline -1
	.dbline 324
; }
; 		
; /*****************************************************************/
; unsigned char READ_SHAFT_ENCODER2(void)
; {
	.dbline 329
; 	 unsigned char i;
; 	 
; 	  /* Read Portd pins */
; 
; 	 i = PIND;
	in R16,0x10
	.dbline 331
; 	 
; 	 return i;
	.dbline -2
L83:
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
	.dbline 335
; }	 	
; /**************************************************************/
; void TRANSLATE_SHAFT_ENCODER2(unsigned char encoder2)
; {
	.dbline 336
; 	 switch (encoder2 & 0x03){
	mov R20,R16
	clr R21
	andi R20,3
	andi R21,0
	cpi R20,0
	cpc R20,R21
	breq L88
X17:
	cpi R20,1
	ldi R30,0
	cpc R21,R30
	breq L90
X18:
	cpi R20,2
	ldi R30,0
	cpc R21,R30
	breq L89
X19:
	xjmp L85
L88:
	.dbline 338
; 	 	case 0:
; 	 		 shaft_encoder2 = 0;	   // encoder2 switch is pressed
	clr R2
	sts _shaft_encoder2,R2
	.dbline 339
; 			 break;
	xjmp L86
L89:
	.dbline 341
; 	 	case 2:
; 	 		 shaft_encoder2 = 1;
	ldi R24,1
	sts _shaft_encoder2,R24
	.dbline 342
; 			 break;
	xjmp L86
L90:
	.dbline 344
; 	 	case 1:
; 	 		 shaft_encoder2 = 2;
	ldi R24,2
	sts _shaft_encoder2,R24
	.dbline 345
; 			 break;
	xjmp L86
L85:
	.dbline 347
; 	 	default:
; 	 		 shaft_encoder2 = 3;
	ldi R24,3
	sts _shaft_encoder2,R24
	.dbline 348
; 		}	
L86:
	.dbline -2
L84:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r encoder2 16 c
	.dbend
	.dbfunc e PROCESS_SHAFT_ENCODER2 _PROCESS_SHAFT_ENCODER2 fV
	.area  func_lit(rom, con, rel)
L126:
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
	.word `L123
	.word `L124
	.word `L125
	.area text(rom, con, rel)
;          shaft -> R16
	.even
_PROCESS_SHAFT_ENCODER2::
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 353
; }		
; 
; /***************************************************************/
; void PROCESS_SHAFT_ENCODER2(unsigned char shaft)
; {
	.dbline 357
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
	xjmp L92
X23:
X20:
	ldi R24,30
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brge X24
	xjmp L92
X24:
X21:
	ldi R24,<L126
	ldi R25,>L126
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
	.dbfile S:\Ali\AMS81\V2120\mode5\common.c
	.dbline 357
L95:
	.dbline 359
; 	 case 0:
; 	 	  encoder_state2 = 0;
	clr R2
	sts _encoder_state2,R2
	.dbline 360
; 		  break;
	xjmp L93
L96:
	.dbline 362
; 	 case 1:
; 	 	  encoder_state2 = 20;
	ldi R24,20
	sts _encoder_state2,R24
	.dbline 363
; 		  break;
	xjmp L93
L97:
	.dbline 365
; 	 case 2: 
; 	 	  encoder_state2 = 8;
	ldi R24,8
	sts _encoder_state2,R24
	.dbline 366
; 		  encoder_action2 = 1;
	ldi R24,1
	sts _encoder_action2,R24
	.dbline 368
; 		  //SIEMENS8_lcd_display(line3);
; 	   	  break;
	xjmp L93
L98:
	.dbline 370
; 	 case 3:
; 	 	  encoder_state2 = 0;
	clr R2
	sts _encoder_state2,R2
	.dbline 371
; 		  break;
	xjmp L93
L99:
	.dbline 375
; 
; 
; 	 case 4:
; 	 	  encoder_state2 = 0;
	clr R2
	sts _encoder_state2,R2
	.dbline 376
; 		  break;
	xjmp L93
L100:
	.dbline 378
; 	 case 5:
; 	 	  encoder_state2 = 4;
	ldi R24,4
	sts _encoder_state2,R24
	.dbline 379
; 		  break;
	xjmp L93
L101:
	.dbline 381
; 	 case 6:
; 	 	  encoder_state2 = 4;
	ldi R24,4
	sts _encoder_state2,R24
	.dbline 382
; 		  break;
	xjmp L93
L102:
	.dbline 384
; 	 case 7:
; 	 	  encoder_state2 = 28;
	ldi R24,28
	sts _encoder_state2,R24
	.dbline 385
; 		  break;
	xjmp L93
L103:
	.dbline 389
; 
; 
; 	 case 8:
; 	 	  encoder_state2 = 16;
	ldi R24,16
	sts _encoder_state2,R24
	.dbline 390
; 		  break;
	xjmp L93
L104:
	.dbline 392
; 	 case 9:
; 	 	  encoder_state2 = 8;
	ldi R24,8
	sts _encoder_state2,R24
	.dbline 393
; 		  break;
	xjmp L93
L105:
	.dbline 395
; 	 case 10:
; 	 	  encoder_state2 = 8;
	ldi R24,8
	sts _encoder_state2,R24
	.dbline 396
; 		  break;
	xjmp L93
L106:
	.dbline 398
; 	 case 11:
; 	 	  encoder_state2 = 12;
	ldi R24,12
	sts _encoder_state2,R24
	.dbline 399
; 		  break;
	xjmp L93
L107:
	.dbline 403
; 
; 
; 	 case 12:
; 	 	  encoder_state2 = 12;
	ldi R24,12
	sts _encoder_state2,R24
	.dbline 404
; 		  break;
	xjmp L93
L108:
	.dbline 406
; 	 case 13:
; 	 	  encoder_state2 = 4;
	ldi R24,4
	sts _encoder_state2,R24
	.dbline 407
; 		  break;
	xjmp L93
L109:
	.dbline 409
; 	 case 14:
; 	 	  encoder_state2 = 24;
	ldi R24,24
	sts _encoder_state2,R24
	.dbline 410
; 		  break;
	xjmp L93
L110:
	.dbline 412
; 	 case 15:
; 	 	  encoder_state2 = 12;
	ldi R24,12
	sts _encoder_state2,R24
	.dbline 413
; 		  break;
	xjmp L93
L111:
	.dbline 417
; 
; 
; 	 case 16:
; 	 	  encoder_state2 = 16;
	ldi R24,16
	sts _encoder_state2,R24
	.dbline 418
; 		  break;
	xjmp L93
L112:
	.dbline 420
; 	 case 17:
; 	 	  encoder_state2 = 20;
	ldi R24,20
	sts _encoder_state2,R24
	.dbline 421
; 		  encoder_action2 = 2;
	ldi R24,2
	sts _encoder_action2,R24
	.dbline 423
; 		  //SIEMENS8_lcd_display(line1);
; 	   	  break;
	xjmp L93
L113:
	.dbline 425
; 	 case 18:
; 	 	  encoder_state2 = 8;
	ldi R24,8
	sts _encoder_state2,R24
	.dbline 426
; 		  break;
	xjmp L93
L114:
	.dbline 428
; 	 case 19:
; 	 	  encoder_state2 = 16;
	ldi R24,16
	sts _encoder_state2,R24
	.dbline 429
; 		  break;
	xjmp L93
L115:
	.dbline 433
; 
; 
; 	 case 20:
; 	 	  encoder_state2 = 0;
	clr R2
	sts _encoder_state2,R2
	.dbline 434
; 		  break;
	xjmp L93
L116:
	.dbline 436
; 	 case 21:
; 	 	  encoder_state2 = 20;
	ldi R24,20
	sts _encoder_state2,R24
	.dbline 437
; 		  break;
	xjmp L93
L117:
	.dbline 439
; 	 case 22:
; 	 	  encoder_state2 = 20;
	ldi R24,20
	sts _encoder_state2,R24
	.dbline 440
; 		  break;
	xjmp L93
L118:
	.dbline 442
; 	 case 23:
; 	 	  encoder_state2 = 28;
	ldi R24,28
	sts _encoder_state2,R24
	.dbline 443
; 		  break;
	xjmp L93
L119:
	.dbline 447
; 
; 
; 	 case 24:
; 	 	  encoder_state2 = 16;
	ldi R24,16
	sts _encoder_state2,R24
	.dbline 448
; 		  break;
	xjmp L93
L120:
	.dbline 450
; 	 case 25:
; 	 	  encoder_state2 = 24;
	ldi R24,24
	sts _encoder_state2,R24
	.dbline 451
; 		  break;
	xjmp L93
L121:
	.dbline 453
; 	 case 26:
; 	 	  encoder_state2 = 24;
	ldi R24,24
	sts _encoder_state2,R24
	.dbline 454
; 		  break;
	xjmp L93
L122:
	.dbline 456
; 	 case 27:
; 	 	  encoder_state2 = 12;
	ldi R24,12
	sts _encoder_state2,R24
	.dbline 457
; 		  break;
	xjmp L93
L123:
	.dbline 461
; 
; 
; 	 case 28:
; 	 	  encoder_state2 = 28;
	ldi R24,28
	sts _encoder_state2,R24
	.dbline 462
; 		  break;
	xjmp L93
L124:
	.dbline 464
; 	 case 29:
; 	 	  encoder_state2 = 4;
	ldi R24,4
	sts _encoder_state2,R24
	.dbline 465
; 		  break;
	xjmp L93
L125:
	.dbline 467
; 	 case 30:
; 	 	  encoder_state2 = 24;
	ldi R24,24
	sts _encoder_state2,R24
	.dbline 468
; 		  break;
	xjmp L93
L92:
	.dbline 470
; 	 default:
; 	 	  encoder_state2 = 28;
	ldi R24,28
	sts _encoder_state2,R24
	.dbline 471
; 	}
L93:
	.dbline 472
;  encoder_state2_fine = encoder_state2;
	lds R2,_encoder_state2
	sts _encoder_state2_fine,R2
	.dbline -2
L91:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r shaft 16 c
	.dbend
	.area bss(ram, con, rel)
	.dbfile S:\Ali\AMS81\V2120\mode5\common.c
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
