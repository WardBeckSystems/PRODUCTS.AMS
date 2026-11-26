	.module ams16.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\RD\RD23AMS163GSDIUpgrade\Adam\AMS16\software\atmel\MAINBO~1\v600\ams16.c
	.area data(ram, con, rel)
	.dbfile H:\Engineering\RD\RD23AMS163GSDIUpgrade\Adam\AMS16\software\atmel\MAINBO~1\v600\ams16.c
_reset_enabled::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\RD\RD23AMS163GSDIUpgrade\Adam\AMS16\software\atmel\MAINBO~1\v600\ams16.c
	.dbsym e reset_enabled _reset_enabled c
_global_reset_error_checker::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\RD\RD23AMS163GSDIUpgrade\Adam\AMS16\software\atmel\MAINBO~1\v600\ams16.c
	.dbsym e global_reset_error_checker _global_reset_error_checker i
_error2::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\RD\RD23AMS163GSDIUpgrade\Adam\AMS16\software\atmel\MAINBO~1\v600\ams16.c
	.dbsym e error2 _error2 c
_error1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\RD\RD23AMS163GSDIUpgrade\Adam\AMS16\software\atmel\MAINBO~1\v600\ams16.c
	.dbsym e error1 _error1 c
_error0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\RD\RD23AMS163GSDIUpgrade\Adam\AMS16\software\atmel\MAINBO~1\v600\ams16.c
	.dbsym e error0 _error0 c
_pInput::
	.blkb 1
	.area idata
	.byte 49
	.area data(ram, con, rel)
	.dbfile H:\Engineering\RD\RD23AMS163GSDIUpgrade\Adam\AMS16\software\atmel\MAINBO~1\v600\ams16.c
	.dbsym e pInput _pInput c
_resetHappened::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\Engineering\RD\RD23AMS163GSDIUpgrade\Adam\AMS16\software\atmel\MAINBO~1\v600\ams16.c
	.dbsym e resetHappened _resetHappened c
_loopAfterReset::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\RD\RD23AMS163GSDIUpgrade\Adam\AMS16\software\atmel\MAINBO~1\v600\ams16.c
	.dbsym e loopAfterReset _loopAfterReset c
_fpgaReprogrammed::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\RD\RD23AMS163GSDIUpgrade\Adam\AMS16\software\atmel\MAINBO~1\v600\ams16.c
	.dbsym e fpgaReprogrammed _fpgaReprogrammed c
_oneTime::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\RD\RD23AMS163GSDIUpgrade\Adam\AMS16\software\atmel\MAINBO~1\v600\ams16.c
	.dbsym e oneTime _oneTime c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\RD\RD23AMS163GSDIUpgrade\Adam\AMS16\software\atmel\MAINBO~1\v600\ams16.c
	.dbfunc e main _main fV
;           temp -> R20
	.even
_main::
	.dbline -1
	.dbline 55
