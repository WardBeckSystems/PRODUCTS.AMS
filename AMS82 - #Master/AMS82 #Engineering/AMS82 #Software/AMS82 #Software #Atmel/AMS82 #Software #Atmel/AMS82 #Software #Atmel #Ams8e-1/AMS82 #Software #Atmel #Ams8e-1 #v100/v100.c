//The clock is 4.9152 MHz and the 2 UARTS.
//This is written in C language.

//Ams8E-1 Prototype
//October 15, 2004

//////////////////////////////////////////////////////////////////
// 		The error flags are as follows			   	 			//
//				  			   					   	 			//
//  ERROR1 - N/A								   	 			//
//  ERROR2 - 0 - indicates that 0xA0 was not received therefore //
//		         invalid data. 		 	 	 		  			//
//  ERROR3 - 0 - indicates that the sample count difference		//
//		   	   	 between audio1 and audio2 > DIFFERENCE_MAX.	//
//	ERROR4 - 0 - indicates that the sample count difference  	//
//		   	   	 between audio3 and audio4 > DIFFERENCE_MAX.	//
//  ERROR5 - 0 - not implemented   		   	 					//
//	ERROR6 - 0 - not implemented							  	//
//				 		 				   	 					//
//  If CD = 0, ERROR3 and ERROR4 will be 0 as CD overrides 		//
//	these errors whom must be reset upon CD = 1.		   		//
//		  		 	 	  	 	   		   	 					//
//  All error flags are debounced to avoid constant resetting.	//
//////////////////////////////////////////////////////////////////


#include <iom128v.h>	//The ATMEGA128 header file supplied by ICC AVR
#include <macros.h>		//The Asm-to-C header file for common functions such as NOP, WDR etc.

/*******************************************************************/
/*	These are declarations of Constants 			   			   */
/*******************************************************************/

/* How many different windows minus 1*/
#define NO_OF_WINDOWS		 11
#define RECEIVE_BUFFER		 136

#define ALTERA_BUFFER		 80
#define UART_RECEIVE_BUFFER	 128
#define UART_TRANSMIT_BUFFER 32
#define RX_BUFFER 			 12

/* Constants */

#define BIT_COUNTER  	8
#define LOCK_COUNTER 	200
#define YES				1
#define NO 				0
#define LEFT			0
#define RIGHT			1
#define ADD				1
#define DELETE			0

#define Transmit_Counter	  550

/* Altera Constants */

#define ALIGNED_DATA0			   chV
#define ALIGNED_DATA1			   NO1
#define ALIGNED_DATA2			   NO0
#define ALIGNED_DATA3			   NO0

#define ALIGNED_DATA			   0xA0
#define ALIGNMENT_MASK			   0xF0
#define RESET_MASK				   0xF0

#define ALTERA_FSYNCH_LOW   PORTC &= ~0x80	 	  
#define ALTERA_FSYNCH_HIGH  PORTC |= 0x80		 
#define ALTERA_CLOCK_LOW    PORTC &= ~0x40	 	  
#define ALTERA_CLOCK_HIGH   PORTC |= 0x40		 
#define ALTERA_WRITE_LOW	PORTC &= ~0x20
#define ALTERA_WRITE_HIGH   PORTC |= 0x20
#define DATA_READ			PINC & 0x10

/* the mask for audio inputs */

#define PCM_MASK				   0x40
#define IEC61937_MASK			   0x20
#define CS8416_AUDIO_TYPE_MASK	   0xF0
#define INPUT1_MASK				   0x01
#define INPUT2_MASK				   0x02
#define INPUT3_MASK				   0x04
#define INPUT4_MASK				   0x08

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
#define POUND						0x23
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
#define INTERNAL					0

#define	NO_LOCK						0
#define PCM							1
#define DOLBYDIGITAL				2
#define DOLBYE						3
#define LOCKED						1

#define CONFIGURATION				0
#define PROGRAM1					1
#define PROGRAM2					2
#define PROGRAM3					3
#define PROGRAM4					4
#define PROGRAM5					5
#define PROGRAM6					6
#define PROGRAM7					7
#define PROGRAM8					8

#define RMCK5						0x04
#define RMCK6						0x05

/*******************************************************************/
/*	These are declarations 		 								   */		   	   				   
/*******************************************************************/

/* variable declarations */

unsigned char Aformat, Astatus, Adata, lock_status=0;
unsigned int lock_counter=0;
unsigned char dialnorm, dialnorm1, dialnorm2, dialnorm3, dialnorm4, dialnorm5, dialnorm6, dialnorm7, dialnorm8;
unsigned char configuration, Dflags, Dformat, Dstatus, Dvideo;
unsigned char input = NO1, input_type = AES75, volume;

unsigned char information_refresh = NO, data_available0 = NO, transmit_counter0;
unsigned char uart_received0 = 0;
unsigned char uart_rx_buffer0[UART_RECEIVE_BUFFER];//, uart_tx_buffer0[UART_TRANSMIT_BUFFER];
unsigned char uart_rx_index0 = UART_RECEIVE_BUFFER, uart_tx_index0 = 0;
unsigned char uart_tx_data0, uart_rx_data0;
unsigned char tx_send_data0 = 0, rx_index0 = UART_TRANSMIT_BUFFER, rx_index_temp0 = 0;
unsigned char uart_sort_data0 = 0, uart_new_data_sorted0 = 0;
unsigned char uart_received_POUND0 = NO, uart_received_DOLLAR0 = NO;
unsigned char translate_index0 = 0, POUND_index = 0, DOLLAR_index = 0;
unsigned char rx_buffer[12], uart_byte0 = 0, uart_byte0_next = 0;
 
unsigned char mode1 = 0, mode2 = 0, ProgramNumber = NO1;
unsigned char reference = INTERNAL;
unsigned char speaker_mute = NO, volume_level = 15;
unsigned char audio_monitor = 0;
unsigned char volume1, volume2, volume3, volume4, volume5;

/* Altera variables */

//unsigned char ALTERA1, ALTERA2, ALTERA3, ALTERA4, ALTERA5, ALTERA6;
//unsigned char DIP_SWITCH=0, AUDIO_INFORMATION=0, RESET_VECTOR;
//unsigned char ERROR_CHECK3=1, ERROR_CHECK4=1, ERROR_CHECK5=1, ERROR_CHECK6=1;
//unsigned char ERROR1=1, ERROR2=1, ERROR3=1, ERROR4=1, ERROR5=1, ERROR6=1;
//unsigned char RESET1=0, RESET2=0, RESET3=0, RESET4=0;
unsigned char error0 = 1;
unsigned char ALTERA_BUFFER_out[ALTERA_BUFFER], ALTERA_BUFFER_in[ALTERA_BUFFER];
unsigned char altera_aes4_input = 0x03;
unsigned char altera_aes3_input_MSB = 0x00;
unsigned char altera_aes3_input_LSB = 0x02;
unsigned char altera_aes2_input = 0x01;
unsigned char altera_aes1_input = 0x00;
unsigned char altera_audio_input = 0x00;
unsigned char altera_reference_input = RMCK6;

// SPI and Metadata Declarations

unsigned char SPI_data_buffer[RECEIVE_BUFFER];

unsigned char RAW_bitstream_format1 = 1, RAW_bitstream_format = 1; // start in PCM mode originally, if there is no metadata
unsigned char RAW_dolby_frame_rate1, RAW_dolby_frame_rate;
unsigned char RAW_dolby_digital_data_rate1, RAW_dolby_digital_data_rate;
unsigned char RAW_program_configuration1, RAW_program_configuration;
unsigned char RAW_DD_program_configuration, RAW_DD_program_configuration1;
unsigned char RAW_LFE_configuration, RAW_LFE_configuration1;
unsigned char RAW_DD_dialogue_normalization, RAW_DD_dialogue_normalization1;
unsigned char RAW_DD_dialogue_normalization2;
unsigned char RAW_DD_dialogue_normalization3;
unsigned char RAW_DD_dialogue_normalization4;
unsigned char RAW_DD_dialogue_normalization5;
unsigned char RAW_DD_dialogue_normalization6;
unsigned char RAW_DD_dialogue_normalization7;
unsigned char RAW_DD_dialogue_normalization8;
/*unsigned char RAW_DD_mix_level, RAW_DD_mix_level1;
unsigned char RAW_dolby_bitstream_mode, RAW_dolby_bitstream_mode1;
unsigned char RAW_room_type, RAW_room_type1;
unsigned char RAW_DC_filter, RAW_DC_filter1;
unsigned char RAW_lowpass_filter, RAW_lowpass_filter1;
unsigned char RAW_LFE_lowpass_filter, RAW_LFE_lowpass_filter1;
unsigned char RAW_surround_3db_attenuation, RAW_surround_3db_attenuation1;
unsigned char RAW_surround_90_phase, RAW_surround_90_phase1;
unsigned char RAW_Dolby_original_bitstream, RAW_Dolby_original_bitstream1;
unsigned char RAW_Dolby_copyright, RAW_Dolby_copyright1;*/

