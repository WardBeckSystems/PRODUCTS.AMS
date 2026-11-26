//November 1, 2007

//128K of Program Flash
//4k of EEPROM and SRAM

#include "common.h"

#define RX_BUFFER 			 23
#define RX_BUFFER_SIZE		 RX_BUFFER+1

#define VOLUME_START_UP		  30
#define VOL_HUND_MAX		  1
#define VOL_TENS_MAX		  10
#define VOL_ONES_MAX		  10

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

#define AES75						1
#define AES110						2
#define ANALOG						3
#define SDI12						4
#define SDI34						5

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

#define FIXED						1
#define VARIABLE					0

unsigned char transmit_counter0;
unsigned char uart_sort_data0 = 0;
unsigned char uart_received_POUND0 = NO;
unsigned char uart_received_DOLLAR0 = NO;
unsigned char translate_index0 = 0;
unsigned char rx_index_temp0 = 0;
unsigned char rx_buffer[RX_BUFFER_SIZE];

/*, uart_tx_index0 = 0;
unsigned char tx_send_data0 = 0, rx_index0 = UART_TRANSMIT_BUFFER;
unsigned char POUND_index = 0, DOLLAR_index = 0;
unsigned char rx_buffer[RX_BUFFER_SIZE];
, uart_byte0 = 0, uart_byte0_next = 0;
*/
unsigned char input = NO1, input_type = AES75, volume;
unsigned char pinput_type = AES75;
unsigned char preset_index = NO_PRESET, current_preset = NO_PRESET, save_preset = NO_PRESET, preset_selector = LEFT_AND_RIGHT_OFF;
unsigned char mode;

unsigned char PLEenable = YES, PLE = YES, pPLEenable = YES;
unsigned char output = VARIABLE;
unsigned char monitorON = 0x10;
unsigned char voiceover = NO, VoiceoverEnable = 0, swap = 0;

// SPI and Metadata Declarations
unsigned char configuration, Dflags, Dformat, Dstatus, Dvideo;
unsigned char mode1 = 0, mode2 = 0, ProgramNumber = NO1;
unsigned char dialnorm, dialnorm1, dialnorm2, dialnorm3, dialnorm4, dialnorm5, dialnorm6, dialnorm7, dialnorm8;
unsigned char frame_rate, data_rate;
unsigned char pinput;
unsigned char bit_depth = NOT_AVAILABLE;
unsigned char dolby_reset = NO;
unsigned char bootloader = NO;
unsigned char mode_select;
unsigned char solo_selection;
unsigned char mode4_flag = NO;
unsigned char mode4_non_input4_select = 0;
unsigned char preset_gain_receive = NO;
unsigned char error_checker = 0;
unsigned char room_type;
unsigned char analog_available;

unsigned char speaker_enabled = YES;
unsigned char mute_speaker_flag = 0;
unsigned char calibration_data = 1;
unsigned char calibration = 61;
unsigned char dialnorm_enabled = YES;
unsigned char dialnorm_settings = 0xFF;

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
unsigned char frame_sync, frame_sync1, frame_sync2, buffer_full, receive_in;
unsigned char buffer_count = 0;
unsigned int loop_counter = 0;
unsigned char extended_bitstream_request;

unsigned char reference;
unsigned char speaker_mute = NO, volume_level = VOLUME_START_UP;
unsigned char monitor = 0, audio_monitor;
unsigned char volume1L, volume2L, volume3L, volume4L, volume5L;
unsigned char volume6L, volume7L, volume8L, volume9L, volume10L;
unsigned char volume1R, volume2R, volume3R, volume4R, volume5R;
unsigned char volume6R, volume7R, volume8R, volume9R, volume10R;
unsigned char output1, output2, output3, output4;

/***************************************************************
   PROTOTYPES
****************************************************************/

