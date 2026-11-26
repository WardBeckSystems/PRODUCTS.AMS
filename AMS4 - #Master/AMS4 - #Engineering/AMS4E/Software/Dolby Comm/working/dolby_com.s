	.module dolby_com.c
	.area data(ram, con, rel)
_encoder_action1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\DOLBYC~1\working\dolby_com.c
	.dbsym e encoder_action1 _encoder_action1 C
_encoder_action2::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\DOLBYC~1\working\dolby_com.c
	.dbsym e encoder_action2 _encoder_action2 C
_encoder_state1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\DOLBYC~1\working\dolby_com.c
	.dbsym e encoder_state1 _encoder_state1 c
_encoder_state2::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\DOLBYC~1\working\dolby_com.c
	.dbsym e encoder_state2 _encoder_state2 c
_backlight::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\DOLBYC~1\working\dolby_com.c
	.dbsym e backlight _backlight c
_buffer_free0::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\DOLBYC~1\working\dolby_com.c
	.dbsym e buffer_free0 _buffer_free0 c
_uart_received0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\DOLBYC~1\working\dolby_com.c
	.dbsym e uart_received0 _uart_received0 c
_uart0_count::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\DOLBYC~1\working\dolby_com.c
	.dbsym e uart0_count _uart0_count c
_uart_valid0::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\DOLBYC~1\working\dolby_com.c
	.dbsym e uart_valid0 _uart_valid0 c
_uart_byte1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\DOLBYC~1\working\dolby_com.c
	.dbsym e uart_byte1 _uart_byte1 c
_com_counter0::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\DOLBYC~1\working\dolby_com.c
	.dbsym e com_counter0 _com_counter0 i
_transmit_counter0::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\DOLBYC~1\working\dolby_com.c
	.dbsym e transmit_counter0 _transmit_counter0 i
_MODE::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\DOLBYC~1\working\dolby_com.c
	.dbsym e MODE _MODE c
_offset::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\DOLBYC~1\working\dolby_com.c
	.dbsym e offset _offset c
_uart0_stx_received::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\DOLBYC~1\working\dolby_com.c
	.dbsym e uart0_stx_received _uart0_stx_received c
_message_block::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\DOLBYC~1\working\dolby_com.c
	.dbsym e message_block _message_block c
_data_count::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\DOLBYC~1\working\dolby_com.c
	.dbsym e data_count _data_count c
_receive_in::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\DOLBYC~1\working\dolby_com.c
	.dbsym e receive_in _receive_in c
_buffer_in::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\DOLBYC~1\working\dolby_com.c
	.dbsym e buffer_in _buffer_in c
_buffer_out::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\DOLBYC~1\working\dolby_com.c
	.dbsym e buffer_out _buffer_out c
_line1::
	.blkw 1
	.area idata
	.word L1
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\DOLBYC~1\working\dolby_com.c
	.dbsym e line1 _line1 pc
_line2::
	.blkw 1
	.area idata
	.word L2
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\DOLBYC~1\working\dolby_com.c
	.dbsym e line2 _line2 pc
_av_line2::
	.blkw 1
	.area idata
	.word L3
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\DOLBYC~1\working\dolby_com.c
	.dbsym e av_line2 _av_line2 pc
_av_line1::
	.blkw 1
	.area idata
	.word L4
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\DOLBYC~1\working\dolby_com.c
	.dbsym e av_line1 _av_line1 pc
	.area text(rom, con, rel)
	.dbfile H:\ams4e\Software\DOLBYC~1\working\dolby_com.c
	.dbfunc e wait_ms _wait_ms fV
;              i -> R20,R21
;           time -> R16,R17
	.even
_wait_ms::
	xcall push_gset1
	.dbline -1
	.dbline 168
; //ICC-AVR application builder : 03/08/2004 10:41:39 AM
; // Target : M128
; // Crystal: 4.9152Mhz
; 
; // This interface is using the SMPTE RP-113, RP-138
; // Also uses the Dolby OEM Implementation Guide
; 
; #include <iom128v.h>
; #include <macros.h>
; 
; /*******************************************************************/
; /*	These are declarations of Constants 			   			   */
; /*******************************************************************/
; /* number of characters per line in display 16 CHARACTERS PLUS NULL*/
; 
; #define N 	 				 17	   
; #define RECEIVE_BUFFER		 25
; #define DATA_BUFFER			 25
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
; #define backlight_on	   5
; #define backlight_off	   5
; #define SWITCH1_DEBOUNCE   255
; #define SWITCH2_DEBOUNCE   255
; #define ENCODER_MAX		   254
; #define ENCODER_COUNTER	   20
; //#define Communication_Counter 3000
; #define Communication_Counter 8000
; #define Transmit_Counter	  500
; //#define Transmit_Counter1	  250
; #define Transmit_Counter1	  25
; #define Audio_Level_Offset 0
; #define Audio_Level_Step   2.55
; #define UP				   1
; #define DOWN			   2
; #define YES				   1
; #define NO 				   0
; 
; /* parameters for communicationing with Dolby Card */
; 
; #define CAT_ADDRESS_H		 0x82
; #define CAT_ADDRESS_L		 0x80
; #define POLL_ADDRESS_H		 0x82
; #define POLL_ADDRESS_L		 0x81
; 
; #define BREAK				 0xFB  
; #define STX					 0x02
; #define ESC					 0x03
; #define ACK					 0x04
; #define	NAK					 0x05
; #define BSY					 0x06
; #define RST					 0x07
; #define SVC					 0x08
; #define TEN					 0x09
; 
; #define MESSAGE_LENGTH		 0x02
; 
; #define DECODER_STATUS		 0x72
; 
; #define BITSTREAM_FORMAT	 0x00
; #define BITSTREAM_STATUS	 0x01
; 
; /*******************************************************************/
; /*	These are declarations of Variables		   	   				   */
; /*******************************************************************/
; unsigned int switch1, switch2;	  	  		// these hold the status of the encoder switches
; unsigned char encoder1_data, encoder2_data;	// these hold the status of all encoder I/O
; unsigned char shaft_encoder1, shaft_encoder2;  // these hold the status of the encoder shaft
; signed char encoder_action1=0, encoder_action2=0; // these hold the appropriate action as a result of the shaft encoder
; unsigned char BusyFlag;		   	  // holds the data pertaining to the LCD busy flag
; unsigned char encoder_state1=0, encoder_state2=0;
; unsigned char backlight=0, backlight_counter;
; unsigned char buffer_free0=1, uart_received0=0, uart0_count=0;
; unsigned char DATA_BYTE, uart_tx_data0, uart_valid0=1, uart_byte1=0, uart_data0;
; signed char checksum;
; unsigned int com_counter0=0, transmit_counter0=0;
; 
; unsigned char release1, switch1_counter;
; unsigned char release2, switch2_counter;
; 
; unsigned char MODE = 0, offset=0, uart0_stx_received = 0, message_block=0;
; 
; unsigned char uart0_rx_buffer[RECEIVE_BUFFER], data_count = 0;
; unsigned char receive_in=0;
; //unsigned char DATAOUT[DATA_BUFFER], data_count=0;
; unsigned char buffer_in=0, buffer_out=0;
; //unsigned char COLLECT_DATA = NO;
; 
; char *line1 = "WARDBECK SYSTEMS";
; char *line2 = "DOLBY COMM V1.00";
; char *av_line2 = "                ";
; char *av_line1 = "COMM RESPONSE = ";	 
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
; unsigned char UART0_receive(void);
; void UART0_flush(void);
; unsigned char UART0_translate(void);
; void UART0_com_check(void);
; void UART0_setup(void);
; void UART0_MODE0_setup(void);
; void UART0_MODE1_setup(void);
; void UART0_MODE2_setup(unsigned char keyword, unsigned char parameter);
; void UART0_MODE3_setup(void);
; void UART0_MODE4_setup(unsigned char keyword, unsigned char parameter);
; void UART0_trasmit_counter(void);
; 
; void UART1_buffer(void);
; 
; // these are the subroutines pertaining to the ENCODERS
; 
; unsigned char READ_ENCODER1(void);
; unsigned char READ_ENCODER2(void);
; void PROCESS_SHAFT_ENCODER1(unsigned char shaft);
; void PROCESS_SHAFT_ENCODER2(unsigned char shaft);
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
	xjmp L7
L6:
	.dbline 171
