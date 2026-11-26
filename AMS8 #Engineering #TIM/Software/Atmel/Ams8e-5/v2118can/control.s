	.module control.c
	.area text(rom, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-5\v2118can\control.c
	.dbfunc e RETURN_FROM_INPUT_SCREEN _RETURN_FROM_INPUT_SCREEN fV
	.even
_RETURN_FROM_INPUT_SCREEN::
	.dbline -1
	.dbline 66
; //#include <iom128v.h>	//The ATMEGA128 header file supplied by ICC AVR
; #include <ioCAN128v.h>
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
; 
; /*************************************************************/
; void RETURN_FROM_INPUT_SCREEN(void)
; {  // ANALOG - AES75 - AES110 - SDI1/2 - SDI3/4 - ASSIGNS - ANALOG
	.dbline 67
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
	.dbline 69
;  	case ANALOG:
; 		 if (analog_enabled == NO){
	lds R2,_analog_enabled
	tst R2
	breq X51
	xjmp L3
X51:
X5:
	.dbline 69
	.dbline 70
; 		 	refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 71
; 			screen_display = SOURCE_SCREEN;
	sts _screen_display,R24
	.dbline 72
; 			screen = SOURCE_SCREEN;
	sts _screen,R24
	.dbline 73
; 		 	if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L8
X6:
	.dbline 73
	.dbline 74
; 		 	   source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 75
; 			   }
	xjmp L3
L8:
	.dbline 76
; 		    else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L10
X7:
	.dbline 76
	.dbline 77
; 		 		 source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 78
; 				 }
	xjmp L3
L10:
	.dbline 79
; 		    else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L12
X8:
	lds R24,_audio_source_max
	cpi R24,5
	brne L12
X9:
	.dbline 79
	.dbline 80
; 		 	     source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 81
; 			  	 }
	xjmp L3
L12:
	.dbline 82
; 		    else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L14
X10:
	lds R24,_audio_source_max
	cpi R24,5
	brne L14
X11:
	.dbline 82
	.dbline 83
; 		 	  	 source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 84
; 			  	 }
	xjmp L3
L14:
	.dbline 85
; 		    else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	breq X52
	xjmp L3
X52:
X12:
	.dbline 85
	.dbline 86
; 		 	  	 source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 87
; 			  	 }
	.dbline 88
; 			}
	.dbline 89
; 		 break;
	xjmp L3
L18:
	.dbline 92
; 
; 	case AES75:
; 		 if (aes75_enabled == NO){
	lds R2,_aes75_enabled
	tst R2
	breq X53
	xjmp L3
X53:
X13:
	.dbline 92
	.dbline 93
; 		 	refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 94
; 			screen_display = SOURCE_SCREEN;
	sts _screen_display,R24
	.dbline 95
; 			screen = SOURCE_SCREEN;
	sts _screen,R24
	.dbline 96
; 		 	if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L21
X14:
	.dbline 96
	.dbline 97
; 		 	   source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 98
; 			   }
	xjmp L3
L21:
	.dbline 99
; 		    else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L23
X15:
	lds R24,_audio_source_max
	cpi R24,5
	brne L23
X16:
	.dbline 99
	.dbline 100
; 		 	  	 source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 101
; 			  	 }
	xjmp L3
L23:
	.dbline 102
; 		    else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L25
X17:
	lds R24,_audio_source_max
	cpi R24,5
	brne L25
X18:
	.dbline 102
	.dbline 103
; 		 	  	 source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 104
; 			  	 }
	xjmp L3
L25:
	.dbline 105
; 		    else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L27
X19:
	.dbline 105
	.dbline 106
; 		 	  	 source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 107
; 			  	 }
	xjmp L3
L27:
	.dbline 108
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
	.dbline 108
	.dbline 109
; 		 	  	 source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 110
; 			  	 }
	.dbline 111
; 		    }
	.dbline 112
; 		 break;
	xjmp L3
L31:
	.dbline 115
