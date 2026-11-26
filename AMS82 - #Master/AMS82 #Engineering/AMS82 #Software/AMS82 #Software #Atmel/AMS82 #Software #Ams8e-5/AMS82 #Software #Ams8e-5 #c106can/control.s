	.module control.c
	.area text(rom, con, rel)
	.dbfile H:\AMS8\AMS82\Software\Atmel\Ams8e-5\c106can\control.c
	.dbfunc e RETURN_FROM_INPUT_SCREEN _RETURN_FROM_INPUT_SCREEN fV
	.even
_RETURN_FROM_INPUT_SCREEN::
	.dbline -1
	.dbline 70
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
; 
; #define NO							0
; #define YES							1
; 
; /*#define SET1_ANALOG					0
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
; #define SET3_SDI34					14*/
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
	.dbline 71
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
	.dbline 73
;  	case ANALOG:
; 		 if (analog_enabled == NO){
	lds R2,_analog_enabled
	tst R2
	breq X51
	xjmp L3
X51:
X5:
	.dbline 73
	.dbline 74
; 		 	refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 75
; 			screen_display = SOURCE_SCREEN;
	sts _screen_display,R24
	.dbline 76
; 			screen = SOURCE_SCREEN;
	sts _screen,R24
	.dbline 77
; 		 	if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L8
X6:
	.dbline 77
	.dbline 78
; 		 	   source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 79
; 			   }
	xjmp L3
L8:
	.dbline 80
; 		    else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L10
X7:
	.dbline 80
	.dbline 81
; 		 		 source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 82
; 				 }
	xjmp L3
L10:
	.dbline 83
; 		    else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L12
X8:
	lds R24,_audio_source_max
	cpi R24,5
	brne L12
X9:
	.dbline 83
	.dbline 84
; 		 	     source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 85
; 			  	 }
	xjmp L3
L12:
	.dbline 86
; 		    else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L14
X10:
	lds R24,_audio_source_max
	cpi R24,5
	brne L14
X11:
	.dbline 86
	.dbline 87
; 		 	  	 source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 88
; 			  	 }
	xjmp L3
L14:
	.dbline 89
; 		    else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	breq X52
	xjmp L3
X52:
X12:
	.dbline 89
	.dbline 90
; 		 	  	 source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 91
; 			  	 }
	.dbline 92
; 			}
	.dbline 93
; 		 break;
	xjmp L3
L18:
	.dbline 96
; 
; 	case AES75:
; 		 if (aes75_enabled == NO){
	lds R2,_aes75_enabled
	tst R2
	breq X53
	xjmp L3
X53:
X13:
	.dbline 96
	.dbline 97
; 		 	refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 98
; 			screen_display = SOURCE_SCREEN;
	sts _screen_display,R24
	.dbline 99
; 			screen = SOURCE_SCREEN;
	sts _screen,R24
	.dbline 100
; 		 	if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L21
X14:
	.dbline 100
	.dbline 101
; 		 	   source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 102
; 			   }
	xjmp L3
L21:
	.dbline 103
; 		    else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L23
X15:
	lds R24,_audio_source_max
	cpi R24,5
	brne L23
X16:
	.dbline 103
	.dbline 104
; 		 	  	 source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 105
; 			  	 }
	xjmp L3
L23:
	.dbline 106
; 		    else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L25
X17:
	lds R24,_audio_source_max
	cpi R24,5
	brne L25
X18:
	.dbline 106
	.dbline 107
; 		 	  	 source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 108
; 			  	 }
	xjmp L3
L25:
	.dbline 109
; 		    else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L27
X19:
	.dbline 109
	.dbline 110
; 		 	  	 source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 111
; 			  	 }
	xjmp L3
L27:
	.dbline 112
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
	.dbline 112
	.dbline 113
; 		 	  	 source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 114
; 			  	 }
	.dbline 115
; 		    }
	.dbline 116
; 		 break;
	xjmp L3
L31:
	.dbline 119
