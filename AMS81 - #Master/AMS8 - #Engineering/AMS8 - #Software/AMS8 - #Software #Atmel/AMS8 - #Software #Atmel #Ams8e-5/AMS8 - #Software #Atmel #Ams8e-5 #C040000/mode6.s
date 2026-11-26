	.module mode6.c
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\AMS81-mode-6\06AC0000\ATMELF~1\C040000\mode6.c
	.dbfunc e MODE6_SOURCE_INCREMENT _MODE6_SOURCE_INCREMENT fV
	.area  func_lit(rom, con, rel)
L314:
	.word `L5
	.word `L20
	.word `L35
	.word `L50
	.word `L64
	.word `L78
	.word `L93
	.word `L108
	.word `L123
	.word `L138
	.word `L153
	.word `L167
	.word `L181
	.word `L196
	.word `L211
	.word `L226
	.word `L241
	.word `L256
	.word `L270
	.word `L284
	.word `L299
	.area text(rom, con, rel)
	.even
_MODE6_SOURCE_INCREMENT::
	.dbline -1
	.dbline 239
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
; */ //Ali-Add
; /* parameters for optrex characters */
; 
; /* Ali-Rem Start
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
; //Ali-Rem End */
; 
; unsigned char SAVE_MODE6_SOURCE(unsigned char data);
; unsigned char MODE6_SOURCE_CHANGE(unsigned char input_source);
; 
; extern unsigned char mode6_input_source;
; /*Ali-Rem Start
; extern unsigned char source;
; extern unsigned char aes75_enabled, aes110_enabled, analog_enabled;
; extern unsigned char sdi12_enabled, sdi34_enabled;
; extern unsigned char inputs_enabled;
; extern unsigned char refresh;
; extern unsigned char screen, screen_display;
; extern unsigned char audio_source_max, audio_source_min;
; extern unsigned char analog_available;
; extern unsigned char mode;
; //Ali-Rem End */
; extern unsigned char mode6_setup;
; /*Ali-Rem Start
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
; //Ali-Rem End */
; extern unsigned char assigns_input_source;
; /*Ali-Rem Start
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
; //Ali-Rem End */
; extern unsigned char SOURCE_CHANGE(unsigned char input_source);
; extern void PROCESS_ASSIGNS_OUTPUT(void);
; 		 			
; /***************************************************************************/
; void MODE6_SOURCE_INCREMENT(void)
; {
	.dbline 240
;  preset_tally = 0;				 // no presets
	clr R2
	sts _preset_tally,R2
	.dbline 242
;  
;  switch(source){
	lds R16,_source
	clr R17
	cpi R16,10
	ldi R30,0
	cpc R17,R30
	brge X255
	xjmp L2
X255:
X0:
	ldi R24,30
	ldi R25,0
	cp R24,R16
	cpc R25,R17
	brge X256
	xjmp L2
X256:
X1:
	ldi R24,<L314
	ldi R25,>L314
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
	.dbfile C:\Ali\Projects\AMS81-mode-6\06AC0000\ATMELF~1\C040000\mode6.c
	.dbline 242
L5:
	.dbline 244
;  	 case SET1_ANALOG:
; 		 if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L6
X3:
	.dbline 244
	.dbline 245
; 		 	 source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 246
; 			 mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 247
; 			 }
	xjmp L3
L6:
	.dbline 248
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L8
X4:
	.dbline 248
	.dbline 249
; 		 	 source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 250
; 			 mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 251
; 			 }
	xjmp L3
L8:
	.dbline 252
; 		 else if ((sdi12_enabled == YES) && ((audio_source_max == SDI34) || (audio_source_max == SDI78))){ //Ali-Add
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L10
X5:
	lds R2,_audio_source_max
	mov R24,R2
	cpi R24,5
	breq L12
X6:
	cpi R24,7
	brne L10
X7:
L12:
	.dbline 252
	.dbline 254
; //Ali-Rem		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 255
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 256
; 			  }
	xjmp L3
L10:
	.dbline 257
; 		 else if ((sdi34_enabled == YES) && ((audio_source_max == SDI34) || (audio_source_max == SDI78))){ //Ali-Add
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L13
X8:
	lds R2,_audio_source_max
	mov R24,R2
	cpi R24,5
	breq L15
X9:
	cpi R24,7
	brne L13
X10:
L15:
	.dbline 257
	.dbline 259
; //Ali-Rem		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 260
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 261
; 			  }
	xjmp L3
L13:
	.dbline 263
; //Ali-Add Start			  
; 		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){ 
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L16
X11:
	lds R24,_audio_source_max
	cpi R24,7
	brne L16
X12:
	.dbline 263
	.dbline 264
; 		 	  source = SET1_SDI56;
	ldi R24,15
	sts _source,R24
	.dbline 265
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 266
; 			  }
	xjmp L3
L16:
	.dbline 267
; 		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){ 
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L18
X13:
	lds R24,_audio_source_max
	cpi R24,7
	brne L18
X14:
	.dbline 267
	.dbline 268
; 		 	  source = SET1_SDI78;
	ldi R24,16
	sts _source,R24
	.dbline 269
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 270
; 			  }
	xjmp L3
L18:
	.dbline 272
; //Ali-Add End			  
; 		 else{
	.dbline 273
; 	        source = SET2_ANALOG;
	ldi R24,17
	sts _source,R24
	.dbline 274
; 			mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 275
; 			}
	.dbline 276
; 		 break;
	xjmp L3
L20:
	.dbline 279
; 
; 	  case SET1_AES75:
; 		 if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L21
X15:
	.dbline 279
	.dbline 280
; 		 	source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 281
; 			mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 282
; 			}
	xjmp L3
L21:
	.dbline 283
; 		 else if ((sdi12_enabled == YES) && ((audio_source_max == SDI34) || (audio_source_max == SDI78))){ //Ali-Add
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L23
X16:
	lds R16,_audio_source_max
	cpi R16,5
	breq L25
X17:
	cpi R16,7
	brne L23
X18:
L25:
	.dbline 283
	.dbline 285
; //Ali-Rem		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 286
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 287
; 			 }
	xjmp L3
L23:
	.dbline 288
; 		 else if ((sdi34_enabled == YES) && ((audio_source_max == SDI34) || (audio_source_max == SDI78))){ //Ali-Add
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L26
X19:
	lds R16,_audio_source_max
	cpi R16,5
	breq L28
X20:
	cpi R16,7
	brne L26
X21:
L28:
	.dbline 288
	.dbline 290
; //Ali-Rem		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 291
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 292
; 			 }
	xjmp L3
L26:
	.dbline 294
; //Ali-Add Start			  
; 		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){ 
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L29
X22:
	lds R24,_audio_source_max
	cpi R24,7
	brne L29
X23:
	.dbline 294
	.dbline 295
; 		 	  source = SET1_SDI56;
	ldi R24,15
	sts _source,R24
	.dbline 296
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 297
; 			  }
	xjmp L3
L29:
	.dbline 298
; 		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){ 
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L31
X24:
	lds R24,_audio_source_max
	cpi R24,7
	brne L31
X25:
	.dbline 298
	.dbline 299
; 		 	  source = SET1_SDI78;
	ldi R24,16
	sts _source,R24
	.dbline 300
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 301
; 			  }
	xjmp L3
L31:
	.dbline 303
; //Ali-Add End			  
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L33
X26:
	lds R24,_analog_available
	cpi R24,1
	brne L33
X27:
	.dbline 303
	.dbline 304
; 		 	  source = SET2_ANALOG;
	ldi R24,17
	sts _source,R24
	.dbline 305
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 306
; 			 }
	xjmp L3
L33:
	.dbline 307
; 		 else{
	.dbline 308
; 		 	  source = SET2_AES75;
	ldi R24,18
	sts _source,R24
	.dbline 309
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 310
; 			  }
	.dbline 311
; 		 break;
	xjmp L3
L35:
	.dbline 314
; 
; 	 case SET1_AES110:
; 		 if ((sdi12_enabled == YES) && ((audio_source_max == SDI34) || (audio_source_max == SDI78))){ //Ali-Add
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L36
X28:
	lds R16,_audio_source_max
	cpi R16,5
	breq L38
X29:
	cpi R16,7
	brne L36
X30:
L38:
	.dbline 314
	.dbline 316
; //Ali-Rem		 if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 317
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 318
; 			  }
	xjmp L3
L36:
	.dbline 319
; 		 else if ((sdi34_enabled == YES) && ((audio_source_max == SDI34) || (audio_source_max == SDI78))){ //Ali-Add
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L39
X31:
	lds R16,_audio_source_max
	cpi R16,5
	breq L41
X32:
	cpi R16,7
	brne L39
X33:
L41:
	.dbline 319
	.dbline 321
; //Ali-Rem		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 322
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 323
; 			  }
	xjmp L3
L39:
	.dbline 325
; //Ali-Add Start			  
; 		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){ 
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L42
X34:
	lds R24,_audio_source_max
	cpi R24,7
	brne L42
X35:
	.dbline 325
	.dbline 326
; 		 	  source = SET1_SDI56;
	ldi R24,15
	sts _source,R24
	.dbline 327
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 328
; 			  }
	xjmp L3
L42:
	.dbline 329
; 		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){ 
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L44
X36:
	lds R24,_audio_source_max
	cpi R24,7
	brne L44
X37:
	.dbline 329
	.dbline 330
; 		 	  source = SET1_SDI78;
	ldi R24,16
	sts _source,R24
	.dbline 331
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 332
; 			  }
	xjmp L3
L44:
	.dbline 334
; //Ali-Add End			  
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L46
X38:
	lds R24,_analog_available
	cpi R24,1
	brne L46
X39:
	.dbline 334
	.dbline 335
; 		 	  source = SET2_ANALOG;
	ldi R24,17
	sts _source,R24
	.dbline 336
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 337
; 			  }
	xjmp L3
L46:
	.dbline 338
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L48
X40:
	.dbline 338
	.dbline 339
; 		 	  source = SET2_AES75;
	ldi R24,18
	sts _source,R24
	.dbline 340
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 341
; 			  }
	xjmp L3
L48:
	.dbline 342
; 		 else{
	.dbline 343
; 		 	 source = SET2_AES110;
	ldi R24,19
	sts _source,R24
	.dbline 344
; 			 mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 345
; 			 }
	.dbline 346
; 		 break;
	xjmp L3
L50:
	.dbline 349
; 		 
; 	 case SET1_SDI12:
; 		 if ((sdi34_enabled == YES) && ((audio_source_max == SDI34) || (audio_source_max == SDI78))){ //Ali-Add
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L51
X41:
	lds R16,_audio_source_max
	cpi R16,5
	breq L53
X42:
	cpi R16,7
	brne L51
X43:
L53:
	.dbline 349
	.dbline 351
; //Ali-Rem		 if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 352
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 353
; 			  }
	xjmp L3
L51:
	.dbline 355
; //Ali-Add Start			  
; 		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){ 
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L54
X44:
	lds R24,_audio_source_max
	cpi R24,7
	brne L54
X45:
	.dbline 355
	.dbline 356
; 		 	  source = SET1_SDI56;
	ldi R24,15
	sts _source,R24
	.dbline 357
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 358
; 			  }
	xjmp L3
L54:
	.dbline 359
; 		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){ 
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L56
X46:
	lds R24,_audio_source_max
	cpi R24,7
	brne L56
X47:
	.dbline 359
	.dbline 360
; 		 	  source = SET1_SDI78;
	ldi R24,16
	sts _source,R24
	.dbline 361
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 362
; 			  }
	xjmp L3
L56:
	.dbline 364
; //Ali-Add End			  
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L58
X48:
	lds R24,_analog_available
	cpi R24,1
	brne L58
X49:
	.dbline 364
	.dbline 365
; 		 	  source = SET2_ANALOG;
	ldi R24,17
	sts _source,R24
	.dbline 366
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 367
; 			  }
	xjmp L3
L58:
	.dbline 368
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L60
X50:
	.dbline 368
	.dbline 369
; 		 	 source = SET2_AES75;
	ldi R24,18
	sts _source,R24
	.dbline 370
; 			 mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 371
; 			 }
	xjmp L3
L60:
	.dbline 372
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L62
X51:
	.dbline 372
	.dbline 373
; 		 	  source = SET2_AES110;
	ldi R24,19
	sts _source,R24
	.dbline 374
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 375
; 			  }
	xjmp L3
L62:
	.dbline 376
; 		 else{
	.dbline 377
; 		 	  source = SET2_SDI12;
	ldi R24,20
	sts _source,R24
	.dbline 378
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 379
; 			  }
	.dbline 380
; 		 break;
	xjmp L3
L64:
	.dbline 384
; 
; 	 case SET1_SDI34:
; //Ali-Add Start			  
; 		 if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){ 
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L65
X52:
	lds R24,_audio_source_max
	cpi R24,7
	brne L65
X53:
	.dbline 384
	.dbline 385
; 		 	  source = SET1_SDI56;
	ldi R24,15
	sts _source,R24
	.dbline 386
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 387
; 			  }
	xjmp L3
L65:
	.dbline 388
; 		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){ 
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L67
X54:
	lds R24,_audio_source_max
	cpi R24,7
	brne L67
X55:
	.dbline 388
	.dbline 389
; 		 	  source = SET1_SDI78;
	ldi R24,16
	sts _source,R24
	.dbline 390
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 391
; 			  }
	xjmp L3
L67:
	.dbline 393
; //Ali-Add End			  
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){ //Ali-Add
	lds R24,_analog_enabled
	cpi R24,1
	brne L69
X56:
	lds R24,_analog_available
	cpi R24,1
	brne L69
X57:
	.dbline 393
	.dbline 395
; //Ali-Rem		 if ((analog_enabled == YES) && (analog_available == YES)){
; 		 	  source = SET2_ANALOG;
	ldi R24,17
	sts _source,R24
	.dbline 396
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 397
; 			  }
	xjmp L3
L69:
	.dbline 398
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L71
X58:
	.dbline 398
	.dbline 399
; 		 	 source = SET2_AES75;
	ldi R24,18
	sts _source,R24
	.dbline 400
; 			 mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 401
; 			 }
	xjmp L3
L71:
	.dbline 402
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L73
X59:
	.dbline 402
	.dbline 403
; 		 	  source = SET2_AES110;
	ldi R24,19
	sts _source,R24
	.dbline 404
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 405
; 			  }
	xjmp L3
L73:
	.dbline 406
; 		 else if ((sdi12_enabled == YES) && ((audio_source_max == SDI34) || (audio_source_max == SDI78))){ //Ali-Add
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L75
X60:
	lds R16,_audio_source_max
	cpi R16,5
	breq L77
X61:
	cpi R16,7
	brne L75
X62:
L77:
	.dbline 406
	.dbline 408
; //Ali-Rem		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
; 		 	  source = SET2_SDI12;
	ldi R24,20
	sts _source,R24
	.dbline 409
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 410
; 			  }
	xjmp L3
L75:
	.dbline 411
; 		 else{
	.dbline 412
; 		 	  source = SET2_SDI34;
	ldi R24,21
	sts _source,R24
	.dbline 413
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 414
; 			  }
	.dbline 415
; 		 break;
	xjmp L3
L78:
	.dbline 419
; 
; //Ali-Add Start
; 	 case SET1_SDI56:
; 		 if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){ 
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L79
X63:
	lds R24,_audio_source_max
	cpi R24,7
	brne L79
X64:
	.dbline 419
	.dbline 420
; 		 	  source = SET1_SDI78;
	ldi R24,16
	sts _source,R24
	.dbline 421
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 422
; 			  }
	xjmp L3
L79:
	.dbline 423
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L81
X65:
	lds R24,_analog_available
	cpi R24,1
	brne L81
X66:
	.dbline 423
	.dbline 424
; 		 	  source = SET2_ANALOG;
	ldi R24,17
	sts _source,R24
	.dbline 425
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 426
; 			  }
	xjmp L3
L81:
	.dbline 427
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L83
X67:
	.dbline 427
	.dbline 428
; 		 	 source = SET2_AES75;
	ldi R24,18
	sts _source,R24
	.dbline 429
; 			 mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 430
; 			 }
	xjmp L3
L83:
	.dbline 431
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L85
X68:
	.dbline 431
	.dbline 432
; 		 	  source = SET2_AES110;
	ldi R24,19
	sts _source,R24
	.dbline 433
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 434
; 			  }
	xjmp L3
L85:
	.dbline 435
; 		 else if ((sdi12_enabled == YES) && ((audio_source_max == SDI34) || (audio_source_max == SDI78))){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L87
X69:
	lds R16,_audio_source_max
	cpi R16,5
	breq L89
X70:
	cpi R16,7
	brne L87
X71:
L89:
	.dbline 435
	.dbline 436
; 		 	  source = SET2_SDI12;
	ldi R24,20
	sts _source,R24
	.dbline 437
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 438
; 			  }
	xjmp L3
L87:
	.dbline 439
; 		 else if ((sdi34_enabled == YES) && ((audio_source_max == SDI34) || (audio_source_max == SDI78))){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L90
X72:
	lds R16,_audio_source_max
	cpi R16,5
	breq L92
X73:
	cpi R16,7
	brne L90
X74:
L92:
	.dbline 439
	.dbline 440
; 		 	  source = SET2_SDI34;
	ldi R24,21
	sts _source,R24
	.dbline 441
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 442
; 			  }
	xjmp L3
L90:
	.dbline 443
; 		 else{
	.dbline 444
; 		 	  source = SET2_SDI56;
	ldi R24,22
	sts _source,R24
	.dbline 445
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 446
; 			  }
	.dbline 447
; 		 break;
	xjmp L3
L93:
	.dbline 450
; 
; 	 case SET1_SDI78:
; 		 if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L94
X75:
	lds R24,_analog_available
	cpi R24,1
	brne L94
X76:
	.dbline 450
	.dbline 451
; 		 	  source = SET2_ANALOG;
	ldi R24,17
	sts _source,R24
	.dbline 452
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 453
; 			  }
	xjmp L3
L94:
	.dbline 454
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L96
X77:
	.dbline 454
	.dbline 455
; 		 	 source = SET2_AES75;
	ldi R24,18
	sts _source,R24
	.dbline 456
; 			 mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 457
; 			 }
	xjmp L3
L96:
	.dbline 458
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L98
X78:
	.dbline 458
	.dbline 459
; 		 	  source = SET2_AES110;
	ldi R24,19
	sts _source,R24
	.dbline 460
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 461
; 			  }
	xjmp L3
L98:
	.dbline 462
; 		 else if ((sdi12_enabled == YES) && ((audio_source_max == SDI34) || (audio_source_max == SDI78))){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L100
X79:
	lds R16,_audio_source_max
	cpi R16,5
	breq L102
X80:
	cpi R16,7
	brne L100
X81:
L102:
	.dbline 462
	.dbline 463
; 		 	  source = SET2_SDI12;
	ldi R24,20
	sts _source,R24
	.dbline 464
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 465
; 			  }
	xjmp L3
L100:
	.dbline 466
; 		 else if ((sdi34_enabled == YES) && ((audio_source_max == SDI34) || (audio_source_max == SDI78))){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L103
X82:
	lds R16,_audio_source_max
	cpi R16,5
	breq L105
X83:
	cpi R16,7
	brne L103
X84:
L105:
	.dbline 466
	.dbline 467
; 		 	  source = SET2_SDI34;
	ldi R24,21
	sts _source,R24
	.dbline 468
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 469
; 			  }
	xjmp L3
L103:
	.dbline 470
; 		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L106
X85:
	lds R24,_audio_source_max
	cpi R24,7
	brne L106
X86:
	.dbline 470
	.dbline 471
; 		 	  source = SET2_SDI56;
	ldi R24,22
	sts _source,R24
	.dbline 472
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 473
; 			  }
	xjmp L3
L106:
	.dbline 474
; 		 else{
	.dbline 475
; 		 	  source = SET2_SDI78;
	ldi R24,23
	sts _source,R24
	.dbline 476
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 477
; 			  }
	.dbline 478
; 		 break;
	xjmp L3
L108:
	.dbline 482
; //Ali-Add End
; 		 
;      case SET2_ANALOG:
; 		 if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L109
X87:
	.dbline 482
	.dbline 483
; 		 	 source = SET2_AES75;
	ldi R24,18
	sts _source,R24
	.dbline 484
; 			 mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 485
; 			 }
	xjmp L3
L109:
	.dbline 486
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L111
X88:
	.dbline 486
	.dbline 487
; 		 	  source = SET2_AES110;
	ldi R24,19
	sts _source,R24
	.dbline 488
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 489
; 			  }			  
	xjmp L3
L111:
	.dbline 490
; 		 else if ((sdi12_enabled == YES) && ((audio_source_max == SDI34) || (audio_source_max == SDI78))){ //Ali-Add
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L113
X89:
	lds R16,_audio_source_max
	cpi R16,5
	breq L115
X90:
	cpi R16,7
	brne L113
X91:
L115:
	.dbline 490
	.dbline 492
; //Ali-Rem		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
; 		 	  source = SET2_SDI12;
	ldi R24,20
	sts _source,R24
	.dbline 493
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 494
; 			  }
	xjmp L3
L113:
	.dbline 495
; 		 else if ((sdi34_enabled == YES) && ((audio_source_max == SDI34) || (audio_source_max == SDI78))){ //Ali-Add
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L116
X92:
	lds R16,_audio_source_max
	cpi R16,5
	breq L118
X93:
	cpi R16,7
	brne L116
X94:
L118:
	.dbline 495
	.dbline 497
; //Ali-Rem		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
; 		 	  source = SET2_SDI34;
	ldi R24,21
	sts _source,R24
	.dbline 498
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 499
; 			  }
	xjmp L3
L116:
	.dbline 501
; //Ali-Add Start
; 		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L119
X95:
	lds R24,_audio_source_max
	cpi R24,7
	brne L119
X96:
	.dbline 501
	.dbline 502
; 		 	  source = SET2_SDI56;
	ldi R24,22
	sts _source,R24
	.dbline 503
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 504
; 			  }
	xjmp L3
L119:
	.dbline 505
; 		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L121
X97:
	lds R24,_audio_source_max
	cpi R24,7
	brne L121
X98:
	.dbline 505
	.dbline 506
; 		 	  source = SET2_SDI78;
	ldi R24,23
	sts _source,R24
	.dbline 507
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 508
; 			  }
	xjmp L3
L121:
	.dbline 510
; //Ali-Add End			  
; 		 else{
	.dbline 511
; 	          source = SET3_ANALOG;
	ldi R24,24
	sts _source,R24
	.dbline 512
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 513
; 			  }
	.dbline 514
; 		 break;
	xjmp L3
L123:
	.dbline 517
; 
; 	  case SET2_AES75:
; 		 if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L124
X99:
	.dbline 517
	.dbline 518
; 		 	 source = SET2_AES110;
	ldi R24,19
	sts _source,R24
	.dbline 519
; 			 mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 520
; 			 }
	xjmp L3
L124:
	.dbline 521
; 		 else if ((sdi12_enabled == YES) && ((audio_source_max == SDI34) || (audio_source_max == SDI78))){ //Ali-Add
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L126
X100:
	lds R16,_audio_source_max
	cpi R16,5
	breq L128
X101:
	cpi R16,7
	brne L126
X102:
L128:
	.dbline 521
	.dbline 523
; //Ali-Rem		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
; 		 	  source = SET2_SDI12;
	ldi R24,20
	sts _source,R24
	.dbline 524
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 525
; 			  }
	xjmp L3
L126:
	.dbline 526
; 		 else if ((sdi34_enabled == YES) && ((audio_source_max == SDI34) || (audio_source_max == SDI78))){ //Ali-Add
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L129
X103:
	lds R16,_audio_source_max
	cpi R16,5
	breq L131
X104:
	cpi R16,7
	brne L129
X105:
L131:
	.dbline 526
	.dbline 528
; //Ali-Rem		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
; 		 	  source = SET2_SDI34;
	ldi R24,21
	sts _source,R24
	.dbline 529
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 530
; 			  }
	xjmp L3
L129:
	.dbline 532
; //Ali-Add Start
; 		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L132
X106:
	lds R24,_audio_source_max
	cpi R24,7
	brne L132
X107:
	.dbline 532
	.dbline 533
; 		 	  source = SET2_SDI56;
	ldi R24,22
	sts _source,R24
	.dbline 534
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 535
; 			  }
	xjmp L3
L132:
	.dbline 536
; 		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L134
X108:
	lds R24,_audio_source_max
	cpi R24,7
	brne L134
X109:
	.dbline 536
	.dbline 537
; 		 	  source = SET2_SDI78;
	ldi R24,23
	sts _source,R24
	.dbline 538
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 539
; 			  }
	xjmp L3
L134:
	.dbline 541
; //Ali-Add End			  
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L136
X110:
	lds R24,_analog_available
	cpi R24,1
	brne L136
X111:
	.dbline 541
	.dbline 542
; 		 	  source = SET3_ANALOG;
	ldi R24,24
	sts _source,R24
	.dbline 543
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 544
; 			  }
	xjmp L3
L136:
	.dbline 545
; 		 else{
	.dbline 546
; 		 	  source = SET3_AES75;
	ldi R24,25
	sts _source,R24
	.dbline 547
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 548
; 			  }
	.dbline 549
; 		 break;
	xjmp L3
L138:
	.dbline 552
; 
; 	 case SET2_AES110:
; 		 if ((sdi12_enabled == YES) && ((audio_source_max == SDI34) || (audio_source_max == SDI78))){ //Ali-Add
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L139
X112:
	lds R16,_audio_source_max
	cpi R16,5
	breq L141
X113:
	cpi R16,7
	brne L139
X114:
L141:
	.dbline 552
	.dbline 554
; //Ali-Rem		 if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
; 		 	  source = SET2_SDI12;
	ldi R24,20
	sts _source,R24
	.dbline 555
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 556
; 			  }
	xjmp L3
L139:
	.dbline 557
; 		 else if ((sdi34_enabled == YES) && ((audio_source_max == SDI34) || (audio_source_max == SDI78))){ //Ali-Add
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L142
X115:
	lds R16,_audio_source_max
	cpi R16,5
	breq L144
X116:
	cpi R16,7
	brne L142
X117:
L144:
	.dbline 557
	.dbline 559
; //Ali-Rem		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
; 		 	  source = SET2_SDI34;
	ldi R24,21
	sts _source,R24
	.dbline 560
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 561
; 			  }
	xjmp L3
L142:
	.dbline 563
; //Ali-Add Start
; 		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L145
X118:
	lds R24,_audio_source_max
	cpi R24,7
	brne L145
X119:
	.dbline 563
	.dbline 564
; 		 	  source = SET2_SDI56;
	ldi R24,22
	sts _source,R24
	.dbline 565
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 566
; 			  }
	xjmp L3
L145:
	.dbline 567
; 		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L147
X120:
	lds R24,_audio_source_max
	cpi R24,7
	brne L147
X121:
	.dbline 567
	.dbline 568
; 		 	  source = SET2_SDI78;
	ldi R24,23
	sts _source,R24
	.dbline 569
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 570
; 			  }
	xjmp L3
L147:
	.dbline 572
; //Ali-Add End			  
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L149
X122:
	lds R24,_analog_available
	cpi R24,1
	brne L149
X123:
	.dbline 572
	.dbline 573
; 		 	  source = SET3_ANALOG;
	ldi R24,24
	sts _source,R24
	.dbline 574
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 575
; 			  }
	xjmp L3
L149:
	.dbline 576
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L151
X124:
	.dbline 576
	.dbline 577
; 		 	  source = SET3_AES75;
	ldi R24,25
	sts _source,R24
	.dbline 578
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 579
; 			  }
	xjmp L3
L151:
	.dbline 580
; 		 else{
	.dbline 581
; 		 	 source = SET3_AES110;
	ldi R24,26
	sts _source,R24
	.dbline 582
; 			 mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 583
; 			 }
	.dbline 584
; 		 break;
	xjmp L3
L153:
	.dbline 588
; 	
; 	 
; 	 case SET2_SDI12:
; 		 if ((sdi34_enabled == YES) && ((audio_source_max == SDI34) || (audio_source_max == SDI78))){ //Ali-Add
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L154
X125:
	lds R16,_audio_source_max
	cpi R16,5
	breq L156
X126:
	cpi R16,7
	brne L154
X127:
L156:
	.dbline 588
	.dbline 590
; //Ali-Rem		 if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
; 		 	  source = SET2_SDI34;
	ldi R24,21
	sts _source,R24
	.dbline 591
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 592
; 			  }
	xjmp L3
L154:
	.dbline 594
; //Ali-Add Start
; 		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L157
X128:
	lds R24,_audio_source_max
	cpi R24,7
	brne L157
X129:
	.dbline 594
	.dbline 595
; 		 	  source = SET2_SDI56;
	ldi R24,22
	sts _source,R24
	.dbline 596
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 597
; 			  }
	xjmp L3
L157:
	.dbline 598
; 		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L159
X130:
	lds R24,_audio_source_max
	cpi R24,7
	brne L159
X131:
	.dbline 598
	.dbline 599
; 		 	  source = SET2_SDI78;
	ldi R24,23
	sts _source,R24
	.dbline 600
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 601
; 			  }
	xjmp L3
L159:
	.dbline 603
; //Ali-Add End			  
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L161
X132:
	lds R24,_analog_available
	cpi R24,1
	brne L161
X133:
	.dbline 603
	.dbline 604
; 		 	  source = SET3_ANALOG;
	ldi R24,24
	sts _source,R24
	.dbline 605
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 606
; 			  }
	xjmp L3
L161:
	.dbline 607
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L163
X134:
	.dbline 607
	.dbline 608
; 		 	 source = SET3_AES75;
	ldi R24,25
	sts _source,R24
	.dbline 609
; 			 mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 610
; 			 }
	xjmp L3
L163:
	.dbline 611
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L165
X135:
	.dbline 611
	.dbline 612
; 		 	 source = SET3_AES110;
	ldi R24,26
	sts _source,R24
	.dbline 613
; 			 mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 614
; 			 }
	xjmp L3
L165:
	.dbline 615
; 		 else{
	.dbline 616
; 		 	  source = SET3_SDI12;
	ldi R24,27
	sts _source,R24
	.dbline 617
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 618
; 			  }
	.dbline 619
; 		 break;
	xjmp L3
L167:
	.dbline 623
; 
; 	 case SET2_SDI34:
; //Ali-Add Start
; 		 if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L168
X136:
	lds R24,_audio_source_max
	cpi R24,7
	brne L168
X137:
	.dbline 623
	.dbline 624
; 		 	  source = SET2_SDI56;
	ldi R24,22
	sts _source,R24
	.dbline 625
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 626
; 			  }
	xjmp L3
L168:
	.dbline 627
; 		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L170
X138:
	lds R24,_audio_source_max
	cpi R24,7
	brne L170
X139:
	.dbline 627
	.dbline 628
; 		 	  source = SET2_SDI78;
	ldi R24,23
	sts _source,R24
	.dbline 629
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 630
; 			  }
	xjmp L3
L170:
	.dbline 631
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L172
X140:
	lds R24,_analog_available
	cpi R24,1
	brne L172
X141:
	.dbline 631
	.dbline 634
; //Ali-Add End			  
; //Ali-Rem		 if ((analog_enabled == YES) && (analog_available == YES)){
; 		 	  source = SET3_ANALOG;
	ldi R24,24
	sts _source,R24
	.dbline 635
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 636
; 			  }
	xjmp L3
L172:
	.dbline 637
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L174
X142:
	.dbline 637
	.dbline 638
; 		 	  source = SET3_AES75;
	ldi R24,25
	sts _source,R24
	.dbline 639
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 640
; 			  }
	xjmp L3
L174:
	.dbline 641
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L176
X143:
	.dbline 641
	.dbline 642
; 		 	  source = SET3_AES110;
	ldi R24,26
	sts _source,R24
	.dbline 643
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 644
; 			  }
	xjmp L3
L176:
	.dbline 645
; 		 else if ((sdi12_enabled == YES) && ((audio_source_max == SDI34) || (audio_source_max == SDI78))){ //Ali-Add
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L178
X144:
	lds R16,_audio_source_max
	cpi R16,5
	breq L180
X145:
	cpi R16,7
	brne L178
X146:
L180:
	.dbline 645
	.dbline 647
; //Ali-Rem		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
; 		 	  source = SET3_SDI12;
	ldi R24,27
	sts _source,R24
	.dbline 648
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 649
; 			  }
	xjmp L3
L178:
	.dbline 650
; 		 else{
	.dbline 651
; 		 	  source = SET3_SDI34;
	ldi R24,28
	sts _source,R24
	.dbline 652
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 653
; 			  }
	.dbline 654
; 		 break;
	xjmp L3
L181:
	.dbline 658
; 		 
; //Ali-Add Start
; 	 case SET2_SDI56:
; 		 if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L182
X147:
	lds R24,_audio_source_max
	cpi R24,7
	brne L182
X148:
	.dbline 658
	.dbline 659
; 		 	  source = SET2_SDI78;
	ldi R24,23
	sts _source,R24
	.dbline 660
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 661
; 			  }
	xjmp L3
L182:
	.dbline 662
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L184
X149:
	lds R24,_analog_available
	cpi R24,1
	brne L184
X150:
	.dbline 662
	.dbline 663
; 		 	  source = SET3_ANALOG;
	ldi R24,24
	sts _source,R24
	.dbline 664
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 665
; 			  }
	xjmp L3
L184:
	.dbline 666
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L186
X151:
	.dbline 666
	.dbline 667
; 		 	  source = SET3_AES75;
	ldi R24,25
	sts _source,R24
	.dbline 668
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 669
; 			  }
	xjmp L3
L186:
	.dbline 670
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L188
X152:
	.dbline 670
	.dbline 671
; 		 	  source = SET3_AES110;
	ldi R24,26
	sts _source,R24
	.dbline 672
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 673
; 			  }
	xjmp L3
L188:
	.dbline 674
; 		 else if ((sdi12_enabled == YES) && ((audio_source_max == SDI34) || (audio_source_max == SDI78))){ 
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L190
X153:
	lds R16,_audio_source_max
	cpi R16,5
	breq L192
X154:
	cpi R16,7
	brne L190
X155:
L192:
	.dbline 674
	.dbline 675
; 		 	  source = SET3_SDI12;
	ldi R24,27
	sts _source,R24
	.dbline 676
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 677
; 			  }
	xjmp L3
L190:
	.dbline 678
; 		 else if ((sdi34_enabled == YES) && ((audio_source_max == SDI34) || (audio_source_max == SDI78))){ 
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L193
X156:
	lds R16,_audio_source_max
	cpi R16,5
	breq L195
X157:
	cpi R16,7
	brne L193
X158:
L195:
	.dbline 678
	.dbline 679
; 		 	  source = SET3_SDI34;
	ldi R24,28
	sts _source,R24
	.dbline 680
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 681
; 			  }
	xjmp L3
L193:
	.dbline 682
; 		 else{
	.dbline 683
; 		 	  source = SET3_SDI56;
	ldi R24,29
	sts _source,R24
	.dbline 684
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 685
; 			  }
	.dbline 686
; 		 break;
	xjmp L3
L196:
	.dbline 689
; 
; 	 case SET2_SDI78:
; 		 if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L197
X159:
	lds R24,_analog_available
	cpi R24,1
	brne L197
X160:
	.dbline 689
	.dbline 690
; 		 	  source = SET3_ANALOG;
	ldi R24,24
	sts _source,R24
	.dbline 691
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 692
; 			  }
	xjmp L3
L197:
	.dbline 693
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L199
X161:
	.dbline 693
	.dbline 694
; 		 	  source = SET3_AES75;
	ldi R24,25
	sts _source,R24
	.dbline 695
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 696
; 			  }
	xjmp L3
L199:
	.dbline 697
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L201
X162:
	.dbline 697
	.dbline 698
; 		 	  source = SET3_AES110;
	ldi R24,26
	sts _source,R24
	.dbline 699
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 700
; 			  }
	xjmp L3
L201:
	.dbline 701
; 		 else if ((sdi12_enabled == YES) && ((audio_source_max == SDI34) || (audio_source_max == SDI78))){ 
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L203
X163:
	lds R16,_audio_source_max
	cpi R16,5
	breq L205
X164:
	cpi R16,7
	brne L203
X165:
L205:
	.dbline 701
	.dbline 702
; 		 	  source = SET3_SDI12;
	ldi R24,27
	sts _source,R24
	.dbline 703
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 704
; 			  }
	xjmp L3
L203:
	.dbline 705
; 		 else if ((sdi34_enabled == YES) && ((audio_source_max == SDI34) || (audio_source_max == SDI78))){ 
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L206
X166:
	lds R16,_audio_source_max
	cpi R16,5
	breq L208
X167:
	cpi R16,7
	brne L206
X168:
L208:
	.dbline 705
	.dbline 706
; 		 	  source = SET3_SDI34;
	ldi R24,28
	sts _source,R24
	.dbline 707
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 708
; 			  }
	xjmp L3
L206:
	.dbline 709
; 		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){ 
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L209
X169:
	lds R24,_audio_source_max
	cpi R24,7
	brne L209
X170:
	.dbline 709
	.dbline 710
; 		 	  source = SET3_SDI56;
	ldi R24,29
	sts _source,R24
	.dbline 711
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 712
; 			  }
	xjmp L3
L209:
	.dbline 713
; 		 else{
	.dbline 714
; 		 	  source = SET3_SDI78;
	ldi R24,30
	sts _source,R24
	.dbline 715
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 716
; 			  }
	.dbline 717
; 		 break;
	xjmp L3
L211:
	.dbline 721
; //Ali-Add End
; 
; 	 case SET3_ANALOG:
; 		 if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L212
X171:
	.dbline 721
	.dbline 722
; 		 	 source = SET3_AES75;
	ldi R24,25
	sts _source,R24
	.dbline 723
; 			 mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 724
; 			 }
	xjmp L3
L212:
	.dbline 725
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L214
X172:
	.dbline 725
	.dbline 726
; 		 	  source = SET3_AES110;
	ldi R24,26
	sts _source,R24
	.dbline 727
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 728
; 			  }
	xjmp L3
L214:
	.dbline 729
; 		 else if ((sdi12_enabled == YES) && ((audio_source_max == SDI34) || (audio_source_max == SDI78))){ //Ali-Add
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L216
X173:
	lds R16,_audio_source_max
	cpi R16,5
	breq L218
X174:
	cpi R16,7
	brne L216
X175:
L218:
	.dbline 729
	.dbline 731
; //Ali-Rem		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
; 		 	  source = SET3_SDI12;
	ldi R24,27
	sts _source,R24
	.dbline 732
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 733
; 			  }
	xjmp L3
L216:
	.dbline 734
; 		 else if ((sdi34_enabled == YES) && ((audio_source_max == SDI34) || (audio_source_max == SDI78))){ //Ali-Add
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L219
X176:
	lds R16,_audio_source_max
	cpi R16,5
	breq L221
X177:
	cpi R16,7
	brne L219
X178:
L221:
	.dbline 734
	.dbline 736
; //Ali-Rem		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
; 		 	  source = SET3_SDI34;
	ldi R24,28
	sts _source,R24
	.dbline 737
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 738
; 			  }
	xjmp L3
L219:
	.dbline 740
; //Ali-Add Start
; 		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){ 
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L222
X179:
	lds R24,_audio_source_max
	cpi R24,7
	brne L222
X180:
	.dbline 740
	.dbline 741
; 		 	  source = SET3_SDI56;
	ldi R24,29
	sts _source,R24
	.dbline 742
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 743
; 			  }
	xjmp L3
L222:
	.dbline 744
; 		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){ 
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L224
X181:
	lds R24,_audio_source_max
	cpi R24,7
	brne L224
X182:
	.dbline 744
	.dbline 745
; 		 	  source = SET3_SDI78;
	ldi R24,30
	sts _source,R24
	.dbline 746
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 747
; 			  }
	xjmp L3
L224:
	.dbline 749
; //Ali-Add End
; 		 else{
	.dbline 750
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 751
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 752
; 			  }
	.dbline 753
; 		 break;
	xjmp L3
L226:
	.dbline 756
; 
; 	 case SET3_AES75:
; 		 if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L227
X183:
	.dbline 756
	.dbline 757
; 		 	 source = SET3_AES110;
	ldi R24,26
	sts _source,R24
	.dbline 758
; 			 mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 759
; 			 }
	xjmp L3
L227:
	.dbline 760
; 		 else if ((sdi12_enabled == YES) && ((audio_source_max == SDI34) || (audio_source_max == SDI78))){ //Ali-Add
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L229
X184:
	lds R16,_audio_source_max
	cpi R16,5
	breq L231
X185:
	cpi R16,7
	brne L229
X186:
L231:
	.dbline 760
	.dbline 762
; //Ali-Rem		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
; 		 	  source = SET3_SDI12;
	ldi R24,27
	sts _source,R24
	.dbline 763
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 764
; 			  }
	xjmp L3
L229:
	.dbline 765
; 		 else if ((sdi34_enabled == YES) && ((audio_source_max == SDI34) || (audio_source_max == SDI78))){ //Ali-Add
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L232
X187:
	lds R16,_audio_source_max
	cpi R16,5
	breq L234
X188:
	cpi R16,7
	brne L232
X189:
L234:
	.dbline 765
	.dbline 767
; //Ali-Rem		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
; 		 	  source = SET3_SDI34;
	ldi R24,28
	sts _source,R24
	.dbline 768
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 769
; 			  }
	xjmp L3
L232:
	.dbline 771
; //Ali-Add Start
; 		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){ 
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L235
X190:
	lds R24,_audio_source_max
	cpi R24,7
	brne L235
X191:
	.dbline 771
	.dbline 772
; 		 	  source = SET3_SDI56;
	ldi R24,29
	sts _source,R24
	.dbline 773
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 774
; 			  }
	xjmp L3
L235:
	.dbline 775
; 		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){ 
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L237
X192:
	lds R24,_audio_source_max
	cpi R24,7
	brne L237
X193:
	.dbline 775
	.dbline 776
; 		 	  source = SET3_SDI78;
	ldi R24,30
	sts _source,R24
	.dbline 777
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 778
; 			  }
	xjmp L3
L237:
	.dbline 780
; //Ali-Add End
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L239
X194:
	lds R24,_analog_available
	cpi R24,1
	brne L239
X195:
	.dbline 780
	.dbline 781
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 782
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 783
; 			  }
	xjmp L3
L239:
	.dbline 784
; 		 else{
	.dbline 785
; 		 	  source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 786
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 787
; 			  }
	.dbline 788
; 		 break;
	xjmp L3
L241:
	.dbline 791
; 
; 	 case SET3_AES110:
; 		 if ((sdi12_enabled == YES) && ((audio_source_max == SDI34) || (audio_source_max == SDI78))){ //Ali-Add
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L242
X196:
	lds R16,_audio_source_max
	cpi R16,5
	breq L244
X197:
	cpi R16,7
	brne L242
X198:
L244:
	.dbline 791
	.dbline 793
; //Ali-Rem		 if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
; 		 	  source = SET3_SDI12;
	ldi R24,27
	sts _source,R24
	.dbline 794
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 795
; 			  }
	xjmp L3
L242:
	.dbline 796
; 		 else if ((sdi34_enabled == YES) && ((audio_source_max == SDI34) || (audio_source_max == SDI78))){ //Ali-Add
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L245
X199:
	lds R16,_audio_source_max
	cpi R16,5
	breq L247
X200:
	cpi R16,7
	brne L245
X201:
L247:
	.dbline 796
	.dbline 798
; //Ali-Rem		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
; 		 	  source = SET3_SDI34;
	ldi R24,28
	sts _source,R24
	.dbline 799
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 800
; 			  }
	xjmp L3
L245:
	.dbline 802
; //Ali-Add Start
; 		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){ 
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L248
X202:
	lds R24,_audio_source_max
	cpi R24,7
	brne L248
X203:
	.dbline 802
	.dbline 803
; 		 	  source = SET3_SDI56;
	ldi R24,29
	sts _source,R24
	.dbline 804
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 805
; 			  }
	xjmp L3
L248:
	.dbline 806
; 		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){ 
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L250
X204:
	lds R24,_audio_source_max
	cpi R24,7
	brne L250
X205:
	.dbline 806
	.dbline 807
; 		 	  source = SET3_SDI78;
	ldi R24,30
	sts _source,R24
	.dbline 808
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 809
; 			  }
	xjmp L3
L250:
	.dbline 811
; //Ali-Add End
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L252
X206:
	lds R24,_analog_available
	cpi R24,1
	brne L252
X207:
	.dbline 811
	.dbline 812
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 813
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 814
; 			  }
	xjmp L3
L252:
	.dbline 815
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L254
X208:
	.dbline 815
	.dbline 816
; 		 	 source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 817
; 			 mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 818
; 			 }
	xjmp L3
L254:
	.dbline 819
; 		 else{ 
	.dbline 820
; 		 	 source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 821
; 			 mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 822
; 			 }
	.dbline 823
; 		 break;
	xjmp L3
L256:
	.dbline 827
; 	
; 	 
; 	 case SET3_SDI12:
; 		 if ((sdi34_enabled == YES) && ((audio_source_max == SDI34) || (audio_source_max == SDI78))){ //Ali-Add
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L257
X209:
	lds R16,_audio_source_max
	cpi R16,5
	breq L259
X210:
	cpi R16,7
	brne L257
X211:
L259:
	.dbline 827
	.dbline 829
; //Ali-Rem		 if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
; 		 	  source = SET3_SDI34;
	ldi R24,28
	sts _source,R24
	.dbline 830
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 831
; 			  }
	xjmp L3
L257:
	.dbline 833
; //Ali-Add Start
; 		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){ 
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L260
X212:
	lds R24,_audio_source_max
	cpi R24,7
	brne L260
X213:
	.dbline 833
	.dbline 834
; 		 	  source = SET3_SDI56;
	ldi R24,29
	sts _source,R24
	.dbline 835
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 836
; 			  }
	xjmp L3
L260:
	.dbline 837
; 		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){ 
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L262
X214:
	lds R24,_audio_source_max
	cpi R24,7
	brne L262
X215:
	.dbline 837
	.dbline 838
; 		 	  source = SET3_SDI78;
	ldi R24,30
	sts _source,R24
	.dbline 839
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 840
; 			  }
	xjmp L3
L262:
	.dbline 842
; //Ali-Add End
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L264
X216:
	lds R24,_analog_available
	cpi R24,1
	brne L264
X217:
	.dbline 842
	.dbline 843
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 844
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 845
; 			  }
	xjmp L3
L264:
	.dbline 846
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L266
X218:
	.dbline 846
	.dbline 847
; 		 	 source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 848
; 			 mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 849
; 			 }
	xjmp L3
L266:
	.dbline 850
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L268
X219:
	.dbline 850
	.dbline 851
; 		 	  source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 852
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 853
; 			  }
	xjmp L3
L268:
	.dbline 854
; 		 else{
	.dbline 855
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 856
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 857
; 			  }
	.dbline 858
; 		 break;
	xjmp L3
L270:
	.dbline 862
; 
; 	 case SET3_SDI34:
; //Ali-Add Start
; 		 if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){ 
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L271
X220:
	lds R24,_audio_source_max
	cpi R24,7
	brne L271
X221:
	.dbline 862
	.dbline 863
; 		 	  source = SET3_SDI56;
	ldi R24,29
	sts _source,R24
	.dbline 864
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 865
; 			  }
	xjmp L3
L271:
	.dbline 866
; 		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){ 
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L273
X222:
	lds R24,_audio_source_max
	cpi R24,7
	brne L273
X223:
	.dbline 866
	.dbline 867
; 		 	  source = SET3_SDI78;
	ldi R24,30
	sts _source,R24
	.dbline 868
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 869
; 			  }
	xjmp L3
L273:
	.dbline 870
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L275
X224:
	lds R24,_analog_available
	cpi R24,1
	brne L275
X225:
	.dbline 870
	.dbline 873
; //Ali-Add End
; //Ali-Rem		 if ((analog_enabled == YES) && (analog_available == YES)){
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 874
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 875
; 			  }
	xjmp L3
L275:
	.dbline 876
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L277
X226:
	.dbline 876
	.dbline 877
; 		 	 source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 878
; 			 mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 879
; 			 }
	xjmp L3
L277:
	.dbline 880
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L279
X227:
	.dbline 880
	.dbline 881
; 		 	  source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 882
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 883
; 			  }
	xjmp L3
L279:
	.dbline 884
; 		 else if ((sdi12_enabled == YES) && ((audio_source_max == SDI34) || (audio_source_max == SDI78))){ //Ali-Add
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L281
X228:
	lds R16,_audio_source_max
	cpi R16,5
	breq L283
X229:
	cpi R16,7
	brne L281
X230:
L283:
	.dbline 884
	.dbline 886
; //Ali-Rem		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 887
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 888
; 			  }
	xjmp L3
L281:
	.dbline 889
; 		 else{
	.dbline 890
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 891
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 892
; 			  }
	.dbline 893
; 		 break;
	xjmp L3
L284:
	.dbline 897
; 		 
; //Ali-Add Start
; 	 case SET3_SDI56:
; 		 if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){ 
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L285
X231:
	lds R24,_audio_source_max
	cpi R24,7
	brne L285
X232:
	.dbline 897
	.dbline 898
; 		 	  source = SET3_SDI78;
	ldi R24,30
	sts _source,R24
	.dbline 899
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 900
; 			  }
	xjmp L3
L285:
	.dbline 901
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L287
X233:
	lds R24,_analog_available
	cpi R24,1
	brne L287
X234:
	.dbline 901
	.dbline 902
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 903
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 904
; 			  }
	xjmp L3
L287:
	.dbline 905
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L289
X235:
	.dbline 905
	.dbline 906
; 		 	 source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 907
; 			 mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 908
; 			 }
	xjmp L3
L289:
	.dbline 909
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L291
X236:
	.dbline 909
	.dbline 910
; 		 	  source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 911
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 912
; 			  }
	xjmp L3
L291:
	.dbline 913
; 		 else if ((sdi12_enabled == YES) && ((audio_source_max == SDI34) || (audio_source_max == SDI78))){ 
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L293
X237:
	lds R16,_audio_source_max
	cpi R16,5
	breq L295
X238:
	cpi R16,7
	brne L293
X239:
L295:
	.dbline 913
	.dbline 914
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 915
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 916
; 			  }
	xjmp L3
L293:
	.dbline 917
; 		 else if ((sdi34_enabled == YES) && ((audio_source_max == SDI34) || (audio_source_max == SDI78))){ 
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L296
X240:
	lds R16,_audio_source_max
	cpi R16,5
	breq L298
X241:
	cpi R16,7
	brne L296
X242:
L298:
	.dbline 917
	.dbline 918
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 919
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 920
; 			  }
	xjmp L3
L296:
	.dbline 921
; 		 else{
	.dbline 922
; 		 	  source = SET1_SDI56;
	ldi R24,15
	sts _source,R24
	.dbline 923
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 924
; 			  }
	.dbline 925
; 		 break;
	xjmp L3
L299:
	.dbline 928
; 
; 	 case SET3_SDI78:
; 		 if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L300
X243:
	lds R24,_analog_available
	cpi R24,1
	brne L300
X244:
	.dbline 928
	.dbline 929
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 930
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 931
; 			  }
	xjmp L3
L300:
	.dbline 932
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L302
X245:
	.dbline 932
	.dbline 933
; 		 	 source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 934
; 			 mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 935
; 			 }
	xjmp L3
L302:
	.dbline 936
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L304
X246:
	.dbline 936
	.dbline 937
; 		 	  source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 938
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 939
; 			  }
	xjmp L3
L304:
	.dbline 940
; 		 else if ((sdi12_enabled == YES) && ((audio_source_max == SDI34) || (audio_source_max == SDI78))){ 
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L306
X247:
	lds R16,_audio_source_max
	cpi R16,5
	breq L308
X248:
	cpi R16,7
	brne L306
X249:
L308:
	.dbline 940
	.dbline 941
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 942
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 943
; 			  }
	xjmp L3
L306:
	.dbline 944
; 		 else if ((sdi34_enabled == YES) && ((audio_source_max == SDI34) || (audio_source_max == SDI78))){ 
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L309
X250:
	lds R16,_audio_source_max
	cpi R16,5
	breq L311
X251:
	cpi R16,7
	brne L309
X252:
L311:
	.dbline 944
	.dbline 945
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 946
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 947
; 			  }
	xjmp L3
L309:
	.dbline 948
; 		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){ 
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L312
X253:
	lds R24,_audio_source_max
	cpi R24,7
	brne L312
X254:
	.dbline 948
	.dbline 949
; 		 	  source = SET1_SDI56;
	ldi R24,15
	sts _source,R24
	.dbline 950
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 951
; 			  }
	xjmp L3
L312:
	.dbline 952
; 		 else{
	.dbline 953
; 		 	  source = SET1_SDI78;
	ldi R24,16
	sts _source,R24
	.dbline 954
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 955
; 			  }
	.dbline 956
; 		 break;
	xjmp L3
L2:
	.dbline 959
; //Ali-Add End	 
; 	 default:
; 			NOP();
	nop
	.dbline 960
; 			}
L3:
	.dbline -2
L1:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e MODE6_SOURCE_DECREMENT _MODE6_SOURCE_DECREMENT fV
	.area  func_lit(rom, con, rel)
L628:
	.word `L319
	.word `L334
	.word `L349
	.word `L364
	.word `L378
	.word `L392
	.word `L407
	.word `L422
	.word `L437
	.word `L452
	.word `L467
	.word `L481
	.word `L495
	.word `L510
	.word `L525
	.word `L540
	.word `L555
	.word `L570
	.word `L584
	.word `L598
	.word `L613
	.area text(rom, con, rel)
	.even
