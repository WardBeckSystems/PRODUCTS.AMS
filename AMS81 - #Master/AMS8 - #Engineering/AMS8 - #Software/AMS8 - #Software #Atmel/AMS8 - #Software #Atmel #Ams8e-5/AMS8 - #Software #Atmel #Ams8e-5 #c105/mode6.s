	.module mode6.c
	.area text(rom, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-5\c105\mode6.c
	.dbfunc e MODE6_SOURCE_INCREMENT _MODE6_SOURCE_INCREMENT fV
	.area  func_lit(rom, con, rel)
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
	.even
_MODE6_SOURCE_INCREMENT::
	.dbline -1
	.dbline 232
; #include "common.h"
; /*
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
	.dbline 233
;  preset_tally = 0;				 // no presets
	clr R2
	sts _preset_tally,R2
	.dbline 235
;  
;  switch(source){
	lds R16,_source
	clr R17
	cpi R16,10
	ldi R30,0
	cpc R17,R30
	brge X99
	xjmp L2
X99:
X0:
	ldi R24,24
	ldi R25,0
	cp R24,R16
	cpc R25,R17
	brge X100
	xjmp L2
X100:
X1:
	ldi R24,<L140
	ldi R25,>L140
	movw R30,R16
	sbiw R30,10
	lsl R30
	rol R31
	add R30,R24
	adc R31,R25
	elpm R2,Z+
	elpm R3,Z
	movw R30,R2
	 ijmp
X2:
	.dbfile H:\AMS8\Software\Atmel\Ams8e-5\c105\mode6.c
	.dbline 235
L5:
	.dbline 237
;  	 case SET1_ANALOG:
; 		 if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L6
X3:
	.dbline 237
	.dbline 238
; 		 	 source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 239
; 			 mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 240
; 			 }
	xjmp L3
L6:
	.dbline 241
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L8
X4:
	.dbline 241
	.dbline 242
; 		 	 source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 243
; 			 mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 244
; 			 }
	xjmp L3
L8:
	.dbline 245
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L10
X5:
	lds R24,_audio_source_max
	cpi R24,5
	brne L10
X6:
	.dbline 245
	.dbline 246
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 247
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 248
; 			  }
	xjmp L3
L10:
	.dbline 249
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L12
X7:
	lds R24,_audio_source_max
	cpi R24,5
	brne L12
X8:
	.dbline 249
	.dbline 250
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 251
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 252
; 			  }
	xjmp L3
L12:
	.dbline 253
; 		 else{
	.dbline 254
; 	        source = SET2_ANALOG;
	ldi R24,15
	sts _source,R24
	.dbline 255
; 			mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 256
; 			}
	.dbline 257
; 		 break;
	xjmp L3
L14:
	.dbline 260
; 
; 	  case SET1_AES75:
; 		 if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L15
X9:
	.dbline 260
	.dbline 261
; 		 	source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 262
; 			mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 263
; 			}
	xjmp L3
L15:
	.dbline 264
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L17
X10:
	lds R24,_audio_source_max
	cpi R24,5
	brne L17
X11:
	.dbline 264
	.dbline 265
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 266
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 267
; 			 }
	xjmp L3
L17:
	.dbline 268
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L19
X12:
	lds R24,_audio_source_max
	cpi R24,5
	brne L19
X13:
	.dbline 268
	.dbline 269
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 270
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 271
; 			 }
	xjmp L3
L19:
	.dbline 272
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L21
X14:
	lds R24,_analog_available
	cpi R24,1
	brne L21
X15:
	.dbline 272
	.dbline 273
; 		 	  source = SET2_ANALOG;
	ldi R24,15
	sts _source,R24
	.dbline 274
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 275
; 			 }
	xjmp L3
L21:
	.dbline 276
; 		 else{
	.dbline 277
; 		 	  source = SET2_AES75;
	ldi R24,16
	sts _source,R24
	.dbline 278
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 279
; 			  }
	.dbline 280
; 		 break;
	xjmp L3
L23:
	.dbline 283
; 
; 	 case SET1_AES110:
; 		 if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L24
X16:
	lds R24,_audio_source_max
	cpi R24,5
	brne L24
X17:
	.dbline 283
	.dbline 284
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 285
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 286
; 			  }
	xjmp L3
L24:
	.dbline 287
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L26
X18:
	lds R24,_audio_source_max
	cpi R24,5
	brne L26
X19:
	.dbline 287
	.dbline 288
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 289
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 290
; 			  }
	xjmp L3
L26:
	.dbline 291
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L28
X20:
	lds R24,_analog_available
	cpi R24,1
	brne L28
X21:
	.dbline 291
	.dbline 292
; 		 	  source = SET2_ANALOG;
	ldi R24,15
	sts _source,R24
	.dbline 293
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 294
; 			  }
	xjmp L3
L28:
	.dbline 295
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L30
X22:
	.dbline 295
	.dbline 296
; 		 	  source = SET2_AES75;
	ldi R24,16
	sts _source,R24
	.dbline 297
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 298
; 			  }
	xjmp L3
L30:
	.dbline 299
; 		 else{
	.dbline 300
; 		 	 source = SET2_AES110;
	ldi R24,17
	sts _source,R24
	.dbline 301
; 			 mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 302
; 			 }
	.dbline 303
; 		 break;
	xjmp L3
L32:
	.dbline 306
; 		 
; 	 case SET1_SDI12:
; 		 if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L33
X23:
	lds R24,_audio_source_max
	cpi R24,5
	brne L33
X24:
	.dbline 306
	.dbline 307
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 308
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 309
; 			  }
	xjmp L3
L33:
	.dbline 310
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L35
X25:
	lds R24,_analog_available
	cpi R24,1
	brne L35
X26:
	.dbline 310
	.dbline 311
; 		 	  source = SET2_ANALOG;
	ldi R24,15
	sts _source,R24
	.dbline 312
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 313
; 			  }
	xjmp L3
L35:
	.dbline 314
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L37
X27:
	.dbline 314
	.dbline 315
; 		 	 source = SET2_AES75;
	ldi R24,16
	sts _source,R24
	.dbline 316
; 			 mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 317
; 			 }
	xjmp L3
L37:
	.dbline 318
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L39
X28:
	.dbline 318
	.dbline 319
; 		 	  source = SET2_AES110;
	ldi R24,17
	sts _source,R24
	.dbline 320
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 321
; 			  }
	xjmp L3
L39:
	.dbline 322
; 		 else{
	.dbline 323
; 		 	  source = SET2_SDI12;
	ldi R24,18
	sts _source,R24
	.dbline 324
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 325
; 			  }
	.dbline 326
; 		 break;
	xjmp L3
L41:
	.dbline 329
; 
; 	 case SET1_SDI34:
; 		 if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L42
X29:
	lds R24,_analog_available
	cpi R24,1
	brne L42
X30:
	.dbline 329
	.dbline 330
; 		 	  source = SET2_ANALOG;
	ldi R24,15
	sts _source,R24
	.dbline 331
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 332
; 			  }
	xjmp L3
L42:
	.dbline 333
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L44
X31:
	.dbline 333
	.dbline 334
; 		 	 source = SET2_AES75;
	ldi R24,16
	sts _source,R24
	.dbline 335
; 			 mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 336
; 			 }
	xjmp L3
L44:
	.dbline 337
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L46
X32:
	.dbline 337
	.dbline 338
; 		 	  source = SET2_AES110;
	ldi R24,17
	sts _source,R24
	.dbline 339
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 340
; 			  }
	xjmp L3
L46:
	.dbline 341
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L48
X33:
	lds R24,_audio_source_max
	cpi R24,5
	brne L48
X34:
	.dbline 341
	.dbline 342
; 		 	  source = SET2_SDI12;
	ldi R24,18
	sts _source,R24
	.dbline 343
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 344
; 			  }
	xjmp L3
L48:
	.dbline 345
; 		 else{
	.dbline 346
; 		 	  source = SET2_SDI34;
	ldi R24,19
	sts _source,R24
	.dbline 347
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 348
; 			  }
	.dbline 349
; 		 break;
	xjmp L3
L50:
	.dbline 352
; 
;      case SET2_ANALOG:
; 		 if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L51
X35:
	.dbline 352
	.dbline 353
; 		 	 source = SET2_AES75;
	ldi R24,16
	sts _source,R24
	.dbline 354
; 			 mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 355
; 			 }
	xjmp L3
L51:
	.dbline 356
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L53
X36:
	.dbline 356
	.dbline 357
; 		 	  source = SET2_AES110;
	ldi R24,17
	sts _source,R24
	.dbline 358
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 359
; 			  }			  
	xjmp L3
L53:
	.dbline 360
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L55
X37:
	lds R24,_audio_source_max
	cpi R24,5
	brne L55
X38:
	.dbline 360
	.dbline 361
; 		 	  source = SET2_SDI12;
	ldi R24,18
	sts _source,R24
	.dbline 362
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 363
; 			  }
	xjmp L3
L55:
	.dbline 364
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L57
X39:
	lds R24,_audio_source_max
	cpi R24,5
	brne L57
X40:
	.dbline 364
	.dbline 365
; 		 	  source = SET2_SDI34;
	ldi R24,19
	sts _source,R24
	.dbline 366
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 367
; 			  }
	xjmp L3
L57:
	.dbline 368
; 		 else{
	.dbline 369
; 	          source = SET3_ANALOG;
	ldi R24,20
	sts _source,R24
	.dbline 370
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 371
; 			  }
	.dbline 372
; 		 break;
	xjmp L3
L59:
	.dbline 375
; 
; 	  case SET2_AES75:
; 		 if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L60
X41:
	.dbline 375
	.dbline 376
; 		 	 source = SET2_AES110;
	ldi R24,17
	sts _source,R24
	.dbline 377
; 			 mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 378
; 			 }
	xjmp L3
L60:
	.dbline 379
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L62
X42:
	lds R24,_audio_source_max
	cpi R24,5
	brne L62
X43:
	.dbline 379
	.dbline 380
; 		 	  source = SET2_SDI12;
	ldi R24,18
	sts _source,R24
	.dbline 381
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 382
; 			  }
	xjmp L3
L62:
	.dbline 383
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L64
X44:
	lds R24,_audio_source_max
	cpi R24,5
	brne L64
X45:
	.dbline 383
	.dbline 384
; 		 	  source = SET2_SDI34;
	ldi R24,19
	sts _source,R24
	.dbline 385
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 386
; 			  }
	xjmp L3
L64:
	.dbline 387
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L66
X46:
	lds R24,_analog_available
	cpi R24,1
	brne L66
X47:
	.dbline 387
	.dbline 388
; 		 	  source = SET3_ANALOG;
	ldi R24,20
	sts _source,R24
	.dbline 389
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 390
; 			  }
	xjmp L3
L66:
	.dbline 391
; 		 else{
	.dbline 392
; 		 	  source = SET3_AES75;
	ldi R24,21
	sts _source,R24
	.dbline 393
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 394
; 			  }
	.dbline 395
; 		 break;
	xjmp L3
L68:
	.dbline 398
; 
; 	 case SET2_AES110:
; 		 if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L69
X48:
	lds R24,_audio_source_max
	cpi R24,5
	brne L69
X49:
	.dbline 398
	.dbline 399
; 		 	  source = SET2_SDI12;
	ldi R24,18
	sts _source,R24
	.dbline 400
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 401
; 			  }
	xjmp L3
L69:
	.dbline 402
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L71
X50:
	lds R24,_audio_source_max
	cpi R24,5
	brne L71
X51:
	.dbline 402
	.dbline 403
; 		 	  source = SET2_SDI34;
	ldi R24,19
	sts _source,R24
	.dbline 404
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 405
; 			  }
	xjmp L3
L71:
	.dbline 406
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L73
X52:
	lds R24,_analog_available
	cpi R24,1
	brne L73
X53:
	.dbline 406
	.dbline 407
; 		 	  source = SET3_ANALOG;
	ldi R24,20
	sts _source,R24
	.dbline 408
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 409
; 			  }
	xjmp L3
L73:
	.dbline 410
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L75
X54:
	.dbline 410
	.dbline 411
; 		 	  source = SET3_AES75;
	ldi R24,21
	sts _source,R24
	.dbline 412
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 413
; 			  }
	xjmp L3
L75:
	.dbline 414
; 		 else{
	.dbline 415
; 		 	 source = SET3_AES110;
	ldi R24,22
	sts _source,R24
	.dbline 416
; 			 mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 417
; 			 }
	.dbline 418
; 		 break;
	xjmp L3
L77:
	.dbline 422
; 	
; 	 
; 	 case SET2_SDI12:
; 		 if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L78
X55:
	lds R24,_audio_source_max
	cpi R24,5
	brne L78
X56:
	.dbline 422
	.dbline 423
; 		 	  source = SET2_SDI34;
	ldi R24,19
	sts _source,R24
	.dbline 424
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 425
; 			  }
	xjmp L3
L78:
	.dbline 426
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L80
X57:
	lds R24,_analog_available
	cpi R24,1
	brne L80
X58:
	.dbline 426
	.dbline 427
; 		 	  source = SET3_ANALOG;
	ldi R24,20
	sts _source,R24
	.dbline 428
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 429
; 			  }
	xjmp L3
L80:
	.dbline 430
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L82
X59:
	.dbline 430
	.dbline 431
; 		 	 source = SET3_AES75;
	ldi R24,21
	sts _source,R24
	.dbline 432
; 			 mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 433
; 			 }
	xjmp L3
L82:
	.dbline 434
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L84
X60:
	.dbline 434
	.dbline 435
; 		 	 source = SET3_AES110;
	ldi R24,22
	sts _source,R24
	.dbline 436
; 			 mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 437
; 			 }
	xjmp L3
L84:
	.dbline 438
; 		 else{
	.dbline 439
; 		 	  source = SET3_SDI12;
	ldi R24,23
	sts _source,R24
	.dbline 440
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 441
; 			  }
	.dbline 442
; 		 break;
	xjmp L3
L86:
	.dbline 445
; 
; 	 case SET2_SDI34:
; 		 if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L87
X61:
	lds R24,_analog_available
	cpi R24,1
	brne L87
X62:
	.dbline 445
	.dbline 446
; 		 	  source = SET3_ANALOG;
	ldi R24,20
	sts _source,R24
	.dbline 447
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 448
; 			  }
	xjmp L3
L87:
	.dbline 449
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L89
X63:
	.dbline 449
	.dbline 450
; 		 	  source = SET3_AES75;
	ldi R24,21
	sts _source,R24
	.dbline 451
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 452
; 			  }
	xjmp L3
L89:
	.dbline 453
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L91
X64:
	.dbline 453
	.dbline 454
; 		 	  source = SET3_AES110;
	ldi R24,22
	sts _source,R24
	.dbline 455
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 456
; 			  }
	xjmp L3
L91:
	.dbline 457
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L93
X65:
	lds R24,_audio_source_max
	cpi R24,5
	brne L93
X66:
	.dbline 457
	.dbline 458
; 		 	  source = SET3_SDI12;
	ldi R24,23
	sts _source,R24
	.dbline 459
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 460
; 			  }
	xjmp L3
L93:
	.dbline 461
; 		 else{
	.dbline 462
; 		 	  source = SET3_SDI34;
	ldi R24,24
	sts _source,R24
	.dbline 463
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 464
; 			  }
	.dbline 465
; 		 break;
	xjmp L3
L95:
	.dbline 468
; 
; 	 case SET3_ANALOG:
; 		 if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L96
X67:
	.dbline 468
	.dbline 469
; 		 	 source = SET3_AES75;
	ldi R24,21
	sts _source,R24
	.dbline 470
; 			 mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 471
; 			 }
	xjmp L3
L96:
	.dbline 472
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L98
X68:
	.dbline 472
	.dbline 473
; 		 	  source = SET3_AES110;
	ldi R24,22
	sts _source,R24
	.dbline 474
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 475
; 			  }
	xjmp L3
L98:
	.dbline 476
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L100
X69:
	lds R24,_audio_source_max
	cpi R24,5
	brne L100
X70:
	.dbline 476
	.dbline 477
; 		 	  source = SET3_SDI12;
	ldi R24,23
	sts _source,R24
	.dbline 478
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 479
; 			  }
	xjmp L3
L100:
	.dbline 480
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L102
X71:
	lds R24,_audio_source_max
	cpi R24,5
	brne L102
X72:
	.dbline 480
	.dbline 481
; 		 	  source = SET3_SDI34;
	ldi R24,24
	sts _source,R24
	.dbline 482
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 483
; 			  }
	xjmp L3
L102:
	.dbline 484
; 		 else{
	.dbline 485
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 486
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 487
; 			  }
	.dbline 488
; 		 break;
	xjmp L3
L104:
	.dbline 491
; 
; 	 case SET3_AES75:
; 		 if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L105
X73:
	.dbline 491
	.dbline 492
; 		 	 source = SET3_AES110;
	ldi R24,22
	sts _source,R24
	.dbline 493
; 			 mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 494
; 			 }
	xjmp L3
L105:
	.dbline 495
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L107
X74:
	lds R24,_audio_source_max
	cpi R24,5
	brne L107
X75:
	.dbline 495
	.dbline 496
; 		 	  source = SET3_SDI12;
	ldi R24,23
	sts _source,R24
	.dbline 497
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 498
; 			  }
	xjmp L3
L107:
	.dbline 499
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L109
X76:
	lds R24,_audio_source_max
	cpi R24,5
	brne L109
X77:
	.dbline 499
	.dbline 500
; 		 	  source = SET3_SDI34;
	ldi R24,24
	sts _source,R24
	.dbline 501
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 502
; 			  }
	xjmp L3
L109:
	.dbline 503
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L111
X78:
	lds R24,_analog_available
	cpi R24,1
	brne L111
X79:
	.dbline 503
	.dbline 504
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 505
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 506
; 			  }
	xjmp L3
L111:
	.dbline 507
; 		 else{
	.dbline 508
; 		 	  source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 509
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 510
; 			  }
	.dbline 511
; 		 break;
	xjmp L3
L113:
	.dbline 514
; 
; 	 case SET3_AES110:
; 		 if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L114
X80:
	lds R24,_audio_source_max
	cpi R24,5
	brne L114
X81:
	.dbline 514
	.dbline 515
; 		 	  source = SET3_SDI12;
	ldi R24,23
	sts _source,R24
	.dbline 516
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 517
; 			  }
	xjmp L3
L114:
	.dbline 518
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L116
X82:
	lds R24,_audio_source_max
	cpi R24,5
	brne L116
X83:
	.dbline 518
	.dbline 519
; 		 	  source = SET3_SDI34;
	ldi R24,24
	sts _source,R24
	.dbline 520
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 521
; 			  }
	xjmp L3
L116:
	.dbline 522
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L118
X84:
	lds R24,_analog_available
	cpi R24,1
	brne L118
X85:
	.dbline 522
	.dbline 523
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 524
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 525
; 			  }
	xjmp L3
L118:
	.dbline 526
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L120
X86:
	.dbline 526
	.dbline 527
; 		 	 source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 528
; 			 mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 529
; 			 }
	xjmp L3
L120:
	.dbline 530
; 		 else{ 
	.dbline 531
; 		 	 source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 532
; 			 mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 533
; 			 }
	.dbline 534
; 		 break;
	xjmp L3
L122:
	.dbline 538
; 	
; 	 
; 	 case SET3_SDI12:
; 		 if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L123
X87:
	lds R24,_audio_source_max
	cpi R24,5
	brne L123
X88:
	.dbline 538
	.dbline 539
; 		 	  source = SET3_SDI34;
	ldi R24,24
	sts _source,R24
	.dbline 540
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 541
; 			  }
	xjmp L3
L123:
	.dbline 542
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L125
X89:
	lds R24,_analog_available
	cpi R24,1
	brne L125
X90:
	.dbline 542
	.dbline 543
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 544
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 545
; 			  }
	xjmp L3
L125:
	.dbline 546
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L127
X91:
	.dbline 546
	.dbline 547
; 		 	 source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 548
; 			 mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 549
; 			 }
	xjmp L3
L127:
	.dbline 550
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L129
X92:
	.dbline 550
	.dbline 551
; 		 	  source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 552
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 553
; 			  }
	xjmp L3
L129:
	.dbline 554
; 		 else{
	.dbline 555
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 556
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 557
; 			  }
	.dbline 558
; 		 break;
	xjmp L3
L131:
	.dbline 561
; 
; 	 case SET3_SDI34:
; 		 if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L132
X93:
	lds R24,_analog_available
	cpi R24,1
	brne L132
X94:
	.dbline 561
	.dbline 562
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 563
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 564
; 			  }
	xjmp L3
L132:
	.dbline 565
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L134
X95:
	.dbline 565
	.dbline 566
; 		 	 source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 567
; 			 mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 568
; 			 }
	xjmp L3
L134:
	.dbline 569
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L136
X96:
	.dbline 569
	.dbline 570
; 		 	  source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 571
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 572
; 			  }
	xjmp L3
L136:
	.dbline 573
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L138
X97:
	lds R24,_audio_source_max
	cpi R24,5
	brne L138
X98:
	.dbline 573
	.dbline 574
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 575
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 576
; 			  }
	xjmp L3
L138:
	.dbline 577
; 		 else{
	.dbline 578
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 579
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 580
; 			  }
	.dbline 581
; 		 break;
	xjmp L3
L2:
	.dbline 585
; 		 
; 	 
; 	 default:
; 			NOP();
	nop
	.dbline 586
; 			}
L3:
	.dbline -2
L1:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e MODE6_SOURCE_DECREMENT _MODE6_SOURCE_DECREMENT fV
	.area  func_lit(rom, con, rel)
L280:
	.word `L145
	.word `L154
	.word `L163
	.word `L172
	.word `L181
	.word `L190
	.word `L199
	.word `L208
	.word `L217
	.word `L226
	.word `L235
	.word `L244
	.word `L253
	.word `L262
	.word `L271
	.area text(rom, con, rel)
	.even
_MODE6_SOURCE_DECREMENT::
	.dbline -1
	.dbline 590
; 	}
; 	/*****************************************************************/
; 	void MODE6_SOURCE_DECREMENT(void)
; 	{
	.dbline 591
; 	 preset_tally = 0;				 // no presets
	clr R2
	sts _preset_tally,R2
	.dbline 593
;   
; 	 switch(source){
	lds R16,_source
	clr R17
	cpi R16,10
	ldi R30,0
	cpc R17,R30
	brge X200
	xjmp L142
X200:
X101:
	ldi R24,24
	ldi R25,0
	cp R24,R16
	cpc R25,R17
	brge X201
	xjmp L142
X201:
X102:
	ldi R24,<L280
	ldi R25,>L280
	movw R30,R16
	sbiw R30,10
	lsl R30
	rol R31
	add R30,R24
	adc R31,R25
	elpm R2,Z+
	elpm R3,Z
	movw R30,R2
	 ijmp
X103:
	.dbfile H:\AMS8\Software\Atmel\Ams8e-5\c105\mode6.c
	.dbline 593
L145:
	.dbline 595
;  	 case SET1_ANALOG:
; 		 if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L146
X104:
	lds R24,_audio_source_max
	cpi R24,5
	brne L146
X105:
	.dbline 595
	.dbline 596
; 		 	  source = SET3_SDI34;
	ldi R24,24
	sts _source,R24
	.dbline 597
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 598
; 			  }
	xjmp L143
L146:
	.dbline 599
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L148
X106:
	lds R24,_audio_source_max
	cpi R24,5
	brne L148
X107:
	.dbline 599
	.dbline 600
; 		 	  source = SET3_SDI12;
	ldi R24,23
	sts _source,R24
	.dbline 601
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 602
; 			  }
	xjmp L143
L148:
	.dbline 603
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L150
X108:
	.dbline 603
	.dbline 604
; 		 	  source = SET3_AES110;
	ldi R24,22
	sts _source,R24
	.dbline 605
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 606
; 			  }
	xjmp L143