; 	
; 	case AES110:
; 		 if (aes110_enabled == NO){
	lds R2,_aes110_enabled
	tst R2
	breq X56
	xjmp L3
X56:
X22:
	.dbline 119
	.dbline 120
; 		 	refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 121
; 			screen_display = SOURCE_SCREEN;
	sts _screen_display,R24
	.dbline 122
; 			screen = SOURCE_SCREEN;
	sts _screen,R24
	.dbline 123
; 		 	if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L34
X23:
	lds R24,_audio_source_max
	cpi R24,5
	brne L34
X24:
	.dbline 123
	.dbline 124
; 		 	   source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 125
; 			   }
	xjmp L3
L34:
	.dbline 126
; 		    else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L36
X25:
	lds R24,_audio_source_max
	cpi R24,5
	brne L36
X26:
	.dbline 126
	.dbline 127
; 		 	  	 source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 128
; 			  	 }
	xjmp L3
L36:
	.dbline 129
; 		    else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L38
X27:
	.dbline 129
	.dbline 130
; 		 	  	 source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 131
; 			  	 }
	xjmp L3
L38:
	.dbline 132
; 		    else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L40
X28:
	lds R24,_analog_available
	cpi R24,1
	brne L40
X29:
	.dbline 132
	.dbline 133
; 		 	  	 source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 134
; 			  	 }
	xjmp L3
L40:
	.dbline 135
; 		    else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	breq X57
	xjmp L3
X57:
X30:
	.dbline 135
	.dbline 136
; 		 	 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 137
; 			 	 }
	.dbline 138
; 		 	}
	.dbline 139
; 		 break;
	xjmp L3
L44:
	.dbline 142
; 
; 	case SDI12:
; 		 if (sdi12_enabled == NO){
	lds R2,_sdi12_enabled
	tst R2
	breq X58
	xjmp L3
X58:
X31:
	.dbline 142
	.dbline 143
; 		 	refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 144
; 			screen_display = SOURCE_SCREEN;
	sts _screen_display,R24
	.dbline 145
; 			screen = SOURCE_SCREEN;
	sts _screen,R24
	.dbline 146
; 		 	if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L47
X32:
	lds R24,_audio_source_max
	cpi R24,5
	brne L47
X33:
	.dbline 146
	.dbline 147
; 		 	   source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 148
; 			   }
	xjmp L3
L47:
	.dbline 149
; 		    else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L49
X34:
	.dbline 149
	.dbline 150
; 		 	  	 source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 151
; 			  	 }
	xjmp L3
L49:
	.dbline 152
; 		    else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L51
X35:
	lds R24,_analog_available
	cpi R24,1
	brne L51
X36:
	.dbline 152
	.dbline 153
; 		 	  	 source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 154
; 			  	 }
	xjmp L3
L51:
	.dbline 155
; 		    else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L53
X37:
	.dbline 155
	.dbline 156
; 		 	 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 157
; 			 	 }
	xjmp L3
L53:
	.dbline 158
; 		    else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	breq X59
	xjmp L3
X59:
X38:
	.dbline 158
	.dbline 159
; 		 		 source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 160
; 				 }
	.dbline 161
; 		    }
	.dbline 162
; 		 break;
	xjmp L3
L57:
	.dbline 165
; 
; 	case SDI34:
; 		 if (sdi34_enabled == NO){
	lds R2,_sdi34_enabled
	tst R2
	brne L3
X39:
	.dbline 165
	.dbline 166
; 		 	refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 167
; 			screen_display = SOURCE_SCREEN;
	sts _screen_display,R24
	.dbline 168
; 			screen = SOURCE_SCREEN;
	sts _screen,R24
	.dbline 169
; 		 	if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L60
X40:
	.dbline 169
	.dbline 170
; 		 	   source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 171
; 			   }
	xjmp L3
L60:
	.dbline 172
; 		 	else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L62
X41:
	lds R24,_analog_available
	cpi R24,1
	brne L62
X42:
	.dbline 172
	.dbline 173
