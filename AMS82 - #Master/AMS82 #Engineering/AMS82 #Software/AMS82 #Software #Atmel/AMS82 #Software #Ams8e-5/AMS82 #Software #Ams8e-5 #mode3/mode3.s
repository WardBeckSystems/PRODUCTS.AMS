	.module mode3.c
	.area text(rom, con, rel)
	.dbfile H:\AMS8\AMS82\Software\Atmel\Ams8e-5\mode3\mode3.c
	.dbfunc e MODE3_PUSHBUTTON _MODE3_PUSHBUTTON fV
;           data -> R20
	.even
_MODE3_PUSHBUTTON::
	xcall push_gset2
	mov R20,R16
	.dbline -1
	.dbline 221
; #include <iom128v.h>	//The ATMEGA128 header file supplied by ICC AVR
; #include <macros.h>		//The Asm-to-C header file for common functions such as NOP, WDR etc.
; #include <eeprom.h>		//The EEPROM read and write functions
; 
; #define AES75						1
; #define AES110						2
; #define ANALOG						3
; #define SDI12						4
; #define SDI34						5
; #define ASSIGNS						0
; #define INTERNAL					0
; #define HD							0
; #define SD							1
; 
; #define NO							0
; #define YES							1
; 
; #define SET1_ANALOG					10
; #define SET1_AES75					11
; #define SET1_AES110					12
; #define SET1_SDI12					13
; #define SET1_SDI34					14
; #define SET2_ANALOG					15
; #define SET2_AES75					16
; #define SET2_AES110					17
; #define SET2_SDI12					18
; #define SET2_SDI34					19
; #define SET3_ANALOG					20
; #define SET3_AES75					21
; #define SET3_AES110					22
; #define SET3_SDI12					23
; #define SET3_SDI34					24
; 
; #define SET1						1
; #define SET2						2
; #define SET3						3
; #define SET4						4
; 
; #define MODE1				 1
; #define MODE2				 2
; #define MODE3				 3
; #define MODE4				 4
; #define MODE5				 5
; 
; #define LEFT						0
; #define RIGHT						1
; #define LEFT_AND_RIGHT				2
; #define LEFT_PLUS_RIGHT				3
; #define LEFT_AND_RIGHT_OFF			255
; #define NOT_APPLICABLE				255
; 
; /* parameters for optrex characters */
; 
; #define chA	  	  		 			0x41
; #define chB	  	  		 			0x42
; #define chC	  	  		 			0x43
; #define chD	  	  		 			0x44
; #define chE  	  		 			0x45
; #define chF	  	  		 			0x46
; #define chG	  	  		 			0x47
; #define chH	  	  		 			0x48
; #define chI	  	  		 			0x49
; #define chJ	  	  		 			0x4A
; #define chK	  	  		 			0x4B
; #define chL	  	  		 			0x4C
; #define chM	  	  		 			0x4D
; #define chN	  	  		 			0x4E
; #define chO	  	  		 			0x4F
; #define chP  	  		 			0x50
; #define chQ	  	  		 			0x51
; #define chR	  	  		 			0x52
; #define chS	  	  		 			0x53
; #define chT	  	  		 			0x54
; #define chU	  	  		 			0x55
; #define chV	  	  		 			0x56
; #define chW	  	  		 			0x57
; #define chX	  	  		 			0x58
; #define chY	  	  		 			0x59
; #define chZ	  	  		 			0x5A
; 
; #define cha	  	  		 			0x61
; #define chb	  	  		 			0x62
; #define chc	  	  		 			0x63
; #define chd	  	  		 			0x64
; #define che	  	  		 			0x65
; #define chf	  	  		 			0x66
; #define chg	  	  		 			0x67
; #define chh	  	  		 			0x68
; #define chi	  	  		 			0x69
; #define chj	  	  		 			0x6A
; #define chk	  	  		 			0x6B
; #define chl	  	  		 			0x6C
; #define chm	  	  		 			0x6D
; #define chn	  	  		 			0x6E
; #define cho	  	  		 			0x6F
; #define chp	  	  		 			0x70
; #define chq	  	  		 			0x71
; #define chr	  	  		 			0x72
; #define chs	  	  		 			0x73
; #define cht	  	  		 			0x74
; #define chu	  	  		 			0x75
; #define chv	  	  		 			0x76
; #define chw	  	  		 			0x77
; #define chx	  	  		 			0x78
; #define chy	  	  		 			0x79
; #define chz	  	  		 			0x7A
; 
; #define NO0							0x30
; #define NO1							0x31
; #define NO2							0x32
; #define NO3							0x33
; #define NO4							0x34
; #define NO5							0x35
; #define NO6							0x36
; #define NO7							0x37
; #define NO8							0x38
; #define NO9							0x39
; 
; #define SPACE						0x20
; #define NULL						0x00
; #define DASH						0x2D
; #define F_SLASH						0x2F
; #define PLUS						0x2B
; #define OMEGA						0x12
; 
; #define INFORMATION_SCREEN			0
; #define SOURCE_SCREEN				1
; #define PRESET_SCREEN				3
; #define VOLUME_SCREEN				10
; #define LEFT_MIX_SCREEN				11
; #define RIGHT_MIX_SCREEN			12
; #define VOICE_OVER_SCREEN			13
; 
; #define PRESET_MASK			 0xA9
; 
; #define PRESETA						0
; #define PRESETB						1
; #define PRESETC						2
; #define PRESETD						3
; #define NO_PRESET					255
; 
; #define SYSTEM_SETUP_SCREEN			100
; #define SETUP_SCREEN				101
; #define INPUT_SCREEN				102
; #define ASSIGN_SETUP_SCREEN			103
; #define VERSION_SCREEN				104
; #define EXIT_SCREEN					105
; 
; #define NO_ACTIVITY_THRESHOLD   10000
; #define CHANGE_COMMUNICATION_THRESHOLD   1000
; 
; #define Audio_Offset 		 0
; #define Preset_Offset		 7
; 
; extern unsigned char mode5_input_source;
; extern unsigned char source;
; extern unsigned char aes75_enabled, aes110_enabled, analog_enabled;
; extern unsigned char sdi12_enabled, sdi34_enabled;
; extern unsigned char inputs_enabled;
; extern unsigned char refresh;
; extern unsigned char screen, screen_display;
; extern unsigned char audio_source_max, audio_source_min;
; extern unsigned char analog_available;
; extern unsigned char mode;
; extern unsigned char mode5_setup;
; extern unsigned char input_refresh;
; extern unsigned int activity_counter;
; extern unsigned char communication_mode;
; extern unsigned char preset;
; extern unsigned char input;
; extern unsigned char preset_tally;
; extern unsigned char input_number;
; extern unsigned char preset_selector;
; extern unsigned int communication_monitor_counter;
; extern unsigned char preset_index;
; extern unsigned char command1, command2;
; extern unsigned char mix_channelsA_Ldata;
; extern unsigned char mix_channelsB_Ldata;
; extern unsigned char mix_channelsC_Ldata;
; extern unsigned char mix_channelsD_Ldata;
; extern unsigned char mix_channelsA_Rdata;
; extern unsigned char mix_channelsB_Rdata;
; extern unsigned char mix_channelsC_Rdata;
; extern unsigned char mix_channelsD_Rdata;
; extern unsigned char user_change;
; extern unsigned char s_input_number;
; extern unsigned char information_refresh;
; extern unsigned char communication_refresh;
; extern unsigned char HD_SD;
; extern unsigned char voiceover, voiceover_tally;
; 
; extern void STORE_MIX_CHANNELS_VALUESA_L(unsigned char data1);
; extern void STORE_MIX_CHANNELS_VALUESB_L(unsigned char data1);
; extern void STORE_MIX_CHANNELS_VALUESC_L(unsigned char data1);
; extern void STORE_MIX_CHANNELS_VALUESD_L(unsigned char data1);
; 
; extern void STORE_MIX_CHANNELS_VALUESA_R(unsigned char data1);
; extern void STORE_MIX_CHANNELS_VALUESB_R(unsigned char data1);
; extern void STORE_MIX_CHANNELS_VALUESC_R(unsigned char data1);
; extern void STORE_MIX_CHANNELS_VALUESD_R(unsigned char data1);
; 
; extern void REFRESH_MIX_OUTPUT_LEDSA_L(void);
; extern void REFRESH_MIX_OUTPUT_LEDSB_L(void);
; extern void REFRESH_MIX_OUTPUT_LEDSC_L(void);
; extern void REFRESH_MIX_OUTPUT_LEDSD_L(void);
; 
; extern void REFRESH_MIX_OUTPUT_LEDSA_R(void);
; extern void REFRESH_MIX_OUTPUT_LEDSB_R(void);
; extern void REFRESH_MIX_OUTPUT_LEDSC_R(void);
; extern void REFRESH_MIX_OUTPUT_LEDSD_R(void);
; 
; extern void SAVE_INPUT_SOURCE_INFORMATION(void);
; extern void PROCESS_AUDIO_SOURCE(unsigned char audio_source1);
; extern void PROCESS_PRESET_SOURCES(void);
; extern unsigned char OUTPUT_LEDS(unsigned char data, unsigned char mask);
; 
; void MODE3_PUSHBUTTON(unsigned char data);
; 
; /***************************************************************/
; void MODE3_PUSHBUTTON(unsigned char data)
; {
	.dbline 223
;  //else if (mode == MODE3){
;   if (input_refresh == YES){
	lds R24,_input_refresh
	cpi R24,1
	breq X2
	xjmp L2
X2:
	.dbline 223
	.dbline 224
;  	switch (screen){
	lds R22,_screen
	clr R23
	cpi R22,11
	ldi R30,0
	cpc R23,R30
	brne X3
	xjmp L80
X3:
	cpi R22,12
	ldi R30,0
	cpc R23,R30
	brne X4
	xjmp L93
X4:
	cpi R22,13
	ldi R30,0
	cpc R23,R30
	brne X5
	xjmp L32
X5:
	ldi R24,13
	ldi R25,0
	cp R24,R22
	cpc R25,R23
	brlt L127
L126:
	cpi R22,1
	ldi R30,0
	cpc R23,R30
	breq L7
	cpi R22,3
	ldi R30,0
	cpc R23,R30
	brne X6
	xjmp L57
X6:
	xjmp L4
L127:
	cpi R22,100
	ldi R30,0
	cpc R23,R30
	brne X7
	xjmp L5
X7:
	cpi R22,101
	ldi R30,0
	cpc R23,R30
	brne X8
	xjmp L5
X8:
	cpi R22,103
	ldi R30,0
	cpc R23,R30
	brne X9
	xjmp L5
X9:
	cpi R22,104
	ldi R30,0
	cpc R23,R30
	brne X10
	xjmp L5
X10:
	xjmp L4
X0:
	.dbline 224
L7:
	.dbline 227
; 	case SOURCE_SCREEN:			// different source inputs
; 		 //screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 activity_counter = 0;		//reset the counter for supplementary screens
	clr R2
	clr R3
	sts _activity_counter+1,R3
	sts _activity_counter,R2
	.dbline 229
; 		 
; 		 communication_monitor_counter = 0;
	sts _communication_monitor_counter+1,R3
	sts _communication_monitor_counter,R2
	.dbline 230
; 		 communication_mode = SOURCE_SCREEN;
	ldi R24,1
	sts _communication_mode,R24
	.dbline 233
; 		 	
; 		 // as you enter the screen assume voiceover is activated until deactivated by input 4
; 		 input |= 0x06;	 	 		// turn on input 1 and 2
	lds R24,_input
	ori R24,6
	sts _input,R24
	.dbline 234
; 		 if (voiceover == YES)		
	lds R24,_voiceover
	cpi R24,1
	brne L8
	.dbline 235
; 		 	input |= 0x40;	  		// turn on input 4
	lds R24,_input
	ori R24,64
	sts _input,R24
L8:
	.dbline 237
; 			
;  		 if ((data & 0x02) != 0){ 	// input 4
	sbrs R20,1
	rjmp L10
	.dbline 237
	.dbline 238
;  	   	 	screen = VOICE_OVER_SCREEN;	 //next time in go to voiceover screen
	ldi R24,13
	sts _screen,R24
	.dbline 239
; 		 	screen_display = VOICE_OVER_SCREEN;	 // display the voiceover screen
	sts _screen_display,R24
	.dbline 240
;  	   	 	refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 241
; 			activity_counter = 0;
	clr R2
	clr R3
	sts _activity_counter+1,R3
	sts _activity_counter,R2
	.dbline 243
; 			
; 			communication_monitor_counter = 0;
	sts _communication_monitor_counter+1,R3
	sts _communication_monitor_counter,R2
	.dbline 244
; 		 	communication_mode = VOICE_OVER_SCREEN;
	ldi R24,13
	sts _communication_mode,R24
	.dbline 246
; 		 
; 			if (voiceover == YES){
	lds R24,_voiceover
	cpi R24,1
	brne L12
	.dbline 246
	.dbline 247
; 			   input &= ~0x40;	  	// turn off input 4
	lds R24,_input
	andi R24,191
	sts _input,R24
	.dbline 248
; 			   voiceover = NO;
	sts _voiceover,R2
	.dbline 249
; 			   voiceover_tally = 0;
	sts _voiceover_tally,R2
	.dbline 250
; 			   }
	xjmp L13
L12:
	.dbline 251
; 			else if (voiceover == NO){
	lds R2,_voiceover
	tst R2
	brne L14
	.dbline 251
	.dbline 252
; 			   input |= 0x40;  	    // turn on input 4
	lds R24,_input
	ori R24,64
	sts _input,R24
	.dbline 253
; 			   voiceover = YES;
	ldi R24,1
	sts _voiceover,R24
	.dbline 254
; 			   voiceover_tally = 0x40;
	ldi R24,64
	sts _voiceover_tally,R24
	.dbline 255
; 			   }
L14:
L13:
	.dbline 256
; 		 }
L10:
	.dbline 295
; /* 		 if ((data & 0x08) != 0){ 	// input 3
;  	   	 	preset = 0;
; 		    input &= ~0xA9;
; 		    preset_tally = 0;  				 // clear presets
; 			
; 			if ((input & 0x10) == 0){
; 			   input |= 0x10;	 // turn on input 3
; 			   input &= ~0x46;	 // turn off input 1,2 and 4
; 			   input_number = NO3;
; 			}
; 		  }
;  		 if ((data & 0x20) != 0){ 	// input 2
; 		 	preset = 0;
; 		    input &= ~0xA9;
; 		    preset_tally = 0;  				 // clear presets
; 			
; 			if ((input & 0x04) == 0){
; 			   input |= 0x04;	 // turn on input 2
; 			   input &= ~0x02;	 // turn off input 1
; 			   input_number = NO2;
; 			}
; 		 }
;  		 if ((data & 0x40) != 0){ 	// input 1
; 		 	preset = 0;
; 		    input &= ~0xA9;
; 		    preset_tally = 0;  				 // clear presets
; 			
; 			if ((input & 0x02) == 0){
; 			   input |= 0x02;	 // turn on input 1
; 			   input &= ~ 0x04;	 // turn off input 2
; 			   input_number = NO1;
; 			}
; 		 }*/
;  		 
; 		 // PRESET CHANGES
; 		 
; 		 //if (format > PCM){
; 		    
; 			if ((data & 0x01) != 0){	 // preset D
	sbrs R20,0
	rjmp L16
	.dbline 295
	.dbline 296
; 		 	   screen = PRESET_SCREEN;	 //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 297
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 300
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 302
; 		 
; 			   if ((input & 0x80) == 0){
	lds R2,_input
	sbrc R2,7
	rjmp L18
	.dbline 302
	.dbline 303
; 			   	  input |=  0x80;	  	 // turn on preset D
	mov R24,R2
	ori R24,128
	sts _input,R24
	.dbline 304
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 305
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 306
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 307
; 			   	  }
L18:
	.dbline 308
; 		 	}
L16:
	.dbline 309
; 		 	if ((data & 0x04) != 0){ 	// preset C
	sbrs R20,2
	rjmp L20
	.dbline 309
	.dbline 310
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 311
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 314
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 316
; 		 
; 			   if ((input & 0x20) == 0){
	lds R2,_input
	sbrc R2,5
	rjmp L22
	.dbline 316
	.dbline 317
; 			   	  input |=  0x20;	  	 // turn on preset C
	mov R24,R2
	ori R24,32
	sts _input,R24
	.dbline 318
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 319
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 320
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 321
; 			   	  }
L22:
	.dbline 322
; 		 	}
L20:
	.dbline 323
; 		 	if ((data & 0x10) != 0){ 	// preset B
	sbrs R20,4
	rjmp L24
	.dbline 323
	.dbline 324
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 325
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 328
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 330
; 		 
; 			   if ((input & 0x08) == 0){
	lds R2,_input
	sbrc R2,3
	rjmp L26
	.dbline 330
	.dbline 331
; 			   	  input |=  0x08;	  	 // turn on preset B
	mov R24,R2
	ori R24,8
	sts _input,R24
	.dbline 332
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 333
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 334
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 335
; 			   	  }
L26:
	.dbline 336
; 		 	}
L24:
	.dbline 337
; 		 	if ((data & 0x80) != 0){ 	// preset A
	sbrs R20,7
	rjmp L28
	.dbline 337
	.dbline 338
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 339
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 342
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 344
; 		 
; 			   if ((input & 0x01) == 0){
	lds R2,_input
	sbrc R2,0
	rjmp L30
	.dbline 344
	.dbline 345
; 			   	  input |=  0x01;	  	 // turn on preset A
	mov R24,R2
	ori R24,1
	sts _input,R24
	.dbline 346
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 347
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 348
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 349
; 			   	  }
L30:
	.dbline 350
; 		    }
L28:
	.dbline 359
; 		 //}
; 		 /*else{	  // if the format is PCM or NO LOCK, the presets are not applicable
; 		   	//information_refresh = YES; // send preset information
; 		 	input &= ~0xA9;    	 // turn off input A-D
; 			preset = 0;
; 			preset_tally = input & PRESET_MASK;
; 			}*/   	
; 			
; 		 SAVE_INPUT_SOURCE_INFORMATION();
	xcall _SAVE_INPUT_SOURCE_INFORMATION
	.dbline 360
; 		 break;
	xjmp L5
L32:
	.dbline 364
; 		 
; 	case VOICE_OVER_SCREEN:			// different source inputs
; 		 // as you enter the screen assume voiceover is activated until deactivated by input 4
; 		 input |= 0x06;	 	 		// turn on input 1 and 2
	lds R24,_input
	ori R24,6
	sts _input,R24
	.dbline 365
; 		 if (voiceover == YES)		
	lds R24,_voiceover
	cpi R24,1
	brne L33
	.dbline 366
; 		 	input |= 0x40;	  		// turn on input 4
	lds R24,_input
	ori R24,64
	sts _input,R24
L33:
	.dbline 368
; 			
;  		 if ((data & 0x02) != 0){ 	// input 4
	sbrs R20,1
	rjmp L35
	.dbline 368
	.dbline 369
;  	   	 	screen = VOICE_OVER_SCREEN;	 //next time in go to voiceover screen
	ldi R24,13
	sts _screen,R24
	.dbline 370
; 		 	screen_display = VOICE_OVER_SCREEN;	 // display the voiceover screen
	sts _screen_display,R24
	.dbline 371
;  	   	 	refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 372
; 			activity_counter = 0;
	clr R2
	clr R3
	sts _activity_counter+1,R3
	sts _activity_counter,R2
	.dbline 374
; 		    
; 			communication_mode = VOICE_OVER_SCREEN;
	ldi R24,13
	sts _communication_mode,R24
	.dbline 375
; 		    communication_monitor_counter = 0;
	sts _communication_monitor_counter+1,R3
	sts _communication_monitor_counter,R2
	.dbline 377
; 		 
; 			if (voiceover == YES){
	lds R24,_voiceover
	cpi R24,1
	brne L37
	.dbline 377
	.dbline 378
; 			   input &= ~0x40;	  	// turn off input 4
	lds R24,_input
	andi R24,191
	sts _input,R24
	.dbline 379
; 			   voiceover = NO;
	sts _voiceover,R2
	.dbline 380
; 			   voiceover_tally = 0;
	sts _voiceover_tally,R2
	.dbline 381
; 			   }
	xjmp L38
L37:
	.dbline 382
; 			else if (voiceover == NO){
	lds R2,_voiceover
	tst R2
	brne L39
	.dbline 382
	.dbline 383
; 			   input |= 0x40;  	    // turn on input 4
	lds R24,_input
	ori R24,64
	sts _input,R24
	.dbline 384
; 			   voiceover = YES;
	ldi R24,1
	sts _voiceover,R24
	.dbline 385
; 			   voiceover_tally = 0x40;
	ldi R24,64
	sts _voiceover_tally,R24
	.dbline 386
; 			   }
L39:
L38:
	.dbline 387
; 		 }
L35:
	.dbline 426
; /* 		 if ((data & 0x08) != 0){ 	// input 3
;  	   	 	preset = 0;
; 		    input &= ~0xA9;
; 		    preset_tally = 0;  				 // clear presets
; 			
; 			if ((input & 0x10) == 0){
; 			   input |= 0x10;	 // turn on input 3
; 			   input &= ~0x46;	 // turn off input 1,2 and 4
; 			   input_number = NO3;
; 			}
; 		  }
;  		 if ((data & 0x20) != 0){ 	// input 2
; 		 	preset = 0;
; 		    input &= ~0xA9;
; 		    preset_tally = 0;  				 // clear presets
; 			
; 			if ((input & 0x04) == 0){
; 			   input |= 0x04;	 // turn on input 2
; 			   input &= ~0x02;	 // turn off input 1
; 			   input_number = NO2;
; 			}
; 		 }
;  		 if ((data & 0x40) != 0){ 	// input 1
; 		 	preset = 0;
; 		    input &= ~0xA9;
; 		    preset_tally = 0;  				 // clear presets
; 			
; 			if ((input & 0x02) == 0){
; 			   input |= 0x02;	 // turn on input 1
; 			   input &= ~ 0x04;	 // turn off input 2
; 			   input_number = NO1;
; 			}
; 		 }*/
;  		 
; 		 // PRESET CHANGES
; 		 
; 		 //if (format > PCM){
; 		    
; 			if ((data & 0x01) != 0){	 // preset D
	sbrs R20,0
	rjmp L41
	.dbline 426
	.dbline 427
; 		 	   screen = PRESET_SCREEN;	 //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 428
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 431
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 433
; 		       
; 			   if ((input & 0x80) == 0){
	lds R2,_input
	sbrc R2,7
	rjmp L43
	.dbline 433
	.dbline 434
; 			   	  input |=  0x80;	  	 // turn on preset D
	mov R24,R2
	ori R24,128
	sts _input,R24
	.dbline 435
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 436
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 437
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 438
; 			   	  }
L43:
	.dbline 439
; 		 	}
L41:
	.dbline 440
; 		 	if ((data & 0x04) != 0){ 	// preset C
	sbrs R20,2
	rjmp L45
	.dbline 440
	.dbline 441
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 442
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 445
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 447
; 		       
; 			   if ((input & 0x20) == 0){
	lds R2,_input
	sbrc R2,5
	rjmp L47
	.dbline 447
	.dbline 448
; 			   	  input |=  0x20;	  	 // turn on preset C
	mov R24,R2
	ori R24,32
	sts _input,R24
	.dbline 449
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 450
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 451
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 452
; 			   	  }
L47:
	.dbline 453
; 		 	}
L45:
	.dbline 454
; 		 	if ((data & 0x10) != 0){ 	// preset B
	sbrs R20,4
	rjmp L49
	.dbline 454
	.dbline 455
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 456
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 459
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 461
; 		       
; 			   if ((input & 0x08) == 0){
	lds R2,_input
	sbrc R2,3
	rjmp L51
	.dbline 461
	.dbline 462
; 			   	  input |=  0x08;	  	 // turn on preset B
	mov R24,R2
	ori R24,8
	sts _input,R24
	.dbline 463
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 464
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 465
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 466
; 			   	  }
L51:
	.dbline 467
; 		 	}
L49:
	.dbline 468
; 		 	if ((data & 0x80) != 0){ 	// preset A
	sbrs R20,7
	rjmp L53
	.dbline 468
	.dbline 469
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 470
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 473
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 475
; 		       
; 			   if ((input & 0x01) == 0){
	lds R2,_input
	sbrc R2,0
	rjmp L55
	.dbline 475
	.dbline 476
; 			   	  input |=  0x01;	  	 // turn on preset A
	mov R24,R2
	ori R24,1
	sts _input,R24
	.dbline 477
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 478
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 479
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 480
; 			   	  }
L55:
	.dbline 481
; 		    }
L53:
	.dbline 490
; 		 //}
; 		 /*else{	  // if the format is PCM or NO LOCK, the presets are not applicable
; 		   	//information_refresh = YES; // send preset information
; 		 	input &= ~0xA9;    	 // turn off input A-D
; 			preset = 0;
; 			preset_tally = input & PRESET_MASK;
; 			}  	*/
; 			
; 		 SAVE_INPUT_SOURCE_INFORMATION();
	xcall _SAVE_INPUT_SOURCE_INFORMATION
	.dbline 491
; 		 break;
	xjmp L5
L57:
	.dbline 493
; 	case PRESET_SCREEN:			// different mix inputs
; 		 activity_counter = 0;
	clr R2
	clr R3
	sts _activity_counter+1,R3
	sts _activity_counter,R2
	.dbline 494
; 		 screen_display = PRESET_SCREEN;	 // display the source screen
	ldi R24,3
	sts _screen_display,R24
	.dbline 498
;  		 //refresh = YES;	   //you must update the screen to acknowledge the change
; 		 //information_refresh = YES; // send preset information
; 		 
; 		 communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 499
; 		 communication_monitor_counter = 0;
	sts _communication_monitor_counter+1,R3
	sts _communication_monitor_counter,R2
	.dbline 501
; 		       
;  		 if ((data & 0x01) != 0){	// preset D
	sbrs R20,0
	rjmp L58
	.dbline 501
	.dbline 502
;  	   	 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 503
; 		 	if ((input & 0x80) == 0){
	lds R2,_input
	sbrc R2,7
	rjmp L60
	.dbline 503
	.dbline 504
; 			   input |=  0x80;	  	 // turn on preset D
	mov R24,R2
	ori R24,128
	sts _input,R24
	.dbline 505
; 			   input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 506
; 			   preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 507
; 			   preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 508
; 			   }
L60:
	.dbline 509
; 		 }
L58:
	.dbline 510
;  		 if ((data & 0x04) != 0){ 	// preset C
	sbrs R20,2
	rjmp L62
	.dbline 510
	.dbline 511
;  	   	 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 512
; 		 	if ((input & 0x20) == 0){
	lds R2,_input
	sbrc R2,5
	rjmp L64
	.dbline 512
	.dbline 513
; 			   input |=  0x20;	  	 // turn on preset C
	mov R24,R2
	ori R24,32
	sts _input,R24
	.dbline 514
; 			   input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 515
; 			   preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 516
; 			   preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 517
; 			   }
L64:
	.dbline 518
; 		 }
L62:
	.dbline 519
;  		 if ((data & 0x10) != 0){ 	// preset B
	sbrs R20,4
	rjmp L66
	.dbline 519
	.dbline 520
;  	   	 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 521
; 		 	if ((input & 0x08) == 0){
	lds R2,_input
	sbrc R2,3
	rjmp L68
	.dbline 521
	.dbline 522
; 			   input |=  0x08;	  	 // turn on preset B
	mov R24,R2
	ori R24,8
	sts _input,R24
	.dbline 523
; 			   input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 524
; 			   preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 525
; 			   preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 526
; 			   }
L68:
	.dbline 527
; 		 }
L66:
	.dbline 528
;  		 if ((data & 0x80) != 0){ 	// preset A
	sbrs R20,7
	rjmp L70
	.dbline 528
	.dbline 529
;  	   	 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 530
; 		 	if ((input & 0x01) == 0){
	lds R2,_input
	sbrc R2,0
	rjmp L72
	.dbline 530
	.dbline 531
; 			   input |=  0x01;	  	 // turn on preset A
	mov R24,R2
	ori R24,1
	sts _input,R24
	.dbline 532
; 			   input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 533
; 			   preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 534
; 			   preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 535
; 			   }
L72:
	.dbline 536
; 		 }
L70:
	.dbline 539
; 		 
; 		 // SOURCE CHANGES
; 		 input |= 0x06;	 	 		// turn on input 1 and 2
	lds R24,_input
	ori R24,6
	sts _input,R24
	.dbline 541
; 		 
; 		 if ((data & 0x02) != 0){ 	// input 4
	sbrs R20,1
	rjmp L5
	.dbline 541
	.dbline 542
;  	   	 	screen = VOICE_OVER_SCREEN;	 //next time in go to voiceover screen
	ldi R24,13
	sts _screen,R24
	.dbline 543
; 		 	screen_display = VOICE_OVER_SCREEN;	 // display the voiceover screen
	sts _screen_display,R24
	.dbline 544
;  	   	 	activity_counter = 0;
	clr R2
	clr R3
	sts _activity_counter+1,R3
	sts _activity_counter,R2
	.dbline 545
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 547
; 		 	
; 			communication_mode = VOICE_OVER_SCREEN;
	ldi R24,13
	sts _communication_mode,R24
	.dbline 548
; 		    communication_monitor_counter = 0;
	sts _communication_monitor_counter+1,R3
	sts _communication_monitor_counter,R2
	.dbline 550
; 		 
; 			if (voiceover == YES){
	lds R24,_voiceover
	cpi R24,1
	brne L76
	.dbline 550
	.dbline 551
; 			   input &=  ~0x40;	 // turn off input 4
	lds R24,_input
	andi R24,191
	sts _input,R24
	.dbline 552
; 			   voiceover = NO;
	sts _voiceover,R2
	.dbline 553
; 			   voiceover_tally = 0;
	sts _voiceover_tally,R2
	.dbline 554
; 			   }
	xjmp L5
L76:
	.dbline 555
; 			else if (voiceover == NO){
	lds R2,_voiceover
	tst R2
	breq X11
	xjmp L5
X11:
	.dbline 555
	.dbline 556
; 			   input |= 0x40;  	 // turn on input 4
	lds R24,_input
	ori R24,64
	sts _input,R24
	.dbline 557
; 			   voiceover = YES;
	ldi R24,1
	sts _voiceover,R24
	.dbline 558
; 			   voiceover_tally = 0x40;
	ldi R24,64
	sts _voiceover_tally,R24
	.dbline 559
; 			   }
	.dbline 560
; 		 }
	.dbline 600
; /*		 if ((data & 0x08) != 0){ 	// input 3
;  	   	 	screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 	preset = 0;
; 		    input &= ~0xA9;
; 		    preset_tally = 0;  				 // clear presets
; 			
; 			if ((input & 0x10) == 0){
; 			   input |= 0x10;	 // turn on input 3
; 			   input &= ~0x46;	 // turn off input 1,2 and 4
; 			   input_number = NO3;
; 			   }
; 		  }
;  		 if ((data & 0x20) != 0){ 	// input 2
; 		 	screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 	preset = 0;
; 		    input &= ~0xA9;
; 		    preset_tally = 0;  				 // clear presets
; 			
; 			if ((input & 0x04) == 0){
; 			   input |= 0x04;	 // turn on input 2
; 			   input &= ~0x02;	 // turn off input 1
; 			   input_number = NO2;
; 			   }
; 		 }
;  		 if ((data & 0x40) != 0){ 	// input 1
; 		 	screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		    screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 	preset = 0;
; 		    input &= ~0xA9;
; 		    preset_tally = 0;  				 // clear presets
; 			
; 			if ((input & 0x02) == 0){
; 			   input |= 0x02;	 // turn on input 1
; 			   input &= ~ 0x04;	 // turn off input 2
; 			   input_number = NO1;
; 			   }
; 		 }*/
; 		 break;
	xjmp L5
L80:
	.dbline 603
; 	
; 	case LEFT_MIX_SCREEN:
; 		 refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 605
; 		 
; 		 communication_mode = LEFT_MIX_SCREEN;
	ldi R24,11
	sts _communication_mode,R24
	.dbline 607
; 		 
; 		 if (preset_index == PRESETA){
	lds R2,_preset_index
	tst R2
	brne L81
	.dbline 607
	.dbline 608
; 			STORE_MIX_CHANNELS_VALUESA_L(data);
	mov R16,R20
	xcall _STORE_MIX_CHANNELS_VALUESA_L
	.dbline 609
; 			REFRESH_MIX_OUTPUT_LEDSA_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSA_L
	.dbline 610
; 			command1 = mix_channelsA_Ldata;
	lds R2,_mix_channelsA_Ldata
	sts _command1,R2
	.dbline 611
; 			}
L81:
	.dbline 613
; 		 
; 		 if (preset_index == PRESETB){
	lds R24,_preset_index
	cpi R24,1
	brne L83
	.dbline 613
	.dbline 614
; 		 	STORE_MIX_CHANNELS_VALUESB_L(data);
	mov R16,R20
	xcall _STORE_MIX_CHANNELS_VALUESB_L
	.dbline 615
; 			REFRESH_MIX_OUTPUT_LEDSB_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSB_L
	.dbline 616
; 			command1 = mix_channelsB_Ldata;
	lds R2,_mix_channelsB_Ldata
	sts _command1,R2
	.dbline 617
; 			}
L83:
	.dbline 619
; 		 
; 		 if (preset_index == PRESETC){
	lds R24,_preset_index
	cpi R24,2
	brne L85
	.dbline 619
	.dbline 620
; 		 	STORE_MIX_CHANNELS_VALUESC_L(data);
	mov R16,R20
	xcall _STORE_MIX_CHANNELS_VALUESC_L
	.dbline 621
; 			REFRESH_MIX_OUTPUT_LEDSC_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSC_L
	.dbline 622
; 			command1 = mix_channelsC_Ldata;
	lds R2,_mix_channelsC_Ldata
	sts _command1,R2
	.dbline 623
; 			}
L85:
	.dbline 625
; 		 
; 		 if (preset_index == PRESETD){
	lds R24,_preset_index
	cpi R24,3
	brne L87
	.dbline 625
	.dbline 626
; 		 	STORE_MIX_CHANNELS_VALUESD_L(data);
	mov R16,R20
	xcall _STORE_MIX_CHANNELS_VALUESD_L
	.dbline 627
; 			REFRESH_MIX_OUTPUT_LEDSD_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSD_L
	.dbline 628
; 			command1 = mix_channelsD_Ldata;
	lds R2,_mix_channelsD_Ldata
	sts _command1,R2
	.dbline 629
; 			}
L87:
	.dbline 631
; 			
; 		 user_change = YES;		   // do not show the MIX SETUP window
	ldi R24,1
	sts _user_change,R24
	.dbline 633
; 		 		  
; 		 break;
	xjmp L5
X1:
	.dbline 637
; 	
; 	case SETUP_SCREEN:
; 		 // if in SETUP the pushbuttons will do nothing
; 		 break;
	.dbline 641
; 	
; 	case SYSTEM_SETUP_SCREEN:
; 		 // if in SYSTEM SETUP the pushbuttons will do nothing
; 		 break;
	.dbline 645
; 	
; 	case ASSIGN_SETUP_SCREEN:
; 		 // if in ASSIGN SETUP the pushbuttons will do nothing
; 		 break;
	.dbline 649
; 		 
; 	case VERSION_SCREEN:
; 		 // if in VERSION the pushbuttons will do nothing
; 		 break;
L93:
	.dbline 656
; 	
; /*	case FAVOURITE_SCREEN:
; 		 // if in FAVOURITE the pushbuttons will do nothing
; 		 break;*/
; 		 	 
; 	case RIGHT_MIX_SCREEN:
; 		 refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 658
; 		 
; 		 communication_mode = RIGHT_MIX_SCREEN;
	ldi R24,12
	sts _communication_mode,R24
	.dbline 660
; 		 
; 		 if (preset_index == PRESETA){
	lds R2,_preset_index
	tst R2
	brne L94
	.dbline 660
	.dbline 661
; 			STORE_MIX_CHANNELS_VALUESA_R(data);
	mov R16,R20
	xcall _STORE_MIX_CHANNELS_VALUESA_R
	.dbline 662
; 			REFRESH_MIX_OUTPUT_LEDSA_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSA_R
	.dbline 663
; 			command2 = mix_channelsA_Rdata;
	lds R2,_mix_channelsA_Rdata
	sts _command2,R2
	.dbline 664
; 			}
L94:
	.dbline 665
; 		 if (preset_index == PRESETB){
	lds R24,_preset_index
	cpi R24,1
	brne L96
	.dbline 665
	.dbline 666
; 		    STORE_MIX_CHANNELS_VALUESB_R(data);
	mov R16,R20
	xcall _STORE_MIX_CHANNELS_VALUESB_R
	.dbline 667
; 			REFRESH_MIX_OUTPUT_LEDSB_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSB_R
	.dbline 668
; 			command2 = mix_channelsB_Rdata;
	lds R2,_mix_channelsB_Rdata
	sts _command2,R2
	.dbline 669
; 			}
L96:
	.dbline 670
; 		 if (preset_index == PRESETC){
	lds R24,_preset_index
	cpi R24,2
	brne L98
	.dbline 670
	.dbline 671
; 		 	STORE_MIX_CHANNELS_VALUESC_R(data);
	mov R16,R20
	xcall _STORE_MIX_CHANNELS_VALUESC_R
	.dbline 672
; 			REFRESH_MIX_OUTPUT_LEDSC_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSC_R
	.dbline 673
; 			command2 = mix_channelsC_Rdata;
	lds R2,_mix_channelsC_Rdata
	sts _command2,R2
	.dbline 674
; 			}
L98:
	.dbline 675
; 		 if (preset_index == PRESETD){
	lds R24,_preset_index
	cpi R24,3
	brne L100
	.dbline 675
	.dbline 676
; 		 	STORE_MIX_CHANNELS_VALUESD_R(data);
	mov R16,R20
	xcall _STORE_MIX_CHANNELS_VALUESD_R
	.dbline 677
; 			REFRESH_MIX_OUTPUT_LEDSD_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSD_R
	.dbline 678
; 			command2 = mix_channelsD_Rdata;
	lds R2,_mix_channelsD_Rdata
	sts _command2,R2
	.dbline 679
; 			}
L100:
	.dbline 681
; 			
; 		 user_change = YES;		   // do not show the MIX SETUP window
	ldi R24,1
	sts _user_change,R24
	.dbline 683
; 		 		  
; 		 break;
	xjmp L5
L4:
	.dbline 686
; 		 
; 	default:			// different source inputs
;  		 refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 688
; 		 //PROCESS_AUDIO_SOURCE(source);
; 		 input |= 0x06;	 	 		// turn on input 1 and 2
	lds R24,_input
	ori R24,6
	sts _input,R24
	.dbline 689
; 		 if (voiceover == YES)		
	lds R24,_voiceover
	cpi R24,1
	brne L102
	.dbline 690
; 		 	input |= 0x40;	  		// turn on input 4
	lds R24,_input
	ori R24,64
	sts _input,R24
L102:
	.dbline 694
; 		   
; 		// if (format > PCM){
; 		    
; 			if ((data & 0x01) != 0){	 // preset D
	sbrs R20,0
	rjmp L104
	.dbline 694
	.dbline 695
; 		 	   screen = PRESET_SCREEN;	 //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 696
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 698
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 699
; 			   activity_counter = 0;
	clr R2
	clr R3
	sts _activity_counter+1,R3
	sts _activity_counter,R2
	.dbline 701
; 			   
; 			   communication_mode = PRESET_SCREEN;
	ldi R24,3
	sts _communication_mode,R24
	.dbline 702
; 		 	   communication_monitor_counter = 0;
	sts _communication_monitor_counter+1,R3
	sts _communication_monitor_counter,R2
	.dbline 704
; 		 
; 			   if ((input & 0x80) == 0){
	lds R2,_input
	sbrc R2,7
	rjmp L106
	.dbline 704
	.dbline 705
; 			   	  input |=  0x80;	  	 // turn on preset D
	mov R24,R2
	ori R24,128
	sts _input,R24
	.dbline 706
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 707
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 708
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 709
; 			   	  }
L106:
	.dbline 710
; 		 	}
L104:
	.dbline 711
; 		 	if ((data & 0x04) != 0){ 	// preset C
	sbrs R20,2
	rjmp L108
	.dbline 711
	.dbline 712
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 713
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 716
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 717
; 		 	   communication_monitor_counter = 0;
	clr R2
	clr R3
	sts _communication_monitor_counter+1,R3
	sts _communication_monitor_counter,R2
	.dbline 719
; 		 
; 			   if ((input & 0x20) == 0){
	lds R2,_input
	sbrc R2,5
	rjmp L110
	.dbline 719
	.dbline 720
; 			   	  input |=  0x20;	  	 // turn on preset C
	mov R24,R2
	ori R24,32
	sts _input,R24
	.dbline 721
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 722
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 723
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 724
; 			   	  }
L110:
	.dbline 725
; 		 	}
L108:
	.dbline 726
; 		 	if ((data & 0x10) != 0){ 	// preset B
	sbrs R20,4
	rjmp L112
	.dbline 726
	.dbline 727
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 728
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 731
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 732
; 		 	   communication_monitor_counter = 0;
	clr R2
	clr R3
	sts _communication_monitor_counter+1,R3
	sts _communication_monitor_counter,R2
	.dbline 734
; 		 
; 			   if ((input & 0x08) == 0){
	lds R2,_input
	sbrc R2,3
	rjmp L114
	.dbline 734
	.dbline 735
; 			   	  input |=  0x08;	  	 // turn on preset B
	mov R24,R2
	ori R24,8
	sts _input,R24
	.dbline 736
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 737
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 738
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 739
; 			   	  }
L114:
	.dbline 740
; 		 	}
L112:
	.dbline 741
; 		 	if ((data & 0x80) != 0){ 	// preset A
	sbrs R20,7
	rjmp L116
	.dbline 741
	.dbline 742
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 743
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 746
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 747
; 		 	   communication_monitor_counter = 0;
	clr R2
	clr R3
	sts _communication_monitor_counter+1,R3
	sts _communication_monitor_counter,R2
	.dbline 749
; 		 
; 			   if ((input & 0x01) == 0){
	lds R2,_input
	sbrc R2,0
	rjmp L118
	.dbline 749
	.dbline 750
; 			   	  input |=  0x01;	  	 // turn on preset A
	mov R24,R2
	ori R24,1
	sts _input,R24
	.dbline 751
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 752
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 753
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 754
; 			   	  }
L118:
	.dbline 755
; 		    }
L116:
	.dbline 764
; 		 //}
; 		/* else{	  // if the format is PCM or NO LOCK, the presets are not applicable
; 		   	//information_refresh = YES; // send preset information
; 		 	input &= ~0xA9;    	 // turn off input A-D
; 			preset = 0;
; 			preset_tally = input & PRESET_MASK;
; 			}*/   	  
;  		 
; 		 if ((data & 0x02) != 0){ 	// input 4
	sbrs R20,1
	rjmp L120
	.dbline 764
	.dbline 765
;  	   	 	screen = VOICE_OVER_SCREEN;	 //next time in go to voiceover screen
	ldi R24,13
	sts _screen,R24
	.dbline 766
; 		 	screen_display = VOICE_OVER_SCREEN;	 // display the voiceover screen
	sts _screen_display,R24
	.dbline 768
;  	   	 	
; 			communication_mode = VOICE_OVER_SCREEN;
	sts _communication_mode,R24
	.dbline 770
; 		 
; 			if (voiceover == YES){
	lds R24,_voiceover
	cpi R24,1
	brne L122
	.dbline 770
	.dbline 771
; 			   input &= ~0x40;   // turn off input 4
	lds R24,_input
	andi R24,191
	sts _input,R24
	.dbline 772
; 			   voiceover = NO;
	clr R2
	sts _voiceover,R2
	.dbline 773
; 			   voiceover_tally = 0;
	sts _voiceover_tally,R2
	.dbline 774
; 			   }
	xjmp L123
L122:
	.dbline 775
; 			else if (voiceover == NO){
	lds R2,_voiceover
	tst R2
	brne L124
	.dbline 775
	.dbline 776
; 			   input |=  0x40;	 // turn on input 4
	lds R24,_input
	ori R24,64
	sts _input,R24
	.dbline 777
; 			   voiceover = YES;
	ldi R24,1
	sts _voiceover,R24
	.dbline 778
; 			   voiceover_tally = 0x40;
	ldi R24,64
	sts _voiceover_tally,R24
	.dbline 779
; 			   }
L124:
L123:
	.dbline 780
; 		 }
L120:
	.dbline 817
; /*		 if ((data & 0x08) != 0){ 	// input 3
;  	   	 	screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 	preset = 0;
; 		 	input &= ~0xA9;
; 			preset_tally = 0;  				 // clear presets
; 			if ((input & 0x10) == 0){
; 			   input |= 0x10;	 // turn on input 3
; 			   input &= ~0x46;	 // turn off input 1,2 and 4
; 			   input_number = NO3;
; 			   }
; 		  }
;  		 if ((data & 0x20) != 0){ 	// input 2
; 		 	screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 	preset = 0;
; 		 	input &= ~0xA9;
; 			preset_tally = 0;  				 // clear presets
; 			if ((input & 0x04) == 0){
; 			   input |= 0x04;	 // turn on input 2
; 			   input &= ~0x02;	 // turn off input 1
; 			   input_number = NO2;
; 			   }
; 		 }
;  		 if ((data & 0x40) != 0){ 	// input 1
; 		 	screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		    screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 	preset = 0;
; 		 	input &= ~0xA9;
; 			preset_tally = 0;  				 // clear presets
; 			if ((input & 0x02) == 0){
; 			   input |= 0x02;	 // turn on input 1
; 			   input &= ~ 0x04;	 // turn off input 2
; 			   input_number = NO1;
; 			   }
; 		 }*/
; 		SAVE_INPUT_SOURCE_INFORMATION();
	xcall _SAVE_INPUT_SOURCE_INFORMATION
	.dbline 818
; 		}
L5:
	.dbline 819
	ldi R18,255
	lds R16,_input
	xcall _OUTPUT_LEDS
	out 0x1b,R16
	.dbline 820
	clr R2
	sts _input_refresh,R2
	.dbline 821
L2:
	.dbline -2
L1:
	xcall pop_gset2
	.dbline 0 ; func end
	ret
	.dbsym r data 20 c
	.dbend
