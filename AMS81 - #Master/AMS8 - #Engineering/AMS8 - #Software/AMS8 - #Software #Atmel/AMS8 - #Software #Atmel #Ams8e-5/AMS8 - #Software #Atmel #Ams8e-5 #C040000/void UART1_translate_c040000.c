void UART1_translate(unsigned char data1)
{
 if ((data_available1 == NO) && (sdi_check == 0)){
  	if (uart_received1 != 0){
 	   data_available1 = YES;
	   uart_received1 = 0;

   	   if ((data1 & 0xE0) != 0){
		 sdi_check = 1;	 // sdi board is available
//Ali-Rem  		 audio_source_max = SDI34;
 		 audio_source_max = SDI78; //Ali-Add
		 sdi_available = YES;
		 }
	   }
    }
 
  else if (uart_received1 != 0){
      data_available1 = YES;
	  uart_received1 = 0;
	  
	  if ((data1 & BIT6) == 0){
	   	 if (HD_SD == SD)
		 	refresh = YES;
		 HD_SD = HD;
		 }
	  else{
	   	 if (HD_SD == HD)
		 	refresh = YES;
		 HD_SD = SD;
		 }
	   
	  if ((data1 & SDI_CARRIER_MASK) == 0){
	   	 if (sdi_carrier_lock == NO)
		 	refresh = YES;
		 sdi_carrier_lock = YES;
		 }
	  else{
	   	 if (sdi_carrier_lock == YES)
		 	refresh = YES;
		 sdi_carrier_lock = NO;
		 }
	   
	  if ((data1 & SDI_AUDIO_MASK) == 0){
	  	 if (sdi_audio_lock == NO)
		 	refresh = YES;
	   	 sdi_audio_lock = YES;
		 }
	  else{
	   	 if (sdi_audio_lock == YES)
		 	refresh = YES;
		 sdi_audio_lock = NO;
	   	 }
   	  }

 else{
 	sdi_data_out2 = 0x70; 
	if (sdi_check != 0){
       if (mode == MODE2){
	      if ((source == SDI12) && (input_number == NO1))
	   	  	 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	      else if ((source == SDI12) && (input_number == NO2))
	   	  	 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	   	  else if ((source == SDI12) && (input_number == NO3))
	   	  	 //sdi_data_out1 = 0xF0 | SDI_SOURCE3;
	   	  	 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
			 
	   	  else if ((source == SDI12) && (input_number == NO4))
	   	     //sdi_data_out1 = 0xF0 | SDI_SOURCE3;
	   	  	 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
			 
	   
	   	  else if ((source == SDI34) && (input_number == NO1))
	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	   	  else if ((source == SDI34) && (input_number == NO2))
	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	   	  else if ((source == SDI34) && (input_number == NO3))
	   	     //sdi_data_out1 = 0xF0 | SDI_SOURCE7;
	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE5;
			 
	   	  else if ((source == SDI34) && (input_number == NO4))
	   	     //sdi_data_out1 = 0xF0 | SDI_SOURCE7;
	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE5;
//Ali-Add Start			 
	   	  else if ((source == SDI56) && (input_number == NO1))
	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	   	  else if ((source == SDI56) && (input_number == NO2))
	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	   	  else if ((source == SDI56) && (input_number == NO3))
			 sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	   	  else if ((source == SDI56) && (input_number == NO4))
			 sdi_data_out1 = 0xF0 | SDI_SOURCE2;

	   	  else if ((source == SDI78) && (input_number == NO1))
	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	   	  else if ((source == SDI78) && (input_number == NO2))
	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	   	  else if ((source == SDI78) && (input_number == NO3))
			 sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	   	  else if ((source == SDI78) && (input_number == NO4))
			 sdi_data_out1 = 0xF0 | SDI_SOURCE6;
//Ali-Add End */			 
		  }
		  
	   else if ((mode == MODE1) && (source == ASSIGNS)){
	   	  if ((assign_source == SDI12) && (assign_input == NO1))
	   	  	 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	      else if ((assign_source == SDI12) && (assign_input == NO2))
			 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	   	  else if ((assign_source == SDI12) && (assign_input == NO3))
			 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	   	  else if ((assign_source == SDI12) && (assign_input == NO4))
			 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	   
	   	  else if ((assign_source == SDI34) && (assign_input == NO1))
	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	   	  else if ((assign_source == SDI34) && (assign_input == NO2))
			 sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	   	  else if ((assign_source == SDI34) && (assign_input == NO3))
			 sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	   	  else if ((assign_source == SDI34) && (assign_input == NO4))
			 sdi_data_out1 = 0xF0 | SDI_SOURCE5;
//Ali-Add Start
	   	  else if ((assign_source == SDI56) && (assign_input == NO1))
	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	   	  else if ((assign_source == SDI56) && (assign_input == NO2))
			 sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	   	  else if ((assign_source == SDI56) && (assign_input == NO3))
			 sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	   	  else if ((assign_source == SDI56) && (assign_input == NO4))
			 sdi_data_out1 = 0xF0 | SDI_SOURCE2;

	   	  else if ((assign_source == SDI78) && (assign_input == NO1))
	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	   	  else if ((assign_source == SDI78) && (assign_input == NO2))
			 sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	   	  else if ((assign_source == SDI78) && (assign_input == NO3))
			 sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	   	  else if ((assign_source == SDI78) && (assign_input == NO4))
			 sdi_data_out1 = 0xF0 | SDI_SOURCE6;
//Ali-Add End */			 
		  }
		  
//Ali-Rem	   else if ((mode == MODE5) && ((source == SET1_SDI12) || (source == SET1_SDI34))){
	   else if ((mode == MODE5) && ((source == SET1_SDI12) || (source == SET1_SDI34) || (source == SET1_SDI56) || (source == SET1_SDI78))){ //Ali-Add
	      if ((source == SET1_SDI12) && (input_number == NO1))
	   	  	 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	      else if ((source == SET1_SDI12) && (input_number == NO2))
	   	  	 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	   	  else if ((source == SET1_SDI12) && (input_number == NO3))
	   	  	 //sdi_data_out1 = 0xF0 | SDI_SOURCE3;
			 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
			 
	   	  else if ((source == SET1_SDI12) && (input_number == NO4))
	   	     //sdi_data_out1 = 0xF0 | SDI_SOURCE3;
	   		 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
			 
	   	  else if ((source == SET1_SDI34) && (input_number == NO1))
	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	   	  else if ((source == SET1_SDI34) && (input_number == NO2))
	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	   	  else if ((source == SET1_SDI34) && (input_number == NO3))
	   	     //sdi_data_out1 = 0xF0 | SDI_SOURCE7;
			 sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	   	  else if ((source == SET1_SDI34) && (input_number == NO4))
	   	     //sdi_data_out1 = 0xF0 | SDI_SOURCE7;
			 sdi_data_out1 = 0xF0 | SDI_SOURCE5;
//Ali-Add Start			 
	   	  else if ((source == SET1_SDI56) && (input_number == NO1))
	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	   	  else if ((source == SET1_SDI56) && (input_number == NO2))
	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	   	  else if ((source == SET1_SDI56) && (input_number == NO3))
			 sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	   	  else if ((source == SET1_SDI56) && (input_number == NO4))
			 sdi_data_out1 = 0xF0 | SDI_SOURCE2;

	   	  else if ((source == SET1_SDI78) && (input_number == NO1))
	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	   	  else if ((source == SET1_SDI78) && (input_number == NO2))
	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	   	  else if ((source == SET1_SDI78) && (input_number == NO3))
			 sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	   	  else if ((source == SET1_SDI78) && (input_number == NO4))
			 sdi_data_out1 = 0xF0 | SDI_SOURCE6;
//Ali-Add End */
		  }
	   else if (mode == MODE5){
	   	  if (((source == SET2_SDI12) || (source == SET3_SDI12)) && (input_number == NO1))
	   	  	 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	      else if (((source == SET2_SDI12) || (source == SET3_SDI12)) && (input_number == NO2))
	   	  	 //sdi_data_out1 = 0xF0 | SDI_SOURCE2;
			 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	   	  else if (((source == SET2_SDI12) || (source == SET3_SDI12)) && (input_number == NO3))
	   	  	 //sdi_data_out1 = 0xF0 | SDI_SOURCE3;
			 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	   	  else if (((source == SET2_SDI12) || (source == SET3_SDI12)) && (input_number == NO4))
	   	     //sdi_data_out1 = 0xF0 | SDI_SOURCE4;
			 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	   
	   	  else if (((source == SET2_SDI34) || (source == SET3_SDI34)) && (input_number == NO1))
	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	   	  else if (((source == SET2_SDI34) || (source == SET3_SDI34)) && (input_number == NO2))
	   	     //sdi_data_out1 = 0xF0 | SDI_SOURCE6;
			 sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	   	  else if (((source == SET2_SDI34) || (source == SET3_SDI34)) && (input_number == NO3))
	   	     //sdi_data_out1 = 0xF0 | SDI_SOURCE7;
			 sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	   	  else if (((source == SET2_SDI34) || (source == SET3_SDI34)) && (input_number == NO4))
	   	     //sdi_data_out1 = 0xF0 | SDI_SOURCE8;
			 sdi_data_out1 = 0xF0 | SDI_SOURCE5;
//Ali-Add Start
	   	  else if (((source == SET2_SDI56) || (source == SET3_SDI56)) && (input_number == NO1))
	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	   	  else if (((source == SET2_SDI56) || (source == SET3_SDI56)) && (input_number == NO2))
			 sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	   	  else if (((source == SET2_SDI56) || (source == SET3_SDI56)) && (input_number == NO3))
			 sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	   	  else if (((source == SET2_SDI56) || (source == SET3_SDI56)) && (input_number == NO4))
			 sdi_data_out1 = 0xF0 | SDI_SOURCE2;

	   	  else if (((source == SET2_SDI78) || (source == SET3_SDI78)) && (input_number == NO1))
	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	   	  else if (((source == SET2_SDI78) || (source == SET3_SDI78)) && (input_number == NO2))
			 sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	   	  else if (((source == SET2_SDI78) || (source == SET3_SDI78)) && (input_number == NO3))
			 sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	   	  else if (((source == SET2_SDI78) || (source == SET3_SDI78)) && (input_number == NO4))
			 sdi_data_out1 = 0xF0 | SDI_SOURCE6;
//Ali-Add End */
		  }
	   else{
	   	  if ((source == SDI12) && (input_number == NO1))
	   	  	 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	      else if ((source == SDI12) && (input_number == NO2))
	   	  	 //sdi_data_out1 = 0xF0 | SDI_SOURCE2;
			 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	   	  else if ((source == SDI12) && (input_number == NO3))
	   	  	 //sdi_data_out1 = 0xF0 | SDI_SOURCE3;
			 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	   	  else if ((source == SDI12) && (input_number == NO4))
	   	     //sdi_data_out1 = 0xF0 | SDI_SOURCE4;
			 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	   
	   	  else if ((source == SDI34) && (input_number == NO1))
	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	   	  else if ((source == SDI34) && (input_number == NO2))
	   	     //sdi_data_out1 = 0xF0 | SDI_SOURCE6;
			 sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	   	  else if ((source == SDI34) && (input_number == NO3))
	   	     //sdi_data_out1 = 0xF0 | SDI_SOURCE7;
			 sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	   	  else if ((source == SDI34) && (input_number == NO4))
	   	     //sdi_data_out1 = 0xF0 | SDI_SOURCE8;
			 sdi_data_out1 = 0xF0 | SDI_SOURCE5;
//Ali-Add Start
	   	  else if ((source == SDI56) && (input_number == NO1))
	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	   	  else if ((source == SDI56) && (input_number == NO2))
			 sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	   	  else if ((source == SDI56) && (input_number == NO3))
			 sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	   	  else if ((source == SDI56) && (input_number == NO4))
			 sdi_data_out1 = 0xF0 | SDI_SOURCE2;

	   	  else if ((source == SDI78) && (input_number == NO1))
	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	   	  else if ((source == SDI78) && (input_number == NO2))
			 sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	   	  else if ((source == SDI78) && (input_number == NO3))
			 sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	   	  else if ((source == SDI78) && (input_number == NO4))
			 sdi_data_out1 = 0xF0 | SDI_SOURCE6;
//Ali-Add End */
		  }
	}
	else
	   sdi_data_out1 = 0xE0 | SDI_BOARD_AVAILABLE;
	}
}
