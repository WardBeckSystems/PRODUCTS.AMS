#include <iom128v.h>	//The ATMEGA128 header file supplied by ICC AVR
#include <macros.h>		//The Asm-to-C header file for common functions such as NOP, WDR etc.

#include "common.h"
#include "uart0.h"
#include "eeprom.h"


unsigned char uart_rx_buffer0[UART_RECEIVE_BUFFER_SIZE];
unsigned char uart_rx_data0;
unsigned char uart_rx_index0 = UART_RECEIVE_BUFFER;

unsigned char uart_new_data_sorted0 = NO;
unsigned char uart_sort_data0 = NO;
unsigned char uart_received_POUND0 = NO;
unsigned char translate_index0 = 0;
unsigned char rx_index_temp0 = 0;
unsigned char uart_received_DOLLAR0 = NO;
unsigned char rx_buffer[RX_BUFFER_SIZE];
unsigned char input_type = AES75;
unsigned char pinput_type = AES75;
unsigned char input = NO1;
unsigned char input_stable_checker = 0;
unsigned char setup_mode = NO;
unsigned char mode = MODE1;
unsigned char setup_temp_mode = MODE1;

unsigned char transmit_counter0;
unsigned char uart_tx_data0;
unsigned char Dformat;
unsigned char configuration;
unsigned char ProgramNumber = NO1;
unsigned char dialnorm;
unsigned char mixlevel;
unsigned char frame_rate;
unsigned char data_rate;
unsigned char extended_bitstream_request;
unsigned char dolby_bitstream_mode;
unsigned char dolby_surround_mode;
unsigned char center_mixlevel;
unsigned char surround_mixlevel;
unsigned char rf_overmodulation;
unsigned char room_type;
unsigned char dolby_samplerate;
unsigned char bit_depth = NOT_AVAILABLE;
unsigned char DD_lt_rt_surround_mix;
unsigned char DD_lt_rt_center_mix;
unsigned char DD_stereo_downmix;
unsigned char DD_lo_ro_center_mix;
unsigned char DD_lo_ro_surround_mix;
unsigned char dolby_surround_ex;
unsigned char dolby_headphone;
unsigned char ad_converter;
unsigned char dynamic_range_gain;
unsigned char compression_gain;
unsigned char original_bitstream;
unsigned char copyright;
unsigned char DC_highpass_filter;
unsigned char bandwidth_lowpass_filter;
unsigned char LFE_lowpass_filter;
unsigned char surround_3db_attn;
unsigned char surround_90_phase_shift;
unsigned char analog_available = NO;

unsigned char dolby_reset = NO;

#pragma interrupt_handler uart0_rx_isr:19
void uart0_rx_isr(void)
{
   uart_rx_data0 = UDR0;
 
   uart_new_data_sorted0++;
   if (uart_rx_index0 == UART_RECEIVE_BUFFER)
   {
      uart_rx_index0 = 0;
	  uart_rx_buffer0[uart_rx_index0] = uart_rx_data0;
   }
   else
   {
      uart_rx_index0++;
	  uart_rx_buffer0[uart_rx_index0] = uart_rx_data0;
   }
}

void uart0_init(void)
{
   UCSR0B = 0x00; 	 //disable while setting baud rate
   UCSR0A = 0x00;
   UCSR0C = 0x06;
   UBRR0L = 0x1F; 	 //set baud rate lo
   UBRR0H = 0x00; 	 //set baud rate hi
   UCSR0B = 0x98;

   (UART0_TX_PORT) |= (uart0_tx_pin); 	 //set U10 to be TX
   (UART0_RX_PORT) &= ~(uart0_rx_pin); 	 //set U8 to be RX
}

