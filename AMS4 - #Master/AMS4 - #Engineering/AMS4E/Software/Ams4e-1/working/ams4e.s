	.module ams4e.c
	.area data(ram, con, rel)
_encoder_state1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\working\ams4e.c
	.dbsym e encoder_state1 _encoder_state1 c
_encoder_state2_large::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\working\ams4e.c
	.dbsym e encoder_state2_large _encoder_state2_large c
_encoder_state2_fine::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\working\ams4e.c
	.dbsym e encoder_state2_fine _encoder_state2_fine c
_counter::
	.blkb 1
	.area idata
	.byte 254
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\working\ams4e.c
	.dbsym e counter _counter c
_LARGE_change::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\working\ams4e.c
	.dbsym e LARGE_change _LARGE_change c
_FINE_change::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\working\ams4e.c
	.dbsym e FINE_change _FINE_change c
_FINE_counter::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\working\ams4e.c
	.dbsym e FINE_counter _FINE_counter c
_uart_received0::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\working\ams4e.c
	.dbsym e uart_received0 _uart_received0 c
_buffer_free0::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\working\ams4e.c
	.dbsym e buffer_free0 _buffer_free0 c
_uart_byte1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\working\ams4e.c
	.dbsym e uart_byte1 _uart_byte1 c
_buffer_free1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\working\ams4e.c
	.dbsym e buffer_free1 _buffer_free1 c
_uart_received1::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\working\ams4e.c
	.dbsym e uart_received1 _uart_received1 c
_uart_byte2::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\working\ams4e.c
	.dbsym e uart_byte2 _uart_byte2 c
_audio::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\working\ams4e.c
	.dbsym e audio _audio c
_volume::
	.blkb 1
	.area idata
	.byte 30
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\working\ams4e.c
	.dbsym e volume _volume c
_level::
	.blkb 2
	.area idata
	.word 76
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\working\ams4e.c
	.dbsym e level _level I
_backlight::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\working\ams4e.c
	.dbsym e backlight _backlight c
_analog::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\working\ams4e.c
	.dbsym e analog _analog c
_digital::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\working\ams4e.c
	.dbsym e digital _digital c
_embedded::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\working\ams4e.c
	.dbsym e embedded _embedded c
_mute::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\working\ams4e.c
	.dbsym e mute _mute c
_screen::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\working\ams4e.c
	.dbsym e screen _screen c
_PCM::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\working\ams4e.c
	.dbsym e PCM _PCM c
_NO_LOCK::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\working\ams4e.c
	.dbsym e NO_LOCK _NO_LOCK c
_line1::
	.blkw 1
	.area idata
	.word L1
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\working\ams4e.c
	.dbsym e line1 _line1 pc
_line2::
	.blkw 1
	.area idata
	.word L2
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\working\ams4e.c
	.dbsym e line2 _line2 pc
_av_line1::
	.blkw 1
	.area idata
	.word L3
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\working\ams4e.c
	.dbsym e av_line1 _av_line1 pc
_av_line2::
	.blkw 1
	.area idata
	.word L4
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\working\ams4e.c
	.dbsym e av_line2 _av_line2 pc
_temp::
	.blkw 1
	.area idata
	.word L5
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\working\ams4e.c
	.dbsym e temp _temp pc
