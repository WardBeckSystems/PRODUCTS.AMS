//ICC-AVR application builder : 03/08/2004 10:41:39 AM
// Target : M128
// Crystal: 4.9152Mhz

// August 16, 2004 - implement turning the encoder to change the windows
// 		  	  - look at subroutine Display_Mode_Change();
//			  - a possibility to get into Parameter mode, push Encoder 1 while turning Encoder 2
//			  - or add an extra switch to change from Monitor Mode to Parameter Mode and vice versa
// Things to be completed - 1) this software only decodes metadata for prog #1 need to be able to read all programs
// 		  	 			  - 2) read the adprodieN bit in 28 and every 2nd byte, has info. pertaining to mix level and room type
//						  - 3) incorporate quick settings for changing parameters, i.e. Sports, Music etc.
//						  - 4) an activity monitor for transitions of audio sources to reducing pops
//						  - 5) also could fade out and fade in to audio transitions after audio transitions


#include <iom128v.h>
#include <macros.h>

/*******************************************************************/
/*	These are declarations of Constants 			   			   */
/*******************************************************************/
/* number of characters per line in display 16 CHARACTERS PLUS NULL*/

#define N 	 				 17	   
#define RECEIVE_BUFFER		 136
/* How many different windows minus 1*/
#define NO_OF_WINDOWS		 11

/* offsets used for displays */

#define Volume_Offset 		 0
#define Audio_Offset 		 1
#define Com_Offset			 7
#define Type_Offset		 	 8
#define Video_Offset	 	 10
#define Error_Offset	 	 12
#define NoLock_Offset	 	 14
#define Frame_Offset		 9
#define Bitstream_Offset	 4
#define Program_Offset		 1
#define DataRate_Offset		 8
#define DD_Program_Offset	 0
#define Dialogue_Offset		 0
#define BitstreamMode_Offset 0
#define RoomType_Offset		 2
#define Enabled_Offset		 4
#define YES_OR_NO_Offset	 6

/* parameters for encoders and backlight and uart */

#define Volume_Max		   255
#define Volume_Min 		   0
#define Audio_Status_Max   3
#define Audio_Status_Min   0
#define Subgroup_Audio_Status_Max 7
#define Subgroup_Audio_Status_Min 0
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
#define NO_ACTIVITY_THRESHOLD   16000
#define FINE_THRESHOLD	   10
#define Communication_Counter 3000
#define Transmit_Counter	  500
#define Transmit_Counter1	  250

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

#define VOLUME_BAR					0xFF

/*******************************************************************/
/*	These are declarations of Variables		   	   				   */
/*******************************************************************/
// Shaft Encoder1 and 2 Declarations

unsigned int switch1, switch2;	  	  		// these hold the status of the encoder switches
unsigned char encoder1_data, encoder2_data;	// these hold the status of all encoder I/O
unsigned char shaft_encoder1, shaft_encoder2;  // these hold the status of the encoder shaft
unsigned char encoder_state2, encoder_state1 = 0, encoder_state2_large = 0, encoder_state2_fine = 0; // these hold the state machine status of the shaft encoder
signed char encoder_action1=0, encoder_action2=0; // these hold the appropriate action as a result of the shaft encoder
unsigned char backlight=0, backlight_counter;
unsigned char counter = ENCODER_MAX, LARGE_change = 0, FINE_change = UP;	   	  // holds the data pertaining to the encoder counter which allows variance volume changing
unsigned char FINE_counter = 0;		 //holds the data pertaining to how many volumes made in a time frame
unsigned char BusyFlag;		   	  // holds the data pertaining to the LCD busy flag

unsigned char release1, switch1_counter;
unsigned char release2, switch2_counter;

// Uart1 and 2 Declarations

unsigned int com_counter0, transmit_counter0;
unsigned char uart_data0, uart_tx_data0, uart_received0 = 1, no_com, uart_valid0;
unsigned char buffer_free0 = 1, uart_byte1 = 0;
unsigned char uart_data1, buffer_free1 = 0, uart_received1 = 1, uart_valid1; //buffer_free1=0 for test only
unsigned char uart_tx_data1, uart_byte2 = 0;
unsigned int com_counter1, transmit_counter1;

// SPI and Metadat Declarations

unsigned char SPI_data_buffer[RECEIVE_BUFFER];

unsigned char RAW_bitstream_format1, RAW_bitstream_format;
unsigned char RAW_dolby_frame_rate1, RAW_dolby_frame_rate;
unsigned char RAW_dolby_digital_data_rate1, RAW_dolby_digital_data_rate;
unsigned char RAW_program_configuration1, RAW_program_configuration;
unsigned char RAW_DD_program_configuration, RAW_DD_program_configuration1;
unsigned char RAW_LFE_configuration, RAW_LFE_configuration1;
unsigned char RAW_DD_dialogue_normalization, RAW_DD_dialogue_normalization1;
unsigned char RAW_DD_mix_level, RAW_DD_mix_level1;
unsigned char RAW_dolby_bitstream_mode, RAW_dolby_bitstream_mode1;
unsigned char RAW_room_type, RAW_room_type1;
unsigned char RAW_DC_filter, RAW_DC_filter1;
unsigned char RAW_lowpass_filter, RAW_lowpass_filter1;
unsigned char RAW_LFE_lowpass_filter, RAW_LFE_lowpass_filter1;
unsigned char RAW_surround_3db_attenuation, RAW_surround_3db_attenuation1;
unsigned char RAW_surround_90_phase, RAW_surround_90_phase1;
unsigned char RAW_Dolby_original_bitstream, RAW_Dolby_original_bitstream1;
unsigned char RAW_Dolby_copyright, RAW_Dolby_copyright1;

unsigned char update_bitstream_format = YES;
unsigned char update_dolby_frame_rate = YES;
unsigned char update_program_configuration = YES;
unsigned char update_dolby_digital_data_rate = YES;   
unsigned char update_DD_program_configuration = YES;
unsigned char update_LFE_configuration = YES;
unsigned char update_dialogue_normalization = YES;
unsigned char update_mix_level = YES;
unsigned char update_bitstream_mode = YES;
unsigned char update_room_type = YES;
unsigned char update_DC_filter = YES;
unsigned char update_lowpass_filter = YES;
unsigned char update_LFE_lowpass_filter = YES;
unsigned char update_surround_3db_attenuation = YES;
unsigned char update_surround_90_phase = YES;
unsigned char update_original_bitstream = YES;
unsigned char update_copyright = YES;

unsigned char frame_sync, frame_sync1, frame_sync2, buffer_full, receive_in;
unsigned char update_lcd, update_lcd2, update_lcd3, update_lcd4, update_lcd5;
unsigned char update_lcd6, update_lcd7, update_lcd8, update_lcd9, update_lcd10;
unsigned char update_lcd11, update_lcd12;

// Application Specific Declarations

unsigned char audio_mode = 0;		   //0 = PCM, 1 = Dolby Digital, 2 = Dolby E
unsigned char display_mode = 0;		   //0 = line1, line2 1 = line3, line4
unsigned char MONO = 0;

unsigned char level=30, audio=0, volume=30, display, mute_level;

unsigned char analog=0, digital=1, s_embedded=0, h_embedded=0;
unsigned char s_embedded_subgroup=0, h_embedded_subgroup=0;
unsigned char analog_source = 0, digital_source = 0;
unsigned char s_embedded_source = 0, h_embedded_source = 0;
unsigned char mute=0, screen=0;

unsigned char dolbydigital, dolbye, dolbydigital_display, dolbye_display, PCM=1, NO_LOCK=1;
unsigned char volume_check;
unsigned int activity_counter;

// Display Arrays

char line3[] = {chD, chi, cha, chl, cho, chg, chu, che, SPACE , chN, cho, chr, chm, chl, chz, che, NULL};
char line4[] = {SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE , SPACE, SPACE, SPACE, SPACE, SPACE, NULL};

char line5[] = {chM, chi, chx, SPACE, chL, che, chv, che, chl , SPACE, OPEN_BRACKET, chS, chP, chL, CLOSED_BRACKET, SPACE, NULL};
char line6[] = {SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE , SPACE, SPACE, SPACE, SPACE, SPACE, NULL};

char line7[] = {SPACE, chB, chi, cht, chs, cht, chr, che, cha, chm , SPACE, chM, cho, chd, che, SPACE, NULL};
char line8[] = {SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE , SPACE, SPACE, SPACE, SPACE, SPACE, NULL};

char line9[] = {SPACE, SPACE, SPACE, SPACE, chR, cho, cho, chm, SPACE, chT , chy, chp, che, SPACE, SPACE, SPACE, NULL};
char line10[] = {SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE , SPACE, SPACE, SPACE, SPACE, SPACE, NULL};

char line11[] = {SPACE, SPACE, SPACE, SPACE, chD, chC, SPACE, chF, chi , chl, cht, che, chr, SPACE, SPACE, SPACE, NULL};
char line12[] = {SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE , SPACE, SPACE, SPACE, SPACE, SPACE, NULL};

char line13[] = {SPACE, chL, cho, chw, chp, cha, chs, chs, SPACE, chF, chi, chl, cht, che, chr, SPACE, NULL};
char line14[] = {SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE , SPACE, SPACE, SPACE, SPACE, SPACE, NULL};

char line15[] = {SPACE, chL, chF, chE, SPACE, chL, chP, SPACE, chF, chi, chl, cht, che, chr, SPACE, SPACE, NULL};
char line16[] = {SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE , SPACE, SPACE, SPACE, SPACE, SPACE, NULL};

char line17[] = {chS, chr, chr, chu, chn, chd, SPACE, NO3, chd, chB, SPACE, chA, cht, cht, chn, SPACE, NULL};
char line18[] = {SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE , SPACE, SPACE, SPACE, SPACE, SPACE, NULL};

char line19[] = {chS, chr, chr, chu, chn, chd, SPACE, NO9, NO0, SPACE, chP, chh, cha, chs, che, SPACE, NULL};
char line20[] = {SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE , SPACE, SPACE, SPACE, SPACE, SPACE, NULL};

char line21[] = {chO, chr, chi, chg, chi, chn, cha, chl, SPACE, chB, chi, cht, chs, cht, chr, chm, NULL};
char line22[] = {SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE , SPACE, SPACE, SPACE, SPACE, SPACE, NULL};

