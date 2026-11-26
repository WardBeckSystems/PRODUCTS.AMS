//This is the first program using the ATMEL (ATMEGA128).
//The clock is 4.9152 MHz and the 2 UARTS.
//This is written in C language.

//Ams4e V2.00
//April 13, 2004

#include <iom128v.h>
#include <macros.h>
#include <stdio.h>

/* number of characters per line in display 16 CHARACTERS PLUS NULL*/
#define N 	 			17	   
#define Volume_Offset 	12
#define Audio_Offset 	2
#define Com_Offset		7
#define Type_Offset		 8
#define Video_Offset	 10
#define Error_Offset	 12
#define NoLock_Offset	 14

#define Volume_Max 		100
#define Volume_Min 		0
#define Audio_Status_Max 3
#define Audio_Status_Min 0
#define backlight_on	 5
#define backlight_off	 5
#define SWITCH1_DEBOUNCE 255
#define SWITCH2_DEBOUNCE 255

#define Communication_Counter 3000
#define Transmit_Counter	  500

/* declare variables */

unsigned int switch1, switch2;	  	  		// these hold the status of the encoder switches
unsigned char encoder1_data, encoder2_data;	// these hold the status of all encoder I/O
unsigned char shaft_encoder1, shaft_encoder2;  // these hold the status of the encoder shaft
signed char encoder_action1, encoder_action2; // these hold the appropriate action as a result of the shaft encoder
unsigned char encoder_state1 = 0, encoder_state2 = 0; // these hold the state machine status of the shaft encoder
unsigned char BusyFlag;		   	  // holds the data pertaining to the LCD busy flag

unsigned int com_counter, transmit_counter;
unsigned char uart_data1, uart_data2, uart_tx_data, uart_received = 1, no_com, uart_valid;
unsigned char buffer_free = 1, uart_byte1 = 0;
unsigned char audio=0, volume=30, display;
unsigned char backlight=0, backlight_counter;

unsigned char analog=0, digital=1, embedded=0, release1, switch1_counter;
unsigned char mute=0, release2, switch2_counter, screen=0;

unsigned char dolbydigital, dolbye, dolbydigital_display, dolbye_display, PCM=1, NO_LOCK=1;

char *line1 = "WARDBECK SYSTEMS";
char *line2 = "AMS4 DOLBY V2.00";

char *av_line1 = "AUDIO     VOLUME";
char *av_line2 = " D1    VOL= 30  ";	 
char *temp 	   = "    ";	 
/* these lines will only be displayed if the user presses the two buttons simutaneously */
char *line3    = "       PCM      ";	 //PCM or DD or Dolby E
//char *line3    = "     DD 3/2L    ";
//char *line3_3  = "   DD 16-bit    ";
//char *line3_4  = " DOLBY E 24-bit ";
//char *line3_5  = " DOLBY E 20-bit ";
//char *line3_6  = " DOLBY E 16-bit ";
//char *line4	   = "5.1+1+1 B V E N ";	 //B-BNC or X-XLR, V-video error, E-internal board error, N-unlocked audio or no input
//char *line4	   = "                ";	 //B-BNC or X-XLR, V-video error, E-internal board error, N-unlocked audio or no input

/* subroutine declarations */

void initialization(void);
void port_init(void);
void watchdog_init(void);
void wait_ms(int time);
void wait_us(int time);

// these are the subroutines pertaining to the UART

void uart0_init(void);
void uart1_init(void);
void UART0_transmit(unsigned char data);
void UART1_transmit(unsigned char data);
unsigned char UART0_receive(void);
//void UART0_receive(void);
unsigned char UART1_receive(void);
void UART0_flush(void);
void UART1_flush(void);
unsigned char UART0_translate(void);
void UART0_com_check(void);
void UART0_setup(unsigned char audio_status, unsigned char volume_level);
void UART0_trasmit_counter(void);

// these are the subroutines pertaining to the ENCODERS

