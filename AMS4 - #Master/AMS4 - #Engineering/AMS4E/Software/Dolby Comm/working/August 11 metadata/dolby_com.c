//ICC-AVR application builder : 03/08/2004 10:41:39 AM
// Target : M128
// Crystal: 4.9152Mhz

// This interface is using the SMPTE RP-113, RP-138
// Also uses the Dolby OEM Implementation Guide

#include <iom128v.h>
#include <macros.h>

/*******************************************************************/
/*	These are declarations of Constants 			   			   */
/*******************************************************************/
/* number of characters per line in display 16 CHARACTERS PLUS NULL*/

#define N 	 				 17	   
#define RECEIVE_BUFFER		 255
#define DATA_BUFFER			 255

/* offsets used for displays */

#define Volume_Offset 		 12
#define Audio_Offset 		 2
#define Com_Offset			 7
#define Type_Offset		 	 8
#define Video_Offset	 	 10
#define Error_Offset	 	 12
#define NoLock_Offset	 	 14

/* parameters for encoders and backlight and uart */

#define backlight_on	   5
#define backlight_off	   5
#define SWITCH1_DEBOUNCE   255
#define SWITCH2_DEBOUNCE   255
#define ENCODER_MAX		   254
#define ENCODER_COUNTER	   20
//#define Communication_Counter 3000
#define Communication_Counter 8000
#define Transmit_Counter	  500
//#define Transmit_Counter1	  250
#define Transmit_Counter1	  25
#define Audio_Level_Offset 0
#define Audio_Level_Step   2.55
#define UP				   1
#define DOWN			   2
#define YES				   1
#define NO 				   0

/* parameters for communicationing with Dolby Card */

#define CAT_ADDRESS_H		 0x82
#define CAT_ADDRESS_L		 0x80
#define POLL_ADDRESS_H		 0x82
#define POLL_ADDRESS_L		 0x81

#define BREAK				 0xFB  
#define STX					 0x02
#define ESC					 0x03
#define ACK					 0x04
#define	NAK					 0x05
#define BSY					 0x06
#define RST					 0x07
#define SVC					 0x08
#define TEN					 0x09

#define MESSAGE_LENGTH		 0x02

#define DECODER_STATUS		 0x72

#define BITSTREAM_FORMAT	 0x00
#define BITSTREAM_STATUS	 0x01

/*******************************************************************/
/*	These are declarations of Variables		   	   				   */
/*******************************************************************/
unsigned int switch1, switch2;	  	  		// these hold the status of the encoder switches
unsigned char encoder1_data, encoder2_data;	// these hold the status of all encoder I/O
unsigned char shaft_encoder1, shaft_encoder2;  // these hold the status of the encoder shaft
signed char encoder_action1=0, encoder_action2=0; // these hold the appropriate action as a result of the shaft encoder
unsigned char BusyFlag;		   	  // holds the data pertaining to the LCD busy flag
unsigned char encoder_state1=0, encoder_state2=0;
unsigned char backlight=0, backlight_counter;
unsigned char buffer_free0=1, uart_received0=0, uart0_count=0;
unsigned char DATA_BYTE, uart_tx_data0, uart_valid0=1, uart_byte1=0, uart_data0;
signed char checksum;
unsigned int com_counter0=0, transmit_counter0=0;

unsigned char release1, switch1_counter;
unsigned char release2, switch2_counter;

unsigned char MODE = 0, offset=0, offset1=0, offset2=0, uart0_stx_received = 0, message_block=0;

unsigned char uart0_rx_buffer[RECEIVE_BUFFER];
unsigned int receive_in=0, data_count = 0;
//unsigned char DATAOUT[DATA_BUFFER], data_count=0;
unsigned int buffer_in=0, buffer_out=0;
//unsigned char COLLECT_DATA = NO;

char *line1 = "WARDBECK SYSTEMS";
char *line2 = "DOLBY COMM V1.00";
char *av_line2 = "                ";
char *av_line1 = "COMM RESPONSE = ";	 

/*******************************************************************/
/*	These are declarations of the Subroutines 		 			   */
/*	going to be used in the AMS4E				   				   */
/*******************************************************************/
 
void initialization(void);
void port_init(void);
void watchdog_init(void);
void wait_ms(int time);
void wait_us(int time);

// these are the subroutines pertaining to the UART

void uart0_init(void);
void uart1_init(void);
void UART0_transmit(unsigned char data);
unsigned char UART0_receive(void);
void UART0_flush(void);
unsigned char UART0_translate(void);
void UART0_com_check(void);
void UART0_setup(void);
void UART0_MODE0_setup(void);
void UART0_MODE1_setup(void);
void UART0_MODE2_setup(unsigned char keyword, unsigned char parameter);
void UART0_MODE3_setup(void);
void UART0_MODE4_setup(unsigned char keyword, unsigned char parameter);
void UART0_trasmit_counter(void);

void UART1_buffer(void);

// these are the subroutines pertaining to the ENCODERS

unsigned char READ_ENCODER1(void);
unsigned char READ_ENCODER2(void);
void PROCESS_SHAFT_ENCODER1(unsigned char shaft);
void PROCESS_SHAFT_ENCODER2(unsigned char shaft);
void TRANSLATE_ENCODER1(unsigned char encoder1);
void TRANSLATE_ENCODER2(unsigned char endcode2);
signed char TEST_ENCODER1(signed char encoder_status);
signed char TEST_ENCODER2(signed char encoder_status);
void TRANSLATE_SHAFT_ENCODER1(unsigned char encoder1);
void TRANSLATE_SHAFT_ENCODER2(unsigned char encoder2);

// these are the subroutines pertaining to the OPTREX LCD

void OPTREX_lcd_initialization(void);
void OPTREX_lcd_display(char *data1,char *data2);
void OPTREX_lcd_write_init(unsigned char data);
void OPTREX_lcd_write_address(unsigned char data);
void OPTREX_lcd_write_data(unsigned char data);
unsigned char OPTREX_lcd_read(void);
unsigned char OPTREX_busy_check(void);

// these are the subroutines pertaining to data translation

unsigned char audio_update(unsigned char audio_status);
unsigned char volume_update(unsigned char volume_level);
void duty_cycle(void);

