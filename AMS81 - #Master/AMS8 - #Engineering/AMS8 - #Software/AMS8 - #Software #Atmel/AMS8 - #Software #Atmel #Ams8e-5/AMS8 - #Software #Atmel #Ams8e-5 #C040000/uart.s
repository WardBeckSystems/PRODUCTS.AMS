	.module uart.c
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\AMS81-mode-6\06AC0000\ATMELF~1\C040000\uart.c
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
	breq X197
	xjmp L26
X197:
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
	brne X198
	xjmp L162
X198:
X16:
	cpi R20,4
	ldi R30,0
	cpc R21,R30
	brne X199
	xjmp L191
X199:
X17:
	cpi R20,5
	ldi R30,0
	cpc R21,R30
	brne X200
	xjmp L115
X200:
X18:
	xjmp L30
L33:
	.dbline 77
; 	   	  case VOLUME_COM:		  	// F command transmission
; 			 if (mode != MODE4){
	lds R24,_mode
	cpi R24,4
	brne X201
	xjmp L34
X201:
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
	breq X202
	xjmp L62
X202:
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
	.dbline 390
; //Mode6-Add Start
; 				  UART0_transmit(source);
	lds R16,_source
	xcall _UART0_transmit
	.dbline 391
; 				  }
	xjmp L31
L187:
	.dbline 392
; 			   else if (uart_tx_data0 == 13){
	lds R24,_uart_tx_data0
	cpi R24,13
	brne L189
X103:
	.dbline 392
	.dbline 394
; //Mode6-Add End
; 			   	  UART0_transmit(DOLLAR);
	ldi R16,36
	xcall _UART0_transmit
	.dbline 395
; 				  }
	xjmp L31
L189:
	.dbline 396
; 			   else{
	.dbline 397
; 			   	  uart_tx_data0 = 0;
	clr R2
	sts _uart_tx_data0,R2
	.dbline 398
; 				  uart_byte0 = uart_byte0_next;
	lds R2,_uart_byte0_next
	sts _uart_byte0,R2
	.dbline 399
; 				  }
	.dbline 400
; 			   break;	
	xjmp L31
L191:
	.dbline 403
; 		   
; 		   case RIGHT_MIX_COM:   // H command transmissions
; 		  	   if (uart_tx_data0 == 0){
	lds R2,_uart_tx_data0
	tst R2
	brne L192
X104:
	.dbline 403
	.dbline 404
; 			   	  UART0_transmit(POUND);
	ldi R16,35
	xcall _UART0_transmit
	.dbline 405
; 				  }
	xjmp L31
L192:
	.dbline 406
; 			   else if (uart_tx_data0 == 1){
	lds R24,_uart_tx_data0
	cpi R24,1
	brne L194
X105:
	.dbline 406
	.dbline 407
; 			   	  UART0_transmit(chH);
	ldi R16,72
	xcall _UART0_transmit
	.dbline 408
; 				  }
	xjmp L31
L194:
	.dbline 409
; 			   else if (uart_tx_data0 == 2){
	lds R24,_uart_tx_data0
	cpi R24,2
	brne L196
X106:
	.dbline 409
	.dbline 410
; 			   	  UART0_transmit(preset_index);
	lds R16,_preset_index
	xcall _UART0_transmit
	.dbline 411
; 				  }
	xjmp L31
L196:
	.dbline 412
; 			   else if (uart_tx_data0 == 3){
	lds R24,_uart_tx_data0
	cpi R24,3
	brne L198
X107:
	.dbline 412
	.dbline 413
; 			   	  UART0_transmit(command2);	  // channel R information
	lds R16,_command2
	xcall _UART0_transmit
	.dbline 414
; 				  }
	xjmp L31
L198:
	.dbline 415
; 			   else if (uart_tx_data0 == 4){
	lds R24,_uart_tx_data0
	cpi R24,4
	brne L200
X108:
	.dbline 415
	.dbline 416
; 			   	  UART0_transmit(commandR1);   // channel 1 gain information
	lds R16,_commandR1
	xcall _UART0_transmit
	.dbline 417
; 				  }
	xjmp L31
L200:
	.dbline 418
; 			   else if (uart_tx_data0 == 5){
	lds R24,_uart_tx_data0
	cpi R24,5
	brne L202
X109:
	.dbline 418
	.dbline 419
; 			   	  UART0_transmit(commandR2);	  // channel 2 gain information
	lds R16,_commandR2
	xcall _UART0_transmit
	.dbline 420
; 				  }
	xjmp L31
L202:
	.dbline 421
; 			   else if (uart_tx_data0 == 6){
	lds R24,_uart_tx_data0
	cpi R24,6
	brne L204
X110:
	.dbline 421
	.dbline 422
; 			   	  UART0_transmit(commandR3);	  // channel 3 gain information
	lds R16,_commandR3
	xcall _UART0_transmit
	.dbline 423
; 				  }
	xjmp L31
L204:
	.dbline 424
; 			   else if (uart_tx_data0 == 7){
	lds R24,_uart_tx_data0
	cpi R24,7
	brne L206
X111:
	.dbline 424
	.dbline 425
; 			   	  UART0_transmit(commandR4);	  // channel 4 gain information
	lds R16,_commandR4
	xcall _UART0_transmit
	.dbline 426
; 				  }
	xjmp L31
L206:
	.dbline 427
; 			   else if (uart_tx_data0 == 8){
	lds R24,_uart_tx_data0
	cpi R24,8
	brne L208
X112:
	.dbline 427
	.dbline 428
; 			   	  UART0_transmit(commandR5);	  // channel 5 gain information
	lds R16,_commandR5
	xcall _UART0_transmit
	.dbline 429
; 				  }
	xjmp L31
L208:
	.dbline 430
; 			   else if (uart_tx_data0 == 9){
	lds R24,_uart_tx_data0
	cpi R24,9
	brne L210
X113:
	.dbline 430
	.dbline 431
; 			   	  UART0_transmit(commandR6);	  // channel 6 gain information
	lds R16,_commandR6
	xcall _UART0_transmit
	.dbline 432
; 				  }
	xjmp L31
L210:
	.dbline 433
; 			   else if (uart_tx_data0 == 10){
	lds R24,_uart_tx_data0
	cpi R24,10
	brne L212
X114:
	.dbline 433
	.dbline 434
; 			   	  UART0_transmit(commandR7);  // channel 7 gain information
	lds R16,_commandR7
	xcall _UART0_transmit
	.dbline 435
; 				  }
	xjmp L31
L212:
	.dbline 436
; 			   else if (uart_tx_data0 == 11){
	lds R24,_uart_tx_data0
	cpi R24,11
	brne L214
X115:
	.dbline 436
	.dbline 437
; 			   	  UART0_transmit(commandR8);  // channel 8 gain information
	lds R16,_commandR8
	xcall _UART0_transmit
	.dbline 438
; 				  }
	xjmp L31
L214:
	.dbline 439
; 			   else if (uart_tx_data0 == 12){
	lds R24,_uart_tx_data0
	cpi R24,12
	brne L216
X116:
	.dbline 439
	.dbline 441
; //Mode6-Add Start
; 			   	  UART0_transmit(source);  	 // source information
	lds R16,_source
	xcall _UART0_transmit
	.dbline 442
; 				  }
	xjmp L31
L216:
	.dbline 443
; 			   else if (uart_tx_data0 == 13){
	lds R24,_uart_tx_data0
	cpi R24,13
	brne L218
X117:
	.dbline 443
	.dbline 445
; //Moed6-Add End
; 			   	  UART0_transmit(DOLLAR);
	ldi R16,36
	xcall _UART0_transmit
	.dbline 446
; 				  }
	xjmp L31
L218:
	.dbline 447
; 			   else{
	.dbline 448
; 			   	  uart_tx_data0 = 0;
	clr R2
	sts _uart_tx_data0,R2
	.dbline 449
; 				  uart_byte0 = uart_byte0_next;
	lds R2,_uart_byte0_next
	sts _uart_byte0,R2
	.dbline 450
; 				  }
	.dbline 451
; 			   break;	   
	xjmp L31
L30:
	.dbline 453
