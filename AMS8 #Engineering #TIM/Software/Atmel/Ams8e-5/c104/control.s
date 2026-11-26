	.module control.c
	.area text(rom, con, rel)
	.dbfile C:\Ward-Beck\Products\AMS8\Software\Atmel\Ams8e-5\c104\control.c
	.dbfunc e RETURN_FROM_INPUT_SCREEN _RETURN_FROM_INPUT_SCREEN fV
	.even
_RETURN_FROM_INPUT_SCREEN::
	.dbline -1
	.dbline 68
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
; 
; #define NO							0
; #define YES							1
; 
; #define SET1_ANALOG					0
; #define SET1_AES75					1
; #define SET1_AES110					2
; #define SET1_SDI12					3
; #define SET1_SDI34					4
; #define SET2_ANALOG					5
; #define SET2_AES75					6
; #define SET2_AES110					7
; #define SET2_SDI12					8
; #define SET2_SDI34					9
; #define SET3_ANALOG					10
; #define SET3_AES75					11
; #define SET3_AES110					12
; #define SET3_SDI12					13
; #define SET3_SDI34					14
; 
; #define SOURCE_SCREEN				1
; 
; #define MODE1				 1
; #define MODE2				 2
; #define MODE3				 3
; #define MODE4				 4
; #define MODE5				 5
; #define MODE6				 6
; 
; #define SET1						1
; #define SET2						2
; #define SET3						3
; #define SET4						4
; 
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
; extern unsigned char prologic;
; 
; void RETURN_FROM_INPUT_SCREEN(void);
; void PROCESS_SOURCE_INCREMENT(void);
; void PROCESS_SOURCE_DECREMENT(void);
; extern void MODE5_SOURCE_INCREMENT(void);
; extern void MODE5_SOURCE_DECREMENT(void);
; extern void MODE6_SOURCE_INCREMENT(void);
; extern void MODE6_SOURCE_DECREMENT(void);
; 
; /*************************************************************/
; void RETURN_FROM_INPUT_SCREEN(void)
; {  // ANALOG - AES75 - AES110 - SDI1/2 - SDI3/4 - ASSIGNS - ANALOG
	.dbline 69
;  switch(source){
	lds R16,_source
	clr R17
	cpi R16,1
	ldi R30,0
	cpc R17,R30
	brne X47
	xjmp L18
X47:
X0:
	cpi R16,2
	ldi R30,0
	cpc R17,R30
	brne X48
	xjmp L31
X48:
X1:
	cpi R16,3
	ldi R30,0
	cpc R17,R30
	breq L5
X2:
	cpi R16,4
	ldi R30,0
	cpc R17,R30
	brne X49
	xjmp L44
X49:
X3:
	cpi R16,5
	ldi R30,0
	cpc R17,R30
	brne X50
	xjmp L57
X50:
X4:
	xjmp L2
L5:
	.dbline 71
;  	case ANALOG:
; 		 if (analog_enabled == NO){
	lds R2,_analog_enabled
	tst R2
	breq X51
	xjmp L3
X51:
X5:
	.dbline 71
	.dbline 72
; 		 	refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 73
; 			screen_display = SOURCE_SCREEN;
	sts _screen_display,R24
	.dbline 74
; 			screen = SOURCE_SCREEN;
	sts _screen,R24
	.dbline 75
; 		 	if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L8
X6:
	.dbline 75
	.dbline 76
; 		 	   source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 77
; 			   }
	xjmp L3
L8:
	.dbline 78
; 		    else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L10
X7:
	.dbline 78
	.dbline 79
; 		 		 source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 80
; 				 }
	xjmp L3
L10:
	.dbline 81
; 		    else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L12
X8:
	lds R24,_audio_source_max
	cpi R24,5
	brne L12
X9:
	.dbline 81
	.dbline 82
; 		 	     source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 83
; 			  	 }
	xjmp L3
L12:
	.dbline 84
; 		    else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L14
X10:
	lds R24,_audio_source_max
	cpi R24,5
	brne L14
X11:
	.dbline 84
	.dbline 85
; 		 	  	 source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 86
; 			  	 }
	xjmp L3
L14:
	.dbline 87