/****************************************************************/
/*	This section for initialization and useful subroutines  	*/
/****************************************************************/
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
/******************************************************/
//call this routine to initialise all peripherals
void initialization(void)
{
 //stop errant interrupts until set up
 CLI(); //disable all interrupts
 XDIV  = 0x00; //xtal divider
 XMCRA = 0x00; //external memory
 port_init();
 uart0_init();
 uart1_init();

 MCUCR = 0x00;
 EICRA = 0x00; //extended ext ints
 EICRB = 0x00; //extended ext ints
 EIMSK = 0x00;
 TIMSK = 0x00; //timer interrupt sources
 ETIMSK = 0x00; //extended timer interrupt sources
 SEI(); //re-enable interrupts

 //all peripherals are now initialised
	 
	 OPTREX_lcd_initialization();
 
 // now the OPTREX is initialized
 
}
/****************************************************************/
void port_init(void)
{

 PORTA = 0xFF;
 DDRA  = 0x00;		//ALL OUTPUTS
 PORTB = 0xFF;
 DDRB  = 0xFF;		//ALL INPUTS
 PORTC = 0xFF; 		//m103 output only
 DDRC  = 0x00;
 PORTD = 0xFF;		
 DDRD  = 0x04;		//RX0 is bit 2
 PORTE = 0xFF;
 DDRE  = 0x01;		//RX1 is bit 0
 PORTF = 0xFF;
 DDRF  = 0xFF;
 PORTG = 0x1F;
 DDRG  = 0xFF;
 
}

/***************************************************************/
//UART0 initialisation
// desired baud rate: 38400
// actual: baud rate:38400 (0.0%)
// char size: 8 bit
// parity: Disabled
/*
void uart0_init(void)
{
 UCSR0B = 0x00; //disable while setting baud rate
 UCSR0A = 0x00;
 UCSR0C = 0x06;
 UBRR0L = 0x07; //set baud rate lo
 UBRR0H = 0x00; //set baud rate hi
 UCSR0B = 0x18;
 
 PORTF |= 0x08; //set U2 to be TX
 PORTF &= ~0x04; //set U3 to be RX

}
*/
//UART0 initialisation
// desired baud rate: 115200
// actual: baud rate:122880 (6.2%)
// char size: 8 bit
// parity: Disabled
void uart0_init(void)
{
 UCSR0B = 0x00; //disable while setting baud rate
 UCSR0A = 0x02;
 UCSR0C = 0x06;
 UBRR0L = 0x04; //set baud rate lo
 UBRR0H = 0x00; //set baud rate hi
 UCSR0B = 0x98;

 PORTF |= 0x08; //set U2 to be TX
 PORTF &= ~0x04; //set U3 to be RX

}

#pragma interrupt_handler uart0_rx_isr:19
void uart0_rx_isr(void)
{
 //uart has received a character in UDR
 uart0_rx_buffer[receive_in] = UDR0;	//move data into buffer
 data_count++;

 if (buffer_in == RECEIVE_BUFFER)
 	buffer_in = 0;				  //restart index
 else
 	buffer_in++;
	
}

/**********************************************************/
//UART1 initialisation
// desired baud rate:115200
// actual baud rate:102400 (12.5%)
// char size: 8 bit
// parity: Disabled
void uart1_init(void)
{
 UCSR1B = 0x00; //disable while setting baud rate
 UCSR1A = 0x00;
 UCSR1C = 0x06;
 UBRR1L = 0x02; //set baud rate lo
 UBRR1H = 0x00; //set baud rate hi
 UCSR1B = 0x90;

 PORTF |= 0x02; //set U4 to be TX
 PORTF &= ~0x01; //set U5 to be RX

}

/*#pragma interrupt_handler uart1_rx_isr:31
void uart1_rx_isr(void)
{
 
 //uart has received a character in UDR1
 uart_data1[receive_in] = UDR1;	 	//receive data 
 data_count++;			 	  		//increase receiver count
   	
 if (receive_in == RECEIVE_BUFFER)
    receive_in = 0;				  	 //reset index of buffer
 else
    receive_in++;  				  	 //increment index of buffer
	
}

/****************************************************************/
void OPTREX_lcd_initialization(void)
{
	 DDRA  = 0x00;		//ALL OUTPUTS
	 //DDRA  = 0xFF;		//ALL OUTPUTS
	 PORTB &= ~0x10;	// allow for the display backlight
	 
 	 // wait 15 ms
	 wait_ms(25);
	 // Function set command RS=0, R/W=0, data=001110xx
	 OPTREX_lcd_write_init(0x38);	 //DL=1, N=1, F=0
	 // wait 4.1 ms
	 wait_ms(25);
	 // Function set command RS=0, R/W=0, data=001110xx
	 OPTREX_lcd_write_init(0x38);	 //DL=1, N=1, F=0
	 // wait 100us
	 wait_ms(25);
	 // Function set command RS=0, R/W=0, data=001110xx
	 OPTREX_lcd_write_init(0x38); 	 //DL=1, N=1, F=0
	 OPTREX_lcd_write_address(0x38);	 //DL=1, N=1, F=0
	 OPTREX_lcd_write_address(0x08);	 //display off
	 OPTREX_lcd_write_address(0x01);	 //clear display
	 OPTREX_lcd_write_address(0x06);	 //increment address and shift cursor to right as writing to RAM
	 OPTREX_lcd_write_address(0x0C);	 //display on, no cursor, no blinking
}
/**** THIS IS THE END OF THE INITIALIZATION SUBROUTINES *********/

