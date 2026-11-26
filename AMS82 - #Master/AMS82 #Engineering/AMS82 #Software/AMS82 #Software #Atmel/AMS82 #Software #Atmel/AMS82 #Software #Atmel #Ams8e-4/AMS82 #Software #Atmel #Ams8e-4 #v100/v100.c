//Ams8e-4 V1.00 Standard
//October 21, 2004


#include <iom128v.h>	//The ATMEGA128 header file supplied by ICC AVR
#include <macros.h>		//The Asm-to-C header file for common functions such as NOP, WDR etc.
#include <eeprom.h>		//The EEPROM read and write functions

/*******************************************************************/
/*	These are declarations of Constants 			   			   */
/*******************************************************************/
/* number of characters per line in display 8 CHARACTERS PLUS NULL*/

#define N 	 				 9	   
#define DISPLAY_MASK		 0xF8
#define PUSHBUTTON_MASK 	 0xFF
#define PRESET_MASK			 0xA9
#define UART_RECEIVE_BUFFER	 64
#define UART_TRANSMIT_BUFFER 32


/* offsets used for displays */

#define Volume_Offset 		 0
#define Audio_Offset 		 0
#define Com_Offset			 0
#define Type_Offset		 	 0
#define Video_Offset	 	 0
#define Error_Offset	 	 0
#define NoLock_Offset	 	 0
#define Preset_Offset		 7
#define Gain_Offset			 2

/* parameters for encoders and backlight and uart */

#define Volume_Max		   	     255
#define Volume_Min 		   		 0
#define AUDIO_SOURCE_MAX   		 SDI34
#define AUDIO_SOURCE_MIN   		 AES75
#define REFERENCE_Max      		AES110
#define REFERENCE_Min      		INTERNAL
#define backlight_on	   		5
#define backlight_off	   		5
#define SWITCH1_DEBOUNCE   		255
#define SWITCH2_DEBOUNCE   	  	255
#define PUSHBUTTON_DEBOUNCE     255
#define ENCODER_MAX		   	    254
#define ENCODER_COUNTER	   	    20
#define FINE_THRESHOLD	   	    10
#define Communication_Counter   6000
#define Transmit_Counter	  	300
#define Audio_Level_Offset 	 	0
#define Audio_Level_Step   	 	2.55
#define UP				   	    1
#define DOWN			   	    2
//#define NO_ACTIVITY_THRESHOLD   16000
#define NO_ACTIVITY_THRESHOLD   8000
#define LARGE_INCREMENT			3
#define CHANNELS				8
#define GAIN_MAX_TRIM			30
#define GAIN_MIN_TRIM			0
//#define GAIN_MAX_VOLUME			+12
//#define GAIN_MIN_VOLUME			-128
#define KEY						0xAA
#define KEY_ADDRESS				255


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
#define POUND						0x23
#define EQUAL						0x3D
#define DOLLAR						0x24
#define ACK							0x06
#define PERCENT						0x25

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

#define NO							0
#define YES							1
#define LEFT						0
#define RIGHT						1
#define NOT_APPLICABLE				255
#define ADD							1
#define DELETE						0

#define ANALOG						0
#define AES75						1
#define AES110						2
#define SDI12						3
#define SDI34						4
#define INTERNAL					0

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

#define INFORMATION_SCREEN			0
#define SOURCE_SCREEN				1
#define REFERENCE_SCREEN			2
#define PRESET_SCREEN				3
#define VOLUME_SCREEN				10
#define MIX_CHANNEL_SCREEN			11
#define MIX_GAIN_SCREEN				12

#define PRESETA						0
#define PRESETB						1
#define PRESETC						2
#define PRESETD						3

#define CHANNEL1					0
#define CHANNEL2					1
#define CHANNEL3					2
#define CHANNEL4					3
#define CHANNEL5					4
#define CHANNEL6					5
#define CHANNEL7					6
#define CHANNEL8					7

#define SIEMENS_FLASH				PORTD |= 0x80
#define SIEMENS_RESET				PORTD |= 0x40
#define SIEMENS_WRITE				PORTE |= 0x40
#define SIEMENS_CHIPENABLE			PORTE |= 0x20
#define SIEMENS_READ				PORTE |= 0x80
#define NOT_SIEMENS_WRITE			PORTE &= ~0x40
#define NOT_SIEMENS_RESET			PORTD &= ~0x40
#define NOT_SIEMENS_FLASH			PORTD &= ~0x80
#define NOT_SIEMENS_CHIPENABLE		PORTE &= ~0x20

/*******************************************************************/
/*	These are declarations of Variables		   	   				   */
/*******************************************************************/
unsigned int switch1, switch2;	  	  		// these hold the status of the encoder switches
unsigned char encoder1_data, encoder2_data;	// these hold the status of all encoder I/O
unsigned char shaft_encoder1, shaft_encoder2;  // these hold the status of the encoder shaft
signed char encoder_action1, encoder_action2; // these hold the appropriate action as a result of the shaft encoder
unsigned char encoder_state1 = 0; // these hold the state machine status of the shaft encoder
unsigned char encoder_state2 = 0, encoder_state2_large = 0, encoder_state2_fine = 0; // these hold the state machine status of the shaft encoder
unsigned char counter = ENCODER_MAX, LARGE_change = 0, FINE_change = UP;	   	  // holds the data pertaining to the encoder counter which allows variance volume changing
unsigned char FINE_counter = 0;		 //holds the data pertaining to how many volumes made in a time frame

unsigned int com_counter0, transmit_counter0;
unsigned int com_counter1, transmit_counter1;

unsigned char data_available0 = YES, uart_byte0 = 4, uart_byte0_next = 4, uart_received_dollar = YES;
unsigned char information_refresh = NO;
unsigned char uart_rx_buffer0[UART_RECEIVE_BUFFER], uart_tx_buffer0[UART_TRANSMIT_BUFFER];
unsigned char uart_rx_index0 = UART_RECEIVE_BUFFER, uart_tx_index0 = 0, uart_received0 = 0;
unsigned char uart_tx_data0, uart_rx_data0, rx_index_temp0 = 0;
unsigned char tx_send_data0 = 0, rx_index0 = 0;
unsigned char uart_sort_data0 = 0, uart_new_data_sorted0 = 0;
unsigned char uart_received_POUND0 = NO, uart_received_DOLLAR0 = NO;
unsigned char translate_index0 = 0, POUND_index = 0, DOLLAR_index = 0;
unsigned char rx_buffer[12];

unsigned char no_com;
unsigned char command1 = chA, command2 = chB, command3 = NO1, command4;
unsigned char backlight=0, backlight_counter;

unsigned char mute=0, analog=0, digital=1, embedded=0;
unsigned char release1, switch1_counter;
unsigned char release2, switch2_counter;
unsigned char pb_release, pb_counter;

unsigned char preset=SPACE, preset_tally=0;
int preset_index=PRESETA;
unsigned char reference=INTERNAL;
unsigned char screen=INFORMATION_SCREEN, display=0, source=AES75, input=0x02, input_number = NO1;
unsigned char level=15, audio=0, volume=15, refresh, mute_level;
unsigned char display_max=0, display_min=0;
//int level = 76; //159 is equivalent to volume 30 (-18dB)
unsigned char screen_display=INFORMATION_SCREEN;

unsigned int activity_counter;

unsigned char pushbuttons, pb=NO, led_refresh=NO, leds, input_refresh=YES;
unsigned char analog_input_source=1, aes75_input_source=1, aes110_input_source=1, sdi12_input_source=1, sdi34_input_source=1;

unsigned char format = NO_LOCK, dialnorm = 100, configuration=0, speaker_mute=NO;
unsigned char format1 = NO_LOCK, dialnorm1 = 100, configuration1 = 0;
unsigned char reference_lock = YES;

unsigned char mix_channelsA[CHANNELS], mix_gainA[CHANNELS]; 
unsigned char mix_channelsB[CHANNELS], mix_gainB[CHANNELS]; 
unsigned char mix_channelsC[CHANNELS], mix_gainC[CHANNELS]; 
unsigned char mix_channelsD[CHANNELS], mix_gainD[CHANNELS]; 

unsigned char mix_information_change = NO;
unsigned char gain_index = CHANNEL1;
unsigned char user_change = NO;
 
char op_line1[] = {chW, chA, chR, chD, chB, chE, chC, chK, NULL};
char op_line2[] = {SPACE, SPACE, chA, chM, chS, NO8, SPACE, SPACE, NULL};
char op_line3[] = {SPACE, SPACE, chP, chR, chO, chT, chO, SPACE, NULL};
char line2[] =    {SPACE, SPACE, SPACE, chA, chE, chS, SPACE, SPACE, NULL};
char mute_temp[] = {SPACE, SPACE, chM, chu, cht, che, SPACE, SPACE, NULL};
char line4[] =    {SPACE, SPACE, SPACE, SPACE, SPACE, chV, cho, chl, NULL};
//char line5[] =    {VOLUME_BAR, VOLUME_BAR, VOLUME_BAR, VOLUME_BAR, VOLUME_BAR, VOLUME_BAR, SPACE, SPACE, NULL};
char information[] =    {SPACE, chN, cho, SPACE, chL, cho, chc, chk, NULL};
char loading[] = {VOLUME_BAR1, VOLUME_BAR2, VOLUME_BAR3, VOLUME_BAR4, VOLUME_BAR5, VOLUME_BAR5, VOLUME_BAR5, VOLUME_BAR5, NULL};
char ref_input[] =    {chR, che, chf, SPACE, SPACE, chI, chn, cht, NULL};
//char presets[] =    {chP, chr, che, chs, che, cht, SPACE, SPACE, NULL};
char presets[] =    {chM, cho, chn, SPACE, chA, chl, chl, SPACE, NULL};
char line5[] = {chV, cho, chl, EQUAL, SPACE, NO2, NO6, SPACE, NULL};
char mix_mode[] = {chM, chi, chx, chS, che, cht, chu, chp, NULL};
char gain[] = {chC, chh, SPACE, SPACE, SPACE, NO0, NO0, SPACE, NULL};
char save[] = {SPACE, SPACE, chS, chA, chV, chE, chD, SPACE, NULL};
char error[] = {SPACE, SPACE, chE, chr, chr, cho, chr, SPACE, NULL};
char no_com0[] = {SPACE, chN, cho, SPACE, chC, cho, chm, SPACE, NULL};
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
void UART0_setup(void);
void UART0_transmit_counter(void);
void UART0_transmit(unsigned char data);
void UART0_translate(unsigned char *data_BUFFER);
void UART0_com_check(void);
unsigned char UART0_receive(void);
void UART0_receive_buffer(unsigned char data);

void UART0_flush(void);

void uart1_init(void);

// these are the subroutines pertaining to the ENCODERS

unsigned char READ_ENCODER1(void);
unsigned char READ_ENCODER2(void);
unsigned char READ_SHAFT_ENCODER1(void);
unsigned char READ_SHAFT_ENCODER2(void);
void PROCESS_SHAFT_ENCODER1(unsigned char shaft);
void PROCESS_SHAFT_ENCODER2(unsigned char shaft);
void PROCESS_SHAFT_ENCODER2_FINE(unsigned char shaft);
void PROCESS_SHAFT_ENCODER2_LARGE(unsigned char shaft);
void TRANSLATE_ENCODER1(unsigned char encoder1);
void TRANSLATE_ENCODER2(unsigned char endcode2);
void TRANSLATE_SHAFT_ENCODER1(unsigned char encoder1);
void TRANSLATE_SHAFT_ENCODER2(unsigned char encoder2);
void SWITCH_ENCODER1(void);
void SWITCH_ENCODER2(void);
void SHAFT_ENCODER1(void);
void SHAFT_ENCODER2(void);
void DEBOUNCE_ENCODER1(void);
void DEBOUNCE_ENCODER2(void);

// these are the subroutines pertaining to the OPTREX LCD

void SIEMENS8_lcd_initialization(void);
void SIEMENS8_lcd_display(char *data1);
void SIEMENS8_lcd_write_data(unsigned char data, unsigned char address_counter);

// these are the subroutines pertaining to the EEPROM

void EEPROM_initialization(void);
/*void EEPROM_WRITE(unsigned char eeaddress, unsigned char eedata);
unsigned char EEPROM_READ(unsigned char eeaddress);*/

// these are the subroutines pertaining to data translation

void ACTIVITY_MONITOR(void);
unsigned char READ_SWITCHES(unsigned char data);
unsigned char OUTPUT_LEDS(unsigned char data, unsigned char mask);
unsigned char INVERT_DATA(unsigned char data);
void TRANSLATE_PUSHBUTTONS(unsigned char data);
void UPDATE_DISPLAY(void);
void DEBOUNCE_PUSHBUTTONS(void);
void TRANSLATE_SWITCHES(unsigned char data);
void PROCESS_PUSHBUTTONS(void);
unsigned char SOURCE_CHANGE(unsigned char input_source);
unsigned char SAVE_SOURCE(unsigned char data);
void SAVE_INPUT_SOURCE_INFORMATION(void);
void PROCESS_VOLUME_INFORMATION(unsigned char volume_level1);
void PROCESS_AUDIO_SOURCE(unsigned char audio_source1);
void LEFT_ENCODER_UPDATE(void);
void RIGHT_ENCODER_UPDATE(void);
void PROCESS_METADATA_INFORMATION(void);
void PROCESS_DOLBYDIGITAL_INFORMATION(void);
void PROCESS_DOLBYE_INFORMATION(void);
void PROCESS_DD_CONFIGURATION_INFORMATION(void);
void PROCESS_DE_CONFIGURATION_INFORMATION(void);
void PROCESS_DIALNORM_INFORMATION(unsigned char ProgramN);
void SIEMENS8_ROW_CREATOR(unsigned char udc_row_data);
void SIEMENS8_UDC_CREATOR(unsigned char udc_number, unsigned char udc_row);
void PROCESS_REFERENCE_SOURCE(void);
void PROCESS_PRESET_SOURCES(void);
void PROCESS_MIX_SOURCES(void);
void STORE_MIX_CHANNELS_VALUESA(unsigned char data1);
void STORE_MIX_CHANNELS_VALUESB(unsigned char data1);
void STORE_MIX_CHANNELS_VALUESC(unsigned char data1);
void STORE_MIX_CHANNELS_VALUESD(unsigned char data1);
void REFRESH_MIX_OUTPUT_LEDSA(void);
void REFRESH_MIX_OUTPUT_LEDSB(void);
void REFRESH_MIX_OUTPUT_LEDSC(void);
void REFRESH_MIX_OUTPUT_LEDSD(void);
void PROCESS_GAIN_SOURCESA(void);
void PROCESS_GAIN_SOURCESB(void);
void PROCESS_GAIN_SOURCESC(void);
void PROCESS_GAIN_SOURCESD(void);
void PROCESS_MIX_GAIN_VALUES(void);
signed char ISOLATE_ONES_DIGIT(signed char raw_data);
signed char ISOLATE_TENS_DIGIT(signed char raw_data);
void SAVE_MIX_IN_EEPROM(void);
void RECALL_MIX_FROM_EEPROM(void);
unsigned char RECALL(unsigned char offset);
void SAVE(unsigned char *data1, unsigned char *data2);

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
 	 //SEI();   				  //re-enable interrupts

 	 //all peripherals are now initialised
	 
	 SIEMENS8_lcd_initialization();
	 EEPROM_initialization();

	 // now the SIEMENS is initialized
	 
}
/****************************************************************/
void port_init(void)
{
 PORTA = 0x00;
 DDRA  = 0xFF;
 
 PORTB = 0xFF;
 DDRB  = 0x00;
 
 PORTC = 0x00; //m103 output only
 DDRC  = 0xFF;
 
 PORTD = 0x0F;
 DDRD  = 0xF0;
 
 PORTE = 0x1F;
 DDRE  = 0xE0;
 
 PORTF = 0xF3;
 DDRF  = 0x0C;
 
 PORTG = 0x00;
 DDRG  = 0x1F;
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

 PORTF |= 0x08; //set U15 to be TX
 PORTF &= ~0x04; //set U16 to be RX
 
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
 
 PORTF |= 0x20; //set U22 to be TX
 PORTF &= ~0x10; //set U23 to be RX
 
}
/****************************************************************/
void SIEMENS8_lcd_initialization(void)
{
	 SIEMENS_RESET;		// RESET is high					  
	 NOT_SIEMENS_CHIPENABLE;	// CE is high					  
	 NOT_SIEMENS_RESET;	// RESET is high					  
	 
	 wait_ms(10);
	 
	 SIEMENS_RESET;		// RESET is high					  
	 SIEMENS_CHIPENABLE;		// CE is low
	 
	 SIEMENS_FLASH;		// FL is high					  
	 
 	 NOT_SIEMENS_CHIPENABLE;	// CE is high					  
	 PORTG |= 0x10;		// A4 is high					  
	 PORTG &= ~0x08;	// A3 is low					  
	 
	 PORTC = 0x00;			// Control word

 	 NOT_SIEMENS_WRITE;	// WR is low					  
	 NOP();
	 SIEMENS_WRITE;		// WR is high					  

 	 SIEMENS_CHIPENABLE;		// CE is low
	 
	 SIEMENS8_UDC_CREATOR(1, UDC1);	// create character for UDC1
	 SIEMENS8_UDC_CREATOR(2, UDC2);	// create character for UDC2
	 SIEMENS8_UDC_CREATOR(3, UDC3);	// create character for UDC3
	 SIEMENS8_UDC_CREATOR(4, UDC4);	// create character for UDC4
	 SIEMENS8_UDC_CREATOR(5, UDC5);	// create character for UDC5
	 					  
}

/**** THIS IS THE END OF THE INITIALIZATION SUBROUTINES *********/

/****************************************************************/
/*	This is the section for the SIEMENS display subroutines  */
/****************************************************************/
void SIEMENS8_lcd_display(char *data1)
{
 unsigned char address_counter1=0;
 
	// insert lcd_display here
	 NOT_SIEMENS_CHIPENABLE;	// CE is high					  
	 
	 while (*data1) {
	 	 SIEMENS8_lcd_write_data(*data1, address_counter1);		//write to DD RAM
		 data1++;
		 address_counter1++;
		 }
	
	 SIEMENS_CHIPENABLE;		// CE is low					  

}
	 
/***************************************************************/
void SIEMENS8_lcd_write_data(unsigned char data, unsigned char address_counter)
{
 	 
	 //PORTG = DISPLAY_MASK; 
	 PORTG = address_counter | DISPLAY_MASK; //RAM address
	 
	 PORTC = data;		// DATA word

 	 NOT_SIEMENS_WRITE;	// WR is low					  
	 NOP();
	 SIEMENS_WRITE;		// WR is high					  

 	 
}
/***************************************************************/
void SIEMENS8_UDC_CREATOR(unsigned char udc_number, unsigned char udc_row)
{
 SIEMENS_RESET;			// RESET HIGH
 SIEMENS_FLASH;			// FLASH HIGH
 NOT_SIEMENS_CHIPENABLE; // CE is low
 
 PORTG = 0x00;		    // A4=0, A3=0					  
 
 PORTC = udc_number;	// SELECT UDC-X
 
 NOT_SIEMENS_WRITE;		// WR is low					  
 NOP();
 SIEMENS_WRITE;			// WR is high					  

 SIEMENS_CHIPENABLE;	// CE is high
 
 SIEMENS8_ROW_CREATOR(udc_row); // create 7 numbers
}
/*****************************************************************/
void SIEMENS8_ROW_CREATOR(unsigned char udc_row_data)
{
 unsigned char i = 0;
 
 while (i < 7){
 	   SIEMENS_RESET;			// RESET HIGH
 	   SIEMENS_FLASH;			// FLASH HIGH
 	   NOT_SIEMENS_CHIPENABLE; 	   // CE is low
 
 	   PORTG = 0x08 + i;		   // A4=0, A3=1
	   
 	   PORTC = udc_row_data;		   // SELECT UDC-1
 
 	   NOT_SIEMENS_WRITE;		   // WR is low					  
 	   NOP();
 	   SIEMENS_WRITE;			   // WR is high					  

 	   SIEMENS_CHIPENABLE;		   // CE is high
	   i++;
	   }
}

