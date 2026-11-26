	.module mode6.c
	.area text(rom, con, rel)
	.dbfile S:\Ali\AMS81\NEWFOL~1\c103\mode6.c
	.area data(ram, con, rel)
	.dbfile S:\Ali\AMS81\NEWFOL~1\c103\mode6.c
_presetD_active::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile S:\Ali\AMS81\NEWFOL~1\c103\mode6.c
	.dbsym e presetD_active _presetD_active c
	.area text(rom, con, rel)
	.dbfile S:\Ali\AMS81\NEWFOL~1\c103\mode6.c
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
	.dbline 233
; #include <iom128v.h>	//The ATMEGA128 header file supplied by ICC AVR
; #include <macros.h>		//The Asm-to-C header file for common functions such as NOP, WDR etc.
; #include <eeprom.h>		//The EEPROM read and write functions
; #include "AMS8-5.h"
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
; unsigned char presetD_active = NO;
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
; extern unsigned char ext_volume, volume;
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
	.dbline 234
;  preset_tally = 0;				 // no presets
	clr R2
	sts _preset_tally,R2
	.dbline 236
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
	.dbfile S:\Ali\AMS81\NEWFOL~1\c103\mode6.c
	.dbline 236
L5:
	.dbline 238
;  	 case SET1_ANALOG:
; 		 if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L6
X3:
	.dbline 238
	.dbline 239
; 		 	 source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 240
; 			 mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 241
; 			 }
	xjmp L3
L6:
	.dbline 242
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L8
X4:
	.dbline 242
	.dbline 243
; 		 	 source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 244
; 			 mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 245
; 			 }
	xjmp L3
L8:
	.dbline 246
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L10
X5:
	lds R24,_audio_source_max
	cpi R24,5
	brne L10
X6:
	.dbline 246
	.dbline 247
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 248
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 249
; 			  }
	xjmp L3
L10:
	.dbline 250
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L12
X7:
	lds R24,_audio_source_max
	cpi R24,5
	brne L12
X8:
	.dbline 250
	.dbline 251
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 252
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 253
; 			  }
	xjmp L3
L12:
	.dbline 254
; 		 else{
	.dbline 255
; 	        source = SET2_ANALOG;
	ldi R24,15
	sts _source,R24
	.dbline 256
; 			mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 257
; 			}
	.dbline 258
; 		 break;
	xjmp L3
L14:
	.dbline 261
; 
; 	  case SET1_AES75:
; 		 if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L15
X9:
	.dbline 261
	.dbline 262
; 		 	source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 263
; 			mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 264
; 			}
	xjmp L3
L15:
	.dbline 265
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L17
X10:
	lds R24,_audio_source_max
	cpi R24,5
	brne L17
X11:
	.dbline 265
	.dbline 266
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 267
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 268
; 			 }
	xjmp L3
L17:
	.dbline 269
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L19
X12:
	lds R24,_audio_source_max
	cpi R24,5
	brne L19
X13:
	.dbline 269
	.dbline 270
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 271
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 272
; 			 }
	xjmp L3
L19:
	.dbline 273
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L21
X14:
	lds R24,_analog_available
	cpi R24,1
	brne L21
X15:
	.dbline 273
	.dbline 274
; 		 	  source = SET2_ANALOG;
	ldi R24,15
	sts _source,R24
	.dbline 275
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 276
; 			 }
	xjmp L3
L21:
	.dbline 277
; 		 else{
	.dbline 278
; 		 	  source = SET2_AES75;
	ldi R24,16
	sts _source,R24
	.dbline 279
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 280
; 			  }
	.dbline 281
; 		 break;
	xjmp L3
L23:
	.dbline 284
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
	.dbline 284
	.dbline 285
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 286
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 287
; 			  }
	xjmp L3
L24:
	.dbline 288
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L26
X18:
	lds R24,_audio_source_max
	cpi R24,5
	brne L26
X19:
	.dbline 288
	.dbline 289
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 290
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 291
; 			  }
	xjmp L3
L26:
	.dbline 292
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L28
X20:
	lds R24,_analog_available
	cpi R24,1
	brne L28
X21:
	.dbline 292
	.dbline 293
; 		 	  source = SET2_ANALOG;
	ldi R24,15
	sts _source,R24
	.dbline 294
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 295
; 			  }
	xjmp L3
L28:
	.dbline 296
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L30
X22:
	.dbline 296
	.dbline 297
; 		 	  source = SET2_AES75;
	ldi R24,16
	sts _source,R24
	.dbline 298
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 299
; 			  }
	xjmp L3
L30:
	.dbline 300
; 		 else{
	.dbline 301
; 		 	 source = SET2_AES110;
	ldi R24,17
	sts _source,R24
	.dbline 302
; 			 mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 303
; 			 }
	.dbline 304
; 		 break;
	xjmp L3
L32:
	.dbline 307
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
	.dbline 307
	.dbline 308
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 309
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 310
; 			  }
	xjmp L3
L33:
	.dbline 311
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L35
X25:
	lds R24,_analog_available
	cpi R24,1
	brne L35
X26:
	.dbline 311
	.dbline 312
; 		 	  source = SET2_ANALOG;
	ldi R24,15
	sts _source,R24
	.dbline 313
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 314
; 			  }
	xjmp L3
L35:
	.dbline 315
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L37
X27:
	.dbline 315
	.dbline 316
; 		 	 source = SET2_AES75;
	ldi R24,16
	sts _source,R24
	.dbline 317
; 			 mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 318
; 			 }
	xjmp L3
L37:
	.dbline 319
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L39
X28:
	.dbline 319
	.dbline 320
; 		 	  source = SET2_AES110;
	ldi R24,17
	sts _source,R24
	.dbline 321
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 322
; 			  }
	xjmp L3
L39:
	.dbline 323
; 		 else{
	.dbline 324
; 		 	  source = SET2_SDI12;
	ldi R24,18
	sts _source,R24
	.dbline 325
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 326
; 			  }
	.dbline 327
; 		 break;
	xjmp L3
L41:
	.dbline 330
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
	.dbline 330
	.dbline 331
; 		 	  source = SET2_ANALOG;
	ldi R24,15
	sts _source,R24
	.dbline 332
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 333
; 			  }
	xjmp L3
L42:
	.dbline 334
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L44
X31:
	.dbline 334
	.dbline 335
; 		 	 source = SET2_AES75;
	ldi R24,16
	sts _source,R24
	.dbline 336
; 			 mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 337
; 			 }
	xjmp L3
L44:
	.dbline 338
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L46
X32:
	.dbline 338
	.dbline 339
; 		 	  source = SET2_AES110;
	ldi R24,17
	sts _source,R24
	.dbline 340
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 341
; 			  }
	xjmp L3
L46:
	.dbline 342
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L48
X33:
	lds R24,_audio_source_max
	cpi R24,5
	brne L48
X34:
	.dbline 342
	.dbline 343
; 		 	  source = SET2_SDI12;
	ldi R24,18
	sts _source,R24
	.dbline 344
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 345
; 			  }
	xjmp L3
L48:
	.dbline 346
; 		 else{
	.dbline 347
; 		 	  source = SET2_SDI34;
	ldi R24,19
	sts _source,R24
	.dbline 348
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 349
; 			  }
	.dbline 350
; 		 break;
	xjmp L3
L50:
	.dbline 353
; 
;      case SET2_ANALOG:
; 		 if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L51
X35:
	.dbline 353
	.dbline 354
; 		 	 source = SET2_AES75;
	ldi R24,16
	sts _source,R24
	.dbline 355
; 			 mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 356
; 			 }
	xjmp L3
L51:
	.dbline 357
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L53
X36:
	.dbline 357
	.dbline 358
; 		 	  source = SET2_AES110;
	ldi R24,17
	sts _source,R24
	.dbline 359
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 360
; 			  }			  
	xjmp L3
L53:
	.dbline 361
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L55
X37:
	lds R24,_audio_source_max
	cpi R24,5
	brne L55
X38:
	.dbline 361
	.dbline 362
; 		 	  source = SET2_SDI12;
	ldi R24,18
	sts _source,R24
	.dbline 363
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 364
; 			  }
	xjmp L3
L55:
	.dbline 365
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L57
X39:
	lds R24,_audio_source_max
	cpi R24,5
	brne L57
X40:
	.dbline 365
	.dbline 366
; 		 	  source = SET2_SDI34;
	ldi R24,19
	sts _source,R24
	.dbline 367
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 368
; 			  }
	xjmp L3
L57:
	.dbline 369
; 		 else{
	.dbline 370
; 	          source = SET3_ANALOG;
	ldi R24,20
	sts _source,R24
	.dbline 371
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 372
; 			  }
	.dbline 373
; 		 break;
	xjmp L3
L59:
	.dbline 376
; 
; 	  case SET2_AES75:
; 		 if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L60
X41:
	.dbline 376
	.dbline 377
; 		 	 source = SET2_AES110;
	ldi R24,17
	sts _source,R24
	.dbline 378
; 			 mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 379
; 			 }
	xjmp L3
L60:
	.dbline 380
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L62
X42:
	lds R24,_audio_source_max
	cpi R24,5
	brne L62
X43:
	.dbline 380
	.dbline 381
; 		 	  source = SET2_SDI12;
	ldi R24,18
	sts _source,R24
	.dbline 382
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 383
; 			  }
	xjmp L3
L62:
	.dbline 384
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L64
X44:
	lds R24,_audio_source_max
	cpi R24,5
	brne L64
X45:
	.dbline 384
	.dbline 385
; 		 	  source = SET2_SDI34;
	ldi R24,19
	sts _source,R24
	.dbline 386
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 387
; 			  }
	xjmp L3
L64:
	.dbline 388
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L66
X46:
	lds R24,_analog_available
	cpi R24,1
	brne L66
X47:
	.dbline 388
	.dbline 389
; 		 	  source = SET3_ANALOG;
	ldi R24,20
	sts _source,R24
	.dbline 390
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 391
; 			  }
	xjmp L3
L66:
	.dbline 392
; 		 else{
	.dbline 393
; 		 	  source = SET3_AES75;
	ldi R24,21
	sts _source,R24
	.dbline 394
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 395
; 			  }
	.dbline 396
; 		 break;
	xjmp L3
L68:
	.dbline 399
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
	.dbline 399
	.dbline 400
; 		 	  source = SET2_SDI12;
	ldi R24,18
	sts _source,R24
	.dbline 401
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 402
; 			  }
	xjmp L3
L69:
	.dbline 403
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L71
X50:
	lds R24,_audio_source_max
	cpi R24,5
	brne L71
X51:
	.dbline 403
	.dbline 404
; 		 	  source = SET2_SDI34;
	ldi R24,19
	sts _source,R24
	.dbline 405
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 406
; 			  }
	xjmp L3
L71:
	.dbline 407
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L73
X52:
	lds R24,_analog_available
	cpi R24,1
	brne L73
X53:
	.dbline 407
	.dbline 408
; 		 	  source = SET3_ANALOG;
	ldi R24,20
	sts _source,R24
	.dbline 409
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 410
; 			  }
	xjmp L3
L73:
	.dbline 411
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L75
X54:
	.dbline 411
	.dbline 412
; 		 	  source = SET3_AES75;
	ldi R24,21
	sts _source,R24
	.dbline 413
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 414
; 			  }
	xjmp L3
L75:
	.dbline 415
; 		 else{
	.dbline 416
; 		 	 source = SET3_AES110;
	ldi R24,22
	sts _source,R24
	.dbline 417
; 			 mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 418
; 			 }
	.dbline 419
; 		 break;
	xjmp L3
L77:
	.dbline 423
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
	.dbline 423
	.dbline 424
; 		 	  source = SET2_SDI34;
	ldi R24,19
	sts _source,R24
	.dbline 425
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 426
; 			  }
	xjmp L3
L78:
	.dbline 427
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L80
X57:
	lds R24,_analog_available
	cpi R24,1
	brne L80
X58:
	.dbline 427
	.dbline 428
; 		 	  source = SET3_ANALOG;
	ldi R24,20
	sts _source,R24
	.dbline 429
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 430
; 			  }
	xjmp L3
L80:
	.dbline 431
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L82
X59:
	.dbline 431
	.dbline 432
; 		 	 source = SET3_AES75;
	ldi R24,21
	sts _source,R24
	.dbline 433
; 			 mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 434
; 			 }
	xjmp L3
L82:
	.dbline 435
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L84
X60:
	.dbline 435
	.dbline 436
; 		 	 source = SET3_AES110;
	ldi R24,22
	sts _source,R24
	.dbline 437
; 			 mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 438
; 			 }
	xjmp L3
L84:
	.dbline 439
; 		 else{
	.dbline 440
; 		 	  source = SET3_SDI12;
	ldi R24,23
	sts _source,R24
	.dbline 441
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 442
; 			  }
	.dbline 443
; 		 break;
	xjmp L3
L86:
	.dbline 446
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
	.dbline 446
	.dbline 447
; 		 	  source = SET3_ANALOG;
	ldi R24,20
	sts _source,R24
	.dbline 448
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 449
; 			  }
	xjmp L3
L87:
	.dbline 450
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L89
X63:
	.dbline 450
	.dbline 451
; 		 	  source = SET3_AES75;
	ldi R24,21
	sts _source,R24
	.dbline 452
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 453
; 			  }
	xjmp L3
L89:
	.dbline 454
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L91
X64:
	.dbline 454
	.dbline 455
; 		 	  source = SET3_AES110;
	ldi R24,22
	sts _source,R24
	.dbline 456
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 457
; 			  }
	xjmp L3
L91:
	.dbline 458
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L93
X65:
	lds R24,_audio_source_max
	cpi R24,5
	brne L93
X66:
	.dbline 458
	.dbline 459
; 		 	  source = SET3_SDI12;
	ldi R24,23
	sts _source,R24
	.dbline 460
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 461
; 			  }
	xjmp L3
L93:
	.dbline 462
; 		 else{
	.dbline 463
; 		 	  source = SET3_SDI34;
	ldi R24,24
	sts _source,R24
	.dbline 464
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 465
; 			  }
	.dbline 466
; 		 break;
	xjmp L3
L95:
	.dbline 469
; 
; 	 case SET3_ANALOG:
; 		 if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L96
X67:
	.dbline 469
	.dbline 470
; 		 	 source = SET3_AES75;
	ldi R24,21
	sts _source,R24
	.dbline 471
; 			 mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 472
; 			 }
	xjmp L3
L96:
	.dbline 473
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L98
X68:
	.dbline 473
	.dbline 474
; 		 	  source = SET3_AES110;
	ldi R24,22
	sts _source,R24
	.dbline 475
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 476
; 			  }
	xjmp L3
L98:
	.dbline 477
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L100
X69:
	lds R24,_audio_source_max
	cpi R24,5
	brne L100
X70:
	.dbline 477
	.dbline 478
; 		 	  source = SET3_SDI12;
	ldi R24,23
	sts _source,R24
	.dbline 479
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 480
; 			  }
	xjmp L3
L100:
	.dbline 481
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L102
X71:
	lds R24,_audio_source_max
	cpi R24,5
	brne L102
X72:
	.dbline 481
	.dbline 482
; 		 	  source = SET3_SDI34;
	ldi R24,24
	sts _source,R24
	.dbline 483
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 484
; 			  }
	xjmp L3
L102:
	.dbline 485
; 		 else{
	.dbline 486
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 487
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 488
; 			  }
	.dbline 489
; 		 break;
	xjmp L3
L104:
	.dbline 492
; 
; 	 case SET3_AES75:
; 		 if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L105
X73:
	.dbline 492
	.dbline 493
; 		 	 source = SET3_AES110;
	ldi R24,22
	sts _source,R24
	.dbline 494
; 			 mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 495
; 			 }
	xjmp L3
