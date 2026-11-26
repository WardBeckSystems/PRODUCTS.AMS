// May 6, 2004 Prototype 1 software
// September 2, 2004 Prototype 2 software

// Application is the AMS4E-2 board which recieves the audio
// Dolby E board
// Target : M128L
// Crystal: 4.9152Mhz

#include <iom128v.h>
#include <macros.h>

/* Constants */

#define BIT_COUNTER  8
#define LOCK_COUNTER 200

/* How many different windows minus 1*/
#define NO_OF_WINDOWS		 11
#define RECEIVE_BUFFER		 136

/* Constants */

#define BIT_COUNTER  	8
#define LOCK_COUNTER 	200
#define YES				   1
#define NO 				   0
#define LEFT						0
#define RIGHT						1
#define ADD							1
#define DELETE						0

#define Transmit_Counter	  500

/* Altera Constants */

#define ALIGNED_DATA			   0xA0
#define ALIGNMENT_MASK			   0xF0
#define RESET_MASK				   0xF0

#define STROBE_READ_LOW     PORTC &= ~0x40	 	  
#define STROBE_READ_HIGH    PORTC |= 0x40		 
#define STROBE_WRITE_LOW    PORTC &= ~0x80	 	  
#define STROBE_WRITE_HIGH   PORTC |= 0x80		 
#define ALTERA_CLOCK_LOW    PORTC &= ~0x20	 	  
#define ALTERA_CLOCK_HIGH   PORTC |= 0x20		 
#define DATA_READ			PINA & 0x80
#define ALTERA_WRITE_LOW	PORTA &= ~0x40
#define ALTERA_WRITE_HIGH   PORTA |= 0x40

/* the mask for the the metadata */

#define BITSTREAM_FORMAT_MASK 	   		 0x70
#define DOLBY_FRAME_RATE_MASK			 0x07
#define PROGRAM_CONFIGURATION_MASK		 0x3F 
#define DOLBY_DATA_RATE_MASK			 0x1F
#define PROGRAM_DD_CONFIGURATION_MASK	 0xE0
#define PROGRAM_LFE_MASK			 	 0x80
#define DIALOGUE_NORMALIZATION_MASK		 0x1F
#define MIX_LEVEL_MASK					 0x3E
#define BITSTREAM_MODE_MASK				 0x70
#define ROOM_TYPE_MASK					 0xC0
#define DC_FILTER_MASK					 0x10
#define LOWPASS_FILTER_MASK				 0x08
#define LFE_LOWPASS_FILTER_MASK			 0x04
#define SURROUND_3db_ATTENUATION_MASK	 0x02
#define SURROUND_90_PHASE_MASK			 0x01
#define ORIGINAL_BITSTREAM_MASK			 0x40
#define COPYRIGHT_MASK					 0x20

/* parameters for optrex characters */

#define chA	  	  		 			0x41
#define chB	  	  		 			0x42
#define chC	  	  		 			0x43
#define chD	  	  		 			0x44
#define chE  	  		 			0x45
#define chF	  	  		 			0x46
#define chG	  	  		 			0x47
#define chH	  	  		 			0x48
#define chI	  	  		 			0x49
#define chJ	  	  		 			0x4A
#define chK	  	  		 			0x4B
#define chL	  	  		 			0x4C
#define chM	  	  		 			0x4D
#define chN	  	  		 			0x4E
#define chO	  	  		 			0x4F
#define chP  	  		 			0x50
#define chQ	  	  		 			0x51
#define chR	  	  		 			0x52
#define chS	  	  		 			0x53
#define chT	  	  		 			0x54
#define chU	  	  		 			0x55
#define chV	  	  		 			0x56
#define chW	  	  		 			0x57
#define chX	  	  		 			0x58
#define chY	  	  		 			0x59
#define chZ	  	  		 			0x5A

#define cha	  	  		 			0x61
#define chb	  	  		 			0x62
#define chc	  	  		 			0x63
#define chd	  	  		 			0x64
#define che	  	  		 			0x65
#define chf	  	  		 			0x66
#define chg	  	  		 			0x67
#define chh	  	  		 			0x68
#define chi	  	  		 			0x69
#define chj	  	  		 			0x6A
#define chk	  	  		 			0x6B
#define chl	  	  		 			0x6C
#define chm	  	  		 			0x6D
#define chn	  	  		 			0x6E
#define cho	  	  		 			0x6F
#define chp	  	  		 			0x70
#define chq	  	  		 			0x71
#define chr	  	  		 			0x72
#define chs	  	  		 			0x73
#define cht	  	  		 			0x74
#define chu	  	  		 			0x75
#define chv	  	  		 			0x76
#define chw	  	  		 			0x77
#define chx	  	  		 			0x78
#define chy	  	  		 			0x79
#define chz	  	  		 			0x7A