; 	
; 	case AES110:
; 		 if (aes110_enabled == NO){
	lds R2,_aes110_enabled
	tst R2
	breq X56
	xjmp L3
X56:
X22:
	.dbline 115
	.dbline 116
; 		 	refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 117
; 			screen_display = SOURCE_SCREEN;
	sts _screen_display,R24
	.dbline 118
; 			screen = SOURCE_SCREEN;
	sts _screen,R24
	.dbline 119
; 		 	if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L34
X23:
	lds R24,_audio_source_max
	cpi R24,5
	brne L34
X24:
	.dbline 119
	.dbline 120
; 		 	   source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 121
; 			   }
	xjmp L3
L34:
	.dbline 122
; 		    else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L36
X25:
	lds R24,_audio_source_max
	cpi R24,5
	brne L36
X26:
	.dbline 122
	.dbline 123
; 		 	  	 source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 124
; 			  	 }
	xjmp L3
L36:
	.dbline 125
; 		    else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L38
X27:
	.dbline 125
	.dbline 126
; 		 	  	 source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 127
; 			  	 }
	xjmp L3
L38:
	.dbline 128
; 		    else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L40
X28:
	lds R24,_analog_available
	cpi R24,1
	brne L40
X29:
	.dbline 128
	.dbline 129
; 		 	  	 source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 130
; 			  	 }
	xjmp L3
L40:
	.dbline 131
; 		    else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	breq X57
	xjmp L3
X57:
X30:
	.dbline 131
	.dbline 132
; 		 	 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 133
; 			 	 }
	.dbline 134
; 		 	}
	.dbline 135
; 		 break;
	xjmp L3
L44:
	.dbline 138
; 
; 	case SDI12:
; 		 if (sdi12_enabled == NO){
	lds R2,_sdi12_enabled
	tst R2
	breq X58
	xjmp L3
X58:
X31:
	.dbline 138
	.dbline 139
; 		 	refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 140
; 			screen_display = SOURCE_SCREEN;
	sts _screen_display,R24
	.dbline 141
; 			screen = SOURCE_SCREEN;
	sts _screen,R24
	.dbline 142
; 		 	if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L47
X32:
	lds R24,_audio_source_max
	cpi R24,5
	brne L47
X33:
	.dbline 142
	.dbline 143
; 		 	   source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 144
; 			   }
	xjmp L3
L47:
	.dbline 145
; 		    else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L49
X34:
	.dbline 145
	.dbline 146
; 		 	  	 source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 147
; 			  	 }
	xjmp L3
L49:
	.dbline 148
; 		    else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L51
X35:
	lds R24,_analog_available
	cpi R24,1
	brne L51
X36:
	.dbline 148
	.dbline 149
; 		 	  	 source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 150
; 			  	 }
	xjmp L3
L51:
	.dbline 151
; 		    else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L53
X37:
	.dbline 151
	.dbline 152
; 		 	 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 153
; 			 	 }
	xjmp L3
L53:
	.dbline 154
; 		    else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	breq X59
	xjmp L3
X59:
X38:
	.dbline 154
	.dbline 155
; 		 		 source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 156
; 				 }
	.dbline 157
; 		    }
	.dbline 158
; 		 break;
	xjmp L3
L57:
	.dbline 161
; 
; 	case SDI34:
; 		 if (sdi34_enabled == NO){
	lds R2,_sdi34_enabled
	tst R2
	brne L3
X39:
	.dbline 161
	.dbline 162
; 		 	refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 163
; 			screen_display = SOURCE_SCREEN;
	sts _screen_display,R24
	.dbline 164
; 			screen = SOURCE_SCREEN;
	sts _screen,R24
	.dbline 165
; 		 	if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L60
X40:
	.dbline 165
	.dbline 166
; 		 	   source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 167
; 			   }
	xjmp L3
L60:
	.dbline 168
; 		 	else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L62
X41:
	lds R24,_analog_available
	cpi R24,1
	brne L62
X42:
	.dbline 168
	.dbline 169
