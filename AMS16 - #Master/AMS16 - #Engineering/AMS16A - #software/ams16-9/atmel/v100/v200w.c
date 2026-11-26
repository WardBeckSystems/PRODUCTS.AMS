//Ams8-5 V2.00 Standard for AMS8-1 Main Board Revision
//September 20, 2007

//128K of Program Flash
//4k of EEPROM and SRAM

//Added a menu option for volume level upon startup

#include <iom128v.h>	//The ATMEGA128 header file supplied by ICC AVR
#include <macros.h>		//The Asm-to-C header file for common functions such as NOP, WDR etc.
#include <eeprom.h>		//The EEPROM read and write functions

/*******************************************************************/
/*	These are declarations of Constants 			   			   */
/*******************************************************************/
/* number of characters per line in display 8 CHARACTERS PLUS NULL*/
 
#define N 	 				 9	   
#define PUSHBUTTON_MASK 	 0xFF
#define PUSHBUTTON_MASK2 	 0x13
#define PUSHBUTTON_MASK3	 0x28
#define PRESET_MASK			 0xA9
#define UART_RECEIVE_BUFFER	 64
#define UART_RECEIVE_BUFFER_SIZE UART_RECEIVE_BUFFER+1
#define RX_BUFFER			 19
#define RX_BUFFER_SIZE		 RX_BUFFER+1
#define MODE1				 1
#define MODE2				 2
#define MODE3				 3
#define MODE4				 4
#define MODE5				 5
#define MODE_MAX			 MODE4

#define REVISION1			 NO1
#define REVISION2			 NO0
#define REVISION3			 NO0
#define REVISION4			 NO4

#define SD_FORMAT			1
#define HD_FORMAT			2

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
#define CAL_MIN 		   		 41
#define CAL_START_UP			 41
#define CAL_HUND_START			 0
#define CAL_TENS_START			 4
#define CAL_ONES_START			 1
#define CALIBRATION_MAX		   	 20
#define CALIBRATION_MIN 		 0
#define CALIBRATION_START_UP	 0

#define AUDIO_SOURCE_MAX   		AES110
#define AUDIO_SOURCE_MIN   		AES75
#define REFERENCE_Max      		AES110
#define REFERENCE_Min      		INTERNAL
#define backlight_on	   		5
#define backlight_off	   		5
#define PRESET_DEBOUNCE   	  	9000
#define PUSHBUTTON_DEBOUNCE     255
#define ENCODER_MAX		   	    254

#define Communication_Counter   6000
//#define Transmit_Counter	  	200
//#define Transmit_Counter	  	100
//#define Transmit_Counter	  	50
#define Transmit_Counter	  	25

#define Audio_Level_Offset 	 	0
#define Audio_Level_Step   	 	2.55
#define UP				   	    1
#define DOWN			   	    2
#define NO_ACTIVITY_THRESHOLD   5000
#define SOURCE_CHANGE_THRESHOLD 50000*6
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

#define SETUP_SEQUENCE			0x03

#define MODE_ADDRESS			KEY_ADDRESS_MODE-1
#define OUTPUT_ADDRESS			KEY_ADDRESS_MODE-2
#define DIM_ADDRESS				KEY_ADDRESS_MODE-3
#define SPEAKER_ADDRESS			KEY_ADDRESS_MODE-4
#define MONITOR_ADDRESS			KEY_ADDRESS_MODE-5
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
#define SUMMING_MODE_ADDRESS	KEY_ADDRESS_MODE-17
#define MULTI_MODE_ADDRESS		KEY_ADDRESS_MODE-18
#define MONITOR_SELECT_ADDRESS	KEY_ADDRESS_MODE-19
#define SECOND_KEY_ADDRESS		KEY_ADDRESS_MODE-20

#define ASSIGN1_ADDRESS			KEY_ASSIGN_ADDRESS-1
#define ASSIGN2_ADDRESS			KEY_ASSIGN_ADDRESS-2
#define ASSIGN3_ADDRESS			KEY_ASSIGN_ADDRESS-3
#define ASSIGN4_ADDRESS			KEY_ASSIGN_ADDRESS-4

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
#define QUESTION					0x3F

#define VOLUME_BAR					0x7F
#define VOLUME_BAR1					0x81
#define VOLUME_BAR2					0x82
#define VOLUME_BAR3					0x83
#define VOLUME_BAR4					0x84
#define VOLUME_BAR5					0x85
#define OMEGA						0x12

#define NO							0
#define YES							1
#define LEFT						0
#define RIGHT						1
#define LEFT_AND_RIGHT				2
#define LEFT_PLUS_RIGHT				3
#define LEFT_AND_RIGHT_OFF			255
#define NOT_APPLICABLE				255
#define ADD							1
#define DELETE						0
#define ON							1
#define OFF							0
#define SPEAKER						1
#define LEFT_RIGHT_OUTPUT			0

#define FIXED						1
#define VARIABLE					0

#define AES75						1
#define AES110						2
#define ANALOG						3
#define SDI12						4
#define SDI34						5
#define ASSIGNS						0
#define INTERNAL					0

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

#define	NO_LOCK						0
#define PCM							1
#define DOLBYDIGITAL				2
#define DOLBYE						3