#define NO0							0x30
#define NO1							0x31
#define NO2							0x32
#define NO3							0x33
#define NO4							0x34
#define NO5							0x35
#define NO6							0x36
#define NO7							0x37
#define NO8							0x38
#define NO9							0x39

#define SPACE						0x20
#define COLON						0x58
#define PLUS						0x2B
#define DOT							0x2E
#define F_SLASH						0x2F
#define DASH						0x2D
#define NULL						0x00
#define OPEN_BRACKET				0x28
#define CLOSED_BRACKET				0x29
#define POUND						0x26
#define EQUAL						0x3D
#define DOLLAR						0x24
#define ACK							0x06

#define UDC1						0x10
#define UDC2						0x18
#define UDC3						0x1C
#define UDC4						0x1E
#define UDC5						0x1F

#define VOLUME_BAR					0x7F
#define VOLUME_BAR1					0x81
#define VOLUME_BAR2					0x82
#define VOLUME_BAR3					0x83
#define VOLUME_BAR4					0x84
#define VOLUME_BAR5					0x85

#define ANALOG						0
#define AES75						1
#define AES110						2
#define SDI12						3
#define SDI34						4

#define	NO_LOCK						0
#define PCM							1
#define DOLBYDIGITAL				2
#define DOLBYE						3

#define CONFIGURATION				0
#define PROGRAM1					1
#define PROGRAM2					2
#define PROGRAM3					3
#define PROGRAM4					4
#define PROGRAM5					5
#define PROGRAM6					6
#define PROGRAM7					7
#define PROGRAM8					8

/* variable declarations */

unsigned char Aformat, Astatus, lock_status;
unsigned int lock_counter=0;
unsigned char Dconfig, Dflags, Dformat, Dstatus, Dvideo;
unsigned char uart_tx_data, uart_rx_data, buffer_free = 0, receive_byte1 = 0, uart_new = 0, uart_valid = 0;
unsigned char input, type, volume;

unsigned char information_refresh = NO, data_available0 = NO, transmit_counter0;
unsigned char uart_received0 = 0, uart_received_dollar = NO, uart_rx_buffer0[10];
unsigned char mode1 = 0, mode2 = 0, ProgramNumber = 0, dialnorm = 21;
unsigned char uart_rx_index = 0;
unsigned char uart_tx_data0, uart_rx_data0;

/* Function declarations */

void port_init(void);
void initialization(void);
void watchdog_init(void);
void init_CS8416(void);
void init_DOLBY_CAT552(void);
void wait_ms(int time);
void wait_us(int time);

/* CS8416 function declarations */

void CS8416_write(unsigned char address, unsigned char data);  //this routine writes data to the audio receiver
unsigned char CS8416_read(unsigned char address); // this routine reads data from the audio receiver
void write_data(unsigned char data_out);		  // this routine is within CS8416_write-does actual bit manipulation
unsigned char read_data(void);					  // this routine is within CS8416_read-does actual bit manipulation
void RESET_CS8416(void);		  				  // this routine resets the CS8416 when it reacquires lock

/* Dolby Cat No. 552 declarations */

unsigned char DOLBY_CAT552_read(void);			  // this routine reads the status from the DOLBY card
unsigned char DOLBY_configuration(unsigned char data); // this routine translates the Dolby configuration
unsigned char DOLBY_format(unsigned char data);	 // this routine translates the Dolby format
unsigned char Dolby_video_sync(unsigned char data); // this routine translates the Dolby video sync
unsigned char Dolby_error(unsigned char data);		// this routine translates the Dolby error

/* Uart function decalarations */

void uart0_init(void);
void UART0_setup(void);
void UART0_transmit_counter(void);
void UART0_transmit(unsigned char data);
void UART0_translate(unsigned char data);
unsigned char UART0_receive(void);
void UART0_flush(void);