; 		    else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	breq X52
	xjmp L3
X52:
X12:
	.dbline 87
	.dbline 88
; 		 	  	 source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 89
; 			  	 }
	.dbline 90
; 			}
	.dbline 91
; 		 break;
	xjmp L3
L18:
	.dbline 94
; 
; 	case AES75:
; 		 if (aes75_enabled == NO){
	lds R2,_aes75_enabled
	tst R2
	breq X53
	xjmp L3
X53:
X13:
	.dbline 94
	.dbline 95
; 		 	refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 96
; 			screen_display = SOURCE_SCREEN;
	sts _screen_display,R24
	.dbline 97
; 			screen = SOURCE_SCREEN;
	sts _screen,R24
	.dbline 98
; 		 	if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L21
X14:
	.dbline 98
	.dbline 99
; 		 	   source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 100
; 			   }
	xjmp L3
L21:
	.dbline 101
; 		    else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L23
X15:
	lds R24,_audio_source_max
	cpi R24,5
	brne L23
X16:
	.dbline 101
	.dbline 102
; 		 	  	 source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 103
; 			  	 }
	xjmp L3
L23:
	.dbline 104
; 		    else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L25
X17:
	lds R24,_audio_source_max
	cpi R24,5
	brne L25
X18:
	.dbline 104
	.dbline 105
; 		 	  	 source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 106
; 			  	 }
	xjmp L3
L25:
	.dbline 107
; 		    else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L27
X19:
	.dbline 107
	.dbline 108
; 		 	  	 source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 109
; 			  	 }
	xjmp L3
L27:
	.dbline 110
; 		    else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	breq X54
	xjmp L3
X54:
X20:
	lds R24,_analog_available
	cpi R24,1
	breq X55
	xjmp L3
X55:
X21:
	.dbline 110
	.dbline 111
; 		 	  	 source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 112
; 			  	 }
	.dbline 113
; 		    }
	.dbline 114
; 		 break;
	xjmp L3
L31:
	.dbline 117
; 	
; 	case AES110:
; 		 if (aes110_enabled == NO){
	lds R2,_aes110_enabled
	tst R2
	breq X56
	xjmp L3
X56:
X22:
	.dbline 117
	.dbline 118
; 		 	refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 119
; 			screen_display = SOURCE_SCREEN;
	sts _screen_display,R24
	.dbline 120
; 			screen = SOURCE_SCREEN;
	sts _screen,R24
	.dbline 121
; 		 	if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L34
X23:
	lds R24,_audio_source_max
	cpi R24,5
	brne L34
X24:
	.dbline 121
	.dbline 122
; 		 	   source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 123
; 			   }
	xjmp L3
L34:
	.dbline 124
; 		    else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L36
X25:
	lds R24,_audio_source_max
	cpi R24,5
	brne L36
X26:
	.dbline 124
	.dbline 125
; 		 	  	 source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 126
; 			  	 }
	xjmp L3
L36:
	.dbline 127
; 		    else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L38
X27:
	.dbline 127
	.dbline 128
; 		 	  	 source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 129
; 			  	 }
	xjmp L3
L38:
	.dbline 130
; 		    else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L40
X28:
	lds R24,_analog_available
	cpi R24,1
	brne L40
X29:
	.dbline 130
	.dbline 131
; 		 	  	 source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 132
; 			  	 }
	xjmp L3
L40:
	.dbline 133
; 		    else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	breq X57
	xjmp L3
X57:
X30:
	.dbline 133
	.dbline 134
; 		 	 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 135
; 			 	 }
	.dbline 136
; 		 	}
	.dbline 137
; 		 break;
	xjmp L3
L44:
	.dbline 140
; 
; 	case SDI12:
; 		 if (sdi12_enabled == NO){
	lds R2,_sdi12_enabled
	tst R2
	breq X58
	xjmp L3
X58:
X31:
	.dbline 140
	.dbline 141
; 		 	refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 142
; 			screen_display = SOURCE_SCREEN;
	sts _screen_display,R24
	.dbline 143
; 			screen = SOURCE_SCREEN;
	sts _screen,R24
	.dbline 144
; 		 	if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L47
X32:
	lds R24,_audio_source_max
	cpi R24,5
	brne L47
X33:
	.dbline 144
	.dbline 145
; 		 	   source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 146
; 			   }
	xjmp L3