L105:
	.dbline 496
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L107
X74:
	lds R24,_audio_source_max
	cpi R24,5
	brne L107
X75:
	.dbline 496
	.dbline 497
; 		 	  source = SET3_SDI12;
	ldi R24,23
	sts _source,R24
	.dbline 498
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 499
; 			  }
	xjmp L3
L107:
	.dbline 500
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L109
X76:
	lds R24,_audio_source_max
	cpi R24,5
	brne L109
X77:
	.dbline 500
	.dbline 501
; 		 	  source = SET3_SDI34;
	ldi R24,24
	sts _source,R24
	.dbline 502
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 503
; 			  }
	xjmp L3
L109:
	.dbline 504
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L111
X78:
	lds R24,_analog_available
	cpi R24,1
	brne L111
X79:
	.dbline 504
	.dbline 505
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 506
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 507
; 			  }
	xjmp L3
L111:
	.dbline 508
; 		 else{
	.dbline 509
; 		 	  source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 510
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 511
; 			  }
	.dbline 512
; 		 break;
	xjmp L3
L113:
	.dbline 515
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
	.dbline 515
	.dbline 516
; 		 	  source = SET3_SDI12;
	ldi R24,23
	sts _source,R24
	.dbline 517
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 518
; 			  }
	xjmp L3
L114:
	.dbline 519
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L116
X82:
	lds R24,_audio_source_max
	cpi R24,5
	brne L116
X83:
	.dbline 519
	.dbline 520
; 		 	  source = SET3_SDI34;
	ldi R24,24
	sts _source,R24
	.dbline 521
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 522
; 			  }
	xjmp L3
L116:
	.dbline 523
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L118
X84:
	lds R24,_analog_available
	cpi R24,1
	brne L118
X85:
	.dbline 523
	.dbline 524
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 525
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 526
; 			  }
	xjmp L3
L118:
	.dbline 527
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L120
X86:
	.dbline 527
	.dbline 528
; 		 	 source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 529
; 			 mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 530
; 			 }
	xjmp L3
L120:
	.dbline 531
; 		 else{ 
	.dbline 532
; 		 	 source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 533
; 			 mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 534
; 			 }
	.dbline 535
; 		 break;
	xjmp L3
L122:
	.dbline 539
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
	.dbline 539
	.dbline 540
; 		 	  source = SET3_SDI34;
	ldi R24,24
	sts _source,R24
	.dbline 541
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 542
; 			  }
	xjmp L3
L123:
	.dbline 543
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L125
X89:
	lds R24,_analog_available
	cpi R24,1
	brne L125
X90:
	.dbline 543
	.dbline 544
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 545
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 546
; 			  }
	xjmp L3
L125:
	.dbline 547
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L127
X91:
	.dbline 547
	.dbline 548
; 		 	 source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 549
; 			 mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 550
; 			 }
	xjmp L3
L127:
	.dbline 551
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L129
X92:
	.dbline 551
	.dbline 552
; 		 	  source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 553
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 554
; 			  }
	xjmp L3
L129:
	.dbline 555
; 		 else{
	.dbline 556
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 557
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 558
; 			  }
	.dbline 559
; 		 break;
	xjmp L3
L131:
	.dbline 562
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
	.dbline 562
	.dbline 563
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 564
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 565
; 			  }
	xjmp L3
L132:
	.dbline 566
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L134
X95:
	.dbline 566
	.dbline 567
; 		 	 source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 568
; 			 mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 569
; 			 }
	xjmp L3
L134:
	.dbline 570
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L136
X96:
	.dbline 570
	.dbline 571
; 		 	  source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 572
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 573
; 			  }
	xjmp L3
L136:
	.dbline 574
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L138
X97:
	lds R24,_audio_source_max
	cpi R24,5
	brne L138
X98:
	.dbline 574
	.dbline 575
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 576
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 577
; 			  }
	xjmp L3
L138:
	.dbline 578
; 		 else{
	.dbline 579
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 580
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 581
; 			  }
	.dbline 582
; 		 break;
	xjmp L3
L2:
	.dbline 586
; 		 
; 	 
; 	 default:
; 			NOP();
	nop
	.dbline 587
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
	.dbline 591
; 	}
; 	/*****************************************************************/
; 	void MODE6_SOURCE_DECREMENT(void)
; 	{
	.dbline 592
; 	 preset_tally = 0;				 // no presets
	clr R2
	sts _preset_tally,R2
	.dbline 594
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
	.dbfile S:\Ali\AMS81\NEWFOL~1\c103\mode6.c
	.dbline 594
L145:
	.dbline 596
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
	.dbline 596
	.dbline 597
; 		 	  source = SET3_SDI34;
	ldi R24,24
	sts _source,R24
	.dbline 598
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 599
; 			  }
	xjmp L143
L146:
	.dbline 600
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L148
X106:
	lds R24,_audio_source_max
	cpi R24,5
	brne L148
X107:
	.dbline 600
	.dbline 601
; 		 	  source = SET3_SDI12;
	ldi R24,23
	sts _source,R24
	.dbline 602
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 603
; 			  }
	xjmp L143
L148:
	.dbline 604
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L150
X108:
	.dbline 604
	.dbline 605
; 		 	  source = SET3_AES110;
	ldi R24,22
	sts _source,R24
	.dbline 606
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 607
; 			  }
	xjmp L143
L150:
	.dbline 608
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L152
X109:
	.dbline 608
	.dbline 609
; 		 	 source = SET3_AES75;
	ldi R24,21
	sts _source,R24
	.dbline 610
; 			 mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 611
; 			 }
	xjmp L143
L152:
	.dbline 612
; 		 else{
	.dbline 613
; 	          source = SET3_ANALOG;
	ldi R24,20
	sts _source,R24
	.dbline 614
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 615
; 			  }
	.dbline 616
; 		 break;
	xjmp L143
L154:
	.dbline 619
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
	.dbline 619
	.dbline 620
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 621
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 622
; 			  }
	xjmp L143
L155:
	.dbline 623
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L157
X112:
	lds R24,_audio_source_max
	cpi R24,5
	brne L157
X113:
	.dbline 623
	.dbline 624
; 		 	  source = SET3_SDI34;
	ldi R24,24
	sts _source,R24
	.dbline 625
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 626
; 			  }
	xjmp L143
L157:
	.dbline 627
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L159
X114:
	lds R24,_audio_source_max
	cpi R24,5
	brne L159
X115:
	.dbline 627
	.dbline 628
; 		 	  source = SET3_SDI12;
	ldi R24,23
	sts _source,R24
	.dbline 629
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 630
; 			  }
	xjmp L143
L159:
	.dbline 631
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L161
X116:
	.dbline 631
	.dbline 632
; 		 	  source = SET3_AES110;
	ldi R24,22
	sts _source,R24
	.dbline 633
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 634
; 			  }
	xjmp L143
L161:
	.dbline 635
; 		 else{
	.dbline 636
; 		 	  source = SET3_AES75;
	ldi R24,21
	sts _source,R24
	.dbline 637
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 638
; 			  }
	.dbline 639
; 		 break;
	xjmp L143
L163:
	.dbline 642
; 
; 	 case SET1_AES110:
; 		 if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L164
X117:
	.dbline 642
	.dbline 643
; 		 	  source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 644
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 645
; 			  }
	xjmp L143
L164:
	.dbline 646
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L166
X118:
	lds R24,_analog_available
	cpi R24,1
	brne L166
X119:
	.dbline 646
	.dbline 647
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 648
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 649
; 			  }
	xjmp L143
L166:
	.dbline 650
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L168
X120:
	lds R24,_audio_source_max
	cpi R24,5
	brne L168
X121:
	.dbline 650
	.dbline 651
; 		 	  source = SET3_SDI34;
	ldi R24,24
	sts _source,R24
	.dbline 652
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 653
; 			  }
	xjmp L143
L168:
	.dbline 654
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L170
X122:
	lds R24,_audio_source_max
	cpi R24,5
	brne L170
X123:
	.dbline 654
	.dbline 655
; 		 	  source = SET3_SDI12;
	ldi R24,23
	sts _source,R24
	.dbline 656
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 657
; 			  }
	xjmp L143
L170:
	.dbline 658
; 		 else{
	.dbline 659
; 		 	 source = SET3_AES110;
	ldi R24,22
	sts _source,R24
	.dbline 660
; 			 mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 661
; 			 }
	.dbline 662
; 		 break;
	xjmp L143
L172:
	.dbline 665
; 		 
; 	 case SET1_SDI12:
; 		 if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L173
X124:
	.dbline 665
	.dbline 666
; 		 	 source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 667
; 			 mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 668
; 			 }
	xjmp L143
L173:
	.dbline 669
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L175
X125:
	.dbline 669
	.dbline 670
; 		 	 source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 671
; 			 mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 672
; 			 }
	xjmp L143
L175:
	.dbline 673
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L177
X126:
	lds R24,_analog_available
	cpi R24,1
	brne L177
X127:
	.dbline 673
	.dbline 674
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 675
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 676
; 			  }
	xjmp L143
L177:
	.dbline 677
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L179
X128:
	lds R24,_audio_source_max
	cpi R24,5
	brne L179
X129:
	.dbline 677
	.dbline 678
; 		 	  source = SET3_SDI34;
	ldi R24,24
	sts _source,R24
	.dbline 679
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 680
; 			  }
	xjmp L143
L179:
	.dbline 681
; 		 else{
	.dbline 682
; 		 	  source = SET3_SDI12;
	ldi R24,23
	sts _source,R24
	.dbline 683
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 684
; 			  }
	.dbline 685
; 		 break;
	xjmp L143
L181:
	.dbline 688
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
	.dbline 688
	.dbline 689
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 690
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 691
; 			  }
	xjmp L143
L182:
	.dbline 692
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L184
X132:
	.dbline 692
	.dbline 693
; 		 	  source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 694
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 695
; 			  }
	xjmp L143
L184:
	.dbline 696
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L186
X133:
	.dbline 696
	.dbline 697
; 		 	 source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 698
; 			 mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 699
; 			 }
	xjmp L143
L186:
	.dbline 700
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L188
X134:
	lds R24,_analog_available
	cpi R24,1
	brne L188
X135:
	.dbline 700
	.dbline 701
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 702
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 703
; 			  }
	xjmp L143
L188:
	.dbline 704
; 		 else{
	.dbline 705
; 		 	  source = SET3_SDI34;
	ldi R24,24
	sts _source,R24
	.dbline 706
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 707
; 			  }
	.dbline 708
; 		 break;
	xjmp L143
L190:
	.dbline 711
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
	.dbline 711
	.dbline 712
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 713
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 714
; 			  }
	xjmp L143
L191:
	.dbline 715
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L193
X138:
	lds R24,_audio_source_max
	cpi R24,5
	brne L193
X139:
	.dbline 715
	.dbline 716
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 717
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 718
; 			  }
	xjmp L143
L193:
	.dbline 719
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L195
X140:
	.dbline 719
	.dbline 720
; 		 	  source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 721
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 722
; 			  }
	xjmp L143
L195:
	.dbline 723
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L197
X141:
	.dbline 723
	.dbline 724
; 		 	  source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 725
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 726
; 			  }
	xjmp L143
L197:
	.dbline 727
; 		 else{
	.dbline 728
; 	          source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 729
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 730
; 			  }
	.dbline 731
; 		 break;
	xjmp L143
L199:
	.dbline 734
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
	.dbline 734
	.dbline 735
; 		 	  source = SET2_ANALOG;
	ldi R24,15
	sts _source,R24
	.dbline 736
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 737
; 			  }
	xjmp L143
L200:
	.dbline 738
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L202
X144:
	lds R24,_audio_source_max
	cpi R24,5
	brne L202
X145:
	.dbline 738
	.dbline 739
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 740
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 741
; 			  }
	xjmp L143
L202:
	.dbline 742
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L204
X146:
	lds R24,_audio_source_max
	cpi R24,5
	brne L204
X147:
	.dbline 742
	.dbline 743
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 744
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 745
; 			  }
	xjmp L143
L204:
	.dbline 746
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L206
X148:
	.dbline 746
	.dbline 747
; 		 	  source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 748
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 749
; 			  }
	xjmp L143
L206:
	.dbline 750
; 		 else{
	.dbline 751
; 		 	  source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 752
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 753
; 			  }
	.dbline 754
; 		 break;
	xjmp L143
L208:
	.dbline 757
; 
; 	 case SET2_AES110:
; 		 if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L209
X149:
	.dbline 757
	.dbline 758
; 		 	  source = SET2_AES75;
	ldi R24,16
	sts _source,R24
	.dbline 759
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 760
; 			  }
	xjmp L143
L209:
	.dbline 761
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L211
X150:
	lds R24,_analog_available
	cpi R24,1
	brne L211
X151:
	.dbline 761
	.dbline 762
; 		 	  source = SET2_ANALOG;
	ldi R24,15
	sts _source,R24
	.dbline 763
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 764
; 			  }
	xjmp L143
L211:
	.dbline 765
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L213
X152:
	lds R24,_audio_source_max
	cpi R24,5
	brne L213
X153:
	.dbline 765
	.dbline 766
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 767
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 768
; 			  }
	xjmp L143
L213:
	.dbline 769
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L215
X154:
	lds R24,_audio_source_max
	cpi R24,5
	brne L215
X155:
	.dbline 769
	.dbline 770
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 771
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 772
; 			  }
	xjmp L143
L215:
	.dbline 773
; 		 else{
	.dbline 774
; 		 	 source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 775
; 			 mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 776
; 			 }
	.dbline 777
; 		 break;
	xjmp L143
L217:
	.dbline 781
; 	
; 	 
; 	 case SET2_SDI12:
; 		 if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L218
X156:
	.dbline 781
	.dbline 782
; 		 	 source = SET2_AES110;
	ldi R24,17
	sts _source,R24
	.dbline 783
; 			 mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 784
; 			 }
	xjmp L143
L218:
	.dbline 785
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L220
X157:
	.dbline 785
	.dbline 786
; 		 	 source = SET2_AES75;
	ldi R24,16
	sts _source,R24
	.dbline 787
; 			 mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 788
; 			 }
	xjmp L143
L220:
	.dbline 789
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L222
X158:
	lds R24,_analog_available
	cpi R24,1
	brne L222
X159:
	.dbline 789
	.dbline 790
; 		 	  source = SET2_ANALOG;
	ldi R24,15
	sts _source,R24
	.dbline 791
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 792
; 			  }
	xjmp L143
L222:
	.dbline 793
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L224
X160:
	lds R24,_audio_source_max
	cpi R24,5
	brne L224
X161:
	.dbline 793
	.dbline 794
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 795
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 796
; 			  }
	xjmp L143
L224:
	.dbline 797
; 		 else{
	.dbline 798
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 799
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 800
; 			  }
	.dbline 801
; 		 break;
	xjmp L143
L226:
	.dbline 804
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
	.dbline 804
	.dbline 805
; 		 	  source = SET2_SDI12;
	ldi R24,18
	sts _source,R24
	.dbline 806
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 807
; 			  }
	xjmp L143
L227:
	.dbline 808
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L229
X164:
	.dbline 808
	.dbline 809
; 		 	  source = SET2_AES110;
	ldi R24,17
	sts _source,R24
	.dbline 810
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 811
; 			  }
	xjmp L143
L229:
	.dbline 812
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L231
X165:
	.dbline 812
	.dbline 813
; 		 	  source = SET2_AES75;
	ldi R24,16
	sts _source,R24
	.dbline 814
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 815
; 			  }
	xjmp L143
L231:
	.dbline 816
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L233
X166:
	lds R24,_analog_available
	cpi R24,1
	brne L233
X167:
	.dbline 816
	.dbline 817