#define CONFIGURATION				0
#define DIALNORM					1
#define FRAMERATE					2
#define DATARATE					3
#define BITDEPTH					4
#define SAMPLERATE					5
#define DOLBYBITSTREAM				6
#define DOLBYSURROUND				7
#define CENTERMIX					8
#define SURROUNDMIX					9
#define RFMODULATION				10
#define MIXLEVEL					11
#define ROOMTYPE					12
#define ORIGINALBITSTREAM			13
#define COPYRIGHT					14
#define STEREODOWNMIX				15
#define LTRTSURROUND				16
#define LTRTCENTER					17
#define LOROCENTER					18
#define LOROSURROUND				19
#define DOLBYSURROUNDEX				20
#define DOLBYHEADPHONE				21
#define ADCONVERTER					22
#define DYNAMICRANGE				23
#define COMPRESSION					24
#define DCHIGHPASS					25
#define BANDWIDTHLOWPASS			26
#define LFELOWPASS					27
#define SURROUND3DBATTN				28
#define SURROUND90PHASE				29
#define BEGINGAIN					30
#define ENDGAIN						31

#define PROGRAM1					1
#define PROGRAM2					2
#define PROGRAM3					3
#define PROGRAM4					4
#define PROGRAM5					5
#define PROGRAM6					6
#define PROGRAM7					7
#define PROGRAM8					8

#define GENERAL_COM					0
#define VOLUME_COM					1
#define FAVOURITE_COM				2
#define LEFT_MIX_COM				3
#define RIGHT_MIX_COM				4
#define SETUP_COM					5

#define INFORMATION_SCREEN			0
#define SOURCE_SCREEN				1
#define PRESET_SCREEN				3
#define VOLUME_SCREEN				10
#define LEFT_MIX_SCREEN				11
#define RIGHT_MIX_SCREEN			12
#define VOICE_OVER_SCREEN			13

#define SYSTEM_SETUP_SCREEN			100
#define SETUP_SCREEN				101
#define VERSION_SCREEN				102
#define EXIT_SCREEN					103
#define INPUT_SCREEN				104
#define ASSIGN_SETUP_SCREEN			105

#define VERSION_DISPLAY_SCREEN		120
#define EXIT_VERSION_SCREEN			121

#define EXIT_METADATA_SCREEN		149
#define METADATA_ALL_SCREEN			150
//#define MIX_LEVEL_SCREEN			151
//#define DIAL_NORM_SCREEN			152
//#define DATA_RATE_SCREEN			153
//#define FRAME_RATE_SCREEN			154
#define INFORMATION1_SCREEN			151
#define INFORMATION2_SCREEN			152
#define INFORMATION3_SCREEN			153

#define EXIT_INPUT_SCREEN			170
#define AES75_DISPLAY_SCREEN		171
#define AES110_DISPLAY_SCREEN		172
#define ANALOG_DISPLAY_SCREEN		173
#define SDI12_DISPLAY_SCREEN		174
#define SDI34_DISPLAY_SCREEN		175

#define EXIT_SYSTEM_SCREEN			245
#define VOLUME_SETUP_SCREEN			246
#define OUTPUT_SCREEN				247
#define SPEAKER_SCREEN				248
#define CALIBRATION_SCREEN			249
#define MODE_SCREEN					250
#define REFERENCE_SCREEN			251
#define DIALNORM_SCREEN				252
#define MONITOR_SCREEN				253
#define DIM_SCREEN					254
#define FAVOURITE_SCREEN			255

#define PRESETA						0
#define PRESETB						1
#define PRESETC						2
#define PRESETD						3
#define NO_PRESET					255

#define PRESETD_MASK				0x01
#define PRESETC_MASK				0x04
#define PRESETB_MASK				0x10
#define PRESETA_MASK				0x80
#define INPUT12_MASK				0x40

#define CHANNEL1					0
#define CHANNEL2					1
#define CHANNEL3					2
#define CHANNEL4					3
#define CHANNEL5					4
#define CHANNEL6					5
#define CHANNEL7					6
#define CHANNEL8					7

#define AES75_1						0
#define AES75_2						1
#define AES75_3						2
#define AES75_4						3
#define AES110_1					4
#define AES110_2					5
#define AES110_3					6
#define AES110_4					7
#define ANALOG_1					8
#define ANALOG_2					9
#define ANALOG_3					10
#define ANALOG_4					11
#define SDI_1						12
#define SDI_2						13
#define SDI_3						14
#define SDI_4						15
#define SDI_5						16
#define SDI_6						17	 
#define SDI_7						18
#define SDI_8						19

#define ASSIGN1_SCREEN				0
#define ASSIGN2_SCREEN				1
#define ASSIGN3_SCREEN				2
#define ASSIGN4_SCREEN				3
#define EXIT_ASSIGN_SCREEN			4

#define SDI_SOURCE1					0x00
#define SDI_SOURCE2					0x01
#define SDI_SOURCE3					0x02
#define SDI_SOURCE4					0x03
#define SDI_SOURCE5					0x04
#define SDI_SOURCE6					0x05
#define SDI_SOURCE7					0x06
#define SDI_SOURCE8					0x07
#define SDI_BOARD_AVAILABLE			0x08

