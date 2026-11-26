#include <iom128v.h>	//The ATMEGA128 header file supplied by ICC AVR
#include <macros.h>		//The Asm-to-C header file for common functions such as NOP, WDR etc.

#include "common.h"
#include "gennum.h"

unsigned char smpte;
unsigned char CD = NO;
unsigned char sd_hd;
unsigned char sdi_format;


void PROCESS_SDI_LOCK_STATUS(void)
{
   if (smpte != NO_LOCK)
   {
      CD = 1;
	  if (sd_hd != 0)
	  {
	     sdi_format = SD_FORMAT;
	  }
	  else
	  {
	     sdi_format = HD_FORMAT;
	  }
   }	 	  	 	   	  	  
   else
   {
      CD = 0;
	  sdi_format = NO_LOCK;
   }	 
}
