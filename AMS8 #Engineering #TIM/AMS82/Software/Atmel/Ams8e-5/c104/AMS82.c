#include <iom128v.h>	//The ATMEGA128 header file supplied by ICC AVR
//#include <ioCAN128v.h>
#include <macros.h>		//The Asm-to-C header file for common functions such as NOP, WDR etc.
#include <eeprom.h>		//The EEPROM read and write functions
#include "AMS82.h"


#define N 	 				 9	   
#define PUSHBUTTON_MASK 	 0xFF
#define PRESET_MASK			 0xA9
//#define UART_RECEIVE_BUFFER	 128
#define UART_RECEIVE_BUFFER	 64
#define UART_RECEIVE_BUFFER_SIZE	 UART_RECEIVE_BUFFER+1
#define UART_TRANSMIT_BUFFER 32
#define RX_BUFFER			 19
#define RX_BUFFER_SIZE		 RX_BUFFER+1
#define MODE1				 1
#define MODE2				 2
#define MODE3				 3
#define MODE4				 4
#define MODE5				 5
#define MODE6				 6
#define MODE_MAX			 MODE6

#define REVISION1			 chC
#define REVISION2			 NO1
#define REVISION3			 NO0
#define REVISION4			 NO4

/* offsets used for displays */

#define Volume_Offset 		 2
#define Volume_Number_Offset 3
#define Dim_Offset 		 	 3
#define Dim_Number_Offset 	 4
#define Cal_Offset			 5
#define Cal_Number_Offset	 6
#define Dialnorm_Offset		 4
#define Audio_Offset 		 0
#define Com_Offset			 0
#define Type_Offset		 	 0
#define Video_Offset	 	 0
#define Error_Offset	 	 0
#define NoLock_Offset	 	 0
#define Preset_Offset		 7
#define Gain_Offset			 2
#define Speaker_Offset		 5
#define Mode_Offset			 6
#define Output_Offset		 5
#define dB_Offset			 6
#define Off_Offset			 2
#define VoiceOver_Offset	 7
#define PresetLR_Offset		 0
#define Monitor_Offset		 4
#define Assign_Offset		 1

/* parameters for encoders and backlight and uart */

#define Volume_Max		   	     76
#define Volume_Min 		   		 0
#define VOLUME_START_UP			 30
#define VOL_HUND_START			 0
#define VOL_TENS_START			 3
#define VOL_ONES_START			 0

#define DIM_MAX		   	     	 51
#define DIM_MIN 		   		 21
#define DIM_START_UP			 41
#define DIM_HUND_START			 0
#define DIM_TENS_START			 4
#define DIM_ONES_START			 1

#define CAL_MAX		   	     	 51
#define CAL_MIN 		   		 39
#define CAL_START_UP			 41
#define CAL_HUND_START			 0
#define CAL_TENS_START			 4
#define CAL_ONES_START			 1

#define AUDIO_SOURCE_MAX   		AES110
#define AUDIO_SOURCE_MIN   		AES75
#define REFERENCE_Max      		AES110
#define REFERENCE_Min      		INTERNAL
#define backlight_on	   		5
#define backlight_off	   		5
#define PRESET_DEBOUNCE   	  	9000
#define PUSHBUTTON_DEBOUNCE     255

#define Communication_Counter   6000
#define Communication_Counter1  16000

//#define Transmit_Counter	  	200
//#define Transmit_Counter	  	100
#define Transmit_Counter	  	25

#define Audio_Level_Offset 	 	0
#define Audio_Level_Step   	 	2.55
#define UP				   	    1
#define DOWN			   	    2
#define NO_ACTIVITY_THRESHOLD   10000
//#define NO_ACTIVITY_THRESHOLD   5000
#define CHANGE_COMMUNICATION_THRESHOLD   1000
#define LARGE_INCREMENT			3
#define CHANNELS				8
#define GAIN_MAX_TRIM			76
#define GAIN_MIN_TRIM			46
#define GAIN_OFFSET				61
#define KEY						0xAA
#define KEY_ADDRESS				255
#define KEY_ADDRESS_MODE		230
#define KEY_ASSIGN_ADDRESS		200

