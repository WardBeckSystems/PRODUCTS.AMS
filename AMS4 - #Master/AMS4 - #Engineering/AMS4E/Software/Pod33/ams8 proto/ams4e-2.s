	.module ams4e-2.c
	.area data(ram, con, rel)
_lock_counter::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Pod33\AMS8PR~1\ams4e-2.c
	.dbsym e lock_counter _lock_counter i
_buffer_free::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Pod33\AMS8PR~1\ams4e-2.c
	.dbsym e buffer_free _buffer_free c
_receive_byte1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Pod33\AMS8PR~1\ams4e-2.c
	.dbsym e receive_byte1 _receive_byte1 c
_uart_new::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Pod33\AMS8PR~1\ams4e-2.c
	.dbsym e uart_new _uart_new c
_uart_valid::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Pod33\AMS8PR~1\ams4e-2.c
	.dbsym e uart_valid _uart_valid c
_information_refresh::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Pod33\AMS8PR~1\ams4e-2.c
	.dbsym e information_refresh _information_refresh c
_data_available0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Pod33\AMS8PR~1\ams4e-2.c
	.dbsym e data_available0 _data_available0 c
_uart_received0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Pod33\AMS8PR~1\ams4e-2.c
	.dbsym e uart_received0 _uart_received0 c
_uart_received_dollar::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Pod33\AMS8PR~1\ams4e-2.c
	.dbsym e uart_received_dollar _uart_received_dollar c
_mode1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Pod33\AMS8PR~1\ams4e-2.c
	.dbsym e mode1 _mode1 c
_mode2::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Pod33\AMS8PR~1\ams4e-2.c
	.dbsym e mode2 _mode2 c
_ProgramNumber::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Pod33\AMS8PR~1\ams4e-2.c
	.dbsym e ProgramNumber _ProgramNumber c
_dialnorm::
	.blkb 1
	.area idata
	.byte 21
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Pod33\AMS8PR~1\ams4e-2.c
	.dbsym e dialnorm _dialnorm c
_uart_rx_index::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Pod33\AMS8PR~1\ams4e-2.c
	.dbsym e uart_rx_index _uart_rx_index c
	.area text(rom, con, rel)
	.dbfile H:\ams4e\Software\Pod33\AMS8PR~1\ams4e-2.c
	.dbfunc e initialization _initialization fV
	.even
_initialization::
	.dbline -1
	.dbline 242
