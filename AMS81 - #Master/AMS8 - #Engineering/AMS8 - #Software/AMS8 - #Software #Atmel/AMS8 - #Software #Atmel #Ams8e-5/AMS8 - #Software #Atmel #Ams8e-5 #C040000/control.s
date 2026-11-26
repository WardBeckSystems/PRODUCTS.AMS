	.module control.c
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\AMS81-mode-6\06AC0000\ATMELF~1\C040000\control.c
	.dbfunc e RETURN_FROM_INPUT_SCREEN _RETURN_FROM_INPUT_SCREEN fV
	.even
_RETURN_FROM_INPUT_SCREEN::
	.dbline -1
	.dbline 27
; #include "common.h"
; 
; extern unsigned char source;
; extern unsigned char aes75_enabled, aes110_enabled, analog_enabled;
; extern unsigned char sdi12_enabled, sdi34_enabled;
; extern unsigned char sdi56_enabled, sdi78_enabled; //Ali-Add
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
; //Ali-Rem {  // ANALOG - AES75 - AES110 - SDI1/2 - SDI3/4 - ASSIGNS - ANALOG
; {  // ANALOG - AES75 - AES110 - SDI1/2 - SDI3/4 - SDI5/6 - SDI7/8 - ASSIGNS - ANALOG //Ali-Add
	.dbline 28
;  switch(source){
	lds R16,_source
	clr R17
	cpi R16,1
	ldi R30,0
	cpc R17,R30
	brne X93
	xjmp L22
X93:
X0:
	cpi R16,2
	ldi R30,0
	cpc R17,R30
	brne X94
	xjmp L39
X94:
X1:
	cpi R16,3
	ldi R30,0
	cpc R17,R30
	breq L5
X2:
	cpi R16,4
	ldi R30,0
	cpc R17,R30
	brne X95
	xjmp L56
X95:
X3:
	cpi R16,5
	ldi R30,0
	cpc R17,R30
	brne X96
	xjmp L73
X96:
X4:
	cpi R16,6
	ldi R30,0
	cpc R17,R30
	brne X97
	xjmp L90
X97:
X5:
	cpi R16,7
	ldi R30,0
	cpc R17,R30
	brne X98
	xjmp L107
X98:
X6:
	xjmp L2
L5:
	.dbline 30
;  	case ANALOG:
; 		 if (analog_enabled == NO){
	lds R2,_analog_enabled
	tst R2
	breq X99
	xjmp L3
X99:
X7:
	.dbline 30
	.dbline 31
; 		 	refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 32
; 			screen_display = SOURCE_SCREEN;
	sts _screen_display,R24
	.dbline 33
; 			screen = SOURCE_SCREEN;
	sts _screen,R24
	.dbline 34
; 		 	if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L8
X8:
	.dbline 34
	.dbline 35
; 		 	   source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 36
; 			   }
	xjmp L3
L8:
	.dbline 37
; 		    else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L10
X9:
	.dbline 37
	.dbline 38
; 		 		 source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 39
; 				 }
	xjmp L3
L10:
	.dbline 41
; //Ali-Rem		    else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
; 		    else if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L12
X10:
	lds R24,_audio_source_max
	cpi R24,7
	brne L12
X11:
	.dbline 41
	.dbline 42
; 		 	     source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 43
; 			  	 }
	xjmp L3
L12:
	.dbline 45
; //Ali-Rem		    else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
; 		    else if ((sdi34_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L14
X12:
	lds R24,_audio_source_max
	cpi R24,7
	brne L14
X13:
	.dbline 45
	.dbline 46
; 		 	  	 source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 47
; 			  	 }
	xjmp L3
L14:
	.dbline 49
; //Ali-Add Start
; 		    else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L16
X14:
	lds R24,_audio_source_max
	cpi R24,7
	brne L16
X15:
	.dbline 49
	.dbline 50
; 		 	  	 source = SDI56;
	ldi R24,6
	sts _source,R24
	.dbline 51
; 			  	 }
	xjmp L3
L16:
	.dbline 52
; 		    else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L18
X16:
	lds R24,_audio_source_max
	cpi R24,7
	brne L18
X17:
	.dbline 52
	.dbline 53
; 		 	  	 source = SDI78;
	ldi R24,7
	sts _source,R24
	.dbline 54
; 			  	 }
	xjmp L3
L18:
	.dbline 56
; //Ali-Add End
; 		    else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	breq X100
	xjmp L3
X100:
X18:
	.dbline 56
	.dbline 57
; 		 	  	 source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 58
; 			  	 }
	.dbline 59
; 			}
	.dbline 60
; 		 break;
	xjmp L3
L22:
	.dbline 63
; 
; 	case AES75:
; 		 if (aes75_enabled == NO){
	lds R2,_aes75_enabled
	tst R2
	breq X101
	xjmp L3
X101:
X19:
	.dbline 63
	.dbline 64
; 		 	refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 65
; 			screen_display = SOURCE_SCREEN;
	sts _screen_display,R24
	.dbline 66
; 			screen = SOURCE_SCREEN;
	sts _screen,R24
	.dbline 67
; 		 	if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L25
X20:
	.dbline 67
	.dbline 68
; 		 	   source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 69
; 			   }
	xjmp L3
L25:
	.dbline 71
; //Ali-Rem		    else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
; 		    else if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L27
X21:
	lds R24,_audio_source_max
	cpi R24,7
	brne L27
X22:
	.dbline 71
	.dbline 72
; 		 	  	 source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 73
; 			  	 }
	xjmp L3
L27:
	.dbline 75
; //Ali-Rem		    else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
; 		    else if ((sdi34_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L29
X23:
	lds R24,_audio_source_max
	cpi R24,7
	brne L29
X24:
	.dbline 75
	.dbline 76
; 		 	  	 source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 77
; 			  	 }
	xjmp L3
L29:
	.dbline 79
; //Ali-Add Start
; 		    else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L31
X25:
	lds R24,_audio_source_max
	cpi R24,7
	brne L31
X26:
	.dbline 79
	.dbline 80
; 		 	  	 source = SDI56;
	ldi R24,6
	sts _source,R24
	.dbline 81
; 			  	 }
	xjmp L3
L31:
	.dbline 82
; 		    else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L33
X27:
	lds R24,_audio_source_max
	cpi R24,7
	brne L33
X28:
	.dbline 82
	.dbline 83
; 		 	  	 source = SDI78;
	ldi R24,7
	sts _source,R24
	.dbline 84
; 			  	 }
	xjmp L3
