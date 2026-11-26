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

/* variable declarations */

unsigned char Aformat, Astatus, lock_status, AdataPin, AdataReg, AdataReg0, AdataReg1, AdataReg2, AdataReg3, ChStA;
unsigned int lock_counter=0;
unsigned char Dconfig, Dflags, Dformat, Dstatus, Dvideo;
unsigned char uart_tx_data, uart_rx_data, buffer_free = 0, receive_byte1 = 0, uart_new = 0, uart_valid = 0;
unsigned char input, type, volume;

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

void UART_setup(unsigned char format, unsigned char configuration, unsigned char video_sync, unsigned char error);
unsigned char UART_translate(void);
void uart0_init(void);
void UART0_transmit(unsigned char data);
unsigned char UART0_receive(void);
void UART0_flush(void);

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
 PORTD = 0x01;
 DDRD  = 0xFE;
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

/*****************************************************************/
void UART0_transmit(unsigned char data)
{
	 //if (data != 0){
	 /* wait for empty transmit buffer */
	 	if (buffer_free == 0){	// then data has been refreshed
				if ((UCSR0A & 0x20) != 0){	  // UDRE0 is bit 5
	 			   /* Put data into buffer and send it*/
		   		   UDR0 = data;
				   buffer_free = 1; //new data has been transmitted
				   }
			}
}
/****************************************************************/
unsigned char UART0_receive(void)
{
 unsigned char i;
 unsigned char dummy;
 
	/* wait for data to be recieved */
	//while (! (UCSR0A & (1<<RXC0)))
	if ((UCSR0A & 0x80) != 0){	//RXC0 is bit 7
		/* get and return received data from buffer */
		if ((UCSR0A & 0x1C) == 0){
		   i = UDR0;
		   uart_new = 1;
		}
		else
		   dummy = UDR0;
	}
		
 return i;
}
/***************************************************************/
void UART0_flush(void)
{
	 unsigned char dummy;
	 
	 /* if data is available in the receiver buffer empty it */
	 
	 //while (UCSR0A & (1<<RXC0)) dummy = UDR0;
	 while ((UCSR0A & 0x80) == 0) dummy = UDR0;		//RXC0 is bit 7
	 	 
}
/*****************************************************************/
// call this routine to initialise the audio receiver
void init_CS8416(void)
{
 PORTE |= 0x10;		  // take CS8416 out of reset
 
 CS8416_write(0x00,0x00); // send to address 0
 CS8416_write(0x01,0x14); // send to address 1
 CS8416_write(0x04,0x80); // send to address 4
 //CS8416_write(0x05,0x83); // send to address 5
 CS8416_write(0x05,0x93); // send to address 5
 //CS8416_write(0x05,0x84); // send to address 5 - used in first prototype
 CS8416_write(0x06,0x10); // send to address 6
 //CS8416_write(0x06,0x08); // send to address 6
 CS8416_write(0x03,0x90); // send to address 3
 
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
 
 i = (data & 0x38);					//the 3 LSBs are the data that is needed
 
 switch(i){
 case 0x00:
 	  format = 0x00;					//is the Dolby Digital 32-bit
	  break;
 case 0x08:
 	  format = 0x10;					//is the Dolby Digital 16-bit Ch1
	  break;
 case 0x10:
 	  format = 0x20;					//is the Dolby Digital 16-bit Ch2
	  break;
 case 0x18:
 	  format = 0x30;					//is the Dolby Digital 16-bit Ch1&2
	  break;
 case 0x20:
 	  format = 0x40;					//is the Dolby E 24-bit
	  break;
 case 0x28:
 	  format = 0x50;					//is the Dolby E 20-bit
	  break;
 case 0x30:
 	  format = 0x60;					//is the Dolby E 16 bit
	  break;
 default:
 	  format = 0x70;					//is the PCM
	  }
 return format;
}
/*****************************************************************/
unsigned char DOLBY_configuration(unsigned char data)
{
 unsigned char i;
 unsigned char configuration;
 
 i = (data & 0x07);
 
 switch(i){
 case 0:
 	  configuration = 0x00;	 			   	//is 5.1  or 3/2L configuration
	  break;
 case 1:
 	  configuration = 0x02;					//is 5.1+2 or 3/2 configuration
	  break;
 case 2:
 	  configuration = 0x04;					//is 5.1+1+1 or 3/1 configuration
	  break;
 case 3:
 	  configuration = 0x06;					//is 2+2+2+2 or 2/0 configuration
	  break;
 case 4:
 	  configuration = 0x08;	 			   	//is 2+2+2 or 2/0 configuration
	  break;
 case 5:
 	  configuration = 0x0A;					//is 1+1+1+1+1+1+1+1 or 1+1 configuration
	  break;
 case 6:
 	  configuration = 0x0C;					//is 1+1+1+1+1+1 or 1/0 configuration
	  break;
 default:
 	  configuration = 0x0E;					//is OTHER configuration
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
/*****************************************************************/
void UART_setup(unsigned char format, unsigned char configuration, unsigned char video_sync, unsigned char error)
{
 	uart_tx_data = 0x00; 	 	  		  //clear register
	uart_tx_data &= ~0x80;	 	  	  //always a zero in MSB
 
 	uart_tx_data |= format; 	  	  //translate the format data
 	uart_tx_data |= configuration; 	  //translate the configuration data
 	//uart_tx_data |= (video_sync | lock_status);		  //translate the video sync data or no lock status
 	uart_tx_data |= lock_status;		  //translate the video sync data or no lock status
 	//uart_tx_data |= error;			  //translate the error data
 
  if (uart_valid == 1){
 	 uart_valid = 0;					//transmission is complete wait for new data
	 buffer_free = 0;				   //new data ready for transmission
	}
}
/*****************************************************************/
unsigned char UART_translate(void)
{
 unsigned char uartvalid;
 
 uartvalid = 0;
 if (uart_new == 1){
  if ((uart_rx_data & 0xC0) == 0xC0){		//then this is the first byte
  	 	if (receive_byte1 == 0){
	 	  	//uartvalid = 0;	 			// do not allow for uart transmission until second byte has been received
			//for test purposes
			uartvalid = 1; 	   	 		// second byte has been recieved allow for uart transmission of response
		   	input = uart_rx_data & 0x03;	//the 2 LSBs are the input data
			type = uart_rx_data & 0x30;		//bits 5 and 4 are the type of input data
	   		type = type >> 4;	  		//shift the data 4 places for easier processing
	   		receive_byte1 = 1;			//flag to signify that byte 1 has been processed
	   		}
	 	else{
	 		receive_byte1 = 0;			//sequence error has occurred restart reception
			uartvalid = 0;				// do not allow for uart transmission untill second byte has been received
			}
		} 
  else if ((uart_rx_data & 0x80) == 0x00){	//then this is the second byte
  	    if (receive_byte1 == 1){
	   	   uartvalid = 1; 	   	 		// second byte has been recieved allow for uart transmission of response
		   volume = uart_rx_data && 0x7F;	// volume data is the 7 LSBs
		   receive_byte1 = 0;   		// restart reception process
		   }
	   	else{
	   	   receive_byte1 = 0;			//sequence error has occurred restart reception
		   uartvalid = 0;				// do not allow for uart transmission untill second byte has been received
		   }
		}
	}
 uart_new = 0;
 return uartvalid;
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
			AdataReg = CS8416_read(0x0B);
			AdataReg0 = CS8416_read(0x23);
			AdataReg1 = CS8416_read(0x24);
			AdataReg2 = CS8416_read(0x25);
			AdataReg3 = CS8416_read(0x26);
			ChStA = CS8416_read(0x19) & 0x02;
			
			AdataPin = PIND & 0x01;
			
			RESET_CS8416();								   		   // reset the CS8416 if reacquired lock
								  
			WDR();
			Dflags = DOLBY_CAT552();		   					   // read the Dolby card flags
			Dformat = DOLBY_format(Dflags);	   					   // read the Dolby format
			Dconfig = DOLBY_configuration(Dflags);	   			   // read the Dolby configuration
			Dvideo = DOLBY_video_sync(Dflags);		   			   // read the Dolby video sync flag
			Dstatus = DOLBY_error(Dflags);			   			   // read the Dolby error flag
			
			WDR();
			uart_rx_data = UART0_receive();						   // check if the main board has asked for any data
			uart_valid = UART_translate();			 			   // translate data from main board and return that data is valid and allow for tranmission to occur
			UART_setup(Dformat, Dconfig, Dvideo, Dstatus);		   // prepares data for Uart Transmission
			UART0_transmit(uart_tx_data);	   	 				   //transmit the data to the main board only if it is asking for a response
			
 			}
}