/****************************************************************/
/*	This is the section for the OPTREX display subroutines  */
/****************************************************************/
void OPTREX_lcd_display(char *data1,char *data2)
{
	// insert lcd_display here
	 
	 while (*data1) {
	 	 OPTREX_lcd_write_data(*data1);			  //write to DD RAM
		 ++data1;
		 }
		 
	 OPTREX_lcd_write_address(0xC0);				  //set cursor to 2nd line
	 	 
	 while (*data2){
	 	 OPTREX_lcd_write_data(*data2);			  //write to DD RAM
		 ++data2;
		 }
		 	 
	 OPTREX_lcd_write_address(0x80);				  //return to original position
}
/***************************************************************/
void OPTREX_lcd_write_init(unsigned char data)
{
 // cannot check BF in this command
 
 	 PORTB = 0x00;	   // RS=0, R/W=0
	 
	 PORTA = data;	   //PORTA = data for lcd
	 PORTB = 0x20;	   // E=1
	 
	 _NOP();
	 _NOP();
	 
	 PORTB = 0x00;	   // E=0
}
/***************************************************************/
void OPTREX_lcd_write_address(unsigned char data)
{
 	 BusyFlag = OPTREX_busy_check();
	 
	 while (BusyFlag == 1){
	 	   WDR();
		   BusyFlag = OPTREX_busy_check();
		   }
		   	 
	 PORTB = 0x00;	   // RS=0, R/W=0
	 
	 PORTA = data;	   //PORTA = data for lcd
	 
	 PORTB = 0x20;	   // E=1
	 _NOP();
	 _NOP();
	 PORTB = 0x00;	   // E=0
	    
}
/***************************************************************/
void OPTREX_lcd_write_data(unsigned char data)
{
 	 BusyFlag = OPTREX_busy_check();
	 
	 while (BusyFlag == 1){
	 	   WDR();
		   BusyFlag = OPTREX_busy_check();
		   }
	 
 	 if (BusyFlag == 0){
	 	PORTB = 0x80;	   // R/W=0,RS=1
		
		PORTA = data;	   //PORTA = data for lcd

		PORTB = 0xA0;	   // E=1
	    _NOP();
		_NOP();	 
	    PORTB = 0x80;	   // E=0
        
		}

}

/***************************************************************/
unsigned char OPTREX_lcd_read(void)
{
 unsigned char data;
 
 	 PORTB = 0x40;	   // RS=0, R/W=1
	 PORTB = 0x60;	   // E=1
	 
	 data = PINA;	   // PINA = data from lcd
	 
	 PORTB = 0x40;	   // E=0
	 
	 return data;
}
/***************************************************************/
unsigned char OPTREX_busy_check(void)
{
 unsigned char i, BF;
 
 	 DDRA = 0x00;		  // for pinA,7
	 
	 PORTB = 0x40;	   	   // RS=0, R/W=1
	 PORTB = 0x60;	   	   // E=1

	 _NOP();
	 _NOP();
	 i = PINA;		   	   // PINA = data from lcd including BF
	 
	 PORTB = 0x40;	   	   // E=0
	 
	 if ((i & 0x80) == 0)
	 	   BF = 0;
	 else
	 	   BF = 1;

	 DDRA = 0xFF;  	   	 //portA = outputs
	 
 return BF;
}
/*** THIS IS THE END OF THE OPTREX LCD DISPLAY SUBROUTINES ******/

/****************************************************************/
/*						This is for the UART0					*/
/****************************************************************/
void UART0_transmit(unsigned char data)
{
	 //if (data != 0){
	 /* wait for empty transmit buffer */
	 if (buffer_free0 == 0){	// then data has been refreshed
		if ((UCSR0A & 0x20) != 0){	  // UDRE0 is bit 5
	 	   /* Put data into buffer and send it*/
		   UDR0 = data;
		   buffer_free0 = 1;	//data has been transmitted
		   }
	}
}
/****************************************************************/
unsigned char UART0_receive(void)
{
 unsigned char i = 0;
 unsigned char dummy;
 
	/* wait for data to be recieved */
	//while (! (UCSR0A & (1<<RXC0)))
	if ((UCSR0A & 0x80) != 0){	//RXC0 is bit 7
		/* get and return received data from buffer */
		if ((UCSR0A & 0x1C) == 0){ //Checking for Parity, Framing and Buffer Errors
		   i = UDR0;
		   uart_received0 = 1;
		   }
		else
			dummy = UDR0;
	}
 return i;
}
/***************************************************************/
void UART0_buffer(void)
{
  if (data_count != 0){
    data_count--;							 //reduce data count
	uart_data0 = uart0_rx_buffer[receive_in];
	uart_received0 = 1;
	
	if (receive_in == DATA_BUFFER)
	   receive_in = 0;			  //reset index
	else
	   receive_in++;
	    
  }
}   
/***************************************************************/
void UART0_flush(void)
{
	 unsigned char dummy;
	 
	 /* if data is available in the receiver buffer empty it */
	 
	 while ((UCSR0A & 0x80) == 0) dummy = UDR0;		//RXC0 is bit 7
	 	 
}