void uart1_init(void);
void UART1_transmit(unsigned char data);
unsigned char UART1_receive(void);

/**************************************************************/
//call this routine to initialise all peripherals
void initialization(void)
{
 //stop errant interrupts until set up

 CLI(); 	   			  //disable all interrupts
 XDIV  = 0x00; 			  //xtal divider
 XMCRA = 0x00; 			  //external memory
 port_init();
 watchdog_init();
 uart0_init();
 
 MCUCR = 0x00;
 MCUCSR = 0x00;	 		  //JTAG enabled
 EICRA = 0x00; 	 		  //extended ext ints
 EICRB = 0x00; 			  //extended ext ints
 EIMSK = 0x00;
 TIMSK = 0x00; 			  //timer interrupt sources
 ETIMSK = 0x00; 		  //extended timer interrupt sources
 SEI();   				  //re-enable interrupts

 //all peripherals are now initialised

 //initialize the audio reciever
 init_CS8416();
 //initialize the DOLBY card
 init_DOLBY_CAT552();
 
}
/*********************************************************************/
void port_init(void)
{
 PORTA = 0xFF;
 DDRA  = 0x00;
 PORTB = 0xF4;
 DDRB  = 0xFB;
 PORTC = 0xBF; //m103 output only
 DDRC  = 0xFF;
 PORTD = 0x00;
 DDRD  = 0xFF;
 PORTE = 0xEF;
 DDRE  = 0xFF;
 PORTF = 0xFF;
 DDRF  = 0xFF;
 PORTG = 0x1F;
 DDRG  = 0xFF;
 
 //_StackCheck();
}
/******************************************************************/
//Watchdog initialisation
// prescale: 16K cycles
void watchdog_init(void)
{
 WDR(); //this prevents a timout on enabling
 WDTCR = 0x08; //WATCHDOG ENABLED - dont forget to issue WDRs
}
/***************************************************************/
//UART0 initialisation
// desired baud rate: 9600
// actual: baud rate:9600 (0.0%)
// char size: 8 bit
// parity: Disabled

void uart0_init(void)
{
 UCSR0B = 0x00; 	 //disable while setting baud rate
 UCSR0A = 0x00;
 UCSR0C = 0x06;
 UBRR0L = 0x1F; 	 //set baud rate lo
 UBRR0H = 0x00; 	 //set baud rate hi
 UCSR0B = 0x18;

 PORTF |= 0x08; 	 //set U10 to be TX
 PORTF &= ~0x04; 	 //set U8 to be RX
 
}