L33:
	.dbline 86
; //Ali-Add End
; 		    else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L35
X29:
	.dbline 86
	.dbline 87
; 		 	  	 source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 88
; 			  	 }
	xjmp L3
L35:
	.dbline 89
; 		    else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	breq X102
	xjmp L3
X102:
X30:
	lds R24,_analog_available
	cpi R24,1
	breq X103
	xjmp L3
X103:
X31:
	.dbline 89
	.dbline 90
; 		 	  	 source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 91
; 			  	 }
	.dbline 92
; 		    }
	.dbline 93
; 		 break;
	xjmp L3
L39:
	.dbline 96
; 	
; 	case AES110:
; 		 if (aes110_enabled == NO){
	lds R2,_aes110_enabled
	tst R2
	breq X104
	xjmp L3
X104:
X32:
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
	.dbline 101
; //Ali-Rem		 	if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
; 		 	if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L42
X33:
	lds R24,_audio_source_max
	cpi R24,7
	brne L42
X34:
	.dbline 101
	.dbline 102
; 		 	   source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 103
; 			   }
	xjmp L3
L42:
	.dbline 105
; //Ali-Rem		    else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
; 		    else if ((sdi34_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L44
X35:
	lds R24,_audio_source_max
	cpi R24,7
	brne L44
X36:
	.dbline 105
	.dbline 106
; 		 	  	 source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 107
; 			  	 }
	xjmp L3
L44:
	.dbline 109
; //Ali-Add Start
; 		    else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L46
X37:
	lds R24,_audio_source_max
	cpi R24,7
	brne L46
X38:
	.dbline 109
	.dbline 110
; 		 	  	 source = SDI56;
	ldi R24,6
	sts _source,R24
	.dbline 111
; 			  	 }
	xjmp L3
L46:
	.dbline 112
; 		    else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L48
X39:
	lds R24,_audio_source_max
	cpi R24,7
	brne L48
X40:
	.dbline 112
	.dbline 113
; 		 	  	 source = SDI78;
	ldi R24,7
	sts _source,R24
	.dbline 114
; 			  	 }
	xjmp L3
L48:
	.dbline 116
; //Ali-Add End
; 		    else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L50
X41:
	.dbline 116
	.dbline 117
; 		 	  	 source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 118
; 			  	 }
	xjmp L3
L50:
	.dbline 119
; 		    else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L52
X42:
	lds R24,_analog_available
	cpi R24,1
	brne L52
X43:
	.dbline 119
	.dbline 120
; 		 	  	 source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 121
; 			  	 }
	xjmp L3
L52:
	.dbline 122
; 		    else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	breq X105
	xjmp L3
X105:
X44:
	.dbline 122
	.dbline 123
; 		 	 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 124
; 			 	 }
	.dbline 125
; 		 	}
	.dbline 126
; 		 break;
	xjmp L3
L56:
	.dbline 129
; 
; 	case SDI12:
; 		 if (sdi12_enabled == NO){
	lds R2,_sdi12_enabled
	tst R2
	breq X106
	xjmp L3
X106:
X45:
	.dbline 129
	.dbline 130
; 		 	refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 131
; 			screen_display = SOURCE_SCREEN;
	sts _screen_display,R24
	.dbline 132
; 			screen = SOURCE_SCREEN;
	sts _screen,R24
	.dbline 134
; //Ali-Rem		 	if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
; 		 	if ((sdi34_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L59
X46:
	lds R24,_audio_source_max
	cpi R24,7
	brne L59
X47:
	.dbline 134
	.dbline 135
; 		 	   source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 136
; 			   }
	xjmp L3
L59:
	.dbline 138
; //Ali-Add Start
; 		    else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L61
X48:
	lds R24,_audio_source_max
	cpi R24,7
	brne L61
X49:
	.dbline 138
	.dbline 139
; 		 	  	 source = SDI56;
	ldi R24,6
	sts _source,R24
	.dbline 140
; 			  	 }
	xjmp L3
L61:
	.dbline 141
; 		    else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L63
X50:
	lds R24,_audio_source_max
	cpi R24,7
	brne L63
X51:
	.dbline 141
	.dbline 142
; 		 	  	 source = SDI78;
	ldi R24,7
	sts _source,R24
	.dbline 143
; 			  	 }
	xjmp L3
L63:
	.dbline 145
; //Ali-Add End
; 		    else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L65
X52:
	.dbline 145
	.dbline 146
; 		 	  	 source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 147
; 			  	 }
	xjmp L3
L65:
	.dbline 148
; 		    else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L67
X53:
	lds R24,_analog_available
	cpi R24,1
	brne L67
X54:
	.dbline 148
	.dbline 149
; 		 	  	 source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 150
; 			  	 }
	xjmp L3
L67:
	.dbline 151
; 		    else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L69
X55:
	.dbline 151
	.dbline 152
; 		 	 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 153
; 			 	 }
	xjmp L3
L69:
	.dbline 154
; 		    else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	breq X107
	xjmp L3
X107:
X56:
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
L73:
	.dbline 161
; 
; 	case SDI34:
; 		 if (sdi34_enabled == NO){
	lds R2,_sdi34_enabled
	tst R2
	breq X108
	xjmp L3
X108:
X57:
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
	.dbline 166
; //Ali-Add Start
; 		    if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L76
X58:
	lds R24,_audio_source_max
	cpi R24,7
	brne L76
X59:
	.dbline 166
	.dbline 167
; 		 	  	 source = SDI56;
	ldi R24,6
	sts _source,R24
	.dbline 168
; 			  	 }
	xjmp L3
L76:
	.dbline 169
; 		    else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L78
X60:
	lds R24,_audio_source_max
	cpi R24,7
	brne L78
X61:
	.dbline 169
	.dbline 170
; 		 	  	 source = SDI78;
	ldi R24,7
	sts _source,R24
	.dbline 171
; 			  	 }
	xjmp L3
L78:
	.dbline 174
; //Ali-Add End
; //Ali-Rem		 	if (audio_source_min == ASSIGNS){
; 		 	else if (audio_source_min == ASSIGNS){ //Ali-Add
	lds R2,_audio_source_min
	tst R2
	brne L80
X62:
	.dbline 174
	.dbline 175
; 		 	   source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 176
; 			   }
	xjmp L3
L80:
	.dbline 177
; 		 	else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L82
X63:
	lds R24,_analog_available
	cpi R24,1
	brne L82
X64:
	.dbline 177
	.dbline 178