/***************************************************************/
void UART0_com_check(void)
{
 if (uart_valid0 == 0){
 	if (com_counter0 != Communication_Counter)
	   com_counter0++;
	else{
	   com_counter0 = 0;	   //start the com counter
	   if (MODE == 1){		   // then send NAK
	   	  buffer_free0 = 1;	   // resend data
	   	  uart_byte1 = 2;
	   	  uart_valid0 = 1;
		  UART0_setup();		   //this routine sets up the data to be transmitted to DOLBY board
	   	  uart_valid0 = 0;
		  }	
	   else{
	   		buffer_free0 = 1;	   // resend data
	   		uart_byte1 = 0;
	   		uart_valid0 = 1;
	   		MODE = 0;
	   		UART0_setup();		   //this routine sets up the data to be transmitted to DOLBY board
	   		uart_valid0 = 0;
	   		}
	   }
	}
} 
/***************************************************************/
void UART0_transmit_counter(void)
{
 if (buffer_free0 == 0){
 	if (MODE == 1 && uart_byte1 == 1){
	   if (transmit_counter0 != 12*Transmit_Counter1)		//formerly Transmit Counter
	   	  ++transmit_counter0;
	   else{
	   	  transmit_counter0 = 0;	   //start the transmit counter
	      uart_received0 = 0;		   //reset uart received flag
	      UART0_transmit(uart_tx_data0);
	      com_counter0 = 0;		   //restart com counter
	   }
	}
	else{
	   if (transmit_counter0 != Transmit_Counter1)		//formerly Transmit Counter
	      ++transmit_counter0;
	   else{
	   	  transmit_counter0 = 0;	   //start the transmit counter
	   	  uart_received0 = 0;		   //reset uart received flag
	   	  UART0_transmit(uart_tx_data0);
	   	  com_counter0 = 0;		   //restart com counter
	      }
	}
  }
} 
/***************************************************************/
void UART0_setup(void)
{
 switch(MODE){
 	case 0:
 	  UART0_MODE0_setup();								   // is in ACTIVE MODE from IDLE
	  break;
    case 1:
 	  UART0_MODE1_setup(); 								   // is in SUPERVISORY MODE
	  break;
    case 2:
 	  UART0_MODE2_setup(DECODER_STATUS, BITSTREAM_FORMAT); // is in SUPERVISORY MODE
	  break;
    case 3:
 	  UART0_MODE3_setup();
	  break;
	default:
 	  UART0_MODE4_setup(DECODER_STATUS, BITSTREAM_FORMAT); // is in SUPERVISORY MODE
	}
}
/**************************************************************
USER MODES FOR COMMUNICATING WITH DOLBY CAT. 552 CARD

MODE 0 - to initially commuicate with CAT. 552 card
MODE 1 - to tell card that user wants data for specifed location
MODE 2 - to tell card which location data is to be retrieved for MODE 1
MODE 3 - not implemented
MODE 4 - to tell card which location data is to be stored
/**************************************************************/
// 					MODE 0 SETUP
/***************************************************************
This routine is to initially communicate with the Dolby Cat. 552.
First step is to send a BREAK (0xFB) command followed by the
two-byte POLL Address 0x8281.  If the Dolby Card has accepted the
data, the response should be SVC (request for service), thus
allowing for MODE = 2.  If the response is BSY -- not sure how to
respond.
***************************************************************/
void UART0_MODE0_setup(void)
{
 if (uart_byte1 == 0 && buffer_free0 == 1 && uart_valid0 == 1){
	 uart_tx_data0 = BREAK;			 	//checksum in the fifth byte
	 buffer_free0 = 0;					//new data ready for transmission
	 uart_byte1 = 1;					//first byte is now ready for transmission
	 }
 else if (uart_byte1 == 1 && buffer_free0 == 1){
	 uart_tx_data0 = POLL_ADDRESS_H;	//checksum in the fifth byte
	 buffer_free0 = 0;					//new data ready for transmission
	 uart_byte1 = 2;					//first byte is now ready for transmission
	 }
 else if (uart_byte1 == 2 && buffer_free0 == 1){
	 uart_tx_data0 = POLL_ADDRESS_L;	//checksum in the fifth byte
	 buffer_free0 = 0;					//new data ready for transmission
	 uart_byte1 = 3;					//first byte is now ready for transmission
	 }
}
/**************************************************************/
// 					MODE 1 SETUP
/***************************************************************
This routine is used once the communication has been established
and the user needs to tell the card to send data.  First send
the SELECT address and then TEN (transmit enable).  The response
should be a message block of data starting with STX.  After the
message block has been accepted the user should response with ACK,
otherwise respond with NAK.
***************************************************************/
/*void UART0_MODE1_setup(void)
{
 if (uart_byte1 == 0 && buffer_free0 == 1 && uart_valid0 == 1){
 	 uart_tx_data0 = CAT_ADDRESS_H;		  //message length in the second byte
	 buffer_free0 = 0;			 		  //new data ready for transmission
	 uart_byte1 = 1;			 		  //second byte is now ready for transmission
	 }
 else if (uart_byte1 == 1 && buffer_free0 == 1){
	 uart_tx_data0 = CAT_ADDRESS_L;		  //message length in the second byte
	 buffer_free0 = 0;					  //new data ready for transmission
	 uart_byte1 = 2;					  //first byte is now ready for transmission
	 }
 else if (uart_byte1 == 2 && buffer_free0 == 1){
 	 uart_tx_data0 = TEN; 	 	 		  //message length in the second byte
	 buffer_free0 = 0;			 		  //new data ready for transmission
	 uart_byte1 = 3;			 		  //second byte is now ready for transmission
	 }
 else if (uart_byte1 == 3 && buffer_free0 == 1 && uart_valid0 == 1){
 	 uart_tx_data0 = ACK; 	 	 		  //message length in the second byte
	 buffer_free0 = 0;			 		  //new data ready for transmission
	 uart_byte1 = 0;			 		  //second byte is now ready for transmission
	 MODE = 0;
	 }
}*/
void UART0_MODE1_setup(void)
{
 if (uart_byte1 == 0 && buffer_free0 == 1){
 	 uart_tx_data0 = TEN; 	 	 		  //message length in the second byte
	 buffer_free0 = 0;			 		  //new data ready for transmission
	 uart_byte1 = 1;			 		  //second byte is now ready for transmission
	 uart0_stx_received = NO;			  //looking for STX from Dolby card
	 offset = 0;
	 }
 else if (uart_byte1 == 1 && buffer_free0 == 1 && uart_valid0 == 1){
 	 uart_tx_data0 = ACK; 	 	 		  //message length in the second byte
	 buffer_free0 = 0;			 		  //new data ready for transmission
	 uart_byte1 = 0;			 		  //second byte is now ready for transmission
	 MODE = 0;
	 }
else if (uart_byte1 == 2 && buffer_free0 == 1 && uart_valid0 == 1){
 	 uart_tx_data0 = NAK; 	 	 		  //message length in the second byte
	 buffer_free0 = 0;			 		  //new data ready for transmission
	 uart_byte1 = 0;			 		  //second byte is now ready for transmission
	 MODE = 0;
	 }
}//*/
/**************************************************************/
// 					MODE 2 SETUP
/***************************************************************
This routine is used to communicate whether to retrieve data
from the card depending on the type of information transmitted
in this mode.
***************************************************************/
void UART0_MODE2_setup(unsigned char keyword, unsigned char parameter)
{
 if (uart_byte1 == 0 && buffer_free0 == 1 && uart_valid0 == 1){
 	 uart_tx_data0 = CAT_ADDRESS_H;	 //MSB of CAT 552, the first byte
	 buffer_free0 = 0;			 	 //new data ready for transmission
	 uart_byte1 = 1;			 	 //second byte is now ready for transmission
	 }
 else if (uart_byte1 == 1 && buffer_free0 == 1){
 	 uart_tx_data0 = CAT_ADDRESS_L;	 //LSB of CAT 552, the second byte
	 buffer_free0 = 0;			 	 //new data ready for transmission
	 uart_byte1 = 2;			 	 //third byte is now ready for transmission
	 }
 else if (uart_byte1 == 2 && buffer_free0 == 1){
	 uart_tx_data0 = STX;			 //start of message in the third byte
	 buffer_free0 = 0;				 //new data ready for transmission
	 uart_byte1 = 3;				 //fourth byte is now ready for transmission
	 }
 else if (uart_byte1 == 3 && buffer_free0 == 1){
 	 uart_tx_data0 = MESSAGE_LENGTH; //message length in the fourth byte
	 buffer_free0 = 0;			 	 //new data ready for transmission
	 uart_byte1 = 4;			 	 //fifth byte is now ready for transmission
	 }
 else if (uart_byte1 == 4 && buffer_free0 == 1){
	 uart_tx_data0 = keyword;		 //keyword in the fifth byte
	 buffer_free0 = 0;				 //new data ready for transmission
	 uart_byte1 = 5;				 //sixth byte is now ready for transmission
	 }
 else if (uart_byte1 == 5 && buffer_free0 == 1){
 	 uart_tx_data0 = parameter;	     //parameter in the sixth byte
	 buffer_free0 = 0;			 	 //new data ready for transmission
	 uart_byte1 = 6;			 	 //seventh byte is now ready for transmission
	 }
 else if (uart_byte1 == 6 && buffer_free0 == 1){
	 checksum = MESSAGE_LENGTH + keyword + parameter; //two's complement sum
	 checksum ^= 0xFF;
	 checksum++;
	 
	 uart_tx_data0 = checksum;	//checksum in the seventh byte
	 buffer_free0 = 0;			//new data ready for transmission
	 uart_byte1 = 7;			//reset data bytes
	 }
 }