#define SDI_CARRIER_MASK			0x02
#define SDI_AUDIO_MASK				0x01

#define HD							0
#define SD							1

#define BIT15				0x8000
#define BIT14				0x4000
#define BIT13				0x2000
#define BIT12				0x1000
#define BIT11				0x0800
#define BIT10				0x0400
#define BIT9				0x0200
#define BIT8				0x0100

#define BIT7				0x80
#define BIT6				0x40
#define BIT5				0x20
#define BIT4				0x10
#define BIT3				0x08
#define BIT2				0x04
#define BIT1				0x02
#define BIT0				0x01

//#define AMS16_1
#define PRESET_MIN		NO1
#define PRESET_MAX		NO8

/*******************************************************************/
/*	These are declarations of Variables		   	   				   */
/*******************************************************************/
unsigned int com_counter0, transmit_counter0;
unsigned int com_counter1, transmit_counter1;

unsigned char data_available1 = YES, uart_tx_data1, uart_byte1 = 1;
unsigned char uart_received1, sdi_carrier_lock = 0, sdi_audio_lock = 0;
unsigned char sdi_data_in, sdi_check = 0, sdi_check_counter = 0;
unsigned char sdi_data_out1 = 0xF0, sdi_data_out2 = SDI_SOURCE1;
unsigned char sdi_format, sdi_format1;

unsigned char data_available0 = YES, uart_byte0 = GENERAL_COM, uart_byte0_next = GENERAL_COM, uart_received_dollar = YES;
unsigned char information_refresh = NO;
unsigned char uart_rx_buffer0[UART_RECEIVE_BUFFER_SIZE];
unsigned char uart_rx_index0 = UART_RECEIVE_BUFFER, uart_tx_index0 = 0, uart_received0 = 0;
unsigned char uart_tx_data0, uart_rx_data0, rx_index_temp0 = 0;
unsigned char tx_send_data0 = 0, rx_index0 = 0;
unsigned char uart_sort_data0 = 0, uart_new_data_sorted0 = 0;
unsigned char uart_received_POUND0 = NO, uart_received_DOLLAR0 = NO;
unsigned char translate_index0 = 0, POUND_index = 0, DOLLAR_index = 0;
unsigned char rx_buffer[RX_BUFFER_SIZE];

unsigned char mute=0, analog=0;
unsigned char pb_release, pb_counter;

unsigned char preset=0, preset_tally=0, preset_left_or_right = LEFT;
unsigned char preset_index = PRESETA;
unsigned int preset_counter;
unsigned char preset_selector = LEFT_AND_RIGHT_OFF;

unsigned char reference = INTERNAL;
unsigned char screen = INFORMATION_SCREEN, display = 0, source = SDI12, s_input_number = NO1, input = BIT0, input_number = NO1;
unsigned char psource = AES75;
unsigned char mode5_input_source;
unsigned char level=15, audio=0, volume=VOLUME_START_UP, refresh, mute_level = VOLUME_START_UP;
unsigned char volume_hundreds = VOL_HUND_START, volume_tens = VOL_TENS_START, volume_ones = VOL_ONES_START;
unsigned char volume_hundreds1 = VOL_HUND_START, volume_tens1 = VOL_TENS_START, volume_ones1 = VOL_ONES_START;

unsigned char ext_volume=GAIN_OFFSET;
unsigned char ext_volume_hundreds = VOL_HUND_START, ext_volume_tens = VOL_TENS_START, ext_volume_ones = VOL_ONES_START;
unsigned char ext_volume_hundreds1 = VOL_HUND_START, ext_volume_tens1 = VOL_TENS_START, ext_volume_ones1 = VOL_ONES_START;

unsigned char communication_mode = INFORMATION_SCREEN, communication_refresh;
unsigned int communication_monitor_counter;

unsigned char display_max = CONFIGURATION, display_min = COPYRIGHT;
unsigned char screen_display = INFORMATION_SCREEN;

unsigned int activity_counter;
unsigned char setup_sequence, setup = MODE_SCREEN;
unsigned char speaker = ON, pspeaker, mode = MODE1, setup_screen_mode = MODE1, output = FIXED;

unsigned char pushbuttons, pb=NO, led_refresh=NO, leds, input_refresh=YES;
unsigned char assigns_input_source=1, aes75_input_source=1, aes110_input_source=1, sdi12_input_source=1, sdi34_input_source=1;
unsigned char audio_source_max = AES110, audio_source_min = AES75;
unsigned char assign_source = AES75, assign_input = NO1;
unsigned char analog_input_source = 1, analog_available = NO;

unsigned char dialnorm_settings = YES;
unsigned char format = NO_LOCK, dialnorm = 100, configuration=0, speaker_mute=NO;
unsigned char format1 = NO_LOCK, dialnorm1 = 100, configuration1 = 0;
unsigned char reference_lock = YES;
unsigned char mixlevel = 5, mixlevel1 = 5;
unsigned char mixlevel_pgm = PROGRAM1, mixlevel_max = PROGRAM1;
unsigned char dialnorm_pgm = PROGRAM1, dialnorm_max = PROGRAM1;
unsigned char dialnorm_min = PROGRAM1, mixlevel_min = PROGRAM1;
unsigned char frame_rate = 55, frame_rate1 = 55;
unsigned char data_rate = 55, data_rate1 = 55;