; 		 	  	 source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 179
; 			  	 }
	xjmp L3
L82:
	.dbline 180
; 		    else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L84
X65:
	.dbline 180
	.dbline 181
; 		 	 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 182
; 			 	 }
	xjmp L3
L84:
	.dbline 183
; 		    else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L86
X66:
	.dbline 183
	.dbline 184
; 		 		 source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 185
; 				 }
	xjmp L3
L86:
	.dbline 187
; //Ali-Rem		    else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
; 		    else if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
	lds R24,_sdi12_enabled
	cpi R24,1
	breq X109
	xjmp L3
X109:
X67:
	lds R24,_audio_source_max
	cpi R24,7
	breq X110
	xjmp L3
X110:
X68:
	.dbline 187
	.dbline 188
; 		 	  	 source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 189
; 			  	 }
	.dbline 190
; 		 	}
	.dbline 191
; 		 break;
	xjmp L3
L90:
	.dbline 195
; 
; //Ali-Add Start
; 	case SDI56:
; 		 if (sdi56_enabled == NO){
	lds R2,_sdi56_enabled
	tst R2
	breq X111
	xjmp L3
X111:
X69:
	.dbline 195
	.dbline 196
; 		 	refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 197
; 			screen_display = SOURCE_SCREEN;
	sts _screen_display,R24
	.dbline 198
; 			screen = SOURCE_SCREEN;
	sts _screen,R24
	.dbline 199
; 		    if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L93
X70:
	lds R24,_audio_source_max
	cpi R24,7
	brne L93
X71:
	.dbline 199
	.dbline 200
; 		 	  	 source = SDI78;
	ldi R24,7
	sts _source,R24
	.dbline 201
; 			  	 }
	xjmp L3
L93:
	.dbline 202
; 		 	else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L95
X72:
	.dbline 202
	.dbline 203
; 		 	   source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 204
; 			   }
	xjmp L3
L95:
	.dbline 205
; 		 	else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L97
X73:
	lds R24,_analog_available
	cpi R24,1
	brne L97
X74:
	.dbline 205
	.dbline 206
; 		 	  	 source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 207
; 			  	 }
	xjmp L3
L97:
	.dbline 208
; 		    else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L99
X75:
	.dbline 208
	.dbline 209
; 		 	 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 210
; 			 	 }
	xjmp L3
L99:
	.dbline 211
; 		    else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L101
X76:
	.dbline 211
	.dbline 212
; 		 		 source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 213
; 				 }
	xjmp L3
L101:
	.dbline 214
; 		    else if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L103
X77:
	lds R24,_audio_source_max
	cpi R24,7
	brne L103
X78:
	.dbline 214
	.dbline 215
; 		 	  	 source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 216
; 			  	 }
	xjmp L3
L103:
	.dbline 217
; 		    else if ((sdi34_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi34_enabled
	cpi R24,1
	breq X112
	xjmp L3
X112:
X79:
	lds R24,_audio_source_max
	cpi R24,7
	breq X113
	xjmp L3
X113:
X80:
	.dbline 217
	.dbline 218
; 		 	  	 source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 219
; 			  	 }
	.dbline 220
; 		 	}
	.dbline 221
; 		 break;
	xjmp L3
L107:
	.dbline 224
; 
; 	case SDI78:
; 		 if (sdi78_enabled == NO){
	lds R2,_sdi78_enabled
	tst R2
	breq X114
	xjmp L3
X114:
X81:
	.dbline 224
	.dbline 225
; 		 	refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 226
; 			screen_display = SOURCE_SCREEN;
	sts _screen_display,R24
	.dbline 227
; 			screen = SOURCE_SCREEN;
	sts _screen,R24
	.dbline 228
; 		 	if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L110
X82:
	.dbline 228
	.dbline 229
; 		 	   source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 230
; 			   }
	xjmp L3
L110:
	.dbline 231
; 		 	else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L112
X83:
	lds R24,_analog_available
	cpi R24,1
	brne L112
X84:
	.dbline 231
	.dbline 232
; 		 	  	 source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 233
; 			  	 }
	xjmp L3
L112:
	.dbline 234
; 		    else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L114
X85:
	.dbline 234
	.dbline 235
; 		 	 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 236
; 			 	 }
	xjmp L3
L114:
	.dbline 237
; 		    else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L116
X86:
	.dbline 237
	.dbline 238
; 		 		 source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 239
; 				 }
	xjmp L3
L116:
	.dbline 240
; 		    else if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L118
X87:
	lds R24,_audio_source_max
	cpi R24,7
	brne L118
X88:
	.dbline 240
	.dbline 241
; 		 	  	 source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 242
; 			  	 }
	xjmp L3
L118:
	.dbline 243
; 		    else if ((sdi34_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L120
X89:
	lds R24,_audio_source_max
	cpi R24,7
	brne L120
X90:
	.dbline 243
	.dbline 244
; 		 	  	 source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 245
; 			  	 }
	xjmp L3
L120:
	.dbline 246
; 		    else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L3
X91:
	lds R24,_audio_source_max
	cpi R24,7
	brne L3
X92:
	.dbline 246
	.dbline 247
; 		 	  	 source = SDI56;
	ldi R24,6
	sts _source,R24
	.dbline 248
; 			  	 }
	.dbline 249
; 		 	}
	.dbline 250
; 		 break;
	xjmp L3
L2:
	.dbline 253
; //Ali-Add End
; 	default:
; 			NOP();
	nop
	.dbline 254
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
	.dbline 260