; 		 	  source = SET2_ANALOG;
	ldi R24,15
	sts _source,R24
	.dbline 818
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 819
; 			  }
	xjmp L143
L233:
	.dbline 820
; 		 else{
	.dbline 821
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 822
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 823
; 			  }
	.dbline 824
; 		 break;
	xjmp L143
L235:
	.dbline 827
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
	.dbline 827
	.dbline 828
; 		 	  source = SET2_SDI34;
	ldi R24,19
	sts _source,R24
	.dbline 829
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 830
; 			  }
	xjmp L143
L236:
	.dbline 831
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L238
X170:
	lds R24,_audio_source_max
	cpi R24,5
	brne L238
X171:
	.dbline 831
	.dbline 832
; 		 	  source = SET2_SDI12;
	ldi R24,18
	sts _source,R24
	.dbline 833
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 834
; 			  }
	xjmp L143
L238:
	.dbline 835
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L240
X172:
	.dbline 835
	.dbline 836
; 		 	  source = SET2_AES110;
	ldi R24,17
	sts _source,R24
	.dbline 837
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 838
; 			  }
	xjmp L143
L240:
	.dbline 839
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L242
X173:
	.dbline 839
	.dbline 840
; 		 	  source = SET2_AES75;
	ldi R24,16
	sts _source,R24
	.dbline 841
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 842
; 			  }
	xjmp L143
L242:
	.dbline 843
; 		 else{
	.dbline 844
; 		 	  source = SET2_ANALOG;
	ldi R24,15
	sts _source,R24
	.dbline 845
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 846
; 			  }
	.dbline 847
; 		 break;
	xjmp L143
L244:
	.dbline 850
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
	.dbline 850
	.dbline 851
; 		 	  source = SET3_ANALOG;
	ldi R24,20
	sts _source,R24
	.dbline 852
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 853
; 			  }
	xjmp L143
L245:
	.dbline 854
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L247
X176:
	lds R24,_audio_source_max
	cpi R24,5
	brne L247
X177:
	.dbline 854
	.dbline 855
; 		 	  source = SET2_SDI34;
	ldi R24,19
	sts _source,R24
	.dbline 856
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 857
; 			  }
	xjmp L143
L247:
	.dbline 858
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L249
X178:
	lds R24,_audio_source_max
	cpi R24,5
	brne L249
X179:
	.dbline 858
	.dbline 859
; 		 	  source = SET2_SDI12;
	ldi R24,18
	sts _source,R24
	.dbline 860
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 861
; 			  }
	xjmp L143
L249:
	.dbline 862
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L251
X180:
	.dbline 862
	.dbline 863
; 		 	  source = SET2_AES110;
	ldi R24,17
	sts _source,R24
	.dbline 864
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 865
; 			  }
	xjmp L143
L251:
	.dbline 866
; 		 else{
	.dbline 867
; 		 	  source = SET2_AES75;
	ldi R24,16
	sts _source,R24
	.dbline 868
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 869
; 			  } 
	.dbline 870
; 		 break;
	xjmp L143
L253:
	.dbline 873
; 
; 	 case SET3_AES110:
; 		 if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L254
X181:
	.dbline 873
	.dbline 874
; 		 	 source = SET3_AES75;
	ldi R24,21
	sts _source,R24
	.dbline 875
; 			 mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 876
; 			 }
	xjmp L143
L254:
	.dbline 877
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L256
X182:
	lds R24,_analog_available
	cpi R24,1
	brne L256
X183:
	.dbline 877
	.dbline 878
; 		 	  source = SET3_ANALOG;
	ldi R24,20
	sts _source,R24
	.dbline 879
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 880
; 			  }
	xjmp L143
L256:
	.dbline 881
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L258
X184:
	lds R24,_audio_source_max
	cpi R24,5
	brne L258
X185:
	.dbline 881
	.dbline 882
; 		 	  source = SET2_SDI34;
	ldi R24,19
	sts _source,R24
	.dbline 883
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 884
; 			  }
	xjmp L143
L258:
	.dbline 885
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L260
X186:
	lds R24,_audio_source_max
	cpi R24,5
	brne L260
X187:
	.dbline 885
	.dbline 886
; 		 	  source = SET2_SDI12;
	ldi R24,18
	sts _source,R24
	.dbline 887
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 888
; 			  }
	xjmp L143
L260:
	.dbline 889
; 		 else{ 
	.dbline 890
; 		 	   source = SET2_AES110;
	ldi R24,17
	sts _source,R24
	.dbline 891
; 			   mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 892
; 			   }
	.dbline 893
; 		 break;
	xjmp L143
L262:
	.dbline 897
; 	
; 	 
; 	 case SET3_SDI12:
; 		 if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L263
X188:
	.dbline 897
	.dbline 898
; 		 	 source = SET3_AES110;
	ldi R24,22
	sts _source,R24
	.dbline 899
; 			 mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 900
; 			 }
	xjmp L143
L263:
	.dbline 901
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L265
X189:
	.dbline 901
	.dbline 902
; 		 	 source = SET3_AES75;
	ldi R24,21
	sts _source,R24
	.dbline 903
; 			 mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 904
; 			 }
	xjmp L143
L265:
	.dbline 905
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L267
X190:
	lds R24,_analog_available
	cpi R24,1
	brne L267
X191:
	.dbline 905
	.dbline 906
; 		 	  source = SET3_ANALOG;
	ldi R24,20
	sts _source,R24
	.dbline 907
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 908
; 			  }
	xjmp L143
L267:
	.dbline 909
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L269
X192:
	lds R24,_audio_source_max
	cpi R24,5
	brne L269
X193:
	.dbline 909
	.dbline 910
; 		 	  source = SET2_SDI34;
	ldi R24,19
	sts _source,R24
	.dbline 911
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 912
; 			  }
	xjmp L143
L269:
	.dbline 913
; 		 else{
	.dbline 914
; 		 	  source = SET2_SDI12;
	ldi R24,18
	sts _source,R24
	.dbline 915
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 916
; 			  }
	.dbline 917
; 		 break;
	xjmp L143
L271:
	.dbline 920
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
	.dbline 920
	.dbline 921
; 		 	  source = SET3_SDI12;
	ldi R24,23
	sts _source,R24
	.dbline 922
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 923
; 			  }
	xjmp L143
L272:
	.dbline 924
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L274
X196:
	.dbline 924
	.dbline 925
; 		 	  source = SET3_AES110;
	ldi R24,22
	sts _source,R24
	.dbline 926
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 927
; 			  }
	xjmp L143
L274:
	.dbline 928
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L276
X197:
	.dbline 928
	.dbline 929
; 		 	 source = SET3_AES75;
	ldi R24,21
	sts _source,R24
	.dbline 930
; 			 mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 931
; 			 }
	xjmp L143
L276:
	.dbline 932
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L278
X198:
	lds R24,_analog_available
	cpi R24,1
	brne L278
X199:
	.dbline 932
	.dbline 933
; 		 	  source = SET3_ANALOG;
	ldi R24,20
	sts _source,R24
	.dbline 934
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 935
; 			  }
	xjmp L143
L278:
	.dbline 936
; 		 else{
	.dbline 937
; 		 	  source = SET2_SDI34;
	ldi R24,19
	sts _source,R24
	.dbline 938
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 939
; 			  }
	.dbline 940
; 		 break;
	xjmp L143
L142:
	.dbline 944
; 		 
; 	 
; 	 default:
; 			NOP();
	nop
	.dbline 945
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
	.dbline 949