; 	int i;
; 	
; 	while(time){
	.dbline 172
; 	 		  for(i=0;i<100;i++)
	clr R20
	clr R21
L9:
	.dbline 173
	wdr
L10:
	.dbline 172
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 172
	cpi R20,100
	ldi R30,0
	cpc R21,R30
	brlt L9
	.dbline 175
	subi R16,1
	sbci R17,0
	.dbline 176
L7:
	.dbline 171
	cpi R16,0
	cpc R16,R17
	brne L6
X0:
	.dbline -2
L5:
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
	.dbline 181
; 			  	  WDR();		  // this loop equals one ms
; 	 		  
; 			  --time;
; 			  }
; 			  
; }	 
; /*************************************************************/
; void wait_us(int time)
; {
	xjmp L15
L14:
	.dbline 184
; 	int i;
; 	
; 	while(time){
	.dbline 185
; 	 		  for(i=0;i<=1;i++)
	clr R20
	clr R21
L17:
	.dbline 186
	wdr
L18:
	.dbline 185
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 185
	ldi R24,1
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brge L17
	.dbline 188
	subi R16,1
	sbci R17,0
	.dbline 189
L15:
	.dbline 184
	cpi R16,0
	cpc R16,R17
	brne L14
X1:
	.dbline -2
L13:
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
	.dbline 195
; 			  	  WDR();		  // this loop equals one us
; 	 		  
; 			  --time;
; 			  }
; 			  
; }	
; /******************************************************/
; //call this routine to initialise all peripherals
; void initialization(void)
; {
	.dbline 197
;  //stop errant interrupts until set up
;  CLI(); //disable all interrupts
	cli
	.dbline 198
;  XDIV  = 0x00; //xtal divider
	clr R2
	out 0x3c,R2
	.dbline 199
;  XMCRA = 0x00; //external memory
	sts 109,R2
	.dbline 200
;  port_init();
	xcall _port_init
	.dbline 201
;  uart0_init();
	xcall _uart0_init
	.dbline 202
;  uart1_init();
	xcall _uart1_init
	.dbline 204
; 
;  MCUCR = 0x00;
	clr R2
	out 0x35,R2
	.dbline 205
;  EICRA = 0x00; //extended ext ints
	sts 106,R2
	.dbline 206
;  EICRB = 0x00; //extended ext ints
	out 0x3a,R2
	.dbline 207
;  EIMSK = 0x00;
	out 0x39,R2
	.dbline 208
;  TIMSK = 0x00; //timer interrupt sources
	out 0x37,R2
	.dbline 209
;  ETIMSK = 0x00; //extended timer interrupt sources
	sts 125,R2
	.dbline 210
;  SEI(); //re-enable interrupts
	sei
	.dbline 214
; 
;  //all peripherals are now initialised
; 	 
; 	 OPTREX_lcd_initialization();
	xcall _OPTREX_lcd_initialization
	.dbline -2
L21:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e port_init _port_init fV
	.even
_port_init::
	.dbline -1
	.dbline 221
;  
;  // now the OPTREX is initialized
;  
; }
; /****************************************************************/
; void port_init(void)
; {
	.dbline 223
; 
;  PORTA = 0xFF;
	ldi R24,255
	out 0x1b,R24
	.dbline 224
;  DDRA  = 0x00;		//ALL OUTPUTS
	clr R2
	out 0x1a,R2
	.dbline 225
;  PORTB = 0xFF;
	out 0x18,R24
	.dbline 226
;  DDRB  = 0xFF;		//ALL INPUTS
	out 0x17,R24
	.dbline 227
;  PORTC = 0xFF; 		//m103 output only
	out 0x15,R24
	.dbline 228
;  DDRC  = 0x00;
	out 0x14,R2
	.dbline 229
;  PORTD = 0xFF;		
	out 0x12,R24
	.dbline 230
;  DDRD  = 0x04;		//RX0 is bit 2
	ldi R24,4
	out 0x11,R24
	.dbline 231
;  PORTE = 0xFF;
	ldi R24,255
	out 0x3,R24
	.dbline 232
;  DDRE  = 0x01;		//RX1 is bit 0
	ldi R24,1
	out 0x2,R24
	.dbline 233
;  PORTF = 0xFF;
	ldi R24,255
	sts 98,R24
	.dbline 234
;  DDRF  = 0xFF;
	sts 97,R24
	.dbline 235
;  PORTG = 0x1F;
	ldi R24,31
	sts 101,R24
	.dbline 236
;  DDRG  = 0xFF;
	ldi R24,255
	sts 100,R24
	.dbline -2
L22:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e uart0_init _uart0_init fV
	.even
_uart0_init::
	.dbline -1
	.dbline 267
;  
; }
; 
; /***************************************************************/
; //UART0 initialisation
; // desired baud rate: 38400
; // actual: baud rate:38400 (0.0%)
; // char size: 8 bit
; // parity: Disabled
; /*
; void uart0_init(void)
; {
;  UCSR0B = 0x00; //disable while setting baud rate
;  UCSR0A = 0x00;
;  UCSR0C = 0x06;
;  UBRR0L = 0x07; //set baud rate lo
;  UBRR0H = 0x00; //set baud rate hi
;  UCSR0B = 0x18;
;  
;  PORTF |= 0x08; //set U2 to be TX
;  PORTF &= ~0x04; //set U3 to be RX
; 
; }
; */
; //UART0 initialisation
; // desired baud rate: 38400
; // actual: baud rate:38400 (0.0%)
; // char size: 8 bit
; // parity: Disabled
; void uart0_init(void)
; {
	.dbline 268
;  UCSR0B = 0x00; //disable while setting baud rate
	clr R2
	out 0xa,R2
	.dbline 269
;  UCSR0A = 0x00;
	out 0xb,R2
	.dbline 270
;  UCSR0C = 0x06;
	ldi R24,6
	sts 149,R24
	.dbline 271
;  UBRR0L = 0x07; //set baud rate lo
	ldi R24,7
	out 0x9,R24
	.dbline 272
;  UBRR0H = 0x00; //set baud rate hi
	sts 144,R2
	.dbline 273
;  UCSR0B = 0x98;
	ldi R24,152
	out 0xa,R24
	.dbline 275
; 
;  PORTF |= 0x08; //set U2 to be TX
	lds R24,98
	ori R24,8
	sts 98,R24
	.dbline 276
;  PORTF &= ~0x04; //set U3 to be RX
	lds R24,98
	andi R24,251
	sts 98,R24
	.dbline -2
L23:
	.dbline 0 ; func end
	ret
	.dbend
	.area vector(rom, abs)
	.org 72
	jmp _uart0_rx_isr
	.area text(rom, con, rel)
	.dbfile H:\ams4e\Software\DOLBYC~1\working\dolby_com.c
	.dbfunc e uart0_rx_isr _uart0_rx_isr fV
;          dummy -> R16
	.even
_uart0_rx_isr::
	st -y,R2
	st -y,R16
	st -y,R24
	st -y,R25
	st -y,R30
	st -y,R31
	in R2,0x3f
	st -y,R2
	.dbline -1
	.dbline 282
; 
; }
; 
; #pragma interrupt_handler uart0_rx_isr:19
; void uart0_rx_isr(void)
; {
	.dbline 286
;  unsigned char dummy;
;  
;  //uart has received a character in UDR
;  if ((UCSR0A & 0x1C) == 0){ //Checking for Parity, Framing and Buffer Errors
	in R24,0xb
	andi R24,28
	brne L25
	.dbline 286
	.dbline 287
; 	uart0_rx_buffer[receive_in] = UDR0;	//move data into buffer
	ldi R24,<_uart0_rx_buffer
	ldi R25,>_uart0_rx_buffer
	lds R30,_receive_in
	clr R31
	add R30,R24
	adc R31,R25
	in R2,0xc
	std z+0,R2
	.dbline 288
;  	data_count++;
	lds R24,_data_count
	subi R24,255    ; addi 1
	sts _data_count,R24
	.dbline 290
;  	//com_counter0 = 0;			 //reset com counter
;   	if (buffer_in == RECEIVE_BUFFER)
	lds R24,_buffer_in
	cpi R24,25
	brne L27
	.dbline 291
;  	   buffer_in = 0;				  //restart index
	clr R2
	sts _buffer_in,R2
	xjmp L26
L27:
	.dbline 293
;  	else
;  	   buffer_in++;
	lds R24,_buffer_in
	subi R24,255    ; addi 1
	sts _buffer_in,R24
	.dbline 294
; 	}
	xjmp L26
L25:
	.dbline 297
	in R16,0xc
L26:
	.dbline -2
L24:
	ld R2,y+
	out 0x3f,R2
	ld R31,y+
	ld R30,y+
	ld R25,y+
	ld R24,y+
	ld R16,y+
	ld R2,y+
	.dbline 0 ; func end
	reti
	.dbsym r dummy 16 c
	.dbend
	.dbfunc e uart1_init _uart1_init fV
	.even
_uart1_init::
	.dbline -1
	.dbline 308
; 
;  else
; 	dummy = UDR0;
; 	
; }
; 
; /**********************************************************/
; //UART1 initialisation
; // desired baud rate:115200
; // actual baud rate:102400 (12.5%)
; // char size: 8 bit
; // parity: Disabled
; void uart1_init(void)
; {
	.dbline 309
;  UCSR1B = 0x00; //disable while setting baud rate
	clr R2
	sts 154,R2
	.dbline 310
;  UCSR1A = 0x00;
	sts 155,R2
	.dbline 311
;  UCSR1C = 0x06;
	ldi R24,6
	sts 157,R24
	.dbline 312
;  UBRR1L = 0x02; //set baud rate lo
	ldi R24,2
	sts 153,R24
	.dbline 313
;  UBRR1H = 0x00; //set baud rate hi
	sts 152,R2
	.dbline 314
;  UCSR1B = 0x90;
	ldi R24,144
	sts 154,R24
	.dbline 316
; 
;  PORTF |= 0x02; //set U4 to be TX
	lds R24,98
	ori R24,2
	sts 98,R24
	.dbline 317
;  PORTF &= ~0x01; //set U5 to be RX
	lds R24,98
	andi R24,254
	sts 98,R24
	.dbline -2
L29:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e OPTREX_lcd_initialization _OPTREX_lcd_initialization fV
	.even
_OPTREX_lcd_initialization::
	.dbline -1
	.dbline 338
; 
; }
; 
; /*#pragma interrupt_handler uart1_rx_isr:31
; void uart1_rx_isr(void)
; {
;  
;  //uart has received a character in UDR1
;  uart_data1[receive_in] = UDR1;	 	//receive data 
;  data_count++;			 	  		//increase receiver count
;    	
;  if (receive_in == RECEIVE_BUFFER)
;     receive_in = 0;				  	 //reset index of buffer
;  else
;     receive_in++;  				  	 //increment index of buffer
; 	
; }
; 
; /****************************************************************/
; void OPTREX_lcd_initialization(void)
; {
	.dbline 339
; 	 DDRA  = 0x00;		//ALL OUTPUTS
	clr R2
	out 0x1a,R2
	.dbline 341
; 	 //DDRA  = 0xFF;		//ALL OUTPUTS
; 	 PORTB &= ~0x10;	// allow for the display backlight
	cbi 0x18,4
	.dbline 344
; 	 
;  	 // wait 15 ms
; 	 wait_ms(25);
	ldi R16,25
	ldi R17,0
	xcall _wait_ms
	.dbline 346
; 	 // Function set command RS=0, R/W=0, data=001110xx
; 	 OPTREX_lcd_write_init(0x38);	 //DL=1, N=1, F=0
	ldi R16,56
	xcall _OPTREX_lcd_write_init
	.dbline 348
; 	 // wait 4.1 ms
; 	 wait_ms(25);
	ldi R16,25
	ldi R17,0
	xcall _wait_ms
	.dbline 350
; 	 // Function set command RS=0, R/W=0, data=001110xx
; 	 OPTREX_lcd_write_init(0x38);	 //DL=1, N=1, F=0
	ldi R16,56
	xcall _OPTREX_lcd_write_init
	.dbline 352
; 	 // wait 100us
; 	 wait_ms(25);
	ldi R16,25
	ldi R17,0
	xcall _wait_ms
	.dbline 354
; 	 // Function set command RS=0, R/W=0, data=001110xx
; 	 OPTREX_lcd_write_init(0x38); 	 //DL=1, N=1, F=0
	ldi R16,56
	xcall _OPTREX_lcd_write_init
	.dbline 355
; 	 OPTREX_lcd_write_address(0x38);	 //DL=1, N=1, F=0
	ldi R16,56
	xcall _OPTREX_lcd_write_address
	.dbline 356
; 	 OPTREX_lcd_write_address(0x08);	 //display off
	ldi R16,8
	xcall _OPTREX_lcd_write_address
	.dbline 357
; 	 OPTREX_lcd_write_address(0x01);	 //clear display
	ldi R16,1
	xcall _OPTREX_lcd_write_address
	.dbline 358
; 	 OPTREX_lcd_write_address(0x06);	 //increment address and shift cursor to right as writing to RAM
	ldi R16,6
	xcall _OPTREX_lcd_write_address
	.dbline 359
; 	 OPTREX_lcd_write_address(0x0C);	 //display on, no cursor, no blinking
	ldi R16,12
	xcall _OPTREX_lcd_write_address
	.dbline -2
L30:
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
	.dbline 367
; }
; /**** THIS IS THE END OF THE INITIALIZATION SUBROUTINES *********/
; 
; /****************************************************************/
; /*	This is the section for the OPTREX display subroutines  */
; /****************************************************************/
; void OPTREX_lcd_display(char *data1,char *data2)
; {
	xjmp L33
L32:
	.dbline 370
	.dbline 371
	movw R30,R22
	ldd R16,z+0
	xcall _OPTREX_lcd_write_data
	.dbline 372
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 373
L33:
	.dbline 370
; 	// insert lcd_display here
; 	 
; 	 while (*data1) {
	movw R30,R22
	ldd R2,z+0
	tst R2
	brne L32
	.dbline 375
; 	 	 OPTREX_lcd_write_data(*data1);			  //write to DD RAM
; 		 ++data1;
; 		 }
; 		 
; 	 OPTREX_lcd_write_address(0xC0);				  //set cursor to 2nd line
	ldi R16,192
	xcall _OPTREX_lcd_write_address
	xjmp L36
L35:
	.dbline 377
	.dbline 378
	movw R30,R20
	ldd R16,z+0
	xcall _OPTREX_lcd_write_data
	.dbline 379
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 380
L36:
	.dbline 377
; 	 	 
; 	 while (*data2){
	movw R30,R20
	ldd R2,z+0
	tst R2
	brne L35
	.dbline 382
; 	 	 OPTREX_lcd_write_data(*data2);			  //write to DD RAM
; 		 ++data2;
; 		 }
; 		 	 
; 	 OPTREX_lcd_write_address(0x80);				  //return to original position
	ldi R16,128
	xcall _OPTREX_lcd_write_address
	.dbline -2
L31:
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
	.dbline 386
; }
; /***************************************************************/
; void OPTREX_lcd_write_init(unsigned char data)
; {
	.dbline 389
;  // cannot check BF in this command
;  
;  	 PORTB = 0x00;	   // RS=0, R/W=0
	clr R2
	out 0x18,R2
	.dbline 391
; 	 
; 	 PORTA = data;	   //PORTA = data for lcd
	out 0x1b,R16
	.dbline 392
; 	 PORTB = 0x20;	   // E=1
	ldi R24,32
	out 0x18,R24
	.dbline 394
; 	 
; 	 _NOP();
	nop
	.dbline 395
; 	 _NOP();
	nop
	.dbline 397
; 	 
; 	 PORTB = 0x00;	   // E=0
	out 0x18,R2
	.dbline -2
L38:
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
	.dbline 401
; }
; /***************************************************************/
; void OPTREX_lcd_write_address(unsigned char data)
; {
	.dbline 402
;  	 BusyFlag = OPTREX_busy_check();
	xcall _OPTREX_busy_check
	sts _BusyFlag,R16
	xjmp L41
L40:
	.dbline 404
	.dbline 405
	wdr
	.dbline 406
	xcall _OPTREX_busy_check
	sts _BusyFlag,R16
	.dbline 407
L41:
	.dbline 404
; 	 
; 	 while (BusyFlag == 1){
	lds R24,_BusyFlag
	cpi R24,1
	breq L40
	.dbline 409
; 	 	   WDR();
; 		   BusyFlag = OPTREX_busy_check();
; 		   }
; 		   	 
; 	 PORTB = 0x00;	   // RS=0, R/W=0
	clr R2
	out 0x18,R2
	.dbline 411
; 	 
; 	 PORTA = data;	   //PORTA = data for lcd
	out 0x1b,R20
	.dbline 413
; 	 
; 	 PORTB = 0x20;	   // E=1
	ldi R24,32
	out 0x18,R24
	.dbline 414
; 	 _NOP();
	nop
	.dbline 415
; 	 _NOP();
	nop
	.dbline 416
; 	 PORTB = 0x00;	   // E=0
	out 0x18,R2
	.dbline -2
L39:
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
	.dbline 421
; 	    
; }
; /***************************************************************/
; void OPTREX_lcd_write_data(unsigned char data)
; {
	.dbline 422
;  	 BusyFlag = OPTREX_busy_check();
	xcall _OPTREX_busy_check
	sts _BusyFlag,R16
	xjmp L45
L44:
	.dbline 424
	.dbline 425
	wdr
	.dbline 426
	xcall _OPTREX_busy_check
	sts _BusyFlag,R16
	.dbline 427
L45:
	.dbline 424
	lds R24,_BusyFlag
	cpi R24,1
	breq L44
	.dbline 429
	tst R24
	brne L47
	.dbline 429
	.dbline 430
	ldi R24,128
	out 0x18,R24
	.dbline 432
	out 0x1b,R20
	.dbline 434
	ldi R24,160
	out 0x18,R24
	.dbline 435
	nop
	.dbline 436
	nop
	.dbline 437
	ldi R24,128
	out 0x18,R24
	.dbline 439
L47:
	.dbline -2
L43:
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
	.dbline 445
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
	.dbline 448
;  unsigned char data;
;  
;  	 PORTB = 0x40;	   // RS=0, R/W=1
	ldi R24,64
	out 0x18,R24
	.dbline 449
; 	 PORTB = 0x60;	   // E=1
	ldi R24,96
	out 0x18,R24
	.dbline 451
; 	 
; 	 data = PINA;	   // PINA = data from lcd
	in R16,0x19
	.dbline 453
; 	 
; 	 PORTB = 0x40;	   // E=0
	ldi R24,64
	out 0x18,R24
	.dbline 455
; 	 
; 	 return data;
	.dbline -2
L49:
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
	.dbline 459
; }
; /***************************************************************/
; unsigned char OPTREX_busy_check(void)
; {
	.dbline 462
;  unsigned char i, BF;
;  
;  	 DDRA = 0x00;		  // for pinA,7
	clr R2
	out 0x1a,R2
	.dbline 464
; 	 
; 	 PORTB = 0x40;	   	   // RS=0, R/W=1
	ldi R24,64
	out 0x18,R24
	.dbline 465
; 	 PORTB = 0x60;	   	   // E=1
	ldi R24,96
	out 0x18,R24
	.dbline 467
; 
; 	 _NOP();
	nop
	.dbline 468
; 	 _NOP();
	nop
	.dbline 469
; 	 i = PINA;		   	   // PINA = data from lcd including BF
	in R16,0x19
	.dbline 471
; 	 
; 	 PORTB = 0x40;	   	   // E=0
	ldi R24,64
	out 0x18,R24
	.dbline 473
; 	 
; 	 if ((i & 0x80) == 0)
	sbrc R16,7
	rjmp L51
	.dbline 474
; 	 	   BF = 0;
	clr R16
	xjmp L52
L51:
	.dbline 476
; 	 else
; 	 	   BF = 1;
	ldi R16,1
L52:
	.dbline 478
; 
; 	 DDRA = 0xFF;  	   	 //portA = outputs
	ldi R24,255
	out 0x1a,R24
	.dbline 480
; 	 
;  return BF;
	.dbline -2
L50:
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
	.dbline 488
; }
; /*** THIS IS THE END OF THE OPTREX LCD DISPLAY SUBROUTINES ******/
; 
; /****************************************************************/
; /*						This is for the UART0					*/
; /****************************************************************/
; void UART0_transmit(unsigned char data)
; {
	.dbline 491
; 	 //if (data != 0){
; 	 /* wait for empty transmit buffer */
; 	 if (buffer_free0 == 0){	// then data has been refreshed
	lds R2,_buffer_free0
	tst R2
	brne L54
	.dbline 491
	.dbline 492
; 		if ((UCSR0A & 0x20) != 0){	  // UDRE0 is bit 5
	sbis 0xb,5
	rjmp L56
	.dbline 492
	.dbline 494
; 	 	   /* Put data into buffer and send it*/
; 		   UDR0 = data;
	out 0xc,R16
	.dbline 495
; 		   buffer_free0 = 1;	//data has been transmitted
	ldi R24,1
	sts _buffer_free0,R24
	.dbline 496
; 		   }
L56:
	.dbline 497
L54:
	.dbline -2
L53:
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
	.dbline 501
; 	}
; }
; /****************************************************************/
; unsigned char UART0_receive(void)
; {
	.dbline 502
;  unsigned char i = 0;
	clr R16
	.dbline 507
;  unsigned char dummy;
;  
; 	/* wait for data to be recieved */
; 	//while (! (UCSR0A & (1<<RXC0)))
; 	if ((UCSR0A & 0x80) != 0){	//RXC0 is bit 7
	sbis 0xb,7
	rjmp L59
	.dbline 507
	.dbline 509
; 		/* get and return received data from buffer */
; 		if ((UCSR0A & 0x1C) == 0){ //Checking for Parity, Framing and Buffer Errors
	in R24,0xb
	andi R24,28
	brne L61
	.dbline 509
	.dbline 510
; 		   i = UDR0;
	in R16,0xc
	.dbline 511
; 		   uart_received0 = 1;
	ldi R24,1
	sts _uart_received0,R24
	.dbline 512
; 		   }
	xjmp L62
L61:
	.dbline 514
; 		else
; 			dummy = UDR0;
	in R18,0xc
L62:
	.dbline 515
; 	}
L59:
	.dbline 516
;  return i;
	.dbline -2
L58:
	.dbline 0 ; func end
	ret
	.dbsym r dummy 18 c
	.dbsym r i 16 c
	.dbend
	.dbfunc e UART0_buffer _UART0_buffer fV
	.even
_UART0_buffer::
	.dbline -1
	.dbline 520
; }
; /***************************************************************/
; void UART0_buffer(void)
; {
	.dbline 521
;   if (data_count != 0){
	lds R2,_data_count
	tst R2
	breq L64
	.dbline 521
	.dbline 522
;     data_count--;							 //reduce data count
	mov R24,R2
	subi R24,1
	sts _data_count,R24
	.dbline 523
; 	uart_data0 = uart0_rx_buffer[receive_in];
	ldi R24,<_uart0_rx_buffer
	ldi R25,>_uart0_rx_buffer
	lds R30,_receive_in
	clr R31
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _uart_data0,R2
	.dbline 524
; 	uart_received0 = 1;
	ldi R24,1
	sts _uart_received0,R24
	.dbline 526
; 	
; 	if (receive_in == DATA_BUFFER)
	lds R24,_receive_in
	cpi R24,25
	brne L66
	.dbline 527
; 	   receive_in = 0;			  //reset index
	clr R2
	sts _receive_in,R2
	xjmp L67
L66:
	.dbline 529
; 	else
; 	   receive_in++;
	lds R24,_receive_in
	subi R24,255    ; addi 1
	sts _receive_in,R24
L67:
	.dbline 531
L64:
	.dbline -2
L63:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e UART0_flush _UART0_flush fV
;          dummy -> R16
	.even
_UART0_flush::
	.dbline -1
	.dbline 535
; 	    
;   }
; }   
; /***************************************************************/
; void UART0_flush(void)
; {
	xjmp L70
L69:
	.dbline 540
	in R16,0xc
L70:
	.dbline 540
; 	 unsigned char dummy;
; 	 
; 	 /* if data is available in the receiver buffer empty it */
; 	 
; 	 while ((UCSR0A & 0x80) == 0) dummy = UDR0;		//RXC0 is bit 7
	sbis 0xb,7
	rjmp L69
	.dbline -2
L68:
	.dbline 0 ; func end
	ret
	.dbsym r dummy 16 c
	.dbend
	.dbfunc e UART0_com_check _UART0_com_check fV
	.even
_UART0_com_check::
	.dbline -1
	.dbline 546
; 	 	 
; }
; 
; /***************************************************************/
; void UART0_com_check(void)
; {
	.dbline 547
;  if (uart_valid0 == 0){
	lds R2,_uart_valid0
	tst R2
	brne L73
	.dbline 547
	.dbline 548
;  	if (com_counter0 != Communication_Counter)
	lds R24,_com_counter0
	lds R25,_com_counter0+1
	cpi R24,64
	ldi R30,31
	cpc R25,R30
	breq L75
	.dbline 549
; 	   com_counter0++;
	adiw R24,1
	sts _com_counter0+1,R25
	sts _com_counter0,R24
	xjmp L76
L75:
	.dbline 550
; 	else{
	.dbline 551
; 	   com_counter0 = 0;	   //start the com counter
	clr R2
	clr R3
	sts _com_counter0+1,R3
	sts _com_counter0,R2
	.dbline 552
; 	   if (MODE == 1){		   // then send NAK
	lds R24,_MODE
	cpi R24,1
	brne L77
	.dbline 552
	.dbline 553
; 	   	  buffer_free0 = 1;	   // resend data
	ldi R24,1
	sts _buffer_free0,R24
	.dbline 554
; 	   	  uart_byte1 = 2;
	ldi R24,2
	sts _uart_byte1,R24
	.dbline 555
; 	   	  uart_valid0 = 1;
	ldi R24,1
	sts _uart_valid0,R24
	.dbline 556
; 		  UART0_setup();		   //this routine sets up the data to be transmitted to DOLBY board
	xcall _UART0_setup
	.dbline 557
; 	   	  uart_valid0 = 0;
	clr R2
	sts _uart_valid0,R2
	.dbline 558
; 		  }	
	xjmp L78
L77:
	.dbline 559
; 	   else{
	.dbline 560
; 	   		buffer_free0 = 1;	   // resend data
	ldi R24,1
	sts _buffer_free0,R24
	.dbline 561
; 	   		uart_byte1 = 0;
	clr R2
	sts _uart_byte1,R2
	.dbline 562
; 	   		uart_valid0 = 1;
	sts _uart_valid0,R24
	.dbline 563
; 	   		MODE = 0;
	sts _MODE,R2
	.dbline 564
; 	   		UART0_setup();		   //this routine sets up the data to be transmitted to DOLBY board
	xcall _UART0_setup
	.dbline 565
; 	   		uart_valid0 = 0;
	clr R2
	sts _uart_valid0,R2
	.dbline 566
; 	   		}
L78:
	.dbline 567
; 	   }
L76:
	.dbline 568
L73:
	.dbline -2
L72:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e UART0_transmit_counter _UART0_transmit_counter fV
	.even
_UART0_transmit_counter::
	.dbline -1
	.dbline 572
; 	}
; } 
; /***************************************************************/
; void UART0_transmit_counter(void)
; {
	.dbline 573
;  if (buffer_free0 == 0){
	lds R2,_buffer_free0
	tst R2
	breq X2
	xjmp L80
X2:
	.dbline 573
	.dbline 574
;  	if (MODE == 1 && uart_byte1 == 1){
	lds R24,_MODE
	cpi R24,1
	brne L82
	lds R24,_uart_byte1
	cpi R24,1
	brne L82
	.dbline 574
	.dbline 575
; 	   if (transmit_counter0 != 20*Transmit_Counter1)		//formerly Transmit Counter
	lds R24,_transmit_counter0
	lds R25,_transmit_counter0+1
	cpi R24,244
	ldi R30,1
	cpc R25,R30
	breq L84
	.dbline 576
; 	   	  ++transmit_counter0;
	adiw R24,1
	sts _transmit_counter0+1,R25
	sts _transmit_counter0,R24
	xjmp L83
L84:
	.dbline 577
; 	   else{
	.dbline 578
; 	   	  transmit_counter0 = 0;	   //start the transmit counter
	clr R2
	clr R3
	sts _transmit_counter0+1,R3
	sts _transmit_counter0,R2
	.dbline 579
; 	      uart_received0 = 0;		   //reset uart received flag
	sts _uart_received0,R2
	.dbline 580
; 	      UART0_transmit(uart_tx_data0);
	lds R16,_uart_tx_data0
	xcall _UART0_transmit
	.dbline 581
; 	      com_counter0 = 0;		   //restart com counter
	clr R2
	clr R3
	sts _com_counter0+1,R3
	sts _com_counter0,R2
	.dbline 582
; 	   }
	.dbline 583
; 	}
	xjmp L83
L82:
	.dbline 584
; 	else{
	.dbline 585
; 	   if (transmit_counter0 != Transmit_Counter1)		//formerly Transmit Counter
	lds R24,_transmit_counter0
	lds R25,_transmit_counter0+1
	cpi R24,25
	ldi R30,0
	cpc R25,R30
	breq L86
	.dbline 586
; 	      ++transmit_counter0;
	adiw R24,1
	sts _transmit_counter0+1,R25
	sts _transmit_counter0,R24
	xjmp L87
L86:
	.dbline 587
; 	   else{
	.dbline 588
; 	   	  transmit_counter0 = 0;	   //start the transmit counter
	clr R2
	clr R3
	sts _transmit_counter0+1,R3
	sts _transmit_counter0,R2
	.dbline 589
; 	   	  uart_received0 = 0;		   //reset uart received flag
	sts _uart_received0,R2
	.dbline 590
; 	   	  UART0_transmit(uart_tx_data0);
	lds R16,_uart_tx_data0
	xcall _UART0_transmit
	.dbline 591
; 	   	  com_counter0 = 0;		   //restart com counter
	clr R2
	clr R3
	sts _com_counter0+1,R3
	sts _com_counter0,R2
	.dbline 592
; 	      }
L87:
	.dbline 593
; 	}
L83:
	.dbline 594
L80:
	.dbline -2
L79:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e UART0_setup _UART0_setup fV
	.even
_UART0_setup::
	xcall push_gset1
	.dbline -1
	.dbline 598
;   }
; } 
; /***************************************************************/
; void UART0_setup(void)
; {
	.dbline 599
	lds R20,_MODE
	clr R21
	cpi R20,0
	cpc R20,R21
	breq L92
X3:
	cpi R20,1
	ldi R30,0
	cpc R21,R30
	breq L93
	cpi R20,2
	ldi R30,0
	cpc R21,R30
	breq L94
	cpi R20,3
	ldi R30,0
	cpc R21,R30
	breq L95
	xjmp L89
X4:
	.dbline 599
;  switch(MODE){
L92:
	.dbline 601
;  	case 0:
;  	  UART0_MODE0_setup();								   // is in ACTIVE MODE from IDLE
	xcall _UART0_MODE0_setup
	.dbline 602
; 	  break;
	xjmp L90
L93:
	.dbline 604
;     case 1:
;  	  UART0_MODE1_setup(); 								   // is in SUPERVISORY MODE
	xcall _UART0_MODE1_setup
	.dbline 605
; 	  break;
	xjmp L90
L94:
	.dbline 607
;     case 2:
;  	  UART0_MODE2_setup(DECODER_STATUS, BITSTREAM_FORMAT); // is in SUPERVISORY MODE
	clr R18
	ldi R16,114
	xcall _UART0_MODE2_setup
	.dbline 608
; 	  break;
	xjmp L90
L95:
	.dbline 610
;     case 3:
;  	  UART0_MODE3_setup();
	xcall _UART0_MODE3_setup
	.dbline 611
; 	  break;
	xjmp L90
L89:
	.dbline 613
	clr R18
	ldi R16,114
	xcall _UART0_MODE4_setup
	.dbline 614
L90:
	.dbline -2
L88:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e UART0_MODE0_setup _UART0_MODE0_setup fV
	.even
_UART0_MODE0_setup::
	.dbline -1
	.dbline 635
; 	default:
;  	  UART0_MODE4_setup(DECODER_STATUS, BITSTREAM_FORMAT); // is in SUPERVISORY MODE
; 	}
; }
; /**************************************************************
; USER MODES FOR COMMUNICATING WITH DOLBY CAT. 552 CARD
; 
; MODE 0 - to initially commuicate with CAT. 552 card
; MODE 1 - to tell card that user wants data for specifed location
; MODE 2 - to tell card which location data is to be retrieved for MODE 1
; MODE 3 - not implemented
; MODE 4 - to tell card which location data is to be stored
; /**************************************************************/
; // 					MODE 0 SETUP
; /***************************************************************
; This routine is to initially communicate with the Dolby Cat. 552.
; First step is to send a BREAK (0xFB) command followed by the
; two-byte POLL Address 0x8281.  If the Dolby Card has accepted the
; data, the response should be SVC (request for service), thus
; allowing for MODE = 2.  If the response is BSY -- not sure how to
; respond.
; ***************************************************************/
; void UART0_MODE0_setup(void)
; {
	.dbline 636
;  if (uart_byte1 == 0 && buffer_free0 == 1 && uart_valid0 == 1){
	lds R2,_uart_byte1
	tst R2
	brne L97
	lds R24,_buffer_free0
	cpi R24,1
	brne L97
	lds R24,_uart_valid0
	cpi R24,1
	brne L97
	.dbline 636
	.dbline 637
; 	 uart_tx_data0 = BREAK;			 	//checksum in the fifth byte
	ldi R24,251
	sts _uart_tx_data0,R24
	.dbline 638
; 	 buffer_free0 = 0;					//new data ready for transmission
	clr R2
	sts _buffer_free0,R2
	.dbline 639
; 	 uart_byte1 = 1;					//first byte is now ready for transmission
	ldi R24,1
	sts _uart_byte1,R24
	.dbline 640
; 	 }
	xjmp L98
L97:
	.dbline 641
;  else if (uart_byte1 == 1 && buffer_free0 == 1){
	lds R24,_uart_byte1
	cpi R24,1
	brne L99
	lds R24,_buffer_free0
	cpi R24,1
	brne L99
	.dbline 641
	.dbline 642
; 	 uart_tx_data0 = POLL_ADDRESS_H;	//checksum in the fifth byte
	ldi R24,130
	sts _uart_tx_data0,R24
	.dbline 643
; 	 buffer_free0 = 0;					//new data ready for transmission
	clr R2
	sts _buffer_free0,R2
	.dbline 644
; 	 uart_byte1 = 2;					//first byte is now ready for transmission
	ldi R24,2
	sts _uart_byte1,R24
	.dbline 645
; 	 }
	xjmp L100
L99:
	.dbline 646
;  else if (uart_byte1 == 2 && buffer_free0 == 1){
	lds R24,_uart_byte1
	cpi R24,2
	brne L101
	lds R24,_buffer_free0
	cpi R24,1
	brne L101
	.dbline 646
	.dbline 647
; 	 uart_tx_data0 = POLL_ADDRESS_L;	//checksum in the fifth byte
	ldi R24,129
	sts _uart_tx_data0,R24
	.dbline 648
; 	 buffer_free0 = 0;					//new data ready for transmission
	clr R2
	sts _buffer_free0,R2
	.dbline 649
; 	 uart_byte1 = 3;					//first byte is now ready for transmission
	ldi R24,3
	sts _uart_byte1,R24
	.dbline 650
; 	 }
L101:
L100:
L98:
	.dbline -2
L96:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e UART0_MODE1_setup _UART0_MODE1_setup fV
	.even
_UART0_MODE1_setup::
	.dbline -1
	.dbline 688
; }
; /**************************************************************/
; // 					MODE 1 SETUP
; /***************************************************************
; This routine is used once the communication has been established
; and the user needs to tell the card to send data.  First send
; the SELECT address and then TEN (transmit enable).  The response
; should be a message block of data starting with STX.  After the
; message block has been accepted the user should response with ACK,
; otherwise respond with NAK.
; ***************************************************************/
; /*void UART0_MODE1_setup(void)
; {
;  if (uart_byte1 == 0 && buffer_free0 == 1){
;  	 uart_tx_data0 = POLL_ADDRESS_H;		  //message length in the second byte
; 	 buffer_free0 = 0;			 		  //new data ready for transmission
; 	 uart_byte1 = 1;			 		  //second byte is now ready for transmission
; 	 }
;  else if (uart_byte1 == 1 && buffer_free0 == 1){
; 	 uart_tx_data0 = POLL_ADDRESS_L;		  //message length in the second byte
; 	 buffer_free0 = 0;					  //new data ready for transmission
; 	 uart_byte1 = 2;					  //first byte is now ready for transmission
; 	 }
;  else if (uart_byte1 == 2 && buffer_free0 == 1){
;  	 uart_tx_data0 = TEN; 	 	 		  //message length in the second byte
; 	 buffer_free0 = 0;			 		  //new data ready for transmission
; 	 uart_byte1 = 3;			 		  //second byte is now ready for transmission
; 	 offset = 0;
; 	 }
;  else if (uart_byte1 == 3 && buffer_free0 == 1 && uart_valid0 == 1){
;  	 uart_tx_data0 = ACK; 	 	 		  //message length in the second byte
; 	 buffer_free0 = 0;			 		  //new data ready for transmission
; 	 uart_byte1 = 0;			 		  //second byte is now ready for transmission
; 	 MODE = 0;
; 	 }
; }*/
; void UART0_MODE1_setup(void)
; {
	.dbline 689
;  if (uart_byte1 == 0 && buffer_free0 == 1){
	lds R2,_uart_byte1
	tst R2
	brne L104
	lds R24,_buffer_free0
	cpi R24,1
	brne L104
	.dbline 689
	.dbline 690
;  	 uart_tx_data0 = TEN; 	 	 		  //message length in the second byte
	ldi R24,9
	sts _uart_tx_data0,R24
	.dbline 691
; 	 buffer_free0 = 0;			 		  //new data ready for transmission
	clr R2
	sts _buffer_free0,R2
	.dbline 692
; 	 uart_byte1 = 1;			 		  //second byte is now ready for transmission
	ldi R24,1
	sts _uart_byte1,R24
	.dbline 694
; 	 //uart0_stx_received = NO;			  //looking for STX from Dolby card
; 	 offset = 0;
	sts _offset,R2
	.dbline 695
; 	 }
	xjmp L105
L104:
	.dbline 696
;  else if (uart_byte1 == 1 && buffer_free0 == 1 && uart_valid0 == 1){
	lds R24,_uart_byte1
	cpi R24,1
	brne L106
	lds R24,_buffer_free0
	cpi R24,1
	brne L106
	lds R24,_uart_valid0
	cpi R24,1
	brne L106
	.dbline 696
	.dbline 697
;  	 uart_tx_data0 = ACK; 	 	 		  //message length in the second byte
	ldi R24,4
	sts _uart_tx_data0,R24
	.dbline 698
; 	 buffer_free0 = 0;			 		  //new data ready for transmission
	clr R2
	sts _buffer_free0,R2
	.dbline 699
; 	 uart_byte1 = 0;			 		  //second byte is now ready for transmission
	sts _uart_byte1,R2
	.dbline 700
; 	 MODE = 0;
	sts _MODE,R2
	.dbline 702
; 	 //offset = 7;
; 	 }
	xjmp L107
L106:
	.dbline 703
; else if (uart_byte1 == 2 && buffer_free0 == 1 && uart_valid0 == 1){
	lds R24,_uart_byte1
	cpi R24,2
	brne L108
	lds R24,_buffer_free0
	cpi R24,1
	brne L108
	lds R24,_uart_valid0
	cpi R24,1
	brne L108
	.dbline 703
	.dbline 704
;  	 uart_tx_data0 = NAK; 	 	 		  //message length in the second byte
	ldi R24,5
	sts _uart_tx_data0,R24
	.dbline 705
; 	 buffer_free0 = 0;			 		  //new data ready for transmission
	clr R2
	sts _buffer_free0,R2
	.dbline 706
; 	 uart_byte1 = 0;			 		  //second byte is now ready for transmission
	sts _uart_byte1,R2
	.dbline 707
; 	 MODE = 0;
	sts _MODE,R2
	.dbline 708
; 	 }
L108:
L107:
L105:
	.dbline -2
L103:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e UART0_MODE2_setup _UART0_MODE2_setup fV
;      parameter -> R18
;        keyword -> R16
	.even
_UART0_MODE2_setup::
	.dbline -1
	.dbline 718
; }//*/
; /**************************************************************/
; // 					MODE 2 SETUP
; /***************************************************************
; This routine is used to communicate whether to retrieve data
; from the card depending on the type of information transmitted
; in this mode.
; ***************************************************************/
; void UART0_MODE2_setup(unsigned char keyword, unsigned char parameter)
; {
	.dbline 719
;  if (uart_byte1 == 0 && buffer_free0 == 1 && uart_valid0 == 1){
	lds R2,_uart_byte1
	tst R2
	brne L111
	lds R24,_buffer_free0
	cpi R24,1
	brne L111
	lds R24,_uart_valid0
	cpi R24,1
	brne L111
	.dbline 719
	.dbline 720
;  	 uart_tx_data0 = CAT_ADDRESS_H;	 //MSB of CAT 552, the first byte
	ldi R24,130
	sts _uart_tx_data0,R24
	.dbline 721
; 	 buffer_free0 = 0;			 	 //new data ready for transmission
	clr R2
	sts _buffer_free0,R2
	.dbline 722
; 	 uart_byte1 = 1;			 	 //second byte is now ready for transmission
	ldi R24,1
	sts _uart_byte1,R24
	.dbline 723
; 	 }
	xjmp L112
L111:
	.dbline 724
;  else if (uart_byte1 == 1 && buffer_free0 == 1){
	lds R24,_uart_byte1
	cpi R24,1
	brne L113
	lds R24,_buffer_free0
	cpi R24,1
	brne L113
	.dbline 724
	.dbline 725
;  	 uart_tx_data0 = CAT_ADDRESS_L;	 //LSB of CAT 552, the second byte
	ldi R24,128
	sts _uart_tx_data0,R24
	.dbline 726
; 	 buffer_free0 = 0;			 	 //new data ready for transmission
	clr R2
	sts _buffer_free0,R2
	.dbline 727
; 	 uart_byte1 = 2;			 	 //third byte is now ready for transmission
	ldi R24,2
	sts _uart_byte1,R24
	.dbline 728
; 	 }
	xjmp L114
L113:
	.dbline 729
;  else if (uart_byte1 == 2 && buffer_free0 == 1){
	lds R24,_uart_byte1
	cpi R24,2
	brne L115
	lds R24,_buffer_free0
	cpi R24,1
	brne L115
	.dbline 729
	.dbline 730
; 	 uart_tx_data0 = STX;			 //start of message in the third byte
	ldi R24,2
	sts _uart_tx_data0,R24
	.dbline 731
; 	 buffer_free0 = 0;				 //new data ready for transmission
	clr R2
	sts _buffer_free0,R2
	.dbline 732
; 	 uart_byte1 = 3;				 //fourth byte is now ready for transmission
	ldi R24,3
	sts _uart_byte1,R24
	.dbline 733
; 	 }
	xjmp L116
L115:
	.dbline 734
;  else if (uart_byte1 == 3 && buffer_free0 == 1){
	lds R24,_uart_byte1
	cpi R24,3
	brne L117
	lds R24,_buffer_free0
	cpi R24,1
	brne L117
	.dbline 734
	.dbline 735
;  	 uart_tx_data0 = MESSAGE_LENGTH; //message length in the fourth byte
	ldi R24,2
	sts _uart_tx_data0,R24
	.dbline 736
; 	 buffer_free0 = 0;			 	 //new data ready for transmission
	clr R2
	sts _buffer_free0,R2
	.dbline 737
; 	 uart_byte1 = 4;			 	 //fifth byte is now ready for transmission
	ldi R24,4
	sts _uart_byte1,R24
	.dbline 738
; 	 }
	xjmp L118
L117:
	.dbline 739
;  else if (uart_byte1 == 4 && buffer_free0 == 1){
	lds R24,_uart_byte1
	cpi R24,4
	brne L119
	lds R24,_buffer_free0
	cpi R24,1
	brne L119
	.dbline 739
	.dbline 740
; 	 uart_tx_data0 = keyword;		 //keyword in the fifth byte
	sts _uart_tx_data0,R16
	.dbline 741
; 	 buffer_free0 = 0;				 //new data ready for transmission
	clr R2
	sts _buffer_free0,R2
	.dbline 742
; 	 uart_byte1 = 5;				 //sixth byte is now ready for transmission
	ldi R24,5
	sts _uart_byte1,R24
	.dbline 743
; 	 }
	xjmp L120
L119:
	.dbline 744
;  else if (uart_byte1 == 5 && buffer_free0 == 1){
	lds R24,_uart_byte1
	cpi R24,5
	brne L121
	lds R24,_buffer_free0
	cpi R24,1
	brne L121
	.dbline 744
	.dbline 745
;  	 uart_tx_data0 = parameter;	     //parameter in the sixth byte
	sts _uart_tx_data0,R18
	.dbline 746
; 	 buffer_free0 = 0;			 	 //new data ready for transmission
	clr R2
	sts _buffer_free0,R2
	.dbline 747
; 	 uart_byte1 = 6;			 	 //seventh byte is now ready for transmission
	ldi R24,6
	sts _uart_byte1,R24
	.dbline 748
; 	 }
	xjmp L122
L121:
	.dbline 749
;  else if (uart_byte1 == 6 && buffer_free0 == 1){
	lds R24,_uart_byte1
	cpi R24,6
	brne L123
	lds R24,_buffer_free0
	cpi R24,1
	brne L123
	.dbline 749
	.dbline 750
; 	 checksum = MESSAGE_LENGTH + keyword + parameter; //two's complement sum
	mov R24,R16
	subi R24,254    ; addi 2
	add R24,R18
	sts _checksum,R24
	.dbline 751
; 	 checksum ^= 0xFF;
	ldi R24,255
	ldi R25,0
	lds R2,_checksum
	clr R3
	sbrc R2,7
	com R3
	eor R2,R24
	eor R3,R25
	sts _checksum,R2
	.dbline 752
; 	 checksum++;
	lds R24,_checksum
	subi R24,255    ; addi 1
	sts _checksum,R24
	.dbline 754
; 	 
; 	 uart_tx_data0 = checksum;	//checksum in the seventh byte
	lds R2,_checksum
	sts _uart_tx_data0,R2
	.dbline 755
; 	 buffer_free0 = 0;			//new data ready for transmission
	clr R2
	sts _buffer_free0,R2
	.dbline 756
; 	 uart_byte1 = 7;			//reset data bytes
	ldi R24,7
	sts _uart_byte1,R24
	.dbline 757
; 	 }
L123:
L122:
L120:
L118:
L116:
L114:
L112:
	.dbline -2
L110:
	.dbline 0 ; func end
	ret
	.dbsym r parameter 18 c
	.dbsym r keyword 16 c
	.dbend
	.dbfunc e UART0_MODE3_setup _UART0_MODE3_setup fV
	.even
_UART0_MODE3_setup::
	.dbline -1
	.dbline 765
;  }
; /**************************************************************/
; // 					MODE 3 SETUP
; /***************************************************************
; This routine is not implemented yet.
; ***************************************************************/
; void UART0_MODE3_setup(void)
; {
	.dbline 766
;  if (uart_byte1 == 0 && buffer_free0 == 1){
	lds R2,_uart_byte1
	tst R2
	brne L126
	lds R24,_buffer_free0
	cpi R24,1
	brne L126
	.dbline 766
	.dbline 767
; 	 uart_tx_data0 = POLL_ADDRESS_H;	//checksum in the fifth byte
	ldi R24,130
	sts _uart_tx_data0,R24
	.dbline 768
; 	 buffer_free0 = 0;					//new data ready for transmission
	clr R2
	sts _buffer_free0,R2
	.dbline 769
; 	 uart_byte1 = 1;					//first byte is now ready for transmission
	ldi R24,1
	sts _uart_byte1,R24
	.dbline 770
; 	 }
	xjmp L127
L126:
	.dbline 771
;  else if (uart_byte1 == 1 && buffer_free0 == 1){
	lds R24,_uart_byte1
	cpi R24,1
	brne L128
	lds R24,_buffer_free0
	cpi R24,1
	brne L128
	.dbline 771
	.dbline 772
; 	 uart_tx_data0 = POLL_ADDRESS_L;	//checksum in the fifth byte
	ldi R24,129
	sts _uart_tx_data0,R24
	.dbline 773
; 	 buffer_free0 = 0;					//new data ready for transmission
	clr R2
	sts _buffer_free0,R2
	.dbline 774
; 	 uart_byte1 = 2;					//first byte is now ready for transmission
	ldi R24,2
	sts _uart_byte1,R24
	.dbline 775
; 	 }
	xjmp L129
L128:
	.dbline 776
;  else if (uart_byte1 == 2 && buffer_free0 == 1 && uart_valid0 == 1){
	lds R24,_uart_byte1
	cpi R24,2
	brne L130
	lds R24,_buffer_free0
	cpi R24,1
	brne L130
	lds R24,_uart_valid0
	cpi R24,1
	brne L130
	.dbline 776
	.dbline 777
;  	 uart_tx_data0 = CAT_ADDRESS_H;		  //message length in the second byte
	ldi R24,130
	sts _uart_tx_data0,R24
	.dbline 778
; 	 buffer_free0 = 0;			 		  //new data ready for transmission
	clr R2
	sts _buffer_free0,R2
	.dbline 779
; 	 uart_byte1 = 3;			 		  //second byte is now ready for transmission
	ldi R24,3
	sts _uart_byte1,R24
	.dbline 780
; 	 }
	xjmp L131
L130:
	.dbline 781
;  else if (uart_byte1 == 3 && buffer_free0 == 1){
	lds R24,_uart_byte1
	cpi R24,3
	brne L132
	lds R24,_buffer_free0
	cpi R24,1
	brne L132
	.dbline 781
	.dbline 782
; 	 uart_tx_data0 = CAT_ADDRESS_L;		  //message length in the second byte
	ldi R24,128
	sts _uart_tx_data0,R24
	.dbline 783
; 	 buffer_free0 = 0;					  //new data ready for transmission
	clr R2
	sts _buffer_free0,R2
	.dbline 784
; 	 uart_byte1 = 4;					  //first byte is now ready for transmission
	ldi R24,4
	sts _uart_byte1,R24
	.dbline 785
; 	 }
	xjmp L133
L132:
	.dbline 786
;  else if (uart_byte1 == 4 && buffer_free0 == 1){
	lds R24,_uart_byte1
	cpi R24,4
	brne L134
	lds R24,_buffer_free0
	cpi R24,1
	brne L134
	.dbline 786
	.dbline 787
;  	 uart_tx_data0 = TEN; 	 	 		  //message length in the second byte
	ldi R24,9
	sts _uart_tx_data0,R24
	.dbline 788
; 	 buffer_free0 = 0;			 		  //new data ready for transmission
	clr R2
	sts _buffer_free0,R2
	.dbline 789
; 	 uart_byte1 = 5;			 		  //second byte is now ready for transmission
	ldi R24,5
	sts _uart_byte1,R24
	.dbline 790
; 	 }
L134:
L133:
L131:
L129:
L127:
	.dbline -2
L125:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e UART0_MODE4_setup _UART0_MODE4_setup fV
;      parameter -> R18
;        keyword -> R16
	.even
_UART0_MODE4_setup::
	.dbline -1
	.dbline 800
; }
; /**************************************************************/
; // MODE 4 SETUP
; /***************************************************************
; This routine is used to communicate whether to set data
; from the card depending on the type of infromation transmitted
; in this mode.
; ***************************************************************/
; void UART0_MODE4_setup(unsigned char keyword, unsigned char parameter)
; {
	.dbline 801
;  if (uart_byte1 == 0 && buffer_free0 == 1 && uart_valid0 == 1){
	lds R2,_uart_byte1
	tst R2
	brne L137
	lds R24,_buffer_free0
	cpi R24,1
	brne L137
	lds R24,_uart_valid0
	cpi R24,1
	brne L137
	.dbline 801
	.dbline 802
;  	 uart_tx_data0 = CAT_ADDRESS_H;	 //MSB of CAT 552, the first byte
	ldi R24,130
	sts _uart_tx_data0,R24
	.dbline 803
; 	 buffer_free0 = 0;			 	 //new data ready for transmission
	clr R2
	sts _buffer_free0,R2
	.dbline 804
; 	 uart_byte1 = 1;			 	 //second byte is now ready for transmission
	ldi R24,1
	sts _uart_byte1,R24
	.dbline 805
; 	 }
	xjmp L138
L137:
	.dbline 806
;  else if (uart_byte1 == 1 && buffer_free0 == 1){
	lds R24,_uart_byte1
	cpi R24,1
	brne L139
	lds R24,_buffer_free0
	cpi R24,1
	brne L139
	.dbline 806
	.dbline 807
;  	 uart_tx_data0 = CAT_ADDRESS_L;	 //LSB of CAT 552, the second byte
	ldi R24,128
	sts _uart_tx_data0,R24
	.dbline 808
; 	 buffer_free0 = 0;			 	 //new data ready for transmission
	clr R2
	sts _buffer_free0,R2
	.dbline 809
; 	 uart_byte1 = 2;			 	 //third byte is now ready for transmission
	ldi R24,2
	sts _uart_byte1,R24
	.dbline 810
; 	 }
	xjmp L140
L139:
	.dbline 811
;  else if (uart_byte1 == 2 && buffer_free0 == 1){
	lds R24,_uart_byte1
	cpi R24,2
	brne L141
	lds R24,_buffer_free0
	cpi R24,1
	brne L141
	.dbline 811
	.dbline 812
; 	 uart_tx_data0 = STX;			 //start of message in the third byte
	ldi R24,2
	sts _uart_tx_data0,R24
	.dbline 813
; 	 buffer_free0 = 0;				 //new data ready for transmission
	clr R2
	sts _buffer_free0,R2
	.dbline 814
; 	 uart_byte1 = 3;				 //fourth byte is now ready for transmission
	ldi R24,3
	sts _uart_byte1,R24
	.dbline 815
; 	 }
	xjmp L142
L141:
	.dbline 816
;  else if (uart_byte1 == 3 && buffer_free0 == 1){
	lds R24,_uart_byte1
	cpi R24,3
	brne L143
	lds R24,_buffer_free0
	cpi R24,1
	brne L143
	.dbline 816
	.dbline 817
;  	 uart_tx_data0 = MESSAGE_LENGTH; //message length in the fourth byte
	ldi R24,2
	sts _uart_tx_data0,R24
	.dbline 818
; 	 buffer_free0 = 0;			 	 //new data ready for transmission
	clr R2
	sts _buffer_free0,R2
	.dbline 819
; 	 uart_byte1 = 4;			 	 //fifth byte is now ready for transmission
	ldi R24,4
	sts _uart_byte1,R24
	.dbline 820
; 	 }
	xjmp L144
L143:
	.dbline 821
;  else if (uart_byte1 == 4 && buffer_free0 == 1){
	lds R24,_uart_byte1
	cpi R24,4
	brne L145
	lds R24,_buffer_free0
	cpi R24,1
	brne L145
	.dbline 821
	.dbline 822
; 	 uart_tx_data0 = keyword;		 //keyword in the fifth byte
	sts _uart_tx_data0,R16
	.dbline 823
; 	 buffer_free0 = 0;				 //new data ready for transmission
	clr R2
	sts _buffer_free0,R2
	.dbline 824
; 	 uart_byte1 = 5;				 //sixth byte is now ready for transmission
	ldi R24,5
	sts _uart_byte1,R24
	.dbline 825
; 	 }
	xjmp L146
L145:
	.dbline 826
;  else if (uart_byte1 == 5 && buffer_free0 == 1){
	lds R24,_uart_byte1
	cpi R24,5
	brne L147
	lds R24,_buffer_free0
	cpi R24,1
	brne L147
	.dbline 826
	.dbline 827
;  	 uart_tx_data0 = parameter;	     //parameter in the sixth byte
	sts _uart_tx_data0,R18
	.dbline 828
; 	 buffer_free0 = 0;			 	 //new data ready for transmission
	clr R2
	sts _buffer_free0,R2
	.dbline 829
; 	 uart_byte1 = 6;			 	 //seventh byte is now ready for transmission
	ldi R24,6
	sts _uart_byte1,R24
	.dbline 830
; 	 }
	xjmp L148
L147:
	.dbline 831
;  else if (uart_byte1 == 6 && buffer_free0 == 1){
	lds R24,_uart_byte1
	cpi R24,6
	brne L149
	lds R24,_buffer_free0
	cpi R24,1
	brne L149
	.dbline 831
	.dbline 832
; 	 checksum = MESSAGE_LENGTH + keyword + parameter; //two's complement sum
	mov R24,R16
	subi R24,254    ; addi 2
	add R24,R18
	sts _checksum,R24
	.dbline 833
; 	 checksum ^= 0xFF;
	ldi R24,255
	ldi R25,0
	lds R2,_checksum
	clr R3
	sbrc R2,7
	com R3
	eor R2,R24
	eor R3,R25
	sts _checksum,R2
	.dbline 834
; 	 checksum++;
	lds R24,_checksum
	subi R24,255    ; addi 1
	sts _checksum,R24
	.dbline 836
; 	 
; 	 uart_tx_data0 = checksum;	//checksum in the seventh byte
	lds R2,_checksum
	sts _uart_tx_data0,R2
	.dbline 837
; 	 buffer_free0 = 0;			//new data ready for transmission
	clr R2
	sts _buffer_free0,R2
	.dbline 838
; 	 uart_byte1 = 7;			//reset data bytes
	ldi R24,7
	sts _uart_byte1,R24
	.dbline 839
; 	 }
L149:
L148:
L146:
L144:
L142:
L140:
L138:
	.dbline -2
L136:
	.dbline 0 ; func end
	ret
	.dbsym r parameter 18 c
	.dbsym r keyword 16 c
	.dbend
	.dbfunc e UART0_translate _UART0_translate fc
;              i -> <dead>
;      uartvalid -> R20
	.even
_UART0_translate::
	xcall push_gset1
	.dbline -1
	.dbline 843
;  }
; /***************************************************************/
; unsigned char UART0_translate(void)
; {
	.dbline 847
;  int i;
;  unsigned char uartvalid;
;  
;  if (uart_received0 == 1){
	lds R24,_uart_received0
	cpi R24,1
	breq X5
	xjmp L152
X5:
	.dbline 847
	.dbline 849
;  	//uartvalid = 1;					// data received is valid
; 	uart_received0 = 0;					// reset uart received flag
	clr R2
	sts _uart_received0,R2
	.dbline 850
;     com_counter0 = 0;					// reset the no com counter
	clr R3
	sts _com_counter0+1,R3
	sts _com_counter0,R2
	.dbline 851
; 	DATA_BYTE = 0x30 + uart_data0;		// received data   
	lds R24,_uart_data0
	subi R24,208    ; addi 48
	sts _DATA_BYTE,R24
	.dbline 853
; 	
; 	*(line2 + offset) = DATA_BYTE;
	lds R2,_line2
	lds R3,_line2+1
	lds R30,_offset
	clr R31
	add R30,R2
	adc R31,R3
	mov R2,R24
	std z+0,R2
	.dbline 854
; 	OPTREX_lcd_display(line1,line2);
	lds R18,_line2
	lds R19,_line2+1
	lds R16,_line1
	lds R17,_line1+1
	xcall _OPTREX_lcd_display
	.dbline 856
; 	
; 	if (offset == (N-2))
	lds R24,_offset
	cpi R24,15
	brne L154
	.dbline 857
; 	   offset = 0;
	clr R2
	sts _offset,R2
	xjmp L155
L154:
	.dbline 859
; 	else
; 	   offset++;
	lds R24,_offset
	subi R24,255    ; addi 1
	sts _offset,R24
L155:
	.dbline 863
; 	    
; 	// if in MODE 0, the user is trying to get into ACTIVE MODE
; 	
; 	if (MODE == 0){
	lds R2,_MODE
	tst R2
	brne L156
	.dbline 863
	.dbline 864
; 	   if (uart_data0 == BSY && uart_byte1 == 3){ //received SVC after POLL information
	lds R24,_uart_data0
	cpi R24,6
	brne L158
	lds R24,_uart_byte1
	cpi R24,3
	brne L158
	.dbline 864
	.dbline 865
; 	   	  uartvalid = 1; 	 	 		// data received is valid
	ldi R20,1
	.dbline 866
; 		  uart_byte1 = 0;				// resend data
	clr R2
	sts _uart_byte1,R2
	.dbline 867
; 		  MODE = 0;
	sts _MODE,R2
	.dbline 868
; 		  }
	xjmp L153
L158:
	.dbline 869
; 	   else if (uart_data0 == SVC && uart_byte1 == 3){ //received STX after TEN information
	lds R24,_uart_data0
	cpi R24,8
	brne L160
	lds R24,_uart_byte1
	cpi R24,3
	brne L160
	.dbline 869
	.dbline 870
; 	   	  uartvalid = 1;   	  	  	 	// data received is valid
	ldi R20,1
	.dbline 871
; 	   	  uart_byte1 = 0;				// send initial information
	clr R2
	sts _uart_byte1,R2
	.dbline 872
; 		  MODE = 1;	  					// active mode is ok, enter supervisory mode
	ldi R24,1
	sts _MODE,R24
	.dbline 873
; 		  }
	xjmp L153
L160:
	.dbline 874
; 	   else if (uart_data0 == ACK && uart_byte1 == 3){ //received STX after TEN information
	lds R24,_uart_data0
	cpi R24,4
	breq X6
	xjmp L153
X6:
	lds R24,_uart_byte1
	cpi R24,3
	breq X7
	xjmp L153
X7:
	.dbline 874
	.dbline 875
; 	   	  uartvalid = 1;   	  	  	 	// data received is valid
	ldi R20,1
	.dbline 876
; 	   	  uart_byte1 = 0;				// send initial information
	clr R2
	sts _uart_byte1,R2
	.dbline 877
; 		  MODE = 2;	  					// active mode is ok, enter supervisory mode
	ldi R24,2
	sts _MODE,R24
	.dbline 878
; 		  }
	.dbline 879
; 	}
	xjmp L153
L156:
	.dbline 883
; 	
; 	// if in MODE 1, the user is trying to get into ACTIVE MODE
; 	
; 	else if (MODE == 1){
	lds R24,_MODE
	cpi R24,1
	breq X8
	xjmp L164
X8:
	.dbline 883
	.dbline 884
; 	   if (uart_data0 == NAK && uart0_count == 0){
	lds R24,_uart_data0
	cpi R24,5
	brne L166
	lds R2,_uart0_count
	tst R2
	brne L166
	.dbline 884
	.dbline 885
; 	   	  uartvalid = 1;
	ldi R20,1
	.dbline 886
; 		  uart_byte1 = 0;
	clr R2
	sts _uart_byte1,R2
	.dbline 887
; 		  MODE = 0;
	sts _MODE,R2
	.dbline 888
; 		  }
	xjmp L153
L166:
	.dbline 889
; 	   else if (uart_data0 == SVC && uart0_count == 0){
	lds R24,_uart_data0
	cpi R24,8
	brne L168
	lds R2,_uart0_count
	tst R2
	brne L168
	.dbline 889
	.dbline 890
; 	   	  uartvalid = 1;
	ldi R20,1
	.dbline 891
; 		  uart_byte1 = 0;
	clr R2
	sts _uart_byte1,R2
	.dbline 892
; 		  MODE = 2;
	ldi R24,2
	sts _MODE,R24
	.dbline 893
; 		  }
	xjmp L153
L168:
	.dbline 894
; 	   else if (uart_data0 == STX && uart0_count == 0){
	lds R24,_uart_data0
	cpi R24,2
	brne L170
	lds R2,_uart0_count
	tst R2
	brne L170
	.dbline 894
	.dbline 895
; 	      uart0_stx_received = YES;
	ldi R24,1
	sts _uart0_stx_received,R24
	.dbline 896
; 		  uart0_count++;
	mov R24,R2
	subi R24,255    ; addi 1
	sts _uart0_count,R24
	.dbline 897
; 		  uartvalid = 1;
	ldi R20,1
	.dbline 898
; 		  }
	xjmp L153
L170:
	.dbline 899
; 	   else if (uart0_count == 1){
	lds R24,_uart0_count
	cpi R24,1
	brne L172
	.dbline 899
	.dbline 900
; 	   	  uart0_count++;  	 // increment the data count from message block
	subi R24,255    ; addi 1
	sts _uart0_count,R24
	.dbline 901
; 		  message_block = uart_data0 & 0x7F;
	lds R24,_uart_data0
	andi R24,127
	sts _message_block,R24
	.dbline 902
; 		  uartvalid = 1;
	ldi R20,1
	.dbline 903
; 		  }
	xjmp L153
L172:
	.dbline 904
; 	   else if ((uart0_count > 1) && (uart0_count != message_block)){
	ldi R24,1
	lds R2,_uart0_count
	cp R24,R2
	brsh L174
	lds R2,_message_block
	lds R3,_uart0_count
	cp R3,R2
	breq L174
	.dbline 904
	.dbline 905
; 	   	  uart0_count++;
	mov R24,R3
	subi R24,255    ; addi 1
	sts _uart0_count,R24
	.dbline 906
; 		  uartvalid = 1;
	ldi R20,1
	.dbline 907
; 		  }
	xjmp L153
L174:
	.dbline 908
; 	   else if (uart0_count == message_block){	  //send acknowledgment
	lds R2,_message_block
	lds R3,_uart0_count
	cp R3,R2
	brne L176
	.dbline 908
	.dbline 909
; 	      uartvalid = 1;
	ldi R20,1
	.dbline 910
; 		  uart_byte1 = 1;
	ldi R24,1
	sts _uart_byte1,R24
	.dbline 911
; 		  MODE = 1;
	sts _MODE,R24
	.dbline 912
; 		  uart0_stx_received = NO;
	clr R2
	sts _uart0_stx_received,R2
	.dbline 913
; 		  }
	xjmp L153
L176:
	.dbline 914
; 	   else{
	.dbline 915
; 	   	  uart0_count = 0; 	 // reset message block
	clr R2
	sts _uart0_count,R2
	.dbline 916
; 		  MODE = 0;
	sts _MODE,R2
	.dbline 918
; 		  //uart_byte1 = 3;
; 		  uartvalid = 1;
	ldi R20,1
	.dbline 919
; 		  }
	.dbline 920
; 	}
	xjmp L153
L164:
	.dbline 924
; 	
; 	// if in MODE 2, the user is trying to get into SUPERVISORY MODE
; 	
; 	else if (MODE == 2){
	lds R24,_MODE
	cpi R24,2
	brne L178
	.dbline 924
	.dbline 925
; 		if (uart_data0 == ACK && uart_byte1 == 3){ //received ACK after checksum information
	lds R24,_uart_data0
	cpi R24,4
	brne L180
	lds R24,_uart_byte1
	cpi R24,3
	brne L180
	.dbline 925
	.dbline 926
; 		   uartvalid = 1; 	  	 	    // data received is valid
	ldi R20,1
	.dbline 927
; 		   }
	xjmp L153
L180:
	.dbline 928
; 		else if (uart_data0 == NAK && uart_byte1 == 3){ //received NAK after checksum information
	lds R24,_uart_data0
	cpi R24,5
	brne L182
	lds R24,_uart_byte1
	cpi R24,3
	brne L182
	.dbline 928
	.dbline 929
; 		   uartvalid = 1; 	  	 	    // data received is valid
	ldi R20,1
	.dbline 930
; 		   uart_byte1 = 0;				// resend data
	clr R2
	sts _uart_byte1,R2
	.dbline 931
; 		   }
	xjmp L153
L182:
	.dbline 932
; 		else if (uart_data0 == ACK && uart_byte1 == 7){ //received ACK after checksum information
	lds R24,_uart_data0
	cpi R24,4
	brne L184
	lds R24,_uart_byte1
	cpi R24,7
	brne L184
	.dbline 932
	.dbline 934
; 		   // use data from CAT 552
; 		   uartvalid = 1; 	  	 	    // data received is valid
	ldi R20,1
	.dbline 935
; 		   MODE = 1;   			   		// go back to ACTIVE mode
	ldi R24,1
	sts _MODE,R24
	.dbline 936
; 		   uart_byte1 = 0;
	clr R2
	sts _uart_byte1,R2
	.dbline 937
; 		   }
	xjmp L153
L184:
	.dbline 938
; 		else if (uart_data0 == NAK && uart_byte1 == 7){ //received NAK after checksum information
	lds R24,_uart_data0
	cpi R24,5
	brne L153
	lds R24,_uart_byte1
	cpi R24,7
	brne L153
	.dbline 938
	.dbline 940
; 		   // data is not good, not sure what to do
; 		   uartvalid = 1;	   	   	    // data received is valid
	ldi R20,1
	.dbline 941
; 		   uart_byte1 = 0;				// resend data for ACTIVE mode
	clr R2
	sts _uart_byte1,R2
	.dbline 942
; 		   MODE = 0;  					// go back to ACTIVE mode
	sts _MODE,R2
	.dbline 943
; 		   }
	.dbline 944
; 	}
	xjmp L153
L178:
	.dbline 946
; 	
;  	else if (MODE == 3){
	lds R24,_MODE
	cpi R24,3
	brne L153
	.dbline 946
	.dbline 947
; 	   if (uart_data0 == SVC && uart_byte1 == 2) //received SVC after POLL information
	lds R24,_uart_data0
	cpi R24,8
	brne L190
	lds R24,_uart_byte1
	cpi R24,2
	brne L190
	.dbline 948
; 	   	  uartvalid = 1; 	 	 		// data received is valid
	ldi R20,1
	xjmp L153
L190:
	.dbline 949
; 	   else if (uart_data0 == BSY && uart_byte1 == 2) //received BSY after POLL information
	lds R24,_uart_data0
	cpi R24,6
	brne L192
	lds R24,_uart_byte1
	cpi R24,2
	brne L192
	.dbline 951
; 	   	  // not sure what to do if busy
; 		  uartvalid = 1;   	  	 		// data received is valid
	ldi R20,1
	xjmp L153
L192:
	.dbline 952
; 	   else if (uart_data0 == STX && uart_byte1 == 5){ //received STX after TEN information
	lds R24,_uart_data0
	cpi R24,2
	brne L153
	lds R24,_uart_byte1
	cpi R24,5
	brne L153
	.dbline 952
	.dbline 953
; 	   	  uartvalid = 1;   	  	  	 	// data received is valid
	ldi R20,1
	.dbline 954
; 	   	  MODE = 1;	  					// active mode is ok, enter supervisory mode
	ldi R24,1
	sts _MODE,R24
	.dbline 955
; 		  }
	.dbline 956
; 	}
	.dbline 957
;  }
	xjmp L153
L152:
	.dbline 959
;  else 
;   	uartvalid = 0;				// data received was not valid
	clr R20
L153:
	.dbline 961
; 
;  return uartvalid;
	mov R16,R20
	.dbline -2
L151:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbsym l i 1 I
	.dbsym r uartvalid 20 c
	.dbend
	.dbfunc e READ_ENCODER1 _READ_ENCODER1 fc
;              i -> R16
	.even
_READ_ENCODER1::
	.dbline -1
	.dbline 999
; }
; /******** THIS IS THE END OF THE UART0 SUBROUTINES ***************/
; 
; /****************************************************************/
; /*						This is for the UART1					*/
; /****************************************************************
; void UART1_buffer(void)
; {
;   if (data_count != 0){
;     data_count--;							 //reduce data count
; 	if ((buffer_in == 0) && (uart_data1[buffer_in] == 0xCF) && (uart_data1[RECEIVE_BUFFER] == 0x02)){
; 	   	  // received framing byte
; 		  buffer_out = 0;	  //next byte should be first byte in metadata
; 		  COLLECT_DATA = YES;
; 		  }
; 	else if ((buffer_in != 0) && (uart_data1[buffer_in] == 0xCF) && (uart_data1[buffer_in - 1] == 0x02)){
; 	   	  // received framing byte
; 		  buffer_out = 0;	  //next byte should be first byte in metadata
; 		  COLLECT_DATA = YES;
; 		  }
; 	else if (COLLECT_DATA == YES){
; 		 DATA_OUT[buffer_out] = uart_data1[buffer_in];	 //take data out of buffer
;   		 buffer_out++;							 //increase buffer index
; 	
;   		   if (buffer_in == DATA_BUFFER){
;   	   	   	  buffer_in = 0;				  	 //reset index of buffer
; 		   	  COLLECT_DATA = NO;				 //no more data
; 		   	  }
;   		   else
;   	   	   	  buffer_in++;  				  	 //increment index of buffer
; 		 }
;   }
; }    
;  /****************************************************************/
; /*	This is the section for the SHAFT Encoder 1					*/
; /****************************************************************/
; unsigned char READ_ENCODER1(void)
; {
	.dbline 1004
; 	 unsigned char i;
; 	 
; 	 /* Read Portc pins */
; 
; 	 i = PINC;
	in R16,0x13
	.dbline 1006
; 	 
; 	 return i;
	.dbline -2
L196:
	.dbline 0 ; func end
	ret
	.dbsym r i 16 c
	.dbend
	.dbfunc e TRANSLATE_ENCODER1 _TRANSLATE_ENCODER1 fV
;       encoder1 -> R16
	.even
_TRANSLATE_ENCODER1::
	.dbline -1
	.dbline 1010
; }	 
; /**************************************************************/
; void TRANSLATE_ENCODER1(unsigned char encoder1)
; {
	.dbline 1011
; 	 if ((encoder1 & 0x04) == 0){
	sbrc R16,2
	rjmp L198
	.dbline 1011
	.dbline 1012
; 	 	if (release1 == 0 && switch1 == 0){
	lds R2,_release1
	tst R2
	brne L199
	lds R2,_switch1
	lds R3,_switch1+1
	tst R2
	brne L199
	tst R3
	brne L199
X9:
	.dbline 1012
	.dbline 1013
; 		   switch1 = 1;	   // encoder1 switch is pressed
	ldi R24,1
	ldi R25,0
	sts _switch1+1,R25
	sts _switch1,R24
	.dbline 1014
; 		   } 
	.dbline 1015
; 		}
	xjmp L199
L198:
	.dbline 1016
; 	 	else{
	.dbline 1017
; 			if (switch1 == 1)
	lds R24,_switch1
	lds R25,_switch1+1
	cpi R24,1
	ldi R30,0
	cpc R25,R30
	brne L202
	.dbline 1018
; 		   	   release1 = 1;
	ldi R24,1
	sts _release1,R24
L202:
	.dbline 1019
L199:
	.dbline -2
L197:
	.dbline 0 ; func end
	ret
	.dbsym r encoder1 16 c
	.dbend
	.dbfunc e DEBOUNCE_ENCODER1 _DEBOUNCE_ENCODER1 fV
	.even
_DEBOUNCE_ENCODER1::
	.dbline -1
	.dbline 1023
; 		}
; }
; /**************************************************************/
; void DEBOUNCE_ENCODER1(void)
; {
	.dbline 1024
;  if (release1 == 1){
	lds R24,_release1
	cpi R24,1
	brne L205
	.dbline 1024
	.dbline 1025
;  	if (switch1_counter < SWITCH1_DEBOUNCE)
	lds R24,_switch1_counter
	cpi R24,255
	brsh L207
	.dbline 1026
; 	   ++switch1_counter;
	subi R24,255    ; addi 1
	sts _switch1_counter,R24
	xjmp L208
L207:
	.dbline 1027
; 	else{
	.dbline 1028
; 		switch1_counter = 0;
	clr R2
	sts _switch1_counter,R2
	.dbline 1029
; 		release1 = 0;
	sts _release1,R2
	.dbline 1030
; 		switch1 = 0;
	clr R3
	sts _switch1+1,R3
	sts _switch1,R2
	.dbline 1031
; 		}
L208:
	.dbline 1032
L205:
	.dbline -2
L204:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e TRANSLATE_SHAFT_ENCODER1 _TRANSLATE_SHAFT_ENCODER1 fV
;       encoder1 -> R16
	.even
_TRANSLATE_SHAFT_ENCODER1::
	xcall push_gset1
	.dbline -1
	.dbline 1036
; 	}
; }
; /**************************************************************/
; void TRANSLATE_SHAFT_ENCODER1(unsigned char encoder1)
; {
	.dbline 1037
	mov R20,R16
	clr R21
	andi R20,3
	andi R21,0
	cpi R20,0
	cpc R20,R21
	breq L213
X10:
	cpi R20,1
	ldi R30,0
	cpc R21,R30
	breq L214
	cpi R20,2
	ldi R30,0
	cpc R21,R30
	breq L215
	xjmp L210
X11:
	.dbline 1037
; 	 switch (encoder1 & 0x03){
L213:
	.dbline 1039
; 	 case 0:
; 	 	shaft_encoder1 = 0;	   // encoder1 switch is pressed
	clr R2
	sts _shaft_encoder1,R2
	.dbline 1040
; 		break;
	xjmp L211
L214:
	.dbline 1042
; 	 case 1:
; 	 	shaft_encoder1 = 2;
	ldi R24,2
	sts _shaft_encoder1,R24
	.dbline 1043
; 		break;
	xjmp L211
L215:
	.dbline 1045
; 	 case 2:
; 	 	shaft_encoder1 = 1;
	ldi R24,1
	sts _shaft_encoder1,R24
	.dbline 1046
; 		break;
	xjmp L211
L210:
	.dbline 1048
	ldi R24,3
	sts _shaft_encoder1,R24
	.dbline 1049
L211:
	.dbline -2
L209:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbsym r encoder1 16 c
	.dbend
	.dbfunc e PROCESS_SHAFT_ENCODER1 _PROCESS_SHAFT_ENCODER1 fV
	.area func_lit(rom, con, rel)
L251:
	.word `L220
	.word `L221
	.word `L222
	.word `L223
	.word `L224
	.word `L225
	.word `L226
	.word `L227
	.word `L228
	.word `L229
	.word `L230
	.word `L231
	.word `L232
	.word `L233
	.word `L234
	.word `L235
	.word `L236
	.word `L237
	.word `L238
	.word `L239
	.word `L240
	.word `L241
	.word `L242
	.word `L243
	.word `L244
	.word `L245
	.word `L246
	.word `L247
	.word `L248
	.word `L249
	.word `L250
	.area text(rom, con, rel)
	.dbfile H:\ams4e\Software\DOLBYC~1\working\dolby_com.c
;          shaft -> R20
	.even
_PROCESS_SHAFT_ENCODER1::
	xcall push_gset1
	mov R20,R16
	.dbline -1
	.dbline 1053
; 	 default:
; 	 	shaft_encoder1 = 3;
; 		}	
; }
; /***************************************************************/
; void PROCESS_SHAFT_ENCODER1(unsigned char shaft)
; {
	.dbline 1056
	mov R2,R20
	clr R3
	lds R20,_encoder_state1
	clr R21
	add R20,R2
	adc R21,R3
	cpi R20,0
	ldi R30,0
	cpc R21,R30
	brge X13
	xjmp L217
X13:
	ldi R24,30
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brge X14
	xjmp L217
X14:
	ldi R16,2
	ldi R17,0
	movw R18,R20
	xcall empy16s
	movw R30,R16
	ldi R24,<L251
	ldi R25,>L251
	add R30,R24
	adc R31,R25
	lpm R0,Z+
	lpm R1,Z
	movw R30,R0
	ijmp
X12:
	.dbline 1056
; 	// i is the state machine status 
; 	 
; 	 switch (encoder_state1+shaft){
L220:
	.dbline 1058
; 	 case 0:
; 	 	  encoder_state1 = 0;
	clr R2
	sts _encoder_state1,R2
	.dbline 1059
; 		  break;
	xjmp L218
L221:
	.dbline 1061
; 	 case 1:
; 	 	  encoder_state1 = 20;
	ldi R24,20
	sts _encoder_state1,R24
	.dbline 1062
; 		  break;
	xjmp L218
L222:
	.dbline 1064
; 	 case 2: 
; 	 	  encoder_state1 = 8;
	ldi R24,8
	sts _encoder_state1,R24
	.dbline 1065
; 		  encoder_action1 = 1;
	ldi R24,1
	sts _encoder_action1,R24
	.dbline 1066
; 		  break;
	xjmp L218
L223:
	.dbline 1068
; 	 case 3:
; 	 	  encoder_state1 = 0;
	clr R2
	sts _encoder_state1,R2
	.dbline 1069
; 		  break;
	xjmp L218
L224:
	.dbline 1073
; 
; 
; 	 case 4:
; 	 	  encoder_state1 = 0;
	clr R2
	sts _encoder_state1,R2
	.dbline 1074
; 		  break;
	xjmp L218
L225:
	.dbline 1076
; 	 case 5:
; 	 	  encoder_state1 = 4;
	ldi R24,4
	sts _encoder_state1,R24
	.dbline 1077
; 		  break;
	xjmp L218
L226:
	.dbline 1079
; 	 case 6:
; 	 	  encoder_state1 = 4;
	ldi R24,4
	sts _encoder_state1,R24
	.dbline 1080
; 		  break;
	xjmp L218
L227:
	.dbline 1082
; 	 case 7:
; 	 	  encoder_state1 = 28;
	ldi R24,28
	sts _encoder_state1,R24
	.dbline 1083
; 		  break;
	xjmp L218
L228:
	.dbline 1087
; 
; 
; 	 case 8:
; 	 	  encoder_state1 = 16;
	ldi R24,16
	sts _encoder_state1,R24
	.dbline 1088
; 		  break;
	xjmp L218
L229:
	.dbline 1090
; 	 case 9:
; 	 	  encoder_state1 = 8;
	ldi R24,8
	sts _encoder_state1,R24
	.dbline 1091
; 		  break;
	xjmp L218
L230:
	.dbline 1093
; 	 case 10:
; 	 	  encoder_state1 = 8;
	ldi R24,8
	sts _encoder_state1,R24
	.dbline 1094
; 		  break;
	xjmp L218
L231:
	.dbline 1096
; 	 case 11:
; 	 	  encoder_state1 = 12;
	ldi R24,12
	sts _encoder_state1,R24
	.dbline 1097
; 		  break;
	xjmp L218
L232:
	.dbline 1101
; 
; 
; 	 case 12:
; 	 	  encoder_state1 = 12;
	ldi R24,12
	sts _encoder_state1,R24
	.dbline 1102
; 		  break;
	xjmp L218
L233:
	.dbline 1104
; 	 case 13:
; 	 	  encoder_state1 = 4;
	ldi R24,4
	sts _encoder_state1,R24
	.dbline 1105
; 		  break;
	xjmp L218
L234:
	.dbline 1107
; 	 case 14:
; 	 	  encoder_state1 = 24;
	ldi R24,24
	sts _encoder_state1,R24
	.dbline 1108
; 		  break;
	xjmp L218
L235:
	.dbline 1110
; 	 case 15:
; 	 	  encoder_state1 = 12;
	ldi R24,12
	sts _encoder_state1,R24
	.dbline 1111
; 		  break;
	xjmp L218
L236:
	.dbline 1115
; 
; 
; 	 case 16:
; 	 	  encoder_state1 = 16;
	ldi R24,16
	sts _encoder_state1,R24
	.dbline 1116
; 		  break;
	xjmp L218
L237:
	.dbline 1118
; 	 case 17:
; 	 	  encoder_state1 = 20;
	ldi R24,20
	sts _encoder_state1,R24
	.dbline 1119
; 		  encoder_action1 = 2;
	ldi R24,2
	sts _encoder_action1,R24
	.dbline 1120
; 		  break;
	xjmp L218
L238:
	.dbline 1122
; 	 case 18:
; 	 	  encoder_state1 = 8;
	ldi R24,8
	sts _encoder_state1,R24
	.dbline 1123
; 		  break;
	xjmp L218
L239:
	.dbline 1125
; 	 case 19:
; 	 	  encoder_state1 = 16;
	ldi R24,16
	sts _encoder_state1,R24
	.dbline 1126
; 		  break;
	xjmp L218
L240:
	.dbline 1130
; 
; 
; 	 case 20:
; 	 	  encoder_state1 = 0;
	clr R2
	sts _encoder_state1,R2
	.dbline 1131
; 		  break;
	xjmp L218
L241:
	.dbline 1133
; 	 case 21:
; 	 	  encoder_state1 = 20;
	ldi R24,20
	sts _encoder_state1,R24
	.dbline 1134
; 		  break;
	xjmp L218
L242:
	.dbline 1136
; 	 case 22:
; 	 	  encoder_state1 = 20;
	ldi R24,20
	sts _encoder_state1,R24
	.dbline 1137
; 		  break;
	xjmp L218
L243:
	.dbline 1139
; 	 case 23:
; 	 	  encoder_state1 = 28;
	ldi R24,28
	sts _encoder_state1,R24
	.dbline 1140
; 		  break;
	xjmp L218
L244:
	.dbline 1144
; 
; 
; 	 case 24:
; 	 	  encoder_state1 = 16;
	ldi R24,16
	sts _encoder_state1,R24
	.dbline 1145
; 		  break;
	xjmp L218
L245:
	.dbline 1147
; 	 case 25:
; 	 	  encoder_state1 = 24;
	ldi R24,24
	sts _encoder_state1,R24
	.dbline 1148
; 		  break;
	xjmp L218
L246:
	.dbline 1150
; 	 case 26:
; 	 	  encoder_state1 = 24;
	ldi R24,24
	sts _encoder_state1,R24
	.dbline 1151
; 		  break;
	xjmp L218
L247:
	.dbline 1153
; 	 case 27:
; 	 	  encoder_state1 = 12;
	ldi R24,12
	sts _encoder_state1,R24
	.dbline 1154
; 		  break;
	xjmp L218
L248:
	.dbline 1158
; 
; 
; 	 case 28:
; 	 	  encoder_state1 = 28;
	ldi R24,28
	sts _encoder_state1,R24
	.dbline 1159
; 		  break;
	xjmp L218
L249:
	.dbline 1161
; 	 case 29:
; 	 	  encoder_state1 = 4;
	ldi R24,4
	sts _encoder_state1,R24
	.dbline 1162
; 		  break;
	xjmp L218
L250:
	.dbline 1164
; 	 case 30:
; 	 	  encoder_state1 = 24;
	ldi R24,24
	sts _encoder_state1,R24
	.dbline 1165
; 		  break;
	xjmp L218
L217:
	.dbline 1167
	ldi R24,28
	sts _encoder_state1,R24
	.dbline 1168
L218:
	.dbline -2
L216:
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
	.dbline 1172
; 	 default:
; 	 	  encoder_state1 = 28;
; 	}
; }
; /**************************************************************/
; signed char TEST_ENCODER1(signed char encoder_status)
; {
	.dbline 1173
; 	 if (encoder_status == 1){		// portb,0
	cpi R16,1
	brne L253
	.dbline 1173
	.dbline 1174
; 	 	PORTB |= 0x01;	   // encoder1 switch is pressed
	sbi 0x18,0
	.dbline 1177
; 	 	//sprintf(line2,"Encoder 1 CKWSE ");
; 		//OPTREX_lcd_display(line1,line2);
; 		}
	xjmp L254
L253:
	.dbline 1178
; 	else if (encoder_status == 2){
	cpi R16,2
	brne L255
	.dbline 1178
	.dbline 1179
; 		PORTB &= ~0x01;	   // encoder1 switch is not pressed
	cbi 0x18,0
	.dbline 1182
; 		//sprintf(line2,"Encoder 1 CCKWSE");
; 		//OPTREX_lcd_display(line1,line2);
; 		}
L255:
L254:
	.dbline 1183
; 	encoder_status = 0;
	clr R16
	.dbline 1184
; 	return encoder_status;
	.dbline -2
L252:
	.dbline 0 ; func end
	ret
	.dbsym r encoder_status 16 C
	.dbend
	.dbfunc e READ_ENCODER2 _READ_ENCODER2 fc
;              i -> R16
	.even
_READ_ENCODER2::
	.dbline -1
	.dbline 1192
; }
; /***** THIS IS THE END OF THE SHAFT ENCODER 1 SUBROUTINES ******/
; 
; /***************************************************************/
; /*	This is the section for the SHAFT Encoder 2	       */
; /***************************************************************/
; unsigned char READ_ENCODER2(void)
; {
	.dbline 1197
; 	 unsigned char i;
; 	 
; 	  /* Read Porte pins */
; 
; 	 i = PINE;
	in R16,0x1
	.dbline 1199
; 	 
; 	 return i;
	.dbline -2
L257:
	.dbline 0 ; func end
	ret
	.dbsym r i 16 c
	.dbend
	.dbfunc e TRANSLATE_ENCODER2 _TRANSLATE_ENCODER2 fV
;       encoder2 -> R16
	.even
_TRANSLATE_ENCODER2::
	.dbline -1
	.dbline 1203
; }	 	 
; /**************************************************************/
; void TRANSLATE_ENCODER2(unsigned char encoder2)
; {
	.dbline 1204
; 	 if ((encoder2 & 0x10) == 0){
	sbrc R16,4
	rjmp L259
	.dbline 1204
	.dbline 1205
; 	  	if (release2 == 0 && switch2 == 0){
	lds R2,_release2
	tst R2
	brne L260
	lds R2,_switch2
	lds R3,_switch2+1
	tst R2
	brne L260
	tst R3
	brne L260
X15:
	.dbline 1205
	.dbline 1206
; 		   switch2 = 1;	   // encoder2 switch is pressed
	ldi R24,1
	ldi R25,0
	sts _switch2+1,R25
	sts _switch2,R24
	.dbline 1208
; 		   //need to store previous data for volume
; 		}
	.dbline 1209
; 	}
	xjmp L260
L259:
	.dbline 1210
; 	else{
	.dbline 1212
; 		//switch2 = 0;	   // encoder2 switch is not pressed
; 		if (switch2 == 1)
	lds R24,_switch2
	lds R25,_switch2+1
	cpi R24,1
	ldi R30,0
	cpc R25,R30
	brne L263
	.dbline 1213
; 		   release2 = 1;
	ldi R24,1
	sts _release2,R24
L263:
	.dbline 1214
L260:
	.dbline -2
L258:
	.dbline 0 ; func end
	ret
	.dbsym r encoder2 16 c
	.dbend
	.dbfunc e DEBOUNCE_ENCODER2 _DEBOUNCE_ENCODER2 fV
	.even
_DEBOUNCE_ENCODER2::
	.dbline -1
	.dbline 1218
; 	}
; }	
; /**************************************************************/
; void DEBOUNCE_ENCODER2(void)
; {
	.dbline 1219
;  if (release2 == 1){
	lds R24,_release2
	cpi R24,1
	brne L266
	.dbline 1219
	.dbline 1220
;  	if (switch2_counter < SWITCH2_DEBOUNCE)
	lds R24,_switch2_counter
	cpi R24,255
	brsh L268
	.dbline 1221
; 	   ++switch2_counter;
	subi R24,255    ; addi 1
	sts _switch2_counter,R24
	xjmp L269
L268:
	.dbline 1222
; 	else{
	.dbline 1223
; 		switch2_counter = 0;
	clr R2
	sts _switch2_counter,R2
	.dbline 1224
; 		release2 = 0;
	sts _release2,R2
	.dbline 1225
; 		switch2 = 0;
	clr R3
	sts _switch2+1,R3
	sts _switch2,R2
	.dbline 1226
; 		}
L269:
	.dbline 1227
L266:
	.dbline -2
L265:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e TRANSLATE_SHAFT_ENCODER2 _TRANSLATE_SHAFT_ENCODER2 fV
;       encoder2 -> R16
	.even
_TRANSLATE_SHAFT_ENCODER2::
	xcall push_gset1
	.dbline -1
	.dbline 1231
; 	}
; }
; /**************************************************************/
; void TRANSLATE_SHAFT_ENCODER2(unsigned char encoder2)
; {
	.dbline 1232
; 	 switch (encoder2 & 0x0C){
	mov R20,R16
	clr R21
	andi R20,12
	andi R21,0
	cpi R20,4
	ldi R30,0
	cpc R21,R30
	breq L275
	ldi R24,4
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brlt L278
L277:
	cpi R20,0
	cpc R20,R21
	breq L274
X16:
	xjmp L271
L278:
	cpi R20,8
	ldi R30,0
	cpc R21,R30
	breq L276
	xjmp L271
X17:
	.dbline 1232
L274:
	.dbline 1234
; 	 case 0:
; 	 	shaft_encoder2 = 0;	   // encoder1 switch is pressed
	clr R2
	sts _shaft_encoder2,R2
	.dbline 1235
; 		break;
	xjmp L272
L275:
	.dbline 1237
; 	 case 4:
; 	 	shaft_encoder2 = 1;
	ldi R24,1
	sts _shaft_encoder2,R24
	.dbline 1238
; 		break;
	xjmp L272
L276:
	.dbline 1240
; 	 case 8:
; 	 	shaft_encoder2 = 2;
	ldi R24,2
	sts _shaft_encoder2,R24
	.dbline 1241
; 		break;
	xjmp L272
L271:
	.dbline 1243
	ldi R24,3
	sts _shaft_encoder2,R24
	.dbline 1244
L272:
	.dbline -2
L270:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbsym r encoder2 16 c
	.dbend
	.dbfunc e PROCESS_SHAFT_ENCODER2 _PROCESS_SHAFT_ENCODER2 fV
	.area func_lit(rom, con, rel)
L314:
	.word `L283
	.word `L284
	.word `L285
	.word `L286
	.word `L287
	.word `L288
	.word `L289
	.word `L290
	.word `L291
	.word `L292
	.word `L293
	.word `L294
	.word `L295
	.word `L296
	.word `L297
	.word `L298
	.word `L299
	.word `L300
	.word `L301
	.word `L302
	.word `L303
	.word `L304
	.word `L305
	.word `L306
	.word `L307
	.word `L308
	.word `L309
	.word `L310
	.word `L311
	.word `L312
	.word `L313
	.area text(rom, con, rel)
	.dbfile H:\ams4e\Software\DOLBYC~1\working\dolby_com.c
;          shaft -> R20
	.even
_PROCESS_SHAFT_ENCODER2::
	xcall push_gset1
	mov R20,R16
	.dbline -1
	.dbline 1249
; 	 default:
; 	 	shaft_encoder2 = 3;
; 		}	
; }		
; 
; /***************************************************************/
; void PROCESS_SHAFT_ENCODER2(unsigned char shaft)
; {
	.dbline 1252
	mov R2,R20
	clr R3
	lds R20,_encoder_state2
	clr R21
	add R20,R2
	adc R21,R3
	cpi R20,0
	ldi R30,0
	cpc R21,R30
	brge X19
	xjmp L280
X19:
	ldi R24,30
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brge X20
	xjmp L280
X20:
	ldi R16,2
	ldi R17,0
	movw R18,R20
	xcall empy16s
	movw R30,R16
	ldi R24,<L314
	ldi R25,>L314
	add R30,R24
	adc R31,R25
	lpm R0,Z+
	lpm R1,Z
	movw R30,R0
	ijmp
X18:
	.dbline 1252
; 	// i is the state machine status 
; 	 
; 	 switch (encoder_state2+shaft){
L283:
	.dbline 1254
; 	 case 0:
; 	 	  encoder_state2 = 0;
	clr R2
	sts _encoder_state2,R2
	.dbline 1255
; 		  break;
	xjmp L281
L284:
	.dbline 1257
; 	 case 1:
; 	 	  encoder_state2 = 20;
	ldi R24,20
	sts _encoder_state2,R24
	.dbline 1258
; 		  break;
	xjmp L281
L285:
	.dbline 1260
; 	 case 2: 
; 	 	  encoder_state2 = 8;
	ldi R24,8
	sts _encoder_state2,R24
	.dbline 1261
; 		  encoder_action2 = 1;
	ldi R24,1
	sts _encoder_action2,R24
	.dbline 1262
; 		  break;
	xjmp L281
L286:
	.dbline 1264
; 	 case 3:
; 	 	  encoder_state2 = 0;
	clr R2
	sts _encoder_state2,R2
	.dbline 1265
; 		  break;
	xjmp L281
L287:
	.dbline 1269
; 
; 
; 	 case 4:
; 	 	  encoder_state2 = 0;
	clr R2
	sts _encoder_state2,R2
	.dbline 1270
; 		  break;
	xjmp L281
L288:
	.dbline 1272
; 	 case 5:
; 	 	  encoder_state2 = 4;
	ldi R24,4
	sts _encoder_state2,R24
	.dbline 1273
; 		  break;
	xjmp L281
L289:
	.dbline 1275
; 	 case 6:
; 	 	  encoder_state2 = 4;
	ldi R24,4
	sts _encoder_state2,R24
	.dbline 1276
; 		  break;
	xjmp L281
L290:
	.dbline 1278
; 	 case 7:
; 	 	  encoder_state2 = 28;
	ldi R24,28
	sts _encoder_state2,R24
	.dbline 1279
; 		  break;
	xjmp L281
L291:
	.dbline 1283
; 
; 
; 	 case 8:
; 	 	  encoder_state2 = 16;
	ldi R24,16
	sts _encoder_state2,R24
	.dbline 1284
; 		  break;
	xjmp L281
L292:
	.dbline 1286
; 	 case 9:
; 	 	  encoder_state2 = 8;
	ldi R24,8
	sts _encoder_state2,R24
	.dbline 1287
; 		  break;
	xjmp L281
L293:
	.dbline 1289
; 	 case 10:
; 	 	  encoder_state2 = 8;
	ldi R24,8
	sts _encoder_state2,R24
	.dbline 1290
; 		  break;
	xjmp L281
L294:
	.dbline 1292
; 	 case 11:
; 	 	  encoder_state2 = 12;
	ldi R24,12
	sts _encoder_state2,R24
	.dbline 1293
; 		  break;
	xjmp L281
L295:
	.dbline 1297
; 
; 
; 	 case 12:
; 	 	  encoder_state2 = 12;
	ldi R24,12
	sts _encoder_state2,R24
	.dbline 1298
; 		  break;
	xjmp L281
L296:
	.dbline 1300
; 	 case 13:
; 	 	  encoder_state2 = 4;
	ldi R24,4
	sts _encoder_state2,R24
	.dbline 1301
; 		  break;
	xjmp L281
L297:
	.dbline 1303
; 	 case 14:
; 	 	  encoder_state2 = 24;
	ldi R24,24
	sts _encoder_state2,R24
	.dbline 1304
; 		  break;
	xjmp L281
L298:
	.dbline 1306
; 	 case 15:
; 	 	  encoder_state2 = 12;
	ldi R24,12
	sts _encoder_state2,R24
	.dbline 1307
; 		  break;
	xjmp L281
L299:
	.dbline 1311
; 
; 
; 	 case 16:
; 	 	  encoder_state2 = 16;
	ldi R24,16
	sts _encoder_state2,R24
	.dbline 1312
; 		  break;
	xjmp L281
L300:
	.dbline 1314
; 	 case 17:
; 	 	  encoder_state2 = 20;
	ldi R24,20
	sts _encoder_state2,R24
	.dbline 1315
; 		  encoder_action2 = 2;
	ldi R24,2
	sts _encoder_action2,R24
	.dbline 1316
; 		  break;
	xjmp L281
L301:
	.dbline 1318
; 	 case 18:
; 	 	  encoder_state2 = 8;
	ldi R24,8
	sts _encoder_state2,R24
	.dbline 1319
; 		  break;
	xjmp L281
L302:
	.dbline 1321
; 	 case 19:
; 	 	  encoder_state2 = 16;
	ldi R24,16
	sts _encoder_state2,R24
	.dbline 1322
; 		  break;
	xjmp L281
L303:
	.dbline 1326
; 
; 
; 	 case 20:
; 	 	  encoder_state2 = 0;
	clr R2
	sts _encoder_state2,R2
	.dbline 1327
; 		  break;
	xjmp L281
L304:
	.dbline 1329
; 	 case 21:
; 	 	  encoder_state2 = 20;
	ldi R24,20
	sts _encoder_state2,R24
	.dbline 1330
; 		  break;
	xjmp L281
L305:
	.dbline 1332
; 	 case 22:
; 	 	  encoder_state2 = 20;
	ldi R24,20
	sts _encoder_state2,R24
	.dbline 1333
; 		  break;
	xjmp L281
L306:
	.dbline 1335
; 	 case 23:
; 	 	  encoder_state2 = 28;
	ldi R24,28
	sts _encoder_state2,R24
	.dbline 1336
; 		  break;
	xjmp L281
L307:
	.dbline 1340
; 
; 
; 	 case 24:
; 	 	  encoder_state2 = 16;
	ldi R24,16
	sts _encoder_state2,R24
	.dbline 1341
; 		  break;
	xjmp L281
L308:
	.dbline 1343
; 	 case 25:
; 	 	  encoder_state2 = 24;
	ldi R24,24
	sts _encoder_state2,R24
	.dbline 1344
; 		  break;
	xjmp L281
L309:
	.dbline 1346
; 	 case 26:
; 	 	  encoder_state2 = 24;
	ldi R24,24
	sts _encoder_state2,R24
	.dbline 1347
; 		  break;
	xjmp L281
L310:
	.dbline 1349
; 	 case 27:
; 	 	  encoder_state2 = 12;
	ldi R24,12
	sts _encoder_state2,R24
	.dbline 1350
; 		  break;
	xjmp L281
L311:
	.dbline 1354
; 
; 
; 	 case 28:
; 	 	  encoder_state2 = 28;
	ldi R24,28
	sts _encoder_state2,R24
	.dbline 1355
; 		  break;
	xjmp L281
L312:
	.dbline 1357
; 	 case 29:
; 	 	  encoder_state2 = 4;
	ldi R24,4
	sts _encoder_state2,R24
	.dbline 1358
; 		  break;
	xjmp L281
L313:
	.dbline 1360
; 	 case 30:
; 	 	  encoder_state2 = 24;
	ldi R24,24
	sts _encoder_state2,R24
	.dbline 1361
; 		  break;
	xjmp L281
L280:
	.dbline 1363
	ldi R24,28
	sts _encoder_state2,R24
	.dbline 1364
L281:
	.dbline -2
L279:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbsym r shaft 20 c
	.dbend
	.dbfunc e duty_cycle _duty_cycle fV
	.even
_duty_cycle::
	.dbline -1
	.dbline 1374
; 	 default:
; 	 	  encoder_state2 = 28;
; 	}
; }
; 
; /***** THIS IS THE END OF THE SHAFT ENCODER 2 SUBROUTINES ******/
; /*************************************************************/
; /*	This is section is for Dolby specific subroutines    */
; /*************************************************************/
; 
; /************************************************************/
; void duty_cycle(void)
; {
	.dbline 1375
;  if (backlight == 0){
	lds R2,_backlight
	tst R2
	brne L316
	.dbline 1375
	.dbline 1376
;  	if (backlight_counter != backlight_on){
	lds R24,_backlight_counter
	cpi R24,5
	breq L318
	.dbline 1376
	.dbline 1377
; 	   PORTB &= ~0x10;	  	 // allow for the display backlight
	cbi 0x18,4
	.dbline 1378
; 	   backlight = 0;
	clr R2
	sts _backlight,R2
	.dbline 1379
; 	   ++backlight_counter;
	subi R24,255    ; addi 1
	sts _backlight_counter,R24
	.dbline 1380
; 	   }
	xjmp L317
L318:
	.dbline 1381
; 	 else{
	.dbline 1382
; 	   PORTB |= 0x10;	   	 // do not allow for the display backlight
	sbi 0x18,4
	.dbline 1383
; 	   backlight = 1;
	ldi R24,1
	sts _backlight,R24
	.dbline 1384
; 	   backlight_counter = 0;
	clr R2
	sts _backlight_counter,R2
	.dbline 1385
; 	   }
	.dbline 1386
; 	}
	xjmp L317
L316:
	.dbline 1387
;  else {
	.dbline 1388
;  	if (backlight_counter != backlight_off){
	lds R24,_backlight_counter
	cpi R24,5
	breq L320
	.dbline 1388
	.dbline 1389
; 	   PORTB |= 0x10;	// do not allow for the display backlight
	sbi 0x18,4
	.dbline 1390
; 	   backlight = 1;
	ldi R24,1
	sts _backlight,R24
	.dbline 1391
; 	   ++backlight_counter;
	lds R24,_backlight_counter
	subi R24,255    ; addi 1
	sts _backlight_counter,R24
	.dbline 1392
; 	   }
	xjmp L321
L320:
	.dbline 1393
; 	 else{
	.dbline 1394
; 	   PORTB &= ~0x10;	// allow for the display backlight
	cbi 0x18,4
	.dbline 1395
; 	   backlight = 0;
	clr R2
	sts _backlight,R2
	.dbline 1396
; 	   backlight_counter = 0;
	sts _backlight_counter,R2
	.dbline 1397
; 	   }
L321:
	.dbline 1398
L317:
	.dbline -2
L315:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e main _main fV
	.even
_main::
	.dbline -1
	.dbline 1407
; 	}
; }
; /**** THIS IS THE END OF THE DOLBY SPECIFIC SUBROUTINES ******/
; /****************** THE END OF THE SUBROUTINES ***************/
; 
; /*************************************************************/
; /********************* THE MAIN PROGRAM **********************/
; /*************************************************************/
; void main()
; {
	.dbline 1408
; 	 initialization();
	xcall _initialization
	.dbline 1409
; 	 OPTREX_lcd_display(line1,line2);
	lds R18,_line2
	lds R19,_line2+1
	lds R16,_line1
	lds R17,_line1+1
	xcall _OPTREX_lcd_display
	.dbline 1411
; 	 
; 	 wait_ms(500);					 // opening window delay
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 1412
; 	 wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 1414
; 	 		
; 	 line1 = av_line1; 			  // let line1 of display be Audio Volume
	lds R2,_av_line1
	lds R3,_av_line1+1
	sts _line1+1,R3
	sts _line1,R2
	.dbline 1415
; 	 line2 = av_line2;			  // let line2 of display be D1 0
	lds R2,_av_line2
	lds R3,_av_line2+1
	sts _line2+1,R3
	sts _line2,R2
	.dbline 1417
; 	 
; 	 OPTREX_lcd_display(line1,line2);
	lds R18,_line2
	lds R19,_line2+1
	lds R16,_line1
	lds R17,_line1+1
	xcall _OPTREX_lcd_display
	xjmp L324
L323:
	.dbline 1422
	.dbline 1424
	wdr
	.dbline 1427
	xcall _duty_cycle
	.dbline 1428
	xcall _READ_ENCODER1
	sts _encoder1_data,R16
	.dbline 1429
	xcall _READ_ENCODER2
	sts _encoder2_data,R16
	.dbline 1430
	lds R16,_encoder1_data
	xcall _TRANSLATE_ENCODER1
	.dbline 1431
	xcall _DEBOUNCE_ENCODER1
	.dbline 1432
	lds R16,_encoder2_data
	xcall _TRANSLATE_ENCODER2
	.dbline 1433
	xcall _DEBOUNCE_ENCODER2
	.dbline 1434
	lds R16,_encoder1_data
	xcall _TRANSLATE_SHAFT_ENCODER1
	.dbline 1435
	lds R16,_encoder2_data
	xcall _TRANSLATE_SHAFT_ENCODER2
	.dbline 1436
	lds R16,_shaft_encoder1
	xcall _PROCESS_SHAFT_ENCODER1
	.dbline 1437
	lds R16,_shaft_encoder2
	xcall _PROCESS_SHAFT_ENCODER2
	.dbline 1440
	wdr
	.dbline 1448
	xcall _UART0_com_check
	.dbline 1449
	xcall _UART0_setup
	.dbline 1450
	xcall _UART0_transmit_counter
	.dbline 1452
	xcall _UART0_buffer
	.dbline 1453
	xcall _UART0_translate
	sts _uart_valid0,R16
	.dbline 1463
L324:
	.dbline 1421
	xjmp L323
X21:
	.dbline -2
L322:
	.dbline 0 ; func end
	ret
	.dbend
	.area bss(ram, con, rel)
	.dbfile H:\ams4e\Software\DOLBYC~1\working\dolby_com.c
_uart0_rx_buffer::
	.blkb 25
	.dbsym e uart0_rx_buffer _uart0_rx_buffer A[25:25]c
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
_checksum::
	.blkb 1
	.dbsym e checksum _checksum C
_uart_data0::
	.blkb 1
	.dbsym e uart_data0 _uart_data0 c
_uart_tx_data0::
	.blkb 1
	.dbsym e uart_tx_data0 _uart_tx_data0 c
_DATA_BYTE::
	.blkb 1
	.dbsym e DATA_BYTE _DATA_BYTE c
_backlight_counter::
	.blkb 1
	.dbsym e backlight_counter _backlight_counter c
_BusyFlag::
	.blkb 1
	.dbsym e BusyFlag _BusyFlag c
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
	.dbfile H:\ams4e\Software\DOLBYC~1\working\dolby_com.c
L4:
	.blkb 17
	.area idata
	.byte 'C,'O,'M,'M,32,'R,'E,'S,'P,'O,'N,'S,'E,32,61,32
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\DOLBYC~1\working\dolby_com.c
L3:
	.blkb 17
	.area idata
	.byte 32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\DOLBYC~1\working\dolby_com.c
L2:
	.blkb 17
	.area idata
	.byte 'D,'O,'L,'B,'Y,32,'C,'O,'M,'M,32,'V,49,46,48,48
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\DOLBYC~1\working\dolby_com.c
L1:
	.blkb 17
	.area idata
	.byte 'W,'A,'R,'D,'B,'E,'C,'K,32,'S,'Y,'S,'T,'E,'M,'S
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\DOLBYC~1\working\dolby_com.c