unsigned char READ_ENCODER1(void);
unsigned char READ_ENCODER2(void);
unsigned char PROCESS_SHAFT_ENCODER1(unsigned char shaft, unsigned char i);
unsigned char PROCESS_SHAFT_ENCODER2(unsigned char shaft, unsigned char i);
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
void initialization(void)
{
	 //call this routine to initialise all peripherals
	 //stop errant interrupts until set up
 	 
	 CLI(); 	   			  //disable all interrupts
 	 XDIV  = 0x00; 			  //xtal divider
 	 XMCRA = 0x00; 			  //external memory
 	 port_init();
 	 watchdog_init();
 	 uart0_init();
 	 uart1_init();

 	 MCUCR = 0x00;
	 MCUCSR = 0x00;	 		  //JTAG enabled
	 EICRA = 0x00; 	 		  //extended ext ints
 	 EICRB = 0x00; 	 		  //extended ext ints
 	 EIMSK = 0x00;
 	 TIMSK = 0x00; 			  //timer interrupt sources
 	 ETIMSK = 0x00; 		  //extended timer interrupt sources
 	 SEI();   				  //re-enable interrupts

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

/****************************************************************/
//Watchdog initialisation
// prescale: 16K cycles

void watchdog_init(void)
{
 	 WDR(); 				//this prevents a timeout on enabling
 	 WDTCR = 0x08; 			//WATCHDOG ENABLED - dont forget to issue WDRs
}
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
	 
/****************************************************************/
void OPTREX_lcd_initialization(void)
{
	 DDRA  = 0x00;		//ALL OUTPUTS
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
//	 OPTREX_lcd_write_address(0x0E);	 //display on, no cursor, no blinking
	 OPTREX_lcd_write_address(0x06);	 //increment address and shift cursor to right as writing to RAM
	 OPTREX_lcd_write_address(0x0C);	 //display on, no cursor, no blinking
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
/***************************************************************/
//UART0 initialisation
// desired baud rate: 9600
// actual: baud rate:9600 (0.0%)
// char size: 8 bit
// parity: Disabled

void uart0_init(void)
{
 UCSR0B = 0x00; //disable while setting baud rate
 UCSR0A = 0x00;
 UCSR0C = 0x06;
 UBRR0L = 0x1F; //set baud rate lo
 UBRR0H = 0x00; //set baud rate hi
 UCSR0B = 0x18;

 PORTF |= 0x08; //set U2 to be TX
 PORTF &= ~0x04; //set U3 to be RX
 
}

/**************************************************************/
//UART1 initialisation
// desired baud rate:9600
// actual baud rate:9600 (0.0%)
// char size: 8 bit
// parity: Disabled

void uart1_init(void)
{
 UCSR1B = 0x00; //disable while setting baud rate
 UCSR1A = 0x00;
 UCSR1C = 0x06;
 UBRR1L = 0x1F; //set baud rate lo
 UBRR1H = 0x00; //set baud rate hi
 UCSR1B = 0x18;
 
 PORTF |= 0x02; //set U4 to be TX
 PORTF &= ~0x01; //set U5 to be RX
 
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
		   buffer_free = 1;	//data has been transmitted
		   }
	}
}
/*****************************************************************/
void UART1_transmit(unsigned char data)
{
	 //if (data != 0){
	 /* wait for empty transmit buffer */
	 if (buffer_free == 0){	// then data has been refreshed
		if ((UCSR1A & 0x20) != 0){	  //UDRE1 is bit 5
	       /* Put data into buffer and send it*/
		   UDR1 = data;
		   buffer_free = 1; //data has been transmitted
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
		if ((UCSR0A & 0x1C) == 0){ //Checking for Parity, Framing and Buffer Errors
		   i = UDR0;
		   uart_received = 1;
		   }
		else
			dummy = UDR0;
	}
 return i;
}
/***************************************************************/
unsigned char UART1_receive(void)
{
 unsigned char i;
 unsigned char dummy;
 
	/* wait for data to be recieved */
	//while (! (UCSR1A & (1<<RXC1)))
	if ((UCSR1A & 0x80) != 0){	//RXC1 is bit 7
		/* get and return received data from buffer */
		if ((UCSR1A & 0x1C) == 0){ //Checking for Parity, Framing and Buffer Errors
		   i = UDR1;
		   uart_received = 1;
		   }
		else
			dummy = UDR1;
	}
 return i;
}
/***************************************************************/
void UART0_flush(void)
{
	 unsigned char dummy;
	 
	 /* if data is available in the receiver buffer empty it */
	 
	 while ((UCSR0A & 0x80) == 0) dummy = UDR0;		//RXC0 is bit 7
	 	 
}
/**************************************************************/
void UART1_flush(void)
{
	 unsigned char dummy;
	 
	 /* if data is available in the receiver buffer empty it */
	 
	 while ((UCSR1A & 0x80) == 0) dummy = UDR1;		//RXC1 is bit 7
	 
}
/***************************************************************/
unsigned char UART0_translate(void)
{
 int i;
 unsigned char uartvalid;
 
 if (uart_received == 1){
 	//*(line2 + Com_Offset) = 0x43;	// if com is occurring place a C
	//*(line2 + Com_Offset + 1) = 0x20;	// if com is occurring place a <sp>
	uartvalid = 1;					// data received is valid
	uart_received = 0;				// reset uart received flag
    com_counter = 0;				// reset the no com counter
	   
 	//if ((uart_data1 & 0x01) == 1){

	for (i=0;i<N;i++)
		*(line3 + i) = 0x20;			//clear line3

		PCM = 1;  	   					//in preparation for changing data
		
	switch(uart_data1 & 0x70){
	   case 0:			 
	   	  *(line3 + 4) = 0x44; //D
		  *(line3 + 5) = 0x44; //D
		  dolbydigital = 1;	   //in dolby digital mode
		  dolbye = 0;  	 	   //not in dolby e mode
		  break;
	   case 0x60:
		  *(line3 + 1) = 0x44; //D
		  *(line3 + 2) = 0x4F; //O
		  *(line3 + 3) = 0x4C; //L
		  *(line3 + 4) = 0x42; //B
		  *(line3 + 5) = 0x59; //Y
		  *(line3 + 7) = 0x45; //E
		  dolbydigital = 0;	   //not in dolby digital mode
		  dolbye = 1;  	 	   //in dolby e mode
		  break;
	   case 0x40:
		  *(line3 + 1) = 0x44; //D
		  *(line3 + 2) = 0x4F; //O
		  *(line3 + 3) = 0x4C; //L
		  *(line3 + 4) = 0x42; //B
		  *(line3 + 5) = 0x59; //Y
		  *(line3 + 7) = 0x45; //E
		  dolbydigital = 0;	   //not in dolby digital mode
		  dolbye = 1;  	 	   //in dolby e mode
		  break;
		case 0x50:
		  *(line3 + 1) = 0x44; //D
		  *(line3 + 2) = 0x4F; //O
		  *(line3 + 3) = 0x4C; //L
		  *(line3 + 4) = 0x42; //B
		  *(line3 + 5) = 0x59; //Y
		  *(line3 + 7) = 0x45; //E
		  dolbydigital = 0;	   //in dolby digital mode
		  dolbye = 1;  	 	   //not in dolby e mode
		  break;
		default:
		  if ((uart_data1 & 0x01) == 0){
		   	   *(line3 + 4) = 0x4E; //N
		  	   *(line3 + 5) = 0x4F; //O
		  	   *(line3 + 7) = 0x4C; //L
		  	   *(line3 + 8) = 0x4F; //O
		  	   *(line3 + 9) = 0x43; //C
			   *(line3 + 10) = 0x4B; //K
		  	   
			   if (dolbydigital || dolbye || (!NO_LOCK))	  //only refresh display if new data
		  	   	  OPTREX_lcd_display(line3,line2); //display PCM

			   dolbydigital = 0;	   			   //not in dolby digital mode
		  	   dolbye = 0;  	 	   			   //not in dolby e mode
		  	   dolbydigital_display = 0;		   //not displaying DD 3/2L mode
		  	   dolbye_display = 0;	   			   //not displaying dolby e
		  	   PCM = 0;	 	  					   //used for updating DOLBY screens once locked after
			   NO_LOCK = 1;						   //in NO LOCK status
			   }
		  else{
		  	   *(line3 + 7) = 0x50; //P
		  	   *(line3 + 8) = 0x43; //C
		  	   *(line3 + 9) = 0x4D; //M
	   	 
		   	   if (dolbydigital || dolbye || NO_LOCK)	  //only refresh display if new data
		  	   	  OPTREX_lcd_display(line3,line2); //display PCM

		  		dolbydigital = 0;	   //not in dolby digital mode
		  		dolbye = 0;  	 	   //not in dolby e mode
		  		dolbydigital_display = 0;	//not displaying DD 3/2L mode
		  		dolbye_display = 0;	   	//not displaying dolby e
		  		PCM = 0;		   			//now in PCM status
				NO_LOCK = 0;	   			//was previously in no lock status
				}
			}	
	switch(uart_data1 & 0x0E){
	   	case 0:			 
	   	  if (dolbydigital && PCM){
		  	 *(line3 + 7) = 0x33; //3
		  	 *(line3 + 8) = 0x2F; ///
			 *(line3 + 9) = 0x32; //2
		  	 *(line3 + 10) = 0x4C; //L
			 NO_LOCK = 0;	   			//was previously in no lock status
			 if (dolbydigital_display != 1){  //only refresh display if new data
			  	OPTREX_lcd_display(line3,line2);
		  		dolbydigital_display = 1;		//display DD 3/2L mode
				dolbye_display = 0;	   			//not displaying dolby e
				}
			 }
		  if (dolbye && PCM){
		  	 *(line3 + 11) = 0x35; //5
		  	 *(line3 + 12) = 0x2E; //.
			 *(line3 + 13) = 0x31; //1
		  	 NO_LOCK = 0;	   			//was previously in no lock status
			 if (dolbye_display != 1){			//only refresh display if new data
			  	OPTREX_lcd_display(line3,line2);
		  		dolbye_display = 1;				//display dolby e 5.1
				dolbydigital_display = 0;		//not displaying DD
				}
			}
		  break;
	    case 0x02:
		  if (dolbydigital && PCM){
		  	 *(line3 + 7) = 0x33; //3
		  	 *(line3 + 8) = 0x2F; ///
			 *(line3 + 9) = 0x32; //2
		  	 NO_LOCK = 0;	   			//was previously in no lock status
			 if (dolbydigital_display != 2){	//only refresh display if new data
			 	OPTREX_lcd_display(line3,line2);
		  		dolbydigital_display = 2;		//display DD 3/2 mode
				dolbye_display = 0;	   			//not displaying dolby e
				}
			 }
		  if (dolbye && PCM){
		  	 *(line3 + 9) = 0x35; //5
		  	 *(line3 + 10) = 0x2E; //.
			 *(line3 + 11) = 0x31; //1
		  	 *(line3 + 12) = 0x2B; //+
			 *(line3 + 13) = 0x32; //2
			 NO_LOCK = 0;	   			//was previously in no lock status
			 if (dolbye_display != 2){			//only refresh display if new data
			  	OPTREX_lcd_display(line3,line2);
		  		dolbye_display = 2;				//display dolby e 5.1+2
				dolbydigital_display = 0;		//not displaying DD
				}
			}
		  break;
		case 0x04:
		  if (dolbydigital && PCM){
		  	 *(line3 + 7) = 0x33; //3
		  	 *(line3 + 8) = 0x2F; ///
			 *(line3 + 9) = 0x31; //1
		  	 NO_LOCK = 0;	   			//was previously in no lock status
			 if (dolbydigital_display != 3){	//only refresh display if new data
			  	OPTREX_lcd_display(line3,line2);
		  		dolbydigital_display = 3;		//display DD 3/1 mode
				dolbye_display = 0;	   			//not displaying dolby e
				}
			 }
		  if (dolbye && PCM){
		  	 *(line3 + 9) = 0x35; //5
		  	 *(line3 + 10) = 0x2E; //.
			 *(line3 + 11) = 0x31; //1
		  	 *(line3 + 12) = 0x2B; //+
			 *(line3 + 13) = 0x31; //1
			 *(line3 + 14) = 0x2B; //+
			 *(line3 + 15) = 0x31; //1
		  	 NO_LOCK = 0;	   			//was previously in no lock status
			 if (dolbye_display != 3){			//only refresh display if new data
			  	OPTREX_lcd_display(line3,line2);
		  		dolbye_display = 3;				//display dolby e 5.1+1+1
				dolbydigital_display = 0;		//not displaying DD
				}
			}
		  break;
		case 0x06:			 
	   	  if (dolbydigital && PCM){
		  	 *(line3 + 7) = 0x32; //2
		  	 *(line3 + 8) = 0x2F; ///
			 *(line3 + 9) = 0x30; //0
		  	 NO_LOCK = 0;	   			//was previously in no lock status
			 if (dolbydigital_display != 4){  //only refresh display if new data
			  	OPTREX_lcd_display(line3,line2);
		  		dolbydigital_display = 4;		//display DD 2/0 mode
				dolbye_display = 0;	   			//not displaying dolby e
				}
			 }
		  if (dolbye && PCM){
		  	 *(line3 + 11) = 0x34; //4
			 *(line3 + 12) = 0x78; //x
		  	 *(line3 + 13) = 0x32; //2
			 NO_LOCK = 0;	   			//was previously in no lock status
			 if (dolbye_display != 4){			//only refresh display if new data
			  	OPTREX_lcd_display(line3,line2);
		  		dolbye_display = 4;				//display dolby e 2+2+2+2
				dolbydigital_display = 0;		//not displaying DD
				}
			}
		  break;
	    case 0x08:
		  if (dolbydigital && PCM){
		  	 *(line3 + 7) = 0x32; //2
		  	 *(line3 + 8) = 0x2F; ///
			 *(line3 + 9) = 0x30; //0
		  	 NO_LOCK = 0;	   			//was previously in no lock status
			 if (dolbydigital_display != 5){	//only refresh display if new data
			 	OPTREX_lcd_display(line3,line2);
		  		dolbydigital_display = 5;		//display DD 2/0 mode
				dolbye_display = 0;	   			//not displaying dolby e
				}
			 }
		  if (dolbye && PCM){
		  	 *(line3 + 11) = 0x33; //3
			 *(line3 + 12) = 0x78; //x
		  	 *(line3 + 13) = 0x32; //2
			 NO_LOCK = 0;	   			//was previously in no lock status
			 if (dolbye_display != 5){			//only refresh display if new data
			  	OPTREX_lcd_display(line3,line2);
		  		dolbye_display = 5;				//display dolby e 3x2
				dolbydigital_display = 0;		//not displaying DD
				}
			}
		  break;
		case 0x0A:
		  if (dolbydigital && PCM){
		  	 *(line3 + 7) = 0x31; //1
		  	 *(line3 + 8) = 0x2B; //+
			 *(line3 + 9) = 0x31; //1
		  	 NO_LOCK = 0;	   			//was previously in no lock status
			 if (dolbydigital_display != 6){	//only refresh display if new data
			  	OPTREX_lcd_display(line3,line2);
		  		dolbydigital_display = 6;		//display DD 1+1 mode
				dolbye_display = 0;	   			//not displaying dolby e
				}
			 }
		  if (dolbye && PCM){
		  	 *(line3 + 11) = 0x38; //8
		  	 *(line3 + 12) = 0x78; //x
			 *(line3 + 13) = 0x31; //1
			 NO_LOCK = 0;	   			//was previously in no lock status
			 if (dolbye_display != 6){			//only refresh display if new data
			  	OPTREX_lcd_display(line3,line2);
		  		dolbye_display = 6;				//display dolby e 8x1
				dolbydigital_display = 0;		//not displaying DD
				}
			}
		  break;
		case 0x0C:
		  if (dolbydigital && PCM){
		  	 *(line3 + 7) = 0x31; //1
		  	 *(line3 + 8) = 0x2F; ///
			 *(line3 + 9) = 0x30; //0
		  	 NO_LOCK = 0;	   			//was previously in no lock status
			 if (dolbydigital_display != 7){	//only refresh display if new data
			  	OPTREX_lcd_display(line3,line2);
		  		dolbydigital_display = 7;		//display DD 1/0 mode
				dolbye_display = 0;	   			//not displaying dolby e
				}
			 }
		  if (dolbye && PCM){
		  	 *(line3 + 11) = 0x36; //6
		  	 *(line3 + 12) = 0x78; //x
			 *(line3 + 13) = 0x31; //1
			 NO_LOCK = 0;	   			//was previously in no lock status
			 if (dolbye_display != 7){			//only refresh display if new data
			  	OPTREX_lcd_display(line3,line2);
		  		dolbye_display = 7;				//display dolby e 6x1
				dolbydigital_display = 0;		//not displaying DD
				}
			}
		  break;
		default:
		  if (dolbydigital && PCM){
		  	 *(line3 + 7) = 0x4F; //O
		  	 *(line3 + 8) = 0x54; //T
			 *(line3 + 9) = 0x48; //H
		  	 *(line3 + 10) = 0x45; //E
		  	 *(line3 + 11) = 0x52; //R
		  	 NO_LOCK = 0;	   			//was previously in no lock status
			 if (dolbydigital_display != 8){  //only refresh display if new data
			  	OPTREX_lcd_display(line3,line2);
		  		dolbydigital_display = 8;		//display DD other mode
				dolbye_display = 0;	   			//not displaying dolby e
				}
			 }
		  if (dolbye && PCM){
		  	 *(line3 + 9) = 0x4F; //O
		  	 *(line3 + 10) = 0x54; //T
		  	 *(line3 + 11) = 0x48; //H
		  	 *(line3 + 12) = 0x45; //E
			 *(line3 + 13) = 0x52; //R
		  	 NO_LOCK = 0;	   			//was previously in no lock status
			 if (dolbye_display != 8){			//only refresh display if new data
			  	OPTREX_lcd_display(line3,line2);
		  		dolbye_display = 8;				//display dolby e other
				dolbydigital_display = 0;		//not displaying DD
				}
			}
		 }
	}
	else //if (no_com == 1){				// was it no com mode, if yes update screen
	   //OPTREX_lcd_display(line1,line2);
	   //OPTREX_lcd_display(line3,line2);
	   //no_com = 0;			  		// reset the no com scenario
	   //com_counter = 0;				// reset the no com counter
	   uartvalid = 0;				// data received was not valid
	 //  }
	// }
 return uartvalid;
}
/***************************************************************/
void UART0_com_check(void)
{
 if (uart_valid == 0){
 	if (com_counter != Communication_Counter)
	   ++com_counter;
	else{
	   com_counter = 0;	   //start the com counter
	   buffer_free = 1;	   // resend data
	   uart_valid = 1;
	   uart_byte1 = 0;
	   UART0_setup(audio, volume);
	   uart_valid = 0;
	  /* if (no_com == 0){   //was it in com mode, yes update screen
	   	  no_com = 1; 	 	   //their is no communication occurring
		  //*(line2 + Com_Offset) = 0x4E;	// if no com place a N
		  //*(line2 + Com_Offset + 1) = 0x43;	// if no com place a C
		  //OPTREX_lcd_display(line1,line2);
		  OPTREX_lcd_display(line3,line2);
		  
		  } */
	 	}
	}
} 
/***************************************************************/
void UART0_transmit_counter(void)
{
 if (buffer_free == 0){
 	if (transmit_counter != Transmit_Counter)
	   ++transmit_counter;
	else{
	   transmit_counter = 0;	   //start the transmit counter
	   uart_received = 0;		   //reset uart received flag
	   UART1_transmit(uart_tx_data);
		  }
	}
} 
/***************************************************************/
void UART0_setup(unsigned char audio_status, unsigned char volume_level)
{
 if (uart_byte1 == 0 && buffer_free == 1 && uart_valid == 1){
 	uart_tx_data = 0;			//reset uart data
	uart_tx_data = uart_tx_data | audio_status;		  //audio data in the first byte
	if (digital == 1)
	   uart_tx_data |= 0x10;	//set bit 4
	if (embedded == 1)
	   uart_tx_data |= 0x30;	//set bit 4 and 5
	 uart_tx_data |= 0xC0;		//set bit 6 and 7 for framing
	 buffer_free = 0;			//new data ready for transmission
	 uart_byte1 = 1;			//first byte is now ready for transmission
	 	
	 }
 else if (uart_byte1 == 1 && buffer_free == 1 && uart_valid == 1){
 	 uart_tx_data = 0;	  	 	 //reset uart data
	 uart_tx_data = uart_tx_data | volume_level;	//volume data in the second byte
	 buffer_free = 0;			 //new data ready for transmission
	 uart_byte1 = 0;			 //second byteis now ready for transmission
	 	
	 }
}
	  	
/***************************************************************/
unsigned char READ_ENCODER1(void)
{
	 unsigned char i;
	 
	 /* Read Portc pins */

	 i = PINC;
	 
	 return i;
}	 
/***************************************************************/
unsigned char READ_ENCODER2(void)
{
	 unsigned char i;
	 
	  /* Read Porte pins */

	 i = PINE;
	 
	 return i;
}	 	 
/**************************************************************/
void TRANSLATE_ENCODER1(unsigned char encoder1)
{
	 if ((encoder1 & 0x04) == 0){
	 	if (release1 == 0 && switch1 == 0){
		   switch1 = 1;	   // encoder1 switch is pressed
		   //sprintf(line2,"Encoder 1 Pushed");
	/*	   if (switch2 == 1){
		   	  if (screen == 0){
			  	 OPTREX_lcd_display(line3,line4); //show the status information
				 screen = 1;						//go back to initial screen next time
				 }
			  else{
			  	 OPTREX_lcd_display(line1,line2); //go back to audio volume information
				 screen = 0;
				 }
			} */
		   if (analog == 1){
		   	  *(line2 + Audio_Offset - 1) = 0x44;		//D
			  *(line2 + Audio_Offset) = 0x31;
			  digital = 1;
			  analog = 0;
			  audio = 0;				 // must reset the audio status counter
			  OPTREX_lcd_display(line3,line2);
			  screen = 0;
			  }
		   else if (digital == 1){
		   	  *(line2 + Audio_Offset - 1) = 0x53; 	   //S
			  *(line2 + Audio_Offset) = 0x31;
			  OPTREX_lcd_display(line3,line2);
			  audio = 0;				 // must reset the audio status counter
			  embedded = 1;
			  digital = 0;
			  screen = 0;
			  }
		   else if (embedded == 1){
		 	  *(line2 + Audio_Offset - 1) = 0x41;   	   //A
			  *(line2 + Audio_Offset) = 0x31;
			  audio = 0;				 // must reset the audio status counter
			  OPTREX_lcd_display(line3,line2);
			  embedded = 0;
			  analog = 1;
			  screen = 0;
			  }
		  }
		}
	 	else{
		//switch1 = 0;	   // encoder1 switch is not pressed
			if (switch1 == 1)
		   	   release1 = 1;
		}
}
/**************************************************************/
void TRANSLATE_ENCODER2(unsigned char encoder2)
{
	 if ((encoder2 & 0x10) == 0){
	  	if (release2 == 0 && switch2 == 0){
		   switch2 = 1;	   // encoder2 switch is pressed
		   //need to store previous data for volume
		/*   if (switch1 == 1){
		   	  if (screen == 0){
			  	 OPTREX_lcd_display(line3,line4); //show the status information
				 screen = 1;						//go back to initial screen next time
				 }
			  else{
			  	 OPTREX_lcd_display(line1,line2); //go back to audio volume information
				 screen = 0;
				 }
			} */
		   if (mute == 0){
		   	 *temp = *(line2 + Volume_Offset - 1);
		   	 *(temp + 1) = *(line2 + Volume_Offset);
		   	 *(temp + 2) = *(line2 + Volume_Offset + 1);
		   	 *(temp + 3) = *(line2 + Volume_Offset + 2);
		
		   	 *(line2 + Volume_Offset - 1) = 0x4D;
		   	 *(line2 + Volume_Offset) = 0x75;
		   	 *(line2 + Volume_Offset + 1) = 0x74;
		   	 *(line2 + Volume_Offset + 2) = 0x65;
		   	 mute = 1;
			 OPTREX_lcd_display(line3,line2);
			 screen = 0;
			 }
			else{
		   	 *(line2 + Volume_Offset - 1) = *temp;
		   	 *(line2 + Volume_Offset) = *(temp + 1);
		   	 *(line2 + Volume_Offset + 1) = *(temp + 2);
		   	 *(line2 + Volume_Offset + 2) = *(temp + 3);
		   	 OPTREX_lcd_display(line3,line2);
			 mute = 0;
			 screen = 0;
			 }
		}
	}
	else{
		//switch2 = 0;	   // encoder2 switch is not pressed
		if (switch2 == 1)
		   release2 = 1;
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
unsigned char PROCESS_SHAFT_ENCODER1(unsigned char shaft, unsigned char i)
{
	// i is the state machine status 
	 
	 switch (i+shaft){
	 case 0:
	 	  i = 0;
		  break;
	 case 1:
	 	  i = 20;
		  break;
	 case 2: 
	 	  i = 8;
		  encoder_action1 = 1;
		  break;
	 case 3:
	 	  i = 0;
		  break;


	 case 4:
	 	  i = 0;
		  break;
	 case 5:
	 	  i = 4;
		  break;
	 case 6:
	 	  i = 4;
		  break;
	 case 7:
	 	  i = 28;
		  break;


	 case 8:
	 	  i = 16;
		  break;
	 case 9:
	 	  i = 8;
		  break;
	 case 10:
	 	  i = 8;
		  break;
	 case 11:
	 	  i = 12;
		  break;


	 case 12:
	 	  i = 12;
		  break;
	 case 13:
	 	  i = 4;
		  break;
	 case 14:
	 	  i = 24;
		  break;
	 case 15:
	 	  i = 12;
		  break;


	 case 16:
	 	  i = 16;
		  break;
	 case 17:
	 	  i = 20;
		  encoder_action1 = 2;
		  break;
	 case 18:
	 	  i = 8;
		  break;
	 case 19:
	 	  i = 16;
		  break;


	 case 20:
	 	  i = 0;
		  break;
	 case 21:
	 	  i = 20;
		  break;
	 case 22:
	 	  i = 20;
		  break;
	 case 23:
	 	  i = 28;
		  break;


	 case 24:
	 	  i = 16;
		  break;
	 case 25:
	 	  i = 24;
		  break;
	 case 26:
	 	  i = 24;
		  break;
	 case 27:
	 	  i = 12;
		  break;


	 case 28:
	 	  i = 28;
		  break;
	 case 29:
	 	  i = 4;
		  break;
	 case 30:
	 	  i = 24;
		  break;
	 default:
	 	  i = 28;
	}
	return i;
}
/***************************************************************/
unsigned char PROCESS_SHAFT_ENCODER2(unsigned char shaft, unsigned char i)
{
	// i is the state machine status
	 
	 switch (i+shaft){
	 case 0:
	 	  i = 0;
		  break;
	 case 1:
	 	  i = 20;
		  break;
	 case 2:
	 	  i = 8;
		  encoder_action2 = 1;
		  break;
	 case 3:
	 	  i = 0;
		  break;


	 case 4:
	 	  i = 0;
		  break;
	 case 5:
	 	  i = 4;
		  break;
	 case 6:
	 	  i = 4;
		  break;
	 case 7:
	 	  i = 28;
		  break;


	 case 8:
	 	  i = 16;
		  break;
	 case 9:
	 	  i = 8;
		  break;
	 case 10:
	 	  i = 8;
		  break;
	 case 11:
	 	  i = 12;
		  break;


	 case 12:
	 	  i = 12;
		  break;
	 case 13:
	 	  i = 4;
		  break;
	 case 14:
	 	  i = 24;
		  break;
	 case 15:
	 	  i = 12;
		  break;


	 case 16:
	 	  i = 16;
		  break;
	 case 17:
	 	  i = 20;
		  encoder_action2 = 2;
		  break;
	 case 18:
	 	  i = 8;
		  break;
	 case 19:
	 	  i = 16;
		  break;


	 case 20:
	 	  i = 0;
		  break;
	 case 21:
	 	  i = 20;
		  break;
	 case 22:
	 	  i = 20;
		  break;
	 case 23:
	 	  i = 28;
		  break;


	 case 24:
	 	  i = 16;
		  break;
	 case 25:
	 	  i = 24;
		  break;
	 case 26:
	 	  i = 24;
		  break;
	 case 27:
	 	  i = 12;
		  break;


	 case 28:
	 	  i = 28;
		  break;
	 case 29:
	 	  i = 4;
		  break;
	 case 30:
	 	  i = 24;
		  break;
	 default:
	 	  i = 28;
	}
	return i;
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
/**************************************************************/
signed char TEST_ENCODER2(signed char encoder_status)
{
	 if (encoder_status == 1){	// portb,1
	 	PORTB |= 0x02;	   // encoder2 switch is pressed
		//sprintf(line2,"Encoder 2 CKWSE ");
		//OPTREX_lcd_display(line1,line2);
		}
	 else if (encoder_status == 2){
		PORTB &= ~0x02;	   // encoder2 switch is not pressed
		//sprintf(line2,"Encoder 2 CCKWSE");
		//OPTREX_lcd_display(line1,line2);
		}		
	encoder_status = 0;
	return encoder_status;
}	
/*************************************************************/
unsigned char audio_update(unsigned char audio_status)
{
 if (encoder_action1 != 0){
 	display = 1;
 	if (encoder_action1 == 1){
	   if (audio_status == Audio_Status_Max)
	   	  audio_status = Audio_Status_Min;	// return to D1
	   else
	   	  ++audio_status;	// increment audio display
		  }
	else if (encoder_action1 == 2){
		if (audio_status == Audio_Status_Min)
		   audio_status = Audio_Status_Max; // return to D3
		else
		  --audio_status; 	 // decrement audio display
		  }
	 }
 encoder_action1 = 0;
 return audio_status;
}
/*************************************************************/
unsigned char volume_update(unsigned char volume_level)
{
 if (encoder_action2 != 0){
 	display = 2;
 	if (encoder_action2 == 1){
	   if (volume_level == Volume_Max)
	   	  volume_level = Volume_Max;	// do not allow above 30
	   else
	   	  ++volume_level;	// increment volume
		  }
	else if (encoder_action2 == 2){
		if (volume_level == Volume_Min)
		   volume_level = Volume_Min; // do not allow below 0
		else
		  --volume_level; 	 // decrement volume
		  }
 }
 encoder_action2 = 0;
 return volume_level;
}
/*************************************************************/
void update_display(unsigned char audio_status, unsigned char volume_level)
{
 if (display != 0){
 	if (display == 1){
	   switch(audio_status){
	   	case 0:
		 	  *(line2 + Audio_Offset) = 0x31;
			  break;
		case 1:
			  *(line2 + Audio_Offset) = 0x32;
			  break;
		case 2:
			  *(line2 + Audio_Offset) = 0x33;
			  break;
		default:
			  *(line2 + Audio_Offset) = 0x34;
			  }
		}
	if (display == 2){
		*(line2 + Volume_Offset) = 0x20;
		*(line2 + Volume_Offset + 1) = 0x20;
		*(line2 + Volume_Offset + 2) = 0x20;
		*(line2 + Volume_Offset - 1) = 0x20;
		switch(volume_level){
	   	case 0:
		 	  *(line2 + Volume_Offset - 1) = 0x4D;
		   	  *(line2 + Volume_Offset) = 0x75;
		   	  *(line2 + Volume_Offset + 1) = 0x74;
		   	  *(line2 + Volume_Offset + 2) = 0x65;
		   	  break;
		case 1:
			  *(line2 + Volume_Offset) = 0x31;
			  break;
		case 2:
			  *(line2 + Volume_Offset) = 0x32;
			  break;
		case 3:
		 	  *(line2 + Volume_Offset) = 0x33;
			  break;
		case 4:
			  *(line2 + Volume_Offset) = 0x34;
			  break;
		case 5:
			  *(line2 + Volume_Offset) = 0x35;
			  break;
		case 6:
		 	  *(line2 + Volume_Offset) = 0x36;
			  break;
		case 7:
			  *(line2 + Volume_Offset) = 0x37;
			  break;
		case 8:
			  *(line2 + Volume_Offset) = 0x38;
			  break;
		case 9:
		 	  *(line2 + Volume_Offset) = 0x39;
			  break;
		case 10:
			  *(line2 + Volume_Offset) = 0x31;
			  *(line2 + Volume_Offset + 1) = 0x30;
			  break;
		case 11:
			  *(line2 + Volume_Offset) = 0x31;
			  *(line2 + Volume_Offset + 1) = 0x31;
			  break;
		case 12:
		 	  *(line2 + Volume_Offset) = 0x31;
			  *(line2 + Volume_Offset + 1) = 0x32;
			  break;
		case 13:
			  *(line2 + Volume_Offset) = 0x31;
			  *(line2 + Volume_Offset + 1) = 0x33;
			  break;
		case 14:
			  *(line2 + Volume_Offset) = 0x31;
			  *(line2 + Volume_Offset + 1) = 0x34;
			  break;
		case 15:
		 	  *(line2 + Volume_Offset) = 0x31;
			  *(line2 + Volume_Offset + 1) = 0x35;
			  break;
		case 16:
			  *(line2 + Volume_Offset) = 0x31;
			  *(line2 + Volume_Offset + 1) = 0x36;
			  break;
		case 17:
			  *(line2 + Volume_Offset) = 0x31;
			  *(line2 + Volume_Offset + 1) = 0x37;
			  break;
		case 18:
		 	  *(line2 + Volume_Offset) = 0x31;
			  *(line2 + Volume_Offset + 1) = 0x38;
			  break;
		case 19:
			  *(line2 + Volume_Offset) = 0x31;
			  *(line2 + Volume_Offset + 1) = 0x39;
			  break;
		case 20:
			  *(line2 + Volume_Offset) = 0x32;
			  *(line2 + Volume_Offset + 1) = 0x30;
			  break;
		case 21:
		 	  *(line2 + Volume_Offset) = 0x32;
			  *(line2 + Volume_Offset + 1) = 0x31;
			  break;
		case 22:
			  *(line2 + Volume_Offset) = 0x32;
			  *(line2 + Volume_Offset + 1) = 0x32;
			  break;
		case 23:
			  *(line2 + Volume_Offset) = 0x32;
			  *(line2 + Volume_Offset + 1) = 0x33;
			  break;
		case 24:
		 	  *(line2 + Volume_Offset) = 0x32;
			  *(line2 + Volume_Offset + 1) = 0x34;
			  break;
		case 25:
			  *(line2 + Volume_Offset) = 0x32;
			  *(line2 + Volume_Offset + 1) = 0x35;
			  break;
		case 26:
			  *(line2 + Volume_Offset) = 0x32;
			  *(line2 + Volume_Offset + 1) = 0x36;
			  break;
		case 27:
		 	  *(line2 + Volume_Offset) = 0x32;
			  *(line2 + Volume_Offset + 1) = 0x37;
			  break;
		case 28:
			  *(line2 + Volume_Offset) = 0x32;
			  *(line2 + Volume_Offset + 1) = 0x38;
			  break;
		case 29:
			  *(line2 + Volume_Offset) = 0x32;
			  *(line2 + Volume_Offset + 1) = 0x39;
			  break;
		case 30:
		 	  *(line2 + Volume_Offset) = 0x33;
			  *(line2 + Volume_Offset + 1) = 0x30;
			  break;
		case 31:
			  *(line2 + Volume_Offset) = 0x33;
			  *(line2 + Volume_Offset + 1) = 0x31;
			  break;
		case 32:
			  *(line2 + Volume_Offset) = 0x33;
			  *(line2 + Volume_Offset + 1) = 0x32;
			  break;
		case 33:
		 	  *(line2 + Volume_Offset) = 0x33;
			  *(line2 + Volume_Offset + 1) = 0x33;
			  break;
		case 34:
			  *(line2 + Volume_Offset) = 0x33;
			  *(line2 + Volume_Offset + 1) = 0x34;
			  break;
		case 35:
			  *(line2 + Volume_Offset) = 0x33;
			  *(line2 + Volume_Offset + 1) = 0x35;
			  break;
		case 36:
		 	  *(line2 + Volume_Offset) = 0x33;
			  *(line2 + Volume_Offset + 1) = 0x36;
			  break;
		case 37:
			  *(line2 + Volume_Offset) = 0x33;
			  *(line2 + Volume_Offset + 1) = 0x37;
			  break;
		case 38:
			  *(line2 + Volume_Offset) = 0x33;
			  *(line2 + Volume_Offset + 1) = 0x38;
			  break;
		case 39:
		 	  *(line2 + Volume_Offset) = 0x33;
			  *(line2 + Volume_Offset + 1) = 0x39;
			  break;
		case 40:
			  *(line2 + Volume_Offset) = 0x34;
			  *(line2 + Volume_Offset + 1) = 0x30;
			  break;
		case 41:
			  *(line2 + Volume_Offset) = 0x34;
			  *(line2 + Volume_Offset + 1) = 0x31;
			  break;
		case 42:
		 	  *(line2 + Volume_Offset) = 0x34;
			  *(line2 + Volume_Offset + 1) = 0x32;
			  break;
		case 43:
			  *(line2 + Volume_Offset) = 0x34;
			  *(line2 + Volume_Offset + 1) = 0x33;
			  break;
		case 44:
			  *(line2 + Volume_Offset) = 0x34;
			  *(line2 + Volume_Offset + 1) = 0x34;
			  break;
		case 45:
		 	  *(line2 + Volume_Offset) = 0x34;
			  *(line2 + Volume_Offset + 1) = 0x35;
			  break;
		case 46:
			  *(line2 + Volume_Offset) = 0x34;
			  *(line2 + Volume_Offset + 1) = 0x36;
			  break;
		case 47:
			  *(line2 + Volume_Offset) = 0x34;
			  *(line2 + Volume_Offset + 1) = 0x37;
			  break;
		case 48:
		 	  *(line2 + Volume_Offset) = 0x34;
			  *(line2 + Volume_Offset + 1) = 0x38;
			  break;
		case 49:
			  *(line2 + Volume_Offset) = 0x34;
			  *(line2 + Volume_Offset + 1) = 0x39;
			  break;
		case 50:
			  *(line2 + Volume_Offset) = 0x35;
			  *(line2 + Volume_Offset + 1) = 0x30;
			  break;
		case 51:
		 	  *(line2 + Volume_Offset) = 0x35;
			  *(line2 + Volume_Offset + 1) = 0x31;
			  break;
		case 52:
			  *(line2 + Volume_Offset) = 0x35;
			  *(line2 + Volume_Offset + 1) = 0x32;
			  break;
		case 53:
			  *(line2 + Volume_Offset) = 0x35;
			  *(line2 + Volume_Offset + 1) = 0x33;
			  break;
		case 54:
		 	  *(line2 + Volume_Offset) = 0x35;
			  *(line2 + Volume_Offset + 1) = 0x34;
			  break;
		case 55:
			  *(line2 + Volume_Offset) = 0x35;
			  *(line2 + Volume_Offset + 1) = 0x35;
			  break;
		case 56:
			  *(line2 + Volume_Offset) = 0x35;
			  *(line2 + Volume_Offset + 1) = 0x36;
			  break;
		case 57:
		 	  *(line2 + Volume_Offset) = 0x35;
			  *(line2 + Volume_Offset + 1) = 0x37;
			  break;
		case 58:
			  *(line2 + Volume_Offset) = 0x35;
			  *(line2 + Volume_Offset + 1) = 0x38;
			  break;
		case 59:
			  *(line2 + Volume_Offset) = 0x35;
			  *(line2 + Volume_Offset + 1) = 0x39;
			  break;
		case 60:
		 	  *(line2 + Volume_Offset) = 0x36;
			  *(line2 + Volume_Offset + 1) = 0x30;
			  break;
		case 61:
			  *(line2 + Volume_Offset) = 0x36;
			  *(line2 + Volume_Offset + 1) = 0x31;
			  break;
		case 62:
			  *(line2 + Volume_Offset) = 0x36;
			  *(line2 + Volume_Offset + 1) = 0x32;
			  break;
		case 63:
		 	  *(line2 + Volume_Offset) = 0x36;
			  *(line2 + Volume_Offset + 1) = 0x33;
			  break;
		case 64:
			  *(line2 + Volume_Offset) = 0x36;
			  *(line2 + Volume_Offset + 1) = 0x34;
			  break;
		case 65:
			  *(line2 + Volume_Offset) = 0x36;
			  *(line2 + Volume_Offset + 1) = 0x35;
			  break;
		case 66:
		 	  *(line2 + Volume_Offset) = 0x36;
			  *(line2 + Volume_Offset + 1) = 0x36;
			  break;
		case 67:
			  *(line2 + Volume_Offset) = 0x36;
			  *(line2 + Volume_Offset + 1) = 0x37;
			  break;
		case 68:
			  *(line2 + Volume_Offset) = 0x36;
			  *(line2 + Volume_Offset + 1) = 0x38;
			  break;
		case 69:
		 	  *(line2 + Volume_Offset) = 0x36;
			  *(line2 + Volume_Offset + 1) = 0x39;
			  break;
		case 70:
			  *(line2 + Volume_Offset) = 0x37;
			  *(line2 + Volume_Offset + 1) = 0x30;
			  break;
		case 71:
			  *(line2 + Volume_Offset) = 0x37;
			  *(line2 + Volume_Offset + 1) = 0x31;
			  break;
		case 72:
		 	  *(line2 + Volume_Offset) = 0x37;
			  *(line2 + Volume_Offset + 1) = 0x32;
			  break;
		case 73:
			  *(line2 + Volume_Offset) = 0x37;
			  *(line2 + Volume_Offset + 1) = 0x33;
			  break;
		case 74:
			  *(line2 + Volume_Offset) = 0x37;
			  *(line2 + Volume_Offset + 1) = 0x34;
			  break;
		case 75:
		 	  *(line2 + Volume_Offset) = 0x37;
			  *(line2 + Volume_Offset + 1) = 0x35;
			  break;
		case 76:
			  *(line2 + Volume_Offset) = 0x37;
			  *(line2 + Volume_Offset + 1) = 0x36;
			  break;
		case 77:
			  *(line2 + Volume_Offset) = 0x37;
			  *(line2 + Volume_Offset + 1) = 0x37;
			  break;
		case 78:
		 	  *(line2 + Volume_Offset) = 0x37;
			  *(line2 + Volume_Offset + 1) = 0x38;
			  break;
		case 79:
			  *(line2 + Volume_Offset) = 0x37;
			  *(line2 + Volume_Offset + 1) = 0x39;
			  break;
		case 80:
			  *(line2 + Volume_Offset) = 0x38;
			  *(line2 + Volume_Offset + 1) = 0x30;
			  break;
		case 81:
		 	  *(line2 + Volume_Offset) = 0x38;
			  *(line2 + Volume_Offset + 1) = 0x31;
			  break;
		case 82:
			  *(line2 + Volume_Offset) = 0x38;
			  *(line2 + Volume_Offset + 1) = 0x32;
			  break;
		case 83:
			  *(line2 + Volume_Offset) = 0x38;
			  *(line2 + Volume_Offset + 1) = 0x33;
			  break;
		case 84:
		 	  *(line2 + Volume_Offset) = 0x38;
			  *(line2 + Volume_Offset + 1) = 0x34;
			  break;
		case 85:
			  *(line2 + Volume_Offset) = 0x38;
			  *(line2 + Volume_Offset + 1) = 0x35;
			  break;
		case 86:
			  *(line2 + Volume_Offset) = 0x38;
			  *(line2 + Volume_Offset + 1) = 0x36;
			  break;
		case 87:
		 	  *(line2 + Volume_Offset) = 0x38;
			  *(line2 + Volume_Offset + 1) = 0x37;
			  break;
		case 88:
			  *(line2 + Volume_Offset) = 0x38;
			  *(line2 + Volume_Offset + 1) = 0x38;
			  break;
		case 89:
			  *(line2 + Volume_Offset) = 0x38;
			  *(line2 + Volume_Offset + 1) = 0x39;
			  break;
		case 90:
		 	  *(line2 + Volume_Offset) = 0x39;
			  *(line2 + Volume_Offset + 1) = 0x30;
			  break;
		case 91:
			  *(line2 + Volume_Offset) = 0x39;
			  *(line2 + Volume_Offset + 1) = 0x31;
			  break;
		case 92:
			  *(line2 + Volume_Offset) = 0x39;
			  *(line2 + Volume_Offset + 1) = 0x32;
			  break;
		case 93:
		 	  *(line2 + Volume_Offset) = 0x39;
			  *(line2 + Volume_Offset + 1) = 0x33;
			  break;
		case 94:
			  *(line2 + Volume_Offset) = 0x39;
			  *(line2 + Volume_Offset + 1) = 0x34;
			  break;
		case 95:
			  *(line2 + Volume_Offset) = 0x39;
			  *(line2 + Volume_Offset + 1) = 0x35;
			  break;
		case 96:
		 	  *(line2 + Volume_Offset) = 0x39;
			  *(line2 + Volume_Offset + 1) = 0x36;
			  break;
		case 97:
			  *(line2 + Volume_Offset) = 0x39;
			  *(line2 + Volume_Offset + 1) = 0x37;
			  break;
		case 98:
			  *(line2 + Volume_Offset) = 0x39;
			  *(line2 + Volume_Offset + 1) = 0x38;
			  break;
		case 99:
		 	  *(line2 + Volume_Offset) = 0x39;
			  *(line2 + Volume_Offset + 1) = 0x39;
			  break;
		default:
			  *(line2 + Volume_Offset) = 0x31;
			  *(line2 + Volume_Offset + 1) = 0x30;
			  *(line2 + Volume_Offset + 2) = 0x30;
			  }
		}
	OPTREX_lcd_display(line3,line2);
	display = 0;					// lcd has been refreshed
	}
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
/************** THE MAIN PROGRAM ********************/
void main()
{
	 initialization();
	 OPTREX_lcd_display(line1,line2);
	 
	 wait_ms(500);					 // opening window delay
	 wait_ms(500);
	 		
	 //sprintf(line1,"AUDIO     VOLUME");
	 //sprintf(line2," D1         0   ");
	 line1 = av_line1; 			  // let line1 of display be Audio Volume
	 line2 = av_line2;			  // let line2 of display be D1 0
	 
	 OPTREX_lcd_display(line3,line2);
	  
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
			encoder_state1 = PROCESS_SHAFT_ENCODER1(shaft_encoder1, encoder_state1); //this routine processes the shaft encoder data
			encoder_state2 = PROCESS_SHAFT_ENCODER2(shaft_encoder2, encoder_state2); //this routine processes the shaft encoder data
			
			WDR();
			
			audio = audio_update(audio);			//this routine updates the audio input data
			volume = volume_update(volume);			//this routine updates the volume data
			update_display(audio, volume);			//this routine updates the display with the current input and volume data
						
			// this section is for the uart
			
			UART0_com_check(); 	   	   	   			//this routine restarts communication if data not received
			UART0_setup(audio, volume);				//this routine setups the data to be transmitted to DOLBY board
			UART0_transmit_counter();				//this routine spaces the data to be transmitted since it is multiple data
			//UART0_transmit(uart_tx_data);
			//UART1_transmit(encoder_action2);
			uart_data1 = UART0_receive();	  		//this routine receives the data from DOLBY board
			//UART0_receive();
			//uart_action1 = UART1_receive();
			uart_valid = UART0_translate();			//this routine translates the data from DOLBY board
			
			}
}	