; 		 	  	 source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 170
; 			  	 }
	xjmp L3
L62:
	.dbline 171
; 		    else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L64
X43:
	.dbline 171
	.dbline 172
; 		 	 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 173
; 			 	 }
	xjmp L3
L64:
	.dbline 174
; 		    else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L66
X44:
	.dbline 174
	.dbline 175
; 		 		 source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 176
; 				 }
	xjmp L3
L66:
	.dbline 177
; 		    else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L3
X45:
	lds R24,_audio_source_max
	cpi R24,5
	brne L3
X46:
	.dbline 177
	.dbline 178
; 		 	  	 source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 179
; 			  	 }
	.dbline 180
; 		 	}
	.dbline 181
; 		 break;
	xjmp L3
L2:
	.dbline 184
; 
; 	default:
; 			NOP();
	nop
	.dbline 185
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
	.dbline 190
; }
; 
; /***************************************************************/
; void PROCESS_SOURCE_INCREMENT(void)
; {  // ANALOG - AES75 - AES110 - SDI1/2 - SDI3/4 - ASSIGNS - ANALOG
	.dbline 191
;  if (mode != MODE5){
	lds R24,_mode
	cpi R24,5
	brne X114
	xjmp L71
X114:
X60:
	.dbline 191
	.dbline 192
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
	.dbline 194
;  	 case ANALOG:
; 		 if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L77
X67:
	.dbline 194
	.dbline 195
; 		 	source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 196
; 			}
	xjmp L72
L77:
	.dbline 197
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L79
X68:
	.dbline 197
	.dbline 198
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 199
; 			}
	xjmp L72
L79:
	.dbline 200
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L81
X69:
	lds R24,_audio_source_max
	cpi R24,5
	brne L81
X70:
	.dbline 200
	.dbline 201
; 		 	  source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 202
; 			  }
	xjmp L72
L81:
	.dbline 203
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L83
X71:
	lds R24,_audio_source_max
	cpi R24,5
	brne L83
X72:
	.dbline 203
	.dbline 204
; 		 	  source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 205
; 			  }
	xjmp L72
L83:
	.dbline 206
; 		 else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L85
X73:
	.dbline 206
	.dbline 207
; 		 	  source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 208
; 			  }
	xjmp L72
L85:
	.dbline 210
; 		 else
; 		 	 source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 211
; 		 break;
	xjmp L72
L87:
	.dbline 214
; 
; 	 case AES75:
; 		 if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L88
X74:
	.dbline 214
	.dbline 215
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 216
; 			}
	xjmp L72
L88:
	.dbline 217
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L90
X75:
	lds R24,_audio_source_max
	cpi R24,5
	brne L90
X76:
	.dbline 217
	.dbline 218
; 		 	  source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 219
; 			  }
	xjmp L72
L90:
	.dbline 220
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L92
X77:
	lds R24,_audio_source_max
	cpi R24,5
	brne L92
X78:
	.dbline 220
	.dbline 221
; 		 	  source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 222
; 			  }
	xjmp L72
L92:
	.dbline 223
; 		 else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L94
X79:
	.dbline 223
	.dbline 224
; 		 	  source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 225
; 			  }
	xjmp L72
L94:
	.dbline 226
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L96
X80:
	lds R24,_analog_available
	cpi R24,1
	brne L96
X81:
	.dbline 226
	.dbline 227
; 		 	  source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 228
; 			  }
	xjmp L72
L96:
	.dbline 230
; 		 else
; 		 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 231
; 		 break;
	xjmp L72
L98:
	.dbline 234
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
	.dbline 234
	.dbline 235
; 		 	  source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 236
; 			  }
	xjmp L72
L99:
	.dbline 237
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L101
X84:
	lds R24,_audio_source_max
	cpi R24,5
	brne L101
X85:
	.dbline 237
	.dbline 238
; 		 	  source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 239
; 			  }
	xjmp L72
L101:
	.dbline 240
; 		 else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L103
X86:
	.dbline 240
	.dbline 241
