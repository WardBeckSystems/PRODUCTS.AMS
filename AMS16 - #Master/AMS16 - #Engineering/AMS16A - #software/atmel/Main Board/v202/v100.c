//Ams16A-3 V1.00
//October 17, 2007
//128K of Program Flash
//4k of EEPROM and SRAM

#include "common.h"

/*******************************************************************/
/*	These are declarations of Constants 			   			   */
/*******************************************************************/
#define MODE1				 1
#define MODE2				 2
#define MODE3				 3
#define MODE4				 4
#define MODE5				 5
#define MODE6				 6

#define Transmit_Counter	  2
#define VOLUME_START_UP		  30
#define VOL_HUND_MAX		  1
#define VOL_TENS_MAX		  10
#define VOL_ONES_MAX		  10
#define FIXED_VOLUME		  61

#define KEY						0xAA
#define KEY_ADDRESS				255
#define KEY_ADDRESS_MODE		230
#define SETUP_SEQUENCE_COUNTER	0x42

#define MODE_ADDRESS			KEY_ADDRESS_MODE-1
#define OUTPUT_ADDRESS			KEY_ADDRESS_MODE-2
#define DIM_ADDRESS				KEY_ADDRESS_MODE-3
#define SPEAKER_ADDRESS			KEY_ADDRESS_MODE-4
#define MONITOR_ADDRESS			KEY_ADDRESS_MODE-5
#define REFERENCE_ADDRESS		KEY_ADDRESS_MODE-6
#define SOURCE_ADDRESS			KEY_ADDRESS_MODE-7
#define CALIBRATION_ADDRESS		KEY_ADDRESS_MODE-8

#define PRESETA						0
#define PRESETB						1
#define PRESETC						2
#define PRESETD						3
#define NO_PRESET					255

#define LEFT						0
#define RIGHT						1
#define LEFT_AND_RIGHT				2
#define LEFT_PLUS_RIGHT				3
#define LEFT_AND_RIGHT_OFF			255

#define MUTE_SPEAKERS				PORTB |= BIT4
#define UNMUTE_SPEAKERS				PORTB &= ~BIT4

#define NO_OF_INPUTS				0x32

/*******************************************************************/
/*	These are declarations 		 								   */		   	   				   
/*******************************************************************/
/* variable declarations */
unsigned char cd1, cd2;
unsigned char gs1531_lock;
unsigned char Audio_sync_flag, Astatus, Dolby_Astatus, SD_Astatus_clock_phase;
unsigned char SD_ch1_sample_count=0, SD_ch2_sample_count=0, SD_ch3_sample_count=0, SD_ch4_sample_count=0;

unsigned char input = NO1, input_type = AES75, volume;
unsigned char pinput_type = AES75;
unsigned char pinput;
unsigned char dolby_reset = NO;

unsigned char reference = INTERNAL;
unsigned char speaker_mute = NO, volume_level = VOLUME_START_UP;
unsigned char input_monitor = 0;
unsigned char volume1L, volume2L, volume3L, volume4L, volume5L;
unsigned char volume6L, volume7L, volume8L, volume9L, volume10L;
unsigned char volume1R, volume2R, volume3R, volume4R, volume5R;
unsigned char volume6R, volume7R, volume8R, volume9R, volume10R;
unsigned char output1, output2, output3, output4;
unsigned char preset_index = NO_PRESET, current_preset = NO_PRESET, save_preset = NO_PRESET, preset_selector = LEFT_AND_RIGHT_OFF;
unsigned char save_data = NO, setup_mode = NO, setup_temp_mode = MODE1;
unsigned char PLEenable = YES, PLE = YES, pPLEenable = YES;
unsigned char preset_gain_receive = NO;
unsigned char monitor = ON, mode = MODE1, output = VARIABLE;
unsigned char monitorON = 0x10;
//unsigned char ext_volume_level = VOLUME_START_UP;
unsigned char ext_volume_level = FIXED_VOLUME;
unsigned char summing_mode = NO, multi_mode = NO, dolby_mode_active = NO;

unsigned char transmit_counter0;
unsigned char uart_received_POUND0 = NO, uart_received_DOLLAR0 = NO;
unsigned char translate_index0 = 0;
unsigned char rx_index_temp0 = 0;
unsigned char rx_buffer[RX_BUFFER_SIZE], uart_byte0 = 0, uart_byte0_next = 0;

unsigned char configuration, Dflags, Dformat, Dstatus, Dvideo;
unsigned char ProgramNumber = NO1;
unsigned char dialnorm, dialnorm1, dialnorm2, dialnorm3, dialnorm4, dialnorm5, dialnorm6, dialnorm7, dialnorm8;
unsigned char frame_rate, data_rate;
unsigned char RAW_bitstream_format1 = 1, RAW_bitstream_format = 1; // start in PCM mode originally, if there is no metadata
unsigned char RAW_dolby_frame_rate1, RAW_dolby_frame_rate;
unsigned char RAW_dolby_digital_data_rate1, RAW_dolby_digital_data_rate;
unsigned char RAW_program_configuration1, RAW_program_configuration;
unsigned char RAW_DD_program_configuration, RAW_DD_program_configuration1;
unsigned char RAW_LFE_configuration, RAW_LFE_configuration1;
unsigned char RAW_dolby_samplerate, dolby_samplerate;

unsigned char RAW_DD_dialogue_normalization, RAW_DD_dialogue_normalization1;
unsigned char RAW_DD_dialogue_normalization2;
unsigned char RAW_DD_dialogue_normalization3;
unsigned char RAW_DD_dialogue_normalization4;
unsigned char RAW_DD_dialogue_normalization5;
unsigned char RAW_DD_dialogue_normalization6;
unsigned char RAW_DD_dialogue_normalization7;
unsigned char RAW_DD_dialogue_normalization8;

unsigned char RAW_DD_mix_level, RAW_DD_mix_level1;
unsigned char RAW_DD_mix_level2, RAW_DD_mix_level3;
unsigned char RAW_DD_mix_level4, RAW_DD_mix_level5;
unsigned char RAW_DD_mix_level6, RAW_DD_mix_level7;
unsigned char RAW_DD_mix_level8;

unsigned char RAW_DD_room_type, RAW_DD_room_type1;
unsigned char RAW_DD_room_type2, RAW_DD_room_type3;
unsigned char RAW_DD_room_type4, RAW_DD_room_type5;
unsigned char RAW_DD_room_type6, RAW_DD_room_type7;
unsigned char RAW_DD_room_type8;

unsigned char RAW_dolby_bitstream_mode8, RAW_dolby_bitstream_mode1;
unsigned char RAW_dolby_bitstream_mode2, RAW_dolby_bitstream_mode3;
unsigned char RAW_dolby_bitstream_mode4, RAW_dolby_bitstream_mode5;
unsigned char RAW_dolby_bitstream_mode6, RAW_dolby_bitstream_mode7;
unsigned char dolby_bitstream_mode;

unsigned char RAW_extra_bitstream_mode2_8, RAW_extra_bitstream_mode2_1;
unsigned char RAW_extra_bitstream_mode2_2, RAW_extra_bitstream_mode2_3;
unsigned char RAW_extra_bitstream_mode2_4, RAW_extra_bitstream_mode2_5;
unsigned char RAW_extra_bitstream_mode2_6, RAW_extra_bitstream_mode2_7;