; }
; 
; /***************************************************************/
; void PROCESS_SOURCE_INCREMENT(void)
; //Ali-Rem {  // ANALOG - AES75 - AES110 - SDI1/2 - SDI3/4 - ASSIGNS - ANALOG
; {  // ANALOG - AES75 - AES110 - SDI1/2 - SDI3/4 - SDI5/6 - SDI7/8 - ASSIGNS - ANALOG //Ali-Add
	.dbline 261
;  if (mode != MODE5){
	lds R24,_mode
	cpi R24,5
	brne X213
	xjmp L125
X213:
X115:
	.dbline 261
	.dbline 262
;  	switch(source){
	lds R20,_source
	clr R21
	cpi R20,0
	cpc R20,R21
	brne X214
	xjmp L235
X214:
X116:
	cpi R20,1
	ldi R30,0
	cpc R21,R30
	brne X215
	xjmp L145
X215:
X117:
	cpi R20,2
	ldi R30,0
	cpc R21,R30
	brne X216
	xjmp L160
X216:
X118:
	cpi R20,3
	ldi R30,0
	cpc R21,R30
	breq L130
X119:
	cpi R20,4
	ldi R30,0
	cpc R21,R30
	brne X217
	xjmp L175
X217:
X120:
	cpi R20,5
	ldi R30,0
	cpc R21,R30
	brne X218
	xjmp L190
X218:
X121:
	cpi R20,6
	ldi R30,0
	cpc R21,R30
	brne X219
	xjmp L205
X219:
X122:
	cpi R20,7
	ldi R30,0
	cpc R21,R30
	brne X220
	xjmp L220
X220:
X123:
	xjmp L127
L130:
	.dbline 264
;  	 case ANALOG:
; 		 if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L131
X124:
	.dbline 264
	.dbline 265
; 		 	source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 266
; 			}
	xjmp L126
L131:
	.dbline 267
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L133
X125:
	.dbline 267
	.dbline 268
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 269
; 			}
	xjmp L126
L133:
	.dbline 271
; //Ali-Rem		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L135
X126:
	lds R24,_audio_source_max
	cpi R24,7
	brne L135
X127:
	.dbline 271
	.dbline 272
; 		 	  source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 273
; 			  }
	xjmp L126
L135:
	.dbline 275
; //Ali-Rem		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L137
X128:
	lds R24,_audio_source_max
	cpi R24,7
	brne L137
X129:
	.dbline 275
	.dbline 276
; 		 	  source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 277
; 			  }
	xjmp L126
L137:
	.dbline 279
; //Ali-Add Start
; 		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L139
X130:
	lds R24,_audio_source_max
	cpi R24,7
	brne L139
X131:
	.dbline 279
	.dbline 280
; 		 	  source = SDI56;
	ldi R24,6
	sts _source,R24
	.dbline 281
; 			  }
	xjmp L126
L139:
	.dbline 282
; 		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L141
X132:
	lds R24,_audio_source_max
	cpi R24,7
	brne L141
X133:
	.dbline 282
	.dbline 283
; 		 	  source = SDI78;
	ldi R24,7
	sts _source,R24
	.dbline 284
; 			  }
	xjmp L126
L141:
	.dbline 286
; //Ali-Add End			  
; 		 else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L143
X134:
	.dbline 286
	.dbline 287
; 		 	  source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 288
; 			  }
	xjmp L126
L143:
	.dbline 290
; 		 else
; 		 	 source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 291
; 		 break;
	xjmp L126
L145:
	.dbline 294
; 
; 	 case AES75:
; 		 if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L146
X135:
	.dbline 294
	.dbline 295
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 296
; 			}
	xjmp L126
L146:
	.dbline 298
; //Ali-Rem		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L148
X136:
	lds R24,_audio_source_max
	cpi R24,7
	brne L148
X137:
	.dbline 298
	.dbline 299
; 		 	  source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 300
; 			  }
	xjmp L126
L148:
	.dbline 302
; //Ali-Rem		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L150
X138:
	lds R24,_audio_source_max
	cpi R24,7
	brne L150
X139:
	.dbline 302
	.dbline 303
; 		 	  source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 304
; 			  }
	xjmp L126
L150:
	.dbline 306
; //Ali-Add Start
; 		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L152
X140:
	lds R24,_audio_source_max
	cpi R24,7
	brne L152
X141:
	.dbline 306
	.dbline 307
; 		 	  source = SDI56;
	ldi R24,6
	sts _source,R24
	.dbline 308
; 			  }
	xjmp L126
L152:
	.dbline 309
; 		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L154
X142:
	lds R24,_audio_source_max
	cpi R24,7
	brne L154
X143:
	.dbline 309
	.dbline 310
; 		 	  source = SDI78;
	ldi R24,7
	sts _source,R24
	.dbline 311
; 			  }
	xjmp L126
L154:
	.dbline 313
; //Ali-Add End			  
; 		 else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L156
X144:
	.dbline 313
	.dbline 314
; 		 	  source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 315
; 			  }
	xjmp L126
L156:
	.dbline 316
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L158
X145:
	lds R24,_analog_available
	cpi R24,1
	brne L158
X146:
	.dbline 316
	.dbline 317
; 		 	  source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 318
; 			  }
	xjmp L126
L158:
	.dbline 320
; 		 else
; 		 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 321
; 		 break;
	xjmp L126
L160:
	.dbline 325
; 	
; 	 case AES110:
; //Ali-Rem		 if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
; 		 if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L161
X147:
	lds R24,_audio_source_max
	cpi R24,7
	brne L161
X148:
	.dbline 325
	.dbline 326
; 		 	  source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 327
; 			  }
	xjmp L126
L161:
	.dbline 329
; //Ali-Rem		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L163
X149:
	lds R24,_audio_source_max
	cpi R24,7
	brne L163
X150:
	.dbline 329
	.dbline 330
; 		 	  source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 331
; 			  }
	xjmp L126
L163:
	.dbline 333
; //Ali-Add Start
; 		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L165
X151:
	lds R24,_audio_source_max
	cpi R24,7
	brne L165
X152:
	.dbline 333
	.dbline 334
; 		 	  source = SDI56;
	ldi R24,6
	sts _source,R24
	.dbline 335
; 			  }
	xjmp L126
L165:
	.dbline 336
; 		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L167
X153:
	lds R24,_audio_source_max
	cpi R24,7
	brne L167
X154:
	.dbline 336
	.dbline 337
; 		 	  source = SDI78;
	ldi R24,7
	sts _source,R24
	.dbline 338
; 			  }
	xjmp L126
L167:
	.dbline 340
; //Ali-Add End			  
; 		 else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L169
X155:
	.dbline 340
	.dbline 341
; 		 	  source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 342
; 			  }
	xjmp L126
L169:
	.dbline 343
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L171
X156:
	lds R24,_analog_available
	cpi R24,1
	brne L171
X157:
	.dbline 343
	.dbline 344
; 		 	  source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 345
; 			  }
	xjmp L126
L171:
	.dbline 346
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L173
X158:
	.dbline 346
	.dbline 347
; 		 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 348
; 			 }
	xjmp L126
L173:
	.dbline 350
; 		 else
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 351
; 		 break;
	xjmp L126
L175:
	.dbline 355
