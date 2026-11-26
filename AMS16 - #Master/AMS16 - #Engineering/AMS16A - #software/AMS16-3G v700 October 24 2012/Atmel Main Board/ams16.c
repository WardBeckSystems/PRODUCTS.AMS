#include <iom128v.h>	//The ATMEGA128 header file supplied by ICC AVR
#include <macros.h>		//The Asm-to-C header file for common functions such as NOP, WDR etc.

#include "common.h"
#include "uart0.h"
#include "altera.h"
#include "sharc.h"
#include "dolby.h"
#include "gennum.h"

#include "altspi.h"
#include "gs2962.h"
#include "gs2970A.h"

/*****************************************************************************/
//#define AMS16_OLD_BOARD

/*****************************************************************************/
/** Variables */

//Copy from Tim's Code
unsigned char reset_enabled = NO;
unsigned int global_reset_error_checker = 0;
unsigned char error2 = 0;
unsigned char error1 = 0;
unsigned char error0 = 0;
unsigned char pCD;
unsigned char pInput = NO1;

//New Variables
VidInfo vidInfo;
unsigned char resetHappened = YES;
unsigned char loopAfterReset = 0;
unsigned char fpgaReprogrammed = NO;

unsigned char oneTime = 0;

/*****************************************************************************/
/** function prototypes */
void initialization(void);
void resetAndInit(void);
void resetIfNewLock(void);
void countLoopsAfterReset(void);

void set1001Flag(void);
void writeVideo1Reg(VidInfo *info);
void writeReg1213(VidInfo *info);
void changeInput(char inputButton); //Ad Add
/*****************************************************************************/
/** functions */
/***************************************************
 * MAIN PROGRAM
 ***************************************************/
void main(void)
{
   initialization();								 
 
   ALTERA_FSYNCH_LOW;
	
   CAT_RESET;
	
   wait(4500);
   
   SHARC_RESET(1000);
	
   wait(3000);

   wait(50000);
   wait(50000);
   wait(50000);
   wait(50000);
   wait(50000);
   NORMAL_OPERATION;  //Make sure it is not reset
   wait(50000);
   wait(50000);
   GLOBAL_RESET; //pull down reset
   wait(50000);
   wait(50000);
   NORMAL_OPERATION;  //take it out of reset
   wait(50000);
   wait(50000);
   initAlteraSpi();
   
   // bring the serdes hardware out of reset
   {
      // bring the GS2970 out of reset
      unsigned char temp = alteraSpiRead(0x16);
      temp |= 0x10;
      alteraSpiWrite(ALTERA_REG_DES_RESET, temp);
      wait(50000);
	  
      // bring the GS2962 out of reset
      temp = alteraSpiRead(0x14);
      temp |= 0x10;
	  temp &= ~BIT1; //Ali-Add
      alteraSpiWrite(ALTERA_REG_SER_RESET, temp);
      wait(50000);

      // put the fpga in loopback mode to get clock to lock up
      alteraSpiWrite(ALTERA_REG_FPGA_MODE, 0x01);  // put in loopback mode
      alteraSpiWrite(ALTERA_REG_FPGA_MODE, 0x00);  // then back to normal mode
   }

   // initialize the deserializer and serializer
   gs2970AInit();
   //gs2962Init();

   ALTERA_SORT();
   ALTERA_read_write();
	
   CAT_NORMAL_OPERATION;
   
   while(1)
   {
      WDR();
  	  
      if (isAlteraReady())
	  {
	     if (fpgaReprogrammed == YES)
		 {
		    fpgaReprogrammed = NO;
			loopAfterReset = 0;
			resetAndInit();
		 }
	
	  	 UART0_translate(uart_rx_buffer0); // translate data from main board and return that data is valid and allow for tranmission to occur
	  	 UART0_transmit_counter(); // transmit the data to the main board only if it is asking for a response

      	 if (!resetHappened)
		    gs2970AReadVidInfo(&vidInfo);
			
		 CD = vidInfo.cd;
	  	 sdi_format = vidInfo.standard;
	  
	  	 resetIfNewLock();
	  	 countLoopsAfterReset();

	  	 UART0_translate(uart_rx_buffer0);			 		   // translate data from main board and return that data is valid and allow for tranmission to occur
	  	 UART0_transmit_counter();							   // transmit the data to the main board only if it is asking for a response
			
	  	 ALTERA_SORT();
	 	 ALTERA_read_write();
		
		 //(SHARC_RESET_PORT) &= ~(sharc_reset);
		 	
	  	 error0 = ALTERA_ALIGNMENT_CHECK();
			
	  	 if (data_sync_verified == YES)
	  	 {
		 	error1 = AUDIO_SYNC_CHECK();
		 	error2 = SD_CLOCK_PHASE_CHECK();
	     }
			
	  	 if (dolby_mode_active)
	  	 {
	        DOLBY_DECODER_STATUS();
	   	 	DOLBY_CAT552_AUDIO_ERROR_CHECK();
	     }
	  	 else
	        RESET_COUNTER();
	 
	     if ((error1 == YES) && (CD != NO_LOCK))
	     {
	        SHARC_RESET(1000);
	     }
/*Adam Add Start	*/
	   	 if (input != pInput)
		    changeInput(input);
		 
		 pInput = input;	
		 
		 set1001Flag();
/*Ad add End		*/		 
      }
	  else
	  {
	     fpgaReprogrammed = YES;
	  }
   }	  
}