L150:
	.dbline 607
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L152
X109:
	.dbline 607
	.dbline 608
; 		 	 source = SET3_AES75;
	ldi R24,21
	sts _source,R24
	.dbline 609
; 			 mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 610
; 			 }
	xjmp L143
L152:
	.dbline 611
; 		 else{
	.dbline 612
; 	          source = SET3_ANALOG;
	ldi R24,20
	sts _source,R24
	.dbline 613
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 614
; 			  }
	.dbline 615
; 		 break;
	xjmp L143
L154:
	.dbline 618
; 
; 	  case SET1_AES75:
; 		 if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L155
X110:
	lds R24,_analog_available
	cpi R24,1
	brne L155
X111:
	.dbline 618
	.dbline 619
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 620
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 621
; 			  }
	xjmp L143
L155:
	.dbline 622
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L157
X112:
	lds R24,_audio_source_max
	cpi R24,5
	brne L157
X113:
	.dbline 622
	.dbline 623
; 		 	  source = SET3_SDI34;
	ldi R24,24
	sts _source,R24
	.dbline 624
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 625
; 			  }
	xjmp L143
L157:
	.dbline 626
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L159
X114:
	lds R24,_audio_source_max
	cpi R24,5
	brne L159
X115:
	.dbline 626
	.dbline 627
; 		 	  source = SET3_SDI12;
	ldi R24,23
	sts _source,R24
	.dbline 628
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 629
; 			  }
	xjmp L143
L159:
	.dbline 630
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L161
X116:
	.dbline 630
	.dbline 631
; 		 	  source = SET3_AES110;
	ldi R24,22
	sts _source,R24
	.dbline 632
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 633
; 			  }
	xjmp L143
L161:
	.dbline 634
; 		 else{
	.dbline 635
; 		 	  source = SET3_AES75;
	ldi R24,21
	sts _source,R24
	.dbline 636
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 637
; 			  }
	.dbline 638
; 		 break;
	xjmp L143
L163:
	.dbline 641
; 
; 	 case SET1_AES110:
; 		 if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L164
X117:
	.dbline 641
	.dbline 642
; 		 	  source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 643
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 644
; 			  }
	xjmp L143
L164:
	.dbline 645
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L166
X118:
	lds R24,_analog_available
	cpi R24,1
	brne L166
X119:
	.dbline 645
	.dbline 646
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 647
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 648
; 			  }
	xjmp L143
L166:
	.dbline 649
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L168
X120:
	lds R24,_audio_source_max
	cpi R24,5
	brne L168
X121:
	.dbline 649
	.dbline 650
; 		 	  source = SET3_SDI34;
	ldi R24,24
	sts _source,R24
	.dbline 651
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 652
; 			  }
	xjmp L143
L168:
	.dbline 653
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L170
X122:
	lds R24,_audio_source_max
	cpi R24,5
	brne L170
X123:
	.dbline 653
	.dbline 654
; 		 	  source = SET3_SDI12;
	ldi R24,23
	sts _source,R24
	.dbline 655
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 656
; 			  }
	xjmp L143
L170:
	.dbline 657
; 		 else{
	.dbline 658
; 		 	 source = SET3_AES110;
	ldi R24,22
	sts _source,R24
	.dbline 659
; 			 mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 660
; 			 }
	.dbline 661
; 		 break;
	xjmp L143
L172:
	.dbline 664
; 		 
; 	 case SET1_SDI12:
; 		 if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L173
X124:
	.dbline 664
	.dbline 665
; 		 	 source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 666
; 			 mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 667
; 			 }
	xjmp L143
L173:
	.dbline 668
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L175
X125:
	.dbline 668
	.dbline 669
; 		 	 source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 670
; 			 mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 671
; 			 }
	xjmp L143
L175:
	.dbline 672
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L177
X126:
	lds R24,_analog_available
	cpi R24,1
	brne L177
X127:
	.dbline 672
	.dbline 673
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 674
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 675
; 			  }
	xjmp L143
L177:
	.dbline 676
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L179
X128:
	lds R24,_audio_source_max
	cpi R24,5
	brne L179
X129:
	.dbline 676
	.dbline 677
; 		 	  source = SET3_SDI34;
	ldi R24,24
	sts _source,R24
	.dbline 678
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 679
; 			  }
	xjmp L143
L179:
	.dbline 680
; 		 else{
	.dbline 681
; 		 	  source = SET3_SDI12;
	ldi R24,23
	sts _source,R24
	.dbline 682
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 683
; 			  }
	.dbline 684
; 		 break;
	xjmp L143
L181:
	.dbline 687
; 
; 	 case SET1_SDI34:
; 		 if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L182
X130:
	lds R24,_audio_source_max
	cpi R24,5
	brne L182
X131:
	.dbline 687
	.dbline 688
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 689
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 690
; 			  }
	xjmp L143
L182:
	.dbline 691
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L184
X132:
	.dbline 691
	.dbline 692
; 		 	  source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 693
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 694
; 			  }
	xjmp L143
L184:
	.dbline 695
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L186
X133:
	.dbline 695
	.dbline 696
; 		 	 source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 697
; 			 mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 698
; 			 }
	xjmp L143
L186:
	.dbline 699
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L188
X134:
	lds R24,_analog_available
	cpi R24,1
	brne L188
X135:
	.dbline 699
	.dbline 700
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 701
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 702
; 			  }
	xjmp L143
L188:
	.dbline 703
; 		 else{
	.dbline 704
; 		 	  source = SET3_SDI34;
	ldi R24,24
	sts _source,R24
	.dbline 705
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 706
; 			  }
	.dbline 707
; 		 break;
	xjmp L143
L190:
	.dbline 710
; 
;      case SET2_ANALOG:
; 		 if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L191
X136:
	lds R24,_audio_source_max
	cpi R24,5
	brne L191
X137:
	.dbline 710
	.dbline 711
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 712
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 713
; 			  }
	xjmp L143
L191:
	.dbline 714
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L193
X138:
	lds R24,_audio_source_max
	cpi R24,5
	brne L193
X139:
	.dbline 714
	.dbline 715
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 716
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 717
; 			  }
	xjmp L143
L193:
	.dbline 718
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L195
X140:
	.dbline 718
	.dbline 719
; 		 	  source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 720
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 721
; 			  }
	xjmp L143
L195:
	.dbline 722
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L197
X141:
	.dbline 722
	.dbline 723
; 		 	  source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 724
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 725
; 			  }
	xjmp L143
L197:
	.dbline 726
; 		 else{
	.dbline 727
; 	          source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 728
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 729
; 			  }
	.dbline 730
; 		 break;
	xjmp L143
L199:
	.dbline 733
; 
; 	  case SET2_AES75:
; 		 if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L200
X142:
	lds R24,_analog_available
	cpi R24,1
	brne L200
X143:
	.dbline 733
	.dbline 734
; 		 	  source = SET2_ANALOG;
	ldi R24,15
	sts _source,R24
	.dbline 735
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 736
; 			  }
	xjmp L143
L200:
	.dbline 737
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L202
X144:
	lds R24,_audio_source_max
	cpi R24,5
	brne L202
X145:
	.dbline 737
	.dbline 738
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 739
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 740
; 			  }
	xjmp L143
L202:
	.dbline 741
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L204
X146:
	lds R24,_audio_source_max
	cpi R24,5
	brne L204
X147:
	.dbline 741
	.dbline 742
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 743
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 744
; 			  }
	xjmp L143
L204:
	.dbline 745
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L206
X148:
	.dbline 745
	.dbline 746
; 		 	  source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 747
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 748
; 			  }
	xjmp L143
L206:
	.dbline 749
; 		 else{
	.dbline 750
; 		 	  source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 751
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 752
; 			  }
	.dbline 753
; 		 break;
	xjmp L143
L208:
	.dbline 756
; 
; 	 case SET2_AES110:
; 		 if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L209
X149:
	.dbline 756
	.dbline 757
; 		 	  source = SET2_AES75;
	ldi R24,16
	sts _source,R24
	.dbline 758
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 759
; 			  }
	xjmp L143
L209:
	.dbline 760
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L211
X150:
	lds R24,_analog_available
	cpi R24,1
	brne L211
X151:
	.dbline 760
	.dbline 761
; 		 	  source = SET2_ANALOG;
	ldi R24,15
	sts _source,R24
	.dbline 762
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 763
; 			  }
	xjmp L143
L211:
	.dbline 764
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L213
X152:
	lds R24,_audio_source_max
	cpi R24,5
	brne L213
X153:
	.dbline 764
	.dbline 765
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 766
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 767
; 			  }
	xjmp L143
L213:
	.dbline 768
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L215
X154:
	lds R24,_audio_source_max
	cpi R24,5
	brne L215
X155:
	.dbline 768
	.dbline 769
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 770
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 771
; 			  }
	xjmp L143
L215:
	.dbline 772
; 		 else{
	.dbline 773
; 		 	 source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 774
; 			 mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 775
; 			 }
	.dbline 776
; 		 break;
	xjmp L143
L217:
	.dbline 780
; 	
; 	 
; 	 case SET2_SDI12:
; 		 if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L218
X156:
	.dbline 780
	.dbline 781
; 		 	 source = SET2_AES110;
	ldi R24,17
	sts _source,R24
	.dbline 782
; 			 mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 783
; 			 }
	xjmp L143
L218:
	.dbline 784
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L220
X157:
	.dbline 784
	.dbline 785
; 		 	 source = SET2_AES75;
	ldi R24,16
	sts _source,R24
	.dbline 786
; 			 mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 787
; 			 }
	xjmp L143
L220:
	.dbline 788
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L222
X158:
	lds R24,_analog_available
	cpi R24,1
	brne L222
X159:
	.dbline 788
	.dbline 789
; 		 	  source = SET2_ANALOG;
	ldi R24,15
	sts _source,R24
	.dbline 790
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 791
; 			  }
	xjmp L143
L222:
	.dbline 792
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L224
X160:
	lds R24,_audio_source_max
	cpi R24,5
	brne L224
X161:
	.dbline 792
	.dbline 793
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 794
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 795
; 			  }
	xjmp L143
L224:
	.dbline 796