; 
; 	 case SDI12:
; //Ali-Rem		 if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
; 		 if ((sdi34_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L176
X159:
	lds R24,_audio_source_max
	cpi R24,7
	brne L176
X160:
	.dbline 355
	.dbline 356
; 		 	  source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 357
; 			  }
	xjmp L126
L176:
	.dbline 359
; //Ali-Add Start
; 		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L178
X161:
	lds R24,_audio_source_max
	cpi R24,7
	brne L178
X162:
	.dbline 359
	.dbline 360
; 		 	  source = SDI56;
	ldi R24,6
	sts _source,R24
	.dbline 361
; 			  }
	xjmp L126
L178:
	.dbline 362
; 		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L180
X163:
	lds R24,_audio_source_max
	cpi R24,7
	brne L180
X164:
	.dbline 362
	.dbline 363
; 		 	  source = SDI78;
	ldi R24,7
	sts _source,R24
	.dbline 364
; 			  }
	xjmp L126
L180:
	.dbline 366
; //Ali-Add End			  
; 		 else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L182
X165:
	.dbline 366
	.dbline 367
; 		 	  source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 368
; 			  }
	xjmp L126
L182:
	.dbline 369
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L184
X166:
	lds R24,_analog_available
	cpi R24,1
	brne L184
X167:
	.dbline 369
	.dbline 370
; 		 	  source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 371
; 			  }
	xjmp L126
L184:
	.dbline 372
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L186
X168:
	.dbline 372
	.dbline 373
; 		 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 374
; 			 }
	xjmp L126
L186:
	.dbline 375
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L188
X169:
	.dbline 375
	.dbline 376
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 377
; 			}
	xjmp L126
L188:
	.dbline 379
; 		 else
; 		 	source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 380
; 		 break;
	xjmp L126
L190:
	.dbline 384
; 
; 	 case SDI34:
; //Ali-Add Start
; 		 if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L191
X170:
	lds R24,_audio_source_max
	cpi R24,7
	brne L191
X171:
	.dbline 384
	.dbline 385
; 		 	  source = SDI56;
	ldi R24,6
	sts _source,R24
	.dbline 386
; 			  }
	xjmp L126
L191:
	.dbline 387
; 		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L193
X172:
	lds R24,_audio_source_max
	cpi R24,7
	brne L193
X173:
	.dbline 387
	.dbline 388
; 		 	  source = SDI78;
	ldi R24,7
	sts _source,R24
	.dbline 389
; 			  }
	xjmp L126
L193:
	.dbline 392
; //Ali-Add End			  
; //Ali-Rem		 if (audio_source_min == ASSIGNS){
; 		 else if (audio_source_min == ASSIGNS){ //Ali-Add
	lds R2,_audio_source_min
	tst R2
	brne L195
X174:
	.dbline 392
	.dbline 393
; 		 	  source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 394
; 			  }
	xjmp L126
L195:
	.dbline 395
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L197
X175:
	lds R24,_analog_available
	cpi R24,1
	brne L197
X176:
	.dbline 395
	.dbline 396
; 		 	  source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 397
; 			  }
	xjmp L126
L197:
	.dbline 398
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L199
X177:
	.dbline 398
	.dbline 399
; 		 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 400
; 			 }
	xjmp L126
L199:
	.dbline 401
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L201
X178:
	.dbline 401
	.dbline 402
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 403
; 			}
	xjmp L126
L201:
	.dbline 405
; //Ali-Rem		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L203
X179:
	lds R24,_audio_source_max
	cpi R24,7
	brne L203
X180:
	.dbline 405
	.dbline 406
; 		 	  source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 407
; 			  }
	xjmp L126
L203:
	.dbline 409
; 		 else
; 		 	source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 410
; 		 break;
	xjmp L126
L205:
	.dbline 414
; 
; //Ali-Add Start
; 	 case SDI56:
; 		 if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L206
X181:
	lds R24,_audio_source_max
	cpi R24,7
	brne L206
X182:
	.dbline 414
	.dbline 415
; 		 	  source = SDI78;
	ldi R24,7
	sts _source,R24
	.dbline 416
; 			  }
	xjmp L126
L206:
	.dbline 417
; 		 else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L208
X183:
	.dbline 417
	.dbline 418
; 		 	  source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 419
; 			  }
	xjmp L126
L208:
	.dbline 420
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L210
X184:
	lds R24,_analog_available
	cpi R24,1
	brne L210
X185:
	.dbline 420
	.dbline 421
; 		 	  source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 422
; 			  }
	xjmp L126
L210:
	.dbline 423
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L212
X186:
	.dbline 423
	.dbline 424
; 		 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 425
; 			 }
	xjmp L126
L212:
	.dbline 426
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L214
X187:
	.dbline 426
	.dbline 427
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 428
; 			}
	xjmp L126
L214:
	.dbline 429
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L216
X188:
	lds R24,_audio_source_max
	cpi R24,7
	brne L216
X189:
	.dbline 429
	.dbline 430
; 		 	  source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 431
; 			  }
	xjmp L126
L216:
	.dbline 432
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L218
X190:
	lds R24,_audio_source_max
	cpi R24,7
	brne L218
X191:
	.dbline 432
	.dbline 433
; 		 	  source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 434
; 			  }
	xjmp L126
L218:
	.dbline 436
; 		 else
; 		 	source = SDI56;
	ldi R24,6
	sts _source,R24
	.dbline 437
; 		 break;
	xjmp L126
L220:
	.dbline 440
; 
; 	 case SDI78:
; 		 if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L221
X192:
	.dbline 440
	.dbline 441
; 		 	  source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 442
; 			  }
	xjmp L126
L221:
	.dbline 443
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L223
X193:
	lds R24,_analog_available
	cpi R24,1
	brne L223
X194:
	.dbline 443
	.dbline 444
; 		 	  source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 445
; 			  }
	xjmp L126
L223:
	.dbline 446
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L225
X195:
	.dbline 446
	.dbline 447
; 		 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 448
; 			 }
	xjmp L126
L225:
	.dbline 449
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L227
X196:
	.dbline 449
	.dbline 450
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 451
; 			}
	xjmp L126
L227:
	.dbline 452
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L229
X197:
	lds R24,_audio_source_max
	cpi R24,7
	brne L229
X198:
	.dbline 452
	.dbline 453
; 		 	  source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 454
; 			  }
	xjmp L126
L229:
	.dbline 455
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L231
X199:
	lds R24,_audio_source_max
	cpi R24,7
	brne L231
X200:
	.dbline 455
	.dbline 456
; 		 	  source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 457
; 			  }
	xjmp L126
L231:
	.dbline 458
; 		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L233
X201:
	lds R24,_audio_source_max
	cpi R24,7
	brne L233
X202:
	.dbline 458
	.dbline 459
