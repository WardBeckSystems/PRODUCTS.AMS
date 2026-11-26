	.module ams4e-2.c
	.area data(ram, con, rel)
_lock_counter::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Pod33\ams4e-2.c
	.dbsym e lock_counter _lock_counter i
_buffer_free::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Pod33\ams4e-2.c
	.dbsym e buffer_free _buffer_free c
_receive_byte1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Pod33\ams4e-2.c
	.dbsym e receive_byte1 _receive_byte1 c
_uart_new::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Pod33\ams4e-2.c
	.dbsym e uart_new _uart_new c
_uart_valid::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\ams4e\Software\Pod33\ams4e-2.c
	.dbsym e uart_valid _uart_valid c
	.area text(rom, con, rel)
	.dbfile H:\ams4e\Software\Pod33\ams4e-2.c
	.dbfunc e initialization _initialization fV
	.even
_initialization::
	.dbline -1
	.dbline 63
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
; /* variable declarations */
; 
; unsigned char Aformat, Astatus, lock_status, AdataPin, AdataReg, AdataReg0, AdataReg1, AdataReg2, AdataReg3, ChStA;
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
	.dbline 66
;  //stop errant interrupts until set up
; 
;  CLI(); 	   			  //disable all interrupts
	cli
	.dbline 67
;  XDIV  = 0x00; 			  //xtal divider
	clr R2
	out 0x3c,R2
	.dbline 68
;  XMCRA = 0x00; 			  //external memory
	sts 109,R2
	.dbline 69
;  port_init();
	xcall _port_init
	.dbline 70
;  watchdog_init();
	xcall _watchdog_init
	.dbline 71
;  uart0_init();
	xcall _uart0_init
	.dbline 73
;  
;  MCUCR = 0x00;
	clr R2
	out 0x35,R2
	.dbline 74
;  MCUCSR = 0x00;	 		  //JTAG enabled
	out 0x34,R2
	.dbline 75
;  EICRA = 0x00; 	 		  //extended ext ints
	sts 106,R2
	.dbline 76
;  EICRB = 0x00; 			  //extended ext ints
	out 0x3a,R2
	.dbline 77
;  EIMSK = 0x00;
	out 0x39,R2
	.dbline 78
;  TIMSK = 0x00; 			  //timer interrupt sources
	out 0x37,R2
	.dbline 79
;  ETIMSK = 0x00; 		  //extended timer interrupt sources
	sts 125,R2
	.dbline 80
;  SEI();   				  //re-enable interrupts
	sei
	.dbline 85
; 
;  //all peripherals are now initialised
; 
;  //initialize the audio reciever
;  init_CS8416();
	xcall _init_CS8416
	.dbline 87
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
	.dbline 92