L47:
	.dbline 147
; 		    else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L49
X34:
	.dbline 147
	.dbline 148
; 		 	  	 source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 149
; 			  	 }
	xjmp L3
L49:
	.dbline 150
; 		    else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L51
X35:
	lds R24,_analog_available
	cpi R24,1
	brne L51
X36:
	.dbline 150
	.dbline 151
; 		 	  	 source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 152
; 			  	 }
	xjmp L3
L51:
	.dbline 153
; 		    else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L53
X37:
	.dbline 153
	.dbline 154
; 		 	 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 155
; 			 	 }
	xjmp L3
L53:
	.dbline 156
; 		    else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	breq X59
	xjmp L3
X59:
X38:
	.dbline 156
	.dbline 157
; 		 		 source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 158
; 				 }
	.dbline 159
; 		    }
	.dbline 160
; 		 break;
	xjmp L3
L57:
	.dbline 163
; 
; 	case SDI34:
; 		 if (sdi34_enabled == NO){
	lds R2,_sdi34_enabled
	tst R2
	brne L3
X39:
	.dbline 163
	.dbline 164
; 		 	refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 165
; 			screen_display = SOURCE_SCREEN;
	sts _screen_display,R24
	.dbline 166
; 			screen = SOURCE_SCREEN;
	sts _screen,R24
	.dbline 167
; 		 	if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L60
X40:
	.dbline 167
	.dbline 168
; 		 	   source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 169
; 			   }
	xjmp L3
L60:
	.dbline 170
; 		 	else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L62
X41:
	lds R24,_analog_available
	cpi R24,1
	brne L62
X42:
	.dbline 170
	.dbline 171
; 		 	  	 source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 172
; 			  	 }
	xjmp L3
L62:
	.dbline 173
; 		    else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L64
X43:
	.dbline 173
	.dbline 174
; 		 	 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 175
; 			 	 }
	xjmp L3
L64:
	.dbline 176
; 		    else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L66
X44:
	.dbline 176
	.dbline 177
; 		 		 source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 178
; 				 }
	xjmp L3
L66:
	.dbline 179
; 		    else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L3
X45:
	lds R24,_audio_source_max
	cpi R24,5
	brne L3
X46:
	.dbline 179
	.dbline 180
; 		 	  	 source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 181
; 			  	 }
	.dbline 182
; 		 	}
	.dbline 183
; 		 break;
	xjmp L3
L2:
	.dbline 186
; 
; 	default:
; 			NOP();
	nop
	.dbline 187
; 			}
L3:
	.dbline -2
L1:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e PROCESS_SOURCE_INCREMENT _PROCESS_SOURCE_INCREMENT fV
	.even
_PROCESS_SOURCE_INCREMENT::
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 192
; }
; 
; /***************************************************************/
; void PROCESS_SOURCE_INCREMENT(void)
; {  // ANALOG - AES75 - AES110 - SDI1/2 - SDI3/4 - ASSIGNS - ANALOG
	.dbline 193
;  if (mode != MODE5){
	lds R24,_mode
	cpi R24,5
	brne X114
	xjmp L71
X114:
X60:
	.dbline 193
	.dbline 194
;  	switch(source){
	lds R20,_source
	clr R21
	cpi R20,0
	cpc R20,R21
	brne X115
	xjmp L131
X115:
X61:
	cpi R20,1
	ldi R30,0
	cpc R21,R30
	brne X116
	xjmp L87
X116:
X62:
	cpi R20,2
	ldi R30,0
	cpc R21,R30
	brne X117
	xjmp L98
X117:
X63:
	cpi R20,3
	ldi R30,0
	cpc R21,R30
	breq L76
X64:
	cpi R20,4
	ldi R30,0
	cpc R21,R30
	brne X118
	xjmp L109
X118:
X65:
	cpi R20,5
	ldi R30,0
	cpc R21,R30
	brne X119
	xjmp L120
X119:
X66:
	xjmp L73
L76:
	.dbline 196
;  	 case ANALOG:
; 		 if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L77
X67:
	.dbline 196
	.dbline 197
; 		 	source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 198
; 			}
	xjmp L72
L77:
	.dbline 199
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L79
X68:
	.dbline 199
	.dbline 200
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 201
; 			}
	xjmp L72
L79:
	.dbline 202
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L81
X69:
	lds R24,_audio_source_max
	cpi R24,5
	brne L81
X70:
	.dbline 202
	.dbline 203
; 		 	  source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 204
; 			  }
	xjmp L72
