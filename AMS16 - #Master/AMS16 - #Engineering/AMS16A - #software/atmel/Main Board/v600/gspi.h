#ifndef _GSPI_C
#define _GSPI_C

#define GSPI_ADDR_MASK  0x0FFF         // 12 bit address
#define GSPI_READ_FLAG  0x8000         // set MSB high to read
#define GSPI_AUTO_FLAG  0x1000         // set to autoincrement addresses

void gspiWrite(unsigned char device, unsigned int addr, unsigned int data);
unsigned int gspiRead(unsigned char device, unsigned int addr);

#endif
