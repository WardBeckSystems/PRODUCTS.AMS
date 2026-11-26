	.module mode5.c
	.area text(rom, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-5\v2200\mode5.c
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
	.dbline 73
; #include "common.h"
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
	.dbline 74
;  preset_tally = 0;				 // no presets
	clr R2
	sts _preset_tally,R2
	.dbline 76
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
	.dbfile H:\AMS8\Software\Atmel\Ams8e-5\v2200\mode5.c
	.dbline 76
L5:
	.dbline 78
;  	 case SET1_ANALOG:
; 		 if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L6
X3:
	.dbline 78
	.dbline 79
; 		 	 source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 80
; 			 mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 81
; 			 }
	xjmp L3
L6:
	.dbline 82
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L8
X4:
	.dbline 82
	.dbline 83
; 		 	 source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 84
; 			 mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 85
; 			 }
	xjmp L3
L8:
	.dbline 86
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L10
X5:
	lds R24,_audio_source_max
	cpi R24,5
	brne L10
X6:
	.dbline 86
	.dbline 87
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 88
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 89
; 			  }
	xjmp L3
L10:
	.dbline 90
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L12
X7:
	lds R24,_audio_source_max
	cpi R24,5
	brne L12
X8:
	.dbline 90
	.dbline 91
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 92
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 93
; 			  }
	xjmp L3
L12:
	.dbline 94
; 		 else{
	.dbline 95
; 	        source = SET2_ANALOG;
	ldi R24,15
	sts _source,R24
	.dbline 96
; 			mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 97
; 			}
	.dbline 98
; 		 break;
	xjmp L3
L14:
	.dbline 101
; 
; 	  case SET1_AES75:
; 		 if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L15
X9:
	.dbline 101
	.dbline 102
; 		 	source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 103
; 			mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 104
; 			}
	xjmp L3
L15:
	.dbline 105
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L17
X10:
	lds R24,_audio_source_max
	cpi R24,5
	brne L17
X11:
	.dbline 105
	.dbline 106
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 107
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 108
; 			 }
	xjmp L3
L17:
	.dbline 109
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L19
X12:
	lds R24,_audio_source_max
	cpi R24,5
	brne L19
X13:
	.dbline 109
	.dbline 110
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 111
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 112
; 			 }
	xjmp L3
L19:
	.dbline 113
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L21
X14:
	lds R24,_analog_available
	cpi R24,1
	brne L21
X15:
	.dbline 113
	.dbline 114
; 		 	  source = SET2_ANALOG;
	ldi R24,15
	sts _source,R24
	.dbline 115
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 116
; 			 }
	xjmp L3
L21:
	.dbline 117
; 		 else{
	.dbline 118
; 		 	  source = SET2_AES75;
	ldi R24,16
	sts _source,R24
	.dbline 119
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 120
; 			  }
	.dbline 121
; 		 break;
	xjmp L3
L23:
	.dbline 124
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
	.dbline 124
	.dbline 125
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 126
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 127
; 			  }
	xjmp L3
L24:
	.dbline 128
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L26
X18:
	lds R24,_audio_source_max
	cpi R24,5
	brne L26
X19:
	.dbline 128
	.dbline 129
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 130
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 131
; 			  }
	xjmp L3
L26:
	.dbline 132
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L28
X20:
	lds R24,_analog_available
	cpi R24,1
	brne L28
X21:
	.dbline 132
	.dbline 133
; 		 	  source = SET2_ANALOG;
	ldi R24,15
	sts _source,R24
	.dbline 134
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 135
; 			  }
	xjmp L3
L28:
	.dbline 136
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L30
X22:
	.dbline 136
	.dbline 137
; 		 	  source = SET2_AES75;
	ldi R24,16
	sts _source,R24
	.dbline 138
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 139
; 			  }
	xjmp L3
L30:
	.dbline 140
; 		 else{
	.dbline 141
; 		 	 source = SET2_AES110;
	ldi R24,17
	sts _source,R24
	.dbline 142
; 			 mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 143
; 			 }
	.dbline 144
; 		 break;
	xjmp L3
L32:
	.dbline 147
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
	.dbline 147
	.dbline 148
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 149
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 150
; 			  }
	xjmp L3
L33:
	.dbline 151
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L35
X25:
	lds R24,_analog_available
	cpi R24,1
	brne L35
X26:
	.dbline 151
	.dbline 152
; 		 	  source = SET2_ANALOG;
	ldi R24,15
	sts _source,R24
	.dbline 153
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 154
; 			  }
	xjmp L3
L35:
	.dbline 155
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L37
X27:
	.dbline 155
	.dbline 156
; 		 	 source = SET2_AES75;
	ldi R24,16
	sts _source,R24
	.dbline 157
; 			 mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 158
; 			 }
	xjmp L3
L37:
	.dbline 159
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L39
X28:
	.dbline 159
	.dbline 160
; 		 	  source = SET2_AES110;
	ldi R24,17
	sts _source,R24
	.dbline 161
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 162
; 			  }
	xjmp L3
L39:
	.dbline 163
; 		 else{
	.dbline 164
; 		 	  source = SET2_SDI12;
	ldi R24,18
	sts _source,R24
	.dbline 165
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 166
; 			  }
	.dbline 167
; 		 break;
	xjmp L3
L41:
	.dbline 170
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
	.dbline 170
	.dbline 171
; 		 	  source = SET2_ANALOG;
	ldi R24,15
	sts _source,R24
	.dbline 172
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 173
; 			  }
	xjmp L3
L42:
	.dbline 174
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L44
X31:
	.dbline 174
	.dbline 175
; 		 	 source = SET2_AES75;
	ldi R24,16
	sts _source,R24
	.dbline 176
; 			 mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 177
; 			 }
	xjmp L3
L44:
	.dbline 178
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L46
X32:
	.dbline 178
	.dbline 179
; 		 	  source = SET2_AES110;
	ldi R24,17
	sts _source,R24
	.dbline 180
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 181
; 			  }
	xjmp L3
L46:
	.dbline 182
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L48
X33:
	lds R24,_audio_source_max
	cpi R24,5
	brne L48
X34:
	.dbline 182
	.dbline 183
; 		 	  source = SET2_SDI12;
	ldi R24,18
	sts _source,R24
	.dbline 184
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 185
; 			  }
	xjmp L3
L48:
	.dbline 186
; 		 else{
	.dbline 187
; 		 	  source = SET2_SDI34;
	ldi R24,19
	sts _source,R24
	.dbline 188
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 189
; 			  }
	.dbline 190
; 		 break;
	xjmp L3
L50:
	.dbline 193
; 
;      case SET2_ANALOG:
; 		 if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L51
X35:
	.dbline 193
	.dbline 194
; 		 	 source = SET2_AES75;
	ldi R24,16
	sts _source,R24
	.dbline 195
; 			 mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 196
; 			 }
	xjmp L3
L51:
	.dbline 197
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L53
X36:
	.dbline 197
	.dbline 198
; 		 	  source = SET2_AES110;
	ldi R24,17
	sts _source,R24
	.dbline 199
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 200
; 			  }			  
	xjmp L3
L53:
	.dbline 201
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L55
X37:
	lds R24,_audio_source_max
	cpi R24,5
	brne L55
X38:
	.dbline 201
	.dbline 202
; 		 	  source = SET2_SDI12;
	ldi R24,18
	sts _source,R24
	.dbline 203
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 204
; 			  }
	xjmp L3
L55:
	.dbline 205
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L57
X39:
	lds R24,_audio_source_max
	cpi R24,5
	brne L57
X40:
	.dbline 205
	.dbline 206
; 		 	  source = SET2_SDI34;
	ldi R24,19
	sts _source,R24
	.dbline 207
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 208
; 			  }
	xjmp L3
L57:
	.dbline 209
; 		 else{
	.dbline 210
; 	          source = SET3_ANALOG;
	ldi R24,20
	sts _source,R24
	.dbline 211
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 212
; 			  }
	.dbline 213
; 		 break;
	xjmp L3
L59:
	.dbline 216
; 
; 	  case SET2_AES75:
; 		 if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L60
X41:
	.dbline 216
	.dbline 217
; 		 	 source = SET2_AES110;
	ldi R24,17
	sts _source,R24
	.dbline 218
; 			 mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 219
; 			 }
	xjmp L3
L60:
	.dbline 220
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L62
X42:
	lds R24,_audio_source_max
	cpi R24,5
	brne L62
X43:
	.dbline 220
	.dbline 221
; 		 	  source = SET2_SDI12;
	ldi R24,18
	sts _source,R24
	.dbline 222
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 223
; 			  }
	xjmp L3
L62:
	.dbline 224
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L64
X44:
	lds R24,_audio_source_max
	cpi R24,5
	brne L64
X45:
	.dbline 224
	.dbline 225
; 		 	  source = SET2_SDI34;
	ldi R24,19
	sts _source,R24
	.dbline 226
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 227
; 			  }
	xjmp L3
L64:
	.dbline 228
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L66
X46:
	lds R24,_analog_available
	cpi R24,1
	brne L66
X47:
	.dbline 228
	.dbline 229
; 		 	  source = SET3_ANALOG;
	ldi R24,20
	sts _source,R24
	.dbline 230
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 231
; 			  }
	xjmp L3
L66:
	.dbline 232
; 		 else{
	.dbline 233
; 		 	  source = SET3_AES75;
	ldi R24,21
	sts _source,R24
	.dbline 234
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 235
; 			  }
	.dbline 236
; 		 break;
	xjmp L3
L68:
	.dbline 239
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
	.dbline 239
	.dbline 240
; 		 	  source = SET2_SDI12;
	ldi R24,18
	sts _source,R24
	.dbline 241
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 242
; 			  }
	xjmp L3
L69:
	.dbline 243
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L71
X50:
	lds R24,_audio_source_max
	cpi R24,5
	brne L71
X51:
	.dbline 243
	.dbline 244
; 		 	  source = SET2_SDI34;
	ldi R24,19
	sts _source,R24
	.dbline 245
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 246
; 			  }
	xjmp L3
L71:
	.dbline 247
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L73
X52:
	lds R24,_analog_available
	cpi R24,1
	brne L73
X53:
	.dbline 247
	.dbline 248
; 		 	  source = SET3_ANALOG;
	ldi R24,20
	sts _source,R24
	.dbline 249
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 250
; 			  }
	xjmp L3
L73:
	.dbline 251
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L75
X54:
	.dbline 251
	.dbline 252
; 		 	  source = SET3_AES75;
	ldi R24,21
	sts _source,R24
	.dbline 253
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 254
; 			  }
	xjmp L3
L75:
	.dbline 255
; 		 else{
	.dbline 256
; 		 	 source = SET3_AES110;
	ldi R24,22
	sts _source,R24
	.dbline 257
; 			 mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 258
; 			 }
	.dbline 259
; 		 break;
	xjmp L3
L77:
	.dbline 263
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
	.dbline 263
	.dbline 264
; 		 	  source = SET2_SDI34;
	ldi R24,19
	sts _source,R24
	.dbline 265
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 266
; 			  }
	xjmp L3
L78:
	.dbline 267
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L80
X57:
	lds R24,_analog_available
	cpi R24,1
	brne L80
X58:
	.dbline 267
	.dbline 268
; 		 	  source = SET3_ANALOG;
	ldi R24,20
	sts _source,R24
	.dbline 269
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 270
; 			  }
	xjmp L3
L80:
	.dbline 271
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L82
X59:
	.dbline 271
	.dbline 272
; 		 	 source = SET3_AES75;
	ldi R24,21
	sts _source,R24
	.dbline 273
; 			 mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 274
; 			 }
	xjmp L3
L82:
	.dbline 275
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L84
X60:
	.dbline 275
	.dbline 276
; 		 	 source = SET3_AES110;
	ldi R24,22
	sts _source,R24
	.dbline 277
; 			 mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 278
; 			 }
	xjmp L3
L84:
	.dbline 279
; 		 else{
	.dbline 280
; 		 	  source = SET3_SDI12;
	ldi R24,23
	sts _source,R24
	.dbline 281
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 282
; 			  }
	.dbline 283
; 		 break;
	xjmp L3
L86:
	.dbline 286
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
	.dbline 286
	.dbline 287
; 		 	  source = SET3_ANALOG;
	ldi R24,20
	sts _source,R24
	.dbline 288
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 289
; 			  }
	xjmp L3
L87:
	.dbline 290
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L89
X63:
	.dbline 290
	.dbline 291
; 		 	  source = SET3_AES75;
	ldi R24,21
	sts _source,R24
	.dbline 292
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 293
; 			  }
	xjmp L3
L89:
	.dbline 294
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L91
X64:
	.dbline 294
	.dbline 295
; 		 	  source = SET3_AES110;
	ldi R24,22
	sts _source,R24
	.dbline 296
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 297
; 			  }
	xjmp L3
L91:
	.dbline 298
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L93
X65:
	lds R24,_audio_source_max
	cpi R24,5
	brne L93
X66:
	.dbline 298
	.dbline 299
; 		 	  source = SET3_SDI12;
	ldi R24,23
	sts _source,R24
	.dbline 300
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 301
; 			  }
	xjmp L3
L93:
	.dbline 302
; 		 else{
	.dbline 303
; 		 	  source = SET3_SDI34;
	ldi R24,24
	sts _source,R24
	.dbline 304
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 305
; 			  }
	.dbline 306
; 		 break;
	xjmp L3
L95:
	.dbline 309
; 
; 	 case SET3_ANALOG:
; 		 if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L96
X67:
	.dbline 309
	.dbline 310
; 		 	 source = SET3_AES75;
	ldi R24,21
	sts _source,R24
	.dbline 311
; 			 mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 312
; 			 }
	xjmp L3
L96:
	.dbline 313
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L98
X68:
	.dbline 313
	.dbline 314
; 		 	  source = SET3_AES110;
	ldi R24,22
	sts _source,R24
	.dbline 315
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 316
; 			  }
	xjmp L3
L98:
	.dbline 317
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L100
X69:
	lds R24,_audio_source_max
	cpi R24,5
	brne L100
X70:
	.dbline 317
	.dbline 318
; 		 	  source = SET3_SDI12;
	ldi R24,23
	sts _source,R24
	.dbline 319
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 320
; 			  }
	xjmp L3
L100:
	.dbline 321
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L102
X71:
	lds R24,_audio_source_max
	cpi R24,5
	brne L102
X72:
	.dbline 321
	.dbline 322
; 		 	  source = SET3_SDI34;
	ldi R24,24
	sts _source,R24
	.dbline 323
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 324
; 			  }
	xjmp L3
L102:
	.dbline 325
; 		 else{
	.dbline 326
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 327
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 328
; 			  }
	.dbline 329
; 		 break;
	xjmp L3
L104:
	.dbline 332
; 
; 	 case SET3_AES75:
; 		 if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L105
X73:
	.dbline 332
	.dbline 333
; 		 	 source = SET3_AES110;
	ldi R24,22
	sts _source,R24
	.dbline 334
; 			 mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 335
; 			 }
	xjmp L3
L105:
	.dbline 336
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L107
X74:
	lds R24,_audio_source_max
	cpi R24,5
	brne L107
X75:
	.dbline 336
	.dbline 337
; 		 	  source = SET3_SDI12;
	ldi R24,23
	sts _source,R24
	.dbline 338
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 339
; 			  }
	xjmp L3
L107:
	.dbline 340
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L109
X76:
	lds R24,_audio_source_max
	cpi R24,5
	brne L109
X77:
	.dbline 340
	.dbline 341
; 		 	  source = SET3_SDI34;
	ldi R24,24
	sts _source,R24
	.dbline 342
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 343
; 			  }
	xjmp L3
L109:
	.dbline 344
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L111
X78:
	lds R24,_analog_available
	cpi R24,1
	brne L111
X79:
	.dbline 344
	.dbline 345
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 346
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 347
; 			  }
	xjmp L3
L111:
	.dbline 348
; 		 else{
	.dbline 349
; 		 	  source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 350
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 351
; 			  }
	.dbline 352
; 		 break;
	xjmp L3
L113:
	.dbline 355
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
	.dbline 355
	.dbline 356
; 		 	  source = SET3_SDI12;
	ldi R24,23
	sts _source,R24
	.dbline 357
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 358
; 			  }
	xjmp L3
L114:
	.dbline 359
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L116
X82:
	lds R24,_audio_source_max
	cpi R24,5
	brne L116
X83:
	.dbline 359
	.dbline 360
; 		 	  source = SET3_SDI34;
	ldi R24,24
	sts _source,R24
	.dbline 361
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 362
; 			  }
	xjmp L3
L116:
	.dbline 363
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L118
X84:
	lds R24,_analog_available
	cpi R24,1
	brne L118
X85:
	.dbline 363
	.dbline 364
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 365
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 366
; 			  }
	xjmp L3
L118:
	.dbline 367
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L120
X86:
	.dbline 367
	.dbline 368
; 		 	 source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 369
; 			 mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 370
; 			 }
	xjmp L3
L120:
	.dbline 371
; 		 else{ 
	.dbline 372
; 		 	 source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 373
; 			 mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 374
; 			 }
	.dbline 375
; 		 break;
	xjmp L3
L122:
	.dbline 379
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
	.dbline 379
	.dbline 380
; 		 	  source = SET3_SDI34;
	ldi R24,24
	sts _source,R24
	.dbline 381
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 382
; 			  }
	xjmp L3
L123:
	.dbline 383
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L125
X89:
	lds R24,_analog_available
	cpi R24,1
	brne L125
X90:
	.dbline 383
	.dbline 384
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 385
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 386
; 			  }
	xjmp L3
L125:
	.dbline 387
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L127
X91:
	.dbline 387
	.dbline 388
; 		 	 source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 389
; 			 mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 390
; 			 }
	xjmp L3
L127:
	.dbline 391
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L129
X92:
	.dbline 391
	.dbline 392
; 		 	  source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 393
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 394
; 			  }
	xjmp L3
L129:
	.dbline 395
; 		 else{
	.dbline 396
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 397
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 398
; 			  }
	.dbline 399
; 		 break;
	xjmp L3
L131:
	.dbline 402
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
	.dbline 402
	.dbline 403
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 404
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 405
; 			  }
	xjmp L3
L132:
	.dbline 406
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L134
X95:
	.dbline 406
	.dbline 407
; 		 	 source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 408
; 			 mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 409
; 			 }
	xjmp L3
L134:
	.dbline 410
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L136
X96:
	.dbline 410
	.dbline 411
; 		 	  source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 412
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 413
; 			  }
	xjmp L3
L136:
	.dbline 414
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L138
X97:
	lds R24,_audio_source_max
	cpi R24,5
	brne L138
X98:
	.dbline 414
	.dbline 415
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 416
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 417
; 			  }
	xjmp L3
L138:
	.dbline 418
; 		 else{
	.dbline 419
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 420
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 421
; 			  }
	.dbline 422
; 		 break;
	xjmp L3
L2:
	.dbline 426
; 		 
; 	 
; 	 default:
; 			NOP();
	nop
	.dbline 427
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
	.dbline 431
; 	}
; 	/*****************************************************************/
; 	void MODE5_SOURCE_DECREMENT(void)
; 	{
	.dbline 432
; 	 preset_tally = 0;				 // no presets
	clr R2
	sts _preset_tally,R2
	.dbline 434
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
	.dbfile H:\AMS8\Software\Atmel\Ams8e-5\v2200\mode5.c
	.dbline 434
L145:
	.dbline 436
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
	.dbline 436
	.dbline 437
; 		 	  source = SET3_SDI34;
	ldi R24,24
	sts _source,R24
	.dbline 438
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 439
; 			  }
	xjmp L143
L146:
	.dbline 440
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L148
X106:
	lds R24,_audio_source_max
	cpi R24,5
	brne L148
X107:
	.dbline 440
	.dbline 441
; 		 	  source = SET3_SDI12;
	ldi R24,23
	sts _source,R24
	.dbline 442
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 443
; 			  }
	xjmp L143
L148:
	.dbline 444
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L150
X108:
	.dbline 444
	.dbline 445
; 		 	  source = SET3_AES110;
	ldi R24,22
	sts _source,R24
	.dbline 446
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 447
; 			  }
	xjmp L143
L150:
	.dbline 448
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L152
X109:
	.dbline 448
	.dbline 449
; 		 	 source = SET3_AES75;
	ldi R24,21
	sts _source,R24
	.dbline 450
; 			 mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 451
; 			 }
	xjmp L143
L152:
	.dbline 452
; 		 else{
	.dbline 453
; 	          source = SET3_ANALOG;
	ldi R24,20
	sts _source,R24
	.dbline 454
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 455
; 			  }
	.dbline 456
; 		 break;
	xjmp L143
L154:
	.dbline 459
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
	.dbline 459
	.dbline 460
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 461
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 462
; 			  }
	xjmp L143
L155:
	.dbline 463
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L157
X112:
	lds R24,_audio_source_max
	cpi R24,5
	brne L157
X113:
	.dbline 463
	.dbline 464
; 		 	  source = SET3_SDI34;
	ldi R24,24
	sts _source,R24
	.dbline 465
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 466
; 			  }
	xjmp L143
L157:
	.dbline 467
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L159
X114:
	lds R24,_audio_source_max
	cpi R24,5
	brne L159
X115:
	.dbline 467
	.dbline 468
; 		 	  source = SET3_SDI12;
	ldi R24,23
	sts _source,R24
	.dbline 469
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 470
; 			  }
	xjmp L143
L159:
	.dbline 471
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L161
X116:
	.dbline 471
	.dbline 472
; 		 	  source = SET3_AES110;
	ldi R24,22
	sts _source,R24
	.dbline 473
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 474
; 			  }
	xjmp L143
L161:
	.dbline 475
; 		 else{
	.dbline 476
; 		 	  source = SET3_AES75;
	ldi R24,21
	sts _source,R24
	.dbline 477
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 478
; 			  }
	.dbline 479
; 		 break;
	xjmp L143
L163:
	.dbline 482
; 
; 	 case SET1_AES110:
; 		 if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L164
X117:
	.dbline 482
	.dbline 483
; 		 	  source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 484
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 485
; 			  }
	xjmp L143
L164:
	.dbline 486
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L166
X118:
	lds R24,_analog_available
	cpi R24,1
	brne L166
X119:
	.dbline 486
	.dbline 487
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 488
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 489
; 			  }
	xjmp L143
L166:
	.dbline 490
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L168
X120:
	lds R24,_audio_source_max
	cpi R24,5
	brne L168
X121:
	.dbline 490
	.dbline 491
; 		 	  source = SET3_SDI34;
	ldi R24,24
	sts _source,R24
	.dbline 492
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 493
; 			  }
	xjmp L143
L168:
	.dbline 494
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L170
X122:
	lds R24,_audio_source_max
	cpi R24,5
	brne L170
X123:
	.dbline 494
	.dbline 495
; 		 	  source = SET3_SDI12;
	ldi R24,23
	sts _source,R24
	.dbline 496
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 497
; 			  }
	xjmp L143
L170:
	.dbline 498
; 		 else{
	.dbline 499
; 		 	 source = SET3_AES110;
	ldi R24,22
	sts _source,R24
	.dbline 500
; 			 mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 501
; 			 }
	.dbline 502
; 		 break;
	xjmp L143
L172:
	.dbline 505
; 		 
; 	 case SET1_SDI12:
; 		 if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L173
X124:
	.dbline 505
	.dbline 506
; 		 	 source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 507
; 			 mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 508
; 			 }
	xjmp L143
L173:
	.dbline 509
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L175
X125:
	.dbline 509
	.dbline 510
; 		 	 source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 511
; 			 mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 512
; 			 }
	xjmp L143
L175:
	.dbline 513
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L177
X126:
	lds R24,_analog_available
	cpi R24,1
	brne L177
X127:
	.dbline 513
	.dbline 514
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 515
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 516
; 			  }
	xjmp L143
L177:
	.dbline 517
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L179
X128:
	lds R24,_audio_source_max
	cpi R24,5
	brne L179
X129:
	.dbline 517
	.dbline 518
; 		 	  source = SET3_SDI34;
	ldi R24,24
	sts _source,R24
	.dbline 519
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 520
; 			  }
	xjmp L143
L179:
	.dbline 521
; 		 else{
	.dbline 522
; 		 	  source = SET3_SDI12;
	ldi R24,23
	sts _source,R24
	.dbline 523
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 524
; 			  }
	.dbline 525
; 		 break;
	xjmp L143
L181:
	.dbline 528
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
	.dbline 528
	.dbline 529
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 530
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 531
; 			  }
	xjmp L143
L182:
	.dbline 532
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L184
X132:
	.dbline 532
	.dbline 533
; 		 	  source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 534
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 535
; 			  }
	xjmp L143
L184:
	.dbline 536
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L186
X133:
	.dbline 536
	.dbline 537
; 		 	 source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 538
; 			 mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 539
; 			 }
	xjmp L143
L186:
	.dbline 540
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L188
X134:
	lds R24,_analog_available
	cpi R24,1
	brne L188
X135:
	.dbline 540
	.dbline 541
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 542
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 543
; 			  }
	xjmp L143
L188:
	.dbline 544
; 		 else{
	.dbline 545
; 		 	  source = SET3_SDI34;
	ldi R24,24
	sts _source,R24
	.dbline 546
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 547
; 			  }
	.dbline 548
; 		 break;
	xjmp L143
L190:
	.dbline 551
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
	.dbline 551
	.dbline 552
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 553
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 554
; 			  }
	xjmp L143
L191:
	.dbline 555
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L193
X138:
	lds R24,_audio_source_max
	cpi R24,5
	brne L193
X139:
	.dbline 555
	.dbline 556
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 557
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 558
; 			  }
	xjmp L143
L193:
	.dbline 559
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L195
X140:
	.dbline 559
	.dbline 560
; 		 	  source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 561
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 562
; 			  }
	xjmp L143
L195:
	.dbline 563
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L197
X141:
	.dbline 563
	.dbline 564
; 		 	  source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 565
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 566
; 			  }
	xjmp L143
L197:
	.dbline 567
; 		 else{
	.dbline 568
; 	          source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 569
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 570
; 			  }
	.dbline 571
; 		 break;
	xjmp L143
L199:
	.dbline 574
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
	.dbline 574
	.dbline 575
; 		 	  source = SET2_ANALOG;
	ldi R24,15
	sts _source,R24
	.dbline 576
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 577
; 			  }
	xjmp L143
L200:
	.dbline 578
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L202
X144:
	lds R24,_audio_source_max
	cpi R24,5
	brne L202
X145:
	.dbline 578
	.dbline 579
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 580
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 581
; 			  }
	xjmp L143
L202:
	.dbline 582
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L204
X146:
	lds R24,_audio_source_max
	cpi R24,5
	brne L204
X147:
	.dbline 582
	.dbline 583
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 584
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 585
; 			  }
	xjmp L143
L204:
	.dbline 586
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L206
X148:
	.dbline 586
	.dbline 587
; 		 	  source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 588
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 589
; 			  }
	xjmp L143
L206:
	.dbline 590
; 		 else{
	.dbline 591
; 		 	  source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 592
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 593
; 			  }
	.dbline 594
; 		 break;
	xjmp L143
L208:
	.dbline 597
; 
; 	 case SET2_AES110:
; 		 if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L209
X149:
	.dbline 597
	.dbline 598
; 		 	  source = SET2_AES75;
	ldi R24,16
	sts _source,R24
	.dbline 599
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 600
; 			  }
	xjmp L143
