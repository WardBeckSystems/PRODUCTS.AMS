#include <iom128v.h>	//The ATMEGA128 header file supplied by ICC AVR
#include <macros.h>		//The Asm-to-C header file for common functions such as NOP, WDR etc.
#include <eeprom.h>		//The EEPROM read and write functions

#define AES75						1
#define AES110						2
#define ANALOG						3
#define SDI12						4
#define SDI34						5
#define ASSIGNS						0
#define INTERNAL					0
#define HD							0
#define SD							1

#define NO							0
#define YES							1

#define SET1_ANALOG					10
#define SET1_AES75					11
#define SET1_AES110					12
#define SET1_SDI12					13
#define SET1_SDI34					14
#define SET2_ANALOG					15
#define SET2_AES75					16
#define SET2_AES110					17
#define SET2_SDI12					18
#define SET2_SDI34					19
#define SET3_ANALOG					20
#define SET3_AES75					21
#define SET3_AES110					22
#define SET3_SDI12					23
#define SET3_SDI34					24

#define SET1						1
#define SET2						2
#define SET3						3
#define SET4						4

#define MODE1				 1
#define MODE2				 2
#define MODE3				 3
#define MODE4				 4
#define MODE5				 5

#define LEFT						0
#define RIGHT						1
#define LEFT_AND_RIGHT				2
#define LEFT_PLUS_RIGHT				3
#define LEFT_AND_RIGHT_OFF			255
#define NOT_APPLICABLE				255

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
#define NULL						0x00
#define DASH						0x2D
#define F_SLASH						0x2F
#define PLUS						0x2B
#define OMEGA						0x12

#define INFORMATION_SCREEN			0
#define SOURCE_SCREEN				1
#define PRESET_SCREEN				3
#define VOLUME_SCREEN				10
#define LEFT_MIX_SCREEN				11
#define RIGHT_MIX_SCREEN			12
#define VOICE_OVER_SCREEN			13

#define PRESET_MASK			 0xA9

#define PRESETA						0
#define PRESETB						1
#define PRESETC						2
#define PRESETD						3
#define NO_PRESET					255

#define SYSTEM_SETUP_SCREEN			100
#define SETUP_SCREEN				101
#define INPUT_SCREEN				102
#define ASSIGN_SETUP_SCREEN			103
#define VERSION_SCREEN				104
#define EXIT_SCREEN					105

#define NO_ACTIVITY_THRESHOLD   10000
#define CHANGE_COMMUNICATION_THRESHOLD   1000

#define Audio_Offset 		 0
#define Preset_Offset		 7

extern unsigned char mode5_input_source;
extern unsigned char source;
extern unsigned char aes75_enabled, aes110_enabled, analog_enabled;
extern unsigned char sdi12_enabled, sdi34_enabled;
extern unsigned char inputs_enabled;
extern unsigned char refresh;
extern unsigned char screen, screen_display;
extern unsigned char audio_source_max, audio_source_min;
extern unsigned char analog_available;
extern unsigned char mode;
extern unsigned char mode5_setup;
extern unsigned char input_refresh;
extern unsigned int activity_counter;
extern unsigned char communication_mode;
extern unsigned char preset;
extern unsigned char input;
extern unsigned char preset_tally;
extern unsigned char input_number;
extern unsigned char preset_selector;
extern unsigned int communication_monitor_counter;
extern unsigned char preset_index;
extern unsigned char command1, command2;
extern unsigned char mix_channelsA_Ldata;
extern unsigned char mix_channelsB_Ldata;
extern unsigned char mix_channelsC_Ldata;
extern unsigned char mix_channelsD_Ldata;
extern unsigned char mix_channelsA_Rdata;
extern unsigned char mix_channelsB_Rdata;
extern unsigned char mix_channelsC_Rdata;
extern unsigned char mix_channelsD_Rdata;
extern unsigned char user_change;
extern unsigned char s_input_number;
extern unsigned char information_refresh;
extern unsigned char communication_refresh;
extern unsigned char HD_SD;
extern unsigned char voiceover, voiceover_tally;

