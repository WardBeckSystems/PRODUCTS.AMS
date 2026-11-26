	.module ams4e.c
	.area data(ram, con, rel)
_encoder_state1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\BootTestFile\ams4e.c
	.dbsym e encoder_state1 _encoder_state1 c
_encoder_state2_large::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\BootTestFile\ams4e.c
	.dbsym e encoder_state2_large _encoder_state2_large c
_encoder_state2_fine::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\BootTestFile\ams4e.c
	.dbsym e encoder_state2_fine _encoder_state2_fine c
_counter::
	.blkb 1
	.area idata
	.byte 254
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\BootTestFile\ams4e.c
	.dbsym e counter _counter c
_LARGE_change::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\BootTestFile\ams4e.c
	.dbsym e LARGE_change _LARGE_change c
_FINE_change::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\BootTestFile\ams4e.c
	.dbsym e FINE_change _FINE_change c
_FINE_counter::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\BootTestFile\ams4e.c
	.dbsym e FINE_counter _FINE_counter c
_uart_received0::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\BootTestFile\ams4e.c
	.dbsym e uart_received0 _uart_received0 c
_buffer_free0::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\BootTestFile\ams4e.c
	.dbsym e buffer_free0 _buffer_free0 c
_uart_byte1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\BootTestFile\ams4e.c
	.dbsym e uart_byte1 _uart_byte1 c
_buffer_free1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\BootTestFile\ams4e.c
	.dbsym e buffer_free1 _buffer_free1 c
_uart_received1::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\BootTestFile\ams4e.c
	.dbsym e uart_received1 _uart_received1 c
_uart_byte2::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\BootTestFile\ams4e.c
	.dbsym e uart_byte2 _uart_byte2 c
_audio::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\BootTestFile\ams4e.c
	.dbsym e audio _audio c
_volume::
	.blkb 1
	.area idata
	.byte 30
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\BootTestFile\ams4e.c
	.dbsym e volume _volume c
_level::
	.blkb 2
	.area idata
	.word 76
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\BootTestFile\ams4e.c
	.dbsym e level _level I
_backlight::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\BootTestFile\ams4e.c
	.dbsym e backlight _backlight c
_analog::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\BootTestFile\ams4e.c
	.dbsym e analog _analog c
_digital::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\BootTestFile\ams4e.c
	.dbsym e digital _digital c
_embedded::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\BootTestFile\ams4e.c
	.dbsym e embedded _embedded c
_mute::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\BootTestFile\ams4e.c
	.dbsym e mute _mute c
_screen::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\BootTestFile\ams4e.c
	.dbsym e screen _screen c
_PCM::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\BootTestFile\ams4e.c
	.dbsym e PCM _PCM c
_NO_LOCK::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\BootTestFile\ams4e.c
	.dbsym e NO_LOCK _NO_LOCK c
_line1::
	.blkw 1
	.area idata
	.word L1
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\BootTestFile\ams4e.c
	.dbsym e line1 _line1 pc
_line2::
	.blkw 1
	.area idata
	.word L2
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\BootTestFile\ams4e.c
	.dbsym e line2 _line2 pc
_av_line1::
	.blkw 1
	.area idata
	.word L3
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\BootTestFile\ams4e.c
	.dbsym e av_line1 _av_line1 pc
_av_line2::
	.blkw 1
	.area idata
	.word L4
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\BootTestFile\ams4e.c
	.dbsym e av_line2 _av_line2 pc
_temp::
	.blkw 1
	.area idata
	.word L5
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\BootTestFile\ams4e.c
	.dbsym e temp _temp pc