; 		 else{
	.dbline 797
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 798
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 799
; 			  }
	.dbline 800
; 		 break;
	xjmp L143
L226:
	.dbline 803
; 
; 	 case SET2_SDI34:
; 		 if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L227
X162:
	lds R24,_audio_source_max
	cpi R24,5
	brne L227
X163:
	.dbline 803
	.dbline 804
; 		 	  source = SET2_SDI12;
	ldi R24,18
	sts _source,R24
	.dbline 805
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 806
; 			  }
	xjmp L143
L227:
	.dbline 807
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L229
X164:
	.dbline 807
	.dbline 808
; 		 	  source = SET2_AES110;
	ldi R24,17
	sts _source,R24
	.dbline 809
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 810
; 			  }
	xjmp L143
L229:
	.dbline 811
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L231
X165:
	.dbline 811
	.dbline 812
; 		 	  source = SET2_AES75;
	ldi R24,16
	sts _source,R24
	.dbline 813
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 814
; 			  }
	xjmp L143
L231:
	.dbline 815
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L233
X166:
	lds R24,_analog_available
	cpi R24,1
	brne L233
X167:
	.dbline 815
	.dbline 816
; 		 	  source = SET2_ANALOG;
	ldi R24,15
	sts _source,R24
	.dbline 817
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 818
; 			  }
	xjmp L143
L233:
	.dbline 819
; 		 else{
	.dbline 820
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 821
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 822
; 			  }
	.dbline 823
; 		 break;
	xjmp L143
L235:
	.dbline 826
; 
; 	 case SET3_ANALOG:
; 		 if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L236
X168:
	lds R24,_audio_source_max
	cpi R24,5
	brne L236
X169:
	.dbline 826
	.dbline 827
; 		 	  source = SET2_SDI34;
	ldi R24,19
	sts _source,R24
	.dbline 828
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 829
; 			  }
	xjmp L143
L236:
	.dbline 830
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L238
X170:
	lds R24,_audio_source_max
	cpi R24,5
	brne L238
X171:
	.dbline 830
	.dbline 831
; 		 	  source = SET2_SDI12;
	ldi R24,18
	sts _source,R24
	.dbline 832
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 833
; 			  }
	xjmp L143
L238:
	.dbline 834
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L240
X172:
	.dbline 834
	.dbline 835
; 		 	  source = SET2_AES110;
	ldi R24,17
	sts _source,R24
	.dbline 836
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 837
; 			  }
	xjmp L143
L240:
	.dbline 838
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L242
X173:
	.dbline 838
	.dbline 839
; 		 	  source = SET2_AES75;
	ldi R24,16
	sts _source,R24
	.dbline 840
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 841
; 			  }
	xjmp L143
L242:
	.dbline 842
; 		 else{
	.dbline 843
; 		 	  source = SET2_ANALOG;
	ldi R24,15
	sts _source,R24
	.dbline 844
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 845
; 			  }
	.dbline 846
; 		 break;
	xjmp L143
L244:
	.dbline 849
; 
; 	 case SET3_AES75:
; 		 if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L245
X174:
	lds R24,_analog_available
	cpi R24,1
	brne L245
X175:
	.dbline 849
	.dbline 850
; 		 	  source = SET3_ANALOG;
	ldi R24,20
	sts _source,R24
	.dbline 851
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 852
; 			  }
	xjmp L143
L245:
	.dbline 853
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L247
X176:
	lds R24,_audio_source_max
	cpi R24,5
	brne L247
X177:
	.dbline 853
	.dbline 854
; 		 	  source = SET2_SDI34;
	ldi R24,19
	sts _source,R24
	.dbline 855
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 856
; 			  }
	xjmp L143
L247:
	.dbline 857
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L249
X178:
	lds R24,_audio_source_max
	cpi R24,5
	brne L249
X179:
	.dbline 857
	.dbline 858
; 		 	  source = SET2_SDI12;
	ldi R24,18
	sts _source,R24
	.dbline 859
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 860
; 			  }
	xjmp L143
L249:
	.dbline 861
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L251
X180:
	.dbline 861
	.dbline 862
; 		 	  source = SET2_AES110;
	ldi R24,17
	sts _source,R24
	.dbline 863
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 864
; 			  }
	xjmp L143
L251:
	.dbline 865
; 		 else{
	.dbline 866
; 		 	  source = SET2_AES75;
	ldi R24,16
	sts _source,R24
	.dbline 867
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 868
; 			  } 
	.dbline 869
; 		 break;
	xjmp L143
L253:
	.dbline 872
; 
; 	 case SET3_AES110:
; 		 if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L254
X181:
	.dbline 872
	.dbline 873
; 		 	 source = SET3_AES75;
	ldi R24,21
	sts _source,R24
	.dbline 874
; 			 mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 875
; 			 }
	xjmp L143
L254:
	.dbline 876
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L256
X182:
	lds R24,_analog_available
	cpi R24,1
	brne L256
X183:
	.dbline 876
	.dbline 877
; 		 	  source = SET3_ANALOG;
	ldi R24,20
	sts _source,R24
	.dbline 878
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 879
; 			  }
	xjmp L143
L256:
	.dbline 880
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L258
X184:
	lds R24,_audio_source_max
	cpi R24,5
	brne L258
X185:
	.dbline 880
	.dbline 881
; 		 	  source = SET2_SDI34;
	ldi R24,19
	sts _source,R24
	.dbline 882
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 883
; 			  }
	xjmp L143
L258:
	.dbline 884
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L260
X186:
	lds R24,_audio_source_max
	cpi R24,5
	brne L260
X187:
	.dbline 884
	.dbline 885
; 		 	  source = SET2_SDI12;
	ldi R24,18
	sts _source,R24
	.dbline 886
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 887
; 			  }
	xjmp L143
L260:
	.dbline 888
; 		 else{ 
	.dbline 889
; 		 	   source = SET2_AES110;
	ldi R24,17
	sts _source,R24
	.dbline 890
; 			   mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 891
; 			   }
	.dbline 892
; 		 break;
	xjmp L143
L262:
	.dbline 896
; 	
; 	 
; 	 case SET3_SDI12:
; 		 if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L263
X188:
	.dbline 896
	.dbline 897
; 		 	 source = SET3_AES110;
	ldi R24,22
	sts _source,R24
	.dbline 898
; 			 mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 899
; 			 }
	xjmp L143
L263:
	.dbline 900
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L265
X189:
	.dbline 900
	.dbline 901
; 		 	 source = SET3_AES75;
	ldi R24,21
	sts _source,R24
	.dbline 902
; 			 mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 903
; 			 }
	xjmp L143
L265:
	.dbline 904
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L267
X190:
	lds R24,_analog_available
	cpi R24,1
	brne L267
X191:
	.dbline 904
	.dbline 905
; 		 	  source = SET3_ANALOG;
	ldi R24,20
	sts _source,R24
	.dbline 906
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 907
; 			  }
	xjmp L143
L267:
	.dbline 908
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L269
X192:
	lds R24,_audio_source_max
	cpi R24,5
	brne L269
X193:
	.dbline 908
	.dbline 909
; 		 	  source = SET2_SDI34;
	ldi R24,19
	sts _source,R24
	.dbline 910
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 911
; 			  }
	xjmp L143
L269:
	.dbline 912
; 		 else{
	.dbline 913
; 		 	  source = SET2_SDI12;
	ldi R24,18
	sts _source,R24
	.dbline 914
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 915
; 			  }
	.dbline 916
; 		 break;
	xjmp L143
L271:
	.dbline 919
; 
; 	 case SET3_SDI34:
; 		 if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L272
X194:
	lds R24,_audio_source_max
	cpi R24,5
	brne L272
X195:
	.dbline 919
	.dbline 920
; 		 	  source = SET3_SDI12;
	ldi R24,23
	sts _source,R24
	.dbline 921
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 922
; 			  }
	xjmp L143
L272:
	.dbline 923
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L274
X196:
	.dbline 923
	.dbline 924
; 		 	  source = SET3_AES110;
	ldi R24,22
	sts _source,R24
	.dbline 925
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 926
; 			  }
	xjmp L143
L274:
	.dbline 927
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L276
X197:
	.dbline 927
	.dbline 928
; 		 	 source = SET3_AES75;
	ldi R24,21
	sts _source,R24
	.dbline 929
; 			 mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 930
; 			 }
	xjmp L143
L276:
	.dbline 931
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L278
X198:
	lds R24,_analog_available
	cpi R24,1
	brne L278
X199:
	.dbline 931
	.dbline 932
; 		 	  source = SET3_ANALOG;
	ldi R24,20
	sts _source,R24
	.dbline 933
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 934
; 			  }
	xjmp L143
L278:
	.dbline 935
; 		 else{
	.dbline 936
; 		 	  source = SET2_SDI34;
	ldi R24,19
	sts _source,R24
	.dbline 937
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 938
; 			  }
	.dbline 939
; 		 break;
	xjmp L143
L142:
	.dbline 943
; 		 
; 	 
; 	 default:
; 			NOP();
	nop
	.dbline 944
; 			}
L143:
	.dbline -2
L141:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e MODE6_TRANSLATE_PUSHBUTTONS _MODE6_TRANSLATE_PUSHBUTTONS fV
;          data1 -> R10
	.even
_MODE6_TRANSLATE_PUSHBUTTONS::
	xcall push_xgset300C
	mov R10,R16
	.dbline -1
	.dbline 948