L81:
	.dbline 205
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L83
X71:
	lds R24,_audio_source_max
	cpi R24,5
	brne L83
X72:
	.dbline 205
	.dbline 206
; 		 	  source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 207
; 			  }
	xjmp L72
L83:
	.dbline 208
; 		 else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L85
X73:
	.dbline 208
	.dbline 209
; 		 	  source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 210
; 			  }
	xjmp L72
L85:
	.dbline 212
; 		 else
; 		 	 source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 213
; 		 break;
	xjmp L72
L87:
	.dbline 216
; 
; 	 case AES75:
; 		 if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L88
X74:
	.dbline 216
	.dbline 217
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 218
; 			}
	xjmp L72
L88:
	.dbline 219
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L90
X75:
	lds R24,_audio_source_max
	cpi R24,5
	brne L90
X76:
	.dbline 219
	.dbline 220
; 		 	  source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 221
; 			  }
	xjmp L72
L90:
	.dbline 222
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L92
X77:
	lds R24,_audio_source_max
	cpi R24,5
	brne L92
X78:
	.dbline 222
	.dbline 223
; 		 	  source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 224
; 			  }
	xjmp L72
L92:
	.dbline 225
; 		 else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L94
X79:
	.dbline 225
	.dbline 226
; 		 	  source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 227
; 			  }
	xjmp L72
L94:
	.dbline 228
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L96
X80:
	lds R24,_analog_available
	cpi R24,1
	brne L96
X81:
	.dbline 228
	.dbline 229
; 		 	  source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 230
; 			  }
	xjmp L72
L96:
	.dbline 232
; 		 else
; 		 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 233
; 		 break;
	xjmp L72
L98:
	.dbline 236
; 	
; 	 case AES110:
; 		 if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L99
X82:
	lds R24,_audio_source_max
	cpi R24,5
	brne L99
X83:
	.dbline 236
	.dbline 237
; 		 	  source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 238
; 			  }
	xjmp L72
L99:
	.dbline 239
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L101
X84:
	lds R24,_audio_source_max
	cpi R24,5
	brne L101
X85:
	.dbline 239
	.dbline 240
; 		 	  source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 241
; 			  }
	xjmp L72
L101:
	.dbline 242
; 		 else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L103
X86:
	.dbline 242
	.dbline 243
; 		 	  source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 244
; 			  }
	xjmp L72
L103:
	.dbline 245
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L105
X87:
	lds R24,_analog_available
	cpi R24,1
	brne L105
X88:
	.dbline 245
	.dbline 246
; 		 	  source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 247
; 			  }
	xjmp L72
L105:
	.dbline 248
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L107
X89:
	.dbline 248
	.dbline 249
; 		 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 250
; 			 }
	xjmp L72
L107:
	.dbline 252
; 		 else
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 253
; 		 break;
	xjmp L72
L109:
	.dbline 256
; 
; 	 case SDI12:
; 		 if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L110
X90:
	lds R24,_audio_source_max
	cpi R24,5
	brne L110
X91:
	.dbline 256
	.dbline 257
; 		 	  source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 258
; 			  }
	xjmp L72
L110:
	.dbline 259
; 		 else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L112
X92:
	.dbline 259
	.dbline 260
; 		 	  source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 261
; 			  }
	xjmp L72
L112:
	.dbline 262
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L114
X93:
	lds R24,_analog_available
	cpi R24,1
	brne L114
X94:
	.dbline 262
	.dbline 263
; 		 	  source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 264
; 			  }
	xjmp L72
L114:
	.dbline 265
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L116
X95:
	.dbline 265
	.dbline 266