; 		   default:			 // GENERAL COM
; 		   	  if (mode != MODE4){ 
	lds R24,_mode
	cpi R24,4
	brne X203
	xjmp L220
X203:
X118:
	.dbline 453
	.dbline 455
; 			   // A, B, E and then F command transmissions
; 		  	   if (uart_tx_data0 == 0){
	lds R2,_uart_tx_data0
	tst R2
	brne L222
X119:
	.dbline 455
	.dbline 456
; 			   	  volume_ones1 = volume_ones;
	lds R2,_volume_ones
	sts _volume_ones1,R2
	.dbline 457
; 	   			  volume_tens1 = volume_tens;
	lds R2,_volume_tens
	sts _volume_tens1,R2
	.dbline 458
; 	   			  volume_hundreds1 = volume_hundreds;
	lds R2,_volume_hundreds
	sts _volume_hundreds1,R2
	.dbline 459
; 	   		  	  UART0_transmit(POUND);
	ldi R16,35
	xcall _UART0_transmit
	.dbline 460
; 				  }
	xjmp L221
L222:
	.dbline 461
; 			   else if (uart_tx_data0 == 1){
	lds R24,_uart_tx_data0
	cpi R24,1
	brne L224
X120:
	.dbline 461
	.dbline 462
; 			   	  UART0_transmit(chA);
	ldi R16,65
	xcall _UART0_transmit
	.dbline 463
; 				  }
	xjmp L221
L224:
	.dbline 464
; 			   else if (uart_tx_data0 == 2){  // begin of May 23, 2013 added
	lds R24,_uart_tx_data0
	cpi R24,2
	brne L226
X121:
	.dbline 464
	.dbline 465
; 			   	  UART0_transmit(sdi_carrier_lock);
	lds R16,_sdi_carrier_lock
	xcall _UART0_transmit
	.dbline 466
; 				  }// end of May 23, 2013 added
	xjmp L221
L226:
	.dbline 467
; 			   else if (uart_tx_data0 == 3){ // begin May 23, 2013 all numbers (==n) incremented by 1 beyond here
	lds R24,_uart_tx_data0
	cpi R24,3
	brne L228
X122:
	.dbline 467
	.dbline 468
; 			   	  UART0_transmit(chB);
	ldi R16,66
	xcall _UART0_transmit
	.dbline 469
; 				  }
	xjmp L221
L228:
	.dbline 470
; 			   else if (uart_tx_data0 == 4){
	lds R24,_uart_tx_data0
	cpi R24,4
	brne L230
X123:
	.dbline 470
	.dbline 471
; 			   	  UART0_transmit(chC);
	ldi R16,67
	xcall _UART0_transmit
	.dbline 472
; 				  }
	xjmp L221
L230:
	.dbline 473
; 			   else if (uart_tx_data0 == 5){
	lds R24,_uart_tx_data0
	cpi R24,5
	brne L232
X124:
	.dbline 473
	.dbline 474
; 			   	  UART0_transmit(command3);	  // program number
	lds R16,_command3
	xcall _UART0_transmit
	.dbline 475
; 				  }
	xjmp L221
L232:
	.dbline 476
; 			   else if (uart_tx_data0 == 6){
	lds R24,_uart_tx_data0
	cpi R24,6
	brne L234
X125:
	.dbline 476
	.dbline 477
; 			   	  UART0_transmit(chE);
	ldi R16,69
	xcall _UART0_transmit
	.dbline 478
; 				  }
	xjmp L221
L234:
	.dbline 479
; 			   else if (uart_tx_data0 == 7){
	lds R24,_uart_tx_data0
	cpi R24,7
	brne L236
X126:
	.dbline 479
	.dbline 480
; 			   	  if (source == ASSIGNS)
	lds R2,_source
	tst R2
	brne L238
X127:
	.dbline 481
; 				   { 		 			 	  	 		 //Ali-Add
	.dbline 482
; 				    if (assign_source > 5)				 //Ali-Add
	ldi R24,5
	lds R2,_assign_source
	cp R24,R2
	brsh L240
X128:
	.dbline 483
; 				  	 UART0_transmit(assign_source-2); 	 //Ali-Add
	mov R16,R2
	subi R16,2
	xcall _UART0_transmit
	xjmp L221
L240:
	.dbline 485
; 				    else 								 //Ali-Add
; 				  	 UART0_transmit(assign_source);
	lds R16,_assign_source
	xcall _UART0_transmit
	.dbline 486
; 				   } 							   		 //Ali-Add
	xjmp L221
L238:
	.dbline 488
; 				  else
; 				   { 		 			 	  	 		 //Ali-Add
	.dbline 489
; 				    if (source > 5)				 		 //Ali-Add
	ldi R24,5
	lds R2,_source
	cp R24,R2
	brsh L242
X129:
	.dbline 490
; 				  	 UART0_transmit(source-2); 	 		 //Ali-Add
	mov R16,R2
	subi R16,2
	xcall _UART0_transmit
	xjmp L221
L242:
	.dbline 492
; 				    else 								 //Ali-Add
; 					 UART0_transmit(source);
	lds R16,_source
	xcall _UART0_transmit
	.dbline 493
; 				   } 							   		 //Ali-Add
	.dbline 494
; 				  }
	xjmp L221
L236:
	.dbline 495
; 			   else if (uart_tx_data0 == 8){
	lds R24,_uart_tx_data0
	cpi R24,8
	breq X204
	xjmp L244
X204:
X130:
	.dbline 495
	.dbline 496
; 			   	  if (source == ASSIGNS)
	lds R2,_source
	tst R2
	brne L246
X131:
	.dbline 497
; 				  	 UART0_transmit(assign_input);
	lds R16,_assign_input
	xcall _UART0_transmit
	xjmp L221
L246:
	.dbline 499
; 				  //else if ((mode == MODE2) && (source > AES110))
; 				  else if ((mode == MODE2) && (source > ANALOG))
	lds R24,_mode
	cpi R24,2
	brne L248
X132:
	ldi R24,3
	lds R2,_source
	cp R24,R2
	brsh L248
X133:
	.dbline 500
; 				  	 UART0_transmit(s_input_number);
	lds R16,_s_input_number
	xcall _UART0_transmit
	xjmp L221
L248:
	.dbline 502
; //Ali-Rem				  else if ((mode == MODE5) && ((source == SET1_SDI12) || (source == SET1_SDI34) || (source == SET2_SDI12) || (source == SET2_SDI34) || (source == SET3_SDI12) || (source == SET3_SDI34)))
; 				  else if ((mode == MODE5) && ((source == SET1_SDI12) || (source == SET1_SDI34) || (source == SET1_SDI56) || (source == SET1_SDI78) || (source == SET2_SDI12) || (source == SET2_SDI34) || (source == SET2_SDI56) || (source == SET2_SDI78) || (source == SET3_SDI12) || (source == SET3_SDI34) || (source == SET3_SDI56) || (source == SET3_SDI78))) //Ali-Add
	lds R24,_mode
	cpi R24,5
	brne L250
X134:
	lds R2,_source
	mov R24,R2
	cpi R24,13
	breq L262
X135:
	cpi R24,14
	breq L262
X136:
	cpi R24,15
	breq L262
X137:
	cpi R24,16
	breq L262
X138:
	cpi R24,20
	breq L262
X139:
	cpi R24,21
	breq L262
X140:
	cpi R24,22
	breq L262
X141:
	cpi R24,23
	breq L262
X142:
	cpi R24,27
	breq L262
X143:
	cpi R24,28
	breq L262
X144:
	cpi R24,29
	breq L262
X145:
	cpi R24,30
	brne L250
X146:
L262:
	.dbline 503
; 				  	 UART0_transmit(s_input_number);
	lds R16,_s_input_number
	xcall _UART0_transmit
	xjmp L221
L250:
	.dbline 505
; 				  else 
; 				  	 UART0_transmit(input_number);
	lds R16,_input_number
	xcall _UART0_transmit
	.dbline 506
; 				  }
	xjmp L221
L244:
	.dbline 507
; 			   else if (uart_tx_data0 == 9){
	lds R24,_uart_tx_data0
	cpi R24,9
	brne L263
X147:
	.dbline 507
	.dbline 508
; 			   	  UART0_transmit(chF);
	ldi R16,70
	xcall _UART0_transmit
	.dbline 509
; 				  }
	xjmp L221
L263:
	.dbline 510
; 			   else if (uart_tx_data0 == 10){
	lds R24,_uart_tx_data0
	cpi R24,10
	brne L265
X148:
	.dbline 510
	.dbline 511
; 			   	  if (mute == YES)
	lds R24,_mute
	cpi R24,1
	brne L267
X149:
	.dbline 512
; 				  	 UART0_transmit(chF);
	ldi R16,70
	xcall _UART0_transmit
	xjmp L221
L267:
	.dbline 514
; 				  else
; 				  	  UART0_transmit(volume_hundreds1);
	lds R16,_volume_hundreds1
	xcall _UART0_transmit
	.dbline 515
; 				  }
	xjmp L221
L265:
	.dbline 516
; 			   else if (uart_tx_data0 == 11){
	lds R24,_uart_tx_data0
	cpi R24,11
	brne L269
X150:
	.dbline 516
	.dbline 517
; 			   	  if (mute == YES)
	lds R24,_mute
	cpi R24,1
	brne L271
X151:
	.dbline 518
; 				  	 UART0_transmit(chF);
	ldi R16,70
	xcall _UART0_transmit
	xjmp L221
L271:
	.dbline 520
; 				  else
; 				  	  UART0_transmit(volume_tens1);
	lds R16,_volume_tens1
	xcall _UART0_transmit
	.dbline 521
; 				  }
	xjmp L221
L269:
	.dbline 522
; 			   else if (uart_tx_data0 == 12){
	lds R24,_uart_tx_data0
	cpi R24,12
	brne L273
X152:
	.dbline 522
	.dbline 523
; 			   	  if (mute == YES)
	lds R24,_mute
	cpi R24,1
	brne L275
X153:
	.dbline 524
; 				  	 UART0_transmit(chF);
	ldi R16,70
	xcall _UART0_transmit
	xjmp L221
L275:
	.dbline 526
; 				  else
; 				  	  UART0_transmit(volume_ones1);
	lds R16,_volume_ones1
	xcall _UART0_transmit
	.dbline 527
; 				  }
	xjmp L221
L273:
	.dbline 528
; 			   else if (uart_tx_data0 == 13){
	lds R24,_uart_tx_data0
	cpi R24,13
	brne L277
X154:
	.dbline 528
	.dbline 529
; 			   	  UART0_transmit(chG);
	ldi R16,71
	xcall _UART0_transmit
	.dbline 530
; 				  }
	xjmp L221
L277:
	.dbline 531
; 			   else if (uart_tx_data0 == 14){
	lds R24,_uart_tx_data0
	cpi R24,14
	brne L279
X155:
	.dbline 531
	.dbline 532
; 			   	  UART0_transmit(preset);
	lds R16,_preset
	xcall _UART0_transmit
	.dbline 533
; 				  }
	xjmp L221
L279:
	.dbline 535
; 				  
; 			   else if (uart_tx_data0 == 15){
	lds R24,_uart_tx_data0
	cpi R24,15
	brne L281
X156:
	.dbline 535
	.dbline 536
; 			   	  UART0_transmit(preset_selector);
	lds R16,_preset_selector
	xcall _UART0_transmit
	.dbline 537
; 				  }
	xjmp L221
L281:
	.dbline 538
; 			   else if (uart_tx_data0 == 16){
	lds R24,_uart_tx_data0
	cpi R24,16
	brne L283
X157:
	.dbline 538
	.dbline 539
; 			   	  UART0_transmit(chP);
	ldi R16,80
	xcall _UART0_transmit
	.dbline 540
; 				  }
	xjmp L221
L283:
	.dbline 541
; 			   else if (uart_tx_data0 == 17){
	lds R24,_uart_tx_data0
	cpi R24,17
	brne L285
X158:
	.dbline 541
	.dbline 542
; 			   	  if ((mode == MODE5) && (mode5_setup == SET3))
	lds R24,_mode
	cpi R24,5
	brne L287
X159:
	lds R24,_mode5_setup
	cpi R24,3
	brne L287
X160:
	.dbline 543
; 				  	 UART0_transmit(NO);  	 // prologic disable is NO
	clr R16
	xcall _UART0_transmit
L287:
	.dbline 544
;   				  if (format == PCM)
	lds R24,_format
	cpi R24,1
	brne L289
X161:
	.dbline 545
; 				  	 UART0_transmit(prologic);
	lds R16,_prologic
	xcall _UART0_transmit
	xjmp L221
L289:
	.dbline 547
; 				  else
; 				  	 UART0_transmit(YES);	  // prologic is only used in PCM audio inputs
	ldi R16,1
	xcall _UART0_transmit
	.dbline 548
; 				  }
	xjmp L221
L285:
	.dbline 549
; 			   else if (uart_tx_data0 == 18){
	lds R24,_uart_tx_data0
	cpi R24,18
	brne L291
X162:
	.dbline 549
	.dbline 550
; 			   	  UART0_transmit(chV);
	ldi R16,86
	xcall _UART0_transmit
	.dbline 551
; 				  }
	xjmp L221
L291:
	.dbline 552
; 			   else if (uart_tx_data0 == 19){
	lds R24,_uart_tx_data0
	cpi R24,19
	brne L293
X163:
	.dbline 552
	.dbline 553
; 			   	  UART0_transmit(voiceover);	
	lds R16,_voiceover
	xcall _UART0_transmit
	.dbline 554
; 				  }
	xjmp L221
L293:
	.dbline 555
; 			   else if (uart_tx_data0 == 20){
	lds R24,_uart_tx_data0
	cpi R24,20
	brne L295
X164:
	.dbline 555
	.dbline 556
; 			   	  UART0_transmit(chX);
	ldi R16,88
	xcall _UART0_transmit
	.dbline 557
; 				  }
	xjmp L221
L295:
	.dbline 558
; 			   else if (uart_tx_data0 == 21){
	lds R24,_uart_tx_data0
	cpi R24,21
	brne L297
X165:
	.dbline 558
	.dbline 559
; 			   	  UART0_transmit(extended_bitstream_request);
	lds R16,_extended_bitstream_request
	xcall _UART0_transmit
	.dbline 560
; 				  }
	xjmp L221
L297:
	.dbline 561
; 			   else if (uart_tx_data0 == 22){ // end of May 23, 2013 increment (==1) by 1. 
	lds R24,_uart_tx_data0
	cpi R24,22
	brne L299
X166:
	.dbline 561
	.dbline 562
; 			   	  UART0_transmit(DOLLAR);
	ldi R16,36
	xcall _UART0_transmit
	.dbline 563
; 				  }
	xjmp L221
L299:
	.dbline 564
; 			   else{
	.dbline 565
; 			   	  uart_tx_data0 = 0;
	clr R2
	sts _uart_tx_data0,R2
	.dbline 566
; 				  uart_byte0 = uart_byte0_next;
	lds R2,_uart_byte0_next
	sts _uart_byte0,R2
	.dbline 567
; 				  }
	.dbline 568
; 				}
	xjmp L221
L220:
	.dbline 569
; 			 else{
	.dbline 571
; 			   // A, B, E and then F command transmissions
; 		  	   if (uart_tx_data0 == 0){
	lds R2,_uart_tx_data0
	tst R2
	brne L301
X167:
	.dbline 571
	.dbline 572
; 			   	  volume_ones1 = volume_ones;
	lds R2,_volume_ones
	sts _volume_ones1,R2
	.dbline 573
; 	   			  volume_tens1 = volume_tens;
	lds R2,_volume_tens
	sts _volume_tens1,R2
	.dbline 574
; 	   			  volume_hundreds1 = volume_hundreds;
	lds R2,_volume_hundreds
	sts _volume_hundreds1,R2
	.dbline 575
; 	   		  	  ext_volume_ones1 = ext_volume_ones;
	lds R2,_ext_volume_ones
	sts _ext_volume_ones1,R2
	.dbline 576
; 	   			  ext_volume_tens1 = ext_volume_tens;
	lds R2,_ext_volume_tens
	sts _ext_volume_tens1,R2
	.dbline 577
; 	   			  ext_volume_hundreds1 = ext_volume_hundreds;
	lds R2,_ext_volume_hundreds
	sts _ext_volume_hundreds1,R2
	.dbline 579
; 	   		  	  
; 				  UART0_transmit(POUND);
	ldi R16,35
	xcall _UART0_transmit
	.dbline 580
; 				  }
	xjmp L302
L301:
	.dbline 581
; 			   else if (uart_tx_data0 == 1){
	lds R24,_uart_tx_data0
	cpi R24,1
	brne L303
X168:
	.dbline 581
	.dbline 582
; 			   	  UART0_transmit(chA);
	ldi R16,65
	xcall _UART0_transmit
	.dbline 583
; 				  }
	xjmp L304
L303:
	.dbline 584
; 			   else if (uart_tx_data0 == 2){
	lds R24,_uart_tx_data0
	cpi R24,2
	brne L305
X169:
	.dbline 584
	.dbline 585
; 			   	  UART0_transmit(chB);
	ldi R16,66
	xcall _UART0_transmit
	.dbline 586
; 				  }
	xjmp L306
L305:
	.dbline 587
; 			   else if (uart_tx_data0 == 3){
	lds R24,_uart_tx_data0
	cpi R24,3
	brne L307
X170:
	.dbline 587
	.dbline 588
; 			   	  UART0_transmit(chC);
	ldi R16,67
	xcall _UART0_transmit
	.dbline 589
; 				  }
	xjmp L308
L307:
	.dbline 590
; 			   else if (uart_tx_data0 == 4){
	lds R24,_uart_tx_data0
	cpi R24,4
	brne L309
X171:
	.dbline 590
	.dbline 591
; 			   	  UART0_transmit(command3);	  // program number
	lds R16,_command3
	xcall _UART0_transmit
	.dbline 592
; 				  }
	xjmp L310
L309:
	.dbline 593
; 			   else if (uart_tx_data0 == 5){
	lds R24,_uart_tx_data0
	cpi R24,5
	brne L311
X172:
	.dbline 593
	.dbline 594
; 			   	  UART0_transmit(chE);
	ldi R16,69
	xcall _UART0_transmit
	.dbline 595
; 				  }
	xjmp L312
L311:
	.dbline 596
; 			   else if (uart_tx_data0 == 6){
	lds R24,_uart_tx_data0
	cpi R24,6
	brne L313
X173:
	.dbline 596
	.dbline 597
; 			   	  if (source == ASSIGNS)
	lds R2,_source
	tst R2
	brne L315
X174:
	.dbline 598
; 				   { 		 			 	  	 		 //Ali-Add
	.dbline 599
; 				    if (assign_source > 5)				 //Ali-Add
	ldi R24,5
	lds R2,_assign_source
	cp R24,R2
	brsh L317
X175:
	.dbline 600
; 				  	 UART0_transmit(assign_source-2); 	 //Ali-Add
	mov R16,R2
	subi R16,2
	xcall _UART0_transmit
	xjmp L314
L317:
	.dbline 602
; 				    else 								 //Ali-Add
; 				  	 UART0_transmit(assign_source);
	lds R16,_assign_source
	xcall _UART0_transmit
	.dbline 603
; 				   } 							   		 //Ali-Add
	xjmp L314
L315:
	.dbline 605
; 				  else
; 				   { 		 			 	  	 		 //Ali-Add
	.dbline 606
; 				    if (source > 5)				 		 //Ali-Add
	ldi R24,5
	lds R2,_source
	cp R24,R2
	brsh L319
X176:
	.dbline 607
; 				  	 UART0_transmit(source-2); 	 		 //Ali-Add
	mov R16,R2
	subi R16,2
	xcall _UART0_transmit
	xjmp L314
L319:
	.dbline 609
; 				    else 								 //Ali-Add
; 					 UART0_transmit(source);
	lds R16,_source
	xcall _UART0_transmit
	.dbline 610
; 				   } 							   		 //Ali-Add
	.dbline 611
; 				  }
	xjmp L314
L313:
	.dbline 612
; 			   else if (uart_tx_data0 == 7){
	lds R24,_uart_tx_data0
	cpi R24,7
	brne L321
X177:
	.dbline 612
	.dbline 613
; 			   	  if (source == ASSIGNS)
	lds R2,_source
	tst R2
	brne L323
X178:
	.dbline 614
; 				  	 UART0_transmit(assign_input);
	lds R16,_assign_input
	xcall _UART0_transmit
	xjmp L322
L323:
	.dbline 616
; 				  else 
; 				  	 UART0_transmit(input_number);
	lds R16,_input_number
	xcall _UART0_transmit
	.dbline 617
; 				  }
	xjmp L322
L321:
	.dbline 618
; 			   else if (uart_tx_data0 == 8){
	lds R24,_uart_tx_data0
	cpi R24,8
	brne L325
X179:
	.dbline 618
	.dbline 619
; 			   	  UART0_transmit(chF);
	ldi R16,70
	xcall _UART0_transmit
	.dbline 620
; 				  }
	xjmp L326
L325:
	.dbline 621
; 			   else if (uart_tx_data0 == 9){
	lds R24,_uart_tx_data0
	cpi R24,9
	brne L327
X180:
	.dbline 621
	.dbline 622
; 			   	  UART0_transmit(volume_hundreds1);
	lds R16,_volume_hundreds1
	xcall _UART0_transmit
	.dbline 623
; 				  }
	xjmp L328
L327:
	.dbline 624
; 			   else if (uart_tx_data0 == 10){
	lds R24,_uart_tx_data0
	cpi R24,10
	brne L329
X181:
	.dbline 624
	.dbline 625
; 			   	  UART0_transmit(volume_tens1);
	lds R16,_volume_tens1
	xcall _UART0_transmit
	.dbline 626
; 				  }
	xjmp L330
L329:
	.dbline 627
; 			   else if (uart_tx_data0 == 11){
	lds R24,_uart_tx_data0
	cpi R24,11
	brne L331
X182:
	.dbline 627
	.dbline 628
; 			   	  UART0_transmit(volume_ones1);
	lds R16,_volume_ones1
	xcall _UART0_transmit
	.dbline 629
; 				  }
	xjmp L332
L331:
	.dbline 630
; 			   else if (uart_tx_data0 == 12){
	lds R24,_uart_tx_data0
	cpi R24,12
	brne L333
X183:
	.dbline 630
	.dbline 631
; 			   	  UART0_transmit(ext_volume_hundreds1);
	lds R16,_ext_volume_hundreds1
	xcall _UART0_transmit
	.dbline 632
; 				  }
	xjmp L334
L333:
	.dbline 633
; 			   else if (uart_tx_data0 == 13){
	lds R24,_uart_tx_data0
	cpi R24,13
	brne L335
X184:
	.dbline 633
	.dbline 634
; 			   	  UART0_transmit(ext_volume_tens1);
	lds R16,_ext_volume_tens1
	xcall _UART0_transmit
	.dbline 635
; 				  }
	xjmp L336
L335:
	.dbline 636
; 			   else if (uart_tx_data0 == 14){
	lds R24,_uart_tx_data0
	cpi R24,14
	brne L337
X185:
	.dbline 636
	.dbline 637
; 			   	  UART0_transmit(ext_volume_ones1);
	lds R16,_ext_volume_ones1
	xcall _UART0_transmit
	.dbline 638
; 				  }
	xjmp L338
L337:
	.dbline 639
; 			   else if (uart_tx_data0 == 15){
	lds R24,_uart_tx_data0
	cpi R24,15
	brne L339
X186:
	.dbline 639
	.dbline 640
; 			   	  UART0_transmit(chG);
	ldi R16,71
	xcall _UART0_transmit
	.dbline 641
; 				  }
	xjmp L340
L339:
	.dbline 642
; 			   else if (uart_tx_data0 == 16){
	lds R24,_uart_tx_data0
	cpi R24,16
	brne L341
X187:
	.dbline 642
	.dbline 643
; 			   	  UART0_transmit(preset);
	lds R16,_preset
	xcall _UART0_transmit
	.dbline 644
; 				  }
	xjmp L342
L341:
	.dbline 646
; 				  
; 			   else if (uart_tx_data0 == 17){
	lds R24,_uart_tx_data0
	cpi R24,17
	brne L343
X188:
	.dbline 646
	.dbline 647
; 			   	  UART0_transmit(preset_selector);
	lds R16,_preset_selector
	xcall _UART0_transmit
	.dbline 648
; 				  }
	xjmp L344
L343:
	.dbline 649
; 			   else if (uart_tx_data0 == 18){
	lds R24,_uart_tx_data0
	cpi R24,18
	brne L345
X189:
	.dbline 649
	.dbline 650
; 			   	  UART0_transmit(chP);
	ldi R16,80
	xcall _UART0_transmit
	.dbline 651
; 				  }
	xjmp L346
L345:
	.dbline 652
; 			   else if (uart_tx_data0 == 19){
	lds R24,_uart_tx_data0
	cpi R24,19
	brne L347
X190:
	.dbline 652
	.dbline 653
; 			   	  if ((mode == MODE5) && (mode5_setup == SET3))
	lds R24,_mode
	cpi R24,5
	brne L349
X191:
	lds R24,_mode5_setup
	cpi R24,3
	brne L349
X192:
	.dbline 654
; 				  	 UART0_transmit(NO);  	 // prologic disable is NO
	clr R16
	xcall _UART0_transmit
	xjmp L348
L349:
	.dbline 655
; 				  else if (format == PCM)
	lds R24,_format
	cpi R24,1
	brne L351
X193:
	.dbline 656
; 				  	 UART0_transmit(prologic);
	lds R16,_prologic
	xcall _UART0_transmit
	xjmp L348
L351:
	.dbline 658
; 				  else
; 				  	 UART0_transmit(YES);	  // prologic is only used in PCM audio inputs
	ldi R16,1
	xcall _UART0_transmit
	.dbline 659
; 				  }
	xjmp L348
L347:
	.dbline 660
; 			   else if (uart_tx_data0 == 20){
	lds R24,_uart_tx_data0
	cpi R24,20
	brne L353
X194:
	.dbline 660
	.dbline 661
; 			   	  UART0_transmit(chX);
	ldi R16,88
	xcall _UART0_transmit
	.dbline 662
; 				  }
	xjmp L354
L353:
	.dbline 663
; 			   else if (uart_tx_data0 == 21){
	lds R24,_uart_tx_data0
	cpi R24,21
	brne L355
X195:
	.dbline 663
	.dbline 664
; 			   	  UART0_transmit(extended_bitstream_request);
	lds R16,_extended_bitstream_request
	xcall _UART0_transmit
	.dbline 665
; 				  }
	xjmp L356
L355:
	.dbline 666
; 			   else if (uart_tx_data0 == 22){
	lds R24,_uart_tx_data0
	cpi R24,22
	brne L357
X196:
	.dbline 666
	.dbline 667
; 			   	  UART0_transmit(DOLLAR);
	ldi R16,36
	xcall _UART0_transmit
	.dbline 668
; 				  }
	xjmp L358
L357:
	.dbline 669
; 			   else{
	.dbline 670
; 			   	  uart_tx_data0 = 0;
	clr R2
	sts _uart_tx_data0,R2
	.dbline 671
; 				  uart_byte0 = uart_byte0_next;
	lds R2,_uart_byte0_next
	sts _uart_byte0,R2
	.dbline 672
; 				  }
L358:
L356:
L354:
L348:
L346:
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
L322:
L314:
L312:
L310:
L308:
L306:
L304:
L302:
	.dbline 673
; 				}
L221:
	.dbline 674