; 		 	  source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 242
; 			  }
	xjmp L72
L103:
	.dbline 243
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L105
X87:
	lds R24,_analog_available
	cpi R24,1
	brne L105
X88:
	.dbline 243
	.dbline 244
; 		 	  source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 245
; 			  }
	xjmp L72
L105:
	.dbline 246
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L107
X89:
	.dbline 246
	.dbline 247
; 		 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 248
; 			 }
	xjmp L72
L107:
	.dbline 250
; 		 else
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 251
; 		 break;
	xjmp L72
L109:
	.dbline 254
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
	.dbline 254
	.dbline 255
; 		 	  source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 256
; 			  }
	xjmp L72
L110:
	.dbline 257
; 		 else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L112
X92:
	.dbline 257
	.dbline 258
; 		 	  source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 259
; 			  }
	xjmp L72
L112:
	.dbline 260
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L114
X93:
	lds R24,_analog_available
	cpi R24,1
	brne L114
X94:
	.dbline 260
	.dbline 261
; 		 	  source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 262
; 			  }
	xjmp L72
L114:
	.dbline 263
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L116
X95:
	.dbline 263
	.dbline 264
; 		 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 265
; 			 }
	xjmp L72
L116:
	.dbline 266
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L118
X96:
	.dbline 266
	.dbline 267
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 268
; 			}
	xjmp L72
L118:
	.dbline 270
; 		 else
; 		 	source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 271
; 		 break;
	xjmp L72
L120:
	.dbline 274
; 
; 	 case SDI34:
; 		 if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L121
X97:
	.dbline 274
	.dbline 275
; 		 	  source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 276
; 			  }
	xjmp L72
L121:
	.dbline 277
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L123
X98:
	lds R24,_analog_available
	cpi R24,1
	brne L123
X99:
	.dbline 277
	.dbline 278
; 		 	  source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 279
; 			  }
	xjmp L72
L123:
	.dbline 280
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L125
X100:
	.dbline 280
	.dbline 281
; 		 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 282
; 			 }
	xjmp L72
L125:
	.dbline 283
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L127
X101:
	.dbline 283
	.dbline 284
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 285
; 			}
	xjmp L72
L127:
	.dbline 286
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L129
X102:
	lds R24,_audio_source_max
	cpi R24,5
	brne L129
X103:
	.dbline 286
	.dbline 287
; 		 	  source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 288
; 			  }
	xjmp L72
L129:
	.dbline 290
; 		 else
; 		 	source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 291
; 		 break;
	xjmp L72
L131:
	.dbline 294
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
	.dbline 294
	.dbline 295
; 		 	  source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 296
; 			  }
	xjmp L72
L132:
	.dbline 297
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L134
X106:
	.dbline 297
	.dbline 298
; 		 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 299
; 			 }
	xjmp L72
L134:
	.dbline 300
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L136
X107:
	.dbline 300
	.dbline 301
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 302
; 			}
	xjmp L72
L136:
	.dbline 303
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L138
X108:
	lds R24,_audio_source_max
	cpi R24,5
	brne L138
X109:
	.dbline 303
	.dbline 304
; 		 	  source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 305
; 			  }
	xjmp L72
L138:
	.dbline 306
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L140
X110:
	lds R24,_audio_source_max
	cpi R24,5
	brne L140
X111:
	.dbline 306
	.dbline 307
; 		 	  source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 308
; 			  }
	xjmp L72
L140:
	.dbline 310
; 		 else 
; 		 	source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 311
; 		 break;
	xjmp L72
L73:
	.dbline 314
; 		 
; 	 default:
; 			NOP();
	nop
	.dbline 315
; 			}
	.dbline 316
; 	 }
	xjmp L72
L71:
	.dbline 317