; 		 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 267
; 			 }
	xjmp L72
L116:
	.dbline 268
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L118
X96:
	.dbline 268
	.dbline 269
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 270
; 			}
	xjmp L72
L118:
	.dbline 272
; 		 else
; 		 	source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 273
; 		 break;
	xjmp L72
L120:
	.dbline 276
; 
; 	 case SDI34:
; 		 if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L121
X97:
	.dbline 276
	.dbline 277
; 		 	  source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 278
; 			  }
	xjmp L72
L121:
	.dbline 279
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L123
X98:
	lds R24,_analog_available
	cpi R24,1
	brne L123
X99:
	.dbline 279
	.dbline 280
; 		 	  source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 281
; 			  }
	xjmp L72
L123:
	.dbline 282
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L125
X100:
	.dbline 282
	.dbline 283
; 		 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 284
; 			 }
	xjmp L72
L125:
	.dbline 285
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L127
X101:
	.dbline 285
	.dbline 286
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 287
; 			}
	xjmp L72
L127:
	.dbline 288
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L129
X102:
	lds R24,_audio_source_max
	cpi R24,5
	brne L129
X103:
	.dbline 288
	.dbline 289
; 		 	  source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 290
; 			  }
	xjmp L72
L129:
	.dbline 292
; 		 else
; 		 	source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 293
; 		 break;
	xjmp L72
L131:
	.dbline 296
; 
; 	 case ASSIGNS:
; 		 if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L132
X104:
	lds R24,_analog_available
	cpi R24,1
	brne L132
X105:
	.dbline 296
	.dbline 297
; 		 	  source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 298
; 			  }
	xjmp L72
L132:
	.dbline 299
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L134
X106:
	.dbline 299
	.dbline 300
; 		 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 301
; 			 }
	xjmp L72
L134:
	.dbline 302
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L136
X107:
	.dbline 302
	.dbline 303
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 304
; 			}
	xjmp L72
L136:
	.dbline 305
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L138
X108:
	lds R24,_audio_source_max
	cpi R24,5
	brne L138
X109:
	.dbline 305
	.dbline 306
; 		 	  source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 307
; 			  }
	xjmp L72
L138:
	.dbline 308
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L140
X110:
	lds R24,_audio_source_max
	cpi R24,5
	brne L140
X111:
	.dbline 308
	.dbline 309
; 		 	  source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 310
; 			  }
	xjmp L72
L140:
	.dbline 312
; 		 else 
; 		 	source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 313
; 		 break;
	xjmp L72
L73:
	.dbline 316
; 		 
; 	 default:
; 			NOP();
	nop
	.dbline 317
; 			}
	.dbline 318
; 	 }
	xjmp L72
L71:
	.dbline 319
;   else if (mode == MODE5){
	lds R24,_mode
	cpi R24,5
	brne L142
X112:
	.dbline 319
	.dbline 320
;   	 MODE5_SOURCE_INCREMENT();
	xcall _MODE5_SOURCE_INCREMENT
	.dbline 321
; 	 if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L144
X113:
	.dbline 322
; 	 	prologic = NO;		 // IN SETUP 3 PROLOGIC DISABLE IS NO
	clr R2
	sts _prologic,R2
	xjmp L145
L144:
	.dbline 324
; 	 else 
; 	 	prologic = YES;		 
	ldi R24,1
	sts _prologic,R24
L145:
	.dbline 325
; 	 }
L142:
L72:
	.dbline -2
L70:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbend
	.dbfunc e PROCESS_SOURCE_DECREMENT _PROCESS_SOURCE_DECREMENT fV
	.even