void port_init(void);
void initialization(void);
void watchdog_init(void);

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
 	 
 	 MCUCR = 0x00;
	 MCUCSR = 0x00;	 		  //JTAG enabled
	 EICRA = 0x00; 	 		  //extended ext ints
 	 EICRB = 0x00; 	 		  //extended ext ints
 	 EIMSK = 0x00;
 	 TIMSK = 0x00; 			  //timer interrupt sources
 	 ETIMSK = 0x00; 		  //extended timer interrupt sources
 	 SEI();   				  //re-enable interrupts
	 
}
/****************************************************************/
void port_init(void)
{
 PORTA = 0x01;
 DDRA  = 0x07;
 
 PORTB = 0xFF;
 DDRB  = 0x00;
 
 PORTC = 0xFF; //m103 output only
 DDRC  = 0x00;
 
 PORTD = 0x2F;
 DDRD  = 0xF0;
 
 PORTE = 0x1F;
 DDRE  = 0xFF;
 
 PORTF = 0xF3;
 DDRF  = 0x0C;
 
 PORTG = 0x00;
 DDRG  = 0x1F;
}
/******************************************************************/
//Watchdog initialisation
// prescale: 16K cycles
void watchdog_init(void)
{
 WDR(); //this prevents a timout on enabling
 WDTCR = 0x08; //WATCHDOG ENABLED - dont forget to issue WDRs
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
	   	  UART0_transmit(extended_bitstream_request);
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
			 if (input != rx_buffer[6])
			 	dolby_reset = YES;
			 input = rx_buffer[6];
			 }
        
		// check if F command reception
  	    if ((rx_buffer[7] == chF) && (index2 == 7)){
		  	 index2++;
			 }
  	    if ((rx_buffer[7] == chF) && (index2 == 8)){
			 //index2++;
			 index2 = 11;
			 if ((rx_buffer[8] < VOL_HUND_MAX) && (rx_buffer[9] < VOL_TENS_MAX) && (rx_buffer[10] < VOL_ONES_MAX)){
			 	volume_level = rx_buffer[8]*100 + rx_buffer[9]*10 + rx_buffer[10];
				//mute_enabled = NO;
				monitor = YES;
				}
			 else if ((rx_buffer[8] == chF) && (rx_buffer[9] == chF) && (rx_buffer[10] == chF))
			 	  //mute_enabled = YES;
				  monitor = NO;
			 }
		
		// check if G command reception
		if ((rx_buffer[11] == chG) && (index2 == 11)){
			 index2++;
			 }
		if ((rx_buffer[11] == chG) && (index2 == 12)){
		  	 index2++;
			 audio_monitor = rx_buffer[12];
			 }
		
		if ((rx_buffer[11] == chG) && (index2 == 13)){
			 index2++;
			 preset_selector = rx_buffer[13];
			 } 	
		// check if P command reception
		if ((rx_buffer[14] == chP) && (index2 == 14)){
			 index2++;
			 }
		if ((rx_buffer[14] == chP) && (index2 == 15)){
		  	 index2++;
			 PLEenable = rx_buffer[15];
			 }
		
		// check if V command reception
		if ((rx_buffer[16] == chV) && (index2 == 16)){
			 index2++;
			 }
		if ((rx_buffer[16] == chV) && (index2 == 17)){
		  	 index2++;
			 voiceover = rx_buffer[17];
			 }
		 
		// check if X command reception
		if ((rx_buffer[18] == chX) && (index2 == 18)){
			 index2++;
			 }
		if ((rx_buffer[18] == chX) && (index2 == 19)){
		  	 uart_sort_data0 = NO;
			 index2 = 0;
			 extended_bitstream_request = rx_buffer[19];
			 
			 preset_gain_receive = NO;
	 		 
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
		  	 //index2++;
			 index2 = 4;
			 if ((rx_buffer[1] < VOL_HUND_MAX) && (rx_buffer[2] < VOL_TENS_MAX) && (rx_buffer[3] < VOL_ONES_MAX)){
			 	volume_level = rx_buffer[1]*100 + rx_buffer[2]*10 + rx_buffer[3];
				//mute_enabled = NO;
				monitor = YES;
				}
			 else if ((rx_buffer[1] == chF) && (rx_buffer[2] == chF) && (rx_buffer[3] == chF))
			 	  //mute_enabled = YES;
				  monitor = NO;
			 //volume_level = rx_buffer[1]*100 + rx_buffer[2]*10 + rx_buffer[3];
			 }
  	    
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
			 if (input != rx_buffer[6])
			 	dolby_reset = YES;
			 input = rx_buffer[6];
			 }
        
		if ((rx_buffer[0] == chF) && (index2 == 7)){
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


/*************************************************************/
/********************* THE MAIN PROGRAM **********************/
/*************************************************************/
void main()
{
 initialization();
 
 wait(5000);
 wait(5000);
 wait(5000);
 
 uart0_init();
 ALTERA_RESET(1000);
 SHARC_RESET(1000);
 
 while(1){
 	
	
	WDR();
			
	// These are routines that deal with the UART0
			
	UART0_translate(uart_rx_buffer0);			 		   // translate data from main board and return that data is valid and allow for tranmission to occur
	UART0_transmit_counter();							   // transmit the data to the main board only if it is asking for a response
			
	WDR();
			
	
	}
}