/**************************************************************/
// 					MODE 3 SETUP
/***************************************************************
This routine is not implemented yet.
***************************************************************/
void UART0_MODE3_setup(void)
{
 if (uart_byte1 == 0 && buffer_free0 == 1){
	 uart_tx_data0 = POLL_ADDRESS_H;	//checksum in the fifth byte
	 buffer_free0 = 0;					//new data ready for transmission
	 uart_byte1 = 1;					//first byte is now ready for transmission
	 }
 else if (uart_byte1 == 1 && buffer_free0 == 1){
	 uart_tx_data0 = POLL_ADDRESS_L;	//checksum in the fifth byte
	 buffer_free0 = 0;					//new data ready for transmission
	 uart_byte1 = 2;					//first byte is now ready for transmission
	 }
 else if (uart_byte1 == 2 && buffer_free0 == 1 && uart_valid0 == 1){
 	 uart_tx_data0 = CAT_ADDRESS_H;		  //message length in the second byte
	 buffer_free0 = 0;			 		  //new data ready for transmission
	 uart_byte1 = 3;			 		  //second byte is now ready for transmission
	 }
 else if (uart_byte1 == 3 && buffer_free0 == 1){
	 uart_tx_data0 = CAT_ADDRESS_L;		  //message length in the second byte
	 buffer_free0 = 0;					  //new data ready for transmission
	 uart_byte1 = 4;					  //first byte is now ready for transmission
	 }
 else if (uart_byte1 == 4 && buffer_free0 == 1){
 	 uart_tx_data0 = TEN; 	 	 		  //message length in the second byte
	 buffer_free0 = 0;			 		  //new data ready for transmission
	 uart_byte1 = 5;			 		  //second byte is now ready for transmission
	 }
}
/**************************************************************/
// MODE 4 SETUP
/***************************************************************
This routine is used to communicate whether to set data
from the card depending on the type of infromation transmitted
in this mode.
***************************************************************/
void UART0_MODE4_setup(unsigned char keyword, unsigned char parameter)
{
 if (uart_byte1 == 0 && buffer_free0 == 1 && uart_valid0 == 1){
 	 uart_tx_data0 = CAT_ADDRESS_H;	 //MSB of CAT 552, the first byte
	 buffer_free0 = 0;			 	 //new data ready for transmission
	 uart_byte1 = 1;			 	 //second byte is now ready for transmission
	 }
 else if (uart_byte1 == 1 && buffer_free0 == 1){
 	 uart_tx_data0 = CAT_ADDRESS_L;	 //LSB of CAT 552, the second byte
	 buffer_free0 = 0;			 	 //new data ready for transmission
	 uart_byte1 = 2;			 	 //third byte is now ready for transmission
	 }
 else if (uart_byte1 == 2 && buffer_free0 == 1){
	 uart_tx_data0 = STX;			 //start of message in the third byte
	 buffer_free0 = 0;				 //new data ready for transmission
	 uart_byte1 = 3;				 //fourth byte is now ready for transmission
	 }
 else if (uart_byte1 == 3 && buffer_free0 == 1){
 	 uart_tx_data0 = MESSAGE_LENGTH; //message length in the fourth byte
	 buffer_free0 = 0;			 	 //new data ready for transmission
	 uart_byte1 = 4;			 	 //fifth byte is now ready for transmission
	 }
 else if (uart_byte1 == 4 && buffer_free0 == 1){
	 uart_tx_data0 = keyword;		 //keyword in the fifth byte
	 buffer_free0 = 0;				 //new data ready for transmission
	 uart_byte1 = 5;				 //sixth byte is now ready for transmission
	 }
 else if (uart_byte1 == 5 && buffer_free0 == 1){
 	 uart_tx_data0 = parameter;	     //parameter in the sixth byte
	 buffer_free0 = 0;			 	 //new data ready for transmission
	 uart_byte1 = 6;			 	 //seventh byte is now ready for transmission
	 }
 else if (uart_byte1 == 6 && buffer_free0 == 1){
	 checksum = MESSAGE_LENGTH + keyword + parameter; //two's complement sum
	 checksum ^= 0xFF;
	 checksum++;
	 
	 uart_tx_data0 = checksum;	//checksum in the seventh byte
	 buffer_free0 = 0;			//new data ready for transmission
	 uart_byte1 = 7;			//reset data bytes
	 }
 }