_PROCESS_SOURCE_DECREMENT::
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 329
; }
; /*************************************************************/
; void PROCESS_SOURCE_DECREMENT(void)
; {  // ANALOG - ASSIGNS - SDI3/4 - SDI1/2 - AES110 - AES75 - ANALOG
	.dbline 330
;  if (mode != MODE5){
	lds R24,_mode
	cpi R24,5
	brne X174
	xjmp L147
X174:
X120:
	.dbline 330
	.dbline 331
;   switch(source){
	lds R20,_source
	clr R21
	cpi R20,0
	cpc R20,R21
	brne X175
	xjmp L207
X175:
X121:
	cpi R20,1
	ldi R30,0
	cpc R21,R30
	brne X176
	xjmp L163
X176:
X122:
	cpi R20,2
	ldi R30,0
	cpc R21,R30
	brne X177
	xjmp L174
X177:
X123:
	cpi R20,3
	ldi R30,0
	cpc R21,R30
	breq L152
X124:
	cpi R20,4
	ldi R30,0
	cpc R21,R30
	brne X178
	xjmp L185
X178:
X125:
	cpi R20,5
	ldi R30,0
	cpc R21,R30
	brne X179
	xjmp L196
X179:
X126:
	xjmp L149
L152:
	.dbline 333
;  	case ANALOG:
; 		 if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L153
X127:
	.dbline 333
	.dbline 334
; 		 	  source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 335
; 			  }
	xjmp L148
L153:
	.dbline 336
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L155
X128:
	lds R24,_audio_source_max
	cpi R24,5
	brne L155
X129:
	.dbline 336
	.dbline 337
; 		 	  source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 338
; 			  }
	xjmp L148
L155:
	.dbline 339
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L157
X130:
	lds R24,_audio_source_max
	cpi R24,5
	brne L157
X131:
	.dbline 339
	.dbline 340
; 		 	  source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 341
; 			  }
	xjmp L148
L157:
	.dbline 342
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L159
X132:
	.dbline 342
	.dbline 343
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 344
; 			}
	xjmp L148
L159:
	.dbline 345
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L161
X133:
	.dbline 345
	.dbline 346
; 		 	source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 347
; 			}
	xjmp L148
L161:
	.dbline 349
; 		 else
; 		 	 source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 350
; 		 break;
	xjmp L148
L163:
	.dbline 353
; 
; 	case AES75:
; 		 if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L164
X134:
	lds R24,_analog_available
	cpi R24,1
	brne L164
X135:
	.dbline 353
	.dbline 354
; 		 	  source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 355
; 			  }
	xjmp L148
L164:
	.dbline 356
; 		 else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L166
X136:
	.dbline 356
	.dbline 357
; 		 	  source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 358
; 			  }
	xjmp L148
L166:
	.dbline 359
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L168
X137:
	lds R24,_audio_source_max
	cpi R24,5
	brne L168
X138:
	.dbline 359
	.dbline 360
; 		 	  source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 361
; 			  }
	xjmp L148
L168:
	.dbline 362
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L170
X139:
	lds R24,_audio_source_max
	cpi R24,5
	brne L170
X140:
	.dbline 362
	.dbline 363
; 		 	  source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 364
; 			  }
	xjmp L148
L170:
	.dbline 365
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L172
X141:
	.dbline 365
	.dbline 366
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 367
; 			}
	xjmp L148
L172:
	.dbline 369
; 		 else
; 		 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 370
; 		 break;
	xjmp L148
L174:
	.dbline 373
; 	
; 	case AES110:
; 		 if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L175
X142:
	.dbline 373
	.dbline 374
; 		 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 375
; 			 }
	xjmp L148
L175:
	.dbline 376
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L177
X143:
	lds R24,_analog_available
	cpi R24,1
	brne L177
X144:
	.dbline 376
	.dbline 377
; 		 	  source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 378
; 			  }
	xjmp L148
L177:
	.dbline 379
; 		 else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L179
X145:
	.dbline 379
	.dbline 380
; 		 	  source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 381
; 			  }
	xjmp L148
L179:
	.dbline 382
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L181
X146:
	lds R24,_audio_source_max
	cpi R24,5
	brne L181
X147:
	.dbline 382
	.dbline 383
; 		 	  source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 384
; 			  }
	xjmp L148
L181:
	.dbline 385
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L183
X148:
	lds R24,_audio_source_max
	cpi R24,5
	brne L183
X149:
	.dbline 385
	.dbline 386
; 		 	  source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 387
; 			  }
	xjmp L148
L183:
	.dbline 389
; 		 else
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 390
; 		 break;
	xjmp L148
L185:
	.dbline 393