; 			}
L31:
	.dbline 675
; 	   }
L29:
	.dbline 676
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
	.dbline 680
; }
; /****************************************************************/
; unsigned char UART0_receive(void)
; {
	.dbline 685
;  unsigned char i;
;  unsigned char dummy;
;  
; 	/* wait for data to be recieved */
; 	if ((UCSR0A & 0x80) != 0){	//RXC0 is bit 7
	sbis 0xb,7
	rjmp L360
X205:
	.dbline 685
	.dbline 687
; 		/* get and return received data from buffer */
; 		if ((UCSR0A & 0x1C) == 0){ //Checking for Parity, Framing and Buffer Errors
	in R24,0xb
	andi R24,28
	brne L362
X206:
	.dbline 687
	.dbline 688
; 		   i = UDR0;
	in R10,0xc
	.dbline 689
; 		   uart_received0++;
	lds R24,_uart_received0
	subi R24,255    ; addi 1
	sts _uart_received0,R24
	.dbline 690
; 		   }
	xjmp L363
L362:
	.dbline 691
; 		else{
	.dbline 692
; 			dummy = UDR0;
	in R12,0xc
	.dbline 694
; 			//SIEMENS8_lcd_display(error);
; 			UART0_RX_RESET();			//restart UART0 receiver
	xcall _UART0_RX_RESET
	.dbline 695
; 			}
L363:
	.dbline 696
; 	}
L360:
	.dbline 697
;  return i;
	mov R16,R10
	.dbline -2
L359:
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
	.dbline 701
; }
; /****************************************************************/
; void UART0_transmit(unsigned char data)
; {
	.dbline 702
;  if ((UCSR0A & 0x20) != 0){	  // UDRE0 is bit 5, buffer is empty?
	sbis 0xb,5
	rjmp L365
X207:
	.dbline 702
	.dbline 703
; 	UDR0 = data;
	out 0xc,R16
	.dbline 704
; 	uart_tx_data0++;
	lds R24,_uart_tx_data0
	subi R24,255    ; addi 1
	sts _uart_tx_data0,R24
	.dbline 706
; 	//com_counter0 = 0;
; 	}
L365:
	.dbline -2
L364:
	.dbline 0 ; func end
	ret
	.dbsym r data 16 c
	.dbend
	.dbfunc e UART0_RX_RESET _UART0_RX_RESET fV
	.even
_UART0_RX_RESET::
	.dbline -1
	.dbline 710
; }
; /****************************************************************/
; void UART0_RX_RESET(void)
; {
	.dbline 711
;  UCSR0B &= ~0x10;			//disable RXEN
	cbi 0xa,4
	.dbline 712
;  wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 713
;  UCSR0B |= 0x10;			//enable RXEN
	sbi 0xa,4
	.dbline -2
L367:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e UART0_receive_buffer _UART0_receive_buffer fV
;           data -> R16
	.even
_UART0_receive_buffer::
	.dbline -1
	.dbline 717
; }		
; /*************************************************************/
; void UART0_receive_buffer(unsigned char data)
; {
	.dbline 718
;  if (uart_received0 != 0){
	lds R2,_uart_received0
	tst R2
	breq L369
X208:
	.dbline 718
	.dbline 719
;  	uart_received0--;
	mov R24,R2
	subi R24,1
	sts _uart_received0,R24
	.dbline 720
; 	uart_new_data_sorted0++;
	lds R24,_uart_new_data_sorted0
	subi R24,255    ; addi 1
	sts _uart_new_data_sorted0,R24
	.dbline 721
;  	if (uart_rx_index0 == UART_RECEIVE_BUFFER){
	lds R24,_uart_rx_index0
	cpi R24,64
	brne L371
X209:
	.dbline 721
	.dbline 722
;  	   uart_rx_index0 = 0;
	clr R2
	sts _uart_rx_index0,R2
	.dbline 723
; 	   uart_rx_buffer0[uart_rx_index0] = data;
	ldi R24,<_uart_rx_buffer0
	ldi R25,>_uart_rx_buffer0
	mov R30,R2
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R16
	.dbline 724
; 	   }
	xjmp L372
L371:
	.dbline 725
;  	else{
	.dbline 726
;  	   uart_rx_index0++;
	lds R24,_uart_rx_index0
	subi R24,255    ; addi 1
	sts _uart_rx_index0,R24
	.dbline 727
; 	   uart_rx_buffer0[uart_rx_index0] = data;
	ldi R24,<_uart_rx_buffer0
	ldi R25,>_uart_rx_buffer0
	lds R30,_uart_rx_index0
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R16
	.dbline 728
; 	   }
L372:
	.dbline 729
; 	}
L369:
	.dbline -2
L368:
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
	.dbline 734
; }
; 
; /*************************************************************/
; void UART0_translate(unsigned char *data_buffer)
; {
	.dbline 735
;  unsigned char index2=0;
	clr R10
	.dbline 736
;  unsigned char i = 0;
	clr R20
	.dbline 739
;    
;  
;   if ((uart_new_data_sorted0 != 0) && (uart_sort_data0 == NO)){
	lds R2,_uart_new_data_sorted0
	tst R2
	brne X284
	xjmp L374
X284:
X210:
	lds R2,_uart_sort_data0
	tst R2
	breq X285
	xjmp L374
X285:
X211:
	.dbline 739
	.dbline 740
;  	com_counter0 = 0;
	clr R2
	clr R3
	sts _com_counter0+1,R3
	sts _com_counter0,R2
	.dbline 741
; 	uart_new_data_sorted0--;
	lds R24,_uart_new_data_sorted0
	subi R24,1
	sts _uart_new_data_sorted0,R24
	.dbline 742
; 	if ((uart_received_POUND0 == NO) && (*(data_buffer + translate_index0) == POUND)){
	lds R2,_uart_received_POUND0
	tst R2
	brne L376
X212:
	lds R30,_translate_index0
	clr R31
	add R30,R16
	adc R31,R17
	ldd R24,z+0
	cpi R24,35
	brne L376
X213:
	.dbline 742
	.dbline 744
; 		 	//POUND_index = data_buffer + translate_index0;	   // hold index for sorting purposes
; 			uart_received_POUND0 = YES;
	ldi R24,1
	sts _uart_received_POUND0,R24
	.dbline 745
; 			rx_index_temp0 = 0;
	clr R2
	sts _rx_index_temp0,R2
	.dbline 746
; 			if (translate_index0 == UART_RECEIVE_BUFFER)
	lds R24,_translate_index0
	cpi R24,64
	brne L378
X214:
	.dbline 747
; 			   translate_index0 = 0;
	sts _translate_index0,R2
	xjmp L375
L378:
	.dbline 749
; 			else
; 			   translate_index0++;
	lds R24,_translate_index0
	subi R24,255    ; addi 1
	sts _translate_index0,R24
	.dbline 750
; 			}
	xjmp L375
L376:
	.dbline 751
; 	else if ((uart_received_DOLLAR0 == NO) && (uart_received_POUND0 == YES)){
	lds R2,_uart_received_DOLLAR0
	tst R2
	breq X286
	xjmp L380
X286:
X215:
	lds R24,_uart_received_POUND0
	cpi R24,1
	breq X287
	xjmp L380
X287:
X216:
	.dbline 751
	.dbline 752
; 	   if (*(data_buffer + translate_index0) == DOLLAR){
	lds R30,_translate_index0
	clr R31
	add R30,R16
	adc R31,R17
	ldd R24,z+0
	cpi R24,36
	brne L382
X217:
	.dbline 752
	.dbline 754
; 		 	//DOLLAR_index = data_buffer + translate_index0;	   // hold index for sorting purposes
; 			uart_received_DOLLAR0 = YES;
	ldi R24,1
	sts _uart_received_DOLLAR0,R24
	.dbline 755
; 			uart_sort_data0 = YES;		 					   // dollar has been received sort data
	sts _uart_sort_data0,R24
	.dbline 756
; 			if (translate_index0 == UART_RECEIVE_BUFFER)
	lds R24,_translate_index0
	cpi R24,64
	brne L384
X218:
	.dbline 757
; 			   translate_index0 = 0;
	clr R2
	sts _translate_index0,R2
	xjmp L375
L384:
	.dbline 759
; 			else
; 			   translate_index0++;
	lds R24,_translate_index0
	subi R24,255    ; addi 1
	sts _translate_index0,R24
	.dbline 760
; 			}
	xjmp L375
L382:
	.dbline 761
; 		else{
	.dbline 762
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
	.dbline 763
; 			rx_index_temp0++;
	lds R24,_rx_index_temp0
	subi R24,255    ; addi 1
	sts _rx_index_temp0,R24
	.dbline 764
; 			if (translate_index0 == UART_RECEIVE_BUFFER)
	lds R24,_translate_index0
	cpi R24,64
	brne L386
X219:
	.dbline 765
; 			   translate_index0 = 0;
	clr R2
	sts _translate_index0,R2
	xjmp L375
L386:
	.dbline 767
; 			else
; 			   translate_index0++;
	lds R24,_translate_index0
	subi R24,255    ; addi 1
	sts _translate_index0,R24
	.dbline 768
; 			}
	.dbline 769
;     	}
	xjmp L375
L380:
	.dbline 771
; 	
; 	else{
	.dbline 772
; 		 if (translate_index0 == UART_RECEIVE_BUFFER)
	lds R24,_translate_index0
	cpi R24,64
	brne L388
X220:
	.dbline 773
; 	   	 	translate_index0 = 0;
	clr R2
	sts _translate_index0,R2
	xjmp L375
L388:
	.dbline 775
; 		else
; 	   		translate_index0++;
	lds R24,_translate_index0
	subi R24,255    ; addi 1
	sts _translate_index0,R24
	.dbline 776
; 		}
	.dbline 777
; 	}
	xjmp L375
L374:
	.dbline 779
; 	
; 	else{
	.dbline 780
; 	  if ((uart_received_POUND0 == YES) && (uart_received_DOLLAR0 == YES)){
	lds R24,_uart_received_POUND0
	cpi R24,1
	breq X288
	xjmp L390
X288:
X221:
	lds R24,_uart_received_DOLLAR0
	cpi R24,1
	breq X289
	xjmp L390
X289:
X222:
	.dbline 780
	.dbline 781
; 	   uart_received_POUND0 = NO;
	clr R2
	sts _uart_received_POUND0,R2
	.dbline 782
; 	   uart_received_DOLLAR0 = NO;
	sts _uart_received_DOLLAR0,R2
	.dbline 783
; 	   uart_sort_data0 = NO;
	sts _uart_sort_data0,R2
	.dbline 784
; 	   if ((rx_buffer[0] == chA) && (rx_buffer[2] == chB) && (rx_buffer[4] == chC) && (rx_buffer[7] == chD) && (rx_buffer[9] == chR) && (rx_buffer[11] == chT)){  
	lds R24,_rx_buffer
	cpi R24,65
	breq X290
	xjmp L392
X290:
X223:
	lds R24,_rx_buffer+2
	cpi R24,66
	breq X291
	xjmp L392
X291:
X224:
	lds R24,_rx_buffer+4
	cpi R24,67
	breq X292
	xjmp L392
X292:
X225:
	lds R24,_rx_buffer+7
	cpi R24,68
	breq X293
	xjmp L392
X293:
X226:
	lds R24,_rx_buffer+9
	cpi R24,82
	breq X294
	xjmp L392
X294:
X227:
	lds R24,_rx_buffer+11
	cpi R24,84
	breq X295
	xjmp L392
X295:
X228:
	.dbline 784
	.dbline 785
; 		   	  format1 = rx_buffer[1];
	lds R2,_rx_buffer+1
	sts _format1,R2
	.dbline 786
; 			  configuration1 = rx_buffer[3];
	lds R2,_rx_buffer+3
	sts _configuration1,R2
	.dbline 787
; 			  dialnorm1 = rx_buffer[6];
	lds R2,_rx_buffer+6
	sts _dialnorm1,R2
	.dbline 788
; 			  mixlevel1 = rx_buffer[8];
	lds R2,_rx_buffer+8
	sts _mixlevel1,R2
	.dbline 789
; 			  frame_rate1 = rx_buffer[10];
	lds R2,_rx_buffer+10
	sts _frame_rate1,R2
	.dbline 790
; 			  data_rate1 = rx_buffer[12];
	lds R2,_rx_buffer+12
	sts _data_rate1,R2
	.dbline 791
; 			  mode_select1 = rx_buffer[17];
	lds R2,_rx_buffer+17
	sts _mode_select1,R2
	.dbline 792
; 			  if (rx_buffer[13] == chX){
	lds R24,_rx_buffer+13
	cpi R24,88
	breq X296
	xjmp L406
X296:
X229:
	.dbline 792
	.dbline 793
; 			  	 extended_bitstream_request_rec = rx_buffer[14];
	lds R2,_rx_buffer+14
	sts _extended_bitstream_request_rec,R2
	.dbline 794
; 				 if (extended_bitstream_request_rec == chA)
	mov R24,R2
	cpi R24,65
	brne L410
X230:
	.dbline 795
; 				 	dolbybitstream1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _dolbybitstream1,R2
L410:
	.dbline 796
; 				 if (extended_bitstream_request_rec == chB)
	lds R24,_extended_bitstream_request_rec
	cpi R24,66
	brne L413
X231:
	.dbline 797
; 				 	dolbysurround1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _dolbysurround1,R2
L413:
	.dbline 798
;                  if (extended_bitstream_request_rec == chC)
	lds R24,_extended_bitstream_request_rec
	cpi R24,67
	brne L416
X232:
	.dbline 799
; 				 	centermix1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _centermix1,R2
L416:
	.dbline 800
; 				 if (extended_bitstream_request_rec == chD)
	lds R24,_extended_bitstream_request_rec
	cpi R24,68
	brne L419
X233:
	.dbline 801
; 				 	surroundmix1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _surroundmix1,R2
L419:
	.dbline 802
; 				 if (extended_bitstream_request_rec == chE)
	lds R24,_extended_bitstream_request_rec
	cpi R24,69
	brne L422
X234:
	.dbline 803
; 				 	rfovermodulation1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _rfovermodulation1,R2
L422:
	.dbline 808
; 				 //if (extended_bitstream_request_rec == chF)
; 				 //	begingain1 = rx_buffer[15];
; 				 //if (extended_bitstream_request_rec == chG)
; 				 //	endgain1 = rx_buffer[15];
; 				 if (extended_bitstream_request_rec == chH)
	lds R24,_extended_bitstream_request_rec
	cpi R24,72
	brne L425
X235:
	.dbline 809
; 				 	roomtype1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _roomtype1,R2
L425:
	.dbline 810
; 				 if (extended_bitstream_request_rec == chI)
	lds R24,_extended_bitstream_request_rec
	cpi R24,73
	brne L428
X236:
	.dbline 811
; 				 	samplerate1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _samplerate1,R2
L428:
	.dbline 812
; 				 if (extended_bitstream_request_rec == chJ)
	lds R24,_extended_bitstream_request_rec
	cpi R24,74
	brne L431
X237:
	.dbline 813
; 				 	bitdepth1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _bitdepth1,R2
L431:
	.dbline 814
; 				 if (extended_bitstream_request_rec == chK)
	lds R24,_extended_bitstream_request_rec
	cpi R24,75
	brne L434
X238:
	.dbline 815
; 				 	ltrtsurround1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _ltrtsurround1,R2
L434:
	.dbline 816
;                  if (extended_bitstream_request_rec == chL)
	lds R24,_extended_bitstream_request_rec
	cpi R24,76
	brne L437
X239:
	.dbline 817
; 				 	ltrtcenter1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _ltrtcenter1,R2
L437:
	.dbline 818
; 				 if (extended_bitstream_request_rec == chM)
	lds R24,_extended_bitstream_request_rec
	cpi R24,77
	brne L440
X240:
	.dbline 819
; 				 	stereodownmix1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _stereodownmix1,R2
L440:
	.dbline 820
; 				 if (extended_bitstream_request_rec == chN)
	lds R24,_extended_bitstream_request_rec
	cpi R24,78
	brne L443
X241:
	.dbline 821
; 				 	lorocenter1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _lorocenter1,R2
L443:
	.dbline 822
; 				 if (extended_bitstream_request_rec == chO)
	lds R24,_extended_bitstream_request_rec
	cpi R24,79
	brne L446
X242:
	.dbline 823
; 				 	lorosurround1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _lorosurround1,R2
L446:
	.dbline 824
; 				 if (extended_bitstream_request_rec == chP)
	lds R24,_extended_bitstream_request_rec
	cpi R24,80
	brne L449
X243:
	.dbline 825
; 				 	dolbysurroundex1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _dolbysurroundex1,R2
L449:
	.dbline 826
; 				 if (extended_bitstream_request_rec == chQ)
	lds R24,_extended_bitstream_request_rec
	cpi R24,81
	brne L452
X244:
	.dbline 827
; 				 	dolbyheadphone1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _dolbyheadphone1,R2
L452:
	.dbline 828
; 				 if (extended_bitstream_request_rec == chR)
	lds R24,_extended_bitstream_request_rec
	cpi R24,82
	brne L455
X245:
	.dbline 829
; 				 	adconverter1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _adconverter1,R2
L455:
	.dbline 830
; 				 if (extended_bitstream_request_rec == chS)
	lds R24,_extended_bitstream_request_rec
	cpi R24,83
	brne L458
X246:
	.dbline 831
; 				 	dynamicrange1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _dynamicrange1,R2
L458:
	.dbline 832
; 				 if (extended_bitstream_request_rec == chT)
	lds R24,_extended_bitstream_request_rec
	cpi R24,84
	brne L461
X247:
	.dbline 833
; 				 	compression1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _compression1,R2
L461:
	.dbline 834
; 				 if (extended_bitstream_request_rec == chU)
	lds R24,_extended_bitstream_request_rec
	cpi R24,85
	brne L464
X248:
	.dbline 835
; 				 	originalbitstream1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _originalbitstream1,R2
L464:
	.dbline 836
;                  if (extended_bitstream_request_rec == chV)
	lds R24,_extended_bitstream_request_rec
	cpi R24,86
	brne L467
X249:
	.dbline 837
; 				 	copyright1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _copyright1,R2
L467:
	.dbline 838
; 				 if (extended_bitstream_request_rec == chW)
	lds R24,_extended_bitstream_request_rec
	cpi R24,87
	brne L470
X250:
	.dbline 839
; 				 	dchighpass1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _dchighpass1,R2
L470:
	.dbline 840
; 				 if (extended_bitstream_request_rec == chX)
	lds R24,_extended_bitstream_request_rec
	cpi R24,88
	brne L473
X251:
	.dbline 841
; 				 	bandwidthlowpass1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _bandwidthlowpass1,R2
L473:
	.dbline 842
; 				 if (extended_bitstream_request_rec == chY)
	lds R24,_extended_bitstream_request_rec
	cpi R24,89
	brne L476
X252:
	.dbline 843
; 				 	lfelowpass1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _lfelowpass1,R2
L476:
	.dbline 844
; 				 if (extended_bitstream_request_rec == chZ)
	lds R24,_extended_bitstream_request_rec
	cpi R24,90
	brne L479
X253:
	.dbline 845
; 				 	surround3dbattn1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _surround3dbattn1,R2
L479:
	.dbline 846
; 				 if (extended_bitstream_request_rec == chF)
	lds R24,_extended_bitstream_request_rec
	cpi R24,70
	brne L482
X254:
	.dbline 847
; 				 	surround90phase1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _surround90phase1,R2
L482:
	.dbline 850
; 				 			
; 				 //refresh = YES;
; 				 }
L406:
	.dbline 851
; 			  if (mode_select1 != mode){
	lds R2,_mode
	lds R3,_mode_select1
	cp R3,R2
	breq L485
X255:
	.dbline 851
	.dbline 852
; 			  	 uart_byte0 = SETUP_COM;
	ldi R24,5
	sts _uart_byte0,R24
	.dbline 853
; 				 }
L485:
	.dbline 854
; 			  if (format1 != format){
	lds R2,_format
	lds R3,_format1
	cp R3,R2
	breq L487
X256:
	.dbline 854
	.dbline 855
; 			  	 format = format1;
	mov R2,R3
	sts _format,R2
	.dbline 856
; 				 refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 857
; 				 }
L487:
	.dbline 858
; 			  if ((command3 == rx_buffer[5]) && (dialnorm1 != dialnorm)){ // command3 is the program number
	lds R2,_rx_buffer+5
	lds R3,_command3
	cp R3,R2
	brne L489
X257:
	lds R2,_dialnorm
	lds R3,_dialnorm1
	cp R3,R2
	breq L489
X258:
	.dbline 858
	.dbline 859
; 			  	 dialnorm = dialnorm1;
	mov R2,R3
	sts _dialnorm,R2
	.dbline 860
; 				 refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 861
; 			  	 }
L489:
	.dbline 862
; 			  if (configuration1 != configuration){
	lds R2,_configuration
	lds R3,_configuration1
	cp R3,R2
	breq L492
X259:
	.dbline 862
	.dbline 863
; 			  	 configuration = configuration1;
	mov R2,R3
	sts _configuration,R2
	.dbline 864
; 				 refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 865
; 			  	 }
L492:
	.dbline 866
; 			  if (mixlevel1 != mixlevel){
	lds R2,_mixlevel
	lds R3,_mixlevel1
	cp R3,R2
	breq L494
X260:
	.dbline 866
	.dbline 867
; 			  	 mixlevel = mixlevel1;
	mov R2,R3
	sts _mixlevel,R2
	.dbline 868
; 				 refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 869
; 			  	 }
L494:
	.dbline 870
; 			  if (frame_rate1 != frame_rate){
	lds R2,_frame_rate
	lds R3,_frame_rate1
	cp R3,R2
	breq L496
X261:
	.dbline 870
	.dbline 871
; 			  	 frame_rate = frame_rate1;
	mov R2,R3
	sts _frame_rate,R2
	.dbline 872
; 				 refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 873
; 			  	 }
L496:
	.dbline 874
; 			  if (data_rate1 != data_rate){
	lds R2,_data_rate
	lds R3,_data_rate1
	cp R3,R2
	breq L498
X262:
	.dbline 874
	.dbline 875
; 			  	 data_rate = data_rate1;
	mov R2,R3
	sts _data_rate,R2
	.dbline 876
; 				 refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 877
; 			  	 }
L498:
	.dbline 878
; 			  if (dolbybitstream1 != dolbybitstream){
	lds R2,_dolbybitstream
	lds R3,_dolbybitstream1
	cp R3,R2
	breq L500
X263:
	.dbline 878
	.dbline 879
; 			  	 dolbybitstream = dolbybitstream1;
	mov R2,R3
	sts _dolbybitstream,R2
	.dbline 880
; 				 refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 881
; 				 }
L500:
	.dbline 882
; 			  if (dolbysurround1 != dolbysurround){
	lds R2,_dolbysurround
	lds R3,_dolbysurround1
	cp R3,R2
	breq L502
X264:
	.dbline 882
	.dbline 883
; 			  	 dolbysurround = dolbysurround1;
	mov R2,R3
	sts _dolbysurround,R2
	.dbline 884
; 				 refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 885
; 				 }
L502:
	.dbline 886
; 			  if (centermix1 != centermix){
	lds R2,_centermix
	lds R3,_centermix1
	cp R3,R2
	breq L504
X265:
	.dbline 886
	.dbline 887
; 			  	 centermix = centermix1;
	mov R2,R3
	sts _centermix,R2
	.dbline 888
; 				 refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 889
; 				 }
L504:
	.dbline 890
; 			  if (surroundmix1 != surroundmix){
	lds R2,_surroundmix
	lds R3,_surroundmix1
	cp R3,R2
	breq L506
X266:
	.dbline 890
	.dbline 891
; 			  	 surroundmix = surroundmix1;
	mov R2,R3
	sts _surroundmix,R2
	.dbline 892
; 				 refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 893
; 				 }
L506:
	.dbline 894
; 			  if (rfovermodulation1 != rfovermodulation){
	lds R2,_rfovermodulation
	lds R3,_rfovermodulation1
	cp R3,R2
	breq L508
X267:
	.dbline 894
	.dbline 895
; 			  	 rfovermodulation = rfovermodulation1;
	mov R2,R3
	sts _rfovermodulation,R2
	.dbline 896
; 				 refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 897
; 				 }
L508:
	.dbline 898
; 			  if (begingain1 != begingain){
	lds R2,_begingain
	lds R3,_begingain1
	cp R3,R2
	breq L510
X268:
	.dbline 898
	.dbline 899
; 			  	 begingain = begingain1;
	mov R2,R3
	sts _begingain,R2
	.dbline 900
; 				 refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 901
; 				 }
L510:
	.dbline 902
; 			  if (endgain1 != endgain){
	lds R2,_endgain
	lds R3,_endgain1
	cp R3,R2
	breq L512
X269:
	.dbline 902
	.dbline 903
; 			  	 endgain = endgain1;
	mov R2,R3
	sts _endgain,R2
	.dbline 904
; 				 refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 905
; 				 }
L512:
	.dbline 906
; 			  if (roomtype1 != roomtype){
	lds R2,_roomtype
	lds R3,_roomtype1
	cp R3,R2
	breq L514
X270:
	.dbline 906
	.dbline 907
; 			  	 roomtype = roomtype1;
	mov R2,R3
	sts _roomtype,R2
	.dbline 908
; 				 refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 909
; 				 }
L514:
	.dbline 910
;               if (samplerate1 != samplerate){
	lds R2,_samplerate
	lds R3,_samplerate1
	cp R3,R2
	breq L516
X271:
	.dbline 910
	.dbline 911
; 			  	 samplerate = samplerate1;
	mov R2,R3
	sts _samplerate,R2
	.dbline 912
; 				 refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 913
; 				 }
L516:
	.dbline 915
; 			  
; 			  if (bitdepth1 != bitdepth){
	lds R2,_bitdepth
	lds R3,_bitdepth1
	cp R3,R2
	breq L518
X272:
	.dbline 915
	.dbline 916
; 			  	 bitdepth = bitdepth1;
	mov R2,R3
	sts _bitdepth,R2
	.dbline 917
; 				 refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 918
; 				 }	 	
L518:
	.dbline 920
; 			  
; 			  if (copyright1 != copyright){
	lds R2,_copyright
	lds R3,_copyright1
	cp R3,R2
	breq L520
X273:
	.dbline 920
	.dbline 921
; 			  	 copyright = copyright1;
	mov R2,R3
	sts _copyright,R2
	.dbline 922
; 				 refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 923
; 				 }
L520:
	.dbline 925
; 				
; 			  if (originalbitstream1 != originalbitstream){
	lds R2,_originalbitstream
	lds R3,_originalbitstream1
	cp R3,R2
	breq L525
X274:
	.dbline 925
	.dbline 926
; 			  	 originalbitstream = originalbitstream1;
	mov R2,R3
	sts _originalbitstream,R2
	.dbline 927
; 				 refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 928
; 				 }
	xjmp L525
L524:
	.dbline 930
; 				 	 			 
; 			  while (i < RX_BUFFER){
	.dbline 931
; 			 	   rx_buffer[i] = 0;
	ldi R24,<_rx_buffer
	ldi R25,>_rx_buffer
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 932
; 				   i++;
	inc R20
	.dbline 933
; 				   }
L525:
	.dbline 930
	cpi R20,19
	brlo L524
X275:
	.dbline 934
; 			  }
	xjmp L391
L392:
	.dbline 936
; 	   
; 	   else if ((rx_buffer[0] == chA) && (rx_buffer[2] == chB) && (rx_buffer[4] == chI)){  
	lds R24,_rx_buffer
	cpi R24,65
	breq X297
	xjmp L527
X297:
X276:
	lds R24,_rx_buffer+2
	cpi R24,66
	brne L527
X277:
	lds R24,_rx_buffer+4
	cpi R24,73
	brne L527
X278:
	.dbline 936
	.dbline 937
; 		   	  format1 = rx_buffer[1];
	lds R2,_rx_buffer+1
	sts _format1,R2
	.dbline 938
; 			  configuration1 = rx_buffer[3];
	lds R2,_rx_buffer+3
	sts _configuration1,R2
	.dbline 939
; 			  reference_lock = rx_buffer[5] - 0x30;
	lds R24,_rx_buffer+5
	subi R24,48
	sts _reference_lock,R24
	.dbline 940
; 			  if (format1 != format){
	lds R2,_format
	lds R3,_format1
	cp R3,R2
	breq L534
X279:
	.dbline 940
	.dbline 941
; 			  	 format = format1;
	mov R2,R3
	sts _format,R2
	.dbline 942
; 				 refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 943
; 				 }
L534:
	.dbline 944
; 			  if (configuration1 != configuration){
	lds R2,_configuration
	lds R3,_configuration1
	cp R3,R2
	breq L539
X280:
	.dbline 944
	.dbline 945
; 			  	 configuration = configuration1;
	mov R2,R3
	sts _configuration,R2
	.dbline 946
; 				 refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 947
; 			  	 }
	xjmp L539
L538:
	.dbline 949
; 			  
; 			  while (i < RX_BUFFER){
	.dbline 950
; 			 	   rx_buffer[i] = 0;
	ldi R24,<_rx_buffer
	ldi R25,>_rx_buffer
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 951
; 				   i++;
	inc R20
	.dbline 952
; 				   }
L539:
	.dbline 949
	cpi R20,19
	brlo L538
X281:
	.dbline 953
; 			  }
	xjmp L391
L527:
	.dbline 973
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
	.dbline 974
; 			 uart_received_POUND0 = NO;
	clr R2
	sts _uart_received_POUND0,R2
	.dbline 975
; 	   		 uart_received_DOLLAR0 = NO;
	sts _uart_received_DOLLAR0,R2
	.dbline 976
; 	   		 uart_sort_data0 = NO;
	sts _uart_sort_data0,R2
	.dbline 977
; 			 rx_index_temp0 = 0;
	sts _rx_index_temp0,R2
	xjmp L542
L541:
	.dbline 978
; 	    	 while (i < RX_BUFFER){
	.dbline 979
; 			 	   rx_buffer[i] = 0;
	ldi R24,<_rx_buffer
	ldi R25,>_rx_buffer
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 980
; 				   i++;
	inc R20
	.dbline 981
; 				   }
L542:
	.dbline 978
	cpi R20,19
	brlo L541
X282:
	.dbline 982
; 			 }
	.dbline 983
; 		}
	xjmp L391
L390:
	.dbline 985
; 		
; 	  else if (uart_received_POUND0 != YES){
	lds R24,_uart_received_POUND0
	cpi R24,1
	breq L544
X283:
	.dbline 985
	.dbline 986
; 	   uart_received_POUND0 = NO;
	clr R2
	sts _uart_received_POUND0,R2
	.dbline 987
; 	   uart_received_DOLLAR0 = NO;
	sts _uart_received_DOLLAR0,R2
	.dbline 988
; 	   uart_sort_data0 = NO;
	sts _uart_sort_data0,R2
	.dbline 989
; 	   rx_index_temp0 = 0;
	sts _rx_index_temp0,R2
	.dbline 990
; 	   }
L544:
L391:
	.dbline 991
; 	}
L375:
	.dbline -2