unsigned char update_bitstream_format = YES;
unsigned char update_dolby_frame_rate = YES;
unsigned char update_program_configuration = YES;
unsigned char update_dolby_digital_data_rate = YES;   
unsigned char update_DD_program_configuration = YES;
unsigned char update_LFE_configuration = YES;
unsigned char update_dialogue_normalization1 = YES;
unsigned char update_dialogue_normalization2 = YES;
unsigned char update_dialogue_normalization3 = YES;
unsigned char update_dialogue_normalization4 = YES;
unsigned char update_dialogue_normalization5 = YES;
unsigned char update_dialogue_normalization6 = YES;
unsigned char update_dialogue_normalization7 = YES;
unsigned char update_dialogue_normalization8 = YES;
/*unsigned char update_mix_level = YES;
unsigned char update_bitstream_mode = YES;
unsigned char update_room_type = YES;
unsigned char update_DC_filter = YES;
unsigned char update_lowpass_filter = YES;
unsigned char update_LFE_lowpass_filter = YES;
unsigned char update_surround_3db_attenuation = YES;
unsigned char update_surround_90_phase = YES;
unsigned char update_original_bitstream = YES;
unsigned char update_copyright = YES;*/

unsigned char frame_sync, frame_sync1, frame_sync2, buffer_full, receive_in;

// Application Specific Declarations


/*******************************************************************/
/*	These are declarations of the Subroutines 		 			   */
/*	going to be used in the AMS8				   				   */
/*******************************************************************/

void port_init(void);
void initialization(void);
void watchdog_init(void);
void init_CS8416(void);
void init_DOLBY_CAT552(void);
void wait_ms(int time);
void wait_us(int time);
void uart0_init(void);
void spi_init(void);

/* CS8416 function declarations */

void CS8416_write_ALL(unsigned char address, unsigned char data);  //this routine writes data to the audio receiver
void CS8416_write_1(unsigned char address, unsigned char data);  //this routine writes data to the audio receiver
void CS8416_write_2(unsigned char address, unsigned char data);  //this routine writes data to the audio receiver
void CS8416_write_3(unsigned char address, unsigned char data);  //this routine writes data to the audio receiver
void CS8416_write_4(unsigned char address, unsigned char data);  //this routine writes data to the audio receiver
void CS8416_write_5(unsigned char address, unsigned char data);  //this routine writes data to the audio receiver
unsigned char CS8416_read1(unsigned char address); // this routine reads data from the audio receiver
unsigned char CS8416_read2(unsigned char address); // this routine reads data from the audio receiver
unsigned char CS8416_read3(unsigned char address); // this routine reads data from the audio receiver
unsigned char CS8416_read4(unsigned char address); // this routine reads data from the audio receiver
unsigned char CS8416_read5(unsigned char address); // this routine reads data from the audio receiver
void CS8416_write_data(unsigned char data_out);		  // this routine is within CS8416_write-does actual bit manipulation
unsigned char CS8416_read_data(void);					  // this routine is within CS8416_read-does actual bit manipulation
void RESET_CS8416(void);		  				  // this routine resets the CS8416 when it reacquires lock
unsigned char CS8416_READ_LOCK_ALL(void);			  // this routine processes all the CS8416 reads
unsigned char CS8416_READ_AUDIO_ALL(void);			  // this routine processes all the CS8416 reads
void TRANSLATE_AUDIO_INPUT_TYPE(void);


/* Dolby Cat No. 552 declarations */

unsigned char DOLBY_CAT552_read(void);			  // this routine reads the status from the DOLBY card
unsigned char Dolby_error(unsigned char data);		// this routine translates the Dolby error

// SHARC Functions 

void init_SHARC(void);			   					// this routine takes the SHARC out of reset
void RESET_SHARC(void);								// this routine resets the SHARC for x ms.

// these are the subroutines pertaining to the ALTERA

void altera_init(void);
void ALTERA_IN_RESET(void);
void ALTERA_IN_NORMAL_OPERATION(void);
void CD_NOT_DETECTED_ALTERA_IN_RESET(void);
void CD_DETECTED_ALTERA_IN_NORMAL_OPERATION(void);
void CONFIGURE_ALTERA(void);
void ALTERA_read_write(void);
void LOAD_ALTERA(void);
unsigned char ALTERA_read_write_data(unsigned char data_out);
void TRANSLATE_RESET_VECTOR(unsigned char error1, unsigned char error2, unsigned char error3, unsigned char error4);
unsigned char PROCESS_RESET_VECTOR(unsigned char data1, unsigned char mask);
void RESET_VECTOR_init(void);
void ALTERA_SORT(void);

// these are the subroutines pertaining to Metadata translation

void SPI_translation(void);
void Metadata_translation(void);
void Dolby_Frame_Rate_Conversion(void);
void Dolby_Bitstream_Format_Conversion(void);
void BLANK_DISPLAY(void);
void Dolby_Program_Configuration_Conversion(void);
void Dolby_Digital_Data_Rate_Conversion(void);
void Dolby_Digital_Program_Configuration_Conversion(void);
void Dolby_Dialogue_Normalization_Conversion1(void);
void Dolby_Dialogue_Normalization_Conversion2(void);
void Dolby_Dialogue_Normalization_Conversion3(void);
void Dolby_Dialogue_Normalization_Conversion4(void);
void Dolby_Dialogue_Normalization_Conversion5(void);
void Dolby_Dialogue_Normalization_Conversion6(void);
void Dolby_Dialogue_Normalization_Conversion7(void);
void Dolby_Dialogue_Normalization_Conversion8(void);

/*void Dolby_MixLevel_Conversion(void);
void Dolby_Bitstream_Mode_Conversion(void);
void Dolby_Room_Type_Conversion(void);
void Dolby_DC_Filter_Conversion(void);
void Dolby_Lowpass_Filter_Conversion(void);
void Dolby_LFE_Lowpass_Filter_Conversion(void);
void Dolby_Surround_3db_Attenuation_Conversion(void);
void Dolby_Surround_90_Phase_Conversion(void);
void Dolby_Original_Bitstream_Conversion(void);
void Dolby_Copyright_Conversion(void);*/

// these are the subroutines pertaining to the UART

void uart0_init(void);
void UART0_setup(void);
void UART0_transmit_counter(void);
void UART0_transmit(unsigned char data);
void UART0_translate(unsigned char *data_buffer);
unsigned char UART0_receive(void);
void UART0_flush(void);
void UART0_receive_buffer(unsigned char data);

void uart1_init(void);
void UART1_transmit(unsigned char data);
unsigned char UART1_receive(void);

unsigned char INVERT_DATA(unsigned char data);
unsigned char ISOLATE_INPUT_STATUS(unsigned char data);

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
/**************************************************************/
//call this routine to initialise all peripherals
void initialization(void)
{
 //stop errant interrupts until set up

 CLI(); 	   			  //disable all interrupts
 XDIV  = 0x00; 			  //xtal divider
 XMCRA = 0x00; 			  //external memory
 port_init();
 spi_init();
 watchdog_init();
 uart0_init();
 uart1_init();
 
 MCUCR = 0x00;
 MCUCSR = 0x00;	 		  //JTAG enabled
 EICRA = 0x00; 	 		  //extended ext ints
 EICRB = 0x00; 			  //extended ext ints
 EIMSK = 0x00;
 TIMSK = 0x00; 			  //timer interrupt sources
 ETIMSK = 0x00; 		  //extended timer interrupt sources
 SEI();   				  //re-enable interrupts

 //all peripherals are now initialised
}
/*********************************************************************/
// in the data direction registers 1 = output, 0 = input

void port_init(void)
{
 PORTA = 0xFF;
 DDRA  = 0xF0;
 PORTB = 0xF4;
 DDRB  = 0xFB;
 PORTC = 0xBF; //m103 output only
 DDRC  = 0xEF;
 PORTD = 0xFF;
 DDRD  = 0xBF;
 PORTE = 0xAF;
 DDRE  = 0x47;
 PORTF = 0xFF;
 DDRF  = 0xFC;
 PORTG = 0x1B;
 DDRG  = 0xFF;
 
}
/******************************************************************/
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
 UCSR0B = 0x00; 	 //disable while setting baud rate
 UCSR0A = 0x00;
 UCSR0C = 0x06;
 UBRR0L = 0x1F; 	 //set baud rate lo
 UBRR0H = 0x00; 	 //set baud rate hi
 UCSR0B = 0x18;

 PORTF |= 0x08; 	 //set U10 to be TX
 PORTF &= ~0x04; 	 //set U8 to be RX
 
}
/***************************************************************/
//UART0 initialisation
// desired baud rate: 9600
// actual: baud rate:9600 (0.0%)
// char size: 8 bit
// parity: Disabled

void uart1_init(void)
{
 UCSR1B = 0x00; 	 //disable while setting baud rate
 UCSR1A = 0x00;
 UCSR1C = 0x06;
 UBRR1L = 0x1F; 	 //set baud rate lo
 UBRR1H = 0x00; 	 //set baud rate hi
 UCSR1B = 0x18;

 PORTD |= 0x20; 	 //set U10 to be TX
 PORTD &= ~0x10; 	 //set U8 to be RX
 
}

