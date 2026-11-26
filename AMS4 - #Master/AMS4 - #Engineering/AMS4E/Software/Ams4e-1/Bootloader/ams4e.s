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
_test::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
	.dbsym e test _test c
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
	.byte 'T,49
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
	.byte 32,'D
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
	.blkb 2
	.area idata
	.byte 'I,'S
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
	.blkb 2
	.area idata
	.byte 'C,'O
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
	.blkb 2
	.area idata
	.byte 'N,'N
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
	.blkb 2
	.area idata
	.byte 'E,'C
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
	.blkb 2
	.area idata
	.byte 'T,'E
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
	.blkb 2
	.area idata
	.byte 'D,32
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
	.dbline 253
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
; unsigned char test=0;
; 
; char op_line1[] = {chW, chA, chR, chD, chB, chE, chC, chK, SPACE , chS, chY, chS, chT, chE, chM, chS, NULL};
; char op_line2[] = {SPACE, SPACE, SPACE, chA, chM, chS, NO8, SPACE, chT,  NO1, DOT, NO0, NO0, SPACE, SPACE, SPACE, NULL};
; char line1[] =    {chA, chu, chd, chi, cho, SPACE, SPACE, SPACE, SPACE , SPACE, chV, cho, chl, chu, chm, che, NULL};
; char line2[] =    {SPACE, SPACE, SPACE, chD, chI, chS, chC, chO, chN, chN, chE, chC, chT, chE, chD, SPACE, NULL};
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
; //void Bootloader(void);
; 
; void success(void);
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
; //#pragma text:bootloader
; extern void loader(void); 			//function declaration
; //#pragma text:text			
; 
; /****************************************************************/
; /*	This section for initialization and useful subroutines  	*/
; /****************************************************************/
; void wait_ms(int time)
; {
	xjmp L3
L2:
	.dbline 256
; 	int i;
; 	
; 	while(time){
	.dbline 257
; 	 		  for(i=0;i<100;i++)
	clr R20
	clr R21
L5:
	.dbline 258
	wdr
L6:
	.dbline 257
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 257
	cpi R20,100
	ldi R30,0
	cpc R21,R30
	brlt L5
	.dbline 260
	subi R16,1
	sbci R17,0
	.dbline 261
L3:
	.dbline 256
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
	.dbline 266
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
	.dbline 269
; 	int i;
; 	
; 	while(time){
	.dbline 270
; 	 		  for(i=0;i<=1;i++)
	clr R20
	clr R21
L13:
	.dbline 271
	wdr
L14:
	.dbline 270
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 270
	ldi R24,1
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brge L13
	.dbline 273
	subi R16,1
	sbci R17,0
	.dbline 274
L11:
	.dbline 269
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
	.dbline 279
; 			  	  WDR();		  // this loop equals one us
; 	 		  
; 			  --time;
; 			  }
; 			  
; }	 		
; /****************************************************************/
; void initialization(void)
; {
	.dbline 283
; 	 //call this routine to initialise all peripherals
; 	 //stop errant interrupts until set up
;  	 
; 	 CLI(); 	   			  //disable all interrupts
	cli
	.dbline 284
;  	 XDIV  = 0x00; 			  //xtal divider
	clr R2
	out 0x3c,R2
	.dbline 285
;  	 XMCRA = 0x00; 			  //external memory
	sts 109,R2
	.dbline 286
;  	 port_init();
	xcall _port_init
	.dbline 287
;  	 watchdog_init();
	xcall _watchdog_init
	.dbline 288
;  	 uart0_init();
	xcall _uart0_init
	.dbline 289
;  	 uart1_init();
	xcall _uart1_init
	.dbline 291
; 
;  	 MCUCR = 0x00;
	clr R2
	out 0x35,R2
	.dbline 292
; 	 MCUCSR = 0x00;	 		  //JTAG enabled
	out 0x34,R2
	.dbline 293
; 	 EICRA = 0x00; 	 		  //extended ext ints
	sts 106,R2
	.dbline 294
;  	 EICRB = 0x00; 	 		  //extended ext ints
	out 0x3a,R2
	.dbline 295
;  	 EIMSK = 0x00;
	out 0x39,R2
	.dbline 296
;  	 TIMSK = 0x00; 			  //timer interrupt sources
	out 0x37,R2
	.dbline 297
;  	 ETIMSK = 0x00; 		  //extended timer interrupt sources
	sts 125,R2
	.dbline 298
;  	 SEI();   				  //re-enable interrupts
	sei
	.dbline 302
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
	.dbline 310
; 	 
; 	 // now the OPTREX is initialized
; 	 
; }
; /****************************************************************/
; 
; void port_init(void)
; {
	.dbline 312
; 
;  PORTA = 0xFF;
	ldi R24,255
	out 0x1b,R24
	.dbline 313
;  DDRA  = 0x00;		//ALL OUTPUTS
	clr R2
	out 0x1a,R2
	.dbline 314
;  PORTB = 0xFF;
	out 0x18,R24
	.dbline 315
;  DDRB  = 0xFF;		//ALL INPUTS
	out 0x17,R24
	.dbline 316
;  PORTC = 0xFF; 		//m103 output only
	out 0x15,R24
	.dbline 317
;  DDRC  = 0x00;
	out 0x14,R2
	.dbline 318
;  PORTD = 0xFF;		
	out 0x12,R24
	.dbline 319
;  DDRD  = 0x04;		//RX0 is bit 2
	ldi R24,4
	out 0x11,R24
	.dbline 320
;  PORTE = 0xFF;
	ldi R24,255
	out 0x3,R24
	.dbline 321
;  DDRE  = 0x01;		//RX1 is bit 0
	ldi R24,1
	out 0x2,R24
	.dbline 322
;  PORTF = 0xFF;
	ldi R24,255
	sts 98,R24
	.dbline 323
;  DDRF  = 0xFF;
	sts 97,R24
	.dbline 324
;  PORTG = 0x1F;
	ldi R24,31
	sts 101,R24
	.dbline 325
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
	.dbline 334
;  
; }
; 
; /****************************************************************/
; //Watchdog initialisation
; // prescale: 16K cycles
; 
; void watchdog_init(void)
; {
	.dbline 335
;  	 WDR(); 				//this prevents a timeout on enabling
	wdr
	.dbline 336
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
	.dbline 346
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
	.dbline 347
;  UCSR0B = 0x00; //disable while setting baud rate
	clr R2
	out 0xa,R2
	.dbline 348
;  UCSR0A = 0x00;
	out 0xb,R2
	.dbline 349
;  UCSR0C = 0x06;
	ldi R24,6
	sts 149,R24
	.dbline 350
;  UBRR0L = 0x1F; //set baud rate lo
	ldi R24,31
	out 0x9,R24
	.dbline 351
;  UBRR0H = 0x00; //set baud rate hi
	sts 144,R2
	.dbline 352
;  UCSR0B = 0x18;
	ldi R24,24
	out 0xa,R24
	.dbline 354
; 
;  PORTF |= 0x08; //set U2 to be TX
	lds R24,98
	ori R24,8
	sts 98,R24
	.dbline 355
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
	.dbline 367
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
	.dbline 368
;  UCSR1B = 0x00; //disable while setting baud rate
	clr R2
	sts 154,R2
	.dbline 369
;  UCSR1A = 0x00;
	sts 155,R2
	.dbline 370
;  UCSR1C = 0x06;
	ldi R24,6
	sts 157,R24
	.dbline 371
;  UBRR1L = 0x1F; //set baud rate lo
	ldi R24,31
	sts 153,R24
	.dbline 372
;  UBRR1H = 0x00; //set baud rate hi
	sts 152,R2
	.dbline 373
;  UCSR1B = 0x18;
	ldi R24,24
	sts 154,R24
	.dbline 375
;  
;  PORTF |= 0x02; //set U4 to be TX
	lds R24,98
	ori R24,2
	sts 98,R24
	.dbline 376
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
	.dbline 381
;  
; }
; /****************************************************************/
; void OPTREX_lcd_initialization(void)
; {
	.dbline 382
; 	 DDRA  = 0x00;		//ALL OUTPUTS
	clr R2
	out 0x1a,R2
	.dbline 384
; 	 //DDRA  = 0xFF;		//ALL OUTPUTS
; 	 PORTB &= ~0x10;	// allow for the display backlight
	cbi 0x18,4
	.dbline 387
; 	 
;  	 // wait 15 ms
; 	 wait_ms(25);
	ldi R16,25
	ldi R17,0
	xcall _wait_ms
	.dbline 389
; 	 // Function set command RS=0, R/W=0, data=001110xx
; 	 OPTREX_lcd_write_init(0x38);	 //DL=1, N=1, F=0
	ldi R16,56
	xcall _OPTREX_lcd_write_init
	.dbline 391
; 	 // wait 4.1 ms
; 	 wait_ms(25);
	ldi R16,25
	ldi R17,0
	xcall _wait_ms
	.dbline 393
; 	 // Function set command RS=0, R/W=0, data=001110xx
; 	 OPTREX_lcd_write_init(0x38);	 //DL=1, N=1, F=0
	ldi R16,56
	xcall _OPTREX_lcd_write_init
	.dbline 395
; 	 // wait 100us
; 	 wait_ms(25);
	ldi R16,25
	ldi R17,0
	xcall _wait_ms
	.dbline 397
; 	 // Function set command RS=0, R/W=0, data=001110xx
; 	 OPTREX_lcd_write_init(0x38); 	 //DL=1, N=1, F=0
	ldi R16,56
	xcall _OPTREX_lcd_write_init
	.dbline 398
; 	 OPTREX_lcd_write_address(0x38);	 //DL=1, N=1, F=0
	ldi R16,56
	xcall _OPTREX_lcd_write_address
	.dbline 399
; 	 OPTREX_lcd_write_address(0x08);	 //display off
	ldi R16,8
	xcall _OPTREX_lcd_write_address
	.dbline 400
; 	 OPTREX_lcd_write_address(0x01);	 //clear display
	ldi R16,1
	xcall _OPTREX_lcd_write_address
	.dbline 401
; 	 OPTREX_lcd_write_address(0x06);	 //increment address and shift cursor to right as writing to RAM
	ldi R16,6
	xcall _OPTREX_lcd_write_address
	.dbline 402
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
	.dbline 410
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
	.dbline 413
	.dbline 414
	movw R30,R22
	ldd R16,z+0
	xcall _OPTREX_lcd_write_data
	.dbline 415
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 416
L25:
	.dbline 413
; 	// insert lcd_display here
; 	 
; 	 while (*data1) {
	movw R30,R22
	ldd R2,z+0
	tst R2
	brne L24
	.dbline 418
; 	 	 OPTREX_lcd_write_data(*data1);			  //write to DD RAM
; 		 ++data1;
; 		 }
; 		 
; 	 OPTREX_lcd_write_address(0xC0);				  //set cursor to 2nd line
	ldi R16,192
	xcall _OPTREX_lcd_write_address
	xjmp L28
L27:
	.dbline 420
	.dbline 421
	movw R30,R20
	ldd R16,z+0
	xcall _OPTREX_lcd_write_data
	.dbline 422
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 423
L28:
	.dbline 420
; 	 	 
; 	 while (*data2){
	movw R30,R20
	ldd R2,z+0
	tst R2
	brne L27
	.dbline 425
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
	.dbline 430
; }
; 	 
; /***************************************************************/
; void OPTREX_lcd_write_init(unsigned char data)
; {
	.dbline 433
;  // cannot check BF in this command
;  
;  	 PORTB = 0x00;	   // RS=0, R/W=0
	clr R2
	out 0x18,R2
	.dbline 435
; 	 
; 	 PORTA = data;	   //PORTA = data for lcd
	out 0x1b,R16
	.dbline 436
; 	 PORTB = 0x20;	   // E=1
	ldi R24,32
	out 0x18,R24
	.dbline 438
; 	 
; 	 _NOP();
	nop
	.dbline 439
; 	 _NOP();
	nop
	.dbline 441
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
	.dbline 445
; }
; /***************************************************************/
; void OPTREX_lcd_write_address(unsigned char data)
; {
	.dbline 446
;  	 BusyFlag = OPTREX_busy_check();
	xcall _OPTREX_busy_check
	sts _BusyFlag,R16
	xjmp L33
L32:
	.dbline 448
	.dbline 449
	wdr
	.dbline 450
	xcall _OPTREX_busy_check
	sts _BusyFlag,R16
	.dbline 451
L33:
	.dbline 448
; 	 
; 	 while (BusyFlag == 1){
	lds R24,_BusyFlag
	cpi R24,1
	breq L32
	.dbline 453
; 	 	   WDR();
; 		   BusyFlag = OPTREX_busy_check();
; 		   }
; 		   	 
; 	 PORTB = 0x00;	   // RS=0, R/W=0
	clr R2
	out 0x18,R2
	.dbline 455
; 	 
; 	 PORTA = data;	   //PORTA = data for lcd
	out 0x1b,R20
	.dbline 457
; 	 
; 	 PORTB = 0x20;	   // E=1
	ldi R24,32
	out 0x18,R24
	.dbline 458
; 	 _NOP();
	nop
	.dbline 459
; 	 _NOP();
	nop
	.dbline 460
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
	.dbline 465
; 	    
; }
; /***************************************************************/
; void OPTREX_lcd_write_data(unsigned char data)
; {
	.dbline 466
;  	 BusyFlag = OPTREX_busy_check();
	xcall _OPTREX_busy_check
	sts _BusyFlag,R16
	xjmp L37
L36:
	.dbline 468
	.dbline 469
	wdr
	.dbline 470
	xcall _OPTREX_busy_check
	sts _BusyFlag,R16
	.dbline 471
L37:
	.dbline 468
	lds R24,_BusyFlag
	cpi R24,1
	breq L36
	.dbline 473
	tst R24
	brne L39
	.dbline 473
	.dbline 474
	ldi R24,128
	out 0x18,R24
	.dbline 476
	out 0x1b,R20
	.dbline 478
	ldi R24,160
	out 0x18,R24
	.dbline 479
	nop
	.dbline 480
	nop
	.dbline 481
	ldi R24,128
	out 0x18,R24
	.dbline 483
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
	.dbline 489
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
	.dbline 492
;  unsigned char data;
;  
;  	 PORTB = 0x40;	   // RS=0, R/W=1
	ldi R24,64
	out 0x18,R24
	.dbline 493
; 	 PORTB = 0x60;	   // E=1
	ldi R24,96
	out 0x18,R24
	.dbline 495
; 	 
; 	 data = PINA;	   // PINA = data from lcd
	in R16,0x19
	.dbline 497
; 	 
; 	 PORTB = 0x40;	   // E=0
	ldi R24,64
	out 0x18,R24
	.dbline 499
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
	.dbline 503
; }
; /***************************************************************/
; unsigned char OPTREX_busy_check(void)
; {
	.dbline 506
;  unsigned char i, BF;
;  
;  	 DDRA = 0x00;		  // for pinA,7
	clr R2
	out 0x1a,R2
	.dbline 508
; 	 
; 	 PORTB = 0x40;	   	   // RS=0, R/W=1
	ldi R24,64
	out 0x18,R24
	.dbline 509
; 	 PORTB = 0x60;	   	   // E=1
	ldi R24,96
	out 0x18,R24
	.dbline 511
; 
; 	 _NOP();
	nop
	.dbline 512
; 	 _NOP();
	nop
	.dbline 513
; 	 i = PINA;		   	   // PINA = data from lcd including BF
	in R16,0x19
	.dbline 515
; 	 
; 	 PORTB = 0x40;	   	   // E=0
	ldi R24,64
	out 0x18,R24
	.dbline 517
; 	 
; 	 if ((i & 0x80) == 0)
	sbrc R16,7
	rjmp L43
	.dbline 518
; 	 	   BF = 0;
	clr R16
	xjmp L44
L43:
	.dbline 520
; 	 else
; 	 	   BF = 1;
	ldi R16,1
L44:
	.dbline 522
; 
; 	 DDRA = 0xFF;  	   	 //portA = outputs
	ldi R24,255
	out 0x1a,R24
	.dbline 524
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
	.dbline 533
; }
; /*** THIS IS THE END OF THE OPTREX LCD DISPLAY SUBROUTINES ******/
; 
; 
; /****************************************************************/
; /*	This is for the UART0					*/
; /****************************************************************/
; void UART0_transmit(unsigned char data)
; {
	.dbline 536
; 	 //if (data != 0){
; 	 /* wait for empty transmit buffer */
; 	 if (buffer_free0 == 0){	// then data has been refreshed
	lds R2,_buffer_free0
	tst R2
	brne L46
	.dbline 536
	.dbline 537
; 		if ((UCSR0A & 0x20) != 0){	  // UDRE0 is bit 5
	sbis 0xb,5
	rjmp L48
	.dbline 537
	.dbline 539
; 	 	   /* Put data into buffer and send it*/
; 		   UDR0 = data;
	out 0xc,R16
	.dbline 540
; 		   buffer_free0 = 1;	//data has been transmitted
	ldi R24,1
	sts _buffer_free0,R24
	.dbline 541
; 		   }
L48:
	.dbline 542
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
	.dbline 546
; 	}
; }
; /****************************************************************/
; unsigned char UART0_receive(void)
; {
	.dbline 552
;  unsigned char i;
;  unsigned char dummy;
;  
; 	/* wait for data to be recieved */
; 	//while (! (UCSR0A & (1<<RXC0)))
; 	if ((UCSR0A & 0x80) != 0){	//RXC0 is bit 7
	sbis 0xb,7
	rjmp L51
	.dbline 552
	.dbline 554
; 		/* get and return received data from buffer */
; 		if ((UCSR0A & 0x1C) == 0){ //Checking for Parity, Framing and Buffer Errors
	in R24,0xb
	andi R24,28
	brne L53
	.dbline 554
	.dbline 555
; 		   i = UDR0;
	in R16,0xc
	.dbline 556
; 		   uart_received0 = 1;
	ldi R24,1
	sts _uart_received0,R24
	.dbline 557
; 		   }
	xjmp L54
L53:
	.dbline 559
; 		else
; 			dummy = UDR0;
	in R18,0xc
L54:
	.dbline 560
; 	}
L51:
	.dbline 561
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
	.dbline 565
; }
; /***************************************************************/
; void UART0_flush(void)
; {
	xjmp L57
L56:
	.dbline 570
	in R16,0xc
L57:
	.dbline 570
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
	.dbfunc e Bootloader _Bootloader fV
	.even
_Bootloader::
	.dbline -1
	.dbline 575
; 	 	 
; }
; /***************************************************************/
; void Bootloader(void)
; {
	.dbline 576
;  test =1;
	ldi R24,1
	sts _test,R24
	.dbline -2
L59:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e UART0_translate _UART0_translate fc
;      uartvalid -> R20
;              i -> R10,R11
	.even
_UART0_translate::
	xcall push_gset3
	.dbline -1
	.dbline 582
;  
; }
; 
; /***************************************************************/
; unsigned char UART0_translate(void)
; {
	.dbline 586
;  int i;
;  unsigned char uartvalid;
;  
;  if (uart_received0 == 1){
	lds R24,_uart_received0
	cpi R24,1
	breq X6
	xjmp L61
X6:
	.dbline 586
	.dbline 587
;  	if (uart_data0 == 0x50)
	lds R24,_uart_data0
	cpi R24,80
	brne L63
	.dbline 588
;  	   Bootloader();
	xcall _Bootloader
L63:
	.dbline 592
; 	   
;  	//*(line2 + Com_Offset) = 0x43;	// if com is occurring place a C
; 	//*(line2 + Com_Offset + 1) = 0x20;	// if com is occurring place a <sp>
; 	uartvalid = 1;					// data received is valid
	ldi R20,1
	.dbline 593
; 	uart_received0 = 0;				// reset uart received flag
	clr R2
	sts _uart_received0,R2
	.dbline 594
;     com_counter0 = 0;				// reset the no com counter
	clr R3
	sts _com_counter0+1,R3
	sts _com_counter0,R2
	.dbline 598
; 	   
;  	//if ((uart_data0 & 0x01) == 1){
; 
; 	for (i=0;i<N;i++)
	clr R10
	clr R11
L65:
	.dbline 599
	ldi R24,<_line3
	ldi R25,>_line3
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldi R24,32
	std z+0,R24
L66:
	.dbline 598
	movw R24,R10
	adiw R24,1
	movw R10,R24
	.dbline 598
	cpi R24,17
	ldi R30,0
	cpc R25,R30
	brlt L65
	.dbline 601
; 		*(line3 + i) = 0x20;			//clear line3
; 
; 		PCM = 1;  	   					//in preparation for changing data
	ldi R24,1
	sts _PCM,R24
	.dbline 603
; 		
; 	switch(uart_data0 & 0x70){
	lds R22,_uart_data0
	clr R23
	andi R22,112
	andi R23,0
	cpi R22,64
	ldi R30,0
	cpc R23,R30
	brne X7
	xjmp L82
X7:
	ldi R24,64
	ldi R25,0
	cp R24,R22
	cpc R25,R23
	brlt L116
L115:
	cpi R22,0
	cpc R22,R23
	breq L72
X2:
	xjmp L69
L116:
	cpi R22,80
	ldi R30,0
	cpc R23,R30
	brne X8
	xjmp L89
X8:
	cpi R22,80
	ldi R30,0
	cpc R23,R30
	brge X9
	xjmp L69
X9:
L117:
	cpi R22,96
	ldi R30,0
	cpc R23,R30
	breq L75
	xjmp L69
X3:
	.dbline 603
L72:
	.dbline 605
; 	   case 0:			 
; 	   	  *(line3 + 4) = 0x44; //D
	ldi R24,68
	sts _line3+4,R24
	.dbline 606
; 		  *(line3 + 5) = 0x44; //D
	sts _line3+5,R24
	.dbline 607
; 		  dolbydigital = 1;	   //in dolby digital mode
	ldi R24,1
	sts _dolbydigital,R24
	.dbline 608
; 		  dolbye = 0;  	 	   //not in dolby e mode
	clr R2
	sts _dolbye,R2
	.dbline 609
; 		  break;
	xjmp L70
L75:
	.dbline 611
; 	   case 0x60:
; 		  *(line3 + 1) = 0x44; //D
	ldi R24,68
	sts _line3+1,R24
	.dbline 612
; 		  *(line3 + 2) = 0x4F; //O
	ldi R24,79
	sts _line3+2,R24
	.dbline 613
; 		  *(line3 + 3) = 0x4C; //L
	ldi R24,76
	sts _line3+3,R24
	.dbline 614
; 		  *(line3 + 4) = 0x42; //B
	ldi R24,66
	sts _line3+4,R24
	.dbline 615
; 		  *(line3 + 5) = 0x59; //Y
	ldi R24,89
	sts _line3+5,R24
	.dbline 616
; 		  *(line3 + 7) = 0x45; //E
	ldi R24,69
	sts _line3+7,R24
	.dbline 617
; 		  dolbydigital = 0;	   //not in dolby digital mode
	clr R2
	sts _dolbydigital,R2
	.dbline 618
; 		  dolbye = 1;  	 	   //in dolby e mode
	ldi R24,1
	sts _dolbye,R24
	.dbline 619
; 		  break;
	xjmp L70
L82:
	.dbline 621
; 	   case 0x40:
; 		  *(line3 + 1) = 0x44; //D
	ldi R24,68
	sts _line3+1,R24
	.dbline 622
; 		  *(line3 + 2) = 0x4F; //O
	ldi R24,79
	sts _line3+2,R24
	.dbline 623
; 		  *(line3 + 3) = 0x4C; //L
	ldi R24,76
	sts _line3+3,R24
	.dbline 624
; 		  *(line3 + 4) = 0x42; //B
	ldi R24,66
	sts _line3+4,R24
	.dbline 625
; 		  *(line3 + 5) = 0x59; //Y
	ldi R24,89
	sts _line3+5,R24
	.dbline 626
; 		  *(line3 + 7) = 0x45; //E
	ldi R24,69
	sts _line3+7,R24
	.dbline 627
; 		  dolbydigital = 0;	   //not in dolby digital mode
	clr R2
	sts _dolbydigital,R2
	.dbline 628
; 		  dolbye = 1;  	 	   //in dolby e mode
	ldi R24,1
	sts _dolbye,R24
	.dbline 629
; 		  break;
	xjmp L70
L89:
	.dbline 631
; 		case 0x50:
; 		  *(line3 + 1) = 0x44; //D
	ldi R24,68
	sts _line3+1,R24
	.dbline 632
; 		  *(line3 + 2) = 0x4F; //O
	ldi R24,79
	sts _line3+2,R24
	.dbline 633
; 		  *(line3 + 3) = 0x4C; //L
	ldi R24,76
	sts _line3+3,R24
	.dbline 634
; 		  *(line3 + 4) = 0x42; //B
	ldi R24,66
	sts _line3+4,R24
	.dbline 635
; 		  *(line3 + 5) = 0x59; //Y
	ldi R24,89
	sts _line3+5,R24
	.dbline 636
; 		  *(line3 + 7) = 0x45; //E
	ldi R24,69
	sts _line3+7,R24
	.dbline 637
; 		  dolbydigital = 0;	   //in dolby digital mode
	clr R2
	sts _dolbydigital,R2
	.dbline 638
; 		  dolbye = 1;  	 	   //not in dolby e mode
	ldi R24,1
	sts _dolbye,R24
	.dbline 639
; 		  break;
	xjmp L70
L69:
	.dbline 641
; 		default:
; 		  if ((uart_data0 & 0x01) == 0){
	lds R2,_uart_data0
	sbrc R2,0
	rjmp L96
	.dbline 641
	.dbline 642
; 		   	   *(line3 + 4) = 0x4E; //N
	ldi R24,78
	sts _line3+4,R24
	.dbline 643
; 		  	   *(line3 + 5) = 0x4F; //O
	ldi R24,79
	sts _line3+5,R24
	.dbline 644
; 		  	   *(line3 + 7) = 0x4C; //L
	ldi R24,76
	sts _line3+7,R24
	.dbline 645
; 		  	   *(line3 + 8) = 0x4F; //O
	ldi R24,79
	sts _line3+8,R24
	.dbline 646
; 		  	   *(line3 + 9) = 0x43; //C
	ldi R24,67
	sts _line3+9,R24
	.dbline 647
; 			   *(line3 + 10) = 0x4B; //K
	ldi R24,75
	sts _line3+10,R24
	.dbline 649
; 		  	   
; 			   if (dolbydigital || dolbye || (!NO_LOCK))	  //only refresh display if new data
	lds R2,_dolbydigital
	tst R2
	brne L107
	lds R2,_dolbye
	tst R2
	brne L107
	lds R2,_NO_LOCK
	tst R2
	brne L104
L107:
	.dbline 650
; 		  	   	  OPTREX_lcd_display(line3,line2); //display PCM
	ldi R18,<_line2
	ldi R19,>_line2
	ldi R16,<_line3
	ldi R17,>_line3
	xcall _OPTREX_lcd_display
L104:
	.dbline 652
; 
; 			   dolbydigital = 0;	   			   //not in dolby digital mode
	clr R2
	sts _dolbydigital,R2
	.dbline 653
; 		  	   dolbye = 0;  	 	   			   //not in dolby e mode
	sts _dolbye,R2
	.dbline 654
; 		  	   dolbydigital_display = 0;		   //not displaying DD 3/2L mode
	sts _dolbydigital_display,R2
	.dbline 655
; 		  	   dolbye_display = 0;	   			   //not displaying dolby e
	sts _dolbye_display,R2
	.dbline 656
; 		  	   PCM = 0;	 	  					   //used for updating DOLBY screens once locked after
	sts _PCM,R2
	.dbline 657
; 			   NO_LOCK = 1;						   //in NO LOCK status
	ldi R24,1
	sts _NO_LOCK,R24
	.dbline 658
; 			   }
	xjmp L97
L96:
	.dbline 659
; 		  else{
	.dbline 660
; 		  	   *(line3 + 7) = 0x50; //P
	ldi R24,80
	sts _line3+7,R24
	.dbline 661
; 		  	   *(line3 + 8) = 0x43; //C
	ldi R24,67
	sts _line3+8,R24
	.dbline 662
; 		  	   *(line3 + 9) = 0x4D; //M
	ldi R24,77
	sts _line3+9,R24
	.dbline 664
; 	   	 
; 		   	   if (dolbydigital || dolbye || NO_LOCK)	  //only refresh display if new data
	lds R2,_dolbydigital
	tst R2
	brne L114
	lds R2,_dolbye
	tst R2
	brne L114
	lds R2,_NO_LOCK
	tst R2
	breq L111
L114:
	.dbline 665
; 		  	   	  OPTREX_lcd_display(line3,line2); //display PCM
	ldi R18,<_line2
	ldi R19,>_line2
	ldi R16,<_line3
	ldi R17,>_line3
	xcall _OPTREX_lcd_display
L111:
	.dbline 667
; 
; 		  		dolbydigital = 0;	   //not in dolby digital mode
	clr R2
	sts _dolbydigital,R2
	.dbline 668
; 		  		dolbye = 0;  	 	   //not in dolby e mode
	sts _dolbye,R2
	.dbline 669
; 		  		dolbydigital_display = 0;	//not displaying DD 3/2L mode
	sts _dolbydigital_display,R2
	.dbline 670
; 		  		dolbye_display = 0;	   	//not displaying dolby e
	sts _dolbye_display,R2
	.dbline 671
; 		  		PCM = 0;		   			//now in PCM status
	sts _PCM,R2
	.dbline 672
; 				NO_LOCK = 0;	   			//was previously in no lock status
	sts _NO_LOCK,R2
	.dbline 673
; 				}
L97:
	.dbline 674
; 			}	
L70:
	.dbline 675
	lds R22,_uart_data0
	clr R23
	andi R22,14
	andi R23,0
	cpi R22,0
	cpc R22,R23
	breq L121
X4:
	cpi R22,2
	ldi R30,0
	cpc R23,R30
	brne X10
	xjmp L137
X10:
	cpi R22,4
	ldi R30,0
	cpc R23,R30
	brne X11
	xjmp L154
X11:
	cpi R22,6
	ldi R30,0
	cpc R23,R30
	brne X12
	xjmp L173
X12:
	cpi R22,8
	ldi R30,0
	cpc R23,R30
	brne X13
	xjmp L188
X13:
	cpi R22,10
	ldi R30,0
	cpc R23,R30
	brne X14
	xjmp L203
X14:
	cpi R22,12
	ldi R30,0
	cpc R23,R30
	brne X15
	xjmp L218
X15:
	xjmp L118
X5:
	.dbline 675
; 	switch(uart_data0 & 0x0E){
L121:
	.dbline 677
; 	   	case 0:			 
; 	   	  if (dolbydigital && PCM){
	lds R2,_dolbydigital
	tst R2
	breq L122
	lds R2,_PCM
	tst R2
	breq L122
	.dbline 677
	.dbline 678
; 		  	 *(line3 + 7) = 0x33; //3
	ldi R24,51
	sts _line3+7,R24
	.dbline 679
; 		  	 *(line3 + 8) = 0x2F; ///
	ldi R24,47
	sts _line3+8,R24
	.dbline 680
; 			 *(line3 + 9) = 0x32; //2
	ldi R24,50
	sts _line3+9,R24
	.dbline 681
; 		  	 *(line3 + 10) = 0x4C; //L
	ldi R24,76
	sts _line3+10,R24
	.dbline 682
; 			 NO_LOCK = 0;	   			//was previously in no lock status
	clr R2
	sts _NO_LOCK,R2
	.dbline 683
; 			 if (dolbydigital_display != 1){  //only refresh display if new data
	lds R24,_dolbydigital_display
	cpi R24,1
	breq L128
	.dbline 683
	.dbline 684
; 			  	OPTREX_lcd_display(line3,line2);
	ldi R18,<_line2
	ldi R19,>_line2
	ldi R16,<_line3
	ldi R17,>_line3
	xcall _OPTREX_lcd_display
	.dbline 685
; 		  		dolbydigital_display = 1;		//display DD 3/2L mode
	ldi R24,1
	sts _dolbydigital_display,R24
	.dbline 686
; 				dolbye_display = 0;	   			//not displaying dolby e
	clr R2
	sts _dolbye_display,R2
	.dbline 687
; 				}
L128:
	.dbline 688
; 			 }
L122:
	.dbline 689
; 		  if (dolbye && PCM){
	lds R2,_dolbye
	tst R2
	brne X16
	xjmp L62
X16:
	lds R2,_PCM
	tst R2
	brne X17
	xjmp L62
X17:
	.dbline 689
	.dbline 690
; 		  	 *(line3 + 11) = 0x35; //5
	ldi R24,53
	sts _line3+11,R24
	.dbline 691
; 		  	 *(line3 + 12) = 0x2E; //.
	ldi R24,46
	sts _line3+12,R24
	.dbline 692
; 			 *(line3 + 13) = 0x31; //1
	ldi R24,49
	sts _line3+13,R24
	.dbline 693
; 		  	 NO_LOCK = 0;	   			//was previously in no lock status
	clr R2
	sts _NO_LOCK,R2
	.dbline 694
; 			 if (dolbye_display != 1){			//only refresh display if new data
	lds R24,_dolbye_display
	cpi R24,1
	brne X18
	xjmp L62
X18:
	.dbline 694
	.dbline 695
; 			  	OPTREX_lcd_display(line3,line2);
	ldi R18,<_line2
	ldi R19,>_line2
	ldi R16,<_line3
	ldi R17,>_line3
	xcall _OPTREX_lcd_display
	.dbline 696
; 		  		dolbye_display = 1;				//display dolby e 5.1
	ldi R24,1
	sts _dolbye_display,R24
	.dbline 697
; 				dolbydigital_display = 0;		//not displaying DD
	clr R2
	sts _dolbydigital_display,R2
	.dbline 698
; 				}
	.dbline 699
; 			}
	.dbline 700
; 		  break;
	xjmp L62
L137:
	.dbline 702
; 	    case 0x02:
; 		  if (dolbydigital && PCM){
	lds R2,_dolbydigital
	tst R2
	breq L138
	lds R2,_PCM
	tst R2
	breq L138
	.dbline 702
	.dbline 703
; 		  	 *(line3 + 7) = 0x33; //3
	ldi R24,51
	sts _line3+7,R24
	.dbline 704
; 		  	 *(line3 + 8) = 0x2F; ///
	ldi R24,47
	sts _line3+8,R24
	.dbline 705
; 			 *(line3 + 9) = 0x32; //2
	ldi R24,50
	sts _line3+9,R24
	.dbline 706
; 		  	 NO_LOCK = 0;	   			//was previously in no lock status
	clr R2
	sts _NO_LOCK,R2
	.dbline 707
; 			 if (dolbydigital_display != 2){	//only refresh display if new data
	lds R24,_dolbydigital_display
	cpi R24,2
	breq L143
	.dbline 707
	.dbline 708
; 			 	OPTREX_lcd_display(line3,line2);
	ldi R18,<_line2
	ldi R19,>_line2
	ldi R16,<_line3
	ldi R17,>_line3
	xcall _OPTREX_lcd_display
	.dbline 709
; 		  		dolbydigital_display = 2;		//display DD 3/2 mode
	ldi R24,2
	sts _dolbydigital_display,R24
	.dbline 710
; 				dolbye_display = 0;	   			//not displaying dolby e
	clr R2
	sts _dolbye_display,R2
	.dbline 711
; 				}
L143:
	.dbline 712
; 			 }
L138:
	.dbline 713
; 		  if (dolbye && PCM){
	lds R2,_dolbye
	tst R2
	brne X19
	xjmp L62
X19:
	lds R2,_PCM
	tst R2
	brne X20
	xjmp L62
X20:
	.dbline 713
	.dbline 714
; 		  	 *(line3 + 9) = 0x35; //5
	ldi R24,53
	sts _line3+9,R24
	.dbline 715
; 		  	 *(line3 + 10) = 0x2E; //.
	ldi R24,46
	sts _line3+10,R24
	.dbline 716
; 			 *(line3 + 11) = 0x31; //1
	ldi R24,49
	sts _line3+11,R24
	.dbline 717
; 		  	 *(line3 + 12) = 0x2B; //+
	ldi R24,43
	sts _line3+12,R24
	.dbline 718
; 			 *(line3 + 13) = 0x32; //2
	ldi R24,50
	sts _line3+13,R24
	.dbline 719
; 			 NO_LOCK = 0;	   			//was previously in no lock status
	clr R2
	sts _NO_LOCK,R2
	.dbline 720
; 			 if (dolbye_display != 2){			//only refresh display if new data
	lds R24,_dolbye_display
	cpi R24,2
	brne X21
	xjmp L62
X21:
	.dbline 720
	.dbline 721
; 			  	OPTREX_lcd_display(line3,line2);
	ldi R18,<_line2
	ldi R19,>_line2
	ldi R16,<_line3
	ldi R17,>_line3
	xcall _OPTREX_lcd_display
	.dbline 722
; 		  		dolbye_display = 2;				//display dolby e 5.1+2
	ldi R24,2
	sts _dolbye_display,R24
	.dbline 723
; 				dolbydigital_display = 0;		//not displaying DD
	clr R2
	sts _dolbydigital_display,R2
	.dbline 724
; 				}
	.dbline 725
; 			}
	.dbline 726
; 		  break;
	xjmp L62
L154:
	.dbline 728
; 		case 0x04:
; 		  if (dolbydigital && PCM){
	lds R2,_dolbydigital
	tst R2
	breq L155
	lds R2,_PCM
	tst R2
	breq L155
	.dbline 728
	.dbline 729
; 		  	 *(line3 + 7) = 0x33; //3
	ldi R24,51
	sts _line3+7,R24
	.dbline 730
; 		  	 *(line3 + 8) = 0x2F; ///
	ldi R24,47
	sts _line3+8,R24
	.dbline 731
; 			 *(line3 + 9) = 0x31; //1
	ldi R24,49
	sts _line3+9,R24
	.dbline 732
; 		  	 NO_LOCK = 0;	   			//was previously in no lock status
	clr R2
	sts _NO_LOCK,R2
	.dbline 733
; 			 if (dolbydigital_display != 3){	//only refresh display if new data
	lds R24,_dolbydigital_display
	cpi R24,3
	breq L160
	.dbline 733
	.dbline 734
; 			  	OPTREX_lcd_display(line3,line2);
	ldi R18,<_line2
	ldi R19,>_line2
	ldi R16,<_line3
	ldi R17,>_line3
	xcall _OPTREX_lcd_display
	.dbline 735
; 		  		dolbydigital_display = 3;		//display DD 3/1 mode
	ldi R24,3
	sts _dolbydigital_display,R24
	.dbline 736
; 				dolbye_display = 0;	   			//not displaying dolby e
	clr R2
	sts _dolbye_display,R2
	.dbline 737
; 				}
L160:
	.dbline 738
; 			 }
L155:
	.dbline 739
; 		  if (dolbye && PCM){
	lds R2,_dolbye
	tst R2
	brne X22
	xjmp L62
X22:
	lds R2,_PCM
	tst R2
	brne X23
	xjmp L62
X23:
	.dbline 739
	.dbline 740
; 		  	 *(line3 + 9) = 0x35; //5
	ldi R24,53
	sts _line3+9,R24
	.dbline 741
; 		  	 *(line3 + 10) = 0x2E; //.
	ldi R24,46
	sts _line3+10,R24
	.dbline 742
; 			 *(line3 + 11) = 0x31; //1
	ldi R24,49
	sts _line3+11,R24
	.dbline 743
; 		  	 *(line3 + 12) = 0x2B; //+
	ldi R24,43
	sts _line3+12,R24
	.dbline 744
; 			 *(line3 + 13) = 0x31; //1
	ldi R24,49
	sts _line3+13,R24
	.dbline 745
; 			 *(line3 + 14) = 0x2B; //+
	ldi R24,43
	sts _line3+14,R24
	.dbline 746
; 			 *(line3 + 15) = 0x31; //1
	ldi R24,49
	sts _line3+15,R24
	.dbline 747
; 		  	 NO_LOCK = 0;	   			//was previously in no lock status
	clr R2
	sts _NO_LOCK,R2
	.dbline 748
; 			 if (dolbye_display != 3){			//only refresh display if new data
	lds R24,_dolbye_display
	cpi R24,3
	brne X24
	xjmp L62
X24:
	.dbline 748
	.dbline 749
; 			  	OPTREX_lcd_display(line3,line2);
	ldi R18,<_line2
	ldi R19,>_line2
	ldi R16,<_line3
	ldi R17,>_line3
	xcall _OPTREX_lcd_display
	.dbline 750
; 		  		dolbye_display = 3;				//display dolby e 5.1+1+1
	ldi R24,3
	sts _dolbye_display,R24
	.dbline 751
; 				dolbydigital_display = 0;		//not displaying DD
	clr R2
	sts _dolbydigital_display,R2
	.dbline 752
; 				}
	.dbline 753
; 			}
	.dbline 754
; 		  break;
	xjmp L62
L173:
	.dbline 756
; 		case 0x06:			 
; 	   	  if (dolbydigital && PCM){
	lds R2,_dolbydigital
	tst R2
	breq L174
	lds R2,_PCM
	tst R2
	breq L174
	.dbline 756
	.dbline 757
; 		  	 *(line3 + 7) = 0x32; //2
	ldi R24,50
	sts _line3+7,R24
	.dbline 758
; 		  	 *(line3 + 8) = 0x2F; ///
	ldi R24,47
	sts _line3+8,R24
	.dbline 759
; 			 *(line3 + 9) = 0x30; //0
	ldi R24,48
	sts _line3+9,R24
	.dbline 760
; 		  	 NO_LOCK = 0;	   			//was previously in no lock status
	clr R2
	sts _NO_LOCK,R2
	.dbline 761
; 			 if (dolbydigital_display != 4){  //only refresh display if new data
	lds R24,_dolbydigital_display
	cpi R24,4
	breq L179
	.dbline 761
	.dbline 762
; 			  	OPTREX_lcd_display(line3,line2);
	ldi R18,<_line2
	ldi R19,>_line2
	ldi R16,<_line3
	ldi R17,>_line3
	xcall _OPTREX_lcd_display
	.dbline 763
; 		  		dolbydigital_display = 4;		//display DD 2/0 mode
	ldi R24,4
	sts _dolbydigital_display,R24
	.dbline 764
; 				dolbye_display = 0;	   			//not displaying dolby e
	clr R2
	sts _dolbye_display,R2
	.dbline 765
; 				}
L179:
	.dbline 766
; 			 }
L174:
	.dbline 767
; 		  if (dolbye && PCM){
	lds R2,_dolbye
	tst R2
	brne X25
	xjmp L62
X25:
	lds R2,_PCM
	tst R2
	brne X26
	xjmp L62
X26:
	.dbline 767
	.dbline 768
; 		  	 *(line3 + 11) = 0x34; //4
	ldi R24,52
	sts _line3+11,R24
	.dbline 769
; 			 *(line3 + 12) = 0x78; //x
	ldi R24,120
	sts _line3+12,R24
	.dbline 770
; 		  	 *(line3 + 13) = 0x32; //2
	ldi R24,50
	sts _line3+13,R24
	.dbline 771
; 			 NO_LOCK = 0;	   			//was previously in no lock status
	clr R2
	sts _NO_LOCK,R2
	.dbline 772
; 			 if (dolbye_display != 4){			//only refresh display if new data
	lds R24,_dolbye_display
	cpi R24,4
	brne X27
	xjmp L62
X27:
	.dbline 772
	.dbline 773
; 			  	OPTREX_lcd_display(line3,line2);
	ldi R18,<_line2
	ldi R19,>_line2
	ldi R16,<_line3
	ldi R17,>_line3
	xcall _OPTREX_lcd_display
	.dbline 774
; 		  		dolbye_display = 4;				//display dolby e 2+2+2+2
	ldi R24,4
	sts _dolbye_display,R24
	.dbline 775
; 				dolbydigital_display = 0;		//not displaying DD
	clr R2
	sts _dolbydigital_display,R2
	.dbline 776
; 				}
	.dbline 777
; 			}
	.dbline 778
; 		  break;
	xjmp L62
L188:
	.dbline 780
; 	    case 0x08:
; 		  if (dolbydigital && PCM){
	lds R2,_dolbydigital
	tst R2
	breq L189
	lds R2,_PCM
	tst R2
	breq L189
	.dbline 780
	.dbline 781
; 		  	 *(line3 + 7) = 0x32; //2
	ldi R24,50
	sts _line3+7,R24
	.dbline 782
; 		  	 *(line3 + 8) = 0x2F; ///
	ldi R24,47
	sts _line3+8,R24
	.dbline 783
; 			 *(line3 + 9) = 0x30; //0
	ldi R24,48
	sts _line3+9,R24
	.dbline 784
; 		  	 NO_LOCK = 0;	   			//was previously in no lock status
	clr R2
	sts _NO_LOCK,R2
	.dbline 785
; 			 if (dolbydigital_display != 5){	//only refresh display if new data
	lds R24,_dolbydigital_display
	cpi R24,5
	breq L194
	.dbline 785
	.dbline 786
; 			 	OPTREX_lcd_display(line3,line2);
	ldi R18,<_line2
	ldi R19,>_line2
	ldi R16,<_line3
	ldi R17,>_line3
	xcall _OPTREX_lcd_display
	.dbline 787
; 		  		dolbydigital_display = 5;		//display DD 2/0 mode
	ldi R24,5
	sts _dolbydigital_display,R24
	.dbline 788
; 				dolbye_display = 0;	   			//not displaying dolby e
	clr R2
	sts _dolbye_display,R2
	.dbline 789
; 				}
L194:
	.dbline 790
; 			 }
L189:
	.dbline 791
; 		  if (dolbye && PCM){
	lds R2,_dolbye
	tst R2
	brne X28
	xjmp L62
X28:
	lds R2,_PCM
	tst R2
	brne X29
	xjmp L62
X29:
	.dbline 791
	.dbline 792
; 		  	 *(line3 + 11) = 0x33; //3
	ldi R24,51
	sts _line3+11,R24
	.dbline 793
; 			 *(line3 + 12) = 0x78; //x
	ldi R24,120
	sts _line3+12,R24
	.dbline 794
; 		  	 *(line3 + 13) = 0x32; //2
	ldi R24,50
	sts _line3+13,R24
	.dbline 795
; 			 NO_LOCK = 0;	   			//was previously in no lock status
	clr R2
	sts _NO_LOCK,R2
	.dbline 796
; 			 if (dolbye_display != 5){			//only refresh display if new data
	lds R24,_dolbye_display
	cpi R24,5
	brne X30
	xjmp L62
X30:
	.dbline 796
	.dbline 797
; 			  	OPTREX_lcd_display(line3,line2);
	ldi R18,<_line2
	ldi R19,>_line2
	ldi R16,<_line3
	ldi R17,>_line3
	xcall _OPTREX_lcd_display
	.dbline 798
; 		  		dolbye_display = 5;				//display dolby e 3x2
	ldi R24,5
	sts _dolbye_display,R24
	.dbline 799
; 				dolbydigital_display = 0;		//not displaying DD
	clr R2
	sts _dolbydigital_display,R2
	.dbline 800
; 				}
	.dbline 801
; 			}
	.dbline 802
; 		  break;
	xjmp L62
L203:
	.dbline 804
; 		case 0x0A:
; 		  if (dolbydigital && PCM){
	lds R2,_dolbydigital
	tst R2
	breq L204
	lds R2,_PCM
	tst R2
	breq L204
	.dbline 804
	.dbline 805
; 		  	 *(line3 + 7) = 0x31; //1
	ldi R24,49
	sts _line3+7,R24
	.dbline 806
; 		  	 *(line3 + 8) = 0x2B; //+
	ldi R24,43
	sts _line3+8,R24
	.dbline 807
; 			 *(line3 + 9) = 0x31; //1
	ldi R24,49
	sts _line3+9,R24
	.dbline 808
; 		  	 NO_LOCK = 0;	   			//was previously in no lock status
	clr R2
	sts _NO_LOCK,R2
	.dbline 809
; 			 if (dolbydigital_display != 6){	//only refresh display if new data
	lds R24,_dolbydigital_display
	cpi R24,6
	breq L209
	.dbline 809
	.dbline 810
; 			  	OPTREX_lcd_display(line3,line2);
	ldi R18,<_line2
	ldi R19,>_line2
	ldi R16,<_line3
	ldi R17,>_line3
	xcall _OPTREX_lcd_display
	.dbline 811
; 		  		dolbydigital_display = 6;		//display DD 1+1 mode
	ldi R24,6
	sts _dolbydigital_display,R24
	.dbline 812
; 				dolbye_display = 0;	   			//not displaying dolby e
	clr R2
	sts _dolbye_display,R2
	.dbline 813
; 				}
L209:
	.dbline 814
; 			 }
L204:
	.dbline 815
; 		  if (dolbye && PCM){
	lds R2,_dolbye
	tst R2
	brne X31
	xjmp L62
X31:
	lds R2,_PCM
	tst R2
	brne X32
	xjmp L62
X32:
	.dbline 815
	.dbline 816
; 		  	 *(line3 + 11) = 0x38; //8
	ldi R24,56
	sts _line3+11,R24
	.dbline 817
; 		  	 *(line3 + 12) = 0x78; //x
	ldi R24,120
	sts _line3+12,R24
	.dbline 818
; 			 *(line3 + 13) = 0x31; //1
	ldi R24,49
	sts _line3+13,R24
	.dbline 819
; 			 NO_LOCK = 0;	   			//was previously in no lock status
	clr R2
	sts _NO_LOCK,R2
	.dbline 820
; 			 if (dolbye_display != 6){			//only refresh display if new data
	lds R24,_dolbye_display
	cpi R24,6
	brne X33
	xjmp L62
X33:
	.dbline 820
	.dbline 821
; 			  	OPTREX_lcd_display(line3,line2);
	ldi R18,<_line2
	ldi R19,>_line2
	ldi R16,<_line3
	ldi R17,>_line3
	xcall _OPTREX_lcd_display
	.dbline 822
; 		  		dolbye_display = 6;				//display dolby e 8x1
	ldi R24,6
	sts _dolbye_display,R24
	.dbline 823
; 				dolbydigital_display = 0;		//not displaying DD
	clr R2
	sts _dolbydigital_display,R2
	.dbline 824
; 				}
	.dbline 825
; 			}
	.dbline 826
; 		  break;
	xjmp L62
L218:
	.dbline 828
; 		case 0x0C:
; 		  if (dolbydigital && PCM){
	lds R2,_dolbydigital
	tst R2
	breq L219
	lds R2,_PCM
	tst R2
	breq L219
	.dbline 828
	.dbline 829
; 		  	 *(line3 + 7) = 0x31; //1
	ldi R24,49
	sts _line3+7,R24
	.dbline 830
; 		  	 *(line3 + 8) = 0x2F; ///
	ldi R24,47
	sts _line3+8,R24
	.dbline 831
; 			 *(line3 + 9) = 0x30; //0
	ldi R24,48
	sts _line3+9,R24
	.dbline 832
; 		  	 NO_LOCK = 0;	   			//was previously in no lock status
	clr R2
	sts _NO_LOCK,R2
	.dbline 833
; 			 if (dolbydigital_display != 7){	//only refresh display if new data
	lds R24,_dolbydigital_display
	cpi R24,7
	breq L224
	.dbline 833
	.dbline 834
; 			  	OPTREX_lcd_display(line3,line2);
	ldi R18,<_line2
	ldi R19,>_line2
	ldi R16,<_line3
	ldi R17,>_line3
	xcall _OPTREX_lcd_display
	.dbline 835
; 		  		dolbydigital_display = 7;		//display DD 1/0 mode
	ldi R24,7
	sts _dolbydigital_display,R24
	.dbline 836
; 				dolbye_display = 0;	   			//not displaying dolby e
	clr R2
	sts _dolbye_display,R2
	.dbline 837
; 				}
L224:
	.dbline 838
; 			 }
L219:
	.dbline 839
; 		  if (dolbye && PCM){
	lds R2,_dolbye
	tst R2
	brne X34
	xjmp L62
X34:
	lds R2,_PCM
	tst R2
	brne X35
	xjmp L62
X35:
	.dbline 839
	.dbline 840
; 		  	 *(line3 + 11) = 0x36; //6
	ldi R24,54
	sts _line3+11,R24
	.dbline 841
; 		  	 *(line3 + 12) = 0x78; //x
	ldi R24,120
	sts _line3+12,R24
	.dbline 842
; 			 *(line3 + 13) = 0x31; //1
	ldi R24,49
	sts _line3+13,R24
	.dbline 843
; 			 NO_LOCK = 0;	   			//was previously in no lock status
	clr R2
	sts _NO_LOCK,R2
	.dbline 844
; 			 if (dolbye_display != 7){			//only refresh display if new data
	lds R24,_dolbye_display
	cpi R24,7
	brne X36
	xjmp L62
X36:
	.dbline 844
	.dbline 845
; 			  	OPTREX_lcd_display(line3,line2);
	ldi R18,<_line2
	ldi R19,>_line2
	ldi R16,<_line3
	ldi R17,>_line3
	xcall _OPTREX_lcd_display
	.dbline 846
; 		  		dolbye_display = 7;				//display dolby e 6x1
	ldi R24,7
	sts _dolbye_display,R24
	.dbline 847
; 				dolbydigital_display = 0;		//not displaying DD
	clr R2
	sts _dolbydigital_display,R2
	.dbline 848
; 				}
	.dbline 849
; 			}
	.dbline 850
; 		  break;
	xjmp L62
L118:
	.dbline 852
; 		default:
; 		  if (dolbydigital && PCM){
	lds R2,_dolbydigital
	tst R2
	breq L233
	lds R2,_PCM
	tst R2
	breq L233
	.dbline 852
	.dbline 853
; 		  	 *(line3 + 7) = 0x4F; //O
	ldi R24,79
	sts _line3+7,R24
	.dbline 854
; 		  	 *(line3 + 8) = 0x54; //T
	ldi R24,84
	sts _line3+8,R24
	.dbline 855
; 			 *(line3 + 9) = 0x48; //H
	ldi R24,72
	sts _line3+9,R24
	.dbline 856
; 		  	 *(line3 + 10) = 0x45; //E
	ldi R24,69
	sts _line3+10,R24
	.dbline 857
; 		  	 *(line3 + 11) = 0x52; //R
	ldi R24,82
	sts _line3+11,R24
	.dbline 858
; 		  	 NO_LOCK = 0;	   			//was previously in no lock status
	clr R2
	sts _NO_LOCK,R2
	.dbline 859
; 			 if (dolbydigital_display != 8){  //only refresh display if new data
	lds R24,_dolbydigital_display
	cpi R24,8
	breq L240
	.dbline 859
	.dbline 860
; 			  	OPTREX_lcd_display(line3,line2);
	ldi R18,<_line2
	ldi R19,>_line2
	ldi R16,<_line3
	ldi R17,>_line3
	xcall _OPTREX_lcd_display
	.dbline 861
; 		  		dolbydigital_display = 8;		//display DD other mode
	ldi R24,8
	sts _dolbydigital_display,R24
	.dbline 862
; 				dolbye_display = 0;	   			//not displaying dolby e
	clr R2
	sts _dolbye_display,R2
	.dbline 863
; 				}
L240:
	.dbline 864
; 			 }
L233:
	.dbline 865
; 		  if (dolbye && PCM){
	lds R2,_dolbye
	tst R2
	breq L62
	lds R2,_PCM
	tst R2
	breq L62
	.dbline 865
	.dbline 866
; 		  	 *(line3 + 9) = 0x4F; //O
	ldi R24,79
	sts _line3+9,R24
	.dbline 867
; 		  	 *(line3 + 10) = 0x54; //T
	ldi R24,84
	sts _line3+10,R24
	.dbline 868
; 		  	 *(line3 + 11) = 0x48; //H
	ldi R24,72
	sts _line3+11,R24
	.dbline 869
; 		  	 *(line3 + 12) = 0x45; //E
	ldi R24,69
	sts _line3+12,R24
	.dbline 870
; 			 *(line3 + 13) = 0x52; //R
	ldi R24,82
	sts _line3+13,R24
	.dbline 871
; 		  	 NO_LOCK = 0;	   			//was previously in no lock status
	clr R2
	sts _NO_LOCK,R2
	.dbline 872
; 			 if (dolbye_display != 8){			//only refresh display if new data
	lds R24,_dolbye_display
	cpi R24,8
	breq L62
	.dbline 872
	.dbline 873
; 			  	OPTREX_lcd_display(line3,line2);
	ldi R18,<_line2
	ldi R19,>_line2
	ldi R16,<_line3
	ldi R17,>_line3
	xcall _OPTREX_lcd_display
	.dbline 874
; 		  		dolbye_display = 8;				//display dolby e other
	ldi R24,8
	sts _dolbye_display,R24
	.dbline 875
; 				dolbydigital_display = 0;		//not displaying DD
	clr R2
	sts _dolbydigital_display,R2
	.dbline 876
; 				}
	.dbline 877
; 			}
	.dbline 878
; 		 }
	.dbline 879
; 	}
	xjmp L62
L61:
	.dbline 885
; 	else //if (no_com == 1){				// was it no com mode, if yes update screen
; 	   //OPTREX_lcd_display(line1,line2);
; 	   //OPTREX_lcd_display(line3,line2);
; 	   //no_com = 0;			  		// reset the no com scenario
; 	   //com_counter = 0;				// reset the no com counter
; 	   uartvalid = 0;				// data received was not valid
	clr R20
L62:
	.dbline 888
; 	 //  }
; 	// }
;  return uartvalid;
	mov R16,R20
	.dbline -2
L60:
	xcall pop_gset3
	.dbline 0 ; func end
	ret
	.dbsym r uartvalid 20 c
	.dbsym r i 10 I
	.dbend
	.dbfunc e UART0_com_check _UART0_com_check fV
	.even
_UART0_com_check::
	.dbline -1
	.dbline 892
; }
; /***************************************************************/
; void UART0_com_check(void)
; {
	.dbline 893
;  if (uart_valid0 == 0){
	lds R2,_uart_valid0
	tst R2
	brne L252
	.dbline 893
	.dbline 894
;  	if (com_counter0 != Communication_Counter)
	lds R24,_com_counter0
	lds R25,_com_counter0+1
	cpi R24,184
	ldi R30,11
	cpc R25,R30
	breq L254
	.dbline 895
; 	   ++com_counter0;
	adiw R24,1
	sts _com_counter0+1,R25
	sts _com_counter0,R24
	xjmp L255
L254:
	.dbline 896
; 	else{
	.dbline 897
; 	   com_counter0 = 0;	   //start the com counter
	clr R2
	clr R3
	sts _com_counter0+1,R3
	sts _com_counter0,R2
	.dbline 898
; 	   buffer_free0 = 1;	   // resend data
	ldi R24,1
	sts _buffer_free0,R24
	.dbline 899
; 	   uart_valid0 = 1;
	sts _uart_valid0,R24
	.dbline 900
; 	   uart_byte1 = 0;
	sts _uart_byte1,R2
	.dbline 901
; 	   UART0_setup(audio, volume);
	lds R18,_volume
	lds R16,_audio
	xcall _UART0_setup
	.dbline 902
; 	   uart_valid0 = 0;
	clr R2
	sts _uart_valid0,R2
	.dbline 911
; 	  /* if (no_com == 0){   //was it in com mode, yes update screen
; 	   	  no_com = 1; 	 	   //their is no communication occurring
; 		  //*(line2 + Com_Offset) = 0x4E;	// if no com place a N
; 		  //*(line2 + Com_Offset + 1) = 0x43;	// if no com place a C
; 		  //OPTREX_lcd_display(line1,line2);
; 		  OPTREX_lcd_display(line3,line2);
; 		  
; 		  } */
; 	 	}
L255:
	.dbline 912
L252:
	.dbline -2
L251:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e UART0_transmit_counter _UART0_transmit_counter fV
	.even
_UART0_transmit_counter::
	.dbline -1
	.dbline 916
; 	}
; } 
; /***************************************************************/
; void UART0_transmit_counter(void)
; {
	.dbline 917
;  if (buffer_free0 == 0){
	lds R2,_buffer_free0
	tst R2
	brne L257
	.dbline 917
	.dbline 918
;  	if (transmit_counter0 != Transmit_Counter)
	lds R24,_transmit_counter0
	lds R25,_transmit_counter0+1
	cpi R24,244
	ldi R30,1
	cpc R25,R30
	breq L259
	.dbline 919
; 	   ++transmit_counter0;
	adiw R24,1
	sts _transmit_counter0+1,R25
	sts _transmit_counter0,R24
	xjmp L260
L259:
	.dbline 920
; 	else{
	.dbline 921
; 	   transmit_counter0 = 0;	   //start the transmit counter
	clr R2
	clr R3
	sts _transmit_counter0+1,R3
	sts _transmit_counter0,R2
	.dbline 922
; 	   uart_received0 = 0;		   //reset uart received flag
	sts _uart_received0,R2
	.dbline 923
; 	   UART0_transmit(uart_tx_data0);
	lds R16,_uart_tx_data0
	xcall _UART0_transmit
	.dbline 924
; 		  }
L260:
	.dbline 925
L257:
	.dbline -2
L256:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e UART0_setup _UART0_setup fV
;   volume_level -> R18
;   audio_status -> R16
	.even
_UART0_setup::
	.dbline -1
	.dbline 929
; 	}
; } 
; /***************************************************************/
; void UART0_setup(unsigned char audio_status, unsigned char volume_level)
; {
	.dbline 930
;  if (uart_byte1 == 0 && buffer_free0 == 1 && uart_valid0 == 1){
	lds R2,_uart_byte1
	tst R2
	brne L262
	lds R24,_buffer_free0
	cpi R24,1
	brne L262
	lds R24,_uart_valid0
	cpi R24,1
	brne L262
	.dbline 930
	.dbline 931
;  	uart_tx_data0 = 0;			//reset uart data
	clr R2
	sts _uart_tx_data0,R2
	.dbline 932
; 	uart_tx_data0 = uart_tx_data0 | audio_status;		  //audio data in the first byte
	or R2,R16
	sts _uart_tx_data0,R2
	.dbline 933
; 	if (digital == 1)
	lds R24,_digital
	cpi R24,1
	brne L264
	.dbline 934
; 	   uart_tx_data0 |= 0x10;	//set bit 4
	mov R24,R2
	ori R24,16
	sts _uart_tx_data0,R24
L264:
	.dbline 935
; 	if (embedded == 1)
	lds R24,_embedded
	cpi R24,1
	brne L266
	.dbline 936
; 	   uart_tx_data0 |= 0x30;	//set bit 4 and 5
	lds R24,_uart_tx_data0
	ori R24,48
	sts _uart_tx_data0,R24
L266:
	.dbline 937
; 	 uart_tx_data0 |= 0xC0;		//set bit 6 and 7 for framing
	lds R24,_uart_tx_data0
	ori R24,192
	sts _uart_tx_data0,R24
	.dbline 938
; 	 buffer_free0 = 0;			//new data ready for transmission
	clr R2
	sts _buffer_free0,R2
	.dbline 939
; 	 uart_byte1 = 1;			//first byte is now ready for transmission
	ldi R24,1
	sts _uart_byte1,R24
	.dbline 941
; 	 	
; 	 }
	xjmp L263
L262:
	.dbline 942
;  else if (uart_byte1 == 1 && buffer_free0 == 1 && uart_valid0== 1){
	lds R24,_uart_byte1
	cpi R24,1
	brne L268
	lds R24,_buffer_free0
	cpi R24,1
	brne L268
	lds R24,_uart_valid0
	cpi R24,1
	brne L268
	.dbline 942
	.dbline 943
;  	 uart_tx_data0 = 0;	  	 	 //reset uart data
	clr R2
	sts _uart_tx_data0,R2
	.dbline 944
; 	 uart_tx_data0 = uart_tx_data0 | volume_level;	//volume data in the second byte
	or R2,R18
	sts _uart_tx_data0,R2
	.dbline 945
; 	 buffer_free0 = 0;			 //new data ready for transmission
	clr R2
	sts _buffer_free0,R2
	.dbline 946
; 	 uart_byte1 = 0;			 //second byteis now ready for transmission
	sts _uart_byte1,R2
	.dbline 948
; 	 	
; 	 }
L268:
L263:
	.dbline -2
L261:
	.dbline 0 ; func end
	ret
	.dbsym r volume_level 18 c
	.dbsym r audio_status 16 c
	.dbend
	.dbfunc e UART1_transmit _UART1_transmit fV
;           data -> R16
	.even
_UART1_transmit::
	.dbline -1
	.dbline 957
; }
; /******** THIS IS THE END OF THE UART0 SUBROUTINES ***************/
; 
; 
; /*****************************************************************/
; /*	This is for the UART1					 */
; /*****************************************************************/
; void UART1_transmit(unsigned char data)
; {
	.dbline 960
; 	 //if (data != 0){
; 	 /* wait for empty transmit buffer */
; 	 if (buffer_free1 == 0){	// then data has been refreshed
	lds R2,_buffer_free1
	tst R2
	brne L271
	.dbline 960
	.dbline 961
; 		if ((UCSR1A & 0x20) != 0){	  //UDRE1 is bit 5
	lds R2,155
	sbrs R2,5
	rjmp L273
	.dbline 961
	.dbline 963
; 	       /* Put data into buffer and send it*/
; 		   UDR1 = data;
	sts 156,R16
	.dbline 964
; 		   buffer_free1 = 1; //data has been transmitted
	ldi R24,1
	sts _buffer_free1,R24
	.dbline 965
; 		   }
L273:
	.dbline 966
L271:
	.dbline -2
L270:
	.dbline 0 ; func end
	ret
	.dbsym r data 16 c
	.dbend
	.dbfunc e UART1_receive _UART1_receive fc
;          dummy -> R18
;              i -> R16
	.even
_UART1_receive::
	.dbline -1
	.dbline 971
; 	}
; }
; 
; /***************************************************************/
; unsigned char UART1_receive(void)
; {
	.dbline 977
;  unsigned char i;
;  unsigned char dummy;
;  
; 	/* wait for data to be recieved */
; 	//while (! (UCSR1A & (1<<RXC1)))
; 	if ((UCSR1A & 0x80) != 0){	//RXC1 is bit 7
	lds R2,155
	sbrs R2,7
	rjmp L276
	.dbline 977
	.dbline 979
; 		/* get and return received data from buffer */
; 		if ((UCSR1A & 0x1C) == 0){ //Checking for Parity, Framing and Buffer Errors
	lds R24,155
	andi R24,28
	brne L278
	.dbline 979
	.dbline 980
; 		   i = UDR1;
	lds R16,156
	.dbline 981
; 		   uart_received1 = 1;
	ldi R24,1
	sts _uart_received1,R24
	.dbline 982
; 		   }
	xjmp L279
L278:
	.dbline 984
; 		else
; 			dummy = UDR1;
	lds R18,156
L279:
	.dbline 985
; 	}
L276:
	.dbline 986
;  return i;
	.dbline -2
L275:
	.dbline 0 ; func end
	ret
	.dbsym r dummy 18 c
	.dbsym r i 16 c
	.dbend
	.dbfunc e UART1_flush _UART1_flush fV
;          dummy -> R16
	.even
_UART1_flush::
	.dbline -1
	.dbline 990
; }
; /**************************************************************/
; void UART1_flush(void)
; {
	xjmp L282
L281:
	.dbline 995
	lds R16,156
L282:
	.dbline 995
; 	 unsigned char dummy;
; 	 
; 	 /* if data is available in the receiver buffer empty it */
; 	 
; 	 while ((UCSR1A & 0x80) == 0) dummy = UDR1;		//RXC1 is bit 7
	lds R2,155
	sbrs R2,7
	rjmp L281
	.dbline -2
L280:
	.dbline 0 ; func end
	ret
	.dbsym r dummy 16 c
	.dbend
	.dbfunc e UART1_transmit_counter _UART1_transmit_counter fV
	.even
_UART1_transmit_counter::
	.dbline -1
	.dbline 1000
; 	 
; }
; /***************************************************************/
; void UART1_transmit_counter(void)
; {
	.dbline 1001
;  if (buffer_free1 == 0){
	lds R2,_buffer_free1
	tst R2
	brne L285
	.dbline 1001
	.dbline 1002
;  	if (transmit_counter1 != Transmit_Counter1)
	lds R24,_transmit_counter1
	lds R25,_transmit_counter1+1
	cpi R24,250
	ldi R30,0
	cpc R25,R30
	breq L287
	.dbline 1003
; 	   ++transmit_counter1;
	adiw R24,1
	sts _transmit_counter1+1,R25
	sts _transmit_counter1,R24
	xjmp L288
L287:
	.dbline 1004
; 	else{
	.dbline 1005
; 	   transmit_counter1 = 0;	   //start the transmit counter
	clr R2
	clr R3
	sts _transmit_counter1+1,R3
	sts _transmit_counter1,R2
	.dbline 1006
; 	   uart_received1 = 0;		   //reset uart received flag
	sts _uart_received1,R2
	.dbline 1007
; 	   UART1_transmit(uart_tx_data1);
	lds R16,_uart_tx_data1
	xcall _UART1_transmit
	.dbline 1009
; 	   
; 	   buffer_free1 = 1;	   // resend data
	ldi R24,1
	sts _buffer_free1,R24
	.dbline 1010
; 	   uart_valid1 = 1;
	sts _uart_valid1,R24
	.dbline 1011
; 	   UART1_setup(level);
	lds R16,_level
	xcall _UART1_setup
	.dbline 1012
; 	  }
L288:
	.dbline 1013
L285:
	.dbline -2
L284:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e UART1_setup _UART1_setup fV
;   volume_level -> R16
	.even
_UART1_setup::
	.dbline -1
	.dbline 1017
; 	}
; } 
; /***************************************************************/
; void UART1_setup(unsigned char volume_level)
; {
	.dbline 1018
;  if (uart_byte2 == 0 && buffer_free1 == 1 && uart_valid1 == 1){
	lds R2,_uart_byte2
	tst R2
	brne L290
	lds R24,_buffer_free1
	cpi R24,1
	brne L290
	lds R24,_uart_valid1
	cpi R24,1
	brne L290
	.dbline 1018
	.dbline 1019
;  	uart_tx_data1 = 0;				 	  	 //reset uart data
	clr R2
	sts _uart_tx_data1,R2
	.dbline 1020
; 	uart_tx_data1 = uart_tx_data1 | 0xFF;    //framing byte is the first byte
	mov R24,R2
	ori R24,255
	sts _uart_tx_data1,R24
	.dbline 1021
; 	 buffer_free1 = 0;			  			 //new data ready for transmission
	sts _buffer_free1,R2
	.dbline 1022
; 	 uart_byte2 = 1;						 //first byte is now ready for transmission
	ldi R24,1
	sts _uart_byte2,R24
	.dbline 1023
; 	 }
	xjmp L291
L290:
	.dbline 1024
;  else if (uart_byte2 == 1 && buffer_free1 == 1 && uart_valid1 == 1){
	lds R24,_uart_byte2
	cpi R24,1
	brne L292
	lds R24,_buffer_free1
	cpi R24,1
	brne L292
	lds R24,_uart_valid1
	cpi R24,1
	brne L292
	.dbline 1024
	.dbline 1025
;  	 uart_tx_data1 = 0;	  	 	 		    //reset uart data
	clr R2
	sts _uart_tx_data1,R2
	.dbline 1026
; 	 uart_tx_data1 = uart_tx_data1 | 0x05;	//address byte is the second byte
	mov R24,R2
	ori R24,5
	sts _uart_tx_data1,R24
	.dbline 1027
; 	 buffer_free1 = 0;			   	 		//new data ready for transmission
	sts _buffer_free1,R2
	.dbline 1028
; 	 uart_byte2 = 2;			 			//second byte is now ready for transmission
	ldi R24,2
	sts _uart_byte2,R24
	.dbline 1029
; 	 }
	xjmp L293
L292:
	.dbline 1030
;  else if (uart_byte2 == 2 && buffer_free1 == 1 && uart_valid1 == 1){
	lds R24,_uart_byte2
	cpi R24,2
	brne L294
	lds R24,_buffer_free1
	cpi R24,1
	brne L294
	lds R24,_uart_valid1
	cpi R24,1
	brne L294
	.dbline 1030
	.dbline 1031
;  	 uart_tx_data1 = 0;	  	 	 		    //reset uart data
	clr R2
	sts _uart_tx_data1,R2
	.dbline 1032
; 	 uart_tx_data1 = uart_tx_data1 | 0x00;	//command byte is the third byte
	sts _uart_tx_data1,R2
	.dbline 1033
; 	 buffer_free1 = 0;			   	 		//new data ready for transmission
	sts _buffer_free1,R2
	.dbline 1034
; 	 uart_byte2 = 3;			 			//third byte is now ready for transmission
	ldi R24,3
	sts _uart_byte2,R24
	.dbline 1035
; 	 }
	xjmp L295
L294:
	.dbline 1036
;  else if (uart_byte2 == 3 && buffer_free1 == 1 && uart_valid1 == 1){
	lds R24,_uart_byte2
	cpi R24,3
	brne L296
	lds R24,_buffer_free1
	cpi R24,1
	brne L296
	lds R24,_uart_valid1
	cpi R24,1
	brne L296
	.dbline 1036
	.dbline 1037
;  	 uart_tx_data1 = 0;	  	 	 		  	 //reset uart data
	clr R2
	sts _uart_tx_data1,R2
	.dbline 1038
; 	 uart_tx_data1 = uart_tx_data1 | 0x01;	 //response byte in the fourth byte
	mov R24,R2
	ori R24,1
	sts _uart_tx_data1,R24
	.dbline 1039
; 	 buffer_free1 = 0;			   	 		 //new data ready for transmission
	sts _buffer_free1,R2
	.dbline 1040
; 	 uart_byte2 = 4;			 			 //fourth byte is now ready for transmission
	ldi R24,4
	sts _uart_byte2,R24
	.dbline 1041
; 	 }
	xjmp L297
L296:
	.dbline 1042
;  else if (uart_byte2 == 4 && buffer_free1 == 1 && uart_valid1 == 1){
	lds R24,_uart_byte2
	cpi R24,4
	brne L298
	lds R24,_buffer_free1
	cpi R24,1
	brne L298
	lds R24,_uart_valid1
	cpi R24,1
	brne L298
	.dbline 1042
	.dbline 1043
;  	 uart_tx_data1 = 0;	  	 	 		  	 //reset uart data
	clr R2
	sts _uart_tx_data1,R2
	.dbline 1044
; 	 uart_tx_data1 = uart_tx_data1 | volume_level;	 //data byte in the fifth byte
	or R2,R16
	sts _uart_tx_data1,R2
	.dbline 1045
; 	 buffer_free1 = 0;			   	 		 //new data ready for transmission
	clr R2
	sts _buffer_free1,R2
	.dbline 1046
; 	 uart_byte2 = 5;			 			 //fifth byte is now ready for transmission
	ldi R24,5
	sts _uart_byte2,R24
	.dbline 1047
; 	 }
	xjmp L299
L298:
	.dbline 1048
; else if (uart_byte2 == 5 && buffer_free1 == 1 && uart_valid1 == 1){
	lds R24,_uart_byte2
	cpi R24,5
	brne L300
	lds R24,_buffer_free1
	cpi R24,1
	brne L300
	lds R24,_uart_valid1
	cpi R24,1
	brne L300
	.dbline 1048
	.dbline 1049
;  	 uart_tx_data1 = 0;	  	 	 		  	 //reset uart data
	clr R2
	sts _uart_tx_data1,R2
	.dbline 1050
; 	 uart_tx_data1 = uart_tx_data1 | 0xAA;	 //termination byte in the sixth byte
	mov R24,R2
	ori R24,170
	sts _uart_tx_data1,R24
	.dbline 1051
; 	 buffer_free1 = 0;			   	 		 //new data ready for transmission
	sts _buffer_free1,R2
	.dbline 1052
; 	 uart_byte2 = 0;			 			 //sixth byte is now ready for transmission
	sts _uart_byte2,R2
	.dbline 1053
; 	 }
L300:
L299:
L297:
L295:
L293:
L291:
	.dbline -2
L289:
	.dbline 0 ; func end
	ret
	.dbsym r volume_level 16 c
	.dbend
	.dbfunc e UART1_com_check _UART1_com_check fV
	.even
_UART1_com_check::
	.dbline -1
	.dbline 1058
; }
; 		  	
; /***************************************************************/
; void UART1_com_check(void)
; {
	.dbline 1059
;  if (uart_valid1 == 0){
	lds R2,_uart_valid1
	tst R2
	brne L303
	.dbline 1059
	.dbline 1060
;  	if (com_counter1 != Communication_Counter)
	lds R24,_com_counter1
	lds R25,_com_counter1+1
	cpi R24,184
	ldi R30,11
	cpc R25,R30
	breq L305
	.dbline 1061
; 	   ++com_counter1;
	adiw R24,1
	sts _com_counter1+1,R25
	sts _com_counter1,R24
	xjmp L306
L305:
	.dbline 1062
; 	else{
	.dbline 1063
; 	   com_counter1 = 0;	   //start the com counter
	clr R2
	clr R3
	sts _com_counter1+1,R3
	sts _com_counter1,R2
	.dbline 1077
; 	   //buffer_free1 = 1;	   // resend data
; 	   //uart_valid1 = 1;
; 	   //uart_byte1 = 0;
; 	   //UART1_setup(volume);
; 	   //uart_valid1 = 0;
; 	  /* if (no_com == 0){   //was it in com mode, yes update screen
; 	   	  no_com = 1; 	 	   //their is no communication occurring
; 		  //*(line2 + Com_Offset) = 0x4E;	// if no com place a N
; 		  //*(line2 + Com_Offset + 1) = 0x43;	// if no com place a C
; 		  //OPTREX_lcd_display(line1,line2);
; 		  OPTREX_lcd_display(line3,line2);
; 		  
; 		  } */
; 	 	}
L306:
	.dbline 1078
L303:
	.dbline -2
L302:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e READ_ENCODER1 _READ_ENCODER1 fc
;              i -> R16
	.even
_READ_ENCODER1::
	.dbline -1
	.dbline 1087
; 	}
; }
; /******** THIS IS THE END OF THE UART1 SUBROUTINES **************/
; 
; 
; /****************************************************************/
; /*	This is the section for the SHAFT Encoder 1		*/
; /****************************************************************/
; unsigned char READ_ENCODER1(void)
; {
	.dbline 1092
; 	 unsigned char i;
; 	 
; 	 /* Read Portc pins */
; 
; 	 i = PINC;
	in R16,0x13
	.dbline 1094
; 	 
; 	 return i;
	.dbline -2
L307:
	.dbline 0 ; func end
	ret
	.dbsym r i 16 c
	.dbend
	.dbfunc e TRANSLATE_ENCODER1 _TRANSLATE_ENCODER1 fV
;       encoder1 -> R20
	.even
_TRANSLATE_ENCODER1::
	xcall push_gset1
	mov R20,R16
	.dbline -1
	.dbline 1098
; }	 
; /**************************************************************/
; void TRANSLATE_ENCODER1(unsigned char encoder1)
; {
	.dbline 1099
; 	 if ((encoder1 & 0x04) == 0){
	sbrc R20,2
	rjmp L309
	.dbline 1099
	.dbline 1100
; 	 	if (release1 == 0 && switch1 == 0){
	lds R2,_release1
	tst R2
	breq X38
	xjmp L310
X38:
	lds R2,_switch1
	lds R3,_switch1+1
	tst R2
	breq X39
	xjmp L310
X39:
	tst R3
	breq X40
	xjmp L310
X40:
X37:
	.dbline 1100
	.dbline 1101
; 		   switch1 = 1;	   // encoder1 switch is pressed
	ldi R24,1
	ldi R25,0
	sts _switch1+1,R25
	sts _switch1,R24
	.dbline 1113
; 		   //sprintf(line2,"Encoder 1 Pushed");
; 	/*	   if (switch2 == 1){
; 		   	  if (screen == 0){
; 			  	 OPTREX_lcd_display(line3,line4); //show the status information
; 				 screen = 1;						//go back to initial screen next time
; 				 }
; 			  else{
; 			  	 OPTREX_lcd_display(line1,line2); //go back to audio volume information
; 				 screen = 0;
; 				 }
; 			} */
; 		   if (analog == 1){
	lds R24,_analog
	cpi R24,1
	brne L313
	.dbline 1113
	.dbline 1114
; 		   	  *(line2 + Audio_Offset - 1) = chD;		//D
	ldi R24,68
	sts _line2+8-1,R24
	.dbline 1115
; 			  *(line2 + Audio_Offset) = NO1;
	ldi R24,49
	sts _line2+8,R24
	.dbline 1116
; 			  digital = 1;
	ldi R24,1
	sts _digital,R24
	.dbline 1117
; 			  analog = 0;
	clr R2
	sts _analog,R2
	.dbline 1118
; 			  audio = 0;				 // must reset the audio status counter
	sts _audio,R2
	.dbline 1119
; 			  OPTREX_lcd_display(line3,line2);
	ldi R18,<_line2
	ldi R19,>_line2
	ldi R16,<_line3
	ldi R17,>_line3
	xcall _OPTREX_lcd_display
	.dbline 1120
; 			  screen = 0;
	clr R2
	sts _screen,R2
	.dbline 1121
; 			  }
	xjmp L310
L313:
	.dbline 1122
; 		   else if (digital == 1){
	lds R24,_digital
	cpi R24,1
	brne L318
	.dbline 1122
	.dbline 1123
; 		   	  *(line2 + Audio_Offset - 1) = chS; 	   //S
	ldi R24,83
	sts _line2+8-1,R24
	.dbline 1124
; 			  *(line2 + Audio_Offset) = NO1;
	ldi R24,49
	sts _line2+8,R24
	.dbline 1125
; 			  OPTREX_lcd_display(line3,line2);
	ldi R18,<_line2
	ldi R19,>_line2
	ldi R16,<_line3
	ldi R17,>_line3
	xcall _OPTREX_lcd_display
	.dbline 1126
; 			  audio = 0;				 // must reset the audio status counter
	clr R2
	sts _audio,R2
	.dbline 1127
; 			  embedded = 1;
	ldi R24,1
	sts _embedded,R24
	.dbline 1128
; 			  digital = 0;
	sts _digital,R2
	.dbline 1129
; 			  screen = 0;
	sts _screen,R2
	.dbline 1130
; 			  }
	xjmp L310
L318:
	.dbline 1131
; 		   else if (embedded == 1){
	lds R24,_embedded
	cpi R24,1
	brne L310
	.dbline 1131
	.dbline 1132
; 		 	  *(line2 + Audio_Offset - 1) = chA;   	   //A
	ldi R24,65
	sts _line2+8-1,R24
	.dbline 1133
; 			  *(line2 + Audio_Offset) = NO1;
	ldi R24,49
	sts _line2+8,R24
	.dbline 1134
; 			  audio = 0;				 // must reset the audio status counter
	clr R2
	sts _audio,R2
	.dbline 1135
; 			  OPTREX_lcd_display(line3,line2);
	ldi R18,<_line2
	ldi R19,>_line2
	ldi R16,<_line3
	ldi R17,>_line3
	xcall _OPTREX_lcd_display
	.dbline 1136
; 			  embedded = 0;
	clr R2
	sts _embedded,R2
	.dbline 1137
; 			  analog = 1;
	ldi R24,1
	sts _analog,R24
	.dbline 1138
; 			  screen = 0;
	sts _screen,R2
	.dbline 1139
; 			  }
	.dbline 1140
; 		  }
	.dbline 1141
; 		}
	xjmp L310
L309:
	.dbline 1142
; 	 	else{
	.dbline 1144
; 		//switch1 = 0;	   // encoder1 switch is not pressed
; 			if (switch1 == 1)
	lds R24,_switch1
	lds R25,_switch1+1
	cpi R24,1
	ldi R30,0
	cpc R25,R30
	brne L328
	.dbline 1145
; 		   	   release1 = 1;
	ldi R24,1
	sts _release1,R24
L328:
	.dbline 1146
L310:
	.dbline -2
L308:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbsym r encoder1 20 c
	.dbend
	.dbfunc e DEBOUNCE_ENCODER1 _DEBOUNCE_ENCODER1 fV
	.even
_DEBOUNCE_ENCODER1::
	.dbline -1
	.dbline 1150
; 		}
; }
; /**************************************************************/
; void DEBOUNCE_ENCODER1(void)
; {
	.dbline 1151
;  if (release1 == 1){
	lds R24,_release1
	cpi R24,1
	brne L331
	.dbline 1151
	.dbline 1152
;  	if (switch1_counter < SWITCH1_DEBOUNCE)
	lds R24,_switch1_counter
	cpi R24,255
	brsh L333
	.dbline 1153
; 	   ++switch1_counter;
	subi R24,255    ; addi 1
	sts _switch1_counter,R24
	xjmp L334
L333:
	.dbline 1154
; 	else{
	.dbline 1155
; 		switch1_counter = 0;
	clr R2
	sts _switch1_counter,R2
	.dbline 1156
; 		release1 = 0;
	sts _release1,R2
	.dbline 1157
; 		switch1 = 0;
	clr R3
	sts _switch1+1,R3
	sts _switch1,R2
	.dbline 1158
; 		}
L334:
	.dbline 1159
L331:
	.dbline -2
L330:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e TRANSLATE_SHAFT_ENCODER1 _TRANSLATE_SHAFT_ENCODER1 fV
;       encoder1 -> R16
	.even
_TRANSLATE_SHAFT_ENCODER1::
	xcall push_gset1
	.dbline -1
	.dbline 1163
; 	}
; }
; /**************************************************************/
; void TRANSLATE_SHAFT_ENCODER1(unsigned char encoder1)
; {
	.dbline 1164
	mov R20,R16
	clr R21
	andi R20,3
	andi R21,0
	cpi R20,0
	cpc R20,R21
	breq L339
X41:
	cpi R20,1
	ldi R30,0
	cpc R21,R30
	breq L340
	cpi R20,2
	ldi R30,0
	cpc R21,R30
	breq L341
	xjmp L336
X42:
	.dbline 1164
; 	 switch (encoder1 & 0x03){
L339:
	.dbline 1166
; 	 case 0:
; 	 	shaft_encoder1 = 0;	   // encoder1 switch is pressed
	clr R2
	sts _shaft_encoder1,R2
	.dbline 1167
; 		break;
	xjmp L337
L340:
	.dbline 1169
; 	 case 1:
; 	 	shaft_encoder1 = 2;
	ldi R24,2
	sts _shaft_encoder1,R24
	.dbline 1170
; 		break;
	xjmp L337
L341:
	.dbline 1172
; 	 case 2:
; 	 	shaft_encoder1 = 1;
	ldi R24,1
	sts _shaft_encoder1,R24
	.dbline 1173
; 		break;
	xjmp L337
L336:
	.dbline 1175
	ldi R24,3
	sts _shaft_encoder1,R24
	.dbline 1176
L337:
	.dbline -2
L335:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbsym r encoder1 16 c
	.dbend
	.dbfunc e PROCESS_SHAFT_ENCODER1 _PROCESS_SHAFT_ENCODER1 fV
	.area func_lit(rom, con, rel)
L377:
	.word `L346
	.word `L347
	.word `L348
	.word `L349
	.word `L350
	.word `L351
	.word `L352
	.word `L353
	.word `L354
	.word `L355
	.word `L356
	.word `L357
	.word `L358
	.word `L359
	.word `L360
	.word `L361
	.word `L362
	.word `L363
	.word `L364
	.word `L365
	.word `L366
	.word `L367
	.word `L368
	.word `L369
	.word `L370
	.word `L371
	.word `L372
	.word `L373
	.word `L374
	.word `L375
	.word `L376
	.area text(rom, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
;          shaft -> R20
	.even
_PROCESS_SHAFT_ENCODER1::
	xcall push_gset1
	mov R20,R16
	.dbline -1
	.dbline 1180
; 	 default:
; 	 	shaft_encoder1 = 3;
; 		}	
; }
; /***************************************************************/
; void PROCESS_SHAFT_ENCODER1(unsigned char shaft)
; {
	.dbline 1183
	mov R2,R20
	clr R3
	lds R20,_encoder_state1
	clr R21
	add R20,R2
	adc R21,R3
	cpi R20,0
	ldi R30,0
	cpc R21,R30
	brge X44
	xjmp L343
X44:
	ldi R24,30
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brge X45
	xjmp L343
X45:
	ldi R16,2
	ldi R17,0
	movw R18,R20
	xcall empy16s
	movw R30,R16
	ldi R24,<L377
	ldi R25,>L377
	add R30,R24
	adc R31,R25
	elpm R0,Z+
	elpm R1,Z
	movw R30,R0
	ijmp
X43:
	.dbline 1183
; 	// i is the state machine status 
; 	 
; 	 switch (encoder_state1+shaft){
L346:
	.dbline 1185
; 	 case 0:
; 	 	  encoder_state1 = 0;
	clr R2
	sts _encoder_state1,R2
	.dbline 1186
; 		  break;
	xjmp L344
L347:
	.dbline 1188
; 	 case 1:
; 	 	  encoder_state1 = 20;
	ldi R24,20
	sts _encoder_state1,R24
	.dbline 1189
; 		  break;
	xjmp L344
L348:
	.dbline 1191
; 	 case 2: 
; 	 	  encoder_state1 = 8;
	ldi R24,8
	sts _encoder_state1,R24
	.dbline 1192
; 		  encoder_action1 = 1;
	ldi R24,1
	sts _encoder_action1,R24
	.dbline 1193
; 		  break;
	xjmp L344
L349:
	.dbline 1195
; 	 case 3:
; 	 	  encoder_state1 = 0;
	clr R2
	sts _encoder_state1,R2
	.dbline 1196
; 		  break;
	xjmp L344
L350:
	.dbline 1200
; 
; 
; 	 case 4:
; 	 	  encoder_state1 = 0;
	clr R2
	sts _encoder_state1,R2
	.dbline 1201
; 		  break;
	xjmp L344
L351:
	.dbline 1203
; 	 case 5:
; 	 	  encoder_state1 = 4;
	ldi R24,4
	sts _encoder_state1,R24
	.dbline 1204
; 		  break;
	xjmp L344
L352:
	.dbline 1206
; 	 case 6:
; 	 	  encoder_state1 = 4;
	ldi R24,4
	sts _encoder_state1,R24
	.dbline 1207
; 		  break;
	xjmp L344
L353:
	.dbline 1209
; 	 case 7:
; 	 	  encoder_state1 = 28;
	ldi R24,28
	sts _encoder_state1,R24
	.dbline 1210
; 		  break;
	xjmp L344
L354:
	.dbline 1214
; 
; 
; 	 case 8:
; 	 	  encoder_state1 = 16;
	ldi R24,16
	sts _encoder_state1,R24
	.dbline 1215
; 		  break;
	xjmp L344
L355:
	.dbline 1217
; 	 case 9:
; 	 	  encoder_state1 = 8;
	ldi R24,8
	sts _encoder_state1,R24
	.dbline 1218
; 		  break;
	xjmp L344
L356:
	.dbline 1220
; 	 case 10:
; 	 	  encoder_state1 = 8;
	ldi R24,8
	sts _encoder_state1,R24
	.dbline 1221
; 		  break;
	xjmp L344
L357:
	.dbline 1223
; 	 case 11:
; 	 	  encoder_state1 = 12;
	ldi R24,12
	sts _encoder_state1,R24
	.dbline 1224
; 		  break;
	xjmp L344
L358:
	.dbline 1228
; 
; 
; 	 case 12:
; 	 	  encoder_state1 = 12;
	ldi R24,12
	sts _encoder_state1,R24
	.dbline 1229
; 		  break;
	xjmp L344
L359:
	.dbline 1231
; 	 case 13:
; 	 	  encoder_state1 = 4;
	ldi R24,4
	sts _encoder_state1,R24
	.dbline 1232
; 		  break;
	xjmp L344
L360:
	.dbline 1234
; 	 case 14:
; 	 	  encoder_state1 = 24;
	ldi R24,24
	sts _encoder_state1,R24
	.dbline 1235
; 		  break;
	xjmp L344
L361:
	.dbline 1237
; 	 case 15:
; 	 	  encoder_state1 = 12;
	ldi R24,12
	sts _encoder_state1,R24
	.dbline 1238
; 		  break;
	xjmp L344
L362:
	.dbline 1242
; 
; 
; 	 case 16:
; 	 	  encoder_state1 = 16;
	ldi R24,16
	sts _encoder_state1,R24
	.dbline 1243
; 		  break;
	xjmp L344
L363:
	.dbline 1245
; 	 case 17:
; 	 	  encoder_state1 = 20;
	ldi R24,20
	sts _encoder_state1,R24
	.dbline 1246
; 		  encoder_action1 = 2;
	ldi R24,2
	sts _encoder_action1,R24
	.dbline 1247
; 		  break;
	xjmp L344
L364:
	.dbline 1249
; 	 case 18:
; 	 	  encoder_state1 = 8;
	ldi R24,8
	sts _encoder_state1,R24
	.dbline 1250
; 		  break;
	xjmp L344
L365:
	.dbline 1252
; 	 case 19:
; 	 	  encoder_state1 = 16;
	ldi R24,16
	sts _encoder_state1,R24
	.dbline 1253
; 		  break;
	xjmp L344
L366:
	.dbline 1257
; 
; 
; 	 case 20:
; 	 	  encoder_state1 = 0;
	clr R2
	sts _encoder_state1,R2
	.dbline 1258
; 		  break;
	xjmp L344
L367:
	.dbline 1260
; 	 case 21:
; 	 	  encoder_state1 = 20;
	ldi R24,20
	sts _encoder_state1,R24
	.dbline 1261
; 		  break;
	xjmp L344
L368:
	.dbline 1263
; 	 case 22:
; 	 	  encoder_state1 = 20;
	ldi R24,20
	sts _encoder_state1,R24
	.dbline 1264
; 		  break;
	xjmp L344
L369:
	.dbline 1266
; 	 case 23:
; 	 	  encoder_state1 = 28;
	ldi R24,28
	sts _encoder_state1,R24
	.dbline 1267
; 		  break;
	xjmp L344
L370:
	.dbline 1271
; 
; 
; 	 case 24:
; 	 	  encoder_state1 = 16;
	ldi R24,16
	sts _encoder_state1,R24
	.dbline 1272
; 		  break;
	xjmp L344
L371:
	.dbline 1274
; 	 case 25:
; 	 	  encoder_state1 = 24;
	ldi R24,24
	sts _encoder_state1,R24
	.dbline 1275
; 		  break;
	xjmp L344
L372:
	.dbline 1277
; 	 case 26:
; 	 	  encoder_state1 = 24;
	ldi R24,24
	sts _encoder_state1,R24
	.dbline 1278
; 		  break;
	xjmp L344
L373:
	.dbline 1280
; 	 case 27:
; 	 	  encoder_state1 = 12;
	ldi R24,12
	sts _encoder_state1,R24
	.dbline 1281
; 		  break;
	xjmp L344
L374:
	.dbline 1285
; 
; 
; 	 case 28:
; 	 	  encoder_state1 = 28;
	ldi R24,28
	sts _encoder_state1,R24
	.dbline 1286
; 		  break;
	xjmp L344
L375:
	.dbline 1288
; 	 case 29:
; 	 	  encoder_state1 = 4;
	ldi R24,4
	sts _encoder_state1,R24
	.dbline 1289
; 		  break;
	xjmp L344
L376:
	.dbline 1291
; 	 case 30:
; 	 	  encoder_state1 = 24;
	ldi R24,24
	sts _encoder_state1,R24
	.dbline 1292
; 		  break;
	xjmp L344
L343:
	.dbline 1294
	ldi R24,28
	sts _encoder_state1,R24
	.dbline 1295
L344:
	.dbline -2
L342:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbsym r shaft 20 c
	.dbend
	.dbfunc e TEST_ENCODER1 _TEST_ENCODER1 fC
; encoder_status -> R16
	.even
_TEST_ENCODER1::
	.dbline -1
	.dbline 1299
; 	 default:
; 	 	  encoder_state1 = 28;
; 	}
; }
; /**************************************************************/
; signed char TEST_ENCODER1(signed char encoder_status)
; {
	.dbline 1300
; 	 if (encoder_status == 1){		// portb,0
	cpi R16,1
	brne L379
	.dbline 1300
	.dbline 1301
; 	 	PORTB |= 0x01;	   // encoder1 switch is pressed
	sbi 0x18,0
	.dbline 1304
; 	 	//sprintf(line2,"Encoder 1 CKWSE ");
; 		//OPTREX_lcd_display(line1,line2);
; 		}
	xjmp L380
L379:
	.dbline 1305
; 	else if (encoder_status == 2){
	cpi R16,2
	brne L381
	.dbline 1305
	.dbline 1306
; 		PORTB &= ~0x01;	   // encoder1 switch is not pressed
	cbi 0x18,0
	.dbline 1309
; 		//sprintf(line2,"Encoder 1 CCKWSE");
; 		//OPTREX_lcd_display(line1,line2);
; 		}
L381:
L380:
	.dbline 1310
; 	encoder_status = 0;
	clr R16
	.dbline 1311
; 	return encoder_status;
	.dbline -2
L378:
	.dbline 0 ; func end
	ret
	.dbsym r encoder_status 16 C
	.dbend
	.dbfunc e READ_ENCODER2 _READ_ENCODER2 fc
;              i -> R16
	.even
_READ_ENCODER2::
	.dbline -1
	.dbline 1319
; }
; /***** THIS IS THE END OF THE SHAFT ENCODER 1 SUBROUTINES ******/
; 
; /***************************************************************/
; /*	This is the section for the SHAFT Encoder 2	       */
; /***************************************************************/
; unsigned char READ_ENCODER2(void)
; {
	.dbline 1324
; 	 unsigned char i;
; 	 
; 	  /* Read Porte pins */
; 
; 	 i = PINE;
	in R16,0x1
	.dbline 1326
; 	 
; 	 return i;
	.dbline -2
L383:
	.dbline 0 ; func end
	ret
	.dbsym r i 16 c
	.dbend
	.dbfunc e TRANSLATE_ENCODER2 _TRANSLATE_ENCODER2 fV
;       encoder2 -> R20
	.even
_TRANSLATE_ENCODER2::
	xcall push_gset1
	mov R20,R16
	.dbline -1
	.dbline 1330
; }	 	 
; /**************************************************************/
; void TRANSLATE_ENCODER2(unsigned char encoder2)
; {
	.dbline 1331
; 	 if ((encoder2 & 0x10) == 0){
	sbrc R20,4
	rjmp L385
	.dbline 1331
	.dbline 1332
; 	  	if (release2 == 0 && switch2 == 0){
	lds R2,_release2
	tst R2
	breq X47
	xjmp L386
X47:
	lds R2,_switch2
	lds R3,_switch2+1
	tst R2
	breq X48
	xjmp L386
X48:
	tst R3
	breq X49
	xjmp L386
X49:
X46:
	.dbline 1332
	.dbline 1333
; 		   switch2 = 1;	   // encoder2 switch is pressed
	ldi R24,1
	ldi R25,0
	sts _switch2+1,R25
	sts _switch2,R24
	.dbline 1345
; 		   //need to store previous data for volume
; 		/*   if (switch1 == 1){
; 		   	  if (screen == 0){
; 			  	 OPTREX_lcd_display(line3,line4); //show the status information
; 				 screen = 1;						//go back to initial screen next time
; 				 }
; 			  else{
; 			  	 OPTREX_lcd_display(line1,line2); //go back to audio volume information
; 				 screen = 0;
; 				 }
; 			} */
; 		   if (mute == 0){
	lds R2,_mute
	tst R2
	brne L389
	.dbline 1345
	.dbline 1346
; 		   	 mute = 1;
	sts _mute,R24
	.dbline 1347
; 			 OPTREX_lcd_display(line4, mute_temp);
	ldi R18,<_mute_temp
	ldi R19,>_mute_temp
	ldi R16,<_line4
	ldi R17,>_line4
	xcall _OPTREX_lcd_display
	.dbline 1348
; 			 screen = 1;
	ldi R24,1
	sts _screen,R24
	.dbline 1349
; 			 volume_check = 1;
	sts _volume_check,R24
	.dbline 1350
; 			 mute_level = volume;
	lds R2,_volume
	sts _mute_level,R2
	.dbline 1351
; 			 level = 0;
	clr R2
	sts _level,R2
	.dbline 1352
; 			 }
	xjmp L386
L389:
	.dbline 1353
; 			else{
	.dbline 1354
; 		   	 OPTREX_lcd_display(line4, line5);
	ldi R18,<_line5
	ldi R19,>_line5
	ldi R16,<_line4
	ldi R17,>_line4
	xcall _OPTREX_lcd_display
	.dbline 1355
; 			 mute = 0;
	clr R2
	sts _mute,R2
	.dbline 1356
; 			 screen = 1;
	ldi R24,1
	sts _screen,R24
	.dbline 1357
; 			 volume_check = 1;
	sts _volume_check,R24
	.dbline 1358
; 			 level = mute_level;
	lds R2,_mute_level
	sts _level,R2
	.dbline 1359
; 			 }
	.dbline 1360
; 		}
	.dbline 1361
; 	}
	xjmp L386
L385:
	.dbline 1362
; 	else{
	.dbline 1364
; 		//switch2 = 0;	   // encoder2 switch is not pressed
; 		if (switch2 == 1)
	lds R24,_switch2
	lds R25,_switch2+1
	cpi R24,1
	ldi R30,0
	cpc R25,R30
	brne L391
	.dbline 1365
; 		   release2 = 1;
	ldi R24,1
	sts _release2,R24
L391:
	.dbline 1366
L386:
	.dbline -2
L384:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbsym r encoder2 20 c
	.dbend
	.dbfunc e DEBOUNCE_ENCODER2 _DEBOUNCE_ENCODER2 fV
	.even
_DEBOUNCE_ENCODER2::
	.dbline -1
	.dbline 1370
; 	}
; }	
; /**************************************************************/
; void DEBOUNCE_ENCODER2(void)
; {
	.dbline 1371
;  if (release2 == 1){
	lds R24,_release2
	cpi R24,1
	brne L394
	.dbline 1371
	.dbline 1372
;  	if (switch2_counter < SWITCH2_DEBOUNCE)
	lds R24,_switch2_counter
	cpi R24,255
	brsh L396
	.dbline 1373
; 	   ++switch2_counter;
	subi R24,255    ; addi 1
	sts _switch2_counter,R24
	xjmp L397
L396:
	.dbline 1374
; 	else{
	.dbline 1375
; 		switch2_counter = 0;
	clr R2
	sts _switch2_counter,R2
	.dbline 1376
; 		release2 = 0;
	sts _release2,R2
	.dbline 1377
; 		switch2 = 0;
	clr R3
	sts _switch2+1,R3
	sts _switch2,R2
	.dbline 1378
; 		}
L397:
	.dbline 1379
L394:
	.dbline -2
L393:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e TRANSLATE_SHAFT_ENCODER2 _TRANSLATE_SHAFT_ENCODER2 fV
;       encoder2 -> R16
	.even
_TRANSLATE_SHAFT_ENCODER2::
	xcall push_gset1
	.dbline -1
	.dbline 1383
; 	}
; }
; /**************************************************************/
; void TRANSLATE_SHAFT_ENCODER2(unsigned char encoder2)
; {
	.dbline 1384
; 	 switch (encoder2 & 0x0C){
	mov R20,R16
	clr R21
	andi R20,12
	andi R21,0
	cpi R20,4
	ldi R30,0
	cpc R21,R30
	breq L403
	ldi R24,4
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brlt L406
L405:
	cpi R20,0
	cpc R20,R21
	breq L402
X50:
	xjmp L399
L406:
	cpi R20,8
	ldi R30,0
	cpc R21,R30
	breq L404
	xjmp L399
X51:
	.dbline 1384
L402:
	.dbline 1386
; 	 case 0:
; 	 	shaft_encoder2 = 0;	   // encoder1 switch is pressed
	clr R2
	sts _shaft_encoder2,R2
	.dbline 1387
; 		break;
	xjmp L400
L403:
	.dbline 1389
; 	 case 4:
; 	 	shaft_encoder2 = 1;
	ldi R24,1
	sts _shaft_encoder2,R24
	.dbline 1390
; 		break;
	xjmp L400
L404:
	.dbline 1392
; 	 case 8:
; 	 	shaft_encoder2 = 2;
	ldi R24,2
	sts _shaft_encoder2,R24
	.dbline 1393
; 		break;
	xjmp L400
L399:
	.dbline 1395
	ldi R24,3
	sts _shaft_encoder2,R24
	.dbline 1396
L400:
	.dbline -2
L398:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbsym r encoder2 16 c
	.dbend
	.dbfunc e PROCESS_SHAFT_ENCODER2_FINE _PROCESS_SHAFT_ENCODER2_FINE fV
	.area func_lit(rom, con, rel)
L464:
	.word `L415
	.word `L418
	.word `L419
	.word `L422
	.word `L423
	.word `L424
	.word `L427
	.word `L428
	.word `L429
	.word `L430
	.word `L431
	.word `L434
	.word `L435
	.word `L436
	.word `L437
	.word `L438
	.word `L441
	.word `L442
	.word `L445
	.word `L446
	.word `L447
	.word `L448
	.word `L451
	.word `L452
	.word `L453
	.word `L454
	.word `L455
	.word `L458
	.word `L459
	.word `L460
	.word `L461
	.area text(rom, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
;          shaft -> R20
	.even
_PROCESS_SHAFT_ENCODER2_FINE::
	xcall push_gset1
	mov R20,R16
	.dbline -1
	.dbline 1411
; 	 default:
; 	 	shaft_encoder2 = 3;
; 		}	
; }		
; 
; /***************************************************************/
; /* This routine is used for fine volume changes +/-1 per       */
; /* 360 degree rotation.  Once the volume changes are more than */
; /* a THRESHOLD in a time frame than it will assume that the    */
; /* user wish to for a large volume change, up to +/- 4.		   */
; /* ENCODER_COUNTER is the time frame threshold.				   */
; /* FINE_THRESHOLD is the value change threshold.			   */
; /* counter increments if in a static state.					   */
; /* FINE_counter increments after every volume change.		   */
; /***************************************************************/
; 
; void PROCESS_SHAFT_ENCODER2_FINE(unsigned char shaft)
; {
	.dbline 1412
; 	if ((counter >= ENCODER_COUNTER) && (LARGE_change == 1)){
	lds R24,_counter
	cpi R24,20
	brlo L408
	lds R24,_LARGE_change
	cpi R24,1
	brne L408
	.dbline 1412
	.dbline 1414
; 	// i is the state machine status
; 	 FINE_change = DOWN;		  	//fine volume change is enabled
	ldi R24,2
	sts _FINE_change,R24
	.dbline 1415
; 	 LARGE_change = 0;		  		//large volume change is disabled
	clr R2
	sts _LARGE_change,R2
	.dbline 1416
; 	 encoder_state2_fine = encoder_state2_large; //transfer over the encoder state 
	lds R2,_encoder_state2_large
	sts _encoder_state2_fine,R2
	.dbline 1417
; 	 }
	xjmp L409
L408:
	.dbline 1419
; 	 
; 	else if ((counter >= ENCODER_COUNTER) && (FINE_change != 0)){
	lds R24,_counter
	cpi R24,20
	brsh X53
	xjmp L410
X53:
	lds R2,_FINE_change
	tst R2
	brne X54
	xjmp L410
X54:
	.dbline 1419
	.dbline 1420
	mov R2,R20
	clr R3
	lds R20,_encoder_state2_fine
	clr R21
	add R20,R2
	adc R21,R3
	cpi R20,0
	ldi R30,0
	cpc R21,R30
	brge X55
	xjmp L412
X55:
	ldi R24,30
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brge X56
	xjmp L412
X56:
	ldi R16,2
	ldi R17,0
	movw R18,R20
	xcall empy16s
	movw R30,R16
	ldi R24,<L464
	ldi R25,>L464
	add R30,R24
	adc R31,R25
	elpm R0,Z+
	elpm R1,Z
	movw R30,R0
	ijmp
X52:
	.dbline 1420
; 	 switch (encoder_state2_fine+shaft){
L415:
	.dbline 1422
; 	 case 0:
; 	 	  encoder_state2_fine = 0;
	clr R2
	sts _encoder_state2_fine,R2
	.dbline 1423
; 		  if (counter < ENCODER_MAX)		//if counter is hits ceiling do nothing
	lds R24,_counter
	cpi R24,254
	brlo X57
	xjmp L413
X57:
	.dbline 1424
; 		   	 ++counter;						//increment counter
	subi R24,255    ; addi 1
	sts _counter,R24
	.dbline 1425
; 		  break;
	xjmp L413
L418:
	.dbline 1427
; 	 case 1:
; 	 	  encoder_state2_fine = 20;
	ldi R24,20
	sts _encoder_state2_fine,R24
	.dbline 1428
; 		  break;
	xjmp L413
L419:
	.dbline 1430
; 	 case 2:
; 	 	  encoder_state2_fine = 8;
	ldi R24,8
	sts _encoder_state2_fine,R24
	.dbline 1431
; 		  encoder_action2 = 1;
	ldi R24,1
	sts _encoder_action2,R24
	.dbline 1433
; 		  //counter = 0;
; 		  FINE_change = UP;
	sts _FINE_change,R24
	.dbline 1434
; 		  ++FINE_counter;
	lds R24,_FINE_counter
	subi R24,255    ; addi 1
	sts _FINE_counter,R24
	.dbline 1435
; 		  if (FINE_counter > FINE_THRESHOLD)
	ldi R24,10
	lds R2,_FINE_counter
	cp R24,R2
	brlo X58
	xjmp L413
X58:
	.dbline 1436
; 		  	 counter = 0; 
	clr R2
	sts _counter,R2
	.dbline 1437
; 		  break;
	xjmp L413
L422:
	.dbline 1439
; 	 case 3:
; 	 	  encoder_state2_fine = 0;
	clr R2
	sts _encoder_state2_fine,R2
	.dbline 1440
; 		  break;
	xjmp L413
L423:
	.dbline 1444
; 
; 
; 	 case 4:
; 	 	  encoder_state2_fine = 0;
	clr R2
	sts _encoder_state2_fine,R2
	.dbline 1446
; 		  //encoder_action2 = 1;
; 		  break;
	xjmp L413
L424:
	.dbline 1448
; 	 case 5:
; 	 	  encoder_state2_fine = 4;
	ldi R24,4
	sts _encoder_state2_fine,R24
	.dbline 1449
; 		  if (counter < ENCODER_MAX)		//if counter is hits ceiling do nothing
	lds R24,_counter
	cpi R24,254
	brlo X59
	xjmp L413
X59:
	.dbline 1450
; 		   	 ++counter;						//increment counter
	subi R24,255    ; addi 1
	sts _counter,R24
	.dbline 1451
; 		  break;
	xjmp L413
L427:
	.dbline 1453
; 	 case 6:
; 	 	  encoder_state2_fine = 4;
	ldi R24,4
	sts _encoder_state2_fine,R24
	.dbline 1454
; 		  break;
	xjmp L413
L428:
	.dbline 1456
; 	 case 7:
; 	 	  encoder_state2_fine = 28;
	ldi R24,28
	sts _encoder_state2_fine,R24
	.dbline 1457
; 		  break;
	xjmp L413
L429:
	.dbline 1461
; 
; 
; 	 case 8:
; 	 	  encoder_state2_fine = 16;
	ldi R24,16
	sts _encoder_state2_fine,R24
	.dbline 1462
; 		  break;
	xjmp L413
L430:
	.dbline 1464
; 	 case 9:
; 	 	  encoder_state2_fine = 8;
	ldi R24,8
	sts _encoder_state2_fine,R24
	.dbline 1465
; 		  break;
	xjmp L413
L431:
	.dbline 1467
; 	 case 10:
; 	 	  encoder_state2_fine = 8;
	ldi R24,8
	sts _encoder_state2_fine,R24
	.dbline 1468
; 		  if (counter < ENCODER_MAX)		//if counter is hits ceiling do nothing
	lds R24,_counter
	cpi R24,254
	brlo X60
	xjmp L413
X60:
	.dbline 1469
; 		   	 ++counter;						//increment counter
	subi R24,255    ; addi 1
	sts _counter,R24
	.dbline 1470
; 		  break;
	xjmp L413
L434:
	.dbline 1472
; 	 case 11:
; 	 	  encoder_state2_fine = 12;
	ldi R24,12
	sts _encoder_state2_fine,R24
	.dbline 1474
; 		  //encoder_action2 = 1;
; 		  break;
	xjmp L413
L435:
	.dbline 1478
; 
; 
; 	 case 12:
; 	 	  encoder_state2_fine = 12;
	ldi R24,12
	sts _encoder_state2_fine,R24
	.dbline 1479
; 		  break;
	xjmp L413
L436:
	.dbline 1481
; 	 case 13:
; 	 	  encoder_state2_fine = 4;
	ldi R24,4
	sts _encoder_state2_fine,R24
	.dbline 1483
; 		  //encoder_action2 = 1;
; 		  break;
	xjmp L413
L437:
	.dbline 1485
; 	 case 14:
; 	 	  encoder_state2_fine = 24;
	ldi R24,24
	sts _encoder_state2_fine,R24
	.dbline 1486
; 		  break;
	xjmp L413
L438:
	.dbline 1488
; 	 case 15:
; 	 	  encoder_state2_fine = 12;
	ldi R24,12
	sts _encoder_state2_fine,R24
	.dbline 1489
; 		  if (counter < ENCODER_MAX)		//if counter is hits ceiling do nothing
	lds R24,_counter
	cpi R24,254
	brlo X61
	xjmp L413
X61:
	.dbline 1490
; 		   	 ++counter;						//increment counter
	subi R24,255    ; addi 1
	sts _counter,R24
	.dbline 1491
; 		  break;
	xjmp L413
L441:
	.dbline 1495
; 
; 
; 	 case 16:
; 	 	  encoder_state2_fine = 16;
	ldi R24,16
	sts _encoder_state2_fine,R24
	.dbline 1496
; 		  break;
	xjmp L413
L442:
	.dbline 1498
; 	 case 17:
; 	 	  encoder_state2_fine = 20;
	ldi R24,20
	sts _encoder_state2_fine,R24
	.dbline 1499
; 		  encoder_action2 = 2;
	ldi R24,2
	sts _encoder_action2,R24
	.dbline 1501
; 		  //counter = 0;
; 		  FINE_change = DOWN;
	sts _FINE_change,R24
	.dbline 1502
; 		  ++FINE_counter;
	lds R24,_FINE_counter
	subi R24,255    ; addi 1
	sts _FINE_counter,R24
	.dbline 1503
; 		  if (FINE_counter > FINE_THRESHOLD)
	ldi R24,10
	lds R2,_FINE_counter
	cp R24,R2
	brlo X62
	xjmp L413
X62:
	.dbline 1504
; 		  	 counter = 0; 
	clr R2
	sts _counter,R2
	.dbline 1505
; 		  break;
	xjmp L413
L445:
	.dbline 1507
; 	 case 18:
; 	 	  encoder_state2_fine = 8;
	ldi R24,8
	sts _encoder_state2_fine,R24
	.dbline 1508
; 		  break;
	xjmp L413
L446:
	.dbline 1510
; 	 case 19:
; 	 	  encoder_state2_fine = 16;
	ldi R24,16
	sts _encoder_state2_fine,R24
	.dbline 1511
; 		  break;
	xjmp L413
L447:
	.dbline 1515
; 
; 
; 	 case 20:
; 	 	  encoder_state2_fine = 0;
	clr R2
	sts _encoder_state2_fine,R2
	.dbline 1516
; 		  break;
	xjmp L413
L448:
	.dbline 1518
; 	 case 21:
; 	 	  encoder_state2_fine = 20;
	ldi R24,20
	sts _encoder_state2_fine,R24
	.dbline 1519
; 		  if (counter < ENCODER_MAX)		//if counter is hits ceiling do nothing
	lds R24,_counter
	cpi R24,254
	brlo X63
	xjmp L413
X63:
	.dbline 1520
; 		   	 ++counter;						//increment counter
	subi R24,255    ; addi 1
	sts _counter,R24
	.dbline 1521
; 		  break;
	xjmp L413
L451:
	.dbline 1523
; 	 case 22:
; 	 	  encoder_state2_fine = 20;
	ldi R24,20
	sts _encoder_state2_fine,R24
	.dbline 1524
; 		  break;
	xjmp L413
L452:
	.dbline 1526
; 	 case 23:
; 	 	  encoder_state2_fine = 28;
	ldi R24,28
	sts _encoder_state2_fine,R24
	.dbline 1528
; 		  //encoder_action2 = 2;
; 		  break;
	xjmp L413
L453:
	.dbline 1532
; 
; 
; 	 case 24:
; 	 	  encoder_state2_fine = 16;
	ldi R24,16
	sts _encoder_state2_fine,R24
	.dbline 1534
; 		  //encoder_action2 = 2;
; 		  break;
	xjmp L413
L454:
	.dbline 1536
; 	 case 25:
; 	 	  encoder_state2_fine = 24;
	ldi R24,24
	sts _encoder_state2_fine,R24
	.dbline 1537
; 		  break;
	xjmp L413
L455:
	.dbline 1539
; 	 case 26:
; 	 	  encoder_state2_fine = 24;
	ldi R24,24
	sts _encoder_state2_fine,R24
	.dbline 1540
; 		  if (counter < ENCODER_MAX)		//if counter is hits ceiling do nothing
	lds R24,_counter
	cpi R24,254
	brsh L413
	.dbline 1541
; 		   	 ++counter;						//increment counter
	subi R24,255    ; addi 1
	sts _counter,R24
	.dbline 1542
; 		  break;
	xjmp L413
L458:
	.dbline 1544
; 	 case 27:
; 	 	  encoder_state2_fine = 12;
	ldi R24,12
	sts _encoder_state2_fine,R24
	.dbline 1545
; 		  break;
	xjmp L413
L459:
	.dbline 1549
; 
; 
; 	 case 28:
; 	 	  encoder_state2_fine = 28;
	ldi R24,28
	sts _encoder_state2_fine,R24
	.dbline 1550
; 		  break;
	xjmp L413
L460:
	.dbline 1552
; 	 case 29:
; 	 	  encoder_state2_fine = 4;
	ldi R24,4
	sts _encoder_state2_fine,R24
	.dbline 1553
; 		  break;
	xjmp L413
L461:
	.dbline 1555
; 	 case 30:
; 	 	  encoder_state2_fine = 24;
	ldi R24,24
	sts _encoder_state2_fine,R24
	.dbline 1557
; 		  //encoder_action2 = 2;
; 		  break;
	xjmp L413
L412:
	.dbline 1559
; 	 default:
; 	 	  encoder_state2_fine = 28;
	ldi R24,28
	sts _encoder_state2_fine,R24
	.dbline 1560
; 		  if (counter < ENCODER_MAX)		//if counter is hits ceiling do nothing
	lds R24,_counter
	cpi R24,254
	brsh L462
	.dbline 1561
; 		   	 ++counter;						//increment counter
	subi R24,255    ; addi 1
	sts _counter,R24
L462:
	.dbline 1562
; 		  }
L413:
	.dbline 1563
; 	}
L410:
L409:
	.dbline -2
L407:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbsym r shaft 20 c
	.dbend
	.dbfunc e PROCESS_SHAFT_ENCODER2_LARGE _PROCESS_SHAFT_ENCODER2_LARGE fV
	.area func_lit(rom, con, rel)
L538:
	.word `L475
	.word `L478
	.word `L479
	.word `L480
	.word `L483
	.word `L484
	.word `L487
	.word `L490
	.word `L491
	.word `L492
	.word `L495
	.word `L498
	.word `L499
	.word `L502
	.word `L503
	.word `L504
	.word `L507
	.word `L510
	.word `L511
	.word `L512
	.word `L515
	.word `L516
	.word `L519
	.word `L522
	.word `L523
	.word `L524
	.word `L527
	.word `L530
	.word `L531
	.word `L534
	.word `L535
	.area text(rom, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
;          shaft -> R20
	.even
_PROCESS_SHAFT_ENCODER2_LARGE::
	xcall push_gset1
	mov R20,R16
	.dbline -1
	.dbline 1573
; }
; /***************************************************************/
; /* This routine is used for large volume changes of +/-4 per   */
; /* 360 degrees. If no volume changes occur in time frame, it   */
; /* is assumed that the user plan for fine volume change. 	   */
; /* ENCODER_COUNTER is the time frame threshold.				   */
; /* counter increments every time held in a static state.	   */
; /***************************************************************/
; void PROCESS_SHAFT_ENCODER2_LARGE(unsigned char shaft)
; {
	.dbline 1574
; 	 if ((counter < ENCODER_COUNTER) && (FINE_change != 0) && (FINE_counter > FINE_THRESHOLD)){
	lds R24,_counter
	cpi R24,20
	brsh L466
	lds R2,_FINE_change
	tst R2
	breq L466
	ldi R24,10
	lds R2,_FINE_counter
	cp R24,R2
	brsh L466
	.dbline 1574
	.dbline 1576
; 	// i is the state machine status
; 	   LARGE_change = 1;		  //large volume change is enbled
	ldi R24,1
	sts _LARGE_change,R24
	.dbline 1577
; 	   if (FINE_change == DOWN){
	lds R24,_FINE_change
	cpi R24,2
	brne L468
	.dbline 1577
	.dbline 1578
; 	      encoder_state2_large = 0; //0
	clr R2
	sts _encoder_state2_large,R2
	.dbline 1579
; 		  FINE_change = 0;		  //fine volume change is disabled
	sts _FINE_change,R2
	.dbline 1580
; 		  FINE_counter = 0;
	sts _FINE_counter,R2
	.dbline 1581
; 	 	  shaft = 0;
	clr R20
	.dbline 1582
; 		  }
	xjmp L469
L468:
	.dbline 1583
; 	   else{
	.dbline 1584
; 	   	  encoder_state2_large = 16; //16
	ldi R24,16
	sts _encoder_state2_large,R24
	.dbline 1585
; 		  FINE_change = 0;	   	  //fine volume change is disabled
	clr R2
	sts _FINE_change,R2
	.dbline 1586
; 		  FINE_counter = 0;
	sts _FINE_counter,R2
	.dbline 1587
; 		  shaft = 0;
	clr R20
	.dbline 1588
; 		  }
L469:
	.dbline 1589
; 	}
L466:
	.dbline 1590
; 	if ((counter < ENCODER_COUNTER) && (LARGE_change == 1)){
	lds R24,_counter
	cpi R24,20
	brlo X65
	xjmp L470
X65:
	lds R24,_LARGE_change
	cpi R24,1
	breq X66
	xjmp L470
X66:
	.dbline 1590
	.dbline 1594
	mov R2,R20
	clr R3
	lds R20,_encoder_state2_large
	clr R21
	add R20,R2
	adc R21,R3
	cpi R20,0
	ldi R30,0
	cpc R21,R30
	brge X67
	xjmp L472
X67:
	ldi R24,30
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brge X68
	xjmp L472
X68:
	ldi R16,2
	ldi R17,0
	movw R18,R20
	xcall empy16s
	movw R30,R16
	ldi R24,<L538
	ldi R25,>L538
	add R30,R24
	adc R31,R25
	elpm R0,Z+
	elpm R1,Z
	movw R30,R0
	ijmp
X64:
	.dbline 1594
; 		   
; 	// i is the state machine status
; 	 
; 	 switch (encoder_state2_large+shaft){
L475:
	.dbline 1596
; 	 case 0:
; 	 	  encoder_state2_large = 0;
	clr R2
	sts _encoder_state2_large,R2
	.dbline 1597
; 		  if (counter < ENCODER_MAX)		//if counter is hits ceiling do nothing
	lds R24,_counter
	cpi R24,254
	brlo X69
	xjmp L473
X69:
	.dbline 1598
; 		   	 ++counter;						//increment counter
	subi R24,255    ; addi 1
	sts _counter,R24
	.dbline 1599
; 		  break;
	xjmp L473
L478:
	.dbline 1601
; 	 case 1:
; 	 	  encoder_state2_large = 20;
	ldi R24,20
	sts _encoder_state2_large,R24
	.dbline 1602
; 		  break;
	xjmp L473
L479:
	.dbline 1604
; 	 case 2:
; 	 	  encoder_state2_large = 8;
	ldi R24,8
	sts _encoder_state2_large,R24
	.dbline 1605
; 		  encoder_action2 = 1;
	ldi R24,1
	sts _encoder_action2,R24
	.dbline 1606
; 		  counter = 0;	  	  				//user has used encoder reset counter for large change
	clr R2
	sts _counter,R2
	.dbline 1607
; 		  break;
	xjmp L473
L480:
	.dbline 1609
; 	 case 3:
; 	 	  encoder_state2_large = 0;
	clr R2
	sts _encoder_state2_large,R2
	.dbline 1610
; 		  if (counter < ENCODER_MAX)		//if counter is hits ceiling do nothing
	lds R24,_counter
	cpi R24,254
	brlo X70
	xjmp L473
X70:
	.dbline 1611
; 		   	 ++counter;						//increment counter
	subi R24,255    ; addi 1
	sts _counter,R24
	.dbline 1612
; 		  break;
	xjmp L473
L483:
	.dbline 1616
; 
; 
; 	 case 4:
; 	 	  encoder_state2_large = 0;
	clr R2
	sts _encoder_state2_large,R2
	.dbline 1617
; 		  encoder_action2 = 1;
	ldi R24,1
	sts _encoder_action2,R24
	.dbline 1618
; 		  counter = 0;	  	  				//user has used encoder reset counter for large change
	sts _counter,R2
	.dbline 1619
; 		  break;
	xjmp L473
L484:
	.dbline 1621
; 	 case 5:
; 	 	  encoder_state2_large = 4;
	ldi R24,4
	sts _encoder_state2_large,R24
	.dbline 1622
; 		  if (counter < ENCODER_MAX)		//if counter is hits ceiling do nothing
	lds R24,_counter
	cpi R24,254
	brlo X71
	xjmp L473
X71:
	.dbline 1623
; 		   	 ++counter;						//increment counter
	subi R24,255    ; addi 1
	sts _counter,R24
	.dbline 1624
; 		  break;
	xjmp L473
L487:
	.dbline 1626
; 	 case 6:
; 	 	  encoder_state2_large = 4;
	ldi R24,4
	sts _encoder_state2_large,R24
	.dbline 1627
; 		  if (counter < ENCODER_MAX)		//if counter is hits ceiling do nothing
	lds R24,_counter
	cpi R24,254
	brlo X72
	xjmp L473
X72:
	.dbline 1628
; 		   	 ++counter;						//increment counter
	subi R24,255    ; addi 1
	sts _counter,R24
	.dbline 1629
; 		  break;
	xjmp L473
L490:
	.dbline 1631
; 	 case 7:
; 	 	  encoder_state2_large = 28;
	ldi R24,28
	sts _encoder_state2_large,R24
	.dbline 1632
; 		  break;
	xjmp L473
L491:
	.dbline 1636
; 
; 
; 	 case 8:
; 	 	  encoder_state2_large = 16;
	ldi R24,16
	sts _encoder_state2_large,R24
	.dbline 1637
; 		  break;
	xjmp L473
L492:
	.dbline 1639
; 	 case 9:
; 	 	  encoder_state2_large = 8;
	ldi R24,8
	sts _encoder_state2_large,R24
	.dbline 1640
; 		  if (counter < ENCODER_MAX)		//if counter is hits ceiling do nothing
	lds R24,_counter
	cpi R24,254
	brlo X73
	xjmp L473
X73:
	.dbline 1641
; 		   	 ++counter;						//increment counter
	subi R24,255    ; addi 1
	sts _counter,R24
	.dbline 1642
; 		  break;
	xjmp L473
L495:
	.dbline 1644
; 	 case 10:
; 	 	  encoder_state2_large = 8;
	ldi R24,8
	sts _encoder_state2_large,R24
	.dbline 1645
; 		  if (counter < ENCODER_MAX)		//if counter is hits ceiling do nothing
	lds R24,_counter
	cpi R24,254
	brlo X74
	xjmp L473
X74:
	.dbline 1646
; 		   	 ++counter;						//increment counter
	subi R24,255    ; addi 1
	sts _counter,R24
	.dbline 1647
; 		  break;
	xjmp L473
L498:
	.dbline 1649
; 	 case 11:
; 	 	  encoder_state2_large = 12;
	ldi R24,12
	sts _encoder_state2_large,R24
	.dbline 1650
; 		  encoder_action2 = 1;
	ldi R24,1
	sts _encoder_action2,R24
	.dbline 1651
; 		  counter = 0;	  	  				//user has used encoder reset counter for large change
	clr R2
	sts _counter,R2
	.dbline 1652
; 		  break;
	xjmp L473
L499:
	.dbline 1656
; 
; 
; 	 case 12:
; 	 	  encoder_state2_large = 12;
	ldi R24,12
	sts _encoder_state2_large,R24
	.dbline 1657
; 		  if (counter < ENCODER_MAX)		//if counter is hits ceiling do nothing
	lds R24,_counter
	cpi R24,254
	brlo X75
	xjmp L473
X75:
	.dbline 1658
; 		   	 ++counter;						//increment counter
	subi R24,255    ; addi 1
	sts _counter,R24
	.dbline 1659
; 		  break;
	xjmp L473
L502:
	.dbline 1661
; 	 case 13:
; 	 	  encoder_state2_large = 4;
	ldi R24,4
	sts _encoder_state2_large,R24
	.dbline 1662
; 		  encoder_action2 = 1;
	ldi R24,1
	sts _encoder_action2,R24
	.dbline 1663
; 		  counter = 0;	  	  				//user has used encoder reset counter for large change
	clr R2
	sts _counter,R2
	.dbline 1664
; 		  break;
	xjmp L473
L503:
	.dbline 1666
; 	 case 14:
; 	 	  encoder_state2_large = 24;
	ldi R24,24
	sts _encoder_state2_large,R24
	.dbline 1667
; 		  break;
	xjmp L473
L504:
	.dbline 1669
; 	 case 15:
; 	 	  encoder_state2_large = 12;
	ldi R24,12
	sts _encoder_state2_large,R24
	.dbline 1670
; 		  if (counter < ENCODER_MAX)		//if counter is hits ceiling do nothing
	lds R24,_counter
	cpi R24,254
	brlo X76
	xjmp L473
X76:
	.dbline 1671
; 		   	 ++counter;						//increment counter
	subi R24,255    ; addi 1
	sts _counter,R24
	.dbline 1672
; 		  break;
	xjmp L473
L507:
	.dbline 1676
; 
; 
; 	 case 16:
; 	 	  encoder_state2_large = 16;
	ldi R24,16
	sts _encoder_state2_large,R24
	.dbline 1677
; 		  if (counter < ENCODER_MAX)		//if counter is hits ceiling do nothing
	lds R24,_counter
	cpi R24,254
	brlo X77
	xjmp L473
X77:
	.dbline 1678
; 		   	 ++counter;						//increment counter
	subi R24,255    ; addi 1
	sts _counter,R24
	.dbline 1679
; 		  break;
	xjmp L473
L510:
	.dbline 1681
; 	 case 17:
; 	 	  encoder_state2_large = 20;
	ldi R24,20
	sts _encoder_state2_large,R24
	.dbline 1682
; 		  encoder_action2 = 2;
	ldi R24,2
	sts _encoder_action2,R24
	.dbline 1683
; 		  counter = 0;	  	  				//user has used encoder reset counter for large change
	clr R2
	sts _counter,R2
	.dbline 1684
; 		  break;
	xjmp L473
L511:
	.dbline 1686
; 	 case 18:
; 	 	  encoder_state2_large = 8;
	ldi R24,8
	sts _encoder_state2_large,R24
	.dbline 1687
; 		  break;
	xjmp L473
L512:
	.dbline 1689
; 	 case 19:
; 	 	  encoder_state2_large = 16;
	ldi R24,16
	sts _encoder_state2_large,R24
	.dbline 1690
; 		  if (counter < ENCODER_MAX)		//if counter is hits ceiling do nothing
	lds R24,_counter
	cpi R24,254
	brlo X78
	xjmp L473
X78:
	.dbline 1691
; 		   	 ++counter;						//increment counter
	subi R24,255    ; addi 1
	sts _counter,R24
	.dbline 1692
; 		  break;
	xjmp L473
L515:
	.dbline 1696
; 
; 
; 	 case 20:
; 	 	  encoder_state2_large = 0;
	clr R2
	sts _encoder_state2_large,R2
	.dbline 1697
; 		  break;
	xjmp L473
L516:
	.dbline 1699
; 	 case 21:
; 	 	  encoder_state2_large = 20;
	ldi R24,20
	sts _encoder_state2_large,R24
	.dbline 1700
; 		  if (counter < ENCODER_MAX)		//if counter is hits ceiling do nothing
	lds R24,_counter
	cpi R24,254
	brlo X79
	xjmp L473
X79:
	.dbline 1701
; 		   	 ++counter;						//increment counter
	subi R24,255    ; addi 1
	sts _counter,R24
	.dbline 1702
; 		  break;
	xjmp L473
L519:
	.dbline 1704
; 	 case 22:
; 	 	  encoder_state2_large = 20;
	ldi R24,20
	sts _encoder_state2_large,R24
	.dbline 1705
; 		  if (counter < ENCODER_MAX)		//if counter is hits ceiling do nothing
	lds R24,_counter
	cpi R24,254
	brlo X80
	xjmp L473
X80:
	.dbline 1706
; 		   	 ++counter;						//increment counter
	subi R24,255    ; addi 1
	sts _counter,R24
	.dbline 1707
; 		  break;
	xjmp L473
L522:
	.dbline 1709
; 	 case 23:
; 	 	  encoder_state2_large = 28;
	ldi R24,28
	sts _encoder_state2_large,R24
	.dbline 1710
; 		  encoder_action2 = 2;
	ldi R24,2
	sts _encoder_action2,R24
	.dbline 1711
; 		  counter = 0;	  	  				//user has used encoder reset counter for large change
	clr R2
	sts _counter,R2
	.dbline 1712
; 		  break;
	xjmp L473
L523:
	.dbline 1716
; 
; 
; 	 case 24:
; 	 	  encoder_state2_large = 16;
	ldi R24,16
	sts _encoder_state2_large,R24
	.dbline 1717
; 		  encoder_action2 = 2;
	ldi R24,2
	sts _encoder_action2,R24
	.dbline 1718
; 		  counter = 0;	  	  				//user has used encoder reset counter for large change
	clr R2
	sts _counter,R2
	.dbline 1719
; 		  break;
	xjmp L473
L524:
	.dbline 1721
; 	 case 25:
; 	 	  encoder_state2_large = 24;
	ldi R24,24
	sts _encoder_state2_large,R24
	.dbline 1722
; 		  if (counter < ENCODER_MAX)		//if counter is hits ceiling do nothing
	lds R24,_counter
	cpi R24,254
	brlo X81
	xjmp L473
X81:
	.dbline 1723
; 		   	 ++counter;						//increment counter
	subi R24,255    ; addi 1
	sts _counter,R24
	.dbline 1724
; 		  break;
	xjmp L473
L527:
	.dbline 1726
; 	 case 26:
; 	 	  encoder_state2_large = 24;
	ldi R24,24
	sts _encoder_state2_large,R24
	.dbline 1727
; 		  if (counter < ENCODER_MAX)		//if counter is hits ceiling do nothing
	lds R24,_counter
	cpi R24,254
	brsh L473
	.dbline 1728
; 		   	 ++counter;						//increment counter
	subi R24,255    ; addi 1
	sts _counter,R24
	.dbline 1729
; 		  break;
	xjmp L473
L530:
	.dbline 1731
; 	 case 27:
; 	 	  encoder_state2_large = 12;
	ldi R24,12
	sts _encoder_state2_large,R24
	.dbline 1732
; 		  break;
	xjmp L473
L531:
	.dbline 1736
; 
; 
; 	 case 28:
; 	 	  encoder_state2_large = 28;
	ldi R24,28
	sts _encoder_state2_large,R24
	.dbline 1737
; 		  if (counter < ENCODER_MAX)		//if counter is hits ceiling do nothing
	lds R24,_counter
	cpi R24,254
	brsh L473
	.dbline 1738
; 		   	 ++counter;						//increment counter
	subi R24,255    ; addi 1
	sts _counter,R24
	.dbline 1739
; 		  break;
	xjmp L473
L534:
	.dbline 1741
; 	 case 29:
; 	 	  encoder_state2_large = 4;
	ldi R24,4
	sts _encoder_state2_large,R24
	.dbline 1742
; 		  break;
	xjmp L473
L535:
	.dbline 1744
; 	 case 30:
; 	 	  encoder_state2_large = 24;
	ldi R24,24
	sts _encoder_state2_large,R24
	.dbline 1745
; 		  encoder_action2 = 2;
	ldi R24,2
	sts _encoder_action2,R24
	.dbline 1746
; 		  counter = 0;	  	  				//user has used encoder reset counter for large change
	clr R2
	sts _counter,R2
	.dbline 1747
; 		  break;
	xjmp L473
L472:
	.dbline 1749
; 	 default:
; 	 	  encoder_state2_large = 28;
	ldi R24,28
	sts _encoder_state2_large,R24
	.dbline 1750
; 		  if (counter < ENCODER_MAX)		//if counter is hits ceiling do nothing
	lds R24,_counter
	cpi R24,254
	brsh L536
	.dbline 1751
; 		   	 ++counter;						//increment counter
	subi R24,255    ; addi 1
	sts _counter,R24
L536:
	.dbline 1752
; 		  }
L473:
	.dbline 1753
L470:
	.dbline -2
L465:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbsym r shaft 20 c
	.dbend
	.dbfunc e TEST_ENCODER2 _TEST_ENCODER2 fC
; encoder_status -> R16
	.even
_TEST_ENCODER2::
	.dbline -1
	.dbline 1757
; 	}
; }
; /**************************************************************/
; signed char TEST_ENCODER2(signed char encoder_status)
; {
	.dbline 1758
; 	 if (encoder_status == 1){	// portb,1
	cpi R16,1
	brne L540
	.dbline 1758
	.dbline 1759
; 	 	PORTB |= 0x02;	   // encoder2 switch is pressed
	sbi 0x18,1
	.dbline 1762
; 		//sprintf(line2,"Encoder 2 CKWSE ");
; 		//OPTREX_lcd_display(line1,line2);
; 		}
	xjmp L541
L540:
	.dbline 1763
; 	 else if (encoder_status == 2){
	cpi R16,2
	brne L542
	.dbline 1763
	.dbline 1764
; 		PORTB &= ~0x02;	   // encoder2 switch is not pressed
	cbi 0x18,1
	.dbline 1767
; 		//sprintf(line2,"Encoder 2 CCKWSE");
; 		//OPTREX_lcd_display(line1,line2);
; 		}		
L542:
L541:
	.dbline 1768
; 	encoder_status = 0;
	clr R16
	.dbline 1769
; 	return encoder_status;
	.dbline -2
L539:
	.dbline 0 ; func end
	ret
	.dbsym r encoder_status 16 C
	.dbend
	.dbfunc e audio_update _audio_update fc
;   audio_status -> R16
	.even
_audio_update::
	.dbline -1
	.dbline 1777
; }
; /*** THIS IS THE END OF THE SHAFT ENCODER 2 SUBROUTINES ******/
; 
; /*************************************************************/
; /*	This is section is for AMS4E specific subroutines    */
; /*************************************************************/
; unsigned char audio_update(unsigned char audio_status)
; {
	.dbline 1778
;  if (encoder_action1 != 0){
	lds R2,_encoder_action1
	tst R2
	breq L545
	.dbline 1778
	.dbline 1779
;  	display = 1;
	ldi R24,1
	sts _display,R24
	.dbline 1780
;  	if (encoder_action1 == 1){
	lds R24,_encoder_action1
	cpi R24,1
	brne L547
	.dbline 1780
	.dbline 1781
; 	   if (audio_status == Audio_Status_Max)
	cpi R16,3
	brne L549
	.dbline 1782
; 	   	  audio_status = Audio_Status_Min;	// return to D1
	clr R16
	xjmp L548
L549:
	.dbline 1784
; 	   else
; 	   	  ++audio_status;	// increment audio display
	inc R16
	.dbline 1785
; 		  }
	xjmp L548
L547:
	.dbline 1786
; 	else if (encoder_action1 == 2){
	lds R24,_encoder_action1
	cpi R24,2
	brne L551
	.dbline 1786
	.dbline 1787
; 		if (audio_status == Audio_Status_Min)
	tst R16
	brne L553
	.dbline 1788
; 		   audio_status = Audio_Status_Max; // return to D3
	ldi R16,3
	xjmp L554
L553:
	.dbline 1790
; 		else
; 		  --audio_status; 	 // decrement audio display
	dec R16
L554:
	.dbline 1791
; 		  }
L551:
L548:
	.dbline 1792
; 	 }
L545:
	.dbline 1793
;  encoder_action1 = 0;
	clr R2
	sts _encoder_action1,R2
	.dbline 1794
;  return audio_status;
	.dbline -2
L544:
	.dbline 0 ; func end
	ret
	.dbsym r audio_status 16 c
	.dbend
	.dbfunc e volume_update _volume_update fc
;   volume_level -> R16
	.even
_volume_update::
	.dbline -1
	.dbline 1798
; }
; /*************************************************************/
; unsigned char volume_update(unsigned char volume_level)
; {
	.dbline 1799
;  if (encoder_action2 != 0){
	lds R2,_encoder_action2
	tst R2
	breq L556
	.dbline 1799
	.dbline 1800
;  	display = 2;
	ldi R24,2
	sts _display,R24
	.dbline 1801
; 	volume_check = 1;
	ldi R24,1
	sts _volume_check,R24
	.dbline 1802
;  	if (encoder_action2 == 1){
	lds R24,_encoder_action2
	cpi R24,1
	brne L558
	.dbline 1802
	.dbline 1803
; 	   if (volume_level == Volume_Max)
	cpi R16,255
	brne L560
	.dbline 1804
; 	   	  volume_level = Volume_Max;	// do not allow above 30
	ldi R16,255
	xjmp L559
L560:
	.dbline 1806
; 	   else
; 	   	  volume_level++;	// increment volume
	inc R16
	.dbline 1807
; 		  }
	xjmp L559
L558:
	.dbline 1808
; 	else if (encoder_action2 == 2){
	lds R24,_encoder_action2
	cpi R24,2
	brne L562
	.dbline 1808
	.dbline 1809
; 		if (volume_level == Volume_Min)
	tst R16
	brne L564
	.dbline 1810
; 		   volume_level = Volume_Min; // do not allow below 0
	clr R16
	xjmp L565
L564:
	.dbline 1812
; 		else
; 		  volume_level--; 	 // decrement volume
	dec R16
L565:
	.dbline 1813
; 		  }
L562:
L559:
	.dbline 1814
;  }
L556:
	.dbline 1815
;  encoder_action2 = 0;
	clr R2
	sts _encoder_action2,R2
	.dbline 1816
;  return volume_level;
	.dbline -2
L555:
	.dbline 0 ; func end
	ret
	.dbsym r volume_level 16 c
	.dbend
	.dbfunc e update_display _update_display fV
;   volume_level -> R20
;   audio_status -> R22
	.even
_update_display::
	xcall push_gset2
	mov R20,R18
	mov R22,R16
	.dbline -1
	.dbline 1820
; }
; /*************************************************************/
; void update_display(unsigned char audio_status, unsigned char volume_level)
; {
	.dbline 1821
;  if (display != 0){
	lds R2,_display
	tst R2
	brne X84
	xjmp L567
X84:
	.dbline 1821
	.dbline 1822
;  	if (display == 1){
	mov R24,R2
	cpi R24,1
	brne L569
	.dbline 1822
	.dbline 1823
	clr R23
	cpi R22,0
	cpc R22,R23
	breq L574
X82:
	cpi R22,1
	ldi R30,0
	cpc R23,R30
	breq L576
	cpi R22,2
	ldi R30,0
	cpc R23,R30
	breq L578
	xjmp L571
X83:
	.dbline 1823
; 	   switch(audio_status){
L574:
	.dbline 1825
; 	   	case 0:
; 		 	  *(line2 + Audio_Offset) = NO1;
	ldi R24,49
	sts _line2+8,R24
	.dbline 1826
; 			  break;
	xjmp L572
L576:
	.dbline 1828
; 		case 1:
; 			  *(line2 + Audio_Offset) = NO2;
	ldi R24,50
	sts _line2+8,R24
	.dbline 1829
; 			  break;
	xjmp L572
L578:
	.dbline 1831
; 		case 2:
; 			  *(line2 + Audio_Offset) = NO3;
	ldi R24,51
	sts _line2+8,R24
	.dbline 1832
; 			  break;
	xjmp L572
L571:
	.dbline 1834
; 		default:
; 			  *(line2 + Audio_Offset) = NO4;
	ldi R24,52
	sts _line2+8,R24
	.dbline 1835
; 			  }
L572:
	.dbline 1836
; 		}
L569:
	.dbline 1837
; 	if (display == 2){
	lds R24,_display
	cpi R24,2
	breq X85
	xjmp L581
X85:
	.dbline 1837
	.dbline 1838
; 		level = volume_level;
	sts _level,R20
	.dbline 1840
; 		
; 		*(line5 + Volume_Offset) = SPACE;
	ldi R24,32
	sts _line5,R24
	.dbline 1841
; 		*(line5 + Volume_Offset + 1) = SPACE;
	sts _line5+1,R24
	.dbline 1842
; 		*(line5 + Volume_Offset + 2) = SPACE;
	sts _line5+2,R24
	.dbline 1843
; 		*(line5 + Volume_Offset + 3) = SPACE;
	sts _line5+3,R24
	.dbline 1844
; 		*(line5 + Volume_Offset + 4) = SPACE;
	sts _line5+4,R24
	.dbline 1845
; 		*(line5 + Volume_Offset + 5) = SPACE;
	sts _line5+5,R24
	.dbline 1846
; 		*(line5 + Volume_Offset + 6) = SPACE;
	sts _line5+6,R24
	.dbline 1847
; 		*(line5 + Volume_Offset + 7) = SPACE;
	sts _line5+7,R24
	.dbline 1848
; 		*(line5 + Volume_Offset + 8) = SPACE;
	sts _line5+8,R24
	.dbline 1849
; 		*(line5 + Volume_Offset + 9) = SPACE;
	sts _line5+9,R24
	.dbline 1850
; 		*(line5 + Volume_Offset + 10) = SPACE;
	sts _line5+10,R24
	.dbline 1851
; 		*(line5 + Volume_Offset + 11) = SPACE;
	sts _line5+11,R24
	.dbline 1852
; 		*(line5 + Volume_Offset + 12) = SPACE;
	sts _line5+12,R24
	.dbline 1853
; 		*(line5 + Volume_Offset + 13) = SPACE;
	sts _line5+13,R24
	.dbline 1854
; 		*(line5 + Volume_Offset + 14) = SPACE;
	sts _line5+14,R24
	.dbline 1855
; 		*(line5 + Volume_Offset + 15) = SPACE;
	sts _line5+15,R24
	.dbline 1857
; 		
; 		if (volume_level == 0){
	tst R20
	brne L598
	.dbline 1857
	.dbline 1858
; 		 	  *(line5 + Volume_Offset + 6) = chM;
	ldi R24,77
	sts _line5+6,R24
	.dbline 1859
; 		   	  *(line5 + Volume_Offset + 7) = chu;
	ldi R24,117
	sts _line5+7,R24
	.dbline 1860
; 		   	  *(line5 + Volume_Offset + 8) = cht;
	ldi R24,116
	sts _line5+8,R24
	.dbline 1861
; 		   	  *(line5 + Volume_Offset + 9) = che;
	ldi R24,101
	sts _line5+9,R24
	.dbline 1862
; 			  level = 0;			  //mute level for DSP
	clr R2
	sts _level,R2
	.dbline 1863
; 			  }
	xjmp L599
L598:
	.dbline 1864
; 		else if (volume_level <= 31 && volume_level > 15){ // 1 bar
	ldi R24,31
	cp R24,R20
	brlo L604
	ldi R24,15
	cp R24,R20
	brsh L604
	.dbline 1864
	.dbline 1865
; 		 	  *(line5 + Volume_Offset) = VOLUME_BAR;
	ldi R24,255
	sts _line5,R24
	.dbline 1866
; 			  }
	xjmp L605
L604:
	.dbline 1867
; 		else if (volume_level <= 46 && volume_level > 31){ // 2 bars
	ldi R24,46
	cp R24,R20
	brlo L606
	ldi R24,31
	cp R24,R20
	brsh L606
	.dbline 1867
	.dbline 1868
; 		 	  *(line5 + Volume_Offset) = VOLUME_BAR;
	ldi R24,255
	sts _line5,R24
	.dbline 1869
; 			  *(line5 + Volume_Offset + 1) = VOLUME_BAR;
	sts _line5+1,R24
	.dbline 1870
; 			  }
	xjmp L607
L606:
	.dbline 1871
; 		else if (volume_level <= 61 && volume_level > 46){ // 3 bars
	ldi R24,61
	cp R24,R20
	brlo L609
	ldi R24,46
	cp R24,R20
	brsh L609
	.dbline 1871
	.dbline 1872
; 			  *(line5 + Volume_Offset) = VOLUME_BAR;
	ldi R24,255
	sts _line5,R24
	.dbline 1873
; 			  *(line5 + Volume_Offset + 1) = VOLUME_BAR;
	sts _line5+1,R24
	.dbline 1874
; 			  *(line5 + Volume_Offset + 2) = VOLUME_BAR;
	sts _line5+2,R24
	.dbline 1875
; 			  }
	xjmp L610
L609:
	.dbline 1876
; 		else if (volume_level <= 76 && volume_level > 61){ // 4 bars
	ldi R24,76
	cp R24,R20
	brlo L613
	ldi R24,61
	cp R24,R20
	brsh L613
	.dbline 1876
	.dbline 1877
; 			  *(line5 + Volume_Offset) = VOLUME_BAR;
	ldi R24,255
	sts _line5,R24
	.dbline 1878
; 			  *(line5 + Volume_Offset + 1) = VOLUME_BAR;
	sts _line5+1,R24
	.dbline 1879
; 			  *(line5 + Volume_Offset + 2) = VOLUME_BAR;
	sts _line5+2,R24
	.dbline 1880
; 			  *(line5 + Volume_Offset + 3) = VOLUME_BAR;
	sts _line5+3,R24
	.dbline 1881
; 			  }
	xjmp L614
L613:
	.dbline 1882
; 		else if (volume_level <= 91 && volume_level > 76){ // 5 bars
	ldi R24,91
	cp R24,R20
	brlo L618
	ldi R24,76
	cp R24,R20
	brsh L618
	.dbline 1882
	.dbline 1883
; 			  *(line5 + Volume_Offset) = VOLUME_BAR;
	ldi R24,255
	sts _line5,R24
	.dbline 1884
; 			  *(line5 + Volume_Offset + 1) = VOLUME_BAR;
	sts _line5+1,R24
	.dbline 1885
; 			  *(line5 + Volume_Offset + 2) = VOLUME_BAR;
	sts _line5+2,R24
	.dbline 1886
; 			  *(line5 + Volume_Offset + 3) = VOLUME_BAR;
	sts _line5+3,R24
	.dbline 1887
; 			  *(line5 + Volume_Offset + 4) = VOLUME_BAR;
	sts _line5+4,R24
	.dbline 1888
; 			  }
	xjmp L619
L618:
	.dbline 1889
; 		else if (volume_level <= 106 && volume_level > 91){ // 6 bars
	ldi R24,106
	cp R24,R20
	brlo L624
	ldi R24,91
	cp R24,R20
	brsh L624
	.dbline 1889
	.dbline 1890
; 			  *(line5 + Volume_Offset) = VOLUME_BAR;
	ldi R24,255
	sts _line5,R24
	.dbline 1891
; 			  *(line5 + Volume_Offset + 1) = VOLUME_BAR;
	sts _line5+1,R24
	.dbline 1892
; 			  *(line5 + Volume_Offset + 2) = VOLUME_BAR;
	sts _line5+2,R24
	.dbline 1893
; 			  *(line5 + Volume_Offset + 3) = VOLUME_BAR;
	sts _line5+3,R24
	.dbline 1894
; 			  *(line5 + Volume_Offset + 4) = VOLUME_BAR;
	sts _line5+4,R24
	.dbline 1895
; 			  *(line5 + Volume_Offset + 5) = VOLUME_BAR;
	sts _line5+5,R24
	.dbline 1896
; 			  }
	xjmp L625
L624:
	.dbline 1897
; 		else if (volume_level <= 121 && volume_level > 106){ // 7 bars
	ldi R24,121
	cp R24,R20
	brlo L631
	ldi R24,106
	cp R24,R20
	brsh L631
	.dbline 1897
	.dbline 1898
; 			  *(line5 + Volume_Offset) = VOLUME_BAR;
	ldi R24,255
	sts _line5,R24
	.dbline 1899
; 			  *(line5 + Volume_Offset + 1) = VOLUME_BAR;
	sts _line5+1,R24
	.dbline 1900
; 			  *(line5 + Volume_Offset + 2) = VOLUME_BAR;
	sts _line5+2,R24
	.dbline 1901
; 			  *(line5 + Volume_Offset + 3) = VOLUME_BAR;
	sts _line5+3,R24
	.dbline 1902
; 			  *(line5 + Volume_Offset + 4) = VOLUME_BAR;
	sts _line5+4,R24
	.dbline 1903
; 			  *(line5 + Volume_Offset + 5) = VOLUME_BAR;
	sts _line5+5,R24
	.dbline 1904
; 			  *(line5 + Volume_Offset + 6) = VOLUME_BAR;
	sts _line5+6,R24
	.dbline 1905
; 			  }
	xjmp L632
L631:
	.dbline 1906
; 		else if (volume_level <= 136 && volume_level > 121){ // 8 bars
	ldi R24,136
	cp R24,R20
	brlo L639
	ldi R24,121
	cp R24,R20
	brsh L639
	.dbline 1906
	.dbline 1907
; 			  *(line5 + Volume_Offset) = VOLUME_BAR;
	ldi R24,255
	sts _line5,R24
	.dbline 1908
; 			  *(line5 + Volume_Offset + 1) = VOLUME_BAR;
	sts _line5+1,R24
	.dbline 1909
; 			  *(line5 + Volume_Offset + 2) = VOLUME_BAR;
	sts _line5+2,R24
	.dbline 1910
; 			  *(line5 + Volume_Offset + 3) = VOLUME_BAR;
	sts _line5+3,R24
	.dbline 1911
; 			  *(line5 + Volume_Offset + 4) = VOLUME_BAR;
	sts _line5+4,R24
	.dbline 1912
; 			  *(line5 + Volume_Offset + 5) = VOLUME_BAR;
	sts _line5+5,R24
	.dbline 1913
; 			  *(line5 + Volume_Offset + 6) = VOLUME_BAR;
	sts _line5+6,R24
	.dbline 1914
; 			  *(line5 + Volume_Offset + 7) = VOLUME_BAR;
	sts _line5+7,R24
	.dbline 1915
; 			  }
	xjmp L640
L639:
	.dbline 1916
; 		else if (volume_level <= 151 && volume_level > 136){ // 9 bars
	ldi R24,151
	cp R24,R20
	brlo L648
	ldi R24,136
	cp R24,R20
	brsh L648
	.dbline 1916
	.dbline 1917
; 			  *(line5 + Volume_Offset) = VOLUME_BAR;
	ldi R24,255
	sts _line5,R24
	.dbline 1918
; 			  *(line5 + Volume_Offset + 1) = VOLUME_BAR;
	sts _line5+1,R24
	.dbline 1919
; 			  *(line5 + Volume_Offset + 2) = VOLUME_BAR;
	sts _line5+2,R24
	.dbline 1920
; 			  *(line5 + Volume_Offset + 3) = VOLUME_BAR;
	sts _line5+3,R24
	.dbline 1921
; 			  *(line5 + Volume_Offset + 4) = VOLUME_BAR;
	sts _line5+4,R24
	.dbline 1922
; 			  *(line5 + Volume_Offset + 5) = VOLUME_BAR;
	sts _line5+5,R24
	.dbline 1923
; 			  *(line5 + Volume_Offset + 6) = VOLUME_BAR;
	sts _line5+6,R24
	.dbline 1924
; 			  *(line5 + Volume_Offset + 7) = VOLUME_BAR;
	sts _line5+7,R24
	.dbline 1925
; 			  *(line5 + Volume_Offset + 8) = VOLUME_BAR;
	sts _line5+8,R24
	.dbline 1926
; 			  }
	xjmp L649
L648:
	.dbline 1927
; 	    else if (volume_level <= 166 && volume_level > 151){ // 10 bars
	ldi R24,166
	cp R24,R20
	brlo L658
	ldi R24,151
	cp R24,R20
	brsh L658
	.dbline 1927
	.dbline 1928
; 			  *(line5 + Volume_Offset) = VOLUME_BAR;
	ldi R24,255
	sts _line5,R24
	.dbline 1929
; 			  *(line5 + Volume_Offset + 1) = VOLUME_BAR;
	sts _line5+1,R24
	.dbline 1930
; 			  *(line5 + Volume_Offset + 2) = VOLUME_BAR;
	sts _line5+2,R24
	.dbline 1931
; 			  *(line5 + Volume_Offset + 3) = VOLUME_BAR;
	sts _line5+3,R24
	.dbline 1932
; 			  *(line5 + Volume_Offset + 4) = VOLUME_BAR;
	sts _line5+4,R24
	.dbline 1933
; 			  *(line5 + Volume_Offset + 5) = VOLUME_BAR;
	sts _line5+5,R24
	.dbline 1934
; 			  *(line5 + Volume_Offset + 6) = VOLUME_BAR;
	sts _line5+6,R24
	.dbline 1935
; 			  *(line5 + Volume_Offset + 7) = VOLUME_BAR;
	sts _line5+7,R24
	.dbline 1936
; 			  *(line5 + Volume_Offset + 8) = VOLUME_BAR;
	sts _line5+8,R24
	.dbline 1937
; 			  *(line5 + Volume_Offset + 9) = VOLUME_BAR;
	sts _line5+9,R24
	.dbline 1938
; 			  }
	xjmp L659
L658:
	.dbline 1939
; 		else if (volume_level <= 181 && volume_level > 166){ // 11 bars
	ldi R24,181
	cp R24,R20
	brlo L669
	ldi R24,166
	cp R24,R20
	brsh L669
	.dbline 1939
	.dbline 1940
; 			  *(line5 + Volume_Offset) = VOLUME_BAR;
	ldi R24,255
	sts _line5,R24
	.dbline 1941
; 			  *(line5 + Volume_Offset + 1) = VOLUME_BAR;
	sts _line5+1,R24
	.dbline 1942
; 			  *(line5 + Volume_Offset + 2) = VOLUME_BAR;
	sts _line5+2,R24
	.dbline 1943
; 			  *(line5 + Volume_Offset + 3) = VOLUME_BAR;
	sts _line5+3,R24
	.dbline 1944
; 			  *(line5 + Volume_Offset + 4) = VOLUME_BAR;
	sts _line5+4,R24
	.dbline 1945
; 			  *(line5 + Volume_Offset + 5) = VOLUME_BAR;
	sts _line5+5,R24
	.dbline 1946
; 			  *(line5 + Volume_Offset + 6) = VOLUME_BAR;
	sts _line5+6,R24
	.dbline 1947
; 			  *(line5 + Volume_Offset + 7) = VOLUME_BAR;
	sts _line5+7,R24
	.dbline 1948
; 			  *(line5 + Volume_Offset + 8) = VOLUME_BAR;
	sts _line5+8,R24
	.dbline 1949
; 			  *(line5 + Volume_Offset + 9) = VOLUME_BAR;
	sts _line5+9,R24
	.dbline 1950
; 			  *(line5 + Volume_Offset + 10) = VOLUME_BAR;
	sts _line5+10,R24
	.dbline 1951
; 			  }
	xjmp L670
L669:
	.dbline 1952
; 		else if (volume_level <= 196 && volume_level > 181){ // 12 bars
	ldi R24,196
	cp R24,R20
	brlo L681
	ldi R24,181
	cp R24,R20
	brsh L681
	.dbline 1952
	.dbline 1953
; 			  *(line5 + Volume_Offset) = VOLUME_BAR;
	ldi R24,255
	sts _line5,R24
	.dbline 1954
; 			  *(line5 + Volume_Offset + 1) = VOLUME_BAR;
	sts _line5+1,R24
	.dbline 1955
; 			  *(line5 + Volume_Offset + 2) = VOLUME_BAR;
	sts _line5+2,R24
	.dbline 1956
; 			  *(line5 + Volume_Offset + 3) = VOLUME_BAR;
	sts _line5+3,R24
	.dbline 1957
; 			  *(line5 + Volume_Offset + 4) = VOLUME_BAR;
	sts _line5+4,R24
	.dbline 1958
; 			  *(line5 + Volume_Offset + 5) = VOLUME_BAR;
	sts _line5+5,R24
	.dbline 1959
; 			  *(line5 + Volume_Offset + 6) = VOLUME_BAR;
	sts _line5+6,R24
	.dbline 1960
; 			  *(line5 + Volume_Offset + 7) = VOLUME_BAR;
	sts _line5+7,R24
	.dbline 1961
; 			  *(line5 + Volume_Offset + 8) = VOLUME_BAR;
	sts _line5+8,R24
	.dbline 1962
; 			  *(line5 + Volume_Offset + 9) = VOLUME_BAR;
	sts _line5+9,R24
	.dbline 1963
; 			  *(line5 + Volume_Offset + 10) = VOLUME_BAR;
	sts _line5+10,R24
	.dbline 1964
; 			  *(line5 + Volume_Offset + 11) = VOLUME_BAR;
	sts _line5+11,R24
	.dbline 1965
; 			  }
	xjmp L682
L681:
	.dbline 1966
; 		else if (volume_level <= 211 && volume_level > 196){ // 13 bars
	ldi R24,211
	cp R24,R20
	brlo L694
	ldi R24,196
	cp R24,R20
	brsh L694
	.dbline 1966
	.dbline 1967
; 			  *(line5 + Volume_Offset) = VOLUME_BAR;
	ldi R24,255
	sts _line5,R24
	.dbline 1968
; 			  *(line5 + Volume_Offset + 1) = VOLUME_BAR;
	sts _line5+1,R24
	.dbline 1969
; 			  *(line5 + Volume_Offset + 2) = VOLUME_BAR;
	sts _line5+2,R24
	.dbline 1970
; 			  *(line5 + Volume_Offset + 3) = VOLUME_BAR;
	sts _line5+3,R24
	.dbline 1971
; 			  *(line5 + Volume_Offset + 4) = VOLUME_BAR;
	sts _line5+4,R24
	.dbline 1972
; 			  *(line5 + Volume_Offset + 5) = VOLUME_BAR;
	sts _line5+5,R24
	.dbline 1973
; 			  *(line5 + Volume_Offset + 6) = VOLUME_BAR;
	sts _line5+6,R24
	.dbline 1974
; 			  *(line5 + Volume_Offset + 7) = VOLUME_BAR;
	sts _line5+7,R24
	.dbline 1975
; 			  *(line5 + Volume_Offset + 8) = VOLUME_BAR;
	sts _line5+8,R24
	.dbline 1976
; 			  *(line5 + Volume_Offset + 9) = VOLUME_BAR;
	sts _line5+9,R24
	.dbline 1977
; 			  *(line5 + Volume_Offset + 10) = VOLUME_BAR;
	sts _line5+10,R24
	.dbline 1978
; 			  *(line5 + Volume_Offset + 11) = VOLUME_BAR;
	sts _line5+11,R24
	.dbline 1979
; 			  *(line5 + Volume_Offset + 12) = VOLUME_BAR;
	sts _line5+12,R24
	.dbline 1980
; 			  }
	xjmp L695
L694:
	.dbline 1981
; 		else if (volume_level <= 226 && volume_level > 211){ // 14 bars
	ldi R24,226
	cp R24,R20
	brlo L708
	ldi R24,211
	cp R24,R20
	brsh L708
	.dbline 1981
	.dbline 1982
; 			  *(line5 + Volume_Offset) = VOLUME_BAR;
	ldi R24,255
	sts _line5,R24
	.dbline 1983
; 			  *(line5 + Volume_Offset + 1) = VOLUME_BAR;
	sts _line5+1,R24
	.dbline 1984
; 			  *(line5 + Volume_Offset + 2) = VOLUME_BAR;
	sts _line5+2,R24
	.dbline 1985
; 			  *(line5 + Volume_Offset + 3) = VOLUME_BAR;
	sts _line5+3,R24
	.dbline 1986
; 			  *(line5 + Volume_Offset + 4) = VOLUME_BAR;
	sts _line5+4,R24
	.dbline 1987
; 			  *(line5 + Volume_Offset + 5) = VOLUME_BAR;
	sts _line5+5,R24
	.dbline 1988
; 			  *(line5 + Volume_Offset + 6) = VOLUME_BAR;
	sts _line5+6,R24
	.dbline 1989
; 			  *(line5 + Volume_Offset + 7) = VOLUME_BAR;
	sts _line5+7,R24
	.dbline 1990
; 			  *(line5 + Volume_Offset + 8) = VOLUME_BAR;
	sts _line5+8,R24
	.dbline 1991
; 			  *(line5 + Volume_Offset + 9) = VOLUME_BAR;
	sts _line5+9,R24
	.dbline 1992
; 			  *(line5 + Volume_Offset + 10) = VOLUME_BAR;
	sts _line5+10,R24
	.dbline 1993
; 			  *(line5 + Volume_Offset + 11) = VOLUME_BAR;
	sts _line5+11,R24
	.dbline 1994
; 			  *(line5 + Volume_Offset + 12) = VOLUME_BAR;
	sts _line5+12,R24
	.dbline 1995
; 			  *(line5 + Volume_Offset + 13) = VOLUME_BAR;
	sts _line5+13,R24
	.dbline 1996
; 			  }
	xjmp L709
L708:
	.dbline 1997
; 		else if (volume_level <= 241 && volume_level > 226){ // 15 bars
	ldi R24,241
	cp R24,R20
	brlo L723
	ldi R24,226
	cp R24,R20
	brsh L723
	.dbline 1997
	.dbline 1998
; 			  *(line5 + Volume_Offset) = VOLUME_BAR;
	ldi R24,255
	sts _line5,R24
	.dbline 1999
; 			  *(line5 + Volume_Offset + 1) = VOLUME_BAR;
	sts _line5+1,R24
	.dbline 2000
; 			  *(line5 + Volume_Offset + 2) = VOLUME_BAR;
	sts _line5+2,R24
	.dbline 2001
; 			  *(line5 + Volume_Offset + 3) = VOLUME_BAR;
	sts _line5+3,R24
	.dbline 2002
; 			  *(line5 + Volume_Offset + 4) = VOLUME_BAR;
	sts _line5+4,R24
	.dbline 2003
; 			  *(line5 + Volume_Offset + 5) = VOLUME_BAR;
	sts _line5+5,R24
	.dbline 2004
; 			  *(line5 + Volume_Offset + 6) = VOLUME_BAR;
	sts _line5+6,R24
	.dbline 2005
; 			  *(line5 + Volume_Offset + 7) = VOLUME_BAR;
	sts _line5+7,R24
	.dbline 2006
; 			  *(line5 + Volume_Offset + 8) = VOLUME_BAR;
	sts _line5+8,R24
	.dbline 2007
; 			  *(line5 + Volume_Offset + 9) = VOLUME_BAR;
	sts _line5+9,R24
	.dbline 2008
; 			  *(line5 + Volume_Offset + 10) = VOLUME_BAR;
	sts _line5+10,R24
	.dbline 2009
; 			  *(line5 + Volume_Offset + 11) = VOLUME_BAR;
	sts _line5+11,R24
	.dbline 2010
; 			  *(line5 + Volume_Offset + 12) = VOLUME_BAR;
	sts _line5+12,R24
	.dbline 2011
; 			  *(line5 + Volume_Offset + 13) = VOLUME_BAR;
	sts _line5+13,R24
	.dbline 2012
; 			  *(line5 + Volume_Offset + 14) = VOLUME_BAR;
	sts _line5+14,R24
	.dbline 2013
; 			  }
	xjmp L724
L723:
	.dbline 2014
; 		else if (volume_level <= 255 && volume_level > 241){ // 16 bars
	ldi R24,255
	cp R24,R20
	brlo L739
	ldi R24,241
	cp R24,R20
	brsh L739
	.dbline 2014
	.dbline 2015
; 			  *(line5 + Volume_Offset) = VOLUME_BAR;
	ldi R24,255
	sts _line5,R24
	.dbline 2016
; 			  *(line5 + Volume_Offset + 1) = VOLUME_BAR;
	sts _line5+1,R24
	.dbline 2017
; 			  *(line5 + Volume_Offset + 2) = VOLUME_BAR;
	sts _line5+2,R24
	.dbline 2018
; 			  *(line5 + Volume_Offset + 3) = VOLUME_BAR;
	sts _line5+3,R24
	.dbline 2019
; 			  *(line5 + Volume_Offset + 4) = VOLUME_BAR;
	sts _line5+4,R24
	.dbline 2020
; 			  *(line5 + Volume_Offset + 5) = VOLUME_BAR;
	sts _line5+5,R24
	.dbline 2021
; 			  *(line5 + Volume_Offset + 6) = VOLUME_BAR;
	sts _line5+6,R24
	.dbline 2022
; 			  *(line5 + Volume_Offset + 7) = VOLUME_BAR;
	sts _line5+7,R24
	.dbline 2023
; 			  *(line5 + Volume_Offset + 8) = VOLUME_BAR;
	sts _line5+8,R24
	.dbline 2024
; 			  *(line5 + Volume_Offset + 9) = VOLUME_BAR;
	sts _line5+9,R24
	.dbline 2025
; 			  *(line5 + Volume_Offset + 10) = VOLUME_BAR;
	sts _line5+10,R24
	.dbline 2026
; 			  *(line5 + Volume_Offset + 11) = VOLUME_BAR;
	sts _line5+11,R24
	.dbline 2027
; 			  *(line5 + Volume_Offset + 12) = VOLUME_BAR;
	sts _line5+12,R24
	.dbline 2028
; 			  *(line5 + Volume_Offset + 13) = VOLUME_BAR;
	sts _line5+13,R24
	.dbline 2029
; 			  *(line5 + Volume_Offset + 14) = VOLUME_BAR;
	sts _line5+14,R24
	.dbline 2030
; 			  *(line5 + Volume_Offset + 15) = VOLUME_BAR;
	sts _line5+15,R24
	.dbline 2031
; 			  }
L739:
L724:
L709:
L695:
L682:
L670:
L659:
L649:
L640:
L632:
L625:
L619:
L614:
L610:
L607:
L605:
L599:
	.dbline 2032
; 		}
L581:
	.dbline 2033
; 	if (display == 1){
	lds R24,_display
	cpi R24,1
	brne L756
	.dbline 2033
	.dbline 2034
; 	   OPTREX_lcd_display(line3,line2);
	ldi R18,<_line2
	ldi R19,>_line2
	ldi R16,<_line3
	ldi R17,>_line3
	xcall _OPTREX_lcd_display
	.dbline 2035
; 	   display = 0;					// lcd has been refreshed
	clr R2
	sts _display,R2
	.dbline 2036
; 	   screen = 0;
	sts _screen,R2
	.dbline 2037
; 	   }
	xjmp L757
L756:
	.dbline 2038
; 	else if (display == 2){
	lds R24,_display
	cpi R24,2
	brne L758
	.dbline 2038
	.dbline 2039
; 	   OPTREX_lcd_display(line4, line5);
	ldi R18,<_line5
	ldi R19,>_line5
	ldi R16,<_line4
	ldi R17,>_line4
	xcall _OPTREX_lcd_display
	.dbline 2040
; 	   display = 0;				 // lcd has been refreshed
	clr R2
	sts _display,R2
	.dbline 2041
; 	   screen = 1;
	ldi R24,1
	sts _screen,R24
	.dbline 2042
; 	   }
L758:
L757:
	.dbline 2043
L567:
	.dbline -2
L566:
	xcall pop_gset2
	.dbline 0 ; func end
	ret
	.dbsym r volume_level 20 c
	.dbsym r audio_status 22 c
	.dbend
	.dbfunc e activity_monitor _activity_monitor fV
	.even
_activity_monitor::
	.dbline -1
	.dbline 2047
; 	}
; }
; /************************************************************/
; void activity_monitor(void)
; {
	.dbline 2049
;  
;  if (volume_check != 0){	// if the user interface is used the flag should not be zero
	lds R2,_volume_check
	tst R2
	breq L761
	.dbline 2049
	.dbline 2050
;   	activity_counter = 0;
	clr R2
	clr R3
	sts _activity_counter+1,R3
	sts _activity_counter,R2
	.dbline 2051
; 	volume_check = 0;
	sts _volume_check,R2
	.dbline 2052
; 	}
	xjmp L762
L761:
	.dbline 2053
;  else if (screen == 1){
	lds R24,_screen
	cpi R24,1
	brne L763
	.dbline 2053
	.dbline 2054
;  	if (activity_counter == NO_ACTIVITY_THRESHOLD){ // if there is no activity for threshold time return 0
	lds R24,_activity_counter
	lds R25,_activity_counter+1
	cpi R24,128
	ldi R30,62
	cpc R25,R30
	brne L765
	.dbline 2054
	.dbline 2055
; 	  	 screen = 0;
	clr R2
	sts _screen,R2
	.dbline 2056
; 		 display = 1;
	ldi R24,1
	sts _display,R24
	.dbline 2057
; 		 }
	xjmp L766
L765:
	.dbline 2059
; 	else
; 	  activity_counter++;
	lds R24,_activity_counter
	lds R25,_activity_counter+1
	adiw R24,1
	sts _activity_counter+1,R25
	sts _activity_counter,R24
L766:
	.dbline 2060
; 	  }
L763:
L762:
	.dbline -2
L760:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e duty_cycle _duty_cycle fV
	.even
_duty_cycle::
	.dbline -1
	.dbline 2065
; }
; 	
; /************************************************************/
; void duty_cycle(void)
; {
	.dbline 2066
;  if (backlight == 0){
	lds R2,_backlight
	tst R2
	brne L768
	.dbline 2066
	.dbline 2067
;  	if (backlight_counter != backlight_on){
	lds R24,_backlight_counter
	cpi R24,5
	breq L770
	.dbline 2067
	.dbline 2068
; 	   PORTB &= ~0x10;	  	 // allow for the display backlight
	cbi 0x18,4
	.dbline 2069
; 	   backlight = 0;
	clr R2
	sts _backlight,R2
	.dbline 2070
; 	   ++backlight_counter;
	subi R24,255    ; addi 1
	sts _backlight_counter,R24
	.dbline 2071
; 	   }
	xjmp L769
L770:
	.dbline 2072
; 	 else{
	.dbline 2073
; 	   PORTB |= 0x10;	   	 // do not allow for the display backlight
	sbi 0x18,4
	.dbline 2074
; 	   backlight = 1;
	ldi R24,1
	sts _backlight,R24
	.dbline 2075
; 	   backlight_counter = 0;
	clr R2
	sts _backlight_counter,R2
	.dbline 2076
; 	   }
	.dbline 2077
; 	}
	xjmp L769
L768:
	.dbline 2078
;  else {
	.dbline 2079
;  	if (backlight_counter != backlight_off){
	lds R24,_backlight_counter
	cpi R24,5
	breq L772
	.dbline 2079
	.dbline 2080
; 	   PORTB |= 0x10;	// do not allow for the display backlight
	sbi 0x18,4
	.dbline 2081
; 	   backlight = 1;
	ldi R24,1
	sts _backlight,R24
	.dbline 2082
; 	   ++backlight_counter;
	lds R24,_backlight_counter
	subi R24,255    ; addi 1
	sts _backlight_counter,R24
	.dbline 2083
; 	   }
	xjmp L773
L772:
	.dbline 2084
; 	 else{
	.dbline 2085
; 	   PORTB &= ~0x10;	// allow for the display backlight
	cbi 0x18,4
	.dbline 2086
; 	   backlight = 0;
	clr R2
	sts _backlight,R2
	.dbline 2087
; 	   backlight_counter = 0;
	sts _backlight_counter,R2
	.dbline 2088
; 	   }
L773:
	.dbline 2089
L769:
	.dbline -2
L767:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e main _main fV
	.even
_main::
	.dbline -1
	.dbline 2099
; 	}
; }
; /**** THIS IS THE END OF THE AMS4E SPECIFIC SUBROUTINES ******/
; 	  
; /****************** THE END OF THE SUBROUTINES ***************/
; 
; /*************************************************************/
; /********************* THE MAIN PROGRAM **********************/
; /*************************************************************/
; void main()
; {
	.dbline 2100
; 	 test = 0;
	clr R2
	sts _test,R2
	.dbline 2101
; 	 initialization();
	xcall _initialization
	.dbline 2102
;      OPTREX_lcd_display(op_line1, line2);
	ldi R18,<_line2
	ldi R19,>_line2
	ldi R16,<_op_line1
	ldi R17,>_op_line1
	xcall _OPTREX_lcd_display
	xjmp L776
L775:
	.dbline 2105
	.dbline 2106
	wdr
	.dbline 2109
	xcall _UART0_receive
	sts _uart_data0,R16
	.dbline 2110
	xcall _UART0_translate
	sts _uart_valid0,R16
	.dbline 2115
L776:
	.dbline 2104
; 	 	   
; 	  while (test==0)
	lds R2,_test
	tst R2
	breq L775
	.dbline 2119
; 	 	   {
; 		   WDR();
; 		   //initialization();
; 	 	   //OPTREX_lcd_display(op_line1, op_line2);
; 	 	   uart_data0 = UART0_receive();	  		//this routine receives the data from DOLBY board
; 	 	   uart_valid0 = UART0_translate();			//this routine translates the data from DOLBY board
; 			
; 	 		/*wait_ms(500);					 // opening window delay
; 			wait_ms(500);
; 	 		wait_ms(500);*/
; 	 		}
; 
; 	 //buffer_free0=0;
; 	 //while (buffer_free0==0)
; 	 *(line2+3)= SPACE;
	ldi R24,32
	sts _line2+3,R24
	.dbline 2120
; 	 *(line2+4)= SPACE;
	sts _line2+4,R24
	.dbline 2121
; 	 *(line2+5)= SPACE;
	sts _line2+5,R24
	.dbline 2125
; 	 
; 	 //	   {
; 	 	   //buffer_free0=0;
; 	 	   OPTREX_lcd_display(line3,line2);
	ldi R18,<_line2
	ldi R19,>_line2
	ldi R16,<_line3
	ldi R17,>_line3
	xcall _OPTREX_lcd_display
	.dbline 2126
; 		   WDR();
	wdr
	.dbline 2129
; 	 	   //UART0_transmit(0x0D);
; 	 //	   }
; 	 asm("jmp 0x1e000");
	jmp 0x1e000
	xjmp L782
L781:
	.dbline 2136
	.dbline 2138
	wdr
	.dbline 2142
	xcall _duty_cycle
	.dbline 2143
	xcall _READ_ENCODER1
	sts _encoder1_data,R16
	.dbline 2144
	xcall _READ_ENCODER2
	sts _encoder2_data,R16
	.dbline 2145
	lds R16,_encoder1_data
	xcall _TRANSLATE_ENCODER1
	.dbline 2146
	xcall _DEBOUNCE_ENCODER1
	.dbline 2147
	lds R16,_encoder2_data
	xcall _TRANSLATE_ENCODER2
	.dbline 2148
	xcall _DEBOUNCE_ENCODER2
	.dbline 2149
	lds R16,_encoder1_data
	xcall _TRANSLATE_SHAFT_ENCODER1
	.dbline 2150
	lds R16,_encoder2_data
	xcall _TRANSLATE_SHAFT_ENCODER2
	.dbline 2151
	lds R16,_shaft_encoder1
	xcall _PROCESS_SHAFT_ENCODER1
	.dbline 2152
	lds R16,_shaft_encoder2
	xcall _PROCESS_SHAFT_ENCODER2_LARGE
	.dbline 2153
	lds R16,_shaft_encoder2
	xcall _PROCESS_SHAFT_ENCODER2_FINE
	.dbline 2155
	wdr
	.dbline 2157
	lds R16,_audio
	xcall _audio_update
	sts _audio,R16
	.dbline 2158
	lds R16,_volume
	xcall _volume_update
	sts _volume,R16
	.dbline 2159
	xcall _activity_monitor
	.dbline 2160
	lds R18,_volume
	lds R16,_audio
	xcall _update_display
	.dbline 2164
	xcall _UART0_com_check
	.dbline 2165
	lds R18,_volume
	lds R16,_audio
	xcall _UART0_setup
	.dbline 2166
	xcall _UART0_transmit_counter
	.dbline 2167
	xcall _UART0_receive
	sts _uart_data0,R16
	.dbline 2168
	xcall _UART0_translate
	sts _uart_valid0,R16
	.dbline 2174
	xcall _UART1_transmit_counter
	.dbline 2177
L782:
	.dbline 2135
;  	 //asm("jmp 0x1E6E");
; 	 
; 	 
; 	 //loader();
; 	 
; 	 while(test==1)
	lds R24,_test
	cpi R24,1
	brne X86
	xjmp L781
X86:
	.dbline -2
L774:
	.dbline 0 ; func end
	ret
	.dbend
	.area bss(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
_activity_counter::
	.blkb 2
	.dbsym e activity_counter _activity_counter i
_volume_check::
	.blkb 1
	.dbsym e volume_check _volume_check c
_dolbye_display::
	.blkb 1
	.dbsym e dolbye_display _dolbye_display c
_dolbydigital_display::
	.blkb 1
	.dbsym e dolbydigital_display _dolbydigital_display c
_dolbye::
	.blkb 1
	.dbsym e dolbye _dolbye c
_dolbydigital::
	.blkb 1
	.dbsym e dolbydigital _dolbydigital c
_switch2_counter::
	.blkb 1
	.dbsym e switch2_counter _switch2_counter c
_release2::
	.blkb 1
	.dbsym e release2 _release2 c
_switch1_counter::
	.blkb 1
	.dbsym e switch1_counter _switch1_counter c
_release1::
	.blkb 1
	.dbsym e release1 _release1 c
_backlight_counter::
	.blkb 1
	.dbsym e backlight_counter _backlight_counter c
_mute_level::
	.blkb 1
	.dbsym e mute_level _mute_level c
_display::
	.blkb 1
	.dbsym e display _display c
_transmit_counter1::
	.blkb 2
	.dbsym e transmit_counter1 _transmit_counter1 i
_com_counter1::
	.blkb 2
	.dbsym e com_counter1 _com_counter1 i
_uart_tx_data1::
	.blkb 1
	.dbsym e uart_tx_data1 _uart_tx_data1 c
_uart_valid1::
	.blkb 1
	.dbsym e uart_valid1 _uart_valid1 c
_uart_data1::
	.blkb 1
	.dbsym e uart_data1 _uart_data1 c
_uart_valid0::
	.blkb 1
	.dbsym e uart_valid0 _uart_valid0 c
_no_com::
	.blkb 1
	.dbsym e no_com _no_com c
_uart_tx_data0::
	.blkb 1
	.dbsym e uart_tx_data0 _uart_tx_data0 c
_uart_data0::
	.blkb 1
	.dbsym e uart_data0 _uart_data0 c
_transmit_counter0::
	.blkb 2
	.dbsym e transmit_counter0 _transmit_counter0 i
_com_counter0::
	.blkb 2
	.dbsym e com_counter0 _com_counter0 i
_BusyFlag::
	.blkb 1
	.dbsym e BusyFlag _BusyFlag c
_encoder_action2::
	.blkb 1
	.dbsym e encoder_action2 _encoder_action2 C
_encoder_action1::
	.blkb 1
	.dbsym e encoder_action1 _encoder_action1 C
_shaft_encoder2::
	.blkb 1
	.dbsym e shaft_encoder2 _shaft_encoder2 c
_shaft_encoder1::
	.blkb 1
	.dbsym e shaft_encoder1 _shaft_encoder1 c
_encoder2_data::
	.blkb 1
	.dbsym e encoder2_data _encoder2_data c
_encoder1_data::
	.blkb 1
	.dbsym e encoder1_data _encoder1_data c
_switch2::
	.blkb 2
	.dbsym e switch2 _switch2 i
_switch1::
	.blkb 2
	.dbsym e switch1 _switch1 i