; // May 6, 2004 Prototype 1 software
; // September 2, 2004 Prototype 2 software
; 
; // Application is the AMS4E-2 board which recieves the audio
; // Dolby E board
; // Target : M128L
; // Crystal: 4.9152Mhz
; 
; #include <iom128v.h>
; #include <macros.h>
; 
; /* Constants */
; 
; #define BIT_COUNTER  8
; #define LOCK_COUNTER 200
; 
; /* How many different windows minus 1*/
; #define NO_OF_WINDOWS		 11
; #define RECEIVE_BUFFER		 136
; 
; /* Constants */
; 
; #define BIT_COUNTER  	8
; #define LOCK_COUNTER 	200
; #define YES				   1
; #define NO 				   0
; #define LEFT						0
; #define RIGHT						1
; #define ADD							1
; #define DELETE						0
; 
; #define Transmit_Counter	  500
; 
; /* Altera Constants */
; 
; #define ALIGNED_DATA			   0xA0
; #define ALIGNMENT_MASK			   0xF0
; #define RESET_MASK				   0xF0
; 
; #define STROBE_READ_LOW     PORTC &= ~0x40	 	  
; #define STROBE_READ_HIGH    PORTC |= 0x40		 
; #define STROBE_WRITE_LOW    PORTC &= ~0x80	 	  
; #define STROBE_WRITE_HIGH   PORTC |= 0x80		 
; #define ALTERA_CLOCK_LOW    PORTC &= ~0x20	 	  
; #define ALTERA_CLOCK_HIGH   PORTC |= 0x20		 
; #define DATA_READ			PINA & 0x80
; #define ALTERA_WRITE_LOW	PORTA &= ~0x40
; #define ALTERA_WRITE_HIGH   PORTA |= 0x40
; 
; /* the mask for the the metadata */
; 
; #define BITSTREAM_FORMAT_MASK 	   		 0x70
; #define DOLBY_FRAME_RATE_MASK			 0x07
; #define PROGRAM_CONFIGURATION_MASK		 0x3F 
; #define DOLBY_DATA_RATE_MASK			 0x1F
; #define PROGRAM_DD_CONFIGURATION_MASK	 0xE0
; #define PROGRAM_LFE_MASK			 	 0x80
; #define DIALOGUE_NORMALIZATION_MASK		 0x1F
; #define MIX_LEVEL_MASK					 0x3E
; #define BITSTREAM_MODE_MASK				 0x70
; #define ROOM_TYPE_MASK					 0xC0
; #define DC_FILTER_MASK					 0x10
; #define LOWPASS_FILTER_MASK				 0x08
; #define LFE_LOWPASS_FILTER_MASK			 0x04
; #define SURROUND_3db_ATTENUATION_MASK	 0x02
; #define SURROUND_90_PHASE_MASK			 0x01
; #define ORIGINAL_BITSTREAM_MASK			 0x40
; #define COPYRIGHT_MASK					 0x20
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
; #define DOLLAR						0x24
; #define ACK							0x06
; 
; #define UDC1						0x10
; #define UDC2						0x18
; #define UDC3						0x1C
; #define UDC4						0x1E
; #define UDC5						0x1F
; 
; #define VOLUME_BAR					0x7F
; #define VOLUME_BAR1					0x81
; #define VOLUME_BAR2					0x82
; #define VOLUME_BAR3					0x83
; #define VOLUME_BAR4					0x84
; #define VOLUME_BAR5					0x85
; 
; #define ANALOG						0
; #define AES75						1
; #define AES110						2
; #define SDI12						3
; #define SDI34						4
; 
; #define	NO_LOCK						0
; #define PCM							1
; #define DOLBYDIGITAL				2
; #define DOLBYE						3
; 
; #define CONFIGURATION				0
; #define PROGRAM1					1
; #define PROGRAM2					2
; #define PROGRAM3					3
; #define PROGRAM4					4
; #define PROGRAM5					5
; #define PROGRAM6					6
; #define PROGRAM7					7
; #define PROGRAM8					8
; 
; /* variable declarations */
; 
; unsigned char Aformat, Astatus, lock_status;
; unsigned int lock_counter=0;
; unsigned char Dconfig, Dflags, Dformat, Dstatus, Dvideo;
; unsigned char uart_tx_data, uart_rx_data, buffer_free = 0, receive_byte1 = 0, uart_new = 0, uart_valid = 0;
; unsigned char input, type, volume;
; 
; unsigned char information_refresh = NO, data_available0 = NO, transmit_counter0;
; unsigned char uart_received0 = 0, uart_received_dollar = NO, uart_rx_buffer0[10];
; unsigned char mode1 = 0, mode2 = 0, ProgramNumber = 0, dialnorm = 21;
; unsigned char uart_rx_index = 0;
; unsigned char uart_tx_data0, uart_rx_data0;
; 
; /* Function declarations */
; 
; void port_init(void);
; void initialization(void);
; void watchdog_init(void);
; void init_CS8416(void);
; void init_DOLBY_CAT552(void);
; void wait_ms(int time);
; void wait_us(int time);
; 
; /* CS8416 function declarations */
; 
; void CS8416_write(unsigned char address, unsigned char data);  //this routine writes data to the audio receiver
; unsigned char CS8416_read(unsigned char address); // this routine reads data from the audio receiver
; void write_data(unsigned char data_out);		  // this routine is within CS8416_write-does actual bit manipulation
; unsigned char read_data(void);					  // this routine is within CS8416_read-does actual bit manipulation
; void RESET_CS8416(void);		  				  // this routine resets the CS8416 when it reacquires lock
; 
; /* Dolby Cat No. 552 declarations */
; 
; unsigned char DOLBY_CAT552_read(void);			  // this routine reads the status from the DOLBY card
; unsigned char DOLBY_configuration(unsigned char data); // this routine translates the Dolby configuration
; unsigned char DOLBY_format(unsigned char data);	 // this routine translates the Dolby format
; unsigned char Dolby_video_sync(unsigned char data); // this routine translates the Dolby video sync
; unsigned char Dolby_error(unsigned char data);		// this routine translates the Dolby error
; 
; /* Uart function decalarations */
; 
; void uart0_init(void);
; void UART0_setup(void);
; void UART0_transmit_counter(void);
; void UART0_transmit(unsigned char data);
; void UART0_translate(unsigned char data);
; unsigned char UART0_receive(void);
; void UART0_flush(void);
; 
; void uart1_init(void);
; void UART1_transmit(unsigned char data);
; unsigned char UART1_receive(void);
; 
; /**************************************************************/
; //call this routine to initialise all peripherals
; void initialization(void)
; {
	.dbline 245
;  //stop errant interrupts until set up
; 
;  CLI(); 	   			  //disable all interrupts
	cli
	.dbline 246
;  XDIV  = 0x00; 			  //xtal divider
	clr R2
	out 0x3c,R2
	.dbline 247
;  XMCRA = 0x00; 			  //external memory
	sts 109,R2
	.dbline 248
;  port_init();
	xcall _port_init
	.dbline 249
;  watchdog_init();
	xcall _watchdog_init
	.dbline 250
;  uart0_init();
	xcall _uart0_init
	.dbline 252
;  
;  MCUCR = 0x00;
	clr R2
	out 0x35,R2
	.dbline 253
;  MCUCSR = 0x00;	 		  //JTAG enabled
	out 0x34,R2
	.dbline 254
;  EICRA = 0x00; 	 		  //extended ext ints
	sts 106,R2
	.dbline 255
;  EICRB = 0x00; 			  //extended ext ints
	out 0x3a,R2
	.dbline 256
;  EIMSK = 0x00;
	out 0x39,R2
	.dbline 257
;  TIMSK = 0x00; 			  //timer interrupt sources
	out 0x37,R2
	.dbline 258
;  ETIMSK = 0x00; 		  //extended timer interrupt sources
	sts 125,R2
	.dbline 259
;  SEI();   				  //re-enable interrupts
	sei
	.dbline 264
; 
;  //all peripherals are now initialised
; 
;  //initialize the audio reciever
;  init_CS8416();
	xcall _init_CS8416
	.dbline 266
;  //initialize the DOLBY card
;  init_DOLBY_CAT552();
	xcall _init_DOLBY_CAT552
	.dbline -2
L1:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e port_init _port_init fV
	.even
_port_init::
	.dbline -1
	.dbline 271
;  
; }
; /*********************************************************************/
; void port_init(void)
; {
	.dbline 272
;  PORTA = 0xFF;
	ldi R24,255
	out 0x1b,R24
	.dbline 273
;  DDRA  = 0x00;
	clr R2
	out 0x1a,R2
	.dbline 274
;  PORTB = 0xF4;
	ldi R24,244
	out 0x18,R24
	.dbline 275
;  DDRB  = 0xFB;
	ldi R24,251
	out 0x17,R24
	.dbline 276
;  PORTC = 0xBF; //m103 output only
	ldi R24,191
	out 0x15,R24
	.dbline 277
;  DDRC  = 0xFF;
	ldi R24,255
	out 0x14,R24
	.dbline 278
;  PORTD = 0x00;
	out 0x12,R2
	.dbline 279
;  DDRD  = 0xFF;
	out 0x11,R24
	.dbline 280
;  PORTE = 0xEF;
	ldi R24,239
	out 0x3,R24
	.dbline 281
;  DDRE  = 0xFF;
	ldi R24,255
	out 0x2,R24
	.dbline 282
;  PORTF = 0xFF;
	sts 98,R24
	.dbline 283
;  DDRF  = 0xFF;
	sts 97,R24
	.dbline 284
;  PORTG = 0x1F;
	ldi R24,31
	sts 101,R24
	.dbline 285
;  DDRG  = 0xFF;
	ldi R24,255
	sts 100,R24
	.dbline -2
L2:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e watchdog_init _watchdog_init fV
	.even
_watchdog_init::
	.dbline -1
	.dbline 293
;  
;  //_StackCheck();
; }
; /******************************************************************/
; //Watchdog initialisation
; // prescale: 16K cycles
; void watchdog_init(void)
; {
	.dbline 294
;  WDR(); //this prevents a timout on enabling
	wdr
	.dbline 295
;  WDTCR = 0x08; //WATCHDOG ENABLED - dont forget to issue WDRs
	ldi R24,8
	out 0x21,R24
	.dbline -2
L3:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e uart0_init _uart0_init fV
	.even
_uart0_init::
	.dbline -1
	.dbline 305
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
	.dbline 306
;  UCSR0B = 0x00; 	 //disable while setting baud rate
	clr R2
	out 0xa,R2
	.dbline 307
;  UCSR0A = 0x00;
	out 0xb,R2
	.dbline 308
;  UCSR0C = 0x06;
	ldi R24,6
	sts 149,R24
	.dbline 309
;  UBRR0L = 0x1F; 	 //set baud rate lo
	ldi R24,31
	out 0x9,R24
	.dbline 310
;  UBRR0H = 0x00; 	 //set baud rate hi
	sts 144,R2
	.dbline 311
;  UCSR0B = 0x18;
	ldi R24,24
	out 0xa,R24
	.dbline 313
; 
;  PORTF |= 0x08; 	 //set U10 to be TX
	lds R24,98
	ori R24,8
	sts 98,R24
	.dbline 314
;  PORTF &= ~0x04; 	 //set U8 to be RX
	lds R24,98
	andi R24,251
	sts 98,R24
	.dbline -2
L4:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e UART0_setup _UART0_setup fV
	.even
_UART0_setup::
	.dbline -1
	.dbline 322
;  
; }
; 
; /*************************************************************/
; /* 			This section is for the UART					 */
; /*************************************************************/
; void UART0_setup(void)
; {
	.dbline -2
L5:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e UART0_transmit_counter _UART0_transmit_counter fV
	.even
_UART0_transmit_counter::
	.dbline -1
	.dbline 389
; /* if (information_refresh == YES){
;  	information_refresh = NO;
; 	data_available0 = YES; 	 	 	// transmit data with UART when buffer is empty
; 	switch (display){
;  		 case CONFIGURATION:
;  		   command1 = chA;			// poll for lock or format status
; 		   command2 = chB;			// poll for configuration
; 		   uart_byte0 = 4;			// only sending and recieving 2 commands (4 bytes)
; 		   break;
;  		 case PROGRAM1:
;  		   command1 = chA;			// poll for lock or format status
; 		   command2 = chC;			// poll for dialnorm
; 		   command3 = NO1;			// poll for program 1
; 		   uart_byte0 = 5;			// only sending and receiving 3 commands (5 bytes)
; 		   break; 		
;  		 case PROGRAM2:
;  		   command1 = chA;			// poll for lock or format status
; 		   command2 = chC;			// poll for dialnorm
; 		   command3 = NO2;			// poll for program 2
; 		   uart_byte0 = 5;			// only sending and receiving 3 commands (5 bytes)
; 		   break; 
;  		 case PROGRAM3:
;  		   command1 = chA;			// poll for lock or format status
; 		   command2 = chC;			// poll for dialnorm
; 		   command3 = NO3;			// poll for program 3
; 		   uart_byte0 = 5;			// only sending and receiving 3 commands (5 bytes)
; 		   break; 		
;  		 case PROGRAM4:
;  		   command1 = chA;			// poll for lock or format status
; 		   command2 = chC;			// poll for dialnorm
; 		   command3 = NO4;			// poll for program 4
; 		   uart_byte0 = 5;			// only sending and receiving 3 commands (5 bytes)
; 		   break;
;  		 case PROGRAM5:
;  		   command1 = chA;			// poll for lock or format status
; 		   command2 = chC;			// poll for dialnorm
; 		   command3 = NO5;			// poll for program 5
; 		   uart_byte0 = 5;			// only sending and receiving 3 commands (5 bytes)
; 		   break; 		
;  		 case PROGRAM6:
;  		   command1 = chA;			// poll for lock or format status
; 		   command2 = chC;			// poll for dialnorm
; 		   command3 = NO6;			// poll for program 6
; 		   uart_byte0 = 5;			// only sending and receiving 3 commands (5 bytes)
; 		   break; 
;  		 case PROGRAM7:
;  		   command1 = chA;			// poll for lock or format status
; 		   command2 = chC;			// poll for dialnorm
; 		   command3 = NO7;			// poll for program 7
; 		   uart_byte0 = 5;			// only sending and receiving 3 commands (5 bytes)
; 		   break; 		
;  		 case PROGRAM8:
;  		   command1 = chA;			// poll for lock or format status
; 		   command2 = chC;			// poll for dialnorm
; 		   command3 = NO8;			// poll for program 8
; 		   uart_byte0 = 5;			// only sending and receiving 3 commands (5 bytes)
; 		   break;
;  		 default: 	   // should never get here
;  		   command1 = chA;			// poll for lock or format status
; 		   command2 = chB;			// poll for configuration
; 		   uart_byte0 = 4;			// only sending and receiving 2 commands (4 bytes)
; 		   }
; 	}*/
; }
; /***************************************************************/
; void UART0_transmit_counter(void)
; {
	.dbline 390
;  if (data_available0 == YES){
	lds R24,_data_available0
	cpi R24,1
	brne L7
	.dbline 390
	.dbline 391
;  	if (transmit_counter0 != Transmit_Counter)
	lds R24,_transmit_counter0
	cpi R24,244
	breq L9
	.dbline 392
; 	   transmit_counter0++;
	subi R24,255    ; addi 1
	sts _transmit_counter0,R24
	xjmp L10
L9:
	.dbline 393
; 	else{
	.dbline 394
; 	   transmit_counter0 = 0;	   //start the transmit counter
	clr R2
	sts _transmit_counter0,R2
	.dbline 396
; 	   //uart_received0 = 0;		   //reset uart received flag
; 	   UART0_transmit(uart_tx_data0);
	lds R16,_uart_tx_data0
	xcall _UART0_transmit
	.dbline 397
; 	   data_available0 = NO;
	clr R2
	sts _data_available0,R2
	.dbline 441
; /*	   switch(uart_byte0){
; 	   	  case 4:
; 		  	   if (uart_tx_data0 == 0)
; 			   	  UART0_transmit(DOLLAR);
; 			   else if (uart_tx_data0 == 1)
; 			   	  UART0_transmit(command1);
; 			   else if (uart_tx_data0 == 2)
; 			   	  UART0_transmit(command2);
; 			   else if (uart_tx_data0 == 3){
; 			   	  UART0_transmit(POUND);
; 				  com_counter0 = 0;
; 				  }
; 			   else if (uart_tx_data0 == 4){
; 			   	  data_available0 = NO;
; 				  uart_tx_data0 = 0;
; 				  }
; 			   break;
; 		   case 5:
; 		  	   if (uart_tx_data0 == 1)
; 			   	  UART0_transmit(DOLLAR);
; 			   else if (uart_tx_data0 == 2)
; 			   	  UART0_transmit(command1);
; 			   else if (uart_tx_data0 == 3)
; 			   	  UART0_transmit(command2);
; 			   else if (uart_tx_data0 == 4)
; 			   	  UART0_transmit(command3);
; 			   else if (uart_tx_data0 == 5)
; 			   	  UART0_transmit(POUND);
; 	   	   	   else if (uart_tx_data0 == 6)
; 			   	  data_available0 = NO;
; 			   break;
; 		   default:			// should never get here
; 		   	   if (uart_tx_data0 == 1)
; 			   	  UART0_transmit(DOLLAR);
; 			   else if (uart_tx_data0 == 2)
; 			   	  UART0_transmit(command1);
; 			   else if (uart_tx_data0 == 3)
; 			   	  UART0_transmit(command2);
; 			   else if (uart_tx_data0 == 4)
; 			   	  UART0_transmit(POUND);
; 			   else if (uart_tx_data0 == 5)
; 			   	  data_available0 = NO;
; 			   }*/
; 	   }
L10:
	.dbline 442
L7:
	.dbline -2
L6:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e UART0_receive _UART0_receive fc
;          dummy -> R18
;              i -> R16
	.even
_UART0_receive::
	.dbline -1
	.dbline 446
; 	}
; }
; /****************************************************************/
; unsigned char UART0_receive(void)
; {
	.dbline 451
;  unsigned char i;
;  unsigned char dummy;
;  
; 	/* wait for data to be recieved */
; 	if ((UCSR0A & 0x80) != 0){	//RXC0 is bit 7
	sbis 0xb,7
	rjmp L12
	.dbline 451
	.dbline 453
; 		/* get and return received data from buffer */
; 		if ((UCSR0A & 0x1C) == 0){ //Checking for Parity, Framing and Buffer Errors
	in R24,0xb
	andi R24,28
	brne L14
	.dbline 453
	.dbline 454
; 		   i = UDR0;
	in R16,0xc
	.dbline 455
; 		   uart_received0++;
	lds R24,_uart_received0
	subi R24,255    ; addi 1
	sts _uart_received0,R24
	.dbline 456
; 		   }
	xjmp L15
L14:
	.dbline 458
; 		else
; 			dummy = UDR0;
	in R18,0xc
L15:
	.dbline 459
; 	}
L12:
	.dbline 460
;  return i;
	.dbline -2
L11:
	.dbline 0 ; func end
	ret
	.dbsym r dummy 18 c
	.dbsym r i 16 c
	.dbend
	.dbfunc e UART0_transmit _UART0_transmit fV
;           data -> R16
	.even
_UART0_transmit::
	.dbline -1
	.dbline 464
	.dbline 465
	sbis 0xb,5
	rjmp L17
	.dbline 465
	.dbline 466
	out 0xc,R16
	.dbline 468
L17:
	.dbline -2
L16:
	.dbline 0 ; func end
	ret
	.dbsym r data 16 c
	.dbend
	.dbfunc e UART0_translate _UART0_translate fV
;           data -> R16
	.even
_UART0_translate::
	.dbline -1
	.dbline 472
; }
; /****************************************************************/
; void UART0_transmit(unsigned char data)
; {
;  if ((UCSR0A & 0x20) != 0){	  // UDRE0 is bit 5, buffer is empty?
; 	UDR0 = data;
; 	//uart_tx_data0++;
; 	}
; }
; /*************************************************************/
; void UART0_translate(unsigned char data)
; {
	.dbline 473
;   if (uart_received0 != 0){
	lds R2,_uart_received0
	tst R2
	brne X0
	xjmp L20
X0:
	.dbline 473
	.dbline 474
;  	if (data == POUND){
	cpi R16,38
	brne L22
	.dbline 474
	.dbline 475
; 		 	uart_received0 = 0;	 			  // start of frame
	clr R2
	sts _uart_received0,R2
	.dbline 476
; 			uart_rx_buffer0[0] = data;
	sts _uart_rx_buffer0,R16
	.dbline 477
; 			uart_tx_data0 = ACK;
	ldi R24,6
	sts _uart_tx_data0,R24
	.dbline 478
; 			uart_rx_buffer0[1] = 0;	   		  // clear the command register
	sts _uart_rx_buffer0+1,R2
	.dbline 479
; 			uart_rx_buffer0[2] = 0;	   		  // clear the data register
	sts _uart_rx_buffer0+2,R2
	.dbline 480
; 			uart_rx_buffer0[3] = 0;	   		  // clear the command register
	sts _uart_rx_buffer0+3,R2
	.dbline 481
; 			uart_rx_buffer0[4] = 0;	   		  // clear the data register
	sts _uart_rx_buffer0+4,R2
	.dbline 482
; 			uart_rx_index = 1;
	ldi R24,1
	sts _uart_rx_index,R24
	.dbline 483
; 			data_available0 = YES;
	sts _data_available0,R24
	.dbline 484
; 			}
	xjmp L23
L22:
	.dbline 485
; 	else{
	.dbline 486
; 		uart_rx_buffer0[uart_rx_index] = data;
	ldi R24,<_uart_rx_buffer0
	ldi R25,>_uart_rx_buffer0
	lds R30,_uart_rx_index
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R16
	.dbline 487
; 		uart_received0 = 0;
	clr R2
	sts _uart_received0,R2
	.dbline 488
; 		}
L23:
	.dbline 491
;     
;   
;   if ((uart_rx_buffer0[0] == POUND) && (uart_rx_buffer0[1] == chA) && (uart_rx_index == 1)){
	lds R24,_uart_rx_buffer0
	cpi R24,38
	brne L28
	lds R24,_uart_rx_buffer0+1
	cpi R24,65
	brne L28
	lds R24,_uart_rx_index
	cpi R24,1
	brne L28
	.dbline 491
	.dbline 492
; 		  	 uart_tx_data0 = Dformat;
	lds R2,_Dformat
	sts _uart_tx_data0,R2
	.dbline 493
; 			 uart_received0 = 0;
	clr R2
	sts _uart_received0,R2
	.dbline 494
; 			 data_available0 = YES;
	ldi R24,1
	sts _data_available0,R24
	.dbline 495
; 			 uart_rx_index++;
	lds R24,_uart_rx_index
	subi R24,255    ; addi 1
	sts _uart_rx_index,R24
	.dbline 496
; 			 }
	xjmp L29
L28:
	.dbline 497
;   else if ((uart_rx_buffer0[0] == POUND) && (uart_rx_buffer0[2] == chB) && (uart_rx_index == 2)){
	lds R24,_uart_rx_buffer0
	cpi R24,38
	brne L31
	lds R24,_uart_rx_buffer0+2
	cpi R24,66
	brne L31
	lds R24,_uart_rx_index
	cpi R24,2
	brne L31
	.dbline 497
	.dbline 498
; 		  	 uart_tx_data0 = Dconfig;
	lds R2,_Dconfig
	sts _uart_tx_data0,R2
	.dbline 499
; 			 uart_received0 = 0;
	clr R2
	sts _uart_received0,R2
	.dbline 500
; 			 data_available0 = YES;
	ldi R24,1
	sts _data_available0,R24
	.dbline 501
; 			 uart_rx_index++;
	lds R24,_uart_rx_index
	subi R24,255    ; addi 1
	sts _uart_rx_index,R24
	.dbline 502
; 			 }
	xjmp L32
L31:
	.dbline 503
;   else if ((uart_rx_buffer0[0] == POUND) && (uart_rx_buffer0[2] == chC) && (uart_rx_index == 2)){
	lds R24,_uart_rx_buffer0
	cpi R24,38
	brne L34
	lds R24,_uart_rx_buffer0+2
	cpi R24,67
	brne L34
	lds R24,_uart_rx_index
	cpi R24,2
	brne L34
	.dbline 503
	.dbline 504
; 		  	 uart_tx_data0 = ACK;
	ldi R24,6
	sts _uart_tx_data0,R24
	.dbline 505
; 			 uart_received0 = 0;
	clr R2
	sts _uart_received0,R2
	.dbline 506
; 			 data_available0 = YES;
	ldi R24,1
	sts _data_available0,R24
	.dbline 507
; 			 uart_rx_index++;
	lds R24,_uart_rx_index
	subi R24,255    ; addi 1
	sts _uart_rx_index,R24
	.dbline 508
; 			 }
	xjmp L35
L34:
	.dbline 509
;   else if ((uart_rx_buffer0[0] == POUND) && (uart_rx_buffer0[2] == chC) && (uart_rx_index == 3)){
	lds R24,_uart_rx_buffer0
	cpi R24,38
	brne L37
	lds R24,_uart_rx_buffer0+2
	cpi R24,67
	brne L37
	lds R24,_uart_rx_index
	cpi R24,3
	brne L37
	.dbline 509
	.dbline 510
; 		  	 ProgramNumber = uart_rx_buffer0[3];
	lds R2,_uart_rx_buffer0+3
	sts _ProgramNumber,R2
	.dbline 511
; 			 uart_tx_data0 = dialnorm;
	lds R2,_dialnorm
	sts _uart_tx_data0,R2
	.dbline 512
; 			 uart_received0 = 0;
	clr R2
	sts _uart_received0,R2
	.dbline 513
; 			 data_available0 = YES;
	ldi R24,1
	sts _data_available0,R24
	.dbline 514
; 			 uart_rx_index++;
	lds R24,_uart_rx_index
	subi R24,255    ; addi 1
	sts _uart_rx_index,R24
	.dbline 515
; 			 }		
	xjmp L38
L37:
	.dbline 516
;   else if ((uart_rx_buffer0[0] == POUND) && (uart_rx_buffer0[2] == chB) && (uart_rx_buffer0[3] == DOLLAR) && (uart_rx_index == 3)){
	lds R24,_uart_rx_buffer0
	cpi R24,38
	brne L41
	lds R24,_uart_rx_buffer0+2
	cpi R24,66
	brne L41
	lds R24,_uart_rx_buffer0+3
	cpi R24,36
	brne L41
	lds R24,_uart_rx_index
	cpi R24,3
	brne L41
	.dbline 516
	.dbline 517
; 		  	 uart_tx_data0 = DOLLAR;
	ldi R24,36
	sts _uart_tx_data0,R24
	.dbline 518
; 			 uart_received0 = 0;
	clr R2
	sts _uart_received0,R2
	.dbline 519
; 			 data_available0 = YES;
	ldi R24,1
	sts _data_available0,R24
	.dbline 520
; 			 uart_rx_index++;
	lds R24,_uart_rx_index
	subi R24,255    ; addi 1
	sts _uart_rx_index,R24
	.dbline 521
; 			 }
	xjmp L42
L41:
	.dbline 522
;   else if ((uart_rx_buffer0[0] == POUND) && (uart_rx_buffer0[2] == chC) && (uart_rx_buffer0[4] == DOLLAR) && (uart_rx_index == 4)){
	lds R24,_uart_rx_buffer0
	cpi R24,38
	brne L45
	lds R24,_uart_rx_buffer0+2
	cpi R24,67
	brne L45
	lds R24,_uart_rx_buffer0+4
	cpi R24,36
	brne L45
	lds R24,_uart_rx_index
	cpi R24,4
	brne L45
	.dbline 522
	.dbline 523
; 		  	 uart_tx_data0 = DOLLAR;
	ldi R24,36
	sts _uart_tx_data0,R24
	.dbline 524
; 			 uart_received0 = 0;
	clr R2
	sts _uart_received0,R2
	.dbline 525
; 			 data_available0 = YES;
	ldi R24,1
	sts _data_available0,R24
	.dbline 526
; 			 uart_rx_index++;
	lds R24,_uart_rx_index
	subi R24,255    ; addi 1
	sts _uart_rx_index,R24
	.dbline 527
; 			 }
L45:
L42:
L38:
L35:
L32:
L29:
	.dbline 528
L20:
	.dbline -2
L19:
	.dbline 0 ; func end
	ret
	.dbsym r data 16 c
	.dbend
	.dbfunc e init_CS8416 _init_CS8416 fV
	.even
_init_CS8416::
	.dbline -1
	.dbline 533
; 	}
; }
; /*****************************************************************/
; // call this routine to initialise the audio receiver
; void init_CS8416(void)
; {
	.dbline 534
;  PORTE |= 0x10;		  // take CS8416 out of reset
	sbi 0x3,4
	.dbline 536
;  
;  CS8416_write(0x00,0x00); // send to address 0
	clr R18
	clr R16
	xcall _CS8416_write
	.dbline 537
;  CS8416_write(0x01,0x14); // send to address 1
	ldi R18,20
	ldi R16,1
	xcall _CS8416_write
	.dbline 538
;  CS8416_write(0x04,0x80); // send to address 4
	ldi R18,128
	ldi R16,4
	xcall _CS8416_write
	.dbline 539
;  CS8416_write(0x05,0x83); // send to address 5
	ldi R18,131
	ldi R16,5
	xcall _CS8416_write
	.dbline 541
;  //CS8416_write(0x05,0x84); // send to address 5 - used in first prototype
;  CS8416_write(0x06,0x10); // send to address 6
	ldi R18,16
	ldi R16,6
	xcall _CS8416_write
	.dbline -2
L49:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e CS8416_write _CS8416_write fV
;         header -> R10
;           data -> R20
;        address -> R22
	.even
_CS8416_write::
	xcall push_gset3
	mov R20,R18
	mov R22,R16
	.dbline -1
	.dbline 546
; }
; /*****************************************************************/
; // call this routine to write to the audio reciever
; void CS8416_write(unsigned char address, unsigned char data)
; {
	.dbline 549
;  unsigned char header;
;  
;  PORTB &= ~0x01;	 	  // CS low 
	cbi 0x18,0
	.dbline 550
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R24,32
	mov R10,R24
	.dbline 551
;  write_data(header);	
	mov R16,R24
	xcall _write_data
	.dbline 552
;  write_data(address);
	mov R16,R22
	xcall _write_data
	.dbline 553
;  write_data(data);
	mov R16,R20
	xcall _write_data
	.dbline 554
;  PORTB |= 0x01;		 	// CS high
	sbi 0x18,0
	.dbline -2
L50:
	xcall pop_gset3
	.dbline 0 ; func end
	ret
	.dbsym r header 10 c
	.dbsym r data 20 c
	.dbsym r address 22 c
	.dbend
	.dbfunc e write_data _write_data fV
;              i -> R20
;       data_out -> R16
	.even
_write_data::
	xcall push_gset1
	.dbline -1
	.dbline 559
; }
; /*****************************************************************/
; // call this routine to write data  
; void write_data(unsigned char data_out)
; {
	.dbline 563
;  //unsigned char bit_counter=8;
;  unsigned char i;
;  
;  PORTB &= ~0x02;		  // have clock low
	cbi 0x18,1
	.dbline 564
;  for (i=0;i<BIT_COUNTER;i++)
	clr R20
	xjmp L55
L52:
	.dbline 565
;  {
	.dbline 566
;   if ((data_out & 0x80) == 0) 
	sbrc R16,7
	rjmp L56
	.dbline 567
;   	 PORTB &= ~0x08;	  	   // send 0 for data
	cbi 0x18,3
	xjmp L57
L56:
	.dbline 569
;   else
;   	 PORTB |= 0x08;	   		   // send 1 for data
	sbi 0x18,3
L57:
	.dbline 571
	lsl R16
	.dbline 573
	sbi 0x18,1
	.dbline 574
	cbi 0x18,1
	.dbline 575
L53:
	.dbline 564
	inc R20
L55:
	.dbline 564
	cpi R20,8
	brlo L52
	.dbline -2
L51:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbsym r i 20 c
	.dbsym r data_out 16 c
	.dbend
	.dbfunc e CS8416_read _CS8416_read fc
;           data -> R20
;         header -> R20
;        address -> R22
	.even
_CS8416_read::
	xcall push_gset2
	mov R22,R16
	.dbline -1
	.dbline 580
;   
;   data_out = data_out << 1;	 // left shift 1 place
; 
;   PORTB |= 0x02;  	  	 	 // clock high
;   PORTB &= ~0x02; 		 	// clock low
;  }
; }
; /******************************************************************/
;  // call this routine to read the audio reciever
; unsigned char CS8416_read(unsigned char address)
; {
	.dbline 584
;  unsigned char header;
;  unsigned char data;
;  
;  PORTB &= ~0x01;	 	  // CS low 
	cbi 0x18,0
	.dbline 585
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R20,32
	.dbline 586
;  write_data(header);	
	mov R16,R20
	xcall _write_data
	.dbline 587
;  write_data(address);
	mov R16,R22
	xcall _write_data
	.dbline 588
;  PORTB |= 0x01;		 	// CS high
	sbi 0x18,0
	.dbline 590
;  
;  PORTB &= ~0x01;	 	  // CS low 
	cbi 0x18,0
	.dbline 591
;  header = 0x21;		 	// this 0010 000(1) for read
	ldi R20,33
	.dbline 592
;  write_data(header);
	mov R16,R20
	xcall _write_data
	.dbline 593
;  data = read_data();
	xcall _read_data
	mov R20,R16
	.dbline 594
;  PORTB |= 0x01;		 	// CS high
	sbi 0x18,0
	.dbline 596
;  
;  return data;
	.dbline -2
L58:
	xcall pop_gset2
	.dbline 0 ; func end
	ret
	.dbsym r data 20 c
	.dbsym r header 20 c
	.dbsym r address 22 c
	.dbend
	.dbfunc e read_data _read_data fc
;              i -> R16
;        data_in -> R18
	.even
_read_data::
	.dbline -1
	.dbline 601
; }
; /*****************************************************************/
; // call this routine to write data  
; unsigned char read_data(void)
; {
	.dbline 605
;  //unsigned char bit_counter=8;
;  unsigned char i,data_in;
; 
;  PORTB &= ~0x02;		  // have clock low
	cbi 0x18,1
	.dbline 606
;  data_in = 0;			  // reset the data register
	clr R18
	.dbline 608
;  
;  for (i=0;i<BIT_COUNTER;i++)
	clr R16
	xjmp L63
L60:
	.dbline 609
;  {
	.dbline 612
;  
;   //PORTB |= 0x02;  // clock high
;   data_in = data_in << 1;	 // left shift 1 place
	lsl R18
	.dbline 614
; 
;   if ((PINB & 0x04) == 0) 
	sbic 0x16,2
	rjmp L64
	.dbline 615
;   	 data_in &= ~0x01;	  // read 0 for data
	andi R18,254
	xjmp L65
L64:
	.dbline 617
;   else
;   	 data_in |= 0x01;	  // read 1 for data
	ori R18,1
L65:
	.dbline 619
	sbi 0x18,1
	.dbline 620
	cbi 0x18,1
	.dbline 621
L61:
	.dbline 608
	inc R16
L63:
	.dbline 608
	cpi R16,8
	brlo L60
	.dbline 622
;   
;   PORTB |= 0x02;  // clock high
;   PORTB &= ~0x02; // clock low
;  }
;  return data_in;
	mov R16,R18
	.dbline -2
L59:
	.dbline 0 ; func end
	ret
	.dbsym r i 16 c
	.dbsym r data_in 18 c
	.dbend
	.dbfunc e RESET_CS8416 _RESET_CS8416 fV
	.even
_RESET_CS8416::
	.dbline -1
	.dbline 626
; }
; /*****************************************************************/
; void RESET_CS8416(void)
; {
	.dbline 627
;  if (((Astatus & 0x10) != 0) && lock_status != 1){ //system is not locked and was previously not locked
	lds R2,_Astatus
	sbrs R2,4
	rjmp L67
	lds R24,_lock_status
	cpi R24,1
	breq L67
	.dbline 627
	.dbline 628
;     lock_status = 0;	  	  // system is not locked
	clr R2
	sts _lock_status,R2
	.dbline 629
; 	if (lock_counter <= (3*LOCK_COUNTER))  //increment counter, the value that is important is that it is greater than LOCK_COUNTER
	ldi R24,600
	ldi R25,2
	lds R2,_lock_counter
	lds R3,_lock_counter+1
	cp R24,R2
	cpc R25,R3
	brsh X1
	xjmp L68
X1:
	.dbline 630
; 	   ++lock_counter;			  // increment counter
	movw R24,R2
	adiw R24,1
	sts _lock_counter+1,R25
	sts _lock_counter,R24
	.dbline 631
; 	}
	xjmp L68
L67:
	.dbline 632
;  else if (((Astatus & 0x10) != 0) && lock_status == 1){ //system is not locked and was previously locked
	lds R2,_Astatus
	sbrs R2,4
	rjmp L71
	lds R24,_lock_status
	cpi R24,1
	brne L71
	.dbline 632
	.dbline 633
;     lock_status = 0;	  // system is not locked
	clr R2
	sts _lock_status,R2
	.dbline 634
; 	}
	xjmp L72
L71:
	.dbline 635
;  else if (((Astatus & 0x10) == 0) && lock_status != 1 && lock_counter >= LOCK_COUNTER){ //system is locked and was previously not locked
	lds R2,_Astatus
	sbrc R2,4
	rjmp L73
	lds R24,_lock_status
	cpi R24,1
	breq L73
	lds R24,_lock_counter
	lds R25,_lock_counter+1
	cpi R24,200
	ldi R30,0
	cpc R25,R30
	brlo L73
	.dbline 635
	.dbline 636
;     CS8416_write(0x04,0x00); // stop operation of CS8416 RUN=0 
	clr R18
	ldi R16,4
	xcall _CS8416_write
	.dbline 637
;  	wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 638
; 	CS8416_write(0x04,0x80); // normal operation of CS8416 RUN=1
	ldi R18,128
	ldi R16,4
	xcall _CS8416_write
	.dbline 640
;  	
; 	PORTC &= ~0x40;		 // reset the DOLBY card (RST)
	cbi 0x15,6
	.dbline 641
;  	wait_us(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_us
	.dbline 642
; 	lock_status = 1;	  //system is locked
	ldi R24,1
	sts _lock_status,R24
	.dbline 643
; 	lock_counter = 0;	  //restart counter
	clr R2
	clr R3
	sts _lock_counter+1,R3
	sts _lock_counter,R2
	.dbline 644
; 	PORTC |= 0x40;		 // take the DOLBY card out of reset (RST)
	sbi 0x15,6
	.dbline 645
;  	}
	xjmp L74
L73:
	.dbline 646
;   else { //system is locked and was already locked
	.dbline 647
;   	PORTE |= 0x10;		  // take CS8416 out of reset
	sbi 0x3,4
	.dbline 648
; 	lock_status = 1;	  // system is locked
	ldi R24,1
	sts _lock_status,R24
	.dbline 649
; 	lock_counter = 0;	  //restart counter
	clr R2
	clr R3
	sts _lock_counter+1,R3
	sts _lock_counter,R2
	.dbline 650
; 	}	
L74:
L72:
L68:
	.dbline -2
L66:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e init_DOLBY_CAT552 _init_DOLBY_CAT552 fV
	.even
_init_DOLBY_CAT552::
	.dbline -1
	.dbline 654
; }
; /*****************************************************************/
; void init_DOLBY_CAT552(void)
; {
	.dbline 655
;  PORTC |= 0x30;				 // Aux channel should always output Lt/Rt (MAP0/1)
	in R24,0x15
	ori R24,48
	out 0x15,R24
	.dbline 656
;  PORTC |= 0x08;				 // PCM metadata is enabled (PME)
	sbi 0x15,3
	.dbline 657
;  PORTC |= 0x07;				 // Aux Channel program select in Dolby E=1 (PRG0/1/2)
	in R24,0x15
	ori R24,7
	out 0x15,R24
	.dbline 659
;  
;  PORTG |= 0x10;				 // Pulldown Mode in Dolby E is disabled (PDN)
	lds R24,101
	ori R24,16
	sts 101,R24
	.dbline 661
;  //PORTG &= ~0x10;				 // Pulldown Mode in Dolby E is disabled (PDN)
;  PORTG |= 0x08;				 // Serial Control Port is disabled (CPE)
	lds R24,101
	ori R24,8
	sts 101,R24
	.dbline 664
;  
;  //PORTG &= ~0x02;				 // Audio Output Configuration(AOC1/0)
;  PORTG |= 0x03;
	lds R24,101
	ori R24,3
	sts 101,R24
	.dbline 666
;  
;  PORTD &= ~0x70;			 // Dolby listening mode (DD=Full, Dolby E=Dialnorm disable)(DLM0/1/2)
	in R24,0x12
	andi R24,143
	out 0x12,R24
	.dbline 669
;  //PORTD |= 0x10;				 // Dolby listening mode (DD=Full, Dolby E=Dialnorm disable)(DLM0/1/2)
;  
;  PORTB |= 0x80;				 // AES channel select is channel 1 (ACS)
	sbi 0x18,7
	.dbline 670
;  PORTB |= 0x20;				 // Pro logic disabled (PLE)
	sbi 0x18,5
	.dbline 671
;  PORTB |= 0x40;				 // Pro logic select is Pro Logic 1 (PLS)
	sbi 0x18,6
	.dbline 672
;  PORTB |= 0x10;				 // No Program Play mode in Dolby E (PGP)
	sbi 0x18,4
	.dbline 674
;  
;  PORTC |= 0x40;				 // take the DOLBY card out of reset (RST)
	sbi 0x15,6
	.dbline -2
L75:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e DOLBY_CAT552 _DOLBY_CAT552 fc
;              i -> R16
	.even
_DOLBY_CAT552::
	.dbline -1
	.dbline 679
;   
; }
; /*****************************************************************/
; unsigned char DOLBY_CAT552(void)
; {
	.dbline 682
;  unsigned char i;
;  
;  i = PINA;	   //read the data from the DOLBY card
	in R16,0x19
	.dbline 683
;  return i;
	.dbline -2
L76:
	.dbline 0 ; func end
	ret
	.dbsym r i 16 c
	.dbend
	.dbfunc e DOLBY_format _DOLBY_format fc
;              i -> R22
;         format -> R20
;           data -> R16
	.even
_DOLBY_format::
	xcall push_gset2
	.dbline -1
	.dbline 687
; }
; /*****************************************************************/
; unsigned char DOLBY_format(unsigned char data)
; {
	.dbline 691
;  unsigned char i;
;  unsigned char format;
;  
;  i = (data & 0x38);
	mov R22,R16
	andi R22,56
	.dbline 693
;  
;  if (lock_status == 0)
	lds R2,_lock_status
	tst R2
	brne L78
	.dbline 694
;  	format = 0;
	clr R20
	xjmp L79
L78:
	.dbline 696
;  else 
;  switch(i){
	clr R23
	cpi R22,24
	ldi R30,0
	cpc R23,R30
	breq L86
	ldi R24,24
	ldi R25,0
	cp R24,R22
	cpc R25,R23
	brlt L91
L90:
	cpi R22,8
	ldi R30,0
	cpc R23,R30
	breq L84
	ldi R24,8
	ldi R25,0
	cp R24,R22
	cpc R25,R23
	brlt L93
L92:
	cpi R22,0
	cpc R22,R23
	breq L83
X2:
	xjmp L80
L93:
	cpi R22,16
	ldi R30,0
	cpc R23,R30
	breq L85
	xjmp L80
L91:
	cpi R22,40
	ldi R30,0
	cpc R23,R30
	breq L88
	ldi R24,40
	ldi R25,0
	cp R24,R22
	cpc R25,R23
	brlt L95
L94:
	cpi R22,32
	ldi R30,0
	cpc R23,R30
	breq L87
	xjmp L80
L95:
	cpi R22,48
	ldi R30,0
	cpc R23,R30
	breq L89
	xjmp L80
X3:
	.dbline 696
L83:
	.dbline 698
;  case 0x00:
;  	  format = 2;					//is the Dolby Digital 32-bit
	ldi R20,2
	.dbline 699
; 	  break;
	xjmp L81
L84:
	.dbline 701
;  case 0x08:
;  	  format = 2;					//is the Dolby Digital 16-bit Ch1
	ldi R20,2
	.dbline 702
; 	  break;
	xjmp L81
L85:
	.dbline 704
;  case 0x10:
;  	  format = 2;					//is the Dolby Digital 16-bit Ch2
	ldi R20,2
	.dbline 705
; 	  break;
	xjmp L81
L86:
	.dbline 707
;  case 0x18:
;  	  format = 2;					//is the Dolby Digital 16-bit Ch1&2
	ldi R20,2
	.dbline 708
; 	  break;
	xjmp L81
L87:
	.dbline 710
;  case 0x20:
;  	  format = 3;					//is the Dolby E 24-bit
	ldi R20,3
	.dbline 711
; 	  break;
	xjmp L81
L88:
	.dbline 713
;  case 0x28:
;  	  format = 3;					//is the Dolby E 20-bit
	ldi R20,3
	.dbline 714
; 	  break;
	xjmp L81
L89:
	.dbline 716
;  case 0x30:
;  	  format = 3;					//is the Dolby E 16 bit
	ldi R20,3
	.dbline 717
; 	  break;
	xjmp L81
L80:
	.dbline 719
;  default:
;  	  format = 1;					//is the PCM
	ldi R20,1
	.dbline 720
; 	  }
L81:
L79:
	.dbline 721
;  return format;
	mov R16,R20
	.dbline -2
L77:
	xcall pop_gset2
	.dbline 0 ; func end
	ret
	.dbsym r i 22 c
	.dbsym r format 20 c
	.dbsym r data 16 c
	.dbend
	.dbfunc e DOLBY_configuration _DOLBY_configuration fc
;  configuration -> R20
;              i -> R20
;           data -> R16
	.even
_DOLBY_configuration::
	xcall push_gset1
	.dbline -1
	.dbline 725
; }
; /*****************************************************************/
; unsigned char DOLBY_configuration(unsigned char data)
; {
	.dbline 729
;  unsigned char i;
;  unsigned char configuration;
;  
;  i = (data & 0x07);
	mov R20,R16
	andi R20,7
	.dbline 731
	clr R21
	cpi R20,0
	cpc R20,R21
	breq L100
X4:
	cpi R20,1
	ldi R30,0
	cpc R21,R30
	breq L101
	cpi R20,2
	ldi R30,0
	cpc R21,R30
	breq L102
	cpi R20,3
	ldi R30,0
	cpc R21,R30
	breq L103
	cpi R20,4
	ldi R30,0
	cpc R21,R30
	breq L104
	cpi R20,5
	ldi R30,0
	cpc R21,R30
	breq L105
	cpi R20,6
	ldi R30,0
	cpc R21,R30
	breq L106
	xjmp L97
X5:
	.dbline 731
;   
;  switch(i){ // only dolby e
L100:
	.dbline 734
;  
;  case 0:
;  	  configuration = 11;	 			   	//is 5.1  or 3/2L configuration
	ldi R20,11
	.dbline 735
; 	  break;
	xjmp L98
L101:
	.dbline 737
;  case 1:
;  	  configuration = 0;					//is 5.1+2 or 3/2 configuration
	clr R20
	.dbline 738
; 	  break;
	xjmp L98
L102:
	.dbline 740
;  case 2:
;  	  configuration = 1;					//is 5.1+1+1 or 3/1 configuration
	ldi R20,1
	.dbline 741
; 	  break;
	xjmp L98
L103:
	.dbline 743
;  case 3:
;  	  configuration = 6;					//is 2+2+2+2 or 2/0 configuration
	ldi R20,6
	.dbline 744
; 	  break;
	xjmp L98
L104:
	.dbline 746
;  case 4:
;  	  configuration = 14;	 			   	//is 2+2+2 or 2/0 configuration
	ldi R20,14
	.dbline 747
; 	  break;
	xjmp L98
L105:
	.dbline 749
;  case 5:
;  	  configuration = 10;					//is 1+1+1+1+1+1+1+1 or 1+1 configuration
	ldi R20,10
	.dbline 750
; 	  break;
	xjmp L98
L106:
	.dbline 752
;  case 6:
;  	  configuration = 17;					//is 1+1+1+1+1+1 or 1/0 configuration
	ldi R20,17
	.dbline 753
; 	  break;
	xjmp L98
L97:
	.dbline 755
;  default:
;  	  configuration = 22;					//is OTHER configuration
	ldi R20,22
	.dbline 756
; 	  }
L98:
	.dbline 757
;  return configuration;
	mov R16,R20
	.dbline -2
L96:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbsym r configuration 20 c
	.dbsym r i 20 c
	.dbsym r data 16 c
	.dbend
	.dbfunc e DOLBY_video_sync _DOLBY_video_sync fc
;              i -> R20
;           data -> R16
	.even
_DOLBY_video_sync::
	xcall push_gset1
	.dbline -1
	.dbline 761
; }
; /*****************************************************************/
; unsigned char DOLBY_video_sync(unsigned char data)
; {
	.dbline 764
;  unsigned char i;
;  
;  if ((data & 0x40) == 0)
	sbrc R16,6
	rjmp L108
	.dbline 765
;  	i = 0; 	 	   // video not present or invalid
	clr R20
	xjmp L109
L108:
	.dbline 768
;  else
;  	//i = 2;		   // video is in sync with Dolby E frame rate
; 	i = 1;		   // video is in sync with Dolby E frame rate
	ldi R20,1
L109:
	.dbline 770
; 
;  return i;
	mov R16,R20
	.dbline -2
L107:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbsym r i 20 c
	.dbsym r data 16 c
	.dbend
	.dbfunc e DOLBY_error _DOLBY_error fc
;              i -> R20
;           data -> R16
	.even
_DOLBY_error::
	xcall push_gset1
	.dbline -1
	.dbline 774
; }  
; /*****************************************************************/
; unsigned char DOLBY_error(unsigned char data)
; {
	.dbline 777
;  unsigned char i;
;  
;  if ((data & 0x80) == 0)
	sbrc R16,7
	rjmp L111
	.dbline 778
;  	i = 0; 	 	   // Module Error
	clr R20
	xjmp L112
L111:
	.dbline 780
;  else
;  	i = 1;		   // Normal Operation
	ldi R20,1
L112:
	.dbline 782
; 
;  return i;
	mov R16,R20
	.dbline -2
L110:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbsym r i 20 c
	.dbsym r data 16 c
	.dbend
	.dbfunc e wait_ms _wait_ms fV
;              i -> R20,R21
;           time -> R16,R17
	.even
_wait_ms::
	xcall push_gset1
	.dbline -1
	.dbline 786
; }  
; /*************************************************************/
; void wait_ms(int time)
; {
	xjmp L115
L114:
	.dbline 789
; 	int i;
; 	
; 	while(time){
	.dbline 790
; 	 		  for(i=0;i<100;i++)
	clr R20
	clr R21
L117:
	.dbline 791
	wdr
L118:
	.dbline 790
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 790
	cpi R20,100
	ldi R30,0
	cpc R21,R30
	brlt L117
	.dbline 793
	subi R16,1
	sbci R17,0
	.dbline 794
L115:
	.dbline 789
	cpi R16,0
	cpc R16,R17
	brne L114
X6:
	.dbline -2
L113:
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
	.dbline 799
; 			  	  WDR();		  // this loop equals one ms
; 	 		  
; 			  --time;
; 			  }
; 			  
; }	 
; /*************************************************************/
; void wait_us(int time)
; {
	xjmp L123
L122:
	.dbline 802
; 	int i;
; 	
; 	while(time){
	.dbline 803
; 	 		  for(i=0;i<=1;i++)
	clr R20
	clr R21
L125:
	.dbline 804
	wdr
L126:
	.dbline 803
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 803
	ldi R24,1
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brge L125
	.dbline 806
	subi R16,1
	sbci R17,0
	.dbline 807
L123:
	.dbline 802
	cpi R16,0
	cpc R16,R17
	brne L122
X7:
	.dbline -2
L121:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbsym r i 20 I
	.dbsym r time 16 I
	.dbend
	.dbfunc e main _main fV
	.even
_main::
	.dbline -1
	.dbline 812
; 			  	  WDR();		  // this loop equals one us
; 	 		  
; 			  --time;
; 			  }
; 			  
; }	 		
; /*****************************************************************/
; void main()
; {
	.dbline 813
;  	initialization();
	xcall _initialization
	xjmp L131
L130:
	.dbline 816
	.dbline 817
	wdr
	.dbline 818
	ldi R16,12
	xcall _CS8416_read
	sts _Astatus,R16
	.dbline 820
	xcall _RESET_CS8416
	.dbline 822
	wdr
	.dbline 823
	xcall _DOLBY_CAT552
	sts _Dflags,R16
	.dbline 824
	xcall _DOLBY_format
	sts _Dformat,R16
	.dbline 825
	lds R16,_Dflags
	xcall _DOLBY_configuration
	sts _Dconfig,R16
	.dbline 826
	lds R16,_Dflags
	xcall _DOLBY_video_sync
	sts _Dvideo,R16
	.dbline 827
	lds R16,_Dflags
	xcall _DOLBY_error
	sts _Dstatus,R16
	.dbline 829
	wdr
	.dbline 830
	xcall _UART0_receive
	sts _uart_rx_data0,R16
	.dbline 831
	xcall _UART0_translate
	.dbline 832
	xcall _UART0_setup
	.dbline 833
	xcall _UART0_transmit_counter
	.dbline 835
L131:
	.dbline 815
	xjmp L130
X8:
	.dbline -2
L129:
	.dbline 0 ; func end
	ret
	.dbend
	.area bss(ram, con, rel)
	.dbfile H:\ams4e\Software\Pod33\AMS8PR~1\ams4e-2.c
_uart_rx_data0::
	.blkb 1
	.dbsym e uart_rx_data0 _uart_rx_data0 c
_uart_tx_data0::
	.blkb 1
	.dbsym e uart_tx_data0 _uart_tx_data0 c
_uart_rx_buffer0::
	.blkb 10
	.dbsym e uart_rx_buffer0 _uart_rx_buffer0 A[10:10]c
_transmit_counter0::
	.blkb 1
	.dbsym e transmit_counter0 _transmit_counter0 c
_volume::
	.blkb 1
	.dbsym e volume _volume c
_type::
	.blkb 1
	.dbsym e type _type c
_input::
	.blkb 1
	.dbsym e input _input c
_uart_rx_data::
	.blkb 1
	.dbsym e uart_rx_data _uart_rx_data c
_uart_tx_data::
	.blkb 1
	.dbsym e uart_tx_data _uart_tx_data c
_Dvideo::
	.blkb 1
	.dbsym e Dvideo _Dvideo c
_Dstatus::
	.blkb 1
	.dbsym e Dstatus _Dstatus c
_Dformat::
	.blkb 1
	.dbsym e Dformat _Dformat c
_Dflags::
	.blkb 1
	.dbsym e Dflags _Dflags c
_Dconfig::
	.blkb 1
	.dbsym e Dconfig _Dconfig c
_lock_status::
	.blkb 1
	.dbsym e lock_status _lock_status c
_Astatus::
	.blkb 1
	.dbsym e Astatus _Astatus c
_Aformat::
	.blkb 1
	.dbsym e Aformat _Aformat c
