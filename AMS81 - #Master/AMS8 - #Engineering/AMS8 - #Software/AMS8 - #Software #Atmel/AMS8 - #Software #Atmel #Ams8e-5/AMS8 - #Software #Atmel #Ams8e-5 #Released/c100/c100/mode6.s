	.module mode6.c
	.area text(rom, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-5\c100\mode6.c
	.dbfunc e MODE6_SOURCE_INCREMENT _MODE6_SOURCE_INCREMENT fV
	.area func_lit(rom, con, rel)
L140:
	.word `L5
	.word `L14
	.word `L23
	.word `L32
	.word `L41
	.word `L50
	.word `L59
	.word `L68
	.word `L77
	.word `L86
	.word `L95
	.word `L104
	.word `L113
	.word `L122
	.word `L131
	.area text(rom, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-5\c100\mode6.c
	.even
_MODE6_SOURCE_INCREMENT::
	xcall push_gset1
	.dbline -1
	.dbline 230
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
; #define MODE6				 6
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
; #define PRESET_MASK			 		0xA9
; #define MODE6_PRESET_MASK	 	    0x56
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
; unsigned char SAVE_MODE6_SOURCE(unsigned char data);
; unsigned char MODE6_SOURCE_CHANGE(unsigned char input_source);
; 
; extern unsigned char mode6_input_source;
; extern unsigned char source;
; extern unsigned char aes75_enabled, aes110_enabled, analog_enabled;
; extern unsigned char sdi12_enabled, sdi34_enabled;
; extern unsigned char inputs_enabled;
; extern unsigned char refresh;
; extern unsigned char screen, screen_display;
; extern unsigned char audio_source_max, audio_source_min;
; extern unsigned char analog_available;
; extern unsigned char mode;
; extern unsigned char mode6_setup;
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
; extern unsigned char assigns_input_source;
; 
; extern char InputSources[];
; extern char presets[];
; extern char line2[];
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
; extern unsigned char SOURCE_CHANGE(unsigned char input_source);
; extern void PROCESS_ASSIGNS_OUTPUT(void);
; 		 			
; /***************************************************************************/
; void MODE6_SOURCE_INCREMENT(void)
; {
	.dbline 231
;  preset_tally = 0;				 // no presets
	clr R2
	sts _preset_tally,R2
	.dbline 233
	lds R20,_source
	clr R21
	cpi R20,10
	ldi R30,0
	cpc R21,R30
	brge X1
	xjmp L2
X1:
	ldi R24,24
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brge X2
	xjmp L2
X2:
	ldi R16,2
	ldi R17,0
	movw R18,R20
	xcall empy16s
	movw R30,R16
	ldi R24,<L140-20
	ldi R25,>L140-20
	add R30,R24
	adc R31,R25
	lpm R0,Z+
	lpm R1,Z
	movw R30,R0
	ijmp
X0:
	.dbline 233
;  
;  switch(source){
L5:
	.dbline 235
;  	 case SET1_ANALOG:
; 		 if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L6
	.dbline 235
	.dbline 236
; 		 	 source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 237
; 			 mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 238
; 			 }
	xjmp L3
L6:
	.dbline 239
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L8
	.dbline 239
	.dbline 240
; 		 	 source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 241
; 			 mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 242
; 			 }
	xjmp L3
L8:
	.dbline 243
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L10
	lds R24,_audio_source_max
	cpi R24,5
	brne L10
	.dbline 243
	.dbline 244
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 245
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 246
; 			  }
	xjmp L3
L10:
	.dbline 247
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L12
	lds R24,_audio_source_max
	cpi R24,5
	brne L12
	.dbline 247
	.dbline 248
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 249
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 250
; 			  }
	xjmp L3
L12:
	.dbline 251
; 		 else{
	.dbline 252
; 	        source = SET2_ANALOG;
	ldi R24,15
	sts _source,R24
	.dbline 253
; 			mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 254
; 			}
	.dbline 255
; 		 break;
	xjmp L3
L14:
	.dbline 258
; 
; 	  case SET1_AES75:
; 		 if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L15
	.dbline 258
	.dbline 259
; 		 	source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 260
; 			mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 261
; 			}
	xjmp L3
L15:
	.dbline 262
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L17
	lds R24,_audio_source_max
	cpi R24,5
	brne L17
	.dbline 262
	.dbline 263
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 264
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 265
; 			 }
	xjmp L3
L17:
	.dbline 266
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L19
	lds R24,_audio_source_max
	cpi R24,5
	brne L19
	.dbline 266
	.dbline 267
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 268
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 269
; 			 }
	xjmp L3
L19:
	.dbline 270
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L21
	lds R24,_analog_available
	cpi R24,1
	brne L21
	.dbline 270
	.dbline 271
; 		 	  source = SET2_ANALOG;
	ldi R24,15
	sts _source,R24
	.dbline 272
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 273
; 			 }
	xjmp L3
L21:
	.dbline 274
; 		 else{
	.dbline 275
; 		 	  source = SET2_AES75;
	ldi R24,16
	sts _source,R24
	.dbline 276
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 277
; 			  }
	.dbline 278
; 		 break;
	xjmp L3
L23:
	.dbline 281
; 
; 	 case SET1_AES110:
; 		 if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L24
	lds R24,_audio_source_max
	cpi R24,5
	brne L24
	.dbline 281
	.dbline 282
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 283
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 284
; 			  }
	xjmp L3
L24:
	.dbline 285
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L26
	lds R24,_audio_source_max
	cpi R24,5
	brne L26
	.dbline 285
	.dbline 286
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 287
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 288
; 			  }
	xjmp L3
L26:
	.dbline 289
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L28
	lds R24,_analog_available
	cpi R24,1
	brne L28
	.dbline 289
	.dbline 290
; 		 	  source = SET2_ANALOG;
	ldi R24,15
	sts _source,R24
	.dbline 291
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 292
; 			  }
	xjmp L3
L28:
	.dbline 293
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L30
	.dbline 293
	.dbline 294
; 		 	  source = SET2_AES75;
	ldi R24,16
	sts _source,R24
	.dbline 295
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 296
; 			  }
	xjmp L3
L30:
	.dbline 297
; 		 else{
	.dbline 298
; 		 	 source = SET2_AES110;
	ldi R24,17
	sts _source,R24
	.dbline 299
; 			 mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 300
; 			 }
	.dbline 301
; 		 break;
	xjmp L3
L32:
	.dbline 304
; 		 
; 	 case SET1_SDI12:
; 		 if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L33
	lds R24,_audio_source_max
	cpi R24,5
	brne L33
	.dbline 304
	.dbline 305
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 306
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 307
; 			  }
	xjmp L3
L33:
	.dbline 308
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L35
	lds R24,_analog_available
	cpi R24,1
	brne L35
	.dbline 308
	.dbline 309
; 		 	  source = SET2_ANALOG;
	ldi R24,15
	sts _source,R24
	.dbline 310
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 311
; 			  }
	xjmp L3
L35:
	.dbline 312
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L37
	.dbline 312
	.dbline 313
; 		 	 source = SET2_AES75;
	ldi R24,16
	sts _source,R24
	.dbline 314
; 			 mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 315
; 			 }
	xjmp L3
L37:
	.dbline 316
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L39
	.dbline 316
	.dbline 317
; 		 	  source = SET2_AES110;
	ldi R24,17
	sts _source,R24
	.dbline 318
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 319
; 			  }
	xjmp L3
L39:
	.dbline 320
; 		 else{
	.dbline 321
; 		 	  source = SET2_SDI12;
	ldi R24,18
	sts _source,R24
	.dbline 322
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 323
; 			  }
	.dbline 324
; 		 break;
	xjmp L3
L41:
	.dbline 327
; 
; 	 case SET1_SDI34:
; 		 if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L42
	lds R24,_analog_available
	cpi R24,1
	brne L42
	.dbline 327
	.dbline 328
; 		 	  source = SET2_ANALOG;
	ldi R24,15
	sts _source,R24
	.dbline 329
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 330
; 			  }
	xjmp L3
L42:
	.dbline 331
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L44
	.dbline 331
	.dbline 332
; 		 	 source = SET2_AES75;
	ldi R24,16
	sts _source,R24
	.dbline 333
; 			 mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 334
; 			 }
	xjmp L3
L44:
	.dbline 335
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L46
	.dbline 335
	.dbline 336
; 		 	  source = SET2_AES110;
	ldi R24,17
	sts _source,R24
	.dbline 337
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 338
; 			  }
	xjmp L3
L46:
	.dbline 339
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L48
	lds R24,_audio_source_max
	cpi R24,5
	brne L48
	.dbline 339
	.dbline 340
; 		 	  source = SET2_SDI12;
	ldi R24,18
	sts _source,R24
	.dbline 341
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 342
; 			  }
	xjmp L3
L48:
	.dbline 343
; 		 else{
	.dbline 344
; 		 	  source = SET2_SDI34;
	ldi R24,19
	sts _source,R24
	.dbline 345
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 346
; 			  }
	.dbline 347
; 		 break;
	xjmp L3
L50:
	.dbline 350
; 
;      case SET2_ANALOG:
; 		 if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L51
	.dbline 350
	.dbline 351
; 		 	 source = SET2_AES75;
	ldi R24,16
	sts _source,R24
	.dbline 352
; 			 mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 353
; 			 }
	xjmp L3
L51:
	.dbline 354
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L53
	.dbline 354
	.dbline 355
; 		 	  source = SET2_AES110;
	ldi R24,17
	sts _source,R24
	.dbline 356
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 357
; 			  }			  
	xjmp L3
L53:
	.dbline 358
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L55
	lds R24,_audio_source_max
	cpi R24,5
	brne L55
	.dbline 358
	.dbline 359
; 		 	  source = SET2_SDI12;
	ldi R24,18
	sts _source,R24
	.dbline 360
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 361
; 			  }
	xjmp L3
L55:
	.dbline 362
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L57
	lds R24,_audio_source_max
	cpi R24,5
	brne L57
	.dbline 362
	.dbline 363
; 		 	  source = SET2_SDI34;
	ldi R24,19
	sts _source,R24
	.dbline 364
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 365
; 			  }
	xjmp L3
L57:
	.dbline 366
; 		 else{
	.dbline 367
; 	          source = SET3_ANALOG;
	ldi R24,20
	sts _source,R24
	.dbline 368
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 369
; 			  }
	.dbline 370
; 		 break;
	xjmp L3
L59:
	.dbline 373
; 
; 	  case SET2_AES75:
; 		 if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L60
	.dbline 373
	.dbline 374
; 		 	 source = SET2_AES110;
	ldi R24,17
	sts _source,R24
	.dbline 375
; 			 mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 376
; 			 }
	xjmp L3
L60:
	.dbline 377
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L62
	lds R24,_audio_source_max
	cpi R24,5
	brne L62
	.dbline 377
	.dbline 378
; 		 	  source = SET2_SDI12;
	ldi R24,18
	sts _source,R24
	.dbline 379
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 380
; 			  }
	xjmp L3
L62:
	.dbline 381
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L64
	lds R24,_audio_source_max
	cpi R24,5
	brne L64
	.dbline 381
	.dbline 382
; 		 	  source = SET2_SDI34;
	ldi R24,19
	sts _source,R24
	.dbline 383
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 384
; 			  }
	xjmp L3
L64:
	.dbline 385
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L66
	lds R24,_analog_available
	cpi R24,1
	brne L66
	.dbline 385
	.dbline 386
; 		 	  source = SET3_ANALOG;
	ldi R24,20
	sts _source,R24
	.dbline 387
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 388
; 			  }
	xjmp L3
L66:
	.dbline 389
; 		 else{
	.dbline 390
; 		 	  source = SET3_AES75;
	ldi R24,21
	sts _source,R24
	.dbline 391
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 392
; 			  }
	.dbline 393
; 		 break;
	xjmp L3
L68:
	.dbline 396
; 
; 	 case SET2_AES110:
; 		 if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L69
	lds R24,_audio_source_max
	cpi R24,5
	brne L69
	.dbline 396
	.dbline 397
; 		 	  source = SET2_SDI12;
	ldi R24,18
	sts _source,R24
	.dbline 398
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 399
; 			  }
	xjmp L3
L69:
	.dbline 400
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L71
	lds R24,_audio_source_max
	cpi R24,5
	brne L71
	.dbline 400
	.dbline 401
; 		 	  source = SET2_SDI34;
	ldi R24,19
	sts _source,R24
	.dbline 402
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 403
; 			  }
	xjmp L3
L71:
	.dbline 404
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L73
	lds R24,_analog_available
	cpi R24,1
	brne L73
	.dbline 404
	.dbline 405
; 		 	  source = SET3_ANALOG;
	ldi R24,20
	sts _source,R24
	.dbline 406
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 407
; 			  }
	xjmp L3
L73:
	.dbline 408
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L75
	.dbline 408
	.dbline 409
; 		 	  source = SET3_AES75;
	ldi R24,21
	sts _source,R24
	.dbline 410
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 411
; 			  }
	xjmp L3
L75:
	.dbline 412
; 		 else{
	.dbline 413
; 		 	 source = SET3_AES110;
	ldi R24,22
	sts _source,R24
	.dbline 414
; 			 mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 415
; 			 }
	.dbline 416
; 		 break;
	xjmp L3
L77:
	.dbline 420
; 	
; 	 
; 	 case SET2_SDI12:
; 		 if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L78
	lds R24,_audio_source_max
	cpi R24,5
	brne L78
	.dbline 420
	.dbline 421
; 		 	  source = SET2_SDI34;
	ldi R24,19
	sts _source,R24
	.dbline 422
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 423
; 			  }
	xjmp L3
L78:
	.dbline 424
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L80
	lds R24,_analog_available
	cpi R24,1
	brne L80
	.dbline 424
	.dbline 425
; 		 	  source = SET3_ANALOG;
	ldi R24,20
	sts _source,R24
	.dbline 426
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 427
; 			  }
	xjmp L3
L80:
	.dbline 428
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L82
	.dbline 428
	.dbline 429
; 		 	 source = SET3_AES75;
	ldi R24,21
	sts _source,R24
	.dbline 430
; 			 mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 431
; 			 }
	xjmp L3
L82:
	.dbline 432
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L84
	.dbline 432
	.dbline 433
; 		 	 source = SET3_AES110;
	ldi R24,22
	sts _source,R24
	.dbline 434
; 			 mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 435
; 			 }
	xjmp L3
L84:
	.dbline 436
; 		 else{
	.dbline 437
; 		 	  source = SET3_SDI12;
	ldi R24,23
	sts _source,R24
	.dbline 438
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 439
; 			  }
	.dbline 440
; 		 break;
	xjmp L3
L86:
	.dbline 443
; 
; 	 case SET2_SDI34:
; 		 if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L87
	lds R24,_analog_available
	cpi R24,1
	brne L87
	.dbline 443
	.dbline 444
; 		 	  source = SET3_ANALOG;
	ldi R24,20
	sts _source,R24
	.dbline 445
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 446
; 			  }
	xjmp L3
L87:
	.dbline 447
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L89
	.dbline 447
	.dbline 448
; 		 	  source = SET3_AES75;
	ldi R24,21
	sts _source,R24
	.dbline 449
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 450
; 			  }
	xjmp L3
L89:
	.dbline 451
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L91
	.dbline 451
	.dbline 452
; 		 	  source = SET3_AES110;
	ldi R24,22
	sts _source,R24
	.dbline 453
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 454
; 			  }
	xjmp L3
L91:
	.dbline 455
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L93
	lds R24,_audio_source_max
	cpi R24,5
	brne L93
	.dbline 455
	.dbline 456
; 		 	  source = SET3_SDI12;
	ldi R24,23
	sts _source,R24
	.dbline 457
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 458
; 			  }
	xjmp L3
L93:
	.dbline 459
; 		 else{
	.dbline 460
; 		 	  source = SET3_SDI34;
	ldi R24,24
	sts _source,R24
	.dbline 461
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 462
; 			  }
	.dbline 463
; 		 break;
	xjmp L3
L95:
	.dbline 466
; 
; 	 case SET3_ANALOG:
; 		 if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L96
	.dbline 466
	.dbline 467
; 		 	 source = SET3_AES75;
	ldi R24,21
	sts _source,R24
	.dbline 468
; 			 mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 469
; 			 }
	xjmp L3
L96:
	.dbline 470
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L98
	.dbline 470
	.dbline 471
; 		 	  source = SET3_AES110;
	ldi R24,22
	sts _source,R24
	.dbline 472
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 473
; 			  }
	xjmp L3
L98:
	.dbline 474
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L100
	lds R24,_audio_source_max
	cpi R24,5
	brne L100
	.dbline 474
	.dbline 475
; 		 	  source = SET3_SDI12;
	ldi R24,23
	sts _source,R24
	.dbline 476
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 477
; 			  }
	xjmp L3
L100:
	.dbline 478
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L102
	lds R24,_audio_source_max
	cpi R24,5
	brne L102
	.dbline 478
	.dbline 479
; 		 	  source = SET3_SDI34;
	ldi R24,24
	sts _source,R24
	.dbline 480
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 481
; 			  }
	xjmp L3
L102:
	.dbline 482
; 		 else{
	.dbline 483
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 484
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 485
; 			  }
	.dbline 486
; 		 break;
	xjmp L3
L104:
	.dbline 489
; 
; 	 case SET3_AES75:
; 		 if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L105
	.dbline 489
	.dbline 490
; 		 	 source = SET3_AES110;
	ldi R24,22
	sts _source,R24
	.dbline 491
; 			 mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 492
; 			 }
	xjmp L3
L105:
	.dbline 493
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L107
	lds R24,_audio_source_max
	cpi R24,5
	brne L107
	.dbline 493
	.dbline 494
; 		 	  source = SET3_SDI12;
	ldi R24,23
	sts _source,R24
	.dbline 495
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 496
; 			  }
	xjmp L3
L107:
	.dbline 497
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L109
	lds R24,_audio_source_max
	cpi R24,5
	brne L109
	.dbline 497
	.dbline 498
; 		 	  source = SET3_SDI34;
	ldi R24,24
	sts _source,R24
	.dbline 499
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 500
; 			  }
	xjmp L3
L109:
	.dbline 501
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L111
	lds R24,_analog_available
	cpi R24,1
	brne L111
	.dbline 501
	.dbline 502
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 503
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 504
; 			  }
	xjmp L3
L111:
	.dbline 505
; 		 else{
	.dbline 506
; 		 	  source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 507
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 508
; 			  }
	.dbline 509
; 		 break;
	xjmp L3
L113:
	.dbline 512
; 
; 	 case SET3_AES110:
; 		 if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L114
	lds R24,_audio_source_max
	cpi R24,5
	brne L114
	.dbline 512
	.dbline 513
; 		 	  source = SET3_SDI12;
	ldi R24,23
	sts _source,R24
	.dbline 514
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 515
; 			  }
	xjmp L3
L114:
	.dbline 516
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L116
	lds R24,_audio_source_max
	cpi R24,5
	brne L116
	.dbline 516
	.dbline 517
; 		 	  source = SET3_SDI34;
	ldi R24,24
	sts _source,R24
	.dbline 518
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 519
; 			  }
	xjmp L3
L116:
	.dbline 520
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L118
	lds R24,_analog_available
	cpi R24,1
	brne L118
	.dbline 520
	.dbline 521
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 522
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 523
; 			  }
	xjmp L3
L118:
	.dbline 524
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L120
	.dbline 524
	.dbline 525
; 		 	 source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 526
; 			 mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 527
; 			 }
	xjmp L3
L120:
	.dbline 528
; 		 else{ 
	.dbline 529
; 		 	 source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 530
; 			 mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 531
; 			 }
	.dbline 532
; 		 break;
	xjmp L3
L122:
	.dbline 536
; 	
; 	 
; 	 case SET3_SDI12:
; 		 if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L123
	lds R24,_audio_source_max
	cpi R24,5
	brne L123
	.dbline 536
	.dbline 537
; 		 	  source = SET3_SDI34;
	ldi R24,24
	sts _source,R24
	.dbline 538
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 539
; 			  }
	xjmp L3
L123:
	.dbline 540
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L125
	lds R24,_analog_available
	cpi R24,1
	brne L125
	.dbline 540
	.dbline 541
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 542
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 543
; 			  }
	xjmp L3
L125:
	.dbline 544
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L127
	.dbline 544
	.dbline 545
; 		 	 source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 546
; 			 mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 547
; 			 }
	xjmp L3
L127:
	.dbline 548
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L129
	.dbline 548
	.dbline 549
; 		 	  source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 550
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 551
; 			  }
	xjmp L3
L129:
	.dbline 552
; 		 else{
	.dbline 553
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 554
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 555
; 			  }
	.dbline 556
; 		 break;
	xjmp L3
L131:
	.dbline 559
; 
; 	 case SET3_SDI34:
; 		 if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L132
	lds R24,_analog_available
	cpi R24,1
	brne L132
	.dbline 559
	.dbline 560
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 561
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 562
; 			  }
	xjmp L3
L132:
	.dbline 563
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L134
	.dbline 563
	.dbline 564
; 		 	 source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 565
; 			 mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 566
; 			 }
	xjmp L3
L134:
	.dbline 567
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L136
	.dbline 567
	.dbline 568
; 		 	  source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 569
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 570
; 			  }
	xjmp L3
L136:
	.dbline 571
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L138
	lds R24,_audio_source_max
	cpi R24,5
	brne L138
	.dbline 571
	.dbline 572
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 573
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 574
; 			  }
	xjmp L3
L138:
	.dbline 575
; 		 else{
	.dbline 576
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 577
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 578
; 			  }
	.dbline 579
; 		 break;
	xjmp L3
L2:
	.dbline 583
	nop
	.dbline 584
L3:
	.dbline -2
L1:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e MODE6_SOURCE_DECREMENT _MODE6_SOURCE_DECREMENT fV
	.area func_lit(rom, con, rel)
L281:
	.word `L146
	.word `L155
	.word `L164
	.word `L173
	.word `L182
	.word `L191
	.word `L200
	.word `L209
	.word `L218
	.word `L227
	.word `L236
	.word `L245
	.word `L254
	.word `L263
	.word `L272
	.area text(rom, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-5\c100\mode6.c
	.even
_MODE6_SOURCE_DECREMENT::
	xcall push_gset1
	.dbline -1
	.dbline 588
; 		 
; 	 
; 	 default:
; 			NOP();
; 			}
; 	}
; 	/*****************************************************************/
; 	void MODE6_SOURCE_DECREMENT(void)
; 	{
	.dbline 589
; 	 preset_tally = 0;				 // no presets
	clr R2
	sts _preset_tally,R2
	.dbline 591
	lds R20,_source
	clr R21
	cpi R20,10
	ldi R30,0
	cpc R21,R30
	brge X4
	xjmp L143
X4:
	ldi R24,24
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brge X5
	xjmp L143
X5:
	ldi R16,2
	ldi R17,0
	movw R18,R20
	xcall empy16s
	movw R30,R16
	ldi R24,<L281-20
	ldi R25,>L281-20
	add R30,R24
	adc R31,R25
	lpm R0,Z+
	lpm R1,Z
	movw R30,R0
	ijmp
X3:
	.dbline 591
;   
; 	 switch(source){
L146:
	.dbline 593
;  	 case SET1_ANALOG:
; 		 if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L147
	lds R24,_audio_source_max
	cpi R24,5
	brne L147
	.dbline 593
	.dbline 594
; 		 	  source = SET3_SDI34;
	ldi R24,24
	sts _source,R24
	.dbline 595
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 596
; 			  }
	xjmp L144
L147:
	.dbline 597
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L149
	lds R24,_audio_source_max
	cpi R24,5
	brne L149
	.dbline 597
	.dbline 598
; 		 	  source = SET3_SDI12;
	ldi R24,23
	sts _source,R24
	.dbline 599
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 600
; 			  }
	xjmp L144
