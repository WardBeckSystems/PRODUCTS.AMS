#include "common.h"
#include "gs2970a.h"
#include "gspi.h"

/**
 *  write a 16-bit word to the gs2970A.
 *
 *  Params:
 *     addr   - address on device
 *     data   - value to be written
 */
void gs2970AWrite(unsigned int addr, unsigned int data)
{
   gspiWrite(GS2970A_SELECT, addr, data);
}

/**
 *  read a 16-bit word from the gs2970A.
 *
 *  Params:
 *     addr   - address on device
 *
 *  Return:
 *     value read from the specified address
 */
unsigned int gs2970ARead(unsigned int addr)
{
   return gspiRead(GS2970A_SELECT, addr);
}

/**
 *  check video standard register to see if video is SDI
 */
unsigned char isSdiFormat(unsigned int regval)
{
   return (regval & 0xFF) == 0x66; 
}

/**
 *  read the video info into the structure provided.
 *
 *  Params:
 *     info  - structure to store the data
 */
void gs2970AReadVidInfo(VidInfo *info)
{
   unsigned int reg06;  // register 06h: DATA_FORMAT_DS1 - format for stream 1
   unsigned int reg07;  // register 07h: DATA_FORMAT_DS2 - format for stream 2
   unsigned int reg22;  // register 22h: RASTER_STRUC_4 - data rate, etc.
   unsigned char  standard;
   unsigned char  rateSel;
   unsigned char  locked;

   if (info == NULL)
      return;
   
   reg22  =  gs2970ARead(0x22);
   locked = (reg22 & BIT12 ? 1 : 0);
   info->cd = locked;
   
   if (locked)
   {
      reg06 = gs2970ARead(0x06);
      reg07 = gs2970ARead(0x07);
      
      rateSel = (reg22 >> 14) & 0x03;
      
      if (rateSel == 0)
         info->standard = LOCK_HD;  
      else if (rateSel == 2)
         info->standard = LOCK_3GA;  
      else 
         info->standard = LOCK_SD;  

      info->mValue     = (reg22 & BIT13 ? M_1001 : M_1000);
      info->interlaced = (reg22 & BIT11 ? INTERLACED : PROGRESSIVE);

      info->format = (reg06 >> 8) & 0x3F;
      
      // check for 3G level B
      if ((info->standard == LOCK_3GA) && (reg06 == reg07) &&
           isSdiFormat(reg06))
      {
         info->standard = LOCK_3GB;
         // if it is reported as interlaced, mark as progressive
         if (info->interlaced == INTERLACED)
         {
            info->interlaced = PROGRESSIVE;
         }
         if (info->format == GEN_1080I60)
            info->format = GEN_1080P60;
         else if (info->format == GEN_1080I50)
            info->format = GEN_1080P50;
      }
	   
   }
   else
   {
      info->standard = LOCK_NONE; 
      info->format = 0;
      info->mValue = 0;
      info->interlaced = 0;    
   }
}

/**
 *  Initialize the GS2970 registers on startup
 */
void gs2970AInit(void)
{  
   /*Adam Rem Start*/
   // clear ioproc_2 bit 8 to enable conversion of level B to level A
   // set ioproc_2 bit 10 to inhibit insertion of SMPTE 352M packets
   //gs2970AWrite(GSR_IOPROC_2, 0x0400); 
   /*Adam Rem End*/
   
   /*Adam Add Start*/
   // set ioproc_2 bit 8 to disable conversion of level B to Level A
   // set ioproc_2 bit 10 to inhibit insertion of SMPTE 352M packets (recommended in datasheet to set this bit high unless level B to level A conversion is enabled)
   gs2970AWrite(GSR_IOPROC_2, 0x0500);
   /*Adam Add End*/
   
   // output RATE_DET[1:0] on STAT[5:4] and LOCKED on STAT[3] 
   gs2970AWrite(GSR_IOCONFIG_2, (RATE_DET_1 << 10) | (RATE_DET_0 << 5) | PLL_LOCKED);
   
   gs2970AWrite(GSR_RATE_SEL, 0x0004);
   
   // drive dout[19:0] and PCLK only 4mA
   gs2970AWrite(GSR_IO_DRIVE_STRENGTH, 0x0008);
}

/**
 * Set the 352m payload identifier
 */
void gs2970ASetPayloadID(VidInfo *info)
{
   unsigned int frameRate = SMPTE352_50;

   if (info->standard == LOCK_3GA)
   {
      if (info->format == GEN_1080P60) 
         frameRate = (info->mValue == M_1001 ? SMPTE352_5994 : SMPTE352_60);
	  gs2970AWrite(GSR_352M_INS_21, SMPTE352_BYTE2_A | SMPTE352_BYTE1_A | frameRate);
	  gs2970AWrite(GSR_352M_INS_43, SMPTE352_BYTE4_A | SMPTE352_BYTE3_A);
      gs2970AWrite(GSR_IOPROC_2, 0x0080);
   }
   else
   {
      // Gennum default value for this register
      //gs2970AWrite(GSR_IOPROC_2, 0x0100); //Adam Rem
	  gs2970AWrite(GSR_IOPROC_2, 0x0500);
   }
}
