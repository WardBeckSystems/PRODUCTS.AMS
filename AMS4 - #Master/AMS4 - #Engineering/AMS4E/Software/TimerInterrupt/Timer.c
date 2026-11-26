//This is a clock program using the ATMEL (ATMEGA128).
//This is written in C language.

//Timer V1.00
//July 12, 2004


#include <iom128v.h>	//The ATMEGA128 header file supplied by ICC AVR
#include <macros.h>		//The Asm-to-C header file for common functions such as NOP, WDR etc.

/*******************************************************************/
/*	These are declarations of Constants 			   			   */
/*******************************************************************/
/* number of characters per line in display 16 CHARACTERS PLUS NULL*/

#define N 	 				 17	   
#define COLON				 0x3A
#define SPACE				 0x20
#define A					 0x41
#define M					 0x4D
#define P					 0x50

/* offsets used for displays */

#define Volume_Offset 		 12
#define Audio_Offset 		 2
#define Clock_Offset		 4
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
unsigned char hour=0, min=00, sec=0, display;
int ms = 0; //159 is equivalent to volume 30 (-18dB)
unsigned char backlight=0, backlight_counter;
unsigned char Timer1_interrupt, sec_flag, min_flag, hour_flag, temp;
unsigned char BusyFlag;

unsigned char sec_change=0, sec_ch2=0x30, sec_ch1=0x30;
unsigned char min_change=0, min_ch2=0x30, min_ch1=0x30;
unsigned char hour_change=0, hour_ch2=0x30, hour_ch1=0x30;
unsigned char day, time_of_day_ch2 = A, time_of_day_ch1 = M;
char *line1 = "WARDBECK SYSTEMS";
char *line2 = "WBS CLOCK V1.00 ";
char *line3 = "    00:00:00    ";

/*******************************************************************/
/*	These are declarations of the Subroutines 		 			   */
/*	going to be used in the AMS4E				   				   */
/*******************************************************************/

void initialization(void);
void port_init(void);
void timer1_init(void);
void watchdog_init(void);
void wait_ms(int time);
void wait_us(int time);


// these are the subroutines pertaining to the OPTREX LCD

void OPTREX_lcd_initialization(void);
void OPTREX_lcd_display(char *data1,char *data2);
void OPTREX_lcd_write_init(unsigned char data);
void OPTREX_lcd_write_address(unsigned char data);
void OPTREX_lcd_write_data(unsigned char data);
unsigned char OPTREX_lcd_read(void);
unsigned char OPTREX_busy_check(void);

// these are the subroutines pertaining to data translation

void duty_cycle(void);
void update_display(void);
unsigned char update_ms(void);
unsigned char update_sec(unsigned char sec_change);
unsigned char update_minute(unsigned char min_change);
unsigned char update_hour(unsigned char hour_change);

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

/************************************************************/
//TIMER1 initialisation - prescale:1
// desired value: 1mSec
// actual value:  1.000mSec (0.0%)
void timer1_init(void)
{
 TCCR1B = 0x00; //stop
 TCNT1H = 0xEC; //setup
 TCNT1L = 0xCD;
 OCR1AH = 0x13;
 OCR1AL = 0x33;
 OCR1BH = 0x13;
 OCR1BL = 0x33;
 OCR1CH = 0x13;
 OCR1CL = 0x33;
 ICR1H  = 0x13;
 ICR1L  = 0x33;
 TCCR1A = 0x00;
 TCCR1B = 0x01; //start Timer
}