void UART0_translate(unsigned char *data_buffer)
{
   unsigned char index2=0;
   unsigned char i = 0;
   unsigned char data_temp;
    
   if ((uart_new_data_sorted0 != 0) && (uart_sort_data0 == NO))
   {
      uart_new_data_sorted0--;
	  if ((uart_received_POUND0 == NO) && (*(data_buffer + translate_index0) == POUND))
	  {
	     uart_received_POUND0 = YES;
		 rx_index_temp0 = 0;
		 if (translate_index0 == UART_RECEIVE_BUFFER)
		    translate_index0 = 0;
		 else
		    translate_index0++;
	  }
	  else if ((uart_received_DOLLAR0 == NO) && (uart_received_POUND0 == YES))
	  {
	     if (*(data_buffer + translate_index0) == DOLLAR)
		 {
		    uart_received_DOLLAR0 = YES;
			uart_sort_data0 = YES;		 					   // dollar has been received sort data
			if (translate_index0 == UART_RECEIVE_BUFFER)
			   translate_index0 = 0;
			else
			   translate_index0++;
		 }
		 else
		 {
		    rx_buffer[rx_index_temp0] = *(data_buffer + translate_index0);
			rx_index_temp0++;
			if (translate_index0 == UART_RECEIVE_BUFFER)
			   translate_index0 = 0;
			else
			   translate_index0++;
		 }
      }
	  else
	  {
	     if (translate_index0 == UART_RECEIVE_BUFFER)
	   	    translate_index0 = 0;
		 else
	   		translate_index0++;
	  }
   }
   else
   {
      if ((uart_received_POUND0 == YES) && (uart_received_DOLLAR0 == YES))
	  {
	     // check if F command reception
  	     if ((rx_buffer[0] == chF) && (index2 == 0))
		 {
		    index2++;
		 }
         if ((rx_buffer[0] == chF) && (index2 == 1))
		 {
		    index2 = 4;
		    if ((rx_buffer[1] < VOL_HUND_MAX) && (rx_buffer[2] < VOL_TENS_MAX) && (rx_buffer[3] < VOL_ONES_MAX))
		    {
		       volume_level = rx_buffer[1]*100 + rx_buffer[2]*10 + rx_buffer[3];
		    }
		    else if ((rx_buffer[1] == chF) && (rx_buffer[2] == chF) && (rx_buffer[3] == chF))
	           volume_level = 0;
		 }
         if ((rx_buffer[0] == chF) && (index2 = 4))
		 {
		    index2 = 7;
			if ((rx_buffer[4] < VOL_HUND_MAX) && (rx_buffer[5] < VOL_TENS_MAX) && (rx_buffer[6] < VOL_ONES_MAX))
			{
			   ext_volume_level = rx_buffer[4]*100 + rx_buffer[5]*10 + rx_buffer[6];
			   //monitor = YES;
			}				
			else if ((rx_buffer[4] == chF) && (rx_buffer[5] == chF) && (rx_buffer[6] == chF))
			   ext_volume_level = 0;
		 }
		 // check if E command reception
  	     if ((rx_buffer[7] == chE) && (index2 == 7))
		 {
		    index2++;
		 }
    
	     if ((rx_buffer[7] == chE) && (index2 == 8))
		 {
		    index2++;
			input_type = rx_buffer[8];
			if (input_type != pinput_type)
			{
			   SAVE_DATA(SOURCE_ADDRESS, input_type);
			   WDR();
			   pinput_type = input_type;
			}
		 }
  	     if ((rx_buffer[9] == chE) && (index2 == 9))
		 {
		    index2++;
			if ((rx_buffer[9] > NO0) && (rx_buffer[9] < (NO_OF_INPUTS+1)))
			{
			   if (input != rx_buffer[9])
			   {
			      volume_reset = YES;
				  input_stable_checker = 0;
			   }
			   else
			   {
			      if (volume_reset == YES)
				  {
 				     if (input_stable_checker <= INPUT_STABLE_COUNT)
 				  	    input_stable_checker++;
 				  	 else
					 {
				  	    input_stable_checker = 0;
						volume_reset = NO;
					 }
				  }
			   }
			   input = rx_buffer[9];
			}
	     }
                 
		 if ((rx_buffer[0] == chF) && (index2 == 10))
		 {
			uart_sort_data0 = NO;
			index2 = 0;
			 
			//SPI_disable();	   // if volume change disable metadata reads
			 
			while (i < RX_BUFFER)
			{
			   rx_buffer[i] = 0;
			   i++;
			}
		 }
		
	     /************************************************************/
	 	 // check if general response A, B, C, E, F, G or A, B, C
		 if ((rx_buffer[0] == chA) && (rx_buffer[1] == chB) && (rx_buffer[2] == chD) && (rx_buffer[4] == chE) && (rx_buffer[7] == chF) && (rx_buffer[14] == chG) 
		   				  && (rx_buffer[17] == chP) && (rx_buffer[19] == chS) && (rx_buffer[21] == chY) && (rx_buffer[23] == chM) && (rx_buffer[29] == chN)
						  )
	     {
		      // check if A command reception
  		    if ((rx_buffer[0] == chA) && (index2 == 0))
		    {
		       index2++;
		    }
        
		    // check if B command reception
  	        if ((rx_buffer[1] == chB) && (index2 == 1))
		    {
		  	   index2++;
		    }
        
		    // check if C command reception
  	        if ((rx_buffer[2] == chD) && (index2 == 2))
		    {
		  	   index2++;
		    }
        
		    if ((rx_buffer[2] == chD) && (index2 == 3))
		    {
			   index2++;
			   dialnorm_settings = rx_buffer[3];
		    }		
		
		    // check if E command reception
  	        if ((rx_buffer[4] == chE) && (index2 == 4))
		    {
		       index2++;
		    }
    
	        if ((rx_buffer[4] == chE) && (index2 == 5))
		    {
		  	   index2++;
			   input_type = rx_buffer[5];
			   if (input_type != pinput_type)
			   {
			      SAVE_DATA(SOURCE_ADDRESS, input_type);
			  	  WDR();
				  pinput_type = input_type;
				  dolby_reset = YES;
			   }
		    }
  	    
		    if ((rx_buffer[4] == chE) && (index2 == 6))
		    {
		       index2++;
			   if ((rx_buffer[6] > NO0) && (rx_buffer[6] < (NO_OF_INPUTS+1)))
			   {
			 	  if (input != rx_buffer[6])
				  {
			 	     volume_reset = YES;
				     input_stable_checker = 0;
			 	  }
			 	  else
				  {
			 	     if (volume_reset == YES)
					 {
 				        if (input_stable_checker <= INPUT_STABLE_COUNT)
 				  	       input_stable_checker++;
 				  	    else
					    {
				  	 	   input_stable_checker = 0;
						   volume_reset = NO;
					    }
				  	 }
				  }
			      input = rx_buffer[6];
			   }
		    }
        
		    // check if F command reception
  	        if ((rx_buffer[7] == chF) && (index2 == 7))
		    {
		       index2++;
		    }
  	        if ((rx_buffer[7] == chF) && (index2 == 8))
		    {
           	   index2 = 11;
			   if ((rx_buffer[8] < VOL_HUND_MAX) && (rx_buffer[9] < VOL_ONES_MAX) && (rx_buffer[10] < VOL_ONES_MAX))
			   {
			      volume_level = rx_buffer[8]*100 + rx_buffer[9]*10 + rx_buffer[10];
			   }
			   else if ((rx_buffer[8] == chF) && (rx_buffer[9] == chF) && (rx_buffer[10] == chF))
			      volume_level = 0;
		    }
		    if ((rx_buffer[7] == chF) && (index2 == 11))
		    {
		       index2 = 14;
			 
			   if ((rx_buffer[11] < VOL_HUND_MAX) && (rx_buffer[12] < VOL_TENS_MAX) && (rx_buffer[13] < VOL_ONES_MAX))
			   {
			      ext_volume_level = rx_buffer[11]*100 + rx_buffer[12]*10 + rx_buffer[13];
			   }
			   else if ((rx_buffer[11] == chF) && (rx_buffer[12] == chF) && (rx_buffer[13] == chF))
			   {
			      ext_volume_level = 0;
			   }
		    }
		
		    // check if G command reception
		    if ((rx_buffer[14] == chG) && (index2 == 14))
		    {
		       index2++;
		    }
		    if ((rx_buffer[14] == chG) && (index2 == 15))
		    {
		  	   index2++;
			   input_monitor = rx_buffer[15];
		    }
		
		    if ((rx_buffer[14] == chG) && (index2 == 16))
		    {
		       index2++;
			   channel_monitor = rx_buffer[16];
		    } 	
		
		    // check if P command reception
		    if ((rx_buffer[17] == chP) && (index2 == 17))
		    {
		       index2++;
		    }
		    if ((rx_buffer[17] == chP) && (index2 == 18))
		    {
		  	   index2++;
			   inputs_selected = rx_buffer[18];
		    }
		    // check if P command reception
		    if ((rx_buffer[19] == chS) && (index2 == 19))
		    {
		       index2++;
	        }
		    if ((rx_buffer[19] == chS) && (index2 == 20))
		    {
		   	   index2++;
			   speaker_mute = (INVERT_DATA(rx_buffer[20]) & BIT0);
		    }
		    // check if X command reception
		    if ((rx_buffer[21] == chY) && (index2 == 21))
		    {
		 	   index2++;
		    }
		    if ((rx_buffer[21] == chY) && (index2 == 22))
		    { 
		  	   index2++;
			   calibration_data = rx_buffer[22];
		    }
	    
		    // check if X command reception
		    if ((rx_buffer[23] == chM) && (index2 == 23))
		    {
		       index2++;
		    }
		    // check if X command reception
		    if ((rx_buffer[23] == chM) && (index2 == 24))
		    {
		  	   index2++;
			   raw_multi_mode = rx_buffer[24];
		    }
		    // check if X command reception
		    if ((rx_buffer[23] == chM) && (index2 == 25))
		    {
		  	   index2++;
			   summing_mode = rx_buffer[25] & 0x0F;
			   input_monitor = input_monitor | rx_buffer[25] & 0xF0;
		    }
		    // check if X command reception
		    if ((rx_buffer[23] == chM) && (index2 == 26))
		    {
		  	   index2++;
			   dolby_mode = rx_buffer[26];
		    }
		    // check if X command reception
		    if ((rx_buffer[23] == chM) && (index2 == 27))
		    {
		  	   index2++;
			   multi_mode_start_position = rx_buffer[27];
		    }
		    // check if X command reception
		    if ((rx_buffer[23] == chM) && (index2 == 28))
		    {
		  	   index2++;
			   downmix_settings = rx_buffer[28];
		    }
		
		    // check if X command reception
		    if ((rx_buffer[29] == chN) && (index2 == 29))
		    {
			   index2++;
		    }
		    // check if X command reception
		    if ((rx_buffer[29] == chN) && (index2 == 30))
		    {
		  	   index2++;
			   analog_output1_selector = rx_buffer[30] & (BIT3|BIT2|BIT1|BIT0);
			   analog_output2_selector = (rx_buffer[30] & (BIT7|BIT6|BIT5|BIT4)) >> 4;
		    }
		    // check if X command reception
		    if ((rx_buffer[29] == chN) && (index2 == 31))
		    { 
           	   index2++;
			   analog_output3_selector = rx_buffer[31] & (BIT3|BIT2|BIT1|BIT0);
			   analog_output4_selector = (rx_buffer[31] & (BIT7|BIT6|BIT5|BIT4)) >> 4;
		    }
		    // check if X command reception
		    if ((rx_buffer[29] == chN) && (index2 == 32))
		    {
		  	   index2++;
			   aes_bypass = rx_buffer[32];
		    }  
		    // check if X command reception
		    if ((rx_buffer[29] == chN) && (index2 == 33))
		    {
		  	   index2 = 23;
			   monitor_mode = rx_buffer[33] & (BIT3|BIT2|BIT1|BIT0);
			   aes8_ltrt = (rx_buffer[33] & (BIT7|BIT6|BIT5|BIT4)) >> 4;
		    }
		
		    if ((rx_buffer[21] == chY) && (index2 == 23))
		    {
		 	   uart_sort_data0 = NO;
			   index2 = 0;
	 		 
			   while (i < RX_BUFFER)
			   { 
			 	  rx_buffer[i] = 0;
				  i++;
			   }
			 
			   if (setup_mode == YES)
			   {
			 	  mode = setup_temp_mode;		  //change mode to mode from User
 			  	  setup_mode = NO;
			   }
		    }
		 }
	     else
		 {
		    uart_received_POUND0 = NO;
		    uart_received_DOLLAR0 = NO;
		    uart_sort_data0 = NO;
		    while (i < RX_BUFFER)
		    {
			   rx_buffer[i] = 0;
			   i++;
		    }
			 
		    if (setup_mode == YES)
		    {
		       mode = setup_temp_mode;		  //change mode to mode from User
		  	   setup_mode = NO;
		    }
		 }
	  }
	  else if (uart_received_POUND0 != YES)
	  {
	     uart_received_POUND0 = NO;
	     uart_received_DOLLAR0 = NO;
	     uart_sort_data0 = NO;
	  }
   }
}