; 		 	  	 source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 174
; 			  	 }
	xjmp L3
L62:
	.dbline 175
; 		    else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L64
X43:
	.dbline 175
	.dbline 176
; 		 	 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 177
; 			 	 }
	xjmp L3
L64:
	.dbline 178
; 		    else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L66
X44:
	.dbline 178
	.dbline 179
; 		 		 source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 180
; 				 }
	xjmp L3
L66:
	.dbline 181
; 		    else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L3
X45:
	lds R24,_audio_source_max
	cpi R24,5
	brne L3
X46:
	.dbline 181
	.dbline 182
; 		 	  	 source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 183
; 			  	 }
	.dbline 184
; 		 	}
	.dbline 185
; 		 break;
	xjmp L3
L2:
	.dbline 188
; 
; 	default:
; 			NOP();
	nop
	.dbline 189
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
	.dbline 194
; }
; 
; /***************************************************************/
; void PROCESS_SOURCE_INCREMENT(void)
; {  // ANALOG - AES75 - AES110 - SDI1/2 - SDI3/4 - ASSIGNS - ANALOG
	.dbline 195
;  if (mode != MODE5){
	lds R24,_mode
	cpi R24,5
	brne X114
	xjmp L71
X114:
X60:
	.dbline 195
	.dbline 196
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
	.dbline 198
;  	 case ANALOG:
; 		 if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L77
X67:
	.dbline 198
	.dbline 199
; 		 	source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 200
; 			}
	xjmp L72
L77:
	.dbline 201
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L79
X68:
	.dbline 201
	.dbline 202
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 203
; 			}
	xjmp L72
L79:
	.dbline 204
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L81
X69:
	lds R24,_audio_source_max
	cpi R24,5
	brne L81
X70:
	.dbline 204
	.dbline 205
; 		 	  source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 206
; 			  }
	xjmp L72
L81:
	.dbline 207
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L83
X71:
	lds R24,_audio_source_max
	cpi R24,5
	brne L83
X72:
	.dbline 207
	.dbline 208
; 		 	  source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 209
; 			  }
	xjmp L72
L83:
	.dbline 210
; 		 else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L85
X73:
	.dbline 210
	.dbline 211
; 		 	  source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 212
; 			  }
	xjmp L72
L85:
	.dbline 214
; 		 else
; 		 	 source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 215
; 		 break;
	xjmp L72
L87:
	.dbline 218
; 
; 	 case AES75:
; 		 if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L88
X74:
	.dbline 218
	.dbline 219
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 220
; 			}
	xjmp L72
L88:
	.dbline 221
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L90
X75:
	lds R24,_audio_source_max
	cpi R24,5
	brne L90
X76:
	.dbline 221
	.dbline 222
; 		 	  source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 223
; 			  }
	xjmp L72
L90:
	.dbline 224
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L92
X77:
	lds R24,_audio_source_max
	cpi R24,5
	brne L92
X78:
	.dbline 224
	.dbline 225
; 		 	  source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 226
; 			  }
	xjmp L72
L92:
	.dbline 227
; 		 else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L94
X79:
	.dbline 227
	.dbline 228
; 		 	  source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 229
; 			  }
	xjmp L72
L94:
	.dbline 230
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L96
X80:
	lds R24,_analog_available
	cpi R24,1
	brne L96
X81:
	.dbline 230
	.dbline 231
; 		 	  source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 232
; 			  }
	xjmp L72
L96:
	.dbline 234
; 		 else
; 		 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 235
; 		 break;
	xjmp L72
L98:
	.dbline 238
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
	.dbline 238
	.dbline 239
; 		 	  source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 240
; 			  }
	xjmp L72
L99:
	.dbline 241
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L101
X84:
	lds R24,_audio_source_max
	cpi R24,5
	brne L101
X85:
	.dbline 241
	.dbline 242
; 		 	  source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 243
; 			  }
	xjmp L72
L101:
	.dbline 244
; 		 else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L103
X86:
	.dbline 244
	.dbline 245