unsigned char RAW_extra_bitstream_mode1_8, RAW_extra_bitstream_mode1_1;
unsigned char RAW_extra_bitstream_mode1_2, RAW_extra_bitstream_mode1_3;
unsigned char RAW_extra_bitstream_mode1_4, RAW_extra_bitstream_mode1_5;
unsigned char RAW_extra_bitstream_mode1_6, RAW_extra_bitstream_mode1_7;

unsigned char center_mixlevel, RAW_center_mixlevel1;
unsigned char RAW_center_mixlevel2, RAW_center_mixlevel3;
unsigned char RAW_center_mixlevel4, RAW_center_mixlevel5;
unsigned char RAW_center_mixlevel6, RAW_center_mixlevel7;
unsigned char RAW_center_mixlevel8;

unsigned char surround_mixlevel, RAW_surround_mixlevel1;
unsigned char RAW_surround_mixlevel2, RAW_surround_mixlevel3;
unsigned char RAW_surround_mixlevel4, RAW_surround_mixlevel5;
unsigned char RAW_surround_mixlevel6, RAW_surround_mixlevel7;
unsigned char RAW_surround_mixlevel8;

unsigned char dolby_surround_ex, RAW_dolby_surround_ex1;
unsigned char RAW_dolby_surround_ex2, RAW_dolby_surround_ex3;
unsigned char RAW_dolby_surround_ex4, RAW_dolby_surround_ex5;
unsigned char RAW_dolby_surround_ex6, RAW_dolby_surround_ex7;
unsigned char RAW_dolby_surround_ex8;

unsigned char dolby_headphone, RAW_dolby_headphone1;
unsigned char RAW_dolby_headphone2, RAW_dolby_headphone3;
unsigned char RAW_dolby_headphone4, RAW_dolby_headphone5;
unsigned char RAW_dolby_headphone6, RAW_dolby_headphone7;
unsigned char RAW_dolby_headphone8;

unsigned char ad_converter, RAW_ad_converter1;
unsigned char RAW_ad_converter2, RAW_ad_converter3;
unsigned char RAW_ad_converter4, RAW_ad_converter5;
unsigned char RAW_ad_converter6, RAW_ad_converter7;
unsigned char RAW_ad_converter8;

unsigned char RAW_DD_description1, RAW_DD_description2;
unsigned char RAW_DD_description3, RAW_DD_description4;
unsigned char RAW_DD_description5, RAW_DD_description6;
unsigned char RAW_DD_description7, RAW_DD_description8;

unsigned char RAW_audio_production_info1, RAW_audio_production_info2;
unsigned char RAW_audio_production_info3, RAW_audio_production_info4;
unsigned char RAW_audio_production_info5, RAW_audio_production_info6;
unsigned char RAW_audio_production_info7, RAW_audio_production_info8;

unsigned char rf_overmodulation, RAW_rf_overmodulation1;
unsigned char RAW_rf_overmodulation2, RAW_rf_overmodulation3;
unsigned char RAW_rf_overmodulation4, RAW_rf_overmodulation5;
unsigned char RAW_rf_overmodulation6, RAW_rf_overmodulation7;
unsigned char RAW_rf_overmodulation8;

unsigned char DD_lt_rt_surround_mix, RAW_DD_lt_rt_surround_mix1;
unsigned char RAW_DD_lt_rt_surround_mix2, RAW_DD_lt_rt_surround_mix3;
unsigned char RAW_DD_lt_rt_surround_mix4, RAW_DD_lt_rt_surround_mix5;
unsigned char RAW_DD_lt_rt_surround_mix6, RAW_DD_lt_rt_surround_mix7;
unsigned char RAW_DD_lt_rt_surround_mix8;

unsigned char DD_lt_rt_center_mix, RAW_DD_lt_rt_center_mix1;
unsigned char RAW_DD_lt_rt_center_mix2, RAW_DD_lt_rt_center_mix3;
unsigned char RAW_DD_lt_rt_center_mix4, RAW_DD_lt_rt_center_mix5;
unsigned char RAW_DD_lt_rt_center_mix6, RAW_DD_lt_rt_center_mix7;
unsigned char RAW_DD_lt_rt_center_mix8;

unsigned char DD_stereo_downmix, RAW_DD_stereo_downmix1;
unsigned char RAW_DD_stereo_downmix2, RAW_DD_stereo_downmix3;
unsigned char RAW_DD_stereo_downmix4, RAW_DD_stereo_downmix5;
unsigned char RAW_DD_stereo_downmix6, RAW_DD_stereo_downmix7;
unsigned char RAW_DD_stereo_downmix8;

unsigned char DD_lo_ro_center_mix, RAW_DD_lo_ro_center_mix1;
unsigned char RAW_DD_lo_ro_center_mix2, RAW_DD_lo_ro_center_mix3;
unsigned char RAW_DD_lo_ro_center_mix4, RAW_DD_lo_ro_center_mix5;
unsigned char RAW_DD_lo_ro_center_mix6, RAW_DD_lo_ro_center_mix7;
unsigned char RAW_DD_lo_ro_center_mix8;

unsigned char DD_lo_ro_surround_mix, RAW_DD_lo_ro_surround_mix1;
unsigned char RAW_DD_lo_ro_surround_mix2, RAW_DD_lo_ro_surround_mix3;
unsigned char RAW_DD_lo_ro_surround_mix4, RAW_DD_lo_ro_surround_mix5;
unsigned char RAW_DD_lo_ro_surround_mix6, RAW_DD_lo_ro_surround_mix7;
unsigned char RAW_DD_lo_ro_surround_mix8;

unsigned char dynamic_range_gain, RAW_dynamic_range_gain1;
unsigned char RAW_dynamic_range_gain2, RAW_dynamic_range_gain3;
unsigned char RAW_dynamic_range_gain4, RAW_dynamic_range_gain5;
unsigned char RAW_dynamic_range_gain6, RAW_dynamic_range_gain7;
unsigned char RAW_dynamic_range_gain8;

unsigned char RAW_dynamic_range_gain_exist, RAW_dynamic_range_gain_exist1;
unsigned char RAW_dynamic_range_gain_exist2, RAW_dynamic_range_gain_exist3;
unsigned char RAW_dynamic_range_gain_exist4, RAW_dynamic_range_gain_exist5;
unsigned char RAW_dynamic_range_gain_exist6, RAW_dynamic_range_gain_exist7;
unsigned char RAW_dynamic_range_gain_exist8;

unsigned char compression_gain, RAW_compression_gain1;
unsigned char RAW_compression_gain2, RAW_compression_gain3;
unsigned char RAW_compression_gain4, RAW_compression_gain5;
unsigned char RAW_compression_gain6, RAW_compression_gain7;
unsigned char RAW_compression_gain8;

unsigned char RAW_compression_gain_exist8, RAW_compression_gain_exist1;
unsigned char RAW_compression_gain_exist2, RAW_compression_gain_exist3;
unsigned char RAW_compression_gain_exist4, RAW_compression_gain_exist5;
unsigned char RAW_compression_gain_exist6, RAW_compression_gain_exist7;

unsigned char original_bitstream, RAW_original_bitstream1;
unsigned char RAW_original_bitstream2, RAW_original_bitstream3;
unsigned char RAW_original_bitstream4, RAW_original_bitstream5;
unsigned char RAW_original_bitstream6, RAW_original_bitstream7;
unsigned char RAW_original_bitstream8;

