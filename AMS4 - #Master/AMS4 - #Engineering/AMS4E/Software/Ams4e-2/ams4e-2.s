	.module ams4e-2.c
	.area data(ram, con, rel)
_lock_counter::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile J:\ams4e\Software\Ams4e-2\ams4e-2.c
	.dbsym e lock_counter _lock_counter i
_buffer_free::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile J:\ams4e\Software\Ams4e-2\ams4e-2.c
	.dbsym e buffer_free _buffer_free c
_receive_byte1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile J:\ams4e\Software\Ams4e-2\ams4e-2.c
	.dbsym e receive_byte1 _receive_byte1 c
_uart_new::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile J:\ams4e\Software\Ams4e-2\ams4e-2.c
	.dbsym e uart_new _uart_new c
_uart_valid::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile J:\ams4e\Software\Ams4e-2\ams4e-2.c
	.dbsym e uart_valid _uart_valid c
	.area text(rom, con, rel)
	.dbfile J:\ams4e\Software\Ams4e-2\ams4e-2.c
	.dbfunc e initialization _initialization fV
	.even
_initialization::
	.dbline -1
	.dbline 61
; // May 6, 2004 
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
; /* variable declarations */
; 
; unsigned char Aformat, Astatus, lock_status;
; unsigned int lock_counter=0;
; unsigned char Dconfig, Dflags, Dformat, Dstatus, Dvideo;
; unsigned char uart_tx_data, uart_rx_data, buffer_free = 0, receive_byte1 = 0, uart_new = 0, uart_valid = 0;
; unsigned char input, type, volume;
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
; void UART_setup(unsigned char format, unsigned char configuration, unsigned char video_sync, unsigned char error);
; unsigned char UART_translate(void);
; void uart0_init(void);
; void UART0_transmit(unsigned char data);
; unsigned char UART0_receive(void);
; void UART0_flush(void);
; 
; /**************************************************************/
; //call this routine to initialise all peripherals
; void initialization(void)
; {
	.dbline 64
;  //stop errant interrupts until set up
; 
;  CLI(); 	   			  //disable all interrupts
	cli
	.dbline 65
;  XDIV  = 0x00; 			  //xtal divider
	clr R2
	out 0x3c,R2
	.dbline 66
;  XMCRA = 0x00; 			  //external memory
	sts 109,R2
	.dbline 67
;  port_init();
	xcall _port_init
	.dbline 68
;  watchdog_init();
	xcall _watchdog_init
	.dbline 69
;  uart0_init();
	xcall _uart0_init
	.dbline 71
;  
;  MCUCR = 0x00;
	clr R2
	out 0x35,R2
	.dbline 72
;  MCUCSR = 0x00;	 		  //JTAG enabled
	out 0x34,R2
	.dbline 73
;  EICRA = 0x00; 	 		  //extended ext ints
	sts 106,R2
	.dbline 74
;  EICRB = 0x00; 			  //extended ext ints
	out 0x3a,R2
	.dbline 75
;  EIMSK = 0x00;
	out 0x39,R2
	.dbline 76
;  TIMSK = 0x00; 			  //timer interrupt sources
	out 0x37,R2
	.dbline 77
;  ETIMSK = 0x00; 		  //extended timer interrupt sources
	sts 125,R2
	.dbline 78
;  SEI();   				  //re-enable interrupts
	sei
	.dbline 83
; 
;  //all peripherals are now initialised
; 
;  //initialize the audio reciever
;  init_CS8416();
	xcall _init_CS8416
	.dbline 85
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
	.dbline 90
;  
; }
; /*********************************************************************/
; void port_init(void)
; {
	.dbline 91
;  PORTA = 0xFF;
	ldi R24,255
	out 0x1b,R24
	.dbline 92
;  DDRA  = 0x00;
	clr R2
	out 0x1a,R2
	.dbline 93
;  PORTB = 0xF4;
	ldi R24,244
	out 0x18,R24
	.dbline 94
;  DDRB  = 0xFB;
	ldi R24,251
	out 0x17,R24
	.dbline 95
;  PORTC = 0xBF; //m103 output only
	ldi R24,191
	out 0x15,R24
	.dbline 96
;  DDRC  = 0xFF;
	ldi R24,255
	out 0x14,R24
	.dbline 97
;  PORTD = 0xFF;
	out 0x12,R24
	.dbline 98
;  DDRD  = 0x00;
	out 0x11,R2
	.dbline 99
;  PORTE = 0xEF;
	ldi R24,239
	out 0x3,R24
	.dbline 100
;  DDRE  = 0xFF;
	ldi R24,255
	out 0x2,R24
	.dbline 101
;  PORTF = 0xFF;
	sts 98,R24
	.dbline 102
;  DDRF  = 0xFF;
	sts 97,R24
	.dbline 103
;  PORTG = 0x1F;
	ldi R24,31
	sts 101,R24
	.dbline 104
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
	.dbline 112
;  
;  //_StackCheck();
; }
; /******************************************************************/
; //Watchdog initialisation
; // prescale: 16K cycles
; void watchdog_init(void)
; {
	.dbline 113
;  WDR(); //this prevents a timout on enabling
	wdr
	.dbline 114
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
	.dbline 124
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
	.dbline 125
;  UCSR0B = 0x00; 	 //disable while setting baud rate
	clr R2
	out 0xa,R2
	.dbline 126
;  UCSR0A = 0x00;
	out 0xb,R2
	.dbline 127
;  UCSR0C = 0x06;
	ldi R24,6
	sts 149,R24
	.dbline 128
;  UBRR0L = 0x1F; 	 //set baud rate lo
	ldi R24,31
	out 0x9,R24
	.dbline 129
;  UBRR0H = 0x00; 	 //set baud rate hi
	sts 144,R2
	.dbline 130
;  UCSR0B = 0x18;
	ldi R24,24
	out 0xa,R24
	.dbline 132
; 
;  PORTF |= 0x08; 	 //set U10 to be TX
	lds R24,98
	ori R24,8
	sts 98,R24
	.dbline 133
;  PORTF &= ~0x04; 	 //set U8 to be RX
	lds R24,98
	andi R24,251
	sts 98,R24
	.dbline -2
L4:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e UART0_transmit _UART0_transmit fV
;           data -> R16
	.even
_UART0_transmit::
	.dbline -1
	.dbline 139
;  
; }
; 
; /*****************************************************************/
; void UART0_transmit(unsigned char data)
; {
	.dbline 142
; 	 //if (data != 0){
; 	 /* wait for empty transmit buffer */
; 	 	if (buffer_free == 0){	// then data has been refreshed
	lds R2,_buffer_free
	tst R2
	brne L6
	.dbline 142
	.dbline 143
; 				if ((UCSR0A & 0x20) != 0){	  // UDRE0 is bit 5
	sbis 0xb,5
	rjmp L8
	.dbline 143
	.dbline 145
; 	 			   /* Put data into buffer and send it*/
; 		   		   UDR0 = data;
	out 0xc,R16
	.dbline 146
; 				   buffer_free = 1; //new data has been transmitted
	ldi R24,1
	sts _buffer_free,R24
	.dbline 147
; 				   }
L8:
	.dbline 148
L6:
	.dbline -2
L5:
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
	.dbline 152
; 			}
; }
; /****************************************************************/
; unsigned char UART0_receive(void)
; {
	.dbline 158
;  unsigned char i;
;  unsigned char dummy;
;  
; 	/* wait for data to be recieved */
; 	//while (! (UCSR0A & (1<<RXC0)))
; 	if ((UCSR0A & 0x80) != 0){	//RXC0 is bit 7
	sbis 0xb,7
	rjmp L11
	.dbline 158
	.dbline 160
; 		/* get and return received data from buffer */
; 		if ((UCSR0A & 0x1C) == 0){
	in R24,0xb
	andi R24,28
	brne L13
	.dbline 160
	.dbline 161
; 		   i = UDR0;
	in R16,0xc
	.dbline 162
; 		   uart_new = 1;
	ldi R24,1
	sts _uart_new,R24
	.dbline 163
; 		}
	xjmp L14
L13:
	.dbline 165
; 		else
; 		   dummy = UDR0;
	in R18,0xc
L14:
	.dbline 166
; 	}
L11:
	.dbline 168
; 		
;  return i;
	.dbline -2
L10:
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
	.dbline 172
; }
; /***************************************************************/
; void UART0_flush(void)
; {
	xjmp L17
L16:
	.dbline 178
	in R16,0xc
L17:
	.dbline 178
; 	 unsigned char dummy;
; 	 
; 	 /* if data is available in the receiver buffer empty it */
; 	 
; 	 //while (UCSR0A & (1<<RXC0)) dummy = UDR0;
; 	 while ((UCSR0A & 0x80) == 0) dummy = UDR0;		//RXC0 is bit 7
	sbis 0xb,7
	rjmp L16
	.dbline -2
L15:
	.dbline 0 ; func end
	ret
	.dbsym r dummy 16 c
	.dbend
	.dbfunc e init_CS8416 _init_CS8416 fV
	.even
_init_CS8416::
	.dbline -1
	.dbline 184
; 	 	 
; }
; /*****************************************************************/
; // call this routine to initialise the audio receiver
; void init_CS8416(void)
; {
	.dbline 185
;  PORTE |= 0x10;		  // take CS8416 out of reset
	sbi 0x3,4
	.dbline 187
;  
;  CS8416_write(0x00,0x00); // send to address 0
	clr R18
	clr R16
	xcall _CS8416_write
	.dbline 188
;  CS8416_write(0x01,0x14); // send to address 1
	ldi R18,20
	ldi R16,1
	xcall _CS8416_write
	.dbline 189
;  CS8416_write(0x04,0x80); // send to address 4
	ldi R18,128
	ldi R16,4
	xcall _CS8416_write
	.dbline 191
;  //CS8416_write(0x05,0x83); // send to address 5
;  CS8416_write(0x05,0x84); // send to address 5
	ldi R18,132
	ldi R16,5
	xcall _CS8416_write
	.dbline 192
;  CS8416_write(0x06,0x10); // send to address 6
	ldi R18,16
	ldi R16,6
	xcall _CS8416_write
	.dbline -2
L19:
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
	.dbline 197
; }
; /*****************************************************************/
; // call this routine to write to the audio reciever
; void CS8416_write(unsigned char address, unsigned char data)
; {
	.dbline 200
;  unsigned char header;
;  
;  PORTB &= ~0x01;	 	  // CS low 
	cbi 0x18,0
	.dbline 201
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R24,32
	mov R10,R24
	.dbline 202
;  write_data(header);	
	mov R16,R24
	xcall _write_data
	.dbline 203
;  write_data(address);
	mov R16,R22
	xcall _write_data
	.dbline 204
;  write_data(data);
	mov R16,R20
	xcall _write_data
	.dbline 205
;  PORTB |= 0x01;		 	// CS high
	sbi 0x18,0
	.dbline -2
L20:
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
	.dbline 210
; }
; /*****************************************************************/
; // call this routine to write data  
; void write_data(unsigned char data_out)
; {
	.dbline 214
;  //unsigned char bit_counter=8;
;  unsigned char i;
;  
;  PORTB &= ~0x02;		  // have clock low
	cbi 0x18,1
	.dbline 215
;  for (i=0;i<BIT_COUNTER;i++)
	clr R20
	xjmp L25
L22:
	.dbline 216
;  {
	.dbline 217
;   if ((data_out & 0x80) == 0) 
	sbrc R16,7
	rjmp L26
	.dbline 218
;   	 PORTB &= ~0x08;	  	   // send 0 for data
	cbi 0x18,3
	xjmp L27
L26:
	.dbline 220
;   else
;   	 PORTB |= 0x08;	   		   // send 1 for data
	sbi 0x18,3
L27:
	.dbline 222
	lsl R16
	.dbline 224
	sbi 0x18,1
	.dbline 225
	cbi 0x18,1
	.dbline 226
L23:
	.dbline 215
	inc R20
L25:
	.dbline 215
	cpi R20,8
	brlo L22
	.dbline -2
L21:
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
	.dbline 231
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
	.dbline 235
;  unsigned char header;
;  unsigned char data;
;  
;  PORTB &= ~0x01;	 	  // CS low 
	cbi 0x18,0
	.dbline 236
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R20,32
	.dbline 237
;  write_data(header);	
	mov R16,R20
	xcall _write_data
	.dbline 238
;  write_data(address);
	mov R16,R22
	xcall _write_data
	.dbline 239
;  PORTB |= 0x01;		 	// CS high
	sbi 0x18,0
	.dbline 241
;  
;  PORTB &= ~0x01;	 	  // CS low 
	cbi 0x18,0
	.dbline 242
;  header = 0x21;		 	// this 0010 000(1) for read
	ldi R20,33
	.dbline 243
;  write_data(header);
	mov R16,R20
	xcall _write_data
	.dbline 244
;  data = read_data();
	xcall _read_data
	mov R20,R16
	.dbline 245
;  PORTB |= 0x01;		 	// CS high
	sbi 0x18,0
	.dbline 247
;  
;  return data;
	.dbline -2
L28:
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
	.dbline 252
; }
; /*****************************************************************/
; // call this routine to write data  
; unsigned char read_data(void)
; {
	.dbline 256
;  //unsigned char bit_counter=8;
;  unsigned char i,data_in;
; 
;  PORTB &= ~0x02;		  // have clock low
	cbi 0x18,1
	.dbline 257
;  data_in = 0;			  // reset the data register
	clr R18
	.dbline 259
;  
;  for (i=0;i<BIT_COUNTER;i++)
	clr R16
	xjmp L33
L30:
	.dbline 260
;  {
	.dbline 263
;  
;   //PORTB |= 0x02;  // clock high
;   data_in = data_in << 1;	 // left shift 1 place
	lsl R18
	.dbline 265
; 
;   if ((PINB & 0x04) == 0) 
	sbic 0x16,2
	rjmp L34
	.dbline 266
;   	 data_in &= ~0x01;	  // read 0 for data
	andi R18,254
	xjmp L35
L34:
	.dbline 268
;   else
;   	 data_in |= 0x01;	  // read 1 for data
	ori R18,1
L35:
	.dbline 270
	sbi 0x18,1
	.dbline 271
	cbi 0x18,1
	.dbline 272
L31:
	.dbline 259
	inc R16
L33:
	.dbline 259
	cpi R16,8
	brlo L30
	.dbline 273
;   
;   PORTB |= 0x02;  // clock high
;   PORTB &= ~0x02; // clock low
;  }
;  return data_in;
	mov R16,R18
	.dbline -2
L29:
	.dbline 0 ; func end
	ret
	.dbsym r i 16 c
	.dbsym r data_in 18 c
	.dbend
	.dbfunc e RESET_CS8416 _RESET_CS8416 fV
	.even
_RESET_CS8416::
	.dbline -1
	.dbline 277
; }
; /*****************************************************************/
; void RESET_CS8416(void)
; {
	.dbline 278
;  if (((Astatus & 0x10) != 0) && lock_status != 1){ //system is not locked and was previously not locked
	lds R2,_Astatus
	sbrs R2,4
	rjmp L37
	lds R24,_lock_status
	cpi R24,1
	breq L37
	.dbline 278
	.dbline 279
;     lock_status = 0;	  	  // system is not locked
	clr R2
	sts _lock_status,R2
	.dbline 280
; 	if (lock_counter <= (3*LOCK_COUNTER))  //increment counter, the value that is important is that it is greater than LOCK_COUNTER
	ldi R24,600
	ldi R25,2
	lds R2,_lock_counter
	lds R3,_lock_counter+1
	cp R24,R2
	cpc R25,R3
	brsh X0
	xjmp L38
X0:
	.dbline 281
; 	   ++lock_counter;			  // increment counter
	movw R24,R2
	adiw R24,1
	sts _lock_counter+1,R25
	sts _lock_counter,R24
	.dbline 282
; 	}
	xjmp L38
L37:
	.dbline 283
;  else if (((Astatus & 0x10) != 0) && lock_status == 1){ //system is not locked and was previously locked
	lds R2,_Astatus
	sbrs R2,4
	rjmp L41
	lds R24,_lock_status
	cpi R24,1
	brne L41
	.dbline 283
	.dbline 284
;     lock_status = 0;	  // system is not locked
	clr R2
	sts _lock_status,R2
	.dbline 285
; 	}
	xjmp L42
L41:
	.dbline 286
;  else if (((Astatus & 0x10) == 0) && lock_status != 1 && lock_counter >= LOCK_COUNTER){ //system is locked and was previously not locked
	lds R2,_Astatus
	sbrc R2,4
	rjmp L43
	lds R24,_lock_status
	cpi R24,1
	breq L43
	lds R24,_lock_counter
	lds R25,_lock_counter+1
	cpi R24,200
	ldi R30,0
	cpc R25,R30
	brlo L43
	.dbline 286
	.dbline 287
;     CS8416_write(0x04,0x00); // stop operation of CS8416 RUN=0 
	clr R18
	ldi R16,4
	xcall _CS8416_write
	.dbline 288
;  	wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 289
; 	CS8416_write(0x04,0x80); // normal operation of CS8416 RUN=1
	ldi R18,128
	ldi R16,4
	xcall _CS8416_write
	.dbline 291
;  	
; 	PORTC &= ~0x40;		 // reset the DOLBY card (RST)
	cbi 0x15,6
	.dbline 292
;  	wait_us(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_us
	.dbline 293
; 	lock_status = 1;	  //system is locked
	ldi R24,1
	sts _lock_status,R24
	.dbline 294
; 	lock_counter = 0;	  //restart counter
	clr R2
	clr R3
	sts _lock_counter+1,R3
	sts _lock_counter,R2
	.dbline 295
; 	PORTC |= 0x40;		 // take the DOLBY card out of reset (RST)
	sbi 0x15,6
	.dbline 296
;  	}
	xjmp L44
L43:
	.dbline 297
;   else { //system is locked and was already locked
	.dbline 298
;   	PORTE |= 0x10;		  // take CS8416 out of reset
	sbi 0x3,4
	.dbline 299
; 	lock_status = 1;	  // system is locked
	ldi R24,1
	sts _lock_status,R24
	.dbline 300
; 	lock_counter = 0;	  //restart counter
	clr R2
	clr R3
	sts _lock_counter+1,R3
	sts _lock_counter,R2
	.dbline 301
; 	}	
L44:
L42:
L38:
	.dbline -2
L36:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e init_DOLBY_CAT552 _init_DOLBY_CAT552 fV
	.even
_init_DOLBY_CAT552::
	.dbline -1
	.dbline 305
; }
; /*****************************************************************/
; void init_DOLBY_CAT552(void)
; {
	.dbline 306
;  PORTC |= 0x30;				 // Aux channel should always output Lt/Rt (MAP0/1)
	in R24,0x15
	ori R24,48
	out 0x15,R24
	.dbline 307
;  PORTC |= 0x08;				 // PCM metadata is enabled (PME)
	sbi 0x15,3
	.dbline 308
;  PORTC |= 0x07;				 // Aux Channel program select in Dolby E=1 (PRG0/1/2)
	in R24,0x15
	ori R24,7
	out 0x15,R24
	.dbline 310
;  
;  PORTG |= 0x10;				 // Pulldown Mode in Dolby E is disabled (PDN)
	lds R24,101
	ori R24,16
	sts 101,R24
	.dbline 312
;  //PORTG &= ~0x10;				 // Pulldown Mode in Dolby E is disabled (PDN)
;  PORTG |= 0x08;				 // Serial Control Port is disabled (CPE)
	lds R24,101
	ori R24,8
	sts 101,R24
	.dbline 315
;  
;  //PORTG &= ~0x02;				 // Audio Output Configuration(AOC1/0)
;  PORTG |= 0x03;
	lds R24,101
	ori R24,3
	sts 101,R24
	.dbline 317
;  
;  PORTD |= 0x70;				 // Dolby listening mode (DD=Full, Dolby E=Dialnorm disable)(DLM0/1/2)
	in R24,0x12
	ori R24,112
	out 0x12,R24
	.dbline 319
;  
;  PORTB |= 0x80;				 // AES channel select is channel 1 (ACS)
	sbi 0x18,7
	.dbline 320
;  PORTB |= 0x20;				 // Pro logic disabled (PLE)
	sbi 0x18,5
	.dbline 321
;  PORTB |= 0x40;				 // Pro logic select is Pro Logic 1 (PLS)
	sbi 0x18,6
	.dbline 322
;  PORTB |= 0x10;				 // No Program Play mode in Dolby E (PGP)
	sbi 0x18,4
	.dbline 324
;  
;  PORTC |= 0x40;				 // take the DOLBY card out of reset (RST)
	sbi 0x15,6
	.dbline -2
L45:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e DOLBY_CAT552 _DOLBY_CAT552 fc
;              i -> R16
	.even
_DOLBY_CAT552::
	.dbline -1
	.dbline 329
;   
; }
; /*****************************************************************/
; unsigned char DOLBY_CAT552(void)
; {
	.dbline 332
;  unsigned char i;
;  
;  i = PINA;	   //read the data from the DOLBY card
	in R16,0x19
	.dbline 333
;  return i;
	.dbline -2
L46:
	.dbline 0 ; func end
	ret
	.dbsym r i 16 c
	.dbend
	.dbfunc e DOLBY_format _DOLBY_format fc
;         format -> R20
;              i -> R20
;           data -> R16
	.even
_DOLBY_format::
	xcall push_gset1
	.dbline -1
	.dbline 337
; }
; /*****************************************************************/
; unsigned char DOLBY_format(unsigned char data)
; {
	.dbline 341
;  unsigned char i;
;  unsigned char format;
;  
;  i = (data & 0x38);					//the 3 LSBs are the data that is needed
	mov R20,R16
	andi R20,56
	.dbline 343
;  
;  switch(i){
	clr R21
	cpi R20,24
	ldi R30,0
	cpc R21,R30
	breq L54
	ldi R24,24
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brlt L59
L58:
	cpi R20,8
	ldi R30,0
	cpc R21,R30
	breq L52
	ldi R24,8
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brlt L61
L60:
	cpi R20,0
	cpc R20,R21
	breq L51
X1:
	xjmp L48
L61:
	cpi R20,16
	ldi R30,0
	cpc R21,R30
	breq L53
	xjmp L48
L59:
	cpi R20,40
	ldi R30,0
	cpc R21,R30
	breq L56
	ldi R24,40
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brlt L63
L62:
	cpi R20,32
	ldi R30,0
	cpc R21,R30
	breq L55
	xjmp L48
L63:
	cpi R20,48
	ldi R30,0
	cpc R21,R30
	breq L57
	xjmp L48
X2:
	.dbline 343
L51:
	.dbline 345
;  case 0x00:
;  	  format = 0x00;					//is the Dolby Digital 32-bit
	clr R20
	.dbline 346
; 	  break;
	xjmp L49
L52:
	.dbline 348
;  case 0x08:
;  	  format = 0x10;					//is the Dolby Digital 16-bit Ch1
	ldi R20,16
	.dbline 349
; 	  break;
	xjmp L49
L53:
	.dbline 351
;  case 0x10:
;  	  format = 0x20;					//is the Dolby Digital 16-bit Ch2
	ldi R20,32
	.dbline 352
; 	  break;
	xjmp L49
L54:
	.dbline 354
;  case 0x18:
;  	  format = 0x30;					//is the Dolby Digital 16-bit Ch1&2
	ldi R20,48
	.dbline 355
; 	  break;
	xjmp L49
L55:
	.dbline 357
;  case 0x20:
;  	  format = 0x40;					//is the Dolby E 24-bit
	ldi R20,64
	.dbline 358
; 	  break;
	xjmp L49
L56:
	.dbline 360
;  case 0x28:
;  	  format = 0x50;					//is the Dolby E 20-bit
	ldi R20,80
	.dbline 361
; 	  break;
	xjmp L49
L57:
	.dbline 363
;  case 0x30:
;  	  format = 0x60;					//is the Dolby E 16 bit
	ldi R20,96
	.dbline 364
; 	  break;
	xjmp L49
L48:
	.dbline 366
;  default:
;  	  format = 0x70;					//is the PCM
	ldi R20,112
	.dbline 367
; 	  }
L49:
	.dbline 368
;  return format;
	mov R16,R20
	.dbline -2
L47:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbsym r format 20 c
	.dbsym r i 20 c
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
	.dbline 372
; }
; /*****************************************************************/
; unsigned char DOLBY_configuration(unsigned char data)
; {
	.dbline 376
;  unsigned char i;
;  unsigned char configuration;
;  
;  i = (data & 0x07);
	mov R20,R16
	andi R20,7
	.dbline 378
	clr R21
	cpi R20,0
	cpc R20,R21
	breq L68
X3:
	cpi R20,1
	ldi R30,0
	cpc R21,R30
	breq L69
	cpi R20,2
	ldi R30,0
	cpc R21,R30
	breq L70
	cpi R20,3
	ldi R30,0
	cpc R21,R30
	breq L71
	cpi R20,4
	ldi R30,0
	cpc R21,R30
	breq L72
	cpi R20,5
	ldi R30,0
	cpc R21,R30
	breq L73
	cpi R20,6
	ldi R30,0
	cpc R21,R30
	breq L74
	xjmp L65
X4:
	.dbline 378
;  
;  switch(i){
L68:
	.dbline 380
;  case 0:
;  	  configuration = 0x00;	 			   	//is 5.1  or 3/2L configuration
	clr R20
	.dbline 381
; 	  break;
	xjmp L66
L69:
	.dbline 383
;  case 1:
;  	  configuration = 0x02;					//is 5.1+2 or 3/2 configuration
	ldi R20,2
	.dbline 384
; 	  break;
	xjmp L66
L70:
	.dbline 386
;  case 2:
;  	  configuration = 0x04;					//is 5.1+1+1 or 3/1 configuration
	ldi R20,4
	.dbline 387
; 	  break;
	xjmp L66
L71:
	.dbline 389
;  case 3:
;  	  configuration = 0x06;					//is 2+2+2+2 or 2/0 configuration
	ldi R20,6
	.dbline 390
; 	  break;
	xjmp L66
L72:
	.dbline 392
;  case 4:
;  	  configuration = 0x08;	 			   	//is 2+2+2 or 2/0 configuration
	ldi R20,8
	.dbline 393
; 	  break;
	xjmp L66
L73:
	.dbline 395
;  case 5:
;  	  configuration = 0x0A;					//is 1+1+1+1+1+1+1+1 or 1+1 configuration
	ldi R20,10
	.dbline 396
; 	  break;
	xjmp L66
L74:
	.dbline 398
;  case 6:
;  	  configuration = 0x0C;					//is 1+1+1+1+1+1 or 1/0 configuration
	ldi R20,12
	.dbline 399
; 	  break;
	xjmp L66
L65:
	.dbline 401
;  default:
;  	  configuration = 0x0E;					//is OTHER configuration
	ldi R20,14
	.dbline 402
; 	  }
L66:
	.dbline 403
;  return configuration;
	mov R16,R20
	.dbline -2
L64:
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
	.dbline 407
; }
; /*****************************************************************/
; unsigned char DOLBY_video_sync(unsigned char data)
; {
	.dbline 410
;  unsigned char i;
;  
;  if ((data & 0x40) == 0)
	sbrc R16,6
	rjmp L76
	.dbline 411
;  	i = 0; 	 	   // video not present or invalid
	clr R20
	xjmp L77
L76:
	.dbline 414
;  else
;  	//i = 2;		   // video is in sync with Dolby E frame rate
; 	i = 1;		   // video is in sync with Dolby E frame rate
	ldi R20,1
L77:
	.dbline 416
; 
;  return i;
	mov R16,R20
	.dbline -2
L75:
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
	.dbline 420
; }  
; /*****************************************************************/
; unsigned char DOLBY_error(unsigned char data)
; {
	.dbline 423
;  unsigned char i;
;  
;  if ((data & 0x80) == 0)
	sbrc R16,7
	rjmp L79
	.dbline 424
;  	i = 0; 	 	   // Module Error
	clr R20
	xjmp L80
L79:
	.dbline 426
;  else
;  	i = 1;		   // Normal Operation
	ldi R20,1
L80:
	.dbline 428
; 
;  return i;
	mov R16,R20
	.dbline -2
L78:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbsym r i 20 c
	.dbsym r data 16 c
	.dbend
	.dbfunc e UART_setup _UART_setup fV
;          error -> y+2
;     video_sync -> y+0
;  configuration -> R18
;         format -> R16
	.even
_UART_setup::
	.dbline -1
	.dbline 432
	.dbline 433
	clr R2
	sts _uart_tx_data,R2
	.dbline 434
	mov R24,R2
	andi R24,127
	sts _uart_tx_data,R24
	.dbline 436
	mov R2,R24
	or R2,R16
	sts _uart_tx_data,R2
	.dbline 437
	or R2,R18
	sts _uart_tx_data,R2
	.dbline 439
	lds R2,_lock_status
	lds R3,_uart_tx_data
	or R3,R2
	sts _uart_tx_data,R3
	.dbline 442
	lds R24,_uart_valid
	cpi R24,1
	brne L82
	.dbline 442
	.dbline 443
	clr R2
	sts _uart_valid,R2
	.dbline 444
	sts _buffer_free,R2
	.dbline 445
L82:
	.dbline -2
L81:
	.dbline 0 ; func end
	ret
	.dbsym l error 2 c
	.dbsym l video_sync 0 c
	.dbsym r configuration 18 c
	.dbsym r format 16 c
	.dbend
	.dbfunc e UART_translate _UART_translate fc
;      uartvalid -> R16
	.even
_UART_translate::
	.dbline -1
	.dbline 449
; }  
; /*****************************************************************/
; void UART_setup(unsigned char format, unsigned char configuration, unsigned char video_sync, unsigned char error)
; {
;  	uart_tx_data = 0x00; 	 	  		  //clear register
; 	uart_tx_data &= ~0x80;	 	  	  //always a zero in MSB
;  
;  	uart_tx_data |= format; 	  	  //translate the format data
;  	uart_tx_data |= configuration; 	  //translate the configuration data
;  	//uart_tx_data |= (video_sync | lock_status);		  //translate the video sync data or no lock status
;  	uart_tx_data |= lock_status;		  //translate the video sync data or no lock status
;  	//uart_tx_data |= error;			  //translate the error data
;  
;   if (uart_valid == 1){
;  	 uart_valid = 0;					//transmission is complete wait for new data
; 	 buffer_free = 0;				   //new data ready for transmission
; 	}
; }
; /*****************************************************************/
; unsigned char UART_translate(void)
; {
	.dbline 452
;  unsigned char uartvalid;
;  
;  uartvalid = 0;
	clr R16
	.dbline 453
;  if (uart_new == 1){
	lds R24,_uart_new
	cpi R24,1
	breq X5
	xjmp L85
X5:
	.dbline 453
	.dbline 454
;   if ((uart_rx_data & 0xC0) == 0xC0){		//then this is the first byte
	lds R24,_uart_rx_data
	andi R24,192
	cpi R24,192
	brne L87
	.dbline 454
	.dbline 455
;   	 	if (receive_byte1 == 0){
	lds R2,_receive_byte1
	tst R2
	brne L89
	.dbline 455
	.dbline 458
; 	 	  	//uartvalid = 0;	 			// do not allow for uart transmission until second byte has been received
; 			//for test purposes
; 			uartvalid = 1; 	   	 		// second byte has been recieved allow for uart transmission of response
	ldi R16,1
	.dbline 459
; 		   	input = uart_rx_data & 0x03;	//the 2 LSBs are the input data
	lds R24,_uart_rx_data
	andi R24,3
	sts _input,R24
	.dbline 460
; 			type = uart_rx_data & 0x30;		//bits 5 and 4 are the type of input data
	lds R24,_uart_rx_data
	andi R24,48
	sts _type,R24
	.dbline 461
; 	   		type = type >> 4;	  		//shift the data 4 places for easier processing
	swap R24
	andi R24,#0x0F
	sts _type,R24
	.dbline 462
; 	   		receive_byte1 = 1;			//flag to signify that byte 1 has been processed
	ldi R24,1
	sts _receive_byte1,R24
	.dbline 463
; 	   		}
	xjmp L88
L89:
	.dbline 464
; 	 	else{
	.dbline 465
; 	 		receive_byte1 = 0;			//sequence error has occurred restart reception
	clr R2
	sts _receive_byte1,R2
	.dbline 466
; 			uartvalid = 0;				// do not allow for uart transmission untill second byte has been received
	clr R16
	.dbline 467
; 			}
	.dbline 468
; 		} 
	xjmp L88
L87:
	.dbline 469
;   else if ((uart_rx_data & 0x80) == 0x00){	//then this is the second byte
	lds R2,_uart_rx_data
	sbrc R2,7
	rjmp L91
	.dbline 469
	.dbline 470
;   	    if (receive_byte1 == 1){
	lds R24,_receive_byte1
	cpi R24,1
	brne L93
	.dbline 470
	.dbline 471
; 	   	   uartvalid = 1; 	   	 		// second byte has been recieved allow for uart transmission of response
	ldi R16,1
	.dbline 472
; 		   volume = uart_rx_data && 0x7F;	// volume data is the 7 LSBs
	tst R2
	breq L95
	ldi R18,1
	ldi R19,0
	xjmp L96
L95:
	clr R18
	clr R19
L96:
	sts _volume,R18
	.dbline 473
; 		   receive_byte1 = 0;   		// restart reception process
	clr R2
	sts _receive_byte1,R2
	.dbline 474
; 		   }
	xjmp L94
L93:
	.dbline 475
; 	   	else{
	.dbline 476
; 	   	   receive_byte1 = 0;			//sequence error has occurred restart reception
	clr R2
	sts _receive_byte1,R2
	.dbline 477
; 		   uartvalid = 0;				// do not allow for uart transmission untill second byte has been received
	clr R16
	.dbline 478
; 		   }
L94:
	.dbline 479
; 		}
L91:
L88:
	.dbline 480
; 	}
L85:
	.dbline 481
;  uart_new = 0;
	clr R2
	sts _uart_new,R2
	.dbline 482
;  return uartvalid;
	.dbline -2
L84:
	.dbline 0 ; func end
	ret
	.dbsym r uartvalid 16 c
	.dbend
	.dbfunc e wait_ms _wait_ms fV
;              i -> R20,R21
;           time -> R16,R17
	.even
_wait_ms::
	xcall push_gset1
	.dbline -1
	.dbline 486
; }		     
; /*************************************************************/
; void wait_ms(int time)
; {
	xjmp L99
L98:
	.dbline 489
; 	int i;
; 	
; 	while(time){
	.dbline 490
; 	 		  for(i=0;i<100;i++)
	clr R20
	clr R21
L101:
	.dbline 491
	wdr
L102:
	.dbline 490
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 490
	cpi R20,100
	ldi R30,0
	cpc R21,R30
	brlt L101
	.dbline 493
	subi R16,1
	sbci R17,0
	.dbline 494
L99:
	.dbline 489
	cpi R16,0
	cpc R16,R17
	brne L98
X6:
	.dbline -2
L97:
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
	.dbline 499
; 			  	  WDR();		  // this loop equals one ms
; 	 		  
; 			  --time;
; 			  }
; 			  
; }	 
; /*************************************************************/
; void wait_us(int time)
; {
	xjmp L107
L106:
	.dbline 502
; 	int i;
; 	
; 	while(time){
	.dbline 503
; 	 		  for(i=0;i<=1;i++)
	clr R20
	clr R21
L109:
	.dbline 504
	wdr
L110:
	.dbline 503
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 503
	ldi R24,1
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brge L109
	.dbline 506
	subi R16,1
	sbci R17,0
	.dbline 507
L107:
	.dbline 502
	cpi R16,0
	cpc R16,R17
	brne L106
X7:
	.dbline -2
L105:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbsym r i 20 I
	.dbsym r time 16 I
	.dbend
	.dbfunc e main _main fV
	.even
_main::
	sbiw R28,3
	.dbline -1
	.dbline 512
; 			  	  WDR();		  // this loop equals one us
; 	 		  
; 			  --time;
; 			  }
; 			  
; }	 		
; /*****************************************************************/
; void main()
; {
	.dbline 513
;  	initialization();
	xcall _initialization
	xjmp L115
L114:
	.dbline 516
	.dbline 517
	wdr
	.dbline 518
	ldi R16,12
	xcall _CS8416_read
	sts _Astatus,R16
	.dbline 520
	xcall _RESET_CS8416
	.dbline 522
	wdr
	.dbline 523
	xcall _DOLBY_CAT552
	sts _Dflags,R16
	.dbline 524
	xcall _DOLBY_format
	sts _Dformat,R16
	.dbline 525
	lds R16,_Dflags
	xcall _DOLBY_configuration
	sts _Dconfig,R16
	.dbline 526
	lds R16,_Dflags
	xcall _DOLBY_video_sync
	sts _Dvideo,R16
	.dbline 527
	lds R16,_Dflags
	xcall _DOLBY_error
	sts _Dstatus,R16
	.dbline 529
	wdr
	.dbline 530
	xcall _UART0_receive
	sts _uart_rx_data,R16
	.dbline 531
	xcall _UART_translate
	sts _uart_valid,R16
	.dbline 532
	lds R2,_Dstatus
	std y+2,R2
	lds R2,_Dvideo
	std y+0,R2
	lds R18,_Dconfig
	lds R16,_Dformat
	xcall _UART_setup
	.dbline 533
	lds R16,_uart_tx_data
	xcall _UART0_transmit
	.dbline 535
L115:
	.dbline 515
	xjmp L114
X8:
	.dbline -2
L113:
	adiw R28,3
	.dbline 0 ; func end
	ret
	.dbend
	.area bss(ram, con, rel)
	.dbfile J:\ams4e\Software\Ams4e-2\ams4e-2.c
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