;   else if (mode == MODE5){
	lds R24,_mode
	cpi R24,5
	brne L142
X112:
	.dbline 317
	.dbline 318
;   	 MODE5_SOURCE_INCREMENT();
	xcall _MODE5_SOURCE_INCREMENT
	.dbline 319
; 	 if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L144
X113:
	.dbline 320
; 	 	prologic = NO;		 // IN SETUP 3 PROLOGIC DISABLE IS NO
	clr R2
	sts _prologic,R2
	xjmp L145
L144:
	.dbline 322
; 	 else 
; 	 	prologic = YES;		 
	ldi R24,1
	sts _prologic,R24
L145:
	.dbline 323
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
	.dbline 327
; }
; /*************************************************************/
; void PROCESS_SOURCE_DECREMENT(void)
; {  // ANALOG - ASSIGNS - SDI3/4 - SDI1/2 - AES110 - AES75 - ANALOG
	.dbline 328
;  if (mode != MODE5){
	lds R24,_mode
	cpi R24,5
	brne X174
	xjmp L147
X174:
X120:
	.dbline 328
	.dbline 329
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
	.dbline 331
;  	case ANALOG:
; 		 if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L153
X127:
	.dbline 331
	.dbline 332
; 		 	  source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 333
; 			  }
	xjmp L148
L153:
	.dbline 334
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L155
X128:
	lds R24,_audio_source_max
	cpi R24,5
	brne L155
X129:
	.dbline 334
	.dbline 335
; 		 	  source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 336
; 			  }
	xjmp L148
L155:
	.dbline 337
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L157
X130:
	lds R24,_audio_source_max
	cpi R24,5
	brne L157
X131:
	.dbline 337
	.dbline 338
; 		 	  source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 339
; 			  }
	xjmp L148
L157:
	.dbline 340
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L159
X132:
	.dbline 340
	.dbline 341
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 342
; 			}
	xjmp L148
L159:
	.dbline 343
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L161
X133:
	.dbline 343
	.dbline 344
; 		 	source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 345
; 			}
	xjmp L148
L161:
	.dbline 347
; 		 else
; 		 	 source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 348
; 		 break;
	xjmp L148
L163:
	.dbline 351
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
	.dbline 351
	.dbline 352
; 		 	  source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 353
; 			  }
	xjmp L148
L164:
	.dbline 354
; 		 else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L166
X136:
	.dbline 354
	.dbline 355
; 		 	  source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 356
; 			  }
	xjmp L148
L166:
	.dbline 357
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L168
X137:
	lds R24,_audio_source_max
	cpi R24,5
	brne L168
X138:
	.dbline 357
	.dbline 358
; 		 	  source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 359
; 			  }
	xjmp L148
L168:
	.dbline 360
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L170
X139:
	lds R24,_audio_source_max
	cpi R24,5
	brne L170
X140:
	.dbline 360
	.dbline 361
; 		 	  source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 362
; 			  }
	xjmp L148
L170:
	.dbline 363
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L172
X141:
	.dbline 363
	.dbline 364
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 365
; 			}
	xjmp L148
L172:
	.dbline 367
; 		 else
; 		 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 368
; 		 break;
	xjmp L148
L174:
	.dbline 371
; 	
; 	case AES110:
; 		 if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L175
X142:
	.dbline 371
	.dbline 372
; 		 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 373
; 			 }
	xjmp L148
L175:
	.dbline 374
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L177
X143:
	lds R24,_analog_available
	cpi R24,1
	brne L177
X144:
	.dbline 374
	.dbline 375
; 		 	  source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 376
; 			  }
	xjmp L148
L177:
	.dbline 377
; 		 else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L179
X145:
	.dbline 377
	.dbline 378
; 		 	  source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 379
; 			  }
	xjmp L148
L179:
	.dbline 380
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L181
X146:
	lds R24,_audio_source_max
	cpi R24,5
	brne L181
X147:
	.dbline 380
	.dbline 381
; 		 	  source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 382
; 			  }
	xjmp L148
L181:
	.dbline 383
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L183
X148:
	lds R24,_audio_source_max
	cpi R24,5
	brne L183
X149:
	.dbline 383
	.dbline 384
; 		 	  source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 385
; 			  }
	xjmp L148