_line3::
	.blkw 1
	.area idata
	.word L6
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\working\ams4e.c
	.dbsym e line3 _line3 pc
	.area text(rom, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\working\ams4e.c
	.dbfunc e wait_ms _wait_ms fV
;              i -> R20,R21
;           time -> R16,R17
	.even
_wait_ms::
	xcall push_gset1
	.dbline -1
	.dbline 150
; //This is the first program using the ATMEL (ATMEGA128).
; //The clock is 4.9152 MHz and the 2 UARTS.
; //This is written in C language.
; 
; //Ams4e V2.00
; //April 13, 2004
; 
; //Modified June 16, 2004 at home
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
; #define Volume_Offset 		 12
; #define Audio_Offset 		 2
; #define Com_Offset			 7
; #define Type_Offset		 	 8
; #define Video_Offset	 	 10
; #define Error_Offset	 	 12
; #define NoLock_Offset	 	 14
; 
; /* parameters for encoders and backlight and uart */
; 
; #define Volume_Max 		   100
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
; unsigned char audio=0, volume=30, display;
; int level = 76; //159 is equivalent to volume 30 (-18dB)
; unsigned char backlight=0, backlight_counter;
; 
; unsigned char analog=0, digital=1, embedded=0, release1, switch1_counter;
; unsigned char mute=0, release2, switch2_counter, screen=0;
; 
; unsigned char dolbydigital, dolbye, dolbydigital_display, dolbye_display, PCM=1, NO_LOCK=1;
; 
; char *line1 = "WARDBECK SYSTEMS";
; char *line2 = "AMS4 DOLBY V2.00";
; char *av_line1 = "AUDIO     VOLUME";
; char *av_line2 = " D1    VOL= 30  ";	 
; char *temp 	   = "    ";	 
; char *line3    = "       PCM      ";	 //PCM or DD or Dolby E or NoLock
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
; 
; /****************************************************************/
; /*	This section for initialization and useful subroutines  	*/
; /****************************************************************/
; void wait_ms(int time)
; {
	xjmp L9
L8:
	.dbline 153
; 	int i;
; 	
; 	while(time){
	.dbline 154
; 	 		  for(i=0;i<100;i++)
	clr R20
	clr R21
L11:
	.dbline 155
	wdr
L12:
	.dbline 154
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 154
	cpi R20,100
	ldi R30,0
	cpc R21,R30
	brlt L11
	.dbline 157
	subi R16,1
	sbci R17,0
	.dbline 158
L9:
	.dbline 153
	cpi R16,0
	cpc R16,R17
	brne L8
X0:
	.dbline -2
L7:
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
	.dbline 163
; 			  	  WDR();		  // this loop equals one ms
; 	 		  
; 			  --time;
; 			  }
; 			  
; }	 
; /*************************************************************/
; void wait_us(int time)
; {
	xjmp L17
L16:
	.dbline 166
; 	int i;
; 	
; 	while(time){
	.dbline 167
; 	 		  for(i=0;i<=1;i++)
	clr R20
	clr R21
L19:
	.dbline 168
	wdr
L20:
	.dbline 167
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 167
	ldi R24,1
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brge L19
	.dbline 170
	subi R16,1
	sbci R17,0
	.dbline 171
L17:
	.dbline 166
	cpi R16,0
	cpc R16,R17
	brne L16
X1:
	.dbline -2
L15:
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
	.dbline 176
; 			  	  WDR();		  // this loop equals one us
; 	 		  
; 			  --time;
; 			  }
; 			  
; }	 		
; /****************************************************************/
; void initialization(void)
; {
	.dbline 180
; 	 //call this routine to initialise all peripherals
; 	 //stop errant interrupts until set up
;  	 
; 	 CLI(); 	   			  //disable all interrupts
	cli
	.dbline 181
;  	 XDIV  = 0x00; 			  //xtal divider
	clr R2
	out 0x3c,R2
	.dbline 182
;  	 XMCRA = 0x00; 			  //external memory
	sts 109,R2
	.dbline 183
;  	 port_init();
	xcall _port_init
	.dbline 184
;  	 watchdog_init();
	xcall _watchdog_init
	.dbline 185
;  	 uart0_init();
	xcall _uart0_init
	.dbline 186
;  	 uart1_init();
	xcall _uart1_init
	.dbline 188
; 
;  	 MCUCR = 0x00;
	clr R2
	out 0x35,R2
	.dbline 189
; 	 MCUCSR = 0x00;	 		  //JTAG enabled
	out 0x34,R2
	.dbline 190
; 	 EICRA = 0x00; 	 		  //extended ext ints
	sts 106,R2
	.dbline 191
;  	 EICRB = 0x00; 	 		  //extended ext ints
	out 0x3a,R2
	.dbline 192
;  	 EIMSK = 0x00;
	out 0x39,R2
	.dbline 193
;  	 TIMSK = 0x00; 			  //timer interrupt sources
	out 0x37,R2
	.dbline 194
;  	 ETIMSK = 0x00; 		  //extended timer interrupt sources
	sts 125,R2
	.dbline 195
;  	 SEI();   				  //re-enable interrupts
	sei
	.dbline 199
; 
;  	 //all peripherals are now initialised
; 	 
; 	 OPTREX_lcd_initialization();
	xcall _OPTREX_lcd_initialization
	.dbline -2
L23:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e port_init _port_init fV
	.even
_port_init::
	.dbline -1
	.dbline 207
; 	 
; 	 // now the OPTREX is initialized
; 	 
; }
; /****************************************************************/
; 
; void port_init(void)
; {
	.dbline 209
; 
;  PORTA = 0xFF;
	ldi R24,255
	out 0x1b,R24
	.dbline 210
;  DDRA  = 0x00;		//ALL OUTPUTS
	clr R2
	out 0x1a,R2
	.dbline 211
;  PORTB = 0xFF;
	out 0x18,R24
	.dbline 212
;  DDRB  = 0xFF;		//ALL INPUTS
	out 0x17,R24
	.dbline 213
;  PORTC = 0xFF; 		//m103 output only
	out 0x15,R24
	.dbline 214
;  DDRC  = 0x00;
	out 0x14,R2
	.dbline 215
;  PORTD = 0xFF;		
	out 0x12,R24
	.dbline 216
;  DDRD  = 0x04;		//RX0 is bit 2
	ldi R24,4
	out 0x11,R24
	.dbline 217
;  PORTE = 0xFF;
	ldi R24,255
	out 0x3,R24
	.dbline 218
;  DDRE  = 0x01;		//RX1 is bit 0
	ldi R24,1
	out 0x2,R24
	.dbline 219
;  PORTF = 0xFF;
	ldi R24,255
	sts 98,R24
	.dbline 220
;  DDRF  = 0xFF;
	sts 97,R24
	.dbline 221
;  PORTG = 0x1F;
	ldi R24,31
	sts 101,R24
	.dbline 222
;  DDRG  = 0xFF;
	ldi R24,255
	sts 100,R24
	.dbline -2
L24:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e watchdog_init _watchdog_init fV
	.even
_watchdog_init::
	.dbline -1
	.dbline 231
;  
; }
; 
; /****************************************************************/
; //Watchdog initialisation
; // prescale: 16K cycles
; 
; void watchdog_init(void)
; {
	.dbline 232
;  	 WDR(); 				//this prevents a timeout on enabling
	wdr
	.dbline 233
;  	 WDTCR = 0x08; 			//WATCHDOG ENABLED - dont forget to issue WDRs
	ldi R24,8
	out 0x21,R24
	.dbline -2
L25:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e uart0_init _uart0_init fV
	.even
_uart0_init::
	.dbline -1
	.dbline 243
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
	.dbline 244
;  UCSR0B = 0x00; //disable while setting baud rate
	clr R2
	out 0xa,R2
	.dbline 245
;  UCSR0A = 0x00;
	out 0xb,R2
	.dbline 246
;  UCSR0C = 0x06;
	ldi R24,6
	sts 149,R24
	.dbline 247
;  UBRR0L = 0x1F; //set baud rate lo
	ldi R24,31
	out 0x9,R24
	.dbline 248
;  UBRR0H = 0x00; //set baud rate hi
	sts 144,R2
	.dbline 249
;  UCSR0B = 0x18;
	ldi R24,24
	out 0xa,R24
	.dbline 251
; 
;  PORTF |= 0x08; //set U2 to be TX
	lds R24,98
	ori R24,8
	sts 98,R24
	.dbline 252
;  PORTF &= ~0x04; //set U3 to be RX
	lds R24,98
	andi R24,251
	sts 98,R24
	.dbline -2
L26:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e uart1_init _uart1_init fV
	.even
_uart1_init::
	.dbline -1
	.dbline 264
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
	.dbline 265
;  UCSR1B = 0x00; //disable while setting baud rate
	clr R2
	sts 154,R2
	.dbline 266
;  UCSR1A = 0x00;
	sts 155,R2
	.dbline 267
;  UCSR1C = 0x06;
	ldi R24,6
	sts 157,R24
	.dbline 268
;  UBRR1L = 0x1F; //set baud rate lo
	ldi R24,31
	sts 153,R24
	.dbline 269
;  UBRR1H = 0x00; //set baud rate hi
	sts 152,R2
	.dbline 270
;  UCSR1B = 0x18;
	ldi R24,24
	sts 154,R24
	.dbline 272
;  
;  PORTF |= 0x02; //set U4 to be TX
	lds R24,98
	ori R24,2
	sts 98,R24
	.dbline 273
;  PORTF &= ~0x01; //set U5 to be RX
	lds R24,98
	andi R24,254
	sts 98,R24
	.dbline -2
L27:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e OPTREX_lcd_initialization _OPTREX_lcd_initialization fV
	.even
_OPTREX_lcd_initialization::
	.dbline -1
	.dbline 278
;  
; }
; /****************************************************************/
; void OPTREX_lcd_initialization(void)
; {
	.dbline 279
; 	 DDRA  = 0x00;		//ALL OUTPUTS
	clr R2
	out 0x1a,R2
	.dbline 281
; 	 //DDRA  = 0xFF;		//ALL OUTPUTS
; 	 PORTB &= ~0x10;	// allow for the display backlight
	cbi 0x18,4
	.dbline 284
; 	 
;  	 // wait 15 ms
; 	 wait_ms(25);
	ldi R16,25
	ldi R17,0
	xcall _wait_ms
	.dbline 286
; 	 // Function set command RS=0, R/W=0, data=001110xx
; 	 OPTREX_lcd_write_init(0x38);	 //DL=1, N=1, F=0
	ldi R16,56
	xcall _OPTREX_lcd_write_init
	.dbline 288
; 	 // wait 4.1 ms
; 	 wait_ms(25);
	ldi R16,25
	ldi R17,0
	xcall _wait_ms
	.dbline 290
; 	 // Function set command RS=0, R/W=0, data=001110xx
; 	 OPTREX_lcd_write_init(0x38);	 //DL=1, N=1, F=0
	ldi R16,56
	xcall _OPTREX_lcd_write_init
	.dbline 292
; 	 // wait 100us
; 	 wait_ms(25);
	ldi R16,25
	ldi R17,0
	xcall _wait_ms
	.dbline 294
; 	 // Function set command RS=0, R/W=0, data=001110xx
; 	 OPTREX_lcd_write_init(0x38); 	 //DL=1, N=1, F=0
	ldi R16,56
	xcall _OPTREX_lcd_write_init
	.dbline 295
; 	 OPTREX_lcd_write_address(0x38);	 //DL=1, N=1, F=0
	ldi R16,56
	xcall _OPTREX_lcd_write_address
	.dbline 296
; 	 OPTREX_lcd_write_address(0x08);	 //display off
	ldi R16,8
	xcall _OPTREX_lcd_write_address
	.dbline 297
; 	 OPTREX_lcd_write_address(0x01);	 //clear display
	ldi R16,1
	xcall _OPTREX_lcd_write_address
	.dbline 298
; 	 OPTREX_lcd_write_address(0x06);	 //increment address and shift cursor to right as writing to RAM
	ldi R16,6
	xcall _OPTREX_lcd_write_address
	.dbline 299
; 	 OPTREX_lcd_write_address(0x0C);	 //display on, no cursor, no blinking
	ldi R16,12
	xcall _OPTREX_lcd_write_address
	.dbline -2
L28:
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
	.dbline 307
; }
; /**** THIS IS THE END OF THE INITIALIZATION SUBROUTINES *********/
; 
; /****************************************************************/
; /*	This is the section for the OPTREX display subroutines  */
; /****************************************************************/
; void OPTREX_lcd_display(char *data1,char *data2)
; {
	xjmp L31
L30:
	.dbline 310
	.dbline 311
	movw R30,R22
	ldd R16,z+0
	xcall _OPTREX_lcd_write_data
	.dbline 312
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 313
L31:
	.dbline 310
; 	// insert lcd_display here
; 	 
; 	 while (*data1) {
	movw R30,R22
	ldd R2,z+0
	tst R2
	brne L30
	.dbline 315
; 	 	 OPTREX_lcd_write_data(*data1);			  //write to DD RAM
; 		 ++data1;
; 		 }
; 		 
; 	 OPTREX_lcd_write_address(0xC0);				  //set cursor to 2nd line
	ldi R16,192
	xcall _OPTREX_lcd_write_address
	xjmp L34
L33:
	.dbline 317
	.dbline 318
	movw R30,R20
	ldd R16,z+0
	xcall _OPTREX_lcd_write_data
	.dbline 319
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 320
L34:
	.dbline 317
; 	 	 
; 	 while (*data2){
	movw R30,R20
	ldd R2,z+0
	tst R2
	brne L33
	.dbline 322
; 	 	 OPTREX_lcd_write_data(*data2);			  //write to DD RAM
; 		 ++data2;
; 		 }
; 		 	 
; 	 OPTREX_lcd_write_address(0x80);				  //return to original position
	ldi R16,128
	xcall _OPTREX_lcd_write_address
	.dbline -2
L29:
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
	.dbline 327
; }
; 	 
; /***************************************************************/
; void OPTREX_lcd_write_init(unsigned char data)
; {
	.dbline 330
;  // cannot check BF in this command
;  
;  	 PORTB = 0x00;	   // RS=0, R/W=0
	clr R2
	out 0x18,R2
	.dbline 332
; 	 
; 	 PORTA = data;	   //PORTA = data for lcd
	out 0x1b,R16
	.dbline 333
; 	 PORTB = 0x20;	   // E=1
	ldi R24,32
	out 0x18,R24
	.dbline 335
; 	 
; 	 _NOP();
	nop
	.dbline 336
; 	 _NOP();
	nop
	.dbline 338
; 	 
; 	 PORTB = 0x00;	   // E=0
	out 0x18,R2
	.dbline -2
L36:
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
	.dbline 342
; }
; /***************************************************************/
; void OPTREX_lcd_write_address(unsigned char data)
; {
	.dbline 343
;  	 BusyFlag = OPTREX_busy_check();
	xcall _OPTREX_busy_check
	sts _BusyFlag,R16
	xjmp L39
L38:
	.dbline 345
	.dbline 346
	wdr
	.dbline 347
	xcall _OPTREX_busy_check
	sts _BusyFlag,R16
	.dbline 348
L39:
	.dbline 345
; 	 
; 	 while (BusyFlag == 1){
	lds R24,_BusyFlag
	cpi R24,1
	breq L38
	.dbline 350
; 	 	   WDR();
; 		   BusyFlag = OPTREX_busy_check();
; 		   }
; 		   	 
; 	 PORTB = 0x00;	   // RS=0, R/W=0
	clr R2
	out 0x18,R2
	.dbline 352
; 	 
; 	 PORTA = data;	   //PORTA = data for lcd
	out 0x1b,R20
	.dbline 354
; 	 
; 	 PORTB = 0x20;	   // E=1
	ldi R24,32
	out 0x18,R24
	.dbline 355
; 	 _NOP();
	nop
	.dbline 356
; 	 _NOP();
	nop
	.dbline 357
; 	 PORTB = 0x00;	   // E=0
	out 0x18,R2
	.dbline -2
L37:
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
	.dbline 362
; 	    
; }
; /***************************************************************/
; void OPTREX_lcd_write_data(unsigned char data)
; {
	.dbline 363
;  	 BusyFlag = OPTREX_busy_check();
	xcall _OPTREX_busy_check
	sts _BusyFlag,R16
	xjmp L43
L42:
	.dbline 365
	.dbline 366
	wdr
	.dbline 367
	xcall _OPTREX_busy_check
	sts _BusyFlag,R16
	.dbline 368
L43:
	.dbline 365
	lds R24,_BusyFlag
	cpi R24,1
	breq L42
	.dbline 370
	tst R24
	brne L45
	.dbline 370
	.dbline 371
	ldi R24,128
	out 0x18,R24
	.dbline 373
	out 0x1b,R20
	.dbline 375
	ldi R24,160
	out 0x18,R24
	.dbline 376
	nop
	.dbline 377
	nop
	.dbline 378
	ldi R24,128
	out 0x18,R24
	.dbline 380
L45:
	.dbline -2
L41:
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
	.dbline 386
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
	.dbline 389
;  unsigned char data;
;  
;  	 PORTB = 0x40;	   // RS=0, R/W=1
	ldi R24,64
	out 0x18,R24
	.dbline 390
; 	 PORTB = 0x60;	   // E=1
	ldi R24,96
	out 0x18,R24
	.dbline 392
; 	 
; 	 data = PINA;	   // PINA = data from lcd
	in R16,0x19
	.dbline 394
; 	 
; 	 PORTB = 0x40;	   // E=0
	ldi R24,64
	out 0x18,R24
	.dbline 396
; 	 
; 	 return data;
	.dbline -2
L47:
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
	.dbline 400
; }
; /***************************************************************/
; unsigned char OPTREX_busy_check(void)
; {
	.dbline 403
;  unsigned char i, BF;
;  
;  	 DDRA = 0x00;		  // for pinA,7
	clr R2
	out 0x1a,R2
	.dbline 405
; 	 
; 	 PORTB = 0x40;	   	   // RS=0, R/W=1
	ldi R24,64
	out 0x18,R24
	.dbline 406
; 	 PORTB = 0x60;	   	   // E=1
	ldi R24,96
	out 0x18,R24
	.dbline 408
; 
; 	 _NOP();
	nop
	.dbline 409
; 	 _NOP();
	nop
	.dbline 410
; 	 i = PINA;		   	   // PINA = data from lcd including BF
	in R16,0x19
	.dbline 412
; 	 
; 	 PORTB = 0x40;	   	   // E=0
	ldi R24,64
	out 0x18,R24
	.dbline 414
; 	 
; 	 if ((i & 0x80) == 0)
	sbrc R16,7
	rjmp L49
	.dbline 415
; 	 	   BF = 0;
	clr R16
	xjmp L50
L49:
	.dbline 417
; 	 else
; 	 	   BF = 1;
	ldi R16,1
L50:
	.dbline 419
; 
; 	 DDRA = 0xFF;  	   	 //portA = outputs
	ldi R24,255
	out 0x1a,R24
	.dbline 421
; 	 
;  return BF;
	.dbline -2
L48:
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
	.dbline 430
; }
; /*** THIS IS THE END OF THE OPTREX LCD DISPLAY SUBROUTINES ******/
; 
; 
; /****************************************************************/
; /*	This is for the UART0					*/
; /****************************************************************/
; void UART0_transmit(unsigned char data)
; {
	.dbline 433
; 	 //if (data != 0){
; 	 /* wait for empty transmit buffer */
; 	 if (buffer_free0 == 0){	// then data has been refreshed
	lds R2,_buffer_free0
	tst R2
	brne L52
	.dbline 433
	.dbline 434
; 		if ((UCSR0A & 0x20) != 0){	  // UDRE0 is bit 5
	sbis 0xb,5
	rjmp L54
	.dbline 434
	.dbline 436
; 	 	   /* Put data into buffer and send it*/
; 		   UDR0 = data;
	out 0xc,R16
	.dbline 437
; 		   buffer_free0 = 1;	//data has been transmitted
	ldi R24,1
	sts _buffer_free0,R24
	.dbline 438
; 		   }
L54:
	.dbline 439
L52:
	.dbline -2
L51:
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
	.dbline 443
; 	}
; }
; /****************************************************************/
; unsigned char UART0_receive(void)
; {
	.dbline 449
;  unsigned char i;
;  unsigned char dummy;
;  
; 	/* wait for data to be recieved */
; 	//while (! (UCSR0A & (1<<RXC0)))
; 	if ((UCSR0A & 0x80) != 0){	//RXC0 is bit 7
	sbis 0xb,7
	rjmp L57
	.dbline 449
	.dbline 451
; 		/* get and return received data from buffer */
; 		if ((UCSR0A & 0x1C) == 0){ //Checking for Parity, Framing and Buffer Errors
	in R24,0xb
	andi R24,28
	brne L59
	.dbline 451
	.dbline 452
; 		   i = UDR0;
	in R16,0xc
	.dbline 453
; 		   uart_received0 = 1;
	ldi R24,1
	sts _uart_received0,R24
	.dbline 454
; 		   }
	xjmp L60
L59:
	.dbline 456
; 		else
; 			dummy = UDR0;
	in R18,0xc
L60:
	.dbline 457
; 	}
L57:
	.dbline 458
;  return i;
	.dbline -2
L56:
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
	.dbline 462
; }
; /***************************************************************/
; void UART0_flush(void)
; {
	xjmp L63
L62:
	.dbline 467
	in R16,0xc
L63:
	.dbline 467
; 	 unsigned char dummy;
; 	 
; 	 /* if data is available in the receiver buffer empty it */
; 	 
; 	 while ((UCSR0A & 0x80) == 0) dummy = UDR0;		//RXC0 is bit 7
	sbis 0xb,7
	rjmp L62
	.dbline -2
L61:
	.dbline 0 ; func end
	ret
	.dbsym r dummy 16 c
	.dbend
	.dbfunc e UART0_translate _UART0_translate fc
;      uartvalid -> R20
;              i -> R10,R11
	.even
_UART0_translate::
	xcall push_gset3
	.dbline -1
	.dbline 472
; 	 	 
; }
; /***************************************************************/
; unsigned char UART0_translate(void)
; {
	.dbline 476
;  int i;
;  unsigned char uartvalid;
;  
;  if (uart_received0 == 1){
	lds R24,_uart_received0
	cpi R24,1
	breq X6
	xjmp L66
X6:
	.dbline 476
	.dbline 479
;  	//*(line2 + Com_Offset) = 0x43;	// if com is occurring place a C
; 	//*(line2 + Com_Offset + 1) = 0x20;	// if com is occurring place a <sp>
; 	uartvalid = 1;					// data received is valid
	ldi R20,1
	.dbline 480
; 	uart_received0 = 0;				// reset uart received flag
	clr R2
	sts _uart_received0,R2
	.dbline 481
;     com_counter0 = 0;				// reset the no com counter
	clr R3
	sts _com_counter0+1,R3
	sts _com_counter0,R2
	.dbline 485
; 	   
;  	//if ((uart_data0 & 0x01) == 1){
; 
; 	for (i=0;i<N;i++)
	clr R10
	clr R11
L68:
	.dbline 486
	lds R2,_line3
	lds R3,_line3+1
	movw R30,R10
	add R30,R2
	adc R31,R3
	ldi R24,32
	std z+0,R24
L69:
	.dbline 485
	movw R24,R10
	adiw R24,1
	movw R10,R24
	.dbline 485
	cpi R24,17
	ldi R30,0
	cpc R25,R30
	brlt L68
	.dbline 488
; 		*(line3 + i) = 0x20;			//clear line3
; 
; 		PCM = 1;  	   					//in preparation for changing data
	ldi R24,1
	sts _PCM,R24
	.dbline 490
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
	xjmp L77
X7:
	ldi R24,64
	ldi R25,0
	cp R24,R22
	cpc R25,R23
	brlt L90
L89:
	cpi R22,0
	cpc R22,R23
	breq L75
X2:
	xjmp L72
L90:
	cpi R22,80
	ldi R30,0
	cpc R23,R30
	brne X8
	xjmp L78
X8:
	cpi R22,80
	ldi R30,0
	cpc R23,R30
	brge X9
	xjmp L72
X9:
L91:
	cpi R22,96
	ldi R30,0
	cpc R23,R30
	breq L76
	xjmp L72
X3:
	.dbline 490
L75:
	.dbline 492
; 	   case 0:			 
; 	   	  *(line3 + 4) = 0x44; //D
	ldi R24,68
	lds R30,_line3
	lds R31,_line3+1
	std z+4,R24
	.dbline 493
; 		  *(line3 + 5) = 0x44; //D
	lds R30,_line3
	lds R31,_line3+1
	std z+5,R24
	.dbline 494
; 		  dolbydigital = 1;	   //in dolby digital mode
	ldi R24,1
	sts _dolbydigital,R24
	.dbline 495
; 		  dolbye = 0;  	 	   //not in dolby e mode
	clr R2
	sts _dolbye,R2
	.dbline 496
; 		  break;
	xjmp L73
L76:
	.dbline 498
; 	   case 0x60:
; 		  *(line3 + 1) = 0x44; //D
	ldi R24,68
	lds R30,_line3
	lds R31,_line3+1
	std z+1,R24
	.dbline 499
; 		  *(line3 + 2) = 0x4F; //O
	ldi R24,79
	lds R30,_line3
	lds R31,_line3+1
	std z+2,R24
	.dbline 500
; 		  *(line3 + 3) = 0x4C; //L
	ldi R24,76
	lds R30,_line3
	lds R31,_line3+1
	std z+3,R24
	.dbline 501
; 		  *(line3 + 4) = 0x42; //B
	ldi R24,66
	lds R30,_line3
	lds R31,_line3+1
	std z+4,R24
	.dbline 502
; 		  *(line3 + 5) = 0x59; //Y
	ldi R24,89
	lds R30,_line3
	lds R31,_line3+1
	std z+5,R24
	.dbline 503
; 		  *(line3 + 7) = 0x45; //E
	ldi R24,69
	lds R30,_line3
	lds R31,_line3+1
	std z+7,R24
	.dbline 504
; 		  dolbydigital = 0;	   //not in dolby digital mode
	clr R2
	sts _dolbydigital,R2
	.dbline 505
; 		  dolbye = 1;  	 	   //in dolby e mode
	ldi R24,1
	sts _dolbye,R24
	.dbline 506
; 		  break;
	xjmp L73
L77:
	.dbline 508
; 	   case 0x40:
; 		  *(line3 + 1) = 0x44; //D
	ldi R24,68
	lds R30,_line3
	lds R31,_line3+1
	std z+1,R24
	.dbline 509
; 		  *(line3 + 2) = 0x4F; //O
	ldi R24,79
	lds R30,_line3
	lds R31,_line3+1
	std z+2,R24
	.dbline 510
; 		  *(line3 + 3) = 0x4C; //L
	ldi R24,76
	lds R30,_line3
	lds R31,_line3+1
	std z+3,R24
	.dbline 511
; 		  *(line3 + 4) = 0x42; //B
	ldi R24,66
	lds R30,_line3
	lds R31,_line3+1
	std z+4,R24
	.dbline 512
; 		  *(line3 + 5) = 0x59; //Y
	ldi R24,89
	lds R30,_line3
	lds R31,_line3+1
	std z+5,R24
	.dbline 513
; 		  *(line3 + 7) = 0x45; //E
	ldi R24,69
	lds R30,_line3
	lds R31,_line3+1
	std z+7,R24
	.dbline 514
; 		  dolbydigital = 0;	   //not in dolby digital mode
	clr R2
	sts _dolbydigital,R2
	.dbline 515
; 		  dolbye = 1;  	 	   //in dolby e mode
	ldi R24,1
	sts _dolbye,R24
	.dbline 516
; 		  break;
	xjmp L73
L78:
	.dbline 518
; 		case 0x50:
; 		  *(line3 + 1) = 0x44; //D
	ldi R24,68
	lds R30,_line3
	lds R31,_line3+1
	std z+1,R24
	.dbline 519
; 		  *(line3 + 2) = 0x4F; //O
	ldi R24,79
	lds R30,_line3
	lds R31,_line3+1
	std z+2,R24
	.dbline 520
; 		  *(line3 + 3) = 0x4C; //L
	ldi R24,76
	lds R30,_line3
	lds R31,_line3+1
	std z+3,R24
	.dbline 521
; 		  *(line3 + 4) = 0x42; //B
	ldi R24,66
	lds R30,_line3
	lds R31,_line3+1
	std z+4,R24
	.dbline 522
; 		  *(line3 + 5) = 0x59; //Y
	ldi R24,89
	lds R30,_line3
	lds R31,_line3+1
	std z+5,R24
	.dbline 523
; 		  *(line3 + 7) = 0x45; //E
	ldi R24,69
	lds R30,_line3
	lds R31,_line3+1
	std z+7,R24
	.dbline 524
; 		  dolbydigital = 0;	   //in dolby digital mode
	clr R2
	sts _dolbydigital,R2
	.dbline 525
; 		  dolbye = 1;  	 	   //not in dolby e mode
	ldi R24,1
	sts _dolbye,R24
	.dbline 526
; 		  break;
	xjmp L73
L72:
	.dbline 528
; 		default:
; 		  if ((uart_data0 & 0x01) == 0){
	lds R2,_uart_data0
	sbrc R2,0
	rjmp L79
	.dbline 528
	.dbline 529
; 		   	   *(line3 + 4) = 0x4E; //N
	ldi R24,78
	lds R30,_line3
	lds R31,_line3+1
	std z+4,R24
	.dbline 530
; 		  	   *(line3 + 5) = 0x4F; //O
	ldi R24,79
	lds R30,_line3
	lds R31,_line3+1
	std z+5,R24
	.dbline 531
; 		  	   *(line3 + 7) = 0x4C; //L
	ldi R24,76
	lds R30,_line3
	lds R31,_line3+1
	std z+7,R24
	.dbline 532
; 		  	   *(line3 + 8) = 0x4F; //O
	ldi R24,79
	lds R30,_line3
	lds R31,_line3+1
	std z+8,R24
	.dbline 533
; 		  	   *(line3 + 9) = 0x43; //C
	ldi R24,67
	lds R30,_line3
	lds R31,_line3+1
	std z+9,R24
	.dbline 534
; 			   *(line3 + 10) = 0x4B; //K
	ldi R24,75
	lds R30,_line3
	lds R31,_line3+1
	std z+10,R24
	.dbline 536
; 		  	   
; 			   if (dolbydigital || dolbye || (!NO_LOCK))	  //only refresh display if new data
	lds R2,_dolbydigital
	tst R2
	brne L84
	lds R2,_dolbye
	tst R2
	brne L84
	lds R2,_NO_LOCK
	tst R2
	brne L81
L84:
	.dbline 537
; 		  	   	  OPTREX_lcd_display(line3,line2); //display PCM
	lds R18,_line2
	lds R19,_line2+1
	lds R16,_line3
	lds R17,_line3+1
	xcall _OPTREX_lcd_display
L81:
	.dbline 539
; 
; 			   dolbydigital = 0;	   			   //not in dolby digital mode
	clr R2
	sts _dolbydigital,R2
	.dbline 540
; 		  	   dolbye = 0;  	 	   			   //not in dolby e mode
	sts _dolbye,R2
	.dbline 541
; 		  	   dolbydigital_display = 0;		   //not displaying DD 3/2L mode
	sts _dolbydigital_display,R2
	.dbline 542
; 		  	   dolbye_display = 0;	   			   //not displaying dolby e
	sts _dolbye_display,R2
	.dbline 543
; 		  	   PCM = 0;	 	  					   //used for updating DOLBY screens once locked after
	sts _PCM,R2
	.dbline 544
; 			   NO_LOCK = 1;						   //in NO LOCK status
	ldi R24,1
	sts _NO_LOCK,R24
	.dbline 545
; 			   }
	xjmp L80
L79:
	.dbline 546
; 		  else{
	.dbline 547
; 		  	   *(line3 + 7) = 0x50; //P
	ldi R24,80
	lds R30,_line3
	lds R31,_line3+1
	std z+7,R24
	.dbline 548
; 		  	   *(line3 + 8) = 0x43; //C
	ldi R24,67
	lds R30,_line3
	lds R31,_line3+1
	std z+8,R24
	.dbline 549
; 		  	   *(line3 + 9) = 0x4D; //M
	ldi R24,77
	lds R30,_line3
	lds R31,_line3+1
	std z+9,R24
	.dbline 551
; 	   	 
; 		   	   if (dolbydigital || dolbye || NO_LOCK)	  //only refresh display if new data
	lds R2,_dolbydigital
	tst R2
	brne L88
	lds R2,_dolbye
	tst R2
	brne L88
	lds R2,_NO_LOCK
	tst R2
	breq L85
L88:
	.dbline 552
; 		  	   	  OPTREX_lcd_display(line3,line2); //display PCM
	lds R18,_line2
	lds R19,_line2+1
	lds R16,_line3
	lds R17,_line3+1
	xcall _OPTREX_lcd_display
L85:
	.dbline 554
; 
; 		  		dolbydigital = 0;	   //not in dolby digital mode
	clr R2
	sts _dolbydigital,R2
	.dbline 555
; 		  		dolbye = 0;  	 	   //not in dolby e mode
	sts _dolbye,R2
	.dbline 556
; 		  		dolbydigital_display = 0;	//not displaying DD 3/2L mode
	sts _dolbydigital_display,R2
	.dbline 557
; 		  		dolbye_display = 0;	   	//not displaying dolby e
	sts _dolbye_display,R2
	.dbline 558
; 		  		PCM = 0;		   			//now in PCM status
	sts _PCM,R2
	.dbline 559
; 				NO_LOCK = 0;	   			//was previously in no lock status
	sts _NO_LOCK,R2
	.dbline 560
; 				}
L80:
	.dbline 561
; 			}	
L73:
	.dbline 562
	lds R22,_uart_data0
	clr R23
	andi R22,14
	andi R23,0
	cpi R22,0
	cpc R22,R23
	breq L95
X4:
	cpi R22,2
	ldi R30,0
	cpc R23,R30
	brne X10
	xjmp L104
X10:
	cpi R22,4
	ldi R30,0
	cpc R23,R30
	brne X11
	xjmp L113
X11:
	cpi R22,6
	ldi R30,0
	cpc R23,R30
	brne X12
	xjmp L122
X12:
	cpi R22,8
	ldi R30,0
	cpc R23,R30
	brne X13
	xjmp L131
X13:
	cpi R22,10
	ldi R30,0
	cpc R23,R30
	brne X14
	xjmp L140
X14:
	cpi R22,12
	ldi R30,0
	cpc R23,R30
	brne X15
	xjmp L149
X15:
	xjmp L92
X5:
	.dbline 562
; 	switch(uart_data0 & 0x0E){
L95:
	.dbline 564
; 	   	case 0:			 
; 	   	  if (dolbydigital && PCM){
	lds R2,_dolbydigital
	tst R2
	brne X16
	xjmp L96
X16:
	lds R2,_PCM
	tst R2
	breq L96
	.dbline 564
	.dbline 565
; 		  	 *(line3 + 7) = 0x33; //3
	ldi R24,51
	lds R30,_line3
	lds R31,_line3+1
	std z+7,R24
	.dbline 566
; 		  	 *(line3 + 8) = 0x2F; ///
	ldi R24,47
	lds R30,_line3
	lds R31,_line3+1
	std z+8,R24
	.dbline 567
; 			 *(line3 + 9) = 0x32; //2
	ldi R24,50
	lds R30,_line3
	lds R31,_line3+1
	std z+9,R24
	.dbline 568
; 		  	 *(line3 + 10) = 0x4C; //L
	ldi R24,76
	lds R30,_line3
	lds R31,_line3+1
	std z+10,R24
	.dbline 569
; 			 NO_LOCK = 0;	   			//was previously in no lock status
	clr R2
	sts _NO_LOCK,R2
	.dbline 570
; 			 if (dolbydigital_display != 1){  //only refresh display if new data
	lds R24,_dolbydigital_display
	cpi R24,1
	breq L98
	.dbline 570
	.dbline 571
; 			  	OPTREX_lcd_display(line3,line2);
	lds R18,_line2
	lds R19,_line2+1
	lds R16,_line3
	lds R17,_line3+1
	xcall _OPTREX_lcd_display
	.dbline 572
; 		  		dolbydigital_display = 1;		//display DD 3/2L mode
	ldi R24,1
	sts _dolbydigital_display,R24
	.dbline 573
; 				dolbye_display = 0;	   			//not displaying dolby e
	clr R2
	sts _dolbye_display,R2
	.dbline 574
; 				}
L98:
	.dbline 575
; 			 }
L96:
	.dbline 576
; 		  if (dolbye && PCM){
	lds R2,_dolbye
	tst R2
	brne X17
	xjmp L67
X17:
	lds R2,_PCM
	tst R2
	brne X18
	xjmp L67
X18:
	.dbline 576
	.dbline 577
; 		  	 *(line3 + 11) = 0x35; //5
	ldi R24,53
	lds R30,_line3
	lds R31,_line3+1
	std z+11,R24
	.dbline 578
; 		  	 *(line3 + 12) = 0x2E; //.
	ldi R24,46
	lds R30,_line3
	lds R31,_line3+1
	std z+12,R24
	.dbline 579
; 			 *(line3 + 13) = 0x31; //1
	ldi R24,49
	lds R30,_line3
	lds R31,_line3+1
	std z+13,R24
	.dbline 580
; 		  	 NO_LOCK = 0;	   			//was previously in no lock status
	clr R2
	sts _NO_LOCK,R2
	.dbline 581
; 			 if (dolbye_display != 1){			//only refresh display if new data
	lds R24,_dolbye_display
	cpi R24,1
	brne X19
	xjmp L67
X19:
	.dbline 581
	.dbline 582
; 			  	OPTREX_lcd_display(line3,line2);
	lds R18,_line2
	lds R19,_line2+1
	lds R16,_line3
	lds R17,_line3+1
	xcall _OPTREX_lcd_display
	.dbline 583
; 		  		dolbye_display = 1;				//display dolby e 5.1
	ldi R24,1
	sts _dolbye_display,R24
	.dbline 584
; 				dolbydigital_display = 0;		//not displaying DD
	clr R2
	sts _dolbydigital_display,R2
	.dbline 585
; 				}
	.dbline 586
; 			}
	.dbline 587
; 		  break;
	xjmp L67
L104:
	.dbline 589
; 	    case 0x02:
; 		  if (dolbydigital && PCM){
	lds R2,_dolbydigital
	tst R2
	breq L105
	lds R2,_PCM
	tst R2
	breq L105
	.dbline 589
	.dbline 590
; 		  	 *(line3 + 7) = 0x33; //3
	ldi R24,51
	lds R30,_line3
	lds R31,_line3+1
	std z+7,R24
	.dbline 591
; 		  	 *(line3 + 8) = 0x2F; ///
	ldi R24,47
	lds R30,_line3
	lds R31,_line3+1
	std z+8,R24
	.dbline 592
; 			 *(line3 + 9) = 0x32; //2
	ldi R24,50
	lds R30,_line3
	lds R31,_line3+1
	std z+9,R24
	.dbline 593
; 		  	 NO_LOCK = 0;	   			//was previously in no lock status
	clr R2
	sts _NO_LOCK,R2
	.dbline 594
; 			 if (dolbydigital_display != 2){	//only refresh display if new data
	lds R24,_dolbydigital_display
	cpi R24,2
	breq L107
	.dbline 594
	.dbline 595
; 			 	OPTREX_lcd_display(line3,line2);
	lds R18,_line2
	lds R19,_line2+1
	lds R16,_line3
	lds R17,_line3+1
	xcall _OPTREX_lcd_display
	.dbline 596
; 		  		dolbydigital_display = 2;		//display DD 3/2 mode
	ldi R24,2
	sts _dolbydigital_display,R24
	.dbline 597
; 				dolbye_display = 0;	   			//not displaying dolby e
	clr R2
	sts _dolbye_display,R2
	.dbline 598
; 				}
L107:
	.dbline 599
; 			 }
L105:
	.dbline 600
; 		  if (dolbye && PCM){
	lds R2,_dolbye
	tst R2
	brne X20
	xjmp L67
X20:
	lds R2,_PCM
	tst R2
	brne X21
	xjmp L67
X21:
	.dbline 600
	.dbline 601
; 		  	 *(line3 + 9) = 0x35; //5
	ldi R24,53
	lds R30,_line3
	lds R31,_line3+1
	std z+9,R24
	.dbline 602
; 		  	 *(line3 + 10) = 0x2E; //.
	ldi R24,46
	lds R30,_line3
	lds R31,_line3+1
	std z+10,R24
	.dbline 603
; 			 *(line3 + 11) = 0x31; //1
	ldi R24,49
	lds R30,_line3
	lds R31,_line3+1
	std z+11,R24
	.dbline 604
; 		  	 *(line3 + 12) = 0x2B; //+
	ldi R24,43
	lds R30,_line3
	lds R31,_line3+1
	std z+12,R24
	.dbline 605
; 			 *(line3 + 13) = 0x32; //2
	ldi R24,50
	lds R30,_line3
	lds R31,_line3+1
	std z+13,R24
	.dbline 606
; 			 NO_LOCK = 0;	   			//was previously in no lock status
	clr R2
	sts _NO_LOCK,R2
	.dbline 607
; 			 if (dolbye_display != 2){			//only refresh display if new data
	lds R24,_dolbye_display
	cpi R24,2
	brne X22
	xjmp L67
X22:
	.dbline 607
	.dbline 608
; 			  	OPTREX_lcd_display(line3,line2);
	lds R18,_line2
	lds R19,_line2+1
	lds R16,_line3
	lds R17,_line3+1
	xcall _OPTREX_lcd_display
	.dbline 609
; 		  		dolbye_display = 2;				//display dolby e 5.1+2
	ldi R24,2
	sts _dolbye_display,R24
	.dbline 610
; 				dolbydigital_display = 0;		//not displaying DD
	clr R2
	sts _dolbydigital_display,R2
	.dbline 611
; 				}
	.dbline 612
; 			}
	.dbline 613
; 		  break;
	xjmp L67
L113:
	.dbline 615
; 		case 0x04:
; 		  if (dolbydigital && PCM){
	lds R2,_dolbydigital
	tst R2
	breq L114
	lds R2,_PCM
	tst R2
	breq L114
	.dbline 615
	.dbline 616
; 		  	 *(line3 + 7) = 0x33; //3
	ldi R24,51
	lds R30,_line3
	lds R31,_line3+1
	std z+7,R24
	.dbline 617
; 		  	 *(line3 + 8) = 0x2F; ///
	ldi R24,47
	lds R30,_line3
	lds R31,_line3+1
	std z+8,R24
	.dbline 618
; 			 *(line3 + 9) = 0x31; //1
	ldi R24,49
	lds R30,_line3
	lds R31,_line3+1
	std z+9,R24
	.dbline 619
; 		  	 NO_LOCK = 0;	   			//was previously in no lock status
	clr R2
	sts _NO_LOCK,R2
	.dbline 620
; 			 if (dolbydigital_display != 3){	//only refresh display if new data
	lds R24,_dolbydigital_display
	cpi R24,3
	breq L116
	.dbline 620
	.dbline 621
; 			  	OPTREX_lcd_display(line3,line2);
	lds R18,_line2
	lds R19,_line2+1
	lds R16,_line3
	lds R17,_line3+1
	xcall _OPTREX_lcd_display
	.dbline 622
; 		  		dolbydigital_display = 3;		//display DD 3/1 mode
	ldi R24,3
	sts _dolbydigital_display,R24
	.dbline 623
; 				dolbye_display = 0;	   			//not displaying dolby e
	clr R2
	sts _dolbye_display,R2
	.dbline 624
; 				}
L116:
	.dbline 625
; 			 }
L114:
	.dbline 626
; 		  if (dolbye && PCM){
	lds R2,_dolbye
	tst R2
	brne X23
	xjmp L67
X23:
	lds R2,_PCM
	tst R2
	brne X24
	xjmp L67
X24:
	.dbline 626
	.dbline 627
; 		  	 *(line3 + 9) = 0x35; //5
	ldi R24,53
	lds R30,_line3
	lds R31,_line3+1
	std z+9,R24
	.dbline 628
; 		  	 *(line3 + 10) = 0x2E; //.
	ldi R24,46
	lds R30,_line3
	lds R31,_line3+1
	std z+10,R24
	.dbline 629
; 			 *(line3 + 11) = 0x31; //1
	ldi R24,49
	lds R30,_line3
	lds R31,_line3+1
	std z+11,R24
	.dbline 630
; 		  	 *(line3 + 12) = 0x2B; //+
	ldi R24,43
	lds R30,_line3
	lds R31,_line3+1
	std z+12,R24
	.dbline 631
; 			 *(line3 + 13) = 0x31; //1
	ldi R24,49
	lds R30,_line3
	lds R31,_line3+1
	std z+13,R24
	.dbline 632
; 			 *(line3 + 14) = 0x2B; //+
	ldi R24,43
	lds R30,_line3
	lds R31,_line3+1
	std z+14,R24
	.dbline 633
; 			 *(line3 + 15) = 0x31; //1
	ldi R24,49
	lds R30,_line3
	lds R31,_line3+1
	std z+15,R24
	.dbline 634
; 		  	 NO_LOCK = 0;	   			//was previously in no lock status
	clr R2
	sts _NO_LOCK,R2
	.dbline 635
; 			 if (dolbye_display != 3){			//only refresh display if new data
	lds R24,_dolbye_display
	cpi R24,3
	brne X25
	xjmp L67
X25:
	.dbline 635
	.dbline 636
; 			  	OPTREX_lcd_display(line3,line2);
	lds R18,_line2
	lds R19,_line2+1
	lds R16,_line3
	lds R17,_line3+1
	xcall _OPTREX_lcd_display
	.dbline 637
; 		  		dolbye_display = 3;				//display dolby e 5.1+1+1
	ldi R24,3
	sts _dolbye_display,R24
	.dbline 638
; 				dolbydigital_display = 0;		//not displaying DD
	clr R2
	sts _dolbydigital_display,R2
	.dbline 639
; 				}
	.dbline 640
; 			}
	.dbline 641
; 		  break;
	xjmp L67
L122:
	.dbline 643
; 		case 0x06:			 
; 	   	  if (dolbydigital && PCM){
	lds R2,_dolbydigital
	tst R2
	breq L123
	lds R2,_PCM
	tst R2
	breq L123
	.dbline 643
	.dbline 644
; 		  	 *(line3 + 7) = 0x32; //2
	ldi R24,50
	lds R30,_line3
	lds R31,_line3+1
	std z+7,R24
	.dbline 645
; 		  	 *(line3 + 8) = 0x2F; ///
	ldi R24,47
	lds R30,_line3
	lds R31,_line3+1
	std z+8,R24
	.dbline 646
; 			 *(line3 + 9) = 0x30; //0
	ldi R24,48
	lds R30,_line3
	lds R31,_line3+1
	std z+9,R24
	.dbline 647
; 		  	 NO_LOCK = 0;	   			//was previously in no lock status
	clr R2
	sts _NO_LOCK,R2
	.dbline 648
; 			 if (dolbydigital_display != 4){  //only refresh display if new data
	lds R24,_dolbydigital_display
	cpi R24,4
	breq L125
	.dbline 648
	.dbline 649
; 			  	OPTREX_lcd_display(line3,line2);
	lds R18,_line2
	lds R19,_line2+1
	lds R16,_line3
	lds R17,_line3+1
	xcall _OPTREX_lcd_display
	.dbline 650
; 		  		dolbydigital_display = 4;		//display DD 2/0 mode
	ldi R24,4
	sts _dolbydigital_display,R24
	.dbline 651
; 				dolbye_display = 0;	   			//not displaying dolby e
	clr R2
	sts _dolbye_display,R2
	.dbline 652
; 				}
L125:
	.dbline 653
; 			 }
L123:
	.dbline 654
; 		  if (dolbye && PCM){
	lds R2,_dolbye
	tst R2
	brne X26
	xjmp L67
X26:
	lds R2,_PCM
	tst R2
	brne X27
	xjmp L67
X27:
	.dbline 654
	.dbline 655
; 		  	 *(line3 + 11) = 0x34; //4
	ldi R24,52
	lds R30,_line3
	lds R31,_line3+1
	std z+11,R24
	.dbline 656
; 			 *(line3 + 12) = 0x78; //x
	ldi R24,120
	lds R30,_line3
	lds R31,_line3+1
	std z+12,R24
	.dbline 657
; 		  	 *(line3 + 13) = 0x32; //2
	ldi R24,50
	lds R30,_line3
	lds R31,_line3+1
	std z+13,R24
	.dbline 658
; 			 NO_LOCK = 0;	   			//was previously in no lock status
	clr R2
	sts _NO_LOCK,R2
	.dbline 659
; 			 if (dolbye_display != 4){			//only refresh display if new data
	lds R24,_dolbye_display
	cpi R24,4
	brne X28
	xjmp L67
X28:
	.dbline 659
	.dbline 660
; 			  	OPTREX_lcd_display(line3,line2);
	lds R18,_line2
	lds R19,_line2+1
	lds R16,_line3
	lds R17,_line3+1
	xcall _OPTREX_lcd_display
	.dbline 661
; 		  		dolbye_display = 4;				//display dolby e 2+2+2+2
	ldi R24,4
	sts _dolbye_display,R24
	.dbline 662
; 				dolbydigital_display = 0;		//not displaying DD
	clr R2
	sts _dolbydigital_display,R2
	.dbline 663
; 				}
	.dbline 664
; 			}
	.dbline 665
; 		  break;
	xjmp L67
L131:
	.dbline 667
; 	    case 0x08:
; 		  if (dolbydigital && PCM){
	lds R2,_dolbydigital
	tst R2
	breq L132
	lds R2,_PCM
	tst R2
	breq L132
	.dbline 667
	.dbline 668
; 		  	 *(line3 + 7) = 0x32; //2
	ldi R24,50
	lds R30,_line3
	lds R31,_line3+1
	std z+7,R24
	.dbline 669
; 		  	 *(line3 + 8) = 0x2F; ///
	ldi R24,47
	lds R30,_line3
	lds R31,_line3+1
	std z+8,R24
	.dbline 670
; 			 *(line3 + 9) = 0x30; //0
	ldi R24,48
	lds R30,_line3
	lds R31,_line3+1
	std z+9,R24
	.dbline 671
; 		  	 NO_LOCK = 0;	   			//was previously in no lock status
	clr R2
	sts _NO_LOCK,R2
	.dbline 672
; 			 if (dolbydigital_display != 5){	//only refresh display if new data
	lds R24,_dolbydigital_display
	cpi R24,5
	breq L134
	.dbline 672
	.dbline 673
; 			 	OPTREX_lcd_display(line3,line2);
	lds R18,_line2
	lds R19,_line2+1
	lds R16,_line3
	lds R17,_line3+1
	xcall _OPTREX_lcd_display
	.dbline 674
; 		  		dolbydigital_display = 5;		//display DD 2/0 mode
	ldi R24,5
	sts _dolbydigital_display,R24
	.dbline 675
; 				dolbye_display = 0;	   			//not displaying dolby e
	clr R2
	sts _dolbye_display,R2
	.dbline 676
; 				}
L134:
	.dbline 677
; 			 }
L132:
	.dbline 678
; 		  if (dolbye && PCM){
	lds R2,_dolbye
	tst R2
	brne X29
	xjmp L67
X29:
	lds R2,_PCM
	tst R2
	brne X30
	xjmp L67
X30:
	.dbline 678
	.dbline 679
; 		  	 *(line3 + 11) = 0x33; //3
	ldi R24,51
	lds R30,_line3
	lds R31,_line3+1
	std z+11,R24
	.dbline 680
; 			 *(line3 + 12) = 0x78; //x
	ldi R24,120
	lds R30,_line3
	lds R31,_line3+1
	std z+12,R24
	.dbline 681
; 		  	 *(line3 + 13) = 0x32; //2
	ldi R24,50
	lds R30,_line3
	lds R31,_line3+1
	std z+13,R24
	.dbline 682
; 			 NO_LOCK = 0;	   			//was previously in no lock status
	clr R2
	sts _NO_LOCK,R2
	.dbline 683
; 			 if (dolbye_display != 5){			//only refresh display if new data
	lds R24,_dolbye_display
	cpi R24,5
	brne X31
	xjmp L67
X31:
	.dbline 683
	.dbline 684
; 			  	OPTREX_lcd_display(line3,line2);
	lds R18,_line2
	lds R19,_line2+1
	lds R16,_line3
	lds R17,_line3+1
	xcall _OPTREX_lcd_display
	.dbline 685
; 		  		dolbye_display = 5;				//display dolby e 3x2
	ldi R24,5
	sts _dolbye_display,R24
	.dbline 686
; 				dolbydigital_display = 0;		//not displaying DD
	clr R2
	sts _dolbydigital_display,R2
	.dbline 687
; 				}
	.dbline 688
; 			}
	.dbline 689
; 		  break;
	xjmp L67
L140:
	.dbline 691
; 		case 0x0A:
; 		  if (dolbydigital && PCM){
	lds R2,_dolbydigital
	tst R2
	breq L141
	lds R2,_PCM
	tst R2
	breq L141
	.dbline 691
	.dbline 692
; 		  	 *(line3 + 7) = 0x31; //1
	ldi R24,49
	lds R30,_line3
	lds R31,_line3+1
	std z+7,R24
	.dbline 693
; 		  	 *(line3 + 8) = 0x2B; //+
	ldi R24,43
	lds R30,_line3
	lds R31,_line3+1
	std z+8,R24
	.dbline 694
; 			 *(line3 + 9) = 0x31; //1
	ldi R24,49
	lds R30,_line3
	lds R31,_line3+1
	std z+9,R24
	.dbline 695
; 		  	 NO_LOCK = 0;	   			//was previously in no lock status
	clr R2
	sts _NO_LOCK,R2
	.dbline 696
; 			 if (dolbydigital_display != 6){	//only refresh display if new data
	lds R24,_dolbydigital_display
	cpi R24,6
	breq L143
	.dbline 696
	.dbline 697
; 			  	OPTREX_lcd_display(line3,line2);
	lds R18,_line2
	lds R19,_line2+1
	lds R16,_line3
	lds R17,_line3+1
	xcall _OPTREX_lcd_display
	.dbline 698
; 		  		dolbydigital_display = 6;		//display DD 1+1 mode
	ldi R24,6
	sts _dolbydigital_display,R24
	.dbline 699
; 				dolbye_display = 0;	   			//not displaying dolby e
	clr R2
	sts _dolbye_display,R2
	.dbline 700
; 				}
L143:
	.dbline 701
; 			 }
L141:
	.dbline 702
; 		  if (dolbye && PCM){
	lds R2,_dolbye
	tst R2
	brne X32
	xjmp L67
X32:
	lds R2,_PCM
	tst R2
	brne X33
	xjmp L67
X33:
	.dbline 702
	.dbline 703
; 		  	 *(line3 + 11) = 0x38; //8
	ldi R24,56
	lds R30,_line3
	lds R31,_line3+1
	std z+11,R24
	.dbline 704
; 		  	 *(line3 + 12) = 0x78; //x
	ldi R24,120
	lds R30,_line3
	lds R31,_line3+1
	std z+12,R24
	.dbline 705
; 			 *(line3 + 13) = 0x31; //1
	ldi R24,49
	lds R30,_line3
	lds R31,_line3+1
	std z+13,R24
	.dbline 706
; 			 NO_LOCK = 0;	   			//was previously in no lock status
	clr R2
	sts _NO_LOCK,R2
	.dbline 707
; 			 if (dolbye_display != 6){			//only refresh display if new data
	lds R24,_dolbye_display
	cpi R24,6
	brne X34
	xjmp L67
X34:
	.dbline 707
	.dbline 708
; 			  	OPTREX_lcd_display(line3,line2);
	lds R18,_line2
	lds R19,_line2+1
	lds R16,_line3
	lds R17,_line3+1
	xcall _OPTREX_lcd_display
	.dbline 709
; 		  		dolbye_display = 6;				//display dolby e 8x1
	ldi R24,6
	sts _dolbye_display,R24
	.dbline 710
; 				dolbydigital_display = 0;		//not displaying DD
	clr R2
	sts _dolbydigital_display,R2
	.dbline 711
; 				}
	.dbline 712
; 			}
	.dbline 713
; 		  break;
	xjmp L67
L149:
	.dbline 715
; 		case 0x0C:
; 		  if (dolbydigital && PCM){
	lds R2,_dolbydigital
	tst R2
	breq L150
	lds R2,_PCM
	tst R2
	breq L150
	.dbline 715
	.dbline 716
; 		  	 *(line3 + 7) = 0x31; //1
	ldi R24,49
	lds R30,_line3
	lds R31,_line3+1
	std z+7,R24
	.dbline 717
; 		  	 *(line3 + 8) = 0x2F; ///
	ldi R24,47
	lds R30,_line3
	lds R31,_line3+1
	std z+8,R24
	.dbline 718
; 			 *(line3 + 9) = 0x30; //0
	ldi R24,48
	lds R30,_line3
	lds R31,_line3+1
	std z+9,R24
	.dbline 719
; 		  	 NO_LOCK = 0;	   			//was previously in no lock status
	clr R2
	sts _NO_LOCK,R2
	.dbline 720
; 			 if (dolbydigital_display != 7){	//only refresh display if new data
	lds R24,_dolbydigital_display
	cpi R24,7
	breq L152
	.dbline 720
	.dbline 721
; 			  	OPTREX_lcd_display(line3,line2);
	lds R18,_line2
	lds R19,_line2+1
	lds R16,_line3
	lds R17,_line3+1
	xcall _OPTREX_lcd_display
	.dbline 722
; 		  		dolbydigital_display = 7;		//display DD 1/0 mode
	ldi R24,7
	sts _dolbydigital_display,R24
	.dbline 723
; 				dolbye_display = 0;	   			//not displaying dolby e
	clr R2
	sts _dolbye_display,R2
	.dbline 724
; 				}
L152:
	.dbline 725
; 			 }
L150:
	.dbline 726
; 		  if (dolbye && PCM){
	lds R2,_dolbye
	tst R2
	brne X35
	xjmp L67
X35:
	lds R2,_PCM
	tst R2
	brne X36
	xjmp L67
X36:
	.dbline 726
	.dbline 727
; 		  	 *(line3 + 11) = 0x36; //6
	ldi R24,54
	lds R30,_line3
	lds R31,_line3+1
	std z+11,R24
	.dbline 728
; 		  	 *(line3 + 12) = 0x78; //x
	ldi R24,120
	lds R30,_line3
	lds R31,_line3+1
	std z+12,R24
	.dbline 729
; 			 *(line3 + 13) = 0x31; //1
	ldi R24,49
	lds R30,_line3
	lds R31,_line3+1
	std z+13,R24
	.dbline 730
; 			 NO_LOCK = 0;	   			//was previously in no lock status
	clr R2
	sts _NO_LOCK,R2
	.dbline 731
; 			 if (dolbye_display != 7){			//only refresh display if new data
	lds R24,_dolbye_display
	cpi R24,7
	brne X37
	xjmp L67
X37:
	.dbline 731
	.dbline 732
; 			  	OPTREX_lcd_display(line3,line2);
	lds R18,_line2
	lds R19,_line2+1
	lds R16,_line3
	lds R17,_line3+1
	xcall _OPTREX_lcd_display
	.dbline 733
; 		  		dolbye_display = 7;				//display dolby e 6x1
	ldi R24,7
	sts _dolbye_display,R24
	.dbline 734
; 				dolbydigital_display = 0;		//not displaying DD
	clr R2
	sts _dolbydigital_display,R2
	.dbline 735
; 				}
	.dbline 736
; 			}
	.dbline 737
; 		  break;
	xjmp L67
L92:
	.dbline 739
; 		default:
; 		  if (dolbydigital && PCM){
	lds R2,_dolbydigital
	tst R2
	brne X38
	xjmp L158
X38:
	lds R2,_PCM
	tst R2
	brne X39
	xjmp L158
X39:
	.dbline 739
	.dbline 740
; 		  	 *(line3 + 7) = 0x4F; //O
	ldi R24,79
	lds R30,_line3
	lds R31,_line3+1
	std z+7,R24
	.dbline 741
; 		  	 *(line3 + 8) = 0x54; //T
	ldi R24,84
	lds R30,_line3
	lds R31,_line3+1
	std z+8,R24
	.dbline 742
; 			 *(line3 + 9) = 0x48; //H
	ldi R24,72
	lds R30,_line3
	lds R31,_line3+1
	std z+9,R24
	.dbline 743
; 		  	 *(line3 + 10) = 0x45; //E
	ldi R24,69
	lds R30,_line3
	lds R31,_line3+1
	std z+10,R24
	.dbline 744
; 		  	 *(line3 + 11) = 0x52; //R
	ldi R24,82
	lds R30,_line3
	lds R31,_line3+1
	std z+11,R24
	.dbline 745
; 		  	 NO_LOCK = 0;	   			//was previously in no lock status
	clr R2
	sts _NO_LOCK,R2
	.dbline 746
; 			 if (dolbydigital_display != 8){  //only refresh display if new data
	lds R24,_dolbydigital_display
	cpi R24,8
	breq L160
	.dbline 746
	.dbline 747
; 			  	OPTREX_lcd_display(line3,line2);
	lds R18,_line2
	lds R19,_line2+1
	lds R16,_line3
	lds R17,_line3+1
	xcall _OPTREX_lcd_display
	.dbline 748
; 		  		dolbydigital_display = 8;		//display DD other mode
	ldi R24,8
	sts _dolbydigital_display,R24
	.dbline 749
; 				dolbye_display = 0;	   			//not displaying dolby e
	clr R2
	sts _dolbye_display,R2
	.dbline 750
; 				}
L160:
	.dbline 751
; 			 }
L158:
	.dbline 752
; 		  if (dolbye && PCM){
	lds R2,_dolbye
	tst R2
	brne X40
	xjmp L67
X40:
	lds R2,_PCM
	tst R2
	brne X41
	xjmp L67
X41:
	.dbline 752
	.dbline 753
; 		  	 *(line3 + 9) = 0x4F; //O
	ldi R24,79
	lds R30,_line3
	lds R31,_line3+1
	std z+9,R24
	.dbline 754
; 		  	 *(line3 + 10) = 0x54; //T
	ldi R24,84
	lds R30,_line3
	lds R31,_line3+1
	std z+10,R24
	.dbline 755
; 		  	 *(line3 + 11) = 0x48; //H
	ldi R24,72
	lds R30,_line3
	lds R31,_line3+1
	std z+11,R24
	.dbline 756
; 		  	 *(line3 + 12) = 0x45; //E
	ldi R24,69
	lds R30,_line3
	lds R31,_line3+1
	std z+12,R24
	.dbline 757
; 			 *(line3 + 13) = 0x52; //R
	ldi R24,82
	lds R30,_line3
	lds R31,_line3+1
	std z+13,R24
	.dbline 758
; 		  	 NO_LOCK = 0;	   			//was previously in no lock status
	clr R2
	sts _NO_LOCK,R2
	.dbline 759
; 			 if (dolbye_display != 8){			//only refresh display if new data
	lds R24,_dolbye_display
	cpi R24,8
	breq L67
	.dbline 759
	.dbline 760
; 			  	OPTREX_lcd_display(line3,line2);
	lds R18,_line2
	lds R19,_line2+1
	lds R16,_line3
	lds R17,_line3+1
	xcall _OPTREX_lcd_display
	.dbline 761
; 		  		dolbye_display = 8;				//display dolby e other
	ldi R24,8
	sts _dolbye_display,R24
	.dbline 762
; 				dolbydigital_display = 0;		//not displaying DD
	clr R2
	sts _dolbydigital_display,R2
	.dbline 763
; 				}
	.dbline 764
; 			}
	.dbline 765
; 		 }
	.dbline 766
; 	}
	xjmp L67
L66:
	.dbline 772
; 	else //if (no_com == 1){				// was it no com mode, if yes update screen
; 	   //OPTREX_lcd_display(line1,line2);
; 	   //OPTREX_lcd_display(line3,line2);
; 	   //no_com = 0;			  		// reset the no com scenario
; 	   //com_counter = 0;				// reset the no com counter
; 	   uartvalid = 0;				// data received was not valid
	clr R20
L67:
	.dbline 775
; 	 //  }
; 	// }
;  return uartvalid;
	mov R16,R20
	.dbline -2
L65:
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
	.dbline 779
; }
; /***************************************************************/
; void UART0_com_check(void)
; {
	.dbline 780
;  if (uart_valid0 == 0){
	lds R2,_uart_valid0
	tst R2
	brne L167
	.dbline 780
	.dbline 781
;  	if (com_counter0 != Communication_Counter)
	lds R24,_com_counter0
	lds R25,_com_counter0+1
	cpi R24,184
	ldi R30,11
	cpc R25,R30
	breq L169
	.dbline 782
; 	   ++com_counter0;
	adiw R24,1
	sts _com_counter0+1,R25
	sts _com_counter0,R24
	xjmp L170
L169:
	.dbline 783
; 	else{
	.dbline 784
; 	   com_counter0 = 0;	   //start the com counter
	clr R2
	clr R3
	sts _com_counter0+1,R3
	sts _com_counter0,R2
	.dbline 785
; 	   buffer_free0 = 1;	   // resend data
	ldi R24,1
	sts _buffer_free0,R24
	.dbline 786
; 	   uart_valid0 = 1;
	sts _uart_valid0,R24
	.dbline 787
; 	   uart_byte1 = 0;
	sts _uart_byte1,R2
	.dbline 788
; 	   UART0_setup(audio, volume);
	lds R18,_volume
	lds R16,_audio
	xcall _UART0_setup
	.dbline 789
; 	   uart_valid0 = 0;
	clr R2
	sts _uart_valid0,R2
	.dbline 798
; 	  /* if (no_com == 0){   //was it in com mode, yes update screen
; 	   	  no_com = 1; 	 	   //their is no communication occurring
; 		  //*(line2 + Com_Offset) = 0x4E;	// if no com place a N
; 		  //*(line2 + Com_Offset + 1) = 0x43;	// if no com place a C
; 		  //OPTREX_lcd_display(line1,line2);
; 		  OPTREX_lcd_display(line3,line2);
; 		  
; 		  } */
; 	 	}
L170:
	.dbline 799
L167:
	.dbline -2
L166:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e UART0_transmit_counter _UART0_transmit_counter fV
	.even
_UART0_transmit_counter::
	.dbline -1
	.dbline 803
; 	}
; } 
; /***************************************************************/
; void UART0_transmit_counter(void)
; {
	.dbline 804
;  if (buffer_free0 == 0){
	lds R2,_buffer_free0
	tst R2
	brne L172
	.dbline 804
	.dbline 805
;  	if (transmit_counter0 != Transmit_Counter)
	lds R24,_transmit_counter0
	lds R25,_transmit_counter0+1
	cpi R24,244
	ldi R30,1
	cpc R25,R30
	breq L174
	.dbline 806
; 	   ++transmit_counter0;
	adiw R24,1
	sts _transmit_counter0+1,R25
	sts _transmit_counter0,R24
	xjmp L175
L174:
	.dbline 807
; 	else{
	.dbline 808
; 	   transmit_counter0 = 0;	   //start the transmit counter
	clr R2
	clr R3
	sts _transmit_counter0+1,R3
	sts _transmit_counter0,R2
	.dbline 809
; 	   uart_received0 = 0;		   //reset uart received flag
	sts _uart_received0,R2
	.dbline 810
; 	   UART0_transmit(uart_tx_data0);
	lds R16,_uart_tx_data0
	xcall _UART0_transmit
	.dbline 811
; 		  }
L175:
	.dbline 812
L172:
	.dbline -2
L171:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e UART0_setup _UART0_setup fV
;   volume_level -> R18
;   audio_status -> R16
	.even
_UART0_setup::
	.dbline -1
	.dbline 816
; 	}
; } 
; /***************************************************************/
; void UART0_setup(unsigned char audio_status, unsigned char volume_level)
; {
	.dbline 817
;  if (uart_byte1 == 0 && buffer_free0 == 1 && uart_valid0 == 1){
	lds R2,_uart_byte1
	tst R2
	brne L177
	lds R24,_buffer_free0
	cpi R24,1
	brne L177
	lds R24,_uart_valid0
	cpi R24,1
	brne L177
	.dbline 817
	.dbline 818
;  	uart_tx_data0 = 0;			//reset uart data
	clr R2
	sts _uart_tx_data0,R2
	.dbline 819
; 	uart_tx_data0 = uart_tx_data0 | audio_status;		  //audio data in the first byte
	or R2,R16
	sts _uart_tx_data0,R2
	.dbline 820
; 	if (digital == 1)
	lds R24,_digital
	cpi R24,1
	brne L179
	.dbline 821
; 	   uart_tx_data0 |= 0x10;	//set bit 4
	mov R24,R2
	ori R24,16
	sts _uart_tx_data0,R24
L179:
	.dbline 822
; 	if (embedded == 1)
	lds R24,_embedded
	cpi R24,1
	brne L181
	.dbline 823
; 	   uart_tx_data0 |= 0x30;	//set bit 4 and 5
	lds R24,_uart_tx_data0
	ori R24,48
	sts _uart_tx_data0,R24
L181:
	.dbline 824
; 	 uart_tx_data0 |= 0xC0;		//set bit 6 and 7 for framing
	lds R24,_uart_tx_data0
	ori R24,192
	sts _uart_tx_data0,R24
	.dbline 825
; 	 buffer_free0 = 0;			//new data ready for transmission
	clr R2
	sts _buffer_free0,R2
	.dbline 826
; 	 uart_byte1 = 1;			//first byte is now ready for transmission
	ldi R24,1
	sts _uart_byte1,R24
	.dbline 828
; 	 	
; 	 }
	xjmp L178
L177:
	.dbline 829
;  else if (uart_byte1 == 1 && buffer_free0 == 1 && uart_valid0== 1){
	lds R24,_uart_byte1
	cpi R24,1
	brne L183
	lds R24,_buffer_free0
	cpi R24,1
	brne L183
	lds R24,_uart_valid0
	cpi R24,1
	brne L183
	.dbline 829
	.dbline 830
;  	 uart_tx_data0 = 0;	  	 	 //reset uart data
	clr R2
	sts _uart_tx_data0,R2
	.dbline 831
; 	 uart_tx_data0 = uart_tx_data0 | volume_level;	//volume data in the second byte
	or R2,R18
	sts _uart_tx_data0,R2
	.dbline 832
; 	 buffer_free0 = 0;			 //new data ready for transmission
	clr R2
	sts _buffer_free0,R2
	.dbline 833
; 	 uart_byte1 = 0;			 //second byteis now ready for transmission
	sts _uart_byte1,R2
	.dbline 835
; 	 	
; 	 }
L183:
L178:
	.dbline -2
L176:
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
	.dbline 844
; }
; /******** THIS IS THE END OF THE UART0 SUBROUTINES ***************/
; 
; 
; /*****************************************************************/
; /*	This is for the UART1					 */
; /*****************************************************************/
; void UART1_transmit(unsigned char data)
; {
	.dbline 847
; 	 //if (data != 0){
; 	 /* wait for empty transmit buffer */
; 	 if (buffer_free1 == 0){	// then data has been refreshed
	lds R2,_buffer_free1
	tst R2
	brne L186
	.dbline 847
	.dbline 848
; 		if ((UCSR1A & 0x20) != 0){	  //UDRE1 is bit 5
	lds R2,155
	sbrs R2,5
	rjmp L188
	.dbline 848
	.dbline 850
; 	       /* Put data into buffer and send it*/
; 		   UDR1 = data;
	sts 156,R16
	.dbline 851
; 		   buffer_free1 = 1; //data has been transmitted
	ldi R24,1
	sts _buffer_free1,R24
	.dbline 852
; 		   }
L188:
	.dbline 853
L186:
	.dbline -2
L185:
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
	.dbline 858
; 	}
; }
; 
; /***************************************************************/
; unsigned char UART1_receive(void)
; {
	.dbline 864
;  unsigned char i;
;  unsigned char dummy;
;  
; 	/* wait for data to be recieved */
; 	//while (! (UCSR1A & (1<<RXC1)))
; 	if ((UCSR1A & 0x80) != 0){	//RXC1 is bit 7
	lds R2,155
	sbrs R2,7
	rjmp L191
	.dbline 864
	.dbline 866
; 		/* get and return received data from buffer */
; 		if ((UCSR1A & 0x1C) == 0){ //Checking for Parity, Framing and Buffer Errors
	lds R24,155
	andi R24,28
	brne L193
	.dbline 866
	.dbline 867
; 		   i = UDR1;
	lds R16,156
	.dbline 868
; 		   uart_received1 = 1;
	ldi R24,1
	sts _uart_received1,R24
	.dbline 869
; 		   }
	xjmp L194
L193:
	.dbline 871
; 		else
; 			dummy = UDR1;
	lds R18,156
L194:
	.dbline 872
; 	}
L191:
	.dbline 873
;  return i;
	.dbline -2
L190:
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
	.dbline 877
; }
; /**************************************************************/
; void UART1_flush(void)
; {
	xjmp L197
L196:
	.dbline 882
	lds R16,156
L197:
	.dbline 882
; 	 unsigned char dummy;
; 	 
; 	 /* if data is available in the receiver buffer empty it */
; 	 
; 	 while ((UCSR1A & 0x80) == 0) dummy = UDR1;		//RXC1 is bit 7
	lds R2,155
	sbrs R2,7
	rjmp L196
	.dbline -2
L195:
	.dbline 0 ; func end
	ret
	.dbsym r dummy 16 c
	.dbend
	.dbfunc e UART1_transmit_counter _UART1_transmit_counter fV
	.even
_UART1_transmit_counter::
	.dbline -1
	.dbline 887
; 	 
; }
; /***************************************************************/
; void UART1_transmit_counter(void)
; {
	.dbline 888
;  if (buffer_free1 == 0){
	lds R2,_buffer_free1
	tst R2
	brne L200
	.dbline 888
	.dbline 889
;  	if (transmit_counter1 != Transmit_Counter1)
	lds R24,_transmit_counter1
	lds R25,_transmit_counter1+1
	cpi R24,250
	ldi R30,0
	cpc R25,R30
	breq L202
	.dbline 890
; 	   ++transmit_counter1;
	adiw R24,1
	sts _transmit_counter1+1,R25
	sts _transmit_counter1,R24
	xjmp L203
L202:
	.dbline 891
; 	else{
	.dbline 892
; 	   transmit_counter1 = 0;	   //start the transmit counter
	clr R2
	clr R3
	sts _transmit_counter1+1,R3
	sts _transmit_counter1,R2
	.dbline 893
; 	   uart_received1 = 0;		   //reset uart received flag
	sts _uart_received1,R2
	.dbline 894
; 	   UART1_transmit(uart_tx_data1);
	lds R16,_uart_tx_data1
	xcall _UART1_transmit
	.dbline 896
; 	   
; 	   buffer_free1 = 1;	   // resend data
	ldi R24,1
	sts _buffer_free1,R24
	.dbline 897
; 	   uart_valid1 = 1;
	sts _uart_valid1,R24
	.dbline 898
; 	   UART1_setup(level);
	lds R16,_level
	xcall _UART1_setup
	.dbline 899
; 	  }
L203:
	.dbline 900
L200:
	.dbline -2
L199:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e UART1_setup _UART1_setup fV
;   volume_level -> R16
	.even
_UART1_setup::
	.dbline -1
	.dbline 904
; 	}
; } 
; /***************************************************************/
; void UART1_setup(unsigned char volume_level)
; {
	.dbline 905
;  if (uart_byte2 == 0 && buffer_free1 == 1 && uart_valid1 == 1){
	lds R2,_uart_byte2
	tst R2
	brne L205
	lds R24,_buffer_free1
	cpi R24,1
	brne L205
	lds R24,_uart_valid1
	cpi R24,1
	brne L205
	.dbline 905
	.dbline 906
;  	uart_tx_data1 = 0;				 	  	 //reset uart data
	clr R2
	sts _uart_tx_data1,R2
	.dbline 907
; 	uart_tx_data1 = uart_tx_data1 | 0xFF;    //framing byte is the first byte
	mov R24,R2
	ori R24,255
	sts _uart_tx_data1,R24
	.dbline 908
; 	 buffer_free1 = 0;			  			 //new data ready for transmission
	sts _buffer_free1,R2
	.dbline 909
; 	 uart_byte2 = 1;						 //first byte is now ready for transmission
	ldi R24,1
	sts _uart_byte2,R24
	.dbline 910
; 	 }
	xjmp L206
L205:
	.dbline 911
;  else if (uart_byte2 == 1 && buffer_free1 == 1 && uart_valid1 == 1){
	lds R24,_uart_byte2
	cpi R24,1
	brne L207
	lds R24,_buffer_free1
	cpi R24,1
	brne L207
	lds R24,_uart_valid1
	cpi R24,1
	brne L207
	.dbline 911
	.dbline 912
;  	 uart_tx_data1 = 0;	  	 	 		    //reset uart data
	clr R2
	sts _uart_tx_data1,R2
	.dbline 913
; 	 uart_tx_data1 = uart_tx_data1 | 0x05;	//address byte is the second byte
	mov R24,R2
	ori R24,5
	sts _uart_tx_data1,R24
	.dbline 914
; 	 buffer_free1 = 0;			   	 		//new data ready for transmission
	sts _buffer_free1,R2
	.dbline 915
; 	 uart_byte2 = 2;			 			//second byte is now ready for transmission
	ldi R24,2
	sts _uart_byte2,R24
	.dbline 916
; 	 }
	xjmp L208
L207:
	.dbline 917
;  else if (uart_byte2 == 2 && buffer_free1 == 1 && uart_valid1 == 1){
	lds R24,_uart_byte2
	cpi R24,2
	brne L209
	lds R24,_buffer_free1
	cpi R24,1
	brne L209
	lds R24,_uart_valid1
	cpi R24,1
	brne L209
	.dbline 917
	.dbline 918
;  	 uart_tx_data1 = 0;	  	 	 		    //reset uart data
	clr R2
	sts _uart_tx_data1,R2
	.dbline 919
; 	 uart_tx_data1 = uart_tx_data1 | 0x00;	//command byte is the third byte
	sts _uart_tx_data1,R2
	.dbline 920
; 	 buffer_free1 = 0;			   	 		//new data ready for transmission
	sts _buffer_free1,R2
	.dbline 921
; 	 uart_byte2 = 3;			 			//third byte is now ready for transmission
	ldi R24,3
	sts _uart_byte2,R24
	.dbline 922
; 	 }
	xjmp L210
L209:
	.dbline 923
;  else if (uart_byte2 == 3 && buffer_free1 == 1 && uart_valid1 == 1){
	lds R24,_uart_byte2
	cpi R24,3
	brne L211
	lds R24,_buffer_free1
	cpi R24,1
	brne L211
	lds R24,_uart_valid1
	cpi R24,1
	brne L211
	.dbline 923
	.dbline 924
;  	 uart_tx_data1 = 0;	  	 	 		  	 //reset uart data
	clr R2
	sts _uart_tx_data1,R2
	.dbline 925
; 	 uart_tx_data1 = uart_tx_data1 | 0x01;	 //response byte in the fourth byte
	mov R24,R2
	ori R24,1
	sts _uart_tx_data1,R24
	.dbline 926
; 	 buffer_free1 = 0;			   	 		 //new data ready for transmission
	sts _buffer_free1,R2
	.dbline 927
; 	 uart_byte2 = 4;			 			 //fourth byte is now ready for transmission
	ldi R24,4
	sts _uart_byte2,R24
	.dbline 928
; 	 }
	xjmp L212
L211:
	.dbline 929
;  else if (uart_byte2 == 4 && buffer_free1 == 1 && uart_valid1 == 1){
	lds R24,_uart_byte2
	cpi R24,4
	brne L213
	lds R24,_buffer_free1
	cpi R24,1
	brne L213
	lds R24,_uart_valid1
	cpi R24,1
	brne L213
	.dbline 929
	.dbline 930
;  	 uart_tx_data1 = 0;	  	 	 		  	 //reset uart data
	clr R2
	sts _uart_tx_data1,R2
	.dbline 931
; 	 uart_tx_data1 = uart_tx_data1 | volume_level;	 //data byte in the fifth byte
	or R2,R16
	sts _uart_tx_data1,R2
	.dbline 932
; 	 buffer_free1 = 0;			   	 		 //new data ready for transmission
	clr R2
	sts _buffer_free1,R2
	.dbline 933
; 	 uart_byte2 = 5;			 			 //fifth byte is now ready for transmission
	ldi R24,5
	sts _uart_byte2,R24
	.dbline 934
; 	 }
	xjmp L214
L213:
	.dbline 935
; else if (uart_byte2 == 5 && buffer_free1 == 1 && uart_valid1 == 1){
	lds R24,_uart_byte2
	cpi R24,5
	brne L215
	lds R24,_buffer_free1
	cpi R24,1
	brne L215
	lds R24,_uart_valid1
	cpi R24,1
	brne L215
	.dbline 935
	.dbline 936
;  	 uart_tx_data1 = 0;	  	 	 		  	 //reset uart data
	clr R2
	sts _uart_tx_data1,R2
	.dbline 937
; 	 uart_tx_data1 = uart_tx_data1 | 0xAA;	 //termination byte in the sixth byte
	mov R24,R2
	ori R24,170
	sts _uart_tx_data1,R24
	.dbline 938
; 	 buffer_free1 = 0;			   	 		 //new data ready for transmission
	sts _buffer_free1,R2
	.dbline 939
; 	 uart_byte2 = 0;			 			 //sixth byte is now ready for transmission
	sts _uart_byte2,R2
	.dbline 940
; 	 }
L215:
L214:
L212:
L210:
L208:
L206:
	.dbline -2
L204:
	.dbline 0 ; func end
	ret
	.dbsym r volume_level 16 c
	.dbend
	.dbfunc e UART1_com_check _UART1_com_check fV
	.even
_UART1_com_check::
	.dbline -1
	.dbline 945
; }
; 		  	
; /***************************************************************/
; void UART1_com_check(void)
; {
	.dbline 946
;  if (uart_valid1 == 0){
	lds R2,_uart_valid1
	tst R2
	brne L218
	.dbline 946
	.dbline 947
;  	if (com_counter1 != Communication_Counter)
	lds R24,_com_counter1
	lds R25,_com_counter1+1
	cpi R24,184
	ldi R30,11
	cpc R25,R30
	breq L220
	.dbline 948
; 	   ++com_counter1;
	adiw R24,1
	sts _com_counter1+1,R25
	sts _com_counter1,R24
	xjmp L221
L220:
	.dbline 949
; 	else{
	.dbline 950
; 	   com_counter1 = 0;	   //start the com counter
	clr R2
	clr R3
	sts _com_counter1+1,R3
	sts _com_counter1,R2
	.dbline 964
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
L221:
	.dbline 965
L218:
	.dbline -2
L217:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e READ_ENCODER1 _READ_ENCODER1 fc
;              i -> R16
	.even
_READ_ENCODER1::
	.dbline -1
	.dbline 974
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
	.dbline 979
; 	 unsigned char i;
; 	 
; 	 /* Read Portc pins */
; 
; 	 i = PINC;
	in R16,0x13
	.dbline 981
; 	 
; 	 return i;
	.dbline -2
L222:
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
	.dbline 985
; }	 
; /**************************************************************/
; void TRANSLATE_ENCODER1(unsigned char encoder1)
; {
	.dbline 986
; 	 if ((encoder1 & 0x04) == 0){
	sbrc R20,2
	rjmp L224
	.dbline 986
	.dbline 987
; 	 	if (release1 == 0 && switch1 == 0){
	lds R2,_release1
	tst R2
	breq X43
	xjmp L225
X43:
	lds R2,_switch1
	lds R3,_switch1+1
	tst R2
	breq X44
	xjmp L225
X44:
	tst R3
	breq X45
	xjmp L225
X45:
X42:
	.dbline 987
	.dbline 988
; 		   switch1 = 1;	   // encoder1 switch is pressed
	ldi R24,1
	ldi R25,0
	sts _switch1+1,R25
	sts _switch1,R24
	.dbline 1000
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
	brne L228
	.dbline 1000
	.dbline 1001
; 		   	  *(line2 + Audio_Offset - 1) = 0x44;		//D
	ldi R24,68
	lds R30,_line2
	lds R31,_line2+1
	std z+1,R24
	.dbline 1002
; 			  *(line2 + Audio_Offset) = 0x31;
	ldi R24,49
	lds R30,_line2
	lds R31,_line2+1
	std z+2,R24
	.dbline 1003
; 			  digital = 1;
	ldi R24,1
	sts _digital,R24
	.dbline 1004
; 			  analog = 0;
	clr R2
	sts _analog,R2
	.dbline 1005
; 			  audio = 0;				 // must reset the audio status counter
	sts _audio,R2
	.dbline 1006
; 			  OPTREX_lcd_display(line3,line2);
	lds R18,_line2
	lds R19,_line2+1
	lds R16,_line3
	lds R17,_line3+1
	xcall _OPTREX_lcd_display
	.dbline 1007
; 			  screen = 0;
	clr R2
	sts _screen,R2
	.dbline 1008
; 			  }
	xjmp L225
L228:
	.dbline 1009
; 		   else if (digital == 1){
	lds R24,_digital
	cpi R24,1
	brne L230
	.dbline 1009
	.dbline 1010
; 		   	  *(line2 + Audio_Offset - 1) = 0x53; 	   //S
	ldi R24,83
	lds R30,_line2
	lds R31,_line2+1
	std z+1,R24
	.dbline 1011
; 			  *(line2 + Audio_Offset) = 0x31;
	ldi R24,49
	lds R30,_line2
	lds R31,_line2+1
	std z+2,R24
	.dbline 1012
; 			  OPTREX_lcd_display(line3,line2);
	lds R18,_line2
	lds R19,_line2+1
	lds R16,_line3
	lds R17,_line3+1
	xcall _OPTREX_lcd_display
	.dbline 1013
; 			  audio = 0;				 // must reset the audio status counter
	clr R2
	sts _audio,R2
	.dbline 1014
; 			  embedded = 1;
	ldi R24,1
	sts _embedded,R24
	.dbline 1015
; 			  digital = 0;
	sts _digital,R2
	.dbline 1016
; 			  screen = 0;
	sts _screen,R2
	.dbline 1017
; 			  }
	xjmp L225
L230:
	.dbline 1018
; 		   else if (embedded == 1){
	lds R24,_embedded
	cpi R24,1
	brne L225
	.dbline 1018
	.dbline 1019
; 		 	  *(line2 + Audio_Offset - 1) = 0x41;   	   //A
	ldi R24,65
	lds R30,_line2
	lds R31,_line2+1
	std z+1,R24
	.dbline 1020
; 			  *(line2 + Audio_Offset) = 0x31;
	ldi R24,49
	lds R30,_line2
	lds R31,_line2+1
	std z+2,R24
	.dbline 1021
; 			  audio = 0;				 // must reset the audio status counter
	clr R2
	sts _audio,R2
	.dbline 1022
; 			  OPTREX_lcd_display(line3,line2);
	lds R18,_line2
	lds R19,_line2+1
	lds R16,_line3
	lds R17,_line3+1
	xcall _OPTREX_lcd_display
	.dbline 1023
; 			  embedded = 0;
	clr R2
	sts _embedded,R2
	.dbline 1024
; 			  analog = 1;
	ldi R24,1
	sts _analog,R24
	.dbline 1025
; 			  screen = 0;
	sts _screen,R2
	.dbline 1026
; 			  }
	.dbline 1027
; 		  }
	.dbline 1028
; 		}
	xjmp L225
L224:
	.dbline 1029
; 	 	else{
	.dbline 1031
; 		//switch1 = 0;	   // encoder1 switch is not pressed
; 			if (switch1 == 1)
	lds R24,_switch1
	lds R25,_switch1+1
	cpi R24,1
	ldi R30,0
	cpc R25,R30
	brne L234
	.dbline 1032
; 		   	   release1 = 1;
	ldi R24,1
	sts _release1,R24
L234:
	.dbline 1033
L225:
	.dbline -2
L223:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbsym r encoder1 20 c
	.dbend
	.dbfunc e DEBOUNCE_ENCODER1 _DEBOUNCE_ENCODER1 fV
	.even
_DEBOUNCE_ENCODER1::
	.dbline -1
	.dbline 1037
; 		}
; }
; /**************************************************************/
; void DEBOUNCE_ENCODER1(void)
; {
	.dbline 1038
;  if (release1 == 1){
	lds R24,_release1
	cpi R24,1
	brne L237
	.dbline 1038
	.dbline 1039
;  	if (switch1_counter < SWITCH1_DEBOUNCE)
	lds R24,_switch1_counter
	cpi R24,255
	brsh L239
	.dbline 1040
; 	   ++switch1_counter;
	subi R24,255    ; addi 1
	sts _switch1_counter,R24
	xjmp L240
L239:
	.dbline 1041
; 	else{
	.dbline 1042
; 		switch1_counter = 0;
	clr R2
	sts _switch1_counter,R2
	.dbline 1043
; 		release1 = 0;
	sts _release1,R2
	.dbline 1044
; 		switch1 = 0;
	clr R3
	sts _switch1+1,R3
	sts _switch1,R2
	.dbline 1045
; 		}
L240:
	.dbline 1046
L237:
	.dbline -2
L236:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e TRANSLATE_SHAFT_ENCODER1 _TRANSLATE_SHAFT_ENCODER1 fV
;       encoder1 -> R16
	.even
_TRANSLATE_SHAFT_ENCODER1::
	xcall push_gset1
	.dbline -1
	.dbline 1050
; 	}
; }
; /**************************************************************/
; void TRANSLATE_SHAFT_ENCODER1(unsigned char encoder1)
; {
	.dbline 1051
	mov R20,R16
	clr R21
	andi R20,3
	andi R21,0
	cpi R20,0
	cpc R20,R21
	breq L245
X46:
	cpi R20,1
	ldi R30,0
	cpc R21,R30
	breq L246
	cpi R20,2
	ldi R30,0
	cpc R21,R30
	breq L247
	xjmp L242
X47:
	.dbline 1051
; 	 switch (encoder1 & 0x03){
L245:
	.dbline 1053
; 	 case 0:
; 	 	shaft_encoder1 = 0;	   // encoder1 switch is pressed
	clr R2
	sts _shaft_encoder1,R2
	.dbline 1054
; 		break;
	xjmp L243
L246:
	.dbline 1056
; 	 case 1:
; 	 	shaft_encoder1 = 2;
	ldi R24,2
	sts _shaft_encoder1,R24
	.dbline 1057
; 		break;
	xjmp L243
L247:
	.dbline 1059
; 	 case 2:
; 	 	shaft_encoder1 = 1;
	ldi R24,1
	sts _shaft_encoder1,R24
	.dbline 1060
; 		break;
	xjmp L243
L242:
	.dbline 1062
	ldi R24,3
	sts _shaft_encoder1,R24
	.dbline 1063
L243:
	.dbline -2
L241:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbsym r encoder1 16 c
	.dbend
	.dbfunc e PROCESS_SHAFT_ENCODER1 _PROCESS_SHAFT_ENCODER1 fV
	.area func_lit(rom, con, rel)
L283:
	.word `L252
	.word `L253
	.word `L254
	.word `L255
	.word `L256
	.word `L257
	.word `L258
	.word `L259
	.word `L260
	.word `L261
	.word `L262
	.word `L263
	.word `L264
	.word `L265
	.word `L266
	.word `L267
	.word `L268
	.word `L269
	.word `L270
	.word `L271
	.word `L272
	.word `L273
	.word `L274
	.word `L275
	.word `L276
	.word `L277
	.word `L278
	.word `L279
	.word `L280
	.word `L281
	.word `L282
	.area text(rom, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\working\ams4e.c
;          shaft -> R20
	.even
_PROCESS_SHAFT_ENCODER1::
	xcall push_gset1
	mov R20,R16
	.dbline -1
	.dbline 1067
; 	 default:
; 	 	shaft_encoder1 = 3;
; 		}	
; }
; /***************************************************************/
; void PROCESS_SHAFT_ENCODER1(unsigned char shaft)
; {
	.dbline 1070
	mov R2,R20
	clr R3
	lds R20,_encoder_state1
	clr R21
	add R20,R2
	adc R21,R3
	cpi R20,0
	ldi R30,0
	cpc R21,R30
	brge X49
	xjmp L249
X49:
	ldi R24,30
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brge X50
	xjmp L249
X50:
	ldi R16,2
	ldi R17,0
	movw R18,R20
	xcall empy16s
	movw R30,R16
	ldi R24,<L283
	ldi R25,>L283
	add R30,R24
	adc R31,R25
	lpm R0,Z+
	lpm R1,Z
	movw R30,R0
	ijmp
X48:
	.dbline 1070
; 	// i is the state machine status 
; 	 
; 	 switch (encoder_state1+shaft){
L252:
	.dbline 1072
; 	 case 0:
; 	 	  encoder_state1 = 0;
	clr R2
	sts _encoder_state1,R2
	.dbline 1073
; 		  break;
	xjmp L250
L253:
	.dbline 1075
; 	 case 1:
; 	 	  encoder_state1 = 20;
	ldi R24,20
	sts _encoder_state1,R24
	.dbline 1076
; 		  break;
	xjmp L250
L254:
	.dbline 1078
; 	 case 2: 
; 	 	  encoder_state1 = 8;
	ldi R24,8
	sts _encoder_state1,R24
	.dbline 1079
; 		  encoder_action1 = 1;
	ldi R24,1
	sts _encoder_action1,R24
	.dbline 1080
; 		  break;
	xjmp L250
L255:
	.dbline 1082
; 	 case 3:
; 	 	  encoder_state1 = 0;
	clr R2
	sts _encoder_state1,R2
	.dbline 1083
; 		  break;
	xjmp L250
L256:
	.dbline 1087
; 
; 
; 	 case 4:
; 	 	  encoder_state1 = 0;
	clr R2
	sts _encoder_state1,R2
	.dbline 1088
; 		  break;
	xjmp L250
L257:
	.dbline 1090
; 	 case 5:
; 	 	  encoder_state1 = 4;
	ldi R24,4
	sts _encoder_state1,R24
	.dbline 1091
; 		  break;
	xjmp L250
L258:
	.dbline 1093
; 	 case 6:
; 	 	  encoder_state1 = 4;
	ldi R24,4
	sts _encoder_state1,R24
	.dbline 1094
; 		  break;
	xjmp L250
L259:
	.dbline 1096
; 	 case 7:
; 	 	  encoder_state1 = 28;
	ldi R24,28
	sts _encoder_state1,R24
	.dbline 1097
; 		  break;
	xjmp L250
L260:
	.dbline 1101
; 
; 
; 	 case 8:
; 	 	  encoder_state1 = 16;
	ldi R24,16
	sts _encoder_state1,R24
	.dbline 1102
; 		  break;
	xjmp L250
L261:
	.dbline 1104
; 	 case 9:
; 	 	  encoder_state1 = 8;
	ldi R24,8
	sts _encoder_state1,R24
	.dbline 1105
; 		  break;
	xjmp L250
L262:
	.dbline 1107
; 	 case 10:
; 	 	  encoder_state1 = 8;
	ldi R24,8
	sts _encoder_state1,R24
	.dbline 1108
; 		  break;
	xjmp L250
L263:
	.dbline 1110
; 	 case 11:
; 	 	  encoder_state1 = 12;
	ldi R24,12
	sts _encoder_state1,R24
	.dbline 1111
; 		  break;
	xjmp L250
L264:
	.dbline 1115
; 
; 
; 	 case 12:
; 	 	  encoder_state1 = 12;
	ldi R24,12
	sts _encoder_state1,R24
	.dbline 1116
; 		  break;
	xjmp L250
L265:
	.dbline 1118
; 	 case 13:
; 	 	  encoder_state1 = 4;
	ldi R24,4
	sts _encoder_state1,R24
	.dbline 1119
; 		  break;
	xjmp L250
L266:
	.dbline 1121
; 	 case 14:
; 	 	  encoder_state1 = 24;
	ldi R24,24
	sts _encoder_state1,R24
	.dbline 1122
; 		  break;
	xjmp L250
L267:
	.dbline 1124
; 	 case 15:
; 	 	  encoder_state1 = 12;
	ldi R24,12
	sts _encoder_state1,R24
	.dbline 1125
; 		  break;
	xjmp L250
L268:
	.dbline 1129
; 
; 
; 	 case 16:
; 	 	  encoder_state1 = 16;
	ldi R24,16
	sts _encoder_state1,R24
	.dbline 1130
; 		  break;
	xjmp L250
L269:
	.dbline 1132
; 	 case 17:
; 	 	  encoder_state1 = 20;
	ldi R24,20
	sts _encoder_state1,R24
	.dbline 1133
; 		  encoder_action1 = 2;
	ldi R24,2
	sts _encoder_action1,R24
	.dbline 1134
; 		  break;
	xjmp L250
L270:
	.dbline 1136
; 	 case 18:
; 	 	  encoder_state1 = 8;
	ldi R24,8
	sts _encoder_state1,R24
	.dbline 1137
; 		  break;
	xjmp L250
L271:
	.dbline 1139
; 	 case 19:
; 	 	  encoder_state1 = 16;
	ldi R24,16
	sts _encoder_state1,R24
	.dbline 1140
; 		  break;
	xjmp L250
L272:
	.dbline 1144
; 
; 
; 	 case 20:
; 	 	  encoder_state1 = 0;
	clr R2
	sts _encoder_state1,R2
	.dbline 1145
; 		  break;
	xjmp L250
L273:
	.dbline 1147
; 	 case 21:
; 	 	  encoder_state1 = 20;
	ldi R24,20
	sts _encoder_state1,R24
	.dbline 1148
; 		  break;
	xjmp L250
L274:
	.dbline 1150
; 	 case 22:
; 	 	  encoder_state1 = 20;
	ldi R24,20
	sts _encoder_state1,R24
	.dbline 1151
; 		  break;
	xjmp L250
L275:
	.dbline 1153
; 	 case 23:
; 	 	  encoder_state1 = 28;
	ldi R24,28
	sts _encoder_state1,R24
	.dbline 1154
; 		  break;
	xjmp L250
L276:
	.dbline 1158
; 
; 
; 	 case 24:
; 	 	  encoder_state1 = 16;
	ldi R24,16
	sts _encoder_state1,R24
	.dbline 1159
; 		  break;
	xjmp L250
L277:
	.dbline 1161
; 	 case 25:
; 	 	  encoder_state1 = 24;
	ldi R24,24
	sts _encoder_state1,R24
	.dbline 1162
; 		  break;
	xjmp L250
L278:
	.dbline 1164
; 	 case 26:
; 	 	  encoder_state1 = 24;
	ldi R24,24
	sts _encoder_state1,R24
	.dbline 1165
; 		  break;
	xjmp L250
L279:
	.dbline 1167
; 	 case 27:
; 	 	  encoder_state1 = 12;
	ldi R24,12
	sts _encoder_state1,R24
	.dbline 1168
; 		  break;
	xjmp L250
L280:
	.dbline 1172
; 
; 
; 	 case 28:
; 	 	  encoder_state1 = 28;
	ldi R24,28
	sts _encoder_state1,R24
	.dbline 1173
; 		  break;
	xjmp L250
L281:
	.dbline 1175
; 	 case 29:
; 	 	  encoder_state1 = 4;
	ldi R24,4
	sts _encoder_state1,R24
	.dbline 1176
; 		  break;
	xjmp L250
L282:
	.dbline 1178
; 	 case 30:
; 	 	  encoder_state1 = 24;
	ldi R24,24
	sts _encoder_state1,R24
	.dbline 1179
; 		  break;
	xjmp L250
L249:
	.dbline 1181
	ldi R24,28
	sts _encoder_state1,R24
	.dbline 1182
L250:
	.dbline -2
L248:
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
	.dbline 1186
; 	 default:
; 	 	  encoder_state1 = 28;
; 	}
; }
; /**************************************************************/
; signed char TEST_ENCODER1(signed char encoder_status)
; {
	.dbline 1187
; 	 if (encoder_status == 1){		// portb,0
	cpi R16,1
	brne L285
	.dbline 1187
	.dbline 1188
; 	 	PORTB |= 0x01;	   // encoder1 switch is pressed
	sbi 0x18,0
	.dbline 1191
; 	 	//sprintf(line2,"Encoder 1 CKWSE ");
; 		//OPTREX_lcd_display(line1,line2);
; 		}
	xjmp L286
L285:
	.dbline 1192
; 	else if (encoder_status == 2){
	cpi R16,2
	brne L287
	.dbline 1192
	.dbline 1193
; 		PORTB &= ~0x01;	   // encoder1 switch is not pressed
	cbi 0x18,0
	.dbline 1196
; 		//sprintf(line2,"Encoder 1 CCKWSE");
; 		//OPTREX_lcd_display(line1,line2);
; 		}
L287:
L286:
	.dbline 1197
; 	encoder_status = 0;
	clr R16
	.dbline 1198
; 	return encoder_status;
	.dbline -2
L284:
	.dbline 0 ; func end
	ret
	.dbsym r encoder_status 16 C
	.dbend
	.dbfunc e READ_ENCODER2 _READ_ENCODER2 fc
;              i -> R16
	.even
_READ_ENCODER2::
	.dbline -1
	.dbline 1206
; }
; /***** THIS IS THE END OF THE SHAFT ENCODER 1 SUBROUTINES ******/
; 
; /***************************************************************/
; /*	This is the section for the SHAFT Encoder 2	       */
; /***************************************************************/
; unsigned char READ_ENCODER2(void)
; {
	.dbline 1211
; 	 unsigned char i;
; 	 
; 	  /* Read Porte pins */
; 
; 	 i = PINE;
	in R16,0x1
	.dbline 1213
; 	 
; 	 return i;
	.dbline -2
L289:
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
	.dbline 1217
; }	 	 
; /**************************************************************/
; void TRANSLATE_ENCODER2(unsigned char encoder2)
; {
	.dbline 1218
; 	 if ((encoder2 & 0x10) == 0){
	sbrc R20,4
	rjmp L291
	.dbline 1218
	.dbline 1219
; 	  	if (release2 == 0 && switch2 == 0){
	lds R2,_release2
	tst R2
	breq X52
	xjmp L292
X52:
	lds R2,_switch2
	lds R3,_switch2+1
	tst R2
	breq X53
	xjmp L292
X53:
	tst R3
	breq X54
	xjmp L292
X54:
X51:
	.dbline 1219
	.dbline 1220
; 		   switch2 = 1;	   // encoder2 switch is pressed
	ldi R24,1
	ldi R25,0
	sts _switch2+1,R25
	sts _switch2,R24
	.dbline 1232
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
	breq X55
	xjmp L295
X55:
	.dbline 1232
	.dbline 1233
; 		   	 *temp = *(line2 + Volume_Offset - 1);
	lds R30,_line2
	lds R31,_line2+1
	ldd R2,z+11
	lds R30,_temp
	lds R31,_temp+1
	std z+0,R2
	.dbline 1234
; 		   	 *(temp + 1) = *(line2 + Volume_Offset);
	lds R30,_line2
	lds R31,_line2+1
	ldd R2,z+12
	lds R30,_temp
	lds R31,_temp+1
	std z+1,R2
	.dbline 1235
; 		   	 *(temp + 2) = *(line2 + Volume_Offset + 1);
	lds R30,_line2
	lds R31,_line2+1
	ldd R2,z+13
	lds R30,_temp
	lds R31,_temp+1
	std z+2,R2
	.dbline 1236
; 		   	 *(temp + 3) = *(line2 + Volume_Offset + 2);
	lds R30,_line2
	lds R31,_line2+1
	ldd R2,z+14
	lds R30,_temp
	lds R31,_temp+1
	std z+3,R2
	.dbline 1238
; 		
; 		   	 *(line2 + Volume_Offset - 1) = 0x4D;
	ldi R24,77
	lds R30,_line2
	lds R31,_line2+1
	std z+11,R24
	.dbline 1239
; 		   	 *(line2 + Volume_Offset) = 0x75;
	ldi R24,117
	lds R30,_line2
	lds R31,_line2+1
	std z+12,R24
	.dbline 1240
; 		   	 *(line2 + Volume_Offset + 1) = 0x74;
	ldi R24,116
	lds R30,_line2
	lds R31,_line2+1
	std z+13,R24
	.dbline 1241
; 		   	 *(line2 + Volume_Offset + 2) = 0x65;
	ldi R24,101
	lds R30,_line2
	lds R31,_line2+1
	std z+14,R24
	.dbline 1242
; 		   	 mute = 1;
	ldi R24,1
	sts _mute,R24
	.dbline 1243
; 			 OPTREX_lcd_display(line3,line2);
	lds R18,_line2
	lds R19,_line2+1
	lds R16,_line3
	lds R17,_line3+1
	xcall _OPTREX_lcd_display
	.dbline 1244
; 			 screen = 0;
	clr R2
	sts _screen,R2
	.dbline 1245
; 			 }
	xjmp L292
L295:
	.dbline 1246
; 			else{
	.dbline 1247
; 		   	 *(line2 + Volume_Offset - 1) = *temp;
	lds R30,_temp
	lds R31,_temp+1
	ldd R2,z+0
	lds R30,_line2
	lds R31,_line2+1
	std z+11,R2
	.dbline 1248
; 		   	 *(line2 + Volume_Offset) = *(temp + 1);
	lds R30,_temp
	lds R31,_temp+1
	ldd R2,z+1
	lds R30,_line2
	lds R31,_line2+1
	std z+12,R2
	.dbline 1249
; 		   	 *(line2 + Volume_Offset + 1) = *(temp + 2);
	lds R30,_temp
	lds R31,_temp+1
	ldd R2,z+2
	lds R30,_line2
	lds R31,_line2+1
	std z+13,R2
	.dbline 1250
; 		   	 *(line2 + Volume_Offset + 2) = *(temp + 3);
	lds R30,_temp
	lds R31,_temp+1
	ldd R2,z+3
	lds R30,_line2
	lds R31,_line2+1
	std z+14,R2
	.dbline 1251
; 		   	 OPTREX_lcd_display(line3,line2);
	lds R18,_line2
	lds R19,_line2+1
	lds R16,_line3
	lds R17,_line3+1
	xcall _OPTREX_lcd_display
	.dbline 1252
; 			 mute = 0;
	clr R2
	sts _mute,R2
	.dbline 1253
; 			 screen = 0;
	sts _screen,R2
	.dbline 1254
; 			 }
	.dbline 1255
; 		}
	.dbline 1256
; 	}
	xjmp L292
L291:
	.dbline 1257
; 	else{
	.dbline 1259
; 		//switch2 = 0;	   // encoder2 switch is not pressed
; 		if (switch2 == 1)
	lds R24,_switch2
	lds R25,_switch2+1
	cpi R24,1
	ldi R30,0
	cpc R25,R30
	brne L297
	.dbline 1260
; 		   release2 = 1;
	ldi R24,1
	sts _release2,R24
L297:
	.dbline 1261
L292:
	.dbline -2
L290:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbsym r encoder2 20 c
	.dbend
	.dbfunc e DEBOUNCE_ENCODER2 _DEBOUNCE_ENCODER2 fV
	.even
_DEBOUNCE_ENCODER2::
	.dbline -1
	.dbline 1265
; 	}
; }	
; /**************************************************************/
; void DEBOUNCE_ENCODER2(void)
; {
	.dbline 1266
;  if (release2 == 1){
	lds R24,_release2
	cpi R24,1
	brne L300
	.dbline 1266
	.dbline 1267
;  	if (switch2_counter < SWITCH2_DEBOUNCE)
	lds R24,_switch2_counter
	cpi R24,255
	brsh L302
	.dbline 1268
; 	   ++switch2_counter;
	subi R24,255    ; addi 1
	sts _switch2_counter,R24
	xjmp L303
L302:
	.dbline 1269
; 	else{
	.dbline 1270
; 		switch2_counter = 0;
	clr R2
	sts _switch2_counter,R2
	.dbline 1271
; 		release2 = 0;
	sts _release2,R2
	.dbline 1272
; 		switch2 = 0;
	clr R3
	sts _switch2+1,R3
	sts _switch2,R2
	.dbline 1273
; 		}
L303:
	.dbline 1274
L300:
	.dbline -2
L299:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e TRANSLATE_SHAFT_ENCODER2 _TRANSLATE_SHAFT_ENCODER2 fV
;       encoder2 -> R16
	.even
_TRANSLATE_SHAFT_ENCODER2::
	xcall push_gset1
	.dbline -1
	.dbline 1278
; 	}
; }
; /**************************************************************/
; void TRANSLATE_SHAFT_ENCODER2(unsigned char encoder2)
; {
	.dbline 1279
; 	 switch (encoder2 & 0x0C){
	mov R20,R16
	clr R21
	andi R20,12
	andi R21,0
	cpi R20,4
	ldi R30,0
	cpc R21,R30
	breq L309
	ldi R24,4
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brlt L312
L311:
	cpi R20,0
	cpc R20,R21
	breq L308
X56:
	xjmp L305
L312:
	cpi R20,8
	ldi R30,0
	cpc R21,R30
	breq L310
	xjmp L305
X57:
	.dbline 1279
L308:
	.dbline 1281
; 	 case 0:
; 	 	shaft_encoder2 = 0;	   // encoder1 switch is pressed
	clr R2
	sts _shaft_encoder2,R2
	.dbline 1282
; 		break;
	xjmp L306
L309:
	.dbline 1284
; 	 case 4:
; 	 	shaft_encoder2 = 1;
	ldi R24,1
	sts _shaft_encoder2,R24
	.dbline 1285
; 		break;
	xjmp L306
L310:
	.dbline 1287
; 	 case 8:
; 	 	shaft_encoder2 = 2;
	ldi R24,2
	sts _shaft_encoder2,R24
	.dbline 1288
; 		break;
	xjmp L306
L305:
	.dbline 1290
	ldi R24,3
	sts _shaft_encoder2,R24
	.dbline 1291
L306:
	.dbline -2
L304:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbsym r encoder2 16 c
	.dbend
	.dbfunc e PROCESS_SHAFT_ENCODER2_FINE _PROCESS_SHAFT_ENCODER2_FINE fV
	.area func_lit(rom, con, rel)
L370:
	.word `L321
	.word `L324
	.word `L325
	.word `L328
	.word `L329
	.word `L330
	.word `L333
	.word `L334
	.word `L335
	.word `L336
	.word `L337
	.word `L340
	.word `L341
	.word `L342
	.word `L343
	.word `L344
	.word `L347
	.word `L348
	.word `L351
	.word `L352
	.word `L353
	.word `L354
	.word `L357
	.word `L358
	.word `L359
	.word `L360
	.word `L361
	.word `L364
	.word `L365
	.word `L366
	.word `L367
	.area text(rom, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\working\ams4e.c
;          shaft -> R20
	.even
_PROCESS_SHAFT_ENCODER2_FINE::
	xcall push_gset1
	mov R20,R16
	.dbline -1
	.dbline 1306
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
	.dbline 1307
; 	if ((counter >= ENCODER_COUNTER) && (LARGE_change == 1)){
	lds R24,_counter
	cpi R24,20
	brlo L314
	lds R24,_LARGE_change
	cpi R24,1
	brne L314
	.dbline 1307
	.dbline 1309
; 	// i is the state machine status
; 	 FINE_change = DOWN;		  	//fine volume change is enabled
	ldi R24,2
	sts _FINE_change,R24
	.dbline 1310
; 	 LARGE_change = 0;		  		//large volume change is disabled
	clr R2
	sts _LARGE_change,R2
	.dbline 1311
; 	 encoder_state2_fine = encoder_state2_large; //transfer over the encoder state 
	lds R2,_encoder_state2_large
	sts _encoder_state2_fine,R2
	.dbline 1312
; 	 }
	xjmp L315
L314:
	.dbline 1314
; 	 
; 	else if ((counter >= ENCODER_COUNTER) && (FINE_change != 0)){
	lds R24,_counter
	cpi R24,20
	brsh X59
	xjmp L316
X59:
	lds R2,_FINE_change
	tst R2
	brne X60
	xjmp L316
X60:
	.dbline 1314
	.dbline 1315
	mov R2,R20
	clr R3
	lds R20,_encoder_state2_fine
	clr R21
	add R20,R2
	adc R21,R3
	cpi R20,0
	ldi R30,0
	cpc R21,R30
	brge X61
	xjmp L318
X61:
	ldi R24,30
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brge X62
	xjmp L318
X62:
	ldi R16,2
	ldi R17,0
	movw R18,R20
	xcall empy16s
	movw R30,R16
	ldi R24,<L370
	ldi R25,>L370
	add R30,R24
	adc R31,R25
	lpm R0,Z+
	lpm R1,Z
	movw R30,R0
	ijmp
X58:
	.dbline 1315
; 	 switch (encoder_state2_fine+shaft){
L321:
	.dbline 1317
; 	 case 0:
; 	 	  encoder_state2_fine = 0;
	clr R2
	sts _encoder_state2_fine,R2
	.dbline 1318
; 		  if (counter < ENCODER_MAX)		//if counter is hits ceiling do nothing
	lds R24,_counter
	cpi R24,254
	brlo X63
	xjmp L319
X63:
	.dbline 1319
; 		   	 ++counter;						//increment counter
	subi R24,255    ; addi 1
	sts _counter,R24
	.dbline 1320
; 		  break;
	xjmp L319
L324:
	.dbline 1322
; 	 case 1:
; 	 	  encoder_state2_fine = 20;
	ldi R24,20
	sts _encoder_state2_fine,R24
	.dbline 1323
; 		  break;
	xjmp L319
L325:
	.dbline 1325
; 	 case 2:
; 	 	  encoder_state2_fine = 8;
	ldi R24,8
	sts _encoder_state2_fine,R24
	.dbline 1326
; 		  encoder_action2 = 1;
	ldi R24,1
	sts _encoder_action2,R24
	.dbline 1328
; 		  //counter = 0;
; 		  FINE_change = UP;
	sts _FINE_change,R24
	.dbline 1329
; 		  ++FINE_counter;
	lds R24,_FINE_counter
	subi R24,255    ; addi 1
	sts _FINE_counter,R24
	.dbline 1330
; 		  if (FINE_counter > FINE_THRESHOLD)
	ldi R24,10
	lds R2,_FINE_counter
	cp R24,R2
	brlo X64
	xjmp L319
X64:
	.dbline 1331
; 		  	 counter = 0; 
	clr R2
	sts _counter,R2
	.dbline 1332
; 		  break;
	xjmp L319
L328:
	.dbline 1334
; 	 case 3:
; 	 	  encoder_state2_fine = 0;
	clr R2
	sts _encoder_state2_fine,R2
	.dbline 1335
; 		  break;
	xjmp L319
L329:
	.dbline 1339
; 
; 
; 	 case 4:
; 	 	  encoder_state2_fine = 0;
	clr R2
	sts _encoder_state2_fine,R2
	.dbline 1341
; 		  //encoder_action2 = 1;
; 		  break;
	xjmp L319
L330:
	.dbline 1343
; 	 case 5:
; 	 	  encoder_state2_fine = 4;
	ldi R24,4
	sts _encoder_state2_fine,R24
	.dbline 1344
; 		  if (counter < ENCODER_MAX)		//if counter is hits ceiling do nothing
	lds R24,_counter
	cpi R24,254
	brlo X65
	xjmp L319
X65:
	.dbline 1345
; 		   	 ++counter;						//increment counter
	subi R24,255    ; addi 1
	sts _counter,R24
	.dbline 1346
; 		  break;
	xjmp L319
L333:
	.dbline 1348
; 	 case 6:
; 	 	  encoder_state2_fine = 4;
	ldi R24,4
	sts _encoder_state2_fine,R24
	.dbline 1349
; 		  break;
	xjmp L319
L334:
	.dbline 1351
; 	 case 7:
; 	 	  encoder_state2_fine = 28;
	ldi R24,28
	sts _encoder_state2_fine,R24
	.dbline 1352
; 		  break;
	xjmp L319
L335:
	.dbline 1356
; 
; 
; 	 case 8:
; 	 	  encoder_state2_fine = 16;
	ldi R24,16
	sts _encoder_state2_fine,R24
	.dbline 1357
; 		  break;
	xjmp L319
L336:
	.dbline 1359
; 	 case 9:
; 	 	  encoder_state2_fine = 8;
	ldi R24,8
	sts _encoder_state2_fine,R24
	.dbline 1360
; 		  break;
	xjmp L319
L337:
	.dbline 1362
; 	 case 10:
; 	 	  encoder_state2_fine = 8;
	ldi R24,8
	sts _encoder_state2_fine,R24
	.dbline 1363
; 		  if (counter < ENCODER_MAX)		//if counter is hits ceiling do nothing
	lds R24,_counter
	cpi R24,254
	brlo X66
	xjmp L319
X66:
	.dbline 1364
; 		   	 ++counter;						//increment counter
	subi R24,255    ; addi 1
	sts _counter,R24
	.dbline 1365
; 		  break;
	xjmp L319
L340:
	.dbline 1367
; 	 case 11:
; 	 	  encoder_state2_fine = 12;
	ldi R24,12
	sts _encoder_state2_fine,R24
	.dbline 1369
; 		  //encoder_action2 = 1;
; 		  break;
	xjmp L319
L341:
	.dbline 1373
; 
; 
; 	 case 12:
; 	 	  encoder_state2_fine = 12;
	ldi R24,12
	sts _encoder_state2_fine,R24
	.dbline 1374
; 		  break;
	xjmp L319
L342:
	.dbline 1376
; 	 case 13:
; 	 	  encoder_state2_fine = 4;
	ldi R24,4
	sts _encoder_state2_fine,R24
	.dbline 1378
; 		  //encoder_action2 = 1;
; 		  break;
	xjmp L319
L343:
	.dbline 1380
; 	 case 14:
; 	 	  encoder_state2_fine = 24;
	ldi R24,24
	sts _encoder_state2_fine,R24
	.dbline 1381
; 		  break;
	xjmp L319
L344:
	.dbline 1383
; 	 case 15:
; 	 	  encoder_state2_fine = 12;
	ldi R24,12
	sts _encoder_state2_fine,R24
	.dbline 1384
; 		  if (counter < ENCODER_MAX)		//if counter is hits ceiling do nothing
	lds R24,_counter
	cpi R24,254
	brlo X67
	xjmp L319
X67:
	.dbline 1385
; 		   	 ++counter;						//increment counter
	subi R24,255    ; addi 1
	sts _counter,R24
	.dbline 1386
; 		  break;
	xjmp L319
L347:
	.dbline 1390
; 
; 
; 	 case 16:
; 	 	  encoder_state2_fine = 16;
	ldi R24,16
	sts _encoder_state2_fine,R24
	.dbline 1391
; 		  break;
	xjmp L319
L348:
	.dbline 1393
; 	 case 17:
; 	 	  encoder_state2_fine = 20;
	ldi R24,20
	sts _encoder_state2_fine,R24
	.dbline 1394
; 		  encoder_action2 = 2;
	ldi R24,2
	sts _encoder_action2,R24
	.dbline 1396
; 		  //counter = 0;
; 		  FINE_change = DOWN;
	sts _FINE_change,R24
	.dbline 1397
; 		  ++FINE_counter;
	lds R24,_FINE_counter
	subi R24,255    ; addi 1
	sts _FINE_counter,R24
	.dbline 1398
; 		  if (FINE_counter > FINE_THRESHOLD)
	ldi R24,10
	lds R2,_FINE_counter
	cp R24,R2
	brlo X68
	xjmp L319
X68:
	.dbline 1399
; 		  	 counter = 0; 
	clr R2
	sts _counter,R2
	.dbline 1400
; 		  break;
	xjmp L319
L351:
	.dbline 1402
; 	 case 18:
; 	 	  encoder_state2_fine = 8;
	ldi R24,8
	sts _encoder_state2_fine,R24
	.dbline 1403
; 		  break;
	xjmp L319
L352:
	.dbline 1405
; 	 case 19:
; 	 	  encoder_state2_fine = 16;
	ldi R24,16
	sts _encoder_state2_fine,R24
	.dbline 1406
; 		  break;
	xjmp L319
L353:
	.dbline 1410
; 
; 
; 	 case 20:
; 	 	  encoder_state2_fine = 0;
	clr R2
	sts _encoder_state2_fine,R2
	.dbline 1411
; 		  break;
	xjmp L319
L354:
	.dbline 1413
; 	 case 21:
; 	 	  encoder_state2_fine = 20;
	ldi R24,20
	sts _encoder_state2_fine,R24
	.dbline 1414
; 		  if (counter < ENCODER_MAX)		//if counter is hits ceiling do nothing
	lds R24,_counter
	cpi R24,254
	brlo X69
	xjmp L319
X69:
	.dbline 1415
; 		   	 ++counter;						//increment counter
	subi R24,255    ; addi 1
	sts _counter,R24
	.dbline 1416
; 		  break;
	xjmp L319
L357:
	.dbline 1418
; 	 case 22:
; 	 	  encoder_state2_fine = 20;
	ldi R24,20
	sts _encoder_state2_fine,R24
	.dbline 1419
; 		  break;
	xjmp L319
L358:
	.dbline 1421
; 	 case 23:
; 	 	  encoder_state2_fine = 28;
	ldi R24,28
	sts _encoder_state2_fine,R24
	.dbline 1423
; 		  //encoder_action2 = 2;
; 		  break;
	xjmp L319
L359:
	.dbline 1427
; 
; 
; 	 case 24:
; 	 	  encoder_state2_fine = 16;
	ldi R24,16
	sts _encoder_state2_fine,R24
	.dbline 1429
; 		  //encoder_action2 = 2;
; 		  break;
	xjmp L319
L360:
	.dbline 1431
; 	 case 25:
; 	 	  encoder_state2_fine = 24;
	ldi R24,24
	sts _encoder_state2_fine,R24
	.dbline 1432
; 		  break;
	xjmp L319
L361:
	.dbline 1434
; 	 case 26:
; 	 	  encoder_state2_fine = 24;
	ldi R24,24
	sts _encoder_state2_fine,R24
	.dbline 1435
; 		  if (counter < ENCODER_MAX)		//if counter is hits ceiling do nothing
	lds R24,_counter
	cpi R24,254
	brsh L319
	.dbline 1436
; 		   	 ++counter;						//increment counter
	subi R24,255    ; addi 1
	sts _counter,R24
	.dbline 1437
; 		  break;
	xjmp L319
L364:
	.dbline 1439
; 	 case 27:
; 	 	  encoder_state2_fine = 12;
	ldi R24,12
	sts _encoder_state2_fine,R24
	.dbline 1440
; 		  break;
	xjmp L319
L365:
	.dbline 1444
; 
; 
; 	 case 28:
; 	 	  encoder_state2_fine = 28;
	ldi R24,28
	sts _encoder_state2_fine,R24
	.dbline 1445
; 		  break;
	xjmp L319
L366:
	.dbline 1447
; 	 case 29:
; 	 	  encoder_state2_fine = 4;
	ldi R24,4
	sts _encoder_state2_fine,R24
	.dbline 1448
; 		  break;
	xjmp L319
L367:
	.dbline 1450
; 	 case 30:
; 	 	  encoder_state2_fine = 24;
	ldi R24,24
	sts _encoder_state2_fine,R24
	.dbline 1452
; 		  //encoder_action2 = 2;
; 		  break;
	xjmp L319
L318:
	.dbline 1454
; 	 default:
; 	 	  encoder_state2_fine = 28;
	ldi R24,28
	sts _encoder_state2_fine,R24
	.dbline 1455
; 		  if (counter < ENCODER_MAX)		//if counter is hits ceiling do nothing
	lds R24,_counter
	cpi R24,254
	brsh L368
	.dbline 1456
; 		   	 ++counter;						//increment counter
	subi R24,255    ; addi 1
	sts _counter,R24
L368:
	.dbline 1457
; 		  }
L319:
	.dbline 1458
; 	}
L316:
L315:
	.dbline -2
L313:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbsym r shaft 20 c
	.dbend
	.dbfunc e PROCESS_SHAFT_ENCODER2_LARGE _PROCESS_SHAFT_ENCODER2_LARGE fV
	.area func_lit(rom, con, rel)
L444:
	.word `L381
	.word `L384
	.word `L385
	.word `L386
	.word `L389
	.word `L390
	.word `L393
	.word `L396
	.word `L397
	.word `L398
	.word `L401
	.word `L404
	.word `L405
	.word `L408
	.word `L409
	.word `L410
	.word `L413
	.word `L416
	.word `L417
	.word `L418
	.word `L421
	.word `L422
	.word `L425
	.word `L428
	.word `L429
	.word `L430
	.word `L433
	.word `L436
	.word `L437
	.word `L440
	.word `L441
	.area text(rom, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\working\ams4e.c
;          shaft -> R20
	.even
_PROCESS_SHAFT_ENCODER2_LARGE::
	xcall push_gset1
	mov R20,R16
	.dbline -1
	.dbline 1468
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
	.dbline 1469
; 	 if ((counter < ENCODER_COUNTER) && (FINE_change != 0) && (FINE_counter > FINE_THRESHOLD)){
	lds R24,_counter
	cpi R24,20
	brsh L372
	lds R2,_FINE_change
	tst R2
	breq L372
	ldi R24,10
	lds R2,_FINE_counter
	cp R24,R2
	brsh L372
	.dbline 1469
	.dbline 1471
; 	// i is the state machine status
; 	   LARGE_change = 1;		  //large volume change is enbled
	ldi R24,1
	sts _LARGE_change,R24
	.dbline 1472
; 	   if (FINE_change == DOWN){
	lds R24,_FINE_change
	cpi R24,2
	brne L374
	.dbline 1472
	.dbline 1473
; 	      encoder_state2_large = 0; //0
	clr R2
	sts _encoder_state2_large,R2
	.dbline 1474
; 		  FINE_change = 0;		  //fine volume change is disabled
	sts _FINE_change,R2
	.dbline 1475
; 		  FINE_counter = 0;
	sts _FINE_counter,R2
	.dbline 1476
; 	 	  shaft = 0;
	clr R20
	.dbline 1477
; 		  }
	xjmp L375
L374:
	.dbline 1478
; 	   else{
	.dbline 1479
; 	   	  encoder_state2_large = 16; //16
	ldi R24,16
	sts _encoder_state2_large,R24
	.dbline 1480
; 		  FINE_change = 0;	   	  //fine volume change is disabled
	clr R2
	sts _FINE_change,R2
	.dbline 1481
; 		  FINE_counter = 0;
	sts _FINE_counter,R2
	.dbline 1482
; 		  shaft = 0;
	clr R20
	.dbline 1483
; 		  }
L375:
	.dbline 1484
; 	}
L372:
	.dbline 1485
; 	if ((counter < ENCODER_COUNTER) && (LARGE_change == 1)){
	lds R24,_counter
	cpi R24,20
	brlo X71
	xjmp L376
X71:
	lds R24,_LARGE_change
	cpi R24,1
	breq X72
	xjmp L376
X72:
	.dbline 1485
	.dbline 1489
	mov R2,R20
	clr R3
	lds R20,_encoder_state2_large
	clr R21
	add R20,R2
	adc R21,R3
	cpi R20,0
	ldi R30,0
	cpc R21,R30
	brge X73
	xjmp L378
X73:
	ldi R24,30
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brge X74
	xjmp L378
X74:
	ldi R16,2
	ldi R17,0
	movw R18,R20
	xcall empy16s
	movw R30,R16
	ldi R24,<L444
	ldi R25,>L444
	add R30,R24
	adc R31,R25
	lpm R0,Z+
	lpm R1,Z
	movw R30,R0
	ijmp
X70:
	.dbline 1489
; 		   
; 	// i is the state machine status
; 	 
; 	 switch (encoder_state2_large+shaft){
L381:
	.dbline 1491
; 	 case 0:
; 	 	  encoder_state2_large = 0;
	clr R2
	sts _encoder_state2_large,R2
	.dbline 1492
; 		  if (counter < ENCODER_MAX)		//if counter is hits ceiling do nothing
	lds R24,_counter
	cpi R24,254
	brlo X75
	xjmp L379
X75:
	.dbline 1493
; 		   	 ++counter;						//increment counter
	subi R24,255    ; addi 1
	sts _counter,R24
	.dbline 1494
; 		  break;
	xjmp L379
L384:
	.dbline 1496
; 	 case 1:
; 	 	  encoder_state2_large = 20;
	ldi R24,20
	sts _encoder_state2_large,R24
	.dbline 1497
; 		  break;
	xjmp L379
L385:
	.dbline 1499
; 	 case 2:
; 	 	  encoder_state2_large = 8;
	ldi R24,8
	sts _encoder_state2_large,R24
	.dbline 1500
; 		  encoder_action2 = 1;
	ldi R24,1
	sts _encoder_action2,R24
	.dbline 1501
; 		  counter = 0;	  	  				//user has used encoder reset counter for large change
	clr R2
	sts _counter,R2
	.dbline 1502
; 		  break;
	xjmp L379
L386:
	.dbline 1504
; 	 case 3:
; 	 	  encoder_state2_large = 0;
	clr R2
	sts _encoder_state2_large,R2
	.dbline 1505
; 		  if (counter < ENCODER_MAX)		//if counter is hits ceiling do nothing
	lds R24,_counter
	cpi R24,254
	brlo X76
	xjmp L379
X76:
	.dbline 1506
; 		   	 ++counter;						//increment counter
	subi R24,255    ; addi 1
	sts _counter,R24
	.dbline 1507
; 		  break;
	xjmp L379
L389:
	.dbline 1511
; 
; 
; 	 case 4:
; 	 	  encoder_state2_large = 0;
	clr R2
	sts _encoder_state2_large,R2
	.dbline 1512
; 		  encoder_action2 = 1;
	ldi R24,1
	sts _encoder_action2,R24
	.dbline 1513
; 		  counter = 0;	  	  				//user has used encoder reset counter for large change
	sts _counter,R2
	.dbline 1514
; 		  break;
	xjmp L379
L390:
	.dbline 1516
; 	 case 5:
; 	 	  encoder_state2_large = 4;
	ldi R24,4
	sts _encoder_state2_large,R24
	.dbline 1517
; 		  if (counter < ENCODER_MAX)		//if counter is hits ceiling do nothing
	lds R24,_counter
	cpi R24,254
	brlo X77
	xjmp L379
X77:
	.dbline 1518
; 		   	 ++counter;						//increment counter
	subi R24,255    ; addi 1
	sts _counter,R24
	.dbline 1519
; 		  break;
	xjmp L379
L393:
	.dbline 1521
; 	 case 6:
; 	 	  encoder_state2_large = 4;
	ldi R24,4
	sts _encoder_state2_large,R24
	.dbline 1522
; 		  if (counter < ENCODER_MAX)		//if counter is hits ceiling do nothing
	lds R24,_counter
	cpi R24,254
	brlo X78
	xjmp L379
X78:
	.dbline 1523
; 		   	 ++counter;						//increment counter
	subi R24,255    ; addi 1
	sts _counter,R24
	.dbline 1524
; 		  break;
	xjmp L379
L396:
	.dbline 1526
; 	 case 7:
; 	 	  encoder_state2_large = 28;
	ldi R24,28
	sts _encoder_state2_large,R24
	.dbline 1527
; 		  break;
	xjmp L379
L397:
	.dbline 1531
; 
; 
; 	 case 8:
; 	 	  encoder_state2_large = 16;
	ldi R24,16
	sts _encoder_state2_large,R24
	.dbline 1532
; 		  break;
	xjmp L379
L398:
	.dbline 1534
; 	 case 9:
; 	 	  encoder_state2_large = 8;
	ldi R24,8
	sts _encoder_state2_large,R24
	.dbline 1535
; 		  if (counter < ENCODER_MAX)		//if counter is hits ceiling do nothing
	lds R24,_counter
	cpi R24,254
	brlo X79
	xjmp L379
X79:
	.dbline 1536
; 		   	 ++counter;						//increment counter
	subi R24,255    ; addi 1
	sts _counter,R24
	.dbline 1537
; 		  break;
	xjmp L379
L401:
	.dbline 1539
; 	 case 10:
; 	 	  encoder_state2_large = 8;
	ldi R24,8
	sts _encoder_state2_large,R24
	.dbline 1540
; 		  if (counter < ENCODER_MAX)		//if counter is hits ceiling do nothing
	lds R24,_counter
	cpi R24,254
	brlo X80
	xjmp L379
X80:
	.dbline 1541
; 		   	 ++counter;						//increment counter
	subi R24,255    ; addi 1
	sts _counter,R24
	.dbline 1542
; 		  break;
	xjmp L379
L404:
	.dbline 1544
; 	 case 11:
; 	 	  encoder_state2_large = 12;
	ldi R24,12
	sts _encoder_state2_large,R24
	.dbline 1545
; 		  encoder_action2 = 1;
	ldi R24,1
	sts _encoder_action2,R24
	.dbline 1546
; 		  counter = 0;	  	  				//user has used encoder reset counter for large change
	clr R2
	sts _counter,R2
	.dbline 1547
; 		  break;
	xjmp L379
L405:
	.dbline 1551
; 
; 
; 	 case 12:
; 	 	  encoder_state2_large = 12;
	ldi R24,12
	sts _encoder_state2_large,R24
	.dbline 1552
; 		  if (counter < ENCODER_MAX)		//if counter is hits ceiling do nothing
	lds R24,_counter
	cpi R24,254
	brlo X81
	xjmp L379
X81:
	.dbline 1553
; 		   	 ++counter;						//increment counter
	subi R24,255    ; addi 1
	sts _counter,R24
	.dbline 1554
; 		  break;
	xjmp L379
L408:
	.dbline 1556
; 	 case 13:
; 	 	  encoder_state2_large = 4;
	ldi R24,4
	sts _encoder_state2_large,R24
	.dbline 1557
; 		  encoder_action2 = 1;
	ldi R24,1
	sts _encoder_action2,R24
	.dbline 1558
; 		  counter = 0;	  	  				//user has used encoder reset counter for large change
	clr R2
	sts _counter,R2
	.dbline 1559
; 		  break;
	xjmp L379
L409:
	.dbline 1561
; 	 case 14:
; 	 	  encoder_state2_large = 24;
	ldi R24,24
	sts _encoder_state2_large,R24
	.dbline 1562
; 		  break;
	xjmp L379
L410:
	.dbline 1564
; 	 case 15:
; 	 	  encoder_state2_large = 12;
	ldi R24,12
	sts _encoder_state2_large,R24
	.dbline 1565
; 		  if (counter < ENCODER_MAX)		//if counter is hits ceiling do nothing
	lds R24,_counter
	cpi R24,254
	brlo X82
	xjmp L379
X82:
	.dbline 1566
; 		   	 ++counter;						//increment counter
	subi R24,255    ; addi 1
	sts _counter,R24
	.dbline 1567
; 		  break;
	xjmp L379
L413:
	.dbline 1571
; 
; 
; 	 case 16:
; 	 	  encoder_state2_large = 16;
	ldi R24,16
	sts _encoder_state2_large,R24
	.dbline 1572
; 		  if (counter < ENCODER_MAX)		//if counter is hits ceiling do nothing
	lds R24,_counter
	cpi R24,254
	brlo X83
	xjmp L379
X83:
	.dbline 1573
; 		   	 ++counter;						//increment counter
	subi R24,255    ; addi 1
	sts _counter,R24
	.dbline 1574
; 		  break;
	xjmp L379
L416:
	.dbline 1576
; 	 case 17:
; 	 	  encoder_state2_large = 20;
	ldi R24,20
	sts _encoder_state2_large,R24
	.dbline 1577
; 		  encoder_action2 = 2;
	ldi R24,2
	sts _encoder_action2,R24
	.dbline 1578
; 		  counter = 0;	  	  				//user has used encoder reset counter for large change
	clr R2
	sts _counter,R2
	.dbline 1579
; 		  break;
	xjmp L379
L417:
	.dbline 1581
; 	 case 18:
; 	 	  encoder_state2_large = 8;
	ldi R24,8
	sts _encoder_state2_large,R24
	.dbline 1582
; 		  break;
	xjmp L379
L418:
	.dbline 1584
; 	 case 19:
; 	 	  encoder_state2_large = 16;
	ldi R24,16
	sts _encoder_state2_large,R24
	.dbline 1585
; 		  if (counter < ENCODER_MAX)		//if counter is hits ceiling do nothing
	lds R24,_counter
	cpi R24,254
	brlo X84
	xjmp L379
X84:
	.dbline 1586
; 		   	 ++counter;						//increment counter
	subi R24,255    ; addi 1
	sts _counter,R24
	.dbline 1587
; 		  break;
	xjmp L379
L421:
	.dbline 1591
; 
; 
; 	 case 20:
; 	 	  encoder_state2_large = 0;
	clr R2
	sts _encoder_state2_large,R2
	.dbline 1592
; 		  break;
	xjmp L379
L422:
	.dbline 1594
; 	 case 21:
; 	 	  encoder_state2_large = 20;
	ldi R24,20
	sts _encoder_state2_large,R24
	.dbline 1595
; 		  if (counter < ENCODER_MAX)		//if counter is hits ceiling do nothing
	lds R24,_counter
	cpi R24,254
	brlo X85
	xjmp L379
X85:
	.dbline 1596
; 		   	 ++counter;						//increment counter
	subi R24,255    ; addi 1
	sts _counter,R24
	.dbline 1597
; 		  break;
	xjmp L379
L425:
	.dbline 1599
; 	 case 22:
; 	 	  encoder_state2_large = 20;
	ldi R24,20
	sts _encoder_state2_large,R24
	.dbline 1600
; 		  if (counter < ENCODER_MAX)		//if counter is hits ceiling do nothing
	lds R24,_counter
	cpi R24,254
	brlo X86
	xjmp L379
X86:
	.dbline 1601
; 		   	 ++counter;						//increment counter
	subi R24,255    ; addi 1
	sts _counter,R24
	.dbline 1602
; 		  break;
	xjmp L379
L428:
	.dbline 1604
; 	 case 23:
; 	 	  encoder_state2_large = 28;
	ldi R24,28
	sts _encoder_state2_large,R24
	.dbline 1605
; 		  encoder_action2 = 2;
	ldi R24,2
	sts _encoder_action2,R24
	.dbline 1606
; 		  counter = 0;	  	  				//user has used encoder reset counter for large change
	clr R2
	sts _counter,R2
	.dbline 1607
; 		  break;
	xjmp L379
L429:
	.dbline 1611
; 
; 
; 	 case 24:
; 	 	  encoder_state2_large = 16;
	ldi R24,16
	sts _encoder_state2_large,R24
	.dbline 1612
; 		  encoder_action2 = 2;
	ldi R24,2
	sts _encoder_action2,R24
	.dbline 1613
; 		  counter = 0;	  	  				//user has used encoder reset counter for large change
	clr R2
	sts _counter,R2
	.dbline 1614
; 		  break;
	xjmp L379
L430:
	.dbline 1616
; 	 case 25:
; 	 	  encoder_state2_large = 24;
	ldi R24,24
	sts _encoder_state2_large,R24
	.dbline 1617
; 		  if (counter < ENCODER_MAX)		//if counter is hits ceiling do nothing
	lds R24,_counter
	cpi R24,254
	brlo X87
	xjmp L379
X87:
	.dbline 1618
; 		   	 ++counter;						//increment counter
	subi R24,255    ; addi 1
	sts _counter,R24
	.dbline 1619
; 		  break;
	xjmp L379
L433:
	.dbline 1621
; 	 case 26:
; 	 	  encoder_state2_large = 24;
	ldi R24,24
	sts _encoder_state2_large,R24
	.dbline 1622
; 		  if (counter < ENCODER_MAX)		//if counter is hits ceiling do nothing
	lds R24,_counter
	cpi R24,254
	brsh L379
	.dbline 1623
; 		   	 ++counter;						//increment counter
	subi R24,255    ; addi 1
	sts _counter,R24
	.dbline 1624
; 		  break;
	xjmp L379
L436:
	.dbline 1626
; 	 case 27:
; 	 	  encoder_state2_large = 12;
	ldi R24,12
	sts _encoder_state2_large,R24
	.dbline 1627
; 		  break;
	xjmp L379
L437:
	.dbline 1631
; 
; 
; 	 case 28:
; 	 	  encoder_state2_large = 28;
	ldi R24,28
	sts _encoder_state2_large,R24
	.dbline 1632
; 		  if (counter < ENCODER_MAX)		//if counter is hits ceiling do nothing
	lds R24,_counter
	cpi R24,254
	brsh L379
	.dbline 1633
; 		   	 ++counter;						//increment counter
	subi R24,255    ; addi 1
	sts _counter,R24
	.dbline 1634
; 		  break;
	xjmp L379
L440:
	.dbline 1636
; 	 case 29:
; 	 	  encoder_state2_large = 4;
	ldi R24,4
	sts _encoder_state2_large,R24
	.dbline 1637
; 		  break;
	xjmp L379
L441:
	.dbline 1639
; 	 case 30:
; 	 	  encoder_state2_large = 24;
	ldi R24,24
	sts _encoder_state2_large,R24
	.dbline 1640
; 		  encoder_action2 = 2;
	ldi R24,2
	sts _encoder_action2,R24
	.dbline 1641
; 		  counter = 0;	  	  				//user has used encoder reset counter for large change
	clr R2
	sts _counter,R2
	.dbline 1642
; 		  break;
	xjmp L379
L378:
	.dbline 1644
; 	 default:
; 	 	  encoder_state2_large = 28;
	ldi R24,28
	sts _encoder_state2_large,R24
	.dbline 1645
; 		  if (counter < ENCODER_MAX)		//if counter is hits ceiling do nothing
	lds R24,_counter
	cpi R24,254
	brsh L442
	.dbline 1646
; 		   	 ++counter;						//increment counter
	subi R24,255    ; addi 1
	sts _counter,R24
L442:
	.dbline 1647
; 		  }
L379:
	.dbline 1648
L376:
	.dbline -2
L371:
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
	.dbline 1652
; 	}
; }
; /**************************************************************/
; signed char TEST_ENCODER2(signed char encoder_status)
; {
	.dbline 1653
; 	 if (encoder_status == 1){	// portb,1
	cpi R16,1
	brne L446
	.dbline 1653
	.dbline 1654
; 	 	PORTB |= 0x02;	   // encoder2 switch is pressed
	sbi 0x18,1
	.dbline 1657
; 		//sprintf(line2,"Encoder 2 CKWSE ");
; 		//OPTREX_lcd_display(line1,line2);
; 		}
	xjmp L447
L446:
	.dbline 1658
; 	 else if (encoder_status == 2){
	cpi R16,2
	brne L448
	.dbline 1658
	.dbline 1659
; 		PORTB &= ~0x02;	   // encoder2 switch is not pressed
	cbi 0x18,1
	.dbline 1662
; 		//sprintf(line2,"Encoder 2 CCKWSE");
; 		//OPTREX_lcd_display(line1,line2);
; 		}		
L448:
L447:
	.dbline 1663
; 	encoder_status = 0;
	clr R16
	.dbline 1664
; 	return encoder_status;
	.dbline -2
L445:
	.dbline 0 ; func end
	ret
	.dbsym r encoder_status 16 C
	.dbend
	.dbfunc e audio_update _audio_update fc
;   audio_status -> R16
	.even
_audio_update::
	.dbline -1
	.dbline 1672
; }
; /*** THIS IS THE END OF THE SHAFT ENCODER 2 SUBROUTINES ******/
; 
; /*************************************************************/
; /*	This is section is for AMS4E specific subroutines    */
; /*************************************************************/
; unsigned char audio_update(unsigned char audio_status)
; {
	.dbline 1673
;  if (encoder_action1 != 0){
	lds R2,_encoder_action1
	tst R2
	breq L451
	.dbline 1673
	.dbline 1674
;  	display = 1;
	ldi R24,1
	sts _display,R24
	.dbline 1675
;  	if (encoder_action1 == 1){
	lds R24,_encoder_action1
	cpi R24,1
	brne L453
	.dbline 1675
	.dbline 1676
; 	   if (audio_status == Audio_Status_Max)
	cpi R16,3
	brne L455
	.dbline 1677
; 	   	  audio_status = Audio_Status_Min;	// return to D1
	clr R16
	xjmp L454
L455:
	.dbline 1679
; 	   else
; 	   	  ++audio_status;	// increment audio display
	inc R16
	.dbline 1680
; 		  }
	xjmp L454
L453:
	.dbline 1681
; 	else if (encoder_action1 == 2){
	lds R24,_encoder_action1
	cpi R24,2
	brne L457
	.dbline 1681
	.dbline 1682
; 		if (audio_status == Audio_Status_Min)
	tst R16
	brne L459
	.dbline 1683
; 		   audio_status = Audio_Status_Max; // return to D3
	ldi R16,3
	xjmp L460
L459:
	.dbline 1685
; 		else
; 		  --audio_status; 	 // decrement audio display
	dec R16
L460:
	.dbline 1686
; 		  }
L457:
L454:
	.dbline 1687
; 	 }
L451:
	.dbline 1688
;  encoder_action1 = 0;
	clr R2
	sts _encoder_action1,R2
	.dbline 1689
;  return audio_status;
	.dbline -2
L450:
	.dbline 0 ; func end
	ret
	.dbsym r audio_status 16 c
	.dbend
	.dbfunc e volume_update _volume_update fc
;   volume_level -> R16
	.even
_volume_update::
	.dbline -1
	.dbline 1693
; }
; /*************************************************************/
; unsigned char volume_update(unsigned char volume_level)
; {
	.dbline 1694
;  if (encoder_action2 != 0){
	lds R2,_encoder_action2
	tst R2
	breq L462
	.dbline 1694
	.dbline 1695
;  	display = 2;
	ldi R24,2
	sts _display,R24
	.dbline 1696
;  	if (encoder_action2 == 1){
	lds R24,_encoder_action2
	cpi R24,1
	brne L464
	.dbline 1696
	.dbline 1697
; 	   if (volume_level == Volume_Max)
	cpi R16,100
	brne L466
	.dbline 1698
; 	   	  volume_level = Volume_Max;	// do not allow above 30
	ldi R16,100
	xjmp L465
L466:
	.dbline 1700
; 	   else
; 	   	  ++volume_level;	// increment volume
	inc R16
	.dbline 1701
; 		  }
	xjmp L465
L464:
	.dbline 1702
; 	else if (encoder_action2 == 2){
	lds R24,_encoder_action2
	cpi R24,2
	brne L468
	.dbline 1702
	.dbline 1703
; 		if (volume_level == Volume_Min)
	tst R16
	brne L470
	.dbline 1704
; 		   volume_level = Volume_Min; // do not allow below 0
	clr R16
	xjmp L471
L470:
	.dbline 1706
; 		else
; 		  --volume_level; 	 // decrement volume
	dec R16
L471:
	.dbline 1707
; 		  }
L468:
L465:
	.dbline 1708
;  }
L462:
	.dbline 1709
;  encoder_action2 = 0;
	clr R2
	sts _encoder_action2,R2
	.dbline 1710
;  return volume_level;
	.dbline -2
L461:
	.dbline 0 ; func end
	ret
	.dbsym r volume_level 16 c
	.dbend
	.dbfunc e update_display _update_display fV
	.area func_lit(rom, con, rel)
L590:
	.word `L488
	.word `L489
	.word `L492
	.word `L493
	.word `L494
	.word `L495
	.word `L496
	.word `L497
	.word `L498
	.word `L499
	.word `L500
	.word `L501
	.word `L502
	.word `L503
	.word `L504
	.word `L505
	.word `L506
	.word `L507
	.word `L508
	.word `L509
	.word `L510
	.word `L511
	.word `L512
	.word `L513
	.word `L514
	.word `L515
	.word `L516
	.word `L517
	.word `L518
	.word `L519
	.word `L520
	.word `L521
	.word `L522
	.word `L523
	.word `L524
	.word `L525
	.word `L526
	.word `L527
	.word `L528
	.word `L529
	.word `L530
	.word `L531
	.word `L532
	.word `L533
	.word `L534
	.word `L535
	.word `L536
	.word `L537
	.word `L538
	.word `L539
	.word `L540
	.word `L541
	.word `L542
	.word `L543
	.word `L544
	.word `L545
	.word `L546
	.word `L547
	.word `L548
	.word `L549
	.word `L550
	.word `L551
	.word `L552
	.word `L553
	.word `L554
	.word `L555
	.word `L556
	.word `L557
	.word `L558
	.word `L559
	.word `L560
	.word `L561
	.word `L562
	.word `L563
	.word `L564
	.word `L565
	.word `L566
	.word `L567
	.word `L568
	.word `L569
	.word `L570
	.word `L571
	.word `L572
	.word `L573
	.word `L574
	.word `L575
	.word `L576
	.word `L577
	.word `L578
	.word `L579
	.word `L580
	.word `L581
	.word `L582
	.word `L583
	.word `L584
	.word `L585
	.word `L586
	.word `L587
	.word `L588
	.word `L589
	.area text(rom, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\working\ams4e.c
;   volume_level -> R20
;   audio_status -> R22
	.even
_update_display::
	xcall push_gset2
	mov R20,R18
	mov R22,R16
	.dbline -1
	.dbline 1714
; }
; /*************************************************************/
; void update_display(unsigned char audio_status, unsigned char volume_level)
; {
	.dbline 1715
;  if (display != 0){
	lds R2,_display
	tst R2
	brne X91
	xjmp L473
X91:
	.dbline 1715
	.dbline 1716
;  	if (display == 1){
	mov R24,R2
	cpi R24,1
	brne L475
	.dbline 1716
	.dbline 1717
	clr R23
	cpi R22,0
	cpc R22,R23
	breq L480
X88:
	cpi R22,1
	ldi R30,0
	cpc R23,R30
	breq L481
	cpi R22,2
	ldi R30,0
	cpc R23,R30
	breq L482
	xjmp L477
X89:
	.dbline 1717
; 	   switch(audio_status){
L480:
	.dbline 1719
; 	   	case 0:
; 		 	  *(line2 + Audio_Offset) = 0x31;
	ldi R24,49
	lds R30,_line2
	lds R31,_line2+1
	std z+2,R24
	.dbline 1720
; 			  break;
	xjmp L478
L481:
	.dbline 1722
; 		case 1:
; 			  *(line2 + Audio_Offset) = 0x32;
	ldi R24,50
	lds R30,_line2
	lds R31,_line2+1
	std z+2,R24
	.dbline 1723
; 			  break;
	xjmp L478
L482:
	.dbline 1725
; 		case 2:
; 			  *(line2 + Audio_Offset) = 0x33;
	ldi R24,51
	lds R30,_line2
	lds R31,_line2+1
	std z+2,R24
	.dbline 1726
; 			  break;
	xjmp L478
L477:
	.dbline 1728
; 		default:
; 			  *(line2 + Audio_Offset) = 0x34;
	ldi R24,52
	lds R30,_line2
	lds R31,_line2+1
	std z+2,R24
	.dbline 1729
; 			  }
L478:
	.dbline 1730
; 		}
L475:
	.dbline 1731
; 	if (display == 2){
	lds R24,_display
	cpi R24,2
	breq X92
	xjmp L483
X92:
	.dbline 1731
	.dbline 1732
; 		*(line2 + Volume_Offset) = 0x20;
	ldi R24,32
	lds R30,_line2
	lds R31,_line2+1
	std z+12,R24
	.dbline 1733
; 		*(line2 + Volume_Offset + 1) = 0x20;
	lds R30,_line2
	lds R31,_line2+1
	std z+13,R24
	.dbline 1734
; 		*(line2 + Volume_Offset + 2) = 0x20;
	lds R30,_line2
	lds R31,_line2+1
	std z+14,R24
	.dbline 1735
; 		*(line2 + Volume_Offset - 1) = 0x20;
	lds R30,_line2
	lds R31,_line2+1
	std z+11,R24
	.dbline 1736
	mov R22,R20
	clr R23
	cpi R22,0
	ldi R30,0
	cpc R23,R30
	brge X93
	xjmp L485
X93:
	ldi R24,99
	ldi R25,0
	cp R24,R22
	cpc R25,R23
	brge X94
	xjmp L485
X94:
	ldi R16,2
	ldi R17,0
	movw R18,R22
	xcall empy16s
	movw R30,R16
	ldi R24,<L590
	ldi R25,>L590
	add R30,R24
	adc R31,R25
	lpm R0,Z+
	lpm R1,Z
	movw R30,R0
	ijmp
X90:
	.dbline 1736
; 		switch(volume_level){
L488:
	.dbline 1738
; 	   	case 0:
; 		 	  *(line2 + Volume_Offset - 1) = 0x4D;
	ldi R24,77
	lds R30,_line2
	lds R31,_line2+1
	std z+11,R24
	.dbline 1739
; 		   	  *(line2 + Volume_Offset) = 0x75;
	ldi R24,117
	lds R30,_line2
	lds R31,_line2+1
	std z+12,R24
	.dbline 1740
; 		   	  *(line2 + Volume_Offset + 1) = 0x74;
	ldi R24,116
	lds R30,_line2
	lds R31,_line2+1
	std z+13,R24
	.dbline 1741
; 		   	  *(line2 + Volume_Offset + 2) = 0x65;
	ldi R24,101
	lds R30,_line2
	lds R31,_line2+1
	std z+14,R24
	.dbline 1742
; 			  level = 0;			  //mute level for DSP
	clr R2
	clr R3
	sts _level+1,R3
	sts _level,R2
	.dbline 1743
; 			  break;
	xjmp L486
L489:
	.dbline 1745
; 		case 1:
; 			  *(line2 + Volume_Offset) = 0x31;
	ldi R24,49
	lds R30,_line2
	lds R31,_line2+1
	std z+12,R24
	.dbline 1746
; 			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
	ldi R16,<L490
	ldi R17,>L490
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	mov R16,R20
	clr R17
	xcall int2fp
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall empy32fs
	ldi R16,<L491
	ldi R17,>L491
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall add32f
	xcall fp2int
	sts _level+1,R17
	sts _level,R16
	.dbline 1747
; 			  break;
	xjmp L486
L492:
	.dbline 1749
; 		case 2:
; 			  *(line2 + Volume_Offset) = 0x32;
	ldi R24,50
	lds R30,_line2
	lds R31,_line2+1
	std z+12,R24
	.dbline 1750
; 			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
	ldi R16,<L490
	ldi R17,>L490
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	mov R16,R20
	clr R17
	xcall int2fp
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall empy32fs
	ldi R16,<L491
	ldi R17,>L491
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall add32f
	xcall fp2int
	sts _level+1,R17
	sts _level,R16
	.dbline 1751
; 			  break;
	xjmp L486
L493:
	.dbline 1753
; 		case 3:
; 		 	  *(line2 + Volume_Offset) = 0x33;
	ldi R24,51
	lds R30,_line2
	lds R31,_line2+1
	std z+12,R24
	.dbline 1754
; 			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
	ldi R16,<L490
	ldi R17,>L490
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	mov R16,R20
	clr R17
	xcall int2fp
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall empy32fs
	ldi R16,<L491
	ldi R17,>L491
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall add32f
	xcall fp2int
	sts _level+1,R17
	sts _level,R16
	.dbline 1755
; 			  break;
	xjmp L486
L494:
	.dbline 1757
; 		case 4:
; 			  *(line2 + Volume_Offset) = 0x34;
	ldi R24,52
	lds R30,_line2
	lds R31,_line2+1
	std z+12,R24
	.dbline 1758
; 			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
	ldi R16,<L490
	ldi R17,>L490
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	mov R16,R20
	clr R17
	xcall int2fp
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall empy32fs
	ldi R16,<L491
	ldi R17,>L491
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall add32f
	xcall fp2int
	sts _level+1,R17
	sts _level,R16
	.dbline 1759
; 			  break;
	xjmp L486
L495:
	.dbline 1761
; 		case 5:
; 			  *(line2 + Volume_Offset) = 0x35;
	ldi R24,53
	lds R30,_line2
	lds R31,_line2+1
	std z+12,R24
	.dbline 1762
; 			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
	ldi R16,<L490
	ldi R17,>L490
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	mov R16,R20
	clr R17
	xcall int2fp
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall empy32fs
	ldi R16,<L491
	ldi R17,>L491
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall add32f
	xcall fp2int
	sts _level+1,R17
	sts _level,R16
	.dbline 1763
; 			  break;
	xjmp L486
L496:
	.dbline 1765
; 		case 6:
; 		 	  *(line2 + Volume_Offset) = 0x36;
	ldi R24,54
	lds R30,_line2
	lds R31,_line2+1
	std z+12,R24
	.dbline 1766
; 			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
	ldi R16,<L490
	ldi R17,>L490
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	mov R16,R20
	clr R17
	xcall int2fp
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall empy32fs
	ldi R16,<L491
	ldi R17,>L491
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall add32f
	xcall fp2int
	sts _level+1,R17
	sts _level,R16
	.dbline 1767
; 			  break;
	xjmp L486
L497:
	.dbline 1769
; 		case 7:
; 			  *(line2 + Volume_Offset) = 0x37;
	ldi R24,55
	lds R30,_line2
	lds R31,_line2+1
	std z+12,R24
	.dbline 1770
; 			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
	ldi R16,<L490
	ldi R17,>L490
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	mov R16,R20
	clr R17
	xcall int2fp
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall empy32fs
	ldi R16,<L491
	ldi R17,>L491
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall add32f
	xcall fp2int
	sts _level+1,R17
	sts _level,R16
	.dbline 1771
; 			  break;
	xjmp L486
L498:
	.dbline 1773
; 		case 8:
; 			  *(line2 + Volume_Offset) = 0x38;
	ldi R24,56
	lds R30,_line2
	lds R31,_line2+1
	std z+12,R24
	.dbline 1774
; 			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
	ldi R16,<L490
	ldi R17,>L490
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	mov R16,R20
	clr R17
	xcall int2fp
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall empy32fs
	ldi R16,<L491
	ldi R17,>L491
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall add32f
	xcall fp2int
	sts _level+1,R17
	sts _level,R16
	.dbline 1775
; 			  break;
	xjmp L486
L499:
	.dbline 1777
; 		case 9:
; 		 	  *(line2 + Volume_Offset) = 0x39;
	ldi R24,57
	lds R30,_line2
	lds R31,_line2+1
	std z+12,R24
	.dbline 1778
; 			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
	ldi R16,<L490
	ldi R17,>L490
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	mov R16,R20
	clr R17
	xcall int2fp
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall empy32fs
	ldi R16,<L491
	ldi R17,>L491
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall add32f
	xcall fp2int
	sts _level+1,R17
	sts _level,R16
	.dbline 1779
; 			  break;
	xjmp L486
L500:
	.dbline 1781
; 		case 10:
; 			  *(line2 + Volume_Offset) = 0x31;
	ldi R24,49
	lds R30,_line2
	lds R31,_line2+1
	std z+12,R24
	.dbline 1782
; 			  *(line2 + Volume_Offset + 1) = 0x30;
	ldi R24,48
	lds R30,_line2
	lds R31,_line2+1
	std z+13,R24
	.dbline 1783
; 			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
	ldi R16,<L490
	ldi R17,>L490
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	mov R16,R20
	clr R17
	xcall int2fp
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall empy32fs
	ldi R16,<L491
	ldi R17,>L491
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall add32f
	xcall fp2int
	sts _level+1,R17
	sts _level,R16
	.dbline 1784
; 			  break;
	xjmp L486
L501:
	.dbline 1786
; 		case 11:
; 			  *(line2 + Volume_Offset) = 0x31;
	ldi R24,49
	lds R30,_line2
	lds R31,_line2+1
	std z+12,R24
	.dbline 1787
; 			  *(line2 + Volume_Offset + 1) = 0x31;
	lds R30,_line2
	lds R31,_line2+1
	std z+13,R24
	.dbline 1788
; 			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
	ldi R16,<L490
	ldi R17,>L490
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	mov R16,R20
	clr R17
	xcall int2fp
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall empy32fs
	ldi R16,<L491
	ldi R17,>L491
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall add32f
	xcall fp2int
	sts _level+1,R17
	sts _level,R16
	.dbline 1789
; 			  break;
	xjmp L486
L502:
	.dbline 1791
; 		case 12:
; 		 	  *(line2 + Volume_Offset) = 0x31;
	ldi R24,49
	lds R30,_line2
	lds R31,_line2+1
	std z+12,R24
	.dbline 1792
; 			  *(line2 + Volume_Offset + 1) = 0x32;
	ldi R24,50
	lds R30,_line2
	lds R31,_line2+1
	std z+13,R24
	.dbline 1793
; 			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
	ldi R16,<L490
	ldi R17,>L490
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	mov R16,R20
	clr R17
	xcall int2fp
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall empy32fs
	ldi R16,<L491
	ldi R17,>L491
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall add32f
	xcall fp2int
	sts _level+1,R17
	sts _level,R16
	.dbline 1794
; 			  break;
	xjmp L486
L503:
	.dbline 1796
; 		case 13:
; 			  *(line2 + Volume_Offset) = 0x31;
	ldi R24,49
	lds R30,_line2
	lds R31,_line2+1
	std z+12,R24
	.dbline 1797
; 			  *(line2 + Volume_Offset + 1) = 0x33;
	ldi R24,51
	lds R30,_line2
	lds R31,_line2+1
	std z+13,R24
	.dbline 1798
; 			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
	ldi R16,<L490
	ldi R17,>L490
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	mov R16,R20
	clr R17
	xcall int2fp
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall empy32fs
	ldi R16,<L491
	ldi R17,>L491
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall add32f
	xcall fp2int
	sts _level+1,R17
	sts _level,R16
	.dbline 1799
; 			  break;
	xjmp L486
L504:
	.dbline 1801
; 		case 14:
; 			  *(line2 + Volume_Offset) = 0x31;
	ldi R24,49
	lds R30,_line2
	lds R31,_line2+1
	std z+12,R24
	.dbline 1802
; 			  *(line2 + Volume_Offset + 1) = 0x34;
	ldi R24,52
	lds R30,_line2
	lds R31,_line2+1
	std z+13,R24
	.dbline 1803
; 			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
	ldi R16,<L490
	ldi R17,>L490
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	mov R16,R20
	clr R17
	xcall int2fp
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall empy32fs
	ldi R16,<L491
	ldi R17,>L491
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall add32f
	xcall fp2int
	sts _level+1,R17
	sts _level,R16
	.dbline 1804
; 			  break;
	xjmp L486
L505:
	.dbline 1806
; 		case 15:
; 		 	  *(line2 + Volume_Offset) = 0x31;
	ldi R24,49
	lds R30,_line2
	lds R31,_line2+1
	std z+12,R24
	.dbline 1807
; 			  *(line2 + Volume_Offset + 1) = 0x35;
	ldi R24,53
	lds R30,_line2
	lds R31,_line2+1
	std z+13,R24
	.dbline 1808
; 			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
	ldi R16,<L490
	ldi R17,>L490
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	mov R16,R20
	clr R17
	xcall int2fp
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall empy32fs
	ldi R16,<L491
	ldi R17,>L491
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall add32f
	xcall fp2int
	sts _level+1,R17
	sts _level,R16
	.dbline 1809
; 			  break;
	xjmp L486
L506:
	.dbline 1811
; 		case 16:
; 			  *(line2 + Volume_Offset) = 0x31;
	ldi R24,49
	lds R30,_line2
	lds R31,_line2+1
	std z+12,R24
	.dbline 1812
; 			  *(line2 + Volume_Offset + 1) = 0x36;
	ldi R24,54
	lds R30,_line2
	lds R31,_line2+1
	std z+13,R24
	.dbline 1813
; 			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
	ldi R16,<L490
	ldi R17,>L490
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	mov R16,R20
	clr R17
	xcall int2fp
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall empy32fs
	ldi R16,<L491
	ldi R17,>L491
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall add32f
	xcall fp2int
	sts _level+1,R17
	sts _level,R16
	.dbline 1814
; 			  break;
	xjmp L486
L507:
	.dbline 1816
; 		case 17:
; 			  *(line2 + Volume_Offset) = 0x31;
	ldi R24,49
	lds R30,_line2
	lds R31,_line2+1
	std z+12,R24
	.dbline 1817
; 			  *(line2 + Volume_Offset + 1) = 0x37;
	ldi R24,55
	lds R30,_line2
	lds R31,_line2+1
	std z+13,R24
	.dbline 1818
; 			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
	ldi R16,<L490
	ldi R17,>L490
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	mov R16,R20
	clr R17
	xcall int2fp
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall empy32fs
	ldi R16,<L491
	ldi R17,>L491
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall add32f
	xcall fp2int
	sts _level+1,R17
	sts _level,R16
	.dbline 1819
; 			  break;
	xjmp L486
L508:
	.dbline 1821
; 		case 18:
; 		 	  *(line2 + Volume_Offset) = 0x31;
	ldi R24,49
	lds R30,_line2
	lds R31,_line2+1
	std z+12,R24
	.dbline 1822
; 			  *(line2 + Volume_Offset + 1) = 0x38;
	ldi R24,56
	lds R30,_line2
	lds R31,_line2+1
	std z+13,R24
	.dbline 1823
; 			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
	ldi R16,<L490
	ldi R17,>L490
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	mov R16,R20
	clr R17
	xcall int2fp
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall empy32fs
	ldi R16,<L491
	ldi R17,>L491
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall add32f
	xcall fp2int
	sts _level+1,R17
	sts _level,R16
	.dbline 1824
; 			  break;
	xjmp L486
L509:
	.dbline 1826
; 		case 19:
; 			  *(line2 + Volume_Offset) = 0x31;
	ldi R24,49
	lds R30,_line2
	lds R31,_line2+1
	std z+12,R24
	.dbline 1827
; 			  *(line2 + Volume_Offset + 1) = 0x39;
	ldi R24,57
	lds R30,_line2
	lds R31,_line2+1
	std z+13,R24
	.dbline 1828
; 			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
	ldi R16,<L490
	ldi R17,>L490
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	mov R16,R20
	clr R17
	xcall int2fp
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall empy32fs
	ldi R16,<L491
	ldi R17,>L491
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall add32f
	xcall fp2int
	sts _level+1,R17
	sts _level,R16
	.dbline 1829
; 			  break;
	xjmp L486
L510:
	.dbline 1831
; 		case 20:
; 			  *(line2 + Volume_Offset) = 0x32;
	ldi R24,50
	lds R30,_line2
	lds R31,_line2+1
	std z+12,R24
	.dbline 1832
; 			  *(line2 + Volume_Offset + 1) = 0x30;
	ldi R24,48
	lds R30,_line2
	lds R31,_line2+1
	std z+13,R24
	.dbline 1833
; 			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
	ldi R16,<L490
	ldi R17,>L490
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	mov R16,R20
	clr R17
	xcall int2fp
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall empy32fs
	ldi R16,<L491
	ldi R17,>L491
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall add32f
	xcall fp2int
	sts _level+1,R17
	sts _level,R16
	.dbline 1834
; 			  break;
	xjmp L486
L511:
	.dbline 1836
; 		case 21:
; 		 	  *(line2 + Volume_Offset) = 0x32;
	ldi R24,50
	lds R30,_line2
	lds R31,_line2+1
	std z+12,R24
	.dbline 1837
; 			  *(line2 + Volume_Offset + 1) = 0x31;
	ldi R24,49
	lds R30,_line2
	lds R31,_line2+1
	std z+13,R24
	.dbline 1838
; 			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
	ldi R16,<L490
	ldi R17,>L490
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	mov R16,R20
	clr R17
	xcall int2fp
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall empy32fs
	ldi R16,<L491
	ldi R17,>L491
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall add32f
	xcall fp2int
	sts _level+1,R17
	sts _level,R16
	.dbline 1839
; 			  break;
	xjmp L486
L512:
	.dbline 1841
; 		case 22:
; 			  *(line2 + Volume_Offset) = 0x32;
	ldi R24,50
	lds R30,_line2
	lds R31,_line2+1
	std z+12,R24
	.dbline 1842
; 			  *(line2 + Volume_Offset + 1) = 0x32;
	lds R30,_line2
	lds R31,_line2+1
	std z+13,R24
	.dbline 1843
; 			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
	ldi R16,<L490
	ldi R17,>L490
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	mov R16,R20
	clr R17
	xcall int2fp
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall empy32fs
	ldi R16,<L491
	ldi R17,>L491
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall add32f
	xcall fp2int
	sts _level+1,R17
	sts _level,R16
	.dbline 1844
; 			  break;
	xjmp L486
L513:
	.dbline 1846
; 		case 23:
; 			  *(line2 + Volume_Offset) = 0x32;
	ldi R24,50
	lds R30,_line2
	lds R31,_line2+1
	std z+12,R24
	.dbline 1847
; 			  *(line2 + Volume_Offset + 1) = 0x33;
	ldi R24,51
	lds R30,_line2
	lds R31,_line2+1
	std z+13,R24
	.dbline 1848
; 			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
	ldi R16,<L490
	ldi R17,>L490
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	mov R16,R20
	clr R17
	xcall int2fp
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall empy32fs
	ldi R16,<L491
	ldi R17,>L491
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall add32f
	xcall fp2int
	sts _level+1,R17
	sts _level,R16
	.dbline 1849
; 			  break;
	xjmp L486
L514:
	.dbline 1851
; 		case 24:
; 		 	  *(line2 + Volume_Offset) = 0x32;
	ldi R24,50
	lds R30,_line2
	lds R31,_line2+1
	std z+12,R24
	.dbline 1852
; 			  *(line2 + Volume_Offset + 1) = 0x34;
	ldi R24,52
	lds R30,_line2
	lds R31,_line2+1
	std z+13,R24
	.dbline 1853
; 			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
	ldi R16,<L490
	ldi R17,>L490
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	mov R16,R20
	clr R17
	xcall int2fp
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall empy32fs
	ldi R16,<L491
	ldi R17,>L491
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall add32f
	xcall fp2int
	sts _level+1,R17
	sts _level,R16
	.dbline 1854
; 			  break;
	xjmp L486
L515:
	.dbline 1856
; 		case 25:
; 			  *(line2 + Volume_Offset) = 0x32;
	ldi R24,50
	lds R30,_line2
	lds R31,_line2+1
	std z+12,R24
	.dbline 1857
; 			  *(line2 + Volume_Offset + 1) = 0x35;
	ldi R24,53
	lds R30,_line2
	lds R31,_line2+1
	std z+13,R24
	.dbline 1858
; 			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
	ldi R16,<L490
	ldi R17,>L490
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	mov R16,R20
	clr R17
	xcall int2fp
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall empy32fs
	ldi R16,<L491
	ldi R17,>L491
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall add32f
	xcall fp2int
	sts _level+1,R17
	sts _level,R16
	.dbline 1859
; 			  break;
	xjmp L486
L516:
	.dbline 1861
; 		case 26:
; 			  *(line2 + Volume_Offset) = 0x32;
	ldi R24,50
	lds R30,_line2
	lds R31,_line2+1
	std z+12,R24
	.dbline 1862
; 			  *(line2 + Volume_Offset + 1) = 0x36;
	ldi R24,54
	lds R30,_line2
	lds R31,_line2+1
	std z+13,R24
	.dbline 1863
; 			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
	ldi R16,<L490
	ldi R17,>L490
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	mov R16,R20
	clr R17
	xcall int2fp
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall empy32fs
	ldi R16,<L491
	ldi R17,>L491
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall add32f
	xcall fp2int
	sts _level+1,R17
	sts _level,R16
	.dbline 1864
; 			  break;
	xjmp L486
L517:
	.dbline 1866
; 		case 27:
; 		 	  *(line2 + Volume_Offset) = 0x32;
	ldi R24,50
	lds R30,_line2
	lds R31,_line2+1
	std z+12,R24
	.dbline 1867
; 			  *(line2 + Volume_Offset + 1) = 0x37;
	ldi R24,55
	lds R30,_line2
	lds R31,_line2+1
	std z+13,R24
	.dbline 1868
; 			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
	ldi R16,<L490
	ldi R17,>L490
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	mov R16,R20
	clr R17
	xcall int2fp
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall empy32fs
	ldi R16,<L491
	ldi R17,>L491
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall add32f
	xcall fp2int
	sts _level+1,R17
	sts _level,R16
	.dbline 1869
; 			  break;
	xjmp L486
L518:
	.dbline 1871
; 		case 28:
; 			  *(line2 + Volume_Offset) = 0x32;
	ldi R24,50
	lds R30,_line2
	lds R31,_line2+1
	std z+12,R24
	.dbline 1872
; 			  *(line2 + Volume_Offset + 1) = 0x38;
	ldi R24,56
	lds R30,_line2
	lds R31,_line2+1
	std z+13,R24
	.dbline 1873
; 			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
	ldi R16,<L490
	ldi R17,>L490
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	mov R16,R20
	clr R17
	xcall int2fp
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall empy32fs
	ldi R16,<L491
	ldi R17,>L491
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall add32f
	xcall fp2int
	sts _level+1,R17
	sts _level,R16
	.dbline 1874
; 			  break;
	xjmp L486
L519:
	.dbline 1876
; 		case 29:
; 			  *(line2 + Volume_Offset) = 0x32;
	ldi R24,50
	lds R30,_line2
	lds R31,_line2+1
	std z+12,R24
	.dbline 1877
; 			  *(line2 + Volume_Offset + 1) = 0x39;
	ldi R24,57
	lds R30,_line2
	lds R31,_line2+1
	std z+13,R24
	.dbline 1878
; 			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
	ldi R16,<L490
	ldi R17,>L490
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	mov R16,R20
	clr R17
	xcall int2fp
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall empy32fs
	ldi R16,<L491
	ldi R17,>L491
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall add32f
	xcall fp2int
	sts _level+1,R17
	sts _level,R16
	.dbline 1879
; 			  break;
	xjmp L486
L520:
	.dbline 1881
; 		case 30:
; 		 	  *(line2 + Volume_Offset) = 0x33;
	ldi R24,51
	lds R30,_line2
	lds R31,_line2+1
	std z+12,R24
	.dbline 1882
; 			  *(line2 + Volume_Offset + 1) = 0x30;
	ldi R24,48
	lds R30,_line2
	lds R31,_line2+1
	std z+13,R24
	.dbline 1883
; 			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
	ldi R16,<L490
	ldi R17,>L490
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	mov R16,R20
	clr R17
	xcall int2fp
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall empy32fs
	ldi R16,<L491
	ldi R17,>L491
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall add32f
	xcall fp2int
	sts _level+1,R17
	sts _level,R16
	.dbline 1884
; 			  break;
	xjmp L486
L521:
	.dbline 1886
; 		case 31:
; 			  *(line2 + Volume_Offset) = 0x33;
	ldi R24,51
	lds R30,_line2
	lds R31,_line2+1
	std z+12,R24
	.dbline 1887
; 			  *(line2 + Volume_Offset + 1) = 0x31;
	ldi R24,49
	lds R30,_line2
	lds R31,_line2+1
	std z+13,R24
	.dbline 1888
; 			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
	ldi R16,<L490
	ldi R17,>L490
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	mov R16,R20
	clr R17
	xcall int2fp
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall empy32fs
	ldi R16,<L491
	ldi R17,>L491
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall add32f
	xcall fp2int
	sts _level+1,R17
	sts _level,R16
	.dbline 1889
; 			  break;
	xjmp L486
L522:
	.dbline 1891
; 		case 32:
; 			  *(line2 + Volume_Offset) = 0x33;
	ldi R24,51
	lds R30,_line2
	lds R31,_line2+1
	std z+12,R24
	.dbline 1892
; 			  *(line2 + Volume_Offset + 1) = 0x32;
	ldi R24,50
	lds R30,_line2
	lds R31,_line2+1
	std z+13,R24
	.dbline 1893
; 			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
	ldi R16,<L490
	ldi R17,>L490
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	mov R16,R20
	clr R17
	xcall int2fp
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall empy32fs
	ldi R16,<L491
	ldi R17,>L491
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall add32f
	xcall fp2int
	sts _level+1,R17
	sts _level,R16
	.dbline 1894
; 			  break;
	xjmp L486
L523:
	.dbline 1896
; 		case 33:
; 		 	  *(line2 + Volume_Offset) = 0x33;
	ldi R24,51
	lds R30,_line2
	lds R31,_line2+1
	std z+12,R24
	.dbline 1897
; 			  *(line2 + Volume_Offset + 1) = 0x33;
	lds R30,_line2
	lds R31,_line2+1
	std z+13,R24
	.dbline 1898
; 			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
	ldi R16,<L490
	ldi R17,>L490
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	mov R16,R20
	clr R17
	xcall int2fp
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall empy32fs
	ldi R16,<L491
	ldi R17,>L491
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall add32f
	xcall fp2int
	sts _level+1,R17
	sts _level,R16
	.dbline 1899
; 			  break;
	xjmp L486
L524:
	.dbline 1901
; 		case 34:
; 			  *(line2 + Volume_Offset) = 0x33;
	ldi R24,51
	lds R30,_line2
	lds R31,_line2+1
	std z+12,R24
	.dbline 1902
; 			  *(line2 + Volume_Offset + 1) = 0x34;
	ldi R24,52
	lds R30,_line2
	lds R31,_line2+1
	std z+13,R24
	.dbline 1903
; 			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
	ldi R16,<L490
	ldi R17,>L490
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	mov R16,R20
	clr R17
	xcall int2fp
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall empy32fs
	ldi R16,<L491
	ldi R17,>L491
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall add32f
	xcall fp2int
	sts _level+1,R17
	sts _level,R16
	.dbline 1904
; 			  break;
	xjmp L486
L525:
	.dbline 1906
; 		case 35:
; 			  *(line2 + Volume_Offset) = 0x33;
	ldi R24,51
	lds R30,_line2
	lds R31,_line2+1
	std z+12,R24
	.dbline 1907
; 			  *(line2 + Volume_Offset + 1) = 0x35;
	ldi R24,53
	lds R30,_line2
	lds R31,_line2+1
	std z+13,R24
	.dbline 1908
; 			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
	ldi R16,<L490
	ldi R17,>L490
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	mov R16,R20
	clr R17
	xcall int2fp
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall empy32fs
	ldi R16,<L491
	ldi R17,>L491
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall add32f
	xcall fp2int
	sts _level+1,R17
	sts _level,R16
	.dbline 1909
; 			  break;
	xjmp L486
L526:
	.dbline 1911
; 		case 36:
; 		 	  *(line2 + Volume_Offset) = 0x33;
	ldi R24,51
	lds R30,_line2
	lds R31,_line2+1
	std z+12,R24
	.dbline 1912
; 			  *(line2 + Volume_Offset + 1) = 0x36;
	ldi R24,54
	lds R30,_line2
	lds R31,_line2+1
	std z+13,R24
	.dbline 1913
; 			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
	ldi R16,<L490
	ldi R17,>L490
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	mov R16,R20
	clr R17
	xcall int2fp
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall empy32fs
	ldi R16,<L491
	ldi R17,>L491
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall add32f
	xcall fp2int
	sts _level+1,R17
	sts _level,R16
	.dbline 1914
; 			  break;
	xjmp L486
L527:
	.dbline 1916
; 		case 37:
; 			  *(line2 + Volume_Offset) = 0x33;
	ldi R24,51
	lds R30,_line2
	lds R31,_line2+1
	std z+12,R24
	.dbline 1917
; 			  *(line2 + Volume_Offset + 1) = 0x37;
	ldi R24,55
	lds R30,_line2
	lds R31,_line2+1
	std z+13,R24
	.dbline 1918
; 			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
	ldi R16,<L490
	ldi R17,>L490
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	mov R16,R20
	clr R17
	xcall int2fp
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall empy32fs
	ldi R16,<L491
	ldi R17,>L491
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall add32f
	xcall fp2int
	sts _level+1,R17
	sts _level,R16
	.dbline 1919
; 			  break;
	xjmp L486
L528:
	.dbline 1921
; 		case 38:
; 			  *(line2 + Volume_Offset) = 0x33;
	ldi R24,51
	lds R30,_line2
	lds R31,_line2+1
	std z+12,R24
	.dbline 1922
; 			  *(line2 + Volume_Offset + 1) = 0x38;
	ldi R24,56
	lds R30,_line2
	lds R31,_line2+1
	std z+13,R24
	.dbline 1923
; 			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
	ldi R16,<L490
	ldi R17,>L490
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	mov R16,R20
	clr R17
	xcall int2fp
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall empy32fs
	ldi R16,<L491
	ldi R17,>L491
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall add32f
	xcall fp2int
	sts _level+1,R17
	sts _level,R16
	.dbline 1924
; 			  break;
	xjmp L486
L529:
	.dbline 1926
; 		case 39:
; 		 	  *(line2 + Volume_Offset) = 0x33;
	ldi R24,51
	lds R30,_line2
	lds R31,_line2+1
	std z+12,R24
	.dbline 1927
; 			  *(line2 + Volume_Offset + 1) = 0x39;
	ldi R24,57
	lds R30,_line2
	lds R31,_line2+1
	std z+13,R24
	.dbline 1928
; 			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
	ldi R16,<L490
	ldi R17,>L490
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	mov R16,R20
	clr R17
	xcall int2fp
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall empy32fs
	ldi R16,<L491
	ldi R17,>L491
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall add32f
	xcall fp2int
	sts _level+1,R17
	sts _level,R16
	.dbline 1929
; 			  break;
	xjmp L486
L530:
	.dbline 1931
; 		case 40:
; 			  *(line2 + Volume_Offset) = 0x34;
	ldi R24,52
	lds R30,_line2
	lds R31,_line2+1
	std z+12,R24
	.dbline 1932
; 			  *(line2 + Volume_Offset + 1) = 0x30;
	ldi R24,48
	lds R30,_line2
	lds R31,_line2+1
	std z+13,R24
	.dbline 1933
; 			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
	ldi R16,<L490
	ldi R17,>L490
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	mov R16,R20
	clr R17
	xcall int2fp
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall empy32fs
	ldi R16,<L491
	ldi R17,>L491
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall add32f
	xcall fp2int
	sts _level+1,R17
	sts _level,R16
	.dbline 1934
; 			  break;
	xjmp L486
L531:
	.dbline 1936
; 		case 41:
; 			  *(line2 + Volume_Offset) = 0x34;
	ldi R24,52
	lds R30,_line2
	lds R31,_line2+1
	std z+12,R24
	.dbline 1937
; 			  *(line2 + Volume_Offset + 1) = 0x31;
	ldi R24,49
	lds R30,_line2
	lds R31,_line2+1
	std z+13,R24
	.dbline 1938
; 			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
	ldi R16,<L490
	ldi R17,>L490
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	mov R16,R20
	clr R17
	xcall int2fp
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall empy32fs
	ldi R16,<L491
	ldi R17,>L491
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall add32f
	xcall fp2int
	sts _level+1,R17
	sts _level,R16
	.dbline 1939
; 			  break;
	xjmp L486
L532:
	.dbline 1941
; 		case 42:
; 		 	  *(line2 + Volume_Offset) = 0x34;
	ldi R24,52
	lds R30,_line2
	lds R31,_line2+1
	std z+12,R24
	.dbline 1942
; 			  *(line2 + Volume_Offset + 1) = 0x32;
	ldi R24,50
	lds R30,_line2
	lds R31,_line2+1
	std z+13,R24
	.dbline 1943
; 			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
	ldi R16,<L490
	ldi R17,>L490
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	mov R16,R20
	clr R17
	xcall int2fp
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall empy32fs
	ldi R16,<L491
	ldi R17,>L491
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall add32f
	xcall fp2int
	sts _level+1,R17
	sts _level,R16
	.dbline 1944
; 			  break;
	xjmp L486
L533:
	.dbline 1946
; 		case 43:
; 			  *(line2 + Volume_Offset) = 0x34;
	ldi R24,52
	lds R30,_line2
	lds R31,_line2+1
	std z+12,R24
	.dbline 1947
; 			  *(line2 + Volume_Offset + 1) = 0x33;
	ldi R24,51
	lds R30,_line2
	lds R31,_line2+1
	std z+13,R24
	.dbline 1948
; 			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
	ldi R16,<L490
	ldi R17,>L490
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	mov R16,R20
	clr R17
	xcall int2fp
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall empy32fs
	ldi R16,<L491
	ldi R17,>L491
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall add32f
	xcall fp2int
	sts _level+1,R17
	sts _level,R16
	.dbline 1949
; 			  break;
	xjmp L486
L534:
	.dbline 1951
; 		case 44:
; 			  *(line2 + Volume_Offset) = 0x34;
	ldi R24,52
	lds R30,_line2
	lds R31,_line2+1
	std z+12,R24
	.dbline 1952
; 			  *(line2 + Volume_Offset + 1) = 0x34;
	lds R30,_line2
	lds R31,_line2+1
	std z+13,R24
	.dbline 1953
; 			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
	ldi R16,<L490
	ldi R17,>L490
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	mov R16,R20
	clr R17
	xcall int2fp
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall empy32fs
	ldi R16,<L491
	ldi R17,>L491
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall add32f
	xcall fp2int
	sts _level+1,R17
	sts _level,R16
	.dbline 1954
; 			  break;
	xjmp L486
L535:
	.dbline 1956
; 		case 45:
; 		 	  *(line2 + Volume_Offset) = 0x34;
	ldi R24,52
	lds R30,_line2
	lds R31,_line2+1
	std z+12,R24
	.dbline 1957
; 			  *(line2 + Volume_Offset + 1) = 0x35;
	ldi R24,53
	lds R30,_line2
	lds R31,_line2+1
	std z+13,R24
	.dbline 1958
; 			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
	ldi R16,<L490
	ldi R17,>L490
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	mov R16,R20
	clr R17
	xcall int2fp
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall empy32fs
	ldi R16,<L491
	ldi R17,>L491
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall add32f
	xcall fp2int
	sts _level+1,R17
	sts _level,R16
	.dbline 1959
; 			  break;
	xjmp L486
L536:
	.dbline 1961
; 		case 46:
; 			  *(line2 + Volume_Offset) = 0x34;
	ldi R24,52
	lds R30,_line2
	lds R31,_line2+1
	std z+12,R24
	.dbline 1962
; 			  *(line2 + Volume_Offset + 1) = 0x36;
	ldi R24,54
	lds R30,_line2
	lds R31,_line2+1
	std z+13,R24
	.dbline 1963
; 			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
	ldi R16,<L490
	ldi R17,>L490
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	mov R16,R20
	clr R17
	xcall int2fp
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall empy32fs
	ldi R16,<L491
	ldi R17,>L491
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall add32f
	xcall fp2int
	sts _level+1,R17
	sts _level,R16
	.dbline 1964
; 			  break;
	xjmp L486
L537:
	.dbline 1966
; 		case 47:
; 			  *(line2 + Volume_Offset) = 0x34;
	ldi R24,52
	lds R30,_line2
	lds R31,_line2+1
	std z+12,R24
	.dbline 1967
; 			  *(line2 + Volume_Offset + 1) = 0x37;
	ldi R24,55
	lds R30,_line2
	lds R31,_line2+1
	std z+13,R24
	.dbline 1968
; 			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
	ldi R16,<L490
	ldi R17,>L490
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	mov R16,R20
	clr R17
	xcall int2fp
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall empy32fs
	ldi R16,<L491
	ldi R17,>L491
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall add32f
	xcall fp2int
	sts _level+1,R17
	sts _level,R16
	.dbline 1969
; 			  break;
	xjmp L486
L538:
	.dbline 1971
; 		case 48:
; 		 	  *(line2 + Volume_Offset) = 0x34;
	ldi R24,52
	lds R30,_line2
	lds R31,_line2+1
	std z+12,R24
	.dbline 1972
; 			  *(line2 + Volume_Offset + 1) = 0x38;
	ldi R24,56
	lds R30,_line2
	lds R31,_line2+1
	std z+13,R24
	.dbline 1973
; 			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
	ldi R16,<L490
	ldi R17,>L490
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	mov R16,R20
	clr R17
	xcall int2fp
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall empy32fs
	ldi R16,<L491
	ldi R17,>L491
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall add32f
	xcall fp2int
	sts _level+1,R17
	sts _level,R16
	.dbline 1974
; 			  break;
	xjmp L486
L539:
	.dbline 1976
; 		case 49:
; 			  *(line2 + Volume_Offset) = 0x34;
	ldi R24,52
	lds R30,_line2
	lds R31,_line2+1
	std z+12,R24
	.dbline 1977
; 			  *(line2 + Volume_Offset + 1) = 0x39;
	ldi R24,57
	lds R30,_line2
	lds R31,_line2+1
	std z+13,R24
	.dbline 1978
; 			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
	ldi R16,<L490
	ldi R17,>L490
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	mov R16,R20
	clr R17
	xcall int2fp
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall empy32fs
	ldi R16,<L491
	ldi R17,>L491
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall add32f
	xcall fp2int
	sts _level+1,R17
	sts _level,R16
	.dbline 1979
; 			  break;
	xjmp L486
L540:
	.dbline 1981
; 		case 50:
; 			  *(line2 + Volume_Offset) = 0x35;
	ldi R24,53
	lds R30,_line2
	lds R31,_line2+1
	std z+12,R24
	.dbline 1982
; 			  *(line2 + Volume_Offset + 1) = 0x30;
	ldi R24,48
	lds R30,_line2
	lds R31,_line2+1
	std z+13,R24
	.dbline 1983
; 			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
	ldi R16,<L490
	ldi R17,>L490
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	mov R16,R20
	clr R17
	xcall int2fp
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall empy32fs
	ldi R16,<L491
	ldi R17,>L491
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall add32f
	xcall fp2int
	sts _level+1,R17
	sts _level,R16
	.dbline 1984
; 			  break;
	xjmp L486
L541:
	.dbline 1986
; 		case 51:
; 		 	  *(line2 + Volume_Offset) = 0x35;
	ldi R24,53
	lds R30,_line2
	lds R31,_line2+1
	std z+12,R24
	.dbline 1987
; 			  *(line2 + Volume_Offset + 1) = 0x31;
	ldi R24,49
	lds R30,_line2
	lds R31,_line2+1
	std z+13,R24
	.dbline 1988
; 			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
	ldi R16,<L490
	ldi R17,>L490
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	mov R16,R20
	clr R17
	xcall int2fp
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall empy32fs
	ldi R16,<L491
	ldi R17,>L491
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall add32f
	xcall fp2int
	sts _level+1,R17
	sts _level,R16
	.dbline 1989
; 			  break;
	xjmp L486
L542:
	.dbline 1991
; 		case 52:
; 			  *(line2 + Volume_Offset) = 0x35;
	ldi R24,53
	lds R30,_line2
	lds R31,_line2+1
	std z+12,R24
	.dbline 1992
; 			  *(line2 + Volume_Offset + 1) = 0x32;
	ldi R24,50
	lds R30,_line2
	lds R31,_line2+1
	std z+13,R24
	.dbline 1993
; 			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
	ldi R16,<L490
	ldi R17,>L490
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	mov R16,R20
	clr R17
	xcall int2fp
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall empy32fs
	ldi R16,<L491
	ldi R17,>L491
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall add32f
	xcall fp2int
	sts _level+1,R17
	sts _level,R16
	.dbline 1994
; 			  break;
	xjmp L486
L543:
	.dbline 1996
; 		case 53:
; 			  *(line2 + Volume_Offset) = 0x35;
	ldi R24,53
	lds R30,_line2
	lds R31,_line2+1
	std z+12,R24
	.dbline 1997
; 			  *(line2 + Volume_Offset + 1) = 0x33;
	ldi R24,51
	lds R30,_line2
	lds R31,_line2+1
	std z+13,R24
	.dbline 1998
; 			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
	ldi R16,<L490
	ldi R17,>L490
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	mov R16,R20
	clr R17
	xcall int2fp
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall empy32fs
	ldi R16,<L491
	ldi R17,>L491
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall add32f
	xcall fp2int
	sts _level+1,R17
	sts _level,R16
	.dbline 1999
; 			  break;
	xjmp L486
L544:
	.dbline 2001
; 		case 54:
; 		 	  *(line2 + Volume_Offset) = 0x35;
	ldi R24,53
	lds R30,_line2
	lds R31,_line2+1
	std z+12,R24
	.dbline 2002
; 			  *(line2 + Volume_Offset + 1) = 0x34;
	ldi R24,52
	lds R30,_line2
	lds R31,_line2+1
	std z+13,R24
	.dbline 2003
; 			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
	ldi R16,<L490
	ldi R17,>L490
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	mov R16,R20
	clr R17
	xcall int2fp
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall empy32fs
	ldi R16,<L491
	ldi R17,>L491
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall add32f
	xcall fp2int
	sts _level+1,R17
	sts _level,R16
	.dbline 2004
; 			  break;
	xjmp L486
L545:
	.dbline 2006
; 		case 55:
; 			  *(line2 + Volume_Offset) = 0x35;
	ldi R24,53
	lds R30,_line2
	lds R31,_line2+1
	std z+12,R24
	.dbline 2007
; 			  *(line2 + Volume_Offset + 1) = 0x35;
	lds R30,_line2
	lds R31,_line2+1
	std z+13,R24
	.dbline 2008
; 			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
	ldi R16,<L490
	ldi R17,>L490
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	mov R16,R20
	clr R17
	xcall int2fp
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall empy32fs
	ldi R16,<L491
	ldi R17,>L491
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall add32f
	xcall fp2int
	sts _level+1,R17
	sts _level,R16
	.dbline 2009
; 			  break;
	xjmp L486
L546:
	.dbline 2011
; 		case 56:
; 			  *(line2 + Volume_Offset) = 0x35;
	ldi R24,53
	lds R30,_line2
	lds R31,_line2+1
	std z+12,R24
	.dbline 2012
; 			  *(line2 + Volume_Offset + 1) = 0x36;
	ldi R24,54
	lds R30,_line2
	lds R31,_line2+1
	std z+13,R24
	.dbline 2013
; 			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
	ldi R16,<L490
	ldi R17,>L490
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	mov R16,R20
	clr R17
	xcall int2fp
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall empy32fs
	ldi R16,<L491
	ldi R17,>L491
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall add32f
	xcall fp2int
	sts _level+1,R17
	sts _level,R16
	.dbline 2014
; 			  break;
	xjmp L486
L547:
	.dbline 2016
; 		case 57:
; 		 	  *(line2 + Volume_Offset) = 0x35;
	ldi R24,53
	lds R30,_line2
	lds R31,_line2+1
	std z+12,R24
	.dbline 2017
; 			  *(line2 + Volume_Offset + 1) = 0x37;
	ldi R24,55
	lds R30,_line2
	lds R31,_line2+1
	std z+13,R24
	.dbline 2018
; 			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
	ldi R16,<L490
	ldi R17,>L490
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	mov R16,R20
	clr R17
	xcall int2fp
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall empy32fs
	ldi R16,<L491
	ldi R17,>L491
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall add32f
	xcall fp2int
	sts _level+1,R17
	sts _level,R16
	.dbline 2019
; 			  break;
	xjmp L486
L548:
	.dbline 2021
; 		case 58:
; 			  *(line2 + Volume_Offset) = 0x35;
	ldi R24,53
	lds R30,_line2
	lds R31,_line2+1
	std z+12,R24
	.dbline 2022
; 			  *(line2 + Volume_Offset + 1) = 0x38;
	ldi R24,56
	lds R30,_line2
	lds R31,_line2+1
	std z+13,R24
	.dbline 2023
; 			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
	ldi R16,<L490
	ldi R17,>L490
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	mov R16,R20
	clr R17
	xcall int2fp
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall empy32fs
	ldi R16,<L491
	ldi R17,>L491
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall add32f
	xcall fp2int
	sts _level+1,R17
	sts _level,R16
	.dbline 2024
; 			  break;
	xjmp L486
L549:
	.dbline 2026
; 		case 59:
; 			  *(line2 + Volume_Offset) = 0x35;
	ldi R24,53
	lds R30,_line2
	lds R31,_line2+1
	std z+12,R24
	.dbline 2027
; 			  *(line2 + Volume_Offset + 1) = 0x39;
	ldi R24,57
	lds R30,_line2
	lds R31,_line2+1
	std z+13,R24
	.dbline 2028
; 			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
	ldi R16,<L490
	ldi R17,>L490
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	mov R16,R20
	clr R17
	xcall int2fp
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall empy32fs
	ldi R16,<L491
	ldi R17,>L491
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall add32f
	xcall fp2int
	sts _level+1,R17
	sts _level,R16
	.dbline 2029
; 			  break;
	xjmp L486
L550:
	.dbline 2031
; 		case 60:
; 		 	  *(line2 + Volume_Offset) = 0x36;
	ldi R24,54
	lds R30,_line2
	lds R31,_line2+1
	std z+12,R24
	.dbline 2032
; 			  *(line2 + Volume_Offset + 1) = 0x30;
	ldi R24,48
	lds R30,_line2
	lds R31,_line2+1
	std z+13,R24
	.dbline 2033
; 			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
	ldi R16,<L490
	ldi R17,>L490
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	mov R16,R20
	clr R17
	xcall int2fp
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall empy32fs
	ldi R16,<L491
	ldi R17,>L491
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall add32f
	xcall fp2int
	sts _level+1,R17
	sts _level,R16
	.dbline 2034
; 			  break;
	xjmp L486
L551:
	.dbline 2036
; 		case 61:
; 			  *(line2 + Volume_Offset) = 0x36;
	ldi R24,54
	lds R30,_line2
	lds R31,_line2+1
	std z+12,R24
	.dbline 2037
; 			  *(line2 + Volume_Offset + 1) = 0x31;
	ldi R24,49
	lds R30,_line2
	lds R31,_line2+1
	std z+13,R24
	.dbline 2038
; 			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
	ldi R16,<L490
	ldi R17,>L490
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	mov R16,R20
	clr R17
	xcall int2fp
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall empy32fs
	ldi R16,<L491
	ldi R17,>L491
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall add32f
	xcall fp2int
	sts _level+1,R17
	sts _level,R16
	.dbline 2039
; 			  break;
	xjmp L486
L552:
	.dbline 2041
; 		case 62:
; 			  *(line2 + Volume_Offset) = 0x36;
	ldi R24,54
	lds R30,_line2
	lds R31,_line2+1
	std z+12,R24
	.dbline 2042
; 			  *(line2 + Volume_Offset + 1) = 0x32;
	ldi R24,50
	lds R30,_line2
	lds R31,_line2+1
	std z+13,R24
	.dbline 2043
; 			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
	ldi R16,<L490
	ldi R17,>L490
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	mov R16,R20
	clr R17
	xcall int2fp
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall empy32fs
	ldi R16,<L491
	ldi R17,>L491
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall add32f
	xcall fp2int
	sts _level+1,R17
	sts _level,R16
	.dbline 2044
; 			  break;
	xjmp L486
L553:
	.dbline 2046
; 		case 63:
; 		 	  *(line2 + Volume_Offset) = 0x36;
	ldi R24,54
	lds R30,_line2
	lds R31,_line2+1
	std z+12,R24
	.dbline 2047
; 			  *(line2 + Volume_Offset + 1) = 0x33;
	ldi R24,51
	lds R30,_line2
	lds R31,_line2+1
	std z+13,R24
	.dbline 2048
; 			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
	ldi R16,<L490
	ldi R17,>L490
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	mov R16,R20
	clr R17
	xcall int2fp
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall empy32fs
	ldi R16,<L491
	ldi R17,>L491
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall add32f
	xcall fp2int
	sts _level+1,R17
	sts _level,R16
	.dbline 2049
; 			  break;
	xjmp L486
L554:
	.dbline 2051
; 		case 64:
; 			  *(line2 + Volume_Offset) = 0x36;
	ldi R24,54
	lds R30,_line2
	lds R31,_line2+1
	std z+12,R24
	.dbline 2052
; 			  *(line2 + Volume_Offset + 1) = 0x34;
	ldi R24,52
	lds R30,_line2
	lds R31,_line2+1
	std z+13,R24
	.dbline 2053
; 			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
	ldi R16,<L490
	ldi R17,>L490
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	mov R16,R20
	clr R17
	xcall int2fp
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall empy32fs
	ldi R16,<L491
	ldi R17,>L491
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall add32f
	xcall fp2int
	sts _level+1,R17
	sts _level,R16
	.dbline 2054
; 			  break;
	xjmp L486
L555:
	.dbline 2056
; 		case 65:
; 			  *(line2 + Volume_Offset) = 0x36;
	ldi R24,54
	lds R30,_line2
	lds R31,_line2+1
	std z+12,R24
	.dbline 2057
; 			  *(line2 + Volume_Offset + 1) = 0x35;
	ldi R24,53
	lds R30,_line2
	lds R31,_line2+1
	std z+13,R24
	.dbline 2058
; 			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
	ldi R16,<L490
	ldi R17,>L490
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	mov R16,R20
	clr R17
	xcall int2fp
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall empy32fs
	ldi R16,<L491
	ldi R17,>L491
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall add32f
	xcall fp2int
	sts _level+1,R17
	sts _level,R16
	.dbline 2059
; 			  break;
	xjmp L486
L556:
	.dbline 2061
; 		case 66:
; 		 	  *(line2 + Volume_Offset) = 0x36;
	ldi R24,54
	lds R30,_line2
	lds R31,_line2+1
	std z+12,R24
	.dbline 2062
; 			  *(line2 + Volume_Offset + 1) = 0x36;
	lds R30,_line2
	lds R31,_line2+1
	std z+13,R24
	.dbline 2063
; 			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
	ldi R16,<L490
	ldi R17,>L490
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	mov R16,R20
	clr R17
	xcall int2fp
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall empy32fs
	ldi R16,<L491
	ldi R17,>L491
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall add32f
	xcall fp2int
	sts _level+1,R17
	sts _level,R16
	.dbline 2064
; 			  break;
	xjmp L486
L557:
	.dbline 2066
; 		case 67:
; 			  *(line2 + Volume_Offset) = 0x36;
	ldi R24,54
	lds R30,_line2
	lds R31,_line2+1
	std z+12,R24
	.dbline 2067
; 			  *(line2 + Volume_Offset + 1) = 0x37;
	ldi R24,55
	lds R30,_line2
	lds R31,_line2+1
	std z+13,R24
	.dbline 2068
; 			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
	ldi R16,<L490
	ldi R17,>L490
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	mov R16,R20
	clr R17
	xcall int2fp
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall empy32fs
	ldi R16,<L491
	ldi R17,>L491
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall add32f
	xcall fp2int
	sts _level+1,R17
	sts _level,R16
	.dbline 2069
; 			  break;
	xjmp L486
L558:
	.dbline 2071
; 		case 68:
; 			  *(line2 + Volume_Offset) = 0x36;
	ldi R24,54
	lds R30,_line2
	lds R31,_line2+1
	std z+12,R24
	.dbline 2072
; 			  *(line2 + Volume_Offset + 1) = 0x38;
	ldi R24,56
	lds R30,_line2
	lds R31,_line2+1
	std z+13,R24
	.dbline 2073
; 			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
	ldi R16,<L490
	ldi R17,>L490
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	mov R16,R20
	clr R17
	xcall int2fp
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall empy32fs
	ldi R16,<L491
	ldi R17,>L491
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall add32f
	xcall fp2int
	sts _level+1,R17
	sts _level,R16
	.dbline 2074
; 			  break;
	xjmp L486
L559:
	.dbline 2076
; 		case 69:
; 		 	  *(line2 + Volume_Offset) = 0x36;
	ldi R24,54
	lds R30,_line2
	lds R31,_line2+1
	std z+12,R24
	.dbline 2077
; 			  *(line2 + Volume_Offset + 1) = 0x39;
	ldi R24,57
	lds R30,_line2
	lds R31,_line2+1
	std z+13,R24
	.dbline 2078
; 			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
	ldi R16,<L490
	ldi R17,>L490
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	mov R16,R20
	clr R17
	xcall int2fp
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall empy32fs
	ldi R16,<L491
	ldi R17,>L491
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall add32f
	xcall fp2int
	sts _level+1,R17
	sts _level,R16
	.dbline 2079
; 			  break;
	xjmp L486
L560:
	.dbline 2081
; 		case 70:
; 			  *(line2 + Volume_Offset) = 0x37;
	ldi R24,55
	lds R30,_line2
	lds R31,_line2+1
	std z+12,R24
	.dbline 2082
; 			  *(line2 + Volume_Offset + 1) = 0x30;
	ldi R24,48
	lds R30,_line2
	lds R31,_line2+1
	std z+13,R24
	.dbline 2083
; 			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
	ldi R16,<L490
	ldi R17,>L490
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	mov R16,R20
	clr R17
	xcall int2fp
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall empy32fs
	ldi R16,<L491
	ldi R17,>L491
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall add32f
	xcall fp2int
	sts _level+1,R17
	sts _level,R16
	.dbline 2084
; 			  break;
	xjmp L486
L561:
	.dbline 2086
; 		case 71:
; 			  *(line2 + Volume_Offset) = 0x37;
	ldi R24,55
	lds R30,_line2
	lds R31,_line2+1
	std z+12,R24
	.dbline 2087
; 			  *(line2 + Volume_Offset + 1) = 0x31;
	ldi R24,49
	lds R30,_line2
	lds R31,_line2+1
	std z+13,R24
	.dbline 2088
; 			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
	ldi R16,<L490
	ldi R17,>L490
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	mov R16,R20
	clr R17
	xcall int2fp
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall empy32fs
	ldi R16,<L491
	ldi R17,>L491
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall add32f
	xcall fp2int
	sts _level+1,R17
	sts _level,R16
	.dbline 2089
; 			  break;
	xjmp L486
L562:
	.dbline 2091
; 		case 72:
; 		 	  *(line2 + Volume_Offset) = 0x37;
	ldi R24,55
	lds R30,_line2
	lds R31,_line2+1
	std z+12,R24
	.dbline 2092
; 			  *(line2 + Volume_Offset + 1) = 0x32;
	ldi R24,50
	lds R30,_line2
	lds R31,_line2+1
	std z+13,R24
	.dbline 2093
; 			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
	ldi R16,<L490
	ldi R17,>L490
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	mov R16,R20
	clr R17
	xcall int2fp
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall empy32fs
	ldi R16,<L491
	ldi R17,>L491
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall add32f
	xcall fp2int
	sts _level+1,R17
	sts _level,R16
	.dbline 2094
; 			  break;
	xjmp L486
L563:
	.dbline 2096
; 		case 73:
; 			  *(line2 + Volume_Offset) = 0x37;
	ldi R24,55
	lds R30,_line2
	lds R31,_line2+1
	std z+12,R24
	.dbline 2097
; 			  *(line2 + Volume_Offset + 1) = 0x33;
	ldi R24,51
	lds R30,_line2
	lds R31,_line2+1
	std z+13,R24
	.dbline 2098
; 			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
	ldi R16,<L490
	ldi R17,>L490
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	mov R16,R20
	clr R17
	xcall int2fp
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall empy32fs
	ldi R16,<L491
	ldi R17,>L491
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall add32f
	xcall fp2int
	sts _level+1,R17
	sts _level,R16
	.dbline 2099
; 			  break;
	xjmp L486
L564:
	.dbline 2101
; 		case 74:
; 			  *(line2 + Volume_Offset) = 0x37;
	ldi R24,55
	lds R30,_line2
	lds R31,_line2+1
	std z+12,R24
	.dbline 2102
; 			  *(line2 + Volume_Offset + 1) = 0x34;
	ldi R24,52
	lds R30,_line2
	lds R31,_line2+1
	std z+13,R24
	.dbline 2103
; 			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
	ldi R16,<L490
	ldi R17,>L490
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	mov R16,R20
	clr R17
	xcall int2fp
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall empy32fs
	ldi R16,<L491
	ldi R17,>L491
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall add32f
	xcall fp2int
	sts _level+1,R17
	sts _level,R16
	.dbline 2104
; 			  break;
	xjmp L486
L565:
	.dbline 2106
; 		case 75:
; 		 	  *(line2 + Volume_Offset) = 0x37;
	ldi R24,55
	lds R30,_line2
	lds R31,_line2+1
	std z+12,R24
	.dbline 2107
; 			  *(line2 + Volume_Offset + 1) = 0x35;
	ldi R24,53
	lds R30,_line2
	lds R31,_line2+1
	std z+13,R24
	.dbline 2108
; 			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
	ldi R16,<L490
	ldi R17,>L490
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	mov R16,R20
	clr R17
	xcall int2fp
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall empy32fs
	ldi R16,<L491
	ldi R17,>L491
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall add32f
	xcall fp2int
	sts _level+1,R17
	sts _level,R16
	.dbline 2109
; 			  break;
	xjmp L486
L566:
	.dbline 2111
; 		case 76:
; 			  *(line2 + Volume_Offset) = 0x37;
	ldi R24,55
	lds R30,_line2
	lds R31,_line2+1
	std z+12,R24
	.dbline 2112
; 			  *(line2 + Volume_Offset + 1) = 0x36;
	ldi R24,54
	lds R30,_line2
	lds R31,_line2+1
	std z+13,R24
	.dbline 2113
; 			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
	ldi R16,<L490
	ldi R17,>L490
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	mov R16,R20
	clr R17
	xcall int2fp
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall empy32fs
	ldi R16,<L491
	ldi R17,>L491
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall add32f
	xcall fp2int
	sts _level+1,R17
	sts _level,R16
	.dbline 2114
; 			  break;
	xjmp L486
L567:
	.dbline 2116
; 		case 77:
; 			  *(line2 + Volume_Offset) = 0x37;
	ldi R24,55
	lds R30,_line2
	lds R31,_line2+1
	std z+12,R24
	.dbline 2117
; 			  *(line2 + Volume_Offset + 1) = 0x37;
	lds R30,_line2
	lds R31,_line2+1
	std z+13,R24
	.dbline 2118
; 			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
	ldi R16,<L490
	ldi R17,>L490
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	mov R16,R20
	clr R17
	xcall int2fp
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall empy32fs
	ldi R16,<L491
	ldi R17,>L491
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall add32f
	xcall fp2int
	sts _level+1,R17
	sts _level,R16
	.dbline 2119
; 			  break;
	xjmp L486
L568:
	.dbline 2121
; 		case 78:
; 		 	  *(line2 + Volume_Offset) = 0x37;
	ldi R24,55
	lds R30,_line2
	lds R31,_line2+1
	std z+12,R24
	.dbline 2122
; 			  *(line2 + Volume_Offset + 1) = 0x38;
	ldi R24,56
	lds R30,_line2
	lds R31,_line2+1
	std z+13,R24
	.dbline 2123
; 			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
	ldi R16,<L490
	ldi R17,>L490
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	mov R16,R20
	clr R17
	xcall int2fp
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall empy32fs
	ldi R16,<L491
	ldi R17,>L491
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall add32f
	xcall fp2int
	sts _level+1,R17
	sts _level,R16
	.dbline 2124
; 			  break;
	xjmp L486
L569:
	.dbline 2126
; 		case 79:
; 			  *(line2 + Volume_Offset) = 0x37;
	ldi R24,55
	lds R30,_line2
	lds R31,_line2+1
	std z+12,R24
	.dbline 2127
; 			  *(line2 + Volume_Offset + 1) = 0x39;
	ldi R24,57
	lds R30,_line2
	lds R31,_line2+1
	std z+13,R24
	.dbline 2128
; 			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
	ldi R16,<L490
	ldi R17,>L490
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	mov R16,R20
	clr R17
	xcall int2fp
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall empy32fs
	ldi R16,<L491
	ldi R17,>L491
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall add32f
	xcall fp2int
	sts _level+1,R17
	sts _level,R16
	.dbline 2129
; 			  break;
	xjmp L486
L570:
	.dbline 2131
; 		case 80:
; 			  *(line2 + Volume_Offset) = 0x38;
	ldi R24,56
	lds R30,_line2
	lds R31,_line2+1
	std z+12,R24
	.dbline 2132
; 			  *(line2 + Volume_Offset + 1) = 0x30;
	ldi R24,48
	lds R30,_line2
	lds R31,_line2+1
	std z+13,R24
	.dbline 2133
; 			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
	ldi R16,<L490
	ldi R17,>L490
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	mov R16,R20
	clr R17
	xcall int2fp
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall empy32fs
	ldi R16,<L491
	ldi R17,>L491
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall add32f
	xcall fp2int
	sts _level+1,R17
	sts _level,R16
	.dbline 2134
; 			  break;
	xjmp L486
L571:
	.dbline 2136
; 		case 81:
; 		 	  *(line2 + Volume_Offset) = 0x38;
	ldi R24,56
	lds R30,_line2
	lds R31,_line2+1
	std z+12,R24
	.dbline 2137
; 			  *(line2 + Volume_Offset + 1) = 0x31;
	ldi R24,49
	lds R30,_line2
	lds R31,_line2+1
	std z+13,R24
	.dbline 2138
; 			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
	ldi R16,<L490
	ldi R17,>L490
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	mov R16,R20
	clr R17
	xcall int2fp
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall empy32fs
	ldi R16,<L491
	ldi R17,>L491
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall add32f
	xcall fp2int
	sts _level+1,R17
	sts _level,R16
	.dbline 2139
; 			  break;
	xjmp L486
L572:
	.dbline 2141
; 		case 82:
; 			  *(line2 + Volume_Offset) = 0x38;
	ldi R24,56
	lds R30,_line2
	lds R31,_line2+1
	std z+12,R24
	.dbline 2142
; 			  *(line2 + Volume_Offset + 1) = 0x32;
	ldi R24,50
	lds R30,_line2
	lds R31,_line2+1
	std z+13,R24
	.dbline 2143
; 			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
	ldi R16,<L490
	ldi R17,>L490
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	mov R16,R20
	clr R17
	xcall int2fp
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall empy32fs
	ldi R16,<L491
	ldi R17,>L491
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall add32f
	xcall fp2int
	sts _level+1,R17
	sts _level,R16
	.dbline 2144
; 			  break;
	xjmp L486
L573:
	.dbline 2146
; 		case 83:
; 			  *(line2 + Volume_Offset) = 0x38;
	ldi R24,56
	lds R30,_line2
	lds R31,_line2+1
	std z+12,R24
	.dbline 2147
; 			  *(line2 + Volume_Offset + 1) = 0x33;
	ldi R24,51
	lds R30,_line2
	lds R31,_line2+1
	std z+13,R24
	.dbline 2148
; 			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
	ldi R16,<L490
	ldi R17,>L490
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	mov R16,R20
	clr R17
	xcall int2fp
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall empy32fs
	ldi R16,<L491
	ldi R17,>L491
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall add32f
	xcall fp2int
	sts _level+1,R17
	sts _level,R16
	.dbline 2149
; 			  break;
	xjmp L486
L574:
	.dbline 2151
; 		case 84:
; 		 	  *(line2 + Volume_Offset) = 0x38;
	ldi R24,56
	lds R30,_line2
	lds R31,_line2+1
	std z+12,R24
	.dbline 2152
; 			  *(line2 + Volume_Offset + 1) = 0x34;
	ldi R24,52
	lds R30,_line2
	lds R31,_line2+1
	std z+13,R24
	.dbline 2153
; 			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
	ldi R16,<L490
	ldi R17,>L490
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	mov R16,R20
	clr R17
	xcall int2fp
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall empy32fs
	ldi R16,<L491
	ldi R17,>L491
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall add32f
	xcall fp2int
	sts _level+1,R17
	sts _level,R16
	.dbline 2154
; 			  break;
	xjmp L486
L575:
	.dbline 2156
; 		case 85:
; 			  *(line2 + Volume_Offset) = 0x38;
	ldi R24,56
	lds R30,_line2
	lds R31,_line2+1
	std z+12,R24
	.dbline 2157
; 			  *(line2 + Volume_Offset + 1) = 0x35;
	ldi R24,53
	lds R30,_line2
	lds R31,_line2+1
	std z+13,R24
	.dbline 2158
; 			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
	ldi R16,<L490
	ldi R17,>L490
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	mov R16,R20
	clr R17
	xcall int2fp
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall empy32fs
	ldi R16,<L491
	ldi R17,>L491
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall add32f
	xcall fp2int
	sts _level+1,R17
	sts _level,R16
	.dbline 2159
; 			  break;
	xjmp L486
L576:
	.dbline 2161
; 		case 86:
; 			  *(line2 + Volume_Offset) = 0x38;
	ldi R24,56
	lds R30,_line2
	lds R31,_line2+1
	std z+12,R24
	.dbline 2162
; 			  *(line2 + Volume_Offset + 1) = 0x36;
	ldi R24,54
	lds R30,_line2
	lds R31,_line2+1
	std z+13,R24
	.dbline 2163
; 			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
	ldi R16,<L490
	ldi R17,>L490
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	mov R16,R20
	clr R17
	xcall int2fp
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall empy32fs
	ldi R16,<L491
	ldi R17,>L491
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall add32f
	xcall fp2int
	sts _level+1,R17
	sts _level,R16
	.dbline 2164
; 			  break;
	xjmp L486
L577:
	.dbline 2166
; 		case 87:
; 		 	  *(line2 + Volume_Offset) = 0x38;
	ldi R24,56
	lds R30,_line2
	lds R31,_line2+1
	std z+12,R24
	.dbline 2167
; 			  *(line2 + Volume_Offset + 1) = 0x37;
	ldi R24,55
	lds R30,_line2
	lds R31,_line2+1
	std z+13,R24
	.dbline 2168
; 			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
	ldi R16,<L490
	ldi R17,>L490
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	mov R16,R20
	clr R17
	xcall int2fp
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall empy32fs
	ldi R16,<L491
	ldi R17,>L491
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall add32f
	xcall fp2int
	sts _level+1,R17
	sts _level,R16
	.dbline 2169
; 			  break;
	xjmp L486
L578:
	.dbline 2171
; 		case 88:
; 			  *(line2 + Volume_Offset) = 0x38;
	ldi R24,56
	lds R30,_line2
	lds R31,_line2+1
	std z+12,R24
	.dbline 2172
; 			  *(line2 + Volume_Offset + 1) = 0x38;
	lds R30,_line2
	lds R31,_line2+1
	std z+13,R24
	.dbline 2173
; 			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
	ldi R16,<L490
	ldi R17,>L490
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	mov R16,R20
	clr R17
	xcall int2fp
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall empy32fs
	ldi R16,<L491
	ldi R17,>L491
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall add32f
	xcall fp2int
	sts _level+1,R17
	sts _level,R16
	.dbline 2174
; 			  break;
	xjmp L486
L579:
	.dbline 2176
; 		case 89:
; 			  *(line2 + Volume_Offset) = 0x38;
	ldi R24,56
	lds R30,_line2
	lds R31,_line2+1
	std z+12,R24
	.dbline 2177
; 			  *(line2 + Volume_Offset + 1) = 0x39;
	ldi R24,57
	lds R30,_line2
	lds R31,_line2+1
	std z+13,R24
	.dbline 2178
; 			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
	ldi R16,<L490
	ldi R17,>L490
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	mov R16,R20
	clr R17
	xcall int2fp
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall empy32fs
	ldi R16,<L491
	ldi R17,>L491
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall add32f
	xcall fp2int
	sts _level+1,R17
	sts _level,R16
	.dbline 2179
; 			  break;
	xjmp L486
L580:
	.dbline 2181
; 		case 90:
; 		 	  *(line2 + Volume_Offset) = 0x39;
	ldi R24,57
	lds R30,_line2
	lds R31,_line2+1
	std z+12,R24
	.dbline 2182
; 			  *(line2 + Volume_Offset + 1) = 0x30;
	ldi R24,48
	lds R30,_line2
	lds R31,_line2+1
	std z+13,R24
	.dbline 2183
; 			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
	ldi R16,<L490
	ldi R17,>L490
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	mov R16,R20
	clr R17
	xcall int2fp
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall empy32fs
	ldi R16,<L491
	ldi R17,>L491
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall add32f
	xcall fp2int
	sts _level+1,R17
	sts _level,R16
	.dbline 2184
; 			  break;
	xjmp L486
L581:
	.dbline 2186
; 		case 91:
; 			  *(line2 + Volume_Offset) = 0x39;
	ldi R24,57
	lds R30,_line2
	lds R31,_line2+1
	std z+12,R24
	.dbline 2187
; 			  *(line2 + Volume_Offset + 1) = 0x31;
	ldi R24,49
	lds R30,_line2
	lds R31,_line2+1
	std z+13,R24
	.dbline 2188
; 			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
	ldi R16,<L490
	ldi R17,>L490
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	mov R16,R20
	clr R17
	xcall int2fp
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall empy32fs
	ldi R16,<L491
	ldi R17,>L491
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall add32f
	xcall fp2int
	sts _level+1,R17
	sts _level,R16
	.dbline 2189
; 			  break;
	xjmp L486
L582:
	.dbline 2191
; 		case 92:
; 			  *(line2 + Volume_Offset) = 0x39;
	ldi R24,57
	lds R30,_line2
	lds R31,_line2+1
	std z+12,R24
	.dbline 2192
; 			  *(line2 + Volume_Offset + 1) = 0x32;
	ldi R24,50
	lds R30,_line2
	lds R31,_line2+1
	std z+13,R24
	.dbline 2193
; 			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
	ldi R16,<L490
	ldi R17,>L490
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	mov R16,R20
	clr R17
	xcall int2fp
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall empy32fs
	ldi R16,<L491
	ldi R17,>L491
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall add32f
	xcall fp2int
	sts _level+1,R17
	sts _level,R16
	.dbline 2194
; 			  break;
	xjmp L486
L583:
	.dbline 2196
; 		case 93:
; 		 	  *(line2 + Volume_Offset) = 0x39;
	ldi R24,57
	lds R30,_line2
	lds R31,_line2+1
	std z+12,R24
	.dbline 2197
; 			  *(line2 + Volume_Offset + 1) = 0x33;
	ldi R24,51
	lds R30,_line2
	lds R31,_line2+1
	std z+13,R24
	.dbline 2198
; 			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
	ldi R16,<L490
	ldi R17,>L490
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	mov R16,R20
	clr R17
	xcall int2fp
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall empy32fs
	ldi R16,<L491
	ldi R17,>L491
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall add32f
	xcall fp2int
	sts _level+1,R17
	sts _level,R16
	.dbline 2199
; 			  break;
	xjmp L486
L584:
	.dbline 2201
; 		case 94:
; 			  *(line2 + Volume_Offset) = 0x39;
	ldi R24,57
	lds R30,_line2
	lds R31,_line2+1
	std z+12,R24
	.dbline 2202
; 			  *(line2 + Volume_Offset + 1) = 0x34;
	ldi R24,52
	lds R30,_line2
	lds R31,_line2+1
	std z+13,R24
	.dbline 2203
; 			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
	ldi R16,<L490
	ldi R17,>L490
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	mov R16,R20
	clr R17
	xcall int2fp
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall empy32fs
	ldi R16,<L491
	ldi R17,>L491
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall add32f
	xcall fp2int
	sts _level+1,R17
	sts _level,R16
	.dbline 2204
; 			  break;
	xjmp L486
L585:
	.dbline 2206
; 		case 95:
; 			  *(line2 + Volume_Offset) = 0x39;
	ldi R24,57
	lds R30,_line2
	lds R31,_line2+1
	std z+12,R24
	.dbline 2207
; 			  *(line2 + Volume_Offset + 1) = 0x35;
	ldi R24,53
	lds R30,_line2
	lds R31,_line2+1
	std z+13,R24
	.dbline 2208
; 			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
	ldi R16,<L490
	ldi R17,>L490
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	mov R16,R20
	clr R17
	xcall int2fp
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall empy32fs
	ldi R16,<L491
	ldi R17,>L491
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall add32f
	xcall fp2int
	sts _level+1,R17
	sts _level,R16
	.dbline 2209
; 			  break;
	xjmp L486
L586:
	.dbline 2211
; 		case 96:
; 		 	  *(line2 + Volume_Offset) = 0x39;
	ldi R24,57
	lds R30,_line2
	lds R31,_line2+1
	std z+12,R24
	.dbline 2212
; 			  *(line2 + Volume_Offset + 1) = 0x36;
	ldi R24,54
	lds R30,_line2
	lds R31,_line2+1
	std z+13,R24
	.dbline 2213
; 			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
	ldi R16,<L490
	ldi R17,>L490
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	mov R16,R20
	clr R17
	xcall int2fp
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall empy32fs
	ldi R16,<L491
	ldi R17,>L491
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall add32f
	xcall fp2int
	sts _level+1,R17
	sts _level,R16
	.dbline 2214
; 			  break;
	xjmp L486
L587:
	.dbline 2216
; 		case 97:
; 			  *(line2 + Volume_Offset) = 0x39;
	ldi R24,57
	lds R30,_line2
	lds R31,_line2+1
	std z+12,R24
	.dbline 2217
; 			  *(line2 + Volume_Offset + 1) = 0x37;
	ldi R24,55
	lds R30,_line2
	lds R31,_line2+1
	std z+13,R24
	.dbline 2218
; 			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
	ldi R16,<L490
	ldi R17,>L490
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	mov R16,R20
	clr R17
	xcall int2fp
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall empy32fs
	ldi R16,<L491
	ldi R17,>L491
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall add32f
	xcall fp2int
	sts _level+1,R17
	sts _level,R16
	.dbline 2219
; 			  break;
	xjmp L486
L588:
	.dbline 2221
; 		case 98:
; 			  *(line2 + Volume_Offset) = 0x39;
	ldi R24,57
	lds R30,_line2
	lds R31,_line2+1
	std z+12,R24
	.dbline 2222
; 			  *(line2 + Volume_Offset + 1) = 0x38;
	ldi R24,56
	lds R30,_line2
	lds R31,_line2+1
	std z+13,R24
	.dbline 2223
; 			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
	ldi R16,<L490
	ldi R17,>L490
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	mov R16,R20
	clr R17
	xcall int2fp
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall empy32fs
	ldi R16,<L491
	ldi R17,>L491
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall add32f
	xcall fp2int
	sts _level+1,R17
	sts _level,R16
	.dbline 2224
; 			  break;
	xjmp L486
L589:
	.dbline 2226
; 		case 99:
; 		 	  *(line2 + Volume_Offset) = 0x39;
	ldi R24,57
	lds R30,_line2
	lds R31,_line2+1
	std z+12,R24
	.dbline 2227
; 			  *(line2 + Volume_Offset + 1) = 0x39;
	lds R30,_line2
	lds R31,_line2+1
	std z+13,R24
	.dbline 2228
; 			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
	ldi R16,<L490
	ldi R17,>L490
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	mov R16,R20
	clr R17
	xcall int2fp
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall empy32fs
	ldi R16,<L491
	ldi R17,>L491
	xcall lpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	xcall add32f
	xcall fp2int
	sts _level+1,R17
	sts _level,R16
	.dbline 2229
; 			  break;
	xjmp L486
L485:
	.dbline 2231
; 		default:
; 			  *(line2 + Volume_Offset) = 0x31;
	ldi R24,49
	lds R30,_line2
	lds R31,_line2+1
	std z+12,R24
	.dbline 2232
; 			  *(line2 + Volume_Offset + 1) = 0x30;
	ldi R24,48
	lds R30,_line2
	lds R31,_line2+1
	std z+13,R24
	.dbline 2233
; 			  *(line2 + Volume_Offset + 2) = 0x30;
	lds R30,_line2
	lds R31,_line2+1
	std z+14,R24
	.dbline 2234
; 			  level = 254;			  //-87 level for DSP
	ldi R24,254
	ldi R25,0
	sts _level+1,R25
	sts _level,R24
	.dbline 2235
; 			  }
L486:
	.dbline 2236
; 		}
L483:
	.dbline 2237
	lds R18,_line2
	lds R19,_line2+1
	lds R16,_line3
	lds R17,_line3+1
	xcall _OPTREX_lcd_display
	.dbline 2238
	clr R2
	sts _display,R2
	.dbline 2239
L473:
	.dbline -2
L472:
	xcall pop_gset2
	.dbline 0 ; func end
	ret
	.dbsym r volume_level 20 c
	.dbsym r audio_status 22 c
	.dbend
	.dbfunc e duty_cycle _duty_cycle fV
	.even
_duty_cycle::
	.dbline -1
	.dbline 2243
; 	OPTREX_lcd_display(line3,line2);
; 	display = 0;					// lcd has been refreshed
; 	}
; }
; /************************************************************/
; void duty_cycle(void)
; {
	.dbline 2244
;  if (backlight == 0){
	lds R2,_backlight
	tst R2
	brne L592
	.dbline 2244
	.dbline 2245
;  	if (backlight_counter != backlight_on){
	lds R24,_backlight_counter
	cpi R24,5
	breq L594
	.dbline 2245
	.dbline 2246
; 	   PORTB &= ~0x10;	  	 // allow for the display backlight
	cbi 0x18,4
	.dbline 2247
; 	   backlight = 0;
	clr R2
	sts _backlight,R2
	.dbline 2248
; 	   ++backlight_counter;
	subi R24,255    ; addi 1
	sts _backlight_counter,R24
	.dbline 2249
; 	   }
	xjmp L593
L594:
	.dbline 2250
; 	 else{
	.dbline 2251
; 	   PORTB |= 0x10;	   	 // do not allow for the display backlight
	sbi 0x18,4
	.dbline 2252
; 	   backlight = 1;
	ldi R24,1
	sts _backlight,R24
	.dbline 2253
; 	   backlight_counter = 0;
	clr R2
	sts _backlight_counter,R2
	.dbline 2254
; 	   }
	.dbline 2255
; 	}
	xjmp L593
L592:
	.dbline 2256
;  else {
	.dbline 2257
;  	if (backlight_counter != backlight_off){
	lds R24,_backlight_counter
	cpi R24,5
	breq L596
	.dbline 2257
	.dbline 2258
; 	   PORTB |= 0x10;	// do not allow for the display backlight
	sbi 0x18,4
	.dbline 2259
; 	   backlight = 1;
	ldi R24,1
	sts _backlight,R24
	.dbline 2260
; 	   ++backlight_counter;
	lds R24,_backlight_counter
	subi R24,255    ; addi 1
	sts _backlight_counter,R24
	.dbline 2261
; 	   }
	xjmp L597
L596:
	.dbline 2262
; 	 else{
	.dbline 2263
; 	   PORTB &= ~0x10;	// allow for the display backlight
	cbi 0x18,4
	.dbline 2264
; 	   backlight = 0;
	clr R2
	sts _backlight,R2
	.dbline 2265
; 	   backlight_counter = 0;
	sts _backlight_counter,R2
	.dbline 2266
; 	   }
L597:
	.dbline 2267
L593:
	.dbline -2
L591:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e main _main fV
	.even
_main::
	.dbline -1
	.dbline 2276
; 	}
; }
; /**** THIS IS THE END OF THE AMS4E SPECIFIC SUBROUTINES ******/
; /****************** THE END OF THE SUBROUTINES ***************/
; 
; /*************************************************************/
; /********************* THE MAIN PROGRAM **********************/
; /*************************************************************/
; void main()
; {
	.dbline 2277
; 	 initialization();
	xcall _initialization
	.dbline 2278
; 	 OPTREX_lcd_display(line1,line2);
	lds R18,_line2
	lds R19,_line2+1
	lds R16,_line1
	lds R17,_line1+1
	xcall _OPTREX_lcd_display
	.dbline 2280
; 	 
; 	 wait_ms(500);					 // opening window delay
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 2281
; 	 wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 2285
; 	 		
; 	 //sprintf(line1,"AUDIO     VOLUME");
; 	 //sprintf(line2," D1         0   ");
; 	 line1 = av_line1; 			  // let line1 of display be Audio Volume
	lds R2,_av_line1
	lds R3,_av_line1+1
	sts _line1+1,R3
	sts _line1,R2
	.dbline 2286
; 	 line2 = av_line2;			  // let line2 of display be D1 0
	lds R2,_av_line2
	lds R3,_av_line2+1
	sts _line2+1,R3
	sts _line2,R2
	.dbline 2288
; 	 
; 	 OPTREX_lcd_display(line3,line2);
	lds R18,_line2
	lds R19,_line2+1
	lds R16,_line3
	lds R17,_line3+1
	xcall _OPTREX_lcd_display
	xjmp L600
L599:
	.dbline 2291
	.dbline 2293
	wdr
	.dbline 2297
	xcall _duty_cycle
	.dbline 2298
	xcall _READ_ENCODER1
	sts _encoder1_data,R16
	.dbline 2299
	xcall _READ_ENCODER2
	sts _encoder2_data,R16
	.dbline 2300
	lds R16,_encoder1_data
	xcall _TRANSLATE_ENCODER1
	.dbline 2301
	xcall _DEBOUNCE_ENCODER1
	.dbline 2302
	lds R16,_encoder2_data
	xcall _TRANSLATE_ENCODER2
	.dbline 2303
	xcall _DEBOUNCE_ENCODER2
	.dbline 2304
	lds R16,_encoder1_data
	xcall _TRANSLATE_SHAFT_ENCODER1
	.dbline 2305
	lds R16,_encoder2_data
	xcall _TRANSLATE_SHAFT_ENCODER2
	.dbline 2306
	lds R16,_shaft_encoder1
	xcall _PROCESS_SHAFT_ENCODER1
	.dbline 2307
	lds R16,_shaft_encoder2
	xcall _PROCESS_SHAFT_ENCODER2_LARGE
	.dbline 2308
	lds R16,_shaft_encoder2
	xcall _PROCESS_SHAFT_ENCODER2_FINE
	.dbline 2310
	wdr
	.dbline 2312
	lds R16,_audio
	xcall _audio_update
	sts _audio,R16
	.dbline 2313
	lds R16,_volume
	xcall _volume_update
	sts _volume,R16
	.dbline 2314
	mov R18,R16
	lds R16,_audio
	xcall _update_display
	.dbline 2318
	xcall _UART0_com_check
	.dbline 2319
	lds R18,_volume
	lds R16,_audio
	xcall _UART0_setup
	.dbline 2320
	xcall _UART0_transmit_counter
	.dbline 2321
	xcall _UART0_receive
	sts _uart_data0,R16
	.dbline 2322
	xcall _UART0_translate
	sts _uart_valid0,R16
	.dbline 2328
	xcall _UART1_transmit_counter
	.dbline 2331
L600:
	.dbline 2290
	xjmp L599
X95:
	.dbline -2
L598:
	.dbline 0 ; func end
	ret
	.dbend
	.area bss(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\working\ams4e.c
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
	.area lit(rom, con, rel)
L491:
	.word 0x0,0x0
L490:
	.word 0x3333,0x4023
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\working\ams4e.c
L6:
	.blkb 17
	.area idata
	.byte 32,32,32,32,32,32,32,'P,'C,'M,32,32,32,32,32,32
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\working\ams4e.c
L5:
	.blkb 5
	.area idata
	.byte 32,32,32,32,0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\working\ams4e.c
L4:
	.blkb 17
	.area idata
	.byte 32,'D,49,32,32,32,32,'V,'O,'L,61,32,51,48,32,32
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\working\ams4e.c
L3:
	.blkb 17
	.area idata
	.byte 'A,'U,'D,'I,'O,32,32,32,32,32,'V,'O,'L,'U,'M,'E
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\working\ams4e.c
L2:
	.blkb 17
	.area idata
	.byte 'A,'M,'S,52,32,'D,'O,'L,'B,'Y,32,'V,50,46,48,48
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\working\ams4e.c
L1:
	.blkb 17
	.area idata
	.byte 'W,'A,'R,'D,'B,'E,'C,'K,32,'S,'Y,'S,'T,'E,'M,'S
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\working\ams4e.c