void UART0_transmit(unsigned char data)
{
   if ((UCSR0A & BIT5) != 0)
   {	  // UDRE0 is bit 5, buffer is empty?
	  UDR0 = data;
	  uart_tx_data0++;
   }
}

       
void UART0_transmit_counter(void)
{
   if (transmit_counter0 != Transmit_Counter)
	  transmit_counter0++;
   else
   {
	  transmit_counter0 = 0;	   //start the transmit counter
	  if (uart_tx_data0 == 0)
	  {
	     UART0_transmit(POUND);
	  }
	  else if (uart_tx_data0 == 1)
	  {
		 UART0_transmit(chA);
	  }
	  else if (uart_tx_data0 == 2)
	  {
		 UART0_transmit(Dformat);
	  }
	  else if (uart_tx_data0 == 3)
	  {
	     UART0_transmit(chB);
	  }
	  else if (uart_tx_data0 == 4)
	  {
	     UART0_transmit(configuration);
	  }
	  else if (uart_tx_data0 == 5)
	  {
	     UART0_transmit(chC);	  
	  }
	  else if (uart_tx_data0 == 6)
	  {
	     UART0_transmit(ProgramNumber);
	  }
	  else if (uart_tx_data0 == 7)
	  {
	     UART0_transmit(dialnorm);
	  }
	  else if (uart_tx_data0 == 8)
	  {
	     UART0_transmit(chD);
	  }
	  else if (uart_tx_data0 == 9)
	  {
	     UART0_transmit(mixlevel);
	  }
	  else if (uart_tx_data0 == 10)
	  {
	     UART0_transmit(chR);
	  }
	  else if (uart_tx_data0 == 11)
	  {
	     UART0_transmit(frame_rate);
	  }
	  else if (uart_tx_data0 == 12)
	  {
	     UART0_transmit(chT);
	  }
	  else if (uart_tx_data0 == 13)
	  {
	     UART0_transmit(data_rate);
	  }
	  else if (uart_tx_data0 == 14)
	  {
	     UART0_transmit(chX);
	  }
	  else if (uart_tx_data0 == 15)
	  {
	     UART0_transmit(dolby_mode_active);
	  }
	  else if (uart_tx_data0 == 16)
	  {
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
	   	 
		 else if (uart_tx_data0 == 17)
		 {
		    UART0_transmit(chK);
		 }
	     else if (uart_tx_data0 == 18)
		 {
		    UART0_transmit(analog_available);
		 }
		 else
		    UART0_transmit(NOT_AVAILABLE);
      }
	  else if (uart_tx_data0 == 17)
	  {
	     UART0_transmit(chS);
	  }
	  else if (uart_tx_data0 == 18)
	  {
	     UART0_transmit(sdi_format);
	  }
	  else if (uart_tx_data0 == 19)
	  {
	     UART0_transmit(DOLLAR);
	  }
      else
	     uart_tx_data0 = 0;
   }
}


		
    
        
		
		
		
		
	    
		
		
	 		 
			 
			 