#define SETUP_SEQUENCE_COUNTER	0x42

#define MODE_ADDRESS			KEY_ADDRESS_MODE-1
#define OUTPUT_ADDRESS			KEY_ADDRESS_MODE-2
#define DIM_ADDRESS				KEY_ADDRESS_MODE-3
#define SPEAKER_ADDRESS			KEY_ADDRESS_MODE-4
#define OUTPUT4_ADDRESS			KEY_ADDRESS_MODE-5
#define REFERENCE_ADDRESS		KEY_ADDRESS_MODE-6
#define CALIBRATION_ADDRESS		KEY_ADDRESS_MODE-7
#define DIALNORM_ADDRESS		KEY_ADDRESS_MODE-8
#define SOURCE_ADDRESS			KEY_ADDRESS_MODE-9
#define ANALOG_ENABLED_ADDRESS	KEY_ADDRESS_MODE-10
#define AES75_ENABLED_ADDRESS	KEY_ADDRESS_MODE-11
#define AES110_ENABLED_ADDRESS	KEY_ADDRESS_MODE-12
#define SDI12_ENABLED_ADDRESS	KEY_ADDRESS_MODE-13
#define SDI34_ENABLED_ADDRESS	KEY_ADDRESS_MODE-14
#define INPUTS_ENABLED_ADDRESS	KEY_ADDRESS_MODE-15
#define VOLUME_SETUP_ADDRESS	KEY_ADDRESS_MODE-16

#define ASSIGN1_ADDRESS			KEY_ASSIGN_ADDRESS-1
#define ASSIGN2_ADDRESS			KEY_ASSIGN_ADDRESS-2
#define ASSIGN3_ADDRESS			KEY_ASSIGN_ADDRESS-3
#define ASSIGN4_ADDRESS			KEY_ASSIGN_ADDRESS-4

#define MODE6_PRESET_MASK	 	    0x56
#define IN4					0
#define MON					1

extern unsigned char preset_index;
extern unsigned char mix_channelsA_L[CHANNELS]; 
extern unsigned char mix_channelsB_L[CHANNELS]; 
extern unsigned char mix_channelsC_L[CHANNELS]; 
extern unsigned char mix_channelsD_L[CHANNELS]; 
extern unsigned char mix_channelsA_Ldata;
extern unsigned char mix_channelsB_Ldata;
extern unsigned char mix_channelsC_Ldata;
extern unsigned char mix_channelsD_Ldata;

extern unsigned char mix_gainA[CHANNELS]; 
extern unsigned char mix_gainB[CHANNELS]; 
extern unsigned char mix_gainC[CHANNELS]; 
extern unsigned char mix_gainD[CHANNELS]; 

extern unsigned char mix_gainA_R[CHANNELS]; 
extern unsigned char mix_gainB_R[CHANNELS]; 
extern unsigned char mix_gainC_R[CHANNELS]; 
extern unsigned char mix_gainD_R[CHANNELS]; 

extern unsigned char mix_channelsA_R[CHANNELS]; 
extern unsigned char mix_channelsB_R[CHANNELS]; 
extern unsigned char mix_channelsC_R[CHANNELS]; 
extern unsigned char mix_channelsD_R[CHANNELS]; 
extern unsigned char mix_channelsA_Rdata;
extern unsigned char mix_channelsB_Rdata;
extern unsigned char mix_channelsC_Rdata;
extern unsigned char mix_channelsD_Rdata;

extern unsigned char source_A, source_B, source_C, source_D;
extern unsigned char mode, output, dim_level, speaker, reference, volume_setup_level, volume, ext_volume;
extern unsigned char assignment1, assignment2, assignment3, assignment4;

void port_init(void);
void uart0_init(void);
void UART0_disable(void);
void UART0_enable(void);
void uart1_init(void);