; 		 	  source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 246
; 			  }
	xjmp L72
L103:
	.dbline 247
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L105
X87:
	lds R24,_analog_available
	cpi R24,1
	brne L105
X88:
	.dbline 247
	.dbline 248
; 		 	  source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 249
; 			  }
	xjmp L72
L105:
	.dbline 250
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L107
X89:
	.dbline 250
	.dbline 251
; 		 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 252
; 			 }
	xjmp L72
L107:
	.dbline 254
; 		 else
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 255
; 		 break;
	xjmp L72
L109:
	.dbline 258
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
	.dbline 258
	.dbline 259
; 		 	  source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 260
; 			  }
	xjmp L72
L110:
	.dbline 261
; 		 else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L112
X92:
	.dbline 261
	.dbline 262
; 		 	  source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 263
; 			  }
	xjmp L72
L112:
	.dbline 264
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L114
X93:
	lds R24,_analog_available
	cpi R24,1
	brne L114
X94:
	.dbline 264
	.dbline 265
; 		 	  source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 266
; 			  }
	xjmp L72
L114:
	.dbline 267
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L116
X95:
	.dbline 267
	.dbline 268
; 		 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 269
; 			 }
	xjmp L72
L116:
	.dbline 270
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L118
X96:
	.dbline 270
	.dbline 271
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 272
; 			}
	xjmp L72
L118:
	.dbline 274
; 		 else
; 		 	source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 275
; 		 break;
	xjmp L72
L120:
	.dbline 278
; 
; 	 case SDI34:
; 		 if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L121
X97:
	.dbline 278
	.dbline 279
; 		 	  source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 280
; 			  }
	xjmp L72
L121:
	.dbline 281
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L123
X98:
	lds R24,_analog_available
	cpi R24,1
	brne L123
X99:
	.dbline 281
	.dbline 282
; 		 	  source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 283
; 			  }
	xjmp L72
L123:
	.dbline 284
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L125
X100:
	.dbline 284
	.dbline 285
; 		 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 286
; 			 }
	xjmp L72
L125:
	.dbline 287
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L127
X101:
	.dbline 287
	.dbline 288
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 289
; 			}
	xjmp L72
L127:
	.dbline 290
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L129
X102:
	lds R24,_audio_source_max
	cpi R24,5
	brne L129
X103:
	.dbline 290
	.dbline 291
; 		 	  source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 292
; 			  }
	xjmp L72
L129:
	.dbline 294
; 		 else
; 		 	source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 295
; 		 break;
	xjmp L72
L131:
	.dbline 298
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
	.dbline 298
	.dbline 299
; 		 	  source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 300
; 			  }
	xjmp L72
L132:
	.dbline 301
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L134
X106:
	.dbline 301
	.dbline 302
; 		 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 303
; 			 }
	xjmp L72
L134:
	.dbline 304
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L136
X107:
	.dbline 304
	.dbline 305
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 306
; 			}
	xjmp L72
L136:
	.dbline 307
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L138
X108:
	lds R24,_audio_source_max
	cpi R24,5
	brne L138
X109:
	.dbline 307
	.dbline 308
; 		 	  source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 309
; 			  }
	xjmp L72
L138:
	.dbline 310
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L140
X110:
	lds R24,_audio_source_max
	cpi R24,5
	brne L140
X111:
	.dbline 310
	.dbline 311
; 		 	  source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 312
; 			  }
	xjmp L72
L140:
	.dbline 314
; 		 else 
; 		 	source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 315
; 		 break;
	xjmp L72
L73:
	.dbline 318
; 		 
; 	 default:
; 			NOP();
	nop
	.dbline 319
; 			}
	.dbline 320
; 	 }
	xjmp L72
L71:
	.dbline 321