/** Initialize Atmel Ports
  * All the non used pins are set as INPUT
  */
void port_init(void)
{
   // ( -- | -- | -- | -- | ALTERA16 | ALTERA15 | ALTERA14 | ALTERA13 )
   // (  I | I  | I  | I  | AltSpiCS | AltSpiClk|AltSpiMosi|AltSpiMiso)
   PORTA = 0x00;
   DDRA  = (BIT3 | BIT2 | BIT1); 

   // ( ALTERA12 | ALTERA11 | ALTERA10 | ALTERA9 | SPI_MISO | SPI_MOSI | SPI_SCLK | SPI_SS_N )
   // ( O        | O        | O        | O       | I        | O        | O        | O        )
   // ( RESET    |  test    |altera_wrt|mute_spk |alteraclk|                   )
   PORTB = BIT7;
   DDRB  = (BIT7 | /*BIT6 |*/ BIT5 | BIT4);/* | BIT2 | BIT1 | BIT0);*/

    
   // ( ALTERA7 | ALTERA6 | ALTERA5 | ALTERA4 | ALTERA3 | ALTERA2 | ALTERA1 | ALTERA0 )
   // ( O       | I       | I       | I       | I       | I       | I       | I       )
   // ( altfsync| alt_read|			  		  			  		  			  		  )
  
  PORTC = 0x00;
  DDRC  = BIT7;
    
   // ( SHARC_RESET | CONF_DONE | -- | -- | ALTERA8 | MSD | MSBC | MSFS )
   // ( O           | I         | I  | I  | O       | I   | I    | I    )
  PORTD = BIT7;
  DDRD  = (BIT7 | BIT3);
 
   // ( ASDI | CNF_DATA | DCLK | NCS | NCE | -- | TXD0 | RXD0 )
   // ( I    | I        | I	   | I	 | O   | I  | I	   | I	  )
   PORTE = 0x00;
   DDRE  = BIT3;
 
   // ( TDI | TDO | TMS | TCK | TXEN | /RXEN | -- | -- )
   // ( I	| I	  | I	| I	  | O	 | O	 | I  | I  )
   // (                       |U10_Tx| U8_Rx |
   PORTF = BIT3;
   DDRF  = (BIT3 | BIT2);
 
   // ( PB1         | PB2    | ALTERA_RESET | PBLED2 | PBLED1 )
   // ( I           | I      | O            | I      | O      )
   // ( CATinstalled|CATerror| ALTERA_RESET |        | CATrst )
   PORTG = (BIT4 | BIT0);
   DDRG  = (BIT2 | BIT1 | BIT0);
}
 
/**
 * Initialize the watchdog
 */
void watchdog_init(void)
{
   WDR(); //this prevents a timout on enabling
   WDTCR = (BIT4 | BIT3); //beginning of the timed sequence
   WDTCR = (BIT3 | BIT2 | BIT1); // pre-scaler = "110" - timeout = 0.9s
}

/**
 * init all the peripherals
 */
void initialization(void)
{
   CLI(); 	   			  //disable all interrupts
   port_init();
   watchdog_init();
   uart0_init();
   SEI();   				  //re-enable interrupts
}

/**
 * reset the FPGA Core and SerDes for 25ms
 * then Initialize the genum chips
 */