unsigned char copyright, RAW_copyright1;
unsigned char RAW_copyright2, RAW_copyright3;
unsigned char RAW_copyright4, RAW_copyright5;
unsigned char RAW_copyright6, RAW_copyright7;
unsigned char RAW_copyright8;

unsigned char DC_highpass_filter, RAW_DC_highpass_filter1;
unsigned char RAW_DC_highpass_filter2, RAW_DC_highpass_filter3;
unsigned char RAW_DC_highpass_filter4, RAW_DC_highpass_filter5;
unsigned char RAW_DC_highpass_filter6, RAW_DC_highpass_filter7;
unsigned char RAW_DC_highpass_filter8;

unsigned char bandwidth_lowpass_filter, RAW_bandwidth_lowpass_filter1;
unsigned char RAW_bandwidth_lowpass_filter2, RAW_bandwidth_lowpass_filter3;
unsigned char RAW_bandwidth_lowpass_filter4, RAW_bandwidth_lowpass_filter5;
unsigned char RAW_bandwidth_lowpass_filter6, RAW_bandwidth_lowpass_filter7;
unsigned char RAW_bandwidth_lowpass_filter8;

unsigned char LFE_lowpass_filter, RAW_LFE_lowpass_filter1;
unsigned char RAW_LFE_lowpass_filter2, RAW_LFE_lowpass_filter3;
unsigned char RAW_LFE_lowpass_filter4, RAW_LFE_lowpass_filter5;
unsigned char RAW_LFE_lowpass_filter6, RAW_LFE_lowpass_filter7;
unsigned char RAW_LFE_lowpass_filter8;

unsigned char surround_3db_attn, RAW_surround_3db_attn1;
unsigned char RAW_surround_3db_attn2, RAW_surround_3db_attn3;
unsigned char RAW_surround_3db_attn4, RAW_surround_3db_attn5;
unsigned char RAW_surround_3db_attn6, RAW_surround_3db_attn7;
unsigned char RAW_surround_3db_attn8;

unsigned char surround_90_phase_shift, RAW_surround_90_phase_shift1;
unsigned char RAW_surround_90_phase_shift2, RAW_surround_90_phase_shift3;
unsigned char RAW_surround_90_phase_shift4, RAW_surround_90_phase_shift5;
unsigned char RAW_surround_90_phase_shift6, RAW_surround_90_phase_shift7;
unsigned char RAW_surround_90_phase_shift8;

unsigned char RAW_begin_gain8_1, RAW_begin_gain1_1;
unsigned char RAW_begin_gain2_1, RAW_begin_gain3_1;
unsigned char RAW_begin_gain4_1, RAW_begin_gain5_1;
unsigned char RAW_begin_gain6_1, RAW_begin_gain7_1;
unsigned int begin_gain;

unsigned char RAW_begin_gain8_2, RAW_begin_gain1_2;
unsigned char RAW_begin_gain2_2, RAW_begin_gain3_2;
unsigned char RAW_begin_gain4_2, RAW_begin_gain5_2;
unsigned char RAW_begin_gain6_2, RAW_begin_gain7_2;

unsigned char RAW_end_gain8_1, RAW_end_gain1_1;
unsigned char RAW_end_gain2_1, RAW_end_gain3_1;
unsigned char RAW_end_gain4_1, RAW_end_gain5_1;
unsigned char RAW_end_gain6_1, RAW_end_gain7_1;
unsigned int end_gain;

unsigned char RAW_end_gain8_2, RAW_end_gain1_2;
unsigned char RAW_end_gain2_2, RAW_end_gain3_2;
unsigned char RAW_end_gain4_2, RAW_end_gain5_2;
unsigned char RAW_end_gain6_2, RAW_end_gain7_2;

unsigned char dolby_surround_mode, RAW_dolby_surround_mode1;
unsigned char RAW_dolby_surround_mode2, RAW_dolby_surround_mode3;
unsigned char RAW_dolby_surround_mode4, RAW_dolby_surround_mode5;
unsigned char RAW_dolby_surround_mode6, RAW_dolby_surround_mode7;
unsigned char RAW_dolby_surround_mode8;

unsigned char mixlevel;
unsigned char extended_bitstream_request;
unsigned char analog_available = NO;
unsigned char bit_depth = NOT_AVAILABLE;
unsigned char room_type;
unsigned char pCD;

#define GLOBAL_RESET				PORTB &= ~BIT7
#define NORMAL_OPERATION			PORTB |= BIT7

#define AUDIO_SYNC_ERROR_COUNTER	    10
#define SD_CLOCK_PHASE_ERROR_COUNTER 	2
#define GLOBAL_RESET_COUNTER		 	40

unsigned int error_checker = 0;
unsigned int error_counter_constant = ERROR_COUNTER;
unsigned char error0 = 0;

unsigned int audio_sync_error_checker = 0;
unsigned int audio_sync_error_counter_constant = AUDIO_SYNC_ERROR_COUNTER;
unsigned char error1 = 0;

unsigned int sd_clock_phase_error_checker = 0;
unsigned int sd_clock_phase_error_counter_constant = SD_CLOCK_PHASE_ERROR_COUNTER;
unsigned char error2 = 0;

unsigned int global_reset_error_checker = 0;
unsigned char reset_enabled = NO;
	
unsigned char audio_status, inputs_selected, calibration_data;

#define INPUT_STABLE_COUNT	5

unsigned char volume_reset = YES;
unsigned char input_stable_checker = 0;
unsigned char channel_monitor = LEFT_AND_RIGHT;

unsigned char pdialnorm_settings = 0xFF, downmix_settings, pdownmix_settings = 0xFF;
unsigned char cat_select, input_selector, input_tally, dialnorm_settings, pdolby_mode = 0xFF;
unsigned char raw_multi_mode, multi_mode_start_position = 1, dolby_mode, cat_select;
unsigned char analog_output1_selector, analog_output2_selector, analog_output3_selector, analog_output4_selector;
unsigned char aes_bypass, aes8_ltrt, monitor_mode;

/*******************************************************************/
/*	These are declarations of the Subroutines 		 			   */
/*	going to be used in the AMS8				   				   */
/*******************************************************************/
void port_init(void);
void initialization(void);
void watchdog_init(void);
unsigned char AUDIO_SYNC_CHECK(void);
unsigned char SD_CLOCK_PHASE_CHECK(void);

void READ_GS1531_STATUS(void);
void READ_GS1574_STATUS(void);

