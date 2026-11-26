	.module ams16.c
	.area text(rom, con, rel)
	.dbfile C:\DOCUME~1\TIMCLA~1\Desktop\NEWFOL~1\v600\ams16.c
	.area data(ram, con, rel)
	.dbfile C:\DOCUME~1\TIMCLA~1\Desktop\NEWFOL~1\v600\ams16.c
_reset_enabled::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\DOCUME~1\TIMCLA~1\Desktop\NEWFOL~1\v600\ams16.c
	.dbsym e reset_enabled _reset_enabled c
_global_reset_error_checker::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile C:\DOCUME~1\TIMCLA~1\Desktop\NEWFOL~1\v600\ams16.c
	.dbsym e global_reset_error_checker _global_reset_error_checker i
_error2::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\DOCUME~1\TIMCLA~1\Desktop\NEWFOL~1\v600\ams16.c
	.dbsym e error2 _error2 c
_error1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\DOCUME~1\TIMCLA~1\Desktop\NEWFOL~1\v600\ams16.c
	.dbsym e error1 _error1 c
_error0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\DOCUME~1\TIMCLA~1\Desktop\NEWFOL~1\v600\ams16.c
	.dbsym e error0 _error0 c
_resetHappened::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile C:\DOCUME~1\TIMCLA~1\Desktop\NEWFOL~1\v600\ams16.c
	.dbsym e resetHappened _resetHappened c
_loopAfterReset::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\DOCUME~1\TIMCLA~1\Desktop\NEWFOL~1\v600\ams16.c
	.dbsym e loopAfterReset _loopAfterReset c
_fpgaReprogrammed::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\DOCUME~1\TIMCLA~1\Desktop\NEWFOL~1\v600\ams16.c
	.dbsym e fpgaReprogrammed _fpgaReprogrammed c
_oneTime::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\DOCUME~1\TIMCLA~1\Desktop\NEWFOL~1\v600\ams16.c
	.dbsym e oneTime _oneTime c
	.area text(rom, con, rel)
	.dbfile C:\DOCUME~1\TIMCLA~1\Desktop\NEWFOL~1\v600\ams16.c
	.dbfunc e main _main fV
;           temp -> R20
	.even