void SAVE_MIX_IN_EEPROM(void);
void RECALL_MIX_FROM_EEPROM(void);
unsigned char RECALL(unsigned char offset);
void SAVE(unsigned char *data1, unsigned char *data2, unsigned char *data3, unsigned char *data4, unsigned char data5);

void SAVE_MODE_IN_EEPROM(void);
void RECALL_MODE_FROM_EEPROM(void);
void SAVE_ASSIGN_IN_EEPROM(void);
void RECALL_ASSIGN_FROM_EEPROM(void);

extern void SAVE_DATA(unsigned char address1, unsigned char data1);

/****************************************************************/
void port_init(void)
{
 PORTA = 0x00;
 DDRA  = 0xFF;
 
 PORTB = 0xFF;
 DDRB  = 0x00;
 
 PORTC = 0x00; //m103 output only
 DDRC  = 0xFF;
 
 PORTD = 0x2F;
 DDRD  = 0xF0;
 
 PORTE = 0x1F;
 DDRE  = 0xF0;
 
 PORTF = 0xF3;
 DDRF  = 0x0C;
 
 PORTG = 0x00;
 DDRG  = 0x1F;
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
 //UCSR0B = 0x18;
 UCSR0B = 0x98;

 PORTF |= 0x08; //set U15 to be TX
 PORTF &= ~0x04; //set U16 to be RX
 
}

void UART0_disable(void)
{
 UCSR0B &= ~0x80;
}