/****************************************************************/
/*	This section for initialization and useful subroutines  	*/
/****************************************************************/
//call this routine to initialise all peripherals
void initialization(void)
{
 //stop errant interrupts until set up

 CLI(); 	   			  //disable all interrupts
 XDIV  = 0x00; 			  //xtal divider
 XMCRA = 0x00; 			  //external memory
 port_init();
 //spi_init();
 watchdog_init();
 uart0_init();
 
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
 PORTA = 0xF5;
 DDRA  = 0x07;
 
 PORTB = 0xF4;
 DDRB  = 0xBF;
 
 PORTC = 0x3F; //m103 output only
 DDRC  = 0x80;
 
 PORTD = 0x00;
 DDRD  = 0xBF;
 
 PORTE = 0x2B;
 DDRE  = 0x74;
 
 PORTF = 0xFF;
 DDRF  = 0xF4;
 
 PORTG = 0x13;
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
/*****************************************************************/
void ALTERA_SORT(void)
{
 unsigned char temp;
 
 if ((pdialnorm_settings != dialnorm_settings) || (pdownmix_settings != downmix_settings)){
 	 //CAT_RESET;	   //cat552 reset
	 volume_level = 0;
	 ext_volume_level = 0;
	 speaker_mute = YES;
	 reset_enable = YES;
	 }
 else{
     //wait(3000);
	 //CAT_NORMAL_OPERATION;	   //cat552 reset
	 NOP();
	 }

 pdialnorm_settings = dialnorm_settings;
 pdownmix_settings = downmix_settings;
 
 	
 // 32 BITS (REG 1)	  		RESERVED
 ALTERA_BUFFER_out[0] = ALIGNED_DATA0;
 ALTERA_BUFFER_out[1] = ALIGNED_DATA1;
 ALTERA_BUFFER_out[2] = ALIGNED_DATA2;
 ALTERA_BUFFER_out[3] = ALIGNED_DATA3;
 
 // 32 BITS (REG 2)	  	  	RESERVED
 ALTERA_BUFFER_out[4] = audio_status;
 if (volume_reset == YES)
 	ALTERA_BUFFER_out[5] = 0;
 else
 	ALTERA_BUFFER_out[5] = volume_level;
 ALTERA_BUFFER_out[6] = ext_volume_level;
 ALTERA_BUFFER_out[7] = inputs_selected;
 
 // 32 BITS (REG 3)	  		RESERVED
 ALTERA_BUFFER_out[8] = raw_multi_mode;
 ALTERA_BUFFER_out[9] = summing_mode;
 ALTERA_BUFFER_out[10] = channel_monitor;
 ALTERA_BUFFER_out[11] = calibration_data;
 
 // 32 BITS (REG 4)	  	  	RESERVED
 ALTERA_BUFFER_out[12] = multi_mode;
 ALTERA_BUFFER_out[13] = cat_select | (downmix_settings << 3) | (dialnorm_settings << 4);
 ALTERA_BUFFER_out[14] = input_selector;
 ALTERA_BUFFER_out[15] = input_tally;
 
 // 32 BITS (REG 5)	  		RESERVED
 if ((dolby_mode == NO) && (raw_multi_mode == NO)){
 	ALTERA_BUFFER_out[16] = 0;
 	if (summing_mode == NO)
	   ALTERA_BUFFER_out[17] = (aes_bypass << 2) | (NO << 1) | (0 << 0);
	else
	   ALTERA_BUFFER_out[17] = (0 << 2) | (NO << 1) | (0 << 0);
 	ALTERA_BUFFER_out[18] = (analog_output4_selector << 4) | analog_output3_selector;
 	ALTERA_BUFFER_out[19] = (analog_output2_selector << 4) | analog_output1_selector;
	}
 else if (monitor_mode == 1){	// 5.1 MODE
 	if ((dolby_mode) || (raw_multi_mode)){
	   ALTERA_BUFFER_out[16] = 0;
 	   //ALTERA_BUFFER_out[17] = (aes_bypass << 2) | (aes8_ltrt << 1) | (monitor_mode << 0);
	   ALTERA_BUFFER_out[17] = (0 << 2) | (aes8_ltrt << 1) | (monitor_mode << 0);
 	   ALTERA_BUFFER_out[18] = (analog_output4_selector << 4) | 2;
 	   ALTERA_BUFFER_out[19] = (1 << 4) | 0;
	   }
	else{
	   ALTERA_BUFFER_out[16] = 0;
 	   //ALTERA_BUFFER_out[17] = (aes_bypass << 2) | (NO << 1) | (monitor_mode << 0);
 	   ALTERA_BUFFER_out[17] = (0 << 2) | (NO << 1) | (monitor_mode << 0);
 	   ALTERA_BUFFER_out[18] = (analog_output4_selector << 4) | 2;
 	   ALTERA_BUFFER_out[19] = (1 << 4) | 0;
	   }
 	}
 else{					  // st mode
 	if ((dolby_mode) || (raw_multi_mode)){
	   monitor_mode = 0;
 	   ALTERA_BUFFER_out[16] = 0;
 	   //ALTERA_BUFFER_out[17] = (aes_bypass << 2) | (aes8_ltrt << 1) | (monitor_mode << 0);
 	   ALTERA_BUFFER_out[17] = (0 << 2) | (aes8_ltrt << 1) | (monitor_mode << 0);
 	   ALTERA_BUFFER_out[18] = (analog_output4_selector << 4) | analog_output3_selector;
 	   ALTERA_BUFFER_out[19] = (analog_output2_selector << 4) | analog_output1_selector;
	   }
	else{
	   monitor_mode = 0;
 	   ALTERA_BUFFER_out[16] = 0;
 	   //ALTERA_BUFFER_out[17] = (aes_bypass << 2) | (NO << 1) | (monitor_mode << 0);
 	   ALTERA_BUFFER_out[17] = (0 << 2) | (NO << 1) | (monitor_mode << 0);
 	   ALTERA_BUFFER_out[18] = (analog_output4_selector << 4) | analog_output3_selector;
 	   ALTERA_BUFFER_out[19] = (analog_output2_selector << 4) | analog_output1_selector;
	   }
 	}
 
 // 32 BITS (REG 6)	  	  	RESERVED
 ALTERA_BUFFER_out[20] = 0;
 ALTERA_BUFFER_out[21] = 0;
 ALTERA_BUFFER_out[22] = 0;
 ALTERA_BUFFER_out[23] = 0;
 
 // 32 BITS (REG 7)	  	  	RESERVED
 ALTERA_BUFFER_out[24] = 0;
 ALTERA_BUFFER_out[25] = 0;
 ALTERA_BUFFER_out[26] = 0;
 ALTERA_BUFFER_out[27] = 0;
 
 // 32 BITS (REG 8)	  		RESERVED
 ALTERA_BUFFER_out[28] = 0;
 ALTERA_BUFFER_out[29] = 0;
 ALTERA_BUFFER_out[30] = 0;
 ALTERA_BUFFER_out[31] = 0;
 
 // 32 BITS (REG 9)	  	  	RESERVED
 ALTERA_BUFFER_out[32] = 0;
 ALTERA_BUFFER_out[33] = 0;
 ALTERA_BUFFER_out[34] = 0;
 ALTERA_BUFFER_out[35] = 0;
 
 // 32 BITS (REG 10)	  	  	RESERVED
 ALTERA_BUFFER_out[36] = 0;
 ALTERA_BUFFER_out[37] = 0;
 ALTERA_BUFFER_out[38] = 0;
 ALTERA_BUFFER_out[39] = 0;
 
 if (data_sync_verified == YES){
 	sd_hd = (ALTERA_BUFFER_in[24] & BIT7) >> 7;
 	smpte = (ALTERA_BUFFER_in[24] & BIT6) >> 6;
 	Audio_sync_flag = (ALTERA_BUFFER_in[24] & BIT5) >> 5;
 	SD_Astatus_clock_phase = ALTERA_BUFFER_in[26]; 
	Astatus = ALTERA_BUFFER_in[27];
 	
	SD_ch4_sample_count = ALTERA_BUFFER_in[28];
	SD_ch3_sample_count = ALTERA_BUFFER_in[29];
	SD_ch2_sample_count = ALTERA_BUFFER_in[30];
	SD_ch1_sample_count = ALTERA_BUFFER_in[31];
	 
	Dolby_Astatus = ALTERA_BUFFER_in[35];
	}
 
 if (dolby_mode){
 		//if ((dolby_mode_active == NO) && ((inputs_selected & BIT7) == 0)){
		//if ((dolby_mode != pdolby_mode) && ((inputs_selected & BIT7) == 0)){
		if (dolby_mode_active == NO){   //if (inputs_selected != 0x22)
		   //	  NOP();
	       cat_select = (inputs_selected & (0x70));
		   cat_select = (cat_select >> 4);
		   cat_select--;
		   cat_select |= BIT7;
		   }
	    
		dolby_mode_active = YES;
		reset_enable = YES;
		
		cat_select = (inputs_selected & (0x70));
		cat_select = (cat_select >> 4);
		cat_select--;;
		cat_select |= BIT7;
		   
		//temp = (inputs_selected-0x30)-1;
/*		temp = (inputs_selected & (0x70));
		temp = (temp >> 4);
		temp--;
		temp = (1 << temp);
		if ((Dolby_Astatus & temp) != 0)
	  	   Dformat = YES;
		else 
		  Dformat = NO;*/
 		
		//cat_select = (inputs_selected-0x30)-1;
		/*	   if ((input_monitor & (BIT0|BIT1|BIT2)) != 0)
	   	  input_tally = BIT1|BIT0| BIT2;
	   else*/
	   	   input_tally = input_monitor;
	   input_selector = input_monitor;
//	   }
	}
  else{
      cat_select &= ~BIT7;
 	  dolby_mode_active = NO;
	  reset_enable = YES;
 	  }
	  
 pdolby_mode = dolby_mode;
 
  
 if (raw_multi_mode){
 	input_tally = input_monitor;
	if (inputs_selected != 0)
	   input_selector = (1<<(inputs_selected-0x31));
	else 
	   input_selector = 0;
	multi_mode = multi_mode_start_position;
	multi_mode |= BIT7;
	}
 else{
    input_tally = input_monitor;
	input_selector = input_monitor;
	//multi_mode = 0;
	if (cat_select != 0)
	   //multi_mode = multi_mode_start_position;
	   multi_mode = 0;
 	}
 
 
 if (speaker_mute == YES){
 	MUTE_SPEAKERS;
	}
 else
 	 UNMUTE_SPEAKERS;
}
/*********************************************************************/
// data = the current status of the REGISTER that contains the ALIGNMENT DATA
// returns the 1 if data is correct, 0 if incorrect
// e.g. ERROR=ALIGNMENT_CHECK();

unsigned char ALTERA_ALIGNMENT_CHECK(void)
{
 unsigned char i = 0;
 
 if ((ALTERA_BUFFER_in[0] == ALIGNED_DATA0) && (ALTERA_BUFFER_in[1] == ALIGNED_DATA1) && (ALTERA_BUFFER_in[2] == ALIGNED_DATA2) && (ALTERA_BUFFER_in[3] == ALIGNED_DATA3)){
 	i = 0;
	error_checker = 0;
	error_counter_constant = ERROR_COUNTER1;
	data_sync_verified = YES;
	} 	 				 
 else if (error_checker <= error_counter_constant)
 	error_checker++;
 else{
 	i = 1;					 // an error has occurred
	error_checker = 0;
	error_counter_constant = ERROR_COUNTER1;
	data_sync_verified = NO;
	}
	
	
 return i;
}
/*********************************************************************/
// data = the current status of the REGISTER that contains the ALIGNMENT DATA
// returns the 1 if data is correct, 0 if incorrect
// e.g. ERROR=ALIGNMENT_CHECK();

unsigned char AUDIO_SYNC_CHECK(void)
{
 unsigned char i = 0;
 
 if (Audio_sync_flag == YES){
 	i = 0;
	audio_sync_error_checker = 0;
	audio_sync_error_counter_constant = AUDIO_SYNC_ERROR_COUNTER;
	} 	 				 
 else if (audio_sync_error_checker <= audio_sync_error_counter_constant)
 	audio_sync_error_checker++;
 else{
 	i = 1;					 // an error has occurred
	audio_sync_error_checker = 0;
	audio_sync_error_counter_constant = AUDIO_SYNC_ERROR_COUNTER;
	}
	
	
 return i;
}
/*********************************************************************/
// data = the current status of the REGISTER that contains the ALIGNMENT DATA
// returns the 1 if data is correct, 0 if incorrect
// e.g. ERROR=ALIGNMENT_CHECK();

unsigned char SD_CLOCK_PHASE_CHECK(void)
{
 unsigned char i = 0;
 unsigned char temp=1;
 
 if (((Astatus & BIT0) != 0) && ((SD_Astatus_clock_phase & BIT0) == 0))
 	temp = 0;
 if (((Astatus & BIT1) != 0) && ((SD_Astatus_clock_phase & BIT1) == 0))
 	temp = 0;
 if (((Astatus & BIT2) != 0) && ((SD_Astatus_clock_phase & BIT2) == 0))
 	temp = 0;
 if (((Astatus & BIT3) != 0) && ((SD_Astatus_clock_phase & BIT3) == 0))
 	temp = 0;
 if (((Astatus & BIT4) != 0) && ((SD_Astatus_clock_phase & BIT4) == 0))
 	temp = 0;
 if (((Astatus & BIT5) != 0) && ((SD_Astatus_clock_phase & BIT5) == 0))
 	temp = 0;
 if (((Astatus & BIT6) != 0) && ((SD_Astatus_clock_phase & BIT6) == 0))
 	temp = 0;
 if (((Astatus & BIT7) != 0) && ((SD_Astatus_clock_phase & BIT7) == 0))
 	temp = 0;
 
 	
 
 if (temp == 1){
 	i = 0;
	sd_clock_phase_error_checker = 0;
	sd_clock_phase_error_counter_constant = SD_CLOCK_PHASE_ERROR_COUNTER;
	} 	 				 
 else if (sd_clock_phase_error_checker <= sd_clock_phase_error_counter_constant)
 	sd_clock_phase_error_checker++;
 else{
 	i = 1;					 // an error has occurred
	sd_clock_phase_error_checker = 0;
	sd_clock_phase_error_counter_constant = SD_CLOCK_PHASE_ERROR_COUNTER;
	}
	
	
 return i;
}

/***************************************************************/
void UART0_transmit_counter(void)
{
 	if (transmit_counter0 != Transmit_Counter)
	   transmit_counter0++;
	else{
	   transmit_counter0 = 0;	   //start the transmit counter
	   if (uart_tx_data0 == 0){
	   	  UART0_transmit(POUND);
		  }
	   else if (uart_tx_data0 == 1){
		  UART0_transmit(chA);
		  }
	   else if (uart_tx_data0 == 2){
		  UART0_transmit(Dformat);
		  }
	   else if (uart_tx_data0 == 3){
	   	  UART0_transmit(chB);
		  }
	   else if (uart_tx_data0 == 4){
	   	  UART0_transmit(configuration);
		  }
	   else if (uart_tx_data0 == 5){
	   	  UART0_transmit(chC);	  
		  }
	   else if (uart_tx_data0 == 6){
	   	  UART0_transmit(ProgramNumber);
		  }
	   else if (uart_tx_data0 == 7){
	   	  UART0_transmit(dialnorm);
		  }
	   else if (uart_tx_data0 == 8){
	   	  UART0_transmit(chD);
		  }
	   else if (uart_tx_data0 == 9){
	   	  UART0_transmit(mixlevel);
		  }
	   else if (uart_tx_data0 == 10){
	   	  UART0_transmit(chR);
		  }
	   else if (uart_tx_data0 == 11){
	   	  UART0_transmit(frame_rate);
		  }
	   else if (uart_tx_data0 == 12){
	   	  UART0_transmit(chT);
		  }
	   else if (uart_tx_data0 == 13){
	   	  UART0_transmit(data_rate);
		  }
	   else if (uart_tx_data0 == 14){
	   	  UART0_transmit(chX);
	   	  }
	   else if (uart_tx_data0 == 15){
	   	  UART0_transmit(dolby_mode_active);
		  }
	   else if (uart_tx_data0 == 16){
	   	  if (extended_bitstream_request == chA)
		  	 UART0_transmit(dolby_bitstream_mode);
		  else if (extended_bitstream_request == chB)
		  	 UART0_transmit(dolby_surround_mode);
		  else if (extended_bitstream_request == chC)
		  	 UART0_transmit(center_mixlevel);
		  else if (extended_bitstream_request == chD)
		  	 UART0_transmit(surround_mixlevel);
		  else if (extended_bitstream_request == chE)
		  	 UART0_transmit(rf_overmodulation);
		  //else if (extended_bitstream_request == chF)
		  //	 UART0_transmit(begin_gain);
		  //else if (extended_bitstream_request == chG)
		  //	 UART0_transmit(end_gain);
		  else if (extended_bitstream_request == chH)
		  	 UART0_transmit(room_type);
		  else if (extended_bitstream_request == chI)
		  	 UART0_transmit(dolby_samplerate);
		  else if (extended_bitstream_request == chJ)
		  	 UART0_transmit(bit_depth);
		  
		  else if (extended_bitstream_request == chK)
		  	 UART0_transmit(DD_lt_rt_surround_mix);
		  else if (extended_bitstream_request == chL)
		  	 UART0_transmit(DD_lt_rt_center_mix);
		  else if (extended_bitstream_request == chM)
		  	 UART0_transmit(DD_stereo_downmix);
		  else if (extended_bitstream_request == chN)
		  	 UART0_transmit(DD_lo_ro_center_mix);
		  else if (extended_bitstream_request == chO)
		  	 UART0_transmit(DD_lo_ro_surround_mix);
		  
		  else if (extended_bitstream_request == chP)
		  	 UART0_transmit(dolby_surround_ex);
		  else if (extended_bitstream_request == chQ)
		  	 UART0_transmit(dolby_headphone);
		  else if (extended_bitstream_request == chR)
		  	 UART0_transmit(ad_converter);
		  else if (extended_bitstream_request == chS)
		  	 UART0_transmit(dynamic_range_gain);
		  else if (extended_bitstream_request == chT)
		  	 UART0_transmit(compression_gain);
		  else if (extended_bitstream_request == chU)
		  	 UART0_transmit(original_bitstream);
		  else if (extended_bitstream_request == chV)
		  	 UART0_transmit(copyright);
		  else if (extended_bitstream_request == chW)
		  	 UART0_transmit(DC_highpass_filter);
		  else if (extended_bitstream_request == chX)
		  	 UART0_transmit(bandwidth_lowpass_filter);
		  else if (extended_bitstream_request == chY)
		  	 UART0_transmit(LFE_lowpass_filter);
		  else if (extended_bitstream_request == chZ)
		  	 UART0_transmit(surround_3db_attn);
		  else if (extended_bitstream_request == chF)
		  	 UART0_transmit(surround_90_phase_shift);
	   	 
		  else if (uart_tx_data0 == 17){
		  	 UART0_transmit(chK);
			 }
		  else if (uart_tx_data0 == 18){
		  	 UART0_transmit(analog_available);
			 }
		  else
		  	 UART0_transmit(NOT_AVAILABLE);
		  }
	   else if (uart_tx_data0 == 17){
	   	  UART0_transmit(chS);
		  }
	   else if (uart_tx_data0 == 18){
	      UART0_transmit(sdi_format);
		  }
	   else if (uart_tx_data0 == 19){
	   	  UART0_transmit(DOLLAR);
		  }
	   //else if (uart_tx_data0 == 9){
	   else
	   	  uart_tx_data0 = 0;
		  //}
	   }
}
/*************************************************************/
void UART0_translate(unsigned char *data_buffer)
{
  unsigned char index2=0;
  unsigned char i = 0;
  unsigned char data_temp;
    
  if ((uart_new_data_sorted0 != 0) && (uart_sort_data0 == NO)){
 	uart_new_data_sorted0--;
	if ((uart_received_POUND0 == NO) && (*(data_buffer + translate_index0) == POUND)){
		//POUND_index = data_buffer + translate_index0;	   // hold index for sorting purposes
		uart_received_POUND0 = YES;
		rx_index_temp0 = 0;
		//rx_buffer[7] = 0;  	   // erase content in rx_buffer in case of small data packet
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
	 	
	    // check if F command reception
  	    if ((rx_buffer[0] == chF) && (index2 == 0)){
		  	index2++;
			 }
        if ((rx_buffer[0] == chF) && (index2 == 1)){
		  	 //index2++;
			 index2 = 4;
			 if ((rx_buffer[1] < VOL_HUND_MAX) && (rx_buffer[2] < VOL_TENS_MAX) && (rx_buffer[3] < VOL_ONES_MAX)){
			 	volume_level = rx_buffer[1]*100 + rx_buffer[2]*10 + rx_buffer[3];
				//monitor = YES;
				}
			 else if ((rx_buffer[1] == chF) && (rx_buffer[2] == chF) && (rx_buffer[3] == chF))
			    volume_level = 0;
			 }
  	    if ((rx_buffer[0] == chF) && (index2 = 4)){
		     index2 = 7;
			 //mute_enabled = NO;
			 //monitor = NO;
			 if ((rx_buffer[4] < VOL_HUND_MAX) && (rx_buffer[5] < VOL_TENS_MAX) && (rx_buffer[6] < VOL_ONES_MAX)){
			 	ext_volume_level = rx_buffer[4]*100 + rx_buffer[5]*10 + rx_buffer[6];
				//monitor = YES;
				}				
			 else if ((rx_buffer[4] == chF) && (rx_buffer[5] == chF) && (rx_buffer[6] == chF))
			    ext_volume_level = 0;
			 }
		// check if E command reception
  	    if ((rx_buffer[7] == chE) && (index2 == 7)){
		  	 index2++;
			 }
    
	    if ((rx_buffer[7] == chE) && (index2 == 8)){
		  	 index2++;
			 input_type = rx_buffer[8];
			 if (input_type != pinput_type){
			 	SAVE_DATA(SOURCE_ADDRESS, input_type);
				WDR();
				pinput_type = input_type;
				}
			 }
  	    if ((rx_buffer[9] == chE) && (index2 == 9)){
			 index2++;
			 if ((rx_buffer[9] > NO0) && (rx_buffer[9] < (NO_OF_INPUTS+1))){
			 	if (input != rx_buffer[9]){
			 	   volume_reset = YES;
				   input_stable_checker = 0;
			 	   }
			 	else{
			 	  if (volume_reset == YES){
 				  	 if (input_stable_checker <= INPUT_STABLE_COUNT)
 				  	 	input_stable_checker++;
 				  	 else{
				  	 	  input_stable_checker = 0;
						  volume_reset = NO;
						  }
				  	 }
				  }
			   input = rx_buffer[9];
			   }
			 }
        
		if ((rx_buffer[0] == chF) && (index2 == 10)){
			 uart_sort_data0 = NO;
			 index2 = 0;
			 
			 //SPI_disable();	   // if volume change disable metadata reads
			 
			 while (i < RX_BUFFER){
			 	   rx_buffer[i] = 0;
				   i++;
				   }
			 }
		
	  /************************************************************/
	 	// check if general response A, B, C, E, F, G or A, B, C
		if ((rx_buffer[0] == chA) && (rx_buffer[1] == chB) && (rx_buffer[2] == chD) && (rx_buffer[4] == chE) && (rx_buffer[7] == chF) && (rx_buffer[14] == chG) 
		   				  && (rx_buffer[17] == chP) && (rx_buffer[19] == chS) && (rx_buffer[21] == chY) && (rx_buffer[23] == chM) && (rx_buffer[29] == chN)
						  ){
		// check if A command reception
  		if ((rx_buffer[0] == chA) && (index2 == 0)){
		  	 index2++;
			 }
        // check if B command reception
  	    if ((rx_buffer[1] == chB) && (index2 == 1)){
		  	 index2++;
			 }
        
		// check if C command reception
  	    if ((rx_buffer[2] == chD) && (index2 == 2)){
		  	 index2++;
			 }
        
		if ((rx_buffer[2] == chD) && (index2 == 3)){
			 index2++;
			 dialnorm_settings = rx_buffer[3];
			 }		
		
		/*if ((rx_buffer[2] == chC) && (index2 == 4) && (rx_buffer[7] != chF)){
		  	 uart_sort_data0 = NO;
			 index2 = 0;
			 while (i < RX_BUFFER){
			 	   rx_buffer[i] = 0;
				   i++;
				   }
			 }*/
			 
		// check if E command reception
  	    if ((rx_buffer[4] == chE) && (index2 == 4)){
		  	 index2++;
			 }
    
	    if ((rx_buffer[4] == chE) && (index2 == 5)){
		  	 index2++;
			 input_type = rx_buffer[5];
			 if (input_type != pinput_type){
			 	SAVE_DATA(SOURCE_ADDRESS, input_type);
				WDR();
				pinput_type = input_type;
				dolby_reset = YES;
				}
			 }
  	    if ((rx_buffer[4] == chE) && (index2 == 6)){
			 index2++;
			 if ((rx_buffer[6] > NO0) && (rx_buffer[6] < (NO_OF_INPUTS+1))){
			 	if (input != rx_buffer[6]){
			 	   volume_reset = YES;
				   input_stable_checker = 0;
			 	   }
			 	else{
			 	  if (volume_reset == YES){
 				  	 if (input_stable_checker <= INPUT_STABLE_COUNT)
 				  	 	input_stable_checker++;
 				  	 else{
				  	 	  input_stable_checker = 0;
						  volume_reset = NO;
						  }
				  	 }
				  }
			  input = rx_buffer[6];
			  }
			 }
        
		// check if F command reception
  	    if ((rx_buffer[7] == chF) && (index2 == 7)){
		  	 index2++;
			 }
  	    if ((rx_buffer[7] == chF) && (index2 == 8)){
			 //index2++;
			 index2 = 11;
			 if ((rx_buffer[8] < VOL_HUND_MAX) && (rx_buffer[9] < VOL_ONES_MAX) && (rx_buffer[10] < VOL_ONES_MAX)){
			 	volume_level = rx_buffer[8]*100 + rx_buffer[9]*10 + rx_buffer[10];
				//monitor = YES;
				}
			 else if ((rx_buffer[8] == chF) && (rx_buffer[9] == chF) && (rx_buffer[10] == chF))
			 	  //mute_enabled = YES;
				  //monitor = NO;
				  volume_level = 0;
			 }
		if ((rx_buffer[7] == chF) && (index2 == 11)){
		     index2 = 14;
			 //mute_enabled = NO;
			 //monitor = YES;
			 if ((rx_buffer[11] < VOL_HUND_MAX) && (rx_buffer[12] < VOL_TENS_MAX) && (rx_buffer[13] < VOL_ONES_MAX)){
			 	ext_volume_level = rx_buffer[11]*100 + rx_buffer[12]*10 + rx_buffer[13];
				//monitor = YES;
				}
			 else if ((rx_buffer[11] == chF) && (rx_buffer[12] == chF) && (rx_buffer[13] == chF)){
			 	//mute_enabled = YES;
				//monitor = NO;
				ext_volume_level = 0;
				}
			 }
		// check if G command reception
		if ((rx_buffer[14] == chG) && (index2 == 14)){
			 index2++;
			 }
		if ((rx_buffer[14] == chG) && (index2 == 15)){
		  	 index2++;
			 input_monitor = rx_buffer[15];
			 //input_selected = rx_buffer[15];
			 
/*			 preset_index = NO_PRESET;
			 if (mode == MODE2){
			 	if (preset_index != current_preset)
				   save_data = YES;
				else
				   save_data = NO;
			 
			 	save_preset = current_preset;	   // save current previous preset parameters
			 	current_preset = preset_index;
			 	}*/
			 }
		
		if ((rx_buffer[14] == chG) && (index2 == 16)){
			 index2++;
			 //preset_selector = rx_buffer[16];
			 channel_monitor = rx_buffer[16];
			 } 	
		// check if P command reception
		if ((rx_buffer[17] == chP) && (index2 == 17)){
			 index2++;
			 }
		if ((rx_buffer[17] == chP) && (index2 == 18)){
		  	 index2++;
			 inputs_selected = rx_buffer[18];
			 }
		// check if P command reception
		if ((rx_buffer[19] == chS) && (index2 == 19)){
			 index2++;
			 }
		if ((rx_buffer[19] == chS) && (index2 == 20)){
		  	 index2++;
			 speaker_mute = (INVERT_DATA(rx_buffer[20]) & BIT0);
			 }
		// check if X command reception
		if ((rx_buffer[21] == chY) && (index2 == 21)){
			 index2++;
			 }
		if ((rx_buffer[21] == chY) && (index2 == 22)){
		  	 index2++;
			 calibration_data = rx_buffer[22];
			 //preset_gain_receive = NO;
			 }
	    
		// check if X command reception
		if ((rx_buffer[23] == chM) && (index2 == 23)){
			 index2++;
			 }
		// check if X command reception
		if ((rx_buffer[23] == chM) && (index2 == 24)){
		  	 index2++;
			 raw_multi_mode = rx_buffer[24];
			 }
		// check if X command reception
		if ((rx_buffer[23] == chM) && (index2 == 25)){
		  	 index2++;
			 summing_mode = rx_buffer[25] & 0x0F;
			 input_monitor = input_monitor | rx_buffer[25] & 0xF0;
			 }
		// check if X command reception
		if ((rx_buffer[23] == chM) && (index2 == 26)){
		  	 index2++;
			 dolby_mode = rx_buffer[26];
			 }
		// check if X command reception
		if ((rx_buffer[23] == chM) && (index2 == 27)){
		  	 index2++;
			 multi_mode_start_position = rx_buffer[27];
			 }
		// check if X command reception
		if ((rx_buffer[23] == chM) && (index2 == 28)){
		  	 index2++;
			 downmix_settings = rx_buffer[28];
			 }
		
		// check if X command reception
		if ((rx_buffer[29] == chN) && (index2 == 29)){
			 index2++;
			 }
		// check if X command reception
		if ((rx_buffer[29] == chN) && (index2 == 30)){
		  	 index2++;
			 analog_output1_selector = rx_buffer[30] & (BIT3|BIT2|BIT1|BIT0);
			 analog_output2_selector = (rx_buffer[30] & (BIT7|BIT6|BIT5|BIT4)) >> 4;
			 }
		// check if X command reception
		if ((rx_buffer[29] == chN) && (index2 == 31)){
		  	 index2++;
			 analog_output3_selector = rx_buffer[31] & (BIT3|BIT2|BIT1|BIT0);
			 analog_output4_selector = (rx_buffer[31] & (BIT7|BIT6|BIT5|BIT4)) >> 4;
			 }
		// check if X command reception
		if ((rx_buffer[29] == chN) && (index2 == 32)){
		  	 index2++;
			 aes_bypass = rx_buffer[32];
			 }
		// check if X command reception
		if ((rx_buffer[29] == chN) && (index2 == 33)){
		  	 index2 = 23;
			 monitor_mode = rx_buffer[33] & (BIT3|BIT2|BIT1|BIT0);
			 aes8_ltrt = (rx_buffer[33] & (BIT7|BIT6|BIT5|BIT4)) >> 4;
			 }
		
		if ((rx_buffer[21] == chY) && (index2 == 23)){
		 	 uart_sort_data0 = NO;
			 index2 = 0;
			 //preset_gain_receive = NO;
	 		 
			 while (i < RX_BUFFER){
			 	   rx_buffer[i] = 0;
				   i++;
				   }
			 
			 if (setup_mode == YES){
			 	mode = setup_temp_mode;		  //change mode to mode from User
				//SAVE_MODE_IN_EEPROM();
			  	setup_mode = NO;
				}
			 }
			}
	    else{
		 uart_received_POUND0 = NO;
		 uart_received_DOLLAR0 = NO;
		 uart_sort_data0 = NO;
		 while (i < RX_BUFFER){
			   rx_buffer[i] = 0;
			   i++;
			   }
			 
		 if (setup_mode == YES){
		 	mode = setup_temp_mode;		  //change mode to mode from User
			//SAVE_MODE_IN_EEPROM();
		  	setup_mode = NO;
			}
		}
	   }
	 else if (uart_received_POUND0 != YES){
	   uart_received_POUND0 = NO;
	   uart_received_DOLLAR0 = NO;
	   uart_sort_data0 = NO;
	   }
  }
}
/******************************************************************/
void READ_GS1531_STATUS(void)
{
 if (READ_GS1531_LOCK_STATUS(GS1531_LOCK_PORT1, gs1531_lock_pin1) != 0)
    gs1531_lock = NO_LOCK;
 else
  	gs1531_lock = LOCK;
}
/******************************************************************/
void READ_GS1574_STATUS(void)
{
 if (READ_GS1574_LOCK_STATUS(GS1574_LOCK_PORT1, gs1574_lock_pin1) != 0)
    cd1 = NO_LOCK;
 else
  	cd1 = LOCK;

 if (READ_GS1574_LOCK_STATUS(GS1574_LOCK_PORT2, gs1574_lock_pin2) != 0)
   cd2 = NO_LOCK;
 else
   cd2 = LOCK;
}

/*****************************************************************/
/*			MAIN PROGRAM STARTS HERE							 */
/*****************************************************************/
void main()
{
 	unsigned char temp;
	
 	initialization();
 	GLOBAL_RESET;
	ALTERA_FSYNCH_LOW;
	
	//PORTG &= ~BIT0;	   //cat552 reset
	CAT_RESET;
	
	wait(500);
	wait(500);
	wait(500);
	
	wait(500);
	wait(500);
	wait(500);
	
	wait(500);
	wait(500);
	wait(500);
	
	SHARC_RESET(1000);
	ALTERA_RESET(1000);
	//GS1559_WRITE_REGISTER();
	}/*
	wait(500);
	wait(500);
	wait(500);
	
	wait(500);
	wait(500);
	wait(500);
			
	ALTERA_SORT();
	ALTERA_read_write();
	
	//PORTG |= BIT0;		//cat552 reset
	CAT_NORMAL_OPERATION;
	
 	while(1)
 			{
   	 		
			WDR();
			
	//		READ_GS1574_STATUS();
			
			if (input == NO2){
			   GS1559_INPUT2(PORTA, BIT2);	 //DD2
			   UNMUTE_GS1574(PORTA, BIT1);	 //UNMUTE 1
			   MUTE_GS1574(PORTA, BIT0);	 //MUTE 2
			   }
			else if (input == NO1){
			   GS1559_INPUT1(PORTA, BIT2);	 //DD1
			   UNMUTE_GS1574(PORTA, BIT0);	 //UNMUTE 2
			   MUTE_GS1574(PORTA, BIT1);	 //MUTE 1
			   }
			else{
			   MUTE_GS1574(PORTA, BIT0);	 //MUTE 2
			   MUTE_GS1574(PORTA, BIT1);	 //MUTE 1
			   }
	
			PROCESS_SDI_LOCK_STATUS();

			WDR();
			
			UART0_translate(uart_rx_buffer0);			 		   // translate data from main board and return that data is valid and allow for tranmission to occur
			UART0_transmit_counter();							   // transmit the data to the main board only if it is asking for a response
			
			WDR();
			
			ALTERA_SORT();
			ALTERA_read_write();
			error0 = ALTERA_ALIGNMENT_CHECK();
			
			if (data_sync_verified == YES){
			   NORMAL_OPERATION;
			   error1 = AUDIO_SYNC_CHECK();
			   error2 = SD_CLOCK_PHASE_CHECK();
			   }
			
			if (dolby_mode_active){
			   DOLBY_DECODER_STATUS();
			   DOLBY_CAT552_AUDIO_ERROR_CHECK();
			   }
			else
			   RESET_COUNTER();
			   	   
			if ((reset_enabled == YES) && (global_reset_error_checker <= GLOBAL_RESET_COUNTER))
			  global_reset_error_checker++;
 			else{
 			  reset_enabled = NO;					 // an error has occurred
			  global_reset_error_checker = 0;
			  }
	 
			if ((error2 == YES) && (sdi_format == SD_FORMAT)){
			  if (reset_enabled == NO)
			  	 GLOBAL_RESET;
			  reset_enabled = YES;
			  //SHARC_RESET(1000);
			  }
			
			if ((error1 == YES) && (CD != NO_LOCK)){
			  //GLOBAL_RESET;
			  SHARC_RESET(1000);
			  NOP();
			  }
			
			if (error0 == YES){
			  if (reset_enabled == NO)
			  	 GLOBAL_RESET;
			  reset_enabled = YES;
			  }
			  
			if (CD == NO){
			   if (pCD == YES){
			   	  //SHARC_RESET(1000);
				  if (reset_enabled == NO)
			  	  	 GLOBAL_RESET;
			      reset_enabled = YES;
				  }
			   pCD = CD;
			   }
			else if (CD == YES){
			   if (pCD == NO){
			   	  if (reset_enabled == NO)
			  	  	 GLOBAL_RESET;
			  	  reset_enabled = YES;
				  //SHARC_RESET(1000);
				  }
			   pCD = CD;
			   }
			
			WDR();
		 	
			}
}