;  
; }
; /*********************************************************************/
; void port_init(void)
; {
	.dbline 93
;  PORTA = 0xFF;
	ldi R24,255
	out 0x1b,R24
	.dbline 94
;  DDRA  = 0x00;
	clr R2
	out 0x1a,R2
	.dbline 95
;  PORTB = 0xF4;
	ldi R24,244
	out 0x18,R24
	.dbline 96
;  DDRB  = 0xFB;
	ldi R24,251
	out 0x17,R24
	.dbline 97
;  PORTC = 0xBF; //m103 output only
	ldi R24,191
	out 0x15,R24
	.dbline 98
;  DDRC  = 0xFF;
	ldi R24,255
	out 0x14,R24
	.dbline 99
;  PORTD = 0x01;
	ldi R24,1
	out 0x12,R24
	.dbline 100
;  DDRD  = 0xFE;
	ldi R24,254
	out 0x11,R24
	.dbline 101
;  PORTE = 0xEF;
	ldi R24,239
	out 0x3,R24
	.dbline 102
;  DDRE  = 0xFF;
	ldi R24,255
	out 0x2,R24
	.dbline 103
;  PORTF = 0xFF;
	sts 98,R24
	.dbline 104
;  DDRF  = 0xFF;
	sts 97,R24
	.dbline 105
;  PORTG = 0x1F;
	ldi R24,31
	sts 101,R24
	.dbline 106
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
	.dbline 114
;  
;  //_StackCheck();
; }
; /******************************************************************/
; //Watchdog initialisation
; // prescale: 16K cycles
; void watchdog_init(void)
; {
	.dbline 115
;  WDR(); //this prevents a timout on enabling
	wdr
	.dbline 116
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
	.dbline 126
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
	.dbline 127
;  UCSR0B = 0x00; 	 //disable while setting baud rate
	clr R2
	out 0xa,R2
	.dbline 128
;  UCSR0A = 0x00;
	out 0xb,R2
	.dbline 129
;  UCSR0C = 0x06;
	ldi R24,6
	sts 149,R24
	.dbline 130
;  UBRR0L = 0x1F; 	 //set baud rate lo
	ldi R24,31
	out 0x9,R24
	.dbline 131
;  UBRR0H = 0x00; 	 //set baud rate hi
	sts 144,R2
	.dbline 132
;  UCSR0B = 0x18;
	ldi R24,24
	out 0xa,R24
	.dbline 134
; 
;  PORTF |= 0x08; 	 //set U10 to be TX
	lds R24,98
	ori R24,8
	sts 98,R24
	.dbline 135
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
	.dbline 141
;  
; }
; 
; /*****************************************************************/
; void UART0_transmit(unsigned char data)
; {
	.dbline 144
; 	 //if (data != 0){
; 	 /* wait for empty transmit buffer */
; 	 	if (buffer_free == 0){	// then data has been refreshed
	lds R2,_buffer_free
	tst R2
	brne L6
	.dbline 144
	.dbline 145
; 				if ((UCSR0A & 0x20) != 0){	  // UDRE0 is bit 5
	sbis 0xb,5
	rjmp L8
	.dbline 145
	.dbline 147
; 	 			   /* Put data into buffer and send it*/
; 		   		   UDR0 = data;
	out 0xc,R16
	.dbline 148
; 				   buffer_free = 1; //new data has been transmitted
	ldi R24,1
	sts _buffer_free,R24
	.dbline 149
; 				   }
L8:
	.dbline 150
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
	.dbline 154
; 			}
; }
; /****************************************************************/
; unsigned char UART0_receive(void)
; {
	.dbline 160
;  unsigned char i;
;  unsigned char dummy;
;  
; 	/* wait for data to be recieved */
; 	//while (! (UCSR0A & (1<<RXC0)))
; 	if ((UCSR0A & 0x80) != 0){	//RXC0 is bit 7
	sbis 0xb,7
	rjmp L11
	.dbline 160
	.dbline 162
; 		/* get and return received data from buffer */
; 		if ((UCSR0A & 0x1C) == 0){
	in R24,0xb
	andi R24,28
	brne L13
	.dbline 162
	.dbline 163
; 		   i = UDR0;
	in R16,0xc
	.dbline 164
; 		   uart_new = 1;
	ldi R24,1
	sts _uart_new,R24
	.dbline 165
; 		}
	xjmp L14
L13:
	.dbline 167
; 		else
; 		   dummy = UDR0;
	in R18,0xc
L14:
	.dbline 168
; 	}
L11:
	.dbline 170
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
	.dbline 174
; }
; /***************************************************************/
; void UART0_flush(void)
; {
	xjmp L17
L16:
	.dbline 180
	in R16,0xc
L17:
	.dbline 180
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
	.dbline 186
; 	 	 
; }
; /*****************************************************************/
; // call this routine to initialise the audio receiver
; void init_CS8416(void)
; {
	.dbline 187
;  PORTE |= 0x10;		  // take CS8416 out of reset
	sbi 0x3,4
	.dbline 189
;  
;  CS8416_write(0x00,0x00); // send to address 0
	clr R18
	clr R16
	xcall _CS8416_write
	.dbline 190
;  CS8416_write(0x01,0x14); // send to address 1
	ldi R18,20
	ldi R16,1
	xcall _CS8416_write
	.dbline 191
;  CS8416_write(0x04,0x80); // send to address 4
	ldi R18,128
	ldi R16,4
	xcall _CS8416_write
	.dbline 193
;  //CS8416_write(0x05,0x83); // send to address 5
;  CS8416_write(0x05,0x93); // send to address 5
	ldi R18,147
	ldi R16,5
	xcall _CS8416_write
	.dbline 195
;  //CS8416_write(0x05,0x84); // send to address 5 - used in first prototype
;  CS8416_write(0x06,0x10); // send to address 6
	ldi R18,16
	ldi R16,6
	xcall _CS8416_write
	.dbline 197
;  //CS8416_write(0x06,0x08); // send to address 6
;  CS8416_write(0x03,0x90); // send to address 3
	ldi R18,144
	ldi R16,3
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
	.dbline 203
;  
; }
; /*****************************************************************/
; // call this routine to write to the audio reciever
; void CS8416_write(unsigned char address, unsigned char data)
; {
	.dbline 206
;  unsigned char header;
;  
;  PORTB &= ~0x01;	 	  // CS low 
	cbi 0x18,0
	.dbline 207
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R24,32
	mov R10,R24
	.dbline 208
;  write_data(header);	
	mov R16,R24
	xcall _write_data
	.dbline 209
;  write_data(address);
	mov R16,R22
	xcall _write_data
	.dbline 210
;  write_data(data);
	mov R16,R20
	xcall _write_data
	.dbline 211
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
	.dbline 216
; }
; /*****************************************************************/
; // call this routine to write data  
; void write_data(unsigned char data_out)
; {
	.dbline 220
;  //unsigned char bit_counter=8;
;  unsigned char i;
;  
;  PORTB &= ~0x02;		  // have clock low
	cbi 0x18,1
	.dbline 221
;  for (i=0;i<BIT_COUNTER;i++)
	clr R20
	xjmp L25
L22:
	.dbline 222
;  {
	.dbline 223
;   if ((data_out & 0x80) == 0) 
	sbrc R16,7
	rjmp L26
	.dbline 224
;   	 PORTB &= ~0x08;	  	   // send 0 for data
	cbi 0x18,3
	xjmp L27
L26:
	.dbline 226
;   else
;   	 PORTB |= 0x08;	   		   // send 1 for data
	sbi 0x18,3
L27:
	.dbline 228
	lsl R16
	.dbline 230
	sbi 0x18,1
	.dbline 231
	cbi 0x18,1
	.dbline 232
L23:
	.dbline 221
	inc R20
L25:
	.dbline 221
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
	.dbline 237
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
	.dbline 241
;  unsigned char header;
;  unsigned char data;
;  
;  PORTB &= ~0x01;	 	  // CS low 
	cbi 0x18,0
	.dbline 242
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R20,32
	.dbline 243
;  write_data(header);	
	mov R16,R20
	xcall _write_data
	.dbline 244
;  write_data(address);
	mov R16,R22
	xcall _write_data
	.dbline 245
;  PORTB |= 0x01;		 	// CS high
	sbi 0x18,0
	.dbline 247
;  
;  PORTB &= ~0x01;	 	  // CS low 
	cbi 0x18,0
	.dbline 248
;  header = 0x21;		 	// this 0010 000(1) for read
	ldi R20,33
	.dbline 249
;  write_data(header);
	mov R16,R20
	xcall _write_data
	.dbline 250
;  data = read_data();
	xcall _read_data
	mov R20,R16
	.dbline 251
;  PORTB |= 0x01;		 	// CS high
	sbi 0x18,0
	.dbline 253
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
	.dbline 258
; }
; /*****************************************************************/
; // call this routine to write data  
; unsigned char read_data(void)
; {
	.dbline 262
;  //unsigned char bit_counter=8;
;  unsigned char i,data_in;
; 
;  PORTB &= ~0x02;		  // have clock low
	cbi 0x18,1
	.dbline 263
;  data_in = 0;			  // reset the data register
	clr R18
	.dbline 265
;  
;  for (i=0;i<BIT_COUNTER;i++)
	clr R16
	xjmp L33
L30:
	.dbline 266
;  {
	.dbline 269
;  
;   //PORTB |= 0x02;  // clock high
;   data_in = data_in << 1;	 // left shift 1 place
	lsl R18
	.dbline 271
; 
;   if ((PINB & 0x04) == 0) 
	sbic 0x16,2
	rjmp L34
	.dbline 272
;   	 data_in &= ~0x01;	  // read 0 for data
	andi R18,254
	xjmp L35
L34:
	.dbline 274
;   else
;   	 data_in |= 0x01;	  // read 1 for data
	ori R18,1
L35:
	.dbline 276
	sbi 0x18,1
	.dbline 277
	cbi 0x18,1
	.dbline 278
L31:
	.dbline 265
	inc R16
L33:
	.dbline 265
	cpi R16,8
	brlo L30
	.dbline 279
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
	.dbline 283
; }
; /*****************************************************************/
; void RESET_CS8416(void)
; {
	.dbline 284
;  if (((Astatus & 0x10) != 0) && lock_status != 1){ //system is not locked and was previously not locked
	lds R2,_Astatus
	sbrs R2,4
	rjmp L37
	lds R24,_lock_status
	cpi R24,1
	breq L37
	.dbline 284
	.dbline 285
;     lock_status = 0;	  	  // system is not locked
	clr R2
	sts _lock_status,R2
	.dbline 286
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
	.dbline 287
; 	   ++lock_counter;			  // increment counter
	movw R24,R2
	adiw R24,1
	sts _lock_counter+1,R25
	sts _lock_counter,R24
	.dbline 288
; 	}
	xjmp L38
L37:
	.dbline 289
;  else if (((Astatus & 0x10) != 0) && lock_status == 1){ //system is not locked and was previously locked
	lds R2,_Astatus
	sbrs R2,4
	rjmp L41
	lds R24,_lock_status
	cpi R24,1
	brne L41
	.dbline 289
	.dbline 290
;     lock_status = 0;	  // system is not locked
	clr R2
	sts _lock_status,R2
	.dbline 291
; 	}
	xjmp L42
L41:
	.dbline 292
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
	.dbline 292
	.dbline 293
;     CS8416_write(0x04,0x00); // stop operation of CS8416 RUN=0 
	clr R18
	ldi R16,4
	xcall _CS8416_write
	.dbline 294
;  	wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 295
; 	CS8416_write(0x04,0x80); // normal operation of CS8416 RUN=1
	ldi R18,128
	ldi R16,4
	xcall _CS8416_write
	.dbline 297
;  	
; 	PORTC &= ~0x40;		 // reset the DOLBY card (RST)
	cbi 0x15,6
	.dbline 298
;  	wait_us(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_us
	.dbline 299
; 	lock_status = 1;	  //system is locked
	ldi R24,1
	sts _lock_status,R24
	.dbline 300
; 	lock_counter = 0;	  //restart counter
	clr R2
	clr R3
	sts _lock_counter+1,R3
	sts _lock_counter,R2
	.dbline 301
; 	PORTC |= 0x40;		 // take the DOLBY card out of reset (RST)
	sbi 0x15,6
	.dbline 302
;  	}
	xjmp L44
L43:
	.dbline 303
;   else { //system is locked and was already locked
	.dbline 304
;   	PORTE |= 0x10;		  // take CS8416 out of reset
	sbi 0x3,4
	.dbline 305
; 	lock_status = 1;	  // system is locked
	ldi R24,1
	sts _lock_status,R24
	.dbline 306
; 	lock_counter = 0;	  //restart counter
	clr R2
	clr R3
	sts _lock_counter+1,R3
	sts _lock_counter,R2
	.dbline 307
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
	.dbline 311
; }
; /*****************************************************************/
; void init_DOLBY_CAT552(void)
; {
	.dbline 312
;  PORTC |= 0x30;				 // Aux channel should always output Lt/Rt (MAP0/1)
	in R24,0x15
	ori R24,48
	out 0x15,R24
	.dbline 313
;  PORTC |= 0x08;				 // PCM metadata is enabled (PME)
	sbi 0x15,3
	.dbline 314
;  PORTC |= 0x07;				 // Aux Channel program select in Dolby E=1 (PRG0/1/2)
	in R24,0x15
	ori R24,7
	out 0x15,R24
	.dbline 316
;  
;  PORTG |= 0x10;				 // Pulldown Mode in Dolby E is disabled (PDN)
	lds R24,101
	ori R24,16
	sts 101,R24
	.dbline 318
;  //PORTG &= ~0x10;				 // Pulldown Mode in Dolby E is disabled (PDN)
;  PORTG |= 0x08;				 // Serial Control Port is disabled (CPE)
	lds R24,101
	ori R24,8
	sts 101,R24
	.dbline 321
;  
;  //PORTG &= ~0x02;				 // Audio Output Configuration(AOC1/0)
;  PORTG |= 0x03;
	lds R24,101
	ori R24,3
	sts 101,R24
	.dbline 323
;  
;  PORTD &= ~0x70;			 // Dolby listening mode (DD=Full, Dolby E=Dialnorm disable)(DLM0/1/2)
	in R24,0x12
	andi R24,143
	out 0x12,R24
	.dbline 326
;  //PORTD |= 0x10;				 // Dolby listening mode (DD=Full, Dolby E=Dialnorm disable)(DLM0/1/2)
;  
;  PORTB |= 0x80;				 // AES channel select is channel 1 (ACS)
	sbi 0x18,7
	.dbline 327
;  PORTB |= 0x20;				 // Pro logic disabled (PLE)
	sbi 0x18,5
	.dbline 328
;  PORTB |= 0x40;				 // Pro logic select is Pro Logic 1 (PLS)
	sbi 0x18,6
	.dbline 329
;  PORTB |= 0x10;				 // No Program Play mode in Dolby E (PGP)
	sbi 0x18,4
	.dbline 331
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
	.dbline 336
;   
; }
; /*****************************************************************/
; unsigned char DOLBY_CAT552(void)
; {
	.dbline 339
;  unsigned char i;
;  
;  i = PINA;	   //read the data from the DOLBY card
	in R16,0x19
	.dbline 340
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
	.dbline 344
; }
; /*****************************************************************/
; unsigned char DOLBY_format(unsigned char data)
; {
	.dbline 348
;  unsigned char i;
;  unsigned char format;
;  
;  i = (data & 0x38);					//the 3 LSBs are the data that is needed
	mov R20,R16
	andi R20,56
	.dbline 350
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
	.dbline 350
L51:
	.dbline 352
;  case 0x00:
;  	  format = 0x00;					//is the Dolby Digital 32-bit
	clr R20
	.dbline 353
; 	  break;
	xjmp L49
L52:
	.dbline 355
;  case 0x08:
;  	  format = 0x10;					//is the Dolby Digital 16-bit Ch1
	ldi R20,16
	.dbline 356
; 	  break;
	xjmp L49
L53:
	.dbline 358
;  case 0x10:
;  	  format = 0x20;					//is the Dolby Digital 16-bit Ch2
	ldi R20,32
	.dbline 359
; 	  break;
	xjmp L49
L54:
	.dbline 361
;  case 0x18:
;  	  format = 0x30;					//is the Dolby Digital 16-bit Ch1&2
	ldi R20,48
	.dbline 362
; 	  break;
	xjmp L49
L55:
	.dbline 364
;  case 0x20:
;  	  format = 0x40;					//is the Dolby E 24-bit
	ldi R20,64
	.dbline 365
; 	  break;
	xjmp L49
L56:
	.dbline 367
;  case 0x28:
;  	  format = 0x50;					//is the Dolby E 20-bit
	ldi R20,80
	.dbline 368
; 	  break;
	xjmp L49
L57:
	.dbline 370
;  case 0x30:
;  	  format = 0x60;					//is the Dolby E 16 bit
	ldi R20,96
	.dbline 371
; 	  break;
	xjmp L49
L48:
	.dbline 373
;  default:
;  	  format = 0x70;					//is the PCM
	ldi R20,112
	.dbline 374
; 	  }
L49:
	.dbline 375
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
	.dbline 379
; }
; /*****************************************************************/
; unsigned char DOLBY_configuration(unsigned char data)
; {
	.dbline 383
;  unsigned char i;
;  unsigned char configuration;
;  
;  i = (data & 0x07);
	mov R20,R16
	andi R20,7
	.dbline 385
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
	.dbline 385
;  
;  switch(i){
L68:
	.dbline 387
;  case 0:
;  	  configuration = 0x00;	 			   	//is 5.1  or 3/2L configuration
	clr R20
	.dbline 388
; 	  break;
	xjmp L66
L69:
	.dbline 390
;  case 1:
;  	  configuration = 0x02;					//is 5.1+2 or 3/2 configuration
	ldi R20,2
	.dbline 391
; 	  break;
	xjmp L66
L70:
	.dbline 393
;  case 2:
;  	  configuration = 0x04;					//is 5.1+1+1 or 3/1 configuration
	ldi R20,4
	.dbline 394
; 	  break;
	xjmp L66
L71:
	.dbline 396
;  case 3:
;  	  configuration = 0x06;					//is 2+2+2+2 or 2/0 configuration
	ldi R20,6
	.dbline 397
; 	  break;
	xjmp L66
L72:
	.dbline 399
;  case 4:
;  	  configuration = 0x08;	 			   	//is 2+2+2 or 2/0 configuration
	ldi R20,8
	.dbline 400
; 	  break;
	xjmp L66
L73:
	.dbline 402
;  case 5:
;  	  configuration = 0x0A;					//is 1+1+1+1+1+1+1+1 or 1+1 configuration
	ldi R20,10
	.dbline 403
; 	  break;
	xjmp L66
L74:
	.dbline 405
;  case 6:
;  	  configuration = 0x0C;					//is 1+1+1+1+1+1 or 1/0 configuration
	ldi R20,12
	.dbline 406
; 	  break;
	xjmp L66
L65:
	.dbline 408
;  default:
;  	  configuration = 0x0E;					//is OTHER configuration
	ldi R20,14
	.dbline 409
; 	  }
L66:
	.dbline 410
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
	.dbline 414
; }
; /*****************************************************************/
; unsigned char DOLBY_video_sync(unsigned char data)
; {
	.dbline 417
;  unsigned char i;
;  
;  if ((data & 0x40) == 0)
	sbrc R16,6
	rjmp L76
	.dbline 418
;  	i = 0; 	 	   // video not present or invalid
	clr R20
	xjmp L77
L76:
	.dbline 421
;  else
;  	//i = 2;		   // video is in sync with Dolby E frame rate
; 	i = 1;		   // video is in sync with Dolby E frame rate
	ldi R20,1
L77:
	.dbline 423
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
	.dbline 427
; }  
; /*****************************************************************/
; unsigned char DOLBY_error(unsigned char data)
; {
	.dbline 430
;  unsigned char i;
;  
;  if ((data & 0x80) == 0)
	sbrc R16,7
	rjmp L79
	.dbline 431
;  	i = 0; 	 	   // Module Error
	clr R20
	xjmp L80
L79:
	.dbline 433
;  else
;  	i = 1;		   // Normal Operation
	ldi R20,1
L80:
	.dbline 435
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
	.dbline 439
	.dbline 440
	clr R2
	sts _uart_tx_data,R2
	.dbline 441
	mov R24,R2
	andi R24,127
	sts _uart_tx_data,R24
	.dbline 443
	mov R2,R24
	or R2,R16
	sts _uart_tx_data,R2
	.dbline 444
	or R2,R18
	sts _uart_tx_data,R2
	.dbline 446
	lds R2,_lock_status
	lds R3,_uart_tx_data
	or R3,R2
	sts _uart_tx_data,R3
	.dbline 449
	lds R24,_uart_valid
	cpi R24,1
	brne L82
	.dbline 449
	.dbline 450
	clr R2
	sts _uart_valid,R2
	.dbline 451
	sts _buffer_free,R2
	.dbline 452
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
	.dbline 456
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
	.dbline 459
;  unsigned char uartvalid;
;  
;  uartvalid = 0;
	clr R16
	.dbline 460
;  if (uart_new == 1){
	lds R24,_uart_new
	cpi R24,1
	breq X5
	xjmp L85
X5:
	.dbline 460
	.dbline 461
;   if ((uart_rx_data & 0xC0) == 0xC0){		//then this is the first byte
	lds R24,_uart_rx_data
	andi R24,192
	cpi R24,192
	brne L87
	.dbline 461
	.dbline 462
;   	 	if (receive_byte1 == 0){
	lds R2,_receive_byte1
	tst R2
	brne L89
	.dbline 462
	.dbline 465
; 	 	  	//uartvalid = 0;	 			// do not allow for uart transmission until second byte has been received
; 			//for test purposes
; 			uartvalid = 1; 	   	 		// second byte has been recieved allow for uart transmission of response
	ldi R16,1
	.dbline 466
; 		   	input = uart_rx_data & 0x03;	//the 2 LSBs are the input data
	lds R24,_uart_rx_data
	andi R24,3
	sts _input,R24
	.dbline 467
; 			type = uart_rx_data & 0x30;		//bits 5 and 4 are the type of input data
	lds R24,_uart_rx_data
	andi R24,48
	sts _type,R24
	.dbline 468
; 	   		type = type >> 4;	  		//shift the data 4 places for easier processing
	swap R24
	andi R24,#0x0F
	sts _type,R24
	.dbline 469
; 	   		receive_byte1 = 1;			//flag to signify that byte 1 has been processed
	ldi R24,1
	sts _receive_byte1,R24
	.dbline 470
; 	   		}
	xjmp L88
L89:
	.dbline 471
; 	 	else{
	.dbline 472
; 	 		receive_byte1 = 0;			//sequence error has occurred restart reception
	clr R2
	sts _receive_byte1,R2
	.dbline 473
; 			uartvalid = 0;				// do not allow for uart transmission untill second byte has been received
	clr R16
	.dbline 474
; 			}
	.dbline 475
; 		} 
	xjmp L88
L87:
	.dbline 476
;   else if ((uart_rx_data & 0x80) == 0x00){	//then this is the second byte
	lds R2,_uart_rx_data
	sbrc R2,7
	rjmp L91
	.dbline 476
	.dbline 477
;   	    if (receive_byte1 == 1){
	lds R24,_receive_byte1
	cpi R24,1
	brne L93
	.dbline 477
	.dbline 478
; 	   	   uartvalid = 1; 	   	 		// second byte has been recieved allow for uart transmission of response
	ldi R16,1
	.dbline 479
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
	.dbline 480
; 		   receive_byte1 = 0;   		// restart reception process
	clr R2
	sts _receive_byte1,R2
	.dbline 481
; 		   }
	xjmp L94
L93:
	.dbline 482
; 	   	else{
	.dbline 483
; 	   	   receive_byte1 = 0;			//sequence error has occurred restart reception
	clr R2
	sts _receive_byte1,R2
	.dbline 484
; 		   uartvalid = 0;				// do not allow for uart transmission untill second byte has been received
	clr R16
	.dbline 485
; 		   }
L94:
	.dbline 486
; 		}
L91:
L88:
	.dbline 487
; 	}
L85:
	.dbline 488
;  uart_new = 0;
	clr R2
	sts _uart_new,R2
	.dbline 489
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
	.dbline 493
; }		     
; /*************************************************************/
; void wait_ms(int time)
; {
	xjmp L99
L98:
	.dbline 496
; 	int i;
; 	
; 	while(time){
	.dbline 497
; 	 		  for(i=0;i<100;i++)
	clr R20
	clr R21
L101:
	.dbline 498
	wdr
L102:
	.dbline 497
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 497
	cpi R20,100
	ldi R30,0
	cpc R21,R30
	brlt L101
	.dbline 500
	subi R16,1
	sbci R17,0
	.dbline 501
L99:
	.dbline 496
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
	.dbline 506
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
	.dbline 509
; 	int i;
; 	
; 	while(time){
	.dbline 510
; 	 		  for(i=0;i<=1;i++)
	clr R20
	clr R21
L109:
	.dbline 511
	wdr
L110:
	.dbline 510
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 510
	ldi R24,1
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brge L109
	.dbline 513
	subi R16,1
	sbci R17,0
	.dbline 514
L107:
	.dbline 509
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
	.dbline 519
; 			  	  WDR();		  // this loop equals one us
; 	 		  
; 			  --time;
; 			  }
; 			  
; }	 		
; /*****************************************************************/
; void main()
; {
	.dbline 520
;  	initialization();
	xcall _initialization
	xjmp L115
L114:
	.dbline 523
	.dbline 524
	wdr
	.dbline 525
	ldi R16,12
	xcall _CS8416_read
	sts _Astatus,R16
	.dbline 527
	ldi R16,11
	xcall _CS8416_read
	sts _AdataReg,R16
	.dbline 528
	ldi R16,35
	xcall _CS8416_read
	sts _AdataReg0,R16
	.dbline 529
	ldi R16,36
	xcall _CS8416_read
	sts _AdataReg1,R16
	.dbline 530
	ldi R16,37
	xcall _CS8416_read
	sts _AdataReg2,R16
	.dbline 531
	ldi R16,38
	xcall _CS8416_read
	sts _AdataReg3,R16
	.dbline 532
	ldi R16,25
	xcall _CS8416_read
	mov R24,R16
	andi R24,2
	sts _ChStA,R24
	.dbline 534
	in R24,0x10
	andi R24,1
	sts _AdataPin,R24
	.dbline 536
	xcall _RESET_CS8416
	.dbline 538
	wdr
	.dbline 539
	xcall _DOLBY_CAT552
	sts _Dflags,R16
	.dbline 540
	xcall _DOLBY_format
	sts _Dformat,R16
	.dbline 541
	lds R16,_Dflags
	xcall _DOLBY_configuration
	sts _Dconfig,R16
	.dbline 542
	lds R16,_Dflags
	xcall _DOLBY_video_sync
	sts _Dvideo,R16
	.dbline 543
	lds R16,_Dflags
	xcall _DOLBY_error
	sts _Dstatus,R16
	.dbline 545
	wdr
	.dbline 546
	xcall _UART0_receive
	sts _uart_rx_data,R16
	.dbline 547
	xcall _UART_translate
	sts _uart_valid,R16
	.dbline 548
	lds R2,_Dstatus
	std y+2,R2
	lds R2,_Dvideo
	std y+0,R2
	lds R18,_Dconfig
	lds R16,_Dformat
	xcall _UART_setup
	.dbline 549
	lds R16,_uart_tx_data
	xcall _UART0_transmit
	.dbline 551
L115:
	.dbline 522
	xjmp L114
X8:
	.dbline -2
L113:
	adiw R28,3
	.dbline 0 ; func end
	ret
	.dbend
	.area bss(ram, con, rel)
	.dbfile H:\ams4e\Software\Pod33\ams4e-2.c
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
_ChStA::
	.blkb 1
	.dbsym e ChStA _ChStA c
_AdataReg3::
	.blkb 1
	.dbsym e AdataReg3 _AdataReg3 c
_AdataReg2::
	.blkb 1
	.dbsym e AdataReg2 _AdataReg2 c
_AdataReg1::
	.blkb 1
	.dbsym e AdataReg1 _AdataReg1 c
_AdataReg0::
	.blkb 1
	.dbsym e AdataReg0 _AdataReg0 c
_AdataReg::
	.blkb 1
	.dbsym e AdataReg _AdataReg c
_AdataPin::
	.blkb 1
	.dbsym e AdataPin _AdataPin c
_lock_status::
	.blkb 1
	.dbsym e lock_status _lock_status c
_Astatus::
	.blkb 1
	.dbsym e Astatus _Astatus c
_Aformat::
	.blkb 1
	.dbsym e Aformat _Aformat c
