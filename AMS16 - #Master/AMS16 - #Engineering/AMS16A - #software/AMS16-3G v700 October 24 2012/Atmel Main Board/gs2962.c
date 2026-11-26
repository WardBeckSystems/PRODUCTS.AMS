#include "common.h"
#include "gs2962.h"
#include "gspi.h"

/**
 *  write a 16-bit word to the gs2962.
 *
 *  Params:
 *     addr   - address on device
 *     data   - value to be written
 */
void gs2962Write(unsigned int addr, unsigned int data)
{
   gspiWrite(GS2962_SELECT, addr, data);
}

/**
 *  read a 16-bit word from the gs2962.
 *
 *  Params:
 *     addr   - address on device
 *
 *  Return:
 *     value read from the specified address
 */
unsigned int gs2962Read(unsigned int addr)
{
   return gspiRead(GS2962_SELECT, addr);
}
