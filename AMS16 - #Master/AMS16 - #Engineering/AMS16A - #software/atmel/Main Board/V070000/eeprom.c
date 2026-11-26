#include <iom128v.h>	//The ATMEGA128 header file supplied by ICC AVR
#include <macros.h>		//The Asm-to-C header file for common functions such as NOP, WDR etc.
#include <eeprom.h>		//The EEPROM read and write functions

#include "common.h"
#include "eeprom.h"

void SAVE_DATA(unsigned char address1, unsigned char data1)
{
   while (EEPROMwrite(address1, data1))
      WDR();
}
