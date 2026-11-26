	.module mode5.c
	.area text(rom, con, rel)
	.dbfile H:\AMS8\AMS82\Software\Atmel\Ams8e-5\V2120can\mode5.c
	.dbfunc e MODE5_SOURCE_INCREMENT _MODE5_SOURCE_INCREMENT fV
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
_MODE5_SOURCE_INCREMENT::
	.dbline -1
	.dbline 227
; //#include <iom128v.h>	//The ATMEGA128 header file supplied by ICC AVR
; #include <ioCAN128v.h>
; #include <macros.h>		//The Asm-to-C header file for common functions such as NOP, WDR etc.
; #include <eeprom.h>		//The EEPROM read and write functions
; #include "AMS82.h"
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
	.dbline 228
;  preset_tally = 0;				 // no presets
	clr R2
	sts _preset_tally,R2
	.dbline 230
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
	.dbfile H:\AMS8\AMS82\Software\Atmel\Ams8e-5\V2120can\mode5.c
	.dbline 230
L5:
	.dbline 232
;  	 case SET1_ANALOG:
; 		 if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L6
X3:
	.dbline 232
	.dbline 233
; 		 	 source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 234
; 			 mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 235
; 			 }
	xjmp L3
L6:
	.dbline 236
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L8
X4:
	.dbline 236
	.dbline 237
; 		 	 source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 238
; 			 mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 239
; 			 }
	xjmp L3
L8:
	.dbline 240
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L10
X5:
	lds R24,_audio_source_max
	cpi R24,5
	brne L10
X6:
	.dbline 240
	.dbline 241
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 242
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 243
; 			  }
	xjmp L3
L10:
	.dbline 244
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L12
X7:
	lds R24,_audio_source_max
	cpi R24,5
	brne L12
X8:
	.dbline 244
	.dbline 245
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 246
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 247
; 			  }
	xjmp L3
L12:
	.dbline 248
; 		 else{
	.dbline 249
; 	        source = SET2_ANALOG;
	ldi R24,15
	sts _source,R24
	.dbline 250
; 			mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 251
; 			}
	.dbline 252
; 		 break;
	xjmp L3
L14:
	.dbline 255
; 
; 	  case SET1_AES75:
; 		 if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L15
X9:
	.dbline 255
	.dbline 256
; 		 	source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 257
; 			mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 258
; 			}
	xjmp L3
L15:
	.dbline 259
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L17
X10:
	lds R24,_audio_source_max
	cpi R24,5
	brne L17
X11:
	.dbline 259
	.dbline 260
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 261
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 262
; 			 }
	xjmp L3
L17:
	.dbline 263
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L19
X12:
	lds R24,_audio_source_max
	cpi R24,5
	brne L19
X13:
	.dbline 263
	.dbline 264
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 265
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 266
; 			 }
	xjmp L3
L19:
	.dbline 267
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L21
X14:
	lds R24,_analog_available
	cpi R24,1
	brne L21
X15:
	.dbline 267
	.dbline 268
; 		 	  source = SET2_ANALOG;
	ldi R24,15
	sts _source,R24
	.dbline 269
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 270
; 			 }
	xjmp L3
L21:
	.dbline 271
; 		 else{
	.dbline 272
; 		 	  source = SET2_AES75;
	ldi R24,16
	sts _source,R24
	.dbline 273
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 274
; 			  }
	.dbline 275
; 		 break;
	xjmp L3
L23:
	.dbline 278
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
	.dbline 278
	.dbline 279
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 280
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 281
; 			  }
	xjmp L3
L24:
	.dbline 282
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L26
X18:
	lds R24,_audio_source_max
	cpi R24,5
	brne L26
X19:
	.dbline 282
	.dbline 283
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 284
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 285
; 			  }
	xjmp L3
L26:
	.dbline 286
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L28
X20:
	lds R24,_analog_available
	cpi R24,1
	brne L28
X21:
	.dbline 286
	.dbline 287
; 		 	  source = SET2_ANALOG;
	ldi R24,15
	sts _source,R24
	.dbline 288
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 289
; 			  }
	xjmp L3
L28:
	.dbline 290
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L30
X22:
	.dbline 290
	.dbline 291
; 		 	  source = SET2_AES75;
	ldi R24,16
	sts _source,R24
	.dbline 292
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 293
; 			  }
	xjmp L3
L30:
	.dbline 294
; 		 else{
	.dbline 295
; 		 	 source = SET2_AES110;
	ldi R24,17
	sts _source,R24
	.dbline 296
; 			 mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 297
; 			 }
	.dbline 298
; 		 break;
	xjmp L3
L32:
	.dbline 301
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
	.dbline 301
	.dbline 302
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 303
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 304
; 			  }
	xjmp L3
L33:
	.dbline 305
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L35
X25:
	lds R24,_analog_available
	cpi R24,1
	brne L35
X26:
	.dbline 305
	.dbline 306
; 		 	  source = SET2_ANALOG;
	ldi R24,15
	sts _source,R24
	.dbline 307
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 308
; 			  }
	xjmp L3
L35:
	.dbline 309
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L37
X27:
	.dbline 309
	.dbline 310
; 		 	 source = SET2_AES75;
	ldi R24,16
	sts _source,R24
	.dbline 311
; 			 mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 312
; 			 }
	xjmp L3
L37:
	.dbline 313
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L39
X28:
	.dbline 313
	.dbline 314
; 		 	  source = SET2_AES110;
	ldi R24,17
	sts _source,R24
	.dbline 315
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 316
; 			  }
	xjmp L3
L39:
	.dbline 317
; 		 else{
	.dbline 318
; 		 	  source = SET2_SDI12;
	ldi R24,18
	sts _source,R24
	.dbline 319
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 320
; 			  }
	.dbline 321
; 		 break;
	xjmp L3
L41:
	.dbline 324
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
	.dbline 324
	.dbline 325
; 		 	  source = SET2_ANALOG;
	ldi R24,15
	sts _source,R24
	.dbline 326
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 327
; 			  }
	xjmp L3
L42:
	.dbline 328
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L44
X31:
	.dbline 328
	.dbline 329
; 		 	 source = SET2_AES75;
	ldi R24,16
	sts _source,R24
	.dbline 330
; 			 mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 331
; 			 }
	xjmp L3
L44:
	.dbline 332
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L46
X32:
	.dbline 332
	.dbline 333
; 		 	  source = SET2_AES110;
	ldi R24,17
	sts _source,R24
	.dbline 334
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 335
; 			  }
	xjmp L3
L46:
	.dbline 336
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L48
X33:
	lds R24,_audio_source_max
	cpi R24,5
	brne L48
X34:
	.dbline 336
	.dbline 337
; 		 	  source = SET2_SDI12;
	ldi R24,18
	sts _source,R24
	.dbline 338
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 339
; 			  }
	xjmp L3
L48:
	.dbline 340
; 		 else{
	.dbline 341
; 		 	  source = SET2_SDI34;
	ldi R24,19
	sts _source,R24
	.dbline 342
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 343
; 			  }
	.dbline 344
; 		 break;
	xjmp L3
L50:
	.dbline 347
; 
;      case SET2_ANALOG:
; 		 if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L51
X35:
	.dbline 347
	.dbline 348
; 		 	 source = SET2_AES75;
	ldi R24,16
	sts _source,R24
	.dbline 349
; 			 mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 350
; 			 }
	xjmp L3
L51:
	.dbline 351
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L53
X36:
	.dbline 351
	.dbline 352
; 		 	  source = SET2_AES110;
	ldi R24,17
	sts _source,R24
	.dbline 353
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 354
; 			  }			  
	xjmp L3
L53:
	.dbline 355
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L55
X37:
	lds R24,_audio_source_max
	cpi R24,5
	brne L55
X38:
	.dbline 355
	.dbline 356
; 		 	  source = SET2_SDI12;
	ldi R24,18
	sts _source,R24
	.dbline 357
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 358
; 			  }
	xjmp L3
L55:
	.dbline 359
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L57
X39:
	lds R24,_audio_source_max
	cpi R24,5
	brne L57
X40:
	.dbline 359
	.dbline 360
; 		 	  source = SET2_SDI34;
	ldi R24,19
	sts _source,R24
	.dbline 361
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 362
; 			  }
	xjmp L3
L57:
	.dbline 363
; 		 else{
	.dbline 364
; 	          source = SET3_ANALOG;
	ldi R24,20
	sts _source,R24
	.dbline 365
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 366
; 			  }
	.dbline 367
; 		 break;
	xjmp L3
L59:
	.dbline 370
; 
; 	  case SET2_AES75:
; 		 if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L60
X41:
	.dbline 370
	.dbline 371
; 		 	 source = SET2_AES110;
	ldi R24,17
	sts _source,R24
	.dbline 372
; 			 mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 373
; 			 }
	xjmp L3
L60:
	.dbline 374
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L62
X42:
	lds R24,_audio_source_max
	cpi R24,5
	brne L62
X43:
	.dbline 374
	.dbline 375
; 		 	  source = SET2_SDI12;
	ldi R24,18
	sts _source,R24
	.dbline 376
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 377
; 			  }
	xjmp L3
L62:
	.dbline 378
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L64
X44:
	lds R24,_audio_source_max
	cpi R24,5
	brne L64
X45:
	.dbline 378
	.dbline 379
; 		 	  source = SET2_SDI34;
	ldi R24,19
	sts _source,R24
	.dbline 380
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 381
; 			  }
	xjmp L3
L64:
	.dbline 382
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L66
X46:
	lds R24,_analog_available
	cpi R24,1
	brne L66
X47:
	.dbline 382
	.dbline 383
; 		 	  source = SET3_ANALOG;
	ldi R24,20
	sts _source,R24
	.dbline 384
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 385
; 			  }
	xjmp L3
L66:
	.dbline 386
; 		 else{
	.dbline 387
; 		 	  source = SET3_AES75;
	ldi R24,21
	sts _source,R24
	.dbline 388
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 389
; 			  }
	.dbline 390
; 		 break;
	xjmp L3
L68:
	.dbline 393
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
	.dbline 393
	.dbline 394
; 		 	  source = SET2_SDI12;
	ldi R24,18
	sts _source,R24
	.dbline 395
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 396
; 			  }
	xjmp L3
L69:
	.dbline 397
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L71
X50:
	lds R24,_audio_source_max
	cpi R24,5
	brne L71
X51:
	.dbline 397
	.dbline 398
; 		 	  source = SET2_SDI34;
	ldi R24,19
	sts _source,R24
	.dbline 399
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 400
; 			  }
	xjmp L3
L71:
	.dbline 401
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L73
X52:
	lds R24,_analog_available
	cpi R24,1
	brne L73
X53:
	.dbline 401
	.dbline 402
; 		 	  source = SET3_ANALOG;
	ldi R24,20
	sts _source,R24
	.dbline 403
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 404
; 			  }
	xjmp L3
L73:
	.dbline 405
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L75
X54:
	.dbline 405
	.dbline 406
; 		 	  source = SET3_AES75;
	ldi R24,21
	sts _source,R24
	.dbline 407
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 408
; 			  }
	xjmp L3
L75:
	.dbline 409
; 		 else{
	.dbline 410
; 		 	 source = SET3_AES110;
	ldi R24,22
	sts _source,R24
	.dbline 411
; 			 mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 412
; 			 }
	.dbline 413
; 		 break;
	xjmp L3
L77:
	.dbline 417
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
	.dbline 417
	.dbline 418
; 		 	  source = SET2_SDI34;
	ldi R24,19
	sts _source,R24
	.dbline 419
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 420
; 			  }
	xjmp L3
L78:
	.dbline 421
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L80
X57:
	lds R24,_analog_available
	cpi R24,1
	brne L80
X58:
	.dbline 421
	.dbline 422
; 		 	  source = SET3_ANALOG;
	ldi R24,20
	sts _source,R24
	.dbline 423
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 424
; 			  }
	xjmp L3
L80:
	.dbline 425
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L82
X59:
	.dbline 425
	.dbline 426
; 		 	 source = SET3_AES75;
	ldi R24,21
	sts _source,R24
	.dbline 427
; 			 mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 428
; 			 }
	xjmp L3
L82:
	.dbline 429
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L84
X60:
	.dbline 429
	.dbline 430
; 		 	 source = SET3_AES110;
	ldi R24,22
	sts _source,R24
	.dbline 431
; 			 mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 432
; 			 }
	xjmp L3
L84:
	.dbline 433
; 		 else{
	.dbline 434
; 		 	  source = SET3_SDI12;
	ldi R24,23
	sts _source,R24
	.dbline 435
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 436
; 			  }
	.dbline 437
; 		 break;
	xjmp L3
L86:
	.dbline 440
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
	.dbline 440
	.dbline 441
; 		 	  source = SET3_ANALOG;
	ldi R24,20
	sts _source,R24
	.dbline 442
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 443
; 			  }
	xjmp L3
L87:
	.dbline 444
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L89
X63:
	.dbline 444
	.dbline 445
; 		 	  source = SET3_AES75;
	ldi R24,21
	sts _source,R24
	.dbline 446
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 447
; 			  }
	xjmp L3
L89:
	.dbline 448
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L91
X64:
	.dbline 448
	.dbline 449
; 		 	  source = SET3_AES110;
	ldi R24,22
	sts _source,R24
	.dbline 450
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 451
; 			  }
	xjmp L3
L91:
	.dbline 452
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L93
X65:
	lds R24,_audio_source_max
	cpi R24,5
	brne L93
X66:
	.dbline 452
	.dbline 453
; 		 	  source = SET3_SDI12;
	ldi R24,23
	sts _source,R24
	.dbline 454
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 455
; 			  }
	xjmp L3
L93:
	.dbline 456
; 		 else{
	.dbline 457
; 		 	  source = SET3_SDI34;
	ldi R24,24
	sts _source,R24
	.dbline 458
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 459
; 			  }
	.dbline 460
; 		 break;
	xjmp L3
L95:
	.dbline 463
; 
; 	 case SET3_ANALOG:
; 		 if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L96
X67:
	.dbline 463
	.dbline 464
; 		 	 source = SET3_AES75;
	ldi R24,21
	sts _source,R24
	.dbline 465
; 			 mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 466
; 			 }
	xjmp L3
L96:
	.dbline 467
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L98
X68:
	.dbline 467
	.dbline 468
; 		 	  source = SET3_AES110;
	ldi R24,22
	sts _source,R24
	.dbline 469
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 470
; 			  }
	xjmp L3
L98:
	.dbline 471
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L100
X69:
	lds R24,_audio_source_max
	cpi R24,5
	brne L100
X70:
	.dbline 471
	.dbline 472
; 		 	  source = SET3_SDI12;
	ldi R24,23
	sts _source,R24
	.dbline 473
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 474
; 			  }
	xjmp L3
L100:
	.dbline 475
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L102
X71:
	lds R24,_audio_source_max
	cpi R24,5
	brne L102
X72:
	.dbline 475
	.dbline 476
; 		 	  source = SET3_SDI34;
	ldi R24,24
	sts _source,R24
	.dbline 477
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 478
; 			  }
	xjmp L3
L102:
	.dbline 479
; 		 else{
	.dbline 480
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 481
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 482
; 			  }
	.dbline 483
; 		 break;
	xjmp L3
L104:
	.dbline 486
; 
; 	 case SET3_AES75:
; 		 if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L105
X73:
	.dbline 486
	.dbline 487
; 		 	 source = SET3_AES110;
	ldi R24,22
	sts _source,R24
	.dbline 488
; 			 mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 489
; 			 }
	xjmp L3
L105:
	.dbline 490
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L107
X74:
	lds R24,_audio_source_max
	cpi R24,5
	brne L107
X75:
	.dbline 490
	.dbline 491
; 		 	  source = SET3_SDI12;
	ldi R24,23
	sts _source,R24
	.dbline 492
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 493
; 			  }
	xjmp L3
L107:
	.dbline 494
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L109
X76:
	lds R24,_audio_source_max
	cpi R24,5
	brne L109
X77:
	.dbline 494
	.dbline 495
; 		 	  source = SET3_SDI34;
	ldi R24,24
	sts _source,R24
	.dbline 496
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 497
; 			  }
	xjmp L3
L109:
	.dbline 498
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L111
X78:
	lds R24,_analog_available
	cpi R24,1
	brne L111
X79:
	.dbline 498
	.dbline 499
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 500
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 501
; 			  }
	xjmp L3
L111:
	.dbline 502
; 		 else{
	.dbline 503
; 		 	  source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 504
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 505
; 			  }
	.dbline 506
; 		 break;
	xjmp L3
L113:
	.dbline 509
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
	.dbline 509
	.dbline 510
; 		 	  source = SET3_SDI12;
	ldi R24,23
	sts _source,R24
	.dbline 511
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 512
; 			  }
	xjmp L3
L114:
	.dbline 513
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L116
X82:
	lds R24,_audio_source_max
	cpi R24,5
	brne L116
X83:
	.dbline 513
	.dbline 514
; 		 	  source = SET3_SDI34;
	ldi R24,24
	sts _source,R24
	.dbline 515
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 516
; 			  }
	xjmp L3
L116:
	.dbline 517
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L118
X84:
	lds R24,_analog_available
	cpi R24,1
	brne L118
X85:
	.dbline 517
	.dbline 518
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 519
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 520
; 			  }
	xjmp L3
L118:
	.dbline 521
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L120
X86:
	.dbline 521
	.dbline 522
; 		 	 source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 523
; 			 mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 524
; 			 }
	xjmp L3
L120:
	.dbline 525
; 		 else{ 
	.dbline 526
; 		 	 source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 527
; 			 mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 528
; 			 }
	.dbline 529
; 		 break;
	xjmp L3
L122:
	.dbline 533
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
	.dbline 533
	.dbline 534
; 		 	  source = SET3_SDI34;
	ldi R24,24
	sts _source,R24
	.dbline 535
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 536
; 			  }
	xjmp L3
L123:
	.dbline 537
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L125
X89:
	lds R24,_analog_available
	cpi R24,1
	brne L125
X90:
	.dbline 537
	.dbline 538
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 539
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 540
; 			  }
	xjmp L3
L125:
	.dbline 541
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L127
X91:
	.dbline 541
	.dbline 542
; 		 	 source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 543
; 			 mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 544
; 			 }
	xjmp L3
L127:
	.dbline 545
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L129
X92:
	.dbline 545
	.dbline 546
; 		 	  source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 547
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 548
; 			  }
	xjmp L3
L129:
	.dbline 549
; 		 else{
	.dbline 550
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 551
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 552
; 			  }
	.dbline 553
; 		 break;
	xjmp L3
L131:
	.dbline 556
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
	.dbline 556
	.dbline 557
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 558
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 559
; 			  }
	xjmp L3
L132:
	.dbline 560
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L134
X95:
	.dbline 560
	.dbline 561
; 		 	 source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 562
; 			 mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 563
; 			 }
	xjmp L3
L134:
	.dbline 564
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L136
X96:
	.dbline 564
	.dbline 565
; 		 	  source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 566
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 567
; 			  }
	xjmp L3
L136:
	.dbline 568
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L138
X97:
	lds R24,_audio_source_max
	cpi R24,5
	brne L138
X98:
	.dbline 568
	.dbline 569
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 570
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 571
; 			  }
	xjmp L3
L138:
	.dbline 572
; 		 else{
	.dbline 573
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 574
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 575
; 			  }
	.dbline 576
; 		 break;
	xjmp L3
L2:
	.dbline 580
; 		 
; 	 
; 	 default:
; 			NOP();
	nop
	.dbline 581
; 			}
L3:
	.dbline -2
L1:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e MODE5_SOURCE_DECREMENT _MODE5_SOURCE_DECREMENT fV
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
_MODE5_SOURCE_DECREMENT::
	.dbline -1
	.dbline 585
; 	}
; 	/*****************************************************************/
; 	void MODE5_SOURCE_DECREMENT(void)
; 	{
	.dbline 586
; 	 preset_tally = 0;				 // no presets
	clr R2
	sts _preset_tally,R2
	.dbline 588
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
	.dbfile H:\AMS8\AMS82\Software\Atmel\Ams8e-5\V2120can\mode5.c
	.dbline 588
L145:
	.dbline 590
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
	.dbline 590
	.dbline 591
; 		 	  source = SET3_SDI34;
	ldi R24,24
	sts _source,R24
	.dbline 592
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 593
; 			  }
	xjmp L143
L146:
	.dbline 594
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L148
X106:
	lds R24,_audio_source_max
	cpi R24,5
	brne L148
X107:
	.dbline 594
	.dbline 595
; 		 	  source = SET3_SDI12;
	ldi R24,23
	sts _source,R24
	.dbline 596
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 597
; 			  }
	xjmp L143
L148:
	.dbline 598
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L150
X108:
	.dbline 598
	.dbline 599
; 		 	  source = SET3_AES110;
	ldi R24,22
	sts _source,R24
	.dbline 600
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 601
; 			  }
	xjmp L143
L150:
	.dbline 602
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L152
X109:
	.dbline 602
	.dbline 603
; 		 	 source = SET3_AES75;
	ldi R24,21
	sts _source,R24
	.dbline 604
; 			 mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 605
; 			 }
	xjmp L143
L152:
	.dbline 606
; 		 else{
	.dbline 607
; 	          source = SET3_ANALOG;
	ldi R24,20
	sts _source,R24
	.dbline 608
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 609
; 			  }
	.dbline 610
; 		 break;
	xjmp L143
L154:
	.dbline 613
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
	.dbline 613
	.dbline 614
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 615
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 616
; 			  }
	xjmp L143
L155:
	.dbline 617
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L157
X112:
	lds R24,_audio_source_max
	cpi R24,5
	brne L157
X113:
	.dbline 617
	.dbline 618
; 		 	  source = SET3_SDI34;
	ldi R24,24
	sts _source,R24
	.dbline 619
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 620
; 			  }
	xjmp L143
L157:
	.dbline 621
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L159
X114:
	lds R24,_audio_source_max
	cpi R24,5
	brne L159
X115:
	.dbline 621
	.dbline 622
; 		 	  source = SET3_SDI12;
	ldi R24,23
	sts _source,R24
	.dbline 623
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 624
; 			  }
	xjmp L143
L159:
	.dbline 625
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L161
X116:
	.dbline 625
	.dbline 626
; 		 	  source = SET3_AES110;
	ldi R24,22
	sts _source,R24
	.dbline 627
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 628
; 			  }
	xjmp L143
L161:
	.dbline 629
; 		 else{
	.dbline 630
; 		 	  source = SET3_AES75;
	ldi R24,21
	sts _source,R24
	.dbline 631
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 632
; 			  }
	.dbline 633
; 		 break;
	xjmp L143
L163:
	.dbline 636
; 
; 	 case SET1_AES110:
; 		 if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L164
X117:
	.dbline 636
	.dbline 637
; 		 	  source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 638
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 639
; 			  }
	xjmp L143
L164:
	.dbline 640
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L166
X118:
	lds R24,_analog_available
	cpi R24,1
	brne L166
X119:
	.dbline 640
	.dbline 641
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 642
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 643
; 			  }
	xjmp L143
L166:
	.dbline 644
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L168
X120:
	lds R24,_audio_source_max
	cpi R24,5
	brne L168
X121:
	.dbline 644
	.dbline 645
; 		 	  source = SET3_SDI34;
	ldi R24,24
	sts _source,R24
	.dbline 646
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 647
; 			  }
	xjmp L143
L168:
	.dbline 648
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L170
X122:
	lds R24,_audio_source_max
	cpi R24,5
	brne L170
X123:
	.dbline 648
	.dbline 649
; 		 	  source = SET3_SDI12;
	ldi R24,23
	sts _source,R24
	.dbline 650
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 651
; 			  }
	xjmp L143
L170:
	.dbline 652
; 		 else{
	.dbline 653
; 		 	 source = SET3_AES110;
	ldi R24,22
	sts _source,R24
	.dbline 654
; 			 mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 655
; 			 }
	.dbline 656
; 		 break;
	xjmp L143
L172:
	.dbline 659
; 		 
; 	 case SET1_SDI12:
; 		 if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L173
X124:
	.dbline 659
	.dbline 660
; 		 	 source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 661
; 			 mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 662
; 			 }
	xjmp L143
L173:
	.dbline 663
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L175
X125:
	.dbline 663
	.dbline 664
; 		 	 source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 665
; 			 mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 666
; 			 }
	xjmp L143
L175:
	.dbline 667
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L177
X126:
	lds R24,_analog_available
	cpi R24,1
	brne L177
X127:
	.dbline 667
	.dbline 668
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 669
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 670
; 			  }
	xjmp L143
L177:
	.dbline 671
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L179
X128:
	lds R24,_audio_source_max
	cpi R24,5
	brne L179
X129:
	.dbline 671
	.dbline 672
; 		 	  source = SET3_SDI34;
	ldi R24,24
	sts _source,R24
	.dbline 673
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 674
; 			  }
	xjmp L143
L179:
	.dbline 675
; 		 else{
	.dbline 676
; 		 	  source = SET3_SDI12;
	ldi R24,23
	sts _source,R24
	.dbline 677
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 678
; 			  }
	.dbline 679
; 		 break;
	xjmp L143
L181:
	.dbline 682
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
	.dbline 682
	.dbline 683
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 684
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 685
; 			  }
	xjmp L143
L182:
	.dbline 686
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L184
X132:
	.dbline 686
	.dbline 687
; 		 	  source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 688
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 689
; 			  }
	xjmp L143
L184:
	.dbline 690
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L186
X133:
	.dbline 690
	.dbline 691
; 		 	 source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 692
; 			 mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 693
; 			 }
	xjmp L143
L186:
	.dbline 694
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L188
X134:
	lds R24,_analog_available
	cpi R24,1
	brne L188
X135:
	.dbline 694
	.dbline 695
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 696
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 697
; 			  }
	xjmp L143
L188:
	.dbline 698
; 		 else{
	.dbline 699
; 		 	  source = SET3_SDI34;
	ldi R24,24
	sts _source,R24
	.dbline 700
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 701
; 			  }
	.dbline 702
; 		 break;
	xjmp L143
L190:
	.dbline 705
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
	.dbline 705
	.dbline 706
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 707
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 708
; 			  }
	xjmp L143
L191:
	.dbline 709
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L193
X138:
	lds R24,_audio_source_max
	cpi R24,5
	brne L193
X139:
	.dbline 709
	.dbline 710
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 711
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 712
; 			  }
	xjmp L143
L193:
	.dbline 713
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L195
X140:
	.dbline 713
	.dbline 714
; 		 	  source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 715
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 716
; 			  }
	xjmp L143
L195:
	.dbline 717
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L197
X141:
	.dbline 717
	.dbline 718
; 		 	  source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 719
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 720
; 			  }
	xjmp L143
L197:
	.dbline 721
; 		 else{
	.dbline 722
; 	          source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 723
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 724
; 			  }
	.dbline 725
; 		 break;
	xjmp L143
L199:
	.dbline 728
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
	.dbline 728
	.dbline 729
; 		 	  source = SET2_ANALOG;
	ldi R24,15
	sts _source,R24
	.dbline 730
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 731
; 			  }
	xjmp L143
L200:
	.dbline 732
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L202
X144:
	lds R24,_audio_source_max
	cpi R24,5
	brne L202
X145:
	.dbline 732
	.dbline 733
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 734
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 735
; 			  }
	xjmp L143
L202:
	.dbline 736
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L204
X146:
	lds R24,_audio_source_max
	cpi R24,5
	brne L204
X147:
	.dbline 736
	.dbline 737
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 738
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 739
; 			  }
	xjmp L143
L204:
	.dbline 740
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L206
X148:
	.dbline 740
	.dbline 741
; 		 	  source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 742
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 743
; 			  }
	xjmp L143
L206:
	.dbline 744
; 		 else{
	.dbline 745
; 		 	  source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 746
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 747
; 			  }
	.dbline 748
; 		 break;
	xjmp L143
L208:
	.dbline 751
; 
; 	 case SET2_AES110:
; 		 if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L209
X149:
	.dbline 751
	.dbline 752
; 		 	  source = SET2_AES75;
	ldi R24,16
	sts _source,R24
	.dbline 753
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 754
; 			  }
	xjmp L143
L209:
	.dbline 755
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L211
X150:
	lds R24,_analog_available
	cpi R24,1
	brne L211
X151:
	.dbline 755
	.dbline 756
; 		 	  source = SET2_ANALOG;
	ldi R24,15
	sts _source,R24
	.dbline 757
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 758
; 			  }
	xjmp L143
L211:
	.dbline 759
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L213
X152:
	lds R24,_audio_source_max
	cpi R24,5
	brne L213
X153:
	.dbline 759
	.dbline 760
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 761
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 762
; 			  }
	xjmp L143
L213:
	.dbline 763
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L215
X154:
	lds R24,_audio_source_max
	cpi R24,5
	brne L215
X155:
	.dbline 763
	.dbline 764
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 765
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 766
; 			  }
	xjmp L143
L215:
	.dbline 767
; 		 else{
	.dbline 768
; 		 	 source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 769
; 			 mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 770
; 			 }
	.dbline 771
; 		 break;
	xjmp L143
L217:
	.dbline 775
; 	
; 	 
; 	 case SET2_SDI12:
; 		 if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L218
X156:
	.dbline 775
	.dbline 776
; 		 	 source = SET2_AES110;
	ldi R24,17
	sts _source,R24
	.dbline 777
; 			 mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 778
; 			 }
	xjmp L143
L218:
	.dbline 779
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L220
X157:
	.dbline 779
	.dbline 780
; 		 	 source = SET2_AES75;
	ldi R24,16
	sts _source,R24
	.dbline 781
; 			 mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 782
; 			 }
	xjmp L143
L220:
	.dbline 783
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L222
X158:
	lds R24,_analog_available
	cpi R24,1
	brne L222
X159:
	.dbline 783
	.dbline 784
; 		 	  source = SET2_ANALOG;
	ldi R24,15
	sts _source,R24
	.dbline 785
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 786
; 			  }
	xjmp L143
L222:
	.dbline 787
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L224
X160:
	lds R24,_audio_source_max
	cpi R24,5
	brne L224
X161:
	.dbline 787
	.dbline 788
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 789
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 790
; 			  }
	xjmp L143
L224:
	.dbline 791
; 		 else{
	.dbline 792
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 793
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 794
; 			  }
	.dbline 795
; 		 break;
	xjmp L143
L226:
	.dbline 798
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
	.dbline 798
	.dbline 799
; 		 	  source = SET2_SDI12;
	ldi R24,18
	sts _source,R24
	.dbline 800
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 801
; 			  }
	xjmp L143
L227:
	.dbline 802
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L229
X164:
	.dbline 802
	.dbline 803
; 		 	  source = SET2_AES110;
	ldi R24,17
	sts _source,R24
	.dbline 804
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 805
; 			  }
	xjmp L143
L229:
	.dbline 806
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L231
X165:
	.dbline 806
	.dbline 807
; 		 	  source = SET2_AES75;
	ldi R24,16
	sts _source,R24
	.dbline 808
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 809
; 			  }
	xjmp L143
L231:
	.dbline 810
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L233
X166:
	lds R24,_analog_available
	cpi R24,1
	brne L233
X167:
	.dbline 810
	.dbline 811
; 		 	  source = SET2_ANALOG;
	ldi R24,15
	sts _source,R24
	.dbline 812
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 813
; 			  }
	xjmp L143