extern void STORE_MIX_CHANNELS_VALUESA_L(unsigned char data1);
extern void STORE_MIX_CHANNELS_VALUESB_L(unsigned char data1);
extern void STORE_MIX_CHANNELS_VALUESC_L(unsigned char data1);
extern void STORE_MIX_CHANNELS_VALUESD_L(unsigned char data1);

extern void STORE_MIX_CHANNELS_VALUESA_R(unsigned char data1);
extern void STORE_MIX_CHANNELS_VALUESB_R(unsigned char data1);
extern void STORE_MIX_CHANNELS_VALUESC_R(unsigned char data1);
extern void STORE_MIX_CHANNELS_VALUESD_R(unsigned char data1);

extern void REFRESH_MIX_OUTPUT_LEDSA_L(void);
extern void REFRESH_MIX_OUTPUT_LEDSB_L(void);
extern void REFRESH_MIX_OUTPUT_LEDSC_L(void);
extern void REFRESH_MIX_OUTPUT_LEDSD_L(void);

extern void REFRESH_MIX_OUTPUT_LEDSA_R(void);
extern void REFRESH_MIX_OUTPUT_LEDSB_R(void);
extern void REFRESH_MIX_OUTPUT_LEDSC_R(void);
extern void REFRESH_MIX_OUTPUT_LEDSD_R(void);

extern void SAVE_INPUT_SOURCE_INFORMATION(void);
extern void PROCESS_AUDIO_SOURCE(unsigned char audio_source1);
extern void PROCESS_PRESET_SOURCES(void);
extern unsigned char OUTPUT_LEDS(unsigned char data, unsigned char mask);

void MODE3_PUSHBUTTON(unsigned char data);