; 	}
; /**************************************************************************/
; void MODE6_TRANSLATE_PUSHBUTTONS(unsigned char data1)
; {
	.dbline 949
;  	if (input_refresh == YES){
	lds R24,_input_refresh
	cpi R24,1
	breq X297
	xjmp L282
X297:
X202:
	.dbline 949
	.dbline 950
;  	   switch (screen){
	lds R20,_screen
	clr R21
	cpi R20,11
	ldi R30,0
	cpc R21,R30
	brne X298
	xjmp L377
X298:
X203:
	cpi R20,12
	ldi R30,0
	cpc R21,R30
	brne X299
	xjmp L391
X299:
X204:
	ldi R24,12
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brlt L433
X205:
L432:
	cpi R20,1
	ldi R30,0
	cpc R21,R30
	breq L287
X206:
	cpi R20,3
	ldi R30,0
	cpc R21,R30
	brne X300
	xjmp L320
X300:
X207:
	xjmp L284
L433:
	cpi R20,100
	ldi R30,0
	cpc R21,R30
	brne X301
	xjmp L285
X301:
X208:
	cpi R20,101
	ldi R30,0
	cpc R21,R30
	brne X302
	xjmp L285
X302:
X209:
	cpi R20,102
	ldi R30,0
	cpc R21,R30
	brne X303
	xjmp L285
X303:
X210:
	cpi R20,103
	ldi R30,0
	cpc R21,R30
	brne X304
	xjmp L285
X304:
X211:
	cpi R20,104
	ldi R30,0
	cpc R21,R30
	brne X305
	xjmp L285
X305:
X212:
	xjmp L284
L287:
	.dbline 952
; 	   case SOURCE_SCREEN:			// different source inputs
; 		 activity_counter = 0;		//reset the counter for supplementary screens
	clr R2
	clr R3
	sts _activity_counter+1,R3
	sts _activity_counter,R2
	.dbline 954
; 		 
; 		 communication_mode = SOURCE_SCREEN;
	ldi R24,1
	sts _communication_mode,R24
	.dbline 956
; 		 
;  		 if ((data1 & 0x02) != 0){ 	// input 4
	sbrs R10,1
	rjmp L288
X213:
	.dbline 956
	.dbline 963
;  	   	 	//refresh = YES;	   //you must update the screen to acknowledge the change
; 		 
; 			//preset = 0;
; 		    //input &= ~0xA9;
; 		    //preset_tally = 0;  				 // clear presets
; 			
; 			screen = PRESET_SCREEN;	 //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 964
; 		 	screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 965
;  	   	 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 967
; 		 	   
; 			communication_mode = PRESET_SCREEN;
	ldi R24,3
	sts _communication_mode,R24
	.dbline 969
; 		 
; 			if ((input & 0x40) == 0){
	lds R2,_input
	sbrc R2,6
	rjmp L290
X214:
	.dbline 969
	.dbline 970
; 			   input |=  0x40;	 // turn on input 4
	mov R24,R2
	ori R24,64
	sts _input,R24
	.dbline 971
; 			   input &= ~0x16;   // turn off input 1-3
	andi R24,233
	sts _input,R24
	.dbline 974
; 			   //input_number = NO4;
; 			   //s_input_number = NO4;
; 			   preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 975
; 			   preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 976
; 			   preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 978
; 			   	  
; 			   }
L290:
	.dbline 979
; 		 }
L288:
	.dbline 982
;  		 
; 		 
; 		 if ((data1 & 0x01) != 0){	 // preset D
	sbrs R10,0
	rjmp L292
X215:
	.dbline 982
	.dbline 989
; 		 	   //screen = PRESET_SCREEN;	 //next time in go to preset select screen
; 		 	   //screen_display = PRESET_SCREEN;	 // display the preset screen
;  	   	 	   //refresh = YES;	   //you must update the screen to acknowledge the change
; 		 	   
; 			   //communication_mode = PRESET_SCREEN;
; 		 
; 		 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 995
; 		 
; 			   //preset = 0;
; 		       //input &= ~0x56;
; 			   //preset_tally = 0;  				 // clear presets
; 			   
; 			   input |= 0x02;	 // turn on input 1
	lds R24,_input
	ori R24,2
	sts _input,R24
	.dbline 996
; 			   input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 997
; 			   preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 998
; 			   preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 999
; 			   preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 1002
; 			   
; 			
; 		 	   if ((input & 0x80) == 0){
	lds R2,_input
	sbrc R2,7
	rjmp L294
X216:
	.dbline 1002
	.dbline 1003
; 			   	  input |=  0x80;	  	 // turn on preset D
	mov R24,R2
	ori R24,128
	sts _input,R24
	.dbline 1004
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 1008
; 			   	  //preset = chD;
; 			   	  //preset_tally = input & PRESET_MASK;
; 				  //preset_selector = LEFT;
; 			   	  input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 1009
; 			   	  s_input_number = NO4;
	sts _s_input_number,R24
	.dbline 1010
; 				  }
L294:
	.dbline 1011
; 		 	}
L292:
	.dbline 1014
; 
; 			
; 		 if ((data1 & 0x08) != 0){ 	// input 3
	sbrs R10,3
	rjmp L296
X217:
	.dbline 1014
	.dbline 1021
;  	   	 	//refresh = YES;	   //you must update the screen to acknowledge the change
; 		 
; 		 	//preset = 0;
; 		    //input &= ~0xA9;
; 		    //preset_tally = 0;  				 // clear presets
; 			
; 			screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1022
; 		 	screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1023
;  	   	 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1025
; 		 	   
; 			communication_mode = PRESET_SCREEN;
	ldi R24,3
	sts _communication_mode,R24
	.dbline 1027
; 			
; 			if ((input & 0x10) == 0){
	lds R2,_input
	sbrc R2,4
	rjmp L298
X218:
	.dbline 1027
	.dbline 1028
; 			   input |= 0x10;	 // turn on input 3
	mov R24,R2
	ori R24,16
	sts _input,R24
	.dbline 1029
; 			   input &= ~0x46;	 // turn off input 1,2 and 4
	andi R24,185
	sts _input,R24
	.dbline 1032
; 			   //input_number = NO3;
; 			   //s_input_number = NO3;
; 			   preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 1033
; 			   preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 1034
; 			   preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 1035
; 			   }
L298:
	.dbline 1036
; 		    }
L296:
	.dbline 1038
;  		 
; 			if ((data1 & 0x04) != 0){ 	// preset C
	sbrs R10,2
	rjmp L300
X219:
	.dbline 1038
	.dbline 1045
;  	   	 	   //screen = PRESET_SCREEN;	   //next time in go to preset select screen
; 		 	   //screen_display = PRESET_SCREEN;	 // display the preset screen
;  	   	 	   //refresh = YES;	   //you must update the screen to acknowledge the change
; 		 	   
; 			   //communication_mode = PRESET_SCREEN;
; 			   
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1052
; 		 
; 		 	   //preset = 0;
; 		       //input &= ~0x56;
; 			   //preset_tally = 0;  				 // clear presets
; 			
; 			
; 			   input |= 0x02;	 // turn on input 1
	lds R24,_input
	ori R24,2
	sts _input,R24
	.dbline 1053
; 			   input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 1054
; 			   preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 1055
; 			   preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 1056
; 			   preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 1059
; 			   
; 		 
; 		 	   if ((input & 0x20) == 0){
	lds R2,_input
	sbrc R2,5
	rjmp L302
X220:
	.dbline 1059
	.dbline 1060
; 			   	  input |=  0x20;	  	 // turn on preset C
	mov R24,R2
	ori R24,32
	sts _input,R24
	.dbline 1061
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 1065
; 			   	  //preset = chC;
; 			   	  //preset_tally = input & PRESET_MASK;
; 				  //preset_selector = LEFT;
; 				  input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	.dbline 1066
; 			   	  s_input_number = NO3;
	sts _s_input_number,R24
	.dbline 1067
; 			      }
L302:
	.dbline 1068
; 		 	}
L300:
	.dbline 1071
; 		 	
; 		 
; 		 if ((data1 & 0x20) != 0){ 	// input 2
	sbrs R10,5
	rjmp L304
X221:
	.dbline 1071
	.dbline 1078
; 		 	//refresh = YES;	   //you must update the screen to acknowledge the change
; 		 
; 		 	//preset = 0;
; 		    //input &= ~0xA9;
; 		    //preset_tally = 0;  				 // clear presets
; 			
; 			screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1079
; 		 	screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1080
;  	   	 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1082
; 		 
; 		 	communication_mode = PRESET_SCREEN;
	ldi R24,3
	sts _communication_mode,R24
	.dbline 1085
; 			   
; 			
; 			if ((input & 0x04) == 0){
	lds R2,_input
	sbrc R2,2
	rjmp L306
X222:
	.dbline 1085
	.dbline 1086
; 			   input |= 0x04;	 // turn on input 2
	mov R24,R2
	ori R24,4
	sts _input,R24
	.dbline 1087
; 			   input &= ~0x52;	 // turn off input 1,3 and 4
	andi R24,173
	sts _input,R24
	.dbline 1090
; 			   //input_number = NO2;
; 			   //s_input_number = NO2;
; 			   preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 1091
; 			   preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 1092
; 			   preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 1093
; 			   }
L306:
	.dbline 1094
; 		 }
L304:
	.dbline 1096
;  		 
; 		 if ((data1 & 0x10) != 0){ 	// preset B
	sbrs R10,4
	rjmp L308
X223:
	.dbline 1096
	.dbline 1103
;  	   	 	   //screen = PRESET_SCREEN;	   //next time in go to preset select screen
; 		 	   //screen_display = PRESET_SCREEN;	 // display the preset screen
;  	   	 	   //refresh = YES;	   //you must update the screen to acknowledge the change
; 		 
; 		 	   //communication_mode = PRESET_SCREEN;
; 			   
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1110
; 		 
; 		 	   //preset = 0;
; 		       //input &= ~0x56;
; 			   //preset_tally = 0;  				 // clear presets
; 			
; 			
; 			   input |= 0x02;	 // turn on input 1
	lds R24,_input
	ori R24,2
	sts _input,R24
	.dbline 1111
; 			   input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 1112
; 			   preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 1113
; 			   preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 1114
; 			   preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 1116
; 			   
; 		 	   if ((input & 0x08) == 0){
	lds R2,_input
	sbrc R2,3
	rjmp L310
X224:
	.dbline 1116
	.dbline 1117
; 			   	  input |=  0x08;	  	 // turn on preset B
	mov R24,R2
	ori R24,8
	sts _input,R24
	.dbline 1118
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 1122
; 			   	  //preset = chB;
; 			   	  //preset_tally = input & PRESET_MASK;
; 				  //preset_selector = LEFT;
; 				  input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	.dbline 1123
; 			   	  s_input_number = NO2;
	sts _s_input_number,R24
	.dbline 1125
; 			   
; 			   	  }
L310:
	.dbline 1126
; 		 	}
L308:
	.dbline 1128
; 		
; 		 if ((data1 & 0x40) != 0){ 	// input 1
	sbrs R10,6
	rjmp L312
X225:
	.dbline 1128
	.dbline 1135
; 		 	//refresh = YES;	   //you must update the screen to acknowledge the change
; 		 
; 		 	//preset = 0;
; 		    //input &= ~0xA9;
; 		    //preset_tally = 0;  				 // clear presets
; 			
; 			screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1136
; 		 	screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1137
;  	   	 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1139
; 		 
; 		 	communication_mode = PRESET_SCREEN;
	ldi R24,3
	sts _communication_mode,R24
	.dbline 1141
; 			
; 			if ((input & 0x02) == 0){
	lds R2,_input
	sbrc R2,1
	rjmp L314
X226:
	.dbline 1141
	.dbline 1142
; 			   input |= 0x02;	 // turn on input 1
	mov R24,R2
	ori R24,2
	sts _input,R24
	.dbline 1143
; 			   input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 1146
; 			   //input_number = NO1;
; 			   //s_input_number = NO1;
; 			   preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 1147
; 			   preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 1148
; 			   preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 1149
; 			   }
L314:
	.dbline 1150
; 		 }
L312:
	.dbline 1152
; 			 	
; 			if ((data1 & 0x80) != 0){ 	// preset A
	sbrs R10,7
	rjmp L316
X227:
	.dbline 1152
	.dbline 1158
;  	   	 	   //screen = PRESET_SCREEN;	   //next time in go to preset select screen
; 		 	   //screen_display = PRESET_SCREEN;	 // display the preset screen
;  	   	 	   //refresh = YES;	   //you must update the screen to acknowledge the change
; 		 
; 		 	   //communication_mode = PRESET_SCREEN;
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1164
; 		 
; 		 	   //preset = 0;
; 		       //input &= ~0xA9;
; 		       //preset_tally = 0;  				 // clear presets
; 			   
; 			   input |= 0x02;	 // turn on input 1
	lds R24,_input
	ori R24,2
	sts _input,R24
	.dbline 1165
; 			   input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 1168
; 			   //input_number = NO1;
; 			   //s_input_number = NO1;
; 			   preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 1169
; 			   preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 1170
; 			   preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 1173
; 			   
; 			
; 		 	   if ((input & 0x01) == 0){
	lds R2,_input
	sbrc R2,0
	rjmp L318
X228:
	.dbline 1173
	.dbline 1174
; 			   	  input |=  0x01;	  	 // turn on preset A
	mov R24,R2
	ori R24,1
	sts _input,R24
	.dbline 1175
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 1179
; 			   	  //preset = chA;
; 			   	  //preset_tally = input & PRESET_MASK;
; 				  //preset_selector = LEFT;
; 				  input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	.dbline 1180
; 			   	  s_input_number = NO1;
	sts _s_input_number,R24
	.dbline 1181
; 			   	  }
L318:
	.dbline 1182
; 		    }
L316:
	.dbline 1184
; 		   
; 		 SAVE_INPUT_SOURCE_INFORMATION();
	xcall _SAVE_INPUT_SOURCE_INFORMATION
	.dbline 1185
; 		 PROCESS_AUDIO_SOURCE(source);
	lds R16,_source
	xcall _PROCESS_AUDIO_SOURCE
	.dbline 1187
; 		 
; 		 break;
	xjmp L285
L320:
	.dbline 1190
; 		 
; 	case PRESET_SCREEN:			// different mix inputs
; 		 activity_counter = 0;
	clr R2
	clr R3
	sts _activity_counter+1,R3
	sts _activity_counter,R2
	.dbline 1191
; 		 screen_display = PRESET_SCREEN;	 // display the source screen
	ldi R24,3
	sts _screen_display,R24
	.dbline 1194
;  		 //information_refresh = YES; // send preset information
; 		 
; 		 communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 1195
; 		 communication_monitor_counter = 0;
	sts _communication_monitor_counter+1,R3
	sts _communication_monitor_counter,R2
	.dbline 1198
; 		 
;  		 //if ((data1 & 0x01) != 0){	 // preset D
; 		 if ((data1 & 0x02) != 0){		 //input 4
	sbrs R10,1
	rjmp L321
X229:
	.dbline 1198
	.dbline 1199
; 		 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1200
; 		 	   screen = PRESET_SCREEN;	 //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1201
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1203
;  	   	 	   //if (((input & 0x80) != 0) && (preset_selector == LEFT)){
; 			   if (((input & 0x40) != 0) && (preset_selector == LEFT)){
	lds R2,_input
	sbrs R2,6
	rjmp L323
X230:
	lds R2,_preset_selector
	tst R2
	brne L323
X231:
	.dbline 1203
	.dbline 1206
; 			   	  //input |=  0x80;	  	 // turn on preset D
; 			   	  //input &= ~0x29;    	 // turn off input A-C
; 				  input |= 0x40;
	lds R24,_input
	ori R24,64
	sts _input,R24
	.dbline 1207
; 				  input &= ~0x16;
	andi R24,233
	sts _input,R24
	.dbline 1208
; 				  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 1209
; 			   	  preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 1210
; 				  preset_selector = RIGHT;
	ldi R24,1
	sts _preset_selector,R24
	.dbline 1211
; 			   	  }
	xjmp L324
L323:
	.dbline 1213
; 			   //else if (((input & 0x80) != 0) && (preset_selector == RIGHT)){
; 			   else if (((input & 0x40) != 0) && (preset_selector == RIGHT)){
	lds R2,_input
	sbrs R2,6
	rjmp L325
X232:
	lds R24,_preset_selector
	cpi R24,1
	brne L325
X233:
	.dbline 1213
	.dbline 1216
; 			   	  //input |=  0x80;	  	 // turn on preset D
; 			   	  //input &= ~0x29;    	 // turn off input A-C
; 				  input |= 0x40;
	mov R24,R2
	ori R24,64
	sts _input,R24
	.dbline 1217
; 				  input &= ~0x16;
	andi R24,233
	sts _input,R24
	.dbline 1218
; 				  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 1219
; 			   	  preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 1220
; 			   	  preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 1221
; 			 	  }
	xjmp L326
L325:
	.dbline 1222
; 			   else if (((input & 0x40) != 0) && (preset_selector == LEFT_AND_RIGHT)){
	lds R2,_input
	sbrs R2,6
	rjmp L327
X234:
	lds R24,_preset_selector
	cpi R24,2
	brne L327
X235:
	.dbline 1222
	.dbline 1223
; 			      input |= 0x40;
	mov R24,R2
	ori R24,64
	sts _input,R24
	.dbline 1224
; 				  input &= ~0x16;
	andi R24,233
	sts _input,R24
	.dbline 1225
; 				  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 1226
; 			   	  preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 1227
; 			   	  preset_selector = LEFT_PLUS_RIGHT;
	ldi R24,3
	sts _preset_selector,R24
	.dbline 1228
; 			 	  }
	xjmp L328
L327:
	.dbline 1229
; 			   else if (((input & 0x40) != 0) && (preset_selector == LEFT_PLUS_RIGHT)){
	lds R2,_input
	sbrs R2,6
	rjmp L329
X236:
	lds R24,_preset_selector
	cpi R24,3
	brne L329
X237:
	.dbline 1229
	.dbline 1230
; 			   	  input |= 0x40;
	mov R24,R2
	ori R24,64
	sts _input,R24
	.dbline 1231
; 				  input &= ~0x16;
	andi R24,233
	sts _input,R24
	.dbline 1232
; 				  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 1233
; 			   	  preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 1234
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 1235
; 			   	  }
	xjmp L330
L329:
	.dbline 1236
; 			   else{
	.dbline 1237
; 			   	  input |= 0x40;
	lds R24,_input
	ori R24,64
	sts _input,R24
	.dbline 1238
; 				  input &= ~0x16;
	andi R24,233
	sts _input,R24
	.dbline 1239
; 				  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 1240
; 			   	  preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 1241
; 				  preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 1242
; 			   	  }
L330:
L328:
L326:
L324:
	.dbline 1243
; 		 	}
L321:
	.dbline 1245
; 		 	//if ((data1 & 0x04) != 0){ 	// preset C
; 			if ((data1 & 0x08) != 0){
	sbrs R10,3
	rjmp L331
X238:
	.dbline 1245
	.dbline 1246
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1247
; 		 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1248
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1251
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   //if (((input & 0x20) != 0) && (preset_selector == LEFT)){
; 			   if (((input & 0x10) != 0) && (preset_selector == LEFT)){
	lds R2,_input
	sbrs R2,4
	rjmp L333
X239:
	lds R2,_preset_selector
	tst R2
	brne L333
X240:
	.dbline 1251
	.dbline 1254
; 			   	  //input |=  0x20;	  	 // turn on preset C
; 			   	  //input &= ~0x89;    	 // turn off input A,B,D
; 				  input |= 0x10;
	lds R24,_input
	ori R24,16
	sts _input,R24
	.dbline 1255
; 				  input &= ~0x46;
	andi R24,185
	sts _input,R24
	.dbline 1256
; 				  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 1257
; 			   	  preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 1258
; 				  preset_selector = RIGHT;
	ldi R24,1
	sts _preset_selector,R24
	.dbline 1259
; 			   	  }
	xjmp L334
L333:
	.dbline 1261
; 			   //else if (((input & 0x20) != 0) && (preset_selector == RIGHT)){
; 			   else if (((input & 0x10) != 0) && (preset_selector == RIGHT)){
	lds R2,_input
	sbrs R2,4
	rjmp L335
X241:
	lds R24,_preset_selector
	cpi R24,1
	brne L335
X242:
	.dbline 1261
	.dbline 1264
; 			   	  //input |=  0x20;	  	 // turn on preset C
; 			   	  //input &= ~0x89;    	 // turn off input A,B,D
; 				  input |= 0x10;
	mov R24,R2
	ori R24,16
	sts _input,R24
	.dbline 1265
; 				  input &= ~0x46;
	andi R24,185
	sts _input,R24
	.dbline 1266
; 				  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 1267
; 			   	  preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 1268
; 				  preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 1269
; 			   	  }
	xjmp L336
L335:
	.dbline 1271
; 			   //else if (((input & 0x20) != 0) && (preset_selector == LEFT_AND_RIGHT)){
; 			   else if (((input & 0x10) != 0) && (preset_selector == LEFT_AND_RIGHT)){
	lds R2,_input
	sbrs R2,4
	rjmp L337
X243:
	lds R24,_preset_selector
	cpi R24,2
	brne L337
X244:
	.dbline 1271
	.dbline 1274
; 			   	  //input |=  0x20;	  	 // turn on preset C
; 			   	  //input &= ~0x89;    	 // turn off input A,B,D
; 				  input |= 0x10;
	mov R24,R2
	ori R24,16
	sts _input,R24
	.dbline 1275
; 				  input &= ~0x46;
	andi R24,185
	sts _input,R24
	.dbline 1276
; 				  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 1277
; 			   	  preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 1278
; 				  preset_selector = LEFT_PLUS_RIGHT;
	ldi R24,3
	sts _preset_selector,R24
	.dbline 1279
; 			   	  }
	xjmp L338
L337:
	.dbline 1280
; 			   else if (((input & 0x10) != 0) && (preset_selector == LEFT_PLUS_RIGHT)){
	lds R2,_input
	sbrs R2,4
	rjmp L339
X245:
	lds R24,_preset_selector
	cpi R24,3
	brne L339
X246:
	.dbline 1280
	.dbline 1281
; 			   	  input |= 0x10;
	mov R24,R2
	ori R24,16
	sts _input,R24
	.dbline 1282
; 				  input &= ~0x46;
	andi R24,185
	sts _input,R24
	.dbline 1283
; 				  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 1284
; 			   	  preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 1285
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 1286
; 			   	  }
	xjmp L340
L339:
	.dbline 1287
; 			   else{
	.dbline 1288
; 			   	  input |= 0x10;
	lds R24,_input
	ori R24,16
	sts _input,R24
	.dbline 1289
; 				  input &= ~0x46;
	andi R24,185
	sts _input,R24
	.dbline 1290
; 				  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 1291
; 			   	  preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 1292
; 				  preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 1293
; 			   	  }
L340:
L338:
L336:
L334:
	.dbline 1294
; 		 	}
L331:
	.dbline 1296
; 		 	//if ((data1 & 0x10) != 0){ 	// preset B
; 			if ((data1 & 0x20) != 0){
	sbrs R10,5
	rjmp L341
X247:
	.dbline 1296
	.dbline 1297
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1298
; 		 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1299
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1302
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   //if (((input & 0x08) != 0) && (preset_selector == LEFT)){
; 			   if (((input & 0x04) != 0) && (preset_selector == LEFT)){
	lds R2,_input
	sbrs R2,2
	rjmp L343
X248:
	lds R2,_preset_selector
	tst R2
	brne L343
X249:
	.dbline 1302
	.dbline 1305
; 			   	  //input |=  0x08;	  	 // turn on preset B
; 			   	  //input &= ~0xA1;    	 // turn off input A,C,D
; 				  input |= 0x04;
	lds R24,_input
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
; 				  preset_selector = RIGHT;
	ldi R24,1
	sts _preset_selector,R24
	.dbline 1310
; 			   	  }
	xjmp L344
L343:
	.dbline 1312
; 			   //else if (((input & 0x08) != 0) && (preset_selector == RIGHT)){
; 			   else if (((input & 0x04) != 0) && (preset_selector == RIGHT)){
	lds R2,_input
	sbrs R2,2
	rjmp L345
X250:
	lds R24,_preset_selector
	cpi R24,1
	brne L345
X251:
	.dbline 1312
	.dbline 1315
; 			   	  //input |=  0x08;	  	 // turn on preset B
; 			   	  //input &= ~0xA1;    	 // turn off input A,C,D
; 				  input |= 0x04;
	mov R24,R2
	ori R24,4
	sts _input,R24
	.dbline 1316
; 				  input &= ~0x52;
	andi R24,173
	sts _input,R24
	.dbline 1317
; 				  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 1318
; 			   	  preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 1319
; 				  preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 1320
; 			   	  }
	xjmp L346
L345:
	.dbline 1322
; 			   //else if (((input & 0x08) != 0) && (preset_selector == LEFT_AND_RIGHT)){
; 			   else if (((input & 0x04) != 0) && (preset_selector == LEFT_AND_RIGHT)){
	lds R2,_input
	sbrs R2,2
	rjmp L347
X252:
	lds R24,_preset_selector
	cpi R24,2
	brne L347
X253:
	.dbline 1322
	.dbline 1325
; 			   	  //input |=  0x08;	  	 // turn on preset B
; 			   	  //input &= ~0xA1;    	 // turn off input A,C,D
; 				  input |= 0x04;
	mov R24,R2
	ori R24,4
	sts _input,R24
	.dbline 1326
; 				  input &= ~0x52;
	andi R24,173
	sts _input,R24
	.dbline 1327
; 				  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 1328
; 			   	  preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 1329
; 				  preset_selector = LEFT_PLUS_RIGHT;
	ldi R24,3
	sts _preset_selector,R24
	.dbline 1330
; 			   	  }
	xjmp L348
L347:
	.dbline 1331
; 			   else if (((input & 0x04) != 0) && (preset_selector == LEFT_PLUS_RIGHT)){
	lds R2,_input
	sbrs R2,2
	rjmp L349
X254:
	lds R24,_preset_selector
	cpi R24,3
	brne L349
X255:
	.dbline 1331
	.dbline 1332
; 				  input |= 0x04;
	mov R24,R2
	ori R24,4
	sts _input,R24
	.dbline 1333
; 				  input &= ~0x52;
	andi R24,173
	sts _input,R24
	.dbline 1334
; 				  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 1335
; 			   	  preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 1336
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 1337
; 			   	  }
	xjmp L350
L349:
	.dbline 1338
; 			   else{
	.dbline 1339
; 				  input |= 0x04;
	lds R24,_input
	ori R24,4
	sts _input,R24
	.dbline 1340
; 				  input &= ~0x52;
	andi R24,173
	sts _input,R24
	.dbline 1341
; 				  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 1342
; 			   	  preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 1343
; 				  preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 1344
; 			   	  }
L350:
L348:
L346:
L344:
	.dbline 1345
; 		 	}
L341:
	.dbline 1347
; 		 	//if ((data1 & 0x80) != 0){ 	// preset A
; 			if ((data1 & 0x40) != 0){
	sbrs R10,6
	rjmp L351
X256:
	.dbline 1347
	.dbline 1348
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1349
; 		 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1350
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1353
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   //if (((input & 0x01) != 0) && (preset_selector == LEFT)){
; 			   if (((input & 0x02) != 0) && (preset_selector == LEFT)){
	lds R2,_input
	sbrs R2,1
	rjmp L353
X257:
	lds R2,_preset_selector
	tst R2
	brne L353
X258:
	.dbline 1353
	.dbline 1356
; 			   	  //input |=  0x01;	  	 // turn on preset A
; 			   	  //input &= ~0xA8;    	 // turn off input B-D
; 				  input |= 0x02;
	lds R24,_input
	ori R24,2
	sts _input,R24
	.dbline 1357
; 				  input &= ~0x54;
	andi R24,171
	sts _input,R24
	.dbline 1358
; 				  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 1359
; 			   	  preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 1360
; 				  preset_selector = RIGHT;
	ldi R24,1
	sts _preset_selector,R24
	.dbline 1361
; 			   	  }
	xjmp L354
L353:
	.dbline 1363
; 			   //else if (((input & 0x01) != 0) && (preset_selector == RIGHT)){
; 			   else if (((input & 0x02) != 0) && (preset_selector == RIGHT)){
	lds R2,_input
	sbrs R2,1
	rjmp L355
X259:
	lds R24,_preset_selector
	cpi R24,1
	brne L355
X260:
	.dbline 1363
	.dbline 1366
; 			   	  //input |=  0x01;	  	 // turn on preset A
; 			   	  //input &= ~0xA8;    	 // turn off input B-D
; 				  input |= 0x02;
	mov R24,R2
	ori R24,2
	sts _input,R24
	.dbline 1367
; 				  input &= ~0x54;
	andi R24,171
	sts _input,R24
	.dbline 1368
; 				  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 1369
; 			   	  preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 1370
; 				  preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 1371
; 			   	  }
	xjmp L356
L355:
	.dbline 1373
; 			   //else if (((input & 0x01) != 0) && (preset_selector == LEFT_AND_RIGHT)){
; 			   else if (((input & 0x02) != 0) && (preset_selector == LEFT_AND_RIGHT)){
	lds R2,_input
	sbrs R2,1
	rjmp L357
X261:
	lds R24,_preset_selector
	cpi R24,2
	brne L357
X262:
	.dbline 1373
	.dbline 1376
; 			   	  //input |=  0x01;	  	 // turn on preset A
; 			   	  //input &= ~0xA8;    	 // turn off input B-D
; 				  input |= 0x02;
	mov R24,R2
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
; 				  preset_selector = LEFT_PLUS_RIGHT;
	ldi R24,3
	sts _preset_selector,R24
	.dbline 1381
; 			   	  }
	xjmp L358
L357:
	.dbline 1382
; 			   else if (((input & 0x02) != 0) && (preset_selector == LEFT_PLUS_RIGHT)){
	lds R2,_input
	sbrs R2,1
	rjmp L359
X263:
	lds R24,_preset_selector
	cpi R24,3
	brne L359
X264:
	.dbline 1382
	.dbline 1383
; 			   	  input |= 0x02;
	mov R24,R2
	ori R24,2
	sts _input,R24
	.dbline 1384
; 				  input &= ~0x54;
	andi R24,171
	sts _input,R24
	.dbline 1385
; 				  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 1386
; 			   	  preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 1387
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 1388
; 			   	  }
	xjmp L360
L359:
	.dbline 1389
; 			   else{
	.dbline 1390
; 			   	  input |= 0x02;
	lds R24,_input
	ori R24,2
	sts _input,R24
	.dbline 1391
; 				  input &= ~0x54;
	andi R24,171
	sts _input,R24
	.dbline 1392
; 				  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 1393
; 			   	  preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 1394
; 				  preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 1395
; 			   	  }
L360:
L358:
L356:
L354:
	.dbline 1396
; 		    }
L351:
	.dbline 1401
; 		 
; 		 // SOURCE CHANGES
; 		 
; 		 //if ((data1 & 0x02) != 0){ 	// input 4
; 		 if ((data1 & 0x01) != 0){
	sbrs R10,0
	rjmp L361
X265:
	.dbline 1401
	.dbline 1403
; 		 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 1404
; 		 	screen_display = INFORMATION_SCREEN;	 // display the source screen
	sts _screen_display,R2
	.dbline 1410
; 		 	
; 			//preset = 0;
; 		    //input &= ~0x56;
; 			//preset_tally = 0;  				 // clear presets
; 			
; 			input |= 0x02;	 // turn on input 1
	lds R24,_input
	ori R24,2
	sts _input,R24
	.dbline 1411
; 			input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 1412
; 			preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 1413
; 			preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 1414
; 			preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 1416
; 			 	  
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1418
; 		 
; 		 	communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 1421
; 		 
; 			//if ((input & 0x40) == 0){
; 			if ((input & 0x80) == 0){
	lds R2,_input
	sbrc R2,7
	rjmp L363
X266:
	.dbline 1421
	.dbline 1424
; 			   //input |=  0x40;	 // turn on input 4
; 			   //input &= ~0x16;   // turn off input 1-3
; 			   input |= 0x80;
	mov R24,R2
	ori R24,128
	sts _input,R24
	.dbline 1425
; 			   input &= ~0x29;
	andi R24,214
	sts _input,R24
	.dbline 1426
; 			   input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 1427
; 			   s_input_number = NO4;
	sts _s_input_number,R24
	.dbline 1428
; 			   }
L363:
	.dbline 1429
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 1430
; 		 }
L361:
	.dbline 1432
; 		 //if ((data1 & 0x08) != 0){ 	// input 3
; 		 if ((data1 & 0x04) != 0){
	sbrs R10,2
	rjmp L365
X267:
	.dbline 1432
	.dbline 1434
; 		 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 1435
; 		 	screen_display = INFORMATION_SCREEN;	 // display the source screen
	sts _screen_display,R2
	.dbline 1440
; 		 	//preset = 0;
; 		    //input &= ~0x56;
; 			//preset_tally = 0;  				 // clear presets
; 			
; 			input |= 0x02;	 // turn on input 1
	lds R24,_input
	ori R24,2
	sts _input,R24
	.dbline 1441
; 			input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 1442
; 			preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 1443
; 			preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 1444
; 			preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 1446
; 			   	  
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1448
; 		 
; 		 	communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 1451
; 		 
; 			//if ((input & 0x10) == 0){
; 			if ((input & 0x20) == 0){
	lds R2,_input
	sbrc R2,5
	rjmp L367
X268:
	.dbline 1451
	.dbline 1454
; 			   //input |= 0x10;	 // turn on input 3
; 			   //input &= ~0x46;	 // turn off input 1,2 and 4
; 			   input |= 0x20;
	mov R24,R2
	ori R24,32
	sts _input,R24
	.dbline 1455
; 			   input &= ~0x89;
	andi R24,118
	sts _input,R24
	.dbline 1456
; 			   input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	.dbline 1457
; 			   s_input_number = NO3;
	sts _s_input_number,R24
	.dbline 1458
; 			   }
L367:
	.dbline 1459
; 		  PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 1460
; 		 }
L365:
	.dbline 1462
;  		 //if ((data1 & 0x20) != 0){ 	// input 2
; 		 if ((data1 & 0x10) != 0){
	sbrs R10,4
	rjmp L369
X269:
	.dbline 1462
	.dbline 1464
; 		 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 1465
; 		 	screen_display = INFORMATION_SCREEN;	 // display the source screen
	sts _screen_display,R2
	.dbline 1470
; 		 	//preset = 0;
; 		    //input &= ~0x56;
; 			//preset_tally = 0;  				 // clear presets
; 			
; 			input |= 0x02;	 // turn on input 1
	lds R24,_input
	ori R24,2
	sts _input,R24
	.dbline 1471
; 			input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 1472
; 			preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 1473
; 			preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 1474
; 			preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 1476
; 			   	  
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1478
; 		    
; 			communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 1481
; 		 
; 			//if ((input & 0x04) == 0){
; 			if ((input & 0x08) == 0){
	lds R2,_input
	sbrc R2,3
	rjmp L371
X270:
	.dbline 1481
	.dbline 1484
; 			   //input |= 0x04;	 // turn on input 2
; 			   //input &= ~0x52;	 // turn off input 1,3 and 4
; 			   input |= 0x08;
	mov R24,R2
	ori R24,8
	sts _input,R24
	.dbline 1485
; 			   input &= ~0xA1;
	andi R24,94
	sts _input,R24
	.dbline 1486
; 			   input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	.dbline 1487
; 			   s_input_number = NO2;
	sts _s_input_number,R24
	.dbline 1488
; 			   }
L371:
	.dbline 1489
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 1490
; 		 }
L369:
	.dbline 1492
;  		 //if ((data1 & 0x40) != 0){ 	// input 1
; 		 if ((data1 & 0x80) != 0){
	sbrs R10,7
	rjmp L373
X271:
	.dbline 1492
	.dbline 1494
; 		 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		    screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 1495
; 		 	screen_display = INFORMATION_SCREEN;	 // display the source screen
	sts _screen_display,R2
	.dbline 1501
; 		 	//preset = 0;
; 		    //input &= ~0x56;
; 			//preset_tally = 0;  				 // clear presets
; 			
; 			
; 			input |= 0x02;
	lds R24,_input
	ori R24,2
	sts _input,R24
	.dbline 1502
; 			input &= ~0x54;
	andi R24,171
	sts _input,R24
	.dbline 1503
; 			preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 1504
; 			preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 1505
; 			preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 1507
; 			   	  
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1509
; 		 
; 		    communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 1512
; 		 
; 			//if ((input & 0x02) == 0){
; 			if ((input & 0x01) == 0){
	lds R2,_input
	sbrc R2,0
	rjmp L375
X272:
	.dbline 1512
	.dbline 1515
; 			   //input |= 0x02;	 // turn on input 1
; 			   //input &= ~ 0x54;	 // turn off input 2-4
; 			   input |= 0x01;
	mov R24,R2
	ori R24,1
	sts _input,R24
	.dbline 1516
; 			   input &= ~0xA8;
	andi R24,87
	sts _input,R24
	.dbline 1517
; 			   input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	.dbline 1518
; 			   s_input_number = NO1;
	sts _s_input_number,R24
	.dbline 1519
; 			   }
L375:
	.dbline 1520
; 		   PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 1521
; 		   }
L373:
	.dbline 1523
; 		   
; 		 SAVE_INPUT_SOURCE_INFORMATION();
	xcall _SAVE_INPUT_SOURCE_INFORMATION
	.dbline 1524
; 	  	 PROCESS_AUDIO_SOURCE(source);
	lds R16,_source
	xcall _PROCESS_AUDIO_SOURCE
	.dbline 1526
; 		 
; 		 break;
	xjmp L285
L377:
	.dbline 1529
; 	
; 	case LEFT_MIX_SCREEN:
; 		 refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1531
; 		 
; 		 communication_mode = LEFT_MIX_SCREEN;
	ldi R24,11
	sts _communication_mode,R24
	.dbline 1533
; 		 
; 		 if (preset_index == PRESETA){
	lds R2,_preset_index
	tst R2
	brne L378
X273:
	.dbline 1533
	.dbline 1534
; 			STORE_MIX_CHANNELS_VALUESA_L(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESA_L
	.dbline 1535
; 			REFRESH_MIX_OUTPUT_LEDSA_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSA_L
	.dbline 1536
; 			command1 = mix_channelsA_Ldata;
	lds R2,_mix_channelsA_Ldata
	sts _command1,R2
	.dbline 1537
; 			}
L378:
	.dbline 1539
; 		 
; 		 if (preset_index == PRESETB){
	lds R24,_preset_index
	cpi R24,1
	brne L380
X274:
	.dbline 1539
	.dbline 1540
; 		 	STORE_MIX_CHANNELS_VALUESB_L(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESB_L
	.dbline 1541
; 			REFRESH_MIX_OUTPUT_LEDSB_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSB_L
	.dbline 1542
; 			command1 = mix_channelsB_Ldata;
	lds R2,_mix_channelsB_Ldata
	sts _command1,R2
	.dbline 1543
; 			}
L380:
	.dbline 1545
; 		 
; 		 if (preset_index == PRESETC){
	lds R24,_preset_index
	cpi R24,2
	brne L382
X275:
	.dbline 1545
	.dbline 1546
; 		 	STORE_MIX_CHANNELS_VALUESC_L(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESC_L
	.dbline 1547
; 			REFRESH_MIX_OUTPUT_LEDSC_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSC_L
	.dbline 1548
; 			command1 = mix_channelsC_Ldata;
	lds R2,_mix_channelsC_Ldata
	sts _command1,R2
	.dbline 1549
; 			}
L382:
	.dbline 1551
; 		 
; 		 if (preset_index == PRESETD){
	lds R24,_preset_index
	cpi R24,3
	brne L384
X276:
	.dbline 1551
	.dbline 1552
; 		 	STORE_MIX_CHANNELS_VALUESD_L(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESD_L
	.dbline 1553
; 			REFRESH_MIX_OUTPUT_LEDSD_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSD_L
	.dbline 1554
; 			command1 = mix_channelsD_Ldata;
	lds R2,_mix_channelsD_Ldata
	sts _command1,R2
	.dbline 1555
; 			}
L384:
	.dbline 1557
; 			
; 		 user_change = YES;		   // do not show the MIX SETUP window
	ldi R24,1
	sts _user_change,R24
	.dbline 1559
; 		 		  
; 		 break;
	xjmp L285
L391:
	.dbline 1582
; 	
; 	case SETUP_SCREEN:
; 		 // if in SETUP the pushbuttons will do nothing
; 		 break;
; 	
; 	case SYSTEM_SETUP_SCREEN:
; 		 // if in SYSTEM SETUP the pushbuttons will do nothing
; 		 break;
; 	
; 	case ASSIGN_SETUP_SCREEN:
; 		 // if in ASSIGN SETUP the pushbuttons will do nothing
; 		 break;
; 		 
; 	case VERSION_SCREEN:
; 		 // if in VERSION the pushbuttons will do nothing
; 		 break;
; 	
; 	case INPUT_SCREEN:
; 		 // if in INPUT the pushbuttons will do nothing
; 		 break;
; 		 	 
; 	case RIGHT_MIX_SCREEN:
; 		 refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1584
; 		 
; 		 communication_mode = RIGHT_MIX_SCREEN;
	ldi R24,12
	sts _communication_mode,R24
	.dbline 1586
; 		 
; 		 if (preset_index == PRESETA){
	lds R2,_preset_index
	tst R2
	brne L392
X277:
	.dbline 1586
	.dbline 1587
; 			STORE_MIX_CHANNELS_VALUESA_R(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESA_R
	.dbline 1588
; 			REFRESH_MIX_OUTPUT_LEDSA_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSA_R
	.dbline 1589
; 			command2 = mix_channelsA_Rdata;
	lds R2,_mix_channelsA_Rdata
	sts _command2,R2
	.dbline 1590
; 			}
L392:
	.dbline 1591
; 		 if (preset_index == PRESETB){
	lds R24,_preset_index
	cpi R24,1
	brne L394
X278:
	.dbline 1591
	.dbline 1592
; 		    STORE_MIX_CHANNELS_VALUESB_R(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESB_R
	.dbline 1593
; 			REFRESH_MIX_OUTPUT_LEDSB_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSB_R
	.dbline 1594
; 			command2 = mix_channelsB_Rdata;
	lds R2,_mix_channelsB_Rdata
	sts _command2,R2
	.dbline 1595
; 			}
L394:
	.dbline 1596
; 		 if (preset_index == PRESETC){
	lds R24,_preset_index
	cpi R24,2
	brne L396
X279:
	.dbline 1596
	.dbline 1597
; 		 	STORE_MIX_CHANNELS_VALUESC_R(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESC_R
	.dbline 1598
; 			REFRESH_MIX_OUTPUT_LEDSC_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSC_R
	.dbline 1599
; 			command2 = mix_channelsC_Rdata;
	lds R2,_mix_channelsC_Rdata
	sts _command2,R2
	.dbline 1600
; 			}
L396:
	.dbline 1601
; 		 if (preset_index == PRESETD){
	lds R24,_preset_index
	cpi R24,3
	brne L398
X280:
	.dbline 1601
	.dbline 1602
; 		 	STORE_MIX_CHANNELS_VALUESD_R(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESD_R
	.dbline 1603
; 			REFRESH_MIX_OUTPUT_LEDSD_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSD_R
	.dbline 1604
; 			command2 = mix_channelsD_Rdata;
	lds R2,_mix_channelsD_Rdata
	sts _command2,R2
	.dbline 1605
; 			}
L398:
	.dbline 1607
; 			
; 		 user_change = YES;		   // do not show the MIX SETUP window
	ldi R24,1
	sts _user_change,R24
	.dbline 1609
; 		 		  
; 		 break;
	xjmp L285
L284:
	.dbline 1613
; 		 
; 	default:			// different source inputs
;  		 //refresh = YES;	   //you must update the screen to acknowledge the change
; 		 PROCESS_AUDIO_SOURCE(source);
	lds R16,_source
	xcall _PROCESS_AUDIO_SOURCE
	.dbline 1614
; 		 activity_counter = 0;		//reset the counter for supplementary screens
	clr R2
	clr R3
	sts _activity_counter+1,R3
	sts _activity_counter,R2
	.dbline 1616
; 
; 		 communication_monitor_counter = 0;
	sts _communication_monitor_counter+1,R3
	sts _communication_monitor_counter,R2
	.dbline 1619
; 		 		   
; 		 //if (mode6_setup != SET1){
; 		if ((data1 & 0x02) != 0){ 	// input 4
	sbrs R10,1
	rjmp L400
X281:
	.dbline 1619
	.dbline 1628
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
	.dbline 1629
; 		 	screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1631
;  	   	 	   
; 			communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 1633
; 		    
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1636
; 			
; 		    
; 			if ((input & 0x40) == 0){
	lds R2,_input
	sbrc R2,6
	rjmp L402
X282:
	.dbline 1636
	.dbline 1637
; 			   input |=  0x40;	 // turn on input 4
	mov R24,R2
	ori R24,64
	sts _input,R24
	.dbline 1638
; 			   input &= ~0x16;   // turn off input 1-3
	andi R24,233
	sts _input,R24
	.dbline 1641
; 			   //input_number = NO4;
; 			   //s_input_number = NO4;
; 			   preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 1642
; 			   preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 1643
; 			   preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 1644
; 			   }
L402:
	.dbline 1646
; 		   //PROCESS_PRESET_SOURCES();
; 		   }
L400:
	.dbline 1649
; 		 
; 			
; 			if ((data1 & 0x01) != 0){	 // preset D
	sbrs R10,0
	rjmp L404
X283:
	.dbline 1649
	.dbline 1657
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
	.dbline 1662
; 		 	   //preset = 0;
; 		 	   //input &= ~0x56;
; 			   //preset_tally = 0;  				 // clear presets
; 			   
; 			   input |= 0x02;	 // turn on input 1
	lds R24,_input
	ori R24,2
	sts _input,R24
	.dbline 1663
; 			   input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 1664
; 			   preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 1665
; 			   preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 1666
; 			   preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 1668
; 			   
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1670
; 		 	
; 			   communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 1673
; 		    
; 			
; 		 	   if ((input & 0x80) == 0){
	lds R2,_input
	sbrc R2,7
	rjmp L406
X284:
	.dbline 1673
	.dbline 1674
; 			   	  input |=  0x80;	  	 // turn on preset D
	mov R24,R2
	ori R24,128
	sts _input,R24
	.dbline 1675
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 1679
; 			   	  //preset = chD;
; 			   	  //preset_tally = input & MODE6_PRESET_MASK;
; 				  //preset_selector = LEFT;
; 				  input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 1680
; 			   	  s_input_number = NO4;
	sts _s_input_number,R24
	.dbline 1681
; 			   	  }
L406:
	.dbline 1683
; 		 	   
; 			   PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 1685
; 		   
; 			}
L404:
	.dbline 1687
; 			
; 		if ((data1 & 0x08) != 0){ 	// input 3
	sbrs R10,3
	rjmp L408
X285:
	.dbline 1687
	.dbline 1697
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
	.dbline 1698
; 		 	screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1700
;  	   	 	   
; 			communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 1702
; 		 			   
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1704
; 			
; 		 	if ((input & 0x10) == 0){
	lds R2,_input
	sbrc R2,4
	rjmp L410
X286:
	.dbline 1704
	.dbline 1705
; 			   input |= 0x10;	 // turn on input 3
	mov R24,R2
	ori R24,16
	sts _input,R24
	.dbline 1706
; 			   input &= ~0x46;	 // turn off input 1,2 and 4
	andi R24,185
	sts _input,R24
	.dbline 1709
; 			   //input_number = NO3;
; 			   //s_input_number = NO3;
; 			   preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 1710
; 			   preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 1711
; 			   preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 1712
; 			   }
L410:
	.dbline 1714
; 		  //PROCESS_PRESET_SOURCES();
; 		  }
L408:
	.dbline 1716
;  		 
; 		 	if ((data1 & 0x04) != 0){ 	// preset C
	sbrs R10,2
	rjmp L412
X287:
	.dbline 1716
	.dbline 1723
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
	.dbline 1725
; 		 	
; 			   communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 1731
; 						
; 			   //preset = 0;
; 		 	   //input &= ~0x56;
; 			   //preset_tally = 0;  				 // clear presets
; 			   
; 			   input |= 0x02;	 // turn on input 1
	lds R24,_input
	ori R24,2
	sts _input,R24
	.dbline 1732
; 			   input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 1733
; 			   preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 1734
; 			   preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 1735
; 			   preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 1737
; 			   
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1739
; 		 	   
; 		 	   if ((input & 0x20) == 0){
	lds R2,_input
	sbrc R2,5
	rjmp L414
X288:
	.dbline 1739
	.dbline 1740
; 			   	  input |=  0x20;	  	 // turn on preset C
	mov R24,R2
	ori R24,32
	sts _input,R24
	.dbline 1741
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 1745
; 			   	  //preset = chC;
; 			   	  //preset_tally = input & MODE6_PRESET_MASK;
; 				  //preset_selector = LEFT;
; 				  input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	.dbline 1746
; 			   	  s_input_number = NO3;
	sts _s_input_number,R24
	.dbline 1747
; 			   	  }
L414:
	.dbline 1748
; 			   PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 1750
; 		  
; 		 	}
L412:
	.dbline 1752
; 			
; 		if ((data1 & 0x20) != 0){ 	// input 2
	sbrs R10,5
	rjmp L416
X289:
	.dbline 1752
	.dbline 1762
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
	.dbline 1763
; 		 	screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1765
;  	   	 	   
; 			communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 1767
; 		 
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1769
; 			
; 		 	if ((input & 0x04) == 0){
	lds R2,_input
	sbrc R2,2
	rjmp L418
X290:
	.dbline 1769
	.dbline 1770
; 			   input |= 0x04;	 // turn on input 2
	mov R24,R2
	ori R24,4
	sts _input,R24
	.dbline 1771
; 			   input &= ~0x52;	 // turn off input 1,3 and 4
	andi R24,173
	sts _input,R24
	.dbline 1774
; 			   //input_number = NO2;
; 			   //s_input_number = NO2;
; 			   preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 1775
; 			   preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 1776
; 			   preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 1777
; 			   }
L418:
	.dbline 1779
; 		   //PROCESS_PRESET_SOURCES();
; 		   }
L416:
	.dbline 1781
;  		 
; 		 	if ((data1 & 0x10) != 0){ 	// preset B
	sbrs R10,4
	rjmp L420
X291:
	.dbline 1781
	.dbline 1788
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
	.dbline 1790
; 		 	
; 			   communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 1796
; 			
; 			   //preset = 0;
; 		 	   //input &= ~0x56;
; 			   //preset_tally = 0;  				 // clear presets
; 			   
; 			   input |= 0x02;	 // turn on input 1
	lds R24,_input
	ori R24,2
	sts _input,R24
	.dbline 1797
; 			   input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 1798
; 			   preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 1799
; 			   preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 1800
; 			   preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 1803
; 			   
; 			   
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1805
; 		 	   
; 		 	   if ((input & 0x08) == 0){
	lds R2,_input
	sbrc R2,3
	rjmp L422
X292:
	.dbline 1805
	.dbline 1806
; 			   	  input |=  0x08;	  	 // turn on preset B
	mov R24,R2
	ori R24,8
	sts _input,R24
	.dbline 1807
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 1811
; 			   	  //preset = chB;
; 			   	  //preset_tally = input & MODE6_PRESET_MASK;
; 				  //preset_selector = LEFT;
; 			   	  input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	.dbline 1812
; 			   	  s_input_number = NO2;
	sts _s_input_number,R24
	.dbline 1813
; 			      }
L422:
	.dbline 1815
; 			
; 			   PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 1816
; 		     }
L420:
	.dbline 1818
; 		 	
; 		if ((data1 & 0x40) != 0){ 	// input 1
	sbrs R10,6
	rjmp L424
X293:
	.dbline 1818
	.dbline 1828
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
	.dbline 1829
; 		 	screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1831
;  	   	 	   
; 			communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 1833
; 		 
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1835
; 			   
; 		    if ((input & 0x02) == 0){
	lds R2,_input
	sbrc R2,1
	rjmp L426
X294:
	.dbline 1835
	.dbline 1836
; 			   input |= 0x02;	 // turn on input 1
	mov R24,R2
	ori R24,2
	sts _input,R24
	.dbline 1837
; 			   input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 1840
; 			   //input_number = NO1;
; 			   //s_input_number = NO1;
; 			   preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 1841
; 			   preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 1842
; 			   preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 1843
; 			   }
L426:
	.dbline 1845
; 		   //PROCESS_PRESET_SOURCES();
; 		   }
L424:
	.dbline 1847
; 	  
; 			if ((data1 & 0x80) != 0){ 	// preset A
	sbrs R10,7
	rjmp L428
X295:
	.dbline 1847
	.dbline 1854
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
	.dbline 1856
; 		 	
; 			   communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 1862
; 			
; 			   //preset = 0;
; 		 	   //input &= ~0x56;
; 			   //preset_tally = 0;  				 // clear presets
; 			   
; 			   input |= 0x02;	 // turn on input 1
	lds R24,_input
	ori R24,2
	sts _input,R24
	.dbline 1863
; 			   input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 1864
; 			   preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 1865
; 			   preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 1866
; 			   preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 1868
; 			   
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1870
; 		       
; 		 	   if ((input & 0x01) == 0){
	lds R2,_input
	sbrc R2,0
	rjmp L430
X296:
	.dbline 1870
	.dbline 1871
; 			   	  input |=  0x01;	  	 // turn on preset A
	mov R24,R2
	ori R24,1
	sts _input,R24
	.dbline 1872
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 1876
; 			   	  //preset = chA;
; 			   	  //preset_tally = input & MODE6_PRESET_MASK;
; 				  //preset_selector = LEFT;
; 				  input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	.dbline 1877
; 			   	  s_input_number = NO1;
	sts _s_input_number,R24
	.dbline 1878
; 			   	  }
L430:
	.dbline 1879
; 			   PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 1880
; 		    }
L428:
	.dbline 1883
;  		  //}
; 		  
; 	  SAVE_INPUT_SOURCE_INFORMATION();
	xcall _SAVE_INPUT_SOURCE_INFORMATION
	.dbline 1884
; 	  PROCESS_AUDIO_SOURCE(source);
	lds R16,_source
	xcall _PROCESS_AUDIO_SOURCE
	.dbline 1885
; 	  }
L285:
	.dbline 1887
;  	 //PORTA = OUTPUT_LEDS(input, 0xFF);
; 	 SHIFT_OUT_LEDS();
	xcall _SHIFT_OUT_LEDS
	.dbline 1888
; 	 input_refresh = NO;
	clr R2
	sts _input_refresh,R2
	.dbline 1889
;  	 }
L282:
	.dbline -2
L281:
	.dbline 0 ; func end
	xjmp pop_xgset300C
	.dbsym r data1 10 c
	.dbend
	.dbfunc e MODE6_PRESET_SOURCES _MODE6_PRESET_SOURCES fV
	.even
_MODE6_PRESET_SOURCES::
	.dbline -1
	.dbline 1895
;   // }
;   //}
; }
; /*************************************************************/
; void MODE6_PRESET_SOURCES(void)
; {
	.dbline 1896
;  	if (input_number == NO1){
	lds R24,_input_number
	cpi R24,49
	brne L435
X306:
	.dbline 1896
	.dbline 1900
; 	   //*(presets + Preset_Offset - 7) = chI;
; 	   //*(presets + Preset_Offset - 6) = chn;
; 	   //*(presets + Preset_Offset - 5) = NO1;
; 	   *(presets + Preset_Offset - 7) = SPACE;
	ldi R24,32
	sts _presets+7-7,R24
	.dbline 1901
; 	   *(presets + Preset_Offset - 6) = chA;
	ldi R24,65
	sts _presets+7-6,R24
	.dbline 1902
; 	   *(presets + Preset_Offset - 5) = SPACE;
	ldi R24,32
	sts _presets+7-5,R24
	.dbline 1903
; 	   }
	xjmp L436
L435:
	.dbline 1904
;  	else if (input_number == NO2){
	lds R24,_input_number
	cpi R24,50
	brne L443
X307:
	.dbline 1904
	.dbline 1908
; 	   //*(presets + Preset_Offset - 7) = chI;
; 	   //*(presets + Preset_Offset - 6) = chn;
; 	   //*(presets + Preset_Offset - 5) = NO2;
; 	   *(presets + Preset_Offset - 7) = SPACE;
	ldi R24,32
	sts _presets+7-7,R24
	.dbline 1909
; 	   *(presets + Preset_Offset - 6) = chB;
	ldi R24,66
	sts _presets+7-6,R24
	.dbline 1910
; 	   *(presets + Preset_Offset - 5) = SPACE;
	ldi R24,32
	sts _presets+7-5,R24
	.dbline 1911
; 	   }
	xjmp L444
L443:
	.dbline 1912
;     else if (input_number == NO3){
	lds R24,_input_number
	cpi R24,51
	brne L451
X308:
	.dbline 1912
	.dbline 1916
; 	   //*(presets + Preset_Offset - 7) = chI;
; 	   //*(presets + Preset_Offset - 6) = chn;
; 	   //*(presets + Preset_Offset - 5) = NO3;
; 	   *(presets + Preset_Offset - 7) = SPACE;
	ldi R24,32
	sts _presets+7-7,R24
	.dbline 1917
; 	   *(presets + Preset_Offset - 6) = chC;
	ldi R24,67
	sts _presets+7-6,R24
	.dbline 1918
; 	   *(presets + Preset_Offset - 5) = SPACE;
	ldi R24,32
	sts _presets+7-5,R24
	.dbline 1919
; 	   }
	xjmp L452
L451:
	.dbline 1920
;     else if (input_number == NO4){
	lds R24,_input_number
	cpi R24,52
	brne L459
X309:
	.dbline 1920
	.dbline 1924
; 	   //*(presets + Preset_Offset - 7) = chI;
; 	   //*(presets + Preset_Offset - 6) = chn;
; 	   //*(presets + Preset_Offset - 5) = NO4;
; 	   *(presets + Preset_Offset - 7) = SPACE;
	ldi R24,32
	sts _presets+7-7,R24
	.dbline 1925
; 	   *(presets + Preset_Offset - 6) = chD;
	ldi R24,68
	sts _presets+7-6,R24
	.dbline 1926
; 	   *(presets + Preset_Offset - 5) = SPACE;
	ldi R24,32
	sts _presets+7-5,R24
	.dbline 1927
; 	   }
L459:
L452:
L444:
L436:
	.dbline 1929
; 	   
;     if ((input & MODE6_PRESET_MASK) == 0){
	lds R24,_input
	andi R24,86
	brne L467
X310:
	.dbline 1929
	.dbline 1930
;  	   *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 1931
; 	   *(presets + Preset_Offset - 3) = chL;
	ldi R24,76
	sts _presets+7-3,R24
	.dbline 1932
; 	   *(presets + Preset_Offset - 2) = cho;
	ldi R24,111
	sts _presets+7-2,R24
	.dbline 1933
; 	   *(presets + Preset_Offset - 1) = chR;
	ldi R24,82
	sts _presets+7-1,R24
	.dbline 1934
; 	   *(presets + Preset_Offset - 0) = cho;
	ldi R24,111
	sts _presets+7,R24
	.dbline 2008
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
	xjmp L468
L467:
	.dbline 2009
;     else if (preset == chA){
	lds R24,_preset
	cpi R24,65
	breq X331
	xjmp L478
X331:
X311:
	.dbline 2009
	.dbline 2037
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
	brne L480
X312:
	.dbline 2037
	.dbline 2038
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 2039
; 	   	  *(presets + Preset_Offset - 3) = chC;
	ldi R24,67
	sts _presets+7-3,R24
	.dbline 2040
; 	   	  *(presets + Preset_Offset - 2) = chh;
	ldi R24,104
	sts _presets+7-2,R24
	.dbline 2041
; 	   	  *(presets + Preset_Offset - 1) = NO1;
	ldi R24,49
	sts _presets+7-1,R24
	.dbline 2042
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 2047
; 	   
; //		  *(line2 + Audio_Offset + 5) = chC;
; //	   	  *(line2 + Audio_Offset + 6) = chh;
; //	   	  *(line2 + Audio_Offset + 7) = NO1;
; 	   	  }
	xjmp L479
L480:
	.dbline 2049
; 	   
; 	   else if (preset_selector == RIGHT){
	lds R24,_preset_selector
	cpi R24,1
	brne L491
X313:
	.dbline 2049
	.dbline 2050
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 2051
; 	   	  *(presets + Preset_Offset - 3) = chC;
	ldi R24,67
	sts _presets+7-3,R24
	.dbline 2052
; 	   	  *(presets + Preset_Offset - 2) = chh;
	ldi R24,104
	sts _presets+7-2,R24
	.dbline 2053
; 	   	  *(presets + Preset_Offset - 1) = NO2;
	ldi R24,50
	sts _presets+7-1,R24
	.dbline 2054
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 2059
; 	   	  
; //		  *(line2 + Audio_Offset + 5) = chC;
; //	   	  *(line2 + Audio_Offset + 6) = chh;
; //	   	  *(line2 + Audio_Offset + 7) = NO2;
; 	   	  }
	xjmp L479
L491:
	.dbline 2060
; 	   else if (preset_selector == LEFT_AND_RIGHT){
	lds R24,_preset_selector
	cpi R24,2
	brne L502
X314:
	.dbline 2060
	.dbline 2061
; 	      *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 2062
; 	   	  *(presets + Preset_Offset - 3) = NO1;
	ldi R24,49
	sts _presets+7-3,R24
	.dbline 2063
; 	   	  *(presets + Preset_Offset - 2) = F_SLASH;
	ldi R24,47
	sts _presets+7-2,R24
	.dbline 2064
; 	   	  *(presets + Preset_Offset - 1) = NO2;
	ldi R24,50
	sts _presets+7-1,R24
	.dbline 2065
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 2070
; 	   	  
; //		  *(line2 + Audio_Offset + 5) = NO1;
; //	   	  *(line2 + Audio_Offset + 6) = F_SLASH;
; //	   	  *(line2 + Audio_Offset + 7) = NO2;
; 	   	  }
	xjmp L479
L502:
	.dbline 2071
; 	   else if (preset_selector == LEFT_PLUS_RIGHT){
	lds R24,_preset_selector
	cpi R24,3
	breq X332
	xjmp L479
X332:
X315:
	.dbline 2071
	.dbline 2072
; 	      *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 2073
; 	   	  *(presets + Preset_Offset - 3) = NO1;
	ldi R24,49
	sts _presets+7-3,R24
	.dbline 2074
; 	   	  *(presets + Preset_Offset - 2) = PLUS;
	ldi R24,43
	sts _presets+7-2,R24
	.dbline 2075
; 	   	  *(presets + Preset_Offset - 1) = NO2;
	ldi R24,50
	sts _presets+7-1,R24
	.dbline 2076
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 2081
; 	   	  
; //		  *(line2 + Audio_Offset + 5) = NO1;
; //	   	  *(line2 + Audio_Offset + 6) = PLUS;
; //	   	  *(line2 + Audio_Offset + 7) = NO2;
; 	   	  }
	.dbline 2082
; 	   }
	xjmp L479
L478:
	.dbline 2083
;     else if (preset == chB){
	lds R24,_preset
	cpi R24,66
	breq X333
	xjmp L524
X333:
X316:
	.dbline 2083
	.dbline 2109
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
	brne L526
X317:
	.dbline 2109
	.dbline 2110
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 2111
; 	   	  *(presets + Preset_Offset - 3) = chC;
	ldi R24,67
	sts _presets+7-3,R24
	.dbline 2112
; 	   	  *(presets + Preset_Offset - 2) = chh;
	ldi R24,104
	sts _presets+7-2,R24
	.dbline 2113
; 	   	  *(presets + Preset_Offset - 1) = NO3;
	ldi R24,51
	sts _presets+7-1,R24
	.dbline 2114
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 2119
; 		  
; //		  *(line2 + Audio_Offset + 5) = chC;
; //	   	  *(line2 + Audio_Offset + 6) = chh;
; //	   	  *(line2 + Audio_Offset + 7) = NO3;
; 	   	  }
	xjmp L525
L526:
	.dbline 2120
; 	   else if (preset_selector == RIGHT){
	lds R24,_preset_selector
	cpi R24,1
	brne L537
X318:
	.dbline 2120
	.dbline 2121
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 2122
; 	   	  *(presets + Preset_Offset - 3) = chC;
	ldi R24,67
	sts _presets+7-3,R24
	.dbline 2123
; 	   	  *(presets + Preset_Offset - 2) = chh;
	ldi R24,104
	sts _presets+7-2,R24
	.dbline 2124
; 	   	  *(presets + Preset_Offset - 1) = NO4;
	ldi R24,52
	sts _presets+7-1,R24
	.dbline 2125
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 2130
; 		  
; //		  *(line2 + Audio_Offset + 5) = chC;
; //	   	  *(line2 + Audio_Offset + 6) = chh;
; //	   	  *(line2 + Audio_Offset + 7) = NO4;
; 	   	  }
	xjmp L525
L537:
	.dbline 2131
; 	   else if (preset_selector == LEFT_AND_RIGHT){
	lds R24,_preset_selector
	cpi R24,2
	brne L548
X319:
	.dbline 2131
	.dbline 2132
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 2133
; 	   	  *(presets + Preset_Offset - 3) = NO3;
	ldi R24,51
	sts _presets+7-3,R24
	.dbline 2134
; 	   	  *(presets + Preset_Offset - 2) = F_SLASH;
	ldi R24,47
	sts _presets+7-2,R24
	.dbline 2135
; 	   	  *(presets + Preset_Offset - 1) = NO4;
	ldi R24,52
	sts _presets+7-1,R24
	.dbline 2136
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 2141
; 		  
; //		  *(line2 + Audio_Offset + 5) = NO3;
; //	   	  *(line2 + Audio_Offset + 6) = F_SLASH;
; //	   	  *(line2 + Audio_Offset + 7) = NO4;
; 	   	  }
	xjmp L525
L548:
	.dbline 2142
; 	   else if (preset_selector == LEFT_PLUS_RIGHT){
	lds R24,_preset_selector
	cpi R24,3
	breq X334
	xjmp L525
X334:
X320:
	.dbline 2142
	.dbline 2143
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 2144
; 	   	  *(presets + Preset_Offset - 3) = NO3;
	ldi R24,51
	sts _presets+7-3,R24
	.dbline 2145
; 	   	  *(presets + Preset_Offset - 2) = PLUS;
	ldi R24,43
	sts _presets+7-2,R24
	.dbline 2146
; 	   	  *(presets + Preset_Offset - 1) = NO4;
	ldi R24,52
	sts _presets+7-1,R24
	.dbline 2147
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 2152
; 		  
; //		  *(line2 + Audio_Offset + 5) = NO3;
; //	   	  *(line2 + Audio_Offset + 6) = PLUS;
; //	   	  *(line2 + Audio_Offset + 7) = NO4;
; 	   	  }  
	.dbline 2153
; 	   }
	xjmp L525
L524:
	.dbline 2154
;     else if (preset == chC){
	lds R24,_preset
	cpi R24,67
	breq X335
	xjmp L570
X335:
X321:
	.dbline 2154
	.dbline 2180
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
	brne L572
X322:
	.dbline 2180
	.dbline 2181
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 2182
; 	   	  *(presets + Preset_Offset - 3) = chC;
	ldi R24,67
	sts _presets+7-3,R24
	.dbline 2183
; 	   	  *(presets + Preset_Offset - 2) = chh;
	ldi R24,104
	sts _presets+7-2,R24
	.dbline 2184
; 	   	  *(presets + Preset_Offset - 1) = NO5;
	ldi R24,53
	sts _presets+7-1,R24
	.dbline 2185
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 2190
; 	   	  
; //		  *(line2 + Audio_Offset + 5) = chC;
; //	   	  *(line2 + Audio_Offset + 6) = chh;
; //	   	  *(line2 + Audio_Offset + 7) = NO5;
; 	   	  }
	xjmp L571
L572:
	.dbline 2191
; 	   else if (preset_selector == RIGHT){
	lds R24,_preset_selector
	cpi R24,1
	brne L583
X323:
	.dbline 2191
	.dbline 2192
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 2193
; 	   	  *(presets + Preset_Offset - 3) = chC;
	ldi R24,67
	sts _presets+7-3,R24
	.dbline 2194
; 	   	  *(presets + Preset_Offset - 2) = chh;
	ldi R24,104
	sts _presets+7-2,R24
	.dbline 2195
; 	   	  *(presets + Preset_Offset - 1) = NO6;
	ldi R24,54
	sts _presets+7-1,R24
	.dbline 2196
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 2201
; 	   	  
; //		  *(line2 + Audio_Offset + 5) = chC;
; //	   	  *(line2 + Audio_Offset + 6) = chh;
; //	   	  *(line2 + Audio_Offset + 7) = NO6;
; 	   	  }
	xjmp L571
L583:
	.dbline 2202
; 	   else if (preset_selector == LEFT_AND_RIGHT){
	lds R24,_preset_selector
	cpi R24,2
	brne L594
X324:
	.dbline 2202
	.dbline 2203
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 2204
; 	   	  *(presets + Preset_Offset - 3) = NO5;
	ldi R24,53
	sts _presets+7-3,R24
	.dbline 2205
; 	   	  *(presets + Preset_Offset - 2) = F_SLASH;
	ldi R24,47
	sts _presets+7-2,R24
	.dbline 2206
; 	   	  *(presets + Preset_Offset - 1) = NO6;
	ldi R24,54
	sts _presets+7-1,R24
	.dbline 2207
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 2212
; 	   	  
; //		  *(line2 + Audio_Offset + 5) = NO5;
; //	   	  *(line2 + Audio_Offset + 6) = F_SLASH;
; //	   	  *(line2 + Audio_Offset + 7) = NO6;
; 	   	  }
	xjmp L571
L594:
	.dbline 2213
; 		else if (preset_selector == LEFT_PLUS_RIGHT){
	lds R24,_preset_selector
	cpi R24,3
	breq X336
	xjmp L571
X336:
X325:
	.dbline 2213
	.dbline 2214
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 2215
; 	   	  *(presets + Preset_Offset - 3) = NO5;
	ldi R24,53
	sts _presets+7-3,R24
	.dbline 2216
; 	   	  *(presets + Preset_Offset - 2) = PLUS;
	ldi R24,43
	sts _presets+7-2,R24
	.dbline 2217
; 	   	  *(presets + Preset_Offset - 1) = NO6;
	ldi R24,54
	sts _presets+7-1,R24
	.dbline 2218
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 2223
; 	   	  
; //		  *(line2 + Audio_Offset + 5) = NO5;
; //	   	  *(line2 + Audio_Offset + 6) = PLUS;
; //	   	  *(line2 + Audio_Offset + 7) = NO6;
; 	   	  }
	.dbline 2224
; 		}
	xjmp L571
L570:
	.dbline 2225
;     else if (preset == chD){
	lds R24,_preset
	cpi R24,68
	breq X337
	xjmp L616
X337:
X326:
	.dbline 2225
	.dbline 2251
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
	brne L618
X327:
	.dbline 2251
	.dbline 2252
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 2253
; 	   	  *(presets + Preset_Offset - 3) = chC;
	ldi R24,67
	sts _presets+7-3,R24
	.dbline 2254
; 	   	  *(presets + Preset_Offset - 2) = chh;
	ldi R24,104
	sts _presets+7-2,R24
	.dbline 2255
; 	   	  *(presets + Preset_Offset - 1) = NO7;
	ldi R24,55
	sts _presets+7-1,R24
	.dbline 2256
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 2261
; 	   	  
; //		  *(line2 + Audio_Offset + 5) = chC;
; //	   	  *(line2 + Audio_Offset + 6) = chh;
; // 		  *(line2 + Audio_Offset + 7) = NO7;
; 	   	  }
L618:
	.dbline 2262
; 	   if (preset_selector == RIGHT){
	lds R24,_preset_selector
	cpi R24,1
	brne L629
X328:
	.dbline 2262
	.dbline 2263
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 2264
; 	   	  *(presets + Preset_Offset - 3) = chC;
	ldi R24,67
	sts _presets+7-3,R24
	.dbline 2265
; 	   	  *(presets + Preset_Offset - 2) = chh;
	ldi R24,104
	sts _presets+7-2,R24
	.dbline 2266
; 	   	  *(presets + Preset_Offset - 1) = NO8;
	ldi R24,56
	sts _presets+7-1,R24
	.dbline 2267
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 2272
; 	   	  
; //		  *(line2 + Audio_Offset + 5) = chC;
; //	   	  *(line2 + Audio_Offset + 6) = chh;
; //   	  *(line2 + Audio_Offset + 7) = NO8;
; 	   	  }
L629:
	.dbline 2273
; 	   if (preset_selector == LEFT_AND_RIGHT){
	lds R24,_preset_selector
	cpi R24,2
	brne L640
X329:
	.dbline 2273
	.dbline 2274
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 2275
; 	   	  *(presets + Preset_Offset - 3) = NO7;
	ldi R24,55
	sts _presets+7-3,R24
	.dbline 2276
; 	   	  *(presets + Preset_Offset - 2) = F_SLASH;
	ldi R24,47
	sts _presets+7-2,R24
	.dbline 2277
; 	   	  *(presets + Preset_Offset - 1) = NO8;
	ldi R24,56
	sts _presets+7-1,R24
	.dbline 2278
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 2283
; 	   	  
; //		  *(line2 + Audio_Offset + 5) = NO7;
; //	   	  *(line2 + Audio_Offset + 6) = F_SLASH;
; //	   	  *(line2 + Audio_Offset + 7) = NO8;
; 	   	  }
L640:
	.dbline 2284
; 		if (preset_selector == LEFT_PLUS_RIGHT){
	lds R24,_preset_selector
	cpi R24,3
	brne L651
X330:
	.dbline 2284
	.dbline 2285
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 2286
; 	   	  *(presets + Preset_Offset - 3) = NO7;
	ldi R24,55
	sts _presets+7-3,R24
	.dbline 2287
; 	   	  *(presets + Preset_Offset - 2) = PLUS;
	ldi R24,43
	sts _presets+7-2,R24
	.dbline 2288
; 	   	  *(presets + Preset_Offset - 1) = NO8;
	ldi R24,56
	sts _presets+7-1,R24
	.dbline 2289
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 2294
; 	   	  
; //		  *(line2 + Audio_Offset + 5) = NO7;
; //	   	  *(line2 + Audio_Offset + 6) = PLUS;
; //	   	  *(line2 + Audio_Offset + 7) = NO8;
; 	   	  }
L651:
	.dbline 2295
; 	}
L616:
L571:
L525:
L479:
L468:
	.dbline -2
L434:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e MODE6_INPUT_SOURCES _MODE6_INPUT_SOURCES fV
	.even
_MODE6_INPUT_SOURCES::
	.dbline -1
	.dbline 2300
; }
; 
; /************************************************************/
; void MODE6_INPUT_SOURCES(void)
; {
	.dbline 2302
; // if (source == SET1_AES75){
;   if ((source == SET1_AES75) || (source == SET2_AES75) || (source == SET3_AES75)){
	lds R2,_source
	mov R24,R2
	cpi R24,11
	breq L666
X338:
	cpi R24,16
	breq L666
X339:
	cpi R24,21
	brne L663
X340:
L666:
	.dbline 2302
	.dbline 2303
;  	*(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 2304
; 	*(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 2305
; 	*(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 2306
;  	if (mode6_setup == SET1)
	lds R24,_mode6_setup
	cpi R24,1
	brne L669
X341:
	.dbline 2307
; 	   *(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
L669:
	.dbline 2308
; 	if (mode6_setup == SET2)
	lds R24,_mode6_setup
	cpi R24,2
	brne L672
X342:
	.dbline 2309
; 	   *(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
L672:
	.dbline 2310
; 	if (mode6_setup == SET3)
	lds R24,_mode6_setup
	cpi R24,3
	brne L675
X343:
	.dbline 2311
; 	   *(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L675:
	.dbline 2313
; 	
; 	*(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 2314
; 	*(line2 + Audio_Offset + 5) = NO7;
	ldi R24,55
	sts _line2+5,R24
	.dbline 2315
; 	*(line2 + Audio_Offset + 6) = NO5;
	ldi R24,53
	sts _line2+6,R24
	.dbline 2316
;  	*(line2 + Audio_Offset + 7) = OMEGA;
	ldi R24,18
	sts _line2+7,R24
	.dbline 2317
; 	}
	xjmp L664
L663:
	.dbline 2331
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
	lds R2,_source
	mov R24,R2
	cpi R24,12
	breq L685
X344:
	cpi R24,17
	breq L685
X345:
	cpi R24,22
	brne L682
X346:
L685:
	.dbline 2331
	.dbline 2332
;  	*(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 2333
; 	*(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 2334
; 	*(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 2335
; 	if (mode6_setup == SET1)
	lds R24,_mode6_setup
	cpi R24,1
	brne L688
X347:
	.dbline 2336
; 	   *(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
L688:
	.dbline 2337
; 	if (mode6_setup == SET2)
	lds R24,_mode6_setup
	cpi R24,2
	brne L691
X348:
	.dbline 2338
; 	   *(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
L691:
	.dbline 2339
; 	if (mode6_setup == SET3)
	lds R24,_mode6_setup
	cpi R24,3
	brne L694
X349:
	.dbline 2340
; 	   *(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L694:
	.dbline 2342
; 	
; 	*(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 2343
; 	*(line2 + Audio_Offset + 5) = NO1;
	ldi R24,49
	sts _line2+5,R24
	.dbline 2344
; 	*(line2 + Audio_Offset + 6) = NO1;
	sts _line2+6,R24
	.dbline 2345
; 	*(line2 + Audio_Offset + 7) = NO0;
	ldi R24,48
	sts _line2+7,R24
	.dbline 2346
; 	}
	xjmp L683
L682:
	.dbline 2361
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
	lds R16,_source
	cpi R16,10
	breq L704
X350:
	cpi R16,15
	breq L704
X351:
	cpi R16,20
	brne L701
X352:
L704:
	.dbline 2361
	.dbline 2362
;  	*(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 2363
; 	*(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 2364
; 	*(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 2365
;  	if (mode6_setup == SET1)
	lds R24,_mode6_setup
	cpi R24,1
	brne L707
X353:
	.dbline 2366
; 	   *(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
L707:
	.dbline 2367
; 	if (mode6_setup == SET2)
	lds R24,_mode6_setup
	cpi R24,2
	brne L710
X354:
	.dbline 2368
; 	   *(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
L710:
	.dbline 2369
; 	if (mode6_setup == SET3)
	lds R24,_mode6_setup
	cpi R24,3
	brne L713
X355:
	.dbline 2370
; 	   *(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L713:
	.dbline 2372
; 	
; 	*(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 2373
; 	*(line2 + Audio_Offset + 5) = chA;
	ldi R24,65
	sts _line2+5,R24
	.dbline 2374
; 	*(line2 + Audio_Offset + 6) = chL;
	ldi R24,76
	sts _line2+6,R24
	.dbline 2375
;  	*(line2 + Audio_Offset + 7) = chG;
	ldi R24,71
	sts _line2+7,R24
	.dbline 2376
; 	}
	xjmp L702
L701:
	.dbline 2391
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
	lds R16,_source
	cpi R16,13
	breq L723
X356:
	cpi R16,18
	breq L723
X357:
	cpi R16,23
	breq X378
	xjmp L720
X378:
X358:
L723:
	.dbline 2391
	.dbline 2392
;  	if (HD_SD == SD){
	lds R24,_HD_SD
	cpi R24,1
	brne L724
X359:
	.dbline 2392
	.dbline 2393
; 	   	  *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 2394
; 		  *(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 2395
; 	   	  *(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 2396
;  	   	  if (mode6_setup == SET1)
	lds R24,_mode6_setup
	cpi R24,1
	brne L728
X360:
	.dbline 2397
; 	   	  	 *(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
L728:
	.dbline 2398
; 		  if (mode6_setup == SET2)
	lds R24,_mode6_setup
	cpi R24,2
	brne L731
X361:
	.dbline 2399
; 	   	  	 *(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
L731:
	.dbline 2400
; 		  if (mode6_setup == SET3)
	lds R24,_mode6_setup
	cpi R24,3
	brne L734
X362:
	.dbline 2401
; 	   	  	 *(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L734:
	.dbline 2403
; 		  
; 		  *(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 2404
; 		  *(line2 + Audio_Offset + 5) = chS;
	ldi R24,83
	sts _line2+5,R24
	.dbline 2405
; 	   	  *(line2 + Audio_Offset + 6) = NO1;
	ldi R24,49
	sts _line2+6,R24
	.dbline 2406
;  	   	  *(line2 + Audio_Offset + 7) = NO2;
	ldi R24,50
	sts _line2+7,R24
	.dbline 2407
; 	   	  }
	xjmp L721
L724:
	.dbline 2408
; 	else if (HD_SD == HD){
	lds R2,_HD_SD
	tst R2
	breq X379
	xjmp L721
X379:
X363:
	.dbline 2408
	.dbline 2409
; 	      *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 2410
; 		  *(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 2411
; 	   	  *(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 2412
;  	   	  if (mode6_setup == SET1)
	lds R24,_mode6_setup
	cpi R24,1
	brne L745
X364:
	.dbline 2413
; 	   	  	 *(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
L745:
	.dbline 2414
; 		  if (mode6_setup == SET2)
	lds R24,_mode6_setup
	cpi R24,2
	brne L748
X365:
	.dbline 2415
; 	   	  	 *(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
L748:
	.dbline 2416
; 		  if (mode6_setup == SET3)
	lds R24,_mode6_setup
	cpi R24,3
	brne L751
X366:
	.dbline 2417
; 	   	  	 *(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L751:
	.dbline 2419
; 	   	  
; 		  *(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 2420
; 		  *(line2 + Audio_Offset + 5) = chH;
	ldi R24,72
	sts _line2+5,R24
	.dbline 2421
; 	   	  *(line2 + Audio_Offset + 6) = NO1;
	ldi R24,49
	sts _line2+6,R24
	.dbline 2422
;  	   	  *(line2 + Audio_Offset + 7) = NO2;
	ldi R24,50
	sts _line2+7,R24
	.dbline 2423
; 	   	  }
	.dbline 2424
; 	}
	xjmp L721
L720:
	.dbline 2467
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
	lds R16,_source
	cpi R16,14
	breq L761
X367:
	cpi R16,19
	breq L761
X368:
	cpi R16,24
	breq X380
	xjmp L758
X380:
X369:
L761:
	.dbline 2467
	.dbline 2468
;  	if (HD_SD == SD){
	lds R24,_HD_SD
	cpi R24,1
	brne L762
X370:
	.dbline 2468
	.dbline 2469
; 	   	  *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 2470
; 		  *(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 2471
; 	   	  *(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 2472
;  	   	  if (mode6_setup == SET1)
	lds R24,_mode6_setup
	cpi R24,1
	brne L766
X371:
	.dbline 2473
; 	   	  	 *(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
L766:
	.dbline 2474
; 		  if (mode6_setup == SET2)
	lds R24,_mode6_setup
	cpi R24,2
	brne L769
X372:
	.dbline 2475
; 	   	  	 *(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
L769:
	.dbline 2476
; 		  if (mode6_setup == SET3)
	lds R24,_mode6_setup
	cpi R24,3
	brne L772
X373:
	.dbline 2477
; 	   	  	 *(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L772:
	.dbline 2479
; 		  
; 		  *(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 2480
; 		  *(line2 + Audio_Offset + 5) = chS;
	ldi R24,83
	sts _line2+5,R24
	.dbline 2481
; 	   	  *(line2 + Audio_Offset + 6) = NO3;
	ldi R24,51
	sts _line2+6,R24
	.dbline 2482
;  	   	  *(line2 + Audio_Offset + 7) = NO4;
	ldi R24,52
	sts _line2+7,R24
	.dbline 2483
; 	   	  }
	xjmp L763
L762:
	.dbline 2484
; 	else if (HD_SD == HD){
	lds R2,_HD_SD
	tst R2
	brne L779
X374:
	.dbline 2484
	.dbline 2485
; 	      *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 2486
; 		  *(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 2487
; 	   	  *(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 2488
;  	   	  if (mode6_setup == SET1)
	lds R24,_mode6_setup
	cpi R24,1
	brne L783
X375:
	.dbline 2489
; 	   	  	 *(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
L783:
	.dbline 2490
; 		  if (mode6_setup == SET2)
	lds R24,_mode6_setup
	cpi R24,2
	brne L786
X376:
	.dbline 2491
; 	   	  	 *(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
L786:
	.dbline 2492
; 		  if (mode6_setup == SET3)
	lds R24,_mode6_setup
	cpi R24,3
	brne L789
X377:
	.dbline 2493
; 	   	  	 *(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L789:
	.dbline 2495
; 		  
; 		  *(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 2496
; 		  *(line2 + Audio_Offset + 5) = chH;
	ldi R24,72
	sts _line2+5,R24
	.dbline 2497
; 	   	  *(line2 + Audio_Offset + 6) = NO3;
	ldi R24,51
	sts _line2+6,R24
	.dbline 2498
;  	   	  *(line2 + Audio_Offset + 7) = NO4;
	ldi R24,52
	sts _line2+7,R24
	.dbline 2499
; 	   	  }
L779:
L763:
	.dbline 2500
; 	}
L758:
L721:
L702:
L683:
L664:
	.dbline -2
L662:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e MODE6_AUDIO_SOURCE _MODE6_AUDIO_SOURCE fV
;           temp -> R20
;  audio_source2 -> <dead>
	.even
_MODE6_AUDIO_SOURCE::
	st -y,r17
	st -y,r16
	st -y,R20
	.dbline -1
	.dbline 2545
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
	.dbline 2550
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
	.dbline 2552
; 		  
;  temp = input;
	mov R20,R2
	.dbline 2554
;  //temp &= ~0xA9;
;  temp &= ~0x56;
	andi R20,169
	.dbline 2556
;  		  
;  if (temp == 0x01){
	cpi R20,1
	brne L797
X381:
	.dbline 2556
	.dbline 2557
;   input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	.dbline 2558
;   *(line2 + Audio_Offset) = chA;
	ldi R24,65
	sts _line2,R24
	.dbline 2559
;   }
	xjmp L798
L797:
	.dbline 2560
;  else if (temp == 0x08){
	cpi R20,8
	brne L799
X382:
	.dbline 2560
	.dbline 2561
;   input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	.dbline 2562
;   *(line2 + Audio_Offset) = chB;
	ldi R24,66
	sts _line2,R24
	.dbline 2563
;   }
	xjmp L800
L799:
	.dbline 2564
;  else if (temp == 0x20){
	cpi R20,32
	brne L801
X383:
	.dbline 2564
	.dbline 2565
;   input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	.dbline 2566
;   *(line2 + Audio_Offset) = chC;
	ldi R24,67
	sts _line2,R24
	.dbline 2567
;   }
	xjmp L802
L801:
	.dbline 2568
;  else if (temp == 0x80){
	cpi R20,128
	brne L803
X384:
	.dbline 2568
	.dbline 2569
;   input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 2570
;   *(line2 + Audio_Offset) = chD;
	ldi R24,68
	sts _line2,R24
	.dbline 2571
;   }
L803:
L802:
L800:
L798:
	.dbline 2573
; 		  
;  PROCESS_ASSIGNS_OUTPUT();
	xcall _PROCESS_ASSIGNS_OUTPUT
	.dbline 2575
;  
;  *(line2 + Audio_Offset + 2) = SPACE;
	ldi R24,32
	sts _line2+2,R24
	.dbline 2576
;  *(line2 + Audio_Offset + 1) = SPACE;
	sts _line2+1,R24
	.dbline -2
L796:
	.dbline 0 ; func end
	ld R20,y+
	adiw R28,2
	ret
	.dbsym r temp 20 c
	.dbsym l audio_source2 1 c
	.dbend
	.dbfunc e SAVE_MODE6_SOURCE _SAVE_MODE6_SOURCE fc
;   input_source -> R20
;           data -> R16
	.even
_SAVE_MODE6_SOURCE::
	st -y,R20
	.dbline -1
	.dbline 2582
;  //*(line2 + Audio_Offset) = chA;
;    		
; }
; /**************************************************************/
; unsigned char SAVE_MODE6_SOURCE(unsigned char data)
; {
	.dbline 2586
;  unsigned char input_source;
;  
;  //if ((data & 0x40) != 0)
;  if ((data & 0x80) != 0)
	sbrs R16,7
	rjmp L808
X385:
	.dbline 2587
; 	input_source = 4;	 // turn on input 4
	ldi R20,4
	xjmp L809
L808:
	.dbline 2589
;  //else if ((data & 0x10) != 0)
;  else if ((data & 0x20) != 0)
	sbrs R16,5
	rjmp L810
X386:
	.dbline 2590
; 	input_source = 3;	 // turn on input 3
	ldi R20,3
	xjmp L811
L810:
	.dbline 2592
;  //else if ((data & 0x04) != 0)
;  else if ((data & 0x08) != 0)
	sbrs R16,3
	rjmp L812
X387:
	.dbline 2593
; 	input_source = 2;	 // turn on input 2
	ldi R20,2
	xjmp L813
L812:
	.dbline 2595
;  //else if ((data & 0x02) != 0)
;  else if ((data & 0x01) != 0)
	sbrs R16,0
	rjmp L814
X388:
	.dbline 2596
; 	input_source = 1;	 // turn on input 1
	ldi R20,1
L814:
L813:
L811:
L809:
	.dbline 2598
; 	
; return input_source;
	mov R16,R20
	.dbline -2
L807:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r input_source 20 c
	.dbsym r data 16 c
	.dbend
	.dbfunc e MODE6_SOURCE_CHANGE _MODE6_SOURCE_CHANGE fc
;           data -> R20
;   input_source -> R16
	.even
_MODE6_SOURCE_CHANGE::
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 2602
; }
; /**************************************************************/
; unsigned char MODE6_SOURCE_CHANGE(unsigned char input_source)
; {
	.dbline 2605
;  unsigned char data;
;  
;  	switch(input_source){
	mov R20,R16
	clr R21
	cpi R20,1
	ldi R30,0
	cpc R21,R30
	breq L820
X389:
	cpi R20,2
	ldi R30,0
	cpc R21,R30
	breq L821
X390:
	cpi R20,3
	ldi R30,0
	cpc R21,R30
	breq L822
X391:
	xjmp L817
L820:
	.dbline 2608
; 		case 1:
; 			 //data = 0x02;
; 			 data = 0x01;
	ldi R20,1
	.dbline 2609
; 			 break;
	xjmp L818
L821:
	.dbline 2612
; 		case 2:
; 			 //data = 0x04;
; 			 data = 0x08;
	ldi R20,8
	.dbline 2613
; 			 break;
	xjmp L818
L822:
	.dbline 2616
; 		case 3:
; 			 //data = 0x10;
; 			 data = 0x20;
	ldi R20,32
	.dbline 2617
; 			 break;
	xjmp L818
L817:
	.dbline 2620
; 		default:
; 			 //data = 0x40;
; 			 data = 0x80;
	ldi R20,128
	.dbline 2621
; 			 }
L818:
	.dbline 2622
;  return data;
	mov R16,R20
	.dbline -2
L816:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r data 20 c
	.dbsym r input_source 16 c
	.dbend
; }