unsigned char prologic = YES, prologic_hold = YES;

unsigned char mix_channelsA_L[CHANNELS]; 
unsigned char mix_channelsB_L[CHANNELS]; 
unsigned char mix_channelsC_L[CHANNELS]; 
unsigned char mix_channelsD_L[CHANNELS]; 
unsigned char mix_channelsA_Ldata;
unsigned char mix_channelsB_Ldata;
unsigned char mix_channelsC_Ldata;
unsigned char mix_channelsD_Ldata;

unsigned char mix_gainA[CHANNELS]; 
unsigned char mix_gainB[CHANNELS]; 
unsigned char mix_gainC[CHANNELS]; 
unsigned char mix_gainD[CHANNELS]; 

unsigned char mix_gainA_R[CHANNELS]; 
unsigned char mix_gainB_R[CHANNELS]; 
unsigned char mix_gainC_R[CHANNELS]; 
unsigned char mix_gainD_R[CHANNELS]; 

unsigned char mix_channelsA_R[CHANNELS]; 
unsigned char mix_channelsB_R[CHANNELS]; 
unsigned char mix_channelsC_R[CHANNELS]; 
unsigned char mix_channelsD_R[CHANNELS]; 
unsigned char mix_channelsA_Rdata;
unsigned char mix_channelsB_Rdata;
unsigned char mix_channelsC_Rdata;
unsigned char mix_channelsD_Rdata;

unsigned char no_com;

unsigned char command1, command2, command3 = NO1;
unsigned char command4, command5, command6;
unsigned char command7, command8, command9;
unsigned char command10, command11;

unsigned char commandL1, commandL2, commandL3;
unsigned char commandL4, commandL5, commandL6;
unsigned char commandL7, commandL8;

unsigned char commandR1, commandR2, commandR3;
unsigned char commandR4, commandR5, commandR6;
unsigned char commandR7, commandR8;

unsigned char voiceover = NO, voiceover_tally = 0;
unsigned char monitor_output = LEFT_RIGHT_OUTPUT;
unsigned char dim_level = DIM_START_UP, dim_hundreds = DIM_HUND_START, dim_tens = DIM_TENS_START, dim_ones = DIM_ONES_START;
unsigned char cal_level = CAL_START_UP, cal_hundreds = CAL_HUND_START, cal_tens = CAL_TENS_START, cal_ones = CAL_ONES_START;
extern unsigned char volume_setup_level, volume_setup_hundreds, volume_setup_tens, volume_setup_ones;
 
unsigned char mix_information_change = NO;
unsigned char gain_index = CHANNEL1;
unsigned char user_change = NO;

unsigned char extended_bitstream_request = NOT_APPLICABLE;
unsigned char extended_bitstream_request_rec = NOT_APPLICABLE;
unsigned char extended_bitstream_request_data = NOT_APPLICABLE;

unsigned char system_setup = SETUP_SCREEN;

unsigned char dolbybitstream, dolbysurround, centermix, surroundmix;
unsigned char rfovermodulation, begingain, endgain, roomtype;
unsigned char samplerate, bitdepth, originalbitstream, copyright;
unsigned char dchighpass, bandwidthlowpass, lfelowpass, surround3dbattn;
unsigned char surround90phase, adconverter, dolbyheadphone, dolbysurroundex;
unsigned char stereodownmix, ltrtsurround, lorosurround, ltrtcenter;
unsigned char lorocenter, dynamicrange, compression;

unsigned char dolbybitstream1, dolbysurround1, centermix1, surroundmix1;
unsigned char rfovermodulation1, begingain1, endgain1, roomtype1;
unsigned char samplerate1, bitdepth1, originalbitstream1, copyright1;
unsigned char dchighpass1, bandwidthlowpass1, lfelowpass1, surround3dbattn1;
unsigned char surround90phase1, adconverter1, dolbyheadphone1, dolbysurroundex1;
unsigned char stereodownmix1, ltrtsurround1, lorosurround1, ltrtcenter1;
unsigned char lorocenter1, dynamicrange1, compression1;

unsigned char dolbybitstream_pgm, dolbysurround_pgm, centermix_pgm;
unsigned char surroundmix_pgm, rfmodulation_pgm, roomtype_pgm;
unsigned char originalbitstream_pgm, copyright_pgm;
unsigned char program_max = PROGRAM1;

unsigned char setup_max = CALIBRATION_SCREEN;
unsigned char setup_min = EXIT_SYSTEM_SCREEN;

unsigned char firmware_setup = VERSION_DISPLAY_SCREEN;
unsigned char firmware_min = VERSION_DISPLAY_SCREEN;
unsigned char firmware_max = EXIT_VERSION_SCREEN;

unsigned char input_setup = AES75_DISPLAY_SCREEN;
unsigned char input_max = SDI34_DISPLAY_SCREEN;
unsigned char input_min = EXIT_INPUT_SCREEN;
unsigned char aes75_enabled = YES, aes110_enabled = YES, analog_enabled = YES, sdi12_enabled = YES, sdi34_enabled = YES;
unsigned char inputs_enabled = 5;