_MODE6_SOURCE_DECREMENT::
	.dbline -1
	.dbline 964
; 	}
; 	/*****************************************************************/
; 	void MODE6_SOURCE_DECREMENT(void)
; 	{
	.dbline 965
; 	 preset_tally = 0;				 // no presets
	clr R2
	sts _preset_tally,R2
	.dbline 967
;   
; 	 switch(source){
	lds R16,_source
	clr R17
	cpi R16,10
	ldi R30,0
	cpc R17,R30
	brge X512
	xjmp L316
X512:
X257:
	ldi R24,30
	ldi R25,0
	cp R24,R16
	cpc R25,R17
	brge X513
	xjmp L316
X513:
X258:
	ldi R24,<L628
	ldi R25,>L628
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
X259:
	.dbfile C:\Ali\Projects\AMS81-mode-6\06AC0000\ATMELF~1\C040000\mode6.c
	.dbline 967
L319:
	.dbline 970
;  	 case SET1_ANALOG:
; //Ali-Add Start
; 		 if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L320
X260:
	lds R24,_audio_source_max
	cpi R24,7
	brne L320
X261:
	.dbline 970
	.dbline 971
; 		 	  source = SET3_SDI78;
	ldi R24,30
	sts _source,R24
	.dbline 972
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 973
; 			  }
	xjmp L317
L320:
	.dbline 974
; 		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L322
X262:
	lds R24,_audio_source_max
	cpi R24,7
	brne L322
X263:
	.dbline 974
	.dbline 975
; 		 	  source = SET3_SDI56;
	ldi R24,29
	sts _source,R24
	.dbline 976
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 977
; 			  }
	xjmp L317