char line23[] = {SPACE, SPACE, SPACE, SPACE, chC, cho, chp, chy, chr, chi, chg, chh, cht, SPACE, SPACE, SPACE, NULL};
char line24[] = {SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE , SPACE, SPACE, SPACE, SPACE, SPACE, NULL};

char op_line1[] = {chW, chA, chR, chD, chB, chE, chC, chK, SPACE , chS, chY, chS, chT, chE, chM, chS, NULL};
char op_line2[] = {SPACE, SPACE, SPACE, chA, chM, chS, NO8, SPACE, chV,  NO1, DOT, NO0, NO0, SPACE, SPACE, SPACE, NULL};
char line1[] =    {SPACE, chD, NO1, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, NULL};
char line2[] =    {SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, NULL};
char mute_temp[] ={SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, chM, chu, cht, che, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, NULL};
//char line3[] =    {SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, chP, chC, chM, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, NULL};
char vol_line1[] =    {SPACE, SPACE, SPACE, SPACE, SPACE, chV, cho, chl, chu, chm, che, SPACE, SPACE, SPACE, SPACE, SPACE, NULL};
char vol_line2[] =    {VOLUME_BAR, VOLUME_BAR, VOLUME_BAR, VOLUME_BAR, VOLUME_BAR, VOLUME_BAR, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, NULL};
    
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
void UART0_transmit_counter(void);
void UART1_com_check(void);
void UART1_setup(unsigned char volume_level);
void UART1_transmit_counter(void);

// these are the subroutines pertaining to the ENCODERS

unsigned char READ_ENCODER1(void);
unsigned char READ_ENCODER2(void);
void PROCESS_SHAFT_ENCODER1(unsigned char shaft);
void PROCESS_SHAFT_ENCODER2(unsigned char shaft);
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

// these are the subroutines pertaining to Metadata translation

void SPI_translation(void);
void Metadata_translation(void);
void Dolby_Frame_Rate_Conversion(void);
void Dolby_Bitstream_Format_Conversion(void);
void BLANK_DISPLAY(void);
void Dolby_Program_Configuration_Conversion(void);
void Dolby_Digital_Data_Rate_Conversion(void);
void Dolby_Digital_Program_Configuration_Conversion(void);
void Dolby_Dialogue_Normalization_Conversion(void);
void Dolby_MixLevel_Conversion(void);
void Dolby_Bitstream_Mode_Conversion(void);
void Dolby_Room_Type_Conversion(void);
void Dolby_DC_Filter_Conversion(void);
void Dolby_Lowpass_Filter_Conversion(void);
void Dolby_LFE_Lowpass_Filter_Conversion(void);
void Dolby_Surround_3db_Attenuation_Conversion(void);
void Dolby_Surround_90_Phase_Conversion(void);
void Dolby_Original_Bitstream_Conversion(void);
void Dolby_Copyright_Conversion(void);