L209:
	.dbline 601
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L211
X150:
	lds R24,_analog_available
	cpi R24,1
	brne L211
X151:
	.dbline 601
	.dbline 602
; 		 	  source = SET2_ANALOG;
	ldi R24,15
	sts _source,R24
	.dbline 603
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 604
; 			  }
	xjmp L143
L211:
	.dbline 605
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L213
X152:
	lds R24,_audio_source_max
	cpi R24,5
	brne L213
X153:
	.dbline 605
	.dbline 606
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 607
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 608
; 			  }
	xjmp L143
L213:
	.dbline 609
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L215
X154:
	lds R24,_audio_source_max
	cpi R24,5
	brne L215
X155:
	.dbline 609
	.dbline 610
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 611
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 612
; 			  }
	xjmp L143
L215:
	.dbline 613
; 		 else{
	.dbline 614
; 		 	 source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 615
; 			 mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 616
; 			 }
	.dbline 617
; 		 break;
	xjmp L143
L217:
	.dbline 621
; 	
; 	 
; 	 case SET2_SDI12:
; 		 if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L218
X156:
	.dbline 621
	.dbline 622
; 		 	 source = SET2_AES110;
	ldi R24,17
	sts _source,R24
	.dbline 623
; 			 mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 624
; 			 }
	xjmp L143
L218:
	.dbline 625
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L220
X157:
	.dbline 625
	.dbline 626
; 		 	 source = SET2_AES75;
	ldi R24,16
	sts _source,R24
	.dbline 627
; 			 mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 628
; 			 }
	xjmp L143
L220:
	.dbline 629
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L222
X158:
	lds R24,_analog_available
	cpi R24,1
	brne L222
X159:
	.dbline 629
	.dbline 630
; 		 	  source = SET2_ANALOG;
	ldi R24,15
	sts _source,R24
	.dbline 631
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 632
; 			  }
	xjmp L143
L222:
	.dbline 633
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L224
X160:
	lds R24,_audio_source_max
	cpi R24,5
	brne L224
X161:
	.dbline 633
	.dbline 634
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 635
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 636
; 			  }
	xjmp L143
L224:
	.dbline 637
; 		 else{
	.dbline 638
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 639
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 640
; 			  }
	.dbline 641
; 		 break;
	xjmp L143
L226:
	.dbline 644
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
	.dbline 644
	.dbline 645
; 		 	  source = SET2_SDI12;
	ldi R24,18
	sts _source,R24
	.dbline 646
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 647
; 			  }
	xjmp L143
L227:
	.dbline 648
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L229
X164:
	.dbline 648
	.dbline 649
; 		 	  source = SET2_AES110;
	ldi R24,17
	sts _source,R24
	.dbline 650
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 651
; 			  }
	xjmp L143
L229:
	.dbline 652
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L231
X165:
	.dbline 652
	.dbline 653
; 		 	  source = SET2_AES75;
	ldi R24,16
	sts _source,R24
	.dbline 654
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 655
; 			  }
	xjmp L143
L231:
	.dbline 656
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L233
X166:
	lds R24,_analog_available
	cpi R24,1
	brne L233
X167:
	.dbline 656
	.dbline 657
; 		 	  source = SET2_ANALOG;
	ldi R24,15
	sts _source,R24
	.dbline 658
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 659
; 			  }
	xjmp L143
L233:
	.dbline 660
; 		 else{
	.dbline 661
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 662
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 663
; 			  }
	.dbline 664
; 		 break;
	xjmp L143
L235:
	.dbline 667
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
	.dbline 667
	.dbline 668
; 		 	  source = SET2_SDI34;
	ldi R24,19
	sts _source,R24
	.dbline 669
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 670
; 			  }
	xjmp L143
L236:
	.dbline 671
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L238
X170:
	lds R24,_audio_source_max
	cpi R24,5
	brne L238
X171:
	.dbline 671
	.dbline 672
; 		 	  source = SET2_SDI12;
	ldi R24,18
	sts _source,R24
	.dbline 673
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 674
; 			  }
	xjmp L143
L238:
	.dbline 675
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L240
X172:
	.dbline 675
	.dbline 676
; 		 	  source = SET2_AES110;
	ldi R24,17
	sts _source,R24
	.dbline 677
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 678
; 			  }
	xjmp L143
L240:
	.dbline 679
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L242
X173:
	.dbline 679
	.dbline 680
; 		 	  source = SET2_AES75;
	ldi R24,16
	sts _source,R24
	.dbline 681
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 682
; 			  }
	xjmp L143
L242:
	.dbline 683
; 		 else{
	.dbline 684
; 		 	  source = SET2_ANALOG;
	ldi R24,15
	sts _source,R24
	.dbline 685
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 686
; 			  }
	.dbline 687
; 		 break;
	xjmp L143
L244:
	.dbline 690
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
	.dbline 690
	.dbline 691
; 		 	  source = SET3_ANALOG;
	ldi R24,20
	sts _source,R24
	.dbline 692
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 693
; 			  }
	xjmp L143
L245:
	.dbline 694
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L247
X176:
	lds R24,_audio_source_max
	cpi R24,5
	brne L247
X177:
	.dbline 694
	.dbline 695
; 		 	  source = SET2_SDI34;
	ldi R24,19
	sts _source,R24
	.dbline 696
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 697
; 			  }
	xjmp L143
L247:
	.dbline 698
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L249
X178:
	lds R24,_audio_source_max
	cpi R24,5
	brne L249
X179:
	.dbline 698
	.dbline 699
; 		 	  source = SET2_SDI12;
	ldi R24,18
	sts _source,R24
	.dbline 700
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 701
; 			  }
	xjmp L143
L249:
	.dbline 702
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L251
X180:
	.dbline 702
	.dbline 703
; 		 	  source = SET2_AES110;
	ldi R24,17
	sts _source,R24
	.dbline 704
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 705
; 			  }
	xjmp L143
L251:
	.dbline 706
; 		 else{
	.dbline 707
; 		 	  source = SET2_AES75;
	ldi R24,16
	sts _source,R24
	.dbline 708
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 709
; 			  } 
	.dbline 710
; 		 break;
	xjmp L143
L253:
	.dbline 713
; 
; 	 case SET3_AES110:
; 		 if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L254
X181:
	.dbline 713
	.dbline 714
; 		 	 source = SET3_AES75;
	ldi R24,21
	sts _source,R24
	.dbline 715
; 			 mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 716
; 			 }
	xjmp L143
L254:
	.dbline 717
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L256
X182:
	lds R24,_analog_available
	cpi R24,1
	brne L256
X183:
	.dbline 717
	.dbline 718
; 		 	  source = SET3_ANALOG;
	ldi R24,20
	sts _source,R24
	.dbline 719
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 720
; 			  }
	xjmp L143
L256:
	.dbline 721
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L258
X184:
	lds R24,_audio_source_max
	cpi R24,5
	brne L258
X185:
	.dbline 721
	.dbline 722
; 		 	  source = SET2_SDI34;
	ldi R24,19
	sts _source,R24
	.dbline 723
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 724
; 			  }
	xjmp L143
L258:
	.dbline 725
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L260
X186:
	lds R24,_audio_source_max
	cpi R24,5
	brne L260
X187:
	.dbline 725
	.dbline 726
; 		 	  source = SET2_SDI12;
	ldi R24,18
	sts _source,R24
	.dbline 727
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 728
; 			  }
	xjmp L143
L260:
	.dbline 729
; 		 else{ 
	.dbline 730
; 		 	   source = SET2_AES110;
	ldi R24,17
	sts _source,R24
	.dbline 731
; 			   mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 732
; 			   }
	.dbline 733
; 		 break;
	xjmp L143
L262:
	.dbline 737
; 	
; 	 
; 	 case SET3_SDI12:
; 		 if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L263
X188:
	.dbline 737
	.dbline 738
; 		 	 source = SET3_AES110;
	ldi R24,22
	sts _source,R24
	.dbline 739
; 			 mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 740
; 			 }
	xjmp L143
L263:
	.dbline 741
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L265
X189:
	.dbline 741
	.dbline 742
; 		 	 source = SET3_AES75;
	ldi R24,21
	sts _source,R24
	.dbline 743
; 			 mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 744
; 			 }
	xjmp L143
L265:
	.dbline 745
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L267
X190:
	lds R24,_analog_available
	cpi R24,1
	brne L267
X191:
	.dbline 745
	.dbline 746
; 		 	  source = SET3_ANALOG;
	ldi R24,20
	sts _source,R24
	.dbline 747
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 748
; 			  }
	xjmp L143
L267:
	.dbline 749
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L269
X192:
	lds R24,_audio_source_max
	cpi R24,5
	brne L269
X193:
	.dbline 749
	.dbline 750
; 		 	  source = SET2_SDI34;
	ldi R24,19
	sts _source,R24
	.dbline 751
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 752
; 			  }
	xjmp L143
L269:
	.dbline 753
; 		 else{
	.dbline 754
; 		 	  source = SET2_SDI12;
	ldi R24,18
	sts _source,R24
	.dbline 755
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 756
; 			  }
	.dbline 757
; 		 break;
	xjmp L143
L271:
	.dbline 760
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
	.dbline 760
	.dbline 761
; 		 	  source = SET3_SDI12;
	ldi R24,23
	sts _source,R24
	.dbline 762
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 763
; 			  }
	xjmp L143
L272:
	.dbline 764
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L274
X196:
	.dbline 764
	.dbline 765
; 		 	  source = SET3_AES110;
	ldi R24,22
	sts _source,R24
	.dbline 766
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 767
; 			  }
	xjmp L143
L274:
	.dbline 768
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L276
X197:
	.dbline 768
	.dbline 769
; 		 	 source = SET3_AES75;
	ldi R24,21
	sts _source,R24
	.dbline 770
; 			 mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 771
; 			 }
	xjmp L143
L276:
	.dbline 772
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L278
X198:
	lds R24,_analog_available
	cpi R24,1
	brne L278
X199:
	.dbline 772
	.dbline 773
; 		 	  source = SET3_ANALOG;
	ldi R24,20
	sts _source,R24
	.dbline 774
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 775
; 			  }
	xjmp L143
L278:
	.dbline 776
; 		 else{
	.dbline 777
; 		 	  source = SET2_SDI34;
	ldi R24,19
	sts _source,R24
	.dbline 778
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 779
; 			  }
	.dbline 780
; 		 break;
	xjmp L143
L142:
	.dbline 784
; 		 
; 	 
; 	 default:
; 			NOP();
	nop
	.dbline 785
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
	xcall push_xgset300C
	mov R10,R16
	.dbline -1
	.dbline 789
; 	}
; /**************************************************************************/
; void MODE5_TRANSLATE_PUSHBUTTONS(unsigned char data1)
; {
	.dbline 790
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
	.dbline 790
	.dbline 791
;  	if (input_refresh == YES){
	lds R24,_input_refresh
	cpi R24,1
	breq X468
	xjmp L283
X468:
X204:
	.dbline 791
	.dbline 792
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
	.dbline 794
; 	   case SOURCE_SCREEN:			// different source inputs
; 		 activity_counter = 0;		//reset the counter for supplementary screens
	clr R2
	clr R3
	sts _activity_counter+1,R3
	sts _activity_counter,R2
	.dbline 796
; 		 
; 		 communication_mode = SOURCE_SCREEN;
	ldi R24,1
	sts _communication_mode,R24
	.dbline 798
; 		 
;  		 if ((data1 & 0x02) != 0){ 	// input 4
	sbrs R10,1
	rjmp L291
X215:
	.dbline 798
	.dbline 799
;  	   	 	refresh = YES;	   //you must update the screen to acknowledge the change
	sts _refresh,R24
	.dbline 801
; 		 
; 			preset = 0;
	sts _preset,R2
	.dbline 802
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 803
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 805
; 			
; 			if ((input & 0x40) == 0){
	sbrc R24,6
	rjmp L293
X216:
	.dbline 805
	.dbline 806
; 			   input |=  0x40;	 // turn on input 4
	ori R24,64
	sts _input,R24
	.dbline 807
; 			   input &= ~0x16;   // turn off input 1-3
	andi R24,233
	sts _input,R24
	.dbline 808
; 			   input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 809
; 			   s_input_number = NO4;
	sts _s_input_number,R24
	.dbline 813
; 			   //if ((source == SDI12) || (source == SDI34)){
; 			   //	  s_input_number = NO2;
; 				  
; 			}
L293:
	.dbline 814
; 		 }
L291:
	.dbline 816
;  		 
; 		 if ((data1 & 0x08) != 0){ 	// input 3
	sbrs R10,3
	rjmp L295
X217:
	.dbline 816
	.dbline 817
;  	   	 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 819
; 		 
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 820
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 821
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 823
; 			
; 			if ((input & 0x10) == 0){
	sbrc R24,4
	rjmp L297
X218:
	.dbline 823
	.dbline 824
; 			   input |= 0x10;	 // turn on input 3
	ori R24,16
	sts _input,R24
	.dbline 825
; 			   input &= ~0x46;	 // turn off input 1,2 and 4
	andi R24,185
	sts _input,R24
	.dbline 826
; 			   input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	.dbline 827
; 			   s_input_number = NO3;
	sts _s_input_number,R24
	.dbline 831
; 			   //if ((source == SDI12) || (source == SDI34)){
; 			   //	  s_input_number = NO1;
; 				  
; 			}
L297:
	.dbline 832
; 		  }
L295:
	.dbline 834
;  		 
; 		 if ((data1 & 0x20) != 0){ 	// input 2
	sbrs R10,5
	rjmp L299
X219:
	.dbline 834
	.dbline 835
; 		 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 837
; 		 
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 838
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 839
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 841
; 			
; 			if ((input & 0x04) == 0){
	sbrc R24,2
	rjmp L301
X220:
	.dbline 841
	.dbline 842
; 			   input |= 0x04;	 // turn on input 2
	ori R24,4
	sts _input,R24
	.dbline 843
; 			   input &= ~0x52;	 // turn off input 1,3 and 4
	andi R24,173
	sts _input,R24
	.dbline 844
; 			   input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	.dbline 845
; 			   s_input_number = NO2;
	sts _s_input_number,R24
	.dbline 847
; 			   
; 			}
L301:
	.dbline 848
; 		 }
L299:
	.dbline 850
;  		 
; 		 if ((data1 & 0x40) != 0){ 	// input 1
	sbrs R10,6
	rjmp L303
X221:
	.dbline 850
	.dbline 851
; 		 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 853
; 		 
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 854
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 855
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 857
; 			
; 			if ((input & 0x02) == 0){
	sbrc R24,1
	rjmp L305
X222:
	.dbline 857
	.dbline 858
; 			   input |= 0x02;	 // turn on input 1
	ori R24,2
	sts _input,R24
	.dbline 859
; 			   input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 860
; 			   input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	.dbline 861
; 			   s_input_number = NO1;
	sts _s_input_number,R24
	.dbline 862
; 			}
L305:
	.dbline 863
; 		 }
L303:
	.dbline 867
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
	.dbline 867
	.dbline 868
; 			if ((data1 & 0x01) != 0){	 // preset D
	sbrs R10,0
	rjmp L309
X224:
	.dbline 868
	.dbline 869
; 		 	   screen = PRESET_SCREEN;	 //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 870
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 871
;  	   	 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 873
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	ldi R24,3
	sts _communication_mode,R24
	.dbline 875
; 		 
; 		 	   if ((input & 0x80) == 0){
	lds R2,_input
	sbrc R2,7
	rjmp L311
X225:
	.dbline 875
	.dbline 876
; 			   	  input |=  0x80;	  	 // turn on preset D
	mov R24,R2
	ori R24,128
	sts _input,R24
	.dbline 877
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 878
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 879
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 880
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 881
; 			   	  }
L311:
	.dbline 882
; 		 	}
L309:
	.dbline 884
; 		 	
; 			if ((data1 & 0x04) != 0){ 	// preset C
	sbrs R10,2
	rjmp L313
X226:
	.dbline 884
	.dbline 885
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 886
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 888
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 890
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	ldi R24,3
	sts _communication_mode,R24
	.dbline 892
; 		 
; 		 	   if ((input & 0x20) == 0){
	lds R2,_input
	sbrc R2,5
	rjmp L315
X227:
	.dbline 892
	.dbline 893
; 			   	  input |=  0x20;	  	 // turn on preset C
	mov R24,R2
	ori R24,32
	sts _input,R24
	.dbline 894
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 895
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 896
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 897
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 898
; 			   	  }
L315:
	.dbline 899
; 		 	}
L313:
	.dbline 901
; 		 	
; 			if ((data1 & 0x10) != 0){ 	// preset B
	sbrs R10,4
	rjmp L317
X228:
	.dbline 901
	.dbline 902
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 903
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 905
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 907
; 		 
; 		 	   communication_mode = PRESET_SCREEN;
	ldi R24,3
	sts _communication_mode,R24
	.dbline 909
; 		 
; 		 	   if ((input & 0x08) == 0){
	lds R2,_input
	sbrc R2,3
	rjmp L319
X229:
	.dbline 909
	.dbline 910
; 			   	  input |=  0x08;	  	 // turn on preset B
	mov R24,R2
	ori R24,8
	sts _input,R24
	.dbline 911
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 912
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 913
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 914
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 915
; 			   	  }
L319:
	.dbline 916
; 		 	}
L317:
	.dbline 918
; 		 	
; 			if ((data1 & 0x80) != 0){ 	// preset A
	sbrs R10,7
	rjmp L321
X230:
	.dbline 918
	.dbline 919
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 920
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 922
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 924
; 		 
; 		 	   communication_mode = PRESET_SCREEN;
	ldi R24,3
	sts _communication_mode,R24
	.dbline 926
; 		 
; 		 	   if ((input & 0x01) == 0){
	lds R2,_input
	sbrc R2,0
	rjmp L323
X231:
	.dbline 926
	.dbline 927
; 			   	  input |=  0x01;	  	 // turn on preset A
	mov R24,R2
	ori R24,1
	sts _input,R24
	.dbline 928
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 929
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 930
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 931
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 932
; 			   	  }
L323:
	.dbline 933
; 		    }
L321:
	.dbline 934
; 		   }
L307:
	.dbline 936
; 		   
; 		 SAVE_INPUT_SOURCE_INFORMATION();
	xcall _SAVE_INPUT_SOURCE_INFORMATION
	.dbline 937
; 		 PROCESS_AUDIO_SOURCE(source);
	lds R16,_source
	xcall _PROCESS_AUDIO_SOURCE
	.dbline 939
; 		 
; 		 break;
	xjmp L288
L325:
	.dbline 942
; 		 
; 	case PRESET_SCREEN:			// different mix inputs
; 		 activity_counter = 0;
	clr R2
	clr R3
	sts _activity_counter+1,R3
	sts _activity_counter,R2
	.dbline 943
; 		 screen_display = PRESET_SCREEN;	 // display the source screen
	ldi R24,3
	sts _screen_display,R24
	.dbline 946
;  		 //information_refresh = YES; // send preset information
; 		 
; 		 communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 947
; 		 communication_monitor_counter = 0;
	sts _communication_monitor_counter+1,R3
	sts _communication_monitor_counter,R2
	.dbline 949
; 		 
;  		 if ((data1 & 0x01) != 0){	 // preset D
	sbrs R10,0
	rjmp L326
X232:
	.dbline 949
	.dbline 950
; 		 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 951
; 		 	   screen = PRESET_SCREEN;	 //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 952
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 953
;  	   	 	   if (((input & 0x80) != 0) && (preset_selector == LEFT)){
	lds R2,_input
	sbrs R2,7
	rjmp L328
X233:
	lds R2,_preset_selector
	tst R2
	brne L328
X234:
	.dbline 953
	.dbline 954
; 			   	  input |=  0x80;	  	 // turn on preset D
	lds R24,_input
	ori R24,128
	sts _input,R24
	.dbline 955
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 956
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 957
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 958
; 				  preset_selector = RIGHT;
	ldi R24,1
	sts _preset_selector,R24
	.dbline 959
; 			   	  }
	xjmp L329
L328:
	.dbline 960
; 			   else if (((input & 0x80) != 0) && (preset_selector == RIGHT)){
	lds R2,_input
	sbrs R2,7
	rjmp L330
X235:
	lds R24,_preset_selector
	cpi R24,1
	brne L330
X236:
	.dbline 960
	.dbline 961
; 			   	  input |=  0x80;	  	 // turn on preset D
	mov R24,R2
	ori R24,128
	sts _input,R24
	.dbline 962
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 963
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 964
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 965
; 			   	  preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 966
; 			 	  }
	xjmp L331
L330:
	.dbline 967
; 			   else if (((input & 0x80) != 0) && (preset_selector == LEFT_AND_RIGHT)){
	lds R2,_input
	sbrs R2,7
	rjmp L332
X237:
	lds R24,_preset_selector
	cpi R24,2
	brne L332
X238:
	.dbline 967
	.dbline 968
; 			   	  input |=  0x80;	  	 // turn on preset D
	mov R24,R2
	ori R24,128
	sts _input,R24
	.dbline 969
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 970
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 971
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 972
; 			   	  preset_selector = LEFT_PLUS_RIGHT;
	ldi R24,3
	sts _preset_selector,R24
	.dbline 973
; 			 	  }
	xjmp L333
L332:
	.dbline 974
; 			   else if (((input & 0x80) != 0) && (preset_selector == LEFT_PLUS_RIGHT)){
	lds R2,_input
	sbrs R2,7
	rjmp L334
X239:
	lds R24,_preset_selector
	cpi R24,3
	brne L334
X240:
	.dbline 974
	.dbline 975
; 			   	  input &= ~0x80;		// turn off preset D
	mov R24,R2
	andi R24,127
	sts _input,R24
	.dbline 976
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 977
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 978
; 				  preset_selector = LEFT_AND_RIGHT_OFF;
	ldi R24,255
	sts _preset_selector,R24
	.dbline 979
; 			   	  }
	xjmp L335
L334:
	.dbline 980
; 			   else{
	.dbline 981
; 			   	  input |=  0x80;	  	 // turn on preset D
	lds R24,_input
	ori R24,128
	sts _input,R24
	.dbline 982
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 983
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 984
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 985
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 986
; 			   	  }
L335:
L333:
L331:
L329:
	.dbline 987
; 		 	}
L326:
	.dbline 988
; 		 	if ((data1 & 0x04) != 0){ 	// preset C
	sbrs R10,2
	rjmp L336
X241:
	.dbline 988
	.dbline 989
;  	   	 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 990
; 		 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 991
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 993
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
	.dbline 993
	.dbline 994
; 			   	  input |=  0x20;	  	 // turn on preset C
	lds R24,_input
	ori R24,32
	sts _input,R24
	.dbline 995
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 996
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 997
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 998
; 				  preset_selector = RIGHT;
	ldi R24,1
	sts _preset_selector,R24
	.dbline 999
; 			   	  }
	xjmp L339
L338:
	.dbline 1000
; 			   else if (((input & 0x20) != 0) && (preset_selector == RIGHT)){
	lds R2,_input
	sbrs R2,5
	rjmp L340
X244:
	lds R24,_preset_selector
	cpi R24,1
	brne L340
X245:
	.dbline 1000
	.dbline 1001
; 			   	  input |=  0x20;	  	 // turn on preset C
	mov R24,R2
	ori R24,32
	sts _input,R24
	.dbline 1002
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 1003
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 1004
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1005
; 				  preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 1006
; 			   	  }
	xjmp L341
L340:
	.dbline 1007
; 			   else if (((input & 0x20) != 0) && (preset_selector == LEFT_AND_RIGHT)){
	lds R2,_input
	sbrs R2,5
	rjmp L342
X246:
	lds R24,_preset_selector
	cpi R24,2
	brne L342
X247:
	.dbline 1007
	.dbline 1008
; 			   	  input |=  0x20;	  	 // turn on preset C
	mov R24,R2
	ori R24,32
	sts _input,R24
	.dbline 1009
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 1010
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 1011
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1012
; 				  preset_selector = LEFT_PLUS_RIGHT;
	ldi R24,3
	sts _preset_selector,R24
	.dbline 1013
; 			   	  }
	xjmp L343
L342:
	.dbline 1014
; 			   else if (((input & 0x20) != 0) && (preset_selector == LEFT_PLUS_RIGHT)){
	lds R2,_input
	sbrs R2,5
	rjmp L344
X248:
	lds R24,_preset_selector
	cpi R24,3
	brne L344
X249:
	.dbline 1014
	.dbline 1015
; 			   	  input &= ~0x20;		// turn off preset C
	mov R24,R2
	andi R24,223
	sts _input,R24
	.dbline 1016
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1017
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 1018
; 				  preset_selector = LEFT_AND_RIGHT_OFF;
	ldi R24,255
	sts _preset_selector,R24
	.dbline 1019
; 			   	  }
	xjmp L345
L344:
	.dbline 1020
; 			   else{
	.dbline 1021
; 			   	  input |=  0x20;	  	 // turn on preset C
	lds R24,_input
	ori R24,32
	sts _input,R24
	.dbline 1022
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 1023
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 1024
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1025
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 1026
; 			   	  }
L345:
L343:
L341:
L339:
	.dbline 1027
; 		 	}
L336:
	.dbline 1028
; 		 	if ((data1 & 0x10) != 0){ 	// preset B
	sbrs R10,4
	rjmp L346
X250:
	.dbline 1028
	.dbline 1029
;  	   	 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1030
; 		 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1031
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1033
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
	.dbline 1033
	.dbline 1034
; 			   	  input |=  0x08;	  	 // turn on preset B
	lds R24,_input
	ori R24,8
	sts _input,R24
	.dbline 1035
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 1036
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 1037
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1038
; 				  preset_selector = RIGHT;
	ldi R24,1
	sts _preset_selector,R24
	.dbline 1039
; 			   	  }
	xjmp L349
L348:
	.dbline 1040
; 			   else if (((input & 0x08) != 0) && (preset_selector == RIGHT)){
	lds R2,_input
	sbrs R2,3
	rjmp L350
X253:
	lds R24,_preset_selector
	cpi R24,1
	brne L350
X254:
	.dbline 1040
	.dbline 1041
; 			   	  input |=  0x08;	  	 // turn on preset B
	mov R24,R2
	ori R24,8
	sts _input,R24
	.dbline 1042
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 1043
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 1044
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1045
; 				  preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 1046
; 			   	  }
	xjmp L351
L350:
	.dbline 1047
; 			   else if (((input & 0x08) != 0) && (preset_selector == LEFT_AND_RIGHT)){
	lds R2,_input
	sbrs R2,3
	rjmp L352
X255:
	lds R24,_preset_selector
	cpi R24,2
	brne L352
X256:
	.dbline 1047
	.dbline 1048
; 			   	  input |=  0x08;	  	 // turn on preset B
	mov R24,R2
	ori R24,8
	sts _input,R24
	.dbline 1049
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 1050
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 1051
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1052
; 				  preset_selector = LEFT_PLUS_RIGHT;
	ldi R24,3
	sts _preset_selector,R24
	.dbline 1053
; 			   	  }
	xjmp L353
L352:
	.dbline 1054
