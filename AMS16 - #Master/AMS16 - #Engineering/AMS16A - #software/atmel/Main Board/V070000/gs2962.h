#ifndef _GS2962_H
#define _GS2962_H

#define GS2962_SELECT  0x02    

/** write a 16-bit word to the gs2962 */
void gs2962Write(unsigned int addr, unsigned int data);

/** read a 16-bit word from the gs2962 */
unsigned int gs2962Read(unsigned int addr);


#endif