L373:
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
	.dbline 995
; }
; /***************************************************************/
; void UART0_com_check(void)
; {
	.dbline 996
;  	if (com_counter0 != Communication_Counter)
	lds R24,_com_counter0
	lds R25,_com_counter0+1
	cpi R24,112
	ldi R30,23
	cpc R25,R30
	breq L547
X298:
	.dbline 997
; 	   com_counter0++;
	adiw R24,1
	sts _com_counter0+1,R25
	sts _com_counter0,R24
	xjmp L548
L547:
	.dbline 998
; 	else{
	.dbline 999
; 	   com_counter0 = 0;	   //start the com counter
	clr R2
	clr R3
	sts _com_counter0+1,R3
	sts _com_counter0,R2
	.dbline 1000
; 	   information_refresh = YES;
	ldi R24,1
	sts _information_refresh,R24
	.dbline 1003
; 	   //uart_tx_data0 = 0;
; 	   //uart_received_DOLLAR0 = YES;
; 	   SIEMENS8_lcd_display(no_com0);
	ldi R16,<_no_com0
	ldi R17,>_no_com0
	xcall _SIEMENS8_lcd_display
	.dbline 1004
; 	   }
L548:
	.dbline -2
L546:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e UART1_transmit_counter _UART1_transmit_counter fV
	.even
_UART1_transmit_counter::
	.dbline -1
	.dbline 1009
; } 
; 
; /***************************************************************/
; void UART1_transmit_counter(void)
; {
	.dbline 1010
;  if (data_available1 == YES){
	lds R24,_data_available1
	cpi R24,1
	breq X308
	xjmp L550
X308:
X299:
	.dbline 1010
	.dbline 1011
;  	if (transmit_counter1 != Transmit_Counter)
	lds R24,_transmit_counter1
	lds R25,_transmit_counter1+1
	cpi R24,25
	ldi R30,0
	cpc R25,R30
	breq L552
X300:
	.dbline 1012
; 	   transmit_counter1++;
	adiw R24,1
	sts _transmit_counter1+1,R25
	sts _transmit_counter1,R24
	xjmp L553
L552:
	.dbline 1013
; 	else{
	.dbline 1014
; 	   transmit_counter1 = 0;	   //start the transmit counter
	clr R2
	clr R3
	sts _transmit_counter1+1,R3
	sts _transmit_counter1,R2
	.dbline 1015
; 	   com_counter1 = 0;
	sts _com_counter1+1,R3
	sts _com_counter1,R2
	.dbline 1016
; 	   if (uart_byte1 == 0){
	lds R2,_uart_byte1
	tst R2
	brne L554
X301:
	.dbline 1016
	.dbline 1018
; 	   	  //PORTD |= 0x10; 	   	   // turn on transmit mode
; 	   	  UART1_transmit(sdi_data_out1);
	lds R16,_sdi_data_out1
	xcall _UART1_transmit
	.dbline 1019
; 		  uart_byte1 = 1;
	ldi R24,1
	sts _uart_byte1,R24
	.dbline 1020
; 		  }
	xjmp L555
L554:
	.dbline 1022
; 	   
; 	   else if (uart_byte1 == 1){
	lds R24,_uart_byte1
	cpi R24,1
	brne L556
X302:
	.dbline 1022
	.dbline 1023
; 	   	  if (sdi_check == 0)
	lds R2,_sdi_check
	tst R2
	brne L558
X303:
	.dbline 1024
; 		  	 UART1_transmit(SDI_BOARD_AVAILABLE);
	ldi R16,8
	xcall _UART1_transmit
	xjmp L559
L558:
	.dbline 1026
; 		  else
; 		  	 UART1_transmit(sdi_data_out2);
	lds R16,_sdi_data_out2
	xcall _UART1_transmit
L559:
	.dbline 1033
; 		  
; 		  //while ((UCSR1A & 0x20) == 0)	  // UDRE0 is bit 5, buffer is empty?
; 		  //		;
; 		  
; 		  //wait_ms(15);
; 		  //PORTD &= ~0x10; 	   	   // turn off transmit mode
; 	      uart_byte1 = 0;
	clr R2
	sts _uart_byte1,R2
	.dbline 1034
; 		  data_available1 = NO;
	sts _data_available1,R2
	.dbline 1036
; 		  
; 		  if (sdi_check == 0){
	lds R2,_sdi_check
	tst R2
	brne L560
X304:
	.dbline 1036
	.dbline 1037
; 		  	 sdi_check_counter++;
	lds R24,_sdi_check_counter
	subi R24,255    ; addi 1
	sts _sdi_check_counter,R24
	.dbline 1038
; 		  	 if (sdi_check_counter == 10){
	cpi R24,10
	brne L562
X305:
	.dbline 1038
	.dbline 1039
; 			 	sdi_check = 1;
	ldi R24,1
	sts _sdi_check,R24
	.dbline 1040
; 				if (analog_available == YES)
	lds R24,_analog_available
	cpi R24,1
	brne L564
X306:
	.dbline 1041
; 				   audio_source_max = ANALOG;
	ldi R24,3
	sts _audio_source_max,R24
	xjmp L565
L564:
	.dbline 1043
; 				else
; 					audio_source_max = AES110;
	ldi R24,2
	sts _audio_source_max,R24
L565:
	.dbline 1044
; 				uart_byte1 = 3;
	ldi R24,3
	sts _uart_byte1,R24
	.dbline 1045
; 				sdi_available = NO;
	clr R2
	sts _sdi_available,R2
	.dbline 1046
; 				if (source > AES110)
	ldi R24,2
	lds R2,_source
	cp R24,R2
	brsh L566
X307:
	.dbline 1047
; 				   source = AES75;
	ldi R24,1
	sts _source,R24
L566:
	.dbline 1048
; 				}	
L562:
	.dbline 1049
; 		  	 }
L560:
	.dbline 1050
; 		  }
L556:
L555:
	.dbline 1052
; 
; 		}
L553:
	.dbline 1053
; 	}
L550:
	.dbline -2
L549:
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
	.dbline 1057
; }
; /****************************************************************/
; unsigned char UART1_receive(void)
; {
	.dbline 1062
;  unsigned char i;
;  unsigned char dummy;
;  
; 	/* wait for data to be recieved */
; 	if ((UCSR1A & 0x80) != 0){	//RXC0 is bit 7
	lds R2,155
	sbrs R2,7
	rjmp L569
X309:
	.dbline 1062
	.dbline 1064
; 		/* get and return received data from buffer */
; 		if ((UCSR1A & 0x1C) == 0){ //Checking for Parity, Framing and Buffer Errors
	lds R24,155
	andi R24,28
	brne L571
X310:
	.dbline 1064
	.dbline 1065
; 		   i = UDR1;
	lds R10,156
	.dbline 1066
; 		   uart_received1++;
	lds R24,_uart_received1
	subi R24,255    ; addi 1
	sts _uart_received1,R24
	.dbline 1068
; 		   //SIEMENS8_lcd_display(com_good);
; 		   com_counter1 = 0;
	clr R2
	clr R3
	sts _com_counter1+1,R3
	sts _com_counter1,R2
	.dbline 1069
; 		   }
	xjmp L572
L571:
	.dbline 1070
; 		else{
	.dbline 1071
; 			dummy = UDR1;
	lds R12,156
	.dbline 1073
; 			//SIEMENS8_lcd_display(error);
; 			UART1_RX_RESET();			//restart UART0 receiver
	xcall _UART1_RX_RESET
	.dbline 1074
; 			}
L572:
	.dbline 1075
; 	}
L569:
	.dbline 1076
;  return i;
	mov R16,R10
	.dbline -2
L568:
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
	.dbline 1080
; }
; /****************************************************************/
; void UART1_transmit(unsigned char data)
; {
	.dbline 1081
;  if ((UCSR1A & 0x20) != 0){	  // UDRE0 is bit 5, buffer is empty?
	lds R2,155
	sbrs R2,5
	rjmp L574
X311:
	.dbline 1081
	.dbline 1082
; 	UDR1 = data;
	sts 156,R16
	.dbline 1084
; 	//uart_tx_data1++;
; 	}
L574:
	.dbline -2
L573:
	.dbline 0 ; func end
	ret
	.dbsym r data 16 c
	.dbend
	.dbfunc e UART1_RX_RESET _UART1_RX_RESET fV
	.even
_UART1_RX_RESET::
	.dbline -1
	.dbline 1088
; }
; /****************************************************************/
; void UART1_RX_RESET(void)
; {
	.dbline 1089
;  UCSR1B &= ~0x10;			//disable RXEN
	lds R24,154
	andi R24,239
	sts 154,R24
	.dbline 1090
;  wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 1091
;  UCSR1B |= 0x10;			//enable RXEN
	lds R24,154
	ori R24,16
	sts 154,R24
	.dbline -2
L576:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e UART1_translate _UART1_translate fV
;          data1 -> R16
	.even
_UART1_translate::
	.dbline -1
	.dbline 1095
; }		
; /*************************************************************/
; void UART1_translate(unsigned char data1)
; {
	.dbline 1096
;  if ((data_available1 == NO) && (sdi_check == 0)){
	lds R2,_data_available1
	tst R2
	brne L578
X312:
	lds R2,_sdi_check
	tst R2
	brne L578
X313:
	.dbline 1096
	.dbline 1097
;   	if (uart_received1 != 0){
	lds R2,_uart_received1
	tst R2
	brne X496
	xjmp L579
X496:
X314:
	.dbline 1097
	.dbline 1098
;  	   data_available1 = YES;
	ldi R24,1
	sts _data_available1,R24
	.dbline 1099
; 	   uart_received1 = 0;
	clr R2
	sts _uart_received1,R2
	.dbline 1101
; 
;    	   if ((data1 & 0xE0) != 0){
	mov R24,R16
	andi R24,224
	brne X497
	xjmp L579
X497:
X315:
	.dbline 1101
	.dbline 1102
; 		 sdi_check = 1;	 // sdi board is available
	ldi R24,1
	sts _sdi_check,R24
	.dbline 1104
; //Ali-Rem  		 audio_source_max = SDI34;
;  		 audio_source_max = SDI78; //Ali-Add
	ldi R24,7
	sts _audio_source_max,R24
	.dbline 1105
; 		 sdi_available = YES;
	ldi R24,1
	sts _sdi_available,R24
	.dbline 1106
; 		 }
	.dbline 1107
; 	   }
	.dbline 1108
;     }
	xjmp L579
L578:
	.dbline 1110
;  
;   else if (uart_received1 != 0){
	lds R2,_uart_received1
	tst R2
	brne X498
	xjmp L584
X498:
X316:
	.dbline 1110
	.dbline 1111
;       data_available1 = YES;
	ldi R24,1
	sts _data_available1,R24
	.dbline 1112
; 	  uart_received1 = 0;
	clr R2
	sts _uart_received1,R2
	.dbline 1114
; 	  
; 	  if ((data1 & BIT6) == 0){
	sbrc R16,6
	rjmp L586
X317:
	.dbline 1114
	.dbline 1115
; 	   	 if (HD_SD == SD)
	lds R24,_HD_SD
	cpi R24,1
	brne L588
X318:
	.dbline 1116
; 		 	refresh = YES;
	ldi R24,1
	sts _refresh,R24
L588:
	.dbline 1117
; 		 HD_SD = HD;
	clr R2
	sts _HD_SD,R2
	.dbline 1118
; 		 }
	xjmp L587
L586:
	.dbline 1119
; 	  else{
	.dbline 1120
; 	   	 if (HD_SD == HD)
	lds R2,_HD_SD
	tst R2
	brne L590
X319:
	.dbline 1121
; 		 	refresh = YES;
	ldi R24,1
	sts _refresh,R24
L590:
	.dbline 1122
; 		 HD_SD = SD;
	ldi R24,1
	sts _HD_SD,R24
	.dbline 1123
; 		 }
L587:
	.dbline 1125
; 	   
; 	  if ((data1 & SDI_CARRIER_MASK) == 0){
	sbrc R16,1
	rjmp L592
X320:
	.dbline 1125
	.dbline 1126
; 	   	 if (sdi_carrier_lock == NO)
	lds R2,_sdi_carrier_lock
	tst R2
	brne L594
X321:
	.dbline 1127
; 		 	refresh = YES;
	ldi R24,1
	sts _refresh,R24
L594:
	.dbline 1128
; 		 sdi_carrier_lock = YES;
	ldi R24,1
	sts _sdi_carrier_lock,R24
	.dbline 1129
; 		 }
	xjmp L593
L592:
	.dbline 1130
; 	  else{
	.dbline 1131
; 	   	 if (sdi_carrier_lock == YES)
	lds R24,_sdi_carrier_lock
	cpi R24,1
	brne L596
X322:
	.dbline 1132
; 		 	refresh = YES;
	ldi R24,1
	sts _refresh,R24
L596:
	.dbline 1133
; 		 sdi_carrier_lock = NO;
	clr R2
	sts _sdi_carrier_lock,R2
	.dbline 1134
; 		 }
L593:
	.dbline 1136
; 	   
; 	  if ((data1 & SDI_AUDIO_MASK) == 0){
	sbrc R16,0
	rjmp L598
X323:
	.dbline 1136
	.dbline 1137
; 	  	 if (sdi_audio_lock == NO)
	lds R2,_sdi_audio_lock
	tst R2
	brne L600
X324:
	.dbline 1138
; 		 	refresh = YES;
	ldi R24,1
	sts _refresh,R24
L600:
	.dbline 1139
; 	   	 sdi_audio_lock = YES;
	ldi R24,1
	sts _sdi_audio_lock,R24
	.dbline 1140
; 		 }
	xjmp L585
L598:
	.dbline 1141
; 	  else{
	.dbline 1142
; 	   	 if (sdi_audio_lock == YES)
	lds R24,_sdi_audio_lock
	cpi R24,1
	brne L602
X325:
	.dbline 1143
; 		 	refresh = YES;
	ldi R24,1
	sts _refresh,R24
L602:
	.dbline 1144
; 		 sdi_audio_lock = NO;
	clr R2
	sts _sdi_audio_lock,R2
	.dbline 1145
; 	   	 }
	.dbline 1146
;    	  }
	xjmp L585
L584:
	.dbline 1148
; 
;  else{
	.dbline 1149
;  	sdi_data_out2 = 0x70; 
	ldi R24,112
	sts _sdi_data_out2,R24
	.dbline 1150
; 	if (sdi_check != 0){
	lds R2,_sdi_check
	tst R2
	brne X499
	xjmp L604
X499:
X326:
	.dbline 1150
	.dbline 1151
;        if (mode == MODE2){
	lds R24,_mode
	cpi R24,2
	breq X500
	xjmp L606
X500:
X327:
	.dbline 1151
	.dbline 1152
; 	      if ((source == SDI12) && (input_number == NO1))
	lds R24,_source
	cpi R24,4
	brne L608
X328:
	lds R24,_input_number
	cpi R24,49
	brne L608
X329:
	.dbline 1153
; 	   	  	 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	ldi R24,240
	sts _sdi_data_out1,R24
	xjmp L605
L608:
	.dbline 1154
; 	      else if ((source == SDI12) && (input_number == NO2))
	lds R24,_source
	cpi R24,4
	brne L610
X330:
	lds R24,_input_number
	cpi R24,50
	brne L610
X331:
	.dbline 1155
; 	   	  	 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	ldi R24,240
	sts _sdi_data_out1,R24
	xjmp L605
L610:
	.dbline 1156
; 	   	  else if ((source == SDI12) && (input_number == NO3))
	lds R24,_source
	cpi R24,4
	brne L612
X332:
	lds R24,_input_number
	cpi R24,51
	brne L612
X333:
	.dbline 1158
; 	   	  	 //sdi_data_out1 = 0xF0 | SDI_SOURCE3;
; 	   	  	 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	ldi R24,240
	sts _sdi_data_out1,R24
	xjmp L605
L612:
	.dbline 1160
; 			 
; 	   	  else if ((source == SDI12) && (input_number == NO4))
	lds R24,_source
	cpi R24,4
	brne L614
X334:
	lds R24,_input_number
	cpi R24,52
	brne L614
X335:
	.dbline 1162
; 	   	     //sdi_data_out1 = 0xF0 | SDI_SOURCE3;
; 	   	  	 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	ldi R24,240
	sts _sdi_data_out1,R24
	xjmp L605
L614:
	.dbline 1165
; 			 
; 	   
; 	   	  else if ((source == SDI34) && (input_number == NO1))
	lds R24,_source
	cpi R24,5
	brne L616
X336:
	lds R24,_input_number
	cpi R24,49
	brne L616
X337:
	.dbline 1166
; 	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	ldi R24,244
	sts _sdi_data_out1,R24
	xjmp L605
L616:
	.dbline 1167
; 	   	  else if ((source == SDI34) && (input_number == NO2))
	lds R24,_source
	cpi R24,5
	brne L618
X338:
	lds R24,_input_number
	cpi R24,50
	brne L618
X339:
	.dbline 1168
; 	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	ldi R24,244
	sts _sdi_data_out1,R24
	xjmp L605
L618:
	.dbline 1169
; 	   	  else if ((source == SDI34) && (input_number == NO3))
	lds R24,_source
	cpi R24,5
	brne L620
X340:
	lds R24,_input_number
	cpi R24,51
	brne L620
X341:
	.dbline 1171
; 	   	     //sdi_data_out1 = 0xF0 | SDI_SOURCE7;
; 	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	ldi R24,244
	sts _sdi_data_out1,R24
	xjmp L605
L620:
	.dbline 1173
; 			 
; 	   	  else if ((source == SDI34) && (input_number == NO4))
	lds R24,_source
	cpi R24,5
	brne L622
X342:
	lds R24,_input_number
	cpi R24,52
	brne L622
X343:
	.dbline 1175
; 	   	     //sdi_data_out1 = 0xF0 | SDI_SOURCE7;
; 	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	ldi R24,244
	sts _sdi_data_out1,R24
	xjmp L605
L622:
	.dbline 1177
; //Ali-Add Start			 
; 	   	  else if ((source == SDI56) && (input_number == NO1))
	lds R24,_source
	cpi R24,6
	brne L624
X344:
	lds R24,_input_number
	cpi R24,49
	brne L624
X345:
	.dbline 1178
; 	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	ldi R24,241
	sts _sdi_data_out1,R24
	xjmp L605
L624:
	.dbline 1179
; 	   	  else if ((source == SDI56) && (input_number == NO2))
	lds R24,_source
	cpi R24,6
	brne L626
X346:
	lds R24,_input_number
	cpi R24,50
	brne L626
X347:
	.dbline 1180
; 	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	ldi R24,241
	sts _sdi_data_out1,R24
	xjmp L605
L626:
	.dbline 1181
; 	   	  else if ((source == SDI56) && (input_number == NO3))
	lds R24,_source
	cpi R24,6
	brne L628
X348:
	lds R24,_input_number
	cpi R24,51
	brne L628
X349:
	.dbline 1182
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	ldi R24,241
	sts _sdi_data_out1,R24
	xjmp L605
L628:
	.dbline 1183
; 	   	  else if ((source == SDI56) && (input_number == NO4))
	lds R24,_source
	cpi R24,6
	brne L630
X350:
	lds R24,_input_number
	cpi R24,52
	brne L630
X351:
	.dbline 1184
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	ldi R24,241
	sts _sdi_data_out1,R24
	xjmp L605
L630:
	.dbline 1186
; 
; 	   	  else if ((source == SDI78) && (input_number == NO1))
	lds R24,_source
	cpi R24,7
	brne L632
X352:
	lds R24,_input_number
	cpi R24,49
	brne L632
X353:
	.dbline 1187
; 	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	ldi R24,245
	sts _sdi_data_out1,R24
	xjmp L605
L632:
	.dbline 1188
; 	   	  else if ((source == SDI78) && (input_number == NO2))
	lds R24,_source
	cpi R24,7
	brne L634
X354:
	lds R24,_input_number
	cpi R24,50
	brne L634
X355:
	.dbline 1189
; 	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	ldi R24,245
	sts _sdi_data_out1,R24
	xjmp L605
L634:
	.dbline 1190
; 	   	  else if ((source == SDI78) && (input_number == NO3))
	lds R24,_source
	cpi R24,7
	brne L636
X356:
	lds R24,_input_number
	cpi R24,51
	brne L636
X357:
	.dbline 1191
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	ldi R24,245
	sts _sdi_data_out1,R24
	xjmp L605
L636:
	.dbline 1192
; 	   	  else if ((source == SDI78) && (input_number == NO4))
	lds R24,_source
	cpi R24,7
	breq X501
	xjmp L605
X501:
X358:
	lds R24,_input_number
	cpi R24,52
	breq X502
	xjmp L605
X502:
X359:
	.dbline 1193
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	ldi R24,245
	sts _sdi_data_out1,R24
	.dbline 1195
; //Ali-Add End */			 
; 		  }
	xjmp L605
L606:
	.dbline 1197
; 		  
; 	   else if ((mode == MODE1) && (source == ASSIGNS)){
	lds R24,_mode
	cpi R24,1
	breq X503
	xjmp L640
X503:
X360:
	lds R2,_source
	tst R2
	breq X504
	xjmp L640
X504:
X361:
	.dbline 1197
	.dbline 1198
; 	   	  if ((assign_source == SDI12) && (assign_input == NO1))
	lds R24,_assign_source
	cpi R24,4
	brne L642
X362:
	lds R24,_assign_input
	cpi R24,49
	brne L642
X363:
	.dbline 1199
; 	   	  	 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	ldi R24,240
	sts _sdi_data_out1,R24
	xjmp L605
L642:
	.dbline 1200
; 	      else if ((assign_source == SDI12) && (assign_input == NO2))
	lds R24,_assign_source
	cpi R24,4
	brne L644
X364:
	lds R24,_assign_input
	cpi R24,50
	brne L644
X365:
	.dbline 1201
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	ldi R24,240
	sts _sdi_data_out1,R24
	xjmp L605
L644:
	.dbline 1202
; 	   	  else if ((assign_source == SDI12) && (assign_input == NO3))
	lds R24,_assign_source
	cpi R24,4
	brne L646
X366:
	lds R24,_assign_input
	cpi R24,51
	brne L646
X367:
	.dbline 1203
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	ldi R24,240
	sts _sdi_data_out1,R24
	xjmp L605
L646:
	.dbline 1204
; 	   	  else if ((assign_source == SDI12) && (assign_input == NO4))
	lds R24,_assign_source
	cpi R24,4
	brne L648
X368:
	lds R24,_assign_input
	cpi R24,52
	brne L648
X369:
	.dbline 1205
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	ldi R24,240
	sts _sdi_data_out1,R24
	xjmp L605
L648:
	.dbline 1207
; 	   
; 	   	  else if ((assign_source == SDI34) && (assign_input == NO1))
	lds R24,_assign_source
	cpi R24,5
	brne L650
X370:
	lds R24,_assign_input
	cpi R24,49
	brne L650
X371:
	.dbline 1208
; 	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	ldi R24,244
	sts _sdi_data_out1,R24
	xjmp L605
L650:
	.dbline 1209
; 	   	  else if ((assign_source == SDI34) && (assign_input == NO2))
	lds R24,_assign_source
	cpi R24,5
	brne L652
X372:
	lds R24,_assign_input
	cpi R24,50
	brne L652
X373:
	.dbline 1210
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	ldi R24,244
	sts _sdi_data_out1,R24
	xjmp L605
L652:
	.dbline 1211
; 	   	  else if ((assign_source == SDI34) && (assign_input == NO3))
	lds R24,_assign_source
	cpi R24,5
	brne L654
X374:
	lds R24,_assign_input
	cpi R24,51
	brne L654
X375:
	.dbline 1212
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	ldi R24,244
	sts _sdi_data_out1,R24
	xjmp L605
L654:
	.dbline 1213
; 	   	  else if ((assign_source == SDI34) && (assign_input == NO4))
	lds R24,_assign_source
	cpi R24,5
	brne L656
X376:
	lds R24,_assign_input
	cpi R24,52
	brne L656
X377:
	.dbline 1214
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	ldi R24,244
	sts _sdi_data_out1,R24
	xjmp L605
L656:
	.dbline 1216
; //Ali-Add Start
; 	   	  else if ((assign_source == SDI56) && (assign_input == NO1))
	lds R24,_assign_source
	cpi R24,6
	brne L658
X378:
	lds R24,_assign_input
	cpi R24,49
	brne L658
X379:
	.dbline 1217
; 	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	ldi R24,241
	sts _sdi_data_out1,R24
	xjmp L605
L658:
	.dbline 1218
; 	   	  else if ((assign_source == SDI56) && (assign_input == NO2))
	lds R24,_assign_source
	cpi R24,6
	brne L660
X380:
	lds R24,_assign_input
	cpi R24,50
	brne L660
X381:
	.dbline 1219
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	ldi R24,241
	sts _sdi_data_out1,R24
	xjmp L605
L660:
	.dbline 1220
; 	   	  else if ((assign_source == SDI56) && (assign_input == NO3))
	lds R24,_assign_source
	cpi R24,6
	brne L662
X382:
	lds R24,_assign_input
	cpi R24,51
	brne L662
X383:
	.dbline 1221
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	ldi R24,241
	sts _sdi_data_out1,R24
	xjmp L605
L662:
	.dbline 1222
; 	   	  else if ((assign_source == SDI56) && (assign_input == NO4))
	lds R24,_assign_source
	cpi R24,6
	brne L664
X384:
	lds R24,_assign_input
	cpi R24,52
	brne L664
X385:
	.dbline 1223
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	ldi R24,241
	sts _sdi_data_out1,R24
	xjmp L605
L664:
	.dbline 1225
; 
; 	   	  else if ((assign_source == SDI78) && (assign_input == NO1))
	lds R24,_assign_source
	cpi R24,7
	brne L666
X386:
	lds R24,_assign_input
	cpi R24,49
	brne L666
X387:
	.dbline 1226
; 	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	ldi R24,245
	sts _sdi_data_out1,R24
	xjmp L605
L666:
	.dbline 1227
; 	   	  else if ((assign_source == SDI78) && (assign_input == NO2))
	lds R24,_assign_source
	cpi R24,7
	brne L668
X388:
	lds R24,_assign_input
	cpi R24,50
	brne L668
X389:
	.dbline 1228
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	ldi R24,245
	sts _sdi_data_out1,R24
	xjmp L605
L668:
	.dbline 1229
; 	   	  else if ((assign_source == SDI78) && (assign_input == NO3))
	lds R24,_assign_source
	cpi R24,7
	brne L670
X390:
	lds R24,_assign_input
	cpi R24,51
	brne L670
X391:
	.dbline 1230
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	ldi R24,245
	sts _sdi_data_out1,R24
	xjmp L605
L670:
	.dbline 1231
; 	   	  else if ((assign_source == SDI78) && (assign_input == NO4))
	lds R24,_assign_source
	cpi R24,7
	breq X505
	xjmp L605
X505:
X392:
	lds R24,_assign_input
	cpi R24,52
	breq X506
	xjmp L605
X506:
X393:
	.dbline 1232
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	ldi R24,245
	sts _sdi_data_out1,R24
	.dbline 1234
; //Ali-Add End */			 
; 		  }
	xjmp L605
L640:
	.dbline 1236
; //Mode6-Add Start
; 	   else if (mode == MODE6){
	lds R24,_mode
	cpi R24,6
	breq X507
	xjmp L674
X507:
X394:
	.dbline 1236
	.dbline 1237
; 	   	  if ((assign_source == SDI12) && (assign_input == NO1))
	lds R24,_assign_source
	cpi R24,4
	brne L676
X395:
	lds R24,_assign_input
	cpi R24,49
	brne L676
X396:
	.dbline 1238
; 	   	  	 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	ldi R24,240
	sts _sdi_data_out1,R24
	xjmp L605
L676:
	.dbline 1239
; 	      else if ((assign_source == SDI12) && (assign_input == NO2))
	lds R24,_assign_source
	cpi R24,4
	brne L678
X397:
	lds R24,_assign_input
	cpi R24,50
	brne L678
X398:
	.dbline 1240
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	ldi R24,240
	sts _sdi_data_out1,R24
	xjmp L605
L678:
	.dbline 1241
; 	   	  else if ((assign_source == SDI12) && (assign_input == NO3))
	lds R24,_assign_source
	cpi R24,4
	brne L680
X399:
	lds R24,_assign_input
	cpi R24,51
	brne L680
X400:
	.dbline 1242
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	ldi R24,240
	sts _sdi_data_out1,R24
	xjmp L605
L680:
	.dbline 1243
; 	   	  else if ((assign_source == SDI12) && (assign_input == NO4))
	lds R24,_assign_source
	cpi R24,4
	brne L682
X401:
	lds R24,_assign_input
	cpi R24,52
	brne L682
X402:
	.dbline 1244
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	ldi R24,240
	sts _sdi_data_out1,R24
	xjmp L605
L682:
	.dbline 1246
; 	   
; 	   	  else if ((assign_source == SDI34) && (assign_input == NO1))
	lds R24,_assign_source
	cpi R24,5
	brne L684
X403:
	lds R24,_assign_input
	cpi R24,49
	brne L684
X404:
	.dbline 1247
; 	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	ldi R24,244
	sts _sdi_data_out1,R24
	xjmp L605
L684:
	.dbline 1248
; 	   	  else if ((assign_source == SDI34) && (assign_input == NO2))
	lds R24,_assign_source
	cpi R24,5
	brne L686
X405:
	lds R24,_assign_input
	cpi R24,50
	brne L686
X406:
	.dbline 1249
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	ldi R24,244
	sts _sdi_data_out1,R24
	xjmp L605
L686:
	.dbline 1250
; 	   	  else if ((assign_source == SDI34) && (assign_input == NO3))
	lds R24,_assign_source
	cpi R24,5
	brne L688
X407:
	lds R24,_assign_input
	cpi R24,51
	brne L688
X408:
	.dbline 1251
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	ldi R24,244
	sts _sdi_data_out1,R24
	xjmp L605
L688:
	.dbline 1252
; 	   	  else if ((assign_source == SDI34) && (assign_input == NO4))
	lds R24,_assign_source
	cpi R24,5
	brne L690
X409:
	lds R24,_assign_input
	cpi R24,52
	brne L690
X410:
	.dbline 1253
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	ldi R24,244
	sts _sdi_data_out1,R24
	xjmp L605
L690:
	.dbline 1255
; 
; 	   	  else if ((assign_source == SDI56) && (assign_input == NO1))
	lds R24,_assign_source
	cpi R24,6
	brne L692
X411:
	lds R24,_assign_input
	cpi R24,49
	brne L692
X412:
	.dbline 1256
; 	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	ldi R24,241
	sts _sdi_data_out1,R24
	xjmp L605
L692:
	.dbline 1257
; 	   	  else if ((assign_source == SDI56) && (assign_input == NO2))
	lds R24,_assign_source
	cpi R24,6
	brne L694
X413:
	lds R24,_assign_input
	cpi R24,50
	brne L694
X414:
	.dbline 1258
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	ldi R24,241
	sts _sdi_data_out1,R24
	xjmp L605
L694:
	.dbline 1259
; 	   	  else if ((assign_source == SDI56) && (assign_input == NO3))
	lds R24,_assign_source
	cpi R24,6
	brne L696
X415:
	lds R24,_assign_input
	cpi R24,51
	brne L696
X416:
	.dbline 1260
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	ldi R24,241
	sts _sdi_data_out1,R24
	xjmp L605
L696:
	.dbline 1261
; 	   	  else if ((assign_source == SDI56) && (assign_input == NO4))
	lds R24,_assign_source
	cpi R24,6
	brne L698
X417:
	lds R24,_assign_input
	cpi R24,52
	brne L698
X418:
	.dbline 1262
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	ldi R24,241
	sts _sdi_data_out1,R24
	xjmp L605
L698:
	.dbline 1264
; 
; 	   	  else if ((assign_source == SDI78) && (assign_input == NO1))
	lds R24,_assign_source
	cpi R24,7
	brne L700
X419:
	lds R24,_assign_input
	cpi R24,49
	brne L700
X420:
	.dbline 1265
; 	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	ldi R24,245
	sts _sdi_data_out1,R24
	xjmp L605
L700:
	.dbline 1266
; 	   	  else if ((assign_source == SDI78) && (assign_input == NO2))
	lds R24,_assign_source
	cpi R24,7
	brne L702
X421:
	lds R24,_assign_input
	cpi R24,50
	brne L702
X422:
	.dbline 1267
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	ldi R24,245
	sts _sdi_data_out1,R24
	xjmp L605
L702:
	.dbline 1268
; 	   	  else if ((assign_source == SDI78) && (assign_input == NO3))
	lds R24,_assign_source
	cpi R24,7
	brne L704
X423:
	lds R24,_assign_input
	cpi R24,51
	brne L704
X424:
	.dbline 1269
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	ldi R24,245
	sts _sdi_data_out1,R24
	xjmp L605
L704:
	.dbline 1270
; 	   	  else if ((assign_source == SDI78) && (assign_input == NO4))
	lds R24,_assign_source
	cpi R24,7
	breq X508
	xjmp L605
X508:
X425:
	lds R24,_assign_input
	cpi R24,52
	breq X509
	xjmp L605
X509:
X426:
	.dbline 1271
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	ldi R24,245
	sts _sdi_data_out1,R24
	.dbline 1272
; 		  }
	xjmp L605
L674:
	.dbline 1275
; //Mode6-Add End		  
; //Ali-Rem	   else if ((mode == MODE5) && ((source == SET1_SDI12) || (source == SET1_SDI34))){
; 	   else if ((mode == MODE5) && ((source == SET1_SDI12) || (source == SET1_SDI34) || (source == SET1_SDI56) || (source == SET1_SDI78))){ //Ali-Add
	lds R24,_mode
	cpi R24,5
	breq X510
	xjmp L708
X510:
X427:
	lds R2,_source
	mov R24,R2
	cpi R24,13
	breq L712
X428:
	cpi R24,14
	breq L712
X429:
	cpi R24,15
	breq L712
X430:
	cpi R24,16
	breq X511
	xjmp L708
X511:
X431:
L712:
	.dbline 1275
	.dbline 1276
; 	      if ((source == SET1_SDI12) && (input_number == NO1))
	lds R24,_source
	cpi R24,13
	brne L713
X432:
	lds R24,_input_number
	cpi R24,49
	brne L713
X433:
	.dbline 1277
; 	   	  	 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	ldi R24,240
	sts _sdi_data_out1,R24
	xjmp L605
L713:
	.dbline 1278
; 	      else if ((source == SET1_SDI12) && (input_number == NO2))
	lds R24,_source
	cpi R24,13
	brne L715
X434:
	lds R24,_input_number
	cpi R24,50
	brne L715
X435:
	.dbline 1279
; 	   	  	 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	ldi R24,240
	sts _sdi_data_out1,R24
	xjmp L605
L715:
	.dbline 1280
; 	   	  else if ((source == SET1_SDI12) && (input_number == NO3))
	lds R24,_source
	cpi R24,13
	brne L717
X436:
	lds R24,_input_number
	cpi R24,51
	brne L717
X437:
	.dbline 1282
; 	   	  	 //sdi_data_out1 = 0xF0 | SDI_SOURCE3;
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	ldi R24,240
	sts _sdi_data_out1,R24
	xjmp L605
L717:
	.dbline 1284
; 			 
; 	   	  else if ((source == SET1_SDI12) && (input_number == NO4))
	lds R24,_source
	cpi R24,13
	brne L719
X438:
	lds R24,_input_number
	cpi R24,52
	brne L719
X439:
	.dbline 1286
; 	   	     //sdi_data_out1 = 0xF0 | SDI_SOURCE3;
; 	   		 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	ldi R24,240
	sts _sdi_data_out1,R24
	xjmp L605
L719:
	.dbline 1288
; 			 
; 	   	  else if ((source == SET1_SDI34) && (input_number == NO1))
	lds R24,_source
	cpi R24,14
	brne L721
X440:
	lds R24,_input_number
	cpi R24,49
	brne L721
X441:
	.dbline 1289
; 	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	ldi R24,244
	sts _sdi_data_out1,R24
	xjmp L605
L721:
	.dbline 1290
; 	   	  else if ((source == SET1_SDI34) && (input_number == NO2))
	lds R24,_source
	cpi R24,14
	brne L723
X442:
	lds R24,_input_number
	cpi R24,50
	brne L723
X443:
	.dbline 1291
; 	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	ldi R24,244
	sts _sdi_data_out1,R24
	xjmp L605
L723:
	.dbline 1292
; 	   	  else if ((source == SET1_SDI34) && (input_number == NO3))
	lds R24,_source
	cpi R24,14
	brne L725
X444:
	lds R24,_input_number
	cpi R24,51
	brne L725
X445:
	.dbline 1294
; 	   	     //sdi_data_out1 = 0xF0 | SDI_SOURCE7;
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	ldi R24,244
	sts _sdi_data_out1,R24
	xjmp L605
L725:
	.dbline 1295
; 	   	  else if ((source == SET1_SDI34) && (input_number == NO4))
	lds R24,_source
	cpi R24,14
	brne L727
X446:
	lds R24,_input_number
	cpi R24,52
	brne L727
X447:
	.dbline 1297
; 	   	     //sdi_data_out1 = 0xF0 | SDI_SOURCE7;
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	ldi R24,244
	sts _sdi_data_out1,R24
	xjmp L605
L727:
	.dbline 1299
; //Ali-Add Start			 
; 	   	  else if ((source == SET1_SDI56) && (input_number == NO1))
	lds R24,_source
	cpi R24,15
	brne L729
X448:
	lds R24,_input_number
	cpi R24,49
	brne L729
X449:
	.dbline 1300
; 	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	ldi R24,241
	sts _sdi_data_out1,R24
	xjmp L605
L729:
	.dbline 1301
; 	   	  else if ((source == SET1_SDI56) && (input_number == NO2))
	lds R24,_source
	cpi R24,15
	brne L731
X450:
	lds R24,_input_number
	cpi R24,50
	brne L731
X451:
	.dbline 1302
; 	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	ldi R24,241
	sts _sdi_data_out1,R24
	xjmp L605
L731:
	.dbline 1303
; 	   	  else if ((source == SET1_SDI56) && (input_number == NO3))
	lds R24,_source
	cpi R24,15
	brne L733
X452:
	lds R24,_input_number
	cpi R24,51
	brne L733
X453:
	.dbline 1304
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	ldi R24,241
	sts _sdi_data_out1,R24
	xjmp L605
L733:
	.dbline 1305
; 	   	  else if ((source == SET1_SDI56) && (input_number == NO4))
	lds R24,_source
	cpi R24,15
	brne L735
X454:
	lds R24,_input_number
	cpi R24,52
	brne L735
X455:
	.dbline 1306
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	ldi R24,241
	sts _sdi_data_out1,R24
	xjmp L605
L735:
	.dbline 1308
; 
; 	   	  else if ((source == SET1_SDI78) && (input_number == NO1))
	lds R24,_source
	cpi R24,16
	brne L737
X456:
	lds R24,_input_number
	cpi R24,49
	brne L737
X457:
	.dbline 1309
; 	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	ldi R24,245
	sts _sdi_data_out1,R24
	xjmp L605
L737:
	.dbline 1310
; 	   	  else if ((source == SET1_SDI78) && (input_number == NO2))
	lds R24,_source
	cpi R24,16
	brne L739
X458:
	lds R24,_input_number
	cpi R24,50
	brne L739
X459:
	.dbline 1311
; 	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	ldi R24,245
	sts _sdi_data_out1,R24
	xjmp L605
L739:
	.dbline 1312
; 	   	  else if ((source == SET1_SDI78) && (input_number == NO3))
	lds R24,_source
	cpi R24,16
	brne L741
X460:
	lds R24,_input_number
	cpi R24,51
	brne L741
X461:
	.dbline 1313
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	ldi R24,245
	sts _sdi_data_out1,R24
	xjmp L605
L741:
	.dbline 1314
; 	   	  else if ((source == SET1_SDI78) && (input_number == NO4))
	lds R24,_source
	cpi R24,16
	breq X512
	xjmp L605
X512:
X462:
	lds R24,_input_number
	cpi R24,52
	breq X513
	xjmp L605
X513:
X463:
	.dbline 1315
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	ldi R24,245
	sts _sdi_data_out1,R24
	.dbline 1317
; //Ali-Add End */
; 		  }
	xjmp L605
L708:
	.dbline 1363
; /* Moed6-Rem Start		  
; 	   else if (mode == MODE5){
; 	   	  if (((source == SET2_SDI12) || (source == SET3_SDI12)) && (input_number == NO1))
; 	   	  	 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
; 	      else if (((source == SET2_SDI12) || (source == SET3_SDI12)) && (input_number == NO2))
; 	   	  	 //sdi_data_out1 = 0xF0 | SDI_SOURCE2;
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
; 	   	  else if (((source == SET2_SDI12) || (source == SET3_SDI12)) && (input_number == NO3))
; 	   	  	 //sdi_data_out1 = 0xF0 | SDI_SOURCE3;
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
; 	   	  else if (((source == SET2_SDI12) || (source == SET3_SDI12)) && (input_number == NO4))
; 	   	     //sdi_data_out1 = 0xF0 | SDI_SOURCE4;
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
; 	   
; 	   	  else if (((source == SET2_SDI34) || (source == SET3_SDI34)) && (input_number == NO1))
; 	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE5;
; 	   	  else if (((source == SET2_SDI34) || (source == SET3_SDI34)) && (input_number == NO2))
; 	   	     //sdi_data_out1 = 0xF0 | SDI_SOURCE6;
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE5;
; 	   	  else if (((source == SET2_SDI34) || (source == SET3_SDI34)) && (input_number == NO3))
; 	   	     //sdi_data_out1 = 0xF0 | SDI_SOURCE7;
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE5;
; 	   	  else if (((source == SET2_SDI34) || (source == SET3_SDI34)) && (input_number == NO4))
; 	   	     //sdi_data_out1 = 0xF0 | SDI_SOURCE8;
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE5;
; //Ali-Add Start
; 	   	  else if (((source == SET2_SDI56) || (source == SET3_SDI56)) && (input_number == NO1))
; 	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE2;
; 	   	  else if (((source == SET2_SDI56) || (source == SET3_SDI56)) && (input_number == NO2))
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE2;
; 	   	  else if (((source == SET2_SDI56) || (source == SET3_SDI56)) && (input_number == NO3))
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE2;
; 	   	  else if (((source == SET2_SDI56) || (source == SET3_SDI56)) && (input_number == NO4))
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE2;
; 
; 	   	  else if (((source == SET2_SDI78) || (source == SET3_SDI78)) && (input_number == NO1))
; 	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE6;
; 	   	  else if (((source == SET2_SDI78) || (source == SET3_SDI78)) && (input_number == NO2))
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE6;
; 	   	  else if (((source == SET2_SDI78) || (source == SET3_SDI78)) && (input_number == NO3))
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE6;
; 	   	  else if (((source == SET2_SDI78) || (source == SET3_SDI78)) && (input_number == NO4))
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE6;
; //Ali-Add End 
; 		  } //Mode6-Rem End */
; 	   else{
	.dbline 1364
; 	   	  if ((source == SDI12) && (input_number == NO1))
	lds R24,_source
	cpi R24,4
	brne L745
X464:
	lds R24,_input_number
	cpi R24,49
	brne L745
X465:
	.dbline 1365
; 	   	  	 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	ldi R24,240
	sts _sdi_data_out1,R24
	xjmp L605
L745:
	.dbline 1366
; 	      else if ((source == SDI12) && (input_number == NO2))
	lds R24,_source
	cpi R24,4
	brne L747
X466:
	lds R24,_input_number
	cpi R24,50
	brne L747
X467:
	.dbline 1368
; 	   	  	 //sdi_data_out1 = 0xF0 | SDI_SOURCE2;
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	ldi R24,240
	sts _sdi_data_out1,R24
	xjmp L605
L747:
	.dbline 1369
; 	   	  else if ((source == SDI12) && (input_number == NO3))
	lds R24,_source
	cpi R24,4
	brne L749
X468:
	lds R24,_input_number
	cpi R24,51
	brne L749
X469:
	.dbline 1371
; 	   	  	 //sdi_data_out1 = 0xF0 | SDI_SOURCE3;
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	ldi R24,240
	sts _sdi_data_out1,R24
	xjmp L605
L749:
	.dbline 1372
; 	   	  else if ((source == SDI12) && (input_number == NO4))
	lds R24,_source
	cpi R24,4
	brne L751
X470:
	lds R24,_input_number
	cpi R24,52
	brne L751
X471:
	.dbline 1374
; 	   	     //sdi_data_out1 = 0xF0 | SDI_SOURCE4;
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	ldi R24,240
	sts _sdi_data_out1,R24
	xjmp L605
L751:
	.dbline 1376
; 	   
; 	   	  else if ((source == SDI34) && (input_number == NO1))
	lds R24,_source
	cpi R24,5
	brne L753
X472:
	lds R24,_input_number
	cpi R24,49
	brne L753
X473:
	.dbline 1377
; 	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	ldi R24,244
	sts _sdi_data_out1,R24
	xjmp L605
L753:
	.dbline 1378
; 	   	  else if ((source == SDI34) && (input_number == NO2))
	lds R24,_source
	cpi R24,5
	brne L755
X474:
	lds R24,_input_number
	cpi R24,50
	brne L755
X475:
	.dbline 1380
; 	   	     //sdi_data_out1 = 0xF0 | SDI_SOURCE6;
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	ldi R24,244
	sts _sdi_data_out1,R24
	xjmp L605
L755:
	.dbline 1381
; 	   	  else if ((source == SDI34) && (input_number == NO3))
	lds R24,_source
	cpi R24,5
	brne L757
X476:
	lds R24,_input_number
	cpi R24,51
	brne L757
X477:
	.dbline 1383
; 	   	     //sdi_data_out1 = 0xF0 | SDI_SOURCE7;
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	ldi R24,244
	sts _sdi_data_out1,R24
	xjmp L605
L757:
	.dbline 1384
; 	   	  else if ((source == SDI34) && (input_number == NO4))
	lds R24,_source
	cpi R24,5
	brne L759
X478:
	lds R24,_input_number
	cpi R24,52
	brne L759
X479:
	.dbline 1386
; 	   	     //sdi_data_out1 = 0xF0 | SDI_SOURCE8;
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	ldi R24,244
	sts _sdi_data_out1,R24
	xjmp L605
L759:
	.dbline 1388
; //Ali-Add Start
; 	   	  else if ((source == SDI56) && (input_number == NO1))
	lds R24,_source
	cpi R24,6
	brne L761
X480:
	lds R24,_input_number
	cpi R24,49
	brne L761
X481:
	.dbline 1389
; 	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	ldi R24,241
	sts _sdi_data_out1,R24
	xjmp L605
L761:
	.dbline 1390
; 	   	  else if ((source == SDI56) && (input_number == NO2))
	lds R24,_source
	cpi R24,6
	brne L763
X482:
	lds R24,_input_number
	cpi R24,50
	brne L763
X483:
	.dbline 1391
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	ldi R24,241
	sts _sdi_data_out1,R24
	xjmp L605
L763:
	.dbline 1392
; 	   	  else if ((source == SDI56) && (input_number == NO3))
	lds R24,_source
	cpi R24,6
	brne L765
X484:
	lds R24,_input_number
	cpi R24,51
	brne L765
X485:
	.dbline 1393
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	ldi R24,241
	sts _sdi_data_out1,R24
	xjmp L605
L765:
	.dbline 1394
; 	   	  else if ((source == SDI56) && (input_number == NO4))
	lds R24,_source
	cpi R24,6
	brne L767
X486:
	lds R24,_input_number
	cpi R24,52
	brne L767
X487:
	.dbline 1395
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	ldi R24,241
	sts _sdi_data_out1,R24
	xjmp L605
L767:
	.dbline 1397
; 
; 	   	  else if ((source == SDI78) && (input_number == NO1))
	lds R24,_source
	cpi R24,7
	brne L769
X488:
	lds R24,_input_number
	cpi R24,49
	brne L769
X489:
	.dbline 1398
; 	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	ldi R24,245
	sts _sdi_data_out1,R24
	xjmp L605
L769:
	.dbline 1399
; 	   	  else if ((source == SDI78) && (input_number == NO2))
	lds R24,_source
	cpi R24,7
	brne L771
X490:
	lds R24,_input_number
	cpi R24,50
	brne L771
X491:
	.dbline 1400
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	ldi R24,245
	sts _sdi_data_out1,R24
	xjmp L605
L771:
	.dbline 1401
; 	   	  else if ((source == SDI78) && (input_number == NO3))
	lds R24,_source
	cpi R24,7
	brne L773
X492:
	lds R24,_input_number
	cpi R24,51
	brne L773
X493:
	.dbline 1402
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	ldi R24,245
	sts _sdi_data_out1,R24
	xjmp L605
L773:
	.dbline 1403
; 	   	  else if ((source == SDI78) && (input_number == NO4))
	lds R24,_source
	cpi R24,7
	brne L605
X494:
	lds R24,_input_number
	cpi R24,52
	brne L605
X495:
	.dbline 1404
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	ldi R24,245
	sts _sdi_data_out1,R24
	.dbline 1406
; //Ali-Add End */
; 		  }
	.dbline 1407
; 	}
	xjmp L605
L604:
	.dbline 1409
; 	else
; 	   sdi_data_out1 = 0xE0 | SDI_BOARD_AVAILABLE;
	ldi R24,232
	sts _sdi_data_out1,R24
L605:
	.dbline 1410
; 	}
L585:
L579:
	.dbline -2
L577:
	.dbline 0 ; func end
	ret
	.dbsym r data1 16 c
	.dbend
	.dbfunc e UART1_com_check _UART1_com_check fV
	.even
_UART1_com_check::
	.dbline -1
	.dbline 1414
; }
; /***************************************************************/
; void UART1_com_check(void)
; {
	.dbline 1415
;  	if (com_counter1 != Communication_Counter)
	lds R24,_com_counter1
	lds R25,_com_counter1+1
	cpi R24,112
	ldi R30,23
	cpc R25,R30
	breq L778
X514:
	.dbline 1416
; 	   com_counter1++;
	adiw R24,1
	sts _com_counter1+1,R25
	sts _com_counter1,R24
	xjmp L779
L778:
	.dbline 1417
; 	else{
	.dbline 1418
; 	   com_counter1 = 0;	   //start the com counter
	clr R2
	clr R3
	sts _com_counter1+1,R3
	sts _com_counter1,R2
	.dbline 1419
; 	   data_available1 = YES;
	ldi R24,1
	sts _data_available1,R24
	.dbline 1421
; 	   //SIEMENS8_lcd_display(no_com0);
; 	   }
L779:
	.dbline -2
L777:
	.dbline 0 ; func end
	ret
	.dbend
; } 