/***************************************************************/
void MODE3_PUSHBUTTON(unsigned char data)
{
 //else if (mode == MODE3){
  if (input_refresh == YES){
 	switch (screen){
	case SOURCE_SCREEN:			// different source inputs
		 //screen_display = SOURCE_SCREEN;	 // display the source screen
		 activity_counter = 0;		//reset the counter for supplementary screens
		 
		 communication_monitor_counter = 0;
		 communication_mode = SOURCE_SCREEN;
		 	
		 // as you enter the screen assume voiceover is activated until deactivated by input 4
		 input |= 0x06;	 	 		// turn on input 1 and 2
		 if (voiceover == YES)		
		 	input |= 0x40;	  		// turn on input 4
			
 		 if ((data & 0x02) != 0){ 	// input 4
 	   	 	screen = VOICE_OVER_SCREEN;	 //next time in go to voiceover screen
		 	screen_display = VOICE_OVER_SCREEN;	 // display the voiceover screen
 	   	 	refresh = YES;
			activity_counter = 0;
			
			communication_monitor_counter = 0;
		 	communication_mode = VOICE_OVER_SCREEN;
		 
			if (voiceover == YES){
			   input &= ~0x40;	  	// turn off input 4
			   voiceover = NO;
			   voiceover_tally = 0;
			   }
			else if (voiceover == NO){
			   input |= 0x40;  	    // turn on input 4
			   voiceover = YES;
			   voiceover_tally = 0x40;
			   }
		 }
/* 		 if ((data & 0x08) != 0){ 	// input 3
 	   	 	preset = 0;
		    input &= ~0xA9;
		    preset_tally = 0;  				 // clear presets
			
			if ((input & 0x10) == 0){
			   input |= 0x10;	 // turn on input 3
			   input &= ~0x46;	 // turn off input 1,2 and 4
			   input_number = NO3;
			}
		  }
 		 if ((data & 0x20) != 0){ 	// input 2
		 	preset = 0;
		    input &= ~0xA9;
		    preset_tally = 0;  				 // clear presets
			
			if ((input & 0x04) == 0){
			   input |= 0x04;	 // turn on input 2
			   input &= ~0x02;	 // turn off input 1
			   input_number = NO2;
			}
		 }
 		 if ((data & 0x40) != 0){ 	// input 1
		 	preset = 0;
		    input &= ~0xA9;
		    preset_tally = 0;  				 // clear presets
			
			if ((input & 0x02) == 0){
			   input |= 0x02;	 // turn on input 1
			   input &= ~ 0x04;	 // turn off input 2
			   input_number = NO1;
			}
		 }*/
 		 
		 // PRESET CHANGES
		 
		 //if (format > PCM){
		    
			if ((data & 0x01) != 0){	 // preset D
		 	   screen = PRESET_SCREEN;	 //next time in go to preset select screen
		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
 	   	 	   //information_refresh = YES; // send preset information
		 	   
			   communication_mode = PRESET_SCREEN;
		 
			   if ((input & 0x80) == 0){
			   	  input |=  0x80;	  	 // turn on preset D
			   	  input &= ~0x29;    	 // turn off input A-C
			   	  preset = chD;
			   	  preset_tally = input & PRESET_MASK;
			   	  }
		 	}
		 	if ((data & 0x04) != 0){ 	// preset C
 	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
 	   	 	   //information_refresh = YES; // send preset information
		 	   
			   communication_mode = PRESET_SCREEN;
		 
			   if ((input & 0x20) == 0){
			   	  input |=  0x20;	  	 // turn on preset C
			   	  input &= ~0x89;    	 // turn off input A,B,D
			   	  preset = chC;
			   	  preset_tally = input & PRESET_MASK;
			   	  }
		 	}
		 	if ((data & 0x10) != 0){ 	// preset B
 	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
 	   	 	   //information_refresh = YES; // send preset information
		 	   
			   communication_mode = PRESET_SCREEN;
		 
			   if ((input & 0x08) == 0){
			   	  input |=  0x08;	  	 // turn on preset B
			   	  input &= ~0xA1;    	 // turn off input A,C,D
			   	  preset = chB;
			   	  preset_tally = input & PRESET_MASK;
			   	  }
		 	}
		 	if ((data & 0x80) != 0){ 	// preset A
 	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
 	   	 	   //information_refresh = YES; // send preset information
		 	   
			   communication_mode = PRESET_SCREEN;
		 
			   if ((input & 0x01) == 0){
			   	  input |=  0x01;	  	 // turn on preset A
			   	  input &= ~0xA8;    	 // turn off input B-D
			   	  preset = chA;
			   	  preset_tally = input & PRESET_MASK;
			   	  }
		    }
		 //}
		 /*else{	  // if the format is PCM or NO LOCK, the presets are not applicable
		   	//information_refresh = YES; // send preset information
		 	input &= ~0xA9;    	 // turn off input A-D
			preset = 0;
			preset_tally = input & PRESET_MASK;
			}*/   	
			
		 SAVE_INPUT_SOURCE_INFORMATION();
		 break;
		 
	case VOICE_OVER_SCREEN:			// different source inputs
		 // as you enter the screen assume voiceover is activated until deactivated by input 4
		 input |= 0x06;	 	 		// turn on input 1 and 2
		 if (voiceover == YES)		
		 	input |= 0x40;	  		// turn on input 4
			
 		 if ((data & 0x02) != 0){ 	// input 4
 	   	 	screen = VOICE_OVER_SCREEN;	 //next time in go to voiceover screen
		 	screen_display = VOICE_OVER_SCREEN;	 // display the voiceover screen
 	   	 	refresh = YES;
			activity_counter = 0;
		    
			communication_mode = VOICE_OVER_SCREEN;
		    communication_monitor_counter = 0;
		 
			if (voiceover == YES){
			   input &= ~0x40;	  	// turn off input 4
			   voiceover = NO;
			   voiceover_tally = 0;
			   }
			else if (voiceover == NO){
			   input |= 0x40;  	    // turn on input 4
			   voiceover = YES;
			   voiceover_tally = 0x40;
			   }
		 }
/* 		 if ((data & 0x08) != 0){ 	// input 3
 	   	 	preset = 0;
		    input &= ~0xA9;
		    preset_tally = 0;  				 // clear presets
			
			if ((input & 0x10) == 0){
			   input |= 0x10;	 // turn on input 3
			   input &= ~0x46;	 // turn off input 1,2 and 4
			   input_number = NO3;
			}
		  }
 		 if ((data & 0x20) != 0){ 	// input 2
		 	preset = 0;
		    input &= ~0xA9;
		    preset_tally = 0;  				 // clear presets
			
			if ((input & 0x04) == 0){
			   input |= 0x04;	 // turn on input 2
			   input &= ~0x02;	 // turn off input 1
			   input_number = NO2;
			}
		 }
 		 if ((data & 0x40) != 0){ 	// input 1
		 	preset = 0;
		    input &= ~0xA9;
		    preset_tally = 0;  				 // clear presets
			
			if ((input & 0x02) == 0){
			   input |= 0x02;	 // turn on input 1
			   input &= ~ 0x04;	 // turn off input 2
			   input_number = NO1;
			}
		 }*/
 		 
		 // PRESET CHANGES
		 
		 //if (format > PCM){
		    
			if ((data & 0x01) != 0){	 // preset D
		 	   screen = PRESET_SCREEN;	 //next time in go to preset select screen
		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
 	   	 	   //information_refresh = YES; // send preset information
		 	   
			   communication_mode = PRESET_SCREEN;
		       
			   if ((input & 0x80) == 0){
			   	  input |=  0x80;	  	 // turn on preset D
			   	  input &= ~0x29;    	 // turn off input A-C
			   	  preset = chD;
			   	  preset_tally = input & PRESET_MASK;
			   	  }
		 	}
		 	if ((data & 0x04) != 0){ 	// preset C
 	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
 	   	 	   //information_refresh = YES; // send preset information
		 	   
			   communication_mode = PRESET_SCREEN;
		       
			   if ((input & 0x20) == 0){
			   	  input |=  0x20;	  	 // turn on preset C
			   	  input &= ~0x89;    	 // turn off input A,B,D
			   	  preset = chC;
			   	  preset_tally = input & PRESET_MASK;
			   	  }
		 	}
		 	if ((data & 0x10) != 0){ 	// preset B
 	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
 	   	 	   //information_refresh = YES; // send preset information
		 	   
			   communication_mode = PRESET_SCREEN;
		       
			   if ((input & 0x08) == 0){
			   	  input |=  0x08;	  	 // turn on preset B
			   	  input &= ~0xA1;    	 // turn off input A,C,D
			   	  preset = chB;
			   	  preset_tally = input & PRESET_MASK;
			   	  }
		 	}
		 	if ((data & 0x80) != 0){ 	// preset A
 	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
 	   	 	   //information_refresh = YES; // send preset information
		 	   
			   communication_mode = PRESET_SCREEN;
		       
			   if ((input & 0x01) == 0){
			   	  input |=  0x01;	  	 // turn on preset A
			   	  input &= ~0xA8;    	 // turn off input B-D
			   	  preset = chA;
			   	  preset_tally = input & PRESET_MASK;
			   	  }
		    }
		 //}
		 /*else{	  // if the format is PCM or NO LOCK, the presets are not applicable
		   	//information_refresh = YES; // send preset information
		 	input &= ~0xA9;    	 // turn off input A-D
			preset = 0;
			preset_tally = input & PRESET_MASK;
			}  	*/
			
		 SAVE_INPUT_SOURCE_INFORMATION();
		 break;
	case PRESET_SCREEN:			// different mix inputs
		 activity_counter = 0;
		 screen_display = PRESET_SCREEN;	 // display the source screen
 		 //refresh = YES;	   //you must update the screen to acknowledge the change
		 //information_refresh = YES; // send preset information
		 
		 communication_mode = PRESET_SCREEN;
		 communication_monitor_counter = 0;
		       
 		 if ((data & 0x01) != 0){	// preset D
 	   	 	refresh = YES;	   //you must update the screen to acknowledge the change
		 	if ((input & 0x80) == 0){
			   input |=  0x80;	  	 // turn on preset D
			   input &= ~0x29;    	 // turn off input A-C
			   preset = chD;
			   preset_tally = input & PRESET_MASK;
			   }
		 }
 		 if ((data & 0x04) != 0){ 	// preset C
 	   	 	refresh = YES;	   //you must update the screen to acknowledge the change
		 	if ((input & 0x20) == 0){
			   input |=  0x20;	  	 // turn on preset C
			   input &= ~0x89;    	 // turn off input A,B,D
			   preset = chC;
			   preset_tally = input & PRESET_MASK;
			   }
		 }
 		 if ((data & 0x10) != 0){ 	// preset B
 	   	 	refresh = YES;	   //you must update the screen to acknowledge the change
		 	if ((input & 0x08) == 0){
			   input |=  0x08;	  	 // turn on preset B
			   input &= ~0xA1;    	 // turn off input A,C,D
			   preset = chB;
			   preset_tally = input & PRESET_MASK;
			   }
		 }
 		 if ((data & 0x80) != 0){ 	// preset A
 	   	 	refresh = YES;	   //you must update the screen to acknowledge the change
		 	if ((input & 0x01) == 0){
			   input |=  0x01;	  	 // turn on preset A
			   input &= ~0xA8;    	 // turn off input B-D
			   preset = chA;
			   preset_tally = input & PRESET_MASK;
			   }
		 }
		 
		 // SOURCE CHANGES
		 input |= 0x06;	 	 		// turn on input 1 and 2
		 
		 if ((data & 0x02) != 0){ 	// input 4
 	   	 	screen = VOICE_OVER_SCREEN;	 //next time in go to voiceover screen
		 	screen_display = VOICE_OVER_SCREEN;	 // display the voiceover screen
 	   	 	activity_counter = 0;
			refresh = YES;	   //you must update the screen to acknowledge the change
		 	
			communication_mode = VOICE_OVER_SCREEN;
		    communication_monitor_counter = 0;
		 
			if (voiceover == YES){
			   input &=  ~0x40;	 // turn off input 4
			   voiceover = NO;
			   voiceover_tally = 0;
			   }
			else if (voiceover == NO){
			   input |= 0x40;  	 // turn on input 4
			   voiceover = YES;
			   voiceover_tally = 0x40;
			   }
		 }
/*		 if ((data & 0x08) != 0){ 	// input 3
 	   	 	screen = SOURCE_SCREEN;	   //next time in go to source input screen
		 	screen_display = SOURCE_SCREEN;	 // display the source screen
		 	preset = 0;
		    input &= ~0xA9;
		    preset_tally = 0;  				 // clear presets
			
			if ((input & 0x10) == 0){
			   input |= 0x10;	 // turn on input 3
			   input &= ~0x46;	 // turn off input 1,2 and 4
			   input_number = NO3;
			   }
		  }
 		 if ((data & 0x20) != 0){ 	// input 2
		 	screen = SOURCE_SCREEN;	   //next time in go to source input screen
		 	screen_display = SOURCE_SCREEN;	 // display the source screen
		 	preset = 0;
		    input &= ~0xA9;
		    preset_tally = 0;  				 // clear presets
			
			if ((input & 0x04) == 0){
			   input |= 0x04;	 // turn on input 2
			   input &= ~0x02;	 // turn off input 1
			   input_number = NO2;
			   }
		 }
 		 if ((data & 0x40) != 0){ 	// input 1
		 	screen = SOURCE_SCREEN;	   //next time in go to source input screen
		    screen_display = SOURCE_SCREEN;	 // display the source screen
		 	preset = 0;
		    input &= ~0xA9;
		    preset_tally = 0;  				 // clear presets
			
			if ((input & 0x02) == 0){
			   input |= 0x02;	 // turn on input 1
			   input &= ~ 0x04;	 // turn off input 2
			   input_number = NO1;
			   }
		 }*/
		 break;
	
	case LEFT_MIX_SCREEN:
		 refresh = YES;	   //you must update the screen to acknowledge the change
		 
		 communication_mode = LEFT_MIX_SCREEN;
		 
		 if (preset_index == PRESETA){
			STORE_MIX_CHANNELS_VALUESA_L(data);
			REFRESH_MIX_OUTPUT_LEDSA_L();
			command1 = mix_channelsA_Ldata;
			}
		 
		 if (preset_index == PRESETB){
		 	STORE_MIX_CHANNELS_VALUESB_L(data);
			REFRESH_MIX_OUTPUT_LEDSB_L();
			command1 = mix_channelsB_Ldata;
			}
		 
		 if (preset_index == PRESETC){
		 	STORE_MIX_CHANNELS_VALUESC_L(data);
			REFRESH_MIX_OUTPUT_LEDSC_L();
			command1 = mix_channelsC_Ldata;
			}
		 
		 if (preset_index == PRESETD){
		 	STORE_MIX_CHANNELS_VALUESD_L(data);
			REFRESH_MIX_OUTPUT_LEDSD_L();
			command1 = mix_channelsD_Ldata;
			}
			
		 user_change = YES;		   // do not show the MIX SETUP window
		 		  
		 break;
	
	case SETUP_SCREEN:
		 // if in SETUP the pushbuttons will do nothing
		 break;
	
	case SYSTEM_SETUP_SCREEN:
		 // if in SYSTEM SETUP the pushbuttons will do nothing
		 break;
	
	case ASSIGN_SETUP_SCREEN:
		 // if in ASSIGN SETUP the pushbuttons will do nothing
		 break;
		 
	case VERSION_SCREEN:
		 // if in VERSION the pushbuttons will do nothing
		 break;
	
/*	case FAVOURITE_SCREEN:
		 // if in FAVOURITE the pushbuttons will do nothing
		 break;*/
		 	 
	case RIGHT_MIX_SCREEN:
		 refresh = YES;	   //you must update the screen to acknowledge the change
		 
		 communication_mode = RIGHT_MIX_SCREEN;
		 
		 if (preset_index == PRESETA){
			STORE_MIX_CHANNELS_VALUESA_R(data);
			REFRESH_MIX_OUTPUT_LEDSA_R();
			command2 = mix_channelsA_Rdata;
			}
		 if (preset_index == PRESETB){
		    STORE_MIX_CHANNELS_VALUESB_R(data);
			REFRESH_MIX_OUTPUT_LEDSB_R();
			command2 = mix_channelsB_Rdata;
			}
		 if (preset_index == PRESETC){
		 	STORE_MIX_CHANNELS_VALUESC_R(data);
			REFRESH_MIX_OUTPUT_LEDSC_R();
			command2 = mix_channelsC_Rdata;
			}
		 if (preset_index == PRESETD){
		 	STORE_MIX_CHANNELS_VALUESD_R(data);
			REFRESH_MIX_OUTPUT_LEDSD_R();
			command2 = mix_channelsD_Rdata;
			}
			
		 user_change = YES;		   // do not show the MIX SETUP window
		 		  
		 break;
		 
	default:			// different source inputs
 		 refresh = YES;	   //you must update the screen to acknowledge the change
		 //PROCESS_AUDIO_SOURCE(source);
		 input |= 0x06;	 	 		// turn on input 1 and 2
		 if (voiceover == YES)		
		 	input |= 0x40;	  		// turn on input 4
		   
		// if (format > PCM){
		    
			if ((data & 0x01) != 0){	 // preset D
		 	   screen = PRESET_SCREEN;	 //next time in go to preset select screen
		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
 	   	 	   //information_refresh = YES; // send preset information
		 	   refresh = YES;
			   activity_counter = 0;
			   
			   communication_mode = PRESET_SCREEN;
		 	   communication_monitor_counter = 0;
		 
			   if ((input & 0x80) == 0){
			   	  input |=  0x80;	  	 // turn on preset D
			   	  input &= ~0x29;    	 // turn off input A-C
			   	  preset = chD;
			   	  preset_tally = input & PRESET_MASK;
			   	  }
		 	}
		 	if ((data & 0x04) != 0){ 	// preset C
 	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
 	   	 	   //information_refresh = YES; // send preset information
		 	   
			   communication_mode = PRESET_SCREEN;
		 	   communication_monitor_counter = 0;
		 
			   if ((input & 0x20) == 0){
			   	  input |=  0x20;	  	 // turn on preset C
			   	  input &= ~0x89;    	 // turn off input A,B,D
			   	  preset = chC;
			   	  preset_tally = input & PRESET_MASK;
			   	  }
		 	}
		 	if ((data & 0x10) != 0){ 	// preset B
 	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
 	   	 	   //information_refresh = YES; // send preset information
		 	   
			   communication_mode = PRESET_SCREEN;
		 	   communication_monitor_counter = 0;
		 
			   if ((input & 0x08) == 0){
			   	  input |=  0x08;	  	 // turn on preset B
			   	  input &= ~0xA1;    	 // turn off input A,C,D
			   	  preset = chB;
			   	  preset_tally = input & PRESET_MASK;
			   	  }
		 	}
		 	if ((data & 0x80) != 0){ 	// preset A
 	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
 	   	 	   //information_refresh = YES; // send preset information
		 	   
			   communication_mode = PRESET_SCREEN;
		 	   communication_monitor_counter = 0;
		 
			   if ((input & 0x01) == 0){
			   	  input |=  0x01;	  	 // turn on preset A
			   	  input &= ~0xA8;    	 // turn off input B-D
			   	  preset = chA;
			   	  preset_tally = input & PRESET_MASK;
			   	  }
		    }
		 //}
		/* else{	  // if the format is PCM or NO LOCK, the presets are not applicable
		   	//information_refresh = YES; // send preset information
		 	input &= ~0xA9;    	 // turn off input A-D
			preset = 0;
			preset_tally = input & PRESET_MASK;
			}*/   	  
 		 
		 if ((data & 0x02) != 0){ 	// input 4
 	   	 	screen = VOICE_OVER_SCREEN;	 //next time in go to voiceover screen
		 	screen_display = VOICE_OVER_SCREEN;	 // display the voiceover screen
 	   	 	
			communication_mode = VOICE_OVER_SCREEN;
		 
			if (voiceover == YES){
			   input &= ~0x40;   // turn off input 4
			   voiceover = NO;
			   voiceover_tally = 0;
			   }
			else if (voiceover == NO){
			   input |=  0x40;	 // turn on input 4
			   voiceover = YES;
			   voiceover_tally = 0x40;
			   }
		 }
/*		 if ((data & 0x08) != 0){ 	// input 3
 	   	 	screen = SOURCE_SCREEN;	   //next time in go to source input screen
		 	screen_display = SOURCE_SCREEN;	 // display the source screen
		 	preset = 0;
		 	input &= ~0xA9;
			preset_tally = 0;  				 // clear presets
			if ((input & 0x10) == 0){
			   input |= 0x10;	 // turn on input 3
			   input &= ~0x46;	 // turn off input 1,2 and 4
			   input_number = NO3;
			   }
		  }
 		 if ((data & 0x20) != 0){ 	// input 2
		 	screen = SOURCE_SCREEN;	   //next time in go to source input screen
		 	screen_display = SOURCE_SCREEN;	 // display the source screen
		 	preset = 0;
		 	input &= ~0xA9;
			preset_tally = 0;  				 // clear presets
			if ((input & 0x04) == 0){
			   input |= 0x04;	 // turn on input 2
			   input &= ~0x02;	 // turn off input 1
			   input_number = NO2;
			   }
		 }
 		 if ((data & 0x40) != 0){ 	// input 1
		 	screen = SOURCE_SCREEN;	   //next time in go to source input screen
		    screen_display = SOURCE_SCREEN;	 // display the source screen
		 	preset = 0;
		 	input &= ~0xA9;
			preset_tally = 0;  				 // clear presets
			if ((input & 0x02) == 0){
			   input |= 0x02;	 // turn on input 1
			   input &= ~ 0x04;	 // turn off input 2
			   input_number = NO1;
			   }
		 }*/
		SAVE_INPUT_SOURCE_INFORMATION();
		}
 	PORTA = OUTPUT_LEDS(input, 0xFF);
 	input_refresh = NO;
 	}
  }