/*** THIS IS THE END OF THE SIEMENS LCD DISPLAY SUBROUTINES ******/
/***************************************************************/
/*	This is the section for the EEPROM subroutines			   */
/***************************************************************/
void EEPROM_initialization(void)
{
 // Reset the EEPROM control and data registers
 EEDR = 0;
 EECR = 0;
}
/***************************************************************
void EEPROM_WRITE(unsigned char eeaddress, unsigned char eedata)
{
 /* wait for completion of previous write *
 while (EECR & 0x02) // check if EEWE is 1
 	   WDR();

 /* set up address and data registers *
 EEARH = 0x00;
 EEARL = eeaddress;
 EEDR =  eedata;
 
 /* write logical zero to EEWE *
 EECR &= ~0x02;
 /* write logical one to EEMWE *
 EECR |= 0x04;
 /* start EEPROM write by setting EEWE *
 EECR |= 0x02;
 
}
/*************************************************************
unsigned char EEPROM_READ(unsigned char eeaddress)
{
 unsigned char eedata;
 
 /* wait for completion of previous write *
 while (EECR & 0x02)  // check EEWE is 1
 	   WDR();

 /* set up address register *
 EEARH = 0x00;
 EEARL = eeaddress;
 
 /* start EEPROM read by writing EERE *
 EECR |= 0x01;
 
 /* return data from data register *
 eedata = EEDR;
 
 return eedata;
}
/****************************************************************/
/*				This is the section for the SHAFT Encoder 1		*/
/****************************************************************/
void SWITCH_ENCODER1(void)
{
 encoder1_data = READ_ENCODER1();		 //read the encoder pins
 TRANSLATE_ENCODER1(encoder1_data);		 //this routine translates the encoder data
 DEBOUNCE_ENCODER1();					 //this routine debounces the encoder button 1
}
/*****************************************************************/