unsigned char assignment1 = AES75_1, assignment2 = AES75_1, assignment3 = AES75_1, assignment4 = AES75_1;
unsigned char assign = ASSIGN1_SCREEN;
//unsigned char assign_max = AES110_4;
unsigned char assign_max = SDI_8;
unsigned char assign_min = AES75_1;

unsigned char sdi_available = NO; HD_SD = 0;

char op_line1[] = {chW, chA, chR, chD, chB, chE, chC, chK, NULL};
char op_line2[] = {SPACE, SPACE, chA, chM, chS, NO1, NO6, SPACE, NULL};
char op_line3[] = {SPACE, SPACE, chv, NO1, NO0, NO2, SPACE, SPACE, NULL};
char line2[] =    {NO7, NO5, OMEGA, SPACE, chL, cho, chR, cho, NULL};
char mute_temp[] = {SPACE, SPACE, chM, chu, cht, che, SPACE, SPACE, NULL};
char line4[] =    {SPACE, SPACE, SPACE, SPACE, SPACE, chV, cho, chl, NULL};
char information[] =    {SPACE, chN, cho, SPACE, chL, cho, chc, chk, NULL};
char loading[] = {VOLUME_BAR1, VOLUME_BAR2, VOLUME_BAR3, VOLUME_BAR4, VOLUME_BAR5, VOLUME_BAR5, VOLUME_BAR5, VOLUME_BAR5, NULL};
char ref_input[] = {chR, che, chf, SPACE, SPACE, chI, chn, cht, NULL};
char presets[] = {chP, chr, che, chs, che, cht, SPACE, SPACE, NULL};
char presetL[] = {SPACE, SPACE, chL, SPACE, chS, che, chl, SPACE, NULL};
char presetR[] = {SPACE, SPACE, chR, SPACE, chS, che, chl, SPACE, NULL};
char line5[] = {SPACE, SPACE, DASH, NO6, NO0, SPACE, chd, chB, NULL};
char ext_vol[] = {chX, SPACE, DASH, NO6, NO0, SPACE, chd, chB, NULL};
char mix_mode[] = {chM, chi, chx, chS, che, cht, chu, chp, NULL};
char gain[] = {SPACE, SPACE, SPACE, SPACE, SPACE, NO0, NO0, SPACE, NULL};
char save[] = {SPACE, SPACE, chS, chA, chV, chE, chD, SPACE, NULL};
char error[] = {SPACE, SPACE, chE, chr, chr, cho, chr, SPACE, NULL};
char mode_display[] = {chM, chi, chx, SPACE, chM, cho, chd, che, NULL};

char speaker_setup[] = {chS, chp, chk, chr, SPACE, chO, chn, SPACE, NULL};
char output_setup[] = {chO, F_SLASH, chP, SPACE, SPACE, chV, cha, chr, NULL};
char mode_setup[] = {SPACE, chM, cho, chd, che, SPACE, NO1, SPACE, NULL};
char dim_setup[] = {chD, chm, SPACE, SPACE, SPACE, SPACE, chd, chB, NULL};
char cal_setup[] = {chC, cha, chl, SPACE, SPACE, SPACE, chd, chB, NULL};
char dialnorm_setup[] = {chD, chn, SPACE, SPACE, chE, chn, chb, chd, NULL};
char All[] = {chA, chl, chl, SPACE, SPACE, SPACE, SPACE, SPACE, NULL};
extern char volume_setup[9];

char VoiceOver[] = {chV, chc, chO, chv, che, chr, SPACE, chN, NULL};
char MonitorOutput[] = {chM, cho, chn, SPACE, SPACE, chS, chp, chk, NULL};

char SysSetup[] = {SPACE, chS, chy, chs, cht, che, chm, SPACE, NULL};
char AssSetup[] = {SPACE, chA, chs, chs, chi, chg, chn, chs, NULL};
char FavSetup[] = {chM, che, cht, cha, chd, cha, cht, cha, NULL};
char VerSetup[] = {chF, chi, chr, chm, chw, cha, chr, che, NULL};
char ExitSetup[] = {SPACE, SPACE, chE, chx, chi, cht, SPACE, SPACE, NULL};
char InputSetup[] = {SPACE, chI, chn, chp, chu, cht, chs, SPACE, NULL};

char DataRate[] = {chD, cha, cht, cha, chR, cht, SPACE, chN, NULL};
char FrameRate[] = {chF, chr, chm, SPACE, chR, cht, SPACE, chN, NULL};
char MixLevel[] = {chM, chi, chx, chL, chv, chl, SPACE, chN, NULL};
char DialNorm[] = {chD, chi, cha, chl, chN, chm, SPACE, chN, NULL};
char AssignSetup[] = {chA, NO1, SPACE, SPACE, NO7, NO5, DASH, NO1, NULL};

char VersionDis[] = {SPACE, REVISION1, DOT, REVISION2, DOT, REVISION3, DOT, REVISION4, NULL};
char InputDis[] = {SPACE, REVISION1, DOT, REVISION2, DOT, REVISION3, DOT, REVISION4, NULL};

unsigned char Information1Enabled = YES;
unsigned char Information2Enabled = YES;
unsigned char Information3Enabled = NO;
unsigned char Information4Enabled = NO;

