#include <iom128v.h>	//The ATMEGA128 header file supplied by ICC AVR
#include <macros.h>		//The Asm-to-C header file for common functions such as NOP, WDR etc.

#include "common.h"

/**
 * wait for some time
 */
void wait(unsigned int time)
{
   while(time)
   {
      WDR();
	  time--;
   }
}	 

/**
 * waits approximately for t milliseconds
 * t must not be bigger than 93
 */
void waitMillis(unsigned char t)
{
   unsigned int time = t * 700;
   wait(time);
}

unsigned char INVERT_DATA(unsigned char data)
{
   unsigned char i;
 
   i = data ^ 0xFF;				   //invert data

   return i;
}  
