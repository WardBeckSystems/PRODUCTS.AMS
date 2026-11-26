//This is the first program using the ATMEL (ATMEGA128).
//The clock is 4.9152 MHz and the 2 UARTS.
//This is written in C language.

//Ams4e V2.00
//August 17, 2004

//Modified 

#include <iom128v.h>	//The ATMEGA128 header file supplied by ICC AVR
#include <macros.h>		//The Asm-to-C header file for common functions such as NOP, WDR etc.

/*******************************************************************/
/*	These are declarations of Constants 			   			   */
/*******************************************************************/
/* number of characters per line in display 16 CHARACTERS PLUS NULL*/

#define N 	 			17	   

/* offsets used for displays */

#define Volume_Offset 		 0
#define Audio_Offset 		 8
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
#define NO_ACTIVITY_THRESHOLD   16000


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

#define VOLUME_BAR					0xFF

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
unsigned char volume_check;
unsigned int activity_counter;

char op_line1[] = {chW, chA, chR, chD, chB, chE, chC, chK, SPACE , chS, chY, chS, chT, chE, chM, chS, NULL};
char op_line2[] = {SPACE, SPACE, SPACE, chA, chM, chS, NO8, SPACE, chV, DOT , NO2, NO0, NO0, SPACE, SPACE, SPACE, NULL};
char line1[] =    {chA, chu, chd, chi, cho, SPACE, SPACE, SPACE, SPACE , SPACE, chV, cho, chl, chu, chm, che, NULL};
char line2[] =    {SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, chD, NO1, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, NULL};
char temp[] =     {SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, NULL};
char line3[] =    {SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, chP, chC, chM, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, NULL};
char line4[] =    {SPACE, SPACE, SPACE, SPACE, SPACE, chV, cho, chl, chu, chm, che, SPACE, SPACE, SPACE, SPACE, SPACE, NULL};
char line5[] =    {VOLUME_BAR, VOLUME_BAR, VOLUME_BAR, VOLUME_BAR, VOLUME_BAR, VOLUME_BAR, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, NULL};

