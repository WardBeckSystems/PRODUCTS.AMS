#include <iom128v.h>	//The ATMEGA128 header file supplied by ICC AVR
#include <macros.h>		//The Asm-to-C header file for common functions such as NOP, WDR etc.

/*******************************************************************/
/*	These are declarations of Constants 			   			   */
/*******************************************************************/
/* number of characters per line in display 16 CHARACTERS PLUS NULL*/

#define N 	 			17	   

/* offsets used for displays */

#define Volume_Offset 		 12
#define Audio_Offset 		 2
#define Com_Offset			 7
#define Type_Offset		 	 8
#define Video_Offset	 	 10
#define Error_Offset	 	 12
#define NoLock_Offset	 	 14

/* parameters for encoders and backlight and uart */

#define Volume_Max 		   100
#define Volume_Min 		   0
#define Audio_Status_Max   3
#define Audio_Status_Min   0
#define backlight_on	   5
#define backlight_off	   5
#define SWITCH1_DEBOUNCE   255
#define SWITCH2_DEBOUNCE   255
#define ENCODER_MAX		   254
#define ENCODER_COUNTER	   20
#define FINE_THRESHOLD	   10
#define Communication_Counter 3000
#define Transmit_Counter	  500
#define Transmit_Counter1	  250
//#define Audio_Level_Offset 119
//#define Audio_Level_Step   1
#define Audio_Level_Offset 0
#define Audio_Level_Step   2.55
#define UP				   1
#define DOWN			   2

/*******************************************************************/
/*	These are declarations of Variables		   	   				   */
/*******************************************************************/
unsigned int switch1, switch2;	  	  		// these hold the status of the encoder switches
unsigned char encoder1_data, encoder2_data;	// these hold the status of all encoder I/O
unsigned char shaft_encoder1, shaft_encoder2;  // these hold the status of the encoder shaft
signed char encoder_action1, encoder_action2; // these hold the appropriate action as a result of the shaft encoder
unsigned char encoder_state1 = 0, encoder_state2_large = 0, encoder_state2_fine = 0; // these hold the state machine status of the shaft encoder
unsigned char counter = ENCODER_MAX, LARGE_change = 0, FINE_change = UP;	   	  // holds the data pertaining to the encoder counter which allows variance volume changing
unsigned char FINE_counter = 0;		 //holds the data pertaining to how many volumes made in a time frame
unsigned char BusyFlag;		   	  // holds the data pertaining to the LCD busy flag

unsigned int com_counter0, transmit_counter0;
unsigned char uart_data0, uart_tx_data0, uart_received0 = 1, no_com, uart_valid0;
unsigned char buffer_free0 = 1, uart_byte1 = 0;
unsigned char uart_data1, buffer_free1 = 0, uart_received1 = 1, uart_valid1; //buffer_free1=0 for test only
unsigned char uart_tx_data1, uart_byte2 = 0;
unsigned int com_counter1, transmit_counter1;
unsigned char audio=0, volume=30, display;
int level = 76; //159 is equivalent to volume 30 (-18dB)
unsigned char backlight=0, backlight_counter;

unsigned char analog=0, digital=1, embedded=0, release1, switch1_counter;
unsigned char mute=0, release2, switch2_counter, screen=0;

unsigned char dolbydigital, dolbye, dolbydigital_display, dolbye_display, PCM=1, NO_LOCK=1;

unsigned char data;
	 
char *line1 = "WARDBECK SYSTEMS";
char *line2 = "AMS4 DOLBY V2.00";
char *av_line1 = "AUDIO     VOLUME";
char *av_line2 = " D1    VOL= 30  ";	 
char *temp 	   = "    ";	 
char *line3    = "       PCM      ";	 //PCM or DD or Dolby E or NoLock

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
void UART1_transmit(unsigned char data);
unsigned char UART0_receive(void);
unsigned char UART1_receive(void);
void UART0_flush(void);
void UART1_flush(void);
unsigned char UART0_translate(void);
void UART0_com_check(void);
void UART0_setup(unsigned char audio_status, unsigned char volume_level);
void UART0_trasmit_counter(void);
void UART1_com_check(void);
void UART1_setup(unsigned char volume_level);
void UART1_trasmit_counter(void);

// these are the subroutines pertaining to the ENCODERS

unsigned char READ_ENCODER1(void);
unsigned char READ_ENCODER2(void);
void PROCESS_SHAFT_ENCODER1(unsigned char shaft);
void PROCESS_SHAFT_ENCODER2_FINE(unsigned char shaft);
void PROCESS_SHAFT_ENCODER2_LARGE(unsigned char shaft);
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
		   uart_received0 = 1;
		   }
		else
			dummy = UDR0;
	}
 return i;
}
/*************************************************************/
/********************* THE MAIN PROGRAM **********************/
/*************************************************************/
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
			data = UART0_receive();
			if (data == 0x50)
			   asm("jmp 0x1E000");
						
			}
}	