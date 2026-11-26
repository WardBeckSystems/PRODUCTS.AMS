	.module AMS82.c
	.area text(rom, con, rel)
	.dbfile H:\AMS8\AMS82\Software\Atmel\Ams8e-5\c106can\AMS82.c
	.dbfunc e port_init _port_init fV
	.even
_port_init::
	.dbline -1
	.dbline 194
; //#include <iom128v.h>	//The ATMEGA128 header file supplied by ICC AVR
; #include <ioCAN128v.h>
; #include <macros.h>		//The Asm-to-C header file for common functions such as NOP, WDR etc.
; #include <eeprom.h>		//The EEPROM read and write functions
; #include "AMS82.h"
; 
; 
; #define N 	 				 9	   
; #define PUSHBUTTON_MASK 	 0xFF
; #define PRESET_MASK			 0xA9
; //#define UART_RECEIVE_BUFFER	 128
; #define UART_RECEIVE_BUFFER	 64
; #define UART_RECEIVE_BUFFER_SIZE	 UART_RECEIVE_BUFFER+1
; #define UART_TRANSMIT_BUFFER 32
; #define RX_BUFFER			 19
; #define RX_BUFFER_SIZE		 RX_BUFFER+1
; #define MODE1				 1
; #define MODE2				 2
; #define MODE3				 3
; #define MODE4				 4
; #define MODE5				 5
; #define MODE6				 6
; #define MODE_MAX			 MODE6
; 
; #define REVISION1			 chC
; #define REVISION2			 NO1
; #define REVISION3			 NO0
; #define REVISION4			 NO4
; 
; /* offsets used for displays */
; 
; #define Volume_Offset 		 2
; #define Volume_Number_Offset 3
; #define Dim_Offset 		 	 3
; #define Dim_Number_Offset 	 4
; #define Cal_Offset			 5
; #define Cal_Number_Offset	 6
; #define Dialnorm_Offset		 4
; #define Audio_Offset 		 0
; #define Com_Offset			 0
; #define Type_Offset		 	 0
; #define Video_Offset	 	 0
; #define Error_Offset	 	 0
; #define NoLock_Offset	 	 0
; #define Preset_Offset		 7
; #define Gain_Offset			 2
; #define Speaker_Offset		 5
; #define Mode_Offset			 6
; #define Output_Offset		 5
; #define dB_Offset			 6
; #define Off_Offset			 2
; #define VoiceOver_Offset	 7
; #define PresetLR_Offset		 0
; #define Monitor_Offset		 4
; #define Assign_Offset		 1
; 
; /* parameters for encoders and backlight and uart */
; 
; #define Volume_Max		   	     76
; #define Volume_Min 		   		 0
; #define VOLUME_START_UP			 30
; #define VOL_HUND_START			 0
; #define VOL_TENS_START			 3
; #define VOL_ONES_START			 0
; 
; #define DIM_MAX		   	     	 51
; #define DIM_MIN 		   		 21
; #define DIM_START_UP			 41
; #define DIM_HUND_START			 0
; #define DIM_TENS_START			 4
; #define DIM_ONES_START			 1
; 
; #define CAL_MAX		   	     	 51
; #define CAL_MIN 		   		 39
; #define CAL_START_UP			 41
; #define CAL_HUND_START			 0
; #define CAL_TENS_START			 4
; #define CAL_ONES_START			 1
; 
; #define AUDIO_SOURCE_MAX   		AES110
; #define AUDIO_SOURCE_MIN   		AES75
; #define REFERENCE_Max      		AES110
; #define REFERENCE_Min      		INTERNAL
; #define backlight_on	   		5
; #define backlight_off	   		5
; #define PRESET_DEBOUNCE   	  	9000
; #define PUSHBUTTON_DEBOUNCE     255
; 
; #define Communication_Counter   6000
; #define Communication_Counter1  16000
; 
; //#define Transmit_Counter	  	200
; //#define Transmit_Counter	  	100
; #define Transmit_Counter	  	25
; 
; #define Audio_Level_Offset 	 	0
; #define Audio_Level_Step   	 	2.55
; #define UP				   	    1
; #define DOWN			   	    2
; #define NO_ACTIVITY_THRESHOLD   10000
; //#define NO_ACTIVITY_THRESHOLD   5000
; #define CHANGE_COMMUNICATION_THRESHOLD   1000
; #define LARGE_INCREMENT			3
; #define CHANNELS				8
; #define GAIN_MAX_TRIM			76
; #define GAIN_MIN_TRIM			46
; #define GAIN_OFFSET				61
; #define KEY						0xAA
; #define KEY_ADDRESS				255
; #define KEY_ADDRESS_MODE		230
; #define KEY_ASSIGN_ADDRESS		200
; 
; #define SETUP_SEQUENCE_COUNTER	0x42
; 
; #define MODE_ADDRESS			KEY_ADDRESS_MODE-1
; #define OUTPUT_ADDRESS			KEY_ADDRESS_MODE-2
; #define DIM_ADDRESS				KEY_ADDRESS_MODE-3
; #define SPEAKER_ADDRESS			KEY_ADDRESS_MODE-4
; #define OUTPUT4_ADDRESS			KEY_ADDRESS_MODE-5
; #define REFERENCE_ADDRESS		KEY_ADDRESS_MODE-6
; #define CALIBRATION_ADDRESS		KEY_ADDRESS_MODE-7
; #define DIALNORM_ADDRESS		KEY_ADDRESS_MODE-8
; #define SOURCE_ADDRESS			KEY_ADDRESS_MODE-9
; #define ANALOG_ENABLED_ADDRESS	KEY_ADDRESS_MODE-10
; #define AES75_ENABLED_ADDRESS	KEY_ADDRESS_MODE-11
; #define AES110_ENABLED_ADDRESS	KEY_ADDRESS_MODE-12
; #define SDI12_ENABLED_ADDRESS	KEY_ADDRESS_MODE-13
; #define SDI34_ENABLED_ADDRESS	KEY_ADDRESS_MODE-14
; #define INPUTS_ENABLED_ADDRESS	KEY_ADDRESS_MODE-15
; #define VOLUME_SETUP_ADDRESS	KEY_ADDRESS_MODE-16
; 
; #define ASSIGN1_ADDRESS			KEY_ASSIGN_ADDRESS-1
; #define ASSIGN2_ADDRESS			KEY_ASSIGN_ADDRESS-2
; #define ASSIGN3_ADDRESS			KEY_ASSIGN_ADDRESS-3
; #define ASSIGN4_ADDRESS			KEY_ASSIGN_ADDRESS-4
; 
; #define MODE6_PRESET_MASK	 	    0x56
; #define IN4					0
; #define MON					1
; 
; extern unsigned char preset_index;
; extern unsigned char mix_channelsA_L[CHANNELS]; 
; extern unsigned char mix_channelsB_L[CHANNELS]; 
; extern unsigned char mix_channelsC_L[CHANNELS]; 
; extern unsigned char mix_channelsD_L[CHANNELS]; 
; extern unsigned char mix_channelsA_Ldata;
; extern unsigned char mix_channelsB_Ldata;
; extern unsigned char mix_channelsC_Ldata;
; extern unsigned char mix_channelsD_Ldata;
; 
; extern unsigned char mix_gainA[CHANNELS]; 
; extern unsigned char mix_gainB[CHANNELS]; 
; extern unsigned char mix_gainC[CHANNELS]; 
; extern unsigned char mix_gainD[CHANNELS]; 
; 
; extern unsigned char mix_gainA_R[CHANNELS]; 
; extern unsigned char mix_gainB_R[CHANNELS]; 
; extern unsigned char mix_gainC_R[CHANNELS]; 
; extern unsigned char mix_gainD_R[CHANNELS]; 
; 
; extern unsigned char mix_channelsA_R[CHANNELS]; 
; extern unsigned char mix_channelsB_R[CHANNELS]; 
; extern unsigned char mix_channelsC_R[CHANNELS]; 
; extern unsigned char mix_channelsD_R[CHANNELS]; 
; extern unsigned char mix_channelsA_Rdata;
; extern unsigned char mix_channelsB_Rdata;
; extern unsigned char mix_channelsC_Rdata;
; extern unsigned char mix_channelsD_Rdata;
; 
; extern unsigned char source_A, source_B, source_C, source_D;
; extern unsigned char mode, output, dim_level, speaker, reference, volume_setup_level, volume, ext_volume;
; extern unsigned char assignment1, assignment2, assignment3, assignment4;
; 
; void port_init(void);
; void uart0_init(void);
; void UART0_disable(void);
; void UART0_enable(void);
; void uart1_init(void);
; 
; void SAVE_MIX_IN_EEPROM(void);
; void RECALL_MIX_FROM_EEPROM(void);
; unsigned char RECALL(unsigned char offset);
; void SAVE(unsigned char *data1, unsigned char *data2, unsigned char *data3, unsigned char *data4, unsigned char data5);
; 
; void SAVE_MODE_IN_EEPROM(void);
; void RECALL_MODE_FROM_EEPROM(void);
; void SAVE_ASSIGN_IN_EEPROM(void);
; void RECALL_ASSIGN_FROM_EEPROM(void);
; 
; extern void SAVE_DATA(unsigned char address1, unsigned char data1);
; 
; /****************************************************************/
; void port_init(void)
; {
	.dbline 195
;  PORTA = 0x00;
	clr R2
	out 0x2,R2
	.dbline 196
;  DDRA  = 0xFF;
	ldi R24,255
	out 0x1,R24
	.dbline 198
;  
;  PORTB = 0xFF;
	out 0x5,R24
	.dbline 199
;  DDRB  = 0x00;
	out 0x4,R2
	.dbline 201
;  
;  PORTC = 0x00; //m103 output only
	out 0x8,R2
	.dbline 202
;  DDRC  = 0xFF;
	out 0x7,R24
	.dbline 204
;  
;  PORTD = 0x2F;
	ldi R24,47
	out 0xb,R24
	.dbline 205
;  DDRD  = 0xF0;
	ldi R24,240
	out 0xa,R24
	.dbline 207
;  
;  PORTE = 0x1F;
	ldi R24,31
	out 0xe,R24
	.dbline 208
;  DDRE  = 0xF0;
	ldi R24,240
	out 0xd,R24
	.dbline 210
;  
;  PORTF = 0xF3;
	ldi R24,243
	out 0x11,R24
	.dbline 211
;  DDRF  = 0x0C;
	ldi R24,12
	out 0x10,R24
	.dbline 213
;  
;  PORTG = 0x00;
	out 0x14,R2
	.dbline 214
;  DDRG  = 0x1F;
	ldi R24,31
	out 0x13,R24
	.dbline -2
L1:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e uart0_init _uart0_init fV
	.even
_uart0_init::
	.dbline -1
	.dbline 224
; }
; /***************************************************************/
; //UART0 initialisation
; // desired baud rate: 9600
; // actual: baud rate:9600 (0.0%)
; // char size: 8 bit
; // parity: Disabled
; 
; void uart0_init(void)
; {
	.dbline 225
;  UCSR0B = 0x00; //disable while setting baud rate
	clr R2
	sts 193,R2
	.dbline 226
;  UCSR0A = 0x00;
	sts 192,R2
	.dbline 227
;  UCSR0C = 0x06;
	ldi R24,6
	sts 194,R24
	.dbline 228
;  UBRR0L = 0x1F; //set baud rate lo
	ldi R24,31
	sts 196,R24
	.dbline 229
;  UBRR0H = 0x00; //set baud rate hi
	sts 197,R2
	.dbline 231
;  //UCSR0B = 0x18;
;  UCSR0B = 0x98;
	ldi R24,152
	sts 193,R24
	.dbline 233
; 
;  PORTF |= 0x08; //set U15 to be TX
	sbi 0x11,3
	.dbline 234
;  PORTF &= ~0x04; //set U16 to be RX
	cbi 0x11,2
	.dbline -2
L2:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e UART0_disable _UART0_disable fV
	.even
_UART0_disable::
	.dbline -1
	.dbline 239
;  
; }
; 
; void UART0_disable(void)
; {
	.dbline 240
;  UCSR0B &= ~0x80;
	lds R24,193
	andi R24,127
	sts 193,R24
	.dbline -2
L3:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e UART0_enable _UART0_enable fV
	.even
_UART0_enable::
	.dbline -1
	.dbline 244
; }
; 
; void UART0_enable(void)
; {
	.dbline 245
;  UCSR0B |= 0x80;
	lds R24,193
	ori R24,128
	sts 193,R24
	.dbline -2
L4:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e uart1_init _uart1_init fV
	.even
_uart1_init::
	.dbline -1
	.dbline 255
; }
; /**************************************************************/
; //UART1 initialisation
; // desired baud rate:9600
; // actual baud rate:9600 (0.0%)
; // char size: 8 bit
; // parity: Disabled
; 
; void uart1_init(void)
; {
	.dbline 256
;  UCSR1B = 0x00; //disable while setting baud rate
	clr R2
	sts 201,R2
	.dbline 257
;  UCSR1A = 0x00;
	sts 200,R2
	.dbline 258
;  UCSR1C = 0x06;
	ldi R24,6
	sts 202,R24
	.dbline 259
;  UBRR1L = 0x1F; //set baud rate lo
	ldi R24,31
	sts 204,R24
	.dbline 260
;  UBRR1H = 0x00; //set baud rate hi
	sts 205,R2
	.dbline 261
;  UCSR1B = 0x18;
	ldi R24,24
	sts 201,R24
	.dbline -2
L5:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e SAVE_MIX_IN_EEPROM _SAVE_MIX_IN_EEPROM fV
	.even
_SAVE_MIX_IN_EEPROM::
	st -y,R10
	st -y,R11
	sbiw R28,5
	.dbline -1
	.dbline 270
;  
;  //PORTF |= 0x20; //set U22 to be TX
;  //PORTF &= ~0x10; //set U23 to be RX
;  
; }
; /**** THIS IS THE END OF THE INITIALIZATION SUBROUTINES *********/
; /*************************************************************/
; void SAVE_MIX_IN_EEPROM(void)
; {
	.dbline 271
;  UART0_disable();
	xcall _UART0_disable
	.dbline 273
;  
;  if (preset_index == PRESETA){
	lds R2,_preset_index
	tst R2
	brne L7
X0:
	.dbline 273
	xjmp L10
L9:
	.dbline 276
;   	// Store key information, if startup does not read 0xAA at address 64 do not allow information to be read from EEPROM
;    	while (EEPROMwrite(KEY_ADDRESS, KEY))
; 		WDR();
	wdr
L10:
	.dbline 275
	ldi R18,170
	ldi R16,255
	ldi R17,0
	xcall _EEPROMwrite_extIO
	cpi R16,0
	cpc R16,R17
	brne L9
X1:
	.dbline 278
; 		
;  	WDR();
	wdr
	.dbline 279
; 	SAVE(mix_channelsA_L, mix_channelsA_R, mix_gainA, mix_gainA_R,source_A);
	lds R2,_source_A
	std y+4,R2
	ldi R24,<_mix_gainA_R
	ldi R25,>_mix_gainA_R
	std y+3,R25
	std y+2,R24
	ldi R24,<_mix_gainA
	ldi R25,>_mix_gainA
	std y+1,R25
	std y+0,R24
	ldi R18,<_mix_channelsA_R
	ldi R19,>_mix_channelsA_R
	ldi R16,<_mix_channelsA_L
	ldi R17,>_mix_channelsA_L
	xcall _SAVE
	.dbline 280
; 	}
	xjmp L8
L7:
	.dbline 281
;  else if (preset_index == PRESETB){
	lds R24,_preset_index
	cpi R24,1
	brne L12
X2:
	.dbline 281
	xjmp L15
L14:
	.dbline 284
;     // Store key information, if startup does not read 0xAA at address 64 do not allow information to be read from EEPROM
;   	while (EEPROMwrite(KEY_ADDRESS-1, KEY))
; 		WDR();
	wdr
L15:
	.dbline 283
	ldi R18,170
	ldi R16,254
	ldi R17,0
	xcall _EEPROMwrite_extIO
	cpi R16,0
	cpc R16,R17
	brne L14
X3:
	.dbline 286
; 		
; 	WDR();
	wdr
	.dbline 287
; 	SAVE(mix_channelsB_L, mix_channelsB_R, mix_gainB, mix_gainB_R, source_B);
	lds R2,_source_B
	std y+4,R2
	ldi R24,<_mix_gainB_R
	ldi R25,>_mix_gainB_R
	std y+3,R25
	std y+2,R24
	ldi R24,<_mix_gainB
	ldi R25,>_mix_gainB
	std y+1,R25
	std y+0,R24
	ldi R18,<_mix_channelsB_R
	ldi R19,>_mix_channelsB_R
	ldi R16,<_mix_channelsB_L
	ldi R17,>_mix_channelsB_L
	xcall _SAVE
	.dbline 288
; 	}
	xjmp L13
L12:
	.dbline 289
;  else if (preset_index == PRESETC){
	lds R24,_preset_index
	cpi R24,2
	brne L17
X4:
	.dbline 289
	xjmp L20
L19:
	.dbline 292
;     // Store key information, if startup does not read 0xAA at address 64 do not allow information to be read from EEPROM
;     while (EEPROMwrite(KEY_ADDRESS-2, KEY))
; 		WDR();
	wdr
L20:
	.dbline 291
	ldi R18,170
	ldi R16,253
	ldi R17,0
	xcall _EEPROMwrite_extIO
	movw R10,R16
	cpi R16,0
	cpc R16,R17
	brne L19
X5:
	.dbline 294
; 		
;  	WDR();
	wdr
	.dbline 295
; 	SAVE(mix_channelsC_L, mix_channelsC_R, mix_gainC, mix_gainC_R, source_C);
	lds R2,_source_C
	std y+4,R2
	ldi R24,<_mix_gainC_R
	ldi R25,>_mix_gainC_R
	std y+3,R25
	std y+2,R24
	ldi R24,<_mix_gainC
	ldi R25,>_mix_gainC
	std y+1,R25
	std y+0,R24
	ldi R18,<_mix_channelsC_R
	ldi R19,>_mix_channelsC_R
	ldi R16,<_mix_channelsC_L
	ldi R17,>_mix_channelsC_L
	xcall _SAVE
	.dbline 296
; 	}
	xjmp L18
L17:
	.dbline 297
;  else if (preset_index == PRESETD){
	lds R24,_preset_index
	cpi R24,3
	brne L22
X6:
	.dbline 297
	xjmp L25
L24:
	.dbline 300
;     // Store key information, if startup does not read 0xAA at address 64 do not allow information to be read from EEPROM
;     while (EEPROMwrite(KEY_ADDRESS-3, KEY))
; 		WDR();
	wdr
L25:
	.dbline 299
	ldi R18,170
	ldi R16,252
	ldi R17,0
	xcall _EEPROMwrite_extIO
	movw R10,R16
	cpi R16,0
	cpc R16,R17
	brne L24
X7:
	.dbline 302
; 		 
;  	WDR();
	wdr
	.dbline 303
; 	SAVE(mix_channelsD_L, mix_channelsD_R, mix_gainD, mix_gainD_R, source_D);
	lds R2,_source_D
	std y+4,R2
	ldi R24,<_mix_gainD_R
	ldi R25,>_mix_gainD_R
	std y+3,R25
	std y+2,R24
	ldi R24,<_mix_gainD
	ldi R25,>_mix_gainD
	std y+1,R25
	std y+0,R24
	ldi R18,<_mix_channelsD_R
	ldi R19,>_mix_channelsD_R
	ldi R16,<_mix_channelsD_L
	ldi R17,>_mix_channelsD_L
	xcall _SAVE
	.dbline 304
; 	}
L22:
L18:
L13:
L8:
	.dbline 306
; 	
;  UART0_enable();
	xcall _UART0_enable
	.dbline -2
L6:
	.dbline 0 ; func end
	adiw R28,5
	ld R11,y+
	ld R10,y+
	ret
	.dbend
	.dbfunc e SAVE _SAVE fV
;          index -> R20,R21
;          data5 -> y+14
;          data4 -> R22,R23
;          data3 -> R10,R11
;          data2 -> R12,R13
;          data1 -> R14,R15
	.even
_SAVE::
	xcall push_xgsetF0FC
	movw R12,R18
	movw R14,R16
	ldd R10,y+10
	ldd R11,y+11
	ldd R22,y+12
	ldd R23,y+13
	.dbline -1
	.dbline 311
;  
; }
; /*************************************************************/
; void SAVE(unsigned char *data1, unsigned char *data2, unsigned char *data3, unsigned char *data4, unsigned char data5)
; {
	.dbline 312
;  int index = 0;
	clr R20
	clr R21
	xjmp L29
L31:
	.dbline 317
;  
;  
;  while (index < 8){
;  	while (EEPROMwrite((preset_index*40)+index+1, *data1))
; 		WDR();
	wdr
L32:
	.dbline 316
	movw R30,R14
	ldd R18,z+0
	lds R2,_preset_index
	ldi R24,40
	mul R24,R2
	movw R16,R0
	add R16,R20
	adc R17,R21
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _EEPROMwrite_extIO
	cpi R16,0
	cpc R16,R17
	brne L31
X8:
	.dbline 320
; 		
; 	// clear watchdog timer, just in case
;  	WDR();
	wdr
	.dbline 322
;  
; 	index++;
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 323
; 	data1++;
	movw R24,R14
	adiw R24,1
	movw R14,R24
	.dbline 324
; 	}
L29:
	.dbline 315
	cpi R20,8
	ldi R30,0
	cpc R21,R30
	brlt L32
X9:
	xjmp L35
L37:
	.dbline 328
;  
;  while (index < 16){
;  	while (EEPROMwrite((preset_index*40)+index+1, *data2))
; 		WDR();
	wdr
L38:
	.dbline 327
	movw R30,R12
	ldd R18,z+0
	lds R2,_preset_index
	ldi R24,40
	mul R24,R2
	movw R16,R0
	add R16,R20
	adc R17,R21
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _EEPROMwrite_extIO
	cpi R16,0
	cpc R16,R17
	brne L37
X10:
	.dbline 331
; 	 
; 	// clear watchdog timer, just in case
; 	WDR();
	wdr
	.dbline 333
; 	
; 	index++;
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 334
; 	data2++;
	movw R24,R12
	adiw R24,1
	movw R12,R24
	.dbline 335
; 	}
L35:
	.dbline 326
	cpi R20,16
	ldi R30,0
	cpc R21,R30
	brlt L38
X11:
	xjmp L41
L43:
	.dbline 339
;  
;  while (index < 24){
;  	while (EEPROMwrite((preset_index*40)+index+1, *data3))
; 		WDR();
	wdr
L44:
	.dbline 338
	movw R30,R10
	ldd R18,z+0
	lds R2,_preset_index
	ldi R24,40
	mul R24,R2
	movw R16,R0
	add R16,R20
	adc R17,R21
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _EEPROMwrite_extIO
	movw R12,R16
	cpi R16,0
	cpc R16,R17
	brne L43
X12:
	.dbline 342
; 	 
; 	// clear watchdog timer, just in case
; 	WDR();
	wdr
	.dbline 344
; 	
; 	index++;
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 345
; 	data3++;
	movw R24,R10
	adiw R24,1
	movw R10,R24
	.dbline 346
; 	}
L41:
	.dbline 337
	cpi R20,24
	ldi R30,0
	cpc R21,R30
	brlt L44
X13:
	xjmp L47
L49:
	.dbline 350
;  
;  while (index < 32){
;  	while (EEPROMwrite((preset_index*40)+index+1, *data4))
; 		WDR();
	wdr
L50:
	.dbline 349
	movw R30,R22
	ldd R18,z+0
	lds R2,_preset_index
	ldi R24,40
	mul R24,R2
	movw R16,R0
	add R16,R20
	adc R17,R21
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _EEPROMwrite_extIO
	movw R10,R16
	cpi R16,0
	cpc R16,R17
	brne L49
X14:
	.dbline 353
; 	 
; 	// clear watchdog timer, just in case
; 	WDR();
	wdr
	.dbline 355
; 	
; 	index++;
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 356
; 	data4++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 357
; 	}
L47:
	.dbline 348
	cpi R20,32
	ldi R30,0
	cpc R21,R30
	brlt L50
X15:
	xjmp L53
L52:
	.dbline 360
;  
;  while (EEPROMwrite((preset_index*40)+index+1, data5))
;  	   WDR();
	wdr
L53:
	.dbline 359
	ldd R18,y+14
	lds R2,_preset_index
	ldi R24,40
	mul R24,R2
	movw R16,R0
	add R16,R20
	adc R17,R21
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _EEPROMwrite_extIO
	movw R10,R16
	cpi R16,0
	cpc R16,R17
	brne L52
X16:
	.dbline -2
L27:
	.dbline 0 ; func end
	xjmp pop_xgsetF0FC
	.dbsym r index 20 I
	.dbsym l data5 14 c
	.dbsym r data4 22 pc
	.dbsym r data3 10 pc
	.dbsym r data2 12 pc
	.dbsym r data1 14 pc
	.dbend
	.dbfunc e RECALL_MIX_FROM_EEPROM _RECALL_MIX_FROM_EEPROM fV
;           data -> R10
;          index -> R20
;    array_index -> R22
	.even
_RECALL_MIX_FROM_EEPROM::
	xcall push_xgsetF03C
	.dbline -1
	.dbline 365
; 	   
; }
; /*************************************************************/
; void RECALL_MIX_FROM_EEPROM(void)
; {
	.dbline 366
;  unsigned char data, index=1, array_index=0;
	ldi R20,1
	.dbline 366
	clr R22
	.dbline 368
;  
;  data = EEPROMread(KEY_ADDRESS);		// check if valid data has been stored in EEPROM
	ldi R16,255
	ldi R17,0
	xcall _EEPROMread_extIO
	mov R10,R16
	.dbline 370
;  
;  if (data == KEY){
	cpi R16,170
	breq X41
	xjmp L56
X41:
X17:
	.dbline 370
	.dbline 371
;     index = 1;
	xjmp L59
L58:
	.dbline 372
; 	while (array_index < 8){
	.dbline 373
; 	  mix_channelsA_L[array_index] = EEPROMread(index);
	mov R16,R20
	clr R17
	xcall _EEPROMread_extIO
	ldi R24,<_mix_channelsA_L
	ldi R25,>_mix_channelsA_L
	mov R30,R22
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R16
	.dbline 374
; 	  index++;
	inc R20
	.dbline 375
; 	  array_index++;
	inc R22
	.dbline 376
; 	  }
L59:
	.dbline 372
	cpi R22,8
	brlo L58
X18:
	.dbline 378
;  
;  	  array_index = 0;
	clr R22
	.dbline 380
;  	  // clear watchdog timer, just in case
;  	  WDR();
	wdr
	xjmp L62
L61:
	.dbline 382
; 	
; 	while (array_index < 8){
	.dbline 383
; 	  mix_channelsA_R[array_index] = EEPROMread(index);
	mov R16,R20
	clr R17
	xcall _EEPROMread_extIO
	mov R12,R16
	ldi R24,<_mix_channelsA_R
	ldi R25,>_mix_channelsA_R
	mov R30,R22
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R12
	.dbline 384
; 	  index++;
	inc R20
	.dbline 385
; 	  array_index++;
	inc R22
	.dbline 386
; 	  }
L62:
	.dbline 382
	cpi R22,8
	brlo L61
X19:
	.dbline 388
;  
;  	  array_index = 0;
	clr R22
	.dbline 390
;  	  // clear watchdog timer, just in case
;  	  WDR();
	wdr
	xjmp L65
L64:
	.dbline 392
; 	  
; 	while (array_index < 8){
	.dbline 393
; 	  mix_gainA[array_index] = EEPROMread(index);
	mov R16,R20
	clr R17
	xcall _EEPROMread_extIO
	mov R12,R16
	ldi R24,<_mix_gainA
	ldi R25,>_mix_gainA
	mov R30,R22
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R12
	.dbline 394
; 	  index++;
	inc R20
	.dbline 395
; 	  array_index++;
	inc R22
	.dbline 396
; 	  }
L65:
	.dbline 392
	cpi R22,8
	brlo L64
X20:
	.dbline 398
; 	 
; 	  array_index = 0;
	clr R22
	.dbline 400
;  	  // clear watchdog timer, just in case
;  	  WDR();
	wdr
	xjmp L68
L67:
	.dbline 402
; 	  
; 	while (array_index < 8){
	.dbline 403
; 	  mix_gainA_R[array_index] = EEPROMread(index);
	mov R16,R20
	clr R17
	xcall _EEPROMread_extIO
	mov R12,R16
	ldi R24,<_mix_gainA_R
	ldi R25,>_mix_gainA_R
	mov R30,R22
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R12
	.dbline 404
; 	  index++;
	inc R20
	.dbline 405
; 	  array_index++;
	inc R22
	.dbline 406
; 	  }
L68:
	.dbline 402
	cpi R22,8
	brlo L67
X21:
	.dbline 408
; 	
; 	source_A = EEPROMread(index);
	mov R16,R20
	clr R17
	xcall _EEPROMread_extIO
	mov R12,R16
	sts _source_A,R12
	.dbline 409
; 	if (source_A == 255)
	cpi R16,255
	brne L70
X22:
	.dbline 410
; 	   source_A = AES110;
	ldi R24,2
	sts _source_A,R24
L70:
	.dbline 412
;  
;  }
L56:
	.dbline 414
;  
;  data = EEPROMread(KEY_ADDRESS-1);		// check if valid data has been stored in EEPROM
	ldi R16,254
	ldi R17,0
	xcall _EEPROMread_extIO
	mov R12,R16
	mov R10,R12
	.dbline 415
;  array_index=0
	clr R22
	wdr
	.dbline 418
;  // clear watchdog timer, just in case
;  WDR();
;  if (data == KEY){
	cpi R16,170
	breq X42
	xjmp L72
X42:
X23:
	.dbline 418
	.dbline 419
; 	index = 41;
	ldi R20,41
	xjmp L75
L74:
	.dbline 420
; 	while (array_index < 8){
	.dbline 421
; 	  mix_channelsB_L[array_index] = EEPROMread(index);
	mov R16,R20
	clr R17
	xcall _EEPROMread_extIO
	mov R12,R16
	ldi R24,<_mix_channelsB_L
	ldi R25,>_mix_channelsB_L
	mov R30,R22
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R12
	.dbline 422
; 	  index++;
	inc R20
	.dbline 423
; 	  array_index++;
	inc R22
	.dbline 424
; 	  }
L75:
	.dbline 420
	cpi R22,8
	brlo L74
X24:
	.dbline 426
;  
;  	  array_index=0;
	clr R22
	.dbline 428
;  	  // clear watchdog timer, just in case
;  	  WDR();
	wdr
	xjmp L78
L77:
	.dbline 430
;  
;     while (array_index < 8){
	.dbline 431
; 	  mix_channelsB_R[array_index] = EEPROMread(index);
	mov R16,R20
	clr R17
	xcall _EEPROMread_extIO
	mov R12,R16
	ldi R24,<_mix_channelsB_R
	ldi R25,>_mix_channelsB_R
	mov R30,R22
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R12
	.dbline 432
; 	  index++;
	inc R20
	.dbline 433
; 	  array_index++;
	inc R22
	.dbline 434
; 	  }
L78:
	.dbline 430
	cpi R22,8
	brlo L77
X25:
	.dbline 436
;  
;  	  array_index=0;
	clr R22
	.dbline 438
;  	  // clear watchdog timer, just in case
;  	  WDR();
	wdr
	xjmp L81
L80:
	.dbline 440
; 	  
; 	while (array_index < 8){
	.dbline 441
; 	  mix_gainB[array_index] = EEPROMread(index);
	mov R16,R20
	clr R17
	xcall _EEPROMread_extIO
	mov R12,R16
	ldi R24,<_mix_gainB
	ldi R25,>_mix_gainB
	mov R30,R22
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R12
	.dbline 442
; 	  index++;
	inc R20
	.dbline 443
; 	  array_index++;
	inc R22
	.dbline 444
; 	  }
L81:
	.dbline 440
	cpi R22,8
	brlo L80
X26:
	.dbline 446
; 	  
; 	  array_index=0;
	clr R22
	.dbline 448
;  	  // clear watchdog timer, just in case
;  	  WDR();
	wdr
	xjmp L84
L83:
	.dbline 450
; 	  
; 	while (array_index < 8){
	.dbline 451
; 	  mix_gainB_R[array_index] = EEPROMread(index);
	mov R16,R20
	clr R17
	xcall _EEPROMread_extIO
	mov R12,R16
	ldi R24,<_mix_gainB_R
	ldi R25,>_mix_gainB_R
	mov R30,R22
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R12
	.dbline 452
; 	  index++;
	inc R20
	.dbline 453
; 	  array_index++;
	inc R22
	.dbline 454
; 	  }
L84:
	.dbline 450
	cpi R22,8
	brlo L83
X27:
	.dbline 456
; 	
; 	source_B = EEPROMread(index);
	mov R16,R20
	clr R17
	xcall _EEPROMread_extIO
	mov R12,R16
	sts _source_B,R12
	.dbline 457
; 	if (source_B == 255)
	cpi R16,255
	brne L86
X28:
	.dbline 458
; 	   source_B = AES110;
	ldi R24,2
	sts _source_B,R24
L86:
	.dbline 460
;  
;   }
L72:
	.dbline 462
;   
;   data = EEPROMread(KEY_ADDRESS-2);		// check if valid data has been stored in EEPROM
	ldi R16,253
	ldi R17,0
	xcall _EEPROMread_extIO
	mov R12,R16
	mov R10,R12
	.dbline 463
;   array_index=0;
	clr R22
	.dbline 465
;   // clear watchdog timer, just in case
;   WDR();
	wdr
	.dbline 466
;   if (data == KEY){
	cpi R16,170
	breq X43
	xjmp L88
X43:
X29:
	.dbline 466
	.dbline 467
; 	index = 81;
	ldi R20,81
	xjmp L91
L90:
	.dbline 468
; 	while (array_index < 8){
	.dbline 469
; 	  mix_channelsC_L[array_index] = EEPROMread(index);
	mov R16,R20
	clr R17
	xcall _EEPROMread_extIO
	mov R12,R16
	ldi R24,<_mix_channelsC_L
	ldi R25,>_mix_channelsC_L
	mov R30,R22
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R12
	.dbline 470
; 	  index++;
	inc R20
	.dbline 471
; 	  array_index++;
	inc R22
	.dbline 472
; 	  }
L91:
	.dbline 468
	cpi R22,8
	brlo L90
X30:
	.dbline 474
; 	
; 	  array_index=0;
	clr R22
	.dbline 476
; 	  // clear watchdog timer, just in case
; 	  WDR();
	wdr
	xjmp L94
L93:
	.dbline 478
; 	
; 	while (array_index < 8){
	.dbline 479
; 	  mix_channelsC_R[array_index] = EEPROMread(index);
	mov R16,R20
	clr R17
	xcall _EEPROMread_extIO
	mov R12,R16
	ldi R24,<_mix_channelsC_R
	ldi R25,>_mix_channelsC_R
	mov R30,R22
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R12
	.dbline 480
; 	  index++;
	inc R20
	.dbline 481
; 	  array_index++;
	inc R22
	.dbline 482
; 	  }
L94:
	.dbline 478
	cpi R22,8
	brlo L93
X31:
	.dbline 484
; 	
; 	  array_index=0;
	clr R22
	.dbline 486
; 	  // clear watchdog timer, just in case
; 	  WDR();
	wdr
	xjmp L97
L96:
	.dbline 488
; 	
; 	while (array_index < 8){
	.dbline 489
; 	  mix_gainC[array_index] = EEPROMread(index);
	mov R16,R20
	clr R17
	xcall _EEPROMread_extIO
	mov R12,R16
	ldi R24,<_mix_gainC
	ldi R25,>_mix_gainC
	mov R30,R22
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R12
	.dbline 490
; 	  index++;
	inc R20
	.dbline 491
; 	  array_index++;
	inc R22
	.dbline 492
; 	  }
L97:
	.dbline 488
	cpi R22,8
	brlo L96
X32:
	.dbline 494
; 	  
; 	  array_index=0;
	clr R22
	.dbline 496
; 	  // clear watchdog timer, just in case
; 	  WDR();
	wdr
	xjmp L100
L99:
	.dbline 498
; 	
; 	while (array_index < 8){
	.dbline 499
; 	  mix_gainC_R[array_index] = EEPROMread(index);
	mov R16,R20
	clr R17
	xcall _EEPROMread_extIO
	mov R12,R16
	ldi R24,<_mix_gainC_R
	ldi R25,>_mix_gainC_R
	mov R30,R22
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R12
	.dbline 500
; 	  index++;
	inc R20
	.dbline 501
; 	  array_index++;
	inc R22
	.dbline 502
; 	  }
L100:
	.dbline 498
	cpi R22,8
	brlo L99
X33:
	.dbline 504
; 	
; 	source_C = EEPROMread(index);
	mov R16,R20
	clr R17
	xcall _EEPROMread_extIO
	mov R12,R16
	sts _source_C,R12
	.dbline 505
;     if (source_C == 255)
	cpi R16,255
	brne L102
X34:
	.dbline 506
; 	   source_C = AES110;
	ldi R24,2
	sts _source_C,R24
L102:
	.dbline 508
;  
;    }
L88:
	.dbline 510
;    
;    data = EEPROMread(KEY_ADDRESS-3);		// check if valid data has been stored in EEPROM
	ldi R16,252
	ldi R17,0
	xcall _EEPROMread_extIO
	mov R12,R16
	mov R10,R12
	.dbline 511
;    array_index=0;
	clr R22
	.dbline 513
;    // clear watchdog timer, just in case
;    WDR();
	wdr
	.dbline 514
;    if (data == KEY){
	cpi R16,170
	breq X44
	xjmp L104
X44:
X35:
	.dbline 514
	.dbline 515
;    	 index = 121;
	ldi R20,121
	xjmp L107
L106:
	.dbline 516
; 	 while (array_index < 8){
	.dbline 517
; 	  mix_channelsD_L[array_index] = EEPROMread(index);
	mov R16,R20
	clr R17
	xcall _EEPROMread_extIO
	mov R10,R16
	ldi R24,<_mix_channelsD_L
	ldi R25,>_mix_channelsD_L
	mov R30,R22
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R10
	.dbline 518
; 	  index++;
	inc R20
	.dbline 519
; 	  array_index++;
	inc R22
	.dbline 520
; 	  }
L107:
	.dbline 516
	cpi R22,8
	brlo L106
X36:
	.dbline 522
; 	
; 	  array_index=0;
	clr R22
	.dbline 524
; 	  // clear watchdog timer, just in case
; 	  WDR();
	wdr
	xjmp L110
L109:
	.dbline 526
; 	
; 	while (array_index < 8){
	.dbline 527
; 	  mix_channelsD_R[array_index] = EEPROMread(index);
	mov R16,R20
	clr R17
	xcall _EEPROMread_extIO
	mov R10,R16
	ldi R24,<_mix_channelsD_R
	ldi R25,>_mix_channelsD_R
	mov R30,R22
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R10
	.dbline 528
; 	  index++;
	inc R20
	.dbline 529
; 	  array_index++;
	inc R22
	.dbline 530
; 	  }
L110:
	.dbline 526
	cpi R22,8
	brlo L109
X37:
	.dbline 532
; 	
; 	  array_index=0;
	clr R22
	.dbline 534
; 	  // clear watchdog timer, just in case
; 	  WDR();
	wdr
	xjmp L113
L112:
	.dbline 536
; 	    
; 	while (array_index < 8){
	.dbline 537
; 	  mix_gainD[array_index] = EEPROMread(index);
	mov R16,R20
	clr R17
	xcall _EEPROMread_extIO
	mov R10,R16
	ldi R24,<_mix_gainD
	ldi R25,>_mix_gainD
	mov R30,R22
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R10
	.dbline 538
; 	  index++;
	inc R20
	.dbline 539
; 	  array_index++;
	inc R22
	.dbline 540
; 	  }
L113:
	.dbline 536
	cpi R22,8
	brlo L112
X38:
	.dbline 542
; 	  
; 	  array_index=0;
	clr R22
	.dbline 544
; 	  // clear watchdog timer, just in case
; 	  WDR();
	wdr
	xjmp L116
L115:
	.dbline 546
; 	    
; 	while (array_index < 8){
	.dbline 547
; 	  mix_gainD_R[array_index] = EEPROMread(index);
	mov R16,R20
	clr R17
	xcall _EEPROMread_extIO
	mov R10,R16
	ldi R24,<_mix_gainD_R
	ldi R25,>_mix_gainD_R
	mov R30,R22
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R10
	.dbline 548
; 	  index++;
	inc R20
	.dbline 549
; 	  array_index++;
	inc R22
	.dbline 550
; 	  }
L116:
	.dbline 546
	cpi R22,8
	brlo L115
X39:
	.dbline 552
; 	
; 	source_D = EEPROMread(index);
	mov R16,R20
	clr R17
	xcall _EEPROMread_extIO
	mov R10,R16
	sts _source_D,R10
	.dbline 553
;  	if (source_D == 255)
	cpi R16,255
	brne L118
X40:
	.dbline 554
; 	   source_D = AES110;
	ldi R24,2
	sts _source_D,R24
L118:
	.dbline 556
;  
; 	}
L104:
	.dbline -2
L55:
	.dbline 0 ; func end
	xjmp pop_xgsetF03C
	.dbsym r data 10 c
	.dbsym r index 20 c
	.dbsym r array_index 22 c
	.dbend
	.dbfunc e SAVE_MODE_IN_EEPROM _SAVE_MODE_IN_EEPROM fV
	.even
_SAVE_MODE_IN_EEPROM::
	.dbline -1
	.dbline 560
; }
; /*************************************************************/
; void SAVE_MODE_IN_EEPROM(void)
; {
	.dbline 561
;  UART0_disable();
	xcall _UART0_disable
	xjmp L122
L121:
	.dbline 565
;  
;  // Store key information, if startup does not read 0xAA at address 230 do not allow information to be read from EEPROM
;    	while (EEPROMwrite(KEY_ADDRESS_MODE, KEY))
; 		WDR();
	wdr
L122:
	.dbline 564
	ldi R18,170
	ldi R16,230
	ldi R17,0
	xcall _EEPROMwrite_extIO
	cpi R16,0
	cpc R16,R17
	brne L121
X45:
	.dbline 567
; 	
; 	WDR();
	wdr
	.dbline 568
;  	SAVE_DATA(MODE_ADDRESS, mode);
	lds R18,_mode
	ldi R16,229
	xcall _SAVE_DATA
	.dbline 569
; 	WDR();
	wdr
	.dbline 570
; 	SAVE_DATA(OUTPUT_ADDRESS, output);
	lds R18,_output
	ldi R16,228
	xcall _SAVE_DATA
	.dbline 571
; 	WDR();
	wdr
	.dbline 572
; 	SAVE_DATA(DIM_ADDRESS, dim_level);
	lds R18,_dim_level
	ldi R16,227
	xcall _SAVE_DATA
	.dbline 573
; 	WDR();
	wdr
	.dbline 574
; 	SAVE_DATA(SPEAKER_ADDRESS, speaker);
	lds R18,_speaker
	ldi R16,226
	xcall _SAVE_DATA
	.dbline 575
; 	WDR();
	wdr
	.dbline 576
; 	SAVE_DATA(OUTPUT4_ADDRESS, output4_settings);
	lds R18,_output4_settings
	ldi R16,225
	xcall _SAVE_DATA
	.dbline 577
; 	WDR();
	wdr
	.dbline 578
; 	SAVE_DATA(REFERENCE_ADDRESS, reference);
	lds R18,_reference
	ldi R16,224
	xcall _SAVE_DATA
	.dbline 579
; 	WDR();
	wdr
	.dbline 580
; 	SAVE_DATA(CALIBRATION_ADDRESS, cal_level);
	lds R18,_cal_level
	ldi R16,223
	xcall _SAVE_DATA
	.dbline 581
; 	WDR();
	wdr
	.dbline 582
; 	SAVE_DATA(DIALNORM_ADDRESS, dialnorm_settings);
	lds R18,_dialnorm_settings
	ldi R16,222
	xcall _SAVE_DATA
	.dbline 583
; 	WDR();
	wdr
	.dbline 584
; 	SAVE_DATA(VOLUME_SETUP_ADDRESS, volume_setup_level);
	lds R18,_volume_setup_level
	ldi R16,214
	xcall _SAVE_DATA
	.dbline 585
; 	WDR();
	wdr
	.dbline 588
; 
; 	
;  UART0_enable();
	xcall _UART0_enable
	.dbline -2
L120:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e SAVE_ASSIGN_IN_EEPROM _SAVE_ASSIGN_IN_EEPROM fV
	.even
_SAVE_ASSIGN_IN_EEPROM::
	.dbline -1
	.dbline 593
;  
; }
; /*************************************************************/
; void SAVE_ASSIGN_IN_EEPROM(void)
; {
	xjmp L126
L125:
	.dbline 597
;  
;  // Store key information, if startup does not read 0xAA at address 200 do not allow information to be read from EEPROM
;    	while (EEPROMwrite(KEY_ASSIGN_ADDRESS, KEY))
; 		WDR();
	wdr
L126:
	.dbline 596
	ldi R18,170
	ldi R16,200
	ldi R17,0
	xcall _EEPROMwrite_extIO
	cpi R16,0
	cpc R16,R17
	brne L125
X46:
	.dbline 599
; 	
; 	WDR();
	wdr
	.dbline 600
;  	SAVE_DATA(ASSIGN1_ADDRESS, assignment1);
	lds R18,_assignment1
	ldi R16,199
	xcall _SAVE_DATA
	.dbline 601
; 	WDR();
	wdr
	.dbline 602
; 	SAVE_DATA(ASSIGN2_ADDRESS, assignment2);
	lds R18,_assignment2
	ldi R16,198
	xcall _SAVE_DATA
	.dbline 603
; 	WDR();
	wdr
	.dbline 604
; 	SAVE_DATA(ASSIGN3_ADDRESS, assignment3);
	lds R18,_assignment3
	ldi R16,197
	xcall _SAVE_DATA
	.dbline 605
; 	WDR();
	wdr
	.dbline 606
; 	SAVE_DATA(ASSIGN4_ADDRESS, assignment4);
	lds R18,_assignment4
	ldi R16,196
	xcall _SAVE_DATA
	.dbline 607
; 	WDR();
	wdr
	.dbline -2
L124:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e RECALL_ASSIGN_FROM_EEPROM _RECALL_ASSIGN_FROM_EEPROM fV
;           data -> R20
	.even
_RECALL_ASSIGN_FROM_EEPROM::
	st -y,R10
	st -y,R20
	.dbline -1
	.dbline 612
; 	
; }
; /*************************************************************/
; void RECALL_ASSIGN_FROM_EEPROM(void)
; {
	.dbline 615
;  unsigned char data;
;  
;  data = EEPROMread(KEY_ASSIGN_ADDRESS);		// check if valid data has been stored in EEPROM
	ldi R16,200
	ldi R17,0
	xcall _EEPROMread_extIO
	mov R20,R16
	.dbline 617
;  
;  if (data == KEY){
	cpi R16,170
	brne L129
X47:
	.dbline 617
	.dbline 618
;  	WDR();
	wdr
	.dbline 619
; 	assignment1 = EEPROMread(ASSIGN1_ADDRESS);
	ldi R16,199
	ldi R17,0
	xcall _EEPROMread_extIO
	sts _assignment1,R16
	.dbline 620
; 	WDR();
	wdr
	.dbline 621
; 	assignment2 = EEPROMread(ASSIGN2_ADDRESS);
	ldi R16,198
	ldi R17,0
	xcall _EEPROMread_extIO
	mov R10,R16
	sts _assignment2,R10
	.dbline 622
; 	WDR();
	wdr
	.dbline 623
; 	assignment3 = EEPROMread(ASSIGN3_ADDRESS);
	ldi R16,197
	ldi R17,0
	xcall _EEPROMread_extIO
	mov R10,R16
	sts _assignment3,R10
	.dbline 624
; 	WDR();
	wdr
	.dbline 625
; 	assignment4 = EEPROMread(ASSIGN4_ADDRESS);
	ldi R16,196
	ldi R17,0
	xcall _EEPROMread_extIO
	mov R10,R16
	sts _assignment4,R10
	.dbline 626
; 	WDR();
	wdr
	.dbline 627
; 	}
L129:
	.dbline -2
L128:
	.dbline 0 ; func end
	ld R20,y+
	ld R10,y+
	ret
	.dbsym r data 20 c
	.dbend
	.dbfunc e RECALL_MODE_FROM_EEPROM _RECALL_MODE_FROM_EEPROM fV
;           data -> R20
	.even
_RECALL_MODE_FROM_EEPROM::
	st -y,R10
	st -y,R20
	.dbline -1
	.dbline 631
; }
; /*************************************************************/
; void RECALL_MODE_FROM_EEPROM(void)
; {
	.dbline 634
;  unsigned char data;
;  
;  data = EEPROMread(KEY_ADDRESS_MODE);		// check if valid data has been stored in EEPROM
	ldi R16,230
	ldi R17,0
	xcall _EEPROMread_extIO
	mov R20,R16
	.dbline 636
;  
;  if (data == KEY){
	cpi R16,170
	breq X49
	xjmp L132
X49:
X48:
	.dbline 636
	.dbline 637
;  	WDR();
	wdr
	.dbline 638
; 	mode = EEPROMread(MODE_ADDRESS);
	ldi R16,229
	ldi R17,0
	xcall _EEPROMread_extIO
	sts _mode,R16
	.dbline 639
; 	WDR();
	wdr
	.dbline 640
; 	output = EEPROMread(OUTPUT_ADDRESS);
	ldi R16,228
	ldi R17,0
	xcall _EEPROMread_extIO
	mov R10,R16
	sts _output,R10
	.dbline 641
; 	WDR();
	wdr
	.dbline 642
; 	dim_level = EEPROMread(DIM_ADDRESS);
	ldi R16,227
	ldi R17,0
	xcall _EEPROMread_extIO
	mov R10,R16
	sts _dim_level,R10
	.dbline 643
; 	WDR();
	wdr
	.dbline 644
; 	speaker = EEPROMread(SPEAKER_ADDRESS);
	ldi R16,226
	ldi R17,0
	xcall _EEPROMread_extIO
	mov R10,R16
	sts _speaker,R10
	.dbline 645
; 	WDR();
	wdr
	.dbline 646
; 	output4_settings = EEPROMread(OUTPUT4_ADDRESS);
	ldi R16,225
	ldi R17,0
	xcall _EEPROMread_extIO
	mov R10,R16
	sts _output4_settings,R10
	.dbline 647
; 	WDR();
	wdr
	.dbline 648
; 	reference = EEPROMread(REFERENCE_ADDRESS);
	ldi R16,224
	ldi R17,0
	xcall _EEPROMread_extIO
	mov R10,R16
	sts _reference,R10
	.dbline 649
; 	WDR();
	wdr
	.dbline 650
; 	cal_level = EEPROMread(CALIBRATION_ADDRESS);
	ldi R16,223
	ldi R17,0
	xcall _EEPROMread_extIO
	mov R10,R16
	sts _cal_level,R10
	.dbline 651
; 	WDR();
	wdr
	.dbline 652
; 	dialnorm_settings = EEPROMread(DIALNORM_ADDRESS);
	ldi R16,222
	ldi R17,0
	xcall _EEPROMread_extIO
	mov R10,R16
	sts _dialnorm_settings,R10
	.dbline 653
; 	WDR();
	wdr
	.dbline 654
; 	volume_setup_level = EEPROMread(VOLUME_SETUP_ADDRESS);
	ldi R16,214
	ldi R17,0
	xcall _EEPROMread_extIO
	mov R10,R16
	sts _volume_setup_level,R10
	.dbline 655
; 	volume = volume_setup_level;
	mov R2,R10
	sts _volume,R2
	.dbline 656
; 	ext_volume = volume;
	sts _ext_volume,R2
	.dbline 657
; 	WDR();
	wdr
	.dbline 658
; 	}
L132:
	.dbline -2
L131:
	.dbline 0 ; func end
	ld R20,y+
	ld R10,y+
	ret
	.dbsym r data 20 c
	.dbend
	.dbfunc e RECALL _RECALL fc
;          data1 -> y+0
;    array_index -> R12
;          index -> R10
;         offset -> R20
	.even
_RECALL::
	xcall push_xgset303C
	mov R20,R16
	sbiw R28,8
	.dbline -1
	.dbline 662
; }
; /*************************************************************/
; unsigned char RECALL(unsigned char offset)
; {
	.dbline 663
;  unsigned char index = offset, array_index = 0;
	mov R10,R20
	.dbline 663
	clr R12
	xjmp L136
L135:
	.dbline 666
;  unsigned char data1[CHANNELS];
;  
;  while (index < (offset + 8)){
	.dbline 667
;  	data1[array_index] = EEPROMread(offset+index);
	mov R2,R10
	clr R3
	mov R16,R20
	clr R17
	add R16,R2
	adc R17,R3
	xcall _EEPROMread_extIO
	movw R24,R28
	mov R30,R12
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R16
	.dbline 668
; 	index++;
	inc R10
	.dbline 669
; 	array_index++;
	inc R12
	.dbline 672
; 	
; 	// clear watchdog timer, just in case
; 	WDR();
	wdr
	.dbline 673
; 	}
L136:
	.dbline 666
	mov R24,R20
	subi R24,248    ; addi 8
	cp R10,R24
	brlo L135
X50:
	.dbline 675
; 
;  return data1[CHANNELS];
	ldd R16,y+8
	.dbline -2
L134:
	.dbline 0 ; func end
	adiw R28,8
	xjmp pop_xgset303C
	.dbsym l data1 0 A[8:8]c
	.dbsym r array_index 12 c
	.dbsym r index 10 c
	.dbsym r offset 20 c
	.dbend
; }
