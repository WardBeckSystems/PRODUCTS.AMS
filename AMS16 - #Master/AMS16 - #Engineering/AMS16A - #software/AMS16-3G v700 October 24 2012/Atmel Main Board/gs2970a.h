#ifndef _GS2970A_H
#define _GS2970A_H

#define GS2970A_SELECT  0x01

// video standard
#define LOCK_NONE      0
#define LOCK_SD        1 
#define LOCK_HD        2
#define LOCK_3GA       3
#define LOCK_3GB       4

// rate divisor
#define M_1001         1
#define M_1000         0

// fields per frame
#define INTERLACED     1
#define PROGRESSIVE    0

// video formats from GS2970 datasheet Table 4.11
#define GEN_720P60      0x00
#define GEN_720P60EM    0x01
#define GEN_720P30      0x02
#define GEN_720P30EM    0x03
#define GEN_720P50      0x04
#define GEN_720P50EM    0x05
#define GEN_720P25      0x06
#define GEN_720P25EM    0x07
#define GEN_720P24      0x08
#define GEN_720P24EM    0x09
#define GEN_1080I60     0x0A
#define GEN_1080P30     0x0B
#define GEN_1080I50     0x0C
#define GEN_1080P25     0x0D
#define GEN_1080P25EM   0x0E
#define GEN_1080SF25EM  0x0F

#define GEN_1080P24     0x10
#define GEN_1080SF24    0x11
#define GEN_1080P24EM   0x12
#define GEN_1080SF24EM  0x13
#define GEN_1035I60     0x14
#define GEN_1080I50X    0x15
#define GEN_487I60      0x16
#define GEN_507I60      0x17
#define GEN_576I50      0x18
#define GEN_487I60GEN   0x19
#define GEN_625I50GEN   0x1A
#define GEN_UNKNOWN_HD  0x1D
#define GEN_UNKNOWN_SD  0x1E
#define GEN_RESERVED    0x1F

#define GEN_1080P60     0x2B
#define GEN_1080P50     0x2D
#define GEN_UNKNOWN_3G  0x3C

// important GS2970 registers - GSR = GS receiver
#define GSR_IOPROC_2          	  0x01
#define GSR_IOCONFIG_2      	  0x09  // configures STAT[5:3]
#define GSR_RATE_SEL			  0x24
#define GSR_IO_DRIVE_STRENGTH	  0x6D
#define GSR_352M_DS1_21     	  0x19  // SMPTE 352M packet from stream 1
#define GSR_352M_DS1_43     	  0x1A
#define GSR_352M_DS2_21     	  0x1B  // SMPTE 352M packet from stream 2
#define GSR_352M_DS3_43    		  0x1C
#define GSR_352M_INS_21     	  0x1D  // SMPTE 352M packet to be inserted after B/A
#define GSR_352M_INS_43     	  0x1E

// STAT configuration register and values
#define IO_CONFIG2   0x0009
#define RATE_DET_0   0x000B
#define RATE_DET_1   0x000C
#define PLL_LOCKED   0x0003

#define SMPTE352_50           0x0900
#define SMPTE352_60     	  0x0B00
#define SMPTE352_5994   	  0x0A00

#define SMPTE352_BYTE1_A   	  0x0089
#define SMPTE352_BYTE2_A   	  0xC000
#define SMPTE352_BYTE3_A   	  0x0000 
#define SMPTE352_BYTE4_A   	  0x0100
#define SMPTE352_BYTE1_B   	  0x008A
#define SMPTE352_BYTE2_B   	  0x4000 
#define SMPTE352_BYTE3_B   	  0x0000 
#define SMPTE352_BYTE4_B_1	  0x0100
#define SMPTE352_BYTE4_B_2    0x4100


// structure holding the video information
typedef struct _VidInfo
{
   unsigned char    cd;	 	   		 // carrier detect   	 	   
   unsigned char    standard;        // no_lock, sd, hd, 3G 
   unsigned char    format;          // gennum-specific format identifier
   unsigned char    mValue;          // rate divisor
   unsigned char    interlaced;      // interlaced or progressive    
} VidInfo;

/** write a 16-bit word to the gs2970A */
void gs2970AWrite(unsigned int addr, unsigned int data);

/** read a 16-bit word from the gs2970A */
unsigned int gs2970ARead(unsigned int addr);

/** read the video info into the structure provided */
void gs2970AReadVidInfo(VidInfo *info);

/** Initialize the GS2970 registers on startup */
void gs2970AInit(void);

/** Set the 352m payload identifier */
void gs2970ASetPayloadID(VidInfo *info);

#endif