/***************************************************************/
unsigned char UART0_translate(void)
{
 int i;
 unsigned char uartvalid;
 
 if (uart_received0 == 1){
 	//uartvalid = 1;					// data received is valid
	uart_received0 = 0;					// reset uart received flag
    com_counter0 = 0;					// reset the no com counter
	
	
	offset++;
	if (offset == 10){
		offset = 0;
		offset1++;
		}
	
	if (offset1 == 10){
	   offset1 = 0;
	   offset2++;	
	   }
	   
	if (uart_data0 == 0xCF && DATA_BYTE == 0x02){
	   //DATA_BYTE = 0x30 + uart_data0;		// received data   
	   *(line2 +  1) = 0x46;
	   *(line2 +  0) = 0x30 + DATA_BYTE;
	   *(line2 +  4) = 0x30 + offset2;
	   *(line2 +  5) = 0x30 + offset1;
	   *(line2 +  6) = 0x30 + offset;
	   
	   OPTREX_lcd_display(line1,line2);
	   offset = 0;
	   offset1 = 0;
	   offset2 = 0; 
	   }
	
	
	
		
		
	DATA_BYTE = uart_data0;
	/*
	if (offset == (N-2))
	   offset = 0;
	else
	   offset++;
	   */ 
	// if in MODE 0, the user is trying to get into ACTIVE MODE
	
	if (MODE == 0){
	   if (uart_data0 == BSY && uart_byte1 == 3){ //received SVC after POLL information
	   	  uartvalid = 1; 	 	 		// data received is valid
		  uart_byte1 = 0;				// resend data
		  MODE = 0;
		  }
	   else if (uart_data0 == SVC && uart_byte1 == 3){ //received STX after TEN information
	   	  uartvalid = 1;   	  	  	 	// data received is valid
	   	  uart_byte1 = 0;				// send initial information
		  MODE = 1;	  					// active mode is ok, enter supervisory mode
		  }
	   else if (uart_data0 == ACK && uart_byte1 == 3){ //received STX after TEN information
	   	  uartvalid = 1;   	  	  	 	// data received is valid
	   	  uart_byte1 = 0;				// send initial information
		  MODE = 2;	  					// active mode is ok, enter supervisory mode
		  }
	}
	
	// if in MODE 1, the user is trying to get into ACTIVE MODE
	
	else if (MODE == 1){
	   if (uart_data0 == NAK && uart0_count == 0){
	   	  uartvalid = 1;
		  uart_byte1 = 0;
		  MODE = 0;
		  }
	   else if (uart_data0 == SVC && uart0_count == 0){
	   	  uartvalid = 1;
		  uart_byte1 = 0;
		  MODE = 2;
		  }
	   else if (uart_data0 == STX && uart0_count == 0){
	      uart0_stx_received = YES;
		  uart0_count++;
		  }
	   else if (uart0_count == 1){
	   	  uart0_count++;  	 // increment the data count from message block
		  message_block = uart_data0;
		  }
	   else if ((uart0_count > 1) && (uart0_count != message_block)){
	   	  uart0_count++;
		  }
	   else if (uart0_count == message_block){	  //send acknowledgment
	      uartvalid = 1;
		  uart_byte1 = 1;
		  MODE = 1;
		  }
	   else{
	   	  uart0_count = 0; 	 // reset message block
		  MODE = 0;
		  //uart_byte1 = 3;
		  uartvalid = 1;
		  }
	}
	
	// if in MODE 2, the user is trying to get into SUPERVISORY MODE
	
	else if (MODE == 2){
		if (uart_data0 == ACK && uart_byte1 == 3){ //received ACK after checksum information
		   uartvalid = 1; 	  	 	    // data received is valid
		   }
		else if (uart_data0 == NAK && uart_byte1 == 3){ //received NAK after checksum information
		   uartvalid = 1; 	  	 	    // data received is valid
		   uart_byte1 = 0;				// resend data
		   }
		else if (uart_data0 == ACK && uart_byte1 == 7){ //received ACK after checksum information
		   // use data from CAT 552
		   uartvalid = 1; 	  	 	    // data received is valid
		   MODE = 1;   			   		// go back to ACTIVE mode
		   uart_byte1 = 0;
		   }
		else if (uart_data0 == NAK && uart_byte1 == 7){ //received NAK after checksum information
		   // data is not good, not sure what to do
		   uartvalid = 1;	   	   	    // data received is valid
		   uart_byte1 = 0;				// resend data for ACTIVE mode
		   MODE = 0;  					// go back to ACTIVE mode
		   }
	}
	
 	else if (MODE == 3){
	   if (uart_data0 == SVC && uart_byte1 == 2) //received SVC after POLL information
	   	  uartvalid = 1; 	 	 		// data received is valid
	   else if (uart_data0 == BSY && uart_byte1 == 2) //received BSY after POLL information
	   	  // not sure what to do if busy
		  uartvalid = 1;   	  	 		// data received is valid
	   else if (uart_data0 == STX && uart_byte1 == 5){ //received STX after TEN information
	   	  uartvalid = 1;   	  	  	 	// data received is valid
	   	  MODE = 1;	  					// active mode is ok, enter supervisory mode
		  }
	}
 }
 else 
  	uartvalid = 0;				// data received was not valid

 return uartvalid;
}
/******** THIS IS THE END OF THE UART0 SUBROUTINES ***************/

/****************************************************************/
/*						This is for the UART1					*/
/****************************************************************
void UART1_buffer(void)
{
  if (data_count != 0){
    data_count--;							 //reduce data count
	if ((buffer_in == 0) && (uart_data1[buffer_in] == 0xCF) && (uart_data1[RECEIVE_BUFFER] == 0x02)){
	   	  // received framing byte
		  buffer_out = 0;	  //next byte should be first byte in metadata
		  COLLECT_DATA = YES;
		  }
	else if ((buffer_in != 0) && (uart_data1[buffer_in] == 0xCF) && (uart_data1[buffer_in - 1] == 0x02)){
	   	  // received framing byte
		  buffer_out = 0;	  //next byte should be first byte in metadata
		  COLLECT_DATA = YES;
		  }
	else if (COLLECT_DATA == YES){
		 DATA_OUT[buffer_out] = uart_data1[buffer_in];	 //take data out of buffer
  		 buffer_out++;							 //increase buffer index
	
  		   if (buffer_in == DATA_BUFFER){
  	   	   	  buffer_in = 0;				  	 //reset index of buffer
		   	  COLLECT_DATA = NO;				 //no more data
		   	  }
  		   else
  	   	   	  buffer_in++;  				  	 //increment index of buffer
		 }
  }
}    
 /****************************************************************/