L233:
	.dbline 814
; 		 else{
	.dbline 815
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 816
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 817
; 			  }
	.dbline 818
; 		 break;
	xjmp L143
L235:
	.dbline 821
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
	.dbline 821
	.dbline 822
; 		 	  source = SET2_SDI34;
	ldi R24,19
	sts _source,R24
	.dbline 823
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 824
; 			  }
	xjmp L143
L236:
	.dbline 825
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L238
X170:
	lds R24,_audio_source_max
	cpi R24,5
	brne L238
X171:
	.dbline 825
	.dbline 826
; 		 	  source = SET2_SDI12;
	ldi R24,18
	sts _source,R24
	.dbline 827
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 828
; 			  }
	xjmp L143
L238:
	.dbline 829
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L240
X172:
	.dbline 829
	.dbline 830
; 		 	  source = SET2_AES110;
	ldi R24,17
	sts _source,R24
	.dbline 831
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 832
; 			  }
	xjmp L143
L240:
	.dbline 833
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L242
X173:
	.dbline 833
	.dbline 834
; 		 	  source = SET2_AES75;
	ldi R24,16
	sts _source,R24
	.dbline 835
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 836
; 			  }
	xjmp L143
L242:
	.dbline 837
; 		 else{
	.dbline 838
; 		 	  source = SET2_ANALOG;
	ldi R24,15
	sts _source,R24
	.dbline 839
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 840
; 			  }
	.dbline 841
; 		 break;
	xjmp L143
L244:
	.dbline 844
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
	.dbline 844
	.dbline 845
; 		 	  source = SET3_ANALOG;
	ldi R24,20
	sts _source,R24
	.dbline 846
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 847
; 			  }
	xjmp L143
L245:
	.dbline 848
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L247
X176:
	lds R24,_audio_source_max
	cpi R24,5
	brne L247
X177:
	.dbline 848
	.dbline 849
; 		 	  source = SET2_SDI34;
	ldi R24,19
	sts _source,R24
	.dbline 850
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 851
; 			  }
	xjmp L143
L247:
	.dbline 852
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L249
X178:
	lds R24,_audio_source_max
	cpi R24,5
	brne L249
X179:
	.dbline 852
	.dbline 853
; 		 	  source = SET2_SDI12;
	ldi R24,18
	sts _source,R24
	.dbline 854
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 855
; 			  }
	xjmp L143
L249:
	.dbline 856
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L251
X180:
	.dbline 856
	.dbline 857
; 		 	  source = SET2_AES110;
	ldi R24,17
	sts _source,R24
	.dbline 858
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 859
; 			  }
	xjmp L143
L251:
	.dbline 860
; 		 else{
	.dbline 861
; 		 	  source = SET2_AES75;
	ldi R24,16
	sts _source,R24
	.dbline 862
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 863
; 			  } 
	.dbline 864
; 		 break;
	xjmp L143
L253:
	.dbline 867
; 
; 	 case SET3_AES110:
; 		 if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L254
X181:
	.dbline 867
	.dbline 868
; 		 	 source = SET3_AES75;
	ldi R24,21
	sts _source,R24
	.dbline 869
; 			 mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 870
; 			 }
	xjmp L143
L254:
	.dbline 871
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L256
X182:
	lds R24,_analog_available
	cpi R24,1
	brne L256
X183:
	.dbline 871
	.dbline 872
; 		 	  source = SET3_ANALOG;
	ldi R24,20
	sts _source,R24
	.dbline 873
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 874
; 			  }
	xjmp L143
L256:
	.dbline 875
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L258
X184:
	lds R24,_audio_source_max
	cpi R24,5
	brne L258
X185:
	.dbline 875
	.dbline 876
; 		 	  source = SET2_SDI34;
	ldi R24,19
	sts _source,R24
	.dbline 877
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 878
; 			  }
	xjmp L143
L258:
	.dbline 879
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L260
X186:
	lds R24,_audio_source_max
	cpi R24,5
	brne L260
X187:
	.dbline 879
	.dbline 880
; 		 	  source = SET2_SDI12;
	ldi R24,18
	sts _source,R24
	.dbline 881
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 882
; 			  }
	xjmp L143
L260:
	.dbline 883
; 		 else{ 
	.dbline 884
; 		 	   source = SET2_AES110;
	ldi R24,17
	sts _source,R24
	.dbline 885
; 			   mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 886
; 			   }
	.dbline 887
; 		 break;
	xjmp L143
L262:
	.dbline 891
; 	
; 	 
; 	 case SET3_SDI12:
; 		 if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L263
X188:
	.dbline 891
	.dbline 892
; 		 	 source = SET3_AES110;
	ldi R24,22
	sts _source,R24
	.dbline 893
; 			 mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 894
; 			 }
	xjmp L143
L263:
	.dbline 895
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L265
X189:
	.dbline 895
	.dbline 896
; 		 	 source = SET3_AES75;
	ldi R24,21
	sts _source,R24
	.dbline 897
; 			 mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 898
; 			 }
	xjmp L143
L265:
	.dbline 899
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L267
X190:
	lds R24,_analog_available
	cpi R24,1
	brne L267
X191:
	.dbline 899
	.dbline 900
; 		 	  source = SET3_ANALOG;
	ldi R24,20
	sts _source,R24
	.dbline 901
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 902
; 			  }
	xjmp L143
L267:
	.dbline 903
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L269
X192:
	lds R24,_audio_source_max
	cpi R24,5
	brne L269
X193:
	.dbline 903
	.dbline 904
; 		 	  source = SET2_SDI34;
	ldi R24,19
	sts _source,R24
	.dbline 905
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 906
; 			  }
	xjmp L143
L269:
	.dbline 907
; 		 else{
	.dbline 908
; 		 	  source = SET2_SDI12;
	ldi R24,18
	sts _source,R24
	.dbline 909
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 910
; 			  }
	.dbline 911
; 		 break;
	xjmp L143
L271:
	.dbline 914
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
	.dbline 914
	.dbline 915
; 		 	  source = SET3_SDI12;
	ldi R24,23
	sts _source,R24
	.dbline 916
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 917
; 			  }
	xjmp L143
L272:
	.dbline 918
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L274
X196:
	.dbline 918
	.dbline 919
; 		 	  source = SET3_AES110;
	ldi R24,22
	sts _source,R24
	.dbline 920
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 921
; 			  }
	xjmp L143
L274:
	.dbline 922
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L276
X197:
	.dbline 922
	.dbline 923
; 		 	 source = SET3_AES75;
	ldi R24,21
	sts _source,R24
	.dbline 924
; 			 mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 925
; 			 }
	xjmp L143
L276:
	.dbline 926
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L278
X198:
	lds R24,_analog_available
	cpi R24,1
	brne L278
X199:
	.dbline 926
	.dbline 927
; 		 	  source = SET3_ANALOG;
	ldi R24,20
	sts _source,R24
	.dbline 928
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 929
; 			  }
	xjmp L143
L278:
	.dbline 930
; 		 else{
	.dbline 931
; 		 	  source = SET2_SDI34;
	ldi R24,19
	sts _source,R24
	.dbline 932
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 933
; 			  }
	.dbline 934
; 		 break;
	xjmp L143
L142:
	.dbline 938
; 		 
; 	 
; 	 default:
; 			NOP();
	nop
	.dbline 939
; 			}
L143:
	.dbline -2
L141:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e MODE5_TRANSLATE_PUSHBUTTONS _MODE5_TRANSLATE_PUSHBUTTONS fV
;          data1 -> R10
	.even
_MODE5_TRANSLATE_PUSHBUTTONS::
	xcall push_xgset303C
	mov R10,R16
	.dbline -1
	.dbline 943