; 		 	  source = SDI56;
	ldi R24,6
	sts _source,R24
	.dbline 460
; 			  }
	xjmp L126
L233:
	.dbline 462
; 		 else
; 		 	source = SDI78;
	ldi R24,7
	sts _source,R24
	.dbline 463
; 		 break;
	xjmp L126
L235:
	.dbline 467
; //Ali-Add End
; 
; 	 case ASSIGNS:
; 		 if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L236
X203:
	lds R24,_analog_available
	cpi R24,1
	brne L236
X204:
	.dbline 467
	.dbline 468
; 		 	  source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 469
; 			  }
	xjmp L126
L236:
	.dbline 470
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L238
X205:
	.dbline 470
	.dbline 471
; 		 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 472
; 			 }
	xjmp L126
L238:
	.dbline 473
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L240
X206:
	.dbline 473
	.dbline 474
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 475
; 			}
	xjmp L126
L240:
	.dbline 477
; //Ali-Rem		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L242
X207:
	lds R24,_audio_source_max
	cpi R24,7
	brne L242
X208:
	.dbline 477
	.dbline 478
; 		 	  source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 479
; 			  }
	xjmp L126
L242:
	.dbline 481
; //Ali-Rem		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){ //Ali-Add
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L244
X209:
	lds R24,_audio_source_max
	cpi R24,5
	brne L244
X210:
	.dbline 481
	.dbline 482
; 		 	  source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 483
; 			  }
	xjmp L126
L244:
	.dbline 485
; 		 else 
; 		 	source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 486
; 		 break;
	xjmp L126
L127:
	.dbline 489
; 		 
; 	 default:
; 			NOP();
	nop
	.dbline 490
; 			}
	.dbline 491
; 	 }
	xjmp L126
L125:
	.dbline 492
;   else if (mode == MODE5){
	lds R24,_mode
	cpi R24,5
	brne L246
X211:
	.dbline 492
	.dbline 493
;   	 MODE5_SOURCE_INCREMENT();
	xcall _MODE5_SOURCE_INCREMENT
	.dbline 494
; 	 if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L248
X212:
	.dbline 495
; 	 	prologic = NO;		 // IN SETUP 3 PROLOGIC DISABLE IS NO
	clr R2
	sts _prologic,R2
	xjmp L249
L248:
	.dbline 497
; 	 else 
; 	 	prologic = YES;		 
	ldi R24,1
	sts _prologic,R24
L249:
	.dbline 498
; 	 }
L246:
L126:
	.dbline -2
L124:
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
	.dbline 503
; }
; /*************************************************************/
; void PROCESS_SOURCE_DECREMENT(void)
; //Ali-Rem{  // ANALOG - ASSIGNS - SDI3/4 - SDI1/2 - AES110 - AES75 - ANALOG
; {  // ANALOG - ASSIGNS - SDI7/8 - SDI5/6 - SDI3/4 - SDI1/2 - AES110 - AES75 - ANALOG //Ali-Add
	.dbline 504
;  if (mode != MODE5){
	lds R24,_mode
	cpi R24,5
	brne X323
	xjmp L251
X323:
X221:
	.dbline 504
	.dbline 505
;   switch(source){
	lds R20,_source
	clr R21
	cpi R20,0
	cpc R20,R21
	brne X324
	xjmp L361
X324:
X222:
	cpi R20,1
	ldi R30,0
	cpc R21,R30
	brne X325
	xjmp L271
X325:
X223:
	cpi R20,2
	ldi R30,0
	cpc R21,R30
	brne X326
	xjmp L286
X326:
X224:
	cpi R20,3
	ldi R30,0
	cpc R21,R30
	breq L256
X225:
	cpi R20,4
	ldi R30,0
	cpc R21,R30
	brne X327
	xjmp L301
X327:
X226:
	cpi R20,5
	ldi R30,0
	cpc R21,R30
	brne X328
	xjmp L316
X328:
X227:
	cpi R20,6
	ldi R30,0
	cpc R21,R30
	brne X329
	xjmp L331
X329:
X228:
	cpi R20,7
	ldi R30,0
	cpc R21,R30
	brne X330
	xjmp L346
X330:
X229:
	xjmp L253
L256:
	.dbline 507
;  	case ANALOG:
; 		 if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L257
X230:
	.dbline 507
	.dbline 508
; 		 	  source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 509
; 			  }
	xjmp L252
L257:
	.dbline 511
; //Ali-Add Start
; 		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L259
X231:
	lds R24,_audio_source_max
	cpi R24,7
	brne L259
X232:
	.dbline 511
	.dbline 512
; 		 	  source = SDI78;
	ldi R24,7
	sts _source,R24
	.dbline 513
; 			  }
	xjmp L252
L259:
	.dbline 514
; 		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L261
X233:
	lds R24,_audio_source_max
	cpi R24,7
	brne L261
X234:
	.dbline 514
	.dbline 515
; 		 	  source = SDI56;
	ldi R24,6
	sts _source,R24
	.dbline 516
; 			  }
	xjmp L252
L261:
	.dbline 519
; //Ali-Add End
; //Ali-Rem		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L263
X235:
	lds R24,_audio_source_max
	cpi R24,7
	brne L263
X236:
	.dbline 519
	.dbline 520
; 		 	  source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 521
; 			  }
	xjmp L252
L263:
	.dbline 523
; //Ali-Rem		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L265
X237:
	lds R24,_audio_source_max
	cpi R24,7
	brne L265
X238:
	.dbline 523
	.dbline 524
; 		 	  source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 525
; 			  }
	xjmp L252
L265:
	.dbline 526
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L267
X239:
	.dbline 526
	.dbline 527
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 528
; 			}
	xjmp L252
L267:
	.dbline 529
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L269
X240:
	.dbline 529
	.dbline 530
; 		 	source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 531
; 			}
	xjmp L252
L269:
	.dbline 533
; 		 else
; 		 	 source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 534
; 		 break;
	xjmp L252
L271:
	.dbline 537
; 
; 	case AES75:
; 		 if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L272
X241:
	lds R24,_analog_available
	cpi R24,1
	brne L272
X242:
	.dbline 537
	.dbline 538
; 		 	  source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 539
; 			  }
	xjmp L252
L272:
	.dbline 540
; 		 else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L274
X243:
	.dbline 540
	.dbline 541
; 		 	  source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 542
; 			  }
	xjmp L252
L274:
	.dbline 544
; //Ali-Add Start
; 		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L276
X244:
	lds R24,_audio_source_max
	cpi R24,7
	brne L276