; 	}
; /**************************************************************************/
; void MODE6_TRANSLATE_PUSHBUTTONS(unsigned char data1)
; {
	.dbline 950
;  	if (input_refresh == YES){
	lds R24,_input_refresh
	cpi R24,1
	breq X297
	xjmp L282
X297:
X202:
	.dbline 950
	.dbline 951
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
	.dbline 953
; 	   case SOURCE_SCREEN:			// different source inputs
; 		 activity_counter = 0;		//reset the counter for supplementary screens
	clr R2
	clr R3
	sts _activity_counter+1,R3
	sts _activity_counter,R2
	.dbline 955
; 		 
; 		 communication_mode = SOURCE_SCREEN;
	ldi R24,1
	sts _communication_mode,R24
	.dbline 957
; 		 
;  		 if ((data1 & 0x02) != 0){ 	// input 4
	sbrs R10,1
	rjmp L288
X213:
	.dbline 957
	.dbline 964
;  	   	 	//refresh = YES;	   //you must update the screen to acknowledge the change
; 		 
; 			//preset = 0;
; 		    //input &= ~0xA9;
; 		    //preset_tally = 0;  				 // clear presets
; 			
; 			screen = PRESET_SCREEN;	 //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 965
; 		 	screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 966
;  	   	 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 968
; 		 	   
; 			communication_mode = PRESET_SCREEN;
	ldi R24,3
	sts _communication_mode,R24
	.dbline 970
; 		 
; 			if ((input & 0x40) == 0){
	lds R2,_input
	sbrc R2,6
	rjmp L290
X214:
	.dbline 970
	.dbline 971
; 			   input |=  0x40;	 // turn on input 4
	mov R24,R2
	ori R24,64
	sts _input,R24
	.dbline 972
; 			   input &= ~0x16;   // turn off input 1-3
	andi R24,233
	sts _input,R24
	.dbline 975
; 			   //input_number = NO4;
; 			   //s_input_number = NO4;
; 			   preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 976
; 			   preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 977
; 			   preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 979
; 			   	  
; 			   }
L290:
	.dbline 980
; 		 }
L288:
	.dbline 983
;  		 
; 		 
; 		 if ((data1 & 0x01) != 0){	 // preset D
	sbrs R10,0
	rjmp L292
X215:
	.dbline 983
	.dbline 990
; 		 	   //screen = PRESET_SCREEN;	 //next time in go to preset select screen
; 		 	   //screen_display = PRESET_SCREEN;	 // display the preset screen
;  	   	 	   //refresh = YES;	   //you must update the screen to acknowledge the change
; 		 	   
; 			   //communication_mode = PRESET_SCREEN;
; 		 
; 		 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1003
; 		 
; 			   //preset = 0;
; 		       //input &= ~0x56;
; 			   //preset_tally = 0;  				 // clear presets
; 			   
; /*			   input |= 0x02;	 // turn on input 1
; 			   input &= ~ 0x54;	 // turn off input 2-4
; 			   preset = chA;
; 			   preset_tally = input & MODE6_PRESET_MASK;
; 			   preset_selector = LEFT_AND_RIGHT;*/
; 			   
; 			
; 		 	   if ((input & 0x80) == 0){
	lds R2,_input
	sbrc R2,7
	rjmp L294
X216:
	.dbline 1003
	.dbline 1004
; 			   	  input |=  0x80;	  	 // turn on preset D
	mov R24,R2
	ori R24,128
	sts _input,R24
	.dbline 1008
; 			   	  //input &= ~0x29;    	 // turn off input A-C
; 			   	  //input_number = NO4;
; 			   	  //s_input_number = NO4;
; 				  presetD_active = YES;
	ldi R24,1
	sts _presetD_active,R24
	.dbline 1009
; 				  ext_volume = volume;
	lds R2,_volume
	sts _ext_volume,R2
	.dbline 1010
; 				  }
	xjmp L295
L294:
	.dbline 1011
; 			   else{
	.dbline 1012
; 			   	  input &= ~0x80;
	lds R24,_input
	andi R24,127
	sts _input,R24
	.dbline 1013
; 				  presetD_active = NO;
	clr R2
	sts _presetD_active,R2
	.dbline 1014
; 			      }
L295:
	.dbline 1015
; 		 	}
L292:
	.dbline 1018
; 
; 			
; 		 if ((data1 & 0x08) != 0){ 	// input 3
	sbrs R10,3
	rjmp L296
X217:
	.dbline 1018
	.dbline 1025
;  	   	 	//refresh = YES;	   //you must update the screen to acknowledge the change
; 		 
; 		 	//preset = 0;
; 		    //input &= ~0xA9;
; 		    //preset_tally = 0;  				 // clear presets
; 			
; 			screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1026
; 		 	screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1027
;  	   	 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1029
; 		 	   
; 			communication_mode = PRESET_SCREEN;
	ldi R24,3
	sts _communication_mode,R24
	.dbline 1031
; 			
; 			if ((input & 0x10) == 0){
	lds R2,_input
	sbrc R2,4
	rjmp L298
X218:
	.dbline 1031
	.dbline 1032
; 			   input |= 0x10;	 // turn on input 3
	mov R24,R2
	ori R24,16
	sts _input,R24
	.dbline 1033
; 			   input &= ~0x46;	 // turn off input 1,2 and 4
	andi R24,185
	sts _input,R24
	.dbline 1036
; 			   //input_number = NO3;
; 			   //s_input_number = NO3;
; 			   preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 1037
; 			   preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 1038
; 			   preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 1039
; 			   }
L298:
	.dbline 1040
; 		    }
L296:
	.dbline 1042
;  		 
; 			if ((data1 & 0x04) != 0){ 	// preset C
	sbrs R10,2
	rjmp L300
X219:
	.dbline 1042
	.dbline 1049
;  	   	 	   //screen = PRESET_SCREEN;	   //next time in go to preset select screen
; 		 	   //screen_display = PRESET_SCREEN;	 // display the preset screen
;  	   	 	   //refresh = YES;	   //you must update the screen to acknowledge the change
; 		 	   
; 			   //communication_mode = PRESET_SCREEN;
; 			   
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1056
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
	.dbline 1057
; 			   input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 1058
; 			   preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 1059
; 			   preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 1060
; 			   preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 1063
; 			   
; 		 
; 		 	   if ((input & 0x20) == 0){
	lds R2,_input
	sbrc R2,5
	rjmp L302
X220:
	.dbline 1063
	.dbline 1064
; 			   	  input |=  0x20;	  	 // turn on preset C
	mov R24,R2
	ori R24,32
	sts _input,R24
	.dbline 1065
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 1069
; 			   	  //preset = chC;
; 			   	  //preset_tally = input & PRESET_MASK;
; 				  //preset_selector = LEFT;
; 				  input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	.dbline 1070
; 			   	  s_input_number = NO3;
	sts _s_input_number,R24
	.dbline 1071
; 			      }
L302:
	.dbline 1072
; 		 	}
L300:
	.dbline 1075
; 		 	
; 		 
; 		 if ((data1 & 0x20) != 0){ 	// input 2
	sbrs R10,5
	rjmp L304
X221:
	.dbline 1075
	.dbline 1082
; 		 	//refresh = YES;	   //you must update the screen to acknowledge the change
; 		 
; 		 	//preset = 0;
; 		    //input &= ~0xA9;
; 		    //preset_tally = 0;  				 // clear presets
; 			
; 			screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1083
; 		 	screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1084
;  	   	 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1086
; 		 
; 		 	communication_mode = PRESET_SCREEN;
	ldi R24,3
	sts _communication_mode,R24
	.dbline 1089
; 			   
; 			
; 			if ((input & 0x04) == 0){
	lds R2,_input
	sbrc R2,2
	rjmp L306
X222:
	.dbline 1089
	.dbline 1090
; 			   input |= 0x04;	 // turn on input 2
	mov R24,R2
	ori R24,4
	sts _input,R24
	.dbline 1091
; 			   input &= ~0x52;	 // turn off input 1,3 and 4
	andi R24,173
	sts _input,R24
	.dbline 1094
; 			   //input_number = NO2;
; 			   //s_input_number = NO2;
; 			   preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 1095
; 			   preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 1096
; 			   preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 1097
; 			   }
L306:
	.dbline 1098
; 		 }
L304:
	.dbline 1100
;  		 
; 		 if ((data1 & 0x10) != 0){ 	// preset B
	sbrs R10,4
	rjmp L308
X223:
	.dbline 1100
	.dbline 1107
;  	   	 	   //screen = PRESET_SCREEN;	   //next time in go to preset select screen
; 		 	   //screen_display = PRESET_SCREEN;	 // display the preset screen
;  	   	 	   //refresh = YES;	   //you must update the screen to acknowledge the change
; 		 
; 		 	   //communication_mode = PRESET_SCREEN;
; 			   
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1114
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
	.dbline 1115
; 			   input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 1116
; 			   preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 1117
; 			   preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 1118
; 			   preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 1120
; 			   
; 		 	   if ((input & 0x08) == 0){
	lds R2,_input
	sbrc R2,3
	rjmp L310
X224:
	.dbline 1120
	.dbline 1121
; 			   	  input |=  0x08;	  	 // turn on preset B
	mov R24,R2
	ori R24,8
	sts _input,R24
	.dbline 1122
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 1126
; 			   	  //preset = chB;
; 			   	  //preset_tally = input & PRESET_MASK;
; 				  //preset_selector = LEFT;
; 				  input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	.dbline 1127
; 			   	  s_input_number = NO2;
	sts _s_input_number,R24
	.dbline 1129
; 			   
; 			   	  }
L310:
	.dbline 1130
; 		 	}
L308:
	.dbline 1132
; 		
; 		 if ((data1 & 0x40) != 0){ 	// input 1
	sbrs R10,6
	rjmp L312
X225:
	.dbline 1132
	.dbline 1139
; 		 	//refresh = YES;	   //you must update the screen to acknowledge the change
; 		 
; 		 	//preset = 0;
; 		    //input &= ~0xA9;
; 		    //preset_tally = 0;  				 // clear presets
; 			
; 			screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1140
; 		 	screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1141
;  	   	 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1143
; 		 
; 		 	communication_mode = PRESET_SCREEN;
	ldi R24,3
	sts _communication_mode,R24
	.dbline 1145
; 			
; 			if ((input & 0x02) == 0){
	lds R2,_input
	sbrc R2,1
	rjmp L314
X226:
	.dbline 1145
	.dbline 1146
; 			   input |= 0x02;	 // turn on input 1
	mov R24,R2
	ori R24,2
	sts _input,R24
	.dbline 1147
; 			   input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 1150
; 			   //input_number = NO1;
; 			   //s_input_number = NO1;
; 			   preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 1151
; 			   preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 1152
; 			   preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 1153
; 			   }
L314:
	.dbline 1154
; 		 }
L312:
	.dbline 1156
; 			 	
; 			if ((data1 & 0x80) != 0){ 	// preset A
	sbrs R10,7
	rjmp L316
X227:
	.dbline 1156
	.dbline 1162
;  	   	 	   //screen = PRESET_SCREEN;	   //next time in go to preset select screen
; 		 	   //screen_display = PRESET_SCREEN;	 // display the preset screen
;  	   	 	   //refresh = YES;	   //you must update the screen to acknowledge the change
; 		 
; 		 	   //communication_mode = PRESET_SCREEN;
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1168
; 		 
; 		 	   //preset = 0;
; 		       //input &= ~0xA9;
; 		       //preset_tally = 0;  				 // clear presets
; 			   
; 			   input |= 0x02;	 // turn on input 1
	lds R24,_input
	ori R24,2
	sts _input,R24
	.dbline 1169
; 			   input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 1172
; 			   //input_number = NO1;
; 			   //s_input_number = NO1;
; 			   preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 1173
; 			   preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 1174
; 			   preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 1177
; 			   
; 			
; 		 	   if ((input & 0x01) == 0){
	lds R2,_input
	sbrc R2,0
	rjmp L318
X228:
	.dbline 1177
	.dbline 1178
; 			   	  input |=  0x01;	  	 // turn on preset A
	mov R24,R2
	ori R24,1
	sts _input,R24
	.dbline 1179
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 1183
; 			   	  //preset = chA;
; 			   	  //preset_tally = input & PRESET_MASK;
; 				  //preset_selector = LEFT;
; 				  input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	.dbline 1184
; 			   	  s_input_number = NO1;
	sts _s_input_number,R24
	.dbline 1185
; 			   	  }
L318:
	.dbline 1186
; 		    }
L316:
	.dbline 1188
; 		   
; 		 SAVE_INPUT_SOURCE_INFORMATION();
	xcall _SAVE_INPUT_SOURCE_INFORMATION
	.dbline 1189
; 		 PROCESS_AUDIO_SOURCE(source);
	lds R16,_source
	xcall _PROCESS_AUDIO_SOURCE
	.dbline 1191
; 		 
; 		 break;
	xjmp L285
L320:
	.dbline 1194
; 		 
; 	case PRESET_SCREEN:			// different mix inputs
; 		 activity_counter = 0;
	clr R2
	clr R3
	sts _activity_counter+1,R3
	sts _activity_counter,R2
	.dbline 1195
; 		 screen_display = PRESET_SCREEN;	 // display the source screen
	ldi R24,3
	sts _screen_display,R24
	.dbline 1198
;  		 //information_refresh = YES; // send preset information
; 		 
; 		 communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 1199
; 		 communication_monitor_counter = 0;
	sts _communication_monitor_counter+1,R3
	sts _communication_monitor_counter,R2
	.dbline 1202
; 		 
;  		 //if ((data1 & 0x01) != 0){	 // preset D
; 		 if ((data1 & 0x02) != 0){		 //input 4
	sbrs R10,1
	rjmp L321
X229:
	.dbline 1202
	.dbline 1203
; 		 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1204
; 		 	   screen = PRESET_SCREEN;	 //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1205
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1207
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
	.dbline 1207
	.dbline 1210
; 			   	  //input |=  0x80;	  	 // turn on preset D
; 			   	  //input &= ~0x29;    	 // turn off input A-C
; 				  input |= 0x40;
	lds R24,_input
	ori R24,64
	sts _input,R24
	.dbline 1211
; 				  input &= ~0x16;
	andi R24,233
	sts _input,R24
	.dbline 1212
; 				  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 1213
; 			   	  preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 1214
; 				  preset_selector = RIGHT;
	ldi R24,1
	sts _preset_selector,R24
	.dbline 1215
; 			   	  }
	xjmp L324
L323:
	.dbline 1217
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
	.dbline 1217
	.dbline 1220
; 			   	  //input |=  0x80;	  	 // turn on preset D
; 			   	  //input &= ~0x29;    	 // turn off input A-C
; 				  input |= 0x40;
	mov R24,R2
	ori R24,64
	sts _input,R24
	.dbline 1221
; 				  input &= ~0x16;
	andi R24,233
	sts _input,R24
	.dbline 1222
; 				  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 1223
; 			   	  preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 1224
; 			   	  preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 1225
; 			 	  }
	xjmp L326
L325:
	.dbline 1226
; 			   else if (((input & 0x40) != 0) && (preset_selector == LEFT_AND_RIGHT)){
	lds R2,_input
	sbrs R2,6
	rjmp L327
X234:
	lds R24,_preset_selector
	cpi R24,2
	brne L327
X235:
	.dbline 1226
	.dbline 1227
; 			      input |= 0x40;
	mov R24,R2
	ori R24,64
	sts _input,R24
	.dbline 1228
; 				  input &= ~0x16;
	andi R24,233
	sts _input,R24
	.dbline 1229
; 				  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 1230
; 			   	  preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 1231
; 			   	  preset_selector = LEFT_PLUS_RIGHT;
	ldi R24,3
	sts _preset_selector,R24
	.dbline 1232
; 			 	  }
	xjmp L328
L327:
	.dbline 1233
; 			   else if (((input & 0x40) != 0) && (preset_selector == LEFT_PLUS_RIGHT)){
	lds R2,_input
	sbrs R2,6
	rjmp L329
X236:
	lds R24,_preset_selector
	cpi R24,3
	brne L329
X237:
	.dbline 1233
	.dbline 1234
; 			   	  input |= 0x40;
	mov R24,R2
	ori R24,64
	sts _input,R24
	.dbline 1235
; 				  input &= ~0x16;
	andi R24,233
	sts _input,R24
	.dbline 1236
; 				  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 1237
; 			   	  preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 1238
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 1239
; 			   	  }
	xjmp L330
L329:
	.dbline 1240
; 			   else{
	.dbline 1241
; 			   	  input |= 0x40;
	lds R24,_input
	ori R24,64
	sts _input,R24
	.dbline 1242
; 				  input &= ~0x16;
	andi R24,233
	sts _input,R24
	.dbline 1243
; 				  preset = chD;
	ldi R24,68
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
L330:
L328:
L326:
L324:
	.dbline 1247
; 		 	}
L321:
	.dbline 1249
; 		 	//if ((data1 & 0x04) != 0){ 	// preset C
; 			if ((data1 & 0x08) != 0){
	sbrs R10,3
	rjmp L331
X238:
	.dbline 1249
	.dbline 1250
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1251
; 		 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1252
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1255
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
	.dbline 1255
	.dbline 1258
; 			   	  //input |=  0x20;	  	 // turn on preset C
; 			   	  //input &= ~0x89;    	 // turn off input A,B,D
; 				  input |= 0x10;
	lds R24,_input
	ori R24,16
	sts _input,R24
	.dbline 1259
; 				  input &= ~0x46;
	andi R24,185
	sts _input,R24
	.dbline 1260
; 				  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 1261
; 			   	  preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 1262
; 				  preset_selector = RIGHT;
	ldi R24,1
	sts _preset_selector,R24
	.dbline 1263
; 			   	  }
	xjmp L334
L333:
	.dbline 1265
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
	.dbline 1265
	.dbline 1268
; 			   	  //input |=  0x20;	  	 // turn on preset C
; 			   	  //input &= ~0x89;    	 // turn off input A,B,D
; 				  input |= 0x10;
	mov R24,R2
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
; 				  preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 1273
; 			   	  }
	xjmp L336
L335:
	.dbline 1275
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
	.dbline 1275
	.dbline 1278
; 			   	  //input |=  0x20;	  	 // turn on preset C
; 			   	  //input &= ~0x89;    	 // turn off input A,B,D
; 				  input |= 0x10;
	mov R24,R2
	ori R24,16
	sts _input,R24
	.dbline 1279
; 				  input &= ~0x46;
	andi R24,185
	sts _input,R24
	.dbline 1280
; 				  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 1281
; 			   	  preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 1282
; 				  preset_selector = LEFT_PLUS_RIGHT;
	ldi R24,3
	sts _preset_selector,R24
	.dbline 1283
; 			   	  }
	xjmp L338
L337:
	.dbline 1284
; 			   else if (((input & 0x10) != 0) && (preset_selector == LEFT_PLUS_RIGHT)){
	lds R2,_input
	sbrs R2,4
	rjmp L339
X245:
	lds R24,_preset_selector
	cpi R24,3
	brne L339
X246:
	.dbline 1284
	.dbline 1285
; 			   	  input |= 0x10;
	mov R24,R2
	ori R24,16
	sts _input,R24
	.dbline 1286
; 				  input &= ~0x46;
	andi R24,185
	sts _input,R24
	.dbline 1287
; 				  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 1288
; 			   	  preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 1289
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 1290
; 			   	  }
	xjmp L340
L339:
	.dbline 1291
; 			   else{
	.dbline 1292
; 			   	  input |= 0x10;
	lds R24,_input
	ori R24,16
	sts _input,R24
	.dbline 1293
; 				  input &= ~0x46;
	andi R24,185
	sts _input,R24
	.dbline 1294
; 				  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 1295
; 			   	  preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 1296
; 				  preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 1297
; 			   	  }
L340:
L338:
L336:
L334:
	.dbline 1298
; 		 	}
L331:
	.dbline 1300
; 		 	//if ((data1 & 0x10) != 0){ 	// preset B
; 			if ((data1 & 0x20) != 0){
	sbrs R10,5
	rjmp L341
X247:
	.dbline 1300
	.dbline 1301
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1302
; 		 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1303
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1306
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
	.dbline 1306
	.dbline 1309
; 			   	  //input |=  0x08;	  	 // turn on preset B
; 			   	  //input &= ~0xA1;    	 // turn off input A,C,D
; 				  input |= 0x04;
	lds R24,_input
	ori R24,4
	sts _input,R24
	.dbline 1310
; 				  input &= ~0x52;
	andi R24,173
	sts _input,R24
	.dbline 1311
; 				  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 1312
; 			   	  preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 1313
; 				  preset_selector = RIGHT;
	ldi R24,1
	sts _preset_selector,R24
	.dbline 1314
; 			   	  }
	xjmp L344
L343:
	.dbline 1316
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
	.dbline 1316
	.dbline 1319
; 			   	  //input |=  0x08;	  	 // turn on preset B
; 			   	  //input &= ~0xA1;    	 // turn off input A,C,D
; 				  input |= 0x04;
	mov R24,R2
	ori R24,4
	sts _input,R24
	.dbline 1320
; 				  input &= ~0x52;
	andi R24,173
	sts _input,R24
	.dbline 1321
; 				  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 1322
; 			   	  preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 1323
; 				  preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 1324
; 			   	  }
	xjmp L346
L345:
	.dbline 1326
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
	.dbline 1326
	.dbline 1329
; 			   	  //input |=  0x08;	  	 // turn on preset B
; 			   	  //input &= ~0xA1;    	 // turn off input A,C,D
; 				  input |= 0x04;
	mov R24,R2
	ori R24,4
	sts _input,R24
	.dbline 1330
; 				  input &= ~0x52;
	andi R24,173
	sts _input,R24
	.dbline 1331
; 				  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 1332
; 			   	  preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 1333
; 				  preset_selector = LEFT_PLUS_RIGHT;
	ldi R24,3
	sts _preset_selector,R24
	.dbline 1334
; 			   	  }
	xjmp L348
L347:
	.dbline 1335
; 			   else if (((input & 0x04) != 0) && (preset_selector == LEFT_PLUS_RIGHT)){
	lds R2,_input
	sbrs R2,2
	rjmp L349
X254:
	lds R24,_preset_selector
	cpi R24,3
	brne L349
X255:
	.dbline 1335
	.dbline 1336
; 				  input |= 0x04;
	mov R24,R2
	ori R24,4
	sts _input,R24
	.dbline 1337
; 				  input &= ~0x52;
	andi R24,173
	sts _input,R24
	.dbline 1338
; 				  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 1339
; 			   	  preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 1340
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 1341
; 			   	  }
	xjmp L350
L349:
	.dbline 1342
; 			   else{
	.dbline 1343
; 				  input |= 0x04;
	lds R24,_input
	ori R24,4
	sts _input,R24
	.dbline 1344
; 				  input &= ~0x52;
	andi R24,173
	sts _input,R24
	.dbline 1345
; 				  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 1346
; 			   	  preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 1347
; 				  preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 1348
; 			   	  }
L350:
L348:
L346:
L344:
	.dbline 1349
; 		 	}
L341:
	.dbline 1351
; 		 	//if ((data1 & 0x80) != 0){ 	// preset A
; 			if ((data1 & 0x40) != 0){
	sbrs R10,6
	rjmp L351
X256:
	.dbline 1351
	.dbline 1352
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1353
; 		 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1354
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1357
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
	.dbline 1357
	.dbline 1360
; 			   	  //input |=  0x01;	  	 // turn on preset A
; 			   	  //input &= ~0xA8;    	 // turn off input B-D
; 				  input |= 0x02;
	lds R24,_input
	ori R24,2
	sts _input,R24
	.dbline 1361
; 				  input &= ~0x54;
	andi R24,171
	sts _input,R24
	.dbline 1362
; 				  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 1363
; 			   	  preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 1364
; 				  preset_selector = RIGHT;
	ldi R24,1
	sts _preset_selector,R24
	.dbline 1365
; 			   	  }
	xjmp L354