char Information1[] = {chI, chn, chf, cho, POUND, NO1, SPACE, chY, NULL};
char Information2[] = {chI, chn, chf, cho, POUND, NO2, SPACE, chY, NULL};
char Information3[] = {chI, chn, chf, cho, POUND, NO3, SPACE, chY, NULL};
char Information4[] = {chI, chn, chf, cho, POUND, NO4, SPACE, chY, NULL};

char NoAudio[] = {chN, cho, SPACE, chA, chu, chd, chi, cho, NULL};
char NoLock[] = {SPACE, chN, cho, SPACE, chL, cho, chc, chk, NULL};

unsigned char pushbuttons1, pushbuttons2, pb_release2, pb2;
unsigned int pb_counter2, pb_counter3;
unsigned long source_counter;
unsigned char monitor, pmonitor;
unsigned char calibration = 0;
unsigned char pcalibration, data_change = NO, pvolume_setup_level, poutput;
unsigned char pushbuttons3, pb_release3, pb3;
unsigned char preset_monitor_array[PRESET_MAX-NO0];
unsigned char source_change = NO, sum_change = NO, multi_change = NO;
unsigned char summing_mode = NO, psumming_mode;
unsigned char multi_mode = NO, pmulti_mode;
unsigned char data_read = NO;

unsigned int save_settings_count = 0;


#define SAVE_SETTINGS_CONSTANT 	 31752   //15 sec

// for mode5.c

unsigned char mode5_setup = SET1;

extern void MODE5_PRESET_SOURCES(void);
extern void MODE5_TRANSLATE_PUSHBUTTONS(unsigned char data1);
extern void MODE5_INPUT_SOURCES(void);
extern void MODE5_AUDIO_SOURCE(unsigned char audio_source2);
extern unsigned char SAVE_MODE5_SOURCE(unsigned char data);
extern unsigned char MODE5_SOURCE_CHANGE(unsigned char input_source);

// from common.c

extern unsigned int switch1, switch2;	  	  		// these hold the status of the encoder switches
extern unsigned char encoder1_data, encoder2_data;	// these hold the status of all encoder I/O
extern unsigned char shaft_encoder1, shaft_encoder2;  // these hold the status of the encoder shaft
extern signed char encoder_action1, encoder_action2; // these hold the appropriate action as a result of the shaft encoder
extern unsigned char encoder_state1; // these hold the state machine status of the shaft encoder
extern unsigned char encoder_state2, encoder_state2_large, encoder_state2_fine; // these hold the state machine status of the shaft encoder
extern unsigned char counter, LARGE_change, FINE_change;	   	  // holds the data pertaining to the encoder counter which allows variance volume changing
extern unsigned char FINE_counter;		 //holds the data pertaining to how many volumes made in a time frame
extern unsigned char release1, switch1_counter;
extern unsigned char release2, switch2_counter;



/*******************************************************************/
/*	These are declarations of the Subroutines 		 			   */
/*	going to be used in the AMS4E				   				   */
/*******************************************************************/

void initialization(void);
void port_init(void);
//void watchdog_init(void);
//void wait_ms(int time);
//void wait_us(int time);

// these are the subroutines pertaining to the UART

void uart1_init(void);
void UART1_setup(void);
void UART1_transmit_counter(void);
void UART1_transmit(unsigned char data);
void UART1_translate(unsigned char *data_BUFFER);
void UART1_com_check(void);
unsigned char UART1_receive(void);
void UART1_receive_buffer(unsigned char data);
void UART1_RX_RESET(void);

void UART1_flush(void);
void UART1_disable(void);
void UART1_enable(void);

// these are the subroutines pertaining to the ENCODERS

void TRANSLATE_ENCODER1(unsigned char encoder1);
void TRANSLATE_ENCODER2(unsigned char endcode2);

// these are the subroutines pertaining to the EEPROM

//void EEPROM_initialization(void);
/*void EEPROM_WRITE(unsigned char eeaddress, unsigned char eedata);
unsigned char EEPROM_READ(unsigned char eeaddress);*/

// these are the subroutines pertaining to data translation

void ACTIVITY_MONITOR(void);
unsigned char READ_SWITCHES(unsigned char data);
unsigned char OUTPUT_LEDS(unsigned char data, unsigned char mask);
unsigned char INVERT_DATA(unsigned char data);
void TRANSLATE_PUSHBUTTONS(void);
void UPDATE_DISPLAY(void);
void DEBOUNCE_PUSHBUTTONS(void);
void TRANSLATE_SWITCHES(unsigned char data);
void PROCESS_PUSHBUTTONS(void);
extern unsigned char SOURCE_CHANGE(unsigned char input_source);
extern unsigned char SAVE_SOURCE(unsigned char data);
void SAVE_INPUT_SOURCE_INFORMATION(void);
void PROCESS_VOLUME_INFORMATION(unsigned char volume_level1);
void PROCESS_EXT_VOLUME_INFORMATION(unsigned char volume_level1);
void PROCESS_AUDIO_SOURCE(unsigned char audio_source1);
void LEFT_ENCODER_UPDATE(void);
void RIGHT_ENCODER_UPDATE(void);
void PROCESS_METADATA_INFORMATION(void);
void PROCESS_DOLBYDIGITAL_INFORMATION(void);
void PROCESS_DOLBYE_INFORMATION(void);
void PROCESS_DD_CONFIGURATION_INFORMATION(void);
void PROCESS_DE_CONFIGURATION_INFORMATION(void);
void PROCESS_DIALNORM_INFORMATION(unsigned char ProgramN);
void PROCESS_MIXLEVEL_INFORMATION(unsigned char ProgramN);
void SIEMENS8_ROW_CREATOR(unsigned char udc_row_data);
void SIEMENS8_UDC_CREATOR(unsigned char udc_number, unsigned char udc_row);
void PROCESS_REFERENCE_SOURCE(void);
void PROCESS_PRESET_SOURCES(void);
void PROCESS_MIX_SOURCES(void);
void PROCESS_MODE(void);