L149:
	.dbline 601
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L151
	.dbline 601
	.dbline 602
; 		 	  source = SET3_AES110;
	ldi R24,22
	sts _source,R24
	.dbline 603
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 604
; 			  }
	xjmp L144
L151:
	.dbline 605
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L153
	.dbline 605
	.dbline 606
; 		 	 source = SET3_AES75;
	ldi R24,21
	sts _source,R24
	.dbline 607
; 			 mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 608
; 			 }
	xjmp L144
L153:
	.dbline 609
; 		 else{
	.dbline 610
; 	          source = SET3_ANALOG;
	ldi R24,20
	sts _source,R24
	.dbline 611
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 612
; 			  }
	.dbline 613
; 		 break;
	xjmp L144
L155:
	.dbline 616
; 
; 	  case SET1_AES75:
; 		 if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L156
	lds R24,_analog_available
	cpi R24,1
	brne L156
	.dbline 616
	.dbline 617
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 618
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 619
; 			  }
	xjmp L144
L156:
	.dbline 620
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L158
	lds R24,_audio_source_max
	cpi R24,5
	brne L158
	.dbline 620
	.dbline 621
; 		 	  source = SET3_SDI34;
	ldi R24,24
	sts _source,R24
	.dbline 622
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 623
; 			  }
	xjmp L144
L158:
	.dbline 624
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L160
	lds R24,_audio_source_max
	cpi R24,5
	brne L160
	.dbline 624
	.dbline 625
; 		 	  source = SET3_SDI12;
	ldi R24,23
	sts _source,R24
	.dbline 626
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 627
; 			  }
	xjmp L144
L160:
	.dbline 628
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L162
	.dbline 628
	.dbline 629
; 		 	  source = SET3_AES110;
	ldi R24,22
	sts _source,R24
	.dbline 630
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 631
; 			  }
	xjmp L144
L162:
	.dbline 632
; 		 else{
	.dbline 633
; 		 	  source = SET3_AES75;
	ldi R24,21
	sts _source,R24
	.dbline 634
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 635
; 			  }
	.dbline 636
; 		 break;
	xjmp L144
L164:
	.dbline 639
; 
; 	 case SET1_AES110:
; 		 if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L165
	.dbline 639
	.dbline 640
; 		 	  source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 641
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 642
; 			  }
	xjmp L144
L165:
	.dbline 643
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L167
	lds R24,_analog_available
	cpi R24,1
	brne L167
	.dbline 643
	.dbline 644
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 645
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 646
; 			  }
	xjmp L144
L167:
	.dbline 647
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L169
	lds R24,_audio_source_max
	cpi R24,5
	brne L169
	.dbline 647
	.dbline 648
; 		 	  source = SET3_SDI34;
	ldi R24,24
	sts _source,R24
	.dbline 649
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 650
; 			  }
	xjmp L144
L169:
	.dbline 651
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L171
	lds R24,_audio_source_max
	cpi R24,5
	brne L171
	.dbline 651
	.dbline 652
; 		 	  source = SET3_SDI12;
	ldi R24,23
	sts _source,R24
	.dbline 653
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 654
; 			  }
	xjmp L144
L171:
	.dbline 655
; 		 else{
	.dbline 656
; 		 	 source = SET3_AES110;
	ldi R24,22
	sts _source,R24
	.dbline 657
; 			 mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 658
; 			 }
	.dbline 659
; 		 break;
	xjmp L144
L173:
	.dbline 662
; 		 
; 	 case SET1_SDI12:
; 		 if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L174
	.dbline 662
	.dbline 663
; 		 	 source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 664
; 			 mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 665
; 			 }
	xjmp L144
L174:
	.dbline 666
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L176
	.dbline 666
	.dbline 667
; 		 	 source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 668
; 			 mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 669
; 			 }
	xjmp L144
L176:
	.dbline 670
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L178
	lds R24,_analog_available
	cpi R24,1
	brne L178
	.dbline 670
	.dbline 671
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 672
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 673
; 			  }
	xjmp L144
L178:
	.dbline 674
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L180
	lds R24,_audio_source_max
	cpi R24,5
	brne L180
	.dbline 674
	.dbline 675
; 		 	  source = SET3_SDI34;
	ldi R24,24
	sts _source,R24
	.dbline 676
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 677
; 			  }
	xjmp L144
L180:
	.dbline 678
; 		 else{
	.dbline 679
; 		 	  source = SET3_SDI12;
	ldi R24,23
	sts _source,R24
	.dbline 680
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 681
; 			  }
	.dbline 682
; 		 break;
	xjmp L144
L182:
	.dbline 685
; 
; 	 case SET1_SDI34:
; 		 if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L183
	lds R24,_audio_source_max
	cpi R24,5
	brne L183
	.dbline 685
	.dbline 686
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 687
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 688
; 			  }
	xjmp L144
L183:
	.dbline 689
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L185
	.dbline 689
	.dbline 690
; 		 	  source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 691
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 692
; 			  }
	xjmp L144
L185:
	.dbline 693
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L187
	.dbline 693
	.dbline 694
; 		 	 source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 695
; 			 mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 696
; 			 }
	xjmp L144
L187:
	.dbline 697
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L189
	lds R24,_analog_available
	cpi R24,1
	brne L189
	.dbline 697
	.dbline 698
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 699
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 700
; 			  }
	xjmp L144
L189:
	.dbline 701
; 		 else{
	.dbline 702
; 		 	  source = SET3_SDI34;
	ldi R24,24
	sts _source,R24
	.dbline 703
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 704
; 			  }
	.dbline 705
; 		 break;
	xjmp L144
L191:
	.dbline 708
; 
;      case SET2_ANALOG:
; 		 if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L192
	lds R24,_audio_source_max
	cpi R24,5
	brne L192
	.dbline 708
	.dbline 709
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 710
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 711
; 			  }
	xjmp L144
L192:
	.dbline 712
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L194
	lds R24,_audio_source_max
	cpi R24,5
	brne L194
	.dbline 712
	.dbline 713
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 714
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 715
; 			  }
	xjmp L144
L194:
	.dbline 716
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L196
	.dbline 716
	.dbline 717
; 		 	  source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 718
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 719
; 			  }
	xjmp L144
L196:
	.dbline 720
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L198
	.dbline 720
	.dbline 721
; 		 	  source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 722
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 723
; 			  }
	xjmp L144
L198:
	.dbline 724
; 		 else{
	.dbline 725
; 	          source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 726
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 727
; 			  }
	.dbline 728
; 		 break;
	xjmp L144
L200:
	.dbline 731
; 
; 	  case SET2_AES75:
; 		 if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L201
	lds R24,_analog_available
	cpi R24,1
	brne L201
	.dbline 731
	.dbline 732
; 		 	  source = SET2_ANALOG;
	ldi R24,15
	sts _source,R24
	.dbline 733
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 734
; 			  }
	xjmp L144
L201:
	.dbline 735
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L203
	lds R24,_audio_source_max
	cpi R24,5
	brne L203
	.dbline 735
	.dbline 736
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 737
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 738
; 			  }
	xjmp L144
L203:
	.dbline 739
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L205
	lds R24,_audio_source_max
	cpi R24,5
	brne L205
	.dbline 739
	.dbline 740
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 741
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 742
; 			  }
	xjmp L144
L205:
	.dbline 743
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L207
	.dbline 743
	.dbline 744
; 		 	  source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 745
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 746
; 			  }
	xjmp L144
L207:
	.dbline 747
; 		 else{
	.dbline 748
; 		 	  source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 749
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 750
; 			  }
	.dbline 751
; 		 break;
	xjmp L144
L209:
	.dbline 754
; 
; 	 case SET2_AES110:
; 		 if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L210
	.dbline 754
	.dbline 755
; 		 	  source = SET2_AES75;
	ldi R24,16
	sts _source,R24
	.dbline 756
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 757
; 			  }
	xjmp L144
L210:
	.dbline 758
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L212
	lds R24,_analog_available
	cpi R24,1
	brne L212
	.dbline 758
	.dbline 759
; 		 	  source = SET2_ANALOG;
	ldi R24,15
	sts _source,R24
	.dbline 760
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 761
; 			  }
	xjmp L144
L212:
	.dbline 762
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L214
	lds R24,_audio_source_max
	cpi R24,5
	brne L214
	.dbline 762
	.dbline 763
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 764
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 765
; 			  }
	xjmp L144
L214:
	.dbline 766
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L216
	lds R24,_audio_source_max
	cpi R24,5
	brne L216
	.dbline 766
	.dbline 767
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 768
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 769
; 			  }
	xjmp L144
L216:
	.dbline 770
; 		 else{
	.dbline 771
; 		 	 source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 772
; 			 mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 773
; 			 }
	.dbline 774
; 		 break;
	xjmp L144
L218:
	.dbline 778
; 	
; 	 
; 	 case SET2_SDI12:
; 		 if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L219
	.dbline 778
	.dbline 779
; 		 	 source = SET2_AES110;
	ldi R24,17
	sts _source,R24
	.dbline 780
; 			 mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 781
; 			 }
	xjmp L144
L219:
	.dbline 782
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L221
	.dbline 782
	.dbline 783
; 		 	 source = SET2_AES75;
	ldi R24,16
	sts _source,R24
	.dbline 784
; 			 mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 785
; 			 }
	xjmp L144
L221:
	.dbline 786
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L223
	lds R24,_analog_available
	cpi R24,1
	brne L223
	.dbline 786
	.dbline 787
; 		 	  source = SET2_ANALOG;
	ldi R24,15
	sts _source,R24
	.dbline 788
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 789
; 			  }
	xjmp L144
L223:
	.dbline 790
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L225
	lds R24,_audio_source_max
	cpi R24,5
	brne L225
	.dbline 790
	.dbline 791
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 792
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 793
; 			  }
	xjmp L144
L225:
	.dbline 794
; 		 else{
	.dbline 795
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 796
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 797
; 			  }
	.dbline 798
; 		 break;
	xjmp L144
L227:
	.dbline 801
; 
; 	 case SET2_SDI34:
; 		 if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L228
	lds R24,_audio_source_max
	cpi R24,5
	brne L228
	.dbline 801
	.dbline 802
; 		 	  source = SET2_SDI12;
	ldi R24,18
	sts _source,R24
	.dbline 803
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 804
; 			  }
	xjmp L144
L228:
	.dbline 805
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L230
	.dbline 805
	.dbline 806
; 		 	  source = SET2_AES110;
	ldi R24,17
	sts _source,R24
	.dbline 807
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 808
; 			  }
	xjmp L144
L230:
	.dbline 809
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L232
	.dbline 809
	.dbline 810
; 		 	  source = SET2_AES75;
	ldi R24,16
	sts _source,R24
	.dbline 811
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 812
; 			  }
	xjmp L144
L232:
	.dbline 813
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L234
	lds R24,_analog_available
	cpi R24,1
	brne L234
	.dbline 813
	.dbline 814
; 		 	  source = SET2_ANALOG;
	ldi R24,15
	sts _source,R24
	.dbline 815
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 816
; 			  }
	xjmp L144
L234:
	.dbline 817
; 		 else{
	.dbline 818
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 819
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 820
; 			  }
	.dbline 821
; 		 break;
	xjmp L144
L236:
	.dbline 824
; 
; 	 case SET3_ANALOG:
; 		 if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L237
	lds R24,_audio_source_max
	cpi R24,5
	brne L237
	.dbline 824
	.dbline 825
; 		 	  source = SET2_SDI34;
	ldi R24,19
	sts _source,R24
	.dbline 826
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 827
; 			  }
	xjmp L144
L237:
	.dbline 828
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L239
	lds R24,_audio_source_max
	cpi R24,5
	brne L239
	.dbline 828
	.dbline 829
; 		 	  source = SET2_SDI12;
	ldi R24,18
	sts _source,R24
	.dbline 830
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 831
; 			  }
	xjmp L144
L239:
	.dbline 832
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L241
	.dbline 832
	.dbline 833
; 		 	  source = SET2_AES110;
	ldi R24,17
	sts _source,R24
	.dbline 834
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 835
; 			  }
	xjmp L144
L241:
	.dbline 836
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L243
	.dbline 836
	.dbline 837
; 		 	  source = SET2_AES75;
	ldi R24,16
	sts _source,R24
	.dbline 838
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 839
; 			  }
	xjmp L144
L243:
	.dbline 840
; 		 else{
	.dbline 841
; 		 	  source = SET2_ANALOG;
	ldi R24,15
	sts _source,R24
	.dbline 842
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 843
; 			  }
	.dbline 844
; 		 break;
	xjmp L144
L245:
	.dbline 847
; 
; 	 case SET3_AES75:
; 		 if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L246
	lds R24,_analog_available
	cpi R24,1
	brne L246
	.dbline 847
	.dbline 848
; 		 	  source = SET3_ANALOG;
	ldi R24,20
	sts _source,R24
	.dbline 849
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 850
; 			  }
	xjmp L144
L246:
	.dbline 851
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L248
	lds R24,_audio_source_max
	cpi R24,5
	brne L248
	.dbline 851
	.dbline 852
; 		 	  source = SET2_SDI34;
	ldi R24,19
	sts _source,R24
	.dbline 853
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 854
; 			  }
	xjmp L144
L248:
	.dbline 855
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L250
	lds R24,_audio_source_max
	cpi R24,5
	brne L250
	.dbline 855
	.dbline 856
; 		 	  source = SET2_SDI12;
	ldi R24,18
	sts _source,R24
	.dbline 857
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 858
; 			  }
	xjmp L144
L250:
	.dbline 859
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L252
	.dbline 859
	.dbline 860
; 		 	  source = SET2_AES110;
	ldi R24,17
	sts _source,R24
	.dbline 861
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 862
; 			  }
	xjmp L144
L252:
	.dbline 863
; 		 else{
	.dbline 864
; 		 	  source = SET2_AES75;
	ldi R24,16
	sts _source,R24
	.dbline 865
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 866
; 			  } 
	.dbline 867
; 		 break;
	xjmp L144
L254:
	.dbline 870
; 
; 	 case SET3_AES110:
; 		 if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L255
	.dbline 870
	.dbline 871
; 		 	 source = SET3_AES75;
	ldi R24,21
	sts _source,R24
	.dbline 872
; 			 mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 873
; 			 }
	xjmp L144
L255:
	.dbline 874
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L257
	lds R24,_analog_available
	cpi R24,1
	brne L257
	.dbline 874
	.dbline 875
; 		 	  source = SET3_ANALOG;
	ldi R24,20
	sts _source,R24
	.dbline 876
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 877
; 			  }
	xjmp L144
L257:
	.dbline 878
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L259
	lds R24,_audio_source_max
	cpi R24,5
	brne L259
	.dbline 878
	.dbline 879
; 		 	  source = SET2_SDI34;
	ldi R24,19
	sts _source,R24
	.dbline 880
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 881
; 			  }
	xjmp L144