L353:
	.dbline 1367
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
	.dbline 1367
	.dbline 1370
; 			   	  //input |=  0x01;	  	 // turn on preset A
; 			   	  //input &= ~0xA8;    	 // turn off input B-D
; 				  input |= 0x02;
	mov R24,R2
	ori R24,2
	sts _input,R24
	.dbline 1371
; 				  input &= ~0x54;
	andi R24,171
	sts _input,R24
	.dbline 1372
; 				  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 1373
; 			   	  preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 1374
; 				  preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 1375
; 			   	  }
	xjmp L356
L355:
	.dbline 1377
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
	.dbline 1377
	.dbline 1380
; 			   	  //input |=  0x01;	  	 // turn on preset A
; 			   	  //input &= ~0xA8;    	 // turn off input B-D
; 				  input |= 0x02;
	mov R24,R2
	ori R24,2
	sts _input,R24
	.dbline 1381
; 				  input &= ~0x54;
	andi R24,171
	sts _input,R24
	.dbline 1382
; 				  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 1383
; 			   	  preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 1384
; 				  preset_selector = LEFT_PLUS_RIGHT;
	ldi R24,3
	sts _preset_selector,R24
	.dbline 1385
; 			   	  }
	xjmp L358
L357:
	.dbline 1386
; 			   else if (((input & 0x02) != 0) && (preset_selector == LEFT_PLUS_RIGHT)){
	lds R2,_input
	sbrs R2,1
	rjmp L359
X263:
	lds R24,_preset_selector
	cpi R24,3
	brne L359
X264:
	.dbline 1386
	.dbline 1387
; 			   	  input |= 0x02;
	mov R24,R2
	ori R24,2
	sts _input,R24
	.dbline 1388
; 				  input &= ~0x54;
	andi R24,171
	sts _input,R24
	.dbline 1389
; 				  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 1390
; 			   	  preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 1391
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 1392
; 			   	  }
	xjmp L360
L359:
	.dbline 1393
; 			   else{
	.dbline 1394
; 			   	  input |= 0x02;
	lds R24,_input
	ori R24,2
	sts _input,R24
	.dbline 1395
; 				  input &= ~0x54;
	andi R24,171
	sts _input,R24
	.dbline 1396
; 				  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 1397
; 			   	  preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 1398
; 				  preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 1399
; 			   	  }
L360:
L358:
L356:
L354:
	.dbline 1400
; 		    }
L351:
	.dbline 1405
; 		 
; 		 // SOURCE CHANGES
; 		 
; 		 //if ((data1 & 0x02) != 0){ 	// input 4
; 		 if ((data1 & 0x01) != 0){
	sbrs R10,0
	rjmp L361
X265:
	.dbline 1405
	.dbline 1407
; 		 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 1408
; 		 	screen_display = INFORMATION_SCREEN;	 // display the source screen
	sts _screen_display,R2
	.dbline 1420
; 		 	
; 			//preset = 0;
; 		    //input &= ~0x56;
; 			//preset_tally = 0;  				 // clear presets
; 			
; /*			input |= 0x02;	 // turn on input 1
; 			input &= ~ 0x54;	 // turn off input 2-4
; 			preset = chA;
; 			preset_tally = input & MODE6_PRESET_MASK;
; 			preset_selector = LEFT_AND_RIGHT;*/
; 			 	  
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1422
; 		 
; 		 	communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 1434
; 		 
; 			//if ((input & 0x40) == 0){
; /*			if ((input & 0x80) == 0){
; 			   //input |=  0x40;	 // turn on input 4
; 			   //input &= ~0x16;   // turn off input 1-3
; 			   input |= 0x80;
; 			   input &= ~0x29;
; 			   input_number = NO4;
; 			   s_input_number = NO4;
; 			   }*/
; 			   
; 			   if ((input & 0x80) == 0){
	lds R2,_input
	sbrc R2,7
	rjmp L363
X266:
	.dbline 1434
	.dbline 1435
; 			   	  input |=  0x80;	  	 // turn on preset D
	mov R24,R2
	ori R24,128
	sts _input,R24
	.dbline 1439
; 			   	  //input &= ~0x29;    	 // turn off input A-C
; 			   	  //input_number = NO4;
; 			   	  //s_input_number = NO4;
; 				  presetD_active = YES;
	ldi R24,1
	sts _presetD_active,R24
	.dbline 1440
; 				  ext_volume = volume;
	lds R2,_volume
	sts _ext_volume,R2
	.dbline 1441
; 				  }
	xjmp L364
L363:
	.dbline 1442
; 			   else{
	.dbline 1443
; 			   	  input &= ~0x80;
	lds R24,_input
	andi R24,127
	sts _input,R24
	.dbline 1444
; 				  presetD_active = NO;
	clr R2
	sts _presetD_active,R2
	.dbline 1445
; 			      }
L364:
	.dbline 1448
; 		 				   
; 		 //PROCESS_PRESET_SOURCES();
; 		 }
L361:
	.dbline 1450
; 		 //if ((data1 & 0x08) != 0){ 	// input 3
; 		 if ((data1 & 0x04) != 0){
	sbrs R10,2
	rjmp L365
X267:
	.dbline 1450
	.dbline 1452
; 		 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 1453
; 		 	screen_display = INFORMATION_SCREEN;	 // display the source screen
	sts _screen_display,R2
	.dbline 1458
; 		 	//preset = 0;
; 		    //input &= ~0x56;
; 			//preset_tally = 0;  				 // clear presets
; 			
; 			input |= 0x02;	 // turn on input 1
	lds R24,_input
	ori R24,2
	sts _input,R24
	.dbline 1459
; 			input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 1460
; 			preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 1461
; 			preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 1462
; 			preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 1464
; 			   	  
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1466
; 		 
; 		 	communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 1469
; 		 
; 			//if ((input & 0x10) == 0){
; 			if ((input & 0x20) == 0){
	lds R2,_input
	sbrc R2,5
	rjmp L367
X268:
	.dbline 1469
	.dbline 1472
; 			   //input |= 0x10;	 // turn on input 3
; 			   //input &= ~0x46;	 // turn off input 1,2 and 4
; 			   input |= 0x20;
	mov R24,R2
	ori R24,32
	sts _input,R24
	.dbline 1473
; 			   input &= ~0x89;
	andi R24,118
	sts _input,R24
	.dbline 1474
; 			   input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	.dbline 1475
; 			   s_input_number = NO3;
	sts _s_input_number,R24
	.dbline 1476
; 			   }
L367:
	.dbline 1477
; 		  PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 1478
; 		 }
L365:
	.dbline 1480
;  		 //if ((data1 & 0x20) != 0){ 	// input 2
; 		 if ((data1 & 0x10) != 0){
	sbrs R10,4
	rjmp L369
X269:
	.dbline 1480
	.dbline 1482
; 		 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 1483
; 		 	screen_display = INFORMATION_SCREEN;	 // display the source screen
	sts _screen_display,R2
	.dbline 1488
; 		 	//preset = 0;
; 		    //input &= ~0x56;
; 			//preset_tally = 0;  				 // clear presets
; 			
; 			input |= 0x02;	 // turn on input 1
	lds R24,_input
	ori R24,2
	sts _input,R24
	.dbline 1489
; 			input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 1490
; 			preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 1491
; 			preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 1492
; 			preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 1494
; 			   	  
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1496
; 		    
; 			communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 1499
; 		 
; 			//if ((input & 0x04) == 0){
; 			if ((input & 0x08) == 0){
	lds R2,_input
	sbrc R2,3
	rjmp L371
X270:
	.dbline 1499
	.dbline 1502
; 			   //input |= 0x04;	 // turn on input 2
; 			   //input &= ~0x52;	 // turn off input 1,3 and 4
; 			   input |= 0x08;
	mov R24,R2
	ori R24,8
	sts _input,R24
	.dbline 1503
; 			   input &= ~0xA1;
	andi R24,94
	sts _input,R24
	.dbline 1504
; 			   input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	.dbline 1505
; 			   s_input_number = NO2;
	sts _s_input_number,R24
	.dbline 1506
; 			   }
L371:
	.dbline 1507
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 1508
; 		 }
L369:
	.dbline 1510
;  		 //if ((data1 & 0x40) != 0){ 	// input 1
; 		 if ((data1 & 0x80) != 0){
	sbrs R10,7
	rjmp L373
X271:
	.dbline 1510
	.dbline 1512
; 		 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		    screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 1513
; 		 	screen_display = INFORMATION_SCREEN;	 // display the source screen
	sts _screen_display,R2
	.dbline 1519
; 		 	//preset = 0;
; 		    //input &= ~0x56;
; 			//preset_tally = 0;  				 // clear presets
; 			
; 			
; 			input |= 0x02;
	lds R24,_input
	ori R24,2
	sts _input,R24
	.dbline 1520
; 			input &= ~0x54;
	andi R24,171
	sts _input,R24
	.dbline 1521
; 			preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 1522
; 			preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 1523
; 			preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 1525
; 			   	  
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1527
; 		 
; 		    communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 1530
; 		 
; 			//if ((input & 0x02) == 0){
; 			if ((input & 0x01) == 0){
	lds R2,_input
	sbrc R2,0
	rjmp L375
X272:
	.dbline 1530
	.dbline 1533
; 			   //input |= 0x02;	 // turn on input 1
; 			   //input &= ~ 0x54;	 // turn off input 2-4
; 			   input |= 0x01;
	mov R24,R2
	ori R24,1
	sts _input,R24
	.dbline 1534
; 			   input &= ~0xA8;
	andi R24,87
	sts _input,R24
	.dbline 1535
; 			   input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	.dbline 1536
; 			   s_input_number = NO1;
	sts _s_input_number,R24
	.dbline 1537
; 			   }
L375:
	.dbline 1538
; 		   PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 1539
; 		   }
L373:
	.dbline 1541
; 		   
; 		 SAVE_INPUT_SOURCE_INFORMATION();
	xcall _SAVE_INPUT_SOURCE_INFORMATION
	.dbline 1542
; 	  	 PROCESS_AUDIO_SOURCE(source);
	lds R16,_source
	xcall _PROCESS_AUDIO_SOURCE
	.dbline 1544
; 		 
; 		 break;
	xjmp L285
L377:
	.dbline 1547
; 	
; 	case LEFT_MIX_SCREEN:
; 		 refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1549
; 		 
; 		 communication_mode = LEFT_MIX_SCREEN;
	ldi R24,11
	sts _communication_mode,R24
	.dbline 1551