;   else if (mode == MODE5){
	lds R24,_mode
	cpi R24,5
	brne L142
X112:
	.dbline 321
	.dbline 322
;   	 MODE5_SOURCE_INCREMENT();
	xcall _MODE5_SOURCE_INCREMENT
	.dbline 323
; 	 if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L144
X113:
	.dbline 324
; 	 	prologic = NO;		 // IN SETUP 3 PROLOGIC DISABLE IS NO
	clr R2
	sts _prologic,R2
	xjmp L145
L144:
	.dbline 326
; 	 else 
; 	 	prologic = YES;		 
	ldi R24,1
	sts _prologic,R24
L145:
	.dbline 327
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
	.dbline 331
; }
; /*************************************************************/
; void PROCESS_SOURCE_DECREMENT(void)
; {  // ANALOG - ASSIGNS - SDI3/4 - SDI1/2 - AES110 - AES75 - ANALOG
	.dbline 332
;  if (mode != MODE5){
	lds R24,_mode
	cpi R24,5
	brne X174
	xjmp L147
X174:
X120:
	.dbline 332
	.dbline 333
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
	.dbline 335
;  	case ANALOG:
; 		 if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L153
X127:
	.dbline 335
	.dbline 336
; 		 	  source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 337
; 			  }
	xjmp L148
L153:
	.dbline 338
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L155
X128:
	lds R24,_audio_source_max
	cpi R24,5
	brne L155
X129:
	.dbline 338
	.dbline 339
; 		 	  source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 340
; 			  }
	xjmp L148
L155:
	.dbline 341
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L157
X130:
	lds R24,_audio_source_max
	cpi R24,5
	brne L157
X131:
	.dbline 341
	.dbline 342
; 		 	  source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 343
; 			  }
	xjmp L148
L157:
	.dbline 344
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L159
X132:
	.dbline 344
	.dbline 345
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 346
; 			}
	xjmp L148
L159:
	.dbline 347
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L161
X133:
	.dbline 347
	.dbline 348
; 		 	source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 349
; 			}
	xjmp L148
L161:
	.dbline 351
; 		 else
; 		 	 source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 352
; 		 break;
	xjmp L148
L163:
	.dbline 355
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
	.dbline 355
	.dbline 356
; 		 	  source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 357
; 			  }
	xjmp L148
L164:
	.dbline 358
; 		 else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L166
X136:
	.dbline 358
	.dbline 359
; 		 	  source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 360
; 			  }
	xjmp L148
L166:
	.dbline 361
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L168
X137:
	lds R24,_audio_source_max
	cpi R24,5
	brne L168
X138:
	.dbline 361
	.dbline 362
; 		 	  source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 363
; 			  }
	xjmp L148
L168:
	.dbline 364
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L170
X139:
	lds R24,_audio_source_max
	cpi R24,5
	brne L170
X140:
	.dbline 364
	.dbline 365
; 		 	  source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 366
; 			  }
	xjmp L148
L170:
	.dbline 367
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L172
X141:
	.dbline 367
	.dbline 368
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 369
; 			}
	xjmp L148
L172:
	.dbline 371
; 		 else
; 		 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 372
; 		 break;
	xjmp L148
L174:
	.dbline 375
; 	
; 	case AES110:
; 		 if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L175
X142:
	.dbline 375
	.dbline 376
; 		 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 377
; 			 }
	xjmp L148
L175:
	.dbline 378
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L177
X143:
	lds R24,_analog_available
	cpi R24,1
	brne L177
X144:
	.dbline 378
	.dbline 379
; 		 	  source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 380
; 			  }
	xjmp L148
L177:
	.dbline 381
; 		 else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L179
X145:
	.dbline 381
	.dbline 382
; 		 	  source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 383
; 			  }
	xjmp L148
L179:
	.dbline 384
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L181
X146:
	lds R24,_audio_source_max
	cpi R24,5
	brne L181
X147:
	.dbline 384
	.dbline 385
; 		 	  source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 386
; 			  }
	xjmp L148
L181:
	.dbline 387
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L183
X148:
	lds R24,_audio_source_max
	cpi R24,5
	brne L183
X149:
	.dbline 387
	.dbline 388
; 		 	  source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 389
; 			  }
	xjmp L148