L259:
	.dbline 882
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L261
	lds R24,_audio_source_max
	cpi R24,5
	brne L261
	.dbline 882
	.dbline 883
; 		 	  source = SET2_SDI12;
	ldi R24,18
	sts _source,R24
	.dbline 884
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 885
; 			  }
	xjmp L144
L261:
	.dbline 886
; 		 else{ 
	.dbline 887
; 		 	   source = SET2_AES110;
	ldi R24,17
	sts _source,R24
	.dbline 888
; 			   mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 889
; 			   }
	.dbline 890
; 		 break;
	xjmp L144
L263:
	.dbline 894
; 	
; 	 
; 	 case SET3_SDI12:
; 		 if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L264
	.dbline 894
	.dbline 895
; 		 	 source = SET3_AES110;
	ldi R24,22
	sts _source,R24
	.dbline 896
; 			 mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 897
; 			 }
	xjmp L144
L264:
	.dbline 898
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L266
	.dbline 898
	.dbline 899
; 		 	 source = SET3_AES75;
	ldi R24,21
	sts _source,R24
	.dbline 900
; 			 mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 901
; 			 }
	xjmp L144
L266:
	.dbline 902
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L268
	lds R24,_analog_available
	cpi R24,1
	brne L268
	.dbline 902
	.dbline 903
; 		 	  source = SET3_ANALOG;
	ldi R24,20
	sts _source,R24
	.dbline 904
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 905
; 			  }
	xjmp L144
L268:
	.dbline 906
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L270
	lds R24,_audio_source_max
	cpi R24,5
	brne L270
	.dbline 906
	.dbline 907
; 		 	  source = SET2_SDI34;
	ldi R24,19
	sts _source,R24
	.dbline 908
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 909
; 			  }
	xjmp L144
L270:
	.dbline 910
; 		 else{
	.dbline 911
; 		 	  source = SET2_SDI12;
	ldi R24,18
	sts _source,R24
	.dbline 912
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 913
; 			  }
	.dbline 914
; 		 break;
	xjmp L144
L272:
	.dbline 917
; 
; 	 case SET3_SDI34:
; 		 if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L273
	lds R24,_audio_source_max
	cpi R24,5
	brne L273
	.dbline 917
	.dbline 918
; 		 	  source = SET3_SDI12;
	ldi R24,23
	sts _source,R24
	.dbline 919
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 920
; 			  }
	xjmp L144
L273:
	.dbline 921
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L275
	.dbline 921
	.dbline 922
; 		 	  source = SET3_AES110;
	ldi R24,22
	sts _source,R24
	.dbline 923
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 924
; 			  }
	xjmp L144
L275:
	.dbline 925
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L277
	.dbline 925
	.dbline 926
; 		 	 source = SET3_AES75;
	ldi R24,21
	sts _source,R24
	.dbline 927
; 			 mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 928
; 			 }
	xjmp L144
L277:
	.dbline 929
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L279
	lds R24,_analog_available
	cpi R24,1
	brne L279
	.dbline 929
	.dbline 930
; 		 	  source = SET3_ANALOG;
	ldi R24,20
	sts _source,R24
	.dbline 931
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 932
; 			  }
	xjmp L144
L279:
	.dbline 933
; 		 else{
	.dbline 934
; 		 	  source = SET2_SDI34;
	ldi R24,19
	sts _source,R24
	.dbline 935
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 936
; 			  }
	.dbline 937
; 		 break;
	xjmp L144
L143:
	.dbline 941
	nop
	.dbline 942
L144:
	.dbline -2
L142:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e MODE6_TRANSLATE_PUSHBUTTONS _MODE6_TRANSLATE_PUSHBUTTONS fV
;          data1 -> R20
	.even
_MODE6_TRANSLATE_PUSHBUTTONS::
	xcall push_gset2
	mov R20,R16
	.dbline -1
	.dbline 946