_line3::
	.blkw 1
	.area idata
	.word L6
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\BootTestFile\ams4e.c
	.dbsym e line3 _line3 pc
	.area text(rom, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\BootTestFile\ams4e.c
	.dbfunc e wait_ms _wait_ms fV
;              i -> R20,R21
;           time -> R16,R17
	.even
_wait_ms::
	xcall push_gset1
	.dbline -1
	.dbline 143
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
; unsigned char data;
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
	.dbline 146
; 	int i;
; 	
; 	while(time){
	.dbline 147
; 	 		  for(i=0;i<100;i++)
	clr R20
	clr R21
L11:
	.dbline 148
	wdr
L12:
	.dbline 147
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 147
	cpi R20,100
	ldi R30,0
	cpc R21,R30
	brlt L11
	.dbline 150
	subi R16,1
	sbci R17,0
	.dbline 151
L9:
	.dbline 146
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
	.dbline 156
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
	.dbline 159
; 	int i;
; 	
; 	while(time){
	.dbline 160
; 	 		  for(i=0;i<=1;i++)
	clr R20
	clr R21
L19:
	.dbline 161
	wdr
L20:
	.dbline 160
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 160
	ldi R24,1
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brge L19
	.dbline 163
	subi R16,1
	sbci R17,0
	.dbline 164
L17:
	.dbline 159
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
	.dbline 169
; 			  	  WDR();		  // this loop equals one us
; 	 		  
; 			  --time;
; 			  }
; 			  
; }	 		
; /****************************************************************/
; void initialization(void)
; {
	.dbline 173
; 	 //call this routine to initialise all peripherals
; 	 //stop errant interrupts until set up
;  	 
; 	 CLI(); 	   			  //disable all interrupts
	cli
	.dbline 174
;  	 XDIV  = 0x00; 			  //xtal divider
	clr R2
	out 0x3c,R2
	.dbline 175
;  	 XMCRA = 0x00; 			  //external memory
	sts 109,R2
	.dbline 176
;  	 port_init();
	xcall _port_init
	.dbline 177
;  	 watchdog_init();
	xcall _watchdog_init
	.dbline 178
;  	 uart0_init();
	xcall _uart0_init
	.dbline 179
;  	 uart1_init();
	xcall _uart1_init
	.dbline 181
; 
;  	 MCUCR = 0x00;
	clr R2
	out 0x35,R2
	.dbline 182
; 	 MCUCSR = 0x00;	 		  //JTAG enabled
	out 0x34,R2
	.dbline 183
; 	 EICRA = 0x00; 	 		  //extended ext ints
	sts 106,R2
	.dbline 184
;  	 EICRB = 0x00; 	 		  //extended ext ints
	out 0x3a,R2
	.dbline 185
;  	 EIMSK = 0x00;
	out 0x39,R2
	.dbline 186
;  	 TIMSK = 0x00; 			  //timer interrupt sources
	out 0x37,R2
	.dbline 187
;  	 ETIMSK = 0x00; 		  //extended timer interrupt sources
	sts 125,R2
	.dbline 188
;  	 SEI();   				  //re-enable interrupts
	sei
	.dbline 192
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
	.dbline 200
; 	 
; 	 // now the OPTREX is initialized
; 	 
; }
; /****************************************************************/
; 
; void port_init(void)
; {
	.dbline 202
; 
;  PORTA = 0xFF;
	ldi R24,255
	out 0x1b,R24
	.dbline 203
;  DDRA  = 0x00;		//ALL OUTPUTS
	clr R2
	out 0x1a,R2
	.dbline 204
;  PORTB = 0xFF;
	out 0x18,R24
	.dbline 205
;  DDRB  = 0xFF;		//ALL INPUTS
	out 0x17,R24
	.dbline 206
;  PORTC = 0xFF; 		//m103 output only
	out 0x15,R24
	.dbline 207
;  DDRC  = 0x00;
	out 0x14,R2
	.dbline 208
;  PORTD = 0xFF;		
	out 0x12,R24
	.dbline 209
;  DDRD  = 0x04;		//RX0 is bit 2
	ldi R24,4
	out 0x11,R24
	.dbline 210
;  PORTE = 0xFF;
	ldi R24,255
	out 0x3,R24
	.dbline 211
;  DDRE  = 0x01;		//RX1 is bit 0
	ldi R24,1
	out 0x2,R24
	.dbline 212
;  PORTF = 0xFF;
	ldi R24,255
	sts 98,R24
	.dbline 213
;  DDRF  = 0xFF;
	sts 97,R24
	.dbline 214
;  PORTG = 0x1F;
	ldi R24,31
	sts 101,R24
	.dbline 215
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
	.dbline 224
;  
; }
; 
; /****************************************************************/
; //Watchdog initialisation
; // prescale: 16K cycles
; 
; void watchdog_init(void)
; {
	.dbline 225
;  	 WDR(); 				//this prevents a timeout on enabling
	wdr
	.dbline 226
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
	.dbline 236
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
	.dbline 237
;  UCSR0B = 0x00; //disable while setting baud rate
	clr R2
	out 0xa,R2
	.dbline 238
;  UCSR0A = 0x00;
	out 0xb,R2
	.dbline 239
;  UCSR0C = 0x06;
	ldi R24,6
	sts 149,R24
	.dbline 240
;  UBRR0L = 0x1F; //set baud rate lo
	ldi R24,31
	out 0x9,R24
	.dbline 241
;  UBRR0H = 0x00; //set baud rate hi
	sts 144,R2
	.dbline 242
;  UCSR0B = 0x18;
	ldi R24,24
	out 0xa,R24
	.dbline 244
; 
;  PORTF |= 0x08; //set U2 to be TX
	lds R24,98
	ori R24,8
	sts 98,R24
	.dbline 245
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
	.dbline 257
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
	.dbline 258
;  UCSR1B = 0x00; //disable while setting baud rate
	clr R2
	sts 154,R2
	.dbline 259
;  UCSR1A = 0x00;
	sts 155,R2
	.dbline 260
;  UCSR1C = 0x06;
	ldi R24,6
	sts 157,R24
	.dbline 261
;  UBRR1L = 0x1F; //set baud rate lo
	ldi R24,31
	sts 153,R24
	.dbline 262
;  UBRR1H = 0x00; //set baud rate hi
	sts 152,R2
	.dbline 263
;  UCSR1B = 0x18;
	ldi R24,24
	sts 154,R24
	.dbline 265
;  
;  PORTF |= 0x02; //set U4 to be TX
	lds R24,98
	ori R24,2
	sts 98,R24
	.dbline 266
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
	.dbline 271
;  
; }
; /****************************************************************/
; void OPTREX_lcd_initialization(void)
; {
	.dbline 272
; 	 DDRA  = 0x00;		//ALL OUTPUTS
	clr R2
	out 0x1a,R2
	.dbline 274
; 	 //DDRA  = 0xFF;		//ALL OUTPUTS
; 	 PORTB &= ~0x10;	// allow for the display backlight
	cbi 0x18,4
	.dbline 277
; 	 
;  	 // wait 15 ms
; 	 wait_ms(25);
	ldi R16,25
	ldi R17,0
	xcall _wait_ms
	.dbline 279
; 	 // Function set command RS=0, R/W=0, data=001110xx
; 	 OPTREX_lcd_write_init(0x38);	 //DL=1, N=1, F=0
	ldi R16,56
	xcall _OPTREX_lcd_write_init
	.dbline 281
; 	 // wait 4.1 ms
; 	 wait_ms(25);
	ldi R16,25
	ldi R17,0
	xcall _wait_ms
	.dbline 283
; 	 // Function set command RS=0, R/W=0, data=001110xx
; 	 OPTREX_lcd_write_init(0x38);	 //DL=1, N=1, F=0
	ldi R16,56
	xcall _OPTREX_lcd_write_init
	.dbline 285
; 	 // wait 100us
; 	 wait_ms(25);
	ldi R16,25
	ldi R17,0
	xcall _wait_ms
	.dbline 287
; 	 // Function set command RS=0, R/W=0, data=001110xx
; 	 OPTREX_lcd_write_init(0x38); 	 //DL=1, N=1, F=0
	ldi R16,56
	xcall _OPTREX_lcd_write_init
	.dbline 288
; 	 OPTREX_lcd_write_address(0x38);	 //DL=1, N=1, F=0
	ldi R16,56
	xcall _OPTREX_lcd_write_address
	.dbline 289
; 	 OPTREX_lcd_write_address(0x08);	 //display off
	ldi R16,8
	xcall _OPTREX_lcd_write_address
	.dbline 290
; 	 OPTREX_lcd_write_address(0x01);	 //clear display
	ldi R16,1
	xcall _OPTREX_lcd_write_address
	.dbline 291
; 	 OPTREX_lcd_write_address(0x06);	 //increment address and shift cursor to right as writing to RAM
	ldi R16,6
	xcall _OPTREX_lcd_write_address
	.dbline 292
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
	.dbline 300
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
	.dbline 303
	.dbline 304
	movw R30,R22
	ldd R16,z+0
	xcall _OPTREX_lcd_write_data
	.dbline 305
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 306
L31:
	.dbline 303
; 	// insert lcd_display here
; 	 
; 	 while (*data1) {
	movw R30,R22
	ldd R2,z+0
	tst R2
	brne L30
	.dbline 308
; 	 	 OPTREX_lcd_write_data(*data1);			  //write to DD RAM
; 		 ++data1;
; 		 }
; 		 
; 	 OPTREX_lcd_write_address(0xC0);				  //set cursor to 2nd line
	ldi R16,192
	xcall _OPTREX_lcd_write_address
	xjmp L34
L33:
	.dbline 310
	.dbline 311
	movw R30,R20
	ldd R16,z+0
	xcall _OPTREX_lcd_write_data
	.dbline 312
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 313
L34:
	.dbline 310
; 	 	 
; 	 while (*data2){
	movw R30,R20
	ldd R2,z+0
	tst R2
	brne L33
	.dbline 315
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
	.dbline 320
; }
; 	 
; /***************************************************************/
; void OPTREX_lcd_write_init(unsigned char data)
; {
	.dbline 323
;  // cannot check BF in this command
;  
;  	 PORTB = 0x00;	   // RS=0, R/W=0
	clr R2
	out 0x18,R2
	.dbline 325
; 	 
; 	 PORTA = data;	   //PORTA = data for lcd
	out 0x1b,R16
	.dbline 326
; 	 PORTB = 0x20;	   // E=1
	ldi R24,32
	out 0x18,R24
	.dbline 328
; 	 
; 	 _NOP();
	nop
	.dbline 329
; 	 _NOP();
	nop
	.dbline 331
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
	.dbline 335
; }
; /***************************************************************/
; void OPTREX_lcd_write_address(unsigned char data)
; {
	.dbline 336
;  	 BusyFlag = OPTREX_busy_check();
	xcall _OPTREX_busy_check
	sts _BusyFlag,R16
	xjmp L39
L38:
	.dbline 338
	.dbline 339
	wdr
	.dbline 340
	xcall _OPTREX_busy_check
	sts _BusyFlag,R16
	.dbline 341
L39:
	.dbline 338
; 	 
; 	 while (BusyFlag == 1){
	lds R24,_BusyFlag
	cpi R24,1
	breq L38
	.dbline 343
; 	 	   WDR();
; 		   BusyFlag = OPTREX_busy_check();
; 		   }
; 		   	 
; 	 PORTB = 0x00;	   // RS=0, R/W=0
	clr R2
	out 0x18,R2
	.dbline 345
; 	 
; 	 PORTA = data;	   //PORTA = data for lcd
	out 0x1b,R20
	.dbline 347
; 	 
; 	 PORTB = 0x20;	   // E=1
	ldi R24,32
	out 0x18,R24
	.dbline 348
; 	 _NOP();
	nop
	.dbline 349
; 	 _NOP();
	nop
	.dbline 350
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
	.dbline 355
; 	    
; }
; /***************************************************************/
; void OPTREX_lcd_write_data(unsigned char data)
; {
	.dbline 356
;  	 BusyFlag = OPTREX_busy_check();
	xcall _OPTREX_busy_check
	sts _BusyFlag,R16
	xjmp L43
L42:
	.dbline 358
	.dbline 359
	wdr
	.dbline 360
	xcall _OPTREX_busy_check
	sts _BusyFlag,R16
	.dbline 361
L43:
	.dbline 358
	lds R24,_BusyFlag
	cpi R24,1
	breq L42
	.dbline 363
	tst R24
	brne L45
	.dbline 363
	.dbline 364
	ldi R24,128
	out 0x18,R24
	.dbline 366
	out 0x1b,R20
	.dbline 368
	ldi R24,160
	out 0x18,R24
	.dbline 369
	nop
	.dbline 370
	nop
	.dbline 371
	ldi R24,128
	out 0x18,R24
	.dbline 373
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
	.dbline 379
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
	.dbline 382
;  unsigned char data;
;  
;  	 PORTB = 0x40;	   // RS=0, R/W=1
	ldi R24,64
	out 0x18,R24
	.dbline 383
; 	 PORTB = 0x60;	   // E=1
	ldi R24,96
	out 0x18,R24
	.dbline 385
; 	 
; 	 data = PINA;	   // PINA = data from lcd
	in R16,0x19
	.dbline 387
; 	 
; 	 PORTB = 0x40;	   // E=0
	ldi R24,64
	out 0x18,R24
	.dbline 389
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
	.dbline 393
; }
; /***************************************************************/
; unsigned char OPTREX_busy_check(void)
; {
	.dbline 396
;  unsigned char i, BF;
;  
;  	 DDRA = 0x00;		  // for pinA,7
	clr R2
	out 0x1a,R2
	.dbline 398
; 	 
; 	 PORTB = 0x40;	   	   // RS=0, R/W=1
	ldi R24,64
	out 0x18,R24
	.dbline 399
; 	 PORTB = 0x60;	   	   // E=1
	ldi R24,96
	out 0x18,R24
	.dbline 401
; 
; 	 _NOP();
	nop
	.dbline 402
; 	 _NOP();
	nop
	.dbline 403
; 	 i = PINA;		   	   // PINA = data from lcd including BF
	in R16,0x19
	.dbline 405
; 	 
; 	 PORTB = 0x40;	   	   // E=0
	ldi R24,64
	out 0x18,R24
	.dbline 407
; 	 
; 	 if ((i & 0x80) == 0)
	sbrc R16,7
	rjmp L49
	.dbline 408
; 	 	   BF = 0;
	clr R16
	xjmp L50
L49:
	.dbline 410
; 	 else
; 	 	   BF = 1;
	ldi R16,1
L50:
	.dbline 412
; 
; 	 DDRA = 0xFF;  	   	 //portA = outputs
	ldi R24,255
	out 0x1a,R24
	.dbline 414
; 	 
;  return BF;
	.dbline -2
L48:
	.dbline 0 ; func end
	ret
	.dbsym r BF 16 c
	.dbsym r i 16 c
	.dbend
	.dbfunc e UART0_receive _UART0_receive fc
;          dummy -> R18
;              i -> R16
	.even
_UART0_receive::
	.dbline -1
	.dbline 420
; }
; /*** THIS IS THE END OF THE OPTREX LCD DISPLAY SUBROUTINES ******/
; 
; /****************************************************************/
; unsigned char UART0_receive(void)
; {
	.dbline 426
;  unsigned char i;
;  unsigned char dummy;
;  
; 	/* wait for data to be recieved */
; 	//while (! (UCSR0A & (1<<RXC0)))
; 	if ((UCSR0A & 0x80) != 0){	//RXC0 is bit 7
	sbis 0xb,7
	rjmp L52
	.dbline 426
	.dbline 428
; 		/* get and return received data from buffer */
; 		if ((UCSR0A & 0x1C) == 0){ //Checking for Parity, Framing and Buffer Errors
	in R24,0xb
	andi R24,28
	brne L54
	.dbline 428
	.dbline 429
; 		   i = UDR0;
	in R16,0xc
	.dbline 430
; 		   uart_received0 = 1;
	ldi R24,1
	sts _uart_received0,R24
	.dbline 431
; 		   }
	xjmp L55
L54:
	.dbline 433
; 		else
; 			dummy = UDR0;
	in R18,0xc
L55:
	.dbline 434
; 	}
L52:
	.dbline 435
;  return i;
	.dbline -2
L51:
	.dbline 0 ; func end
	ret
	.dbsym r dummy 18 c
	.dbsym r i 16 c
	.dbend
	.dbfunc e main _main fV
	.even
_main::
	.dbline -1
	.dbline 441
; }
; /*************************************************************/
; /********************* THE MAIN PROGRAM **********************/
; /*************************************************************/
; void main()
; {
	.dbline 443
; 	 
; 	 initialization();
	xcall _initialization
	.dbline 444
; 	 OPTREX_lcd_display(line1,line2);
	lds R18,_line2
	lds R19,_line2+1
	lds R16,_line1
	lds R17,_line1+1
	xcall _OPTREX_lcd_display
	.dbline 446
; 	 
; 	 wait_ms(500);					 // opening window delay
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 447
; 	 wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 451
; 	 		
; 	 //sprintf(line1,"AUDIO     VOLUME");
; 	 //sprintf(line2," D1         0   ");
; 	 line1 = av_line1; 			  // let line1 of display be Audio Volume
	lds R2,_av_line1
	lds R3,_av_line1+1
	sts _line1+1,R3
	sts _line1,R2
	.dbline 452
; 	 line2 = av_line2;			  // let line2 of display be D1 0
	lds R2,_av_line2
	lds R3,_av_line2+1
	sts _line2+1,R3
	sts _line2,R2
	.dbline 454
; 	 
; 	 OPTREX_lcd_display(line3,line2);
	lds R18,_line2
	lds R19,_line2+1
	lds R16,_line3
	lds R17,_line3+1
	xcall _OPTREX_lcd_display
	xjmp L58
L57:
	.dbline 457
; 	  
; 	 while(1)
; 	 		{		  //this is the program
	.dbline 459
; 
; 		  	WDR();				   			 //this prevents a timeout
	wdr
	.dbline 460
; 			data = UART0_receive();
	xcall _UART0_receive
	sts _data,R16
	.dbline 461
; 			if (data == 0x50)
	cpi R16,80
	brne L60
	.dbline 462
; 			   asm("jmp 0x1E000");
	jmp 0x1E000
L60:
	.dbline 464
L58:
	.dbline 456
	xjmp L57
X2:
	.dbline -2
L56:
	.dbline 0 ; func end
	ret
	.dbend
	.area bss(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\BootTestFile\ams4e.c
_data::
	.blkb 1
	.dbsym e data _data c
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
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\BootTestFile\ams4e.c
L6:
	.blkb 17
	.area idata
	.byte 32,32,32,32,32,32,32,'P,'C,'M,32,32,32,32,32,32
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\BootTestFile\ams4e.c
L5:
	.blkb 5
	.area idata
	.byte 32,32,32,32,0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\BootTestFile\ams4e.c
L4:
	.blkb 17
	.area idata
	.byte 32,'D,49,32,32,32,32,'V,'O,'L,61,32,51,48,32,32
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\BootTestFile\ams4e.c
L3:
	.blkb 17
	.area idata
	.byte 'A,'U,'D,'I,'O,32,32,32,32,32,'V,'O,'L,'U,'M,'E
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\BootTestFile\ams4e.c
L2:
	.blkb 17
	.area idata
	.byte 'A,'M,'S,52,32,'D,'O,'L,'B,'Y,32,'V,50,46,48,48
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\BootTestFile\ams4e.c
L1:
	.blkb 17
	.area idata
	.byte 'W,'A,'R,'D,'B,'E,'C,'K,32,'S,'Y,'S,'T,'E,'M,'S
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Ams4e-1\BootTestFile\ams4e.c