#pragma interrupt_handler timer1_ovf_isr:15
void timer1_ovf_isr(void)
{
 //TIMER1 has overflowed
 //use counter for interrupt occurence incase multiple interrupts occur before
 //decision making process
 
 Timer1_interrupt++;
 TCNT1H = 0xEC; //reload counter high value
 TCNT1L = 0xCD; //reload counter low value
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
	 timer1_init();

 	 MCUCR = 0x00;
	 MCUCSR = 0x00;	 		  //JTAG enabled
	 EICRA = 0x00; 	 		  //extended ext ints
 	 EICRB = 0x00; 	 		  //extended ext ints
 	 EIMSK = 0x00;
 	 TIMSK = 0x04; 			  //timer interrupt sources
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
 DDRA  = 0xFF;		//all outputs
 PORTB = 0xFF;
 DDRB  = 0xFF;		//msb outputs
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
void OPTREX_lcd_initialization(void)
{
	 DDRA  = 0x00;		//ALL OUTPUTS
	 //DDRA  = 0xFF;		//ALL OUTPUTS
	 PORTB &= ~0x10;	// allow for the display backlight
	 
 	 // wait 25 ms
	 wait_ms(25);
	 // Function set command RS=0, R/W=0, data=001110xx
	 OPTREX_lcd_write_init(0x30);	 //DL=1, N=1, F=0
	 // wait 25 ms
	 wait_ms(25);
	 // Function set command RS=0, R/W=0, data=001110xx
	 OPTREX_lcd_write_init(0x30);	 //DL=1, N=1, F=0
	 // wait 25ms
	 wait_ms(25);
	 // Function set command RS=0, R/W=0, data=001110xx
	 OPTREX_lcd_write_init(0x30); 	 //DL=1, N=1, F=0
	 OPTREX_lcd_write_address(0x38);	 //DL=1, N=1, F=0
	 OPTREX_lcd_write_address(0x08);	 //display off
	 OPTREX_lcd_write_address(0x01);	 //clear display
	 OPTREX_lcd_write_address(0x06);	 //increment address and shift cursor to right as writing to RAM
	 OPTREX_lcd_write_address(0x0C);	 //display on, no cursor, no blinking
}

/*	 OPTREX_lcd_write_address(0x38);	 //DL=1, N=1, F=0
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


/*************************************************************/
/*	This is section is for AMS4E specific subroutines    */
/*************************************************************/
unsigned char update_ms(void)
{
 unsigned char sec_change = 0;
 
 if (Timer1_interrupt != 0){
 	Timer1_interrupt--;	 	//decrement the Timer1_interrupt counter, acknowledged interrupt
	if (ms == 999){
	   ms = 0;
	   sec_change = 1;		//change the seconds value
	   }
	else
	   ms++;
	}
 return sec_change;
}
/****************************************************/
unsigned char update_sec(unsigned char sec_change)
{
 unsigned char min_change = 0;
 
 if (sec_flag != 0){
 	sec_flag = 0;		 //acknowledged the seconds increase
	display = 1;		 //LCD needs to be changed
	if (sec == 59){
	   sec = 0;
	   min_change = 1;	 //change the minutes value
	   sec_ch1 = 0x30;
	   sec_ch2 = 0x30;
	   }
	else if (sec_ch1 == 0x39 && sec_ch2 != 0x35){
	   sec_ch2++;
	   sec_ch1 = 0x30;
	   sec++;
	   }
	else if (sec_ch1 != 0x39){
	   sec_ch1++;
	   sec++;
	   }
 	  }
 return min_change;
 }
/*********************************************************/
unsigned char update_minute(unsigned char min_change)
{
 unsigned char hour_change=0;
 
 if (min_flag != 0){
 	min_flag = 0;			//acknowledged the minutes increase
	display = 1;		 //LCD needs to be changed
	if (min == 59){
	   min = 0;
	   hour_change = 1;	 //change the hour value
	   min_ch1 = 0x30;
	   min_ch2 = 0x30;
	   }
	else if (min_ch1 == 0x39 && min_ch2 != 0x35){
	   min_ch2++;
	   min_ch1 = 0x30;
	   min++;
	   }
	else if (min_ch1 != 0x39){
	   min_ch1++;
	   min++;
	   }
 	  }
 return hour_change;
}
/*****************************************************/
unsigned char update_hour(unsigned char hour_flag)
{
 unsigned char day_change=0;
 
 if (hour_flag != 0){
  	hour_flag = 0;	 	  //acknowledged the hours increase
	display = 1;		 //LCD needs to be changed
	/*if (hour == 12){
	  hour = 1;
	   hour_ch1 = 0x31;
	   hour_ch2 = 0x30;
	   if (day == 1){
	   	  day_change = 1;
		  day = 0;
		  time_of_day_ch2 = A;
		  time_of_day_ch1 = M;
		  }
	   else{
	   	  day = 1;
		  time_of_day_ch2 = P;
		  time_of_day_ch1 = M;
	   }
	  }*/
	/*else*/ if (hour_ch1 == 0x39 /*&& hour_ch2 != 0x32*/){
	   hour_ch2++;
	   hour_ch1 = 0x30;
	   hour++;
	   }
	else /*if (hour_ch1 != 0x39)*/{
	   hour_ch1++;
	   hour++;
	   }
	  }

 return day_change;
}
/*************************************************************/
void update_display(void)
{
 if (display != 0){
 	  *(line3 + Clock_Offset) = hour_ch2;
	  *(line3 + Clock_Offset+1) = hour_ch1;
	  *(line3 + Clock_Offset+2) = COLON;
	  *(line3 + Clock_Offset+3) = min_ch2;
	  *(line3 + Clock_Offset+4) = min_ch1;
	  *(line3 + Clock_Offset+5) = COLON;
	  *(line3 + Clock_Offset+6) = sec_ch2;
	  *(line3 + Clock_Offset+7) = sec_ch1;
	  *(line3 + Clock_Offset+8) = SPACE;
	  
	  OPTREX_lcd_display(line2,line3);
	  //Reset all character update flags
	  display = 0;
	  sec_change = 0;
	  min_change = 0;
	  hour_change =  0;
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

 	 wait_ms(500);					 // opening window delay

	 initialization();
 	 OPTREX_lcd_display(line1,line2);
	 
	 wait_ms(500);					 // opening window delay
	 wait_ms(500);
	 		
	 OPTREX_lcd_display(line1,line3);
	  
	 while(1)
	 		{		  //this is the program

		  	WDR();				   			 //this prevents a timeout
			 
			// insert program here
			
			duty_cycle();	   	   			 		 //turn the backlight on or off
		
			WDR();
			
			sec_flag = update_ms();
			min_flag = update_sec(sec_flag);
			hour_flag = update_minute(min_flag);
			temp = update_hour(hour_flag);
			update_display();			
			
			}
}	