/*************************************************************/
/* 			This section is for the UART					 */
/*************************************************************/
void UART0_setup(void)
{
 NOP();
}
/***************************************************************/
void UART0_transmit_counter(void)
{
 //if (data_available0 == YES){
 	if (transmit_counter0 != Transmit_Counter)
	   transmit_counter0++;
	else{
	   transmit_counter0 = 0;	   //start the transmit counter
	   switch(uart_byte0){
	   	  case 2:		  	// E command transmission
		  	    if (uart_tx_data0 == 0){
			   	  UART0_transmit(POUND);
				  //com_counter0 = 0;
				  }
			   else if (uart_tx_data0 == 1){
			   	  UART0_transmit(chA);
				  //com_counter0 = 0;
				  }
			   else if (uart_tx_data0 == 2){
			   	  UART0_transmit(Dformat);
				  //com_counter0 = 0;
				  }
			   else if (uart_tx_data0 == 3){
			   	  UART0_transmit(chB);
				  //com_counter0 = 0;
				  }
			   else if (uart_tx_data0 == 4){
			   	  UART0_transmit(configuration);
				  //com_counter0 = 0;
				  }
			   else if (uart_tx_data0 == 5){
			   	  UART0_transmit(chC);	  
				  //com_counter0 = 0;
				  }
			   else if (uart_tx_data0 == 6){
			   	  UART0_transmit(ProgramNumber);
				  //com_counter0 = 0;
				  }
			   else if (uart_tx_data0 == 7){
			   	  UART0_transmit(dialnorm);
				  //com_counter0 = 0;
				  }
			   else if (uart_tx_data0 == 8){
			   	  UART0_transmit(DOLLAR);
				  //com_counter0 = 0;
				  }
			   else if (uart_tx_data0 == 9){
			   	  uart_tx_data0 = 0;
				  //com_counter0 = 0;
				  uart_byte0 = uart_byte0_next;
				  }
			   break;
			default:			// should never get here
		   	   if (uart_tx_data0 == 0){
			   	  UART0_transmit(POUND);
				  //com_counter0 = 0;
				  }
			   else if (uart_tx_data0 == 1){
			   	  UART0_transmit(chA);
				  //com_counter0 = 0;
				  }
			   else if (uart_tx_data0 == 2){
			   	  UART0_transmit(Dformat);
				  //com_counter0 = 0;
				  }
			   else if (uart_tx_data0 == 3){
			   	  UART0_transmit(chB);
				  //com_counter0 = 0;
				  }
			   else if (uart_tx_data0 == 4){
			   	  UART0_transmit(configuration);
				  //com_counter0 = 0;
				  }
			   else if (uart_tx_data0 == 5){
			   	  UART0_transmit(chC);	  
				  //com_counter0 = 0;
				  }
			   else if (uart_tx_data0 == 6){
			   	  UART0_transmit(ProgramNumber);
				  //com_counter0 = 0;
				  }
			   else if (uart_tx_data0 == 7){
			   	  UART0_transmit(dialnorm);
				  //com_counter0 = 0;
				  }
			   else if (uart_tx_data0 == 8){
			   	  UART0_transmit(DOLLAR);
				  //com_counter0 = 0;
				  }
			   else if (uart_tx_data0 == 9){
			   	  uart_tx_data0 = 0;
				  //com_counter0 = 0;
				  uart_byte0 = uart_byte0_next;
				  }
			   }
	//   }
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
	uart_tx_data0++;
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
  unsigned char i = 0;
  
  if ((uart_new_data_sorted0 != 0) && (uart_sort_data0 == NO)){
 	uart_new_data_sorted0--;
	if ((uart_received_POUND0 == NO) && (*(data_buffer + translate_index0) == POUND)){
		//POUND_index = data_buffer + translate_index0;	   // hold index for sorting purposes
		uart_received_POUND0 = YES;
		rx_index_temp0 = 0;
		rx_buffer[7] = 0;  	   // erase content in rx_buffer in case of small data packet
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
  
  	 // if dollar and pound has been received then begin to process data
  	 if ((uart_received_POUND0 == YES) && (uart_received_DOLLAR0 == YES)){

	 /************************************************************/
	 	// check if general response A, B, C, E, F, G or A, B, C
		// check if A command reception
  		if ((rx_buffer[0] == chA) && (index2 == 0)){
		  	 index2++;
			 }
        // check if B command reception
  	    if ((rx_buffer[1] == chB) && (index2 == 1)){
		  	 index2++;
			 }
        
		// check if C command reception
  	    if ((rx_buffer[2] == chC) && (index2 == 2)){
		  	 index2++;
			 }
        
		if ((rx_buffer[2] == chC) && (index2 == 3)){
			 index2++;
			 ProgramNumber = rx_buffer[3];
			 }		
		
		if ((rx_buffer[2] == chC) && (index2 == 4) && (rx_buffer[7] != chF)){
		  	 uart_sort_data0 = NO;
			 index2 = 0;
			 while (i < RX_BUFFER){
			 	   rx_buffer[i] = 0;
				   i++;
				   }
			 }
			 
		// check if E command reception
  	    if ((rx_buffer[4] == chE) && (index2 == 4)){
		  	 index2++;
			 }
    
	    if ((rx_buffer[4] == chE) && (index2 == 5)){
		  	 index2++;
			 input_type = rx_buffer[5];
			 }
  	    if ((rx_buffer[4] == chE) && (index2 == 6)){
			 index2++;
			 input = rx_buffer[6];
			 }
        
		// check if F command reception
  	    if ((rx_buffer[7] == chF) && (index2 == 7)){
		  	 index2++;
			 }
  	    if ((rx_buffer[7] == chF) && (index2 == 8)){
			 index2++;
			 volume_level = rx_buffer[8];
			 }
		
		// check if G command reception
		if ((rx_buffer[9] == chG) && (index2 == 9)){
			 index2++;
			 }
		if ((rx_buffer[9] == chG) && (index2 == 10)){
		  	 uart_sort_data0 = NO;
			 index2 = 0;
			 audio_monitor = rx_buffer[10];
			 
			 while (i < RX_BUFFER){
			 	   rx_buffer[i] = 0;
				   i++;
				   }
			 }
		
			 
	/***********************************************************/
	    // check if F command reception
  	    if ((rx_buffer[0] == chF) && (index2 == 0)){
		  	index2++;
			 }
        if ((rx_buffer[0] == chF) && (index2 == 1)){
		  	 index2++;
			 volume_level = rx_buffer[1];
			 }
  	    if ((rx_buffer[0] == chF) && (index2 == 2)){
			 uart_sort_data0 = NO;
			 index2 = 0;
			 
			 while (i < RX_BUFFER){
			 	   rx_buffer[i] = 0;
				   i++;
				   }
			 }
	/**********************************************************/
	    // check for I command reception
        if ((rx_buffer[1] == chI) && (index2 == 1)){
		  	 index2++;
			 }
        if ((rx_buffer[1] == chI) && (index2 == 2)){
			 index2++;
			 reference = rx_buffer[2] - 0x30;
			 }	
        if ((rx_buffer[1] == chI) && (index2 == 3)){
		  	 uart_sort_data0 = NO;
			 index2 = 0;
			 while (i < RX_BUFFER){
			 	   rx_buffer[i] = 0;
				   i++;
				   }
			 }
	    else{
		 uart_received_POUND0 = NO;
		 uart_received_DOLLAR0 = NO;
		 uart_sort_data0 = NO;
		 }
	   }
	 else if (uart_received_POUND0 != YES){
	   uart_received_POUND0 = NO;
	   uart_received_DOLLAR0 = NO;
	   uart_sort_data0 = NO;
	   }
  }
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
/******************************************************************/
void init_SHARC(void)
{
 PORTE |= 0x40;		 // take the SHARC out of reset
}

/*****************************************************************/
void RESET_SHARC(void)
{
 PORTE &= ~0x40;	  // reset the SHARC
 wait_ms(10);
 PORTE |= 0x40;		  // take the SHARC out of reset
}
/*****************************************************************/
// call this routine to initialise the audio receiver
void init_CS8416(void)
{
 PORTG |= 0x04;		  // take CS8416 out of reset
 
 CS8416_write_ALL(0x00,0x00); // send to address 0
 CS8416_write_ALL(0x01,0x14); // send to address 1
 CS8416_write_ALL(0x04,0x80); // send to address 4
 CS8416_write_ALL(0x05,0x85); // send to address 5
 CS8416_write_ALL(0x06,0x10); // send to address 6
}
/*****************************************************************/
// call this routine to write to the audio reciever
void CS8416_write_ALL(unsigned char address, unsigned char data)
{
 unsigned char header;
 
 PORTA &= ~0xF0;	 	  // CS low 
 PORTD &= ~0x80;	 	  // CS low 
 
 header = 0x20;	 	  	// this 0010 000(0) for write
 CS8416_write_data(header);	
 CS8416_write_data(address);
 CS8416_write_data(data);

 PORTA |= 0xF0;		 	// CS high
 PORTD |= 0x80;		 	// CS high
}
/*****************************************************************/
// call this routine to write to the audio reciever
void CS8416_write1(unsigned char address, unsigned char data)
{
 unsigned char header;
 
 PORTA &= ~0x10;	 	  // CS low 
 header = 0x20;	 	  	// this 0010 000(0) for write
 CS8416_write_data(header);	
 CS8416_write_data(address);
 CS8416_write_data(data);
 PORTA |= 0x10;		 	// CS high
}
/*****************************************************************/
// call this routine to write to the audio reciever
void CS8416_write2(unsigned char address, unsigned char data)
{
 unsigned char header;
 
 PORTA &= ~0x20;	 	  // CS low 
 header = 0x20;	 	  	// this 0010 000(0) for write
 CS8416_write_data(header);	
 CS8416_write_data(address);
 CS8416_write_data(data);
 PORTA |= 0x20;		 	// CS high
}
/*****************************************************************/
// call this routine to write to the audio reciever
void CS8416_write3(unsigned char address, unsigned char data)
{
 unsigned char header;
 
 PORTA &= ~0x40;	 	  // CS low 
 header = 0x20;	 	  	// this 0010 000(0) for write
 CS8416_write_data(header);	
 CS8416_write_data(address);
 CS8416_write_data(data);
 PORTA |= 0x40;		 	// CS high
}
/*****************************************************************/
// call this routine to write to the audio reciever
void CS8416_write4(unsigned char address, unsigned char data)
{
 unsigned char header;
 
 PORTA &= ~0x80;	 	  // CS low 
 header = 0x20;	 	  	// this 0010 000(0) for write
 CS8416_write_data(header);	
 CS8416_write_data(address);
 CS8416_write_data(data);
 PORTA |= 0x80;		 	// CS high
}
/*****************************************************************/
// call this routine to write to the audio reciever
void CS8416_write5(unsigned char address, unsigned char data)
{
 unsigned char header;
 
 PORTD &= ~0x80;	 	  // CS low 
 header = 0x20;	 	  	// this 0010 000(0) for write
 CS8416_write_data(header);	
 CS8416_write_data(address);
 CS8416_write_data(data);
 PORTD |= 0x80;		 	// CS high
}
/*****************************************************************/
// call this routine to write data  
void CS8416_write_data(unsigned char data_out)
{
 unsigned char i;
 
 PORTD &= ~0x02;		  // have clock low
 for (i=0;i<BIT_COUNTER;i++)
 {
  if ((data_out & 0x80) == 0) 
  	 PORTD &= ~0x01;	  	   // send 0 for data
  else
  	 PORTD |= 0x01;	   		   // send 1 for data
  
  data_out = data_out << 1;	 // left shift 1 place

  PORTD |= 0x02;  	  	 	 // clock high
  PORTD &= ~0x02; 		 	// clock low
 }
}
/******************************************************************/
 // call this routine to read the audio reciever
unsigned char CS8416_read1(unsigned char address)
{
 unsigned char header;
 unsigned char data;
 
 PORTA &= ~0x10;	 	  // CS low 
 header = 0x20;	 	  	// this 0010 000(0) for write
 CS8416_write_data(header);	
 CS8416_write_data(address);
 PORTA |= 0x10;		 	// CS high
 
 PORTA &= ~0x10;	 	  // CS low 
 header = 0x21;		 	// this 0010 000(1) for read
 CS8416_write_data(header);
 data = CS8416_read_data();
 PORTA |= 0x10;		 	// CS high
 
 return data;
}
/******************************************************************/
 // call this routine to read the audio reciever
unsigned char CS8416_read2(unsigned char address)
{
 unsigned char header;
 unsigned char data;
 
 PORTA &= ~0x20;	 	  // CS low 
 header = 0x20;	 	  	// this 0010 000(0) for write
 CS8416_write_data(header);	
 CS8416_write_data(address);
 PORTA |= 0x20;		 	// CS high
 
 PORTA &= ~0x20;	 	  // CS low 
 header = 0x21;		 	// this 0010 000(1) for read
 CS8416_write_data(header);
 data = CS8416_read_data();
 PORTA |= 0x20;		 	// CS high
 
 return data;
}
/******************************************************************/
 // call this routine to read the audio reciever
unsigned char CS8416_read3(unsigned char address)
{
 unsigned char header;
 unsigned char data;
 
 PORTA &= ~0x40;	 	  // CS low 
 header = 0x20;	 	  	// this 0010 000(0) for write
 CS8416_write_data(header);	
 CS8416_write_data(address);
 PORTA |= 0x40;		 	// CS high
 
 PORTA &= ~0x40;	 	  // CS low 
 header = 0x21;		 	// this 0010 000(1) for read
 CS8416_write_data(header);
 data = CS8416_read_data();
 PORTA |= 0x40;		 	// CS high
 
 return data;
}
/******************************************************************/
 // call this routine to read the audio reciever
unsigned char CS8416_read4(unsigned char address)
{
 unsigned char header;
 unsigned char data;
 
 PORTA &= ~0x80;	 	  // CS low 
 header = 0x20;	 	  	// this 0010 000(0) for write
 CS8416_write_data(header);	
 CS8416_write_data(address);
 PORTA |= 0x80;		 	// CS high
 
 PORTA &= ~0x80;	 	  // CS low 
 header = 0x21;		 	// this 0010 000(1) for read
 CS8416_write_data(header);
 data = CS8416_read_data();
 PORTA |= 0x80;		 	// CS high
 
 return data;
}
/******************************************************************/
 // call this routine to read the audio reciever
unsigned char CS8416_read5(unsigned char address)
{
 unsigned char header;
 unsigned char data;
 
 PORTD &= ~0x80;	 	  // CS low 
 header = 0x20;	 	  	// this 0010 000(0) for write
 CS8416_write_data(header);	
 CS8416_write_data(address);
 PORTD |= 0x80;		 	// CS high
 
 PORTD &= ~0x80;	 	  // CS low 
 header = 0x21;		 	// this 0010 000(1) for read
 CS8416_write_data(header);
 data = CS8416_read_data();
 PORTD |= 0x80;		 	// CS high
 
 return data;
}
/*****************************************************************/
// call this routine to write data  
unsigned char CS8416_read_data(void)
{
 unsigned char i,data_in;

 PORTD &= ~0x02;		  // have clock low
 data_in = 0;			  // reset the data register
 
 for (i=0;i<BIT_COUNTER;i++)
 {
 
  data_in = data_in << 1;	 // left shift 1 place

  if ((PIND & 0x40) == 0) 
  	 data_in &= ~0x01;	  // read 0 for data
  else
  	 data_in |= 0x01;	  // read 1 for data
  
  PORTD |= 0x02;  // clock high
  PORTD &= ~0x02; // clock low
 }
 return data_in;
}
/*****************************************************************/
void RESET_CS8416(void)
{
 if ((Astatus == 0) && lock_status != LOCKED){ 
    //system is not locked and was previously not locked
    lock_status = NO_LOCK;	  	  // system is not locked
	if (lock_counter <= (3*LOCK_COUNTER))  //increment counter, the value that is important is that it is greater than LOCK_COUNTER
	   lock_counter++;			  // increment counter
	}
 
 else if ((Astatus == 0) && lock_status == LOCKED){ 
    //system is not locked and was previously locked
    lock_status = NO_LOCK;	  	  // system is not locked
	}
 
 else if ((Astatus != 0) && lock_status != LOCKED && lock_counter >= LOCK_COUNTER){ 
 	//system is locked and was previously not locked
    CS8416_write_ALL(0x04,0x00); // stop operation of CS8416 RUN=0 
 	wait_ms(500);
	CS8416_write_ALL(0x04,0x80); // normal operation of CS8416 RUN=1
 	
	PORTE &= ~0x04;		 		 // reset the DOLBY card (RST)
 	wait_us(500);
	lock_status = LOCKED;	  	 //system is locked
	lock_counter = 0;	  		 //restart counter
	PORTE |= 0x04;		 		 // take the DOLBY card out of reset (RST)

	//reset METADATA buffer
	frame_sync = NO;	 
	buffer_full = NO;	 
 	}

  else { 
  	//system is locked and was already locked
  	PORTE |= 0x10;		  		// take CS8416 out of reset
	lock_status = LOCKED;	  	// system is locked
	lock_counter = 0;	  		//restart counter
	}	
}
/*****************************************************************/
unsigned char CS8416_READ_LOCK_ALL(void)
{
 unsigned char status=0;
 unsigned char i=0;
 
 i = CS8416_read1(0x0C);	   		// read the lock bit
 if (i == 0)
 	status &= ~0x01;				// signal is locked
 else
 	status |= 0x01;					// signal is not locked

 i = CS8416_read2(0x0C);	   		// read the lock bit
 if (i == 0)
 	status &= ~0x02;				// signal is locked
 else
 	status |= 0x02;					// signal is not locked
	
 i = CS8416_read3(0x0C);	   		// read the lock bit
 if (i == 0)
 	status &= ~0x04;				// signal is locked
 else
 	status |= 0x04;					// signal is not locked
	
 i = CS8416_read4(0x0C);	   		// read the lock bit
 if (i == 0)
 	status &= ~0x08;				// signal is locked
 else
 	status |= 0x08;					// signal is not locked
	
 i = CS8416_read5(0x0C);	   		// read the lock bit
 if (i == 0)
 	status &= ~0x10;				// signal is locked
 else
 	status |= 0x10;					// signal is not locked
 
 return status;
}
/*****************************************************************/
unsigned char CS8416_READ_AUDIO_ALL(void)
{
 unsigned char status=0;
 unsigned char i=0;
 
 i = CS8416_read1(0x0B);	   		// read the pcm bit
 if ((i & PCM_MASK) == 0)
 	status |= 0x01;					// signal is not PCM audio
 else
 	status &= ~0x01;				// signal is PCM audio

 i = CS8416_read2(0x0B);	   		// read the pcm bit
 if ((i & PCM_MASK) == 0)
 	status |= 0x02;					// signal is not PCM audio
 else
 	status &= ~0x02;				// signal is PCM audio
	
 i = CS8416_read3(0x0B);	   		// read the pcm bit
 if ((i & PCM_MASK) == 0)
 	status |= 0x04;					// signal is not PCM audio
 else
 	status &= ~0x04;				// signal is PCM audio
	
 i = CS8416_read4(0x0B);	   		// read the pcm bit
 if ((i & PCM_MASK) == 0)
  	status |= 0x08;					// signal is not PCM audio
 else
 	status &= ~0x08;				// signal is PCM audio

/* i = CS8416_read5(0x0B);	   		// read the pcm bit
 if ((i & IEC61937_MASK) != 0)
  	status |= 0x10;					// signal is not PCM audio
 else
 	status &= ~0x10;				// signal is PCM audio
	*/	
 return status;
}

/*****************************************************************/
void init_DOLBY_CAT552(void)
{
 /*
 PORTC |= 0x30;				 // Aux channel should always output Lt/Rt (MAP0/1)
 PORTC |= 0x08;				 // PCM metadata is enabled (PME)
 PORTC |= 0x07;				 // Aux Channel program select in Dolby E=1 (PRG0/1/2)
 
 PORTG |= 0x10;				 // Pulldown Mode in Dolby E is disabled (PDN)
 PORTG |= 0x08;				 // Serial Control Port is disabled (CPE)
 
 PORTG |= 0x03;
 
 PORTD |= 0x70;				 // Dolby listening mode (DD=Full, Dolby E=Dialnorm disable)(DLM0/1/2)
 
 PORTB |= 0x80;				 // AES channel select is channel 1 (ACS)
 PORTB |= 0x20;				 // Pro logic disabled (PLE)
 PORTB |= 0x40;				 // Pro logic select is Pro Logic 1 (PLS)
 PORTB |= 0x10;				 // No Program Play mode in Dolby E (PGP)
 
 PORTC |= 0x40;				 // take the DOLBY card out of reset (RST)
  */
}

/****************************************************************/
/*						This is for the ALTERA					*/
/****************************************************************/
void altera_init(void)
{
 PORTB |= 0x80;		  //ALTERA RESET
}
/*********************************************************************/
void ALTERA_IN_NORMAL_OPERATION(void)
{
 PORTB &= ~0x80;		  //ALTERA NOT IN CONFIG MODE (ALTERA_RESET = 0)
 }
void ALTERA_IN_RESET(void)
{
 PORTB |= 0x80;		  	  //ALTERA IN CONFIG MODE (ALTERA_RESET = 1)
}
void CD_DETECTED_ALTERA_IN_NORMAL_OPERATION(void)
{
 PORTB |= 0x20;			  //ALTERA10 SWITCH CONTROLLED (ALTERA10 = 1)
}
void CD_NOT_DETECTED_ALTERA_IN_RESET(void)
{
 PORTB &= ~0x20;		  //ALTERA10 SWITCH CONTROLLED (ALTERA10 = 0)
}
void RESET_VECTOR_init(void)
{
 PORTC = PORTC & RESET_MASK;		// SET RESET VECTORS TO 0
}
/********************************************************************
void TRANSLATE_RESET_VECTOR(unsigned char error1, unsigned char error2, unsigned char error3, unsigned char error4)
{
 RESET_VECTOR = 0x0F;			   //assume no errors
 
 if (error1 == 0)				   //error has occurred if error1=0
 	RESET_VECTOR &= ~0x01;		   //altera0
 if (error2 == 0)				   //error has occurred if error2=0
 	RESET_VECTOR &= ~0x02;		   //altera1
 if (error3 == 0)				   //error has occurred if error3=0
 	RESET_VECTOR &= ~0x04;		   //altera2
 if (error4 == 0)				   //error has occurred if error4=0
 	RESET_VECTOR &= ~0x08;		   //altera3
}
/********************************************************************
//	data1 = the current status of the REGISTER to be modified
//  mask = the bits within the register not to be modified
//  returns the modified value of the REGISTER with RESET_VECTOR
//  e.g. PORTD=PROCESS_RESET_VECTOR(PORTD, MASK1);

unsigned char PROCESS_RESET_VECTOR(unsigned char data1, unsigned char mask)
{
 data1 = (data1 & mask) | RESET_VECTOR; 	 		// isolate bits with mask
 
 return data1;
}
/*********************************************************************/
void CONFIGURE_ALTERA(void)
{
 ALTERA_IN_RESET();
 CD_NOT_DETECTED_ALTERA_IN_RESET();
 //RESET_VECTOR_init();
 wait_ms(100);
 wait_ms(100);
 ALTERA_IN_NORMAL_OPERATION();
}
/*********************************************************************/
// data = the current status of the REGISTER that contains the ALIGNMENT DATA
// returns the 1 if data is correct, 0 if incorrect
// e.g. ERROR=ALIGNMENT_CHECK();

unsigned char ALIGNMENT_CHECK(void)
{
 unsigned char i = 1;
 
 if ((ALTERA_BUFFER_in[0] == ALIGNED_DATA0) && (ALTERA_BUFFER_in[1] == ALIGNED_DATA1) && (ALTERA_BUFFER_in[2] == ALIGNED_DATA2) && (ALTERA_BUFFER_in[3] == ALIGNED_DATA3))
 	i = 1; 	 				 
 else
 	i = 0;					 // an error has occurred
	
 return i;
}
/*****************************************************************/
void LOAD_ALTERA(void)
{
 unsigned char index=0;
 unsigned char even=YES;
 
 while (index < ALTERA_BUFFER){
 	if (even == YES){
	   ALTERA_BUFFER_out[index] = 0x81;
	   even = NO;
	   index++;
	   }
	else{
	   ALTERA_BUFFER_out[index] = 0x7E;
	   even = YES;
	   index++;
	   }
	 }
}
/*****************************************************************/
void ALTERA_SORT(void)
{
 // 32 BITS (REG 1)	  		RESERVED
 ALTERA_BUFFER_out[0] = 0;
 ALTERA_BUFFER_out[1] = 0;
 ALTERA_BUFFER_out[2] = 0;
 ALTERA_BUFFER_out[3] = 0;
 
 // 32 BITS (REG 2)	  	  	RESERVED
 ALTERA_BUFFER_out[4] = 0;
 ALTERA_BUFFER_out[5] = 0;
 ALTERA_BUFFER_out[6] = 0;
 ALTERA_BUFFER_out[7] = 0;
 
 // 32 BITS (REG 3)	  	  	OUTPUT 1 MIX
 ALTERA_BUFFER_out[8] = 0;	// CH 1 MIX GAIN
 ALTERA_BUFFER_out[9] = 0;	// CH 2 MIX GAIN
 ALTERA_BUFFER_out[10] = 0;	// CH 3 MIX GAIN
 ALTERA_BUFFER_out[11] = 0;	// CH 4 MIX GAIN
 
 // 32 BITS (REG 4)	   	 	OUTPUT 1 MIX
 ALTERA_BUFFER_out[12] = 0;	// CH 5 MIX GAIN
 ALTERA_BUFFER_out[13] = 0; // CH 6 MIX GAIN
 ALTERA_BUFFER_out[14] = 0; // CH 7 MIX GAIN
 ALTERA_BUFFER_out[15] = 0; // CH 8 MIX GAIN
 
 // 32 BITS (REG 5)	   	 	OUTPUT 1 MIX
 ALTERA_BUFFER_out[16] = 0;	// CH 9 MIX GAIN
 ALTERA_BUFFER_out[17] = 0; // CH 10 MIX GAIN
 ALTERA_BUFFER_out[18] = 0; // RESERVED
 ALTERA_BUFFER_out[19] = 0; // RESERVED
 
 // 32 BITS (REG 6)	   	 	OUTPUT 2 MIX
 ALTERA_BUFFER_out[20] = 0;	// CH 1 MIX GAIN
 ALTERA_BUFFER_out[21] = 0; // CH 2 MIX GAIN
 ALTERA_BUFFER_out[22] = 0; // CH 3 MIX GAIN
 ALTERA_BUFFER_out[23] = 0; // CH 4 MIX GAIN
 
 // 32 BITS (REG 7)	   	 	OUTPUT 2 MIX
 ALTERA_BUFFER_out[24] = 0; // CH 5 MIX GAIN
 ALTERA_BUFFER_out[25] = 0;	// CH 6 MIX GAIN
 ALTERA_BUFFER_out[26] = 0; // CH 7 MIX GAIN
 ALTERA_BUFFER_out[27] = 0; // CH 8 MIX GAIN
 
 // 32 BITS (REG 8)	   	 	OUTPUT 2 MIX
 ALTERA_BUFFER_out[28] = 0; // CH 9 MIX GAIN
 ALTERA_BUFFER_out[29] = 0; // CH 10 MIX GAIN
 ALTERA_BUFFER_out[30] = 0; // RESERVED
 ALTERA_BUFFER_out[31] = 0; // RESERVED
  
 // 32 BITS (REG 9)	   	 	OUTPUT 3 MIX
 ALTERA_BUFFER_out[32] = 0; // CH 1 MIX GAIN
 ALTERA_BUFFER_out[33] = 0; // CH 2 MIX GAIN
 ALTERA_BUFFER_out[34] = 0; // CH 3 MIX GAIN
 ALTERA_BUFFER_out[35] = 0; // CH 4 MIX GAIN
 
 // 32 BITS (REG 10)   	 	OUTPUT 3 MIX
 ALTERA_BUFFER_out[36] = 0; // CH 5 MIX GAIN
 ALTERA_BUFFER_out[37] = 0;	// CH 6 MIX GAIN
 ALTERA_BUFFER_out[38] = 0; // CH 7 MIX GAIN
 ALTERA_BUFFER_out[39] = 0; // CH 8 MIX GAIN
 
 // 32 BITS (REG 11)   	 	OUTPUT 3 MIX
 ALTERA_BUFFER_out[40] = 0; // CH 9 MIX GAIN
 ALTERA_BUFFER_out[41] = 0; // CH 10 MIX GAIN
 ALTERA_BUFFER_out[42] = 0; // RESERVED
 ALTERA_BUFFER_out[43] = 0; // RESERVED
 
 // 32 BITS (REG 12)   	 	OUTPUT 4 MIX
 ALTERA_BUFFER_out[44] = 0;	// CH 1 MIX GAIN
 ALTERA_BUFFER_out[45] = 0; // CH 2 MIX GAIN
 ALTERA_BUFFER_out[46] = 0; // CH 3 MIX GAIN
 ALTERA_BUFFER_out[47] = 0; // CH 4 MIX GAIN
 
 // 32 BITS (REG 13)   	 	OUTPUT 4 MIX
 ALTERA_BUFFER_out[48] = 0; // CH 5 MIX GAIN
 ALTERA_BUFFER_out[49] = 0; // CH 6 MIX GAIN
 ALTERA_BUFFER_out[50] = 0; // CH 7 MIX GAIN
 ALTERA_BUFFER_out[51] = 0; // CH 8 MIX GAIN
 
 // 32 BITS (REG 14)   	 	OUTPUT 4 MIX
 ALTERA_BUFFER_out[52] = 0; // CH 9 MIX GAIN
 ALTERA_BUFFER_out[53] = 0; // CH 10 MIX GAIN
 ALTERA_BUFFER_out[54] = 0; // RESERVED
 ALTERA_BUFFER_out[55] = 0; // RESERVED
 
 // 32 BITS (REG 15)   	 	OUTPUT 5 MIX (SPEAKER)
 ALTERA_BUFFER_out[56] = volume1; // CH 1 MIX GAIN
 ALTERA_BUFFER_out[57] = volume1; // CH 2 MIX GAIN
 
 ALTERA_BUFFER_out[58] = volume2; // CH 3 MIX GAIN
 ALTERA_BUFFER_out[59] = volume2; // CH 4 MIX GAIN
 
 // 32 BITS (REG 16)   	 	 OUTPUT 5 MIX (SPEAKER)
 ALTERA_BUFFER_out[60] = volume3; // CH 5 MIX GAIN 
 ALTERA_BUFFER_out[61] = volume3; // CH 6 MIX GAIN
 
 ALTERA_BUFFER_out[62] = volume4; // CH 7 MIX GAIN
 ALTERA_BUFFER_out[63] = volume4; // CH 8 MIX GAIN
 
 // 32 BITS (REG 17)   	 	  OUTPUT 5 MIX (SPEAKER)
 ALTERA_BUFFER_out[64] = volume5; // CH 9 MIX GAIN
 ALTERA_BUFFER_out[65] = volume5; // CH 10 MIX GAIN
 
 ALTERA_BUFFER_out[66] = 66; // OUTPUT GAIN
 ALTERA_BUFFER_out[67] = 66; // OUTPUT GAIN
 
 // 32 BITS (REG 18)   	 	   RESERVED
 ALTERA_BUFFER_out[68] = 0;
 ALTERA_BUFFER_out[69] = 0;
 ALTERA_BUFFER_out[70] = 0;
 ALTERA_BUFFER_out[71] = 0;
 
 // 32 BITS (REG 19)   	   	   ROUTING CONTROL 2 (RESERVED)
 ALTERA_BUFFER_out[72] = 0;
 ALTERA_BUFFER_out[73] = 0;
 ALTERA_BUFFER_out[74] = 0;
 ALTERA_BUFFER_out[75] = 0;
 
 // 32 BITS (REG 20)   	   	   ROUTING CONTROL 1
 // [76] bits 31-27 reserved, bits 26-24 Reference
 // [77] bits 23-20 SRC bypass(=1), bits 19-16 CAT552 input(=1 input, only 1 can be set)
 // [78] bit 15 Swap = 0, 14-12 Ref, 11-9 AES4, 8 MSB AES3)
 // [79] bits 7-6 AES3, 5-3 AES2, 2-0 AES1
 ALTERA_BUFFER_out[76] = altera_reference_input;		
 ALTERA_BUFFER_out[77] = 0xF0 | altera_audio_input;		
 ALTERA_BUFFER_out[78] = 0x40 | altera_aes4_input | altera_aes3_input_MSB;		
 ALTERA_BUFFER_out[79] = altera_aes3_input_LSB | altera_aes2_input | altera_aes1_input; 		

}
/*****************************************************************/
void ALTERA_TRANSLATE_UART0(void)
{
 // volume adjustments for monitoring MODE1 - preset control
 if (audio_monitor == 0){
 	volume1 = 0;
	volume2 = 0;
	volume3 = 0;
	volume4 = 0;
	volume5 = volume_level;
	}
 else if (audio_monitor == chA){
 	volume1 = volume_level;
	volume2 = 0;
	volume3 = 0;
	volume4 = 0;
	volume5 = 0;
	}
  else if (audio_monitor == chB){
 	volume1 = 0;
	volume2 = volume_level;
	volume3 = 0;
	volume4 = 0;
	volume5 = 0;
	}
  else if (audio_monitor == chC){
 	volume1 = 0;
	volume2 = 0;
	volume3 = volume_level;
	volume4 = 0;
	volume5 = 0;
	}
  else if (audio_monitor == chD){
 	volume1 = 0;
	volume2 = 0;
	volume3 = 0;
	volume4 = volume_level;
	volume5 = 0;
	}
 // input selector for CAT552
 if (input == NO1)				 
 	altera_audio_input = 0x01;
 else if (input == NO2)
  	altera_audio_input = 0x02;
 else if (input == NO3)
 	altera_audio_input = 0x04;
 else if (input == NO4)
 	altera_audio_input = 0x08;
 
 // reference selector
 if (reference == INTERNAL)
 	altera_reference_input = RMCK6;		// RMCK = 110
 else 
    altera_reference_input = RMCK5;		// RMCK = 101
 	
 // source type selector for AES inputs
 if (input_type == AES75){
 	altera_aes4_input = 0x0E;
	altera_aes3_input_MSB = 0x01;
	altera_aes3_input_LSB = 0x80;
	altera_aes2_input = 0x28;
	altera_aes1_input = 0x04;
	}
 else if (input_type == AES110){
 	altera_aes4_input = 0x06;
	altera_aes3_input_MSB = 0x00;
	altera_aes3_input_LSB = 0x80;
	altera_aes2_input = 0x08;
	altera_aes1_input = 0x00;
	}

}
/*****************************************************************/
// This is a multi byte write routine to the ALTERA that also reads
// data at the same time from the ALTERA.

void ALTERA_read_write(void)
{
 unsigned char index = 0;
 
 ALTERA_FSYNCH_HIGH;
 
 while (index < ALTERA_BUFFER){
 	   ALTERA_BUFFER_in[index] = ALTERA_read_write_data(ALTERA_BUFFER_out[index]);
 	   index++;
	   }
}
/*****************************************************************/
// Call this routine to write data to the ALTERA one bit at a time.
// The number of bit shifted in are limited by constant BIT_COUNTER.
// MSB is shifted out first.
// e.g. write_data(DIP_SWITCHES);
 
unsigned char ALTERA_read_write_data(unsigned char data_out)
{
 unsigned char i, data_in = 0;
 
 ALTERA_CLOCK_LOW;		  	  	  // have clock low
 
 for (i = 0; i < BIT_COUNTER; i++) 	  //BIT COUNTER = 8
 {
  if ((data_out & 0x80) == 0)
  	 ALTERA_WRITE_LOW;		   	  // send 0 for data
  else
  	 ALTERA_WRITE_HIGH;			  // send 1 for data
  
  data_out = data_out << 1;	 	  // left shift 1 place
  
  ALTERA_CLOCK_HIGH;
  
  data_in = data_in << 1;	 	  // left shift 1 place
  
  if ((DATA_READ) != 0)
  	 data_in |= 0x01;  	 		  // received 1 for data
  else
  	 data_in &= ~0x01;			  // received 0 for data
  
  ALTERA_CLOCK_LOW;
  
  ALTERA_FSYNCH_LOW;
  
   }

 return data_in;
}
/******** THIS IS THE END OF THE ALTERA SUBROUTINES ***************/
/****************************************************************/
/*  This is the section for the SPI								*/
/****************************************************************/
void SPI_translation(void)
{
 if (buffer_full == YES){
	RAW_bitstream_format = BITSTREAM_FORMAT_MASK & SPI_data_buffer[0];
	RAW_dolby_frame_rate = DOLBY_FRAME_RATE_MASK & SPI_data_buffer[0];
	RAW_program_configuration = PROGRAM_CONFIGURATION_MASK & SPI_data_buffer[3];
	RAW_dolby_digital_data_rate = DOLBY_DATA_RATE_MASK & SPI_data_buffer[29];
	RAW_DD_program_configuration = PROGRAM_DD_CONFIGURATION_MASK & SPI_data_buffer[13];
	RAW_LFE_configuration = PROGRAM_LFE_MASK & SPI_data_buffer[12];
	RAW_DD_dialogue_normalization1 = DIALOGUE_NORMALIZATION_MASK & SPI_data_buffer[13];
	RAW_DD_dialogue_normalization2 = DIALOGUE_NORMALIZATION_MASK & SPI_data_buffer[15];
	RAW_DD_dialogue_normalization3 = DIALOGUE_NORMALIZATION_MASK & SPI_data_buffer[17];
	RAW_DD_dialogue_normalization4 = DIALOGUE_NORMALIZATION_MASK & SPI_data_buffer[19];
	RAW_DD_dialogue_normalization5 = DIALOGUE_NORMALIZATION_MASK & SPI_data_buffer[21];
	RAW_DD_dialogue_normalization6 = DIALOGUE_NORMALIZATION_MASK & SPI_data_buffer[23];
	RAW_DD_dialogue_normalization7 = DIALOGUE_NORMALIZATION_MASK & SPI_data_buffer[25];
	RAW_DD_dialogue_normalization8 = DIALOGUE_NORMALIZATION_MASK & SPI_data_buffer[27];
//	RAW_DD_mix_level = MIX_LEVEL_MASK & SPI_data_buffer[28];
// 	buffer_full = NO;
	}
}
/****************************************************************/
void Metadata_translation(void)
{
 Dolby_Bitstream_Format_Conversion();
 Dolby_Program_Configuration_Conversion();
 Dolby_Digital_Program_Configuration_Conversion();
 //Dolby_Digital_Data_Rate_Conversion();
 //Dolby_Frame_Rate_Conversion();
 
 if (ProgramNumber == NO1)
 	Dolby_Dialogue_Normalization_Conversion1();
 if (ProgramNumber == NO2)
 	Dolby_Dialogue_Normalization_Conversion2();
 if (ProgramNumber == NO3)
 	Dolby_Dialogue_Normalization_Conversion3();
 if (ProgramNumber == NO4)
 	Dolby_Dialogue_Normalization_Conversion4();
 if (ProgramNumber == NO5)
 	Dolby_Dialogue_Normalization_Conversion5();
 if (ProgramNumber == NO6)
 	Dolby_Dialogue_Normalization_Conversion6();
 if (ProgramNumber == NO7)
 	Dolby_Dialogue_Normalization_Conversion7();
 if (ProgramNumber == NO8)
 	Dolby_Dialogue_Normalization_Conversion8();
 //Dolby_MixLevel_Conversion();
	
}
/****************************************************************/
// format =  1 (PCM), 2 (Dolby Digital), 3 (Dolby E)
/****************************************************************/
void Dolby_Bitstream_Format_Conversion(void)
{
 //if (update_bitstream_format == YES){
 	if (lock_status == 0)
	   Dformat = 0;
	else{
	  //update_DD_program_configuration = YES;
	  switch(RAW_bitstream_format){
 	  	 case 0:					  //Dolby Digital
	  	   Dformat = 2;			  
		   break;
	  	 case 0x10:					  //Dolby D 16-bit ch 1
	   	   Dformat = 2;			  
		   //update_DD_program_configuration = YES;
		   break;
	  	 case 0x20:					  //Dolby D 16-bit ch 2
	  	   Dformat = 2;			  
		   //update_DD_program_configuration = YES;
		   break;
	  	 case 0x30:					  //Dolby D 16-bit ch 1 & 2
	  	   Dformat = 2;			  
		   //update_DD_program_configuration = YES;
		   break;
	  	 case 0x40:					  //Dolby E 24-bit 
	  	   Dformat = 3;
		   //update_program_configuration = YES;
		   break;
	  	 case 0x50:					  //Dolby E 20-bit 
	  	   Dformat = 3;
		   //update_program_configuration = YES;
		   break;
	   	 case 0x60:					  //Dolby E 16-bit 
	  	   Dformat = 3;
		   //update_program_configuration = YES;
		   break;
	  	 default:				  	  //PCM
	  	   Dformat = 1;
		   //update_DD_program_configuration = NO;
		   }
	 	}
//	   update_bitstream_format = NO;
//	   }
}

/****************************************************************/
void Dolby_Frame_Rate_Conversion(void)
{
 if (update_dolby_frame_rate == YES){
 	if(Dformat == 3){	
	  switch(RAW_dolby_frame_rate){
 	  	   case 0:					  //Non Dolby E
	  	   	break;
	  	   case 1:					  //NTSC film 23.98
	  	    break;
	  	   case 2:					  //film 24.00
	  	    break;
	  	   case 3:					  //PAL 25.00
	  	    break;
	  	   case 4:					  //NTSC 29.97
	  	    break;
	  	   default:				  	  //Other 30.00
	  	    NOP();
		    }
	}
   update_dolby_frame_rate = NO;
   }

}
/****************************************************************/
void Dolby_Program_Configuration_Conversion(void)
{
 //if (update_program_configuration == YES){
	if (Dformat == 3){
	   configuration = RAW_program_configuration;
	   update_program_configuration = NO;
	   }
	//}
}
/****************************************************************/
void Dolby_Digital_Program_Configuration_Conversion(void)
{
 //if (update_DD_program_configuration == YES){
 	if (Dformat == 2){	// aslong as it is Dolby Digital
 		switch(RAW_DD_program_configuration){
 	  	   case 0x00:					  //1+1
	  	   		configuration = 0;
				break;
	  	   case 0x20:					  //1/0
	       		configuration = 1;
				break;
	  	   case 0x40:					  //2/0
	  	   		configuration = 2;
				break;
	  	   case 0x60:					  //3/0
	  	   		configuration = 3;
				if (RAW_LFE_configuration != 0)
  				   configuration = 12;
				break;
	  	   case 0x80:					  //2/1
	  	   		configuration = 4;
				if (RAW_LFE_configuration != 0)
  				   configuration = 11;
				break;
	  	   case 0xA0:					  //3/1
	  	   		configuration = 5;
				if (RAW_LFE_configuration != 0)
  				   configuration = 10;
				break;
	  	   case 0xC0:					  //2/2
	  	   		configuration = 6;
				if (RAW_LFE_configuration != 0)
  				   configuration = 9;
				break;
	  	   default:				  		  //3/2
	  	   		configuration = 7;
				if (RAW_LFE_configuration != 0)
				   configuration = 8;
				}
	   		//}
       //update_DD_program_configuration = NO;
	   //update_LFE_configuration = NO;
	   }
}
/****************************************************************/
void Dolby_Digital_Data_Rate_Conversion(void)
{
 //if (audio_mode != 2){			//aslong as it is not Dolby E
 	switch(RAW_dolby_digital_data_rate){
 	  case 0:					  //32 kbps
	  	   break;
	  case 1:					  //40 kbps
	  	   break;
	  case 2:					  //48
	  	   break;
	  case 3:					  //56
	  	   break;
	  case 4:					  //64
	  	   break;
	  case 5:					  //80
	  	   break;
	  case 6:					  //96 kbps
	  	   break;
	  case 7:					  //112
	  	   break;
	  case 8:					  //128
	  	   break;
	  case 9:					  //160
	  	   break;
	  case 10:					  //192
	  	   break;
	  case 11:					  //224
	  	   break;
	  case 12:					  //256
	  	   break;
	  case 13:					  //320
	  	   break;
	  case 14:					  //384
	  	   break;
	  case 15:					  //448
	  	   break;
	  case 16:					  //512
	  	   break;
	  case 17:					  //576
	  	   break;
	   case 18:					  //640
	  	   break;
	  default:				  	  //NOT SPECIFIED
	  	   NOP();
		   }

	if (update_dolby_digital_data_rate == YES){
 	   update_dolby_digital_data_rate = NO;
	   //update_lcd = YES;
	   }

}
/****************************************************************/
void Dolby_Dialogue_Normalization_Conversion1(void)
{
 	//if (update_dialogue_normalization1 == YES){
 	   dialnorm1 = RAW_DD_dialogue_normalization1;
	   dialnorm = dialnorm1;
	   //update_dialogue_normalization1 = NO;
	   //}

}
/****************************************************************/
void Dolby_Dialogue_Normalization_Conversion2(void)
{
 	//if (update_dialogue_normalization2 == YES){
 	   dialnorm2 = RAW_DD_dialogue_normalization2;
	   dialnorm = dialnorm2;
	   //update_dialogue_normalization2 = NO;
	   //}

}/****************************************************************/
void Dolby_Dialogue_Normalization_Conversion3(void)
{
 	//if (update_dialogue_normalization3 == YES){
 	   dialnorm3 = RAW_DD_dialogue_normalization3;
	   dialnorm = dialnorm3;
	   //update_dialogue_normalization3 = NO;
	   //}

}/****************************************************************/
void Dolby_Dialogue_Normalization_Conversion4(void)
{
 	//if (update_dialogue_normalization4 == YES){
 	   dialnorm4 = RAW_DD_dialogue_normalization4;
	   dialnorm = dialnorm4;
	   //update_dialogue_normalization4 = NO;
	   //}

}/****************************************************************/
void Dolby_Dialogue_Normalization_Conversion5(void)
{
 	//if (update_dialogue_normalization5 == YES){
 	   dialnorm5 = RAW_DD_dialogue_normalization5;
	   dialnorm = dialnorm5;
	   //update_dialogue_normalization5 = NO;
	   //}

}/****************************************************************/
void Dolby_Dialogue_Normalization_Conversion6(void)
{
 	//if (update_dialogue_normalization6 == YES){
 	   dialnorm6 = RAW_DD_dialogue_normalization6;
	   dialnorm = dialnorm6;
	   //update_dialogue_normalization6 = NO;
	   //}

}/****************************************************************/
void Dolby_Dialogue_Normalization_Conversion7(void)
{
 	//if (update_dialogue_normalization7 == YES){
 	   dialnorm7 = RAW_DD_dialogue_normalization7;
	   dialnorm = dialnorm7;
	   //update_dialogue_normalization7 = NO;
	   //}

}/****************************************************************/
void Dolby_Dialogue_Normalization_Conversion8(void)
{
 	//if (update_dialogue_normalization8 == YES){
 	   dialnorm8 = RAW_DD_dialogue_normalization8;
	   dialnorm = dialnorm8;
	   //update_dialogue_normalization8 = NO;
	   //}

}
/****************************************************************
void Dolby_MixLevel_Conversion(void)
{
 	RAW_DD_mix_level = RAW_DD_mix_level >> 1;
	 
	switch(RAW_DD_mix_level){
 	  case 1:					  // 81
	  	   break;
	  case 2:					  // 82
	  	   break;
	  case 3:					  // 83
	  	   break;
	  case 4:					  // 84
	  	   break;
	  case 5:					  // 85
	  	   break;
	  case 6:					  // 86
	  	   break;
	  case 7:					  // 87
	  	   break;
	  case 8:					  // 88
	  	   break;
	  case 9:					  // 89
	  	   break;
	  case 10:					  // 90
	  	   break;
	  case 11:					  // 91
	  	   break;
	  case 12:					  // 92
	  	   break;
	  case 13:					  // 93
	  	   break;
	  case 14:					  // 94
	  	   break;
	  case 15:					  // 95
	  	   break;
	  case 16:					  // 96
	  	   break;
	  case 17:					  // 97
	  	   break;
	  case 18:					  // 98
	  	   break;
	  case 19:					  // 99
	  	   break;
	  case 20:					  // 100
	  	   break;
	  case 21:					  // 101
	  	   break;
	  case 22:					  // 102
	  	   break;
	  case 23:					  // 103
	  	   break;
	  case 24:					  // 104
	  	   break;
	  case 25:					  // 105
	  	   break;
	  case 26:					  // 106
	  	   break;
	  case 27:					  // 107
	  	   break;
	  case 28:					  // 108
	  	   break;
	  case 29:					  // 109
	  	   break;
	  case 30:					  // 110
	  	   break;
	  case 31:					  // 111
	  	   break;
	 default:				  	  // 111
	  	   NOP();
		   }
	
	if (update_mix_level == YES){
 	   update_mix_level = NO;
	   //update_lcd3 = YES;
	   }

}
/************* END OF THE DOLBY METADATA ROUTINES ****************/
unsigned char INVERT_DATA(unsigned char data)
{
 unsigned char i;
 
 i = data ^ 0xFF;				   //invert data

 return i;
}  
/**************************************************************/
void TRANSLATE_AUDIO_INPUT_TYPE(void)
{
 unsigned char i;
 
 i = INVERT_DATA(Astatus);					// invert status register
 i = i & Adata;								// 1 = DATA, 0 = PCM
 PORTC = PORTC & CS8416_AUDIO_TYPE_MASK | i;
 //PORTC = PORTC | i;
}
/*****************************************************************/
unsigned char ISOLATE_INPUT_STATUS(unsigned char data)
{
 data = INVERT_DATA(data);			// from the CS8416 locked = 0, not locked = 1
  
 if (input == NO1)
 	data = data & INPUT1_MASK;		// need to isolate for input1
 if (input == NO2)
 	data = data & INPUT2_MASK;		// need to isolate for input2
 if (input == NO3)
 	data = data & INPUT3_MASK;		// need to isolate for input3
 if (input == NO4)
 	data = data & INPUT4_MASK;		// need to isolate for input4
	
 return data;
}
/*****************************************************************/
void TRANSLATE_AUDIO_REFERENCE_INPUT(void)
{
 if (reference == INTERNAL)
  	CS8416_write5(0x04,0x80); 		// internal reference
 if (reference == AES75)
 	CS8416_write5(0x04,0x88); 		// AES75 reference
 if (reference == AES110)
 	CS8416_write5(0x04,0x92); 		// AES110 reference
}	
/*****************************************************************/
/*			MAIN PROGRAM STARTS HERE							 */
/*****************************************************************/
void main()
{
 	initialization();
 	
	wait_ms(500);
	wait_ms(500);
	wait_ms(500);
	
	wait_ms(500);
	wait_ms(500);
	wait_ms(500);
	
	wait_ms(500);
	wait_ms(500);
	wait_ms(500);
	
	CONFIGURE_ALTERA();
	//LOAD_ALTERA();
	//initialize the audio reciever
 	init_CS8416();
 	//initialize the DSP
	RESET_SHARC();
	
 	while(1)
 			{
   	 		WDR();
			
			// These are routines that deal with the CS8416
			
   	 		Astatus = CS8416_READ_LOCK_ALL();
			Adata = CS8416_READ_AUDIO_ALL();
			TRANSLATE_AUDIO_INPUT_TYPE();
			Astatus = ISOLATE_INPUT_STATUS(Astatus);
			TRANSLATE_AUDIO_REFERENCE_INPUT();
			RESET_CS8416();								   		   // reset the CS8416 if reacquired lock
			
			WDR();
			
			uart_rx_data0 = UART0_receive();					   // check if the main board has asked for any data
			UART0_receive_buffer(uart_rx_data0);				   // place data in a receiver buffer
											  
			WDR();
			
			uart_rx_data0 = UART0_receive();					   // check if the main board has asked for any data
			UART0_receive_buffer(uart_rx_data0);				   // place data in a receiver buffer
			
			WDR();
			
			// These are routines that deal with the Altera
			
			ALTERA_TRANSLATE_UART0();  			 	 	   		   // sort data from UART for ALTERA
			ALTERA_SORT();		  	   			 	 	   		   // sort data to be sent to ALTERA
			ALTERA_read_write();		  	   			 	 	   // reads and writes data to the Altera
			error0 = ALIGNMENT_CHECK();							   // checks if ALTERA is running smoothly
			
			WDR();
			
			uart_rx_data0 = UART0_receive();					   // check if the main board has asked for any data
			UART0_receive_buffer(uart_rx_data0);				   // place data in a receiver buffer
			
			WDR();
			
			// These are routines that deal with the Dolby Card
			
			Dstatus = DOLBY_error(PINE);			   			   // read the Dolby error flag
			SPI_translation();									   //this routine translates the data for the SPI
			Metadata_translation();								   //this routine translates the metadata
			
			WDR();
			
			// These are routines that deal with the UART0
			
			uart_rx_data0 = UART0_receive();					   // check if the main board has asked for any data
			UART0_receive_buffer(uart_rx_data0);				   // place data in a receiver buffer
			UART0_translate(uart_rx_buffer0);			 			   // translate data from main board and return that data is valid and allow for tranmission to occur
			UART0_setup();		   								   // prepares data for Uart Transmission
			UART0_transmit_counter();							   //transmit the data to the main board only if it is asking for a response
			
 			}
}