X245:
	.dbline 544
	.dbline 545
; 		 	  source = SDI78;
	ldi R24,7
	sts _source,R24
	.dbline 546
; 			  }
	xjmp L252
L276:
	.dbline 547
; 		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L278
X246:
	lds R24,_audio_source_max
	cpi R24,7
	brne L278
X247:
	.dbline 547
	.dbline 548
; 		 	  source = SDI56;
	ldi R24,6
	sts _source,R24
	.dbline 549
; 			  }
	xjmp L252
L278:
	.dbline 552
; //Ali-Add End
; //Ali-Rem		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L280
X248:
	lds R24,_audio_source_max
	cpi R24,7
	brne L280
X249:
	.dbline 552
	.dbline 553
; 		 	  source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 554
; 			  }
	xjmp L252
L280:
	.dbline 556
; //Ali-Rem		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L282
X250:
	lds R24,_audio_source_max
	cpi R24,7
	brne L282
X251:
	.dbline 556
	.dbline 557
; 		 	  source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 558
; 			  }
	xjmp L252
L282:
	.dbline 559
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L284
X252:
	.dbline 559
	.dbline 560
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 561
; 			}
	xjmp L252
L284:
	.dbline 563
; 		 else
; 		 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 564
; 		 break;
	xjmp L252
L286:
	.dbline 567
; 	
; 	case AES110:
; 		 if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L287
X253:
	.dbline 567
	.dbline 568
; 		 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 569
; 			 }
	xjmp L252
L287:
	.dbline 570
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L289
X254:
	lds R24,_analog_available
	cpi R24,1
	brne L289
X255:
	.dbline 570
	.dbline 571
; 		 	  source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 572
; 			  }
	xjmp L252
L289:
	.dbline 573
; 		 else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L291
X256:
	.dbline 573
	.dbline 574
; 		 	  source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 575
; 			  }
	xjmp L252
L291:
	.dbline 577
; //Ali-Add Start
; 		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L293
X257:
	lds R24,_audio_source_max
	cpi R24,7
	brne L293
X258:
	.dbline 577
	.dbline 578
; 		 	  source = SDI78;
	ldi R24,7
	sts _source,R24
	.dbline 579
; 			  }
	xjmp L252
L293:
	.dbline 580
; 		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L295
X259:
	lds R24,_audio_source_max
	cpi R24,7
	brne L295
X260:
	.dbline 580
	.dbline 581
; 		 	  source = SDI56;
	ldi R24,6
	sts _source,R24
	.dbline 582
; 			  }
	xjmp L252
L295:
	.dbline 585
; //Ali-Add End
; //Ali-Rem		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L297
X261:
	lds R24,_audio_source_max
	cpi R24,7
	brne L297
X262:
	.dbline 585
	.dbline 586
; 		 	  source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 587
; 			  }
	xjmp L252
L297:
	.dbline 589
; //Ali-Rem		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L299
X263:
	lds R24,_audio_source_max
	cpi R24,7
	brne L299
X264:
	.dbline 589
	.dbline 590
; 		 	  source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 591
; 			  }
	xjmp L252
L299:
	.dbline 593
; 		 else
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 594
; 		 break;
	xjmp L252
L301:
	.dbline 597
; 
; 	case SDI12:
; 		 if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L302
X265:
	.dbline 597
	.dbline 598
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 599
; 			}
	xjmp L252
L302:
	.dbline 600
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L304
X266:
	.dbline 600
	.dbline 601
; 		 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 602
; 			 }
	xjmp L252
L304:
	.dbline 603
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L306
X267:
	lds R24,_analog_available
	cpi R24,1
	brne L306
X268:
	.dbline 603
	.dbline 604
; 		 	  source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 605
; 			  }
	xjmp L252
L306:
	.dbline 606
; 		 else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L308
X269:
	.dbline 606
	.dbline 607
; 		 	  source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 608
; 			  }
	xjmp L252
L308:
	.dbline 610
; //Ali-Add Start
; 		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L310
X270:
	lds R24,_audio_source_max
	cpi R24,7
	brne L310
X271:
	.dbline 610
	.dbline 611
; 		 	  source = SDI78;
	ldi R24,7
	sts _source,R24
	.dbline 612
; 			  }
	xjmp L252
L310:
	.dbline 613
; 		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L312
X272:
	lds R24,_audio_source_max
	cpi R24,7
	brne L312
X273:
	.dbline 613
	.dbline 614
; 		 	  source = SDI56;
	ldi R24,6
	sts _source,R24
	.dbline 615
; 			  }
	xjmp L252
L312:
	.dbline 618
; //Ali-Add End
; //Ali-Rem		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L314
X274:
	lds R24,_audio_source_max
	cpi R24,7
	brne L314
X275:
	.dbline 618
	.dbline 619
; 		 	  source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 620
; 			  }
	xjmp L252
L314:
	.dbline 622
; 		 else
; 		 	source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 623
; 		 break;
	xjmp L252
L316:
	.dbline 627
; 
; 	case SDI34:
; //Ali-Rem		 if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
; 		 if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L317
X276:
	lds R24,_audio_source_max
	cpi R24,7
	brne L317
X277:
	.dbline 627
	.dbline 628
; 		 	  source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 629
; 			  }
	xjmp L252
L317:
	.dbline 630
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L319
X278:
	.dbline 630
	.dbline 631
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 632
; 			}
	xjmp L252
L319:
	.dbline 633
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L321
X279:
	.dbline 633
	.dbline 634
; 		 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 635
; 			 }
	xjmp L252
L321:
	.dbline 636
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L323
X280:
	lds R24,_analog_available
	cpi R24,1
	brne L323
X281:
	.dbline 636
	.dbline 637
; 		 	  source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 638
; 			  }
	xjmp L252
L323:
	.dbline 639
; 		 else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L325
X282:
	.dbline 639
	.dbline 640
; 		 	  source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 641
; 			  }
	xjmp L252
L325:
	.dbline 643
; //Ali-Add Start
; 		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L327
X283:
	lds R24,_audio_source_max
	cpi R24,7
	brne L327
X284:
	.dbline 643
	.dbline 644
; 		 	  source = SDI78;
	ldi R24,7
	sts _source,R24
	.dbline 645
; 			  }
	xjmp L252
L327:
	.dbline 646
; 		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L329
X285:
	lds R24,_audio_source_max
	cpi R24,7
	brne L329
X286:
	.dbline 646
	.dbline 647