_main::
	.dbline -1
	.dbline 53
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
; /*****************************************************************************/
; /** functions */
; /***************************************************
;  * MAIN PROGRAM
;  ***************************************************/
; void main(void)
; {
	.dbline 54
;    initialization();
	xcall _initialization
	.dbline 58
; #ifdef AMS16_OLD_BOARD
;    GLOBAL_RESET;
; #endif   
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
	.dbline 69
; #ifdef AMS16_OLD_BOARD
;    ALTERA_RESET(1000);
; #endif
; 	
;    wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 72
; 
; #ifndef AMS16_OLD_BOARD
;    wait(50000);
	ldi R16,50000
	ldi R17,195
	xcall _wait
	.dbline 73
;    wait(50000);
	ldi R16,50000
	ldi R17,195
	xcall _wait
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
;    wait(50000);
	ldi R16,50000
	ldi R17,195
	xcall _wait
	.dbline 77
;    NORMAL_OPERATION;  //Make sure it is not reset
	sbi 0x18,7
	.dbline 78
;    wait(50000);
	ldi R16,50000
	ldi R17,195
	xcall _wait
	.dbline 79
;    wait(50000);
	ldi R16,50000
	ldi R17,195
	xcall _wait
	.dbline 80
;    GLOBAL_RESET; //pull down reset
	cbi 0x18,7
	.dbline 81
;    wait(50000);
	ldi R16,50000
	ldi R17,195
	xcall _wait
	.dbline 82
;    wait(50000);
	ldi R16,50000
	ldi R17,195
	xcall _wait
	.dbline 83
;    NORMAL_OPERATION;  //take it out of reset
	sbi 0x18,7
	.dbline 84
;    wait(50000);
	ldi R16,50000
	ldi R17,195
	xcall _wait
	.dbline 85
;    wait(50000);
	ldi R16,50000
	ldi R17,195
	xcall _wait
	.dbline 86
;    initAlteraSpi();
	xcall _initAlteraSpi
	.dbline 89
;    
;    // bring the serdes hardware out of reset
;    {
	.dbline 91
;       // bring the GS2970 out of reset
;       unsigned char temp = alteraSpiRead(0x16);
	ldi R16,22
	xcall _alteraSpiRead
	mov R20,R16
	.dbline 92
;       temp |= 0x10;
	ori R20,16
	.dbline 93
;       alteraSpiWrite(ALTERA_REG_DES_RESET, temp);
	mov R18,R20
	ldi R16,22
	xcall _alteraSpiWrite
	.dbline 94
;       wait(50000);
	ldi R16,50000
	ldi R17,195
	xcall _wait
	.dbline 97
; 	  
;       // bring the GS2962 out of reset
;       temp = alteraSpiRead(0x14);
	ldi R16,20
	xcall _alteraSpiRead
	mov R20,R16
	.dbline 98
;       temp |= 0x10;
	ori R20,16
	.dbline 99
; 	  temp &= ~BIT1; //Ali-Add
	andi R20,253
	.dbline 100
;       alteraSpiWrite(ALTERA_REG_SER_RESET, temp);
	mov R18,R20
	ldi R16,20
	xcall _alteraSpiWrite
	.dbline 101
;       wait(50000);
	ldi R16,50000
	ldi R17,195
	xcall _wait
	.dbline 104
; 
;       // put the fpga in loopback mode to get clock to lock up
;       alteraSpiWrite(ALTERA_REG_FPGA_MODE, 0x01);  // put in loopback mode
	ldi R18,1
	ldi R16,13
	xcall _alteraSpiWrite
	.dbline 105
;       alteraSpiWrite(ALTERA_REG_FPGA_MODE, 0x00);  // then back to normal mode
	clr R18
	ldi R16,13
	xcall _alteraSpiWrite
	.dbline 106
;    }
	.dbline 109
; 
;    // initialize the deserializer and serializer
;    gs2970AInit();
	xcall _gs2970AInit
	.dbline 114
;    //gs2962Init();
; 
; #endif
; 
;    ALTERA_SORT();
	xcall _ALTERA_SORT
	.dbline 115
;    ALTERA_read_write();
	xcall _ALTERA_read_write
	.dbline 117
; 	
;    CAT_NORMAL_OPERATION;
	lds R24,101
	ori R24,1
	sts 101,R24
	xjmp L3
L2:
	.dbline 120
; 
;    while(1)
;    {
	.dbline 121
;       WDR();
	wdr
	.dbline 123
;   	  
;       if (isAlteraReady())
	xcall _isAlteraReady
	mov R10,R16
	tst R16
	brne X8
	xjmp L5
X8:
X0:
	.dbline 124
; 	  {
	.dbline 125
; 	     if (fpgaReprogrammed == YES)
	lds R24,_fpgaReprogrammed
	cpi R24,1
	brne L7
X1:
	.dbline 126
; 		 {
	.dbline 127
; 		    fpgaReprogrammed = NO;
	clr R2
	sts _fpgaReprogrammed,R2
	.dbline 128
; 			loopAfterReset = 0;
	sts _loopAfterReset,R2
	.dbline 129
; 			resetAndInit();
	xcall _resetAndInit
	.dbline 130
; 		 }
L7:
	.dbline 156
; #ifdef AMS16_OLD_BOARD
; 	     if (input == NO2)
; 	     {
; 	        GS1559_INPUT2(PORTA, BIT2);	 //DD2
; 		    UNMUTE_GS1574(PORTA, BIT1);	 //UNMUTE 1
; 		 	MUTE_GS1574(PORTA, BIT0);	 	 //MUTE 2
; 	     }
; 	  
; 	  	 else if (input == NO1)
; 	  	 {
; 	        GS1559_INPUT1(PORTA, BIT2);	 //DD1
; 		 	UNMUTE_GS1574(PORTA, BIT0);	 //UNMUTE 2
; 		 	MUTE_GS1574(PORTA, BIT1);	 	 //MUTE 1
; 	     }
; 	
; 	  	 else
; 	  	 {
; 	        MUTE_GS1574(PORTA, BIT0);	 //MUTE 2
; 		 	MUTE_GS1574(PORTA, BIT1);	 //MUTE 1
; 	     }
; #endif
; 	
; #ifdef AMS16_OLD_BOARD
;          PROCESS_SDI_LOCK_STATUS();
; #else
; 	  	 UART0_translate(uart_rx_buffer0); // translate data from main board and return that data is valid and allow for tranmission to occur
	ldi R16,<_uart_rx_buffer0
	ldi R17,>_uart_rx_buffer0
	xcall _UART0_translate
	.dbline 157
; 	  	 UART0_transmit_counter(); // transmit the data to the main board only if it is asking for a response
	xcall _UART0_transmit_counter
	.dbline 159
; 
;       	 if (!resetHappened)
	lds R2,_resetHappened
	tst R2
	brne L9
X2:
	.dbline 160
; 		    gs2970AReadVidInfo(&vidInfo);
	ldi R16,<_vidInfo
	ldi R17,>_vidInfo
	xcall _gs2970AReadVidInfo
L9:
	.dbline 162
; 	  
; 	  	 CD = vidInfo.cd;
	lds R2,_vidInfo
	sts _CD,R2
	.dbline 163
; 	  	 sdi_format = vidInfo.standard;
	lds R2,_vidInfo+1
	sts _sdi_format,R2
	.dbline 165
; 	  
; 	  	 resetIfNewLock();
	xcall _resetIfNewLock
	.dbline 166
; 	  	 countLoopsAfterReset();
	xcall _countLoopsAfterReset
	.dbline 169
; #endif
; 
; 	  	 UART0_translate(uart_rx_buffer0);			 		   // translate data from main board and return that data is valid and allow for tranmission to occur
	ldi R16,<_uart_rx_buffer0
	ldi R17,>_uart_rx_buffer0
	xcall _UART0_translate
	.dbline 170
; 	  	 UART0_transmit_counter();							   // transmit the data to the main board only if it is asking for a response
	xcall _UART0_transmit_counter
	.dbline 172
; 			
; 	  	 ALTERA_SORT();
	xcall _ALTERA_SORT
	.dbline 173
; 	 	 ALTERA_read_write();
	xcall _ALTERA_read_write
	.dbline 177
; 		
; 		 //(SHARC_RESET_PORT) &= ~(sharc_reset);
; 		 	
; 	  	 error0 = ALTERA_ALIGNMENT_CHECK();
	xcall _ALTERA_ALIGNMENT_CHECK
	mov R10,R16
	sts _error0,R10
	.dbline 179
; 			
; 	  	 if (data_sync_verified == YES)
	lds R24,_data_sync_verified
	cpi R24,1
	brne L12
X3:
	.dbline 180
; 	  	 {
	.dbline 184
; #ifdef AMS16_OLD_BOARD
; 	        NORMAL_OPERATION;
; #endif		 
; 		 	error1 = AUDIO_SYNC_CHECK();
	xcall _AUDIO_SYNC_CHECK
	mov R10,R16
	sts _error1,R10
	.dbline 185
; 		 	error2 = SD_CLOCK_PHASE_CHECK();
	xcall _SD_CLOCK_PHASE_CHECK
	mov R10,R16
	sts _error2,R10
	.dbline 186
; 	     }
L12:
	.dbline 188
; 			
; 	  	 if (dolby_mode_active)
	lds R2,_dolby_mode_active
	tst R2
	breq L14
X4:
	.dbline 189
; 	  	 {
	.dbline 190
; 	        DOLBY_DECODER_STATUS();
	xcall _DOLBY_DECODER_STATUS
	.dbline 191
; 	   	 	DOLBY_CAT552_AUDIO_ERROR_CHECK();
	xcall _DOLBY_CAT552_AUDIO_ERROR_CHECK
	.dbline 192
; 	     }
	xjmp L15
L14:
	.dbline 194
; 	  	 else
; 	        RESET_COUNTER();
	xcall _RESET_COUNTER
L15:
	.dbline 216
; 			   	   
; #ifdef AMS16_OLD_BOARD
; 	     if ((reset_enabled == YES) && (global_reset_error_checker <= GLOBAL_RESET_COUNTER))
; 	        global_reset_error_checker++;
;  	     else
; 	     {
;  	        reset_enabled = NO;					 // an error has occurred
; 		 	global_reset_error_checker = 0;
; 	     }
; #endif
; 	 
; #ifdef AMS16_OLD_BOARD
; 	     if ((error2 == YES) && (sdi_format == SD_FORMAT))
; 	     {
; 	        if (reset_enabled == NO)
; 		       GLOBAL_RESET;
; 		
; 		    reset_enabled = YES;
;          }
; #endif
; 			
; 	     if ((error1 == YES) && (CD != NO_LOCK))
	lds R24,_error1
	cpi R24,1
	brne L6
X5:
	lds R2,_CD
	tst R2
	breq L6
X6:
	.dbline 217
; 	     {
	.dbline 218
; 	        SHARC_RESET(1000);
	ldi R16,1000
	ldi R17,3
	xcall _SHARC_RESET
	.dbline 219
; 	     }
	.dbline 240
; 			
; #ifdef AMS16_OLD_BOARD
; 	     if (error0 == YES)
; 	     {
; 	        if (reset_enabled == NO)
; 		    GLOBAL_RESET;
; 		
; 		    reset_enabled = YES;
; 	     }
; #endif
; 			  
; #ifdef AMS16_OLD_BOARD
; 	     if (CD != pCD)
; 	     {
;             if (reset_enabled == NO)
; 		       GLOBAL_RESET;
; 		    reset_enabled = YES;
;          }
; 	     pCD = CD;
; #endif
;       }
	xjmp L6
L5:
	.dbline 242
; 	  else
; 	  {
	.dbline 243
; 	     fpgaReprogrammed = YES;
	ldi R24,1
	sts _fpgaReprogrammed,R24
	.dbline 244
; 	  }	 
L6:
	.dbline 245
;    }	  
L3:
	.dbline 119
	xjmp L2
X7:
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
	.dbline 252
; }
; 
; /** Initialize Atmel Ports
;   * All the non used pins are set as INPUT
;   */
; void port_init(void)
; {
	.dbline 279
; #ifdef AMS16_OLD_BOARD
;    //copy from tim's
; 
;    PORTA = 0xF5;
;    DDRA  = 0x07;
;  
;    PORTB = 0xF4;
;    DDRB  = 0xFF; 
;  
;    PORTC = 0x3F; //m103 output only
;    DDRC  = 0x80;
;  
;    PORTD = 0x00;
;    DDRD  = 0xBF;
;  
;    PORTE = 0x2B;
;    DDRE  = 0x74;
;  
;    PORTF = 0xFF;
;    DDRF  = 0xF4;
;  
;    PORTG = 0x13;
;    DDRG  = 0xFF;
; #else
;    // ( -- | -- | -- | -- | ALTERA16 | ALTERA15 | ALTERA14 | ALTERA13 )
;    // (  I | I  | I  | I  | AltSpiCS | AltSpiClk|AltSpiMosi|AltSpiMiso)
;    PORTA = 0x00;
	clr R2
	out 0x1b,R2
	.dbline 280
;    DDRA  = (BIT3 | BIT2 | BIT1); 
	ldi R24,14
	out 0x1a,R24
	.dbline 285
; 
;    // ( ALTERA12 | ALTERA11 | ALTERA10 | ALTERA9 | ALTERA8 | MSD | MSBC | MSFS )
;    // ( O        | O        | O        | O       | O       | I   | I    | I    )
;    // ( RESET    |  test    |altera_wrt|mute_spk |alteraclk|                   )
;    PORTB = BIT7;
	ldi R24,128
	out 0x18,R24
	.dbline 286
;    DDRB  = (BIT7 | /*BIT6 |*/ BIT5 | BIT4 | BIT3);
	ldi R24,184
	out 0x17,R24
	.dbline 291
;  
;    // ( ALTERA7 | ALTERA6 | ALTERA5 | ALTERA4 | ALTERA3 | ALTERA2 | ALTERA1 | ALTERA0 )
;    // ( O       | I       | I       | I       | I       | I       | I       | I       )
;    // ( altfsync| alt_read|			  		  			  		  			  		  )
;    PORTC = 0x00;
	out 0x15,R2
	.dbline 292
;    DDRC  = BIT7;
	ldi R24,128
	out 0x14,R24
	.dbline 296
;  
;    // ( SHARC_RESET | CONF_DONE | -- | -- | -- | -- | -- | -- )
;    // ( O           | I         | I  | I  | I  | I  | I  | I  )
;    PORTD = BIT7;
	out 0x12,R24
	.dbline 297
;    DDRD  = BIT7;
	out 0x11,R24
	.dbline 301
;  
;    // ( ASDI | CNF_DATA | DCLK | NCS | NCE | -- | TXD0 | RXD0 )
;    // ( I    | I        | I	   | I	 | O   | I  | I	   | I	  )
;    PORTE = 0x00;
	out 0x3,R2
	.dbline 302
;    DDRE  = BIT3;
	ldi R24,8
	out 0x2,R24
	.dbline 307
;  
;    // ( TDI | TDO | TMS | TCK | TXEN | /RXEN | -- | -- )
;    // ( I	| I	  | I	| I	  | O	 | O	 | I  | I  )
;    // (                       |U10_Tx| U8_Rx |
;    PORTF = BIT3;
	sts 98,R24
	.dbline 308
;    DDRF  = (BIT3 | BIT2);
	ldi R24,12
	sts 97,R24
	.dbline 313
;  
;    // ( PB1         | PB2    | ALTERA_RESET | PBLED2 | PBLED1 )
;    // ( I           | I      | O            | I      | O      )
;    // ( CATinstalled|CATerror| ALTERA_RESET |        | CATrst )
;    PORTG = (BIT4 | BIT0);
	ldi R24,17
	sts 101,R24
	.dbline 314
;    DDRG  = (BIT2 | BIT1 | BIT0);
	ldi R24,7
	sts 100,R24
	.dbline -2
L18:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e watchdog_init _watchdog_init fV
	.even
_watchdog_init::
	.dbline -1
	.dbline 322
; #endif   
; }
;  
; /**
;  * Initialize the watchdog
;  */
; void watchdog_init(void)
; {
	.dbline 323
;    WDR(); //this prevents a timout on enabling
	wdr
	.dbline 328
; #ifdef AMS16_OLD_BOARD
;    //Copy from Tim's
;    WDTCR = 0x08; //WATCHDOG ENABLED - dont forget to issue WDRs
; #else
;    WDTCR = (BIT4 | BIT3); //beginning of the timed sequence
	ldi R24,24
	out 0x21,R24
	.dbline 329
;    WDTCR = (BIT3 | BIT2 | BIT1); // pre-scaler = "110" - timeout = 0.9s
	ldi R24,14
	out 0x21,R24
	.dbline -2
L19:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e initialization _initialization fV
	.even
_initialization::
	.dbline -1
	.dbline 337
; #endif   
; }
; 
; /**
;  * init all the peripherals
;  */
; void initialization(void)
; {
	.dbline 338
;    CLI(); 	   			  //disable all interrupts
	cli
	.dbline 339
;    port_init();
	xcall _port_init
	.dbline 340
;    watchdog_init();
	xcall _watchdog_init
	.dbline 341
;    uart0_init();
	xcall _uart0_init
	.dbline 342
;    SEI();   				  //re-enable interrupts
	sei
	.dbline -2
L20:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e resetAndInit _resetAndInit fV
;           temp -> R20
	.even
_resetAndInit::
	st -y,R20
	.dbline -1
	.dbline 350
; }
; 
; /**
;  * reset the FPGA Core and SerDes for 25ms
;  * then Initialize the genum chips
;  */
; void resetAndInit(void)
; {
	.dbline 351
;    NORMAL_OPERATION;  //Make sure it is not reset
	sbi 0x18,7
	.dbline 352
;    GLOBAL_RESET; 	  //pull down reset
	cbi 0x18,7
	.dbline 354
;    //waitMillis(25);
;    wait(50000);
	ldi R16,50000
	ldi R17,195
	xcall _wait
	.dbline 355
;    wait(50000);
	ldi R16,50000
	ldi R17,195
	xcall _wait
	.dbline 356
;    NORMAL_OPERATION;  //take it out of reset
	sbi 0x18,7
	.dbline 358
;    //waitMillis(25);
;    wait(50000);
	ldi R16,50000
	ldi R17,195
	xcall _wait
	.dbline 359
;    wait(50000);
	ldi R16,50000
	ldi R17,195
	xcall _wait
	.dbline 360
;    initAlteraSpi();
	xcall _initAlteraSpi
	.dbline 363
;    
;    // bring the serdes hardware out of reset
;    {
	.dbline 365
; 	  // bring the GS2970A out of reset
;       unsigned char temp = alteraSpiRead(0x16);
	ldi R16,22
	xcall _alteraSpiRead
	mov R20,R16
	.dbline 366
;       waitMillis(50);
	ldi R16,50
	xcall _waitMillis
	.dbline 367
;       temp |= 0x10;
	ori R20,16
	.dbline 368
;       alteraSpiWrite(ALTERA_REG_DES_RESET, temp);
	mov R18,R20
	ldi R16,22
	xcall _alteraSpiWrite
	.dbline 370
;    	  //waitMillis(50);
; 	  wait(50000);
	ldi R16,50000
	ldi R17,195
	xcall _wait
	.dbline 373
; 
;       // bring the GS2962 out of reset
;       temp = alteraSpiRead(0x14);
	ldi R16,20
	xcall _alteraSpiRead
	mov R20,R16
	.dbline 374
;       temp |= 0x10;
	ori R20,16
	.dbline 375
; 	  temp &= ~BIT1; //Ali-Add
	andi R20,253
	.dbline 376
;       alteraSpiWrite(ALTERA_REG_SER_RESET, temp);
	mov R18,R20
	ldi R16,20
	xcall _alteraSpiWrite
	.dbline 378
;    	  //waitMillis(50);
; 	  wait(50000);
	ldi R16,50000
	ldi R17,195
	xcall _wait
	.dbline 381
; 
;       // put the fpga in loopback mode to get clock to lock up
;       alteraSpiWrite(ALTERA_REG_FPGA_MODE, 0x01);  // put in loopback mode
	ldi R18,1
	ldi R16,13
	xcall _alteraSpiWrite
	.dbline 382
;       alteraSpiWrite(ALTERA_REG_FPGA_MODE, 0x00);  // then back to normal mode
	clr R18
	ldi R16,13
	xcall _alteraSpiWrite
	.dbline 383
;    }
	.dbline 386
; 
;    // initialize the deserializer and serializer
;    gs2970AInit();
	xcall _gs2970AInit
	.dbline 389
;    //gs2962Init();
; 
;    resetHappened = YES;
	ldi R24,1
	sts _resetHappened,R24
	.dbline -2
L21:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r temp 20 c
	.dbend
	.dbfunc e resetIfNewLock _resetIfNewLock fV
	.even
_resetIfNewLock::
	.dbline -1
	.dbline 397
; }
; 
; /**
;  * check the lock status, if aquires lock after
;  * a no lock, resets the cores
;  */
; void resetIfNewLock(void)
; {
	.dbline 398
;    if (!resetHappened) //check if it is not already in reset
	lds R2,_resetHappened
	tst R2
	brne L23
X9:
	.dbline 399
;       if ((pCD != CD) && (pCD == NO_LOCK))
	lds R3,_pCD
	lds R2,_CD
	cp R3,R2
	breq L25
X10:
	tst R3
	brne L25
X11:
	.dbline 400
;          resetAndInit();
	xcall _resetAndInit
L25:
L23:
	.dbline 402
;    
;    pCD = CD;
	lds R2,_CD
	sts _pCD,R2
	.dbline -2
L22:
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
	.dbline 409
; }    
; 
; /**
;  * send the 1001 flag to FPGA for non-integer formats
;  */
; void set1001Flag(void)
; {
	.dbline 412
;    unsigned int timingReg;
;     
;    timingReg = gs2970ARead(0x22);
	ldi R16,34
	ldi R17,0
	xcall _gs2970ARead
	movw R10,R16
	.dbline 413
;    if (timingReg & BIT13)
	sbrs R17,5
	rjmp L28
X12:
	.dbline 414
; 	  alteraSpiWrite(ALTERA_REG_FPGA_MODE, 0x00);
	clr R18
	ldi R16,13
	xcall _alteraSpiWrite
	xjmp L29
L28:
	.dbline 416
;    else
;       alteraSpiWrite(ALTERA_REG_FPGA_MODE, 0x10);
	ldi R18,16
	ldi R16,13
	xcall _alteraSpiWrite
L29:
	.dbline -2
L27:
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
	.dbline 423
; }
; 
; /**
;  * send sd_hd and 3G flags to FPGA
;  */
; void writeVideo1Reg(VidInfo *info)
; {
	.dbline 424
;    unsigned char reg10 = 0;
	clr R20
	.dbline 427
;    
;    //set 3G Bit
;    if ((info->standard == LOCK_3GB) || (info->standard == LOCK_3GA))
	movw R30,R22
	ldd R2,z+1
	clr R3
	mov R24,R2
	cpi R24,4
	breq L33
X13:
	cpi R24,3
	brne L31
X14:
L33:
	.dbline 428
;       reg10 |= BIT4;
	ori R20,16
L31:
	.dbline 431
; 
;    //set sd_hd Bit
;    if (info->standard == LOCK_SD)
	movw R30,R22
	ldd R24,z+1
	cpi R24,1
	brne L34
X15:
	.dbline 432
; 	  reg10 |= BIT0;
	ori R20,1
L34:
	.dbline 435
; 	  
;    //set LOCK50 Bit
;    if ( (info->format == GEN_1080P50) || 
	movw R30,R22
	ldd R2,z+2
	clr R3
	mov R24,R2
	cpi R24,45
	breq L41
X16:
	cpi R24,21
	breq L41
X17:
	cpi R24,12
	breq L41
X18:
	cpi R24,4
	breq L41
X19:
	cpi R24,5
	brne L36
X20:
L41:
	.dbline 441
;    	  	(info->format == GEN_1080I50X) || 
; 		(info->format == GEN_1080I50) || 
; 		(info->format == GEN_720P50) ||
;        	(info->format == GEN_720P50EM)
; 	  )     
;    {
	.dbline 442
;       reg10 |= BIT3;
	ori R20,8
	.dbline 443
;    }   
L36:
	.dbline 445
;    
;    alteraSpiWrite(ALTERA_REG_VIDEO_1, reg10);
	mov R18,R20
	ldi R16,16
	xcall _alteraSpiWrite
	.dbline -2
L30:
	.dbline 0 ; func end
	xjmp pop_xgsetF000
	.dbsym r reg10 20 c
	.dbsym r info 22 pS[_VidInfo]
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
	.dbline 452
; }
; 
; /**
;  * send 10bit/20bit video flag to FPGA
;  */
; void writeReg1213(VidInfo *info)
; {
	.dbline 453
;    unsigned char reg12 = 0x0A;
	ldi R22,10
	.dbline 454
;    unsigned char reg13 = 0xC8;
	ldi R20,200
	.dbline 456
;    
;    if ((info->standard == LOCK_HD) || (info->standard == LOCK_3GA) || (info->standard == LOCK_3GB))
	movw R30,R10
	ldd R2,z+1
	clr R3
	mov R24,R2
	cpi R24,2
	breq L46
X21:
	cpi R24,3
	breq L46
X22:
	cpi R24,4
	brne L43
X23:
L46:
	.dbline 457
;    {
	.dbline 458
;       reg12 |= BIT4;
	ori R22,16
	.dbline 459
; 	  reg13 |= BIT2;
	ori R20,4
	.dbline 460
;    }
	xjmp L44
L43:
	.dbline 462
;    else
;    {
	.dbline 463
;       NOP();
	nop
	.dbline 464
;    }
L44:
	.dbline 465
;    alteraSpiWrite(0x12, reg12);
	mov R18,R22
	ldi R16,18
	xcall _alteraSpiWrite
	.dbline 466
;    alteraSpiWrite(0x13, reg13);
	mov R18,R20
	ldi R16,19
	xcall _alteraSpiWrite
	.dbline -2
L42:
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
	.dbline 474
; }
; 
; /**
;  * send the necessary flags to fpga on the 3rd loop after each reset
;  * does'nt allow to do a new reset until the 10th loop after reset
;  */
; void countLoopsAfterReset(void)
; {
	.dbline 475
;    if (resetHappened)
	lds R2,_resetHappened
	tst R2
	breq L48
X24:
	.dbline 476
;    {
	.dbline 477
; 	  if (loopAfterReset < 2)
	lds R24,_loopAfterReset
	cpi R24,2
	brsh L50
X25:
	.dbline 478
; 	  {
	.dbline 479
; 		 loopAfterReset++;
	subi R24,255    ; addi 1
	sts _loopAfterReset,R24
	.dbline 480
;       }
	xjmp L51
L50:
	.dbline 481
; 	  else if (loopAfterReset < 3)
	lds R24,_loopAfterReset
	cpi R24,3
	brsh L52
X26:
	.dbline 482
; 	  {
	.dbline 483
; 	     gs2970ASetPayloadID(&vidInfo);
	ldi R16,<_vidInfo
	ldi R17,>_vidInfo
	xcall _gs2970ASetPayloadID
	.dbline 484
; 		 set1001Flag();
	xcall _set1001Flag
	.dbline 485
; 	  	 writeVideo1Reg(&vidInfo);
	ldi R16,<_vidInfo
	ldi R17,>_vidInfo
	xcall _writeVideo1Reg
	.dbline 486
; 	  	 writeReg1213(&vidInfo);
	ldi R16,<_vidInfo
	ldi R17,>_vidInfo
	xcall _writeReg1213
	.dbline 487
; 		 loopAfterReset++;
	lds R24,_loopAfterReset
	subi R24,255    ; addi 1
	sts _loopAfterReset,R24
	.dbline 488
; 	  }
	xjmp L53
L52:
	.dbline 489
; 	  else if (loopAfterReset < 10)
	lds R24,_loopAfterReset
	cpi R24,10
	brsh L54
X27:
	.dbline 490
; 	  {
	.dbline 491
; 	     loopAfterReset++;
	subi R24,255    ; addi 1
	sts _loopAfterReset,R24
	.dbline 492
; 	  }	 
	xjmp L55
L54:
	.dbline 494
; 	  else
;       {
	.dbline 495
; 		 resetHappened = NO;
	clr R2
	sts _resetHappened,R2
	.dbline 496
; 		 loopAfterReset = 0;
	sts _loopAfterReset,R2
	.dbline 497
; 		 oneTime = 1;
	ldi R24,1
	sts _oneTime,R24
	.dbline 498
;       }		 		 		 	
L55:
L53:
L51:
	.dbline 499
;    } 
L48:
	.dbline -2
L47:
	.dbline 0 ; func end
	ret
	.dbend
	.area bss(ram, con, rel)
	.dbfile C:\DOCUME~1\TIMCLA~1\Desktop\NEWFOL~1\v600\ams16.c
_vidInfo::
	.blkb 5
	.dbsym e vidInfo _vidInfo S[_VidInfo]
_pCD::
	.blkb 1
	.dbsym e pCD _pCD c
; }
; 
