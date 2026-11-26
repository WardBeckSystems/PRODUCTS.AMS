	.module ams4e.c
	.area data(ram, con, rel)
_encoder_state1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
	.dbsym e encoder_state1 _encoder_state1 c
_encoder_state2_large::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
	.dbsym e encoder_state2_large _encoder_state2_large c
_encoder_state2_fine::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
	.dbsym e encoder_state2_fine _encoder_state2_fine c
_counter::
	.blkb 1
	.area idata
	.byte 254
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
	.dbsym e counter _counter c
_LARGE_change::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
	.dbsym e LARGE_change _LARGE_change c
_FINE_change::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
	.dbsym e FINE_change _FINE_change c
_FINE_counter::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
	.dbsym e FINE_counter _FINE_counter c
_uart_received0::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
	.dbsym e uart_received0 _uart_received0 c
_buffer_free0::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
	.dbsym e buffer_free0 _buffer_free0 c
_uart_byte1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
	.dbsym e uart_byte1 _uart_byte1 c
_buffer_free1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
	.dbsym e buffer_free1 _buffer_free1 c
_uart_received1::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
	.dbsym e uart_received1 _uart_received1 c
_uart_byte2::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
	.dbsym e uart_byte2 _uart_byte2 c
_level::
	.blkb 1
	.area idata
	.byte 30
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
	.dbsym e level _level c
_audio::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
	.dbsym e audio _audio c
_volume::
	.blkb 1
	.area idata
	.byte 30
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
	.dbsym e volume _volume c
_backlight::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
	.dbsym e backlight _backlight c
_analog::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
	.dbsym e analog _analog c
_digital::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
	.dbsym e digital _digital c
_embedded::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
	.dbsym e embedded _embedded c
_mute::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
	.dbsym e mute _mute c
_screen::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
	.dbsym e screen _screen c
_PCM::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
	.dbsym e PCM _PCM c
_NO_LOCK::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
	.dbsym e NO_LOCK _NO_LOCK c
_op_line1::
	.blkb 2
	.area idata
	.byte 'W,'A
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
	.blkb 2
	.area idata
	.byte 'R,'D
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
	.blkb 2
	.area idata
	.byte 'B,'E
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
	.blkb 2
	.area idata
	.byte 'C,'K
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
	.blkb 2
	.area idata
	.byte 32,'S
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
	.blkb 2
	.area idata
	.byte 'Y,'S
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
	.blkb 2
	.area idata
	.byte 'T,'E
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
	.blkb 2
	.area idata
	.byte 'M,'S
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
	.dbsym e op_line1 _op_line1 A[17:17]c
_op_line2::
	.blkb 2
	.area idata
	.byte 32,32
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
	.blkb 2
	.area idata
	.byte 32,'A
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
	.blkb 2
	.area idata
	.byte 'M,'S
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
	.blkb 2
	.area idata
	.byte 56,32
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
	.blkb 2
	.area idata
	.byte 'V,49
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
	.blkb 2
	.area idata
	.byte 46,48
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
	.blkb 2
	.area idata
	.byte 48,32
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
	.blkb 2
	.area idata
	.byte 32,32
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
	.dbsym e op_line2 _op_line2 A[17:17]c
_line1::
	.blkb 2
	.area idata
	.byte 'A,'u
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
	.blkb 2
	.area idata
	.byte 'd,'i
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
	.blkb 2
	.area idata
	.byte 'o,32
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
	.blkb 2
	.area idata
	.byte 32,32
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
	.blkb 2
	.area idata
	.byte 32,32
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
	.blkb 2
	.area idata
	.byte 'V,'o
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
	.blkb 2
	.area idata
	.byte 'l,'u
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
	.blkb 2
	.area idata
	.byte 'm,'e
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
	.dbsym e line1 _line1 A[17:17]c
_line2::
	.blkb 2
	.area idata
	.byte 32,32
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
	.blkb 2
	.area idata
	.byte 32,32
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
	.blkb 2
	.area idata
	.byte 32,32
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
	.blkb 2
	.area idata
	.byte 32,'D
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
	.blkb 2
	.area idata
	.byte 49,32
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
	.blkb 2
	.area idata
	.byte 32,32
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
	.blkb 2
	.area idata
	.byte 32,32
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
	.blkb 2
	.area idata
	.byte 32,32
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
	.dbsym e line2 _line2 A[17:17]c
_mute_temp::
	.blkb 2
	.area idata
	.byte 32,32
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
	.blkb 2
	.area idata
	.byte 32,32
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
	.blkb 2
	.area idata
	.byte 32,32
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
	.blkb 2
	.area idata
	.byte 'M,'u
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
	.blkb 2
	.area idata
	.byte 't,'e
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
	.blkb 2
	.area idata
	.byte 32,32
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
	.blkb 2
	.area idata
	.byte 32,32
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
	.blkb 2
	.area idata
	.byte 32,32
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
	.dbsym e mute_temp _mute_temp A[17:17]c