; 		 
; 	 
; 	 default:
; 			NOP();
; 			}
; 	}
; /**************************************************************************/
; void MODE6_TRANSLATE_PUSHBUTTONS(unsigned char data1)
; {
	.dbline 947
;  	if (input_refresh == YES){
	lds R24,_input_refresh
	cpi R24,1
	breq X8
	xjmp L284
X8:
	.dbline 947
	.dbline 948
;  	   switch (screen){
	lds R22,_screen
	clr R23
	cpi R22,11
	ldi R30,0
	cpc R23,R30
	brne X9
	xjmp L379
X9:
	cpi R22,12
	ldi R30,0
	cpc R23,R30
	brne X10
	xjmp L393
X10:
	ldi R24,12
	ldi R25,0
	cp R24,R22
	cpc R25,R23
	brlt L435
L434:
	cpi R22,1
	ldi R30,0
	cpc R23,R30
	breq L289
	cpi R22,3
	ldi R30,0
	cpc R23,R30
	brne X11
	xjmp L322
X11:
	xjmp L286
L435:
	cpi R22,100
	ldi R30,0
	cpc R23,R30
	brne X12
	xjmp L287
X12:
	cpi R22,101
	ldi R30,0
	cpc R23,R30
	brne X13
	xjmp L287
X13:
	cpi R22,102
	ldi R30,0
	cpc R23,R30
	brne X14
	xjmp L287
X14:
	cpi R22,103
	ldi R30,0
	cpc R23,R30
	brne X15
	xjmp L287
X15:
	cpi R22,104
	ldi R30,0
	cpc R23,R30
	brne X16
	xjmp L287
X16:
	xjmp L286
X6:
	.dbline 948
L289:
	.dbline 950
; 	   case SOURCE_SCREEN:			// different source inputs
; 		 activity_counter = 0;		//reset the counter for supplementary screens
	clr R2
	clr R3
	sts _activity_counter+1,R3
	sts _activity_counter,R2
	.dbline 952
; 		 
; 		 communication_mode = SOURCE_SCREEN;
	ldi R24,1
	sts _communication_mode,R24
	.dbline 954
; 		 
;  		 if ((data1 & 0x02) != 0){ 	// input 4
	sbrs R20,1
	rjmp L290
	.dbline 954
	.dbline 961
;  	   	 	//refresh = YES;	   //you must update the screen to acknowledge the change
; 		 
; 			//preset = 0;
; 		    //input &= ~0xA9;
; 		    //preset_tally = 0;  				 // clear presets
; 			
; 			screen = PRESET_SCREEN;	 //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 962
; 		 	screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 963
;  	   	 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 965
; 		 	   
; 			communication_mode = PRESET_SCREEN;
	ldi R24,3
	sts _communication_mode,R24
	.dbline 967
; 		 
; 			if ((input & 0x40) == 0){
	lds R2,_input
	sbrc R2,6
	rjmp L292
	.dbline 967
	.dbline 968
; 			   input |=  0x40;	 // turn on input 4
	mov R24,R2
	ori R24,64
	sts _input,R24
	.dbline 969
; 			   input &= ~0x16;   // turn off input 1-3
	andi R24,233
	sts _input,R24
	.dbline 972
; 			   //input_number = NO4;
; 			   //s_input_number = NO4;
; 			   preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 973
; 			   preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 974
; 			   preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 976
; 			   	  
; 			   }
L292:
	.dbline 977
; 		 }
L290:
	.dbline 980
;  		 
; 		 
; 		 if ((data1 & 0x01) != 0){	 // preset D
	sbrs R20,0
	rjmp L294
	.dbline 980
	.dbline 987
; 		 	   //screen = PRESET_SCREEN;	 //next time in go to preset select screen
; 		 	   //screen_display = PRESET_SCREEN;	 // display the preset screen
;  	   	 	   //refresh = YES;	   //you must update the screen to acknowledge the change
; 		 	   
; 			   //communication_mode = PRESET_SCREEN;
; 		 
; 		 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 989
; 		 
; 			   preset = 0;
	clr R2
	sts _preset,R2
	.dbline 991
; 		       //input &= ~0xA9;
; 			   input &= ~0x56;
	lds R24,_input
	andi R24,169
	sts _input,R24
	.dbline 992
; 			   preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 994
; 			
; 		 	   if ((input & 0x80) == 0){
	sbrc R24,7
	rjmp L296
	.dbline 994
	.dbline 995
; 			   	  input |=  0x80;	  	 // turn on preset D
	ori R24,128
	sts _input,R24
	.dbline 996
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 1000
; 			   	  //preset = chD;
; 			   	  //preset_tally = input & PRESET_MASK;
; 				  //preset_selector = LEFT;
; 			   	  input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 1001
; 			   	  s_input_number = NO4;
	sts _s_input_number,R24
	.dbline 1002
; 				  }
L296:
	.dbline 1003
; 		 	}
L294:
	.dbline 1006
; 
; 			
; 		 if ((data1 & 0x08) != 0){ 	// input 3
	sbrs R20,3
	rjmp L298
	.dbline 1006
	.dbline 1013
;  	   	 	//refresh = YES;	   //you must update the screen to acknowledge the change
; 		 
; 		 	//preset = 0;
; 		    //input &= ~0xA9;
; 		    //preset_tally = 0;  				 // clear presets
; 			
; 			screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1014
; 		 	screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1015
;  	   	 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1017
; 		 	   
; 			communication_mode = PRESET_SCREEN;
	ldi R24,3
	sts _communication_mode,R24
	.dbline 1019
; 			
; 			if ((input & 0x10) == 0){
	lds R2,_input
	sbrc R2,4
	rjmp L300
	.dbline 1019
	.dbline 1020
; 			   input |= 0x10;	 // turn on input 3
	mov R24,R2
	ori R24,16
	sts _input,R24
	.dbline 1021
; 			   input &= ~0x46;	 // turn off input 1,2 and 4
	andi R24,185
	sts _input,R24
	.dbline 1024
; 			   //input_number = NO3;
; 			   //s_input_number = NO3;
; 			   preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 1025
; 			   preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 1026
; 			   preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 1027
; 			   }
L300:
	.dbline 1028
; 		    }
L298:
	.dbline 1030
;  		 
; 			if ((data1 & 0x04) != 0){ 	// preset C
	sbrs R20,2
	rjmp L302
	.dbline 1030
	.dbline 1037
;  	   	 	   //screen = PRESET_SCREEN;	   //next time in go to preset select screen
; 		 	   //screen_display = PRESET_SCREEN;	 // display the preset screen
;  	   	 	   //refresh = YES;	   //you must update the screen to acknowledge the change
; 		 	   
; 			   //communication_mode = PRESET_SCREEN;
; 			   
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1039
; 		 
; 		 	   preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1041
; 		       //input &= ~0xA9;
; 			   input &= ~0x56;
	lds R24,_input
	andi R24,169
	sts _input,R24
	.dbline 1042
; 			   preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 1045
; 			
; 		 
; 		 	   if ((input & 0x20) == 0){
	sbrc R24,5
	rjmp L304
	.dbline 1045
	.dbline 1046
; 			   	  input |=  0x20;	  	 // turn on preset C
	ori R24,32
	sts _input,R24
	.dbline 1047
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 1051
; 			   	  //preset = chC;
; 			   	  //preset_tally = input & PRESET_MASK;
; 				  //preset_selector = LEFT;
; 				  input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	.dbline 1052
; 			   	  s_input_number = NO3;
	sts _s_input_number,R24
	.dbline 1053
; 			      }
L304:
	.dbline 1054
; 		 	}
L302:
	.dbline 1057
; 		 	
; 		 
; 		 if ((data1 & 0x20) != 0){ 	// input 2
	sbrs R20,5
	rjmp L306
	.dbline 1057
	.dbline 1064
; 		 	//refresh = YES;	   //you must update the screen to acknowledge the change
; 		 
; 		 	//preset = 0;
; 		    //input &= ~0xA9;
; 		    //preset_tally = 0;  				 // clear presets
; 			
; 			screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1065
; 		 	screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1066
;  	   	 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1068
; 		 
; 		 	communication_mode = PRESET_SCREEN;
	ldi R24,3
	sts _communication_mode,R24
	.dbline 1071
; 			   
; 			
; 			if ((input & 0x04) == 0){
	lds R2,_input
	sbrc R2,2
	rjmp L308
	.dbline 1071
	.dbline 1072
; 			   input |= 0x04;	 // turn on input 2
	mov R24,R2
	ori R24,4
	sts _input,R24
	.dbline 1073
; 			   input &= ~0x52;	 // turn off input 1,3 and 4
	andi R24,173
	sts _input,R24
	.dbline 1076
; 			   //input_number = NO2;
; 			   //s_input_number = NO2;
; 			   preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 1077
; 			   preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 1078
; 			   preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 1079
; 			   }
L308:
	.dbline 1080
; 		 }
L306:
	.dbline 1082
;  		 
; 		 if ((data1 & 0x10) != 0){ 	// preset B
	sbrs R20,4
	rjmp L310
	.dbline 1082
	.dbline 1089
;  	   	 	   //screen = PRESET_SCREEN;	   //next time in go to preset select screen
; 		 	   //screen_display = PRESET_SCREEN;	 // display the preset screen
;  	   	 	   //refresh = YES;	   //you must update the screen to acknowledge the change
; 		 
; 		 	   //communication_mode = PRESET_SCREEN;
; 			   
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1091
; 		 
; 		 	   preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1093
; 		       //input &= ~0xA9;
; 			   input &= ~0x56;
	lds R24,_input
	andi R24,169
	sts _input,R24
	.dbline 1094
; 			   preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 1096
; 			
; 		 	   if ((input & 0x08) == 0){
	sbrc R24,3
	rjmp L312
	.dbline 1096
	.dbline 1097
; 			   	  input |=  0x08;	  	 // turn on preset B
	ori R24,8
	sts _input,R24
	.dbline 1098
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 1102
; 			   	  //preset = chB;
; 			   	  //preset_tally = input & PRESET_MASK;
; 				  //preset_selector = LEFT;
; 				  input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	.dbline 1103
; 			   	  s_input_number = NO2;
	sts _s_input_number,R24
	.dbline 1105
; 			   
; 			   	  }
L312:
	.dbline 1106
; 		 	}
L310:
	.dbline 1108
; 		
; 		 if ((data1 & 0x40) != 0){ 	// input 1
	sbrs R20,6
	rjmp L314
	.dbline 1108
	.dbline 1115
; 		 	//refresh = YES;	   //you must update the screen to acknowledge the change
; 		 
; 		 	//preset = 0;
; 		    //input &= ~0xA9;
; 		    //preset_tally = 0;  				 // clear presets
; 			
; 			screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1116
; 		 	screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1117
;  	   	 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1119
; 		 
; 		 	communication_mode = PRESET_SCREEN;
	ldi R24,3
	sts _communication_mode,R24
	.dbline 1121
; 			
; 			if ((input & 0x02) == 0){
	lds R2,_input
	sbrc R2,1
	rjmp L316
	.dbline 1121
	.dbline 1122
; 			   input |= 0x02;	 // turn on input 1
	mov R24,R2
	ori R24,2
	sts _input,R24
	.dbline 1123
; 			   input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 1126
; 			   //input_number = NO1;
; 			   //s_input_number = NO1;
; 			   preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 1127
; 			   preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 1128
; 			   preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 1129
; 			   }
L316:
	.dbline 1130
; 		 }
L314:
	.dbline 1132
; 			 	
; 			if ((data1 & 0x80) != 0){ 	// preset A
	sbrs R20,7
	rjmp L318
	.dbline 1132
	.dbline 1138
;  	   	 	   //screen = PRESET_SCREEN;	   //next time in go to preset select screen
; 		 	   //screen_display = PRESET_SCREEN;	 // display the preset screen
;  	   	 	   //refresh = YES;	   //you must update the screen to acknowledge the change
; 		 
; 		 	   //communication_mode = PRESET_SCREEN;
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1140
; 		 
; 		 	   preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1141
; 		       input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 1142
; 		       preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 1144
; 			
; 		 	   if ((input & 0x01) == 0){
	sbrc R24,0
	rjmp L320
	.dbline 1144
	.dbline 1145
; 			   	  input |=  0x01;	  	 // turn on preset A
	ori R24,1
	sts _input,R24
	.dbline 1146
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 1150
; 			   	  //preset = chA;
; 			   	  //preset_tally = input & PRESET_MASK;
; 				  //preset_selector = LEFT;
; 				  input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	.dbline 1151
; 			   	  s_input_number = NO1;
	sts _s_input_number,R24
	.dbline 1152
; 			   	  }
L320:
	.dbline 1153
; 		    }
L318:
	.dbline 1155
; 		   
; 		 SAVE_INPUT_SOURCE_INFORMATION();
	xcall _SAVE_INPUT_SOURCE_INFORMATION
	.dbline 1156
; 		 PROCESS_AUDIO_SOURCE(source);
	lds R16,_source
	xcall _PROCESS_AUDIO_SOURCE
	.dbline 1158
; 		 
; 		 break;
	xjmp L287
L322:
	.dbline 1161
; 		 
; 	case PRESET_SCREEN:			// different mix inputs
; 		 activity_counter = 0;
	clr R2
	clr R3
	sts _activity_counter+1,R3
	sts _activity_counter,R2
	.dbline 1162
; 		 screen_display = PRESET_SCREEN;	 // display the source screen
	ldi R24,3
	sts _screen_display,R24
	.dbline 1165
;  		 //information_refresh = YES; // send preset information
; 		 
; 		 communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 1166
; 		 communication_monitor_counter = 0;
	sts _communication_monitor_counter+1,R3
	sts _communication_monitor_counter,R2
	.dbline 1169
; 		 
;  		 //if ((data1 & 0x01) != 0){	 // preset D
; 		 if ((data1 & 0x02) != 0){		 //input 4
	sbrs R20,1
	rjmp L323
	.dbline 1169
	.dbline 1170
; 		 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1171
; 		 	   screen = PRESET_SCREEN;	 //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1172
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1174
;  	   	 	   //if (((input & 0x80) != 0) && (preset_selector == LEFT)){
; 			   if (((input & 0x40) != 0) && (preset_selector == LEFT)){
	lds R2,_input
	sbrs R2,6
	rjmp L325
	lds R2,_preset_selector
	tst R2
	brne L325
	.dbline 1174
	.dbline 1177
; 			   	  //input |=  0x80;	  	 // turn on preset D
; 			   	  //input &= ~0x29;    	 // turn off input A-C
; 				  input |= 0x40;
	lds R24,_input
	ori R24,64
	sts _input,R24
	.dbline 1178
; 				  input &= ~0x16;
	andi R24,233
	sts _input,R24
	.dbline 1179
; 				  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 1180
; 			   	  preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 1181
; 				  preset_selector = RIGHT;
	ldi R24,1
	sts _preset_selector,R24
	.dbline 1182
; 			   	  }
	xjmp L326
L325:
	.dbline 1184
; 			   //else if (((input & 0x80) != 0) && (preset_selector == RIGHT)){
; 			   else if (((input & 0x40) != 0) && (preset_selector == RIGHT)){
	lds R2,_input
	sbrs R2,6
	rjmp L327
	lds R24,_preset_selector
	cpi R24,1
	brne L327
	.dbline 1184
	.dbline 1187
; 			   	  //input |=  0x80;	  	 // turn on preset D
; 			   	  //input &= ~0x29;    	 // turn off input A-C
; 				  input |= 0x40;
	mov R24,R2
	ori R24,64
	sts _input,R24
	.dbline 1188
; 				  input &= ~0x16;
	andi R24,233
	sts _input,R24
	.dbline 1189
; 				  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 1190
; 			   	  preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 1191
; 			   	  preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 1192
; 			 	  }
	xjmp L328
L327:
	.dbline 1194
; 			   //else if (((input & 0x80) != 0) && (preset_selector == LEFT_AND_RIGHT)){
; 			   else if (((input & 0x40) != 0) && (preset_selector == LEFT_AND_RIGHT)){
	lds R2,_input
	sbrs R2,6
	rjmp L329
	lds R24,_preset_selector
	cpi R24,2
	brne L329
	.dbline 1194
	.dbline 1197
; 			   	  //input |=  0x80;	  	 // turn on preset D
; 			   	  //input &= ~0x29;    	 // turn off input A-C
; 				  input |= 0x40;
	mov R24,R2
	ori R24,64
	sts _input,R24
	.dbline 1198
; 				  input &= ~0x16;
	andi R24,233
	sts _input,R24
	.dbline 1199
; 				  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 1200
; 			   	  preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 1201
; 			   	  preset_selector = LEFT_PLUS_RIGHT;
	ldi R24,3
	sts _preset_selector,R24
	.dbline 1202
; 			 	  }
	xjmp L330
L329:
	.dbline 1204
; 			   //else if (((input & 0x80) != 0) && (preset_selector == LEFT_PLUS_RIGHT)){
; 			   else if (((input & 0x40) != 0) && (preset_selector == LEFT_PLUS_RIGHT)){
	lds R2,_input
	sbrs R2,6
	rjmp L331
	lds R24,_preset_selector
	cpi R24,3
	brne L331
	.dbline 1204
	.dbline 1206
; 			   	  //input &= ~0x80;		// turn off preset D
; 				  input &= ~0x40;
	mov R24,R2
	andi R24,191
	sts _input,R24
	.dbline 1207
; 				  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1208
; 			   	  preset_tally = input & MODE6_PRESET_MASK;
	andi R24,86
	sts _preset_tally,R24
	.dbline 1209
; 				  preset_selector = LEFT_AND_RIGHT_OFF;
	ldi R24,255
	sts _preset_selector,R24
	.dbline 1210
; 			   	  }
	xjmp L332
L331:
	.dbline 1211
; 			   else{
	.dbline 1214
; 			   	  //input |=  0x80;	  	 // turn on preset D
; 			   	  //input &= ~0x29;    	 // turn off input A-C
; 				  input |= 0x40;
	lds R24,_input
	ori R24,64
	sts _input,R24
	.dbline 1215
; 				  input &= ~0x16;
	andi R24,233
	sts _input,R24
	.dbline 1216
; 				  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 1217
; 			   	  preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 1218
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 1219
; 			   	  }
L332:
L330:
L328:
L326:
	.dbline 1220
; 		 	}
L323:
	.dbline 1222
; 		 	//if ((data1 & 0x04) != 0){ 	// preset C
; 			if ((data1 & 0x08) != 0){
	sbrs R20,3
	rjmp L333
	.dbline 1222
	.dbline 1223
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1224
; 		 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1225
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1228
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   //if (((input & 0x20) != 0) && (preset_selector == LEFT)){
; 			   if (((input & 0x10) != 0) && (preset_selector == LEFT)){
	lds R2,_input
	sbrs R2,4
	rjmp L335
	lds R2,_preset_selector
	tst R2
	brne L335
	.dbline 1228
	.dbline 1231
; 			   	  //input |=  0x20;	  	 // turn on preset C
; 			   	  //input &= ~0x89;    	 // turn off input A,B,D
; 				  input |= 0x10;
	lds R24,_input
	ori R24,16
	sts _input,R24
	.dbline 1232
; 				  input &= ~0x46;
	andi R24,185
	sts _input,R24
	.dbline 1233
; 				  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 1234
; 			   	  preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 1235
; 				  preset_selector = RIGHT;
	ldi R24,1
	sts _preset_selector,R24
	.dbline 1236
; 			   	  }
	xjmp L336
L335:
	.dbline 1238
; 			   //else if (((input & 0x20) != 0) && (preset_selector == RIGHT)){
; 			   else if (((input & 0x10) != 0) && (preset_selector == RIGHT)){
	lds R2,_input
	sbrs R2,4
	rjmp L337
	lds R24,_preset_selector
	cpi R24,1
	brne L337
	.dbline 1238
	.dbline 1241
; 			   	  //input |=  0x20;	  	 // turn on preset C
; 			   	  //input &= ~0x89;    	 // turn off input A,B,D
; 				  input |= 0x10;
	mov R24,R2
	ori R24,16
	sts _input,R24
	.dbline 1242
; 				  input &= ~0x46;
	andi R24,185
	sts _input,R24
	.dbline 1243
; 				  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 1244
; 			   	  preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 1245
; 				  preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 1246
; 			   	  }
	xjmp L338
L337:
	.dbline 1248
; 			   //else if (((input & 0x20) != 0) && (preset_selector == LEFT_AND_RIGHT)){
; 			   else if (((input & 0x10) != 0) && (preset_selector == LEFT_AND_RIGHT)){
	lds R2,_input
	sbrs R2,4
	rjmp L339
	lds R24,_preset_selector
	cpi R24,2
	brne L339
	.dbline 1248
	.dbline 1251
; 			   	  //input |=  0x20;	  	 // turn on preset C
; 			   	  //input &= ~0x89;    	 // turn off input A,B,D
; 				  input |= 0x10;
	mov R24,R2
	ori R24,16
	sts _input,R24
	.dbline 1252
; 				  input &= ~0x46;
	andi R24,185
	sts _input,R24
	.dbline 1253
; 				  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 1254
; 			   	  preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 1255
; 				  preset_selector = LEFT_PLUS_RIGHT;
	ldi R24,3
	sts _preset_selector,R24
	.dbline 1256
; 			   	  }
	xjmp L340
L339:
	.dbline 1258
; 			   //else if (((input & 0x20) != 0) && (preset_selector == LEFT_PLUS_RIGHT)){
; 			   else if (((input & 0x10) != 0) && (preset_selector == LEFT_PLUS_RIGHT)){
	lds R2,_input
	sbrs R2,4
	rjmp L341
	lds R24,_preset_selector
	cpi R24,3
	brne L341
	.dbline 1258
	.dbline 1260
; 			   	  //input &= ~0x20;		// turn off preset C
; 				  input &= ~0x10;
	mov R24,R2
	andi R24,239
	sts _input,R24
	.dbline 1261
; 				  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1262
; 			   	  preset_tally = input & MODE6_PRESET_MASK;
	andi R24,86
	sts _preset_tally,R24
	.dbline 1263
; 				  preset_selector = LEFT_AND_RIGHT_OFF;
	ldi R24,255
	sts _preset_selector,R24
	.dbline 1264
; 			   	  }
	xjmp L342
L341:
	.dbline 1265
; 			   else{
	.dbline 1268
; 			   	  //input |=  0x20;	  	 // turn on preset C
; 			   	  //input &= ~0x89;    	 // turn off input A,B,D
; 				  input |= 0x10;
	lds R24,_input
	ori R24,16
	sts _input,R24
	.dbline 1269
; 				  input &= ~0x46;
	andi R24,185
	sts _input,R24
	.dbline 1270
; 				  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 1271
; 			   	  preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 1272
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 1273
; 			   	  }
L342:
L340:
L338:
L336:
	.dbline 1274
; 		 	}
L333:
	.dbline 1276
; 		 	//if ((data1 & 0x10) != 0){ 	// preset B
; 			if ((data1 & 0x20) != 0){
	sbrs R20,5
	rjmp L343
	.dbline 1276
	.dbline 1277
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1278
; 		 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1279
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1282
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   //if (((input & 0x08) != 0) && (preset_selector == LEFT)){
; 			   if (((input & 0x04) != 0) && (preset_selector == LEFT)){
	lds R2,_input
	sbrs R2,2
	rjmp L345
	lds R2,_preset_selector
	tst R2
	brne L345
	.dbline 1282
	.dbline 1285
; 			   	  //input |=  0x08;	  	 // turn on preset B
; 			   	  //input &= ~0xA1;    	 // turn off input A,C,D
; 				  input |= 0x04;
	lds R24,_input
	ori R24,4
	sts _input,R24
	.dbline 1286
; 				  input &= ~0x52;
	andi R24,173
	sts _input,R24
	.dbline 1287
; 				  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 1288
; 			   	  preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 1289
; 				  preset_selector = RIGHT;
	ldi R24,1
	sts _preset_selector,R24
	.dbline 1290
; 			   	  }
	xjmp L346
L345:
	.dbline 1292
; 			   //else if (((input & 0x08) != 0) && (preset_selector == RIGHT)){
; 			   else if (((input & 0x04) != 0) && (preset_selector == RIGHT)){
	lds R2,_input
	sbrs R2,2
	rjmp L347
	lds R24,_preset_selector
	cpi R24,1
	brne L347
	.dbline 1292
	.dbline 1295
; 			   	  //input |=  0x08;	  	 // turn on preset B
; 			   	  //input &= ~0xA1;    	 // turn off input A,C,D
; 				  input |= 0x04;
	mov R24,R2
	ori R24,4
	sts _input,R24
	.dbline 1296
; 				  input &= ~0x52;
	andi R24,173
	sts _input,R24
	.dbline 1297
; 				  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 1298
; 			   	  preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 1299
; 				  preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 1300
; 			   	  }
	xjmp L348
L347:
	.dbline 1302
; 			   //else if (((input & 0x08) != 0) && (preset_selector == LEFT_AND_RIGHT)){
; 			   else if (((input & 0x04) != 0) && (preset_selector == LEFT_AND_RIGHT)){
	lds R2,_input
	sbrs R2,2
	rjmp L349
	lds R24,_preset_selector
	cpi R24,2
	brne L349
	.dbline 1302
	.dbline 1305
; 			   	  //input |=  0x08;	  	 // turn on preset B
; 			   	  //input &= ~0xA1;    	 // turn off input A,C,D
; 				  input |= 0x04;
	mov R24,R2
	ori R24,4
	sts _input,R24
	.dbline 1306
; 				  input &= ~0x52;
	andi R24,173
	sts _input,R24
	.dbline 1307
; 				  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 1308
; 			   	  preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 1309
; 				  preset_selector = LEFT_PLUS_RIGHT;
	ldi R24,3
	sts _preset_selector,R24
	.dbline 1310
; 			   	  }
	xjmp L350
L349:
	.dbline 1312
; 			   //else if (((input & 0x08) != 0) && (preset_selector == LEFT_PLUS_RIGHT)){
; 			   else if (((input & 0x04) != 0) && (preset_selector == LEFT_PLUS_RIGHT)){
	lds R2,_input
	sbrs R2,2
	rjmp L351
	lds R24,_preset_selector
	cpi R24,3
	brne L351
	.dbline 1312
	.dbline 1314
; 			   	  //input &= ~0x08;		// turn off preset B
; 				  input &= ~0x04;
	mov R24,R2
	andi R24,251
	sts _input,R24
	.dbline 1315
; 				  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1316
; 			   	  preset_tally = input & MODE6_PRESET_MASK;
	andi R24,86
	sts _preset_tally,R24
	.dbline 1317
; 				  preset_selector = LEFT_AND_RIGHT_OFF;
	ldi R24,255
	sts _preset_selector,R24
	.dbline 1318
; 			   	  }
	xjmp L352
L351:
	.dbline 1319
; 			   else{
	.dbline 1322
; 			   	  //input |=  0x08;	  	 // turn on preset B
; 			   	  //input &= ~0xA1;    	 // turn off input A,C,D
; 				  input |= 0x04;
	lds R24,_input
	ori R24,4
	sts _input,R24
	.dbline 1323
; 				  input &= ~0x52;
	andi R24,173
	sts _input,R24
	.dbline 1324
; 				  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 1325
; 			   	  preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 1326
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 1327
; 			   	  }
L352:
L350:
L348:
L346:
	.dbline 1328
; 		 	}
L343:
	.dbline 1330
; 		 	//if ((data1 & 0x80) != 0){ 	// preset A
; 			if ((data1 & 0x40) != 0){
	sbrs R20,6
	rjmp L353
	.dbline 1330
	.dbline 1331
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1332
; 		 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1333
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1336
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   //if (((input & 0x01) != 0) && (preset_selector == LEFT)){
; 			   if (((input & 0x02) != 0) && (preset_selector == LEFT)){
	lds R2,_input
	sbrs R2,1
	rjmp L355
	lds R2,_preset_selector
	tst R2
	brne L355
	.dbline 1336
	.dbline 1339
; 			   	  //input |=  0x01;	  	 // turn on preset A
; 			   	  //input &= ~0xA8;    	 // turn off input B-D
; 				  input |= 0x02;
	lds R24,_input
	ori R24,2
	sts _input,R24
	.dbline 1340
; 				  input &= ~0x54;
	andi R24,171
	sts _input,R24
	.dbline 1341
; 				  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 1342
; 			   	  preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 1343
; 				  preset_selector = RIGHT;
	ldi R24,1
	sts _preset_selector,R24
	.dbline 1344
; 			   	  }
	xjmp L356
L355:
	.dbline 1346
; 			   //else if (((input & 0x01) != 0) && (preset_selector == RIGHT)){
; 			   else if (((input & 0x02) != 0) && (preset_selector == RIGHT)){
	lds R2,_input
	sbrs R2,1
	rjmp L357
	lds R24,_preset_selector
	cpi R24,1
	brne L357
	.dbline 1346
	.dbline 1349
; 			   	  //input |=  0x01;	  	 // turn on preset A
; 			   	  //input &= ~0xA8;    	 // turn off input B-D
; 				  input |= 0x02;
	mov R24,R2
	ori R24,2
	sts _input,R24
	.dbline 1350
; 				  input &= ~0x54;
	andi R24,171
	sts _input,R24
	.dbline 1351
; 				  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 1352
; 			   	  preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 1353
; 				  preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 1354
; 			   	  }
	xjmp L358
L357:
	.dbline 1356
; 			   //else if (((input & 0x01) != 0) && (preset_selector == LEFT_AND_RIGHT)){
; 			   else if (((input & 0x02) != 0) && (preset_selector == LEFT_AND_RIGHT)){
	lds R2,_input
	sbrs R2,1
	rjmp L359
	lds R24,_preset_selector
	cpi R24,2
	brne L359
	.dbline 1356
	.dbline 1359
; 			   	  //input |=  0x01;	  	 // turn on preset A
; 			   	  //input &= ~0xA8;    	 // turn off input B-D
; 				  input |= 0x02;
	mov R24,R2
	ori R24,2
	sts _input,R24
	.dbline 1360
; 				  input &= ~0x54;
	andi R24,171
	sts _input,R24
	.dbline 1361
; 				  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 1362
; 			   	  preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 1363
; 				  preset_selector = LEFT_PLUS_RIGHT;
	ldi R24,3
	sts _preset_selector,R24
	.dbline 1364
; 			   	  }
	xjmp L360
L359:
	.dbline 1366
; 			   //else if (((input & 0x01) != 0) && (preset_selector == LEFT_PLUS_RIGHT)){
; 			   else if (((input & 0x02) != 0) && (preset_selector == LEFT_PLUS_RIGHT)){
	lds R2,_input
	sbrs R2,1
	rjmp L361
	lds R24,_preset_selector
	cpi R24,3
	brne L361
	.dbline 1366
	.dbline 1368
; 			   	  //input &= ~0x01;		// turn off preset A
; 				  input &= ~0x02;
	mov R24,R2
	andi R24,253
	sts _input,R24
	.dbline 1369
; 				  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1370
; 			   	  preset_tally = input & MODE6_PRESET_MASK;
	andi R24,86
	sts _preset_tally,R24
	.dbline 1371
; 				  preset_selector = LEFT_AND_RIGHT_OFF;
	ldi R24,255
	sts _preset_selector,R24
	.dbline 1372
; 			   	  }
	xjmp L362
L361:
	.dbline 1373
; 			   else{
	.dbline 1376
; 			   	  //input |=  0x01;	  	 // turn on preset A
; 			   	  //input &= ~0xA8;    	 // turn off input B-D
; 				  input |= 0x02;
	lds R24,_input
	ori R24,2
	sts _input,R24
	.dbline 1377
; 				  input &= ~0x54;
	andi R24,171
	sts _input,R24
	.dbline 1378
; 				  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 1379
; 			   	  preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 1380
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 1381
; 			   	  }
L362:
L360:
L358:
L356:
	.dbline 1382
; 		    }
L353:
	.dbline 1387
; 		 
; 		 // SOURCE CHANGES
; 		 
; 		 //if ((data1 & 0x02) != 0){ 	// input 4
; 		 if ((data1 & 0x01) != 0){
	sbrs R20,0
	rjmp L363
	.dbline 1387
	.dbline 1389
; 		 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 1390
; 		 	screen_display = INFORMATION_SCREEN;	 // display the source screen
	sts _screen_display,R2
	.dbline 1391
; 		 	preset = 0;
	sts _preset,R2
	.dbline 1393
; 		    //input &= ~0xA9;
; 			input &= ~0x56;
	lds R24,_input
	andi R24,169
	sts _input,R24
	.dbline 1394
; 			preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 1395
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1397
; 		 
; 		 	communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 1400
; 		 
; 			//if ((input & 0x40) == 0){
; 			if ((input & 0x80) == 0){
	lds R2,_input
	sbrc R2,7
	rjmp L365
	.dbline 1400
	.dbline 1403
; 			   //input |=  0x40;	 // turn on input 4
; 			   //input &= ~0x16;   // turn off input 1-3
; 			   input |= 0x80;
	mov R24,R2
	ori R24,128
	sts _input,R24
	.dbline 1404
; 			   input &= ~0x29;
	andi R24,214
	sts _input,R24
	.dbline 1405
; 			   input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 1406
; 			   s_input_number = NO4;
	sts _s_input_number,R24
	.dbline 1407
; 			   }
L365:
	.dbline 1408
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 1409
; 		 }
L363:
	.dbline 1411
; 		 //if ((data1 & 0x08) != 0){ 	// input 3
; 		 if ((data1 & 0x04) != 0){
	sbrs R20,2
	rjmp L367
	.dbline 1411
	.dbline 1413
; 		 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 1414
; 		 	screen_display = INFORMATION_SCREEN;	 // display the source screen
	sts _screen_display,R2
	.dbline 1415
; 		 	preset = 0;
	sts _preset,R2
	.dbline 1417
; 		    //input &= ~0xA9;
; 			input &= ~0x56;
	lds R24,_input
	andi R24,169
	sts _input,R24
	.dbline 1418
; 			preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 1419
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1421
; 		 
; 		 	communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 1424
; 		 
; 			//if ((input & 0x10) == 0){
; 			if ((input & 0x20) == 0){
	lds R2,_input
	sbrc R2,5
	rjmp L369
	.dbline 1424
	.dbline 1427
; 			   //input |= 0x10;	 // turn on input 3
; 			   //input &= ~0x46;	 // turn off input 1,2 and 4
; 			   input |= 0x20;
	mov R24,R2
	ori R24,32
	sts _input,R24
	.dbline 1428
; 			   input &= ~0x89;
	andi R24,118
	sts _input,R24
	.dbline 1429
; 			   input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	.dbline 1430
; 			   s_input_number = NO3;
	sts _s_input_number,R24
	.dbline 1431
; 			   }
L369:
	.dbline 1432
; 		  PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 1433
; 		 }
L367:
	.dbline 1435
;  		 //if ((data1 & 0x20) != 0){ 	// input 2
; 		 if ((data1 & 0x10) != 0){
	sbrs R20,4
	rjmp L371
	.dbline 1435
	.dbline 1437
; 		 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 1438
; 		 	screen_display = INFORMATION_SCREEN;	 // display the source screen
	sts _screen_display,R2
	.dbline 1439
; 		 	preset = 0;
	sts _preset,R2
	.dbline 1441
; 		    //input &= ~0xA9;
; 			input &= ~0x56;
	lds R24,_input
	andi R24,169
	sts _input,R24
	.dbline 1442
; 			preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 1443
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1445
; 		    
; 			communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 1448
; 		 
; 			//if ((input & 0x04) == 0){
; 			if ((input & 0x08) == 0){
	lds R2,_input
	sbrc R2,3
	rjmp L373
	.dbline 1448
	.dbline 1451
; 			   //input |= 0x04;	 // turn on input 2
; 			   //input &= ~0x52;	 // turn off input 1,3 and 4
; 			   input |= 0x08;
	mov R24,R2
	ori R24,8
	sts _input,R24
	.dbline 1452
; 			   input &= ~0xA1;
	andi R24,94
	sts _input,R24
	.dbline 1453
; 			   input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	.dbline 1454
; 			   s_input_number = NO2;
	sts _s_input_number,R24
	.dbline 1455
; 			   }
L373:
	.dbline 1456
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 1457
; 		 }
L371:
	.dbline 1459
;  		 //if ((data1 & 0x40) != 0){ 	// input 1
; 		 if ((data1 & 0x80) != 0){
	sbrs R20,7
	rjmp L375
	.dbline 1459
	.dbline 1461
; 		 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		    screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 1462
; 		 	screen_display = INFORMATION_SCREEN;	 // display the source screen
	sts _screen_display,R2
	.dbline 1463
; 		 	preset = 0;
	sts _preset,R2
	.dbline 1465
; 		    //input &= ~0xA9;
; 			input &= ~0x56;
	lds R24,_input
	andi R24,169
	sts _input,R24
	.dbline 1466
; 			preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 1467
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1469
; 		 
; 		    communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 1472
; 		 
; 			//if ((input & 0x02) == 0){
; 			if ((input & 0x01) == 0){
	lds R2,_input
	sbrc R2,0
	rjmp L377
	.dbline 1472
	.dbline 1475
; 			   //input |= 0x02;	 // turn on input 1
; 			   //input &= ~ 0x54;	 // turn off input 2-4
; 			   input |= 0x01;
	mov R24,R2
	ori R24,1
	sts _input,R24
	.dbline 1476
; 			   input &= ~0xA8;
	andi R24,87
	sts _input,R24
	.dbline 1477
; 			   input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	.dbline 1478
; 			   s_input_number = NO1;
	sts _s_input_number,R24
	.dbline 1479
; 			   }
L377:
	.dbline 1480
; 		   PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 1481
; 		   }
L375:
	.dbline 1483
; 		   
; 		 SAVE_INPUT_SOURCE_INFORMATION();
	xcall _SAVE_INPUT_SOURCE_INFORMATION
	.dbline 1484
; 	  	 PROCESS_AUDIO_SOURCE(source);
	lds R16,_source
	xcall _PROCESS_AUDIO_SOURCE
	.dbline 1486
; 		 
; 		 break;
	xjmp L287
L379:
	.dbline 1489
; 	
; 	case LEFT_MIX_SCREEN:
; 		 refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1491
; 		 
; 		 communication_mode = LEFT_MIX_SCREEN;
	ldi R24,11
	sts _communication_mode,R24
	.dbline 1493
; 		 
; 		 if (preset_index == PRESETA){
	lds R2,_preset_index
	tst R2
	brne L380
	.dbline 1493
	.dbline 1494
; 			STORE_MIX_CHANNELS_VALUESA_L(data1);
	mov R16,R20
	xcall _STORE_MIX_CHANNELS_VALUESA_L
	.dbline 1495
; 			REFRESH_MIX_OUTPUT_LEDSA_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSA_L
	.dbline 1496
; 			command1 = mix_channelsA_Ldata;
	lds R2,_mix_channelsA_Ldata
	sts _command1,R2
	.dbline 1497
; 			}
L380:
	.dbline 1499
; 		 
; 		 if (preset_index == PRESETB){
	lds R24,_preset_index
	cpi R24,1
	brne L382
	.dbline 1499
	.dbline 1500
; 		 	STORE_MIX_CHANNELS_VALUESB_L(data1);
	mov R16,R20
	xcall _STORE_MIX_CHANNELS_VALUESB_L
	.dbline 1501
; 			REFRESH_MIX_OUTPUT_LEDSB_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSB_L
	.dbline 1502
; 			command1 = mix_channelsB_Ldata;
	lds R2,_mix_channelsB_Ldata
	sts _command1,R2
	.dbline 1503
; 			}
L382:
	.dbline 1505
; 		 
; 		 if (preset_index == PRESETC){
	lds R24,_preset_index
	cpi R24,2
	brne L384
	.dbline 1505
	.dbline 1506
; 		 	STORE_MIX_CHANNELS_VALUESC_L(data1);
	mov R16,R20
	xcall _STORE_MIX_CHANNELS_VALUESC_L
	.dbline 1507
; 			REFRESH_MIX_OUTPUT_LEDSC_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSC_L
	.dbline 1508
; 			command1 = mix_channelsC_Ldata;
	lds R2,_mix_channelsC_Ldata
	sts _command1,R2
	.dbline 1509
; 			}
L384:
	.dbline 1511
; 		 
; 		 if (preset_index == PRESETD){
	lds R24,_preset_index
	cpi R24,3
	brne L386
	.dbline 1511
	.dbline 1512
; 		 	STORE_MIX_CHANNELS_VALUESD_L(data1);
	mov R16,R20
	xcall _STORE_MIX_CHANNELS_VALUESD_L
	.dbline 1513
; 			REFRESH_MIX_OUTPUT_LEDSD_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSD_L
	.dbline 1514
; 			command1 = mix_channelsD_Ldata;
	lds R2,_mix_channelsD_Ldata
	sts _command1,R2
	.dbline 1515
; 			}
L386:
	.dbline 1517
; 			
; 		 user_change = YES;		   // do not show the MIX SETUP window
	ldi R24,1
	sts _user_change,R24
	.dbline 1519
; 		 		  
; 		 break;
	xjmp L287
X7:
	.dbline 1523
; 	
; 	case SETUP_SCREEN:
; 		 // if in SETUP the pushbuttons will do nothing
; 		 break;
	.dbline 1527
; 	
; 	case SYSTEM_SETUP_SCREEN:
; 		 // if in SYSTEM SETUP the pushbuttons will do nothing
; 		 break;
	.dbline 1531
; 	
; 	case ASSIGN_SETUP_SCREEN:
; 		 // if in ASSIGN SETUP the pushbuttons will do nothing
; 		 break;
	.dbline 1535
; 		 
; 	case VERSION_SCREEN:
; 		 // if in VERSION the pushbuttons will do nothing
; 		 break;
	.dbline 1539
; 	
; 	case INPUT_SCREEN:
; 		 // if in INPUT the pushbuttons will do nothing
; 		 break;
L393:
	.dbline 1542
; 		 	 
; 	case RIGHT_MIX_SCREEN:
; 		 refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1544
; 		 
; 		 communication_mode = RIGHT_MIX_SCREEN;
	ldi R24,12
	sts _communication_mode,R24
	.dbline 1546
; 		 
; 		 if (preset_index == PRESETA){
	lds R2,_preset_index
	tst R2
	brne L394
	.dbline 1546
	.dbline 1547
; 			STORE_MIX_CHANNELS_VALUESA_R(data1);
	mov R16,R20
	xcall _STORE_MIX_CHANNELS_VALUESA_R
	.dbline 1548
; 			REFRESH_MIX_OUTPUT_LEDSA_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSA_R
	.dbline 1549
; 			command2 = mix_channelsA_Rdata;
	lds R2,_mix_channelsA_Rdata
	sts _command2,R2
	.dbline 1550
; 			}
L394:
	.dbline 1551
; 		 if (preset_index == PRESETB){
	lds R24,_preset_index
	cpi R24,1
	brne L396
	.dbline 1551
	.dbline 1552
; 		    STORE_MIX_CHANNELS_VALUESB_R(data1);
	mov R16,R20
	xcall _STORE_MIX_CHANNELS_VALUESB_R
	.dbline 1553
; 			REFRESH_MIX_OUTPUT_LEDSB_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSB_R
	.dbline 1554
; 			command2 = mix_channelsB_Rdata;
	lds R2,_mix_channelsB_Rdata
	sts _command2,R2
	.dbline 1555
; 			}
L396:
	.dbline 1556
; 		 if (preset_index == PRESETC){
	lds R24,_preset_index
	cpi R24,2
	brne L398
	.dbline 1556
	.dbline 1557
; 		 	STORE_MIX_CHANNELS_VALUESC_R(data1);
	mov R16,R20
	xcall _STORE_MIX_CHANNELS_VALUESC_R
	.dbline 1558
; 			REFRESH_MIX_OUTPUT_LEDSC_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSC_R
	.dbline 1559
; 			command2 = mix_channelsC_Rdata;
	lds R2,_mix_channelsC_Rdata
	sts _command2,R2
	.dbline 1560
; 			}
L398:
	.dbline 1561
; 		 if (preset_index == PRESETD){
	lds R24,_preset_index
	cpi R24,3
	brne L400
	.dbline 1561
	.dbline 1562
; 		 	STORE_MIX_CHANNELS_VALUESD_R(data1);
	mov R16,R20
	xcall _STORE_MIX_CHANNELS_VALUESD_R
	.dbline 1563
; 			REFRESH_MIX_OUTPUT_LEDSD_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSD_R
	.dbline 1564
; 			command2 = mix_channelsD_Rdata;
	lds R2,_mix_channelsD_Rdata
	sts _command2,R2
	.dbline 1565
; 			}
L400:
	.dbline 1567
; 			
; 		 user_change = YES;		   // do not show the MIX SETUP window
	ldi R24,1
	sts _user_change,R24
	.dbline 1569
; 		 		  
; 		 break;
	xjmp L287
L286:
	.dbline 1573
; 		 
; 	default:			// different source inputs
;  		 //refresh = YES;	   //you must update the screen to acknowledge the change
; 		 PROCESS_AUDIO_SOURCE(source);
	lds R16,_source
	xcall _PROCESS_AUDIO_SOURCE
	.dbline 1574
; 		 activity_counter = 0;		//reset the counter for supplementary screens
	clr R2
	clr R3
	sts _activity_counter+1,R3
	sts _activity_counter,R2
	.dbline 1576
; 
; 		 communication_monitor_counter = 0;
	sts _communication_monitor_counter+1,R3
	sts _communication_monitor_counter,R2
	.dbline 1579
; 		 		   
; 		 //if (mode6_setup != SET1){
; 		if ((data1 & 0x02) != 0){ 	// input 4
	sbrs R20,1
	rjmp L402
	.dbline 1579
	.dbline 1588
;  	   	 	//activity_counter = NO_ACTIVITY_THRESHOLD - 1;
; 		 	//preset = 0;
; 		 	//input &= ~0xA9;
; 			//preset_tally = 0;  				 // clear presets
; 			//refresh = YES;	   //you must update the screen to acknowledge the change
; 		 	
; 			//communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
; 			
; 			screen = PRESET_SCREEN;	 //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1589
; 		 	screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1591
;  	   	 	   
; 			communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 1593
; 		    
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1596
; 			
; 		    
; 			if ((input & 0x40) == 0){
	lds R2,_input
	sbrc R2,6
	rjmp L404
	.dbline 1596
	.dbline 1597
; 			   input |=  0x40;	 // turn on input 4
	mov R24,R2
	ori R24,64
	sts _input,R24
	.dbline 1598
; 			   input &= ~0x16;   // turn off input 1-3
	andi R24,233
	sts _input,R24
	.dbline 1601
; 			   //input_number = NO4;
; 			   //s_input_number = NO4;
; 			   preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 1602
; 			   preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 1603
; 			   preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 1604
; 			   }
L404:
	.dbline 1606
; 		   //PROCESS_PRESET_SOURCES();
; 		   }
L402:
	.dbline 1609
; 		 
; 			
; 			if ((data1 & 0x01) != 0){	 // preset D
	sbrs R20,0
	rjmp L406
	.dbline 1609
	.dbline 1617
; 		 	   //screen = PRESET_SCREEN;	 //next time in go to preset select screen
; 		 	   //screen_display = PRESET_SCREEN;	 // display the preset screen
;  	   	 	   
; 			   //communication_mode = PRESET_SCREEN;
; 		 
; 			   //refresh = YES;	   //you must update the screen to acknowledge the change
; 			   
; 			   activity_counter = NO_ACTIVITY_THRESHOLD - 1;
	ldi R24,9999
	ldi R25,39
	sts _activity_counter+1,R25
	sts _activity_counter,R24
	.dbline 1618
; 		 	   preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1620
; 		 	   //input &= ~0xA9;
; 			   input &= ~0x56;
	lds R24,_input
	andi R24,169
	sts _input,R24
	.dbline 1621
; 			   preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 1622
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1624
; 		 	
; 			   communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 1627
; 		    
; 			
; 		 	   if ((input & 0x80) == 0){
	lds R2,_input
	sbrc R2,7
	rjmp L408
	.dbline 1627
	.dbline 1628
; 			   	  input |=  0x80;	  	 // turn on preset D
	mov R24,R2
	ori R24,128
	sts _input,R24
	.dbline 1629
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 1633
; 			   	  //preset = chD;
; 			   	  //preset_tally = input & MODE6_PRESET_MASK;
; 				  //preset_selector = LEFT;
; 				  input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 1634
; 			   	  s_input_number = NO4;
	sts _s_input_number,R24
	.dbline 1635
; 			   	  }
L408:
	.dbline 1637
; 		 	   
; 			   PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 1639
; 		   
; 			}
L406:
	.dbline 1641
; 			
; 		if ((data1 & 0x08) != 0){ 	// input 3
	sbrs R20,3
	rjmp L410
	.dbline 1641
	.dbline 1651
;  	   	 	//activity_counter = NO_ACTIVITY_THRESHOLD - 1;
; 		 	
; 			//communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
; 						
; 			//preset = 0;
; 		 	//input &= ~0xA9;
; 			//preset_tally = 0;  				 // clear presets
; 			//refresh = YES;	   //you must update the screen to acknowledge the change
; 			
; 			screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1652
; 		 	screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1654
;  	   	 	   
; 			communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 1656
; 		 			   
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1658
; 			
; 		 	if ((input & 0x10) == 0){
	lds R2,_input
	sbrc R2,4
	rjmp L412
	.dbline 1658
	.dbline 1659
; 			   input |= 0x10;	 // turn on input 3
	mov R24,R2
	ori R24,16
	sts _input,R24
	.dbline 1660
; 			   input &= ~0x46;	 // turn off input 1,2 and 4
	andi R24,185
	sts _input,R24
	.dbline 1663
; 			   //input_number = NO3;
; 			   //s_input_number = NO3;
; 			   preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 1664
; 			   preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 1665
; 			   preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 1666
; 			   }
L412:
	.dbline 1668
; 		  //PROCESS_PRESET_SOURCES();
; 		  }
L410:
	.dbline 1670
;  		 
; 		 	if ((data1 & 0x04) != 0){ 	// preset C
	sbrs R20,2
	rjmp L414
	.dbline 1670
	.dbline 1677
;  	   	 	   //screen = PRESET_SCREEN;	   //next time in go to preset select screen
; 		 	   //screen_display = PRESET_SCREEN;	 // display the preset screen
;  	   	 	   
; 			   //communication_mode = PRESET_SCREEN;
; 		 			   
; 			   //refresh = YES;	   //you must update the screen to acknowledge the change
; 			   activity_counter = NO_ACTIVITY_THRESHOLD - 1;
	ldi R24,9999
	ldi R25,39
	sts _activity_counter+1,R25
	sts _activity_counter,R24
	.dbline 1679
; 		 	
; 			   communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 1681
; 						
; 			   preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1683
; 		 	   //input &= ~0xA9;
; 			   input &= ~0x56;
	lds R24,_input
	andi R24,169
	sts _input,R24
	.dbline 1684
; 			   preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 1685
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1687
; 		 	   
; 		 	   if ((input & 0x20) == 0){
	lds R2,_input
	sbrc R2,5
	rjmp L416
	.dbline 1687
	.dbline 1688
; 			   	  input |=  0x20;	  	 // turn on preset C
	mov R24,R2
	ori R24,32
	sts _input,R24
	.dbline 1689
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 1693
; 			   	  //preset = chC;
; 			   	  //preset_tally = input & MODE6_PRESET_MASK;
; 				  //preset_selector = LEFT;
; 				  input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	.dbline 1694
; 			   	  s_input_number = NO3;
	sts _s_input_number,R24
	.dbline 1695
; 			   	  }
L416:
	.dbline 1696
; 			   PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 1698
; 		  
; 		 	}
L414:
	.dbline 1700
; 			
; 		if ((data1 & 0x20) != 0){ 	// input 2
	sbrs R20,5
	rjmp L418
	.dbline 1700
	.dbline 1710
; 		 	//activity_counter = NO_ACTIVITY_THRESHOLD - 1;
; 		 	
; 			//communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
; 			
; 			//preset = 0;
; 		 	//input &= ~0xA9;
; 			//preset_tally = 0;  				 // clear presets
; 			//refresh = YES;	   //you must update the screen to acknowledge the change
; 			
; 			screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1711
; 		 	screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1713
;  	   	 	   
; 			communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 1715
; 		 
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1717
; 			
; 		 	if ((input & 0x04) == 0){
	lds R2,_input
	sbrc R2,2
	rjmp L420
	.dbline 1717
	.dbline 1718
; 			   input |= 0x04;	 // turn on input 2
	mov R24,R2
	ori R24,4
	sts _input,R24
	.dbline 1719
; 			   input &= ~0x52;	 // turn off input 1,3 and 4
	andi R24,173
	sts _input,R24
	.dbline 1722
; 			   //input_number = NO2;
; 			   //s_input_number = NO2;
; 			   preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 1723
; 			   preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 1724
; 			   preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 1725
; 			   }
L420:
	.dbline 1727
; 		   //PROCESS_PRESET_SOURCES();
; 		   }
L418:
	.dbline 1729
;  		 
; 		 	if ((data1 & 0x10) != 0){ 	// preset B
	sbrs R20,4
	rjmp L422
	.dbline 1729
	.dbline 1736
;  	   	 	   //screen = PRESET_SCREEN;	   //next time in go to preset select screen
; 		 	   //screen_display = PRESET_SCREEN;	 // display the preset screen
;  	   	 	   
; 			   //communication_mode = PRESET_SCREEN;
; 		 
; 			   //refresh = YES;	   //you must update the screen to acknowledge the change
; 			   activity_counter = NO_ACTIVITY_THRESHOLD - 1;
	ldi R24,9999
	ldi R25,39
	sts _activity_counter+1,R25
	sts _activity_counter,R24
	.dbline 1738
; 		 	
; 			   communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 1740
; 			
; 			   preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1742
; 		 	   //input &= ~0xA9;
; 			   input &= ~0x56;
	lds R24,_input
	andi R24,169
	sts _input,R24
	.dbline 1743
; 			   preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 1744
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1746
; 		 	   
; 		 	   if ((input & 0x08) == 0){
	lds R2,_input
	sbrc R2,3
	rjmp L424
	.dbline 1746
	.dbline 1747
; 			   	  input |=  0x08;	  	 // turn on preset B
	mov R24,R2
	ori R24,8
	sts _input,R24
	.dbline 1748
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 1752
; 			   	  //preset = chB;
; 			   	  //preset_tally = input & MODE6_PRESET_MASK;
; 				  //preset_selector = LEFT;
; 			   	  input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	.dbline 1753
; 			   	  s_input_number = NO2;
	sts _s_input_number,R24
	.dbline 1754
; 			      }
L424:
	.dbline 1756
; 			
; 			   PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 1757
; 		     }
L422:
	.dbline 1759
; 		 	
; 		if ((data1 & 0x40) != 0){ 	// input 1
	sbrs R20,6
	rjmp L426
	.dbline 1759
	.dbline 1769
; 		 	//activity_counter = NO_ACTIVITY_THRESHOLD - 1;
; 		 	
; 			//communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
; 			
; 			//preset = 0;
; 		 	//input &= ~0xA9;
; 			//preset_tally = 0;  				 // clear presets
; 			//refresh = YES;	   //you must update the screen to acknowledge the change
; 			
; 			screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1770
; 		 	screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1772
;  	   	 	   
; 			communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 1774
; 		 
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1776
; 			   
; 		    if ((input & 0x02) == 0){
	lds R2,_input
	sbrc R2,1
	rjmp L428
	.dbline 1776
	.dbline 1777
; 			   input |= 0x02;	 // turn on input 1
	mov R24,R2
	ori R24,2
	sts _input,R24
	.dbline 1778
; 			   input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 1781
; 			   //input_number = NO1;
; 			   //s_input_number = NO1;
; 			   preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 1782
; 			   preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 1783
; 			   preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 1784
; 			   }
L428:
	.dbline 1786
; 		   //PROCESS_PRESET_SOURCES();
; 		   }
L426:
	.dbline 1788
; 	  
; 			if ((data1 & 0x80) != 0){ 	// preset A
	sbrs R20,7
	rjmp L430
	.dbline 1788
	.dbline 1795
;  	   	 	   //screen = PRESET_SCREEN;	   //next time in go to preset select screen
; 		 	   //screen_display = PRESET_SCREEN;	 // display the preset screen
;  	   	 	   
; 			   //communication_mode = PRESET_SCREEN;
; 		 
; 			   //refresh = YES;	   //you must update the screen to acknowledge the change
; 			   activity_counter = NO_ACTIVITY_THRESHOLD - 1;
	ldi R24,9999
	ldi R25,39
	sts _activity_counter+1,R25
	sts _activity_counter,R24
	.dbline 1797
; 		 	
; 			   communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 1799
; 			
; 			   preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1801
; 		 	   //input &= ~0xA9;
; 			   input &= ~0x56;
	lds R24,_input
	andi R24,169
	sts _input,R24
	.dbline 1802
; 			   preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 1803
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1805
; 		       
; 		 	   if ((input & 0x01) == 0){
	lds R2,_input
	sbrc R2,0
	rjmp L432
	.dbline 1805
	.dbline 1806
; 			   	  input |=  0x01;	  	 // turn on preset A
	mov R24,R2
	ori R24,1
	sts _input,R24
	.dbline 1807
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 1811
; 			   	  //preset = chA;
; 			   	  //preset_tally = input & MODE6_PRESET_MASK;
; 				  //preset_selector = LEFT;
; 				  input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	.dbline 1812
; 			   	  s_input_number = NO1;
	sts _s_input_number,R24
	.dbline 1813
; 			   	  }
L432:
	.dbline 1814
; 			   PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 1815
; 		    }
L430:
	.dbline 1818
;  		  //}
; 		  
; 	  SAVE_INPUT_SOURCE_INFORMATION();
	xcall _SAVE_INPUT_SOURCE_INFORMATION
	.dbline 1819
; 	  PROCESS_AUDIO_SOURCE(source);
	lds R16,_source
	xcall _PROCESS_AUDIO_SOURCE
	.dbline 1820
; 	  }
L287:
	.dbline 1821
	ldi R18,255
	lds R16,_input
	xcall _OUTPUT_LEDS
	out 0x1b,R16
	.dbline 1822
	clr R2
	sts _input_refresh,R2
	.dbline 1823
L284:
	.dbline -2
L283:
	xcall pop_gset2
	.dbline 0 ; func end
	ret
	.dbsym r data1 20 c
	.dbend
	.dbfunc e MODE6_PRESET_SOURCES _MODE6_PRESET_SOURCES fV
	.even
_MODE6_PRESET_SOURCES::
	.dbline -1
	.dbline 1829
;  	 PORTA = OUTPUT_LEDS(input, 0xFF);
; 	 input_refresh = NO;
;  	 }
;   // }
;   //}
; }
; /*************************************************************/
; void MODE6_PRESET_SOURCES(void)
; {
	.dbline 1830
;  	if (input_number == NO1){
	lds R24,_input_number
	cpi R24,49
	brne L437
	.dbline 1830
	.dbline 1834
; 	   //*(presets + Preset_Offset - 7) = chI;
; 	   //*(presets + Preset_Offset - 6) = chn;
; 	   //*(presets + Preset_Offset - 5) = NO1;
; 	   *(presets + Preset_Offset - 7) = SPACE;
	ldi R24,32
	sts _presets+7-7,R24
	.dbline 1835
; 	   *(presets + Preset_Offset - 6) = chA;
	ldi R24,65
	sts _presets+7-6,R24
	.dbline 1836
; 	   *(presets + Preset_Offset - 5) = SPACE;
	ldi R24,32
	sts _presets+7-5,R24
	.dbline 1837
; 	   }
	xjmp L438
L437:
	.dbline 1838
;  	else if (input_number == NO2){
	lds R24,_input_number
	cpi R24,50
	brne L445
	.dbline 1838
	.dbline 1842
; 	   //*(presets + Preset_Offset - 7) = chI;
; 	   //*(presets + Preset_Offset - 6) = chn;
; 	   //*(presets + Preset_Offset - 5) = NO2;
; 	   *(presets + Preset_Offset - 7) = SPACE;
	ldi R24,32
	sts _presets+7-7,R24
	.dbline 1843
; 	   *(presets + Preset_Offset - 6) = chB;
	ldi R24,66
	sts _presets+7-6,R24
	.dbline 1844
; 	   *(presets + Preset_Offset - 5) = SPACE;
	ldi R24,32
	sts _presets+7-5,R24
	.dbline 1845
; 	   }
	xjmp L446
L445:
	.dbline 1846
;     else if (input_number == NO3){
	lds R24,_input_number
	cpi R24,51
	brne L453
	.dbline 1846
	.dbline 1850
; 	   //*(presets + Preset_Offset - 7) = chI;
; 	   //*(presets + Preset_Offset - 6) = chn;
; 	   //*(presets + Preset_Offset - 5) = NO3;
; 	   *(presets + Preset_Offset - 7) = SPACE;
	ldi R24,32
	sts _presets+7-7,R24
	.dbline 1851
; 	   *(presets + Preset_Offset - 6) = chC;
	ldi R24,67
	sts _presets+7-6,R24
	.dbline 1852
; 	   *(presets + Preset_Offset - 5) = SPACE;
	ldi R24,32
	sts _presets+7-5,R24
	.dbline 1853
; 	   }
	xjmp L454
L453:
	.dbline 1854
;     else if (input_number == NO4){
	lds R24,_input_number
	cpi R24,52
	brne L461
	.dbline 1854
	.dbline 1858
; 	   //*(presets + Preset_Offset - 7) = chI;
; 	   //*(presets + Preset_Offset - 6) = chn;
; 	   //*(presets + Preset_Offset - 5) = NO4;
; 	   *(presets + Preset_Offset - 7) = SPACE;
	ldi R24,32
	sts _presets+7-7,R24
	.dbline 1859
; 	   *(presets + Preset_Offset - 6) = chD;
	ldi R24,68
	sts _presets+7-6,R24
	.dbline 1860
; 	   *(presets + Preset_Offset - 5) = SPACE;
	ldi R24,32
	sts _presets+7-5,R24
	.dbline 1861
; 	   }
L461:
L454:
L446:
L438:
	.dbline 1863
; 	   
;     if ((input & MODE6_PRESET_MASK) == 0){
	lds R24,_input
	andi R24,86
	brne L469
	.dbline 1863
	.dbline 1864
;  	   *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 1865
; 	   *(presets + Preset_Offset - 3) = chL;
	ldi R24,76
	sts _presets+7-3,R24
	.dbline 1866
; 	   *(presets + Preset_Offset - 2) = cho;
	ldi R24,111
	sts _presets+7-2,R24
	.dbline 1867
; 	   *(presets + Preset_Offset - 1) = chR;
	ldi R24,82
	sts _presets+7-1,R24
	.dbline 1868
; 	   *(presets + Preset_Offset - 0) = cho;
	ldi R24,111
	sts _presets+7,R24
	.dbline 1942
; 
; 	   
; /*	   if ((source == SET1_AES75) || (source == SET2_AES75) || (source == SET3_AES75)){
;  	   	  *(line2 + Audio_Offset + 0) = chS;
; 	   	  *(line2 + Audio_Offset + 1) = chE;
; 	   	  *(line2 + Audio_Offset + 2) = chT;
;  	   	  if (mode6_setup == SET1)
; 	   	  	 *(line2 + Audio_Offset + 3) = NO1;
; 	   	  if (mode6_setup == SET2)
; 	  	   	 *(line2 + Audio_Offset + 3) = NO2;
; 	   	  if (mode6_setup == SET3)
; 	   	   	 *(line2 + Audio_Offset + 3) = NO3;
; 	
; 	   	  *(line2 + Audio_Offset + 4) = SPACE;
; 	   	  *(line2 + Audio_Offset + 5) = NO7;
; 	   	  *(line2 + Audio_Offset + 6) = NO5;
;  	   	  *(line2 + Audio_Offset + 7) = OMEGA;
; 	   	  }
; 	   
; 	   else if ((source == SET2_SDI12) || (source == SET3_SDI12)){
; 	   	  if (HD_SD == SD)
; 		  	 *(line2 + Audio_Offset + 0) = chS;
; 		  else if (HD_SD == HD)
; 		     *(line2 + Audio_Offset + 0) = chH;
; 		  *(line2 + Audio_Offset + 1) = NO1;
; 		  *(line2 + Audio_Offset + 2) = NO2;
; 		  *(line2 + Audio_Offset + 3) = SPACE;
; 
; 		  *(line2 + Audio_Offset + 4) = SPACE;
; 	   	  *(line2 + Audio_Offset + 5) = NO1;
; 	   	  *(line2 + Audio_Offset + 6) = DASH;
; 	   	  *(line2 + Audio_Offset + 7) = NO4;
; 	      }
; 	   else if ((source == SET2_SDI34) || (source == SET3_SDI34)){
; 	   	  if (HD_SD == SD)
; 		  	 *(line2 + Audio_Offset + 0) = chS;
; 		  else if (HD_SD == HD)
; 		     *(line2 + Audio_Offset + 0) = chH;
; 		  *(line2 + Audio_Offset + 1) = NO3;
; 		  *(line2 + Audio_Offset + 2) = NO4;
; 		  *(line2 + Audio_Offset + 3) = SPACE;
; 
; 		  *(line2 + Audio_Offset + 4) = SPACE;
; 	   	  *(line2 + Audio_Offset + 5) = NO5;
; 	   	  *(line2 + Audio_Offset + 6) = DASH;
; 	   	  *(line2 + Audio_Offset + 7) = NO8;
; 	   	  }
; 
; 	   else if ((source == SET1_AES110) || (source == SET2_AES110) || (source == SET3_AES110)){
;  	   		*(line2 + Audio_Offset + 0) = chS;
; 	   		*(line2 + Audio_Offset + 1) = chE;
; 	   		*(line2 + Audio_Offset + 2) = chT;
; 	   		if (mode6_setup == SET1)
; 	   		   *(line2 + Audio_Offset + 3) = NO1;
; 	   		if (mode6_setup == SET2)
; 	   		   *(line2 + Audio_Offset + 3) = NO2;
; 	   		if (mode6_setup == SET3)
; 	   		   *(line2 + Audio_Offset + 3) = NO3;
; 	
; 	   		*(line2 + Audio_Offset + 4) = SPACE;
; 	   		*(line2 + Audio_Offset + 5) = NO1;
; 	   		*(line2 + Audio_Offset + 6) = NO1;
; 	   		*(line2 + Audio_Offset + 7) = NO0;
; 	   		}
; 	   
; 	  
; //	   else{
; //	   	  *(line2 + Audio_Offset + 4) = SPACE;
; //	   	  *(line2 + Audio_Offset + 5) = NO1;
; //	   	  *(line2 + Audio_Offset + 6) = DASH;
; //   	  *(line2 + Audio_Offset + 7) = NO4;
; //	      }
; 		*/  
; 	   }
	xjmp L470
L469:
	.dbline 1943
;     else if (preset == chA){
	lds R24,_preset
	cpi R24,65
	breq X17
	xjmp L480
X17:
	.dbline 1943
	.dbline 1971
;  	   
; /*	   if ((source == SET2_AES75) || (source == SET3_AES75)){
; 	   	  *(line2 + Audio_Offset + 0) = NO7;
; 		  *(line2 + Audio_Offset + 1) = NO5;
; 		  *(line2 + Audio_Offset + 2) = OMEGA;
; 		  *(line2 + Audio_Offset + 3) = SPACE;
; 		  }
; 	   else if ((source == SET2_AES110) || (source == SET3_AES110)){
; 	   	  *(line2 + Audio_Offset + 0) = NO1;
; 		  *(line2 + Audio_Offset + 1) = NO1;
; 		  *(line2 + Audio_Offset + 2) = NO0;
; 		  *(line2 + Audio_Offset + 3) = OMEGA;
; 		  }
; 	   else if ((source == SET2_SDI12) || (source == SET3_SDI12)){
; 	   	  *(line2 + Audio_Offset + 0) = chS;
; 		  *(line2 + Audio_Offset + 1) = NO1;
; 		  *(line2 + Audio_Offset + 2) = NO2;
; 		  *(line2 + Audio_Offset + 3) = SPACE;
; 	      }
; 	   
; 	   else if ((source == SET2_SDI34) || (source == SET3_SDI34)){
; 	   	  *(line2 + Audio_Offset + 0) = chS;
; 		  *(line2 + Audio_Offset + 1) = NO3;
; 		  *(line2 + Audio_Offset + 2) = NO4;
; 		  *(line2 + Audio_Offset + 3) = SPACE;
; 	   	  }*/
; 	   
; 	   if (preset_selector == LEFT){
	lds R2,_preset_selector
	tst R2
	brne L482
	.dbline 1971
	.dbline 1972
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 1973
; 	   	  *(presets + Preset_Offset - 3) = chC;
	ldi R24,67
	sts _presets+7-3,R24
	.dbline 1974
; 	   	  *(presets + Preset_Offset - 2) = chh;
	ldi R24,104
	sts _presets+7-2,R24
	.dbline 1975
; 	   	  *(presets + Preset_Offset - 1) = NO1;
	ldi R24,49
	sts _presets+7-1,R24
	.dbline 1976
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 1981
; 	   
; //		  *(line2 + Audio_Offset + 5) = chC;
; //	   	  *(line2 + Audio_Offset + 6) = chh;
; //	   	  *(line2 + Audio_Offset + 7) = NO1;
; 	   	  }
	xjmp L481
L482:
	.dbline 1983
; 	   
; 	   else if (preset_selector == RIGHT){
	lds R24,_preset_selector
	cpi R24,1
	brne L493
	.dbline 1983
	.dbline 1984
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 1985
; 	   	  *(presets + Preset_Offset - 3) = chC;
	ldi R24,67
	sts _presets+7-3,R24
	.dbline 1986
; 	   	  *(presets + Preset_Offset - 2) = chh;
	ldi R24,104
	sts _presets+7-2,R24
	.dbline 1987
; 	   	  *(presets + Preset_Offset - 1) = NO2;
	ldi R24,50
	sts _presets+7-1,R24
	.dbline 1988
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 1993
; 	   	  
; //		  *(line2 + Audio_Offset + 5) = chC;
; //	   	  *(line2 + Audio_Offset + 6) = chh;
; //	   	  *(line2 + Audio_Offset + 7) = NO2;
; 	   	  }
	xjmp L481
L493:
	.dbline 1994
; 	   else if (preset_selector == LEFT_AND_RIGHT){
	lds R24,_preset_selector
	cpi R24,2
	brne L504
	.dbline 1994
	.dbline 1995
; 	      *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 1996
; 	   	  *(presets + Preset_Offset - 3) = NO1;
	ldi R24,49
	sts _presets+7-3,R24
	.dbline 1997
; 	   	  *(presets + Preset_Offset - 2) = F_SLASH;
	ldi R24,47
	sts _presets+7-2,R24
	.dbline 1998
; 	   	  *(presets + Preset_Offset - 1) = NO2;
	ldi R24,50
	sts _presets+7-1,R24
	.dbline 1999
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 2004
; 	   	  
; //		  *(line2 + Audio_Offset + 5) = NO1;
; //	   	  *(line2 + Audio_Offset + 6) = F_SLASH;
; //	   	  *(line2 + Audio_Offset + 7) = NO2;
; 	   	  }
	xjmp L481
L504:
	.dbline 2005
; 	   else if (preset_selector == LEFT_PLUS_RIGHT){
	lds R24,_preset_selector
	cpi R24,3
	breq X18
	xjmp L481
X18:
	.dbline 2005
	.dbline 2006
; 	      *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 2007
; 	   	  *(presets + Preset_Offset - 3) = NO1;
	ldi R24,49
	sts _presets+7-3,R24
	.dbline 2008
; 	   	  *(presets + Preset_Offset - 2) = PLUS;
	ldi R24,43
	sts _presets+7-2,R24
	.dbline 2009
; 	   	  *(presets + Preset_Offset - 1) = NO2;
	ldi R24,50
	sts _presets+7-1,R24
	.dbline 2010
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 2015
; 	   	  
; //		  *(line2 + Audio_Offset + 5) = NO1;
; //	   	  *(line2 + Audio_Offset + 6) = PLUS;
; //	   	  *(line2 + Audio_Offset + 7) = NO2;
; 	   	  }
	.dbline 2016
; 	   }
	xjmp L481
L480:
	.dbline 2017
;     else if (preset == chB){
	lds R24,_preset
	cpi R24,66
	breq X19
	xjmp L526
X19:
	.dbline 2017
	.dbline 2043
;  /*	   if ((source == SET2_AES75) || (source == SET3_AES75)){
; 	   	  *(line2 + Audio_Offset + 0) = NO7;
; 		  *(line2 + Audio_Offset + 1) = NO5;
; 		  *(line2 + Audio_Offset + 2) = OMEGA;
; 		  *(line2 + Audio_Offset + 3) = SPACE;
; 		  }
; 	   else if ((source == SET2_AES110) || (source == SET3_AES110)){
; 	   	  *(line2 + Audio_Offset + 0) = NO1;
; 		  *(line2 + Audio_Offset + 1) = NO1;
; 		  *(line2 + Audio_Offset + 2) = NO0;
; 		  *(line2 + Audio_Offset + 3) = OMEGA;
; 		  }
; 	   else if ((source == SET2_SDI12) || (source == SET3_SDI12)){
; 	   	  *(line2 + Audio_Offset + 0) = chS;
; 		  *(line2 + Audio_Offset + 1) = NO1;
; 		  *(line2 + Audio_Offset + 2) = NO2;
; 		  *(line2 + Audio_Offset + 3) = SPACE;
; 	      }
; 	   else if ((source == SET2_SDI34) || (source == SET3_SDI34)){
; 	   	  *(line2 + Audio_Offset + 0) = chS;
; 		  *(line2 + Audio_Offset + 1) = NO3;
; 		  *(line2 + Audio_Offset + 2) = NO4;
; 		  *(line2 + Audio_Offset + 3) = SPACE;
; 	   	  }*/
; 	   
; 	   if (preset_selector == LEFT){
	lds R2,_preset_selector
	tst R2
	brne L528
	.dbline 2043
	.dbline 2044
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 2045
; 	   	  *(presets + Preset_Offset - 3) = chC;
	ldi R24,67
	sts _presets+7-3,R24
	.dbline 2046
; 	   	  *(presets + Preset_Offset - 2) = chh;
	ldi R24,104
	sts _presets+7-2,R24
	.dbline 2047
; 	   	  *(presets + Preset_Offset - 1) = NO3;
	ldi R24,51
	sts _presets+7-1,R24
	.dbline 2048
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 2053
; 		  
; //		  *(line2 + Audio_Offset + 5) = chC;
; //	   	  *(line2 + Audio_Offset + 6) = chh;
; //	   	  *(line2 + Audio_Offset + 7) = NO3;
; 	   	  }
	xjmp L527
L528:
	.dbline 2054
; 	   else if (preset_selector == RIGHT){
	lds R24,_preset_selector
	cpi R24,1
	brne L539
	.dbline 2054
	.dbline 2055
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 2056
; 	   	  *(presets + Preset_Offset - 3) = chC;
	ldi R24,67
	sts _presets+7-3,R24
	.dbline 2057
; 	   	  *(presets + Preset_Offset - 2) = chh;
	ldi R24,104
	sts _presets+7-2,R24
	.dbline 2058
; 	   	  *(presets + Preset_Offset - 1) = NO4;
	ldi R24,52
	sts _presets+7-1,R24
	.dbline 2059
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 2064
; 		  
; //		  *(line2 + Audio_Offset + 5) = chC;
; //	   	  *(line2 + Audio_Offset + 6) = chh;
; //	   	  *(line2 + Audio_Offset + 7) = NO4;
; 	   	  }
	xjmp L527
L539:
	.dbline 2065
; 	   else if (preset_selector == LEFT_AND_RIGHT){
	lds R24,_preset_selector
	cpi R24,2
	brne L550
	.dbline 2065
	.dbline 2066
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 2067
; 	   	  *(presets + Preset_Offset - 3) = NO3;
	ldi R24,51
	sts _presets+7-3,R24
	.dbline 2068
; 	   	  *(presets + Preset_Offset - 2) = F_SLASH;
	ldi R24,47
	sts _presets+7-2,R24
	.dbline 2069
; 	   	  *(presets + Preset_Offset - 1) = NO4;
	ldi R24,52
	sts _presets+7-1,R24
	.dbline 2070
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 2075
; 		  
; //		  *(line2 + Audio_Offset + 5) = NO3;
; //	   	  *(line2 + Audio_Offset + 6) = F_SLASH;
; //	   	  *(line2 + Audio_Offset + 7) = NO4;
; 	   	  }
	xjmp L527
L550:
	.dbline 2076
; 	   else if (preset_selector == LEFT_PLUS_RIGHT){
	lds R24,_preset_selector
	cpi R24,3
	breq X20
	xjmp L527
X20:
	.dbline 2076
	.dbline 2077
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 2078
; 	   	  *(presets + Preset_Offset - 3) = NO3;
	ldi R24,51
	sts _presets+7-3,R24
	.dbline 2079
; 	   	  *(presets + Preset_Offset - 2) = PLUS;
	ldi R24,43
	sts _presets+7-2,R24
	.dbline 2080
; 	   	  *(presets + Preset_Offset - 1) = NO4;
	ldi R24,52
	sts _presets+7-1,R24
	.dbline 2081
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 2086
; 		  
; //		  *(line2 + Audio_Offset + 5) = NO3;
; //	   	  *(line2 + Audio_Offset + 6) = PLUS;
; //	   	  *(line2 + Audio_Offset + 7) = NO4;
; 	   	  }  
	.dbline 2087
; 	   }
	xjmp L527
L526:
	.dbline 2088
;     else if (preset == chC){
	lds R24,_preset
	cpi R24,67
	breq X21
	xjmp L572
X21:
	.dbline 2088
	.dbline 2114
;  /*	   if ((source == SET2_AES75) || (source == SET3_AES75)){
; 	   	  *(line2 + Audio_Offset + 0) = NO7;
; 		  *(line2 + Audio_Offset + 1) = NO5;
; 		  *(line2 + Audio_Offset + 2) = OMEGA;
; 		  *(line2 + Audio_Offset + 3) = SPACE;
; 		  }
; 	   else if ((source == SET2_AES110) || (source == SET3_AES110)){
; 	   	  *(line2 + Audio_Offset + 0) = NO1;
; 		  *(line2 + Audio_Offset + 1) = NO1;
; 		  *(line2 + Audio_Offset + 2) = NO0;
; 		  *(line2 + Audio_Offset + 3) = OMEGA;
; 		  }
; 	   else if ((source == SET2_SDI12) || (source == SET3_SDI12)){
; 	   	  *(line2 + Audio_Offset + 0) = chS;
; 		  *(line2 + Audio_Offset + 1) = NO1;
; 		  *(line2 + Audio_Offset + 2) = NO2;
; 		  *(line2 + Audio_Offset + 3) = SPACE;
; 	      }
; 	   else if ((source == SET2_SDI34) || (source == SET3_SDI34)){
; 	   	  *(line2 + Audio_Offset + 0) = chS;
; 		  *(line2 + Audio_Offset + 1) = NO3;
; 		  *(line2 + Audio_Offset + 2) = NO4;
; 		  *(line2 + Audio_Offset + 3) = SPACE;
; 	   	  }
; */		  
; 	   if (preset_selector == LEFT){
	lds R2,_preset_selector
	tst R2
	brne L574
	.dbline 2114
	.dbline 2115
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 2116
; 	   	  *(presets + Preset_Offset - 3) = chC;
	ldi R24,67
	sts _presets+7-3,R24
	.dbline 2117
; 	   	  *(presets + Preset_Offset - 2) = chh;
	ldi R24,104
	sts _presets+7-2,R24
	.dbline 2118
; 	   	  *(presets + Preset_Offset - 1) = NO5;
	ldi R24,53
	sts _presets+7-1,R24
	.dbline 2119
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 2124
; 	   	  
; //		  *(line2 + Audio_Offset + 5) = chC;
; //	   	  *(line2 + Audio_Offset + 6) = chh;
; //	   	  *(line2 + Audio_Offset + 7) = NO5;
; 	   	  }
	xjmp L573
L574:
	.dbline 2125
; 	   else if (preset_selector == RIGHT){
	lds R24,_preset_selector
	cpi R24,1
	brne L585
	.dbline 2125
	.dbline 2126
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 2127
; 	   	  *(presets + Preset_Offset - 3) = chC;
	ldi R24,67
	sts _presets+7-3,R24
	.dbline 2128
; 	   	  *(presets + Preset_Offset - 2) = chh;
	ldi R24,104
	sts _presets+7-2,R24
	.dbline 2129
; 	   	  *(presets + Preset_Offset - 1) = NO6;
	ldi R24,54
	sts _presets+7-1,R24
	.dbline 2130
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 2135
; 	   	  
; //		  *(line2 + Audio_Offset + 5) = chC;
; //	   	  *(line2 + Audio_Offset + 6) = chh;
; //	   	  *(line2 + Audio_Offset + 7) = NO6;
; 	   	  }
	xjmp L573
L585:
	.dbline 2136
; 	   else if (preset_selector == LEFT_AND_RIGHT){
	lds R24,_preset_selector
	cpi R24,2
	brne L596
	.dbline 2136
	.dbline 2137
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 2138
; 	   	  *(presets + Preset_Offset - 3) = NO5;
	ldi R24,53
	sts _presets+7-3,R24
	.dbline 2139
; 	   	  *(presets + Preset_Offset - 2) = F_SLASH;
	ldi R24,47
	sts _presets+7-2,R24
	.dbline 2140
; 	   	  *(presets + Preset_Offset - 1) = NO6;
	ldi R24,54
	sts _presets+7-1,R24
	.dbline 2141
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 2146
; 	   	  
; //		  *(line2 + Audio_Offset + 5) = NO5;
; //	   	  *(line2 + Audio_Offset + 6) = F_SLASH;
; //	   	  *(line2 + Audio_Offset + 7) = NO6;
; 	   	  }
	xjmp L573
L596:
	.dbline 2147
; 		else if (preset_selector == LEFT_PLUS_RIGHT){
	lds R24,_preset_selector
	cpi R24,3
	breq X22
	xjmp L573
X22:
	.dbline 2147
	.dbline 2148
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 2149
; 	   	  *(presets + Preset_Offset - 3) = NO5;
	ldi R24,53
	sts _presets+7-3,R24
	.dbline 2150
; 	   	  *(presets + Preset_Offset - 2) = PLUS;
	ldi R24,43
	sts _presets+7-2,R24
	.dbline 2151
; 	   	  *(presets + Preset_Offset - 1) = NO6;
	ldi R24,54
	sts _presets+7-1,R24
	.dbline 2152
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 2157
; 	   	  
; //		  *(line2 + Audio_Offset + 5) = NO5;
; //	   	  *(line2 + Audio_Offset + 6) = PLUS;
; //	   	  *(line2 + Audio_Offset + 7) = NO6;
; 	   	  }
	.dbline 2158
; 		}
	xjmp L573
L572:
	.dbline 2159
;     else if (preset == chD){
	lds R24,_preset
	cpi R24,68
	breq X23
	xjmp L618
X23:
	.dbline 2159
	.dbline 2185
; /* 	   if ((source == SET2_AES75) || (source == SET3_AES75)){
; 	   	  *(line2 + Audio_Offset + 0) = NO7;
; 		  *(line2 + Audio_Offset + 1) = NO5;
; 		  *(line2 + Audio_Offset + 2) = OMEGA;
; 		  *(line2 + Audio_Offset + 3) = SPACE;
; 		  }
; 	   else if ((source == SET2_AES110) || (source == SET3_AES110)){
; 	   	  *(line2 + Audio_Offset + 0) = NO1;
; 		  *(line2 + Audio_Offset + 1) = NO1;
; 		  *(line2 + Audio_Offset + 2) = NO0;
; 		  *(line2 + Audio_Offset + 3) = OMEGA;
; 		  }
; 	   else if ((source == SET2_SDI12) || (source == SET3_SDI12)){
; 	   	  *(line2 + Audio_Offset + 0) = chS;
; 		  *(line2 + Audio_Offset + 1) = NO1;
; 		  *(line2 + Audio_Offset + 2) = NO2;
; 		  *(line2 + Audio_Offset + 3) = SPACE;
; 	      }
; 	   else if ((source == SET2_SDI34) || (source == SET3_SDI34)){
; 	   	  *(line2 + Audio_Offset + 0) = chS;
; 		  *(line2 + Audio_Offset + 1) = NO3;
; 		  *(line2 + Audio_Offset + 2) = NO4;
; 		  *(line2 + Audio_Offset + 3) = SPACE;
; 	   	  }
; */		  
; 	   if (preset_selector == LEFT){
	lds R2,_preset_selector
	tst R2
	brne L620
	.dbline 2185
	.dbline 2186
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 2187
; 	   	  *(presets + Preset_Offset - 3) = chC;
	ldi R24,67
	sts _presets+7-3,R24
	.dbline 2188
; 	   	  *(presets + Preset_Offset - 2) = chh;
	ldi R24,104
	sts _presets+7-2,R24
	.dbline 2189
; 	   	  *(presets + Preset_Offset - 1) = NO7;
	ldi R24,55
	sts _presets+7-1,R24
	.dbline 2190
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 2195
; 	   	  
; //		  *(line2 + Audio_Offset + 5) = chC;
; //	   	  *(line2 + Audio_Offset + 6) = chh;
; // 		  *(line2 + Audio_Offset + 7) = NO7;
; 	   	  }
L620:
	.dbline 2196
; 	   if (preset_selector == RIGHT){
	lds R24,_preset_selector
	cpi R24,1
	brne L631
	.dbline 2196
	.dbline 2197
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 2198
; 	   	  *(presets + Preset_Offset - 3) = chC;
	ldi R24,67
	sts _presets+7-3,R24
	.dbline 2199
; 	   	  *(presets + Preset_Offset - 2) = chh;
	ldi R24,104
	sts _presets+7-2,R24
	.dbline 2200
; 	   	  *(presets + Preset_Offset - 1) = NO8;
	ldi R24,56
	sts _presets+7-1,R24
	.dbline 2201
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 2206
; 	   	  
; //		  *(line2 + Audio_Offset + 5) = chC;
; //	   	  *(line2 + Audio_Offset + 6) = chh;
; //   	  *(line2 + Audio_Offset + 7) = NO8;
; 	   	  }
L631:
	.dbline 2207
; 	   if (preset_selector == LEFT_AND_RIGHT){
	lds R24,_preset_selector
	cpi R24,2
	brne L642
	.dbline 2207
	.dbline 2208
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 2209
; 	   	  *(presets + Preset_Offset - 3) = NO7;
	ldi R24,55
	sts _presets+7-3,R24
	.dbline 2210
; 	   	  *(presets + Preset_Offset - 2) = F_SLASH;
	ldi R24,47
	sts _presets+7-2,R24
	.dbline 2211
; 	   	  *(presets + Preset_Offset - 1) = NO8;
	ldi R24,56
	sts _presets+7-1,R24
	.dbline 2212
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 2217
; 	   	  
; //		  *(line2 + Audio_Offset + 5) = NO7;
; //	   	  *(line2 + Audio_Offset + 6) = F_SLASH;
; //	   	  *(line2 + Audio_Offset + 7) = NO8;
; 	   	  }
L642:
	.dbline 2218
; 		if (preset_selector == LEFT_PLUS_RIGHT){
	lds R24,_preset_selector
	cpi R24,3
	brne L653
	.dbline 2218
	.dbline 2219
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 2220
; 	   	  *(presets + Preset_Offset - 3) = NO7;
	ldi R24,55
	sts _presets+7-3,R24
	.dbline 2221
; 	   	  *(presets + Preset_Offset - 2) = PLUS;
	ldi R24,43
	sts _presets+7-2,R24
	.dbline 2222
; 	   	  *(presets + Preset_Offset - 1) = NO8;
	ldi R24,56
	sts _presets+7-1,R24
	.dbline 2223
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 2228
; 	   	  
; //		  *(line2 + Audio_Offset + 5) = NO7;
; //	   	  *(line2 + Audio_Offset + 6) = PLUS;
; //	   	  *(line2 + Audio_Offset + 7) = NO8;
; 	   	  }
L653:
	.dbline 2229
; 	}
L618:
L573:
L527:
L481:
L470:
	.dbline -2
L436:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e MODE6_INPUT_SOURCES _MODE6_INPUT_SOURCES fV
	.even
_MODE6_INPUT_SOURCES::
	.dbline -1
	.dbline 2234
; }
; 
; /************************************************************/
; void MODE6_INPUT_SOURCES(void)
; {
	.dbline 2236
	lds R24,_source
	cpi R24,11
	breq L668
	cpi R24,16
	breq L668
	cpi R24,21
	brne L665
L668:
	.dbline 2236
; // if (source == SET1_AES75){
;   if ((source == SET1_AES75) || (source == SET2_AES75) || (source == SET3_AES75)){
	.dbline 2237
;  	*(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 2238
; 	*(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 2239
; 	*(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 2240
;  	if (mode6_setup == SET1)
	lds R24,_mode6_setup
	cpi R24,1
	brne L671
	.dbline 2241
; 	   *(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
L671:
	.dbline 2242
; 	if (mode6_setup == SET2)
	lds R24,_mode6_setup
	cpi R24,2
	brne L674
	.dbline 2243
; 	   *(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
L674:
	.dbline 2244
; 	if (mode6_setup == SET3)
	lds R24,_mode6_setup
	cpi R24,3
	brne L677
	.dbline 2245
; 	   *(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L677:
	.dbline 2247
; 	
; 	*(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 2248
; 	*(line2 + Audio_Offset + 5) = NO7;
	ldi R24,55
	sts _line2+5,R24
	.dbline 2249
; 	*(line2 + Audio_Offset + 6) = NO5;
	ldi R24,53
	sts _line2+6,R24
	.dbline 2250
;  	*(line2 + Audio_Offset + 7) = OMEGA;
	ldi R24,18
	sts _line2+7,R24
	.dbline 2251
; 	}
	xjmp L666
L665:
	.dbline 2265
	lds R24,_source
	cpi R24,12
	breq L687
	cpi R24,17
	breq L687
	cpi R24,22
	brne L684
L687:
	.dbline 2265
;  
; // else if ((source == SET2_AES75) || (source == SET3_AES75)){
; //    if (mode6_setup == SET2)
; //		*(line2 + Audio_Offset + 0) = NO2;
; //	else if (mode6_setup == SET3)
; //		*(line2 + Audio_Offset + 0) = NO3;
; 	
; //	*(line2 + Audio_Offset + 1) = NO7;
; //	*(line2 + Audio_Offset + 2) = NO5;
; // 	*(line2 + Audio_Offset + 3) = OMEGA;
; //	}
;  
; // else if (source == SET1_AES110){
;   else if ((source == SET1_AES110) || (source == SET2_AES110) || (source == SET3_AES110)){
	.dbline 2266
;  	*(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 2267
; 	*(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 2268
; 	*(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 2269
; 	if (mode6_setup == SET1)
	lds R24,_mode6_setup
	cpi R24,1
	brne L690
	.dbline 2270
; 	   *(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
L690:
	.dbline 2271
; 	if (mode6_setup == SET2)
	lds R24,_mode6_setup
	cpi R24,2
	brne L693
	.dbline 2272
; 	   *(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
L693:
	.dbline 2273
; 	if (mode6_setup == SET3)
	lds R24,_mode6_setup
	cpi R24,3
	brne L696
	.dbline 2274
; 	   *(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L696:
	.dbline 2276
; 	
; 	*(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 2277
; 	*(line2 + Audio_Offset + 5) = NO1;
	ldi R24,49
	sts _line2+5,R24
	.dbline 2278
; 	*(line2 + Audio_Offset + 6) = NO1;
	sts _line2+6,R24
	.dbline 2279
; 	*(line2 + Audio_Offset + 7) = NO0;
	ldi R24,48
	sts _line2+7,R24
	.dbline 2280
; 	}
	xjmp L685
L684:
	.dbline 2295
	lds R24,_source
	cpi R24,10
	breq L706
	cpi R24,15
	breq L706
	cpi R24,20
	brne L703
L706:
	.dbline 2295
;  
; // else if ((source == SET2_AES110) || (source == SET3_AES110)){
; // 	if (mode6_setup == SET2)
; //		*(line2 + Audio_Offset + 0) = NO2;
; //	else if (mode6_setup == SET3)
; //		*(line2 + Audio_Offset + 0) = NO3;
; 	
; //	*(line2 + Audio_Offset + 1) = NO1;
; //	*(line2 + Audio_Offset + 2) = NO1;
; //	*(line2 + Audio_Offset + 3) = NO0;
; //  //*(line2 + Audio_Offset + 3) = OMEGA;
; //	}
;  
;  //else if (source == SET1_ANALOG){
;  else if ((source == SET1_ANALOG) || (source == SET2_ANALOG) || (source == SET3_ANALOG)){
	.dbline 2296
;  	*(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 2297
; 	*(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 2298
; 	*(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 2299
;  	if (mode6_setup == SET1)
	lds R24,_mode6_setup
	cpi R24,1
	brne L709
	.dbline 2300
; 	   *(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
L709:
	.dbline 2301
; 	if (mode6_setup == SET2)
	lds R24,_mode6_setup
	cpi R24,2
	brne L712
	.dbline 2302
; 	   *(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
L712:
	.dbline 2303
; 	if (mode6_setup == SET3)
	lds R24,_mode6_setup
	cpi R24,3
	brne L715
	.dbline 2304
; 	   *(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L715:
	.dbline 2306
; 	
; 	*(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 2307
; 	*(line2 + Audio_Offset + 5) = chA;
	ldi R24,65
	sts _line2+5,R24
	.dbline 2308
; 	*(line2 + Audio_Offset + 6) = chL;
	ldi R24,76
	sts _line2+6,R24
	.dbline 2309
;  	*(line2 + Audio_Offset + 7) = chG;
	ldi R24,71
	sts _line2+7,R24
	.dbline 2310
; 	}
	xjmp L704
L703:
	.dbline 2325
	lds R24,_source
	cpi R24,13
	breq L725
	cpi R24,18
	breq L725
	cpi R24,23
	breq X24
	xjmp L722
X24:
L725:
	.dbline 2325
; 	
; // else if ((source == SET2_ANALOG) || (source == SET3_ANALOG)){
; // 	if (mode6_setup == SET2)
; //		*(line2 + Audio_Offset + 0) = NO2;
; //	else if (mode6_setup == SET3)
; //		*(line2 + Audio_Offset + 0) = NO3;
; 	
; //	//*(line2 + Audio_Offset + 0) = chA;
; //	*(line2 + Audio_Offset + 1) = chA;
; //	*(line2 + Audio_Offset + 2) = chL;
; // 	*(line2 + Audio_Offset + 3) = chG;
; //	}
;  
;  //else if (source == SET1_SDI12){
;  else if ((source == SET1_SDI12) || (source == SET2_SDI12) || (source == SET3_SDI12)){
	.dbline 2326
;  	if (HD_SD == SD){
	lds R24,_HD_SD
	cpi R24,1
	brne L726
	.dbline 2326
	.dbline 2327
; 	   	  *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 2328
; 		  *(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 2329
; 	   	  *(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 2330
;  	   	  if (mode6_setup == SET1)
	lds R24,_mode6_setup
	cpi R24,1
	brne L730
	.dbline 2331
; 	   	  	 *(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
L730:
	.dbline 2332
; 		  if (mode6_setup == SET2)
	lds R24,_mode6_setup
	cpi R24,2
	brne L733
	.dbline 2333
; 	   	  	 *(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
L733:
	.dbline 2334
; 		  if (mode6_setup == SET3)
	lds R24,_mode6_setup
	cpi R24,3
	brne L736
	.dbline 2335
; 	   	  	 *(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L736:
	.dbline 2337
; 		  
; 		  *(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 2338
; 		  *(line2 + Audio_Offset + 5) = chS;
	ldi R24,83
	sts _line2+5,R24
	.dbline 2339
; 	   	  *(line2 + Audio_Offset + 6) = NO1;
	ldi R24,49
	sts _line2+6,R24
	.dbline 2340
;  	   	  *(line2 + Audio_Offset + 7) = NO2;
	ldi R24,50
	sts _line2+7,R24
	.dbline 2341
; 	   	  }
	xjmp L723
L726:
	.dbline 2342
; 	else if (HD_SD == HD){
	lds R2,_HD_SD
	tst R2
	breq X25
	xjmp L723
X25:
	.dbline 2342
	.dbline 2343
; 	      *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 2344
; 		  *(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 2345
; 	   	  *(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 2346
;  	   	  if (mode6_setup == SET1)
	lds R24,_mode6_setup
	cpi R24,1
	brne L747
	.dbline 2347
; 	   	  	 *(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
L747:
	.dbline 2348
; 		  if (mode6_setup == SET2)
	lds R24,_mode6_setup
	cpi R24,2
	brne L750
	.dbline 2349
; 	   	  	 *(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
L750:
	.dbline 2350
; 		  if (mode6_setup == SET3)
	lds R24,_mode6_setup
	cpi R24,3
	brne L753
	.dbline 2351
; 	   	  	 *(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L753:
	.dbline 2353
; 	   	  
; 		  *(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 2354
; 		  *(line2 + Audio_Offset + 5) = chH;
	ldi R24,72
	sts _line2+5,R24
	.dbline 2355
; 	   	  *(line2 + Audio_Offset + 6) = NO1;
	ldi R24,49
	sts _line2+6,R24
	.dbline 2356
;  	   	  *(line2 + Audio_Offset + 7) = NO2;
	ldi R24,50
	sts _line2+7,R24
	.dbline 2357
; 	   	  }
	.dbline 2358
; 	}
	xjmp L723
L722:
	.dbline 2401
	lds R24,_source
	cpi R24,14
	breq L763
	cpi R24,19
	breq L763
	cpi R24,24
	breq X26
	xjmp L760
X26:
L763:
	.dbline 2401
;  
; // else if ((source == SET2_SDI12) || (source == SET3_SDI12)){
; // 	if ((input & PRESET_MASK) == 0){
; //	   if (HD_SD == SD){
; //	   	  if (mode6_setup == SET2)
; //		  	   *(line2 + Audio_Offset + 0) = NO2;
; //		  else if (mode6_setup == SET3)
; //		  	   *(line2 + Audio_Offset + 0) = NO3;
; 	
; //		  *(line2 + Audio_Offset + 1) = chS;
; //	   	  *(line2 + Audio_Offset + 2) = chD;
; //	   	  *(line2 + Audio_Offset + 3) = SPACE;
; //	   	  }
; //	   else if (HD_SD == HD){
; //	      if (mode6_setup == SET2)
; //		  	   *(line2 + Audio_Offset + 0) = NO2;
; //		  else if (mode6_setup == SET3)
; //		  	   *(line2 + Audio_Offset + 0) = NO3;
; 	
; //		  //*(line2 + Audio_Offset + 0) = SPACE;
; //	   	  *(line2 + Audio_Offset + 1) = chH;
; //	   	  *(line2 + Audio_Offset + 2) = chD;
; //	   	  *(line2 + Audio_Offset + 3) = SPACE;
; //	   	  }
; //	}
; //	else{
; //	   if (HD_SD == SD){
; //		  *(line2 + Audio_Offset + 0) = chS;
; //	   	  *(line2 + Audio_Offset + 1) = NO1;
; //	   	  *(line2 + Audio_Offset + 2) = DASH;
; // 	   	  *(line2 + Audio_Offset + 3) = NO4;
; //	   	  }
; //	   else if (HD_SD == HD){
; //	      *(line2 + Audio_Offset + 0) = chH;
; //	   	  *(line2 + Audio_Offset + 1) = NO1;
; //	   	  *(line2 + Audio_Offset + 2) = DASH;
; // 	   	  *(line2 + Audio_Offset + 3) = NO4;
; //	   	  }
; //	   }
; //	}
;  
;  //else if (source == SET1_SDI34){
;  else if ((source == SET1_SDI34) || (source == SET2_SDI34) || (source == SET3_SDI34)){
	.dbline 2402
;  	if (HD_SD == SD){
	lds R24,_HD_SD
	cpi R24,1
	brne L764
	.dbline 2402
	.dbline 2403
; 	   	  *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 2404
; 		  *(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 2405
; 	   	  *(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 2406
;  	   	  if (mode6_setup == SET1)
	lds R24,_mode6_setup
	cpi R24,1
	brne L768
	.dbline 2407
; 	   	  	 *(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
L768:
	.dbline 2408
; 		  if (mode6_setup == SET2)
	lds R24,_mode6_setup
	cpi R24,2
	brne L771
	.dbline 2409
; 	   	  	 *(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
L771:
	.dbline 2410
; 		  if (mode6_setup == SET3)
	lds R24,_mode6_setup
	cpi R24,3
	brne L774
	.dbline 2411
; 	   	  	 *(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L774:
	.dbline 2413
; 		  
; 		  *(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 2414
; 		  *(line2 + Audio_Offset + 5) = chS;
	ldi R24,83
	sts _line2+5,R24
	.dbline 2415
; 	   	  *(line2 + Audio_Offset + 6) = NO3;
	ldi R24,51
	sts _line2+6,R24
	.dbline 2416
;  	   	  *(line2 + Audio_Offset + 7) = NO4;
	ldi R24,52
	sts _line2+7,R24
	.dbline 2417
; 	   	  }
	xjmp L765
L764:
	.dbline 2418
; 	else if (HD_SD == HD){
	lds R2,_HD_SD
	tst R2
	brne L781
	.dbline 2418
	.dbline 2419
; 	      *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 2420
; 		  *(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 2421
; 	   	  *(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 2422
;  	   	  if (mode6_setup == SET1)
	lds R24,_mode6_setup
	cpi R24,1
	brne L785
	.dbline 2423
; 	   	  	 *(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
L785:
	.dbline 2424
; 		  if (mode6_setup == SET2)
	lds R24,_mode6_setup
	cpi R24,2
	brne L788
	.dbline 2425
; 	   	  	 *(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
L788:
	.dbline 2426
; 		  if (mode6_setup == SET3)
	lds R24,_mode6_setup
	cpi R24,3
	brne L791
	.dbline 2427
; 	   	  	 *(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L791:
	.dbline 2429
; 		  
; 		  *(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 2430
; 		  *(line2 + Audio_Offset + 5) = chH;
	ldi R24,72
	sts _line2+5,R24
	.dbline 2431
; 	   	  *(line2 + Audio_Offset + 6) = NO3;
	ldi R24,51
	sts _line2+6,R24
	.dbline 2432
;  	   	  *(line2 + Audio_Offset + 7) = NO4;
	ldi R24,52
	sts _line2+7,R24
	.dbline 2433
; 	   	  }
L781:
L765:
	.dbline 2434
; 	}
L760:
L723:
L704:
L685:
L666:
	.dbline -2
L664:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e MODE6_AUDIO_SOURCE _MODE6_AUDIO_SOURCE fV
;           temp -> R20
;  audio_source2 -> R20
	.even
_MODE6_AUDIO_SOURCE::
	xcall push_gset1
	mov R20,R16
	.dbline -1
	.dbline 2479
;  
; // else if ((source == SET2_SDI34) || (source == SET3_SDI34)){
; // 	if ((input & PRESET_MASK) == 0){
; //	   if (HD_SD == SD){
; //	   	  if (mode6_setup == SET2)
; //		  	   *(line2 + Audio_Offset + 0) = NO2;
; //		  else if (mode6_setup == SET3)
; //		  	   *(line2 + Audio_Offset + 0) = NO3;
; 	
; //		  //*(line2 + Audio_Offset + 0) = SPACE;
; //	   	  *(line2 + Audio_Offset + 1) = chS;
; //	   	  *(line2 + Audio_Offset + 2) = chD;
; // 	   	  *(line2 + Audio_Offset + 3) = SPACE;
; //	   	  }
; //	   else if (HD_SD == HD){
; //	      if (mode6_setup == SET2)
; //		  	   *(line2 + Audio_Offset + 0) = NO2;
; //		  else if (mode6_setup == SET3)
; //		  	   *(line2 + Audio_Offset + 0) = NO3;
; 	
; //		  //*(line2 + Audio_Offset + 0) = SPACE;
; //	   	  *(line2 + Audio_Offset + 1) = chH;
; //	   	  *(line2 + Audio_Offset + 2) = chD;
; //	   	  *(line2 + Audio_Offset + 3) = SPACE;
; //	   	  }
; //	   }
; //	else{
; //	   if (HD_SD == SD){
; //	   	  *(line2 + Audio_Offset + 0) = chS;
; //	   	  *(line2 + Audio_Offset + 1) = NO5;
; //	   	  *(line2 + Audio_Offset + 2) = DASH;
; //	   	  *(line2 + Audio_Offset + 3) = NO8;
; //	   	  }
; //	   else if (HD_SD == HD){
; //	   	  *(line2 + Audio_Offset + 0) = chH;
; //	   	  *(line2 + Audio_Offset + 1) = NO5;
; //	   	  *(line2 + Audio_Offset + 2) = DASH;
; //	   	  *(line2 + Audio_Offset + 3) = NO8;
; //	   	  }
; //	   }
; //	}
; }
; /*************************************************************/
; void MODE6_AUDIO_SOURCE(unsigned char audio_source2)
; {
	.dbline 2484
;  unsigned char temp;
; 
;  //*(line2 + Audio_Offset) = chA;
;  //*(line2 + Audio_Offset + 2) = SPACE;
;  input = preset_tally | MODE6_SOURCE_CHANGE(mode6_input_source); // the input source has changed use analog information
	lds R16,_mode6_input_source
	xcall _MODE6_SOURCE_CHANGE
	lds R2,_preset_tally
	or R2,R16
	sts _input,R2
	.dbline 2486
; 		  
;  temp = input;
	mov R20,R2
	.dbline 2488
;  //temp &= ~0xA9;
;  temp &= ~0x56;
	andi R20,169
	.dbline 2490
;  		  
;  if (temp == 0x01){
	cpi R20,1
	brne L799
	.dbline 2490
	.dbline 2491
;   input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	.dbline 2492
;   *(line2 + Audio_Offset) = chA;
	ldi R24,65
	sts _line2,R24
	.dbline 2493
;   }
	xjmp L800
L799:
	.dbline 2494
;  else if (temp == 0x08){
	cpi R20,8
	brne L801
	.dbline 2494
	.dbline 2495
;   input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	.dbline 2496
;   *(line2 + Audio_Offset) = chB;
	ldi R24,66
	sts _line2,R24
	.dbline 2497
;   }
	xjmp L802
L801:
	.dbline 2498
;  else if (temp == 0x20){
	cpi R20,32
	brne L803
	.dbline 2498
	.dbline 2499
;   input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	.dbline 2500
;   *(line2 + Audio_Offset) = chC;
	ldi R24,67
	sts _line2,R24
	.dbline 2501
;   }
	xjmp L804
L803:
	.dbline 2502
;  else if (temp == 0x80){
	cpi R20,128
	brne L805
	.dbline 2502
	.dbline 2503
;   input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 2504
;   *(line2 + Audio_Offset) = chD;
	ldi R24,68
	sts _line2,R24
	.dbline 2505
;   }
L805:
L804:
L802:
L800:
	.dbline 2507
; 		  
;  PROCESS_ASSIGNS_OUTPUT();
	xcall _PROCESS_ASSIGNS_OUTPUT
	.dbline 2509
;  
;  *(line2 + Audio_Offset + 2) = SPACE;
	ldi R24,32
	sts _line2+2,R24
	.dbline 2510
;  *(line2 + Audio_Offset + 1) = SPACE;
	sts _line2+1,R24
	.dbline -2
L798:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbsym r temp 20 c
	.dbsym r audio_source2 20 c
	.dbend
	.dbfunc e SAVE_MODE6_SOURCE _SAVE_MODE6_SOURCE fc
;   input_source -> R20
;           data -> R16
	.even
_SAVE_MODE6_SOURCE::
	xcall push_gset1
	.dbline -1
	.dbline 2516
;  //*(line2 + Audio_Offset) = chA;
;    		
; }
; /**************************************************************/
; unsigned char SAVE_MODE6_SOURCE(unsigned char data)
; {
	.dbline 2520
;  unsigned char input_source;
;  
;  //if ((data & 0x40) != 0)
;  if ((data & 0x80) != 0)
	sbrs R16,7
	rjmp L810
	.dbline 2521
; 	input_source = 4;	 // turn on input 4
	ldi R20,4
	xjmp L811
L810:
	.dbline 2523
;  //else if ((data & 0x10) != 0)
;  else if ((data & 0x20) != 0)
	sbrs R16,5
	rjmp L812
	.dbline 2524
; 	input_source = 3;	 // turn on input 3
	ldi R20,3
	xjmp L813
L812:
	.dbline 2526
;  //else if ((data & 0x04) != 0)
;  else if ((data & 0x08) != 0)
	sbrs R16,3
	rjmp L814
	.dbline 2527
; 	input_source = 2;	 // turn on input 2
	ldi R20,2
	xjmp L815
L814:
	.dbline 2529
;  //else if ((data & 0x02) != 0)
;  else if ((data & 0x01) != 0)
	sbrs R16,0
	rjmp L816
	.dbline 2530
; 	input_source = 1;	 // turn on input 1
	ldi R20,1
L816:
L815:
L813:
L811:
	.dbline 2532
; 	
; return input_source;
	mov R16,R20
	.dbline -2
L809:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbsym r input_source 20 c
	.dbsym r data 16 c
	.dbend
	.dbfunc e MODE6_SOURCE_CHANGE _MODE6_SOURCE_CHANGE fc
;           data -> R20
;   input_source -> R16
	.even
_MODE6_SOURCE_CHANGE::
	xcall push_gset1
	.dbline -1
	.dbline 2536
; }
; /**************************************************************/
; unsigned char MODE6_SOURCE_CHANGE(unsigned char input_source)
; {
	.dbline 2539
	mov R20,R16
	clr R21
	cpi R20,1
	ldi R30,0
	cpc R21,R30
	breq L822
	cpi R20,2
	ldi R30,0
	cpc R21,R30
	breq L823
	cpi R20,3
	ldi R30,0
	cpc R21,R30
	breq L824
	xjmp L819
X27:
	.dbline 2539
;  unsigned char data;
;  
;  	switch(input_source){
L822:
	.dbline 2542
; 		case 1:
; 			 //data = 0x02;
; 			 data = 0x01;
	ldi R20,1
	.dbline 2543
; 			 break;
	xjmp L820
L823:
	.dbline 2546
; 		case 2:
; 			 //data = 0x04;
; 			 data = 0x08;
	ldi R20,8
	.dbline 2547
; 			 break;
	xjmp L820
L824:
	.dbline 2550
; 		case 3:
; 			 //data = 0x10;
; 			 data = 0x20;
	ldi R20,32
	.dbline 2551
; 			 break;
	xjmp L820
L819:
	.dbline 2554
; 		default:
; 			 //data = 0x40;
; 			 data = 0x80;
	ldi R20,128
	.dbline 2555
; 			 }
L820:
	.dbline 2556
;  return data;
	mov R16,R20
	.dbline -2
L818:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbsym r data 20 c
	.dbsym r input_source 16 c
	.dbend