L183:
	.dbline 391
; 		 else
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 392
; 		 break;
	xjmp L148
L185:
	.dbline 395
; 
; 	case SDI12:
; 		 if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L186
X150:
	.dbline 395
	.dbline 396
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 397
; 			}
	xjmp L148
L186:
	.dbline 398
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L188
X151:
	.dbline 398
	.dbline 399
; 		 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 400
; 			 }
	xjmp L148
L188:
	.dbline 401
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L190
X152:
	lds R24,_analog_available
	cpi R24,1
	brne L190
X153:
	.dbline 401
	.dbline 402
; 		 	  source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 403
; 			  }
	xjmp L148
L190:
	.dbline 404
; 		 else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L192
X154:
	.dbline 404
	.dbline 405
; 		 	  source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 406
; 			  }
	xjmp L148
L192:
	.dbline 407
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L194
X155:
	lds R24,_audio_source_max
	cpi R24,5
	brne L194
X156:
	.dbline 407
	.dbline 408
; 		 	  source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 409
; 			  }
	xjmp L148
L194:
	.dbline 411
; 		 else
; 		 	source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 412
; 		 break;
	xjmp L148
L196:
	.dbline 415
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
	.dbline 415
	.dbline 416
; 		 	  source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 417
; 			  }
	xjmp L148
L197:
	.dbline 418
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L199
X159:
	.dbline 418
	.dbline 419
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 420
; 			}
	xjmp L148
L199:
	.dbline 421
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L201
X160:
	.dbline 421
	.dbline 422
; 		 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 423
; 			 }
	xjmp L148
L201:
	.dbline 424
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L203
X161:
	lds R24,_analog_available
	cpi R24,1
	brne L203
X162:
	.dbline 424
	.dbline 425
; 		 	  source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 426
; 			  }
	xjmp L148
L203:
	.dbline 427
; 		 else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L205
X163:
	.dbline 427
	.dbline 428
; 		 	  source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 429
; 			  }
	xjmp L148
L205:
	.dbline 431
; 		 else
; 		 	source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 432
; 		 break;
	xjmp L148
L207:
	.dbline 435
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
	.dbline 435
	.dbline 436
; 		 	  source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 437
; 			  }
	xjmp L148
L208:
	.dbline 438
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L210
X166:
	lds R24,_audio_source_max
	cpi R24,5
	brne L210
X167:
	.dbline 438
	.dbline 439
; 		 	  source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 440
; 			  }
	xjmp L148
L210:
	.dbline 441
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L212
X168:
	.dbline 441
	.dbline 442
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 443
; 			}
	xjmp L148
L212:
	.dbline 444
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L214
X169:
	.dbline 444
	.dbline 445
; 		 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 446
; 			 }
	xjmp L148
L214:
	.dbline 447
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L216
X170:
	lds R24,_analog_available
	cpi R24,1
	brne L216
X171:
	.dbline 447
	.dbline 448
; 		 	  source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 449
; 			  }
	xjmp L148
L216:
	.dbline 451
; 		 else 
; 		 	source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 452
; 		 break;
	xjmp L148
L149:
	.dbline 455
; 		 
; 	default:
; 			NOP();
	nop
	.dbline 456
; 			}
	.dbline 457
; 	}
	xjmp L148
L147:
	.dbline 459
; 
;   else if (mode == MODE5){
	lds R24,_mode
	cpi R24,5
	brne L218
X172:
	.dbline 459
	.dbline 460
;   	 MODE5_SOURCE_DECREMENT();
	xcall _MODE5_SOURCE_DECREMENT
	.dbline 461
; 	 if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L220
X173:
	.dbline 462
; 	 	prologic = NO;		 // IN SETUP 3 PROLOGIC DISABLE IS NO
	clr R2
	sts _prologic,R2
	xjmp L221
L220:
	.dbline 464
; 	 else 
; 	 	prologic = YES;		 
	ldi R24,1
	sts _prologic,R24
L221:
	.dbline 465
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