/*	This is the section for the SHAFT Encoder 1					*/
/****************************************************************/
unsigned char READ_ENCODER1(void)
{
	 unsigned char i;
	 
	 /* Read Portc pins */

	 i = PINC;
	 
	 return i;
}	 
/**************************************************************/
void TRANSLATE_ENCODER1(unsigned char encoder1)
{
	 if ((encoder1 & 0x04) == 0){
	 	if (release1 == 0 && switch1 == 0){
		   switch1 = 1;	   // encoder1 switch is pressed
		   } 
		}
	 	else{
			if (switch1 == 1)
		   	   release1 = 1;
		}
}
/**************************************************************/
void DEBOUNCE_ENCODER1(void)
{
 if (release1 == 1){
 	if (switch1_counter < SWITCH1_DEBOUNCE)
	   ++switch1_counter;
	else{
		switch1_counter = 0;
		release1 = 0;
		switch1 = 0;
		}
	}
}
/**************************************************************/
void TRANSLATE_SHAFT_ENCODER1(unsigned char encoder1)
{
	 switch (encoder1 & 0x03){
	 case 0:
	 	shaft_encoder1 = 0;	   // encoder1 switch is pressed
		break;
	 case 1:
	 	shaft_encoder1 = 2;
		break;
	 case 2:
	 	shaft_encoder1 = 1;
		break;
	 default:
	 	shaft_encoder1 = 3;
		}	
}
/***************************************************************/
void PROCESS_SHAFT_ENCODER1(unsigned char shaft)
{
	// i is the state machine status 
	 
	 switch (encoder_state1+shaft){
	 case 0:
	 	  encoder_state1 = 0;
		  break;
	 case 1:
	 	  encoder_state1 = 20;
		  break;
	 case 2: 
	 	  encoder_state1 = 8;
		  encoder_action1 = 1;
		  break;
	 case 3:
	 	  encoder_state1 = 0;
		  break;


	 case 4:
	 	  encoder_state1 = 0;
		  break;
	 case 5:
	 	  encoder_state1 = 4;
		  break;
	 case 6:
	 	  encoder_state1 = 4;
		  break;
	 case 7:
	 	  encoder_state1 = 28;
		  break;


	 case 8:
	 	  encoder_state1 = 16;
		  break;
	 case 9:
	 	  encoder_state1 = 8;
		  break;
	 case 10:
	 	  encoder_state1 = 8;
		  break;
	 case 11:
	 	  encoder_state1 = 12;
		  break;


	 case 12:
	 	  encoder_state1 = 12;
		  break;
	 case 13:
	 	  encoder_state1 = 4;
		  break;
	 case 14:
	 	  encoder_state1 = 24;
		  break;
	 case 15:
	 	  encoder_state1 = 12;
		  break;


	 case 16:
	 	  encoder_state1 = 16;
		  break;
	 case 17:
	 	  encoder_state1 = 20;
		  encoder_action1 = 2;
		  break;
	 case 18:
	 	  encoder_state1 = 8;
		  break;
	 case 19:
	 	  encoder_state1 = 16;
		  break;


	 case 20:
	 	  encoder_state1 = 0;
		  break;
	 case 21:
	 	  encoder_state1 = 20;
		  break;
	 case 22:
	 	  encoder_state1 = 20;
		  break;
	 case 23:
	 	  encoder_state1 = 28;
		  break;


	 case 24:
	 	  encoder_state1 = 16;
		  break;
	 case 25:
	 	  encoder_state1 = 24;
		  break;
	 case 26:
	 	  encoder_state1 = 24;
		  break;
	 case 27:
	 	  encoder_state1 = 12;
		  break;


	 case 28:
	 	  encoder_state1 = 28;
		  break;
	 case 29:
	 	  encoder_state1 = 4;
		  break;
	 case 30:
	 	  encoder_state1 = 24;
		  break;
	 default:
	 	  encoder_state1 = 28;
	}
}
/**************************************************************/
signed char TEST_ENCODER1(signed char encoder_status)
{
	 if (encoder_status == 1){		// portb,0
	 	PORTB |= 0x01;	   // encoder1 switch is pressed
	 	//sprintf(line2,"Encoder 1 CKWSE ");
		//OPTREX_lcd_display(line1,line2);
		}
	else if (encoder_status == 2){
		PORTB &= ~0x01;	   // encoder1 switch is not pressed
		//sprintf(line2,"Encoder 1 CCKWSE");
		//OPTREX_lcd_display(line1,line2);
		}
	encoder_status = 0;
	return encoder_status;
}
/***** THIS IS THE END OF THE SHAFT ENCODER 1 SUBROUTINES ******/

/***************************************************************/
/*	This is the section for the SHAFT Encoder 2	       */
/***************************************************************/
unsigned char READ_ENCODER2(void)
{
	 unsigned char i;
	 
	  /* Read Porte pins */

	 i = PINE;
	 
	 return i;
}	 	 
/**************************************************************/
void TRANSLATE_ENCODER2(unsigned char encoder2)
{
	 if ((encoder2 & 0x10) == 0){
	  	if (release2 == 0 && switch2 == 0){
		   switch2 = 1;	   // encoder2 switch is pressed
		   //need to store previous data for volume
		}
	}
	else{
		//switch2 = 0;	   // encoder2 switch is not pressed
		if (switch2 == 1)
		   release2 = 1;
	}
}	
/**************************************************************/
void DEBOUNCE_ENCODER2(void)
{
 if (release2 == 1){
 	if (switch2_counter < SWITCH2_DEBOUNCE)
	   ++switch2_counter;
	else{
		switch2_counter = 0;
		release2 = 0;
		switch2 = 0;
		}
	}
}
/**************************************************************/
void TRANSLATE_SHAFT_ENCODER2(unsigned char encoder2)
{
	 switch (encoder2 & 0x0C){
	 case 0:
	 	shaft_encoder2 = 0;	   // encoder1 switch is pressed
		break;
	 case 4:
	 	shaft_encoder2 = 1;
		break;
	 case 8:
	 	shaft_encoder2 = 2;
		break;
	 default:
	 	shaft_encoder2 = 3;
		}	
}		