void STORE_MIX_CHANNELS_VALUESA_L(unsigned char data1);
void STORE_MIX_CHANNELS_VALUESB_L(unsigned char data1);
void STORE_MIX_CHANNELS_VALUESC_L(unsigned char data1);
void STORE_MIX_CHANNELS_VALUESD_L(unsigned char data1);

void STORE_MIX_CHANNELS_VALUESA_R(unsigned char data1);
void STORE_MIX_CHANNELS_VALUESB_R(unsigned char data1);
void STORE_MIX_CHANNELS_VALUESC_R(unsigned char data1);
void STORE_MIX_CHANNELS_VALUESD_R(unsigned char data1);

void REFRESH_MIX_OUTPUT_LEDSA_L(void);
void REFRESH_MIX_OUTPUT_LEDSB_L(void);
void REFRESH_MIX_OUTPUT_LEDSC_L(void);
void REFRESH_MIX_OUTPUT_LEDSD_L(void);

void REFRESH_MIX_OUTPUT_LEDSA_R(void);
void REFRESH_MIX_OUTPUT_LEDSB_R(void);
void REFRESH_MIX_OUTPUT_LEDSC_R(void);
void REFRESH_MIX_OUTPUT_LEDSD_R(void);

void PROCESS_GAIN_SOURCESA(void);
void PROCESS_GAIN_SOURCESB(void);
void PROCESS_GAIN_SOURCESC(void);
void PROCESS_GAIN_SOURCESD(void);

void PROCESS_GAIN_SOURCESA_R(void);
void PROCESS_GAIN_SOURCESB_R(void);
void PROCESS_GAIN_SOURCESC_R(void);
void PROCESS_GAIN_SOURCESD_R(void);

void PROCESS_MIX_GAIN_VALUES(void);
void PROCESS_MIX_GAIN_VALUES_R(void);

signed char ISOLATE_ONES_DIGIT(signed char raw_data);
signed char ISOLATE_TENS_DIGIT(signed char raw_data);
void SAVE_MIX_IN_EEPROM(void);
void RECALL_MIX_FROM_EEPROM(void);
unsigned char RECALL(unsigned char offset);
void SAVE(unsigned char *data1, unsigned char *data2, unsigned char *data3, unsigned char *data4);

void SAVE_MODE_IN_EEPROM(void);
void RECALL_MODE_FROM_EEPROM(void);
void SAVE_ASSIGN_IN_EEPROM(void);
void RECALL_ASSIGN_FROM_EEPROM(void);
void VERIFY_RECALL_MODE_FROM_EEPROM(void);


void PROCESS_SETUP_SOURCES(void);
void PROCESS_VOICEOVER_SOURCES(void);
void PROCESS_DIM_INFORMATION(void);
void PROCESS_CALIBRATION_INFORMATION(void);
void PROCESS_DIALNORM_SETTINGS_INFORMATION(void);
extern void PROCESS_VOLUME_SETUP_INFORMATION(void);

void DATA_initialization(void);
void DATA_re_initialization(void);

void PROCESS_SYSTEM_SETUP_SOURCES(void);
//void PROCESS_FAVOURITE_SOURCES(void);
void PROCESS_ASSIGNMENT_SOURCES(void);
void PROCESS_ASSIGNS_OUTPUT(void);

void PROCESS_INFORMATION_INCREMENT(void);
void PROCESS_INFORMATION_DECREMENT(void);

void PROCESS_SOURCE_INCREMENT(void);
void PROCESS_SOURCE_DECREMENT(void);

void PROCESS_FRAMERATE_INFORMATION(void);
void PROCESS_DATARATE_INFORMATION(void);