L322:
	.dbline 978
; 		 else if ((sdi34_enabled == YES) && ((audio_source_max == SDI78) || (audio_source_max == SDI34))){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L324
X264:
	lds R2,_audio_source_max
	mov R24,R2
	cpi R24,7
	breq L326
X265:
	cpi R24,5
	brne L324
X266:
L326:
	.dbline 978
	.dbline 981
; //Ali-Add End
; //Ali-Rem		 if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
; 		 	  source = SET3_SDI34;
	ldi R24,28
	sts _source,R24
	.dbline 982
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 983
; 			  }
	xjmp L317
L324:
	.dbline 984
; 		 else if ((sdi12_enabled == YES) && ((audio_source_max == SDI78) || (audio_source_max == SDI34))){ //Ali-Add
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L327
X267:
	lds R2,_audio_source_max
	mov R24,R2
	cpi R24,7
	breq L329
X268:
	cpi R24,5
	brne L327
X269:
L329:
	.dbline 984
	.dbline 986
; //Ali-Rem		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
; 		 	  source = SET3_SDI12;
	ldi R24,27
	sts _source,R24
	.dbline 987
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 988
; 			  }
	xjmp L317
L327:
	.dbline 989
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L330
X270:
	.dbline 989
	.dbline 990
; 		 	  source = SET3_AES110;
	ldi R24,26
	sts _source,R24
	.dbline 991
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 992
; 			  }
	xjmp L317
L330:
	.dbline 993
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L332
X271:
	.dbline 993
	.dbline 994
; 		 	 source = SET3_AES75;
	ldi R24,25
	sts _source,R24
	.dbline 995
; 			 mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 996
; 			 }
	xjmp L317
L332:
	.dbline 997
; 		 else{
	.dbline 998
; 	          source = SET3_ANALOG;
	ldi R24,24
	sts _source,R24
	.dbline 999
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 1000
; 			  }
	.dbline 1001
; 		 break;
	xjmp L317
L334:
	.dbline 1004
; 
; 	  case SET1_AES75:
; 		 if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L335
X272:
	lds R24,_analog_available
	cpi R24,1
	brne L335
X273:
	.dbline 1004
	.dbline 1005
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 1006
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 1007
; 			  }
	xjmp L317
L335:
	.dbline 1009
; //Ali-Add Start
; 		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L337
X274:
	lds R24,_audio_source_max
	cpi R24,7
	brne L337
X275:
	.dbline 1009
	.dbline 1010
; 		 	  source = SET3_SDI78;
	ldi R24,30
	sts _source,R24
	.dbline 1011
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 1012
; 			  }
	xjmp L317
L337:
	.dbline 1013
; 		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L339
X276:
	lds R24,_audio_source_max
	cpi R24,7
	brne L339
X277:
	.dbline 1013
	.dbline 1014
; 		 	  source = SET3_SDI56;
	ldi R24,29
	sts _source,R24
	.dbline 1015
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 1016
; 			  }
	xjmp L317
L339:
	.dbline 1017
; 		 else if ((sdi34_enabled == YES) && ((audio_source_max == SDI78) || (audio_source_max == SDI34))){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L341
X278:
	lds R16,_audio_source_max
	cpi R16,7
	breq L343
X279:
	cpi R16,5
	brne L341
X280:
L343:
	.dbline 1017
	.dbline 1020
; //Ali-Add End
; //Ali-Rem		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
; 		 	  source = SET3_SDI34;
	ldi R24,28
	sts _source,R24
	.dbline 1021
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 1022
; 			  }
	xjmp L317
L341:
	.dbline 1023
; 		 else if ((sdi12_enabled == YES) && ((audio_source_max == SDI78) || (audio_source_max == SDI34))){ //Ali-Add
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L344
X281:
	lds R16,_audio_source_max
	cpi R16,7
	breq L346
X282:
	cpi R16,5
	brne L344
X283:
L346:
	.dbline 1023
	.dbline 1025
; //Ali-Rem		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
; 		 	  source = SET3_SDI12;
	ldi R24,27
	sts _source,R24
	.dbline 1026
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 1027
; 			  }
	xjmp L317
L344:
	.dbline 1028
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L347
X284:
	.dbline 1028
	.dbline 1029
; 		 	  source = SET3_AES110;
	ldi R24,26
	sts _source,R24
	.dbline 1030
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 1031
; 			  }
	xjmp L317
L347:
	.dbline 1032
; 		 else{
	.dbline 1033
; 		 	  source = SET3_AES75;
	ldi R24,25
	sts _source,R24
	.dbline 1034
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 1035
; 			  }
	.dbline 1036
; 		 break;
	xjmp L317
L349:
	.dbline 1039
; 
; 	 case SET1_AES110:
; 		 if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L350
X285:
	.dbline 1039
	.dbline 1040
; 		 	  source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 1041
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 1042
; 			  }
	xjmp L317
L350:
	.dbline 1043
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L352
X286:
	lds R24,_analog_available
	cpi R24,1
	brne L352
X287:
	.dbline 1043
	.dbline 1044
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 1045
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 1046
; 			  }
	xjmp L317
L352:
	.dbline 1048
; //Ali-Add Start
; 		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L354
X288:
	lds R24,_audio_source_max
	cpi R24,7
	brne L354
X289:
	.dbline 1048
	.dbline 1049
; 		 	  source = SET3_SDI78;
	ldi R24,30
	sts _source,R24
	.dbline 1050
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 1051
; 			  }
	xjmp L317
L354:
	.dbline 1052
; 		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L356
X290:
	lds R24,_audio_source_max
	cpi R24,7
	brne L356
X291:
	.dbline 1052
	.dbline 1053
; 		 	  source = SET3_SDI56;
	ldi R24,29
	sts _source,R24
	.dbline 1054
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 1055
; 			  }
	xjmp L317
L356:
	.dbline 1056
; 		 else if ((sdi34_enabled == YES) && ((audio_source_max == SDI78) || (audio_source_max == SDI34))){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L358
X292:
	lds R16,_audio_source_max
	cpi R16,7
	breq L360
X293:
	cpi R16,5
	brne L358
X294:
L360:
	.dbline 1056
	.dbline 1059
; //Ali-Add End
; //Ali-Rem		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
; 		 	  source = SET3_SDI34;
	ldi R24,28
	sts _source,R24
	.dbline 1060
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 1061
; 			  }
	xjmp L317
L358:
	.dbline 1062
; 		 else if ((sdi12_enabled == YES) && ((audio_source_max == SDI78) || (audio_source_max == SDI34))){ //Ali-Add
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L361
X295:
	lds R16,_audio_source_max
	cpi R16,7
	breq L363
X296:
	cpi R16,5
	brne L361
X297:
L363:
	.dbline 1062
	.dbline 1064
; //Ali-Rem		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
; 		 	  source = SET3_SDI12;
	ldi R24,27
	sts _source,R24
	.dbline 1065
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 1066
; 			  }
	xjmp L317
L361:
	.dbline 1067
; 		 else{
	.dbline 1068
; 		 	 source = SET3_AES110;
	ldi R24,26
	sts _source,R24
	.dbline 1069
; 			 mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 1070
; 			 }
	.dbline 1071
; 		 break;
	xjmp L317
L364:
	.dbline 1074
; 		 
; 	 case SET1_SDI12:
; 		 if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L365
X298:
	.dbline 1074
	.dbline 1075
; 		 	 source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 1076
; 			 mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 1077
; 			 }
	xjmp L317
L365:
	.dbline 1078
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L367
X299:
	.dbline 1078
	.dbline 1079
; 		 	 source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 1080
; 			 mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 1081
; 			 }
	xjmp L317
L367:
	.dbline 1082
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L369
X300:
	lds R24,_analog_available
	cpi R24,1
	brne L369
X301:
	.dbline 1082
	.dbline 1083
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 1084
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 1085
; 			  }
	xjmp L317
L369:
	.dbline 1087
; //Ali-Add Start
; 		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L371
X302:
	lds R24,_audio_source_max
	cpi R24,7
	brne L371
X303:
	.dbline 1087
	.dbline 1088
; 		 	  source = SET3_SDI78;
	ldi R24,30
	sts _source,R24
	.dbline 1089
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 1090
; 			  }
	xjmp L317
L371:
	.dbline 1091
; 		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L373
X304:
	lds R24,_audio_source_max
	cpi R24,7
	brne L373
X305:
	.dbline 1091
	.dbline 1092
; 		 	  source = SET3_SDI56;
	ldi R24,29
	sts _source,R24
	.dbline 1093
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 1094
; 			  }
	xjmp L317
L373:
	.dbline 1095
; 		 else if ((sdi34_enabled == YES) && ((audio_source_max == SDI78) || (audio_source_max == SDI34))){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L375
X306:
	lds R16,_audio_source_max
	cpi R16,7
	breq L377
X307:
	cpi R16,5
	brne L375
X308:
L377:
	.dbline 1095
	.dbline 1098
; //Ali-Add End
; //Ali-Rem		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
; 		 	  source = SET3_SDI34;
	ldi R24,28
	sts _source,R24
	.dbline 1099
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 1100
; 			  }
	xjmp L317
L375:
	.dbline 1101
; 		 else{
	.dbline 1102
; 		 	  source = SET3_SDI12;
	ldi R24,27
	sts _source,R24
	.dbline 1103
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 1104
; 			  }
	.dbline 1105
; 		 break;
	xjmp L317
L378:
	.dbline 1108
; 
; 	 case SET1_SDI34:
; 		 if ((sdi12_enabled == YES) && ((audio_source_max == SDI78) || (audio_source_max == SDI34))){ //Ali-Add
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L379
X309:
	lds R16,_audio_source_max
	cpi R16,7
	breq L381
X310:
	cpi R16,5
	brne L379
X311:
L381:
	.dbline 1108
	.dbline 1110
; //Ali-Rem		 if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 1111
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 1112
; 			  }
	xjmp L317
L379:
	.dbline 1113
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L382
X312:
	.dbline 1113
	.dbline 1114
; 		 	  source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 1115
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 1116
; 			  }
	xjmp L317
L382:
	.dbline 1117
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L384
X313:
	.dbline 1117
	.dbline 1118
; 		 	 source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 1119
; 			 mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 1120
; 			 }
	xjmp L317
L384:
	.dbline 1121
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L386
X314:
	lds R24,_analog_available
	cpi R24,1
	brne L386
X315:
	.dbline 1121
	.dbline 1122
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 1123
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 1124
; 			  }
	xjmp L317
L386:
	.dbline 1126
; //Ali-Add Start
; 		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L388
X316:
	lds R24,_audio_source_max
	cpi R24,7
	brne L388
X317:
	.dbline 1126
	.dbline 1127
; 		 	  source = SET3_SDI78;
	ldi R24,30
	sts _source,R24
	.dbline 1128
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 1129
; 			  }
	xjmp L317
L388:
	.dbline 1130
; 		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L390
X318:
	lds R24,_audio_source_max
	cpi R24,7
	brne L390
X319:
	.dbline 1130
	.dbline 1131
; 		 	  source = SET3_SDI56;
	ldi R24,29
	sts _source,R24
	.dbline 1132
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 1133
; 			  }
	xjmp L317
L390:
	.dbline 1135
; //Ali-Add End
; 		 else{
	.dbline 1136
; 		 	  source = SET3_SDI34;
	ldi R24,28
	sts _source,R24
	.dbline 1137
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 1138
; 			  }
	.dbline 1139
; 		 break;
	xjmp L317
L392:
	.dbline 1143
; 
; //Ali-Add Start
; 	 case SET1_SDI56:
; 		 if ((sdi34_enabled == YES) && ((audio_source_max == SDI78) || (audio_source_max == SDI34))){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L393
X320:
	lds R16,_audio_source_max
	cpi R16,7
	breq L395
X321:
	cpi R16,5
	brne L393
X322:
L395:
	.dbline 1143
	.dbline 1144
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 1145
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 1146
; 			  }
	xjmp L317
L393:
	.dbline 1147
; 		 else if ((sdi12_enabled == YES) && ((audio_source_max == SDI78) || (audio_source_max == SDI34))){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L396
X323:
	lds R16,_audio_source_max
	cpi R16,7
	breq L398
X324:
	cpi R16,5
	brne L396
X325:
L398:
	.dbline 1147
	.dbline 1148
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 1149
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 1150
; 			  }
	xjmp L317
L396:
	.dbline 1151
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L399
X326:
	.dbline 1151
	.dbline 1152
; 		 	  source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 1153
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 1154
; 			  }
	xjmp L317
L399:
	.dbline 1155
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L401
X327:
	.dbline 1155
	.dbline 1156
; 		 	 source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 1157
; 			 mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 1158
; 			 }
	xjmp L317
L401:
	.dbline 1159
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L403
X328:
	lds R24,_analog_available
	cpi R24,1
	brne L403
X329:
	.dbline 1159
	.dbline 1160
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 1161
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 1162
; 			  }
	xjmp L317
L403:
	.dbline 1163
; 		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L405
X330:
	lds R24,_audio_source_max
	cpi R24,7
	brne L405
X331:
	.dbline 1163
	.dbline 1164
; 		 	  source = SET3_SDI78;
	ldi R24,30
	sts _source,R24
	.dbline 1165
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 1166
; 			  }
	xjmp L317
L405:
	.dbline 1167
; 		 else{
	.dbline 1168
; 		 	  source = SET3_SDI56;
	ldi R24,29
	sts _source,R24
	.dbline 1169
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 1170
; 			  }
	.dbline 1171
; 		 break;
	xjmp L317
L407:
	.dbline 1174
; 
; 	 case SET1_SDI78:
; 		 if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L408
X332:
	lds R24,_audio_source_max
	cpi R24,7
	brne L408
X333:
	.dbline 1174
	.dbline 1175
; 		 	  source = SET1_SDI56;
	ldi R24,15
	sts _source,R24
	.dbline 1176
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 1177
; 			  }
	xjmp L317
L408:
	.dbline 1178
; 		 else if ((sdi34_enabled == YES) && ((audio_source_max == SDI78) || (audio_source_max == SDI34))){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L410
X334:
	lds R16,_audio_source_max
	cpi R16,7
	breq L412
X335:
	cpi R16,5
	brne L410
X336:
L412:
	.dbline 1178
	.dbline 1179
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 1180
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 1181
; 			  }
	xjmp L317
L410:
	.dbline 1182
; 		 else if ((sdi12_enabled == YES) && ((audio_source_max == SDI78) || (audio_source_max == SDI34))){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L413
X337:
	lds R16,_audio_source_max
	cpi R16,7
	breq L415
X338:
	cpi R16,5
	brne L413
X339:
L415:
	.dbline 1182
	.dbline 1183
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 1184
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 1185
; 			  }
	xjmp L317
L413:
	.dbline 1186
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L416
X340:
	.dbline 1186
	.dbline 1187
; 		 	  source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 1188
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 1189
; 			  }
	xjmp L317
L416:
	.dbline 1190
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L418
X341:
	.dbline 1190
	.dbline 1191
; 		 	 source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 1192
; 			 mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 1193
; 			 }
	xjmp L317
L418:
	.dbline 1194
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L420
X342:
	lds R24,_analog_available
	cpi R24,1
	brne L420
X343:
	.dbline 1194
	.dbline 1195
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 1196
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 1197
; 			  }
	xjmp L317
L420:
	.dbline 1198
; 		 else{
	.dbline 1199
; 		 	  source = SET3_SDI78;
	ldi R24,30
	sts _source,R24
	.dbline 1200
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 1201
; 			  }
	.dbline 1202
; 		 break;
	xjmp L317
L422:
	.dbline 1207
; //Ali-Add End
; 
;      case SET2_ANALOG:
; //Ali-Add Start
; 		 if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L423
X344:
	lds R24,_audio_source_max
	cpi R24,7
	brne L423
X345:
	.dbline 1207
	.dbline 1208
; 		 	  source = SET1_SDI78;
	ldi R24,16
	sts _source,R24
	.dbline 1209
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 1210
; 			  }
	xjmp L317
L423:
	.dbline 1211
; 		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L425
X346:
	lds R24,_audio_source_max
	cpi R24,7
	brne L425
X347:
	.dbline 1211
	.dbline 1212
; 		 	  source = SET1_SDI56;
	ldi R24,15
	sts _source,R24
	.dbline 1213
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 1214
; 			  }
	xjmp L317
L425:
	.dbline 1215
; 		 else if ((sdi34_enabled == YES) && ((audio_source_max == SDI34) || (audio_source_max == SDI78))){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L427
X348:
	lds R16,_audio_source_max
	cpi R16,5
	breq L429
X349:
	cpi R16,7
	brne L427
X350:
L429:
	.dbline 1215
	.dbline 1218
; //Ali-Add End
; //Ali-Rem		 if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 1219
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 1220
; 			  }
	xjmp L317
L427:
	.dbline 1221
; 		 else if ((sdi12_enabled == YES) && ((audio_source_max == SDI34) || (audio_source_max == SDI78))){ //Ali-Add
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L430
X351:
	lds R16,_audio_source_max
	cpi R16,5
	breq L432
X352:
	cpi R16,7
	brne L430
X353:
L432:
	.dbline 1221
	.dbline 1223
; //Ali-Rem		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 1224
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 1225
; 			  }
	xjmp L317
L430:
	.dbline 1226
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L433
X354:
	.dbline 1226
	.dbline 1227
; 		 	  source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 1228
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 1229
; 			  }
	xjmp L317
L433:
	.dbline 1230
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L435
X355:
	.dbline 1230
	.dbline 1231
; 		 	  source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 1232
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 1233
; 			  }
	xjmp L317
L435:
	.dbline 1234
; 		 else{
	.dbline 1235
; 	          source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 1236
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 1237
; 			  }
	.dbline 1238
; 		 break;
	xjmp L317
L437:
	.dbline 1241
; 
; 	  case SET2_AES75:
; 		 if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L438
X356:
	lds R24,_analog_available
	cpi R24,1
	brne L438
X357:
	.dbline 1241
	.dbline 1242
; 		 	  source = SET2_ANALOG;
	ldi R24,17
	sts _source,R24
	.dbline 1243
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 1244
; 			  }
	xjmp L317
L438:
	.dbline 1246
; //Ali-Add Start
; 		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L440
X358:
	lds R24,_audio_source_max
	cpi R24,7
	brne L440
X359:
	.dbline 1246
	.dbline 1247
; 		 	  source = SET1_SDI78;
	ldi R24,16
	sts _source,R24
	.dbline 1248
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 1249
; 			  }
	xjmp L317
L440:
	.dbline 1250
; 		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L442
X360:
	lds R24,_audio_source_max
	cpi R24,7
	brne L442
X361:
	.dbline 1250
	.dbline 1251
; 		 	  source = SET1_SDI56;
	ldi R24,15
	sts _source,R24
	.dbline 1252
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 1253
; 			  }
	xjmp L317
L442:
	.dbline 1254
; 		 else if ((sdi34_enabled == YES) && ((audio_source_max == SDI34) || (audio_source_max == SDI78))){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L444
X362:
	lds R16,_audio_source_max
	cpi R16,5
	breq L446
X363:
	cpi R16,7
	brne L444
X364:
L446:
	.dbline 1254
	.dbline 1257
; //Ali-Add End
; //Ali-Rem		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 1258
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 1259
; 			  }
	xjmp L317
L444:
	.dbline 1260
; 		 else if ((sdi12_enabled == YES) && ((audio_source_max == SDI34) || (audio_source_max == SDI78))){ //Ali-Add
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L447
X365:
	lds R16,_audio_source_max
	cpi R16,5
	breq L449
X366:
	cpi R16,7
	brne L447
X367:
L449:
	.dbline 1260
	.dbline 1262
; //Ali-Rem		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 1263
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 1264
; 			  }
	xjmp L317
L447:
	.dbline 1265
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L450
X368:
	.dbline 1265
	.dbline 1266
; 		 	  source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 1267
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 1268
; 			  }
	xjmp L317
L450:
	.dbline 1269
; 		 else{
	.dbline 1270
; 		 	  source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 1271
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 1272
; 			  }
	.dbline 1273
; 		 break;
	xjmp L317
L452:
	.dbline 1276
; 
; 	 case SET2_AES110:
; 		 if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L453
X369:
	.dbline 1276
	.dbline 1277
; 		 	  source = SET2_AES75;
	ldi R24,18
	sts _source,R24
	.dbline 1278
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 1279
; 			  }
	xjmp L317
L453:
	.dbline 1280
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L455
X370:
	lds R24,_analog_available
	cpi R24,1
	brne L455
X371:
	.dbline 1280
	.dbline 1281
; 		 	  source = SET2_ANALOG;
	ldi R24,17
	sts _source,R24
	.dbline 1282
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 1283
; 			  }
	xjmp L317
L455:
	.dbline 1285
; //Ali-Add Start
; 		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L457
X372:
	lds R24,_audio_source_max
	cpi R24,7
	brne L457
X373:
	.dbline 1285
	.dbline 1286
; 		 	  source = SET1_SDI78;
	ldi R24,16
	sts _source,R24
	.dbline 1287
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 1288
; 			  }
	xjmp L317
L457:
	.dbline 1289
; 		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L459
X374:
	lds R24,_audio_source_max
	cpi R24,7
	brne L459
X375:
	.dbline 1289
	.dbline 1290
; 		 	  source = SET1_SDI56;
	ldi R24,15
	sts _source,R24
	.dbline 1291
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 1292
; 			  }
	xjmp L317
L459:
	.dbline 1293
; 		 else if ((sdi34_enabled == YES) && ((audio_source_max == SDI34) || (audio_source_max == SDI78))){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L461
X376:
	lds R16,_audio_source_max
	cpi R16,5
	breq L463
X377:
	cpi R16,7
	brne L461
X378:
L463:
	.dbline 1293
	.dbline 1296
; //Ali-Add End
; //Ali-Rem		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 1297
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 1298
; 			  }
	xjmp L317