; 		 	  source = SDI56;
	ldi R24,6
	sts _source,R24
	.dbline 648
; 			  }
	xjmp L252
L329:
	.dbline 651
; //Ali-Add End
; 		 else
; 		 	source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 652
; 		 break;
	xjmp L252
L331:
	.dbline 656
; 
; //Ali-Add Start
; 	case SDI56:
; 		 if ((sdi34_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L332
X287:
	lds R24,_audio_source_max
	cpi R24,7
	brne L332
X288:
	.dbline 656
	.dbline 657
; 		 	  source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 658
; 			  }
	xjmp L252
L332:
	.dbline 659
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L334
X289:
	lds R24,_audio_source_max
	cpi R24,7
	brne L334
X290:
	.dbline 659
	.dbline 660
; 		 	  source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 661
; 			  }
	xjmp L252
L334:
	.dbline 662
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L336
X291:
	.dbline 662
	.dbline 663
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 664
; 			}
	xjmp L252
L336:
	.dbline 665
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L338
X292:
	.dbline 665
	.dbline 666
; 		 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 667
; 			 }
	xjmp L252
L338:
	.dbline 668
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L340
X293:
	lds R24,_analog_available
	cpi R24,1
	brne L340
X294:
	.dbline 668
	.dbline 669
; 		 	  source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 670
; 			  }
	xjmp L252
L340:
	.dbline 671
; 		 else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L342
X295:
	.dbline 671
	.dbline 672
; 		 	  source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 673
; 			  }
	xjmp L252
L342:
	.dbline 674
; 		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L344
X296:
	lds R24,_audio_source_max
	cpi R24,7
	brne L344
X297:
	.dbline 674
	.dbline 675
; 		 	  source = SDI78;
	ldi R24,7
	sts _source,R24
	.dbline 676
; 			  }
	xjmp L252
L344:
	.dbline 678
; 		 else
; 		 	source = SDI56;
	ldi R24,6
	sts _source,R24
	.dbline 679
; 		 break;
	xjmp L252
L346:
	.dbline 682
; 
; 	case SDI78:
; 		 if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L347
X298:
	lds R24,_audio_source_max
	cpi R24,7
	brne L347
X299:
	.dbline 682
	.dbline 683
; 		 	  source = SDI56;
	ldi R24,6
	sts _source,R24
	.dbline 684
; 			  }
	xjmp L252
L347:
	.dbline 685
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L349
X300:
	lds R24,_audio_source_max
	cpi R24,7
	brne L349
X301:
	.dbline 685
	.dbline 686
; 		 	  source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 687
; 			  }
	xjmp L252
L349:
	.dbline 688
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L351
X302:
	lds R24,_audio_source_max
	cpi R24,7
	brne L351
X303:
	.dbline 688
	.dbline 689
; 		 	  source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 690
; 			  }
	xjmp L252
L351:
	.dbline 691
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L353
X304:
	.dbline 691
	.dbline 692
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 693
; 			}
	xjmp L252
L353:
	.dbline 694
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L355
X305:
	.dbline 694
	.dbline 695
; 		 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 696
; 			 }
	xjmp L252
L355:
	.dbline 697
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L357
X306:
	lds R24,_analog_available
	cpi R24,1
	brne L357
X307:
	.dbline 697
	.dbline 698
; 		 	  source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 699
; 			  }
	xjmp L252
L357:
	.dbline 700
; 		 else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L359
X308:
	.dbline 700
	.dbline 701
; 		 	  source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 702
; 			  }
	xjmp L252
L359:
	.dbline 704
; 		 else
; 		 	source = SDI78;
	ldi R24,7
	sts _source,R24
	.dbline 705
; 		 break;
	xjmp L252
L361:
	.dbline 710
; //Ali-Add End
; 
; 	case ASSIGNS:
; //Ali-Add Start
; 		 if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L362
X309:
	lds R24,_audio_source_max
	cpi R24,7
	brne L362
X310:
	.dbline 710
	.dbline 711
; 		 	  source = SDI78;
	ldi R24,7
	sts _source,R24
	.dbline 712
; 			  }
	xjmp L252
L362:
	.dbline 713
; 		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L364
X311:
	lds R24,_audio_source_max
	cpi R24,7
	brne L364
X312:
	.dbline 713
	.dbline 714
; 		 	  source = SDI56;
	ldi R24,6
	sts _source,R24
	.dbline 715
; 			  }
	xjmp L252
L364:
	.dbline 718
; //Ali-Add End
; //Ali-Rem		 if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L366
X313:
	lds R24,_audio_source_max
	cpi R24,7
	brne L366
X314:
	.dbline 718
	.dbline 719
; 		 	  source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 720
; 			  }
	xjmp L252
L366:
	.dbline 722
; //Ali-Rem		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L368
X315:
	lds R24,_audio_source_max
	cpi R24,7
	brne L368
X316:
	.dbline 722
	.dbline 723
; 		 	  source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 724
; 			  }
	xjmp L252
L368:
	.dbline 725
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L370
X317:
	.dbline 725
	.dbline 726
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 727
; 			}
	xjmp L252
L370:
	.dbline 728
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L372
X318:
	.dbline 728
	.dbline 729
; 		 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 730
; 			 }
	xjmp L252
L372:
	.dbline 731
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L374
X319:
	lds R24,_analog_available
	cpi R24,1
	brne L374
X320:
	.dbline 731
	.dbline 732
; 		 	  source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 733
; 			  }
	xjmp L252
L374:
	.dbline 735
; 		 else 
; 		 	source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 736
; 		 break;
	xjmp L252
L253:
	.dbline 739
; 		 
; 	default:
; 			NOP();
	nop
	.dbline 740
; 			}
	.dbline 741
; 	}
	xjmp L252
L251:
	.dbline 743
; 
;   else if (mode == MODE5){
	lds R24,_mode
	cpi R24,5
	brne L376
X321:
	.dbline 743
	.dbline 744
;   	 MODE5_SOURCE_DECREMENT();
	xcall _MODE5_SOURCE_DECREMENT
	.dbline 745
; 	 if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L378
X322:
	.dbline 746
; 	 	prologic = NO;		 // IN SETUP 3 PROLOGIC DISABLE IS NO
	clr R2
	sts _prologic,R2
	xjmp L379
L378:
	.dbline 748
; 	 else 
; 	 	prologic = YES;		 
	ldi R24,1
	sts _prologic,R24
L379:
	.dbline 749
; 	 }
L376:
L252:
	.dbline -2
L250:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbend
; }
