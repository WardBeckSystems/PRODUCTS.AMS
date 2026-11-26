//AMS8-5 for AMS8-1B

#include <iom128v.h>	//The ATMEGA128 header file supplied by ICC AVR
#include <macros.h>		//The Asm-to-C header file for common functions such as NOP, WDR etc.
#include <eeprom.h>		//The EEPROM read and write functions
#include "AMS8-5.h"

void SHIFT_OUT(unsigned char data_out);

/********************************************************************/
void SHIFT_OUT(unsigned char data_out)
{
 unsigned char i;
 
 SHIFT_STROBE_LOW;
 SHIFT_CLOCK_LOW;		  	  	  // have clock low
 
 for (i=0;i<BIT_COUNTER;i++) 	  			  //BIT COUNTER = 8
 {
  if ((data_out & BIT7) == 0)
  	 SHIFT_DATA_WRITE_LOW;		   	      // send 0 for data
  else
  	 SHIFT_DATA_WRITE_HIGH;			  // send 1 for data
  
  data_out = data_out << 1;	 	  // left shift 1 place

  SHIFT_CLOCK_HIGH;
  SHIFT_CLOCK_LOW;
  }
  
  SHIFT_STROBE_HIGH;
}

