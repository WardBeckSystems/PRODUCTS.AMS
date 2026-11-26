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
#define RECEIVE_BUFFER		 136

/* offsets used for displays */

#define Volume_Offset 		 12
#define Audio_Offset 		 2
#define Com_Offset			 7
#define Type_Offset		 	 8
#define Video_Offset	 	 10
#define Error_Offset	 	 12
#define NoLock_Offset	 	 14
#define Frame_Offset		 10
#define Bitstream_Offset	 1
#define Program_Offset		 1

/* parameters for encoders and backlight and uart */

#define backlight_on	   5
#define backlight_off	   5
#define SWITCH1_DEBOUNCE   255
#define SWITCH2_DEBOUNCE   255
#define ENCODER_MAX		   254
#define ENCODER_COUNTER	   20
#define Audio_Level_Offset 0
#define Audio_Level_Step   2.55
#define UP				   1
#define DOWN			   2
#define YES				   1
#define NO 				   0

/* the mask for the the metadata */

#define BITSTREAM_FORMAT_MASK 	   		 0x70
#define DOLBY_FRAME_RATE_MASK			 0x07
#define PROGRAM_CONFIGURATION_MASK		 0x3F 
#define DOLBY_DATA_RATE_MASK			 0x1F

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

unsigned char release1, switch1_counter;
unsigned char release2, switch2_counter;

unsigned char SPI_data_buffer[RECEIVE_BUFFER];

unsigned char RAW_bitstream_format1, RAW_bitstream_format;
unsigned char RAW_dolby_frame_rate1, RAW_dolby_frame_rate;
unsigned char RAW_dolby_digital_data_rate1, RAW_dolby_digital_data_rate;
unsigned char RAW_program_configuration1, RAW_program_configuration;
unsigned char update_bitstream_format = YES;
unsigned char update_dolby_frame_rate = YES;
unsigned char update_program_configuration = YES;
unsigned char update_dolby_digital_data_rate = YES;   
unsigned char frame_sync, frame_sync1, frame_sync2, buffer_full, receive_in;
unsigned char update_lcd;

char *line1 = "WARDBECK SYSTEMS";
char *line2 = "DOLBY COMM V1.00";

//char *av_line2 = "1234567890123456";
//char *av_line1 = "1234567890123456";	 

/*******************************************************************/
/*	These are declarations of the Subroutines 		 			   */
/*	going to be used in the AMS4E				   				   */
/*******************************************************************/
 
void initialization(void);
void port_init(void);
void watchdog_init(void);
void wait_ms(int time);
void wait_us(int time);
void spi_init(void);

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

void SPI_translation(void);
void Metadata_translation(void);
void Dolby_Frame_Rate_Conversion(void);
void Dolby_Bitstream_Format_Conversion(void);
void BLANK_DISPLAY(void);
void Dolby_Program_Configuration_Conversion(void);
void Dolby_Digital_Data_Rate_Conversion(void);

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
 spi_init();
 watchdog_init();
 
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

/*******************************************************************/
//Watchdog initialisation
// prescale: 16K cycles
void watchdog_init(void)
{
 WDR(); //this prevents a timout on enabling
 WDTCR = 0x08; //WATCHDOG ENABLED - dont forget to issue WDRs
}

/*******************************************************************/
//SPI initialisation
// clock rate: 1228799hz
void spi_init(void)
{
 SPCR = 0xCC; //setup SPI
 SPSR = 0x00; //setup SPI
}