unsigned char READ_ENCODER1(void)
{
	 unsigned char i;
	 
	 /* Read Portc pins */

	 i = PINE;
	 
	 return i;
}	 
/**************************************************************/
void TRANSLATE_ENCODER1(unsigned char encoder1)
{
	 if ((encoder1 & 0x04) == 0){
	 	if (release1 == 0 && switch1 == 0){
		   switch1 = 1;	   // encoder1 switch is pressed
		   activity_counter = 0;
		   //volume_display = NO;
		   refresh = YES;
		   //source_display = YES;
		   input_refresh = YES;
		   
		   if (screen == INFORMATION_SCREEN){
		   	  SIEMENS8_lcd_display(line2);
			  screen = SOURCE_SCREEN;
			  screen_display = SOURCE_SCREEN;
			  }
		   else if (screen == SOURCE_SCREEN){
		   	  SIEMENS8_lcd_display(ref_input);
			  screen = REFERENCE_SCREEN;
			  reference = INTERNAL;
			  screen_display = REFERENCE_SCREEN;
			  }
		   else if (screen == REFERENCE_SCREEN){
		   	  SIEMENS8_lcd_display(information);
			  screen = INFORMATION_SCREEN;		// display the information configuration screen
			  display = CONFIGURATION;
			  screen_display = INFORMATION_SCREEN;
			  }
		   else if (screen == MIX_CHANNEL_SCREEN){
		   	  SIEMENS8_lcd_display(gain);
			  screen = MIX_GAIN_SCREEN;		// display the information configuration screen
			  screen_display = MIX_GAIN_SCREEN;
			  }
		   else if (screen == MIX_GAIN_SCREEN){
		   	  if (mix_information_change == YES){
			  	 // EEPROM Write Routine
				 SAVE_MIX_IN_EEPROM();
				 mix_information_change = NO;
				 SIEMENS8_lcd_display(save);	 // display save information
				 }
				 
			  SIEMENS8_lcd_display(information);
			  screen = INFORMATION_SCREEN;		// display the information configuration screen
			  screen_display = INFORMATION_SCREEN;
			  display = CONFIGURATION;	  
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
/****************************************************************/
void SHAFT_ENCODER1(void)
{
 encoder1_data = READ_SHAFT_ENCODER1();		 //read the encoder pins
 TRANSLATE_SHAFT_ENCODER1(encoder1_data); //this routine translates the encoder data
 PROCESS_SHAFT_ENCODER1(shaft_encoder1); //this routine processes the shaft encoder data
}
			
/****************************************************************/
unsigned char READ_SHAFT_ENCODER1(void)
{
	 unsigned char i;
	 
	 /* Read Portf pins */

	 i = PINF;
	 
	 return i;
}	
/**************************************************************/
void TRANSLATE_SHAFT_ENCODER1(unsigned char encoder1)
{
	 switch (encoder1 & 0x03){
	 	case 0:
	 		 shaft_encoder1 = 0;	   // encoder1 switch is pressed
			 break;
	 	case 2:
	 		 shaft_encoder1 = 2;
			 break;
	 	case 1:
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
		  //SIEMENS8_lcd_display(line3);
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
		  //SIEMENS8_lcd_display(line1);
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
/***** THIS IS THE END OF THE SHAFT ENCODER 1 SUBROUTINES ******/

/***************************************************************/
/*	This is the section for the SHAFT Encoder 2	       		   */
/***************************************************************/
void SWITCH_ENCODER2(void)
{
 encoder2_data = READ_ENCODER2();		 //read the encoder pins
 TRANSLATE_ENCODER2(encoder2_data);		 //this routine translates the encoder data
 DEBOUNCE_ENCODER2();					 //this routine debounces the encoder button 2
}

/****************************************************************/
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
	 if ((encoder2 & 0x08) == 0){
	  	if (release2 == 0 && switch2 == 0){
		   switch2 = 1;	   // encoder2 switch is pressed
		   screen_display = VOLUME_SCREEN;
		   if (mute == NO){
		   	 mute = YES;
			 SIEMENS8_lcd_display(mute_temp);
			 mute_level = volume;
			 volume = 0;
			 }
		   else{
		   	 mute = NO;
			 volume = mute_level;
			 PROCESS_VOLUME_INFORMATION(volume);
			 SIEMENS8_lcd_display(line5);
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
/*****************************************************************/
void SHAFT_ENCODER2(void)
{
 encoder2_data = READ_SHAFT_ENCODER2();		 //read the encoder pins
 TRANSLATE_SHAFT_ENCODER2(encoder2_data); //this routine translates the encoder data
 PROCESS_SHAFT_ENCODER2(shaft_encoder2); //this routine processes the shaft encoder data
 //PROCESS_SHAFT_ENCODER2_LARGE(shaft_encoder2); //this routine processes the shaft encoder data
 //PROCESS_SHAFT_ENCODER2_FINE(shaft_encoder2); //this routine processes the shaft encoder data
}
		
/*****************************************************************/
unsigned char READ_SHAFT_ENCODER2(void)
{
	 unsigned char i;
	 
	  /* Read Portd pins */

	 i = PIND;
	 
	 return i;
}	 	
/**************************************************************/
void TRANSLATE_SHAFT_ENCODER2(unsigned char encoder2)
{
	 switch (encoder2 & 0x03){
	 	case 0:
	 		 shaft_encoder2 = 0;	   // encoder2 switch is pressed
			 break;
	 	case 2:
	 		 shaft_encoder2 = 1;
			 break;
	 	case 1:
	 		 shaft_encoder2 = 2;
			 break;
	 	default:
	 		 shaft_encoder2 = 3;
		}	
}		

/***************************************************************/
void PROCESS_SHAFT_ENCODER2(unsigned char shaft)
{
  //if (screen == MIX_GAIN_SCREEN){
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
		  //SIEMENS8_lcd_display(line3);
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
		  //SIEMENS8_lcd_display(line1);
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
 encoder_state2_fine = encoder_state2;
 //}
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
  if (screen != MIX_GAIN_SCREEN){
  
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
		  
		  //SIEMENS8_lcd_display(line3);
	   	  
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
		  
		  //SIEMENS8_lcd_display(line1);
	   	  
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
 encoder_state2 = encoder_state2_fine;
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
 if (screen != MIX_GAIN_SCREEN){
 	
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
 encoder_state2 = encoder_state2_large;
 }
}

/*** THIS IS THE END OF THE SHAFT ENCODER 2 SUBROUTINES ******/

/*************************************************************/
/*	This is section is for AMS4E specific subroutines    */
/*************************************************************/
void LEFT_ENCODER_UPDATE(void)
{
 if (encoder_action1 != 0){
 	refresh = YES;
	information_refresh = YES;
	
	if (screen == INFORMATION_SCREEN){
	   if (encoder_action1 == UP){
	   	  if (display == display_max)
	   	  	 display = display_min;	// reset
	   	  else
	   	  	 display++;	// increment audio display
		  	 }
	    else if (encoder_action1 == DOWN){
		  if (display == display_min)
		   	 display = display_max; // reset
		  else
		  	 display--; 	 // decrement audio display
		  	 }
	 	}
	else if (screen == MIX_CHANNEL_SCREEN){
	   user_change = YES;
	   input_refresh = YES;				// update leds
	   	   
	   if (encoder_action1 == UP){
	   	  if (preset_index == PRESETD)
	   	  	 preset_index = PRESETA;	// reset
	   	  else
	   	  	 preset_index++;			// increment preset display
		  	 }
	    else if (encoder_action1 == DOWN){
		  if (preset_index == PRESETA)
		   	 preset_index = PRESETD;  	// reset
		  else
		  	 preset_index--; 	 		// decrement preset display
		  	 }
	 	}
	else if (screen == MIX_GAIN_SCREEN){
	   mix_information_change = YES;	// prepare to store changes into EEPROM
	   if (encoder_action1 == UP){
	   	  if (gain_index == CHANNEL8)
	   	  	 gain_index = CHANNEL1;	// reset
	   	  else
	   	  	 gain_index++;	// increment preset display
		  	 }
	    else if (encoder_action1 == DOWN){
		  if (gain_index == CHANNEL1)
		   	 gain_index = CHANNEL8; // reset
		  else
		  	 gain_index--; 	 // decrement preset display
		  	 }
	 	}
	else if (screen == SOURCE_SCREEN){
	   //source_display = YES;
	   //reference_display = NO;
	   screen_display = SOURCE_SCREEN;
	   activity_counter = 0;
	   if (encoder_action1 == UP){
	   	  if (source == AUDIO_SOURCE_MAX)
	   	  	 source = AUDIO_SOURCE_MIN;	// return to D1
	   	  else
	   	  	 source++;	// increment audio display
		  	 }
	    else if (encoder_action1 == DOWN){
		  if (source == AUDIO_SOURCE_MIN)
		   	 source = AUDIO_SOURCE_MAX; // return to D3
		  else
		  	 source--; 	 // decrement audio display
		  	 }
	 	}
 	if (screen == REFERENCE_SCREEN){
	   //reference_display = YES;
	   //source_display = NO;
	   screen_display = REFERENCE_SCREEN;
	   activity_counter = 0;
	   if (encoder_action1 == UP){
	   	  if (reference == REFERENCE_Max)
	   	  	 reference = REFERENCE_Min;	// reset
	   	  else
	   	  	 reference++;	// increment audio display
		  	 }
	    else if (encoder_action1 == DOWN){
		  if (reference == REFERENCE_Min)
		   	 reference = REFERENCE_Max; // reset
		  else
		  	 reference--; 	 // decrement audio display
		  	 }
	 	}
 }
 encoder_action1 = 0;
}
/*************************************************************/
void RIGHT_ENCODER_UPDATE(void)
{
 if (encoder_action2 != 0){
 	refresh = YES;
	information_refresh = YES;
	
	// LEFT_ENCODER is pressed and RIGHT ENCODER is turned enter MIX SETUP MODE
	if (switch1 == 1){
	   screen = MIX_CHANNEL_SCREEN;
	   input_refresh = YES;		   // update leds
	   screen_display = MIX_CHANNEL_SCREEN;
	   }
    
	// if in MIX GAIN MODE, adjust levels accordingly
	else if (screen == MIX_GAIN_SCREEN){
	  mix_information_change = YES;		// prepare to store information into EEPROM
	  PROCESS_MIX_GAIN_VALUES();
	 }
	 
	// if in MIX CHANNEL MODE, do nothing
	else if (screen == MIX_CHANNEL_SCREEN){
		 refresh = NO;
		 information_refresh = NO;
		 }
		 
	// otherwise, RIGHT ENCODER is a volume controller
	else{   
	  //volume_display = YES;
	  screen_display = VOLUME_SCREEN;
	  activity_counter = 0;
	  //volume_check = 1;
	  if (mute == YES){
	  	 mute = NO;
		 volume = mute_level;
		 }
	   	
	  if (LARGE_change == YES){
	   if (encoder_action2 == UP){
	   	  if (volume == Volume_Max)
	   	   	 volume = Volume_Max;	// do not allow above 30
	   	  else if ((Volume_Max - volume) < LARGE_INCREMENT)
		  	 volume = Volume_Max;
		  else
	   	  	 volume = volume + LARGE_INCREMENT;	// increment volume
		  	 }
	   else if (encoder_action2 == DOWN){
		  if (volume == Volume_Min)
		   	 volume = Volume_Min; // do not allow below 0
		  else if (volume < LARGE_INCREMENT)
		  	 volume = Volume_Min;
		  else
		  	 volume = volume - LARGE_INCREMENT; 	 // decrement volume
		  }
	   }
	
	else{
	   if (encoder_action2 == UP){
	   	  if (volume == Volume_Max)
	   	   	 volume = Volume_Max;	// do not allow above 30
	   	  else
	   	  	 volume++;	// increment volume
		  	 }
	   else if (encoder_action2 == DOWN){
		  if (volume == Volume_Min)
		   	 volume = Volume_Min; // do not allow below 0
		  else
		  	 volume--; 	 // decrement volume
		  }
		}
 	}
  }
 encoder_action2 = 0;
}
/*************************************************************/
void PROCESS_AUDIO_SOURCE(unsigned char audio_source1)
{
 switch(audio_source1){
	   	case ANALOG:
		 	  *(line2 + Audio_Offset) = SPACE;
			  *(line2 + Audio_Offset + 1) = chA;
			  *(line2 + Audio_Offset + 2) = chn;
			  *(line2 + Audio_Offset + 3) = cha;
			  *(line2 + Audio_Offset + 4) = chl;
			  *(line2 + Audio_Offset + 5) = cho;
			  *(line2 + Audio_Offset + 6) = chg;
			  *(line2 + Audio_Offset + 7) = SPACE;
			  input = preset_tally | SOURCE_CHANGE(analog_input_source); // the input source has changed use analog information
			  break;
		case AES75:
			  *(line2 + Audio_Offset) = SPACE;
			  *(line2 + Audio_Offset + 1) = chA;
			  *(line2 + Audio_Offset + 2) = chE;
			  *(line2 + Audio_Offset + 3) = chS;
			  *(line2 + Audio_Offset + 4) = NO7;
			  *(line2 + Audio_Offset + 5) = NO5;
			  *(line2 + Audio_Offset + 6) = SPACE;
			  *(line2 + Audio_Offset + 7) = SPACE;
			  input = preset_tally | SOURCE_CHANGE(aes75_input_source); // the input source has changed use aes75 information
			  break;
		case AES110:
		 	  *(line2 + Audio_Offset) = SPACE;
			  *(line2 + Audio_Offset + 1) = chA;
			  *(line2 + Audio_Offset + 2) = chE;
			  *(line2 + Audio_Offset + 3) = chS;
			  *(line2 + Audio_Offset + 4) = NO1;
			  *(line2 + Audio_Offset + 5) = NO1;
			  *(line2 + Audio_Offset + 6) = NO0;
			  *(line2 + Audio_Offset + 7) = SPACE;
			  input = preset_tally | SOURCE_CHANGE(aes110_input_source); // the input source has changed use aes110 information
			  break;
		case SDI12:
			  *(line2 + Audio_Offset) = SPACE;
			  *(line2 + Audio_Offset + 1) = chS;
			  *(line2 + Audio_Offset + 2) = chD;
			  *(line2 + Audio_Offset + 3) = chI;
			  *(line2 + Audio_Offset + 4) = NO1;
			  *(line2 + Audio_Offset + 5) = F_SLASH;
			  *(line2 + Audio_Offset + 6) = NO2;
			  *(line2 + Audio_Offset + 7) = SPACE;
			  input = preset_tally | SOURCE_CHANGE(sdi12_input_source); // the input source has changed use sdi12 information
			  break;
		default:	//SDI34
			  *(line2 + Audio_Offset) = SPACE;
			  *(line2 + Audio_Offset + 1) = chS;
			  *(line2 + Audio_Offset + 2) = chD;
			  *(line2 + Audio_Offset + 3) = chI;
			  *(line2 + Audio_Offset + 4) = NO3;
			  *(line2 + Audio_Offset + 5) = F_SLASH;
			  *(line2 + Audio_Offset + 6) = NO4;
			  *(line2 + Audio_Offset + 7) = SPACE;
			  input = preset_tally | SOURCE_CHANGE(sdi34_input_source); // the input source has changed use sdi34 information
			  }
}
/*************************************************************/
void PROCESS_MIX_SOURCES(void)
{
 // load preset screen i.e. PRESETA-B-C-D-A etc.
 *(presets + Preset_Offset - 7) = chP;
 *(presets + Preset_Offset - 6) = chr;
 *(presets + Preset_Offset - 5) = che;
 *(presets + Preset_Offset - 4) = chs;
 *(presets + Preset_Offset - 3) = che;
 *(presets + Preset_Offset - 2) = cht;
 *(presets + Preset_Offset - 1) = SPACE;

 if (preset_index == PRESETA)
 	*(presets + Preset_Offset - 0) = chA;
	// then load mix_channelA and mix_gainA information
 else if (preset_index == PRESETB)
 	*(presets + Preset_Offset - 0) = chB;
	// then load mix_channelB and mix_gainB information
 else if (preset_index == PRESETC)
 	*(presets + Preset_Offset - 0) = chC;
	// then load mix_channelC and mix_gainC information
 else if (preset_index == PRESETD)
 	*(presets + Preset_Offset - 0) = chD;
	// then load mix_channelD and mix_gainD information

 
}
/*************************************************************/
void PROCESS_GAIN_SOURCESA(void)
{
 unsigned int result;
 
 /*if (mix_channels[CHANNEL1] != NO)	// ch 1
 	input |= 0x02;
 else
 	input &= ~0x02;
 
 if (mix_channels[CHANNEL2] != NO)	// ch 2
 	input |= 0x04;
 else
    input &= ~0x04;
	
 if (mix_channels[CHANNEL3] != NO)	// ch 3
 	input |= 0x10;
 else
 	input &= ~0x10;
	
 if (mix_channels[CHANNEL4] != NO)	// ch 4
 	input |= 0x40;
 else
 	input &= ~0x40;
	
 if (mix_channels[CHANNEL5] != NO)	// ch 5
 	input |= 0x01;
 else
 	input &= ~0x01;

 if (mix_channels[CHANNEL6] != NO)	// ch 6
 	input |= 0x08;
 else
    input &= ~0x08;
	
 if (mix_channels[CHANNEL7] != NO)	// ch 7
 	input |= 0x20;
 else
 	input &= ~0x20;
	
 if (mix_channels[CHANNEL8] != NO)	// ch 8
 	input |= 0x80;
 else
 	input &= ~0x80;*/
	
	
	// To display gain information of the display
	
 	*(gain + Gain_Offset) = 0x30 + gain_index + 1;		 // display the channel
	
	// NEGATIVE VALUE
	
	if (mix_gainA[gain_index] < 15){   			   	 		 // isolate for the sign
	   *(gain + Gain_Offset + 2) = DASH;
	   
	   result = ISOLATE_TENS_DIGIT(15 - mix_gainA[gain_index]);	 // isolate for tens digit
	   if (result == 0)
	   	  *(gain + Gain_Offset + 3) = SPACE;
	   else
	      *(gain + Gain_Offset + 3) = 0x30 + result;
	
	   result = ISOLATE_ONES_DIGIT(15 - mix_gainA[gain_index]); 	 // isolate for ones digit
	   *(gain + Gain_Offset + 4) = 0x30 + result;
	}
	
	// POSITIVE VALUE
	
	else if (mix_gainA[gain_index] > 15){
	   *(gain + Gain_Offset + 2) = PLUS;
	
	   result = ISOLATE_TENS_DIGIT(mix_gainA[gain_index] - 15);	 // isolate for tens digit
	   if (result == 0)
	   	  *(gain + Gain_Offset + 3) = SPACE;
	   else
	      *(gain + Gain_Offset + 3) = 0x30 + result;
	
	   result = ISOLATE_ONES_DIGIT(mix_gainA[gain_index] - 15); 	 // isolate for ones digit
	   *(gain + Gain_Offset + 4) = 0x30 + result;
	   }
	
	// ZERO
	
	else{
	   *(gain + Gain_Offset + 2) = SPACE;
	   *(gain + Gain_Offset + 3) = SPACE;
	   *(gain + Gain_Offset + 4) = NO0;
	   }
}
/*************************************************************/
void PROCESS_GAIN_SOURCESB(void)
{
 unsigned int result;
 
 /*if (mix_channels[CHANNEL1] != NO)	// ch 1
 	input |= 0x02;
 else
 	input &= ~0x02;
 
 if (mix_channels[CHANNEL2] != NO)	// ch 2
 	input |= 0x04;
 else
    input &= ~0x04;
	
 if (mix_channels[CHANNEL3] != NO)	// ch 3
 	input |= 0x10;
 else
 	input &= ~0x10;
	
 if (mix_channels[CHANNEL4] != NO)	// ch 4
 	input |= 0x40;
 else
 	input &= ~0x40;
	
 if (mix_channels[CHANNEL5] != NO)	// ch 5
 	input |= 0x01;
 else
 	input &= ~0x01;

 if (mix_channels[CHANNEL6] != NO)	// ch 6
 	input |= 0x08;
 else
    input &= ~0x08;
	
 if (mix_channels[CHANNEL7] != NO)	// ch 7
 	input |= 0x20;
 else
 	input &= ~0x20;
	
 if (mix_channels[CHANNEL8] != NO)	// ch 8
 	input |= 0x80;
 else
 	input &= ~0x80;*/
	
	
	// To display gain information of the display
	
 	*(gain + Gain_Offset) = 0x30 + gain_index + 1;		 // display the channel
	
	// NEGATIVE VALUE
	
	if (mix_gainB[gain_index] < 15){   			   	 		 // isolate for the sign
	   *(gain + Gain_Offset + 2) = DASH;
	   
	   result = ISOLATE_TENS_DIGIT(15 - mix_gainB[gain_index]);	 // isolate for tens digit
	   if (result == 0)
	   	  *(gain + Gain_Offset + 3) = SPACE;
	   else
	      *(gain + Gain_Offset + 3) = 0x30 + result;
	
	   result = ISOLATE_ONES_DIGIT(15 - mix_gainB[gain_index]); 	 // isolate for ones digit
	   *(gain + Gain_Offset + 4) = 0x30 + result;
	}
	
	// POSITIVE VALUE
	
	else if (mix_gainB[gain_index] > 15){
	   *(gain + Gain_Offset + 2) = PLUS;
	
	   result = ISOLATE_TENS_DIGIT(mix_gainB[gain_index] - 15);	 // isolate for tens digit
	   if (result == 0)
	   	  *(gain + Gain_Offset + 3) = SPACE;
	   else
	      *(gain + Gain_Offset + 3) = 0x30 + result;
	
	   result = ISOLATE_ONES_DIGIT(mix_gainB[gain_index] - 15); 	 // isolate for ones digit
	   *(gain + Gain_Offset + 4) = 0x30 + result;
	   }
	
	// ZERO
	
	else{
	   *(gain + Gain_Offset + 2) = SPACE;
	   *(gain + Gain_Offset + 3) = SPACE;
	   *(gain + Gain_Offset + 4) = NO0;
	   }
}
/*************************************************************/
void PROCESS_GAIN_SOURCESC(void)
{
 unsigned int result;
 
 /*if (mix_channels[CHANNEL1] != NO)	// ch 1
 	input |= 0x02;
 else
 	input &= ~0x02;
 
 if (mix_channels[CHANNEL2] != NO)	// ch 2
 	input |= 0x04;
 else
    input &= ~0x04;
	
 if (mix_channels[CHANNEL3] != NO)	// ch 3
 	input |= 0x10;
 else
 	input &= ~0x10;
	
 if (mix_channels[CHANNEL4] != NO)	// ch 4
 	input |= 0x40;
 else
 	input &= ~0x40;
	
 if (mix_channels[CHANNEL5] != NO)	// ch 5
 	input |= 0x01;
 else
 	input &= ~0x01;

 if (mix_channels[CHANNEL6] != NO)	// ch 6
 	input |= 0x08;
 else
    input &= ~0x08;
	
 if (mix_channels[CHANNEL7] != NO)	// ch 7
 	input |= 0x20;
 else
 	input &= ~0x20;
	
 if (mix_channels[CHANNEL8] != NO)	// ch 8
 	input |= 0x80;
 else
 	input &= ~0x80;*/
	
	
	// To display gain information of the display
	
 	*(gain + Gain_Offset) = 0x30 + gain_index + 1;		 // display the channel
	
	// NEGATIVE VALUE
	
	if (mix_gainC[gain_index] < 15){   			   	 		 // isolate for the sign
	   *(gain + Gain_Offset + 2) = DASH;
	   
	   result = ISOLATE_TENS_DIGIT(15 - mix_gainC[gain_index]);	 // isolate for tens digit
	   if (result == 0)
	   	  *(gain + Gain_Offset + 3) = SPACE;
	   else
	      *(gain + Gain_Offset + 3) = 0x30 + result;
	
	   result = ISOLATE_ONES_DIGIT(15 - mix_gainC[gain_index]); 	 // isolate for ones digit
	   *(gain + Gain_Offset + 4) = 0x30 + result;
	}
	
	// POSITIVE VALUE
	
	else if (mix_gainC[gain_index] > 15){
	   *(gain + Gain_Offset + 2) = PLUS;
	
	   result = ISOLATE_TENS_DIGIT(mix_gainC[gain_index] - 15);	 // isolate for tens digit
	   if (result == 0)
	   	  *(gain + Gain_Offset + 3) = SPACE;
	   else
	      *(gain + Gain_Offset + 3) = 0x30 + result;
	
	   result = ISOLATE_ONES_DIGIT(mix_gainC[gain_index] - 15); 	 // isolate for ones digit
	   *(gain + Gain_Offset + 4) = 0x30 + result;
	   }
	
	// ZERO
	
	else{
	   *(gain + Gain_Offset + 2) = SPACE;
	   *(gain + Gain_Offset + 3) = SPACE;
	   *(gain + Gain_Offset + 4) = NO0;
	   }
}
/*************************************************************/
void PROCESS_GAIN_SOURCESD(void)
{
 unsigned int result;
 
 /*if (mix_channels[CHANNEL1] != NO)	// ch 1
 	input |= 0x02;
 else
 	input &= ~0x02;
 
 if (mix_channels[CHANNEL2] != NO)	// ch 2
 	input |= 0x04;
 else
    input &= ~0x04;
	
 if (mix_channels[CHANNEL3] != NO)	// ch 3
 	input |= 0x10;
 else
 	input &= ~0x10;
	
 if (mix_channels[CHANNEL4] != NO)	// ch 4
 	input |= 0x40;
 else
 	input &= ~0x40;
	
 if (mix_channels[CHANNEL5] != NO)	// ch 5
 	input |= 0x01;
 else
 	input &= ~0x01;

 if (mix_channels[CHANNEL6] != NO)	// ch 6
 	input |= 0x08;
 else
    input &= ~0x08;
	
 if (mix_channels[CHANNEL7] != NO)	// ch 7
 	input |= 0x20;
 else
 	input &= ~0x20;
	
 if (mix_channels[CHANNEL8] != NO)	// ch 8
 	input |= 0x80;
 else
 	input &= ~0x80;*/
	
	
	// To display gain information of the display
	
 	*(gain + Gain_Offset) = 0x30 + gain_index + 1;		 // display the channel
	
	// NEGATIVE VALUE
	
	if (mix_gainD[gain_index] < 15){   			   	 		 // isolate for the sign
	   *(gain + Gain_Offset + 2) = DASH;
	   
	   result = ISOLATE_TENS_DIGIT(15 - mix_gainD[gain_index]);	 // isolate for tens digit
	   if (result == 0)
	   	  *(gain + Gain_Offset + 3) = SPACE;
	   else
	      *(gain + Gain_Offset + 3) = 0x30 + result;
	
	   result = ISOLATE_ONES_DIGIT(15 - mix_gainD[gain_index]); 	 // isolate for ones digit
	   *(gain + Gain_Offset + 4) = 0x30 + result;
	}
	
	// POSITIVE VALUE
	
	else if (mix_gainD[gain_index] > 15){
	   *(gain + Gain_Offset + 2) = PLUS;
	
	   result = ISOLATE_TENS_DIGIT(mix_gainD[gain_index] - 15);	 // isolate for tens digit
	   if (result == 0)
	   	  *(gain + Gain_Offset + 3) = SPACE;
	   else
	      *(gain + Gain_Offset + 3) = 0x30 + result;
	
	   result = ISOLATE_ONES_DIGIT(mix_gainD[gain_index] - 15); 	 // isolate for ones digit
	   *(gain + Gain_Offset + 4) = 0x30 + result;
	   }
	
	// ZERO
	
	else{
	   *(gain + Gain_Offset + 2) = SPACE;
	   *(gain + Gain_Offset + 3) = SPACE;
	   *(gain + Gain_Offset + 4) = NO0;
	   }
}
/*************************************************************/
signed char ISOLATE_ONES_DIGIT(signed char raw_data)
{
 signed char ones;
 
 if (raw_data < 0)						 // if negative number
 	raw_data = raw_data * (-1);
	
 ones = raw_data - ((raw_data/10)*10);  // isolate for ones digit
	
return ones;
}
/*************************************************************/
signed char ISOLATE_TENS_DIGIT(signed char raw_data)
{
 signed char tens;
 
 if (raw_data < 0)						 // if negative number
 	raw_data = raw_data * (-1);
	
 tens = raw_data/10;		   			 // isolate for tens digit

return tens;
}
/*************************************************************/
void PROCESS_MIX_GAIN_VALUES(void)
{
 if (preset_index == PRESETA){
 	if (encoder_action2 == UP){
	    if (mix_gainA[gain_index] == GAIN_MAX_TRIM)
	   	 mix_gainA[gain_index] = GAIN_MAX_TRIM;	// do not allow above 30
	    else
	   	 mix_gainA[gain_index]++;	// increment volume
		 }
	  else if (encoder_action2 == DOWN){
		if (mix_gainA[gain_index] == GAIN_MIN_TRIM)
		 mix_gainA[gain_index] = GAIN_MIN_TRIM; // do not allow below 0
		else
		 mix_gainA[gain_index]--; 	 // decrement volume
		}
	 }
 else if (preset_index == PRESETB){
 	if (encoder_action2 == UP){
	    if (mix_gainB[gain_index] == GAIN_MAX_TRIM)
	   	 mix_gainB[gain_index] = GAIN_MAX_TRIM;	// do not allow above 30
	    else
	   	 mix_gainB[gain_index]++;	// increment volume
		 }
	  else if (encoder_action2 == DOWN){
		if (mix_gainB[gain_index] == GAIN_MIN_TRIM)
		 mix_gainB[gain_index] = GAIN_MIN_TRIM; // do not allow below 0
		else
		 mix_gainB[gain_index]--; 	 // decrement volume
		}
	 }
  else if (preset_index == PRESETC){
 	if (encoder_action2 == UP){
	    if (mix_gainC[gain_index] == GAIN_MAX_TRIM)
	   	 mix_gainC[gain_index] = GAIN_MAX_TRIM;	// do not allow above 30
	    else
	   	 mix_gainC[gain_index]++;	// increment volume
		 }
	  else if (encoder_action2 == DOWN){
		if (mix_gainC[gain_index] == GAIN_MIN_TRIM)
		 mix_gainC[gain_index] = GAIN_MIN_TRIM; // do not allow below 0
		else
		 mix_gainC[gain_index]--; 	 // decrement volume
		}
	 }
  else if (preset_index == PRESETD){
 	if (encoder_action2 == UP){
	    if (mix_gainD[gain_index] == GAIN_MAX_TRIM)
	   	 mix_gainD[gain_index] = GAIN_MAX_TRIM;	// do not allow above 30
	    else
	   	 mix_gainD[gain_index]++;	// increment volume
		 }
	  else if (encoder_action2 == DOWN){
		if (mix_gainD[gain_index] == GAIN_MIN_TRIM)
		 mix_gainD[gain_index] = GAIN_MIN_TRIM; // do not allow below 0
		else
		 mix_gainD[gain_index]--; 	 // decrement volume
		}
   }
}
/*************************************************************
void PROCESS_PRESET_SOURCES(void)
{
 if ((input & PRESET_MASK) == 0){
 	*(presets + Preset_Offset - 7) = chN;
	*(presets + Preset_Offset - 6) = cho;
	*(presets + Preset_Offset - 5) = chP;
	*(presets + Preset_Offset - 4) = chr;
	*(presets + Preset_Offset - 3) = che;
	*(presets + Preset_Offset - 2) = chs;
	*(presets + Preset_Offset - 1) = che;
	*(presets + Preset_Offset - 0) = cht;
	}
 else{
 	*(presets + Preset_Offset - 7) = chP;
	*(presets + Preset_Offset - 6) = chr;
	*(presets + Preset_Offset - 5) = che;
	*(presets + Preset_Offset - 4) = chs;
	*(presets + Preset_Offset - 3) = che;
	*(presets + Preset_Offset - 2) = cht;
	*(presets + Preset_Offset - 1) = SPACE;
	*(presets + Preset_Offset - 0) = preset;
	}
}
/*************************************************************/
void PROCESS_PRESET_SOURCES(void)
{
 if ((input & PRESET_MASK) == 0){
 	*(presets + Preset_Offset - 7) = chM;
	*(presets + Preset_Offset - 6) = cho;
	*(presets + Preset_Offset - 5) = chn;
	*(presets + Preset_Offset - 4) = SPACE;
	*(presets + Preset_Offset - 3) = chL;
	*(presets + Preset_Offset - 2) = cho;
	*(presets + Preset_Offset - 1) = chR;
	*(presets + Preset_Offset - 0) = cho;
	}
 else if (preset == chA){
 	*(presets + Preset_Offset - 7) = chM;
	*(presets + Preset_Offset - 6) = cho;
	*(presets + Preset_Offset - 5) = chn;
	*(presets + Preset_Offset - 4) = SPACE;
	*(presets + Preset_Offset - 3) = NO1;
	*(presets + Preset_Offset - 2) = F_SLASH;
	*(presets + Preset_Offset - 1) = NO2;
	*(presets + Preset_Offset - 0) = SPACE;
	}
  else if (preset == chB){
 	*(presets + Preset_Offset - 7) = chM;
	*(presets + Preset_Offset - 6) = cho;
	*(presets + Preset_Offset - 5) = chn;
	*(presets + Preset_Offset - 4) = SPACE;
	*(presets + Preset_Offset - 3) = NO3;
	*(presets + Preset_Offset - 2) = F_SLASH;
	*(presets + Preset_Offset - 1) = NO4;
	*(presets + Preset_Offset - 0) = SPACE;
	}
  else if (preset == chC){
 	*(presets + Preset_Offset - 7) = chM;
	*(presets + Preset_Offset - 6) = cho;
	*(presets + Preset_Offset - 5) = chn;
	*(presets + Preset_Offset - 4) = SPACE;
	*(presets + Preset_Offset - 3) = NO5;
	*(presets + Preset_Offset - 2) = F_SLASH;
	*(presets + Preset_Offset - 1) = NO6;
	*(presets + Preset_Offset - 0) = SPACE;
	}
  else if (preset == chD){
 	*(presets + Preset_Offset - 7) = chM;
	*(presets + Preset_Offset - 6) = cho;
	*(presets + Preset_Offset - 5) = chn;
	*(presets + Preset_Offset - 4) = SPACE;
	*(presets + Preset_Offset - 3) = NO7;
	*(presets + Preset_Offset - 2) = F_SLASH;
	*(presets + Preset_Offset - 1) = NO8;
	*(presets + Preset_Offset - 0) = SPACE;
	}
}
/*************************************************************/
void PROCESS_REFERENCE_SOURCE(void)
{
 switch(reference){
	   	case INTERNAL:
		 	  *(ref_input + Audio_Offset + 5) = chI;
			  *(ref_input + Audio_Offset + 6) = chn;
			  *(ref_input + Audio_Offset + 7) = cht;
			  break;
		case AES75:
			  *(ref_input + Audio_Offset + 5) = SPACE;
			  *(ref_input + Audio_Offset + 6) = NO7;
			  *(ref_input + Audio_Offset + 7) = NO5;
			  break;
		default:	//AES110
			  *(ref_input + Audio_Offset + 5) = NO1;
			  *(ref_input + Audio_Offset + 6) = NO1;
			  *(ref_input + Audio_Offset + 7) = NO0;
			  }
}
/*************************************************************/
void PROCESS_DOLBYDIGITAL_INFORMATION(void)
{
 		if (display == CONFIGURATION)
			 PROCESS_DD_CONFIGURATION_INFORMATION();
		else 
			 PROCESS_DIALNORM_INFORMATION(display);
}
/*************************************************************/
void PROCESS_DOLBYE_INFORMATION(void)
{
 	 	if (display == CONFIGURATION)
			 PROCESS_DE_CONFIGURATION_INFORMATION();
		else
			 PROCESS_DIALNORM_INFORMATION(display);
}
/*************************************************************/
void PROCESS_DE_CONFIGURATION_INFORMATION(void)
{
 switch(configuration){
 	case 0:			   // 5.1+2 (2 Programs)
		*(information + NoLock_Offset) = SPACE;
 		*(information + NoLock_Offset + 1) = SPACE;
 		*(information + NoLock_Offset + 2) = NO5;
 		*(information + NoLock_Offset + 3) = DOT;
 		*(information + NoLock_Offset + 4) = NO1;
 		*(information + NoLock_Offset + 5) = PLUS;
 		*(information + NoLock_Offset + 6) = NO2;
 		*(information + NoLock_Offset + 7) = SPACE;
 		display_max = PROGRAM2;
		break;
	case 1:	  		  // 5.1+1+1 (3 Programs)
		*(information + NoLock_Offset) = SPACE;
 		*(information + NoLock_Offset + 1) = NO5;
 		*(information + NoLock_Offset + 2) = DOT;
 		*(information + NoLock_Offset + 3) = NO1;
		*(information + NoLock_Offset + 4) = PLUS;
		*(information + NoLock_Offset + 5) = NO1;
		*(information + NoLock_Offset + 6) = PLUS;
 		*(information + NoLock_Offset + 7) = NO1;
		display_max = PROGRAM3;
		break;
	case 2:	  		  // 4+4 (2 Programs)
		*(information + NoLock_Offset) = SPACE;
 		*(information + NoLock_Offset + 1) = SPACE;
 		*(information + NoLock_Offset + 2) = SPACE;
 		*(information + NoLock_Offset + 3) = NO4;
 		*(information + NoLock_Offset + 4) = PLUS;
 		*(information + NoLock_Offset + 5) = NO4;
 		*(information + NoLock_Offset + 6) = SPACE;
 		*(information + NoLock_Offset + 7) = SPACE;
 		display_max = PROGRAM2;
		break;
	case 3:	  		  // 4+2+2 (3 Programs)
		*(information + NoLock_Offset) = SPACE;
 		*(information + NoLock_Offset + 1) = SPACE;
 		*(information + NoLock_Offset + 2) = NO4;
 		*(information + NoLock_Offset + 3) = PLUS;
 		*(information + NoLock_Offset + 4) = NO2;
 		*(information + NoLock_Offset + 5) = PLUS;
 		*(information + NoLock_Offset + 6) = NO2;
 		*(information + NoLock_Offset + 7) = SPACE;
 		display_max = PROGRAM3;
		break;
	case 4:	  		  // 4+2+1+1 (4 Programs)
		*(information + NoLock_Offset) = SPACE;
 		*(information + NoLock_Offset + 1) = NO4;
 		*(information + NoLock_Offset + 2) = PLUS;
 		*(information + NoLock_Offset + 3) = NO2;
 		*(information + NoLock_Offset + 4) = PLUS;
 		*(information + NoLock_Offset + 5) = NO1;
 		*(information + NoLock_Offset + 6) = PLUS;
 		*(information + NoLock_Offset + 7) = NO1;
 		display_max = PROGRAM4;
		break;
	case 5:	  		  // 4+4x1 (5 Programs)
		*(information + NoLock_Offset) = SPACE;
 		*(information + NoLock_Offset + 1) = SPACE;
 		*(information + NoLock_Offset + 2) = NO4;
 		*(information + NoLock_Offset + 3) = PLUS;
 		*(information + NoLock_Offset + 4) = NO4;
 		*(information + NoLock_Offset + 5) = chx;
 		*(information + NoLock_Offset + 6) = NO1;
 		*(information + NoLock_Offset + 7) = SPACE;
 		display_max = PROGRAM5;
		break;
	case 6:	  		  // 4x2 (4 Programs)
		*(information + NoLock_Offset) = SPACE;
 		*(information + NoLock_Offset + 1) = SPACE;
 		*(information + NoLock_Offset + 2) = SPACE;
 		*(information + NoLock_Offset + 3) = NO4;
 		*(information + NoLock_Offset + 4) = chx;
 		*(information + NoLock_Offset + 5) = NO2;
 		*(information + NoLock_Offset + 6) = SPACE;
 		*(information + NoLock_Offset + 7) = SPACE;
 		display_max = PROGRAM4;
		break;
	case 7:	  		  // 3x2+2x1 (5 Programs)
		*(information + NoLock_Offset) = SPACE;
 		*(information + NoLock_Offset + 1) = NO3;
 		*(information + NoLock_Offset + 2) = chx;
 		*(information + NoLock_Offset + 3) = NO2;
 		*(information + NoLock_Offset + 4) = PLUS;
 		*(information + NoLock_Offset + 5) = NO2;
 		*(information + NoLock_Offset + 6) = chx;
 		*(information + NoLock_Offset + 7) = NO1;
 		display_max = PROGRAM5;
		break;
	case 8:	  		  // 2x2+4x1 (6 Programs)
		*(information + NoLock_Offset) = SPACE;
 		*(information + NoLock_Offset + 1) = NO2;
 		*(information + NoLock_Offset + 2) = chx;
 		*(information + NoLock_Offset + 3) = NO2;
 		*(information + NoLock_Offset + 4) = PLUS;
 		*(information + NoLock_Offset + 5) = NO4;
 		*(information + NoLock_Offset + 6) = chx;
 		*(information + NoLock_Offset + 7) = NO1;
 		display_max = PROGRAM6;
		break;
	case 9:	  		  // 2+6x1 (7 Programs)
		*(information + NoLock_Offset) = SPACE;
 		*(information + NoLock_Offset + 1) = SPACE;
 		*(information + NoLock_Offset + 2) = NO2;
 		*(information + NoLock_Offset + 3) = PLUS;
 		*(information + NoLock_Offset + 4) = NO6;
 		*(information + NoLock_Offset + 5) = chx;
 		*(information + NoLock_Offset + 6) = NO1;
 		*(information + NoLock_Offset + 7) = SPACE;
 		display_max = PROGRAM7;
		break;
	case 10:  		  // 8x1 (8 Programs)
		*(information + NoLock_Offset) = SPACE;
 		*(information + NoLock_Offset + 1) = SPACE;
 		*(information + NoLock_Offset + 2) = SPACE;
 		*(information + NoLock_Offset + 3) = NO8;
 		*(information + NoLock_Offset + 4) = chx;
 		*(information + NoLock_Offset + 5) = NO1;
 		*(information + NoLock_Offset + 6) = SPACE;
 		*(information + NoLock_Offset + 7) = SPACE;
 		display_max = PROGRAM8;
		break;
	case 11:  		  // 5.1 (1 Program)
		*(information + NoLock_Offset) = SPACE;
 		*(information + NoLock_Offset + 1) = SPACE;
 		*(information + NoLock_Offset + 2) = SPACE;
 		*(information + NoLock_Offset + 3) = NO5;
 		*(information + NoLock_Offset + 4) = DOT;
 		*(information + NoLock_Offset + 5) = NO1;
 		*(information + NoLock_Offset + 6) = SPACE;
 		*(information + NoLock_Offset + 7) = SPACE;
 		display_max = PROGRAM1;
		break;
	case 12:  		  // 4+2 (2 Programs)
		*(information + NoLock_Offset) = SPACE;
 		*(information + NoLock_Offset + 1) = SPACE;
 		*(information + NoLock_Offset + 2) = SPACE;
 		*(information + NoLock_Offset + 3) = NO4;
 		*(information + NoLock_Offset + 4) = PLUS;
 		*(information + NoLock_Offset + 5) = NO2;
 		*(information + NoLock_Offset + 6) = SPACE;
 		*(information + NoLock_Offset + 7) = SPACE;
 		display_max = PROGRAM2;
		break;
	case 13:  		  // 4+1+1 (3 Programs)
		*(information + NoLock_Offset) = SPACE;
 		*(information + NoLock_Offset + 1) = SPACE;
 		*(information + NoLock_Offset + 2) = NO4;
 		*(information + NoLock_Offset + 3) = PLUS;
 		*(information + NoLock_Offset + 4) = NO1;
 		*(information + NoLock_Offset + 5) = PLUS;
 		*(information + NoLock_Offset + 6) = NO1;
 		*(information + NoLock_Offset + 7) = SPACE;
 		display_max = PROGRAM3;
		break;
	case 14:  		  // 3x2 (3 Programs)
		*(information + NoLock_Offset) = SPACE;
 		*(information + NoLock_Offset + 1) = SPACE;
 		*(information + NoLock_Offset + 2) = SPACE;
 		*(information + NoLock_Offset + 3) = NO3;
 		*(information + NoLock_Offset + 4) = chx;
 		*(information + NoLock_Offset + 5) = NO2;
 		*(information + NoLock_Offset + 6) = SPACE;
 		*(information + NoLock_Offset + 7) = SPACE;
 		display_max = PROGRAM3;
		break;
	case 15:  		  // 2x2+2x1 (3 Programs)
		*(information + NoLock_Offset) = SPACE;
 		*(information + NoLock_Offset + 1) = NO2;
 		*(information + NoLock_Offset + 2) = chx;
 		*(information + NoLock_Offset + 3) = NO2;
 		*(information + NoLock_Offset + 4) = PLUS;
 		*(information + NoLock_Offset + 5) = NO2;
 		*(information + NoLock_Offset + 6) = chx;
 		*(information + NoLock_Offset + 7) = NO1;
 		display_max = PROGRAM3;
		break;
	case 16:  		  // 2+4x1 (5 Programs)
		*(information + NoLock_Offset) = SPACE;
 		*(information + NoLock_Offset + 1) = SPACE;
 		*(information + NoLock_Offset + 2) = NO2;
 		*(information + NoLock_Offset + 3) = PLUS;
 		*(information + NoLock_Offset + 4) = NO4;
 		*(information + NoLock_Offset + 5) = chx;
 		*(information + NoLock_Offset + 6) = NO1;
 		*(information + NoLock_Offset + 7) = SPACE;
 		display_max = PROGRAM5;
		break;
	case 17:  		  // 6x1 (6 Programs)
		*(information + NoLock_Offset) = SPACE;
 		*(information + NoLock_Offset + 1) = SPACE;
 		*(information + NoLock_Offset + 2) = SPACE;
 		*(information + NoLock_Offset + 3) = NO6;
 		*(information + NoLock_Offset + 4) = chx;
 		*(information + NoLock_Offset + 5) = NO1;
 		*(information + NoLock_Offset + 6) = SPACE;
 		*(information + NoLock_Offset + 7) = SPACE;
 		display_max = PROGRAM6;
		break;
	case 18:  		  // 4 (1 Program)
		*(information + NoLock_Offset) = SPACE;
 		*(information + NoLock_Offset + 1) = SPACE;
 		*(information + NoLock_Offset + 2) = SPACE;
 		*(information + NoLock_Offset + 3) = SPACE;
 		*(information + NoLock_Offset + 4) = NO4;
 		*(information + NoLock_Offset + 5) = SPACE;
 		*(information + NoLock_Offset + 6) = SPACE;
 		*(information + NoLock_Offset + 7) = SPACE;
 		display_max = PROGRAM1;
		break;
	case 19:  		  // 2+2 (2 Programs)
		*(information + NoLock_Offset) = SPACE;
 		*(information + NoLock_Offset + 1) = SPACE;
 		*(information + NoLock_Offset + 2) = SPACE;
 		*(information + NoLock_Offset + 3) = NO2;
 		*(information + NoLock_Offset + 4) = PLUS;
 		*(information + NoLock_Offset + 5) = NO2;
 		*(information + NoLock_Offset + 6) = SPACE;
 		*(information + NoLock_Offset + 7) = SPACE;
 		display_max = PROGRAM2;
		break;
	case 20:  		  // 2+2x1 (3 Programs)
		*(information + NoLock_Offset) = SPACE;
 		*(information + NoLock_Offset + 1) = SPACE;
 		*(information + NoLock_Offset + 2) = NO2;
 		*(information + NoLock_Offset + 3) = PLUS;
 		*(information + NoLock_Offset + 4) = NO2;
 		*(information + NoLock_Offset + 5) = chx;
 		*(information + NoLock_Offset + 6) = NO1;
 		*(information + NoLock_Offset + 7) = SPACE;
 		display_max = PROGRAM3;
		break;
	case 21:  		  // 4x1 (4 Programs)
		*(information + NoLock_Offset) = SPACE;
 		*(information + NoLock_Offset + 1) = SPACE;
 		*(information + NoLock_Offset + 2) = SPACE;
 		*(information + NoLock_Offset + 3) = NO4;
 		*(information + NoLock_Offset + 4) = chx;
 		*(information + NoLock_Offset + 5) = NO1;
 		*(information + NoLock_Offset + 6) = SPACE;
 		*(information + NoLock_Offset + 7) = SPACE;
 		display_max = PROGRAM2;
		break;
	default:  		  // non-dolby e
		*(information + NoLock_Offset) = SPACE;
		*(information + NoLock_Offset + 1) = chD;
 		*(information + NoLock_Offset + 2) = cho;
 		*(information + NoLock_Offset + 3) = chl;
 		*(information + NoLock_Offset + 4) = chb;
 		*(information + NoLock_Offset + 5) = chy;
		*(information + NoLock_Offset + 6) = SPACE;
 		*(information + NoLock_Offset + 7) = chE;
		display_max = CONFIGURATION;
		}
}
/***********************************************************************/
void PROCESS_DD_CONFIGURATION_INFORMATION(void)
{
 switch(configuration){
 	case 0:			   // 1+1 (2 Programs)
		*(information + NoLock_Offset) = SPACE;
 		*(information + NoLock_Offset + 1) = SPACE;
 		*(information + NoLock_Offset + 2) = SPACE;
 		*(information + NoLock_Offset + 3) = NO1;
 		*(information + NoLock_Offset + 4) = PLUS;
 		*(information + NoLock_Offset + 5) = NO1;
 		*(information + NoLock_Offset + 6) = SPACE;
 		*(information + NoLock_Offset + 7) = SPACE;
 		display_max = PROGRAM2;
		break;
	case 1:	  		  // 1/0 (1 Program)
		*(information + NoLock_Offset) = SPACE;
 		*(information + NoLock_Offset + 1) = SPACE;
 		*(information + NoLock_Offset + 2) = SPACE;
 		*(information + NoLock_Offset + 3) = NO1;
		*(information + NoLock_Offset + 4) = F_SLASH;
		*(information + NoLock_Offset + 5) = NO0;
		*(information + NoLock_Offset + 6) = SPACE;
 		*(information + NoLock_Offset + 7) = SPACE;
		display_max = PROGRAM1;
		break;
	case 2:	  		  // 2/0 (1 Program)
		*(information + NoLock_Offset) = SPACE;
 		*(information + NoLock_Offset + 1) = SPACE;
 		*(information + NoLock_Offset + 2) = SPACE;
 		*(information + NoLock_Offset + 3) = NO2;
 		*(information + NoLock_Offset + 4) = F_SLASH;
 		*(information + NoLock_Offset + 5) = NO0;
 		*(information + NoLock_Offset + 6) = SPACE;
 		*(information + NoLock_Offset + 7) = SPACE;
 		display_max = PROGRAM1;
		break;
	case 3:	  		  // 3/0 (1 Program)
		*(information + NoLock_Offset) = SPACE;
 		*(information + NoLock_Offset + 1) = SPACE;
 		*(information + NoLock_Offset + 2) = SPACE;
 		*(information + NoLock_Offset + 3) = NO3;
 		*(information + NoLock_Offset + 4) = F_SLASH;
 		*(information + NoLock_Offset + 5) = NO0;
 		*(information + NoLock_Offset + 6) = SPACE;
 		*(information + NoLock_Offset + 7) = SPACE;
 		display_max = PROGRAM1;
		break;
	case 4:	  		  // 2/1 (1 Program)
		*(information + NoLock_Offset) = SPACE;
 		*(information + NoLock_Offset + 1) = SPACE;
 		*(information + NoLock_Offset + 2) = SPACE;
 		*(information + NoLock_Offset + 3) = NO2;
 		*(information + NoLock_Offset + 4) = F_SLASH;
 		*(information + NoLock_Offset + 5) = NO1;
 		*(information + NoLock_Offset + 6) = SPACE;
 		*(information + NoLock_Offset + 7) = SPACE;
 		display_max = PROGRAM1;
		break;
	case 5:	  		  // 3/1 (1 Program)
		*(information + NoLock_Offset) = SPACE;
 		*(information + NoLock_Offset + 1) = SPACE;
 		*(information + NoLock_Offset + 2) = SPACE;
 		*(information + NoLock_Offset + 3) = NO3;
 		*(information + NoLock_Offset + 4) = F_SLASH;
 		*(information + NoLock_Offset + 5) = NO1;
 		*(information + NoLock_Offset + 6) = SPACE;
 		*(information + NoLock_Offset + 7) = SPACE;
 		display_max = PROGRAM1;
		break;
	case 6:	  		  // 2/2 (1 Program)
		*(information + NoLock_Offset) = SPACE;
 		*(information + NoLock_Offset + 1) = SPACE;
 		*(information + NoLock_Offset + 2) = SPACE;
 		*(information + NoLock_Offset + 3) = NO2;
 		*(information + NoLock_Offset + 4) = F_SLASH;
 		*(information + NoLock_Offset + 5) = NO2;
 		*(information + NoLock_Offset + 6) = SPACE;
 		*(information + NoLock_Offset + 7) = SPACE;
 		display_max = PROGRAM1;
		break;
	case 7:	  		  // 3/2 (1 Program)
		*(information + NoLock_Offset) = SPACE;
 		*(information + NoLock_Offset + 1) = SPACE;
 		*(information + NoLock_Offset + 2) = SPACE;
 		*(information + NoLock_Offset + 3) = NO3;
 		*(information + NoLock_Offset + 4) = F_SLASH;
 		*(information + NoLock_Offset + 5) = NO2;
 		*(information + NoLock_Offset + 6) = SPACE;
 		*(information + NoLock_Offset + 7) = SPACE;
 		display_max = PROGRAM1;
		break;
	case 8:	  		  // 3/2L (1 Program)
		*(information + NoLock_Offset) = SPACE;
 		*(information + NoLock_Offset + 1) = SPACE;
 		*(information + NoLock_Offset + 2) = NO3;
 		*(information + NoLock_Offset + 3) = F_SLASH;
 		*(information + NoLock_Offset + 4) = NO2;
 		*(information + NoLock_Offset + 5) = chL;
 		*(information + NoLock_Offset + 6) = SPACE;
 		*(information + NoLock_Offset + 7) = SPACE;
 		display_max = PROGRAM1;
		break;
	case 9:	  		  // 2/2L (1 Program)
		*(information + NoLock_Offset) = SPACE;
 		*(information + NoLock_Offset + 1) = SPACE;
 		*(information + NoLock_Offset + 2) = NO2;
 		*(information + NoLock_Offset + 3) = F_SLASH;
 		*(information + NoLock_Offset + 4) = NO2;
 		*(information + NoLock_Offset + 5) = chL;
 		*(information + NoLock_Offset + 6) = SPACE;
 		*(information + NoLock_Offset + 7) = SPACE;
 		display_max = PROGRAM1;
		break;
	case 10:	  	  // 2/1L (1 Program)
		*(information + NoLock_Offset) = SPACE;
 		*(information + NoLock_Offset + 1) = SPACE;
 		*(information + NoLock_Offset + 2) = NO2;
 		*(information + NoLock_Offset + 3) = F_SLASH;
 		*(information + NoLock_Offset + 4) = NO1;
 		*(information + NoLock_Offset + 5) = chL;
 		*(information + NoLock_Offset + 6) = SPACE;
 		*(information + NoLock_Offset + 7) = SPACE;
 		display_max = PROGRAM1;
		break;
	case 11:	  	  // 3/0L (1 Program)
		*(information + NoLock_Offset) = SPACE;
 		*(information + NoLock_Offset + 1) = SPACE;
 		*(information + NoLock_Offset + 2) = NO3;
 		*(information + NoLock_Offset + 3) = F_SLASH;
 		*(information + NoLock_Offset + 4) = NO0;
 		*(information + NoLock_Offset + 5) = chL;
 		*(information + NoLock_Offset + 6) = SPACE;
 		*(information + NoLock_Offset + 7) = SPACE;
 		display_max = PROGRAM1;
		break;
	case 12:	  	  // 3/0L (1 Program)
		*(information + NoLock_Offset) = SPACE;
 		*(information + NoLock_Offset + 1) = SPACE;
 		*(information + NoLock_Offset + 2) = NO3;
 		*(information + NoLock_Offset + 3) = F_SLASH;
 		*(information + NoLock_Offset + 4) = NO0;
 		*(information + NoLock_Offset + 5) = chL;
 		*(information + NoLock_Offset + 6) = SPACE;
 		*(information + NoLock_Offset + 7) = SPACE;
 		display_max = PROGRAM1;
		break;
	default:  		  // non-dolby AC3
		*(information + NoLock_Offset) = chD;
 		*(information + NoLock_Offset + 1) = cho;
		*(information + NoLock_Offset + 2) = chl;
 		*(information + NoLock_Offset + 3) = chb;
 		*(information + NoLock_Offset + 4) = chy;
		*(information + NoLock_Offset + 5) = chE;
 		*(information + NoLock_Offset + 6) = chr;
 		*(information + NoLock_Offset + 7) = chr;
		display_max = CONFIGURATION;
		}
}
/*************************************************************/
void PROCESS_DIALNORM_INFORMATION(unsigned char ProgramN)
{
 *(information + NoLock_Offset) = chD;
 *(information + NoLock_Offset + 1) = chn;
 *(information + NoLock_Offset + 3) = SPACE;
 *(information + NoLock_Offset + 4) = SPACE;
 *(information + NoLock_Offset + 5) = SPACE;
 *(information + NoLock_Offset + 6) = SPACE;
 *(information + NoLock_Offset + 7) = SPACE;
 
 switch (ProgramN){
 	case 1:
		 *(information + NoLock_Offset + 2) = NO1;
		 break;
	case 2:
		 *(information + NoLock_Offset + 2) = NO2;
		 break;
	case 3:
		 *(information + NoLock_Offset + 2) = NO3;
		 break;
	case 4:
		 *(information + NoLock_Offset + 2) = NO4;
		 break;
	case 5:
		 *(information + NoLock_Offset + 2) = NO5;
		 break;
	case 6:
		 *(information + NoLock_Offset + 2) = NO6;
		 break;
	case 7:
		 *(information + NoLock_Offset + 2) = NO7;
		 break;
	case 8:
		 *(information + NoLock_Offset + 2) = NO8;
		 break;
	default:   		   // should never get here
		 *(information + NoLock_Offset + 2) = SPACE;
	}
		  
 switch(dialnorm){
 	case 1:
		*(information + NoLock_Offset + 4) = DASH;
 		*(information + NoLock_Offset + 5) = NO1;
 		*(information + NoLock_Offset + 6) = SPACE;
		break;
	case 2:
		*(information + NoLock_Offset + 4) = DASH;
 		*(information + NoLock_Offset + 5) = NO1;
 		*(information + NoLock_Offset + 6) = SPACE;
		break;
	case 3:
		*(information + NoLock_Offset + 4) = DASH;
 		*(information + NoLock_Offset + 5) = NO1;
 		*(information + NoLock_Offset + 6) = SPACE;
		break;
	case 4:
		*(information + NoLock_Offset + 4) = DASH;
 		*(information + NoLock_Offset + 5) = NO1;
 		*(information + NoLock_Offset + 6) = SPACE;
		break;
	case 5:
		*(information + NoLock_Offset + 4) = DASH;
 		*(information + NoLock_Offset + 5) = NO1;
 		*(information + NoLock_Offset + 6) = SPACE;
		break;
	case 6:
		*(information + NoLock_Offset + 4) = DASH;
 		*(information + NoLock_Offset + 5) = NO1;
 		*(information + NoLock_Offset + 6) = SPACE;
		break;
	case 7:
		*(information + NoLock_Offset + 4) = DASH;
 		*(information + NoLock_Offset + 5) = NO1;
 		*(information + NoLock_Offset + 6) = SPACE;
		break;
	case 8:
		*(information + NoLock_Offset + 4) = DASH;
 		*(information + NoLock_Offset + 5) = NO1;
 		*(information + NoLock_Offset + 6) = SPACE;
		break;
	case 9:
		*(information + NoLock_Offset + 4) = DASH;
 		*(information + NoLock_Offset + 5) = NO1;
 		*(information + NoLock_Offset + 6) = SPACE;
		break;
	case 10:
		*(information + NoLock_Offset + 4) = DASH;
 		*(information + NoLock_Offset + 5) = NO1;
 		*(information + NoLock_Offset + 6) = NO0;
		break;
	case 11:
		*(information + NoLock_Offset + 4) = DASH;
 		*(information + NoLock_Offset + 5) = NO1;
 		*(information + NoLock_Offset + 6) = NO1;
		break;
	case 12:
		*(information + NoLock_Offset + 4) = DASH;
 		*(information + NoLock_Offset + 5) = NO1;
 		*(information + NoLock_Offset + 6) = NO2;
		break;
	case 13:
		*(information + NoLock_Offset + 4) = DASH;
 		*(information + NoLock_Offset + 5) = NO1;
 		*(information + NoLock_Offset + 6) = NO3;
		break;
	case 14:
		*(information + NoLock_Offset + 4) = DASH;
 		*(information + NoLock_Offset + 5) = NO1;
 		*(information + NoLock_Offset + 6) = NO4;
		break;
	case 15:
		*(information + NoLock_Offset + 4) = DASH;
 		*(information + NoLock_Offset + 5) = NO1;
 		*(information + NoLock_Offset + 6) = NO5;
		break;
	case 16:
		*(information + NoLock_Offset + 4) = DASH;
 		*(information + NoLock_Offset + 5) = NO1;
 		*(information + NoLock_Offset + 6) = NO6;
		break;
	case 17:
		*(information + NoLock_Offset + 4) = DASH;
 		*(information + NoLock_Offset + 5) = NO1;
 		*(information + NoLock_Offset + 6) = NO7;
		break;
	case 18:
		*(information + NoLock_Offset + 4) = DASH;
 		*(information + NoLock_Offset + 5) = NO1;
 		*(information + NoLock_Offset + 6) = NO8;
		break;
	case 19:
		*(information + NoLock_Offset + 4) = DASH;
 		*(information + NoLock_Offset + 5) = NO1;
 		*(information + NoLock_Offset + 6) = NO9;
		break;
	case 20:
		*(information + NoLock_Offset + 4) = DASH;
 		*(information + NoLock_Offset + 5) = NO2;
 		*(information + NoLock_Offset + 6) = NO0;
		break;
	case 21:
		*(information + NoLock_Offset + 4) = DASH;
 		*(information + NoLock_Offset + 5) = NO2;
 		*(information + NoLock_Offset + 6) = NO1;
		break;
	case 22:
		*(information + NoLock_Offset + 4) = DASH;
 		*(information + NoLock_Offset + 5) = NO2;
 		*(information + NoLock_Offset + 6) = NO2;
		break;
	case 23:
		*(information + NoLock_Offset + 4) = DASH;
 		*(information + NoLock_Offset + 5) = NO2;
 		*(information + NoLock_Offset + 6) = NO3;
		break;
	case 24:
		*(information + NoLock_Offset + 4) = DASH;
 		*(information + NoLock_Offset + 5) = NO2;
 		*(information + NoLock_Offset + 6) = NO4;
		break;
	case 25:
		*(information + NoLock_Offset + 4) = DASH;
 		*(information + NoLock_Offset + 5) = NO2;
 		*(information + NoLock_Offset + 6) = NO5;
		break;
	case 26:
		*(information + NoLock_Offset + 4) = DASH;
 		*(information + NoLock_Offset + 5) = NO2;
 		*(information + NoLock_Offset + 6) = NO6;
		break;
	case 27:
		*(information + NoLock_Offset + 4) = DASH;
 		*(information + NoLock_Offset + 5) = NO2;
 		*(information + NoLock_Offset + 6) = NO7;
		break;
	case 28:
		*(information + NoLock_Offset + 4) = DASH;
 		*(information + NoLock_Offset + 5) = NO2;
 		*(information + NoLock_Offset + 6) = NO8;
		break;
	case 29:
		*(information + NoLock_Offset + 4) = DASH;
 		*(information + NoLock_Offset + 5) = NO2;
 		*(information + NoLock_Offset + 6) = NO9;
		break;
	case 30:
		*(information + NoLock_Offset + 4) = DASH;
 		*(information + NoLock_Offset + 5) = NO3;
 		*(information + NoLock_Offset + 6) = NO0;
		break;
	case 31:
		*(information + NoLock_Offset + 4) = DASH;
 		*(information + NoLock_Offset + 5) = NO3;
 		*(information + NoLock_Offset + 6) = NO1;
		break;
	default:  		  // not a vaild number
		*(information + NoLock_Offset + 4) = chN;
 		*(information + NoLock_Offset + 5) = chA;
 		*(information + NoLock_Offset + 6) = chN;
		}
}
/*************************************************************/
void PROCESS_METADATA_INFORMATION(void)
{
 switch(format){
	   	case NO_LOCK:
		 	  *(information + NoLock_Offset) = SPACE;
			  *(information + NoLock_Offset + 1) = chN;
			  *(information + NoLock_Offset + 2) = cho;
			  *(information + NoLock_Offset + 3) = SPACE;
			  *(information + NoLock_Offset + 4) = chL;
			  *(information + NoLock_Offset + 5) = cho;
			  *(information + NoLock_Offset + 6) = chc;
			  *(information + NoLock_Offset + 7) = chk;
			  display_max = display_min = display = CONFIGURATION;
			  break;
		case PCM:
			  *(information + NoLock_Offset) = SPACE;
			  *(information + NoLock_Offset + 1) = SPACE;
			  *(information + NoLock_Offset + 2) = SPACE;
			  *(information + NoLock_Offset + 3) = chP;
			  *(information + NoLock_Offset + 4) = chC;
			  *(information + NoLock_Offset + 5) = chM;
			  *(information + NoLock_Offset + 6) = SPACE;
			  *(information + NoLock_Offset + 7) = SPACE;
			  display_max = display_min = display = CONFIGURATION;
			  break;
		case DOLBYDIGITAL:
		 	  display_min = CONFIGURATION;
			  PROCESS_DOLBYDIGITAL_INFORMATION();
			  break;
		case DOLBYE:
			  display_min = CONFIGURATION;
			  PROCESS_DOLBYE_INFORMATION();
			  break;
		default:	//should never get here
			  *(information + NoLock_Offset) = SPACE;
			  *(information + NoLock_Offset + 1) = chN;
			  *(information + NoLock_Offset + 2) = cho;
			  *(information + NoLock_Offset + 3) = SPACE;
			  *(information + NoLock_Offset + 4) = chL;
			  *(information + NoLock_Offset + 5) = cho;
			  *(information + NoLock_Offset + 6) = chc;
			  *(information + NoLock_Offset + 7) = chk;
			  display_max = display_min = display = CONFIGURATION;
			  }
}
/*************************************************************/
void PROCESS_VOLUME_INFORMATION(unsigned char volume_level1)
{
  unsigned int hundreds, ones, tens;
  
 	 	*(line5 + Volume_Offset + 4) = SPACE;
		*(line5 + Volume_Offset + 5) = SPACE;
		*(line5 + Volume_Offset + 6) = SPACE;
		
		if (volume_level1 == 255){
		   *(line5 + Volume_Offset + 4) = NO2;
		   *(line5 + Volume_Offset + 5) = NO5;
		   *(line5 + Volume_Offset + 6) = NO5;
		}
		else if (volume_level1 == 0){
		   *(line5 + Volume_Offset + 4) = SPACE;
		   *(line5 + Volume_Offset + 5) = SPACE;
		   *(line5 + Volume_Offset + 6) = NO0;
		}
		else{
			 hundreds = volume_level1/100;
			 tens = ((volume_level1/10) - (hundreds*10));
			 ones = volume_level1 - ((volume_level1/10)*10);
			 
			 if (hundreds != 0)
			 	*(line5 + Volume_Offset + 4) = hundreds + 0x30;
			 else
			    *(line5 + Volume_Offset + 4) = SPACE;
				
		     if ((tens == 0) && (hundreds == 0))
			 	*(line5 + Volume_Offset + 5) = SPACE;
			 else
			 	*(line5 + Volume_Offset + 5) = tens + 0x30; 
			 
			 *(line5 + Volume_Offset + 6) = ones + 0x30;
			 
			 }
}
/*************************************************************
void PROCESS_VOLUME_INFORMATION(unsigned char volume_level1)
{
 	 	*(line5 + Volume_Offset) = SPACE;
		*(line5 + Volume_Offset + 1) = SPACE;
		*(line5 + Volume_Offset + 2) = SPACE;
		*(line5 + Volume_Offset + 3) = SPACE;
		*(line5 + Volume_Offset + 4) = SPACE;
		*(line5 + Volume_Offset + 5) = SPACE;
		*(line5 + Volume_Offset + 6) = SPACE;
		*(line5 + Volume_Offset + 7) = SPACE;
		
		if (volume_level1 == 0){
		 	  *(line5 + Volume_Offset + 2) = chM;
		   	  *(line5 + Volume_Offset + 3) = chu;
		   	  *(line5 + Volume_Offset + 4) = cht;
		   	  *(line5 + Volume_Offset + 5) = che;
			  level = 0;			  //mute level for DSP
			  }
		else if (volume_level1 <= 60 && volume_level1 > 0){ // 1 - 1 bar
			  *(line5 + Volume_Offset) = VOLUME_BAR1;
			  }
		else if (volume_level1 <= 65 && volume_level1 > 60){ // 2 - 2 bars
		 	  *(line5 + Volume_Offset) = VOLUME_BAR2;
			  }
		else if (volume_level1 <= 70 && volume_level1 > 65){ // 3 - 3 bars
			  *(line5 + Volume_Offset) = VOLUME_BAR3;
			  }
		else if (volume_level1 <= 75 && volume_level1 > 70){ // 4 - 4 bars
			  *(line5 + Volume_Offset) = VOLUME_BAR4;
			  }
		else if (volume_level1 <= 80 && volume_level1 > 75){ // 5 - 5 bars
			  *(line5 + Volume_Offset) = VOLUME_BAR5;
			  }
		else if (volume_level1 <= 85 && volume_level1 > 80){ // 6 - 6 bars
			  *(line5 + Volume_Offset) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR1;
			  }
		else if (volume_level1 <= 90 && volume_level1 > 85){ // 7 - 7 bars
			  *(line5 + Volume_Offset) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR2;
			  }
		else if (volume_level1 <= 95 && volume_level1 > 90){ // 8 - 8 bars
			  *(line5 + Volume_Offset) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR3;
			  }
		else if (volume_level1 <= 100 && volume_level1 > 95){  // 9 - 1 bar
			  *(line5 + Volume_Offset) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR4;
			  }
		else if (volume_level1 <= 105 && volume_level1 > 100){ // 10 - 2 bars
		 	  *(line5 + Volume_Offset) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR5;
			  }
		else if (volume_level1 <= 110 && volume_level1 > 105){ // 11 - 3 bars
			  *(line5 + Volume_Offset) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR1;
			  }
		else if (volume_level1 <= 115 && volume_level1 > 110){ // 12 - 4 bars
			  *(line5 + Volume_Offset) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR2;
			  }
		else if (volume_level1 <= 120 && volume_level1 > 115){ // 13 - 5 bars
			  *(line5 + Volume_Offset) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR3;
			  }
		else if (volume_level1 <= 125 && volume_level1 > 120){ // 14 - 6 bars
			  *(line5 + Volume_Offset) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR4;
			  }
		else if (volume_level1 <= 130 && volume_level1 > 125){ // 15 - 7 bars
			  *(line5 + Volume_Offset) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR5;
			  }
		else if (volume_level1 <= 135 && volume_level1 > 130){ // 16 - 8 bars
			  *(line5 + Volume_Offset) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 3) = VOLUME_BAR1;
			  }
		else if (volume_level1 <= 140 && volume_level1 > 135){ // 17 - 1 bar
			  *(line5 + Volume_Offset) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 3) = VOLUME_BAR2;
			  }
		else if (volume_level1 <= 145 && volume_level1 > 140){ // 18 - 2 bars
		 	  *(line5 + Volume_Offset) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 3) = VOLUME_BAR3;
			  }
		else if (volume_level1 <= 150 && volume_level1 > 145){ // 19 - 3 bars
			  *(line5 + Volume_Offset) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 3) = VOLUME_BAR4;
			  }
		else if (volume_level1 <= 155 && volume_level1 > 150){ // 20 - 4 bars
			  *(line5 + Volume_Offset) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 3) = VOLUME_BAR5;
			  }
		else if (volume_level1 <= 160 && volume_level1 > 155){ // 21 - 5 bars
			  *(line5 + Volume_Offset) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 3) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 4) = VOLUME_BAR1;
			  }
		else if (volume_level1 <= 165 && volume_level1 > 160){ // 22 - 6 bars
			  *(line5 + Volume_Offset) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 3) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 4) = VOLUME_BAR2;
			  }
		else if (volume_level1 <= 170 && volume_level1 > 165){ // 23 - 7 bars
			  *(line5 + Volume_Offset) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 3) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 4) = VOLUME_BAR3;
			  }
		else if (volume_level1 <= 175 && volume_level1 > 170){ // 24 - 8 bars
			  *(line5 + Volume_Offset) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 3) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 4) = VOLUME_BAR4;
			  }
		else if (volume_level1 <= 180 && volume_level1 > 175){ // 25 - 1 bar
			  *(line5 + Volume_Offset) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 3) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 4) = VOLUME_BAR5;
			  }
		else if (volume_level1 <= 185 && volume_level1 > 180){ // 26 - 2 bars
		 	  *(line5 + Volume_Offset) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 3) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 4) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 5) = VOLUME_BAR1;
			  }
		else if (volume_level1 <= 190 && volume_level1 > 185){ // 27 - 3 bars
			  *(line5 + Volume_Offset) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 3) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 4) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 5) = VOLUME_BAR2;
			  }
		else if (volume_level1 <= 195 && volume_level1 > 190){ // 28 - 4 bars
			  *(line5 + Volume_Offset) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 3) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 4) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 5) = VOLUME_BAR3;
			  }
		else if (volume_level1 <= 200 && volume_level1 > 195){ // 29 - 5 bars
			  *(line5 + Volume_Offset) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 3) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 4) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 5) = VOLUME_BAR4;
			  }
		else if (volume_level1 <= 205 && volume_level1 > 200){ // 30 - 6 bars
			  *(line5 + Volume_Offset) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 3) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 4) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 5) = VOLUME_BAR5;
			  }
		else if (volume_level1 <= 210 && volume_level1 > 205){ // 31 - 7 bars
			  *(line5 + Volume_Offset) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 3) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 4) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 5) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 6) = VOLUME_BAR1;
			  }
		else if (volume_level1 <= 215 && volume_level1 > 210){ // 32 - 8 bars
			  *(line5 + Volume_Offset) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 3) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 4) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 5) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 6) = VOLUME_BAR2;
			  }
		else if (volume_level1 <= 220 && volume_level1 > 215){ // 33 - 1 bar
			  *(line5 + Volume_Offset) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 3) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 4) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 5) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 6) = VOLUME_BAR3;
			  }
		else if (volume_level1 <= 225 && volume_level1 > 220){ // 34 - 2 bars
		 	  *(line5 + Volume_Offset) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 3) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 4) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 5) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 6) = VOLUME_BAR4;
			  }
		else if (volume_level1 <= 230 && volume_level1 > 225){ // 35 - 3 bars
			  *(line5 + Volume_Offset) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 3) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 4) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 5) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 6) = VOLUME_BAR5;
			  }
		else if (volume_level1 <= 235 && volume_level1 > 230){ // 36 - 4 bars
			  *(line5 + Volume_Offset) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 3) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 4) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 5) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 6) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 7) = VOLUME_BAR1;
			  }
		else if (volume_level1 <= 240 && volume_level1 > 235){ // 37 - 5 bars
			  *(line5 + Volume_Offset) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 3) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 4) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 5) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 6) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 7) = VOLUME_BAR2;
			  }
		else if (volume_level1 <= 245 && volume_level1 > 240){ // 38 - 6 bars
			  *(line5 + Volume_Offset) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 3) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 4) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 5) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 6) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 7) = VOLUME_BAR3;
			  }
		else if (volume_level1 <= 250 && volume_level1 > 245){ // 39 - 7 bars
			  *(line5 + Volume_Offset) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 3) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 4) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 5) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 6) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 7) = VOLUME_BAR4;
			  }
		else if (volume_level1 <= 255 && volume_level1 > 250){ // 40 - 8 bars
			  *(line5 + Volume_Offset) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 1) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 2) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 3) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 4) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 5) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 6) = VOLUME_BAR5;
			  *(line5 + Volume_Offset + 7) = VOLUME_BAR5;
			  }
}
/*************************************************************/
void UPDATE_DISPLAY(void)
{
	//if (volume_display == YES){
	if (screen_display == VOLUME_SCREEN){
		//level = volume;
		PROCESS_VOLUME_INFORMATION(volume);
		}
	else if (screen == INFORMATION_SCREEN){
		PROCESS_METADATA_INFORMATION();
		}
	else if (screen == MIX_CHANNEL_SCREEN){
	   screen_display = MIX_CHANNEL_SCREEN;
	   PROCESS_MIX_SOURCES();
	   }
	else if (screen == MIX_GAIN_SCREEN){
	   screen_display = MIX_GAIN_SCREEN;
	   if (preset_index == PRESETA)
	   	  PROCESS_GAIN_SOURCESA();
	   if (preset_index == PRESETB)
	   	  PROCESS_GAIN_SOURCESB();
	   if (preset_index == PRESETC)
	   	  PROCESS_GAIN_SOURCESC();
	   if (preset_index == PRESETD)
	   	  PROCESS_GAIN_SOURCESD();
	   }
    else if (screen == SOURCE_SCREEN){
	   screen_display = SOURCE_SCREEN;
	   PROCESS_AUDIO_SOURCE(source);
	   }
	else if (screen == REFERENCE_SCREEN){
	   screen_display = REFERENCE_SCREEN;
	   PROCESS_REFERENCE_SOURCE();
	   }
	else if (screen == PRESET_SCREEN){
	   screen_display = PRESET_SCREEN;
	   PROCESS_PRESET_SOURCES();
	   }
	 
	if (refresh){
 	   if (screen_display != VOLUME_SCREEN){
	   	  if ((screen_display == SOURCE_SCREEN) || (screen == SOURCE_SCREEN)){
		  	 	SIEMENS8_lcd_display(line2);
	   	  	 	refresh = NO;					// lcd has been refreshed
	   	  	 	input_refresh = YES;
	   			}
		  else if ((screen_display == REFERENCE_SCREEN) || (screen == REFERENCE_SCREEN)){
		  	 	SIEMENS8_lcd_display(ref_input);
	   	  	 	refresh = NO;					// lcd has been refreshed
	   	  	 	input_refresh = YES;
	   			}
		  else if ((screen_display == PRESET_SCREEN) || (screen == PRESET_SCREEN)){
		  	 	SIEMENS8_lcd_display(presets);
	   	  	 	refresh = NO;					// lcd has been refreshed
	   	  	 	}
		  else if ((screen_display == MIX_CHANNEL_SCREEN) || (screen == MIX_CHANNEL_SCREEN)){
		  	    if (user_change == NO){
				   SIEMENS8_lcd_display(mix_mode);
				   wait_ms(500);
				   wait_ms(500);
				   }
				   
				SIEMENS8_lcd_display(presets);
	   	  	 	refresh = NO;					// lcd has been refreshed
	   	  	 	}
		  else if ((screen_display == MIX_GAIN_SCREEN) || (screen == MIX_GAIN_SCREEN)){
		  	    SIEMENS8_lcd_display(gain);
	   	  	 	refresh = NO;					// lcd has been refreshed
				user_change = NO;
	   	  	 	}
		  else if (screen == INFORMATION_SCREEN){
		  	   SIEMENS8_lcd_display(information);
	   	  	   refresh = NO;					// lcd has been refreshed
	   	  	   }
		}  
	   else if (screen_display == VOLUME_SCREEN){
	   	  SIEMENS8_lcd_display(line5);
	   	  refresh = NO;				 // lcd has been refreshed
	   	  }
	  }
}
/************************************************************/
void ACTIVITY_MONITOR(void)
{
 
 // if the user interface is used the flag should not be zero
 if (screen_display == INFORMATION_SCREEN){	
  	activity_counter = 0;
	//volume_check = 0;
	}
 
 // if there is no volume activity for threshold time return 0
 else if (screen_display == VOLUME_SCREEN){
 	if (activity_counter == NO_ACTIVITY_THRESHOLD){
	  	 screen_display = INFORMATION_SCREEN;
		 screen = INFORMATION_SCREEN;
		 refresh = YES;
		 information_refresh = YES;
		 }
	else
	  activity_counter++;
	  }
 
  // if there is no source activity for threshold time return 0
  else if (screen_display == SOURCE_SCREEN){
  	 if (activity_counter == NO_ACTIVITY_THRESHOLD){
	 	screen_display = INFORMATION_SCREEN;
		refresh = YES;
		screen = INFORMATION_SCREEN;
		information_refresh = YES;
		}
	 else
	   activity_counter++;
	   }
  
  // if there is no reference activity for threshold time return 0
  else if (screen_display == REFERENCE_SCREEN){
  	 if (activity_counter == NO_ACTIVITY_THRESHOLD){
	 	screen_display = INFORMATION_SCREEN;
		refresh = YES;
		screen = INFORMATION_SCREEN;
		information_refresh = YES;
		}
	 else
	   activity_counter++;
	   }
  
  // if there is no preset activity for threshold time return 0
  else if (screen_display == PRESET_SCREEN){
  	 if (activity_counter == NO_ACTIVITY_THRESHOLD){
	 	screen_display = INFORMATION_SCREEN;
		refresh = YES;
		screen = INFORMATION_SCREEN;
		information_refresh = YES;
		}
	 else
	   activity_counter++;
	   }
}
/*************************************************************/
void PROCESS_PUSHBUTTONS(void)
{
 pushbuttons = READ_SWITCHES(PINB);
 TRANSLATE_SWITCHES(pushbuttons);
 DEBOUNCE_PUSHBUTTONS();
}
/*************************************************************/
unsigned char READ_SWITCHES(unsigned char data)
{
 unsigned char i;
 
 i = INVERT_DATA(data);				   //invert data
 
 return i;
} 
/**************************************************************/
void TRANSLATE_SWITCHES(unsigned char data)
{
	 if ((data & PUSHBUTTON_MASK) != 0){
	  	if (pb_release == NO && pb == NO){
		   pb = YES;	   	  // pb is pressed
		   input_refresh = YES;
		   //volume_display = YES;
		}
	}
	else{
		if (pb == YES)
		   pb_release = YES;
	}
}	
/**************************************************************/
void DEBOUNCE_PUSHBUTTONS(void)
{
 if (pb_release == YES){
 	if (pb_counter < PUSHBUTTON_DEBOUNCE)
	   ++pb_counter;
	else{
		pb_counter = 0;
		pb_release = NO;
		pb = NO;
		}
	}
}
/**********************************************************************/
void TRANSLATE_PUSHBUTTONS(unsigned char data)
{
 if (input_refresh == YES){
 	switch (screen){
	case SOURCE_SCREEN:			// different source inputs
		 screen_display = SOURCE_SCREEN;	 // display the source screen
		 
 		 if ((data & 0x02) != 0){ 	// input 4
 	   	 	if ((input & 0x40) == 0){
			   input |=  0x40;	 // turn on input 4
			   input &= ~0x16;   // turn off input 1-3
			   input_number = NO4;
			}
		 }
 		 if ((data & 0x08) != 0){ 	// input 3
 	   	 	if ((input & 0x10) == 0){
			   input |= 0x10;	 // turn on input 3
			   input &= ~0x46;	 // turn off input 1,2 and 4
			   input_number = NO3;
			}
		  }
 		 if ((data & 0x20) != 0){ 	// input 2
		 	if ((input & 0x04) == 0){
			   input |= 0x04;	 // turn on input 2
			   input &= ~0x52;	 // turn off input 1,3 and 4
			   input_number = NO2;
			}
		 }
 		 if ((data & 0x40) != 0){ 	// input 1
		 	if ((input & 0x02) == 0){
			   input |= 0x02;	 // turn on input 1
			   input &= ~ 0x54;	 // turn off input 2-4
			   input_number = NO1;
			}
		 }
 		 
		 // PRESET CHANGES
		 
		 if (format > PCM){
		    
			if ((data & 0x01) != 0){	 // preset D
		 	   screen = PRESET_SCREEN;	 //next time in go to preset select screen
		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
 	   	 	   //information_refresh = YES; // send preset information
		 	   if ((input & 0x80) == 0){
			   	  input |=  0x80;	  	 // turn on preset D
			   	  input &= ~0x29;    	 // turn off input A-C
			   	  preset = chD;
			   	  preset_tally = input & PRESET_MASK;
			   	  }
			   else{
			   	  input &= ~0x80;		// turn off preset D
			   	  preset = 0;
			   	  preset_tally = input & PRESET_MASK;
			   	  }
		 	}
		 	if ((data & 0x04) != 0){ 	// preset C
 	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
 	   	 	   //information_refresh = YES; // send preset information
		 	   if ((input & 0x20) == 0){
			   	  input |=  0x20;	  	 // turn on preset C
			   	  input &= ~0x89;    	 // turn off input A,B,D
			   	  preset = chC;
			   	  preset_tally = input & PRESET_MASK;
			   	  }
			   else{
			   	  input &= ~0x20;		// turn off preset C
			   	  preset = 0;
			   	  preset_tally = input & PRESET_MASK;
			   	  }
		 	}
		 	if ((data & 0x10) != 0){ 	// preset B
 	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
 	   	 	   //information_refresh = YES; // send preset information
		 	   if ((input & 0x08) == 0){
			   	  input |=  0x08;	  	 // turn on preset B
			   	  input &= ~0xA1;    	 // turn off input A,C,D
			   	  preset = chB;
			   	  preset_tally = input & PRESET_MASK;
			   	  }
			   else{
			   	  input &= ~0x08;		// turn off preset B
			   	  preset = 0;
			   	  preset_tally = input & PRESET_MASK;
			   	  }
		 	}
		 	if ((data & 0x80) != 0){ 	// preset A
 	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
 	   	 	   //information_refresh = YES; // send preset information
		 	   if ((input & 0x01) == 0){
			   	  input |=  0x01;	  	 // turn on preset A
			   	  input &= ~0xA8;    	 // turn off input B-D
			   	  preset = chA;
			   	  preset_tally = input & PRESET_MASK;
			   	  }
			   else{
			   	  input &= ~0x01;		// turn off preset A
			   	  preset = 0;
			   	  preset_tally = input & PRESET_MASK;
			   	  }
		    }
		 }
		 else{	  // if the format is PCM or NO LOCK, the presets are not applicable
		   	//information_refresh = YES; // send preset information
		 	input &= ~0xA9;    	 // turn off input A-D
			preset = 0;
			preset_tally = input & PRESET_MASK;
			}   	
			
		 SAVE_INPUT_SOURCE_INFORMATION();
		 break;
	
	case PRESET_SCREEN:			// different mix inputs
		 activity_counter = 0;
		 screen_display = PRESET_SCREEN;	 // display the source screen
 		 refresh = YES;	   //you must update the screen to acknowledge the change
		 //information_refresh = YES; // send preset information
		 
 		 if ((data & 0x01) != 0){	// preset D
 	   	 	if ((input & 0x80) == 0){
			   input |=  0x80;	  	 // turn on preset D
			   input &= ~0x29;    	 // turn off input A-C
			   preset = chD;
			   preset_tally = input & PRESET_MASK;
			   }
			else{
			   input &= ~0x80;		// turn off preset D
			   preset = 0;
			   preset_tally = input & PRESET_MASK;
			   }
		 }
 		 if ((data & 0x04) != 0){ 	// preset C
 	   	 	if ((input & 0x20) == 0){
			   input |=  0x20;	  	 // turn on preset C
			   input &= ~0x89;    	 // turn off input A,B,D
			   preset = chC;
			   preset_tally = input & PRESET_MASK;
			   }
			else{
			   input &= ~0x20;		// turn off preset C
			   preset = 0;
			   preset_tally = input & PRESET_MASK;
			   }
		 }
 		 if ((data & 0x10) != 0){ 	// preset B
 	   	 	if ((input & 0x08) == 0){
			   input |=  0x08;	  	 // turn on preset B
			   input &= ~0xA1;    	 // turn off input A,C,D
			   preset = chB;
			   preset_tally = input & PRESET_MASK;
			   }
			else{
			   input &= ~0x08; 		// turn off preset B
			   preset = 0;
			   preset_tally = input & PRESET_MASK;
			   }
		 }
 		 if ((data & 0x80) != 0){ 	// preset A
 	   	 	if ((input & 0x01) == 0){
			   input |=  0x01;	  	 // turn on preset A
			   input &= ~0xA8;    	 // turn off input B-D
			   preset = chA;
			   preset_tally = input & PRESET_MASK;
			   }
			else{
			   input &= ~0x01;		// turn off preset A
			   preset = 0;
			   preset_tally = input & PRESET_MASK;
			   }
		 }
		 
		 // SOURCE CHANGES
		 
		 if ((data & 0x02) != 0){ 	// input 4
 	   	 	screen = SOURCE_SCREEN;	   //next time in go to source input screen
		 	screen_display = SOURCE_SCREEN;	 // display the source screen
		 	if ((input & 0x40) == 0){
			   input |=  0x40;	 // turn on input 4
			   input &= ~0x16;   // turn off input 1-3
			   input_number = NO4;
			   }
		 }
		 if ((data & 0x08) != 0){ 	// input 3
 	   	 	screen = SOURCE_SCREEN;	   //next time in go to source input screen
		 	screen_display = SOURCE_SCREEN;	 // display the source screen
		 	if ((input & 0x10) == 0){
			   input |= 0x10;	 // turn on input 3
			   input &= ~0x46;	 // turn off input 1,2 and 4
			   input_number = NO3;
			   }
		  }
 		 if ((data & 0x20) != 0){ 	// input 2
		 	screen = SOURCE_SCREEN;	   //next time in go to source input screen
		 	screen_display = SOURCE_SCREEN;	 // display the source screen
		 	if ((input & 0x04) == 0){
			   input |= 0x04;	 // turn on input 2
			   input &= ~0x52;	 // turn off input 1,3 and 4
			   input_number = NO2;
			   }
		 }
 		 if ((data & 0x40) != 0){ 	// input 1
		 	screen = SOURCE_SCREEN;	   //next time in go to source input screen
		    screen_display = SOURCE_SCREEN;	 // display the source screen
		 	if ((input & 0x02) == 0){
			   input |= 0x02;	 // turn on input 1
			   input &= ~ 0x54;	 // turn off input 2-4
			   input_number = NO1;
			   }
		 }
		 break;
	
	case MIX_GAIN_SCREEN:
		 // if in mix gain mode the pushbuttons will do nothing
		 break;
		 
	case MIX_CHANNEL_SCREEN:
		 refresh = YES;	   //you must update the screen to acknowledge the change
		 
		 if (preset_index == PRESETA){
		 	REFRESH_MIX_OUTPUT_LEDSA();
			STORE_MIX_CHANNELS_VALUESA(data);
			}
		 if (preset_index == PRESETB){
		 	REFRESH_MIX_OUTPUT_LEDSB();
			STORE_MIX_CHANNELS_VALUESB(data);
			}
		 if (preset_index == PRESETC){
		 	REFRESH_MIX_OUTPUT_LEDSC();
			STORE_MIX_CHANNELS_VALUESC(data);
			}
		 if (preset_index == PRESETD){
		 	REFRESH_MIX_OUTPUT_LEDSD();
			STORE_MIX_CHANNELS_VALUESD(data);
			}
			
		 user_change = YES;		   // do not show the MIX SETUP window
		 		  
		 break;
		 
	default:			// different source inputs
 		 refresh = YES;	   //you must update the screen to acknowledge the change
		 PROCESS_AUDIO_SOURCE(source);
		 
		 if (format > PCM){
		    
			if ((data & 0x01) != 0){	 // preset D
		 	   screen = PRESET_SCREEN;	 //next time in go to preset select screen
		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
 	   	 	   //information_refresh = YES; // send preset information
		 	   if ((input & 0x80) == 0){
			   	  input |=  0x80;	  	 // turn on preset D
			   	  input &= ~0x29;    	 // turn off input A-C
			   	  preset = chD;
			   	  preset_tally = input & PRESET_MASK;
			   	  }
			   else{
			   	  input &= ~0x80;		// turn off preset D
			   	  preset = 0;
			   	  preset_tally = input & PRESET_MASK;
			   	  }
		 	}
		 	if ((data & 0x04) != 0){ 	// preset C
 	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
 	   	 	   //information_refresh = YES; // send preset information
		 	   if ((input & 0x20) == 0){
			   	  input |=  0x20;	  	 // turn on preset C
			   	  input &= ~0x89;    	 // turn off input A,B,D
			   	  preset = chC;
			   	  preset_tally = input & PRESET_MASK;
			   	  }
			   else{
			   	  input &= ~0x20;		// turn off preset C
			   	  preset = 0;
			   	  preset_tally = input & PRESET_MASK;
			   	  }
		 	}
		 	if ((data & 0x10) != 0){ 	// preset B
 	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
 	   	 	   //information_refresh = YES; // send preset information
		 	   if ((input & 0x08) == 0){
			   	  input |=  0x08;	  	 // turn on preset B
			   	  input &= ~0xA1;    	 // turn off input A,C,D
			   	  preset = chB;
			   	  preset_tally = input & PRESET_MASK;
			   	  }
			   else{
			   	  input &= ~0x08;		// turn off preset B
			   	  preset = 0;
			   	  preset_tally = input & PRESET_MASK;
			   	  }
		 	}
		 	if ((data & 0x80) != 0){ 	// preset A
 	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
 	   	 	   //information_refresh = YES; // send preset information
		 	   if ((input & 0x01) == 0){
			   	  input |=  0x01;	  	 // turn on preset A
			   	  input &= ~0xA8;    	 // turn off input B-D
			   	  preset = chA;
			   	  preset_tally = input & PRESET_MASK;
			   	  }
			   else{
			   	  input &= ~0x01;		// turn off preset A
			   	  preset = 0;
			   	  preset_tally = input & PRESET_MASK;
			   	  }
		    }
		 }
		 else{	  // if the format is PCM or NO LOCK, the presets are not applicable
		   	//information_refresh = YES; // send preset information
		 	input &= ~0xA9;    	 // turn off input A-D
			preset = 0;
			preset_tally = input & PRESET_MASK;
			}   	  
 		 
		 if ((data & 0x02) != 0){ 	// input 4
 	   	 	screen = SOURCE_SCREEN;	   //next time in go to source input screen
		 	screen_display = SOURCE_SCREEN;	 // display the source screen
		 	if ((input & 0x40) == 0){
			   input |=  0x40;	 // turn on input 4
			   input &= ~0x16;   // turn off input 1-3
			   input_number = NO4;
			   }
		 }
		 if ((data & 0x08) != 0){ 	// input 3
 	   	 	screen = SOURCE_SCREEN;	   //next time in go to source input screen
		 	screen_display = SOURCE_SCREEN;	 // display the source screen
		 	if ((input & 0x10) == 0){
			   input |= 0x10;	 // turn on input 3
			   input &= ~0x46;	 // turn off input 1,2 and 4
			   input_number = NO3;
			   }
		  }
 		 if ((data & 0x20) != 0){ 	// input 2
		 	screen = SOURCE_SCREEN;	   //next time in go to source input screen
		 	screen_display = SOURCE_SCREEN;	 // display the source screen
		 	if ((input & 0x04) == 0){
			   input |= 0x04;	 // turn on input 2
			   input &= ~0x52;	 // turn off input 1,3 and 4
			   input_number = NO2;
			   }
		 }
 		 if ((data & 0x40) != 0){ 	// input 1
		 	screen = SOURCE_SCREEN;	   //next time in go to source input screen
		    screen_display = SOURCE_SCREEN;	 // display the source screen
		 	if ((input & 0x02) == 0){
			   input |= 0x02;	 // turn on input 1
			   input &= ~ 0x54;	 // turn off input 2-4
			   input_number = NO1;
			   }
		 }
	SAVE_INPUT_SOURCE_INFORMATION();
	}
 PORTA = OUTPUT_LEDS(input, 0xFF);
 input_refresh = NO;
 }

}
/**********************************************************************/
void STORE_MIX_CHANNELS_VALUESA(unsigned char data1)
{
 	 	 if ((data1 & 0x01) != 0){	// ch 8
		 	input = input ^ 0x80;
			mix_channelsA[CHANNEL8] = mix_channelsA[CHANNEL8] ^ 0x01;
		 	}
 		 if ((data1 & 0x04) != 0){ 	// ch 7
 	   	 	input = input ^ 0x20;
			mix_channelsA[CHANNEL7] = mix_channelsA[CHANNEL7] ^ 0x01;
		 	}
		 if ((data1 & 0x10) != 0){ 	// ch 6
 	   	 	input = input ^ 0x08;
			mix_channelsA[CHANNEL6] = mix_channelsA[CHANNEL6] ^ 0x01;
		 	}
		 if ((data1 & 0x80) != 0){ 	// ch 5
 	   	 	input = input ^ 0x01;
			mix_channelsA[CHANNEL5] = mix_channelsA[CHANNEL5] ^ 0x01;
		 	}
		 if ((data1 & 0x02) != 0){ 	// ch 4
 	   	 	input = input ^ 0x40;
			mix_channelsA[CHANNEL4] = mix_channelsA[CHANNEL4] ^ 0x01;
		 	}
 		 if ((data1 & 0x08) != 0){ 	// ch 3
 	   	 	input = input ^ 0x10;
			mix_channelsA[CHANNEL3] = mix_channelsA[CHANNEL3] ^ 0x01;
		 	}
 		 if ((data1 & 0x20) != 0){ 	// ch 2
		 	input = input ^ 0x04;
			mix_channelsA[CHANNEL2] = mix_channelsA[CHANNEL2] ^ 0x01;
		 	}
 		 if ((data1 & 0x40) != 0){ 	// ch 1
		 	input = input ^ 0x02;
			mix_channelsA[CHANNEL1] = mix_channelsA[CHANNEL1] ^ 0x01;
		 	}
}
/**********************************************************************/
void STORE_MIX_CHANNELS_VALUESB(unsigned char data1)
{
 	 	 if ((data1 & 0x01) != 0){	// ch 8
		 	input = input ^ 0x80;
			mix_channelsB[CHANNEL8] = mix_channelsB[CHANNEL8] ^ 0x01;
		 	}
 		 if ((data1 & 0x04) != 0){ 	// ch 7
 	   	 	input = input ^ 0x20;
			mix_channelsB[CHANNEL7] = mix_channelsB[CHANNEL7] ^ 0x01;
		 	}
		 if ((data1 & 0x10) != 0){ 	// ch 6
 	   	 	input = input ^ 0x08;
			mix_channelsB[CHANNEL6] = mix_channelsB[CHANNEL6] ^ 0x01;
		 	}
		 if ((data1 & 0x80) != 0){ 	// ch 5
 	   	 	input = input ^ 0x01;
			mix_channelsB[CHANNEL5] = mix_channelsB[CHANNEL5] ^ 0x01;
		 	}
		 if ((data1 & 0x02) != 0){ 	// ch 4
 	   	 	input = input ^ 0x40;
			mix_channelsB[CHANNEL4] = mix_channelsB[CHANNEL4] ^ 0x01;
		 	}
 		 if ((data1 & 0x08) != 0){ 	// ch 3
 	   	 	input = input ^ 0x10;
			mix_channelsB[CHANNEL3] = mix_channelsB[CHANNEL3] ^ 0x01;
		 	}
 		 if ((data1 & 0x20) != 0){ 	// ch 2
		 	input = input ^ 0x04;
			mix_channelsB[CHANNEL2] = mix_channelsB[CHANNEL2] ^ 0x01;
		 	}
 		 if ((data1 & 0x40) != 0){ 	// ch 1
		 	input = input ^ 0x02;
			mix_channelsB[CHANNEL1] = mix_channelsB[CHANNEL1] ^ 0x01;
		 	}
}
/**********************************************************************/
void STORE_MIX_CHANNELS_VALUESC(unsigned char data1)
{
 	 	 if ((data1 & 0x01) != 0){	// ch 8
		 	input = input ^ 0x80;
			mix_channelsC[CHANNEL8] = mix_channelsC[CHANNEL8] ^ 0x01;
		 	}
 		 if ((data1 & 0x04) != 0){ 	// ch 7
 	   	 	input = input ^ 0x20;
			mix_channelsC[CHANNEL7] = mix_channelsC[CHANNEL7] ^ 0x01;
		 	}
		 if ((data1 & 0x10) != 0){ 	// ch 6
 	   	 	input = input ^ 0x08;
			mix_channelsC[CHANNEL6] = mix_channelsC[CHANNEL6] ^ 0x01;
		 	}
		 if ((data1 & 0x80) != 0){ 	// ch 5
 	   	 	input = input ^ 0x01;
			mix_channelsC[CHANNEL5] = mix_channelsC[CHANNEL5] ^ 0x01;
		 	}
		 if ((data1 & 0x02) != 0){ 	// ch 4
 	   	 	input = input ^ 0x40;
			mix_channelsC[CHANNEL4] = mix_channelsC[CHANNEL4] ^ 0x01;
		 	}
 		 if ((data1 & 0x08) != 0){ 	// ch 3
 	   	 	input = input ^ 0x10;
			mix_channelsC[CHANNEL3] = mix_channelsC[CHANNEL3] ^ 0x01;
		 	}
 		 if ((data1 & 0x20) != 0){ 	// ch 2
		 	input = input ^ 0x04;
			mix_channelsC[CHANNEL2] = mix_channelsC[CHANNEL2] ^ 0x01;
		 	}
 		 if ((data1 & 0x40) != 0){ 	// ch 1
		 	input = input ^ 0x02;
			mix_channelsC[CHANNEL1] = mix_channelsC[CHANNEL1] ^ 0x01;
		 	}
}
/**********************************************************************/
void STORE_MIX_CHANNELS_VALUESD(unsigned char data1)
{
 	 	 if ((data1 & 0x01) != 0){	// ch 8
		 	input = input ^ 0x80;
			mix_channelsD[CHANNEL8] = mix_channelsD[CHANNEL8] ^ 0x01;
		 	}
 		 if ((data1 & 0x04) != 0){ 	// ch 7
 	   	 	input = input ^ 0x20;
			mix_channelsD[CHANNEL7] = mix_channelsD[CHANNEL7] ^ 0x01;
		 	}
		 if ((data1 & 0x10) != 0){ 	// ch 6
 	   	 	input = input ^ 0x08;
			mix_channelsD[CHANNEL6] = mix_channelsD[CHANNEL6] ^ 0x01;
		 	}
		 if ((data1 & 0x80) != 0){ 	// ch 5
 	   	 	input = input ^ 0x01;
			mix_channelsD[CHANNEL5] = mix_channelsD[CHANNEL5] ^ 0x01;
		 	}
		 if ((data1 & 0x02) != 0){ 	// ch 4
 	   	 	input = input ^ 0x40;
			mix_channelsD[CHANNEL4] = mix_channelsD[CHANNEL4] ^ 0x01;
		 	}
 		 if ((data1 & 0x08) != 0){ 	// ch 3
 	   	 	input = input ^ 0x10;
			mix_channelsD[CHANNEL3] = mix_channelsD[CHANNEL3] ^ 0x01;
		 	}
 		 if ((data1 & 0x20) != 0){ 	// ch 2
		 	input = input ^ 0x04;
			mix_channelsD[CHANNEL2] = mix_channelsD[CHANNEL2] ^ 0x01;
		 	}
 		 if ((data1 & 0x40) != 0){ 	// ch 1
		 	input = input ^ 0x02;
			mix_channelsD[CHANNEL1] = mix_channelsA[CHANNEL1] ^ 0x01;
		 	}
} 
/**********************************************************************/
unsigned char OUTPUT_LEDS(unsigned char data, unsigned char mask)
{	 
	 data = data & mask;  //isolate bits for changing

 return data;
}

/**************************************************************/
unsigned char INVERT_DATA(unsigned char data)
{
 unsigned char i;
 
 i = data ^ 0xFF;				   //invert data

 return i;
}  
/**************************************************************/
void REFRESH_MIX_OUTPUT_LEDSA(void)
{
 
 		 if (mix_channelsA[CHANNEL8] != NO)	// ch 8
		 	input |= 0x80;
		 else
		 	input &= ~0x80;
		 	
 		 if (mix_channelsA[CHANNEL7] != NO)	// ch 7
 	   	 	input |= 0x20;
		 else
		 	input &= ~0x20;
		 	
		 if (mix_channelsA[CHANNEL6] != NO)	// ch 6
 	   	 	input |= 0x08;
		 else
		    input &= ~0x08;
			
		 if (mix_channelsA[CHANNEL5] != NO)	// ch 5
 	   	 	input |= 0x01;
		 else
		 	input &= ~0x01;
			
		 if (mix_channelsA[CHANNEL4] != NO)	// ch 4
 	   	 	input |= 0x40;
		 else
		 	input &= ~0x40;
			
 		 if (mix_channelsA[CHANNEL3] != NO)	// ch 3
 	   	 	input |= 0x10;
		 else
		 	input &= ~0x10;
			
 		 if (mix_channelsA[CHANNEL2] != NO)	// ch 2
		 	input |= 0x04;
		 else
		    input &= ~0x04;
			
 		 if (mix_channelsA[CHANNEL1] != NO)	// ch 1
		 	input |= 0x02;
		 else
		 	input &= ~0x02;
			
}
/**************************************************************/
void REFRESH_MIX_OUTPUT_LEDSB(void)
{
 
 		 if (mix_channelsB[CHANNEL8] != NO)	// ch 8
		 	input |= 0x80;
		 else
		 	input &= ~0x80;
		 	
 		 if (mix_channelsB[CHANNEL7] != NO)	// ch 7
 	   	 	input |= 0x20;
		 else
		 	input &= ~0x20;
		 	
		 if (mix_channelsB[CHANNEL6] != NO)	// ch 6
 	   	 	input |= 0x08;
		 else
		    input &= ~0x08;
			
		 if (mix_channelsB[CHANNEL5] != NO)	// ch 5
 	   	 	input |= 0x01;
		 else
		 	input &= ~0x01;
			
		 if (mix_channelsB[CHANNEL4] != NO)	// ch 4
 	   	 	input |= 0x40;
		 else
		 	input &= ~0x40;
			
 		 if (mix_channelsB[CHANNEL3] != NO)	// ch 3
 	   	 	input |= 0x10;
		 else
		 	input &= ~0x10;
			
 		 if (mix_channelsB[CHANNEL2] != NO)	// ch 2
		 	input |= 0x04;
		 else
		    input &= ~0x04;
			
 		 if (mix_channelsB[CHANNEL1] != NO)	// ch 1
		 	input |= 0x02;
		 else
		 	input &= ~0x02;
			
}
/**************************************************************/
void REFRESH_MIX_OUTPUT_LEDSC(void)
{
 
 		 if (mix_channelsC[CHANNEL8] != NO)	// ch 8
		 	input |= 0x80;
		 else
		 	input &= ~0x80;
		 	
 		 if (mix_channelsC[CHANNEL7] != NO)	// ch 7
 	   	 	input |= 0x20;
		 else
		 	input &= ~0x20;
		 	
		 if (mix_channelsC[CHANNEL6] != NO)	// ch 6
 	   	 	input |= 0x08;
		 else
		    input &= ~0x08;
			
		 if (mix_channelsC[CHANNEL5] != NO)	// ch 5
 	   	 	input |= 0x01;
		 else
		 	input &= ~0x01;
			
		 if (mix_channelsC[CHANNEL4] != NO)	// ch 4
 	   	 	input |= 0x40;
		 else
		 	input &= ~0x40;
			
 		 if (mix_channelsC[CHANNEL3] != NO)	// ch 3
 	   	 	input |= 0x10;
		 else
		 	input &= ~0x10;
			
 		 if (mix_channelsC[CHANNEL2] != NO)	// ch 2
		 	input |= 0x04;
		 else
		    input &= ~0x04;
			
 		 if (mix_channelsC[CHANNEL1] != NO)	// ch 1
		 	input |= 0x02;
		 else
		 	input &= ~0x02;
			
}
/**************************************************************/
void REFRESH_MIX_OUTPUT_LEDSD(void)
{
 
 		 if (mix_channelsD[CHANNEL8] != NO)	// ch 8
		 	input |= 0x80;
		 else
		 	input &= ~0x80;
		 	
 		 if (mix_channelsD[CHANNEL7] != NO)	// ch 7
 	   	 	input |= 0x20;
		 else
		 	input &= ~0x20;
		 	
		 if (mix_channelsD[CHANNEL6] != NO)	// ch 6
 	   	 	input |= 0x08;
		 else
		    input &= ~0x08;
			
		 if (mix_channelsD[CHANNEL5] != NO)	// ch 5
 	   	 	input |= 0x01;
		 else
		 	input &= ~0x01;
			
		 if (mix_channelsD[CHANNEL4] != NO)	// ch 4
 	   	 	input |= 0x40;
		 else
		 	input &= ~0x40;
			
 		 if (mix_channelsD[CHANNEL3] != NO)	// ch 3
 	   	 	input |= 0x10;
		 else
		 	input &= ~0x10;
			
 		 if (mix_channelsD[CHANNEL2] != NO)	// ch 2
		 	input |= 0x04;
		 else
		    input &= ~0x04;
			
 		 if (mix_channelsD[CHANNEL1] != NO)	// ch 1
		 	input |= 0x02;
		 else
		 	input &= ~0x02;
			
}
/**************************************************************/
unsigned char SOURCE_CHANGE(unsigned char input_source)
{
 unsigned char data;
 
 	switch(input_source){
		case 1:
			 data = 0x02;
			 break;
		case 2:
			 data = 0x04;
			 break;
		case 3:
			 data = 0x10;
			 break;
		default:
			 data = 0x40;
			 }
 return data;
}
/**************************************************************/
unsigned char SAVE_SOURCE(unsigned char data)
{
 unsigned char input_source;
 
 if ((data & 0x40) != 0)
	input_source = 4;	 // turn on input 4
 else if ((data & 0x10) != 0)
	input_source = 3;	 // turn on input 3
 else if ((data & 0x04) != 0)
	input_source = 2;	 // turn on input 2
 else if ((data & 0x02) != 0)
	input_source = 1;	 // turn on input 1
	
return input_source;
}
/*************************************************************/
void SAVE_INPUT_SOURCE_INFORMATION(void)
{
 switch(source){
 	case ANALOG:
		 analog_input_source = SAVE_SOURCE(input);	//save changes to input in analog mode
		 break;
	case AES75:
		 aes75_input_source = SAVE_SOURCE(input);		//save changes to input in AES75 mode
		 break;
	case AES110:
		 aes110_input_source = SAVE_SOURCE(input);		//save changes to input in AES110 mode
		 break;
	case SDI12:
		 sdi12_input_source = SAVE_SOURCE(input);		//save changes to input in SDI12 mode
		 break;
	default:   // SDI34
		 sdi34_input_source = SAVE_SOURCE(input);		//save changes to input in SDI34 mode
		 }
}
/*************************************************************/
void SAVE_MIX_IN_EEPROM(void)
{
 
 if (preset_index == PRESETA){
  	// Store key information, if startup does not read 0xAA at address 64 do not allow information to be read from EEPROM
   	while (EEPROMwrite(KEY_ADDRESS, KEY))
		WDR();
		
 	SAVE(mix_channelsA, mix_gainA);
	}
 else if (preset_index == PRESETB){
    // Store key information, if startup does not read 0xAA at address 64 do not allow information to be read from EEPROM
  	while (EEPROMwrite(KEY_ADDRESS-1, KEY))
		WDR();
		
	SAVE(mix_channelsB, mix_gainB);
	}
 else if (preset_index == PRESETC){
    // Store key information, if startup does not read 0xAA at address 64 do not allow information to be read from EEPROM
    while (EEPROMwrite(KEY_ADDRESS-2, KEY))
		WDR();
		
 	SAVE(mix_channelsC, mix_gainC);
	}
 else if (preset_index == PRESETD){
    // Store key information, if startup does not read 0xAA at address 64 do not allow information to be read from EEPROM
    while (EEPROMwrite(KEY_ADDRESS-3, KEY))
		WDR();
		 
 	SAVE(mix_channelsD, mix_gainD);
	}
}
/*************************************************************/
void SAVE(unsigned char *data1, unsigned char *data2)
{
 int index = 0;
 
 
 while (index < 8){
 	while (EEPROMwrite((preset_index*16)+index+1, *data1))
		WDR();
		
	// clear watchdog timer, just in case
 	WDR();
 
	index++;
	data1++;
	}
 
 while (index < 16){
 	while (EEPROMwrite((preset_index*16)+index+1, *data2))
		WDR();
	 
	// clear watchdog timer, just in case
	WDR();
	
	index++;
	data2++;
	}
 
 
}
/*************************************************************/
void RECALL_MIX_FROM_EEPROM(void)
{
 unsigned char data, index=1, array_index=0;
 
 data = EEPROMread(KEY_ADDRESS);		// check if valid data has been stored in EEPROM
 
 if (data == KEY){
 	while (array_index < 8){
	  mix_channelsA[array_index] = EEPROMread(index);
	  index++;
	  array_index++;
	  }
 
 	  array_index = 0;
 	  // clear watchdog timer, just in case
 	  WDR();
	
	while (array_index < 8){
	  mix_gainA[array_index] = EEPROMread(index);
	  index++;
	  array_index++;
	  }
 }
 
 data = EEPROMread(KEY_ADDRESS-1);		// check if valid data has been stored in EEPROM
 array_index=0
 // clear watchdog timer, just in case
 WDR();
 if (data == KEY){
	while (array_index < 8){
	  mix_channelsB[array_index] = EEPROMread(index);
	  index++;
	  array_index++;
	  }
 
 	  array_index=0;
 	  // clear watchdog timer, just in case
 	  WDR();
 
    while (array_index < 8){
	  mix_gainB[array_index] = EEPROMread(index);
	  index++;
	  array_index++;
	  }
  }
  
  data = EEPROMread(KEY_ADDRESS-2);		// check if valid data has been stored in EEPROM
  array_index=0;
  // clear watchdog timer, just in case
  WDR();
  if (data == KEY){
	while (array_index < 8){
	  mix_channelsC[array_index] = EEPROMread(index);
	  index++;
	  array_index++;
	  }
	
	  array_index=0;
	  // clear watchdog timer, just in case
	  WDR();
	
	while (array_index < 8){
	  mix_gainC[array_index] = EEPROMread(index);
	  index++;
	  array_index++;
	  }
   }
   
   data = EEPROMread(KEY_ADDRESS-3);		// check if valid data has been stored in EEPROM
   array_index=0;
   // clear watchdog timer, just in case
   WDR();
   if (data == KEY){
   	 while (array_index < 8){
	  mix_channelsD[array_index] = EEPROMread(index);
	  index++;
	  array_index++;
	  }
	
	  array_index=0;
	  // clear watchdog timer, just in case
	  WDR();
	  
	while (array_index < 8){
	  mix_gainD[array_index] = EEPROMread(index);
	  index++;
	  array_index++;
	  }
	}
}
/*************************************************************/
unsigned char RECALL(unsigned char offset)
{
 unsigned char index = offset, array_index = 0;
 unsigned char data1[CHANNELS];
 
 while (index < (offset + 8)){
 	data1[array_index] = EEPROMread(offset+index);
	index++;
	array_index++;
	
	// clear watchdog timer, just in case
	WDR();
	}

 return data1[CHANNELS];
}
/*************************************************************/
/* 			This section is for the UART					 */
/*************************************************************/
void UART0_setup(void)
{
 if (information_refresh == YES){
 	information_refresh = NO;
	data_available0 = YES; 	 	 	// transmit data with UART when buffer is empty
	if (screen_display == VOLUME_SCREEN){
	   command1 = chF;			   // poll for lock or format status
	   command2 = volume;	       // poll for configuration
	   uart_byte0_next = 1;		   // volume will eventually be 1
	   }	   
	else if (screen == INFORMATION_SCREEN){
	   switch (display){
 		 case CONFIGURATION:
 		   command1 = chA;			// poll for lock or format status
		   command2 = chB;			// poll for configuration
		   uart_byte0_next = 4;			// only sending and recieving 2 commands (4 bytes)
		   break;
 		 case PROGRAM1:
 		   command1 = chA;			// poll for lock or format status
		   command2 = chC;			// poll for dialnorm
		   command3 = NO1;			// poll for program 1
		   uart_byte0_next = 5;			// only sending and receiving 3 commands (5 bytes)
		   break; 		
 		 case PROGRAM2:
 		   command1 = chA;			// poll for lock or format status
		   command2 = chC;			// poll for dialnorm
		   command3 = NO2;			// poll for program 2
		   uart_byte0_next = 5;			// only sending and receiving 3 commands (5 bytes)
		   break; 
 		 case PROGRAM3:
 		   command1 = chA;			// poll for lock or format status
		   command2 = chC;			// poll for dialnorm
		   command3 = NO3;			// poll for program 3
		   uart_byte0_next = 5;			// only sending and receiving 3 commands (5 bytes)
		   break; 		
 		 case PROGRAM4:
 		   command1 = chA;			// poll for lock or format status
		   command2 = chC;			// poll for dialnorm
		   command3 = NO4;			// poll for program 4
		   uart_byte0_next = 5;			// only sending and receiving 3 commands (5 bytes)
		   break;
 		 case PROGRAM5:
 		   command1 = chA;			// poll for lock or format status
		   command2 = chC;			// poll for dialnorm
		   command3 = NO5;			// poll for program 5
		   uart_byte0_next = 5;			// only sending and receiving 3 commands (5 bytes)
		   break; 		
 		 case PROGRAM6:
 		   command1 = chA;			// poll for lock or format status
		   command2 = chC;			// poll for dialnorm
		   command3 = NO6;			// poll for program 6
		   uart_byte0_next = 5;			// only sending and receiving 3 commands (5 bytes)
		   break; 
 		 case PROGRAM7:
 		   command1 = chA;			// poll for lock or format status
		   command2 = chC;			// poll for dialnorm
		   command3 = NO7;			// poll for program 7
		   uart_byte0_next = 5;			// only sending and receiving 3 commands (5 bytes)
		   break; 		
 		 case PROGRAM8:
 		   command1 = chA;			// poll for lock or format status
		   command2 = chC;			// poll for dialnorm
		   command3 = NO8;			// poll for program 8
		   uart_byte0_next = 5;			// only sending and receiving 3 commands (5 bytes)
		   break;
 		 default: 	   // should never get here
 		   command1 = chA;			// poll for lock or format status
		   command2 = chB;			// poll for configuration
		   uart_byte0_next = 4;			// only sending and receiving 2 commands (4 bytes)
		   }
		 }
	else if (screen == SOURCE_SCREEN){
		 command1 = chA;			// poll for lock or format status
		 command2 = chB;			// poll for configuration
		 //command1 = chE;			// send change source information
		 //command2 = source;			// send source type information
		 //command3 = input_number;	// send input number information
		 uart_byte0_next = 4;			// only sending and recieving 2 commands (4 bytes)
		 }
	else if (screen == REFERENCE_SCREEN){
		 command1 = chA;			// poll for lock or format status
		 command2 = chB;			// poll for configuration
		 //command3 = chI;			// send reference information
		 //command4 = 0x30 + reference;
		 //uart_byte0 = 3;			// only sending and recieving 2 commands (4 bytes)
		 uart_byte0_next = 4;		// will eventually be 3
		 }
	}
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
	   switch(uart_byte0){
	   	  case 1:		  	// F command transmission
		  	   if (uart_tx_data0 == 0){
			   	  UART0_transmit(POUND);
				  //com_counter0 = 0;
				  }
			   else if (uart_tx_data0 == 1){
			   	  UART0_transmit(chF);
				  //com_counter0 = 0;
				  }
			   else if (uart_tx_data0 == 2){
			   	  UART0_transmit(volume);
				  //com_counter0 = 0;
				  }
			   else if (uart_tx_data0 == 3){
			   	  UART0_transmit(DOLLAR);
				  //com_counter0 = 0;
				  }
			   else if (uart_tx_data0 == 4){
			   	  uart_tx_data0 = 0;
				  //com_counter0 = 0;
				  uart_byte0 = uart_byte0_next;
				  }
			   break;
		   case 2:	 		   // A, B and then I command transmission
		  	   if (uart_tx_data0 == 0){
			   	  UART0_transmit(POUND);
				  //com_counter0 = 0;
				  }
			   else if (uart_tx_data0 == 1){
			   	  UART0_transmit(chG);
				  //com_counter0 = 0;
				  }
			   else if (uart_tx_data0 == 2){
			   	  UART0_transmit(preset);
				  //com_counter0 = 0;
				  }
			   else if (uart_tx_data0 == 3){
			   	  UART0_transmit(DOLLAR);
				  //com_counter0 = 0;
				  }
			   else if (uart_tx_data0 == 4){
			   	  uart_tx_data0 = 0;
				  //com_counter0 = 0;
				  uart_byte0 = uart_byte0_next;
				  }
			   break;
		   default:			// should never get here
		   	   // A, B, E and then F command transmissions
		  	   if (uart_tx_data0 == 0){
			   	  UART0_transmit(POUND);
				  //com_counter0 = 0;
				  }
			   else if (uart_tx_data0 == 1){
			   	  UART0_transmit(chA);
				  //com_counter0 = 0;
				  }
			   else if (uart_tx_data0 == 2){
			   	  UART0_transmit(chB);
				  //com_counter0 = 0;
				  }
			   else if (uart_tx_data0 == 3){
			   	  UART0_transmit(chC);
				  //com_counter0 = 0;
				  }
			   else if (uart_tx_data0 == 4){
			   	  UART0_transmit(command3);	  // program number
				  //com_counter0 = 0;
				  }
			   else if (uart_tx_data0 == 5){
			   	  UART0_transmit(chE);
				  //com_counter0 = 0;
				  }
			   else if (uart_tx_data0 == 6){
			   	  UART0_transmit(source);
				  //com_counter0 = 0;
				  }
			   else if (uart_tx_data0 == 7){
			   	  UART0_transmit(input_number);
				  //com_counter0 = 0;
				  }
			   else if (uart_tx_data0 == 8){
			   	  UART0_transmit(chF);
				  //com_counter0 = 0;
				  }
			   else if (uart_tx_data0 == 9){
			   	  UART0_transmit(volume);
				  //com_counter0 = 0;
				  }
			   else if (uart_tx_data0 == 10){
			   	  UART0_transmit(chG);
				  //com_counter0 = 0;
				  }
			   else if (uart_tx_data0 == 11){
			   	  UART0_transmit(preset);
				  //com_counter0 = 0;
				  }
			   else if (uart_tx_data0 == 12){
			   	  UART0_transmit(DOLLAR);
				  //com_counter0 = 0;
				  }
			   else if (uart_tx_data0 == 13){
			   	  uart_tx_data0 = 0;
				  //com_counter0 = 0;
				  uart_byte0 = uart_byte0_next;
				  }
			}
	   }
	}
} /****************************************************************/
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
		else{
			dummy = UDR0;
			SIEMENS8_lcd_display(error);
			}
	}
 return i;
}
/****************************************************************/
void UART0_transmit(unsigned char data)
{
 if ((UCSR0A & 0x20) != 0){	  // UDRE0 is bit 5, buffer is empty?
	UDR0 = data;
	uart_tx_data0++;
	//com_counter0 = 0;
	}
}
/*************************************************************/
void UART0_receive_buffer(unsigned char data)
{
 if (uart_received0 != 0){
 	uart_received0--;
	uart_new_data_sorted0++;
 	if (uart_rx_index0 == UART_RECEIVE_BUFFER){
 	   uart_rx_index0 = 0;
	   uart_rx_buffer0[uart_rx_index0] = data;
	   }
 	else{
 	   uart_rx_index0++;
	   uart_rx_buffer0[uart_rx_index0] = data;
	   }
	}
}

/*************************************************************/
void UART0_translate(unsigned char *data_buffer)
{
 unsigned char index2=0;
  
 
  if ((uart_new_data_sorted0 != 0) && (uart_sort_data0 == NO)){
 	com_counter0 = 0;
	uart_new_data_sorted0--;
	if ((uart_received_POUND0 == NO) && (*(data_buffer + translate_index0) == POUND)){
		 	//POUND_index = data_buffer + translate_index0;	   // hold index for sorting purposes
			uart_received_POUND0 = YES;
			rx_index_temp0 = 0;
			if (translate_index0 == UART_RECEIVE_BUFFER)
			   translate_index0 = 0;
			else
			   translate_index0++;
			}
	else if ((uart_received_DOLLAR0 == NO) && (uart_received_POUND0 == YES)){
	   if (*(data_buffer + translate_index0) == DOLLAR){
		 	//DOLLAR_index = data_buffer + translate_index0;	   // hold index for sorting purposes
			uart_received_DOLLAR0 = YES;
			uart_sort_data0 = YES;		 					   // dollar has been received sort data
			if (translate_index0 == UART_RECEIVE_BUFFER)
			   translate_index0 = 0;
			else
			   translate_index0++;
			}
		else{
			rx_buffer[rx_index_temp0] = *(data_buffer + translate_index0);
			rx_index_temp0++;
			if (translate_index0 == UART_RECEIVE_BUFFER)
			   translate_index0 = 0;
			else
			   translate_index0++;
			}
    	}
	
	else{
		 if (translate_index0 == UART_RECEIVE_BUFFER)
	   	 	translate_index0 = 0;
		else
	   		translate_index0++;
		}
	}
	
	else{
	  if ((uart_received_POUND0 == YES) && (uart_received_DOLLAR0 == YES)){
	   uart_received_POUND0 = NO;
	   uart_received_DOLLAR0 = NO;
	   uart_sort_data0 = NO;
	   if ((rx_buffer[0] == chA) && (rx_buffer[2] == chB) && (rx_buffer[4] == chC)){  
		   	  format1 = rx_buffer[1];
			  configuration1 = rx_buffer[3];
			  dialnorm1 = rx_buffer[6];
			  if (format1 != format){
			  	 format = format1;
				 refresh = YES;
				 }
			  if ((command3 == rx_buffer[5]) && (dialnorm1 != dialnorm)){ // command3 is the program number
			  	 dialnorm = dialnorm1;
				 refresh = YES;
			  	 }
			  if (configuration1 != configuration){
			  	 configuration = configuration1;
				 refresh = YES;
			  	 }
			  }
	   
	   else if ((rx_buffer[0] == chA) && (rx_buffer[2] == chB) && (rx_buffer[4] == chI)){  
		   	  format1 = rx_buffer[1];
			  configuration1 = rx_buffer[3];
			  reference_lock = rx_buffer[5] - 0x30;
			  if (format1 != format){
			  	 format = format1;
				 refresh = YES;
				 }
			  if (configuration1 != configuration){
			  	 configuration = configuration1;
				 refresh = YES;
			  	 }
			  }
			  
	   /*else if ((rx_buffer[0] == chA) && (rx_buffer[2] == chB) && (rx_buffer[4] == chC)){  
		   	  format1 = rx_buffer[1];
			  configuration1 = rx_buffer[3];
			  dialnorm1 = rx_buffer[6];
			  if (format1 != format){
			  	 format = format1;
				 refresh = YES;
				 }
			  if ((command3 == rx_buffer[5]) && (dialnorm1 != dialnorm)){ // command3 is the program number
			  	 dialnorm = dialnorm1;
				 refresh = YES;
			  	 }
			  if (configuration1 != configuration){
			  	 configuration = configuration1;
				 refresh = YES;
			  	 }
			  }*/
	    
		else{
			 uart_received_POUND0 = NO;
	   		 uart_received_DOLLAR0 = NO;
	   		 uart_sort_data0 = NO;
			 rx_index_temp0 = 0;
	    	 }
		}
		
	  else if (uart_received_POUND0 != YES){
	   uart_received_POUND0 = NO;
	   uart_received_DOLLAR0 = NO;
	   uart_sort_data0 = NO;
	   rx_index_temp0 = 0;
	   }
	}
}
/***************************************************************/
void UART0_com_check(void)
{
 	if (com_counter0 != Communication_Counter)
	   com_counter0++;
	else{
	   com_counter0 = 0;	   //start the com counter
	   information_refresh = YES;
	   //uart_tx_data0 = 0;
	   //uart_received_DOLLAR0 = YES;
	   SIEMENS8_lcd_display(no_com0);
	   }
} 
/****************** THE END OF THE SUBROUTINES ***************/

/*************************************************************/
/********************* THE MAIN PROGRAM **********************/
/*************************************************************/
void main()
{
	 initialization();
	 
	 //SIEMENS8_lcd_display(loading);
	 
	 //wait_ms(500);					 // opening window delay
	 //wait_ms(500);
	 
	 
	 SIEMENS8_lcd_display(op_line2);
	 
	 wait_ms(500);					 // opening window delay
	 wait_ms(500);
	 		
	 SIEMENS8_lcd_display(op_line3);
	 
	 wait_ms(500);					 // opening window delay
	 wait_ms(500);
	 
	 RECALL_MIX_FROM_EEPROM();
	 
	 SIEMENS8_lcd_display(information);
	  
	 while(1)
	 		{		  //this is the program

		  	WDR();				   			 		//this prevents a timeout
			
			// FRONT PANEL SHAFT ENCODERS
				
			SWITCH_ENCODER1();	  			 		// translates the shaft encoder switch #1
			SWITCH_ENCODER2();				 		// translates the shaft encoder switch #2
			SHAFT_ENCODER1();				 		// translates the shaft encoder #1
			SHAFT_ENCODER2();				 		// translates the shaft encoder #2
			
			WDR();				   			 		//this prevents a timeout
			
			uart_rx_data0 = UART0_receive();		//this routine recieves data from the UART
			UART0_receive_buffer(uart_rx_data0);				   // place data in a receiver buffer
			
			WDR();
			
			// FRONT PANEL PUSH BUTTONS
			
			PROCESS_PUSHBUTTONS();			 		// translates the front panel pushbuttons
			TRANSLATE_PUSHBUTTONS(pushbuttons);		//this routine translates the pushbutton information
			
			WDR();
			
			uart_rx_data0 = UART0_receive();		//this routine recieves data from the UART
			UART0_receive_buffer(uart_rx_data0);				   // place data in a receiver buffer
			
			WDR();
			
		 	// SIEMENS 8 CHARACTER DISPLAY
			
			LEFT_ENCODER_UPDATE();					//this routine updates the audio input data
			RIGHT_ENCODER_UPDATE();					//this routine updates the volume data
			ACTIVITY_MONITOR();
			UPDATE_DISPLAY();						//this routine updates the display with the current input and volume data
			
			WDR();
			
			// UART0 COMMUNICATIONS
			
			UART0_setup();		   					//this routine updates what is to be transmitted to MOTHERBOARD
			UART0_transmit_counter();				//this routine co-ordinates transmitting data
			uart_rx_data0 = UART0_receive();		//this routine recieves data from the UART
			UART0_receive_buffer(uart_rx_data0);				   // place data in a receiver buffer
			UART0_translate(uart_rx_buffer0);			 			   // translate data from main board and return that data is valid and allow for tranmission to occur
			//UART0_com_check();
			}
}	