L461:
	.dbline 1299
; 		 else if ((sdi12_enabled == YES) && ((audio_source_max == SDI34) || (audio_source_max == SDI78))){ //Ali-Add
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L464
X379:
	lds R16,_audio_source_max
	cpi R16,5
	breq L466
X380:
	cpi R16,7
	brne L464
X381:
L466:
	.dbline 1299
	.dbline 1301
; //Ali-Rem		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 1302
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 1303
; 			  }
	xjmp L317
L464:
	.dbline 1304
; 		 else{
	.dbline 1305
; 		 	 source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 1306
; 			 mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 1307
; 			 }
	.dbline 1308
; 		 break;
	xjmp L317
L467:
	.dbline 1312
; 	
; 	 
; 	 case SET2_SDI12:
; 		 if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L468
X382:
	.dbline 1312
	.dbline 1313
; 		 	 source = SET2_AES110;
	ldi R24,19
	sts _source,R24
	.dbline 1314
; 			 mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 1315
; 			 }
	xjmp L317
L468:
	.dbline 1316
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L470
X383:
	.dbline 1316
	.dbline 1317
; 		 	 source = SET2_AES75;
	ldi R24,18
	sts _source,R24
	.dbline 1318
; 			 mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 1319
; 			 }
	xjmp L317
L470:
	.dbline 1320
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L472
X384:
	lds R24,_analog_available
	cpi R24,1
	brne L472
X385:
	.dbline 1320
	.dbline 1321
; 		 	  source = SET2_ANALOG;
	ldi R24,17
	sts _source,R24
	.dbline 1322
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 1323
; 			  }
	xjmp L317
L472:
	.dbline 1325
; //Ali-Add Start
; 		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L474
X386:
	lds R24,_audio_source_max
	cpi R24,7
	brne L474
X387:
	.dbline 1325
	.dbline 1326
; 		 	  source = SET1_SDI78;
	ldi R24,16
	sts _source,R24
	.dbline 1327
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 1328
; 			  }
	xjmp L317
L474:
	.dbline 1329
; 		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L476
X388:
	lds R24,_audio_source_max
	cpi R24,7
	brne L476
X389:
	.dbline 1329
	.dbline 1330
; 		 	  source = SET1_SDI56;
	ldi R24,15
	sts _source,R24
	.dbline 1331
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 1332
; 			  }
	xjmp L317
L476:
	.dbline 1333
; 		 else if ((sdi34_enabled == YES) && ((audio_source_max == SDI34) || (audio_source_max == SDI78))){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L478
X390:
	lds R16,_audio_source_max
	cpi R16,5
	breq L480
X391:
	cpi R16,7
	brne L478
X392:
L480:
	.dbline 1333
	.dbline 1336
; //Ali-Add End
; //Ali-Rem		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 1337
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 1338
; 			  }
	xjmp L317
L478:
	.dbline 1339
; 		 else{
	.dbline 1340
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 1341
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 1342
; 			  }
	.dbline 1343
; 		 break;
	xjmp L317
L481:
	.dbline 1346
; 
; 	 case SET2_SDI34:
; 		 if ((sdi12_enabled == YES) && ((audio_source_max == SDI34) || (audio_source_max == SDI78))){ //Ali-Add
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L482
X393:
	lds R16,_audio_source_max
	cpi R16,5
	breq L484
X394:
	cpi R16,7
	brne L482
X395:
L484:
	.dbline 1346
	.dbline 1348
; //Ali-Rem		 if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
; 		 	  source = SET2_SDI12;
	ldi R24,20
	sts _source,R24
	.dbline 1349
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 1350
; 			  }
	xjmp L317
L482:
	.dbline 1351
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L485
X396:
	.dbline 1351
	.dbline 1352
; 		 	  source = SET2_AES110;
	ldi R24,19
	sts _source,R24
	.dbline 1353
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 1354
; 			  }
	xjmp L317
L485:
	.dbline 1355
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L487
X397:
	.dbline 1355
	.dbline 1356
; 		 	  source = SET2_AES75;
	ldi R24,18
	sts _source,R24
	.dbline 1357
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 1358
; 			  }
	xjmp L317
L487:
	.dbline 1359
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L489
X398:
	lds R24,_analog_available
	cpi R24,1
	brne L489
X399:
	.dbline 1359
	.dbline 1360
; 		 	  source = SET2_ANALOG;
	ldi R24,17
	sts _source,R24
	.dbline 1361
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 1362
; 			  }
	xjmp L317
L489:
	.dbline 1364
; //Ali-Add Start
; 		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L491
X400:
	lds R24,_audio_source_max
	cpi R24,7
	brne L491
X401:
	.dbline 1364
	.dbline 1365
; 		 	  source = SET1_SDI78;
	ldi R24,16
	sts _source,R24
	.dbline 1366
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 1367
; 			  }
	xjmp L317
L491:
	.dbline 1368
; 		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L493
X402:
	lds R24,_audio_source_max
	cpi R24,7
	brne L493
X403:
	.dbline 1368
	.dbline 1369
; 		 	  source = SET1_SDI56;
	ldi R24,15
	sts _source,R24
	.dbline 1370
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 1371
; 			  }
	xjmp L317
L493:
	.dbline 1373
; //Ali-Add End
; 		 else{
	.dbline 1374
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 1375
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 1376
; 			  }
	.dbline 1377
; 		 break;
	xjmp L317
L495:
	.dbline 1381
; 
; //Ali-Add Start
; 	 case SET2_SDI56:
; 		 if ((sdi34_enabled == YES) && ((audio_source_max == SDI34) || (audio_source_max == SDI78))){ 
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L496
X404:
	lds R16,_audio_source_max
	cpi R16,5
	breq L498
X405:
	cpi R16,7
	brne L496
X406:
L498:
	.dbline 1381
	.dbline 1382
; 		 	  source = SET2_SDI34;
	ldi R24,21
	sts _source,R24
	.dbline 1383
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 1384
; 			  }
	xjmp L317
L496:
	.dbline 1385
; 		 else if ((sdi12_enabled == YES) && ((audio_source_max == SDI34) || (audio_source_max == SDI78))){ 
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L499
X407:
	lds R16,_audio_source_max
	cpi R16,5
	breq L501
X408:
	cpi R16,7
	brne L499
X409:
L501:
	.dbline 1385
	.dbline 1386
; 		 	  source = SET2_SDI12;
	ldi R24,20
	sts _source,R24
	.dbline 1387
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 1388
; 			  }
	xjmp L317
L499:
	.dbline 1389
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L502
X410:
	.dbline 1389
	.dbline 1390
; 		 	  source = SET2_AES110;
	ldi R24,19
	sts _source,R24
	.dbline 1391
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 1392
; 			  }
	xjmp L317
L502:
	.dbline 1393
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L504
X411:
	.dbline 1393
	.dbline 1394
; 		 	  source = SET2_AES75;
	ldi R24,18
	sts _source,R24
	.dbline 1395
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 1396
; 			  }
	xjmp L317
L504:
	.dbline 1397
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L506
X412:
	lds R24,_analog_available
	cpi R24,1
	brne L506
X413:
	.dbline 1397
	.dbline 1398
; 		 	  source = SET2_ANALOG;
	ldi R24,17
	sts _source,R24
	.dbline 1399
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 1400
; 			  }
	xjmp L317
L506:
	.dbline 1401
; 		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L508
X414:
	lds R24,_audio_source_max
	cpi R24,7
	brne L508
X415:
	.dbline 1401
	.dbline 1402
; 		 	  source = SET1_SDI78;
	ldi R24,16
	sts _source,R24
	.dbline 1403
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 1404
; 			  }
	xjmp L317
L508:
	.dbline 1405
; 		 else{
	.dbline 1406
; 		 	  source = SET1_SDI56;
	ldi R24,15
	sts _source,R24
	.dbline 1407
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 1408
; 			  }
	.dbline 1409
; 		 break;
	xjmp L317
L510:
	.dbline 1412
; 
; 	 case SET2_SDI78:
; 		 if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){ 
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L511
X416:
	lds R24,_audio_source_max
	cpi R24,7
	brne L511
X417:
	.dbline 1412
	.dbline 1413
; 		 	  source = SET2_SDI56;
	ldi R24,22
	sts _source,R24
	.dbline 1414
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 1415
; 			  }
	xjmp L317
L511:
	.dbline 1416
; 		 else if ((sdi34_enabled == YES) && ((audio_source_max == SDI34) || (audio_source_max == SDI78))){ 
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L513
X418:
	lds R16,_audio_source_max
	cpi R16,5
	breq L515
X419:
	cpi R16,7
	brne L513
X420:
L515:
	.dbline 1416
	.dbline 1417
; 		 	  source = SET2_SDI34;
	ldi R24,21
	sts _source,R24
	.dbline 1418
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 1419
; 			  }
	xjmp L317
L513:
	.dbline 1420
; 		 else if ((sdi12_enabled == YES) && ((audio_source_max == SDI34) || (audio_source_max == SDI78))){ 
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L516
X421:
	lds R16,_audio_source_max
	cpi R16,5
	breq L518
X422:
	cpi R16,7
	brne L516
X423:
L518:
	.dbline 1420
	.dbline 1421
; 		 	  source = SET2_SDI12;
	ldi R24,20
	sts _source,R24
	.dbline 1422
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 1423
; 			  }
	xjmp L317
L516:
	.dbline 1424
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L519
X424:
	.dbline 1424
	.dbline 1425
; 		 	  source = SET2_AES110;
	ldi R24,19
	sts _source,R24
	.dbline 1426
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 1427
; 			  }
	xjmp L317
L519:
	.dbline 1428
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L521
X425:
	.dbline 1428
	.dbline 1429
; 		 	  source = SET2_AES75;
	ldi R24,18
	sts _source,R24
	.dbline 1430
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 1431
; 			  }
	xjmp L317
L521:
	.dbline 1432
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L523
X426:
	lds R24,_analog_available
	cpi R24,1
	brne L523
X427:
	.dbline 1432
	.dbline 1433
; 		 	  source = SET2_ANALOG;
	ldi R24,17
	sts _source,R24
	.dbline 1434
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 1435
; 			  }
	xjmp L317
L523:
	.dbline 1436
; 		 else{
	.dbline 1437
; 		 	  source = SET1_SDI78;
	ldi R24,16
	sts _source,R24
	.dbline 1438
; 			  mode6_setup = SET1;
	ldi R24,1
	sts _mode6_setup,R24
	.dbline 1439
; 			  }
	.dbline 1440
; 		 break;
	xjmp L317
L525:
	.dbline 1445
; //Ali-Add End
; 
; 	 case SET3_ANALOG:
; //Ali-Add Start
; 		 if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L526
X428:
	lds R24,_audio_source_max
	cpi R24,7
	brne L526
X429:
	.dbline 1445
	.dbline 1446
; 		 	  source = SET2_SDI78;
	ldi R24,23
	sts _source,R24
	.dbline 1447
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 1448
; 			  }
	xjmp L317
L526:
	.dbline 1449
; 		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L528
X430:
	lds R24,_audio_source_max
	cpi R24,7
	brne L528
X431:
	.dbline 1449
	.dbline 1450
; 		 	  source = SET2_SDI56;
	ldi R24,22
	sts _source,R24
	.dbline 1451
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 1452
; 			  }
	xjmp L317
L528:
	.dbline 1453
; 		 else if ((sdi34_enabled == YES) && ((audio_source_max == SDI34) || (audio_source_max == SDI78))){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L530
X432:
	lds R16,_audio_source_max
	cpi R16,5
	breq L532
X433:
	cpi R16,7
	brne L530
X434:
L532:
	.dbline 1453
	.dbline 1456
; //Ali-Add End
; //Ali-Rem		 if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
; 		 	  source = SET2_SDI34;
	ldi R24,21
	sts _source,R24
	.dbline 1457
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 1458
; 			  }
	xjmp L317
L530:
	.dbline 1459
; 		 else if ((sdi12_enabled == YES) && ((audio_source_max == SDI34) || (audio_source_max == SDI78))){ //Ali-Add
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L533
X435:
	lds R16,_audio_source_max
	cpi R16,5
	breq L535
X436:
	cpi R16,7
	brne L533
X437:
L535:
	.dbline 1459
	.dbline 1461
; //Ali-Rem		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
; 		 	  source = SET2_SDI12;
	ldi R24,20
	sts _source,R24
	.dbline 1462
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 1463
; 			  }
	xjmp L317
L533:
	.dbline 1464
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L536
X438:
	.dbline 1464
	.dbline 1465
; 		 	  source = SET2_AES110;
	ldi R24,19
	sts _source,R24
	.dbline 1466
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 1467
; 			  }
	xjmp L317
L536:
	.dbline 1468
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L538
X439:
	.dbline 1468
	.dbline 1469
; 		 	  source = SET2_AES75;
	ldi R24,18
	sts _source,R24
	.dbline 1470
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 1471
; 			  }
	xjmp L317
L538:
	.dbline 1472
; 		 else{
	.dbline 1473
; 		 	  source = SET2_ANALOG;
	ldi R24,17
	sts _source,R24
	.dbline 1474
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 1475
; 			  }
	.dbline 1476
; 		 break;
	xjmp L317
L540:
	.dbline 1479
; 
; 	 case SET3_AES75:
; 		 if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L541
X440:
	lds R24,_analog_available
	cpi R24,1
	brne L541
X441:
	.dbline 1479
	.dbline 1480
; 		 	  source = SET3_ANALOG;
	ldi R24,24
	sts _source,R24
	.dbline 1481
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 1482
; 			  }
	xjmp L317
L541:
	.dbline 1484
; //Ali-Add Start
; 		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L543
X442:
	lds R24,_audio_source_max
	cpi R24,7
	brne L543
X443:
	.dbline 1484
	.dbline 1485
; 		 	  source = SET2_SDI78;
	ldi R24,23
	sts _source,R24
	.dbline 1486
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 1487
; 			  }
	xjmp L317
L543:
	.dbline 1488
; 		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L545
X444:
	lds R24,_audio_source_max
	cpi R24,7
	brne L545
X445:
	.dbline 1488
	.dbline 1489
; 		 	  source = SET2_SDI56;
	ldi R24,22
	sts _source,R24
	.dbline 1490
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 1491
; 			  }
	xjmp L317
L545:
	.dbline 1492
; 		 else if ((sdi34_enabled == YES) && ((audio_source_max == SDI34) || (audio_source_max == SDI78))){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L547
X446:
	lds R16,_audio_source_max
	cpi R16,5
	breq L549
X447:
	cpi R16,7
	brne L547
X448:
L549:
	.dbline 1492
	.dbline 1495
; //Ali-Add End
; //Ali-Rem		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
; 		 	  source = SET2_SDI34;
	ldi R24,21
	sts _source,R24
	.dbline 1496
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 1497
; 			  }
	xjmp L317
L547:
	.dbline 1498
; 		 else if ((sdi12_enabled == YES) && ((audio_source_max == SDI34) || (audio_source_max == SDI78))){ //Ali-Add
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L550
X449:
	lds R16,_audio_source_max
	cpi R16,5
	breq L552
X450:
	cpi R16,7
	brne L550
X451:
L552:
	.dbline 1498
	.dbline 1500
; //Ali-Rem		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
; 		 	  source = SET2_SDI12;
	ldi R24,20
	sts _source,R24
	.dbline 1501
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 1502
; 			  }
	xjmp L317
L550:
	.dbline 1503
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L553
X452:
	.dbline 1503
	.dbline 1504
; 		 	  source = SET2_AES110;
	ldi R24,19
	sts _source,R24
	.dbline 1505
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 1506
; 			  }
	xjmp L317
L553:
	.dbline 1507
; 		 else{
	.dbline 1508
; 		 	  source = SET2_AES75;
	ldi R24,18
	sts _source,R24
	.dbline 1509
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 1510
; 			  } 
	.dbline 1511
; 		 break;
	xjmp L317
L555:
	.dbline 1514
; 
; 	 case SET3_AES110:
; 		 if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L556
X453:
	.dbline 1514
	.dbline 1515
; 		 	 source = SET3_AES75;
	ldi R24,25
	sts _source,R24
	.dbline 1516
; 			 mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 1517
; 			 }
	xjmp L317
L556:
	.dbline 1518
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L558
X454:
	lds R24,_analog_available
	cpi R24,1
	brne L558
X455:
	.dbline 1518
	.dbline 1519
; 		 	  source = SET3_ANALOG;
	ldi R24,24
	sts _source,R24
	.dbline 1520
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 1521
; 			  }
	xjmp L317
L558:
	.dbline 1523
; //Ali-Add Start
; 		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L560
X456:
	lds R24,_audio_source_max
	cpi R24,7
	brne L560
X457:
	.dbline 1523
	.dbline 1524
; 		 	  source = SET2_SDI78;
	ldi R24,23
	sts _source,R24
	.dbline 1525
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 1526
; 			  }
	xjmp L317
L560:
	.dbline 1527
; 		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L562
X458:
	lds R24,_audio_source_max
	cpi R24,7
	brne L562
X459:
	.dbline 1527
	.dbline 1528
; 		 	  source = SET2_SDI56;
	ldi R24,22
	sts _source,R24
	.dbline 1529
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 1530
; 			  }
	xjmp L317
L562:
	.dbline 1531
; 		 else if ((sdi34_enabled == YES) && ((audio_source_max == SDI34) || (audio_source_max == SDI78))){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L564
X460:
	lds R16,_audio_source_max
	cpi R16,5
	breq L566
X461:
	cpi R16,7
	brne L564
X462:
L566:
	.dbline 1531
	.dbline 1534
; //Ali-Add End
; //Ali-Rem		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
; 		 	  source = SET2_SDI34;
	ldi R24,21
	sts _source,R24
	.dbline 1535
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 1536
; 			  }
	xjmp L317
L564:
	.dbline 1537
; 		 else if ((sdi12_enabled == YES) && ((audio_source_max == SDI34) || (audio_source_max == SDI78))){ //Ali-Add
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L567
X463:
	lds R16,_audio_source_max
	cpi R16,5
	breq L569
X464:
	cpi R16,7
	brne L567
X465:
L569:
	.dbline 1537
	.dbline 1539
; //Ali-Rem		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
; 		 	  source = SET2_SDI12;
	ldi R24,20
	sts _source,R24
	.dbline 1540
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 1541
; 			  }
	xjmp L317
L567:
	.dbline 1542
; 		 else{ 
	.dbline 1543
; 		 	   source = SET2_AES110;
	ldi R24,19
	sts _source,R24
	.dbline 1544
; 			   mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 1545
; 			   }
	.dbline 1546
; 		 break;
	xjmp L317
L570:
	.dbline 1550
; 	
; 	 
; 	 case SET3_SDI12:
; 		 if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L571
X466:
	.dbline 1550
	.dbline 1551
; 		 	 source = SET3_AES110;
	ldi R24,26
	sts _source,R24
	.dbline 1552
; 			 mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 1553
; 			 }
	xjmp L317
L571:
	.dbline 1554
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L573
X467:
	.dbline 1554
	.dbline 1555
; 		 	 source = SET3_AES75;
	ldi R24,25
	sts _source,R24
	.dbline 1556
; 			 mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 1557
; 			 }
	xjmp L317
L573:
	.dbline 1558
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L575
X468:
	lds R24,_analog_available
	cpi R24,1
	brne L575
X469:
	.dbline 1558
	.dbline 1559
; 		 	  source = SET3_ANALOG;
	ldi R24,24
	sts _source,R24
	.dbline 1560
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 1561
; 			  }
	xjmp L317
L575:
	.dbline 1563
; //Ali-Add Start
; 		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L577
X470:
	lds R24,_audio_source_max
	cpi R24,7
	brne L577
X471:
	.dbline 1563
	.dbline 1564
; 		 	  source = SET2_SDI78;
	ldi R24,23
	sts _source,R24
	.dbline 1565
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 1566
; 			  }
	xjmp L317
L577:
	.dbline 1567
; 		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L579
X472:
	lds R24,_audio_source_max
	cpi R24,7
	brne L579
X473:
	.dbline 1567
	.dbline 1568
; 		 	  source = SET2_SDI56;
	ldi R24,22
	sts _source,R24
	.dbline 1569
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 1570
; 			  }
	xjmp L317
L579:
	.dbline 1571
; 		 else if ((sdi34_enabled == YES) && ((audio_source_max == SDI34) || (audio_source_max == SDI78))){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L581
X474:
	lds R16,_audio_source_max
	cpi R16,5
	breq L583
X475:
	cpi R16,7
	brne L581
X476:
L583:
	.dbline 1571
	.dbline 1574
; //Ali-Add End
; //Ali-Rem		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
; 		 	  source = SET2_SDI34;
	ldi R24,21
	sts _source,R24
	.dbline 1575
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 1576
; 			  }
	xjmp L317
L581:
	.dbline 1577
; 		 else{
	.dbline 1578
; 		 	  source = SET2_SDI12;
	ldi R24,20
	sts _source,R24
	.dbline 1579
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 1580
; 			  }
	.dbline 1581
; 		 break;
	xjmp L317
L584:
	.dbline 1584
; 
; 	 case SET3_SDI34:
; 		 if ((sdi12_enabled == YES) && ((audio_source_max == SDI34) || (audio_source_max == SDI78))){ //Ali-Add
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L585
X477:
	lds R16,_audio_source_max
	cpi R16,5
	breq L587
X478:
	cpi R16,7
	brne L585
X479:
L587:
	.dbline 1584
	.dbline 1586
; //Ali-Rem		 if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
; 		 	  source = SET3_SDI12;
	ldi R24,27
	sts _source,R24
	.dbline 1587
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 1588
; 			  }
	xjmp L317
L585:
	.dbline 1589
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L588
X480:
	.dbline 1589
	.dbline 1590
; 		 	  source = SET3_AES110;
	ldi R24,26
	sts _source,R24
	.dbline 1591
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 1592
; 			  }
	xjmp L317
L588:
	.dbline 1593
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L590
X481:
	.dbline 1593
	.dbline 1594
; 		 	 source = SET3_AES75;
	ldi R24,25
	sts _source,R24
	.dbline 1595
; 			 mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 1596
; 			 }
	xjmp L317
L590:
	.dbline 1597
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L592
X482:
	lds R24,_analog_available
	cpi R24,1
	brne L592
X483:
	.dbline 1597
	.dbline 1598
; 		 	  source = SET3_ANALOG;
	ldi R24,24
	sts _source,R24
	.dbline 1599
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 1600
; 			  }
	xjmp L317
L592:
	.dbline 1602
; //Ali-Add Start
; 		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L594
X484:
	lds R24,_audio_source_max
	cpi R24,7
	brne L594
X485:
	.dbline 1602
	.dbline 1603
; 		 	  source = SET2_SDI78;
	ldi R24,23
	sts _source,R24
	.dbline 1604
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 1605
; 			  }
	xjmp L317
L594:
	.dbline 1606
; 		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L596
X486:
	lds R24,_audio_source_max
	cpi R24,7
	brne L596
X487:
	.dbline 1606
	.dbline 1607
; 		 	  source = SET2_SDI56;
	ldi R24,22
	sts _source,R24
	.dbline 1608
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 1609
; 			  }
	xjmp L317
L596:
	.dbline 1611
; //Ali-Add End
; 		 else{
	.dbline 1612
; 		 	  source = SET2_SDI34;
	ldi R24,21
	sts _source,R24
	.dbline 1613
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 1614
; 			  }
	.dbline 1615
; 		 break;
	xjmp L317
L598:
	.dbline 1619
; 		 
; //Ali-Add Start
; 	 case SET3_SDI56:
; 		 if ((sdi34_enabled == YES) && ((audio_source_max == SDI34) || (audio_source_max == SDI78))){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L599
X488:
	lds R16,_audio_source_max
	cpi R16,5
	breq L601
X489:
	cpi R16,7
	brne L599
X490:
L601:
	.dbline 1619
	.dbline 1620
; 		 	  source = SET3_SDI34;
	ldi R24,28
	sts _source,R24
	.dbline 1621
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 1622
; 			  }
	xjmp L317
L599:
	.dbline 1623
; 		 else if ((sdi12_enabled == YES) && ((audio_source_max == SDI34) || (audio_source_max == SDI78))){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L602
X491:
	lds R16,_audio_source_max
	cpi R16,5
	breq L604
X492:
	cpi R16,7
	brne L602
X493:
L604:
	.dbline 1623
	.dbline 1624
; 		 	  source = SET3_SDI12;
	ldi R24,27
	sts _source,R24
	.dbline 1625
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 1626
; 			  }
	xjmp L317
L602:
	.dbline 1627
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L605
X494:
	.dbline 1627
	.dbline 1628
; 		 	  source = SET3_AES110;
	ldi R24,26
	sts _source,R24
	.dbline 1629
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 1630
; 			  }
	xjmp L317
L605:
	.dbline 1631
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L607
X495:
	.dbline 1631
	.dbline 1632
; 		 	 source = SET3_AES75;
	ldi R24,25
	sts _source,R24
	.dbline 1633
; 			 mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 1634
; 			 }
	xjmp L317
L607:
	.dbline 1635
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L609
X496:
	lds R24,_analog_available
	cpi R24,1
	brne L609
X497:
	.dbline 1635
	.dbline 1636
; 		 	  source = SET3_ANALOG;
	ldi R24,24
	sts _source,R24
	.dbline 1637
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 1638
; 			  }
	xjmp L317
L609:
	.dbline 1639
; 		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L611
X498:
	lds R24,_audio_source_max
	cpi R24,7
	brne L611
X499:
	.dbline 1639
	.dbline 1640