/*************************************************************/
/* 			This section is for the UART					 */
/*************************************************************/
void UART0_setup(void)
{
/* if (information_refresh == YES){
 	information_refresh = NO;
	data_available0 = YES; 	 	 	// transmit data with UART when buffer is empty
	switch (display){
 		 case CONFIGURATION:
 		   command1 = chA;			// poll for lock or format status
		   command2 = chB;			// poll for configuration
		   uart_byte0 = 4;			// only sending and recieving 2 commands (4 bytes)
		   break;
 		 case PROGRAM1:
 		   command1 = chA;			// poll for lock or format status
		   command2 = chC;			// poll for dialnorm
		   command3 = NO1;			// poll for program 1
		   uart_byte0 = 5;			// only sending and receiving 3 commands (5 bytes)
		   break; 		
 		 case PROGRAM2:
 		   command1 = chA;			// poll for lock or format status
		   command2 = chC;			// poll for dialnorm
		   command3 = NO2;			// poll for program 2
		   uart_byte0 = 5;			// only sending and receiving 3 commands (5 bytes)
		   break; 
 		 case PROGRAM3:
 		   command1 = chA;			// poll for lock or format status
		   command2 = chC;			// poll for dialnorm
		   command3 = NO3;			// poll for program 3
		   uart_byte0 = 5;			// only sending and receiving 3 commands (5 bytes)
		   break; 		
 		 case PROGRAM4:
 		   command1 = chA;			// poll for lock or format status
		   command2 = chC;			// poll for dialnorm
		   command3 = NO4;			// poll for program 4
		   uart_byte0 = 5;			// only sending and receiving 3 commands (5 bytes)
		   break;
 		 case PROGRAM5:
 		   command1 = chA;			// poll for lock or format status
		   command2 = chC;			// poll for dialnorm
		   command3 = NO5;			// poll for program 5
		   uart_byte0 = 5;			// only sending and receiving 3 commands (5 bytes)
		   break; 		
 		 case PROGRAM6:
 		   command1 = chA;			// poll for lock or format status
		   command2 = chC;			// poll for dialnorm
		   command3 = NO6;			// poll for program 6
		   uart_byte0 = 5;			// only sending and receiving 3 commands (5 bytes)
		   break; 
 		 case PROGRAM7:
 		   command1 = chA;			// poll for lock or format status
		   command2 = chC;			// poll for dialnorm
		   command3 = NO7;			// poll for program 7
		   uart_byte0 = 5;			// only sending and receiving 3 commands (5 bytes)
		   break; 		
 		 case PROGRAM8:
 		   command1 = chA;			// poll for lock or format status
		   command2 = chC;			// poll for dialnorm
		   command3 = NO8;			// poll for program 8
		   uart_byte0 = 5;			// only sending and receiving 3 commands (5 bytes)
		   break;
 		 default: 	   // should never get here
 		   command1 = chA;			// poll for lock or format status
		   command2 = chB;			// poll for configuration
		   uart_byte0 = 4;			// only sending and receiving 2 commands (4 bytes)
		   }
	}*/
}
/***************************************************************/
void UART0_transmit_counter(void)
{
 if (data_available0 == YES){
 	if (transmit_counter0 != Transmit_Counter)
	   transmit_counter0++;
	else{
	   transmit_counter0 = 0;	   //start the transmit counter
	   //uart_received0 = 0;		   //reset uart received flag
	   UART0_transmit(uart_tx_data0);
	   data_available0 = NO;
/*	   switch(uart_byte0){
	   	  case 4:
		  	   if (uart_tx_data0 == 0)
			   	  UART0_transmit(DOLLAR);
			   else if (uart_tx_data0 == 1)
			   	  UART0_transmit(command1);
			   else if (uart_tx_data0 == 2)
			   	  UART0_transmit(command2);
			   else if (uart_tx_data0 == 3){
			   	  UART0_transmit(POUND);
				  com_counter0 = 0;
				  }
			   else if (uart_tx_data0 == 4){
			   	  data_available0 = NO;
				  uart_tx_data0 = 0;
				  }
			   break;
		   case 5:
		  	   if (uart_tx_data0 == 1)
			   	  UART0_transmit(DOLLAR);
			   else if (uart_tx_data0 == 2)
			   	  UART0_transmit(command1);
			   else if (uart_tx_data0 == 3)
			   	  UART0_transmit(command2);
			   else if (uart_tx_data0 == 4)
			   	  UART0_transmit(command3);
			   else if (uart_tx_data0 == 5)
			   	  UART0_transmit(POUND);
	   	   	   else if (uart_tx_data0 == 6)
			   	  data_available0 = NO;
			   break;
		   default:			// should never get here
		   	   if (uart_tx_data0 == 1)
			   	  UART0_transmit(DOLLAR);
			   else if (uart_tx_data0 == 2)
			   	  UART0_transmit(command1);
			   else if (uart_tx_data0 == 3)
			   	  UART0_transmit(command2);
			   else if (uart_tx_data0 == 4)
			   	  UART0_transmit(POUND);
			   else if (uart_tx_data0 == 5)
			   	  data_available0 = NO;
			   }*/
	   }
	}
}
/****************************************************************/
unsigned char UART0_receive(void)
{
 unsigned char i;
 unsigned char dummy;
 
	/* wait for data to be recieved */
	if ((UCSR0A & 0x80) != 0){	//RXC0 is bit 7
		/* get and return received data from buffer */
		if ((UCSR0A & 0x1C) == 0){ //Checking for Parity, Framing and Buffer Errors
		   i = UDR0;
		   uart_received0++;
		   }
		else
			dummy = UDR0;
	}
 return i;
}
/****************************************************************/
void UART0_transmit(unsigned char data)
{
 if ((UCSR0A & 0x20) != 0){	  // UDRE0 is bit 5, buffer is empty?
	UDR0 = data;
	//uart_tx_data0++;
	}
}
/*************************************************************/
void UART0_translate(unsigned char data)
{
  if (uart_received0 != 0){
 	if (data == POUND){
		 	uart_received0 = 0;	 			  // start of frame
			uart_rx_buffer0[0] = data;
			uart_tx_data0 = ACK;
			uart_rx_buffer0[1] = 0;	   		  // clear the command register
			uart_rx_buffer0[2] = 0;	   		  // clear the data register
			uart_rx_buffer0[3] = 0;	   		  // clear the command register
			uart_rx_buffer0[4] = 0;	   		  // clear the data register
			uart_rx_index = 1;
			data_available0 = YES;
			}
	else{
		uart_rx_buffer0[uart_rx_index] = data;
		uart_received0 = 0;
		}
    
  
  if ((uart_rx_buffer0[0] == POUND) && (uart_rx_buffer0[1] == chA) && (uart_rx_index == 1)){
		  	 uart_tx_data0 = Dformat;
			 uart_received0 = 0;
			 data_available0 = YES;
			 uart_rx_index++;
			 }
  else if ((uart_rx_buffer0[0] == POUND) && (uart_rx_buffer0[2] == chB) && (uart_rx_index == 2)){
		  	 uart_tx_data0 = Dconfig;
			 uart_received0 = 0;
			 data_available0 = YES;
			 uart_rx_index++;
			 }
  else if ((uart_rx_buffer0[0] == POUND) && (uart_rx_buffer0[2] == chC) && (uart_rx_index == 2)){
		  	 uart_tx_data0 = ACK;
			 uart_received0 = 0;
			 data_available0 = YES;
			 uart_rx_index++;
			 }
  else if ((uart_rx_buffer0[0] == POUND) && (uart_rx_buffer0[2] == chC) && (uart_rx_index == 3)){
		  	 ProgramNumber = uart_rx_buffer0[3];
			 uart_tx_data0 = dialnorm;
			 uart_received0 = 0;
			 data_available0 = YES;
			 uart_rx_index++;
			 }		
  else if ((uart_rx_buffer0[0] == POUND) && (uart_rx_buffer0[2] == chB) && (uart_rx_buffer0[3] == DOLLAR) && (uart_rx_index == 3)){
		  	 uart_tx_data0 = DOLLAR;
			 uart_received0 = 0;
			 data_available0 = YES;
			 uart_rx_index++;
			 }
  else if ((uart_rx_buffer0[0] == POUND) && (uart_rx_buffer0[2] == chC) && (uart_rx_buffer0[4] == DOLLAR) && (uart_rx_index == 4)){
		  	 uart_tx_data0 = DOLLAR;
			 uart_received0 = 0;
			 data_available0 = YES;
			 uart_rx_index++;
			 }
	}
}
/*****************************************************************/
// call this routine to initialise the audio receiver
void init_CS8416(void)
{
 PORTE |= 0x10;		  // take CS8416 out of reset
 
 CS8416_write(0x00,0x00); // send to address 0
 CS8416_write(0x01,0x14); // send to address 1
 CS8416_write(0x04,0x80); // send to address 4
 CS8416_write(0x05,0x83); // send to address 5
 //CS8416_write(0x05,0x84); // send to address 5 - used in first prototype
 CS8416_write(0x06,0x10); // send to address 6
}
/*****************************************************************/
// call this routine to write to the audio reciever
void CS8416_write(unsigned char address, unsigned char data)
{
 unsigned char header;
 
 PORTB &= ~0x01;	 	  // CS low 
 header = 0x20;	 	  	// this 0010 000(0) for write
 write_data(header);	
 write_data(address);
 write_data(data);
 PORTB |= 0x01;		 	// CS high
}
/*****************************************************************/
// call this routine to write data  
void write_data(unsigned char data_out)
{
 //unsigned char bit_counter=8;
 unsigned char i;
 
 PORTB &= ~0x02;		  // have clock low
 for (i=0;i<BIT_COUNTER;i++)
 {
  if ((data_out & 0x80) == 0) 
  	 PORTB &= ~0x08;	  	   // send 0 for data
  else
  	 PORTB |= 0x08;	   		   // send 1 for data
  
  data_out = data_out << 1;	 // left shift 1 place

  PORTB |= 0x02;  	  	 	 // clock high
  PORTB &= ~0x02; 		 	// clock low
 }
}
/******************************************************************/
 // call this routine to read the audio reciever
