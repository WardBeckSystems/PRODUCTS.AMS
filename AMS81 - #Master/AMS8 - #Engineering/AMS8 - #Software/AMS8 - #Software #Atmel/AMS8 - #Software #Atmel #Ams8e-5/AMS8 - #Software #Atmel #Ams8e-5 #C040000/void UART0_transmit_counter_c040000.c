void UART0_transmit_counter(void)
{
 if (data_available0 == YES){
 	if (transmit_counter0 != Transmit_Counter)
	   transmit_counter0++;
	else{
	   transmit_counter0 = 0;	   //start the transmit counter
	   //uart_received0 = 0;		   //reset uart received flag
	   switch(uart_byte0){
	   	  case VOLUME_COM:		  	// F command transmission
			 if (mode != MODE4){
			   if (uart_tx_data0 == 0){
			   	  volume_ones1 = volume_ones;
	   			  volume_tens1 = volume_tens;
	   			  volume_hundreds1 = volume_hundreds;
	   		  	  UART0_transmit(POUND);
				  }
			   else if (uart_tx_data0 == 1){
			   	  UART0_transmit(chF);
				  }
			   else if (uart_tx_data0 == 2){
			   	  if (mute == YES)
				  	 UART0_transmit(chF);
				  else
				  	  UART0_transmit(volume_hundreds1);
				  }
			   else if (uart_tx_data0 == 3){
			   	  if (mute == YES)
				  	 UART0_transmit(chF);
				  else
				  	  UART0_transmit(volume_tens1);
				  }
			   else if (uart_tx_data0 == 4){
			   	  if (mute == YES)
				  	 UART0_transmit(chF);
				  else
				  	  UART0_transmit(volume_ones1);
				  }
			   else if (uart_tx_data0 == 5){
			   	  UART0_transmit(chE);
				  }
			   else if (uart_tx_data0 == 6){
			   	  if (source == ASSIGNS)
				   { 		 			 	  	 		 //Ali-Add
				    if (assign_source > 5)				 //Ali-Add
				  	 UART0_transmit(assign_source-2); 	 //Ali-Add
				    else 								 //Ali-Add
				  	 UART0_transmit(assign_source);
				   } 							   		 //Ali-Add
				  else
				   { 		 			 	  	 		 //Ali-Add
				    if (source > 5)				 		 //Ali-Add
				  	 UART0_transmit(source-2); 	 		 //Ali-Add
				    else 								 //Ali-Add
					 UART0_transmit(source);
				   } 							   		 //Ali-Add
				  }
			   else if (uart_tx_data0 == 7){
			   	  if (source == ASSIGNS)
				  	 UART0_transmit(assign_input);
				  //else if ((mode == MODE2) && (source > AES110))
				  else if ((mode == MODE2) && (source > ANALOG))
				  	 UART0_transmit(s_input_number);
//Ali-Rem				  else if ((mode == MODE5) && ((source == SET1_SDI12) || (source == SET1_SDI34) || (source == SET2_SDI12) || (source == SET2_SDI34) || (source == SET3_SDI12) || (source == SET3_SDI34)))
				  else if ((mode == MODE5) && ((source == SET1_SDI12) || (source == SET1_SDI34) || (source == SET1_SDI56) || (source == SET1_SDI78) || (source == SET2_SDI12) || (source == SET2_SDI34) || (source == SET2_SDI56) || (source == SET2_SDI78) || (source == SET3_SDI12) || (source == SET3_SDI34) || (source == SET3_SDI56) || (source == SET3_SDI78))) //Ali-Add
				  	 UART0_transmit(s_input_number);
				  else 
				  	 UART0_transmit(input_number);
				  }
			   else if (uart_tx_data0 == 8){
			   	  UART0_transmit(DOLLAR);
				  }
			   else{
			   	  uart_tx_data0 = 0;
				  uart_byte0 = uart_byte0_next;
				  }
				}
			 else{
			    if (uart_tx_data0 == 0){
			   	  volume_ones1 = volume_ones;
	   			  volume_tens1 = volume_tens;
	   			  volume_hundreds1 = volume_hundreds;
	   		  	  
				  ext_volume_ones1 = ext_volume_ones;
	   			  ext_volume_tens1 = ext_volume_tens;
	   			  ext_volume_hundreds1 = ext_volume_hundreds;
	   		  	  UART0_transmit(POUND);
				  }
			   else if (uart_tx_data0 == 1){
			   	  UART0_transmit(chF);
				  }
			   else if (uart_tx_data0 == 2){
			   	  UART0_transmit(volume_hundreds1);
				  }
			   else if (uart_tx_data0 == 3){
			   	  UART0_transmit(volume_tens1);
				  }
			   else if (uart_tx_data0 == 4){
			   	  UART0_transmit(volume_ones1);
				  }
			   else if (uart_tx_data0 == 5){
			   	  UART0_transmit(ext_volume_hundreds1);
				  }
			   else if (uart_tx_data0 == 6){
			   	  UART0_transmit(ext_volume_tens1);
				  }
			   else if (uart_tx_data0 == 7){
			   	  UART0_transmit(ext_volume_ones1);
				  }
			   else if (uart_tx_data0 == 8){
			   	  UART0_transmit(chE);
				  }
			   else if (uart_tx_data0 == 9){
			   	  if (source == ASSIGNS)
				   { 		 			 	  	 		 //Ali-Add
				    if (assign_source > 5)				 //Ali-Add
				  	 UART0_transmit(assign_source-2); 	 //Ali-Add
				    else 								 //Ali-Add
				  	 UART0_transmit(assign_source);
				   } 							   		 //Ali-Add
				  else
				   { 		 			 	  	 		 //Ali-Add
				    if (source > 5)				 		 //Ali-Add
				  	 UART0_transmit(source-2); 	 		 //Ali-Add
				    else 								 //Ali-Add
					 UART0_transmit(source);
				   } 							   		 //Ali-Add
				  }
			   else if (uart_tx_data0 == 10){
			   	  if (source == ASSIGNS)
				  	 UART0_transmit(assign_input);
				  else 
				  	 UART0_transmit(input_number);
				  }
			   else if (uart_tx_data0 == 11){
			   	  UART0_transmit(DOLLAR);
				  }
			   else{
			   	  uart_tx_data0 = 0;
				  uart_byte0 = uart_byte0_next;
				  }
				}   
			   break;
/*		   case 2:	 		   // G command transmission
		  	   if (uart_tx_data0 == 0){
			   	  UART0_transmit(POUND);
				  }
			   else if (uart_tx_data0 == 1){
			   	  UART0_transmit(chG);
				  }
			   else if (uart_tx_data0 == 2){
			   	  UART0_transmit(preset);
				  }
			   else if (uart_tx_data0 == 3){
			   	  UART0_transmit(preset_selector);
				  }
			   else if (uart_tx_data0 == 4){
			   	  UART0_transmit(DOLLAR);
				  }
			   else{
			   	  uart_tx_data0 = 0;
				  uart_byte0 = uart_byte0_next;
				  }
			   break;*/
/*		   case FAVOURITE_COM:	 		   
		  	   if (uart_tx_data0 == 0){
			   	  UART0_transmit(POUND);
				  }
			   else if (uart_tx_data0 == 1){
			   	  UART0_transmit(chK);
				  }
			   else if (uart_tx_data0 == 2){
			   	  UART0_transmit(DialNormEnabled);
				  }
			   else if (uart_tx_data0 == 3){
			   	  UART0_transmit(MixLevelEnabled);
				  }
			   else if (uart_tx_data0 == 4){
			   	  UART0_transmit(DataRateEnabled);
				  }
			   else if (uart_tx_data0 == 5){
			   	  UART0_transmit(FrameRateEnabled);
				  }
			   else if (uart_tx_data0 == 6){
			   	  UART0_transmit(DOLLAR);
				  }
			   else{
			   	  uart_tx_data0 = 0;
				  uart_byte0 = uart_byte0_next;
				  }
			   break;*/
		  /* case 8:	 		   // G command transmission
		  	   if (uart_tx_data0 == 0){
			   	  UART0_transmit(POUND);
				  }
			   else if (uart_tx_data0 == 1){
			   	  UART0_transmit(chI);
				  }
			   else if (uart_tx_data0 == 2){
			   	  UART0_transmit(reference + 0x30);
				  }
			   else if (uart_tx_data0 == 3){
			   	  UART0_transmit(DOLLAR);
				  }
			   else{
			   	  uart_tx_data0 = 0;
				  uart_byte0 = uart_byte0_next;
				  }
			   break;*/
		   case SETUP_COM:	 		   // setup command transmission
		  	   if (uart_tx_data0 == 0){
			   	  UART0_transmit(POUND);
				  }
			   else if (uart_tx_data0 == 1){
			   	  UART0_transmit(chL);
				  }
			   else if (uart_tx_data0 == 2){
			   	  UART0_transmit(dim_hundreds);
				  }
			   else if (uart_tx_data0 == 3){
			   	  UART0_transmit(dim_tens);
				  }
			   else if (uart_tx_data0 == 4){
			   	  UART0_transmit(dim_ones);
				  }
			   else if (uart_tx_data0 == 5){
			   	  UART0_transmit(chM);
				  }
			   else if (uart_tx_data0 == 6){
			   	  UART0_transmit(setup_screen_mode);
				  }
			   else if (uart_tx_data0 == 7){
			   	  UART0_transmit(chO);
				  }
			   else if (uart_tx_data0 == 8){
			   	  UART0_transmit(output);
				  }
			   else if (uart_tx_data0 == 9){
			   	  UART0_transmit(chI);
				  }
			   else if (uart_tx_data0 == 10){
			   	  UART0_transmit(reference + 0x30);
				  }
			   else if (uart_tx_data0 == 11){
			   	  UART0_transmit(chS);
				  }
			   else if (uart_tx_data0 == 12){
			   	  UART0_transmit(speaker);
				  }
			   else if (uart_tx_data0 == 13){
			   	  UART0_transmit(chN);
				  }
			   else if (uart_tx_data0 == 14){
			   	  UART0_transmit(monitor_output);
				  }
			   else if (uart_tx_data0 == 15){
			   	  UART0_transmit(chY);
				  }
			   else if (uart_tx_data0 == 16){
			   	  UART0_transmit(cal_tens);
				  }
			   else if (uart_tx_data0 == 17){
			   	  UART0_transmit(cal_ones);
				  }
			   else if (uart_tx_data0 == 18){
			   	  UART0_transmit(chQ);
				  }
			   else if (uart_tx_data0 == 19){
			   	  UART0_transmit(dialnorm_settings);
				  }
			   else if (uart_tx_data0 == 20){
			      UART0_transmit(chZ);
				  }
			   else if (uart_tx_data0 == 21){
			      UART0_transmit(output4_settings);
				  }
			   else if (uart_tx_data0 == 22){
			   	  UART0_transmit(DOLLAR);
				  }
			   else{
			   	  uart_tx_data0 = 0;
				  uart_byte0 = uart_byte0_next;
				  }
			   break;
		   case LEFT_MIX_COM:   // J command transmissions
		  	   if (uart_tx_data0 == 0){
			   	  UART0_transmit(POUND);
				  }
			   else if (uart_tx_data0 == 1){
			   	  UART0_transmit(chJ);
				  }
			   else if (uart_tx_data0 == 2){
			   	  UART0_transmit(preset_index);
				  }
			   else if (uart_tx_data0 == 3){
			   	  UART0_transmit(command1);	  // channel L information
				  }
			   else if (uart_tx_data0 == 4){
			   	  UART0_transmit(commandL1);   // channel 1 gain information
				  }
			   else if (uart_tx_data0 == 5){
			   	  UART0_transmit(commandL2);	  // channel 2 gain information
				  }
			   else if (uart_tx_data0 == 6){
			   	  UART0_transmit(commandL3);	  // channel 3 gain information
				  }
			   else if (uart_tx_data0 == 7){
			   	  UART0_transmit(commandL4);	  // channel 4 gain information
				  }
			   else if (uart_tx_data0 == 8){
			   	  UART0_transmit(commandL5);	  // channel 5 gain information
				  }
			   else if (uart_tx_data0 == 9){
			   	  UART0_transmit(commandL6);	  // channel 6 gain information
				  }
			   else if (uart_tx_data0 == 10){
			   	  UART0_transmit(commandL7);      // channel 7 gain information
				  }
			   else if (uart_tx_data0 == 11){
			   	  UART0_transmit(commandL8);      // channel 8 gain information
				  }
			   else if (uart_tx_data0 == 12){
			   	  UART0_transmit(DOLLAR);
				  }
			   else{
			   	  uart_tx_data0 = 0;
				  uart_byte0 = uart_byte0_next;
				  }
			   break;	
		   
		   case RIGHT_MIX_COM:   // H command transmissions
		  	   if (uart_tx_data0 == 0){
			   	  UART0_transmit(POUND);
				  }
			   else if (uart_tx_data0 == 1){
			   	  UART0_transmit(chH);
				  }
			   else if (uart_tx_data0 == 2){
			   	  UART0_transmit(preset_index);
				  }
			   else if (uart_tx_data0 == 3){
			   	  UART0_transmit(command2);	  // channel R information
				  }
			   else if (uart_tx_data0 == 4){
			   	  UART0_transmit(commandR1);   // channel 1 gain information
				  }
			   else if (uart_tx_data0 == 5){
			   	  UART0_transmit(commandR2);	  // channel 2 gain information
				  }
			   else if (uart_tx_data0 == 6){
			   	  UART0_transmit(commandR3);	  // channel 3 gain information
				  }
			   else if (uart_tx_data0 == 7){
			   	  UART0_transmit(commandR4);	  // channel 4 gain information
				  }
			   else if (uart_tx_data0 == 8){
			   	  UART0_transmit(commandR5);	  // channel 5 gain information
				  }
			   else if (uart_tx_data0 == 9){
			   	  UART0_transmit(commandR6);	  // channel 6 gain information
				  }
			   else if (uart_tx_data0 == 10){
			   	  UART0_transmit(commandR7);  // channel 7 gain information
				  }
			   else if (uart_tx_data0 == 11){
			   	  UART0_transmit(commandR8);  // channel 8 gain information
				  }
			   else if (uart_tx_data0 == 12){
			   	  UART0_transmit(DOLLAR);
				  }
			   else{
			   	  uart_tx_data0 = 0;
				  uart_byte0 = uart_byte0_next;
				  }
			   break;	   
		   default:			 // GENERAL COM
		   	  if (mode != MODE4){ 
			   // A, B, E and then F command transmissions
		  	   if (uart_tx_data0 == 0){
			   	  volume_ones1 = volume_ones;
	   			  volume_tens1 = volume_tens;
	   			  volume_hundreds1 = volume_hundreds;
	   		  	  UART0_transmit(POUND);
				  }
			   else if (uart_tx_data0 == 1){
			   	  UART0_transmit(chA);
				  }
			   else if (uart_tx_data0 == 2){  // begin of May 23, 2013 added
			   	  UART0_transmit(sdi_carrier_lock);
				  }// end of May 23, 2013 added
			   else if (uart_tx_data0 == 3){ // begin May 23, 2013 all numbers (==n) incremented by 1 beyond here
			   	  UART0_transmit(chB);
				  }
			   else if (uart_tx_data0 == 4){
			   	  UART0_transmit(chC);
				  }
			   else if (uart_tx_data0 == 5){
			   	  UART0_transmit(command3);	  // program number
				  }
			   else if (uart_tx_data0 == 6){
			   	  UART0_transmit(chE);
				  }
			   else if (uart_tx_data0 == 7){
			   	  if (source == ASSIGNS)
				   { 		 			 	  	 		 //Ali-Add
				    if (assign_source > 5)				 //Ali-Add
				  	 UART0_transmit(assign_source-2); 	 //Ali-Add
				    else 								 //Ali-Add
				  	 UART0_transmit(assign_source);
				   } 							   		 //Ali-Add
				  else
				   { 		 			 	  	 		 //Ali-Add
				    if (source > 5)				 		 //Ali-Add
				  	 UART0_transmit(source-2); 	 		 //Ali-Add
				    else 								 //Ali-Add
					 UART0_transmit(source);
				   } 							   		 //Ali-Add
				  }
			   else if (uart_tx_data0 == 8){
			   	  if (source == ASSIGNS)
				  	 UART0_transmit(assign_input);
				  //else if ((mode == MODE2) && (source > AES110))
				  else if ((mode == MODE2) && (source > ANALOG))
				  	 UART0_transmit(s_input_number);
//Ali-Rem				  else if ((mode == MODE5) && ((source == SET1_SDI12) || (source == SET1_SDI34) || (source == SET2_SDI12) || (source == SET2_SDI34) || (source == SET3_SDI12) || (source == SET3_SDI34)))
				  else if ((mode == MODE5) && ((source == SET1_SDI12) || (source == SET1_SDI34) || (source == SET1_SDI56) || (source == SET1_SDI78) || (source == SET2_SDI12) || (source == SET2_SDI34) || (source == SET2_SDI56) || (source == SET2_SDI78) || (source == SET3_SDI12) || (source == SET3_SDI34) || (source == SET3_SDI56) || (source == SET3_SDI78))) //Ali-Add
				  	 UART0_transmit(s_input_number);
				  else 
				  	 UART0_transmit(input_number);
				  }
			   else if (uart_tx_data0 == 9){
			   	  UART0_transmit(chF);
				  }
			   else if (uart_tx_data0 == 10){
			   	  if (mute == YES)
				  	 UART0_transmit(chF);
				  else
				  	  UART0_transmit(volume_hundreds1);
				  }
			   else if (uart_tx_data0 == 11){
			   	  if (mute == YES)
				  	 UART0_transmit(chF);
				  else
				  	  UART0_transmit(volume_tens1);
				  }
			   else if (uart_tx_data0 == 12){
			   	  if (mute == YES)
				  	 UART0_transmit(chF);
				  else
				  	  UART0_transmit(volume_ones1);
				  }
			   else if (uart_tx_data0 == 13){
			   	  UART0_transmit(chG);
				  }
			   else if (uart_tx_data0 == 14){
			   	  UART0_transmit(preset);
				  }
				  
			   else if (uart_tx_data0 == 15){
			   	  UART0_transmit(preset_selector);
				  }
			   else if (uart_tx_data0 == 16){
			   	  UART0_transmit(chP);
				  }
			   else if (uart_tx_data0 == 17){
			   	  if ((mode == MODE5) && (mode5_setup == SET3))
				  	 UART0_transmit(NO);  	 // prologic disable is NO
  				  if (format == PCM)
				  	 UART0_transmit(prologic);
				  else
				  	 UART0_transmit(YES);	  // prologic is only used in PCM audio inputs
				  }
			   else if (uart_tx_data0 == 18){
			   	  UART0_transmit(chV);
				  }
			   else if (uart_tx_data0 == 19){
			   	  UART0_transmit(voiceover);	
				  }
			   else if (uart_tx_data0 == 20){
			   	  UART0_transmit(chX);
				  }
			   else if (uart_tx_data0 == 21){
			   	  UART0_transmit(extended_bitstream_request);
				  }
			   else if (uart_tx_data0 == 22){ // end of May 23, 2013 increment (==1) by 1. 
			   	  UART0_transmit(DOLLAR);
				  }
			   else{
			   	  uart_tx_data0 = 0;
				  uart_byte0 = uart_byte0_next;
				  }
				}
			 else{
			   // A, B, E and then F command transmissions
		  	   if (uart_tx_data0 == 0){
			   	  volume_ones1 = volume_ones;
	   			  volume_tens1 = volume_tens;
	   			  volume_hundreds1 = volume_hundreds;
	   		  	  ext_volume_ones1 = ext_volume_ones;
	   			  ext_volume_tens1 = ext_volume_tens;
	   			  ext_volume_hundreds1 = ext_volume_hundreds;
	   		  	  
				  UART0_transmit(POUND);
				  }
			   else if (uart_tx_data0 == 1){
			   	  UART0_transmit(chA);
				  }
			   else if (uart_tx_data0 == 2){
			   	  UART0_transmit(chB);
				  }
			   else if (uart_tx_data0 == 3){
			   	  UART0_transmit(chC);
				  }
			   else if (uart_tx_data0 == 4){
			   	  UART0_transmit(command3);	  // program number
				  }
			   else if (uart_tx_data0 == 5){
			   	  UART0_transmit(chE);
				  }
			   else if (uart_tx_data0 == 6){
			   	  if (source == ASSIGNS)
				   { 		 			 	  	 		 //Ali-Add
				    if (assign_source > 5)				 //Ali-Add
				  	 UART0_transmit(assign_source-2); 	 //Ali-Add
				    else 								 //Ali-Add
				  	 UART0_transmit(assign_source);
				   } 							   		 //Ali-Add
				  else
				   { 		 			 	  	 		 //Ali-Add
				    if (source > 5)				 		 //Ali-Add
				  	 UART0_transmit(source-2); 	 		 //Ali-Add
				    else 								 //Ali-Add
					 UART0_transmit(source);
				   } 							   		 //Ali-Add
				  }
			   else if (uart_tx_data0 == 7){
			   	  if (source == ASSIGNS)
				  	 UART0_transmit(assign_input);
				  else 
				  	 UART0_transmit(input_number);
				  }
			   else if (uart_tx_data0 == 8){
			   	  UART0_transmit(chF);
				  }
			   else if (uart_tx_data0 == 9){
			   	  UART0_transmit(volume_hundreds1);
				  }
			   else if (uart_tx_data0 == 10){
			   	  UART0_transmit(volume_tens1);
				  }
			   else if (uart_tx_data0 == 11){
			   	  UART0_transmit(volume_ones1);
				  }
			   else if (uart_tx_data0 == 12){
			   	  UART0_transmit(ext_volume_hundreds1);
				  }
			   else if (uart_tx_data0 == 13){
			   	  UART0_transmit(ext_volume_tens1);
				  }
			   else if (uart_tx_data0 == 14){
			   	  UART0_transmit(ext_volume_ones1);
				  }
			   else if (uart_tx_data0 == 15){
			   	  UART0_transmit(chG);
				  }
			   else if (uart_tx_data0 == 16){
			   	  UART0_transmit(preset);
				  }
				  
			   else if (uart_tx_data0 == 17){
			   	  UART0_transmit(preset_selector);
				  }
			   else if (uart_tx_data0 == 18){
			   	  UART0_transmit(chP);
				  }
			   else if (uart_tx_data0 == 19){
			   	  if ((mode == MODE5) && (mode5_setup == SET3))
				  	 UART0_transmit(NO);  	 // prologic disable is NO
				  else if (format == PCM)
				  	 UART0_transmit(prologic);
				  else
				  	 UART0_transmit(YES);	  // prologic is only used in PCM audio inputs
				  }
			   else if (uart_tx_data0 == 20){
			   	  UART0_transmit(chX);
				  }
			   else if (uart_tx_data0 == 21){
			   	  UART0_transmit(extended_bitstream_request);
				  }
			   else if (uart_tx_data0 == 22){
			   	  UART0_transmit(DOLLAR);
				  }
			   else{
			   	  uart_tx_data0 = 0;
				  uart_byte0 = uart_byte0_next;
				  }
				}
			}
	   }
	}
}