void UART0_enable(void)
{
 UCSR0B |= 0x80;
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
 
 //PORTF |= 0x20; //set U22 to be TX
 //PORTF &= ~0x10; //set U23 to be RX
 
}
/**** THIS IS THE END OF THE INITIALIZATION SUBROUTINES *********/
/*************************************************************/
void SAVE_MIX_IN_EEPROM(void)
{
 UART0_disable();
 
 if (preset_index == PRESETA){
  	// Store key information, if startup does not read 0xAA at address 64 do not allow information to be read from EEPROM
   	while (EEPROMwrite(KEY_ADDRESS, KEY))
		WDR();
		
 	WDR();
	SAVE(mix_channelsA_L, mix_channelsA_R, mix_gainA, mix_gainA_R,source_A);
	}
 else if (preset_index == PRESETB){
    // Store key information, if startup does not read 0xAA at address 64 do not allow information to be read from EEPROM
  	while (EEPROMwrite(KEY_ADDRESS-1, KEY))
		WDR();
		
	WDR();
	SAVE(mix_channelsB_L, mix_channelsB_R, mix_gainB, mix_gainB_R, source_B);
	}
 else if (preset_index == PRESETC){
    // Store key information, if startup does not read 0xAA at address 64 do not allow information to be read from EEPROM
    while (EEPROMwrite(KEY_ADDRESS-2, KEY))
		WDR();
		
 	WDR();
	SAVE(mix_channelsC_L, mix_channelsC_R, mix_gainC, mix_gainC_R, source_C);
	}
 else if (preset_index == PRESETD){
    // Store key information, if startup does not read 0xAA at address 64 do not allow information to be read from EEPROM
    while (EEPROMwrite(KEY_ADDRESS-3, KEY))
		WDR();
		 
 	WDR();
	SAVE(mix_channelsD_L, mix_channelsD_R, mix_gainD, mix_gainD_R, source_D);
	}
	
 UART0_enable();
 
}
/*************************************************************/
void SAVE(unsigned char *data1, unsigned char *data2, unsigned char *data3, unsigned char *data4, unsigned char data5)
{
 int index = 0;
 
 
 while (index < 8){
 	while (EEPROMwrite((preset_index*40)+index+1, *data1))
		WDR();
		
	// clear watchdog timer, just in case
 	WDR();
 
	index++;
	data1++;
	}
 
 while (index < 16){
 	while (EEPROMwrite((preset_index*40)+index+1, *data2))
		WDR();
	 
	// clear watchdog timer, just in case
	WDR();
	
	index++;
	data2++;
	}
 
 while (index < 24){
 	while (EEPROMwrite((preset_index*40)+index+1, *data3))
		WDR();
	 
	// clear watchdog timer, just in case
	WDR();
	
	index++;
	data3++;
	}
 
 while (index < 32){
 	while (EEPROMwrite((preset_index*40)+index+1, *data4))
		WDR();
	 
	// clear watchdog timer, just in case
	WDR();
	
	index++;
	data4++;
	}
 
 while (EEPROMwrite((preset_index*40)+index+1, data5))
 	   WDR();
	   
}
/*************************************************************/
void RECALL_MIX_FROM_EEPROM(void)
{
 unsigned char data, index=1, array_index=0;
 
 data = EEPROMread(KEY_ADDRESS);		// check if valid data has been stored in EEPROM
 
 if (data == KEY){
    index = 1;
	while (array_index < 8){
	  mix_channelsA_L[array_index] = EEPROMread(index);
	  index++;
	  array_index++;
	  }
 
 	  array_index = 0;
 	  // clear watchdog timer, just in case
 	  WDR();
	
	while (array_index < 8){
	  mix_channelsA_R[array_index] = EEPROMread(index);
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
	 
	  array_index = 0;
 	  // clear watchdog timer, just in case
 	  WDR();
	  
	while (array_index < 8){
	  mix_gainA_R[array_index] = EEPROMread(index);
	  index++;
	  array_index++;
	  }
	
	source_A = EEPROMread(index);
	if (source_A == 255)
	   source_A = AES110;
 
 }
 
 data = EEPROMread(KEY_ADDRESS-1);		// check if valid data has been stored in EEPROM
 array_index=0
 // clear watchdog timer, just in case
 WDR();
 if (data == KEY){
	index = 41;
	while (array_index < 8){
	  mix_channelsB_L[array_index] = EEPROMread(index);
	  index++;
	  array_index++;
	  }
 
 	  array_index=0;
 	  // clear watchdog timer, just in case
 	  WDR();
 
    while (array_index < 8){
	  mix_channelsB_R[array_index] = EEPROMread(index);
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
	  
	  array_index=0;
 	  // clear watchdog timer, just in case
 	  WDR();
	  
	while (array_index < 8){
	  mix_gainB_R[array_index] = EEPROMread(index);
	  index++;
	  array_index++;
	  }
	
	source_B = EEPROMread(index);
	if (source_B == 255)
	   source_B = AES110;
 
  }
  
  data = EEPROMread(KEY_ADDRESS-2);		// check if valid data has been stored in EEPROM
  array_index=0;
  // clear watchdog timer, just in case
  WDR();
  if (data == KEY){
	index = 81;
	while (array_index < 8){
	  mix_channelsC_L[array_index] = EEPROMread(index);
	  index++;
	  array_index++;
	  }
	
	  array_index=0;
	  // clear watchdog timer, just in case
	  WDR();
	
	while (array_index < 8){
	  mix_channelsC_R[array_index] = EEPROMread(index);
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
	  
	  array_index=0;
	  // clear watchdog timer, just in case
	  WDR();
	
	while (array_index < 8){
	  mix_gainC_R[array_index] = EEPROMread(index);
	  index++;
	  array_index++;
	  }
	
	source_C = EEPROMread(index);
    if (source_C == 255)
	   source_C = AES110;
 
   }
   
   data = EEPROMread(KEY_ADDRESS-3);		// check if valid data has been stored in EEPROM
   array_index=0;
   // clear watchdog timer, just in case
   WDR();
   if (data == KEY){
   	 index = 121;
	 while (array_index < 8){
	  mix_channelsD_L[array_index] = EEPROMread(index);
	  index++;
	  array_index++;
	  }
	
	  array_index=0;
	  // clear watchdog timer, just in case
	  WDR();
	
	while (array_index < 8){
	  mix_channelsD_R[array_index] = EEPROMread(index);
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
	  
	  array_index=0;
	  // clear watchdog timer, just in case
	  WDR();
	    
	while (array_index < 8){
	  mix_gainD_R[array_index] = EEPROMread(index);
	  index++;
	  array_index++;
	  }
	
	source_D = EEPROMread(index);
 	if (source_D == 255)
	   source_D = AES110;
 
	}
}
/*************************************************************/
void SAVE_MODE_IN_EEPROM(void)
{
 UART0_disable();
 
 // Store key information, if startup does not read 0xAA at address 230 do not allow information to be read from EEPROM
   	while (EEPROMwrite(KEY_ADDRESS_MODE, KEY))
		WDR();
	
	WDR();
 	SAVE_DATA(MODE_ADDRESS, mode);
	WDR();
	SAVE_DATA(OUTPUT_ADDRESS, output);
	WDR();
	SAVE_DATA(DIM_ADDRESS, dim_level);
	WDR();
	SAVE_DATA(SPEAKER_ADDRESS, speaker);
	WDR();
	SAVE_DATA(OUTPUT4_ADDRESS, output4_settings);
	WDR();
	SAVE_DATA(REFERENCE_ADDRESS, reference);
	WDR();
	SAVE_DATA(CALIBRATION_ADDRESS, cal_level);
	WDR();
	SAVE_DATA(DIALNORM_ADDRESS, dialnorm_settings);
	WDR();
	SAVE_DATA(VOLUME_SETUP_ADDRESS, volume_setup_level);
	WDR();

	
 UART0_enable();
 
}
/*************************************************************/
void SAVE_ASSIGN_IN_EEPROM(void)
{
 
 // Store key information, if startup does not read 0xAA at address 200 do not allow information to be read from EEPROM
   	while (EEPROMwrite(KEY_ASSIGN_ADDRESS, KEY))
		WDR();
	
	WDR();
 	SAVE_DATA(ASSIGN1_ADDRESS, assignment1);
	WDR();
	SAVE_DATA(ASSIGN2_ADDRESS, assignment2);
	WDR();
	SAVE_DATA(ASSIGN3_ADDRESS, assignment3);
	WDR();
	SAVE_DATA(ASSIGN4_ADDRESS, assignment4);
	WDR();
	
}
/*************************************************************/
void RECALL_ASSIGN_FROM_EEPROM(void)
{
 unsigned char data;
 
 data = EEPROMread(KEY_ASSIGN_ADDRESS);		// check if valid data has been stored in EEPROM
 
 if (data == KEY){
 	WDR();
	assignment1 = EEPROMread(ASSIGN1_ADDRESS);
	WDR();
	assignment2 = EEPROMread(ASSIGN2_ADDRESS);
	WDR();
	assignment3 = EEPROMread(ASSIGN3_ADDRESS);
	WDR();
	assignment4 = EEPROMread(ASSIGN4_ADDRESS);
	WDR();
	}
}
/*************************************************************/
void RECALL_MODE_FROM_EEPROM(void)
{
 unsigned char data;
 
 data = EEPROMread(KEY_ADDRESS_MODE);		// check if valid data has been stored in EEPROM
 
 if (data == KEY){
 	WDR();
	mode = EEPROMread(MODE_ADDRESS);
	WDR();
	output = EEPROMread(OUTPUT_ADDRESS);
	WDR();
	dim_level = EEPROMread(DIM_ADDRESS);
	WDR();
	speaker = EEPROMread(SPEAKER_ADDRESS);
	WDR();
	output4_settings = EEPROMread(OUTPUT4_ADDRESS);
	WDR();
	reference = EEPROMread(REFERENCE_ADDRESS);
	WDR();
	cal_level = EEPROMread(CALIBRATION_ADDRESS);
	WDR();
	dialnorm_settings = EEPROMread(DIALNORM_ADDRESS);
	WDR();
	volume_setup_level = EEPROMread(VOLUME_SETUP_ADDRESS);
	volume = volume_setup_level;
	ext_volume = volume;
	WDR();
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