; 			   else if (((input & 0x08) != 0) && (preset_selector == LEFT_PLUS_RIGHT)){
	lds R2,_input
	sbrs R2,3
	rjmp L354
X257:
	lds R24,_preset_selector
	cpi R24,3
	brne L354
X258:
	.dbline 1054
	.dbline 1055
; 			   	  input &= ~0x08;		// turn off preset B
	mov R24,R2
	andi R24,247
	sts _input,R24
	.dbline 1056
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1057
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 1058
; 				  preset_selector = LEFT_AND_RIGHT_OFF;
	ldi R24,255
	sts _preset_selector,R24
	.dbline 1059
; 			   	  }
	xjmp L355
L354:
	.dbline 1060
; 			   else{
	.dbline 1061
; 			   	  input |=  0x08;	  	 // turn on preset B
	lds R24,_input
	ori R24,8
	sts _input,R24
	.dbline 1062
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 1063
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 1064
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1065
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 1066
; 			   	  }
L355:
L353:
L351:
L349:
	.dbline 1067
; 		 	}
L346:
	.dbline 1068
; 		 	if ((data1 & 0x80) != 0){ 	// preset A
	sbrs R10,7
	rjmp L356
X259:
	.dbline 1068
	.dbline 1069
;  	   	 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1070
; 		 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1071
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1073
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
	.dbline 1073
	.dbline 1074
; 			   	  input |=  0x01;	  	 // turn on preset A
	lds R24,_input
	ori R24,1
	sts _input,R24
	.dbline 1075
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 1076
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 1077
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1078
; 				  preset_selector = RIGHT;
	ldi R24,1
	sts _preset_selector,R24
	.dbline 1079
; 			   	  }
	xjmp L359
L358:
	.dbline 1080
; 			   else if (((input & 0x01) != 0) && (preset_selector == RIGHT)){
	lds R2,_input
	sbrs R2,0
	rjmp L360
X262:
	lds R24,_preset_selector
	cpi R24,1
	brne L360
X263:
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
; 				  preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 1086
; 			   	  }
	xjmp L361
L360:
	.dbline 1087
; 			   else if (((input & 0x01) != 0) && (preset_selector == LEFT_AND_RIGHT)){
	lds R2,_input
	sbrs R2,0
	rjmp L362
X264:
	lds R24,_preset_selector
	cpi R24,2
	brne L362
X265:
	.dbline 1087
	.dbline 1088
; 			   	  input |=  0x01;	  	 // turn on preset A
	mov R24,R2
	ori R24,1
	sts _input,R24
	.dbline 1089
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 1090
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 1091
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1092
; 				  preset_selector = LEFT_PLUS_RIGHT;
	ldi R24,3
	sts _preset_selector,R24
	.dbline 1093
; 			   	  }
	xjmp L363
L362:
	.dbline 1094
; 			   else if (((input & 0x01) != 0) && (preset_selector == LEFT_PLUS_RIGHT)){
	lds R2,_input
	sbrs R2,0
	rjmp L364
X266:
	lds R24,_preset_selector
	cpi R24,3
	brne L364
X267:
	.dbline 1094
	.dbline 1095
; 			   	  input &= ~0x01;		// turn off preset A
	mov R24,R2
	andi R24,254
	sts _input,R24
	.dbline 1096
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1097
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 1098
; 				  preset_selector = LEFT_AND_RIGHT_OFF;
	ldi R24,255
	sts _preset_selector,R24
	.dbline 1099
; 			   	  }
	xjmp L365
L364:
	.dbline 1100
; 			   else{
	.dbline 1101
; 			   	  input |=  0x01;	  	 // turn on preset A
	lds R24,_input
	ori R24,1
	sts _input,R24
	.dbline 1102
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 1103
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 1104
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1105
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 1106
; 			   	  }
L365:
L363:
L361:
L359:
	.dbline 1107
; 		    }
L356:
	.dbline 1111
; 		 
; 		 // SOURCE CHANGES
; 		 
; 		 if ((data1 & 0x02) != 0){ 	// input 4
	sbrs R10,1
	rjmp L366
X268:
	.dbline 1111
	.dbline 1113
;  	   	 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 1114
; 		 	screen_display = INFORMATION_SCREEN;	 // display the source screen
	sts _screen_display,R2
	.dbline 1115
; 		 	preset = 0;
	sts _preset,R2
	.dbline 1116
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 1117
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 1118
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1120
; 		 
; 		 	communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 1122
; 		 
; 			if ((input & 0x40) == 0){
	lds R2,_input
	sbrc R2,6
	rjmp L368
X269:
	.dbline 1122
	.dbline 1123
; 			   input |=  0x40;	 // turn on input 4
	mov R24,R2
	ori R24,64
	sts _input,R24
	.dbline 1124
; 			   input &= ~0x16;   // turn off input 1-3
	andi R24,233
	sts _input,R24
	.dbline 1125
; 			   input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 1126
; 			   s_input_number = NO4;
	sts _s_input_number,R24
	.dbline 1127
; 			   }
L368:
	.dbline 1128
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 1129
; 		 }
L366:
	.dbline 1130
; 		 if ((data1 & 0x08) != 0){ 	// input 3
	sbrs R10,3
	rjmp L370
X270:
	.dbline 1130
	.dbline 1132
;  	   	 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 1133
; 		 	screen_display = INFORMATION_SCREEN;	 // display the source screen
	sts _screen_display,R2
	.dbline 1134
; 		 	preset = 0;
	sts _preset,R2
	.dbline 1135
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 1136
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 1137
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1139
; 		 
; 		 	communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 1141
; 		 
; 			if ((input & 0x10) == 0){
	lds R2,_input
	sbrc R2,4
	rjmp L372
X271:
	.dbline 1141
	.dbline 1142
; 			   input |= 0x10;	 // turn on input 3
	mov R24,R2
	ori R24,16
	sts _input,R24
	.dbline 1143
; 			   input &= ~0x46;	 // turn off input 1,2 and 4
	andi R24,185
	sts _input,R24
	.dbline 1144
; 			   input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	.dbline 1145
; 			   s_input_number = NO3;
	sts _s_input_number,R24
	.dbline 1146
; 			   }
L372:
	.dbline 1147
; 		  PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 1148
; 		 }
L370:
	.dbline 1149
;  		 if ((data1 & 0x20) != 0){ 	// input 2
	sbrs R10,5
	rjmp L374
X272:
	.dbline 1149
	.dbline 1151
; 		 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 1152
; 		 	screen_display = INFORMATION_SCREEN;	 // display the source screen
	sts _screen_display,R2
	.dbline 1153
; 		 	preset = 0;
	sts _preset,R2
	.dbline 1154
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 1155
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 1156
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1158
; 		    
; 			communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 1160
; 		 
; 			if ((input & 0x04) == 0){
	lds R2,_input
	sbrc R2,2
	rjmp L376
X273:
	.dbline 1160
	.dbline 1161
; 			   input |= 0x04;	 // turn on input 2
	mov R24,R2
	ori R24,4
	sts _input,R24
	.dbline 1162
; 			   input &= ~0x52;	 // turn off input 1,3 and 4
	andi R24,173
	sts _input,R24
	.dbline 1163
; 			   input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	.dbline 1164
; 			   s_input_number = NO2;
	sts _s_input_number,R24
	.dbline 1165
; 			   }
L376:
	.dbline 1166
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 1167
; 		 }
L374:
	.dbline 1168
;  		 if ((data1 & 0x40) != 0){ 	// input 1
	sbrs R10,6
	rjmp L378
X274:
	.dbline 1168
	.dbline 1170
; 		 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		    screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 1171
; 		 	screen_display = INFORMATION_SCREEN;	 // display the source screen
	sts _screen_display,R2
	.dbline 1172
; 		 	preset = 0;
	sts _preset,R2
	.dbline 1173
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 1174
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 1175
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1177
; 		 
; 		    communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 1179
; 		 
; 			if ((input & 0x02) == 0){
	lds R2,_input
	sbrc R2,1
	rjmp L380
X275:
	.dbline 1179
	.dbline 1180
; 			   input |= 0x02;	 // turn on input 1
	mov R24,R2
	ori R24,2
	sts _input,R24
	.dbline 1181
; 			   input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 1182
; 			   input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	.dbline 1183
; 			   s_input_number = NO1;
	sts _s_input_number,R24
	.dbline 1184
; 			   }
L380:
	.dbline 1185
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 1186
; 		 }
L378:
	.dbline 1187
; 		 SAVE_INPUT_SOURCE_INFORMATION();
	xcall _SAVE_INPUT_SOURCE_INFORMATION
	.dbline 1188
; 	  	 PROCESS_AUDIO_SOURCE(source);
	lds R16,_source
	xcall _PROCESS_AUDIO_SOURCE
	.dbline 1190
; 		 
; 		 break;
	xjmp L288
L382:
	.dbline 1193
; 	
; 	case LEFT_MIX_SCREEN:
; 		 refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1195
; 		 
; 		 communication_mode = LEFT_MIX_SCREEN;
	ldi R24,11
	sts _communication_mode,R24
	.dbline 1197
