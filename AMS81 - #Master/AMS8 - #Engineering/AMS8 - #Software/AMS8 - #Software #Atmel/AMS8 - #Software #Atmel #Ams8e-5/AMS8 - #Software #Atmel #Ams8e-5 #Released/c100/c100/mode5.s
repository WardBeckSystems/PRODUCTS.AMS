	.module mode5.c
	.area text(rom, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-5\c100\mode5.c
	.dbfunc e MODE5_SOURCE_INCREMENT _MODE5_SOURCE_INCREMENT fV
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
	.dbfile H:\AMS8\Software\Atmel\Ams8e-5\c100\mode5.c
	.even
_MODE5_SOURCE_INCREMENT::
	xcall push_gset1
	.dbline -1
	.dbline 226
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
; unsigned char SAVE_MODE5_SOURCE(unsigned char data);
; unsigned char MODE5_SOURCE_CHANGE(unsigned char input_source);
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
; 		 			
; /***************************************************************************/
; void MODE5_SOURCE_INCREMENT(void)
; {
	.dbline 227
;  preset_tally = 0;				 // no presets
	clr R2
	sts _preset_tally,R2
	.dbline 229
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
	.dbline 229
;  
;  switch(source){
L5:
	.dbline 231
;  	 case SET1_ANALOG:
; 		 if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L6
	.dbline 231
	.dbline 232
; 		 	 source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 233
; 			 mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 234
; 			 }
	xjmp L3
L6:
	.dbline 235
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L8
	.dbline 235
	.dbline 236
; 		 	 source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 237
; 			 mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 238
; 			 }
	xjmp L3
L8:
	.dbline 239
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L10
	lds R24,_audio_source_max
	cpi R24,5
	brne L10
	.dbline 239
	.dbline 240
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 241
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 242
; 			  }
	xjmp L3
L10:
	.dbline 243
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L12
	lds R24,_audio_source_max
	cpi R24,5
	brne L12
	.dbline 243
	.dbline 244
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 245
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 246
; 			  }
	xjmp L3
L12:
	.dbline 247
; 		 else{
	.dbline 248
; 	        source = SET2_ANALOG;
	ldi R24,15
	sts _source,R24
	.dbline 249
; 			mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 250
; 			}
	.dbline 251
; 		 break;
	xjmp L3
L14:
	.dbline 254
; 
; 	  case SET1_AES75:
; 		 if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L15
	.dbline 254
	.dbline 255
; 		 	source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 256
; 			mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 257
; 			}
	xjmp L3
L15:
	.dbline 258
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L17
	lds R24,_audio_source_max
	cpi R24,5
	brne L17
	.dbline 258
	.dbline 259
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 260
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 261
; 			 }
	xjmp L3
L17:
	.dbline 262
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L19
	lds R24,_audio_source_max
	cpi R24,5
	brne L19
	.dbline 262
	.dbline 263
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 264
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 265
; 			 }
	xjmp L3
L19:
	.dbline 266
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L21
	lds R24,_analog_available
	cpi R24,1
	brne L21
	.dbline 266
	.dbline 267
; 		 	  source = SET2_ANALOG;
	ldi R24,15
	sts _source,R24
	.dbline 268
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 269
; 			 }
	xjmp L3
L21:
	.dbline 270
; 		 else{
	.dbline 271
; 		 	  source = SET2_AES75;
	ldi R24,16
	sts _source,R24
	.dbline 272
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 273
; 			  }
	.dbline 274
; 		 break;
	xjmp L3
L23:
	.dbline 277
; 
; 	 case SET1_AES110:
; 		 if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L24
	lds R24,_audio_source_max
	cpi R24,5
	brne L24
	.dbline 277
	.dbline 278
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 279
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 280
; 			  }
	xjmp L3
L24:
	.dbline 281
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L26
	lds R24,_audio_source_max
	cpi R24,5
	brne L26
	.dbline 281
	.dbline 282
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 283
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 284
; 			  }
	xjmp L3
L26:
	.dbline 285
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L28
	lds R24,_analog_available
	cpi R24,1
	brne L28
	.dbline 285
	.dbline 286
; 		 	  source = SET2_ANALOG;
	ldi R24,15
	sts _source,R24
	.dbline 287
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 288
; 			  }
	xjmp L3
L28:
	.dbline 289
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L30
	.dbline 289
	.dbline 290
; 		 	  source = SET2_AES75;
	ldi R24,16
	sts _source,R24
	.dbline 291
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 292
; 			  }
	xjmp L3
L30:
	.dbline 293
; 		 else{
	.dbline 294
; 		 	 source = SET2_AES110;
	ldi R24,17
	sts _source,R24
	.dbline 295
; 			 mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 296
; 			 }
	.dbline 297
; 		 break;
	xjmp L3
L32:
	.dbline 300
; 		 
; 	 case SET1_SDI12:
; 		 if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L33
	lds R24,_audio_source_max
	cpi R24,5
	brne L33
	.dbline 300
	.dbline 301
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 302
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 303
; 			  }
	xjmp L3
L33:
	.dbline 304
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L35
	lds R24,_analog_available
	cpi R24,1
	brne L35
	.dbline 304
	.dbline 305
; 		 	  source = SET2_ANALOG;
	ldi R24,15
	sts _source,R24
	.dbline 306
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 307
; 			  }
	xjmp L3
L35:
	.dbline 308
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L37
	.dbline 308
	.dbline 309
; 		 	 source = SET2_AES75;
	ldi R24,16
	sts _source,R24
	.dbline 310
; 			 mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 311
; 			 }
	xjmp L3
L37:
	.dbline 312
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L39
	.dbline 312
	.dbline 313
; 		 	  source = SET2_AES110;
	ldi R24,17
	sts _source,R24
	.dbline 314
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 315
; 			  }
	xjmp L3
L39:
	.dbline 316
; 		 else{
	.dbline 317
; 		 	  source = SET2_SDI12;
	ldi R24,18
	sts _source,R24
	.dbline 318
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 319
; 			  }
	.dbline 320
; 		 break;
	xjmp L3
L41:
	.dbline 323
; 
; 	 case SET1_SDI34:
; 		 if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L42
	lds R24,_analog_available
	cpi R24,1
	brne L42
	.dbline 323
	.dbline 324
; 		 	  source = SET2_ANALOG;
	ldi R24,15
	sts _source,R24
	.dbline 325
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 326
; 			  }
	xjmp L3
L42:
	.dbline 327
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L44
	.dbline 327
	.dbline 328
; 		 	 source = SET2_AES75;
	ldi R24,16
	sts _source,R24
	.dbline 329
; 			 mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 330
; 			 }
	xjmp L3
L44:
	.dbline 331
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L46
	.dbline 331
	.dbline 332
; 		 	  source = SET2_AES110;
	ldi R24,17
	sts _source,R24
	.dbline 333
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 334
; 			  }
	xjmp L3
L46:
	.dbline 335
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L48
	lds R24,_audio_source_max
	cpi R24,5
	brne L48
	.dbline 335
	.dbline 336
; 		 	  source = SET2_SDI12;
	ldi R24,18
	sts _source,R24
	.dbline 337
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 338
; 			  }
	xjmp L3
L48:
	.dbline 339
; 		 else{
	.dbline 340
; 		 	  source = SET2_SDI34;
	ldi R24,19
	sts _source,R24
	.dbline 341
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 342
; 			  }
	.dbline 343
; 		 break;
	xjmp L3
L50:
	.dbline 346
; 
;      case SET2_ANALOG:
; 		 if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L51
	.dbline 346
	.dbline 347
; 		 	 source = SET2_AES75;
	ldi R24,16
	sts _source,R24
	.dbline 348
; 			 mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 349
; 			 }
	xjmp L3
L51:
	.dbline 350
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L53
	.dbline 350
	.dbline 351
; 		 	  source = SET2_AES110;
	ldi R24,17
	sts _source,R24
	.dbline 352
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 353
; 			  }			  
	xjmp L3
L53:
	.dbline 354
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L55
	lds R24,_audio_source_max
	cpi R24,5
	brne L55
	.dbline 354
	.dbline 355
; 		 	  source = SET2_SDI12;
	ldi R24,18
	sts _source,R24
	.dbline 356
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 357
; 			  }
	xjmp L3
L55:
	.dbline 358
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L57
	lds R24,_audio_source_max
	cpi R24,5
	brne L57
	.dbline 358
	.dbline 359
; 		 	  source = SET2_SDI34;
	ldi R24,19
	sts _source,R24
	.dbline 360
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 361
; 			  }
	xjmp L3
L57:
	.dbline 362
; 		 else{
	.dbline 363
; 	          source = SET3_ANALOG;
	ldi R24,20
	sts _source,R24
	.dbline 364
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 365
; 			  }
	.dbline 366
; 		 break;
	xjmp L3
L59:
	.dbline 369
; 
; 	  case SET2_AES75:
; 		 if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L60
	.dbline 369
	.dbline 370
; 		 	 source = SET2_AES110;
	ldi R24,17
	sts _source,R24
	.dbline 371
; 			 mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 372
; 			 }
	xjmp L3
L60:
	.dbline 373
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L62
	lds R24,_audio_source_max
	cpi R24,5
	brne L62
	.dbline 373
	.dbline 374
; 		 	  source = SET2_SDI12;
	ldi R24,18
	sts _source,R24
	.dbline 375
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 376
; 			  }
	xjmp L3
L62:
	.dbline 377
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L64
	lds R24,_audio_source_max
	cpi R24,5
	brne L64
	.dbline 377
	.dbline 378
; 		 	  source = SET2_SDI34;
	ldi R24,19
	sts _source,R24
	.dbline 379
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 380
; 			  }
	xjmp L3
L64:
	.dbline 381
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L66
	lds R24,_analog_available
	cpi R24,1
	brne L66
	.dbline 381
	.dbline 382
; 		 	  source = SET3_ANALOG;
	ldi R24,20
	sts _source,R24
	.dbline 383
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 384
; 			  }
	xjmp L3
L66:
	.dbline 385
; 		 else{
	.dbline 386
; 		 	  source = SET3_AES75;
	ldi R24,21
	sts _source,R24
	.dbline 387
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 388
; 			  }
	.dbline 389
; 		 break;
	xjmp L3
L68:
	.dbline 392
; 
; 	 case SET2_AES110:
; 		 if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L69
	lds R24,_audio_source_max
	cpi R24,5
	brne L69
	.dbline 392
	.dbline 393
; 		 	  source = SET2_SDI12;
	ldi R24,18
	sts _source,R24
	.dbline 394
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 395
; 			  }
	xjmp L3
L69:
	.dbline 396
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L71
	lds R24,_audio_source_max
	cpi R24,5
	brne L71
	.dbline 396
	.dbline 397
; 		 	  source = SET2_SDI34;
	ldi R24,19
	sts _source,R24
	.dbline 398
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 399
; 			  }
	xjmp L3
L71:
	.dbline 400
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L73
	lds R24,_analog_available
	cpi R24,1
	brne L73
	.dbline 400
	.dbline 401
; 		 	  source = SET3_ANALOG;
	ldi R24,20
	sts _source,R24
	.dbline 402
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 403
; 			  }
	xjmp L3
L73:
	.dbline 404
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L75
	.dbline 404
	.dbline 405
; 		 	  source = SET3_AES75;
	ldi R24,21
	sts _source,R24
	.dbline 406
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 407
; 			  }
	xjmp L3
L75:
	.dbline 408
; 		 else{
	.dbline 409
; 		 	 source = SET3_AES110;
	ldi R24,22
	sts _source,R24
	.dbline 410
; 			 mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 411
; 			 }
	.dbline 412
; 		 break;
	xjmp L3
L77:
	.dbline 416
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
	.dbline 416
	.dbline 417
; 		 	  source = SET2_SDI34;
	ldi R24,19
	sts _source,R24
	.dbline 418
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 419
; 			  }
	xjmp L3
L78:
	.dbline 420
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L80
	lds R24,_analog_available
	cpi R24,1
	brne L80
	.dbline 420
	.dbline 421
; 		 	  source = SET3_ANALOG;
	ldi R24,20
	sts _source,R24
	.dbline 422
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 423
; 			  }
	xjmp L3
L80:
	.dbline 424
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L82
	.dbline 424
	.dbline 425
; 		 	 source = SET3_AES75;
	ldi R24,21
	sts _source,R24
	.dbline 426
; 			 mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 427
; 			 }
	xjmp L3
L82:
	.dbline 428
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L84
	.dbline 428
	.dbline 429
; 		 	 source = SET3_AES110;
	ldi R24,22
	sts _source,R24
	.dbline 430
; 			 mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 431
; 			 }
	xjmp L3
L84:
	.dbline 432
; 		 else{
	.dbline 433
; 		 	  source = SET3_SDI12;
	ldi R24,23
	sts _source,R24
	.dbline 434
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 435
; 			  }
	.dbline 436
; 		 break;
	xjmp L3
L86:
	.dbline 439
; 
; 	 case SET2_SDI34:
; 		 if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L87
	lds R24,_analog_available
	cpi R24,1
	brne L87
	.dbline 439
	.dbline 440
; 		 	  source = SET3_ANALOG;
	ldi R24,20
	sts _source,R24
	.dbline 441
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 442
; 			  }
	xjmp L3
L87:
	.dbline 443
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L89
	.dbline 443
	.dbline 444
; 		 	  source = SET3_AES75;
	ldi R24,21
	sts _source,R24
	.dbline 445
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 446
; 			  }
	xjmp L3
L89:
	.dbline 447
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L91
	.dbline 447
	.dbline 448
; 		 	  source = SET3_AES110;
	ldi R24,22
	sts _source,R24
	.dbline 449
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 450
; 			  }
	xjmp L3
L91:
	.dbline 451
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L93
	lds R24,_audio_source_max
	cpi R24,5
	brne L93
	.dbline 451
	.dbline 452
; 		 	  source = SET3_SDI12;
	ldi R24,23
	sts _source,R24
	.dbline 453
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 454
; 			  }
	xjmp L3
L93:
	.dbline 455
; 		 else{
	.dbline 456
; 		 	  source = SET3_SDI34;
	ldi R24,24
	sts _source,R24
	.dbline 457
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 458
; 			  }
	.dbline 459
; 		 break;
	xjmp L3
L95:
	.dbline 462
; 
; 	 case SET3_ANALOG:
; 		 if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L96
	.dbline 462
	.dbline 463
; 		 	 source = SET3_AES75;
	ldi R24,21
	sts _source,R24
	.dbline 464
; 			 mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 465
; 			 }
	xjmp L3
L96:
	.dbline 466
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L98
	.dbline 466
	.dbline 467
; 		 	  source = SET3_AES110;
	ldi R24,22
	sts _source,R24
	.dbline 468
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 469
; 			  }
	xjmp L3
L98:
	.dbline 470
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L100
	lds R24,_audio_source_max
	cpi R24,5
	brne L100
	.dbline 470
	.dbline 471
; 		 	  source = SET3_SDI12;
	ldi R24,23
	sts _source,R24
	.dbline 472
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 473
; 			  }
	xjmp L3
L100:
	.dbline 474
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L102
	lds R24,_audio_source_max
	cpi R24,5
	brne L102
	.dbline 474
	.dbline 475
; 		 	  source = SET3_SDI34;
	ldi R24,24
	sts _source,R24
	.dbline 476
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 477
; 			  }
	xjmp L3
L102:
	.dbline 478
; 		 else{
	.dbline 479
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 480
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 481
; 			  }
	.dbline 482
; 		 break;
	xjmp L3
L104:
	.dbline 485
; 
; 	 case SET3_AES75:
; 		 if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L105
	.dbline 485
	.dbline 486
; 		 	 source = SET3_AES110;
	ldi R24,22
	sts _source,R24
	.dbline 487
; 			 mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 488
; 			 }
	xjmp L3
L105:
	.dbline 489
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L107
	lds R24,_audio_source_max
	cpi R24,5
	brne L107
	.dbline 489
	.dbline 490
; 		 	  source = SET3_SDI12;
	ldi R24,23
	sts _source,R24
	.dbline 491
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 492
; 			  }
	xjmp L3
L107:
	.dbline 493
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L109
	lds R24,_audio_source_max
	cpi R24,5
	brne L109
	.dbline 493
	.dbline 494
; 		 	  source = SET3_SDI34;
	ldi R24,24
	sts _source,R24
	.dbline 495
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 496
; 			  }
	xjmp L3
L109:
	.dbline 497
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L111
	lds R24,_analog_available
	cpi R24,1
	brne L111
	.dbline 497
	.dbline 498
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 499
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 500
; 			  }
	xjmp L3
L111:
	.dbline 501
; 		 else{
	.dbline 502
; 		 	  source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 503
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 504
; 			  }
	.dbline 505
; 		 break;
	xjmp L3
L113:
	.dbline 508
; 
; 	 case SET3_AES110:
; 		 if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L114
	lds R24,_audio_source_max
	cpi R24,5
	brne L114
	.dbline 508
	.dbline 509
; 		 	  source = SET3_SDI12;
	ldi R24,23
	sts _source,R24
	.dbline 510
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 511
; 			  }
	xjmp L3
L114:
	.dbline 512
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L116
	lds R24,_audio_source_max
	cpi R24,5
	brne L116
	.dbline 512
	.dbline 513
; 		 	  source = SET3_SDI34;
	ldi R24,24
	sts _source,R24
	.dbline 514
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 515
; 			  }
	xjmp L3
L116:
	.dbline 516
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L118
	lds R24,_analog_available
	cpi R24,1
	brne L118
	.dbline 516
	.dbline 517
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 518
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 519
; 			  }
	xjmp L3
L118:
	.dbline 520
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L120
	.dbline 520
	.dbline 521
; 		 	 source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 522
; 			 mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 523
; 			 }
	xjmp L3
L120:
	.dbline 524
; 		 else{ 
	.dbline 525
; 		 	 source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 526
; 			 mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 527
; 			 }
	.dbline 528
; 		 break;
	xjmp L3
L122:
	.dbline 532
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
	.dbline 532
	.dbline 533
; 		 	  source = SET3_SDI34;
	ldi R24,24
	sts _source,R24
	.dbline 534
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 535
; 			  }
	xjmp L3
L123:
	.dbline 536
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L125
	lds R24,_analog_available
	cpi R24,1
	brne L125
	.dbline 536
	.dbline 537
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 538
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 539
; 			  }
	xjmp L3
L125:
	.dbline 540
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L127
	.dbline 540
	.dbline 541
; 		 	 source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 542
; 			 mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 543
; 			 }
	xjmp L3
L127:
	.dbline 544
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L129
	.dbline 544
	.dbline 545
; 		 	  source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 546
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 547
; 			  }
	xjmp L3
L129:
	.dbline 548
; 		 else{
	.dbline 549
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 550
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 551
; 			  }
	.dbline 552
; 		 break;
	xjmp L3
L131:
	.dbline 555
; 
; 	 case SET3_SDI34:
; 		 if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L132
	lds R24,_analog_available
	cpi R24,1
	brne L132
	.dbline 555
	.dbline 556
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 557
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 558
; 			  }
	xjmp L3
L132:
	.dbline 559
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L134
	.dbline 559
	.dbline 560
; 		 	 source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 561
; 			 mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 562
; 			 }
	xjmp L3
L134:
	.dbline 563
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L136
	.dbline 563
	.dbline 564
; 		 	  source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 565
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 566
; 			  }
	xjmp L3
L136:
	.dbline 567
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L138
	lds R24,_audio_source_max
	cpi R24,5
	brne L138
	.dbline 567
	.dbline 568
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 569
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 570
; 			  }
	xjmp L3
L138:
	.dbline 571
; 		 else{
	.dbline 572
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 573
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 574
; 			  }
	.dbline 575
; 		 break;
	xjmp L3
L2:
	.dbline 579
	nop
	.dbline 580
L3:
	.dbline -2
L1:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e MODE5_SOURCE_DECREMENT _MODE5_SOURCE_DECREMENT fV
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
	.dbfile H:\AMS8\Software\Atmel\Ams8e-5\c100\mode5.c
	.even
_MODE5_SOURCE_DECREMENT::
	xcall push_gset1
	.dbline -1
	.dbline 584
; 		 
; 	 
; 	 default:
; 			NOP();
; 			}
; 	}
; 	/*****************************************************************/
; 	void MODE5_SOURCE_DECREMENT(void)
; 	{
	.dbline 585
; 	 preset_tally = 0;				 // no presets
	clr R2
	sts _preset_tally,R2
	.dbline 587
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
	.dbline 587
;   
; 	 switch(source){
L146:
	.dbline 589
;  	 case SET1_ANALOG:
; 		 if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L147
	lds R24,_audio_source_max
	cpi R24,5
	brne L147
	.dbline 589
	.dbline 590
; 		 	  source = SET3_SDI34;
	ldi R24,24
	sts _source,R24
	.dbline 591
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 592
; 			  }
	xjmp L144
L147:
	.dbline 593
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L149
	lds R24,_audio_source_max
	cpi R24,5
	brne L149
	.dbline 593
	.dbline 594
; 		 	  source = SET3_SDI12;
	ldi R24,23
	sts _source,R24
	.dbline 595
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 596
; 			  }
	xjmp L144
L149:
	.dbline 597
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L151
	.dbline 597
	.dbline 598
; 		 	  source = SET3_AES110;
	ldi R24,22
	sts _source,R24
	.dbline 599
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 600
; 			  }
	xjmp L144
L151:
	.dbline 601
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L153
	.dbline 601
	.dbline 602
; 		 	 source = SET3_AES75;
	ldi R24,21
	sts _source,R24
	.dbline 603
; 			 mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 604
; 			 }
	xjmp L144
L153:
	.dbline 605
; 		 else{
	.dbline 606
; 	          source = SET3_ANALOG;
	ldi R24,20
	sts _source,R24
	.dbline 607
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 608
; 			  }
	.dbline 609
; 		 break;
	xjmp L144
L155:
	.dbline 612
; 
; 	  case SET1_AES75:
; 		 if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L156
	lds R24,_analog_available
	cpi R24,1
	brne L156
	.dbline 612
	.dbline 613
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 614
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 615
; 			  }
	xjmp L144
L156:
	.dbline 616
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L158
	lds R24,_audio_source_max
	cpi R24,5
	brne L158
	.dbline 616
	.dbline 617
; 		 	  source = SET3_SDI34;
	ldi R24,24
	sts _source,R24
	.dbline 618
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 619
; 			  }
	xjmp L144
L158:
	.dbline 620
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L160
	lds R24,_audio_source_max
	cpi R24,5
	brne L160
	.dbline 620
	.dbline 621
; 		 	  source = SET3_SDI12;
	ldi R24,23
	sts _source,R24
	.dbline 622
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 623
; 			  }
	xjmp L144
L160:
	.dbline 624
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L162
	.dbline 624
	.dbline 625
; 		 	  source = SET3_AES110;
	ldi R24,22
	sts _source,R24
	.dbline 626
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 627
; 			  }
	xjmp L144
L162:
	.dbline 628
; 		 else{
	.dbline 629
; 		 	  source = SET3_AES75;
	ldi R24,21
	sts _source,R24
	.dbline 630
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 631
; 			  }
	.dbline 632
; 		 break;
	xjmp L144
L164:
	.dbline 635
; 
; 	 case SET1_AES110:
; 		 if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L165
	.dbline 635
	.dbline 636
; 		 	  source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 637
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 638
; 			  }
	xjmp L144
L165:
	.dbline 639
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L167
	lds R24,_analog_available
	cpi R24,1
	brne L167
	.dbline 639
	.dbline 640
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 641
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 642
; 			  }
	xjmp L144
L167:
	.dbline 643
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L169
	lds R24,_audio_source_max
	cpi R24,5
	brne L169
	.dbline 643
	.dbline 644
; 		 	  source = SET3_SDI34;
	ldi R24,24
	sts _source,R24
	.dbline 645
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 646
; 			  }
	xjmp L144
L169:
	.dbline 647
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L171
	lds R24,_audio_source_max
	cpi R24,5
	brne L171
	.dbline 647
	.dbline 648
; 		 	  source = SET3_SDI12;
	ldi R24,23
	sts _source,R24
	.dbline 649
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 650
; 			  }
	xjmp L144
L171:
	.dbline 651
; 		 else{
	.dbline 652
; 		 	 source = SET3_AES110;
	ldi R24,22
	sts _source,R24
	.dbline 653
; 			 mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 654
; 			 }
	.dbline 655
; 		 break;
	xjmp L144
L173:
	.dbline 658
; 		 
; 	 case SET1_SDI12:
; 		 if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L174
	.dbline 658
	.dbline 659
; 		 	 source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 660
; 			 mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 661
; 			 }
	xjmp L144
L174:
	.dbline 662
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L176
	.dbline 662
	.dbline 663
; 		 	 source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 664
; 			 mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 665
; 			 }
	xjmp L144
L176:
	.dbline 666
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L178
	lds R24,_analog_available
	cpi R24,1
	brne L178
	.dbline 666
	.dbline 667
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 668
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 669
; 			  }
	xjmp L144
L178:
	.dbline 670
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L180
	lds R24,_audio_source_max
	cpi R24,5
	brne L180
	.dbline 670
	.dbline 671
; 		 	  source = SET3_SDI34;
	ldi R24,24
	sts _source,R24
	.dbline 672
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 673
; 			  }
	xjmp L144
L180:
	.dbline 674
; 		 else{
	.dbline 675
; 		 	  source = SET3_SDI12;
	ldi R24,23
	sts _source,R24
	.dbline 676
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 677
; 			  }
	.dbline 678
; 		 break;
	xjmp L144
L182:
	.dbline 681
; 
; 	 case SET1_SDI34:
; 		 if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L183
	lds R24,_audio_source_max
	cpi R24,5
	brne L183
	.dbline 681
	.dbline 682
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 683
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 684
; 			  }
	xjmp L144
L183:
	.dbline 685
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L185
	.dbline 685
	.dbline 686
; 		 	  source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 687
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 688
; 			  }
	xjmp L144
L185:
	.dbline 689
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L187
	.dbline 689
	.dbline 690
; 		 	 source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 691
; 			 mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 692
; 			 }
	xjmp L144
L187:
	.dbline 693
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L189
	lds R24,_analog_available
	cpi R24,1
	brne L189
	.dbline 693
	.dbline 694
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 695
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 696
; 			  }
	xjmp L144
L189:
	.dbline 697
; 		 else{
	.dbline 698
; 		 	  source = SET3_SDI34;
	ldi R24,24
	sts _source,R24
	.dbline 699
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 700
; 			  }
	.dbline 701
; 		 break;
	xjmp L144
L191:
	.dbline 704
; 
;      case SET2_ANALOG:
; 		 if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L192
	lds R24,_audio_source_max
	cpi R24,5
	brne L192
	.dbline 704
	.dbline 705
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 706
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 707
; 			  }
	xjmp L144
L192:
	.dbline 708
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L194
	lds R24,_audio_source_max
	cpi R24,5
	brne L194
	.dbline 708
	.dbline 709
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 710
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 711
; 			  }
	xjmp L144
L194:
	.dbline 712
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L196
	.dbline 712
	.dbline 713
; 		 	  source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 714
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 715
; 			  }
	xjmp L144
L196:
	.dbline 716
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L198
	.dbline 716
	.dbline 717
; 		 	  source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 718
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 719
; 			  }
	xjmp L144
L198:
	.dbline 720
; 		 else{
	.dbline 721
; 	          source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 722
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 723
; 			  }
	.dbline 724
; 		 break;
	xjmp L144
L200:
	.dbline 727
; 
; 	  case SET2_AES75:
; 		 if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L201
	lds R24,_analog_available
	cpi R24,1
	brne L201
	.dbline 727
	.dbline 728
; 		 	  source = SET2_ANALOG;
	ldi R24,15
	sts _source,R24
	.dbline 729
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 730
; 			  }
	xjmp L144
L201:
	.dbline 731
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L203
	lds R24,_audio_source_max
	cpi R24,5
	brne L203
	.dbline 731
	.dbline 732
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 733
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 734
; 			  }
	xjmp L144
L203:
	.dbline 735
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L205
	lds R24,_audio_source_max
	cpi R24,5
	brne L205
	.dbline 735
	.dbline 736
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 737
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 738
; 			  }
	xjmp L144
L205:
	.dbline 739
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L207
	.dbline 739
	.dbline 740
; 		 	  source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 741
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 742
; 			  }
	xjmp L144
L207:
	.dbline 743
; 		 else{
	.dbline 744
; 		 	  source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 745
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 746
; 			  }
	.dbline 747
; 		 break;
	xjmp L144
L209:
	.dbline 750
; 
; 	 case SET2_AES110:
; 		 if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L210
	.dbline 750
	.dbline 751
; 		 	  source = SET2_AES75;
	ldi R24,16
	sts _source,R24
	.dbline 752
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 753
; 			  }
	xjmp L144
L210:
	.dbline 754
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L212
	lds R24,_analog_available
	cpi R24,1
	brne L212
	.dbline 754
	.dbline 755
; 		 	  source = SET2_ANALOG;
	ldi R24,15
	sts _source,R24
	.dbline 756
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 757
; 			  }
	xjmp L144
L212:
	.dbline 758
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L214
	lds R24,_audio_source_max
	cpi R24,5
	brne L214
	.dbline 758
	.dbline 759
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 760
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 761
; 			  }
	xjmp L144
L214:
	.dbline 762
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L216
	lds R24,_audio_source_max
	cpi R24,5
	brne L216
	.dbline 762
	.dbline 763
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 764
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 765
; 			  }
	xjmp L144
L216:
	.dbline 766
; 		 else{
	.dbline 767
; 		 	 source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 768
; 			 mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 769
; 			 }
	.dbline 770
; 		 break;
	xjmp L144
L218:
	.dbline 774
; 	
; 	 
; 	 case SET2_SDI12:
; 		 if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L219
	.dbline 774
	.dbline 775
; 		 	 source = SET2_AES110;
	ldi R24,17
	sts _source,R24
	.dbline 776
; 			 mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 777
; 			 }
	xjmp L144
L219:
	.dbline 778
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L221
	.dbline 778
	.dbline 779