; 
; 	case SDI12:
; 		 if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L186
X150:
	.dbline 393
	.dbline 394
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 395
; 			}
	xjmp L148
L186:
	.dbline 396
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L188
X151:
	.dbline 396
	.dbline 397
; 		 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 398
; 			 }
	xjmp L148
L188:
	.dbline 399
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L190
X152:
	lds R24,_analog_available
	cpi R24,1
	brne L190
X153:
	.dbline 399
	.dbline 400
; 		 	  source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 401
; 			  }
	xjmp L148
L190:
	.dbline 402
; 		 else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L192
X154:
	.dbline 402
	.dbline 403
; 		 	  source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 404
; 			  }
	xjmp L148
L192:
	.dbline 405
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L194
X155:
	lds R24,_audio_source_max
	cpi R24,5
	brne L194
X156:
	.dbline 405
	.dbline 406
; 		 	  source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 407
; 			  }
	xjmp L148
L194:
	.dbline 409
; 		 else
; 		 	source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 410
; 		 break;
	xjmp L148
L196:
	.dbline 413
; 
; 	case SDI34:
; 		 if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L197
X157:
	lds R24,_audio_source_max
	cpi R24,5
	brne L197
X158:
	.dbline 413
	.dbline 414
; 		 	  source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 415
; 			  }
	xjmp L148
L197:
	.dbline 416
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L199
X159:
	.dbline 416
	.dbline 417
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 418
; 			}
	xjmp L148
L199:
	.dbline 419
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L201
X160:
	.dbline 419
	.dbline 420
; 		 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 421
; 			 }
	xjmp L148
L201:
	.dbline 422
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L203
X161:
	lds R24,_analog_available
	cpi R24,1
	brne L203
X162:
	.dbline 422
	.dbline 423
; 		 	  source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 424
; 			  }
	xjmp L148
L203:
	.dbline 425
; 		 else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L205
X163:
	.dbline 425
	.dbline 426
; 		 	  source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 427
; 			  }
	xjmp L148
L205:
	.dbline 429
; 		 else
; 		 	source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 430
; 		 break;
	xjmp L148
L207:
	.dbline 433
; 
; 	case ASSIGNS:
; 		 if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L208
X164:
	lds R24,_audio_source_max
	cpi R24,5
	brne L208
X165:
	.dbline 433
	.dbline 434
; 		 	  source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 435
; 			  }
	xjmp L148
L208:
	.dbline 436
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L210
X166:
	lds R24,_audio_source_max
	cpi R24,5
	brne L210
X167:
	.dbline 436
	.dbline 437
; 		 	  source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 438
; 			  }
	xjmp L148
L210:
	.dbline 439
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L212
X168:
	.dbline 439
	.dbline 440
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 441
; 			}
	xjmp L148
L212:
	.dbline 442
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L214
X169:
	.dbline 442
	.dbline 443
; 		 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 444
; 			 }
	xjmp L148
L214:
	.dbline 445
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L216
X170:
	lds R24,_analog_available
	cpi R24,1
	brne L216
X171:
	.dbline 445
	.dbline 446
; 		 	  source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 447
; 			  }
	xjmp L148
L216:
	.dbline 449
; 		 else 
; 		 	source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 450
; 		 break;
	xjmp L148
L149:
	.dbline 453
; 		 
; 	default:
; 			NOP();
	nop
	.dbline 454
; 			}
	.dbline 455
; 	}
	xjmp L148
L147:
	.dbline 457
; 
;   else if (mode == MODE5){
	lds R24,_mode
	cpi R24,5
	brne L218
X172:
	.dbline 457
	.dbline 458
;   	 MODE5_SOURCE_DECREMENT();
	xcall _MODE5_SOURCE_DECREMENT
	.dbline 459
; 	 if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L220
X173:
	.dbline 460
; 	 	prologic = NO;		 // IN SETUP 3 PROLOGIC DISABLE IS NO
	clr R2
	sts _prologic,R2
	xjmp L221
L220:
	.dbline 462
; 	 else 
; 	 	prologic = YES;		 
	ldi R24,1
	sts _prologic,R24
L221:
	.dbline 463
; 	 }
L218:
L148:
	.dbline -2
L146:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbend
; }
