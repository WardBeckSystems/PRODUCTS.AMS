#include <iom128v.h>	//The ATMEGA128 header file supplied by ICC AVR
#include <macros.h>		//The Asm-to-C header file for common functions such as NOP, WDR etc.

#include "common.h"
#include "altera.h"

unsigned char ALTERA_BUFFER_out[ALTERA_BUFFER];
unsigned char ALTERA_BUFFER_in[ALTERA_BUFFER];

unsigned char pdialnorm_settings = 0xFF;
unsigned char dialnorm_settings;
unsigned char pdownmix_settings = 0xFF;
unsigned char downmix_settings;
unsigned char volume_level = VOLUME_START_UP;
unsigned char ext_volume_level = FIXED_VOLUME;
unsigned char speaker_mute = NO;
unsigned char volume_reset = YES;
unsigned char inputs_selected;
unsigned char raw_multi_mode;
unsigned char summing_mode = NO;
unsigned char channel_monitor = LEFT_AND_RIGHT;
unsigned char calibration_data;
unsigned char multi_mode = NO;
unsigned char cat_select;
unsigned char input_selector;
unsigned char input_tally;
unsigned char dolby_mode;
unsigned char aes_bypass;
unsigned char analog_output1_selector;
unsigned char analog_output2_selector;
unsigned char analog_output3_selector;
unsigned char analog_output4_selector;
unsigned char monitor_mode;
unsigned char aes8_ltrt;
unsigned char data_sync_verified = NO;
unsigned char Audio_sync_flag;
unsigned char SD_Astatus_clock_phase;
unsigned char Astatus;
unsigned char SD_ch1_sample_count = 0;
unsigned char SD_ch2_sample_count = 0;
unsigned char SD_ch3_sample_count = 0;
unsigned char SD_ch4_sample_count = 0;
unsigned char Dolby_Astatus;
unsigned char dolby_mode_active = NO;
unsigned char input_monitor = 0;
unsigned char multi_mode_start_position = 1;

unsigned int error_checker = 0;

unsigned int audio_sync_error_checker = 0;

unsigned int sd_clock_phase_error_checker = 0;

unsigned char audio_status;
unsigned char pdolby_mode = 0xFF;
unsigned int error_counter_constant = ERROR_COUNTER;
unsigned int audio_sync_error_counter_constant = AUDIO_SYNC_ERROR_COUNTER;
unsigned int sd_clock_phase_error_counter_constant = SD_CLOCK_PHASE_ERROR_COUNTER;

/**
 * Copy from Tim's
 * Resets the FPGA Chip for a certain amount of time
 * not used anymore
 */
void ALTERA_RESET(unsigned int delay)
{
   ALTERA_RESET_PORT |= altera_reset;	   	 // altera in reset
   ALTERA9_RESET_PORT |= altera9_reset;
 
   while (delay != 0)
   {
      WDR();
  	  delay--;
   }
 
   ALTERA_RESET_PORT &= ~altera_reset;	// altera out of reset
   ALTERA9_RESET_PORT &= ~altera9_reset;	// altera out of reset
}

/**
 * Copy from Tim's
 * prepares the data to be sent to the old fpga spi core
 * also reads back the data from the old fpga spi core
 */