void resetAndInit(void)
{
   NORMAL_OPERATION;  //Make sure it is not reset
/* adam add start */
   wait(50000);
   wait(50000);  
/* adam add end */   
   GLOBAL_RESET; 	  //pull down reset
   //waitMillis(25);
   wait(50000);
   wait(50000);
   NORMAL_OPERATION;  //take it out of reset
   //waitMillis(25);
   wait(50000);
   wait(50000);
   initAlteraSpi();
  
   // bring the serdes hardware out of reset
   {
	  // bring the GS2970A out of reset
      unsigned char temp = alteraSpiRead(0x16);
      waitMillis(50);
      temp |= 0x10;
      alteraSpiWrite(ALTERA_REG_DES_RESET, temp);
   	  //waitMillis(50);
	  wait(50000);

      // bring the GS2962 out of reset
      temp = alteraSpiRead(0x14);
      temp |= 0x10;
	  temp &= ~BIT1; //Ali-Add
      alteraSpiWrite(ALTERA_REG_SER_RESET, temp);
   	  //waitMillis(50);
	  wait(50000);

      // put the fpga in loopback mode to get clock to lock up
      alteraSpiWrite(ALTERA_REG_FPGA_MODE, 0x01);  // put in loopback mode
      alteraSpiWrite(ALTERA_REG_FPGA_MODE, 0x00);  // then back to normal mode
   }

   // initialize the deserializer and serializer
   gs2970AInit();
   //gs2962Init();

   resetHappened = YES;
}

/**
 * check the lock status, if aquires lock after
 * a no lock, resets the cores
 */
void resetIfNewLock(void)
{
   if (!resetHappened) //check if it is not already in reset
      if ((pCD != CD) && (pCD == NO_LOCK))
         resetAndInit();
   
   pCD = CD;
}    

/**
 * send the 1001 flag to FPGA for non-integer formats
 */
void set1001Flag(void)
{
   unsigned int timingReg;
    
   timingReg = gs2970ARead(0x22);
   if (timingReg & BIT13)
	  alteraSpiWrite(ALTERA_REG_FPGA_MODE, 0x00);
   else
      alteraSpiWrite(ALTERA_REG_FPGA_MODE, 0x10);
}

/**
 * send sd_hd and 3G flags to FPGA
 */
void writeVideo1Reg(VidInfo *info)
{
   unsigned char reg10 = 0;

   
   //set 3G Bit
   if ((info->standard == LOCK_3GB) || (info->standard == LOCK_3GA))
      reg10 |= BIT4;

   //set sd_hd Bit
   if (info->standard == LOCK_SD)
	  reg10 |= BIT0;
	  
   //set LOCK50 Bit
   if ( (info->format == GEN_1080P50) || 
   	  	(info->format == GEN_1080I50X) || 
		(info->format == GEN_1080I50) || 
		(info->format == GEN_720P50) ||
       	(info->format == GEN_720P50EM)
	  )     
   {
      reg10 |= BIT3;
   }   

/* Adam Add Start */
   if (input == NO1)
   {
	  reg10 &= ~BIT6;
   }
   if (input == NO2)
   {
   	  reg10 |= BIT6;
   }
   if (info->standard == LOCK_3GB)
   {
	   reg10 |= BIT7; //active high disables audio input.
   }
   else
   {
       reg10 &= ~BIT7;
   }	   
/* Adam Add End */  
   alteraSpiWrite(ALTERA_REG_VIDEO_1, reg10);
}

//Ad Add Start
/**
 * send input to FPGA
 */
void changeInput(char inputButton)
{
   unsigned char reg10 = 0;

   if (inputButton == NO2)
   {
   	  reg10 |= BIT6;
   }

   alteraSpiWrite(ALTERA_REG_VIDEO_1, reg10);
}
//Ad Add End

/**
 * send 10bit/20bit video flag to FPGA
 */
void writeReg1213(VidInfo *info)
{
   unsigned char reg12 = 0x0A;
   unsigned char reg13 = 0xC8;
   
   if ((info->standard == LOCK_HD) || (info->standard == LOCK_3GA) || (info->standard == LOCK_3GB))
   {
      reg12 |= BIT4;
	  reg13 |= BIT2;
   }
   else
   {
      NOP();
   }
   alteraSpiWrite(0x12, reg12);
   alteraSpiWrite(0x13, reg13);
}

/**
 * send the necessary flags to fpga on the 3rd loop after each reset
 * does'nt allow to do a new reset until the 45th loop after reset
 */
void countLoopsAfterReset(void)
{
   if (resetHappened)
   {
	  if (loopAfterReset < 9)
	  {
		 loopAfterReset++;
      }
	  else if (loopAfterReset < 10)
	  {
	     gs2970ASetPayloadID(&vidInfo);
		 set1001Flag();
	  	 writeVideo1Reg(&vidInfo);
	  	 writeReg1213(&vidInfo);
		 loopAfterReset++;
	  }
	  else if (loopAfterReset < 75)
	  {
	     loopAfterReset++;
	  }	 
	  else
      {
		 resetHappened = NO;
		 loopAfterReset = 0;
		 oneTime = 1;
      }		 		 		 	
   } 
}