; 		 
; 		 if (preset_index == PRESETA){
	lds R2,_preset_index
	tst R2
	brne L383
X276:
	.dbline 1197
	.dbline 1198
; 			STORE_MIX_CHANNELS_VALUESA_L(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESA_L
	.dbline 1199
; 			REFRESH_MIX_OUTPUT_LEDSA_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSA_L
	.dbline 1200
; 			command1 = mix_channelsA_Ldata;
	lds R2,_mix_channelsA_Ldata
	sts _command1,R2
	.dbline 1201
; 			}
L383:
	.dbline 1203
; 		 
; 		 if (preset_index == PRESETB){
	lds R24,_preset_index
	cpi R24,1
	brne L385
X277:
	.dbline 1203
	.dbline 1204
; 		 	STORE_MIX_CHANNELS_VALUESB_L(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESB_L
	.dbline 1205
; 			REFRESH_MIX_OUTPUT_LEDSB_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSB_L
	.dbline 1206
; 			command1 = mix_channelsB_Ldata;
	lds R2,_mix_channelsB_Ldata
	sts _command1,R2
	.dbline 1207
; 			}
L385:
	.dbline 1209
; 		 
; 		 if (preset_index == PRESETC){
	lds R24,_preset_index
	cpi R24,2
	brne L387
X278:
	.dbline 1209
	.dbline 1210
; 		 	STORE_MIX_CHANNELS_VALUESC_L(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESC_L
	.dbline 1211
; 			REFRESH_MIX_OUTPUT_LEDSC_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSC_L
	.dbline 1212
; 			command1 = mix_channelsC_Ldata;
	lds R2,_mix_channelsC_Ldata
	sts _command1,R2
	.dbline 1213
; 			}
L387:
	.dbline 1215
; 		 
; 		 if (preset_index == PRESETD){
	lds R24,_preset_index
	cpi R24,3
	brne L389
X279:
	.dbline 1215
	.dbline 1216
; 		 	STORE_MIX_CHANNELS_VALUESD_L(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESD_L
	.dbline 1217
; 			REFRESH_MIX_OUTPUT_LEDSD_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSD_L
	.dbline 1218
; 			command1 = mix_channelsD_Ldata;
	lds R2,_mix_channelsD_Ldata
	sts _command1,R2
	.dbline 1219
; 			}
L389:
	.dbline 1221
; 			
; 		 user_change = YES;		   // do not show the MIX SETUP window
	ldi R24,1
	sts _user_change,R24
	.dbline 1223
; 		 		  
; 		 break;
	xjmp L288
L396:
	.dbline 1246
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
	.dbline 1248
; 		 
; 		 communication_mode = RIGHT_MIX_SCREEN;
	ldi R24,12
	sts _communication_mode,R24
	.dbline 1250
; 		 
; 		 if (preset_index == PRESETA){
	lds R2,_preset_index
	tst R2
	brne L397
X280:
	.dbline 1250
	.dbline 1251
; 			STORE_MIX_CHANNELS_VALUESA_R(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESA_R
	.dbline 1252
; 			REFRESH_MIX_OUTPUT_LEDSA_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSA_R
	.dbline 1253
; 			command2 = mix_channelsA_Rdata;
	lds R2,_mix_channelsA_Rdata
	sts _command2,R2
	.dbline 1254
; 			}
L397:
	.dbline 1255
; 		 if (preset_index == PRESETB){
	lds R24,_preset_index
	cpi R24,1
	brne L399
X281:
	.dbline 1255
	.dbline 1256
; 		    STORE_MIX_CHANNELS_VALUESB_R(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESB_R
	.dbline 1257
; 			REFRESH_MIX_OUTPUT_LEDSB_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSB_R
	.dbline 1258
; 			command2 = mix_channelsB_Rdata;
	lds R2,_mix_channelsB_Rdata
	sts _command2,R2
	.dbline 1259
; 			}
L399:
	.dbline 1260
; 		 if (preset_index == PRESETC){
	lds R24,_preset_index
	cpi R24,2
	brne L401
X282:
	.dbline 1260
	.dbline 1261
; 		 	STORE_MIX_CHANNELS_VALUESC_R(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESC_R
	.dbline 1262
; 			REFRESH_MIX_OUTPUT_LEDSC_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSC_R
	.dbline 1263
; 			command2 = mix_channelsC_Rdata;
	lds R2,_mix_channelsC_Rdata
	sts _command2,R2
	.dbline 1264
; 			}
L401:
	.dbline 1265
; 		 if (preset_index == PRESETD){
	lds R24,_preset_index
	cpi R24,3
	brne L403
X283:
	.dbline 1265
	.dbline 1266
; 		 	STORE_MIX_CHANNELS_VALUESD_R(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESD_R
	.dbline 1267
; 			REFRESH_MIX_OUTPUT_LEDSD_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSD_R
	.dbline 1268
; 			command2 = mix_channelsD_Rdata;
	lds R2,_mix_channelsD_Rdata
	sts _command2,R2
	.dbline 1269
; 			}
L403:
	.dbline 1271
; 			
; 		 user_change = YES;		   // do not show the MIX SETUP window
	ldi R24,1
	sts _user_change,R24
	.dbline 1273
; 		 		  
; 		 break;
	xjmp L288
L287:
	.dbline 1277
; 		 
; 	default:			// different source inputs
;  		 //refresh = YES;	   //you must update the screen to acknowledge the change
; 		 PROCESS_AUDIO_SOURCE(source);
	lds R16,_source
	xcall _PROCESS_AUDIO_SOURCE
	.dbline 1278
; 		 activity_counter = 0;		//reset the counter for supplementary screens
	clr R2
	clr R3
	sts _activity_counter+1,R3
	sts _activity_counter,R2
	.dbline 1280
; 
; 		 communication_monitor_counter = 0;
	sts _communication_monitor_counter+1,R3
	sts _communication_monitor_counter,R2
	.dbline 1282
; 		 		   
; 		 if (mode5_setup != SET1){
	lds R24,_mode5_setup
	cpi R24,1
	brne X478
	xjmp L405
X478:
X284:
	.dbline 1282
	.dbline 1283
; 			if ((data1 & 0x01) != 0){	 // preset D
	sbrs R10,0
	rjmp L407
X285:
	.dbline 1283
	.dbline 1284
; 		 	   screen = PRESET_SCREEN;	 //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1285
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1287
;  	   	 	   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 1289
; 		 
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1290
; 		 	   if ((input & 0x80) == 0){
	lds R2,_input
	sbrc R2,7
	rjmp L409
X286:
	.dbline 1290
	.dbline 1291
; 			   	  input |=  0x80;	  	 // turn on preset D
	mov R24,R2
	ori R24,128
	sts _input,R24
	.dbline 1292
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 1293
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 1294
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1295
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 1296
; 			   	  }
L409:
	.dbline 1297
; 		 	}
L407:
	.dbline 1298
; 		 	if ((data1 & 0x04) != 0){ 	// preset C
	sbrs R10,2
	rjmp L411
X287:
	.dbline 1298
	.dbline 1299
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1300
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1303
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 1305
; 		 			   
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1306
; 		 	   if ((input & 0x20) == 0){
	lds R2,_input
	sbrc R2,5
	rjmp L413
X288:
	.dbline 1306
	.dbline 1307
; 			   	  input |=  0x20;	  	 // turn on preset C
	mov R24,R2
	ori R24,32
	sts _input,R24
	.dbline 1308
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 1309
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 1310
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1311
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 1312
; 			   	  }
L413:
	.dbline 1313
; 		 	}
L411:
	.dbline 1314
; 		 	if ((data1 & 0x10) != 0){ 	// preset B
	sbrs R10,4
	rjmp L415
X289:
	.dbline 1314
	.dbline 1315
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1316
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1319
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 1321
; 		 
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1322
; 		 	   if ((input & 0x08) == 0){
	lds R2,_input
	sbrc R2,3
	rjmp L417
X290:
	.dbline 1322
	.dbline 1323
; 			   	  input |=  0x08;	  	 // turn on preset B
	mov R24,R2
	ori R24,8
	sts _input,R24
	.dbline 1324
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 1325
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 1326
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1327
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 1328
; 			   	  }
L417:
	.dbline 1329
; 		 	}
L415:
	.dbline 1330
; 		 	if ((data1 & 0x80) != 0){ 	// preset A
	sbrs R10,7
	rjmp L419
X291:
	.dbline 1330
	.dbline 1331
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1332
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1335
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 1337
; 		 
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1338
; 		 	   if ((input & 0x01) == 0){
	lds R2,_input
	sbrc R2,0
	rjmp L421
X292:
	.dbline 1338
	.dbline 1339
; 			   	  input |=  0x01;	  	 // turn on preset A
	mov R24,R2
	ori R24,1
	sts _input,R24
	.dbline 1340
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 1341
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 1342
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1343
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 1344
; 			   	  }
L421:
	.dbline 1345
; 		    }
L419:
	.dbline 1346
;  		  }
L405:
	.dbline 1348
; 		  
; 		 if ((data1 & 0x02) != 0){ 	// input 4
	sbrs R10,1
	rjmp L423
X293:
	.dbline 1348
	.dbline 1349
;  	   	 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
	ldi R24,4999
	ldi R25,19
	sts _activity_counter+1,R25
	sts _activity_counter,R24
	.dbline 1352
; 		 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	//screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1353
; 		 	input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 1354
; 			preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 1355
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1357
; 		 	
; 			communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 1359
; 		    
; 			if ((input & 0x40) == 0){
	lds R2,_input
	sbrc R2,6
	rjmp L425
X294:
	.dbline 1359
	.dbline 1360
; 			   input |=  0x40;	 // turn on input 4
	mov R24,R2
	ori R24,64
	sts _input,R24
	.dbline 1361
; 			   input &= ~0x16;   // turn off input 1-3
	andi R24,233
	sts _input,R24
	.dbline 1362
; 			   input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 1363
; 			   s_input_number = NO4;
	sts _s_input_number,R24
	.dbline 1364
; 			   }
L425:
	.dbline 1365
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 1366
; 		 }
L423:
	.dbline 1367
; 		 if ((data1 & 0x08) != 0){ 	// input 3
	sbrs R10,3
	rjmp L427
X295:
	.dbline 1367
	.dbline 1368
;  	   	 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
	ldi R24,4999
	ldi R25,19
	sts _activity_counter+1,R25
	sts _activity_counter,R24
	.dbline 1370
; 		 	
; 			communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 1374
; 						
; 			//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	//screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1375
; 		 	input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 1376
; 			preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 1377
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1378
; 		 	if ((input & 0x10) == 0){
	lds R2,_input
	sbrc R2,4
	rjmp L429
X296:
	.dbline 1378
	.dbline 1379
; 			   input |= 0x10;	 // turn on input 3
	mov R24,R2
	ori R24,16
	sts _input,R24
	.dbline 1380
; 			   input &= ~0x46;	 // turn off input 1,2 and 4
	andi R24,185
	sts _input,R24
	.dbline 1381
; 			   input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	.dbline 1382
; 			   s_input_number = NO3;
	sts _s_input_number,R24
	.dbline 1383
; 			   }
L429:
	.dbline 1384
; 		  PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 1385
; 		 }
L427:
	.dbline 1386
;  		 if ((data1 & 0x20) != 0){ 	// input 2
	sbrs R10,5
	rjmp L431
X297:
	.dbline 1386
	.dbline 1387
; 		 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
	ldi R24,4999
	ldi R25,19
	sts _activity_counter+1,R25
	sts _activity_counter,R24
	.dbline 1389
; 		 	
; 			communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 1393
; 			
; 			//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	//screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1394
; 		 	input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 1395
; 			preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 1396
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1397
; 		 	if ((input & 0x04) == 0){
	lds R2,_input
	sbrc R2,2
	rjmp L433
X298:
	.dbline 1397
	.dbline 1398
; 			   input |= 0x04;	 // turn on input 2
	mov R24,R2
	ori R24,4
	sts _input,R24
	.dbline 1399
; 			   input &= ~0x52;	 // turn off input 1,3 and 4
	andi R24,173
	sts _input,R24
	.dbline 1400
; 			   input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	.dbline 1401
; 			   s_input_number = NO2;
	sts _s_input_number,R24
	.dbline 1402
; 			   }
L433:
	.dbline 1403
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 1404
; 		 }
L431:
	.dbline 1405
;  		 if ((data1 & 0x40) != 0){ 	// input 1
	sbrs R10,6
	rjmp L435
X299:
	.dbline 1405
	.dbline 1406
; 		 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
	ldi R24,4999
	ldi R25,19
	sts _activity_counter+1,R25
	sts _activity_counter,R24
	.dbline 1408
; 		 	
; 			communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 1412
; 			
; 			//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		    //screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1413
; 		 	input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 1414
; 			preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 1415
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1416
; 		    if ((input & 0x02) == 0){
	lds R2,_input
	sbrc R2,1
	rjmp L437
X300:
	.dbline 1416
	.dbline 1417
; 			   input |= 0x02;	 // turn on input 1
	mov R24,R2
	ori R24,2
	sts _input,R24
	.dbline 1418
; 			   input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 1419
; 			   input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	.dbline 1420
; 			   s_input_number = NO1;
	sts _s_input_number,R24
	.dbline 1421
; 			   }
L437:
	.dbline 1422
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 1423
; 		 }
L435:
	.dbline 1424
; 	  SAVE_INPUT_SOURCE_INFORMATION();
	xcall _SAVE_INPUT_SOURCE_INFORMATION
	.dbline 1425
; 	  PROCESS_AUDIO_SOURCE(source);
	lds R16,_source
	xcall _PROCESS_AUDIO_SOURCE
	.dbline 1426
; 	  }
L288:
	.dbline 1428
;  	 //PORTA = OUTPUT_LEDS(input, 0xFF);
; 	 SHIFT_OUT_LEDS();
	xcall _SHIFT_OUT_LEDS
	.dbline 1429
; 	 input_refresh = NO;
	clr R2
	sts _input_refresh,R2
	.dbline 1430
;  	 }
	.dbline 1431
;    }
	xjmp L283
L282:
	.dbline 1433
;   
;  else if (mode5_setup == SET1){
	lds R24,_mode5_setup
	cpi R24,1
	breq X479
	xjmp L441
X479:
X301:
	.dbline 1433
	.dbline 1434
;   if (input_refresh == YES){
	lds R24,_input_refresh
	cpi R24,1
	breq X480
	xjmp L443
X480:
X302:
	.dbline 1434
	.dbline 1435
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
	.dbline 1438
; 	case SOURCE_SCREEN:			// different source inputs
; 		 //screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 activity_counter = 0;		//reset the counter for supplementary screens
	clr R2
	clr R3
	sts _activity_counter+1,R3
	sts _activity_counter,R2
	.dbline 1440
; 		 
; 		 communication_monitor_counter = 0;
	sts _communication_monitor_counter+1,R3
	sts _communication_monitor_counter,R2
	.dbline 1442
; 		 
;  		 if ((data1 & 0x02) != 0){ 	// input 4
	sbrs R10,1
	rjmp L449
X313:
	.dbline 1442
	.dbline 1443
;  	   	 	preset = 0;
	sts _preset,R2
	.dbline 1444
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 1445
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 1447
; 			
; 			if ((input & 0x40) == 0){
	sbrc R24,6
	rjmp L451
X314:
	.dbline 1447
	.dbline 1448
; 			   input |=  0x40;	 // turn on input 4
	ori R24,64
	sts _input,R24
	.dbline 1449
; 			   input &= ~0x16;   // turn off input 1-3
	andi R24,233
	sts _input,R24
	.dbline 1450
; 			   input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 1451
; 			   s_input_number = NO4;
	sts _s_input_number,R24
	.dbline 1455
; 			   //if ((source == SDI12) || (source == SDI34)){
; 			   //	  s_input_number = NO2;
; 				//  }
;     		}
L451:
	.dbline 1456
; 		 }
L449:
	.dbline 1457
;  		 if ((data1 & 0x08) != 0){ 	// input 3
	sbrs R10,3
	rjmp L453
X315:
	.dbline 1457
	.dbline 1458
;  	   	 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1459
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 1460
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 1462
; 			
; 			if ((input & 0x10) == 0){
	sbrc R24,4
	rjmp L455
X316:
	.dbline 1462
	.dbline 1463
; 			   input |= 0x10;	 // turn on input 3
	ori R24,16
	sts _input,R24
	.dbline 1464
; 			   input &= ~0x46;	 // turn off input 1,2 and 4
	andi R24,185
	sts _input,R24
	.dbline 1465
; 		   	   input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	.dbline 1466
; 			   s_input_number = NO3;
	sts _s_input_number,R24
	.dbline 1470
; 			   //if ((source == SDI12) || (source == SDI34)){
; 			//	  s_input_number = NO1;
; 			//	  }
; 			}
L455:
	.dbline 1471
; 		  }
L453:
	.dbline 1472
;  		 if ((data1 & 0x20) != 0){ 	// input 2
	sbrs R10,5
	rjmp L457
X317:
	.dbline 1472
	.dbline 1473
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1474
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 1475
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 1477
; 			
; 			if ((input & 0x04) == 0){
	sbrc R24,2
	rjmp L459
X318:
	.dbline 1477
	.dbline 1478
; 			   input |= 0x04;	 // turn on input 2
	ori R24,4
	sts _input,R24
	.dbline 1479
; 			   input &= ~0x52;	 // turn off input 1,3 and 4
	andi R24,173
	sts _input,R24
	.dbline 1480
; 			   input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	.dbline 1481
; 			   s_input_number = NO2;
	sts _s_input_number,R24
	.dbline 1482
; 			}
L459:
	.dbline 1483
; 		 }
L457:
	.dbline 1484
;  		 if ((data1 & 0x40) != 0){ 	// input 1
	sbrs R10,6
	rjmp L461
X319:
	.dbline 1484
	.dbline 1485
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1486
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 1487
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 1489
; 			
; 			if ((input & 0x02) == 0){
	sbrc R24,1
	rjmp L463
X320:
	.dbline 1489
	.dbline 1490
; 			   input |= 0x02;	 // turn on input 1
	ori R24,2
	sts _input,R24
	.dbline 1491
; 			   input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 1492
; 			   input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	.dbline 1493
; 			   s_input_number = NO1;
	sts _s_input_number,R24
	.dbline 1494
; 			}
L463:
	.dbline 1495
; 		 }
L461:
	.dbline 1501
;  		 
; 		 // PRESET CHANGES
; 		 
; 		 //if (format > PCM){
; 		    
; 			if ((data1 & 0x01) != 0){	 // preset D
	sbrs R10,0
	rjmp L465
X321:
	.dbline 1501
	.dbline 1502
; 		 	   screen = PRESET_SCREEN;	 //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1503
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1506
;  	   	 	   //information_refresh = YES; // send preset information
; 			   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 1508
; 		 
; 		 	   if ((input & 0x80) == 0){
	lds R2,_input
	sbrc R2,7
	rjmp L467
X322:
	.dbline 1508
	.dbline 1509
; 			   	  input |=  0x80;	  	 // turn on preset D
	mov R24,R2
	ori R24,128
	sts _input,R24
	.dbline 1510
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 1511
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 1512
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1513
; 				  preset_index = PRESETD;
	ldi R24,3
	sts _preset_index,R24
	.dbline 1514
; 			   	  }
	xjmp L468
L467:
	.dbline 1515
; 			   else{
	.dbline 1516
; 			   	  input &= ~0x80;		// turn off preset D
	lds R24,_input
	andi R24,127
	sts _input,R24
	.dbline 1517
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1518
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 1519
; 			   	  preset_index = PRESETD;
	ldi R24,3
	sts _preset_index,R24
	.dbline 1520
; 			   	  }
L468:
	.dbline 1521
; 		 	}
L465:
	.dbline 1522
; 		 	if ((data1 & 0x04) != 0){ 	// preset C
	sbrs R10,2
	rjmp L469
X323:
	.dbline 1522
	.dbline 1523
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1524
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1527
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 1529
; 		 
; 			   if ((input & 0x20) == 0){
	lds R2,_input
	sbrc R2,5
	rjmp L471
X324:
	.dbline 1529
	.dbline 1530
; 			   	  input |=  0x20;	  	 // turn on preset C
	mov R24,R2
	ori R24,32
	sts _input,R24
	.dbline 1531
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 1532
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 1533
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1534
; 			   	  preset_index = PRESETC;
	ldi R24,2
	sts _preset_index,R24
	.dbline 1535
; 			   	  }
	xjmp L472
L471:
	.dbline 1536
; 			   else{
	.dbline 1537
; 			   	  input &= ~0x20;		// turn off preset C
	lds R24,_input
	andi R24,223
	sts _input,R24
	.dbline 1538
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1539
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 1540
; 			   	  preset_index = PRESETC;
	ldi R24,2
	sts _preset_index,R24
	.dbline 1541
; 			   	  }
L472:
	.dbline 1542
; 		 	}
L469:
	.dbline 1543
; 		 	if ((data1 & 0x10) != 0){ 	// preset B
	sbrs R10,4
	rjmp L473
X325:
	.dbline 1543
	.dbline 1544
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1545
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1548
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 1550
; 		 
; 			   if ((input & 0x08) == 0){
	lds R2,_input
	sbrc R2,3
	rjmp L475
X326:
	.dbline 1550
	.dbline 1551
; 			   	  input |=  0x08;	  	 // turn on preset B
	mov R24,R2
	ori R24,8
	sts _input,R24
	.dbline 1552
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 1553
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 1554
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1555
; 			   	  preset_index = PRESETB;
	ldi R24,1
	sts _preset_index,R24
	.dbline 1556
; 			   	  }
	xjmp L476
L475:
	.dbline 1557
; 			   else{
	.dbline 1558
; 			   	  input &= ~0x08;		// turn off preset B
	lds R24,_input
	andi R24,247
	sts _input,R24
	.dbline 1559
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1560
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 1561
; 			   	  preset_index = PRESETB;
	ldi R24,1
	sts _preset_index,R24
	.dbline 1562
; 			   	  }
L476:
	.dbline 1563
; 		 	}
L473:
	.dbline 1564
; 		 	if ((data1 & 0x80) != 0){ 	// preset A
	sbrs R10,7
	rjmp L477
X327:
	.dbline 1564
	.dbline 1565
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1566
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1569
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 1571
; 		 
; 			   if ((input & 0x01) == 0){
	lds R2,_input
	sbrc R2,0
	rjmp L479
X328:
	.dbline 1571
	.dbline 1572
; 			   	  input |=  0x01;	  	 // turn on preset A
	mov R24,R2
	ori R24,1
	sts _input,R24
	.dbline 1573
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 1574
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 1575
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1576
; 			   	  preset_index = PRESETA;
	clr R2
	sts _preset_index,R2
	.dbline 1577
; 			   	  }
	xjmp L480
L479:
	.dbline 1578
; 			   else{
	.dbline 1579
; 			   	  input &= ~0x01;		// turn off preset A
	lds R24,_input
	andi R24,254
	sts _input,R24
	.dbline 1580
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1581
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 1582
; 			   	  preset_index = PRESETA;
	sts _preset_index,R2
	.dbline 1583
; 			   	  }
L480:
	.dbline 1584
; 		    }
L477:
	.dbline 1586
; 			
; 		 SAVE_INPUT_SOURCE_INFORMATION();
	xcall _SAVE_INPUT_SOURCE_INFORMATION
	.dbline 1587
; 		 break;
	xjmp L446
L481:
	.dbline 1590
; 			 
; 	case PRESET_SCREEN:			// different mix inputs
; 		 activity_counter = 0;
	clr R2
	clr R3
	sts _activity_counter+1,R3
	sts _activity_counter,R2
	.dbline 1591
; 		 screen_display = PRESET_SCREEN;	 // display the source screen
	ldi R24,3
	sts _screen_display,R24
	.dbline 1595
;  		 //refresh = YES;	   //you must update the screen to acknowledge the change
; 		 //information_refresh = YES; // send preset information
; 		 
; 		 communication_monitor_counter = 0;
	sts _communication_monitor_counter+1,R3
	sts _communication_monitor_counter,R2
	.dbline 1596
; 		 communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 1598
; 		 
;  		 if ((data1 & 0x01) != 0){	// preset D
	sbrs R10,0
	rjmp L482
X329:
	.dbline 1598
	.dbline 1599
;  	   	 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1600
; 		    if ((input & 0x80) == 0){
	lds R2,_input
	sbrc R2,7
	rjmp L484
X330:
	.dbline 1600
	.dbline 1601
; 			   input |=  0x80;	  	 // turn on preset D
	mov R24,R2
	ori R24,128
	sts _input,R24
	.dbline 1602
; 			   input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 1603
; 			   preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 1604
; 			   preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1605
; 			   preset_index = PRESETD;
	ldi R24,3
	sts _preset_index,R24
	.dbline 1606
; 			   }
	xjmp L485
L484:
	.dbline 1607
; 			else{
	.dbline 1608
; 			   input &= ~0x80;		// turn off preset D
	lds R24,_input
	andi R24,127
	sts _input,R24
	.dbline 1609
; 			   preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1610
; 			   preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 1611
; 			   preset_index = PRESETD;
	ldi R24,3
	sts _preset_index,R24
	.dbline 1612
; 			   }
L485:
	.dbline 1613
; 		 }
L482:
	.dbline 1614
;  		 if ((data1 & 0x04) != 0){ 	// preset C
	sbrs R10,2
	rjmp L486
X331:
	.dbline 1614
	.dbline 1615
;  	   	 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1616
; 		    if ((input & 0x20) == 0){
	lds R2,_input
	sbrc R2,5
	rjmp L488
X332:
	.dbline 1616
	.dbline 1617
; 			   input |=  0x20;	  	 // turn on preset C
	mov R24,R2
	ori R24,32
	sts _input,R24
	.dbline 1618
; 			   input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 1619
; 			   preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 1620
; 			   preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1621
; 			   preset_index = PRESETC;
	ldi R24,2
	sts _preset_index,R24
	.dbline 1622
; 			   }
	xjmp L489
L488:
	.dbline 1623
; 			else{
	.dbline 1624
; 			   input &= ~0x20;		// turn off preset C
	lds R24,_input
	andi R24,223
	sts _input,R24
	.dbline 1625
; 			   preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1626
; 			   preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 1627
; 			   preset_index = PRESETC;
	ldi R24,2
	sts _preset_index,R24
	.dbline 1628
; 			   }
L489:
	.dbline 1629
; 		 }
L486:
	.dbline 1630
;  		 if ((data1 & 0x10) != 0){ 	// preset B
	sbrs R10,4
	rjmp L490
X333:
	.dbline 1630
	.dbline 1631
;  	   	 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1632
; 		    if ((input & 0x08) == 0){
	lds R2,_input
	sbrc R2,3
	rjmp L492
X334:
	.dbline 1632
	.dbline 1633
; 			   input |=  0x08;	  	 // turn on preset B
	mov R24,R2
	ori R24,8
	sts _input,R24
	.dbline 1634
; 			   input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 1635
; 			   preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 1636
; 			   preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1637
; 			   preset_index = PRESETB;
	ldi R24,1
	sts _preset_index,R24
	.dbline 1638
; 			   }
	xjmp L493
L492:
	.dbline 1639
; 			else{
	.dbline 1640
; 			   input &= ~0x08; 		// turn off preset B
	lds R24,_input
	andi R24,247
	sts _input,R24
	.dbline 1641
; 			   preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1642
; 			   preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 1643
; 			   preset_index = PRESETB;
	ldi R24,1
	sts _preset_index,R24
	.dbline 1644
; 			   }
L493:
	.dbline 1645
; 		 }
L490:
	.dbline 1646
;  		 if ((data1 & 0x80) != 0){ 	// preset A
	sbrs R10,7
	rjmp L494
X335:
	.dbline 1646
	.dbline 1647
;  	   	 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1648
; 		    if ((input & 0x01) == 0){
	lds R2,_input
	sbrc R2,0
	rjmp L496
X336:
	.dbline 1648
	.dbline 1649
; 			   input |=  0x01;	  	 // turn on preset A
	mov R24,R2
	ori R24,1
	sts _input,R24
	.dbline 1650
; 			   input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 1651
; 			   preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 1652
; 			   preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1653
; 			   preset_index = PRESETA;
	clr R2
	sts _preset_index,R2
	.dbline 1654
; 			   }
	xjmp L497
L496:
	.dbline 1655
; 			else{
	.dbline 1656
; 			   input &= ~0x01;		// turn off preset A
	lds R24,_input
	andi R24,254
	sts _input,R24
	.dbline 1657
; 			   preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1658
; 			   preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 1659
; 			   preset_index = PRESETA;
	sts _preset_index,R2
	.dbline 1660
; 			   }
L497:
	.dbline 1661
; 		 }
L494:
	.dbline 1665
; 		 
; 		 // SOURCE CHANGES
; 		 
; 		 if ((data1 & 0x02) != 0){ 	// input 4
	sbrs R10,1
	rjmp L498
X337:
	.dbline 1665
	.dbline 1667
;  	   	 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 1669
; 		 	//screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1671
; 		    
; 			communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 1673
; 		 
; 			if ((input & 0x40) == 0){
	lds R2,_input
	sbrc R2,6
	rjmp L500
X338:
	.dbline 1673
	.dbline 1674
; 			   input |=  0x40;	 // turn on input 4
	mov R24,R2
	ori R24,64
	sts _input,R24
	.dbline 1675
; 			   input &= ~0x16;   // turn off input 1-3
	andi R24,233
	sts _input,R24
	.dbline 1676
; 		   	   input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 1677
; 			   s_input_number = NO4;
	sts _s_input_number,R24
	.dbline 1681
; 			   //if ((source == SDI12) || (source == SDI34)){
; 			//	  s_input_number = NO2;
; 				//  }
; 			   }
L500:
	.dbline 1682
; 		 }
L498:
	.dbline 1683
; 		 if ((data1 & 0x08) != 0){ 	// input 3
	sbrs R10,3
	rjmp L502
X339:
	.dbline 1683
	.dbline 1685
;  	   	 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 1687
; 		 	
; 			communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 1690
; 		 
; 			//screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1691
; 		    if ((input & 0x10) == 0){
	lds R2,_input
	sbrc R2,4
	rjmp L504
X340:
	.dbline 1691
	.dbline 1692
; 			   input |= 0x10;	 // turn on input 3
	mov R24,R2
	ori R24,16
	sts _input,R24
	.dbline 1693
; 			   input &= ~0x46;	 // turn off input 1,2 and 4
	andi R24,185
	sts _input,R24
	.dbline 1694
; 		   	   input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	.dbline 1695
; 			   s_input_number = NO3;
	sts _s_input_number,R24
	.dbline 1699
; 			   //if ((source == SDI12) || (source == SDI34)){
; 				//  s_input_number = NO1;
; 				 // }
; 			   }
L504:
	.dbline 1700
; 		  }
L502:
	.dbline 1701
;  		 if ((data1 & 0x20) != 0){ 	// input 2
	sbrs R10,5
	rjmp L506
X341:
	.dbline 1701
	.dbline 1703
; 		 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 1705
; 		 	
; 			communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 1708
; 		 
; 			//screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1709
; 		    if ((input & 0x04) == 0){
	lds R2,_input
	sbrc R2,2
	rjmp L508
X342:
	.dbline 1709
	.dbline 1710
; 			   input |= 0x04;	 // turn on input 2
	mov R24,R2
	ori R24,4
	sts _input,R24
	.dbline 1711
; 			   input &= ~0x52;	 // turn off input 1,3 and 4
	andi R24,173
	sts _input,R24
	.dbline 1712
; 			   input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	.dbline 1713
; 			   s_input_number = NO2;
	sts _s_input_number,R24
	.dbline 1714
; 			   }
L508:
	.dbline 1715
; 		 }
L506:
	.dbline 1716
;  		 if ((data1 & 0x40) != 0){ 	// input 1
	sbrs R10,6
	rjmp L510
X343:
	.dbline 1716
	.dbline 1718
; 		 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		    screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 1720
; 		 	
; 			communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 1723
; 		 
; 			//screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1724
; 		    if ((input & 0x02) == 0){
	lds R2,_input
	sbrc R2,1
	rjmp L512
X344:
	.dbline 1724
	.dbline 1725
; 			   input |= 0x02;	 // turn on input 1
	mov R24,R2
	ori R24,2
	sts _input,R24
	.dbline 1726
; 			   input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 1727
; 			   input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	.dbline 1728
; 			   s_input_number = NO1;
	sts _s_input_number,R24
	.dbline 1729
; 			   }
L512:
	.dbline 1730
; 		 }
L510:
	.dbline 1731
; 		 SAVE_INPUT_SOURCE_INFORMATION();
	xcall _SAVE_INPUT_SOURCE_INFORMATION
	.dbline 1732
; 		 break;
	xjmp L446
L514:
	.dbline 1735
; 	
; 	case LEFT_MIX_SCREEN:
; 		 refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1737
; 		 
; 		 communication_mode = LEFT_MIX_SCREEN;
	ldi R24,11
	sts _communication_mode,R24
	.dbline 1739
; 		 
; 		 if (preset_index == PRESETA){
	lds R2,_preset_index
	tst R2
	brne L515
X345:
	.dbline 1739
	.dbline 1740
; 			STORE_MIX_CHANNELS_VALUESA_L(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESA_L
	.dbline 1741
; 			REFRESH_MIX_OUTPUT_LEDSA_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSA_L
	.dbline 1742
; 			command1 = mix_channelsA_Ldata;
	lds R2,_mix_channelsA_Ldata
	sts _command1,R2
	.dbline 1743
; 			}
L515:
	.dbline 1745
; 		 
; 		 if (preset_index == PRESETB){
	lds R24,_preset_index
	cpi R24,1
	brne L517
X346:
	.dbline 1745
	.dbline 1746
; 		 	STORE_MIX_CHANNELS_VALUESB_L(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESB_L
	.dbline 1747
; 			REFRESH_MIX_OUTPUT_LEDSB_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSB_L
	.dbline 1748
; 			command1 = mix_channelsB_Ldata;
	lds R2,_mix_channelsB_Ldata
	sts _command1,R2
	.dbline 1749
; 			}
L517:
	.dbline 1751
; 		 
; 		 if (preset_index == PRESETC){
	lds R24,_preset_index
	cpi R24,2
	brne L519
X347:
	.dbline 1751
	.dbline 1752
; 		 	STORE_MIX_CHANNELS_VALUESC_L(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESC_L
	.dbline 1753
; 			REFRESH_MIX_OUTPUT_LEDSC_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSC_L
	.dbline 1754
; 			command1 = mix_channelsC_Ldata;
	lds R2,_mix_channelsC_Ldata
	sts _command1,R2
	.dbline 1755
; 			}
L519:
	.dbline 1757
; 		 
; 		 if (preset_index == PRESETD){
	lds R24,_preset_index
	cpi R24,3
	brne L521
X348:
	.dbline 1757
	.dbline 1758
; 		 	STORE_MIX_CHANNELS_VALUESD_L(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESD_L
	.dbline 1759
; 			REFRESH_MIX_OUTPUT_LEDSD_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSD_L
	.dbline 1760
; 			command1 = mix_channelsD_Ldata;
	lds R2,_mix_channelsD_Ldata
	sts _command1,R2
	.dbline 1761
; 			}
L521:
	.dbline 1763
; 			
; 		 user_change = YES;		   // do not show the MIX SETUP window
	ldi R24,1
	sts _user_change,R24
	.dbline 1765
; 		 		  
; 		 break;
	xjmp L446
L528:
	.dbline 1788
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
	.dbline 1790
; 		 
; 		 communication_mode = RIGHT_MIX_SCREEN;
	ldi R24,12
	sts _communication_mode,R24
	.dbline 1792
; 		 
; 		 if (preset_index == PRESETA){
	lds R2,_preset_index
	tst R2
	brne L529
X349:
	.dbline 1792
	.dbline 1793
; 			STORE_MIX_CHANNELS_VALUESA_R(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESA_R
	.dbline 1794
; 			REFRESH_MIX_OUTPUT_LEDSA_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSA_R
	.dbline 1795
; 			command2 = mix_channelsA_Rdata;
	lds R2,_mix_channelsA_Rdata
	sts _command2,R2
	.dbline 1796
; 			}
L529:
	.dbline 1797
; 		 if (preset_index == PRESETB){
	lds R24,_preset_index
	cpi R24,1
	brne L531
X350:
	.dbline 1797
	.dbline 1798
; 		    STORE_MIX_CHANNELS_VALUESB_R(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESB_R
	.dbline 1799
; 			REFRESH_MIX_OUTPUT_LEDSB_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSB_R
	.dbline 1800
; 			command2 = mix_channelsB_Rdata;
	lds R2,_mix_channelsB_Rdata
	sts _command2,R2
	.dbline 1801
; 			}
L531:
	.dbline 1802
; 		 if (preset_index == PRESETC){
	lds R24,_preset_index
	cpi R24,2
	brne L533
X351:
	.dbline 1802
	.dbline 1803
; 		 	STORE_MIX_CHANNELS_VALUESC_R(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESC_R
	.dbline 1804
; 			REFRESH_MIX_OUTPUT_LEDSC_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSC_R
	.dbline 1805
; 			command2 = mix_channelsC_Rdata;
	lds R2,_mix_channelsC_Rdata
	sts _command2,R2
	.dbline 1806
; 			}
L533:
	.dbline 1807
; 		 if (preset_index == PRESETD){
	lds R24,_preset_index
	cpi R24,3
	brne L535
X352:
	.dbline 1807
	.dbline 1808
; 		 	STORE_MIX_CHANNELS_VALUESD_R(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESD_R
	.dbline 1809
; 			REFRESH_MIX_OUTPUT_LEDSD_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSD_R
	.dbline 1810
; 			command2 = mix_channelsD_Rdata;
	lds R2,_mix_channelsD_Rdata
	sts _command2,R2
	.dbline 1811
; 			}
L535:
	.dbline 1813
; 			
; 		 user_change = YES;		   // do not show the MIX SETUP window
	ldi R24,1
	sts _user_change,R24
	.dbline 1815
; 		 		  
; 		 break;
	xjmp L446
L445:
	.dbline 1819
; 		 
; 	default:			// different source inputs
;  		 //refresh = YES;	   //you must update the screen to acknowledge the change
; 		 PROCESS_AUDIO_SOURCE(source);
	lds R16,_source
	xcall _PROCESS_AUDIO_SOURCE
	.dbline 1820
; 		 activity_counter = 0;		//reset the counter for supplementary screens
	clr R2
	clr R3
	sts _activity_counter+1,R3
	sts _activity_counter,R2
	.dbline 1822
; 		 
; 		 communication_monitor_counter = 0;
	sts _communication_monitor_counter+1,R3
	sts _communication_monitor_counter,R2
	.dbline 1826
; 		 
; 		 //if (format > PCM){
; 		    
; 			if ((data1 & 0x01) != 0){	 // preset D
	sbrs R10,0
	rjmp L537
X353:
	.dbline 1826
	.dbline 1827
; 		 	   screen = PRESET_SCREEN;	 //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1828
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1830
;  	   	 	   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 1832
; 		 
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1833
; 			   information_refresh = YES; // send preset information
	sts _information_refresh,R24
	.dbline 1835
; 		 	   
; 			   if ((input & 0x80) == 0){
	lds R2,_input
	sbrc R2,7
	rjmp L539
X354:
	.dbline 1835
	.dbline 1836
; 			   	  input |=  0x80;	  	 // turn on preset D
	mov R24,R2
	ori R24,128
	sts _input,R24
	.dbline 1837
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 1838
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 1839
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1840
; 			   	  preset_index = PRESETD;
	ldi R24,3
	sts _preset_index,R24
	.dbline 1842
; 				  
; 				  command1 = mix_channelsD_Ldata;
	lds R2,_mix_channelsD_Ldata
	sts _command1,R2
	.dbline 1843
; 				  command2 = mix_channelsD_Rdata;
	lds R2,_mix_channelsD_Rdata
	sts _command2,R2
	.dbline 1844
; 				  }
	xjmp L540
L539:
	.dbline 1845
; 			   else{
	.dbline 1846
; 			   	  input &= ~0x80;		// turn off preset D
	lds R24,_input
	andi R24,127
	sts _input,R24
	.dbline 1847
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1848
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 1849
; 			   	  screen = PRESET_SCREEN;	 //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1850
; 		 	   	  screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1852
; 				  
; 				  communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 1854
; 		 
; 				  }
L540:
	.dbline 1855
; 		 	}
L537:
	.dbline 1856
; 		 	if ((data1 & 0x04) != 0){ 	// preset C
	sbrs R10,2
	rjmp L541
X355:
	.dbline 1856
	.dbline 1857
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1858
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1859
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1860
; 		   	   information_refresh = YES; // send preset information
	sts _information_refresh,R24
	.dbline 1862
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	ldi R24,3
	sts _communication_mode,R24
	.dbline 1863
; 		 	   communication_refresh = YES;
	ldi R24,1
	sts _communication_refresh,R24
	.dbline 1865
; 			   
; 			   if ((input & 0x20) == 0){
	lds R2,_input
	sbrc R2,5
	rjmp L543
X356:
	.dbline 1865
	.dbline 1866
; 			   	  input |=  0x20;	  	 // turn on preset C
	mov R24,R2
	ori R24,32
	sts _input,R24
	.dbline 1867
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 1868
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 1869
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1870
; 			   	  preset_index = PRESETC;
	ldi R24,2
	sts _preset_index,R24
	.dbline 1872
; 				  
; 				  command1 = mix_channelsC_Ldata;
	lds R2,_mix_channelsC_Ldata
	sts _command1,R2
	.dbline 1873
; 				  command2 = mix_channelsC_Rdata;
	lds R2,_mix_channelsC_Rdata
	sts _command2,R2
	.dbline 1874
; 				  }
	xjmp L544
L543:
	.dbline 1875
; 			   else{
	.dbline 1876
; 			   	  input &= ~0x20;		// turn off preset C
	lds R24,_input
	andi R24,223
	sts _input,R24
	.dbline 1877
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1878
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 1879
; 			   	  screen = PRESET_SCREEN;	 //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1880
; 		 	   	  screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1882
; 				  
; 				  communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 1884
; 		 	   
; 				  }
L544:
	.dbline 1885
; 		 	}
L541:
	.dbline 1886
; 		 	if ((data1 & 0x10) != 0){ 	// preset B
	sbrs R10,4
	rjmp L545
X357:
	.dbline 1886
	.dbline 1887
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1888
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1889
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1890
; 		 	   information_refresh = YES; // send preset information
	sts _information_refresh,R24
	.dbline 1892
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	ldi R24,3
	sts _communication_mode,R24
	.dbline 1893
; 		 	   communication_refresh = YES;
	ldi R24,1
	sts _communication_refresh,R24
	.dbline 1895
; 			   
; 			   if ((input & 0x08) == 0){
	lds R2,_input
	sbrc R2,3
	rjmp L547
X358:
	.dbline 1895
	.dbline 1896
; 			   	  input |=  0x08;	  	 // turn on preset B
	mov R24,R2
	ori R24,8
	sts _input,R24
	.dbline 1897
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 1898
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 1899
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1900
; 			   	  preset_index = PRESETB;
	ldi R24,1
	sts _preset_index,R24
	.dbline 1902
; 				  
; 				  command1 = mix_channelsB_Ldata;
	lds R2,_mix_channelsB_Ldata
	sts _command1,R2
	.dbline 1903
; 				  command2 = mix_channelsB_Rdata;
	lds R2,_mix_channelsB_Rdata
	sts _command2,R2
	.dbline 1904
; 				  }
	xjmp L548
L547:
	.dbline 1905
; 			   else{
	.dbline 1906
; 			   	  input &= ~0x08;		// turn off preset B
	lds R24,_input
	andi R24,247
	sts _input,R24
	.dbline 1907
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1908
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 1909
; 			   	  screen = PRESET_SCREEN;	 //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1910
; 		 	   	  screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1912
; 				  
; 				  communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 1914
; 		 	   
; 				  }
L548:
	.dbline 1915
; 		 	}
L545:
	.dbline 1916
; 		 	if ((data1 & 0x80) != 0){ 	// preset A
	sbrs R10,7
	rjmp L549
X359:
	.dbline 1916
	.dbline 1917
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1918
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1919
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1920
; 		 	   information_refresh = YES; // send preset information
	sts _information_refresh,R24
	.dbline 1922
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	ldi R24,3
	sts _communication_mode,R24
	.dbline 1923
; 		 	   communication_refresh = YES;
	ldi R24,1
	sts _communication_refresh,R24
	.dbline 1925
; 			   
; 			   if ((input & 0x01) == 0){
	lds R2,_input
	sbrc R2,0
	rjmp L551
X360:
	.dbline 1925
	.dbline 1926
; 			   	  input |=  0x01;	  	 // turn on preset A
	mov R24,R2
	ori R24,1
	sts _input,R24
	.dbline 1927
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 1928
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 1929
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1930
; 			   	  preset_index = PRESETA;
	clr R2
	sts _preset_index,R2
	.dbline 1932
; 				  
; 				  command1 = mix_channelsA_Ldata;
	lds R2,_mix_channelsA_Ldata
	sts _command1,R2
	.dbline 1933
; 				  command2 = mix_channelsA_Rdata;
	lds R2,_mix_channelsA_Rdata
	sts _command2,R2
	.dbline 1934
; 				  }
	xjmp L552
L551:
	.dbline 1935
; 			   else{
	.dbline 1936
; 			   	  input &= ~0x01;		// turn off preset A
	lds R24,_input
	andi R24,254
	sts _input,R24
	.dbline 1937
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1938
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 1939
; 			   	  screen = PRESET_SCREEN;	 //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1940
; 		 	   	  screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1942
; 				  
; 				  communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 1944
; 		 	   
; 				  }
L552:
	.dbline 1945
; 		    }
L549:
	.dbline 1947
;  		 
; 		 if ((data1 & 0x02) != 0){ 	// input 4
	sbrs R10,1
	rjmp L553
X361:
	.dbline 1947
	.dbline 1948
;  	   	 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
	ldi R24,4999
	ldi R25,19
	sts _activity_counter+1,R25
	sts _activity_counter,R24
	.dbline 1949
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1950
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 1951
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 1952
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1954
; 		 
; 		 	communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 1956
; 			   
; 			if ((input & 0x40) == 0){
	lds R2,_input
	sbrc R2,6
	rjmp L555
X362:
	.dbline 1956
	.dbline 1957
; 			   input |=  0x40;	 // turn on input 4
	mov R24,R2
	ori R24,64
	sts _input,R24
	.dbline 1958
; 			   input &= ~0x16;   // turn off input 1-3
	andi R24,233
	sts _input,R24
	.dbline 1959
; 		   	   input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 1960
; 			   s_input_number = NO4;			   
	sts _s_input_number,R24
	.dbline 1964
; 			   //if ((source == SDI12) || (source == SDI34)){
; 				//  s_input_number = NO2;
; 				 // }
; 			   }
L555:
	.dbline 1965
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 1966
; 		 }
L553:
	.dbline 1967
; 		 if ((data1 & 0x08) != 0){ 	// input 3
	sbrs R10,3
	rjmp L557
X363:
	.dbline 1967
	.dbline 1968
;  	   	 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
	ldi R24,4999
	ldi R25,19
	sts _activity_counter+1,R25
	sts _activity_counter,R24
	.dbline 1970
; 		 	
; 			communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 1972
; 			
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1973
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 1974
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 1975
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1977
; 		 
; 			if ((input & 0x10) == 0){
	lds R2,_input
	sbrc R2,4
	rjmp L559
X364:
	.dbline 1977
	.dbline 1978
; 			   input |= 0x10;	 // turn on input 3
	mov R24,R2
	ori R24,16
	sts _input,R24
	.dbline 1979
; 			   input &= ~0x46;	 // turn off input 1,2 and 4
	andi R24,185
	sts _input,R24
	.dbline 1980
; 		   	   input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	.dbline 1981
; 			   s_input_number = NO3;
	sts _s_input_number,R24
	.dbline 1985
; 			   //if ((source == SDI12) || (source == SDI34)){
; 			//	  s_input_number = NO1;
; 			//	  }
; 			   }
L559:
	.dbline 1986
; 		  PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 1987
; 		 }
L557:
	.dbline 1988
;  		 if ((data1 & 0x20) != 0){ 	// input 2
	sbrs R10,5
	rjmp L561
X365:
	.dbline 1988
	.dbline 1989
; 		 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
	ldi R24,4999
	ldi R25,19
	sts _activity_counter+1,R25
	sts _activity_counter,R24
	.dbline 1991
; 		 	
; 			communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 1993
; 			
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1994
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 1995
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 1996
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1998
; 		 
; 			if ((input & 0x04) == 0){
	lds R2,_input
	sbrc R2,2
	rjmp L563
X366:
	.dbline 1998
	.dbline 1999
; 			   input |= 0x04;	 // turn on input 2
	mov R24,R2
	ori R24,4
	sts _input,R24
	.dbline 2000
; 			   input &= ~0x52;	 // turn off input 1,3 and 4
	andi R24,173
	sts _input,R24
	.dbline 2001
; 			   input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	.dbline 2002
; 			   s_input_number = NO2;
	sts _s_input_number,R24
	.dbline 2003
; 			   }
L563:
	.dbline 2004
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 2005
; 		 }
L561:
	.dbline 2006
;  		 if ((data1 & 0x40) != 0){ 	// input 1
	sbrs R10,6
	rjmp L565
X367:
	.dbline 2006
	.dbline 2007
; 		 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
	ldi R24,4999
	ldi R25,19
	sts _activity_counter+1,R25
	sts _activity_counter,R24
	.dbline 2009
; 		 	
; 			communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 2011
; 			
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2012
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2013
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2014
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2016
; 		 
; 			if ((input & 0x02) == 0){
	lds R2,_input
	sbrc R2,1
	rjmp L567
X368:
	.dbline 2016
	.dbline 2017
; 			   input |= 0x02;	 // turn on input 1
	mov R24,R2
	ori R24,2
	sts _input,R24
	.dbline 2018
; 			   input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 2019
; 			   input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	.dbline 2020
; 			   s_input_number = NO1;
	sts _s_input_number,R24
	.dbline 2021
; 			   }
L567:
	.dbline 2022
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 2023
; 		 }
L565:
	.dbline 2024
; 	  if ((screen != LEFT_MIX_SCREEN) && (screen != RIGHT_MIX_SCREEN))
	lds R2,_screen
	mov R24,R2
	cpi R24,11
	breq L569
X369:
	cpi R24,12
	breq L569
X370:
	.dbline 2025
; 		SAVE_INPUT_SOURCE_INFORMATION();
	xcall _SAVE_INPUT_SOURCE_INFORMATION
L569:
	.dbline 2026
; 	  }
L446:
	.dbline 2028
;      //PORTA = OUTPUT_LEDS(input, 0xFF);
; 	 SHIFT_OUT_LEDS();
	xcall _SHIFT_OUT_LEDS
	.dbline 2029
;      input_refresh = NO;
	clr R2
	sts _input_refresh,R2
	.dbline 2030
;      }
L443:
	.dbline 2031
;    }
L441:
L283:
	.dbline 2033
;  
;  if (mode5_setup == SET3){
	lds R24,_mode5_setup
	cpi R24,3
	breq X489
	xjmp L573
X489:
X371:
	.dbline 2033
	.dbline 2034
;  	 	if (input_refresh == YES){
	lds R24,_input_refresh
	cpi R24,1
	breq X490
	xjmp L575
X490:
X372:
	.dbline 2034
	.dbline 2035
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
	.dbline 2037
; 	   case SOURCE_SCREEN:			// different source inputs
; 		 activity_counter = 0;		//reset the counter for supplementary screens
	clr R2
	clr R3
	sts _activity_counter+1,R3
	sts _activity_counter,R2
	.dbline 2039
; 		 
; 		 communication_mode = SOURCE_SCREEN;
	ldi R24,1
	sts _communication_mode,R24
	.dbline 2041
; 		 
;  		 if ((data1 & 0x02) != 0){ 	// input 4
	sbrs R10,1
	rjmp L581
X383:
	.dbline 2041
	.dbline 2042
;  	   	 	refresh = YES;	   //you must update the screen to acknowledge the change
	sts _refresh,R24
	.dbline 2044
; 		 
; 			preset = 0;
	sts _preset,R2
	.dbline 2045
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2046
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2048
; 			
; 			if ((input & 0x40) == 0){
	sbrc R24,6
	rjmp L583
X384:
	.dbline 2048
	.dbline 2049
; 			   input |=  0x40;	 // turn on input 4
	ori R24,64
	sts _input,R24
	.dbline 2050
; 			   input &= ~0x16;   // turn off input 1-3
	andi R24,233
	sts _input,R24
	.dbline 2051
; 			   input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 2052
; 			}
L583:
	.dbline 2053
; 		 }
L581:
	.dbline 2055
;  		 
; 		 if ((data1 & 0x08) != 0){ 	// input 3
	sbrs R10,3
	rjmp L585
X385:
	.dbline 2055
	.dbline 2056
;  	   	 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2058
; 		 
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2059
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2060
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2062
; 			
; 			if ((input & 0x10) == 0){
	sbrc R24,4
	rjmp L587
X386:
	.dbline 2062
	.dbline 2063
; 			   input |= 0x10;	 // turn on input 3
	ori R24,16
	sts _input,R24
	.dbline 2064
; 			   input &= ~0x46;	 // turn off input 1,2 and 4
	andi R24,185
	sts _input,R24
	.dbline 2065
; 			   input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	.dbline 2066
; 			}
L587:
	.dbline 2067
; 		  }
L585:
	.dbline 2069
;  		 
; 		 if ((data1 & 0x20) != 0){ 	// input 2
	sbrs R10,5
	rjmp L589
X387:
	.dbline 2069
	.dbline 2070
; 		 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2072
; 		 
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2073
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2074
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2076
; 			
; 			if ((input & 0x04) == 0){
	sbrc R24,2
	rjmp L591
X388:
	.dbline 2076
	.dbline 2077
; 			   input |= 0x04;	 // turn on input 2
	ori R24,4
	sts _input,R24
	.dbline 2078
; 			   input &= ~0x52;	 // turn off input 1,3 and 4
	andi R24,173
	sts _input,R24
	.dbline 2079
; 			   input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	.dbline 2080
; 			}
L591:
	.dbline 2081
; 		 }
L589:
	.dbline 2083
;  		 
; 		 if ((data1 & 0x40) != 0){ 	// input 1
	sbrs R10,6
	rjmp L593
X389:
	.dbline 2083
	.dbline 2084
; 		 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2086
; 		 
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2087
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2088
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2090
; 			
; 			if ((input & 0x02) == 0){
	sbrc R24,1
	rjmp L595
X390:
	.dbline 2090
	.dbline 2091
; 			   input |= 0x02;	 // turn on input 1
	ori R24,2
	sts _input,R24
	.dbline 2092
; 			   input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 2093
; 			   input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	.dbline 2094
; 			}
L595:
	.dbline 2095
; 		 }
L593:
	.dbline 2101
;  		 
; 		 // PRESET CHANGES
; 		 
; 		 //if (format > PCM){
; 		    
; 			if ((data1 & 0x01) != 0){	 // preset D
	sbrs R10,0
	rjmp L597
X391:
	.dbline 2101
	.dbline 2102
; 		 	   screen = PRESET_SCREEN;	 //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2103
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2104
;  	   	 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2106
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	ldi R24,3
	sts _communication_mode,R24
	.dbline 2108
; 		 
; 		 	   if ((input & 0x80) == 0){
	lds R2,_input
	sbrc R2,7
	rjmp L599
X392:
	.dbline 2108
	.dbline 2109
; 			   	  input |=  0x80;	  	 // turn on preset D
	mov R24,R2
	ori R24,128
	sts _input,R24
	.dbline 2110
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 2111
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 2112
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2113
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 2114
; 			   	  }
L599:
	.dbline 2115
; 		 	}
L597:
	.dbline 2117
; 		 	
; 			if ((data1 & 0x04) != 0){ 	// preset C
	sbrs R10,2
	rjmp L601
X393:
	.dbline 2117
	.dbline 2118
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2119
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2121
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2123
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	ldi R24,3
	sts _communication_mode,R24
	.dbline 2125
; 		 
; 		 	   if ((input & 0x20) == 0){
	lds R2,_input
	sbrc R2,5
	rjmp L603
X394:
	.dbline 2125
	.dbline 2126
; 			   	  input |=  0x20;	  	 // turn on preset C
	mov R24,R2
	ori R24,32
	sts _input,R24
	.dbline 2127
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 2128
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 2129
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2130
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 2131
; 			   	  }
L603:
	.dbline 2132
; 		 	}
L601:
	.dbline 2134
; 		 	
; 			if ((data1 & 0x10) != 0){ 	// preset B
	sbrs R10,4
	rjmp L605
X395:
	.dbline 2134
	.dbline 2135
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2136
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2138
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2140
; 		 
; 		 	   communication_mode = PRESET_SCREEN;
	ldi R24,3
	sts _communication_mode,R24
	.dbline 2142
; 		 
; 		 	   if ((input & 0x08) == 0){
	lds R2,_input
	sbrc R2,3
	rjmp L607
X396:
	.dbline 2142
	.dbline 2143
; 			   	  input |=  0x08;	  	 // turn on preset B
	mov R24,R2
	ori R24,8
	sts _input,R24
	.dbline 2144
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 2145
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 2146
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2147
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 2148
; 			   	  }
L607:
	.dbline 2149
; 		 	}
L605:
	.dbline 2151
; 		 	
; 			if ((data1 & 0x80) != 0){ 	// preset A
	sbrs R10,7
	rjmp L609
X397:
	.dbline 2151
	.dbline 2152
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2153
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2155
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2157
; 		 
; 		 	   communication_mode = PRESET_SCREEN;
	ldi R24,3
	sts _communication_mode,R24
	.dbline 2159
; 		 
; 		 	   if ((input & 0x01) == 0){
	lds R2,_input
	sbrc R2,0
	rjmp L611
X398:
	.dbline 2159
	.dbline 2160
; 			   	  input |=  0x01;	  	 // turn on preset A
	mov R24,R2
	ori R24,1
	sts _input,R24
	.dbline 2161
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 2162
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 2163
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2164
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 2165
; 			   	  }
L611:
	.dbline 2166
; 		    }
L609:
	.dbline 2168
; 			
; 		 SAVE_INPUT_SOURCE_INFORMATION();
	xcall _SAVE_INPUT_SOURCE_INFORMATION
	.dbline 2169
; 		 PROCESS_AUDIO_SOURCE(source);
	lds R16,_source
	xcall _PROCESS_AUDIO_SOURCE
	.dbline 2171
; 		 
; 		 break;
	xjmp L578
L613:
	.dbline 2174
; 		 
; 	case PRESET_SCREEN:			// different mix inputs
; 		 activity_counter = 0;
	clr R2
	clr R3
	sts _activity_counter+1,R3
	sts _activity_counter,R2
	.dbline 2175
; 		 screen_display = PRESET_SCREEN;	 // display the source screen
	ldi R24,3
	sts _screen_display,R24
	.dbline 2178
;  		 //information_refresh = YES; // send preset information
; 		 
; 		 communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 2179
; 		 communication_monitor_counter = 0;
	sts _communication_monitor_counter+1,R3
	sts _communication_monitor_counter,R2
	.dbline 2181
; 		 
;  		 if ((data1 & 0x01) != 0){	 // preset D
	sbrs R10,0
	rjmp L614
X399:
	.dbline 2181
	.dbline 2182
; 		 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2183
; 		 	   screen = PRESET_SCREEN;	 //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2184
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2185
;  	   	 	   if (((input & 0x80) != 0) && (preset_selector == LEFT)){
	lds R2,_input
	sbrs R2,7
	rjmp L616
X400:
	lds R2,_preset_selector
	tst R2
	brne L616
X401:
	.dbline 2185
	.dbline 2186
; 			   	  input |=  0x80;	  	 // turn on preset D
	lds R24,_input
	ori R24,128
	sts _input,R24
	.dbline 2187
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 2188
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 2189
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2190
; 				  preset_selector = RIGHT;
	ldi R24,1
	sts _preset_selector,R24
	.dbline 2191
; 			   	  }
	xjmp L617
L616:
	.dbline 2192
; 			   else if (((input & 0x80) != 0) && (preset_selector == RIGHT)){
	lds R2,_input
	sbrs R2,7
	rjmp L618
X402:
	lds R24,_preset_selector
	cpi R24,1
	brne L618
X403:
	.dbline 2192
	.dbline 2193
; 			   	  input |=  0x80;	  	 // turn on preset D
	mov R24,R2
	ori R24,128
	sts _input,R24
	.dbline 2194
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 2195
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 2196
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2197
; 			   	  preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 2198
; 			 	  }
	xjmp L619
L618:
	.dbline 2199
; 			   else if (((input & 0x80) != 0) && (preset_selector == LEFT_AND_RIGHT)){
	lds R2,_input
	sbrs R2,7
	rjmp L620
X404:
	lds R24,_preset_selector
	cpi R24,2
	brne L620
X405:
	.dbline 2199
	.dbline 2200
; 			   	  input |=  0x80;	  	 // turn on preset D
	mov R24,R2
	ori R24,128
	sts _input,R24
	.dbline 2201
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 2202
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 2203
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2204
; 			   	  preset_selector = LEFT_PLUS_RIGHT;
	ldi R24,3
	sts _preset_selector,R24
	.dbline 2205
; 			 	  }
	xjmp L621
L620:
	.dbline 2206
; 			   else if (((input & 0x80) != 0) && (preset_selector == LEFT_PLUS_RIGHT)){
	lds R2,_input
	sbrs R2,7
	rjmp L622
X406:
	lds R24,_preset_selector
	cpi R24,3
	brne L622
X407:
	.dbline 2206
	.dbline 2207
; 			   	  input &= ~0x80;		// turn off preset D
	mov R24,R2
	andi R24,127
	sts _input,R24
	.dbline 2208
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2209
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 2210
; 				  preset_selector = LEFT_AND_RIGHT_OFF;
	ldi R24,255
	sts _preset_selector,R24
	.dbline 2211
; 			   	  }
	xjmp L623
L622:
	.dbline 2212
; 			   else{
	.dbline 2213
; 			   	  input |=  0x80;	  	 // turn on preset D
	lds R24,_input
	ori R24,128
	sts _input,R24
	.dbline 2214
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 2215
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 2216
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2217
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 2218
; 			   	  }
L623:
L621:
L619:
L617:
	.dbline 2219
; 		 	}
L614:
	.dbline 2220
; 		 	if ((data1 & 0x04) != 0){ 	// preset C
	sbrs R10,2
	rjmp L624
X408:
	.dbline 2220
	.dbline 2221
;  	   	 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2222
; 		 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2223
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2225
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
	.dbline 2225
	.dbline 2226
; 			   	  input |=  0x20;	  	 // turn on preset C
	lds R24,_input
	ori R24,32
	sts _input,R24
	.dbline 2227
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 2228
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 2229
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2230
; 				  preset_selector = RIGHT;
	ldi R24,1
	sts _preset_selector,R24
	.dbline 2231
; 			   	  }
	xjmp L627
L626:
	.dbline 2232
; 			   else if (((input & 0x20) != 0) && (preset_selector == RIGHT)){
	lds R2,_input
	sbrs R2,5
	rjmp L628
X411:
	lds R24,_preset_selector
	cpi R24,1
	brne L628
X412:
	.dbline 2232
	.dbline 2233
; 			   	  input |=  0x20;	  	 // turn on preset C
	mov R24,R2
	ori R24,32
	sts _input,R24
	.dbline 2234
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 2235
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 2236
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2237
; 				  preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 2238
; 			   	  }
	xjmp L629
L628:
	.dbline 2239
; 			   else if (((input & 0x20) != 0) && (preset_selector == LEFT_AND_RIGHT)){
	lds R2,_input
	sbrs R2,5
	rjmp L630
X413:
	lds R24,_preset_selector
	cpi R24,2
	brne L630
X414:
	.dbline 2239
	.dbline 2240
; 			   	  input |=  0x20;	  	 // turn on preset C
	mov R24,R2
	ori R24,32
	sts _input,R24
	.dbline 2241
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 2242
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 2243
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2244
; 				  preset_selector = LEFT_PLUS_RIGHT;
	ldi R24,3
	sts _preset_selector,R24
	.dbline 2245
; 			   	  }
	xjmp L631
L630:
	.dbline 2246
; 			   else if (((input & 0x20) != 0) && (preset_selector == LEFT_PLUS_RIGHT)){
	lds R2,_input
	sbrs R2,5
	rjmp L632
X415:
	lds R24,_preset_selector
	cpi R24,3
	brne L632
X416:
	.dbline 2246
	.dbline 2247
; 			   	  input &= ~0x20;		// turn off preset C
	mov R24,R2
	andi R24,223
	sts _input,R24
	.dbline 2248
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2249
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 2250
; 				  preset_selector = LEFT_AND_RIGHT_OFF;
	ldi R24,255
	sts _preset_selector,R24
	.dbline 2251
; 			   	  }
	xjmp L633
L632:
	.dbline 2252
; 			   else{
	.dbline 2253
; 			   	  input |=  0x20;	  	 // turn on preset C
	lds R24,_input
	ori R24,32
	sts _input,R24
	.dbline 2254
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 2255
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 2256
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2257
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 2258
; 			   	  }
L633:
L631:
L629:
L627:
	.dbline 2259
; 		 	}
L624:
	.dbline 2260
; 		 	if ((data1 & 0x10) != 0){ 	// preset B
	sbrs R10,4
	rjmp L634
X417:
	.dbline 2260
	.dbline 2261
;  	   	 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2262
; 		 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2263
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2265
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
	.dbline 2265
	.dbline 2266
; 			   	  input |=  0x08;	  	 // turn on preset B
	lds R24,_input
	ori R24,8
	sts _input,R24
	.dbline 2267
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 2268
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 2269
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2270
; 				  preset_selector = RIGHT;
	ldi R24,1
	sts _preset_selector,R24
	.dbline 2271
; 			   	  }
	xjmp L637
L636:
	.dbline 2272
; 			   else if (((input & 0x08) != 0) && (preset_selector == RIGHT)){
	lds R2,_input
	sbrs R2,3
	rjmp L638
X420:
	lds R24,_preset_selector
	cpi R24,1
	brne L638
X421:
	.dbline 2272
	.dbline 2273
; 			   	  input |=  0x08;	  	 // turn on preset B
	mov R24,R2
	ori R24,8
	sts _input,R24
	.dbline 2274
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 2275
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 2276
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2277
; 				  preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 2278
; 			   	  }
	xjmp L639
L638:
	.dbline 2279
; 			   else if (((input & 0x08) != 0) && (preset_selector == LEFT_AND_RIGHT)){
	lds R2,_input
	sbrs R2,3
	rjmp L640
X422:
	lds R24,_preset_selector
	cpi R24,2
	brne L640
X423:
	.dbline 2279
	.dbline 2280
; 			   	  input |=  0x08;	  	 // turn on preset B
	mov R24,R2
	ori R24,8
	sts _input,R24
	.dbline 2281
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 2282
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 2283
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2284
; 				  preset_selector = LEFT_PLUS_RIGHT;
	ldi R24,3
	sts _preset_selector,R24
	.dbline 2285
; 			   	  }
	xjmp L641
L640:
	.dbline 2286
; 			   else if (((input & 0x08) != 0) && (preset_selector == LEFT_PLUS_RIGHT)){
	lds R2,_input
	sbrs R2,3
	rjmp L642
X424:
	lds R24,_preset_selector
	cpi R24,3
	brne L642
X425:
	.dbline 2286
	.dbline 2287
; 			   	  input &= ~0x08;		// turn off preset B
	mov R24,R2
	andi R24,247
	sts _input,R24
	.dbline 2288
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2289
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 2290
; 				  preset_selector = LEFT_AND_RIGHT_OFF;
	ldi R24,255
	sts _preset_selector,R24
	.dbline 2291
; 			   	  }
	xjmp L643
L642:
	.dbline 2292
; 			   else{
	.dbline 2293
; 			   	  input |=  0x08;	  	 // turn on preset B
	lds R24,_input
	ori R24,8
	sts _input,R24
	.dbline 2294
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 2295
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 2296
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2297
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 2298
; 			   	  }
L643:
L641:
L639:
L637:
	.dbline 2299
; 		 	}
L634:
	.dbline 2300
; 		 	if ((data1 & 0x80) != 0){ 	// preset A
	sbrs R10,7
	rjmp L644
X426:
	.dbline 2300
	.dbline 2301
;  	   	 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2302
; 		 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2303
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2305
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
	.dbline 2305
	.dbline 2306
; 			   	  input |=  0x01;	  	 // turn on preset A
	lds R24,_input
	ori R24,1
	sts _input,R24
	.dbline 2307
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 2308
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 2309
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2310
; 				  preset_selector = RIGHT;
	ldi R24,1
	sts _preset_selector,R24
	.dbline 2311
; 			   	  }
	xjmp L647
L646:
	.dbline 2312
; 			   else if (((input & 0x01) != 0) && (preset_selector == RIGHT)){
	lds R2,_input
	sbrs R2,0
	rjmp L648
X429:
	lds R24,_preset_selector
	cpi R24,1
	brne L648
X430:
	.dbline 2312
	.dbline 2313
; 			   	  input |=  0x01;	  	 // turn on preset A
	mov R24,R2
	ori R24,1
	sts _input,R24
	.dbline 2314
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 2315
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 2316
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2317
; 				  preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 2318
; 			   	  }
	xjmp L649
L648:
	.dbline 2319
; 			   else if (((input & 0x01) != 0) && (preset_selector == LEFT_AND_RIGHT)){
	lds R2,_input
	sbrs R2,0
	rjmp L650
X431:
	lds R24,_preset_selector
	cpi R24,2
	brne L650
X432:
	.dbline 2319
	.dbline 2320
; 			   	  input |=  0x01;	  	 // turn on preset A
	mov R24,R2
	ori R24,1
	sts _input,R24
	.dbline 2321
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 2322
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 2323
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2324
; 				  preset_selector = LEFT_PLUS_RIGHT;
	ldi R24,3
	sts _preset_selector,R24
	.dbline 2325
; 			   	  }
	xjmp L651
L650:
	.dbline 2326
; 			   else if (((input & 0x01) != 0) && (preset_selector == LEFT_PLUS_RIGHT)){
	lds R2,_input
	sbrs R2,0
	rjmp L652
X433:
	lds R24,_preset_selector
	cpi R24,3
	brne L652
X434:
	.dbline 2326
	.dbline 2327
; 			   	  input &= ~0x01;		// turn off preset A
	mov R24,R2
	andi R24,254
	sts _input,R24
	.dbline 2328
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2329
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 2330
; 				  preset_selector = LEFT_AND_RIGHT_OFF;
	ldi R24,255
	sts _preset_selector,R24
	.dbline 2331
; 			   	  }
	xjmp L653
L652:
	.dbline 2332
; 			   else{
	.dbline 2333
; 			   	  input |=  0x01;	  	 // turn on preset A
	lds R24,_input
	ori R24,1
	sts _input,R24
	.dbline 2334
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 2335
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 2336
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2337
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 2338
; 			   	  }
L653:
L651:
L649:
L647:
	.dbline 2339
; 		    }
L644:
	.dbline 2343
; 		 
; 		 // SOURCE CHANGES
; 		 
; 		 if ((data1 & 0x02) != 0){ 	// input 4
	sbrs R10,1
	rjmp L654
X435:
	.dbline 2343
	.dbline 2345
;  	   	 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 2346
; 		 	screen_display = INFORMATION_SCREEN;	 // display the source screen
	sts _screen_display,R2
	.dbline 2347
; 		 	preset = 0;
	sts _preset,R2
	.dbline 2348
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2349
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2350
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2352
; 		 
; 		 	communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 2354
; 		 
; 			if ((input & 0x40) == 0){
	lds R2,_input
	sbrc R2,6
	rjmp L656
X436:
	.dbline 2354
	.dbline 2355
; 			   input |=  0x40;	 // turn on input 4
	mov R24,R2
	ori R24,64
	sts _input,R24
	.dbline 2356
; 			   input &= ~0x16;   // turn off input 1-3
	andi R24,233
	sts _input,R24
	.dbline 2357
; 			   input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 2358
; 			   }
L656:
	.dbline 2359
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 2360
; 		 }
L654:
	.dbline 2361
; 		 if ((data1 & 0x08) != 0){ 	// input 3
	sbrs R10,3
	rjmp L658
X437:
	.dbline 2361
	.dbline 2363
;  	   	 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 2364
; 		 	screen_display = INFORMATION_SCREEN;	 // display the source screen
	sts _screen_display,R2
	.dbline 2365
; 		 	preset = 0;
	sts _preset,R2
	.dbline 2366
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2367
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2368
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2370
; 		 
; 		 	communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 2372
; 		 
; 			if ((input & 0x10) == 0){
	lds R2,_input
	sbrc R2,4
	rjmp L660
X438:
	.dbline 2372
	.dbline 2373
; 			   input |= 0x10;	 // turn on input 3
	mov R24,R2
	ori R24,16
	sts _input,R24
	.dbline 2374
; 			   input &= ~0x46;	 // turn off input 1,2 and 4
	andi R24,185
	sts _input,R24
	.dbline 2375
; 			   input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	.dbline 2376
; 			   }
L660:
	.dbline 2377
; 		  PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 2378
; 		 }
L658:
	.dbline 2379
;  		 if ((data1 & 0x20) != 0){ 	// input 2
	sbrs R10,5
	rjmp L662
X439:
	.dbline 2379
	.dbline 2381
; 		 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 2382
; 		 	screen_display = INFORMATION_SCREEN;	 // display the source screen
	sts _screen_display,R2
	.dbline 2383
; 		 	preset = 0;
	sts _preset,R2
	.dbline 2384
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2385
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2386
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2388
; 		    
; 			communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 2390
; 		 
; 			if ((input & 0x04) == 0){
	lds R2,_input
	sbrc R2,2
	rjmp L664
X440:
	.dbline 2390
	.dbline 2391
; 			   input |= 0x04;	 // turn on input 2
	mov R24,R2
	ori R24,4
	sts _input,R24
	.dbline 2392
; 			   input &= ~0x52;	 // turn off input 1,3 and 4
	andi R24,173
	sts _input,R24
	.dbline 2393
; 			   input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	.dbline 2394
; 			   }
L664:
	.dbline 2395
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 2396
; 		 }
L662:
	.dbline 2397
;  		 if ((data1 & 0x40) != 0){ 	// input 1
	sbrs R10,6
	rjmp L666
X441:
	.dbline 2397
	.dbline 2399
; 		 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		    screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 2400
; 		 	screen_display = INFORMATION_SCREEN;	 // display the source screen
	sts _screen_display,R2
	.dbline 2401
; 		 	preset = 0;
	sts _preset,R2
	.dbline 2402
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2403
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2404
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2406
; 		 
; 		    communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 2408
; 		 
; 			if ((input & 0x02) == 0){
	lds R2,_input
	sbrc R2,1
	rjmp L668
X442:
	.dbline 2408
	.dbline 2409
; 			   input |= 0x02;	 // turn on input 1
	mov R24,R2
	ori R24,2
	sts _input,R24
	.dbline 2410
; 			   input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 2411
; 			   input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	.dbline 2412
; 			   }
L668:
	.dbline 2413
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 2414
; 		 }
L666:
	.dbline 2415
; 		 SAVE_INPUT_SOURCE_INFORMATION();
	xcall _SAVE_INPUT_SOURCE_INFORMATION
	.dbline 2416
; 	  	 PROCESS_AUDIO_SOURCE(source);
	lds R16,_source
	xcall _PROCESS_AUDIO_SOURCE
	.dbline 2418
; 		 
; 		 break;
	xjmp L578
L670:
	.dbline 2421
; 	
; 	case LEFT_MIX_SCREEN:
; 		 refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2423
; 		 
; 		 communication_mode = LEFT_MIX_SCREEN;
	ldi R24,11
	sts _communication_mode,R24
	.dbline 2425
; 		 
; 		 if (preset_index == PRESETA){
	lds R2,_preset_index
	tst R2
	brne L671
X443:
	.dbline 2425
	.dbline 2426
; 			STORE_MIX_CHANNELS_VALUESA_L(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESA_L
	.dbline 2427
; 			REFRESH_MIX_OUTPUT_LEDSA_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSA_L
	.dbline 2428
; 			command1 = mix_channelsA_Ldata;
	lds R2,_mix_channelsA_Ldata
	sts _command1,R2
	.dbline 2429
; 			}
L671:
	.dbline 2431
; 		 
; 		 if (preset_index == PRESETB){
	lds R24,_preset_index
	cpi R24,1
	brne L673
X444:
	.dbline 2431
	.dbline 2432
; 		 	STORE_MIX_CHANNELS_VALUESB_L(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESB_L
	.dbline 2433
; 			REFRESH_MIX_OUTPUT_LEDSB_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSB_L
	.dbline 2434
; 			command1 = mix_channelsB_Ldata;
	lds R2,_mix_channelsB_Ldata
	sts _command1,R2
	.dbline 2435
; 			}
L673:
	.dbline 2437
; 		 
; 		 if (preset_index == PRESETC){
	lds R24,_preset_index
	cpi R24,2
	brne L675
X445:
	.dbline 2437
	.dbline 2438
; 		 	STORE_MIX_CHANNELS_VALUESC_L(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESC_L
	.dbline 2439
; 			REFRESH_MIX_OUTPUT_LEDSC_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSC_L
	.dbline 2440
; 			command1 = mix_channelsC_Ldata;
	lds R2,_mix_channelsC_Ldata
	sts _command1,R2
	.dbline 2441
; 			}
L675:
	.dbline 2443
; 		 
; 		 if (preset_index == PRESETD){
	lds R24,_preset_index
	cpi R24,3
	brne L677
X446:
	.dbline 2443
	.dbline 2444
; 		 	STORE_MIX_CHANNELS_VALUESD_L(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESD_L
	.dbline 2445
; 			REFRESH_MIX_OUTPUT_LEDSD_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSD_L
	.dbline 2446
; 			command1 = mix_channelsD_Ldata;
	lds R2,_mix_channelsD_Ldata
	sts _command1,R2
	.dbline 2447
; 			}
L677:
	.dbline 2449
; 			
; 		 user_change = YES;		   // do not show the MIX SETUP window
	ldi R24,1
	sts _user_change,R24
	.dbline 2451
; 		 		  
; 		 break;
	xjmp L578
L684:
	.dbline 2474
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
	.dbline 2476
; 		 
; 		 communication_mode = RIGHT_MIX_SCREEN;
	ldi R24,12
	sts _communication_mode,R24
	.dbline 2478
; 		 
; 		 if (preset_index == PRESETA){
	lds R2,_preset_index
	tst R2
	brne L685
X447:
	.dbline 2478
	.dbline 2479
; 			STORE_MIX_CHANNELS_VALUESA_R(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESA_R
	.dbline 2480
; 			REFRESH_MIX_OUTPUT_LEDSA_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSA_R
	.dbline 2481
; 			command2 = mix_channelsA_Rdata;
	lds R2,_mix_channelsA_Rdata
	sts _command2,R2
	.dbline 2482
; 			}
L685:
	.dbline 2483
; 		 if (preset_index == PRESETB){
	lds R24,_preset_index
	cpi R24,1
	brne L687
X448:
	.dbline 2483
	.dbline 2484
; 		    STORE_MIX_CHANNELS_VALUESB_R(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESB_R
	.dbline 2485
; 			REFRESH_MIX_OUTPUT_LEDSB_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSB_R
	.dbline 2486
; 			command2 = mix_channelsB_Rdata;
	lds R2,_mix_channelsB_Rdata
	sts _command2,R2
	.dbline 2487
; 			}
L687:
	.dbline 2488
; 		 if (preset_index == PRESETC){
	lds R24,_preset_index
	cpi R24,2
	brne L689
X449:
	.dbline 2488
	.dbline 2489
; 		 	STORE_MIX_CHANNELS_VALUESC_R(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESC_R
	.dbline 2490
; 			REFRESH_MIX_OUTPUT_LEDSC_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSC_R
	.dbline 2491
; 			command2 = mix_channelsC_Rdata;
	lds R2,_mix_channelsC_Rdata
	sts _command2,R2
	.dbline 2492
; 			}
L689:
	.dbline 2493
; 		 if (preset_index == PRESETD){
	lds R24,_preset_index
	cpi R24,3
	brne L691
X450:
	.dbline 2493
	.dbline 2494
; 		 	STORE_MIX_CHANNELS_VALUESD_R(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESD_R
	.dbline 2495
; 			REFRESH_MIX_OUTPUT_LEDSD_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSD_R
	.dbline 2496
; 			command2 = mix_channelsD_Rdata;
	lds R2,_mix_channelsD_Rdata
	sts _command2,R2
	.dbline 2497
; 			}
L691:
	.dbline 2499
; 			
; 		 user_change = YES;		   // do not show the MIX SETUP window
	ldi R24,1
	sts _user_change,R24
	.dbline 2501
; 		 		  
; 		 break;
	xjmp L578
L577:
	.dbline 2505
; 		 
; 	default:			// different source inputs
;  		 //refresh = YES;	   //you must update the screen to acknowledge the change
; 		 PROCESS_AUDIO_SOURCE(source);
	lds R16,_source
	xcall _PROCESS_AUDIO_SOURCE
	.dbline 2506
; 		 activity_counter = 0;		//reset the counter for supplementary screens
	clr R2
	clr R3
	sts _activity_counter+1,R3
	sts _activity_counter,R2
	.dbline 2508
; 
; 		 communication_monitor_counter = 0;
	sts _communication_monitor_counter+1,R3
	sts _communication_monitor_counter,R2
	.dbline 2512
; 		 		   
; 		 //if (format > PCM){
; 		    
; 			if ((data1 & 0x01) != 0){	 // preset D
	sbrs R10,0
	rjmp L693
X451:
	.dbline 2512
	.dbline 2513
; 		 	   screen = PRESET_SCREEN;	 //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2514
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2516
;  	   	 	   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 2518
; 		 
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2519
; 		 	   if ((input & 0x80) == 0){
	lds R2,_input
	sbrc R2,7
	rjmp L695
X452:
	.dbline 2519
	.dbline 2520
; 			   	  input |=  0x80;	  	 // turn on preset D
	mov R24,R2
	ori R24,128
	sts _input,R24
	.dbline 2521
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 2522
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 2523
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2524
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 2525
; 			   	  }
L695:
	.dbline 2526
; 		 	}
L693:
	.dbline 2527
; 		 	if ((data1 & 0x04) != 0){ 	// preset C
	sbrs R10,2
	rjmp L697
X453:
	.dbline 2527
	.dbline 2528
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2529
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2532
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 2534
; 		 			   
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2535
; 		 	   if ((input & 0x20) == 0){
	lds R2,_input
	sbrc R2,5
	rjmp L699
X454:
	.dbline 2535
	.dbline 2536
; 			   	  input |=  0x20;	  	 // turn on preset C
	mov R24,R2
	ori R24,32
	sts _input,R24
	.dbline 2537
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 2538
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 2539
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2540
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 2541
; 			   	  }
L699:
	.dbline 2542
; 		 	}
L697:
	.dbline 2543
; 		 	if ((data1 & 0x10) != 0){ 	// preset B
	sbrs R10,4
	rjmp L701
X455:
	.dbline 2543
	.dbline 2544
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2545
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2548
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 2550
; 		 
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2551
; 		 	   if ((input & 0x08) == 0){
	lds R2,_input
	sbrc R2,3
	rjmp L703
X456:
	.dbline 2551
	.dbline 2552
; 			   	  input |=  0x08;	  	 // turn on preset B
	mov R24,R2
	ori R24,8
	sts _input,R24
	.dbline 2553
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 2554
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 2555
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2556
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 2557
; 			   	  }
L703:
	.dbline 2558
; 		 	}
L701:
	.dbline 2559
; 		 	if ((data1 & 0x80) != 0){ 	// preset A
	sbrs R10,7
	rjmp L705
X457:
	.dbline 2559
	.dbline 2560
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2561
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2564
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 2566
; 		 
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2567
; 		 	   if ((input & 0x01) == 0){
	lds R2,_input
	sbrc R2,0
	rjmp L707
X458:
	.dbline 2567
	.dbline 2568
; 			   	  input |=  0x01;	  	 // turn on preset A
	mov R24,R2
	ori R24,1
	sts _input,R24
	.dbline 2569
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 2570
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 2571
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2572
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 2573
; 			   	  }
L707:
	.dbline 2574
; 		    }
L705:
	.dbline 2576
;  		 
; 		 if ((data1 & 0x02) != 0){ 	// input 4
	sbrs R10,1
	rjmp L709
X459:
	.dbline 2576
	.dbline 2577
;  	   	 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
	ldi R24,4999
	ldi R25,19
	sts _activity_counter+1,R25
	sts _activity_counter,R24
	.dbline 2580
; 		 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	//screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2581
; 		 	input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2582
; 			preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2583
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2585
; 		 	
; 			communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 2587
; 		    
; 			if ((input & 0x40) == 0){
	lds R2,_input
	sbrc R2,6
	rjmp L711
X460:
	.dbline 2587
	.dbline 2588
; 			   input |=  0x40;	 // turn on input 4
	mov R24,R2
	ori R24,64
	sts _input,R24
	.dbline 2589
; 			   input &= ~0x16;   // turn off input 1-3
	andi R24,233
	sts _input,R24
	.dbline 2590
; 			   input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 2591
; 			   }
L711:
	.dbline 2592
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 2593
; 		 }
L709:
	.dbline 2594
; 		 if ((data1 & 0x08) != 0){ 	// input 3
	sbrs R10,3
	rjmp L713
X461:
	.dbline 2594
	.dbline 2595
;  	   	 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
	ldi R24,4999
	ldi R25,19
	sts _activity_counter+1,R25
	sts _activity_counter,R24
	.dbline 2597
; 		 	
; 			communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 2601
; 						
; 			//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	//screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2602
; 		 	input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2603
; 			preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2604
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2605
; 		 	if ((input & 0x10) == 0){
	lds R2,_input
	sbrc R2,4
	rjmp L715
X462:
	.dbline 2605
	.dbline 2606
; 			   input |= 0x10;	 // turn on input 3
	mov R24,R2
	ori R24,16
	sts _input,R24
	.dbline 2607
; 			   input &= ~0x46;	 // turn off input 1,2 and 4
	andi R24,185
	sts _input,R24
	.dbline 2608
; 			   input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	.dbline 2609
; 			   }
L715:
	.dbline 2610
; 		  PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 2611
; 		 }
L713:
	.dbline 2612
;  		 if ((data1 & 0x20) != 0){ 	// input 2
	sbrs R10,5
	rjmp L717
X463:
	.dbline 2612
	.dbline 2613
; 		 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
	ldi R24,4999
	ldi R25,19
	sts _activity_counter+1,R25
	sts _activity_counter,R24
	.dbline 2615
; 		 	
; 			communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 2619
; 			
; 			//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	//screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2620
; 		 	input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2621
; 			preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2622
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2623
; 		 	if ((input & 0x04) == 0){
	lds R2,_input
	sbrc R2,2
	rjmp L719
X464:
	.dbline 2623
	.dbline 2624
; 			   input |= 0x04;	 // turn on input 2
	mov R24,R2
	ori R24,4
	sts _input,R24
	.dbline 2625
; 			   input &= ~0x52;	 // turn off input 1,3 and 4
	andi R24,173
	sts _input,R24
	.dbline 2626
; 			   input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	.dbline 2627
; 			   }
L719:
	.dbline 2628
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 2629
; 		 }
L717:
	.dbline 2630
;  		 if ((data1 & 0x40) != 0){ 	// input 1
	sbrs R10,6
	rjmp L721
X465:
	.dbline 2630
	.dbline 2631
; 		 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
	ldi R24,4999
	ldi R25,19
	sts _activity_counter+1,R25
	sts _activity_counter,R24
	.dbline 2633
; 		 	
; 			communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 2637
; 			
; 			//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		    //screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2638
; 		 	input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2639
; 			preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2640
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2641
; 		    if ((input & 0x02) == 0){
	lds R2,_input
	sbrc R2,1
	rjmp L723
X466:
	.dbline 2641
	.dbline 2642
; 			   input |= 0x02;	 // turn on input 1
	mov R24,R2
	ori R24,2
	sts _input,R24
	.dbline 2643
; 			   input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 2644
; 			   input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	.dbline 2645
; 			   }
L723:
	.dbline 2646
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 2647
; 		 }
L721:
	.dbline 2648
; 	  SAVE_INPUT_SOURCE_INFORMATION();
	xcall _SAVE_INPUT_SOURCE_INFORMATION
	.dbline 2649
; 	  PROCESS_AUDIO_SOURCE(source);
	lds R16,_source
	xcall _PROCESS_AUDIO_SOURCE
	.dbline 2650
; 	  }
L578:
	.dbline 2652
;  	 //PORTA = OUTPUT_LEDS(input, 0xFF);
; 	 SHIFT_OUT_LEDS();
	xcall _SHIFT_OUT_LEDS
	.dbline 2653
; 	 input_refresh = NO;
	clr R2
	sts _input_refresh,R2
	.dbline 2654
;  	 }
L575:
	.dbline 2655
;    }
L573:
	.dbline -2
L281:
	.dbline 0 ; func end
	xjmp pop_xgset300C
	.dbsym r data1 10 c
	.dbend
	.dbfunc e MODE5_PRESET_SOURCES _MODE5_PRESET_SOURCES fV
	.even
_MODE5_PRESET_SOURCES::
	.dbline -1
	.dbline 2659
; }
; /*************************************************************/
; void MODE5_PRESET_SOURCES(void)
; {
	.dbline 2660
;  	if (input_number == NO1){
	lds R24,_input_number
	cpi R24,49
	brne L728
X499:
	.dbline 2660
	.dbline 2661
; 	   *(presets + Preset_Offset - 7) = chI;
	ldi R24,73
	sts _presets+7-7,R24
	.dbline 2662
; 	   *(presets + Preset_Offset - 6) = chn;
	ldi R24,110
	sts _presets+7-6,R24
	.dbline 2663
; 	   *(presets + Preset_Offset - 5) = NO1;
	ldi R24,49
	sts _presets+7-5,R24
	.dbline 2664
; 	   }
	xjmp L729
L728:
	.dbline 2665
;  	else if (input_number == NO2){
	lds R24,_input_number
	cpi R24,50
	brne L736
X500:
	.dbline 2665
	.dbline 2666
; 	   *(presets + Preset_Offset - 7) = chI;
	ldi R24,73
	sts _presets+7-7,R24
	.dbline 2667
; 	   *(presets + Preset_Offset - 6) = chn;
	ldi R24,110
	sts _presets+7-6,R24
	.dbline 2668
; 	   *(presets + Preset_Offset - 5) = NO2;
	ldi R24,50
	sts _presets+7-5,R24
	.dbline 2669
; 	   }
	xjmp L737
L736:
	.dbline 2670
;     else if (input_number == NO3){
	lds R24,_input_number
	cpi R24,51
	brne L744
X501:
	.dbline 2670
	.dbline 2671
; 	   *(presets + Preset_Offset - 7) = chI;
	ldi R24,73
	sts _presets+7-7,R24
	.dbline 2672
; 	   *(presets + Preset_Offset - 6) = chn;
	ldi R24,110
	sts _presets+7-6,R24
	.dbline 2673
; 	   *(presets + Preset_Offset - 5) = NO3;
	ldi R24,51
	sts _presets+7-5,R24
	.dbline 2674
; 	   }
	xjmp L745
L744:
	.dbline 2675
;     else if (input_number == NO4){
	lds R24,_input_number
	cpi R24,52
	brne L752
X502:
	.dbline 2675
	.dbline 2676
; 	   *(presets + Preset_Offset - 7) = chI;
	ldi R24,73
	sts _presets+7-7,R24
	.dbline 2677
; 	   *(presets + Preset_Offset - 6) = chn;
	ldi R24,110
	sts _presets+7-6,R24
	.dbline 2678
; 	   *(presets + Preset_Offset - 5) = NO4;
	ldi R24,52
	sts _presets+7-5,R24
	.dbline 2679
; 	   }
L752:
L745:
L737:
L729:
	.dbline 2681
; 	   
;     if ((input & PRESET_MASK) == 0){
	lds R24,_input
	andi R24,169
	breq X576
	xjmp L760
X576:
X503:
	.dbline 2681
	.dbline 2682
;  	   *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 2683
; 	   *(presets + Preset_Offset - 3) = chL;
	ldi R24,76
	sts _presets+7-3,R24
	.dbline 2684
; 	   *(presets + Preset_Offset - 2) = cho;
	ldi R24,111
	sts _presets+7-2,R24
	.dbline 2685
; 	   *(presets + Preset_Offset - 1) = chR;
	ldi R24,82
	sts _presets+7-1,R24
	.dbline 2686
; 	   *(presets + Preset_Offset - 0) = cho;
	ldi R24,111
	sts _presets+7,R24
	.dbline 2689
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
	.dbline 2689
	.dbline 2690
;  	   	  *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 2691
; 	   	  *(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 2692
; 	   	  *(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 2693
;  	   	  if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L777
X507:
	.dbline 2694
; 	   	  	 *(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
L777:
	.dbline 2695
; 	   	  if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L780
X508:
	.dbline 2696
; 	  	   	 *(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
L780:
	.dbline 2697
; 	   	  if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L783
X509:
	.dbline 2698
; 	   	   	 *(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L783:
	.dbline 2700
; 	
; 	   	  *(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 2701
; 	   	  *(line2 + Audio_Offset + 5) = NO7;
	ldi R24,55
	sts _line2+5,R24
	.dbline 2702
; 	   	  *(line2 + Audio_Offset + 6) = NO5;
	ldi R24,53
	sts _line2+6,R24
	.dbline 2703
;  	   	  *(line2 + Audio_Offset + 7) = OMEGA;
	ldi R24,18
	sts _line2+7,R24
	.dbline 2704
; 	   	  }
	xjmp L761
L771:
	.dbline 2706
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
	.dbline 2706
	.dbline 2707
; 	   	  if (HD_SD == SD)
	lds R24,_HD_SD
	cpi R24,1
	brne L793
X512:
	.dbline 2708
; 		  	 *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	xjmp L794
L793:
	.dbline 2709
; 		  else if (HD_SD == HD)
	lds R2,_HD_SD
	tst R2
	brne L795
X513:
	.dbline 2710
; 		     *(line2 + Audio_Offset + 0) = chH;
	ldi R24,72
	sts _line2,R24
L795:
L794:
	.dbline 2711
; 		  *(line2 + Audio_Offset + 1) = NO1;
	ldi R24,49
	sts _line2+1,R24
	.dbline 2712
; 		  *(line2 + Audio_Offset + 2) = NO2;
	ldi R24,50
	sts _line2+2,R24
	.dbline 2713
; 		  *(line2 + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _line2+3,R24
	.dbline 2715
; 
; 		  *(line2 + Audio_Offset + 4) = SPACE;
	sts _line2+4,R24
	.dbline 2716
; 	   	  *(line2 + Audio_Offset + 5) = NO1;
	ldi R24,49
	sts _line2+5,R24
	.dbline 2717
; 	   	  *(line2 + Audio_Offset + 6) = DASH;
	ldi R24,45
	sts _line2+6,R24
	.dbline 2718
; 	   	  *(line2 + Audio_Offset + 7) = NO4;
	ldi R24,52
	sts _line2+7,R24
	.dbline 2719
; 	      }
	xjmp L761
L790:
	.dbline 2720
; 	   else if ((source == SET2_SDI34) || (source == SET3_SDI34)){
	lds R16,_source
	cpi R16,19
	breq L806
X514:
	cpi R16,24
	brne L804
X515:
L806:
	.dbline 2720
	.dbline 2721
; 	   	  if (HD_SD == SD)
	lds R24,_HD_SD
	cpi R24,1
	brne L807
X516:
	.dbline 2722
; 		  	 *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	xjmp L808
L807:
	.dbline 2723
; 		  else if (HD_SD == HD)
	lds R2,_HD_SD
	tst R2
	brne L809
X517:
	.dbline 2724
; 		     *(line2 + Audio_Offset + 0) = chH;
	ldi R24,72
	sts _line2,R24
L809:
L808:
	.dbline 2725
; 		  *(line2 + Audio_Offset + 1) = NO3;
	ldi R24,51
	sts _line2+1,R24
	.dbline 2726
; 		  *(line2 + Audio_Offset + 2) = NO4;
	ldi R24,52
	sts _line2+2,R24
	.dbline 2727
; 		  *(line2 + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _line2+3,R24
	.dbline 2729
; 
; 		  *(line2 + Audio_Offset + 4) = SPACE;
	sts _line2+4,R24
	.dbline 2730
; 	   	  *(line2 + Audio_Offset + 5) = NO5;
	ldi R24,53
	sts _line2+5,R24
	.dbline 2731
; 	   	  *(line2 + Audio_Offset + 6) = DASH;
	ldi R24,45
	sts _line2+6,R24
	.dbline 2732
; 	   	  *(line2 + Audio_Offset + 7) = NO8;
	ldi R24,56
	sts _line2+7,R24
	.dbline 2733
; 	   	  }
	xjmp L761
L804:
	.dbline 2735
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
	.dbline 2735
	.dbline 2736
;  	   		*(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 2737
; 	   		*(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 2738
; 	   		*(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 2739
; 	   		if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L824
X521:
	.dbline 2740
; 	   		   *(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
L824:
	.dbline 2741
; 	   		if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L827
X522:
	.dbline 2742
; 	   		   *(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
L827:
	.dbline 2743
; 	   		if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L830
X523:
	.dbline 2744
; 	   		   *(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L830:
	.dbline 2746
; 	
; 	   		*(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 2747
; 	   		*(line2 + Audio_Offset + 5) = NO1;
	ldi R24,49
	sts _line2+5,R24
	.dbline 2748
; 	   		*(line2 + Audio_Offset + 6) = NO1;
	sts _line2+6,R24
	.dbline 2749
; 	   		*(line2 + Audio_Offset + 7) = NO0;
	ldi R24,48
	sts _line2+7,R24
	.dbline 2750
; 	   		}
	.dbline 2760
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
	xjmp L761
L760:
	.dbline 2761
;     else if (preset == chA){
	lds R24,_preset
	cpi R24,65
	breq X578
	xjmp L837
X578:
X524:
	.dbline 2761
	.dbline 2763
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
	.dbline 2763
	.dbline 2764
; 	   	  *(line2 + Audio_Offset + 0) = NO7;
	ldi R24,55
	sts _line2,R24
	.dbline 2765
; 		  *(line2 + Audio_Offset + 1) = NO5;
	ldi R24,53
	sts _line2+1,R24
	.dbline 2766
; 		  *(line2 + Audio_Offset + 2) = OMEGA;
	ldi R24,18
	sts _line2+2,R24
	.dbline 2767
; 		  *(line2 + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _line2+3,R24
	.dbline 2768
; 		  }
	xjmp L840
L839:
	.dbline 2769
; 	   else if ((source == SET2_AES110) || (source == SET3_AES110)){
	lds R16,_source
	cpi R16,17
	breq L847
X527:
	cpi R16,22
	brne L845
X528:
L847:
	.dbline 2769
	.dbline 2770
; 	   	  *(line2 + Audio_Offset + 0) = NO1;
	ldi R24,49
	sts _line2,R24
	.dbline 2771
; 		  *(line2 + Audio_Offset + 1) = NO1;
	sts _line2+1,R24
	.dbline 2772
; 		  *(line2 + Audio_Offset + 2) = NO0;
	ldi R24,48
	sts _line2+2,R24
	.dbline 2773
; 		  *(line2 + Audio_Offset + 3) = OMEGA;
	ldi R24,18
	sts _line2+3,R24
	.dbline 2774
; 		  }
	xjmp L846
L845:
	.dbline 2775
; 	   else if ((source == SET2_SDI12) || (source == SET3_SDI12)){
	lds R16,_source
	cpi R16,18
	breq L853
X529:
	cpi R16,23
	brne L851
X530:
L853:
	.dbline 2775
	.dbline 2776
; 	   	  *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 2777
; 		  *(line2 + Audio_Offset + 1) = NO1;
	ldi R24,49
	sts _line2+1,R24
	.dbline 2778
; 		  *(line2 + Audio_Offset + 2) = NO2;
	ldi R24,50
	sts _line2+2,R24
	.dbline 2779
; 		  *(line2 + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _line2+3,R24
	.dbline 2780
; 	      }
	xjmp L852
L851:
	.dbline 2782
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
	.dbline 2782
	.dbline 2783
; 	   	  *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 2784
; 		  *(line2 + Audio_Offset + 1) = NO3;
	ldi R24,51
	sts _line2+1,R24
	.dbline 2785
; 		  *(line2 + Audio_Offset + 2) = NO4;
	ldi R24,52
	sts _line2+2,R24
	.dbline 2786
; 		  *(line2 + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _line2+3,R24
	.dbline 2787
; 	   	  }
L857:
L852:
L846:
L840:
	.dbline 2789
; 	   
; 	   if (preset_selector == LEFT){
	lds R2,_preset_selector
	tst R2
	brne L863
X533:
	.dbline 2789
	.dbline 2790
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 2791
; 	   	  *(presets + Preset_Offset - 3) = chC;
	ldi R24,67
	sts _presets+7-3,R24
	.dbline 2792
; 	   	  *(presets + Preset_Offset - 2) = chh;
	ldi R24,104
	sts _presets+7-2,R24
	.dbline 2793
; 	   	  *(presets + Preset_Offset - 1) = NO1;
	ldi R24,49
	sts _presets+7-1,R24
	.dbline 2794
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 2796
; 	   
; 		  *(line2 + Audio_Offset + 5) = chC;
	ldi R24,67
	sts _line2+5,R24
	.dbline 2797
; 	   	  *(line2 + Audio_Offset + 6) = chh;
	ldi R24,104
	sts _line2+6,R24
	.dbline 2798
; 	   	  *(line2 + Audio_Offset + 7) = NO1;
	ldi R24,49
	sts _line2+7,R24
	.dbline 2799
; 	   	  }
	xjmp L838
L863:
	.dbline 2801
; 	   
; 	   else if (preset_selector == RIGHT){
	lds R24,_preset_selector
	cpi R24,1
	brne L877
X534:
	.dbline 2801
	.dbline 2802
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 2803
; 	   	  *(presets + Preset_Offset - 3) = chC;
	ldi R24,67
	sts _presets+7-3,R24
	.dbline 2804
; 	   	  *(presets + Preset_Offset - 2) = chh;
	ldi R24,104
	sts _presets+7-2,R24
	.dbline 2805
; 	   	  *(presets + Preset_Offset - 1) = NO2;
	ldi R24,50
	sts _presets+7-1,R24
	.dbline 2806
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 2808
; 	   	  
; 		  *(line2 + Audio_Offset + 5) = chC;
	ldi R24,67
	sts _line2+5,R24
	.dbline 2809
; 	   	  *(line2 + Audio_Offset + 6) = chh;
	ldi R24,104
	sts _line2+6,R24
	.dbline 2810
; 	   	  *(line2 + Audio_Offset + 7) = NO2;
	ldi R24,50
	sts _line2+7,R24
	.dbline 2811
; 	   	  }
	xjmp L838
L877:
	.dbline 2812
; 	   else if (preset_selector == LEFT_AND_RIGHT){
	lds R24,_preset_selector
	cpi R24,2
	brne L891
X535:
	.dbline 2812
	.dbline 2813
; 	      *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 2814
; 	   	  *(presets + Preset_Offset - 3) = NO1;
	ldi R24,49
	sts _presets+7-3,R24
	.dbline 2815
; 	   	  *(presets + Preset_Offset - 2) = F_SLASH;
	ldi R24,47
	sts _presets+7-2,R24
	.dbline 2816
; 	   	  *(presets + Preset_Offset - 1) = NO2;
	ldi R24,50
	sts _presets+7-1,R24
	.dbline 2817
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 2819
; 	   	  
; 		  *(line2 + Audio_Offset + 5) = NO1;
	ldi R24,49
	sts _line2+5,R24
	.dbline 2820
; 	   	  *(line2 + Audio_Offset + 6) = F_SLASH;
	ldi R24,47
	sts _line2+6,R24
	.dbline 2821
; 	   	  *(line2 + Audio_Offset + 7) = NO2;
	ldi R24,50
	sts _line2+7,R24
	.dbline 2822
; 	   	  }
	xjmp L838
L891:
	.dbline 2823
; 	   else if (preset_selector == LEFT_PLUS_RIGHT){
	lds R24,_preset_selector
	cpi R24,3
	breq X579
	xjmp L838
X579:
X536:
	.dbline 2823
	.dbline 2824
; 	      *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 2825
; 	   	  *(presets + Preset_Offset - 3) = NO1;
	ldi R24,49
	sts _presets+7-3,R24
	.dbline 2826
; 	   	  *(presets + Preset_Offset - 2) = PLUS;
	ldi R24,43
	sts _presets+7-2,R24
	.dbline 2827
; 	   	  *(presets + Preset_Offset - 1) = NO2;
	ldi R24,50
	sts _presets+7-1,R24
	.dbline 2828
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 2830
; 	   	  
; 		  *(line2 + Audio_Offset + 5) = NO1;
	ldi R24,49
	sts _line2+5,R24
	.dbline 2831
; 	   	  *(line2 + Audio_Offset + 6) = PLUS;
	ldi R24,43
	sts _line2+6,R24
	.dbline 2832
; 	   	  *(line2 + Audio_Offset + 7) = NO2;
	ldi R24,50
	sts _line2+7,R24
	.dbline 2833
; 	   	  }
	.dbline 2834
; 	   }
	xjmp L838
L837:
	.dbline 2835
;     else if (preset == chB){
	lds R24,_preset
	cpi R24,66
	breq X580
	xjmp L919
X580:
X537:
	.dbline 2835
	.dbline 2836
;  	   if ((source == SET2_AES75) || (source == SET3_AES75)){
	lds R16,_source
	cpi R16,16
	breq L923
X538:
	cpi R16,21
	brne L921
X539:
L923:
	.dbline 2836
	.dbline 2837
; 	   	  *(line2 + Audio_Offset + 0) = NO7;
	ldi R24,55
	sts _line2,R24
	.dbline 2838
; 		  *(line2 + Audio_Offset + 1) = NO5;
	ldi R24,53
	sts _line2+1,R24
	.dbline 2839
; 		  *(line2 + Audio_Offset + 2) = OMEGA;
	ldi R24,18
	sts _line2+2,R24
	.dbline 2840
; 		  *(line2 + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _line2+3,R24
	.dbline 2841
; 		  }
	xjmp L922
L921:
	.dbline 2842
; 	   else if ((source == SET2_AES110) || (source == SET3_AES110)){
	lds R16,_source
	cpi R16,17
	breq L929
X540:
	cpi R16,22
	brne L927
X541:
L929:
	.dbline 2842
	.dbline 2843
; 	   	  *(line2 + Audio_Offset + 0) = NO1;
	ldi R24,49
	sts _line2,R24
	.dbline 2844
; 		  *(line2 + Audio_Offset + 1) = NO1;
	sts _line2+1,R24
	.dbline 2845
; 		  *(line2 + Audio_Offset + 2) = NO0;
	ldi R24,48
	sts _line2+2,R24
	.dbline 2846
; 		  *(line2 + Audio_Offset + 3) = OMEGA;
	ldi R24,18
	sts _line2+3,R24
	.dbline 2847
; 		  }
	xjmp L928
L927:
	.dbline 2848
; 	   else if ((source == SET2_SDI12) || (source == SET3_SDI12)){
	lds R16,_source
	cpi R16,18
	breq L935
X542:
	cpi R16,23
	brne L933
X543:
L935:
	.dbline 2848
	.dbline 2849
; 	   	  *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 2850
; 		  *(line2 + Audio_Offset + 1) = NO1;
	ldi R24,49
	sts _line2+1,R24
	.dbline 2851
; 		  *(line2 + Audio_Offset + 2) = NO2;
	ldi R24,50
	sts _line2+2,R24
	.dbline 2852
; 		  *(line2 + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _line2+3,R24
	.dbline 2853
; 	      }
	xjmp L934
L933:
	.dbline 2854
; 	   else if ((source == SET2_SDI34) || (source == SET3_SDI34)){
	lds R16,_source
	cpi R16,19
	breq L941
X544:
	cpi R16,24
	brne L939
X545:
L941:
	.dbline 2854
	.dbline 2855
; 	   	  *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 2856
; 		  *(line2 + Audio_Offset + 1) = NO3;
	ldi R24,51
	sts _line2+1,R24
	.dbline 2857
; 		  *(line2 + Audio_Offset + 2) = NO4;
	ldi R24,52
	sts _line2+2,R24
	.dbline 2858
; 		  *(line2 + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _line2+3,R24
	.dbline 2859
; 	   	  }
L939:
L934:
L928:
L922:
	.dbline 2861
; 	   
; 	   if (preset_selector == LEFT){
	lds R2,_preset_selector
	tst R2
	brne L945
X546:
	.dbline 2861
	.dbline 2862
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 2863
; 	   	  *(presets + Preset_Offset - 3) = chC;
	ldi R24,67
	sts _presets+7-3,R24
	.dbline 2864
; 	   	  *(presets + Preset_Offset - 2) = chh;
	ldi R24,104
	sts _presets+7-2,R24
	.dbline 2865
; 	   	  *(presets + Preset_Offset - 1) = NO3;
	ldi R24,51
	sts _presets+7-1,R24
	.dbline 2866
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 2868
; 		  
; 		  *(line2 + Audio_Offset + 5) = chC;
	ldi R24,67
	sts _line2+5,R24
	.dbline 2869
; 	   	  *(line2 + Audio_Offset + 6) = chh;
	ldi R24,104
	sts _line2+6,R24
	.dbline 2870
; 	   	  *(line2 + Audio_Offset + 7) = NO3;
	ldi R24,51
	sts _line2+7,R24
	.dbline 2871
; 	   	  }
	xjmp L920
L945:
	.dbline 2872
; 	   else if (preset_selector == RIGHT){
	lds R24,_preset_selector
	cpi R24,1
	brne L959
X547:
	.dbline 2872
	.dbline 2873
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 2874
; 	   	  *(presets + Preset_Offset - 3) = chC;
	ldi R24,67
	sts _presets+7-3,R24
	.dbline 2875
; 	   	  *(presets + Preset_Offset - 2) = chh;
	ldi R24,104
	sts _presets+7-2,R24
	.dbline 2876
; 	   	  *(presets + Preset_Offset - 1) = NO4;
	ldi R24,52
	sts _presets+7-1,R24
	.dbline 2877
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 2879
; 		  
; 		  *(line2 + Audio_Offset + 5) = chC;
	ldi R24,67
	sts _line2+5,R24
	.dbline 2880
; 	   	  *(line2 + Audio_Offset + 6) = chh;
	ldi R24,104
	sts _line2+6,R24
	.dbline 2881
; 	   	  *(line2 + Audio_Offset + 7) = NO4;
	ldi R24,52
	sts _line2+7,R24
	.dbline 2882
; 	   	  }
	xjmp L920
L959:
	.dbline 2883
; 	   else if (preset_selector == LEFT_AND_RIGHT){
	lds R24,_preset_selector
	cpi R24,2
	brne L973
X548:
	.dbline 2883
	.dbline 2884
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 2885
; 	   	  *(presets + Preset_Offset - 3) = NO3;
	ldi R24,51
	sts _presets+7-3,R24
	.dbline 2886
; 	   	  *(presets + Preset_Offset - 2) = F_SLASH;
	ldi R24,47
	sts _presets+7-2,R24
	.dbline 2887
; 	   	  *(presets + Preset_Offset - 1) = NO4;
	ldi R24,52
	sts _presets+7-1,R24
	.dbline 2888
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 2890
; 		  
; 		  *(line2 + Audio_Offset + 5) = NO3;
	ldi R24,51
	sts _line2+5,R24
	.dbline 2891
; 	   	  *(line2 + Audio_Offset + 6) = F_SLASH;
	ldi R24,47
	sts _line2+6,R24
	.dbline 2892
; 	   	  *(line2 + Audio_Offset + 7) = NO4;
	ldi R24,52
	sts _line2+7,R24
	.dbline 2893
; 	   	  }
	xjmp L920
L973:
	.dbline 2894
; 	   else if (preset_selector == LEFT_PLUS_RIGHT){
	lds R24,_preset_selector
	cpi R24,3
	breq X581
	xjmp L920
X581:
X549:
	.dbline 2894
	.dbline 2895
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 2896
; 	   	  *(presets + Preset_Offset - 3) = NO3;
	ldi R24,51
	sts _presets+7-3,R24
	.dbline 2897
; 	   	  *(presets + Preset_Offset - 2) = PLUS;
	ldi R24,43
	sts _presets+7-2,R24
	.dbline 2898
; 	   	  *(presets + Preset_Offset - 1) = NO4;
	ldi R24,52
	sts _presets+7-1,R24
	.dbline 2899
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 2901
; 		  
; 		  *(line2 + Audio_Offset + 5) = NO3;
	ldi R24,51
	sts _line2+5,R24
	.dbline 2902
; 	   	  *(line2 + Audio_Offset + 6) = PLUS;
	ldi R24,43
	sts _line2+6,R24
	.dbline 2903
; 	   	  *(line2 + Audio_Offset + 7) = NO4;
	ldi R24,52
	sts _line2+7,R24
	.dbline 2904
; 	   	  }  
	.dbline 2905
; 	   }
	xjmp L920
L919:
	.dbline 2906
;     else if (preset == chC){
	lds R24,_preset
	cpi R24,67
	breq X582
	xjmp L1001
X582:
X550:
	.dbline 2906
	.dbline 2907
;  	   if ((source == SET2_AES75) || (source == SET3_AES75)){
	lds R16,_source
	cpi R16,16
	breq L1005
X551:
	cpi R16,21
	brne L1003
X552:
L1005:
	.dbline 2907
	.dbline 2908
; 	   	  *(line2 + Audio_Offset + 0) = NO7;
	ldi R24,55
	sts _line2,R24
	.dbline 2909
; 		  *(line2 + Audio_Offset + 1) = NO5;
	ldi R24,53
	sts _line2+1,R24
	.dbline 2910
; 		  *(line2 + Audio_Offset + 2) = OMEGA;
	ldi R24,18
	sts _line2+2,R24
	.dbline 2911
; 		  *(line2 + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _line2+3,R24
	.dbline 2912
; 		  }
	xjmp L1004
L1003:
	.dbline 2913
; 	   else if ((source == SET2_AES110) || (source == SET3_AES110)){
	lds R16,_source
	cpi R16,17
	breq L1011
X553:
	cpi R16,22
	brne L1009
X554:
L1011:
	.dbline 2913
	.dbline 2914
; 	   	  *(line2 + Audio_Offset + 0) = NO1;
	ldi R24,49
	sts _line2,R24
	.dbline 2915
; 		  *(line2 + Audio_Offset + 1) = NO1;
	sts _line2+1,R24
	.dbline 2916
; 		  *(line2 + Audio_Offset + 2) = NO0;
	ldi R24,48
	sts _line2+2,R24
	.dbline 2917
; 		  *(line2 + Audio_Offset + 3) = OMEGA;
	ldi R24,18
	sts _line2+3,R24
	.dbline 2918
; 		  }
	xjmp L1010
L1009:
	.dbline 2919
; 	   else if ((source == SET2_SDI12) || (source == SET3_SDI12)){
	lds R16,_source
	cpi R16,18
	breq L1017
X555:
	cpi R16,23
	brne L1015
X556:
L1017:
	.dbline 2919
	.dbline 2920
; 	   	  *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 2921
; 		  *(line2 + Audio_Offset + 1) = NO1;
	ldi R24,49
	sts _line2+1,R24
	.dbline 2922
; 		  *(line2 + Audio_Offset + 2) = NO2;
	ldi R24,50
	sts _line2+2,R24
	.dbline 2923
; 		  *(line2 + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _line2+3,R24
	.dbline 2924
; 	      }
	xjmp L1016
L1015:
	.dbline 2925
; 	   else if ((source == SET2_SDI34) || (source == SET3_SDI34)){
	lds R16,_source
	cpi R16,19
	breq L1023
X557:
	cpi R16,24
	brne L1021
X558:
L1023:
	.dbline 2925
	.dbline 2926
; 	   	  *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 2927
; 		  *(line2 + Audio_Offset + 1) = NO3;
	ldi R24,51
	sts _line2+1,R24
	.dbline 2928
; 		  *(line2 + Audio_Offset + 2) = NO4;
	ldi R24,52
	sts _line2+2,R24
	.dbline 2929
; 		  *(line2 + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _line2+3,R24
	.dbline 2930
; 	   	  }
L1021:
L1016:
L1010:
L1004:
	.dbline 2932
; 		  
; 	   if (preset_selector == LEFT){
	lds R2,_preset_selector
	tst R2
	brne L1027
X559:
	.dbline 2932
	.dbline 2933
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 2934
; 	   	  *(presets + Preset_Offset - 3) = chC;
	ldi R24,67
	sts _presets+7-3,R24
	.dbline 2935
; 	   	  *(presets + Preset_Offset - 2) = chh;
	ldi R24,104
	sts _presets+7-2,R24
	.dbline 2936
; 	   	  *(presets + Preset_Offset - 1) = NO5;
	ldi R24,53
	sts _presets+7-1,R24
	.dbline 2937
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 2939
; 	   	  
; 		  *(line2 + Audio_Offset + 5) = chC;
	ldi R24,67
	sts _line2+5,R24
	.dbline 2940
; 	   	  *(line2 + Audio_Offset + 6) = chh;
	ldi R24,104
	sts _line2+6,R24
	.dbline 2941
; 	   	  *(line2 + Audio_Offset + 7) = NO5;
	ldi R24,53
	sts _line2+7,R24
	.dbline 2942
; 	   	  }
	xjmp L1002
L1027:
	.dbline 2943
; 	   else if (preset_selector == RIGHT){
	lds R24,_preset_selector
	cpi R24,1
	brne L1041
X560:
	.dbline 2943
	.dbline 2944
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 2945
; 	   	  *(presets + Preset_Offset - 3) = chC;
	ldi R24,67
	sts _presets+7-3,R24
	.dbline 2946
; 	   	  *(presets + Preset_Offset - 2) = chh;
	ldi R24,104
	sts _presets+7-2,R24
	.dbline 2947
; 	   	  *(presets + Preset_Offset - 1) = NO6;
	ldi R24,54
	sts _presets+7-1,R24
	.dbline 2948
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 2950
; 	   	  
; 		  *(line2 + Audio_Offset + 5) = chC;
	ldi R24,67
	sts _line2+5,R24
	.dbline 2951
; 	   	  *(line2 + Audio_Offset + 6) = chh;
	ldi R24,104
	sts _line2+6,R24
	.dbline 2952
; 	   	  *(line2 + Audio_Offset + 7) = NO6;
	ldi R24,54
	sts _line2+7,R24
	.dbline 2953
; 	   	  }
	xjmp L1002
L1041:
	.dbline 2954
; 	   else if (preset_selector == LEFT_AND_RIGHT){
	lds R24,_preset_selector
	cpi R24,2
	brne L1055
X561:
	.dbline 2954
	.dbline 2955
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 2956
; 	   	  *(presets + Preset_Offset - 3) = NO5;
	ldi R24,53
	sts _presets+7-3,R24
	.dbline 2957
; 	   	  *(presets + Preset_Offset - 2) = F_SLASH;
	ldi R24,47
	sts _presets+7-2,R24
	.dbline 2958
; 	   	  *(presets + Preset_Offset - 1) = NO6;
	ldi R24,54
	sts _presets+7-1,R24
	.dbline 2959
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 2961
; 	   	  
; 		  *(line2 + Audio_Offset + 5) = NO5;
	ldi R24,53
	sts _line2+5,R24
	.dbline 2962
; 	   	  *(line2 + Audio_Offset + 6) = F_SLASH;
	ldi R24,47
	sts _line2+6,R24
	.dbline 2963
; 	   	  *(line2 + Audio_Offset + 7) = NO6;
	ldi R24,54
	sts _line2+7,R24
	.dbline 2964
; 	   	  }
	xjmp L1002
L1055:
	.dbline 2965
; 		else if (preset_selector == LEFT_PLUS_RIGHT){
	lds R24,_preset_selector
	cpi R24,3
	breq X583
	xjmp L1002
X583:
X562:
	.dbline 2965
	.dbline 2966
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 2967
; 	   	  *(presets + Preset_Offset - 3) = NO5;
	ldi R24,53
	sts _presets+7-3,R24
	.dbline 2968
; 	   	  *(presets + Preset_Offset - 2) = PLUS;
	ldi R24,43
	sts _presets+7-2,R24
	.dbline 2969
; 	   	  *(presets + Preset_Offset - 1) = NO6;
	ldi R24,54
	sts _presets+7-1,R24
	.dbline 2970
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 2972
; 	   	  
; 		  *(line2 + Audio_Offset + 5) = NO5;
	ldi R24,53
	sts _line2+5,R24
	.dbline 2973
; 	   	  *(line2 + Audio_Offset + 6) = PLUS;
	ldi R24,43
	sts _line2+6,R24
	.dbline 2974
; 	   	  *(line2 + Audio_Offset + 7) = NO6;
	ldi R24,54
	sts _line2+7,R24
	.dbline 2975
; 	   	  }
	.dbline 2976
; 		}
	xjmp L1002
L1001:
	.dbline 2977
;     else if (preset == chD){
	lds R24,_preset
	cpi R24,68
	breq X584
	xjmp L1083
X584:
X563:
	.dbline 2977
	.dbline 2978
;  	   if ((source == SET2_AES75) || (source == SET3_AES75)){
	lds R16,_source
	cpi R16,16
	breq L1087
X564:
	cpi R16,21
	brne L1085
X565:
L1087:
	.dbline 2978
	.dbline 2979
; 	   	  *(line2 + Audio_Offset + 0) = NO7;
	ldi R24,55
	sts _line2,R24
	.dbline 2980
; 		  *(line2 + Audio_Offset + 1) = NO5;
	ldi R24,53
	sts _line2+1,R24
	.dbline 2981
; 		  *(line2 + Audio_Offset + 2) = OMEGA;
	ldi R24,18
	sts _line2+2,R24
	.dbline 2982
; 		  *(line2 + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _line2+3,R24
	.dbline 2983
; 		  }
	xjmp L1086
L1085:
	.dbline 2984
; 	   else if ((source == SET2_AES110) || (source == SET3_AES110)){
	lds R16,_source
	cpi R16,17
	breq L1093
X566:
	cpi R16,22
	brne L1091
X567:
L1093:
	.dbline 2984
	.dbline 2985
; 	   	  *(line2 + Audio_Offset + 0) = NO1;
	ldi R24,49
	sts _line2,R24
	.dbline 2986
; 		  *(line2 + Audio_Offset + 1) = NO1;
	sts _line2+1,R24
	.dbline 2987
; 		  *(line2 + Audio_Offset + 2) = NO0;
	ldi R24,48
	sts _line2+2,R24
	.dbline 2988
; 		  *(line2 + Audio_Offset + 3) = OMEGA;
	ldi R24,18
	sts _line2+3,R24
	.dbline 2989
; 		  }
	xjmp L1092
L1091:
	.dbline 2990
; 	   else if ((source == SET2_SDI12) || (source == SET3_SDI12)){
	lds R16,_source
	cpi R16,18
	breq L1099
X568:
	cpi R16,23
	brne L1097
X569:
L1099:
	.dbline 2990
	.dbline 2991
; 	   	  *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 2992
; 		  *(line2 + Audio_Offset + 1) = NO1;
	ldi R24,49
	sts _line2+1,R24
	.dbline 2993
; 		  *(line2 + Audio_Offset + 2) = NO2;
	ldi R24,50
	sts _line2+2,R24
	.dbline 2994
; 		  *(line2 + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _line2+3,R24
	.dbline 2995
; 	      }
	xjmp L1098
L1097:
	.dbline 2996
; 	   else if ((source == SET2_SDI34) || (source == SET3_SDI34)){
	lds R16,_source
	cpi R16,19
	breq L1105
X570:
	cpi R16,24
	brne L1103
X571:
L1105:
	.dbline 2996
	.dbline 2997
; 	   	  *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 2998
; 		  *(line2 + Audio_Offset + 1) = NO3;
	ldi R24,51
	sts _line2+1,R24
	.dbline 2999
; 		  *(line2 + Audio_Offset + 2) = NO4;
	ldi R24,52
	sts _line2+2,R24
	.dbline 3000
; 		  *(line2 + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _line2+3,R24
	.dbline 3001
; 	   	  }
L1103:
L1098:
L1092:
L1086:
	.dbline 3003
; 		  
; 	   if (preset_selector == LEFT){
	lds R2,_preset_selector
	tst R2
	brne L1109
X572:
	.dbline 3003
	.dbline 3004
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 3005
; 	   	  *(presets + Preset_Offset - 3) = chC;
	ldi R24,67
	sts _presets+7-3,R24
	.dbline 3006
; 	   	  *(presets + Preset_Offset - 2) = chh;
	ldi R24,104
	sts _presets+7-2,R24
	.dbline 3007
; 	   	  *(presets + Preset_Offset - 1) = NO7;
	ldi R24,55
	sts _presets+7-1,R24
	.dbline 3008
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 3010
; 	   	  
; 		  *(line2 + Audio_Offset + 5) = chC;
	ldi R24,67
	sts _line2+5,R24
	.dbline 3011
; 	   	  *(line2 + Audio_Offset + 6) = chh;
	ldi R24,104
	sts _line2+6,R24
	.dbline 3012
; 	   	  *(line2 + Audio_Offset + 7) = NO7;
	ldi R24,55
	sts _line2+7,R24
	.dbline 3013
; 	   	  }
L1109:
	.dbline 3014
; 	   if (preset_selector == RIGHT){
	lds R24,_preset_selector
	cpi R24,1
	brne L1123
X573:
	.dbline 3014
	.dbline 3015
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 3016
; 	   	  *(presets + Preset_Offset - 3) = chC;
	ldi R24,67
	sts _presets+7-3,R24
	.dbline 3017
; 	   	  *(presets + Preset_Offset - 2) = chh;
	ldi R24,104
	sts _presets+7-2,R24
	.dbline 3018
; 	   	  *(presets + Preset_Offset - 1) = NO8;
	ldi R24,56
	sts _presets+7-1,R24
	.dbline 3019
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 3021
; 	   	  
; 		  *(line2 + Audio_Offset + 5) = chC;
	ldi R24,67
	sts _line2+5,R24
	.dbline 3022
; 	   	  *(line2 + Audio_Offset + 6) = chh;
	ldi R24,104
	sts _line2+6,R24
	.dbline 3023
; 	   	  *(line2 + Audio_Offset + 7) = NO8;
	ldi R24,56
	sts _line2+7,R24
	.dbline 3024
; 	   	  }
L1123:
	.dbline 3025
; 	   if (preset_selector == LEFT_AND_RIGHT){
	lds R24,_preset_selector
	cpi R24,2
	brne L1137
X574:
	.dbline 3025
	.dbline 3026
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 3027
; 	   	  *(presets + Preset_Offset - 3) = NO7;
	ldi R24,55
	sts _presets+7-3,R24
	.dbline 3028
; 	   	  *(presets + Preset_Offset - 2) = F_SLASH;
	ldi R24,47
	sts _presets+7-2,R24
	.dbline 3029
; 	   	  *(presets + Preset_Offset - 1) = NO8;
	ldi R24,56
	sts _presets+7-1,R24
	.dbline 3030
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 3032
; 	   	  
; 		  *(line2 + Audio_Offset + 5) = NO7;
	ldi R24,55
	sts _line2+5,R24
	.dbline 3033
; 	   	  *(line2 + Audio_Offset + 6) = F_SLASH;
	ldi R24,47
	sts _line2+6,R24
	.dbline 3034
; 	   	  *(line2 + Audio_Offset + 7) = NO8;
	ldi R24,56
	sts _line2+7,R24
	.dbline 3035
; 	   	  }
L1137:
	.dbline 3036
; 		if (preset_selector == LEFT_PLUS_RIGHT){
	lds R24,_preset_selector
	cpi R24,3
	brne L1151
X575:
	.dbline 3036
	.dbline 3037
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 3038
; 	   	  *(presets + Preset_Offset - 3) = NO7;
	ldi R24,55
	sts _presets+7-3,R24
	.dbline 3039
; 	   	  *(presets + Preset_Offset - 2) = PLUS;
	ldi R24,43
	sts _presets+7-2,R24
	.dbline 3040
; 	   	  *(presets + Preset_Offset - 1) = NO8;
	ldi R24,56
	sts _presets+7-1,R24
	.dbline 3041
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 3043
; 	   	  
; 		  *(line2 + Audio_Offset + 5) = NO7;
	ldi R24,55
	sts _line2+5,R24
	.dbline 3044
; 	   	  *(line2 + Audio_Offset + 6) = PLUS;
	ldi R24,43
	sts _line2+6,R24
	.dbline 3045
; 	   	  *(line2 + Audio_Offset + 7) = NO8;
	ldi R24,56
	sts _line2+7,R24
	.dbline 3046
; 	   	  }
L1151:
	.dbline 3047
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
	.dbline 3052
; }
; 
; /************************************************************/
; void MODE5_INPUT_SOURCES(void)
; {
	.dbline 3054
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
	.dbline 3054
	.dbline 3055
;  	*(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 3056
; 	*(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 3057
; 	*(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 3058
;  	if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1172
X588:
	.dbline 3059
; 	   *(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
L1172:
	.dbline 3060
; 	if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1175
X589:
	.dbline 3061
; 	   *(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
L1175:
	.dbline 3062
; 	if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1178
X590:
	.dbline 3063
; 	   *(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L1178:
	.dbline 3065
; 	
; 	*(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 3066
; 	*(line2 + Audio_Offset + 5) = NO7;
	ldi R24,55
	sts _line2+5,R24
	.dbline 3067
; 	*(line2 + Audio_Offset + 6) = NO5;
	ldi R24,53
	sts _line2+6,R24
	.dbline 3068
;  	*(line2 + Audio_Offset + 7) = OMEGA;
	ldi R24,18
	sts _line2+7,R24
	.dbline 3069
; 	}
	xjmp L1167
L1166:
	.dbline 3083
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
	.dbline 3083
	.dbline 3084
;  	*(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 3085
; 	*(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 3086
; 	*(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 3087
; 	if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1191
X594:
	.dbline 3088
; 	   *(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
L1191:
	.dbline 3089
; 	if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1194
X595:
	.dbline 3090
; 	   *(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
L1194:
	.dbline 3091
; 	if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1197
X596:
	.dbline 3092
; 	   *(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L1197:
	.dbline 3094
; 	
; 	*(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 3095
; 	*(line2 + Audio_Offset + 5) = NO1;
	ldi R24,49
	sts _line2+5,R24
	.dbline 3096
; 	*(line2 + Audio_Offset + 6) = NO1;
	sts _line2+6,R24
	.dbline 3097
; 	*(line2 + Audio_Offset + 7) = NO0;
	ldi R24,48
	sts _line2+7,R24
	.dbline 3098
; 	}
	xjmp L1186
L1185:
	.dbline 3113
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
	.dbline 3113
	.dbline 3114
;  	*(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 3115
; 	*(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 3116
; 	*(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 3117
;  	if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1210
X600:
	.dbline 3118
; 	   *(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
L1210:
	.dbline 3119
; 	if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1213
X601:
	.dbline 3120
; 	   *(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
L1213:
	.dbline 3121
; 	if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1216
X602:
	.dbline 3122
; 	   *(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L1216:
	.dbline 3124
; 	
; 	*(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 3125
; 	*(line2 + Audio_Offset + 5) = chA;
	ldi R24,65
	sts _line2+5,R24
	.dbline 3126
; 	*(line2 + Audio_Offset + 6) = chL;
	ldi R24,76
	sts _line2+6,R24
	.dbline 3127
;  	*(line2 + Audio_Offset + 7) = chG;
	ldi R24,71
	sts _line2+7,R24
	.dbline 3128
; 	}
	xjmp L1205
L1204:
	.dbline 3143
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
	.dbline 3143
	.dbline 3144
;  	if (HD_SD == SD){
	lds R24,_HD_SD
	cpi R24,1
	brne L1227
X606:
	.dbline 3144
	.dbline 3145
; 	   	  *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 3146
; 		  *(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 3147
; 	   	  *(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 3148
;  	   	  if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1231
X607:
	.dbline 3149
; 	   	  	 *(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
L1231:
	.dbline 3150
; 		  if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1234
X608:
	.dbline 3151
; 	   	  	 *(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
L1234:
	.dbline 3152
; 		  if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1237
X609:
	.dbline 3153
; 	   	  	 *(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L1237:
	.dbline 3155
; 		  
; 		  *(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 3156
; 		  *(line2 + Audio_Offset + 5) = chS;
	ldi R24,83
	sts _line2+5,R24
	.dbline 3157
; 	   	  *(line2 + Audio_Offset + 6) = NO1;
	ldi R24,49
	sts _line2+6,R24
	.dbline 3158
;  	   	  *(line2 + Audio_Offset + 7) = NO2;
	ldi R24,50
	sts _line2+7,R24
	.dbline 3159
; 	   	  }
	xjmp L1224
L1227:
	.dbline 3160
; 	else if (HD_SD == HD){
	lds R2,_HD_SD
	tst R2
	breq X626
	xjmp L1224
X626:
X610:
	.dbline 3160
	.dbline 3161
; 	      *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 3162
; 		  *(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 3163
; 	   	  *(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 3164
;  	   	  if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1248
X611:
	.dbline 3165
; 	   	  	 *(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
L1248:
	.dbline 3166
; 		  if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1251
X612:
	.dbline 3167
; 	   	  	 *(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
L1251:
	.dbline 3168
; 		  if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1254
X613:
	.dbline 3169
; 	   	  	 *(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L1254:
	.dbline 3171
; 	   	  
; 		  *(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 3172
; 		  *(line2 + Audio_Offset + 5) = chH;
	ldi R24,72
	sts _line2+5,R24
	.dbline 3173
; 	   	  *(line2 + Audio_Offset + 6) = NO1;
	ldi R24,49
	sts _line2+6,R24
	.dbline 3174
;  	   	  *(line2 + Audio_Offset + 7) = NO2;
	ldi R24,50
	sts _line2+7,R24
	.dbline 3175
; 	   	  }
	.dbline 3176
; 	}
	xjmp L1224
L1223:
	.dbline 3219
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
	.dbline 3219
	.dbline 3220
;  	if (HD_SD == SD){
	lds R24,_HD_SD
	cpi R24,1
	brne L1265
X617:
	.dbline 3220
	.dbline 3221
; 	   	  *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 3222
; 		  *(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 3223
; 	   	  *(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 3224
;  	   	  if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1269
X618:
	.dbline 3225
; 	   	  	 *(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
L1269:
	.dbline 3226
; 		  if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1272
X619:
	.dbline 3227
; 	   	  	 *(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
L1272:
	.dbline 3228
; 		  if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1275
X620:
	.dbline 3229
; 	   	  	 *(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L1275:
	.dbline 3231
; 		  
; 		  *(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 3232
; 		  *(line2 + Audio_Offset + 5) = chS;
	ldi R24,83
	sts _line2+5,R24
	.dbline 3233
; 	   	  *(line2 + Audio_Offset + 6) = NO3;
	ldi R24,51
	sts _line2+6,R24
	.dbline 3234
;  	   	  *(line2 + Audio_Offset + 7) = NO4;
	ldi R24,52
	sts _line2+7,R24
	.dbline 3235
; 	   	  }
	xjmp L1266
L1265:
	.dbline 3236
; 	else if (HD_SD == HD){
	lds R2,_HD_SD
	tst R2
	brne L1282
X621:
	.dbline 3236
	.dbline 3237
; 	      *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 3238
; 		  *(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 3239
; 	   	  *(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 3240
;  	   	  if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1286
X622:
	.dbline 3241
; 	   	  	 *(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
L1286:
	.dbline 3242
; 		  if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1289
X623:
	.dbline 3243
; 	   	  	 *(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
L1289:
	.dbline 3244
; 		  if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1292
X624:
	.dbline 3245
; 	   	  	 *(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L1292:
	.dbline 3247
; 		  
; 		  *(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 3248
; 		  *(line2 + Audio_Offset + 5) = chH;
	ldi R24,72
	sts _line2+5,R24
	.dbline 3249
; 	   	  *(line2 + Audio_Offset + 6) = NO3;
	ldi R24,51
	sts _line2+6,R24
	.dbline 3250
;  	   	  *(line2 + Audio_Offset + 7) = NO4;
	ldi R24,52
	sts _line2+7,R24
	.dbline 3251
; 	   	  }
L1282:
L1266:
	.dbline 3252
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
	.dbline 3297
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
	.dbline 3321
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
	.dbline 3326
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
	breq X688
	xjmp L1300
X688:
X630:
L1303:
	.dbline 3326
	.dbline 3343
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
	.dbline 3344
; 			 *(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 3345
; 			 *(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 3346
;  			 if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1306
X631:
	.dbline 3347
; 	   		 	*(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
L1306:
	.dbline 3348
; 			 if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1309
X632:
	.dbline 3349
; 	   		 	*(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
L1309:
	.dbline 3350
; 			 if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1312
X633:
	.dbline 3351
; 	   		 	*(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L1312:
	.dbline 3353
; 	
; 			 *(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 3354
; 			 *(line2 + Audio_Offset + 5) = chA;
	ldi R24,65
	sts _line2+5,R24
	.dbline 3355
; 			 *(line2 + Audio_Offset + 6) = chN;
	ldi R24,78
	sts _line2+6,R24
	.dbline 3356
;  			 *(line2 + Audio_Offset + 7) = chL;
	ldi R24,76
	sts _line2+7,R24
	.dbline 3362
; 	
; 			 		  	  
; //			  if ((mode != MODE3) && (mode != MODE4))
; //			  	 input = preset_tally | SOURCE_CHANGE(analog_input_source); // the input source has changed use aes75 information
; 			  
; 			  temp = input;
	lds R20,_input
	.dbline 3363
; 			  temp &= ~0xA9;
	andi R20,86
	.dbline 3365
; 			  
; 			  if (temp == 0x02)
	cpi R20,2
	brne L1319
X634:
	.dbline 3366
; 			  	input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	xjmp L1301
L1319:
	.dbline 3367
; 			  else if (temp == 0x04)
	cpi R20,4
	brne L1321
X635:
	.dbline 3368
; 			   	input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	xjmp L1301
L1321:
	.dbline 3369
; 			  else if (temp == 0x10)
	cpi R20,16
	brne L1323
X636:
	.dbline 3370
; 			   	input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	xjmp L1301
L1323:
	.dbline 3371
; 			  else if (temp == 0x40)
	cpi R20,64
	breq X689
	xjmp L1301
X689:
X637:
	.dbline 3372
; 			   	input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 3373
; 			  }
	xjmp L1301
L1300:
	.dbline 3377
; 			  //break;
; 					  
; 		//case AES75:
; 		else if ((audio_source2 == SET1_AES75) || (audio_source2 == SET2_AES75) || (audio_source2 == SET3_AES75)){
	cpi R22,11
	breq L1330
X638:
	cpi R22,16
	breq L1330
X639:
	cpi R22,21
	breq X690
	xjmp L1327
X690:
X640:
L1330:
	.dbline 3377
	.dbline 3390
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
	.dbline 3391
; 			  *(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 3392
; 			  *(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 3393
;  			  if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1333
X641:
	.dbline 3394
; 	   		  	 *(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
L1333:
	.dbline 3395
; 			  if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1336
X642:
	.dbline 3396
; 	   		  	 *(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
L1336:
	.dbline 3397
; 			  if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1339
X643:
	.dbline 3398
; 	   		  	 *(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L1339:
	.dbline 3400
; 	
; 			  *(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 3401
; 			  *(line2 + Audio_Offset + 5) = NO7;
	ldi R24,55
	sts _line2+5,R24
	.dbline 3402
; 			  *(line2 + Audio_Offset + 6) = NO5;
	ldi R24,53
	sts _line2+6,R24
	.dbline 3403
;  			  *(line2 + Audio_Offset + 7) = OMEGA;
	ldi R24,18
	sts _line2+7,R24
	.dbline 3428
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
	.dbline 3429
; 			  temp &= ~0xA9;
	andi R20,86
	.dbline 3431
; 			  
; 			  if (temp == 0x02)
	cpi R20,2
	brne L1346
X644:
	.dbline 3432
; 			  	 input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	xjmp L1328
L1346:
	.dbline 3433
; 			  else if (temp == 0x04)
	cpi R20,4
	brne L1348
X645:
	.dbline 3434
; 			  	 input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	xjmp L1328
L1348:
	.dbline 3435
; 			  else if (temp == 0x10)
	cpi R20,16
	brne L1350
X646:
	.dbline 3436
; 			  	 input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	xjmp L1328
L1350:
	.dbline 3437
; 			  else if (temp == 0x40)
	cpi R20,64
	breq X691
	xjmp L1328
X691:
X647:
	.dbline 3438
; 			  	 input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 3441
; 			  
; 			  //break;
; 			  }
	xjmp L1328
L1327:
	.dbline 3444
; 			  
; 		//case AES110:
; 		else if ((audio_source2 == SET1_AES110) || (audio_source2 == SET2_AES110) || (audio_source2 == SET3_AES110)){
	cpi R22,12
	breq L1357
X648:
	cpi R22,17
	breq L1357
X649:
	cpi R22,22
	breq X692
	xjmp L1354
X692:
X650:
L1357:
	.dbline 3444
	.dbline 3457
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
	.dbline 3458
; 			  *(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 3459
; 			  *(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 3460
;  			  if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1360
X651:
	.dbline 3461
; 	   		  	 *(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
L1360:
	.dbline 3462
; 			  if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1363
X652:
	.dbline 3463
; 	   		  	 *(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
L1363:
	.dbline 3464
; 			  if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1366
X653:
	.dbline 3465
; 	   		  	 *(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L1366:
	.dbline 3467
; 	
; 			  *(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 3468
; 			  *(line2 + Audio_Offset + 5) = NO1;
	ldi R24,49
	sts _line2+5,R24
	.dbline 3469
; 			  *(line2 + Audio_Offset + 6) = NO1;
	sts _line2+6,R24
	.dbline 3470
;  			  *(line2 + Audio_Offset + 7) = NO0;
	ldi R24,48
	sts _line2+7,R24
	.dbline 3488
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
	.dbline 3489
; 			  temp &= ~0xA9;
	andi R20,86
	.dbline 3491
; 			  
; 			  if (temp == 0x02)
	cpi R20,2
	brne L1373
X654:
	.dbline 3492
; 			  	 input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	xjmp L1355
L1373:
	.dbline 3493
; 			  else if (temp == 0x04)
	cpi R20,4
	brne L1375
X655:
	.dbline 3494
; 			  	 input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	xjmp L1355
L1375:
	.dbline 3495
; 			  else if (temp == 0x10)
	cpi R20,16
	brne L1377
X656:
	.dbline 3496
; 			  	 input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	xjmp L1355
L1377:
	.dbline 3497
; 			  else if (temp == 0x40)
	cpi R20,64
	breq X693
	xjmp L1355
X693:
X657:
	.dbline 3498
; 			  	 input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 3501
; 			  
; 			  //break;
; 			  }
	xjmp L1355
L1354:
	.dbline 3504
; 		
; 		//case SDI12:
; 		else if ((audio_source2 == SET1_SDI12) || (audio_source2 == SET2_SDI12) || (audio_source2 == SET3_SDI12)){
	cpi R22,13
	breq L1384
X658:
	cpi R22,18
	breq L1384
X659:
	cpi R22,23
	breq X694
	xjmp L1381
X694:
X660:
L1384:
	.dbline 3504
	.dbline 3505
; 			  if (HD_SD == SD){
	lds R24,_HD_SD
	cpi R24,1
	brne L1385
X661:
	.dbline 3505
	.dbline 3506
; 			  	 *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 3507
; 			  	 *(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 3508
; 			  	 *(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 3509
; 			  	 if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1389
X662:
	.dbline 3510
; 				 	*(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
	xjmp L1390
L1389:
	.dbline 3511
; 			  	 else if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1392
X663:
	.dbline 3512
; 				 	*(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
	xjmp L1393
L1392:
	.dbline 3513
; 			  	 else if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1395
X664:
	.dbline 3514
; 				 	*(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L1395:
L1393:
L1390:
	.dbline 3515
; 				 *(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 3516
; 			  	 *(line2 + Audio_Offset + 5) = chS;
	ldi R24,83
	sts _line2+5,R24
	.dbline 3517
; 			  	 *(line2 + Audio_Offset + 6) = NO1;
	ldi R24,49
	sts _line2+6,R24
	.dbline 3518
; 			  	 *(line2 + Audio_Offset + 7) = NO2;
	ldi R24,50
	sts _line2+7,R24
	.dbline 3519
; 			  	 }
	xjmp L1386
L1385:
	.dbline 3520
; 			  else if (HD_SD == HD){
	lds R2,_HD_SD
	tst R2
	brne L1402
X665:
	.dbline 3520
	.dbline 3521
; 			     *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 3522
; 			  	 *(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 3523
; 			  	 *(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 3524
; 			  	 if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1406
X666:
	.dbline 3525
; 				 	*(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
	xjmp L1407
L1406:
	.dbline 3526
; 			  	 else if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1409
X667:
	.dbline 3527
; 				 	*(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
	xjmp L1410
L1409:
	.dbline 3528
; 			  	 else if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1412
X668:
	.dbline 3529
; 				 	*(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L1412:
L1410:
L1407:
	.dbline 3531
; 			  	 
; 				 *(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 3532
; 			  	 *(line2 + Audio_Offset + 5) = chH;
	ldi R24,72
	sts _line2+5,R24
	.dbline 3533
; 			  	 *(line2 + Audio_Offset + 6) = NO1;
	ldi R24,49
	sts _line2+6,R24
	.dbline 3534
; 			  	 *(line2 + Audio_Offset + 7) = NO2;
	ldi R24,50
	sts _line2+7,R24
	.dbline 3535
; 				 }
L1402:
L1386:
	.dbline 3543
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
	.dbline 3550
; 				 //if (input_number == NO3)
; 				 //	s_input_number = NO1;
; 				 //if (input_number == NO4)
; 				 //	s_input_number = NO2;
; 				//}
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
	brne L1419
X669:
	.dbline 3554
; 			   	input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	xjmp L1382
L1419:
	.dbline 3555
; 			  else if (temp == 0x04)
	cpi R20,4
	brne L1421
X670:
	.dbline 3556
; 			   	input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	xjmp L1382
L1421:
	.dbline 3557
; 			  else if (temp == 0x10)
	cpi R20,16
	brne L1423
X671:
	.dbline 3558
; 			    input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	xjmp L1382
L1423:
	.dbline 3559
; 			  else if (temp == 0x40)
	cpi R20,64
	breq X695
	xjmp L1382
X695:
X672:
	.dbline 3560
; 			    input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 3563
; 			      
; 			  //break;
; 			  }
	xjmp L1382
L1381:
	.dbline 3566
; 			  
; 		//default:	//SDI34
; 		else if ((audio_source2 == SET1_SDI34) || (audio_source2 == SET2_SDI34) || (audio_source2 == SET3_SDI34)){
	cpi R22,14
	breq L1430
X673:
	cpi R22,19
	breq L1430
X674:
	cpi R22,24
	breq X696
	xjmp L1427
X696:
X675:
L1430:
	.dbline 3566
	.dbline 3567
; 			  if (HD_SD == SD){
	lds R24,_HD_SD
	cpi R24,1
	brne L1431
X676:
	.dbline 3567
	.dbline 3568
; 			  	 *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 3569
; 			  	 *(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 3570
; 			  	 *(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 3571
; 			  	 if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1435
X677:
	.dbline 3572
; 				 	*(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
	xjmp L1436
L1435:
	.dbline 3573
; 			  	 else if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1438
X678:
	.dbline 3574
; 				 	*(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
	xjmp L1439
L1438:
	.dbline 3575
; 			  	 else if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1441
X679:
	.dbline 3576
; 				 	*(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L1441:
L1439:
L1436:
	.dbline 3578
; 			  	 
; 			  	 *(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 3579
; 				 *(line2 + Audio_Offset + 5) = chS;
	ldi R24,83
	sts _line2+5,R24
	.dbline 3580
; 			  	 *(line2 + Audio_Offset + 6) = NO3;
	ldi R24,51
	sts _line2+6,R24
	.dbline 3581
; 			  	 *(line2 + Audio_Offset + 7) = NO4;
	ldi R24,52
	sts _line2+7,R24
	.dbline 3582
; 				 }
	xjmp L1432
L1431:
	.dbline 3583
; 			  else if (HD_SD == HD){
	lds R2,_HD_SD
	tst R2
	brne L1448
X680:
	.dbline 3583
	.dbline 3584
; 			  	 *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 3585
; 			  	 *(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 3586
; 			  	 *(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 3587
; 			  	 if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1452
X681:
	.dbline 3588
; 				 	*(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
	xjmp L1453
L1452:
	.dbline 3589
; 			  	 else if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1455
X682:
	.dbline 3590
; 				 	*(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
	xjmp L1456
L1455:
	.dbline 3591
; 			  	 else if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1458
X683:
	.dbline 3592
; 				 	*(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L1458:
L1456:
L1453:
	.dbline 3594
; 			  	 
; 			  	 *(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 3595
; 				 *(line2 + Audio_Offset + 5) = chH;
	ldi R24,72
	sts _line2+5,R24
	.dbline 3596
; 			  	 *(line2 + Audio_Offset + 6) = NO3;
	ldi R24,51
	sts _line2+6,R24
	.dbline 3597
; 			  	 *(line2 + Audio_Offset + 7) = NO4;
	ldi R24,52
	sts _line2+7,R24
	.dbline 3598
; 				 }
L1448:
L1432:
	.dbline 3606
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
	.dbline 3613
; 			//	 if (input_number == NO3)
; 			//	 	s_input_number = NO1;
; 			//	 if (input_number == NO4)
; 			//	 	s_input_number = NO2;
; 			//	}
; 				
; 			  temp = input;
	lds R20,_input
	.dbline 3614
; 			  temp &= ~0xA9;
	andi R20,86
	.dbline 3616
; 			  
; 			  if (temp == 0x02)
	cpi R20,2
	brne L1465
X684:
	.dbline 3617
; 			  	input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	xjmp L1466
L1465:
	.dbline 3618
; 			  else if (temp == 0x04)
	cpi R20,4
	brne L1467
X685:
	.dbline 3619
; 			   	input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	xjmp L1468
L1467:
	.dbline 3620
; 			  else if (temp == 0x10)
	cpi R20,16
	brne L1469
X686:
	.dbline 3621
; 			   	input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	xjmp L1470
L1469:
	.dbline 3622
; 			  else if (temp == 0x40)
	cpi R20,64
	brne L1471
X687:
	.dbline 3623
; 			   	input_number = NO4;
	ldi R24,52
	sts _input_number,R24
L1471:
L1470:
L1468:
L1466:
	.dbline 3625
; 			     
; 			  }
L1427:
L1382:
L1355:
L1328:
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
	.dbline 3630
; 		//}
; }
; /**************************************************************/
; unsigned char SAVE_MODE5_SOURCE(unsigned char data)
; {
	.dbline 3633
;  unsigned char input_source;
;  
;  if ((data & 0x40) != 0)
	sbrs R16,6
	rjmp L1474
X697:
	.dbline 3634
; 	input_source = 4;	 // turn on input 4
	ldi R20,4
	xjmp L1475
L1474:
	.dbline 3635
;  else if ((data & 0x10) != 0)
	sbrs R16,4
	rjmp L1476
X698:
	.dbline 3636
; 	input_source = 3;	 // turn on input 3
	ldi R20,3
	xjmp L1477
L1476:
	.dbline 3637
;  else if ((data & 0x04) != 0)
	sbrs R16,2
	rjmp L1478
X699:
	.dbline 3638
; 	input_source = 2;	 // turn on input 2
	ldi R20,2
	xjmp L1479
L1478:
	.dbline 3639
;  else if ((data & 0x02) != 0)
	sbrs R16,1
	rjmp L1480
X700:
	.dbline 3640
; 	input_source = 1;	 // turn on input 1
	ldi R20,1
L1480:
L1479:
L1477:
L1475:
	.dbline 3642
; 	
; return input_source;
	mov R16,R20
	.dbline -2
L1473:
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
	.dbline 3646
; }
; /**************************************************************/
; unsigned char MODE5_SOURCE_CHANGE(unsigned char input_source)
; {
	.dbline 3649
;  unsigned char data;
;  
;  	switch(input_source){
	mov R20,R16
	clr R21
	cpi R20,1
	ldi R30,0
	cpc R21,R30
	breq L1486
X701:
	cpi R20,2
	ldi R30,0
	cpc R21,R30
	breq L1487
X702:
	cpi R20,3
	ldi R30,0
	cpc R21,R30
	breq L1488
X703:
	xjmp L1483
L1486:
	.dbline 3651
; 		case 1:
; 			 data = 0x02;
	ldi R20,2
	.dbline 3652
; 			 break;
	xjmp L1484
L1487:
	.dbline 3654
; 		case 2:
; 			 data = 0x04;
	ldi R20,4
	.dbline 3655
; 			 break;
	xjmp L1484
L1488:
	.dbline 3657
; 		case 3:
; 			 data = 0x10;
	ldi R20,16
	.dbline 3658
; 			 break;
	xjmp L1484
L1483:
	.dbline 3660
; 		default:
; 			 data = 0x40;
	ldi R20,64
	.dbline 3661
; 			 }
L1484:
	.dbline 3662
;  return data;
	mov R16,R20
	.dbline -2
L1482:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r data 20 c
	.dbsym r input_source 16 c
	.dbend
; }