; 		 	  source = SET2_SDI78;
	ldi R24,23
	sts _source,R24
	.dbline 1641
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 1642
; 			  }
	xjmp L317
L611:
	.dbline 1643
; 		 else{
	.dbline 1644
; 		 	  source = SET2_SDI56;
	ldi R24,22
	sts _source,R24
	.dbline 1645
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 1646
; 			  }
	.dbline 1647
; 		 break;
	xjmp L317
L613:
	.dbline 1650
; 
; 	 case SET3_SDI78:
; 		 if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L614
X500:
	lds R24,_audio_source_max
	cpi R24,7
	brne L614
X501:
	.dbline 1650
	.dbline 1651
; 		 	  source = SET3_SDI56;
	ldi R24,29
	sts _source,R24
	.dbline 1652
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 1653
; 			  }
	xjmp L317
L614:
	.dbline 1654
; 		 else if ((sdi34_enabled == YES) && ((audio_source_max == SDI34) || (audio_source_max == SDI78))){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L616
X502:
	lds R16,_audio_source_max
	cpi R16,5
	breq L618
X503:
	cpi R16,7
	brne L616
X504:
L618:
	.dbline 1654
	.dbline 1655
; 		 	  source = SET3_SDI34;
	ldi R24,28
	sts _source,R24
	.dbline 1656
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 1657
; 			  }
	xjmp L317
L616:
	.dbline 1658
; 		 else if ((sdi12_enabled == YES) && ((audio_source_max == SDI34) || (audio_source_max == SDI78))){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L619
X505:
	lds R16,_audio_source_max
	cpi R16,5
	breq L621
X506:
	cpi R16,7
	brne L619
X507:
L621:
	.dbline 1658
	.dbline 1659
; 		 	  source = SET3_SDI12;
	ldi R24,27
	sts _source,R24
	.dbline 1660
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 1661
; 			  }
	xjmp L317
L619:
	.dbline 1662
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L622
X508:
	.dbline 1662
	.dbline 1663
; 		 	  source = SET3_AES110;
	ldi R24,26
	sts _source,R24
	.dbline 1664
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 1665
; 			  }
	xjmp L317
L622:
	.dbline 1666
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L624
X509:
	.dbline 1666
	.dbline 1667
; 		 	 source = SET3_AES75;
	ldi R24,25
	sts _source,R24
	.dbline 1668
; 			 mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 1669
; 			 }
	xjmp L317
L624:
	.dbline 1670
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L626
X510:
	lds R24,_analog_available
	cpi R24,1
	brne L626
X511:
	.dbline 1670
	.dbline 1671
; 		 	  source = SET3_ANALOG;
	ldi R24,24
	sts _source,R24
	.dbline 1672
; 			  mode6_setup = SET3;
	ldi R24,3
	sts _mode6_setup,R24
	.dbline 1673
; 			  }
	xjmp L317
L626:
	.dbline 1674
; 		 else{
	.dbline 1675
; 		 	  source = SET2_SDI78;
	ldi R24,23
	sts _source,R24
	.dbline 1676
; 			  mode6_setup = SET2;
	ldi R24,2
	sts _mode6_setup,R24
	.dbline 1677
; 			  }
	.dbline 1678
; 		 break;
	xjmp L317
L316:
	.dbline 1682
; //Ali-Add End
; 
; 	 default:
; 			NOP();
	nop
	.dbline 1683
; 			}
L317:
	.dbline -2
L315:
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
	.dbline 1687
