#include "gspi.h"
#include "altspi.h"

#define GSPI_SCLK_HIGH     ALTERA_SCLK_HIGH
#define GSPI_SCLK_LOW      ALTERA_SCLK_LOW

#define GSPI_MOSI_HIGH     ALTERA_MOSI_HIGH
#define GSPI_MOSI_LOW      ALTERA_MOSI_LOW

#define GSPI_MISO_READ     ALTERA_MISO_READ

/**
 *  chip select is done by setting a register in the Altera FPGA
 */
void gspiSelect(unsigned char device)
{
   alteraSpiWrite(ALTERA_REG_EXT_CS, device);
}

/**
 *  write a byte to the selected gspi device.
 */
unsigned char gspiWriteByte(unsigned char data)
{
   unsigned char ix;
   unsigned char in_data = 0;
   // clock in data on rising edge, MSB first
   for (ix = 0; ix < 8; ix++)
   {
      if ((data & BIT7) != 0)
         GSPI_MOSI_HIGH;
      else
         GSPI_MOSI_LOW;

      data <<= 1;

      //wait(1000); //Ali-Add
      GSPI_SCLK_HIGH;
      NOP(); //Ali-Add
	  //wait(500); //Ali-Add
	  GSPI_SCLK_LOW;

      in_data <<= 1;
      if (GSPI_MISO_READ != 0)
         in_data |= 0x01;
      else
         in_data |= 0x00;
   }

   return in_data;
}

/**
 *  read a byte from the selected gspi device.
 */
unsigned char gspiReadByte(void)
{
   unsigned char ix;
   unsigned char data = 0;

   // MSB of output is ready following trailing edge of last write cycle
   // Therefore, we should read before cycling the clock
   for (ix = 0; ix < 8; ix++)
   {
      data <<= 1;

      if (GSPI_MISO_READ != 0)
         data |= 0x01;
      else
         data |= 0x00;

      //wait(1000); //Ali-Add
      GSPI_SCLK_HIGH;
      NOP(); //Ali-Add
	  //wait(500); //Ali-Add
      GSPI_SCLK_LOW;
   }
   return data;
}

/**
 *  write a 16-bit word to the selected gspi device.
 */
void gspiWriteWord(unsigned int data)
{
   unsigned char msb = (unsigned char) (data >> 8);
   unsigned char lsb = (unsigned char) data;
   unsigned char msbin = gspiWriteByte(msb);
   unsigned char lsbin = gspiWriteByte(lsb);
}

/**
 *  write a 16-bit word to the selected gspi device.
 */
unsigned int gspiReadWord(void)
{
   unsigned char msb = gspiReadByte();
   unsigned char lsb = gspiReadByte();

   return lsb | (((unsigned int) msb) << 8);
}

/**
 *  write a 16-bit word to the selected gspi device.
 *
 *  Params:
 *     device - device to be selected
 *     addr   - address on device
 *     data   - value to be written
 */
void gspiWrite(unsigned char device, unsigned int addr, unsigned int data)
{
   // clear all control bits out of the command word
   addr = addr & GSPI_ADDR_MASK;

   gspiSelect(device);

   // clock idles low
   GSPI_SCLK_LOW;

   gspiWriteWord(addr);
   gspiWriteWord(data);

   // deselect the device
   gspiSelect(ALTERA_CS_NONE);
}

/**
 *  read a 16-bit word from the selected gspi device.
 *
 *  Params:
 *     device - device to be selected
 *     addr   - address on device
 *
 *  Return:
 *     value read from the specified device and address
 *
 *  Comment:
 *     Gennum datasheet says we must read at least 2 words
 *     using autoincrement in order to reliably read the LSB.
 *     So, we read 2 words and discard the second.
 */
unsigned int gspiRead(unsigned char device, unsigned int addr)
{
   unsigned int data;

   // clear all control bits out of the command word
   addr = addr & GSPI_ADDR_MASK;

   gspiSelect(device);

   // clock idles low
   GSPI_SCLK_LOW;

   gspiWriteWord(addr | GSPI_READ_FLAG | GSPI_AUTO_FLAG);
   data = gspiReadWord();

   // read a second work to work around Gennum bug
   gspiReadWord();

   // deselect the device
   gspiSelect(ALTERA_CS_NONE);

   return data;
}

