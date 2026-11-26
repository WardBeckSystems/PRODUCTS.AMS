#include "altspi.h"

/**
 *  initialize the io pins to talk to the altera
 */
void  initAlteraSpi(void)
{
   // MOSI on PA1
   PORTA &= ~BIT1;
   DDRA |= BIT1;
   
   // SCLK on PA2
   PORTA &= ~BIT2;
   DDRA |= BIT2;
   
   // CS on PA3, active high 
   PORTA &= ~BIT3;
   DDRA |= BIT3;
   
   // MISO on PA0
   PORTA &= ~BIT0;
   DDRA &= ~BIT0;
}

/**
 *  single byte read/write to the fpga.
 */
unsigned char alteraSpiRWByte(unsigned char odata)
{
   unsigned char ix;
   unsigned char idata = 0;

   for (ix = 0; ix < 8; ix++)
   {
      // clock out data on leading edge, MSB first
      if ((odata & BIT7) != 0)
         ALTERA_MOSI_HIGH;
      else
         ALTERA_MOSI_LOW;

      odata <<= 1;

      ALTERA_SCLK_HIGH;
      NOP();
	  ALTERA_SCLK_LOW;

      // clock in data following trailing edge, MSB first
      idata <<= 1;
      if ((ALTERA_MISO_READ) != 0)
         idata |= 0x01;
      else
         idata |= 0x00;
   }
   return idata;
}

/**
 *  single register read/write operation to the fpga.
 */
unsigned char alteraSpiReadWrite(unsigned char addr, unsigned char data)
{
   // value stored in the register
   unsigned char regval;

   ALTERA_CS_HIGH;                     // chip select
   ALTERA_SCLK_LOW;                   // clock to idle

   alteraSpiRWByte(addr);                 // write the address
   regval = alteraSpiRWByte(data);        // write the data

   // leave output pin in consistent state
   ALTERA_MOSI_LOW;
   ALTERA_CS_LOW;                      // deselect

   return regval;
}

/**
 *  write an 8-bit regval to the specified address
 */
void alteraSpiWrite(unsigned char address, unsigned char regval)
{
   alteraSpiReadWrite(address & ~ALTERA_READ_FLAG, regval);
}

/**
 *  read an 8-bit register value from the specified address
 */
unsigned char alteraSpiRead(unsigned char address)
{
   return alteraSpiReadWrite(address | ALTERA_READ_FLAG, 0);
}