; 	}
; /**************************************************************************/
; void MODE6_TRANSLATE_PUSHBUTTONS(unsigned char data1)
; {
	.dbline 1688
;  	if (input_refresh == YES){
	lds R24,_input_refresh
	cpi R24,1
	breq X609
	xjmp L630
X609:
X514:
	.dbline 1688
	.dbline 1689
;  	   switch (screen){
	lds R20,_screen
	clr R21
	cpi R20,11
	ldi R30,0
	cpc R21,R30
	brne X610
	xjmp L725
X610:
X515:
	cpi R20,12
	ldi R30,0
	cpc R21,R30
	brne X611
	xjmp L739
X611:
X516:
	ldi R24,12
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brlt L781
X517:
L780:
	cpi R20,1
	ldi R30,0
	cpc R21,R30
	breq L635
X518:
	cpi R20,3
	ldi R30,0
	cpc R21,R30
	brne X612
	xjmp L668
X612:
X519:
	xjmp L632
L781:
	cpi R20,100
	ldi R30,0
	cpc R21,R30
	brne X613
	xjmp L633
X613:
X520:
	cpi R20,101
	ldi R30,0
	cpc R21,R30
	brne X614
	xjmp L633
X614:
X521:
	cpi R20,102
	ldi R30,0
	cpc R21,R30
	brne X615
	xjmp L633
X615:
X522:
	cpi R20,103
	ldi R30,0
	cpc R21,R30
	brne X616
	xjmp L633
X616:
X523:
	cpi R20,104
	ldi R30,0
	cpc R21,R30
	brne X617
	xjmp L633
X617:
X524:
	xjmp L632
L635:
	.dbline 1691
; 	   case SOURCE_SCREEN:			// different source inputs
; 		 activity_counter = 0;		//reset the counter for supplementary screens
	clr R2
	clr R3
	sts _activity_counter+1,R3
	sts _activity_counter,R2
	.dbline 1693
; 		 
; 		 communication_mode = SOURCE_SCREEN;
	ldi R24,1
	sts _communication_mode,R24
	.dbline 1695
; 		 
;  		 if ((data1 & 0x02) != 0){ 	// input 4
	sbrs R10,1
	rjmp L636
X525:
	.dbline 1695
	.dbline 1702
;  	   	 	//refresh = YES;	   //you must update the screen to acknowledge the change
; 		 
; 			//preset = 0;
; 		    //input &= ~0xA9;
; 		    //preset_tally = 0;  				 // clear presets
; 			
; 			screen = PRESET_SCREEN;	 //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1703
; 		 	screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1704
;  	   	 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1706
; 		 	   
; 			communication_mode = PRESET_SCREEN;
	ldi R24,3
	sts _communication_mode,R24
	.dbline 1708
; 		 
; 			if ((input & 0x40) == 0){
	lds R2,_input
	sbrc R2,6
	rjmp L638
X526:
	.dbline 1708
	.dbline 1709
; 			   input |=  0x40;	 // turn on input 4
	mov R24,R2
	ori R24,64
	sts _input,R24
	.dbline 1710
; 			   input &= ~0x16;   // turn off input 1-3
	andi R24,233
	sts _input,R24
	.dbline 1713
; 			   //input_number = NO4;
; 			   //s_input_number = NO4;
; 			   preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 1714
; 			   preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 1715
; 			   preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 1717
; 			   	  
; 			   }
L638:
	.dbline 1718
; 		 }
L636:
	.dbline 1721
;  		 
; 		 
; 		 if ((data1 & 0x01) != 0){	 // preset D
	sbrs R10,0
	rjmp L640
X527:
	.dbline 1721
	.dbline 1728
; 		 	   //screen = PRESET_SCREEN;	 //next time in go to preset select screen
; 		 	   //screen_display = PRESET_SCREEN;	 // display the preset screen
;  	   	 	   //refresh = YES;	   //you must update the screen to acknowledge the change
; 		 	   
; 			   //communication_mode = PRESET_SCREEN;
; 		 
; 		 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1734
; 		 
; 			   //preset = 0;
; 		       //input &= ~0x56;
; 			   //preset_tally = 0;  				 // clear presets
; 			   
; 			   input |= 0x02;	 // turn on input 1
	lds R24,_input
	ori R24,2
	sts _input,R24
	.dbline 1735
; 			   input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 1736
; 			   preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 1737
; 			   preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 1738
; 			   preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 1741
; 			   
; 			
; 		 	   if ((input & 0x80) == 0){
	lds R2,_input
	sbrc R2,7
	rjmp L642
X528:
	.dbline 1741
	.dbline 1742
; 			   	  input |=  0x80;	  	 // turn on preset D
	mov R24,R2
	ori R24,128
	sts _input,R24
	.dbline 1743
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 1747
; 			   	  //preset = chD;
; 			   	  //preset_tally = input & PRESET_MASK;
; 				  //preset_selector = LEFT;
; 			   	  input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 1748
; 			   	  s_input_number = NO4;
	sts _s_input_number,R24
	.dbline 1749
; 				  }
L642:
	.dbline 1750
; 		 	}
L640:
	.dbline 1753
; 
; 			
; 		 if ((data1 & 0x08) != 0){ 	// input 3
	sbrs R10,3
	rjmp L644
X529:
	.dbline 1753
	.dbline 1760
;  	   	 	//refresh = YES;	   //you must update the screen to acknowledge the change
; 		 
; 		 	//preset = 0;
; 		    //input &= ~0xA9;
; 		    //preset_tally = 0;  				 // clear presets
; 			
; 			screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1761
; 		 	screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1762
;  	   	 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1764
; 		 	   
; 			communication_mode = PRESET_SCREEN;
	ldi R24,3
	sts _communication_mode,R24
	.dbline 1766
; 			
; 			if ((input & 0x10) == 0){
	lds R2,_input
	sbrc R2,4
	rjmp L646
X530:
	.dbline 1766
	.dbline 1767
; 			   input |= 0x10;	 // turn on input 3
	mov R24,R2
	ori R24,16
	sts _input,R24
	.dbline 1768
; 			   input &= ~0x46;	 // turn off input 1,2 and 4
	andi R24,185
	sts _input,R24
	.dbline 1771
; 			   //input_number = NO3;
; 			   //s_input_number = NO3;
; 			   preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 1772
; 			   preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 1773
; 			   preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 1774
; 			   }
L646:
	.dbline 1775
; 		    }
L644:
	.dbline 1777
;  		 
; 			if ((data1 & 0x04) != 0){ 	// preset C
	sbrs R10,2
	rjmp L648
X531:
	.dbline 1777
	.dbline 1784
;  	   	 	   //screen = PRESET_SCREEN;	   //next time in go to preset select screen
; 		 	   //screen_display = PRESET_SCREEN;	 // display the preset screen
;  	   	 	   //refresh = YES;	   //you must update the screen to acknowledge the change
; 		 	   
; 			   //communication_mode = PRESET_SCREEN;
; 			   
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1791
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
	.dbline 1792
; 			   input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 1793
; 			   preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 1794
; 			   preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 1795
; 			   preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 1798
; 			   
; 		 
; 		 	   if ((input & 0x20) == 0){
	lds R2,_input
	sbrc R2,5
	rjmp L650
X532:
	.dbline 1798
	.dbline 1799
; 			   	  input |=  0x20;	  	 // turn on preset C
	mov R24,R2
	ori R24,32
	sts _input,R24
	.dbline 1800
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 1804
; 			   	  //preset = chC;
; 			   	  //preset_tally = input & PRESET_MASK;
; 				  //preset_selector = LEFT;
; 				  input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	.dbline 1805
; 			   	  s_input_number = NO3;
	sts _s_input_number,R24
	.dbline 1806
; 			      }
L650:
	.dbline 1807
; 		 	}
L648:
	.dbline 1810
; 		 	
; 		 
; 		 if ((data1 & 0x20) != 0){ 	// input 2
	sbrs R10,5
	rjmp L652
X533:
	.dbline 1810
	.dbline 1817
; 		 	//refresh = YES;	   //you must update the screen to acknowledge the change
; 		 
; 		 	//preset = 0;
; 		    //input &= ~0xA9;
; 		    //preset_tally = 0;  				 // clear presets
; 			
; 			screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1818
; 		 	screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1819
;  	   	 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1821
; 		 
; 		 	communication_mode = PRESET_SCREEN;
	ldi R24,3
	sts _communication_mode,R24
	.dbline 1824
; 			   
; 			
; 			if ((input & 0x04) == 0){
	lds R2,_input
	sbrc R2,2
	rjmp L654
X534:
	.dbline 1824
	.dbline 1825
; 			   input |= 0x04;	 // turn on input 2
	mov R24,R2
	ori R24,4
	sts _input,R24
	.dbline 1826
; 			   input &= ~0x52;	 // turn off input 1,3 and 4
	andi R24,173
	sts _input,R24
	.dbline 1829
; 			   //input_number = NO2;
; 			   //s_input_number = NO2;
; 			   preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 1830
; 			   preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 1831
; 			   preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 1832
; 			   }
L654:
	.dbline 1833
; 		 }
L652:
	.dbline 1835
;  		 
; 		 if ((data1 & 0x10) != 0){ 	// preset B
	sbrs R10,4
	rjmp L656
X535:
	.dbline 1835
	.dbline 1842
;  	   	 	   //screen = PRESET_SCREEN;	   //next time in go to preset select screen
; 		 	   //screen_display = PRESET_SCREEN;	 // display the preset screen
;  	   	 	   //refresh = YES;	   //you must update the screen to acknowledge the change
; 		 
; 		 	   //communication_mode = PRESET_SCREEN;
; 			   
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1849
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
	.dbline 1850
; 			   input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 1851
; 			   preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 1852
; 			   preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 1853
; 			   preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 1855
; 			   
; 		 	   if ((input & 0x08) == 0){
	lds R2,_input
	sbrc R2,3
	rjmp L658
X536:
	.dbline 1855
	.dbline 1856
; 			   	  input |=  0x08;	  	 // turn on preset B
	mov R24,R2
	ori R24,8
	sts _input,R24
	.dbline 1857
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 1861
; 			   	  //preset = chB;
; 			   	  //preset_tally = input & PRESET_MASK;
; 				  //preset_selector = LEFT;
; 				  input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	.dbline 1862
; 			   	  s_input_number = NO2;
	sts _s_input_number,R24
	.dbline 1864
; 			   
; 			   	  }
L658:
	.dbline 1865
; 		 	}
L656:
	.dbline 1867
; 		
; 		 if ((data1 & 0x40) != 0){ 	// input 1
	sbrs R10,6
	rjmp L660
X537:
	.dbline 1867
	.dbline 1874
; 		 	//refresh = YES;	   //you must update the screen to acknowledge the change
; 		 
; 		 	//preset = 0;
; 		    //input &= ~0xA9;
; 		    //preset_tally = 0;  				 // clear presets
; 			
; 			screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1875
; 		 	screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1876
;  	   	 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1878
; 		 
; 		 	communication_mode = PRESET_SCREEN;
	ldi R24,3
	sts _communication_mode,R24
	.dbline 1880
; 			
; 			if ((input & 0x02) == 0){
	lds R2,_input
	sbrc R2,1
	rjmp L662
X538:
	.dbline 1880
	.dbline 1881
; 			   input |= 0x02;	 // turn on input 1
	mov R24,R2
	ori R24,2
	sts _input,R24
	.dbline 1882
; 			   input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 1885
; 			   //input_number = NO1;
; 			   //s_input_number = NO1;
; 			   preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 1886
; 			   preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 1887
; 			   preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 1888
; 			   }
L662:
	.dbline 1889
; 		 }
L660:
	.dbline 1891
; 			 	
; 			if ((data1 & 0x80) != 0){ 	// preset A
	sbrs R10,7
	rjmp L664
X539:
	.dbline 1891
	.dbline 1897
;  	   	 	   //screen = PRESET_SCREEN;	   //next time in go to preset select screen
; 		 	   //screen_display = PRESET_SCREEN;	 // display the preset screen
;  	   	 	   //refresh = YES;	   //you must update the screen to acknowledge the change
; 		 
; 		 	   //communication_mode = PRESET_SCREEN;
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1903
; 		 
; 		 	   //preset = 0;
; 		       //input &= ~0xA9;
; 		       //preset_tally = 0;  				 // clear presets
; 			   
; 			   input |= 0x02;	 // turn on input 1
	lds R24,_input
	ori R24,2
	sts _input,R24
	.dbline 1904
; 			   input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 1907
; 			   //input_number = NO1;
; 			   //s_input_number = NO1;
; 			   preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 1908
; 			   preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 1909
; 			   preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 1912
; 			   
; 			
; 		 	   if ((input & 0x01) == 0){
	lds R2,_input
	sbrc R2,0
	rjmp L666
X540:
	.dbline 1912
	.dbline 1913
; 			   	  input |=  0x01;	  	 // turn on preset A
	mov R24,R2
	ori R24,1
	sts _input,R24
	.dbline 1914
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 1918
; 			   	  //preset = chA;
; 			   	  //preset_tally = input & PRESET_MASK;
; 				  //preset_selector = LEFT;
; 				  input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	.dbline 1919
; 			   	  s_input_number = NO1;
	sts _s_input_number,R24
	.dbline 1920
; 			   	  }
L666:
	.dbline 1921
; 		    }
L664:
	.dbline 1923
; 		   
; 		 SAVE_INPUT_SOURCE_INFORMATION();
	xcall _SAVE_INPUT_SOURCE_INFORMATION
	.dbline 1924
; 		 PROCESS_AUDIO_SOURCE(source);
	lds R16,_source
	xcall _PROCESS_AUDIO_SOURCE
	.dbline 1926
; 		 
; 		 break;
	xjmp L633
L668:
	.dbline 1929
; 		 
; 	case PRESET_SCREEN:			// different mix inputs
; 		 activity_counter = 0;
	clr R2
	clr R3
	sts _activity_counter+1,R3
	sts _activity_counter,R2
	.dbline 1930
; 		 screen_display = PRESET_SCREEN;	 // display the source screen
	ldi R24,3
	sts _screen_display,R24
	.dbline 1933
;  		 //information_refresh = YES; // send preset information
; 		 
; 		 communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 1934
; 		 communication_monitor_counter = 0;
	sts _communication_monitor_counter+1,R3
	sts _communication_monitor_counter,R2
	.dbline 1937
; 		 
;  		 //if ((data1 & 0x01) != 0){	 // preset D
; 		 if ((data1 & 0x02) != 0){		 //input 4
	sbrs R10,1
	rjmp L669
X541:
	.dbline 1937
	.dbline 1938
; 		 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1939
; 		 	   screen = PRESET_SCREEN;	 //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1940
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1942
;  	   	 	   //if (((input & 0x80) != 0) && (preset_selector == LEFT)){
; 			   if (((input & 0x40) != 0) && (preset_selector == LEFT)){
	lds R2,_input
	sbrs R2,6
	rjmp L671
X542:
	lds R2,_preset_selector
	tst R2
	brne L671
X543:
	.dbline 1942
	.dbline 1945
; 			   	  //input |=  0x80;	  	 // turn on preset D
; 			   	  //input &= ~0x29;    	 // turn off input A-C
; 				  input |= 0x40;
	lds R24,_input
	ori R24,64
	sts _input,R24
	.dbline 1946
; 				  input &= ~0x16;
	andi R24,233
	sts _input,R24
	.dbline 1947
; 				  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 1948
; 			   	  preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 1949
; 				  preset_selector = RIGHT;
	ldi R24,1
	sts _preset_selector,R24
	.dbline 1950
; 			   	  }
	xjmp L672
L671:
	.dbline 1952
; 			   //else if (((input & 0x80) != 0) && (preset_selector == RIGHT)){
; 			   else if (((input & 0x40) != 0) && (preset_selector == RIGHT)){
	lds R2,_input
	sbrs R2,6
	rjmp L673
X544:
	lds R24,_preset_selector
	cpi R24,1
	brne L673
X545:
	.dbline 1952
	.dbline 1955
; 			   	  //input |=  0x80;	  	 // turn on preset D
; 			   	  //input &= ~0x29;    	 // turn off input A-C
; 				  input |= 0x40;
	mov R24,R2
	ori R24,64
	sts _input,R24
	.dbline 1956
; 				  input &= ~0x16;
	andi R24,233
	sts _input,R24
	.dbline 1957
; 				  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 1958
; 			   	  preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 1959
; 			   	  preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 1960
; 			 	  }
	xjmp L674
L673:
	.dbline 1961
; 			   else if (((input & 0x40) != 0) && (preset_selector == LEFT_AND_RIGHT)){
	lds R2,_input
	sbrs R2,6
	rjmp L675
X546:
	lds R24,_preset_selector
	cpi R24,2
	brne L675
X547:
	.dbline 1961
	.dbline 1962
; 			      input |= 0x40;
	mov R24,R2
	ori R24,64
	sts _input,R24
	.dbline 1963
; 				  input &= ~0x16;
	andi R24,233
	sts _input,R24
	.dbline 1964
; 				  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 1965
; 			   	  preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 1966
; 			   	  preset_selector = LEFT_PLUS_RIGHT;
	ldi R24,3
	sts _preset_selector,R24
	.dbline 1967
; 			 	  }
	xjmp L676
L675:
	.dbline 1968
; 			   else if (((input & 0x40) != 0) && (preset_selector == LEFT_PLUS_RIGHT)){
	lds R2,_input
	sbrs R2,6
	rjmp L677
X548:
	lds R24,_preset_selector
	cpi R24,3
	brne L677
X549:
	.dbline 1968
	.dbline 1969
; 			   	  input |= 0x40;
	mov R24,R2
	ori R24,64
	sts _input,R24
	.dbline 1970
; 				  input &= ~0x16;
	andi R24,233
	sts _input,R24
	.dbline 1971
; 				  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 1972
; 			   	  preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 1973
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 1974
; 			   	  }
	xjmp L678
L677:
	.dbline 1975
; 			   else{
	.dbline 1976
; 			   	  input |= 0x40;
	lds R24,_input
	ori R24,64
	sts _input,R24
	.dbline 1977
; 				  input &= ~0x16;
	andi R24,233
	sts _input,R24
	.dbline 1978
; 				  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 1979
; 			   	  preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 1980
; 				  preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 1981
; 			   	  }
L678:
L676:
L674:
L672:
	.dbline 1982
; 		 	}
L669:
	.dbline 1984
; 		 	//if ((data1 & 0x04) != 0){ 	// preset C
; 			if ((data1 & 0x08) != 0){
	sbrs R10,3
	rjmp L679
X550:
	.dbline 1984
	.dbline 1985
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1986
; 		 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1987
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1990
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   //if (((input & 0x20) != 0) && (preset_selector == LEFT)){
; 			   if (((input & 0x10) != 0) && (preset_selector == LEFT)){
	lds R2,_input
	sbrs R2,4
	rjmp L681
X551:
	lds R2,_preset_selector
	tst R2
	brne L681
X552:
	.dbline 1990
	.dbline 1993
; 			   	  //input |=  0x20;	  	 // turn on preset C
; 			   	  //input &= ~0x89;    	 // turn off input A,B,D
; 				  input |= 0x10;
	lds R24,_input
	ori R24,16
	sts _input,R24
	.dbline 1994
; 				  input &= ~0x46;
	andi R24,185
	sts _input,R24
	.dbline 1995
; 				  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 1996
; 			   	  preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 1997
; 				  preset_selector = RIGHT;
	ldi R24,1
	sts _preset_selector,R24
	.dbline 1998
; 			   	  }
	xjmp L682
L681:
	.dbline 2000
; 			   //else if (((input & 0x20) != 0) && (preset_selector == RIGHT)){
; 			   else if (((input & 0x10) != 0) && (preset_selector == RIGHT)){
	lds R2,_input
	sbrs R2,4
	rjmp L683
X553:
	lds R24,_preset_selector
	cpi R24,1
	brne L683
X554:
	.dbline 2000
	.dbline 2003
; 			   	  //input |=  0x20;	  	 // turn on preset C
; 			   	  //input &= ~0x89;    	 // turn off input A,B,D
; 				  input |= 0x10;
	mov R24,R2
	ori R24,16
	sts _input,R24
	.dbline 2004
; 				  input &= ~0x46;
	andi R24,185
	sts _input,R24
	.dbline 2005
; 				  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 2006
; 			   	  preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 2007
; 				  preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 2008
; 			   	  }
	xjmp L684
L683:
	.dbline 2010
; 			   //else if (((input & 0x20) != 0) && (preset_selector == LEFT_AND_RIGHT)){
; 			   else if (((input & 0x10) != 0) && (preset_selector == LEFT_AND_RIGHT)){
	lds R2,_input
	sbrs R2,4
	rjmp L685
X555:
	lds R24,_preset_selector
	cpi R24,2
	brne L685
X556:
	.dbline 2010
	.dbline 2013
; 			   	  //input |=  0x20;	  	 // turn on preset C
; 			   	  //input &= ~0x89;    	 // turn off input A,B,D
; 				  input |= 0x10;
	mov R24,R2
	ori R24,16
	sts _input,R24
	.dbline 2014
; 				  input &= ~0x46;
	andi R24,185
	sts _input,R24
	.dbline 2015
; 				  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 2016
; 			   	  preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 2017
; 				  preset_selector = LEFT_PLUS_RIGHT;
	ldi R24,3
	sts _preset_selector,R24
	.dbline 2018
; 			   	  }
	xjmp L686
L685:
	.dbline 2019
; 			   else if (((input & 0x10) != 0) && (preset_selector == LEFT_PLUS_RIGHT)){
	lds R2,_input
	sbrs R2,4
	rjmp L687
X557:
	lds R24,_preset_selector
	cpi R24,3
	brne L687
X558:
	.dbline 2019
	.dbline 2020
; 			   	  input |= 0x10;
	mov R24,R2
	ori R24,16
	sts _input,R24
	.dbline 2021
; 				  input &= ~0x46;
	andi R24,185
	sts _input,R24
	.dbline 2022
; 				  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 2023
; 			   	  preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 2024
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 2025
; 			   	  }
	xjmp L688
L687:
	.dbline 2026
; 			   else{
	.dbline 2027
; 			   	  input |= 0x10;
	lds R24,_input
	ori R24,16
	sts _input,R24
	.dbline 2028
; 				  input &= ~0x46;
	andi R24,185
	sts _input,R24
	.dbline 2029
; 				  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 2030
; 			   	  preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 2031
; 				  preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 2032
; 			   	  }
L688:
L686:
L684:
L682:
	.dbline 2033
; 		 	}
L679:
	.dbline 2035
; 		 	//if ((data1 & 0x10) != 0){ 	// preset B
; 			if ((data1 & 0x20) != 0){
	sbrs R10,5
	rjmp L689
X559:
	.dbline 2035
	.dbline 2036
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2037
; 		 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2038
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2041
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   //if (((input & 0x08) != 0) && (preset_selector == LEFT)){
; 			   if (((input & 0x04) != 0) && (preset_selector == LEFT)){
	lds R2,_input
	sbrs R2,2
	rjmp L691
X560:
	lds R2,_preset_selector
	tst R2
	brne L691
X561:
	.dbline 2041
	.dbline 2044
; 			   	  //input |=  0x08;	  	 // turn on preset B
; 			   	  //input &= ~0xA1;    	 // turn off input A,C,D
; 				  input |= 0x04;
	lds R24,_input
	ori R24,4
	sts _input,R24
	.dbline 2045
; 				  input &= ~0x52;
	andi R24,173
	sts _input,R24
	.dbline 2046
; 				  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 2047
; 			   	  preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 2048
; 				  preset_selector = RIGHT;
	ldi R24,1
	sts _preset_selector,R24
	.dbline 2049
; 			   	  }
	xjmp L692
L691:
	.dbline 2051
; 			   //else if (((input & 0x08) != 0) && (preset_selector == RIGHT)){
; 			   else if (((input & 0x04) != 0) && (preset_selector == RIGHT)){
	lds R2,_input
	sbrs R2,2
	rjmp L693
X562:
	lds R24,_preset_selector
	cpi R24,1
	brne L693
X563:
	.dbline 2051
	.dbline 2054
; 			   	  //input |=  0x08;	  	 // turn on preset B
; 			   	  //input &= ~0xA1;    	 // turn off input A,C,D
; 				  input |= 0x04;
	mov R24,R2
	ori R24,4
	sts _input,R24
	.dbline 2055
; 				  input &= ~0x52;
	andi R24,173
	sts _input,R24
	.dbline 2056
; 				  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 2057
; 			   	  preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 2058
; 				  preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 2059
; 			   	  }
	xjmp L694
L693:
	.dbline 2061
; 			   //else if (((input & 0x08) != 0) && (preset_selector == LEFT_AND_RIGHT)){
; 			   else if (((input & 0x04) != 0) && (preset_selector == LEFT_AND_RIGHT)){
	lds R2,_input
	sbrs R2,2
	rjmp L695
X564:
	lds R24,_preset_selector
	cpi R24,2
	brne L695
X565:
	.dbline 2061
	.dbline 2064
; 			   	  //input |=  0x08;	  	 // turn on preset B
; 			   	  //input &= ~0xA1;    	 // turn off input A,C,D
; 				  input |= 0x04;
	mov R24,R2
	ori R24,4
	sts _input,R24
	.dbline 2065
; 				  input &= ~0x52;
	andi R24,173
	sts _input,R24
	.dbline 2066
; 				  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 2067
; 			   	  preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 2068
; 				  preset_selector = LEFT_PLUS_RIGHT;
	ldi R24,3
	sts _preset_selector,R24
	.dbline 2069
; 			   	  }
	xjmp L696
L695:
	.dbline 2070
; 			   else if (((input & 0x04) != 0) && (preset_selector == LEFT_PLUS_RIGHT)){
	lds R2,_input
	sbrs R2,2
	rjmp L697
X566:
	lds R24,_preset_selector
	cpi R24,3
	brne L697
X567:
	.dbline 2070
	.dbline 2071
; 				  input |= 0x04;
	mov R24,R2
	ori R24,4
	sts _input,R24
	.dbline 2072
; 				  input &= ~0x52;
	andi R24,173
	sts _input,R24
	.dbline 2073
; 				  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 2074
; 			   	  preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 2075
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 2076
; 			   	  }
	xjmp L698
L697:
	.dbline 2077
; 			   else{
	.dbline 2078
; 				  input |= 0x04;
	lds R24,_input
	ori R24,4
	sts _input,R24
	.dbline 2079
; 				  input &= ~0x52;
	andi R24,173
	sts _input,R24
	.dbline 2080
; 				  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 2081
; 			   	  preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 2082
; 				  preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 2083
; 			   	  }
L698:
L696:
L694:
L692:
	.dbline 2084
; 		 	}
L689:
	.dbline 2086
; 		 	//if ((data1 & 0x80) != 0){ 	// preset A
; 			if ((data1 & 0x40) != 0){
	sbrs R10,6
	rjmp L699
X568:
	.dbline 2086
	.dbline 2087
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2088
; 		 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2089
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2092
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   //if (((input & 0x01) != 0) && (preset_selector == LEFT)){
; 			   if (((input & 0x02) != 0) && (preset_selector == LEFT)){
	lds R2,_input
	sbrs R2,1
	rjmp L701
X569:
	lds R2,_preset_selector
	tst R2
	brne L701
X570:
	.dbline 2092
	.dbline 2095
; 			   	  //input |=  0x01;	  	 // turn on preset A
; 			   	  //input &= ~0xA8;    	 // turn off input B-D
; 				  input |= 0x02;
	lds R24,_input
	ori R24,2
	sts _input,R24
	.dbline 2096
; 				  input &= ~0x54;
	andi R24,171
	sts _input,R24
	.dbline 2097
; 				  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 2098
; 			   	  preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 2099
; 				  preset_selector = RIGHT;
	ldi R24,1
	sts _preset_selector,R24
	.dbline 2100
; 			   	  }
	xjmp L702
L701:
	.dbline 2102
; 			   //else if (((input & 0x01) != 0) && (preset_selector == RIGHT)){
; 			   else if (((input & 0x02) != 0) && (preset_selector == RIGHT)){
	lds R2,_input
	sbrs R2,1
	rjmp L703
X571:
	lds R24,_preset_selector
	cpi R24,1
	brne L703
X572:
	.dbline 2102
	.dbline 2105
; 			   	  //input |=  0x01;	  	 // turn on preset A
; 			   	  //input &= ~0xA8;    	 // turn off input B-D
; 				  input |= 0x02;
	mov R24,R2
	ori R24,2
	sts _input,R24
	.dbline 2106
; 				  input &= ~0x54;
	andi R24,171
	sts _input,R24
	.dbline 2107
; 				  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 2108
; 			   	  preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 2109
; 				  preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 2110
; 			   	  }
	xjmp L704
L703:
	.dbline 2112
; 			   //else if (((input & 0x01) != 0) && (preset_selector == LEFT_AND_RIGHT)){
; 			   else if (((input & 0x02) != 0) && (preset_selector == LEFT_AND_RIGHT)){
	lds R2,_input
	sbrs R2,1
	rjmp L705
X573:
	lds R24,_preset_selector
	cpi R24,2
	brne L705
X574:
	.dbline 2112
	.dbline 2115
; 			   	  //input |=  0x01;	  	 // turn on preset A
; 			   	  //input &= ~0xA8;    	 // turn off input B-D
; 				  input |= 0x02;
	mov R24,R2
	ori R24,2
	sts _input,R24
	.dbline 2116
; 				  input &= ~0x54;
	andi R24,171
	sts _input,R24
	.dbline 2117
; 				  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 2118
; 			   	  preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 2119
; 				  preset_selector = LEFT_PLUS_RIGHT;
	ldi R24,3
	sts _preset_selector,R24
	.dbline 2120
; 			   	  }
	xjmp L706
L705:
	.dbline 2121
; 			   else if (((input & 0x02) != 0) && (preset_selector == LEFT_PLUS_RIGHT)){
	lds R2,_input
	sbrs R2,1
	rjmp L707
X575:
	lds R24,_preset_selector
	cpi R24,3
	brne L707
X576:
	.dbline 2121
	.dbline 2122
; 			   	  input |= 0x02;
	mov R24,R2
	ori R24,2
	sts _input,R24
	.dbline 2123
; 				  input &= ~0x54;
	andi R24,171
	sts _input,R24
	.dbline 2124
; 				  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 2125
; 			   	  preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 2126
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 2127
; 			   	  }
	xjmp L708
L707:
	.dbline 2128
; 			   else{
	.dbline 2129
; 			   	  input |= 0x02;
	lds R24,_input
	ori R24,2
	sts _input,R24
	.dbline 2130
; 				  input &= ~0x54;
	andi R24,171
	sts _input,R24
	.dbline 2131
; 				  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 2132
; 			   	  preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 2133
; 				  preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 2134
; 			   	  }
L708:
L706:
L704:
L702:
	.dbline 2135
; 		    }
L699:
	.dbline 2140
; 		 
; 		 // SOURCE CHANGES
; 		 
; 		 //if ((data1 & 0x02) != 0){ 	// input 4
; 		 if ((data1 & 0x01) != 0){
	sbrs R10,0
	rjmp L709
X577:
	.dbline 2140
	.dbline 2142
; 		 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 2143
; 		 	screen_display = INFORMATION_SCREEN;	 // display the source screen
	sts _screen_display,R2
	.dbline 2149
; 		 	
; 			//preset = 0;
; 		    //input &= ~0x56;
; 			//preset_tally = 0;  				 // clear presets
; 			
; 			input |= 0x02;	 // turn on input 1
	lds R24,_input
	ori R24,2
	sts _input,R24
	.dbline 2150
; 			input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 2151
; 			preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 2152
; 			preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 2153
; 			preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 2155
; 			 	  
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2157
; 		 
; 		 	communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 2160
; 		 
; 			//if ((input & 0x40) == 0){
; 			if ((input & 0x80) == 0){
	lds R2,_input
	sbrc R2,7
	rjmp L711
X578:
	.dbline 2160
	.dbline 2163
; 			   //input |=  0x40;	 // turn on input 4
; 			   //input &= ~0x16;   // turn off input 1-3
; 			   input |= 0x80;
	mov R24,R2
	ori R24,128
	sts _input,R24
	.dbline 2164
; 			   input &= ~0x29;
	andi R24,214
	sts _input,R24
	.dbline 2165
; 			   input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 2166
; 			   s_input_number = NO4;
	sts _s_input_number,R24
	.dbline 2167
; 			   }
L711:
	.dbline 2168
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 2169
; 		 }
L709:
	.dbline 2171
; 		 //if ((data1 & 0x08) != 0){ 	// input 3
; 		 if ((data1 & 0x04) != 0){
	sbrs R10,2
	rjmp L713
X579:
	.dbline 2171
	.dbline 2173
; 		 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 2174
; 		 	screen_display = INFORMATION_SCREEN;	 // display the source screen
	sts _screen_display,R2
	.dbline 2179
; 		 	//preset = 0;
; 		    //input &= ~0x56;
; 			//preset_tally = 0;  				 // clear presets
; 			
; 			input |= 0x02;	 // turn on input 1
	lds R24,_input
	ori R24,2
	sts _input,R24
	.dbline 2180
; 			input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 2181
; 			preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 2182
; 			preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 2183
; 			preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 2185
; 			   	  
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2187
; 		 
; 		 	communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 2190
; 		 
; 			//if ((input & 0x10) == 0){
; 			if ((input & 0x20) == 0){
	lds R2,_input
	sbrc R2,5
	rjmp L715
X580:
	.dbline 2190
	.dbline 2193
; 			   //input |= 0x10;	 // turn on input 3
; 			   //input &= ~0x46;	 // turn off input 1,2 and 4
; 			   input |= 0x20;
	mov R24,R2
	ori R24,32
	sts _input,R24
	.dbline 2194
; 			   input &= ~0x89;
	andi R24,118
	sts _input,R24
	.dbline 2195
; 			   input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	.dbline 2196
; 			   s_input_number = NO3;
	sts _s_input_number,R24
	.dbline 2197
; 			   }
L715:
	.dbline 2198
; 		  PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 2199
; 		 }
L713:
	.dbline 2201
;  		 //if ((data1 & 0x20) != 0){ 	// input 2
; 		 if ((data1 & 0x10) != 0){
	sbrs R10,4
	rjmp L717
X581:
	.dbline 2201
	.dbline 2203
; 		 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 2204
; 		 	screen_display = INFORMATION_SCREEN;	 // display the source screen
	sts _screen_display,R2
	.dbline 2209
; 		 	//preset = 0;
; 		    //input &= ~0x56;
; 			//preset_tally = 0;  				 // clear presets
; 			
; 			input |= 0x02;	 // turn on input 1
	lds R24,_input
	ori R24,2
	sts _input,R24
	.dbline 2210
; 			input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 2211
; 			preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 2212
; 			preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 2213
; 			preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 2215
; 			   	  
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2217
; 		    
; 			communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 2220
; 		 
; 			//if ((input & 0x04) == 0){
; 			if ((input & 0x08) == 0){
	lds R2,_input
	sbrc R2,3
	rjmp L719
X582:
	.dbline 2220
	.dbline 2223
; 			   //input |= 0x04;	 // turn on input 2
; 			   //input &= ~0x52;	 // turn off input 1,3 and 4
; 			   input |= 0x08;
	mov R24,R2
	ori R24,8
	sts _input,R24
	.dbline 2224
; 			   input &= ~0xA1;
	andi R24,94
	sts _input,R24
	.dbline 2225
; 			   input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	.dbline 2226
; 			   s_input_number = NO2;
	sts _s_input_number,R24
	.dbline 2227
; 			   }
L719:
	.dbline 2228
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 2229
; 		 }
L717:
	.dbline 2231
;  		 //if ((data1 & 0x40) != 0){ 	// input 1
; 		 if ((data1 & 0x80) != 0){
	sbrs R10,7
	rjmp L721
X583:
	.dbline 2231
	.dbline 2233
; 		 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		    screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 2234
; 		 	screen_display = INFORMATION_SCREEN;	 // display the source screen
	sts _screen_display,R2
	.dbline 2240
; 		 	//preset = 0;
; 		    //input &= ~0x56;
; 			//preset_tally = 0;  				 // clear presets
; 			
; 			
; 			input |= 0x02;
	lds R24,_input
	ori R24,2
	sts _input,R24
	.dbline 2241
; 			input &= ~0x54;
	andi R24,171
	sts _input,R24
	.dbline 2242
; 			preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 2243
; 			preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 2244
; 			preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 2246
; 			   	  
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2248
; 		 
; 		    communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 2251
; 		 
; 			//if ((input & 0x02) == 0){
; 			if ((input & 0x01) == 0){
	lds R2,_input
	sbrc R2,0
	rjmp L723
X584:
	.dbline 2251
	.dbline 2254
; 			   //input |= 0x02;	 // turn on input 1
; 			   //input &= ~ 0x54;	 // turn off input 2-4
; 			   input |= 0x01;
	mov R24,R2
	ori R24,1
	sts _input,R24
	.dbline 2255
; 			   input &= ~0xA8;
	andi R24,87
	sts _input,R24
	.dbline 2256
; 			   input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	.dbline 2257
; 			   s_input_number = NO1;
	sts _s_input_number,R24
	.dbline 2258
; 			   }
L723:
	.dbline 2259
; 		   PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 2260
; 		   }
L721:
	.dbline 2262
; 		   
; 		 SAVE_INPUT_SOURCE_INFORMATION();
	xcall _SAVE_INPUT_SOURCE_INFORMATION
	.dbline 2263
; 	  	 PROCESS_AUDIO_SOURCE(source);
	lds R16,_source
	xcall _PROCESS_AUDIO_SOURCE
	.dbline 2265
; 		 
; 		 break;
	xjmp L633
L725:
	.dbline 2268
; 	
; 	case LEFT_MIX_SCREEN:
; 		 refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2270
; 		 
; 		 communication_mode = LEFT_MIX_SCREEN;
	ldi R24,11
	sts _communication_mode,R24
	.dbline 2272
; 		 
; 		 if (preset_index == PRESETA){
	lds R2,_preset_index
	tst R2
	brne L726
X585:
	.dbline 2272
	.dbline 2273
; 			STORE_MIX_CHANNELS_VALUESA_L(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESA_L
	.dbline 2274
; 			REFRESH_MIX_OUTPUT_LEDSA_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSA_L
	.dbline 2275
; 			command1 = mix_channelsA_Ldata;
	lds R2,_mix_channelsA_Ldata
	sts _command1,R2
	.dbline 2276
; 			}
L726:
	.dbline 2278
; 		 
; 		 if (preset_index == PRESETB){
	lds R24,_preset_index
	cpi R24,1
	brne L728
X586:
	.dbline 2278
	.dbline 2279
; 		 	STORE_MIX_CHANNELS_VALUESB_L(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESB_L
	.dbline 2280
; 			REFRESH_MIX_OUTPUT_LEDSB_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSB_L
	.dbline 2281
; 			command1 = mix_channelsB_Ldata;
	lds R2,_mix_channelsB_Ldata
	sts _command1,R2
	.dbline 2282
; 			}
L728:
	.dbline 2284
; 		 
; 		 if (preset_index == PRESETC){
	lds R24,_preset_index
	cpi R24,2
	brne L730
X587:
	.dbline 2284
	.dbline 2285
; 		 	STORE_MIX_CHANNELS_VALUESC_L(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESC_L
	.dbline 2286
; 			REFRESH_MIX_OUTPUT_LEDSC_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSC_L
	.dbline 2287
; 			command1 = mix_channelsC_Ldata;
	lds R2,_mix_channelsC_Ldata
	sts _command1,R2
	.dbline 2288
; 			}
L730:
	.dbline 2290
; 		 
; 		 if (preset_index == PRESETD){
	lds R24,_preset_index
	cpi R24,3
	brne L732
X588:
	.dbline 2290
	.dbline 2291
; 		 	STORE_MIX_CHANNELS_VALUESD_L(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESD_L
	.dbline 2292
; 			REFRESH_MIX_OUTPUT_LEDSD_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSD_L
	.dbline 2293
; 			command1 = mix_channelsD_Ldata;
	lds R2,_mix_channelsD_Ldata
	sts _command1,R2
	.dbline 2294
; 			}
L732:
	.dbline 2296
; 			
; 		 user_change = YES;		   // do not show the MIX SETUP window
	ldi R24,1
	sts _user_change,R24
	.dbline 2298
; 		 		  
; 		 break;
	xjmp L633
L739:
	.dbline 2321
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
	.dbline 2323
; 		 
; 		 communication_mode = RIGHT_MIX_SCREEN;
	ldi R24,12
	sts _communication_mode,R24
	.dbline 2325
; 		 
; 		 if (preset_index == PRESETA){
	lds R2,_preset_index
	tst R2
	brne L740
X589:
	.dbline 2325
	.dbline 2326
; 			STORE_MIX_CHANNELS_VALUESA_R(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESA_R
	.dbline 2327
; 			REFRESH_MIX_OUTPUT_LEDSA_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSA_R
	.dbline 2328
; 			command2 = mix_channelsA_Rdata;
	lds R2,_mix_channelsA_Rdata
	sts _command2,R2
	.dbline 2329
; 			}
L740:
	.dbline 2330
; 		 if (preset_index == PRESETB){
	lds R24,_preset_index
	cpi R24,1
	brne L742
X590:
	.dbline 2330
	.dbline 2331
; 		    STORE_MIX_CHANNELS_VALUESB_R(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESB_R
	.dbline 2332
; 			REFRESH_MIX_OUTPUT_LEDSB_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSB_R
	.dbline 2333
; 			command2 = mix_channelsB_Rdata;
	lds R2,_mix_channelsB_Rdata
	sts _command2,R2
	.dbline 2334
; 			}
L742:
	.dbline 2335
; 		 if (preset_index == PRESETC){
	lds R24,_preset_index
	cpi R24,2
	brne L744
X591:
	.dbline 2335
	.dbline 2336
; 		 	STORE_MIX_CHANNELS_VALUESC_R(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESC_R
	.dbline 2337
; 			REFRESH_MIX_OUTPUT_LEDSC_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSC_R
	.dbline 2338
; 			command2 = mix_channelsC_Rdata;
	lds R2,_mix_channelsC_Rdata
	sts _command2,R2
	.dbline 2339
; 			}
L744:
	.dbline 2340
; 		 if (preset_index == PRESETD){
	lds R24,_preset_index
	cpi R24,3
	brne L746
X592:
	.dbline 2340
	.dbline 2341
; 		 	STORE_MIX_CHANNELS_VALUESD_R(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESD_R
	.dbline 2342
; 			REFRESH_MIX_OUTPUT_LEDSD_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSD_R
	.dbline 2343
; 			command2 = mix_channelsD_Rdata;
	lds R2,_mix_channelsD_Rdata
	sts _command2,R2
	.dbline 2344
; 			}
L746:
	.dbline 2346
; 			
; 		 user_change = YES;		   // do not show the MIX SETUP window
	ldi R24,1
	sts _user_change,R24
	.dbline 2348
; 		 		  
; 		 break;
	xjmp L633
L632:
	.dbline 2352
; 		 
; 	default:			// different source inputs
;  		 //refresh = YES;	   //you must update the screen to acknowledge the change
; 		 PROCESS_AUDIO_SOURCE(source);
	lds R16,_source
	xcall _PROCESS_AUDIO_SOURCE
	.dbline 2353
; 		 activity_counter = 0;		//reset the counter for supplementary screens
	clr R2
	clr R3
	sts _activity_counter+1,R3
	sts _activity_counter,R2
	.dbline 2355
; 
; 		 communication_monitor_counter = 0;
	sts _communication_monitor_counter+1,R3
	sts _communication_monitor_counter,R2
	.dbline 2358
; 		 		   
; 		 //if (mode6_setup != SET1){
; 		if ((data1 & 0x02) != 0){ 	// input 4
	sbrs R10,1
	rjmp L748
X593:
	.dbline 2358
	.dbline 2367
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
	.dbline 2368
; 		 	screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2370
;  	   	 	   
; 			communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 2372
; 		    
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2375
; 			
; 		    
; 			if ((input & 0x40) == 0){
	lds R2,_input
	sbrc R2,6
	rjmp L750
X594:
	.dbline 2375
	.dbline 2376
; 			   input |=  0x40;	 // turn on input 4
	mov R24,R2
	ori R24,64
	sts _input,R24
	.dbline 2377
; 			   input &= ~0x16;   // turn off input 1-3
	andi R24,233
	sts _input,R24
	.dbline 2380
; 			   //input_number = NO4;
; 			   //s_input_number = NO4;
; 			   preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 2381
; 			   preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 2382
; 			   preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 2383
; 			   }
L750:
	.dbline 2385
; 		   //PROCESS_PRESET_SOURCES();
; 		   }
L748:
	.dbline 2388
; 		 
; 			
; 			if ((data1 & 0x01) != 0){	 // preset D
	sbrs R10,0
	rjmp L752
X595:
	.dbline 2388
	.dbline 2396
; 		 	   //screen = PRESET_SCREEN;	 //next time in go to preset select screen
; 		 	   //screen_display = PRESET_SCREEN;	 // display the preset screen
;  	   	 	   
; 			   //communication_mode = PRESET_SCREEN;
; 		 
; 			   //refresh = YES;	   //you must update the screen to acknowledge the change
; 			   
; 			   activity_counter = NO_ACTIVITY_THRESHOLD - 1;
	ldi R24,4999
	ldi R25,19
	sts _activity_counter+1,R25
	sts _activity_counter,R24
	.dbline 2401
; 		 	   //preset = 0;
; 		 	   //input &= ~0x56;
; 			   //preset_tally = 0;  				 // clear presets
; 			   
; 			   input |= 0x02;	 // turn on input 1
	lds R24,_input
	ori R24,2
	sts _input,R24
	.dbline 2402
; 			   input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 2403
; 			   preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 2404
; 			   preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 2405
; 			   preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 2407
; 			   
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2409
; 		 	
; 			   communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 2412
; 		    
; 			
; 		 	   if ((input & 0x80) == 0){
	lds R2,_input
	sbrc R2,7
	rjmp L754
X596:
	.dbline 2412
	.dbline 2413
; 			   	  input |=  0x80;	  	 // turn on preset D
	mov R24,R2
	ori R24,128
	sts _input,R24
	.dbline 2414
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 2418
; 			   	  //preset = chD;
; 			   	  //preset_tally = input & MODE6_PRESET_MASK;
; 				  //preset_selector = LEFT;
; 				  input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 2419
; 			   	  s_input_number = NO4;
	sts _s_input_number,R24
	.dbline 2420
; 			   	  }
L754:
	.dbline 2422
; 		 	   
; 			   PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 2424
; 		   
; 			}
L752:
	.dbline 2426
; 			
; 		if ((data1 & 0x08) != 0){ 	// input 3
	sbrs R10,3
	rjmp L756
X597:
	.dbline 2426
	.dbline 2436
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
	.dbline 2437
; 		 	screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2439
;  	   	 	   
; 			communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 2441
; 		 			   
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2443
; 			
; 		 	if ((input & 0x10) == 0){
	lds R2,_input
	sbrc R2,4
	rjmp L758
X598:
	.dbline 2443
	.dbline 2444
; 			   input |= 0x10;	 // turn on input 3
	mov R24,R2
	ori R24,16
	sts _input,R24
	.dbline 2445
; 			   input &= ~0x46;	 // turn off input 1,2 and 4
	andi R24,185
	sts _input,R24
	.dbline 2448
; 			   //input_number = NO3;
; 			   //s_input_number = NO3;
; 			   preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 2449
; 			   preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 2450
; 			   preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 2451
; 			   }
L758:
	.dbline 2453
; 		  //PROCESS_PRESET_SOURCES();
; 		  }
L756:
	.dbline 2455
;  		 
; 		 	if ((data1 & 0x04) != 0){ 	// preset C
	sbrs R10,2
	rjmp L760
X599:
	.dbline 2455
	.dbline 2462
;  	   	 	   //screen = PRESET_SCREEN;	   //next time in go to preset select screen
; 		 	   //screen_display = PRESET_SCREEN;	 // display the preset screen
;  	   	 	   
; 			   //communication_mode = PRESET_SCREEN;
; 		 			   
; 			   //refresh = YES;	   //you must update the screen to acknowledge the change
; 			   activity_counter = NO_ACTIVITY_THRESHOLD - 1;
	ldi R24,4999
	ldi R25,19
	sts _activity_counter+1,R25
	sts _activity_counter,R24
	.dbline 2464
; 		 	
; 			   communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 2470
; 						
; 			   //preset = 0;
; 		 	   //input &= ~0x56;
; 			   //preset_tally = 0;  				 // clear presets
; 			   
; 			   input |= 0x02;	 // turn on input 1
	lds R24,_input
	ori R24,2
	sts _input,R24
	.dbline 2471
; 			   input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 2472
; 			   preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 2473
; 			   preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 2474
; 			   preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 2476
; 			   
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2478
; 		 	   
; 		 	   if ((input & 0x20) == 0){
	lds R2,_input
	sbrc R2,5
	rjmp L762
X600:
	.dbline 2478
	.dbline 2479
; 			   	  input |=  0x20;	  	 // turn on preset C
	mov R24,R2
	ori R24,32
	sts _input,R24
	.dbline 2480
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 2484
; 			   	  //preset = chC;
; 			   	  //preset_tally = input & MODE6_PRESET_MASK;
; 				  //preset_selector = LEFT;
; 				  input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	.dbline 2485
; 			   	  s_input_number = NO3;
	sts _s_input_number,R24
	.dbline 2486
; 			   	  }
L762:
	.dbline 2487
; 			   PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 2489
; 		  
; 		 	}
L760:
	.dbline 2491
; 			
; 		if ((data1 & 0x20) != 0){ 	// input 2
	sbrs R10,5
	rjmp L764
X601:
	.dbline 2491
	.dbline 2501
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
	.dbline 2502
; 		 	screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2504
;  	   	 	   
; 			communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 2506
; 		 
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2508
; 			
; 		 	if ((input & 0x04) == 0){
	lds R2,_input
	sbrc R2,2
	rjmp L766
X602:
	.dbline 2508
	.dbline 2509
; 			   input |= 0x04;	 // turn on input 2
	mov R24,R2
	ori R24,4
	sts _input,R24
	.dbline 2510
; 			   input &= ~0x52;	 // turn off input 1,3 and 4
	andi R24,173
	sts _input,R24
	.dbline 2513
; 			   //input_number = NO2;
; 			   //s_input_number = NO2;
; 			   preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 2514
; 			   preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 2515
; 			   preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 2516
; 			   }
L766:
	.dbline 2518
; 		   //PROCESS_PRESET_SOURCES();
; 		   }
L764:
	.dbline 2520
;  		 
; 		 	if ((data1 & 0x10) != 0){ 	// preset B
	sbrs R10,4
	rjmp L768
X603:
	.dbline 2520
	.dbline 2527
;  	   	 	   //screen = PRESET_SCREEN;	   //next time in go to preset select screen
; 		 	   //screen_display = PRESET_SCREEN;	 // display the preset screen
;  	   	 	   
; 			   //communication_mode = PRESET_SCREEN;
; 		 
; 			   //refresh = YES;	   //you must update the screen to acknowledge the change
; 			   activity_counter = NO_ACTIVITY_THRESHOLD - 1;
	ldi R24,4999
	ldi R25,19
	sts _activity_counter+1,R25
	sts _activity_counter,R24
	.dbline 2529
; 		 	
; 			   communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 2535
; 			
; 			   //preset = 0;
; 		 	   //input &= ~0x56;
; 			   //preset_tally = 0;  				 // clear presets
; 			   
; 			   input |= 0x02;	 // turn on input 1
	lds R24,_input
	ori R24,2
	sts _input,R24
	.dbline 2536
; 			   input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 2537
; 			   preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 2538
; 			   preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 2539
; 			   preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 2542
; 			   
; 			   
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2544
; 		 	   
; 		 	   if ((input & 0x08) == 0){
	lds R2,_input
	sbrc R2,3
	rjmp L770
X604:
	.dbline 2544
	.dbline 2545
; 			   	  input |=  0x08;	  	 // turn on preset B
	mov R24,R2
	ori R24,8
	sts _input,R24
	.dbline 2546
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 2550
; 			   	  //preset = chB;
; 			   	  //preset_tally = input & MODE6_PRESET_MASK;
; 				  //preset_selector = LEFT;
; 			   	  input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	.dbline 2551
; 			   	  s_input_number = NO2;
	sts _s_input_number,R24
	.dbline 2552
; 			      }
L770:
	.dbline 2554
; 			
; 			   PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 2555
; 		     }
L768:
	.dbline 2557
; 		 	
; 		if ((data1 & 0x40) != 0){ 	// input 1
	sbrs R10,6
	rjmp L772
X605:
	.dbline 2557
	.dbline 2567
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
	.dbline 2568
; 		 	screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2570
;  	   	 	   
; 			communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 2572
; 		 
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2574
; 			   
; 		    if ((input & 0x02) == 0){
	lds R2,_input
	sbrc R2,1
	rjmp L774
X606:
	.dbline 2574
	.dbline 2575
; 			   input |= 0x02;	 // turn on input 1
	mov R24,R2
	ori R24,2
	sts _input,R24
	.dbline 2576
; 			   input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 2579
; 			   //input_number = NO1;
; 			   //s_input_number = NO1;
; 			   preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 2580
; 			   preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 2581
; 			   preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 2582
; 			   }
L774:
	.dbline 2584
; 		   //PROCESS_PRESET_SOURCES();
; 		   }
L772:
	.dbline 2586
; 	  
; 			if ((data1 & 0x80) != 0){ 	// preset A
	sbrs R10,7
	rjmp L776
X607:
	.dbline 2586
	.dbline 2593
;  	   	 	   //screen = PRESET_SCREEN;	   //next time in go to preset select screen
; 		 	   //screen_display = PRESET_SCREEN;	 // display the preset screen
;  	   	 	   
; 			   //communication_mode = PRESET_SCREEN;
; 		 
; 			   //refresh = YES;	   //you must update the screen to acknowledge the change
; 			   activity_counter = NO_ACTIVITY_THRESHOLD - 1;
	ldi R24,4999
	ldi R25,19
	sts _activity_counter+1,R25
	sts _activity_counter,R24
	.dbline 2595
; 		 	
; 			   communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 2601
; 			
; 			   //preset = 0;
; 		 	   //input &= ~0x56;
; 			   //preset_tally = 0;  				 // clear presets
; 			   
; 			   input |= 0x02;	 // turn on input 1
	lds R24,_input
	ori R24,2
	sts _input,R24
	.dbline 2602
; 			   input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 2603
; 			   preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 2604
; 			   preset_tally = input & MODE6_PRESET_MASK;
	lds R24,_input
	andi R24,86
	sts _preset_tally,R24
	.dbline 2605
; 			   preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 2607
; 			   
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2609
; 		       
; 		 	   if ((input & 0x01) == 0){
	lds R2,_input
	sbrc R2,0
	rjmp L778
X608:
	.dbline 2609
	.dbline 2610
; 			   	  input |=  0x01;	  	 // turn on preset A
	mov R24,R2
	ori R24,1
	sts _input,R24
	.dbline 2611
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 2615
; 			   	  //preset = chA;
; 			   	  //preset_tally = input & MODE6_PRESET_MASK;
; 				  //preset_selector = LEFT;
; 				  input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	.dbline 2616
; 			   	  s_input_number = NO1;
	sts _s_input_number,R24
	.dbline 2617
; 			   	  }
L778:
	.dbline 2618
; 			   PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 2619
; 		    }
L776:
	.dbline 2622
;  		  //}
; 		  
; 	  SAVE_INPUT_SOURCE_INFORMATION();
	xcall _SAVE_INPUT_SOURCE_INFORMATION
	.dbline 2623
; 	  PROCESS_AUDIO_SOURCE(source);
	lds R16,_source
	xcall _PROCESS_AUDIO_SOURCE
	.dbline 2624
; 	  }
L633:
	.dbline 2626
;  	 //PORTA = OUTPUT_LEDS(input, 0xFF);
; 	 SHIFT_OUT_LEDS();
	xcall _SHIFT_OUT_LEDS
	.dbline 2627
; 	 input_refresh = NO;
	clr R2
	sts _input_refresh,R2
	.dbline 2628
;  	 }
L630:
	.dbline -2
L629:
	.dbline 0 ; func end
	xjmp pop_xgset300C
	.dbsym r data1 10 c
	.dbend
	.dbfunc e MODE6_PRESET_SOURCES _MODE6_PRESET_SOURCES fV
	.even
_MODE6_PRESET_SOURCES::
	.dbline -1
	.dbline 2634
;   // }
;   //}
; }
; /*************************************************************/
; void MODE6_PRESET_SOURCES(void)
; {
	.dbline 2635
;  	if (input_number == NO1){
	lds R24,_input_number
	cpi R24,49
	brne L783
X618:
	.dbline 2635
	.dbline 2639
; 	   //*(presets + Preset_Offset - 7) = chI;
; 	   //*(presets + Preset_Offset - 6) = chn;
; 	   //*(presets + Preset_Offset - 5) = NO1;
; 	   *(presets + Preset_Offset - 7) = SPACE;
	ldi R24,32
	sts _presets+7-7,R24
	.dbline 2640
; 	   *(presets + Preset_Offset - 6) = chA;
	ldi R24,65
	sts _presets+7-6,R24
	.dbline 2641
; 	   *(presets + Preset_Offset - 5) = SPACE;
	ldi R24,32
	sts _presets+7-5,R24
	.dbline 2642
; 	   }
	xjmp L784
L783:
	.dbline 2643
;  	else if (input_number == NO2){
	lds R24,_input_number
	cpi R24,50
	brne L791
X619:
	.dbline 2643
	.dbline 2647
; 	   //*(presets + Preset_Offset - 7) = chI;
; 	   //*(presets + Preset_Offset - 6) = chn;
; 	   //*(presets + Preset_Offset - 5) = NO2;
; 	   *(presets + Preset_Offset - 7) = SPACE;
	ldi R24,32
	sts _presets+7-7,R24
	.dbline 2648
; 	   *(presets + Preset_Offset - 6) = chB;
	ldi R24,66
	sts _presets+7-6,R24
	.dbline 2649
; 	   *(presets + Preset_Offset - 5) = SPACE;
	ldi R24,32
	sts _presets+7-5,R24
	.dbline 2650
; 	   }
	xjmp L792
L791:
	.dbline 2651
;     else if (input_number == NO3){
	lds R24,_input_number
	cpi R24,51
	brne L799
X620:
	.dbline 2651
	.dbline 2655
; 	   //*(presets + Preset_Offset - 7) = chI;
; 	   //*(presets + Preset_Offset - 6) = chn;
; 	   //*(presets + Preset_Offset - 5) = NO3;
; 	   *(presets + Preset_Offset - 7) = SPACE;
	ldi R24,32
	sts _presets+7-7,R24
	.dbline 2656
; 	   *(presets + Preset_Offset - 6) = chC;
	ldi R24,67
	sts _presets+7-6,R24
	.dbline 2657
; 	   *(presets + Preset_Offset - 5) = SPACE;
	ldi R24,32
	sts _presets+7-5,R24
	.dbline 2658
; 	   }
	xjmp L800
L799:
	.dbline 2659
;     else if (input_number == NO4){
	lds R24,_input_number
	cpi R24,52
	brne L807
X621:
	.dbline 2659
	.dbline 2663
; 	   //*(presets + Preset_Offset - 7) = chI;
; 	   //*(presets + Preset_Offset - 6) = chn;
; 	   //*(presets + Preset_Offset - 5) = NO4;
; 	   *(presets + Preset_Offset - 7) = SPACE;
	ldi R24,32
	sts _presets+7-7,R24
	.dbline 2664
; 	   *(presets + Preset_Offset - 6) = chD;
	ldi R24,68
	sts _presets+7-6,R24
	.dbline 2665
; 	   *(presets + Preset_Offset - 5) = SPACE;
	ldi R24,32
	sts _presets+7-5,R24
	.dbline 2666
; 	   }
L807:
L800:
L792:
L784:
	.dbline 2668
; 	   
;     if ((input & MODE6_PRESET_MASK) == 0){
	lds R24,_input
	andi R24,86
	brne L815
X622:
	.dbline 2668
	.dbline 2669
;  	   *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 2670
; 	   *(presets + Preset_Offset - 3) = chL;
	ldi R24,76
	sts _presets+7-3,R24
	.dbline 2671
; 	   *(presets + Preset_Offset - 2) = cho;
	ldi R24,111
	sts _presets+7-2,R24
	.dbline 2672
; 	   *(presets + Preset_Offset - 1) = chR;
	ldi R24,82
	sts _presets+7-1,R24
	.dbline 2673
; 	   *(presets + Preset_Offset - 0) = cho;
	ldi R24,111
	sts _presets+7,R24
	.dbline 2747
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
	xjmp L816
L815:
	.dbline 2748
;     else if (preset == chA){
	lds R24,_preset
	cpi R24,65
	breq X643
	xjmp L826
X643:
X623:
	.dbline 2748
	.dbline 2776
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
	brne L828
X624:
	.dbline 2776
	.dbline 2777
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 2778
; 	   	  *(presets + Preset_Offset - 3) = chC;
	ldi R24,67
	sts _presets+7-3,R24
	.dbline 2779
; 	   	  *(presets + Preset_Offset - 2) = chh;
	ldi R24,104
	sts _presets+7-2,R24
	.dbline 2780
; 	   	  *(presets + Preset_Offset - 1) = NO1;
	ldi R24,49
	sts _presets+7-1,R24
	.dbline 2781
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 2786
; 	   
; //		  *(line2 + Audio_Offset + 5) = chC;
; //	   	  *(line2 + Audio_Offset + 6) = chh;
; //	   	  *(line2 + Audio_Offset + 7) = NO1;
; 	   	  }
	xjmp L827
L828:
	.dbline 2788
; 	   
; 	   else if (preset_selector == RIGHT){
	lds R24,_preset_selector
	cpi R24,1
	brne L839
X625:
	.dbline 2788
	.dbline 2789
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 2790
; 	   	  *(presets + Preset_Offset - 3) = chC;
	ldi R24,67
	sts _presets+7-3,R24
	.dbline 2791
; 	   	  *(presets + Preset_Offset - 2) = chh;
	ldi R24,104
	sts _presets+7-2,R24
	.dbline 2792
; 	   	  *(presets + Preset_Offset - 1) = NO2;
	ldi R24,50
	sts _presets+7-1,R24
	.dbline 2793
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 2798
; 	   	  
; //		  *(line2 + Audio_Offset + 5) = chC;
; //	   	  *(line2 + Audio_Offset + 6) = chh;
; //	   	  *(line2 + Audio_Offset + 7) = NO2;
; 	   	  }
	xjmp L827
L839:
	.dbline 2799
; 	   else if (preset_selector == LEFT_AND_RIGHT){
	lds R24,_preset_selector
	cpi R24,2
	brne L850
X626:
	.dbline 2799
	.dbline 2800
; 	      *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 2801
; 	   	  *(presets + Preset_Offset - 3) = NO1;
	ldi R24,49
	sts _presets+7-3,R24
	.dbline 2802
; 	   	  *(presets + Preset_Offset - 2) = F_SLASH;
	ldi R24,47
	sts _presets+7-2,R24
	.dbline 2803
; 	   	  *(presets + Preset_Offset - 1) = NO2;
	ldi R24,50
	sts _presets+7-1,R24
	.dbline 2804
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 2809
; 	   	  
; //		  *(line2 + Audio_Offset + 5) = NO1;
; //	   	  *(line2 + Audio_Offset + 6) = F_SLASH;
; //	   	  *(line2 + Audio_Offset + 7) = NO2;
; 	   	  }
	xjmp L827
L850:
	.dbline 2810
; 	   else if (preset_selector == LEFT_PLUS_RIGHT){
	lds R24,_preset_selector
	cpi R24,3
	breq X644
	xjmp L827
X644:
X627:
	.dbline 2810
	.dbline 2811
; 	      *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 2812
; 	   	  *(presets + Preset_Offset - 3) = NO1;
	ldi R24,49
	sts _presets+7-3,R24
	.dbline 2813
; 	   	  *(presets + Preset_Offset - 2) = PLUS;
	ldi R24,43
	sts _presets+7-2,R24
	.dbline 2814
; 	   	  *(presets + Preset_Offset - 1) = NO2;
	ldi R24,50
	sts _presets+7-1,R24
	.dbline 2815
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 2820
; 	   	  
; //		  *(line2 + Audio_Offset + 5) = NO1;
; //	   	  *(line2 + Audio_Offset + 6) = PLUS;
; //	   	  *(line2 + Audio_Offset + 7) = NO2;
; 	   	  }
	.dbline 2821
; 	   }
	xjmp L827
L826:
	.dbline 2822
;     else if (preset == chB){
	lds R24,_preset
	cpi R24,66
	breq X645
	xjmp L872
X645:
X628:
	.dbline 2822
	.dbline 2848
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
	brne L874
X629:
	.dbline 2848
	.dbline 2849
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 2850
; 	   	  *(presets + Preset_Offset - 3) = chC;
	ldi R24,67
	sts _presets+7-3,R24
	.dbline 2851
; 	   	  *(presets + Preset_Offset - 2) = chh;
	ldi R24,104
	sts _presets+7-2,R24
	.dbline 2852
; 	   	  *(presets + Preset_Offset - 1) = NO3;
	ldi R24,51
	sts _presets+7-1,R24
	.dbline 2853
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 2858
; 		  
; //		  *(line2 + Audio_Offset + 5) = chC;
; //	   	  *(line2 + Audio_Offset + 6) = chh;
; //	   	  *(line2 + Audio_Offset + 7) = NO3;
; 	   	  }
	xjmp L873
L874:
	.dbline 2859
; 	   else if (preset_selector == RIGHT){
	lds R24,_preset_selector
	cpi R24,1
	brne L885
X630:
	.dbline 2859
	.dbline 2860
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 2861
; 	   	  *(presets + Preset_Offset - 3) = chC;
	ldi R24,67
	sts _presets+7-3,R24
	.dbline 2862
; 	   	  *(presets + Preset_Offset - 2) = chh;
	ldi R24,104
	sts _presets+7-2,R24
	.dbline 2863
; 	   	  *(presets + Preset_Offset - 1) = NO4;
	ldi R24,52
	sts _presets+7-1,R24
	.dbline 2864
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 2869
; 		  
; //		  *(line2 + Audio_Offset + 5) = chC;
; //	   	  *(line2 + Audio_Offset + 6) = chh;
; //	   	  *(line2 + Audio_Offset + 7) = NO4;
; 	   	  }
	xjmp L873
L885:
	.dbline 2870
; 	   else if (preset_selector == LEFT_AND_RIGHT){
	lds R24,_preset_selector
	cpi R24,2
	brne L896
X631:
	.dbline 2870
	.dbline 2871
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 2872
; 	   	  *(presets + Preset_Offset - 3) = NO3;
	ldi R24,51
	sts _presets+7-3,R24
	.dbline 2873
; 	   	  *(presets + Preset_Offset - 2) = F_SLASH;
	ldi R24,47
	sts _presets+7-2,R24
	.dbline 2874
; 	   	  *(presets + Preset_Offset - 1) = NO4;
	ldi R24,52
	sts _presets+7-1,R24
	.dbline 2875
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 2880
; 		  
; //		  *(line2 + Audio_Offset + 5) = NO3;
; //	   	  *(line2 + Audio_Offset + 6) = F_SLASH;
; //	   	  *(line2 + Audio_Offset + 7) = NO4;
; 	   	  }
	xjmp L873
L896:
	.dbline 2881
; 	   else if (preset_selector == LEFT_PLUS_RIGHT){
	lds R24,_preset_selector
	cpi R24,3
	breq X646
	xjmp L873
X646:
X632:
	.dbline 2881
	.dbline 2882
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 2883
; 	   	  *(presets + Preset_Offset - 3) = NO3;
	ldi R24,51
	sts _presets+7-3,R24
	.dbline 2884
; 	   	  *(presets + Preset_Offset - 2) = PLUS;
	ldi R24,43
	sts _presets+7-2,R24
	.dbline 2885
; 	   	  *(presets + Preset_Offset - 1) = NO4;
	ldi R24,52
	sts _presets+7-1,R24
	.dbline 2886
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 2891
; 		  
; //		  *(line2 + Audio_Offset + 5) = NO3;
; //	   	  *(line2 + Audio_Offset + 6) = PLUS;
; //	   	  *(line2 + Audio_Offset + 7) = NO4;
; 	   	  }  
	.dbline 2892
; 	   }
	xjmp L873
L872:
	.dbline 2893
;     else if (preset == chC){
	lds R24,_preset
	cpi R24,67
	breq X647
	xjmp L918
X647:
X633:
	.dbline 2893
	.dbline 2919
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
	brne L920
X634:
	.dbline 2919
	.dbline 2920
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 2921
; 	   	  *(presets + Preset_Offset - 3) = chC;
	ldi R24,67
	sts _presets+7-3,R24
	.dbline 2922
; 	   	  *(presets + Preset_Offset - 2) = chh;
	ldi R24,104
	sts _presets+7-2,R24
	.dbline 2923
; 	   	  *(presets + Preset_Offset - 1) = NO5;
	ldi R24,53
	sts _presets+7-1,R24
	.dbline 2924
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 2929
; 	   	  
; //		  *(line2 + Audio_Offset + 5) = chC;
; //	   	  *(line2 + Audio_Offset + 6) = chh;
; //	   	  *(line2 + Audio_Offset + 7) = NO5;
; 	   	  }
	xjmp L919
L920:
	.dbline 2930
; 	   else if (preset_selector == RIGHT){
	lds R24,_preset_selector
	cpi R24,1
	brne L931
X635:
	.dbline 2930
	.dbline 2931
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 2932
; 	   	  *(presets + Preset_Offset - 3) = chC;
	ldi R24,67
	sts _presets+7-3,R24
	.dbline 2933
; 	   	  *(presets + Preset_Offset - 2) = chh;
	ldi R24,104
	sts _presets+7-2,R24
	.dbline 2934
; 	   	  *(presets + Preset_Offset - 1) = NO6;
	ldi R24,54
	sts _presets+7-1,R24
	.dbline 2935
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 2940
; 	   	  
; //		  *(line2 + Audio_Offset + 5) = chC;
; //	   	  *(line2 + Audio_Offset + 6) = chh;
; //	   	  *(line2 + Audio_Offset + 7) = NO6;
; 	   	  }
	xjmp L919
L931:
	.dbline 2941
; 	   else if (preset_selector == LEFT_AND_RIGHT){
	lds R24,_preset_selector
	cpi R24,2
	brne L942
X636:
	.dbline 2941
	.dbline 2942
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 2943
; 	   	  *(presets + Preset_Offset - 3) = NO5;
	ldi R24,53
	sts _presets+7-3,R24
	.dbline 2944
; 	   	  *(presets + Preset_Offset - 2) = F_SLASH;
	ldi R24,47
	sts _presets+7-2,R24
	.dbline 2945
; 	   	  *(presets + Preset_Offset - 1) = NO6;
	ldi R24,54
	sts _presets+7-1,R24
	.dbline 2946
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 2951
; 	   	  
; //		  *(line2 + Audio_Offset + 5) = NO5;
; //	   	  *(line2 + Audio_Offset + 6) = F_SLASH;
; //	   	  *(line2 + Audio_Offset + 7) = NO6;
; 	   	  }
	xjmp L919
L942:
	.dbline 2952
; 		else if (preset_selector == LEFT_PLUS_RIGHT){
	lds R24,_preset_selector
	cpi R24,3
	breq X648
	xjmp L919
X648:
X637:
	.dbline 2952
	.dbline 2953
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 2954
; 	   	  *(presets + Preset_Offset - 3) = NO5;
	ldi R24,53
	sts _presets+7-3,R24
	.dbline 2955
; 	   	  *(presets + Preset_Offset - 2) = PLUS;
	ldi R24,43
	sts _presets+7-2,R24
	.dbline 2956
; 	   	  *(presets + Preset_Offset - 1) = NO6;
	ldi R24,54
	sts _presets+7-1,R24
	.dbline 2957
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 2962
; 	   	  
; //		  *(line2 + Audio_Offset + 5) = NO5;
; //	   	  *(line2 + Audio_Offset + 6) = PLUS;
; //	   	  *(line2 + Audio_Offset + 7) = NO6;
; 	   	  }
	.dbline 2963
; 		}
	xjmp L919
L918:
	.dbline 2964
;     else if (preset == chD){
	lds R24,_preset
	cpi R24,68
	breq X649
	xjmp L964
X649:
X638:
	.dbline 2964
	.dbline 2990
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
	brne L966
X639:
	.dbline 2990
	.dbline 2991
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 2992
; 	   	  *(presets + Preset_Offset - 3) = chC;
	ldi R24,67
	sts _presets+7-3,R24
	.dbline 2993
; 	   	  *(presets + Preset_Offset - 2) = chh;
	ldi R24,104
	sts _presets+7-2,R24
	.dbline 2994
; 	   	  *(presets + Preset_Offset - 1) = NO7;
	ldi R24,55
	sts _presets+7-1,R24
	.dbline 2995
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 3000
; 	   	  
; //		  *(line2 + Audio_Offset + 5) = chC;
; //	   	  *(line2 + Audio_Offset + 6) = chh;
; // 		  *(line2 + Audio_Offset + 7) = NO7;
; 	   	  }
L966:
	.dbline 3001
; 	   if (preset_selector == RIGHT){
	lds R24,_preset_selector
	cpi R24,1
	brne L977
X640:
	.dbline 3001
	.dbline 3002
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 3003
; 	   	  *(presets + Preset_Offset - 3) = chC;
	ldi R24,67
	sts _presets+7-3,R24
	.dbline 3004
; 	   	  *(presets + Preset_Offset - 2) = chh;
	ldi R24,104
	sts _presets+7-2,R24
	.dbline 3005
; 	   	  *(presets + Preset_Offset - 1) = NO8;
	ldi R24,56
	sts _presets+7-1,R24
	.dbline 3006
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 3011
; 	   	  
; //		  *(line2 + Audio_Offset + 5) = chC;
; //	   	  *(line2 + Audio_Offset + 6) = chh;
; //   	  *(line2 + Audio_Offset + 7) = NO8;
; 	   	  }
L977:
	.dbline 3012
; 	   if (preset_selector == LEFT_AND_RIGHT){
	lds R24,_preset_selector
	cpi R24,2
	brne L988
X641:
	.dbline 3012
	.dbline 3013
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 3014
; 	   	  *(presets + Preset_Offset - 3) = NO7;
	ldi R24,55
	sts _presets+7-3,R24
	.dbline 3015
; 	   	  *(presets + Preset_Offset - 2) = F_SLASH;
	ldi R24,47
	sts _presets+7-2,R24
	.dbline 3016
; 	   	  *(presets + Preset_Offset - 1) = NO8;
	ldi R24,56
	sts _presets+7-1,R24
	.dbline 3017
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 3022
; 	   	  
; //		  *(line2 + Audio_Offset + 5) = NO7;
; //	   	  *(line2 + Audio_Offset + 6) = F_SLASH;
; //	   	  *(line2 + Audio_Offset + 7) = NO8;
; 	   	  }
L988:
	.dbline 3023
; 		if (preset_selector == LEFT_PLUS_RIGHT){
	lds R24,_preset_selector
	cpi R24,3
	brne L999
X642:
	.dbline 3023
	.dbline 3024
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 3025
; 	   	  *(presets + Preset_Offset - 3) = NO7;
	ldi R24,55
	sts _presets+7-3,R24
	.dbline 3026
; 	   	  *(presets + Preset_Offset - 2) = PLUS;
	ldi R24,43
	sts _presets+7-2,R24
	.dbline 3027
; 	   	  *(presets + Preset_Offset - 1) = NO8;
	ldi R24,56
	sts _presets+7-1,R24
	.dbline 3028
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 3033
; 	   	  
; //		  *(line2 + Audio_Offset + 5) = NO7;
; //	   	  *(line2 + Audio_Offset + 6) = PLUS;
; //	   	  *(line2 + Audio_Offset + 7) = NO8;
; 	   	  }
L999:
	.dbline 3034
; 	}
L964:
L919:
L873:
L827:
L816:
	.dbline -2
L782:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e MODE6_INPUT_SOURCES _MODE6_INPUT_SOURCES fV
	.even
_MODE6_INPUT_SOURCES::
	.dbline -1
	.dbline 3039
; }
; 
; /************************************************************/
; void MODE6_INPUT_SOURCES(void)
; {
	.dbline 3041
; // if (source == SET1_AES75){
;   if ((source == SET1_AES75) || (source == SET2_AES75) || (source == SET3_AES75)){
	lds R2,_source
	mov R24,R2
	cpi R24,11
	breq L1014
X650:
	cpi R24,18
	breq L1014
X651:
	cpi R24,25
	brne L1011
X652:
L1014:
	.dbline 3041
	.dbline 3042
;  	*(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 3043
; 	*(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 3044
; 	*(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 3045
;  	if (mode6_setup == SET1)
	lds R24,_mode6_setup
	cpi R24,1
	brne L1017
X653:
	.dbline 3046
; 	   *(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
L1017:
	.dbline 3047
; 	if (mode6_setup == SET2)
	lds R24,_mode6_setup
	cpi R24,2
	brne L1020
X654:
	.dbline 3048
; 	   *(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
L1020:
	.dbline 3049
; 	if (mode6_setup == SET3)
	lds R24,_mode6_setup
	cpi R24,3
	brne L1023
X655:
	.dbline 3050
; 	   *(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L1023:
	.dbline 3052
; 	
; 	*(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 3053
; 	*(line2 + Audio_Offset + 5) = NO7;
	ldi R24,55
	sts _line2+5,R24
	.dbline 3054
; 	*(line2 + Audio_Offset + 6) = NO5;
	ldi R24,53
	sts _line2+6,R24
	.dbline 3055
;  	*(line2 + Audio_Offset + 7) = OMEGA;
	ldi R24,18
	sts _line2+7,R24
	.dbline 3056
; 	}
	xjmp L1012
L1011:
	.dbline 3070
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
	breq L1033
X656:
	cpi R24,19
	breq L1033
X657:
	cpi R24,26
	brne L1030
X658:
L1033:
	.dbline 3070
	.dbline 3071
;  	*(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 3072
; 	*(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 3073
; 	*(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 3074
; 	if (mode6_setup == SET1)
	lds R24,_mode6_setup
	cpi R24,1
	brne L1036
X659:
	.dbline 3075
; 	   *(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
L1036:
	.dbline 3076
; 	if (mode6_setup == SET2)
	lds R24,_mode6_setup
	cpi R24,2
	brne L1039
X660:
	.dbline 3077
; 	   *(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
L1039:
	.dbline 3078
; 	if (mode6_setup == SET3)
	lds R24,_mode6_setup
	cpi R24,3
	brne L1042
X661:
	.dbline 3079
; 	   *(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L1042:
	.dbline 3081
; 	
; 	*(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 3082
; 	*(line2 + Audio_Offset + 5) = NO1;
	ldi R24,49
	sts _line2+5,R24
	.dbline 3083
; 	*(line2 + Audio_Offset + 6) = NO1;
	sts _line2+6,R24
	.dbline 3084
; 	*(line2 + Audio_Offset + 7) = NO0;
	ldi R24,48
	sts _line2+7,R24
	.dbline 3085
; 	}
	xjmp L1031
L1030:
	.dbline 3100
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
	breq L1052
X662:
	cpi R16,17
	breq L1052
X663:
	cpi R16,24
	brne L1049
X664:
L1052:
	.dbline 3100
	.dbline 3101
;  	*(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 3102
; 	*(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 3103
; 	*(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 3104
;  	if (mode6_setup == SET1)
	lds R24,_mode6_setup
	cpi R24,1
	brne L1055
X665:
	.dbline 3105
; 	   *(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
L1055:
	.dbline 3106
; 	if (mode6_setup == SET2)
	lds R24,_mode6_setup
	cpi R24,2
	brne L1058
X666:
	.dbline 3107
; 	   *(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
L1058:
	.dbline 3108
; 	if (mode6_setup == SET3)
	lds R24,_mode6_setup
	cpi R24,3
	brne L1061
X667:
	.dbline 3109
; 	   *(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L1061:
	.dbline 3111
; 	
; 	*(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 3112
; 	*(line2 + Audio_Offset + 5) = chA;
	ldi R24,65
	sts _line2+5,R24
	.dbline 3113
; 	*(line2 + Audio_Offset + 6) = chL;
	ldi R24,76
	sts _line2+6,R24
	.dbline 3114
;  	*(line2 + Audio_Offset + 7) = chG;
	ldi R24,71
	sts _line2+7,R24
	.dbline 3115
; 	}
	xjmp L1050
L1049:
	.dbline 3130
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
	breq L1071
X668:
	cpi R16,20
	breq L1071
X669:
	cpi R16,27
	breq X712
	xjmp L1068
X712:
X670:
L1071:
	.dbline 3130
	.dbline 3131
;  	if (HD_SD == SD){
	lds R24,_HD_SD
	cpi R24,1
	brne L1072
X671:
	.dbline 3131
	.dbline 3132
; 	   	  *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 3133
; 		  *(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 3134
; 	   	  *(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 3135
;  	   	  if (mode6_setup == SET1)
	lds R24,_mode6_setup
	cpi R24,1
	brne L1076
X672:
	.dbline 3136
; 	   	  	 *(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
L1076:
	.dbline 3137
; 		  if (mode6_setup == SET2)
	lds R24,_mode6_setup
	cpi R24,2
	brne L1079
X673:
	.dbline 3138
; 	   	  	 *(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
L1079:
	.dbline 3139
; 		  if (mode6_setup == SET3)
	lds R24,_mode6_setup
	cpi R24,3
	brne L1082
X674:
	.dbline 3140
; 	   	  	 *(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L1082:
	.dbline 3142
; 		  
; 		  *(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 3143
; 		  *(line2 + Audio_Offset + 5) = chS;
	ldi R24,83
	sts _line2+5,R24
	.dbline 3144
; 	   	  *(line2 + Audio_Offset + 6) = NO1;
	ldi R24,49
	sts _line2+6,R24
	.dbline 3145
;  	   	  *(line2 + Audio_Offset + 7) = NO2;
	ldi R24,50
	sts _line2+7,R24
	.dbline 3146
; 	   	  }
	xjmp L1069
L1072:
	.dbline 3147
; 	else if (HD_SD == HD){
	lds R2,_HD_SD
	tst R2
	breq X713
	xjmp L1069
X713:
X675:
	.dbline 3147
	.dbline 3148
; 	      *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 3149
; 		  *(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 3150
; 	   	  *(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 3151
;  	   	  if (mode6_setup == SET1)
	lds R24,_mode6_setup
	cpi R24,1
	brne L1093
X676:
	.dbline 3152
; 	   	  	 *(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
L1093:
	.dbline 3153
; 		  if (mode6_setup == SET2)
	lds R24,_mode6_setup
	cpi R24,2
	brne L1096
X677:
	.dbline 3154
; 	   	  	 *(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
L1096:
	.dbline 3155
; 		  if (mode6_setup == SET3)
	lds R24,_mode6_setup
	cpi R24,3
	brne L1099
X678:
	.dbline 3156
; 	   	  	 *(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L1099:
	.dbline 3158
; 	   	  
; 		  *(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 3159
; 		  *(line2 + Audio_Offset + 5) = chH;
	ldi R24,72
	sts _line2+5,R24
	.dbline 3160
; 	   	  *(line2 + Audio_Offset + 6) = NO1;
	ldi R24,49
	sts _line2+6,R24
	.dbline 3161
;  	   	  *(line2 + Audio_Offset + 7) = NO2;
	ldi R24,50
	sts _line2+7,R24
	.dbline 3162
; 	   	  }
	.dbline 3163
; 	}
	xjmp L1069
L1068:
	.dbline 3206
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
	breq L1109
X679:
	cpi R16,21
	breq L1109
X680:
	cpi R16,28
	breq X714
	xjmp L1106
X714:
X681:
L1109:
	.dbline 3206
	.dbline 3207
;  	if (HD_SD == SD){
	lds R24,_HD_SD
	cpi R24,1
	brne L1110
X682:
	.dbline 3207
	.dbline 3208
; 	   	  *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 3209
; 		  *(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 3210
; 	   	  *(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 3211
;  	   	  if (mode6_setup == SET1)
	lds R24,_mode6_setup
	cpi R24,1
	brne L1114
X683:
	.dbline 3212
; 	   	  	 *(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
L1114:
	.dbline 3213
; 		  if (mode6_setup == SET2)
	lds R24,_mode6_setup
	cpi R24,2
	brne L1117
X684:
	.dbline 3214
; 	   	  	 *(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
L1117:
	.dbline 3215
; 		  if (mode6_setup == SET3)
	lds R24,_mode6_setup
	cpi R24,3
	brne L1120
X685:
	.dbline 3216
; 	   	  	 *(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L1120:
	.dbline 3218
; 		  
; 		  *(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 3219
; 		  *(line2 + Audio_Offset + 5) = chS;
	ldi R24,83
	sts _line2+5,R24
	.dbline 3220
; 	   	  *(line2 + Audio_Offset + 6) = NO3;
	ldi R24,51
	sts _line2+6,R24
	.dbline 3221
;  	   	  *(line2 + Audio_Offset + 7) = NO4;
	ldi R24,52
	sts _line2+7,R24
	.dbline 3222
; 	   	  }
	xjmp L1107
L1110:
	.dbline 3223
; 	else if (HD_SD == HD){
	lds R2,_HD_SD
	tst R2
	breq X715
	xjmp L1107
X715:
X686:
	.dbline 3223
	.dbline 3224
; 	      *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 3225
; 		  *(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 3226
; 	   	  *(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 3227
;  	   	  if (mode6_setup == SET1)
	lds R24,_mode6_setup
	cpi R24,1
	brne L1131
X687:
	.dbline 3228
; 	   	  	 *(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
L1131:
	.dbline 3229
; 		  if (mode6_setup == SET2)
	lds R24,_mode6_setup
	cpi R24,2
	brne L1134
X688:
	.dbline 3230
; 	   	  	 *(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
L1134:
	.dbline 3231
; 		  if (mode6_setup == SET3)
	lds R24,_mode6_setup
	cpi R24,3
	brne L1137
X689:
	.dbline 3232
; 	   	  	 *(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L1137:
	.dbline 3234
; 		  
; 		  *(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 3235
; 		  *(line2 + Audio_Offset + 5) = chH;
	ldi R24,72
	sts _line2+5,R24
	.dbline 3236
; 	   	  *(line2 + Audio_Offset + 6) = NO3;
	ldi R24,51
	sts _line2+6,R24
	.dbline 3237
;  	   	  *(line2 + Audio_Offset + 7) = NO4;
	ldi R24,52
	sts _line2+7,R24
	.dbline 3238
; 	   	  }
	.dbline 3239
; 	}
	xjmp L1107
L1106:
	.dbline 3242
;  
; //Ali-Add Start
;  else if ((source == SET1_SDI56) || (source == SET2_SDI56) || (source == SET3_SDI56)){
	lds R16,_source
	cpi R16,15
	breq L1147
X690:
	cpi R16,22
	breq L1147
X691:
	cpi R16,29
	breq X716
	xjmp L1144
X716:
X692:
L1147:
	.dbline 3242
	.dbline 3243
;  	if (HD_SD == SD){
	lds R24,_HD_SD
	cpi R24,1
	brne L1148
X693:
	.dbline 3243
	.dbline 3244
; 	   	  *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 3245
; 		  *(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 3246
; 	   	  *(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 3247
;  	   	  if (mode6_setup == SET1)
	lds R24,_mode6_setup
	cpi R24,1
	brne L1152
X694:
	.dbline 3248
; 	   	  	 *(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
L1152:
	.dbline 3249
; 		  if (mode6_setup == SET2)
	lds R24,_mode6_setup
	cpi R24,2
	brne L1155
X695:
	.dbline 3250
; 	   	  	 *(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
L1155:
	.dbline 3251
; 		  if (mode6_setup == SET3)
	lds R24,_mode6_setup
	cpi R24,3
	brne L1158
X696:
	.dbline 3252
; 	   	  	 *(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L1158:
	.dbline 3254
; 		  
; 		  *(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 3255
; 		  *(line2 + Audio_Offset + 5) = chS;
	ldi R24,83
	sts _line2+5,R24
	.dbline 3256
; 	   	  *(line2 + Audio_Offset + 6) = NO5;
	ldi R24,53
	sts _line2+6,R24
	.dbline 3257
;  	   	  *(line2 + Audio_Offset + 7) = NO6;
	ldi R24,54
	sts _line2+7,R24
	.dbline 3258
; 	   	  }
	xjmp L1145
L1148:
	.dbline 3259
; 	else if (HD_SD == HD){
	lds R2,_HD_SD
	tst R2
	breq X717
	xjmp L1145
X717:
X697:
	.dbline 3259
	.dbline 3260
; 	      *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 3261
; 		  *(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 3262
; 	   	  *(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 3263
;  	   	  if (mode6_setup == SET1)
	lds R24,_mode6_setup
	cpi R24,1
	brne L1169
X698:
	.dbline 3264
; 	   	  	 *(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
L1169:
	.dbline 3265
; 		  if (mode6_setup == SET2)
	lds R24,_mode6_setup
	cpi R24,2
	brne L1172
X699:
	.dbline 3266
; 	   	  	 *(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
L1172:
	.dbline 3267
; 		  if (mode6_setup == SET3)
	lds R24,_mode6_setup
	cpi R24,3
	brne L1175
X700:
	.dbline 3268
; 	   	  	 *(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L1175:
	.dbline 3270
; 	   	  
; 		  *(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 3271
; 		  *(line2 + Audio_Offset + 5) = chH;
	ldi R24,72
	sts _line2+5,R24
	.dbline 3272
; 	   	  *(line2 + Audio_Offset + 6) = NO5;
	ldi R24,53
	sts _line2+6,R24
	.dbline 3273
;  	   	  *(line2 + Audio_Offset + 7) = NO6;
	ldi R24,54
	sts _line2+7,R24
	.dbline 3274
; 	   	  }
	.dbline 3275
; 	}
	xjmp L1145
L1144:
	.dbline 3276
;  else if ((source == SET1_SDI78) || (source == SET2_SDI78) || (source == SET3_SDI78)){
	lds R16,_source
	cpi R16,16
	breq L1185
X701:
	cpi R16,23
	breq L1185
X702:
	cpi R16,30
	breq X718
	xjmp L1182
X718:
X703:
L1185:
	.dbline 3276
	.dbline 3277
;  	if (HD_SD == SD){
	lds R24,_HD_SD
	cpi R24,1
	brne L1186
X704:
	.dbline 3277
	.dbline 3278
; 	   	  *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 3279
; 		  *(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 3280
; 	   	  *(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 3281
;  	   	  if (mode6_setup == SET1)
	lds R24,_mode6_setup
	cpi R24,1
	brne L1190
X705:
	.dbline 3282
; 	   	  	 *(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
L1190:
	.dbline 3283
; 		  if (mode6_setup == SET2)
	lds R24,_mode6_setup
	cpi R24,2
	brne L1193
X706:
	.dbline 3284
; 	   	  	 *(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
L1193:
	.dbline 3285
; 		  if (mode6_setup == SET3)
	lds R24,_mode6_setup
	cpi R24,3
	brne L1196
X707:
	.dbline 3286
; 	   	  	 *(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L1196:
	.dbline 3288
; 		  
; 		  *(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 3289
; 		  *(line2 + Audio_Offset + 5) = chS;
	ldi R24,83
	sts _line2+5,R24
	.dbline 3290
; 	   	  *(line2 + Audio_Offset + 6) = NO7;
	ldi R24,55
	sts _line2+6,R24
	.dbline 3291
;  	   	  *(line2 + Audio_Offset + 7) = NO8;
	ldi R24,56
	sts _line2+7,R24
	.dbline 3292
; 	   	  }
	xjmp L1187
L1186:
	.dbline 3293
; 	else if (HD_SD == HD){
	lds R2,_HD_SD
	tst R2
	brne L1203
X708:
	.dbline 3293
	.dbline 3294
; 	      *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 3295
; 		  *(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 3296
; 	   	  *(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 3297
;  	   	  if (mode6_setup == SET1)
	lds R24,_mode6_setup
	cpi R24,1
	brne L1207
X709:
	.dbline 3298
; 	   	  	 *(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
L1207:
	.dbline 3299
; 		  if (mode6_setup == SET2)
	lds R24,_mode6_setup
	cpi R24,2
	brne L1210
X710:
	.dbline 3300
; 	   	  	 *(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
L1210:
	.dbline 3301
; 		  if (mode6_setup == SET3)
	lds R24,_mode6_setup
	cpi R24,3
	brne L1213
X711:
	.dbline 3302
; 	   	  	 *(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L1213:
	.dbline 3304
; 		  
; 		  *(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 3305
; 		  *(line2 + Audio_Offset + 5) = chH;
	ldi R24,72
	sts _line2+5,R24
	.dbline 3306
; 	   	  *(line2 + Audio_Offset + 6) = NO7;
	ldi R24,55
	sts _line2+6,R24
	.dbline 3307
;  	   	  *(line2 + Audio_Offset + 7) = NO8;
	ldi R24,56
	sts _line2+7,R24
	.dbline 3308
; 	   	  }
L1203:
L1187:
	.dbline 3309
; 	}
L1182:
L1145:
L1107:
L1069:
L1050:
L1031:
L1012:
	.dbline -2
L1010:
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
	.dbline 3355
; //Ali-Add End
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
	.dbline 3360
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
	.dbline 3362
; 		  
;  temp = input;
	mov R20,R2
	.dbline 3364
;  //temp &= ~0xA9;
;  temp &= ~0x56;
	andi R20,169
	.dbline 3366
;  		  
;  if (temp == 0x01){
	cpi R20,1
	brne L1221
X719:
	.dbline 3366
	.dbline 3367
;   input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	.dbline 3368
;   *(line2 + Audio_Offset) = chA;
	ldi R24,65
	sts _line2,R24
	.dbline 3369
;   }
	xjmp L1222
L1221:
	.dbline 3370
;  else if (temp == 0x08){
	cpi R20,8
	brne L1223
X720:
	.dbline 3370
	.dbline 3371
;   input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	.dbline 3372
;   *(line2 + Audio_Offset) = chB;
	ldi R24,66
	sts _line2,R24
	.dbline 3373
;   }
	xjmp L1224
L1223:
	.dbline 3374
;  else if (temp == 0x20){
	cpi R20,32
	brne L1225
X721:
	.dbline 3374
	.dbline 3375
;   input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	.dbline 3376
;   *(line2 + Audio_Offset) = chC;
	ldi R24,67
	sts _line2,R24
	.dbline 3377
;   }
	xjmp L1226
L1225:
	.dbline 3378
;  else if (temp == 0x80){
	cpi R20,128
	brne L1227
X722:
	.dbline 3378
	.dbline 3379
;   input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 3380
;   *(line2 + Audio_Offset) = chD;
	ldi R24,68
	sts _line2,R24
	.dbline 3381
;   }
L1227:
L1226:
L1224:
L1222:
	.dbline 3383
; 		  
;  PROCESS_ASSIGNS_OUTPUT();
	xcall _PROCESS_ASSIGNS_OUTPUT
	.dbline 3385
;  
;  *(line2 + Audio_Offset + 2) = SPACE;
	ldi R24,32
	sts _line2+2,R24
	.dbline 3386
;  *(line2 + Audio_Offset + 1) = SPACE;
	sts _line2+1,R24
	.dbline -2
L1220:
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
	.dbline 3392
;  //*(line2 + Audio_Offset) = chA;
;    		
; }
; /**************************************************************/
; unsigned char SAVE_MODE6_SOURCE(unsigned char data)
; {
	.dbline 3396
;  unsigned char input_source;
;  
;  //if ((data & 0x40) != 0)
;  if ((data & 0x80) != 0)
	sbrs R16,7
	rjmp L1232
X723:
	.dbline 3397
; 	input_source = 4;	 // turn on input 4
	ldi R20,4
	xjmp L1233
L1232:
	.dbline 3399
;  //else if ((data & 0x10) != 0)
;  else if ((data & 0x20) != 0)
	sbrs R16,5
	rjmp L1234
X724:
	.dbline 3400
; 	input_source = 3;	 // turn on input 3
	ldi R20,3
	xjmp L1235
L1234:
	.dbline 3402
;  //else if ((data & 0x04) != 0)
;  else if ((data & 0x08) != 0)
	sbrs R16,3
	rjmp L1236
X725:
	.dbline 3403
; 	input_source = 2;	 // turn on input 2
	ldi R20,2
	xjmp L1237
L1236:
	.dbline 3405
;  //else if ((data & 0x02) != 0)
;  else if ((data & 0x01) != 0)
	sbrs R16,0
	rjmp L1238
X726:
	.dbline 3406
; 	input_source = 1;	 // turn on input 1
	ldi R20,1
L1238:
L1237:
L1235:
L1233:
	.dbline 3408
; 	
; return input_source;
	mov R16,R20
	.dbline -2
L1231:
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
	.dbline 3412
; }
; /**************************************************************/
; unsigned char MODE6_SOURCE_CHANGE(unsigned char input_source)
; {
	.dbline 3415
;  unsigned char data;
;  
;  	switch(input_source){
	mov R20,R16
	clr R21
	cpi R20,1
	ldi R30,0
	cpc R21,R30
	breq L1244
X727:
	cpi R20,2
	ldi R30,0
	cpc R21,R30
	breq L1245
X728:
	cpi R20,3
	ldi R30,0
	cpc R21,R30
	breq L1246
X729:
	xjmp L1241
L1244:
	.dbline 3418
; 		case 1:
; 			 //data = 0x02;
; 			 data = 0x01;
	ldi R20,1
	.dbline 3419
; 			 break;
	xjmp L1242
L1245:
	.dbline 3422
; 		case 2:
; 			 //data = 0x04;
; 			 data = 0x08;
	ldi R20,8
	.dbline 3423
; 			 break;
	xjmp L1242
L1246:
	.dbline 3426
; 		case 3:
; 			 //data = 0x10;
; 			 data = 0x20;
	ldi R20,32
	.dbline 3427
; 			 break;
	xjmp L1242
L1241:
	.dbline 3430
; 		default:
; 			 //data = 0x40;
; 			 data = 0x80;
	ldi R20,128
	.dbline 3431
; 			 }
L1242:
	.dbline 3432
;  return data;
	mov R16,R20
	.dbline -2
L1240:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r data 20 c
	.dbsym r input_source 16 c
	.dbend
; }