L183:
	.dbline 387
; 		 else
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 388
; 		 break;
	xjmp L148
L185:
	.dbline 391
; 
; 	case SDI12:
; 		 if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L186
X150:
	.dbline 391
	.dbline 392
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 393
; 			}
	xjmp L148
L186:
	.dbline 394
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L188
X151:
	.dbline 394
	.dbline 395
; 		 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 396
; 			 }
	xjmp L148
L188:
	.dbline 397
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L190
X152:
	lds R24,_analog_available
	cpi R24,1
	brne L190
X153:
	.dbline 397
	.dbline 398
; 		 	  source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 399
; 			  }
	xjmp L148
L190:
	.dbline 400
; 		 else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L192
X154:
	.dbline 400
	.dbline 401
; 		 	  source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 402
; 			  }
	xjmp L148
L192:
	.dbline 403
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L194
X155:
	lds R24,_audio_source_max
	cpi R24,5
	brne L194
X156:
	.dbline 403
	.dbline 404
; 		 	  source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 405
; 			  }
	xjmp L148
L194:
	.dbline 407
; 		 else
; 		 	source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 408
; 		 break;
	xjmp L148
L196:
	.dbline 411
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
	.dbline 411
	.dbline 412
; 		 	  source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 413
; 			  }
	xjmp L148
L197:
	.dbline 414
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L199
X159:
	.dbline 414
	.dbline 415
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 416
; 			}
	xjmp L148
L199:
	.dbline 417
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L201
X160:
	.dbline 417
	.dbline 418
; 		 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 419
; 			 }
	xjmp L148
L201:
	.dbline 420
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L203
X161:
	lds R24,_analog_available
	cpi R24,1
	brne L203
X162:
	.dbline 420
	.dbline 421
; 		 	  source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 422
; 			  }
	xjmp L148
L203:
	.dbline 423
; 		 else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L205
X163:
	.dbline 423
	.dbline 424
; 		 	  source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 425
; 			  }
	xjmp L148
L205:
	.dbline 427
; 		 else
; 		 	source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 428
; 		 break;
	xjmp L148
L207:
	.dbline 431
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
	.dbline 431
	.dbline 432
; 		 	  source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 433
; 			  }
	xjmp L148
L208:
	.dbline 434
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L210
X166:
	lds R24,_audio_source_max
	cpi R24,5
	brne L210
X167:
	.dbline 434
	.dbline 435
; 		 	  source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 436
; 			  }
	xjmp L148
L210:
	.dbline 437
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L212
X168:
	.dbline 437
	.dbline 438
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 439
; 			}
	xjmp L148
L212:
	.dbline 440
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L214
X169:
	.dbline 440
	.dbline 441
; 		 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 442
; 			 }
	xjmp L148
L214:
	.dbline 443
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L216
X170:
	lds R24,_analog_available
	cpi R24,1
	brne L216
X171:
	.dbline 443
	.dbline 444
; 		 	  source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 445
; 			  }
	xjmp L148
L216:
	.dbline 447
; 		 else 
; 		 	source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 448
; 		 break;
	xjmp L148
L149:
	.dbline 451
; 		 
; 	default:
; 			NOP();
	nop
	.dbline 452
; 			}
	.dbline 453
; 	}
	xjmp L148
L147:
	.dbline 455
; 
;   else if (mode == MODE5){
	lds R24,_mode
	cpi R24,5
	brne L218
X172:
	.dbline 455
	.dbline 456
;   	 MODE5_SOURCE_DECREMENT();
	xcall _MODE5_SOURCE_DECREMENT
	.dbline 457
; 	 if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L220
X173:
	.dbline 458
; 	 	prologic = NO;		 // IN SETUP 3 PROLOGIC DISABLE IS NO
	clr R2
	sts _prologic,R2
	xjmp L221
L220:
	.dbline 460
; 	 else 
; 	 	prologic = YES;		 
	ldi R24,1
	sts _prologic,R24
L221:
	.dbline 461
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
