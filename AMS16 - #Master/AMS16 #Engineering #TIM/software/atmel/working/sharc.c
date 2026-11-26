#include "common.h"

void init_SHARC(void);
void SHARC_RESET(unsigned int delay);

/******************************************************************/
void init_SHARC(void)
{
 (SHARC_RESET_PORT) |= (sharc_reset);		 // take the SHARC out of reset
}
/*****************************************************************/
void SHARC_RESET(unsigned int delay)
{
 SHARC_RESET_PORT &= ~sharc_reset;	  // reset the SHARC

 while (delay != 0){
  WDR();
  delay--;
  }
SHARC_RESET_PORT |= sharc_reset;		  // take the SHARC out of reset
}
/*****************************************************************/