; #include <iom128v.h>	//The ATMEGA128 header file supplied by ICC AVR
; #include <macros.h>		//The Asm-to-C header file for common functions such as NOP, WDR etc.
; 
; #include "common.h"
; #include "uart0.h"
; #include "altera.h"
; #include "sharc.h"
; #include "dolby.h"
; #include "gennum.h"
; 
; #include "altspi.h"
; #include "gs2962.h"
; #include "gs2970A.h"
; 
; /*****************************************************************************/
; //#define AMS16_OLD_BOARD
; 
; /*****************************************************************************/
; /** Variables */
; 
; //Copy from Tim's Code
; unsigned char reset_enabled = NO;
; unsigned int global_reset_error_checker = 0;
; unsigned char error2 = 0;
; unsigned char error1 = 0;
; unsigned char error0 = 0;
; unsigned char pCD;
; unsigned char pInput = NO1;
; 
; //New Variables
; VidInfo vidInfo;
; unsigned char resetHappened = YES;
; unsigned char loopAfterReset = 0;
; unsigned char fpgaReprogrammed = NO;
; 
; unsigned char oneTime = 0;
; 
; /*****************************************************************************/
; /** function prototypes */
; void initialization(void);
; void resetAndInit(void);
; void resetIfNewLock(void);
; void countLoopsAfterReset(void);
; 
; void set1001Flag(void);
; void writeVideo1Reg(VidInfo *info);
; void writeReg1213(VidInfo *info);
; void changeInput(char inputButton); //Ad Add
; /*****************************************************************************/
; /** functions */
; /***************************************************
;  * MAIN PROGRAM
;  ***************************************************/
; void main(void)
; {
	.dbline 56
;    initialization();								 
	xcall _initialization
	.dbline 58
;  
;    ALTERA_FSYNCH_LOW;
	cbi 0x15,7
	.dbline 60
; 	
;    CAT_RESET;
	lds R24,101
	andi R24,254
	sts 101,R24
	.dbline 62
; 	
;    wait(4500);
	ldi R16,4500
	ldi R17,17
	xcall _wait
	.dbline 64
;    
;    SHARC_RESET(1000);
	ldi R16,1000
	ldi R17,3
	xcall _SHARC_RESET
	.dbline 66
; 	
;    wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 68
; 
;    wait(50000);
	ldi R16,50000
	ldi R17,195
	xcall _wait
	.dbline 69
;    wait(50000);
	ldi R16,50000
	ldi R17,195
	xcall _wait
	.dbline 70
;    wait(50000);
	ldi R16,50000
	ldi R17,195
	xcall _wait
	.dbline 71
;    wait(50000);
	ldi R16,50000
	ldi R17,195
	xcall _wait
	.dbline 72
;    wait(50000);
	ldi R16,50000
	ldi R17,195
	xcall _wait
	.dbline 73
;    NORMAL_OPERATION;  //Make sure it is not reset
	sbi 0x18,7
	.dbline 74
;    wait(50000);
	ldi R16,50000
	ldi R17,195
	xcall _wait
	.dbline 75
;    wait(50000);
	ldi R16,50000
	ldi R17,195
	xcall _wait
	.dbline 76
;    GLOBAL_RESET; //pull down reset
	cbi 0x18,7
	.dbline 77
;    wait(50000);
	ldi R16,50000
	ldi R17,195
	xcall _wait
	.dbline 78
;    wait(50000);
	ldi R16,50000
	ldi R17,195
	xcall _wait
	.dbline 79
;    NORMAL_OPERATION;  //take it out of reset
	sbi 0x18,7
	.dbline 80
;    wait(50000);
	ldi R16,50000
	ldi R17,195
	xcall _wait
	.dbline 81
;    wait(50000);
	ldi R16,50000
	ldi R17,195
	xcall _wait
	.dbline 82
;    initAlteraSpi();
	xcall _initAlteraSpi
	.dbline 85
;    
;    // bring the serdes hardware out of reset
;    {
	.dbline 87
;       // bring the GS2970 out of reset
;       unsigned char temp = alteraSpiRead(0x16);
	ldi R16,22
	xcall _alteraSpiRead
	mov R20,R16
	.dbline 88
;       temp |= 0x10;
	ori R20,16
	.dbline 89
;       alteraSpiWrite(ALTERA_REG_DES_RESET, temp);
	mov R18,R20
	ldi R16,22
	xcall _alteraSpiWrite
	.dbline 90
;       wait(50000);
	ldi R16,50000
	ldi R17,195
	xcall _wait
	.dbline 93
; 	  
;       // bring the GS2962 out of reset
;       temp = alteraSpiRead(0x14);
	ldi R16,20
	xcall _alteraSpiRead
	mov R20,R16
	.dbline 94
;       temp |= 0x10;
	ori R20,16
	.dbline 95
; 	  temp &= ~BIT1; //Ali-Add
	andi R20,253
	.dbline 96
;       alteraSpiWrite(ALTERA_REG_SER_RESET, temp);
	mov R18,R20
	ldi R16,20
	xcall _alteraSpiWrite
	.dbline 97
;       wait(50000);
	ldi R16,50000
	ldi R17,195
	xcall _wait
	.dbline 100
; 
;       // put the fpga in loopback mode to get clock to lock up
;       alteraSpiWrite(ALTERA_REG_FPGA_MODE, 0x01);  // put in loopback mode
	ldi R18,1
	ldi R16,13
	xcall _alteraSpiWrite
	.dbline 101
;       alteraSpiWrite(ALTERA_REG_FPGA_MODE, 0x00);  // then back to normal mode
	clr R18
	ldi R16,13
	xcall _alteraSpiWrite
	.dbline 102
;    }
	.dbline 105
; 
;    // initialize the deserializer and serializer
;    gs2970AInit();
	xcall _gs2970AInit
	.dbline 108
;    //gs2962Init();
; 
;    ALTERA_SORT();
	xcall _ALTERA_SORT
	.dbline 109
;    ALTERA_read_write();
	xcall _ALTERA_read_write
	.dbline 111
; 	
;    CAT_NORMAL_OPERATION;
	lds R24,101
	ori R24,1
	sts 101,R24
	xjmp L3
L2:
	.dbline 114
;    
;    while(1)
;    {
	.dbline 115
;       WDR();
	wdr
	.dbline 117
;   	  
;       if (isAlteraReady())
	xcall _isAlteraReady
	mov R10,R16
	tst R16
	brne X9
	xjmp L5
X9:
X0:
	.dbline 118
; 	  {
	.dbline 119
; 	     if (fpgaReprogrammed == YES)
	lds R24,_fpgaReprogrammed
	cpi R24,1
	brne L7
X1:
	.dbline 120
; 		 {
	.dbline 121
; 		    fpgaReprogrammed = NO;
	clr R2
	sts _fpgaReprogrammed,R2
	.dbline 122
; 			loopAfterReset = 0;
	sts _loopAfterReset,R2
	.dbline 123
; 			resetAndInit();
	xcall _resetAndInit
	.dbline 124
; 		 }
L7:
	.dbline 126
; 	
; 	  	 UART0_translate(uart_rx_buffer0); // translate data from main board and return that data is valid and allow for tranmission to occur
	ldi R16,<_uart_rx_buffer0
	ldi R17,>_uart_rx_buffer0
	xcall _UART0_translate
	.dbline 127
; 	  	 UART0_transmit_counter(); // transmit the data to the main board only if it is asking for a response
	xcall _UART0_transmit_counter
	.dbline 129
; 
;       	 if (!resetHappened)
	lds R2,_resetHappened
	tst R2
	brne L9
X2:
	.dbline 130
; 		    gs2970AReadVidInfo(&vidInfo);
	ldi R16,<_vidInfo
	ldi R17,>_vidInfo
	xcall _gs2970AReadVidInfo
L9:
	.dbline 132
; 			
; 		 CD = vidInfo.cd;
	lds R2,_vidInfo
	sts _CD,R2
	.dbline 133
; 	  	 sdi_format = vidInfo.standard;
	lds R2,_vidInfo+1
	sts _sdi_format,R2
	.dbline 135
; 	  
; 	  	 resetIfNewLock();
	xcall _resetIfNewLock
	.dbline 136
; 	  	 countLoopsAfterReset();
	xcall _countLoopsAfterReset
	.dbline 138
; 
; 	  	 UART0_translate(uart_rx_buffer0);			 		   // translate data from main board and return that data is valid and allow for tranmission to occur
	ldi R16,<_uart_rx_buffer0
	ldi R17,>_uart_rx_buffer0
	xcall _UART0_translate
	.dbline 139
; 	  	 UART0_transmit_counter();							   // transmit the data to the main board only if it is asking for a response
	xcall _UART0_transmit_counter
	.dbline 141
; 			
; 	  	 ALTERA_SORT();
	xcall _ALTERA_SORT
	.dbline 142
; 	 	 ALTERA_read_write();
	xcall _ALTERA_read_write
	.dbline 146
; 		
; 		 //(SHARC_RESET_PORT) &= ~(sharc_reset);
; 		 	
; 	  	 error0 = ALTERA_ALIGNMENT_CHECK();
	xcall _ALTERA_ALIGNMENT_CHECK
	mov R10,R16
	sts _error0,R10
	.dbline 148
; 			
; 	  	 if (data_sync_verified == YES)
	lds R24,_data_sync_verified
	cpi R24,1
	brne L12
X3:
	.dbline 149
; 	  	 {
	.dbline 150
; 		 	error1 = AUDIO_SYNC_CHECK();
	xcall _AUDIO_SYNC_CHECK
	mov R10,R16
	sts _error1,R10
	.dbline 151
; 		 	error2 = SD_CLOCK_PHASE_CHECK();
	xcall _SD_CLOCK_PHASE_CHECK
	mov R10,R16
	sts _error2,R10
	.dbline 152
; 	     }
L12:
	.dbline 154
; 			
; 	  	 if (dolby_mode_active)
	lds R2,_dolby_mode_active
	tst R2
	breq L14
X4:
	.dbline 155
; 	  	 {
	.dbline 156
; 	        DOLBY_DECODER_STATUS();
	xcall _DOLBY_DECODER_STATUS
	.dbline 157
; 	   	 	DOLBY_CAT552_AUDIO_ERROR_CHECK();
	xcall _DOLBY_CAT552_AUDIO_ERROR_CHECK
	.dbline 158
; 	     }
	xjmp L15
L14:
	.dbline 160
; 	  	 else
; 	        RESET_COUNTER();
	xcall _RESET_COUNTER
L15:
	.dbline 162
; 	 
; 	     if ((error1 == YES) && (CD != NO_LOCK))
	lds R24,_error1
	cpi R24,1
	brne L16
X5:
	lds R2,_CD
	tst R2
	breq L16
X6:
	.dbline 163
; 	     {
	.dbline 164
; 	        SHARC_RESET(1000);
	ldi R16,1000
	ldi R17,3
	xcall _SHARC_RESET
	.dbline 165
; 	     }
L16:
	.dbline 167
; /*Adam Add Start	*/
; 	   	 if (input != pInput)
	lds R2,_pInput
	lds R3,_input
	cp R3,R2
	breq L18
X7:
	.dbline 168
; 		    changeInput(input);
	mov R16,R3
	xcall _changeInput
L18:
	.dbline 170
; 		 
; 		 pInput = input;	
	lds R2,_input
	sts _pInput,R2
	.dbline 172
; 		 
; 		 set1001Flag();
	xcall _set1001Flag
	.dbline 174
; /*Ad add End		*/		 
;       }
	xjmp L6
L5:
	.dbline 176
; 	  else
; 	  {
	.dbline 177
; 	     fpgaReprogrammed = YES;
	ldi R24,1
	sts _fpgaReprogrammed,R24
	.dbline 178
; 	  }
L6:
	.dbline 179
;    }	  
L3:
	.dbline 113
	xjmp L2
X8:
	.dbline -2
L1:
	.dbline 0 ; func end
	ret
	.dbsym r temp 20 c
	.dbend
	.dbfunc e port_init _port_init fV
	.even
_port_init::
	.dbline -1
	.dbline 186
; }
; 
; /** Initialize Atmel Ports
;   * All the non used pins are set as INPUT
;   */
; void port_init(void)
; {
	.dbline 189
;    // ( -- | -- | -- | -- | ALTERA16 | ALTERA15 | ALTERA14 | ALTERA13 )
;    // (  I | I  | I  | I  | AltSpiCS | AltSpiClk|AltSpiMosi|AltSpiMiso)
;    PORTA = 0x00;
	clr R2
	out 0x1b,R2
	.dbline 190
;    DDRA  = (BIT3 | BIT2 | BIT1); 
	ldi R24,14
	out 0x1a,R24
	.dbline 195
; 
;    // ( ALTERA12 | ALTERA11 | ALTERA10 | ALTERA9 | SPI_MISO | SPI_MOSI | SPI_SCLK | SPI_SS_N )
;    // ( O        | O        | O        | O       | I        | O        | O        | O        )
;    // ( RESET    |  test    |altera_wrt|mute_spk |alteraclk|                   )
;    PORTB = BIT7;
	ldi R24,128
	out 0x18,R24
	.dbline 196
;    DDRB  = (BIT7 | /*BIT6 |*/ BIT5 | BIT4);/* | BIT2 | BIT1 | BIT0);*/
	ldi R24,176
	out 0x17,R24
	.dbline 203
; 
;     
;    // ( ALTERA7 | ALTERA6 | ALTERA5 | ALTERA4 | ALTERA3 | ALTERA2 | ALTERA1 | ALTERA0 )
;    // ( O       | I       | I       | I       | I       | I       | I       | I       )
;    // ( altfsync| alt_read|			  		  			  		  			  		  )
;   
;   PORTC = 0x00;
	out 0x15,R2
	.dbline 204
;   DDRC  = BIT7;
	ldi R24,128
	out 0x14,R24
	.dbline 208
;     
;    // ( SHARC_RESET | CONF_DONE | -- | -- | ALTERA8 | MSD | MSBC | MSFS )
;    // ( O           | I         | I  | I  | O       | I   | I    | I    )
;   PORTD = BIT7;
	out 0x12,R24
	.dbline 209
;   DDRD  = (BIT7 | BIT3);
	ldi R24,136
	out 0x11,R24
	.dbline 213
;  
;    // ( ASDI | CNF_DATA | DCLK | NCS | NCE | -- | TXD0 | RXD0 )
;    // ( I    | I        | I	   | I	 | O   | I  | I	   | I	  )
;    PORTE = 0x00;
	out 0x3,R2
	.dbline 214
;    DDRE  = BIT3;
	ldi R24,8
	out 0x2,R24
	.dbline 219
;  
;    // ( TDI | TDO | TMS | TCK | TXEN | /RXEN | -- | -- )
;    // ( I	| I	  | I	| I	  | O	 | O	 | I  | I  )
;    // (                       |U10_Tx| U8_Rx |
;    PORTF = BIT3;
	sts 98,R24
	.dbline 220
;    DDRF  = (BIT3 | BIT2);
	ldi R24,12
	sts 97,R24
	.dbline 225
;  
;    // ( PB1         | PB2    | ALTERA_RESET | PBLED2 | PBLED1 )
;    // ( I           | I      | O            | I      | O      )
;    // ( CATinstalled|CATerror| ALTERA_RESET |        | CATrst )
;    PORTG = (BIT4 | BIT0);
	ldi R24,17
	sts 101,R24
	.dbline 226
;    DDRG  = (BIT2 | BIT1 | BIT0);
	ldi R24,7
	sts 100,R24
	.dbline -2
L20:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e watchdog_init _watchdog_init fV
	.even
_watchdog_init::
	.dbline -1
	.dbline 233
; }
;  
; /**
;  * Initialize the watchdog
;  */
; void watchdog_init(void)
; {
	.dbline 234
;    WDR(); //this prevents a timout on enabling
	wdr
	.dbline 235
;    WDTCR = (BIT4 | BIT3); //beginning of the timed sequence
	ldi R24,24
	out 0x21,R24
	.dbline 236
;    WDTCR = (BIT3 | BIT2 | BIT1); // pre-scaler = "110" - timeout = 0.9s
	ldi R24,14
	out 0x21,R24
	.dbline -2
L21:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e initialization _initialization fV
	.even
_initialization::
	.dbline -1
	.dbline 243
; }
; 
; /**
;  * init all the peripherals
;  */
; void initialization(void)
; {
	.dbline 244
;    CLI(); 	   			  //disable all interrupts
	cli
	.dbline 245
;    port_init();
	xcall _port_init
	.dbline 246
;    watchdog_init();
	xcall _watchdog_init
	.dbline 247
;    uart0_init();
	xcall _uart0_init
	.dbline 248
;    SEI();   				  //re-enable interrupts
	sei
	.dbline -2
L22:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e resetAndInit _resetAndInit fV
;           temp -> R20
	.even
_resetAndInit::
	st -y,R20
	.dbline -1
	.dbline 256
; }
; 
; /**
;  * reset the FPGA Core and SerDes for 25ms
;  * then Initialize the genum chips
;  */
; void resetAndInit(void)
; {
	.dbline 257
;    NORMAL_OPERATION;  //Make sure it is not reset
	sbi 0x18,7
	.dbline 259
; /* adam add start */
;    wait(50000);
	ldi R16,50000
	ldi R17,195
	xcall _wait
	.dbline 260
;    wait(50000);  
	ldi R16,50000
	ldi R17,195
	xcall _wait
	.dbline 262
; /* adam add end */   
;    GLOBAL_RESET; 	  //pull down reset
	cbi 0x18,7
	.dbline 264
;    //waitMillis(25);
;    wait(50000);
	ldi R16,50000
	ldi R17,195
	xcall _wait
	.dbline 265
;    wait(50000);
	ldi R16,50000
	ldi R17,195
	xcall _wait
	.dbline 266
;    NORMAL_OPERATION;  //take it out of reset
	sbi 0x18,7
	.dbline 268
;    //waitMillis(25);
;    wait(50000);
	ldi R16,50000
	ldi R17,195
	xcall _wait
	.dbline 269
;    wait(50000);
	ldi R16,50000
	ldi R17,195
	xcall _wait
	.dbline 270
;    initAlteraSpi();
	xcall _initAlteraSpi
	.dbline 273
;   
;    // bring the serdes hardware out of reset
;    {
	.dbline 275
; 	  // bring the GS2970A out of reset
;       unsigned char temp = alteraSpiRead(0x16);
	ldi R16,22
	xcall _alteraSpiRead
	mov R20,R16
	.dbline 276
;       waitMillis(50);
	ldi R16,50
	xcall _waitMillis
	.dbline 277
;       temp |= 0x10;
	ori R20,16
	.dbline 278
;       alteraSpiWrite(ALTERA_REG_DES_RESET, temp);
	mov R18,R20
	ldi R16,22
	xcall _alteraSpiWrite
	.dbline 280
;    	  //waitMillis(50);
; 	  wait(50000);
	ldi R16,50000
	ldi R17,195
	xcall _wait
	.dbline 283
; 
;       // bring the GS2962 out of reset
;       temp = alteraSpiRead(0x14);
	ldi R16,20
	xcall _alteraSpiRead
	mov R20,R16
	.dbline 284
;       temp |= 0x10;
	ori R20,16
	.dbline 285
; 	  temp &= ~BIT1; //Ali-Add
	andi R20,253
	.dbline 286
;       alteraSpiWrite(ALTERA_REG_SER_RESET, temp);
	mov R18,R20
	ldi R16,20
	xcall _alteraSpiWrite
	.dbline 288
;    	  //waitMillis(50);
; 	  wait(50000);
	ldi R16,50000
	ldi R17,195
	xcall _wait
	.dbline 291
; 
;       // put the fpga in loopback mode to get clock to lock up
;       alteraSpiWrite(ALTERA_REG_FPGA_MODE, 0x01);  // put in loopback mode
	ldi R18,1
	ldi R16,13
	xcall _alteraSpiWrite
	.dbline 292
;       alteraSpiWrite(ALTERA_REG_FPGA_MODE, 0x00);  // then back to normal mode
	clr R18
	ldi R16,13
	xcall _alteraSpiWrite
	.dbline 293
;    }
	.dbline 296
; 
;    // initialize the deserializer and serializer
;    gs2970AInit();
	xcall _gs2970AInit
	.dbline 299
;    //gs2962Init();
; 
;    resetHappened = YES;
	ldi R24,1
	sts _resetHappened,R24
	.dbline -2
L23:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r temp 20 c
	.dbend
	.dbfunc e resetIfNewLock _resetIfNewLock fV
	.even
_resetIfNewLock::
	.dbline -1
	.dbline 307
; }
; 
; /**
;  * check the lock status, if aquires lock after
;  * a no lock, resets the cores
;  */
; void resetIfNewLock(void)
; {
	.dbline 308
;    if (!resetHappened) //check if it is not already in reset
	lds R2,_resetHappened
	tst R2
	brne L25
X10:
	.dbline 309
;       if ((pCD != CD) && (pCD == NO_LOCK))
	lds R3,_pCD
	lds R2,_CD
	cp R3,R2
	breq L27
X11:
	tst R3
	brne L27
X12:
	.dbline 310
;          resetAndInit();
	xcall _resetAndInit
L27:
L25:
	.dbline 312
;    
;    pCD = CD;
	lds R2,_CD
	sts _pCD,R2
	.dbline -2
L24:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e set1001Flag _set1001Flag fV
;      timingReg -> R10,R11
	.even
_set1001Flag::
	st -y,R10
	st -y,R11
	.dbline -1
	.dbline 319
; }    
; 
; /**
;  * send the 1001 flag to FPGA for non-integer formats
;  */
; void set1001Flag(void)
; {
	.dbline 322
;    unsigned int timingReg;
;     
;    timingReg = gs2970ARead(0x22);
	ldi R16,34
	ldi R17,0
	xcall _gs2970ARead
	movw R10,R16
	.dbline 323
;    if (timingReg & BIT13)
	sbrs R17,5
	rjmp L30
X13:
	.dbline 324
; 	  alteraSpiWrite(ALTERA_REG_FPGA_MODE, 0x00);
	clr R18
	ldi R16,13
	xcall _alteraSpiWrite
	xjmp L31
L30:
	.dbline 326
;    else
;       alteraSpiWrite(ALTERA_REG_FPGA_MODE, 0x10);
	ldi R18,16
	ldi R16,13
	xcall _alteraSpiWrite
L31:
	.dbline -2
L29:
	.dbline 0 ; func end
	ld R11,y+
	ld R10,y+
	ret
	.dbsym r timingReg 10 i
	.dbend
	.dbfunc e writeVideo1Reg _writeVideo1Reg fV
	.dbstruct 0 5 _VidInfo
	.dbfield 0 cd c
	.dbfield 1 standard c
	.dbfield 2 format c
	.dbfield 3 mValue c
	.dbfield 4 interlaced c
	.dbend
;          reg10 -> R20
;           info -> R22,R23
	.even
_writeVideo1Reg::
	xcall push_xgsetF000
	movw R22,R16
	.dbline -1
	.dbline 333
; }
; 
; /**
;  * send sd_hd and 3G flags to FPGA
;  */
; void writeVideo1Reg(VidInfo *info)
; {
	.dbline 334
;    unsigned char reg10 = 0;
	clr R20
	.dbline 338
; 
;    
;    //set 3G Bit
;    if ((info->standard == LOCK_3GB) || (info->standard == LOCK_3GA))
	movw R30,R22
	ldd R2,z+1
	clr R3
	mov R24,R2
	cpi R24,4
	breq L35
X14:
	cpi R24,3
	brne L33
X15:
L35:
	.dbline 339
;       reg10 |= BIT4;
	ori R20,16
L33:
	.dbline 342
; 
;    //set sd_hd Bit
;    if (info->standard == LOCK_SD)
	movw R30,R22
	ldd R24,z+1
	cpi R24,1
	brne L36
X16:
	.dbline 343
; 	  reg10 |= BIT0;
	ori R20,1
L36:
	.dbline 346
; 	  
;    //set LOCK50 Bit
;    if ( (info->format == GEN_1080P50) || 
	movw R30,R22
	ldd R2,z+2
	clr R3
	mov R24,R2
	cpi R24,45
	breq L43
X17:
	cpi R24,21
	breq L43
X18:
	cpi R24,12
	breq L43
X19:
	cpi R24,4
	breq L43
X20:
	cpi R24,5
	brne L38
X21:
L43:
	.dbline 352
;    	  	(info->format == GEN_1080I50X) || 
; 		(info->format == GEN_1080I50) || 
; 		(info->format == GEN_720P50) ||
;        	(info->format == GEN_720P50EM)
; 	  )     
;    {
	.dbline 353
;       reg10 |= BIT3;
	ori R20,8
	.dbline 354
;    }   
L38:
	.dbline 357
; 
; /* Adam Add Start */
;    if (input == NO1)
	lds R24,_input
	cpi R24,49
	brne L44
X22:
	.dbline 358
;    {
	.dbline 359
; 	  reg10 &= ~BIT6;
	andi R20,191
	.dbline 360
;    }
L44:
	.dbline 361
;    if (input == NO2)
	lds R24,_input
	cpi R24,50
	brne L46
X23:
	.dbline 362
;    {
	.dbline 363
;    	  reg10 |= BIT6;
	ori R20,64
	.dbline 364
;    }
L46:
	.dbline 365
;    if (info->standard == LOCK_3GB)
	movw R30,R22
	ldd R24,z+1
	cpi R24,4
	brne L48
X24:
	.dbline 366
;    {
	.dbline 367
; 	   reg10 |= BIT7; //active high disables audio input.
	ori R20,128
	.dbline 368
;    }
	xjmp L49
L48:
	.dbline 370
;    else
;    {
	.dbline 371
;        reg10 &= ~BIT7;
	andi R20,127
	.dbline 372
;    }	   
L49:
	.dbline 374
; /* Adam Add End */  
;    alteraSpiWrite(ALTERA_REG_VIDEO_1, reg10);
	mov R18,R20
	ldi R16,16
	xcall _alteraSpiWrite
	.dbline -2
L32:
	.dbline 0 ; func end
	xjmp pop_xgsetF000
	.dbsym r reg10 20 c
	.dbsym r info 22 pS[_VidInfo]
	.dbend
	.dbfunc e changeInput _changeInput fV
;          reg10 -> R20
;    inputButton -> R22
	.even
_changeInput::
	st -y,R20
	st -y,R22
	mov R22,R16
	.dbline -1
	.dbline 382
; }
; 
; //Ad Add Start
; /**
;  * send input to FPGA
;  */
; void changeInput(char inputButton)
; {
	.dbline 383
;    unsigned char reg10 = 0;
	clr R20
	.dbline 385
; 
;    if (inputButton == NO2)
	cpi R22,50
	brne L51
X25:
	.dbline 386
;    {
	.dbline 387
;    	  reg10 |= BIT6;
	ori R20,64
	.dbline 388
;    }
L51:
	.dbline 390
; 
;    alteraSpiWrite(ALTERA_REG_VIDEO_1, reg10);
	mov R18,R20
	ldi R16,16
	xcall _alteraSpiWrite
	.dbline -2
L50:
	.dbline 0 ; func end
	ld R22,y+
	ld R20,y+
	ret
	.dbsym r reg10 20 c
	.dbsym r inputButton 22 c
	.dbend
	.dbfunc e writeReg1213 _writeReg1213 fV
;          reg13 -> R20
;          reg12 -> R22
;           info -> R10,R11
	.even
_writeReg1213::
	xcall push_xgsetF00C
	movw R10,R16
	.dbline -1
	.dbline 398
; }
; //Ad Add End
; 
; /**
;  * send 10bit/20bit video flag to FPGA
;  */
; void writeReg1213(VidInfo *info)
; {
	.dbline 399
;    unsigned char reg12 = 0x0A;
	ldi R22,10
	.dbline 400
;    unsigned char reg13 = 0xC8;
	ldi R20,200
	.dbline 402
;    
;    if ((info->standard == LOCK_HD) || (info->standard == LOCK_3GA) || (info->standard == LOCK_3GB))
	movw R30,R10
	ldd R2,z+1
	clr R3
	mov R24,R2
	cpi R24,2
	breq L57
X26:
	cpi R24,3
	breq L57
X27:
	cpi R24,4
	brne L54
X28:
L57:
	.dbline 403
;    {
	.dbline 404
;       reg12 |= BIT4;
	ori R22,16
	.dbline 405
; 	  reg13 |= BIT2;
	ori R20,4
	.dbline 406
;    }
	xjmp L55
L54:
	.dbline 408
;    else
;    {
	.dbline 409
;       NOP();
	nop
	.dbline 410
;    }
L55:
	.dbline 411
;    alteraSpiWrite(0x12, reg12);
	mov R18,R22
	ldi R16,18
	xcall _alteraSpiWrite
	.dbline 412
;    alteraSpiWrite(0x13, reg13);
	mov R18,R20
	ldi R16,19
	xcall _alteraSpiWrite
	.dbline -2
L53:
	.dbline 0 ; func end
	xjmp pop_xgsetF00C
	.dbsym r reg13 20 c
	.dbsym r reg12 22 c
	.dbsym r info 10 pS[_VidInfo]
	.dbend
	.dbfunc e countLoopsAfterReset _countLoopsAfterReset fV
	.even
_countLoopsAfterReset::
	.dbline -1
	.dbline 420
; }
; 
; /**
;  * send the necessary flags to fpga on the 3rd loop after each reset
;  * does'nt allow to do a new reset until the 45th loop after reset
;  */
; void countLoopsAfterReset(void)
; {
	.dbline 421
;    if (resetHappened)
	lds R2,_resetHappened
	tst R2
	breq L59
X29:
	.dbline 422
;    {
	.dbline 423
; 	  if (loopAfterReset < 9)
	lds R24,_loopAfterReset
	cpi R24,9
	brsh L61
X30:
	.dbline 424
; 	  {
	.dbline 425
; 		 loopAfterReset++;
	subi R24,255    ; addi 1
	sts _loopAfterReset,R24
	.dbline 426
;       }
	xjmp L62
L61:
	.dbline 427
; 	  else if (loopAfterReset < 10)
	lds R24,_loopAfterReset
	cpi R24,10
	brsh L63
X31:
	.dbline 428
; 	  {
	.dbline 429
; 	     gs2970ASetPayloadID(&vidInfo);
	ldi R16,<_vidInfo
	ldi R17,>_vidInfo
	xcall _gs2970ASetPayloadID
	.dbline 430
; 		 set1001Flag();
	xcall _set1001Flag
	.dbline 431
; 	  	 writeVideo1Reg(&vidInfo);
	ldi R16,<_vidInfo
	ldi R17,>_vidInfo
	xcall _writeVideo1Reg
	.dbline 432
; 	  	 writeReg1213(&vidInfo);
	ldi R16,<_vidInfo
	ldi R17,>_vidInfo
	xcall _writeReg1213
	.dbline 433
; 		 loopAfterReset++;
	lds R24,_loopAfterReset
	subi R24,255    ; addi 1
	sts _loopAfterReset,R24
	.dbline 434
; 	  }
	xjmp L64
L63:
	.dbline 435
; 	  else if (loopAfterReset < 75)
	lds R24,_loopAfterReset
	cpi R24,75
	brsh L65
X32:
	.dbline 436
; 	  {
	.dbline 437
; 	     loopAfterReset++;
	subi R24,255    ; addi 1
	sts _loopAfterReset,R24
	.dbline 438
; 	  }	 
	xjmp L66
L65:
	.dbline 440
; 	  else
;       {
	.dbline 441
; 		 resetHappened = NO;
	clr R2
	sts _resetHappened,R2
	.dbline 442
; 		 loopAfterReset = 0;
	sts _loopAfterReset,R2
	.dbline 443
; 		 oneTime = 1;
	ldi R24,1
	sts _oneTime,R24
	.dbline 444
;       }		 		 		 	
L66:
L64:
L62:
	.dbline 445
;    } 
L59:
	.dbline -2
L58:
	.dbline 0 ; func end
	ret
	.dbend
	.area bss(ram, con, rel)
	.dbfile H:\Engineering\RD\RD23AMS163GSDIUpgrade\Adam\AMS16\software\atmel\MAINBO~1\v600\ams16.c
_vidInfo::
	.blkb 5
	.dbsym e vidInfo _vidInfo S[_VidInfo]
_pCD::
	.blkb 1
	.dbsym e pCD _pCD c
; }