; 		 
; 		 if (preset_index == PRESETA){
	lds R2,_preset_index
	tst R2
	brne L378
X273:
	.dbline 1551
	.dbline 1552
; 			STORE_MIX_CHANNELS_VALUESA_L(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESA_L
	.dbline 1553
; 			REFRESH_MIX_OUTPUT_LEDSA_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSA_L
	.dbline 1554
; 			command1 = mix_channelsA_Ldata;
	lds R2,_mix_channelsA_Ldata
	sts _command1,R2
	.dbline 1555
; 			}
L378:
	.dbline 1557
; 		 
; 		 if (preset_index == PRESETB){
	lds R24,_preset_index
	cpi R24,1
	brne L380
X274:
	.dbline 1557
	.dbline 1558
; 		 	STORE_MIX_CHANNELS_VALUESB_L(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESB_L
	.dbline 1559
; 			REFRESH_MIX_OUTPUT_LEDSB_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSB_L
	.dbline 1560
; 			command1 = mix_channelsB_Ldata;
	lds R2,_mix_channelsB_Ldata
	sts _command1,R2
	.dbline 1561
; 			}
L380:
	.dbline 1563
; 		 
; 		 if (preset_index == PRESETC){
	lds R24,_preset_index
	cpi R24,2
	brne L382
X275:
	.dbline 1563
	.dbline 1564
; 		 	STORE_MIX_CHANNELS_VALUESC_L(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESC_L
	.dbline 1565
; 			REFRESH_MIX_OUTPUT_LEDSC_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSC_L
	.dbline 1566
; 			command1 = mix_channelsC_Ldata;
	lds R2,_mix_channelsC_Ldata
	sts _command1,R2
	.dbline 1567
; 			}
L382:
	.dbline 1569
; 		 
; 		 if (preset_index == PRESETD){
	lds R24,_preset_index
	cpi R24,3
	brne L384
X276:
	.dbline 1569
	.dbline 1570
; 		 	STORE_MIX_CHANNELS_VALUESD_L(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESD_L
	.dbline 1571
; 			REFRESH_MIX_OUTPUT_LEDSD_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSD_L
	.dbline 1572
; 			command1 = mix_channelsD_Ldata;
	lds R2,_mix_channelsD_Ldata
	sts _command1,R2
	.dbline 1573
; 			}
L384:
	.dbline 1575
; 			
; 		 user_change = YES;		   // do not show the MIX SETUP window
	ldi R24,1
	sts _user_change,R24
	.dbline 1577
; 		 		  
; 		 break;
	xjmp L285
L391:
	.dbline 1600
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
	.dbline 1602
; 		 
; 		 communication_mode = RIGHT_MIX_SCREEN;
	ldi R24,12
	sts _communication_mode,R24
	.dbline 1604
; 		 
; 		 if (preset_index == PRESETA){
	lds R2,_preset_index
	tst R2
	brne L392
X277:
	.dbline 1604
	.dbline 1605
; 			STORE_MIX_CHANNELS_VALUESA_R(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESA_R
	.dbline 1606
; 			REFRESH_MIX_OUTPUT_LEDSA_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSA_R
	.dbline 1607
; 			command2 = mix_channelsA_Rdata;
	lds R2,_mix_channelsA_Rdata
	sts _command2,R2
	.dbline 1608
; 			}
L392:
	.dbline 1609
; 		 if (preset_index == PRESETB){
	lds R24,_preset_index
	cpi R24,1
	brne L394
X278:
	.dbline 1609
	.dbline 1610
; 		    STORE_MIX_CHANNELS_VALUESB_R(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESB_R
	.dbline 1611
; 			REFRESH_MIX_OUTPUT_LEDSB_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSB_R
	.dbline 1612
; 			command2 = mix_channelsB_Rdata;
	lds R2,_mix_channelsB_Rdata
	sts _command2,R2
	.dbline 1613
; 			}
L394:
	.dbline 1614
; 		 if (preset_index == PRESETC){
	lds R24,_preset_index
	cpi R24,2
	brne L396
X279:
	.dbline 1614
	.dbline 1615
; 		 	STORE_MIX_CHANNELS_VALUESC_R(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESC_R
	.dbline 1616
; 			REFRESH_MIX_OUTPUT_LEDSC_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSC_R
	.dbline 1617
; 			command2 = mix_channelsC_Rdata;
	lds R2,_mix_channelsC_Rdata
	sts _command2,R2
	.dbline 1618
; 			}
L396:
	.dbline 1619
; 		 if (preset_index == PRESETD){
	lds R24,_preset_index
	cpi R24,3
	brne L398
X280:
	.dbline 1619
	.dbline 1620
; 		 	STORE_MIX_CHANNELS_VALUESD_R(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESD_R
	.dbline 1621
; 			REFRESH_MIX_OUTPUT_LEDSD_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSD_R
	.dbline 1622
; 			command2 = mix_channelsD_Rdata;
	lds R2,_mix_channelsD_Rdata
	sts _command2,R2
	.dbline 1623
; 			}
L398:
	.dbline 1625
; 			
; 		 user_change = YES;		   // do not show the MIX SETUP window
	ldi R24,1
	sts _user_change,R24
	.dbline 1627
; 		 		  
; 		 break;
	xjmp L285
L284:
	.dbline 1631
; 		 
; 	default:			// different source inputs
;  		 //refresh = YES;	   //you must update the screen to acknowledge the change
; 		 PROCESS_AUDIO_SOURCE(source);
	lds R16,_source
	xcall _PROCESS_AUDIO_SOURCE
	.dbline 1632
; 		 activity_counter = 0;		//reset the counter for supplementary screens
	clr R2
	clr R3
	sts _activity_counter+1,R3
	sts _activity_counter,R2
	.dbline 1634
; 
; 		 communication_monitor_counter = 0;
	sts _communication_monitor_counter+1,R3
	sts _communication_monitor_counter,R2
	.dbline 1637
; 		 		   
; 		 //if (mode6_setup != SET1){
; 		if ((data1 & 0x02) != 0){ 	// input 4
	sbrs R10,1
	rjmp L400
X281:
	.dbline 1637
	.dbline 1646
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
	.dbline 1647
; 		 	screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1649
;  	   	 	   
; 			communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 1651
; 		    
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1654
; 			
; 		    
; 			if ((input & 0x40) == 0){
	lds R2,_input
	sbrc R2,6
	rjmp L402
X282:
	.dbline 1654
	.dbline 1655
; 			   input |=  0x40;	 // turn on input 4
	mov R24,R2
	ori R24,64
	sts _input,R24
	.dbline 1656
; 			   input &= ~0x16;   // turn off input 1-3
	andi R24,233
	sts _input,R24
	.dbline 1659
; 			   //input_number = NO4;
; 			   //s_input_number = NO4;
; 			   preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 1660
; 			   preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 1661
; 			   preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 1662
; 			   }
L402:
	.dbline 1664
; 		   //PROCESS_PRESET_SOURCES();
; 		   }
L400:
	.dbline 1667
; 		 
; 			
; 			if ((data1 & 0x01) != 0){	 // preset D
	sbrs R10,0
	rjmp L404
X283:
	.dbline 1667
	.dbline 1675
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
	.dbline 1686
; 		 	   //preset = 0;
; 		 	   //input &= ~0x56;
; 			   //preset_tally = 0;  				 // clear presets
; 			   
; /*			   input |= 0x02;	 // turn on input 1
; 			   input &= ~ 0x54;	 // turn off input 2-4
; 			   preset = chA;
; 			   preset_tally = input & MODE6_PRESET_MASK;
; 			   preset_selector = LEFT_AND_RIGHT;*/
; 			   
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1688
; 		 	
; 			   communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 1701
; 		    
; 			
; /*		 	   if ((input & 0x80) == 0){
; 			   	  input |=  0x80;	  	 // turn on preset D
; 			   	  input &= ~0x29;    	 // turn off input A-C
; 			   	  //preset = chD;
; 			   	  //preset_tally = input & MODE6_PRESET_MASK;
; 				  //preset_selector = LEFT;
; 				  input_number = NO4;
; 			   	  s_input_number = NO4;
; 			   	  }*/
; 			
; 			if ((input & 0x80) == 0){
	lds R2,_input
	sbrc R2,7
	rjmp L406
X284:
	.dbline 1701
	.dbline 1702
; 			   	  input |=  0x80;	  	 // turn on preset D
	mov R24,R2
	ori R24,128
	sts _input,R24
	.dbline 1706
; 			   	  //input &= ~0x29;    	 // turn off input A-C
; 			   	  //input_number = NO4;
; 			   	  //s_input_number = NO4;
; 				  presetD_active = YES;
	ldi R24,1
	sts _presetD_active,R24
	.dbline 1707
; 				  ext_volume = volume;
	lds R2,_volume
	sts _ext_volume,R2
	.dbline 1708
; 				  }
	xjmp L407
L406:
	.dbline 1709
; 			   else{
	.dbline 1710
; 			   	  input &= ~0x80;
	lds R24,_input
	andi R24,127
	sts _input,R24
	.dbline 1711
; 				  presetD_active = NO;
	clr R2
	sts _presetD_active,R2
	.dbline 1712
; 			      }
L407:
	.dbline 1717
; 		 	
; 		 	   
; 			   //PROCESS_PRESET_SOURCES();
; 		   
; 			}
L404:
	.dbline 1719
; 			
; 		if ((data1 & 0x08) != 0){ 	// input 3
	sbrs R10,3
	rjmp L408
X285:
	.dbline 1719
	.dbline 1729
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
	.dbline 1730
; 		 	screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1732
;  	   	 	   
; 			communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 1734
; 		 			   
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1736
; 			
; 		 	if ((input & 0x10) == 0){
	lds R2,_input
	sbrc R2,4
	rjmp L410
X286:
	.dbline 1736
	.dbline 1737
; 			   input |= 0x10;	 // turn on input 3
	mov R24,R2
	ori R24,16
	sts _input,R24
	.dbline 1738
; 			   input &= ~0x46;	 // turn off input 1,2 and 4
	andi R24,185
	sts _input,R24
	.dbline 1741
; 			   //input_number = NO3;
; 			   //s_input_number = NO3;
; 			   preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 1742
; 			   preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 1743
; 			   preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 1744
; 			   }
L410:
	.dbline 1746
; 		  //PROCESS_PRESET_SOURCES();
; 		  }
L408:
	.dbline 1748
;  		 
; 		 	if ((data1 & 0x04) != 0){ 	// preset C
	sbrs R10,2
	rjmp L412
X287:
	.dbline 1748
	.dbline 1755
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
	.dbline 1757
; 		 	
; 			   communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 1763
; 						
; 			   //preset = 0;
; 		 	   //input &= ~0x56;
; 			   //preset_tally = 0;  				 // clear presets
; 			   
; 			   input |= 0x02;	 // turn on input 1
	lds R24,_input
	ori R24,2
	sts _input,R24
	.dbline 1764
; 			   input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 1765
; 			   preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 1766
; 			   preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 1767
; 			   preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 1769
; 			   
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1771
; 		 	   
; 		 	   if ((input & 0x20) == 0){
	lds R2,_input
	sbrc R2,5
	rjmp L414
X288:
	.dbline 1771
	.dbline 1772
; 			   	  input |=  0x20;	  	 // turn on preset C
	mov R24,R2
	ori R24,32
	sts _input,R24
	.dbline 1773
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 1777
; 			   	  //preset = chC;
; 			   	  //preset_tally = input & MODE6_PRESET_MASK;
; 				  //preset_selector = LEFT;
; 				  input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	.dbline 1778
; 			   	  s_input_number = NO3;
	sts _s_input_number,R24
	.dbline 1779
; 			   	  }
L414:
	.dbline 1780
; 			   PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 1782
; 		  
; 		 	}
L412:
	.dbline 1784
; 			
; 		if ((data1 & 0x20) != 0){ 	// input 2
	sbrs R10,5
	rjmp L416
X289:
	.dbline 1784
	.dbline 1794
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
	.dbline 1795
; 		 	screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1797
;  	   	 	   
; 			communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 1799
; 		 
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1801
; 			
; 		 	if ((input & 0x04) == 0){
	lds R2,_input
	sbrc R2,2
	rjmp L418
X290:
	.dbline 1801
	.dbline 1802
; 			   input |= 0x04;	 // turn on input 2
	mov R24,R2
	ori R24,4
	sts _input,R24
	.dbline 1803
; 			   input &= ~0x52;	 // turn off input 1,3 and 4
	andi R24,173
	sts _input,R24
	.dbline 1806
; 			   //input_number = NO2;
; 			   //s_input_number = NO2;
; 			   preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 1807
; 			   preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 1808
; 			   preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 1809
; 			   }
L418:
	.dbline 1811
; 		   //PROCESS_PRESET_SOURCES();
; 		   }
L416:
	.dbline 1813
;  		 
; 		 	if ((data1 & 0x10) != 0){ 	// preset B
	sbrs R10,4
	rjmp L420
X291:
	.dbline 1813
	.dbline 1820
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
	.dbline 1822
; 		 	
; 			   communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 1828
; 			
; 			   //preset = 0;
; 		 	   //input &= ~0x56;
; 			   //preset_tally = 0;  				 // clear presets
; 			   
; 			   input |= 0x02;	 // turn on input 1
	lds R24,_input
	ori R24,2
	sts _input,R24
	.dbline 1829
; 			   input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 1830
; 			   preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 1831
; 			   preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 1832
; 			   preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 1835
; 			   
; 			   
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1837
; 		 	   
; 		 	   if ((input & 0x08) == 0){
	lds R2,_input
	sbrc R2,3
	rjmp L422
X292:
	.dbline 1837
	.dbline 1838
; 			   	  input |=  0x08;	  	 // turn on preset B
	mov R24,R2
	ori R24,8
	sts _input,R24
	.dbline 1839
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 1843
; 			   	  //preset = chB;
; 			   	  //preset_tally = input & MODE6_PRESET_MASK;
; 				  //preset_selector = LEFT;
; 			   	  input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	.dbline 1844
; 			   	  s_input_number = NO2;
	sts _s_input_number,R24
	.dbline 1845
; 			      }
L422:
	.dbline 1847
; 			
; 			   PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 1848
; 		     }
L420:
	.dbline 1850
; 		 	
; 		if ((data1 & 0x40) != 0){ 	// input 1
	sbrs R10,6
	rjmp L424
X293:
	.dbline 1850
	.dbline 1860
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
	.dbline 1861
; 		 	screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1863
;  	   	 	   
; 			communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 1865
; 		 
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1867
; 			   
; 		    if ((input & 0x02) == 0){
	lds R2,_input
	sbrc R2,1
	rjmp L426
X294:
	.dbline 1867
	.dbline 1868
; 			   input |= 0x02;	 // turn on input 1
	mov R24,R2
	ori R24,2
	sts _input,R24
	.dbline 1869
; 			   input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 1872
; 			   //input_number = NO1;
; 			   //s_input_number = NO1;
; 			   preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 1873
; 			   preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 1874
; 			   preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 1875
; 			   }
L426:
	.dbline 1877
; 		   //PROCESS_PRESET_SOURCES();
; 		   }
L424:
	.dbline 1879
; 	  
; 			if ((data1 & 0x80) != 0){ 	// preset A
	sbrs R10,7
	rjmp L428
X295:
	.dbline 1879
	.dbline 1886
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
	.dbline 1888
; 		 	
; 			   communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 1894
; 			
; 			   //preset = 0;
; 		 	   //input &= ~0x56;
; 			   //preset_tally = 0;  				 // clear presets
; 			   
; 			   input |= 0x02;	 // turn on input 1
	lds R24,_input
	ori R24,2
	sts _input,R24
	.dbline 1895
; 			   input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 1896
; 			   preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 1897
; 			   preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 1898
; 			   preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 1900
; 			   
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1902
; 		       
; 		 	   if ((input & 0x01) == 0){
	lds R2,_input
	sbrc R2,0
	rjmp L430
X296:
	.dbline 1902
	.dbline 1903
; 			   	  input |=  0x01;	  	 // turn on preset A
	mov R24,R2
	ori R24,1
	sts _input,R24
	.dbline 1904
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 1908
; 			   	  //preset = chA;
; 			   	  //preset_tally = input & MODE6_PRESET_MASK;
; 				  //preset_selector = LEFT;
; 				  input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	.dbline 1909
; 			   	  s_input_number = NO1;
	sts _s_input_number,R24
	.dbline 1910
; 			   	  }
L430:
	.dbline 1911
; 			   PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 1912
; 		    }
L428:
	.dbline 1915
;  		  //}
; 		  
; 	  SAVE_INPUT_SOURCE_INFORMATION();
	xcall _SAVE_INPUT_SOURCE_INFORMATION
	.dbline 1916
; 	  PROCESS_AUDIO_SOURCE(source);
	lds R16,_source
	xcall _PROCESS_AUDIO_SOURCE
	.dbline 1917
; 	  }
L285:
	.dbline 1918
;  	 SHIFT_OUT_LEDS();
	xcall _SHIFT_OUT_LEDS
	.dbline 1920
; // 	 PORTA = OUTPUT_LEDS(input, 0xFF);
; 	 input_refresh = NO;
	clr R2
	sts _input_refresh,R2
	.dbline 1921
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
	.dbline 1927
;   // }
;   //}
; }
; /*************************************************************/
; void MODE6_PRESET_SOURCES(void)
; {
	.dbline 1928
;  	if (input_number == NO1){
	lds R24,_input_number
	cpi R24,49
	brne L435
X306:
	.dbline 1928
	.dbline 1932
; 	   //*(presets + Preset_Offset - 7) = chI;
; 	   //*(presets + Preset_Offset - 6) = chn;
; 	   //*(presets + Preset_Offset - 5) = NO1;
; 	   *(presets + Preset_Offset - 7) = SPACE;
	ldi R24,32
	sts _presets+7-7,R24
	.dbline 1933
; 	   *(presets + Preset_Offset - 6) = chA;
	ldi R24,65
	sts _presets+7-6,R24
	.dbline 1934
; 	   *(presets + Preset_Offset - 5) = SPACE;
	ldi R24,32
	sts _presets+7-5,R24
	.dbline 1935
; 	   }
	xjmp L436
L435:
	.dbline 1936
;  	else if (input_number == NO2){
	lds R24,_input_number
	cpi R24,50
	brne L443
X307:
	.dbline 1936
	.dbline 1940
; 	   //*(presets + Preset_Offset - 7) = chI;
; 	   //*(presets + Preset_Offset - 6) = chn;
; 	   //*(presets + Preset_Offset - 5) = NO2;
; 	   *(presets + Preset_Offset - 7) = SPACE;
	ldi R24,32
	sts _presets+7-7,R24
	.dbline 1941
; 	   *(presets + Preset_Offset - 6) = chB;
	ldi R24,66
	sts _presets+7-6,R24
	.dbline 1942
; 	   *(presets + Preset_Offset - 5) = SPACE;
	ldi R24,32
	sts _presets+7-5,R24
	.dbline 1943
; 	   }
	xjmp L444
L443:
	.dbline 1944
;     else if (input_number == NO3){
	lds R24,_input_number
	cpi R24,51
	brne L451
X308:
	.dbline 1944
	.dbline 1948
; 	   //*(presets + Preset_Offset - 7) = chI;
; 	   //*(presets + Preset_Offset - 6) = chn;
; 	   //*(presets + Preset_Offset - 5) = NO3;
; 	   *(presets + Preset_Offset - 7) = SPACE;
	ldi R24,32
	sts _presets+7-7,R24
	.dbline 1949
; 	   *(presets + Preset_Offset - 6) = chC;
	ldi R24,67
	sts _presets+7-6,R24
	.dbline 1950
; 	   *(presets + Preset_Offset - 5) = SPACE;
	ldi R24,32
	sts _presets+7-5,R24
	.dbline 1951
; 	   }
	xjmp L452
L451:
	.dbline 1952
;     else if (input_number == NO4){
	lds R24,_input_number
	cpi R24,52
	brne L459
X309:
	.dbline 1952
	.dbline 1956
; 	   //*(presets + Preset_Offset - 7) = chI;
; 	   //*(presets + Preset_Offset - 6) = chn;
; 	   //*(presets + Preset_Offset - 5) = NO4;
; 	   *(presets + Preset_Offset - 7) = SPACE;
	ldi R24,32
	sts _presets+7-7,R24
	.dbline 1957
; 	   *(presets + Preset_Offset - 6) = chD;
	ldi R24,68
	sts _presets+7-6,R24
	.dbline 1958
; 	   *(presets + Preset_Offset - 5) = SPACE;
	ldi R24,32
	sts _presets+7-5,R24
	.dbline 1959
; 	   }
L459:
L452:
L444:
L436:
	.dbline 1961
; 	   
;     if ((input & MODE6_PRESET_MASK) == 0){
	lds R24,_input
	andi R24,86
	brne L467
X310:
	.dbline 1961
	.dbline 1962
;  	   *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 1963
; 	   *(presets + Preset_Offset - 3) = chL;
	ldi R24,76
	sts _presets+7-3,R24
	.dbline 1964
; 	   *(presets + Preset_Offset - 2) = cho;
	ldi R24,111
	sts _presets+7-2,R24
	.dbline 1965
; 	   *(presets + Preset_Offset - 1) = chR;
	ldi R24,82
	sts _presets+7-1,R24
	.dbline 1966
; 	   *(presets + Preset_Offset - 0) = cho;
	ldi R24,111
	sts _presets+7,R24
	.dbline 2040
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
	.dbline 2041
;     else if (preset == chA){
	lds R24,_preset
	cpi R24,65
	breq X331
	xjmp L478
X331:
X311:
	.dbline 2041
	.dbline 2069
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
	.dbline 2069
	.dbline 2070
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 2071
; 	   	  *(presets + Preset_Offset - 3) = chC;
	ldi R24,67
	sts _presets+7-3,R24
	.dbline 2072
; 	   	  *(presets + Preset_Offset - 2) = chh;
	ldi R24,104
	sts _presets+7-2,R24
	.dbline 2073
; 	   	  *(presets + Preset_Offset - 1) = NO1;
	ldi R24,49
	sts _presets+7-1,R24
	.dbline 2074
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 2079
; 	   
; //		  *(line2 + Audio_Offset + 5) = chC;
; //	   	  *(line2 + Audio_Offset + 6) = chh;
; //	   	  *(line2 + Audio_Offset + 7) = NO1;
; 	   	  }
	xjmp L479
L480:
	.dbline 2081
; 	   
; 	   else if (preset_selector == RIGHT){
	lds R24,_preset_selector
	cpi R24,1
	brne L491
X313:
	.dbline 2081
	.dbline 2082
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 2083
; 	   	  *(presets + Preset_Offset - 3) = chC;
	ldi R24,67
	sts _presets+7-3,R24
	.dbline 2084
; 	   	  *(presets + Preset_Offset - 2) = chh;
	ldi R24,104
	sts _presets+7-2,R24
	.dbline 2085
; 	   	  *(presets + Preset_Offset - 1) = NO2;
	ldi R24,50
	sts _presets+7-1,R24
	.dbline 2086
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 2091
; 	   	  
; //		  *(line2 + Audio_Offset + 5) = chC;
; //	   	  *(line2 + Audio_Offset + 6) = chh;
; //	   	  *(line2 + Audio_Offset + 7) = NO2;
; 	   	  }
	xjmp L479
L491:
	.dbline 2092
; 	   else if (preset_selector == LEFT_AND_RIGHT){
	lds R24,_preset_selector
	cpi R24,2
	brne L502
X314:
	.dbline 2092
	.dbline 2093
; 	      *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 2094
; 	   	  *(presets + Preset_Offset - 3) = NO1;
	ldi R24,49
	sts _presets+7-3,R24
	.dbline 2095
; 	   	  *(presets + Preset_Offset - 2) = F_SLASH;
	ldi R24,47
	sts _presets+7-2,R24
	.dbline 2096
; 	   	  *(presets + Preset_Offset - 1) = NO2;
	ldi R24,50
	sts _presets+7-1,R24
	.dbline 2097
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 2102
; 	   	  
; //		  *(line2 + Audio_Offset + 5) = NO1;
; //	   	  *(line2 + Audio_Offset + 6) = F_SLASH;
; //	   	  *(line2 + Audio_Offset + 7) = NO2;
; 	   	  }
	xjmp L479
L502:
	.dbline 2103
; 	   else if (preset_selector == LEFT_PLUS_RIGHT){
	lds R24,_preset_selector
	cpi R24,3
	breq X332
	xjmp L479
X332:
X315:
	.dbline 2103
	.dbline 2104
; 	      *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 2105
; 	   	  *(presets + Preset_Offset - 3) = NO1;
	ldi R24,49
	sts _presets+7-3,R24
	.dbline 2106
; 	   	  *(presets + Preset_Offset - 2) = PLUS;
	ldi R24,43
	sts _presets+7-2,R24
	.dbline 2107
; 	   	  *(presets + Preset_Offset - 1) = NO2;
	ldi R24,50
	sts _presets+7-1,R24
	.dbline 2108
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 2113
; 	   	  
; //		  *(line2 + Audio_Offset + 5) = NO1;
; //	   	  *(line2 + Audio_Offset + 6) = PLUS;
; //	   	  *(line2 + Audio_Offset + 7) = NO2;
; 	   	  }
	.dbline 2114
; 	   }
	xjmp L479
L478:
	.dbline 2115
;     else if (preset == chB){
	lds R24,_preset
	cpi R24,66
	breq X333
	xjmp L524
X333:
X316:
	.dbline 2115
	.dbline 2141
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
	.dbline 2141
	.dbline 2142
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 2143
; 	   	  *(presets + Preset_Offset - 3) = chC;
	ldi R24,67
	sts _presets+7-3,R24
	.dbline 2144
; 	   	  *(presets + Preset_Offset - 2) = chh;
	ldi R24,104
	sts _presets+7-2,R24
	.dbline 2145
; 	   	  *(presets + Preset_Offset - 1) = NO3;
	ldi R24,51
	sts _presets+7-1,R24
	.dbline 2146
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 2151
; 		  
; //		  *(line2 + Audio_Offset + 5) = chC;
; //	   	  *(line2 + Audio_Offset + 6) = chh;
; //	   	  *(line2 + Audio_Offset + 7) = NO3;
; 	   	  }
	xjmp L525
L526:
	.dbline 2152
; 	   else if (preset_selector == RIGHT){
	lds R24,_preset_selector
	cpi R24,1
	brne L537
X318:
	.dbline 2152
	.dbline 2153
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 2154
; 	   	  *(presets + Preset_Offset - 3) = chC;
	ldi R24,67
	sts _presets+7-3,R24
	.dbline 2155
; 	   	  *(presets + Preset_Offset - 2) = chh;
	ldi R24,104
	sts _presets+7-2,R24
	.dbline 2156
; 	   	  *(presets + Preset_Offset - 1) = NO4;
	ldi R24,52
	sts _presets+7-1,R24
	.dbline 2157
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 2162
; 		  
; //		  *(line2 + Audio_Offset + 5) = chC;
; //	   	  *(line2 + Audio_Offset + 6) = chh;
; //	   	  *(line2 + Audio_Offset + 7) = NO4;
; 	   	  }
	xjmp L525
L537:
	.dbline 2163
; 	   else if (preset_selector == LEFT_AND_RIGHT){
	lds R24,_preset_selector
	cpi R24,2
	brne L548
X319:
	.dbline 2163
	.dbline 2164
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 2165
; 	   	  *(presets + Preset_Offset - 3) = NO3;
	ldi R24,51
	sts _presets+7-3,R24
	.dbline 2166
; 	   	  *(presets + Preset_Offset - 2) = F_SLASH;
	ldi R24,47
	sts _presets+7-2,R24
	.dbline 2167
; 	   	  *(presets + Preset_Offset - 1) = NO4;
	ldi R24,52
	sts _presets+7-1,R24
	.dbline 2168
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 2173
; 		  
; //		  *(line2 + Audio_Offset + 5) = NO3;
; //	   	  *(line2 + Audio_Offset + 6) = F_SLASH;
; //	   	  *(line2 + Audio_Offset + 7) = NO4;
; 	   	  }
	xjmp L525
L548:
	.dbline 2174
; 	   else if (preset_selector == LEFT_PLUS_RIGHT){
	lds R24,_preset_selector
	cpi R24,3
	breq X334
	xjmp L525
X334:
X320:
	.dbline 2174
	.dbline 2175
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 2176
; 	   	  *(presets + Preset_Offset - 3) = NO3;
	ldi R24,51
	sts _presets+7-3,R24
	.dbline 2177
; 	   	  *(presets + Preset_Offset - 2) = PLUS;
	ldi R24,43
	sts _presets+7-2,R24
	.dbline 2178
; 	   	  *(presets + Preset_Offset - 1) = NO4;
	ldi R24,52
	sts _presets+7-1,R24
	.dbline 2179
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 2184
; 		  
; //		  *(line2 + Audio_Offset + 5) = NO3;
; //	   	  *(line2 + Audio_Offset + 6) = PLUS;
; //	   	  *(line2 + Audio_Offset + 7) = NO4;
; 	   	  }  
	.dbline 2185
; 	   }
	xjmp L525
L524:
	.dbline 2186
;     else if (preset == chC){
	lds R24,_preset
	cpi R24,67
	breq X335
	xjmp L570
X335:
X321:
	.dbline 2186
	.dbline 2212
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
	.dbline 2212
	.dbline 2213
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 2214
; 	   	  *(presets + Preset_Offset - 3) = chC;
	ldi R24,67
	sts _presets+7-3,R24
	.dbline 2215
; 	   	  *(presets + Preset_Offset - 2) = chh;
	ldi R24,104
	sts _presets+7-2,R24
	.dbline 2216
; 	   	  *(presets + Preset_Offset - 1) = NO5;
	ldi R24,53
	sts _presets+7-1,R24
	.dbline 2217
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 2222
; 	   	  
; //		  *(line2 + Audio_Offset + 5) = chC;
; //	   	  *(line2 + Audio_Offset + 6) = chh;
; //	   	  *(line2 + Audio_Offset + 7) = NO5;
; 	   	  }
	xjmp L571
L572:
	.dbline 2223
; 	   else if (preset_selector == RIGHT){
	lds R24,_preset_selector
	cpi R24,1
	brne L583
X323:
	.dbline 2223
	.dbline 2224
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 2225
; 	   	  *(presets + Preset_Offset - 3) = chC;
	ldi R24,67
	sts _presets+7-3,R24
	.dbline 2226
; 	   	  *(presets + Preset_Offset - 2) = chh;
	ldi R24,104
	sts _presets+7-2,R24
	.dbline 2227
; 	   	  *(presets + Preset_Offset - 1) = NO6;
	ldi R24,54
	sts _presets+7-1,R24
	.dbline 2228
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 2233
; 	   	  
; //		  *(line2 + Audio_Offset + 5) = chC;
; //	   	  *(line2 + Audio_Offset + 6) = chh;
; //	   	  *(line2 + Audio_Offset + 7) = NO6;
; 	   	  }
	xjmp L571
L583:
	.dbline 2234
; 	   else if (preset_selector == LEFT_AND_RIGHT){
	lds R24,_preset_selector
	cpi R24,2
	brne L594
X324:
	.dbline 2234
	.dbline 2235
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 2236
; 	   	  *(presets + Preset_Offset - 3) = NO5;
	ldi R24,53
	sts _presets+7-3,R24
	.dbline 2237
; 	   	  *(presets + Preset_Offset - 2) = F_SLASH;
	ldi R24,47
	sts _presets+7-2,R24
	.dbline 2238
; 	   	  *(presets + Preset_Offset - 1) = NO6;
	ldi R24,54
	sts _presets+7-1,R24
	.dbline 2239
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 2244
; 	   	  
; //		  *(line2 + Audio_Offset + 5) = NO5;
; //	   	  *(line2 + Audio_Offset + 6) = F_SLASH;
; //	   	  *(line2 + Audio_Offset + 7) = NO6;
; 	   	  }
	xjmp L571
L594:
	.dbline 2245
; 		else if (preset_selector == LEFT_PLUS_RIGHT){
	lds R24,_preset_selector
	cpi R24,3
	breq X336
	xjmp L571
X336:
X325:
	.dbline 2245
	.dbline 2246
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 2247
; 	   	  *(presets + Preset_Offset - 3) = NO5;
	ldi R24,53
	sts _presets+7-3,R24
	.dbline 2248
; 	   	  *(presets + Preset_Offset - 2) = PLUS;
	ldi R24,43
	sts _presets+7-2,R24
	.dbline 2249
; 	   	  *(presets + Preset_Offset - 1) = NO6;
	ldi R24,54
	sts _presets+7-1,R24
	.dbline 2250
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 2255
; 	   	  
; //		  *(line2 + Audio_Offset + 5) = NO5;
; //	   	  *(line2 + Audio_Offset + 6) = PLUS;
; //	   	  *(line2 + Audio_Offset + 7) = NO6;
; 	   	  }
	.dbline 2256
; 		}
	xjmp L571
L570:
	.dbline 2257
;     else if (preset == chD){
	lds R24,_preset
	cpi R24,68
	breq X337
	xjmp L616
X337:
X326:
	.dbline 2257
	.dbline 2283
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
	.dbline 2283
	.dbline 2284
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 2285
; 	   	  *(presets + Preset_Offset - 3) = chC;
	ldi R24,67
	sts _presets+7-3,R24
	.dbline 2286
; 	   	  *(presets + Preset_Offset - 2) = chh;
	ldi R24,104
	sts _presets+7-2,R24
	.dbline 2287
; 	   	  *(presets + Preset_Offset - 1) = NO7;
	ldi R24,55
	sts _presets+7-1,R24
	.dbline 2288
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 2293
; 	   	  
; //		  *(line2 + Audio_Offset + 5) = chC;
; //	   	  *(line2 + Audio_Offset + 6) = chh;
; // 		  *(line2 + Audio_Offset + 7) = NO7;
; 	   	  }
L618:
	.dbline 2294
; 	   if (preset_selector == RIGHT){
	lds R24,_preset_selector
	cpi R24,1
	brne L629
X328:
	.dbline 2294
	.dbline 2295
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 2296
; 	   	  *(presets + Preset_Offset - 3) = chC;
	ldi R24,67
	sts _presets+7-3,R24
	.dbline 2297
; 	   	  *(presets + Preset_Offset - 2) = chh;
	ldi R24,104
	sts _presets+7-2,R24
	.dbline 2298
; 	   	  *(presets + Preset_Offset - 1) = NO8;
	ldi R24,56
	sts _presets+7-1,R24
	.dbline 2299
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 2304
; 	   	  
; //		  *(line2 + Audio_Offset + 5) = chC;
; //	   	  *(line2 + Audio_Offset + 6) = chh;
; //   	  *(line2 + Audio_Offset + 7) = NO8;
; 	   	  }
L629:
	.dbline 2305
; 	   if (preset_selector == LEFT_AND_RIGHT){
	lds R24,_preset_selector
	cpi R24,2
	brne L640
X329:
	.dbline 2305
	.dbline 2306
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 2307
; 	   	  *(presets + Preset_Offset - 3) = NO7;
	ldi R24,55
	sts _presets+7-3,R24
	.dbline 2308
; 	   	  *(presets + Preset_Offset - 2) = F_SLASH;
	ldi R24,47
	sts _presets+7-2,R24
	.dbline 2309
; 	   	  *(presets + Preset_Offset - 1) = NO8;
	ldi R24,56
	sts _presets+7-1,R24
	.dbline 2310
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 2315
; 	   	  
; //		  *(line2 + Audio_Offset + 5) = NO7;
; //	   	  *(line2 + Audio_Offset + 6) = F_SLASH;
; //	   	  *(line2 + Audio_Offset + 7) = NO8;
; 	   	  }
L640:
	.dbline 2316
; 		if (preset_selector == LEFT_PLUS_RIGHT){
	lds R24,_preset_selector
	cpi R24,3
	brne L651
X330:
	.dbline 2316
	.dbline 2317
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 2318
; 	   	  *(presets + Preset_Offset - 3) = NO7;
	ldi R24,55
	sts _presets+7-3,R24
	.dbline 2319
; 	   	  *(presets + Preset_Offset - 2) = PLUS;
	ldi R24,43
	sts _presets+7-2,R24
	.dbline 2320
; 	   	  *(presets + Preset_Offset - 1) = NO8;
	ldi R24,56
	sts _presets+7-1,R24
	.dbline 2321
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 2326
; 	   	  
; //		  *(line2 + Audio_Offset + 5) = NO7;
; //	   	  *(line2 + Audio_Offset + 6) = PLUS;
; //	   	  *(line2 + Audio_Offset + 7) = NO8;
; 	   	  }
L651:
	.dbline 2327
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
	.dbline 2332
; }
; 
; /************************************************************/
; void MODE6_INPUT_SOURCES(void)
; {
	.dbline 2334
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
	.dbline 2334
	.dbline 2335
;  	*(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 2336
; 	*(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 2337
; 	*(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 2338
;  	if (mode6_setup == SET1)
	lds R24,_mode6_setup
	cpi R24,1
	brne L669
X341:
	.dbline 2339
; 	   *(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
L669:
	.dbline 2340
; 	if (mode6_setup == SET2)
	lds R24,_mode6_setup
	cpi R24,2
	brne L672
X342:
	.dbline 2341
; 	   *(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
L672:
	.dbline 2342
; 	if (mode6_setup == SET3)
	lds R24,_mode6_setup
	cpi R24,3
	brne L675
X343:
	.dbline 2343
; 	   *(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L675:
	.dbline 2345
; 	
; 	*(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 2346
; 	*(line2 + Audio_Offset + 5) = NO7;
	ldi R24,55
	sts _line2+5,R24
	.dbline 2347
; 	*(line2 + Audio_Offset + 6) = NO5;
	ldi R24,53
	sts _line2+6,R24
	.dbline 2348
;  	*(line2 + Audio_Offset + 7) = OMEGA;
	ldi R24,18
	sts _line2+7,R24
	.dbline 2349
; 	}
	xjmp L664
L663:
	.dbline 2363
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
	.dbline 2363
	.dbline 2364
;  	*(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 2365
; 	*(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 2366
; 	*(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 2367
; 	if (mode6_setup == SET1)
	lds R24,_mode6_setup
	cpi R24,1
	brne L688
X347:
	.dbline 2368
; 	   *(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
L688:
	.dbline 2369
; 	if (mode6_setup == SET2)
	lds R24,_mode6_setup
	cpi R24,2
	brne L691
X348:
	.dbline 2370
; 	   *(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
L691:
	.dbline 2371
; 	if (mode6_setup == SET3)
	lds R24,_mode6_setup
	cpi R24,3
	brne L694
X349:
	.dbline 2372
; 	   *(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L694:
	.dbline 2374
; 	
; 	*(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 2375
; 	*(line2 + Audio_Offset + 5) = NO1;
	ldi R24,49
	sts _line2+5,R24
	.dbline 2376
; 	*(line2 + Audio_Offset + 6) = NO1;
	sts _line2+6,R24
	.dbline 2377
; 	*(line2 + Audio_Offset + 7) = NO0;
	ldi R24,48
	sts _line2+7,R24
	.dbline 2378
; 	}
	xjmp L683
L682:
	.dbline 2393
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
	.dbline 2393
	.dbline 2394
;  	*(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 2395
; 	*(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 2396
; 	*(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 2397
;  	if (mode6_setup == SET1)
	lds R24,_mode6_setup
	cpi R24,1
	brne L707
X353:
	.dbline 2398
; 	   *(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
L707:
	.dbline 2399
; 	if (mode6_setup == SET2)
	lds R24,_mode6_setup
	cpi R24,2
	brne L710
X354:
	.dbline 2400
; 	   *(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
L710:
	.dbline 2401
; 	if (mode6_setup == SET3)
	lds R24,_mode6_setup
	cpi R24,3
	brne L713
X355:
	.dbline 2402
; 	   *(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L713:
	.dbline 2404
; 	
; 	*(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 2405
; 	*(line2 + Audio_Offset + 5) = chA;
	ldi R24,65
	sts _line2+5,R24
	.dbline 2406
; 	*(line2 + Audio_Offset + 6) = chL;
	ldi R24,76
	sts _line2+6,R24
	.dbline 2407
;  	*(line2 + Audio_Offset + 7) = chG;
	ldi R24,71
	sts _line2+7,R24
	.dbline 2408
; 	}
	xjmp L702
L701:
	.dbline 2423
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
	.dbline 2423
	.dbline 2424
;  	if (HD_SD == SD){
	lds R24,_HD_SD
	cpi R24,1
	brne L724
X359:
	.dbline 2424
	.dbline 2425
; 	   	  *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 2426
; 		  *(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 2427
; 	   	  *(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 2428
;  	   	  if (mode6_setup == SET1)
	lds R24,_mode6_setup
	cpi R24,1
	brne L728
X360:
	.dbline 2429
; 	   	  	 *(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
L728:
	.dbline 2430
; 		  if (mode6_setup == SET2)
	lds R24,_mode6_setup
	cpi R24,2
	brne L731
X361:
	.dbline 2431
; 	   	  	 *(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
L731:
	.dbline 2432
; 		  if (mode6_setup == SET3)
	lds R24,_mode6_setup
	cpi R24,3
	brne L734
X362:
	.dbline 2433
; 	   	  	 *(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L734:
	.dbline 2435
; 		  
; 		  *(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 2436
; 		  *(line2 + Audio_Offset + 5) = chS;
	ldi R24,83
	sts _line2+5,R24
	.dbline 2437
; 	   	  *(line2 + Audio_Offset + 6) = NO1;
	ldi R24,49
	sts _line2+6,R24
	.dbline 2438
;  	   	  *(line2 + Audio_Offset + 7) = NO2;
	ldi R24,50
	sts _line2+7,R24
	.dbline 2439
; 	   	  }
	xjmp L721
L724:
	.dbline 2440
; 	else if (HD_SD == HD){
	lds R2,_HD_SD
	tst R2
	breq X379
	xjmp L721
X379:
X363:
	.dbline 2440
	.dbline 2441
; 	      *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 2442
; 		  *(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 2443
; 	   	  *(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 2444
;  	   	  if (mode6_setup == SET1)
	lds R24,_mode6_setup
	cpi R24,1
	brne L745
X364:
	.dbline 2445
; 	   	  	 *(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
L745:
	.dbline 2446
; 		  if (mode6_setup == SET2)
	lds R24,_mode6_setup
	cpi R24,2
	brne L748
X365:
	.dbline 2447
; 	   	  	 *(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
L748:
	.dbline 2448
; 		  if (mode6_setup == SET3)
	lds R24,_mode6_setup
	cpi R24,3
	brne L751
X366:
	.dbline 2449
; 	   	  	 *(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L751:
	.dbline 2451
; 	   	  
; 		  *(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 2452
; 		  *(line2 + Audio_Offset + 5) = chH;
	ldi R24,72
	sts _line2+5,R24
	.dbline 2453
; 	   	  *(line2 + Audio_Offset + 6) = NO1;
	ldi R24,49
	sts _line2+6,R24
	.dbline 2454
;  	   	  *(line2 + Audio_Offset + 7) = NO2;
	ldi R24,50
	sts _line2+7,R24
	.dbline 2455
; 	   	  }
	.dbline 2456
; 	}
	xjmp L721
L720:
	.dbline 2499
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
	.dbline 2499
	.dbline 2500
;  	if (HD_SD == SD){
	lds R24,_HD_SD
	cpi R24,1
	brne L762
X370:
	.dbline 2500
	.dbline 2501
; 	   	  *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 2502
; 		  *(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 2503
; 	   	  *(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 2504
;  	   	  if (mode6_setup == SET1)
	lds R24,_mode6_setup
	cpi R24,1
	brne L766
X371:
	.dbline 2505
; 	   	  	 *(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
L766:
	.dbline 2506
; 		  if (mode6_setup == SET2)
	lds R24,_mode6_setup
	cpi R24,2
	brne L769
X372:
	.dbline 2507
; 	   	  	 *(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
L769:
	.dbline 2508
; 		  if (mode6_setup == SET3)
	lds R24,_mode6_setup
	cpi R24,3
	brne L772
X373:
	.dbline 2509
; 	   	  	 *(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L772:
	.dbline 2511
; 		  
; 		  *(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 2512
; 		  *(line2 + Audio_Offset + 5) = chS;
	ldi R24,83
	sts _line2+5,R24
	.dbline 2513
; 	   	  *(line2 + Audio_Offset + 6) = NO3;
	ldi R24,51
	sts _line2+6,R24
	.dbline 2514
;  	   	  *(line2 + Audio_Offset + 7) = NO4;
	ldi R24,52
	sts _line2+7,R24
	.dbline 2515
; 	   	  }
	xjmp L763
L762:
	.dbline 2516
; 	else if (HD_SD == HD){
	lds R2,_HD_SD
	tst R2
	brne L779
X374:
	.dbline 2516
	.dbline 2517
; 	      *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 2518
; 		  *(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 2519
; 	   	  *(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 2520
;  	   	  if (mode6_setup == SET1)
	lds R24,_mode6_setup
	cpi R24,1
	brne L783
X375:
	.dbline 2521
; 	   	  	 *(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
L783:
	.dbline 2522
; 		  if (mode6_setup == SET2)
	lds R24,_mode6_setup
	cpi R24,2
	brne L786
X376:
	.dbline 2523
; 	   	  	 *(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
L786:
	.dbline 2524
; 		  if (mode6_setup == SET3)
	lds R24,_mode6_setup
	cpi R24,3
	brne L789
X377:
	.dbline 2525
; 	   	  	 *(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L789:
	.dbline 2527
; 		  
; 		  *(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 2528
; 		  *(line2 + Audio_Offset + 5) = chH;
	ldi R24,72
	sts _line2+5,R24
	.dbline 2529
; 	   	  *(line2 + Audio_Offset + 6) = NO3;
	ldi R24,51
	sts _line2+6,R24
	.dbline 2530
;  	   	  *(line2 + Audio_Offset + 7) = NO4;
	ldi R24,52
	sts _line2+7,R24
	.dbline 2531
; 	   	  }
L779:
L763:
	.dbline 2532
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
	.dbline 2577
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
	.dbline 2582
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
	.dbline 2584
; 		  
;  temp = input;
	mov R20,R2
	.dbline 2586
;  //temp &= ~0xA9;
;  temp &= ~0x56;
	andi R20,169
	.dbline 2587
;  temp &= ~0x80;
	andi R20,127
	.dbline 2589
;  		  
;  if (temp == 0x01){
	cpi R20,1
	brne L797
X381:
	.dbline 2589
	.dbline 2590
;   input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	.dbline 2591
;   *(line2 + Audio_Offset) = chA;
	ldi R24,65
	sts _line2,R24
	.dbline 2592
;   }
	xjmp L798
L797:
	.dbline 2593
;  else if (temp == 0x08){
	cpi R20,8
	brne L799
X382:
	.dbline 2593
	.dbline 2594
;   input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	.dbline 2595
;   *(line2 + Audio_Offset) = chB;
	ldi R24,66
	sts _line2,R24
	.dbline 2596
;   }
	xjmp L800
L799:
	.dbline 2597
;  else if (temp == 0x20){
	cpi R20,32
	brne L801
X383:
	.dbline 2597
	.dbline 2598
;   input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	.dbline 2599
;   *(line2 + Audio_Offset) = chC;
	ldi R24,67
	sts _line2,R24
	.dbline 2600
;   }
L801:
L800:
L798:
	.dbline 2606
; /* else if (temp == 0x80){
;   input_number = NO4;
;   *(line2 + Audio_Offset) = chD;
;   }*/
; 		  
;  PROCESS_ASSIGNS_OUTPUT();
	xcall _PROCESS_ASSIGNS_OUTPUT
	.dbline 2608
;  
;  *(line2 + Audio_Offset + 2) = SPACE;
	ldi R24,32
	sts _line2+2,R24
	.dbline 2609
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
	.dbline 2615
;  //*(line2 + Audio_Offset) = chA;
;    		
; }
; /**************************************************************/
; unsigned char SAVE_MODE6_SOURCE(unsigned char data)
; {
	.dbline 2622
;  unsigned char input_source;
;  
;  //if ((data & 0x40) != 0)
; /* if ((data & 0x80) != 0)
; 	input_source = 4;	 // turn on input 4*/
;  //else if ((data & 0x10) != 0)
;  if ((data & 0x20) != 0)
	sbrs R16,5
	rjmp L806
X384:
	.dbline 2623
; 	input_source = 3;	 // turn on input 3
	ldi R20,3
	xjmp L807
L806:
	.dbline 2625
;  //else if ((data & 0x04) != 0)
;  else if ((data & 0x08) != 0)
	sbrs R16,3
	rjmp L808
X385:
	.dbline 2626
; 	input_source = 2;	 // turn on input 2
	ldi R20,2
	xjmp L809
L808:
	.dbline 2628
;  //else if ((data & 0x02) != 0)
;  else if ((data & 0x01) != 0)
	sbrs R16,0
	rjmp L810
X386:
	.dbline 2629
; 	input_source = 1;	 // turn on input 1
	ldi R20,1
L810:
L809:
L807:
	.dbline 2631
; 	
; return input_source;
	mov R16,R20
	.dbline -2
L805:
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
	.dbline 2635
; }
; /**************************************************************/
; unsigned char MODE6_SOURCE_CHANGE(unsigned char input_source)
; {
	.dbline 2638
;  unsigned char data;
;  
;  	switch(input_source){
	mov R20,R16
	clr R21
	cpi R20,1
	ldi R30,0
	cpc R21,R30
	breq L816
X387:
	cpi R20,2
	ldi R30,0
	cpc R21,R30
	breq L819
X388:
	cpi R20,3
	ldi R30,0
	cpc R21,R30
	breq L822
X389:
	xjmp L813
L816:
	.dbline 2641
; 		case 1:
; 			 //data = 0x02;
; 			 if (presetD_active)
	lds R2,_presetD_active
	tst R2
	breq L817
X390:
	.dbline 2642
; 			 data = 0x81;
	ldi R20,129
	xjmp L814
L817:
	.dbline 2644
; 			 else
; 			 data = 0x01;
	ldi R20,1
	.dbline 2645
; 			 break;
	xjmp L814
L819:
	.dbline 2648
; 		case 2:
; 			 //data = 0x04;
; 			 if (presetD_active)
	lds R2,_presetD_active
	tst R2
	breq L820
X391:
	.dbline 2649
; 			 data = 0x88;
	ldi R20,136
	xjmp L814
L820:
	.dbline 2651
; 			 else
; 			 data = 0x08;
	ldi R20,8
	.dbline 2652
; 			 break;
	xjmp L814
L822:
	.dbline 2655
; 		case 3:
; 			 //data = 0x10;
; 			 if (presetD_active)
	lds R2,_presetD_active
	tst R2
	breq L823
X392:
	.dbline 2656
; 			 data = 0xA0;
	ldi R20,160
	xjmp L814
L823:
	.dbline 2658
; 			 else
; 			 data = 0x20;
	ldi R20,32
	.dbline 2659
; 			 break;
	xjmp L814
L813:
	.dbline 2663
; 		default:
; 			 //data = 0x40;
; 			 //data = 0x80;
; 			 if (presetD_active)
	lds R2,_presetD_active
	tst R2
	breq L825
X393:
	.dbline 2664
; 			 data = 0x81;
	ldi R20,129
	xjmp L826
L825:
	.dbline 2666
; 			 else
; 			 data = 0x01;
	ldi R20,1
L826:
	.dbline 2667
; 			 }
L814:
	.dbline 2668
;  return data;
	mov R16,R20
	.dbline -2
L812:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r data 20 c
	.dbsym r input_source 16 c
	.dbend
; }