//char *av_line1 = "AUDIO     VOLUME";
//char *av_line2 = " D1    VOL= 30  ";	 
//char *temp 	   = "    ";	 
//char *line3    = "       PCM      ";	 //PCM or DD or Dolby E or NoLock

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
void activity_monitor(void);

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
/*	This is for the UART0					*/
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
/***************************************************************/
void UART0_flush(void)
{
	 unsigned char dummy;
	 
	 /* if data is available in the receiver buffer empty it */
	 
	 while ((UCSR0A & 0x80) == 0) dummy = UDR0;		//RXC0 is bit 7
	 	 
}
/***************************************************************/
unsigned char UART0_translate(void)
{
 int i;
 unsigned char uartvalid;
 
 if (uart_received0 == 1){
 	//*(line2 + Com_Offset) = 0x43;	// if com is occurring place a C
	//*(line2 + Com_Offset + 1) = 0x20;	// if com is occurring place a <sp>
	uartvalid = 1;					// data received is valid
	uart_received0 = 0;				// reset uart received flag
    com_counter0 = 0;				// reset the no com counter
	   
 	//if ((uart_data0 & 0x01) == 1){

	for (i=0;i<N;i++)
		*(line3 + i) = 0x20;			//clear line3

		PCM = 1;  	   					//in preparation for changing data
		
	switch(uart_data0 & 0x70){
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
		  if ((uart_data0 & 0x01) == 0){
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
	switch(uart_data0 & 0x0E){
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
 if (uart_valid0 == 0){
 	if (com_counter0 != Communication_Counter)
	   ++com_counter0;
	else{
	   com_counter0 = 0;	   //start the com counter
	   buffer_free0 = 1;	   // resend data
	   uart_valid0 = 1;
	   uart_byte1 = 0;
	   UART0_setup(audio, volume);
	   uart_valid0 = 0;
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
 if (buffer_free0 == 0){
 	if (transmit_counter0 != Transmit_Counter)
	   ++transmit_counter0;
	else{
	   transmit_counter0 = 0;	   //start the transmit counter
	   uart_received0 = 0;		   //reset uart received flag
	   UART0_transmit(uart_tx_data0);
		  }
	}
} 
/***************************************************************/
void UART0_setup(unsigned char audio_status, unsigned char volume_level)
{
 if (uart_byte1 == 0 && buffer_free0 == 1 && uart_valid0 == 1){
 	uart_tx_data0 = 0;			//reset uart data
	uart_tx_data0 = uart_tx_data0 | audio_status;		  //audio data in the first byte
	if (digital == 1)
	   uart_tx_data0 |= 0x10;	//set bit 4
	if (embedded == 1)
	   uart_tx_data0 |= 0x30;	//set bit 4 and 5
	 uart_tx_data0 |= 0xC0;		//set bit 6 and 7 for framing
	 buffer_free0 = 0;			//new data ready for transmission
	 uart_byte1 = 1;			//first byte is now ready for transmission
	 	
	 }
 else if (uart_byte1 == 1 && buffer_free0 == 1 && uart_valid0== 1){
 	 uart_tx_data0 = 0;	  	 	 //reset uart data
	 uart_tx_data0 = uart_tx_data0 | volume_level;	//volume data in the second byte
	 buffer_free0 = 0;			 //new data ready for transmission
	 uart_byte1 = 0;			 //second byteis now ready for transmission
	 	
	 }
}
/******** THIS IS THE END OF THE UART0 SUBROUTINES ***************/


/*****************************************************************/
/*	This is for the UART1					 */
/*****************************************************************/
void UART1_transmit(unsigned char data)
{
	 //if (data != 0){
	 /* wait for empty transmit buffer */
	 if (buffer_free1 == 0){	// then data has been refreshed
		if ((UCSR1A & 0x20) != 0){	  //UDRE1 is bit 5
	       /* Put data into buffer and send it*/
		   UDR1 = data;
		   buffer_free1 = 1; //data has been transmitted
		   }
	}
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
		   uart_received1 = 1;
		   }
		else
			dummy = UDR1;
	}
 return i;
}
/**************************************************************/
void UART1_flush(void)
{
	 unsigned char dummy;
	 
	 /* if data is available in the receiver buffer empty it */
	 
	 while ((UCSR1A & 0x80) == 0) dummy = UDR1;		//RXC1 is bit 7
	 
}
/***************************************************************/
void UART1_transmit_counter(void)
{
 if (buffer_free1 == 0){
 	if (transmit_counter1 != Transmit_Counter1)
	   ++transmit_counter1;
	else{
	   transmit_counter1 = 0;	   //start the transmit counter
	   uart_received1 = 0;		   //reset uart received flag
	   UART1_transmit(uart_tx_data1);
	   
	   buffer_free1 = 1;	   // resend data
	   uart_valid1 = 1;
	   UART1_setup(level);
	  }
	}
} 
/***************************************************************/
void UART1_setup(unsigned char volume_level)
{
 if (uart_byte2 == 0 && buffer_free1 == 1 && uart_valid1 == 1){
 	uart_tx_data1 = 0;				 	  	 //reset uart data
	uart_tx_data1 = uart_tx_data1 | 0xFF;    //framing byte is the first byte
	 buffer_free1 = 0;			  			 //new data ready for transmission
	 uart_byte2 = 1;						 //first byte is now ready for transmission
	 }
 else if (uart_byte2 == 1 && buffer_free1 == 1 && uart_valid1 == 1){
 	 uart_tx_data1 = 0;	  	 	 		    //reset uart data
	 uart_tx_data1 = uart_tx_data1 | 0x05;	//address byte is the second byte
	 buffer_free1 = 0;			   	 		//new data ready for transmission
	 uart_byte2 = 2;			 			//second byte is now ready for transmission
	 }
 else if (uart_byte2 == 2 && buffer_free1 == 1 && uart_valid1 == 1){
 	 uart_tx_data1 = 0;	  	 	 		    //reset uart data
	 uart_tx_data1 = uart_tx_data1 | 0x00;	//command byte is the third byte
	 buffer_free1 = 0;			   	 		//new data ready for transmission
	 uart_byte2 = 3;			 			//third byte is now ready for transmission
	 }
 else if (uart_byte2 == 3 && buffer_free1 == 1 && uart_valid1 == 1){
 	 uart_tx_data1 = 0;	  	 	 		  	 //reset uart data
	 uart_tx_data1 = uart_tx_data1 | 0x01;	 //response byte in the fourth byte
	 buffer_free1 = 0;			   	 		 //new data ready for transmission
	 uart_byte2 = 4;			 			 //fourth byte is now ready for transmission
	 }
 else if (uart_byte2 == 4 && buffer_free1 == 1 && uart_valid1 == 1){
 	 uart_tx_data1 = 0;	  	 	 		  	 //reset uart data
	 uart_tx_data1 = uart_tx_data1 | volume_level;	 //data byte in the fifth byte
	 buffer_free1 = 0;			   	 		 //new data ready for transmission
	 uart_byte2 = 5;			 			 //fifth byte is now ready for transmission
	 }
else if (uart_byte2 == 5 && buffer_free1 == 1 && uart_valid1 == 1){
 	 uart_tx_data1 = 0;	  	 	 		  	 //reset uart data
	 uart_tx_data1 = uart_tx_data1 | 0xAA;	 //termination byte in the sixth byte
	 buffer_free1 = 0;			   	 		 //new data ready for transmission
	 uart_byte2 = 0;			 			 //sixth byte is now ready for transmission
	 }
}
		  	
/***************************************************************/
void UART1_com_check(void)
{
 if (uart_valid1 == 0){
 	if (com_counter1 != Communication_Counter)
	   ++com_counter1;
	else{
	   com_counter1 = 0;	   //start the com counter
	   //buffer_free1 = 1;	   // resend data
	   //uart_valid1 = 1;
	   //uart_byte1 = 0;
	   //UART1_setup(volume);
	   //uart_valid1 = 0;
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
/******** THIS IS THE END OF THE UART1 SUBROUTINES **************/


/****************************************************************/
/*	This is the section for the SHAFT Encoder 1		*/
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
		
		   	 *(line2 + Volume_Offset) = chM;
		   	 *(line2 + Volume_Offset + 1) = chu;
		   	 *(line2 + Volume_Offset + 2) = cht;
		   	 *(line2 + Volume_Offset + 3) = che;
		   	 mute = 1;
			 OPTREX_lcd_display(line3,line2);
			 screen = 0;
			 }
			else{
		   	 *(line2 + Volume_Offset) = *temp;
		   	 *(line2 + Volume_Offset + 1) = *(temp + 1);
		   	 *(line2 + Volume_Offset + 2) = *(temp + 2);
		   	 *(line2 + Volume_Offset + 3) = *(temp + 3);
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
/* This routine is used for fine volume changes +/-1 per       */
/* 360 degree rotation.  Once the volume changes are more than */
/* a THRESHOLD in a time frame than it will assume that the    */
/* user wish to for a large volume change, up to +/- 4.		   */
/* ENCODER_COUNTER is the time frame threshold.				   */
/* FINE_THRESHOLD is the value change threshold.			   */
/* counter increments if in a static state.					   */
/* FINE_counter increments after every volume change.		   */
/***************************************************************/

void PROCESS_SHAFT_ENCODER2_FINE(unsigned char shaft)
{
	if ((counter >= ENCODER_COUNTER) && (LARGE_change == 1)){
	// i is the state machine status
	 FINE_change = DOWN;		  	//fine volume change is enabled
	 LARGE_change = 0;		  		//large volume change is disabled
	 encoder_state2_fine = encoder_state2_large; //transfer over the encoder state 
	 }
	 
	else if ((counter >= ENCODER_COUNTER) && (FINE_change != 0)){
	 switch (encoder_state2_fine+shaft){
	 case 0:
	 	  encoder_state2_fine = 0;
		  if (counter < ENCODER_MAX)		//if counter is hits ceiling do nothing
		   	 ++counter;						//increment counter
		  break;
	 case 1:
	 	  encoder_state2_fine = 20;
		  break;
	 case 2:
	 	  encoder_state2_fine = 8;
		  encoder_action2 = 1;
		  //counter = 0;
		  FINE_change = UP;
		  ++FINE_counter;
		  if (FINE_counter > FINE_THRESHOLD)
		  	 counter = 0; 
		  break;
	 case 3:
	 	  encoder_state2_fine = 0;
		  break;


	 case 4:
	 	  encoder_state2_fine = 0;
		  //encoder_action2 = 1;
		  break;
	 case 5:
	 	  encoder_state2_fine = 4;
		  if (counter < ENCODER_MAX)		//if counter is hits ceiling do nothing
		   	 ++counter;						//increment counter
		  break;
	 case 6:
	 	  encoder_state2_fine = 4;
		  break;
	 case 7:
	 	  encoder_state2_fine = 28;
		  break;


	 case 8:
	 	  encoder_state2_fine = 16;
		  break;
	 case 9:
	 	  encoder_state2_fine = 8;
		  break;
	 case 10:
	 	  encoder_state2_fine = 8;
		  if (counter < ENCODER_MAX)		//if counter is hits ceiling do nothing
		   	 ++counter;						//increment counter
		  break;
	 case 11:
	 	  encoder_state2_fine = 12;
		  //encoder_action2 = 1;
		  break;


	 case 12:
	 	  encoder_state2_fine = 12;
		  break;
	 case 13:
	 	  encoder_state2_fine = 4;
		  //encoder_action2 = 1;
		  break;
	 case 14:
	 	  encoder_state2_fine = 24;
		  break;
	 case 15:
	 	  encoder_state2_fine = 12;
		  if (counter < ENCODER_MAX)		//if counter is hits ceiling do nothing
		   	 ++counter;						//increment counter
		  break;


	 case 16:
	 	  encoder_state2_fine = 16;
		  break;
	 case 17:
	 	  encoder_state2_fine = 20;
		  encoder_action2 = 2;
		  //counter = 0;
		  FINE_change = DOWN;
		  ++FINE_counter;
		  if (FINE_counter > FINE_THRESHOLD)
		  	 counter = 0; 
		  break;
	 case 18:
	 	  encoder_state2_fine = 8;
		  break;
	 case 19:
	 	  encoder_state2_fine = 16;
		  break;


	 case 20:
	 	  encoder_state2_fine = 0;
		  break;
	 case 21:
	 	  encoder_state2_fine = 20;
		  if (counter < ENCODER_MAX)		//if counter is hits ceiling do nothing
		   	 ++counter;						//increment counter
		  break;
	 case 22:
	 	  encoder_state2_fine = 20;
		  break;
	 case 23:
	 	  encoder_state2_fine = 28;
		  //encoder_action2 = 2;
		  break;


	 case 24:
	 	  encoder_state2_fine = 16;
		  //encoder_action2 = 2;
		  break;
	 case 25:
	 	  encoder_state2_fine = 24;
		  break;
	 case 26:
	 	  encoder_state2_fine = 24;
		  if (counter < ENCODER_MAX)		//if counter is hits ceiling do nothing
		   	 ++counter;						//increment counter
		  break;
	 case 27:
	 	  encoder_state2_fine = 12;
		  break;


	 case 28:
	 	  encoder_state2_fine = 28;
		  break;
	 case 29:
	 	  encoder_state2_fine = 4;
		  break;
	 case 30:
	 	  encoder_state2_fine = 24;
		  //encoder_action2 = 2;
		  break;
	 default:
	 	  encoder_state2_fine = 28;
		  if (counter < ENCODER_MAX)		//if counter is hits ceiling do nothing
		   	 ++counter;						//increment counter
		  }
	}
}
/***************************************************************/
/* This routine is used for large volume changes of +/-4 per   */
/* 360 degrees. If no volume changes occur in time frame, it   */
/* is assumed that the user plan for fine volume change. 	   */
/* ENCODER_COUNTER is the time frame threshold.				   */
/* counter increments every time held in a static state.	   */
/***************************************************************/
void PROCESS_SHAFT_ENCODER2_LARGE(unsigned char shaft)
{
	 if ((counter < ENCODER_COUNTER) && (FINE_change != 0) && (FINE_counter > FINE_THRESHOLD)){
	// i is the state machine status
	   LARGE_change = 1;		  //large volume change is enbled
	   if (FINE_change == DOWN){
	      encoder_state2_large = 0; //0
		  FINE_change = 0;		  //fine volume change is disabled
		  FINE_counter = 0;
	 	  shaft = 0;
		  }
	   else{
	   	  encoder_state2_large = 16; //16
		  FINE_change = 0;	   	  //fine volume change is disabled
		  FINE_counter = 0;
		  shaft = 0;
		  }
	}
	if ((counter < ENCODER_COUNTER) && (LARGE_change == 1)){
		   
	// i is the state machine status
	 
	 switch (encoder_state2_large+shaft){
	 case 0:
	 	  encoder_state2_large = 0;
		  if (counter < ENCODER_MAX)		//if counter is hits ceiling do nothing
		   	 ++counter;						//increment counter
		  break;
	 case 1:
	 	  encoder_state2_large = 20;
		  break;
	 case 2:
	 	  encoder_state2_large = 8;
		  encoder_action2 = 1;
		  counter = 0;	  	  				//user has used encoder reset counter for large change
		  break;
	 case 3:
	 	  encoder_state2_large = 0;
		  if (counter < ENCODER_MAX)		//if counter is hits ceiling do nothing
		   	 ++counter;						//increment counter
		  break;


	 case 4:
	 	  encoder_state2_large = 0;
		  encoder_action2 = 1;
		  counter = 0;	  	  				//user has used encoder reset counter for large change
		  break;
	 case 5:
	 	  encoder_state2_large = 4;
		  if (counter < ENCODER_MAX)		//if counter is hits ceiling do nothing
		   	 ++counter;						//increment counter
		  break;
	 case 6:
	 	  encoder_state2_large = 4;
		  if (counter < ENCODER_MAX)		//if counter is hits ceiling do nothing
		   	 ++counter;						//increment counter
		  break;
	 case 7:
	 	  encoder_state2_large = 28;
		  break;


	 case 8:
	 	  encoder_state2_large = 16;
		  break;
	 case 9:
	 	  encoder_state2_large = 8;
		  if (counter < ENCODER_MAX)		//if counter is hits ceiling do nothing
		   	 ++counter;						//increment counter
		  break;
	 case 10:
	 	  encoder_state2_large = 8;
		  if (counter < ENCODER_MAX)		//if counter is hits ceiling do nothing
		   	 ++counter;						//increment counter
		  break;
	 case 11:
	 	  encoder_state2_large = 12;
		  encoder_action2 = 1;
		  counter = 0;	  	  				//user has used encoder reset counter for large change
		  break;


	 case 12:
	 	  encoder_state2_large = 12;
		  if (counter < ENCODER_MAX)		//if counter is hits ceiling do nothing
		   	 ++counter;						//increment counter
		  break;
	 case 13:
	 	  encoder_state2_large = 4;
		  encoder_action2 = 1;
		  counter = 0;	  	  				//user has used encoder reset counter for large change
		  break;
	 case 14:
	 	  encoder_state2_large = 24;
		  break;
	 case 15:
	 	  encoder_state2_large = 12;
		  if (counter < ENCODER_MAX)		//if counter is hits ceiling do nothing
		   	 ++counter;						//increment counter
		  break;


	 case 16:
	 	  encoder_state2_large = 16;
		  if (counter < ENCODER_MAX)		//if counter is hits ceiling do nothing
		   	 ++counter;						//increment counter
		  break;
	 case 17:
	 	  encoder_state2_large = 20;
		  encoder_action2 = 2;
		  counter = 0;	  	  				//user has used encoder reset counter for large change
		  break;
	 case 18:
	 	  encoder_state2_large = 8;
		  break;
	 case 19:
	 	  encoder_state2_large = 16;
		  if (counter < ENCODER_MAX)		//if counter is hits ceiling do nothing
		   	 ++counter;						//increment counter
		  break;


	 case 20:
	 	  encoder_state2_large = 0;
		  break;
	 case 21:
	 	  encoder_state2_large = 20;
		  if (counter < ENCODER_MAX)		//if counter is hits ceiling do nothing
		   	 ++counter;						//increment counter
		  break;
	 case 22:
	 	  encoder_state2_large = 20;
		  if (counter < ENCODER_MAX)		//if counter is hits ceiling do nothing
		   	 ++counter;						//increment counter
		  break;
	 case 23:
	 	  encoder_state2_large = 28;
		  encoder_action2 = 2;
		  counter = 0;	  	  				//user has used encoder reset counter for large change
		  break;


	 case 24:
	 	  encoder_state2_large = 16;
		  encoder_action2 = 2;
		  counter = 0;	  	  				//user has used encoder reset counter for large change
		  break;
	 case 25:
	 	  encoder_state2_large = 24;
		  if (counter < ENCODER_MAX)		//if counter is hits ceiling do nothing
		   	 ++counter;						//increment counter
		  break;
	 case 26:
	 	  encoder_state2_large = 24;
		  if (counter < ENCODER_MAX)		//if counter is hits ceiling do nothing
		   	 ++counter;						//increment counter
		  break;
	 case 27:
	 	  encoder_state2_large = 12;
		  break;


	 case 28:
	 	  encoder_state2_large = 28;
		  if (counter < ENCODER_MAX)		//if counter is hits ceiling do nothing
		   	 ++counter;						//increment counter
		  break;
	 case 29:
	 	  encoder_state2_large = 4;
		  break;
	 case 30:
	 	  encoder_state2_large = 24;
		  encoder_action2 = 2;
		  counter = 0;	  	  				//user has used encoder reset counter for large change
		  break;
	 default:
	 	  encoder_state2_large = 28;
		  if (counter < ENCODER_MAX)		//if counter is hits ceiling do nothing
		   	 ++counter;						//increment counter
		  }
	}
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
/*** THIS IS THE END OF THE SHAFT ENCODER 2 SUBROUTINES ******/

/*************************************************************/
/*	This is section is for AMS4E specific subroutines    */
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
	volume_check = 1;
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
		 	  *(line2 + Audio_Offset) = NO1;
			  break;
		case 1:
			  *(line2 + Audio_Offset) = NO2;
			  break;
		case 2:
			  *(line2 + Audio_Offset) = NO3;
			  break;
		default:
			  *(line2 + Audio_Offset) = NO4;
			  }
		}
	if (display == 2){
		*(line5 + Volume_Offset) = SPACE;
		*(line5 + Volume_Offset + 1) = SPACE;
		*(line5 + Volume_Offset + 2) = SPACE;
		*(line5 + Volume_Offset + 3) = SPACE;
		*(line5 + Volume_Offset + 4) = SPACE;
		*(line5 + Volume_Offset + 5) = SPACE;
		*(line5 + Volume_Offset + 6) = SPACE;
		*(line5 + Volume_Offset + 7) = SPACE;
		*(line5 + Volume_Offset + 8) = SPACE;
		*(line5 + Volume_Offset + 9) = SPACE;
		*(line5 + Volume_Offset + 10) = SPACE;
		*(line5 + Volume_Offset + 11) = SPACE;
		*(line5 + Volume_Offset + 12) = SPACE;
		*(line5 + Volume_Offset + 13) = SPACE;
		*(line5 + Volume_Offset + 14) = SPACE;
		*(line5 + Volume_Offset + 15) = SPACE;
		switch(volume_level){
	   	case 0:
		 	  *(line5 + Volume_Offset + 7) = chM;
		   	  *(line5 + Volume_Offset + 8) = chu;
		   	  *(line5 + Volume_Offset + 9) = cht;
		   	  *(line5 + Volume_Offset + 10) = che;
			  level = 0;			  //mute level for DSP
			  break;
		case 1:
			  //*(line5 + Volume_Offset) = 0x31;
			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
			  break;
		case 2:
			  //*(line5 + Volume_Offset) = 0x32;
			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
			  break;
		case 3:
		 	  //*(line5 + Volume_Offset) = 0x33;
			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
			  break;
		case 4:
			  //*(line5 + Volume_Offset) = 0x34;
			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
			  break;
		case 5:
			  //*(line5 + Volume_Offset) = 0x35;
			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
			  break;
		case 6:
		 	  //*(line5 + Volume_Offset) = 0x36;
			  *(line5 + Volume_Offset) = VOLUME_BAR;
			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
			  break;
		case 7:
			  //*(line5 + Volume_Offset) = 0x37;
			  *(line5 + Volume_Offset) = VOLUME_BAR;
			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
			  break;
		case 8:
			  //*(line5 + Volume_Offset) = 0x38;
			  *(line5 + Volume_Offset) = VOLUME_BAR;
			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
			  break;
		case 9:
		 	  //*(line5 + Volume_Offset) = 0x39;
			  *(line5 + Volume_Offset) = VOLUME_BAR;
			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
			  break;
		case 10:
			  //*(line5 + Volume_Offset) = 0x31;
			  //*(line5 + Volume_Offset + 1) = 0x30;
			  *(line5 + Volume_Offset) = VOLUME_BAR;
			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
			  break;
		case 11:
			  //*(line5 + Volume_Offset) = 0x31;
			  //*(line5 + Volume_Offset + 1) = 0x31;
			  *(line5 + Volume_Offset) = VOLUME_BAR;
			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
			  break;
		case 12:
		 	  //*(line5 + Volume_Offset) = 0x31;
			  //*(line5 + Volume_Offset + 1) = 0x32;
			  *(line5 + Volume_Offset) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR;
			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
			  break;
		case 13:
			  //*(line5 + Volume_Offset) = 0x31;
			  //*(line5 + Volume_Offset + 1) = 0x33;
			  *(line5 + Volume_Offset) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR;
			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
			  break;
		case 14:
			  //*(line5 + Volume_Offset) = 0x31;
			  //*(line5 + Volume_Offset + 1) = 0x34;
			  *(line5 + Volume_Offset) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR;
			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
			  break;
		case 15:
		 	  //*(line5 + Volume_Offset) = 0x31;
			  //*(line5 + Volume_Offset + 1) = 0x35;
			  *(line5 + Volume_Offset) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR;
			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
			  break;
		case 16:
			  //*(line5 + Volume_Offset) = 0x31;
			  //*(line5 + Volume_Offset + 1) = 0x36;
			  *(line5 + Volume_Offset) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR;
			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
			  break;
		case 17:
			  //*(line5 + Volume_Offset) = 0x31;
			  //*(line5 + Volume_Offset + 1) = 0x37;
			  *(line5 + Volume_Offset) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR;
			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
			  break;
		case 18:
		 	  //*(line5 + Volume_Offset) = 0x31;
			  //*(line5 + Volume_Offset + 1) = 0x38;
			  *(line5 + Volume_Offset) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR;
			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
			  break;
		case 19:
			  //*(line5 + Volume_Offset) = 0x31;
			  //*(line5 + Volume_Offset + 1) = 0x39;
			  *(line5 + Volume_Offset) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR;
			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
			  break;
		case 20:
			  //*(line5 + Volume_Offset) = 0x32;
			  //*(line5 + Volume_Offset + 1) = 0x30;
			  *(line5 + Volume_Offset) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR;
			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
			  break;
		case 21:
		 	  //*(line5 + Volume_Offset) = 0x32;
			  //*(line5 + Volume_Offset + 1) = 0x31;
			  *(line5 + Volume_Offset) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR;
			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
			  break;
		case 22:
			  //*(line5 + Volume_Offset) = 0x32;
			  //*(line5 + Volume_Offset + 1) = 0x32;
			  *(line5 + Volume_Offset) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR;
			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
			  break;
		case 23:
			  //*(line5 + Volume_Offset) = 0x32;
			  //*(line5 + Volume_Offset + 1) = 0x33;
			  *(line5 + Volume_Offset) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR;
			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
			  break;
		case 24:
		 	  //*(line5 + Volume_Offset) = 0x32;
			  //*(line5 + Volume_Offset + 1) = 0x34;
			  *(line5 + Volume_Offset) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 3) = VOLUME_BAR;
			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
			  break;
		case 25:
			  //*(line5 + Volume_Offset) = 0x32;
			  //*(line5 + Volume_Offset + 1) = 0x35;
			  *(line5 + Volume_Offset) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 3) = VOLUME_BAR;
			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
			  break;
		case 26:
			  //*(line5 + Volume_Offset) = 0x32;
			  //*(line5 + Volume_Offset + 1) = 0x36;
			  *(line5 + Volume_Offset) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 3) = VOLUME_BAR;
			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
			  break;
		case 27:
		 	  //*(line5 + Volume_Offset) = 0x32;
			  //*(line5 + Volume_Offset + 1) = 0x37;
			  *(line5 + Volume_Offset) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 3) = VOLUME_BAR;
			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
			  break;
		case 28:
			  //*(line5 + Volume_Offset) = 0x32;
			  //*(line5 + Volume_Offset + 1) = 0x38;
			  *(line5 + Volume_Offset) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 3) = VOLUME_BAR;
			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
			  break;
		case 29:
			  //*(line5 + Volume_Offset) = 0x32;
			  //*(line5 + Volume_Offset + 1) = 0x39;
			  *(line5 + Volume_Offset) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 3) = VOLUME_BAR;
			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
			  break;
		case 30:
		 	  //*(line5 + Volume_Offset) = 0x33;
			  //*(line5 + Volume_Offset + 1) = 0x30;
			  *(line5 + Volume_Offset) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 3) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 4) = VOLUME_BAR;
			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
			  break;
		case 31:
			  //*(line5 + Volume_Offset) = 0x33;
			  //*(line5 + Volume_Offset + 1) = 0x31;
			  *(line5 + Volume_Offset) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 3) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 4) = VOLUME_BAR;
			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
			  break;
		case 32:
			  //*(line5 + Volume_Offset) = 0x33;
			  //*(line5 + Volume_Offset + 1) = 0x32;
			  *(line5 + Volume_Offset) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 3) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 4) = VOLUME_BAR;
			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
			  break;
		case 33:
		 	  //*(line5 + Volume_Offset) = 0x33;
			  //*(line5 + Volume_Offset + 1) = 0x33;
			  *(line5 + Volume_Offset) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 3) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 4) = VOLUME_BAR;
			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
			  break;
		case 34:
			  //*(line5 + Volume_Offset) = 0x33;
			  //*(line5 + Volume_Offset + 1) = 0x34;
			  *(line5 + Volume_Offset) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 3) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 4) = VOLUME_BAR;
			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
			  break;
		case 35:
			  //*(line5 + Volume_Offset) = 0x33;
			  //*(line5 + Volume_Offset + 1) = 0x35;
			  *(line5 + Volume_Offset) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 3) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 4) = VOLUME_BAR;
			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
			  break;
		case 36:
		 	  //*(line5 + Volume_Offset) = 0x33;
			  //*(line5 + Volume_Offset + 1) = 0x36;
			  *(line5 + Volume_Offset) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 3) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 4) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 5) = VOLUME_BAR;
			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
			  break;
		case 37:
			  //*(line5 + Volume_Offset) = 0x33;
			  //*(line5 + Volume_Offset + 1) = 0x37;
			  *(line5 + Volume_Offset) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 3) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 4) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 5) = VOLUME_BAR;
			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
			  break;
		case 38:
			  //*(line5 + Volume_Offset) = 0x33;
			  //*(line5 + Volume_Offset + 1) = 0x38;
			  *(line5 + Volume_Offset) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 3) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 4) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 5) = VOLUME_BAR;
			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
			  break;
		case 39:
		 	  //*(line5 + Volume_Offset) = 0x33;
			  //*(line5 + Volume_Offset + 1) = 0x39;
			  *(line5 + Volume_Offset) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 3) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 4) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 5) = VOLUME_BAR;
			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
			  break;
		case 40:
			  //*(line5 + Volume_Offset) = 0x34;
			  //*(line5 + Volume_Offset + 1) = 0x30;
			  *(line5 + Volume_Offset) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 3) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 4) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 5) = VOLUME_BAR;
			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
			  break;
		case 41:
			  //*(line5 + Volume_Offset) = 0x34;
			  //*(line5 + Volume_Offset + 1) = 0x31;
			  *(line5 + Volume_Offset) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 3) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 4) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 5) = VOLUME_BAR;
			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
			  break;
		case 42:
		 	  //*(line5 + Volume_Offset) = 0x34;
			  //*(line5 + Volume_Offset + 1) = 0x32;
			  *(line5 + Volume_Offset) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 3) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 4) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 5) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 6) = VOLUME_BAR;
			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
			  break;
		case 43:
			  //*(line5 + Volume_Offset) = 0x34;
			  //*(line5 + Volume_Offset + 1) = 0x33;
			  *(line5 + Volume_Offset) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 3) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 4) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 5) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 6) = VOLUME_BAR;
			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
			  break;
		case 44:
			  //*(line5 + Volume_Offset) = 0x34;
			  //*(line5 + Volume_Offset + 1) = 0x34;
			  *(line5 + Volume_Offset) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 3) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 4) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 5) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 6) = VOLUME_BAR;
			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
			  break;
		case 45:
		 	  //*(line5 + Volume_Offset) = 0x34;
			  //*(line5 + Volume_Offset + 1) = 0x35;
			  *(line5 + Volume_Offset) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 3) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 4) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 5) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 6) = VOLUME_BAR;
			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
			  break;
		case 46:
			  //*(line5 + Volume_Offset) = 0x34;
			  //*(line5 + Volume_Offset + 1) = 0x36;
			  *(line5 + Volume_Offset) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 3) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 4) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 5) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 6) = VOLUME_BAR;
			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
			  break;
		case 47:
			  //*(line5 + Volume_Offset) = 0x34;
			  //*(line5 + Volume_Offset + 1) = 0x37;
			  *(line5 + Volume_Offset) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 3) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 4) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 5) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 6) = VOLUME_BAR;
			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
			  break;
		case 48:
		 	  //*(line5 + Volume_Offset) = 0x34;
			  //*(line5 + Volume_Offset + 1) = 0x38;
			  *(line5 + Volume_Offset) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 3) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 4) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 5) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 6) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 7) = VOLUME_BAR;
			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
			  break;
		case 49:
			  //*(line5 + Volume_Offset) = 0x34;
			  //*(line5 + Volume_Offset + 1) = 0x39;
			  *(line5 + Volume_Offset) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 3) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 4) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 5) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 6) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 7) = VOLUME_BAR;
			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
			  break;
		case 50:
			  //*(line5 + Volume_Offset) = 0x35;
			  //*(line5 + Volume_Offset + 1) = 0x30;
			  *(line5 + Volume_Offset) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 3) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 4) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 5) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 6) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 7) = VOLUME_BAR;
			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
			  break;
		case 51:
		 	  //*(line5 + Volume_Offset) = 0x35;
			  //*(line5 + Volume_Offset + 1) = 0x31;
			  *(line5 + Volume_Offset) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 3) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 4) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 5) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 6) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 7) = VOLUME_BAR;
			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
			  break;
		case 52:
			  //*(line5 + Volume_Offset) = 0x35;
			  //*(line5 + Volume_Offset + 1) = 0x32;
			  *(line5 + Volume_Offset) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 3) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 4) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 5) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 6) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 7) = VOLUME_BAR;
			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
			  break;
		case 53:
			  //*(line5 + Volume_Offset) = 0x35;
			  //*(line5 + Volume_Offset + 1) = 0x33;
			  *(line5 + Volume_Offset) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 3) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 4) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 5) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 6) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 7) = VOLUME_BAR;
			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
			  break;
		case 54:
		 	  //*(line5 + Volume_Offset) = 0x35;
			  //*(line5 + Volume_Offset + 1) = 0x34;
			  *(line5 + Volume_Offset) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 3) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 4) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 5) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 6) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 7) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 8) = VOLUME_BAR;
			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
			  break;
		case 55:
			  //*(line5 + Volume_Offset) = 0x35;
			  //*(line5 + Volume_Offset + 1) = 0x35;
			  *(line5 + Volume_Offset) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 3) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 4) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 5) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 6) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 7) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 8) = VOLUME_BAR;
			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
			  break;
		case 56:
			  //*(line5 + Volume_Offset) = 0x35;
			  //*(line5 + Volume_Offset + 1) = 0x36;
			  *(line5 + Volume_Offset) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 3) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 4) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 5) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 6) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 7) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 8) = VOLUME_BAR;
			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
			  break;
		case 57:
		 	  //*(line5 + Volume_Offset) = 0x35;
			  //*(line5 + Volume_Offset + 1) = 0x37;
			  *(line5 + Volume_Offset) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 3) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 4) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 5) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 6) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 7) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 8) = VOLUME_BAR;
			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
			  break;
		case 58:
			  //*(line5 + Volume_Offset) = 0x35;
			  //*(line5 + Volume_Offset + 1) = 0x38;
			  *(line5 + Volume_Offset) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 3) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 4) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 5) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 6) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 7) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 8) = VOLUME_BAR;
			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
			  break;
		case 59:
			  //*(line5 + Volume_Offset) = 0x35;
			  //*(line5 + Volume_Offset + 1) = 0x39;
			  *(line5 + Volume_Offset) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 3) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 4) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 5) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 6) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 7) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 8) = VOLUME_BAR;
			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
			  break;
		case 60:
		 	  //*(line5 + Volume_Offset) = 0x36;
			  //*(line5 + Volume_Offset + 1) = 0x30;
			  *(line5 + Volume_Offset) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 3) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 4) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 5) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 6) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 7) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 8) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 9) = VOLUME_BAR;
			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
			  break;
		case 61:
			  //*(line5 + Volume_Offset) = 0x36;
			  //*(line5 + Volume_Offset + 1) = 0x31;
			  *(line5 + Volume_Offset) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 3) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 4) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 5) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 6) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 7) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 8) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 9) = VOLUME_BAR;
			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
			  break;
		case 62:
			  //*(line5 + Volume_Offset) = 0x36;
			  //*(line5 + Volume_Offset + 1) = 0x32;
			  *(line5 + Volume_Offset) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 3) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 4) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 5) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 6) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 7) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 8) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 9) = VOLUME_BAR;
			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
			  break;
		case 63:
		 	  //*(line5 + Volume_Offset) = 0x36;
			  //*(line5 + Volume_Offset + 1) = 0x33;
			  *(line5 + Volume_Offset) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 3) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 4) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 5) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 6) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 7) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 8) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 9) = VOLUME_BAR;
			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
			  break;
		case 64:
			  //*(line5 + Volume_Offset) = 0x36;
			  //*(line5 + Volume_Offset + 1) = 0x34;
			  *(line5 + Volume_Offset) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 3) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 4) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 5) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 6) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 7) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 8) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 9) = VOLUME_BAR;
			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
			  break;
		case 65:
			  //*(line5 + Volume_Offset) = 0x36;
			  //*(line5 + Volume_Offset + 1) = 0x35;
			  *(line5 + Volume_Offset) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 3) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 4) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 5) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 6) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 7) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 8) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 9) = VOLUME_BAR;
			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
			  break;
		case 66:
		 	  //*(line5 + Volume_Offset) = 0x36;
			  //*(line5 + Volume_Offset + 1) = 0x36;
			  *(line5 + Volume_Offset) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 3) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 4) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 5) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 6) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 7) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 8) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 9) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 10) = VOLUME_BAR;
			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
			  break;
		case 67:
			  //*(line5 + Volume_Offset) = 0x36;
			  //*(line5 + Volume_Offset + 1) = 0x37;
			  *(line5 + Volume_Offset) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 3) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 4) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 5) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 6) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 7) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 8) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 9) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 10) = VOLUME_BAR;
			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
			  break;
		case 68:
			  //*(line5 + Volume_Offset) = 0x36;
			  //*(line5 + Volume_Offset + 1) = 0x38;
			  *(line5 + Volume_Offset) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 3) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 4) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 5) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 6) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 7) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 8) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 9) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 10) = VOLUME_BAR;
			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
			  break;
		case 69:
		 	  //*(line5 + Volume_Offset) = 0x36;
			  //*(line5 + Volume_Offset + 1) = 0x39;
			  *(line5 + Volume_Offset) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 3) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 4) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 5) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 6) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 7) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 8) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 9) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 10) = VOLUME_BAR;
			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
			  break;
		case 70:
			  //*(line5 + Volume_Offset) = 0x37;
			  //*(line5 + Volume_Offset + 1) = 0x30;
			  *(line5 + Volume_Offset) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 3) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 4) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 5) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 6) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 7) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 8) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 9) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 10) = VOLUME_BAR;
			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
			  break;
		case 71:
			  //*(line5 + Volume_Offset) = 0x37;
			  //*(line5 + Volume_Offset + 1) = 0x31;
			  *(line5 + Volume_Offset) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 3) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 4) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 5) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 6) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 7) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 8) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 9) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 10) = VOLUME_BAR;
			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
			  break;
		case 72:
		 	  //*(line5 + Volume_Offset) = 0x37;
			  //*(line5 + Volume_Offset + 1) = 0x32;
			  *(line5 + Volume_Offset) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 3) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 4) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 5) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 6) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 7) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 8) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 9) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 10) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 11) = VOLUME_BAR;
			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
			  break;
		case 73:
			  //*(line5 + Volume_Offset) = 0x37;
			  //*(line5 + Volume_Offset + 1) = 0x33;
			  *(line5 + Volume_Offset) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 3) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 4) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 5) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 6) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 7) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 8) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 9) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 10) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 11) = VOLUME_BAR;
			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
			  break;
		case 74:
			  //*(line5 + Volume_Offset) = 0x37;
			  //*(line5 + Volume_Offset + 1) = 0x34;
			  *(line5 + Volume_Offset) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 3) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 4) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 5) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 6) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 7) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 8) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 9) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 10) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 11) = VOLUME_BAR;
			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
			  break;
		case 75:
		 	  //*(line5 + Volume_Offset) = 0x37;
			  //*(line5 + Volume_Offset + 1) = 0x35;
			  *(line5 + Volume_Offset) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 3) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 4) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 5) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 6) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 7) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 8) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 9) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 10) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 11) = VOLUME_BAR;
			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
			  break;
		case 76:
			  //*(line5 + Volume_Offset) = 0x37;
			  //*(line5 + Volume_Offset + 1) = 0x36;
			  *(line5 + Volume_Offset) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 3) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 4) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 5) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 6) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 7) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 8) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 9) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 10) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 11) = VOLUME_BAR;
			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
			  break;
		case 77:
			  //*(line5 + Volume_Offset) = 0x37;
			  //*(line5 + Volume_Offset + 1) = 0x37;
			  *(line5 + Volume_Offset) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 3) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 4) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 5) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 6) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 7) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 8) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 9) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 10) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 11) = VOLUME_BAR;
			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
			  break;
		case 78:
		 	  //*(line5 + Volume_Offset) = 0x37;
			  //*(line5 + Volume_Offset + 1) = 0x38;
			  *(line5 + Volume_Offset) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 3) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 4) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 5) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 6) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 7) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 8) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 9) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 10) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 11) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 12) = VOLUME_BAR;
			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
			  break;
		case 79:
			  //*(line5 + Volume_Offset) = 0x37;
			  //*(line5 + Volume_Offset + 1) = 0x39;
			  *(line5 + Volume_Offset) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 3) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 4) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 5) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 6) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 7) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 8) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 9) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 10) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 11) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 12) = VOLUME_BAR;
			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
			  break;
		case 80:
			  //*(line5 + Volume_Offset) = 0x38;
			  //*(line5 + Volume_Offset + 1) = 0x30;
			  *(line5 + Volume_Offset) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 3) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 4) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 5) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 6) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 7) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 8) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 9) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 10) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 11) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 12) = VOLUME_BAR;
			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
			  break;
		case 81:
		 	  //*(line5 + Volume_Offset) = 0x38;
			  //*(line5 + Volume_Offset + 1) = 0x31;
			  *(line5 + Volume_Offset) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 3) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 4) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 5) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 6) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 7) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 8) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 9) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 10) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 11) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 12) = VOLUME_BAR;
			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
			  break;
		case 82:
			  //*(line5 + Volume_Offset) = 0x38;
			  //*(line5 + Volume_Offset + 1) = 0x32;
			  *(line5 + Volume_Offset) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 3) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 4) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 5) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 6) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 7) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 8) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 9) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 10) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 11) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 12) = VOLUME_BAR;
			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
			  break;
		case 83:
			  //*(line5 + Volume_Offset) = 0x38;
			  //*(line5 + Volume_Offset + 1) = 0x33;
			  *(line5 + Volume_Offset) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 3) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 4) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 5) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 6) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 7) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 8) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 9) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 10) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 11) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 12) = VOLUME_BAR;
			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
			  break;
		case 84:
		 	  //*(line5 + Volume_Offset) = 0x38;
			  //*(line5 + Volume_Offset + 1) = 0x34;
			  *(line5 + Volume_Offset) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 3) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 4) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 5) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 6) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 7) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 8) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 9) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 10) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 11) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 12) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 13) = VOLUME_BAR;
			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
			  break;
		case 85:
			  //*(line5 + Volume_Offset) = 0x38;
			  //*(line5 + Volume_Offset + 1) = 0x35;
			  *(line5 + Volume_Offset) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 3) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 4) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 5) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 6) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 7) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 8) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 9) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 10) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 11) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 12) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 13) = VOLUME_BAR;
			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
			  break;
		case 86:
			  //*(line5 + Volume_Offset) = 0x38;
			  //*(line5 + Volume_Offset + 1) = 0x36;
			  *(line5 + Volume_Offset) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 3) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 4) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 5) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 6) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 7) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 8) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 9) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 10) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 11) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 12) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 13) = VOLUME_BAR;
			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
			  break;
		case 87:
		 	  //*(line5 + Volume_Offset) = 0x38;
			  //*(line5 + Volume_Offset + 1) = 0x37;
			  *(line5 + Volume_Offset) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 3) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 4) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 5) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 6) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 7) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 8) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 9) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 10) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 11) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 12) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 13) = VOLUME_BAR;
			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
			  break;
		case 88:
			  //*(line5 + Volume_Offset) = 0x38;
			  //*(line5 + Volume_Offset + 1) = 0x38;
			  *(line5 + Volume_Offset) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 3) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 4) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 5) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 6) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 7) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 8) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 9) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 10) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 11) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 12) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 13) = VOLUME_BAR;
			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
			  break;
		case 89:
			  //*(line5 + Volume_Offset) = 0x38;
			  //*(line5 + Volume_Offset + 1) = 0x39;
			  *(line5 + Volume_Offset) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 3) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 4) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 5) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 6) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 7) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 8) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 9) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 10) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 11) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 12) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 13) = VOLUME_BAR;
			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
			  break;
		case 90:
		 	  //*(line5 + Volume_Offset) = 0x39;
			  //*(line5 + Volume_Offset + 1) = 0x30;
			  *(line5 + Volume_Offset) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 3) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 4) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 5) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 6) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 7) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 8) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 9) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 10) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 11) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 12) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 13) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 14) = VOLUME_BAR;
			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
			  break;
		case 91:
			  //*(line5 + Volume_Offset) = 0x39;
			  //*(line5 + Volume_Offset + 1) = 0x31;
			  *(line5 + Volume_Offset) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 3) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 4) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 5) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 6) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 7) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 8) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 9) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 10) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 11) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 12) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 13) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 14) = VOLUME_BAR;
			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
			  break;
		case 92:
			  //*(line5 + Volume_Offset) = 0x39;
			  //*(line5 + Volume_Offset + 1) = 0x32;
			  *(line5 + Volume_Offset) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 3) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 4) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 5) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 6) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 7) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 8) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 9) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 10) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 11) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 12) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 13) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 14) = VOLUME_BAR;
			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
			  break;
		case 93:
		 	  //*(line5 + Volume_Offset) = 0x39;
			  //*(line5 + Volume_Offset + 1) = 0x33;
			  *(line5 + Volume_Offset) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 3) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 4) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 5) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 6) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 7) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 8) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 9) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 10) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 11) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 12) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 13) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 14) = VOLUME_BAR;
			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
			  break;
		case 94:
			  //*(line5 + Volume_Offset) = 0x39;
			  //*(line5 + Volume_Offset + 1) = 0x34;
			  *(line5 + Volume_Offset) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 3) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 4) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 5) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 6) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 7) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 8) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 9) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 10) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 11) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 12) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 13) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 14) = VOLUME_BAR;
			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
			  break;
		case 95:
			  //*(line5 + Volume_Offset) = 0x39;
			  //*(line5 + Volume_Offset + 1) = 0x35;
			  *(line5 + Volume_Offset) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 3) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 4) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 5) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 6) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 7) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 8) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 9) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 10) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 11) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 12) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 13) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 14) = VOLUME_BAR;
			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
			  break;
		case 96:
		 	  //*(line5 + Volume_Offset) = 0x39;
			  //*(line5 + Volume_Offset + 1) = 0x36;
			  *(line5 + Volume_Offset) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 3) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 4) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 5) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 6) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 7) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 8) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 9) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 10) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 11) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 12) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 13) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 14) = VOLUME_BAR;
			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
			  break;
		case 97:
			  //*(line5 + Volume_Offset) = 0x39;
			  //*(line5 + Volume_Offset + 1) = 0x37;
			  *(line5 + Volume_Offset) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 3) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 4) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 5) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 6) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 7) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 8) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 9) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 10) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 11) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 12) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 13) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 14) = VOLUME_BAR;
			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
			  break;
		case 98:
			  //*(line5 + Volume_Offset) = 0x39;
			  //*(line5 + Volume_Offset + 1) = 0x38;
			  *(line5 + Volume_Offset) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 3) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 4) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 5) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 6) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 7) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 8) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 9) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 10) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 11) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 12) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 13) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 14) = VOLUME_BAR;
			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
			  break;
		case 99:
		 	  //*(line5 + Volume_Offset) = 0x39;
			  //*(line5 + Volume_Offset + 1) = 0x39;
			  *(line5 + Volume_Offset) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 3) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 4) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 5) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 6) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 7) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 8) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 9) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 10) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 11) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 12) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 13) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 14) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 15) = VOLUME_BAR;
			  level = Audio_Level_Offset+(Audio_Level_Step*volume_level);			  //-87 level for DSP
			  break;
		default:
			  //*(line5 + Volume_Offset) = 0x31;
			  //*(line5 + Volume_Offset + 1) = 0x30;
			  //*(line5 + Volume_Offset + 2) = 0x30;
			  *(line5 + Volume_Offset) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 3) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 4) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 5) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 6) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 7) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 8) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 9) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 10) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 11) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 12) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 13) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 14) = VOLUME_BAR;
			  *(line5 + Volume_Offset + 15) = VOLUME_BAR;
			  level = 254;			  //-87 level for DSP
			  }
		}
	if (display == 1){
	   OPTREX_lcd_display(line3,line2);
	   display = 0;					// lcd has been refreshed
	   screen = 0;
	   }
	else if (display == 2){
	   OPTREX_lcd_display(line4, line5);
	   display = 0;				 // lcd has been refreshed
	   screen = 1;
	   }
	}
}
/************************************************************/
void activity_monitor(void)
{
 
 if (volume_check != 0){	// if the user interface is used the flag should not be zero
  	activity_counter = 0;
	volume_check = 0;
	}
 else if (screen == 1){
 	if (activity_counter == NO_ACTIVITY_THRESHOLD){ // if there is no activity for threshold time return 0
	  	 screen = 0;
		 display = 1;
		 }
	else
	  activity_counter++;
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
/**** THIS IS THE END OF THE AMS4E SPECIFIC SUBROUTINES ******/
/****************** THE END OF THE SUBROUTINES ***************/

/*************************************************************/
/********************* THE MAIN PROGRAM **********************/
/*************************************************************/
void main()
{
	 initialization();
	 OPTREX_lcd_display(op_line1, op_line2);
	 
	 wait_ms(500);					 // opening window delay
	 wait_ms(500);
	 		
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
			PROCESS_SHAFT_ENCODER1(shaft_encoder1); //this routine processes the shaft encoder data
			PROCESS_SHAFT_ENCODER2_LARGE(shaft_encoder2); //this routine processes the shaft encoder data
			PROCESS_SHAFT_ENCODER2_FINE(shaft_encoder2); //this routine processes the shaft encoder data
			
			WDR();
			
			audio = audio_update(audio);			//this routine updates the audio input data
			volume = volume_update(volume);			//this routine updates the volume data
			activity_monitor();
			update_display(audio, volume);			//this routine updates the display with the current input and volume data
			
			// this section is for the uart0
			
			UART0_com_check(); 	   	   	   			//this routine restarts communication if data not received
			UART0_setup(audio, volume);				//this routine setups the data to be transmitted to DOLBY board
			UART0_transmit_counter();				//this routine spaces the data to be transmitted since it is multiple data
			uart_data0 = UART0_receive();	  		//this routine receives the data from DOLBY board
			uart_valid0 = UART0_translate();			//this routine translates the data from DOLBY board
			
			// this section is for the uart1
			
			//UART1_com_check(); 	   	   	   			//this routine restarts communication if data not received
			//UART1_setup(level);						//this routine setups the data to be transmitted to DOLBY board
			UART1_transmit_counter();				//this routine spaces the data to be transmitted since it is multiple data
			//uart_data1 = UART1_receive();	  		//this routine receives the data from DOLBY board
			//uart_valid1 = UART1_translate();			//this routine translates the data from DOLBY board
			}
}	