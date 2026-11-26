#include <iom128v.h>	//The ATMEGA128 header file supplied by ICC AVR
#include <macros.h>		//The Asm-to-C header file for common functions such as NOP, WDR etc.

#include "common.h"
#include "sharc.h"

/**
 * reset SHARC for a period
 */
void SHARC_RESET(unsigned int delay)
{
   (SHARC_RESET_PORT) &= ~(sharc_reset);	  // reset the SHARC
   wait(delay);
   (SHARC_RESET_PORT) |= (sharc_reset);		  // take the SHARC out of reset
}
