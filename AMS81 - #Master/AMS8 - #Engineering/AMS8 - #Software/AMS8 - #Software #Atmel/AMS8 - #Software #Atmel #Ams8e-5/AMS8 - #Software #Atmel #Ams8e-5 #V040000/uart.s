	.module uart.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\RD\RD60-AMS81AUsingAMS81-iss5PCB\software\AMS81-AEM\atmel\ams8e-5\v2200_ali\uart.c
	.dbfunc e UART0_setup _UART0_setup fV
	.even
_UART0_setup::
	.dbline -1
	.dbline 22
; 
; /*******************************************************************************
; /*Rev:	May 23, 2013 Modified atmel code to send SDI lock data to main board.
; /*      Peter Lo 	 Neccessary because Dolby decoded audio will become distorted
; /*			  		 when SDI signal is removed and applied.  Reset of Dolby card
; /*					 impelmented upon removal and application of SDI signal via
; /*					 the main board.
; /*
; /*
; /*
; /*
; /*******************************************************************************/
; 
; #include "common.h"
; 
; extern void wait_ms(int time);
; extern void SIEMENS8_lcd_display(char *data1);
; 
; /* 			This section is for the UART					 */
; /*************************************************************/
; void UART0_setup(void)
; {
	.dbline 23
;  if (communication_refresh == YES){
	lds R24,_communication_refresh
	cpi R24,1
	breq X12
	xjmp L2
X12:
X0:
	.dbline 23
	.dbline 24
;  	communication_refresh = NO;
	clr R2
	sts _communication_refresh,R2
	.dbline 25
; 	data_available0 = YES; 	 	 	// transmit data with UART when buffer is empty
	ldi R24,1
	sts _data_available0,R24
	.dbline 26
; 	if (communication_mode == VOLUME_SCREEN){
	lds R24,_communication_mode
	cpi R24,10
	brne L4
X1:
	.dbline 26
	.dbline 27
; 	   uart_byte0_next = VOLUME_COM;	   
	ldi R24,1
	sts _uart_byte0_next,R24
	.dbline 28
; 	   }	   
	xjmp L5
L4:
	.dbline 29
; 	else if (communication_mode == INFORMATION_SCREEN){
	lds R2,_communication_mode
	tst R2
	brne L6
X2:
	.dbline 29
	.dbline 30
; 	   switch (display){
	lds R16,_display
	clr R17
	cpi R16,0
	cpc R16,R17
	breq L11
X3:
	cpi R16,1
	ldi R30,0
	cpc R17,R30
	breq L12
X4:
	cpi R16,0
	ldi R30,0
	cpc R17,R30
	brlt L8
X5:
L14:
	cpi R16,11
	ldi R30,0
	cpc R17,R30
	breq L13
X6:
	xjmp L8
L11:
	.dbline 32
;          case CONFIGURATION:
;  		   uart_byte0_next = GENERAL_COM;	
	clr R2
	sts _uart_byte0_next,R2
	.dbline 33
; 		   break;
	xjmp L7
L12:
	.dbline 35
;  		 case DIALNORM:
; 		   command3 = 0x30 + dialnorm_pgm;	
	lds R24,_dialnorm_pgm
	subi R24,208    ; addi 48
	sts _command3,R24
	.dbline 36
; 		   uart_byte0_next = GENERAL_COM;	
	clr R2
	sts _uart_byte0_next,R2
	.dbline 37
; 		   break; 		
	xjmp L7
L13:
	.dbline 39
;  		 case MIXLEVEL:
;  		   command3 = 0x30 + mixlevel_pgm;	
	lds R24,_mixlevel_pgm
	subi R24,208    ; addi 48
	sts _command3,R24
	.dbline 40
; 		   uart_byte0_next = GENERAL_COM;	
	clr R2
	sts _uart_byte0_next,R2
	.dbline 41
; 		   break; 
	xjmp L7
L8:
	.dbline 43
;  		 default: 	   
;  		   uart_byte0_next = GENERAL_COM;	
	clr R2
	sts _uart_byte0_next,R2
	.dbline 44
; 		   }
	.dbline 45
; 		 }
	xjmp L7
L6:
	.dbline 46
; 	else if (communication_mode == SOURCE_SCREEN){
	lds R24,_communication_mode
	cpi R24,1
	brne L15
X7:
	.dbline 46
	.dbline 47
; 		 uart_byte0_next = GENERAL_COM;
	clr R2
	sts _uart_byte0_next,R2
	.dbline 48
;          }
	xjmp L16
L15:
	.dbline 49
; 	else if (communication_mode == FAVOURITE_SCREEN){
	lds R24,_communication_mode
	cpi R24,255
	brne L17
X8:
	.dbline 49
	.dbline 50
; 		 uart_byte0_next = FAVOURITE_COM;
	ldi R24,2
	sts _uart_byte0_next,R24
	.dbline 51
; 		 }
	xjmp L18
L17:
	.dbline 52
; 	else if (communication_mode == LEFT_MIX_SCREEN){
	lds R24,_communication_mode
	cpi R24,11
	brne L19
X9:
	.dbline 52
	.dbline 53
; 		 uart_byte0_next = LEFT_MIX_COM;
	ldi R24,3
	sts _uart_byte0_next,R24
	.dbline 54
; 		 }
	xjmp L20
L19:
	.dbline 55
; 	else if (communication_mode == RIGHT_MIX_SCREEN){
	lds R24,_communication_mode
	cpi R24,12
	brne L21
X10:
	.dbline 55
	.dbline 56
; 		 uart_byte0_next = RIGHT_MIX_COM;
	ldi R24,4
	sts _uart_byte0_next,R24
	.dbline 57
; 		 }
	xjmp L22
L21:
	.dbline 58
; 	else if (communication_mode == SETUP_SCREEN){
	lds R24,_communication_mode
	cpi R24,101
	brne L23
X11:
	.dbline 58
	.dbline 59
; 		 uart_byte0_next = SETUP_COM;
	ldi R24,5
	sts _uart_byte0_next,R24
	.dbline 60
; 		 }
	xjmp L24
L23:
	.dbline 61
; 	else{
	.dbline 62
; 		 uart_byte0_next = GENERAL_COM;
	clr R2
	sts _uart_byte0_next,R2
	.dbline 63
; 		 }
L24:
L22:
L20:
L18:
L16:
L7:
L5:
	.dbline 64
; 	}
L2:
	.dbline -2
L1:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e UART0_transmit_counter _UART0_transmit_counter fV
	.even
_UART0_transmit_counter::
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 68
; }
; /***************************************************************/
; void UART0_transmit_counter(void)
; {
	.dbline 69
;  if (data_available0 == YES){
	lds R24,_data_available0
	cpi R24,1
	breq X195
	xjmp L26
X195:
X13:
	.dbline 69
	.dbline 70
;  	if (transmit_counter0 != Transmit_Counter)
	lds R24,_transmit_counter0
	lds R25,_transmit_counter0+1
	cpi R24,25
	ldi R30,0
	cpc R25,R30
	breq L28
X14:
	.dbline 71
; 	   transmit_counter0++;
	adiw R24,1
	sts _transmit_counter0+1,R25
	sts _transmit_counter0,R24
	xjmp L29
L28:
	.dbline 72
; 	else{
	.dbline 73
; 	   transmit_counter0 = 0;	   //start the transmit counter
	clr R2
	clr R3
	sts _transmit_counter0+1,R3
	sts _transmit_counter0,R2
	.dbline 75
; 	   //uart_received0 = 0;		   //reset uart received flag
; 	   switch(uart_byte0){
	lds R20,_uart_byte0
	clr R21
	cpi R20,1
	ldi R30,0
	cpc R21,R30
	breq L33
X15:
	cpi R20,3
	ldi R30,0
	cpc R21,R30
	brne X196
	xjmp L162
X196:
X16:
	cpi R20,4
	ldi R30,0
	cpc R21,R30
	brne X197
	xjmp L189
X197:
X17:
	cpi R20,5
	ldi R30,0
	cpc R21,R30
	brne X198
	xjmp L115
X198:
X18:
	xjmp L30
L33:
	.dbline 77
; 	   	  case VOLUME_COM:		  	// F command transmission
; 			 if (mode != MODE4){
	lds R24,_mode
	cpi R24,4
	brne X199
	xjmp L34
X199:
X19:
	.dbline 77
	.dbline 78
; 			   if (uart_tx_data0 == 0){
	lds R2,_uart_tx_data0
	tst R2
	brne L36
X20:
	.dbline 78
	.dbline 79
; 			   	  volume_ones1 = volume_ones;
	lds R2,_volume_ones
	sts _volume_ones1,R2
	.dbline 80
; 	   			  volume_tens1 = volume_tens;
	lds R2,_volume_tens
	sts _volume_tens1,R2
	.dbline 81
; 	   			  volume_hundreds1 = volume_hundreds;
	lds R2,_volume_hundreds
	sts _volume_hundreds1,R2
	.dbline 82
; 	   		  	  UART0_transmit(POUND);
	ldi R16,35
	xcall _UART0_transmit
	.dbline 83
; 				  }
	xjmp L31
L36:
	.dbline 84
; 			   else if (uart_tx_data0 == 1){
	lds R24,_uart_tx_data0
	cpi R24,1
	brne L38
X21:
	.dbline 84
	.dbline 85
; 			   	  UART0_transmit(chF);
	ldi R16,70
	xcall _UART0_transmit
	.dbline 86
; 				  }
	xjmp L31
L38:
	.dbline 87
; 			   else if (uart_tx_data0 == 2){
	lds R24,_uart_tx_data0
	cpi R24,2
	brne L40
X22:
	.dbline 87
	.dbline 88
; 			   	  if (mute == YES)
	lds R24,_mute
	cpi R24,1
	brne L42
X23:
	.dbline 89
; 				  	 UART0_transmit(chF);
	ldi R16,70
	xcall _UART0_transmit
	xjmp L31
L42:
	.dbline 91
; 				  else
; 				  	  UART0_transmit(volume_hundreds1);
	lds R16,_volume_hundreds1
	xcall _UART0_transmit
	.dbline 92
; 				  }
	xjmp L31
L40:
	.dbline 93
; 			   else if (uart_tx_data0 == 3){
	lds R24,_uart_tx_data0
	cpi R24,3
	brne L44
X24:
	.dbline 93
	.dbline 94
; 			   	  if (mute == YES)
	lds R24,_mute
	cpi R24,1
	brne L46
X25:
	.dbline 95
; 				  	 UART0_transmit(chF);
	ldi R16,70
	xcall _UART0_transmit
	xjmp L31
L46:
	.dbline 97
; 				  else
; 				  	  UART0_transmit(volume_tens1);
	lds R16,_volume_tens1
	xcall _UART0_transmit
	.dbline 98
; 				  }
	xjmp L31
L44:
	.dbline 99
; 			   else if (uart_tx_data0 == 4){
	lds R24,_uart_tx_data0
	cpi R24,4
	brne L48
X26:
	.dbline 99
	.dbline 100
; 			   	  if (mute == YES)
	lds R24,_mute
	cpi R24,1
	brne L50
X27:
	.dbline 101
; 				  	 UART0_transmit(chF);
	ldi R16,70
	xcall _UART0_transmit
	xjmp L31
L50:
	.dbline 103
; 				  else
; 				  	  UART0_transmit(volume_ones1);
	lds R16,_volume_ones1
	xcall _UART0_transmit
	.dbline 104
; 				  }
	xjmp L31
L48:
	.dbline 105
; 			   else if (uart_tx_data0 == 5){
	lds R24,_uart_tx_data0
	cpi R24,5
	brne L52
X28:
	.dbline 105
	.dbline 106
; 			   	  UART0_transmit(chE);
	ldi R16,69
	xcall _UART0_transmit
	.dbline 107
; 				  }
	xjmp L31
L52:
	.dbline 108
; 			   else if (uart_tx_data0 == 6){
	lds R24,_uart_tx_data0
	cpi R24,6
	brne L54
X29:
	.dbline 108
	.dbline 109
; 			   	  if (source == ASSIGNS)
	lds R2,_source
	tst R2
	brne L56
X30:
	.dbline 110
; 				   { 		 			 	  	 		 //Ali-Add
	.dbline 111
; 				    if (assign_source > 5)				 //Ali-Add
	ldi R24,5
	lds R2,_assign_source
	cp R24,R2
	brsh L58
X31:
	.dbline 112
; 				  	 UART0_transmit(assign_source-2); 	 //Ali-Add
	mov R16,R2
	subi R16,2
	xcall _UART0_transmit
	xjmp L31
L58:
	.dbline 114
; 				    else 								 //Ali-Add
; 				  	 UART0_transmit(assign_source);
	lds R16,_assign_source
	xcall _UART0_transmit
	.dbline 115
; 				   } 							   		 //Ali-Add
	xjmp L31
L56:
	.dbline 117
; 				  else
; 				   { 		 			 	  	 		 //Ali-Add
	.dbline 118
; 				    if (source > 5)				 		 //Ali-Add
	ldi R24,5
	lds R2,_source
	cp R24,R2
	brsh L60
X32:
	.dbline 119
; 				  	 UART0_transmit(source-2); 	 		 //Ali-Add
	mov R16,R2
	subi R16,2
	xcall _UART0_transmit
	xjmp L31
L60:
	.dbline 121
; 				    else 								 //Ali-Add
; 					 UART0_transmit(source);
	lds R16,_source
	xcall _UART0_transmit
	.dbline 122
; 				   } 							   		 //Ali-Add
	.dbline 123
; 				  }
	xjmp L31
L54:
	.dbline 124
; 			   else if (uart_tx_data0 == 7){
	lds R24,_uart_tx_data0
	cpi R24,7
	breq X200
	xjmp L62
X200:
X33:
	.dbline 124
	.dbline 125
; 			   	  if (source == ASSIGNS)
	lds R2,_source
	tst R2
	brne L64
X34:
	.dbline 126
; 				  	 UART0_transmit(assign_input);
	lds R16,_assign_input
	xcall _UART0_transmit
	xjmp L31
L64:
	.dbline 128
; 				  //else if ((mode == MODE2) && (source > AES110))
; 				  else if ((mode == MODE2) && (source > ANALOG))
	lds R24,_mode
	cpi R24,2
	brne L66
X35:
	ldi R24,3
	lds R2,_source
	cp R24,R2
	brsh L66
X36:
	.dbline 129
; 				  	 UART0_transmit(s_input_number);
	lds R16,_s_input_number
	xcall _UART0_transmit
	xjmp L31
L66:
	.dbline 131
; //Ali-Rem				  else if ((mode == MODE5) && ((source == SET1_SDI12) || (source == SET1_SDI34) || (source == SET2_SDI12) || (source == SET2_SDI34) || (source == SET3_SDI12) || (source == SET3_SDI34)))
; 				  else if ((mode == MODE5) && ((source == SET1_SDI12) || (source == SET1_SDI34) || (source == SET1_SDI56) || (source == SET1_SDI78) || (source == SET2_SDI12) || (source == SET2_SDI34) || (source == SET2_SDI56) || (source == SET2_SDI78) || (source == SET3_SDI12) || (source == SET3_SDI34) || (source == SET3_SDI56) || (source == SET3_SDI78))) //Ali-Add
	lds R24,_mode
	cpi R24,5
	brne L68
X37:
	lds R2,_source
	mov R24,R2
	cpi R24,13
	breq L80
X38:
	cpi R24,14
	breq L80
X39:
	cpi R24,15
	breq L80
X40:
	cpi R24,16
	breq L80
X41:
	cpi R24,20
	breq L80
X42:
	cpi R24,21
	breq L80
X43:
	cpi R24,22
	breq L80
X44:
	cpi R24,23
	breq L80
X45:
	cpi R24,27
	breq L80
X46:
	cpi R24,28
	breq L80
X47:
	cpi R24,29
	breq L80
X48:
	cpi R24,30
	brne L68
X49:
L80:
	.dbline 132
; 				  	 UART0_transmit(s_input_number);
	lds R16,_s_input_number
	xcall _UART0_transmit
	xjmp L31
L68:
	.dbline 134
; 				  else 
; 				  	 UART0_transmit(input_number);
	lds R16,_input_number
	xcall _UART0_transmit
	.dbline 135
; 				  }
	xjmp L31
L62:
	.dbline 136
; 			   else if (uart_tx_data0 == 8){
	lds R24,_uart_tx_data0
	cpi R24,8
	brne L81
X50:
	.dbline 136
	.dbline 137
; 			   	  UART0_transmit(DOLLAR);
	ldi R16,36
	xcall _UART0_transmit
	.dbline 138
; 				  }
	xjmp L31
L81:
	.dbline 139
; 			   else{
	.dbline 140
; 			   	  uart_tx_data0 = 0;
	clr R2
	sts _uart_tx_data0,R2
	.dbline 141
; 				  uart_byte0 = uart_byte0_next;
	lds R2,_uart_byte0_next
	sts _uart_byte0,R2
	.dbline 142
; 				  }
	.dbline 143
; 				}
	xjmp L31
L34:
	.dbline 144
; 			 else{
	.dbline 145
; 			    if (uart_tx_data0 == 0){
	lds R2,_uart_tx_data0
	tst R2
	brne L83
X51:
	.dbline 145
	.dbline 146
; 			   	  volume_ones1 = volume_ones;
	lds R2,_volume_ones
	sts _volume_ones1,R2
	.dbline 147
; 	   			  volume_tens1 = volume_tens;
	lds R2,_volume_tens
	sts _volume_tens1,R2
	.dbline 148
; 	   			  volume_hundreds1 = volume_hundreds;
	lds R2,_volume_hundreds
	sts _volume_hundreds1,R2
	.dbline 150
; 	   		  	  
; 				  ext_volume_ones1 = ext_volume_ones;
	lds R2,_ext_volume_ones
	sts _ext_volume_ones1,R2
	.dbline 151
; 	   			  ext_volume_tens1 = ext_volume_tens;
	lds R2,_ext_volume_tens
	sts _ext_volume_tens1,R2
	.dbline 152
; 	   			  ext_volume_hundreds1 = ext_volume_hundreds;
	lds R2,_ext_volume_hundreds
	sts _ext_volume_hundreds1,R2
	.dbline 153
; 	   		  	  UART0_transmit(POUND);
	ldi R16,35
	xcall _UART0_transmit
	.dbline 154
; 				  }
	xjmp L31
L83:
	.dbline 155
; 			   else if (uart_tx_data0 == 1){
	lds R24,_uart_tx_data0
	cpi R24,1
	brne L85
X52:
	.dbline 155
	.dbline 156
; 			   	  UART0_transmit(chF);
	ldi R16,70
	xcall _UART0_transmit
	.dbline 157
; 				  }
	xjmp L31
L85:
	.dbline 158
; 			   else if (uart_tx_data0 == 2){
	lds R24,_uart_tx_data0
	cpi R24,2
	brne L87
X53:
	.dbline 158
	.dbline 159
; 			   	  UART0_transmit(volume_hundreds1);
	lds R16,_volume_hundreds1
	xcall _UART0_transmit
	.dbline 160
; 				  }
	xjmp L31
L87:
	.dbline 161
; 			   else if (uart_tx_data0 == 3){
	lds R24,_uart_tx_data0
	cpi R24,3
	brne L89
X54:
	.dbline 161
	.dbline 162
; 			   	  UART0_transmit(volume_tens1);
	lds R16,_volume_tens1
	xcall _UART0_transmit
	.dbline 163
; 				  }
	xjmp L31
L89:
	.dbline 164
; 			   else if (uart_tx_data0 == 4){
	lds R24,_uart_tx_data0
	cpi R24,4
	brne L91
X55:
	.dbline 164
	.dbline 165
; 			   	  UART0_transmit(volume_ones1);
	lds R16,_volume_ones1
	xcall _UART0_transmit
	.dbline 166
; 				  }
	xjmp L31
L91:
	.dbline 167
; 			   else if (uart_tx_data0 == 5){
	lds R24,_uart_tx_data0
	cpi R24,5
	brne L93
X56:
	.dbline 167
	.dbline 168
; 			   	  UART0_transmit(ext_volume_hundreds1);
	lds R16,_ext_volume_hundreds1
	xcall _UART0_transmit
	.dbline 169
; 				  }
	xjmp L31
L93:
	.dbline 170
; 			   else if (uart_tx_data0 == 6){
	lds R24,_uart_tx_data0
	cpi R24,6
	brne L95
X57:
	.dbline 170
	.dbline 171
; 			   	  UART0_transmit(ext_volume_tens1);
	lds R16,_ext_volume_tens1
	xcall _UART0_transmit
	.dbline 172
; 				  }
	xjmp L31
L95:
	.dbline 173
; 			   else if (uart_tx_data0 == 7){
	lds R24,_uart_tx_data0
	cpi R24,7
	brne L97
X58:
	.dbline 173
	.dbline 174
; 			   	  UART0_transmit(ext_volume_ones1);
	lds R16,_ext_volume_ones1
	xcall _UART0_transmit
	.dbline 175
; 				  }
	xjmp L31
L97:
	.dbline 176
; 			   else if (uart_tx_data0 == 8){
	lds R24,_uart_tx_data0
	cpi R24,8
	brne L99
X59:
	.dbline 176
	.dbline 177
; 			   	  UART0_transmit(chE);
	ldi R16,69
	xcall _UART0_transmit
	.dbline 178
; 				  }
	xjmp L31
L99:
	.dbline 179
; 			   else if (uart_tx_data0 == 9){
	lds R24,_uart_tx_data0
	cpi R24,9
	brne L101
X60:
	.dbline 179
	.dbline 180
; 			   	  if (source == ASSIGNS)
	lds R2,_source
	tst R2
	brne L103
X61:
	.dbline 181
; 				   { 		 			 	  	 		 //Ali-Add
	.dbline 182
; 				    if (assign_source > 5)				 //Ali-Add
	ldi R24,5
	lds R2,_assign_source
	cp R24,R2
	brsh L105
X62:
	.dbline 183
; 				  	 UART0_transmit(assign_source-2); 	 //Ali-Add
	mov R16,R2
	subi R16,2
	xcall _UART0_transmit
	xjmp L31
L105:
	.dbline 185
; 				    else 								 //Ali-Add
; 				  	 UART0_transmit(assign_source);
	lds R16,_assign_source
	xcall _UART0_transmit
	.dbline 186
; 				   } 							   		 //Ali-Add
	xjmp L31
L103:
	.dbline 188
; 				  else
; 				   { 		 			 	  	 		 //Ali-Add
	.dbline 189
; 				    if (source > 5)				 		 //Ali-Add
	ldi R24,5
	lds R2,_source
	cp R24,R2
	brsh L107
X63:
	.dbline 190
; 				  	 UART0_transmit(source-2); 	 		 //Ali-Add
	mov R16,R2
	subi R16,2
	xcall _UART0_transmit
	xjmp L31
L107:
	.dbline 192
; 				    else 								 //Ali-Add
; 					 UART0_transmit(source);
	lds R16,_source
	xcall _UART0_transmit
	.dbline 193
; 				   } 							   		 //Ali-Add
	.dbline 194
; 				  }
	xjmp L31
L101:
	.dbline 195
; 			   else if (uart_tx_data0 == 10){
	lds R24,_uart_tx_data0
	cpi R24,10
	brne L109
X64:
	.dbline 195
	.dbline 196
; 			   	  if (source == ASSIGNS)
	lds R2,_source
	tst R2
	brne L111
X65:
	.dbline 197
; 				  	 UART0_transmit(assign_input);
	lds R16,_assign_input
	xcall _UART0_transmit
	xjmp L31
L111:
	.dbline 199
; 				  else 
; 				  	 UART0_transmit(input_number);
	lds R16,_input_number
	xcall _UART0_transmit
	.dbline 200
; 				  }
	xjmp L31
L109:
	.dbline 201
; 			   else if (uart_tx_data0 == 11){
	lds R24,_uart_tx_data0
	cpi R24,11
	brne L113
X66:
	.dbline 201
	.dbline 202
; 			   	  UART0_transmit(DOLLAR);
	ldi R16,36
	xcall _UART0_transmit
	.dbline 203
; 				  }
	xjmp L31
L113:
	.dbline 204
; 			   else{
	.dbline 205
; 			   	  uart_tx_data0 = 0;
	clr R2
	sts _uart_tx_data0,R2
	.dbline 206
; 				  uart_byte0 = uart_byte0_next;
	lds R2,_uart_byte0_next
	sts _uart_byte0,R2
	.dbline 207
; 				  }
	.dbline 208
; 				}   
	.dbline 209
; 			   break;
	xjmp L31
L115:
	.dbline 277
; /*		   case 2:	 		   // G command transmission
; 		  	   if (uart_tx_data0 == 0){
; 			   	  UART0_transmit(POUND);
; 				  }
; 			   else if (uart_tx_data0 == 1){
; 			   	  UART0_transmit(chG);
; 				  }
; 			   else if (uart_tx_data0 == 2){
; 			   	  UART0_transmit(preset);
; 				  }
; 			   else if (uart_tx_data0 == 3){
; 			   	  UART0_transmit(preset_selector);
; 				  }
; 			   else if (uart_tx_data0 == 4){
; 			   	  UART0_transmit(DOLLAR);
; 				  }
; 			   else{
; 			   	  uart_tx_data0 = 0;
; 				  uart_byte0 = uart_byte0_next;
; 				  }
; 			   break;*/
; /*		   case FAVOURITE_COM:	 		   
; 		  	   if (uart_tx_data0 == 0){
; 			   	  UART0_transmit(POUND);
; 				  }
; 			   else if (uart_tx_data0 == 1){
; 			   	  UART0_transmit(chK);
; 				  }
; 			   else if (uart_tx_data0 == 2){
; 			   	  UART0_transmit(DialNormEnabled);
; 				  }
; 			   else if (uart_tx_data0 == 3){
; 			   	  UART0_transmit(MixLevelEnabled);
; 				  }
; 			   else if (uart_tx_data0 == 4){
; 			   	  UART0_transmit(DataRateEnabled);
; 				  }
; 			   else if (uart_tx_data0 == 5){
; 			   	  UART0_transmit(FrameRateEnabled);
; 				  }
; 			   else if (uart_tx_data0 == 6){
; 			   	  UART0_transmit(DOLLAR);
; 				  }
; 			   else{
; 			   	  uart_tx_data0 = 0;
; 				  uart_byte0 = uart_byte0_next;
; 				  }
; 			   break;*/
; 		  /* case 8:	 		   // G command transmission
; 		  	   if (uart_tx_data0 == 0){
; 			   	  UART0_transmit(POUND);
; 				  }
; 			   else if (uart_tx_data0 == 1){
; 			   	  UART0_transmit(chI);
; 				  }
; 			   else if (uart_tx_data0 == 2){
; 			   	  UART0_transmit(reference + 0x30);
; 				  }
; 			   else if (uart_tx_data0 == 3){
; 			   	  UART0_transmit(DOLLAR);
; 				  }
; 			   else{
; 			   	  uart_tx_data0 = 0;
; 				  uart_byte0 = uart_byte0_next;
; 				  }
; 			   break;*/
; 		   case SETUP_COM:	 		   // setup command transmission
; 		  	   if (uart_tx_data0 == 0){
	lds R2,_uart_tx_data0
	tst R2
	brne L116
X67:
	.dbline 277
	.dbline 278
; 			   	  UART0_transmit(POUND);
	ldi R16,35
	xcall _UART0_transmit
	.dbline 279
; 				  }
	xjmp L31
L116:
	.dbline 280
; 			   else if (uart_tx_data0 == 1){
	lds R24,_uart_tx_data0
	cpi R24,1
	brne L118
X68:
	.dbline 280
	.dbline 281
; 			   	  UART0_transmit(chL);
	ldi R16,76
	xcall _UART0_transmit
	.dbline 282
; 				  }
	xjmp L31
L118:
	.dbline 283
; 			   else if (uart_tx_data0 == 2){
	lds R24,_uart_tx_data0
	cpi R24,2
	brne L120
X69:
	.dbline 283
	.dbline 284
; 			   	  UART0_transmit(dim_hundreds);
	lds R16,_dim_hundreds
	xcall _UART0_transmit
	.dbline 285
; 				  }
	xjmp L31
L120:
	.dbline 286
; 			   else if (uart_tx_data0 == 3){
	lds R24,_uart_tx_data0
	cpi R24,3
	brne L122
X70:
	.dbline 286
	.dbline 287
; 			   	  UART0_transmit(dim_tens);
	lds R16,_dim_tens
	xcall _UART0_transmit
	.dbline 288
; 				  }
	xjmp L31
L122:
	.dbline 289
; 			   else if (uart_tx_data0 == 4){
	lds R24,_uart_tx_data0
	cpi R24,4
	brne L124
X71:
	.dbline 289
	.dbline 290
; 			   	  UART0_transmit(dim_ones);
	lds R16,_dim_ones
	xcall _UART0_transmit
	.dbline 291
; 				  }
	xjmp L31
L124:
	.dbline 292
; 			   else if (uart_tx_data0 == 5){
	lds R24,_uart_tx_data0
	cpi R24,5
	brne L126
X72:
	.dbline 292
	.dbline 293
; 			   	  UART0_transmit(chM);
	ldi R16,77
	xcall _UART0_transmit
	.dbline 294
; 				  }
	xjmp L31
L126:
	.dbline 295
; 			   else if (uart_tx_data0 == 6){
	lds R24,_uart_tx_data0
	cpi R24,6
	brne L128
X73:
	.dbline 295
	.dbline 296
; 			   	  UART0_transmit(setup_screen_mode);
	lds R16,_setup_screen_mode
	xcall _UART0_transmit
	.dbline 297
; 				  }
	xjmp L31
L128:
	.dbline 298
; 			   else if (uart_tx_data0 == 7){
	lds R24,_uart_tx_data0
	cpi R24,7
	brne L130
X74:
	.dbline 298
	.dbline 299
; 			   	  UART0_transmit(chO);
	ldi R16,79
	xcall _UART0_transmit
	.dbline 300
; 				  }
	xjmp L31
L130:
	.dbline 301
; 			   else if (uart_tx_data0 == 8){
	lds R24,_uart_tx_data0
	cpi R24,8
	brne L132
X75:
	.dbline 301
	.dbline 302
; 			   	  UART0_transmit(output);
	lds R16,_output
	xcall _UART0_transmit
	.dbline 303
; 				  }
	xjmp L31
L132:
	.dbline 304
; 			   else if (uart_tx_data0 == 9){
	lds R24,_uart_tx_data0
	cpi R24,9
	brne L134
X76:
	.dbline 304
	.dbline 305
; 			   	  UART0_transmit(chI);
	ldi R16,73
	xcall _UART0_transmit
	.dbline 306
; 				  }
	xjmp L31
L134:
	.dbline 307
; 			   else if (uart_tx_data0 == 10){
	lds R24,_uart_tx_data0
	cpi R24,10
	brne L136
X77:
	.dbline 307
	.dbline 308
; 			   	  UART0_transmit(reference + 0x30);
	lds R16,_reference
	subi R16,208    ; addi 48
	xcall _UART0_transmit
	.dbline 309
; 				  }
	xjmp L31
L136:
	.dbline 310
; 			   else if (uart_tx_data0 == 11){
	lds R24,_uart_tx_data0
	cpi R24,11
	brne L138
X78:
	.dbline 310
	.dbline 311
; 			   	  UART0_transmit(chS);
	ldi R16,83
	xcall _UART0_transmit
	.dbline 312
; 				  }
	xjmp L31
L138:
	.dbline 313
; 			   else if (uart_tx_data0 == 12){
	lds R24,_uart_tx_data0
	cpi R24,12
	brne L140
X79:
	.dbline 313
	.dbline 314
; 			   	  UART0_transmit(speaker);
	lds R16,_speaker
	xcall _UART0_transmit
	.dbline 315
; 				  }
	xjmp L31
L140:
	.dbline 316
; 			   else if (uart_tx_data0 == 13){
	lds R24,_uart_tx_data0
	cpi R24,13
	brne L142
X80:
	.dbline 316
	.dbline 317
; 			   	  UART0_transmit(chN);
	ldi R16,78
	xcall _UART0_transmit
	.dbline 318
; 				  }
	xjmp L31
L142:
	.dbline 319
; 			   else if (uart_tx_data0 == 14){
	lds R24,_uart_tx_data0
	cpi R24,14
	brne L144
X81:
	.dbline 319
	.dbline 320
; 			   	  UART0_transmit(monitor_output);
	lds R16,_monitor_output
	xcall _UART0_transmit
	.dbline 321
; 				  }
	xjmp L31
L144:
	.dbline 322
; 			   else if (uart_tx_data0 == 15){
	lds R24,_uart_tx_data0
	cpi R24,15
	brne L146
X82:
	.dbline 322
	.dbline 323
; 			   	  UART0_transmit(chY);
	ldi R16,89
	xcall _UART0_transmit
	.dbline 324
; 				  }
	xjmp L31
L146:
	.dbline 325
; 			   else if (uart_tx_data0 == 16){
	lds R24,_uart_tx_data0
	cpi R24,16
	brne L148
X83:
	.dbline 325
	.dbline 326
; 			   	  UART0_transmit(cal_tens);
	lds R16,_cal_tens
	xcall _UART0_transmit
	.dbline 327
; 				  }
	xjmp L31
L148:
	.dbline 328
; 			   else if (uart_tx_data0 == 17){
	lds R24,_uart_tx_data0
	cpi R24,17
	brne L150
X84:
	.dbline 328
	.dbline 329
; 			   	  UART0_transmit(cal_ones);
	lds R16,_cal_ones
	xcall _UART0_transmit
	.dbline 330
; 				  }
	xjmp L31
L150:
	.dbline 331
; 			   else if (uart_tx_data0 == 18){
	lds R24,_uart_tx_data0
	cpi R24,18
	brne L152
X85:
	.dbline 331
	.dbline 332
; 			   	  UART0_transmit(chQ);
	ldi R16,81
	xcall _UART0_transmit
	.dbline 333
; 				  }
	xjmp L31
L152:
	.dbline 334
; 			   else if (uart_tx_data0 == 19){
	lds R24,_uart_tx_data0
	cpi R24,19
	brne L154
X86:
	.dbline 334
	.dbline 335
; 			   	  UART0_transmit(dialnorm_settings);
	lds R16,_dialnorm_settings
	xcall _UART0_transmit
	.dbline 336
; 				  }
	xjmp L31
L154:
	.dbline 337
; 			   else if (uart_tx_data0 == 20){
	lds R24,_uart_tx_data0
	cpi R24,20
	brne L156
X87:
	.dbline 337
	.dbline 338
; 			      UART0_transmit(chZ);
	ldi R16,90
	xcall _UART0_transmit
	.dbline 339
; 				  }
	xjmp L31
L156:
	.dbline 340
; 			   else if (uart_tx_data0 == 21){
	lds R24,_uart_tx_data0
	cpi R24,21
	brne L158
X88:
	.dbline 340
	.dbline 341
; 			      UART0_transmit(output4_settings);
	lds R16,_output4_settings
	xcall _UART0_transmit
	.dbline 342
; 				  }
	xjmp L31
L158:
	.dbline 343
; 			   else if (uart_tx_data0 == 22){
	lds R24,_uart_tx_data0
	cpi R24,22
	brne L160
X89:
	.dbline 343
	.dbline 344
; 			   	  UART0_transmit(DOLLAR);
	ldi R16,36
	xcall _UART0_transmit
	.dbline 345
; 				  }
	xjmp L31
L160:
	.dbline 346
; 			   else{
	.dbline 347
; 			   	  uart_tx_data0 = 0;
	clr R2
	sts _uart_tx_data0,R2
	.dbline 348
; 				  uart_byte0 = uart_byte0_next;
	lds R2,_uart_byte0_next
	sts _uart_byte0,R2
	.dbline 349
; 				  }
	.dbline 350
; 			   break;
	xjmp L31
L162:
	.dbline 352
; 		   case LEFT_MIX_COM:   // J command transmissions
; 		  	   if (uart_tx_data0 == 0){
	lds R2,_uart_tx_data0
	tst R2
	brne L163
X90:
	.dbline 352
	.dbline 353
; 			   	  UART0_transmit(POUND);
	ldi R16,35
	xcall _UART0_transmit
	.dbline 354
; 				  }
	xjmp L31
L163:
	.dbline 355
; 			   else if (uart_tx_data0 == 1){
	lds R24,_uart_tx_data0
	cpi R24,1
	brne L165
X91:
	.dbline 355
	.dbline 356
; 			   	  UART0_transmit(chJ);
	ldi R16,74
	xcall _UART0_transmit
	.dbline 357
; 				  }
	xjmp L31
L165:
	.dbline 358
; 			   else if (uart_tx_data0 == 2){
	lds R24,_uart_tx_data0
	cpi R24,2
	brne L167
X92:
	.dbline 358
	.dbline 359
; 			   	  UART0_transmit(preset_index);
	lds R16,_preset_index
	xcall _UART0_transmit
	.dbline 360
; 				  }
	xjmp L31
L167:
	.dbline 361
; 			   else if (uart_tx_data0 == 3){
	lds R24,_uart_tx_data0
	cpi R24,3
	brne L169
X93:
	.dbline 361
	.dbline 362
; 			   	  UART0_transmit(command1);	  // channel L information
	lds R16,_command1
	xcall _UART0_transmit
	.dbline 363
; 				  }
	xjmp L31
L169:
	.dbline 364
; 			   else if (uart_tx_data0 == 4){
	lds R24,_uart_tx_data0
	cpi R24,4
	brne L171
X94:
	.dbline 364
	.dbline 365
; 			   	  UART0_transmit(commandL1);   // channel 1 gain information
	lds R16,_commandL1
	xcall _UART0_transmit
	.dbline 366
; 				  }
	xjmp L31
L171:
	.dbline 367
; 			   else if (uart_tx_data0 == 5){
	lds R24,_uart_tx_data0
	cpi R24,5
	brne L173
X95:
	.dbline 367
	.dbline 368
; 			   	  UART0_transmit(commandL2);	  // channel 2 gain information
	lds R16,_commandL2
	xcall _UART0_transmit
	.dbline 369
; 				  }
	xjmp L31
L173:
	.dbline 370
; 			   else if (uart_tx_data0 == 6){
	lds R24,_uart_tx_data0
	cpi R24,6
	brne L175
X96:
	.dbline 370
	.dbline 371
; 			   	  UART0_transmit(commandL3);	  // channel 3 gain information
	lds R16,_commandL3
	xcall _UART0_transmit
	.dbline 372
; 				  }
	xjmp L31
L175:
	.dbline 373
; 			   else if (uart_tx_data0 == 7){
	lds R24,_uart_tx_data0
	cpi R24,7
	brne L177
X97:
	.dbline 373
	.dbline 374
; 			   	  UART0_transmit(commandL4);	  // channel 4 gain information
	lds R16,_commandL4
	xcall _UART0_transmit
	.dbline 375
; 				  }
	xjmp L31
L177:
	.dbline 376
; 			   else if (uart_tx_data0 == 8){
	lds R24,_uart_tx_data0
	cpi R24,8
	brne L179
X98:
	.dbline 376
	.dbline 377
; 			   	  UART0_transmit(commandL5);	  // channel 5 gain information
	lds R16,_commandL5
	xcall _UART0_transmit
	.dbline 378
; 				  }
	xjmp L31
L179:
	.dbline 379
; 			   else if (uart_tx_data0 == 9){
	lds R24,_uart_tx_data0
	cpi R24,9
	brne L181
X99:
	.dbline 379
	.dbline 380
; 			   	  UART0_transmit(commandL6);	  // channel 6 gain information
	lds R16,_commandL6
	xcall _UART0_transmit
	.dbline 381
; 				  }
	xjmp L31
L181:
	.dbline 382
; 			   else if (uart_tx_data0 == 10){
	lds R24,_uart_tx_data0
	cpi R24,10
	brne L183
X100:
	.dbline 382
	.dbline 383
; 			   	  UART0_transmit(commandL7);      // channel 7 gain information
	lds R16,_commandL7
	xcall _UART0_transmit
	.dbline 384
; 				  }
	xjmp L31
L183:
	.dbline 385
; 			   else if (uart_tx_data0 == 11){
	lds R24,_uart_tx_data0
	cpi R24,11
	brne L185
X101:
	.dbline 385
	.dbline 386
; 			   	  UART0_transmit(commandL8);      // channel 8 gain information
	lds R16,_commandL8
	xcall _UART0_transmit
	.dbline 387
; 				  }
	xjmp L31
L185:
	.dbline 388
; 			   else if (uart_tx_data0 == 12){
	lds R24,_uart_tx_data0
	cpi R24,12
	brne L187
X102:
	.dbline 388
	.dbline 389
; 			   	  UART0_transmit(DOLLAR);
	ldi R16,36
	xcall _UART0_transmit
	.dbline 390
; 				  }
	xjmp L31
L187:
	.dbline 391
; 			   else{
	.dbline 392
; 			   	  uart_tx_data0 = 0;
	clr R2
	sts _uart_tx_data0,R2
	.dbline 393
; 				  uart_byte0 = uart_byte0_next;
	lds R2,_uart_byte0_next
	sts _uart_byte0,R2
	.dbline 394
; 				  }
	.dbline 395
; 			   break;	
	xjmp L31
L189:
	.dbline 398
; 		   
; 		   case RIGHT_MIX_COM:   // H command transmissions
; 		  	   if (uart_tx_data0 == 0){
	lds R2,_uart_tx_data0
	tst R2
	brne L190
X103:
	.dbline 398
	.dbline 399
; 			   	  UART0_transmit(POUND);
	ldi R16,35
	xcall _UART0_transmit
	.dbline 400
; 				  }
	xjmp L31
L190:
	.dbline 401
; 			   else if (uart_tx_data0 == 1){
	lds R24,_uart_tx_data0
	cpi R24,1
	brne L192
X104:
	.dbline 401
	.dbline 402
; 			   	  UART0_transmit(chH);
	ldi R16,72
	xcall _UART0_transmit
	.dbline 403
; 				  }
	xjmp L31
L192:
	.dbline 404
; 			   else if (uart_tx_data0 == 2){
	lds R24,_uart_tx_data0
	cpi R24,2
	brne L194
X105:
	.dbline 404
	.dbline 405
; 			   	  UART0_transmit(preset_index);
	lds R16,_preset_index
	xcall _UART0_transmit
	.dbline 406
; 				  }
	xjmp L31
L194:
	.dbline 407
; 			   else if (uart_tx_data0 == 3){
	lds R24,_uart_tx_data0
	cpi R24,3
	brne L196
X106:
	.dbline 407
	.dbline 408
; 			   	  UART0_transmit(command2);	  // channel R information
	lds R16,_command2
	xcall _UART0_transmit
	.dbline 409
; 				  }
	xjmp L31
L196:
	.dbline 410
; 			   else if (uart_tx_data0 == 4){
	lds R24,_uart_tx_data0
	cpi R24,4
	brne L198
X107:
	.dbline 410
	.dbline 411
; 			   	  UART0_transmit(commandR1);   // channel 1 gain information
	lds R16,_commandR1
	xcall _UART0_transmit
	.dbline 412
; 				  }
	xjmp L31
L198:
	.dbline 413
; 			   else if (uart_tx_data0 == 5){
	lds R24,_uart_tx_data0
	cpi R24,5
	brne L200
X108:
	.dbline 413
	.dbline 414
; 			   	  UART0_transmit(commandR2);	  // channel 2 gain information
	lds R16,_commandR2
	xcall _UART0_transmit
	.dbline 415
; 				  }
	xjmp L31
L200:
	.dbline 416
; 			   else if (uart_tx_data0 == 6){
	lds R24,_uart_tx_data0
	cpi R24,6
	brne L202
X109:
	.dbline 416
	.dbline 417
; 			   	  UART0_transmit(commandR3);	  // channel 3 gain information
	lds R16,_commandR3
	xcall _UART0_transmit
	.dbline 418
; 				  }
	xjmp L31
L202:
	.dbline 419
; 			   else if (uart_tx_data0 == 7){
	lds R24,_uart_tx_data0
	cpi R24,7
	brne L204
X110:
	.dbline 419
	.dbline 420
; 			   	  UART0_transmit(commandR4);	  // channel 4 gain information
	lds R16,_commandR4
	xcall _UART0_transmit
	.dbline 421
; 				  }
	xjmp L31
L204:
	.dbline 422
; 			   else if (uart_tx_data0 == 8){
	lds R24,_uart_tx_data0
	cpi R24,8
	brne L206
X111:
	.dbline 422
	.dbline 423
; 			   	  UART0_transmit(commandR5);	  // channel 5 gain information
	lds R16,_commandR5
	xcall _UART0_transmit
	.dbline 424
; 				  }
	xjmp L31
L206:
	.dbline 425
; 			   else if (uart_tx_data0 == 9){
	lds R24,_uart_tx_data0
	cpi R24,9
	brne L208
X112:
	.dbline 425
	.dbline 426
; 			   	  UART0_transmit(commandR6);	  // channel 6 gain information
	lds R16,_commandR6
	xcall _UART0_transmit
	.dbline 427
; 				  }
	xjmp L31
L208:
	.dbline 428
; 			   else if (uart_tx_data0 == 10){
	lds R24,_uart_tx_data0
	cpi R24,10
	brne L210
X113:
	.dbline 428
	.dbline 429
; 			   	  UART0_transmit(commandR7);  // channel 7 gain information
	lds R16,_commandR7
	xcall _UART0_transmit
	.dbline 430
; 				  }
	xjmp L31
L210:
	.dbline 431
; 			   else if (uart_tx_data0 == 11){
	lds R24,_uart_tx_data0
	cpi R24,11
	brne L212
X114:
	.dbline 431
	.dbline 432
; 			   	  UART0_transmit(commandR8);  // channel 8 gain information
	lds R16,_commandR8
	xcall _UART0_transmit
	.dbline 433
; 				  }
	xjmp L31
L212:
	.dbline 434
; 			   else if (uart_tx_data0 == 12){
	lds R24,_uart_tx_data0
	cpi R24,12
	brne L214
X115:
	.dbline 434
	.dbline 435
; 			   	  UART0_transmit(DOLLAR);
	ldi R16,36
	xcall _UART0_transmit
	.dbline 436
; 				  }
	xjmp L31
L214:
	.dbline 437
; 			   else{
	.dbline 438
; 			   	  uart_tx_data0 = 0;
	clr R2
	sts _uart_tx_data0,R2
	.dbline 439
; 				  uart_byte0 = uart_byte0_next;
	lds R2,_uart_byte0_next
	sts _uart_byte0,R2
	.dbline 440
; 				  }
	.dbline 441
; 			   break;	   
	xjmp L31
L30:
	.dbline 443
; 		   default:			 // GENERAL COM
; 		   	  if (mode != MODE4){ 
	lds R24,_mode
	cpi R24,4
	brne X201
	xjmp L216
X201:
X116:
	.dbline 443
	.dbline 445
; 			   // A, B, E and then F command transmissions
; 		  	   if (uart_tx_data0 == 0){
	lds R2,_uart_tx_data0
	tst R2
	brne L218
X117:
	.dbline 445
	.dbline 446
; 			   	  volume_ones1 = volume_ones;
	lds R2,_volume_ones
	sts _volume_ones1,R2
	.dbline 447
; 	   			  volume_tens1 = volume_tens;
	lds R2,_volume_tens
	sts _volume_tens1,R2
	.dbline 448
; 	   			  volume_hundreds1 = volume_hundreds;
	lds R2,_volume_hundreds
	sts _volume_hundreds1,R2
	.dbline 449
; 	   		  	  UART0_transmit(POUND);
	ldi R16,35
	xcall _UART0_transmit
	.dbline 450
; 				  }
	xjmp L217
L218:
	.dbline 451
; 			   else if (uart_tx_data0 == 1){
	lds R24,_uart_tx_data0
	cpi R24,1
	brne L220
X118:
	.dbline 451
	.dbline 452
; 			   	  UART0_transmit(chA);
	ldi R16,65
	xcall _UART0_transmit
	.dbline 453
; 				  }
	xjmp L217
L220:
	.dbline 454
; 			   else if (uart_tx_data0 == 2){  // begin of May 23, 2013 added
	lds R24,_uart_tx_data0
	cpi R24,2
	brne L222
X119:
	.dbline 454
	.dbline 455
; 			   	  UART0_transmit(sdi_carrier_lock);
	lds R16,_sdi_carrier_lock
	xcall _UART0_transmit
	.dbline 456
; 				  }// end of May 23, 2013 added
	xjmp L217
L222:
	.dbline 457
; 			   else if (uart_tx_data0 == 3){ // begin May 23, 2013 all numbers (==n) incremented by 1 beyond here
	lds R24,_uart_tx_data0
	cpi R24,3
	brne L224
X120:
	.dbline 457
	.dbline 458
; 			   	  UART0_transmit(chB);
	ldi R16,66
	xcall _UART0_transmit
	.dbline 459
; 				  }
	xjmp L217
L224:
	.dbline 460
; 			   else if (uart_tx_data0 == 4){
	lds R24,_uart_tx_data0
	cpi R24,4
	brne L226
X121:
	.dbline 460
	.dbline 461
; 			   	  UART0_transmit(chC);
	ldi R16,67
	xcall _UART0_transmit
	.dbline 462
; 				  }
	xjmp L217
L226:
	.dbline 463
; 			   else if (uart_tx_data0 == 5){
	lds R24,_uart_tx_data0
	cpi R24,5
	brne L228
X122:
	.dbline 463
	.dbline 464
; 			   	  UART0_transmit(command3);	  // program number
	lds R16,_command3
	xcall _UART0_transmit
	.dbline 465
; 				  }
	xjmp L217
L228:
	.dbline 466
; 			   else if (uart_tx_data0 == 6){
	lds R24,_uart_tx_data0
	cpi R24,6
	brne L230
X123:
	.dbline 466
	.dbline 467
; 			   	  UART0_transmit(chE);
	ldi R16,69
	xcall _UART0_transmit
	.dbline 468
; 				  }
	xjmp L217
L230:
	.dbline 469
; 			   else if (uart_tx_data0 == 7){
	lds R24,_uart_tx_data0
	cpi R24,7
	brne L232
X124:
	.dbline 469
	.dbline 470
; 			   	  if (source == ASSIGNS)
	lds R2,_source
	tst R2
	brne L234
X125:
	.dbline 471
; 				   { 		 			 	  	 		 //Ali-Add
	.dbline 472
; 				    if (assign_source > 5)				 //Ali-Add
	ldi R24,5
	lds R2,_assign_source
	cp R24,R2
	brsh L236
X126:
	.dbline 473
; 				  	 UART0_transmit(assign_source-2); 	 //Ali-Add
	mov R16,R2
	subi R16,2
	xcall _UART0_transmit
	xjmp L217
L236:
	.dbline 475
; 				    else 								 //Ali-Add
; 				  	 UART0_transmit(assign_source);
	lds R16,_assign_source
	xcall _UART0_transmit
	.dbline 476
; 				   } 							   		 //Ali-Add
	xjmp L217
L234:
	.dbline 478
; 				  else
; 				   { 		 			 	  	 		 //Ali-Add
	.dbline 479
; 				    if (source > 5)				 		 //Ali-Add
	ldi R24,5
	lds R2,_source
	cp R24,R2
	brsh L238
X127:
	.dbline 480
; 				  	 UART0_transmit(source-2); 	 		 //Ali-Add
	mov R16,R2
	subi R16,2
	xcall _UART0_transmit
	xjmp L217
L238:
	.dbline 482
; 				    else 								 //Ali-Add
; 					 UART0_transmit(source);
	lds R16,_source
	xcall _UART0_transmit
	.dbline 483
; 				   } 							   		 //Ali-Add
	.dbline 484
; 				  }
	xjmp L217
L232:
	.dbline 485
; 			   else if (uart_tx_data0 == 8){
	lds R24,_uart_tx_data0
	cpi R24,8
	breq X202
	xjmp L240
X202:
X128:
	.dbline 485
	.dbline 486
; 			   	  if (source == ASSIGNS)
	lds R2,_source
	tst R2
	brne L242
X129:
	.dbline 487
; 				  	 UART0_transmit(assign_input);
	lds R16,_assign_input
	xcall _UART0_transmit
	xjmp L217
L242:
	.dbline 489
; 				  //else if ((mode == MODE2) && (source > AES110))
; 				  else if ((mode == MODE2) && (source > ANALOG))
	lds R24,_mode
	cpi R24,2
	brne L244
X130:
	ldi R24,3
	lds R2,_source
	cp R24,R2
	brsh L244
X131:
	.dbline 490
; 				  	 UART0_transmit(s_input_number);
	lds R16,_s_input_number
	xcall _UART0_transmit
	xjmp L217
L244:
	.dbline 492
; //Ali-Rem				  else if ((mode == MODE5) && ((source == SET1_SDI12) || (source == SET1_SDI34) || (source == SET2_SDI12) || (source == SET2_SDI34) || (source == SET3_SDI12) || (source == SET3_SDI34)))
; 				  else if ((mode == MODE5) && ((source == SET1_SDI12) || (source == SET1_SDI34) || (source == SET1_SDI56) || (source == SET1_SDI78) || (source == SET2_SDI12) || (source == SET2_SDI34) || (source == SET2_SDI56) || (source == SET2_SDI78) || (source == SET3_SDI12) || (source == SET3_SDI34) || (source == SET3_SDI56) || (source == SET3_SDI78))) //Ali-Add
	lds R24,_mode
	cpi R24,5
	brne L246
X132:
	lds R2,_source
	mov R24,R2
	cpi R24,13
	breq L258
X133:
	cpi R24,14
	breq L258
X134:
	cpi R24,15
	breq L258
X135:
	cpi R24,16
	breq L258
X136:
	cpi R24,20
	breq L258
X137:
	cpi R24,21
	breq L258
X138:
	cpi R24,22
	breq L258
X139:
	cpi R24,23
	breq L258
X140:
	cpi R24,27
	breq L258
X141:
	cpi R24,28
	breq L258
X142:
	cpi R24,29
	breq L258
X143:
	cpi R24,30
	brne L246
X144:
L258:
	.dbline 493
; 				  	 UART0_transmit(s_input_number);
	lds R16,_s_input_number
	xcall _UART0_transmit
	xjmp L217
L246:
	.dbline 495
; 				  else 
; 				  	 UART0_transmit(input_number);
	lds R16,_input_number
	xcall _UART0_transmit
	.dbline 496
; 				  }
	xjmp L217
L240:
	.dbline 497
; 			   else if (uart_tx_data0 == 9){
	lds R24,_uart_tx_data0
	cpi R24,9
	brne L259
X145:
	.dbline 497
	.dbline 498
; 			   	  UART0_transmit(chF);
	ldi R16,70
	xcall _UART0_transmit
	.dbline 499
; 				  }
	xjmp L217
L259:
	.dbline 500
; 			   else if (uart_tx_data0 == 10){
	lds R24,_uart_tx_data0
	cpi R24,10
	brne L261
X146:
	.dbline 500
	.dbline 501
; 			   	  if (mute == YES)
	lds R24,_mute
	cpi R24,1
	brne L263
X147:
	.dbline 502
; 				  	 UART0_transmit(chF);
	ldi R16,70
	xcall _UART0_transmit
	xjmp L217
L263:
	.dbline 504
; 				  else
; 				  	  UART0_transmit(volume_hundreds1);
	lds R16,_volume_hundreds1
	xcall _UART0_transmit
	.dbline 505
; 				  }
	xjmp L217
L261:
	.dbline 506
; 			   else if (uart_tx_data0 == 11){
	lds R24,_uart_tx_data0
	cpi R24,11
	brne L265
X148:
	.dbline 506
	.dbline 507
; 			   	  if (mute == YES)
	lds R24,_mute
	cpi R24,1
	brne L267
X149:
	.dbline 508
; 				  	 UART0_transmit(chF);
	ldi R16,70
	xcall _UART0_transmit
	xjmp L217
L267:
	.dbline 510
; 				  else
; 				  	  UART0_transmit(volume_tens1);
	lds R16,_volume_tens1
	xcall _UART0_transmit
	.dbline 511
; 				  }
	xjmp L217
L265:
	.dbline 512
; 			   else if (uart_tx_data0 == 12){
	lds R24,_uart_tx_data0
	cpi R24,12
	brne L269
X150:
	.dbline 512
	.dbline 513
; 			   	  if (mute == YES)
	lds R24,_mute
	cpi R24,1
	brne L271
X151:
	.dbline 514
; 				  	 UART0_transmit(chF);
	ldi R16,70
	xcall _UART0_transmit
	xjmp L217
L271:
	.dbline 516
; 				  else
; 				  	  UART0_transmit(volume_ones1);
	lds R16,_volume_ones1
	xcall _UART0_transmit
	.dbline 517
; 				  }
	xjmp L217
L269:
	.dbline 518
; 			   else if (uart_tx_data0 == 13){
	lds R24,_uart_tx_data0
	cpi R24,13
	brne L273
X152:
	.dbline 518
	.dbline 519
; 			   	  UART0_transmit(chG);
	ldi R16,71
	xcall _UART0_transmit
	.dbline 520
; 				  }
	xjmp L217
L273:
	.dbline 521
; 			   else if (uart_tx_data0 == 14){
	lds R24,_uart_tx_data0
	cpi R24,14
	brne L275
X153:
	.dbline 521
	.dbline 522
; 			   	  UART0_transmit(preset);
	lds R16,_preset
	xcall _UART0_transmit
	.dbline 523
; 				  }
	xjmp L217
L275:
	.dbline 525
; 				  
; 			   else if (uart_tx_data0 == 15){
	lds R24,_uart_tx_data0
	cpi R24,15
	brne L277
X154:
	.dbline 525
	.dbline 526
; 			   	  UART0_transmit(preset_selector);
	lds R16,_preset_selector
	xcall _UART0_transmit
	.dbline 527
; 				  }
	xjmp L217
L277:
	.dbline 528
; 			   else if (uart_tx_data0 == 16){
	lds R24,_uart_tx_data0
	cpi R24,16
	brne L279
X155:
	.dbline 528
	.dbline 529
; 			   	  UART0_transmit(chP);
	ldi R16,80
	xcall _UART0_transmit
	.dbline 530
; 				  }
	xjmp L217
L279:
	.dbline 531
; 			   else if (uart_tx_data0 == 17){
	lds R24,_uart_tx_data0
	cpi R24,17
	brne L281
X156:
	.dbline 531
	.dbline 532
; 			   	  if ((mode == MODE5) && (mode5_setup == SET3))
	lds R24,_mode
	cpi R24,5
	brne L283
X157:
	lds R24,_mode5_setup
	cpi R24,3
	brne L283
X158:
	.dbline 533
; 				  	 UART0_transmit(NO);  	 // prologic disable is NO
	clr R16
	xcall _UART0_transmit
L283:
	.dbline 534
;   				  if (format == PCM)
	lds R24,_format
	cpi R24,1
	brne L285
X159:
	.dbline 535
; 				  	 UART0_transmit(prologic);
	lds R16,_prologic
	xcall _UART0_transmit
	xjmp L217
L285:
	.dbline 537
; 				  else
; 				  	 UART0_transmit(YES);	  // prologic is only used in PCM audio inputs
	ldi R16,1
	xcall _UART0_transmit
	.dbline 538
; 				  }
	xjmp L217
L281:
	.dbline 539
; 			   else if (uart_tx_data0 == 18){
	lds R24,_uart_tx_data0
	cpi R24,18
	brne L287
X160:
	.dbline 539
	.dbline 540
; 			   	  UART0_transmit(chV);
	ldi R16,86
	xcall _UART0_transmit
	.dbline 541
; 				  }
	xjmp L217
L287:
	.dbline 542
; 			   else if (uart_tx_data0 == 19){
	lds R24,_uart_tx_data0
	cpi R24,19
	brne L289
X161:
	.dbline 542
	.dbline 543
; 			   	  UART0_transmit(voiceover);	
	lds R16,_voiceover
	xcall _UART0_transmit
	.dbline 544
; 				  }
	xjmp L217
L289:
	.dbline 545
; 			   else if (uart_tx_data0 == 20){
	lds R24,_uart_tx_data0
	cpi R24,20
	brne L291
X162:
	.dbline 545
	.dbline 546
; 			   	  UART0_transmit(chX);
	ldi R16,88
	xcall _UART0_transmit
	.dbline 547
; 				  }
	xjmp L217
L291:
	.dbline 548
; 			   else if (uart_tx_data0 == 21){
	lds R24,_uart_tx_data0
	cpi R24,21
	brne L293
X163:
	.dbline 548
	.dbline 549
; 			   	  UART0_transmit(extended_bitstream_request);
	lds R16,_extended_bitstream_request
	xcall _UART0_transmit
	.dbline 550
; 				  }
	xjmp L217
L293:
	.dbline 551
; 			   else if (uart_tx_data0 == 22){ // end of May 23, 2013 increment (==1) by 1. 
	lds R24,_uart_tx_data0
	cpi R24,22
	brne L295
X164:
	.dbline 551
	.dbline 552
; 			   	  UART0_transmit(DOLLAR);
	ldi R16,36
	xcall _UART0_transmit
	.dbline 553
; 				  }
	xjmp L217
L295:
	.dbline 554
; 			   else{
	.dbline 555
; 			   	  uart_tx_data0 = 0;
	clr R2
	sts _uart_tx_data0,R2
	.dbline 556
; 				  uart_byte0 = uart_byte0_next;
	lds R2,_uart_byte0_next
	sts _uart_byte0,R2
	.dbline 557
; 				  }
	.dbline 558
; 				}
	xjmp L217
L216:
	.dbline 559
; 			 else{
	.dbline 561
; 			   // A, B, E and then F command transmissions
; 		  	   if (uart_tx_data0 == 0){
	lds R2,_uart_tx_data0
	tst R2
	brne L297
X165:
	.dbline 561
	.dbline 562
; 			   	  volume_ones1 = volume_ones;
	lds R2,_volume_ones
	sts _volume_ones1,R2
	.dbline 563
; 	   			  volume_tens1 = volume_tens;
	lds R2,_volume_tens
	sts _volume_tens1,R2
	.dbline 564
; 	   			  volume_hundreds1 = volume_hundreds;
	lds R2,_volume_hundreds
	sts _volume_hundreds1,R2
	.dbline 565
; 	   		  	  ext_volume_ones1 = ext_volume_ones;
	lds R2,_ext_volume_ones
	sts _ext_volume_ones1,R2
	.dbline 566
; 	   			  ext_volume_tens1 = ext_volume_tens;
	lds R2,_ext_volume_tens
	sts _ext_volume_tens1,R2
	.dbline 567
; 	   			  ext_volume_hundreds1 = ext_volume_hundreds;
	lds R2,_ext_volume_hundreds
	sts _ext_volume_hundreds1,R2
	.dbline 569
; 	   		  	  
; 				  UART0_transmit(POUND);
	ldi R16,35
	xcall _UART0_transmit
	.dbline 570
; 				  }
	xjmp L298
L297:
	.dbline 571
; 			   else if (uart_tx_data0 == 1){
	lds R24,_uart_tx_data0
	cpi R24,1
	brne L299
X166:
	.dbline 571
	.dbline 572
; 			   	  UART0_transmit(chA);
	ldi R16,65
	xcall _UART0_transmit
	.dbline 573
; 				  }
	xjmp L300
L299:
	.dbline 574
; 			   else if (uart_tx_data0 == 2){
	lds R24,_uart_tx_data0
	cpi R24,2
	brne L301
X167:
	.dbline 574
	.dbline 575
; 			   	  UART0_transmit(chB);
	ldi R16,66
	xcall _UART0_transmit
	.dbline 576
; 				  }
	xjmp L302
L301:
	.dbline 577
; 			   else if (uart_tx_data0 == 3){
	lds R24,_uart_tx_data0
	cpi R24,3
	brne L303
X168:
	.dbline 577
	.dbline 578
; 			   	  UART0_transmit(chC);
	ldi R16,67
	xcall _UART0_transmit
	.dbline 579
; 				  }
	xjmp L304
L303:
	.dbline 580
; 			   else if (uart_tx_data0 == 4){
	lds R24,_uart_tx_data0
	cpi R24,4
	brne L305
X169:
	.dbline 580
	.dbline 581
; 			   	  UART0_transmit(command3);	  // program number
	lds R16,_command3
	xcall _UART0_transmit
	.dbline 582
; 				  }
	xjmp L306
L305:
	.dbline 583
; 			   else if (uart_tx_data0 == 5){
	lds R24,_uart_tx_data0
	cpi R24,5
	brne L307
X170:
	.dbline 583
	.dbline 584
; 			   	  UART0_transmit(chE);
	ldi R16,69
	xcall _UART0_transmit
	.dbline 585
; 				  }
	xjmp L308
L307:
	.dbline 586
; 			   else if (uart_tx_data0 == 6){
	lds R24,_uart_tx_data0
	cpi R24,6
	brne L309
X171:
	.dbline 586
	.dbline 587
; 			   	  if (source == ASSIGNS)
	lds R2,_source
	tst R2
	brne L311
X172:
	.dbline 588
; 				   { 		 			 	  	 		 //Ali-Add
	.dbline 589
; 				    if (assign_source > 5)				 //Ali-Add
	ldi R24,5
	lds R2,_assign_source
	cp R24,R2
	brsh L313
X173:
	.dbline 590
; 				  	 UART0_transmit(assign_source-2); 	 //Ali-Add
	mov R16,R2
	subi R16,2
	xcall _UART0_transmit
	xjmp L310
L313:
	.dbline 592
; 				    else 								 //Ali-Add
; 				  	 UART0_transmit(assign_source);
	lds R16,_assign_source
	xcall _UART0_transmit
	.dbline 593
; 				   } 							   		 //Ali-Add
	xjmp L310
L311:
	.dbline 595
; 				  else
; 				   { 		 			 	  	 		 //Ali-Add
	.dbline 596
; 				    if (source > 5)				 		 //Ali-Add
	ldi R24,5
	lds R2,_source
	cp R24,R2
	brsh L315
X174:
	.dbline 597
; 				  	 UART0_transmit(source-2); 	 		 //Ali-Add
	mov R16,R2
	subi R16,2
	xcall _UART0_transmit
	xjmp L310
L315:
	.dbline 599
; 				    else 								 //Ali-Add
; 					 UART0_transmit(source);
	lds R16,_source
	xcall _UART0_transmit
	.dbline 600
; 				   } 							   		 //Ali-Add
	.dbline 601
; 				  }
	xjmp L310
L309:
	.dbline 602
; 			   else if (uart_tx_data0 == 7){
	lds R24,_uart_tx_data0
	cpi R24,7
	brne L317
X175:
	.dbline 602
	.dbline 603
; 			   	  if (source == ASSIGNS)
	lds R2,_source
	tst R2
	brne L319
X176:
	.dbline 604
; 				  	 UART0_transmit(assign_input);
	lds R16,_assign_input
	xcall _UART0_transmit
	xjmp L318
L319:
	.dbline 606
; 				  else 
; 				  	 UART0_transmit(input_number);
	lds R16,_input_number
	xcall _UART0_transmit
	.dbline 607
; 				  }
	xjmp L318
L317:
	.dbline 608
; 			   else if (uart_tx_data0 == 8){
	lds R24,_uart_tx_data0
	cpi R24,8
	brne L321
X177:
	.dbline 608
	.dbline 609
; 			   	  UART0_transmit(chF);
	ldi R16,70
	xcall _UART0_transmit
	.dbline 610
; 				  }
	xjmp L322
L321:
	.dbline 611
; 			   else if (uart_tx_data0 == 9){
	lds R24,_uart_tx_data0
	cpi R24,9
	brne L323
X178:
	.dbline 611
	.dbline 612
; 			   	  UART0_transmit(volume_hundreds1);
	lds R16,_volume_hundreds1
	xcall _UART0_transmit
	.dbline 613
; 				  }
	xjmp L324
L323:
	.dbline 614
; 			   else if (uart_tx_data0 == 10){
	lds R24,_uart_tx_data0
	cpi R24,10
	brne L325
X179:
	.dbline 614
	.dbline 615
; 			   	  UART0_transmit(volume_tens1);
	lds R16,_volume_tens1
	xcall _UART0_transmit
	.dbline 616
; 				  }
	xjmp L326
L325:
	.dbline 617
; 			   else if (uart_tx_data0 == 11){
	lds R24,_uart_tx_data0
	cpi R24,11
	brne L327
X180:
	.dbline 617
	.dbline 618
; 			   	  UART0_transmit(volume_ones1);
	lds R16,_volume_ones1
	xcall _UART0_transmit
	.dbline 619
; 				  }
	xjmp L328
L327:
	.dbline 620
; 			   else if (uart_tx_data0 == 12){
	lds R24,_uart_tx_data0
	cpi R24,12
	brne L329
X181:
	.dbline 620
	.dbline 621
; 			   	  UART0_transmit(ext_volume_hundreds1);
	lds R16,_ext_volume_hundreds1
	xcall _UART0_transmit
	.dbline 622
; 				  }
	xjmp L330
L329:
	.dbline 623
; 			   else if (uart_tx_data0 == 13){
	lds R24,_uart_tx_data0
	cpi R24,13
	brne L331
X182:
	.dbline 623
	.dbline 624
; 			   	  UART0_transmit(ext_volume_tens1);
	lds R16,_ext_volume_tens1
	xcall _UART0_transmit
	.dbline 625
; 				  }
	xjmp L332
L331:
	.dbline 626
; 			   else if (uart_tx_data0 == 14){
	lds R24,_uart_tx_data0
	cpi R24,14
	brne L333
X183:
	.dbline 626
	.dbline 627
; 			   	  UART0_transmit(ext_volume_ones1);
	lds R16,_ext_volume_ones1
	xcall _UART0_transmit
	.dbline 628
; 				  }
	xjmp L334
L333:
	.dbline 629
; 			   else if (uart_tx_data0 == 15){
	lds R24,_uart_tx_data0
	cpi R24,15
	brne L335
X184:
	.dbline 629
	.dbline 630
; 			   	  UART0_transmit(chG);
	ldi R16,71
	xcall _UART0_transmit
	.dbline 631
; 				  }
	xjmp L336
L335:
	.dbline 632
; 			   else if (uart_tx_data0 == 16){
	lds R24,_uart_tx_data0
	cpi R24,16
	brne L337
X185:
	.dbline 632
	.dbline 633
; 			   	  UART0_transmit(preset);
	lds R16,_preset
	xcall _UART0_transmit
	.dbline 634
; 				  }
	xjmp L338
L337:
	.dbline 636
; 				  
; 			   else if (uart_tx_data0 == 17){
	lds R24,_uart_tx_data0
	cpi R24,17
	brne L339
X186:
	.dbline 636
	.dbline 637
; 			   	  UART0_transmit(preset_selector);
	lds R16,_preset_selector
	xcall _UART0_transmit
	.dbline 638
; 				  }
	xjmp L340
L339:
	.dbline 639
; 			   else if (uart_tx_data0 == 18){
	lds R24,_uart_tx_data0
	cpi R24,18
	brne L341
X187:
	.dbline 639
	.dbline 640
; 			   	  UART0_transmit(chP);
	ldi R16,80
	xcall _UART0_transmit
	.dbline 641
; 				  }
	xjmp L342
L341:
	.dbline 642
; 			   else if (uart_tx_data0 == 19){
	lds R24,_uart_tx_data0
	cpi R24,19
	brne L343
X188:
	.dbline 642
	.dbline 643
; 			   	  if ((mode == MODE5) && (mode5_setup == SET3))
	lds R24,_mode
	cpi R24,5
	brne L345
X189:
	lds R24,_mode5_setup
	cpi R24,3
	brne L345
X190:
	.dbline 644
; 				  	 UART0_transmit(NO);  	 // prologic disable is NO
	clr R16
	xcall _UART0_transmit
	xjmp L344
L345:
	.dbline 645
; 				  else if (format == PCM)
	lds R24,_format
	cpi R24,1
	brne L347
X191:
	.dbline 646
; 				  	 UART0_transmit(prologic);
	lds R16,_prologic
	xcall _UART0_transmit
	xjmp L344
L347:
	.dbline 648
; 				  else
; 				  	 UART0_transmit(YES);	  // prologic is only used in PCM audio inputs
	ldi R16,1
	xcall _UART0_transmit
	.dbline 649
; 				  }
	xjmp L344
L343:
	.dbline 650
; 			   else if (uart_tx_data0 == 20){
	lds R24,_uart_tx_data0
	cpi R24,20
	brne L349
X192:
	.dbline 650
	.dbline 651
; 			   	  UART0_transmit(chX);
	ldi R16,88
	xcall _UART0_transmit
	.dbline 652
; 				  }
	xjmp L350
L349:
	.dbline 653
; 			   else if (uart_tx_data0 == 21){
	lds R24,_uart_tx_data0
	cpi R24,21
	brne L351
X193:
	.dbline 653
	.dbline 654
; 			   	  UART0_transmit(extended_bitstream_request);
	lds R16,_extended_bitstream_request
	xcall _UART0_transmit
	.dbline 655
; 				  }
	xjmp L352
L351:
	.dbline 656
; 			   else if (uart_tx_data0 == 22){
	lds R24,_uart_tx_data0
	cpi R24,22
	brne L353
X194:
	.dbline 656
	.dbline 657
; 			   	  UART0_transmit(DOLLAR);
	ldi R16,36
	xcall _UART0_transmit
	.dbline 658
; 				  }
	xjmp L354
L353:
	.dbline 659
; 			   else{
	.dbline 660
; 			   	  uart_tx_data0 = 0;
	clr R2
	sts _uart_tx_data0,R2
	.dbline 661
; 				  uart_byte0 = uart_byte0_next;
	lds R2,_uart_byte0_next
	sts _uart_byte0,R2
	.dbline 662
; 				  }
L354:
L352:
L350:
L344:
L342:
L340:
L338:
L336:
L334:
L332:
L330:
L328:
L326:
L324:
L322:
L318:
L310:
L308:
L306:
L304:
L302:
L300:
L298:
	.dbline 663
; 				}
L217:
	.dbline 664
; 			}
L31:
	.dbline 665
; 	   }
L29:
	.dbline 666
; 	}
L26:
	.dbline -2
L25:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbend
	.dbfunc e UART0_receive _UART0_receive fc
;          dummy -> R12
;              i -> R10
	.even
_UART0_receive::
	st -y,R10
	st -y,R12
	.dbline -1
	.dbline 670
; }
; /****************************************************************/
; unsigned char UART0_receive(void)
; {
	.dbline 675
;  unsigned char i;
;  unsigned char dummy;
;  
; 	/* wait for data to be recieved */
; 	if ((UCSR0A & 0x80) != 0){	//RXC0 is bit 7
	sbis 0xb,7
	rjmp L356
X203:
	.dbline 675
	.dbline 677
; 		/* get and return received data from buffer */
; 		if ((UCSR0A & 0x1C) == 0){ //Checking for Parity, Framing and Buffer Errors
	in R24,0xb
	andi R24,28
	brne L358
X204:
	.dbline 677
	.dbline 678
; 		   i = UDR0;
	in R10,0xc
	.dbline 679
; 		   uart_received0++;
	lds R24,_uart_received0
	subi R24,255    ; addi 1
	sts _uart_received0,R24
	.dbline 680
; 		   }
	xjmp L359
L358:
	.dbline 681
; 		else{
	.dbline 682
; 			dummy = UDR0;
	in R12,0xc
	.dbline 684
; 			//SIEMENS8_lcd_display(error);
; 			UART0_RX_RESET();			//restart UART0 receiver
	xcall _UART0_RX_RESET
	.dbline 685
; 			}
L359:
	.dbline 686
; 	}
L356:
	.dbline 687
;  return i;
	mov R16,R10
	.dbline -2
L355:
	.dbline 0 ; func end
	ld R12,y+
	ld R10,y+
	ret
	.dbsym r dummy 12 c
	.dbsym r i 10 c
	.dbend
	.dbfunc e UART0_transmit _UART0_transmit fV
;           data -> R16
	.even
_UART0_transmit::
	.dbline -1
	.dbline 691
; }
; /****************************************************************/
; void UART0_transmit(unsigned char data)
; {
	.dbline 692
;  if ((UCSR0A & 0x20) != 0){	  // UDRE0 is bit 5, buffer is empty?
	sbis 0xb,5
	rjmp L361
X205:
	.dbline 692
	.dbline 693
; 	UDR0 = data;
	out 0xc,R16
	.dbline 694
; 	uart_tx_data0++;
	lds R24,_uart_tx_data0
	subi R24,255    ; addi 1
	sts _uart_tx_data0,R24
	.dbline 696
; 	//com_counter0 = 0;
; 	}
L361:
	.dbline -2
L360:
	.dbline 0 ; func end
	ret
	.dbsym r data 16 c
	.dbend
	.dbfunc e UART0_RX_RESET _UART0_RX_RESET fV
	.even
_UART0_RX_RESET::
	.dbline -1
	.dbline 700
; }
; /****************************************************************/
; void UART0_RX_RESET(void)
; {
	.dbline 701
;  UCSR0B &= ~0x10;			//disable RXEN
	cbi 0xa,4
	.dbline 702
;  wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 703
;  UCSR0B |= 0x10;			//enable RXEN
	sbi 0xa,4
	.dbline -2
L363:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e UART0_receive_buffer _UART0_receive_buffer fV
;           data -> R16
	.even
_UART0_receive_buffer::
	.dbline -1
	.dbline 707
; }		
; /*************************************************************/
; void UART0_receive_buffer(unsigned char data)
; {
	.dbline 708
;  if (uart_received0 != 0){
	lds R2,_uart_received0
	tst R2
	breq L365
X206:
	.dbline 708
	.dbline 709
;  	uart_received0--;
	mov R24,R2
	subi R24,1
	sts _uart_received0,R24
	.dbline 710
; 	uart_new_data_sorted0++;
	lds R24,_uart_new_data_sorted0
	subi R24,255    ; addi 1
	sts _uart_new_data_sorted0,R24
	.dbline 711
;  	if (uart_rx_index0 == UART_RECEIVE_BUFFER){
	lds R24,_uart_rx_index0
	cpi R24,64
	brne L367
X207:
	.dbline 711
	.dbline 712
;  	   uart_rx_index0 = 0;
	clr R2
	sts _uart_rx_index0,R2
	.dbline 713
; 	   uart_rx_buffer0[uart_rx_index0] = data;
	ldi R24,<_uart_rx_buffer0
	ldi R25,>_uart_rx_buffer0
	mov R30,R2
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R16
	.dbline 714
; 	   }
	xjmp L368
L367:
	.dbline 715
;  	else{
	.dbline 716
;  	   uart_rx_index0++;
	lds R24,_uart_rx_index0
	subi R24,255    ; addi 1
	sts _uart_rx_index0,R24
	.dbline 717
; 	   uart_rx_buffer0[uart_rx_index0] = data;
	ldi R24,<_uart_rx_buffer0
	ldi R25,>_uart_rx_buffer0
	lds R30,_uart_rx_index0
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R16
	.dbline 718
; 	   }
L368:
	.dbline 719
; 	}
L365:
	.dbline -2
L364:
	.dbline 0 ; func end
	ret
	.dbsym r data 16 c
	.dbend
	.dbfunc e UART0_translate _UART0_translate fV
;         index2 -> R10
;              i -> R20
;    data_buffer -> R16,R17
	.even
_UART0_translate::
	st -y,R10
	st -y,R20
	.dbline -1
	.dbline 724
; }
; 
; /*************************************************************/
; void UART0_translate(unsigned char *data_buffer)
; {
	.dbline 725
;  unsigned char index2=0;
	clr R10
	.dbline 726
;  unsigned char i = 0;
	clr R20
	.dbline 729
;    
;  
;   if ((uart_new_data_sorted0 != 0) && (uart_sort_data0 == NO)){
	lds R2,_uart_new_data_sorted0
	tst R2
	brne X282
	xjmp L370
X282:
X208:
	lds R2,_uart_sort_data0
	tst R2
	breq X283
	xjmp L370
X283:
X209:
	.dbline 729
	.dbline 730
;  	com_counter0 = 0;
	clr R2
	clr R3
	sts _com_counter0+1,R3
	sts _com_counter0,R2
	.dbline 731
; 	uart_new_data_sorted0--;
	lds R24,_uart_new_data_sorted0
	subi R24,1
	sts _uart_new_data_sorted0,R24
	.dbline 732
; 	if ((uart_received_POUND0 == NO) && (*(data_buffer + translate_index0) == POUND)){
	lds R2,_uart_received_POUND0
	tst R2
	brne L372
X210:
	lds R30,_translate_index0
	clr R31
	add R30,R16
	adc R31,R17
	ldd R24,z+0
	cpi R24,35
	brne L372
X211:
	.dbline 732
	.dbline 734
; 		 	//POUND_index = data_buffer + translate_index0;	   // hold index for sorting purposes
; 			uart_received_POUND0 = YES;
	ldi R24,1
	sts _uart_received_POUND0,R24
	.dbline 735
; 			rx_index_temp0 = 0;
	clr R2
	sts _rx_index_temp0,R2
	.dbline 736
; 			if (translate_index0 == UART_RECEIVE_BUFFER)
	lds R24,_translate_index0
	cpi R24,64
	brne L374
X212:
	.dbline 737
; 			   translate_index0 = 0;
	sts _translate_index0,R2
	xjmp L371
L374:
	.dbline 739
; 			else
; 			   translate_index0++;
	lds R24,_translate_index0
	subi R24,255    ; addi 1
	sts _translate_index0,R24
	.dbline 740
; 			}
	xjmp L371
L372:
	.dbline 741
; 	else if ((uart_received_DOLLAR0 == NO) && (uart_received_POUND0 == YES)){
	lds R2,_uart_received_DOLLAR0
	tst R2
	breq X284
	xjmp L376
X284:
X213:
	lds R24,_uart_received_POUND0
	cpi R24,1
	breq X285
	xjmp L376
X285:
X214:
	.dbline 741
	.dbline 742
; 	   if (*(data_buffer + translate_index0) == DOLLAR){
	lds R30,_translate_index0
	clr R31
	add R30,R16
	adc R31,R17
	ldd R24,z+0
	cpi R24,36
	brne L378
X215:
	.dbline 742
	.dbline 744
; 		 	//DOLLAR_index = data_buffer + translate_index0;	   // hold index for sorting purposes
; 			uart_received_DOLLAR0 = YES;
	ldi R24,1
	sts _uart_received_DOLLAR0,R24
	.dbline 745
; 			uart_sort_data0 = YES;		 					   // dollar has been received sort data
	sts _uart_sort_data0,R24
	.dbline 746
; 			if (translate_index0 == UART_RECEIVE_BUFFER)
	lds R24,_translate_index0
	cpi R24,64
	brne L380
X216:
	.dbline 747
; 			   translate_index0 = 0;
	clr R2
	sts _translate_index0,R2
	xjmp L371
L380:
	.dbline 749
; 			else
; 			   translate_index0++;
	lds R24,_translate_index0
	subi R24,255    ; addi 1
	sts _translate_index0,R24
	.dbline 750
; 			}
	xjmp L371
L378:
	.dbline 751
; 		else{
	.dbline 752
; 			rx_buffer[rx_index_temp0] = *(data_buffer + translate_index0);
	lds R30,_translate_index0
	clr R31
	add R30,R16
	adc R31,R17
	ldd R2,z+0
	ldi R24,<_rx_buffer
	ldi R25,>_rx_buffer
	lds R30,_rx_index_temp0
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 753
; 			rx_index_temp0++;
	lds R24,_rx_index_temp0
	subi R24,255    ; addi 1
	sts _rx_index_temp0,R24
	.dbline 754
; 			if (translate_index0 == UART_RECEIVE_BUFFER)
	lds R24,_translate_index0
	cpi R24,64
	brne L382
X217:
	.dbline 755
; 			   translate_index0 = 0;
	clr R2
	sts _translate_index0,R2
	xjmp L371
L382:
	.dbline 757
; 			else
; 			   translate_index0++;
	lds R24,_translate_index0
	subi R24,255    ; addi 1
	sts _translate_index0,R24
	.dbline 758
; 			}
	.dbline 759
;     	}
	xjmp L371
L376:
	.dbline 761
; 	
; 	else{
	.dbline 762
; 		 if (translate_index0 == UART_RECEIVE_BUFFER)
	lds R24,_translate_index0
	cpi R24,64
	brne L384
X218:
	.dbline 763
; 	   	 	translate_index0 = 0;
	clr R2
	sts _translate_index0,R2
	xjmp L371
L384:
	.dbline 765
; 		else
; 	   		translate_index0++;
	lds R24,_translate_index0
	subi R24,255    ; addi 1
	sts _translate_index0,R24
	.dbline 766
; 		}
	.dbline 767
; 	}
	xjmp L371
L370:
	.dbline 769
; 	
; 	else{
	.dbline 770
; 	  if ((uart_received_POUND0 == YES) && (uart_received_DOLLAR0 == YES)){
	lds R24,_uart_received_POUND0
	cpi R24,1
	breq X286
	xjmp L386
X286:
X219:
	lds R24,_uart_received_DOLLAR0
	cpi R24,1
	breq X287
	xjmp L386
X287:
X220:
	.dbline 770
	.dbline 771
; 	   uart_received_POUND0 = NO;
	clr R2
	sts _uart_received_POUND0,R2
	.dbline 772
; 	   uart_received_DOLLAR0 = NO;
	sts _uart_received_DOLLAR0,R2
	.dbline 773
; 	   uart_sort_data0 = NO;
	sts _uart_sort_data0,R2
	.dbline 774
; 	   if ((rx_buffer[0] == chA) && (rx_buffer[2] == chB) && (rx_buffer[4] == chC) && (rx_buffer[7] == chD) && (rx_buffer[9] == chR) && (rx_buffer[11] == chT)){  
	lds R24,_rx_buffer
	cpi R24,65
	breq X288
	xjmp L388
X288:
X221:
	lds R24,_rx_buffer+2
	cpi R24,66
	breq X289
	xjmp L388
X289:
X222:
	lds R24,_rx_buffer+4
	cpi R24,67
	breq X290
	xjmp L388
X290:
X223:
	lds R24,_rx_buffer+7
	cpi R24,68
	breq X291
	xjmp L388
X291:
X224:
	lds R24,_rx_buffer+9
	cpi R24,82
	breq X292
	xjmp L388
X292:
X225:
	lds R24,_rx_buffer+11
	cpi R24,84
	breq X293
	xjmp L388
X293:
X226:
	.dbline 774
	.dbline 775
; 		   	  format1 = rx_buffer[1];
	lds R2,_rx_buffer+1
	sts _format1,R2
	.dbline 776
; 			  configuration1 = rx_buffer[3];
	lds R2,_rx_buffer+3
	sts _configuration1,R2
	.dbline 777
; 			  dialnorm1 = rx_buffer[6];
	lds R2,_rx_buffer+6
	sts _dialnorm1,R2
	.dbline 778
; 			  mixlevel1 = rx_buffer[8];
	lds R2,_rx_buffer+8
	sts _mixlevel1,R2
	.dbline 779
; 			  frame_rate1 = rx_buffer[10];
	lds R2,_rx_buffer+10
	sts _frame_rate1,R2
	.dbline 780
; 			  data_rate1 = rx_buffer[12];
	lds R2,_rx_buffer+12
	sts _data_rate1,R2
	.dbline 781
; 			  mode_select1 = rx_buffer[17];
	lds R2,_rx_buffer+17
	sts _mode_select1,R2
	.dbline 782
; 			  if (rx_buffer[13] == chX){
	lds R24,_rx_buffer+13
	cpi R24,88
	breq X294
	xjmp L402
X294:
X227:
	.dbline 782
	.dbline 783
; 			  	 extended_bitstream_request_rec = rx_buffer[14];
	lds R2,_rx_buffer+14
	sts _extended_bitstream_request_rec,R2
	.dbline 784
; 				 if (extended_bitstream_request_rec == chA)
	mov R24,R2
	cpi R24,65
	brne L406
X228:
	.dbline 785
; 				 	dolbybitstream1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _dolbybitstream1,R2
L406:
	.dbline 786
; 				 if (extended_bitstream_request_rec == chB)
	lds R24,_extended_bitstream_request_rec
	cpi R24,66
	brne L409
X229:
	.dbline 787
; 				 	dolbysurround1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _dolbysurround1,R2
L409:
	.dbline 788
;                  if (extended_bitstream_request_rec == chC)
	lds R24,_extended_bitstream_request_rec
	cpi R24,67
	brne L412
X230:
	.dbline 789
; 				 	centermix1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _centermix1,R2
L412:
	.dbline 790
; 				 if (extended_bitstream_request_rec == chD)
	lds R24,_extended_bitstream_request_rec
	cpi R24,68
	brne L415
X231:
	.dbline 791
; 				 	surroundmix1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _surroundmix1,R2
L415:
	.dbline 792
; 				 if (extended_bitstream_request_rec == chE)
	lds R24,_extended_bitstream_request_rec
	cpi R24,69
	brne L418
X232:
	.dbline 793
; 				 	rfovermodulation1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _rfovermodulation1,R2
L418:
	.dbline 798
; 				 //if (extended_bitstream_request_rec == chF)
; 				 //	begingain1 = rx_buffer[15];
; 				 //if (extended_bitstream_request_rec == chG)
; 				 //	endgain1 = rx_buffer[15];
; 				 if (extended_bitstream_request_rec == chH)
	lds R24,_extended_bitstream_request_rec
	cpi R24,72
	brne L421
X233:
	.dbline 799
; 				 	roomtype1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _roomtype1,R2
L421:
	.dbline 800
; 				 if (extended_bitstream_request_rec == chI)
	lds R24,_extended_bitstream_request_rec
	cpi R24,73
	brne L424
X234:
	.dbline 801
; 				 	samplerate1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _samplerate1,R2
L424:
	.dbline 802
; 				 if (extended_bitstream_request_rec == chJ)
	lds R24,_extended_bitstream_request_rec
	cpi R24,74
	brne L427
X235:
	.dbline 803
; 				 	bitdepth1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _bitdepth1,R2
L427:
	.dbline 804
; 				 if (extended_bitstream_request_rec == chK)
	lds R24,_extended_bitstream_request_rec
	cpi R24,75
	brne L430
X236:
	.dbline 805
; 				 	ltrtsurround1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _ltrtsurround1,R2
L430:
	.dbline 806
;                  if (extended_bitstream_request_rec == chL)
	lds R24,_extended_bitstream_request_rec
	cpi R24,76
	brne L433
X237:
	.dbline 807
; 				 	ltrtcenter1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _ltrtcenter1,R2
L433:
	.dbline 808
; 				 if (extended_bitstream_request_rec == chM)
	lds R24,_extended_bitstream_request_rec
	cpi R24,77
	brne L436
X238:
	.dbline 809
; 				 	stereodownmix1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _stereodownmix1,R2
L436:
	.dbline 810
; 				 if (extended_bitstream_request_rec == chN)
	lds R24,_extended_bitstream_request_rec
	cpi R24,78
	brne L439
X239:
	.dbline 811
; 				 	lorocenter1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _lorocenter1,R2
L439:
	.dbline 812
; 				 if (extended_bitstream_request_rec == chO)
	lds R24,_extended_bitstream_request_rec
	cpi R24,79
	brne L442
X240:
	.dbline 813
; 				 	lorosurround1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _lorosurround1,R2
L442:
	.dbline 814
; 				 if (extended_bitstream_request_rec == chP)
	lds R24,_extended_bitstream_request_rec
	cpi R24,80
	brne L445
X241:
	.dbline 815
; 				 	dolbysurroundex1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _dolbysurroundex1,R2
L445:
	.dbline 816
; 				 if (extended_bitstream_request_rec == chQ)
	lds R24,_extended_bitstream_request_rec
	cpi R24,81
	brne L448
X242:
	.dbline 817
; 				 	dolbyheadphone1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _dolbyheadphone1,R2
L448:
	.dbline 818
; 				 if (extended_bitstream_request_rec == chR)
	lds R24,_extended_bitstream_request_rec
	cpi R24,82
	brne L451
X243:
	.dbline 819
; 				 	adconverter1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _adconverter1,R2
L451:
	.dbline 820
; 				 if (extended_bitstream_request_rec == chS)
	lds R24,_extended_bitstream_request_rec
	cpi R24,83
	brne L454
X244:
	.dbline 821
; 				 	dynamicrange1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _dynamicrange1,R2
L454:
	.dbline 822
; 				 if (extended_bitstream_request_rec == chT)
	lds R24,_extended_bitstream_request_rec
	cpi R24,84
	brne L457
X245:
	.dbline 823
; 				 	compression1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _compression1,R2
L457:
	.dbline 824
; 				 if (extended_bitstream_request_rec == chU)
	lds R24,_extended_bitstream_request_rec
	cpi R24,85
	brne L460
X246:
	.dbline 825
; 				 	originalbitstream1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _originalbitstream1,R2
L460:
	.dbline 826
;                  if (extended_bitstream_request_rec == chV)
	lds R24,_extended_bitstream_request_rec
	cpi R24,86
	brne L463
X247:
	.dbline 827
; 				 	copyright1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _copyright1,R2
L463:
	.dbline 828
; 				 if (extended_bitstream_request_rec == chW)
	lds R24,_extended_bitstream_request_rec
	cpi R24,87
	brne L466
X248:
	.dbline 829
; 				 	dchighpass1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _dchighpass1,R2
L466:
	.dbline 830
; 				 if (extended_bitstream_request_rec == chX)
	lds R24,_extended_bitstream_request_rec
	cpi R24,88
	brne L469
X249:
	.dbline 831
; 				 	bandwidthlowpass1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _bandwidthlowpass1,R2
L469:
	.dbline 832
; 				 if (extended_bitstream_request_rec == chY)
	lds R24,_extended_bitstream_request_rec
	cpi R24,89
	brne L472
X250:
	.dbline 833
; 				 	lfelowpass1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _lfelowpass1,R2
L472:
	.dbline 834
; 				 if (extended_bitstream_request_rec == chZ)
	lds R24,_extended_bitstream_request_rec
	cpi R24,90
	brne L475
X251:
	.dbline 835
; 				 	surround3dbattn1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _surround3dbattn1,R2
L475:
	.dbline 836
; 				 if (extended_bitstream_request_rec == chF)
	lds R24,_extended_bitstream_request_rec
	cpi R24,70
	brne L478
X252:
	.dbline 837
; 				 	surround90phase1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _surround90phase1,R2
L478:
	.dbline 840
; 				 			
; 				 //refresh = YES;
; 				 }
L402:
	.dbline 841
; 			  if (mode_select1 != mode){
	lds R2,_mode
	lds R3,_mode_select1
	cp R3,R2
	breq L481
X253:
	.dbline 841
	.dbline 842
; 			  	 uart_byte0 = SETUP_COM;
	ldi R24,5
	sts _uart_byte0,R24
	.dbline 843
; 				 }
L481:
	.dbline 844
; 			  if (format1 != format){
	lds R2,_format
	lds R3,_format1
	cp R3,R2
	breq L483
X254:
	.dbline 844
	.dbline 845
; 			  	 format = format1;
	mov R2,R3
	sts _format,R2
	.dbline 846
; 				 refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 847
; 				 }
L483:
	.dbline 848
; 			  if ((command3 == rx_buffer[5]) && (dialnorm1 != dialnorm)){ // command3 is the program number
	lds R2,_rx_buffer+5
	lds R3,_command3
	cp R3,R2
	brne L485
X255:
	lds R2,_dialnorm
	lds R3,_dialnorm1
	cp R3,R2
	breq L485
X256:
	.dbline 848
	.dbline 849
; 			  	 dialnorm = dialnorm1;
	mov R2,R3
	sts _dialnorm,R2
	.dbline 850
; 				 refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 851
; 			  	 }
L485:
	.dbline 852
; 			  if (configuration1 != configuration){
	lds R2,_configuration
	lds R3,_configuration1
	cp R3,R2
	breq L488
X257:
	.dbline 852
	.dbline 853
; 			  	 configuration = configuration1;
	mov R2,R3
	sts _configuration,R2
	.dbline 854
; 				 refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 855
; 			  	 }
L488:
	.dbline 856
; 			  if (mixlevel1 != mixlevel){
	lds R2,_mixlevel
	lds R3,_mixlevel1
	cp R3,R2
	breq L490
X258:
	.dbline 856
	.dbline 857
; 			  	 mixlevel = mixlevel1;
	mov R2,R3
	sts _mixlevel,R2
	.dbline 858
; 				 refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 859
; 			  	 }
L490:
	.dbline 860
; 			  if (frame_rate1 != frame_rate){
	lds R2,_frame_rate
	lds R3,_frame_rate1
	cp R3,R2
	breq L492
X259:
	.dbline 860
	.dbline 861
; 			  	 frame_rate = frame_rate1;
	mov R2,R3
	sts _frame_rate,R2
	.dbline 862
; 				 refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 863
; 			  	 }
L492:
	.dbline 864
; 			  if (data_rate1 != data_rate){
	lds R2,_data_rate
	lds R3,_data_rate1
	cp R3,R2
	breq L494
X260:
	.dbline 864
	.dbline 865
; 			  	 data_rate = data_rate1;
	mov R2,R3
	sts _data_rate,R2
	.dbline 866
; 				 refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 867
; 			  	 }
L494:
	.dbline 868
; 			  if (dolbybitstream1 != dolbybitstream){
	lds R2,_dolbybitstream
	lds R3,_dolbybitstream1
	cp R3,R2
	breq L496
X261:
	.dbline 868
	.dbline 869
; 			  	 dolbybitstream = dolbybitstream1;
	mov R2,R3
	sts _dolbybitstream,R2
	.dbline 870
; 				 refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 871
; 				 }
L496:
	.dbline 872
; 			  if (dolbysurround1 != dolbysurround){
	lds R2,_dolbysurround
	lds R3,_dolbysurround1
	cp R3,R2
	breq L498
X262:
	.dbline 872
	.dbline 873
; 			  	 dolbysurround = dolbysurround1;
	mov R2,R3
	sts _dolbysurround,R2
	.dbline 874
; 				 refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 875
; 				 }
L498:
	.dbline 876
; 			  if (centermix1 != centermix){
	lds R2,_centermix
	lds R3,_centermix1
	cp R3,R2
	breq L500
X263:
	.dbline 876
	.dbline 877
; 			  	 centermix = centermix1;
	mov R2,R3
	sts _centermix,R2
	.dbline 878
; 				 refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 879
; 				 }
L500:
	.dbline 880
; 			  if (surroundmix1 != surroundmix){
	lds R2,_surroundmix
	lds R3,_surroundmix1
	cp R3,R2
	breq L502
X264:
	.dbline 880
	.dbline 881
; 			  	 surroundmix = surroundmix1;
	mov R2,R3
	sts _surroundmix,R2
	.dbline 882
; 				 refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 883
; 				 }
L502:
	.dbline 884
; 			  if (rfovermodulation1 != rfovermodulation){
	lds R2,_rfovermodulation
	lds R3,_rfovermodulation1
	cp R3,R2
	breq L504
X265:
	.dbline 884
	.dbline 885
; 			  	 rfovermodulation = rfovermodulation1;
	mov R2,R3
	sts _rfovermodulation,R2
	.dbline 886
; 				 refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 887
; 				 }
L504:
	.dbline 888
; 			  if (begingain1 != begingain){
	lds R2,_begingain
	lds R3,_begingain1
	cp R3,R2
	breq L506
X266:
	.dbline 888
	.dbline 889
; 			  	 begingain = begingain1;
	mov R2,R3
	sts _begingain,R2
	.dbline 890
; 				 refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 891
; 				 }
L506:
	.dbline 892
; 			  if (endgain1 != endgain){
	lds R2,_endgain
	lds R3,_endgain1
	cp R3,R2
	breq L508
X267:
	.dbline 892
	.dbline 893
; 			  	 endgain = endgain1;
	mov R2,R3
	sts _endgain,R2
	.dbline 894
; 				 refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 895
; 				 }
L508:
	.dbline 896
; 			  if (roomtype1 != roomtype){
	lds R2,_roomtype
	lds R3,_roomtype1
	cp R3,R2
	breq L510
X268:
	.dbline 896
	.dbline 897
; 			  	 roomtype = roomtype1;
	mov R2,R3
	sts _roomtype,R2
	.dbline 898
; 				 refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 899
; 				 }
L510:
	.dbline 900
;               if (samplerate1 != samplerate){
	lds R2,_samplerate
	lds R3,_samplerate1
	cp R3,R2
	breq L512
X269:
	.dbline 900
	.dbline 901
; 			  	 samplerate = samplerate1;
	mov R2,R3
	sts _samplerate,R2
	.dbline 902
; 				 refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 903
; 				 }
L512:
	.dbline 905
; 			  
; 			  if (bitdepth1 != bitdepth){
	lds R2,_bitdepth
	lds R3,_bitdepth1
	cp R3,R2
	breq L514
X270:
	.dbline 905
	.dbline 906
; 			  	 bitdepth = bitdepth1;
	mov R2,R3
	sts _bitdepth,R2
	.dbline 907
; 				 refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 908
; 				 }	 	
L514:
	.dbline 910
; 			  
; 			  if (copyright1 != copyright){
	lds R2,_copyright
	lds R3,_copyright1
	cp R3,R2
	breq L516
X271:
	.dbline 910
	.dbline 911
; 			  	 copyright = copyright1;
	mov R2,R3
	sts _copyright,R2
	.dbline 912
; 				 refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 913
; 				 }
L516:
	.dbline 915
; 				
; 			  if (originalbitstream1 != originalbitstream){
	lds R2,_originalbitstream
	lds R3,_originalbitstream1
	cp R3,R2
	breq L521
X272:
	.dbline 915
	.dbline 916
; 			  	 originalbitstream = originalbitstream1;
	mov R2,R3
	sts _originalbitstream,R2
	.dbline 917
; 				 refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 918
; 				 }
	xjmp L521
L520:
	.dbline 920
; 				 	 			 
; 			  while (i < RX_BUFFER){
	.dbline 921
; 			 	   rx_buffer[i] = 0;
	ldi R24,<_rx_buffer
	ldi R25,>_rx_buffer
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 922
; 				   i++;
	inc R20
	.dbline 923
; 				   }
L521:
	.dbline 920
	cpi R20,19
	brlo L520
X273:
	.dbline 924
; 			  }
	xjmp L387
L388:
	.dbline 926
; 	   
; 	   else if ((rx_buffer[0] == chA) && (rx_buffer[2] == chB) && (rx_buffer[4] == chI)){  
	lds R24,_rx_buffer
	cpi R24,65
	breq X295
	xjmp L523
X295:
X274:
	lds R24,_rx_buffer+2
	cpi R24,66
	brne L523
X275:
	lds R24,_rx_buffer+4
	cpi R24,73
	brne L523
X276:
	.dbline 926
	.dbline 927
; 		   	  format1 = rx_buffer[1];
	lds R2,_rx_buffer+1
	sts _format1,R2
	.dbline 928
; 			  configuration1 = rx_buffer[3];
	lds R2,_rx_buffer+3
	sts _configuration1,R2
	.dbline 929
; 			  reference_lock = rx_buffer[5] - 0x30;
	lds R24,_rx_buffer+5
	subi R24,48
	sts _reference_lock,R24
	.dbline 930
; 			  if (format1 != format){
	lds R2,_format
	lds R3,_format1
	cp R3,R2
	breq L530
X277:
	.dbline 930
	.dbline 931
; 			  	 format = format1;
	mov R2,R3
	sts _format,R2
	.dbline 932
; 				 refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 933
; 				 }
L530:
	.dbline 934
; 			  if (configuration1 != configuration){
	lds R2,_configuration
	lds R3,_configuration1
	cp R3,R2
	breq L535
X278:
	.dbline 934
	.dbline 935
; 			  	 configuration = configuration1;
	mov R2,R3
	sts _configuration,R2
	.dbline 936
; 				 refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 937
; 			  	 }
	xjmp L535
L534:
	.dbline 939
; 			  
; 			  while (i < RX_BUFFER){
	.dbline 940
; 			 	   rx_buffer[i] = 0;
	ldi R24,<_rx_buffer
	ldi R25,>_rx_buffer
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 941
; 				   i++;
	inc R20
	.dbline 942
; 				   }
L535:
	.dbline 939
	cpi R20,19
	brlo L534
X279:
	.dbline 943
; 			  }
	xjmp L387
L523:
	.dbline 963
; 			  
; 	   /*else if ((rx_buffer[0] == chA) && (rx_buffer[2] == chB) && (rx_buffer[4] == chC)){  
; 		   	  format1 = rx_buffer[1];
; 			  configuration1 = rx_buffer[3];
; 			  dialnorm1 = rx_buffer[6];
; 			  if (format1 != format){
; 			  	 format = format1;
; 				 refresh = YES;
; 				 }
; 			  if ((command3 == rx_buffer[5]) && (dialnorm1 != dialnorm)){ // command3 is the program number
; 			  	 dialnorm = dialnorm1;
; 				 refresh = YES;
; 			  	 }
; 			  if (configuration1 != configuration){
; 			  	 configuration = configuration1;
; 				 refresh = YES;
; 			  	 }
; 			  }*/
; 	    
; 		else{
	.dbline 964
; 			 uart_received_POUND0 = NO;
	clr R2
	sts _uart_received_POUND0,R2
	.dbline 965
; 	   		 uart_received_DOLLAR0 = NO;
	sts _uart_received_DOLLAR0,R2
	.dbline 966
; 	   		 uart_sort_data0 = NO;
	sts _uart_sort_data0,R2
	.dbline 967
; 			 rx_index_temp0 = 0;
	sts _rx_index_temp0,R2
	xjmp L538
L537:
	.dbline 968
; 	    	 while (i < RX_BUFFER){
	.dbline 969
; 			 	   rx_buffer[i] = 0;
	ldi R24,<_rx_buffer
	ldi R25,>_rx_buffer
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 970
; 				   i++;
	inc R20
	.dbline 971
; 				   }
L538:
	.dbline 968
	cpi R20,19
	brlo L537
X280:
	.dbline 972
; 			 }
	.dbline 973
; 		}
	xjmp L387
L386:
	.dbline 975
; 		
; 	  else if (uart_received_POUND0 != YES){
	lds R24,_uart_received_POUND0
	cpi R24,1
	breq L540
X281:
	.dbline 975
	.dbline 976
; 	   uart_received_POUND0 = NO;
	clr R2
	sts _uart_received_POUND0,R2
	.dbline 977
; 	   uart_received_DOLLAR0 = NO;
	sts _uart_received_DOLLAR0,R2
	.dbline 978
; 	   uart_sort_data0 = NO;
	sts _uart_sort_data0,R2
	.dbline 979
; 	   rx_index_temp0 = 0;
	sts _rx_index_temp0,R2
	.dbline 980
; 	   }
L540:
L387:
	.dbline 981
; 	}
L371:
	.dbline -2
L369:
	.dbline 0 ; func end
	ld R20,y+
	ld R10,y+
	ret
	.dbsym r index2 10 c
	.dbsym r i 20 c
	.dbsym r data_buffer 16 pc
	.dbend
	.dbfunc e UART0_com_check _UART0_com_check fV
	.even
_UART0_com_check::
	.dbline -1
	.dbline 985
; }
; /***************************************************************/
; void UART0_com_check(void)
; {
	.dbline 986
;  	if (com_counter0 != Communication_Counter)
	lds R24,_com_counter0
	lds R25,_com_counter0+1
	cpi R24,112
	ldi R30,23
	cpc R25,R30
	breq L543
X296:
	.dbline 987
; 	   com_counter0++;
	adiw R24,1
	sts _com_counter0+1,R25
	sts _com_counter0,R24
	xjmp L544
L543:
	.dbline 988
; 	else{
	.dbline 989
; 	   com_counter0 = 0;	   //start the com counter
	clr R2
	clr R3
	sts _com_counter0+1,R3
	sts _com_counter0,R2
	.dbline 990
; 	   information_refresh = YES;
	ldi R24,1
	sts _information_refresh,R24
	.dbline 993
; 	   //uart_tx_data0 = 0;
; 	   //uart_received_DOLLAR0 = YES;
; 	   SIEMENS8_lcd_display(no_com0);
	ldi R16,<_no_com0
	ldi R17,>_no_com0
	xcall _SIEMENS8_lcd_display
	.dbline 994
; 	   }
L544:
	.dbline -2
L542:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e UART1_transmit_counter _UART1_transmit_counter fV
	.even
_UART1_transmit_counter::
	.dbline -1
	.dbline 999
; } 
; 
; /***************************************************************/
; void UART1_transmit_counter(void)
; {
	.dbline 1000
;  if (data_available1 == YES){
	lds R24,_data_available1
	cpi R24,1
	breq X306
	xjmp L546
X306:
X297:
	.dbline 1000
	.dbline 1001
;  	if (transmit_counter1 != Transmit_Counter)
	lds R24,_transmit_counter1
	lds R25,_transmit_counter1+1
	cpi R24,25
	ldi R30,0
	cpc R25,R30
	breq L548
X298:
	.dbline 1002
; 	   transmit_counter1++;
	adiw R24,1
	sts _transmit_counter1+1,R25
	sts _transmit_counter1,R24
	xjmp L549
L548:
	.dbline 1003
; 	else{
	.dbline 1004
; 	   transmit_counter1 = 0;	   //start the transmit counter
	clr R2
	clr R3
	sts _transmit_counter1+1,R3
	sts _transmit_counter1,R2
	.dbline 1005
; 	   com_counter1 = 0;
	sts _com_counter1+1,R3
	sts _com_counter1,R2
	.dbline 1006
; 	   if (uart_byte1 == 0){
	lds R2,_uart_byte1
	tst R2
	brne L550
X299:
	.dbline 1006
	.dbline 1008
; 	   	  //PORTD |= 0x10; 	   	   // turn on transmit mode
; 	   	  UART1_transmit(sdi_data_out1);
	lds R16,_sdi_data_out1
	xcall _UART1_transmit
	.dbline 1009
; 		  uart_byte1 = 1;
	ldi R24,1
	sts _uart_byte1,R24
	.dbline 1010
; 		  }
	xjmp L551
L550:
	.dbline 1012
; 	   
; 	   else if (uart_byte1 == 1){
	lds R24,_uart_byte1
	cpi R24,1
	brne L552
X300:
	.dbline 1012
	.dbline 1013
; 	   	  if (sdi_check == 0)
	lds R2,_sdi_check
	tst R2
	brne L554
X301:
	.dbline 1014
; 		  	 UART1_transmit(SDI_BOARD_AVAILABLE);
	ldi R16,8
	xcall _UART1_transmit
	xjmp L555
L554:
	.dbline 1016
; 		  else
; 		  	 UART1_transmit(sdi_data_out2);
	lds R16,_sdi_data_out2
	xcall _UART1_transmit
L555:
	.dbline 1023
; 		  
; 		  //while ((UCSR1A & 0x20) == 0)	  // UDRE0 is bit 5, buffer is empty?
; 		  //		;
; 		  
; 		  //wait_ms(15);
; 		  //PORTD &= ~0x10; 	   	   // turn off transmit mode
; 	      uart_byte1 = 0;
	clr R2
	sts _uart_byte1,R2
	.dbline 1024
; 		  data_available1 = NO;
	sts _data_available1,R2
	.dbline 1026
; 		  
; 		  if (sdi_check == 0){
	lds R2,_sdi_check
	tst R2
	brne L556
X302:
	.dbline 1026
	.dbline 1027
; 		  	 sdi_check_counter++;
	lds R24,_sdi_check_counter
	subi R24,255    ; addi 1
	sts _sdi_check_counter,R24
	.dbline 1028
; 		  	 if (sdi_check_counter == 10){
	cpi R24,10
	brne L558
X303:
	.dbline 1028
	.dbline 1029
; 			 	sdi_check = 1;
	ldi R24,1
	sts _sdi_check,R24
	.dbline 1030
; 				if (analog_available == YES)
	lds R24,_analog_available
	cpi R24,1
	brne L560
X304:
	.dbline 1031
; 				   audio_source_max = ANALOG;
	ldi R24,3
	sts _audio_source_max,R24
	xjmp L561
L560:
	.dbline 1033
; 				else
; 					audio_source_max = AES110;
	ldi R24,2
	sts _audio_source_max,R24
L561:
	.dbline 1034
; 				uart_byte1 = 3;
	ldi R24,3
	sts _uart_byte1,R24
	.dbline 1035
; 				sdi_available = NO;
	clr R2
	sts _sdi_available,R2
	.dbline 1036
; 				if (source > AES110)
	ldi R24,2
	lds R2,_source
	cp R24,R2
	brsh L562
X305:
	.dbline 1037
; 				   source = AES75;
	ldi R24,1
	sts _source,R24
L562:
	.dbline 1038
; 				}	
L558:
	.dbline 1039
; 		  	 }
L556:
	.dbline 1040
; 		  }
L552:
L551:
	.dbline 1042
; 
; 		}
L549:
	.dbline 1043
; 	}
L546:
	.dbline -2
L545:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e UART1_receive _UART1_receive fc
;          dummy -> R12
;              i -> R10
	.even
_UART1_receive::
	st -y,R10
	st -y,R12
	.dbline -1
	.dbline 1047
; }
; /****************************************************************/
; unsigned char UART1_receive(void)
; {
	.dbline 1052
;  unsigned char i;
;  unsigned char dummy;
;  
; 	/* wait for data to be recieved */
; 	if ((UCSR1A & 0x80) != 0){	//RXC0 is bit 7
	lds R2,155
	sbrs R2,7
	rjmp L565
X307:
	.dbline 1052
	.dbline 1054
; 		/* get and return received data from buffer */
; 		if ((UCSR1A & 0x1C) == 0){ //Checking for Parity, Framing and Buffer Errors
	lds R24,155
	andi R24,28
	brne L567
X308:
	.dbline 1054
	.dbline 1055
; 		   i = UDR1;
	lds R10,156
	.dbline 1056
; 		   uart_received1++;
	lds R24,_uart_received1
	subi R24,255    ; addi 1
	sts _uart_received1,R24
	.dbline 1058
; 		   //SIEMENS8_lcd_display(com_good);
; 		   com_counter1 = 0;
	clr R2
	clr R3
	sts _com_counter1+1,R3
	sts _com_counter1,R2
	.dbline 1059
; 		   }
	xjmp L568
L567:
	.dbline 1060
; 		else{
	.dbline 1061
; 			dummy = UDR1;
	lds R12,156
	.dbline 1063
; 			//SIEMENS8_lcd_display(error);
; 			UART1_RX_RESET();			//restart UART0 receiver
	xcall _UART1_RX_RESET
	.dbline 1064
; 			}
L568:
	.dbline 1065
; 	}
L565:
	.dbline 1066
;  return i;
	mov R16,R10
	.dbline -2
L564:
	.dbline 0 ; func end
	ld R12,y+
	ld R10,y+
	ret
	.dbsym r dummy 12 c
	.dbsym r i 10 c
	.dbend
	.dbfunc e UART1_transmit _UART1_transmit fV
;           data -> R16
	.even
_UART1_transmit::
	.dbline -1
	.dbline 1070
; }
; /****************************************************************/
; void UART1_transmit(unsigned char data)
; {
	.dbline 1071
;  if ((UCSR1A & 0x20) != 0){	  // UDRE0 is bit 5, buffer is empty?
	lds R2,155
	sbrs R2,5
	rjmp L570
X309:
	.dbline 1071
	.dbline 1072
; 	UDR1 = data;
	sts 156,R16
	.dbline 1074
; 	//uart_tx_data1++;
; 	}
L570:
	.dbline -2
L569:
	.dbline 0 ; func end
	ret
	.dbsym r data 16 c
	.dbend
	.dbfunc e UART1_RX_RESET _UART1_RX_RESET fV
	.even
_UART1_RX_RESET::
	.dbline -1
	.dbline 1078
; }
; /****************************************************************/
; void UART1_RX_RESET(void)
; {
	.dbline 1079
;  UCSR1B &= ~0x10;			//disable RXEN
	lds R24,154
	andi R24,239
	sts 154,R24
	.dbline 1080
;  wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 1081
;  UCSR1B |= 0x10;			//enable RXEN
	lds R24,154
	ori R24,16
	sts 154,R24
	.dbline -2
L572:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e UART1_translate _UART1_translate fV
;          data1 -> R16
	.even
_UART1_translate::
	st -y,R20
	.dbline -1
	.dbline 1085
; }		
; /*************************************************************/
; void UART1_translate(unsigned char data1)
; {
	.dbline 1086
;  if ((data_available1 == NO) && (sdi_check == 0)){
	lds R2,_data_available1
	tst R2
	brne L574
X310:
	lds R2,_sdi_check
	tst R2
	brne L574
X311:
	.dbline 1086
	.dbline 1087
;   	if (uart_received1 != 0){
	lds R2,_uart_received1
	tst R2
	brne X510
	xjmp L575
X510:
X312:
	.dbline 1087
	.dbline 1088
;  	   data_available1 = YES;
	ldi R24,1
	sts _data_available1,R24
	.dbline 1089
; 	   uart_received1 = 0;
	clr R2
	sts _uart_received1,R2
	.dbline 1091
; 
;    	   if ((data1 & 0xE0) != 0){
	mov R24,R16
	andi R24,224
	brne X511
	xjmp L575
X511:
X313:
	.dbline 1091
	.dbline 1092
; 		 sdi_check = 1;	 // sdi board is available
	ldi R24,1
	sts _sdi_check,R24
	.dbline 1094
; //Ali-Rem  		 audio_source_max = SDI34;
;  		 audio_source_max = SDI78; //Ali-Add
	ldi R24,7
	sts _audio_source_max,R24
	.dbline 1095
; 		 sdi_available = YES;
	ldi R24,1
	sts _sdi_available,R24
	.dbline 1096
; 		 }
	.dbline 1097
; 	   }
	.dbline 1098
;     }
	xjmp L575
L574:
	.dbline 1100
;  
;   else if (uart_received1 != 0){
	lds R2,_uart_received1
	tst R2
	brne X512
	xjmp L580
X512:
X314:
	.dbline 1100
	.dbline 1101
;       data_available1 = YES;
	ldi R24,1
	sts _data_available1,R24
	.dbline 1102
; 	  uart_received1 = 0;
	clr R2
	sts _uart_received1,R2
	.dbline 1104
; 	  
; 	  if ((data1 & BIT6) == 0){
	sbrc R16,6
	rjmp L582
X315:
	.dbline 1104
	.dbline 1105
; 	   	 if (HD_SD == SD)
	lds R24,_HD_SD
	cpi R24,1
	brne L584
X316:
	.dbline 1106
; 		 	refresh = YES;
	ldi R24,1
	sts _refresh,R24
L584:
	.dbline 1107
; 		 HD_SD = HD;
	clr R2
	sts _HD_SD,R2
	.dbline 1108
; 		 }
	xjmp L583
L582:
	.dbline 1109
; 	  else{
	.dbline 1110
; 	   	 if (HD_SD == HD)
	lds R2,_HD_SD
	tst R2
	brne L586
X317:
	.dbline 1111
; 		 	refresh = YES;
	ldi R24,1
	sts _refresh,R24
L586:
	.dbline 1112
; 		 HD_SD = SD;
	ldi R24,1
	sts _HD_SD,R24
	.dbline 1113
; 		 }
L583:
	.dbline 1115
; 	   
; 	  if ((data1 & SDI_CARRIER_MASK) == 0){
	sbrc R16,1
	rjmp L588
X318:
	.dbline 1115
	.dbline 1116
; 	   	 if (sdi_carrier_lock == NO)
	lds R2,_sdi_carrier_lock
	tst R2
	brne L590
X319:
	.dbline 1117
; 		 	refresh = YES;
	ldi R24,1
	sts _refresh,R24
L590:
	.dbline 1118
; 		 sdi_carrier_lock = YES;
	ldi R24,1
	sts _sdi_carrier_lock,R24
	.dbline 1119
; 		 }
	xjmp L589
L588:
	.dbline 1120
; 	  else{
	.dbline 1121
; 	   	 if (sdi_carrier_lock == YES)
	lds R24,_sdi_carrier_lock
	cpi R24,1
	brne L592
X320:
	.dbline 1122
; 		 	refresh = YES;
	ldi R24,1
	sts _refresh,R24
L592:
	.dbline 1123
; 		 sdi_carrier_lock = NO;
	clr R2
	sts _sdi_carrier_lock,R2
	.dbline 1124
; 		 }
L589:
	.dbline 1126
; 	   
; 	  if ((data1 & SDI_AUDIO_MASK) == 0){
	sbrc R16,0
	rjmp L594
X321:
	.dbline 1126
	.dbline 1127
; 	  	 if (sdi_audio_lock == NO)
	lds R2,_sdi_audio_lock
	tst R2
	brne L596
X322:
	.dbline 1128
; 		 	refresh = YES;
	ldi R24,1
	sts _refresh,R24
L596:
	.dbline 1129
; 	   	 sdi_audio_lock = YES;
	ldi R24,1
	sts _sdi_audio_lock,R24
	.dbline 1130
; 		 }
	xjmp L581
L594:
	.dbline 1131
; 	  else{
	.dbline 1132
; 	   	 if (sdi_audio_lock == YES)
	lds R24,_sdi_audio_lock
	cpi R24,1
	brne L598
X323:
	.dbline 1133
; 		 	refresh = YES;
	ldi R24,1
	sts _refresh,R24
L598:
	.dbline 1134
; 		 sdi_audio_lock = NO;
	clr R2
	sts _sdi_audio_lock,R2
	.dbline 1135
; 	   	 }
	.dbline 1136
;    	  }
	xjmp L581
L580:
	.dbline 1138
; 
;  else{
	.dbline 1139
;  	sdi_data_out2 = 0x70; 
	ldi R24,112
	sts _sdi_data_out2,R24
	.dbline 1140
; 	if (sdi_check != 0){
	lds R2,_sdi_check
	tst R2
	brne X513
	xjmp L600
X513:
X324:
	.dbline 1140
	.dbline 1141
;        if (mode == MODE2){
	lds R24,_mode
	cpi R24,2
	breq X514
	xjmp L602
X514:
X325:
	.dbline 1141
	.dbline 1142
; 	      if ((source == SDI12) && (input_number == NO1))
	lds R24,_source
	cpi R24,4
	brne L604
X326:
	lds R24,_input_number
	cpi R24,49
	brne L604
X327:
	.dbline 1143
; 	   	  	 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	ldi R24,240
	sts _sdi_data_out1,R24
	xjmp L601
L604:
	.dbline 1144
; 	      else if ((source == SDI12) && (input_number == NO2))
	lds R24,_source
	cpi R24,4
	brne L606
X328:
	lds R24,_input_number
	cpi R24,50
	brne L606
X329:
	.dbline 1145
; 	   	  	 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	ldi R24,240
	sts _sdi_data_out1,R24
	xjmp L601
L606:
	.dbline 1146
; 	   	  else if ((source == SDI12) && (input_number == NO3))
	lds R24,_source
	cpi R24,4
	brne L608
X330:
	lds R24,_input_number
	cpi R24,51
	brne L608
X331:
	.dbline 1148
; 	   	  	 //sdi_data_out1 = 0xF0 | SDI_SOURCE3;
; 	   	  	 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	ldi R24,240
	sts _sdi_data_out1,R24
	xjmp L601
L608:
	.dbline 1150
; 			 
; 	   	  else if ((source == SDI12) && (input_number == NO4))
	lds R24,_source
	cpi R24,4
	brne L610
X332:
	lds R24,_input_number
	cpi R24,52
	brne L610
X333:
	.dbline 1152
; 	   	     //sdi_data_out1 = 0xF0 | SDI_SOURCE3;
; 	   	  	 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	ldi R24,240
	sts _sdi_data_out1,R24
	xjmp L601
L610:
	.dbline 1155
; 			 
; 	   
; 	   	  else if ((source == SDI34) && (input_number == NO1))
	lds R24,_source
	cpi R24,5
	brne L612
X334:
	lds R24,_input_number
	cpi R24,49
	brne L612
X335:
	.dbline 1156
; 	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	ldi R24,244
	sts _sdi_data_out1,R24
	xjmp L601
L612:
	.dbline 1157
; 	   	  else if ((source == SDI34) && (input_number == NO2))
	lds R24,_source
	cpi R24,5
	brne L614
X336:
	lds R24,_input_number
	cpi R24,50
	brne L614
X337:
	.dbline 1158
; 	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	ldi R24,244
	sts _sdi_data_out1,R24
	xjmp L601
L614:
	.dbline 1159
; 	   	  else if ((source == SDI34) && (input_number == NO3))
	lds R24,_source
	cpi R24,5
	brne L616
X338:
	lds R24,_input_number
	cpi R24,51
	brne L616
X339:
	.dbline 1161
; 	   	     //sdi_data_out1 = 0xF0 | SDI_SOURCE7;
; 	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	ldi R24,244
	sts _sdi_data_out1,R24
	xjmp L601
L616:
	.dbline 1163
; 			 
; 	   	  else if ((source == SDI34) && (input_number == NO4))
	lds R24,_source
	cpi R24,5
	brne L618
X340:
	lds R24,_input_number
	cpi R24,52
	brne L618
X341:
	.dbline 1165
; 	   	     //sdi_data_out1 = 0xF0 | SDI_SOURCE7;
; 	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	ldi R24,244
	sts _sdi_data_out1,R24
	xjmp L601
L618:
	.dbline 1167
; //Ali-Add Start			 
; 	   	  else if ((source == SDI56) && (input_number == NO1))
	lds R24,_source
	cpi R24,6
	brne L620
X342:
	lds R24,_input_number
	cpi R24,49
	brne L620
X343:
	.dbline 1168
; 	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	ldi R24,241
	sts _sdi_data_out1,R24
	xjmp L601
L620:
	.dbline 1169
; 	   	  else if ((source == SDI56) && (input_number == NO2))
	lds R24,_source
	cpi R24,6
	brne L622
X344:
	lds R24,_input_number
	cpi R24,50
	brne L622
X345:
	.dbline 1170
; 	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	ldi R24,241
	sts _sdi_data_out1,R24
	xjmp L601
L622:
	.dbline 1171
; 	   	  else if ((source == SDI56) && (input_number == NO3))
	lds R24,_source
	cpi R24,6
	brne L624
X346:
	lds R24,_input_number
	cpi R24,51
	brne L624
X347:
	.dbline 1172
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	ldi R24,241
	sts _sdi_data_out1,R24
	xjmp L601
L624:
	.dbline 1173
; 	   	  else if ((source == SDI56) && (input_number == NO4))
	lds R24,_source
	cpi R24,6
	brne L626
X348:
	lds R24,_input_number
	cpi R24,52
	brne L626
X349:
	.dbline 1174
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	ldi R24,241
	sts _sdi_data_out1,R24
	xjmp L601
L626:
	.dbline 1176
; 
; 	   	  else if ((source == SDI78) && (input_number == NO1))
	lds R24,_source
	cpi R24,7
	brne L628
X350:
	lds R24,_input_number
	cpi R24,49
	brne L628
X351:
	.dbline 1177
; 	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	ldi R24,245
	sts _sdi_data_out1,R24
	xjmp L601
L628:
	.dbline 1178
; 	   	  else if ((source == SDI78) && (input_number == NO2))
	lds R24,_source
	cpi R24,7
	brne L630
X352:
	lds R24,_input_number
	cpi R24,50
	brne L630
X353:
	.dbline 1179
; 	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	ldi R24,245
	sts _sdi_data_out1,R24
	xjmp L601
L630:
	.dbline 1180
; 	   	  else if ((source == SDI78) && (input_number == NO3))
	lds R24,_source
	cpi R24,7
	brne L632
X354:
	lds R24,_input_number
	cpi R24,51
	brne L632
X355:
	.dbline 1181
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	ldi R24,245
	sts _sdi_data_out1,R24
	xjmp L601
L632:
	.dbline 1182
; 	   	  else if ((source == SDI78) && (input_number == NO4))
	lds R24,_source
	cpi R24,7
	breq X515
	xjmp L601
X515:
X356:
	lds R24,_input_number
	cpi R24,52
	breq X516
	xjmp L601
X516:
X357:
	.dbline 1183
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	ldi R24,245
	sts _sdi_data_out1,R24
	.dbline 1185
; //Ali-Add End */			 
; 		  }
	xjmp L601
L602:
	.dbline 1187
; 		  
; 	   else if ((mode == MODE1) && (source == ASSIGNS)){
	lds R24,_mode
	cpi R24,1
	breq X517
	xjmp L636
X517:
X358:
	lds R2,_source
	tst R2
	breq X518
	xjmp L636
X518:
X359:
	.dbline 1187
	.dbline 1188
; 	   	  if ((assign_source == SDI12) && (assign_input == NO1))
	lds R24,_assign_source
	cpi R24,4
	brne L638
X360:
	lds R24,_assign_input
	cpi R24,49
	brne L638
X361:
	.dbline 1189
; 	   	  	 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	ldi R24,240
	sts _sdi_data_out1,R24
	xjmp L601
L638:
	.dbline 1190
; 	      else if ((assign_source == SDI12) && (assign_input == NO2))
	lds R24,_assign_source
	cpi R24,4
	brne L640
X362:
	lds R24,_assign_input
	cpi R24,50
	brne L640
X363:
	.dbline 1191
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	ldi R24,240
	sts _sdi_data_out1,R24
	xjmp L601
L640:
	.dbline 1192
; 	   	  else if ((assign_source == SDI12) && (assign_input == NO3))
	lds R24,_assign_source
	cpi R24,4
	brne L642
X364:
	lds R24,_assign_input
	cpi R24,51
	brne L642
X365:
	.dbline 1193
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	ldi R24,240
	sts _sdi_data_out1,R24
	xjmp L601
L642:
	.dbline 1194
; 	   	  else if ((assign_source == SDI12) && (assign_input == NO4))
	lds R24,_assign_source
	cpi R24,4
	brne L644
X366:
	lds R24,_assign_input
	cpi R24,52
	brne L644
X367:
	.dbline 1195
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	ldi R24,240
	sts _sdi_data_out1,R24
	xjmp L601
L644:
	.dbline 1197
; 	   
; 	   	  else if ((assign_source == SDI34) && (assign_input == NO1))
	lds R24,_assign_source
	cpi R24,5
	brne L646
X368:
	lds R24,_assign_input
	cpi R24,49
	brne L646
X369:
	.dbline 1198
; 	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	ldi R24,244
	sts _sdi_data_out1,R24
	xjmp L601
L646:
	.dbline 1199
; 	   	  else if ((assign_source == SDI34) && (assign_input == NO2))
	lds R24,_assign_source
	cpi R24,5
	brne L648
X370:
	lds R24,_assign_input
	cpi R24,50
	brne L648
X371:
	.dbline 1200
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	ldi R24,244
	sts _sdi_data_out1,R24
	xjmp L601
L648:
	.dbline 1201
; 	   	  else if ((assign_source == SDI34) && (assign_input == NO3))
	lds R24,_assign_source
	cpi R24,5
	brne L650
X372:
	lds R24,_assign_input
	cpi R24,51
	brne L650
X373:
	.dbline 1202
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	ldi R24,244
	sts _sdi_data_out1,R24
	xjmp L601
L650:
	.dbline 1203
; 	   	  else if ((assign_source == SDI34) && (assign_input == NO4))
	lds R24,_assign_source
	cpi R24,5
	brne L652
X374:
	lds R24,_assign_input
	cpi R24,52
	brne L652
X375:
	.dbline 1204
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	ldi R24,244
	sts _sdi_data_out1,R24
	xjmp L601
L652:
	.dbline 1206
; //Ali-Add Start
; 	   	  else if ((assign_source == SDI56) && (assign_input == NO1))
	lds R24,_assign_source
	cpi R24,6
	brne L654
X376:
	lds R24,_assign_input
	cpi R24,49
	brne L654
X377:
	.dbline 1207
; 	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	ldi R24,241
	sts _sdi_data_out1,R24
	xjmp L601
L654:
	.dbline 1208
; 	   	  else if ((assign_source == SDI56) && (assign_input == NO2))
	lds R24,_assign_source
	cpi R24,6
	brne L656
X378:
	lds R24,_assign_input
	cpi R24,50
	brne L656
X379:
	.dbline 1209
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	ldi R24,241
	sts _sdi_data_out1,R24
	xjmp L601
L656:
	.dbline 1210
; 	   	  else if ((assign_source == SDI56) && (assign_input == NO3))
	lds R24,_assign_source
	cpi R24,6
	brne L658
X380:
	lds R24,_assign_input
	cpi R24,51
	brne L658
X381:
	.dbline 1211
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	ldi R24,241
	sts _sdi_data_out1,R24
	xjmp L601
L658:
	.dbline 1212
; 	   	  else if ((assign_source == SDI56) && (assign_input == NO4))
	lds R24,_assign_source
	cpi R24,6
	brne L660
X382:
	lds R24,_assign_input
	cpi R24,52
	brne L660
X383:
	.dbline 1213
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	ldi R24,241
	sts _sdi_data_out1,R24
	xjmp L601
L660:
	.dbline 1215
; 
; 	   	  else if ((assign_source == SDI78) && (assign_input == NO1))
	lds R24,_assign_source
	cpi R24,7
	brne L662
X384:
	lds R24,_assign_input
	cpi R24,49
	brne L662
X385:
	.dbline 1216
; 	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	ldi R24,245
	sts _sdi_data_out1,R24
	xjmp L601
L662:
	.dbline 1217
; 	   	  else if ((assign_source == SDI78) && (assign_input == NO2))
	lds R24,_assign_source
	cpi R24,7
	brne L664
X386:
	lds R24,_assign_input
	cpi R24,50
	brne L664
X387:
	.dbline 1218
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	ldi R24,245
	sts _sdi_data_out1,R24
	xjmp L601
L664:
	.dbline 1219
; 	   	  else if ((assign_source == SDI78) && (assign_input == NO3))
	lds R24,_assign_source
	cpi R24,7
	brne L666
X388:
	lds R24,_assign_input
	cpi R24,51
	brne L666
X389:
	.dbline 1220
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	ldi R24,245
	sts _sdi_data_out1,R24
	xjmp L601
L666:
	.dbline 1221
; 	   	  else if ((assign_source == SDI78) && (assign_input == NO4))
	lds R24,_assign_source
	cpi R24,7
	breq X519
	xjmp L601
X519:
X390:
	lds R24,_assign_input
	cpi R24,52
	breq X520
	xjmp L601
X520:
X391:
	.dbline 1222
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	ldi R24,245
	sts _sdi_data_out1,R24
	.dbline 1224
; //Ali-Add End */			 
; 		  }
	xjmp L601
L636:
	.dbline 1227
; 		  
; //Ali-Rem	   else if ((mode == MODE5) && ((source == SET1_SDI12) || (source == SET1_SDI34))){
; 	   else if ((mode == MODE5) && ((source == SET1_SDI12) || (source == SET1_SDI34) || (source == SET1_SDI56) || (source == SET1_SDI78))){ //Ali-Add
	lds R24,_mode
	cpi R24,5
	breq X521
	xjmp L670
X521:
X392:
	lds R2,_source
	mov R24,R2
	cpi R24,13
	breq L674
X393:
	cpi R24,14
	breq L674
X394:
	cpi R24,15
	breq L674
X395:
	cpi R24,16
	breq X522
	xjmp L670
X522:
X396:
L674:
	.dbline 1227
	.dbline 1228
; 	      if ((source == SET1_SDI12) && (input_number == NO1))
	lds R24,_source
	cpi R24,13
	brne L675
X397:
	lds R24,_input_number
	cpi R24,49
	brne L675
X398:
	.dbline 1229
; 	   	  	 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	ldi R24,240
	sts _sdi_data_out1,R24
	xjmp L601
L675:
	.dbline 1230
; 	      else if ((source == SET1_SDI12) && (input_number == NO2))
	lds R24,_source
	cpi R24,13
	brne L677
X399:
	lds R24,_input_number
	cpi R24,50
	brne L677
X400:
	.dbline 1231
; 	   	  	 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	ldi R24,240
	sts _sdi_data_out1,R24
	xjmp L601
L677:
	.dbline 1232
; 	   	  else if ((source == SET1_SDI12) && (input_number == NO3))
	lds R24,_source
	cpi R24,13
	brne L679
X401:
	lds R24,_input_number
	cpi R24,51
	brne L679
X402:
	.dbline 1234
; 	   	  	 //sdi_data_out1 = 0xF0 | SDI_SOURCE3;
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	ldi R24,240
	sts _sdi_data_out1,R24
	xjmp L601
L679:
	.dbline 1236
; 			 
; 	   	  else if ((source == SET1_SDI12) && (input_number == NO4))
	lds R24,_source
	cpi R24,13
	brne L681
X403:
	lds R24,_input_number
	cpi R24,52
	brne L681
X404:
	.dbline 1238
; 	   	     //sdi_data_out1 = 0xF0 | SDI_SOURCE3;
; 	   		 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	ldi R24,240
	sts _sdi_data_out1,R24
	xjmp L601
L681:
	.dbline 1240
; 			 
; 	   	  else if ((source == SET1_SDI34) && (input_number == NO1))
	lds R24,_source
	cpi R24,14
	brne L683
X405:
	lds R24,_input_number
	cpi R24,49
	brne L683
X406:
	.dbline 1241
; 	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	ldi R24,244
	sts _sdi_data_out1,R24
	xjmp L601
L683:
	.dbline 1242
; 	   	  else if ((source == SET1_SDI34) && (input_number == NO2))
	lds R24,_source
	cpi R24,14
	brne L685
X407:
	lds R24,_input_number
	cpi R24,50
	brne L685
X408:
	.dbline 1243
; 	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	ldi R24,244
	sts _sdi_data_out1,R24
	xjmp L601
L685:
	.dbline 1244
; 	   	  else if ((source == SET1_SDI34) && (input_number == NO3))
	lds R24,_source
	cpi R24,14
	brne L687
X409:
	lds R24,_input_number
	cpi R24,51
	brne L687
X410:
	.dbline 1246
; 	   	     //sdi_data_out1 = 0xF0 | SDI_SOURCE7;
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	ldi R24,244
	sts _sdi_data_out1,R24
	xjmp L601
L687:
	.dbline 1247
; 	   	  else if ((source == SET1_SDI34) && (input_number == NO4))
	lds R24,_source
	cpi R24,14
	brne L689
X411:
	lds R24,_input_number
	cpi R24,52
	brne L689
X412:
	.dbline 1249
; 	   	     //sdi_data_out1 = 0xF0 | SDI_SOURCE7;
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	ldi R24,244
	sts _sdi_data_out1,R24
	xjmp L601
L689:
	.dbline 1251
; //Ali-Add Start			 
; 	   	  else if ((source == SET1_SDI56) && (input_number == NO1))
	lds R24,_source
	cpi R24,15
	brne L691
X413:
	lds R24,_input_number
	cpi R24,49
	brne L691
X414:
	.dbline 1252
; 	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	ldi R24,241
	sts _sdi_data_out1,R24
	xjmp L601
L691:
	.dbline 1253
; 	   	  else if ((source == SET1_SDI56) && (input_number == NO2))
	lds R24,_source
	cpi R24,15
	brne L693
X415:
	lds R24,_input_number
	cpi R24,50
	brne L693
X416:
	.dbline 1254
; 	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	ldi R24,241
	sts _sdi_data_out1,R24
	xjmp L601
L693:
	.dbline 1255
; 	   	  else if ((source == SET1_SDI56) && (input_number == NO3))
	lds R24,_source
	cpi R24,15
	brne L695
X417:
	lds R24,_input_number
	cpi R24,51
	brne L695
X418:
	.dbline 1256
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	ldi R24,241
	sts _sdi_data_out1,R24
	xjmp L601
L695:
	.dbline 1257
; 	   	  else if ((source == SET1_SDI56) && (input_number == NO4))
	lds R24,_source
	cpi R24,15
	brne L697
X419:
	lds R24,_input_number
	cpi R24,52
	brne L697
X420:
	.dbline 1258
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	ldi R24,241
	sts _sdi_data_out1,R24
	xjmp L601
L697:
	.dbline 1260
; 
; 	   	  else if ((source == SET1_SDI78) && (input_number == NO1))
	lds R24,_source
	cpi R24,16
	brne L699
X421:
	lds R24,_input_number
	cpi R24,49
	brne L699
X422:
	.dbline 1261
; 	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	ldi R24,245
	sts _sdi_data_out1,R24
	xjmp L601
L699:
	.dbline 1262
; 	   	  else if ((source == SET1_SDI78) && (input_number == NO2))
	lds R24,_source
	cpi R24,16
	brne L701
X423:
	lds R24,_input_number
	cpi R24,50
	brne L701
X424:
	.dbline 1263
; 	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	ldi R24,245
	sts _sdi_data_out1,R24
	xjmp L601
L701:
	.dbline 1264
; 	   	  else if ((source == SET1_SDI78) && (input_number == NO3))
	lds R24,_source
	cpi R24,16
	brne L703
X425:
	lds R24,_input_number
	cpi R24,51
	brne L703
X426:
	.dbline 1265
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	ldi R24,245
	sts _sdi_data_out1,R24
	xjmp L601
L703:
	.dbline 1266
; 	   	  else if ((source == SET1_SDI78) && (input_number == NO4))
	lds R24,_source
	cpi R24,16
	breq X523
	xjmp L601
X523:
X427:
	lds R24,_input_number
	cpi R24,52
	breq X524
	xjmp L601
X524:
X428:
	.dbline 1267
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	ldi R24,245
	sts _sdi_data_out1,R24
	.dbline 1269
; //Ali-Add End */
; 		  }
	xjmp L601
L670:
	.dbline 1270
; 	   else if (mode == MODE5){
	lds R24,_mode
	cpi R24,5
	breq X525
	xjmp L707
X525:
X429:
	.dbline 1270
	.dbline 1271
; 	   	  if (((source == SET2_SDI12) || (source == SET3_SDI12)) && (input_number == NO1))
	lds R2,_source
	mov R24,R2
	cpi R24,20
	breq L711
X430:
	cpi R24,27
	brne L709
X431:
L711:
	lds R24,_input_number
	cpi R24,49
	brne L709
X432:
	.dbline 1272
; 	   	  	 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	ldi R24,240
	sts _sdi_data_out1,R24
	xjmp L601
L709:
	.dbline 1273
; 	      else if (((source == SET2_SDI12) || (source == SET3_SDI12)) && (input_number == NO2))
	lds R20,_source
	cpi R20,20
	breq L714
X433:
	cpi R20,27
	brne L712
X434:
L714:
	lds R24,_input_number
	cpi R24,50
	brne L712
X435:
	.dbline 1275
; 	   	  	 //sdi_data_out1 = 0xF0 | SDI_SOURCE2;
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	ldi R24,240
	sts _sdi_data_out1,R24
	xjmp L601
L712:
	.dbline 1276
; 	   	  else if (((source == SET2_SDI12) || (source == SET3_SDI12)) && (input_number == NO3))
	lds R20,_source
	cpi R20,20
	breq L717
X436:
	cpi R20,27
	brne L715
X437:
L717:
	lds R24,_input_number
	cpi R24,51
	brne L715
X438:
	.dbline 1278
; 	   	  	 //sdi_data_out1 = 0xF0 | SDI_SOURCE3;
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	ldi R24,240
	sts _sdi_data_out1,R24
	xjmp L601
L715:
	.dbline 1279
; 	   	  else if (((source == SET2_SDI12) || (source == SET3_SDI12)) && (input_number == NO4))
	lds R20,_source
	cpi R20,20
	breq L720
X439:
	cpi R20,27
	brne L718
X440:
L720:
	lds R24,_input_number
	cpi R24,52
	brne L718
X441:
	.dbline 1281
; 	   	     //sdi_data_out1 = 0xF0 | SDI_SOURCE4;
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	ldi R24,240
	sts _sdi_data_out1,R24
	xjmp L601
L718:
	.dbline 1283
; 	   
; 	   	  else if (((source == SET2_SDI34) || (source == SET3_SDI34)) && (input_number == NO1))
	lds R20,_source
	cpi R20,21
	breq L723
X442:
	cpi R20,28
	brne L721
X443:
L723:
	lds R24,_input_number
	cpi R24,49
	brne L721
X444:
	.dbline 1284
; 	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	ldi R24,244
	sts _sdi_data_out1,R24
	xjmp L601
L721:
	.dbline 1285
; 	   	  else if (((source == SET2_SDI34) || (source == SET3_SDI34)) && (input_number == NO2))
	lds R20,_source
	cpi R20,21
	breq L726
X445:
	cpi R20,28
	brne L724
X446:
L726:
	lds R24,_input_number
	cpi R24,50
	brne L724
X447:
	.dbline 1287
; 	   	     //sdi_data_out1 = 0xF0 | SDI_SOURCE6;
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	ldi R24,244
	sts _sdi_data_out1,R24
	xjmp L601
L724:
	.dbline 1288
; 	   	  else if (((source == SET2_SDI34) || (source == SET3_SDI34)) && (input_number == NO3))
	lds R20,_source
	cpi R20,21
	breq L729
X448:
	cpi R20,28
	brne L727
X449:
L729:
	lds R24,_input_number
	cpi R24,51
	brne L727
X450:
	.dbline 1290
; 	   	     //sdi_data_out1 = 0xF0 | SDI_SOURCE7;
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	ldi R24,244
	sts _sdi_data_out1,R24
	xjmp L601
L727:
	.dbline 1291
; 	   	  else if (((source == SET2_SDI34) || (source == SET3_SDI34)) && (input_number == NO4))
	lds R20,_source
	cpi R20,21
	breq L732
X451:
	cpi R20,28
	brne L730
X452:
L732:
	lds R24,_input_number
	cpi R24,52
	brne L730
X453:
	.dbline 1293
; 	   	     //sdi_data_out1 = 0xF0 | SDI_SOURCE8;
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	ldi R24,244
	sts _sdi_data_out1,R24
	xjmp L601
L730:
	.dbline 1295
; //Ali-Add Start
; 	   	  else if (((source == SET2_SDI56) || (source == SET3_SDI56)) && (input_number == NO1))
	lds R20,_source
	cpi R20,22
	breq L735
X454:
	cpi R20,29
	brne L733
X455:
L735:
	lds R24,_input_number
	cpi R24,49
	brne L733
X456:
	.dbline 1296
; 	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	ldi R24,241
	sts _sdi_data_out1,R24
	xjmp L601
L733:
	.dbline 1297
; 	   	  else if (((source == SET2_SDI56) || (source == SET3_SDI56)) && (input_number == NO2))
	lds R20,_source
	cpi R20,22
	breq L738
X457:
	cpi R20,29
	brne L736
X458:
L738:
	lds R24,_input_number
	cpi R24,50
	brne L736
X459:
	.dbline 1298
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	ldi R24,241
	sts _sdi_data_out1,R24
	xjmp L601
L736:
	.dbline 1299
; 	   	  else if (((source == SET2_SDI56) || (source == SET3_SDI56)) && (input_number == NO3))
	lds R20,_source
	cpi R20,22
	breq L741
X460:
	cpi R20,29
	brne L739
X461:
L741:
	lds R24,_input_number
	cpi R24,51
	brne L739
X462:
	.dbline 1300
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	ldi R24,241
	sts _sdi_data_out1,R24
	xjmp L601
L739:
	.dbline 1301
; 	   	  else if (((source == SET2_SDI56) || (source == SET3_SDI56)) && (input_number == NO4))
	lds R20,_source
	cpi R20,22
	breq L744
X463:
	cpi R20,29
	brne L742
X464:
L744:
	lds R24,_input_number
	cpi R24,52
	brne L742
X465:
	.dbline 1302
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	ldi R24,241
	sts _sdi_data_out1,R24
	xjmp L601
L742:
	.dbline 1304
; 
; 	   	  else if (((source == SET2_SDI78) || (source == SET3_SDI78)) && (input_number == NO1))
	lds R20,_source
	cpi R20,23
	breq L747
X466:
	cpi R20,30
	brne L745
X467:
L747:
	lds R24,_input_number
	cpi R24,49
	brne L745
X468:
	.dbline 1305
; 	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	ldi R24,245
	sts _sdi_data_out1,R24
	xjmp L601
L745:
	.dbline 1306
; 	   	  else if (((source == SET2_SDI78) || (source == SET3_SDI78)) && (input_number == NO2))
	lds R20,_source
	cpi R20,23
	breq L750
X469:
	cpi R20,30
	brne L748
X470:
L750:
	lds R24,_input_number
	cpi R24,50
	brne L748
X471:
	.dbline 1307
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	ldi R24,245
	sts _sdi_data_out1,R24
	xjmp L601
L748:
	.dbline 1308
; 	   	  else if (((source == SET2_SDI78) || (source == SET3_SDI78)) && (input_number == NO3))
	lds R20,_source
	cpi R20,23
	breq L753
X472:
	cpi R20,30
	brne L751
X473:
L753:
	lds R24,_input_number
	cpi R24,51
	brne L751
X474:
	.dbline 1309
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	ldi R24,245
	sts _sdi_data_out1,R24
	xjmp L601
L751:
	.dbline 1310
; 	   	  else if (((source == SET2_SDI78) || (source == SET3_SDI78)) && (input_number == NO4))
	lds R20,_source
	cpi R20,23
	breq L756
X475:
	cpi R20,30
	breq X526
	xjmp L601
X526:
X476:
L756:
	lds R24,_input_number
	cpi R24,52
	breq X527
	xjmp L601
X527:
X477:
	.dbline 1311
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	ldi R24,245
	sts _sdi_data_out1,R24
	.dbline 1313
; //Ali-Add End */
; 		  }
	xjmp L601
L707:
	.dbline 1314
; 	   else{
	.dbline 1315
; 	   	  if ((source == SDI12) && (input_number == NO1))
	lds R24,_source
	cpi R24,4
	brne L757
X478:
	lds R24,_input_number
	cpi R24,49
	brne L757
X479:
	.dbline 1316
; 	   	  	 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	ldi R24,240
	sts _sdi_data_out1,R24
	xjmp L601
L757:
	.dbline 1317
; 	      else if ((source == SDI12) && (input_number == NO2))
	lds R24,_source
	cpi R24,4
	brne L759
X480:
	lds R24,_input_number
	cpi R24,50
	brne L759
X481:
	.dbline 1319
; 	   	  	 //sdi_data_out1 = 0xF0 | SDI_SOURCE2;
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	ldi R24,240
	sts _sdi_data_out1,R24
	xjmp L601
L759:
	.dbline 1320
; 	   	  else if ((source == SDI12) && (input_number == NO3))
	lds R24,_source
	cpi R24,4
	brne L761
X482:
	lds R24,_input_number
	cpi R24,51
	brne L761
X483:
	.dbline 1322
; 	   	  	 //sdi_data_out1 = 0xF0 | SDI_SOURCE3;
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	ldi R24,240
	sts _sdi_data_out1,R24
	xjmp L601
L761:
	.dbline 1323
; 	   	  else if ((source == SDI12) && (input_number == NO4))
	lds R24,_source
	cpi R24,4
	brne L763
X484:
	lds R24,_input_number
	cpi R24,52
	brne L763
X485:
	.dbline 1325
; 	   	     //sdi_data_out1 = 0xF0 | SDI_SOURCE4;
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	ldi R24,240
	sts _sdi_data_out1,R24
	xjmp L601
L763:
	.dbline 1327
; 	   
; 	   	  else if ((source == SDI34) && (input_number == NO1))
	lds R24,_source
	cpi R24,5
	brne L765
X486:
	lds R24,_input_number
	cpi R24,49
	brne L765
X487:
	.dbline 1328
; 	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	ldi R24,244
	sts _sdi_data_out1,R24
	xjmp L601
L765:
	.dbline 1329
; 	   	  else if ((source == SDI34) && (input_number == NO2))
	lds R24,_source
	cpi R24,5
	brne L767
X488:
	lds R24,_input_number
	cpi R24,50
	brne L767
X489:
	.dbline 1331
; 	   	     //sdi_data_out1 = 0xF0 | SDI_SOURCE6;
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	ldi R24,244
	sts _sdi_data_out1,R24
	xjmp L601
L767:
	.dbline 1332
; 	   	  else if ((source == SDI34) && (input_number == NO3))
	lds R24,_source
	cpi R24,5
	brne L769
X490:
	lds R24,_input_number
	cpi R24,51
	brne L769
X491:
	.dbline 1334
; 	   	     //sdi_data_out1 = 0xF0 | SDI_SOURCE7;
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	ldi R24,244
	sts _sdi_data_out1,R24
	xjmp L601
L769:
	.dbline 1335
; 	   	  else if ((source == SDI34) && (input_number == NO4))
	lds R24,_source
	cpi R24,5
	brne L771
X492:
	lds R24,_input_number
	cpi R24,52
	brne L771
X493:
	.dbline 1337
; 	   	     //sdi_data_out1 = 0xF0 | SDI_SOURCE8;
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	ldi R24,244
	sts _sdi_data_out1,R24
	xjmp L601
L771:
	.dbline 1339
; //Ali-Add Start
; 	   	  else if ((source == SDI56) && (input_number == NO1))
	lds R24,_source
	cpi R24,6
	brne L773
X494:
	lds R24,_input_number
	cpi R24,49
	brne L773
X495:
	.dbline 1340
; 	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	ldi R24,241
	sts _sdi_data_out1,R24
	xjmp L601
L773:
	.dbline 1341
; 	   	  else if ((source == SDI56) && (input_number == NO2))
	lds R24,_source
	cpi R24,6
	brne L775
X496:
	lds R24,_input_number
	cpi R24,50
	brne L775
X497:
	.dbline 1342
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	ldi R24,241
	sts _sdi_data_out1,R24
	xjmp L601
L775:
	.dbline 1343
; 	   	  else if ((source == SDI56) && (input_number == NO3))
	lds R24,_source
	cpi R24,6
	brne L777
X498:
	lds R24,_input_number
	cpi R24,51
	brne L777
X499:
	.dbline 1344
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	ldi R24,241
	sts _sdi_data_out1,R24
	xjmp L601
L777:
	.dbline 1345
; 	   	  else if ((source == SDI56) && (input_number == NO4))
	lds R24,_source
	cpi R24,6
	brne L779
X500:
	lds R24,_input_number
	cpi R24,52
	brne L779
X501:
	.dbline 1346
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	ldi R24,241
	sts _sdi_data_out1,R24
	xjmp L601
L779:
	.dbline 1348
; 
; 	   	  else if ((source == SDI78) && (input_number == NO1))
	lds R24,_source
	cpi R24,7
	brne L781
X502:
	lds R24,_input_number
	cpi R24,49
	brne L781
X503:
	.dbline 1349
; 	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	ldi R24,245
	sts _sdi_data_out1,R24
	xjmp L601
L781:
	.dbline 1350
; 	   	  else if ((source == SDI78) && (input_number == NO2))
	lds R24,_source
	cpi R24,7
	brne L783
X504:
	lds R24,_input_number
	cpi R24,50
	brne L783
X505:
	.dbline 1351
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	ldi R24,245
	sts _sdi_data_out1,R24
	xjmp L601
L783:
	.dbline 1352
; 	   	  else if ((source == SDI78) && (input_number == NO3))
	lds R24,_source
	cpi R24,7
	brne L785
X506:
	lds R24,_input_number
	cpi R24,51
	brne L785
X507:
	.dbline 1353
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	ldi R24,245
	sts _sdi_data_out1,R24
	xjmp L601
L785:
	.dbline 1354
; 	   	  else if ((source == SDI78) && (input_number == NO4))
	lds R24,_source
	cpi R24,7
	brne L601
X508:
	lds R24,_input_number
	cpi R24,52
	brne L601
X509:
	.dbline 1355
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	ldi R24,245
	sts _sdi_data_out1,R24
	.dbline 1357
; //Ali-Add End */
; 		  }
	.dbline 1358
; 	}
	xjmp L601
L600:
	.dbline 1360
; 	else
; 	   sdi_data_out1 = 0xE0 | SDI_BOARD_AVAILABLE;
	ldi R24,232
	sts _sdi_data_out1,R24
L601:
	.dbline 1361
; 	}
L581:
L575:
	.dbline -2
L573:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r data1 16 c
	.dbend
	.dbfunc e UART1_com_check _UART1_com_check fV
	.even
_UART1_com_check::
	.dbline -1
	.dbline 1365
; }
; /***************************************************************/
; void UART1_com_check(void)
; {
	.dbline 1366
;  	if (com_counter1 != Communication_Counter)
	lds R24,_com_counter1
	lds R25,_com_counter1+1
	cpi R24,112
	ldi R30,23
	cpc R25,R30
	breq L790
X528:
	.dbline 1367
; 	   com_counter1++;
	adiw R24,1
	sts _com_counter1+1,R25
	sts _com_counter1,R24
	xjmp L791
L790:
	.dbline 1368
; 	else{
	.dbline 1369
; 	   com_counter1 = 0;	   //start the com counter
	clr R2
	clr R3
	sts _com_counter1+1,R3
	sts _com_counter1,R2
	.dbline 1370
; 	   data_available1 = YES;
	ldi R24,1
	sts _data_available1,R24
	.dbline 1372
; 	   //SIEMENS8_lcd_display(no_com0);
; 	   }
L791:
	.dbline -2
L789:
	.dbline 0 ; func end
	ret
	.dbend
; } 