/*****************************************************************/
#pragma interrupt_handler spi_stc_isr:18
void spi_stc_isr(void)
{
 
 //byte in SPDR has been sent/received

 if (frame_sync == NO){
 	frame_sync2 = frame_sync1;		  		//move the previous byte to the MSByte
	frame_sync1 = SPDR;						//move the new byte to the LSByte
	
	if (frame_sync2 == 0x02 && frame_sync1 == 0xCF){
	   frame_sync = YES;	   			   //if frame sync has been received, put the rest of data in the array
	   receive_in = 0;					   //reset index
	   }
	 }   
 
 else if (frame_sync == YES){
 	if (receive_in < 134){
	   SPI_data_buffer[receive_in] = SPDR;		//if frame sync has been received load buffer
	   receive_in++;				  			//increment index
	   }
	else{
	   SPI_data_buffer[135] = SPDR;				//if frame sync has been received load buffer
	   frame_sync = NO;		  					//look for next frame sync
	   buffer_full = YES;						//buffer is full, allow for translation
	   }
	}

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
/*  This is the section for the SPI								*/
/****************************************************************/
void SPI_translation(void)
{
 if (buffer_full == YES){
 	RAW_bitstream_format1 = RAW_bitstream_format;
	RAW_dolby_frame_rate1 = RAW_dolby_frame_rate;
	RAW_program_configuration1 = RAW_program_configuration;
	RAW_dolby_digital_data_rate1 = RAW_dolby_digital_data_rate;
	
	RAW_bitstream_format = BITSTREAM_FORMAT_MASK & SPI_data_buffer[0];
	RAW_dolby_frame_rate = DOLBY_FRAME_RATE_MASK & SPI_data_buffer[0];
	RAW_program_configuration = PROGRAM_CONFIGURATION_MASK & SPI_data_buffer[3];
	RAW_dolby_digital_data_rate = DOLBY_DATA_RATE_MASK & SPI_data_buffer[29];
	
	if (RAW_bitstream_format != RAW_bitstream_format1)
	   update_bitstream_format = YES;
	if (RAW_dolby_frame_rate != RAW_dolby_frame_rate1)
	   update_dolby_frame_rate = YES;
	if (RAW_program_configuration != RAW_program_configuration1)
	   update_program_configuration = YES;
	if (RAW_dolby_digital_data_rate != RAW_dolby_digital_data_rate)
	   update_dolby_digital_data_rate = YES;
	      
	}
}
/****************************************************************/
void Metadata_translation(void)
{
 Dolby_Frame_Rate_Conversion();
 Dolby_Bitstream_Format_Conversion();
 Dolby_Program_Configuration_Conversion();
 
 if (update_lcd == YES){
 	OPTREX_lcd_display(line1, line2);
 	update_lcd = NO;
	}
 
}

/****************************************************************/
void Dolby_Frame_Rate_Conversion(void)
{
 	switch(RAW_dolby_frame_rate){
 	  case 0:					  //Non Dolby E
	  	   *(line2 + Frame_Offset) = SPACE;
	  	   *(line2 + Frame_Offset + 1) = SPACE;
	 	   *(line2 + Frame_Offset + 2) = SPACE;
	 	   *(line2 + Frame_Offset + 3) = SPACE;
	  	   *(line2 + Frame_Offset + 4) = SPACE;
	  	   break;
	  case 1:					  //NTSC film
	  	   *(line2 + Frame_Offset) = NO2;
	  	   *(line2 + Frame_Offset + 1) = NO3;
	  	   *(line2 + Frame_Offset + 2) = DOT;
	  	   *(line2 + Frame_Offset + 3) = NO9;
	  	   *(line2 + Frame_Offset + 4) = NO8;
	  	   break;
	  case 2:					  //film
	  	   *(line2 + Frame_Offset) = NO2;
	  	   *(line2 + Frame_Offset + 1) = NO4;
	  	   *(line2 + Frame_Offset + 2) = DOT;
	  	   *(line2 + Frame_Offset + 3) = NO0;
	  	   *(line2 + Frame_Offset + 4) = NO0;
	  	   break;
	  case 3:					  //PAL
	  	   *(line2 + Frame_Offset) = NO2;
	  	   *(line2 + Frame_Offset + 1) = NO5;
	  	   *(line2 + Frame_Offset + 2) = DOT;
	  	   *(line2 + Frame_Offset + 3) = NO0;
	  	   *(line2 + Frame_Offset + 4) = NO0;
	  	   break;
	  case 4:					  //NTSC 
	  	   *(line2 + Frame_Offset) = NO2;
	  	   *(line2 + Frame_Offset + 1) = NO9;
	  	   *(line2 + Frame_Offset + 2) = DOT;
	  	   *(line2 + Frame_Offset + 3) = NO9;
	  	   *(line2 + Frame_Offset + 4) = NO7;
	  	   break;
	  default:				  //Other
	  	   *(line2 + Frame_Offset) = NO3;
	  	   *(line2 + Frame_Offset + 1) = NO0;
	  	   *(line2 + Frame_Offset + 2) = DOT;
	  	   *(line2 + Frame_Offset + 3) = NO0;
	  	   *(line2 + Frame_Offset + 4) = NO0;
	  	   }
	
	  if (update_dolby_frame_rate == YES){
 	  	 update_dolby_frame_rate = NO;
		 update_lcd = YES;
	  	 }
}
/****************************************************************/
void Dolby_Program_Configuration_Conversion(void)
{
 	switch(RAW_program_configuration){
 	  case 0:					  //5.1
	  	   *(line2 + Program_Offset) = NO5;
	  	   *(line2 + Program_Offset + 1) = DOT;
	 	   *(line2 + Program_Offset + 2) = NO1;
	 	   *(line2 + Program_Offset + 3) = PLUS;
	  	   *(line2 + Program_Offset + 4) = NO2;
	  	   *(line2 + Program_Offset + 5) = SPACE;
	  	   *(line2 + Program_Offset + 6) = SPACE;
	  	   break;
	  case 1:					  //5.1+1+1
	  	   *(line2 + Program_Offset) = NO5;
	  	   *(line2 + Program_Offset + 1) = DOT;
	 	   *(line2 + Program_Offset + 2) = NO1;
	 	   *(line2 + Program_Offset + 3) = PLUS;
	  	   *(line2 + Program_Offset + 4) = NO1;
	  	   *(line2 + Program_Offset + 5) = PLUS;
	  	   *(line2 + Program_Offset + 6) = NO1;
	  	   break;
	  case 2:					  //4+4
	  	   *(line2 + Program_Offset) = SPACE;
	  	   *(line2 + Program_Offset + 1) = SPACE;
	 	   *(line2 + Program_Offset + 2) = NO4;
	 	   *(line2 + Program_Offset + 3) = PLUS;
	  	   *(line2 + Program_Offset + 4) = NO4;
	  	   *(line2 + Program_Offset + 5) = SPACE;
	  	   *(line2 + Program_Offset + 6) = SPACE;
	  	   break;
	  case 3:					  //4+2+2
	  	   *(line2 + Program_Offset) = SPACE;
	  	   *(line2 + Program_Offset + 1) = NO4;
	 	   *(line2 + Program_Offset + 2) = PLUS;
	 	   *(line2 + Program_Offset + 3) = NO2;
	  	   *(line2 + Program_Offset + 4) = PLUS;
	  	   *(line2 + Program_Offset + 5) = NO2;
	  	   *(line2 + Program_Offset + 6) = SPACE;
	  	   break;
	  case 4:					  //4+2+1+1
	  	   *(line2 + Program_Offset) = NO4;
	  	   *(line2 + Program_Offset + 1) = PLUS;
	 	   *(line2 + Program_Offset + 2) = NO2;
	 	   *(line2 + Program_Offset + 3) = PLUS;
	  	   *(line2 + Program_Offset + 4) = NO1;
	  	   *(line2 + Program_Offset + 5) = PLUS;
	  	   *(line2 + Program_Offset + 6) = NO1;
	  	   break;
	  case 5:					  //4+4x1
	  	   *(line2 + Program_Offset) = NO4;
	  	   *(line2 + Program_Offset + 1) = PLUS;
	 	   *(line2 + Program_Offset + 2) = NO4;
	 	   *(line2 + Program_Offset + 3) = chx;
	  	   *(line2 + Program_Offset + 4) = NO1;
	  	   *(line2 + Program_Offset + 5) = SPACE;
	  	   *(line2 + Program_Offset + 6) = SPACE;
	  	   break;
	  case 6:					  //4x2
	  	   *(line2 + Program_Offset) = SPACE;
	  	   *(line2 + Program_Offset + 1) = SPACE;
	 	   *(line2 + Program_Offset + 2) = NO4;
	 	   *(line2 + Program_Offset + 3) = chx;
	  	   *(line2 + Program_Offset + 4) = NO2;
	  	   *(line2 + Program_Offset + 5) = SPACE;
	  	   *(line2 + Program_Offset + 6) = SPACE;
	  	   break;
	  case 7:					  //3x2+2x1
	  	   *(line2 + Program_Offset) = NO3;
	  	   *(line2 + Program_Offset + 1) = chx;
	 	   *(line2 + Program_Offset + 2) = NO2;
	 	   *(line2 + Program_Offset + 3) = PLUS;
	  	   *(line2 + Program_Offset + 4) = NO2;
	  	   *(line2 + Program_Offset + 5) = chx;
	  	   *(line2 + Program_Offset + 6) = NO1;
	  	   break;
	  case 8:					  //2x2+4x1
	  	   *(line2 + Program_Offset) = NO2;
	  	   *(line2 + Program_Offset + 1) = chx;
	 	   *(line2 + Program_Offset + 2) = NO2;
	 	   *(line2 + Program_Offset + 3) = PLUS;
	  	   *(line2 + Program_Offset + 4) = NO4;
	  	   *(line2 + Program_Offset + 5) = chx;
	  	   *(line2 + Program_Offset + 6) = NO1;
	  	   break;
	  case 9:					  //2+6x1
	  	   *(line2 + Program_Offset) = NO2;
	  	   *(line2 + Program_Offset + 1) = PLUS;
	 	   *(line2 + Program_Offset + 2) = NO6;
	 	   *(line2 + Program_Offset + 3) = chx;
	  	   *(line2 + Program_Offset + 4) = NO1;
	  	   *(line2 + Program_Offset + 5) = SPACE;
	  	   *(line2 + Program_Offset + 6) = SPACE;
	  	   break;
	  case 10:					  //8x1
	  	   *(line2 + Program_Offset) = SPACE;
	  	   *(line2 + Program_Offset + 1) = SPACE;
	 	   *(line2 + Program_Offset + 2) = NO8;
	 	   *(line2 + Program_Offset + 3) = chx;
	  	   *(line2 + Program_Offset + 4) = NO1;
	  	   *(line2 + Program_Offset + 5) = SPACE;
	  	   *(line2 + Program_Offset + 6) = SPACE;
	  	   break;
	  case 11:					  //5.1
	  	   *(line2 + Program_Offset) = SPACE;
	  	   *(line2 + Program_Offset + 1) = SPACE;
	 	   *(line2 + Program_Offset + 2) = NO5;
	 	   *(line2 + Program_Offset + 3) = DOT;
	  	   *(line2 + Program_Offset + 4) = NO1;
	  	   *(line2 + Program_Offset + 5) = SPACE;
	  	   *(line2 + Program_Offset + 6) = SPACE;
	  	   break;
	  case 12:					  //4+2
	  	   *(line2 + Program_Offset) = SPACE;
	  	   *(line2 + Program_Offset + 1) = SPACE;
	 	   *(line2 + Program_Offset + 2) = NO4;
	 	   *(line2 + Program_Offset + 3) = PLUS;
	  	   *(line2 + Program_Offset + 4) = NO2;
	  	   *(line2 + Program_Offset + 5) = SPACE;
	  	   *(line2 + Program_Offset + 6) = SPACE;
	  	   break;
	  case 13:					  //4+1+1
	  	   *(line2 + Program_Offset) = SPACE;
	  	   *(line2 + Program_Offset + 1) = NO4;
	 	   *(line2 + Program_Offset + 2) = PLUS;
	 	   *(line2 + Program_Offset + 3) = NO1;
	  	   *(line2 + Program_Offset + 4) = PLUS;
	  	   *(line2 + Program_Offset + 5) = NO1;
	  	   *(line2 + Program_Offset + 6) = SPACE;
	  	   break;
	  default:				  //non-dolby e
	  	   *(line2 + Program_Offset) = SPACE;
	  	   *(line2 + Program_Offset + 1) = SPACE;
	 	   *(line2 + Program_Offset + 2) = SPACE;
	 	   *(line2 + Program_Offset + 3) = SPACE;
	  	   *(line2 + Program_Offset + 4) = SPACE;
	  	   *(line2 + Program_Offset + 5) = SPACE;
	  	   *(line2 + Program_Offset + 6) = SPACE;
	  	   }

	if (update_program_configuration == YES){
 	   update_program_configuration = NO;
	   update_lcd = YES;
	   }
}
/****************************************************************/
void Dolby_Digital_Data_Rate_Conversion(void)
{
 	switch(RAW_dolby_digital_data_rate){
 	  case 0:					  //32 kbps
	  	   *(line2 + Program_Offset) = NO3;
	  	   *(line2 + Program_Offset + 1) = NO2;
	 	   *(line2 + Program_Offset + 2) = SPACE;
	 	   *(line2 + Program_Offset + 3) = chk;
	  	   *(line2 + Program_Offset + 4) = chb;
	  	   *(line2 + Program_Offset + 5) = chp;
	  	   *(line2 + Program_Offset + 6) = chs;
	  	   break;
	  case 1:					  //40 kbps
	  	   *(line2 + Program_Offset) = NO4;
	  	   *(line2 + Program_Offset + 1) = NO0;
	 	   *(line2 + Program_Offset + 2) = SPACE;
	 	   *(line2 + Program_Offset + 3) = chk;
	  	   *(line2 + Program_Offset + 4) = chb;
	  	   *(line2 + Program_Offset + 5) = chp;
	  	   *(line2 + Program_Offset + 6) = chs;
	  	   break;
	  case 2:					  //48
	  	   *(line2 + Program_Offset) = NO4;
	  	   *(line2 + Program_Offset + 1) = NO8;
	 	   *(line2 + Program_Offset + 2) = SPACE;
	 	   *(line2 + Program_Offset + 3) = chk;
	  	   *(line2 + Program_Offset + 4) = chb;
	  	   *(line2 + Program_Offset + 5) = chp;
	  	   *(line2 + Program_Offset + 6) = chs;
	  	   break;
	  case 3:					  //56
	  	   *(line2 + Program_Offset) = NO5;
	  	   *(line2 + Program_Offset + 1) = NO6;
	 	   *(line2 + Program_Offset + 2) = SPACE;
	 	   *(line2 + Program_Offset + 3) = chk;
	  	   *(line2 + Program_Offset + 4) = chb;
	  	   *(line2 + Program_Offset + 5) = chp;
	  	   *(line2 + Program_Offset + 6) = chs;
	  	   break;
	  case 4:					  //64
	  	   *(line2 + Program_Offset) = NO6;
	  	   *(line2 + Program_Offset + 1) = NO4;
	 	   *(line2 + Program_Offset + 2) = SPACE;
	 	   *(line2 + Program_Offset + 3) = chk;
	  	   *(line2 + Program_Offset + 4) = chb;
	  	   *(line2 + Program_Offset + 5) = chp;
	  	   *(line2 + Program_Offset + 6) = chs;
	  	   break;
	  case 5:					  //80
	  	   *(line2 + Program_Offset) = NO8;
	  	   *(line2 + Program_Offset + 1) = NO0;
	 	   *(line2 + Program_Offset + 2) = SPACE;
	 	   *(line2 + Program_Offset + 3) = chk;
	  	   *(line2 + Program_Offset + 4) = chb;
	  	   *(line2 + Program_Offset + 5) = chp;
	  	   *(line2 + Program_Offset + 6) = chs;
	  	   break;
	  case 6:					  //96 kbps
	  	   *(line2 + Program_Offset) = NO9;
	  	   *(line2 + Program_Offset + 1) = NO6;
	 	   *(line2 + Program_Offset + 2) = SPACE;
	 	   *(line2 + Program_Offset + 3) = chk;
	  	   *(line2 + Program_Offset + 4) = chb;
	  	   *(line2 + Program_Offset + 5) = chp;
	  	   *(line2 + Program_Offset + 6) = chs;
	  	   break;
	  case 7:					  //112
	  	   *(line2 + Program_Offset) = NO1;
	  	   *(line2 + Program_Offset + 1) = NO1;
	 	   *(line2 + Program_Offset + 2) = NO2;
	 	   *(line2 + Program_Offset + 3) = chk;
	  	   *(line2 + Program_Offset + 4) = chb;
	  	   *(line2 + Program_Offset + 5) = chp;
	  	   *(line2 + Program_Offset + 6) = chs;
	  	   break;
	  case 8:					  //128
	  	   *(line2 + Program_Offset) = NO1;
	  	   *(line2 + Program_Offset + 1) = NO2;
	 	   *(line2 + Program_Offset + 2) = NO8;
	 	   *(line2 + Program_Offset + 3) = chk;
	  	   *(line2 + Program_Offset + 4) = chb;
	  	   *(line2 + Program_Offset + 5) = chp;
	  	   *(line2 + Program_Offset + 6) = chs;
	  	   break;
	  case 9:					  //160
	  	   *(line2 + Program_Offset) = NO1;
	  	   *(line2 + Program_Offset + 1) = NO6;
	 	   *(line2 + Program_Offset + 2) = NO0;
	 	   *(line2 + Program_Offset + 3) = chk;
	  	   *(line2 + Program_Offset + 4) = chb;
	  	   *(line2 + Program_Offset + 5) = chp;
	  	   *(line2 + Program_Offset + 6) = chs;
	  	   break;
	  case 10:					  //192
	  	   *(line2 + Program_Offset) = NO1;
	  	   *(line2 + Program_Offset + 1) = NO9;
	 	   *(line2 + Program_Offset + 2) = NO2;
	 	   *(line2 + Program_Offset + 3) = chk;
	  	   *(line2 + Program_Offset + 4) = chb;
	  	   *(line2 + Program_Offset + 5) = chp;
	  	   *(line2 + Program_Offset + 6) = chs;
	  	   break;
	  case 11:					  //224
	  	   *(line2 + Program_Offset) = NO2;
	  	   *(line2 + Program_Offset + 1) = NO2;
	 	   *(line2 + Program_Offset + 2) = NO4;
	 	   *(line2 + Program_Offset + 3) = chk;
	  	   *(line2 + Program_Offset + 4) = chb;
	  	   *(line2 + Program_Offset + 5) = chp;
	  	   *(line2 + Program_Offset + 6) = chs;
	  	   break;
	  case 12:					  //256
	  	   *(line2 + Program_Offset) = NO2;
	  	   *(line2 + Program_Offset + 1) = NO5;
	 	   *(line2 + Program_Offset + 2) = NO6;
	 	   *(line2 + Program_Offset + 3) = chk;
	  	   *(line2 + Program_Offset + 4) = chb;
	  	   *(line2 + Program_Offset + 5) = chp;
	  	   *(line2 + Program_Offset + 6) = chs;
	  	   break;
	  case 13:					  //320
	  	   *(line2 + Program_Offset) = NO3;
	  	   *(line2 + Program_Offset + 1) = NO2;
	 	   *(line2 + Program_Offset + 2) = NO0;
	 	   *(line2 + Program_Offset + 3) = chk;
	  	   *(line2 + Program_Offset + 4) = chb;
	  	   *(line2 + Program_Offset + 5) = chp;
	  	   *(line2 + Program_Offset + 6) = chs;
	  	   break;
	  case 14:					  //384
	  	   *(line2 + Program_Offset) = NO3;
	  	   *(line2 + Program_Offset + 1) = NO8;
	 	   *(line2 + Program_Offset + 2) = NO4;
	 	   *(line2 + Program_Offset + 3) = chk;
	  	   *(line2 + Program_Offset + 4) = chb;
	  	   *(line2 + Program_Offset + 5) = chp;
	  	   *(line2 + Program_Offset + 6) = chs;
	  	   break;
	  case 15:					  //448
	  	   *(line2 + Program_Offset) = NO4;
	  	   *(line2 + Program_Offset + 1) = NO4;
	 	   *(line2 + Program_Offset + 2) = NO8;
	 	   *(line2 + Program_Offset + 3) = chk;
	  	   *(line2 + Program_Offset + 4) = chb;
	  	   *(line2 + Program_Offset + 5) = chp;
	  	   *(line2 + Program_Offset + 6) = chs;
	  	   break;
	  case 16:					  //512
	  	   *(line2 + Program_Offset) = NO5;
	  	   *(line2 + Program_Offset + 1) = NO1;
	 	   *(line2 + Program_Offset + 2) = NO2;
	 	   *(line2 + Program_Offset + 3) = chk;
	  	   *(line2 + Program_Offset + 4) = chb;
	  	   *(line2 + Program_Offset + 5) = chp;
	  	   *(line2 + Program_Offset + 6) = chs;
	  	   break;
	  case 17:					  //576
	  	   *(line2 + Program_Offset) = NO5;
	  	   *(line2 + Program_Offset + 1) = NO7;
	 	   *(line2 + Program_Offset + 2) = NO6;
	 	   *(line2 + Program_Offset + 3) = chk;
	  	   *(line2 + Program_Offset + 4) = chb;
	  	   *(line2 + Program_Offset + 5) = chp;
	  	   *(line2 + Program_Offset + 6) = chs;
	  	   break;
	   case 18:					  //640
	  	   *(line2 + Program_Offset) = NO6;
	  	   *(line2 + Program_Offset + 1) = NO4;
	 	   *(line2 + Program_Offset + 2) = NO0;
	 	   *(line2 + Program_Offset + 3) = chk;
	  	   *(line2 + Program_Offset + 4) = chb;
	  	   *(line2 + Program_Offset + 5) = chp;
	  	   *(line2 + Program_Offset + 6) = chs;
	  	   break;
	  default:				  //NOT SPECIFIED
	  	   *(line2 + Program_Offset) = NO3;
	  	   *(line2 + Program_Offset + 1) = NO8;
	 	   *(line2 + Program_Offset + 2) = NO4;
	 	   *(line2 + Program_Offset + 3) = chk;
	  	   *(line2 + Program_Offset + 4) = chb;
	  	   *(line2 + Program_Offset + 5) = chp;
	  	   *(line2 + Program_Offset + 6) = chs;
	  	   }

	if (update_dolby_digital_data_rate == YES){
 	   update_dolby_digital_data_rate = NO;
	   update_lcd = YES;
	   }
}
/****************************************************************/
void Dolby_Bitstream_Format_Conversion(void)
{
 	switch(RAW_bitstream_format){
 	  case 0:					  //Dolby D 32-bit
	  	   *(line1 + Bitstream_Offset) = chD;
	  	   *(line1 + Bitstream_Offset + 1) = cho;
	 	   *(line1 + Bitstream_Offset + 2) = chl;
	 	   *(line1 + Bitstream_Offset + 3) = chb;
	  	   *(line1 + Bitstream_Offset + 4) = chy;
		   *(line1 + Bitstream_Offset + 5) = SPACE;
	 	   *(line1 + Bitstream_Offset + 6) = chD;
	  	   *(line1 + Bitstream_Offset + 7) = chi;
	  	   *(line1 + Bitstream_Offset + 8) = chg;
	 	   *(line1 + Bitstream_Offset + 9) = chi;
	 	   *(line1 + Bitstream_Offset + 10) = cht;
	  	   *(line1 + Bitstream_Offset + 11) = cha;
		   *(line1 + Bitstream_Offset + 12) = chl;
	 	   *(line1 + Bitstream_Offset + 13) = SPACE;
	 	   
		   break;
	  case 0x10:					  //Dolby D 16-bit ch 1
	   	   *(line1 + Bitstream_Offset) = chD;
	  	   *(line1 + Bitstream_Offset + 1) = cho;
	 	   *(line1 + Bitstream_Offset + 2) = chl;
	 	   *(line1 + Bitstream_Offset + 3) = chb;
	  	   *(line1 + Bitstream_Offset + 4) = chy;
		   *(line1 + Bitstream_Offset + 5) = SPACE;
	 	   *(line1 + Bitstream_Offset + 6) = chD;
	  	   *(line1 + Bitstream_Offset + 7) = chi;
	  	   *(line1 + Bitstream_Offset + 8) = chg;
	 	   *(line1 + Bitstream_Offset + 9) = chi;
	 	   *(line1 + Bitstream_Offset + 10) = cht;
	  	   *(line1 + Bitstream_Offset + 11) = cha;
		   *(line1 + Bitstream_Offset + 12) = chl;
	 	   *(line1 + Bitstream_Offset + 13) = SPACE;
	 	   
		   break;
	  case 0x20:					  //Dolby D 16-bit ch 2
	  	   *(line1 + Bitstream_Offset) = chD;
	  	   *(line1 + Bitstream_Offset + 1) = cho;
	 	   *(line1 + Bitstream_Offset + 2) = chl;
	 	   *(line1 + Bitstream_Offset + 3) = chb;
	  	   *(line1 + Bitstream_Offset + 4) = chy;
		   *(line1 + Bitstream_Offset + 5) = SPACE;
	 	   *(line1 + Bitstream_Offset + 6) = chD;
	  	   *(line1 + Bitstream_Offset + 7) = chi;
	  	   *(line1 + Bitstream_Offset + 8) = chg;
	 	   *(line1 + Bitstream_Offset + 9) = chi;
	 	   *(line1 + Bitstream_Offset + 10) = cht;
	  	   *(line1 + Bitstream_Offset + 11) = cha;
		   *(line1 + Bitstream_Offset + 12) = chl;
	 	   *(line1 + Bitstream_Offset + 13) = SPACE;
	 	   
		   break;
	  case 0x30:					  //Dolby D 16-bit ch 1 & 2
	  	   *(line1 + Bitstream_Offset) = chD;
	  	   *(line1 + Bitstream_Offset + 1) = cho;
	 	   *(line1 + Bitstream_Offset + 2) = chl;
	 	   *(line1 + Bitstream_Offset + 3) = chb;
	  	   *(line1 + Bitstream_Offset + 4) = chy;
		   *(line1 + Bitstream_Offset + 5) = SPACE;
	 	   *(line1 + Bitstream_Offset + 6) = chD;
	  	   *(line1 + Bitstream_Offset + 7) = chi;
	  	   *(line1 + Bitstream_Offset + 8) = chg;
	 	   *(line1 + Bitstream_Offset + 9) = chi;
	 	   *(line1 + Bitstream_Offset + 10) = cht;
	  	   *(line1 + Bitstream_Offset + 11) = cha;
		   *(line1 + Bitstream_Offset + 12) = chl;
	 	   *(line1 + Bitstream_Offset + 13) = SPACE;
	 	   
		   break;
	  case 0x40:					  //Dolby E 24-bit 
	  	   *(line1 + Bitstream_Offset) = chD;
	  	   *(line1 + Bitstream_Offset + 1) = cho;
	 	   *(line1 + Bitstream_Offset + 2) = chl;
	 	   *(line1 + Bitstream_Offset + 3) = chb;
	  	   *(line1 + Bitstream_Offset + 4) = chy;
		   *(line1 + Bitstream_Offset + 5) = SPACE;
	 	   *(line1 + Bitstream_Offset + 6) = chE;
	  	   *(line1 + Bitstream_Offset + 7) = SPACE;
	  	   *(line1 + Bitstream_Offset + 8) = NO2;
	 	   *(line1 + Bitstream_Offset + 9) = NO4;
	 	   *(line1 + Bitstream_Offset + 10) = SPACE;
	  	   *(line1 + Bitstream_Offset + 11) = chb;
		   *(line1 + Bitstream_Offset + 12) = chi;
	 	   *(line1 + Bitstream_Offset + 13) = cht;
	 	   
		   break;
	  case 0x50:					  //Dolby E 20-bit 
	  	   *(line1 + Bitstream_Offset) = chD;
	  	   *(line1 + Bitstream_Offset + 1) = cho;
	 	   *(line1 + Bitstream_Offset + 2) = chl;
	 	   *(line1 + Bitstream_Offset + 3) = chb;
	  	   *(line1 + Bitstream_Offset + 4) = chy;
		   *(line1 + Bitstream_Offset + 5) = SPACE;
	 	   *(line1 + Bitstream_Offset + 6) = chE;
	  	   *(line1 + Bitstream_Offset + 7) = SPACE;
	  	   *(line1 + Bitstream_Offset + 8) = NO2;
	 	   *(line1 + Bitstream_Offset + 9) = NO0;
	 	   *(line1 + Bitstream_Offset + 10) = SPACE;
	  	   *(line1 + Bitstream_Offset + 11) = chb;
		   *(line1 + Bitstream_Offset + 12) = chi;
	 	   *(line1 + Bitstream_Offset + 13) = cht;
	 	   
		   break;
	   case 0x60:					  //Dolby E 16-bit 
	  	   *(line1 + Bitstream_Offset) = chD;
	  	   *(line1 + Bitstream_Offset + 1) = cho;
	 	   *(line1 + Bitstream_Offset + 2) = chl;
	 	   *(line1 + Bitstream_Offset + 3) = chb;
	  	   *(line1 + Bitstream_Offset + 4) = chy;
		   *(line1 + Bitstream_Offset + 5) = SPACE;
	 	   *(line1 + Bitstream_Offset + 6) = chE;
	  	   *(line1 + Bitstream_Offset + 7) = SPACE;
	  	   *(line1 + Bitstream_Offset + 8) = NO1;
	 	   *(line1 + Bitstream_Offset + 9) = NO6;
	 	   *(line1 + Bitstream_Offset + 10) = SPACE;
	  	   *(line1 + Bitstream_Offset + 11) = chb;
		   *(line1 + Bitstream_Offset + 12) = chi;
	 	   *(line1 + Bitstream_Offset + 13) = cht;
	 	   
		   break;
	  default:				  //PCM
	  	   *(line1 + Bitstream_Offset) = SPACE;
	  	   *(line1 + Bitstream_Offset + 1) = SPACE;
	 	   *(line1 + Bitstream_Offset + 2) = SPACE;
	 	   *(line1 + Bitstream_Offset + 3) = SPACE;
	  	   *(line1 + Bitstream_Offset + 4) = SPACE;
		   *(line1 + Bitstream_Offset + 5) = SPACE;
	 	   *(line1 + Bitstream_Offset + 6) = chP;
	  	   *(line1 + Bitstream_Offset + 7) = chC;
	  	   *(line1 + Bitstream_Offset + 8) = chM;
	 	   *(line1 + Bitstream_Offset + 9) = SPACE;
	 	   *(line1 + Bitstream_Offset + 10) = SPACE;
	  	   *(line1 + Bitstream_Offset + 11) = SPACE;
		   *(line1 + Bitstream_Offset + 12) = SPACE;
	 	   *(line1 + Bitstream_Offset + 13) = SPACE;
	 	   }
	
	if (update_bitstream_format == YES){
 	   update_bitstream_format = NO;
	   update_lcd = YES;
	   }
}
/****************************************************************/
void BLANK_DISPLAY(void)
{
 unsigned char i;
 
 for (i=0;i<N;i++)
		*(line1 + i) = SPACE;			//clear line1

 for (i=0;i<N;i++)
		*(line2 + i) = SPACE;			//clear line2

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
	 		
	 //line1 = av_line1; 			  // let line1 of display be Audio Volume
	 //line2 = av_line2;			  // let line2 of display be D1 0
	 
	 //OPTREX_lcd_display(line1,line2);
	 
//	 MODE = 2;
	 BLANK_DISPLAY();
	  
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
			
			SPI_translation();						//this routine translates the data for the SPI
			Metadata_translation();					//this routine translates the metadata
						
			//audio = audio_update(audio);			//this routine updates the audio input data
			//volume = volume_update(volume);			//this routine updates the volume data
			//update_display(audio, volume);			//this routine updates the display with the current input and volume data
						
			// this section is for the uart0
			
			//UART0_com_check(); 	   	   	   			//this routine restarts communication if data not received
			//UART0_setup();							//this routine sets up the data to be transmitted to DOLBY board
			//UART0_transmit_counter();				//this routine spaces the data to be transmitted since it is multiple data
			//uart_data0 = UART0_receive();	  		//this routine receives the data from DOLBY board
			//UART0_buffer();
			//uart_valid0 = UART0_translate();			//this routine translates the data from DOLBY board
			
			// this section is for the uart1
			
			//UART1_buffer();
			//UART1_com_check(); 	   	   	   			//this routine restarts communication if data not received
			//UART1_setup(level);						//this routine setups the data to be transmitted to DOLBY board
			//UART1_transmit_counter();				//this routine spaces the data to be transmitted since it is multiple data
			//uart_data1 = UART1_receive();	  		//this routine receives the data from DOLBY board
			//uart_valid1 = UART1_translate();			//this routine translates the data from DOLBY board
			}
}	