_line3::
	.blkb 2
	.area idata
	.byte 32,32
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
	.blkb 2
	.area idata
	.byte 32,32
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
	.blkb 2
	.area idata
	.byte 32,32
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
	.blkb 2
	.area idata
	.byte 32,'P
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
	.blkb 2
	.area idata
	.byte 'C,'M
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
	.blkb 2
	.area idata
	.byte 32,32
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
	.blkb 2
	.area idata
	.byte 32,32
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
	.blkb 2
	.area idata
	.byte 32,32
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
	.dbsym e line3 _line3 A[17:17]c
_line4::
	.blkb 2
	.area idata
	.byte 32,32
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
	.blkb 2
	.area idata
	.byte 32,32
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
	.blkb 2
	.area idata
	.byte 32,'V
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
	.blkb 2
	.area idata
	.byte 'o,'l
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
	.blkb 2
	.area idata
	.byte 'u,'m
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
	.blkb 2
	.area idata
	.byte 'e,32
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
	.blkb 2
	.area idata
	.byte 32,32
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
	.blkb 2
	.area idata
	.byte 32,32
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
	.dbsym e line4 _line4 A[17:17]c
_line5::
	.blkb 2
	.area idata
	.byte 255,255
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
	.blkb 2
	.area idata
	.byte 255,255
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
	.blkb 2
	.area idata
	.byte 255,255
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
	.blkb 2
	.area idata
	.byte 32,32
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
	.blkb 2
	.area idata
	.byte 32,32
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
	.blkb 2
	.area idata
	.byte 32,32
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
	.blkb 2
	.area idata
	.byte 32,32
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
	.blkb 2
	.area idata
	.byte 32,32
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
	.dbsym e line5 _line5 A[17:17]c
	.area text(rom, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
	.dbfunc e wait_ms _wait_ms fV
;              i -> R20,R21
;           time -> R16,R17
	.even
_wait_ms::
	xcall push_gset1
	.dbline -1
	.dbline 245
; //This is the first program using the ATMEL (ATMEGA128).
; //The clock is 4.9152 MHz and the 2 UARTS.
; //This is written in C language.
; 
; //Ams4e V2.00
; //August 17, 2004
; 
; //Modified 
; 
; #include <iom128v.h>	//The ATMEGA128 header file supplied by ICC AVR
; #include <macros.h>		//The Asm-to-C header file for common functions such as NOP, WDR etc.
; 
; /*******************************************************************/
; /*	These are declarations of Constants 			   			   */
; /*******************************************************************/
; /* number of characters per line in display 16 CHARACTERS PLUS NULL*/
; 
; #define N 	 			17	   
; 
; /* offsets used for displays */
; 
; #define Volume_Offset 		 0
; #define Audio_Offset 		 8
; #define Com_Offset			 7
; #define Type_Offset		 	 8
; #define Video_Offset	 	 10
; #define Error_Offset	 	 12
; #define NoLock_Offset	 	 14
; 
; /* parameters for encoders and backlight and uart */
; 
; //#define Volume_Max 		   100
; #define Volume_Max		   255
; #define Volume_Min 		   0
; #define Audio_Status_Max   3
; #define Audio_Status_Min   0
; #define backlight_on	   5
; #define backlight_off	   5
; #define SWITCH1_DEBOUNCE   255
; #define SWITCH2_DEBOUNCE   255
; #define ENCODER_MAX		   254
; #define ENCODER_COUNTER	   20
; #define FINE_THRESHOLD	   10
; #define Communication_Counter 3000
; #define Transmit_Counter	  500
; #define Transmit_Counter1	  250
; //#define Audio_Level_Offset 119
; //#define Audio_Level_Step   1
; #define Audio_Level_Offset 0
; #define Audio_Level_Step   2.55
; #define UP				   1
; #define DOWN			   2
; #define NO_ACTIVITY_THRESHOLD   16000
; 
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
; #define COLON						0x58
; #define PLUS						0x2B
; #define DOT							0x2E
; #define F_SLASH						0x2F
; #define DASH						0x2D
; #define NULL						0x00
; #define OPEN_BRACKET				0x28
; #define CLOSED_BRACKET				0x29
; #define POUND						0x26
; #define EQUAL						0x3D
; 
; #define VOLUME_BAR					0xFF
; 
; /*******************************************************************/
; /*	These are declarations of Variables		   	   				   */
; /*******************************************************************/
; unsigned int switch1, switch2;	  	  		// these hold the status of the encoder switches
; unsigned char encoder1_data, encoder2_data;	// these hold the status of all encoder I/O
; unsigned char shaft_encoder1, shaft_encoder2;  // these hold the status of the encoder shaft
; signed char encoder_action1, encoder_action2; // these hold the appropriate action as a result of the shaft encoder
; unsigned char encoder_state1 = 0, encoder_state2_large = 0, encoder_state2_fine = 0; // these hold the state machine status of the shaft encoder
; unsigned char counter = ENCODER_MAX, LARGE_change = 0, FINE_change = UP;	   	  // holds the data pertaining to the encoder counter which allows variance volume changing
; unsigned char FINE_counter = 0;		 //holds the data pertaining to how many volumes made in a time frame
; unsigned char BusyFlag;		   	  // holds the data pertaining to the LCD busy flag
; 
; unsigned int com_counter0, transmit_counter0;
; unsigned char uart_data0, uart_tx_data0, uart_received0 = 1, no_com, uart_valid0;
; unsigned char buffer_free0 = 1, uart_byte1 = 0;
; unsigned char uart_data1, buffer_free1 = 0, uart_received1 = 1, uart_valid1; //buffer_free1=0 for test only
; unsigned char uart_tx_data1, uart_byte2 = 0;
; unsigned int com_counter1, transmit_counter1;
; unsigned char level=30, audio=0, volume=30, display, mute_level;
; //int level = 76; //159 is equivalent to volume 30 (-18dB)
; unsigned char backlight=0, backlight_counter;
; 
; unsigned char analog=0, digital=1, embedded=0, release1, switch1_counter;
; unsigned char mute=0, release2, switch2_counter, screen=0;
; 
; unsigned char dolbydigital, dolbye, dolbydigital_display, dolbye_display, PCM=1, NO_LOCK=1;
; unsigned char volume_check;
; unsigned int activity_counter;
; 
; char op_line1[] = {chW, chA, chR, chD, chB, chE, chC, chK, SPACE , chS, chY, chS, chT, chE, chM, chS, NULL};
; char op_line2[] = {SPACE, SPACE, SPACE, chA, chM, chS, NO8, SPACE, chV,  NO1, DOT, NO0, NO0, SPACE, SPACE, SPACE, NULL};
; char line1[] =    {chA, chu, chd, chi, cho, SPACE, SPACE, SPACE, SPACE , SPACE, chV, cho, chl, chu, chm, che, NULL};
; char line2[] =    {SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, chD, NO1, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, NULL};
; char mute_temp[] ={SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, chM, chu, cht, che, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, NULL};
; char line3[] =    {SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, chP, chC, chM, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, NULL};
; char line4[] =    {SPACE, SPACE, SPACE, SPACE, SPACE, chV, cho, chl, chu, chm, che, SPACE, SPACE, SPACE, SPACE, SPACE, NULL};
; char line5[] =    {VOLUME_BAR, VOLUME_BAR, VOLUME_BAR, VOLUME_BAR, VOLUME_BAR, VOLUME_BAR, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, NULL};
; 
; //char *av_line1 = "AUDIO     VOLUME";
; //char *av_line2 = " D1    VOL= 30  ";	 
; //char *temp 	   = "    ";	 
; //char *line3    = "       PCM      ";	 //PCM or DD or Dolby E or NoLock
; 
; /*******************************************************************/
; /*	These are declarations of the Subroutines 		 			   */
; /*	going to be used in the AMS4E				   				   */
; /*******************************************************************/
; 
; void initialization(void);
; void port_init(void);
; void watchdog_init(void);
; void wait_ms(int time);
; void wait_us(int time);
; 
; // these are the subroutines pertaining to the UART
; 
; void uart0_init(void);
; void uart1_init(void);
; void UART0_transmit(unsigned char data);
; void UART1_transmit(unsigned char data);
; unsigned char UART0_receive(void);
; unsigned char UART1_receive(void);
; void UART0_flush(void);
; void UART1_flush(void);
; unsigned char UART0_translate(void);
; void UART0_com_check(void);
; void UART0_setup(unsigned char audio_status, unsigned char volume_level);
; void UART0_trasmit_counter(void);
; void UART1_com_check(void);
; void UART1_setup(unsigned char volume_level);
; void UART1_trasmit_counter(void);
; void Bootloader(void);
; 
; // these are the subroutines pertaining to the ENCODERS
; 
; unsigned char READ_ENCODER1(void);
; unsigned char READ_ENCODER2(void);
; void PROCESS_SHAFT_ENCODER1(unsigned char shaft);
; void PROCESS_SHAFT_ENCODER2_FINE(unsigned char shaft);
; void PROCESS_SHAFT_ENCODER2_LARGE(unsigned char shaft);
; void TRANSLATE_ENCODER1(unsigned char encoder1);
; void TRANSLATE_ENCODER2(unsigned char endcode2);
; signed char TEST_ENCODER1(signed char encoder_status);
; signed char TEST_ENCODER2(signed char encoder_status);
; void TRANSLATE_SHAFT_ENCODER1(unsigned char encoder1);
; void TRANSLATE_SHAFT_ENCODER2(unsigned char encoder2);
; 
; // these are the subroutines pertaining to the OPTREX LCD
; 
; void OPTREX_lcd_initialization(void);
; void OPTREX_lcd_display(char *data1,char *data2);
; void OPTREX_lcd_write_init(unsigned char data);
; void OPTREX_lcd_write_address(unsigned char data);
; void OPTREX_lcd_write_data(unsigned char data);
; unsigned char OPTREX_lcd_read(void);
; unsigned char OPTREX_busy_check(void);
; 
; // these are the subroutines pertaining to data translation
; 
; unsigned char audio_update(unsigned char audio_status);
; unsigned char volume_update(unsigned char volume_level);
; void duty_cycle(void);
; void activity_monitor(void);
; 
; /****************************************************************/
; /*	This section for initialization and useful subroutines  	*/
; /****************************************************************/
; void wait_ms(int time)
; {
	xjmp L3
L2:
	.dbline 248
; 	int i;
; 	
; 	while(time){
	.dbline 249
; 	 		  for(i=0;i<100;i++)
	clr R20
	clr R21
L5:
	.dbline 250
	wdr
L6:
	.dbline 249
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 249
	cpi R20,100
	ldi R30,0
	cpc R21,R30
	brlt L5
	.dbline 252
	subi R16,1
	sbci R17,0
	.dbline 253
L3:
	.dbline 248
	cpi R16,0
	cpc R16,R17
	brne L2
X0:
	.dbline -2
L1:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbsym r i 20 I
	.dbsym r time 16 I
	.dbend
	.dbfunc e wait_us _wait_us fV
;              i -> R20,R21
;           time -> R16,R17
	.even
_wait_us::
	xcall push_gset1
	.dbline -1
	.dbline 258
; 			  	  WDR();		  // this loop equals one ms
; 	 		  
; 			  --time;
; 			  }
; 			  
; }	 
; /*************************************************************/
; void wait_us(int time)
; {
	xjmp L11
L10:
	.dbline 261
; 	int i;
; 	
; 	while(time){
	.dbline 262
; 	 		  for(i=0;i<=1;i++)
	clr R20
	clr R21
L13:
	.dbline 263
	wdr
L14:
	.dbline 262
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 262
	ldi R24,1
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brge L13
	.dbline 265
	subi R16,1
	sbci R17,0
	.dbline 266
L11:
	.dbline 261
	cpi R16,0
	cpc R16,R17
	brne L10
X1:
	.dbline -2
L9:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbsym r i 20 I
	.dbsym r time 16 I
	.dbend
	.dbfunc e initialization _initialization fV
	.even
_initialization::
	.dbline -1
	.dbline 271
; 			  	  WDR();		  // this loop equals one us
; 	 		  
; 			  --time;
; 			  }
; 			  
; }	 		
; /****************************************************************/
; void initialization(void)
; {
	.dbline 275
; 	 //call this routine to initialise all peripherals
; 	 //stop errant interrupts until set up
;  	 
; 	 CLI(); 	   			  //disable all interrupts
	cli
	.dbline 276
;  	 XDIV  = 0x00; 			  //xtal divider
	clr R2
	out 0x3c,R2
	.dbline 277
;  	 XMCRA = 0x00; 			  //external memory
	sts 109,R2
	.dbline 278
;  	 port_init();
	xcall _port_init
	.dbline 279
;  	 watchdog_init();
	xcall _watchdog_init
	.dbline 280
;  	 uart0_init();
	xcall _uart0_init
	.dbline 281
;  	 uart1_init();
	xcall _uart1_init
	.dbline 283
; 
;  	 MCUCR = 0x00;
	clr R2
	out 0x35,R2
	.dbline 284
; 	 MCUCSR = 0x00;	 		  //JTAG enabled
	out 0x34,R2
	.dbline 285
; 	 EICRA = 0x00; 	 		  //extended ext ints
	sts 106,R2
	.dbline 286
;  	 EICRB = 0x00; 	 		  //extended ext ints
	out 0x3a,R2
	.dbline 287
;  	 EIMSK = 0x00;
	out 0x39,R2
	.dbline 288
;  	 TIMSK = 0x00; 			  //timer interrupt sources
	out 0x37,R2
	.dbline 289
;  	 ETIMSK = 0x00; 		  //extended timer interrupt sources
	sts 125,R2
	.dbline 290
;  	 SEI();   				  //re-enable interrupts
	sei
	.dbline 294
; 
;  	 //all peripherals are now initialised
; 	 
; 	 OPTREX_lcd_initialization();
	xcall _OPTREX_lcd_initialization
	.dbline -2
L17:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e port_init _port_init fV
	.even
_port_init::
	.dbline -1
	.dbline 302
; 	 
; 	 // now the OPTREX is initialized
; 	 
; }
; /****************************************************************/
; 
; void port_init(void)
; {
	.dbline 304
; 
;  PORTA = 0xFF;
	ldi R24,255
	out 0x1b,R24
	.dbline 305
;  DDRA  = 0x00;		//ALL OUTPUTS
	clr R2
	out 0x1a,R2
	.dbline 306
;  PORTB = 0xFF;
	out 0x18,R24
	.dbline 307
;  DDRB  = 0xFF;		//ALL INPUTS
	out 0x17,R24
	.dbline 308
;  PORTC = 0xFF; 		//m103 output only
	out 0x15,R24
	.dbline 309
;  DDRC  = 0x00;
	out 0x14,R2
	.dbline 310
;  PORTD = 0xFF;		
	out 0x12,R24
	.dbline 311
;  DDRD  = 0x04;		//RX0 is bit 2
	ldi R24,4
	out 0x11,R24
	.dbline 312
;  PORTE = 0xFF;
	ldi R24,255
	out 0x3,R24
	.dbline 313
;  DDRE  = 0x01;		//RX1 is bit 0
	ldi R24,1
	out 0x2,R24
	.dbline 314
;  PORTF = 0xFF;
	ldi R24,255
	sts 98,R24
	.dbline 315
;  DDRF  = 0xFF;
	sts 97,R24
	.dbline 316
;  PORTG = 0x1F;
	ldi R24,31
	sts 101,R24
	.dbline 317
;  DDRG  = 0xFF;
	ldi R24,255
	sts 100,R24
	.dbline -2
L18:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e watchdog_init _watchdog_init fV
	.even
_watchdog_init::
	.dbline -1
	.dbline 326
;  
; }
; 
; /****************************************************************/
; //Watchdog initialisation
; // prescale: 16K cycles
; 
; void watchdog_init(void)
; {
	.dbline 327
;  	 WDR(); 				//this prevents a timeout on enabling
	wdr
	.dbline 328
;  	 WDTCR = 0x08; 			//WATCHDOG ENABLED - dont forget to issue WDRs
	ldi R24,8
	out 0x21,R24
	.dbline -2
L19:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e uart0_init _uart0_init fV
	.even
_uart0_init::
	.dbline -1
	.dbline 338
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
	.dbline 339
;  UCSR0B = 0x00; //disable while setting baud rate
	clr R2
	out 0xa,R2
	.dbline 340
;  UCSR0A = 0x00;
	out 0xb,R2
	.dbline 341
;  UCSR0C = 0x06;
	ldi R24,6
	sts 149,R24
	.dbline 342
;  UBRR0L = 0x1F; //set baud rate lo
	ldi R24,31
	out 0x9,R24
	.dbline 343
;  UBRR0H = 0x00; //set baud rate hi
	sts 144,R2
	.dbline 344
;  UCSR0B = 0x18;
	ldi R24,24
	out 0xa,R24
	.dbline 346
; 
;  PORTF |= 0x08; //set U2 to be TX
	lds R24,98
	ori R24,8
	sts 98,R24
	.dbline 347
;  PORTF &= ~0x04; //set U3 to be RX
	lds R24,98
	andi R24,251
	sts 98,R24
	.dbline -2
L20:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e uart1_init _uart1_init fV
	.even
_uart1_init::
	.dbline -1
	.dbline 359
;  
; }
; 
; /**************************************************************/
; //UART1 initialisation
; // desired baud rate:9600
; // actual baud rate:9600 (0.0%)
; // char size: 8 bit
; // parity: Disabled
; 
; void uart1_init(void)
; {
	.dbline 360
;  UCSR1B = 0x00; //disable while setting baud rate
	clr R2
	sts 154,R2
	.dbline 361
;  UCSR1A = 0x00;
	sts 155,R2
	.dbline 362
;  UCSR1C = 0x06;
	ldi R24,6
	sts 157,R24
	.dbline 363
;  UBRR1L = 0x1F; //set baud rate lo
	ldi R24,31
	sts 153,R24
	.dbline 364
;  UBRR1H = 0x00; //set baud rate hi
	sts 152,R2
	.dbline 365
;  UCSR1B = 0x18;
	ldi R24,24
	sts 154,R24
	.dbline 367
;  
;  PORTF |= 0x02; //set U4 to be TX
	lds R24,98
	ori R24,2
	sts 98,R24
	.dbline 368
;  PORTF &= ~0x01; //set U5 to be RX
	lds R24,98
	andi R24,254
	sts 98,R24
	.dbline -2
L21:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e OPTREX_lcd_initialization _OPTREX_lcd_initialization fV
	.even
_OPTREX_lcd_initialization::
	.dbline -1
	.dbline 373
;  
; }
; /****************************************************************/
; void OPTREX_lcd_initialization(void)
; {
	.dbline 374
; 	 DDRA  = 0x00;		//ALL OUTPUTS
	clr R2
	out 0x1a,R2
	.dbline 376
; 	 //DDRA  = 0xFF;		//ALL OUTPUTS
; 	 PORTB &= ~0x10;	// allow for the display backlight
	cbi 0x18,4
	.dbline 379
; 	 
;  	 // wait 15 ms
; 	 wait_ms(25);
	ldi R16,25
	ldi R17,0
	xcall _wait_ms
	.dbline 381
; 	 // Function set command RS=0, R/W=0, data=001110xx
; 	 OPTREX_lcd_write_init(0x38);	 //DL=1, N=1, F=0
	ldi R16,56
	xcall _OPTREX_lcd_write_init
	.dbline 383
; 	 // wait 4.1 ms
; 	 wait_ms(25);
	ldi R16,25
	ldi R17,0
	xcall _wait_ms
	.dbline 385
; 	 // Function set command RS=0, R/W=0, data=001110xx
; 	 OPTREX_lcd_write_init(0x38);	 //DL=1, N=1, F=0
	ldi R16,56
	xcall _OPTREX_lcd_write_init
	.dbline 387
; 	 // wait 100us
; 	 wait_ms(25);
	ldi R16,25
	ldi R17,0
	xcall _wait_ms
	.dbline 389
; 	 // Function set command RS=0, R/W=0, data=001110xx
; 	 OPTREX_lcd_write_init(0x38); 	 //DL=1, N=1, F=0
	ldi R16,56
	xcall _OPTREX_lcd_write_init
	.dbline 390
; 	 OPTREX_lcd_write_address(0x38);	 //DL=1, N=1, F=0
	ldi R16,56
	xcall _OPTREX_lcd_write_address
	.dbline 391
; 	 OPTREX_lcd_write_address(0x08);	 //display off
	ldi R16,8
	xcall _OPTREX_lcd_write_address
	.dbline 392
; 	 OPTREX_lcd_write_address(0x01);	 //clear display
	ldi R16,1
	xcall _OPTREX_lcd_write_address
	.dbline 393
; 	 OPTREX_lcd_write_address(0x06);	 //increment address and shift cursor to right as writing to RAM
	ldi R16,6
	xcall _OPTREX_lcd_write_address
	.dbline 394
; 	 OPTREX_lcd_write_address(0x0C);	 //display on, no cursor, no blinking
	ldi R16,12
	xcall _OPTREX_lcd_write_address
	.dbline -2
L22:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e OPTREX_lcd_display _OPTREX_lcd_display fV
;          data2 -> R20,R21
;          data1 -> R22,R23
	.even
_OPTREX_lcd_display::
	xcall push_gset2
	movw R20,R18
	movw R22,R16
	.dbline -1
	.dbline 402
; }
; /**** THIS IS THE END OF THE INITIALIZATION SUBROUTINES *********/
; 
; /****************************************************************/
; /*	This is the section for the OPTREX display subroutines  */
; /****************************************************************/
; void OPTREX_lcd_display(char *data1,char *data2)
; {
	xjmp L25
L24:
	.dbline 405
	.dbline 406
	movw R30,R22
	ldd R16,z+0
	xcall _OPTREX_lcd_write_data
	.dbline 407
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 408
L25:
	.dbline 405
; 	// insert lcd_display here
; 	 
; 	 while (*data1) {
	movw R30,R22
	ldd R2,z+0
	tst R2
	brne L24
	.dbline 410
; 	 	 OPTREX_lcd_write_data(*data1);			  //write to DD RAM
; 		 ++data1;
; 		 }
; 		 
; 	 OPTREX_lcd_write_address(0xC0);				  //set cursor to 2nd line
	ldi R16,192
	xcall _OPTREX_lcd_write_address
	xjmp L28
L27:
	.dbline 412
	.dbline 413
	movw R30,R20
	ldd R16,z+0
	xcall _OPTREX_lcd_write_data
	.dbline 414
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 415
L28:
	.dbline 412
; 	 	 
; 	 while (*data2){
	movw R30,R20
	ldd R2,z+0
	tst R2
	brne L27
	.dbline 417
; 	 	 OPTREX_lcd_write_data(*data2);			  //write to DD RAM
; 		 ++data2;
; 		 }
; 		 	 
; 	 OPTREX_lcd_write_address(0x80);				  //return to original position
	ldi R16,128
	xcall _OPTREX_lcd_write_address
	.dbline -2
L23:
	xcall pop_gset2
	.dbline 0 ; func end
	ret
	.dbsym r data2 20 pc
	.dbsym r data1 22 pc
	.dbend
	.dbfunc e OPTREX_lcd_write_init _OPTREX_lcd_write_init fV
;           data -> R16
	.even
_OPTREX_lcd_write_init::
	.dbline -1
	.dbline 422
; }
; 	 
; /***************************************************************/
; void OPTREX_lcd_write_init(unsigned char data)
; {
	.dbline 425
;  // cannot check BF in this command
;  
;  	 PORTB = 0x00;	   // RS=0, R/W=0
	clr R2
	out 0x18,R2
	.dbline 427
; 	 
; 	 PORTA = data;	   //PORTA = data for lcd
	out 0x1b,R16
	.dbline 428
; 	 PORTB = 0x20;	   // E=1
	ldi R24,32
	out 0x18,R24
	.dbline 430
; 	 
; 	 _NOP();
	nop
	.dbline 431
; 	 _NOP();
	nop
	.dbline 433
; 	 
; 	 PORTB = 0x00;	   // E=0
	out 0x18,R2
	.dbline -2
L30:
	.dbline 0 ; func end
	ret
	.dbsym r data 16 c
	.dbend
	.dbfunc e OPTREX_lcd_write_address _OPTREX_lcd_write_address fV
;           data -> R20
	.even
_OPTREX_lcd_write_address::
	xcall push_gset1
	mov R20,R16
	.dbline -1
	.dbline 437
; }
; /***************************************************************/
; void OPTREX_lcd_write_address(unsigned char data)
; {
	.dbline 438
;  	 BusyFlag = OPTREX_busy_check();
	xcall _OPTREX_busy_check
	sts _BusyFlag,R16
	xjmp L33
L32:
	.dbline 440
	.dbline 441
	wdr
	.dbline 442
	xcall _OPTREX_busy_check
	sts _BusyFlag,R16
	.dbline 443
L33:
	.dbline 440
; 	 
; 	 while (BusyFlag == 1){
	lds R24,_BusyFlag
	cpi R24,1
	breq L32
	.dbline 445
; 	 	   WDR();
; 		   BusyFlag = OPTREX_busy_check();
; 		   }
; 		   	 
; 	 PORTB = 0x00;	   // RS=0, R/W=0
	clr R2
	out 0x18,R2
	.dbline 447
; 	 
; 	 PORTA = data;	   //PORTA = data for lcd
	out 0x1b,R20
	.dbline 449
; 	 
; 	 PORTB = 0x20;	   // E=1
	ldi R24,32
	out 0x18,R24
	.dbline 450
; 	 _NOP();
	nop
	.dbline 451
; 	 _NOP();
	nop
	.dbline 452
; 	 PORTB = 0x00;	   // E=0
	out 0x18,R2
	.dbline -2
L31:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbsym r data 20 c
	.dbend
	.dbfunc e OPTREX_lcd_write_data _OPTREX_lcd_write_data fV
;           data -> R20
	.even
_OPTREX_lcd_write_data::
	xcall push_gset1
	mov R20,R16
	.dbline -1
	.dbline 457
; 	    
; }
; /***************************************************************/
; void OPTREX_lcd_write_data(unsigned char data)
; {
	.dbline 458
;  	 BusyFlag = OPTREX_busy_check();
	xcall _OPTREX_busy_check
	sts _BusyFlag,R16
	xjmp L37
L36:
	.dbline 460
	.dbline 461
	wdr
	.dbline 462
	xcall _OPTREX_busy_check
	sts _BusyFlag,R16
	.dbline 463
L37:
	.dbline 460
	lds R24,_BusyFlag
	cpi R24,1
	breq L36
	.dbline 465
	tst R24
	brne L39
	.dbline 465
	.dbline 466
	ldi R24,128
	out 0x18,R24
	.dbline 468
	out 0x1b,R20
	.dbline 470
	ldi R24,160
	out 0x18,R24
	.dbline 471
	nop
	.dbline 472
	nop
	.dbline 473
	ldi R24,128
	out 0x18,R24
	.dbline 475
L39:
	.dbline -2
L35:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbsym r data 20 c
	.dbend
	.dbfunc e OPTREX_lcd_read _OPTREX_lcd_read fc
;           data -> R16
	.even
_OPTREX_lcd_read::
	.dbline -1
	.dbline 481
; 	 
; 	 while (BusyFlag == 1){
; 	 	   WDR();
; 		   BusyFlag = OPTREX_busy_check();
; 		   }
; 	 
;  	 if (BusyFlag == 0){
; 	 	PORTB = 0x80;	   // R/W=0,RS=1
; 		
; 		PORTA = data;	   //PORTA = data for lcd
; 
; 		PORTB = 0xA0;	   // E=1
; 	    _NOP();
; 		_NOP();	 
; 	    PORTB = 0x80;	   // E=0
;         
; 		}
; 
; }
; 
; /***************************************************************/
; unsigned char OPTREX_lcd_read(void)
; {
	.dbline 484
;  unsigned char data;
;  
;  	 PORTB = 0x40;	   // RS=0, R/W=1
	ldi R24,64
	out 0x18,R24
	.dbline 485
; 	 PORTB = 0x60;	   // E=1
	ldi R24,96
	out 0x18,R24
	.dbline 487
; 	 
; 	 data = PINA;	   // PINA = data from lcd
	in R16,0x19
	.dbline 489
; 	 
; 	 PORTB = 0x40;	   // E=0
	ldi R24,64
	out 0x18,R24
	.dbline 491
; 	 
; 	 return data;
	.dbline -2
L41:
	.dbline 0 ; func end
	ret
	.dbsym r data 16 c
	.dbend
	.dbfunc e OPTREX_busy_check _OPTREX_busy_check fc
;             BF -> R16
;              i -> R16
	.even
_OPTREX_busy_check::
	.dbline -1
	.dbline 495
; }
; /***************************************************************/
; unsigned char OPTREX_busy_check(void)
; {
	.dbline 498
;  unsigned char i, BF;
;  
;  	 DDRA = 0x00;		  // for pinA,7
	clr R2
	out 0x1a,R2
	.dbline 500
; 	 
; 	 PORTB = 0x40;	   	   // RS=0, R/W=1
	ldi R24,64
	out 0x18,R24
	.dbline 501
; 	 PORTB = 0x60;	   	   // E=1
	ldi R24,96
	out 0x18,R24
	.dbline 503
; 
; 	 _NOP();
	nop
	.dbline 504
; 	 _NOP();
	nop
	.dbline 505
; 	 i = PINA;		   	   // PINA = data from lcd including BF
	in R16,0x19
	.dbline 507
; 	 
; 	 PORTB = 0x40;	   	   // E=0
	ldi R24,64
	out 0x18,R24
	.dbline 509
; 	 
; 	 if ((i & 0x80) == 0)
	sbrc R16,7
	rjmp L43
	.dbline 510
; 	 	   BF = 0;
	clr R16
	xjmp L44
L43:
	.dbline 512
; 	 else
; 	 	   BF = 1;
	ldi R16,1
L44:
	.dbline 514
; 
; 	 DDRA = 0xFF;  	   	 //portA = outputs
	ldi R24,255
	out 0x1a,R24
	.dbline 516
; 	 
;  return BF;
	.dbline -2
L42:
	.dbline 0 ; func end
	ret
	.dbsym r BF 16 c
	.dbsym r i 16 c
	.dbend
	.dbfunc e UART0_transmit _UART0_transmit fV
;           data -> R16
	.even
_UART0_transmit::
	.dbline -1
	.dbline 525
; }
; /*** THIS IS THE END OF THE OPTREX LCD DISPLAY SUBROUTINES ******/
; 
; 
; /****************************************************************/
; /*	This is for the UART0					*/
; /****************************************************************/
; void UART0_transmit(unsigned char data)
; {
	.dbline 528
; 	 //if (data != 0){
; 	 /* wait for empty transmit buffer */
; 	 if (buffer_free0 == 0){	// then data has been refreshed
	lds R2,_buffer_free0
	tst R2
	brne L46
	.dbline 528
	.dbline 529
; 		if ((UCSR0A & 0x20) != 0){	  // UDRE0 is bit 5
	sbis 0xb,5
	rjmp L48
	.dbline 529
	.dbline 531
; 	 	   /* Put data into buffer and send it*/
; 		   UDR0 = data;
	out 0xc,R16
	.dbline 532
; 		   buffer_free0 = 1;	//data has been transmitted
	ldi R24,1
	sts _buffer_free0,R24
	.dbline 533
; 		   }
L48:
	.dbline 534
L46:
	.dbline -2
L45:
	.dbline 0 ; func end
	ret
	.dbsym r data 16 c
	.dbend
	.dbfunc e UART0_receive _UART0_receive fc
;          dummy -> R18
;              i -> R16
	.even
_UART0_receive::
	.dbline -1
	.dbline 538
; 	}
; }
; /****************************************************************/
; unsigned char UART0_receive(void)
; {
	.dbline 544
;  unsigned char i;
;  unsigned char dummy;
;  
; 	/* wait for data to be recieved */
; 	//while (! (UCSR0A & (1<<RXC0)))
; 	if ((UCSR0A & 0x80) != 0){	//RXC0 is bit 7
	sbis 0xb,7
	rjmp L51
	.dbline 544
	.dbline 546
; 		/* get and return received data from buffer */
; 		if ((UCSR0A & 0x1C) == 0){ //Checking for Parity, Framing and Buffer Errors
	in R24,0xb
	andi R24,28
	brne L53
	.dbline 546
	.dbline 547
; 		   i = UDR0;
	in R16,0xc
	.dbline 548
; 		   uart_received0 = 1;
	ldi R24,1
	sts _uart_received0,R24
	.dbline 549
; 		   }
	xjmp L54
L53:
	.dbline 551
; 		else
; 			dummy = UDR0;
	in R18,0xc
L54:
	.dbline 552
; 	}
L51:
	.dbline 553
;  return i;
	.dbline -2
L50:
	.dbline 0 ; func end
	ret
	.dbsym r dummy 18 c
	.dbsym r i 16 c
	.dbend
	.dbfunc e UART0_flush _UART0_flush fV
;          dummy -> R16
	.even
_UART0_flush::
	.dbline -1
	.dbline 557
; }
; /***************************************************************/
; void UART0_flush(void)
; {
	xjmp L57
L56:
	.dbline 562
	in R16,0xc
L57:
	.dbline 562
; 	 unsigned char dummy;
; 	 
; 	 /* if data is available in the receiver buffer empty it */
; 	 
; 	 while ((UCSR0A & 0x80) == 0) dummy = UDR0;		//RXC0 is bit 7
	sbis 0xb,7
	rjmp L56
	.dbline -2
L55:
	.dbline 0 ; func end
	ret
	.dbsym r dummy 16 c
	.dbend