void PROCESS_EXTENDED_BITSTREAM_INFORMATION(void);
void PROCESS_DOLBYBITSTREAM_INFORMATION(unsigned char ProgramN);
void PROCESS_DOLBYSURROUND_INFORMATION(unsigned char ProgramN);
void PROCESS_CENTERMIX_INFORMATION(unsigned char ProgramN);
void PROCESS_SURROUNDMIX_INFORMATION(unsigned char ProgramN);
void PROCESS_RFMODULATION_INFORMATION(unsigned char ProgramN);
void PROCESS_ROOMTYPE_INFORMATION(unsigned char ProgramN);
void PROCESS_BEGINGAIN_INFORMATION(void);
void PROCESS_ENDGAIN_INFORMATION(void);
void PROCESS_SAMPLERATE_INFORMATION(void);
void PROCESS_BITDEPTH_INFORMATION(void);
void PROCESS_LTRTSURROUND_INFORMATION(void);
void PROCESS_LOROSURROUND_INFORMATION(void);
void PROCESS_LOROCENTER_INFORMATION(void);
void PROCESS_LTRTCENTER_INFORMATION(void);
void PROCESS_STEREODOWNMIX_INFORMATION(void);
void PROCESS_DOLBYHEADPHONE_INFORMATION(void);
void PROCESS_DOLBYSURROUNDEX_INFORMATION(void);
void PROCESS_ADCONVERTER_INFORMATION(void);
void PROCESS_ORIGINALBITSTREAM_INFORMATION(unsigned char ProgramN);
void PROCESS_COPYRIGHT_INFORMATION(unsigned char ProgramN);
void PROCESS_DCHIGHPASS_INFORMATION(void);
void PROCESS_LFELOWPASS_INFORMATION(void);
void PROCESS_SURROUND3DBATTN_INFORMATION(void);
void PROCESS_SURROUND90PHASE_INFORMATION(void);
void PROCESS_LTRTDOLBYSURROUND_INFORMATION(void);
void PROCESS_COMPRESSION_INFORMATION(void);
void PROCESS_DYNAMICRANGE_INFORMATION(void);
void PROCESS_BANDWIDTHLOWPASS_INFORMATION(void);

void RE_INITIALIZATION_MODE4(void);
void ANALOG_CHECK(void);


// from common.c
extern void wait_ms(int time);
extern void wait_us(int time);
extern void watchdog_init(void);
extern void EEPROM_initialization(void);
extern void SAVE_DATA(unsigned char address1, unsigned char data1);

extern unsigned char READ_ENCODER1(void);
extern unsigned char READ_ENCODER2(void);
extern unsigned char READ_SHAFT_ENCODER1(void);
extern unsigned char READ_SHAFT_ENCODER2(void);
extern void PROCESS_SHAFT_ENCODER1(unsigned char shaft);
extern void PROCESS_SHAFT_ENCODER2(unsigned char shaft);
extern void PROCESS_SHAFT_ENCODER2_FINE(unsigned char shaft);
extern void PROCESS_SHAFT_ENCODER2_LARGE(unsigned char shaft);
extern void TRANSLATE_SHAFT_ENCODER1(unsigned char encoder1);
extern void TRANSLATE_SHAFT_ENCODER2(unsigned char encoder2);
extern void SWITCH_ENCODER1(void);
extern void SWITCH_ENCODER2(void);
extern void SHAFT_ENCODER1(void);
extern void SHAFT_ENCODER2(void);
extern void DEBOUNCE_ENCODER1(void);
extern void DEBOUNCE_ENCODER2(void);

extern void RETURN_FROM_INPUT_SCREEN(void);

// from SIEMENS8.C
//these are the subroutines pertaining to the OPTREX LCD

extern void SIEMENS8_lcd_initialization(void);
extern void SIEMENS8_lcd_display(char *data1);
extern void SIEMENS8_lcd_write_data(unsigned char data, unsigned char address_counter);
extern void SIEMENS8_UDC_CREATOR(unsigned char udc_number, unsigned char udc_row);
 
 
void DEBOUNCE_PUSHBUTTONS2(void);
void TRANSLATE_SWITCHES2(unsigned char data);
void DEBOUNCE_PUSHBUTTONS3(void);
void TRANSLATE_SWITCHES3(unsigned char data);

/****************************************************************
    INITIALIAZATION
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
 	 //uart0_init();
 	 //uart1_init();

 	 MCUCR = 0x00;
	 MCUCSR = 0x00;	 		  //JTAG enabled
	 EICRA = 0x00; 	 		  //extended ext ints
 	 EICRB = 0x00; 	 		  //extended ext ints
 	 EIMSK = 0x00;
 	 TIMSK = 0x00; 			  //timer interrupt sources
 	 ETIMSK = 0x00; 		  //extended timer interrupt sources
 	 //SEI();   				  //re-enable interrupts

 	 //all peripherals are now initialised
	 
	 //SIEMENS8_lcd_initialization();
	 //EEPROM_initialization();
	 SEI();   				  //re-enable interrupts

	 // now the SIEMENS is initialized
	 
}
/***********************************************************/
//Watchdog initialize
// prescale: 16K 
void watchdog_init(void)
{
 WDR(); //this prevents a timout on enabling
 WDTCR = 0x08; //WATCHDOG ENABLED - dont forget to issue WDRs
}

/*************************************************************/
void port_init(void)
{
 PORTA = 0x00;
 DDRA  = 0x00;
 PORTB = 0x00;
 DDRB  = 0x00;
 PORTC = 0x00; //m103 output only
 DDRC  = 0x00;
 PORTD = 0x00;
 DDRD  = 0x00;
 PORTE = 0x00;
 DDRE  = 0x00;
 PORTF = 0x00;
 DDRF  = 0x00;
 PORTG = 0x00;
 DDRG  = 0x00;
}
/****************** THE END OF THE SUBROUTINES ***************/
/*************************************************************/
/********************* THE MAIN PROGRAM **********************/
/*************************************************************/
void main()
{
	 initialization();
	 
	 while(1)
	 	WDR();
			  		
}	