; 		 	 source = SET2_AES75;
	ldi R24,16
	sts _source,R24
	.dbline 780
; 			 mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 781
; 			 }
	xjmp L144
L221:
	.dbline 782
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L223
	lds R24,_analog_available
	cpi R24,1
	brne L223
	.dbline 782
	.dbline 783
; 		 	  source = SET2_ANALOG;
	ldi R24,15
	sts _source,R24
	.dbline 784
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 785
; 			  }
	xjmp L144
L223:
	.dbline 786
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L225
	lds R24,_audio_source_max
	cpi R24,5
	brne L225
	.dbline 786
	.dbline 787
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 788
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 789
; 			  }
	xjmp L144
L225:
	.dbline 790
; 		 else{
	.dbline 791
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 792
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 793
; 			  }
	.dbline 794
; 		 break;
	xjmp L144
L227:
	.dbline 797
; 
; 	 case SET2_SDI34:
; 		 if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L228
	lds R24,_audio_source_max
	cpi R24,5
	brne L228
	.dbline 797
	.dbline 798
; 		 	  source = SET2_SDI12;
	ldi R24,18
	sts _source,R24
	.dbline 799
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 800
; 			  }
	xjmp L144
L228:
	.dbline 801
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L230
	.dbline 801
	.dbline 802
; 		 	  source = SET2_AES110;
	ldi R24,17
	sts _source,R24
	.dbline 803
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 804
; 			  }
	xjmp L144
L230:
	.dbline 805
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L232
	.dbline 805
	.dbline 806
; 		 	  source = SET2_AES75;
	ldi R24,16
	sts _source,R24
	.dbline 807
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 808
; 			  }
	xjmp L144
L232:
	.dbline 809
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L234
	lds R24,_analog_available
	cpi R24,1
	brne L234
	.dbline 809
	.dbline 810
; 		 	  source = SET2_ANALOG;
	ldi R24,15
	sts _source,R24
	.dbline 811
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 812
; 			  }
	xjmp L144
L234:
	.dbline 813
; 		 else{
	.dbline 814
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 815
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 816
; 			  }
	.dbline 817
; 		 break;
	xjmp L144
L236:
	.dbline 820
; 
; 	 case SET3_ANALOG:
; 		 if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L237
	lds R24,_audio_source_max
	cpi R24,5
	brne L237
	.dbline 820
	.dbline 821
; 		 	  source = SET2_SDI34;
	ldi R24,19
	sts _source,R24
	.dbline 822
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 823
; 			  }
	xjmp L144
L237:
	.dbline 824
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L239
	lds R24,_audio_source_max
	cpi R24,5
	brne L239
	.dbline 824
	.dbline 825
; 		 	  source = SET2_SDI12;
	ldi R24,18
	sts _source,R24
	.dbline 826
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 827
; 			  }
	xjmp L144
L239:
	.dbline 828
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L241
	.dbline 828
	.dbline 829
; 		 	  source = SET2_AES110;
	ldi R24,17
	sts _source,R24
	.dbline 830
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 831
; 			  }
	xjmp L144
L241:
	.dbline 832
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L243
	.dbline 832
	.dbline 833
; 		 	  source = SET2_AES75;
	ldi R24,16
	sts _source,R24
	.dbline 834
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 835
; 			  }
	xjmp L144
L243:
	.dbline 836
; 		 else{
	.dbline 837
; 		 	  source = SET2_ANALOG;
	ldi R24,15
	sts _source,R24
	.dbline 838
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 839
; 			  }
	.dbline 840
; 		 break;
	xjmp L144
L245:
	.dbline 843
; 
; 	 case SET3_AES75:
; 		 if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L246
	lds R24,_analog_available
	cpi R24,1
	brne L246
	.dbline 843
	.dbline 844
; 		 	  source = SET3_ANALOG;
	ldi R24,20
	sts _source,R24
	.dbline 845
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 846
; 			  }
	xjmp L144
L246:
	.dbline 847
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L248
	lds R24,_audio_source_max
	cpi R24,5
	brne L248
	.dbline 847
	.dbline 848
; 		 	  source = SET2_SDI34;
	ldi R24,19
	sts _source,R24
	.dbline 849
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 850
; 			  }
	xjmp L144
L248:
	.dbline 851
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L250
	lds R24,_audio_source_max
	cpi R24,5
	brne L250
	.dbline 851
	.dbline 852
; 		 	  source = SET2_SDI12;
	ldi R24,18
	sts _source,R24
	.dbline 853
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 854
; 			  }
	xjmp L144
L250:
	.dbline 855
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L252
	.dbline 855
	.dbline 856
; 		 	  source = SET2_AES110;
	ldi R24,17
	sts _source,R24
	.dbline 857
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 858
; 			  }
	xjmp L144
L252:
	.dbline 859
; 		 else{
	.dbline 860
; 		 	  source = SET2_AES75;
	ldi R24,16
	sts _source,R24
	.dbline 861
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 862
; 			  } 
	.dbline 863
; 		 break;
	xjmp L144
L254:
	.dbline 866
; 
; 	 case SET3_AES110:
; 		 if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L255
	.dbline 866
	.dbline 867
; 		 	 source = SET3_AES75;
	ldi R24,21
	sts _source,R24
	.dbline 868
; 			 mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 869
; 			 }
	xjmp L144
L255:
	.dbline 870
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L257
	lds R24,_analog_available
	cpi R24,1
	brne L257
	.dbline 870
	.dbline 871
; 		 	  source = SET3_ANALOG;
	ldi R24,20
	sts _source,R24
	.dbline 872
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 873
; 			  }
	xjmp L144
L257:
	.dbline 874
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L259
	lds R24,_audio_source_max
	cpi R24,5
	brne L259
	.dbline 874
	.dbline 875
; 		 	  source = SET2_SDI34;
	ldi R24,19
	sts _source,R24
	.dbline 876
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 877
; 			  }
	xjmp L144
L259:
	.dbline 878
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L261
	lds R24,_audio_source_max
	cpi R24,5
	brne L261
	.dbline 878
	.dbline 879
; 		 	  source = SET2_SDI12;
	ldi R24,18
	sts _source,R24
	.dbline 880
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 881
; 			  }
	xjmp L144
L261:
	.dbline 882
; 		 else{ 
	.dbline 883
; 		 	   source = SET2_AES110;
	ldi R24,17
	sts _source,R24
	.dbline 884
; 			   mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 885
; 			   }
	.dbline 886
; 		 break;
	xjmp L144
L263:
	.dbline 890
; 	
; 	 
; 	 case SET3_SDI12:
; 		 if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L264
	.dbline 890
	.dbline 891
; 		 	 source = SET3_AES110;
	ldi R24,22
	sts _source,R24
	.dbline 892
; 			 mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 893
; 			 }
	xjmp L144
L264:
	.dbline 894
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L266
	.dbline 894
	.dbline 895
; 		 	 source = SET3_AES75;
	ldi R24,21
	sts _source,R24
	.dbline 896
; 			 mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 897
; 			 }
	xjmp L144
L266:
	.dbline 898
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L268
	lds R24,_analog_available
	cpi R24,1
	brne L268
	.dbline 898
	.dbline 899
; 		 	  source = SET3_ANALOG;
	ldi R24,20
	sts _source,R24
	.dbline 900
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 901
; 			  }
	xjmp L144
L268:
	.dbline 902
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L270
	lds R24,_audio_source_max
	cpi R24,5
	brne L270
	.dbline 902
	.dbline 903
; 		 	  source = SET2_SDI34;
	ldi R24,19
	sts _source,R24
	.dbline 904
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 905
; 			  }
	xjmp L144
L270:
	.dbline 906
; 		 else{
	.dbline 907
; 		 	  source = SET2_SDI12;
	ldi R24,18
	sts _source,R24
	.dbline 908
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 909
; 			  }
	.dbline 910
; 		 break;
	xjmp L144
L272:
	.dbline 913
; 
; 	 case SET3_SDI34:
; 		 if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L273
	lds R24,_audio_source_max
	cpi R24,5
	brne L273
	.dbline 913
	.dbline 914
; 		 	  source = SET3_SDI12;
	ldi R24,23
	sts _source,R24
	.dbline 915
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 916
; 			  }
	xjmp L144
L273:
	.dbline 917
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L275
	.dbline 917
	.dbline 918
; 		 	  source = SET3_AES110;
	ldi R24,22
	sts _source,R24
	.dbline 919
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 920
; 			  }
	xjmp L144
L275:
	.dbline 921
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L277
	.dbline 921
	.dbline 922
; 		 	 source = SET3_AES75;
	ldi R24,21
	sts _source,R24
	.dbline 923
; 			 mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 924
; 			 }
	xjmp L144
L277:
	.dbline 925
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L279
	lds R24,_analog_available
	cpi R24,1
	brne L279
	.dbline 925
	.dbline 926
; 		 	  source = SET3_ANALOG;
	ldi R24,20
	sts _source,R24
	.dbline 927
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 928
; 			  }
	xjmp L144
L279:
	.dbline 929
; 		 else{
	.dbline 930
; 		 	  source = SET2_SDI34;
	ldi R24,19
	sts _source,R24
	.dbline 931
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 932
; 			  }
	.dbline 933
; 		 break;
	xjmp L144
L143:
	.dbline 937
	nop
	.dbline 938
L144:
	.dbline -2
L142:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e MODE5_TRANSLATE_PUSHBUTTONS _MODE5_TRANSLATE_PUSHBUTTONS fV
;          data1 -> R20
	.even
_MODE5_TRANSLATE_PUSHBUTTONS::
	xcall push_gset2
	mov R20,R16
	.dbline -1
	.dbline 942
