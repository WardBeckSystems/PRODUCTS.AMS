/************************************************************************
 *
 * def21266.h
 *
 * (c) Copyright 2003-2004 Analog Devices, Inc.  All rights reserved.
 * $Revision: 1.10 $
 ************************************************************************/

/* Last Modification on: $Date: 2004/03/11 10:31:45 $ */


/*
 * def21266.h
 * Includes def2126x.h and also contains the additional definitions needed
 * for SPORT4 and SPORT5
 */


#ifndef __DEF21266_H_
#define __DEF21266_H_

#include <def2126x.h>


// Additional definitions for SPORT4 and SPORT5

#define SPCTL4      (0x800) // SPORT 4 control register
#define SPCTL5      (0x801) // SPORT 5 control register
#define DIV4        (0x802) // SPORT 4 divisor for transmit/receive SCLK4 and FS4
#define DIV5        (0x803) // SPORT 5 divisor for transmit/receive SCLK5 and FS5
#define SPMCTL45    (0x804) // SPORTs 4 & 5 Multichannel Control Register
#define MT4CS0      (0x805) // SPORT 4 multichannel tx select, channels 31 - 0
#define MT4CS1      (0x806) // SPORT 4 multichannel tx select, channels 63 - 32
#define MT4CS2      (0x807) // SPORT 4 multichannel tx select, channels 95 - 64
#define MT4CS3      (0x808) // SPORT 4 multichannel tx select, channels 127 - 96
#define MR5CS0      (0x809) // SPORT 5 multichannel rx select, channels 31 - 0
#define MR5CS1      (0x80A) // SPORT 5 multichannel rx select, channels 63 - 32
#define MR5CS2      (0x80B) // SPORT 5 multichannel rx select, channels 95 - 64
#define MR5CS3      (0x80C) // SPORT 5 multichannel rx select, channels 127 - 96
#define MT4CCS0     (0x80D) // SPORT 4 multichannel tx compand select, channels 31 - 0
#define MT4CCS1     (0x80E) // SPORT 4 multichannel tx compand select, channels 63 - 32
#define MT4CCS2     (0x80F) // SPORT 4 multichannel tx compand select, channels 95 - 64
#define MT4CCS3     (0x810) // SPORT 4 multichannel tx compand select, channels 127 - 96
#define MR5CCS0     (0x811) // SPORT 5 multichannel rx compand select, channels 31 - 0
#define MR5CCS1     (0x812) // SPORT 5 multichannel rx compand select, channels 63 - 32
#define MR5CCS2     (0x813) // SPORT 5 multichannel rx compand select, channels 95 - 64
#define MR5CCS3     (0x814) // SPORT 5 multichannel rx compand select, channels 127 - 96

#define TXSP4A      (0x860) // SPORT 4A transmit data register
#define RXSP4A      (0x861) // SPORT 4A receive data register
#define TXSP4B      (0x862) // SPORT 4B transmit data register
#define RXSP4B      (0x863) // SPORT 4B receive data register
#define TXSP5A      (0x864) // SPORT 5A transmit data register
#define RXSP5A      (0x865) // SPORT 5A receive data register
#define TXSP5B      (0x866) // SPORT 5B transmit data register
#define RXSP5B      (0x867) // SPORT 5B receive data register

#define SP5I    (BIT_16) // Bit 16 - SPORT 5 Interrupt
#define SP4I    (BIT_2) // Bit 2 - SPORT 4 interrupt
#define SP4IMSK (BIT_12)    // Bit 12 - SPORT4 Interrupt Mask
#define SP4IMSKP    (BIT_22)    // Bit 22 - SPORT4 Interrupt Mask Pointer

#define DMAS4A  (BIT_24)    // SPORT4 Channel A status
#define DMAS4B  (BIT_25)    // SPORT4 Channel B status
#define DMAS5A  (BIT_26)    // SPORT5 Channel A status
#define DMAS5B  (BIT_27)    // SPORT5 Channel B status
#define DMACHS4A    (BIT_28)    // SPORT4 Channel A status
#define DMACHS4B    (BIT_29)    // SPORT4 Channel B status
#define DMACHS5A    (BIT_30)    // SPORT5 Channel A status
#define DMACHS5B    (BIT_31)    // SPORT5 Channel B status

#define SPCNT3      (0x816) // SPORT Count register - status information for internal clock and fs
#define IISP4A      (0x840) // Internal memory DMA address
#define IMSP4A      (0x841)   // Internal memory DMA access modifier
#define CSP4A       (0x842) // Contains number of DMA transfers remaining
#define CPSP4A      (0x843) // Points to next DMA parameters
#define IISP4B      (0x844) // Internal memory DMA address
#define IMSP4B      (0x845)   // Internal memory DMA access modifier
#define CSP4B       (0x846) // Contains number of DMA transfers remaining
#define CPSP4B      (0x847) // Points to next DMA parameters
#define IISP5A      (0x848) // Internal memory DMA address
#define IMSP5A      (0x849)   // Internal memory DMA access modifier
#define CSP5A       (0x84A) // Contains number of DMA transfers remaining
#define CPSP5A      (0x84B) // Points to next DMA parameters
#define IISP5B      (0x84C) // Internal memory DMA address
#define IMSP5B      (0x84D)   // Internal memory DMA access modifier
#define CSP5B       (0x84E) // Contains number of DMA transfers remaining
#define CPSP5B      (0x84F) // Points to next DMA parameters

#endif /* __DEF21266_H_ */