void ALTERA_SORT(void)
{
   unsigned char temp;
 
   if ((pdialnorm_settings != dialnorm_settings) || (pdownmix_settings != downmix_settings))
   {
      volume_level = 0;
	  ext_volume_level = 0;
	  speaker_mute = YES;
	  reset_enable = YES;
   }
   else
   {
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
   //ALTERA_BUFFER_out[5] = VOLUME_START_UP; //Ali-Add
   //ALTERA_BUFFER_out[6] = VOLUME_START_UP; //Ali-Add
   ALTERA_BUFFER_out[7] = inputs_selected;
 
   // 32 BITS (REG 3)	  		RESERVED
   ALTERA_BUFFER_out[8] = raw_multi_mode;
   ALTERA_BUFFER_out[9] = summing_mode;
   ALTERA_BUFFER_out[10] = channel_monitor;
   ALTERA_BUFFER_out[11] = calibration_data;
 
   // 32 BITS (REG 4)	  	  	RESERVED
   //Ali-Rem ALTERA_BUFFER_out[12] = multi_mode;
//Ali-Add Start 
   if (raw_multi_mode)
      ALTERA_BUFFER_out[12] = multi_mode;
   else
      ALTERA_BUFFER_out[12] = 0;
//Ali-Add End		
   ALTERA_BUFFER_out[13] = cat_select | (downmix_settings << 3) | (dialnorm_settings << 4);
   ALTERA_BUFFER_out[14] = input_selector;
//Ali-Add Start
   if (ALTERA_BUFFER_out[14] == BIT1)
      NOP();
//Ali-Add End   
   ALTERA_BUFFER_out[15] = input_tally;
 
   // 32 BITS (REG 5)	  		RESERVED
   if ((dolby_mode == NO) && (raw_multi_mode == NO))
   {
      ALTERA_BUFFER_out[16] = 0;
      if (summing_mode == NO)
	     ALTERA_BUFFER_out[17] = (aes_bypass << 2) | (NO << 1) | (0 << 0);
	  else
	     ALTERA_BUFFER_out[17] = (0 << 2) | (NO << 1) | (0 << 0);
 	  ALTERA_BUFFER_out[18] = (analog_output4_selector << 4) | analog_output3_selector;
 	  ALTERA_BUFFER_out[19] = (analog_output2_selector << 4) | analog_output1_selector;
   }
   else if (monitor_mode == 1)
   {	// 5.1 MODE
      if ((dolby_mode) || (raw_multi_mode))
	  {
	     ALTERA_BUFFER_out[16] = 0;
	   	 ALTERA_BUFFER_out[17] = (0 << 2) | (aes8_ltrt << 1) | (monitor_mode << 0);
 	   	 ALTERA_BUFFER_out[18] = (analog_output4_selector << 4) | 2;
 	   	 ALTERA_BUFFER_out[19] = (1 << 4) | 0;
 	   	 //ALTERA_BUFFER_out[18] = (analog_output4_selector << 4) | analog_output3_selector; //Ali-Add
 	   	 //ALTERA_BUFFER_out[19] = (analog_output2_selector << 4) | analog_output1_selector; //Ali-Add
	  }
	  else
	  {
	     ALTERA_BUFFER_out[16] = 0;
 	   	 ALTERA_BUFFER_out[17] = (0 << 2) | (NO << 1) | (monitor_mode << 0);
 	   	 ALTERA_BUFFER_out[18] = (analog_output4_selector << 4) | 2;
 	   	 ALTERA_BUFFER_out[19] = (1 << 4) | 0;
 	   	 //ALTERA_BUFFER_out[18] = (analog_output4_selector << 4) | analog_output3_selector; //Ali-Add
 	   	 //ALTERA_BUFFER_out[19] = (analog_output2_selector << 4) | analog_output1_selector; //Ali-Add
	  }
   }
   else
   {					  // st mode
      if ((dolby_mode) || (raw_multi_mode))
   	  {
	     monitor_mode = 0;
 	   	 ALTERA_BUFFER_out[16] = 0;
 	   	 ALTERA_BUFFER_out[17] = (0 << 2) | (aes8_ltrt << 1) | (monitor_mode << 0);
 	   	 ALTERA_BUFFER_out[18] = (analog_output4_selector << 4) | analog_output3_selector;
 	   	 ALTERA_BUFFER_out[19] = (analog_output2_selector << 4) | analog_output1_selector;
	  }
	  else
	  {
	     monitor_mode = 0;
 	   	 ALTERA_BUFFER_out[16] = 0;
 	   	 ALTERA_BUFFER_out[17] = (0 << 2) | (NO << 1) | (monitor_mode << 0);
 	   	 ALTERA_BUFFER_out[18] = (analog_output4_selector << 4) | analog_output3_selector;
 	   	 ALTERA_BUFFER_out[19] = (analog_output2_selector << 4) | analog_output1_selector;
	  }
   }
 
   //ALTERA_BUFFER_out[17] |= (1 << 2); //Ali-Add
   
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
 
   if (data_sync_verified == YES)
   {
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
 
   if (dolby_mode)
   {
      if (dolby_mode_active == NO)
	  {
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
		   
	  input_tally = input_monitor;
   	  input_selector = input_monitor;
   }
   else
   {
      cat_select &= ~BIT7;
 	  dolby_mode_active = NO;
	  reset_enable = YES;
   }
	  
   pdolby_mode = dolby_mode;
 
  
   if (raw_multi_mode)
   {
      input_tally = input_monitor;
	  
	  if (inputs_selected != 0)
	     input_selector = (1<<(inputs_selected-0x31));
	  else 
	     input_selector = 0;
	  
	  multi_mode = multi_mode_start_position;
	  multi_mode |= BIT7;
   }
   else
   {
      input_tally = input_monitor;
	  input_selector = input_monitor;
	  
	  if (cat_select != 0)
	     multi_mode = 0;
   }
 
   if (speaker_mute == YES)
   {
      MUTE_SPEAKERS;
   }
   else if (CD == NO_LOCK) //Ali-Add
      MUTE_SPEAKERS; //Ali-Add
   else
 	  UNMUTE_SPEAKERS;
}

/**
 * Copy from Tim's
 * writes one byte of data to fpga old spi core
 * simultanously reads one byte of data from fpga old spi core
 */
unsigned char ALTERA_read_write_data(unsigned char data_out)
{
   unsigned char i, data_in = 0;
 
   ALTERA_FSYNCH_LOW;
   //NOP(); //Ali-Add
   //wait(500); //Ali-Add
   //wait(500); //Ali-Add
   ALTERA_CLOCK_LOW;		  	  	  // have clock low
  
   for (i = 0; i < BIT_COUNTER; i++) 	  //BIT COUNTER = 8
   {
      //wait(500); //Ali-Add
      //wait(500); //Ali-Add
      if ((data_out & BIT7) == 0)
  	     ALTERA_WRITE_LOW;		   	  // send 0 for data
  	  else
  	     ALTERA_WRITE_HIGH;			  // send 1 for data
  
  	  data_out = data_out << 1;	 	  // left shift 1 place
  
      //wait(500); //Ali-Add
      //wait(500); //Ali-Add
  	  ALTERA_CLOCK_HIGH;
   
   	  data_in = data_in << 1;	 	  // left shift 1 place
  
  	  if ((ALTERA_DATA_READ) != 0)
  	     data_in |= BIT0;  	 		  // received 1 for data
  	  else
  	     data_in &= ~BIT0;			  // received 0 for data
  
      //wait(500); //Ali-Add
      //wait(500); //Ali-Add
      ALTERA_CLOCK_LOW;
   }
   
   return data_in;
}

/**
 * Copy from Tim's
 * writes all the registers to fpga old spi core
 * and reads all the registers from fpga old spi core
 */
void ALTERA_read_write(void)
{
   unsigned char index = 0;
 
   while (index < ALTERA_BUFFER)
   {
      ALTERA_BUFFER_in[index] = ALTERA_read_write_data(ALTERA_BUFFER_out[index]);
 	  index++;
   }
 
   //wait(500); //Ali-Add
   //wait(500); //Ali-Add
   ALTERA_FSYNCH_HIGH;
}

/**
 * Copy from Tim's
 * Checks if the sync words are received from fpga old spi core
 */ 
unsigned char ALTERA_ALIGNMENT_CHECK(void)
{
   unsigned char i = 0;
 
   if ((ALTERA_BUFFER_in[0] == ALIGNED_DATA0) && (ALTERA_BUFFER_in[1] == ALIGNED_DATA1) && (ALTERA_BUFFER_in[2] == ALIGNED_DATA2) && (ALTERA_BUFFER_in[3] == ALIGNED_DATA3))
   {
      i = 0;
	  error_checker = 0;
	  error_counter_constant = ERROR_COUNTER1;
	  data_sync_verified = YES;
   } 	 				 
   
   else if (error_checker <= error_counter_constant)
      error_checker++;
 
   else
   {
      i = 1;					 // an error has occurred
	  error_checker = 0;
	  error_counter_constant = ERROR_COUNTER1;
	  data_sync_verified = NO;
   }
 
   return i;
}

/**
 * copy from Tim's
 * checks the audio TDM sync flags from the fpga
 */
unsigned char AUDIO_SYNC_CHECK(void)
{
   unsigned char i = 0;
 
   if (Audio_sync_flag == YES)
   {
      i = 0;
	  audio_sync_error_checker = 0;
	  audio_sync_error_counter_constant = AUDIO_SYNC_ERROR_COUNTER;
   } 	 				 
   else if (audio_sync_error_checker <= audio_sync_error_counter_constant)
      audio_sync_error_checker++;
   else
   {
      i = 1;					 // an error has occurred
	  audio_sync_error_checker = 0;
	  audio_sync_error_counter_constant = AUDIO_SYNC_ERROR_COUNTER;
   }
	
   return i;
}

//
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
 
   if (temp == 1)
   {
      i = 0;
	  sd_clock_phase_error_checker = 0;
	  sd_clock_phase_error_counter_constant = SD_CLOCK_PHASE_ERROR_COUNTER;
   } 	 				 
   else if (sd_clock_phase_error_checker <= sd_clock_phase_error_counter_constant)
      sd_clock_phase_error_checker++;
   else
   {
      i = 1;					 // an error has occurred
	  sd_clock_phase_error_checker = 0;
	  sd_clock_phase_error_counter_constant = SD_CLOCK_PHASE_ERROR_COUNTER;
   }
	
   return i;
}

/**
 *  check if the fpga is configured
 */
unsigned char isAlteraReady(void)
{
   return PIND & BIT6;
}