unsigned char CS8416_read(unsigned char address)
{
 unsigned char header;
 unsigned char data;
 
 PORTB &= ~0x01;	 	  // CS low 
 header = 0x20;	 	  	// this 0010 000(0) for write
 write_data(header);	
 write_data(address);
 PORTB |= 0x01;		 	// CS high
 
 PORTB &= ~0x01;	 	  // CS low 
 header = 0x21;		 	// this 0010 000(1) for read
 write_data(header);
 data = read_data();
 PORTB |= 0x01;		 	// CS high
 
 return data;
}
/*****************************************************************/
// call this routine to write data  
unsigned char read_data(void)
{
 //unsigned char bit_counter=8;
 unsigned char i,data_in;

 PORTB &= ~0x02;		  // have clock low
 data_in = 0;			  // reset the data register
 
 for (i=0;i<BIT_COUNTER;i++)
 {
 
  //PORTB |= 0x02;  // clock high
  data_in = data_in << 1;	 // left shift 1 place

  if ((PINB & 0x04) == 0) 
  	 data_in &= ~0x01;	  // read 0 for data
  else
  	 data_in |= 0x01;	  // read 1 for data
  
  PORTB |= 0x02;  // clock high
  PORTB &= ~0x02; // clock low
 }
 return data_in;
}
/*****************************************************************/
void RESET_CS8416(void)
{
 if (((Astatus & 0x10) != 0) && lock_status != 1){ //system is not locked and was previously not locked
    lock_status = 0;	  	  // system is not locked
	if (lock_counter <= (3*LOCK_COUNTER))  //increment counter, the value that is important is that it is greater than LOCK_COUNTER
	   ++lock_counter;			  // increment counter
	}
 else if (((Astatus & 0x10) != 0) && lock_status == 1){ //system is not locked and was previously locked
    lock_status = 0;	  // system is not locked
	}
 else if (((Astatus & 0x10) == 0) && lock_status != 1 && lock_counter >= LOCK_COUNTER){ //system is locked and was previously not locked
    CS8416_write(0x04,0x00); // stop operation of CS8416 RUN=0 
 	wait_ms(500);
	CS8416_write(0x04,0x80); // normal operation of CS8416 RUN=1
 	
	PORTC &= ~0x40;		 // reset the DOLBY card (RST)
 	wait_us(500);
	lock_status = 1;	  //system is locked
	lock_counter = 0;	  //restart counter
	PORTC |= 0x40;		 // take the DOLBY card out of reset (RST)
 	}
  else { //system is locked and was already locked
  	PORTE |= 0x10;		  // take CS8416 out of reset
	lock_status = 1;	  // system is locked
	lock_counter = 0;	  //restart counter
	}	
}
/*****************************************************************/
void init_DOLBY_CAT552(void)
{
 PORTC |= 0x30;				 // Aux channel should always output Lt/Rt (MAP0/1)
 PORTC |= 0x08;				 // PCM metadata is enabled (PME)
 PORTC |= 0x07;				 // Aux Channel program select in Dolby E=1 (PRG0/1/2)
 
 PORTG |= 0x10;				 // Pulldown Mode in Dolby E is disabled (PDN)
 //PORTG &= ~0x10;				 // Pulldown Mode in Dolby E is disabled (PDN)
 PORTG |= 0x08;				 // Serial Control Port is disabled (CPE)
 
 //PORTG &= ~0x02;				 // Audio Output Configuration(AOC1/0)
 PORTG |= 0x03;
 
 PORTD &= ~0x70;			 // Dolby listening mode (DD=Full, Dolby E=Dialnorm disable)(DLM0/1/2)
 //PORTD |= 0x10;				 // Dolby listening mode (DD=Full, Dolby E=Dialnorm disable)(DLM0/1/2)
 
 PORTB |= 0x80;				 // AES channel select is channel 1 (ACS)
 PORTB |= 0x20;				 // Pro logic disabled (PLE)
 PORTB |= 0x40;				 // Pro logic select is Pro Logic 1 (PLS)
 PORTB |= 0x10;				 // No Program Play mode in Dolby E (PGP)
 
 PORTC |= 0x40;				 // take the DOLBY card out of reset (RST)
  
}
/*****************************************************************/
unsigned char DOLBY_CAT552(void)
{
 unsigned char i;
 
 i = PINA;	   //read the data from the DOLBY card
 return i;
}
/*****************************************************************/
unsigned char DOLBY_format(unsigned char data)
{
 unsigned char i;
 unsigned char format;
 
 i = (data & 0x38);
 
 if (lock_status == 0)
 	format = 0;
 else 
 switch(i){
 case 0x00:
 	  format = 2;					//is the Dolby Digital 32-bit
	  break;
 case 0x08:
 	  format = 2;					//is the Dolby Digital 16-bit Ch1
	  break;
 case 0x10:
 	  format = 2;					//is the Dolby Digital 16-bit Ch2
	  break;
 case 0x18:
 	  format = 2;					//is the Dolby Digital 16-bit Ch1&2
	  break;
 case 0x20:
 	  format = 3;					//is the Dolby E 24-bit
	  break;
 case 0x28:
 	  format = 3;					//is the Dolby E 20-bit
	  break;
 case 0x30:
 	  format = 3;					//is the Dolby E 16 bit
	  break;
 default:
 	  format = 1;					//is the PCM
	  }
 return format;
}
/*****************************************************************/
unsigned char DOLBY_configuration(unsigned char data)
{
 unsigned char i;
 unsigned char configuration;
 
 i = (data & 0x07);
  
 switch(i){ // only dolby e
 
 case 0:
 	  configuration = 11;	 			   	//is 5.1  or 3/2L configuration
	  break;
 case 1:
 	  configuration = 0;					//is 5.1+2 or 3/2 configuration
	  break;
 case 2:
 	  configuration = 1;					//is 5.1+1+1 or 3/1 configuration
	  break;
 case 3:
 	  configuration = 6;					//is 2+2+2+2 or 2/0 configuration
	  break;
 case 4:
 	  configuration = 14;	 			   	//is 2+2+2 or 2/0 configuration
	  break;
 case 5:
 	  configuration = 10;					//is 1+1+1+1+1+1+1+1 or 1+1 configuration
	  break;
 case 6:
 	  configuration = 17;					//is 1+1+1+1+1+1 or 1/0 configuration
	  break;
 default:
 	  configuration = 22;					//is OTHER configuration
	  }
 return configuration;
}
/*****************************************************************/
unsigned char DOLBY_video_sync(unsigned char data)
{
 unsigned char i;
 
 if ((data & 0x40) == 0)
 	i = 0; 	 	   // video not present or invalid
 else
 	//i = 2;		   // video is in sync with Dolby E frame rate
	i = 1;		   // video is in sync with Dolby E frame rate

 return i;
}  
/*****************************************************************/
unsigned char DOLBY_error(unsigned char data)
{
 unsigned char i;
 
 if ((data & 0x80) == 0)
 	i = 0; 	 	   // Module Error
 else
 	i = 1;		   // Normal Operation

 return i;
}  
/*************************************************************/
void wait_ms(int time)
{
	int i;
	
	while(time){
	 		  for(i=0;i<100;i++)
			  	  WDR();		  // this loop equals one ms
	 		  
			  --time;
			  }
			  
}	 
/*************************************************************/
void wait_us(int time)
{
	int i;
	
	while(time){
	 		  for(i=0;i<=1;i++)
			  	  WDR();		  // this loop equals one us
	 		  
			  --time;
			  }
			  
}	 		
/*****************************************************************/
void main()
{
 	initialization();
 
 	while(1)
 			{
   	 		WDR();
   	 		Astatus = CS8416_read(0x0C);	   					   // read the lock bit
   	 		//Aformat = CS8416_read(0x0B);	   					   // read the format of incoming AES
			RESET_CS8416();								   		   // reset the CS8416 if reacquired lock
								  
			WDR();
			Dflags = DOLBY_CAT552();		   					   // read the Dolby card flags
			Dformat = DOLBY_format(Dflags);	   					   // read the Dolby format
			Dconfig = DOLBY_configuration(Dflags);	   			   // read the Dolby configuration
			Dvideo = DOLBY_video_sync(Dflags);		   			   // read the Dolby video sync flag
			Dstatus = DOLBY_error(Dflags);			   			   // read the Dolby error flag
			
			WDR();
			uart_rx_data0 = UART0_receive();						   // check if the main board has asked for any data
			UART0_translate(uart_rx_data0);			 			   // translate data from main board and return that data is valid and allow for tranmission to occur
			UART0_setup();		   								   // prepares data for Uart Transmission
			UART0_transmit_counter();							   //transmit the data to the main board only if it is asking for a response
			
 			}
}