; 	}
; /**************************************************************************/
; void MODE5_TRANSLATE_PUSHBUTTONS(unsigned char data1)
; {
	.dbline 944
;  if ((mode5_setup == SET2) || (mode5_setup == SET1)){
	lds R2,_mode5_setup
	mov R24,R2
	cpi R24,2
	breq L284
X202:
	cpi R24,1
	breq X467
	xjmp L282
X467:
X203:
L284:
	.dbline 944
	.dbline 945
;  	if (input_refresh == YES){
	lds R24,_input_refresh
	cpi R24,1
	breq X468
	xjmp L283
X468:
X204:
	.dbline 945
	.dbline 946
;  	   switch (screen){
	lds R20,_screen
	clr R21
	cpi R20,11
	ldi R30,0
	cpc R21,R30
	brne X469
	xjmp L382
X469:
X205:
	cpi R20,12
	ldi R30,0
	cpc R21,R30
	brne X470
	xjmp L396
X470:
X206:
	ldi R24,12
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brlt L440
X207:
L439:
	cpi R20,1
	ldi R30,0
	cpc R21,R30
	breq L290
X208:
	cpi R20,3
	ldi R30,0
	cpc R21,R30
	brne X471
	xjmp L325
X471:
X209:
	xjmp L287
L440:
	cpi R20,100
	ldi R30,0
	cpc R21,R30
	brne X472
	xjmp L288
X472:
X210:
	cpi R20,101
	ldi R30,0
	cpc R21,R30
	brne X473
	xjmp L288
X473:
X211:
	cpi R20,102
	ldi R30,0
	cpc R21,R30
	brne X474
	xjmp L288
X474:
X212:
	cpi R20,103
	ldi R30,0
	cpc R21,R30
	brne X475
	xjmp L288
X475:
X213:
	cpi R20,104
	ldi R30,0
	cpc R21,R30
	brne X476
	xjmp L288
X476:
X214:
	xjmp L287
L290:
	.dbline 948
; 	   case SOURCE_SCREEN:			// different source inputs
; 		 activity_counter = 0;		//reset the counter for supplementary screens
	clr R2
	clr R3
	sts _activity_counter+1,R3
	sts _activity_counter,R2
	.dbline 950
; 		 
; 		 communication_mode = SOURCE_SCREEN;
	ldi R24,1
	sts _communication_mode,R24
	.dbline 952
; 		 
;  		 if ((data1 & 0x02) != 0){ 	// input 4
	sbrs R10,1
	rjmp L291
X215:
	.dbline 952
	.dbline 953
;  	   	 	refresh = YES;	   //you must update the screen to acknowledge the change
	sts _refresh,R24
	.dbline 955
; 		 
; 			preset = 0;
	sts _preset,R2
	.dbline 956
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 957
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 959
; 			
; 			if ((input & 0x40) == 0){
	sbrc R24,6
	rjmp L293
X216:
	.dbline 959
	.dbline 960
; 			   input |=  0x40;	 // turn on input 4
	ori R24,64
	sts _input,R24
	.dbline 961
; 			   input &= ~0x16;   // turn off input 1-3
	andi R24,233
	sts _input,R24
	.dbline 962
; 			   input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 963
; 			   s_input_number = NO4;
	sts _s_input_number,R24
	.dbline 967
; 			   //if ((source == SDI12) || (source == SDI34)){
; 			   //	  s_input_number = NO2;
; 				  
; 			}
L293:
	.dbline 968
; 		 }
L291:
	.dbline 970
;  		 
; 		 if ((data1 & 0x08) != 0){ 	// input 3
	sbrs R10,3
	rjmp L295
X217:
	.dbline 970
	.dbline 971
;  	   	 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 973
; 		 
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 974
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 975
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 977
; 			
; 			if ((input & 0x10) == 0){
	sbrc R24,4
	rjmp L297
X218:
	.dbline 977
	.dbline 978
; 			   input |= 0x10;	 // turn on input 3
	ori R24,16
	sts _input,R24
	.dbline 979
; 			   input &= ~0x46;	 // turn off input 1,2 and 4
	andi R24,185
	sts _input,R24
	.dbline 980
; 			   input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	.dbline 981
; 			   s_input_number = NO3;
	sts _s_input_number,R24
	.dbline 985
; 			   //if ((source == SDI12) || (source == SDI34)){
; 			   //	  s_input_number = NO1;
; 				  
; 			}
L297:
	.dbline 986
; 		  }
L295:
	.dbline 988
;  		 
; 		 if ((data1 & 0x20) != 0){ 	// input 2
	sbrs R10,5
	rjmp L299
X219:
	.dbline 988
	.dbline 989
; 		 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 991
; 		 
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 992
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 993
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 995
; 			
; 			if ((input & 0x04) == 0){
	sbrc R24,2
	rjmp L301
X220:
	.dbline 995
	.dbline 996
; 			   input |= 0x04;	 // turn on input 2
	ori R24,4
	sts _input,R24
	.dbline 997
; 			   input &= ~0x52;	 // turn off input 1,3 and 4
	andi R24,173
	sts _input,R24
	.dbline 998
; 			   input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	.dbline 999
; 			   s_input_number = NO2;
	sts _s_input_number,R24
	.dbline 1001
; 			   
; 			}
L301:
	.dbline 1002
; 		 }
L299:
	.dbline 1004
;  		 
; 		 if ((data1 & 0x40) != 0){ 	// input 1
	sbrs R10,6
	rjmp L303
X221:
	.dbline 1004
	.dbline 1005
; 		 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1007
; 		 
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1008
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 1009
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 1011
; 			
; 			if ((input & 0x02) == 0){
	sbrc R24,1
	rjmp L305
X222:
	.dbline 1011
	.dbline 1012
; 			   input |= 0x02;	 // turn on input 1
	ori R24,2
	sts _input,R24
	.dbline 1013
; 			   input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 1014
; 			   input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	.dbline 1015
; 			   s_input_number = NO1;
	sts _s_input_number,R24
	.dbline 1016
; 			}
L305:
	.dbline 1017
; 		 }
L303:
	.dbline 1021
;  		 
; 		 // PRESET CHANGES
; 		 
; 		 if (mode5_setup != SET1){
	lds R24,_mode5_setup
	cpi R24,1
	brne X477
	xjmp L307
X477:
X223:
	.dbline 1021
	.dbline 1022
; 			if ((data1 & 0x01) != 0){	 // preset D
	sbrs R10,0
	rjmp L309
X224:
	.dbline 1022
	.dbline 1023
; 		 	   screen = PRESET_SCREEN;	 //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1024
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1025
;  	   	 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1027
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	ldi R24,3
	sts _communication_mode,R24
	.dbline 1029
; 		 
; 		 	   if ((input & 0x80) == 0){
	lds R2,_input
	sbrc R2,7
	rjmp L311
X225:
	.dbline 1029
	.dbline 1030
; 			   	  input |=  0x80;	  	 // turn on preset D
	mov R24,R2
	ori R24,128
	sts _input,R24
	.dbline 1031
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 1032
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 1033
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1034
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 1035
; 			   	  }
L311:
	.dbline 1036
; 		 	}
L309:
	.dbline 1038
; 		 	
; 			if ((data1 & 0x04) != 0){ 	// preset C
	sbrs R10,2
	rjmp L313
X226:
	.dbline 1038
	.dbline 1039
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1040
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1042
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1044
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	ldi R24,3
	sts _communication_mode,R24
	.dbline 1046
; 		 
; 		 	   if ((input & 0x20) == 0){
	lds R2,_input
	sbrc R2,5
	rjmp L315
X227:
	.dbline 1046
	.dbline 1047
; 			   	  input |=  0x20;	  	 // turn on preset C
	mov R24,R2
	ori R24,32
	sts _input,R24
	.dbline 1048
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 1049
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 1050
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1051
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 1052
; 			   	  }
L315:
	.dbline 1053
; 		 	}
L313:
	.dbline 1055
; 		 	
; 			if ((data1 & 0x10) != 0){ 	// preset B
	sbrs R10,4
	rjmp L317
X228:
	.dbline 1055
	.dbline 1056
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1057
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1059
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1061
; 		 
; 		 	   communication_mode = PRESET_SCREEN;
	ldi R24,3
	sts _communication_mode,R24
	.dbline 1063
; 		 
; 		 	   if ((input & 0x08) == 0){
	lds R2,_input
	sbrc R2,3
	rjmp L319
X229:
	.dbline 1063
	.dbline 1064
; 			   	  input |=  0x08;	  	 // turn on preset B
	mov R24,R2
	ori R24,8
	sts _input,R24
	.dbline 1065
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 1066
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 1067
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1068
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 1069
; 			   	  }
L319:
	.dbline 1070
; 		 	}
L317:
	.dbline 1072
; 		 	
; 			if ((data1 & 0x80) != 0){ 	// preset A
	sbrs R10,7
	rjmp L321
X230:
	.dbline 1072
	.dbline 1073
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1074
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1076
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1078
; 		 
; 		 	   communication_mode = PRESET_SCREEN;
	ldi R24,3
	sts _communication_mode,R24
	.dbline 1080
; 		 
; 		 	   if ((input & 0x01) == 0){
	lds R2,_input
	sbrc R2,0
	rjmp L323
X231:
	.dbline 1080
	.dbline 1081
; 			   	  input |=  0x01;	  	 // turn on preset A
	mov R24,R2
	ori R24,1
	sts _input,R24
	.dbline 1082
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 1083
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 1084
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1085
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 1086
; 			   	  }
L323:
	.dbline 1087
; 		    }
L321:
	.dbline 1088
; 		   }
L307:
	.dbline 1090
; 		   
; 		 SAVE_INPUT_SOURCE_INFORMATION();
	xcall _SAVE_INPUT_SOURCE_INFORMATION
	.dbline 1091
; 		 PROCESS_AUDIO_SOURCE(source);
	lds R16,_source
	xcall _PROCESS_AUDIO_SOURCE
	.dbline 1093
; 		 
; 		 break;
	xjmp L288
L325:
	.dbline 1096
; 		 
; 	case PRESET_SCREEN:			// different mix inputs
; 		 activity_counter = 0;
	clr R2
	clr R3
	sts _activity_counter+1,R3
	sts _activity_counter,R2
	.dbline 1097
; 		 screen_display = PRESET_SCREEN;	 // display the source screen
	ldi R24,3
	sts _screen_display,R24
	.dbline 1100
;  		 //information_refresh = YES; // send preset information
; 		 
; 		 communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 1101
; 		 communication_monitor_counter = 0;
	sts _communication_monitor_counter+1,R3
	sts _communication_monitor_counter,R2
	.dbline 1103
; 		 
;  		 if ((data1 & 0x01) != 0){	 // preset D
	sbrs R10,0
	rjmp L326
X232:
	.dbline 1103
	.dbline 1104
; 		 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1105
; 		 	   screen = PRESET_SCREEN;	 //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1106
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1107
;  	   	 	   if (((input & 0x80) != 0) && (preset_selector == LEFT)){
	lds R2,_input
	sbrs R2,7
	rjmp L328
X233:
	lds R2,_preset_selector
	tst R2
	brne L328
X234:
	.dbline 1107
	.dbline 1108
; 			   	  input |=  0x80;	  	 // turn on preset D
	lds R24,_input
	ori R24,128
	sts _input,R24
	.dbline 1109
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 1110
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 1111
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1112
; 				  preset_selector = RIGHT;
	ldi R24,1
	sts _preset_selector,R24
	.dbline 1113
; 			   	  }
	xjmp L329
L328:
	.dbline 1114
; 			   else if (((input & 0x80) != 0) && (preset_selector == RIGHT)){
	lds R2,_input
	sbrs R2,7
	rjmp L330
X235:
	lds R24,_preset_selector
	cpi R24,1
	brne L330
X236:
	.dbline 1114
	.dbline 1115
; 			   	  input |=  0x80;	  	 // turn on preset D
	mov R24,R2
	ori R24,128
	sts _input,R24
	.dbline 1116
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 1117
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 1118
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1119
; 			   	  preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 1120
; 			 	  }
	xjmp L331
L330:
	.dbline 1121
; 			   else if (((input & 0x80) != 0) && (preset_selector == LEFT_AND_RIGHT)){
	lds R2,_input
	sbrs R2,7
	rjmp L332
X237:
	lds R24,_preset_selector
	cpi R24,2
	brne L332
X238:
	.dbline 1121
	.dbline 1122
; 			   	  input |=  0x80;	  	 // turn on preset D
	mov R24,R2
	ori R24,128
	sts _input,R24
	.dbline 1123
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 1124
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 1125
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1126
; 			   	  preset_selector = LEFT_PLUS_RIGHT;
	ldi R24,3
	sts _preset_selector,R24
	.dbline 1127
; 			 	  }
	xjmp L333
L332:
	.dbline 1128
; 			   else if (((input & 0x80) != 0) && (preset_selector == LEFT_PLUS_RIGHT)){
	lds R2,_input
	sbrs R2,7
	rjmp L334
X239:
	lds R24,_preset_selector
	cpi R24,3
	brne L334
X240:
	.dbline 1128
	.dbline 1129
; 			   	  input &= ~0x80;		// turn off preset D
	mov R24,R2
	andi R24,127
	sts _input,R24
	.dbline 1130
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1131
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 1132
; 				  preset_selector = LEFT_AND_RIGHT_OFF;
	ldi R24,255
	sts _preset_selector,R24
	.dbline 1133
; 			   	  }
	xjmp L335
L334:
	.dbline 1134
; 			   else{
	.dbline 1135
; 			   	  input |=  0x80;	  	 // turn on preset D
	lds R24,_input
	ori R24,128
	sts _input,R24
	.dbline 1136
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 1137
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 1138
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1139
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 1140
; 			   	  }
L335:
L333:
L331:
L329:
	.dbline 1141
; 		 	}
L326:
	.dbline 1142
; 		 	if ((data1 & 0x04) != 0){ 	// preset C
	sbrs R10,2
	rjmp L336
X241:
	.dbline 1142
	.dbline 1143
;  	   	 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1144
; 		 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1145
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1147
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   if (((input & 0x20) != 0) && (preset_selector == LEFT)){
	lds R2,_input
	sbrs R2,5
	rjmp L338
X242:
	lds R2,_preset_selector
	tst R2
	brne L338
X243:
	.dbline 1147
	.dbline 1148
; 			   	  input |=  0x20;	  	 // turn on preset C
	lds R24,_input
	ori R24,32
	sts _input,R24
	.dbline 1149
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 1150
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 1151
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1152
; 				  preset_selector = RIGHT;
	ldi R24,1
	sts _preset_selector,R24
	.dbline 1153
; 			   	  }
	xjmp L339
L338:
	.dbline 1154
; 			   else if (((input & 0x20) != 0) && (preset_selector == RIGHT)){
	lds R2,_input
	sbrs R2,5
	rjmp L340
X244:
	lds R24,_preset_selector
	cpi R24,1
	brne L340
X245:
	.dbline 1154
	.dbline 1155
; 			   	  input |=  0x20;	  	 // turn on preset C
	mov R24,R2
	ori R24,32
	sts _input,R24
	.dbline 1156
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 1157
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 1158
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1159
; 				  preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 1160
; 			   	  }
	xjmp L341
L340:
	.dbline 1161
; 			   else if (((input & 0x20) != 0) && (preset_selector == LEFT_AND_RIGHT)){
	lds R2,_input
	sbrs R2,5
	rjmp L342
X246:
	lds R24,_preset_selector
	cpi R24,2
	brne L342
X247:
	.dbline 1161
	.dbline 1162
; 			   	  input |=  0x20;	  	 // turn on preset C
	mov R24,R2
	ori R24,32
	sts _input,R24
	.dbline 1163
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 1164
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 1165
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1166
; 				  preset_selector = LEFT_PLUS_RIGHT;
	ldi R24,3
	sts _preset_selector,R24
	.dbline 1167
; 			   	  }
	xjmp L343
L342:
	.dbline 1168
; 			   else if (((input & 0x20) != 0) && (preset_selector == LEFT_PLUS_RIGHT)){
	lds R2,_input
	sbrs R2,5
	rjmp L344
X248:
	lds R24,_preset_selector
	cpi R24,3
	brne L344
X249:
	.dbline 1168
	.dbline 1169
; 			   	  input &= ~0x20;		// turn off preset C
	mov R24,R2
	andi R24,223
	sts _input,R24
	.dbline 1170
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1171
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 1172
; 				  preset_selector = LEFT_AND_RIGHT_OFF;
	ldi R24,255
	sts _preset_selector,R24
	.dbline 1173
; 			   	  }
	xjmp L345
L344:
	.dbline 1174
; 			   else{
	.dbline 1175
; 			   	  input |=  0x20;	  	 // turn on preset C
	lds R24,_input
	ori R24,32
	sts _input,R24
	.dbline 1176
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 1177
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 1178
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1179
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 1180
; 			   	  }
L345:
L343:
L341:
L339:
	.dbline 1181
; 		 	}
L336:
	.dbline 1182
; 		 	if ((data1 & 0x10) != 0){ 	// preset B
	sbrs R10,4
	rjmp L346
X250:
	.dbline 1182
	.dbline 1183
;  	   	 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1184
; 		 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1185
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1187
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   if (((input & 0x08) != 0) && (preset_selector == LEFT)){
	lds R2,_input
	sbrs R2,3
	rjmp L348
X251:
	lds R2,_preset_selector
	tst R2
	brne L348
X252:
	.dbline 1187
	.dbline 1188
; 			   	  input |=  0x08;	  	 // turn on preset B
	lds R24,_input
	ori R24,8
	sts _input,R24
	.dbline 1189
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 1190
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 1191
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1192
; 				  preset_selector = RIGHT;
	ldi R24,1
	sts _preset_selector,R24
	.dbline 1193
; 			   	  }
	xjmp L349
L348:
	.dbline 1194
; 			   else if (((input & 0x08) != 0) && (preset_selector == RIGHT)){
	lds R2,_input
	sbrs R2,3
	rjmp L350
X253:
	lds R24,_preset_selector
	cpi R24,1
	brne L350
X254:
	.dbline 1194
	.dbline 1195
; 			   	  input |=  0x08;	  	 // turn on preset B
	mov R24,R2
	ori R24,8
	sts _input,R24
	.dbline 1196
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 1197
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 1198
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1199
; 				  preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 1200
; 			   	  }
	xjmp L351
L350:
	.dbline 1201
; 			   else if (((input & 0x08) != 0) && (preset_selector == LEFT_AND_RIGHT)){
	lds R2,_input
	sbrs R2,3
	rjmp L352
X255:
	lds R24,_preset_selector
	cpi R24,2
	brne L352
X256:
	.dbline 1201
	.dbline 1202
; 			   	  input |=  0x08;	  	 // turn on preset B
	mov R24,R2
	ori R24,8
	sts _input,R24
	.dbline 1203
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 1204
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 1205
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1206
; 				  preset_selector = LEFT_PLUS_RIGHT;
	ldi R24,3
	sts _preset_selector,R24
	.dbline 1207
; 			   	  }
	xjmp L353
L352:
	.dbline 1208
; 			   else if (((input & 0x08) != 0) && (preset_selector == LEFT_PLUS_RIGHT)){
	lds R2,_input
	sbrs R2,3
	rjmp L354
X257:
	lds R24,_preset_selector
	cpi R24,3
	brne L354
X258:
	.dbline 1208
	.dbline 1209
; 			   	  input &= ~0x08;		// turn off preset B
	mov R24,R2
	andi R24,247
	sts _input,R24
	.dbline 1210
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1211
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 1212
; 				  preset_selector = LEFT_AND_RIGHT_OFF;
	ldi R24,255
	sts _preset_selector,R24
	.dbline 1213
; 			   	  }
	xjmp L355
L354:
	.dbline 1214
; 			   else{
	.dbline 1215
; 			   	  input |=  0x08;	  	 // turn on preset B
	lds R24,_input
	ori R24,8
	sts _input,R24
	.dbline 1216
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 1217
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 1218
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1219
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 1220
; 			   	  }
L355:
L353:
L351:
L349:
	.dbline 1221
; 		 	}
L346:
	.dbline 1222
; 		 	if ((data1 & 0x80) != 0){ 	// preset A
	sbrs R10,7
	rjmp L356
X259:
	.dbline 1222
	.dbline 1223
;  	   	 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1224
; 		 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1225
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1227
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   if (((input & 0x01) != 0) && (preset_selector == LEFT)){
	lds R2,_input
	sbrs R2,0
	rjmp L358
X260:
	lds R2,_preset_selector
	tst R2
	brne L358
X261:
	.dbline 1227
	.dbline 1228
; 			   	  input |=  0x01;	  	 // turn on preset A
	lds R24,_input
	ori R24,1
	sts _input,R24
	.dbline 1229
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 1230
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 1231
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1232
; 				  preset_selector = RIGHT;
	ldi R24,1
	sts _preset_selector,R24
	.dbline 1233
; 			   	  }
	xjmp L359
L358:
	.dbline 1234
; 			   else if (((input & 0x01) != 0) && (preset_selector == RIGHT)){
	lds R2,_input
	sbrs R2,0
	rjmp L360
X262:
	lds R24,_preset_selector
	cpi R24,1
	brne L360
X263:
	.dbline 1234
	.dbline 1235
; 			   	  input |=  0x01;	  	 // turn on preset A
	mov R24,R2
	ori R24,1
	sts _input,R24
	.dbline 1236
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 1237
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 1238
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1239
; 				  preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 1240
; 			   	  }
	xjmp L361
L360:
	.dbline 1241
; 			   else if (((input & 0x01) != 0) && (preset_selector == LEFT_AND_RIGHT)){
	lds R2,_input
	sbrs R2,0
	rjmp L362
X264:
	lds R24,_preset_selector
	cpi R24,2
	brne L362
X265:
	.dbline 1241
	.dbline 1242
; 			   	  input |=  0x01;	  	 // turn on preset A
	mov R24,R2
	ori R24,1
	sts _input,R24
	.dbline 1243
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 1244
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 1245
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1246
; 				  preset_selector = LEFT_PLUS_RIGHT;
	ldi R24,3
	sts _preset_selector,R24
	.dbline 1247
; 			   	  }
	xjmp L363
L362:
	.dbline 1248
; 			   else if (((input & 0x01) != 0) && (preset_selector == LEFT_PLUS_RIGHT)){
	lds R2,_input
	sbrs R2,0
	rjmp L364
X266:
	lds R24,_preset_selector
	cpi R24,3
	brne L364
X267:
	.dbline 1248
	.dbline 1249
; 			   	  input &= ~0x01;		// turn off preset A
	mov R24,R2
	andi R24,254
	sts _input,R24
	.dbline 1250
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1251
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 1252
; 				  preset_selector = LEFT_AND_RIGHT_OFF;
	ldi R24,255
	sts _preset_selector,R24
	.dbline 1253
; 			   	  }
	xjmp L365
L364:
	.dbline 1254
; 			   else{
	.dbline 1255
; 			   	  input |=  0x01;	  	 // turn on preset A
	lds R24,_input
	ori R24,1
	sts _input,R24
	.dbline 1256
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 1257
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 1258
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1259
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 1260
; 			   	  }
L365:
L363:
L361:
L359:
	.dbline 1261
; 		    }
L356:
	.dbline 1265
; 		 
; 		 // SOURCE CHANGES
; 		 
; 		 if ((data1 & 0x02) != 0){ 	// input 4
	sbrs R10,1
	rjmp L366
X268:
	.dbline 1265
	.dbline 1267
;  	   	 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 1268
; 		 	screen_display = INFORMATION_SCREEN;	 // display the source screen
	sts _screen_display,R2
	.dbline 1269
; 		 	preset = 0;
	sts _preset,R2
	.dbline 1270
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 1271
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 1272
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1274
; 		 
; 		 	communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 1276
; 		 
; 			if ((input & 0x40) == 0){
	lds R2,_input
	sbrc R2,6
	rjmp L368
X269:
	.dbline 1276
	.dbline 1277
; 			   input |=  0x40;	 // turn on input 4
	mov R24,R2
	ori R24,64
	sts _input,R24
	.dbline 1278
; 			   input &= ~0x16;   // turn off input 1-3
	andi R24,233
	sts _input,R24
	.dbline 1279
; 			   input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 1280
; 			   s_input_number = NO4;
	sts _s_input_number,R24
	.dbline 1281
; 			   }
L368:
	.dbline 1282
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 1283
; 		 }
L366:
	.dbline 1284
; 		 if ((data1 & 0x08) != 0){ 	// input 3
	sbrs R10,3
	rjmp L370
X270:
	.dbline 1284
	.dbline 1286
;  	   	 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 1287
; 		 	screen_display = INFORMATION_SCREEN;	 // display the source screen
	sts _screen_display,R2
	.dbline 1288
; 		 	preset = 0;
	sts _preset,R2
	.dbline 1289
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 1290
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 1291
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1293
; 		 
; 		 	communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 1295
; 		 
; 			if ((input & 0x10) == 0){
	lds R2,_input
	sbrc R2,4
	rjmp L372
X271:
	.dbline 1295
	.dbline 1296
; 			   input |= 0x10;	 // turn on input 3
	mov R24,R2
	ori R24,16
	sts _input,R24
	.dbline 1297
; 			   input &= ~0x46;	 // turn off input 1,2 and 4
	andi R24,185
	sts _input,R24
	.dbline 1298
; 			   input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	.dbline 1299
; 			   s_input_number = NO3;
	sts _s_input_number,R24
	.dbline 1300
; 			   }
L372:
	.dbline 1301
; 		  PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 1302
; 		 }
L370:
	.dbline 1303
;  		 if ((data1 & 0x20) != 0){ 	// input 2
	sbrs R10,5
	rjmp L374
X272:
	.dbline 1303
	.dbline 1305
; 		 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 1306
; 		 	screen_display = INFORMATION_SCREEN;	 // display the source screen
	sts _screen_display,R2
	.dbline 1307
; 		 	preset = 0;
	sts _preset,R2
	.dbline 1308
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 1309
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 1310
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1312
; 		    
; 			communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 1314
; 		 
; 			if ((input & 0x04) == 0){
	lds R2,_input
	sbrc R2,2
	rjmp L376
X273:
	.dbline 1314
	.dbline 1315
; 			   input |= 0x04;	 // turn on input 2
	mov R24,R2
	ori R24,4
	sts _input,R24
	.dbline 1316
; 			   input &= ~0x52;	 // turn off input 1,3 and 4
	andi R24,173
	sts _input,R24
	.dbline 1317
; 			   input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	.dbline 1318
; 			   s_input_number = NO2;
	sts _s_input_number,R24
	.dbline 1319
; 			   }
L376:
	.dbline 1320
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 1321
; 		 }
L374:
	.dbline 1322
;  		 if ((data1 & 0x40) != 0){ 	// input 1
	sbrs R10,6
	rjmp L378
X274:
	.dbline 1322
	.dbline 1324
; 		 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		    screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 1325
; 		 	screen_display = INFORMATION_SCREEN;	 // display the source screen
	sts _screen_display,R2
	.dbline 1326
; 		 	preset = 0;
	sts _preset,R2
	.dbline 1327
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 1328
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 1329
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1331
; 		 
; 		    communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 1333
; 		 
; 			if ((input & 0x02) == 0){
	lds R2,_input
	sbrc R2,1
	rjmp L380
X275:
	.dbline 1333
	.dbline 1334
; 			   input |= 0x02;	 // turn on input 1
	mov R24,R2
	ori R24,2
	sts _input,R24
	.dbline 1335
; 			   input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 1336
; 			   input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	.dbline 1337
; 			   s_input_number = NO1;
	sts _s_input_number,R24
	.dbline 1338
; 			   }
L380:
	.dbline 1339
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 1340
; 		 }
L378:
	.dbline 1341
; 		 SAVE_INPUT_SOURCE_INFORMATION();
	xcall _SAVE_INPUT_SOURCE_INFORMATION
	.dbline 1342
; 	  	 PROCESS_AUDIO_SOURCE(source);
	lds R16,_source
	xcall _PROCESS_AUDIO_SOURCE
	.dbline 1344
; 		 
; 		 break;
	xjmp L288
L382:
	.dbline 1347
; 	
; 	case LEFT_MIX_SCREEN:
; 		 refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1349
; 		 
; 		 communication_mode = LEFT_MIX_SCREEN;
	ldi R24,11
	sts _communication_mode,R24
	.dbline 1351
; 		 
; 		 if (preset_index == PRESETA){
	lds R2,_preset_index
	tst R2
	brne L383
X276:
	.dbline 1351
	.dbline 1352
; 			STORE_MIX_CHANNELS_VALUESA_L(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESA_L
	.dbline 1353
; 			REFRESH_MIX_OUTPUT_LEDSA_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSA_L
	.dbline 1354
; 			command1 = mix_channelsA_Ldata;
	lds R2,_mix_channelsA_Ldata
	sts _command1,R2
	.dbline 1355
; 			}
L383:
	.dbline 1357
; 		 
; 		 if (preset_index == PRESETB){
	lds R24,_preset_index
	cpi R24,1
	brne L385
X277:
	.dbline 1357
	.dbline 1358
; 		 	STORE_MIX_CHANNELS_VALUESB_L(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESB_L
	.dbline 1359
; 			REFRESH_MIX_OUTPUT_LEDSB_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSB_L
	.dbline 1360
; 			command1 = mix_channelsB_Ldata;
	lds R2,_mix_channelsB_Ldata
	sts _command1,R2
	.dbline 1361
; 			}
L385:
	.dbline 1363
; 		 
; 		 if (preset_index == PRESETC){
	lds R24,_preset_index
	cpi R24,2
	brne L387
X278:
	.dbline 1363
	.dbline 1364
; 		 	STORE_MIX_CHANNELS_VALUESC_L(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESC_L
	.dbline 1365
; 			REFRESH_MIX_OUTPUT_LEDSC_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSC_L
	.dbline 1366
; 			command1 = mix_channelsC_Ldata;
	lds R2,_mix_channelsC_Ldata
	sts _command1,R2
	.dbline 1367
; 			}
L387:
	.dbline 1369
; 		 
; 		 if (preset_index == PRESETD){
	lds R24,_preset_index
	cpi R24,3
	brne L389
X279:
	.dbline 1369
	.dbline 1370
; 		 	STORE_MIX_CHANNELS_VALUESD_L(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESD_L
	.dbline 1371
; 			REFRESH_MIX_OUTPUT_LEDSD_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSD_L
	.dbline 1372
; 			command1 = mix_channelsD_Ldata;
	lds R2,_mix_channelsD_Ldata
	sts _command1,R2
	.dbline 1373
; 			}
L389:
	.dbline 1375
; 			
; 		 user_change = YES;		   // do not show the MIX SETUP window
	ldi R24,1
	sts _user_change,R24
	.dbline 1377
; 		 		  
; 		 break;
	xjmp L288
L396:
	.dbline 1400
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
	.dbline 1402
; 		 
; 		 communication_mode = RIGHT_MIX_SCREEN;
	ldi R24,12
	sts _communication_mode,R24
	.dbline 1404
; 		 
; 		 if (preset_index == PRESETA){
	lds R2,_preset_index
	tst R2
	brne L397
X280:
	.dbline 1404
	.dbline 1405
; 			STORE_MIX_CHANNELS_VALUESA_R(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESA_R
	.dbline 1406
; 			REFRESH_MIX_OUTPUT_LEDSA_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSA_R
	.dbline 1407
; 			command2 = mix_channelsA_Rdata;
	lds R2,_mix_channelsA_Rdata
	sts _command2,R2
	.dbline 1408
; 			}
L397:
	.dbline 1409
; 		 if (preset_index == PRESETB){
	lds R24,_preset_index
	cpi R24,1
	brne L399
X281:
	.dbline 1409
	.dbline 1410
; 		    STORE_MIX_CHANNELS_VALUESB_R(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESB_R
	.dbline 1411
; 			REFRESH_MIX_OUTPUT_LEDSB_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSB_R
	.dbline 1412
; 			command2 = mix_channelsB_Rdata;
	lds R2,_mix_channelsB_Rdata
	sts _command2,R2
	.dbline 1413
; 			}
L399:
	.dbline 1414
; 		 if (preset_index == PRESETC){
	lds R24,_preset_index
	cpi R24,2
	brne L401
X282:
	.dbline 1414
	.dbline 1415
; 		 	STORE_MIX_CHANNELS_VALUESC_R(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESC_R
	.dbline 1416
; 			REFRESH_MIX_OUTPUT_LEDSC_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSC_R
	.dbline 1417
; 			command2 = mix_channelsC_Rdata;
	lds R2,_mix_channelsC_Rdata
	sts _command2,R2
	.dbline 1418
; 			}
L401:
	.dbline 1419
; 		 if (preset_index == PRESETD){
	lds R24,_preset_index
	cpi R24,3
	brne L403
X283:
	.dbline 1419
	.dbline 1420
; 		 	STORE_MIX_CHANNELS_VALUESD_R(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESD_R
	.dbline 1421
; 			REFRESH_MIX_OUTPUT_LEDSD_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSD_R
	.dbline 1422
; 			command2 = mix_channelsD_Rdata;
	lds R2,_mix_channelsD_Rdata
	sts _command2,R2
	.dbline 1423
; 			}
L403:
	.dbline 1425
; 			
; 		 user_change = YES;		   // do not show the MIX SETUP window
	ldi R24,1
	sts _user_change,R24
	.dbline 1427
; 		 		  
; 		 break;
	xjmp L288
L287:
	.dbline 1431
; 		 
; 	default:			// different source inputs
;  		 //refresh = YES;	   //you must update the screen to acknowledge the change
; 		 PROCESS_AUDIO_SOURCE(source);
	lds R16,_source
	xcall _PROCESS_AUDIO_SOURCE
	.dbline 1432
; 		 activity_counter = 0;		//reset the counter for supplementary screens
	clr R2
	clr R3
	sts _activity_counter+1,R3
	sts _activity_counter,R2
	.dbline 1434
; 
; 		 communication_monitor_counter = 0;
	sts _communication_monitor_counter+1,R3
	sts _communication_monitor_counter,R2
	.dbline 1436
; 		 		   
; 		 if (mode5_setup != SET1){
	lds R24,_mode5_setup
	cpi R24,1
	brne X478
	xjmp L405
X478:
X284:
	.dbline 1436
	.dbline 1437
; 			if ((data1 & 0x01) != 0){	 // preset D
	sbrs R10,0
	rjmp L407
X285:
	.dbline 1437
	.dbline 1438
; 		 	   screen = PRESET_SCREEN;	 //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1439
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1441
;  	   	 	   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 1443
; 		 
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1444
; 		 	   if ((input & 0x80) == 0){
	lds R2,_input
	sbrc R2,7
	rjmp L409
X286:
	.dbline 1444
	.dbline 1445
; 			   	  input |=  0x80;	  	 // turn on preset D
	mov R24,R2
	ori R24,128
	sts _input,R24
	.dbline 1446
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 1447
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 1448
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1449
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 1450
; 			   	  }
L409:
	.dbline 1451
; 		 	}
L407:
	.dbline 1452
; 		 	if ((data1 & 0x04) != 0){ 	// preset C
	sbrs R10,2
	rjmp L411
X287:
	.dbline 1452
	.dbline 1453
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1454
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1457
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 1459
; 		 			   
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1460
; 		 	   if ((input & 0x20) == 0){
	lds R2,_input
	sbrc R2,5
	rjmp L413
X288:
	.dbline 1460
	.dbline 1461
; 			   	  input |=  0x20;	  	 // turn on preset C
	mov R24,R2
	ori R24,32
	sts _input,R24
	.dbline 1462
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 1463
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 1464
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1465
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 1466
; 			   	  }
L413:
	.dbline 1467
; 		 	}
L411:
	.dbline 1468
; 		 	if ((data1 & 0x10) != 0){ 	// preset B
	sbrs R10,4
	rjmp L415
X289:
	.dbline 1468
	.dbline 1469
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1470
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1473
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 1475
; 		 
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1476
; 		 	   if ((input & 0x08) == 0){
	lds R2,_input
	sbrc R2,3
	rjmp L417
X290:
	.dbline 1476
	.dbline 1477
; 			   	  input |=  0x08;	  	 // turn on preset B
	mov R24,R2
	ori R24,8
	sts _input,R24
	.dbline 1478
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 1479
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 1480
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1481
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 1482
; 			   	  }
L417:
	.dbline 1483
; 		 	}
L415:
	.dbline 1484
; 		 	if ((data1 & 0x80) != 0){ 	// preset A
	sbrs R10,7
	rjmp L419
X291:
	.dbline 1484
	.dbline 1485
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1486
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1489
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 1491
; 		 
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1492
; 		 	   if ((input & 0x01) == 0){
	lds R2,_input
	sbrc R2,0
	rjmp L421
X292:
	.dbline 1492
	.dbline 1493
; 			   	  input |=  0x01;	  	 // turn on preset A
	mov R24,R2
	ori R24,1
	sts _input,R24
	.dbline 1494
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 1495
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 1496
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1497
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 1498
; 			   	  }
L421:
	.dbline 1499
; 		    }
L419:
	.dbline 1500
;  		  }
L405:
	.dbline 1502
; 		  
; 		 if ((data1 & 0x02) != 0){ 	// input 4
	sbrs R10,1
	rjmp L423
X293:
	.dbline 1502
	.dbline 1503
;  	   	 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
	ldi R24,9999
	ldi R25,39
	sts _activity_counter+1,R25
	sts _activity_counter,R24
	.dbline 1506
; 		 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	//screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1507
; 		 	input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 1508
; 			preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 1509
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1511
; 		 	
; 			communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 1513
; 		    
; 			if ((input & 0x40) == 0){
	lds R2,_input
	sbrc R2,6
	rjmp L425
X294:
	.dbline 1513
	.dbline 1514
; 			   input |=  0x40;	 // turn on input 4
	mov R24,R2
	ori R24,64
	sts _input,R24
	.dbline 1515
; 			   input &= ~0x16;   // turn off input 1-3
	andi R24,233
	sts _input,R24
	.dbline 1516
; 			   input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 1517
; 			   s_input_number = NO4;
	sts _s_input_number,R24
	.dbline 1518
; 			   }
L425:
	.dbline 1519
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 1520
; 		 }
L423:
	.dbline 1521
; 		 if ((data1 & 0x08) != 0){ 	// input 3
	sbrs R10,3
	rjmp L427
X295:
	.dbline 1521
	.dbline 1522
;  	   	 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
	ldi R24,9999
	ldi R25,39
	sts _activity_counter+1,R25
	sts _activity_counter,R24
	.dbline 1524
; 		 	
; 			communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 1528
; 						
; 			//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	//screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1529
; 		 	input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 1530
; 			preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 1531
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1532
; 		 	if ((input & 0x10) == 0){
	lds R2,_input
	sbrc R2,4
	rjmp L429
X296:
	.dbline 1532
	.dbline 1533
; 			   input |= 0x10;	 // turn on input 3
	mov R24,R2
	ori R24,16
	sts _input,R24
	.dbline 1534
; 			   input &= ~0x46;	 // turn off input 1,2 and 4
	andi R24,185
	sts _input,R24
	.dbline 1535
; 			   input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	.dbline 1536
; 			   s_input_number = NO3;
	sts _s_input_number,R24
	.dbline 1537
; 			   }
L429:
	.dbline 1538
; 		  PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 1539
; 		 }
L427:
	.dbline 1540
;  		 if ((data1 & 0x20) != 0){ 	// input 2
	sbrs R10,5
	rjmp L431
X297:
	.dbline 1540
	.dbline 1541
; 		 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
	ldi R24,9999
	ldi R25,39
	sts _activity_counter+1,R25
	sts _activity_counter,R24
	.dbline 1543
; 		 	
; 			communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 1547
; 			
; 			//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	//screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1548
; 		 	input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 1549
; 			preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 1550
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1551
; 		 	if ((input & 0x04) == 0){
	lds R2,_input
	sbrc R2,2
	rjmp L433
X298:
	.dbline 1551
	.dbline 1552
; 			   input |= 0x04;	 // turn on input 2
	mov R24,R2
	ori R24,4
	sts _input,R24
	.dbline 1553
; 			   input &= ~0x52;	 // turn off input 1,3 and 4
	andi R24,173
	sts _input,R24
	.dbline 1554
; 			   input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	.dbline 1555
; 			   s_input_number = NO2;
	sts _s_input_number,R24
	.dbline 1556
; 			   }
L433:
	.dbline 1557
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 1558
; 		 }
L431:
	.dbline 1559
;  		 if ((data1 & 0x40) != 0){ 	// input 1
	sbrs R10,6
	rjmp L435
X299:
	.dbline 1559
	.dbline 1560
; 		 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
	ldi R24,9999
	ldi R25,39
	sts _activity_counter+1,R25
	sts _activity_counter,R24
	.dbline 1562
; 		 	
; 			communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 1566
; 			
; 			//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		    //screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1567
; 		 	input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 1568
; 			preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 1569
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1570
; 		    if ((input & 0x02) == 0){
	lds R2,_input
	sbrc R2,1
	rjmp L437
X300:
	.dbline 1570
	.dbline 1571
; 			   input |= 0x02;	 // turn on input 1
	mov R24,R2
	ori R24,2
	sts _input,R24
	.dbline 1572
; 			   input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 1573
; 			   input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	.dbline 1574
; 			   s_input_number = NO1;
	sts _s_input_number,R24
	.dbline 1575
; 			   }
L437:
	.dbline 1576
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 1577
; 		 }
L435:
	.dbline 1578
; 	  SAVE_INPUT_SOURCE_INFORMATION();
	xcall _SAVE_INPUT_SOURCE_INFORMATION
	.dbline 1579
; 	  PROCESS_AUDIO_SOURCE(source);
	lds R16,_source
	xcall _PROCESS_AUDIO_SOURCE
	.dbline 1580
; 	  }
L288:
	.dbline 1581
;  	 PORTA = OUTPUT_LEDS(input, 0xFF);
	ldi R18,255
	lds R16,_input
	xcall _OUTPUT_LEDS
	out 0x2,R16
	.dbline 1582
; 	 input_refresh = NO;
	clr R2
	sts _input_refresh,R2
	.dbline 1583
;  	 }
	.dbline 1584
;    }
	xjmp L283
L282:
	.dbline 1586
;   
;  else if (mode5_setup == SET1){
	lds R24,_mode5_setup
	cpi R24,1
	breq X479
	xjmp L441
X479:
X301:
	.dbline 1586
	.dbline 1587
;   if (input_refresh == YES){
	lds R24,_input_refresh
	cpi R24,1
	breq X480
	xjmp L443
X480:
X302:
	.dbline 1587
	.dbline 1588
;  	switch (screen){
	lds R20,_screen
	clr R21
	cpi R20,11
	ldi R30,0
	cpc R21,R30
	brne X481
	xjmp L514
X481:
X303:
	cpi R20,12
	ldi R30,0
	cpc R21,R30
	brne X482
	xjmp L528
X482:
X304:
	ldi R24,12
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brlt L572
X305:
L571:
	cpi R20,1
	ldi R30,0
	cpc R21,R30
	breq L448
X306:
	cpi R20,3
	ldi R30,0
	cpc R21,R30
	brne X483
	xjmp L481
X483:
X307:
	xjmp L445
L572:
	cpi R20,100
	ldi R30,0
	cpc R21,R30
	brne X484
	xjmp L446
X484:
X308:
	cpi R20,101
	ldi R30,0
	cpc R21,R30
	brne X485
	xjmp L446
X485:
X309:
	cpi R20,102
	ldi R30,0
	cpc R21,R30
	brne X486
	xjmp L446
X486:
X310:
	cpi R20,103
	ldi R30,0
	cpc R21,R30
	brne X487
	xjmp L446
X487:
X311:
	cpi R20,104
	ldi R30,0
	cpc R21,R30
	brne X488
	xjmp L446
X488:
X312:
	xjmp L445
L448:
	.dbline 1591
; 	case SOURCE_SCREEN:			// different source inputs
; 		 //screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 activity_counter = 0;		//reset the counter for supplementary screens
	clr R2
	clr R3
	sts _activity_counter+1,R3
	sts _activity_counter,R2
	.dbline 1593
; 		 
; 		 communication_monitor_counter = 0;
	sts _communication_monitor_counter+1,R3
	sts _communication_monitor_counter,R2
	.dbline 1595
; 		 
;  		 if ((data1 & 0x02) != 0){ 	// input 4
	sbrs R10,1
	rjmp L449
X313:
	.dbline 1595
	.dbline 1596
;  	   	 	preset = 0;
	sts _preset,R2
	.dbline 1597
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 1598
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 1600
; 			
; 			if ((input & 0x40) == 0){
	sbrc R24,6
	rjmp L451
X314:
	.dbline 1600
	.dbline 1601
; 			   input |=  0x40;	 // turn on input 4
	ori R24,64
	sts _input,R24
	.dbline 1602
; 			   input &= ~0x16;   // turn off input 1-3
	andi R24,233
	sts _input,R24
	.dbline 1603
; 			   input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 1604
; 			   s_input_number = NO4;
	sts _s_input_number,R24
	.dbline 1608
; 			   //if ((source == SDI12) || (source == SDI34)){
; 			   //	  s_input_number = NO2;
; 				//  }
;     		}
L451:
	.dbline 1609
; 		 }
L449:
	.dbline 1610
;  		 if ((data1 & 0x08) != 0){ 	// input 3
	sbrs R10,3
	rjmp L453
X315:
	.dbline 1610
	.dbline 1611
;  	   	 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1612
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 1613
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 1615
; 			
; 			if ((input & 0x10) == 0){
	sbrc R24,4
	rjmp L455
X316:
	.dbline 1615
	.dbline 1616
; 			   input |= 0x10;	 // turn on input 3
	ori R24,16
	sts _input,R24
	.dbline 1617
; 			   input &= ~0x46;	 // turn off input 1,2 and 4
	andi R24,185
	sts _input,R24
	.dbline 1618
; 		   	   input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	.dbline 1619
; 			   s_input_number = NO3;
	sts _s_input_number,R24
	.dbline 1623
; 			   //if ((source == SDI12) || (source == SDI34)){
; 			//	  s_input_number = NO1;
; 			//	  }
; 			}
L455:
	.dbline 1624
; 		  }
L453:
	.dbline 1625
;  		 if ((data1 & 0x20) != 0){ 	// input 2
	sbrs R10,5
	rjmp L457
X317:
	.dbline 1625
	.dbline 1626
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1627
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 1628
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 1630
; 			
; 			if ((input & 0x04) == 0){
	sbrc R24,2
	rjmp L459
X318:
	.dbline 1630
	.dbline 1631
; 			   input |= 0x04;	 // turn on input 2
	ori R24,4
	sts _input,R24
	.dbline 1632
; 			   input &= ~0x52;	 // turn off input 1,3 and 4
	andi R24,173
	sts _input,R24
	.dbline 1633
; 			   input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	.dbline 1634
; 			   s_input_number = NO2;
	sts _s_input_number,R24
	.dbline 1635
; 			}
L459:
	.dbline 1636
; 		 }
L457:
	.dbline 1637
;  		 if ((data1 & 0x40) != 0){ 	// input 1
	sbrs R10,6
	rjmp L461
X319:
	.dbline 1637
	.dbline 1638
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1639
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 1640
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 1642
; 			
; 			if ((input & 0x02) == 0){
	sbrc R24,1
	rjmp L463
X320:
	.dbline 1642
	.dbline 1643
; 			   input |= 0x02;	 // turn on input 1
	ori R24,2
	sts _input,R24
	.dbline 1644
; 			   input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 1645
; 			   input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	.dbline 1646
; 			   s_input_number = NO1;
	sts _s_input_number,R24
	.dbline 1647
; 			}
L463:
	.dbline 1648
; 		 }
L461:
	.dbline 1654
;  		 
; 		 // PRESET CHANGES
; 		 
; 		 //if (format > PCM){
; 		    
; 			if ((data1 & 0x01) != 0){	 // preset D
	sbrs R10,0
	rjmp L465
X321:
	.dbline 1654
	.dbline 1655
; 		 	   screen = PRESET_SCREEN;	 //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1656
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1659
;  	   	 	   //information_refresh = YES; // send preset information
; 			   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 1661
; 		 
; 		 	   if ((input & 0x80) == 0){
	lds R2,_input
	sbrc R2,7
	rjmp L467
X322:
	.dbline 1661
	.dbline 1662
; 			   	  input |=  0x80;	  	 // turn on preset D
	mov R24,R2
	ori R24,128
	sts _input,R24
	.dbline 1663
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 1664
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 1665
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1666
; 				  preset_index = PRESETD;
	ldi R24,3
	sts _preset_index,R24
	.dbline 1667
; 			   	  }
	xjmp L468
L467:
	.dbline 1668
; 			   else{
	.dbline 1669
; 			   	  input &= ~0x80;		// turn off preset D
	lds R24,_input
	andi R24,127
	sts _input,R24
	.dbline 1670
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1671
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 1672
; 			   	  preset_index = PRESETD;
	ldi R24,3
	sts _preset_index,R24
	.dbline 1673
; 			   	  }
L468:
	.dbline 1674
; 		 	}
L465:
	.dbline 1675
; 		 	if ((data1 & 0x04) != 0){ 	// preset C
	sbrs R10,2
	rjmp L469
X323:
	.dbline 1675
	.dbline 1676
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1677
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1680
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 1682
; 		 
; 			   if ((input & 0x20) == 0){
	lds R2,_input
	sbrc R2,5
	rjmp L471
X324:
	.dbline 1682
	.dbline 1683
; 			   	  input |=  0x20;	  	 // turn on preset C
	mov R24,R2
	ori R24,32
	sts _input,R24
	.dbline 1684
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 1685
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 1686
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1687
; 			   	  preset_index = PRESETC;
	ldi R24,2
	sts _preset_index,R24
	.dbline 1688
; 			   	  }
	xjmp L472
L471:
	.dbline 1689
; 			   else{
	.dbline 1690
; 			   	  input &= ~0x20;		// turn off preset C
	lds R24,_input
	andi R24,223
	sts _input,R24
	.dbline 1691
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1692
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 1693
; 			   	  preset_index = PRESETC;
	ldi R24,2
	sts _preset_index,R24
	.dbline 1694
; 			   	  }
L472:
	.dbline 1695
; 		 	}
L469:
	.dbline 1696
; 		 	if ((data1 & 0x10) != 0){ 	// preset B
	sbrs R10,4
	rjmp L473
X325:
	.dbline 1696
	.dbline 1697
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1698
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1701
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 1703
; 		 
; 			   if ((input & 0x08) == 0){
	lds R2,_input
	sbrc R2,3
	rjmp L475
X326:
	.dbline 1703
	.dbline 1704
; 			   	  input |=  0x08;	  	 // turn on preset B
	mov R24,R2
	ori R24,8
	sts _input,R24
	.dbline 1705
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 1706
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 1707
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1708
; 			   	  preset_index = PRESETB;
	ldi R24,1
	sts _preset_index,R24
	.dbline 1709
; 			   	  }
	xjmp L476
L475:
	.dbline 1710
; 			   else{
	.dbline 1711
; 			   	  input &= ~0x08;		// turn off preset B
	lds R24,_input
	andi R24,247
	sts _input,R24
	.dbline 1712
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1713
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 1714
; 			   	  preset_index = PRESETB;
	ldi R24,1
	sts _preset_index,R24
	.dbline 1715
; 			   	  }
L476:
	.dbline 1716
; 		 	}
L473:
	.dbline 1717
; 		 	if ((data1 & 0x80) != 0){ 	// preset A
	sbrs R10,7
	rjmp L477
X327:
	.dbline 1717
	.dbline 1718
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1719
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1722
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 1724
; 		 
; 			   if ((input & 0x01) == 0){
	lds R2,_input
	sbrc R2,0
	rjmp L479
X328:
	.dbline 1724
	.dbline 1725
; 			   	  input |=  0x01;	  	 // turn on preset A
	mov R24,R2
	ori R24,1
	sts _input,R24
	.dbline 1726
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 1727
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 1728
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1729
; 			   	  preset_index = PRESETA;
	clr R2
	sts _preset_index,R2
	.dbline 1730
; 			   	  }
	xjmp L480
L479:
	.dbline 1731
; 			   else{
	.dbline 1732
; 			   	  input &= ~0x01;		// turn off preset A
	lds R24,_input
	andi R24,254
	sts _input,R24
	.dbline 1733
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1734
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 1735
; 			   	  preset_index = PRESETA;
	sts _preset_index,R2
	.dbline 1736
; 			   	  }
L480:
	.dbline 1737
; 		    }
L477:
	.dbline 1739
; 			
; 		 SAVE_INPUT_SOURCE_INFORMATION();
	xcall _SAVE_INPUT_SOURCE_INFORMATION
	.dbline 1740
; 		 break;
	xjmp L446
L481:
	.dbline 1743
; 			 
; 	case PRESET_SCREEN:			// different mix inputs
; 		 activity_counter = 0;
	clr R2
	clr R3
	sts _activity_counter+1,R3
	sts _activity_counter,R2
	.dbline 1744
; 		 screen_display = PRESET_SCREEN;	 // display the source screen
	ldi R24,3
	sts _screen_display,R24
	.dbline 1748
;  		 //refresh = YES;	   //you must update the screen to acknowledge the change
; 		 //information_refresh = YES; // send preset information
; 		 
; 		 communication_monitor_counter = 0;
	sts _communication_monitor_counter+1,R3
	sts _communication_monitor_counter,R2
	.dbline 1749
; 		 communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 1751
; 		 
;  		 if ((data1 & 0x01) != 0){	// preset D
	sbrs R10,0
	rjmp L482
X329:
	.dbline 1751
	.dbline 1752
;  	   	 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1753
; 		    if ((input & 0x80) == 0){
	lds R2,_input
	sbrc R2,7
	rjmp L484
X330:
	.dbline 1753
	.dbline 1754
; 			   input |=  0x80;	  	 // turn on preset D
	mov R24,R2
	ori R24,128
	sts _input,R24
	.dbline 1755
; 			   input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 1756
; 			   preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 1757
; 			   preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1758
; 			   preset_index = PRESETD;
	ldi R24,3
	sts _preset_index,R24
	.dbline 1759
; 			   }
	xjmp L485
L484:
	.dbline 1760
; 			else{
	.dbline 1761
; 			   input &= ~0x80;		// turn off preset D
	lds R24,_input
	andi R24,127
	sts _input,R24
	.dbline 1762
; 			   preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1763
; 			   preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 1764
; 			   preset_index = PRESETD;
	ldi R24,3
	sts _preset_index,R24
	.dbline 1765
; 			   }
L485:
	.dbline 1766
; 		 }
L482:
	.dbline 1767
;  		 if ((data1 & 0x04) != 0){ 	// preset C
	sbrs R10,2
	rjmp L486
X331:
	.dbline 1767
	.dbline 1768
;  	   	 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1769
; 		    if ((input & 0x20) == 0){
	lds R2,_input
	sbrc R2,5
	rjmp L488
X332:
	.dbline 1769
	.dbline 1770
; 			   input |=  0x20;	  	 // turn on preset C
	mov R24,R2
	ori R24,32
	sts _input,R24
	.dbline 1771
; 			   input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 1772
; 			   preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 1773
; 			   preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1774
; 			   preset_index = PRESETC;
	ldi R24,2
	sts _preset_index,R24
	.dbline 1775
; 			   }
	xjmp L489
L488:
	.dbline 1776
; 			else{
	.dbline 1777
; 			   input &= ~0x20;		// turn off preset C
	lds R24,_input
	andi R24,223
	sts _input,R24
	.dbline 1778
; 			   preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1779
; 			   preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 1780
; 			   preset_index = PRESETC;
	ldi R24,2
	sts _preset_index,R24
	.dbline 1781
; 			   }
L489:
	.dbline 1782
; 		 }
L486:
	.dbline 1783
;  		 if ((data1 & 0x10) != 0){ 	// preset B
	sbrs R10,4
	rjmp L490
X333:
	.dbline 1783
	.dbline 1784
;  	   	 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1785
; 		    if ((input & 0x08) == 0){
	lds R2,_input
	sbrc R2,3
	rjmp L492
X334:
	.dbline 1785
	.dbline 1786
; 			   input |=  0x08;	  	 // turn on preset B
	mov R24,R2
	ori R24,8
	sts _input,R24
	.dbline 1787
; 			   input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 1788
; 			   preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 1789
; 			   preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1790
; 			   preset_index = PRESETB;
	ldi R24,1
	sts _preset_index,R24
	.dbline 1791
; 			   }
	xjmp L493
L492:
	.dbline 1792
; 			else{
	.dbline 1793
; 			   input &= ~0x08; 		// turn off preset B
	lds R24,_input
	andi R24,247
	sts _input,R24
	.dbline 1794
; 			   preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1795
; 			   preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 1796
; 			   preset_index = PRESETB;
	ldi R24,1
	sts _preset_index,R24
	.dbline 1797
; 			   }
L493:
	.dbline 1798
; 		 }
L490:
	.dbline 1799
;  		 if ((data1 & 0x80) != 0){ 	// preset A
	sbrs R10,7
	rjmp L494
X335:
	.dbline 1799
	.dbline 1800
;  	   	 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1801
; 		    if ((input & 0x01) == 0){
	lds R2,_input
	sbrc R2,0
	rjmp L496
X336:
	.dbline 1801
	.dbline 1802
; 			   input |=  0x01;	  	 // turn on preset A
	mov R24,R2
	ori R24,1
	sts _input,R24
	.dbline 1803
; 			   input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 1804
; 			   preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 1805
; 			   preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1806
; 			   preset_index = PRESETA;
	clr R2
	sts _preset_index,R2
	.dbline 1807
; 			   }
	xjmp L497
L496:
	.dbline 1808
; 			else{
	.dbline 1809
; 			   input &= ~0x01;		// turn off preset A
	lds R24,_input
	andi R24,254
	sts _input,R24
	.dbline 1810
; 			   preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1811
; 			   preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 1812
; 			   preset_index = PRESETA;
	sts _preset_index,R2
	.dbline 1813
; 			   }
L497:
	.dbline 1814
; 		 }
L494:
	.dbline 1818
; 		 
; 		 // SOURCE CHANGES
; 		 
; 		 if ((data1 & 0x02) != 0){ 	// input 4
	sbrs R10,1
	rjmp L498
X337:
	.dbline 1818
	.dbline 1820
;  	   	 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 1822
; 		 	//screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1824
; 		    
; 			communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 1826
; 		 
; 			if ((input & 0x40) == 0){
	lds R2,_input
	sbrc R2,6
	rjmp L500
X338:
	.dbline 1826
	.dbline 1827
; 			   input |=  0x40;	 // turn on input 4
	mov R24,R2
	ori R24,64
	sts _input,R24
	.dbline 1828
; 			   input &= ~0x16;   // turn off input 1-3
	andi R24,233
	sts _input,R24
	.dbline 1829
; 		   	   input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 1830
; 			   s_input_number = NO4;
	sts _s_input_number,R24
	.dbline 1834
; 			   //if ((source == SDI12) || (source == SDI34)){
; 			//	  s_input_number = NO2;
; 				//  }
; 			   }
L500:
	.dbline 1835
; 		 }
L498:
	.dbline 1836
; 		 if ((data1 & 0x08) != 0){ 	// input 3
	sbrs R10,3
	rjmp L502
X339:
	.dbline 1836
	.dbline 1838
;  	   	 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 1840
; 		 	
; 			communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 1843
; 		 
; 			//screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1844
; 		    if ((input & 0x10) == 0){
	lds R2,_input
	sbrc R2,4
	rjmp L504
X340:
	.dbline 1844
	.dbline 1845
; 			   input |= 0x10;	 // turn on input 3
	mov R24,R2
	ori R24,16
	sts _input,R24
	.dbline 1846
; 			   input &= ~0x46;	 // turn off input 1,2 and 4
	andi R24,185
	sts _input,R24
	.dbline 1847
; 		   	   input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	.dbline 1848
; 			   s_input_number = NO3;
	sts _s_input_number,R24
	.dbline 1852
; 			   //if ((source == SDI12) || (source == SDI34)){
; 				//  s_input_number = NO1;
; 				 // }
; 			   }
L504:
	.dbline 1853
; 		  }
L502:
	.dbline 1854
;  		 if ((data1 & 0x20) != 0){ 	// input 2
	sbrs R10,5
	rjmp L506
X341:
	.dbline 1854
	.dbline 1856
; 		 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 1858
; 		 	
; 			communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 1861
; 		 
; 			//screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1862
; 		    if ((input & 0x04) == 0){
	lds R2,_input
	sbrc R2,2
	rjmp L508
X342:
	.dbline 1862
	.dbline 1863
; 			   input |= 0x04;	 // turn on input 2
	mov R24,R2
	ori R24,4
	sts _input,R24
	.dbline 1864
; 			   input &= ~0x52;	 // turn off input 1,3 and 4
	andi R24,173
	sts _input,R24
	.dbline 1865
; 			   input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	.dbline 1866
; 			   s_input_number = NO2;
	sts _s_input_number,R24
	.dbline 1867
; 			   }
L508:
	.dbline 1868
; 		 }
L506:
	.dbline 1869
;  		 if ((data1 & 0x40) != 0){ 	// input 1
	sbrs R10,6
	rjmp L510
X343:
	.dbline 1869
	.dbline 1871
; 		 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		    screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 1873
; 		 	
; 			communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 1876
; 		 
; 			//screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1877
; 		    if ((input & 0x02) == 0){
	lds R2,_input
	sbrc R2,1
	rjmp L512
X344:
	.dbline 1877
	.dbline 1878
; 			   input |= 0x02;	 // turn on input 1
	mov R24,R2
	ori R24,2
	sts _input,R24
	.dbline 1879
; 			   input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 1880
; 			   input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	.dbline 1881
; 			   s_input_number = NO1;
	sts _s_input_number,R24
	.dbline 1882
; 			   }
L512:
	.dbline 1883
; 		 }
L510:
	.dbline 1884
; 		 SAVE_INPUT_SOURCE_INFORMATION();
	xcall _SAVE_INPUT_SOURCE_INFORMATION
	.dbline 1885
; 		 break;
	xjmp L446
L514:
	.dbline 1888
; 	
; 	case LEFT_MIX_SCREEN:
; 		 refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1890
; 		 
; 		 communication_mode = LEFT_MIX_SCREEN;
	ldi R24,11
	sts _communication_mode,R24
	.dbline 1892
; 		 
; 		 if (preset_index == PRESETA){
	lds R2,_preset_index
	tst R2
	brne L515
X345:
	.dbline 1892
	.dbline 1893
; 			STORE_MIX_CHANNELS_VALUESA_L(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESA_L
	.dbline 1894
; 			REFRESH_MIX_OUTPUT_LEDSA_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSA_L
	.dbline 1895
; 			command1 = mix_channelsA_Ldata;
	lds R2,_mix_channelsA_Ldata
	sts _command1,R2
	.dbline 1896
; 			}
L515:
	.dbline 1898
; 		 
; 		 if (preset_index == PRESETB){
	lds R24,_preset_index
	cpi R24,1
	brne L517
X346:
	.dbline 1898
	.dbline 1899
; 		 	STORE_MIX_CHANNELS_VALUESB_L(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESB_L
	.dbline 1900
; 			REFRESH_MIX_OUTPUT_LEDSB_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSB_L
	.dbline 1901
; 			command1 = mix_channelsB_Ldata;
	lds R2,_mix_channelsB_Ldata
	sts _command1,R2
	.dbline 1902
; 			}
L517:
	.dbline 1904
; 		 
; 		 if (preset_index == PRESETC){
	lds R24,_preset_index
	cpi R24,2
	brne L519
X347:
	.dbline 1904
	.dbline 1905
; 		 	STORE_MIX_CHANNELS_VALUESC_L(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESC_L
	.dbline 1906
; 			REFRESH_MIX_OUTPUT_LEDSC_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSC_L
	.dbline 1907
; 			command1 = mix_channelsC_Ldata;
	lds R2,_mix_channelsC_Ldata
	sts _command1,R2
	.dbline 1908
; 			}
L519:
	.dbline 1910
; 		 
; 		 if (preset_index == PRESETD){
	lds R24,_preset_index
	cpi R24,3
	brne L521
X348:
	.dbline 1910
	.dbline 1911
; 		 	STORE_MIX_CHANNELS_VALUESD_L(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESD_L
	.dbline 1912
; 			REFRESH_MIX_OUTPUT_LEDSD_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSD_L
	.dbline 1913
; 			command1 = mix_channelsD_Ldata;
	lds R2,_mix_channelsD_Ldata
	sts _command1,R2
	.dbline 1914
; 			}
L521:
	.dbline 1916
; 			
; 		 user_change = YES;		   // do not show the MIX SETUP window
	ldi R24,1
	sts _user_change,R24
	.dbline 1918
; 		 		  
; 		 break;
	xjmp L446
L528:
	.dbline 1941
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
; 	case INPUT_SCREEN:
; 		 // if in INPUT the pushbuttons will do nothing
; 		 break;
; 	
; 	case VERSION_SCREEN:
; 		 // if in VERSION the pushbuttons will do nothing
; 		 break;
; 	
; 	case RIGHT_MIX_SCREEN:
; 		 refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1943
; 		 
; 		 communication_mode = RIGHT_MIX_SCREEN;
	ldi R24,12
	sts _communication_mode,R24
	.dbline 1945
; 		 
; 		 if (preset_index == PRESETA){
	lds R2,_preset_index
	tst R2
	brne L529
X349:
	.dbline 1945
	.dbline 1946
; 			STORE_MIX_CHANNELS_VALUESA_R(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESA_R
	.dbline 1947
; 			REFRESH_MIX_OUTPUT_LEDSA_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSA_R
	.dbline 1948
; 			command2 = mix_channelsA_Rdata;
	lds R2,_mix_channelsA_Rdata
	sts _command2,R2
	.dbline 1949
; 			}
L529:
	.dbline 1950
; 		 if (preset_index == PRESETB){
	lds R24,_preset_index
	cpi R24,1
	brne L531
X350:
	.dbline 1950
	.dbline 1951
; 		    STORE_MIX_CHANNELS_VALUESB_R(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESB_R
	.dbline 1952
; 			REFRESH_MIX_OUTPUT_LEDSB_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSB_R
	.dbline 1953
; 			command2 = mix_channelsB_Rdata;
	lds R2,_mix_channelsB_Rdata
	sts _command2,R2
	.dbline 1954
; 			}
L531:
	.dbline 1955
; 		 if (preset_index == PRESETC){
	lds R24,_preset_index
	cpi R24,2
	brne L533
X351:
	.dbline 1955
	.dbline 1956
; 		 	STORE_MIX_CHANNELS_VALUESC_R(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESC_R
	.dbline 1957
; 			REFRESH_MIX_OUTPUT_LEDSC_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSC_R
	.dbline 1958
; 			command2 = mix_channelsC_Rdata;
	lds R2,_mix_channelsC_Rdata
	sts _command2,R2
	.dbline 1959
; 			}
L533:
	.dbline 1960
; 		 if (preset_index == PRESETD){
	lds R24,_preset_index
	cpi R24,3
	brne L535
X352:
	.dbline 1960
	.dbline 1961
; 		 	STORE_MIX_CHANNELS_VALUESD_R(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESD_R
	.dbline 1962
; 			REFRESH_MIX_OUTPUT_LEDSD_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSD_R
	.dbline 1963
; 			command2 = mix_channelsD_Rdata;
	lds R2,_mix_channelsD_Rdata
	sts _command2,R2
	.dbline 1964
; 			}
L535:
	.dbline 1966
; 			
; 		 user_change = YES;		   // do not show the MIX SETUP window
	ldi R24,1
	sts _user_change,R24
	.dbline 1968
; 		 		  
; 		 break;
	xjmp L446
L445:
	.dbline 1972
; 		 
; 	default:			// different source inputs
;  		 //refresh = YES;	   //you must update the screen to acknowledge the change
; 		 PROCESS_AUDIO_SOURCE(source);
	lds R16,_source
	xcall _PROCESS_AUDIO_SOURCE
	.dbline 1973
; 		 activity_counter = 0;		//reset the counter for supplementary screens
	clr R2
	clr R3
	sts _activity_counter+1,R3
	sts _activity_counter,R2
	.dbline 1975
; 		 
; 		 communication_monitor_counter = 0;
	sts _communication_monitor_counter+1,R3
	sts _communication_monitor_counter,R2
	.dbline 1979
; 		 
; 		 //if (format > PCM){
; 		    
; 			if ((data1 & 0x01) != 0){	 // preset D
	sbrs R10,0
	rjmp L537
X353:
	.dbline 1979
	.dbline 1980
; 		 	   screen = PRESET_SCREEN;	 //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1981
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1983
;  	   	 	   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 1985
; 		 
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1986
; 			   information_refresh = YES; // send preset information
	sts _information_refresh,R24
	.dbline 1988
; 		 	   
; 			   if ((input & 0x80) == 0){
	lds R2,_input
	sbrc R2,7
	rjmp L539
X354:
	.dbline 1988
	.dbline 1989
; 			   	  input |=  0x80;	  	 // turn on preset D
	mov R24,R2
	ori R24,128
	sts _input,R24
	.dbline 1990
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 1991
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 1992
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1993
; 			   	  preset_index = PRESETD;
	ldi R24,3
	sts _preset_index,R24
	.dbline 1995
; 				  
; 				  command1 = mix_channelsD_Ldata;
	lds R2,_mix_channelsD_Ldata
	sts _command1,R2
	.dbline 1996
; 				  command2 = mix_channelsD_Rdata;
	lds R2,_mix_channelsD_Rdata
	sts _command2,R2
	.dbline 1997
; 				  }
	xjmp L540
L539:
	.dbline 1998
; 			   else{
	.dbline 1999
; 			   	  input &= ~0x80;		// turn off preset D
	lds R24,_input
	andi R24,127
	sts _input,R24
	.dbline 2000
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2001
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 2002
; 			   	  screen = PRESET_SCREEN;	 //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2003
; 		 	   	  screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2005
; 				  
; 				  communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 2007
; 		 
; 				  }
L540:
	.dbline 2008
; 		 	}
L537:
	.dbline 2009
; 		 	if ((data1 & 0x04) != 0){ 	// preset C
	sbrs R10,2
	rjmp L541
X355:
	.dbline 2009
	.dbline 2010
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2011
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2012
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2013
; 		   	   information_refresh = YES; // send preset information
	sts _information_refresh,R24
	.dbline 2015
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	ldi R24,3
	sts _communication_mode,R24
	.dbline 2016
; 		 	   communication_refresh = YES;
	ldi R24,1
	sts _communication_refresh,R24
	.dbline 2018
; 			   
; 			   if ((input & 0x20) == 0){
	lds R2,_input
	sbrc R2,5
	rjmp L543
X356:
	.dbline 2018
	.dbline 2019
; 			   	  input |=  0x20;	  	 // turn on preset C
	mov R24,R2
	ori R24,32
	sts _input,R24
	.dbline 2020
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 2021
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 2022
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2023
; 			   	  preset_index = PRESETC;
	ldi R24,2
	sts _preset_index,R24
	.dbline 2025
; 				  
; 				  command1 = mix_channelsC_Ldata;
	lds R2,_mix_channelsC_Ldata
	sts _command1,R2
	.dbline 2026
; 				  command2 = mix_channelsC_Rdata;
	lds R2,_mix_channelsC_Rdata
	sts _command2,R2
	.dbline 2027
; 				  }
	xjmp L544
L543:
	.dbline 2028
; 			   else{
	.dbline 2029
; 			   	  input &= ~0x20;		// turn off preset C
	lds R24,_input
	andi R24,223
	sts _input,R24
	.dbline 2030
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2031
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 2032
; 			   	  screen = PRESET_SCREEN;	 //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2033
; 		 	   	  screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2035
; 				  
; 				  communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 2037
; 		 	   
; 				  }
L544:
	.dbline 2038
; 		 	}
L541:
	.dbline 2039
; 		 	if ((data1 & 0x10) != 0){ 	// preset B
	sbrs R10,4
	rjmp L545
X357:
	.dbline 2039
	.dbline 2040
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2041
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2042
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2043
; 		 	   information_refresh = YES; // send preset information
	sts _information_refresh,R24
	.dbline 2045
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	ldi R24,3
	sts _communication_mode,R24
	.dbline 2046
; 		 	   communication_refresh = YES;
	ldi R24,1
	sts _communication_refresh,R24
	.dbline 2048
; 			   
; 			   if ((input & 0x08) == 0){
	lds R2,_input
	sbrc R2,3
	rjmp L547
X358:
	.dbline 2048
	.dbline 2049
; 			   	  input |=  0x08;	  	 // turn on preset B
	mov R24,R2
	ori R24,8
	sts _input,R24
	.dbline 2050
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 2051
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 2052
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2053
; 			   	  preset_index = PRESETB;
	ldi R24,1
	sts _preset_index,R24
	.dbline 2055
; 				  
; 				  command1 = mix_channelsB_Ldata;
	lds R2,_mix_channelsB_Ldata
	sts _command1,R2
	.dbline 2056
; 				  command2 = mix_channelsB_Rdata;
	lds R2,_mix_channelsB_Rdata
	sts _command2,R2
	.dbline 2057
; 				  }
	xjmp L548
L547:
	.dbline 2058
; 			   else{
	.dbline 2059
; 			   	  input &= ~0x08;		// turn off preset B
	lds R24,_input
	andi R24,247
	sts _input,R24
	.dbline 2060
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2061
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 2062
; 			   	  screen = PRESET_SCREEN;	 //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2063
; 		 	   	  screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2065
; 				  
; 				  communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 2067
; 		 	   
; 				  }
L548:
	.dbline 2068
; 		 	}
L545:
	.dbline 2069
; 		 	if ((data1 & 0x80) != 0){ 	// preset A
	sbrs R10,7
	rjmp L549
X359:
	.dbline 2069
	.dbline 2070
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2071
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2072
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2073
; 		 	   information_refresh = YES; // send preset information
	sts _information_refresh,R24
	.dbline 2075
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	ldi R24,3
	sts _communication_mode,R24
	.dbline 2076
; 		 	   communication_refresh = YES;
	ldi R24,1
	sts _communication_refresh,R24
	.dbline 2078
; 			   
; 			   if ((input & 0x01) == 0){
	lds R2,_input
	sbrc R2,0
	rjmp L551
X360:
	.dbline 2078
	.dbline 2079
; 			   	  input |=  0x01;	  	 // turn on preset A
	mov R24,R2
	ori R24,1
	sts _input,R24
	.dbline 2080
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 2081
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 2082
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2083
; 			   	  preset_index = PRESETA;
	clr R2
	sts _preset_index,R2
	.dbline 2085
; 				  
; 				  command1 = mix_channelsA_Ldata;
	lds R2,_mix_channelsA_Ldata
	sts _command1,R2
	.dbline 2086
; 				  command2 = mix_channelsA_Rdata;
	lds R2,_mix_channelsA_Rdata
	sts _command2,R2
	.dbline 2087
; 				  }
	xjmp L552
L551:
	.dbline 2088
; 			   else{
	.dbline 2089
; 			   	  input &= ~0x01;		// turn off preset A
	lds R24,_input
	andi R24,254
	sts _input,R24
	.dbline 2090
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2091
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 2092
; 			   	  screen = PRESET_SCREEN;	 //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2093
; 		 	   	  screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2095
; 				  
; 				  communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 2097
; 		 	   
; 				  }
L552:
	.dbline 2098
; 		    }
L549:
	.dbline 2100
;  		 
; 		 if ((data1 & 0x02) != 0){ 	// input 4
	sbrs R10,1
	rjmp L553
X361:
	.dbline 2100
	.dbline 2101
;  	   	 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
	ldi R24,9999
	ldi R25,39
	sts _activity_counter+1,R25
	sts _activity_counter,R24
	.dbline 2102
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2103
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2104
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2105
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2107
; 		 
; 		 	communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 2109
; 			   
; 			if ((input & 0x40) == 0){
	lds R2,_input
	sbrc R2,6
	rjmp L555
X362:
	.dbline 2109
	.dbline 2110
; 			   input |=  0x40;	 // turn on input 4
	mov R24,R2
	ori R24,64
	sts _input,R24
	.dbline 2111
; 			   input &= ~0x16;   // turn off input 1-3
	andi R24,233
	sts _input,R24
	.dbline 2112
; 		   	   input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 2113
; 			   s_input_number = NO4;			   
	sts _s_input_number,R24
	.dbline 2117
; 			   //if ((source == SDI12) || (source == SDI34)){
; 				//  s_input_number = NO2;
; 				 // }
; 			   }
L555:
	.dbline 2118
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 2119
; 		 }
L553:
	.dbline 2120
; 		 if ((data1 & 0x08) != 0){ 	// input 3
	sbrs R10,3
	rjmp L557
X363:
	.dbline 2120
	.dbline 2121
;  	   	 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
	ldi R24,9999
	ldi R25,39
	sts _activity_counter+1,R25
	sts _activity_counter,R24
	.dbline 2123
; 		 	
; 			communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 2125
; 			
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2126
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2127
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2128
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2130
; 		 
; 			if ((input & 0x10) == 0){
	lds R2,_input
	sbrc R2,4
	rjmp L559
X364:
	.dbline 2130
	.dbline 2131
; 			   input |= 0x10;	 // turn on input 3
	mov R24,R2
	ori R24,16
	sts _input,R24
	.dbline 2132
; 			   input &= ~0x46;	 // turn off input 1,2 and 4
	andi R24,185
	sts _input,R24
	.dbline 2133
; 		   	   input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	.dbline 2134
; 			   s_input_number = NO3;
	sts _s_input_number,R24
	.dbline 2138
; 			   //if ((source == SDI12) || (source == SDI34)){
; 			//	  s_input_number = NO1;
; 			//	  }
; 			   }
L559:
	.dbline 2139
; 		  PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 2140
; 		 }
L557:
	.dbline 2141
;  		 if ((data1 & 0x20) != 0){ 	// input 2
	sbrs R10,5
	rjmp L561
X365:
	.dbline 2141
	.dbline 2142
; 		 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
	ldi R24,9999
	ldi R25,39
	sts _activity_counter+1,R25
	sts _activity_counter,R24
	.dbline 2144
; 		 	
; 			communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 2146
; 			
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2147
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2148
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2149
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2151
; 		 
; 			if ((input & 0x04) == 0){
	lds R2,_input
	sbrc R2,2
	rjmp L563
X366:
	.dbline 2151
	.dbline 2152
; 			   input |= 0x04;	 // turn on input 2
	mov R24,R2
	ori R24,4
	sts _input,R24
	.dbline 2153
; 			   input &= ~0x52;	 // turn off input 1,3 and 4
	andi R24,173
	sts _input,R24
	.dbline 2154
; 			   input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	.dbline 2155
; 			   s_input_number = NO2;
	sts _s_input_number,R24
	.dbline 2156
; 			   }
L563:
	.dbline 2157
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 2158
; 		 }
L561:
	.dbline 2159
;  		 if ((data1 & 0x40) != 0){ 	// input 1
	sbrs R10,6
	rjmp L565
X367:
	.dbline 2159
	.dbline 2160
; 		 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
	ldi R24,9999
	ldi R25,39
	sts _activity_counter+1,R25
	sts _activity_counter,R24
	.dbline 2162
; 		 	
; 			communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 2164
; 			
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2165
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2166
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2167
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2169
; 		 
; 			if ((input & 0x02) == 0){
	lds R2,_input
	sbrc R2,1
	rjmp L567
X368:
	.dbline 2169
	.dbline 2170
; 			   input |= 0x02;	 // turn on input 1
	mov R24,R2
	ori R24,2
	sts _input,R24
	.dbline 2171
; 			   input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 2172
; 			   input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	.dbline 2173
; 			   s_input_number = NO1;
	sts _s_input_number,R24
	.dbline 2174
; 			   }
L567:
	.dbline 2175
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 2176
; 		 }
L565:
	.dbline 2177
; 	  if ((screen != LEFT_MIX_SCREEN) && (screen != RIGHT_MIX_SCREEN))
	lds R20,_screen
	cpi R20,11
	breq L569
X369:
	cpi R20,12
	breq L569
X370:
	.dbline 2178
; 		SAVE_INPUT_SOURCE_INFORMATION();
	xcall _SAVE_INPUT_SOURCE_INFORMATION
L569:
	.dbline 2179
; 	  }
L446:
	.dbline 2180
;      PORTA = OUTPUT_LEDS(input, 0xFF);
	ldi R18,255
	lds R16,_input
	xcall _OUTPUT_LEDS
	mov R12,R16
	out 0x2,R16
	.dbline 2181
;      input_refresh = NO;
	clr R2
	sts _input_refresh,R2
	.dbline 2182
;      }
L443:
	.dbline 2183
;    }
L441:
L283:
	.dbline 2185
;  
;  if (mode5_setup == SET3){
	lds R24,_mode5_setup
	cpi R24,3
	breq X489
	xjmp L573
X489:
X371:
	.dbline 2185
	.dbline 2186
;  	 	if (input_refresh == YES){
	lds R24,_input_refresh
	cpi R24,1
	breq X490
	xjmp L575
X490:
X372:
	.dbline 2186
	.dbline 2187
;  	   switch (screen){
	lds R20,_screen
	clr R21
	cpi R20,11
	ldi R30,0
	cpc R21,R30
	brne X491
	xjmp L670
X491:
X373:
	cpi R20,12
	ldi R30,0
	cpc R21,R30
	brne X492
	xjmp L684
X492:
X374:
	ldi R24,12
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brlt L726
X375:
L725:
	cpi R20,1
	ldi R30,0
	cpc R21,R30
	breq L580
X376:
	cpi R20,3
	ldi R30,0
	cpc R21,R30
	brne X493
	xjmp L613
X493:
X377:
	xjmp L577
L726:
	cpi R20,100
	ldi R30,0
	cpc R21,R30
	brne X494
	xjmp L578
X494:
X378:
	cpi R20,101
	ldi R30,0
	cpc R21,R30
	brne X495
	xjmp L578
X495:
X379:
	cpi R20,102
	ldi R30,0
	cpc R21,R30
	brne X496
	xjmp L578
X496:
X380:
	cpi R20,103
	ldi R30,0
	cpc R21,R30
	brne X497
	xjmp L578
X497:
X381:
	cpi R20,104
	ldi R30,0
	cpc R21,R30
	brne X498
	xjmp L578
X498:
X382:
	xjmp L577
L580:
	.dbline 2189
; 	   case SOURCE_SCREEN:			// different source inputs
; 		 activity_counter = 0;		//reset the counter for supplementary screens
	clr R2
	clr R3
	sts _activity_counter+1,R3
	sts _activity_counter,R2
	.dbline 2191
; 		 
; 		 communication_mode = SOURCE_SCREEN;
	ldi R24,1
	sts _communication_mode,R24
	.dbline 2193
; 		 
;  		 if ((data1 & 0x02) != 0){ 	// input 4
	sbrs R10,1
	rjmp L581
X383:
	.dbline 2193
	.dbline 2194
;  	   	 	refresh = YES;	   //you must update the screen to acknowledge the change
	sts _refresh,R24
	.dbline 2196
; 		 
; 			preset = 0;
	sts _preset,R2
	.dbline 2197
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2198
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2200
; 			
; 			if ((input & 0x40) == 0){
	sbrc R24,6
	rjmp L583
X384:
	.dbline 2200
	.dbline 2201
; 			   input |=  0x40;	 // turn on input 4
	ori R24,64
	sts _input,R24
	.dbline 2202
; 			   input &= ~0x16;   // turn off input 1-3
	andi R24,233
	sts _input,R24
	.dbline 2203
; 			   input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 2204
; 			}
L583:
	.dbline 2205
; 		 }
L581:
	.dbline 2207
;  		 
; 		 if ((data1 & 0x08) != 0){ 	// input 3
	sbrs R10,3
	rjmp L585
X385:
	.dbline 2207
	.dbline 2208
;  	   	 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2210
; 		 
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2211
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2212
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2214
; 			
; 			if ((input & 0x10) == 0){
	sbrc R24,4
	rjmp L587
X386:
	.dbline 2214
	.dbline 2215
; 			   input |= 0x10;	 // turn on input 3
	ori R24,16
	sts _input,R24
	.dbline 2216
; 			   input &= ~0x46;	 // turn off input 1,2 and 4
	andi R24,185
	sts _input,R24
	.dbline 2217
; 			   input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	.dbline 2218
; 			}
L587:
	.dbline 2219
; 		  }
L585:
	.dbline 2221
;  		 
; 		 if ((data1 & 0x20) != 0){ 	// input 2
	sbrs R10,5
	rjmp L589
X387:
	.dbline 2221
	.dbline 2222
; 		 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2224
; 		 
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2225
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2226
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2228
; 			
; 			if ((input & 0x04) == 0){
	sbrc R24,2
	rjmp L591
X388:
	.dbline 2228
	.dbline 2229
; 			   input |= 0x04;	 // turn on input 2
	ori R24,4
	sts _input,R24
	.dbline 2230
; 			   input &= ~0x52;	 // turn off input 1,3 and 4
	andi R24,173
	sts _input,R24
	.dbline 2231
; 			   input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	.dbline 2232
; 			}
L591:
	.dbline 2233
; 		 }
L589:
	.dbline 2235
;  		 
; 		 if ((data1 & 0x40) != 0){ 	// input 1
	sbrs R10,6
	rjmp L593
X389:
	.dbline 2235
	.dbline 2236
; 		 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2238
; 		 
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2239
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2240
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2242
; 			
; 			if ((input & 0x02) == 0){
	sbrc R24,1
	rjmp L595
X390:
	.dbline 2242
	.dbline 2243
; 			   input |= 0x02;	 // turn on input 1
	ori R24,2
	sts _input,R24
	.dbline 2244
; 			   input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 2245
; 			   input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	.dbline 2246
; 			}
L595:
	.dbline 2247
; 		 }
L593:
	.dbline 2253
;  		 
; 		 // PRESET CHANGES
; 		 
; 		 //if (format > PCM){
; 		    
; 			if ((data1 & 0x01) != 0){	 // preset D
	sbrs R10,0
	rjmp L597
X391:
	.dbline 2253
	.dbline 2254
; 		 	   screen = PRESET_SCREEN;	 //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2255
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2256
;  	   	 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2258
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	ldi R24,3
	sts _communication_mode,R24
	.dbline 2260
; 		 
; 		 	   if ((input & 0x80) == 0){
	lds R2,_input
	sbrc R2,7
	rjmp L599
X392:
	.dbline 2260
	.dbline 2261
; 			   	  input |=  0x80;	  	 // turn on preset D
	mov R24,R2
	ori R24,128
	sts _input,R24
	.dbline 2262
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 2263
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 2264
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2265
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 2266
; 			   	  }
L599:
	.dbline 2267
; 		 	}
L597:
	.dbline 2269
; 		 	
; 			if ((data1 & 0x04) != 0){ 	// preset C
	sbrs R10,2
	rjmp L601
X393:
	.dbline 2269
	.dbline 2270
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2271
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2273
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2275
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	ldi R24,3
	sts _communication_mode,R24
	.dbline 2277
; 		 
; 		 	   if ((input & 0x20) == 0){
	lds R2,_input
	sbrc R2,5
	rjmp L603
X394:
	.dbline 2277
	.dbline 2278
; 			   	  input |=  0x20;	  	 // turn on preset C
	mov R24,R2
	ori R24,32
	sts _input,R24
	.dbline 2279
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 2280
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 2281
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2282
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 2283
; 			   	  }
L603:
	.dbline 2284
; 		 	}
L601:
	.dbline 2286
; 		 	
; 			if ((data1 & 0x10) != 0){ 	// preset B
	sbrs R10,4
	rjmp L605
X395:
	.dbline 2286
	.dbline 2287
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2288
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2290
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2292
; 		 
; 		 	   communication_mode = PRESET_SCREEN;
	ldi R24,3
	sts _communication_mode,R24
	.dbline 2294
; 		 
; 		 	   if ((input & 0x08) == 0){
	lds R2,_input
	sbrc R2,3
	rjmp L607
X396:
	.dbline 2294
	.dbline 2295
; 			   	  input |=  0x08;	  	 // turn on preset B
	mov R24,R2
	ori R24,8
	sts _input,R24
	.dbline 2296
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 2297
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 2298
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2299
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 2300
; 			   	  }
L607:
	.dbline 2301
; 		 	}
L605:
	.dbline 2303
; 		 	
; 			if ((data1 & 0x80) != 0){ 	// preset A
	sbrs R10,7
	rjmp L609
X397:
	.dbline 2303
	.dbline 2304
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2305
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2307
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2309
; 		 
; 		 	   communication_mode = PRESET_SCREEN;
	ldi R24,3
	sts _communication_mode,R24
	.dbline 2311
; 		 
; 		 	   if ((input & 0x01) == 0){
	lds R2,_input
	sbrc R2,0
	rjmp L611
X398:
	.dbline 2311
	.dbline 2312
; 			   	  input |=  0x01;	  	 // turn on preset A
	mov R24,R2
	ori R24,1
	sts _input,R24
	.dbline 2313
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 2314
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 2315
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2316
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 2317
; 			   	  }
L611:
	.dbline 2318
; 		    }
L609:
	.dbline 2320
; 			
; 		 SAVE_INPUT_SOURCE_INFORMATION();
	xcall _SAVE_INPUT_SOURCE_INFORMATION
	.dbline 2321
; 		 PROCESS_AUDIO_SOURCE(source);
	lds R16,_source
	xcall _PROCESS_AUDIO_SOURCE
	.dbline 2323
; 		 
; 		 break;
	xjmp L578
L613:
	.dbline 2326
; 		 
; 	case PRESET_SCREEN:			// different mix inputs
; 		 activity_counter = 0;
	clr R2
	clr R3
	sts _activity_counter+1,R3
	sts _activity_counter,R2
	.dbline 2327
; 		 screen_display = PRESET_SCREEN;	 // display the source screen
	ldi R24,3
	sts _screen_display,R24
	.dbline 2330
;  		 //information_refresh = YES; // send preset information
; 		 
; 		 communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 2331
; 		 communication_monitor_counter = 0;
	sts _communication_monitor_counter+1,R3
	sts _communication_monitor_counter,R2
	.dbline 2333
; 		 
;  		 if ((data1 & 0x01) != 0){	 // preset D
	sbrs R10,0
	rjmp L614
X399:
	.dbline 2333
	.dbline 2334
; 		 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2335
; 		 	   screen = PRESET_SCREEN;	 //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2336
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2337
;  	   	 	   if (((input & 0x80) != 0) && (preset_selector == LEFT)){
	lds R2,_input
	sbrs R2,7
	rjmp L616
X400:
	lds R2,_preset_selector
	tst R2
	brne L616
X401:
	.dbline 2337
	.dbline 2338
; 			   	  input |=  0x80;	  	 // turn on preset D
	lds R24,_input
	ori R24,128
	sts _input,R24
	.dbline 2339
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 2340
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 2341
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2342
; 				  preset_selector = RIGHT;
	ldi R24,1
	sts _preset_selector,R24
	.dbline 2343
; 			   	  }
	xjmp L617
L616:
	.dbline 2344
; 			   else if (((input & 0x80) != 0) && (preset_selector == RIGHT)){
	lds R2,_input
	sbrs R2,7
	rjmp L618
X402:
	lds R24,_preset_selector
	cpi R24,1
	brne L618
X403:
	.dbline 2344
	.dbline 2345
; 			   	  input |=  0x80;	  	 // turn on preset D
	mov R24,R2
	ori R24,128
	sts _input,R24
	.dbline 2346
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 2347
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 2348
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2349
; 			   	  preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 2350
; 			 	  }
	xjmp L619
L618:
	.dbline 2351
; 			   else if (((input & 0x80) != 0) && (preset_selector == LEFT_AND_RIGHT)){
	lds R2,_input
	sbrs R2,7
	rjmp L620
X404:
	lds R24,_preset_selector
	cpi R24,2
	brne L620
X405:
	.dbline 2351
	.dbline 2352
; 			   	  input |=  0x80;	  	 // turn on preset D
	mov R24,R2
	ori R24,128
	sts _input,R24
	.dbline 2353
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 2354
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 2355
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2356
; 			   	  preset_selector = LEFT_PLUS_RIGHT;
	ldi R24,3
	sts _preset_selector,R24
	.dbline 2357
; 			 	  }
	xjmp L621
L620:
	.dbline 2358
; 			   else if (((input & 0x80) != 0) && (preset_selector == LEFT_PLUS_RIGHT)){
	lds R2,_input
	sbrs R2,7
	rjmp L622
X406:
	lds R24,_preset_selector
	cpi R24,3
	brne L622
X407:
	.dbline 2358
	.dbline 2359
; 			   	  input &= ~0x80;		// turn off preset D
	mov R24,R2
	andi R24,127
	sts _input,R24
	.dbline 2360
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2361
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 2362
; 				  preset_selector = LEFT_AND_RIGHT_OFF;
	ldi R24,255
	sts _preset_selector,R24
	.dbline 2363
; 			   	  }
	xjmp L623
L622:
	.dbline 2364
; 			   else{
	.dbline 2365
; 			   	  input |=  0x80;	  	 // turn on preset D
	lds R24,_input
	ori R24,128
	sts _input,R24
	.dbline 2366
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 2367
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 2368
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2369
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 2370
; 			   	  }
L623:
L621:
L619:
L617:
	.dbline 2371
; 		 	}
L614:
	.dbline 2372
; 		 	if ((data1 & 0x04) != 0){ 	// preset C
	sbrs R10,2
	rjmp L624
X408:
	.dbline 2372
	.dbline 2373
;  	   	 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2374
; 		 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2375
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2377
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   if (((input & 0x20) != 0) && (preset_selector == LEFT)){
	lds R2,_input
	sbrs R2,5
	rjmp L626
X409:
	lds R2,_preset_selector
	tst R2
	brne L626
X410:
	.dbline 2377
	.dbline 2378
; 			   	  input |=  0x20;	  	 // turn on preset C
	lds R24,_input
	ori R24,32
	sts _input,R24
	.dbline 2379
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 2380
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 2381
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2382
; 				  preset_selector = RIGHT;
	ldi R24,1
	sts _preset_selector,R24
	.dbline 2383
; 			   	  }
	xjmp L627
L626:
	.dbline 2384
; 			   else if (((input & 0x20) != 0) && (preset_selector == RIGHT)){
	lds R2,_input
	sbrs R2,5
	rjmp L628
X411:
	lds R24,_preset_selector
	cpi R24,1
	brne L628
X412:
	.dbline 2384
	.dbline 2385
; 			   	  input |=  0x20;	  	 // turn on preset C
	mov R24,R2
	ori R24,32
	sts _input,R24
	.dbline 2386
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 2387
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 2388
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2389
; 				  preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 2390
; 			   	  }
	xjmp L629
L628:
	.dbline 2391
; 			   else if (((input & 0x20) != 0) && (preset_selector == LEFT_AND_RIGHT)){
	lds R2,_input
	sbrs R2,5
	rjmp L630
X413:
	lds R24,_preset_selector
	cpi R24,2
	brne L630
X414:
	.dbline 2391
	.dbline 2392
; 			   	  input |=  0x20;	  	 // turn on preset C
	mov R24,R2
	ori R24,32
	sts _input,R24
	.dbline 2393
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 2394
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 2395
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2396
; 				  preset_selector = LEFT_PLUS_RIGHT;
	ldi R24,3
	sts _preset_selector,R24
	.dbline 2397
; 			   	  }
	xjmp L631
L630:
	.dbline 2398
; 			   else if (((input & 0x20) != 0) && (preset_selector == LEFT_PLUS_RIGHT)){
	lds R2,_input
	sbrs R2,5
	rjmp L632
X415:
	lds R24,_preset_selector
	cpi R24,3
	brne L632
X416:
	.dbline 2398
	.dbline 2399
; 			   	  input &= ~0x20;		// turn off preset C
	mov R24,R2
	andi R24,223
	sts _input,R24
	.dbline 2400
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2401
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 2402
; 				  preset_selector = LEFT_AND_RIGHT_OFF;
	ldi R24,255
	sts _preset_selector,R24
	.dbline 2403
; 			   	  }
	xjmp L633
L632:
	.dbline 2404
; 			   else{
	.dbline 2405
; 			   	  input |=  0x20;	  	 // turn on preset C
	lds R24,_input
	ori R24,32
	sts _input,R24
	.dbline 2406
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 2407
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 2408
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2409
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 2410
; 			   	  }
L633:
L631:
L629:
L627:
	.dbline 2411
; 		 	}
L624:
	.dbline 2412
; 		 	if ((data1 & 0x10) != 0){ 	// preset B
	sbrs R10,4
	rjmp L634
X417:
	.dbline 2412
	.dbline 2413
;  	   	 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2414
; 		 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2415
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2417
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   if (((input & 0x08) != 0) && (preset_selector == LEFT)){
	lds R2,_input
	sbrs R2,3
	rjmp L636
X418:
	lds R2,_preset_selector
	tst R2
	brne L636
X419:
	.dbline 2417
	.dbline 2418
; 			   	  input |=  0x08;	  	 // turn on preset B
	lds R24,_input
	ori R24,8
	sts _input,R24
	.dbline 2419
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 2420
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 2421
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2422
; 				  preset_selector = RIGHT;
	ldi R24,1
	sts _preset_selector,R24
	.dbline 2423
; 			   	  }
	xjmp L637
L636:
	.dbline 2424
; 			   else if (((input & 0x08) != 0) && (preset_selector == RIGHT)){
	lds R2,_input
	sbrs R2,3
	rjmp L638
X420:
	lds R24,_preset_selector
	cpi R24,1
	brne L638
X421:
	.dbline 2424
	.dbline 2425
; 			   	  input |=  0x08;	  	 // turn on preset B
	mov R24,R2
	ori R24,8
	sts _input,R24
	.dbline 2426
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 2427
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 2428
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2429
; 				  preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 2430
; 			   	  }
	xjmp L639
L638:
	.dbline 2431
; 			   else if (((input & 0x08) != 0) && (preset_selector == LEFT_AND_RIGHT)){
	lds R2,_input
	sbrs R2,3
	rjmp L640
X422:
	lds R24,_preset_selector
	cpi R24,2
	brne L640
X423:
	.dbline 2431
	.dbline 2432
; 			   	  input |=  0x08;	  	 // turn on preset B
	mov R24,R2
	ori R24,8
	sts _input,R24
	.dbline 2433
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 2434
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 2435
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2436
; 				  preset_selector = LEFT_PLUS_RIGHT;
	ldi R24,3
	sts _preset_selector,R24
	.dbline 2437
; 			   	  }
	xjmp L641
L640:
	.dbline 2438
; 			   else if (((input & 0x08) != 0) && (preset_selector == LEFT_PLUS_RIGHT)){
	lds R2,_input
	sbrs R2,3
	rjmp L642
X424:
	lds R24,_preset_selector
	cpi R24,3
	brne L642
X425:
	.dbline 2438
	.dbline 2439
; 			   	  input &= ~0x08;		// turn off preset B
	mov R24,R2
	andi R24,247
	sts _input,R24
	.dbline 2440
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2441
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 2442
; 				  preset_selector = LEFT_AND_RIGHT_OFF;
	ldi R24,255
	sts _preset_selector,R24
	.dbline 2443
; 			   	  }
	xjmp L643
L642:
	.dbline 2444
; 			   else{
	.dbline 2445
; 			   	  input |=  0x08;	  	 // turn on preset B
	lds R24,_input
	ori R24,8
	sts _input,R24
	.dbline 2446
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 2447
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 2448
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2449
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 2450
; 			   	  }
L643:
L641:
L639:
L637:
	.dbline 2451
; 		 	}
L634:
	.dbline 2452
; 		 	if ((data1 & 0x80) != 0){ 	// preset A
	sbrs R10,7
	rjmp L644
X426:
	.dbline 2452
	.dbline 2453
;  	   	 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2454
; 		 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2455
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2457
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   if (((input & 0x01) != 0) && (preset_selector == LEFT)){
	lds R2,_input
	sbrs R2,0
	rjmp L646
X427:
	lds R2,_preset_selector
	tst R2
	brne L646
X428:
	.dbline 2457
	.dbline 2458
; 			   	  input |=  0x01;	  	 // turn on preset A
	lds R24,_input
	ori R24,1
	sts _input,R24
	.dbline 2459
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 2460
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 2461
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2462
; 				  preset_selector = RIGHT;
	ldi R24,1
	sts _preset_selector,R24
	.dbline 2463
; 			   	  }
	xjmp L647
L646:
	.dbline 2464
; 			   else if (((input & 0x01) != 0) && (preset_selector == RIGHT)){
	lds R2,_input
	sbrs R2,0
	rjmp L648
X429:
	lds R24,_preset_selector
	cpi R24,1
	brne L648
X430:
	.dbline 2464
	.dbline 2465
; 			   	  input |=  0x01;	  	 // turn on preset A
	mov R24,R2
	ori R24,1
	sts _input,R24
	.dbline 2466
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 2467
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 2468
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2469
; 				  preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 2470
; 			   	  }
	xjmp L649
L648:
	.dbline 2471
; 			   else if (((input & 0x01) != 0) && (preset_selector == LEFT_AND_RIGHT)){
	lds R2,_input
	sbrs R2,0
	rjmp L650
X431:
	lds R24,_preset_selector
	cpi R24,2
	brne L650
X432:
	.dbline 2471
	.dbline 2472
; 			   	  input |=  0x01;	  	 // turn on preset A
	mov R24,R2
	ori R24,1
	sts _input,R24
	.dbline 2473
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 2474
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 2475
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2476
; 				  preset_selector = LEFT_PLUS_RIGHT;
	ldi R24,3
	sts _preset_selector,R24
	.dbline 2477
; 			   	  }
	xjmp L651
L650:
	.dbline 2478
; 			   else if (((input & 0x01) != 0) && (preset_selector == LEFT_PLUS_RIGHT)){
	lds R2,_input
	sbrs R2,0
	rjmp L652
X433:
	lds R24,_preset_selector
	cpi R24,3
	brne L652
X434:
	.dbline 2478
	.dbline 2479
; 			   	  input &= ~0x01;		// turn off preset A
	mov R24,R2
	andi R24,254
	sts _input,R24
	.dbline 2480
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2481
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 2482
; 				  preset_selector = LEFT_AND_RIGHT_OFF;
	ldi R24,255
	sts _preset_selector,R24
	.dbline 2483
; 			   	  }
	xjmp L653
L652:
	.dbline 2484
; 			   else{
	.dbline 2485
; 			   	  input |=  0x01;	  	 // turn on preset A
	lds R24,_input
	ori R24,1
	sts _input,R24
	.dbline 2486
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 2487
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 2488
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2489
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 2490
; 			   	  }
L653:
L651:
L649:
L647:
	.dbline 2491
; 		    }
L644:
	.dbline 2495
; 		 
; 		 // SOURCE CHANGES
; 		 
; 		 if ((data1 & 0x02) != 0){ 	// input 4
	sbrs R10,1
	rjmp L654
X435:
	.dbline 2495
	.dbline 2497
;  	   	 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 2498
; 		 	screen_display = INFORMATION_SCREEN;	 // display the source screen
	sts _screen_display,R2
	.dbline 2499
; 		 	preset = 0;
	sts _preset,R2
	.dbline 2500
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2501
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2502
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2504
; 		 
; 		 	communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 2506
; 		 
; 			if ((input & 0x40) == 0){
	lds R2,_input
	sbrc R2,6
	rjmp L656
X436:
	.dbline 2506
	.dbline 2507
; 			   input |=  0x40;	 // turn on input 4
	mov R24,R2
	ori R24,64
	sts _input,R24
	.dbline 2508
; 			   input &= ~0x16;   // turn off input 1-3
	andi R24,233
	sts _input,R24
	.dbline 2509
; 			   input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 2510
; 			   }
L656:
	.dbline 2511
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 2512
; 		 }
L654:
	.dbline 2513
; 		 if ((data1 & 0x08) != 0){ 	// input 3
	sbrs R10,3
	rjmp L658
X437:
	.dbline 2513
	.dbline 2515
;  	   	 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 2516
; 		 	screen_display = INFORMATION_SCREEN;	 // display the source screen
	sts _screen_display,R2
	.dbline 2517
; 		 	preset = 0;
	sts _preset,R2
	.dbline 2518
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2519
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2520
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2522
; 		 
; 		 	communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 2524
; 		 
; 			if ((input & 0x10) == 0){
	lds R2,_input
	sbrc R2,4
	rjmp L660
X438:
	.dbline 2524
	.dbline 2525
; 			   input |= 0x10;	 // turn on input 3
	mov R24,R2
	ori R24,16
	sts _input,R24
	.dbline 2526
; 			   input &= ~0x46;	 // turn off input 1,2 and 4
	andi R24,185
	sts _input,R24
	.dbline 2527
; 			   input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	.dbline 2528
; 			   }
L660:
	.dbline 2529
; 		  PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 2530
; 		 }
L658:
	.dbline 2531
;  		 if ((data1 & 0x20) != 0){ 	// input 2
	sbrs R10,5
	rjmp L662
X439:
	.dbline 2531
	.dbline 2533
; 		 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 2534
; 		 	screen_display = INFORMATION_SCREEN;	 // display the source screen
	sts _screen_display,R2
	.dbline 2535
; 		 	preset = 0;
	sts _preset,R2
	.dbline 2536
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2537
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2538
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2540
; 		    
; 			communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 2542
; 		 
; 			if ((input & 0x04) == 0){
	lds R2,_input
	sbrc R2,2
	rjmp L664
X440:
	.dbline 2542
	.dbline 2543
; 			   input |= 0x04;	 // turn on input 2
	mov R24,R2
	ori R24,4
	sts _input,R24
	.dbline 2544
; 			   input &= ~0x52;	 // turn off input 1,3 and 4
	andi R24,173
	sts _input,R24
	.dbline 2545
; 			   input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	.dbline 2546
; 			   }
L664:
	.dbline 2547
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 2548
; 		 }
L662:
	.dbline 2549
;  		 if ((data1 & 0x40) != 0){ 	// input 1
	sbrs R10,6
	rjmp L666
X441:
	.dbline 2549
	.dbline 2551
; 		 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		    screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 2552
; 		 	screen_display = INFORMATION_SCREEN;	 // display the source screen
	sts _screen_display,R2
	.dbline 2553
; 		 	preset = 0;
	sts _preset,R2
	.dbline 2554
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2555
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2556
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2558
; 		 
; 		    communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 2560
; 		 
; 			if ((input & 0x02) == 0){
	lds R2,_input
	sbrc R2,1
	rjmp L668
X442:
	.dbline 2560
	.dbline 2561
; 			   input |= 0x02;	 // turn on input 1
	mov R24,R2
	ori R24,2
	sts _input,R24
	.dbline 2562
; 			   input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 2563
; 			   input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	.dbline 2564
; 			   }
L668:
	.dbline 2565
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 2566
; 		 }
L666:
	.dbline 2567
; 		 SAVE_INPUT_SOURCE_INFORMATION();
	xcall _SAVE_INPUT_SOURCE_INFORMATION
	.dbline 2568
; 	  	 PROCESS_AUDIO_SOURCE(source);
	lds R16,_source
	xcall _PROCESS_AUDIO_SOURCE
	.dbline 2570
; 		 
; 		 break;
	xjmp L578
L670:
	.dbline 2573
; 	
; 	case LEFT_MIX_SCREEN:
; 		 refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2575
; 		 
; 		 communication_mode = LEFT_MIX_SCREEN;
	ldi R24,11
	sts _communication_mode,R24
	.dbline 2577
; 		 
; 		 if (preset_index == PRESETA){
	lds R2,_preset_index
	tst R2
	brne L671
X443:
	.dbline 2577
	.dbline 2578
; 			STORE_MIX_CHANNELS_VALUESA_L(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESA_L
	.dbline 2579
; 			REFRESH_MIX_OUTPUT_LEDSA_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSA_L
	.dbline 2580
; 			command1 = mix_channelsA_Ldata;
	lds R2,_mix_channelsA_Ldata
	sts _command1,R2
	.dbline 2581
; 			}
L671:
	.dbline 2583
; 		 
; 		 if (preset_index == PRESETB){
	lds R24,_preset_index
	cpi R24,1
	brne L673
X444:
	.dbline 2583
	.dbline 2584
; 		 	STORE_MIX_CHANNELS_VALUESB_L(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESB_L
	.dbline 2585
; 			REFRESH_MIX_OUTPUT_LEDSB_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSB_L
	.dbline 2586
; 			command1 = mix_channelsB_Ldata;
	lds R2,_mix_channelsB_Ldata
	sts _command1,R2
	.dbline 2587
; 			}
L673:
	.dbline 2589
; 		 
; 		 if (preset_index == PRESETC){
	lds R24,_preset_index
	cpi R24,2
	brne L675
X445:
	.dbline 2589
	.dbline 2590
; 		 	STORE_MIX_CHANNELS_VALUESC_L(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESC_L
	.dbline 2591
; 			REFRESH_MIX_OUTPUT_LEDSC_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSC_L
	.dbline 2592
; 			command1 = mix_channelsC_Ldata;
	lds R2,_mix_channelsC_Ldata
	sts _command1,R2
	.dbline 2593
; 			}
L675:
	.dbline 2595
; 		 
; 		 if (preset_index == PRESETD){
	lds R24,_preset_index
	cpi R24,3
	brne L677
X446:
	.dbline 2595
	.dbline 2596
; 		 	STORE_MIX_CHANNELS_VALUESD_L(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESD_L
	.dbline 2597
; 			REFRESH_MIX_OUTPUT_LEDSD_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSD_L
	.dbline 2598
; 			command1 = mix_channelsD_Ldata;
	lds R2,_mix_channelsD_Ldata
	sts _command1,R2
	.dbline 2599
; 			}
L677:
	.dbline 2601
; 			
; 		 user_change = YES;		   // do not show the MIX SETUP window
	ldi R24,1
	sts _user_change,R24
	.dbline 2603
; 		 		  
; 		 break;
	xjmp L578
L684:
	.dbline 2626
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
	.dbline 2628
; 		 
; 		 communication_mode = RIGHT_MIX_SCREEN;
	ldi R24,12
	sts _communication_mode,R24
	.dbline 2630
; 		 
; 		 if (preset_index == PRESETA){
	lds R2,_preset_index
	tst R2
	brne L685
X447:
	.dbline 2630
	.dbline 2631
; 			STORE_MIX_CHANNELS_VALUESA_R(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESA_R
	.dbline 2632
; 			REFRESH_MIX_OUTPUT_LEDSA_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSA_R
	.dbline 2633
; 			command2 = mix_channelsA_Rdata;
	lds R2,_mix_channelsA_Rdata
	sts _command2,R2
	.dbline 2634
; 			}
L685:
	.dbline 2635
; 		 if (preset_index == PRESETB){
	lds R24,_preset_index
	cpi R24,1
	brne L687
X448:
	.dbline 2635
	.dbline 2636
; 		    STORE_MIX_CHANNELS_VALUESB_R(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESB_R
	.dbline 2637
; 			REFRESH_MIX_OUTPUT_LEDSB_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSB_R
	.dbline 2638
; 			command2 = mix_channelsB_Rdata;
	lds R2,_mix_channelsB_Rdata
	sts _command2,R2
	.dbline 2639
; 			}
L687:
	.dbline 2640
; 		 if (preset_index == PRESETC){
	lds R24,_preset_index
	cpi R24,2
	brne L689
X449:
	.dbline 2640
	.dbline 2641
; 		 	STORE_MIX_CHANNELS_VALUESC_R(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESC_R
	.dbline 2642
; 			REFRESH_MIX_OUTPUT_LEDSC_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSC_R
	.dbline 2643
; 			command2 = mix_channelsC_Rdata;
	lds R2,_mix_channelsC_Rdata
	sts _command2,R2
	.dbline 2644
; 			}
L689:
	.dbline 2645
; 		 if (preset_index == PRESETD){
	lds R24,_preset_index
	cpi R24,3
	brne L691
X450:
	.dbline 2645
	.dbline 2646
; 		 	STORE_MIX_CHANNELS_VALUESD_R(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESD_R
	.dbline 2647
; 			REFRESH_MIX_OUTPUT_LEDSD_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSD_R
	.dbline 2648
; 			command2 = mix_channelsD_Rdata;
	lds R2,_mix_channelsD_Rdata
	sts _command2,R2
	.dbline 2649
; 			}
L691:
	.dbline 2651
; 			
; 		 user_change = YES;		   // do not show the MIX SETUP window
	ldi R24,1
	sts _user_change,R24
	.dbline 2653
; 		 		  
; 		 break;
	xjmp L578
L577:
	.dbline 2657
; 		 
; 	default:			// different source inputs
;  		 //refresh = YES;	   //you must update the screen to acknowledge the change
; 		 PROCESS_AUDIO_SOURCE(source);
	lds R16,_source
	xcall _PROCESS_AUDIO_SOURCE
	.dbline 2658
; 		 activity_counter = 0;		//reset the counter for supplementary screens
	clr R2
	clr R3
	sts _activity_counter+1,R3
	sts _activity_counter,R2
	.dbline 2660
; 
; 		 communication_monitor_counter = 0;
	sts _communication_monitor_counter+1,R3
	sts _communication_monitor_counter,R2
	.dbline 2664
; 		 		   
; 		 //if (format > PCM){
; 		    
; 			if ((data1 & 0x01) != 0){	 // preset D
	sbrs R10,0
	rjmp L693
X451:
	.dbline 2664
	.dbline 2665
; 		 	   screen = PRESET_SCREEN;	 //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2666
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2668
;  	   	 	   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 2670
; 		 
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2671
; 		 	   if ((input & 0x80) == 0){
	lds R2,_input
	sbrc R2,7
	rjmp L695
X452:
	.dbline 2671
	.dbline 2672
; 			   	  input |=  0x80;	  	 // turn on preset D
	mov R24,R2
	ori R24,128
	sts _input,R24
	.dbline 2673
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 2674
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 2675
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2676
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 2677
; 			   	  }
L695:
	.dbline 2678
; 		 	}
L693:
	.dbline 2679
; 		 	if ((data1 & 0x04) != 0){ 	// preset C
	sbrs R10,2
	rjmp L697
X453:
	.dbline 2679
	.dbline 2680
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2681
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2684
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 2686
; 		 			   
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2687
; 		 	   if ((input & 0x20) == 0){
	lds R2,_input
	sbrc R2,5
	rjmp L699
X454:
	.dbline 2687
	.dbline 2688
; 			   	  input |=  0x20;	  	 // turn on preset C
	mov R24,R2
	ori R24,32
	sts _input,R24
	.dbline 2689
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 2690
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 2691
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2692
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 2693
; 			   	  }
L699:
	.dbline 2694
; 		 	}
L697:
	.dbline 2695
; 		 	if ((data1 & 0x10) != 0){ 	// preset B
	sbrs R10,4
	rjmp L701
X455:
	.dbline 2695
	.dbline 2696
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2697
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2700
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 2702
; 		 
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2703
; 		 	   if ((input & 0x08) == 0){
	lds R2,_input
	sbrc R2,3
	rjmp L703
X456:
	.dbline 2703
	.dbline 2704
; 			   	  input |=  0x08;	  	 // turn on preset B
	mov R24,R2
	ori R24,8
	sts _input,R24
	.dbline 2705
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 2706
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 2707
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2708
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 2709
; 			   	  }
L703:
	.dbline 2710
; 		 	}
L701:
	.dbline 2711
; 		 	if ((data1 & 0x80) != 0){ 	// preset A
	sbrs R10,7
	rjmp L705
X457:
	.dbline 2711
	.dbline 2712
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2713
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2716
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 2718
; 		 
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2719
; 		 	   if ((input & 0x01) == 0){
	lds R2,_input
	sbrc R2,0
	rjmp L707
X458:
	.dbline 2719
	.dbline 2720
; 			   	  input |=  0x01;	  	 // turn on preset A
	mov R24,R2
	ori R24,1
	sts _input,R24
	.dbline 2721
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 2722
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 2723
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2724
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 2725
; 			   	  }
L707:
	.dbline 2726
; 		    }
L705:
	.dbline 2728
;  		 
; 		 if ((data1 & 0x02) != 0){ 	// input 4
	sbrs R10,1
	rjmp L709
X459:
	.dbline 2728
	.dbline 2729
;  	   	 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
	ldi R24,9999
	ldi R25,39
	sts _activity_counter+1,R25
	sts _activity_counter,R24
	.dbline 2732
; 		 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	//screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2733
; 		 	input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2734
; 			preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2735
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2737
; 		 	
; 			communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 2739
; 		    
; 			if ((input & 0x40) == 0){
	lds R2,_input
	sbrc R2,6
	rjmp L711
X460:
	.dbline 2739
	.dbline 2740
; 			   input |=  0x40;	 // turn on input 4
	mov R24,R2
	ori R24,64
	sts _input,R24
	.dbline 2741
; 			   input &= ~0x16;   // turn off input 1-3
	andi R24,233
	sts _input,R24
	.dbline 2742
; 			   input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 2743
; 			   }
L711:
	.dbline 2744
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 2745
; 		 }
L709:
	.dbline 2746
; 		 if ((data1 & 0x08) != 0){ 	// input 3
	sbrs R10,3
	rjmp L713
X461:
	.dbline 2746
	.dbline 2747
;  	   	 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
	ldi R24,9999
	ldi R25,39
	sts _activity_counter+1,R25
	sts _activity_counter,R24
	.dbline 2749
; 		 	
; 			communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 2753
; 						
; 			//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	//screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2754
; 		 	input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2755
; 			preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2756
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2757
; 		 	if ((input & 0x10) == 0){
	lds R2,_input
	sbrc R2,4
	rjmp L715
X462:
	.dbline 2757
	.dbline 2758
; 			   input |= 0x10;	 // turn on input 3
	mov R24,R2
	ori R24,16
	sts _input,R24
	.dbline 2759
; 			   input &= ~0x46;	 // turn off input 1,2 and 4
	andi R24,185
	sts _input,R24
	.dbline 2760
; 			   input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	.dbline 2761
; 			   }
L715:
	.dbline 2762
; 		  PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 2763
; 		 }
L713:
	.dbline 2764
;  		 if ((data1 & 0x20) != 0){ 	// input 2
	sbrs R10,5
	rjmp L717
X463:
	.dbline 2764
	.dbline 2765
; 		 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
	ldi R24,9999
	ldi R25,39
	sts _activity_counter+1,R25
	sts _activity_counter,R24
	.dbline 2767
; 		 	
; 			communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 2771
; 			
; 			//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	//screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2772
; 		 	input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2773
; 			preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2774
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2775
; 		 	if ((input & 0x04) == 0){
	lds R2,_input
	sbrc R2,2
	rjmp L719
X464:
	.dbline 2775
	.dbline 2776
; 			   input |= 0x04;	 // turn on input 2
	mov R24,R2
	ori R24,4
	sts _input,R24
	.dbline 2777
; 			   input &= ~0x52;	 // turn off input 1,3 and 4
	andi R24,173
	sts _input,R24
	.dbline 2778
; 			   input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	.dbline 2779
; 			   }
L719:
	.dbline 2780
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 2781
; 		 }
L717:
	.dbline 2782
;  		 if ((data1 & 0x40) != 0){ 	// input 1
	sbrs R10,6
	rjmp L721
X465:
	.dbline 2782
	.dbline 2783
; 		 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
	ldi R24,9999
	ldi R25,39
	sts _activity_counter+1,R25
	sts _activity_counter,R24
	.dbline 2785
; 		 	
; 			communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 2789
; 			
; 			//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		    //screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2790
; 		 	input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2791
; 			preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2792
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2793
; 		    if ((input & 0x02) == 0){
	lds R2,_input
	sbrc R2,1
	rjmp L723
X466:
	.dbline 2793
	.dbline 2794
; 			   input |= 0x02;	 // turn on input 1
	mov R24,R2
	ori R24,2
	sts _input,R24
	.dbline 2795
; 			   input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 2796
; 			   input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	.dbline 2797
; 			   }
L723:
	.dbline 2798
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 2799
; 		 }
L721:
	.dbline 2800
; 	  SAVE_INPUT_SOURCE_INFORMATION();
	xcall _SAVE_INPUT_SOURCE_INFORMATION
	.dbline 2801
; 	  PROCESS_AUDIO_SOURCE(source);
	lds R16,_source
	xcall _PROCESS_AUDIO_SOURCE
	.dbline 2802
; 	  }
L578:
	.dbline 2803
;  	 PORTA = OUTPUT_LEDS(input, 0xFF);
	ldi R18,255
	lds R16,_input
	xcall _OUTPUT_LEDS
	mov R10,R16
	out 0x2,R16
	.dbline 2804
; 	 input_refresh = NO;
	clr R2
	sts _input_refresh,R2
	.dbline 2805
;  	 }
L575:
	.dbline 2806
;    }
L573:
	.dbline -2
L281:
	.dbline 0 ; func end
	xjmp pop_xgset303C
	.dbsym r data1 10 c
	.dbend
	.dbfunc e MODE5_PRESET_SOURCES _MODE5_PRESET_SOURCES fV
	.even
_MODE5_PRESET_SOURCES::
	.dbline -1
	.dbline 2810
; }
; /*************************************************************/
; void MODE5_PRESET_SOURCES(void)
; {
	.dbline 2811
;  	if (input_number == NO1){
	lds R24,_input_number
	cpi R24,49
	brne L728
X499:
	.dbline 2811
	.dbline 2812
; 	   *(presets + Preset_Offset - 7) = chI;
	ldi R24,73
	sts _presets+7-7,R24
	.dbline 2813
; 	   *(presets + Preset_Offset - 6) = chn;
	ldi R24,110
	sts _presets+7-6,R24
	.dbline 2814
; 	   *(presets + Preset_Offset - 5) = NO1;
	ldi R24,49
	sts _presets+7-5,R24
	.dbline 2815
; 	   }
	xjmp L729
L728:
	.dbline 2816
;  	else if (input_number == NO2){
	lds R24,_input_number
	cpi R24,50
	brne L736
X500:
	.dbline 2816
	.dbline 2817
; 	   *(presets + Preset_Offset - 7) = chI;
	ldi R24,73
	sts _presets+7-7,R24
	.dbline 2818
; 	   *(presets + Preset_Offset - 6) = chn;
	ldi R24,110
	sts _presets+7-6,R24
	.dbline 2819
; 	   *(presets + Preset_Offset - 5) = NO2;
	ldi R24,50
	sts _presets+7-5,R24
	.dbline 2820
; 	   }
	xjmp L737
L736:
	.dbline 2821
;     else if (input_number == NO3){
	lds R24,_input_number
	cpi R24,51
	brne L744
X501:
	.dbline 2821
	.dbline 2822
; 	   *(presets + Preset_Offset - 7) = chI;
	ldi R24,73
	sts _presets+7-7,R24
	.dbline 2823
; 	   *(presets + Preset_Offset - 6) = chn;
	ldi R24,110
	sts _presets+7-6,R24
	.dbline 2824
; 	   *(presets + Preset_Offset - 5) = NO3;
	ldi R24,51
	sts _presets+7-5,R24
	.dbline 2825
; 	   }
	xjmp L745
L744:
	.dbline 2826
;     else if (input_number == NO4){
	lds R24,_input_number
	cpi R24,52
	brne L752
X502:
	.dbline 2826
	.dbline 2827
; 	   *(presets + Preset_Offset - 7) = chI;
	ldi R24,73
	sts _presets+7-7,R24
	.dbline 2828
; 	   *(presets + Preset_Offset - 6) = chn;
	ldi R24,110
	sts _presets+7-6,R24
	.dbline 2829
; 	   *(presets + Preset_Offset - 5) = NO4;
	ldi R24,52
	sts _presets+7-5,R24
	.dbline 2830
; 	   }
L752:
L745:
L737:
L729:
	.dbline 2832
; 	   
;     if ((input & PRESET_MASK) == 0){
	lds R24,_input
	andi R24,169
	breq X576
	xjmp L760
X576:
X503:
	.dbline 2832
	.dbline 2833
;  	   *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 2834
; 	   *(presets + Preset_Offset - 3) = chL;
	ldi R24,76
	sts _presets+7-3,R24
	.dbline 2835
; 	   *(presets + Preset_Offset - 2) = cho;
	ldi R24,111
	sts _presets+7-2,R24
	.dbline 2836
; 	   *(presets + Preset_Offset - 1) = chR;
	ldi R24,82
	sts _presets+7-1,R24
	.dbline 2837
; 	   *(presets + Preset_Offset - 0) = cho;
	ldi R24,111
	sts _presets+7,R24
	.dbline 2840
; 
; 	   
; 	   if ((source == SET1_AES75) || (source == SET2_AES75) || (source == SET3_AES75)){
	lds R2,_source
	mov R24,R2
	cpi R24,11
	breq L774
X504:
	cpi R24,16
	breq L774
X505:
	cpi R24,21
	brne L771
X506:
L774:
	.dbline 2840
	.dbline 2841
;  	   	  *(InputSources + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _InputSources,R24
	.dbline 2842
; 	   	  *(InputSources + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _InputSources+1,R24
	.dbline 2843
; 	   	  *(InputSources + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _InputSources+2,R24
	.dbline 2844
;  	   	  if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L777
X507:
	.dbline 2845
; 	   	  	 *(InputSources + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _InputSources+3,R24
L777:
	.dbline 2846
; 	   	  if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L780
X508:
	.dbline 2847
; 	  	   	 *(InputSources + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _InputSources+3,R24
L780:
	.dbline 2848
; 	   	  if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L783
X509:
	.dbline 2849
; 	   	   	 *(InputSources + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _InputSources+3,R24
L783:
	.dbline 2851
; 	
; 	   	  *(InputSources + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _InputSources+4,R24
	.dbline 2852
; 	   	  *(InputSources + Audio_Offset + 5) = NO7;
	ldi R24,55
	sts _InputSources+5,R24
	.dbline 2853
; 	   	  *(InputSources + Audio_Offset + 6) = NO5;
	ldi R24,53
	sts _InputSources+6,R24
	.dbline 2854
;  	   	  *(InputSources + Audio_Offset + 7) = OMEGA;
	ldi R24,18
	sts _InputSources+7,R24
	.dbline 2855
; 	   	  }
	xjmp L761
L771:
	.dbline 2857
; 	   
; 	   else if ((source == SET2_SDI12) || (source == SET3_SDI12)){
	lds R2,_source
	mov R24,R2
	cpi R24,18
	breq L792
X510:
	cpi R24,23
	brne L790
X511:
L792:
	.dbline 2857
	.dbline 2858
; 	   	  if (HD_SD == SD)
	lds R24,_HD_SD
	cpi R24,1
	brne L793
X512:
	.dbline 2859
; 		  	 *(InputSources + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _InputSources,R24
	xjmp L794
L793:
	.dbline 2860
; 		  else if (HD_SD == HD)
	lds R2,_HD_SD
	tst R2
	brne L795
X513:
	.dbline 2861
; 		     *(InputSources + Audio_Offset + 0) = chH;
	ldi R24,72
	sts _InputSources,R24
L795:
L794:
	.dbline 2862
; 		  *(InputSources + Audio_Offset + 1) = NO1;
	ldi R24,49
	sts _InputSources+1,R24
	.dbline 2863
; 		  *(InputSources + Audio_Offset + 2) = NO2;
	ldi R24,50
	sts _InputSources+2,R24
	.dbline 2864
; 		  *(InputSources + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _InputSources+3,R24
	.dbline 2866
; 
; 		  *(InputSources + Audio_Offset + 4) = SPACE;
	sts _InputSources+4,R24
	.dbline 2867
; 	   	  *(InputSources + Audio_Offset + 5) = NO1;
	ldi R24,49
	sts _InputSources+5,R24
	.dbline 2868
; 	   	  *(InputSources + Audio_Offset + 6) = DASH;
	ldi R24,45
	sts _InputSources+6,R24
	.dbline 2869
; 	   	  *(InputSources + Audio_Offset + 7) = NO4;
	ldi R24,52
	sts _InputSources+7,R24
	.dbline 2870
; 	      }
	xjmp L761
L790:
	.dbline 2871
; 	   else if ((source == SET2_SDI34) || (source == SET3_SDI34)){
	lds R16,_source
	cpi R16,19
	breq L806
X514:
	cpi R16,24
	brne L804
X515:
L806:
	.dbline 2871
	.dbline 2872
; 	   	  if (HD_SD == SD)
	lds R24,_HD_SD
	cpi R24,1
	brne L807
X516:
	.dbline 2873
; 		  	 *(InputSources + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _InputSources,R24
	xjmp L808
L807:
	.dbline 2874
; 		  else if (HD_SD == HD)
	lds R2,_HD_SD
	tst R2
	brne L809
X517:
	.dbline 2875
; 		     *(InputSources + Audio_Offset + 0) = chH;
	ldi R24,72
	sts _InputSources,R24
L809:
L808:
	.dbline 2876
; 		  *(InputSources + Audio_Offset + 1) = NO3;
	ldi R24,51
	sts _InputSources+1,R24
	.dbline 2877
; 		  *(InputSources + Audio_Offset + 2) = NO4;
	ldi R24,52
	sts _InputSources+2,R24
	.dbline 2878
; 		  *(InputSources + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _InputSources+3,R24
	.dbline 2880
; 
; 		  *(InputSources + Audio_Offset + 4) = SPACE;
	sts _InputSources+4,R24
	.dbline 2881
; 	   	  *(InputSources + Audio_Offset + 5) = NO5;
	ldi R24,53
	sts _InputSources+5,R24
	.dbline 2882
; 	   	  *(InputSources + Audio_Offset + 6) = DASH;
	ldi R24,45
	sts _InputSources+6,R24
	.dbline 2883
; 	   	  *(InputSources + Audio_Offset + 7) = NO8;
	ldi R24,56
	sts _InputSources+7,R24
	.dbline 2884
; 	   	  }
	xjmp L761
L804:
	.dbline 2886
; 
; 	   else if ((source == SET1_AES110) || (source == SET2_AES110) || (source == SET3_AES110)){
	lds R16,_source
	cpi R16,12
	breq L821
X518:
	cpi R16,17
	breq L821
X519:
	cpi R16,22
	breq X577
	xjmp L761
X577:
X520:
L821:
	.dbline 2886
	.dbline 2887
;  	   		*(InputSources + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _InputSources,R24
	.dbline 2888
; 	   		*(InputSources + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _InputSources+1,R24
	.dbline 2889
; 	   		*(InputSources + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _InputSources+2,R24
	.dbline 2890
; 	   		if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L824
X521:
	.dbline 2891
; 	   		   *(InputSources + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _InputSources+3,R24
L824:
	.dbline 2892
; 	   		if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L827
X522:
	.dbline 2893
; 	   		   *(InputSources + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _InputSources+3,R24
L827:
	.dbline 2894
; 	   		if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L830
X523:
	.dbline 2895
; 	   		   *(InputSources + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _InputSources+3,R24
L830:
	.dbline 2897
; 	
; 	   		*(InputSources + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _InputSources+4,R24
	.dbline 2898
; 	   		*(InputSources + Audio_Offset + 5) = NO1;
	ldi R24,49
	sts _InputSources+5,R24
	.dbline 2899
; 	   		*(InputSources + Audio_Offset + 6) = NO1;
	sts _InputSources+6,R24
	.dbline 2900
; 	   		*(InputSources + Audio_Offset + 7) = NO0;
	ldi R24,48
	sts _InputSources+7,R24
	.dbline 2901
; 	   		}
	.dbline 2911
; 	   
; 	  
; //	   else{
; //	   	  *(InputSources + Audio_Offset + 4) = SPACE;
; //	   	  *(InputSources + Audio_Offset + 5) = NO1;
; //	   	  *(InputSources + Audio_Offset + 6) = DASH;
; //   	  *(InputSources + Audio_Offset + 7) = NO4;
; //	      }
; 		  
; 	   }
	xjmp L761
L760:
	.dbline 2912
;     else if (preset == chA){
	lds R24,_preset
	cpi R24,65
	breq X578
	xjmp L837
X578:
X524:
	.dbline 2912
	.dbline 2914
;  	   
; 	   if ((source == SET2_AES75) || (source == SET3_AES75)){
	lds R16,_source
	cpi R16,16
	breq L841
X525:
	cpi R16,21
	brne L839
X526:
L841:
	.dbline 2914
	.dbline 2915
; 	   	  *(InputSources + Audio_Offset + 0) = NO7;
	ldi R24,55
	sts _InputSources,R24
	.dbline 2916
; 		  *(InputSources + Audio_Offset + 1) = NO5;
	ldi R24,53
	sts _InputSources+1,R24
	.dbline 2917
; 		  *(InputSources + Audio_Offset + 2) = OMEGA;
	ldi R24,18
	sts _InputSources+2,R24
	.dbline 2918
; 		  *(InputSources + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _InputSources+3,R24
	.dbline 2919
; 		  }
	xjmp L840
L839:
	.dbline 2920
; 	   else if ((source == SET2_AES110) || (source == SET3_AES110)){
	lds R16,_source
	cpi R16,17
	breq L847
X527:
	cpi R16,22
	brne L845
X528:
L847:
	.dbline 2920
	.dbline 2921
; 	   	  *(InputSources + Audio_Offset + 0) = NO1;
	ldi R24,49
	sts _InputSources,R24
	.dbline 2922
; 		  *(InputSources + Audio_Offset + 1) = NO1;
	sts _InputSources+1,R24
	.dbline 2923
; 		  *(InputSources + Audio_Offset + 2) = NO0;
	ldi R24,48
	sts _InputSources+2,R24
	.dbline 2924
; 		  *(InputSources + Audio_Offset + 3) = OMEGA;
	ldi R24,18
	sts _InputSources+3,R24
	.dbline 2925
; 		  }
	xjmp L846
L845:
	.dbline 2926
; 	   else if ((source == SET2_SDI12) || (source == SET3_SDI12)){
	lds R16,_source
	cpi R16,18
	breq L853
X529:
	cpi R16,23
	brne L851
X530:
L853:
	.dbline 2926
	.dbline 2927
; 	   	  *(InputSources + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _InputSources,R24
	.dbline 2928
; 		  *(InputSources + Audio_Offset + 1) = NO1;
	ldi R24,49
	sts _InputSources+1,R24
	.dbline 2929
; 		  *(InputSources + Audio_Offset + 2) = NO2;
	ldi R24,50
	sts _InputSources+2,R24
	.dbline 2930
; 		  *(InputSources + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _InputSources+3,R24
	.dbline 2931
; 	      }
	xjmp L852
L851:
	.dbline 2933
; 	   
; 	   else if ((source == SET2_SDI34) || (source == SET3_SDI34)){
	lds R16,_source
	cpi R16,19
	breq L859
X531:
	cpi R16,24
	brne L857
X532:
L859:
	.dbline 2933
	.dbline 2934
; 	   	  *(InputSources + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _InputSources,R24
	.dbline 2935
; 		  *(InputSources + Audio_Offset + 1) = NO3;
	ldi R24,51
	sts _InputSources+1,R24
	.dbline 2936
; 		  *(InputSources + Audio_Offset + 2) = NO4;
	ldi R24,52
	sts _InputSources+2,R24
	.dbline 2937
; 		  *(InputSources + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _InputSources+3,R24
	.dbline 2938
; 	   	  }
L857:
L852:
L846:
L840:
	.dbline 2940
; 	   
; 	   if (preset_selector == LEFT){
	lds R2,_preset_selector
	tst R2
	brne L863
X533:
	.dbline 2940
	.dbline 2941
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 2942
; 	   	  *(presets + Preset_Offset - 3) = chC;
	ldi R24,67
	sts _presets+7-3,R24
	.dbline 2943
; 	   	  *(presets + Preset_Offset - 2) = chh;
	ldi R24,104
	sts _presets+7-2,R24
	.dbline 2944
; 	   	  *(presets + Preset_Offset - 1) = NO1;
	ldi R24,49
	sts _presets+7-1,R24
	.dbline 2945
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 2947
; 	   
; 		  *(InputSources + Audio_Offset + 5) = chC;
	ldi R24,67
	sts _InputSources+5,R24
	.dbline 2948
; 	   	  *(InputSources + Audio_Offset + 6) = chh;
	ldi R24,104
	sts _InputSources+6,R24
	.dbline 2949
; 	   	  *(InputSources + Audio_Offset + 7) = NO1;
	ldi R24,49
	sts _InputSources+7,R24
	.dbline 2950
; 	   	  }
	xjmp L838
L863:
	.dbline 2952
; 	   
; 	   else if (preset_selector == RIGHT){
	lds R24,_preset_selector
	cpi R24,1
	brne L877
X534:
	.dbline 2952
	.dbline 2953
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 2954
; 	   	  *(presets + Preset_Offset - 3) = chC;
	ldi R24,67
	sts _presets+7-3,R24
	.dbline 2955
; 	   	  *(presets + Preset_Offset - 2) = chh;
	ldi R24,104
	sts _presets+7-2,R24
	.dbline 2956
; 	   	  *(presets + Preset_Offset - 1) = NO2;
	ldi R24,50
	sts _presets+7-1,R24
	.dbline 2957
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 2959
; 	   	  
; 		  *(InputSources + Audio_Offset + 5) = chC;
	ldi R24,67
	sts _InputSources+5,R24
	.dbline 2960
; 	   	  *(InputSources + Audio_Offset + 6) = chh;
	ldi R24,104
	sts _InputSources+6,R24
	.dbline 2961
; 	   	  *(InputSources + Audio_Offset + 7) = NO2;
	ldi R24,50
	sts _InputSources+7,R24
	.dbline 2962
; 	   	  }
	xjmp L838
L877:
	.dbline 2963
; 	   else if (preset_selector == LEFT_AND_RIGHT){
	lds R24,_preset_selector
	cpi R24,2
	brne L891
X535:
	.dbline 2963
	.dbline 2964
; 	      *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 2965
; 	   	  *(presets + Preset_Offset - 3) = NO1;
	ldi R24,49
	sts _presets+7-3,R24
	.dbline 2966
; 	   	  *(presets + Preset_Offset - 2) = F_SLASH;
	ldi R24,47
	sts _presets+7-2,R24
	.dbline 2967
; 	   	  *(presets + Preset_Offset - 1) = NO2;
	ldi R24,50
	sts _presets+7-1,R24
	.dbline 2968
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 2970
; 	   	  
; 		  *(InputSources + Audio_Offset + 5) = NO1;
	ldi R24,49
	sts _InputSources+5,R24
	.dbline 2971
; 	   	  *(InputSources + Audio_Offset + 6) = F_SLASH;
	ldi R24,47
	sts _InputSources+6,R24
	.dbline 2972
; 	   	  *(InputSources + Audio_Offset + 7) = NO2;
	ldi R24,50
	sts _InputSources+7,R24
	.dbline 2973
; 	   	  }
	xjmp L838
L891:
	.dbline 2974
; 	   else if (preset_selector == LEFT_PLUS_RIGHT){
	lds R24,_preset_selector
	cpi R24,3
	breq X579
	xjmp L838
X579:
X536:
	.dbline 2974
	.dbline 2975
; 	      *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 2976
; 	   	  *(presets + Preset_Offset - 3) = NO1;
	ldi R24,49
	sts _presets+7-3,R24
	.dbline 2977
; 	   	  *(presets + Preset_Offset - 2) = PLUS;
	ldi R24,43
	sts _presets+7-2,R24
	.dbline 2978
; 	   	  *(presets + Preset_Offset - 1) = NO2;
	ldi R24,50
	sts _presets+7-1,R24
	.dbline 2979
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 2981
; 	   	  
; 		  *(InputSources + Audio_Offset + 5) = NO1;
	ldi R24,49
	sts _InputSources+5,R24
	.dbline 2982
; 	   	  *(InputSources + Audio_Offset + 6) = PLUS;
	ldi R24,43
	sts _InputSources+6,R24
	.dbline 2983
; 	   	  *(InputSources + Audio_Offset + 7) = NO2;
	ldi R24,50
	sts _InputSources+7,R24
	.dbline 2984
; 	   	  }
	.dbline 2985
; 	   }
	xjmp L838
L837:
	.dbline 2986
;     else if (preset == chB){
	lds R24,_preset
	cpi R24,66
	breq X580
	xjmp L919
X580:
X537:
	.dbline 2986
	.dbline 2987
;  	   if ((source == SET2_AES75) || (source == SET3_AES75)){
	lds R16,_source
	cpi R16,16
	breq L923
X538:
	cpi R16,21
	brne L921
X539:
L923:
	.dbline 2987
	.dbline 2988
; 	   	  *(InputSources + Audio_Offset + 0) = NO7;
	ldi R24,55
	sts _InputSources,R24
	.dbline 2989
; 		  *(InputSources + Audio_Offset + 1) = NO5;
	ldi R24,53
	sts _InputSources+1,R24
	.dbline 2990
; 		  *(InputSources + Audio_Offset + 2) = OMEGA;
	ldi R24,18
	sts _InputSources+2,R24
	.dbline 2991
; 		  *(InputSources + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _InputSources+3,R24
	.dbline 2992
; 		  }
	xjmp L922
L921:
	.dbline 2993
; 	   else if ((source == SET2_AES110) || (source == SET3_AES110)){
	lds R16,_source
	cpi R16,17
	breq L929
X540:
	cpi R16,22
	brne L927
X541:
L929:
	.dbline 2993
	.dbline 2994
; 	   	  *(InputSources + Audio_Offset + 0) = NO1;
	ldi R24,49
	sts _InputSources,R24
	.dbline 2995
; 		  *(InputSources + Audio_Offset + 1) = NO1;
	sts _InputSources+1,R24
	.dbline 2996
; 		  *(InputSources + Audio_Offset + 2) = NO0;
	ldi R24,48
	sts _InputSources+2,R24
	.dbline 2997
; 		  *(InputSources + Audio_Offset + 3) = OMEGA;
	ldi R24,18
	sts _InputSources+3,R24
	.dbline 2998
; 		  }
	xjmp L928
L927:
	.dbline 2999
; 	   else if ((source == SET2_SDI12) || (source == SET3_SDI12)){
	lds R16,_source
	cpi R16,18
	breq L935
X542:
	cpi R16,23
	brne L933
X543:
L935:
	.dbline 2999
	.dbline 3000
; 	   	  *(InputSources + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _InputSources,R24
	.dbline 3001
; 		  *(InputSources + Audio_Offset + 1) = NO1;
	ldi R24,49
	sts _InputSources+1,R24
	.dbline 3002
; 		  *(InputSources + Audio_Offset + 2) = NO2;
	ldi R24,50
	sts _InputSources+2,R24
	.dbline 3003
; 		  *(InputSources + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _InputSources+3,R24
	.dbline 3004
; 	      }
	xjmp L934
L933:
	.dbline 3005
; 	   else if ((source == SET2_SDI34) || (source == SET3_SDI34)){
	lds R16,_source
	cpi R16,19
	breq L941
X544:
	cpi R16,24
	brne L939
X545:
L941:
	.dbline 3005
	.dbline 3006
; 	   	  *(InputSources + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _InputSources,R24
	.dbline 3007
; 		  *(InputSources + Audio_Offset + 1) = NO3;
	ldi R24,51
	sts _InputSources+1,R24
	.dbline 3008
; 		  *(InputSources + Audio_Offset + 2) = NO4;
	ldi R24,52
	sts _InputSources+2,R24
	.dbline 3009
; 		  *(InputSources + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _InputSources+3,R24
	.dbline 3010
; 	   	  }
L939:
L934:
L928:
L922:
	.dbline 3012
; 	   
; 	   if (preset_selector == LEFT){
	lds R2,_preset_selector
	tst R2
	brne L945
X546:
	.dbline 3012
	.dbline 3013
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 3014
; 	   	  *(presets + Preset_Offset - 3) = chC;
	ldi R24,67
	sts _presets+7-3,R24
	.dbline 3015
; 	   	  *(presets + Preset_Offset - 2) = chh;
	ldi R24,104
	sts _presets+7-2,R24
	.dbline 3016
; 	   	  *(presets + Preset_Offset - 1) = NO3;
	ldi R24,51
	sts _presets+7-1,R24
	.dbline 3017
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 3019
; 		  
; 		  *(InputSources + Audio_Offset + 5) = chC;
	ldi R24,67
	sts _InputSources+5,R24
	.dbline 3020
; 	   	  *(InputSources + Audio_Offset + 6) = chh;
	ldi R24,104
	sts _InputSources+6,R24
	.dbline 3021
; 	   	  *(InputSources + Audio_Offset + 7) = NO3;
	ldi R24,51
	sts _InputSources+7,R24
	.dbline 3022
; 	   	  }
	xjmp L920
L945:
	.dbline 3023
; 	   else if (preset_selector == RIGHT){
	lds R24,_preset_selector
	cpi R24,1
	brne L959
X547:
	.dbline 3023
	.dbline 3024
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 3025
; 	   	  *(presets + Preset_Offset - 3) = chC;
	ldi R24,67
	sts _presets+7-3,R24
	.dbline 3026
; 	   	  *(presets + Preset_Offset - 2) = chh;
	ldi R24,104
	sts _presets+7-2,R24
	.dbline 3027
; 	   	  *(presets + Preset_Offset - 1) = NO4;
	ldi R24,52
	sts _presets+7-1,R24
	.dbline 3028
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 3030
; 		  
; 		  *(InputSources + Audio_Offset + 5) = chC;
	ldi R24,67
	sts _InputSources+5,R24
	.dbline 3031
; 	   	  *(InputSources + Audio_Offset + 6) = chh;
	ldi R24,104
	sts _InputSources+6,R24
	.dbline 3032
; 	   	  *(InputSources + Audio_Offset + 7) = NO4;
	ldi R24,52
	sts _InputSources+7,R24
	.dbline 3033
; 	   	  }
	xjmp L920
L959:
	.dbline 3034
; 	   else if (preset_selector == LEFT_AND_RIGHT){
	lds R24,_preset_selector
	cpi R24,2
	brne L973
X548:
	.dbline 3034
	.dbline 3035
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 3036
; 	   	  *(presets + Preset_Offset - 3) = NO3;
	ldi R24,51
	sts _presets+7-3,R24
	.dbline 3037
; 	   	  *(presets + Preset_Offset - 2) = F_SLASH;
	ldi R24,47
	sts _presets+7-2,R24
	.dbline 3038
; 	   	  *(presets + Preset_Offset - 1) = NO4;
	ldi R24,52
	sts _presets+7-1,R24
	.dbline 3039
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 3041
; 		  
; 		  *(InputSources + Audio_Offset + 5) = NO3;
	ldi R24,51
	sts _InputSources+5,R24
	.dbline 3042
; 	   	  *(InputSources + Audio_Offset + 6) = F_SLASH;
	ldi R24,47
	sts _InputSources+6,R24
	.dbline 3043
; 	   	  *(InputSources + Audio_Offset + 7) = NO4;
	ldi R24,52
	sts _InputSources+7,R24
	.dbline 3044
; 	   	  }
	xjmp L920
L973:
	.dbline 3045
; 	   else if (preset_selector == LEFT_PLUS_RIGHT){
	lds R24,_preset_selector
	cpi R24,3
	breq X581
	xjmp L920
X581:
X549:
	.dbline 3045
	.dbline 3046
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 3047
; 	   	  *(presets + Preset_Offset - 3) = NO3;
	ldi R24,51
	sts _presets+7-3,R24
	.dbline 3048
; 	   	  *(presets + Preset_Offset - 2) = PLUS;
	ldi R24,43
	sts _presets+7-2,R24
	.dbline 3049
; 	   	  *(presets + Preset_Offset - 1) = NO4;
	ldi R24,52
	sts _presets+7-1,R24
	.dbline 3050
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 3052
; 		  
; 		  *(InputSources + Audio_Offset + 5) = NO3;
	ldi R24,51
	sts _InputSources+5,R24
	.dbline 3053
; 	   	  *(InputSources + Audio_Offset + 6) = PLUS;
	ldi R24,43
	sts _InputSources+6,R24
	.dbline 3054
; 	   	  *(InputSources + Audio_Offset + 7) = NO4;
	ldi R24,52
	sts _InputSources+7,R24
	.dbline 3055
; 	   	  }  
	.dbline 3056
; 	   }
	xjmp L920
L919:
	.dbline 3057
;     else if (preset == chC){
	lds R24,_preset
	cpi R24,67
	breq X582
	xjmp L1001
X582:
X550:
	.dbline 3057
	.dbline 3058
;  	   if ((source == SET2_AES75) || (source == SET3_AES75)){
	lds R16,_source
	cpi R16,16
	breq L1005
X551:
	cpi R16,21
	brne L1003
X552:
L1005:
	.dbline 3058
	.dbline 3059
; 	   	  *(InputSources + Audio_Offset + 0) = NO7;
	ldi R24,55
	sts _InputSources,R24
	.dbline 3060
; 		  *(InputSources + Audio_Offset + 1) = NO5;
	ldi R24,53
	sts _InputSources+1,R24
	.dbline 3061
; 		  *(InputSources + Audio_Offset + 2) = OMEGA;
	ldi R24,18
	sts _InputSources+2,R24
	.dbline 3062
; 		  *(InputSources + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _InputSources+3,R24
	.dbline 3063
; 		  }
	xjmp L1004
L1003:
	.dbline 3064
; 	   else if ((source == SET2_AES110) || (source == SET3_AES110)){
	lds R16,_source
	cpi R16,17
	breq L1011
X553:
	cpi R16,22
	brne L1009
X554:
L1011:
	.dbline 3064
	.dbline 3065
; 	   	  *(InputSources + Audio_Offset + 0) = NO1;
	ldi R24,49
	sts _InputSources,R24
	.dbline 3066
; 		  *(InputSources + Audio_Offset + 1) = NO1;
	sts _InputSources+1,R24
	.dbline 3067
; 		  *(InputSources + Audio_Offset + 2) = NO0;
	ldi R24,48
	sts _InputSources+2,R24
	.dbline 3068
; 		  *(InputSources + Audio_Offset + 3) = OMEGA;
	ldi R24,18
	sts _InputSources+3,R24
	.dbline 3069
; 		  }
	xjmp L1010
L1009:
	.dbline 3070
; 	   else if ((source == SET2_SDI12) || (source == SET3_SDI12)){
	lds R16,_source
	cpi R16,18
	breq L1017
X555:
	cpi R16,23
	brne L1015
X556:
L1017:
	.dbline 3070
	.dbline 3071
; 	   	  *(InputSources + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _InputSources,R24
	.dbline 3072
; 		  *(InputSources + Audio_Offset + 1) = NO1;
	ldi R24,49
	sts _InputSources+1,R24
	.dbline 3073
; 		  *(InputSources + Audio_Offset + 2) = NO2;
	ldi R24,50
	sts _InputSources+2,R24
	.dbline 3074
; 		  *(InputSources + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _InputSources+3,R24
	.dbline 3075
; 	      }
	xjmp L1016
L1015:
	.dbline 3076
; 	   else if ((source == SET2_SDI34) || (source == SET3_SDI34)){
	lds R16,_source
	cpi R16,19
	breq L1023
X557:
	cpi R16,24
	brne L1021
X558:
L1023:
	.dbline 3076
	.dbline 3077
; 	   	  *(InputSources + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _InputSources,R24
	.dbline 3078
; 		  *(InputSources + Audio_Offset + 1) = NO3;
	ldi R24,51
	sts _InputSources+1,R24
	.dbline 3079
; 		  *(InputSources + Audio_Offset + 2) = NO4;
	ldi R24,52
	sts _InputSources+2,R24
	.dbline 3080
; 		  *(InputSources + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _InputSources+3,R24
	.dbline 3081
; 	   	  }
L1021:
L1016:
L1010:
L1004:
	.dbline 3083
; 		  
; 	   if (preset_selector == LEFT){
	lds R2,_preset_selector
	tst R2
	brne L1027
X559:
	.dbline 3083
	.dbline 3084
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 3085
; 	   	  *(presets + Preset_Offset - 3) = chC;
	ldi R24,67
	sts _presets+7-3,R24
	.dbline 3086
; 	   	  *(presets + Preset_Offset - 2) = chh;
	ldi R24,104
	sts _presets+7-2,R24
	.dbline 3087
; 	   	  *(presets + Preset_Offset - 1) = NO5;
	ldi R24,53
	sts _presets+7-1,R24
	.dbline 3088
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 3090
; 	   	  
; 		  *(InputSources + Audio_Offset + 5) = chC;
	ldi R24,67
	sts _InputSources+5,R24
	.dbline 3091
; 	   	  *(InputSources + Audio_Offset + 6) = chh;
	ldi R24,104
	sts _InputSources+6,R24
	.dbline 3092
; 	   	  *(InputSources + Audio_Offset + 7) = NO5;
	ldi R24,53
	sts _InputSources+7,R24
	.dbline 3093
; 	   	  }
	xjmp L1002
L1027:
	.dbline 3094
; 	   else if (preset_selector == RIGHT){
	lds R24,_preset_selector
	cpi R24,1
	brne L1041
X560:
	.dbline 3094
	.dbline 3095
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 3096
; 	   	  *(presets + Preset_Offset - 3) = chC;
	ldi R24,67
	sts _presets+7-3,R24
	.dbline 3097
; 	   	  *(presets + Preset_Offset - 2) = chh;
	ldi R24,104
	sts _presets+7-2,R24
	.dbline 3098
; 	   	  *(presets + Preset_Offset - 1) = NO6;
	ldi R24,54
	sts _presets+7-1,R24
	.dbline 3099
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 3101
; 	   	  
; 		  *(InputSources + Audio_Offset + 5) = chC;
	ldi R24,67
	sts _InputSources+5,R24
	.dbline 3102
; 	   	  *(InputSources + Audio_Offset + 6) = chh;
	ldi R24,104
	sts _InputSources+6,R24
	.dbline 3103
; 	   	  *(InputSources + Audio_Offset + 7) = NO6;
	ldi R24,54
	sts _InputSources+7,R24
	.dbline 3104
; 	   	  }
	xjmp L1002
L1041:
	.dbline 3105
; 	   else if (preset_selector == LEFT_AND_RIGHT){
	lds R24,_preset_selector
	cpi R24,2
	brne L1055
X561:
	.dbline 3105
	.dbline 3106
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 3107
; 	   	  *(presets + Preset_Offset - 3) = NO5;
	ldi R24,53
	sts _presets+7-3,R24
	.dbline 3108
; 	   	  *(presets + Preset_Offset - 2) = F_SLASH;
	ldi R24,47
	sts _presets+7-2,R24
	.dbline 3109
; 	   	  *(presets + Preset_Offset - 1) = NO6;
	ldi R24,54
	sts _presets+7-1,R24
	.dbline 3110
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 3112
; 	   	  
; 		  *(InputSources + Audio_Offset + 5) = NO5;
	ldi R24,53
	sts _InputSources+5,R24
	.dbline 3113
; 	   	  *(InputSources + Audio_Offset + 6) = F_SLASH;
	ldi R24,47
	sts _InputSources+6,R24
	.dbline 3114
; 	   	  *(InputSources + Audio_Offset + 7) = NO6;
	ldi R24,54
	sts _InputSources+7,R24
	.dbline 3115
; 	   	  }
	xjmp L1002
L1055:
	.dbline 3116
; 		else if (preset_selector == LEFT_PLUS_RIGHT){
	lds R24,_preset_selector
	cpi R24,3
	breq X583
	xjmp L1002
X583:
X562:
	.dbline 3116
	.dbline 3117
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 3118
; 	   	  *(presets + Preset_Offset - 3) = NO5;
	ldi R24,53
	sts _presets+7-3,R24
	.dbline 3119
; 	   	  *(presets + Preset_Offset - 2) = PLUS;
	ldi R24,43
	sts _presets+7-2,R24
	.dbline 3120
; 	   	  *(presets + Preset_Offset - 1) = NO6;
	ldi R24,54
	sts _presets+7-1,R24
	.dbline 3121
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 3123
; 	   	  
; 		  *(InputSources + Audio_Offset + 5) = NO5;
	ldi R24,53
	sts _InputSources+5,R24
	.dbline 3124
; 	   	  *(InputSources + Audio_Offset + 6) = PLUS;
	ldi R24,43
	sts _InputSources+6,R24
	.dbline 3125
; 	   	  *(InputSources + Audio_Offset + 7) = NO6;
	ldi R24,54
	sts _InputSources+7,R24
	.dbline 3126
; 	   	  }
	.dbline 3127
; 		}
	xjmp L1002
L1001:
	.dbline 3128
;     else if (preset == chD){
	lds R24,_preset
	cpi R24,68
	breq X584
	xjmp L1083
X584:
X563:
	.dbline 3128
	.dbline 3129
;  	   if ((source == SET2_AES75) || (source == SET3_AES75)){
	lds R16,_source
	cpi R16,16
	breq L1087
X564:
	cpi R16,21
	brne L1085
X565:
L1087:
	.dbline 3129
	.dbline 3130
; 	   	  *(InputSources + Audio_Offset + 0) = NO7;
	ldi R24,55
	sts _InputSources,R24
	.dbline 3131
; 		  *(InputSources + Audio_Offset + 1) = NO5;
	ldi R24,53
	sts _InputSources+1,R24
	.dbline 3132
; 		  *(InputSources + Audio_Offset + 2) = OMEGA;
	ldi R24,18
	sts _InputSources+2,R24
	.dbline 3133
; 		  *(InputSources + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _InputSources+3,R24
	.dbline 3134
; 		  }
	xjmp L1086
L1085:
	.dbline 3135
; 	   else if ((source == SET2_AES110) || (source == SET3_AES110)){
	lds R16,_source
	cpi R16,17
	breq L1093
X566:
	cpi R16,22
	brne L1091
X567:
L1093:
	.dbline 3135
	.dbline 3136
; 	   	  *(InputSources + Audio_Offset + 0) = NO1;
	ldi R24,49
	sts _InputSources,R24
	.dbline 3137
; 		  *(InputSources + Audio_Offset + 1) = NO1;
	sts _InputSources+1,R24
	.dbline 3138
; 		  *(InputSources + Audio_Offset + 2) = NO0;
	ldi R24,48
	sts _InputSources+2,R24
	.dbline 3139
; 		  *(InputSources + Audio_Offset + 3) = OMEGA;
	ldi R24,18
	sts _InputSources+3,R24
	.dbline 3140
; 		  }
	xjmp L1092
L1091:
	.dbline 3141
; 	   else if ((source == SET2_SDI12) || (source == SET3_SDI12)){
	lds R16,_source
	cpi R16,18
	breq L1099
X568:
	cpi R16,23
	brne L1097
X569:
L1099:
	.dbline 3141
	.dbline 3142
; 	   	  *(InputSources + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _InputSources,R24
	.dbline 3143
; 		  *(InputSources + Audio_Offset + 1) = NO1;
	ldi R24,49
	sts _InputSources+1,R24
	.dbline 3144
; 		  *(InputSources + Audio_Offset + 2) = NO2;
	ldi R24,50
	sts _InputSources+2,R24
	.dbline 3145
; 		  *(InputSources + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _InputSources+3,R24
	.dbline 3146
; 	      }
	xjmp L1098
L1097:
	.dbline 3147
; 	   else if ((source == SET2_SDI34) || (source == SET3_SDI34)){
	lds R16,_source
	cpi R16,19
	breq L1105
X570:
	cpi R16,24
	brne L1103
X571:
L1105:
	.dbline 3147
	.dbline 3148
; 	   	  *(InputSources + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _InputSources,R24
	.dbline 3149
; 		  *(InputSources + Audio_Offset + 1) = NO3;
	ldi R24,51
	sts _InputSources+1,R24
	.dbline 3150
; 		  *(InputSources + Audio_Offset + 2) = NO4;
	ldi R24,52
	sts _InputSources+2,R24
	.dbline 3151
; 		  *(InputSources + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _InputSources+3,R24
	.dbline 3152
; 	   	  }
L1103:
L1098:
L1092:
L1086:
	.dbline 3154
; 		  
; 	   if (preset_selector == LEFT){
	lds R2,_preset_selector
	tst R2
	brne L1109
X572:
	.dbline 3154
	.dbline 3155
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 3156
; 	   	  *(presets + Preset_Offset - 3) = chC;
	ldi R24,67
	sts _presets+7-3,R24
	.dbline 3157
; 	   	  *(presets + Preset_Offset - 2) = chh;
	ldi R24,104
	sts _presets+7-2,R24
	.dbline 3158
; 	   	  *(presets + Preset_Offset - 1) = NO7;
	ldi R24,55
	sts _presets+7-1,R24
	.dbline 3159
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 3161
; 	   	  
; 		  *(InputSources + Audio_Offset + 5) = chC;
	ldi R24,67
	sts _InputSources+5,R24
	.dbline 3162
; 	   	  *(InputSources + Audio_Offset + 6) = chh;
	ldi R24,104
	sts _InputSources+6,R24
	.dbline 3163
; 	   	  *(InputSources + Audio_Offset + 7) = NO7;
	ldi R24,55
	sts _InputSources+7,R24
	.dbline 3164
; 	   	  }
L1109:
	.dbline 3165
; 	   if (preset_selector == RIGHT){
	lds R24,_preset_selector
	cpi R24,1
	brne L1123
X573:
	.dbline 3165
	.dbline 3166
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 3167
; 	   	  *(presets + Preset_Offset - 3) = chC;
	ldi R24,67
	sts _presets+7-3,R24
	.dbline 3168
; 	   	  *(presets + Preset_Offset - 2) = chh;
	ldi R24,104
	sts _presets+7-2,R24
	.dbline 3169
; 	   	  *(presets + Preset_Offset - 1) = NO8;
	ldi R24,56
	sts _presets+7-1,R24
	.dbline 3170
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 3172
; 	   	  
; 		  *(InputSources + Audio_Offset + 5) = chC;
	ldi R24,67
	sts _InputSources+5,R24
	.dbline 3173
; 	   	  *(InputSources + Audio_Offset + 6) = chh;
	ldi R24,104
	sts _InputSources+6,R24
	.dbline 3174
; 	   	  *(InputSources + Audio_Offset + 7) = NO8;
	ldi R24,56
	sts _InputSources+7,R24
	.dbline 3175
; 	   	  }
L1123:
	.dbline 3176
; 	   if (preset_selector == LEFT_AND_RIGHT){
	lds R24,_preset_selector
	cpi R24,2
	brne L1137
X574:
	.dbline 3176
	.dbline 3177
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 3178
; 	   	  *(presets + Preset_Offset - 3) = NO7;
	ldi R24,55
	sts _presets+7-3,R24
	.dbline 3179
; 	   	  *(presets + Preset_Offset - 2) = F_SLASH;
	ldi R24,47
	sts _presets+7-2,R24
	.dbline 3180
; 	   	  *(presets + Preset_Offset - 1) = NO8;
	ldi R24,56
	sts _presets+7-1,R24
	.dbline 3181
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 3183
; 	   	  
; 		  *(InputSources + Audio_Offset + 5) = NO7;
	ldi R24,55
	sts _InputSources+5,R24
	.dbline 3184
; 	   	  *(InputSources + Audio_Offset + 6) = F_SLASH;
	ldi R24,47
	sts _InputSources+6,R24
	.dbline 3185
; 	   	  *(InputSources + Audio_Offset + 7) = NO8;
	ldi R24,56
	sts _InputSources+7,R24
	.dbline 3186
; 	   	  }
L1137:
	.dbline 3187
; 		if (preset_selector == LEFT_PLUS_RIGHT){
	lds R24,_preset_selector
	cpi R24,3
	brne L1151
X575:
	.dbline 3187
	.dbline 3188
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 3189
; 	   	  *(presets + Preset_Offset - 3) = NO7;
	ldi R24,55
	sts _presets+7-3,R24
	.dbline 3190
; 	   	  *(presets + Preset_Offset - 2) = PLUS;
	ldi R24,43
	sts _presets+7-2,R24
	.dbline 3191
; 	   	  *(presets + Preset_Offset - 1) = NO8;
	ldi R24,56
	sts _presets+7-1,R24
	.dbline 3192
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 3194
; 	   	  
; 		  *(InputSources + Audio_Offset + 5) = NO7;
	ldi R24,55
	sts _InputSources+5,R24
	.dbline 3195
; 	   	  *(InputSources + Audio_Offset + 6) = PLUS;
	ldi R24,43
	sts _InputSources+6,R24
	.dbline 3196
; 	   	  *(InputSources + Audio_Offset + 7) = NO8;
	ldi R24,56
	sts _InputSources+7,R24
	.dbline 3197
; 	   	  }
L1151:
	.dbline 3198
; 	}
L1083:
L1002:
L920:
L838:
L761:
	.dbline -2
L727:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e MODE5_INPUT_SOURCES _MODE5_INPUT_SOURCES fV
	.even
_MODE5_INPUT_SOURCES::
	.dbline -1
	.dbline 3203
; }
; 
; /************************************************************/
; void MODE5_INPUT_SOURCES(void)
; {
	.dbline 3205
; // if (source == SET1_AES75){
;   if ((source == SET1_AES75) || (source == SET2_AES75) || (source == SET3_AES75)){
	lds R2,_source
	mov R24,R2
	cpi R24,11
	breq L1169
X585:
	cpi R24,16
	breq L1169
X586:
	cpi R24,21
	brne L1166
X587:
L1169:
	.dbline 3205
	.dbline 3206
;  	*(InputSources + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _InputSources,R24
	.dbline 3207
; 	*(InputSources + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _InputSources+1,R24
	.dbline 3208
; 	*(InputSources + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _InputSources+2,R24
	.dbline 3209
;  	if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1172
X588:
	.dbline 3210
; 	   *(InputSources + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _InputSources+3,R24
L1172:
	.dbline 3211
; 	if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1175
X589:
	.dbline 3212
; 	   *(InputSources + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _InputSources+3,R24
L1175:
	.dbline 3213
; 	if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1178
X590:
	.dbline 3214
; 	   *(InputSources + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _InputSources+3,R24
L1178:
	.dbline 3216
; 	
; 	*(InputSources + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _InputSources+4,R24
	.dbline 3217
; 	*(InputSources + Audio_Offset + 5) = NO7;
	ldi R24,55
	sts _InputSources+5,R24
	.dbline 3218
; 	*(InputSources + Audio_Offset + 6) = NO5;
	ldi R24,53
	sts _InputSources+6,R24
	.dbline 3219
;  	*(InputSources + Audio_Offset + 7) = OMEGA;
	ldi R24,18
	sts _InputSources+7,R24
	.dbline 3220
; 	}
	xjmp L1167
L1166:
	.dbline 3234
;  
; // else if ((source == SET2_AES75) || (source == SET3_AES75)){
; //    if (mode5_setup == SET2)
; //		*(InputSources + Audio_Offset + 0) = NO2;
; //	else if (mode5_setup == SET3)
; //		*(InputSources + Audio_Offset + 0) = NO3;
; 	
; //	*(InputSources + Audio_Offset + 1) = NO7;
; //	*(InputSources + Audio_Offset + 2) = NO5;
; // 	*(InputSources + Audio_Offset + 3) = OMEGA;
; //	}
;  
; // else if (source == SET1_AES110){
;   else if ((source == SET1_AES110) || (source == SET2_AES110) || (source == SET3_AES110)){
	lds R2,_source
	mov R24,R2
	cpi R24,12
	breq L1188
X591:
	cpi R24,17
	breq L1188
X592:
	cpi R24,22
	brne L1185
X593:
L1188:
	.dbline 3234
	.dbline 3235
;  	*(InputSources + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _InputSources,R24
	.dbline 3236
; 	*(InputSources + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _InputSources+1,R24
	.dbline 3237
; 	*(InputSources + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _InputSources+2,R24
	.dbline 3238
; 	if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1191
X594:
	.dbline 3239
; 	   *(InputSources + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _InputSources+3,R24
L1191:
	.dbline 3240
; 	if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1194
X595:
	.dbline 3241
; 	   *(InputSources + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _InputSources+3,R24
L1194:
	.dbline 3242
; 	if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1197
X596:
	.dbline 3243
; 	   *(InputSources + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _InputSources+3,R24
L1197:
	.dbline 3245
; 	
; 	*(InputSources + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _InputSources+4,R24
	.dbline 3246
; 	*(InputSources + Audio_Offset + 5) = NO1;
	ldi R24,49
	sts _InputSources+5,R24
	.dbline 3247
; 	*(InputSources + Audio_Offset + 6) = NO1;
	sts _InputSources+6,R24
	.dbline 3248
; 	*(InputSources + Audio_Offset + 7) = NO0;
	ldi R24,48
	sts _InputSources+7,R24
	.dbline 3249
; 	}
	xjmp L1186
L1185:
	.dbline 3264
;  
; // else if ((source == SET2_AES110) || (source == SET3_AES110)){
; // 	if (mode5_setup == SET2)
; //		*(InputSources + Audio_Offset + 0) = NO2;
; //	else if (mode5_setup == SET3)
; //		*(InputSources + Audio_Offset + 0) = NO3;
; 	
; //	*(InputSources + Audio_Offset + 1) = NO1;
; //	*(InputSources + Audio_Offset + 2) = NO1;
; //	*(InputSources + Audio_Offset + 3) = NO0;
; //  //*(InputSources + Audio_Offset + 3) = OMEGA;
; //	}
;  
;  //else if (source == SET1_ANALOG){
;  else if ((source == SET1_ANALOG) || (source == SET2_ANALOG) || (source == SET3_ANALOG)){
	lds R16,_source
	cpi R16,10
	breq L1207
X597:
	cpi R16,15
	breq L1207
X598:
	cpi R16,20
	brne L1204
X599:
L1207:
	.dbline 3264
	.dbline 3265
;  	*(InputSources + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _InputSources,R24
	.dbline 3266
; 	*(InputSources + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _InputSources+1,R24
	.dbline 3267
; 	*(InputSources + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _InputSources+2,R24
	.dbline 3268
;  	if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1210
X600:
	.dbline 3269
; 	   *(InputSources + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _InputSources+3,R24
L1210:
	.dbline 3270
; 	if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1213
X601:
	.dbline 3271
; 	   *(InputSources + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _InputSources+3,R24
L1213:
	.dbline 3272
; 	if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1216
X602:
	.dbline 3273
; 	   *(InputSources + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _InputSources+3,R24
L1216:
	.dbline 3275
; 	
; 	*(InputSources + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _InputSources+4,R24
	.dbline 3276
; 	*(InputSources + Audio_Offset + 5) = chA;
	ldi R24,65
	sts _InputSources+5,R24
	.dbline 3277
; 	*(InputSources + Audio_Offset + 6) = chL;
	ldi R24,76
	sts _InputSources+6,R24
	.dbline 3278
;  	*(InputSources + Audio_Offset + 7) = chG;
	ldi R24,71
	sts _InputSources+7,R24
	.dbline 3279
; 	}
	xjmp L1205
L1204:
	.dbline 3294
; 	
; // else if ((source == SET2_ANALOG) || (source == SET3_ANALOG)){
; // 	if (mode5_setup == SET2)
; //		*(InputSources + Audio_Offset + 0) = NO2;
; //	else if (mode5_setup == SET3)
; //		*(InputSources + Audio_Offset + 0) = NO3;
; 	
; //	//*(InputSources + Audio_Offset + 0) = chA;
; //	*(InputSources + Audio_Offset + 1) = chA;
; //	*(InputSources + Audio_Offset + 2) = chL;
; // 	*(InputSources + Audio_Offset + 3) = chG;
; //	}
;  
;  //else if (source == SET1_SDI12){
;  else if ((source == SET1_SDI12) || (source == SET2_SDI12) || (source == SET3_SDI12)){
	lds R16,_source
	cpi R16,13
	breq L1226
X603:
	cpi R16,18
	breq L1226
X604:
	cpi R16,23
	breq X625
	xjmp L1223
X625:
X605:
L1226:
	.dbline 3294
	.dbline 3295
;  	if (HD_SD == SD){
	lds R24,_HD_SD
	cpi R24,1
	brne L1227
X606:
	.dbline 3295
	.dbline 3296
; 	   	  *(InputSources + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _InputSources,R24
	.dbline 3297
; 		  *(InputSources + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _InputSources+1,R24
	.dbline 3298
; 	   	  *(InputSources + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _InputSources+2,R24
	.dbline 3299
;  	   	  if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1231
X607:
	.dbline 3300
; 	   	  	 *(InputSources + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _InputSources+3,R24
L1231:
	.dbline 3301
; 		  if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1234
X608:
	.dbline 3302
; 	   	  	 *(InputSources + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _InputSources+3,R24
L1234:
	.dbline 3303
; 		  if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1237
X609:
	.dbline 3304
; 	   	  	 *(InputSources + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _InputSources+3,R24
L1237:
	.dbline 3306
; 		  
; 		  *(InputSources + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _InputSources+4,R24
	.dbline 3307
; 		  *(InputSources + Audio_Offset + 5) = chS;
	ldi R24,83
	sts _InputSources+5,R24
	.dbline 3308
; 	   	  *(InputSources + Audio_Offset + 6) = NO1;
	ldi R24,49
	sts _InputSources+6,R24
	.dbline 3309
;  	   	  *(InputSources + Audio_Offset + 7) = NO2;
	ldi R24,50
	sts _InputSources+7,R24
	.dbline 3310
; 	   	  }
	xjmp L1224
L1227:
	.dbline 3311
; 	else if (HD_SD == HD){
	lds R2,_HD_SD
	tst R2
	breq X626
	xjmp L1224
X626:
X610:
	.dbline 3311
	.dbline 3312
; 	      *(InputSources + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _InputSources,R24
	.dbline 3313
; 		  *(InputSources + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _InputSources+1,R24
	.dbline 3314
; 	   	  *(InputSources + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _InputSources+2,R24
	.dbline 3315
;  	   	  if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1248
X611:
	.dbline 3316
; 	   	  	 *(InputSources + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _InputSources+3,R24
L1248:
	.dbline 3317
; 		  if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1251
X612:
	.dbline 3318
; 	   	  	 *(InputSources + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _InputSources+3,R24
L1251:
	.dbline 3319
; 		  if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1254
X613:
	.dbline 3320
; 	   	  	 *(InputSources + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _InputSources+3,R24
L1254:
	.dbline 3322
; 	   	  
; 		  *(InputSources + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _InputSources+4,R24
	.dbline 3323
; 		  *(InputSources + Audio_Offset + 5) = chH;
	ldi R24,72
	sts _InputSources+5,R24
	.dbline 3324
; 	   	  *(InputSources + Audio_Offset + 6) = NO1;
	ldi R24,49
	sts _InputSources+6,R24
	.dbline 3325
;  	   	  *(InputSources + Audio_Offset + 7) = NO2;
	ldi R24,50
	sts _InputSources+7,R24
	.dbline 3326
; 	   	  }
	.dbline 3327
; 	}
	xjmp L1224
L1223:
	.dbline 3370
;  
; // else if ((source == SET2_SDI12) || (source == SET3_SDI12)){
; // 	if ((input & PRESET_MASK) == 0){
; //	   if (HD_SD == SD){
; //	   	  if (mode5_setup == SET2)
; //		  	   *(InputSources + Audio_Offset + 0) = NO2;
; //		  else if (mode5_setup == SET3)
; //		  	   *(InputSources + Audio_Offset + 0) = NO3;
; 	
; //		  *(InputSources + Audio_Offset + 1) = chS;
; //	   	  *(InputSources + Audio_Offset + 2) = chD;
; //	   	  *(InputSources + Audio_Offset + 3) = SPACE;
; //	   	  }
; //	   else if (HD_SD == HD){
; //	      if (mode5_setup == SET2)
; //		  	   *(InputSources + Audio_Offset + 0) = NO2;
; //		  else if (mode5_setup == SET3)
; //		  	   *(InputSources + Audio_Offset + 0) = NO3;
; 	
; //		  //*(InputSources + Audio_Offset + 0) = SPACE;
; //	   	  *(InputSources + Audio_Offset + 1) = chH;
; //	   	  *(InputSources + Audio_Offset + 2) = chD;
; //	   	  *(InputSources + Audio_Offset + 3) = SPACE;
; //	   	  }
; //	}
; //	else{
; //	   if (HD_SD == SD){
; //		  *(InputSources + Audio_Offset + 0) = chS;
; //	   	  *(InputSources + Audio_Offset + 1) = NO1;
; //	   	  *(InputSources + Audio_Offset + 2) = DASH;
; // 	   	  *(InputSources + Audio_Offset + 3) = NO4;
; //	   	  }
; //	   else if (HD_SD == HD){
; //	      *(InputSources + Audio_Offset + 0) = chH;
; //	   	  *(InputSources + Audio_Offset + 1) = NO1;
; //	   	  *(InputSources + Audio_Offset + 2) = DASH;
; // 	   	  *(InputSources + Audio_Offset + 3) = NO4;
; //	   	  }
; //	   }
; //	}
;  
;  //else if (source == SET1_SDI34){
;  else if ((source == SET1_SDI34) || (source == SET2_SDI34) || (source == SET3_SDI34)){
	lds R16,_source
	cpi R16,14
	breq L1264
X614:
	cpi R16,19
	breq L1264
X615:
	cpi R16,24
	breq X627
	xjmp L1261
X627:
X616:
L1264:
	.dbline 3370
	.dbline 3371
;  	if (HD_SD == SD){
	lds R24,_HD_SD
	cpi R24,1
	brne L1265
X617:
	.dbline 3371
	.dbline 3372
; 	   	  *(InputSources + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _InputSources,R24
	.dbline 3373
; 		  *(InputSources + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _InputSources+1,R24
	.dbline 3374
; 	   	  *(InputSources + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _InputSources+2,R24
	.dbline 3375
;  	   	  if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1269
X618:
	.dbline 3376
; 	   	  	 *(InputSources + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _InputSources+3,R24
L1269:
	.dbline 3377
; 		  if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1272
X619:
	.dbline 3378
; 	   	  	 *(InputSources + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _InputSources+3,R24
L1272:
	.dbline 3379
; 		  if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1275
X620:
	.dbline 3380
; 	   	  	 *(InputSources + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _InputSources+3,R24
L1275:
	.dbline 3382
; 		  
; 		  *(InputSources + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _InputSources+4,R24
	.dbline 3383
; 		  *(InputSources + Audio_Offset + 5) = chS;
	ldi R24,83
	sts _InputSources+5,R24
	.dbline 3384
; 	   	  *(InputSources + Audio_Offset + 6) = NO3;
	ldi R24,51
	sts _InputSources+6,R24
	.dbline 3385
;  	   	  *(InputSources + Audio_Offset + 7) = NO4;
	ldi R24,52
	sts _InputSources+7,R24
	.dbline 3386
; 	   	  }
	xjmp L1266
L1265:
	.dbline 3387
; 	else if (HD_SD == HD){
	lds R2,_HD_SD
	tst R2
	brne L1282
X621:
	.dbline 3387
	.dbline 3388
; 	      *(InputSources + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _InputSources,R24
	.dbline 3389
; 		  *(InputSources + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _InputSources+1,R24
	.dbline 3390
; 	   	  *(InputSources + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _InputSources+2,R24
	.dbline 3391
;  	   	  if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1286
X622:
	.dbline 3392
; 	   	  	 *(InputSources + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _InputSources+3,R24
L1286:
	.dbline 3393
; 		  if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1289
X623:
	.dbline 3394
; 	   	  	 *(InputSources + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _InputSources+3,R24
L1289:
	.dbline 3395
; 		  if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1292
X624:
	.dbline 3396
; 	   	  	 *(InputSources + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _InputSources+3,R24
L1292:
	.dbline 3398
; 		  
; 		  *(InputSources + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _InputSources+4,R24
	.dbline 3399
; 		  *(InputSources + Audio_Offset + 5) = chH;
	ldi R24,72
	sts _InputSources+5,R24
	.dbline 3400
; 	   	  *(InputSources + Audio_Offset + 6) = NO3;
	ldi R24,51
	sts _InputSources+6,R24
	.dbline 3401
;  	   	  *(InputSources + Audio_Offset + 7) = NO4;
	ldi R24,52
	sts _InputSources+7,R24
	.dbline 3402
; 	   	  }
L1282:
L1266:
	.dbline 3403
; 	}
L1261:
L1224:
L1205:
L1186:
L1167:
	.dbline -2
L1165:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e MODE5_AUDIO_SOURCE _MODE5_AUDIO_SOURCE fV
;           temp -> R20
;  audio_source2 -> R22
	.even
_MODE5_AUDIO_SOURCE::
	st -y,R20
	st -y,R22
	mov R22,R16
	.dbline -1
	.dbline 3448
;  
; // else if ((source == SET2_SDI34) || (source == SET3_SDI34)){
; // 	if ((input & PRESET_MASK) == 0){
; //	   if (HD_SD == SD){
; //	   	  if (mode5_setup == SET2)
; //		  	   *(InputSources + Audio_Offset + 0) = NO2;
; //		  else if (mode5_setup == SET3)
; //		  	   *(InputSources + Audio_Offset + 0) = NO3;
; 	
; //		  //*(InputSources + Audio_Offset + 0) = SPACE;
; //	   	  *(InputSources + Audio_Offset + 1) = chS;
; //	   	  *(InputSources + Audio_Offset + 2) = chD;
; // 	   	  *(InputSources + Audio_Offset + 3) = SPACE;
; //	   	  }
; //	   else if (HD_SD == HD){
; //	      if (mode5_setup == SET2)
; //		  	   *(InputSources + Audio_Offset + 0) = NO2;
; //		  else if (mode5_setup == SET3)
; //		  	   *(InputSources + Audio_Offset + 0) = NO3;
; 	
; //		  //*(InputSources + Audio_Offset + 0) = SPACE;
; //	   	  *(InputSources + Audio_Offset + 1) = chH;
; //	   	  *(InputSources + Audio_Offset + 2) = chD;
; //	   	  *(InputSources + Audio_Offset + 3) = SPACE;
; //	   	  }
; //	   }
; //	else{
; //	   if (HD_SD == SD){
; //	   	  *(InputSources + Audio_Offset + 0) = chS;
; //	   	  *(InputSources + Audio_Offset + 1) = NO5;
; //	   	  *(InputSources + Audio_Offset + 2) = DASH;
; //	   	  *(InputSources + Audio_Offset + 3) = NO8;
; //	   	  }
; //	   else if (HD_SD == HD){
; //	   	  *(InputSources + Audio_Offset + 0) = chH;
; //	   	  *(InputSources + Audio_Offset + 1) = NO5;
; //	   	  *(InputSources + Audio_Offset + 2) = DASH;
; //	   	  *(InputSources + Audio_Offset + 3) = NO8;
; //	   	  }
; //	   }
; //	}
; }
; /*************************************************************/
; void MODE5_AUDIO_SOURCE(unsigned char audio_source2)
; {
	.dbline 3472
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
	.dbline 3477
; 		//input = MODE5_SOURCE_CHANGE(mode5_input_source); // the input source has changed use analog information
; 			  
; 		
; 		//case ANALOG:
; 		if ((audio_source2 == SET1_ANALOG) || (audio_source2 == SET2_ANALOG) || (audio_source2 == SET3_ANALOG)){
	cpi R22,10
	breq L1303
X628:
	cpi R22,15
	breq L1303
X629:
	cpi R22,20
	breq X690
	xjmp L1300
X690:
X630:
L1303:
	.dbline 3477
	.dbline 3478
; 		  	 if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1304
X631:
	.dbline 3479
; 				 	*(line2 + Audio_Offset + 0) = NO1;
	ldi R24,49
	sts _line2,R24
	xjmp L1305
L1304:
	.dbline 3480
; 			 else if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1306
X632:
	.dbline 3481
; 				 	*(line2 + Audio_Offset + 0) = NO2;
	ldi R24,50
	sts _line2,R24
	xjmp L1307
L1306:
	.dbline 3482
; 			 else if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1308
X633:
	.dbline 3483
; 				 	*(line2 + Audio_Offset + 0) = NO3;
	ldi R24,51
	sts _line2,R24
L1308:
L1307:
L1305:
	.dbline 3485
; 			 
; 			 *(line2 + Audio_Offset + 1) = SPACE;
	ldi R24,32
	sts _line2+1,R24
	.dbline 3486
; 			 *(line2 + Audio_Offset + 2) = chA;
	ldi R24,65
	sts _line2+2,R24
	.dbline 3487
; 		  	 *(line2 + Audio_Offset + 3) = chn;
	ldi R24,110
	sts _line2+3,R24
	.dbline 3488
; 		  	 *(line2 + Audio_Offset + 4) = cha;
	ldi R24,97
	sts _line2+4,R24
	.dbline 3489
; 		  	 *(line2 + Audio_Offset + 5) = chl;
	ldi R24,108
	sts _line2+5,R24
	.dbline 3490
; 		  	 *(line2 + Audio_Offset + 6) = cho;
	ldi R24,111
	sts _line2+6,R24
	.dbline 3491
; 		  	 *(line2 + Audio_Offset + 7) = chg;
	ldi R24,103
	sts _line2+7,R24
	.dbline 3497
; 		  	 //*(line2 + Audio_Offset + 7) = SPACE;
; 		  	  
; //			  if ((mode != MODE3) && (mode != MODE4))
; //			  	 input = preset_tally | SOURCE_CHANGE(analog_input_source); // the input source has changed use aes75 information
; 			  
; 			  temp = input;
	lds R20,_input
	.dbline 3498
; 			  temp &= ~0xA9;
	andi R20,86
	.dbline 3500
; 			  
; 			  if (temp == 0x02)
	cpi R20,2
	brne L1317
X634:
	.dbline 3501
; 			  	input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	xjmp L1301
L1317:
	.dbline 3502
; 			  else if (temp == 0x04)
	cpi R20,4
	brne L1319
X635:
	.dbline 3503
; 			   	input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	xjmp L1301
L1319:
	.dbline 3504
; 			  else if (temp == 0x10)
	cpi R20,16
	brne L1321
X636:
	.dbline 3505
; 			   	input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	xjmp L1301
L1321:
	.dbline 3506
; 			  else if (temp == 0x40)
	cpi R20,64
	breq X691
	xjmp L1301
X691:
X637:
	.dbline 3507
; 			   	input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 3508
; 			  }
	xjmp L1301
L1300:
	.dbline 3512
; 			  //break;
; 					  
; 		//case AES75:
; 		else if ((audio_source2 == SET1_AES75) || (audio_source2 == SET2_AES75) || (audio_source2 == SET3_AES75)){
	cpi R22,11
	breq L1328
X638:
	cpi R22,16
	breq L1328
X639:
	cpi R22,21
	breq X692
	xjmp L1325
X692:
X640:
L1328:
	.dbline 3512
	.dbline 3513
; 			  if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1329
X641:
	.dbline 3514
; 				 	*(line2 + Audio_Offset + 0) = NO1;
	ldi R24,49
	sts _line2,R24
	xjmp L1330
L1329:
	.dbline 3515
; 			  else if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1331
X642:
	.dbline 3516
; 				 	*(line2 + Audio_Offset + 0) = NO2;
	ldi R24,50
	sts _line2,R24
	xjmp L1332
L1331:
	.dbline 3517
; 			  else if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1333
X643:
	.dbline 3518
; 				 	*(line2 + Audio_Offset + 0) = NO3;
	ldi R24,51
	sts _line2,R24
L1333:
L1332:
L1330:
	.dbline 3520
; 			  	 
; 			  *(line2 + Audio_Offset + 1) = NO7;
	ldi R24,55
	sts _line2+1,R24
	.dbline 3521
; 			  *(line2 + Audio_Offset + 2) = NO5;
	ldi R24,53
	sts _line2+2,R24
	.dbline 3522
; 			  *(line2 + Audio_Offset + 3) = OMEGA;
	ldi R24,18
	sts _line2+3,R24
	.dbline 3526
; 			  //*(line2 + Audio_Offset + 3) = SPACE;
; 			  
; 			  //if (mode == MODE2){
; 			  if (mode5_setup == SET1){
	lds R24,_mode5_setup
	cpi R24,1
	brne L1338
X644:
	.dbline 3526
	.dbline 3527
; 			  	 *(line2 + Audio_Offset + 4) = chL;
	ldi R24,76
	sts _line2+4,R24
	.dbline 3528
; 			  	 *(line2 + Audio_Offset + 5) = F_SLASH;
	ldi R24,47
	sts _line2+5,R24
	.dbline 3529
; 			  	 *(line2 + Audio_Offset + 6) = chR;
	ldi R24,82
	sts _line2+6,R24
	.dbline 3530
; 			  	 *(line2 + Audio_Offset + 7) = SPACE;
	ldi R24,32
	sts _line2+7,R24
	.dbline 3531
; 			  	 }
	xjmp L1339
L1338:
	.dbline 3540
; 			  
; 			  //else if ((mode == MODE4) && (input_number != NO4)){
; 			  //	 *(line2 + Audio_Offset + 4) = NO1;
; 			  //	 *(line2 + Audio_Offset + 5) = F_SLASH;
; 			  //	 *(line2 + Audio_Offset + 6) = NO2;
; 			  //	 *(line2 + Audio_Offset + 7) = SPACE;
; 			  //	 }
; 			  
; 			  else{
	.dbline 3541
; 			  	 *(line2 + Audio_Offset + 4) = chL;
	ldi R24,76
	sts _line2+4,R24
	.dbline 3542
; 			  	 *(line2 + Audio_Offset + 5) = cho;
	ldi R24,111
	sts _line2+5,R24
	.dbline 3543
; 			  	 *(line2 + Audio_Offset + 6) = chR;
	ldi R24,82
	sts _line2+6,R24
	.dbline 3544
; 			  	 *(line2 + Audio_Offset + 7) = cho;
	ldi R24,111
	sts _line2+7,R24
	.dbline 3545
; 				 }
L1339:
	.dbline 3550
; 			  
; //			  if ((mode != MODE3) && (mode != MODE4))
; //			  	 input = preset_tally | SOURCE_CHANGE(aes75_input_source); // the input source has changed use aes75 information
; 			  
; 			  temp = input;
	lds R20,_input
	.dbline 3551
; 			  temp &= ~0xA9;
	andi R20,86
	.dbline 3553
; 			  
; 			  if (temp == 0x02)
	cpi R20,2
	brne L1348
X645:
	.dbline 3554
; 			  	 input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	xjmp L1326
L1348:
	.dbline 3555
; 			  else if (temp == 0x04)
	cpi R20,4
	brne L1350
X646:
	.dbline 3556
; 			  	 input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	xjmp L1326
L1350:
	.dbline 3557
; 			  else if (temp == 0x10)
	cpi R20,16
	brne L1352
X647:
	.dbline 3558
; 			  	 input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	xjmp L1326
L1352:
	.dbline 3559
; 			  else if (temp == 0x40)
	cpi R20,64
	breq X693
	xjmp L1326
X693:
X648:
	.dbline 3560
; 			  	 input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 3563
; 			  
; 			  //break;
; 			  }
	xjmp L1326
L1325:
	.dbline 3566
; 			  
; 		//case AES110:
; 		else if ((audio_source2 == SET1_AES110) || (audio_source2 == SET2_AES110) || (audio_source2 == SET3_AES110)){
	cpi R22,12
	breq L1359
X649:
	cpi R22,17
	breq L1359
X650:
	cpi R22,22
	breq X694
	xjmp L1356
X694:
X651:
L1359:
	.dbline 3566
	.dbline 3567
; 		 	  if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1360
X652:
	.dbline 3568
; 				 	*(line2 + Audio_Offset + 0) = NO1;
	ldi R24,49
	sts _line2,R24
	xjmp L1361
L1360:
	.dbline 3569
; 			  	 else if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1362
X653:
	.dbline 3570
; 				 	*(line2 + Audio_Offset + 0) = NO2;
	ldi R24,50
	sts _line2,R24
	xjmp L1363
L1362:
	.dbline 3571
; 			  	 else if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1364
X654:
	.dbline 3572
; 				 	*(line2 + Audio_Offset + 0) = NO3;
	ldi R24,51
	sts _line2,R24
L1364:
L1363:
L1361:
	.dbline 3574
; 			  
; 			  *(line2 + Audio_Offset + 1) = NO1;
	ldi R24,49
	sts _line2+1,R24
	.dbline 3575
; 			  *(line2 + Audio_Offset + 2) = NO1;
	sts _line2+2,R24
	.dbline 3576
; 			  *(line2 + Audio_Offset + 3) = NO0;
	ldi R24,48
	sts _line2+3,R24
	.dbline 3580
; 			  //*(line2 + Audio_Offset + 3) = OMEGA;
; 			  
; 			  //if (mode == MODE2){
; 			  if (mode5_setup == SET1){
	lds R24,_mode5_setup
	cpi R24,1
	brne L1369
X655:
	.dbline 3580
	.dbline 3581
; 			  	 *(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 3582
; 			  	 *(line2 + Audio_Offset + 5) = chL;
	ldi R24,76
	sts _line2+5,R24
	.dbline 3583
; 			  	 *(line2 + Audio_Offset + 6) = F_SLASH;
	ldi R24,47
	sts _line2+6,R24
	.dbline 3584
; 			  	 *(line2 + Audio_Offset + 7) = chR;
	ldi R24,82
	sts _line2+7,R24
	.dbline 3585
; 			  	 }
	xjmp L1370
L1369:
	.dbline 3594
; 			  
; 			  //else if ((mode == MODE4) && (input_number != NO4)){
; 			  //	 *(line2 + Audio_Offset + 4) = NO1;
; 			  //	 *(line2 + Audio_Offset + 5) = F_SLASH;
; 			  //	 *(line2 + Audio_Offset + 6) = NO2;
; 			  //	 *(line2 + Audio_Offset + 7) = SPACE;
; 			  //	 }
; 				 
; 			  else{
	.dbline 3595
; 			  	 *(line2 + Audio_Offset + 4) = chL;
	ldi R24,76
	sts _line2+4,R24
	.dbline 3596
; 			  	 *(line2 + Audio_Offset + 5) = cho;
	ldi R24,111
	sts _line2+5,R24
	.dbline 3597
; 			  	 *(line2 + Audio_Offset + 6) = chR;
	ldi R24,82
	sts _line2+6,R24
	.dbline 3598
; 			  	 *(line2 + Audio_Offset + 7) = cho;
	ldi R24,111
	sts _line2+7,R24
	.dbline 3599
; 				 }
L1370:
	.dbline 3604
; 			  
; //			  if ((mode != MODE3) && (mode != MODE4))
; //			  	 input = preset_tally | SOURCE_CHANGE(aes110_input_source); // the input source has changed use aes110 information
; 			  
; 			  temp = input;
	lds R20,_input
	.dbline 3605
; 			  temp &= ~0xA9;
	andi R20,86
	.dbline 3607
; 			  
; 			  if (temp == 0x02)
	cpi R20,2
	brne L1379
X656:
	.dbline 3608
; 			  	 input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	xjmp L1357
L1379:
	.dbline 3609
; 			  else if (temp == 0x04)
	cpi R20,4
	brne L1381
X657:
	.dbline 3610
; 			  	 input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	xjmp L1357
L1381:
	.dbline 3611
; 			  else if (temp == 0x10)
	cpi R20,16
	brne L1383
X658:
	.dbline 3612
; 			  	 input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	xjmp L1357
L1383:
	.dbline 3613
; 			  else if (temp == 0x40)
	cpi R20,64
	breq X695
	xjmp L1357
X695:
X659:
	.dbline 3614
; 			  	 input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 3617
; 			  
; 			  //break;
; 			  }
	xjmp L1357
L1356:
	.dbline 3620
; 		
; 		//case SDI12:
; 		else if ((audio_source2 == SET1_SDI12) || (audio_source2 == SET2_SDI12) || (audio_source2 == SET3_SDI12)){
	cpi R22,13
	breq L1390
X660:
	cpi R22,18
	breq L1390
X661:
	cpi R22,23
	breq X696
	xjmp L1387
X696:
X662:
L1390:
	.dbline 3620
	.dbline 3621
; 			  if (HD_SD == SD){
	lds R24,_HD_SD
	cpi R24,1
	brne L1391
X663:
	.dbline 3621
	.dbline 3622
; 			  	 if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1393
X664:
	.dbline 3623
; 				 	*(line2 + Audio_Offset + 0) = NO1;
	ldi R24,49
	sts _line2,R24
	xjmp L1394
L1393:
	.dbline 3624
; 			  	 else if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1395
X665:
	.dbline 3625
; 				 	*(line2 + Audio_Offset + 0) = NO2;
	ldi R24,50
	sts _line2,R24
	xjmp L1396
L1395:
	.dbline 3626
; 			  	 else if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1397
X666:
	.dbline 3627
; 				 	*(line2 + Audio_Offset + 0) = NO3;
	ldi R24,51
	sts _line2,R24
L1397:
L1396:
L1394:
	.dbline 3629
; 			  	 
; 				 *(line2 + Audio_Offset + 1) = chS;
	ldi R24,83
	sts _line2+1,R24
	.dbline 3630
; 			  	 *(line2 + Audio_Offset + 2) = chD;
	ldi R24,68
	sts _line2+2,R24
	.dbline 3631
; 			  	 *(line2 + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _line2+3,R24
	.dbline 3632
; 			  	 *(line2 + Audio_Offset + 4) = NO1;
	ldi R24,49
	sts _line2+4,R24
	.dbline 3633
; 			  	 *(line2 + Audio_Offset + 5) = F_SLASH;
	ldi R24,47
	sts _line2+5,R24
	.dbline 3634
; 			  	 *(line2 + Audio_Offset + 6) = NO2;
	ldi R24,50
	sts _line2+6,R24
	.dbline 3635
; 			  	 *(line2 + Audio_Offset + 7) = SPACE;
	ldi R24,32
	sts _line2+7,R24
	.dbline 3637
; 			  	 //*(line2 + Audio_Offset + 7) = SPACE;
; 				 }
	xjmp L1392
L1391:
	.dbline 3638
; 			  else if (HD_SD == HD){
	lds R2,_HD_SD
	tst R2
	brne L1406
X667:
	.dbline 3638
	.dbline 3639
; 			     if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1408
X668:
	.dbline 3640
; 				 	*(line2 + Audio_Offset + 0) = NO1;
	ldi R24,49
	sts _line2,R24
	xjmp L1409
L1408:
	.dbline 3641
; 			  	 else if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1410
X669:
	.dbline 3642
; 				 	*(line2 + Audio_Offset + 0) = NO2;
	ldi R24,50
	sts _line2,R24
	xjmp L1411
L1410:
	.dbline 3643
; 			  	 else if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1412
X670:
	.dbline 3644
; 				 	*(line2 + Audio_Offset + 0) = NO3;
	ldi R24,51
	sts _line2,R24
L1412:
L1411:
L1409:
	.dbline 3646
; 			  	 
; 				 *(line2 + Audio_Offset + 1) = chH;
	ldi R24,72
	sts _line2+1,R24
	.dbline 3647
; 			  	 *(line2 + Audio_Offset + 2) = chD;
	ldi R24,68
	sts _line2+2,R24
	.dbline 3648
; 			  	 *(line2 + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _line2+3,R24
	.dbline 3649
; 			  	 *(line2 + Audio_Offset + 4) = NO1;
	ldi R24,49
	sts _line2+4,R24
	.dbline 3650
; 			  	 *(line2 + Audio_Offset + 5) = F_SLASH;
	ldi R24,47
	sts _line2+5,R24
	.dbline 3651
; 			  	 *(line2 + Audio_Offset + 6) = NO2;
	ldi R24,50
	sts _line2+6,R24
	.dbline 3652
; 			  	 *(line2 + Audio_Offset + 7) = SPACE;
	ldi R24,32
	sts _line2+7,R24
	.dbline 3654
; 			  	 //*(line2 + Audio_Offset + 7) = SPACE;
; 				 }
L1406:
L1392:
	.dbline 3662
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
	.dbline 3669
; 				 //if (input_number == NO3)
; 				 //	s_input_number = NO1;
; 				 //if (input_number == NO4)
; 				 //	s_input_number = NO2;
; 				//}
; 				
; 			  temp = input;
	lds R20,_input
	.dbline 3670
; 			  temp &= ~0xA9;
	andi R20,86
	.dbline 3672
; 			  
; 			  if (temp == 0x02)
	cpi R20,2
	brne L1421
X671:
	.dbline 3673
; 			   	input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	xjmp L1388
L1421:
	.dbline 3674
; 			  else if (temp == 0x04)
	cpi R20,4
	brne L1423
X672:
	.dbline 3675
; 			   	input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	xjmp L1388
L1423:
	.dbline 3676
; 			  else if (temp == 0x10)
	cpi R20,16
	brne L1425
X673:
	.dbline 3677
; 			    input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	xjmp L1388
L1425:
	.dbline 3678
; 			  else if (temp == 0x40)
	cpi R20,64
	breq X697
	xjmp L1388
X697:
X674:
	.dbline 3679
; 			    input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 3682
; 			      
; 			  //break;
; 			  }
	xjmp L1388
L1387:
	.dbline 3685
; 			  
; 		//default:	//SDI34
; 		else if ((audio_source2 == SET1_SDI34) || (audio_source2 == SET2_SDI34) || (audio_source2 == SET3_SDI34)){
	cpi R22,14
	breq L1432
X675:
	cpi R22,19
	breq L1432
X676:
	cpi R22,24
	breq X698
	xjmp L1429
X698:
X677:
L1432:
	.dbline 3685
	.dbline 3686
; 			  if (HD_SD == SD){
	lds R24,_HD_SD
	cpi R24,1
	brne L1433
X678:
	.dbline 3686
	.dbline 3687
; 			  	 if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1435
X679:
	.dbline 3688
; 				 	*(line2 + Audio_Offset + 0) = NO1;
	ldi R24,49
	sts _line2,R24
	xjmp L1436
L1435:
	.dbline 3689
; 			  	 else if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1437
X680:
	.dbline 3690
; 				 	*(line2 + Audio_Offset + 0) = NO2;
	ldi R24,50
	sts _line2,R24
	xjmp L1438
L1437:
	.dbline 3691
; 			  	 else if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1439
X681:
	.dbline 3692
; 				 	*(line2 + Audio_Offset + 0) = NO3;
	ldi R24,51
	sts _line2,R24
L1439:
L1438:
L1436:
	.dbline 3694
; 			  	 
; 				 *(line2 + Audio_Offset + 1) = chS;
	ldi R24,83
	sts _line2+1,R24
	.dbline 3695
; 			  	 *(line2 + Audio_Offset + 2) = chD;
	ldi R24,68
	sts _line2+2,R24
	.dbline 3696
; 			  	 *(line2 + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _line2+3,R24
	.dbline 3697
; 			  	 *(line2 + Audio_Offset + 4) = NO3;
	ldi R24,51
	sts _line2+4,R24
	.dbline 3698
; 			  	 *(line2 + Audio_Offset + 5) = F_SLASH;
	ldi R24,47
	sts _line2+5,R24
	.dbline 3699
; 			  	 *(line2 + Audio_Offset + 6) = NO4;
	ldi R24,52
	sts _line2+6,R24
	.dbline 3700
; 			  	 *(line2 + Audio_Offset + 7) = SPACE;
	ldi R24,32
	sts _line2+7,R24
	.dbline 3702
; 			  	 //*(line2 + Audio_Offset + 7) = SPACE;
; 				 }
	xjmp L1434
L1433:
	.dbline 3703
; 			  else if (HD_SD == HD){
	lds R2,_HD_SD
	tst R2
	brne L1448
X682:
	.dbline 3703
	.dbline 3704
; 			  	 if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1450
X683:
	.dbline 3705
; 				 	*(line2 + Audio_Offset + 0) = NO1;
	ldi R24,49
	sts _line2,R24
	xjmp L1451
L1450:
	.dbline 3706
; 			  	 else if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1452
X684:
	.dbline 3707
; 				 	*(line2 + Audio_Offset + 0) = NO2;
	ldi R24,50
	sts _line2,R24
	xjmp L1453
L1452:
	.dbline 3708
; 			  	 else if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1454
X685:
	.dbline 3709
; 				 	*(line2 + Audio_Offset + 0) = NO3;
	ldi R24,51
	sts _line2,R24
L1454:
L1453:
L1451:
	.dbline 3711
; 			  	 
; 				 *(line2 + Audio_Offset + 1) = chH;
	ldi R24,72
	sts _line2+1,R24
	.dbline 3712
; 			  	 *(line2 + Audio_Offset + 2) = chD;
	ldi R24,68
	sts _line2+2,R24
	.dbline 3713
; 			  	 *(line2 + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _line2+3,R24
	.dbline 3714
; 			  	 *(line2 + Audio_Offset + 4) = NO3;
	ldi R24,51
	sts _line2+4,R24
	.dbline 3715
; 			  	 *(line2 + Audio_Offset + 5) = F_SLASH;
	ldi R24,47
	sts _line2+5,R24
	.dbline 3716
; 			  	 *(line2 + Audio_Offset + 6) = NO4;
	ldi R24,52
	sts _line2+6,R24
	.dbline 3717
; 			  	 *(line2 + Audio_Offset + 7) = SPACE;
	ldi R24,32
	sts _line2+7,R24
	.dbline 3719
; 			  	 //*(line2 + Audio_Offset + 7) = SPACE;
; 				 }
L1448:
L1434:
	.dbline 3727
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
	.dbline 3734
; 			//	 if (input_number == NO3)
; 			//	 	s_input_number = NO1;
; 			//	 if (input_number == NO4)
; 			//	 	s_input_number = NO2;
; 			//	}
; 				
; 			  temp = input;
	lds R20,_input
	.dbline 3735
; 			  temp &= ~0xA9;
	andi R20,86
	.dbline 3737
; 			  
; 			  if (temp == 0x02)
	cpi R20,2
	brne L1463
X686:
	.dbline 3738
; 			  	input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	xjmp L1464
L1463:
	.dbline 3739
; 			  else if (temp == 0x04)
	cpi R20,4
	brne L1465
X687:
	.dbline 3740
; 			   	input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	xjmp L1466
L1465:
	.dbline 3741
; 			  else if (temp == 0x10)
	cpi R20,16
	brne L1467
X688:
	.dbline 3742
; 			   	input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	xjmp L1468
L1467:
	.dbline 3743
; 			  else if (temp == 0x40)
	cpi R20,64
	brne L1469
X689:
	.dbline 3744
; 			   	input_number = NO4;
	ldi R24,52
	sts _input_number,R24
L1469:
L1468:
L1466:
L1464:
	.dbline 3746
; 			     
; 			  }
L1429:
L1388:
L1357:
L1326:
L1301:
	.dbline -2
L1299:
	.dbline 0 ; func end
	ld R22,y+
	ld R20,y+
	ret
	.dbsym r temp 20 c
	.dbsym r audio_source2 22 c
	.dbend
	.dbfunc e SAVE_MODE5_SOURCE _SAVE_MODE5_SOURCE fc
;   input_source -> R20
;           data -> R16
	.even
_SAVE_MODE5_SOURCE::
	st -y,R20
	.dbline -1
	.dbline 3751
; 		//}
; }
; /**************************************************************/
; unsigned char SAVE_MODE5_SOURCE(unsigned char data)
; {
	.dbline 3754
;  unsigned char input_source;
;  
;  if ((data & 0x40) != 0)
	sbrs R16,6
	rjmp L1472
X699:
	.dbline 3755
; 	input_source = 4;	 // turn on input 4
	ldi R20,4
	xjmp L1473
L1472:
	.dbline 3756
;  else if ((data & 0x10) != 0)
	sbrs R16,4
	rjmp L1474
X700:
	.dbline 3757
; 	input_source = 3;	 // turn on input 3
	ldi R20,3
	xjmp L1475
L1474:
	.dbline 3758
;  else if ((data & 0x04) != 0)
	sbrs R16,2
	rjmp L1476
X701:
	.dbline 3759
; 	input_source = 2;	 // turn on input 2
	ldi R20,2
	xjmp L1477
L1476:
	.dbline 3760
;  else if ((data & 0x02) != 0)
	sbrs R16,1
	rjmp L1478
X702:
	.dbline 3761
; 	input_source = 1;	 // turn on input 1
	ldi R20,1
L1478:
L1477:
L1475:
L1473:
	.dbline 3763
; 	
; return input_source;
	mov R16,R20
	.dbline -2
L1471:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r input_source 20 c
	.dbsym r data 16 c
	.dbend
	.dbfunc e MODE5_SOURCE_CHANGE _MODE5_SOURCE_CHANGE fc
;           data -> R20
;   input_source -> R16
	.even
_MODE5_SOURCE_CHANGE::
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 3767
; }
; /**************************************************************/
; unsigned char MODE5_SOURCE_CHANGE(unsigned char input_source)
; {
	.dbline 3770
;  unsigned char data;
;  
;  	switch(input_source){
	mov R20,R16
	clr R21
	cpi R20,1
	ldi R30,0
	cpc R21,R30
	breq L1484
X703:
	cpi R20,2
	ldi R30,0
	cpc R21,R30
	breq L1485
X704:
	cpi R20,3
	ldi R30,0
	cpc R21,R30
	breq L1486
X705:
	xjmp L1481
L1484:
	.dbline 3772
; 		case 1:
; 			 data = 0x02;
	ldi R20,2
	.dbline 3773
; 			 break;
	xjmp L1482
L1485:
	.dbline 3775
; 		case 2:
; 			 data = 0x04;
	ldi R20,4
	.dbline 3776
; 			 break;
	xjmp L1482
L1486:
	.dbline 3778
; 		case 3:
; 			 data = 0x10;
	ldi R20,16
	.dbline 3779
; 			 break;
	xjmp L1482
L1481:
	.dbline 3781
; 		default:
; 			 data = 0x40;
	ldi R20,64
	.dbline 3782
; 			 }
L1482:
	.dbline 3783
;  return data;
	mov R16,R20
	.dbline -2
L1480:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r data 20 c
	.dbsym r input_source 16 c
	.dbend
; }