void Display_Mode_Change(void);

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
 unsigned char uartvalid=0;
 
 if (uart_received0 == 1){
 	uartvalid = 1;					// data received is valid
	uart_received0 = 0;				// reset uart received flag
    com_counter0 = 0;				// reset the no com counter
 	}
		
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
	if (s_embedded == 1)
	   uart_tx_data0 |= 0x30;	//set bit 4 and 5
	if (h_embedded == 1)
	   uart_tx_data0 |= 0x20;	//set bit 5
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
	   }
	}
}
/******** THIS IS THE END OF THE UART1 SUBROUTINES **************/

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
	RAW_DD_program_configuration1 = RAW_DD_program_configuration;
	RAW_LFE_configuration1 = RAW_LFE_configuration;
	RAW_DD_dialogue_normalization1 = RAW_DD_dialogue_normalization;
	RAW_DD_mix_level1 = RAW_DD_mix_level;
		
	RAW_bitstream_format = BITSTREAM_FORMAT_MASK & SPI_data_buffer[0];
	RAW_dolby_frame_rate = DOLBY_FRAME_RATE_MASK & SPI_data_buffer[0];
	RAW_program_configuration = PROGRAM_CONFIGURATION_MASK & SPI_data_buffer[3];
	RAW_dolby_digital_data_rate = DOLBY_DATA_RATE_MASK & SPI_data_buffer[29];
	RAW_DD_program_configuration = PROGRAM_DD_CONFIGURATION_MASK & SPI_data_buffer[13];
	RAW_LFE_configuration = PROGRAM_LFE_MASK & SPI_data_buffer[12];
	RAW_DD_dialogue_normalization = DIALOGUE_NORMALIZATION_MASK & SPI_data_buffer[13];
	RAW_DD_mix_level = MIX_LEVEL_MASK & SPI_data_buffer[28];
	 	
	if (RAW_bitstream_format != RAW_bitstream_format1)
	   update_bitstream_format = YES;
	
	if (RAW_dolby_frame_rate != RAW_dolby_frame_rate1)
	   update_dolby_frame_rate = YES;
	
	if (RAW_program_configuration != RAW_program_configuration1)
	   update_program_configuration = YES;
	
	if (RAW_dolby_digital_data_rate != RAW_dolby_digital_data_rate1)
	   update_dolby_digital_data_rate = YES;
	
	if (RAW_DD_program_configuration != RAW_DD_program_configuration1)
	   update_DD_program_configuration = YES;
	
	if (RAW_LFE_configuration != RAW_LFE_configuration1)
	   update_LFE_configuration = YES;
	
	if (RAW_DD_dialogue_normalization != RAW_DD_dialogue_normalization1)
	   update_dialogue_normalization = YES;
	
	if (RAW_DD_mix_level != RAW_DD_mix_level1)
	   update_mix_level = YES;
	}
}
/****************************************************************/
void Metadata_translation(void)
{
 Dolby_Bitstream_Format_Conversion();
 Dolby_Program_Configuration_Conversion();
 Dolby_Digital_Program_Configuration_Conversion();
 Dolby_Digital_Data_Rate_Conversion();
 Dolby_Frame_Rate_Conversion();
 
 Dolby_Dialogue_Normalization_Conversion();
 Dolby_MixLevel_Conversion();
 
 if (update_lcd == YES){
 	OPTREX_lcd_display(line1, line2);
 	update_lcd = NO;
	}
	
}
/****************************************************************/
// audio_mode =  0 (PCM), 1 (Dolby Digital), 2 (Dolby E)
/****************************************************************/
void Dolby_Bitstream_Format_Conversion(void)
{
 	switch(RAW_bitstream_format){
 	  case 0:					  //Dolby Digital
	  	   *(line1 + Bitstream_Offset + 1) = SPACE;
	 	   *(line1 + Bitstream_Offset + 2) = SPACE;
	 	   *(line1 + Bitstream_Offset + 3) = chD;
	  	   *(line1 + Bitstream_Offset + 4) = cho;
		   *(line1 + Bitstream_Offset + 5) = chl;
	 	   *(line1 + Bitstream_Offset + 6) = chb;
	  	   *(line1 + Bitstream_Offset + 7) = chy;
	  	   *(line1 + Bitstream_Offset + 8) = SPACE;
	  	   *(line1 + Bitstream_Offset + 9) = chD;
		   *(line1 + Bitstream_Offset + 10) = SPACE;
	 	   *(line1 + Bitstream_Offset + 11) = SPACE;
	 	   audio_mode = 1;			  
		   break;
	  case 0x10:					  //Dolby D 16-bit ch 1
	   	   *(line1 + Bitstream_Offset + 1) = SPACE;
	 	   *(line1 + Bitstream_Offset + 2) = SPACE;
	 	   *(line1 + Bitstream_Offset + 3) = chD;
	  	   *(line1 + Bitstream_Offset + 4) = cho;
		   *(line1 + Bitstream_Offset + 5) = chl;
	 	   *(line1 + Bitstream_Offset + 6) = chb;
	  	   *(line1 + Bitstream_Offset + 7) = chy;
	  	   *(line1 + Bitstream_Offset + 8) = SPACE;
	  	   *(line1 + Bitstream_Offset + 9) = chD;
		   *(line1 + Bitstream_Offset + 10) = SPACE;
	 	   *(line1 + Bitstream_Offset + 11) = SPACE;
	 	   audio_mode = 1;			  
		   break;
	  case 0x20:					  //Dolby D 16-bit ch 2
	  	   *(line1 + Bitstream_Offset + 1) = SPACE;
	 	   *(line1 + Bitstream_Offset + 2) = SPACE;
	 	   *(line1 + Bitstream_Offset + 3) = chD;
	  	   *(line1 + Bitstream_Offset + 4) = cho;
		   *(line1 + Bitstream_Offset + 5) = chl;
	 	   *(line1 + Bitstream_Offset + 6) = chb;
	  	   *(line1 + Bitstream_Offset + 7) = chy;
	  	   *(line1 + Bitstream_Offset + 8) = SPACE;
	  	   *(line1 + Bitstream_Offset + 9) = chD;
		   *(line1 + Bitstream_Offset + 10) = SPACE;
	 	   *(line1 + Bitstream_Offset + 11) = SPACE;
	 	   audio_mode = 1;			  
		   break;
	  case 0x30:					  //Dolby D 16-bit ch 1 & 2
	  	   *(line1 + Bitstream_Offset + 1) = SPACE;
	 	   *(line1 + Bitstream_Offset + 2) = SPACE;
	 	   *(line1 + Bitstream_Offset + 3) = chD;
	  	   *(line1 + Bitstream_Offset + 4) = cho;
		   *(line1 + Bitstream_Offset + 5) = chl;
	 	   *(line1 + Bitstream_Offset + 6) = chb;
	  	   *(line1 + Bitstream_Offset + 7) = chy;
	  	   *(line1 + Bitstream_Offset + 8) = SPACE;
	  	   *(line1 + Bitstream_Offset + 9) = chD;
		   *(line1 + Bitstream_Offset + 10) = SPACE;
	 	   *(line1 + Bitstream_Offset + 11) = SPACE;
	 	   audio_mode = 1;			  
		   break;
	  case 0x40:					  //Dolby E 24-bit 
	  	   *(line1 + Bitstream_Offset + 1) = SPACE;
	 	   *(line1 + Bitstream_Offset + 2) = SPACE;
	 	   *(line1 + Bitstream_Offset + 3) = chD;
	  	   *(line1 + Bitstream_Offset + 4) = cho;
		   *(line1 + Bitstream_Offset + 5) = chl;
	 	   *(line1 + Bitstream_Offset + 6) = chb;
	  	   *(line1 + Bitstream_Offset + 7) = chy;
	  	   *(line1 + Bitstream_Offset + 8) = SPACE;
	  	   *(line1 + Bitstream_Offset + 9) = chE;
		   *(line1 + Bitstream_Offset + 10) = SPACE;
	 	   *(line1 + Bitstream_Offset + 11) = SPACE;
	 	   audio_mode = 2;
		   break;
	  case 0x50:					  //Dolby E 20-bit 
	  	   *(line1 + Bitstream_Offset + 1) = SPACE;
	 	   *(line1 + Bitstream_Offset + 2) = SPACE;
	 	   *(line1 + Bitstream_Offset + 3) = chD;
	  	   *(line1 + Bitstream_Offset + 4) = cho;
		   *(line1 + Bitstream_Offset + 5) = chl;
	 	   *(line1 + Bitstream_Offset + 6) = chb;
	  	   *(line1 + Bitstream_Offset + 7) = chy;
	  	   *(line1 + Bitstream_Offset + 8) = SPACE;
	  	   *(line1 + Bitstream_Offset + 9) = chE;
		   *(line1 + Bitstream_Offset + 10) = SPACE;
	 	   *(line1 + Bitstream_Offset + 11) = SPACE;
	 	   audio_mode = 2;
		   break;
	   case 0x60:					  //Dolby E 16-bit 
	  	   *(line1 + Bitstream_Offset + 1) = SPACE;
	 	   *(line1 + Bitstream_Offset + 2) = SPACE;
	 	   *(line1 + Bitstream_Offset + 3) = chD;
	  	   *(line1 + Bitstream_Offset + 4) = cho;
		   *(line1 + Bitstream_Offset + 5) = chl;
	 	   *(line1 + Bitstream_Offset + 6) = chb;
	  	   *(line1 + Bitstream_Offset + 7) = chy;
	  	   *(line1 + Bitstream_Offset + 8) = SPACE;
	  	   *(line1 + Bitstream_Offset + 9) = chE;
		   *(line1 + Bitstream_Offset + 10) = SPACE;
	 	   *(line1 + Bitstream_Offset + 11) = SPACE;
	 	   audio_mode = 2;
		   break;
	  default:				  //PCM
	  	   *(line1 + Bitstream_Offset + 1) = SPACE;
	 	   *(line1 + Bitstream_Offset + 2) = SPACE;
	 	   *(line1 + Bitstream_Offset + 3) = SPACE;
	  	   *(line1 + Bitstream_Offset + 4) = SPACE;
	  	   *(line1 + Bitstream_Offset + 5) = chP;
	  	   *(line1 + Bitstream_Offset + 6) = chC;
	 	   *(line1 + Bitstream_Offset + 7) = chM;
	 	   *(line1 + Bitstream_Offset + 8) = SPACE;
	  	   *(line1 + Bitstream_Offset + 9) = SPACE;
		   *(line1 + Bitstream_Offset + 10) = SPACE;
	 	   *(line1 + Bitstream_Offset + 11) = SPACE;
	 	   audio_mode = 0;
		   }
	
	if (update_bitstream_format == YES){
 	   update_bitstream_format = NO;
	   update_lcd = YES;
	   }
}
/****************************************************************/
void Dolby_Frame_Rate_Conversion(void)
{
 if(audio_mode == 2){	
	switch(RAW_dolby_frame_rate){
 	  case 0:					  //Non Dolby E
	  	   *(line2 + Frame_Offset) = SPACE;
	  	   *(line2 + Frame_Offset + 1) = SPACE;
	 	   *(line2 + Frame_Offset + 2) = SPACE;
	 	   *(line2 + Frame_Offset + 3) = SPACE;
	  	   *(line2 + Frame_Offset + 4) = SPACE;
	  	   *(line2 + Frame_Offset + 5) = SPACE;
	  	   break;
	  case 1:					  //NTSC film 23.98
	  	   *(line2 + Frame_Offset) = chN;
	  	   *(line2 + Frame_Offset + 1) = chT;
	 	   *(line2 + Frame_Offset + 2) = chS;
	 	   *(line2 + Frame_Offset + 3) = chC;
	  	   *(line2 + Frame_Offset + 4) = SPACE;
	  	   *(line2 + Frame_Offset + 5) = chF;
	  	   break;
	  case 2:					  //film 24.00
	  	   *(line2 + Frame_Offset) = SPACE;
	  	   *(line2 + Frame_Offset + 1) = chF;
	 	   *(line2 + Frame_Offset + 2) = chI;
	 	   *(line2 + Frame_Offset + 3) = chL;
	  	   *(line2 + Frame_Offset + 4) = chM;
	  	   *(line2 + Frame_Offset + 5) = SPACE;
	  	   break;
	  case 3:					  //PAL 25.00
	  	   *(line2 + Frame_Offset) = SPACE;
	  	   *(line2 + Frame_Offset + 1) = SPACE;
	 	   *(line2 + Frame_Offset + 2) = chP;
	 	   *(line2 + Frame_Offset + 3) = chA;
	  	   *(line2 + Frame_Offset + 4) = chL;
	  	   *(line2 + Frame_Offset + 5) = SPACE;
	  	   break;
	  case 4:					  //NTSC 29.97
	  	   *(line2 + Frame_Offset) = SPACE;
	  	   *(line2 + Frame_Offset + 1) = chN;
	 	   *(line2 + Frame_Offset + 2) = chT;
	 	   *(line2 + Frame_Offset + 3) = chS;
	  	   *(line2 + Frame_Offset + 4) = chC;
	  	   *(line2 + Frame_Offset + 5) = SPACE;
	  	   break;
	  default:				  //Other 30.00
	  	   *(line2 + Frame_Offset) = SPACE;
	  	   *(line2 + Frame_Offset + 1) = chO;
	 	   *(line2 + Frame_Offset + 2) = cht;
	 	   *(line2 + Frame_Offset + 3) = chh;
	  	   *(line2 + Frame_Offset + 4) = che;
	  	   *(line2 + Frame_Offset + 5) = chr;
	  	   }
	}
 		
 if (update_dolby_frame_rate == YES){
   update_dolby_frame_rate = NO;
   update_lcd = YES;
   }

}
/****************************************************************/
void Dolby_Program_Configuration_Conversion(void)
{
 //if(audio_mode != 1){	// aslong as it not Dolby Digital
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
	  case 14:					  //3x2
	  	   *(line2 + Program_Offset) = SPACE;
	  	   *(line2 + Program_Offset + 1) = SPACE;
	 	   *(line2 + Program_Offset + 2) = NO3;
	 	   *(line2 + Program_Offset + 3) = chx;
	  	   *(line2 + Program_Offset + 4) = NO2;
	  	   *(line2 + Program_Offset + 5) = SPACE;
	  	   *(line2 + Program_Offset + 6) = SPACE;
	  	   break;
	  case 15:					  //2x2+2x1
	  	   *(line2 + Program_Offset) = NO2;
	  	   *(line2 + Program_Offset + 1) = chx;
	 	   *(line2 + Program_Offset + 2) = NO2;
	 	   *(line2 + Program_Offset + 3) = PLUS;
	  	   *(line2 + Program_Offset + 4) = NO2;
	  	   *(line2 + Program_Offset + 5) = chx;
	  	   *(line2 + Program_Offset + 6) = NO1;
	  	   break;
	  case 16:					  //2+4x1
	  	   *(line2 + Program_Offset) = SPACE;
	  	   *(line2 + Program_Offset + 1) = NO2;
	 	   *(line2 + Program_Offset + 2) = PLUS;
	 	   *(line2 + Program_Offset + 3) = NO4;
	  	   *(line2 + Program_Offset + 4) = chx;
	  	   *(line2 + Program_Offset + 5) = NO1;
	  	   *(line2 + Program_Offset + 6) = SPACE;
	  	   break;
	  case 17:					  //6x1
	  	   *(line2 + Program_Offset) = SPACE;
	  	   *(line2 + Program_Offset + 1) = SPACE;
	 	   *(line2 + Program_Offset + 2) = NO6;
	 	   *(line2 + Program_Offset + 3) = chx;
	  	   *(line2 + Program_Offset + 4) = NO1;
	  	   *(line2 + Program_Offset + 5) = SPACE;
	  	   *(line2 + Program_Offset + 6) = SPACE;
	  	   break;
	  case 18:					  //4
	  	   *(line2 + Program_Offset) = SPACE;
	  	   *(line2 + Program_Offset + 1) = SPACE;
	 	   *(line2 + Program_Offset + 2) = SPACE;
	 	   *(line2 + Program_Offset + 3) = NO4;
	  	   *(line2 + Program_Offset + 4) = SPACE;
	  	   *(line2 + Program_Offset + 5) = SPACE;
	  	   *(line2 + Program_Offset + 6) = SPACE;
	  	   break;
	  case 19:					  //2+2
	  	   *(line2 + Program_Offset) = SPACE;
	  	   *(line2 + Program_Offset + 1) = SPACE;
	 	   *(line2 + Program_Offset + 2) = NO2;
	 	   *(line2 + Program_Offset + 3) = PLUS;
	  	   *(line2 + Program_Offset + 4) = NO2;
	  	   *(line2 + Program_Offset + 5) = SPACE;
	  	   *(line2 + Program_Offset + 6) = SPACE;
	  	   break;
	  case 20:					  //2+2x1
	  	   *(line2 + Program_Offset) = SPACE;
	  	   *(line2 + Program_Offset + 1) = NO2;
	 	   *(line2 + Program_Offset + 2) = PLUS;
	 	   *(line2 + Program_Offset + 3) = NO2;
	  	   *(line2 + Program_Offset + 4) = chx;
	  	   *(line2 + Program_Offset + 5) = NO1;
	  	   *(line2 + Program_Offset + 6) = SPACE;
	  	   break;
	  case 21:					  //4x1
	  	   *(line2 + Program_Offset) = SPACE;
	  	   *(line2 + Program_Offset + 1) = SPACE;
	 	   *(line2 + Program_Offset + 2) = NO4;
	 	   *(line2 + Program_Offset + 3) = chx;
	  	   *(line2 + Program_Offset + 4) = NO1;
	  	   *(line2 + Program_Offset + 5) = SPACE;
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
  //}
  
  if (update_program_configuration == YES){
 	   update_program_configuration = NO;
	   update_lcd = YES;
	   }

}
/****************************************************************/
void Dolby_Digital_Program_Configuration_Conversion(void)
{
 MONO = NO;				// assume not in mono mode, this flag is need for
 	  					// Voice Over or Karoke in Bitstream Mode
						
 if(audio_mode == 1){	// aslong as it not Dolby Digital
 	switch(RAW_DD_program_configuration){
 	  case 0x00:					  //1+1
	  	   *(line2 + DD_Program_Offset) = SPACE;
	  	   *(line2 + DD_Program_Offset + 1) = SPACE;
	 	   *(line2 + DD_Program_Offset + 2) = NO1;
	 	   *(line2 + DD_Program_Offset + 3) = PLUS;
	  	   *(line2 + DD_Program_Offset + 4) = NO1;
	  	   *(line2 + DD_Program_Offset + 5) = SPACE;
	  	   *(line2 + DD_Program_Offset + 6) = SPACE;
		   MONO = YES;
	  	   break;
	  case 0x20:					  //1/0
	  	   *(line2 + DD_Program_Offset) = SPACE;
	  	   *(line2 + DD_Program_Offset + 1) = SPACE;
	 	   *(line2 + DD_Program_Offset + 2) = NO1;
	 	   *(line2 + DD_Program_Offset + 3) = F_SLASH;
	  	   *(line2 + DD_Program_Offset + 4) = NO0;
	  	   *(line2 + DD_Program_Offset + 5) = SPACE;
	  	   *(line2 + DD_Program_Offset + 6) = SPACE;
	  	   MONO = YES;
		   break;
	  case 0x40:					  //2/0
	  	   *(line2 + DD_Program_Offset) = SPACE;
	  	   *(line2 + DD_Program_Offset + 1) = SPACE;
	 	   *(line2 + DD_Program_Offset + 2) = NO2;
	 	   *(line2 + DD_Program_Offset + 3) = F_SLASH;
	  	   *(line2 + DD_Program_Offset + 4) = NO0;
	  	   *(line2 + DD_Program_Offset + 5) = SPACE;
	  	   *(line2 + DD_Program_Offset + 6) = SPACE;
	  	   break;
	  case 0x60:					  //3/0
	  	   *(line2 + DD_Program_Offset) = SPACE;
	  	   *(line2 + DD_Program_Offset + 1) = SPACE;
	 	   *(line2 + DD_Program_Offset + 2) = NO3;
	 	   *(line2 + DD_Program_Offset + 3) = F_SLASH;
	  	   *(line2 + DD_Program_Offset + 4) = NO0;
	  	   *(line2 + DD_Program_Offset + 5) = SPACE;
	  	   *(line2 + DD_Program_Offset + 6) = SPACE;
	  	   break;
	  case 0x80:					  //2/1
	  	   *(line2 + DD_Program_Offset) = SPACE;
	  	   *(line2 + DD_Program_Offset + 1) = SPACE;
	 	   *(line2 + DD_Program_Offset + 2) = NO2;
	 	   *(line2 + DD_Program_Offset + 3) = F_SLASH;
	  	   *(line2 + DD_Program_Offset + 4) = NO1;
	  	   *(line2 + DD_Program_Offset + 5) = SPACE;
	  	   *(line2 + DD_Program_Offset + 6) = SPACE;
	  	   break;
	  case 0xA0:					  //3/1
	  	   *(line2 + DD_Program_Offset) = SPACE;
	  	   *(line2 + DD_Program_Offset + 1) = SPACE;
	 	   *(line2 + DD_Program_Offset + 2) = NO3;
	 	   *(line2 + DD_Program_Offset + 3) = F_SLASH;
	  	   *(line2 + DD_Program_Offset + 4) = NO1;
	  	   *(line2 + DD_Program_Offset + 5) = SPACE;
	  	   *(line2 + DD_Program_Offset + 6) = SPACE;
	  	   break;
	  case 0xC0:					  //2/2
	  	   *(line2 + DD_Program_Offset) = SPACE;
	  	   *(line2 + DD_Program_Offset + 1) = SPACE;
	 	   *(line2 + DD_Program_Offset + 2) = NO2;
	 	   *(line2 + DD_Program_Offset + 3) = F_SLASH;
	  	   *(line2 + DD_Program_Offset + 4) = NO2;
	  	   *(line2 + DD_Program_Offset + 5) = SPACE;
	  	   *(line2 + DD_Program_Offset + 6) = SPACE;
	  	   break;

	  default:				  //3/2
	  	   *(line2 + DD_Program_Offset) = SPACE;
	  	   *(line2 + DD_Program_Offset + 1) = SPACE;
	 	   *(line2 + DD_Program_Offset + 2) = NO3;
	 	   *(line2 + DD_Program_Offset + 3) = F_SLASH;
	  	   *(line2 + DD_Program_Offset + 4) = NO2;
	  	   *(line2 + DD_Program_Offset + 5) = SPACE;
	  	   *(line2 + DD_Program_Offset + 6) = SPACE;
	  	   }
  
  if (RAW_LFE_configuration != 0)
  	 *(line2 + DD_Program_Offset + 5) = chL;
 
  }
     	   
  if (update_DD_program_configuration == YES || update_LFE_configuration == YES){
 	   update_DD_program_configuration = NO;
	   update_LFE_configuration = NO;
	   update_lcd = YES;
	   }
}
/****************************************************************/
void Dolby_Digital_Data_Rate_Conversion(void)
{
 //if (audio_mode != 2){			//aslong as it is not Dolby E
 	switch(RAW_dolby_digital_data_rate){
 	  case 0:					  //32 kbps
	  	   *(line2 + DataRate_Offset) = NO3;
	  	   *(line2 + DataRate_Offset + 1) = NO2;
	 	   *(line2 + DataRate_Offset + 2) = SPACE;
	 	   *(line2 + DataRate_Offset + 3) = chk;
	  	   *(line2 + DataRate_Offset + 4) = chb;
	  	   *(line2 + DataRate_Offset + 5) = chp;
	  	   *(line2 + DataRate_Offset + 6) = chs;
	  	   *(line2 + DataRate_Offset + 7) = SPACE;
	 	   break;
	  case 1:					  //40 kbps
	  	   *(line2 + DataRate_Offset) = NO4;
	  	   *(line2 + DataRate_Offset + 1) = NO0;
	 	   *(line2 + DataRate_Offset + 2) = SPACE;
	 	   *(line2 + DataRate_Offset + 3) = chk;
	  	   *(line2 + DataRate_Offset + 4) = chb;
	  	   *(line2 + DataRate_Offset + 5) = chp;
	  	   *(line2 + DataRate_Offset + 6) = chs;
	  	   *(line2 + DataRate_Offset + 7) = SPACE;
	 	   break;
	  case 2:					  //48
	  	   *(line2 + DataRate_Offset) = NO4;
	  	   *(line2 + DataRate_Offset + 1) = NO8;
	 	   *(line2 + DataRate_Offset + 2) = SPACE;
	 	   *(line2 + DataRate_Offset + 3) = chk;
	  	   *(line2 + DataRate_Offset + 4) = chb;
	  	   *(line2 + DataRate_Offset + 5) = chp;
	  	   *(line2 + DataRate_Offset + 6) = chs;
	  	   *(line2 + DataRate_Offset + 7) = SPACE;
	 	   break;
	  case 3:					  //56
	  	   *(line2 + DataRate_Offset) = NO5;
	  	   *(line2 + DataRate_Offset + 1) = NO6;
	 	   *(line2 + DataRate_Offset + 2) = SPACE;
	 	   *(line2 + DataRate_Offset + 3) = chk;
	  	   *(line2 + DataRate_Offset + 4) = chb;
	  	   *(line2 + DataRate_Offset + 5) = chp;
	  	   *(line2 + DataRate_Offset + 6) = chs;
	  	   *(line2 + DataRate_Offset + 7) = SPACE;
	 	   break;
	  case 4:					  //64
	  	   *(line2 + DataRate_Offset) = NO6;
	  	   *(line2 + DataRate_Offset + 1) = NO4;
	 	   *(line2 + DataRate_Offset + 2) = SPACE;
	 	   *(line2 + DataRate_Offset + 3) = chk;
	  	   *(line2 + DataRate_Offset + 4) = chb;
	  	   *(line2 + DataRate_Offset + 5) = chp;
	  	   *(line2 + DataRate_Offset + 6) = chs;
	  	   *(line2 + DataRate_Offset + 7) = SPACE;
	 	   break;
	  case 5:					  //80
	  	   *(line2 + DataRate_Offset) = NO8;
	  	   *(line2 + DataRate_Offset + 1) = NO0;
	 	   *(line2 + DataRate_Offset + 2) = SPACE;
	 	   *(line2 + DataRate_Offset + 3) = chk;
	  	   *(line2 + DataRate_Offset + 4) = chb;
	  	   *(line2 + DataRate_Offset + 5) = chp;
	  	   *(line2 + DataRate_Offset + 6) = chs;
	  	   *(line2 + DataRate_Offset + 7) = SPACE;
	 	   break;
	  case 6:					  //96 kbps
	  	   *(line2 + DataRate_Offset) = NO9;
	  	   *(line2 + DataRate_Offset + 1) = NO6;
	 	   *(line2 + DataRate_Offset + 2) = SPACE;
	 	   *(line2 + DataRate_Offset + 3) = chk;
	  	   *(line2 + DataRate_Offset + 4) = chb;
	  	   *(line2 + DataRate_Offset + 5) = chp;
	  	   *(line2 + DataRate_Offset + 6) = chs;
	  	   *(line2 + DataRate_Offset + 7) = SPACE;
	 	   break;
	  case 7:					  //112
	  	   *(line2 + DataRate_Offset) = NO1;
	  	   *(line2 + DataRate_Offset + 1) = NO1;
	 	   *(line2 + DataRate_Offset + 2) = NO2;
	 	   *(line2 + DataRate_Offset + 3) = chk;
	  	   *(line2 + DataRate_Offset + 4) = chb;
	  	   *(line2 + DataRate_Offset + 5) = chp;
	  	   *(line2 + DataRate_Offset + 6) = chs;
	  	   *(line2 + DataRate_Offset + 7) = SPACE;
	 	   break;
	  case 8:					  //128
	  	   *(line2 + DataRate_Offset) = NO1;
	  	   *(line2 + DataRate_Offset + 1) = NO2;
	 	   *(line2 + DataRate_Offset + 2) = NO8;
	 	   *(line2 + DataRate_Offset + 3) = chk;
	  	   *(line2 + DataRate_Offset + 4) = chb;
	  	   *(line2 + DataRate_Offset + 5) = chp;
	  	   *(line2 + DataRate_Offset + 6) = chs;
	  	   *(line2 + DataRate_Offset + 7) = SPACE;
	 	   break;
	  case 9:					  //160
	  	   *(line2 + DataRate_Offset) = NO1;
	  	   *(line2 + DataRate_Offset + 1) = NO6;
	 	   *(line2 + DataRate_Offset + 2) = NO0;
	 	   *(line2 + DataRate_Offset + 3) = chk;
	  	   *(line2 + DataRate_Offset + 4) = chb;
	  	   *(line2 + DataRate_Offset + 5) = chp;
	  	   *(line2 + DataRate_Offset + 6) = chs;
	  	   *(line2 + DataRate_Offset + 7) = SPACE;
	 	   break;
	  case 10:					  //192
	  	   *(line2 + DataRate_Offset) = NO1;
	  	   *(line2 + DataRate_Offset + 1) = NO9;
	 	   *(line2 + DataRate_Offset + 2) = NO2;
	 	   *(line2 + DataRate_Offset + 3) = chk;
	  	   *(line2 + DataRate_Offset + 4) = chb;
	  	   *(line2 + DataRate_Offset + 5) = chp;
	  	   *(line2 + DataRate_Offset + 6) = chs;
	  	   *(line2 + DataRate_Offset + 7) = SPACE;
	 	   break;
	  case 11:					  //224
	  	   *(line2 + DataRate_Offset) = NO2;
	  	   *(line2 + DataRate_Offset + 1) = NO2;
	 	   *(line2 + DataRate_Offset + 2) = NO4;
	 	   *(line2 + DataRate_Offset + 3) = chk;
	  	   *(line2 + DataRate_Offset + 4) = chb;
	  	   *(line2 + DataRate_Offset + 5) = chp;
	  	   *(line2 + DataRate_Offset + 6) = chs;
	  	   *(line2 + DataRate_Offset + 7) = SPACE;
	 	   break;
	  case 12:					  //256
	  	   *(line2 + DataRate_Offset) = NO2;
	  	   *(line2 + DataRate_Offset + 1) = NO5;
	 	   *(line2 + DataRate_Offset + 2) = NO6;
	 	   *(line2 + DataRate_Offset + 3) = chk;
	  	   *(line2 + DataRate_Offset + 4) = chb;
	  	   *(line2 + DataRate_Offset + 5) = chp;
	  	   *(line2 + DataRate_Offset + 6) = chs;
	  	   *(line2 + DataRate_Offset + 7) = SPACE;
	 	   break;
	  case 13:					  //320
	  	   *(line2 + DataRate_Offset) = NO3;
	  	   *(line2 + DataRate_Offset + 1) = NO2;
	 	   *(line2 + DataRate_Offset + 2) = NO0;
	 	   *(line2 + DataRate_Offset + 3) = chk;
	  	   *(line2 + DataRate_Offset + 4) = chb;
	  	   *(line2 + DataRate_Offset + 5) = chp;
	  	   *(line2 + DataRate_Offset + 6) = chs;
	  	   *(line2 + DataRate_Offset + 7) = SPACE;
	 	   break;
	  case 14:					  //384
	  	   *(line2 + DataRate_Offset) = NO3;
	  	   *(line2 + DataRate_Offset + 1) = NO8;
	 	   *(line2 + DataRate_Offset + 2) = NO4;
	 	   *(line2 + DataRate_Offset + 3) = chk;
	  	   *(line2 + DataRate_Offset + 4) = chb;
	  	   *(line2 + DataRate_Offset + 5) = chp;
	  	   *(line2 + DataRate_Offset + 6) = chs;
	  	   *(line2 + DataRate_Offset + 7) = SPACE;
	 	   break;
	  case 15:					  //448
	  	   *(line2 + DataRate_Offset) = NO4;
	  	   *(line2 + DataRate_Offset + 1) = NO4;
	 	   *(line2 + DataRate_Offset + 2) = NO8;
	 	   *(line2 + DataRate_Offset + 3) = chk;
	  	   *(line2 + DataRate_Offset + 4) = chb;
	  	   *(line2 + DataRate_Offset + 5) = chp;
	  	   *(line2 + DataRate_Offset + 6) = chs;
	  	   *(line2 + DataRate_Offset + 7) = SPACE;
	 	   break;
	  case 16:					  //512
	  	   *(line2 + DataRate_Offset) = NO5;
	  	   *(line2 + DataRate_Offset + 1) = NO1;
	 	   *(line2 + DataRate_Offset + 2) = NO2;
	 	   *(line2 + DataRate_Offset + 3) = chk;
	  	   *(line2 + DataRate_Offset + 4) = chb;
	  	   *(line2 + DataRate_Offset + 5) = chp;
	  	   *(line2 + DataRate_Offset + 6) = chs;
	  	   *(line2 + DataRate_Offset + 7) = SPACE;
	 	   break;
	  case 17:					  //576
	  	   *(line2 + DataRate_Offset) = NO5;
	  	   *(line2 + DataRate_Offset + 1) = NO7;
	 	   *(line2 + DataRate_Offset + 2) = NO6;
	 	   *(line2 + DataRate_Offset + 3) = chk;
	  	   *(line2 + DataRate_Offset + 4) = chb;
	  	   *(line2 + DataRate_Offset + 5) = chp;
	  	   *(line2 + DataRate_Offset + 6) = chs;
	  	   *(line2 + DataRate_Offset + 7) = SPACE;
	 	   break;
	   case 18:					  //640
	  	   *(line2 + DataRate_Offset) = NO6;
	  	   *(line2 + DataRate_Offset + 1) = NO4;
	 	   *(line2 + DataRate_Offset + 2) = NO0;
	 	   *(line2 + DataRate_Offset + 3) = chk;
	  	   *(line2 + DataRate_Offset + 4) = chb;
	  	   *(line2 + DataRate_Offset + 5) = chp;
	  	   *(line2 + DataRate_Offset + 6) = chs;
	  	   *(line2 + DataRate_Offset + 7) = SPACE;
	 	   break;
	  default:				  //NOT SPECIFIED
	  	   *(line2 + DataRate_Offset) = SPACE;
	  	   *(line2 + DataRate_Offset + 1) = SPACE;
	 	   *(line2 + DataRate_Offset + 2) = SPACE;
	 	   *(line2 + DataRate_Offset + 3) = SPACE;
	  	   *(line2 + DataRate_Offset + 4) = SPACE;
	  	   *(line2 + DataRate_Offset + 5) = SPACE;
	  	   *(line2 + DataRate_Offset + 6) = SPACE;
	  	   *(line2 + DataRate_Offset + 7) = SPACE;
	 	   }
	//}
	
	if (update_dolby_digital_data_rate == YES){
 	   update_dolby_digital_data_rate = NO;
	   update_lcd = YES;
	   }

}
/****************************************************************/
void Dolby_Dialogue_Normalization_Conversion(void)
{
 	switch(RAW_DD_dialogue_normalization){
 	  case 1:					  // -1
	  	   *(line4 + Dialogue_Offset + 7) = DASH;
	  	   *(line4 + Dialogue_Offset + 8) = NO1;
	  	   *(line4 + Dialogue_Offset + 9) = SPACE;
	  	   break;
	  case 2:					  // -2
	  	   *(line4 + Dialogue_Offset + 7) = DASH;
	  	   *(line4 + Dialogue_Offset + 8) = NO2;
	  	   *(line4 + Dialogue_Offset + 9) = SPACE;
	  	   break;
	  case 3:					  // -3
	  	   *(line4 + Dialogue_Offset + 7) = DASH;
	  	   *(line4 + Dialogue_Offset + 8) = NO3;
	  	   *(line4 + Dialogue_Offset + 9) = SPACE;
	  	   break;
	  case 4:					  // -4
	  	   *(line4 + Dialogue_Offset + 7) = DASH;
	  	   *(line4 + Dialogue_Offset + 8) = NO4;
	  	   *(line4 + Dialogue_Offset + 9) = SPACE;
	  	   break;
	  case 5:					  // -5
	  	   *(line4 + Dialogue_Offset + 7) = DASH;
	  	   *(line4 + Dialogue_Offset + 8) = NO5;
	  	   *(line4 + Dialogue_Offset + 9) = SPACE;
	  	   break;
	  case 6:					  // -6
	  	   *(line4 + Dialogue_Offset + 7) = DASH;
	  	   *(line4 + Dialogue_Offset + 8) = NO6;
	  	   *(line4 + Dialogue_Offset + 9) = SPACE;
	  	   break;
	  case 7:					  // -7
	  	   *(line4 + Dialogue_Offset + 7) = DASH;
	  	   *(line4 + Dialogue_Offset + 8) = NO7;
	  	   *(line4 + Dialogue_Offset + 9) = SPACE;
	  	   break;
	  case 8:					  // -8
	  	   *(line4 + Dialogue_Offset + 7) = DASH;
	  	   *(line4 + Dialogue_Offset + 8) = NO8;
	  	   *(line4 + Dialogue_Offset + 9) = SPACE;
	  	   break;
	  case 9:					  // -9
	  	   *(line4 + Dialogue_Offset + 7) = DASH;
	  	   *(line4 + Dialogue_Offset + 8) = NO9;
	  	   *(line4 + Dialogue_Offset + 9) = SPACE;
	  	   break;
	  case 10:					  // -10
	  	   *(line4 + Dialogue_Offset + 7) = DASH;
	  	   *(line4 + Dialogue_Offset + 8) = NO1;
	  	   *(line4 + Dialogue_Offset + 9) = NO0;
	  	   break;
	  case 11:					  // -11
	  	   *(line4 + Dialogue_Offset + 7) = DASH;
	  	   *(line4 + Dialogue_Offset + 8) = NO1;
	  	   *(line4 + Dialogue_Offset + 9) = NO1;
	  	   break;
	  case 12:					  // -12
	  	   *(line4 + Dialogue_Offset + 7) = DASH;
	  	   *(line4 + Dialogue_Offset + 8) = NO1;
	  	   *(line4 + Dialogue_Offset + 9) = NO2;
	  	   break;
	  case 13:					  // -13
	  	   *(line4 + Dialogue_Offset + 7) = DASH;
	  	   *(line4 + Dialogue_Offset + 8) = NO1;
	  	   *(line4 + Dialogue_Offset + 9) = NO3;
	  	   break;
	  case 14:					  // -14
	  	   *(line4 + Dialogue_Offset + 7) = DASH;
	  	   *(line4 + Dialogue_Offset + 8) = NO1;
	  	   *(line4 + Dialogue_Offset + 9) = NO4;
	  	   break;
	  case 15:					  // -15
	  	   *(line4 + Dialogue_Offset + 7) = DASH;
	  	   *(line4 + Dialogue_Offset + 8) = NO1;
	  	   *(line4 + Dialogue_Offset + 9) = NO5;
	  	   break;
	  case 16:					  // -16
	  	   *(line4 + Dialogue_Offset + 7) = DASH;
	  	   *(line4 + Dialogue_Offset + 8) = NO1;
	  	   *(line4 + Dialogue_Offset + 9) = NO6;
	  	   break;
	  case 17:					  // -17
	  	   *(line4 + Dialogue_Offset + 7) = DASH;
	  	   *(line4 + Dialogue_Offset + 8) = NO1;
	  	   *(line4 + Dialogue_Offset + 9) = NO7;
	  	   break;
	  case 18:					  // -18
	  	   *(line4 + Dialogue_Offset + 7) = DASH;
	  	   *(line4 + Dialogue_Offset + 8) = NO1;
	  	   *(line4 + Dialogue_Offset + 9) = NO8;
	  	   break;
	  case 19:					  // -19
	  	   *(line4 + Dialogue_Offset + 7) = DASH;
	  	   *(line4 + Dialogue_Offset + 8) = NO1;
	  	   *(line4 + Dialogue_Offset + 9) = NO9;
	  	   break;
	  case 20:					  // -20
	  	   *(line4 + Dialogue_Offset + 7) = DASH;
	  	   *(line4 + Dialogue_Offset + 8) = NO2;
	  	   *(line4 + Dialogue_Offset + 9) = NO0;
	  	   break;
	  case 21:					  // -21
	  	   *(line4 + Dialogue_Offset + 7) = DASH;
	  	   *(line4 + Dialogue_Offset + 8) = NO2;
	  	   *(line4 + Dialogue_Offset + 9) = NO1;
	  	   break;
	  case 22:					  // -22
	  	   *(line4 + Dialogue_Offset + 7) = DASH;
	  	   *(line4 + Dialogue_Offset + 8) = NO2;
	  	   *(line4 + Dialogue_Offset + 9) = NO2;
	  	   break;
	  case 23:					  // -23
	  	   *(line4 + Dialogue_Offset + 7) = DASH;
	  	   *(line4 + Dialogue_Offset + 8) = NO2;
	  	   *(line4 + Dialogue_Offset + 9) = NO3;
	  	   break;
	  case 24:					  // -24
	  	   *(line4 + Dialogue_Offset + 7) = DASH;
	  	   *(line4 + Dialogue_Offset + 8) = NO2;
	  	   *(line4 + Dialogue_Offset + 9) = NO4;
	  	   break;
	  case 25:					  // -25
	  	   *(line4 + Dialogue_Offset + 7) = DASH;
	  	   *(line4 + Dialogue_Offset + 8) = NO2;
	  	   *(line4 + Dialogue_Offset + 9) = NO5;
	  	   break;
	  case 26:					  // -26
	  	   *(line4 + Dialogue_Offset + 7) = DASH;
	  	   *(line4 + Dialogue_Offset + 8) = NO2;
	  	   *(line4 + Dialogue_Offset + 9) = NO6;
	  	   break;
	  case 27:					  // -27
	  	   *(line4 + Dialogue_Offset + 7) = DASH;
	  	   *(line4 + Dialogue_Offset + 8) = NO2;
	  	   *(line4 + Dialogue_Offset + 9) = NO7;
	  	   break;
	  case 28:					  // -28
	  	   *(line4 + Dialogue_Offset + 7) = DASH;
	  	   *(line4 + Dialogue_Offset + 8) = NO2;
	  	   *(line4 + Dialogue_Offset + 9) = NO8;
	  	   break;
	  case 29:					  // -29
	  	   *(line4 + Dialogue_Offset + 7) = DASH;
	  	   *(line4 + Dialogue_Offset + 8) = NO2;
	  	   *(line4 + Dialogue_Offset + 9) = NO9;
	  	   break;
	  case 30:					  // -30
	  	   *(line4 + Dialogue_Offset + 7) = DASH;
	  	   *(line4 + Dialogue_Offset + 8) = NO3;
	  	   *(line4 + Dialogue_Offset + 9) = NO0;
	  	   break;
	  case 31:					  // -31
	  	   *(line4 + Dialogue_Offset + 7) = DASH;
	  	   *(line4 + Dialogue_Offset + 8) = NO3;
	  	   *(line4 + Dialogue_Offset + 9) = NO1;
	  	   break;
	 default:				  	  // -31
	  	   *(line4 + Dialogue_Offset + 7) = chN;
	  	   *(line4 + Dialogue_Offset + 8) = cha;
	  	   *(line4 + Dialogue_Offset + 9) = chN;
	  	   }
	
	if (update_dialogue_normalization == YES){
 	   update_dialogue_normalization = NO;
	   update_lcd2 = YES;
	   }

}
/****************************************************************/
void Dolby_MixLevel_Conversion(void)
{
 	RAW_DD_mix_level = RAW_DD_mix_level >> 1;
	 
	switch(RAW_DD_mix_level){
 	  case 1:					  // 81
	  	   *(line6 + Dialogue_Offset + 7) = NO8;
	  	   *(line6 + Dialogue_Offset + 8) = NO1;
	  	   *(line6 + Dialogue_Offset + 9) = SPACE;
	  	   break;
	  case 2:					  // 82
	  	   *(line6 + Dialogue_Offset + 7) = NO8;
	  	   *(line6 + Dialogue_Offset + 8) = NO2;
	  	   *(line6 + Dialogue_Offset + 9) = SPACE;
	  	   break;
	  case 3:					  // 83
	  	   *(line6 + Dialogue_Offset + 7) = NO8;
	  	   *(line6 + Dialogue_Offset + 8) = NO3;
	  	   *(line6 + Dialogue_Offset + 9) = SPACE;
	  	   break;
	  case 4:					  // 84
	  	   *(line6 + Dialogue_Offset + 7) = NO8;
	  	   *(line6 + Dialogue_Offset + 8) = NO4;
	  	   *(line6 + Dialogue_Offset + 9) = SPACE;
	  	   break;
	  case 5:					  // 85
	  	   *(line6 + Dialogue_Offset + 7) = NO8;
	  	   *(line6 + Dialogue_Offset + 8) = NO5;
	  	   *(line6 + Dialogue_Offset + 9) = SPACE;
	  	   break;
	  case 6:					  // 86
	  	   *(line6 + Dialogue_Offset + 7) = NO8;
	  	   *(line6 + Dialogue_Offset + 8) = NO6;
	  	   *(line6 + Dialogue_Offset + 9) = SPACE;
	  	   break;
	  case 7:					  // 87
	  	   *(line6 + Dialogue_Offset + 7) = NO8;
	  	   *(line6 + Dialogue_Offset + 8) = NO7;
	  	   *(line6 + Dialogue_Offset + 9) = SPACE;
	  	   break;
	  case 8:					  // 88
	  	   *(line6 + Dialogue_Offset + 7) = NO8;
	  	   *(line6 + Dialogue_Offset + 8) = NO8;
	  	   *(line6 + Dialogue_Offset + 9) = SPACE;
	  	   break;
	  case 9:					  // 89
	  	   *(line6 + Dialogue_Offset + 7) = NO8;
	  	   *(line6 + Dialogue_Offset + 8) = NO9;
	  	   *(line6 + Dialogue_Offset + 9) = SPACE;
	  	   break;
	  case 10:					  // 90
	  	   *(line6 + Dialogue_Offset + 7) = NO9;
	  	   *(line6 + Dialogue_Offset + 8) = NO1;
	  	   *(line6 + Dialogue_Offset + 9) = SPACE;
	  	   break;
	  case 11:					  // 91
	  	   *(line6 + Dialogue_Offset + 7) = NO9;
	  	   *(line6 + Dialogue_Offset + 8) = NO1;
	  	   *(line6 + Dialogue_Offset + 9) = SPACE;
	  	   break;
	  case 12:					  // 92
	  	   *(line6 + Dialogue_Offset + 7) = NO9;
	  	   *(line6 + Dialogue_Offset + 8) = NO1;
	  	   *(line6 + Dialogue_Offset + 9) = SPACE;
	  	   break;
	  case 13:					  // 93
	  	   *(line6 + Dialogue_Offset + 7) = NO9;
	  	   *(line6 + Dialogue_Offset + 8) = NO1;
	  	   *(line6 + Dialogue_Offset + 9) = SPACE;
	  	   break;
	  case 14:					  // 94
	  	   *(line6 + Dialogue_Offset + 7) = NO9;
	  	   *(line6 + Dialogue_Offset + 8) = NO1;
	  	   *(line6 + Dialogue_Offset + 9) = SPACE;
	  	   break;
	  case 15:					  // 95
	  	   *(line6 + Dialogue_Offset + 7) = NO9;
	  	   *(line6 + Dialogue_Offset + 8) = NO1;
	  	   *(line6 + Dialogue_Offset + 9) = SPACE;
	  	   break;
	  case 16:					  // 96
	  	   *(line6 + Dialogue_Offset + 7) = NO9;
	  	   *(line6 + Dialogue_Offset + 8) = NO1;
	  	   *(line6 + Dialogue_Offset + 9) = SPACE;
	  	   break;
	  case 17:					  // 97
	  	   *(line6 + Dialogue_Offset + 7) = NO9;
	  	   *(line6 + Dialogue_Offset + 8) = NO1;
	  	   *(line6 + Dialogue_Offset + 9) = SPACE;
	  	   break;
	  case 18:					  // 98
	  	   *(line6 + Dialogue_Offset + 7) = NO9;
	  	   *(line6 + Dialogue_Offset + 8) = NO1;
	  	   *(line6 + Dialogue_Offset + 9) = SPACE;
	  	   break;
	  case 19:					  // 99
	  	   *(line6 + Dialogue_Offset + 7) = NO9;
	  	   *(line6 + Dialogue_Offset + 8) = NO1;
	  	   *(line6 + Dialogue_Offset + 9) = SPACE;
	  	   break;
	  case 20:					  // 100
	  	   *(line6 + Dialogue_Offset + 7) = NO1;
	  	   *(line6 + Dialogue_Offset + 8) = NO0;
	  	   *(line6 + Dialogue_Offset + 9) = NO0;
	  	   break;
	  case 21:					  // 101
	  	   *(line6 + Dialogue_Offset + 7) = NO1;
	  	   *(line6 + Dialogue_Offset + 8) = NO0;
	  	   *(line6 + Dialogue_Offset + 9) = NO1;
	  	   break;
	  case 22:					  // 102
	  	   *(line6 + Dialogue_Offset + 7) = NO1;
	  	   *(line6 + Dialogue_Offset + 8) = NO0;
	  	   *(line6 + Dialogue_Offset + 9) = NO2;
	  	   break;
	  case 23:					  // 103
	  	   *(line6 + Dialogue_Offset + 7) = NO1;
	  	   *(line6 + Dialogue_Offset + 8) = NO0;
	  	   *(line6 + Dialogue_Offset + 9) = NO3;
	  	   break;
	  case 24:					  // 104
	  	   *(line6 + Dialogue_Offset + 7) = NO1;
	  	   *(line6 + Dialogue_Offset + 8) = NO0;
	  	   *(line6 + Dialogue_Offset + 9) = NO4;
	  	   break;
	  case 25:					  // 105
	  	   *(line6 + Dialogue_Offset + 7) = NO1;
	  	   *(line6 + Dialogue_Offset + 8) = NO0;
	  	   *(line6 + Dialogue_Offset + 9) = NO5;
	  	   break;
	  case 26:					  // 106
	  	   *(line6 + Dialogue_Offset + 7) = NO1;
	  	   *(line6 + Dialogue_Offset + 8) = NO0;
	  	   *(line6 + Dialogue_Offset + 9) = NO6;
	  	   break;
	  case 27:					  // 107
	  	   *(line6 + Dialogue_Offset + 7) = NO1;
	  	   *(line6 + Dialogue_Offset + 8) = NO0;
	  	   *(line6 + Dialogue_Offset + 9) = NO7;
	  	   break;
	  case 28:					  // 108
	  	   *(line6 + Dialogue_Offset + 7) = NO1;
	  	   *(line6 + Dialogue_Offset + 8) = NO0;
	  	   *(line6 + Dialogue_Offset + 9) = NO8;
	  	   break;
	  case 29:					  // 109
	  	   *(line6 + Dialogue_Offset + 7) = NO1;
	  	   *(line6 + Dialogue_Offset + 8) = NO0;
	  	   *(line6 + Dialogue_Offset + 9) = NO9;
	  	   break;
	  case 30:					  // 110
	  	   *(line6 + Dialogue_Offset + 7) = NO1;
	  	   *(line6 + Dialogue_Offset + 8) = NO1;
	  	   *(line6 + Dialogue_Offset + 9) = NO0;
	  	   break;
	  case 31:					  // 111
	  	   *(line6 + Dialogue_Offset + 7) = NO1;
	  	   *(line6 + Dialogue_Offset + 8) = NO1;
	  	   *(line6 + Dialogue_Offset + 9) = NO1;
	  	   break;
	 default:				  	  // 111
	  	   *(line6 + Dialogue_Offset + 7) = chN;
	  	   *(line6 + Dialogue_Offset + 8) = cha;
	  	   *(line6 + Dialogue_Offset + 9) = chN;
	  	   }
	
	if (update_mix_level == YES){
 	   update_mix_level = NO;
	   update_lcd3 = YES;
	   }

}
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
		   if (analog == 1){
		   	  h_embedded = 0;
			  s_embedded = 0;
			  digital = 1;
			  analog = 0;
			  
			  audio = 0;				 // must reset the audio status counter
			  screen = 0;
			  display = 1;
			  }
		   else if (digital == 1){
		   	  analog = 0;
			  s_embedded = 1;
			  h_embedded = 0;
			  digital = 0;
			  
			  audio = 0;				 // must reset the audio status counter
			  screen = 0;
			  display = 1;
			  }
		   else if (s_embedded == 1){
		 	  s_embedded = 0;
			  h_embedded = 1;
			  digital = 0;
			  analog = 0;
			  
			  audio = 0;				 // must reset the audio status counter
			  screen = 0;
			  display = 1;
			  }
		  else if (h_embedded == 1){
		 	  h_embedded = 0;
			  analog = 1;
			  digital = 0;
			  s_embedded = 0;
			  
			  audio = 0;				 // must reset the audio status counter
			  screen = 0;
			  display = 1;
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
		}
	else if (encoder_status == 2){
		PORTB &= ~0x01;	   // encoder1 switch is not pressed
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
		   if (mute == 0){
		   	 mute = 1;
			 OPTREX_lcd_display(vol_line1, mute_temp);
			 screen = 1;
			 volume_check = 1;
			 mute_level = volume;
			 level = 0;
			 }
			else{
		   	 OPTREX_lcd_display(vol_line1, vol_line2);
			 mute = 0;
			 screen = 1;
			 volume_check = 1;
			 level = mute_level;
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

/*************************************************************/
/*	This is section is for AMS4E specific subroutines    */
/*************************************************************/
unsigned char audio_update(unsigned char audio_status)
{
 audio_status = 0;			// assume no activity
 
 if (encoder_action1 != 0){
 	display = 1;
	audio_status = 1;
	
 	if (encoder_action1 == 1){
	   if (analog == 1){
		   if (analog_source == Audio_Status_Max)
			 analog_source = 0;			//reset analog source
		   else
			 analog_source++;
		   }
		   
		else if (digital == 1){
		   if (digital_source == Audio_Status_Max)
		   	  digital_source = 0;		//reset digital source
		   else
		   	  digital_source++;
		   }
		   
		else if (s_embedded == 1){
			if (s_embedded_subgroup == Subgroup_Audio_Status_Max){
			   if (s_embedded_source == Audio_Status_Max){
			   	  s_embedded_source = 0;
				  s_embedded_subgroup = 0;
				  }
				else{
				  s_embedded_source++;	  	//increment sd source
				  s_embedded_subgroup = 0;	//reset subroup
				  }
			}
			else{
			   s_embedded_subgroup++; 		//increment subgroup
			   }
		}
		
		else if (h_embedded == 1){
			if (h_embedded_subgroup == Subgroup_Audio_Status_Max){
			   if (h_embedded_source == Audio_Status_Max){
			   	  h_embedded_source = 0;
				  h_embedded_subgroup = 0;
				  }
				else{
				  h_embedded_source++;	  	//increment sd source
				  h_embedded_subgroup = 0;	//reset subroup
				  }
			}
			else{
			   h_embedded_subgroup++; 		//increment subgroup
			   }
		}
		  
	}
	else if (encoder_action1 == 2){
		 if (analog == 1){
		   if (analog_source == Audio_Status_Min)
			 analog_source = Audio_Status_Max;		//reset analog source
		   else
			 analog_source--;
		   }
		   
		else if (digital == 1){
		   if (digital_source == Audio_Status_Min)
		   	  digital_source = Audio_Status_Max;	//reset digital source
		   else
		   	  digital_source--;
		   }
		   
		else if (s_embedded == 1){
			if (s_embedded_subgroup == Subgroup_Audio_Status_Min){
			   if (s_embedded_source == Audio_Status_Min){
			   	  s_embedded_source = Audio_Status_Max;
				  s_embedded_subgroup = Subgroup_Audio_Status_Max;
				  }
				else{
				  s_embedded_source--;	  	//decrement sd source
				  s_embedded_subgroup = Subgroup_Audio_Status_Max;	//reset subroup
				  }
			}
			else{
			   s_embedded_subgroup--; 		//decrement subgroup
		  	   }
		}
		
		else if (h_embedded == 1){
			if (h_embedded_subgroup == Subgroup_Audio_Status_Min){
			   if (h_embedded_source == Audio_Status_Min){
			   	  h_embedded_source = Audio_Status_Max;
				  h_embedded_subgroup = Subgroup_Audio_Status_Max;
				  }
				else{
				  h_embedded_source--;	  	//decrement hd source
				  h_embedded_subgroup = Subgroup_Audio_Status_Max;	//reset subroup
				  }
			}
			else{
			   h_embedded_subgroup--; 		//decrement subgroup
		  	   }
		}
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
	   	  volume_level++;	// increment volume
		  }
	else if (encoder_action2 == 2){
		if (volume_level == Volume_Min)
		   volume_level = Volume_Min; // do not allow below 0
		else
		  volume_level--; 	 // decrement volume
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
	   if (analog == 1){
	   	   *(line1 + Audio_Offset + 3) = SPACE; 
		   *(line1 + Audio_Offset - 1) = SPACE; 
		   *(line1 + Audio_Offset) = chA; 
		   switch(analog_source){
	   	   	case 0:
		 	  *(line1 + Audio_Offset + 1) = NO1;
			  break;
			case 1:
			  *(line1 + Audio_Offset + 1) = NO2;
			  break;
			case 2:
			  *(line1 + Audio_Offset + 1) = NO3;
			  break;
			default:
			  *(line1 + Audio_Offset + 1) = NO4; 
			  }
		}
		
		else if (digital == 1){
	   	   *(line1 + Audio_Offset + 3) = SPACE; 
		   *(line1 + Audio_Offset - 1) = SPACE; 
		   *(line1 + Audio_Offset) = chD; 
		   switch(digital_source){
	   	   	case 0:
		 	  *(line1 + Audio_Offset + 1) = NO1;
			  break;
			case 1:
			  *(line1 + Audio_Offset + 1) = NO2;
			  break;
			case 2:
			  *(line1 + Audio_Offset + 1) = NO3;
			  break;
			default:
			  *(line1 + Audio_Offset + 1) = NO4; 
			  }
		}
			  
		else if (s_embedded == 1){
	   	   *(line1 + Audio_Offset - 1) = chS; 
		   switch(s_embedded_source){
	   	   	case 0:
		 	  *(line1 + Audio_Offset + 1) = NO1;
			  break;
			case 1:
			  *(line1 + Audio_Offset + 1) = NO2;
			  break;
			case 2:
			  *(line1 + Audio_Offset + 1) = NO3;
			  break;
			default:
			  *(line1 + Audio_Offset + 1) = NO4; 
			  }
			
		   switch(s_embedded_subgroup){
	   	   	case 0:
		 	  *(line1 + Audio_Offset + 3) = NO1;
			  break;
			case 1:
			  *(line1 + Audio_Offset + 3) = NO2;
			  break;
			case 2:
			  *(line1 + Audio_Offset + 3) = NO3;
			  break;
			case 3:
		 	  *(line1 + Audio_Offset + 3) = NO4;
			  break;
			case 4:
			  *(line1 + Audio_Offset + 3) = NO5;
			  break;
			case 5:
			  *(line1 + Audio_Offset + 3) = NO6;
			  break;
			case 6:
		 	  *(line1 + Audio_Offset + 3) = NO7;
			  break;
			default:
			  *(line1 + Audio_Offset + 3) = NO8; 
			  }
		}
		
		else if (h_embedded == 1){
	   	   *(line1 + Audio_Offset - 1) = chH; 
		   switch(h_embedded_source){
	   	   	case 0:
		 	  *(line1 + Audio_Offset + 1) = NO1;
			  break;
			case 1:
			  *(line1 + Audio_Offset + 1) = NO2;
			  break;
			case 2:
			  *(line1 + Audio_Offset + 1) = NO3;
			  break;
			default:
			  *(line1 + Audio_Offset + 1) = NO4; 
			  }
			
		   switch(h_embedded_subgroup){
	   	   	case 0:
		 	  *(line1 + Audio_Offset + 3) = NO1;
			  break;
			case 1:
			  *(line1 + Audio_Offset + 3) = NO2;
			  break;
			case 2:
			  *(line1 + Audio_Offset + 3) = NO3;
			  break;
			case 3:
		 	  *(line1 + Audio_Offset + 3) = NO4;
			  break;
			case 4:
			  *(line1 + Audio_Offset + 3) = NO5;
			  break;
			case 5:
			  *(line1 + Audio_Offset + 3) = NO6;
			  break;
			case 6:
		 	  *(line1 + Audio_Offset + 3) = NO7;
			  break;
			default:
			  *(line1 + Audio_Offset + 3) = NO8; 
			  }
		}
	}
	
	if (display == 2){
		level = volume_level;
		
		*(vol_line2 + Volume_Offset) = SPACE;
		*(vol_line2 + Volume_Offset + 1) = SPACE;
		*(vol_line2 + Volume_Offset + 2) = SPACE;
		*(vol_line2 + Volume_Offset + 3) = SPACE;
		*(vol_line2 + Volume_Offset + 4) = SPACE;
		*(vol_line2 + Volume_Offset + 5) = SPACE;
		*(vol_line2 + Volume_Offset + 6) = SPACE;
		*(vol_line2 + Volume_Offset + 7) = SPACE;
		*(vol_line2 + Volume_Offset + 8) = SPACE;
		*(vol_line2 + Volume_Offset + 9) = SPACE;
		*(vol_line2 + Volume_Offset + 10) = SPACE;
		*(vol_line2 + Volume_Offset + 11) = SPACE;
		*(vol_line2 + Volume_Offset + 12) = SPACE;
		*(vol_line2 + Volume_Offset + 13) = SPACE;
		*(vol_line2 + Volume_Offset + 14) = SPACE;
		*(vol_line2 + Volume_Offset + 15) = SPACE;
		
		if (volume_level == 0){
		 	  *(vol_line2 + Volume_Offset + 6) = chM;
		   	  *(vol_line2 + Volume_Offset + 7) = chu;
		   	  *(vol_line2 + Volume_Offset + 8) = cht;
		   	  *(vol_line2 + Volume_Offset + 9) = che;
			  level = 0;			  //mute level for DSP
			  }
		else if (volume_level <= 31 && volume_level > 15){ // 1 bar
		 	  *(vol_line2 + Volume_Offset) = VOLUME_BAR;
			  }
		else if (volume_level <= 46 && volume_level > 31){ // 2 bars
		 	  *(vol_line2 + Volume_Offset) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 1) = VOLUME_BAR;
			  }
		else if (volume_level <= 61 && volume_level > 46){ // 3 bars
			  *(vol_line2 + Volume_Offset) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 1) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 2) = VOLUME_BAR;
			  }
		else if (volume_level <= 76 && volume_level > 61){ // 4 bars
			  *(vol_line2 + Volume_Offset) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 1) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 2) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 3) = VOLUME_BAR;
			  }
		else if (volume_level <= 91 && volume_level > 76){ // 5 bars
			  *(vol_line2 + Volume_Offset) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 1) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 2) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 3) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 4) = VOLUME_BAR;
			  }
		else if (volume_level <= 106 && volume_level > 91){ // 6 bars
			  *(vol_line2 + Volume_Offset) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 1) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 2) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 3) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 4) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 5) = VOLUME_BAR;
			  }
		else if (volume_level <= 121 && volume_level > 106){ // 7 bars
			  *(vol_line2 + Volume_Offset) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 1) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 2) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 3) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 4) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 5) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 6) = VOLUME_BAR;
			  }
		else if (volume_level <= 136 && volume_level > 121){ // 8 bars
			  *(vol_line2 + Volume_Offset) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 1) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 2) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 3) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 4) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 5) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 6) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 7) = VOLUME_BAR;
			  }
		else if (volume_level <= 151 && volume_level > 136){ // 9 bars
			  *(vol_line2 + Volume_Offset) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 1) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 2) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 3) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 4) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 5) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 6) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 7) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 8) = VOLUME_BAR;
			  }
	    else if (volume_level <= 166 && volume_level > 151){ // 10 bars
			  *(vol_line2 + Volume_Offset) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 1) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 2) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 3) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 4) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 5) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 6) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 7) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 8) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 9) = VOLUME_BAR;
			  }
		else if (volume_level <= 181 && volume_level > 166){ // 11 bars
			  *(vol_line2 + Volume_Offset) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 1) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 2) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 3) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 4) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 5) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 6) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 7) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 8) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 9) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 10) = VOLUME_BAR;
			  }
		else if (volume_level <= 196 && volume_level > 181){ // 12 bars
			  *(vol_line2 + Volume_Offset) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 1) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 2) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 3) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 4) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 5) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 6) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 7) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 8) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 9) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 10) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 11) = VOLUME_BAR;
			  }
		else if (volume_level <= 211 && volume_level > 196){ // 13 bars
			  *(vol_line2 + Volume_Offset) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 1) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 2) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 3) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 4) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 5) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 6) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 7) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 8) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 9) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 10) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 11) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 12) = VOLUME_BAR;
			  }
		else if (volume_level <= 226 && volume_level > 211){ // 14 bars
			  *(vol_line2 + Volume_Offset) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 1) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 2) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 3) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 4) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 5) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 6) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 7) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 8) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 9) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 10) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 11) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 12) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 13) = VOLUME_BAR;
			  }
		else if (volume_level <= 241 && volume_level > 226){ // 15 bars
			  *(vol_line2 + Volume_Offset) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 1) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 2) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 3) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 4) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 5) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 6) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 7) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 8) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 9) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 10) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 11) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 12) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 13) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 14) = VOLUME_BAR;
			  }
		else if (volume_level <= 255 && volume_level > 241){ // 16 bars
			  *(vol_line2 + Volume_Offset) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 1) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 2) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 3) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 4) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 5) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 6) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 7) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 8) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 9) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 10) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 11) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 12) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 13) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 14) = VOLUME_BAR;
			  *(vol_line2 + Volume_Offset + 15) = VOLUME_BAR;
			  }
		}
	if (display == 1){
	   OPTREX_lcd_display(line1,line2);
	   display = 0;					// lcd has been refreshed
	   screen = 0;
	   }
	else if (display == 2){
	   OPTREX_lcd_display(vol_line1, vol_line2);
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
	
/*************************************************************/
/*	This is section is for Dolby specific subroutines    */
/*************************************************************/
void Display_Mode_Change(void)
{
	if (encoder_action2 == 1){
		if (display_mode == NO_OF_WINDOWS)
		 display_mode = 0;
        else
	     display_mode++;
		 }
	 else if (encoder_action2 == 2){
	 	if (display_mode == 0)
		 display_mode = NO_OF_WINDOWS;
        else
	     display_mode--;
		 }
	
	encoder_action2 = 0;			 // acknowledged data
	
	switch(display_mode){
		case 0:
		 	 update_lcd = YES;
			 break;
		case 1:
			 update_lcd2 = YES;
			 break;
		case 2:
			 update_lcd3 = YES;
			 break;
		case 3:
			 update_lcd4 = YES;
			 break;	 
		case 4:
		 	 update_lcd5 = YES;
			 break;
		case 5:
			 update_lcd6 = YES;
			 break;
		case 6:
			 update_lcd7 = YES;
			 break;
		case 7:
			 update_lcd8 = YES;
			 break;	
		case 8:
			 update_lcd9 = YES;
			 break;	
		case 9:
			 update_lcd10 = YES;
			 break;	
		case 10:
			 update_lcd11 = YES;
			 break;
		default:
			 update_lcd12 = YES;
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
/**** THIS IS THE END OF THE DOLBY SPECIFIC SUBROUTINES ******/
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
			PROCESS_SHAFT_ENCODER1(shaft_encoder1);  //this routine processes the shaft encoder data
			PROCESS_SHAFT_ENCODER2_LARGE(shaft_encoder2); //this routine processes the shaft encoder data
			PROCESS_SHAFT_ENCODER2_FINE(shaft_encoder2); //this routine processes the shaft encoder data
			
			
			WDR();
			
			SPI_translation();						//this routine translates the data for the SPI
			Metadata_translation();					//this routine translates the metadata
			//Display_Mode_Change();
			
			// ams4 code //
			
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