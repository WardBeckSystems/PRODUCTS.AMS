#ifndef __EEPROM_H
#define __EEPROM_H

#define KEY_ADDRESS_MODE		230

#define SOURCE_ADDRESS			KEY_ADDRESS_MODE - 7

void SAVE_DATA(unsigned char address1, unsigned char data1);

#endif