; 		 
; 	 
; 	 default:
; 			NOP();
; 			}
; 	}
; /**************************************************************************/
; void MODE5_TRANSLATE_PUSHBUTTONS(unsigned char data1)
; {
	.dbline 943
	lds R24,_mode5_setup
	cpi R24,2
	breq L286
	cpi R24,1
	breq X12
	xjmp L284
X12:
L286:
	.dbline 943
;  if ((mode5_setup == SET2) || (mode5_setup == SET1)){
	.dbline 944
;  	if (input_refresh == YES){
	lds R24,_input_refresh
	cpi R24,1
	breq X13
	xjmp L285
X13:
	.dbline 944
	.dbline 945
;  	   switch (screen){
	lds R22,_screen
	clr R23
	cpi R22,11
	ldi R30,0
	cpc R23,R30
	brne X14
	xjmp L384
X14:
	cpi R22,12
	ldi R30,0
	cpc R23,R30
	brne X15
	xjmp L398
X15:
	ldi R24,12
	ldi R25,0
	cp R24,R22
	cpc R25,R23
	brlt L442
L441:
	cpi R22,1
	ldi R30,0
	cpc R23,R30
	breq L292
	cpi R22,3
	ldi R30,0
	cpc R23,R30
	brne X16
	xjmp L327
X16:
	xjmp L289
L442:
	cpi R22,100
	ldi R30,0
	cpc R23,R30
	brne X17
	xjmp L290
X17:
	cpi R22,101
	ldi R30,0
	cpc R23,R30
	brne X18
	xjmp L290
X18:
	cpi R22,102
	ldi R30,0
	cpc R23,R30
	brne X19
	xjmp L290
X19:
	cpi R22,103
	ldi R30,0
	cpc R23,R30
	brne X20
	xjmp L290
X20:
	cpi R22,104
	ldi R30,0
	cpc R23,R30
	brne X21
	xjmp L290
X21:
	xjmp L289
X6:
	.dbline 945
L292:
	.dbline 947
; 	   case SOURCE_SCREEN:			// different source inputs
; 		 activity_counter = 0;		//reset the counter for supplementary screens
	clr R2
	clr R3
	sts _activity_counter+1,R3
	sts _activity_counter,R2
	.dbline 949
; 		 
; 		 communication_mode = SOURCE_SCREEN;
	ldi R24,1
	sts _communication_mode,R24
	.dbline 951
; 		 
;  		 if ((data1 & 0x02) != 0){ 	// input 4
	sbrs R20,1
	rjmp L293
	.dbline 951
	.dbline 952
;  	   	 	refresh = YES;	   //you must update the screen to acknowledge the change
	sts _refresh,R24
	.dbline 954
; 		 
; 			preset = 0;
	sts _preset,R2
	.dbline 955
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 956
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 958
; 			
; 			if ((input & 0x40) == 0){
	sbrc R24,6
	rjmp L295
	.dbline 958
	.dbline 959
; 			   input |=  0x40;	 // turn on input 4
	ori R24,64
	sts _input,R24
	.dbline 960
; 			   input &= ~0x16;   // turn off input 1-3
	andi R24,233
	sts _input,R24
	.dbline 961
; 			   input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 962
; 			   s_input_number = NO4;
	sts _s_input_number,R24
	.dbline 966
; 			   //if ((source == SDI12) || (source == SDI34)){
; 			   //	  s_input_number = NO2;
; 				  
; 			}
L295:
	.dbline 967
; 		 }
L293:
	.dbline 969
;  		 
; 		 if ((data1 & 0x08) != 0){ 	// input 3
	sbrs R20,3
	rjmp L297
	.dbline 969
	.dbline 970
;  	   	 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 972
; 		 
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 973
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 974
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 976
; 			
; 			if ((input & 0x10) == 0){
	sbrc R24,4
	rjmp L299
	.dbline 976
	.dbline 977
; 			   input |= 0x10;	 // turn on input 3
	ori R24,16
	sts _input,R24
	.dbline 978
; 			   input &= ~0x46;	 // turn off input 1,2 and 4
	andi R24,185
	sts _input,R24
	.dbline 979
; 			   input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	.dbline 980
; 			   s_input_number = NO3;
	sts _s_input_number,R24
	.dbline 984
; 			   //if ((source == SDI12) || (source == SDI34)){
; 			   //	  s_input_number = NO1;
; 				  
; 			}
L299:
	.dbline 985
; 		  }
L297:
	.dbline 987
;  		 
; 		 if ((data1 & 0x20) != 0){ 	// input 2
	sbrs R20,5
	rjmp L301
	.dbline 987
	.dbline 988
; 		 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 990
; 		 
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 991
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 992
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 994
; 			
; 			if ((input & 0x04) == 0){
	sbrc R24,2
	rjmp L303
	.dbline 994
	.dbline 995
; 			   input |= 0x04;	 // turn on input 2
	ori R24,4
	sts _input,R24
	.dbline 996
; 			   input &= ~0x52;	 // turn off input 1,3 and 4
	andi R24,173
	sts _input,R24
	.dbline 997
; 			   input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	.dbline 998
; 			   s_input_number = NO2;
	sts _s_input_number,R24
	.dbline 1000
; 			   
; 			}
L303:
	.dbline 1001
; 		 }
L301:
	.dbline 1003
;  		 
; 		 if ((data1 & 0x40) != 0){ 	// input 1
	sbrs R20,6
	rjmp L305
	.dbline 1003
	.dbline 1004
; 		 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1006
; 		 
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1007
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 1008
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 1010
; 			
; 			if ((input & 0x02) == 0){
	sbrc R24,1
	rjmp L307
	.dbline 1010
	.dbline 1011
; 			   input |= 0x02;	 // turn on input 1
	ori R24,2
	sts _input,R24
	.dbline 1012
; 			   input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 1013
; 			   input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	.dbline 1014
; 			   s_input_number = NO1;
	sts _s_input_number,R24
	.dbline 1015
; 			}
L307:
	.dbline 1016
; 		 }
L305:
	.dbline 1020
;  		 
; 		 // PRESET CHANGES
; 		 
; 		 if (mode5_setup != SET1){
	lds R24,_mode5_setup
	cpi R24,1
	brne X22
	xjmp L309
X22:
	.dbline 1020
	.dbline 1021
; 			if ((data1 & 0x01) != 0){	 // preset D
	sbrs R20,0
	rjmp L311
	.dbline 1021
	.dbline 1022
; 		 	   screen = PRESET_SCREEN;	 //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1023
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1024
;  	   	 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1026
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	ldi R24,3
	sts _communication_mode,R24
	.dbline 1028
; 		 
; 		 	   if ((input & 0x80) == 0){
	lds R2,_input
	sbrc R2,7
	rjmp L313
	.dbline 1028
	.dbline 1029
; 			   	  input |=  0x80;	  	 // turn on preset D
	mov R24,R2
	ori R24,128
	sts _input,R24
	.dbline 1030
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 1031
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 1032
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1033
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 1034
; 			   	  }
L313:
	.dbline 1035
; 		 	}
L311:
	.dbline 1037
; 		 	
; 			if ((data1 & 0x04) != 0){ 	// preset C
	sbrs R20,2
	rjmp L315
	.dbline 1037
	.dbline 1038
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1039
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1041
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1043
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	ldi R24,3
	sts _communication_mode,R24
	.dbline 1045
; 		 
; 		 	   if ((input & 0x20) == 0){
	lds R2,_input
	sbrc R2,5
	rjmp L317
	.dbline 1045
	.dbline 1046
; 			   	  input |=  0x20;	  	 // turn on preset C
	mov R24,R2
	ori R24,32
	sts _input,R24
	.dbline 1047
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 1048
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 1049
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1050
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 1051
; 			   	  }
L317:
	.dbline 1052
; 		 	}
L315:
	.dbline 1054
; 		 	
; 			if ((data1 & 0x10) != 0){ 	// preset B
	sbrs R20,4
	rjmp L319
	.dbline 1054
	.dbline 1055
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1056
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1058
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1060
; 		 
; 		 	   communication_mode = PRESET_SCREEN;
	ldi R24,3
	sts _communication_mode,R24
	.dbline 1062
; 		 
; 		 	   if ((input & 0x08) == 0){
	lds R2,_input
	sbrc R2,3
	rjmp L321
	.dbline 1062
	.dbline 1063
; 			   	  input |=  0x08;	  	 // turn on preset B
	mov R24,R2
	ori R24,8
	sts _input,R24
	.dbline 1064
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 1065
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 1066
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1067
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 1068
; 			   	  }
L321:
	.dbline 1069
; 		 	}
L319:
	.dbline 1071
; 		 	
; 			if ((data1 & 0x80) != 0){ 	// preset A
	sbrs R20,7
	rjmp L323
	.dbline 1071
	.dbline 1072
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1073
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1075
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1077
; 		 
; 		 	   communication_mode = PRESET_SCREEN;
	ldi R24,3
	sts _communication_mode,R24
	.dbline 1079
; 		 
; 		 	   if ((input & 0x01) == 0){
	lds R2,_input
	sbrc R2,0
	rjmp L325
	.dbline 1079
	.dbline 1080
; 			   	  input |=  0x01;	  	 // turn on preset A
	mov R24,R2
	ori R24,1
	sts _input,R24
	.dbline 1081
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 1082
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 1083
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1084
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 1085
; 			   	  }
L325:
	.dbline 1086
; 		    }
L323:
	.dbline 1087
; 		   }
L309:
	.dbline 1089
; 		   
; 		 SAVE_INPUT_SOURCE_INFORMATION();
	xcall _SAVE_INPUT_SOURCE_INFORMATION
	.dbline 1090
; 		 PROCESS_AUDIO_SOURCE(source);
	lds R16,_source
	xcall _PROCESS_AUDIO_SOURCE
	.dbline 1092
; 		 
; 		 break;
	xjmp L290
L327:
	.dbline 1095
; 		 
; 	case PRESET_SCREEN:			// different mix inputs
; 		 activity_counter = 0;
	clr R2
	clr R3
	sts _activity_counter+1,R3
	sts _activity_counter,R2
	.dbline 1096
; 		 screen_display = PRESET_SCREEN;	 // display the source screen
	ldi R24,3
	sts _screen_display,R24
	.dbline 1099
;  		 //information_refresh = YES; // send preset information
; 		 
; 		 communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 1100
; 		 communication_monitor_counter = 0;
	sts _communication_monitor_counter+1,R3
	sts _communication_monitor_counter,R2
	.dbline 1102
; 		 
;  		 if ((data1 & 0x01) != 0){	 // preset D
	sbrs R20,0
	rjmp L328
	.dbline 1102
	.dbline 1103
; 		 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1104
; 		 	   screen = PRESET_SCREEN;	 //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1105
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1106
;  	   	 	   if (((input & 0x80) != 0) && (preset_selector == LEFT)){
	lds R2,_input
	sbrs R2,7
	rjmp L330
	lds R2,_preset_selector
	tst R2
	brne L330
	.dbline 1106
	.dbline 1107
; 			   	  input |=  0x80;	  	 // turn on preset D
	lds R24,_input
	ori R24,128
	sts _input,R24
	.dbline 1108
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 1109
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 1110
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1111
; 				  preset_selector = RIGHT;
	ldi R24,1
	sts _preset_selector,R24
	.dbline 1112
; 			   	  }
	xjmp L331
L330:
	.dbline 1113
; 			   else if (((input & 0x80) != 0) && (preset_selector == RIGHT)){
	lds R2,_input
	sbrs R2,7
	rjmp L332
	lds R24,_preset_selector
	cpi R24,1
	brne L332
	.dbline 1113
	.dbline 1114
; 			   	  input |=  0x80;	  	 // turn on preset D
	mov R24,R2
	ori R24,128
	sts _input,R24
	.dbline 1115
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 1116
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 1117
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1118
; 			   	  preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 1119
; 			 	  }
	xjmp L333
L332:
	.dbline 1120
; 			   else if (((input & 0x80) != 0) && (preset_selector == LEFT_AND_RIGHT)){
	lds R2,_input
	sbrs R2,7
	rjmp L334
	lds R24,_preset_selector
	cpi R24,2
	brne L334
	.dbline 1120
	.dbline 1121
; 			   	  input |=  0x80;	  	 // turn on preset D
	mov R24,R2
	ori R24,128
	sts _input,R24
	.dbline 1122
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 1123
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 1124
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1125
; 			   	  preset_selector = LEFT_PLUS_RIGHT;
	ldi R24,3
	sts _preset_selector,R24
	.dbline 1126
; 			 	  }
	xjmp L335
L334:
	.dbline 1127
; 			   else if (((input & 0x80) != 0) && (preset_selector == LEFT_PLUS_RIGHT)){
	lds R2,_input
	sbrs R2,7
	rjmp L336
	lds R24,_preset_selector
	cpi R24,3
	brne L336
	.dbline 1127
	.dbline 1128
; 			   	  input &= ~0x80;		// turn off preset D
	mov R24,R2
	andi R24,127
	sts _input,R24
	.dbline 1129
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1130
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 1131
; 				  preset_selector = LEFT_AND_RIGHT_OFF;
	ldi R24,255
	sts _preset_selector,R24
	.dbline 1132
; 			   	  }
	xjmp L337
L336:
	.dbline 1133
; 			   else{
	.dbline 1134
; 			   	  input |=  0x80;	  	 // turn on preset D
	lds R24,_input
	ori R24,128
	sts _input,R24
	.dbline 1135
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 1136
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 1137
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1138
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 1139
; 			   	  }
L337:
L335:
L333:
L331:
	.dbline 1140
; 		 	}
L328:
	.dbline 1141
; 		 	if ((data1 & 0x04) != 0){ 	// preset C
	sbrs R20,2
	rjmp L338
	.dbline 1141
	.dbline 1142
;  	   	 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1143
; 		 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1144
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1146
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   if (((input & 0x20) != 0) && (preset_selector == LEFT)){
	lds R2,_input
	sbrs R2,5
	rjmp L340
	lds R2,_preset_selector
	tst R2
	brne L340
	.dbline 1146
	.dbline 1147
; 			   	  input |=  0x20;	  	 // turn on preset C
	lds R24,_input
	ori R24,32
	sts _input,R24
	.dbline 1148
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 1149
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 1150
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1151
; 				  preset_selector = RIGHT;
	ldi R24,1
	sts _preset_selector,R24
	.dbline 1152
; 			   	  }
	xjmp L341
L340:
	.dbline 1153
; 			   else if (((input & 0x20) != 0) && (preset_selector == RIGHT)){
	lds R2,_input
	sbrs R2,5
	rjmp L342
	lds R24,_preset_selector
	cpi R24,1
	brne L342
	.dbline 1153
	.dbline 1154
; 			   	  input |=  0x20;	  	 // turn on preset C
	mov R24,R2
	ori R24,32
	sts _input,R24
	.dbline 1155
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 1156
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 1157
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1158
; 				  preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 1159
; 			   	  }
	xjmp L343
L342:
	.dbline 1160
; 			   else if (((input & 0x20) != 0) && (preset_selector == LEFT_AND_RIGHT)){
	lds R2,_input
	sbrs R2,5
	rjmp L344
	lds R24,_preset_selector
	cpi R24,2
	brne L344
	.dbline 1160
	.dbline 1161
; 			   	  input |=  0x20;	  	 // turn on preset C
	mov R24,R2
	ori R24,32
	sts _input,R24
	.dbline 1162
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 1163
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 1164
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1165
; 				  preset_selector = LEFT_PLUS_RIGHT;
	ldi R24,3
	sts _preset_selector,R24
	.dbline 1166
; 			   	  }
	xjmp L345
L344:
	.dbline 1167
; 			   else if (((input & 0x20) != 0) && (preset_selector == LEFT_PLUS_RIGHT)){
	lds R2,_input
	sbrs R2,5
	rjmp L346
	lds R24,_preset_selector
	cpi R24,3
	brne L346
	.dbline 1167
	.dbline 1168
; 			   	  input &= ~0x20;		// turn off preset C
	mov R24,R2
	andi R24,223
	sts _input,R24
	.dbline 1169
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1170
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 1171
; 				  preset_selector = LEFT_AND_RIGHT_OFF;
	ldi R24,255
	sts _preset_selector,R24
	.dbline 1172
; 			   	  }
	xjmp L347
L346:
	.dbline 1173
; 			   else{
	.dbline 1174
; 			   	  input |=  0x20;	  	 // turn on preset C
	lds R24,_input
	ori R24,32
	sts _input,R24
	.dbline 1175
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 1176
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 1177
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1178
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 1179
; 			   	  }
L347:
L345:
L343:
L341:
	.dbline 1180
; 		 	}
L338:
	.dbline 1181
; 		 	if ((data1 & 0x10) != 0){ 	// preset B
	sbrs R20,4
	rjmp L348
	.dbline 1181
	.dbline 1182
;  	   	 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1183
; 		 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1184
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1186
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   if (((input & 0x08) != 0) && (preset_selector == LEFT)){
	lds R2,_input
	sbrs R2,3
	rjmp L350
	lds R2,_preset_selector
	tst R2
	brne L350
	.dbline 1186
	.dbline 1187
; 			   	  input |=  0x08;	  	 // turn on preset B
	lds R24,_input
	ori R24,8
	sts _input,R24
	.dbline 1188
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 1189
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 1190
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1191
; 				  preset_selector = RIGHT;
	ldi R24,1
	sts _preset_selector,R24
	.dbline 1192
; 			   	  }
	xjmp L351
L350:
	.dbline 1193
; 			   else if (((input & 0x08) != 0) && (preset_selector == RIGHT)){
	lds R2,_input
	sbrs R2,3
	rjmp L352
	lds R24,_preset_selector
	cpi R24,1
	brne L352
	.dbline 1193
	.dbline 1194
; 			   	  input |=  0x08;	  	 // turn on preset B
	mov R24,R2
	ori R24,8
	sts _input,R24
	.dbline 1195
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 1196
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 1197
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1198
; 				  preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 1199
; 			   	  }
	xjmp L353
L352:
	.dbline 1200
; 			   else if (((input & 0x08) != 0) && (preset_selector == LEFT_AND_RIGHT)){
	lds R2,_input
	sbrs R2,3
	rjmp L354
	lds R24,_preset_selector
	cpi R24,2
	brne L354
	.dbline 1200
	.dbline 1201
; 			   	  input |=  0x08;	  	 // turn on preset B
	mov R24,R2
	ori R24,8
	sts _input,R24
	.dbline 1202
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 1203
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 1204
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1205
; 				  preset_selector = LEFT_PLUS_RIGHT;
	ldi R24,3
	sts _preset_selector,R24
	.dbline 1206
; 			   	  }
	xjmp L355
L354:
	.dbline 1207
; 			   else if (((input & 0x08) != 0) && (preset_selector == LEFT_PLUS_RIGHT)){
	lds R2,_input
	sbrs R2,3
	rjmp L356
	lds R24,_preset_selector
	cpi R24,3
	brne L356
	.dbline 1207
	.dbline 1208
; 			   	  input &= ~0x08;		// turn off preset B
	mov R24,R2
	andi R24,247
	sts _input,R24
	.dbline 1209
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1210
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 1211
; 				  preset_selector = LEFT_AND_RIGHT_OFF;
	ldi R24,255
	sts _preset_selector,R24
	.dbline 1212
; 			   	  }
	xjmp L357
L356:
	.dbline 1213
; 			   else{
	.dbline 1214
; 			   	  input |=  0x08;	  	 // turn on preset B
	lds R24,_input
	ori R24,8
	sts _input,R24
	.dbline 1215
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 1216
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 1217
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1218
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 1219
; 			   	  }
L357:
L355:
L353:
L351:
	.dbline 1220
; 		 	}
L348:
	.dbline 1221
; 		 	if ((data1 & 0x80) != 0){ 	// preset A
	sbrs R20,7
	rjmp L358
	.dbline 1221
	.dbline 1222
;  	   	 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1223
; 		 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1224
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1226
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   if (((input & 0x01) != 0) && (preset_selector == LEFT)){
	lds R2,_input
	sbrs R2,0
	rjmp L360
	lds R2,_preset_selector
	tst R2
	brne L360
	.dbline 1226
	.dbline 1227
; 			   	  input |=  0x01;	  	 // turn on preset A
	lds R24,_input
	ori R24,1
	sts _input,R24
	.dbline 1228
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 1229
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 1230
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1231
; 				  preset_selector = RIGHT;
	ldi R24,1
	sts _preset_selector,R24
	.dbline 1232
; 			   	  }
	xjmp L361
L360:
	.dbline 1233
; 			   else if (((input & 0x01) != 0) && (preset_selector == RIGHT)){
	lds R2,_input
	sbrs R2,0
	rjmp L362
	lds R24,_preset_selector
	cpi R24,1
	brne L362
	.dbline 1233
	.dbline 1234
; 			   	  input |=  0x01;	  	 // turn on preset A
	mov R24,R2
	ori R24,1
	sts _input,R24
	.dbline 1235
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 1236
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 1237
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1238
; 				  preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 1239
; 			   	  }
	xjmp L363
L362:
	.dbline 1240
; 			   else if (((input & 0x01) != 0) && (preset_selector == LEFT_AND_RIGHT)){
	lds R2,_input
	sbrs R2,0
	rjmp L364
	lds R24,_preset_selector
	cpi R24,2
	brne L364
	.dbline 1240
	.dbline 1241
; 			   	  input |=  0x01;	  	 // turn on preset A
	mov R24,R2
	ori R24,1
	sts _input,R24
	.dbline 1242
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 1243
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 1244
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1245
; 				  preset_selector = LEFT_PLUS_RIGHT;
	ldi R24,3
	sts _preset_selector,R24
	.dbline 1246
; 			   	  }
	xjmp L365
L364:
	.dbline 1247
; 			   else if (((input & 0x01) != 0) && (preset_selector == LEFT_PLUS_RIGHT)){
	lds R2,_input
	sbrs R2,0
	rjmp L366
	lds R24,_preset_selector
	cpi R24,3
	brne L366
	.dbline 1247
	.dbline 1248
; 			   	  input &= ~0x01;		// turn off preset A
	mov R24,R2
	andi R24,254
	sts _input,R24
	.dbline 1249
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1250
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 1251
; 				  preset_selector = LEFT_AND_RIGHT_OFF;
	ldi R24,255
	sts _preset_selector,R24
	.dbline 1252
; 			   	  }
	xjmp L367
L366:
	.dbline 1253
; 			   else{
	.dbline 1254
; 			   	  input |=  0x01;	  	 // turn on preset A
	lds R24,_input
	ori R24,1
	sts _input,R24
	.dbline 1255
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 1256
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 1257
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1258
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 1259
; 			   	  }
L367:
L365:
L363:
L361:
	.dbline 1260
; 		    }
L358:
	.dbline 1264
; 		 
; 		 // SOURCE CHANGES
; 		 
; 		 if ((data1 & 0x02) != 0){ 	// input 4
	sbrs R20,1
	rjmp L368
	.dbline 1264
	.dbline 1266
;  	   	 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 1267
; 		 	screen_display = INFORMATION_SCREEN;	 // display the source screen
	sts _screen_display,R2
	.dbline 1268
; 		 	preset = 0;
	sts _preset,R2
	.dbline 1269
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 1270
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 1271
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1273
; 		 
; 		 	communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 1275
; 		 
; 			if ((input & 0x40) == 0){
	lds R2,_input
	sbrc R2,6
	rjmp L370
	.dbline 1275
	.dbline 1276
; 			   input |=  0x40;	 // turn on input 4
	mov R24,R2
	ori R24,64
	sts _input,R24
	.dbline 1277
; 			   input &= ~0x16;   // turn off input 1-3
	andi R24,233
	sts _input,R24
	.dbline 1278
; 			   input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 1279
; 			   s_input_number = NO4;
	sts _s_input_number,R24
	.dbline 1280
; 			   }
L370:
	.dbline 1281
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 1282
; 		 }
L368:
	.dbline 1283
; 		 if ((data1 & 0x08) != 0){ 	// input 3
	sbrs R20,3
	rjmp L372
	.dbline 1283
	.dbline 1285
;  	   	 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 1286
; 		 	screen_display = INFORMATION_SCREEN;	 // display the source screen
	sts _screen_display,R2
	.dbline 1287
; 		 	preset = 0;
	sts _preset,R2
	.dbline 1288
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 1289
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 1290
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1292
; 		 
; 		 	communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 1294
; 		 
; 			if ((input & 0x10) == 0){
	lds R2,_input
	sbrc R2,4
	rjmp L374
	.dbline 1294
	.dbline 1295
; 			   input |= 0x10;	 // turn on input 3
	mov R24,R2
	ori R24,16
	sts _input,R24
	.dbline 1296
; 			   input &= ~0x46;	 // turn off input 1,2 and 4
	andi R24,185
	sts _input,R24
	.dbline 1297
; 			   input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	.dbline 1298
; 			   s_input_number = NO3;
	sts _s_input_number,R24
	.dbline 1299
; 			   }
L374:
	.dbline 1300
; 		  PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 1301
; 		 }
L372:
	.dbline 1302
;  		 if ((data1 & 0x20) != 0){ 	// input 2
	sbrs R20,5
	rjmp L376
	.dbline 1302
	.dbline 1304
; 		 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 1305
; 		 	screen_display = INFORMATION_SCREEN;	 // display the source screen
	sts _screen_display,R2
	.dbline 1306
; 		 	preset = 0;
	sts _preset,R2
	.dbline 1307
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 1308
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 1309
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1311
; 		    
; 			communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 1313
; 		 
; 			if ((input & 0x04) == 0){
	lds R2,_input
	sbrc R2,2
	rjmp L378
	.dbline 1313
	.dbline 1314
; 			   input |= 0x04;	 // turn on input 2
	mov R24,R2
	ori R24,4
	sts _input,R24
	.dbline 1315
; 			   input &= ~0x52;	 // turn off input 1,3 and 4
	andi R24,173
	sts _input,R24
	.dbline 1316
; 			   input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	.dbline 1317
; 			   s_input_number = NO2;
	sts _s_input_number,R24
	.dbline 1318
; 			   }
L378:
	.dbline 1319
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 1320
; 		 }
L376:
	.dbline 1321
;  		 if ((data1 & 0x40) != 0){ 	// input 1
	sbrs R20,6
	rjmp L380
	.dbline 1321
	.dbline 1323
; 		 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		    screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 1324
; 		 	screen_display = INFORMATION_SCREEN;	 // display the source screen
	sts _screen_display,R2
	.dbline 1325
; 		 	preset = 0;
	sts _preset,R2
	.dbline 1326
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 1327
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 1328
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1330
; 		 
; 		    communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 1332
; 		 
; 			if ((input & 0x02) == 0){
	lds R2,_input
	sbrc R2,1
	rjmp L382
	.dbline 1332
	.dbline 1333
; 			   input |= 0x02;	 // turn on input 1
	mov R24,R2
	ori R24,2
	sts _input,R24
	.dbline 1334
; 			   input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 1335
; 			   input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	.dbline 1336
; 			   s_input_number = NO1;
	sts _s_input_number,R24
	.dbline 1337
; 			   }
L382:
	.dbline 1338
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 1339
; 		 }
L380:
	.dbline 1340
; 		 SAVE_INPUT_SOURCE_INFORMATION();
	xcall _SAVE_INPUT_SOURCE_INFORMATION
	.dbline 1341
; 	  	 PROCESS_AUDIO_SOURCE(source);
	lds R16,_source
	xcall _PROCESS_AUDIO_SOURCE
	.dbline 1343
; 		 
; 		 break;
	xjmp L290
L384:
	.dbline 1346
; 	
; 	case LEFT_MIX_SCREEN:
; 		 refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1348
; 		 
; 		 communication_mode = LEFT_MIX_SCREEN;
	ldi R24,11
	sts _communication_mode,R24
	.dbline 1350
; 		 
; 		 if (preset_index == PRESETA){
	lds R2,_preset_index
	tst R2
	brne L385
	.dbline 1350
	.dbline 1351
; 			STORE_MIX_CHANNELS_VALUESA_L(data1);
	mov R16,R20
	xcall _STORE_MIX_CHANNELS_VALUESA_L
	.dbline 1352
; 			REFRESH_MIX_OUTPUT_LEDSA_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSA_L
	.dbline 1353
; 			command1 = mix_channelsA_Ldata;
	lds R2,_mix_channelsA_Ldata
	sts _command1,R2
	.dbline 1354
; 			}
L385:
	.dbline 1356
; 		 
; 		 if (preset_index == PRESETB){
	lds R24,_preset_index
	cpi R24,1
	brne L387
	.dbline 1356
	.dbline 1357
; 		 	STORE_MIX_CHANNELS_VALUESB_L(data1);
	mov R16,R20
	xcall _STORE_MIX_CHANNELS_VALUESB_L
	.dbline 1358
; 			REFRESH_MIX_OUTPUT_LEDSB_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSB_L
	.dbline 1359
; 			command1 = mix_channelsB_Ldata;
	lds R2,_mix_channelsB_Ldata
	sts _command1,R2
	.dbline 1360
; 			}
L387:
	.dbline 1362
; 		 
; 		 if (preset_index == PRESETC){
	lds R24,_preset_index
	cpi R24,2
	brne L389
	.dbline 1362
	.dbline 1363
; 		 	STORE_MIX_CHANNELS_VALUESC_L(data1);
	mov R16,R20
	xcall _STORE_MIX_CHANNELS_VALUESC_L
	.dbline 1364
; 			REFRESH_MIX_OUTPUT_LEDSC_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSC_L
	.dbline 1365
; 			command1 = mix_channelsC_Ldata;
	lds R2,_mix_channelsC_Ldata
	sts _command1,R2
	.dbline 1366
; 			}
L389:
	.dbline 1368
; 		 
; 		 if (preset_index == PRESETD){
	lds R24,_preset_index
	cpi R24,3
	brne L391
	.dbline 1368
	.dbline 1369
; 		 	STORE_MIX_CHANNELS_VALUESD_L(data1);
	mov R16,R20
	xcall _STORE_MIX_CHANNELS_VALUESD_L
	.dbline 1370
; 			REFRESH_MIX_OUTPUT_LEDSD_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSD_L
	.dbline 1371
; 			command1 = mix_channelsD_Ldata;
	lds R2,_mix_channelsD_Ldata
	sts _command1,R2
	.dbline 1372
; 			}
L391:
	.dbline 1374
; 			
; 		 user_change = YES;		   // do not show the MIX SETUP window
	ldi R24,1
	sts _user_change,R24
	.dbline 1376
; 		 		  
; 		 break;
	xjmp L290
X7:
	.dbline 1380
; 	
; 	case SETUP_SCREEN:
; 		 // if in SETUP the pushbuttons will do nothing
; 		 break;
	.dbline 1384
; 	
; 	case SYSTEM_SETUP_SCREEN:
; 		 // if in SYSTEM SETUP the pushbuttons will do nothing
; 		 break;
	.dbline 1388
; 	
; 	case ASSIGN_SETUP_SCREEN:
; 		 // if in ASSIGN SETUP the pushbuttons will do nothing
; 		 break;
	.dbline 1392
; 		 
; 	case VERSION_SCREEN:
; 		 // if in VERSION the pushbuttons will do nothing
; 		 break;
	.dbline 1396
; 	
; 	case INPUT_SCREEN:
; 		 // if in INPUT the pushbuttons will do nothing
; 		 break;
L398:
	.dbline 1399
; 		 	 
; 	case RIGHT_MIX_SCREEN:
; 		 refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1401
; 		 
; 		 communication_mode = RIGHT_MIX_SCREEN;
	ldi R24,12
	sts _communication_mode,R24
	.dbline 1403
; 		 
; 		 if (preset_index == PRESETA){
	lds R2,_preset_index
	tst R2
	brne L399
	.dbline 1403
	.dbline 1404
; 			STORE_MIX_CHANNELS_VALUESA_R(data1);
	mov R16,R20
	xcall _STORE_MIX_CHANNELS_VALUESA_R
	.dbline 1405
; 			REFRESH_MIX_OUTPUT_LEDSA_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSA_R
	.dbline 1406
; 			command2 = mix_channelsA_Rdata;
	lds R2,_mix_channelsA_Rdata
	sts _command2,R2
	.dbline 1407
; 			}
L399:
	.dbline 1408
; 		 if (preset_index == PRESETB){
	lds R24,_preset_index
	cpi R24,1
	brne L401
	.dbline 1408
	.dbline 1409
; 		    STORE_MIX_CHANNELS_VALUESB_R(data1);
	mov R16,R20
	xcall _STORE_MIX_CHANNELS_VALUESB_R
	.dbline 1410
; 			REFRESH_MIX_OUTPUT_LEDSB_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSB_R
	.dbline 1411
; 			command2 = mix_channelsB_Rdata;
	lds R2,_mix_channelsB_Rdata
	sts _command2,R2
	.dbline 1412
; 			}
L401:
	.dbline 1413
; 		 if (preset_index == PRESETC){
	lds R24,_preset_index
	cpi R24,2
	brne L403
	.dbline 1413
	.dbline 1414
; 		 	STORE_MIX_CHANNELS_VALUESC_R(data1);
	mov R16,R20
	xcall _STORE_MIX_CHANNELS_VALUESC_R
	.dbline 1415
; 			REFRESH_MIX_OUTPUT_LEDSC_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSC_R
	.dbline 1416
; 			command2 = mix_channelsC_Rdata;
	lds R2,_mix_channelsC_Rdata
	sts _command2,R2
	.dbline 1417
; 			}
L403:
	.dbline 1418
; 		 if (preset_index == PRESETD){
	lds R24,_preset_index
	cpi R24,3
	brne L405
	.dbline 1418
	.dbline 1419
; 		 	STORE_MIX_CHANNELS_VALUESD_R(data1);
	mov R16,R20
	xcall _STORE_MIX_CHANNELS_VALUESD_R
	.dbline 1420
; 			REFRESH_MIX_OUTPUT_LEDSD_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSD_R
	.dbline 1421
; 			command2 = mix_channelsD_Rdata;
	lds R2,_mix_channelsD_Rdata
	sts _command2,R2
	.dbline 1422
; 			}
L405:
	.dbline 1424
; 			
; 		 user_change = YES;		   // do not show the MIX SETUP window
	ldi R24,1
	sts _user_change,R24
	.dbline 1426
; 		 		  
; 		 break;
	xjmp L290
L289:
	.dbline 1430
; 		 
; 	default:			// different source inputs
;  		 //refresh = YES;	   //you must update the screen to acknowledge the change
; 		 PROCESS_AUDIO_SOURCE(source);
	lds R16,_source
	xcall _PROCESS_AUDIO_SOURCE
	.dbline 1431
; 		 activity_counter = 0;		//reset the counter for supplementary screens
	clr R2
	clr R3
	sts _activity_counter+1,R3
	sts _activity_counter,R2
	.dbline 1433
; 
; 		 communication_monitor_counter = 0;
	sts _communication_monitor_counter+1,R3
	sts _communication_monitor_counter,R2
	.dbline 1435
; 		 		   
; 		 if (mode5_setup != SET1){
	lds R24,_mode5_setup
	cpi R24,1
	brne X23
	xjmp L407
X23:
	.dbline 1435
	.dbline 1436
; 			if ((data1 & 0x01) != 0){	 // preset D
	sbrs R20,0
	rjmp L409
	.dbline 1436
	.dbline 1437
; 		 	   screen = PRESET_SCREEN;	 //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1438
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1440
;  	   	 	   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 1442
; 		 
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1443
; 		 	   if ((input & 0x80) == 0){
	lds R2,_input
	sbrc R2,7
	rjmp L411
	.dbline 1443
	.dbline 1444
; 			   	  input |=  0x80;	  	 // turn on preset D
	mov R24,R2
	ori R24,128
	sts _input,R24
	.dbline 1445
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 1446
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 1447
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1448
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 1449
; 			   	  }
L411:
	.dbline 1450
; 		 	}
L409:
	.dbline 1451
; 		 	if ((data1 & 0x04) != 0){ 	// preset C
	sbrs R20,2
	rjmp L413
	.dbline 1451
	.dbline 1452
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1453
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1456
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 1458
; 		 			   
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1459
; 		 	   if ((input & 0x20) == 0){
	lds R2,_input
	sbrc R2,5
	rjmp L415
	.dbline 1459
	.dbline 1460
; 			   	  input |=  0x20;	  	 // turn on preset C
	mov R24,R2
	ori R24,32
	sts _input,R24
	.dbline 1461
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 1462
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 1463
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1464
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 1465
; 			   	  }
L415:
	.dbline 1466
; 		 	}
L413:
	.dbline 1467
; 		 	if ((data1 & 0x10) != 0){ 	// preset B
	sbrs R20,4
	rjmp L417
	.dbline 1467
	.dbline 1468
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1469
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1472
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 1474
; 		 
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1475
; 		 	   if ((input & 0x08) == 0){
	lds R2,_input
	sbrc R2,3
	rjmp L419
	.dbline 1475
	.dbline 1476
; 			   	  input |=  0x08;	  	 // turn on preset B
	mov R24,R2
	ori R24,8
	sts _input,R24
	.dbline 1477
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 1478
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 1479
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1480
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 1481
; 			   	  }
L419:
	.dbline 1482
; 		 	}
L417:
	.dbline 1483
; 		 	if ((data1 & 0x80) != 0){ 	// preset A
	sbrs R20,7
	rjmp L421
	.dbline 1483
	.dbline 1484
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1485
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1488
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 1490
; 		 
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1491
; 		 	   if ((input & 0x01) == 0){
	lds R2,_input
	sbrc R2,0
	rjmp L423
	.dbline 1491
	.dbline 1492
; 			   	  input |=  0x01;	  	 // turn on preset A
	mov R24,R2
	ori R24,1
	sts _input,R24
	.dbline 1493
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 1494
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 1495
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1496
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 1497
; 			   	  }
L423:
	.dbline 1498
; 		    }
L421:
	.dbline 1499
;  		  }
L407:
	.dbline 1501
; 		  
; 		 if ((data1 & 0x02) != 0){ 	// input 4
	sbrs R20,1
	rjmp L425
	.dbline 1501
	.dbline 1502
;  	   	 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
	ldi R24,9999
	ldi R25,39
	sts _activity_counter+1,R25
	sts _activity_counter,R24
	.dbline 1505
; 		 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	//screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1506
; 		 	input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 1507
; 			preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 1508
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1510
; 		 	
; 			communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 1512
; 		    
; 			if ((input & 0x40) == 0){
	lds R2,_input
	sbrc R2,6
	rjmp L427
	.dbline 1512
	.dbline 1513
; 			   input |=  0x40;	 // turn on input 4
	mov R24,R2
	ori R24,64
	sts _input,R24
	.dbline 1514
; 			   input &= ~0x16;   // turn off input 1-3
	andi R24,233
	sts _input,R24
	.dbline 1515
; 			   input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 1516
; 			   s_input_number = NO4;
	sts _s_input_number,R24
	.dbline 1517
; 			   }
L427:
	.dbline 1518
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 1519
; 		 }
L425:
	.dbline 1520
; 		 if ((data1 & 0x08) != 0){ 	// input 3
	sbrs R20,3
	rjmp L429
	.dbline 1520
	.dbline 1521
;  	   	 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
	ldi R24,9999
	ldi R25,39
	sts _activity_counter+1,R25
	sts _activity_counter,R24
	.dbline 1523
; 		 	
; 			communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 1527
; 						
; 			//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	//screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1528
; 		 	input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 1529
; 			preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 1530
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1531
; 		 	if ((input & 0x10) == 0){
	lds R2,_input
	sbrc R2,4
	rjmp L431
	.dbline 1531
	.dbline 1532
; 			   input |= 0x10;	 // turn on input 3
	mov R24,R2
	ori R24,16
	sts _input,R24
	.dbline 1533
; 			   input &= ~0x46;	 // turn off input 1,2 and 4
	andi R24,185
	sts _input,R24
	.dbline 1534
; 			   input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	.dbline 1535
; 			   s_input_number = NO3;
	sts _s_input_number,R24
	.dbline 1536
; 			   }
L431:
	.dbline 1537
; 		  PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 1538
; 		 }
L429:
	.dbline 1539
;  		 if ((data1 & 0x20) != 0){ 	// input 2
	sbrs R20,5
	rjmp L433
	.dbline 1539
	.dbline 1540
; 		 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
	ldi R24,9999
	ldi R25,39
	sts _activity_counter+1,R25
	sts _activity_counter,R24
	.dbline 1542
; 		 	
; 			communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 1546
; 			
; 			//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	//screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1547
; 		 	input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 1548
; 			preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 1549
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1550
; 		 	if ((input & 0x04) == 0){
	lds R2,_input
	sbrc R2,2
	rjmp L435
	.dbline 1550
	.dbline 1551
; 			   input |= 0x04;	 // turn on input 2
	mov R24,R2
	ori R24,4
	sts _input,R24
	.dbline 1552
; 			   input &= ~0x52;	 // turn off input 1,3 and 4
	andi R24,173
	sts _input,R24
	.dbline 1553
; 			   input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	.dbline 1554
; 			   s_input_number = NO2;
	sts _s_input_number,R24
	.dbline 1555
; 			   }
L435:
	.dbline 1556
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 1557
; 		 }
L433:
	.dbline 1558
;  		 if ((data1 & 0x40) != 0){ 	// input 1
	sbrs R20,6
	rjmp L437
	.dbline 1558
	.dbline 1559
; 		 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
	ldi R24,9999
	ldi R25,39
	sts _activity_counter+1,R25
	sts _activity_counter,R24
	.dbline 1561
; 		 	
; 			communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 1565
; 			
; 			//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		    //screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1566
; 		 	input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 1567
; 			preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 1568
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1569
; 		    if ((input & 0x02) == 0){
	lds R2,_input
	sbrc R2,1
	rjmp L439
	.dbline 1569
	.dbline 1570
; 			   input |= 0x02;	 // turn on input 1
	mov R24,R2
	ori R24,2
	sts _input,R24
	.dbline 1571
; 			   input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 1572
; 			   input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	.dbline 1573
; 			   s_input_number = NO1;
	sts _s_input_number,R24
	.dbline 1574
; 			   }
L439:
	.dbline 1575
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 1576
; 		 }
L437:
	.dbline 1577
; 	  SAVE_INPUT_SOURCE_INFORMATION();
	xcall _SAVE_INPUT_SOURCE_INFORMATION
	.dbline 1578
; 	  PROCESS_AUDIO_SOURCE(source);
	lds R16,_source
	xcall _PROCESS_AUDIO_SOURCE
	.dbline 1579
; 	  }
L290:
	.dbline 1580
;  	 PORTA = OUTPUT_LEDS(input, 0xFF);
	ldi R18,255
	lds R16,_input
	xcall _OUTPUT_LEDS
	out 0x1b,R16
	.dbline 1581
; 	 input_refresh = NO;
	clr R2
	sts _input_refresh,R2
	.dbline 1582
;  	 }
	.dbline 1583
;    }
	xjmp L285
L284:
	.dbline 1585
;   
;  else if (mode5_setup == SET1){
	lds R24,_mode5_setup
	cpi R24,1
	breq X24
	xjmp L443
X24:
	.dbline 1585
	.dbline 1586
;   if (input_refresh == YES){
	lds R24,_input_refresh
	cpi R24,1
	breq X25
	xjmp L445
X25:
	.dbline 1586
	.dbline 1587
;  	switch (screen){
	lds R22,_screen
	clr R23
	cpi R22,11
	ldi R30,0
	cpc R23,R30
	brne X26
	xjmp L516
X26:
	cpi R22,12
	ldi R30,0
	cpc R23,R30
	brne X27
	xjmp L530
X27:
	ldi R24,12
	ldi R25,0
	cp R24,R22
	cpc R25,R23
	brlt L574
L573:
	cpi R22,1
	ldi R30,0
	cpc R23,R30
	breq L450
	cpi R22,3
	ldi R30,0
	cpc R23,R30
	brne X28
	xjmp L483
X28:
	xjmp L447
L574:
	cpi R22,100
	ldi R30,0
	cpc R23,R30
	brne X29
	xjmp L448
X29:
	cpi R22,101
	ldi R30,0
	cpc R23,R30
	brne X30
	xjmp L448
X30:
	cpi R22,102
	ldi R30,0
	cpc R23,R30
	brne X31
	xjmp L448
X31:
	cpi R22,103
	ldi R30,0
	cpc R23,R30
	brne X32
	xjmp L448
X32:
	cpi R22,104
	ldi R30,0
	cpc R23,R30
	brne X33
	xjmp L448
X33:
	xjmp L447
X8:
	.dbline 1587
L450:
	.dbline 1590
; 	case SOURCE_SCREEN:			// different source inputs
; 		 //screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 activity_counter = 0;		//reset the counter for supplementary screens
	clr R2
	clr R3
	sts _activity_counter+1,R3
	sts _activity_counter,R2
	.dbline 1592
; 		 
; 		 communication_monitor_counter = 0;
	sts _communication_monitor_counter+1,R3
	sts _communication_monitor_counter,R2
	.dbline 1594
; 		 
;  		 if ((data1 & 0x02) != 0){ 	// input 4
	sbrs R20,1
	rjmp L451
	.dbline 1594
	.dbline 1595
;  	   	 	preset = 0;
	sts _preset,R2
	.dbline 1596
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 1597
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 1599
; 			
; 			if ((input & 0x40) == 0){
	sbrc R24,6
	rjmp L453
	.dbline 1599
	.dbline 1600
; 			   input |=  0x40;	 // turn on input 4
	ori R24,64
	sts _input,R24
	.dbline 1601
; 			   input &= ~0x16;   // turn off input 1-3
	andi R24,233
	sts _input,R24
	.dbline 1602
; 			   input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 1603
; 			   s_input_number = NO4;
	sts _s_input_number,R24
	.dbline 1607
; 			   //if ((source == SDI12) || (source == SDI34)){
; 			   //	  s_input_number = NO2;
; 				//  }
;     		}
L453:
	.dbline 1608
; 		 }
L451:
	.dbline 1609
;  		 if ((data1 & 0x08) != 0){ 	// input 3
	sbrs R20,3
	rjmp L455
	.dbline 1609
	.dbline 1610
;  	   	 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1611
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 1612
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 1614
; 			
; 			if ((input & 0x10) == 0){
	sbrc R24,4
	rjmp L457
	.dbline 1614
	.dbline 1615
; 			   input |= 0x10;	 // turn on input 3
	ori R24,16
	sts _input,R24
	.dbline 1616
; 			   input &= ~0x46;	 // turn off input 1,2 and 4
	andi R24,185
	sts _input,R24
	.dbline 1617
; 		   	   input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	.dbline 1618
; 			   s_input_number = NO3;
	sts _s_input_number,R24
	.dbline 1622
; 			   //if ((source == SDI12) || (source == SDI34)){
; 			//	  s_input_number = NO1;
; 			//	  }
; 			}
L457:
	.dbline 1623
; 		  }
L455:
	.dbline 1624
;  		 if ((data1 & 0x20) != 0){ 	// input 2
	sbrs R20,5
	rjmp L459
	.dbline 1624
	.dbline 1625
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1626
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 1627
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 1629
; 			
; 			if ((input & 0x04) == 0){
	sbrc R24,2
	rjmp L461
	.dbline 1629
	.dbline 1630
; 			   input |= 0x04;	 // turn on input 2
	ori R24,4
	sts _input,R24
	.dbline 1631
; 			   input &= ~0x52;	 // turn off input 1,3 and 4
	andi R24,173
	sts _input,R24
	.dbline 1632
; 			   input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	.dbline 1633
; 			   s_input_number = NO2;
	sts _s_input_number,R24
	.dbline 1634
; 			}
L461:
	.dbline 1635
; 		 }
L459:
	.dbline 1636
;  		 if ((data1 & 0x40) != 0){ 	// input 1
	sbrs R20,6
	rjmp L463
	.dbline 1636
	.dbline 1637
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1638
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 1639
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 1641
; 			
; 			if ((input & 0x02) == 0){
	sbrc R24,1
	rjmp L465
	.dbline 1641
	.dbline 1642
; 			   input |= 0x02;	 // turn on input 1
	ori R24,2
	sts _input,R24
	.dbline 1643
; 			   input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 1644
; 			   input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	.dbline 1645
; 			   s_input_number = NO1;
	sts _s_input_number,R24
	.dbline 1646
; 			}
L465:
	.dbline 1647
; 		 }
L463:
	.dbline 1653
;  		 
; 		 // PRESET CHANGES
; 		 
; 		 //if (format > PCM){
; 		    
; 			if ((data1 & 0x01) != 0){	 // preset D
	sbrs R20,0
	rjmp L467
	.dbline 1653
	.dbline 1654
; 		 	   screen = PRESET_SCREEN;	 //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1655
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1658
;  	   	 	   //information_refresh = YES; // send preset information
; 			   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 1660
; 		 
; 		 	   if ((input & 0x80) == 0){
	lds R2,_input
	sbrc R2,7
	rjmp L469
	.dbline 1660
	.dbline 1661
; 			   	  input |=  0x80;	  	 // turn on preset D
	mov R24,R2
	ori R24,128
	sts _input,R24
	.dbline 1662
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 1663
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 1664
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1665
; 				  preset_index = PRESETD;
	ldi R24,3
	sts _preset_index,R24
	.dbline 1666
; 			   	  }
	xjmp L470
L469:
	.dbline 1667
; 			   else{
	.dbline 1668
; 			   	  input &= ~0x80;		// turn off preset D
	lds R24,_input
	andi R24,127
	sts _input,R24
	.dbline 1669
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1670
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 1671
; 			   	  preset_index = PRESETD;
	ldi R24,3
	sts _preset_index,R24
	.dbline 1672
; 			   	  }
L470:
	.dbline 1673
; 		 	}
L467:
	.dbline 1674
; 		 	if ((data1 & 0x04) != 0){ 	// preset C
	sbrs R20,2
	rjmp L471
	.dbline 1674
	.dbline 1675
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1676
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1679
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 1681
; 		 
; 			   if ((input & 0x20) == 0){
	lds R2,_input
	sbrc R2,5
	rjmp L473
	.dbline 1681
	.dbline 1682
; 			   	  input |=  0x20;	  	 // turn on preset C
	mov R24,R2
	ori R24,32
	sts _input,R24
	.dbline 1683
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 1684
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 1685
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1686
; 			   	  preset_index = PRESETC;
	ldi R24,2
	sts _preset_index,R24
	.dbline 1687
; 			   	  }
	xjmp L474
L473:
	.dbline 1688
; 			   else{
	.dbline 1689
; 			   	  input &= ~0x20;		// turn off preset C
	lds R24,_input
	andi R24,223
	sts _input,R24
	.dbline 1690
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1691
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 1692
; 			   	  preset_index = PRESETC;
	ldi R24,2
	sts _preset_index,R24
	.dbline 1693
; 			   	  }
L474:
	.dbline 1694
; 		 	}
L471:
	.dbline 1695
; 		 	if ((data1 & 0x10) != 0){ 	// preset B
	sbrs R20,4
	rjmp L475
	.dbline 1695
	.dbline 1696
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1697
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1700
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 1702
; 		 
; 			   if ((input & 0x08) == 0){
	lds R2,_input
	sbrc R2,3
	rjmp L477
	.dbline 1702
	.dbline 1703
; 			   	  input |=  0x08;	  	 // turn on preset B
	mov R24,R2
	ori R24,8
	sts _input,R24
	.dbline 1704
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 1705
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 1706
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1707
; 			   	  preset_index = PRESETB;
	ldi R24,1
	sts _preset_index,R24
	.dbline 1708
; 			   	  }
	xjmp L478
L477:
	.dbline 1709
; 			   else{
	.dbline 1710
; 			   	  input &= ~0x08;		// turn off preset B
	lds R24,_input
	andi R24,247
	sts _input,R24
	.dbline 1711
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1712
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 1713
; 			   	  preset_index = PRESETB;
	ldi R24,1
	sts _preset_index,R24
	.dbline 1714
; 			   	  }
L478:
	.dbline 1715
; 		 	}
L475:
	.dbline 1716
; 		 	if ((data1 & 0x80) != 0){ 	// preset A
	sbrs R20,7
	rjmp L479
	.dbline 1716
	.dbline 1717
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1718
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1721
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 1723
; 		 
; 			   if ((input & 0x01) == 0){
	lds R2,_input
	sbrc R2,0
	rjmp L481
	.dbline 1723
	.dbline 1724
; 			   	  input |=  0x01;	  	 // turn on preset A
	mov R24,R2
	ori R24,1
	sts _input,R24
	.dbline 1725
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 1726
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 1727
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1728
; 			   	  preset_index = PRESETA;
	clr R2
	sts _preset_index,R2
	.dbline 1729
; 			   	  }
	xjmp L482
L481:
	.dbline 1730
; 			   else{
	.dbline 1731
; 			   	  input &= ~0x01;		// turn off preset A
	lds R24,_input
	andi R24,254
	sts _input,R24
	.dbline 1732
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1733
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 1734
; 			   	  preset_index = PRESETA;
	sts _preset_index,R2
	.dbline 1735
; 			   	  }
L482:
	.dbline 1736
; 		    }
L479:
	.dbline 1738
; 			
; 		 SAVE_INPUT_SOURCE_INFORMATION();
	xcall _SAVE_INPUT_SOURCE_INFORMATION
	.dbline 1739
; 		 break;
	xjmp L448
L483:
	.dbline 1742
; 			 
; 	case PRESET_SCREEN:			// different mix inputs
; 		 activity_counter = 0;
	clr R2
	clr R3
	sts _activity_counter+1,R3
	sts _activity_counter,R2
	.dbline 1743
; 		 screen_display = PRESET_SCREEN;	 // display the source screen
	ldi R24,3
	sts _screen_display,R24
	.dbline 1747
;  		 //refresh = YES;	   //you must update the screen to acknowledge the change
; 		 //information_refresh = YES; // send preset information
; 		 
; 		 communication_monitor_counter = 0;
	sts _communication_monitor_counter+1,R3
	sts _communication_monitor_counter,R2
	.dbline 1748
; 		 communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 1750
; 		 
;  		 if ((data1 & 0x01) != 0){	// preset D
	sbrs R20,0
	rjmp L484
	.dbline 1750
	.dbline 1751
;  	   	 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1752
; 		    if ((input & 0x80) == 0){
	lds R2,_input
	sbrc R2,7
	rjmp L486
	.dbline 1752
	.dbline 1753
; 			   input |=  0x80;	  	 // turn on preset D
	mov R24,R2
	ori R24,128
	sts _input,R24
	.dbline 1754
; 			   input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 1755
; 			   preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 1756
; 			   preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1757
; 			   preset_index = PRESETD;
	ldi R24,3
	sts _preset_index,R24
	.dbline 1758
; 			   }
	xjmp L487
L486:
	.dbline 1759
; 			else{
	.dbline 1760
; 			   input &= ~0x80;		// turn off preset D
	lds R24,_input
	andi R24,127
	sts _input,R24
	.dbline 1761
; 			   preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1762
; 			   preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 1763
; 			   preset_index = PRESETD;
	ldi R24,3
	sts _preset_index,R24
	.dbline 1764
; 			   }
L487:
	.dbline 1765
; 		 }
L484:
	.dbline 1766
;  		 if ((data1 & 0x04) != 0){ 	// preset C
	sbrs R20,2
	rjmp L488
	.dbline 1766
	.dbline 1767
;  	   	 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1768
; 		    if ((input & 0x20) == 0){
	lds R2,_input
	sbrc R2,5
	rjmp L490
	.dbline 1768
	.dbline 1769
; 			   input |=  0x20;	  	 // turn on preset C
	mov R24,R2
	ori R24,32
	sts _input,R24
	.dbline 1770
; 			   input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 1771
; 			   preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 1772
; 			   preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1773
; 			   preset_index = PRESETC;
	ldi R24,2
	sts _preset_index,R24
	.dbline 1774
; 			   }
	xjmp L491
L490:
	.dbline 1775
; 			else{
	.dbline 1776
; 			   input &= ~0x20;		// turn off preset C
	lds R24,_input
	andi R24,223
	sts _input,R24
	.dbline 1777
; 			   preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1778
; 			   preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 1779
; 			   preset_index = PRESETC;
	ldi R24,2
	sts _preset_index,R24
	.dbline 1780
; 			   }
L491:
	.dbline 1781
; 		 }
L488:
	.dbline 1782
;  		 if ((data1 & 0x10) != 0){ 	// preset B
	sbrs R20,4
	rjmp L492
	.dbline 1782
	.dbline 1783
;  	   	 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1784
; 		    if ((input & 0x08) == 0){
	lds R2,_input
	sbrc R2,3
	rjmp L494
	.dbline 1784
	.dbline 1785
; 			   input |=  0x08;	  	 // turn on preset B
	mov R24,R2
	ori R24,8
	sts _input,R24
	.dbline 1786
; 			   input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 1787
; 			   preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 1788
; 			   preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1789
; 			   preset_index = PRESETB;
	ldi R24,1
	sts _preset_index,R24
	.dbline 1790
; 			   }
	xjmp L495
L494:
	.dbline 1791
; 			else{
	.dbline 1792
; 			   input &= ~0x08; 		// turn off preset B
	lds R24,_input
	andi R24,247
	sts _input,R24
	.dbline 1793
; 			   preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1794
; 			   preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 1795
; 			   preset_index = PRESETB;
	ldi R24,1
	sts _preset_index,R24
	.dbline 1796
; 			   }
L495:
	.dbline 1797
; 		 }
L492:
	.dbline 1798
;  		 if ((data1 & 0x80) != 0){ 	// preset A
	sbrs R20,7
	rjmp L496
	.dbline 1798
	.dbline 1799
;  	   	 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1800
; 		    if ((input & 0x01) == 0){
	lds R2,_input
	sbrc R2,0
	rjmp L498
	.dbline 1800
	.dbline 1801
; 			   input |=  0x01;	  	 // turn on preset A
	mov R24,R2
	ori R24,1
	sts _input,R24
	.dbline 1802
; 			   input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 1803
; 			   preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 1804
; 			   preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1805
; 			   preset_index = PRESETA;
	clr R2
	sts _preset_index,R2
	.dbline 1806
; 			   }
	xjmp L499
L498:
	.dbline 1807
; 			else{
	.dbline 1808
; 			   input &= ~0x01;		// turn off preset A
	lds R24,_input
	andi R24,254
	sts _input,R24
	.dbline 1809
; 			   preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1810
; 			   preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 1811
; 			   preset_index = PRESETA;
	sts _preset_index,R2
	.dbline 1812
; 			   }
L499:
	.dbline 1813
; 		 }
L496:
	.dbline 1817
; 		 
; 		 // SOURCE CHANGES
; 		 
; 		 if ((data1 & 0x02) != 0){ 	// input 4
	sbrs R20,1
	rjmp L500
	.dbline 1817
	.dbline 1819
;  	   	 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 1821
; 		 	//screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1823
; 		    
; 			communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 1825
; 		 
; 			if ((input & 0x40) == 0){
	lds R2,_input
	sbrc R2,6
	rjmp L502
	.dbline 1825
	.dbline 1826
; 			   input |=  0x40;	 // turn on input 4
	mov R24,R2
	ori R24,64
	sts _input,R24
	.dbline 1827
; 			   input &= ~0x16;   // turn off input 1-3
	andi R24,233
	sts _input,R24
	.dbline 1828
; 		   	   input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 1829
; 			   s_input_number = NO4;
	sts _s_input_number,R24
	.dbline 1833
; 			   //if ((source == SDI12) || (source == SDI34)){
; 			//	  s_input_number = NO2;
; 				//  }
; 			   }
L502:
	.dbline 1834
; 		 }
L500:
	.dbline 1835
; 		 if ((data1 & 0x08) != 0){ 	// input 3
	sbrs R20,3
	rjmp L504
	.dbline 1835
	.dbline 1837
;  	   	 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 1839
; 		 	
; 			communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 1842
; 		 
; 			//screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1843
; 		    if ((input & 0x10) == 0){
	lds R2,_input
	sbrc R2,4
	rjmp L506
	.dbline 1843
	.dbline 1844
; 			   input |= 0x10;	 // turn on input 3
	mov R24,R2
	ori R24,16
	sts _input,R24
	.dbline 1845
; 			   input &= ~0x46;	 // turn off input 1,2 and 4
	andi R24,185
	sts _input,R24
	.dbline 1846
; 		   	   input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	.dbline 1847
; 			   s_input_number = NO3;
	sts _s_input_number,R24
	.dbline 1851
; 			   //if ((source == SDI12) || (source == SDI34)){
; 				//  s_input_number = NO1;
; 				 // }
; 			   }
L506:
	.dbline 1852
; 		  }
L504:
	.dbline 1853
;  		 if ((data1 & 0x20) != 0){ 	// input 2
	sbrs R20,5
	rjmp L508
	.dbline 1853
	.dbline 1855
; 		 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 1857
; 		 	
; 			communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 1860
; 		 
; 			//screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1861
; 		    if ((input & 0x04) == 0){
	lds R2,_input
	sbrc R2,2
	rjmp L510
	.dbline 1861
	.dbline 1862
; 			   input |= 0x04;	 // turn on input 2
	mov R24,R2
	ori R24,4
	sts _input,R24
	.dbline 1863
; 			   input &= ~0x52;	 // turn off input 1,3 and 4
	andi R24,173
	sts _input,R24
	.dbline 1864
; 			   input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	.dbline 1865
; 			   s_input_number = NO2;
	sts _s_input_number,R24
	.dbline 1866
; 			   }
L510:
	.dbline 1867
; 		 }
L508:
	.dbline 1868
;  		 if ((data1 & 0x40) != 0){ 	// input 1
	sbrs R20,6
	rjmp L512
	.dbline 1868
	.dbline 1870
; 		 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		    screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 1872
; 		 	
; 			communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 1875
; 		 
; 			//screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1876
; 		    if ((input & 0x02) == 0){
	lds R2,_input
	sbrc R2,1
	rjmp L514
	.dbline 1876
	.dbline 1877
; 			   input |= 0x02;	 // turn on input 1
	mov R24,R2
	ori R24,2
	sts _input,R24
	.dbline 1878
; 			   input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 1879
; 			   input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	.dbline 1880
; 			   s_input_number = NO1;
	sts _s_input_number,R24
	.dbline 1881
; 			   }
L514:
	.dbline 1882
; 		 }
L512:
	.dbline 1883
; 		 SAVE_INPUT_SOURCE_INFORMATION();
	xcall _SAVE_INPUT_SOURCE_INFORMATION
	.dbline 1884
; 		 break;
	xjmp L448
L516:
	.dbline 1887
; 	
; 	case LEFT_MIX_SCREEN:
; 		 refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1889
; 		 
; 		 communication_mode = LEFT_MIX_SCREEN;
	ldi R24,11
	sts _communication_mode,R24
	.dbline 1891
; 		 
; 		 if (preset_index == PRESETA){
	lds R2,_preset_index
	tst R2
	brne L517
	.dbline 1891
	.dbline 1892
; 			STORE_MIX_CHANNELS_VALUESA_L(data1);
	mov R16,R20
	xcall _STORE_MIX_CHANNELS_VALUESA_L
	.dbline 1893
; 			REFRESH_MIX_OUTPUT_LEDSA_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSA_L
	.dbline 1894
; 			command1 = mix_channelsA_Ldata;
	lds R2,_mix_channelsA_Ldata
	sts _command1,R2
	.dbline 1895
; 			}
L517:
	.dbline 1897
; 		 
; 		 if (preset_index == PRESETB){
	lds R24,_preset_index
	cpi R24,1
	brne L519
	.dbline 1897
	.dbline 1898
; 		 	STORE_MIX_CHANNELS_VALUESB_L(data1);
	mov R16,R20
	xcall _STORE_MIX_CHANNELS_VALUESB_L
	.dbline 1899
; 			REFRESH_MIX_OUTPUT_LEDSB_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSB_L
	.dbline 1900
; 			command1 = mix_channelsB_Ldata;
	lds R2,_mix_channelsB_Ldata
	sts _command1,R2
	.dbline 1901
; 			}
L519:
	.dbline 1903
; 		 
; 		 if (preset_index == PRESETC){
	lds R24,_preset_index
	cpi R24,2
	brne L521
	.dbline 1903
	.dbline 1904
; 		 	STORE_MIX_CHANNELS_VALUESC_L(data1);
	mov R16,R20
	xcall _STORE_MIX_CHANNELS_VALUESC_L
	.dbline 1905
; 			REFRESH_MIX_OUTPUT_LEDSC_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSC_L
	.dbline 1906
; 			command1 = mix_channelsC_Ldata;
	lds R2,_mix_channelsC_Ldata
	sts _command1,R2
	.dbline 1907
; 			}
L521:
	.dbline 1909
; 		 
; 		 if (preset_index == PRESETD){
	lds R24,_preset_index
	cpi R24,3
	brne L523
	.dbline 1909
	.dbline 1910
; 		 	STORE_MIX_CHANNELS_VALUESD_L(data1);
	mov R16,R20
	xcall _STORE_MIX_CHANNELS_VALUESD_L
	.dbline 1911
; 			REFRESH_MIX_OUTPUT_LEDSD_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSD_L
	.dbline 1912
; 			command1 = mix_channelsD_Ldata;
	lds R2,_mix_channelsD_Ldata
	sts _command1,R2
	.dbline 1913
; 			}
L523:
	.dbline 1915
; 			
; 		 user_change = YES;		   // do not show the MIX SETUP window
	ldi R24,1
	sts _user_change,R24
	.dbline 1917
; 		 		  
; 		 break;
	xjmp L448
X9:
	.dbline 1921
; 	
; 	case SETUP_SCREEN:
; 		 // if in SETUP the pushbuttons will do nothing
; 		 break;
	.dbline 1925
; 	
; 	case SYSTEM_SETUP_SCREEN:
; 		 // if in SYSTEM SETUP the pushbuttons will do nothing
; 		 break;
	.dbline 1929
; 	
; 	case ASSIGN_SETUP_SCREEN:
; 		 // if in ASSIGN SETUP the pushbuttons will do nothing
; 		 break;
	.dbline 1933
; 		 
; 	case INPUT_SCREEN:
; 		 // if in INPUT the pushbuttons will do nothing
; 		 break;
	.dbline 1937
; 	
; 	case VERSION_SCREEN:
; 		 // if in VERSION the pushbuttons will do nothing
; 		 break;
L530:
	.dbline 1940
; 	
; 	case RIGHT_MIX_SCREEN:
; 		 refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1942
; 		 
; 		 communication_mode = RIGHT_MIX_SCREEN;
	ldi R24,12
	sts _communication_mode,R24
	.dbline 1944
; 		 
; 		 if (preset_index == PRESETA){
	lds R2,_preset_index
	tst R2
	brne L531
	.dbline 1944
	.dbline 1945
; 			STORE_MIX_CHANNELS_VALUESA_R(data1);
	mov R16,R20
	xcall _STORE_MIX_CHANNELS_VALUESA_R
	.dbline 1946
; 			REFRESH_MIX_OUTPUT_LEDSA_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSA_R
	.dbline 1947
; 			command2 = mix_channelsA_Rdata;
	lds R2,_mix_channelsA_Rdata
	sts _command2,R2
	.dbline 1948
; 			}
L531:
	.dbline 1949
; 		 if (preset_index == PRESETB){
	lds R24,_preset_index
	cpi R24,1
	brne L533
	.dbline 1949
	.dbline 1950
; 		    STORE_MIX_CHANNELS_VALUESB_R(data1);
	mov R16,R20
	xcall _STORE_MIX_CHANNELS_VALUESB_R
	.dbline 1951
; 			REFRESH_MIX_OUTPUT_LEDSB_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSB_R
	.dbline 1952
; 			command2 = mix_channelsB_Rdata;
	lds R2,_mix_channelsB_Rdata
	sts _command2,R2
	.dbline 1953
; 			}
L533:
	.dbline 1954
; 		 if (preset_index == PRESETC){
	lds R24,_preset_index
	cpi R24,2
	brne L535
	.dbline 1954
	.dbline 1955
; 		 	STORE_MIX_CHANNELS_VALUESC_R(data1);
	mov R16,R20
	xcall _STORE_MIX_CHANNELS_VALUESC_R
	.dbline 1956
; 			REFRESH_MIX_OUTPUT_LEDSC_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSC_R
	.dbline 1957
; 			command2 = mix_channelsC_Rdata;
	lds R2,_mix_channelsC_Rdata
	sts _command2,R2
	.dbline 1958
; 			}
L535:
	.dbline 1959
; 		 if (preset_index == PRESETD){
	lds R24,_preset_index
	cpi R24,3
	brne L537
	.dbline 1959
	.dbline 1960
; 		 	STORE_MIX_CHANNELS_VALUESD_R(data1);
	mov R16,R20
	xcall _STORE_MIX_CHANNELS_VALUESD_R
	.dbline 1961
; 			REFRESH_MIX_OUTPUT_LEDSD_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSD_R
	.dbline 1962
; 			command2 = mix_channelsD_Rdata;
	lds R2,_mix_channelsD_Rdata
	sts _command2,R2
	.dbline 1963
; 			}
L537:
	.dbline 1965
; 			
; 		 user_change = YES;		   // do not show the MIX SETUP window
	ldi R24,1
	sts _user_change,R24
	.dbline 1967
; 		 		  
; 		 break;
	xjmp L448
L447:
	.dbline 1971
; 		 
; 	default:			// different source inputs
;  		 //refresh = YES;	   //you must update the screen to acknowledge the change
; 		 PROCESS_AUDIO_SOURCE(source);
	lds R16,_source
	xcall _PROCESS_AUDIO_SOURCE
	.dbline 1972
; 		 activity_counter = 0;		//reset the counter for supplementary screens
	clr R2
	clr R3
	sts _activity_counter+1,R3
	sts _activity_counter,R2
	.dbline 1974
; 		 
; 		 communication_monitor_counter = 0;
	sts _communication_monitor_counter+1,R3
	sts _communication_monitor_counter,R2
	.dbline 1978
; 		 
; 		 //if (format > PCM){
; 		    
; 			if ((data1 & 0x01) != 0){	 // preset D
	sbrs R20,0
	rjmp L539
	.dbline 1978
	.dbline 1979
; 		 	   screen = PRESET_SCREEN;	 //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1980
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1982
;  	   	 	   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 1984
; 		 
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1985
; 			   information_refresh = YES; // send preset information
	sts _information_refresh,R24
	.dbline 1987
; 		 	   
; 			   if ((input & 0x80) == 0){
	lds R2,_input
	sbrc R2,7
	rjmp L541
	.dbline 1987
	.dbline 1988
; 			   	  input |=  0x80;	  	 // turn on preset D
	mov R24,R2
	ori R24,128
	sts _input,R24
	.dbline 1989
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 1990
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 1991
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1992
; 			   	  preset_index = PRESETD;
	ldi R24,3
	sts _preset_index,R24
	.dbline 1994
; 				  
; 				  command1 = mix_channelsD_Ldata;
	lds R2,_mix_channelsD_Ldata
	sts _command1,R2
	.dbline 1995
; 				  command2 = mix_channelsD_Rdata;
	lds R2,_mix_channelsD_Rdata
	sts _command2,R2
	.dbline 1996
; 				  }
	xjmp L542
L541:
	.dbline 1997
; 			   else{
	.dbline 1998
; 			   	  input &= ~0x80;		// turn off preset D
	lds R24,_input
	andi R24,127
	sts _input,R24
	.dbline 1999
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2000
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 2001
; 			   	  screen = PRESET_SCREEN;	 //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2002
; 		 	   	  screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2004
; 				  
; 				  communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 2006
; 		 
; 				  }
L542:
	.dbline 2007
; 		 	}
L539:
	.dbline 2008
; 		 	if ((data1 & 0x04) != 0){ 	// preset C
	sbrs R20,2
	rjmp L543
	.dbline 2008
	.dbline 2009
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2010
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2011
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2012
; 		   	   information_refresh = YES; // send preset information
	sts _information_refresh,R24
	.dbline 2014
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	ldi R24,3
	sts _communication_mode,R24
	.dbline 2015
; 		 	   communication_refresh = YES;
	ldi R24,1
	sts _communication_refresh,R24
	.dbline 2017
; 			   
; 			   if ((input & 0x20) == 0){
	lds R2,_input
	sbrc R2,5
	rjmp L545
	.dbline 2017
	.dbline 2018
; 			   	  input |=  0x20;	  	 // turn on preset C
	mov R24,R2
	ori R24,32
	sts _input,R24
	.dbline 2019
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 2020
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 2021
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2022
; 			   	  preset_index = PRESETC;
	ldi R24,2
	sts _preset_index,R24
	.dbline 2024
; 				  
; 				  command1 = mix_channelsC_Ldata;
	lds R2,_mix_channelsC_Ldata
	sts _command1,R2
	.dbline 2025
; 				  command2 = mix_channelsC_Rdata;
	lds R2,_mix_channelsC_Rdata
	sts _command2,R2
	.dbline 2026
; 				  }
	xjmp L546
L545:
	.dbline 2027
; 			   else{
	.dbline 2028
; 			   	  input &= ~0x20;		// turn off preset C
	lds R24,_input
	andi R24,223
	sts _input,R24
	.dbline 2029
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2030
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 2031
; 			   	  screen = PRESET_SCREEN;	 //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2032
; 		 	   	  screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2034
; 				  
; 				  communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 2036
; 		 	   
; 				  }
L546:
	.dbline 2037
; 		 	}
L543:
	.dbline 2038
; 		 	if ((data1 & 0x10) != 0){ 	// preset B
	sbrs R20,4
	rjmp L547
	.dbline 2038
	.dbline 2039
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2040
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2041
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2042
; 		 	   information_refresh = YES; // send preset information
	sts _information_refresh,R24
	.dbline 2044
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	ldi R24,3
	sts _communication_mode,R24
	.dbline 2045
; 		 	   communication_refresh = YES;
	ldi R24,1
	sts _communication_refresh,R24
	.dbline 2047
; 			   
; 			   if ((input & 0x08) == 0){
	lds R2,_input
	sbrc R2,3
	rjmp L549
	.dbline 2047
	.dbline 2048
; 			   	  input |=  0x08;	  	 // turn on preset B
	mov R24,R2
	ori R24,8
	sts _input,R24
	.dbline 2049
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 2050
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 2051
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2052
; 			   	  preset_index = PRESETB;
	ldi R24,1
	sts _preset_index,R24
	.dbline 2054
; 				  
; 				  command1 = mix_channelsB_Ldata;
	lds R2,_mix_channelsB_Ldata
	sts _command1,R2
	.dbline 2055
; 				  command2 = mix_channelsB_Rdata;
	lds R2,_mix_channelsB_Rdata
	sts _command2,R2
	.dbline 2056
; 				  }
	xjmp L550
L549:
	.dbline 2057
; 			   else{
	.dbline 2058
; 			   	  input &= ~0x08;		// turn off preset B
	lds R24,_input
	andi R24,247
	sts _input,R24
	.dbline 2059
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2060
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 2061
; 			   	  screen = PRESET_SCREEN;	 //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2062
; 		 	   	  screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2064
; 				  
; 				  communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 2066
; 		 	   
; 				  }
L550:
	.dbline 2067
; 		 	}
L547:
	.dbline 2068
; 		 	if ((data1 & 0x80) != 0){ 	// preset A
	sbrs R20,7
	rjmp L551
	.dbline 2068
	.dbline 2069
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2070
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2071
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2072
; 		 	   information_refresh = YES; // send preset information
	sts _information_refresh,R24
	.dbline 2074
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	ldi R24,3
	sts _communication_mode,R24
	.dbline 2075
; 		 	   communication_refresh = YES;
	ldi R24,1
	sts _communication_refresh,R24
	.dbline 2077
; 			   
; 			   if ((input & 0x01) == 0){
	lds R2,_input
	sbrc R2,0
	rjmp L553
	.dbline 2077
	.dbline 2078
; 			   	  input |=  0x01;	  	 // turn on preset A
	mov R24,R2
	ori R24,1
	sts _input,R24
	.dbline 2079
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 2080
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 2081
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2082
; 			   	  preset_index = PRESETA;
	clr R2
	sts _preset_index,R2
	.dbline 2084
; 				  
; 				  command1 = mix_channelsA_Ldata;
	lds R2,_mix_channelsA_Ldata
	sts _command1,R2
	.dbline 2085
; 				  command2 = mix_channelsA_Rdata;
	lds R2,_mix_channelsA_Rdata
	sts _command2,R2
	.dbline 2086
; 				  }
	xjmp L554
L553:
	.dbline 2087
; 			   else{
	.dbline 2088
; 			   	  input &= ~0x01;		// turn off preset A
	lds R24,_input
	andi R24,254
	sts _input,R24
	.dbline 2089
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2090
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 2091
; 			   	  screen = PRESET_SCREEN;	 //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2092
; 		 	   	  screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2094
; 				  
; 				  communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 2096
; 		 	   
; 				  }
L554:
	.dbline 2097
; 		    }
L551:
	.dbline 2099
;  		 
; 		 if ((data1 & 0x02) != 0){ 	// input 4
	sbrs R20,1
	rjmp L555
	.dbline 2099
	.dbline 2100
;  	   	 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
	ldi R24,9999
	ldi R25,39
	sts _activity_counter+1,R25
	sts _activity_counter,R24
	.dbline 2101
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2102
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2103
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2104
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2106
; 		 
; 		 	communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 2108
; 			   
; 			if ((input & 0x40) == 0){
	lds R2,_input
	sbrc R2,6
	rjmp L557
	.dbline 2108
	.dbline 2109
; 			   input |=  0x40;	 // turn on input 4
	mov R24,R2
	ori R24,64
	sts _input,R24
	.dbline 2110
; 			   input &= ~0x16;   // turn off input 1-3
	andi R24,233
	sts _input,R24
	.dbline 2111
; 		   	   input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 2112
; 			   s_input_number = NO4;			   
	sts _s_input_number,R24
	.dbline 2116
; 			   //if ((source == SDI12) || (source == SDI34)){
; 				//  s_input_number = NO2;
; 				 // }
; 			   }
L557:
	.dbline 2117
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 2118
; 		 }
L555:
	.dbline 2119
; 		 if ((data1 & 0x08) != 0){ 	// input 3
	sbrs R20,3
	rjmp L559
	.dbline 2119
	.dbline 2120
;  	   	 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
	ldi R24,9999
	ldi R25,39
	sts _activity_counter+1,R25
	sts _activity_counter,R24
	.dbline 2122
; 		 	
; 			communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 2124
; 			
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2125
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2126
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2127
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2129
; 		 
; 			if ((input & 0x10) == 0){
	lds R2,_input
	sbrc R2,4
	rjmp L561
	.dbline 2129
	.dbline 2130
; 			   input |= 0x10;	 // turn on input 3
	mov R24,R2
	ori R24,16
	sts _input,R24
	.dbline 2131
; 			   input &= ~0x46;	 // turn off input 1,2 and 4
	andi R24,185
	sts _input,R24
	.dbline 2132
; 		   	   input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	.dbline 2133
; 			   s_input_number = NO3;
	sts _s_input_number,R24
	.dbline 2137
; 			   //if ((source == SDI12) || (source == SDI34)){
; 			//	  s_input_number = NO1;
; 			//	  }
; 			   }
L561:
	.dbline 2138
; 		  PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 2139
; 		 }
L559:
	.dbline 2140
;  		 if ((data1 & 0x20) != 0){ 	// input 2
	sbrs R20,5
	rjmp L563
	.dbline 2140
	.dbline 2141
; 		 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
	ldi R24,9999
	ldi R25,39
	sts _activity_counter+1,R25
	sts _activity_counter,R24
	.dbline 2143
; 		 	
; 			communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 2145
; 			
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2146
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2147
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2148
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2150
; 		 
; 			if ((input & 0x04) == 0){
	lds R2,_input
	sbrc R2,2
	rjmp L565
	.dbline 2150
	.dbline 2151
; 			   input |= 0x04;	 // turn on input 2
	mov R24,R2
	ori R24,4
	sts _input,R24
	.dbline 2152
; 			   input &= ~0x52;	 // turn off input 1,3 and 4
	andi R24,173
	sts _input,R24
	.dbline 2153
; 			   input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	.dbline 2154
; 			   s_input_number = NO2;
	sts _s_input_number,R24
	.dbline 2155
; 			   }
L565:
	.dbline 2156
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 2157
; 		 }
L563:
	.dbline 2158
;  		 if ((data1 & 0x40) != 0){ 	// input 1
	sbrs R20,6
	rjmp L567
	.dbline 2158
	.dbline 2159
; 		 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
	ldi R24,9999
	ldi R25,39
	sts _activity_counter+1,R25
	sts _activity_counter,R24
	.dbline 2161
; 		 	
; 			communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 2163
; 			
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2164
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2165
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2166
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2168
; 		 
; 			if ((input & 0x02) == 0){
	lds R2,_input
	sbrc R2,1
	rjmp L569
	.dbline 2168
	.dbline 2169
; 			   input |= 0x02;	 // turn on input 1
	mov R24,R2
	ori R24,2
	sts _input,R24
	.dbline 2170
; 			   input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 2171
; 			   input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	.dbline 2172
; 			   s_input_number = NO1;
	sts _s_input_number,R24
	.dbline 2173
; 			   }
L569:
	.dbline 2174
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 2175
; 		 }
L567:
	.dbline 2176
; 	  if ((screen != LEFT_MIX_SCREEN) && (screen != RIGHT_MIX_SCREEN))
	lds R24,_screen
	cpi R24,11
	breq L571
	cpi R24,12
	breq L571
	.dbline 2177
; 		SAVE_INPUT_SOURCE_INFORMATION();
	xcall _SAVE_INPUT_SOURCE_INFORMATION
L571:
	.dbline 2178
; 	  }
L448:
	.dbline 2179
;      PORTA = OUTPUT_LEDS(input, 0xFF);
	ldi R18,255
	lds R16,_input
	xcall _OUTPUT_LEDS
	out 0x1b,R16
	.dbline 2180
;      input_refresh = NO;
	clr R2
	sts _input_refresh,R2
	.dbline 2181
;      }
L445:
	.dbline 2182
;    }
L443:
L285:
	.dbline 2184
;  
;  if (mode5_setup == SET3){
	lds R24,_mode5_setup
	cpi R24,3
	breq X34
	xjmp L575
X34:
	.dbline 2184
	.dbline 2185
;  	 	if (input_refresh == YES){
	lds R24,_input_refresh
	cpi R24,1
	breq X35
	xjmp L577
X35:
	.dbline 2185
	.dbline 2186
;  	   switch (screen){
	lds R22,_screen
	clr R23
	cpi R22,11
	ldi R30,0
	cpc R23,R30
	brne X36
	xjmp L672
X36:
	cpi R22,12
	ldi R30,0
	cpc R23,R30
	brne X37
	xjmp L686
X37:
	ldi R24,12
	ldi R25,0
	cp R24,R22
	cpc R25,R23
	brlt L728
L727:
	cpi R22,1
	ldi R30,0
	cpc R23,R30
	breq L582
	cpi R22,3
	ldi R30,0
	cpc R23,R30
	brne X38
	xjmp L615
X38:
	xjmp L579
L728:
	cpi R22,100
	ldi R30,0
	cpc R23,R30
	brne X39
	xjmp L580
X39:
	cpi R22,101
	ldi R30,0
	cpc R23,R30
	brne X40
	xjmp L580
X40:
	cpi R22,102
	ldi R30,0
	cpc R23,R30
	brne X41
	xjmp L580
X41:
	cpi R22,103
	ldi R30,0
	cpc R23,R30
	brne X42
	xjmp L580
X42:
	cpi R22,104
	ldi R30,0
	cpc R23,R30
	brne X43
	xjmp L580
X43:
	xjmp L579
X10:
	.dbline 2186
L582:
	.dbline 2188
; 	   case SOURCE_SCREEN:			// different source inputs
; 		 activity_counter = 0;		//reset the counter for supplementary screens
	clr R2
	clr R3
	sts _activity_counter+1,R3
	sts _activity_counter,R2
	.dbline 2190
; 		 
; 		 communication_mode = SOURCE_SCREEN;
	ldi R24,1
	sts _communication_mode,R24
	.dbline 2192
; 		 
;  		 if ((data1 & 0x02) != 0){ 	// input 4
	sbrs R20,1
	rjmp L583
	.dbline 2192
	.dbline 2193
;  	   	 	refresh = YES;	   //you must update the screen to acknowledge the change
	sts _refresh,R24
	.dbline 2195
; 		 
; 			preset = 0;
	sts _preset,R2
	.dbline 2196
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2197
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2199
; 			
; 			if ((input & 0x40) == 0){
	sbrc R24,6
	rjmp L585
	.dbline 2199
	.dbline 2200
; 			   input |=  0x40;	 // turn on input 4
	ori R24,64
	sts _input,R24
	.dbline 2201
; 			   input &= ~0x16;   // turn off input 1-3
	andi R24,233
	sts _input,R24
	.dbline 2202
; 			   input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 2203
; 			}
L585:
	.dbline 2204
; 		 }
L583:
	.dbline 2206
;  		 
; 		 if ((data1 & 0x08) != 0){ 	// input 3
	sbrs R20,3
	rjmp L587
	.dbline 2206
	.dbline 2207
;  	   	 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2209
; 		 
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2210
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2211
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2213
; 			
; 			if ((input & 0x10) == 0){
	sbrc R24,4
	rjmp L589
	.dbline 2213
	.dbline 2214
; 			   input |= 0x10;	 // turn on input 3
	ori R24,16
	sts _input,R24
	.dbline 2215
; 			   input &= ~0x46;	 // turn off input 1,2 and 4
	andi R24,185
	sts _input,R24
	.dbline 2216
; 			   input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	.dbline 2217
; 			}
L589:
	.dbline 2218
; 		  }
L587:
	.dbline 2220
;  		 
; 		 if ((data1 & 0x20) != 0){ 	// input 2
	sbrs R20,5
	rjmp L591
	.dbline 2220
	.dbline 2221
; 		 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2223
; 		 
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2224
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2225
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2227
; 			
; 			if ((input & 0x04) == 0){
	sbrc R24,2
	rjmp L593
	.dbline 2227
	.dbline 2228
; 			   input |= 0x04;	 // turn on input 2
	ori R24,4
	sts _input,R24
	.dbline 2229
; 			   input &= ~0x52;	 // turn off input 1,3 and 4
	andi R24,173
	sts _input,R24
	.dbline 2230
; 			   input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	.dbline 2231
; 			}
L593:
	.dbline 2232
; 		 }
L591:
	.dbline 2234
;  		 
; 		 if ((data1 & 0x40) != 0){ 	// input 1
	sbrs R20,6
	rjmp L595
	.dbline 2234
	.dbline 2235
; 		 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2237
; 		 
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2238
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2239
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2241
; 			
; 			if ((input & 0x02) == 0){
	sbrc R24,1
	rjmp L597
	.dbline 2241
	.dbline 2242
; 			   input |= 0x02;	 // turn on input 1
	ori R24,2
	sts _input,R24
	.dbline 2243
; 			   input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 2244
; 			   input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	.dbline 2245
; 			}
L597:
	.dbline 2246
; 		 }
L595:
	.dbline 2252
;  		 
; 		 // PRESET CHANGES
; 		 
; 		 //if (format > PCM){
; 		    
; 			if ((data1 & 0x01) != 0){	 // preset D
	sbrs R20,0
	rjmp L599
	.dbline 2252
	.dbline 2253
; 		 	   screen = PRESET_SCREEN;	 //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2254
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2255
;  	   	 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2257
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	ldi R24,3
	sts _communication_mode,R24
	.dbline 2259
; 		 
; 		 	   if ((input & 0x80) == 0){
	lds R2,_input
	sbrc R2,7
	rjmp L601
	.dbline 2259
	.dbline 2260
; 			   	  input |=  0x80;	  	 // turn on preset D
	mov R24,R2
	ori R24,128
	sts _input,R24
	.dbline 2261
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 2262
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 2263
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2264
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 2265
; 			   	  }
L601:
	.dbline 2266
; 		 	}
L599:
	.dbline 2268
; 		 	
; 			if ((data1 & 0x04) != 0){ 	// preset C
	sbrs R20,2
	rjmp L603
	.dbline 2268
	.dbline 2269
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2270
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2272
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2274
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	ldi R24,3
	sts _communication_mode,R24
	.dbline 2276
; 		 
; 		 	   if ((input & 0x20) == 0){
	lds R2,_input
	sbrc R2,5
	rjmp L605
	.dbline 2276
	.dbline 2277
; 			   	  input |=  0x20;	  	 // turn on preset C
	mov R24,R2
	ori R24,32
	sts _input,R24
	.dbline 2278
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 2279
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 2280
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2281
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 2282
; 			   	  }
L605:
	.dbline 2283
; 		 	}
L603:
	.dbline 2285
; 		 	
; 			if ((data1 & 0x10) != 0){ 	// preset B
	sbrs R20,4
	rjmp L607
	.dbline 2285
	.dbline 2286
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2287
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2289
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2291
; 		 
; 		 	   communication_mode = PRESET_SCREEN;
	ldi R24,3
	sts _communication_mode,R24
	.dbline 2293
; 		 
; 		 	   if ((input & 0x08) == 0){
	lds R2,_input
	sbrc R2,3
	rjmp L609
	.dbline 2293
	.dbline 2294
; 			   	  input |=  0x08;	  	 // turn on preset B
	mov R24,R2
	ori R24,8
	sts _input,R24
	.dbline 2295
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 2296
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 2297
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2298
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 2299
; 			   	  }
L609:
	.dbline 2300
; 		 	}
L607:
	.dbline 2302
; 		 	
; 			if ((data1 & 0x80) != 0){ 	// preset A
	sbrs R20,7
	rjmp L611
	.dbline 2302
	.dbline 2303
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2304
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2306
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2308
; 		 
; 		 	   communication_mode = PRESET_SCREEN;
	ldi R24,3
	sts _communication_mode,R24
	.dbline 2310
; 		 
; 		 	   if ((input & 0x01) == 0){
	lds R2,_input
	sbrc R2,0
	rjmp L613
	.dbline 2310
	.dbline 2311
; 			   	  input |=  0x01;	  	 // turn on preset A
	mov R24,R2
	ori R24,1
	sts _input,R24
	.dbline 2312
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 2313
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 2314
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2315
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 2316
; 			   	  }
L613:
	.dbline 2317
; 		    }
L611:
	.dbline 2319
; 			
; 		 SAVE_INPUT_SOURCE_INFORMATION();
	xcall _SAVE_INPUT_SOURCE_INFORMATION
	.dbline 2320
; 		 PROCESS_AUDIO_SOURCE(source);
	lds R16,_source
	xcall _PROCESS_AUDIO_SOURCE
	.dbline 2322
; 		 
; 		 break;
	xjmp L580
L615:
	.dbline 2325
; 		 
; 	case PRESET_SCREEN:			// different mix inputs
; 		 activity_counter = 0;
	clr R2
	clr R3
	sts _activity_counter+1,R3
	sts _activity_counter,R2
	.dbline 2326
; 		 screen_display = PRESET_SCREEN;	 // display the source screen
	ldi R24,3
	sts _screen_display,R24
	.dbline 2329
;  		 //information_refresh = YES; // send preset information
; 		 
; 		 communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 2330
; 		 communication_monitor_counter = 0;
	sts _communication_monitor_counter+1,R3
	sts _communication_monitor_counter,R2
	.dbline 2332
; 		 
;  		 if ((data1 & 0x01) != 0){	 // preset D
	sbrs R20,0
	rjmp L616
	.dbline 2332
	.dbline 2333
; 		 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2334
; 		 	   screen = PRESET_SCREEN;	 //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2335
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2336
;  	   	 	   if (((input & 0x80) != 0) && (preset_selector == LEFT)){
	lds R2,_input
	sbrs R2,7
	rjmp L618
	lds R2,_preset_selector
	tst R2
	brne L618
	.dbline 2336
	.dbline 2337
; 			   	  input |=  0x80;	  	 // turn on preset D
	lds R24,_input
	ori R24,128
	sts _input,R24
	.dbline 2338
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 2339
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 2340
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2341
; 				  preset_selector = RIGHT;
	ldi R24,1
	sts _preset_selector,R24
	.dbline 2342
; 			   	  }
	xjmp L619
L618:
	.dbline 2343
; 			   else if (((input & 0x80) != 0) && (preset_selector == RIGHT)){
	lds R2,_input
	sbrs R2,7
	rjmp L620
	lds R24,_preset_selector
	cpi R24,1
	brne L620
	.dbline 2343
	.dbline 2344
; 			   	  input |=  0x80;	  	 // turn on preset D
	mov R24,R2
	ori R24,128
	sts _input,R24
	.dbline 2345
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 2346
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 2347
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2348
; 			   	  preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 2349
; 			 	  }
	xjmp L621
L620:
	.dbline 2350
; 			   else if (((input & 0x80) != 0) && (preset_selector == LEFT_AND_RIGHT)){
	lds R2,_input
	sbrs R2,7
	rjmp L622
	lds R24,_preset_selector
	cpi R24,2
	brne L622
	.dbline 2350
	.dbline 2351
; 			   	  input |=  0x80;	  	 // turn on preset D
	mov R24,R2
	ori R24,128
	sts _input,R24
	.dbline 2352
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 2353
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 2354
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2355
; 			   	  preset_selector = LEFT_PLUS_RIGHT;
	ldi R24,3
	sts _preset_selector,R24
	.dbline 2356
; 			 	  }
	xjmp L623
L622:
	.dbline 2357
; 			   else if (((input & 0x80) != 0) && (preset_selector == LEFT_PLUS_RIGHT)){
	lds R2,_input
	sbrs R2,7
	rjmp L624
	lds R24,_preset_selector
	cpi R24,3
	brne L624
	.dbline 2357
	.dbline 2358
; 			   	  input &= ~0x80;		// turn off preset D
	mov R24,R2
	andi R24,127
	sts _input,R24
	.dbline 2359
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2360
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 2361
; 				  preset_selector = LEFT_AND_RIGHT_OFF;
	ldi R24,255
	sts _preset_selector,R24
	.dbline 2362
; 			   	  }
	xjmp L625
L624:
	.dbline 2363
; 			   else{
	.dbline 2364
; 			   	  input |=  0x80;	  	 // turn on preset D
	lds R24,_input
	ori R24,128
	sts _input,R24
	.dbline 2365
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 2366
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 2367
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2368
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 2369
; 			   	  }
L625:
L623:
L621:
L619:
	.dbline 2370
; 		 	}
L616:
	.dbline 2371
; 		 	if ((data1 & 0x04) != 0){ 	// preset C
	sbrs R20,2
	rjmp L626
	.dbline 2371
	.dbline 2372
;  	   	 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2373
; 		 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2374
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2376
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   if (((input & 0x20) != 0) && (preset_selector == LEFT)){
	lds R2,_input
	sbrs R2,5
	rjmp L628
	lds R2,_preset_selector
	tst R2
	brne L628
	.dbline 2376
	.dbline 2377
; 			   	  input |=  0x20;	  	 // turn on preset C
	lds R24,_input
	ori R24,32
	sts _input,R24
	.dbline 2378
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 2379
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 2380
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2381
; 				  preset_selector = RIGHT;
	ldi R24,1
	sts _preset_selector,R24
	.dbline 2382
; 			   	  }
	xjmp L629
L628:
	.dbline 2383
; 			   else if (((input & 0x20) != 0) && (preset_selector == RIGHT)){
	lds R2,_input
	sbrs R2,5
	rjmp L630
	lds R24,_preset_selector
	cpi R24,1
	brne L630
	.dbline 2383
	.dbline 2384
; 			   	  input |=  0x20;	  	 // turn on preset C
	mov R24,R2
	ori R24,32
	sts _input,R24
	.dbline 2385
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 2386
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 2387
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2388
; 				  preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 2389
; 			   	  }
	xjmp L631
L630:
	.dbline 2390
; 			   else if (((input & 0x20) != 0) && (preset_selector == LEFT_AND_RIGHT)){
	lds R2,_input
	sbrs R2,5
	rjmp L632
	lds R24,_preset_selector
	cpi R24,2
	brne L632
	.dbline 2390
	.dbline 2391
; 			   	  input |=  0x20;	  	 // turn on preset C
	mov R24,R2
	ori R24,32
	sts _input,R24
	.dbline 2392
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 2393
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 2394
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2395
; 				  preset_selector = LEFT_PLUS_RIGHT;
	ldi R24,3
	sts _preset_selector,R24
	.dbline 2396
; 			   	  }
	xjmp L633
L632:
	.dbline 2397
; 			   else if (((input & 0x20) != 0) && (preset_selector == LEFT_PLUS_RIGHT)){
	lds R2,_input
	sbrs R2,5
	rjmp L634
	lds R24,_preset_selector
	cpi R24,3
	brne L634
	.dbline 2397
	.dbline 2398
; 			   	  input &= ~0x20;		// turn off preset C
	mov R24,R2
	andi R24,223
	sts _input,R24
	.dbline 2399
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2400
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 2401
; 				  preset_selector = LEFT_AND_RIGHT_OFF;
	ldi R24,255
	sts _preset_selector,R24
	.dbline 2402
; 			   	  }
	xjmp L635
L634:
	.dbline 2403
; 			   else{
	.dbline 2404
; 			   	  input |=  0x20;	  	 // turn on preset C
	lds R24,_input
	ori R24,32
	sts _input,R24
	.dbline 2405
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 2406
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 2407
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2408
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 2409
; 			   	  }
L635:
L633:
L631:
L629:
	.dbline 2410
; 		 	}
L626:
	.dbline 2411
; 		 	if ((data1 & 0x10) != 0){ 	// preset B
	sbrs R20,4
	rjmp L636
	.dbline 2411
	.dbline 2412
;  	   	 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2413
; 		 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2414
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2416
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   if (((input & 0x08) != 0) && (preset_selector == LEFT)){
	lds R2,_input
	sbrs R2,3
	rjmp L638
	lds R2,_preset_selector
	tst R2
	brne L638
	.dbline 2416
	.dbline 2417
; 			   	  input |=  0x08;	  	 // turn on preset B
	lds R24,_input
	ori R24,8
	sts _input,R24
	.dbline 2418
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 2419
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 2420
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2421
; 				  preset_selector = RIGHT;
	ldi R24,1
	sts _preset_selector,R24
	.dbline 2422
; 			   	  }
	xjmp L639
L638:
	.dbline 2423
; 			   else if (((input & 0x08) != 0) && (preset_selector == RIGHT)){
	lds R2,_input
	sbrs R2,3
	rjmp L640
	lds R24,_preset_selector
	cpi R24,1
	brne L640
	.dbline 2423
	.dbline 2424
; 			   	  input |=  0x08;	  	 // turn on preset B
	mov R24,R2
	ori R24,8
	sts _input,R24
	.dbline 2425
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 2426
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 2427
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2428
; 				  preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 2429
; 			   	  }
	xjmp L641
L640:
	.dbline 2430
; 			   else if (((input & 0x08) != 0) && (preset_selector == LEFT_AND_RIGHT)){
	lds R2,_input
	sbrs R2,3
	rjmp L642
	lds R24,_preset_selector
	cpi R24,2
	brne L642
	.dbline 2430
	.dbline 2431
; 			   	  input |=  0x08;	  	 // turn on preset B
	mov R24,R2
	ori R24,8
	sts _input,R24
	.dbline 2432
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 2433
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 2434
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2435
; 				  preset_selector = LEFT_PLUS_RIGHT;
	ldi R24,3
	sts _preset_selector,R24
	.dbline 2436
; 			   	  }
	xjmp L643
L642:
	.dbline 2437
; 			   else if (((input & 0x08) != 0) && (preset_selector == LEFT_PLUS_RIGHT)){
	lds R2,_input
	sbrs R2,3
	rjmp L644
	lds R24,_preset_selector
	cpi R24,3
	brne L644
	.dbline 2437
	.dbline 2438
; 			   	  input &= ~0x08;		// turn off preset B
	mov R24,R2
	andi R24,247
	sts _input,R24
	.dbline 2439
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2440
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 2441
; 				  preset_selector = LEFT_AND_RIGHT_OFF;
	ldi R24,255
	sts _preset_selector,R24
	.dbline 2442
; 			   	  }
	xjmp L645
L644:
	.dbline 2443
; 			   else{
	.dbline 2444
; 			   	  input |=  0x08;	  	 // turn on preset B
	lds R24,_input
	ori R24,8
	sts _input,R24
	.dbline 2445
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 2446
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 2447
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2448
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 2449
; 			   	  }
L645:
L643:
L641:
L639:
	.dbline 2450
; 		 	}
L636:
	.dbline 2451
; 		 	if ((data1 & 0x80) != 0){ 	// preset A
	sbrs R20,7
	rjmp L646
	.dbline 2451
	.dbline 2452
;  	   	 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2453
; 		 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2454
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2456
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   if (((input & 0x01) != 0) && (preset_selector == LEFT)){
	lds R2,_input
	sbrs R2,0
	rjmp L648
	lds R2,_preset_selector
	tst R2
	brne L648
	.dbline 2456
	.dbline 2457
; 			   	  input |=  0x01;	  	 // turn on preset A
	lds R24,_input
	ori R24,1
	sts _input,R24
	.dbline 2458
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 2459
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 2460
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2461
; 				  preset_selector = RIGHT;
	ldi R24,1
	sts _preset_selector,R24
	.dbline 2462
; 			   	  }
	xjmp L649
L648:
	.dbline 2463
; 			   else if (((input & 0x01) != 0) && (preset_selector == RIGHT)){
	lds R2,_input
	sbrs R2,0
	rjmp L650
	lds R24,_preset_selector
	cpi R24,1
	brne L650
	.dbline 2463
	.dbline 2464
; 			   	  input |=  0x01;	  	 // turn on preset A
	mov R24,R2
	ori R24,1
	sts _input,R24
	.dbline 2465
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 2466
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 2467
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2468
; 				  preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 2469
; 			   	  }
	xjmp L651
L650:
	.dbline 2470
; 			   else if (((input & 0x01) != 0) && (preset_selector == LEFT_AND_RIGHT)){
	lds R2,_input
	sbrs R2,0
	rjmp L652
	lds R24,_preset_selector
	cpi R24,2
	brne L652
	.dbline 2470
	.dbline 2471
; 			   	  input |=  0x01;	  	 // turn on preset A
	mov R24,R2
	ori R24,1
	sts _input,R24
	.dbline 2472
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 2473
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 2474
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2475
; 				  preset_selector = LEFT_PLUS_RIGHT;
	ldi R24,3
	sts _preset_selector,R24
	.dbline 2476
; 			   	  }
	xjmp L653
L652:
	.dbline 2477
; 			   else if (((input & 0x01) != 0) && (preset_selector == LEFT_PLUS_RIGHT)){
	lds R2,_input
	sbrs R2,0
	rjmp L654
	lds R24,_preset_selector
	cpi R24,3
	brne L654
	.dbline 2477
	.dbline 2478
; 			   	  input &= ~0x01;		// turn off preset A
	mov R24,R2
	andi R24,254
	sts _input,R24
	.dbline 2479
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2480
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 2481
; 				  preset_selector = LEFT_AND_RIGHT_OFF;
	ldi R24,255
	sts _preset_selector,R24
	.dbline 2482
; 			   	  }
	xjmp L655
L654:
	.dbline 2483
; 			   else{
	.dbline 2484
; 			   	  input |=  0x01;	  	 // turn on preset A
	lds R24,_input
	ori R24,1
	sts _input,R24
	.dbline 2485
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 2486
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 2487
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2488
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 2489
; 			   	  }
L655:
L653:
L651:
L649:
	.dbline 2490
; 		    }
L646:
	.dbline 2494
; 		 
; 		 // SOURCE CHANGES
; 		 
; 		 if ((data1 & 0x02) != 0){ 	// input 4
	sbrs R20,1
	rjmp L656
	.dbline 2494
	.dbline 2496
;  	   	 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 2497
; 		 	screen_display = INFORMATION_SCREEN;	 // display the source screen
	sts _screen_display,R2
	.dbline 2498
; 		 	preset = 0;
	sts _preset,R2
	.dbline 2499
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2500
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2501
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2503
; 		 
; 		 	communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 2505
; 		 
; 			if ((input & 0x40) == 0){
	lds R2,_input
	sbrc R2,6
	rjmp L658
	.dbline 2505
	.dbline 2506
; 			   input |=  0x40;	 // turn on input 4
	mov R24,R2
	ori R24,64
	sts _input,R24
	.dbline 2507
; 			   input &= ~0x16;   // turn off input 1-3
	andi R24,233
	sts _input,R24
	.dbline 2508
; 			   input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 2509
; 			   }
L658:
	.dbline 2510
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 2511
; 		 }
L656:
	.dbline 2512
; 		 if ((data1 & 0x08) != 0){ 	// input 3
	sbrs R20,3
	rjmp L660
	.dbline 2512
	.dbline 2514
;  	   	 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 2515
; 		 	screen_display = INFORMATION_SCREEN;	 // display the source screen
	sts _screen_display,R2
	.dbline 2516
; 		 	preset = 0;
	sts _preset,R2
	.dbline 2517
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2518
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2519
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2521
; 		 
; 		 	communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 2523
; 		 
; 			if ((input & 0x10) == 0){
	lds R2,_input
	sbrc R2,4
	rjmp L662
	.dbline 2523
	.dbline 2524
; 			   input |= 0x10;	 // turn on input 3
	mov R24,R2
	ori R24,16
	sts _input,R24
	.dbline 2525
; 			   input &= ~0x46;	 // turn off input 1,2 and 4
	andi R24,185
	sts _input,R24
	.dbline 2526
; 			   input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	.dbline 2527
; 			   }
L662:
	.dbline 2528
; 		  PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 2529
; 		 }
L660:
	.dbline 2530
;  		 if ((data1 & 0x20) != 0){ 	// input 2
	sbrs R20,5
	rjmp L664
	.dbline 2530
	.dbline 2532
; 		 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 2533
; 		 	screen_display = INFORMATION_SCREEN;	 // display the source screen
	sts _screen_display,R2
	.dbline 2534
; 		 	preset = 0;
	sts _preset,R2
	.dbline 2535
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2536
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2537
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2539
; 		    
; 			communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 2541
; 		 
; 			if ((input & 0x04) == 0){
	lds R2,_input
	sbrc R2,2
	rjmp L666
	.dbline 2541
	.dbline 2542
; 			   input |= 0x04;	 // turn on input 2
	mov R24,R2
	ori R24,4
	sts _input,R24
	.dbline 2543
; 			   input &= ~0x52;	 // turn off input 1,3 and 4
	andi R24,173
	sts _input,R24
	.dbline 2544
; 			   input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	.dbline 2545
; 			   }
L666:
	.dbline 2546
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 2547
; 		 }
L664:
	.dbline 2548
;  		 if ((data1 & 0x40) != 0){ 	// input 1
	sbrs R20,6
	rjmp L668
	.dbline 2548
	.dbline 2550
; 		 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		    screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 2551
; 		 	screen_display = INFORMATION_SCREEN;	 // display the source screen
	sts _screen_display,R2
	.dbline 2552
; 		 	preset = 0;
	sts _preset,R2
	.dbline 2553
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2554
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2555
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2557
; 		 
; 		    communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 2559
; 		 
; 			if ((input & 0x02) == 0){
	lds R2,_input
	sbrc R2,1
	rjmp L670
	.dbline 2559
	.dbline 2560
; 			   input |= 0x02;	 // turn on input 1
	mov R24,R2
	ori R24,2
	sts _input,R24
	.dbline 2561
; 			   input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 2562
; 			   input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	.dbline 2563
; 			   }
L670:
	.dbline 2564
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 2565
; 		 }
L668:
	.dbline 2566
; 		 SAVE_INPUT_SOURCE_INFORMATION();
	xcall _SAVE_INPUT_SOURCE_INFORMATION
	.dbline 2567
; 	  	 PROCESS_AUDIO_SOURCE(source);
	lds R16,_source
	xcall _PROCESS_AUDIO_SOURCE
	.dbline 2569
; 		 
; 		 break;
	xjmp L580
L672:
	.dbline 2572
; 	
; 	case LEFT_MIX_SCREEN:
; 		 refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2574
; 		 
; 		 communication_mode = LEFT_MIX_SCREEN;
	ldi R24,11
	sts _communication_mode,R24
	.dbline 2576
; 		 
; 		 if (preset_index == PRESETA){
	lds R2,_preset_index
	tst R2
	brne L673
	.dbline 2576
	.dbline 2577
; 			STORE_MIX_CHANNELS_VALUESA_L(data1);
	mov R16,R20
	xcall _STORE_MIX_CHANNELS_VALUESA_L
	.dbline 2578
; 			REFRESH_MIX_OUTPUT_LEDSA_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSA_L
	.dbline 2579
; 			command1 = mix_channelsA_Ldata;
	lds R2,_mix_channelsA_Ldata
	sts _command1,R2
	.dbline 2580
; 			}
L673:
	.dbline 2582
; 		 
; 		 if (preset_index == PRESETB){
	lds R24,_preset_index
	cpi R24,1
	brne L675
	.dbline 2582
	.dbline 2583
; 		 	STORE_MIX_CHANNELS_VALUESB_L(data1);
	mov R16,R20
	xcall _STORE_MIX_CHANNELS_VALUESB_L
	.dbline 2584
; 			REFRESH_MIX_OUTPUT_LEDSB_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSB_L
	.dbline 2585
; 			command1 = mix_channelsB_Ldata;
	lds R2,_mix_channelsB_Ldata
	sts _command1,R2
	.dbline 2586
; 			}
L675:
	.dbline 2588
; 		 
; 		 if (preset_index == PRESETC){
	lds R24,_preset_index
	cpi R24,2
	brne L677
	.dbline 2588
	.dbline 2589
; 		 	STORE_MIX_CHANNELS_VALUESC_L(data1);
	mov R16,R20
	xcall _STORE_MIX_CHANNELS_VALUESC_L
	.dbline 2590
; 			REFRESH_MIX_OUTPUT_LEDSC_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSC_L
	.dbline 2591
; 			command1 = mix_channelsC_Ldata;
	lds R2,_mix_channelsC_Ldata
	sts _command1,R2
	.dbline 2592
; 			}
L677:
	.dbline 2594
; 		 
; 		 if (preset_index == PRESETD){
	lds R24,_preset_index
	cpi R24,3
	brne L679
	.dbline 2594
	.dbline 2595
; 		 	STORE_MIX_CHANNELS_VALUESD_L(data1);
	mov R16,R20
	xcall _STORE_MIX_CHANNELS_VALUESD_L
	.dbline 2596
; 			REFRESH_MIX_OUTPUT_LEDSD_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSD_L
	.dbline 2597
; 			command1 = mix_channelsD_Ldata;
	lds R2,_mix_channelsD_Ldata
	sts _command1,R2
	.dbline 2598
; 			}
L679:
	.dbline 2600
; 			
; 		 user_change = YES;		   // do not show the MIX SETUP window
	ldi R24,1
	sts _user_change,R24
	.dbline 2602
; 		 		  
; 		 break;
	xjmp L580
X11:
	.dbline 2606
; 	
; 	case SETUP_SCREEN:
; 		 // if in SETUP the pushbuttons will do nothing
; 		 break;
	.dbline 2610
; 	
; 	case SYSTEM_SETUP_SCREEN:
; 		 // if in SYSTEM SETUP the pushbuttons will do nothing
; 		 break;
	.dbline 2614
; 	
; 	case ASSIGN_SETUP_SCREEN:
; 		 // if in ASSIGN SETUP the pushbuttons will do nothing
; 		 break;
	.dbline 2618
; 		 
; 	case VERSION_SCREEN:
; 		 // if in VERSION the pushbuttons will do nothing
; 		 break;
	.dbline 2622
; 	
; 	case INPUT_SCREEN:
; 		 // if in INPUT the pushbuttons will do nothing
; 		 break;
L686:
	.dbline 2625
; 	
; 	case RIGHT_MIX_SCREEN:
; 		 refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2627
; 		 
; 		 communication_mode = RIGHT_MIX_SCREEN;
	ldi R24,12
	sts _communication_mode,R24
	.dbline 2629
; 		 
; 		 if (preset_index == PRESETA){
	lds R2,_preset_index
	tst R2
	brne L687
	.dbline 2629
	.dbline 2630
; 			STORE_MIX_CHANNELS_VALUESA_R(data1);
	mov R16,R20
	xcall _STORE_MIX_CHANNELS_VALUESA_R
	.dbline 2631
; 			REFRESH_MIX_OUTPUT_LEDSA_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSA_R
	.dbline 2632
; 			command2 = mix_channelsA_Rdata;
	lds R2,_mix_channelsA_Rdata
	sts _command2,R2
	.dbline 2633
; 			}
L687:
	.dbline 2634
; 		 if (preset_index == PRESETB){
	lds R24,_preset_index
	cpi R24,1
	brne L689
	.dbline 2634
	.dbline 2635
; 		    STORE_MIX_CHANNELS_VALUESB_R(data1);
	mov R16,R20
	xcall _STORE_MIX_CHANNELS_VALUESB_R
	.dbline 2636
; 			REFRESH_MIX_OUTPUT_LEDSB_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSB_R
	.dbline 2637
; 			command2 = mix_channelsB_Rdata;
	lds R2,_mix_channelsB_Rdata
	sts _command2,R2
	.dbline 2638
; 			}
L689:
	.dbline 2639
; 		 if (preset_index == PRESETC){
	lds R24,_preset_index
	cpi R24,2
	brne L691
	.dbline 2639
	.dbline 2640
; 		 	STORE_MIX_CHANNELS_VALUESC_R(data1);
	mov R16,R20
	xcall _STORE_MIX_CHANNELS_VALUESC_R
	.dbline 2641
; 			REFRESH_MIX_OUTPUT_LEDSC_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSC_R
	.dbline 2642
; 			command2 = mix_channelsC_Rdata;
	lds R2,_mix_channelsC_Rdata
	sts _command2,R2
	.dbline 2643
; 			}
L691:
	.dbline 2644
; 		 if (preset_index == PRESETD){
	lds R24,_preset_index
	cpi R24,3
	brne L693
	.dbline 2644
	.dbline 2645
; 		 	STORE_MIX_CHANNELS_VALUESD_R(data1);
	mov R16,R20
	xcall _STORE_MIX_CHANNELS_VALUESD_R
	.dbline 2646
; 			REFRESH_MIX_OUTPUT_LEDSD_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSD_R
	.dbline 2647
; 			command2 = mix_channelsD_Rdata;
	lds R2,_mix_channelsD_Rdata
	sts _command2,R2
	.dbline 2648
; 			}
L693:
	.dbline 2650
; 			
; 		 user_change = YES;		   // do not show the MIX SETUP window
	ldi R24,1
	sts _user_change,R24
	.dbline 2652
; 		 		  
; 		 break;
	xjmp L580
L579:
	.dbline 2656
; 		 
; 	default:			// different source inputs
;  		 //refresh = YES;	   //you must update the screen to acknowledge the change
; 		 PROCESS_AUDIO_SOURCE(source);
	lds R16,_source
	xcall _PROCESS_AUDIO_SOURCE
	.dbline 2657
; 		 activity_counter = 0;		//reset the counter for supplementary screens
	clr R2
	clr R3
	sts _activity_counter+1,R3
	sts _activity_counter,R2
	.dbline 2659
; 
; 		 communication_monitor_counter = 0;
	sts _communication_monitor_counter+1,R3
	sts _communication_monitor_counter,R2
	.dbline 2663
; 		 		   
; 		 //if (format > PCM){
; 		    
; 			if ((data1 & 0x01) != 0){	 // preset D
	sbrs R20,0
	rjmp L695
	.dbline 2663
	.dbline 2664
; 		 	   screen = PRESET_SCREEN;	 //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2665
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2667
;  	   	 	   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 2669
; 		 
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2670
; 		 	   if ((input & 0x80) == 0){
	lds R2,_input
	sbrc R2,7
	rjmp L697
	.dbline 2670
	.dbline 2671
; 			   	  input |=  0x80;	  	 // turn on preset D
	mov R24,R2
	ori R24,128
	sts _input,R24
	.dbline 2672
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 2673
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 2674
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2675
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 2676
; 			   	  }
L697:
	.dbline 2677
; 		 	}
L695:
	.dbline 2678
; 		 	if ((data1 & 0x04) != 0){ 	// preset C
	sbrs R20,2
	rjmp L699
	.dbline 2678
	.dbline 2679
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2680
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2683
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 2685
; 		 			   
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2686
; 		 	   if ((input & 0x20) == 0){
	lds R2,_input
	sbrc R2,5
	rjmp L701
	.dbline 2686
	.dbline 2687
; 			   	  input |=  0x20;	  	 // turn on preset C
	mov R24,R2
	ori R24,32
	sts _input,R24
	.dbline 2688
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 2689
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 2690
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2691
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 2692
; 			   	  }
L701:
	.dbline 2693
; 		 	}
L699:
	.dbline 2694
; 		 	if ((data1 & 0x10) != 0){ 	// preset B
	sbrs R20,4
	rjmp L703
	.dbline 2694
	.dbline 2695
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2696
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2699
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 2701
; 		 
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2702
; 		 	   if ((input & 0x08) == 0){
	lds R2,_input
	sbrc R2,3
	rjmp L705
	.dbline 2702
	.dbline 2703
; 			   	  input |=  0x08;	  	 // turn on preset B
	mov R24,R2
	ori R24,8
	sts _input,R24
	.dbline 2704
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 2705
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 2706
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2707
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 2708
; 			   	  }
L705:
	.dbline 2709
; 		 	}
L703:
	.dbline 2710
; 		 	if ((data1 & 0x80) != 0){ 	// preset A
	sbrs R20,7
	rjmp L707
	.dbline 2710
	.dbline 2711
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2712
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2715
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 2717
; 		 
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2718
; 		 	   if ((input & 0x01) == 0){
	lds R2,_input
	sbrc R2,0
	rjmp L709
	.dbline 2718
	.dbline 2719
; 			   	  input |=  0x01;	  	 // turn on preset A
	mov R24,R2
	ori R24,1
	sts _input,R24
	.dbline 2720
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 2721
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 2722
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2723
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 2724
; 			   	  }
L709:
	.dbline 2725
; 		    }
L707:
	.dbline 2727
;  		 
; 		 if ((data1 & 0x02) != 0){ 	// input 4
	sbrs R20,1
	rjmp L711
	.dbline 2727
	.dbline 2728
;  	   	 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
	ldi R24,9999
	ldi R25,39
	sts _activity_counter+1,R25
	sts _activity_counter,R24
	.dbline 2731
; 		 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	//screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2732
; 		 	input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2733
; 			preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2734
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2736
; 		 	
; 			communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 2738
; 		    
; 			if ((input & 0x40) == 0){
	lds R2,_input
	sbrc R2,6
	rjmp L713
	.dbline 2738
	.dbline 2739
; 			   input |=  0x40;	 // turn on input 4
	mov R24,R2
	ori R24,64
	sts _input,R24
	.dbline 2740
; 			   input &= ~0x16;   // turn off input 1-3
	andi R24,233
	sts _input,R24
	.dbline 2741
; 			   input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 2742
; 			   }
L713:
	.dbline 2743
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 2744
; 		 }
L711:
	.dbline 2745
; 		 if ((data1 & 0x08) != 0){ 	// input 3
	sbrs R20,3
	rjmp L715
	.dbline 2745
	.dbline 2746
;  	   	 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
	ldi R24,9999
	ldi R25,39
	sts _activity_counter+1,R25
	sts _activity_counter,R24
	.dbline 2748
; 		 	
; 			communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 2752
; 						
; 			//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	//screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2753
; 		 	input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2754
; 			preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2755
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2756
; 		 	if ((input & 0x10) == 0){
	lds R2,_input
	sbrc R2,4
	rjmp L717
	.dbline 2756
	.dbline 2757
; 			   input |= 0x10;	 // turn on input 3
	mov R24,R2
	ori R24,16
	sts _input,R24
	.dbline 2758
; 			   input &= ~0x46;	 // turn off input 1,2 and 4
	andi R24,185
	sts _input,R24
	.dbline 2759
; 			   input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	.dbline 2760
; 			   }
L717:
	.dbline 2761
; 		  PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 2762
; 		 }
L715:
	.dbline 2763
;  		 if ((data1 & 0x20) != 0){ 	// input 2
	sbrs R20,5
	rjmp L719
	.dbline 2763
	.dbline 2764
; 		 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
	ldi R24,9999
	ldi R25,39
	sts _activity_counter+1,R25
	sts _activity_counter,R24
	.dbline 2766
; 		 	
; 			communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 2770
; 			
; 			//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	//screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2771
; 		 	input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2772
; 			preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2773
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2774
; 		 	if ((input & 0x04) == 0){
	lds R2,_input
	sbrc R2,2
	rjmp L721
	.dbline 2774
	.dbline 2775
; 			   input |= 0x04;	 // turn on input 2
	mov R24,R2
	ori R24,4
	sts _input,R24
	.dbline 2776
; 			   input &= ~0x52;	 // turn off input 1,3 and 4
	andi R24,173
	sts _input,R24
	.dbline 2777
; 			   input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	.dbline 2778
; 			   }
L721:
	.dbline 2779
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 2780
; 		 }
L719:
	.dbline 2781
;  		 if ((data1 & 0x40) != 0){ 	// input 1
	sbrs R20,6
	rjmp L723
	.dbline 2781
	.dbline 2782
; 		 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
	ldi R24,9999
	ldi R25,39
	sts _activity_counter+1,R25
	sts _activity_counter,R24
	.dbline 2784
; 		 	
; 			communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 2788
; 			
; 			//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		    //screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2789
; 		 	input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2790
; 			preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2791
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2792
; 		    if ((input & 0x02) == 0){
	lds R2,_input
	sbrc R2,1
	rjmp L725
	.dbline 2792
	.dbline 2793
; 			   input |= 0x02;	 // turn on input 1
	mov R24,R2
	ori R24,2
	sts _input,R24
	.dbline 2794
; 			   input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 2795
; 			   input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	.dbline 2796
; 			   }
L725:
	.dbline 2797
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 2798
; 		 }
L723:
	.dbline 2799
; 	  SAVE_INPUT_SOURCE_INFORMATION();
	xcall _SAVE_INPUT_SOURCE_INFORMATION
	.dbline 2800
; 	  PROCESS_AUDIO_SOURCE(source);
	lds R16,_source
	xcall _PROCESS_AUDIO_SOURCE
	.dbline 2801
; 	  }
L580:
	.dbline 2802
;  	 PORTA = OUTPUT_LEDS(input, 0xFF);
	ldi R18,255
	lds R16,_input
	xcall _OUTPUT_LEDS
	out 0x1b,R16
	.dbline 2803
; 	 input_refresh = NO;
	clr R2
	sts _input_refresh,R2
	.dbline 2804
;  	 }
L577:
	.dbline 2805
L575:
	.dbline -2
L283:
	xcall pop_gset2
	.dbline 0 ; func end
	ret
	.dbsym r data1 20 c
	.dbend
	.dbfunc e MODE5_PRESET_SOURCES _MODE5_PRESET_SOURCES fV
	.even
_MODE5_PRESET_SOURCES::
	.dbline -1
	.dbline 2809
;    }
; }
; /*************************************************************/
; void MODE5_PRESET_SOURCES(void)
; {
	.dbline 2810
;  	if (input_number == NO1){
	lds R24,_input_number
	cpi R24,49
	brne L730
	.dbline 2810
	.dbline 2811
; 	   *(presets + Preset_Offset - 7) = chI;
	ldi R24,73
	sts _presets+7-7,R24
	.dbline 2812
; 	   *(presets + Preset_Offset - 6) = chn;
	ldi R24,110
	sts _presets+7-6,R24
	.dbline 2813
; 	   *(presets + Preset_Offset - 5) = NO1;
	ldi R24,49
	sts _presets+7-5,R24
	.dbline 2814
; 	   }
	xjmp L731
L730:
	.dbline 2815
;  	else if (input_number == NO2){
	lds R24,_input_number
	cpi R24,50
	brne L738
	.dbline 2815
	.dbline 2816
; 	   *(presets + Preset_Offset - 7) = chI;
	ldi R24,73
	sts _presets+7-7,R24
	.dbline 2817
; 	   *(presets + Preset_Offset - 6) = chn;
	ldi R24,110
	sts _presets+7-6,R24
	.dbline 2818
; 	   *(presets + Preset_Offset - 5) = NO2;
	ldi R24,50
	sts _presets+7-5,R24
	.dbline 2819
; 	   }
	xjmp L739
L738:
	.dbline 2820
;     else if (input_number == NO3){
	lds R24,_input_number
	cpi R24,51
	brne L746
	.dbline 2820
	.dbline 2821
; 	   *(presets + Preset_Offset - 7) = chI;
	ldi R24,73
	sts _presets+7-7,R24
	.dbline 2822
; 	   *(presets + Preset_Offset - 6) = chn;
	ldi R24,110
	sts _presets+7-6,R24
	.dbline 2823
; 	   *(presets + Preset_Offset - 5) = NO3;
	ldi R24,51
	sts _presets+7-5,R24
	.dbline 2824
; 	   }
	xjmp L747
L746:
	.dbline 2825
;     else if (input_number == NO4){
	lds R24,_input_number
	cpi R24,52
	brne L754
	.dbline 2825
	.dbline 2826
; 	   *(presets + Preset_Offset - 7) = chI;
	ldi R24,73
	sts _presets+7-7,R24
	.dbline 2827
; 	   *(presets + Preset_Offset - 6) = chn;
	ldi R24,110
	sts _presets+7-6,R24
	.dbline 2828
; 	   *(presets + Preset_Offset - 5) = NO4;
	ldi R24,52
	sts _presets+7-5,R24
	.dbline 2829
; 	   }
L754:
L747:
L739:
L731:
	.dbline 2831
; 	   
;     if ((input & PRESET_MASK) == 0){
	lds R24,_input
	andi R24,169
	breq X44
	xjmp L762
X44:
	.dbline 2831
	.dbline 2832
;  	   *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 2833
; 	   *(presets + Preset_Offset - 3) = chL;
	ldi R24,76
	sts _presets+7-3,R24
	.dbline 2834
; 	   *(presets + Preset_Offset - 2) = cho;
	ldi R24,111
	sts _presets+7-2,R24
	.dbline 2835
; 	   *(presets + Preset_Offset - 1) = chR;
	ldi R24,82
	sts _presets+7-1,R24
	.dbline 2836
; 	   *(presets + Preset_Offset - 0) = cho;
	ldi R24,111
	sts _presets+7,R24
	.dbline 2839
	lds R24,_source
	cpi R24,11
	breq L776
	cpi R24,16
	breq L776
	cpi R24,21
	brne L773
L776:
	.dbline 2839
; 
; 	   
; 	   if ((source == SET1_AES75) || (source == SET2_AES75) || (source == SET3_AES75)){
	.dbline 2840
;  	   	  *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 2841
; 	   	  *(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 2842
; 	   	  *(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 2843
;  	   	  if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L779
	.dbline 2844
; 	   	  	 *(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
L779:
	.dbline 2845
; 	   	  if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L782
	.dbline 2846
; 	  	   	 *(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
L782:
	.dbline 2847
; 	   	  if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L785
	.dbline 2848
; 	   	   	 *(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L785:
	.dbline 2850
; 	
; 	   	  *(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 2851
; 	   	  *(line2 + Audio_Offset + 5) = NO7;
	ldi R24,55
	sts _line2+5,R24
	.dbline 2852
; 	   	  *(line2 + Audio_Offset + 6) = NO5;
	ldi R24,53
	sts _line2+6,R24
	.dbline 2853
;  	   	  *(line2 + Audio_Offset + 7) = OMEGA;
	ldi R24,18
	sts _line2+7,R24
	.dbline 2854
; 	   	  }
	xjmp L763
L773:
	.dbline 2856
	lds R24,_source
	cpi R24,18
	breq L794
	cpi R24,23
	brne L792
L794:
	.dbline 2856
; 	   
; 	   else if ((source == SET2_SDI12) || (source == SET3_SDI12)){
	.dbline 2857
; 	   	  if (HD_SD == SD)
	lds R24,_HD_SD
	cpi R24,1
	brne L795
	.dbline 2858
; 		  	 *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	xjmp L796
L795:
	.dbline 2859
; 		  else if (HD_SD == HD)
	lds R2,_HD_SD
	tst R2
	brne L797
	.dbline 2860
; 		     *(line2 + Audio_Offset + 0) = chH;
	ldi R24,72
	sts _line2,R24
L797:
L796:
	.dbline 2861
; 		  *(line2 + Audio_Offset + 1) = NO1;
	ldi R24,49
	sts _line2+1,R24
	.dbline 2862
; 		  *(line2 + Audio_Offset + 2) = NO2;
	ldi R24,50
	sts _line2+2,R24
	.dbline 2863
; 		  *(line2 + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _line2+3,R24
	.dbline 2865
; 
; 		  *(line2 + Audio_Offset + 4) = SPACE;
	sts _line2+4,R24
	.dbline 2866
; 	   	  *(line2 + Audio_Offset + 5) = NO1;
	ldi R24,49
	sts _line2+5,R24
	.dbline 2867
; 	   	  *(line2 + Audio_Offset + 6) = DASH;
	ldi R24,45
	sts _line2+6,R24
	.dbline 2868
; 	   	  *(line2 + Audio_Offset + 7) = NO4;
	ldi R24,52
	sts _line2+7,R24
	.dbline 2869
; 	      }
	xjmp L763
L792:
	.dbline 2870
	lds R24,_source
	cpi R24,19
	breq L808
	cpi R24,24
	brne L806
L808:
	.dbline 2870
; 	   else if ((source == SET2_SDI34) || (source == SET3_SDI34)){
	.dbline 2871
; 	   	  if (HD_SD == SD)
	lds R24,_HD_SD
	cpi R24,1
	brne L809
	.dbline 2872
; 		  	 *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	xjmp L810
L809:
	.dbline 2873
; 		  else if (HD_SD == HD)
	lds R2,_HD_SD
	tst R2
	brne L811
	.dbline 2874
; 		     *(line2 + Audio_Offset + 0) = chH;
	ldi R24,72
	sts _line2,R24
L811:
L810:
	.dbline 2875
; 		  *(line2 + Audio_Offset + 1) = NO3;
	ldi R24,51
	sts _line2+1,R24
	.dbline 2876
; 		  *(line2 + Audio_Offset + 2) = NO4;
	ldi R24,52
	sts _line2+2,R24
	.dbline 2877
; 		  *(line2 + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _line2+3,R24
	.dbline 2879
; 
; 		  *(line2 + Audio_Offset + 4) = SPACE;
	sts _line2+4,R24
	.dbline 2880
; 	   	  *(line2 + Audio_Offset + 5) = NO5;
	ldi R24,53
	sts _line2+5,R24
	.dbline 2881
; 	   	  *(line2 + Audio_Offset + 6) = DASH;
	ldi R24,45
	sts _line2+6,R24
	.dbline 2882
; 	   	  *(line2 + Audio_Offset + 7) = NO8;
	ldi R24,56
	sts _line2+7,R24
	.dbline 2883
; 	   	  }
	xjmp L763
L806:
	.dbline 2885
	lds R24,_source
	cpi R24,12
	breq L823
	cpi R24,17
	breq L823
	cpi R24,22
	breq X45
	xjmp L763
X45:
L823:
	.dbline 2885
; 
; 	   else if ((source == SET1_AES110) || (source == SET2_AES110) || (source == SET3_AES110)){
	.dbline 2886
;  	   		*(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 2887
; 	   		*(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 2888
; 	   		*(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 2889
; 	   		if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L826
	.dbline 2890
; 	   		   *(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
L826:
	.dbline 2891
; 	   		if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L829
	.dbline 2892
; 	   		   *(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
L829:
	.dbline 2893
; 	   		if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L832
	.dbline 2894
; 	   		   *(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L832:
	.dbline 2896
; 	
; 	   		*(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 2897
; 	   		*(line2 + Audio_Offset + 5) = NO1;
	ldi R24,49
	sts _line2+5,R24
	.dbline 2898
; 	   		*(line2 + Audio_Offset + 6) = NO1;
	sts _line2+6,R24
	.dbline 2899
; 	   		*(line2 + Audio_Offset + 7) = NO0;
	ldi R24,48
	sts _line2+7,R24
	.dbline 2900
; 	   		}
	.dbline 2910
; 	   
; 	  
; //	   else{
; //	   	  *(line2 + Audio_Offset + 4) = SPACE;
; //	   	  *(line2 + Audio_Offset + 5) = NO1;
; //	   	  *(line2 + Audio_Offset + 6) = DASH;
; //   	  *(line2 + Audio_Offset + 7) = NO4;
; //	      }
; 		  
; 	   }
	xjmp L763
L762:
	.dbline 2911
;     else if (preset == chA){
	lds R24,_preset
	cpi R24,65
	breq X46
	xjmp L839
X46:
	.dbline 2911
	.dbline 2913
	lds R24,_source
	cpi R24,16
	breq L843
	cpi R24,21
	brne L841
L843:
	.dbline 2913
;  	   
; 	   if ((source == SET2_AES75) || (source == SET3_AES75)){
	.dbline 2914
; 	   	  *(line2 + Audio_Offset + 0) = NO7;
	ldi R24,55
	sts _line2,R24
	.dbline 2915
; 		  *(line2 + Audio_Offset + 1) = NO5;
	ldi R24,53
	sts _line2+1,R24
	.dbline 2916
; 		  *(line2 + Audio_Offset + 2) = OMEGA;
	ldi R24,18
	sts _line2+2,R24
	.dbline 2917
; 		  *(line2 + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _line2+3,R24
	.dbline 2918
; 		  }
	xjmp L842
L841:
	.dbline 2919
	lds R24,_source
	cpi R24,17
	breq L849
	cpi R24,22
	brne L847
L849:
	.dbline 2919
; 	   else if ((source == SET2_AES110) || (source == SET3_AES110)){
	.dbline 2920
; 	   	  *(line2 + Audio_Offset + 0) = NO1;
	ldi R24,49
	sts _line2,R24
	.dbline 2921
; 		  *(line2 + Audio_Offset + 1) = NO1;
	sts _line2+1,R24
	.dbline 2922
; 		  *(line2 + Audio_Offset + 2) = NO0;
	ldi R24,48
	sts _line2+2,R24
	.dbline 2923
; 		  *(line2 + Audio_Offset + 3) = OMEGA;
	ldi R24,18
	sts _line2+3,R24
	.dbline 2924
; 		  }
	xjmp L848
L847:
	.dbline 2925
	lds R24,_source
	cpi R24,18
	breq L855
	cpi R24,23
	brne L853
L855:
	.dbline 2925
; 	   else if ((source == SET2_SDI12) || (source == SET3_SDI12)){
	.dbline 2926
; 	   	  *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 2927
; 		  *(line2 + Audio_Offset + 1) = NO1;
	ldi R24,49
	sts _line2+1,R24
	.dbline 2928
; 		  *(line2 + Audio_Offset + 2) = NO2;
	ldi R24,50
	sts _line2+2,R24
	.dbline 2929
; 		  *(line2 + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _line2+3,R24
	.dbline 2930
; 	      }
	xjmp L854
L853:
	.dbline 2932
	lds R24,_source
	cpi R24,19
	breq L861
	cpi R24,24
	brne L859
L861:
	.dbline 2932
; 	   
; 	   else if ((source == SET2_SDI34) || (source == SET3_SDI34)){
	.dbline 2933
; 	   	  *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 2934
; 		  *(line2 + Audio_Offset + 1) = NO3;
	ldi R24,51
	sts _line2+1,R24
	.dbline 2935
; 		  *(line2 + Audio_Offset + 2) = NO4;
	ldi R24,52
	sts _line2+2,R24
	.dbline 2936
; 		  *(line2 + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _line2+3,R24
	.dbline 2937
; 	   	  }
L859:
L854:
L848:
L842:
	.dbline 2939
; 	   
; 	   if (preset_selector == LEFT){
	lds R2,_preset_selector
	tst R2
	brne L865
	.dbline 2939
	.dbline 2940
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 2941
; 	   	  *(presets + Preset_Offset - 3) = chC;
	ldi R24,67
	sts _presets+7-3,R24
	.dbline 2942
; 	   	  *(presets + Preset_Offset - 2) = chh;
	ldi R24,104
	sts _presets+7-2,R24
	.dbline 2943
; 	   	  *(presets + Preset_Offset - 1) = NO1;
	ldi R24,49
	sts _presets+7-1,R24
	.dbline 2944
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 2946
; 	   
; 		  *(line2 + Audio_Offset + 5) = chC;
	ldi R24,67
	sts _line2+5,R24
	.dbline 2947
; 	   	  *(line2 + Audio_Offset + 6) = chh;
	ldi R24,104
	sts _line2+6,R24
	.dbline 2948
; 	   	  *(line2 + Audio_Offset + 7) = NO1;
	ldi R24,49
	sts _line2+7,R24
	.dbline 2949
; 	   	  }
	xjmp L840
L865:
	.dbline 2951
; 	   
; 	   else if (preset_selector == RIGHT){
	lds R24,_preset_selector
	cpi R24,1
	brne L879
	.dbline 2951
	.dbline 2952
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 2953
; 	   	  *(presets + Preset_Offset - 3) = chC;
	ldi R24,67
	sts _presets+7-3,R24
	.dbline 2954
; 	   	  *(presets + Preset_Offset - 2) = chh;
	ldi R24,104
	sts _presets+7-2,R24
	.dbline 2955
; 	   	  *(presets + Preset_Offset - 1) = NO2;
	ldi R24,50
	sts _presets+7-1,R24
	.dbline 2956
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 2958
; 	   	  
; 		  *(line2 + Audio_Offset + 5) = chC;
	ldi R24,67
	sts _line2+5,R24
	.dbline 2959
; 	   	  *(line2 + Audio_Offset + 6) = chh;
	ldi R24,104
	sts _line2+6,R24
	.dbline 2960
; 	   	  *(line2 + Audio_Offset + 7) = NO2;
	ldi R24,50
	sts _line2+7,R24
	.dbline 2961
; 	   	  }
	xjmp L840
L879:
	.dbline 2962
; 	   else if (preset_selector == LEFT_AND_RIGHT){
	lds R24,_preset_selector
	cpi R24,2
	brne L893
	.dbline 2962
	.dbline 2963
; 	      *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 2964
; 	   	  *(presets + Preset_Offset - 3) = NO1;
	ldi R24,49
	sts _presets+7-3,R24
	.dbline 2965
; 	   	  *(presets + Preset_Offset - 2) = F_SLASH;
	ldi R24,47
	sts _presets+7-2,R24
	.dbline 2966
; 	   	  *(presets + Preset_Offset - 1) = NO2;
	ldi R24,50
	sts _presets+7-1,R24
	.dbline 2967
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 2969
; 	   	  
; 		  *(line2 + Audio_Offset + 5) = NO1;
	ldi R24,49
	sts _line2+5,R24
	.dbline 2970
; 	   	  *(line2 + Audio_Offset + 6) = F_SLASH;
	ldi R24,47
	sts _line2+6,R24
	.dbline 2971
; 	   	  *(line2 + Audio_Offset + 7) = NO2;
	ldi R24,50
	sts _line2+7,R24
	.dbline 2972
; 	   	  }
	xjmp L840
L893:
	.dbline 2973
; 	   else if (preset_selector == LEFT_PLUS_RIGHT){
	lds R24,_preset_selector
	cpi R24,3
	breq X47
	xjmp L840
X47:
	.dbline 2973
	.dbline 2974
; 	      *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 2975
; 	   	  *(presets + Preset_Offset - 3) = NO1;
	ldi R24,49
	sts _presets+7-3,R24
	.dbline 2976
; 	   	  *(presets + Preset_Offset - 2) = PLUS;
	ldi R24,43
	sts _presets+7-2,R24
	.dbline 2977
; 	   	  *(presets + Preset_Offset - 1) = NO2;
	ldi R24,50
	sts _presets+7-1,R24
	.dbline 2978
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 2980
; 	   	  
; 		  *(line2 + Audio_Offset + 5) = NO1;
	ldi R24,49
	sts _line2+5,R24
	.dbline 2981
; 	   	  *(line2 + Audio_Offset + 6) = PLUS;
	ldi R24,43
	sts _line2+6,R24
	.dbline 2982
; 	   	  *(line2 + Audio_Offset + 7) = NO2;
	ldi R24,50
	sts _line2+7,R24
	.dbline 2983
; 	   	  }
	.dbline 2984
; 	   }
	xjmp L840
L839:
	.dbline 2985
;     else if (preset == chB){
	lds R24,_preset
	cpi R24,66
	breq X48
	xjmp L921
X48:
	.dbline 2985
	.dbline 2986
	lds R24,_source
	cpi R24,16
	breq L925
	cpi R24,21
	brne L923
L925:
	.dbline 2986
;  	   if ((source == SET2_AES75) || (source == SET3_AES75)){
	.dbline 2987
; 	   	  *(line2 + Audio_Offset + 0) = NO7;
	ldi R24,55
	sts _line2,R24
	.dbline 2988
; 		  *(line2 + Audio_Offset + 1) = NO5;
	ldi R24,53
	sts _line2+1,R24
	.dbline 2989
; 		  *(line2 + Audio_Offset + 2) = OMEGA;
	ldi R24,18
	sts _line2+2,R24
	.dbline 2990
; 		  *(line2 + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _line2+3,R24
	.dbline 2991
; 		  }
	xjmp L924
L923:
	.dbline 2992
	lds R24,_source
	cpi R24,17
	breq L931
	cpi R24,22
	brne L929
L931:
	.dbline 2992
; 	   else if ((source == SET2_AES110) || (source == SET3_AES110)){
	.dbline 2993
; 	   	  *(line2 + Audio_Offset + 0) = NO1;
	ldi R24,49
	sts _line2,R24
	.dbline 2994
; 		  *(line2 + Audio_Offset + 1) = NO1;
	sts _line2+1,R24
	.dbline 2995
; 		  *(line2 + Audio_Offset + 2) = NO0;
	ldi R24,48
	sts _line2+2,R24
	.dbline 2996
; 		  *(line2 + Audio_Offset + 3) = OMEGA;
	ldi R24,18
	sts _line2+3,R24
	.dbline 2997
; 		  }
	xjmp L930
L929:
	.dbline 2998
	lds R24,_source
	cpi R24,18
	breq L937
	cpi R24,23
	brne L935
L937:
	.dbline 2998
; 	   else if ((source == SET2_SDI12) || (source == SET3_SDI12)){
	.dbline 2999
; 	   	  *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 3000
; 		  *(line2 + Audio_Offset + 1) = NO1;
	ldi R24,49
	sts _line2+1,R24
	.dbline 3001
; 		  *(line2 + Audio_Offset + 2) = NO2;
	ldi R24,50
	sts _line2+2,R24
	.dbline 3002
; 		  *(line2 + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _line2+3,R24
	.dbline 3003
; 	      }
	xjmp L936
L935:
	.dbline 3004
	lds R24,_source
	cpi R24,19
	breq L943
	cpi R24,24
	brne L941
L943:
	.dbline 3004
; 	   else if ((source == SET2_SDI34) || (source == SET3_SDI34)){
	.dbline 3005
; 	   	  *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 3006
; 		  *(line2 + Audio_Offset + 1) = NO3;
	ldi R24,51
	sts _line2+1,R24
	.dbline 3007
; 		  *(line2 + Audio_Offset + 2) = NO4;
	ldi R24,52
	sts _line2+2,R24
	.dbline 3008
; 		  *(line2 + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _line2+3,R24
	.dbline 3009
; 	   	  }
L941:
L936:
L930:
L924:
	.dbline 3011
; 	   
; 	   if (preset_selector == LEFT){
	lds R2,_preset_selector
	tst R2
	brne L947
	.dbline 3011
	.dbline 3012
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 3013
; 	   	  *(presets + Preset_Offset - 3) = chC;
	ldi R24,67
	sts _presets+7-3,R24
	.dbline 3014
; 	   	  *(presets + Preset_Offset - 2) = chh;
	ldi R24,104
	sts _presets+7-2,R24
	.dbline 3015
; 	   	  *(presets + Preset_Offset - 1) = NO3;
	ldi R24,51
	sts _presets+7-1,R24
	.dbline 3016
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 3018
; 		  
; 		  *(line2 + Audio_Offset + 5) = chC;
	ldi R24,67
	sts _line2+5,R24
	.dbline 3019
; 	   	  *(line2 + Audio_Offset + 6) = chh;
	ldi R24,104
	sts _line2+6,R24
	.dbline 3020
; 	   	  *(line2 + Audio_Offset + 7) = NO3;
	ldi R24,51
	sts _line2+7,R24
	.dbline 3021
; 	   	  }
	xjmp L922
L947:
	.dbline 3022
; 	   else if (preset_selector == RIGHT){
	lds R24,_preset_selector
	cpi R24,1
	brne L961
	.dbline 3022
	.dbline 3023
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 3024
; 	   	  *(presets + Preset_Offset - 3) = chC;
	ldi R24,67
	sts _presets+7-3,R24
	.dbline 3025
; 	   	  *(presets + Preset_Offset - 2) = chh;
	ldi R24,104
	sts _presets+7-2,R24
	.dbline 3026
; 	   	  *(presets + Preset_Offset - 1) = NO4;
	ldi R24,52
	sts _presets+7-1,R24
	.dbline 3027
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 3029
; 		  
; 		  *(line2 + Audio_Offset + 5) = chC;
	ldi R24,67
	sts _line2+5,R24
	.dbline 3030
; 	   	  *(line2 + Audio_Offset + 6) = chh;
	ldi R24,104
	sts _line2+6,R24
	.dbline 3031
; 	   	  *(line2 + Audio_Offset + 7) = NO4;
	ldi R24,52
	sts _line2+7,R24
	.dbline 3032
; 	   	  }
	xjmp L922
L961:
	.dbline 3033
; 	   else if (preset_selector == LEFT_AND_RIGHT){
	lds R24,_preset_selector
	cpi R24,2
	brne L975
	.dbline 3033
	.dbline 3034
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 3035
; 	   	  *(presets + Preset_Offset - 3) = NO3;
	ldi R24,51
	sts _presets+7-3,R24
	.dbline 3036
; 	   	  *(presets + Preset_Offset - 2) = F_SLASH;
	ldi R24,47
	sts _presets+7-2,R24
	.dbline 3037
; 	   	  *(presets + Preset_Offset - 1) = NO4;
	ldi R24,52
	sts _presets+7-1,R24
	.dbline 3038
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 3040
; 		  
; 		  *(line2 + Audio_Offset + 5) = NO3;
	ldi R24,51
	sts _line2+5,R24
	.dbline 3041
; 	   	  *(line2 + Audio_Offset + 6) = F_SLASH;
	ldi R24,47
	sts _line2+6,R24
	.dbline 3042
; 	   	  *(line2 + Audio_Offset + 7) = NO4;
	ldi R24,52
	sts _line2+7,R24
	.dbline 3043
; 	   	  }
	xjmp L922
L975:
	.dbline 3044
; 	   else if (preset_selector == LEFT_PLUS_RIGHT){
	lds R24,_preset_selector
	cpi R24,3
	breq X49
	xjmp L922
X49:
	.dbline 3044
	.dbline 3045
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 3046
; 	   	  *(presets + Preset_Offset - 3) = NO3;
	ldi R24,51
	sts _presets+7-3,R24
	.dbline 3047
; 	   	  *(presets + Preset_Offset - 2) = PLUS;
	ldi R24,43
	sts _presets+7-2,R24
	.dbline 3048
; 	   	  *(presets + Preset_Offset - 1) = NO4;
	ldi R24,52
	sts _presets+7-1,R24
	.dbline 3049
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 3051
; 		  
; 		  *(line2 + Audio_Offset + 5) = NO3;
	ldi R24,51
	sts _line2+5,R24
	.dbline 3052
; 	   	  *(line2 + Audio_Offset + 6) = PLUS;
	ldi R24,43
	sts _line2+6,R24
	.dbline 3053
; 	   	  *(line2 + Audio_Offset + 7) = NO4;
	ldi R24,52
	sts _line2+7,R24
	.dbline 3054
; 	   	  }  
	.dbline 3055
; 	   }
	xjmp L922
L921:
	.dbline 3056
;     else if (preset == chC){
	lds R24,_preset
	cpi R24,67
	breq X50
	xjmp L1003
X50:
	.dbline 3056
	.dbline 3057
	lds R24,_source
	cpi R24,16
	breq L1007
	cpi R24,21
	brne L1005
L1007:
	.dbline 3057
;  	   if ((source == SET2_AES75) || (source == SET3_AES75)){
	.dbline 3058
; 	   	  *(line2 + Audio_Offset + 0) = NO7;
	ldi R24,55
	sts _line2,R24
	.dbline 3059
; 		  *(line2 + Audio_Offset + 1) = NO5;
	ldi R24,53
	sts _line2+1,R24
	.dbline 3060
; 		  *(line2 + Audio_Offset + 2) = OMEGA;
	ldi R24,18
	sts _line2+2,R24
	.dbline 3061
; 		  *(line2 + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _line2+3,R24
	.dbline 3062
; 		  }
	xjmp L1006
L1005:
	.dbline 3063
	lds R24,_source
	cpi R24,17
	breq L1013
	cpi R24,22
	brne L1011
L1013:
	.dbline 3063
; 	   else if ((source == SET2_AES110) || (source == SET3_AES110)){
	.dbline 3064
; 	   	  *(line2 + Audio_Offset + 0) = NO1;
	ldi R24,49
	sts _line2,R24
	.dbline 3065
; 		  *(line2 + Audio_Offset + 1) = NO1;
	sts _line2+1,R24
	.dbline 3066
; 		  *(line2 + Audio_Offset + 2) = NO0;
	ldi R24,48
	sts _line2+2,R24
	.dbline 3067
; 		  *(line2 + Audio_Offset + 3) = OMEGA;
	ldi R24,18
	sts _line2+3,R24
	.dbline 3068
; 		  }
	xjmp L1012
L1011:
	.dbline 3069
	lds R24,_source
	cpi R24,18
	breq L1019
	cpi R24,23
	brne L1017
L1019:
	.dbline 3069
; 	   else if ((source == SET2_SDI12) || (source == SET3_SDI12)){
	.dbline 3070
; 	   	  *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 3071
; 		  *(line2 + Audio_Offset + 1) = NO1;
	ldi R24,49
	sts _line2+1,R24
	.dbline 3072
; 		  *(line2 + Audio_Offset + 2) = NO2;
	ldi R24,50
	sts _line2+2,R24
	.dbline 3073
; 		  *(line2 + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _line2+3,R24
	.dbline 3074
; 	      }
	xjmp L1018
L1017:
	.dbline 3075
	lds R24,_source
	cpi R24,19
	breq L1025
	cpi R24,24
	brne L1023
L1025:
	.dbline 3075
; 	   else if ((source == SET2_SDI34) || (source == SET3_SDI34)){
	.dbline 3076
; 	   	  *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 3077
; 		  *(line2 + Audio_Offset + 1) = NO3;
	ldi R24,51
	sts _line2+1,R24
	.dbline 3078
; 		  *(line2 + Audio_Offset + 2) = NO4;
	ldi R24,52
	sts _line2+2,R24
	.dbline 3079
; 		  *(line2 + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _line2+3,R24
	.dbline 3080
; 	   	  }
L1023:
L1018:
L1012:
L1006:
	.dbline 3082
; 		  
; 	   if (preset_selector == LEFT){
	lds R2,_preset_selector
	tst R2
	brne L1029
	.dbline 3082
	.dbline 3083
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 3084
; 	   	  *(presets + Preset_Offset - 3) = chC;
	ldi R24,67
	sts _presets+7-3,R24
	.dbline 3085
; 	   	  *(presets + Preset_Offset - 2) = chh;
	ldi R24,104
	sts _presets+7-2,R24
	.dbline 3086
; 	   	  *(presets + Preset_Offset - 1) = NO5;
	ldi R24,53
	sts _presets+7-1,R24
	.dbline 3087
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 3089
; 	   	  
; 		  *(line2 + Audio_Offset + 5) = chC;
	ldi R24,67
	sts _line2+5,R24
	.dbline 3090
; 	   	  *(line2 + Audio_Offset + 6) = chh;
	ldi R24,104
	sts _line2+6,R24
	.dbline 3091
; 	   	  *(line2 + Audio_Offset + 7) = NO5;
	ldi R24,53
	sts _line2+7,R24
	.dbline 3092
; 	   	  }
	xjmp L1004
L1029:
	.dbline 3093
; 	   else if (preset_selector == RIGHT){
	lds R24,_preset_selector
	cpi R24,1
	brne L1043
	.dbline 3093
	.dbline 3094
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 3095
; 	   	  *(presets + Preset_Offset - 3) = chC;
	ldi R24,67
	sts _presets+7-3,R24
	.dbline 3096
; 	   	  *(presets + Preset_Offset - 2) = chh;
	ldi R24,104
	sts _presets+7-2,R24
	.dbline 3097
; 	   	  *(presets + Preset_Offset - 1) = NO6;
	ldi R24,54
	sts _presets+7-1,R24
	.dbline 3098
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 3100
; 	   	  
; 		  *(line2 + Audio_Offset + 5) = chC;
	ldi R24,67
	sts _line2+5,R24
	.dbline 3101
; 	   	  *(line2 + Audio_Offset + 6) = chh;
	ldi R24,104
	sts _line2+6,R24
	.dbline 3102
; 	   	  *(line2 + Audio_Offset + 7) = NO6;
	ldi R24,54
	sts _line2+7,R24
	.dbline 3103
; 	   	  }
	xjmp L1004
L1043:
	.dbline 3104
; 	   else if (preset_selector == LEFT_AND_RIGHT){
	lds R24,_preset_selector
	cpi R24,2
	brne L1057
	.dbline 3104
	.dbline 3105
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 3106
; 	   	  *(presets + Preset_Offset - 3) = NO5;
	ldi R24,53
	sts _presets+7-3,R24
	.dbline 3107
; 	   	  *(presets + Preset_Offset - 2) = F_SLASH;
	ldi R24,47
	sts _presets+7-2,R24
	.dbline 3108
; 	   	  *(presets + Preset_Offset - 1) = NO6;
	ldi R24,54
	sts _presets+7-1,R24
	.dbline 3109
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 3111
; 	   	  
; 		  *(line2 + Audio_Offset + 5) = NO5;
	ldi R24,53
	sts _line2+5,R24
	.dbline 3112
; 	   	  *(line2 + Audio_Offset + 6) = F_SLASH;
	ldi R24,47
	sts _line2+6,R24
	.dbline 3113
; 	   	  *(line2 + Audio_Offset + 7) = NO6;
	ldi R24,54
	sts _line2+7,R24
	.dbline 3114
; 	   	  }
	xjmp L1004
L1057:
	.dbline 3115
; 		else if (preset_selector == LEFT_PLUS_RIGHT){
	lds R24,_preset_selector
	cpi R24,3
	breq X51
	xjmp L1004
X51:
	.dbline 3115
	.dbline 3116
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 3117
; 	   	  *(presets + Preset_Offset - 3) = NO5;
	ldi R24,53
	sts _presets+7-3,R24
	.dbline 3118
; 	   	  *(presets + Preset_Offset - 2) = PLUS;
	ldi R24,43
	sts _presets+7-2,R24
	.dbline 3119
; 	   	  *(presets + Preset_Offset - 1) = NO6;
	ldi R24,54
	sts _presets+7-1,R24
	.dbline 3120
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 3122
; 	   	  
; 		  *(line2 + Audio_Offset + 5) = NO5;
	ldi R24,53
	sts _line2+5,R24
	.dbline 3123
; 	   	  *(line2 + Audio_Offset + 6) = PLUS;
	ldi R24,43
	sts _line2+6,R24
	.dbline 3124
; 	   	  *(line2 + Audio_Offset + 7) = NO6;
	ldi R24,54
	sts _line2+7,R24
	.dbline 3125
; 	   	  }
	.dbline 3126
; 		}
	xjmp L1004
L1003:
	.dbline 3127
;     else if (preset == chD){
	lds R24,_preset
	cpi R24,68
	breq X52
	xjmp L1085
X52:
	.dbline 3127
	.dbline 3128
	lds R24,_source
	cpi R24,16
	breq L1089
	cpi R24,21
	brne L1087
L1089:
	.dbline 3128
;  	   if ((source == SET2_AES75) || (source == SET3_AES75)){
	.dbline 3129
; 	   	  *(line2 + Audio_Offset + 0) = NO7;
	ldi R24,55
	sts _line2,R24
	.dbline 3130
; 		  *(line2 + Audio_Offset + 1) = NO5;
	ldi R24,53
	sts _line2+1,R24
	.dbline 3131
; 		  *(line2 + Audio_Offset + 2) = OMEGA;
	ldi R24,18
	sts _line2+2,R24
	.dbline 3132
; 		  *(line2 + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _line2+3,R24
	.dbline 3133
; 		  }
	xjmp L1088
L1087:
	.dbline 3134
	lds R24,_source
	cpi R24,17
	breq L1095
	cpi R24,22
	brne L1093
L1095:
	.dbline 3134
; 	   else if ((source == SET2_AES110) || (source == SET3_AES110)){
	.dbline 3135
; 	   	  *(line2 + Audio_Offset + 0) = NO1;
	ldi R24,49
	sts _line2,R24
	.dbline 3136
; 		  *(line2 + Audio_Offset + 1) = NO1;
	sts _line2+1,R24
	.dbline 3137
; 		  *(line2 + Audio_Offset + 2) = NO0;
	ldi R24,48
	sts _line2+2,R24
	.dbline 3138
; 		  *(line2 + Audio_Offset + 3) = OMEGA;
	ldi R24,18
	sts _line2+3,R24
	.dbline 3139
; 		  }
	xjmp L1094
L1093:
	.dbline 3140
	lds R24,_source
	cpi R24,18
	breq L1101
	cpi R24,23
	brne L1099
L1101:
	.dbline 3140
; 	   else if ((source == SET2_SDI12) || (source == SET3_SDI12)){
	.dbline 3141
; 	   	  *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 3142
; 		  *(line2 + Audio_Offset + 1) = NO1;
	ldi R24,49
	sts _line2+1,R24
	.dbline 3143
; 		  *(line2 + Audio_Offset + 2) = NO2;
	ldi R24,50
	sts _line2+2,R24
	.dbline 3144
; 		  *(line2 + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _line2+3,R24
	.dbline 3145
; 	      }
	xjmp L1100
L1099:
	.dbline 3146
	lds R24,_source
	cpi R24,19
	breq L1107
	cpi R24,24
	brne L1105
L1107:
	.dbline 3146
; 	   else if ((source == SET2_SDI34) || (source == SET3_SDI34)){
	.dbline 3147
; 	   	  *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 3148
; 		  *(line2 + Audio_Offset + 1) = NO3;
	ldi R24,51
	sts _line2+1,R24
	.dbline 3149
; 		  *(line2 + Audio_Offset + 2) = NO4;
	ldi R24,52
	sts _line2+2,R24
	.dbline 3150
; 		  *(line2 + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _line2+3,R24
	.dbline 3151
; 	   	  }
L1105:
L1100:
L1094:
L1088:
	.dbline 3153
; 		  
; 	   if (preset_selector == LEFT){
	lds R2,_preset_selector
	tst R2
	brne L1111
	.dbline 3153
	.dbline 3154
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 3155
; 	   	  *(presets + Preset_Offset - 3) = chC;
	ldi R24,67
	sts _presets+7-3,R24
	.dbline 3156
; 	   	  *(presets + Preset_Offset - 2) = chh;
	ldi R24,104
	sts _presets+7-2,R24
	.dbline 3157
; 	   	  *(presets + Preset_Offset - 1) = NO7;
	ldi R24,55
	sts _presets+7-1,R24
	.dbline 3158
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 3160
; 	   	  
; 		  *(line2 + Audio_Offset + 5) = chC;
	ldi R24,67
	sts _line2+5,R24
	.dbline 3161
; 	   	  *(line2 + Audio_Offset + 6) = chh;
	ldi R24,104
	sts _line2+6,R24
	.dbline 3162
; 	   	  *(line2 + Audio_Offset + 7) = NO7;
	ldi R24,55
	sts _line2+7,R24
	.dbline 3163
; 	   	  }
L1111:
	.dbline 3164
; 	   if (preset_selector == RIGHT){
	lds R24,_preset_selector
	cpi R24,1
	brne L1125
	.dbline 3164
	.dbline 3165
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 3166
; 	   	  *(presets + Preset_Offset - 3) = chC;
	ldi R24,67
	sts _presets+7-3,R24
	.dbline 3167
; 	   	  *(presets + Preset_Offset - 2) = chh;
	ldi R24,104
	sts _presets+7-2,R24
	.dbline 3168
; 	   	  *(presets + Preset_Offset - 1) = NO8;
	ldi R24,56
	sts _presets+7-1,R24
	.dbline 3169
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 3171
; 	   	  
; 		  *(line2 + Audio_Offset + 5) = chC;
	ldi R24,67
	sts _line2+5,R24
	.dbline 3172
; 	   	  *(line2 + Audio_Offset + 6) = chh;
	ldi R24,104
	sts _line2+6,R24
	.dbline 3173
; 	   	  *(line2 + Audio_Offset + 7) = NO8;
	ldi R24,56
	sts _line2+7,R24
	.dbline 3174
; 	   	  }
L1125:
	.dbline 3175
; 	   if (preset_selector == LEFT_AND_RIGHT){
	lds R24,_preset_selector
	cpi R24,2
	brne L1139
	.dbline 3175
	.dbline 3176
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 3177
; 	   	  *(presets + Preset_Offset - 3) = NO7;
	ldi R24,55
	sts _presets+7-3,R24
	.dbline 3178
; 	   	  *(presets + Preset_Offset - 2) = F_SLASH;
	ldi R24,47
	sts _presets+7-2,R24
	.dbline 3179
; 	   	  *(presets + Preset_Offset - 1) = NO8;
	ldi R24,56
	sts _presets+7-1,R24
	.dbline 3180
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 3182
; 	   	  
; 		  *(line2 + Audio_Offset + 5) = NO7;
	ldi R24,55
	sts _line2+5,R24
	.dbline 3183
; 	   	  *(line2 + Audio_Offset + 6) = F_SLASH;
	ldi R24,47
	sts _line2+6,R24
	.dbline 3184
; 	   	  *(line2 + Audio_Offset + 7) = NO8;
	ldi R24,56
	sts _line2+7,R24
	.dbline 3185
; 	   	  }
L1139:
	.dbline 3186
; 		if (preset_selector == LEFT_PLUS_RIGHT){
	lds R24,_preset_selector
	cpi R24,3
	brne L1153
	.dbline 3186
	.dbline 3187
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 3188
; 	   	  *(presets + Preset_Offset - 3) = NO7;
	ldi R24,55
	sts _presets+7-3,R24
	.dbline 3189
; 	   	  *(presets + Preset_Offset - 2) = PLUS;
	ldi R24,43
	sts _presets+7-2,R24
	.dbline 3190
; 	   	  *(presets + Preset_Offset - 1) = NO8;
	ldi R24,56
	sts _presets+7-1,R24
	.dbline 3191
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 3193
; 	   	  
; 		  *(line2 + Audio_Offset + 5) = NO7;
	ldi R24,55
	sts _line2+5,R24
	.dbline 3194
; 	   	  *(line2 + Audio_Offset + 6) = PLUS;
	ldi R24,43
	sts _line2+6,R24
	.dbline 3195
; 	   	  *(line2 + Audio_Offset + 7) = NO8;
	ldi R24,56
	sts _line2+7,R24
	.dbline 3196
; 	   	  }
L1153:
	.dbline 3197
; 	}
L1085:
L1004:
L922:
L840:
L763:
	.dbline -2
L729:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e MODE5_INPUT_SOURCES _MODE5_INPUT_SOURCES fV
	.even
_MODE5_INPUT_SOURCES::
	.dbline -1
	.dbline 3202
; }
; 
; /************************************************************/
; void MODE5_INPUT_SOURCES(void)
; {
	.dbline 3204
	lds R24,_source
	cpi R24,11
	breq L1171
	cpi R24,16
	breq L1171
	cpi R24,21
	brne L1168
L1171:
	.dbline 3204
; // if (source == SET1_AES75){
;   if ((source == SET1_AES75) || (source == SET2_AES75) || (source == SET3_AES75)){
	.dbline 3205
;  	*(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 3206
; 	*(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 3207
; 	*(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 3208
;  	if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1174
	.dbline 3209
; 	   *(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
L1174:
	.dbline 3210
; 	if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1177
	.dbline 3211
; 	   *(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
L1177:
	.dbline 3212
; 	if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1180
	.dbline 3213
; 	   *(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L1180:
	.dbline 3215
; 	
; 	*(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 3216
; 	*(line2 + Audio_Offset + 5) = NO7;
	ldi R24,55
	sts _line2+5,R24
	.dbline 3217
; 	*(line2 + Audio_Offset + 6) = NO5;
	ldi R24,53
	sts _line2+6,R24
	.dbline 3218
;  	*(line2 + Audio_Offset + 7) = OMEGA;
	ldi R24,18
	sts _line2+7,R24
	.dbline 3219
; 	}
	xjmp L1169
L1168:
	.dbline 3233
	lds R24,_source
	cpi R24,12
	breq L1190
	cpi R24,17
	breq L1190
	cpi R24,22
	brne L1187
L1190:
	.dbline 3233
;  
; // else if ((source == SET2_AES75) || (source == SET3_AES75)){
; //    if (mode5_setup == SET2)
; //		*(line2 + Audio_Offset + 0) = NO2;
; //	else if (mode5_setup == SET3)
; //		*(line2 + Audio_Offset + 0) = NO3;
; 	
; //	*(line2 + Audio_Offset + 1) = NO7;
; //	*(line2 + Audio_Offset + 2) = NO5;
; // 	*(line2 + Audio_Offset + 3) = OMEGA;
; //	}
;  
; // else if (source == SET1_AES110){
;   else if ((source == SET1_AES110) || (source == SET2_AES110) || (source == SET3_AES110)){
	.dbline 3234
;  	*(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 3235
; 	*(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 3236
; 	*(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 3237
; 	if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1193
	.dbline 3238
; 	   *(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
L1193:
	.dbline 3239
; 	if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1196
	.dbline 3240
; 	   *(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
L1196:
	.dbline 3241
; 	if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1199
	.dbline 3242
; 	   *(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L1199:
	.dbline 3244
; 	
; 	*(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 3245
; 	*(line2 + Audio_Offset + 5) = NO1;
	ldi R24,49
	sts _line2+5,R24
	.dbline 3246
; 	*(line2 + Audio_Offset + 6) = NO1;
	sts _line2+6,R24
	.dbline 3247
; 	*(line2 + Audio_Offset + 7) = NO0;
	ldi R24,48
	sts _line2+7,R24
	.dbline 3248
; 	}
	xjmp L1188
L1187:
	.dbline 3263
	lds R24,_source
	cpi R24,10
	breq L1209
	cpi R24,15
	breq L1209
	cpi R24,20
	brne L1206
L1209:
	.dbline 3263
;  
; // else if ((source == SET2_AES110) || (source == SET3_AES110)){
; // 	if (mode5_setup == SET2)
; //		*(line2 + Audio_Offset + 0) = NO2;
; //	else if (mode5_setup == SET3)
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
	.dbline 3264
;  	*(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 3265
; 	*(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 3266
; 	*(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 3267
;  	if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1212
	.dbline 3268
; 	   *(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
L1212:
	.dbline 3269
; 	if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1215
	.dbline 3270
; 	   *(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
L1215:
	.dbline 3271
; 	if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1218
	.dbline 3272
; 	   *(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L1218:
	.dbline 3274
; 	
; 	*(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 3275
; 	*(line2 + Audio_Offset + 5) = chA;
	ldi R24,65
	sts _line2+5,R24
	.dbline 3276
; 	*(line2 + Audio_Offset + 6) = chL;
	ldi R24,76
	sts _line2+6,R24
	.dbline 3277
;  	*(line2 + Audio_Offset + 7) = chG;
	ldi R24,71
	sts _line2+7,R24
	.dbline 3278
; 	}
	xjmp L1207
L1206:
	.dbline 3293
	lds R24,_source
	cpi R24,13
	breq L1228
	cpi R24,18
	breq L1228
	cpi R24,23
	breq X53
	xjmp L1225
X53:
L1228:
	.dbline 3293
; 	
; // else if ((source == SET2_ANALOG) || (source == SET3_ANALOG)){
; // 	if (mode5_setup == SET2)
; //		*(line2 + Audio_Offset + 0) = NO2;
; //	else if (mode5_setup == SET3)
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
	.dbline 3294
;  	if (HD_SD == SD){
	lds R24,_HD_SD
	cpi R24,1
	brne L1229
	.dbline 3294
	.dbline 3295
; 	   	  *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 3296
; 		  *(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 3297
; 	   	  *(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 3298
;  	   	  if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1233
	.dbline 3299
; 	   	  	 *(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
L1233:
	.dbline 3300
; 		  if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1236
	.dbline 3301
; 	   	  	 *(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
L1236:
	.dbline 3302
; 		  if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1239
	.dbline 3303
; 	   	  	 *(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L1239:
	.dbline 3305
; 		  
; 		  *(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 3306
; 		  *(line2 + Audio_Offset + 5) = chS;
	ldi R24,83
	sts _line2+5,R24
	.dbline 3307
; 	   	  *(line2 + Audio_Offset + 6) = NO1;
	ldi R24,49
	sts _line2+6,R24
	.dbline 3308
;  	   	  *(line2 + Audio_Offset + 7) = NO2;
	ldi R24,50
	sts _line2+7,R24
	.dbline 3309
; 	   	  }
	xjmp L1226
L1229:
	.dbline 3310
; 	else if (HD_SD == HD){
	lds R2,_HD_SD
	tst R2
	breq X54
	xjmp L1226
X54:
	.dbline 3310
	.dbline 3311
; 	      *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 3312
; 		  *(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 3313
; 	   	  *(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 3314
;  	   	  if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1250
	.dbline 3315
; 	   	  	 *(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
L1250:
	.dbline 3316
; 		  if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1253
	.dbline 3317
; 	   	  	 *(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
L1253:
	.dbline 3318
; 		  if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1256
	.dbline 3319
; 	   	  	 *(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L1256:
	.dbline 3321
; 	   	  
; 		  *(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 3322
; 		  *(line2 + Audio_Offset + 5) = chH;
	ldi R24,72
	sts _line2+5,R24
	.dbline 3323
; 	   	  *(line2 + Audio_Offset + 6) = NO1;
	ldi R24,49
	sts _line2+6,R24
	.dbline 3324
;  	   	  *(line2 + Audio_Offset + 7) = NO2;
	ldi R24,50
	sts _line2+7,R24
	.dbline 3325
; 	   	  }
	.dbline 3326
; 	}
	xjmp L1226
L1225:
	.dbline 3369
	lds R24,_source
	cpi R24,14
	breq L1266
	cpi R24,19
	breq L1266
	cpi R24,24
	breq X55
	xjmp L1263
X55:
L1266:
	.dbline 3369
;  
; // else if ((source == SET2_SDI12) || (source == SET3_SDI12)){
; // 	if ((input & PRESET_MASK) == 0){
; //	   if (HD_SD == SD){
; //	   	  if (mode5_setup == SET2)
; //		  	   *(line2 + Audio_Offset + 0) = NO2;
; //		  else if (mode5_setup == SET3)
; //		  	   *(line2 + Audio_Offset + 0) = NO3;
; 	
; //		  *(line2 + Audio_Offset + 1) = chS;
; //	   	  *(line2 + Audio_Offset + 2) = chD;
; //	   	  *(line2 + Audio_Offset + 3) = SPACE;
; //	   	  }
; //	   else if (HD_SD == HD){
; //	      if (mode5_setup == SET2)
; //		  	   *(line2 + Audio_Offset + 0) = NO2;
; //		  else if (mode5_setup == SET3)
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
	.dbline 3370
;  	if (HD_SD == SD){
	lds R24,_HD_SD
	cpi R24,1
	brne L1267
	.dbline 3370
	.dbline 3371
; 	   	  *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 3372
; 		  *(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 3373
; 	   	  *(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 3374
;  	   	  if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1271
	.dbline 3375
; 	   	  	 *(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
L1271:
	.dbline 3376
; 		  if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1274
	.dbline 3377
; 	   	  	 *(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
L1274:
	.dbline 3378
; 		  if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1277
	.dbline 3379
; 	   	  	 *(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L1277:
	.dbline 3381
; 		  
; 		  *(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 3382
; 		  *(line2 + Audio_Offset + 5) = chS;
	ldi R24,83
	sts _line2+5,R24
	.dbline 3383
; 	   	  *(line2 + Audio_Offset + 6) = NO3;
	ldi R24,51
	sts _line2+6,R24
	.dbline 3384
;  	   	  *(line2 + Audio_Offset + 7) = NO4;
	ldi R24,52
	sts _line2+7,R24
	.dbline 3385
; 	   	  }
	xjmp L1268
L1267:
	.dbline 3386
; 	else if (HD_SD == HD){
	lds R2,_HD_SD
	tst R2
	brne L1284
	.dbline 3386
	.dbline 3387
; 	      *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 3388
; 		  *(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 3389
; 	   	  *(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 3390
;  	   	  if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1288
	.dbline 3391
; 	   	  	 *(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
L1288:
	.dbline 3392
; 		  if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1291
	.dbline 3393
; 	   	  	 *(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
L1291:
	.dbline 3394
; 		  if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1294
	.dbline 3395
; 	   	  	 *(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L1294:
	.dbline 3397
; 		  
; 		  *(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 3398
; 		  *(line2 + Audio_Offset + 5) = chH;
	ldi R24,72
	sts _line2+5,R24
	.dbline 3399
; 	   	  *(line2 + Audio_Offset + 6) = NO3;
	ldi R24,51
	sts _line2+6,R24
	.dbline 3400
;  	   	  *(line2 + Audio_Offset + 7) = NO4;
	ldi R24,52
	sts _line2+7,R24
	.dbline 3401
; 	   	  }
L1284:
L1268:
	.dbline 3402
; 	}
L1263:
L1226:
L1207:
L1188:
L1169:
	.dbline -2
L1167:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e MODE5_AUDIO_SOURCE _MODE5_AUDIO_SOURCE fV
;           temp -> R20
;  audio_source2 -> R22
	.even
_MODE5_AUDIO_SOURCE::
	xcall push_gset2
	mov R22,R16
	.dbline -1
	.dbline 3447
;  
; // else if ((source == SET2_SDI34) || (source == SET3_SDI34)){
; // 	if ((input & PRESET_MASK) == 0){
; //	   if (HD_SD == SD){
; //	   	  if (mode5_setup == SET2)
; //		  	   *(line2 + Audio_Offset + 0) = NO2;
; //		  else if (mode5_setup == SET3)
; //		  	   *(line2 + Audio_Offset + 0) = NO3;
; 	
; //		  //*(line2 + Audio_Offset + 0) = SPACE;
; //	   	  *(line2 + Audio_Offset + 1) = chS;
; //	   	  *(line2 + Audio_Offset + 2) = chD;
; // 	   	  *(line2 + Audio_Offset + 3) = SPACE;
; //	   	  }
; //	   else if (HD_SD == HD){
; //	      if (mode5_setup == SET2)
; //		  	   *(line2 + Audio_Offset + 0) = NO2;
; //		  else if (mode5_setup == SET3)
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
; void MODE5_AUDIO_SOURCE(unsigned char audio_source2)
; {
	.dbline 3471
;  unsigned char temp;
;  
;  //switch(audio_source2){
; /*	   	case ASSIGNS:
; 		 	  *(line2 + Audio_Offset) = chA;
; 			  *(line2 + Audio_Offset + 2) = SPACE;
; 			  input = preset_tally | SOURCE_CHANGE(assigns_input_source); // the input source has changed use analog information
; 			  
; 			  temp = input;
; 			  temp &= ~0xA9;
; 			  
; 			  if (temp == 0x02)
; 			  	 input_number = NO1;
; 			  else if (temp == 0x04)
; 			  	 input_number = NO2;
; 			  else if (temp == 0x10)
; 			  	 input_number = NO3;
; 			  else if (temp == 0x40)
; 			  	 input_number = NO4;
; 			  
; 			  PROCESS_ASSIGNS_OUTPUT();
; 			  break;*/
; 		
; 		input = preset_tally | MODE5_SOURCE_CHANGE(mode5_input_source); // the input source has changed use analog information
	lds R16,_mode5_input_source
	xcall _MODE5_SOURCE_CHANGE
	lds R2,_preset_tally
	or R2,R16
	sts _input,R2
	.dbline 3476
	cpi R22,10
	breq L1305
	cpi R22,15
	breq L1305
	cpi R22,20
	breq X56
	xjmp L1302
X56:
L1305:
	.dbline 3476
; 		//input = MODE5_SOURCE_CHANGE(mode5_input_source); // the input source has changed use analog information
; 			  
; 		
; 		//case ANALOG:
; 		if ((audio_source2 == SET1_ANALOG) || (audio_source2 == SET2_ANALOG) || (audio_source2 == SET3_ANALOG)){
	.dbline 3493
; 		  	 //if (mode5_setup == SET1)
; 			 //	 	*(line2 + Audio_Offset + 0) = NO1;
; 			 //else if (mode5_setup == SET2)
; 			 //	 	*(line2 + Audio_Offset + 0) = NO2;
; 			 //else if (mode5_setup == SET3)
; 			 //	 	*(line2 + Audio_Offset + 0) = NO3;
; 			 
; 			 //*(line2 + Audio_Offset + 1) = SPACE;
; 			 //*(line2 + Audio_Offset + 2) = chA;
; 		  	 //*(line2 + Audio_Offset + 3) = chn;
; 		  	 //*(line2 + Audio_Offset + 4) = cha;
; 		  	 //*(line2 + Audio_Offset + 5) = chl;
; 		  	 //*(line2 + Audio_Offset + 6) = cho;
; 		  	 //*(line2 + Audio_Offset + 7) = chg;
; 		  	 //*(line2 + Audio_Offset + 7) = SPACE;
; 			 
; 			 *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 3494
; 			 *(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 3495
; 			 *(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 3496
;  			 if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1308
	.dbline 3497
; 	   		 	*(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
L1308:
	.dbline 3498
; 			 if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1311
	.dbline 3499
; 	   		 	*(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
L1311:
	.dbline 3500
; 			 if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1314
	.dbline 3501
; 	   		 	*(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L1314:
	.dbline 3503
; 	
; 			 *(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 3504
; 			 *(line2 + Audio_Offset + 5) = chA;
	ldi R24,65
	sts _line2+5,R24
	.dbline 3505
; 			 *(line2 + Audio_Offset + 6) = chN;
	ldi R24,78
	sts _line2+6,R24
	.dbline 3506
;  			 *(line2 + Audio_Offset + 7) = chL;
	ldi R24,76
	sts _line2+7,R24
	.dbline 3512
; 	
; 			 		  	  
; //			  if ((mode != MODE3) && (mode != MODE4))
; //			  	 input = preset_tally | SOURCE_CHANGE(analog_input_source); // the input source has changed use aes75 information
; 			  
; 			  temp = input;
	lds R20,_input
	.dbline 3513
; 			  temp &= ~0xA9;
	andi R20,86
	.dbline 3515
; 			  
; 			  if (temp == 0x02)
	cpi R20,2
	brne L1321
	.dbline 3516
; 			  	input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	xjmp L1303
L1321:
	.dbline 3517
; 			  else if (temp == 0x04)
	cpi R20,4
	brne L1323
	.dbline 3518
; 			   	input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	xjmp L1303
L1323:
	.dbline 3519
; 			  else if (temp == 0x10)
	cpi R20,16
	brne L1325
	.dbline 3520
; 			   	input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	xjmp L1303
L1325:
	.dbline 3521
; 			  else if (temp == 0x40)
	cpi R20,64
	breq X57
	xjmp L1303
X57:
	.dbline 3522
; 			   	input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 3523
; 			  }
	xjmp L1303
L1302:
	.dbline 3527
	cpi R22,11
	breq L1332
	cpi R22,16
	breq L1332
	cpi R22,21
	breq X58
	xjmp L1329
X58:
L1332:
	.dbline 3527
; 			  //break;
; 					  
; 		//case AES75:
; 		else if ((audio_source2 == SET1_AES75) || (audio_source2 == SET2_AES75) || (audio_source2 == SET3_AES75)){
	.dbline 3540
; 			  //if (mode5_setup == SET1)
; 			  //	 	*(line2 + Audio_Offset + 0) = NO1;
; 			  //else if (mode5_setup == SET2)
; 			  //	 	*(line2 + Audio_Offset + 0) = NO2;
; 			  //else if (mode5_setup == SET3)
; 			  //	 	*(line2 + Audio_Offset + 0) = NO3;
; 			  	 
; 			  //*(line2 + Audio_Offset + 1) = NO7;
; 			  //*(line2 + Audio_Offset + 2) = NO5;
; 			  //*(line2 + Audio_Offset + 3) = OMEGA;
; 			  //*(line2 + Audio_Offset + 3) = SPACE;
; 			  
; 			  *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 3541
; 			  *(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 3542
; 			  *(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 3543
;  			  if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1335
	.dbline 3544
; 	   		  	 *(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
L1335:
	.dbline 3545
; 			  if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1338
	.dbline 3546
; 	   		  	 *(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
L1338:
	.dbline 3547
; 			  if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1341
	.dbline 3548
; 	   		  	 *(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L1341:
	.dbline 3550
; 	
; 			  *(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 3551
; 			  *(line2 + Audio_Offset + 5) = NO7;
	ldi R24,55
	sts _line2+5,R24
	.dbline 3552
; 			  *(line2 + Audio_Offset + 6) = NO5;
	ldi R24,53
	sts _line2+6,R24
	.dbline 3553
;  			  *(line2 + Audio_Offset + 7) = OMEGA;
	ldi R24,18
	sts _line2+7,R24
	.dbline 3578
; 	
; 			  
; 			  //if (mode5_setup == SET1){
; 			  //	 *(line2 + Audio_Offset + 0) = NO7;
; 			  //	 *(line2 + Audio_Offset + 1) = NO5;
; 			  //	 *(line2 + Audio_Offset + 2) = OMEGA;
; 			  //	 *(line2 + Audio_Offset + 3) = SPACE;
; 			  //	 *(line2 + Audio_Offset + 4) = chL;
; 			  //	 *(line2 + Audio_Offset + 5) = F_SLASH;
; 			  //	 *(line2 + Audio_Offset + 6) = chR;
; 			  //	 *(line2 + Audio_Offset + 7) = SPACE;
; 			  //	 }
; 			  
; 			   
; 			  //else{
; 			  //	 *(line2 + Audio_Offset + 4) = chL;
; 			  //	 *(line2 + Audio_Offset + 5) = cho;
; 			  //	 *(line2 + Audio_Offset + 6) = chR;
; 			  //	 *(line2 + Audio_Offset + 7) = cho;
; 			//	 }
; 			  
; //			  if ((mode != MODE3) && (mode != MODE4))
; //			  	 input = preset_tally | SOURCE_CHANGE(aes75_input_source); // the input source has changed use aes75 information
; 			  
; 			  temp = input;
	lds R20,_input
	.dbline 3579
; 			  temp &= ~0xA9;
	andi R20,86
	.dbline 3581
; 			  
; 			  if (temp == 0x02)
	cpi R20,2
	brne L1348
	.dbline 3582
; 			  	 input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	xjmp L1330
L1348:
	.dbline 3583
; 			  else if (temp == 0x04)
	cpi R20,4
	brne L1350
	.dbline 3584
; 			  	 input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	xjmp L1330
L1350:
	.dbline 3585
; 			  else if (temp == 0x10)
	cpi R20,16
	brne L1352
	.dbline 3586
; 			  	 input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	xjmp L1330
L1352:
	.dbline 3587
; 			  else if (temp == 0x40)
	cpi R20,64
	breq X59
	xjmp L1330
X59:
	.dbline 3588
; 			  	 input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 3591
; 			  
; 			  //break;
; 			  }
	xjmp L1330
L1329:
	.dbline 3594
	cpi R22,12
	breq L1359
	cpi R22,17
	breq L1359
	cpi R22,22
	breq X60
	xjmp L1356
X60:
L1359:
	.dbline 3594
; 			  
; 		//case AES110:
; 		else if ((audio_source2 == SET1_AES110) || (audio_source2 == SET2_AES110) || (audio_source2 == SET3_AES110)){
	.dbline 3607
; 		 	  //if (mode5_setup == SET1)
; 			//	 	*(line2 + Audio_Offset + 0) = NO1;
; 			 // 	 else if (mode5_setup == SET2)
; 			//	 	*(line2 + Audio_Offset + 0) = NO2;
; 			 // 	 else if (mode5_setup == SET3)
; 			//	 	*(line2 + Audio_Offset + 0) = NO3;
; 			  
; 			  //*(line2 + Audio_Offset + 1) = NO1;
; 			  //*(line2 + Audio_Offset + 2) = NO1;
; 			  //*(line2 + Audio_Offset + 3) = NO0;
; 			  //*(line2 + Audio_Offset + 3) = OMEGA;
; 			  
; 			  *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 3608
; 			  *(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 3609
; 			  *(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 3610
;  			  if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1362
	.dbline 3611
; 	   		  	 *(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
L1362:
	.dbline 3612
; 			  if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1365
	.dbline 3613
; 	   		  	 *(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
L1365:
	.dbline 3614
; 			  if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1368
	.dbline 3615
; 	   		  	 *(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L1368:
	.dbline 3617
; 	
; 			  *(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 3618
; 			  *(line2 + Audio_Offset + 5) = NO1;
	ldi R24,49
	sts _line2+5,R24
	.dbline 3619
; 			  *(line2 + Audio_Offset + 6) = NO1;
	sts _line2+6,R24
	.dbline 3620
;  			  *(line2 + Audio_Offset + 7) = NO0;
	ldi R24,48
	sts _line2+7,R24
	.dbline 3638
; 	
; 			  
; 			  //if (mode5_setup == SET1){
; 			  //	 *(line2 + Audio_Offset + 4) = SPACE;
; 			  //	 *(line2 + Audio_Offset + 5) = chL;
; 			  //	 *(line2 + Audio_Offset + 6) = F_SLASH;
; 			  //	 *(line2 + Audio_Offset + 7) = chR;
; 			  //	 }
; 			  			   
; 			  //else{
; 			  //	 *(line2 + Audio_Offset + 4) = chL;
; 			  //	 *(line2 + Audio_Offset + 5) = cho;
; 			  //	 *(line2 + Audio_Offset + 6) = chR;
; 			  //	 *(line2 + Audio_Offset + 7) = cho;
; 			//	 }
; 			  
; 			  
; 			  temp = input;
	lds R20,_input
	.dbline 3639
; 			  temp &= ~0xA9;
	andi R20,86
	.dbline 3641
; 			  
; 			  if (temp == 0x02)
	cpi R20,2
	brne L1375
	.dbline 3642
; 			  	 input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	xjmp L1357
L1375:
	.dbline 3643
; 			  else if (temp == 0x04)
	cpi R20,4
	brne L1377
	.dbline 3644
; 			  	 input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	xjmp L1357
L1377:
	.dbline 3645
; 			  else if (temp == 0x10)
	cpi R20,16
	brne L1379
	.dbline 3646
; 			  	 input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	xjmp L1357
L1379:
	.dbline 3647
; 			  else if (temp == 0x40)
	cpi R20,64
	breq X61
	xjmp L1357
X61:
	.dbline 3648
; 			  	 input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 3651
; 			  
; 			  //break;
; 			  }
	xjmp L1357
L1356:
	.dbline 3654
	cpi R22,13
	breq L1386
	cpi R22,18
	breq L1386
	cpi R22,23
	breq X62
	xjmp L1383
X62:
L1386:
	.dbline 3654
; 		
; 		//case SDI12:
; 		else if ((audio_source2 == SET1_SDI12) || (audio_source2 == SET2_SDI12) || (audio_source2 == SET3_SDI12)){
	.dbline 3655
; 			  if (HD_SD == SD){
	lds R24,_HD_SD
	cpi R24,1
	brne L1387
	.dbline 3655
	.dbline 3656
; 			  	 *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 3657
; 			  	 *(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 3658
; 			  	 *(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 3659
; 			  	 if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1391
	.dbline 3660
; 				 	*(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
	xjmp L1392
L1391:
	.dbline 3661
; 			  	 else if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1394
	.dbline 3662
; 				 	*(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
	xjmp L1395
L1394:
	.dbline 3663
; 			  	 else if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1397
	.dbline 3664
; 				 	*(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L1397:
L1395:
L1392:
	.dbline 3665
; 				 *(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 3666
; 			  	 *(line2 + Audio_Offset + 5) = chS;
	ldi R24,83
	sts _line2+5,R24
	.dbline 3667
; 			  	 *(line2 + Audio_Offset + 6) = NO1;
	ldi R24,49
	sts _line2+6,R24
	.dbline 3668
; 			  	 *(line2 + Audio_Offset + 7) = NO2;
	ldi R24,50
	sts _line2+7,R24
	.dbline 3669
; 			  	 }
	xjmp L1388
L1387:
	.dbline 3670
; 			  else if (HD_SD == HD){
	lds R2,_HD_SD
	tst R2
	brne L1404
	.dbline 3670
	.dbline 3671
; 			     *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 3672
; 			  	 *(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 3673
; 			  	 *(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 3674
; 			  	 if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1408
	.dbline 3675
; 				 	*(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
	xjmp L1409
L1408:
	.dbline 3676
; 			  	 else if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1411
	.dbline 3677
; 				 	*(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
	xjmp L1412
L1411:
	.dbline 3678
; 			  	 else if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1414
	.dbline 3679
; 				 	*(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L1414:
L1412:
L1409:
	.dbline 3681
; 			  	 
; 				 *(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 3682
; 			  	 *(line2 + Audio_Offset + 5) = chH;
	ldi R24,72
	sts _line2+5,R24
	.dbline 3683
; 			  	 *(line2 + Audio_Offset + 6) = NO1;
	ldi R24,49
	sts _line2+6,R24
	.dbline 3684
; 			  	 *(line2 + Audio_Offset + 7) = NO2;
	ldi R24,50
	sts _line2+7,R24
	.dbline 3685
; 				 }
L1404:
L1388:
	.dbline 3693
; 			  
; //			  if ((mode != MODE3) && (mode != MODE4)){
; //			  	 input = preset_tally | SOURCE_CHANGE(sdi12_input_source); // the input source has changed use sdi12 information
; //				 }
; 			  
; 			  //if (mode == MODE2){
; 			  //if (mode5_setup == SET1){
; 			  	 s_input_number = input_number;
	lds R2,_input_number
	sts _s_input_number,R2
	.dbline 3700
; 				 //if (input_number == NO3)
; 				 //	s_input_number = NO1;
; 				 //if (input_number == NO4)
; 				 //	s_input_number = NO2;
; 				//}
; 				
; 			  temp = input;
	lds R20,_input
	.dbline 3701
; 			  temp &= ~0xA9;
	andi R20,86
	.dbline 3703
; 			  
; 			  if (temp == 0x02)
	cpi R20,2
	brne L1421
	.dbline 3704
; 			   	input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	xjmp L1384
L1421:
	.dbline 3705
; 			  else if (temp == 0x04)
	cpi R20,4
	brne L1423
	.dbline 3706
; 			   	input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	xjmp L1384
L1423:
	.dbline 3707
; 			  else if (temp == 0x10)
	cpi R20,16
	brne L1425
	.dbline 3708
; 			    input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	xjmp L1384
L1425:
	.dbline 3709
; 			  else if (temp == 0x40)
	cpi R20,64
	breq X63
	xjmp L1384
X63:
	.dbline 3710
; 			    input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 3713
; 			      
; 			  //break;
; 			  }
	xjmp L1384
L1383:
	.dbline 3716
	cpi R22,14
	breq L1432
	cpi R22,19
	breq L1432
	cpi R22,24
	breq X64
	xjmp L1429
X64:
L1432:
	.dbline 3716
; 			  
; 		//default:	//SDI34
; 		else if ((audio_source2 == SET1_SDI34) || (audio_source2 == SET2_SDI34) || (audio_source2 == SET3_SDI34)){
	.dbline 3717
; 			  if (HD_SD == SD){
	lds R24,_HD_SD
	cpi R24,1
	brne L1433
	.dbline 3717
	.dbline 3718
; 			  	 *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 3719
; 			  	 *(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 3720
; 			  	 *(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 3721
; 			  	 if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1437
	.dbline 3722
; 				 	*(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
	xjmp L1438
L1437:
	.dbline 3723
; 			  	 else if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1440
	.dbline 3724
; 				 	*(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
	xjmp L1441
L1440:
	.dbline 3725
; 			  	 else if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1443
	.dbline 3726
; 				 	*(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L1443:
L1441:
L1438:
	.dbline 3728
; 			  	 
; 			  	 *(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 3729
; 				 *(line2 + Audio_Offset + 5) = chS;
	ldi R24,83
	sts _line2+5,R24
	.dbline 3730
; 			  	 *(line2 + Audio_Offset + 6) = NO3;
	ldi R24,51
	sts _line2+6,R24
	.dbline 3731
; 			  	 *(line2 + Audio_Offset + 7) = NO4;
	ldi R24,52
	sts _line2+7,R24
	.dbline 3732
; 				 }
	xjmp L1434
L1433:
	.dbline 3733
; 			  else if (HD_SD == HD){
	lds R2,_HD_SD
	tst R2
	brne L1450
	.dbline 3733
	.dbline 3734
; 			  	 *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 3735
; 			  	 *(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 3736
; 			  	 *(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 3737
; 			  	 if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1454
	.dbline 3738
; 				 	*(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
	xjmp L1455
L1454:
	.dbline 3739
; 			  	 else if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1457
	.dbline 3740
; 				 	*(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
	xjmp L1458
L1457:
	.dbline 3741
; 			  	 else if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1460
	.dbline 3742
; 				 	*(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L1460:
L1458:
L1455:
	.dbline 3744
; 			  	 
; 			  	 *(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 3745
; 				 *(line2 + Audio_Offset + 5) = chH;
	ldi R24,72
	sts _line2+5,R24
	.dbline 3746
; 			  	 *(line2 + Audio_Offset + 6) = NO3;
	ldi R24,51
	sts _line2+6,R24
	.dbline 3747
; 			  	 *(line2 + Audio_Offset + 7) = NO4;
	ldi R24,52
	sts _line2+7,R24
	.dbline 3748
; 				 }
L1450:
L1434:
	.dbline 3756
; 			  
; //			  if ((mode != MODE3) && (mode != MODE4)){
; //			  	 input = preset_tally | SOURCE_CHANGE(sdi34_input_source); // the input source has changed use sdi34 information
; //				 }
;  			  
; 			  //if (mode == MODE2){
; 			  //if (mode5_setup == SET1){
; 			  	 s_input_number = input_number;
	lds R2,_input_number
	sts _s_input_number,R2
	.dbline 3763
; 			//	 if (input_number == NO3)
; 			//	 	s_input_number = NO1;
; 			//	 if (input_number == NO4)
; 			//	 	s_input_number = NO2;
; 			//	}
; 				
; 			  temp = input;
	lds R20,_input
	.dbline 3764
; 			  temp &= ~0xA9;
	andi R20,86
	.dbline 3766
; 			  
; 			  if (temp == 0x02)
	cpi R20,2
	brne L1467
	.dbline 3767
; 			  	input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	xjmp L1468
L1467:
	.dbline 3768
; 			  else if (temp == 0x04)
	cpi R20,4
	brne L1469
	.dbline 3769
; 			   	input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	xjmp L1470
L1469:
	.dbline 3770
; 			  else if (temp == 0x10)
	cpi R20,16
	brne L1471
	.dbline 3771
; 			   	input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	xjmp L1472
L1471:
	.dbline 3772
; 			  else if (temp == 0x40)
	cpi R20,64
	brne L1473
	.dbline 3773
; 			   	input_number = NO4;
	ldi R24,52
	sts _input_number,R24
L1473:
L1472:
L1470:
L1468:
	.dbline 3775
; 			     
; 			  }
L1429:
L1384:
L1357:
L1330:
L1303:
	.dbline -2
L1301:
	xcall pop_gset2
	.dbline 0 ; func end
	ret
	.dbsym r temp 20 c
	.dbsym r audio_source2 22 c
	.dbend
	.dbfunc e SAVE_MODE5_SOURCE _SAVE_MODE5_SOURCE fc
;   input_source -> R20
;           data -> R16
	.even
_SAVE_MODE5_SOURCE::
	xcall push_gset1
	.dbline -1
	.dbline 3780
; 		//}
; }
; /**************************************************************/
; unsigned char SAVE_MODE5_SOURCE(unsigned char data)
; {
	.dbline 3783
;  unsigned char input_source;
;  
;  if ((data & 0x40) != 0)
	sbrs R16,6
	rjmp L1476
	.dbline 3784
; 	input_source = 4;	 // turn on input 4
	ldi R20,4
	xjmp L1477
L1476:
	.dbline 3785
;  else if ((data & 0x10) != 0)
	sbrs R16,4
	rjmp L1478
	.dbline 3786
; 	input_source = 3;	 // turn on input 3
	ldi R20,3
	xjmp L1479
L1478:
	.dbline 3787
;  else if ((data & 0x04) != 0)
	sbrs R16,2
	rjmp L1480
	.dbline 3788
; 	input_source = 2;	 // turn on input 2
	ldi R20,2
	xjmp L1481
L1480:
	.dbline 3789
;  else if ((data & 0x02) != 0)
	sbrs R16,1
	rjmp L1482
	.dbline 3790
; 	input_source = 1;	 // turn on input 1
	ldi R20,1
L1482:
L1481:
L1479:
L1477:
	.dbline 3792
; 	
; return input_source;
	mov R16,R20
	.dbline -2
L1475:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbsym r input_source 20 c
	.dbsym r data 16 c
	.dbend
	.dbfunc e MODE5_SOURCE_CHANGE _MODE5_SOURCE_CHANGE fc
;           data -> R20
;   input_source -> R16
	.even
_MODE5_SOURCE_CHANGE::
	xcall push_gset1
	.dbline -1
	.dbline 3796
; }
; /**************************************************************/
; unsigned char MODE5_SOURCE_CHANGE(unsigned char input_source)
; {
	.dbline 3799
	mov R20,R16
	clr R21
	cpi R20,1
	ldi R30,0
	cpc R21,R30
	breq L1488
	cpi R20,2
	ldi R30,0
	cpc R21,R30
	breq L1489
	cpi R20,3
	ldi R30,0
	cpc R21,R30
	breq L1490
	xjmp L1485
X65:
	.dbline 3799
;  unsigned char data;
;  
;  	switch(input_source){
L1488:
	.dbline 3801
; 		case 1:
; 			 data = 0x02;
	ldi R20,2
	.dbline 3802
; 			 break;
	xjmp L1486
L1489:
	.dbline 3804
; 		case 2:
; 			 data = 0x04;
	ldi R20,4
	.dbline 3805
; 			 break;
	xjmp L1486
L1490:
	.dbline 3807
; 		case 3:
; 			 data = 0x10;
	ldi R20,16
	.dbline 3808
; 			 break;
	xjmp L1486
L1485:
	.dbline 3810
; 		default:
; 			 data = 0x40;
	ldi R20,64
	.dbline 3811
; 			 }
L1486:
	.dbline 3812
;  return data;
	mov R16,R20
	.dbline -2
L1484:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbsym r data 20 c
	.dbsym r input_source 16 c
	.dbend