/***************************************************************/
void PROCESS_SHAFT_ENCODER2(unsigned char shaft)
{
	// i is the state machine status 
	 
	 switch (encoder_state2+shaft){
	 case 0:
	 	  encoder_state2 = 0;
		  break;
	 case 1:
	 	  encoder_state2 = 20;
		  break;
	 case 2: 
	 	  encoder_state2 = 8;
		  encoder_action2 = 1;
		  break;
	 case 3:
	 	  encoder_state2 = 0;
		  break;


	 case 4:
	 	  encoder_state2 = 0;
		  break;
	 case 5:
	 	  encoder_state2 = 4;
		  break;
	 case 6:
	 	  encoder_state2 = 4;
		  break;
	 case 7:
	 	  encoder_state2 = 28;
		  break;


	 case 8:
	 	  encoder_state2 = 16;
		  break;
	 case 9:
	 	  encoder_state2 = 8;
		  break;
	 case 10:
	 	  encoder_state2 = 8;
		  break;
	 case 11:
	 	  encoder_state2 = 12;
		  break;


	 case 12:
	 	  encoder_state2 = 12;
		  break;
	 case 13:
	 	  encoder_state2 = 4;
		  break;
	 case 14:
	 	  encoder_state2 = 24;
		  break;
	 case 15:
	 	  encoder_state2 = 12;
		  break;


	 case 16:
	 	  encoder_state2 = 16;
		  break;
	 case 17:
	 	  encoder_state2 = 20;
		  encoder_action2 = 2;
		  break;
	 case 18:
	 	  encoder_state2 = 8;
		  break;
	 case 19:
	 	  encoder_state2 = 16;
		  break;


	 case 20:
	 	  encoder_state2 = 0;
		  break;
	 case 21:
	 	  encoder_state2 = 20;
		  break;
	 case 22:
	 	  encoder_state2 = 20;
		  break;
	 case 23:
	 	  encoder_state2 = 28;
		  break;


	 case 24:
	 	  encoder_state2 = 16;
		  break;
	 case 25:
	 	  encoder_state2 = 24;
		  break;
	 case 26:
	 	  encoder_state2 = 24;
		  break;
	 case 27:
	 	  encoder_state2 = 12;
		  break;


	 case 28:
	 	  encoder_state2 = 28;
		  break;
	 case 29:
	 	  encoder_state2 = 4;
		  break;
	 case 30:
	 	  encoder_state2 = 24;
		  break;
	 default:
	 	  encoder_state2 = 28;
	}
}

/***** THIS IS THE END OF THE SHAFT ENCODER 2 SUBROUTINES ******/
/*************************************************************/
/*	This is section is for Dolby specific subroutines    */
/*************************************************************/

/************************************************************/
void duty_cycle(void)
{
 if (backlight == 0){
 	if (backlight_counter != backlight_on){
	   PORTB &= ~0x10;	  	 // allow for the display backlight
	   backlight = 0;
	   ++backlight_counter;
	   }
	 else{
	   PORTB |= 0x10;	   	 // do not allow for the display backlight
	   backlight = 1;
	   backlight_counter = 0;
	   }
	}
 else {
 	if (backlight_counter != backlight_off){
	   PORTB |= 0x10;	// do not allow for the display backlight
	   backlight = 1;
	   ++backlight_counter;
	   }
	 else{
	   PORTB &= ~0x10;	// allow for the display backlight
	   backlight = 0;
	   backlight_counter = 0;
	   }
	}
}
/**** THIS IS THE END OF THE DOLBY SPECIFIC SUBROUTINES ******/
/****************** THE END OF THE SUBROUTINES ***************/

/*************************************************************/
/********************* THE MAIN PROGRAM **********************/
/*************************************************************/
void main()
{
	 initialization();
	 OPTREX_lcd_display(line1,line2);
	 
	 wait_ms(500);					 // opening window delay
	 wait_ms(500);
	 		
	 line1 = av_line1; 			  // let line1 of display be Audio Volume
	 line2 = av_line2;			  // let line2 of display be D1 0
	 
	 OPTREX_lcd_display(line1,line2);
	 
//	 MODE = 2;
	  
	 while(1)
	 		{		  //this is the program

		  	WDR();				   			 //this prevents a timeout
			 
			// insert program here
			duty_cycle();	   	   			 		 //turn the backlight on or off
			encoder1_data = READ_ENCODER1();		 //read the encoder pins
			encoder2_data = READ_ENCODER2();		 //read the encoder pins
			TRANSLATE_ENCODER1(encoder1_data);		 //this routine translates the encoder data
			DEBOUNCE_ENCODER1();					 //this routine debounces the encoder button 1
			TRANSLATE_ENCODER2(encoder2_data);		 //this routine translates the encoder data
			DEBOUNCE_ENCODER2();					 //this routine debounces the encoder button 2
			TRANSLATE_SHAFT_ENCODER1(encoder1_data); //this routine translates the encoder data
			TRANSLATE_SHAFT_ENCODER2(encoder2_data); //this routine translates the encoder data
			PROCESS_SHAFT_ENCODER1(shaft_encoder1); //this routine processes the shaft encoder data
			PROCESS_SHAFT_ENCODER2(shaft_encoder2); //this routine processes the shaft encoder data
			
			
			WDR();
			
			//audio = audio_update(audio);			//this routine updates the audio input data
			//volume = volume_update(volume);			//this routine updates the volume data
			//update_display(audio, volume);			//this routine updates the display with the current input and volume data
						
			// this section is for the uart0
			
			//UART0_com_check(); 	   	   	   			//this routine restarts communication if data not received
			//UART0_setup();							//this routine sets up the data to be transmitted to DOLBY board
			//UART0_transmit_counter();				//this routine spaces the data to be transmitted since it is multiple data
			//uart_data0 = UART0_receive();	  		//this routine receives the data from DOLBY board
			UART0_buffer();
			uart_valid0 = UART0_translate();			//this routine translates the data from DOLBY board
			
			// this section is for the uart1
			
			//UART1_buffer();
			//UART1_com_check(); 	   	   	   			//this routine restarts communication if data not received
			//UART1_setup(level);						//this routine setups the data to be transmitted to DOLBY board
			//UART1_transmit_counter();				//this routine spaces the data to be transmitted since it is multiple data
			//uart_data1 = UART1_receive();	  		//this routine receives the data from DOLBY board
			//uart_valid1 = UART1_translate();			//this routine translates the data from DOLBY board
			}
}	