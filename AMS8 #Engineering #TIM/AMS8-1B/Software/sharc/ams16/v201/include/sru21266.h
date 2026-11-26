//==============================================================================
//
//  SRU.h (c) Copyright 2003 Analog Devices, Inc.  All rights reserved.
//
//  This include file contains a list of macro "defines" to enable the
//  programmer to use symbolic names for ADSP-21262/21266 SRU
//  This is intended to simplify patching in the Signal Routing Unit (SRU)
//
//  28.AUG.2003 - KM - Created
//  26.SEP.2003 - GL - Modified to add the bit names from the manual
//                     This allows programming of the SRU without the macro.
//                     The new definitions begin at line 8989
//                   - Modified comments to be in line with apps header files
//  22.OCT.2003 - Changed DAI_PB*_I_TIMER*_O_PB_ENCODING and DAI_PB*_I_FLAG10_O_PB_ENCODING
//                to DAI_PB*_I_TIMER*_O_ENCODING and DAI_PB*_I_FLAG10_O_ENCODING to agree
//                with HRM.
//  24.OCT.2003 - BM - Bit names from the manual overlap with originally defined bitnames.
//                     added a commented macro definition for those who desire to not use
//                     the SRU(OUT,IN) macro. Uncomment the #define NO_SRU_MACRO if you
//                     desire to use this file without the SRU macro.
//  15.DEC.2003 - KM - Added redundant entries to account for typos in HRM and
//                     compatability with legacy examples: MISCB_x_O = MISCBx_O,
//                     SPORTx_Db_O = SPORTx_DA_O, SPORTx_Db_O = SPORTx_DB_O,
//                     (in HRM Appendix B Group E: DAI_Pxx_O = DAI_PBxx_O),
//                     added FLAGxx_I, TIMERx_I and DAI_INT_xx in Group E
//  05.MAR.2004 - BM - Removed _MISC_ from group E encodings to allow building
//  08.MAR.2004 - BM - Added _I to PCG_EXTA_SHIFT
//  16.MAR.2004 - BM - Removed alias of MISCB in group D and MISCA in Group F.
//                     You must now use MISCBn_O and MISCAn_I
//                     Fixed group F names to remove PBEN from the name.
//                     Fixed Group F Encodings and Reg's with extra underscore.
//                     Fixed SPORT definitions in Group C
//                     Added LOW and HIGH to Group B outputs.
//==============================================================================

#ifndef __SRU_H___
#define __SRU_H___

//Uncomment the follwing #define if you do not desire to use the SRU(OUT,IN) macro
//and instead desire to write code performing the same function. In most cases,
//this #define should remain commented.
//#define NO_SRU_MACRO
#ifndef NO_SRU_MACRO
//==============================================================================
//
//      The actual macro
//
//==============================================================================
#ifdef _LANGUAGE_C
#define SRU(OUT,IN)                      \
  * (volatile unsigned int *) IN##_##OUT##_REG &= IN##_MASK; \
  * (volatile unsigned int *) IN##_##OUT##_REG |= (IN##_##OUT##_ENCODING << IN##_SHIFT);     \

#else
#define SRU(OUT,IN)                      \
  r0 = dm(IN##_##OUT##_REG);          \
  r1 = IN##_MASK;                        \
  r0 = r0 and r1;                        \
  r1 = IN##_##OUT##_ENCODING;            \
  r0 = r0 OR LSHIFT r1 BY IN##_SHIFT;    \
  dm(IN##_##OUT##_REG) = r0;

#endif

/*============================================================================*
 *                                                                            *
 *  GROUP A                                                                   *
 *                                                                            *
 *============================================================================*/

//------------------------------------------------------------------------------
//  Group A: Input bitfield masks & shifts
//------------------------------------------------------------------------------

#define SPORT0_CLK_I_MASK                           0xFFFFFFE0
#define SPORT0_CLK_I_SHIFT                          0
#define SPORT1_CLK_I_MASK                           0xFFFFFC1F
#define SPORT1_CLK_I_SHIFT                          5
#define SPORT2_CLK_I_MASK                           0xFFFF83FF
#define SPORT2_CLK_I_SHIFT                          10
#define SPORT3_CLK_I_MASK                           0xFFF07FFF
#define SPORT3_CLK_I_SHIFT                          15
#define SPORT4_CLK_I_MASK                           0xFE0FFFFF
#define SPORT4_CLK_I_SHIFT                          20
#define SPORT5_CLK_I_MASK                           0xC1FFFFFF
#define SPORT5_CLK_I_SHIFT                          25
#define IDP0_CLK_I_MASK                             0xFFF07FFF
#define IDP0_CLK_I_SHIFT                            15
#define PDAP_CLK_I_MASK                             0xFFF07FFF
#define PDAP_CLK_I_SHIFT                            15
#define IDP1_CLK_I_MASK                             0xFE0FFFFF
#define IDP1_CLK_I_SHIFT                            20
#define IDP2_CLK_I_MASK                             0xC1FFFFFF
#define IDP2_CLK_I_SHIFT                            25
#define IDP3_CLK_I_MASK                             0xFFFFFFE0
#define IDP3_CLK_I_SHIFT                            0
#define IDP4_CLK_I_MASK                             0xFFFFFC1F
#define IDP4_CLK_I_SHIFT                            5
#define IDP5_CLK_I_MASK                             0xFFFF83FF
#define IDP5_CLK_I_SHIFT                            10
#define IDP6_CLK_I_MASK                             0xFFF07FFF
#define IDP6_CLK_I_SHIFT                            15
#define IDP7_CLK_I_MASK                             0xFE0FFFFF
#define IDP7_CLK_I_SHIFT                            20
#define PCG_EXTA_I_MASK                             0xFFFFFFE0
#define PCG_EXTA_I_SHIFT                            0
#define PCG_EXTB_I_MASK                             0xFFFFFC1F
#define PCG_EXTB_I_SHIFT                            5


//------------------------------------------------------------------------------
//  Group A: Bitfield encodings
//------------------------------------------------------------------------------

#define SPORT0_CLK_I_DAI_PB01_O_ENCODING            0x00
#define SPORT1_CLK_I_DAI_PB01_O_ENCODING            0x00
#define SPORT2_CLK_I_DAI_PB01_O_ENCODING            0x00
#define SPORT3_CLK_I_DAI_PB01_O_ENCODING            0x00
#define SPORT4_CLK_I_DAI_PB01_O_ENCODING            0x00
#define SPORT5_CLK_I_DAI_PB01_O_ENCODING            0x00
#define IDP0_CLK_I_DAI_PB01_O_ENCODING              0x00
#define PDAP_CLK_I_DAI_PB01_O_ENCODING              0x00
#define IDP1_CLK_I_DAI_PB01_O_ENCODING              0x00
#define IDP2_CLK_I_DAI_PB01_O_ENCODING              0x00
#define IDP3_CLK_I_DAI_PB01_O_ENCODING              0x00
#define IDP4_CLK_I_DAI_PB01_O_ENCODING              0x00
#define IDP5_CLK_I_DAI_PB01_O_ENCODING              0x00
#define IDP6_CLK_I_DAI_PB01_O_ENCODING              0x00
#define IDP7_CLK_I_DAI_PB01_O_ENCODING              0x00
#define PCG_EXTA_I_DAI_PB01_O_ENCODING              0x00
#define PCG_EXTB_I_DAI_PB01_O_ENCODING              0x00


#define SPORT0_CLK_I_DAI_PB02_O_ENCODING            0x01
#define SPORT1_CLK_I_DAI_PB02_O_ENCODING            0x01
#define SPORT2_CLK_I_DAI_PB02_O_ENCODING            0x01
#define SPORT3_CLK_I_DAI_PB02_O_ENCODING            0x01
#define SPORT4_CLK_I_DAI_PB02_O_ENCODING            0x01
#define SPORT5_CLK_I_DAI_PB02_O_ENCODING            0x01
#define IDP0_CLK_I_DAI_PB02_O_ENCODING              0x01
#define PDAP_CLK_I_DAI_PB02_O_ENCODING              0x01
#define IDP1_CLK_I_DAI_PB02_O_ENCODING              0x01
#define IDP2_CLK_I_DAI_PB02_O_ENCODING              0x01
#define IDP3_CLK_I_DAI_PB02_O_ENCODING              0x01
#define IDP4_CLK_I_DAI_PB02_O_ENCODING              0x01
#define IDP5_CLK_I_DAI_PB02_O_ENCODING              0x01
#define IDP6_CLK_I_DAI_PB02_O_ENCODING              0x01
#define IDP7_CLK_I_DAI_PB02_O_ENCODING              0x01
#define PCG_EXTA_I_DAI_PB02_O_ENCODING              0x01
#define PCG_EXTB_I_DAI_PB02_O_ENCODING              0x01

#define SPORT0_CLK_I_DAI_PB03_O_ENCODING            0x02
#define SPORT1_CLK_I_DAI_PB03_O_ENCODING            0x02
#define SPORT2_CLK_I_DAI_PB03_O_ENCODING            0x02
#define SPORT3_CLK_I_DAI_PB03_O_ENCODING            0x02
#define SPORT4_CLK_I_DAI_PB03_O_ENCODING            0x02
#define SPORT5_CLK_I_DAI_PB03_O_ENCODING            0x02
#define IDP0_CLK_I_DAI_PB03_O_ENCODING              0x02
#define PDAP_CLK_I_DAI_PB03_O_ENCODING              0x02
#define IDP1_CLK_I_DAI_PB03_O_ENCODING              0x02
#define IDP2_CLK_I_DAI_PB03_O_ENCODING              0x02
#define IDP3_CLK_I_DAI_PB03_O_ENCODING              0x02
#define IDP4_CLK_I_DAI_PB03_O_ENCODING              0x02
#define IDP5_CLK_I_DAI_PB03_O_ENCODING              0x02
#define IDP6_CLK_I_DAI_PB03_O_ENCODING              0x02
#define IDP7_CLK_I_DAI_PB03_O_ENCODING              0x02
#define PCG_EXTA_I_DAI_PB03_O_ENCODING              0x02
#define PCG_EXTB_I_DAI_PB03_O_ENCODING              0x02

#define SPORT0_CLK_I_DAI_PB04_O_ENCODING            0x03
#define SPORT1_CLK_I_DAI_PB04_O_ENCODING            0x03
#define SPORT2_CLK_I_DAI_PB04_O_ENCODING            0x03
#define SPORT3_CLK_I_DAI_PB04_O_ENCODING            0x03
#define SPORT4_CLK_I_DAI_PB04_O_ENCODING            0x03
#define SPORT5_CLK_I_DAI_PB04_O_ENCODING            0x03
#define IDP0_CLK_I_DAI_PB04_O_ENCODING              0x03
#define PDAP_CLK_I_DAI_PB04_O_ENCODING              0x03
#define IDP1_CLK_I_DAI_PB04_O_ENCODING              0x03
#define IDP2_CLK_I_DAI_PB04_O_ENCODING              0x03
#define IDP3_CLK_I_DAI_PB04_O_ENCODING              0x03
#define IDP4_CLK_I_DAI_PB04_O_ENCODING              0x03
#define IDP5_CLK_I_DAI_PB04_O_ENCODING              0x03
#define IDP6_CLK_I_DAI_PB04_O_ENCODING              0x03
#define IDP7_CLK_I_DAI_PB04_O_ENCODING              0x03
#define PCG_EXTA_I_DAI_PB04_O_ENCODING              0x03
#define PCG_EXTB_I_DAI_PB04_O_ENCODING              0x03

#define SPORT0_CLK_I_DAI_PB05_O_ENCODING            0x04
#define SPORT1_CLK_I_DAI_PB05_O_ENCODING            0x04
#define SPORT2_CLK_I_DAI_PB05_O_ENCODING            0x04
#define SPORT3_CLK_I_DAI_PB05_O_ENCODING            0x04
#define SPORT4_CLK_I_DAI_PB05_O_ENCODING            0x04
#define SPORT5_CLK_I_DAI_PB05_O_ENCODING            0x04
#define IDP0_CLK_I_DAI_PB05_O_ENCODING              0x04
#define PDAP_CLK_I_DAI_PB05_O_ENCODING              0x04
#define IDP1_CLK_I_DAI_PB05_O_ENCODING              0x04
#define IDP2_CLK_I_DAI_PB05_O_ENCODING              0x04
#define IDP3_CLK_I_DAI_PB05_O_ENCODING              0x04
#define IDP4_CLK_I_DAI_PB05_O_ENCODING              0x04
#define IDP5_CLK_I_DAI_PB05_O_ENCODING              0x04
#define IDP6_CLK_I_DAI_PB05_O_ENCODING              0x04
#define IDP7_CLK_I_DAI_PB05_O_ENCODING              0x04
#define PCG_EXTA_I_DAI_PB05_O_ENCODING              0x04
#define PCG_EXTB_I_DAI_PB05_O_ENCODING              0x04

#define SPORT0_CLK_I_DAI_PB06_O_ENCODING            0x05
#define SPORT1_CLK_I_DAI_PB06_O_ENCODING            0x05
#define SPORT2_CLK_I_DAI_PB06_O_ENCODING            0x05
#define SPORT3_CLK_I_DAI_PB06_O_ENCODING            0x05
#define SPORT4_CLK_I_DAI_PB06_O_ENCODING            0x05
#define SPORT5_CLK_I_DAI_PB06_O_ENCODING            0x05
#define IDP0_CLK_I_DAI_PB06_O_ENCODING              0x05
#define PDAP_CLK_I_DAI_PB06_O_ENCODING              0x05
#define IDP1_CLK_I_DAI_PB06_O_ENCODING              0x05
#define IDP2_CLK_I_DAI_PB06_O_ENCODING              0x05
#define IDP3_CLK_I_DAI_PB06_O_ENCODING              0x05
#define IDP4_CLK_I_DAI_PB06_O_ENCODING              0x05
#define IDP5_CLK_I_DAI_PB06_O_ENCODING              0x05
#define IDP6_CLK_I_DAI_PB06_O_ENCODING              0x05
#define IDP7_CLK_I_DAI_PB06_O_ENCODING              0x05
#define PCG_EXTA_I_DAI_PB06_O_ENCODING              0x05
#define PCG_EXTB_I_DAI_PB06_O_ENCODING              0x05

#define SPORT0_CLK_I_DAI_PB07_O_ENCODING            0x06
#define SPORT1_CLK_I_DAI_PB07_O_ENCODING            0x06
#define SPORT2_CLK_I_DAI_PB07_O_ENCODING            0x06
#define SPORT3_CLK_I_DAI_PB07_O_ENCODING            0x06
#define SPORT4_CLK_I_DAI_PB07_O_ENCODING            0x06
#define SPORT5_CLK_I_DAI_PB07_O_ENCODING            0x06
#define IDP0_CLK_I_DAI_PB07_O_ENCODING              0x06
#define PDAP_CLK_I_DAI_PB07_O_ENCODING              0x06
#define IDP1_CLK_I_DAI_PB07_O_ENCODING              0x06
#define IDP2_CLK_I_DAI_PB07_O_ENCODING              0x06
#define IDP3_CLK_I_DAI_PB07_O_ENCODING              0x06
#define IDP4_CLK_I_DAI_PB07_O_ENCODING              0x06
#define IDP5_CLK_I_DAI_PB07_O_ENCODING              0x06
#define IDP6_CLK_I_DAI_PB07_O_ENCODING              0x06
#define IDP7_CLK_I_DAI_PB07_O_ENCODING              0x06
#define PCG_EXTA_I_DAI_PB07_O_ENCODING              0x06
#define PCG_EXTB_I_DAI_PB07_O_ENCODING              0x06

#define SPORT0_CLK_I_DAI_PB08_O_ENCODING            0x07
#define SPORT1_CLK_I_DAI_PB08_O_ENCODING            0x07
#define SPORT2_CLK_I_DAI_PB08_O_ENCODING            0x07
#define SPORT3_CLK_I_DAI_PB08_O_ENCODING            0x07
#define SPORT4_CLK_I_DAI_PB08_O_ENCODING            0x07
#define SPORT5_CLK_I_DAI_PB08_O_ENCODING            0x07
#define IDP0_CLK_I_DAI_PB08_O_ENCODING              0x07
#define PDAP_CLK_I_DAI_PB08_O_ENCODING              0x07
#define IDP1_CLK_I_DAI_PB08_O_ENCODING              0x07
#define IDP2_CLK_I_DAI_PB08_O_ENCODING              0x07
#define IDP3_CLK_I_DAI_PB08_O_ENCODING              0x07
#define IDP4_CLK_I_DAI_PB08_O_ENCODING              0x07
#define IDP5_CLK_I_DAI_PB08_O_ENCODING              0x07
#define IDP6_CLK_I_DAI_PB08_O_ENCODING              0x07
#define IDP7_CLK_I_DAI_PB08_O_ENCODING              0x07
#define PCG_EXTA_I_DAI_PB08_O_ENCODING              0x07
#define PCG_EXTB_I_DAI_PB08_O_ENCODING              0x07

#define SPORT0_CLK_I_DAI_PB09_O_ENCODING            0x08
#define SPORT1_CLK_I_DAI_PB09_O_ENCODING            0x08
#define SPORT2_CLK_I_DAI_PB09_O_ENCODING            0x08
#define SPORT3_CLK_I_DAI_PB09_O_ENCODING            0x08
#define SPORT4_CLK_I_DAI_PB09_O_ENCODING            0x08
#define SPORT5_CLK_I_DAI_PB09_O_ENCODING            0x08
#define IDP0_CLK_I_DAI_PB09_O_ENCODING              0x08
#define PDAP_CLK_I_DAI_PB09_O_ENCODING              0x08
#define IDP1_CLK_I_DAI_PB09_O_ENCODING              0x08
#define IDP2_CLK_I_DAI_PB09_O_ENCODING              0x08
#define IDP3_CLK_I_DAI_PB09_O_ENCODING              0x08
#define IDP4_CLK_I_DAI_PB09_O_ENCODING              0x08
#define IDP5_CLK_I_DAI_PB09_O_ENCODING              0x08
#define IDP6_CLK_I_DAI_PB09_O_ENCODING              0x08
#define IDP7_CLK_I_DAI_PB09_O_ENCODING              0x08
#define PCG_EXTA_I_DAI_PB09_O_ENCODING              0x08
#define PCG_EXTB_I_DAI_PB09_O_ENCODING              0x08

#define SPORT0_CLK_I_DAI_PB10_O_ENCODING            0x09
#define SPORT1_CLK_I_DAI_PB10_O_ENCODING            0x09
#define SPORT2_CLK_I_DAI_PB10_O_ENCODING            0x09
#define SPORT3_CLK_I_DAI_PB10_O_ENCODING            0x09
#define SPORT4_CLK_I_DAI_PB10_O_ENCODING            0x09
#define SPORT5_CLK_I_DAI_PB10_O_ENCODING            0x09
#define IDP0_CLK_I_DAI_PB10_O_ENCODING              0x09
#define PDAP_CLK_I_DAI_PB10_O_ENCODING              0x09
#define IDP1_CLK_I_DAI_PB10_O_ENCODING              0x09
#define IDP2_CLK_I_DAI_PB10_O_ENCODING              0x09
#define IDP3_CLK_I_DAI_PB10_O_ENCODING              0x09
#define IDP4_CLK_I_DAI_PB10_O_ENCODING              0x09
#define IDP5_CLK_I_DAI_PB10_O_ENCODING              0x09
#define IDP6_CLK_I_DAI_PB10_O_ENCODING              0x09
#define IDP7_CLK_I_DAI_PB10_O_ENCODING              0x09
#define PCG_EXTA_I_DAI_PB10_O_ENCODING              0x09
#define PCG_EXTB_I_DAI_PB10_O_ENCODING              0x09

#define SPORT0_CLK_I_DAI_PB11_O_ENCODING            0x0A
#define SPORT1_CLK_I_DAI_PB11_O_ENCODING            0x0A
#define SPORT2_CLK_I_DAI_PB11_O_ENCODING            0x0A
#define SPORT3_CLK_I_DAI_PB11_O_ENCODING            0x0A
#define SPORT4_CLK_I_DAI_PB11_O_ENCODING            0x0A
#define SPORT5_CLK_I_DAI_PB11_O_ENCODING            0x0A
#define IDP0_CLK_I_DAI_PB11_O_ENCODING              0x0A
#define PDAP_CLK_I_DAI_PB11_O_ENCODING              0x0A
#define IDP1_CLK_I_DAI_PB11_O_ENCODING              0x0A
#define IDP2_CLK_I_DAI_PB11_O_ENCODING              0x0A
#define IDP3_CLK_I_DAI_PB11_O_ENCODING              0x0A
#define IDP4_CLK_I_DAI_PB11_O_ENCODING              0x0A
#define IDP5_CLK_I_DAI_PB11_O_ENCODING              0x0A
#define IDP6_CLK_I_DAI_PB11_O_ENCODING              0x0A
#define IDP7_CLK_I_DAI_PB11_O_ENCODING              0x0A
#define PCG_EXTA_I_DAI_PB11_O_ENCODING              0x0A
#define PCG_EXTB_I_DAI_PB11_O_ENCODING              0x0A

#define SPORT0_CLK_I_DAI_PB12_O_ENCODING            0x0B
#define SPORT1_CLK_I_DAI_PB12_O_ENCODING            0x0B
#define SPORT2_CLK_I_DAI_PB12_O_ENCODING            0x0B
#define SPORT3_CLK_I_DAI_PB12_O_ENCODING            0x0B
#define SPORT4_CLK_I_DAI_PB12_O_ENCODING            0x0B
#define SPORT5_CLK_I_DAI_PB12_O_ENCODING            0x0B
#define IDP0_CLK_I_DAI_PB12_O_ENCODING              0x0B
#define PDAP_CLK_I_DAI_PB12_O_ENCODING              0x0B
#define IDP1_CLK_I_DAI_PB12_O_ENCODING              0x0B
#define IDP2_CLK_I_DAI_PB12_O_ENCODING              0x0B
#define IDP3_CLK_I_DAI_PB12_O_ENCODING              0x0B
#define IDP4_CLK_I_DAI_PB12_O_ENCODING              0x0B
#define IDP5_CLK_I_DAI_PB12_O_ENCODING              0x0B
#define IDP6_CLK_I_DAI_PB12_O_ENCODING              0x0B
#define IDP7_CLK_I_DAI_PB12_O_ENCODING              0x0B
#define PCG_EXTA_I_DAI_PB12_O_ENCODING              0x0B
#define PCG_EXTB_I_DAI_PB12_O_ENCODING              0x0B

#define SPORT0_CLK_I_DAI_PB13_O_ENCODING            0x0C
#define SPORT1_CLK_I_DAI_PB13_O_ENCODING            0x0C
#define SPORT2_CLK_I_DAI_PB13_O_ENCODING            0x0C
#define SPORT3_CLK_I_DAI_PB13_O_ENCODING            0x0C
#define SPORT4_CLK_I_DAI_PB13_O_ENCODING            0x0C
#define SPORT5_CLK_I_DAI_PB13_O_ENCODING            0x0C
#define IDP0_CLK_I_DAI_PB13_O_ENCODING              0x0C
#define PDAP_CLK_I_DAI_PB13_O_ENCODING              0x0C
#define IDP1_CLK_I_DAI_PB13_O_ENCODING              0x0C
#define IDP2_CLK_I_DAI_PB13_O_ENCODING              0x0C
#define IDP3_CLK_I_DAI_PB13_O_ENCODING              0x0C
#define IDP4_CLK_I_DAI_PB13_O_ENCODING              0x0C
#define IDP5_CLK_I_DAI_PB13_O_ENCODING              0x0C
#define IDP6_CLK_I_DAI_PB13_O_ENCODING              0x0C
#define IDP7_CLK_I_DAI_PB13_O_ENCODING              0x0C
#define PCG_EXTA_I_DAI_PB13_O_ENCODING              0x0C
#define PCG_EXTB_I_DAI_PB13_O_ENCODING              0x0C

#define SPORT0_CLK_I_DAI_PB14_O_ENCODING            0x0D
#define SPORT1_CLK_I_DAI_PB14_O_ENCODING            0x0D
#define SPORT2_CLK_I_DAI_PB14_O_ENCODING            0x0D
#define SPORT3_CLK_I_DAI_PB14_O_ENCODING            0x0D
#define SPORT4_CLK_I_DAI_PB14_O_ENCODING            0x0D
#define SPORT5_CLK_I_DAI_PB14_O_ENCODING            0x0D
#define IDP0_CLK_I_DAI_PB14_O_ENCODING              0x0D
#define PDAP_CLK_I_DAI_PB14_O_ENCODING              0x0D
#define IDP1_CLK_I_DAI_PB14_O_ENCODING              0x0D
#define IDP2_CLK_I_DAI_PB14_O_ENCODING              0x0D
#define IDP3_CLK_I_DAI_PB14_O_ENCODING              0x0D
#define IDP4_CLK_I_DAI_PB14_O_ENCODING              0x0D
#define IDP5_CLK_I_DAI_PB14_O_ENCODING              0x0D
#define IDP6_CLK_I_DAI_PB14_O_ENCODING              0x0D
#define IDP7_CLK_I_DAI_PB14_O_ENCODING              0x0D
#define PCG_EXTA_I_DAI_PB14_O_ENCODING              0x0D
#define PCG_EXTB_I_DAI_PB14_O_ENCODING              0x0D

#define SPORT0_CLK_I_DAI_PB15_O_ENCODING            0x0E
#define SPORT1_CLK_I_DAI_PB15_O_ENCODING            0x0E
#define SPORT2_CLK_I_DAI_PB15_O_ENCODING            0x0E
#define SPORT3_CLK_I_DAI_PB15_O_ENCODING            0x0E
#define SPORT4_CLK_I_DAI_PB15_O_ENCODING            0x0E
#define SPORT5_CLK_I_DAI_PB15_O_ENCODING            0x0E
#define IDP0_CLK_I_DAI_PB15_O_ENCODING              0x0E
#define PDAP_CLK_I_DAI_PB15_O_ENCODING              0x0E
#define IDP1_CLK_I_DAI_PB15_O_ENCODING              0x0E
#define IDP2_CLK_I_DAI_PB15_O_ENCODING              0x0E
#define IDP3_CLK_I_DAI_PB15_O_ENCODING              0x0E
#define IDP4_CLK_I_DAI_PB15_O_ENCODING              0x0E
#define IDP5_CLK_I_DAI_PB15_O_ENCODING              0x0E
#define IDP6_CLK_I_DAI_PB15_O_ENCODING              0x0E
#define IDP7_CLK_I_DAI_PB15_O_ENCODING              0x0E
#define PCG_EXTA_I_DAI_PB15_O_ENCODING              0x0E
#define PCG_EXTB_I_DAI_PB15_O_ENCODING              0x0E

#define SPORT0_CLK_I_DAI_PB16_O_ENCODING            0x0F
#define SPORT1_CLK_I_DAI_PB16_O_ENCODING            0x0F
#define SPORT2_CLK_I_DAI_PB16_O_ENCODING            0x0F
#define SPORT3_CLK_I_DAI_PB16_O_ENCODING            0x0F
#define SPORT4_CLK_I_DAI_PB16_O_ENCODING            0x0F
#define SPORT5_CLK_I_DAI_PB16_O_ENCODING            0x0F
#define IDP0_CLK_I_DAI_PB16_O_ENCODING              0x0F
#define PDAP_CLK_I_DAI_PB16_O_ENCODING              0x0F
#define IDP1_CLK_I_DAI_PB16_O_ENCODING              0x0F
#define IDP2_CLK_I_DAI_PB16_O_ENCODING              0x0F
#define IDP3_CLK_I_DAI_PB16_O_ENCODING              0x0F
#define IDP4_CLK_I_DAI_PB16_O_ENCODING              0x0F
#define IDP5_CLK_I_DAI_PB16_O_ENCODING              0x0F
#define IDP6_CLK_I_DAI_PB16_O_ENCODING              0x0F
#define IDP7_CLK_I_DAI_PB16_O_ENCODING              0x0F
#define PCG_EXTA_I_DAI_PB16_O_ENCODING              0x0F
#define PCG_EXTB_I_DAI_PB16_O_ENCODING              0x0F

#define SPORT0_CLK_I_DAI_PB17_O_ENCODING            0x10
#define SPORT1_CLK_I_DAI_PB17_O_ENCODING            0x10
#define SPORT2_CLK_I_DAI_PB17_O_ENCODING            0x10
#define SPORT3_CLK_I_DAI_PB17_O_ENCODING            0x10
#define SPORT4_CLK_I_DAI_PB17_O_ENCODING            0x10
#define SPORT5_CLK_I_DAI_PB17_O_ENCODING            0x10
#define IDP0_CLK_I_DAI_PB17_O_ENCODING              0x10
#define PDAP_CLK_I_DAI_PB17_O_ENCODING              0x10
#define IDP1_CLK_I_DAI_PB17_O_ENCODING              0x10
#define IDP2_CLK_I_DAI_PB17_O_ENCODING              0x10
#define IDP3_CLK_I_DAI_PB17_O_ENCODING              0x10
#define IDP4_CLK_I_DAI_PB17_O_ENCODING              0x10
#define IDP5_CLK_I_DAI_PB17_O_ENCODING              0x10
#define IDP6_CLK_I_DAI_PB17_O_ENCODING              0x10
#define IDP7_CLK_I_DAI_PB17_O_ENCODING              0x10
#define PCG_EXTA_I_DAI_PB17_O_ENCODING              0x10
#define PCG_EXTB_I_DAI_PB17_O_ENCODING              0x10

#define SPORT0_CLK_I_DAI_PB18_O_ENCODING            0x11
#define SPORT1_CLK_I_DAI_PB18_O_ENCODING            0x11
#define SPORT2_CLK_I_DAI_PB18_O_ENCODING            0x11
#define SPORT3_CLK_I_DAI_PB18_O_ENCODING            0x11
#define SPORT4_CLK_I_DAI_PB18_O_ENCODING            0x11
#define SPORT5_CLK_I_DAI_PB18_O_ENCODING            0x11
#define IDP0_CLK_I_DAI_PB18_O_ENCODING              0x11
#define PDAP_CLK_I_DAI_PB18_O_ENCODING              0x11
#define IDP1_CLK_I_DAI_PB18_O_ENCODING              0x11
#define IDP2_CLK_I_DAI_PB18_O_ENCODING              0x11
#define IDP3_CLK_I_DAI_PB18_O_ENCODING              0x11
#define IDP4_CLK_I_DAI_PB18_O_ENCODING              0x11
#define IDP5_CLK_I_DAI_PB18_O_ENCODING              0x11
#define IDP6_CLK_I_DAI_PB18_O_ENCODING              0x11
#define IDP7_CLK_I_DAI_PB18_O_ENCODING              0x11
#define PCG_EXTA_I_DAI_PB18_O_ENCODING              0x11
#define PCG_EXTB_I_DAI_PB18_O_ENCODING              0x11

#define SPORT0_CLK_I_DAI_PB19_O_ENCODING            0x12
#define SPORT1_CLK_I_DAI_PB19_O_ENCODING            0x12
#define SPORT2_CLK_I_DAI_PB19_O_ENCODING            0x12
#define SPORT3_CLK_I_DAI_PB19_O_ENCODING            0x12
#define SPORT4_CLK_I_DAI_PB19_O_ENCODING            0x12
#define SPORT5_CLK_I_DAI_PB19_O_ENCODING            0x12
#define IDP0_CLK_I_DAI_PB19_O_ENCODING              0x12
#define PDAP_CLK_I_DAI_PB19_O_ENCODING              0x12
#define IDP1_CLK_I_DAI_PB19_O_ENCODING              0x12
#define IDP2_CLK_I_DAI_PB19_O_ENCODING              0x12
#define IDP3_CLK_I_DAI_PB19_O_ENCODING              0x12
#define IDP4_CLK_I_DAI_PB19_O_ENCODING              0x12
#define IDP5_CLK_I_DAI_PB19_O_ENCODING              0x12
#define IDP6_CLK_I_DAI_PB19_O_ENCODING              0x12
#define IDP7_CLK_I_DAI_PB19_O_ENCODING              0x12
#define PCG_EXTA_I_DAI_PB19_O_ENCODING              0x12
#define PCG_EXTB_I_DAI_PB19_O_ENCODING              0x12

#define SPORT0_CLK_I_DAI_PB20_O_ENCODING            0x13
#define SPORT1_CLK_I_DAI_PB20_O_ENCODING            0x13
#define SPORT2_CLK_I_DAI_PB20_O_ENCODING            0x13
#define SPORT3_CLK_I_DAI_PB20_O_ENCODING            0x13
#define SPORT4_CLK_I_DAI_PB20_O_ENCODING            0x13
#define SPORT5_CLK_I_DAI_PB20_O_ENCODING            0x13
#define IDP0_CLK_I_DAI_PB20_O_ENCODING              0x13
#define PDAP_CLK_I_DAI_PB20_O_ENCODING              0x13
#define IDP1_CLK_I_DAI_PB20_O_ENCODING              0x13
#define IDP2_CLK_I_DAI_PB20_O_ENCODING              0x13
#define IDP3_CLK_I_DAI_PB20_O_ENCODING              0x13
#define IDP4_CLK_I_DAI_PB20_O_ENCODING              0x13
#define IDP5_CLK_I_DAI_PB20_O_ENCODING              0x13
#define IDP6_CLK_I_DAI_PB20_O_ENCODING              0x13
#define IDP7_CLK_I_DAI_PB20_O_ENCODING              0x13
#define PCG_EXTA_I_DAI_PB20_O_ENCODING              0x13
#define PCG_EXTB_I_DAI_PB20_O_ENCODING              0x13

#define SPORT0_CLK_I_SPORT0_CLK_O_ENCODING          0x14
#define SPORT1_CLK_I_SPORT0_CLK_O_ENCODING          0x14
#define SPORT2_CLK_I_SPORT0_CLK_O_ENCODING          0x14
#define SPORT3_CLK_I_SPORT0_CLK_O_ENCODING          0x14
#define SPORT4_CLK_I_SPORT0_CLK_O_ENCODING          0x14
#define SPORT5_CLK_I_SPORT0_CLK_O_ENCODING          0x14
#define IDP0_CLK_I_SPORT0_CLK_O_ENCODING            0x14
#define PDAP_CLK_I_SPORT0_CLK_O_ENCODING            0x14
#define IDP1_CLK_I_SPORT0_CLK_O_ENCODING            0x14
#define IDP2_CLK_I_SPORT0_CLK_O_ENCODING            0x14
#define IDP3_CLK_I_SPORT0_CLK_O_ENCODING            0x14
#define IDP4_CLK_I_SPORT0_CLK_O_ENCODING            0x14
#define IDP5_CLK_I_SPORT0_CLK_O_ENCODING            0x14
#define IDP6_CLK_I_SPORT0_CLK_O_ENCODING            0x14
#define IDP7_CLK_I_SPORT0_CLK_O_ENCODING            0x14
#define PCG_EXTA_I_SPORT0_CLK_O_ENCODING            0x14
#define PCG_EXTB_I_SPORT0_CLK_O_ENCODING            0x14

#define SPORT0_CLK_I_SPORT1_CLK_O_ENCODING          0x15
#define SPORT1_CLK_I_SPORT1_CLK_O_ENCODING          0x15
#define SPORT2_CLK_I_SPORT1_CLK_O_ENCODING          0x15
#define SPORT3_CLK_I_SPORT1_CLK_O_ENCODING          0x15
#define SPORT4_CLK_I_SPORT1_CLK_O_ENCODING          0x15
#define SPORT5_CLK_I_SPORT1_CLK_O_ENCODING          0x15
#define IDP0_CLK_I_SPORT1_CLK_O_ENCODING            0x15
#define PDAP_CLK_I_SPORT1_CLK_O_ENCODING            0x15
#define IDP1_CLK_I_SPORT1_CLK_O_ENCODING            0x15
#define IDP2_CLK_I_SPORT1_CLK_O_ENCODING            0x15
#define IDP3_CLK_I_SPORT1_CLK_O_ENCODING            0x15
#define IDP4_CLK_I_SPORT1_CLK_O_ENCODING            0x15
#define IDP5_CLK_I_SPORT1_CLK_O_ENCODING            0x15
#define IDP6_CLK_I_SPORT1_CLK_O_ENCODING            0x15
#define IDP7_CLK_I_SPORT1_CLK_O_ENCODING            0x15
#define PCG_EXTA_I_SPORT1_CLK_O_ENCODING            0x15
#define PCG_EXTB_I_SPORT1_CLK_O_ENCODING            0x15

#define SPORT0_CLK_I_SPORT2_CLK_O_ENCODING          0x16
#define SPORT1_CLK_I_SPORT2_CLK_O_ENCODING          0x16
#define SPORT2_CLK_I_SPORT2_CLK_O_ENCODING          0x16
#define SPORT3_CLK_I_SPORT2_CLK_O_ENCODING          0x16
#define SPORT4_CLK_I_SPORT2_CLK_O_ENCODING          0x16
#define SPORT5_CLK_I_SPORT2_CLK_O_ENCODING          0x16
#define IDP0_CLK_I_SPORT2_CLK_O_ENCODING            0x16
#define PDAP_CLK_I_SPORT2_CLK_O_ENCODING            0x16
#define IDP1_CLK_I_SPORT2_CLK_O_ENCODING            0x16
#define IDP2_CLK_I_SPORT2_CLK_O_ENCODING            0x16
#define IDP3_CLK_I_SPORT2_CLK_O_ENCODING            0x16
#define IDP4_CLK_I_SPORT2_CLK_O_ENCODING            0x16
#define IDP5_CLK_I_SPORT2_CLK_O_ENCODING            0x16
#define IDP6_CLK_I_SPORT2_CLK_O_ENCODING            0x16
#define IDP7_CLK_I_SPORT2_CLK_O_ENCODING            0x16
#define PCG_EXTA_I_SPORT2_CLK_O_ENCODING            0x16
#define PCG_EXTB_I_SPORT2_CLK_O_ENCODING            0x16

#define SPORT0_CLK_I_SPORT3_CLK_O_ENCODING          0x17
#define SPORT1_CLK_I_SPORT3_CLK_O_ENCODING          0x17
#define SPORT2_CLK_I_SPORT3_CLK_O_ENCODING          0x17
#define SPORT3_CLK_I_SPORT3_CLK_O_ENCODING          0x17
#define SPORT4_CLK_I_SPORT3_CLK_O_ENCODING          0x17
#define SPORT5_CLK_I_SPORT3_CLK_O_ENCODING          0x17
#define IDP0_CLK_I_SPORT3_CLK_O_ENCODING            0x17
#define PDAP_CLK_I_SPORT3_CLK_O_ENCODING            0x17
#define IDP1_CLK_I_SPORT3_CLK_O_ENCODING            0x17
#define IDP2_CLK_I_SPORT3_CLK_O_ENCODING            0x17
#define IDP3_CLK_I_SPORT3_CLK_O_ENCODING            0x17
#define IDP4_CLK_I_SPORT3_CLK_O_ENCODING            0x17
#define IDP5_CLK_I_SPORT3_CLK_O_ENCODING            0x17
#define IDP6_CLK_I_SPORT3_CLK_O_ENCODING            0x17
#define IDP7_CLK_I_SPORT3_CLK_O_ENCODING            0x17
#define PCG_EXTA_I_SPORT3_CLK_O_ENCODING            0x17
#define PCG_EXTB_I_SPORT3_CLK_O_ENCODING            0x17

#define SPORT0_CLK_I_SPORT4_CLK_O_ENCODING          0x18
#define SPORT1_CLK_I_SPORT4_CLK_O_ENCODING          0x18
#define SPORT2_CLK_I_SPORT4_CLK_O_ENCODING          0x18
#define SPORT3_CLK_I_SPORT4_CLK_O_ENCODING          0x18
#define SPORT4_CLK_I_SPORT4_CLK_O_ENCODING          0x18
#define SPORT5_CLK_I_SPORT4_CLK_O_ENCODING          0x18
#define IDP0_CLK_I_SPORT4_CLK_O_ENCODING            0x18
#define PDAP_CLK_I_SPORT4_CLK_O_ENCODING            0x18
#define IDP1_CLK_I_SPORT4_CLK_O_ENCODING            0x18
#define IDP2_CLK_I_SPORT4_CLK_O_ENCODING            0x18
#define IDP3_CLK_I_SPORT4_CLK_O_ENCODING            0x18
#define IDP4_CLK_I_SPORT4_CLK_O_ENCODING            0x18
#define IDP5_CLK_I_SPORT4_CLK_O_ENCODING            0x18
#define IDP6_CLK_I_SPORT4_CLK_O_ENCODING            0x18
#define IDP7_CLK_I_SPORT4_CLK_O_ENCODING            0x18
#define PCG_EXTA_I_SPORT4_CLK_O_ENCODING            0x18
#define PCG_EXTB_I_SPORT4_CLK_O_ENCODING            0x18

#define SPORT0_CLK_I_SPORT5_CLK_O_ENCODING          0x19
#define SPORT1_CLK_I_SPORT5_CLK_O_ENCODING          0x19
#define SPORT2_CLK_I_SPORT5_CLK_O_ENCODING          0x19
#define SPORT3_CLK_I_SPORT5_CLK_O_ENCODING          0x19
#define SPORT4_CLK_I_SPORT5_CLK_O_ENCODING          0x19
#define SPORT5_CLK_I_SPORT5_CLK_O_ENCODING          0x19
#define IDP0_CLK_I_SPORT5_CLK_O_ENCODING            0x19
#define PDAP_CLK_I_SPORT5_CLK_O_ENCODING            0x19
#define IDP1_CLK_I_SPORT5_CLK_O_ENCODING            0x19
#define IDP2_CLK_I_SPORT5_CLK_O_ENCODING            0x19
#define IDP3_CLK_I_SPORT5_CLK_O_ENCODING            0x19
#define IDP4_CLK_I_SPORT5_CLK_O_ENCODING            0x19
#define IDP5_CLK_I_SPORT5_CLK_O_ENCODING            0x19
#define IDP6_CLK_I_SPORT5_CLK_O_ENCODING            0x19
#define IDP7_CLK_I_SPORT5_CLK_O_ENCODING            0x19
#define PCG_EXTA_I_SPORT5_CLK_O_ENCODING            0x19
#define PCG_EXTB_I_SPORT5_CLK_O_ENCODING            0x19

#define SPORT0_CLK_I_PCG_CLKA_O_ENCODING            0x1C
#define SPORT1_CLK_I_PCG_CLKA_O_ENCODING            0x1C
#define SPORT2_CLK_I_PCG_CLKA_O_ENCODING            0x1C
#define SPORT3_CLK_I_PCG_CLKA_O_ENCODING            0x1C
#define SPORT4_CLK_I_PCG_CLKA_O_ENCODING            0x1C
#define SPORT5_CLK_I_PCG_CLKA_O_ENCODING            0x1C
#define IDP0_CLK_I_PCG_CLKA_O_ENCODING              0x1C
#define PDAP_CLK_I_PCG_CLKA_O_ENCODING              0x1C
#define IDP1_CLK_I_PCG_CLKA_O_ENCODING              0x1C
#define IDP2_CLK_I_PCG_CLKA_O_ENCODING              0x1C
#define IDP3_CLK_I_PCG_CLKA_O_ENCODING              0x1C
#define IDP4_CLK_I_PCG_CLKA_O_ENCODING              0x1C
#define IDP5_CLK_I_PCG_CLKA_O_ENCODING              0x1C
#define IDP6_CLK_I_PCG_CLKA_O_ENCODING              0x1C
#define IDP7_CLK_I_PCG_CLKA_O_ENCODING              0x1C
#define PCG_EXTA_I_PCG_CLKA_O_ENCODING              0x1C
#define PCG_EXTB_I_PCG_CLKA_O_ENCODING              0x1C

#define SPORT0_CLK_I_PCG_CLKB_O_ENCODING            0x1D
#define SPORT1_CLK_I_PCG_CLKB_O_ENCODING            0x1D
#define SPORT2_CLK_I_PCG_CLKB_O_ENCODING            0x1D
#define SPORT3_CLK_I_PCG_CLKB_O_ENCODING            0x1D
#define SPORT4_CLK_I_PCG_CLKB_O_ENCODING            0x1D
#define SPORT5_CLK_I_PCG_CLKB_O_ENCODING            0x1D
#define IDP0_CLK_I_PCG_CLKB_O_ENCODING              0x1D
#define PDAP_CLK_I_PCG_CLKB_O_ENCODING              0x1D
#define IDP1_CLK_I_PCG_CLKB_O_ENCODING              0x1D
#define IDP2_CLK_I_PCG_CLKB_O_ENCODING              0x1D
#define IDP3_CLK_I_PCG_CLKB_O_ENCODING              0x1D
#define IDP4_CLK_I_PCG_CLKB_O_ENCODING              0x1D
#define IDP5_CLK_I_PCG_CLKB_O_ENCODING              0x1D
#define IDP6_CLK_I_PCG_CLKB_O_ENCODING              0x1D
#define IDP7_CLK_I_PCG_CLKB_O_ENCODING              0x1D
#define PCG_EXTA_I_PCG_CLKB_O_ENCODING              0x1D
#define PCG_EXTB_I_PCG_CLKB_O_ENCODING              0x1D

#define SPORT0_CLK_I_LOW_ENCODING                   0x1E
#define SPORT1_CLK_I_LOW_ENCODING                   0x1E
#define SPORT2_CLK_I_LOW_ENCODING                   0x1E
#define SPORT3_CLK_I_LOW_ENCODING                   0x1E
#define SPORT4_CLK_I_LOW_ENCODING                   0x1E
#define SPORT5_CLK_I_LOW_ENCODING                   0x1E
#define IDP0_CLK_I_LOW_ENCODING                     0x1E
#define PDAP_CLK_I_LOW_ENCODING                     0x1E
#define IDP1_CLK_I_LOW_ENCODING                     0x1E
#define IDP2_CLK_I_LOW_ENCODING                     0x1E
#define IDP3_CLK_I_LOW_ENCODING                     0x1E
#define IDP4_CLK_I_LOW_ENCODING                     0x1E
#define IDP5_CLK_I_LOW_ENCODING                     0x1E
#define IDP6_CLK_I_LOW_ENCODING                     0x1E
#define IDP7_CLK_I_LOW_ENCODING                     0x1E
#define PCG_EXTA_I_LOW_ENCODING                     0x1E
#define PCG_EXTB_I_LOW_ENCODING                     0x1E

#define SPORT0_CLK_I_HIGH_ENCODING                  0x1F
#define SPORT1_CLK_I_HIGH_ENCODING                  0x1F
#define SPORT2_CLK_I_HIGH_ENCODING                  0x1F
#define SPORT3_CLK_I_HIGH_ENCODING                  0x1F
#define SPORT4_CLK_I_HIGH_ENCODING                  0x1F
#define SPORT5_CLK_I_HIGH_ENCODING                  0x1F
#define IDP0_CLK_I_HIGH_ENCODING                    0x1F
#define PDAP_CLK_I_HIGH_ENCODING                    0x1F
#define IDP1_CLK_I_HIGH_ENCODING                    0x1F
#define IDP2_CLK_I_HIGH_ENCODING                    0x1F
#define IDP3_CLK_I_HIGH_ENCODING                    0x1F
#define IDP4_CLK_I_HIGH_ENCODING                    0x1F
#define IDP5_CLK_I_HIGH_ENCODING                    0x1F
#define IDP6_CLK_I_HIGH_ENCODING                    0x1F
#define IDP7_CLK_I_HIGH_ENCODING                    0x1F
#define PCG_EXTA_I_HIGH_ENCODING                    0x1F
#define PCG_EXTB_I_HIGH_ENCODING                    0x1F


//------------------------------------------------------------------------------
//  Group A: Register associations
//------------------------------------------------------------------------------

#define SPORT0_CLK_I_DAI_PB01_O_REG                 0x2430
#define SPORT1_CLK_I_DAI_PB01_O_REG                 0x2430
#define SPORT2_CLK_I_DAI_PB01_O_REG                 0x2430
#define SPORT3_CLK_I_DAI_PB01_O_REG                 0x2430
#define SPORT4_CLK_I_DAI_PB01_O_REG                 0x2430
#define SPORT5_CLK_I_DAI_PB01_O_REG                 0x2430
#define IDP0_CLK_I_DAI_PB01_O_REG                   0x2432
#define PDAP_CLK_I_DAI_PB01_O_REG                   0x2432
#define IDP1_CLK_I_DAI_PB01_O_REG                   0x2432
#define IDP2_CLK_I_DAI_PB01_O_REG                   0x2432
#define IDP3_CLK_I_DAI_PB01_O_REG                   0x2433
#define IDP4_CLK_I_DAI_PB01_O_REG                   0x2433
#define IDP5_CLK_I_DAI_PB01_O_REG                   0x2433
#define IDP6_CLK_I_DAI_PB01_O_REG                   0x2433
#define IDP7_CLK_I_DAI_PB01_O_REG                   0x2433
#define PCG_EXTA_I_DAI_PB01_O_REG                   0x2434
#define PCG_EXTB_I_DAI_PB01_O_REG                   0x2434

#define SPORT0_CLK_I_DAI_PB02_O_REG                 0x2430
#define SPORT1_CLK_I_DAI_PB02_O_REG                 0x2430
#define SPORT2_CLK_I_DAI_PB02_O_REG                 0x2430
#define SPORT3_CLK_I_DAI_PB02_O_REG                 0x2430
#define SPORT4_CLK_I_DAI_PB02_O_REG                 0x2430
#define SPORT5_CLK_I_DAI_PB02_O_REG                 0x2430
#define IDP0_CLK_I_DAI_PB02_O_REG                   0x2432
#define PDAP_CLK_I_DAI_PB02_O_REG                   0x2432
#define IDP1_CLK_I_DAI_PB02_O_REG                   0x2432
#define IDP2_CLK_I_DAI_PB02_O_REG                   0x2432
#define IDP3_CLK_I_DAI_PB02_O_REG                   0x2433
#define IDP4_CLK_I_DAI_PB02_O_REG                   0x2433
#define IDP5_CLK_I_DAI_PB02_O_REG                   0x2433
#define IDP6_CLK_I_DAI_PB02_O_REG                   0x2433
#define IDP7_CLK_I_DAI_PB02_O_REG                   0x2433
#define PCG_EXTA_I_DAI_PB02_O_REG                   0x2434
#define PCG_EXTB_I_DAI_PB02_O_REG                   0x2434

#define SPORT0_CLK_I_DAI_PB03_O_REG                 0x2430
#define SPORT1_CLK_I_DAI_PB03_O_REG                 0x2430
#define SPORT2_CLK_I_DAI_PB03_O_REG                 0x2430
#define SPORT3_CLK_I_DAI_PB03_O_REG                 0x2430
#define SPORT4_CLK_I_DAI_PB03_O_REG                 0x2430
#define SPORT5_CLK_I_DAI_PB03_O_REG                 0x2430
#define IDP0_CLK_I_DAI_PB03_O_REG                   0x2432
#define PDAP_CLK_I_DAI_PB03_O_REG                   0x2432
#define IDP1_CLK_I_DAI_PB03_O_REG                   0x2432
#define IDP2_CLK_I_DAI_PB03_O_REG                   0x2432
#define IDP3_CLK_I_DAI_PB03_O_REG                   0x2433
#define IDP4_CLK_I_DAI_PB03_O_REG                   0x2433
#define IDP5_CLK_I_DAI_PB03_O_REG                   0x2433
#define IDP6_CLK_I_DAI_PB03_O_REG                   0x2433
#define IDP7_CLK_I_DAI_PB03_O_REG                   0x2433
#define PCG_EXTA_I_DAI_PB03_O_REG                   0x2434
#define PCG_EXTB_I_DAI_PB03_O_REG                   0x2434

#define SPORT0_CLK_I_DAI_PB04_O_REG                 0x2430
#define SPORT1_CLK_I_DAI_PB04_O_REG                 0x2430
#define SPORT2_CLK_I_DAI_PB04_O_REG                 0x2430
#define SPORT3_CLK_I_DAI_PB04_O_REG                 0x2430
#define SPORT4_CLK_I_DAI_PB04_O_REG                 0x2430
#define SPORT5_CLK_I_DAI_PB04_O_REG                 0x2430
#define IDP0_CLK_I_DAI_PB04_O_REG                   0x2432
#define PDAP_CLK_I_DAI_PB04_O_REG                   0x2432
#define IDP1_CLK_I_DAI_PB04_O_REG                   0x2432
#define IDP2_CLK_I_DAI_PB04_O_REG                   0x2432
#define IDP3_CLK_I_DAI_PB04_O_REG                   0x2433
#define IDP4_CLK_I_DAI_PB04_O_REG                   0x2433
#define IDP5_CLK_I_DAI_PB04_O_REG                   0x2433
#define IDP6_CLK_I_DAI_PB04_O_REG                   0x2433
#define IDP7_CLK_I_DAI_PB04_O_REG                   0x2433
#define PCG_EXTA_I_DAI_PB04_O_REG                   0x2434
#define PCG_EXTB_I_DAI_PB04_O_REG                   0x2434

#define SPORT0_CLK_I_DAI_PB05_O_REG                 0x2430
#define SPORT1_CLK_I_DAI_PB05_O_REG                 0x2430
#define SPORT2_CLK_I_DAI_PB05_O_REG                 0x2430
#define SPORT3_CLK_I_DAI_PB05_O_REG                 0x2430
#define SPORT4_CLK_I_DAI_PB05_O_REG                 0x2430
#define SPORT5_CLK_I_DAI_PB05_O_REG                 0x2430
#define IDP0_CLK_I_DAI_PB05_O_REG                   0x2432
#define PDAP_CLK_I_DAI_PB05_O_REG                   0x2432
#define IDP1_CLK_I_DAI_PB05_O_REG                   0x2432
#define IDP2_CLK_I_DAI_PB05_O_REG                   0x2432
#define IDP3_CLK_I_DAI_PB05_O_REG                   0x2433
#define IDP4_CLK_I_DAI_PB05_O_REG                   0x2433
#define IDP5_CLK_I_DAI_PB05_O_REG                   0x2433
#define IDP6_CLK_I_DAI_PB05_O_REG                   0x2433
#define IDP7_CLK_I_DAI_PB05_O_REG                   0x2433
#define PCG_EXTA_I_DAI_PB05_O_REG                   0x2434
#define PCG_EXTB_I_DAI_PB05_O_REG                   0x2434

#define SPORT0_CLK_I_DAI_PB06_O_REG                 0x2430
#define SPORT1_CLK_I_DAI_PB06_O_REG                 0x2430
#define SPORT2_CLK_I_DAI_PB06_O_REG                 0x2430
#define SPORT3_CLK_I_DAI_PB06_O_REG                 0x2430
#define SPORT4_CLK_I_DAI_PB06_O_REG                 0x2430
#define SPORT5_CLK_I_DAI_PB06_O_REG                 0x2430
#define IDP0_CLK_I_DAI_PB06_O_REG                   0x2432
#define PDAP_CLK_I_DAI_PB06_O_REG                   0x2432
#define IDP1_CLK_I_DAI_PB06_O_REG                   0x2432
#define IDP2_CLK_I_DAI_PB06_O_REG                   0x2432
#define IDP3_CLK_I_DAI_PB06_O_REG                   0x2433
#define IDP4_CLK_I_DAI_PB06_O_REG                   0x2433
#define IDP5_CLK_I_DAI_PB06_O_REG                   0x2433
#define IDP6_CLK_I_DAI_PB06_O_REG                   0x2433
#define IDP7_CLK_I_DAI_PB06_O_REG                   0x2433
#define PCG_EXTA_I_DAI_PB06_O_REG                   0x2434
#define PCG_EXTB_I_DAI_PB06_O_REG                   0x2434

#define SPORT0_CLK_I_DAI_PB07_O_REG                 0x2430
#define SPORT1_CLK_I_DAI_PB07_O_REG                 0x2430
#define SPORT2_CLK_I_DAI_PB07_O_REG                 0x2430
#define SPORT3_CLK_I_DAI_PB07_O_REG                 0x2430
#define SPORT4_CLK_I_DAI_PB07_O_REG                 0x2430
#define SPORT5_CLK_I_DAI_PB07_O_REG                 0x2430
#define IDP0_CLK_I_DAI_PB07_O_REG                   0x2432
#define PDAP_CLK_I_DAI_PB07_O_REG                   0x2432
#define IDP1_CLK_I_DAI_PB07_O_REG                   0x2432
#define IDP2_CLK_I_DAI_PB07_O_REG                   0x2432
#define IDP3_CLK_I_DAI_PB07_O_REG                   0x2433
#define IDP4_CLK_I_DAI_PB07_O_REG                   0x2433
#define IDP5_CLK_I_DAI_PB07_O_REG                   0x2433
#define IDP6_CLK_I_DAI_PB07_O_REG                   0x2433
#define IDP7_CLK_I_DAI_PB07_O_REG                   0x2433
#define PCG_EXTA_I_DAI_PB07_O_REG                   0x2434
#define PCG_EXTB_I_DAI_PB07_O_REG                   0x2434

#define SPORT0_CLK_I_DAI_PB08_O_REG                 0x2430
#define SPORT1_CLK_I_DAI_PB08_O_REG                 0x2430
#define SPORT2_CLK_I_DAI_PB08_O_REG                 0x2430
#define SPORT3_CLK_I_DAI_PB08_O_REG                 0x2430
#define SPORT4_CLK_I_DAI_PB08_O_REG                 0x2430
#define SPORT5_CLK_I_DAI_PB08_O_REG                 0x2430
#define IDP0_CLK_I_DAI_PB08_O_REG                   0x2432
#define PDAP_CLK_I_DAI_PB08_O_REG                   0x2432
#define IDP1_CLK_I_DAI_PB08_O_REG                   0x2432
#define IDP2_CLK_I_DAI_PB08_O_REG                   0x2432
#define IDP3_CLK_I_DAI_PB08_O_REG                   0x2433
#define IDP4_CLK_I_DAI_PB08_O_REG                   0x2433
#define IDP5_CLK_I_DAI_PB08_O_REG                   0x2433
#define IDP6_CLK_I_DAI_PB08_O_REG                   0x2433
#define IDP7_CLK_I_DAI_PB08_O_REG                   0x2433
#define PCG_EXTA_I_DAI_PB08_O_REG                   0x2434
#define PCG_EXTB_I_DAI_PB08_O_REG                   0x2434

#define SPORT0_CLK_I_DAI_PB09_O_REG                 0x2430
#define SPORT1_CLK_I_DAI_PB09_O_REG                 0x2430
#define SPORT2_CLK_I_DAI_PB09_O_REG                 0x2430
#define SPORT3_CLK_I_DAI_PB09_O_REG                 0x2430
#define SPORT4_CLK_I_DAI_PB09_O_REG                 0x2430
#define SPORT5_CLK_I_DAI_PB09_O_REG                 0x2430
#define IDP0_CLK_I_DAI_PB09_O_REG                   0x2432
#define PDAP_CLK_I_DAI_PB09_O_REG                   0x2432
#define IDP1_CLK_I_DAI_PB09_O_REG                   0x2432
#define IDP2_CLK_I_DAI_PB09_O_REG                   0x2432
#define IDP3_CLK_I_DAI_PB09_O_REG                   0x2433
#define IDP4_CLK_I_DAI_PB09_O_REG                   0x2433
#define IDP5_CLK_I_DAI_PB09_O_REG                   0x2433
#define IDP6_CLK_I_DAI_PB09_O_REG                   0x2433
#define IDP7_CLK_I_DAI_PB09_O_REG                   0x2433
#define PCG_EXTA_I_DAI_PB09_O_REG                   0x2434
#define PCG_EXTB_I_DAI_PB09_O_REG                   0x2434

#define SPORT0_CLK_I_DAI_PB10_O_REG                 0x2430
#define SPORT1_CLK_I_DAI_PB10_O_REG                 0x2430
#define SPORT2_CLK_I_DAI_PB10_O_REG                 0x2430
#define SPORT3_CLK_I_DAI_PB10_O_REG                 0x2430
#define SPORT4_CLK_I_DAI_PB10_O_REG                 0x2430
#define SPORT5_CLK_I_DAI_PB10_O_REG                 0x2430
#define IDP0_CLK_I_DAI_PB10_O_REG                   0x2432
#define PDAP_CLK_I_DAI_PB10_O_REG                   0x2432
#define IDP1_CLK_I_DAI_PB10_O_REG                   0x2432
#define IDP2_CLK_I_DAI_PB10_O_REG                   0x2432
#define IDP3_CLK_I_DAI_PB10_O_REG                   0x2433
#define IDP4_CLK_I_DAI_PB10_O_REG                   0x2433
#define IDP5_CLK_I_DAI_PB10_O_REG                   0x2433
#define IDP6_CLK_I_DAI_PB10_O_REG                   0x2433
#define IDP7_CLK_I_DAI_PB10_O_REG                   0x2433
#define PCG_EXTA_I_DAI_PB10_O_REG                   0x2434
#define PCG_EXTB_I_DAI_PB10_O_REG                   0x2434

#define SPORT0_CLK_I_DAI_PB11_O_REG                 0x2430
#define SPORT1_CLK_I_DAI_PB11_O_REG                 0x2430
#define SPORT2_CLK_I_DAI_PB11_O_REG                 0x2430
#define SPORT3_CLK_I_DAI_PB11_O_REG                 0x2430
#define SPORT4_CLK_I_DAI_PB11_O_REG                 0x2430
#define SPORT5_CLK_I_DAI_PB11_O_REG                 0x2430
#define IDP0_CLK_I_DAI_PB11_O_REG                   0x2432
#define PDAP_CLK_I_DAI_PB11_O_REG                   0x2432
#define IDP1_CLK_I_DAI_PB11_O_REG                   0x2432
#define IDP2_CLK_I_DAI_PB11_O_REG                   0x2432
#define IDP3_CLK_I_DAI_PB11_O_REG                   0x2433
#define IDP4_CLK_I_DAI_PB11_O_REG                   0x2433
#define IDP5_CLK_I_DAI_PB11_O_REG                   0x2433
#define IDP6_CLK_I_DAI_PB11_O_REG                   0x2433
#define IDP7_CLK_I_DAI_PB11_O_REG                   0x2433
#define PCG_EXTA_I_DAI_PB11_O_REG                   0x2434
#define PCG_EXTB_I_DAI_PB11_O_REG                   0x2434

#define SPORT0_CLK_I_DAI_PB12_O_REG                 0x2430
#define SPORT1_CLK_I_DAI_PB12_O_REG                 0x2430
#define SPORT2_CLK_I_DAI_PB12_O_REG                 0x2430
#define SPORT3_CLK_I_DAI_PB12_O_REG                 0x2430
#define SPORT4_CLK_I_DAI_PB12_O_REG                 0x2430
#define SPORT5_CLK_I_DAI_PB12_O_REG                 0x2430
#define IDP0_CLK_I_DAI_PB12_O_REG                   0x2432
#define PDAP_CLK_I_DAI_PB12_O_REG                   0x2432
#define IDP1_CLK_I_DAI_PB12_O_REG                   0x2432
#define IDP2_CLK_I_DAI_PB12_O_REG                   0x2432
#define IDP3_CLK_I_DAI_PB12_O_REG                   0x2433
#define IDP4_CLK_I_DAI_PB12_O_REG                   0x2433
#define IDP5_CLK_I_DAI_PB12_O_REG                   0x2433
#define IDP6_CLK_I_DAI_PB12_O_REG                   0x2433
#define IDP7_CLK_I_DAI_PB12_O_REG                   0x2433
#define PCG_EXTA_I_DAI_PB12_O_REG                   0x2434
#define PCG_EXTB_I_DAI_PB12_O_REG                   0x2434

#define SPORT0_CLK_I_DAI_PB13_O_REG                 0x2430
#define SPORT1_CLK_I_DAI_PB13_O_REG                 0x2430
#define SPORT2_CLK_I_DAI_PB13_O_REG                 0x2430
#define SPORT3_CLK_I_DAI_PB13_O_REG                 0x2430
#define SPORT4_CLK_I_DAI_PB13_O_REG                 0x2430
#define SPORT5_CLK_I_DAI_PB13_O_REG                 0x2430
#define IDP0_CLK_I_DAI_PB13_O_REG                   0x2432
#define PDAP_CLK_I_DAI_PB13_O_REG                   0x2432
#define IDP1_CLK_I_DAI_PB13_O_REG                   0x2432
#define IDP2_CLK_I_DAI_PB13_O_REG                   0x2432
#define IDP3_CLK_I_DAI_PB13_O_REG                   0x2433
#define IDP4_CLK_I_DAI_PB13_O_REG                   0x2433
#define IDP5_CLK_I_DAI_PB13_O_REG                   0x2433
#define IDP6_CLK_I_DAI_PB13_O_REG                   0x2433
#define IDP7_CLK_I_DAI_PB13_O_REG                   0x2433
#define PCG_EXTA_I_DAI_PB13_O_REG                   0x2434
#define PCG_EXTB_I_DAI_PB13_O_REG                   0x2434

#define SPORT0_CLK_I_DAI_PB14_O_REG                 0x2430
#define SPORT1_CLK_I_DAI_PB14_O_REG                 0x2430
#define SPORT2_CLK_I_DAI_PB14_O_REG                 0x2430
#define SPORT3_CLK_I_DAI_PB14_O_REG                 0x2430
#define SPORT4_CLK_I_DAI_PB14_O_REG                 0x2430
#define SPORT5_CLK_I_DAI_PB14_O_REG                 0x2430
#define IDP0_CLK_I_DAI_PB14_O_REG                   0x2432
#define PDAP_CLK_I_DAI_PB14_O_REG                   0x2432
#define IDP1_CLK_I_DAI_PB14_O_REG                   0x2432
#define IDP2_CLK_I_DAI_PB14_O_REG                   0x2432
#define IDP3_CLK_I_DAI_PB14_O_REG                   0x2433
#define IDP4_CLK_I_DAI_PB14_O_REG                   0x2433
#define IDP5_CLK_I_DAI_PB14_O_REG                   0x2433
#define IDP6_CLK_I_DAI_PB14_O_REG                   0x2433
#define IDP7_CLK_I_DAI_PB14_O_REG                   0x2433
#define PCG_EXTA_I_DAI_PB14_O_REG                   0x2434
#define PCG_EXTB_I_DAI_PB14_O_REG                   0x2434

#define SPORT0_CLK_I_DAI_PB15_O_REG                 0x2430
#define SPORT1_CLK_I_DAI_PB15_O_REG                 0x2430
#define SPORT2_CLK_I_DAI_PB15_O_REG                 0x2430
#define SPORT3_CLK_I_DAI_PB15_O_REG                 0x2430
#define SPORT4_CLK_I_DAI_PB15_O_REG                 0x2430
#define SPORT5_CLK_I_DAI_PB15_O_REG                 0x2430
#define IDP0_CLK_I_DAI_PB15_O_REG                   0x2432
#define PDAP_CLK_I_DAI_PB15_O_REG                   0x2432
#define IDP1_CLK_I_DAI_PB15_O_REG                   0x2432
#define IDP2_CLK_I_DAI_PB15_O_REG                   0x2432
#define IDP3_CLK_I_DAI_PB15_O_REG                   0x2433
#define IDP4_CLK_I_DAI_PB15_O_REG                   0x2433
#define IDP5_CLK_I_DAI_PB15_O_REG                   0x2433
#define IDP6_CLK_I_DAI_PB15_O_REG                   0x2433
#define IDP7_CLK_I_DAI_PB15_O_REG                   0x2433
#define PCG_EXTA_I_DAI_PB15_O_REG                   0x2434
#define PCG_EXTB_I_DAI_PB15_O_REG                   0x2434

#define SPORT0_CLK_I_DAI_PB16_O_REG                 0x2430
#define SPORT1_CLK_I_DAI_PB16_O_REG                 0x2430
#define SPORT2_CLK_I_DAI_PB16_O_REG                 0x2430
#define SPORT3_CLK_I_DAI_PB16_O_REG                 0x2430
#define SPORT4_CLK_I_DAI_PB16_O_REG                 0x2430
#define SPORT5_CLK_I_DAI_PB16_O_REG                 0x2430
#define IDP0_CLK_I_DAI_PB16_O_REG                   0x2432
#define PDAP_CLK_I_DAI_PB16_O_REG                   0x2432
#define IDP1_CLK_I_DAI_PB16_O_REG                   0x2432
#define IDP2_CLK_I_DAI_PB16_O_REG                   0x2432
#define IDP3_CLK_I_DAI_PB16_O_REG                   0x2433
#define IDP4_CLK_I_DAI_PB16_O_REG                   0x2433
#define IDP5_CLK_I_DAI_PB16_O_REG                   0x2433
#define IDP6_CLK_I_DAI_PB16_O_REG                   0x2433
#define IDP7_CLK_I_DAI_PB16_O_REG                   0x2433
#define PCG_EXTA_I_DAI_PB16_O_REG                   0x2434
#define PCG_EXTB_I_DAI_PB16_O_REG                   0x2434

#define SPORT0_CLK_I_DAI_PB17_O_REG                 0x2430
#define SPORT1_CLK_I_DAI_PB17_O_REG                 0x2430
#define SPORT2_CLK_I_DAI_PB17_O_REG                 0x2430
#define SPORT3_CLK_I_DAI_PB17_O_REG                 0x2430
#define SPORT4_CLK_I_DAI_PB17_O_REG                 0x2430
#define SPORT5_CLK_I_DAI_PB17_O_REG                 0x2430
#define IDP0_CLK_I_DAI_PB17_O_REG                   0x2432
#define PDAP_CLK_I_DAI_PB17_O_REG                   0x2432
#define IDP1_CLK_I_DAI_PB17_O_REG                   0x2432
#define IDP2_CLK_I_DAI_PB17_O_REG                   0x2432
#define IDP3_CLK_I_DAI_PB17_O_REG                   0x2433
#define IDP4_CLK_I_DAI_PB17_O_REG                   0x2433
#define IDP5_CLK_I_DAI_PB17_O_REG                   0x2433
#define IDP6_CLK_I_DAI_PB17_O_REG                   0x2433
#define IDP7_CLK_I_DAI_PB17_O_REG                   0x2433
#define PCG_EXTA_I_DAI_PB17_O_REG                   0x2434
#define PCG_EXTB_I_DAI_PB17_O_REG                   0x2434

#define SPORT0_CLK_I_DAI_PB18_O_REG                 0x2430
#define SPORT1_CLK_I_DAI_PB18_O_REG                 0x2430
#define SPORT2_CLK_I_DAI_PB18_O_REG                 0x2430
#define SPORT3_CLK_I_DAI_PB18_O_REG                 0x2430
#define SPORT4_CLK_I_DAI_PB18_O_REG                 0x2430
#define SPORT5_CLK_I_DAI_PB18_O_REG                 0x2430
#define IDP0_CLK_I_DAI_PB18_O_REG                   0x2432
#define PDAP_CLK_I_DAI_PB18_O_REG                   0x2432
#define IDP1_CLK_I_DAI_PB18_O_REG                   0x2432
#define IDP2_CLK_I_DAI_PB18_O_REG                   0x2432
#define IDP3_CLK_I_DAI_PB18_O_REG                   0x2433
#define IDP4_CLK_I_DAI_PB18_O_REG                   0x2433
#define IDP5_CLK_I_DAI_PB18_O_REG                   0x2433
#define IDP6_CLK_I_DAI_PB18_O_REG                   0x2433
#define IDP7_CLK_I_DAI_PB18_O_REG                   0x2433
#define PCG_EXTA_I_DAI_PB18_O_REG                   0x2434
#define PCG_EXTB_I_DAI_PB18_O_REG                   0x2434

#define SPORT0_CLK_I_DAI_PB19_O_REG                 0x2430
#define SPORT1_CLK_I_DAI_PB19_O_REG                 0x2430
#define SPORT2_CLK_I_DAI_PB19_O_REG                 0x2430
#define SPORT3_CLK_I_DAI_PB19_O_REG                 0x2430
#define SPORT4_CLK_I_DAI_PB19_O_REG                 0x2430
#define SPORT5_CLK_I_DAI_PB19_O_REG                 0x2430
#define IDP0_CLK_I_DAI_PB19_O_REG                   0x2432
#define PDAP_CLK_I_DAI_PB19_O_REG                   0x2432
#define IDP1_CLK_I_DAI_PB19_O_REG                   0x2432
#define IDP2_CLK_I_DAI_PB19_O_REG                   0x2432
#define IDP3_CLK_I_DAI_PB19_O_REG                   0x2433
#define IDP4_CLK_I_DAI_PB19_O_REG                   0x2433
#define IDP5_CLK_I_DAI_PB19_O_REG                   0x2433
#define IDP6_CLK_I_DAI_PB19_O_REG                   0x2433
#define IDP7_CLK_I_DAI_PB19_O_REG                   0x2433
#define PCG_EXTA_I_DAI_PB19_O_REG                   0x2434
#define PCG_EXTB_I_DAI_PB19_O_REG                   0x2434

#define SPORT0_CLK_I_DAI_PB20_O_REG                 0x2430
#define SPORT1_CLK_I_DAI_PB20_O_REG                 0x2430
#define SPORT2_CLK_I_DAI_PB20_O_REG                 0x2430
#define SPORT3_CLK_I_DAI_PB20_O_REG                 0x2430
#define SPORT4_CLK_I_DAI_PB20_O_REG                 0x2430
#define SPORT5_CLK_I_DAI_PB20_O_REG                 0x2430
#define IDP0_CLK_I_DAI_PB20_O_REG                   0x2432
#define PDAP_CLK_I_DAI_PB20_O_REG                   0x2432
#define IDP1_CLK_I_DAI_PB20_O_REG                   0x2432
#define IDP2_CLK_I_DAI_PB20_O_REG                   0x2432
#define IDP3_CLK_I_DAI_PB20_O_REG                   0x2433
#define IDP4_CLK_I_DAI_PB20_O_REG                   0x2433
#define IDP5_CLK_I_DAI_PB20_O_REG                   0x2433
#define IDP6_CLK_I_DAI_PB20_O_REG                   0x2433
#define IDP7_CLK_I_DAI_PB20_O_REG                   0x2433
#define PCG_EXTA_I_DAI_PB20_O_REG                   0x2434
#define PCG_EXTB_I_DAI_PB20_O_REG                   0x2434

#define SPORT0_CLK_I_SPORT0_CLK_O_REG               0x2430
#define SPORT1_CLK_I_SPORT0_CLK_O_REG               0x2430
#define SPORT2_CLK_I_SPORT0_CLK_O_REG               0x2430
#define SPORT3_CLK_I_SPORT0_CLK_O_REG               0x2430
#define SPORT4_CLK_I_SPORT0_CLK_O_REG               0x2430
#define SPORT5_CLK_I_SPORT0_CLK_O_REG               0x2430
#define IDP0_CLK_I_SPORT0_CLK_O_REG                 0x2432
#define PDAP_CLK_I_SPORT0_CLK_O_REG                 0x2432
#define IDP1_CLK_I_SPORT0_CLK_O_REG                 0x2432
#define IDP2_CLK_I_SPORT0_CLK_O_REG                 0x2432
#define IDP3_CLK_I_SPORT0_CLK_O_REG                 0x2433
#define IDP4_CLK_I_SPORT0_CLK_O_REG                 0x2433
#define IDP5_CLK_I_SPORT0_CLK_O_REG                 0x2433
#define IDP6_CLK_I_SPORT0_CLK_O_REG                 0x2433
#define IDP7_CLK_I_SPORT0_CLK_O_REG                 0x2433
#define PCG_EXTA_I_SPORT0_CLK_O_REG                 0x2434
#define PCG_EXTB_I_SPORT0_CLK_O_REG                 0x2434

#define SPORT0_CLK_I_SPORT1_CLK_O_REG               0x2430
#define SPORT1_CLK_I_SPORT1_CLK_O_REG               0x2430
#define SPORT2_CLK_I_SPORT1_CLK_O_REG               0x2430
#define SPORT3_CLK_I_SPORT1_CLK_O_REG               0x2430
#define SPORT4_CLK_I_SPORT1_CLK_O_REG               0x2430
#define SPORT5_CLK_I_SPORT1_CLK_O_REG               0x2430
#define IDP0_CLK_I_SPORT1_CLK_O_REG                 0x2432
#define PDAP_CLK_I_SPORT1_CLK_O_REG                 0x2432
#define IDP1_CLK_I_SPORT1_CLK_O_REG                 0x2432
#define IDP2_CLK_I_SPORT1_CLK_O_REG                 0x2432
#define IDP3_CLK_I_SPORT1_CLK_O_REG                 0x2433
#define IDP4_CLK_I_SPORT1_CLK_O_REG                 0x2433
#define IDP5_CLK_I_SPORT1_CLK_O_REG                 0x2433
#define IDP6_CLK_I_SPORT1_CLK_O_REG                 0x2433
#define IDP7_CLK_I_SPORT1_CLK_O_REG                 0x2433
#define PCG_EXTA_I_SPORT1_CLK_O_REG                 0x2434
#define PCG_EXTB_I_SPORT1_CLK_O_REG                 0x2434

#define SPORT0_CLK_I_SPORT2_CLK_O_REG               0x2430
#define SPORT1_CLK_I_SPORT2_CLK_O_REG               0x2430
#define SPORT2_CLK_I_SPORT2_CLK_O_REG               0x2430
#define SPORT3_CLK_I_SPORT2_CLK_O_REG               0x2430
#define SPORT4_CLK_I_SPORT2_CLK_O_REG               0x2430
#define SPORT5_CLK_I_SPORT2_CLK_O_REG               0x2430
#define IDP0_CLK_I_SPORT2_CLK_O_REG                 0x2432
#define PDAP_CLK_I_SPORT2_CLK_O_REG                 0x2432
#define IDP1_CLK_I_SPORT2_CLK_O_REG                 0x2432
#define IDP2_CLK_I_SPORT2_CLK_O_REG                 0x2432
#define IDP3_CLK_I_SPORT2_CLK_O_REG                 0x2433
#define IDP4_CLK_I_SPORT2_CLK_O_REG                 0x2433
#define IDP5_CLK_I_SPORT2_CLK_O_REG                 0x2433
#define IDP6_CLK_I_SPORT2_CLK_O_REG                 0x2433
#define IDP7_CLK_I_SPORT2_CLK_O_REG                 0x2433
#define PCG_EXTA_I_SPORT2_CLK_O_REG                 0x2434
#define PCG_EXTB_I_SPORT2_CLK_O_REG                 0x2434

#define SPORT0_CLK_I_SPORT3_CLK_O_REG               0x2430
#define SPORT1_CLK_I_SPORT3_CLK_O_REG               0x2430
#define SPORT2_CLK_I_SPORT3_CLK_O_REG               0x2430
#define SPORT3_CLK_I_SPORT3_CLK_O_REG               0x2430
#define SPORT4_CLK_I_SPORT3_CLK_O_REG               0x2430
#define SPORT5_CLK_I_SPORT3_CLK_O_REG               0x2430
#define IDP0_CLK_I_SPORT3_CLK_O_REG                 0x2432
#define PDAP_CLK_I_SPORT3_CLK_O_REG                 0x2432
#define IDP1_CLK_I_SPORT3_CLK_O_REG                 0x2432
#define IDP2_CLK_I_SPORT3_CLK_O_REG                 0x2432
#define IDP3_CLK_I_SPORT3_CLK_O_REG                 0x2433
#define IDP4_CLK_I_SPORT3_CLK_O_REG                 0x2433
#define IDP5_CLK_I_SPORT3_CLK_O_REG                 0x2433
#define IDP6_CLK_I_SPORT3_CLK_O_REG                 0x2433
#define IDP7_CLK_I_SPORT3_CLK_O_REG                 0x2433
#define PCG_EXTA_I_SPORT3_CLK_O_REG                 0x2434
#define PCG_EXTB_I_SPORT3_CLK_O_REG                 0x2434

#define SPORT0_CLK_I_SPORT4_CLK_O_REG               0x2430
#define SPORT1_CLK_I_SPORT4_CLK_O_REG               0x2430
#define SPORT2_CLK_I_SPORT4_CLK_O_REG               0x2430
#define SPORT3_CLK_I_SPORT4_CLK_O_REG               0x2430
#define SPORT4_CLK_I_SPORT4_CLK_O_REG               0x2430
#define SPORT5_CLK_I_SPORT4_CLK_O_REG               0x2430
#define IDP0_CLK_I_SPORT4_CLK_O_REG                 0x2432
#define PDAP_CLK_I_SPORT4_CLK_O_REG                 0x2432
#define IDP1_CLK_I_SPORT4_CLK_O_REG                 0x2432
#define IDP2_CLK_I_SPORT4_CLK_O_REG                 0x2432
#define IDP3_CLK_I_SPORT4_CLK_O_REG                 0x2433
#define IDP4_CLK_I_SPORT4_CLK_O_REG                 0x2433
#define IDP5_CLK_I_SPORT4_CLK_O_REG                 0x2433
#define IDP6_CLK_I_SPORT4_CLK_O_REG                 0x2433
#define IDP7_CLK_I_SPORT4_CLK_O_REG                 0x2433
#define PCG_EXTA_I_SPORT4_CLK_O_REG                 0x2434
#define PCG_EXTB_I_SPORT4_CLK_O_REG                 0x2434

#define SPORT0_CLK_I_SPORT5_CLK_O_REG               0x2430
#define SPORT1_CLK_I_SPORT5_CLK_O_REG               0x2430
#define SPORT2_CLK_I_SPORT5_CLK_O_REG               0x2430
#define SPORT3_CLK_I_SPORT5_CLK_O_REG               0x2430
#define SPORT4_CLK_I_SPORT5_CLK_O_REG               0x2430
#define SPORT5_CLK_I_SPORT5_CLK_O_REG               0x2430
#define IDP0_CLK_I_SPORT5_CLK_O_REG                 0x2432
#define PDAP_CLK_I_SPORT5_CLK_O_REG                 0x2432
#define IDP1_CLK_I_SPORT5_CLK_O_REG                 0x2432
#define IDP2_CLK_I_SPORT5_CLK_O_REG                 0x2432
#define IDP3_CLK_I_SPORT5_CLK_O_REG                 0x2433
#define IDP4_CLK_I_SPORT5_CLK_O_REG                 0x2433
#define IDP5_CLK_I_SPORT5_CLK_O_REG                 0x2433
#define IDP6_CLK_I_SPORT5_CLK_O_REG                 0x2433
#define IDP7_CLK_I_SPORT5_CLK_O_REG                 0x2433
#define PCG_EXTA_I_SPORT5_CLK_O_REG                 0x2434
#define PCG_EXTB_I_SPORT5_CLK_O_REG                 0x2434

#define SPORT0_CLK_I_PCG_CLKA_O_REG                 0x2430
#define SPORT1_CLK_I_PCG_CLKA_O_REG                 0x2430
#define SPORT2_CLK_I_PCG_CLKA_O_REG                 0x2430
#define SPORT3_CLK_I_PCG_CLKA_O_REG                 0x2430
#define SPORT4_CLK_I_PCG_CLKA_O_REG                 0x2430
#define SPORT5_CLK_I_PCG_CLKA_O_REG                 0x2430
#define IDP0_CLK_I_PCG_CLKA_O_REG                   0x2432
#define PDAP_CLK_I_PCG_CLKA_O_REG                   0x2432
#define IDP1_CLK_I_PCG_CLKA_O_REG                   0x2432
#define IDP2_CLK_I_PCG_CLKA_O_REG                   0x2432
#define IDP3_CLK_I_PCG_CLKA_O_REG                   0x2433
#define IDP4_CLK_I_PCG_CLKA_O_REG                   0x2433
#define IDP5_CLK_I_PCG_CLKA_O_REG                   0x2433
#define IDP6_CLK_I_PCG_CLKA_O_REG                   0x2433
#define IDP7_CLK_I_PCG_CLKA_O_REG                   0x2433
#define PCG_EXTA_I_PCG_CLKA_O_REG                   0x2434
#define PCG_EXTB_I_PCG_CLKA_O_REG                   0x2434

#define SPORT0_CLK_I_PCG_CLKB_O_REG                 0x2430
#define SPORT1_CLK_I_PCG_CLKB_O_REG                 0x2430
#define SPORT2_CLK_I_PCG_CLKB_O_REG                 0x2430
#define SPORT3_CLK_I_PCG_CLKB_O_REG                 0x2430
#define SPORT4_CLK_I_PCG_CLKB_O_REG                 0x2430
#define SPORT5_CLK_I_PCG_CLKB_O_REG                 0x2430
#define IDP0_CLK_I_PCG_CLKB_O_REG                   0x2432
#define PDAP_CLK_I_PCG_CLKB_O_REG                   0x2432
#define IDP1_CLK_I_PCG_CLKB_O_REG                   0x2432
#define IDP2_CLK_I_PCG_CLKB_O_REG                   0x2432
#define IDP3_CLK_I_PCG_CLKB_O_REG                   0x2433
#define IDP4_CLK_I_PCG_CLKB_O_REG                   0x2433
#define IDP5_CLK_I_PCG_CLKB_O_REG                   0x2433
#define IDP6_CLK_I_PCG_CLKB_O_REG                   0x2433
#define IDP7_CLK_I_PCG_CLKB_O_REG                   0x2433
#define PCG_EXTA_I_PCG_CLKB_O_REG                   0x2434
#define PCG_EXTB_I_PCG_CLKB_O_REG                   0x2434

#define SPORT0_CLK_I_LOW_REG                        0x2430
#define SPORT1_CLK_I_LOW_REG                        0x2430
#define SPORT2_CLK_I_LOW_REG                        0x2430
#define SPORT3_CLK_I_LOW_REG                        0x2430
#define SPORT4_CLK_I_LOW_REG                        0x2430
#define SPORT5_CLK_I_LOW_REG                        0x2430
#define IDP0_CLK_I_LOW_REG                          0x2432
#define PDAP_CLK_I_LOW_REG                          0x2432
#define IDP1_CLK_I_LOW_REG                          0x2432
#define IDP2_CLK_I_LOW_REG                          0x2432
#define IDP3_CLK_I_LOW_REG                          0x2433
#define IDP4_CLK_I_LOW_REG                          0x2433
#define IDP5_CLK_I_LOW_REG                          0x2433
#define IDP6_CLK_I_LOW_REG                          0x2433
#define IDP7_CLK_I_LOW_REG                          0x2433
#define PCG_EXTA_I_LOW_REG                          0x2434
#define PCG_EXTB_I_LOW_REG                          0x2434

#define SPORT0_CLK_I_HIGH_REG                       0x2430
#define SPORT1_CLK_I_HIGH_REG                       0x2430
#define SPORT2_CLK_I_HIGH_REG                       0x2430
#define SPORT3_CLK_I_HIGH_REG                       0x2430
#define SPORT4_CLK_I_HIGH_REG                       0x2430
#define SPORT5_CLK_I_HIGH_REG                       0x2430
#define IDP0_CLK_I_HIGH_REG                         0x2432
#define PDAP_CLK_I_HIGH_REG                         0x2432
#define IDP1_CLK_I_HIGH_REG                         0x2432
#define IDP2_CLK_I_HIGH_REG                         0x2432
#define IDP3_CLK_I_HIGH_REG                         0x2433
#define IDP4_CLK_I_HIGH_REG                         0x2433
#define IDP5_CLK_I_HIGH_REG                         0x2433
#define IDP6_CLK_I_HIGH_REG                         0x2433
#define IDP7_CLK_I_HIGH_REG                         0x2433
#define PCG_EXTA_I_HIGH_REG                         0x2434
#define PCG_EXTB_I_HIGH_REG                         0x2434





/*============================================================================*
 *                                                                            *
 *      GROUP B                                                               *
 *                                                                            *
 *============================================================================*/

//------------------------------------------------------------------------------
//  Group B: Input bitfield masks & shifts
//------------------------------------------------------------------------------

#define SPORT0_DA_I_MASK                            0xFFFFFFC0
#define SPORT0_DA_I_SHIFT                           0
#define SPORT0_DB_I_MASK                            0xFFFFF03F
#define SPORT0_DB_I_SHIFT                           6
#define SPORT1_DA_I_MASK                            0xFFFC0FFF
#define SPORT1_DA_I_SHIFT                           12
#define SPORT1_DB_I_MASK                            0xFF03FFFF
#define SPORT1_DB_I_SHIFT                           18
#define SPORT2_DA_I_MASK                            0xC0FFFFFF
#define SPORT2_DA_I_SHIFT                           24
#define SPORT2_DB_I_MASK                            0xFFFFFFC0
#define SPORT2_DB_I_SHIFT                           0
#define SPORT3_DA_I_MASK                            0xFFFFF03F
#define SPORT3_DA_I_SHIFT                           6
#define SPORT3_DB_I_MASK                            0xFFFC0FFF
#define SPORT3_DB_I_SHIFT                           12
#define SPORT4_DA_I_MASK                            0xFF03FFFF
#define SPORT4_DA_I_SHIFT                           18
#define SPORT4_DB_I_MASK                            0xC0FFFFFF
#define SPORT4_DB_I_SHIFT                           24
#define SPORT5_DA_I_MASK                            0xFFFFFFC0
#define SPORT5_DA_I_SHIFT                           0
#define SPORT5_DB_I_MASK                            0xFFFFF03F
#define SPORT5_DB_I_SHIFT                           6
#define IDP0_DAT_I_MASK                             0xFFFFF03F
#define IDP0_DAT_I_SHIFT                            6
#define IDP1_DAT_I_MASK                             0xFFFC0FFF
#define IDP1_DAT_I_SHIFT                            12
#define IDP2_DAT_I_MASK                             0xFF03FFFF
#define IDP2_DAT_I_SHIFT                            18
#define IDP3_DAT_I_MASK                             0xC0FFFFFF
#define IDP3_DAT_I_SHIFT                            24
#define IDP4_DAT_I_MASK                             0xFFFFFFC0
#define IDP4_DAT_I_SHIFT                            0
#define IDP5_DAT_I_MASK                             0xFFFFF03F
#define IDP5_DAT_I_SHIFT                            6
#define IDP6_DAT_I_MASK                             0xFFFC0FFF
#define IDP6_DAT_I_SHIFT                            12
#define IDP7_DAT_I_MASK                             0xFF03FFFF
#define IDP7_DAT_I_SHIFT                            18




//------------------------------------------------------------------------------
//  Group B: Bitfield encodings
//------------------------------------------------------------------------------

#define SPORT0_DA_I_DAI_PB01_O_ENCODING             0x00
#define SPORT0_DB_I_DAI_PB01_O_ENCODING             0x00
#define SPORT1_DA_I_DAI_PB01_O_ENCODING             0x00
#define SPORT1_DB_I_DAI_PB01_O_ENCODING             0x00
#define SPORT2_DA_I_DAI_PB01_O_ENCODING             0x00
#define SPORT2_DB_I_DAI_PB01_O_ENCODING             0x00
#define SPORT3_DA_I_DAI_PB01_O_ENCODING             0x00
#define SPORT3_DB_I_DAI_PB01_O_ENCODING             0x00
#define SPORT4_DA_I_DAI_PB01_O_ENCODING             0x00
#define SPORT4_DB_I_DAI_PB01_O_ENCODING             0x00
#define SPORT5_DA_I_DAI_PB01_O_ENCODING             0x00
#define SPORT5_DB_I_DAI_PB01_O_ENCODING             0x00
#define IDP0_DAT_I_DAI_PB01_O_ENCODING              0x00
#define IDP1_DAT_I_DAI_PB01_O_ENCODING              0x00
#define IDP2_DAT_I_DAI_PB01_O_ENCODING              0x00
#define IDP3_DAT_I_DAI_PB01_O_ENCODING              0x00
#define IDP4_DAT_I_DAI_PB01_O_ENCODING              0x00
#define IDP5_DAT_I_DAI_PB01_O_ENCODING              0x00
#define IDP6_DAT_I_DAI_PB01_O_ENCODING              0x00
#define IDP7_DAT_I_DAI_PB01_O_ENCODING              0x00

#define SPORT0_DA_I_DAI_PB02_O_ENCODING             0x01
#define SPORT0_DB_I_DAI_PB02_O_ENCODING             0x01
#define SPORT1_DA_I_DAI_PB02_O_ENCODING             0x01
#define SPORT1_DB_I_DAI_PB02_O_ENCODING             0x01
#define SPORT2_DA_I_DAI_PB02_O_ENCODING             0x01
#define SPORT2_DB_I_DAI_PB02_O_ENCODING             0x01
#define SPORT3_DA_I_DAI_PB02_O_ENCODING             0x01
#define SPORT3_DB_I_DAI_PB02_O_ENCODING             0x01
#define SPORT4_DA_I_DAI_PB02_O_ENCODING             0x01
#define SPORT4_DB_I_DAI_PB02_O_ENCODING             0x01
#define SPORT5_DA_I_DAI_PB02_O_ENCODING             0x01
#define SPORT5_DB_I_DAI_PB02_O_ENCODING             0x01
#define IDP0_DAT_I_DAI_PB02_O_ENCODING              0x01
#define IDP1_DAT_I_DAI_PB02_O_ENCODING              0x01
#define IDP2_DAT_I_DAI_PB02_O_ENCODING              0x01
#define IDP3_DAT_I_DAI_PB02_O_ENCODING              0x01
#define IDP4_DAT_I_DAI_PB02_O_ENCODING              0x01
#define IDP5_DAT_I_DAI_PB02_O_ENCODING              0x01
#define IDP6_DAT_I_DAI_PB02_O_ENCODING              0x01
#define IDP7_DAT_I_DAI_PB02_O_ENCODING              0x01

#define SPORT0_DA_I_DAI_PB03_O_ENCODING             0x02
#define SPORT0_DB_I_DAI_PB03_O_ENCODING             0x02
#define SPORT1_DA_I_DAI_PB03_O_ENCODING             0x02
#define SPORT1_DB_I_DAI_PB03_O_ENCODING             0x02
#define SPORT2_DA_I_DAI_PB03_O_ENCODING             0x02
#define SPORT2_DB_I_DAI_PB03_O_ENCODING             0x02
#define SPORT3_DA_I_DAI_PB03_O_ENCODING             0x02
#define SPORT3_DB_I_DAI_PB03_O_ENCODING             0x02
#define SPORT4_DA_I_DAI_PB03_O_ENCODING             0x02
#define SPORT4_DB_I_DAI_PB03_O_ENCODING             0x02
#define SPORT5_DA_I_DAI_PB03_O_ENCODING             0x02
#define SPORT5_DB_I_DAI_PB03_O_ENCODING             0x02
#define IDP0_DAT_I_DAI_PB03_O_ENCODING              0x02
#define IDP1_DAT_I_DAI_PB03_O_ENCODING              0x02
#define IDP2_DAT_I_DAI_PB03_O_ENCODING              0x02
#define IDP3_DAT_I_DAI_PB03_O_ENCODING              0x02
#define IDP4_DAT_I_DAI_PB03_O_ENCODING              0x02
#define IDP5_DAT_I_DAI_PB03_O_ENCODING              0x02
#define IDP6_DAT_I_DAI_PB03_O_ENCODING              0x02
#define IDP7_DAT_I_DAI_PB03_O_ENCODING              0x02

#define SPORT0_DA_I_DAI_PB04_O_ENCODING             0x03
#define SPORT0_DB_I_DAI_PB04_O_ENCODING             0x03
#define SPORT1_DA_I_DAI_PB04_O_ENCODING             0x03
#define SPORT1_DB_I_DAI_PB04_O_ENCODING             0x03
#define SPORT2_DA_I_DAI_PB04_O_ENCODING             0x03
#define SPORT2_DB_I_DAI_PB04_O_ENCODING             0x03
#define SPORT3_DA_I_DAI_PB04_O_ENCODING             0x03
#define SPORT3_DB_I_DAI_PB04_O_ENCODING             0x03
#define SPORT4_DA_I_DAI_PB04_O_ENCODING             0x03
#define SPORT4_DB_I_DAI_PB04_O_ENCODING             0x03
#define SPORT5_DA_I_DAI_PB04_O_ENCODING             0x03
#define SPORT5_DB_I_DAI_PB04_O_ENCODING             0x03
#define IDP0_DAT_I_DAI_PB04_O_ENCODING              0x03
#define IDP1_DAT_I_DAI_PB04_O_ENCODING              0x03
#define IDP2_DAT_I_DAI_PB04_O_ENCODING              0x03
#define IDP3_DAT_I_DAI_PB04_O_ENCODING              0x03
#define IDP4_DAT_I_DAI_PB04_O_ENCODING              0x03
#define IDP5_DAT_I_DAI_PB04_O_ENCODING              0x03
#define IDP6_DAT_I_DAI_PB04_O_ENCODING              0x03
#define IDP7_DAT_I_DAI_PB04_O_ENCODING              0x03

#define SPORT0_DA_I_DAI_PB05_O_ENCODING             0x04
#define SPORT0_DB_I_DAI_PB05_O_ENCODING             0x04
#define SPORT1_DA_I_DAI_PB05_O_ENCODING             0x04
#define SPORT1_DB_I_DAI_PB05_O_ENCODING             0x04
#define SPORT2_DA_I_DAI_PB05_O_ENCODING             0x04
#define SPORT2_DB_I_DAI_PB05_O_ENCODING             0x04
#define SPORT3_DA_I_DAI_PB05_O_ENCODING             0x04
#define SPORT3_DB_I_DAI_PB05_O_ENCODING             0x04
#define SPORT4_DA_I_DAI_PB05_O_ENCODING             0x04
#define SPORT4_DB_I_DAI_PB05_O_ENCODING             0x04
#define SPORT5_DA_I_DAI_PB05_O_ENCODING             0x04
#define SPORT5_DB_I_DAI_PB05_O_ENCODING             0x04
#define IDP0_DAT_I_DAI_PB05_O_ENCODING              0x04
#define IDP1_DAT_I_DAI_PB05_O_ENCODING              0x04
#define IDP2_DAT_I_DAI_PB05_O_ENCODING              0x04
#define IDP3_DAT_I_DAI_PB05_O_ENCODING              0x04
#define IDP4_DAT_I_DAI_PB05_O_ENCODING              0x04
#define IDP5_DAT_I_DAI_PB05_O_ENCODING              0x04
#define IDP6_DAT_I_DAI_PB05_O_ENCODING              0x04
#define IDP7_DAT_I_DAI_PB05_O_ENCODING              0x04

#define SPORT0_DA_I_DAI_PB06_O_ENCODING             0x05
#define SPORT0_DB_I_DAI_PB06_O_ENCODING             0x05
#define SPORT1_DA_I_DAI_PB06_O_ENCODING             0x05
#define SPORT1_DB_I_DAI_PB06_O_ENCODING             0x05
#define SPORT2_DA_I_DAI_PB06_O_ENCODING             0x05
#define SPORT2_DB_I_DAI_PB06_O_ENCODING             0x05
#define SPORT3_DA_I_DAI_PB06_O_ENCODING             0x05
#define SPORT3_DB_I_DAI_PB06_O_ENCODING             0x05
#define SPORT4_DA_I_DAI_PB06_O_ENCODING             0x05
#define SPORT4_DB_I_DAI_PB06_O_ENCODING             0x05
#define SPORT5_DA_I_DAI_PB06_O_ENCODING             0x05
#define SPORT5_DB_I_DAI_PB06_O_ENCODING             0x05
#define IDP0_DAT_I_DAI_PB06_O_ENCODING              0x05
#define IDP1_DAT_I_DAI_PB06_O_ENCODING              0x05
#define IDP2_DAT_I_DAI_PB06_O_ENCODING              0x05
#define IDP3_DAT_I_DAI_PB06_O_ENCODING              0x05
#define IDP4_DAT_I_DAI_PB06_O_ENCODING              0x05
#define IDP5_DAT_I_DAI_PB06_O_ENCODING              0x05
#define IDP6_DAT_I_DAI_PB06_O_ENCODING              0x05
#define IDP7_DAT_I_DAI_PB06_O_ENCODING              0x05

#define SPORT0_DA_I_DAI_PB07_O_ENCODING             0x06
#define SPORT0_DB_I_DAI_PB07_O_ENCODING             0x06
#define SPORT1_DA_I_DAI_PB07_O_ENCODING             0x06
#define SPORT1_DB_I_DAI_PB07_O_ENCODING             0x06
#define SPORT2_DA_I_DAI_PB07_O_ENCODING             0x06
#define SPORT2_DB_I_DAI_PB07_O_ENCODING             0x06
#define SPORT3_DA_I_DAI_PB07_O_ENCODING             0x06
#define SPORT3_DB_I_DAI_PB07_O_ENCODING             0x06
#define SPORT4_DA_I_DAI_PB07_O_ENCODING             0x06
#define SPORT4_DB_I_DAI_PB07_O_ENCODING             0x06
#define SPORT5_DA_I_DAI_PB07_O_ENCODING             0x06
#define SPORT5_DB_I_DAI_PB07_O_ENCODING             0x06
#define IDP0_DAT_I_DAI_PB07_O_ENCODING              0x06
#define IDP1_DAT_I_DAI_PB07_O_ENCODING              0x06
#define IDP2_DAT_I_DAI_PB07_O_ENCODING              0x06
#define IDP3_DAT_I_DAI_PB07_O_ENCODING              0x06
#define IDP4_DAT_I_DAI_PB07_O_ENCODING              0x06
#define IDP5_DAT_I_DAI_PB07_O_ENCODING              0x06
#define IDP6_DAT_I_DAI_PB07_O_ENCODING              0x06
#define IDP7_DAT_I_DAI_PB07_O_ENCODING              0x06

#define SPORT0_DA_I_DAI_PB08_O_ENCODING             0x07
#define SPORT0_DB_I_DAI_PB08_O_ENCODING             0x07
#define SPORT1_DA_I_DAI_PB08_O_ENCODING             0x07
#define SPORT1_DB_I_DAI_PB08_O_ENCODING             0x07
#define SPORT2_DA_I_DAI_PB08_O_ENCODING             0x07
#define SPORT2_DB_I_DAI_PB08_O_ENCODING             0x07
#define SPORT3_DA_I_DAI_PB08_O_ENCODING             0x07
#define SPORT3_DB_I_DAI_PB08_O_ENCODING             0x07
#define SPORT4_DA_I_DAI_PB08_O_ENCODING             0x07
#define SPORT4_DB_I_DAI_PB08_O_ENCODING             0x07
#define SPORT5_DA_I_DAI_PB08_O_ENCODING             0x07
#define SPORT5_DB_I_DAI_PB08_O_ENCODING             0x07
#define IDP0_DAT_I_DAI_PB08_O_ENCODING              0x07
#define IDP1_DAT_I_DAI_PB08_O_ENCODING              0x07
#define IDP2_DAT_I_DAI_PB08_O_ENCODING              0x07
#define IDP3_DAT_I_DAI_PB08_O_ENCODING              0x07
#define IDP4_DAT_I_DAI_PB08_O_ENCODING              0x07
#define IDP5_DAT_I_DAI_PB08_O_ENCODING              0x07
#define IDP6_DAT_I_DAI_PB08_O_ENCODING              0x07
#define IDP7_DAT_I_DAI_PB08_O_ENCODING              0x07

#define SPORT0_DA_I_DAI_PB09_O_ENCODING             0x08
#define SPORT0_DB_I_DAI_PB09_O_ENCODING             0x08
#define SPORT1_DA_I_DAI_PB09_O_ENCODING             0x08
#define SPORT1_DB_I_DAI_PB09_O_ENCODING             0x08
#define SPORT2_DA_I_DAI_PB09_O_ENCODING             0x08
#define SPORT2_DB_I_DAI_PB09_O_ENCODING             0x08
#define SPORT3_DA_I_DAI_PB09_O_ENCODING             0x08
#define SPORT3_DB_I_DAI_PB09_O_ENCODING             0x08
#define SPORT4_DA_I_DAI_PB09_O_ENCODING             0x08
#define SPORT4_DB_I_DAI_PB09_O_ENCODING             0x08
#define SPORT5_DA_I_DAI_PB09_O_ENCODING             0x08
#define SPORT5_DB_I_DAI_PB09_O_ENCODING             0x08
#define IDP0_DAT_I_DAI_PB09_O_ENCODING              0x08
#define IDP1_DAT_I_DAI_PB09_O_ENCODING              0x08
#define IDP2_DAT_I_DAI_PB09_O_ENCODING              0x08
#define IDP3_DAT_I_DAI_PB09_O_ENCODING              0x08
#define IDP4_DAT_I_DAI_PB09_O_ENCODING              0x08
#define IDP5_DAT_I_DAI_PB09_O_ENCODING              0x08
#define IDP6_DAT_I_DAI_PB09_O_ENCODING              0x08
#define IDP7_DAT_I_DAI_PB09_O_ENCODING              0x08

#define SPORT0_DA_I_DAI_PB10_O_ENCODING             0x09
#define SPORT0_DB_I_DAI_PB10_O_ENCODING             0x09
#define SPORT1_DA_I_DAI_PB10_O_ENCODING             0x09
#define SPORT1_DB_I_DAI_PB10_O_ENCODING             0x09
#define SPORT2_DA_I_DAI_PB10_O_ENCODING             0x09
#define SPORT2_DB_I_DAI_PB10_O_ENCODING             0x09
#define SPORT3_DA_I_DAI_PB10_O_ENCODING             0x09
#define SPORT3_DB_I_DAI_PB10_O_ENCODING             0x09
#define SPORT4_DA_I_DAI_PB10_O_ENCODING             0x09
#define SPORT4_DB_I_DAI_PB10_O_ENCODING             0x09
#define SPORT5_DA_I_DAI_PB10_O_ENCODING             0x09
#define SPORT5_DB_I_DAI_PB10_O_ENCODING             0x09
#define IDP0_DAT_I_DAI_PB10_O_ENCODING              0x09
#define IDP1_DAT_I_DAI_PB10_O_ENCODING              0x09
#define IDP2_DAT_I_DAI_PB10_O_ENCODING              0x09
#define IDP3_DAT_I_DAI_PB10_O_ENCODING              0x09
#define IDP4_DAT_I_DAI_PB10_O_ENCODING              0x09
#define IDP5_DAT_I_DAI_PB10_O_ENCODING              0x09
#define IDP6_DAT_I_DAI_PB10_O_ENCODING              0x09
#define IDP7_DAT_I_DAI_PB10_O_ENCODING              0x09

#define SPORT0_DA_I_DAI_PB11_O_ENCODING             0x0A
#define SPORT0_DB_I_DAI_PB11_O_ENCODING             0x0A
#define SPORT1_DA_I_DAI_PB11_O_ENCODING             0x0A
#define SPORT1_DB_I_DAI_PB11_O_ENCODING             0x0A
#define SPORT2_DA_I_DAI_PB11_O_ENCODING             0x0A
#define SPORT2_DB_I_DAI_PB11_O_ENCODING             0x0A
#define SPORT3_DA_I_DAI_PB11_O_ENCODING             0x0A
#define SPORT3_DB_I_DAI_PB11_O_ENCODING             0x0A
#define SPORT4_DA_I_DAI_PB11_O_ENCODING             0x0A
#define SPORT4_DB_I_DAI_PB11_O_ENCODING             0x0A
#define SPORT5_DA_I_DAI_PB11_O_ENCODING             0x0A
#define SPORT5_DB_I_DAI_PB11_O_ENCODING             0x0A
#define IDP0_DAT_I_DAI_PB11_O_ENCODING              0x0A
#define IDP1_DAT_I_DAI_PB11_O_ENCODING              0x0A
#define IDP2_DAT_I_DAI_PB11_O_ENCODING              0x0A
#define IDP3_DAT_I_DAI_PB11_O_ENCODING              0x0A
#define IDP4_DAT_I_DAI_PB11_O_ENCODING              0x0A
#define IDP5_DAT_I_DAI_PB11_O_ENCODING              0x0A
#define IDP6_DAT_I_DAI_PB11_O_ENCODING              0x0A
#define IDP7_DAT_I_DAI_PB11_O_ENCODING              0x0A

#define SPORT0_DA_I_DAI_PB12_O_ENCODING             0x0B
#define SPORT0_DB_I_DAI_PB12_O_ENCODING             0x0B
#define SPORT1_DA_I_DAI_PB12_O_ENCODING             0x0B
#define SPORT1_DB_I_DAI_PB12_O_ENCODING             0x0B
#define SPORT2_DA_I_DAI_PB12_O_ENCODING             0x0B
#define SPORT2_DB_I_DAI_PB12_O_ENCODING             0x0B
#define SPORT3_DA_I_DAI_PB12_O_ENCODING             0x0B
#define SPORT3_DB_I_DAI_PB12_O_ENCODING             0x0B
#define SPORT4_DA_I_DAI_PB12_O_ENCODING             0x0B
#define SPORT4_DB_I_DAI_PB12_O_ENCODING             0x0B
#define SPORT5_DA_I_DAI_PB12_O_ENCODING             0x0B
#define SPORT5_DB_I_DAI_PB12_O_ENCODING             0x0B
#define IDP0_DAT_I_DAI_PB12_O_ENCODING              0x0B
#define IDP1_DAT_I_DAI_PB12_O_ENCODING              0x0B
#define IDP2_DAT_I_DAI_PB12_O_ENCODING              0x0B
#define IDP3_DAT_I_DAI_PB12_O_ENCODING              0x0B
#define IDP4_DAT_I_DAI_PB12_O_ENCODING              0x0B
#define IDP5_DAT_I_DAI_PB12_O_ENCODING              0x0B
#define IDP6_DAT_I_DAI_PB12_O_ENCODING              0x0B
#define IDP7_DAT_I_DAI_PB12_O_ENCODING              0x0B

#define SPORT0_DA_I_DAI_PB13_O_ENCODING             0x0C
#define SPORT0_DB_I_DAI_PB13_O_ENCODING             0x0C
#define SPORT1_DA_I_DAI_PB13_O_ENCODING             0x0C
#define SPORT1_DB_I_DAI_PB13_O_ENCODING             0x0C
#define SPORT2_DA_I_DAI_PB13_O_ENCODING             0x0C
#define SPORT2_DB_I_DAI_PB13_O_ENCODING             0x0C
#define SPORT3_DA_I_DAI_PB13_O_ENCODING             0x0C
#define SPORT3_DB_I_DAI_PB13_O_ENCODING             0x0C
#define SPORT4_DA_I_DAI_PB13_O_ENCODING             0x0C
#define SPORT4_DB_I_DAI_PB13_O_ENCODING             0x0C
#define SPORT5_DA_I_DAI_PB13_O_ENCODING             0x0C
#define SPORT5_DB_I_DAI_PB13_O_ENCODING             0x0C
#define IDP0_DAT_I_DAI_PB13_O_ENCODING              0x0C
#define IDP1_DAT_I_DAI_PB13_O_ENCODING              0x0C
#define IDP2_DAT_I_DAI_PB13_O_ENCODING              0x0C
#define IDP3_DAT_I_DAI_PB13_O_ENCODING              0x0C
#define IDP4_DAT_I_DAI_PB13_O_ENCODING              0x0C
#define IDP5_DAT_I_DAI_PB13_O_ENCODING              0x0C
#define IDP6_DAT_I_DAI_PB13_O_ENCODING              0x0C
#define IDP7_DAT_I_DAI_PB13_O_ENCODING              0x0C

#define SPORT0_DA_I_DAI_PB14_O_ENCODING             0x0D
#define SPORT0_DB_I_DAI_PB14_O_ENCODING             0x0D
#define SPORT1_DA_I_DAI_PB14_O_ENCODING             0x0D
#define SPORT1_DB_I_DAI_PB14_O_ENCODING             0x0D
#define SPORT2_DA_I_DAI_PB14_O_ENCODING             0x0D
#define SPORT2_DB_I_DAI_PB14_O_ENCODING             0x0D
#define SPORT3_DA_I_DAI_PB14_O_ENCODING             0x0D
#define SPORT3_DB_I_DAI_PB14_O_ENCODING             0x0D
#define SPORT4_DA_I_DAI_PB14_O_ENCODING             0x0D
#define SPORT4_DB_I_DAI_PB14_O_ENCODING             0x0D
#define SPORT5_DA_I_DAI_PB14_O_ENCODING             0x0D
#define SPORT5_DB_I_DAI_PB14_O_ENCODING             0x0D
#define IDP0_DAT_I_DAI_PB14_O_ENCODING              0x0D
#define IDP1_DAT_I_DAI_PB14_O_ENCODING              0x0D
#define IDP2_DAT_I_DAI_PB14_O_ENCODING              0x0D
#define IDP3_DAT_I_DAI_PB14_O_ENCODING              0x0D
#define IDP4_DAT_I_DAI_PB14_O_ENCODING              0x0D
#define IDP5_DAT_I_DAI_PB14_O_ENCODING              0x0D
#define IDP6_DAT_I_DAI_PB14_O_ENCODING              0x0D
#define IDP7_DAT_I_DAI_PB14_O_ENCODING              0x0D

#define SPORT0_DA_I_DAI_PB15_O_ENCODING             0x0E
#define SPORT0_DB_I_DAI_PB15_O_ENCODING             0x0E
#define SPORT1_DA_I_DAI_PB15_O_ENCODING             0x0E
#define SPORT1_DB_I_DAI_PB15_O_ENCODING             0x0E
#define SPORT2_DA_I_DAI_PB15_O_ENCODING             0x0E
#define SPORT2_DB_I_DAI_PB15_O_ENCODING             0x0E
#define SPORT3_DA_I_DAI_PB15_O_ENCODING             0x0E
#define SPORT3_DB_I_DAI_PB15_O_ENCODING             0x0E
#define SPORT4_DA_I_DAI_PB15_O_ENCODING             0x0E
#define SPORT4_DB_I_DAI_PB15_O_ENCODING             0x0E
#define SPORT5_DA_I_DAI_PB15_O_ENCODING             0x0E
#define SPORT5_DB_I_DAI_PB15_O_ENCODING             0x0E
#define IDP0_DAT_I_DAI_PB15_O_ENCODING              0x0E
#define IDP1_DAT_I_DAI_PB15_O_ENCODING              0x0E
#define IDP2_DAT_I_DAI_PB15_O_ENCODING              0x0E
#define IDP3_DAT_I_DAI_PB15_O_ENCODING              0x0E
#define IDP4_DAT_I_DAI_PB15_O_ENCODING              0x0E
#define IDP5_DAT_I_DAI_PB15_O_ENCODING              0x0E
#define IDP6_DAT_I_DAI_PB15_O_ENCODING              0x0E
#define IDP7_DAT_I_DAI_PB15_O_ENCODING              0x0E

#define SPORT0_DA_I_DAI_PB16_O_ENCODING             0x0F
#define SPORT0_DB_I_DAI_PB16_O_ENCODING             0x0F
#define SPORT1_DA_I_DAI_PB16_O_ENCODING             0x0F
#define SPORT1_DB_I_DAI_PB16_O_ENCODING             0x0F
#define SPORT2_DA_I_DAI_PB16_O_ENCODING             0x0F
#define SPORT2_DB_I_DAI_PB16_O_ENCODING             0x0F
#define SPORT3_DA_I_DAI_PB16_O_ENCODING             0x0F
#define SPORT3_DB_I_DAI_PB16_O_ENCODING             0x0F
#define SPORT4_DA_I_DAI_PB16_O_ENCODING             0x0F
#define SPORT4_DB_I_DAI_PB16_O_ENCODING             0x0F
#define SPORT5_DA_I_DAI_PB16_O_ENCODING             0x0F
#define SPORT5_DB_I_DAI_PB16_O_ENCODING             0x0F
#define IDP0_DAT_I_DAI_PB16_O_ENCODING              0x0F
#define IDP1_DAT_I_DAI_PB16_O_ENCODING              0x0F
#define IDP2_DAT_I_DAI_PB16_O_ENCODING              0x0F
#define IDP3_DAT_I_DAI_PB16_O_ENCODING              0x0F
#define IDP4_DAT_I_DAI_PB16_O_ENCODING              0x0F
#define IDP5_DAT_I_DAI_PB16_O_ENCODING              0x0F
#define IDP6_DAT_I_DAI_PB16_O_ENCODING              0x0F
#define IDP7_DAT_I_DAI_PB16_O_ENCODING              0x0F

#define SPORT0_DA_I_DAI_PB17_O_ENCODING             0x10
#define SPORT0_DB_I_DAI_PB17_O_ENCODING             0x10
#define SPORT1_DA_I_DAI_PB17_O_ENCODING             0x10
#define SPORT1_DB_I_DAI_PB17_O_ENCODING             0x10
#define SPORT2_DA_I_DAI_PB17_O_ENCODING             0x10
#define SPORT2_DB_I_DAI_PB17_O_ENCODING             0x10
#define SPORT3_DA_I_DAI_PB17_O_ENCODING             0x10
#define SPORT3_DB_I_DAI_PB17_O_ENCODING             0x10
#define SPORT4_DA_I_DAI_PB17_O_ENCODING             0x10
#define SPORT4_DB_I_DAI_PB17_O_ENCODING             0x10
#define SPORT5_DA_I_DAI_PB17_O_ENCODING             0x10
#define SPORT5_DB_I_DAI_PB17_O_ENCODING             0x10
#define IDP0_DAT_I_DAI_PB17_O_ENCODING              0x10
#define IDP1_DAT_I_DAI_PB17_O_ENCODING              0x10
#define IDP2_DAT_I_DAI_PB17_O_ENCODING              0x10
#define IDP3_DAT_I_DAI_PB17_O_ENCODING              0x10
#define IDP4_DAT_I_DAI_PB17_O_ENCODING              0x10
#define IDP5_DAT_I_DAI_PB17_O_ENCODING              0x10
#define IDP6_DAT_I_DAI_PB17_O_ENCODING              0x10
#define IDP7_DAT_I_DAI_PB17_O_ENCODING              0x10

#define SPORT0_DA_I_DAI_PB18_O_ENCODING             0x11
#define SPORT0_DB_I_DAI_PB18_O_ENCODING             0x11
#define SPORT1_DA_I_DAI_PB18_O_ENCODING             0x11
#define SPORT1_DB_I_DAI_PB18_O_ENCODING             0x11
#define SPORT2_DA_I_DAI_PB18_O_ENCODING             0x11
#define SPORT2_DB_I_DAI_PB18_O_ENCODING             0x11
#define SPORT3_DA_I_DAI_PB18_O_ENCODING             0x11
#define SPORT3_DB_I_DAI_PB18_O_ENCODING             0x11
#define SPORT4_DA_I_DAI_PB18_O_ENCODING             0x11
#define SPORT4_DB_I_DAI_PB18_O_ENCODING             0x11
#define SPORT5_DA_I_DAI_PB18_O_ENCODING             0x11
#define SPORT5_DB_I_DAI_PB18_O_ENCODING             0x11
#define IDP0_DAT_I_DAI_PB18_O_ENCODING              0x11
#define IDP1_DAT_I_DAI_PB18_O_ENCODING              0x11
#define IDP2_DAT_I_DAI_PB18_O_ENCODING              0x11
#define IDP3_DAT_I_DAI_PB18_O_ENCODING              0x11
#define IDP4_DAT_I_DAI_PB18_O_ENCODING              0x11
#define IDP5_DAT_I_DAI_PB18_O_ENCODING              0x11
#define IDP6_DAT_I_DAI_PB18_O_ENCODING              0x11
#define IDP7_DAT_I_DAI_PB18_O_ENCODING              0x11

#define SPORT0_DA_I_DAI_PB19_O_ENCODING             0x12
#define SPORT0_DB_I_DAI_PB19_O_ENCODING             0x12
#define SPORT1_DA_I_DAI_PB19_O_ENCODING             0x12
#define SPORT1_DB_I_DAI_PB19_O_ENCODING             0x12
#define SPORT2_DA_I_DAI_PB19_O_ENCODING             0x12
#define SPORT2_DB_I_DAI_PB19_O_ENCODING             0x12
#define SPORT3_DA_I_DAI_PB19_O_ENCODING             0x12
#define SPORT3_DB_I_DAI_PB19_O_ENCODING             0x12
#define SPORT4_DA_I_DAI_PB19_O_ENCODING             0x12
#define SPORT4_DB_I_DAI_PB19_O_ENCODING             0x12
#define SPORT5_DA_I_DAI_PB19_O_ENCODING             0x12
#define SPORT5_DB_I_DAI_PB19_O_ENCODING             0x12
#define IDP0_DAT_I_DAI_PB19_O_ENCODING              0x12
#define IDP1_DAT_I_DAI_PB19_O_ENCODING              0x12
#define IDP2_DAT_I_DAI_PB19_O_ENCODING              0x12
#define IDP3_DAT_I_DAI_PB19_O_ENCODING              0x12
#define IDP4_DAT_I_DAI_PB19_O_ENCODING              0x12
#define IDP5_DAT_I_DAI_PB19_O_ENCODING              0x12
#define IDP6_DAT_I_DAI_PB19_O_ENCODING              0x12
#define IDP7_DAT_I_DAI_PB19_O_ENCODING              0x12

#define SPORT0_DA_I_DAI_PB20_O_ENCODING             0x13
#define SPORT0_DB_I_DAI_PB20_O_ENCODING             0x13
#define SPORT1_DA_I_DAI_PB20_O_ENCODING             0x13
#define SPORT1_DB_I_DAI_PB20_O_ENCODING             0x13
#define SPORT2_DA_I_DAI_PB20_O_ENCODING             0x13
#define SPORT2_DB_I_DAI_PB20_O_ENCODING             0x13
#define SPORT3_DA_I_DAI_PB20_O_ENCODING             0x13
#define SPORT3_DB_I_DAI_PB20_O_ENCODING             0x13
#define SPORT4_DA_I_DAI_PB20_O_ENCODING             0x13
#define SPORT4_DB_I_DAI_PB20_O_ENCODING             0x13
#define SPORT5_DA_I_DAI_PB20_O_ENCODING             0x13
#define SPORT5_DB_I_DAI_PB20_O_ENCODING             0x13
#define IDP0_DAT_I_DAI_PB20_O_ENCODING              0x13
#define IDP1_DAT_I_DAI_PB20_O_ENCODING              0x13
#define IDP2_DAT_I_DAI_PB20_O_ENCODING              0x13
#define IDP3_DAT_I_DAI_PB20_O_ENCODING              0x13
#define IDP4_DAT_I_DAI_PB20_O_ENCODING              0x13
#define IDP5_DAT_I_DAI_PB20_O_ENCODING              0x13
#define IDP6_DAT_I_DAI_PB20_O_ENCODING              0x13
#define IDP7_DAT_I_DAI_PB20_O_ENCODING              0x13

#define SPORT0_DA_I_SPORT0_DA_O_ENCODING            0x14
#define SPORT0_DB_I_SPORT0_DA_O_ENCODING            0x14
#define SPORT1_DA_I_SPORT0_DA_O_ENCODING            0x14
#define SPORT1_DB_I_SPORT0_DA_O_ENCODING            0x14
#define SPORT2_DA_I_SPORT0_DA_O_ENCODING            0x14
#define SPORT2_DB_I_SPORT0_DA_O_ENCODING            0x14
#define SPORT3_DA_I_SPORT0_DA_O_ENCODING            0x14
#define SPORT3_DB_I_SPORT0_DA_O_ENCODING            0x14
#define SPORT4_DA_I_SPORT0_DA_O_ENCODING            0x14
#define SPORT4_DB_I_SPORT0_DA_O_ENCODING            0x14
#define SPORT5_DA_I_SPORT0_DA_O_ENCODING            0x14
#define SPORT5_DB_I_SPORT0_DA_O_ENCODING            0x14
#define IDP0_DAT_I_SPORT0_DA_O_ENCODING             0x14
#define IDP1_DAT_I_SPORT0_DA_O_ENCODING             0x14
#define IDP2_DAT_I_SPORT0_DA_O_ENCODING             0x14
#define IDP3_DAT_I_SPORT0_DA_O_ENCODING             0x14
#define IDP4_DAT_I_SPORT0_DA_O_ENCODING             0x14
#define IDP5_DAT_I_SPORT0_DA_O_ENCODING             0x14
#define IDP6_DAT_I_SPORT0_DA_O_ENCODING             0x14
#define IDP7_DAT_I_SPORT0_DA_O_ENCODING             0x14

#define SPORT0_DA_I_SPORT0_DB_O_ENCODING            0x15
#define SPORT0_DB_I_SPORT0_DB_O_ENCODING            0x15
#define SPORT1_DA_I_SPORT0_DB_O_ENCODING            0x15
#define SPORT1_DB_I_SPORT0_DB_O_ENCODING            0x15
#define SPORT2_DA_I_SPORT0_DB_O_ENCODING            0x15
#define SPORT2_DB_I_SPORT0_DB_O_ENCODING            0x15
#define SPORT3_DA_I_SPORT0_DB_O_ENCODING            0x15
#define SPORT3_DB_I_SPORT0_DB_O_ENCODING            0x15
#define SPORT4_DA_I_SPORT0_DB_O_ENCODING            0x15
#define SPORT4_DB_I_SPORT0_DB_O_ENCODING            0x15
#define SPORT5_DA_I_SPORT0_DB_O_ENCODING            0x15
#define SPORT5_DB_I_SPORT0_DB_O_ENCODING            0x15
#define IDP0_DAT_I_SPORT0_DB_O_ENCODING             0x15
#define IDP1_DAT_I_SPORT0_DB_O_ENCODING             0x15
#define IDP2_DAT_I_SPORT0_DB_O_ENCODING             0x15
#define IDP3_DAT_I_SPORT0_DB_O_ENCODING             0x15
#define IDP4_DAT_I_SPORT0_DB_O_ENCODING             0x15
#define IDP5_DAT_I_SPORT0_DB_O_ENCODING             0x15
#define IDP6_DAT_I_SPORT0_DB_O_ENCODING             0x15
#define IDP7_DAT_I_SPORT0_DB_O_ENCODING             0x15

#define SPORT0_DA_I_SPORT1_DA_O_ENCODING            0x16
#define SPORT0_DB_I_SPORT1_DA_O_ENCODING            0x16
#define SPORT1_DA_I_SPORT1_DA_O_ENCODING            0x16
#define SPORT1_DB_I_SPORT1_DA_O_ENCODING            0x16
#define SPORT2_DA_I_SPORT1_DA_O_ENCODING            0x16
#define SPORT2_DB_I_SPORT1_DA_O_ENCODING            0x16
#define SPORT3_DA_I_SPORT1_DA_O_ENCODING            0x16
#define SPORT3_DB_I_SPORT1_DA_O_ENCODING            0x16
#define SPORT4_DA_I_SPORT1_DA_O_ENCODING            0x16
#define SPORT4_DB_I_SPORT1_DA_O_ENCODING            0x16
#define SPORT5_DA_I_SPORT1_DA_O_ENCODING            0x16
#define SPORT5_DB_I_SPORT1_DA_O_ENCODING            0x16
#define IDP0_DAT_I_SPORT1_DA_O_ENCODING             0x16
#define IDP1_DAT_I_SPORT1_DA_O_ENCODING             0x16
#define IDP2_DAT_I_SPORT1_DA_O_ENCODING             0x16
#define IDP3_DAT_I_SPORT1_DA_O_ENCODING             0x16
#define IDP4_DAT_I_SPORT1_DA_O_ENCODING             0x16
#define IDP5_DAT_I_SPORT1_DA_O_ENCODING             0x16
#define IDP6_DAT_I_SPORT1_DA_O_ENCODING             0x16
#define IDP7_DAT_I_SPORT1_DA_O_ENCODING             0x16

#define SPORT0_DA_I_SPORT1_DB_O_ENCODING            0x17
#define SPORT0_DB_I_SPORT1_DB_O_ENCODING            0x17
#define SPORT1_DA_I_SPORT1_DB_O_ENCODING            0x17
#define SPORT1_DB_I_SPORT1_DB_O_ENCODING            0x17
#define SPORT2_DA_I_SPORT1_DB_O_ENCODING            0x17
#define SPORT2_DB_I_SPORT1_DB_O_ENCODING            0x17
#define SPORT3_DA_I_SPORT1_DB_O_ENCODING            0x17
#define SPORT3_DB_I_SPORT1_DB_O_ENCODING            0x17
#define SPORT4_DA_I_SPORT1_DB_O_ENCODING            0x17
#define SPORT4_DB_I_SPORT1_DB_O_ENCODING            0x17
#define SPORT5_DA_I_SPORT1_DB_O_ENCODING            0x17
#define SPORT5_DB_I_SPORT1_DB_O_ENCODING            0x17
#define IDP0_DAT_I_SPORT1_DB_O_ENCODING             0x17
#define IDP1_DAT_I_SPORT1_DB_O_ENCODING             0x17
#define IDP2_DAT_I_SPORT1_DB_O_ENCODING             0x17
#define IDP3_DAT_I_SPORT1_DB_O_ENCODING             0x17
#define IDP4_DAT_I_SPORT1_DB_O_ENCODING             0x17
#define IDP5_DAT_I_SPORT1_DB_O_ENCODING             0x17
#define IDP6_DAT_I_SPORT1_DB_O_ENCODING             0x17
#define IDP7_DAT_I_SPORT1_DB_O_ENCODING             0x17

#define SPORT0_DA_I_SPORT2_DA_O_ENCODING            0x18
#define SPORT0_DB_I_SPORT2_DA_O_ENCODING            0x18
#define SPORT1_DA_I_SPORT2_DA_O_ENCODING            0x18
#define SPORT1_DB_I_SPORT2_DA_O_ENCODING            0x18
#define SPORT2_DA_I_SPORT2_DA_O_ENCODING            0x18
#define SPORT2_DB_I_SPORT2_DA_O_ENCODING            0x18
#define SPORT3_DA_I_SPORT2_DA_O_ENCODING            0x18
#define SPORT3_DB_I_SPORT2_DA_O_ENCODING            0x18
#define SPORT4_DA_I_SPORT2_DA_O_ENCODING            0x18
#define SPORT4_DB_I_SPORT2_DA_O_ENCODING            0x18
#define SPORT5_DA_I_SPORT2_DA_O_ENCODING            0x18
#define SPORT5_DB_I_SPORT2_DA_O_ENCODING            0x18
#define IDP0_DAT_I_SPORT2_DA_O_ENCODING             0x18
#define IDP1_DAT_I_SPORT2_DA_O_ENCODING             0x18
#define IDP2_DAT_I_SPORT2_DA_O_ENCODING             0x18
#define IDP3_DAT_I_SPORT2_DA_O_ENCODING             0x18
#define IDP4_DAT_I_SPORT2_DA_O_ENCODING             0x18
#define IDP5_DAT_I_SPORT2_DA_O_ENCODING             0x18
#define IDP6_DAT_I_SPORT2_DA_O_ENCODING             0x18
#define IDP7_DAT_I_SPORT2_DA_O_ENCODING             0x18

#define SPORT0_DA_I_SPORT2_DB_O_ENCODING            0x19
#define SPORT0_DB_I_SPORT2_DB_O_ENCODING            0x19
#define SPORT1_DA_I_SPORT2_DB_O_ENCODING            0x19
#define SPORT1_DB_I_SPORT2_DB_O_ENCODING            0x19
#define SPORT2_DA_I_SPORT2_DB_O_ENCODING            0x19
#define SPORT2_DB_I_SPORT2_DB_O_ENCODING            0x19
#define SPORT3_DA_I_SPORT2_DB_O_ENCODING            0x19
#define SPORT3_DB_I_SPORT2_DB_O_ENCODING            0x19
#define SPORT4_DA_I_SPORT2_DB_O_ENCODING            0x19
#define SPORT4_DB_I_SPORT2_DB_O_ENCODING            0x19
#define SPORT5_DA_I_SPORT2_DB_O_ENCODING            0x19
#define SPORT5_DB_I_SPORT2_DB_O_ENCODING            0x19
#define IDP0_DAT_I_SPORT2_DB_O_ENCODING             0x19
#define IDP1_DAT_I_SPORT2_DB_O_ENCODING             0x19
#define IDP2_DAT_I_SPORT2_DB_O_ENCODING             0x19
#define IDP3_DAT_I_SPORT2_DB_O_ENCODING             0x19
#define IDP4_DAT_I_SPORT2_DB_O_ENCODING             0x19
#define IDP5_DAT_I_SPORT2_DB_O_ENCODING             0x19
#define IDP6_DAT_I_SPORT2_DB_O_ENCODING             0x19
#define IDP7_DAT_I_SPORT2_DB_O_ENCODING             0x19

#define SPORT0_DA_I_SPORT3_DA_O_ENCODING            0x1A
#define SPORT0_DB_I_SPORT3_DA_O_ENCODING            0x1A
#define SPORT1_DA_I_SPORT3_DA_O_ENCODING            0x1A
#define SPORT1_DB_I_SPORT3_DA_O_ENCODING            0x1A
#define SPORT2_DA_I_SPORT3_DA_O_ENCODING            0x1A
#define SPORT2_DB_I_SPORT3_DA_O_ENCODING            0x1A
#define SPORT3_DA_I_SPORT3_DA_O_ENCODING            0x1A
#define SPORT3_DB_I_SPORT3_DA_O_ENCODING            0x1A
#define SPORT4_DA_I_SPORT3_DA_O_ENCODING            0x1A
#define SPORT4_DB_I_SPORT3_DA_O_ENCODING            0x1A
#define SPORT5_DA_I_SPORT3_DA_O_ENCODING            0x1A
#define SPORT5_DB_I_SPORT3_DA_O_ENCODING            0x1A
#define IDP0_DAT_I_SPORT3_DA_O_ENCODING             0x1A
#define IDP1_DAT_I_SPORT3_DA_O_ENCODING             0x1A
#define IDP2_DAT_I_SPORT3_DA_O_ENCODING             0x1A
#define IDP3_DAT_I_SPORT3_DA_O_ENCODING             0x1A
#define IDP4_DAT_I_SPORT3_DA_O_ENCODING             0x1A
#define IDP5_DAT_I_SPORT3_DA_O_ENCODING             0x1A
#define IDP6_DAT_I_SPORT3_DA_O_ENCODING             0x1A
#define IDP7_DAT_I_SPORT3_DA_O_ENCODING             0x1A

#define SPORT0_DA_I_SPORT3_DB_O_ENCODING            0x1B
#define SPORT0_DB_I_SPORT3_DB_O_ENCODING            0x1B
#define SPORT1_DA_I_SPORT3_DB_O_ENCODING            0x1B
#define SPORT1_DB_I_SPORT3_DB_O_ENCODING            0x1B
#define SPORT2_DA_I_SPORT3_DB_O_ENCODING            0x1B
#define SPORT2_DB_I_SPORT3_DB_O_ENCODING            0x1B
#define SPORT3_DA_I_SPORT3_DB_O_ENCODING            0x1B
#define SPORT3_DB_I_SPORT3_DB_O_ENCODING            0x1B
#define SPORT4_DA_I_SPORT3_DB_O_ENCODING            0x1B
#define SPORT4_DB_I_SPORT3_DB_O_ENCODING            0x1B
#define SPORT5_DA_I_SPORT3_DB_O_ENCODING            0x1B
#define SPORT5_DB_I_SPORT3_DB_O_ENCODING            0x1B
#define IDP0_DAT_I_SPORT3_DB_O_ENCODING             0x1B
#define IDP1_DAT_I_SPORT3_DB_O_ENCODING             0x1B
#define IDP2_DAT_I_SPORT3_DB_O_ENCODING             0x1B
#define IDP3_DAT_I_SPORT3_DB_O_ENCODING             0x1B
#define IDP4_DAT_I_SPORT3_DB_O_ENCODING             0x1B
#define IDP5_DAT_I_SPORT3_DB_O_ENCODING             0x1B
#define IDP6_DAT_I_SPORT3_DB_O_ENCODING             0x1B
#define IDP7_DAT_I_SPORT3_DB_O_ENCODING             0x1B

#define SPORT0_DA_I_SPORT4_DA_O_ENCODING            0x1C
#define SPORT0_DB_I_SPORT4_DA_O_ENCODING            0x1C
#define SPORT1_DA_I_SPORT4_DA_O_ENCODING            0x1C
#define SPORT1_DB_I_SPORT4_DA_O_ENCODING            0x1C
#define SPORT2_DA_I_SPORT4_DA_O_ENCODING            0x1C
#define SPORT2_DB_I_SPORT4_DA_O_ENCODING            0x1C
#define SPORT3_DA_I_SPORT4_DA_O_ENCODING            0x1C
#define SPORT3_DB_I_SPORT4_DA_O_ENCODING            0x1C
#define SPORT4_DA_I_SPORT4_DA_O_ENCODING            0x1C
#define SPORT4_DB_I_SPORT4_DA_O_ENCODING            0x1C
#define SPORT5_DA_I_SPORT4_DA_O_ENCODING            0x1C
#define SPORT5_DB_I_SPORT4_DA_O_ENCODING            0x1C
#define IDP0_DAT_I_SPORT4_DA_O_ENCODING             0x1C
#define IDP1_DAT_I_SPORT4_DA_O_ENCODING             0x1C
#define IDP2_DAT_I_SPORT4_DA_O_ENCODING             0x1C
#define IDP3_DAT_I_SPORT4_DA_O_ENCODING             0x1C
#define IDP4_DAT_I_SPORT4_DA_O_ENCODING             0x1C
#define IDP5_DAT_I_SPORT4_DA_O_ENCODING             0x1C
#define IDP6_DAT_I_SPORT4_DA_O_ENCODING             0x1C
#define IDP7_DAT_I_SPORT4_DA_O_ENCODING             0x1C

#define SPORT0_DA_I_SPORT4_DB_O_ENCODING            0x1D
#define SPORT0_DB_I_SPORT4_DB_O_ENCODING            0x1D
#define SPORT1_DA_I_SPORT4_DB_O_ENCODING            0x1D
#define SPORT1_DB_I_SPORT4_DB_O_ENCODING            0x1D
#define SPORT2_DA_I_SPORT4_DB_O_ENCODING            0x1D
#define SPORT2_DB_I_SPORT4_DB_O_ENCODING            0x1D
#define SPORT3_DA_I_SPORT4_DB_O_ENCODING            0x1D
#define SPORT3_DB_I_SPORT4_DB_O_ENCODING            0x1D
#define SPORT4_DA_I_SPORT4_DB_O_ENCODING            0x1D
#define SPORT4_DB_I_SPORT4_DB_O_ENCODING            0x1D
#define SPORT5_DA_I_SPORT4_DB_O_ENCODING            0x1D
#define SPORT5_DB_I_SPORT4_DB_O_ENCODING            0x1D
#define IDP0_DAT_I_SPORT4_DB_O_ENCODING             0x1D
#define IDP1_DAT_I_SPORT4_DB_O_ENCODING             0x1D
#define IDP2_DAT_I_SPORT4_DB_O_ENCODING             0x1D
#define IDP3_DAT_I_SPORT4_DB_O_ENCODING             0x1D
#define IDP4_DAT_I_SPORT4_DB_O_ENCODING             0x1D
#define IDP5_DAT_I_SPORT4_DB_O_ENCODING             0x1D
#define IDP6_DAT_I_SPORT4_DB_O_ENCODING             0x1D
#define IDP7_DAT_I_SPORT4_DB_O_ENCODING             0x1D

#define SPORT0_DA_I_SPORT5_DA_O_ENCODING            0x1E
#define SPORT0_DB_I_SPORT5_DA_O_ENCODING            0x1E
#define SPORT1_DA_I_SPORT5_DA_O_ENCODING            0x1E
#define SPORT1_DB_I_SPORT5_DA_O_ENCODING            0x1E
#define SPORT2_DA_I_SPORT5_DA_O_ENCODING            0x1E
#define SPORT2_DB_I_SPORT5_DA_O_ENCODING            0x1E
#define SPORT3_DA_I_SPORT5_DA_O_ENCODING            0x1E
#define SPORT3_DB_I_SPORT5_DA_O_ENCODING            0x1E
#define SPORT4_DA_I_SPORT5_DA_O_ENCODING            0x1E
#define SPORT4_DB_I_SPORT5_DA_O_ENCODING            0x1E
#define SPORT5_DA_I_SPORT5_DA_O_ENCODING            0x1E
#define SPORT5_DB_I_SPORT5_DA_O_ENCODING            0x1E
#define IDP0_DAT_I_SPORT5_DA_O_ENCODING             0x1E
#define IDP1_DAT_I_SPORT5_DA_O_ENCODING             0x1E
#define IDP2_DAT_I_SPORT5_DA_O_ENCODING             0x1E
#define IDP3_DAT_I_SPORT5_DA_O_ENCODING             0x1E
#define IDP4_DAT_I_SPORT5_DA_O_ENCODING             0x1E
#define IDP5_DAT_I_SPORT5_DA_O_ENCODING             0x1E
#define IDP6_DAT_I_SPORT5_DA_O_ENCODING             0x1E
#define IDP7_DAT_I_SPORT5_DA_O_ENCODING             0x1E

#define SPORT0_DA_I_SPORT5_DB_O_ENCODING            0x1F
#define SPORT0_DB_I_SPORT5_DB_O_ENCODING            0x1F
#define SPORT1_DA_I_SPORT5_DB_O_ENCODING            0x1F
#define SPORT1_DB_I_SPORT5_DB_O_ENCODING            0x1F
#define SPORT2_DA_I_SPORT5_DB_O_ENCODING            0x1F
#define SPORT2_DB_I_SPORT5_DB_O_ENCODING            0x1F
#define SPORT3_DA_I_SPORT5_DB_O_ENCODING            0x1F
#define SPORT3_DB_I_SPORT5_DB_O_ENCODING            0x1F
#define SPORT4_DA_I_SPORT5_DB_O_ENCODING            0x1F
#define SPORT4_DB_I_SPORT5_DB_O_ENCODING            0x1F
#define SPORT5_DA_I_SPORT5_DB_O_ENCODING            0x1F
#define SPORT5_DB_I_SPORT5_DB_O_ENCODING            0x1F
#define IDP0_DAT_I_SPORT5_DB_O_ENCODING             0x1F
#define IDP1_DAT_I_SPORT5_DB_O_ENCODING             0x1F
#define IDP2_DAT_I_SPORT5_DB_O_ENCODING             0x1F
#define IDP3_DAT_I_SPORT5_DB_O_ENCODING             0x1F
#define IDP4_DAT_I_SPORT5_DB_O_ENCODING             0x1F
#define IDP5_DAT_I_SPORT5_DB_O_ENCODING             0x1F
#define IDP6_DAT_I_SPORT5_DB_O_ENCODING             0x1F
#define IDP7_DAT_I_SPORT5_DB_O_ENCODING             0x1F

#define SPORT0_DA_I_LOW_ENCODING            0x2A
#define SPORT0_DB_I_LOW_ENCODING            0x2A
#define SPORT1_DA_I_LOW_ENCODING            0x2A
#define SPORT1_DB_I_LOW_ENCODING            0x2A
#define SPORT2_DA_I_LOW_ENCODING            0x2A
#define SPORT2_DB_I_LOW_ENCODING            0x2A
#define SPORT3_DA_I_LOW_ENCODING            0x2A
#define SPORT3_DB_I_LOW_ENCODING            0x2A
#define SPORT4_DA_I_LOW_ENCODING            0x2A
#define SPORT4_DB_I_LOW_ENCODING            0x2A
#define SPORT5_DA_I_LOW_ENCODING            0x2A
#define SPORT5_DB_I_LOW_ENCODING            0x2A
#define IDP0_DAT_I_LOW_ENCODING             0x2A
#define IDP1_DAT_I_LOW_ENCODING             0x2A
#define IDP2_DAT_I_LOW_ENCODING             0x2A
#define IDP3_DAT_I_LOW_ENCODING             0x2A
#define IDP4_DAT_I_LOW_ENCODING             0x2A
#define IDP5_DAT_I_LOW_ENCODING             0x2A
#define IDP6_DAT_I_LOW_ENCODING             0x2A
#define IDP7_DAT_I_LOW_ENCODING             0x2A

#define SPORT0_DA_I_HIGH_ENCODING            0x2B
#define SPORT0_DB_I_HIGH_ENCODING            0x2B
#define SPORT1_DA_I_HIGH_ENCODING            0x2B
#define SPORT1_DB_I_HIGH_ENCODING            0x2B
#define SPORT2_DA_I_HIGH_ENCODING            0x2B
#define SPORT2_DB_I_HIGH_ENCODING            0x2B
#define SPORT3_DA_I_HIGH_ENCODING            0x2B
#define SPORT3_DB_I_HIGH_ENCODING            0x2B
#define SPORT4_DA_I_HIGH_ENCODING            0x2B
#define SPORT4_DB_I_HIGH_ENCODING            0x2B
#define SPORT5_DA_I_HIGH_ENCODING            0x2B
#define SPORT5_DB_I_HIGH_ENCODING            0x2B
#define IDP0_DAT_I_HIGH_ENCODING             0x2B
#define IDP1_DAT_I_HIGH_ENCODING             0x2B
#define IDP2_DAT_I_HIGH_ENCODING             0x2B
#define IDP3_DAT_I_HIGH_ENCODING             0x2B
#define IDP4_DAT_I_HIGH_ENCODING             0x2B
#define IDP5_DAT_I_HIGH_ENCODING             0x2B
#define IDP6_DAT_I_HIGH_ENCODING             0x2B
#define IDP7_DAT_I_HIGH_ENCODING             0x2B

//------------------------------------------------------------------------------
//  Group B: Register associations
//------------------------------------------------------------------------------

#define SPORT0_DA_I_DAI_PB01_O_REG       0x2440    /* SRU_DAT0 */
#define SPORT0_DB_I_DAI_PB01_O_REG       0x2440    /* SRU_DAT0 */
#define SPORT1_DA_I_DAI_PB01_O_REG       0x2440    /* SRU_DAT0 */
#define SPORT1_DB_I_DAI_PB01_O_REG       0x2440    /* SRU_DAT0 */
#define SPORT2_DA_I_DAI_PB01_O_REG       0x2440    /* SRU_DAT0 */
#define SPORT2_DB_I_DAI_PB01_O_REG       0x2441    /* SRU_DAT1 */
#define SPORT3_DA_I_DAI_PB01_O_REG       0x2441    /* SRU_DAT1 */
#define SPORT3_DB_I_DAI_PB01_O_REG       0x2441    /* SRU_DAT1 */
#define SPORT4_DA_I_DAI_PB01_O_REG       0x2441    /* SRU_DAT1 */
#define SPORT4_DB_I_DAI_PB01_O_REG       0x2441    /* SRU_DAT1 */
#define SPORT5_DA_I_DAI_PB01_O_REG       0x2442    /* SRU_DAT2 */
#define SPORT5_DB_I_DAI_PB01_O_REG       0x2442    /* SRU_DAT2 */
#define IDP0_DAT_I_DAI_PB01_O_REG        0x2444    /* SRU_DAT3 */
#define IDP1_DAT_I_DAI_PB01_O_REG        0x2444    /* SRU_DAT3 */
#define IDP2_DAT_I_DAI_PB01_O_REG        0x2444    /* SRU_DAT3 */
#define IDP3_DAT_I_DAI_PB01_O_REG        0x2444    /* SRU_DAT3 */
#define IDP4_DAT_I_DAI_PB01_O_REG        0x2445    /* SRU_DAT4 */
#define IDP5_DAT_I_DAI_PB01_O_REG        0x2445    /* SRU_DAT4 */
#define IDP6_DAT_I_DAI_PB01_O_REG        0x2445    /* SRU_DAT4 */
#define IDP7_DAT_I_DAI_PB01_O_REG        0x2445    /* SRU_DAT4 */

#define SPORT0_DA_I_DAI_PB02_O_REG       0x2440    /* SRU_DAT0 */
#define SPORT0_DB_I_DAI_PB02_O_REG       0x2440    /* SRU_DAT0 */
#define SPORT1_DA_I_DAI_PB02_O_REG       0x2440    /* SRU_DAT0 */
#define SPORT1_DB_I_DAI_PB02_O_REG       0x2440    /* SRU_DAT0 */
#define SPORT2_DA_I_DAI_PB02_O_REG       0x2440    /* SRU_DAT0 */
#define SPORT2_DB_I_DAI_PB02_O_REG       0x2441    /* SRU_DAT1 */
#define SPORT3_DA_I_DAI_PB02_O_REG       0x2441    /* SRU_DAT1 */
#define SPORT3_DB_I_DAI_PB02_O_REG       0x2441    /* SRU_DAT1 */
#define SPORT4_DA_I_DAI_PB02_O_REG       0x2441    /* SRU_DAT1 */
#define SPORT4_DB_I_DAI_PB02_O_REG       0x2441    /* SRU_DAT1 */
#define SPORT5_DA_I_DAI_PB02_O_REG       0x2442    /* SRU_DAT2 */
#define SPORT5_DB_I_DAI_PB02_O_REG       0x2442    /* SRU_DAT2 */
#define IDP0_DAT_I_DAI_PB02_O_REG        0x2444    /* SRU_DAT3 */
#define IDP1_DAT_I_DAI_PB02_O_REG        0x2444    /* SRU_DAT3 */
#define IDP2_DAT_I_DAI_PB02_O_REG        0x2444    /* SRU_DAT3 */
#define IDP3_DAT_I_DAI_PB02_O_REG        0x2444    /* SRU_DAT3 */
#define IDP4_DAT_I_DAI_PB02_O_REG        0x2445    /* SRU_DAT4 */
#define IDP5_DAT_I_DAI_PB02_O_REG        0x2445    /* SRU_DAT4 */
#define IDP6_DAT_I_DAI_PB02_O_REG        0x2445    /* SRU_DAT4 */
#define IDP7_DAT_I_DAI_PB02_O_REG        0x2445    /* SRU_DAT4 */

#define SPORT0_DA_I_DAI_PB03_O_REG       0x2440    /* SRU_DAT0 */
#define SPORT0_DB_I_DAI_PB03_O_REG       0x2440    /* SRU_DAT0 */
#define SPORT1_DA_I_DAI_PB03_O_REG       0x2440    /* SRU_DAT0 */
#define SPORT1_DB_I_DAI_PB03_O_REG       0x2440    /* SRU_DAT0 */
#define SPORT2_DA_I_DAI_PB03_O_REG       0x2440    /* SRU_DAT0 */
#define SPORT2_DB_I_DAI_PB03_O_REG       0x2441    /* SRU_DAT1 */
#define SPORT3_DA_I_DAI_PB03_O_REG       0x2441    /* SRU_DAT1 */
#define SPORT3_DB_I_DAI_PB03_O_REG       0x2441    /* SRU_DAT1 */
#define SPORT4_DA_I_DAI_PB03_O_REG       0x2441    /* SRU_DAT1 */
#define SPORT4_DB_I_DAI_PB03_O_REG       0x2441    /* SRU_DAT1 */
#define SPORT5_DA_I_DAI_PB03_O_REG       0x2442    /* SRU_DAT2 */
#define SPORT5_DB_I_DAI_PB03_O_REG       0x2442    /* SRU_DAT2 */
#define IDP0_DAT_I_DAI_PB03_O_REG        0x2444    /* SRU_DAT3 */
#define IDP1_DAT_I_DAI_PB03_O_REG        0x2444    /* SRU_DAT3 */
#define IDP2_DAT_I_DAI_PB03_O_REG        0x2444    /* SRU_DAT3 */
#define IDP3_DAT_I_DAI_PB03_O_REG        0x2444    /* SRU_DAT3 */
#define IDP4_DAT_I_DAI_PB03_O_REG        0x2445    /* SRU_DAT4 */
#define IDP5_DAT_I_DAI_PB03_O_REG        0x2445    /* SRU_DAT4 */
#define IDP6_DAT_I_DAI_PB03_O_REG        0x2445    /* SRU_DAT4 */
#define IDP7_DAT_I_DAI_PB03_O_REG        0x2445    /* SRU_DAT4 */

#define SPORT0_DA_I_DAI_PB04_O_REG       0x2440    /* SRU_DAT0 */
#define SPORT0_DB_I_DAI_PB04_O_REG       0x2440    /* SRU_DAT0 */
#define SPORT1_DA_I_DAI_PB04_O_REG       0x2440    /* SRU_DAT0 */
#define SPORT1_DB_I_DAI_PB04_O_REG       0x2440    /* SRU_DAT0 */
#define SPORT2_DA_I_DAI_PB04_O_REG       0x2440    /* SRU_DAT0 */
#define SPORT2_DB_I_DAI_PB04_O_REG       0x2441    /* SRU_DAT1 */
#define SPORT3_DA_I_DAI_PB04_O_REG       0x2441    /* SRU_DAT1 */
#define SPORT3_DB_I_DAI_PB04_O_REG       0x2441    /* SRU_DAT1 */
#define SPORT4_DA_I_DAI_PB04_O_REG       0x2441    /* SRU_DAT1 */
#define SPORT4_DB_I_DAI_PB04_O_REG       0x2441    /* SRU_DAT1 */
#define SPORT5_DA_I_DAI_PB04_O_REG       0x2442    /* SRU_DAT2 */
#define SPORT5_DB_I_DAI_PB04_O_REG       0x2442    /* SRU_DAT2 */
#define IDP0_DAT_I_DAI_PB04_O_REG        0x2444    /* SRU_DAT3 */
#define IDP1_DAT_I_DAI_PB04_O_REG        0x2444    /* SRU_DAT3 */
#define IDP2_DAT_I_DAI_PB04_O_REG        0x2444    /* SRU_DAT3 */
#define IDP3_DAT_I_DAI_PB04_O_REG        0x2444    /* SRU_DAT3 */
#define IDP4_DAT_I_DAI_PB04_O_REG        0x2445    /* SRU_DAT4 */
#define IDP5_DAT_I_DAI_PB04_O_REG        0x2445    /* SRU_DAT4 */
#define IDP6_DAT_I_DAI_PB04_O_REG        0x2445    /* SRU_DAT4 */
#define IDP7_DAT_I_DAI_PB04_O_REG        0x2445    /* SRU_DAT4 */

#define SPORT0_DA_I_DAI_PB05_O_REG       0x2440    /* SRU_DAT0 */
#define SPORT0_DB_I_DAI_PB05_O_REG       0x2440    /* SRU_DAT0 */
#define SPORT1_DA_I_DAI_PB05_O_REG       0x2440    /* SRU_DAT0 */
#define SPORT1_DB_I_DAI_PB05_O_REG       0x2440    /* SRU_DAT0 */
#define SPORT2_DA_I_DAI_PB05_O_REG       0x2440    /* SRU_DAT0 */
#define SPORT2_DB_I_DAI_PB05_O_REG       0x2441    /* SRU_DAT1 */
#define SPORT3_DA_I_DAI_PB05_O_REG       0x2441    /* SRU_DAT1 */
#define SPORT3_DB_I_DAI_PB05_O_REG       0x2441    /* SRU_DAT1 */
#define SPORT4_DA_I_DAI_PB05_O_REG       0x2441    /* SRU_DAT1 */
#define SPORT4_DB_I_DAI_PB05_O_REG       0x2441    /* SRU_DAT1 */
#define SPORT5_DA_I_DAI_PB05_O_REG       0x2442    /* SRU_DAT2 */
#define SPORT5_DB_I_DAI_PB05_O_REG       0x2442    /* SRU_DAT2 */
#define IDP0_DAT_I_DAI_PB05_O_REG        0x2444    /* SRU_DAT3 */
#define IDP1_DAT_I_DAI_PB05_O_REG        0x2444    /* SRU_DAT3 */
#define IDP2_DAT_I_DAI_PB05_O_REG        0x2444    /* SRU_DAT3 */
#define IDP3_DAT_I_DAI_PB05_O_REG        0x2444    /* SRU_DAT3 */
#define IDP4_DAT_I_DAI_PB05_O_REG        0x2445    /* SRU_DAT4 */
#define IDP5_DAT_I_DAI_PB05_O_REG        0x2445    /* SRU_DAT4 */
#define IDP6_DAT_I_DAI_PB05_O_REG        0x2445    /* SRU_DAT4 */
#define IDP7_DAT_I_DAI_PB05_O_REG        0x2445    /* SRU_DAT4 */

#define SPORT0_DA_I_DAI_PB06_O_REG       0x2440    /* SRU_DAT0 */
#define SPORT0_DB_I_DAI_PB06_O_REG       0x2440    /* SRU_DAT0 */
#define SPORT1_DA_I_DAI_PB06_O_REG       0x2440    /* SRU_DAT0 */
#define SPORT1_DB_I_DAI_PB06_O_REG       0x2440    /* SRU_DAT0 */
#define SPORT2_DA_I_DAI_PB06_O_REG       0x2440    /* SRU_DAT0 */
#define SPORT2_DB_I_DAI_PB06_O_REG       0x2441    /* SRU_DAT1 */
#define SPORT3_DA_I_DAI_PB06_O_REG       0x2441    /* SRU_DAT1 */
#define SPORT3_DB_I_DAI_PB06_O_REG       0x2441    /* SRU_DAT1 */
#define SPORT4_DA_I_DAI_PB06_O_REG       0x2441    /* SRU_DAT1 */
#define SPORT4_DB_I_DAI_PB06_O_REG       0x2441    /* SRU_DAT1 */
#define SPORT5_DA_I_DAI_PB06_O_REG       0x2442    /* SRU_DAT2 */
#define SPORT5_DB_I_DAI_PB06_O_REG       0x2442    /* SRU_DAT2 */
#define IDP0_DAT_I_DAI_PB06_O_REG        0x2444    /* SRU_DAT3 */
#define IDP1_DAT_I_DAI_PB06_O_REG        0x2444    /* SRU_DAT3 */
#define IDP2_DAT_I_DAI_PB06_O_REG        0x2444    /* SRU_DAT3 */
#define IDP3_DAT_I_DAI_PB06_O_REG        0x2444    /* SRU_DAT3 */
#define IDP4_DAT_I_DAI_PB06_O_REG        0x2445    /* SRU_DAT4 */
#define IDP5_DAT_I_DAI_PB06_O_REG        0x2445    /* SRU_DAT4 */
#define IDP6_DAT_I_DAI_PB06_O_REG        0x2445    /* SRU_DAT4 */
#define IDP7_DAT_I_DAI_PB06_O_REG        0x2445    /* SRU_DAT4 */

#define SPORT0_DA_I_DAI_PB07_O_REG       0x2440    /* SRU_DAT0 */
#define SPORT0_DB_I_DAI_PB07_O_REG       0x2440    /* SRU_DAT0 */
#define SPORT1_DA_I_DAI_PB07_O_REG       0x2440    /* SRU_DAT0 */
#define SPORT1_DB_I_DAI_PB07_O_REG       0x2440    /* SRU_DAT0 */
#define SPORT2_DA_I_DAI_PB07_O_REG       0x2440    /* SRU_DAT0 */
#define SPORT2_DB_I_DAI_PB07_O_REG       0x2441    /* SRU_DAT1 */
#define SPORT3_DA_I_DAI_PB07_O_REG       0x2441    /* SRU_DAT1 */
#define SPORT3_DB_I_DAI_PB07_O_REG       0x2441    /* SRU_DAT1 */
#define SPORT4_DA_I_DAI_PB07_O_REG       0x2441    /* SRU_DAT1 */
#define SPORT4_DB_I_DAI_PB07_O_REG       0x2441    /* SRU_DAT1 */
#define SPORT5_DA_I_DAI_PB07_O_REG       0x2442    /* SRU_DAT2 */
#define SPORT5_DB_I_DAI_PB07_O_REG       0x2442    /* SRU_DAT2 */
#define IDP0_DAT_I_DAI_PB07_O_REG        0x2444    /* SRU_DAT3 */
#define IDP1_DAT_I_DAI_PB07_O_REG        0x2444    /* SRU_DAT3 */
#define IDP2_DAT_I_DAI_PB07_O_REG        0x2444    /* SRU_DAT3 */
#define IDP3_DAT_I_DAI_PB07_O_REG        0x2444    /* SRU_DAT3 */
#define IDP4_DAT_I_DAI_PB07_O_REG        0x2445    /* SRU_DAT4 */
#define IDP5_DAT_I_DAI_PB07_O_REG        0x2445    /* SRU_DAT4 */
#define IDP6_DAT_I_DAI_PB07_O_REG        0x2445    /* SRU_DAT4 */
#define IDP7_DAT_I_DAI_PB07_O_REG        0x2445    /* SRU_DAT4 */

#define SPORT0_DA_I_DAI_PB08_O_REG       0x2440    /* SRU_DAT0 */
#define SPORT0_DB_I_DAI_PB08_O_REG       0x2440    /* SRU_DAT0 */
#define SPORT1_DA_I_DAI_PB08_O_REG       0x2440    /* SRU_DAT0 */
#define SPORT1_DB_I_DAI_PB08_O_REG       0x2440    /* SRU_DAT0 */
#define SPORT2_DA_I_DAI_PB08_O_REG       0x2440    /* SRU_DAT0 */
#define SPORT2_DB_I_DAI_PB08_O_REG       0x2441    /* SRU_DAT1 */
#define SPORT3_DA_I_DAI_PB08_O_REG       0x2441    /* SRU_DAT1 */
#define SPORT3_DB_I_DAI_PB08_O_REG       0x2441    /* SRU_DAT1 */
#define SPORT4_DA_I_DAI_PB08_O_REG       0x2441    /* SRU_DAT1 */
#define SPORT4_DB_I_DAI_PB08_O_REG       0x2441    /* SRU_DAT1 */
#define SPORT5_DA_I_DAI_PB08_O_REG       0x2442    /* SRU_DAT2 */
#define SPORT5_DB_I_DAI_PB08_O_REG       0x2442    /* SRU_DAT2 */
#define IDP0_DAT_I_DAI_PB08_O_REG        0x2444    /* SRU_DAT3 */
#define IDP1_DAT_I_DAI_PB08_O_REG        0x2444    /* SRU_DAT3 */
#define IDP2_DAT_I_DAI_PB08_O_REG        0x2444    /* SRU_DAT3 */
#define IDP3_DAT_I_DAI_PB08_O_REG        0x2444    /* SRU_DAT3 */
#define IDP4_DAT_I_DAI_PB08_O_REG        0x2445    /* SRU_DAT4 */
#define IDP5_DAT_I_DAI_PB08_O_REG        0x2445    /* SRU_DAT4 */
#define IDP6_DAT_I_DAI_PB08_O_REG        0x2445    /* SRU_DAT4 */
#define IDP7_DAT_I_DAI_PB08_O_REG        0x2445    /* SRU_DAT4 */

#define SPORT0_DA_I_DAI_PB09_O_REG       0x2440    /* SRU_DAT0 */
#define SPORT0_DB_I_DAI_PB09_O_REG       0x2440    /* SRU_DAT0 */
#define SPORT1_DA_I_DAI_PB09_O_REG       0x2440    /* SRU_DAT0 */
#define SPORT1_DB_I_DAI_PB09_O_REG       0x2440    /* SRU_DAT0 */
#define SPORT2_DA_I_DAI_PB09_O_REG       0x2440    /* SRU_DAT0 */
#define SPORT2_DB_I_DAI_PB09_O_REG       0x2441    /* SRU_DAT1 */
#define SPORT3_DA_I_DAI_PB09_O_REG       0x2441    /* SRU_DAT1 */
#define SPORT3_DB_I_DAI_PB09_O_REG       0x2441    /* SRU_DAT1 */
#define SPORT4_DA_I_DAI_PB09_O_REG       0x2441    /* SRU_DAT1 */
#define SPORT4_DB_I_DAI_PB09_O_REG       0x2441    /* SRU_DAT1 */
#define SPORT5_DA_I_DAI_PB09_O_REG       0x2442    /* SRU_DAT2 */
#define SPORT5_DB_I_DAI_PB09_O_REG       0x2442    /* SRU_DAT2 */
#define IDP0_DAT_I_DAI_PB09_O_REG        0x2444    /* SRU_DAT3 */
#define IDP1_DAT_I_DAI_PB09_O_REG        0x2444    /* SRU_DAT3 */
#define IDP2_DAT_I_DAI_PB09_O_REG        0x2444    /* SRU_DAT3 */
#define IDP3_DAT_I_DAI_PB09_O_REG        0x2444    /* SRU_DAT3 */
#define IDP4_DAT_I_DAI_PB09_O_REG        0x2445    /* SRU_DAT4 */
#define IDP5_DAT_I_DAI_PB09_O_REG        0x2445    /* SRU_DAT4 */
#define IDP6_DAT_I_DAI_PB09_O_REG        0x2445    /* SRU_DAT4 */
#define IDP7_DAT_I_DAI_PB09_O_REG        0x2445    /* SRU_DAT4 */

#define SPORT0_DA_I_DAI_PB10_O_REG       0x2440    /* SRU_DAT0 */
#define SPORT0_DB_I_DAI_PB10_O_REG       0x2440    /* SRU_DAT0 */
#define SPORT1_DA_I_DAI_PB10_O_REG       0x2440    /* SRU_DAT0 */
#define SPORT1_DB_I_DAI_PB10_O_REG       0x2440    /* SRU_DAT0 */
#define SPORT2_DA_I_DAI_PB10_O_REG       0x2440    /* SRU_DAT0 */
#define SPORT2_DB_I_DAI_PB10_O_REG       0x2441    /* SRU_DAT1 */
#define SPORT3_DA_I_DAI_PB10_O_REG       0x2441    /* SRU_DAT1 */
#define SPORT3_DB_I_DAI_PB10_O_REG       0x2441    /* SRU_DAT1 */
#define SPORT4_DA_I_DAI_PB10_O_REG       0x2441    /* SRU_DAT1 */
#define SPORT4_DB_I_DAI_PB10_O_REG       0x2441    /* SRU_DAT1 */
#define SPORT5_DA_I_DAI_PB10_O_REG       0x2442    /* SRU_DAT2 */
#define SPORT5_DB_I_DAI_PB10_O_REG       0x2442    /* SRU_DAT2 */
#define IDP0_DAT_I_DAI_PB10_O_REG        0x2444    /* SRU_DAT3 */
#define IDP1_DAT_I_DAI_PB10_O_REG        0x2444    /* SRU_DAT3 */
#define IDP2_DAT_I_DAI_PB10_O_REG        0x2444    /* SRU_DAT3 */
#define IDP3_DAT_I_DAI_PB10_O_REG        0x2444    /* SRU_DAT3 */
#define IDP4_DAT_I_DAI_PB10_O_REG        0x2445    /* SRU_DAT4 */
#define IDP5_DAT_I_DAI_PB10_O_REG        0x2445    /* SRU_DAT4 */
#define IDP6_DAT_I_DAI_PB10_O_REG        0x2445    /* SRU_DAT4 */
#define IDP7_DAT_I_DAI_PB10_O_REG        0x2445    /* SRU_DAT4 */

#define SPORT0_DA_I_DAI_PB11_O_REG       0x2440    /* SRU_DAT0 */
#define SPORT0_DB_I_DAI_PB11_O_REG       0x2440    /* SRU_DAT0 */
#define SPORT1_DA_I_DAI_PB11_O_REG       0x2440    /* SRU_DAT0 */
#define SPORT1_DB_I_DAI_PB11_O_REG       0x2440    /* SRU_DAT0 */
#define SPORT2_DA_I_DAI_PB11_O_REG       0x2440    /* SRU_DAT0 */
#define SPORT2_DB_I_DAI_PB11_O_REG       0x2441    /* SRU_DAT1 */
#define SPORT3_DA_I_DAI_PB11_O_REG       0x2441    /* SRU_DAT1 */
#define SPORT3_DB_I_DAI_PB11_O_REG       0x2441    /* SRU_DAT1 */
#define SPORT4_DA_I_DAI_PB11_O_REG       0x2441    /* SRU_DAT1 */
#define SPORT4_DB_I_DAI_PB11_O_REG       0x2441    /* SRU_DAT1 */
#define SPORT5_DA_I_DAI_PB11_O_REG       0x2442    /* SRU_DAT2 */
#define SPORT5_DB_I_DAI_PB11_O_REG       0x2442    /* SRU_DAT2 */
#define IDP0_DAT_I_DAI_PB11_O_REG        0x2444    /* SRU_DAT3 */
#define IDP1_DAT_I_DAI_PB11_O_REG        0x2444    /* SRU_DAT3 */
#define IDP2_DAT_I_DAI_PB11_O_REG        0x2444    /* SRU_DAT3 */
#define IDP3_DAT_I_DAI_PB11_O_REG        0x2444    /* SRU_DAT3 */
#define IDP4_DAT_I_DAI_PB11_O_REG        0x2445    /* SRU_DAT4 */
#define IDP5_DAT_I_DAI_PB11_O_REG        0x2445    /* SRU_DAT4 */
#define IDP6_DAT_I_DAI_PB11_O_REG        0x2445    /* SRU_DAT4 */
#define IDP7_DAT_I_DAI_PB11_O_REG        0x2445    /* SRU_DAT4 */

#define SPORT0_DA_I_DAI_PB12_O_REG       0x2440    /* SRU_DAT0 */
#define SPORT0_DB_I_DAI_PB12_O_REG       0x2440    /* SRU_DAT0 */
#define SPORT1_DA_I_DAI_PB12_O_REG       0x2440    /* SRU_DAT0 */
#define SPORT1_DB_I_DAI_PB12_O_REG       0x2440    /* SRU_DAT0 */
#define SPORT2_DA_I_DAI_PB12_O_REG       0x2440    /* SRU_DAT0 */
#define SPORT2_DB_I_DAI_PB12_O_REG       0x2441    /* SRU_DAT1 */
#define SPORT3_DA_I_DAI_PB12_O_REG       0x2441    /* SRU_DAT1 */
#define SPORT3_DB_I_DAI_PB12_O_REG       0x2441    /* SRU_DAT1 */
#define SPORT4_DA_I_DAI_PB12_O_REG       0x2441    /* SRU_DAT1 */
#define SPORT4_DB_I_DAI_PB12_O_REG       0x2441    /* SRU_DAT1 */
#define SPORT5_DA_I_DAI_PB12_O_REG       0x2442    /* SRU_DAT2 */
#define SPORT5_DB_I_DAI_PB12_O_REG       0x2442    /* SRU_DAT2 */
#define IDP0_DAT_I_DAI_PB12_O_REG        0x2444    /* SRU_DAT3 */
#define IDP1_DAT_I_DAI_PB12_O_REG        0x2444    /* SRU_DAT3 */
#define IDP2_DAT_I_DAI_PB12_O_REG        0x2444    /* SRU_DAT3 */
#define IDP3_DAT_I_DAI_PB12_O_REG        0x2444    /* SRU_DAT3 */
#define IDP4_DAT_I_DAI_PB12_O_REG        0x2445    /* SRU_DAT4 */
#define IDP5_DAT_I_DAI_PB12_O_REG        0x2445    /* SRU_DAT4 */
#define IDP6_DAT_I_DAI_PB12_O_REG        0x2445    /* SRU_DAT4 */
#define IDP7_DAT_I_DAI_PB12_O_REG        0x2445    /* SRU_DAT4 */

#define SPORT0_DA_I_DAI_PB13_O_REG       0x2440    /* SRU_DAT0 */
#define SPORT0_DB_I_DAI_PB13_O_REG       0x2440    /* SRU_DAT0 */
#define SPORT1_DA_I_DAI_PB13_O_REG       0x2440    /* SRU_DAT0 */
#define SPORT1_DB_I_DAI_PB13_O_REG       0x2440    /* SRU_DAT0 */
#define SPORT2_DA_I_DAI_PB13_O_REG       0x2440    /* SRU_DAT0 */
#define SPORT2_DB_I_DAI_PB13_O_REG       0x2441    /* SRU_DAT1 */
#define SPORT3_DA_I_DAI_PB13_O_REG       0x2441    /* SRU_DAT1 */
#define SPORT3_DB_I_DAI_PB13_O_REG       0x2441    /* SRU_DAT1 */
#define SPORT4_DA_I_DAI_PB13_O_REG       0x2441    /* SRU_DAT1 */
#define SPORT4_DB_I_DAI_PB13_O_REG       0x2441    /* SRU_DAT1 */
#define SPORT5_DA_I_DAI_PB13_O_REG       0x2442    /* SRU_DAT2 */
#define SPORT5_DB_I_DAI_PB13_O_REG       0x2442    /* SRU_DAT2 */
#define IDP0_DAT_I_DAI_PB13_O_REG        0x2444    /* SRU_DAT3 */
#define IDP1_DAT_I_DAI_PB13_O_REG        0x2444    /* SRU_DAT3 */
#define IDP2_DAT_I_DAI_PB13_O_REG        0x2444    /* SRU_DAT3 */
#define IDP3_DAT_I_DAI_PB13_O_REG        0x2444    /* SRU_DAT3 */
#define IDP4_DAT_I_DAI_PB13_O_REG        0x2445    /* SRU_DAT4 */
#define IDP5_DAT_I_DAI_PB13_O_REG        0x2445    /* SRU_DAT4 */
#define IDP6_DAT_I_DAI_PB13_O_REG        0x2445    /* SRU_DAT4 */
#define IDP7_DAT_I_DAI_PB13_O_REG        0x2445    /* SRU_DAT4 */

#define SPORT0_DA_I_DAI_PB14_O_REG       0x2440    /* SRU_DAT0 */
#define SPORT0_DB_I_DAI_PB14_O_REG       0x2440    /* SRU_DAT0 */
#define SPORT1_DA_I_DAI_PB14_O_REG       0x2440    /* SRU_DAT0 */
#define SPORT1_DB_I_DAI_PB14_O_REG       0x2440    /* SRU_DAT0 */
#define SPORT2_DA_I_DAI_PB14_O_REG       0x2440    /* SRU_DAT0 */
#define SPORT2_DB_I_DAI_PB14_O_REG       0x2441    /* SRU_DAT1 */
#define SPORT3_DA_I_DAI_PB14_O_REG       0x2441    /* SRU_DAT1 */
#define SPORT3_DB_I_DAI_PB14_O_REG       0x2441    /* SRU_DAT1 */
#define SPORT4_DA_I_DAI_PB14_O_REG       0x2441    /* SRU_DAT1 */
#define SPORT4_DB_I_DAI_PB14_O_REG       0x2441    /* SRU_DAT1 */
#define SPORT5_DA_I_DAI_PB14_O_REG       0x2442    /* SRU_DAT2 */
#define SPORT5_DB_I_DAI_PB14_O_REG       0x2442    /* SRU_DAT2 */
#define IDP0_DAT_I_DAI_PB14_O_REG        0x2444    /* SRU_DAT3 */
#define IDP1_DAT_I_DAI_PB14_O_REG        0x2444    /* SRU_DAT3 */
#define IDP2_DAT_I_DAI_PB14_O_REG        0x2444    /* SRU_DAT3 */
#define IDP3_DAT_I_DAI_PB14_O_REG        0x2444    /* SRU_DAT3 */
#define IDP4_DAT_I_DAI_PB14_O_REG        0x2445    /* SRU_DAT4 */
#define IDP5_DAT_I_DAI_PB14_O_REG        0x2445    /* SRU_DAT4 */
#define IDP6_DAT_I_DAI_PB14_O_REG        0x2445    /* SRU_DAT4 */
#define IDP7_DAT_I_DAI_PB14_O_REG        0x2445    /* SRU_DAT4 */

#define SPORT0_DA_I_DAI_PB15_O_REG       0x2440    /* SRU_DAT0 */
#define SPORT0_DB_I_DAI_PB15_O_REG       0x2440    /* SRU_DAT0 */
#define SPORT1_DA_I_DAI_PB15_O_REG       0x2440    /* SRU_DAT0 */
#define SPORT1_DB_I_DAI_PB15_O_REG       0x2440    /* SRU_DAT0 */
#define SPORT2_DA_I_DAI_PB15_O_REG       0x2440    /* SRU_DAT0 */
#define SPORT2_DB_I_DAI_PB15_O_REG       0x2441    /* SRU_DAT1 */
#define SPORT3_DA_I_DAI_PB15_O_REG       0x2441    /* SRU_DAT1 */
#define SPORT3_DB_I_DAI_PB15_O_REG       0x2441    /* SRU_DAT1 */
#define SPORT4_DA_I_DAI_PB15_O_REG       0x2441    /* SRU_DAT1 */
#define SPORT4_DB_I_DAI_PB15_O_REG       0x2441    /* SRU_DAT1 */
#define SPORT5_DA_I_DAI_PB15_O_REG       0x2442    /* SRU_DAT2 */
#define SPORT5_DB_I_DAI_PB15_O_REG       0x2442    /* SRU_DAT2 */
#define IDP0_DAT_I_DAI_PB15_O_REG        0x2444    /* SRU_DAT3 */
#define IDP1_DAT_I_DAI_PB15_O_REG        0x2444    /* SRU_DAT3 */
#define IDP2_DAT_I_DAI_PB15_O_REG        0x2444    /* SRU_DAT3 */
#define IDP3_DAT_I_DAI_PB15_O_REG        0x2444    /* SRU_DAT3 */
#define IDP4_DAT_I_DAI_PB15_O_REG        0x2445    /* SRU_DAT4 */
#define IDP5_DAT_I_DAI_PB15_O_REG        0x2445    /* SRU_DAT4 */
#define IDP6_DAT_I_DAI_PB15_O_REG        0x2445    /* SRU_DAT4 */
#define IDP7_DAT_I_DAI_PB15_O_REG        0x2445    /* SRU_DAT4 */

#define SPORT0_DA_I_DAI_PB16_O_REG       0x2440    /* SRU_DAT0 */
#define SPORT0_DB_I_DAI_PB16_O_REG       0x2440    /* SRU_DAT0 */
#define SPORT1_DA_I_DAI_PB16_O_REG       0x2440    /* SRU_DAT0 */
#define SPORT1_DB_I_DAI_PB16_O_REG       0x2440    /* SRU_DAT0 */
#define SPORT2_DA_I_DAI_PB16_O_REG       0x2440    /* SRU_DAT0 */
#define SPORT2_DB_I_DAI_PB16_O_REG       0x2441    /* SRU_DAT1 */
#define SPORT3_DA_I_DAI_PB16_O_REG       0x2441    /* SRU_DAT1 */
#define SPORT3_DB_I_DAI_PB16_O_REG       0x2441    /* SRU_DAT1 */
#define SPORT4_DA_I_DAI_PB16_O_REG       0x2441    /* SRU_DAT1 */
#define SPORT4_DB_I_DAI_PB16_O_REG       0x2441    /* SRU_DAT1 */
#define SPORT5_DA_I_DAI_PB16_O_REG       0x2442    /* SRU_DAT2 */
#define SPORT5_DB_I_DAI_PB16_O_REG       0x2442    /* SRU_DAT2 */
#define IDP0_DAT_I_DAI_PB16_O_REG        0x2444    /* SRU_DAT3 */
#define IDP1_DAT_I_DAI_PB16_O_REG        0x2444    /* SRU_DAT3 */
#define IDP2_DAT_I_DAI_PB16_O_REG        0x2444    /* SRU_DAT3 */
#define IDP3_DAT_I_DAI_PB16_O_REG        0x2444    /* SRU_DAT3 */
#define IDP4_DAT_I_DAI_PB16_O_REG        0x2445    /* SRU_DAT4 */
#define IDP5_DAT_I_DAI_PB16_O_REG        0x2445    /* SRU_DAT4 */
#define IDP6_DAT_I_DAI_PB16_O_REG        0x2445    /* SRU_DAT4 */
#define IDP7_DAT_I_DAI_PB16_O_REG        0x2445    /* SRU_DAT4 */

#define SPORT0_DA_I_DAI_PB17_O_REG       0x2440    /* SRU_DAT0 */
#define SPORT0_DB_I_DAI_PB17_O_REG       0x2440    /* SRU_DAT0 */
#define SPORT1_DA_I_DAI_PB17_O_REG       0x2440    /* SRU_DAT0 */
#define SPORT1_DB_I_DAI_PB17_O_REG       0x2440    /* SRU_DAT0 */
#define SPORT2_DA_I_DAI_PB17_O_REG       0x2440    /* SRU_DAT0 */
#define SPORT2_DB_I_DAI_PB17_O_REG       0x2441    /* SRU_DAT1 */
#define SPORT3_DA_I_DAI_PB17_O_REG       0x2441    /* SRU_DAT1 */
#define SPORT3_DB_I_DAI_PB17_O_REG       0x2441    /* SRU_DAT1 */
#define SPORT4_DA_I_DAI_PB17_O_REG       0x2441    /* SRU_DAT1 */
#define SPORT4_DB_I_DAI_PB17_O_REG       0x2441    /* SRU_DAT1 */
#define SPORT5_DA_I_DAI_PB17_O_REG       0x2442    /* SRU_DAT2 */
#define SPORT5_DB_I_DAI_PB17_O_REG       0x2442    /* SRU_DAT2 */
#define IDP0_DAT_I_DAI_PB17_O_REG        0x2444    /* SRU_DAT3 */
#define IDP1_DAT_I_DAI_PB17_O_REG        0x2444    /* SRU_DAT3 */
#define IDP2_DAT_I_DAI_PB17_O_REG        0x2444    /* SRU_DAT3 */
#define IDP3_DAT_I_DAI_PB17_O_REG        0x2444    /* SRU_DAT3 */
#define IDP4_DAT_I_DAI_PB17_O_REG        0x2445    /* SRU_DAT4 */
#define IDP5_DAT_I_DAI_PB17_O_REG        0x2445    /* SRU_DAT4 */
#define IDP6_DAT_I_DAI_PB17_O_REG        0x2445    /* SRU_DAT4 */
#define IDP7_DAT_I_DAI_PB17_O_REG        0x2445    /* SRU_DAT4 */

#define SPORT0_DA_I_DAI_PB18_O_REG       0x2440    /* SRU_DAT0 */
#define SPORT0_DB_I_DAI_PB18_O_REG       0x2440    /* SRU_DAT0 */
#define SPORT1_DA_I_DAI_PB18_O_REG       0x2440    /* SRU_DAT0 */
#define SPORT1_DB_I_DAI_PB18_O_REG       0x2440    /* SRU_DAT0 */
#define SPORT2_DA_I_DAI_PB18_O_REG       0x2440    /* SRU_DAT0 */
#define SPORT2_DB_I_DAI_PB18_O_REG       0x2441    /* SRU_DAT1 */
#define SPORT3_DA_I_DAI_PB18_O_REG       0x2441    /* SRU_DAT1 */
#define SPORT3_DB_I_DAI_PB18_O_REG       0x2441    /* SRU_DAT1 */
#define SPORT4_DA_I_DAI_PB18_O_REG       0x2441    /* SRU_DAT1 */
#define SPORT4_DB_I_DAI_PB18_O_REG       0x2441    /* SRU_DAT1 */
#define SPORT5_DA_I_DAI_PB18_O_REG       0x2442    /* SRU_DAT2 */
#define SPORT5_DB_I_DAI_PB18_O_REG       0x2442    /* SRU_DAT2 */
#define IDP0_DAT_I_DAI_PB18_O_REG        0x2444    /* SRU_DAT3 */
#define IDP1_DAT_I_DAI_PB18_O_REG        0x2444    /* SRU_DAT3 */
#define IDP2_DAT_I_DAI_PB18_O_REG        0x2444    /* SRU_DAT3 */
#define IDP3_DAT_I_DAI_PB18_O_REG        0x2444    /* SRU_DAT3 */
#define IDP4_DAT_I_DAI_PB18_O_REG        0x2445    /* SRU_DAT4 */
#define IDP5_DAT_I_DAI_PB18_O_REG        0x2445    /* SRU_DAT4 */
#define IDP6_DAT_I_DAI_PB18_O_REG        0x2445    /* SRU_DAT4 */
#define IDP7_DAT_I_DAI_PB18_O_REG        0x2445    /* SRU_DAT4 */

#define SPORT0_DA_I_DAI_PB19_O_REG       0x2440    /* SRU_DAT0 */
#define SPORT0_DB_I_DAI_PB19_O_REG       0x2440    /* SRU_DAT0 */
#define SPORT1_DA_I_DAI_PB19_O_REG       0x2440    /* SRU_DAT0 */
#define SPORT1_DB_I_DAI_PB19_O_REG       0x2440    /* SRU_DAT0 */
#define SPORT2_DA_I_DAI_PB19_O_REG       0x2440    /* SRU_DAT0 */
#define SPORT2_DB_I_DAI_PB19_O_REG       0x2441    /* SRU_DAT1 */
#define SPORT3_DA_I_DAI_PB19_O_REG       0x2441    /* SRU_DAT1 */
#define SPORT3_DB_I_DAI_PB19_O_REG       0x2441    /* SRU_DAT1 */
#define SPORT4_DA_I_DAI_PB19_O_REG       0x2441    /* SRU_DAT1 */
#define SPORT4_DB_I_DAI_PB19_O_REG       0x2441    /* SRU_DAT1 */
#define SPORT5_DA_I_DAI_PB19_O_REG       0x2442    /* SRU_DAT2 */
#define SPORT5_DB_I_DAI_PB19_O_REG       0x2442    /* SRU_DAT2 */
#define IDP0_DAT_I_DAI_PB19_O_REG        0x2444    /* SRU_DAT3 */
#define IDP1_DAT_I_DAI_PB19_O_REG        0x2444    /* SRU_DAT3 */
#define IDP2_DAT_I_DAI_PB19_O_REG        0x2444    /* SRU_DAT3 */
#define IDP3_DAT_I_DAI_PB19_O_REG        0x2444    /* SRU_DAT3 */
#define IDP4_DAT_I_DAI_PB19_O_REG        0x2445    /* SRU_DAT4 */
#define IDP5_DAT_I_DAI_PB19_O_REG        0x2445    /* SRU_DAT4 */
#define IDP6_DAT_I_DAI_PB19_O_REG        0x2445    /* SRU_DAT4 */
#define IDP7_DAT_I_DAI_PB19_O_REG        0x2445    /* SRU_DAT4 */

#define SPORT0_DA_I_DAI_PB20_O_REG       0x2440    /* SRU_DAT0 */
#define SPORT0_DB_I_DAI_PB20_O_REG       0x2440    /* SRU_DAT0 */
#define SPORT1_DA_I_DAI_PB20_O_REG       0x2440    /* SRU_DAT0 */
#define SPORT1_DB_I_DAI_PB20_O_REG       0x2440    /* SRU_DAT0 */
#define SPORT2_DA_I_DAI_PB20_O_REG       0x2440    /* SRU_DAT0 */
#define SPORT2_DB_I_DAI_PB20_O_REG       0x2441    /* SRU_DAT1 */
#define SPORT3_DA_I_DAI_PB20_O_REG       0x2441    /* SRU_DAT1 */
#define SPORT3_DB_I_DAI_PB20_O_REG       0x2441    /* SRU_DAT1 */
#define SPORT4_DA_I_DAI_PB20_O_REG       0x2441    /* SRU_DAT1 */
#define SPORT4_DB_I_DAI_PB20_O_REG       0x2441    /* SRU_DAT1 */
#define SPORT5_DA_I_DAI_PB20_O_REG       0x2442    /* SRU_DAT2 */
#define SPORT5_DB_I_DAI_PB20_O_REG       0x2442    /* SRU_DAT2 */
#define IDP0_DAT_I_DAI_PB20_O_REG        0x2444    /* SRU_DAT3 */
#define IDP1_DAT_I_DAI_PB20_O_REG        0x2444    /* SRU_DAT3 */
#define IDP2_DAT_I_DAI_PB20_O_REG        0x2444    /* SRU_DAT3 */
#define IDP3_DAT_I_DAI_PB20_O_REG        0x2444    /* SRU_DAT3 */
#define IDP4_DAT_I_DAI_PB20_O_REG        0x2445    /* SRU_DAT4 */
#define IDP5_DAT_I_DAI_PB20_O_REG        0x2445    /* SRU_DAT4 */
#define IDP6_DAT_I_DAI_PB20_O_REG        0x2445    /* SRU_DAT4 */
#define IDP7_DAT_I_DAI_PB20_O_REG        0x2445    /* SRU_DAT4 */

#define SPORT0_DA_I_SPORT0_DA_O_REG      0x2440    /* SRU_DAT0 */
#define SPORT0_DB_I_SPORT0_DA_O_REG      0x2440    /* SRU_DAT0 */
#define SPORT1_DA_I_SPORT0_DA_O_REG      0x2440    /* SRU_DAT0 */
#define SPORT1_DB_I_SPORT0_DA_O_REG      0x2440    /* SRU_DAT0 */
#define SPORT2_DA_I_SPORT0_DA_O_REG      0x2440    /* SRU_DAT0 */
#define SPORT2_DB_I_SPORT0_DA_O_REG      0x2441    /* SRU_DAT1 */
#define SPORT3_DA_I_SPORT0_DA_O_REG      0x2441    /* SRU_DAT1 */
#define SPORT3_DB_I_SPORT0_DA_O_REG      0x2441    /* SRU_DAT1 */
#define SPORT4_DA_I_SPORT0_DA_O_REG      0x2441    /* SRU_DAT1 */
#define SPORT4_DB_I_SPORT0_DA_O_REG      0x2441    /* SRU_DAT1 */
#define SPORT5_DA_I_SPORT0_DA_O_REG      0x2442    /* SRU_DAT2 */
#define SPORT5_DB_I_SPORT0_DA_O_REG      0x2442    /* SRU_DAT2 */
#define IDP0_DAT_I_SPORT0_DA_O_REG       0x2444    /* SRU_DAT3 */
#define IDP1_DAT_I_SPORT0_DA_O_REG       0x2444    /* SRU_DAT3 */
#define IDP2_DAT_I_SPORT0_DA_O_REG       0x2444    /* SRU_DAT3 */
#define IDP3_DAT_I_SPORT0_DA_O_REG       0x2444    /* SRU_DAT3 */
#define IDP4_DAT_I_SPORT0_DA_O_REG       0x2445    /* SRU_DAT4 */
#define IDP5_DAT_I_SPORT0_DA_O_REG       0x2445    /* SRU_DAT4 */
#define IDP6_DAT_I_SPORT0_DA_O_REG       0x2445    /* SRU_DAT4 */
#define IDP7_DAT_I_SPORT0_DA_O_REG       0x2445    /* SRU_DAT4 */

#define SPORT0_DA_I_SPORT0_DB_O_REG      0x2440    /* SRU_DAT0 */
#define SPORT0_DB_I_SPORT0_DB_O_REG      0x2440    /* SRU_DAT0 */
#define SPORT1_DA_I_SPORT0_DB_O_REG      0x2440    /* SRU_DAT0 */
#define SPORT1_DB_I_SPORT0_DB_O_REG      0x2440    /* SRU_DAT0 */
#define SPORT2_DA_I_SPORT0_DB_O_REG      0x2440    /* SRU_DAT0 */
#define SPORT2_DB_I_SPORT0_DB_O_REG      0x2441    /* SRU_DAT1 */
#define SPORT3_DA_I_SPORT0_DB_O_REG      0x2441    /* SRU_DAT1 */
#define SPORT3_DB_I_SPORT0_DB_O_REG      0x2441    /* SRU_DAT1 */
#define SPORT4_DA_I_SPORT0_DB_O_REG      0x2441    /* SRU_DAT1 */
#define SPORT4_DB_I_SPORT0_DB_O_REG      0x2441    /* SRU_DAT1 */
#define SPORT5_DA_I_SPORT0_DB_O_REG      0x2442    /* SRU_DAT2 */
#define SPORT5_DB_I_SPORT0_DB_O_REG      0x2442    /* SRU_DAT2 */
#define IDP0_DAT_I_SPORT0_DB_O_REG       0x2444    /* SRU_DAT3 */
#define IDP1_DAT_I_SPORT0_DB_O_REG       0x2444    /* SRU_DAT3 */
#define IDP2_DAT_I_SPORT0_DB_O_REG       0x2444    /* SRU_DAT3 */
#define IDP3_DAT_I_SPORT0_DB_O_REG       0x2444    /* SRU_DAT3 */
#define IDP4_DAT_I_SPORT0_DB_O_REG       0x2445    /* SRU_DAT4 */
#define IDP5_DAT_I_SPORT0_DB_O_REG       0x2445    /* SRU_DAT4 */
#define IDP6_DAT_I_SPORT0_DB_O_REG       0x2445    /* SRU_DAT4 */
#define IDP7_DAT_I_SPORT0_DB_O_REG       0x2445    /* SRU_DAT4 */

#define SPORT0_DA_I_SPORT1_DA_O_REG      0x2440    /* SRU_DAT0 */
#define SPORT0_DB_I_SPORT1_DA_O_REG      0x2440    /* SRU_DAT0 */
#define SPORT1_DA_I_SPORT1_DA_O_REG      0x2440    /* SRU_DAT0 */
#define SPORT1_DB_I_SPORT1_DA_O_REG      0x2440    /* SRU_DAT0 */
#define SPORT2_DA_I_SPORT1_DA_O_REG      0x2440    /* SRU_DAT0 */
#define SPORT2_DB_I_SPORT1_DA_O_REG      0x2441    /* SRU_DAT1 */
#define SPORT3_DA_I_SPORT1_DA_O_REG      0x2441    /* SRU_DAT1 */
#define SPORT3_DB_I_SPORT1_DA_O_REG      0x2441    /* SRU_DAT1 */
#define SPORT4_DA_I_SPORT1_DA_O_REG      0x2441    /* SRU_DAT1 */
#define SPORT4_DB_I_SPORT1_DA_O_REG      0x2441    /* SRU_DAT1 */
#define SPORT5_DA_I_SPORT1_DA_O_REG      0x2442    /* SRU_DAT2 */
#define SPORT5_DB_I_SPORT1_DA_O_REG      0x2442    /* SRU_DAT2 */
#define IDP0_DAT_I_SPORT1_DA_O_REG       0x2444    /* SRU_DAT3 */
#define IDP1_DAT_I_SPORT1_DA_O_REG       0x2444    /* SRU_DAT3 */
#define IDP2_DAT_I_SPORT1_DA_O_REG       0x2444    /* SRU_DAT3 */
#define IDP3_DAT_I_SPORT1_DA_O_REG       0x2444    /* SRU_DAT3 */
#define IDP4_DAT_I_SPORT1_DA_O_REG       0x2445    /* SRU_DAT4 */
#define IDP5_DAT_I_SPORT1_DA_O_REG       0x2445    /* SRU_DAT4 */
#define IDP6_DAT_I_SPORT1_DA_O_REG       0x2445    /* SRU_DAT4 */
#define IDP7_DAT_I_SPORT1_DA_O_REG       0x2445    /* SRU_DAT4 */

#define SPORT0_DA_I_SPORT1_DB_O_REG      0x2440    /* SRU_DAT0 */
#define SPORT0_DB_I_SPORT1_DB_O_REG      0x2440    /* SRU_DAT0 */
#define SPORT1_DA_I_SPORT1_DB_O_REG      0x2440    /* SRU_DAT0 */
#define SPORT1_DB_I_SPORT1_DB_O_REG      0x2440    /* SRU_DAT0 */
#define SPORT2_DA_I_SPORT1_DB_O_REG      0x2440    /* SRU_DAT0 */
#define SPORT2_DB_I_SPORT1_DB_O_REG      0x2441    /* SRU_DAT1 */
#define SPORT3_DA_I_SPORT1_DB_O_REG      0x2441    /* SRU_DAT1 */
#define SPORT3_DB_I_SPORT1_DB_O_REG      0x2441    /* SRU_DAT1 */
#define SPORT4_DA_I_SPORT1_DB_O_REG      0x2441    /* SRU_DAT1 */
#define SPORT4_DB_I_SPORT1_DB_O_REG      0x2441    /* SRU_DAT1 */
#define SPORT5_DA_I_SPORT1_DB_O_REG      0x2442    /* SRU_DAT2 */
#define SPORT5_DB_I_SPORT1_DB_O_REG      0x2442    /* SRU_DAT2 */
#define IDP0_DAT_I_SPORT1_DB_O_REG       0x2444    /* SRU_DAT3 */
#define IDP1_DAT_I_SPORT1_DB_O_REG       0x2444    /* SRU_DAT3 */
#define IDP2_DAT_I_SPORT1_DB_O_REG       0x2444    /* SRU_DAT3 */
#define IDP3_DAT_I_SPORT1_DB_O_REG       0x2444    /* SRU_DAT3 */
#define IDP4_DAT_I_SPORT1_DB_O_REG       0x2445    /* SRU_DAT4 */
#define IDP5_DAT_I_SPORT1_DB_O_REG       0x2445    /* SRU_DAT4 */
#define IDP6_DAT_I_SPORT1_DB_O_REG       0x2445    /* SRU_DAT4 */
#define IDP7_DAT_I_SPORT1_DB_O_REG       0x2445    /* SRU_DAT4 */

#define SPORT0_DA_I_SPORT2_DA_O_REG      0x2440    /* SRU_DAT0 */
#define SPORT0_DB_I_SPORT2_DA_O_REG      0x2440    /* SRU_DAT0 */
#define SPORT1_DA_I_SPORT2_DA_O_REG      0x2440    /* SRU_DAT0 */
#define SPORT1_DB_I_SPORT2_DA_O_REG      0x2440    /* SRU_DAT0 */
#define SPORT2_DA_I_SPORT2_DA_O_REG      0x2440    /* SRU_DAT0 */
#define SPORT2_DB_I_SPORT2_DA_O_REG      0x2441    /* SRU_DAT1 */
#define SPORT3_DA_I_SPORT2_DA_O_REG      0x2441    /* SRU_DAT1 */
#define SPORT3_DB_I_SPORT2_DA_O_REG      0x2441    /* SRU_DAT1 */
#define SPORT4_DA_I_SPORT2_DA_O_REG      0x2441    /* SRU_DAT1 */
#define SPORT4_DB_I_SPORT2_DA_O_REG      0x2441    /* SRU_DAT1 */
#define SPORT5_DA_I_SPORT2_DA_O_REG      0x2442    /* SRU_DAT2 */
#define SPORT5_DB_I_SPORT2_DA_O_REG      0x2442    /* SRU_DAT2 */
#define IDP0_DAT_I_SPORT2_DA_O_REG       0x2444    /* SRU_DAT3 */
#define IDP1_DAT_I_SPORT2_DA_O_REG       0x2444    /* SRU_DAT3 */
#define IDP2_DAT_I_SPORT2_DA_O_REG       0x2444    /* SRU_DAT3 */
#define IDP3_DAT_I_SPORT2_DA_O_REG       0x2444    /* SRU_DAT3 */
#define IDP4_DAT_I_SPORT2_DA_O_REG        0x2445    /* SRU_DAT4 */
#define IDP5_DAT_I_SPORT2_DA_O_REG       0x2445    /* SRU_DAT4 */
#define IDP6_DAT_I_SPORT2_DA_O_REG       0x2445    /* SRU_DAT4 */
#define IDP7_DAT_I_SPORT2_DA_O_REG       0x2445    /* SRU_DAT4 */

#define SPORT0_DA_I_SPORT2_DB_O_REG      0x2440    /* SRU_DAT0 */
#define SPORT0_DB_I_SPORT2_DB_O_REG      0x2440    /* SRU_DAT0 */
#define SPORT1_DA_I_SPORT2_DB_O_REG      0x2440    /* SRU_DAT0 */
#define SPORT1_DB_I_SPORT2_DB_O_REG      0x2440    /* SRU_DAT0 */
#define SPORT2_DA_I_SPORT2_DB_O_REG      0x2440    /* SRU_DAT0 */
#define SPORT2_DB_I_SPORT2_DB_O_REG      0x2441    /* SRU_DAT1 */
#define SPORT3_DA_I_SPORT2_DB_O_REG      0x2441    /* SRU_DAT1 */
#define SPORT3_DB_I_SPORT2_DB_O_REG      0x2441    /* SRU_DAT1 */
#define SPORT4_DA_I_SPORT2_DB_O_REG      0x2441    /* SRU_DAT1 */
#define SPORT4_DB_I_SPORT2_DB_O_REG      0x2441    /* SRU_DAT1 */
#define SPORT5_DA_I_SPORT2_DB_O_REG      0x2442    /* SRU_DAT2 */
#define SPORT5_DB_I_SPORT2_DB_O_REG      0x2442    /* SRU_DAT2 */
#define IDP0_DAT_I_SPORT2_DB_O_REG       0x2444    /* SRU_DAT3 */
#define IDP1_DAT_I_SPORT2_DB_O_REG       0x2444    /* SRU_DAT3 */
#define IDP2_DAT_I_SPORT2_DB_O_REG       0x2444    /* SRU_DAT3 */
#define IDP3_DAT_I_SPORT2_DB_O_REG       0x2444    /* SRU_DAT3 */
#define IDP4_DAT_I_SPORT2_DB_O_REG        0x2445    /* SRU_DAT4 */
#define IDP5_DAT_I_SPORT2_DB_O_REG        0x2445    /* SRU_DAT4 */
#define IDP6_DAT_I_SPORT2_DB_O_REG        0x2445    /* SRU_DAT4 */
#define IDP7_DAT_I_SPORT2_DB_O_REG        0x2445    /* SRU_DAT4 */

#define SPORT0_DA_I_SPORT3_DA_O_REG      0x2440    /* SRU_DAT0 */
#define SPORT0_DB_I_SPORT3_DA_O_REG      0x2440    /* SRU_DAT0 */
#define SPORT1_DA_I_SPORT3_DA_O_REG      0x2440    /* SRU_DAT0 */
#define SPORT1_DB_I_SPORT3_DA_O_REG      0x2440    /* SRU_DAT0 */
#define SPORT2_DA_I_SPORT3_DA_O_REG      0x2440    /* SRU_DAT0 */
#define SPORT2_DB_I_SPORT3_DA_O_REG      0x2441    /* SRU_DAT1 */
#define SPORT3_DA_I_SPORT3_DA_O_REG      0x2441    /* SRU_DAT1 */
#define SPORT3_DB_I_SPORT3_DA_O_REG      0x2441    /* SRU_DAT1 */
#define SPORT4_DA_I_SPORT3_DA_O_REG      0x2441    /* SRU_DAT1 */
#define SPORT4_DB_I_SPORT3_DA_O_REG      0x2441    /* SRU_DAT1 */
#define SPORT5_DA_I_SPORT3_DA_O_REG      0x2442    /* SRU_DAT2 */
#define SPORT5_DB_I_SPORT3_DA_O_REG      0x2442    /* SRU_DAT2 */
#define IDP0_DAT_I_SPORT3_DA_O_REG       0x2444    /* SRU_DAT3 */
#define IDP1_DAT_I_SPORT3_DA_O_REG       0x2444    /* SRU_DAT3 */
#define IDP2_DAT_I_SPORT3_DA_O_REG       0x2444    /* SRU_DAT3 */
#define IDP3_DAT_I_SPORT3_DA_O_REG       0x2444    /* SRU_DAT3 */
#define IDP4_DAT_I_SPORT3_DA_O_REG        0x2445    /* SRU_DAT4 */
#define IDP5_DAT_I_SPORT3_DA_O_REG        0x2445    /* SRU_DAT4 */
#define IDP6_DAT_I_SPORT3_DA_O_REG        0x2445    /* SRU_DAT4 */
#define IDP7_DAT_I_SPORT3_DA_O_REG        0x2445    /* SRU_DAT4 */

#define SPORT0_DA_I_SPORT3_DB_O_REG      0x2440    /* SRU_DAT0 */
#define SPORT0_DB_I_SPORT3_DB_O_REG      0x2440    /* SRU_DAT0 */
#define SPORT1_DA_I_SPORT3_DB_O_REG      0x2440    /* SRU_DAT0 */
#define SPORT1_DB_I_SPORT3_DB_O_REG      0x2440    /* SRU_DAT0 */
#define SPORT2_DA_I_SPORT3_DB_O_REG      0x2440    /* SRU_DAT0 */
#define SPORT2_DB_I_SPORT3_DB_O_REG      0x2441    /* SRU_DAT1 */
#define SPORT3_DA_I_SPORT3_DB_O_REG      0x2441    /* SRU_DAT1 */
#define SPORT3_DB_I_SPORT3_DB_O_REG      0x2441    /* SRU_DAT1 */
#define SPORT4_DA_I_SPORT3_DB_O_REG      0x2441    /* SRU_DAT1 */
#define SPORT4_DB_I_SPORT3_DB_O_REG      0x2441    /* SRU_DAT1 */
#define SPORT5_DA_I_SPORT3_DB_O_REG      0x2442    /* SRU_DAT2 */
#define SPORT5_DB_I_SPORT3_DB_O_REG      0x2442    /* SRU_DAT2 */
#define IDP0_DAT_I_SPORT3_DB_O_REG       0x2444    /* SRU_DAT3 */
#define IDP1_DAT_I_SPORT3_DB_O_REG       0x2444    /* SRU_DAT3 */
#define IDP2_DAT_I_SPORT3_DB_O_REG       0x2444    /* SRU_DAT3 */
#define IDP3_DAT_I_SPORT3_DB_O_REG       0x2444    /* SRU_DAT3 */
#define IDP4_DAT_I_SPORT3_DB_O_REG        0x2445    /* SRU_DAT4 */
#define IDP5_DAT_I_SPORT3_DB_O_REG        0x2445    /* SRU_DAT4 */
#define IDP6_DAT_I_SPORT3_DB_O_REG        0x2445    /* SRU_DAT4 */
#define IDP7_DAT_I_SPORT3_DB_O_REG        0x2445    /* SRU_DAT4 */

#define SPORT0_DA_I_SPORT4_DA_O_REG      0x2440    /* SRU_DAT0 */
#define SPORT0_DB_I_SPORT4_DA_O_REG      0x2440    /* SRU_DAT0 */
#define SPORT1_DA_I_SPORT4_DA_O_REG      0x2440    /* SRU_DAT0 */
#define SPORT1_DB_I_SPORT4_DA_O_REG      0x2440    /* SRU_DAT0 */
#define SPORT2_DA_I_SPORT4_DA_O_REG      0x2440    /* SRU_DAT0 */
#define SPORT2_DB_I_SPORT4_DA_O_REG      0x2441    /* SRU_DAT1 */
#define SPORT3_DA_I_SPORT4_DA_O_REG      0x2441    /* SRU_DAT1 */
#define SPORT3_DB_I_SPORT4_DA_O_REG      0x2441    /* SRU_DAT1 */
#define SPORT4_DA_I_SPORT4_DA_O_REG      0x2441    /* SRU_DAT1 */
#define SPORT4_DB_I_SPORT4_DA_O_REG      0x2441    /* SRU_DAT1 */
#define SPORT5_DA_I_SPORT4_DA_O_REG      0x2442    /* SRU_DAT2 */
#define SPORT5_DB_I_SPORT4_DA_O_REG      0x2442    /* SRU_DAT2 */
#define IDP0_DAT_I_SPORT4_DA_O_REG       0x2444    /* SRU_DAT3 */
#define IDP1_DAT_I_SPORT4_DA_O_REG       0x2444    /* SRU_DAT3 */
#define IDP2_DAT_I_SPORT4_DA_O_REG       0x2444    /* SRU_DAT3 */
#define IDP3_DAT_I_SPORT4_DA_O_REG       0x2444    /* SRU_DAT3 */
#define IDP4_DAT_I_SPORT4_DA_O_REG        0x2445    /* SRU_DAT4 */
#define IDP5_DAT_I_SPORT4_DA_O_REG        0x2445    /* SRU_DAT4 */
#define IDP6_DAT_I_SPORT4_DA_O_REG        0x2445    /* SRU_DAT4 */
#define IDP7_DAT_I_SPORT4_DA_O_REG        0x2445    /* SRU_DAT4 */

#define SPORT0_DA_I_SPORT4_DB_O_REG      0x2440    /* SRU_DAT0 */
#define SPORT0_DB_I_SPORT4_DB_O_REG      0x2440    /* SRU_DAT0 */
#define SPORT1_DA_I_SPORT4_DB_O_REG      0x2440    /* SRU_DAT0 */
#define SPORT1_DB_I_SPORT4_DB_O_REG      0x2440    /* SRU_DAT0 */
#define SPORT2_DA_I_SPORT4_DB_O_REG      0x2440    /* SRU_DAT0 */
#define SPORT2_DB_I_SPORT4_DB_O_REG      0x2441    /* SRU_DAT1 */
#define SPORT3_DA_I_SPORT4_DB_O_REG      0x2441    /* SRU_DAT1 */
#define SPORT3_DB_I_SPORT4_DB_O_REG      0x2441    /* SRU_DAT1 */
#define SPORT4_DA_I_SPORT4_DB_O_REG      0x2441    /* SRU_DAT1 */
#define SPORT4_DB_I_SPORT4_DB_O_REG      0x2441    /* SRU_DAT1 */
#define SPORT5_DA_I_SPORT4_DB_O_REG      0x2442    /* SRU_DAT2 */
#define SPORT5_DB_I_SPORT4_DB_O_REG      0x2442    /* SRU_DAT2 */
#define IDP0_DAT_I_SPORT4_DB_O_REG       0x2444    /* SRU_DAT3 */
#define IDP1_DAT_I_SPORT4_DB_O_REG       0x2444    /* SRU_DAT3 */
#define IDP2_DAT_I_SPORT4_DB_O_REG       0x2444    /* SRU_DAT3 */
#define IDP3_DAT_I_SPORT4_DB_O_REG       0x2444    /* SRU_DAT3 */
#define IDP4_DAT_I_SPORT4_DB_O_REG        0x2445    /* SRU_DAT4 */
#define IDP5_DAT_I_SPORT4_DB_O_REG        0x2445    /* SRU_DAT4 */
#define IDP6_DAT_I_SPORT4_DB_O_REG        0x2445    /* SRU_DAT4 */
#define IDP7_DAT_I_SPORT4_DB_O_REG        0x2445    /* SRU_DAT4 */

#define SPORT0_DA_I_SPORT5_DA_O_REG      0x2440    /* SRU_DAT0 */
#define SPORT0_DB_I_SPORT5_DA_O_REG      0x2440    /* SRU_DAT0 */
#define SPORT1_DA_I_SPORT5_DA_O_REG      0x2440    /* SRU_DAT0 */
#define SPORT1_DB_I_SPORT5_DA_O_REG      0x2440    /* SRU_DAT0 */
#define SPORT2_DA_I_SPORT5_DA_O_REG      0x2440    /* SRU_DAT0 */
#define SPORT2_DB_I_SPORT5_DA_O_REG      0x2441    /* SRU_DAT1 */
#define SPORT3_DA_I_SPORT5_DA_O_REG      0x2441    /* SRU_DAT1 */
#define SPORT3_DB_I_SPORT5_DA_O_REG      0x2441    /* SRU_DAT1 */
#define SPORT4_DA_I_SPORT5_DA_O_REG      0x2441    /* SRU_DAT1 */
#define SPORT4_DB_I_SPORT5_DA_O_REG      0x2441    /* SRU_DAT1 */
#define SPORT5_DA_I_SPORT5_DA_O_REG      0x2442    /* SRU_DAT2 */
#define SPORT5_DB_I_SPORT5_DA_O_REG      0x2442    /* SRU_DAT2 */
#define IDP0_DAT_I_SPORT5_DA_O_REG       0x2444    /* SRU_DAT3 */
#define IDP1_DAT_I_SPORT5_DA_O_REG       0x2444    /* SRU_DAT3 */
#define IDP2_DAT_I_SPORT5_DA_O_REG       0x2444    /* SRU_DAT3 */
#define IDP3_DAT_I_SPORT5_DA_O_REG       0x2444    /* SRU_DAT3 */
#define IDP4_DAT_I_SPORT5_DA_O_REG        0x2445    /* SRU_DAT4 */
#define IDP5_DAT_I_SPORT5_DA_O_REG        0x2445    /* SRU_DAT4 */
#define IDP6_DAT_I_SPORT5_DA_O_REG        0x2445    /* SRU_DAT4 */
#define IDP7_DAT_I_SPORT5_DA_O_REG        0x2445    /* SRU_DAT4 */

#define SPORT0_DA_I_SPORT5_DB_O_REG      0x2440    /* SRU_DAT0 */
#define SPORT0_DB_I_SPORT5_DB_O_REG      0x2440    /* SRU_DAT0 */
#define SPORT1_DA_I_SPORT5_DB_O_REG      0x2440    /* SRU_DAT0 */
#define SPORT1_DB_I_SPORT5_DB_O_REG      0x2440    /* SRU_DAT0 */
#define SPORT2_DA_I_SPORT5_DB_O_REG      0x2440    /* SRU_DAT0 */
#define SPORT2_DB_I_SPORT5_DB_O_REG      0x2441    /* SRU_DAT1 */
#define SPORT3_DA_I_SPORT5_DB_O_REG      0x2441    /* SRU_DAT1 */
#define SPORT3_DB_I_SPORT5_DB_O_REG      0x2441    /* SRU_DAT1 */
#define SPORT4_DA_I_SPORT5_DB_O_REG      0x2441    /* SRU_DAT1 */
#define SPORT4_DB_I_SPORT5_DB_O_REG      0x2441    /* SRU_DAT1 */
#define SPORT5_DA_I_SPORT5_DB_O_REG      0x2442    /* SRU_DAT2 */
#define SPORT5_DB_I_SPORT5_DB_O_REG      0x2442    /* SRU_DAT2 */
#define IDP0_DAT_I_SPORT5_DB_O_REG       0x2444    /* SRU_DAT3 */
#define IDP1_DAT_I_SPORT5_DB_O_REG       0x2444    /* SRU_DAT3 */
#define IDP2_DAT_I_SPORT5_DB_O_REG       0x2444    /* SRU_DAT3 */
#define IDP3_DAT_I_SPORT5_DB_O_REG       0x2444    /* SRU_DAT3 */
#define IDP4_DAT_I_SPORT5_DB_O_REG        0x2445    /* SRU_DAT4 */
#define IDP5_DAT_I_SPORT5_DB_O_REG        0x2445    /* SRU_DAT4 */
#define IDP6_DAT_I_SPORT5_DB_O_REG        0x2445    /* SRU_DAT4 */
#define IDP7_DAT_I_SPORT5_DB_O_REG        0x2445    /* SRU_DAT4 */

#define SPORT0_DA_I_LOW_REG      0x2440    /* SRU_DAT0 */
#define SPORT0_DB_I_LOW_REG      0x2440    /* SRU_DAT0 */
#define SPORT1_DA_I_LOW_REG      0x2440    /* SRU_DAT0 */
#define SPORT1_DB_I_LOW_REG      0x2440    /* SRU_DAT0 */
#define SPORT2_DA_I_LOW_REG      0x2440    /* SRU_DAT0 */
#define SPORT2_DB_I_LOW_REG      0x2441    /* SRU_DAT1 */
#define SPORT3_DA_I_LOW_REG      0x2441    /* SRU_DAT1 */
#define SPORT3_DB_I_LOW_REG      0x2441    /* SRU_DAT1 */
#define SPORT4_DA_I_LOW_REG      0x2441    /* SRU_DAT1 */
#define SPORT4_DB_I_LOW_REG      0x2441    /* SRU_DAT1 */
#define SPORT5_DA_I_LOW_REG      0x2442    /* SRU_DAT2 */
#define SPORT5_DB_I_LOW_REG      0x2442    /* SRU_DAT2 */
#define IDP0_DAT_I_LOW_REG       0x2444    /* SRU_DAT3 */
#define IDP1_DAT_I_LOW_REG       0x2444    /* SRU_DAT3 */
#define IDP2_DAT_I_LOW_REG       0x2444    /* SRU_DAT3 */
#define IDP3_DAT_I_LOW_REG       0x2444    /* SRU_DAT3 */
#define IDP4_DAT_I_LOW_REG        0x2445    /* SRU_DAT4 */
#define IDP5_DAT_I_LOW_REG        0x2445    /* SRU_DAT4 */
#define IDP6_DAT_I_LOW_REG        0x2445    /* SRU_DAT4 */
#define IDP7_DAT_I_LOW_REG        0x2445    /* SRU_DAT4 */

#define SPORT0_DA_I_HIGH_REG      0x2440    /* SRU_DAT0 */
#define SPORT0_DB_I_HIGH_REG      0x2440    /* SRU_DAT0 */
#define SPORT1_DA_I_HIGH_REG      0x2440    /* SRU_DAT0 */
#define SPORT1_DB_I_HIGH_REG      0x2440    /* SRU_DAT0 */
#define SPORT2_DA_I_HIGH_REG      0x2440    /* SRU_DAT0 */
#define SPORT2_DB_I_HIGH_REG      0x2441    /* SRU_DAT1 */
#define SPORT3_DA_I_HIGH_REG      0x2441    /* SRU_DAT1 */
#define SPORT3_DB_I_HIGH_REG      0x2441    /* SRU_DAT1 */
#define SPORT4_DA_I_HIGH_REG      0x2441    /* SRU_DAT1 */
#define SPORT4_DB_I_HIGH_REG      0x2441    /* SRU_DAT1 */
#define SPORT5_DA_I_HIGH_REG      0x2442    /* SRU_DAT2 */
#define SPORT5_DB_I_HIGH_REG      0x2442    /* SRU_DAT2 */
#define IDP0_DAT_I_HIGH_REG       0x2444    /* SRU_DAT3 */
#define IDP1_DAT_I_HIGH_REG       0x2444    /* SRU_DAT3 */
#define IDP2_DAT_I_HIGH_REG       0x2444    /* SRU_DAT3 */
#define IDP3_DAT_I_HIGH_REG       0x2444    /* SRU_DAT3 */
#define IDP4_DAT_I_HIGH_REG        0x2445    /* SRU_DAT4 */
#define IDP5_DAT_I_HIGH_REG        0x2445    /* SRU_DAT4 */
#define IDP6_DAT_I_HIGH_REG        0x2445    /* SRU_DAT4 */
#define IDP7_DAT_I_HIGH_REG        0x2445    /* SRU_DAT4 */

/*============================================================================*
 *                                                                                                                                                    *
 *      GROUP C                                                                   *
 *                                                                                                                                                        *
 *============================================================================*/

//------------------------------------------------------------------------------
//  Group C: Input bitfield masks & shifts
//------------------------------------------------------------------------------

  #define    SPORT0_FS_I_MASK                       0xFFFFFFE0
  #define    SPORT0_FS_I_SHIFT                      0
  #define    SPORT1_FS_I_MASK                       0xFFFFFC1F
  #define    SPORT1_FS_I_SHIFT                      5
  #define    SPORT2_FS_I_MASK                       0xFFFF83FF
  #define    SPORT2_FS_I_SHIFT                      10
  #define    SPORT3_FS_I_MASK                       0xFFF07FFF
  #define    SPORT3_FS_I_SHIFT                      15
  #define    SPORT4_FS_I_MASK                       0xFE0FFFFF
  #define    SPORT4_FS_I_SHIFT                      20
  #define    SPORT5_FS_I_MASK                       0xC1FFFFFF
  #define    SPORT5_FS_I_SHIFT                      25
  #define    IDP0_FS_I_MASK                         0xFFF07FFF
  #define    IDP0_FS_I_SHIFT                        15
  #define    PDAP_HOLD_I_MASK                       0xFFF07FFF
  #define    PDAP_HOLD_I_SHIFT                      15
  #define    IDP1_FS_I_MASK                         0xFE0FFFFF
  #define    IDP1_FS_I_SHIFT                        20
  #define    IDP2_FS_I_MASK                         0xC1FFFFFF
  #define    IDP2_FS_I_SHIFT                        25
  #define    IDP3_FS_I_MASK                         0xFFFFFFE0
  #define    IDP3_FS_I_SHIFT                        0
  #define    IDP4_FS_I_MASK                         0xFFFFFC1F
  #define    IDP4_FS_I_SHIFT                        5
  #define    IDP5_FS_I_MASK                         0xFFFF83FF
  #define    IDP5_FS_I_SHIFT                        10
  #define    IDP6_FS_I_MASK                         0xFFF07FFF
  #define    IDP6_FS_I_SHIFT                        15
  #define    IDP7_FS_I_MASK                         0xFE0FFFFF
  #define    IDP7_FS_I_SHIFT                        20



//------------------------------------------------------------------------------
//  Group C: Bitfield encodings
//------------------------------------------------------------------------------

#define SPORT0_FS_I_DAI_PB01_O_ENCODING             0x00
#define SPORT1_FS_I_DAI_PB01_O_ENCODING             0x00
#define SPORT2_FS_I_DAI_PB01_O_ENCODING             0x00
#define SPORT3_FS_I_DAI_PB01_O_ENCODING             0x00
#define SPORT4_FS_I_DAI_PB01_O_ENCODING             0x00
#define SPORT5_FS_I_DAI_PB01_O_ENCODING             0x00
#define IDP0_FS_I_DAI_PB01_O_ENCODING               0x00
#define PDAP_HOLD_I_DAI_PB01_O_ENCODING             0x00
#define IDP1_FS_I_DAI_PB01_O_ENCODING               0x00
#define IDP2_FS_I_DAI_PB01_O_ENCODING               0x00
#define IDP3_FS_I_DAI_PB01_O_ENCODING               0x00
#define IDP4_FS_I_DAI_PB01_O_ENCODING               0x00
#define IDP5_FS_I_DAI_PB01_O_ENCODING               0x00
#define IDP6_FS_I_DAI_PB01_O_ENCODING               0x00
#define IDP7_FS_I_DAI_PB01_O_ENCODING               0x00

#define SPORT0_FS_I_DAI_PB02_O_ENCODING             0x01
#define SPORT1_FS_I_DAI_PB02_O_ENCODING             0x01
#define SPORT2_FS_I_DAI_PB02_O_ENCODING             0x01
#define SPORT3_FS_I_DAI_PB02_O_ENCODING             0x01
#define SPORT4_FS_I_DAI_PB02_O_ENCODING             0x01
#define SPORT5_FS_I_DAI_PB02_O_ENCODING             0x01
#define IDP0_FS_I_DAI_PB02_O_ENCODING               0x01
#define PDAP_HOLD_I_DAI_PB02_O_ENCODING             0x01
#define IDP1_FS_I_DAI_PB02_O_ENCODING               0x01
#define IDP2_FS_I_DAI_PB02_O_ENCODING               0x01
#define IDP3_FS_I_DAI_PB02_O_ENCODING               0x01
#define IDP4_FS_I_DAI_PB02_O_ENCODING               0x01
#define IDP5_FS_I_DAI_PB02_O_ENCODING               0x01
#define IDP6_FS_I_DAI_PB02_O_ENCODING               0x01
#define IDP7_FS_I_DAI_PB02_O_ENCODING               0x01

#define SPORT0_FS_I_DAI_PB03_O_ENCODING             0x02
#define SPORT1_FS_I_DAI_PB03_O_ENCODING             0x02
#define SPORT2_FS_I_DAI_PB03_O_ENCODING             0x02
#define SPORT3_FS_I_DAI_PB03_O_ENCODING             0x02
#define SPORT4_FS_I_DAI_PB03_O_ENCODING             0x02
#define SPORT5_FS_I_DAI_PB03_O_ENCODING             0x02
#define IDP0_FS_I_DAI_PB03_O_ENCODING               0x02
#define PDAP_HOLD_I_DAI_PB03_O_ENCODING             0x02
#define IDP1_FS_I_DAI_PB03_O_ENCODING               0x02
#define IDP2_FS_I_DAI_PB03_O_ENCODING               0x02
#define IDP3_FS_I_DAI_PB03_O_ENCODING               0x02
#define IDP4_FS_I_DAI_PB03_O_ENCODING               0x02
#define IDP5_FS_I_DAI_PB03_O_ENCODING               0x02
#define IDP6_FS_I_DAI_PB03_O_ENCODING               0x02
#define IDP7_FS_I_DAI_PB03_O_ENCODING               0x02

#define SPORT0_FS_I_DAI_PB04_O_ENCODING             0x03
#define SPORT1_FS_I_DAI_PB04_O_ENCODING             0x03
#define SPORT2_FS_I_DAI_PB04_O_ENCODING             0x03
#define SPORT3_FS_I_DAI_PB04_O_ENCODING             0x03
#define SPORT4_FS_I_DAI_PB04_O_ENCODING             0x03
#define SPORT5_FS_I_DAI_PB04_O_ENCODING             0x03
#define IDP0_FS_I_DAI_PB04_O_ENCODING               0x03
#define PDAP_HOLD_I_DAI_PB04_O_ENCODING             0x03
#define IDP1_FS_I_DAI_PB04_O_ENCODING               0x03
#define IDP2_FS_I_DAI_PB04_O_ENCODING               0x03
#define IDP3_FS_I_DAI_PB04_O_ENCODING               0x03
#define IDP4_FS_I_DAI_PB04_O_ENCODING               0x03
#define IDP5_FS_I_DAI_PB04_O_ENCODING               0x03
#define IDP6_FS_I_DAI_PB04_O_ENCODING               0x03
#define IDP7_FS_I_DAI_PB04_O_ENCODING               0x03

#define SPORT0_FS_I_DAI_PB05_O_ENCODING             0x04
#define SPORT1_FS_I_DAI_PB05_O_ENCODING             0x04
#define SPORT2_FS_I_DAI_PB05_O_ENCODING             0x04
#define SPORT3_FS_I_DAI_PB05_O_ENCODING             0x04
#define SPORT4_FS_I_DAI_PB05_O_ENCODING             0x04
#define SPORT5_FS_I_DAI_PB05_O_ENCODING             0x04
#define IDP0_FS_I_DAI_PB05_O_ENCODING               0x04
#define PDAP_HOLD_I_DAI_PB05_O_ENCODING             0x04
#define IDP1_FS_I_DAI_PB05_O_ENCODING               0x04
#define IDP2_FS_I_DAI_PB05_O_ENCODING               0x04
#define IDP3_FS_I_DAI_PB05_O_ENCODING               0x04
#define IDP4_FS_I_DAI_PB05_O_ENCODING               0x04
#define IDP5_FS_I_DAI_PB05_O_ENCODING               0x04
#define IDP6_FS_I_DAI_PB05_O_ENCODING               0x04
#define IDP7_FS_I_DAI_PB05_O_ENCODING               0x04

#define SPORT0_FS_I_DAI_PB06_O_ENCODING             0x05
#define SPORT1_FS_I_DAI_PB06_O_ENCODING             0x05
#define SPORT2_FS_I_DAI_PB06_O_ENCODING             0x05
#define SPORT3_FS_I_DAI_PB06_O_ENCODING             0x05
#define SPORT4_FS_I_DAI_PB06_O_ENCODING             0x05
#define SPORT5_FS_I_DAI_PB06_O_ENCODING             0x05
#define IDP0_FS_I_DAI_PB06_O_ENCODING               0x05
#define PDAP_HOLD_I_DAI_PB06_O_ENCODING             0x05
#define IDP1_FS_I_DAI_PB06_O_ENCODING               0x05
#define IDP2_FS_I_DAI_PB06_O_ENCODING               0x05
#define IDP3_FS_I_DAI_PB06_O_ENCODING               0x05
#define IDP4_FS_I_DAI_PB06_O_ENCODING               0x05
#define IDP5_FS_I_DAI_PB06_O_ENCODING               0x05
#define IDP6_FS_I_DAI_PB06_O_ENCODING               0x05
#define IDP7_FS_I_DAI_PB06_O_ENCODING               0x05

#define SPORT0_FS_I_DAI_PB07_O_ENCODING             0x06
#define SPORT1_FS_I_DAI_PB07_O_ENCODING             0x06
#define SPORT2_FS_I_DAI_PB07_O_ENCODING             0x06
#define SPORT3_FS_I_DAI_PB07_O_ENCODING             0x06
#define SPORT4_FS_I_DAI_PB07_O_ENCODING             0x06
#define SPORT5_FS_I_DAI_PB07_O_ENCODING             0x06
#define IDP0_FS_I_DAI_PB07_O_ENCODING               0x06
#define PDAP_HOLD_I_DAI_PB07_O_ENCODING             0x06
#define IDP1_FS_I_DAI_PB07_O_ENCODING               0x06
#define IDP2_FS_I_DAI_PB07_O_ENCODING               0x06
#define IDP3_FS_I_DAI_PB07_O_ENCODING               0x06
#define IDP4_FS_I_DAI_PB07_O_ENCODING               0x06
#define IDP5_FS_I_DAI_PB07_O_ENCODING               0x06
#define IDP6_FS_I_DAI_PB07_O_ENCODING               0x06
#define IDP7_FS_I_DAI_PB07_O_ENCODING               0x06

#define SPORT0_FS_I_DAI_PB08_O_ENCODING             0x07
#define SPORT1_FS_I_DAI_PB08_O_ENCODING             0x07
#define SPORT2_FS_I_DAI_PB08_O_ENCODING             0x07
#define SPORT3_FS_I_DAI_PB08_O_ENCODING             0x07
#define SPORT4_FS_I_DAI_PB08_O_ENCODING             0x07
#define SPORT5_FS_I_DAI_PB08_O_ENCODING             0x07
#define IDP0_FS_I_DAI_PB08_O_ENCODING               0x07
#define PDAP_HOLD_I_DAI_PB08_O_ENCODING             0x07
#define IDP1_FS_I_DAI_PB08_O_ENCODING               0x07
#define IDP2_FS_I_DAI_PB08_O_ENCODING               0x07
#define IDP3_FS_I_DAI_PB08_O_ENCODING               0x07
#define IDP4_FS_I_DAI_PB08_O_ENCODING               0x07
#define IDP5_FS_I_DAI_PB08_O_ENCODING               0x07
#define IDP6_FS_I_DAI_PB08_O_ENCODING               0x07
#define IDP7_FS_I_DAI_PB08_O_ENCODING               0x07

#define SPORT0_FS_I_DAI_PB09_O_ENCODING             0x08
#define SPORT1_FS_I_DAI_PB09_O_ENCODING             0x08
#define SPORT2_FS_I_DAI_PB09_O_ENCODING             0x08
#define SPORT3_FS_I_DAI_PB09_O_ENCODING             0x08
#define SPORT4_FS_I_DAI_PB09_O_ENCODING             0x08
#define SPORT5_FS_I_DAI_PB09_O_ENCODING             0x08
#define IDP0_FS_I_DAI_PB09_O_ENCODING               0x08
#define PDAP_HOLD_I_DAI_PB09_O_ENCODING             0x08
#define IDP1_FS_I_DAI_PB09_O_ENCODING               0x08
#define IDP2_FS_I_DAI_PB09_O_ENCODING               0x08
#define IDP3_FS_I_DAI_PB09_O_ENCODING               0x08
#define IDP4_FS_I_DAI_PB09_O_ENCODING               0x08
#define IDP5_FS_I_DAI_PB09_O_ENCODING               0x08
#define IDP6_FS_I_DAI_PB09_O_ENCODING               0x08
#define IDP7_FS_I_DAI_PB09_O_ENCODING               0x08

#define SPORT0_FS_I_DAI_PB10_O_ENCODING             0x09
#define SPORT1_FS_I_DAI_PB10_O_ENCODING             0x09
#define SPORT2_FS_I_DAI_PB10_O_ENCODING             0x09
#define SPORT3_FS_I_DAI_PB10_O_ENCODING             0x09
#define SPORT4_FS_I_DAI_PB10_O_ENCODING             0x09
#define SPORT5_FS_I_DAI_PB10_O_ENCODING             0x09
#define IDP0_FS_I_DAI_PB10_O_ENCODING               0x09
#define PDAP_HOLD_I_DAI_PB10_O_ENCODING             0x09
#define IDP1_FS_I_DAI_PB10_O_ENCODING               0x09
#define IDP2_FS_I_DAI_PB10_O_ENCODING               0x09
#define IDP3_FS_I_DAI_PB10_O_ENCODING               0x09
#define IDP4_FS_I_DAI_PB10_O_ENCODING               0x09
#define IDP5_FS_I_DAI_PB10_O_ENCODING               0x09
#define IDP6_FS_I_DAI_PB10_O_ENCODING               0x09
#define IDP7_FS_I_DAI_PB10_O_ENCODING               0x09

#define SPORT0_FS_I_DAI_PB11_O_ENCODING             0x0A
#define SPORT1_FS_I_DAI_PB11_O_ENCODING             0x0A
#define SPORT2_FS_I_DAI_PB11_O_ENCODING             0x0A
#define SPORT3_FS_I_DAI_PB11_O_ENCODING             0x0A
#define SPORT4_FS_I_DAI_PB11_O_ENCODING             0x0A
#define SPORT5_FS_I_DAI_PB11_O_ENCODING             0x0A
#define IDP0_FS_I_DAI_PB11_O_ENCODING               0x0A
#define PDAP_HOLD_I_DAI_PB11_O_ENCODING             0x0A
#define IDP1_FS_I_DAI_PB11_O_ENCODING               0x0A
#define IDP2_FS_I_DAI_PB11_O_ENCODING               0x0A
#define IDP3_FS_I_DAI_PB11_O_ENCODING               0x0A
#define IDP4_FS_I_DAI_PB11_O_ENCODING               0x0A
#define IDP5_FS_I_DAI_PB11_O_ENCODING               0x0A
#define IDP6_FS_I_DAI_PB11_O_ENCODING               0x0A
#define IDP7_FS_I_DAI_PB11_O_ENCODING               0x0A

#define SPORT0_FS_I_DAI_PB12_O_ENCODING             0x0B
#define SPORT1_FS_I_DAI_PB12_O_ENCODING             0x0B
#define SPORT2_FS_I_DAI_PB12_O_ENCODING             0x0B
#define SPORT3_FS_I_DAI_PB12_O_ENCODING             0x0B
#define SPORT4_FS_I_DAI_PB12_O_ENCODING             0x0B
#define SPORT5_FS_I_DAI_PB12_O_ENCODING             0x0B
#define IDP0_FS_I_DAI_PB12_O_ENCODING               0x0B
#define PDAP_HOLD_I_DAI_PB12_O_ENCODING             0x0B
#define IDP1_FS_I_DAI_PB12_O_ENCODING               0x0B
#define IDP2_FS_I_DAI_PB12_O_ENCODING               0x0B
#define IDP3_FS_I_DAI_PB12_O_ENCODING               0x0B
#define IDP4_FS_I_DAI_PB12_O_ENCODING               0x0B
#define IDP5_FS_I_DAI_PB12_O_ENCODING               0x0B
#define IDP6_FS_I_DAI_PB12_O_ENCODING               0x0B
#define IDP7_FS_I_DAI_PB12_O_ENCODING               0x0B

#define SPORT0_FS_I_DAI_PB13_O_ENCODING             0x0C
#define SPORT1_FS_I_DAI_PB13_O_ENCODING             0x0C
#define SPORT2_FS_I_DAI_PB13_O_ENCODING             0x0C
#define SPORT3_FS_I_DAI_PB13_O_ENCODING             0x0C
#define SPORT4_FS_I_DAI_PB13_O_ENCODING             0x0C
#define SPORT5_FS_I_DAI_PB13_O_ENCODING             0x0C
#define IDP0_FS_I_DAI_PB13_O_ENCODING               0x0C
#define PDAP_HOLD_I_DAI_PB13_O_ENCODING             0x0C
#define IDP1_FS_I_DAI_PB13_O_ENCODING               0x0C
#define IDP2_FS_I_DAI_PB13_O_ENCODING               0x0C
#define IDP3_FS_I_DAI_PB13_O_ENCODING               0x0C
#define IDP4_FS_I_DAI_PB13_O_ENCODING               0x0C
#define IDP5_FS_I_DAI_PB13_O_ENCODING               0x0C
#define IDP6_FS_I_DAI_PB13_O_ENCODING               0x0C
#define IDP7_FS_I_DAI_PB13_O_ENCODING               0x0C

#define SPORT0_FS_I_DAI_PB14_O_ENCODING             0x0D
#define SPORT1_FS_I_DAI_PB14_O_ENCODING             0x0D
#define SPORT2_FS_I_DAI_PB14_O_ENCODING             0x0D
#define SPORT3_FS_I_DAI_PB14_O_ENCODING             0x0D
#define SPORT4_FS_I_DAI_PB14_O_ENCODING             0x0D
#define SPORT5_FS_I_DAI_PB14_O_ENCODING             0x0D
#define IDP0_FS_I_DAI_PB14_O_ENCODING               0x0D
#define PDAP_HOLD_I_DAI_PB14_O_ENCODING             0x0D
#define IDP1_FS_I_DAI_PB14_O_ENCODING               0x0D
#define IDP2_FS_I_DAI_PB14_O_ENCODING               0x0D
#define IDP3_FS_I_DAI_PB14_O_ENCODING               0x0D
#define IDP4_FS_I_DAI_PB14_O_ENCODING               0x0D
#define IDP5_FS_I_DAI_PB14_O_ENCODING               0x0D
#define IDP6_FS_I_DAI_PB14_O_ENCODING               0x0D
#define IDP7_FS_I_DAI_PB14_O_ENCODING               0x0D

#define SPORT0_FS_I_DAI_PB15_O_ENCODING             0x0E
#define SPORT1_FS_I_DAI_PB15_O_ENCODING             0x0E
#define SPORT2_FS_I_DAI_PB15_O_ENCODING             0x0E
#define SPORT3_FS_I_DAI_PB15_O_ENCODING             0x0E
#define SPORT4_FS_I_DAI_PB15_O_ENCODING             0x0E
#define SPORT5_FS_I_DAI_PB15_O_ENCODING             0x0E
#define IDP0_FS_I_DAI_PB15_O_ENCODING               0x0E
#define PDAP_HOLD_I_DAI_PB15_O_ENCODING             0x0E
#define IDP1_FS_I_DAI_PB15_O_ENCODING               0x0E
#define IDP2_FS_I_DAI_PB15_O_ENCODING               0x0E
#define IDP3_FS_I_DAI_PB15_O_ENCODING               0x0E
#define IDP4_FS_I_DAI_PB15_O_ENCODING               0x0E
#define IDP5_FS_I_DAI_PB15_O_ENCODING               0x0E
#define IDP6_FS_I_DAI_PB15_O_ENCODING               0x0E
#define IDP7_FS_I_DAI_PB15_O_ENCODING               0x0E

#define SPORT0_FS_I_DAI_PB16_O_ENCODING             0x0F
#define SPORT1_FS_I_DAI_PB16_O_ENCODING             0x0F
#define SPORT2_FS_I_DAI_PB16_O_ENCODING             0x0F
#define SPORT3_FS_I_DAI_PB16_O_ENCODING             0x0F
#define SPORT4_FS_I_DAI_PB16_O_ENCODING             0x0F
#define SPORT5_FS_I_DAI_PB16_O_ENCODING             0x0F
#define IDP0_FS_I_DAI_PB16_O_ENCODING               0x0F
#define PDAP_HOLD_I_DAI_PB16_O_ENCODING             0x0F
#define IDP1_FS_I_DAI_PB16_O_ENCODING               0x0F
#define IDP2_FS_I_DAI_PB16_O_ENCODING               0x0F
#define IDP3_FS_I_DAI_PB16_O_ENCODING               0x0F
#define IDP4_FS_I_DAI_PB16_O_ENCODING               0x0F
#define IDP5_FS_I_DAI_PB16_O_ENCODING               0x0F
#define IDP6_FS_I_DAI_PB16_O_ENCODING               0x0F
#define IDP7_FS_I_DAI_PB16_O_ENCODING               0x0F

#define SPORT0_FS_I_DAI_PB17_O_ENCODING             0x10
#define SPORT1_FS_I_DAI_PB17_O_ENCODING             0x10
#define SPORT2_FS_I_DAI_PB17_O_ENCODING             0x10
#define SPORT3_FS_I_DAI_PB17_O_ENCODING             0x10
#define SPORT4_FS_I_DAI_PB17_O_ENCODING             0x10
#define SPORT5_FS_I_DAI_PB17_O_ENCODING             0x10
#define IDP0_FS_I_DAI_PB17_O_ENCODING               0x10
#define PDAP_HOLD_I_DAI_PB17_O_ENCODING             0x10
#define IDP1_FS_I_DAI_PB17_O_ENCODING               0x10
#define IDP2_FS_I_DAI_PB17_O_ENCODING               0x10
#define IDP3_FS_I_DAI_PB17_O_ENCODING               0x10
#define IDP4_FS_I_DAI_PB17_O_ENCODING               0x10
#define IDP5_FS_I_DAI_PB17_O_ENCODING               0x10
#define IDP6_FS_I_DAI_PB17_O_ENCODING               0x10
#define IDP7_FS_I_DAI_PB17_O_ENCODING               0x10

#define SPORT0_FS_I_DAI_PB18_O_ENCODING             0x11
#define SPORT1_FS_I_DAI_PB18_O_ENCODING             0x11
#define SPORT2_FS_I_DAI_PB18_O_ENCODING             0x11
#define SPORT3_FS_I_DAI_PB18_O_ENCODING             0x11
#define SPORT4_FS_I_DAI_PB18_O_ENCODING             0x11
#define SPORT5_FS_I_DAI_PB18_O_ENCODING             0x11
#define IDP0_FS_I_DAI_PB18_O_ENCODING               0x11
#define PDAP_HOLD_I_DAI_PB18_O_ENCODING             0x11
#define IDP1_FS_I_DAI_PB18_O_ENCODING               0x11
#define IDP2_FS_I_DAI_PB18_O_ENCODING               0x11
#define IDP3_FS_I_DAI_PB18_O_ENCODING               0x11
#define IDP4_FS_I_DAI_PB18_O_ENCODING               0x11
#define IDP5_FS_I_DAI_PB18_O_ENCODING               0x11
#define IDP6_FS_I_DAI_PB18_O_ENCODING               0x11
#define IDP7_FS_I_DAI_PB18_O_ENCODING               0x11

#define SPORT0_FS_I_DAI_PB19_O_ENCODING             0x12
#define SPORT1_FS_I_DAI_PB19_O_ENCODING             0x12
#define SPORT2_FS_I_DAI_PB19_O_ENCODING             0x12
#define SPORT3_FS_I_DAI_PB19_O_ENCODING             0x12
#define SPORT4_FS_I_DAI_PB19_O_ENCODING             0x12
#define SPORT5_FS_I_DAI_PB19_O_ENCODING             0x12
#define IDP0_FS_I_DAI_PB19_O_ENCODING               0x12
#define PDAP_HOLD_I_DAI_PB19_O_ENCODING             0x12
#define IDP1_FS_I_DAI_PB19_O_ENCODING               0x12
#define IDP2_FS_I_DAI_PB19_O_ENCODING               0x12
#define IDP3_FS_I_DAI_PB19_O_ENCODING               0x12
#define IDP4_FS_I_DAI_PB19_O_ENCODING               0x12
#define IDP5_FS_I_DAI_PB19_O_ENCODING               0x12
#define IDP6_FS_I_DAI_PB19_O_ENCODING               0x12
#define IDP7_FS_I_DAI_PB19_O_ENCODING               0x12

#define SPORT0_FS_I_DAI_PB20_O_ENCODING             0x13
#define SPORT1_FS_I_DAI_PB20_O_ENCODING             0x13
#define SPORT2_FS_I_DAI_PB20_O_ENCODING             0x13
#define SPORT3_FS_I_DAI_PB20_O_ENCODING             0x13
#define SPORT4_FS_I_DAI_PB20_O_ENCODING             0x13
#define SPORT5_FS_I_DAI_PB20_O_ENCODING             0x13
#define IDP0_FS_I_DAI_PB20_O_ENCODING               0x13
#define PDAP_HOLD_I_DAI_PB20_O_ENCODING             0x13
#define IDP1_FS_I_DAI_PB20_O_ENCODING               0x13
#define IDP2_FS_I_DAI_PB20_O_ENCODING               0x13
#define IDP3_FS_I_DAI_PB20_O_ENCODING               0x13
#define IDP4_FS_I_DAI_PB20_O_ENCODING               0x13
#define IDP5_FS_I_DAI_PB20_O_ENCODING               0x13
#define IDP6_FS_I_DAI_PB20_O_ENCODING               0x13
#define IDP7_FS_I_DAI_PB20_O_ENCODING               0x13

#define SPORT0_FS_I_SPORT0_FS_O_ENCODING            0x14
#define SPORT1_FS_I_SPORT0_FS_O_ENCODING            0x14
#define SPORT2_FS_I_SPORT0_FS_O_ENCODING            0x14
#define SPORT3_FS_I_SPORT0_FS_O_ENCODING            0x14
#define SPORT4_FS_I_SPORT0_FS_O_ENCODING            0x14
#define SPORT5_FS_I_SPORT0_FS_O_ENCODING            0x14
#define IDP0_FS_I_SPORT0_FS_O_ENCODING              0x14
#define PDAP_HOLD_I_SPORT0_FS_O_ENCODING            0x14
#define IDP1_FS_I_SPORT0_FS_O_ENCODING              0x14
#define IDP2_FS_I_SPORT0_FS_O_ENCODING              0x14
#define IDP3_FS_I_SPORT0_FS_O_ENCODING              0x14
#define IDP4_FS_I_SPORT0_FS_O_ENCODING              0x14
#define IDP5_FS_I_SPORT0_FS_O_ENCODING              0x14
#define IDP6_FS_I_SPORT0_FS_O_ENCODING              0x14
#define IDP7_FS_I_SPORT0_FS_O_ENCODING              0x14

#define SPORT0_FS_I_SPORT1_FS_O_ENCODING            0x15
#define SPORT1_FS_I_SPORT1_FS_O_ENCODING            0x15
#define SPORT2_FS_I_SPORT1_FS_O_ENCODING            0x15
#define SPORT3_FS_I_SPORT1_FS_O_ENCODING            0x15
#define SPORT4_FS_I_SPORT1_FS_O_ENCODING            0x15
#define SPORT5_FS_I_SPORT1_FS_O_ENCODING            0x15
#define IDP0_FS_I_SPORT1_FS_O_ENCODING              0x15
#define PDAP_HOLD_I_SPORT1_FS_O_ENCODING            0x15
#define IDP1_FS_I_SPORT1_FS_O_ENCODING              0x15
#define IDP2_FS_I_SPORT1_FS_O_ENCODING              0x15
#define IDP3_FS_I_SPORT1_FS_O_ENCODING              0x15
#define IDP4_FS_I_SPORT1_FS_O_ENCODING              0x15
#define IDP5_FS_I_SPORT1_FS_O_ENCODING              0x15
#define IDP6_FS_I_SPORT1_FS_O_ENCODING              0x15
#define IDP7_FS_I_SPORT1_FS_O_ENCODING              0x15


#define SPORT0_FS_I_SPORT2_FS_O_ENCODING            0x16
#define SPORT1_FS_I_SPORT2_FS_O_ENCODING            0x16
#define SPORT2_FS_I_SPORT2_FS_O_ENCODING            0x16
#define SPORT3_FS_I_SPORT2_FS_O_ENCODING            0x16
#define SPORT4_FS_I_SPORT2_FS_O_ENCODING            0x16
#define SPORT5_FS_I_SPORT2_FS_O_ENCODING            0x16
#define IDP0_FS_I_SPORT2_FS_O_ENCODING              0x16
#define PDAP_HOLD_I_SPORT2_FS_O_ENCODING            0x16
#define IDP1_FS_I_SPORT2_FS_O_ENCODING              0x16
#define IDP2_FS_I_SPORT2_FS_O_ENCODING              0x16
#define IDP3_FS_I_SPORT2_FS_O_ENCODING              0x16
#define IDP4_FS_I_SPORT2_FS_O_ENCODING              0x16
#define IDP5_FS_I_SPORT2_FS_O_ENCODING              0x16
#define IDP6_FS_I_SPORT2_FS_O_ENCODING              0x16
#define IDP7_FS_I_SPORT2_FS_O_ENCODING              0x16

#define SPORT0_FS_I_SPORT3_FS_O_ENCODING            0x17
#define SPORT1_FS_I_SPORT3_FS_O_ENCODING            0x17
#define SPORT2_FS_I_SPORT3_FS_O_ENCODING            0x17
#define SPORT3_FS_I_SPORT3_FS_O_ENCODING            0x17
#define SPORT4_FS_I_SPORT3_FS_O_ENCODING            0x17
#define SPORT5_FS_I_SPORT3_FS_O_ENCODING            0x17
#define IDP0_FS_I_SPORT3_FS_O_ENCODING              0x17
#define PDAP_HOLD_I_SPORT3_FS_O_ENCODING            0x17
#define IDP1_FS_I_SPORT3_FS_O_ENCODING              0x17
#define IDP2_FS_I_SPORT3_FS_O_ENCODING              0x17
#define IDP3_FS_I_SPORT3_FS_O_ENCODING              0x17
#define IDP4_FS_I_SPORT3_FS_O_ENCODING              0x17
#define IDP5_FS_I_SPORT3_FS_O_ENCODING              0x17
#define IDP6_FS_I_SPORT3_FS_O_ENCODING              0x17
#define IDP7_FS_I_SPORT3_FS_O_ENCODING              0x17

#define SPORT0_FS_I_SPORT4_FS_O_ENCODING            0x18
#define SPORT1_FS_I_SPORT4_FS_O_ENCODING            0x18
#define SPORT2_FS_I_SPORT4_FS_O_ENCODING            0x18
#define SPORT3_FS_I_SPORT4_FS_O_ENCODING            0x18
#define SPORT4_FS_I_SPORT4_FS_O_ENCODING            0x18
#define SPORT5_FS_I_SPORT4_FS_O_ENCODING            0x18
#define IDP0_FS_I_SPORT4_FS_O_ENCODING              0x18
#define PDAP_HOLD_I_SPORT4_FS_O_ENCODING            0x18
#define IDP1_FS_I_SPORT4_FS_O_ENCODING              0x18
#define IDP2_FS_I_SPORT4_FS_O_ENCODING              0x18
#define IDP3_FS_I_SPORT4_FS_O_ENCODING              0x18
#define IDP4_FS_I_SPORT4_FS_O_ENCODING              0x18
#define IDP5_FS_I_SPORT4_FS_O_ENCODING              0x18
#define IDP6_FS_I_SPORT4_FS_O_ENCODING              0x18
#define IDP7_FS_I_SPORT4_FS_O_ENCODING              0x18

#define SPORT0_FS_I_SPORT5_FS_O_ENCODING            0x19
#define SPORT1_FS_I_SPORT5_FS_O_ENCODING            0x19
#define SPORT2_FS_I_SPORT5_FS_O_ENCODING            0x19
#define SPORT3_FS_I_SPORT5_FS_O_ENCODING            0x19
#define SPORT4_FS_I_SPORT5_FS_O_ENCODING            0x19
#define SPORT5_FS_I_SPORT5_FS_O_ENCODING            0x19
#define IDP0_FS_I_SPORT5_FS_O_ENCODING              0x19
#define PDAP_HOLD_I_SPORT5_FS_O_ENCODING            0x19
#define IDP1_FS_I_SPORT5_FS_O_ENCODING              0x19
#define IDP2_FS_I_SPORT5_FS_O_ENCODING              0x19
#define IDP3_FS_I_SPORT5_FS_O_ENCODING              0x19
#define IDP4_FS_I_SPORT5_FS_O_ENCODING              0x19
#define IDP5_FS_I_SPORT5_FS_O_ENCODING              0x19
#define IDP6_FS_I_SPORT5_FS_O_ENCODING              0x19
#define IDP7_FS_I_SPORT5_FS_O_ENCODING              0x19

#define SPORT0_FS_I_PCG_FSA_O_ENCODING              0x1C
#define SPORT1_FS_I_PCG_FSA_O_ENCODING              0x1C
#define SPORT2_FS_I_PCG_FSA_O_ENCODING              0x1C
#define SPORT3_FS_I_PCG_FSA_O_ENCODING              0x1C
#define SPORT4_FS_I_PCG_FSA_O_ENCODING              0x1C
#define SPORT5_FS_I_PCG_FSA_O_ENCODING              0x1C
#define IDP0_FS_I_PCG_FSA_O_ENCODING                0x1C
#define PDAP_HOLD_I_PCG_FSA_O_ENCODING              0x1C
#define IDP1_FS_I_PCG_FSA_O_ENCODING                0x1C
#define IDP2_FS_I_PCG_FSA_O_ENCODING                0x1C
#define IDP3_FS_I_PCG_FSA_O_ENCODING                0x1C
#define IDP4_FS_I_PCG_FSA_O_ENCODING                0x1C
#define IDP5_FS_I_PCG_FSA_O_ENCODING                0x1C
#define IDP6_FS_I_PCG_FSA_O_ENCODING                0x1C
#define IDP7_FS_I_PCG_FSA_O_ENCODING                0x1C

#define SPORT0_FS_I_PCG_FSB_O_ENCODING              0x1D
#define SPORT1_FS_I_PCG_FSB_O_ENCODING              0x1D
#define SPORT2_FS_I_PCG_FSB_O_ENCODING              0x1D
#define SPORT3_FS_I_PCG_FSB_O_ENCODING              0x1D
#define SPORT4_FS_I_PCG_FSB_O_ENCODING              0x1D
#define SPORT5_FS_I_PCG_FSB_O_ENCODING              0x1D
#define IDP0_FS_I_PCG_FSB_O_ENCODING                0x1D
#define PDAP_HOLD_I_PCG_FSB_O_ENCODING              0x1D
#define IDP1_FS_I_PCG_FSB_O_ENCODING                0x1D
#define IDP2_FS_I_PCG_FSB_O_ENCODING                0x1D
#define IDP3_FS_I_PCG_FSB_O_ENCODING                0x1D
#define IDP4_FS_I_PCG_FSB_O_ENCODING                0x1D
#define IDP5_FS_I_PCG_FSB_O_ENCODING                0x1D
#define IDP6_FS_I_PCG_FSB_O_ENCODING                0x1D
#define IDP7_FS_I_PCG_FSB_O_ENCODING                0x1D

#define SPORT0_FS_I_LOW_ENCODING                    0x1E
#define SPORT1_FS_I_LOW_ENCODING                    0x1E
#define SPORT2_FS_I_LOW_ENCODING                    0x1E
#define SPORT3_FS_I_LOW_ENCODING                    0x1E
#define SPORT4_FS_I_LOW_ENCODING                    0x1E
#define SPORT5_FS_I_LOW_ENCODING                    0x1E
#define IDP0_FS_I_LOW_ENCODING                      0x1E
#define PDAP_HOLD_I_LOW_ENCODING                    0x1E
#define IDP1_FS_I_LOW_ENCODING                      0x1E
#define IDP2_FS_I_LOW_ENCODING                      0x1E
#define IDP3_FS_I_LOW_ENCODING                      0x1E
#define IDP4_FS_I_LOW_ENCODING                      0x1E
#define IDP5_FS_I_LOW_ENCODING                      0x1E
#define IDP6_FS_I_LOW_ENCODING                      0x1E
#define IDP7_FS_I_LOW_ENCODING                      0x1E

#define SPORT0_FS_I_HIGH_ENCODING                   0x1F
#define SPORT1_FS_I_HIGH_ENCODING                   0x1F
#define SPORT2_FS_I_HIGH_ENCODING                   0x1F
#define SPORT3_FS_I_HIGH_ENCODING                   0x1F
#define SPORT4_FS_I_HIGH_ENCODING                   0x1F
#define SPORT5_FS_I_HIGH_ENCODING                   0x1F
#define IDP0_FS_I_HIGH_ENCODING                     0x1F
#define PDAP_HOLD_I_HIGH_ENCODING                   0x1F
#define IDP1_FS_I_HIGH_ENCODING                     0x1F
#define IDP2_FS_I_HIGH_ENCODING                     0x1F
#define IDP3_FS_I_HIGH_ENCODING                     0x1F
#define IDP4_FS_I_HIGH_ENCODING                     0x1F
#define IDP5_FS_I_HIGH_ENCODING                     0x1F
#define IDP6_FS_I_HIGH_ENCODING                     0x1F
#define IDP7_FS_I_HIGH_ENCODING                     0x1F



//------------------------------------------------------------------------------
//  Group C: Register associations
//------------------------------------------------------------------------------

#define SPORT0_FS_I_DAI_PB01_O_REG        0x2450    /* SRU_FS0 */
#define SPORT1_FS_I_DAI_PB01_O_REG        0x2450    /* SRU_FS0 */
#define SPORT2_FS_I_DAI_PB01_O_REG        0x2450    /* SRU_FS0 */
#define SPORT3_FS_I_DAI_PB01_O_REG        0x2450    /* SRU_FS0 */
#define SPORT4_FS_I_DAI_PB01_O_REG        0x2450    /* SRU_FS0 */
#define SPORT5_FS_I_DAI_PB01_O_REG        0x2450    /* SRU_FS0 */
#define IDP0_FS_I_DAI_PB01_O_REG          0x2452    /* SRU_FS1 */
#define PDAP_HOLD_I_DAI_PB01_O_REG        0x2452    /* SRU_FS1 */
#define IDP1_FS_I_DAI_PB01_O_REG          0x2452    /* SRU_FS1 */
#define IDP2_FS_I_DAI_PB01_O_REG          0x2452    /* SRU_FS1 */
#define IDP3_FS_I_DAI_PB01_O_REG          0x2453    /* SRU_FS2 */
#define IDP4_FS_I_DAI_PB01_O_REG          0x2453    /* SRU_FS2 */
#define IDP5_FS_I_DAI_PB01_O_REG          0x2453    /* SRU_FS2 */
#define IDP6_FS_I_DAI_PB01_O_REG          0x2453    /* SRU_FS2 */
#define IDP7_FS_I_DAI_PB01_O_REG          0x2453    /* SRU_FS2 */

#define SPORT0_FS_I_DAI_PB02_O_REG        0x2450    /* SRU_FS0 */
#define SPORT1_FS_I_DAI_PB02_O_REG        0x2450    /* SRU_FS0 */
#define SPORT2_FS_I_DAI_PB02_O_REG        0x2450    /* SRU_FS0 */
#define SPORT3_FS_I_DAI_PB02_O_REG        0x2450    /* SRU_FS0 */
#define SPORT4_FS_I_DAI_PB02_O_REG        0x2450    /* SRU_FS0 */
#define SPORT5_FS_I_DAI_PB02_O_REG        0x2450    /* SRU_FS0 */
#define IDP0_FS_I_DAI_PB02_O_REG          0x2452    /* SRU_FS1 */
#define PDAP_HOLD_I_DAI_PB02_O_REG        0x2452    /* SRU_FS1 */
#define IDP1_FS_I_DAI_PB02_O_REG          0x2452    /* SRU_FS1 */
#define IDP2_FS_I_DAI_PB02_O_REG          0x2452    /* SRU_FS1 */
#define IDP3_FS_I_DAI_PB02_O_REG          0x2453    /* SRU_FS2 */
#define IDP4_FS_I_DAI_PB02_O_REG          0x2453    /* SRU_FS2 */
#define IDP5_FS_I_DAI_PB02_O_REG          0x2453    /* SRU_FS2 */
#define IDP6_FS_I_DAI_PB02_O_REG          0x2453    /* SRU_FS2 */
#define IDP7_FS_I_DAI_PB02_O_REG          0x2453    /* SRU_FS2 */

#define SPORT0_FS_I_DAI_PB03_O_REG        0x2450    /* SRU_FS0 */
#define SPORT1_FS_I_DAI_PB03_O_REG        0x2450    /* SRU_FS0 */
#define SPORT2_FS_I_DAI_PB03_O_REG        0x2450    /* SRU_FS0 */
#define SPORT3_FS_I_DAI_PB03_O_REG        0x2450    /* SRU_FS0 */
#define SPORT4_FS_I_DAI_PB03_O_REG        0x2450    /* SRU_FS0 */
#define SPORT5_FS_I_DAI_PB03_O_REG        0x2450    /* SRU_FS0 */
#define IDP0_FS_I_DAI_PB03_O_REG          0x2452    /* SRU_FS1 */
#define PDAP_HOLD_I_DAI_PB03_O_REG        0x2452    /* SRU_FS1 */
#define IDP1_FS_I_DAI_PB03_O_REG          0x2452    /* SRU_FS1 */
#define IDP2_FS_I_DAI_PB03_O_REG          0x2452    /* SRU_FS1 */
#define IDP3_FS_I_DAI_PB03_O_REG          0x2453    /* SRU_FS2 */
#define IDP4_FS_I_DAI_PB03_O_REG          0x2453    /* SRU_FS2 */
#define IDP5_FS_I_DAI_PB03_O_REG          0x2453    /* SRU_FS2 */
#define IDP6_FS_I_DAI_PB03_O_REG          0x2453    /* SRU_FS2 */
#define IDP7_FS_I_DAI_PB03_O_REG          0x2453    /* SRU_FS2 */

#define SPORT0_FS_I_DAI_PB04_O_REG        0x2450    /* SRU_FS0 */
#define SPORT1_FS_I_DAI_PB04_O_REG        0x2450    /* SRU_FS0 */
#define SPORT2_FS_I_DAI_PB04_O_REG        0x2450    /* SRU_FS0 */
#define SPORT3_FS_I_DAI_PB04_O_REG        0x2450    /* SRU_FS0 */
#define SPORT4_FS_I_DAI_PB04_O_REG        0x2450    /* SRU_FS0 */
#define SPORT5_FS_I_DAI_PB04_O_REG        0x2450    /* SRU_FS0 */
#define IDP0_FS_I_DAI_PB04_O_REG          0x2452    /* SRU_FS1 */
#define PDAP_HOLD_I_DAI_PB04_O_REG        0x2452    /* SRU_FS1 */
#define IDP1_FS_I_DAI_PB04_O_REG          0x2452    /* SRU_FS1 */
#define IDP2_FS_I_DAI_PB04_O_REG          0x2452    /* SRU_FS1 */
#define IDP3_FS_I_DAI_PB04_O_REG          0x2453    /* SRU_FS2 */
#define IDP4_FS_I_DAI_PB04_O_REG          0x2453    /* SRU_FS2 */
#define IDP5_FS_I_DAI_PB04_O_REG          0x2453    /* SRU_FS2 */
#define IDP6_FS_I_DAI_PB04_O_REG          0x2453    /* SRU_FS2 */
#define IDP7_FS_I_DAI_PB04_O_REG          0x2453    /* SRU_FS2 */

#define SPORT0_FS_I_DAI_PB05_O_REG        0x2450    /* SRU_FS0 */
#define SPORT1_FS_I_DAI_PB05_O_REG        0x2450    /* SRU_FS0 */
#define SPORT2_FS_I_DAI_PB05_O_REG        0x2450    /* SRU_FS0 */
#define SPORT3_FS_I_DAI_PB05_O_REG        0x2450    /* SRU_FS0 */
#define SPORT4_FS_I_DAI_PB05_O_REG        0x2450    /* SRU_FS0 */
#define SPORT5_FS_I_DAI_PB05_O_REG        0x2450    /* SRU_FS0 */
#define IDP0_FS_I_DAI_PB05_O_REG          0x2452    /* SRU_FS1 */
#define PDAP_HOLD_I_DAI_PB05_O_REG        0x2452    /* SRU_FS1 */
#define IDP1_FS_I_DAI_PB05_O_REG          0x2452    /* SRU_FS1 */
#define IDP2_FS_I_DAI_PB05_O_REG          0x2452    /* SRU_FS1 */
#define IDP3_FS_I_DAI_PB05_O_REG          0x2453    /* SRU_FS2 */
#define IDP4_FS_I_DAI_PB05_O_REG          0x2453    /* SRU_FS2 */
#define IDP5_FS_I_DAI_PB05_O_REG          0x2453    /* SRU_FS2 */
#define IDP6_FS_I_DAI_PB05_O_REG          0x2453    /* SRU_FS2 */
#define IDP7_FS_I_DAI_PB05_O_REG          0x2453    /* SRU_FS2 */

#define SPORT0_FS_I_DAI_PB06_O_REG        0x2450    /* SRU_FS0 */
#define SPORT1_FS_I_DAI_PB06_O_REG        0x2450    /* SRU_FS0 */
#define SPORT2_FS_I_DAI_PB06_O_REG        0x2450    /* SRU_FS0 */
#define SPORT3_FS_I_DAI_PB06_O_REG        0x2450    /* SRU_FS0 */
#define SPORT4_FS_I_DAI_PB06_O_REG        0x2450    /* SRU_FS0 */
#define SPORT5_FS_I_DAI_PB06_O_REG        0x2450    /* SRU_FS0 */
#define IDP0_FS_I_DAI_PB06_O_REG          0x2452    /* SRU_FS1 */
#define PDAP_HOLD_I_DAI_PB06_O_REG        0x2452    /* SRU_FS1 */
#define IDP1_FS_I_DAI_PB06_O_REG          0x2452    /* SRU_FS1 */
#define IDP2_FS_I_DAI_PB06_O_REG          0x2452    /* SRU_FS1 */
#define IDP3_FS_I_DAI_PB06_O_REG          0x2453    /* SRU_FS2 */
#define IDP4_FS_I_DAI_PB06_O_REG          0x2453    /* SRU_FS2 */
#define IDP5_FS_I_DAI_PB06_O_REG          0x2453    /* SRU_FS2 */
#define IDP6_FS_I_DAI_PB06_O_REG          0x2453    /* SRU_FS2 */
#define IDP7_FS_I_DAI_PB06_O_REG          0x2453    /* SRU_FS2 */

#define SPORT0_FS_I_DAI_PB07_O_REG        0x2450    /* SRU_FS0 */
#define SPORT1_FS_I_DAI_PB07_O_REG        0x2450    /* SRU_FS0 */
#define SPORT2_FS_I_DAI_PB07_O_REG        0x2450    /* SRU_FS0 */
#define SPORT3_FS_I_DAI_PB07_O_REG        0x2450    /* SRU_FS0 */
#define SPORT4_FS_I_DAI_PB07_O_REG        0x2450    /* SRU_FS0 */
#define SPORT5_FS_I_DAI_PB07_O_REG        0x2450    /* SRU_FS0 */
#define IDP0_FS_I_DAI_PB07_O_REG          0x2452    /* SRU_FS1 */
#define PDAP_HOLD_I_DAI_PB07_O_REG        0x2452    /* SRU_FS1 */
#define IDP1_FS_I_DAI_PB07_O_REG          0x2452    /* SRU_FS1 */
#define IDP2_FS_I_DAI_PB07_O_REG          0x2452    /* SRU_FS1 */
#define IDP3_FS_I_DAI_PB07_O_REG          0x2453    /* SRU_FS2 */
#define IDP4_FS_I_DAI_PB07_O_REG          0x2453    /* SRU_FS2 */
#define IDP5_FS_I_DAI_PB07_O_REG          0x2453    /* SRU_FS2 */
#define IDP6_FS_I_DAI_PB07_O_REG          0x2453    /* SRU_FS2 */
#define IDP7_FS_I_DAI_PB07_O_REG          0x2453    /* SRU_FS2 */

#define SPORT0_FS_I_DAI_PB08_O_REG        0x2450    /* SRU_FS0 */
#define SPORT1_FS_I_DAI_PB08_O_REG        0x2450    /* SRU_FS0 */
#define SPORT2_FS_I_DAI_PB08_O_REG        0x2450    /* SRU_FS0 */
#define SPORT3_FS_I_DAI_PB08_O_REG        0x2450    /* SRU_FS0 */
#define SPORT4_FS_I_DAI_PB08_O_REG        0x2450    /* SRU_FS0 */
#define SPORT5_FS_I_DAI_PB08_O_REG        0x2450    /* SRU_FS0 */
#define IDP0_FS_I_DAI_PB08_O_REG          0x2452    /* SRU_FS1 */
#define PDAP_HOLD_I_DAI_PB08_O_REG        0x2452    /* SRU_FS1 */
#define IDP1_FS_I_DAI_PB08_O_REG          0x2452    /* SRU_FS1 */
#define IDP2_FS_I_DAI_PB08_O_REG          0x2452    /* SRU_FS1 */
#define IDP3_FS_I_DAI_PB08_O_REG          0x2453    /* SRU_FS2 */
#define IDP4_FS_I_DAI_PB08_O_REG          0x2453    /* SRU_FS2 */
#define IDP5_FS_I_DAI_PB08_O_REG          0x2453    /* SRU_FS2 */
#define IDP6_FS_I_DAI_PB08_O_REG          0x2453    /* SRU_FS2 */
#define IDP7_FS_I_DAI_PB08_O_REG          0x2453    /* SRU_FS2 */

#define SPORT0_FS_I_DAI_PB09_O_REG        0x2450    /* SRU_FS0 */
#define SPORT1_FS_I_DAI_PB09_O_REG        0x2450    /* SRU_FS0 */
#define SPORT2_FS_I_DAI_PB09_O_REG        0x2450    /* SRU_FS0 */
#define SPORT3_FS_I_DAI_PB09_O_REG        0x2450    /* SRU_FS0 */
#define SPORT4_FS_I_DAI_PB09_O_REG        0x2450    /* SRU_FS0 */
#define SPORT5_FS_I_DAI_PB09_O_REG        0x2450    /* SRU_FS0 */
#define IDP0_FS_I_DAI_PB09_O_REG          0x2452    /* SRU_FS1 */
#define PDAP_HOLD_I_DAI_PB09_O_REG        0x2452    /* SRU_FS1 */
#define IDP1_FS_I_DAI_PB09_O_REG          0x2452    /* SRU_FS1 */
#define IDP2_FS_I_DAI_PB09_O_REG          0x2452    /* SRU_FS1 */
#define IDP3_FS_I_DAI_PB09_O_REG          0x2453    /* SRU_FS2 */
#define IDP4_FS_I_DAI_PB09_O_REG          0x2453    /* SRU_FS2 */
#define IDP5_FS_I_DAI_PB09_O_REG          0x2453    /* SRU_FS2 */
#define IDP6_FS_I_DAI_PB09_O_REG          0x2453    /* SRU_FS2 */
#define IDP7_FS_I_DAI_PB09_O_REG          0x2453    /* SRU_FS2 */

#define SPORT0_FS_I_DAI_PB10_O_REG        0x2450    /* SRU_FS0 */
#define SPORT1_FS_I_DAI_PB10_O_REG        0x2450    /* SRU_FS0 */
#define SPORT2_FS_I_DAI_PB10_O_REG        0x2450    /* SRU_FS0 */
#define SPORT3_FS_I_DAI_PB10_O_REG        0x2450    /* SRU_FS0 */
#define SPORT4_FS_I_DAI_PB10_O_REG        0x2450    /* SRU_FS0 */
#define SPORT5_FS_I_DAI_PB10_O_REG        0x2450    /* SRU_FS0 */
#define IDP0_FS_I_DAI_PB10_O_REG          0x2452    /* SRU_FS1 */
#define PDAP_HOLD_I_DAI_PB10_O_REG        0x2452    /* SRU_FS1 */
#define IDP1_FS_I_DAI_PB10_O_REG          0x2452    /* SRU_FS1 */
#define IDP2_FS_I_DAI_PB10_O_REG          0x2452    /* SRU_FS1 */
#define IDP3_FS_I_DAI_PB10_O_REG          0x2453    /* SRU_FS2 */
#define IDP4_FS_I_DAI_PB10_O_REG          0x2453    /* SRU_FS2 */
#define IDP5_FS_I_DAI_PB10_O_REG          0x2453    /* SRU_FS2 */
#define IDP6_FS_I_DAI_PB10_O_REG          0x2453    /* SRU_FS2 */
#define IDP7_FS_I_DAI_PB10_O_REG          0x2453    /* SRU_FS2 */

#define SPORT0_FS_I_DAI_PB11_O_REG        0x2450    /* SRU_FS0 */
#define SPORT1_FS_I_DAI_PB11_O_REG        0x2450    /* SRU_FS0 */
#define SPORT2_FS_I_DAI_PB11_O_REG        0x2450    /* SRU_FS0 */
#define SPORT3_FS_I_DAI_PB11_O_REG        0x2450    /* SRU_FS0 */
#define SPORT4_FS_I_DAI_PB11_O_REG        0x2450    /* SRU_FS0 */
#define SPORT5_FS_I_DAI_PB11_O_REG        0x2450    /* SRU_FS0 */
#define IDP0_FS_I_DAI_PB11_O_REG          0x2452    /* SRU_FS1 */
#define PDAP_HOLD_I_DAI_PB11_O_REG        0x2452    /* SRU_FS1 */
#define IDP1_FS_I_DAI_PB11_O_REG          0x2452    /* SRU_FS1 */
#define IDP2_FS_I_DAI_PB11_O_REG          0x2452    /* SRU_FS1 */
#define IDP3_FS_I_DAI_PB11_O_REG          0x2453    /* SRU_FS2 */
#define IDP4_FS_I_DAI_PB11_O_REG          0x2453    /* SRU_FS2 */
#define IDP5_FS_I_DAI_PB11_O_REG          0x2453    /* SRU_FS2 */
#define IDP6_FS_I_DAI_PB11_O_REG          0x2453    /* SRU_FS2 */
#define IDP7_FS_I_DAI_PB11_O_REG          0x2453    /* SRU_FS2 */

#define SPORT0_FS_I_DAI_PB12_O_REG        0x2450    /* SRU_FS0 */
#define SPORT1_FS_I_DAI_PB12_O_REG        0x2450    /* SRU_FS0 */
#define SPORT2_FS_I_DAI_PB12_O_REG        0x2450    /* SRU_FS0 */
#define SPORT3_FS_I_DAI_PB12_O_REG        0x2450    /* SRU_FS0 */
#define SPORT4_FS_I_DAI_PB12_O_REG        0x2450    /* SRU_FS0 */
#define SPORT5_FS_I_DAI_PB12_O_REG        0x2450    /* SRU_FS0 */
#define IDP0_FS_I_DAI_PB12_O_REG          0x2452    /* SRU_FS1 */
#define PDAP_HOLD_I_DAI_PB12_O_REG        0x2452    /* SRU_FS1 */
#define IDP1_FS_I_DAI_PB12_O_REG          0x2452    /* SRU_FS1 */
#define IDP2_FS_I_DAI_PB12_O_REG          0x2452    /* SRU_FS1 */
#define IDP3_FS_I_DAI_PB12_O_REG          0x2453    /* SRU_FS2 */
#define IDP4_FS_I_DAI_PB12_O_REG          0x2453    /* SRU_FS2 */
#define IDP5_FS_I_DAI_PB12_O_REG          0x2453    /* SRU_FS2 */
#define IDP6_FS_I_DAI_PB12_O_REG          0x2453    /* SRU_FS2 */
#define IDP7_FS_I_DAI_PB12_O_REG          0x2453    /* SRU_FS2 */

#define SPORT0_FS_I_DAI_PB13_O_REG        0x2450    /* SRU_FS0 */
#define SPORT1_FS_I_DAI_PB13_O_REG        0x2450    /* SRU_FS0 */
#define SPORT2_FS_I_DAI_PB13_O_REG        0x2450    /* SRU_FS0 */
#define SPORT3_FS_I_DAI_PB13_O_REG        0x2450    /* SRU_FS0 */
#define SPORT4_FS_I_DAI_PB13_O_REG        0x2450    /* SRU_FS0 */
#define SPORT5_FS_I_DAI_PB13_O_REG        0x2450    /* SRU_FS0 */
#define IDP0_FS_I_DAI_PB13_O_REG          0x2452    /* SRU_FS1 */
#define PDAP_HOLD_I_DAI_PB13_O_REG        0x2452    /* SRU_FS1 */
#define IDP1_FS_I_DAI_PB13_O_REG          0x2452    /* SRU_FS1 */
#define IDP2_FS_I_DAI_PB13_O_REG          0x2452    /* SRU_FS1 */
#define IDP3_FS_I_DAI_PB13_O_REG          0x2453    /* SRU_FS2 */
#define IDP4_FS_I_DAI_PB13_O_REG          0x2453    /* SRU_FS2 */
#define IDP5_FS_I_DAI_PB13_O_REG          0x2453    /* SRU_FS2 */
#define IDP6_FS_I_DAI_PB13_O_REG          0x2453    /* SRU_FS2 */
#define IDP7_FS_I_DAI_PB13_O_REG          0x2453    /* SRU_FS2 */

#define SPORT0_FS_I_DAI_PB14_O_REG        0x2450    /* SRU_FS0 */
#define SPORT1_FS_I_DAI_PB14_O_REG        0x2450    /* SRU_FS0 */
#define SPORT2_FS_I_DAI_PB14_O_REG        0x2450    /* SRU_FS0 */
#define SPORT3_FS_I_DAI_PB14_O_REG        0x2450    /* SRU_FS0 */
#define SPORT4_FS_I_DAI_PB14_O_REG        0x2450    /* SRU_FS0 */
#define SPORT5_FS_I_DAI_PB14_O_REG        0x2450    /* SRU_FS0 */
#define IDP0_FS_I_DAI_PB14_O_REG          0x2452    /* SRU_FS1 */
#define PDAP_HOLD_I_DAI_PB14_O_REG        0x2452    /* SRU_FS1 */
#define IDP1_FS_I_DAI_PB14_O_REG          0x2452    /* SRU_FS1 */
#define IDP2_FS_I_DAI_PB14_O_REG          0x2452    /* SRU_FS1 */
#define IDP3_FS_I_DAI_PB14_O_REG          0x2453    /* SRU_FS2 */
#define IDP4_FS_I_DAI_PB14_O_REG          0x2453    /* SRU_FS2 */
#define IDP5_FS_I_DAI_PB14_O_REG          0x2453    /* SRU_FS2 */
#define IDP6_FS_I_DAI_PB14_O_REG          0x2453    /* SRU_FS2 */
#define IDP7_FS_I_DAI_PB14_O_REG          0x2453    /* SRU_FS2 */

#define SPORT0_FS_I_DAI_PB15_O_REG        0x2450    /* SRU_FS0 */
#define SPORT1_FS_I_DAI_PB15_O_REG        0x2450    /* SRU_FS0 */
#define SPORT2_FS_I_DAI_PB15_O_REG        0x2450    /* SRU_FS0 */
#define SPORT3_FS_I_DAI_PB15_O_REG        0x2450    /* SRU_FS0 */
#define SPORT4_FS_I_DAI_PB15_O_REG        0x2450    /* SRU_FS0 */
#define SPORT5_FS_I_DAI_PB15_O_REG        0x2450    /* SRU_FS0 */
#define IDP0_FS_I_DAI_PB15_O_REG          0x2452    /* SRU_FS1 */
#define PDAP_HOLD_I_DAI_PB15_O_REG        0x2452    /* SRU_FS1 */
#define IDP1_FS_I_DAI_PB15_O_REG          0x2452    /* SRU_FS1 */
#define IDP2_FS_I_DAI_PB15_O_REG          0x2452    /* SRU_FS1 */
#define IDP3_FS_I_DAI_PB15_O_REG          0x2453    /* SRU_FS2 */
#define IDP4_FS_I_DAI_PB15_O_REG          0x2453    /* SRU_FS2 */
#define IDP5_FS_I_DAI_PB15_O_REG          0x2453    /* SRU_FS2 */
#define IDP6_FS_I_DAI_PB15_O_REG          0x2453    /* SRU_FS2 */
#define IDP7_FS_I_DAI_PB15_O_REG          0x2453    /* SRU_FS2 */

#define SPORT0_FS_I_DAI_PB16_O_REG        0x2450    /* SRU_FS0 */
#define SPORT1_FS_I_DAI_PB16_O_REG        0x2450    /* SRU_FS0 */
#define SPORT2_FS_I_DAI_PB16_O_REG        0x2450    /* SRU_FS0 */
#define SPORT3_FS_I_DAI_PB16_O_REG        0x2450    /* SRU_FS0 */
#define SPORT4_FS_I_DAI_PB16_O_REG        0x2450    /* SRU_FS0 */
#define SPORT5_FS_I_DAI_PB16_O_REG        0x2450    /* SRU_FS0 */
#define IDP0_FS_I_DAI_PB16_O_REG          0x2452    /* SRU_FS1 */
#define PDAP_HOLD_I_DAI_PB16_O_REG        0x2452    /* SRU_FS1 */
#define IDP1_FS_I_DAI_PB16_O_REG          0x2452    /* SRU_FS1 */
#define IDP2_FS_I_DAI_PB16_O_REG          0x2452    /* SRU_FS1 */
#define IDP3_FS_I_DAI_PB16_O_REG          0x2453    /* SRU_FS2 */
#define IDP4_FS_I_DAI_PB16_O_REG          0x2453    /* SRU_FS2 */
#define IDP5_FS_I_DAI_PB16_O_REG          0x2453    /* SRU_FS2 */
#define IDP6_FS_I_DAI_PB16_O_REG          0x2453    /* SRU_FS2 */
#define IDP7_FS_I_DAI_PB16_O_REG          0x2453    /* SRU_FS2 */

#define SPORT0_FS_I_DAI_PB17_O_REG        0x2450    /* SRU_FS0 */
#define SPORT1_FS_I_DAI_PB17_O_REG        0x2450    /* SRU_FS0 */
#define SPORT2_FS_I_DAI_PB17_O_REG        0x2450    /* SRU_FS0 */
#define SPORT3_FS_I_DAI_PB17_O_REG        0x2450    /* SRU_FS0 */
#define SPORT4_FS_I_DAI_PB17_O_REG        0x2450    /* SRU_FS0 */
#define SPORT5_FS_I_DAI_PB17_O_REG        0x2450    /* SRU_FS0 */
#define IDP0_FS_I_DAI_PB17_O_REG          0x2452    /* SRU_FS1 */
#define PDAP_HOLD_I_DAI_PB17_O_REG        0x2452    /* SRU_FS1 */
#define IDP1_FS_I_DAI_PB17_O_REG          0x2452    /* SRU_FS1 */
#define IDP2_FS_I_DAI_PB17_O_REG          0x2452    /* SRU_FS1 */
#define IDP3_FS_I_DAI_PB17_O_REG          0x2453    /* SRU_FS2 */
#define IDP4_FS_I_DAI_PB17_O_REG          0x2453    /* SRU_FS2 */
#define IDP5_FS_I_DAI_PB17_O_REG          0x2453    /* SRU_FS2 */
#define IDP6_FS_I_DAI_PB17_O_REG          0x2453    /* SRU_FS2 */
#define IDP7_FS_I_DAI_PB17_O_REG          0x2453    /* SRU_FS2 */

#define SPORT0_FS_I_DAI_PB18_O_REG        0x2450    /* SRU_FS0 */
#define SPORT1_FS_I_DAI_PB18_O_REG        0x2450    /* SRU_FS0 */
#define SPORT2_FS_I_DAI_PB18_O_REG        0x2450    /* SRU_FS0 */
#define SPORT3_FS_I_DAI_PB18_O_REG        0x2450    /* SRU_FS0 */
#define SPORT4_FS_I_DAI_PB18_O_REG        0x2450    /* SRU_FS0 */
#define SPORT5_FS_I_DAI_PB18_O_REG        0x2450    /* SRU_FS0 */
#define IDP0_FS_I_DAI_PB18_O_REG          0x2452    /* SRU_FS1 */
#define PDAP_HOLD_I_DAI_PB18_O_REG        0x2452    /* SRU_FS1 */
#define IDP1_FS_I_DAI_PB18_O_REG          0x2452    /* SRU_FS1 */
#define IDP2_FS_I_DAI_PB18_O_REG          0x2452    /* SRU_FS1 */
#define IDP3_FS_I_DAI_PB18_O_REG          0x2453    /* SRU_FS2 */
#define IDP4_FS_I_DAI_PB18_O_REG          0x2453    /* SRU_FS2 */
#define IDP5_FS_I_DAI_PB18_O_REG          0x2453    /* SRU_FS2 */
#define IDP6_FS_I_DAI_PB18_O_REG          0x2453    /* SRU_FS2 */
#define IDP7_FS_I_DAI_PB18_O_REG          0x2453    /* SRU_FS2 */

#define SPORT0_FS_I_DAI_PB19_O_REG        0x2450    /* SRU_FS0 */
#define SPORT1_FS_I_DAI_PB19_O_REG        0x2450    /* SRU_FS0 */
#define SPORT2_FS_I_DAI_PB19_O_REG        0x2450    /* SRU_FS0 */
#define SPORT3_FS_I_DAI_PB19_O_REG        0x2450    /* SRU_FS0 */
#define SPORT4_FS_I_DAI_PB19_O_REG        0x2450    /* SRU_FS0 */
#define SPORT5_FS_I_DAI_PB19_O_REG        0x2450    /* SRU_FS0 */
#define IDP0_FS_I_DAI_PB19_O_REG          0x2452    /* SRU_FS1 */
#define PDAP_HOLD_I_DAI_PB19_O_REG        0x2452    /* SRU_FS1 */
#define IDP1_FS_I_DAI_PB19_O_REG          0x2452    /* SRU_FS1 */
#define IDP2_FS_I_DAI_PB19_O_REG          0x2452    /* SRU_FS1 */
#define IDP3_FS_I_DAI_PB19_O_REG          0x2453    /* SRU_FS2 */
#define IDP4_FS_I_DAI_PB19_O_REG          0x2453    /* SRU_FS2 */
#define IDP5_FS_I_DAI_PB19_O_REG          0x2453    /* SRU_FS2 */
#define IDP6_FS_I_DAI_PB19_O_REG          0x2453    /* SRU_FS2 */
#define IDP7_FS_I_DAI_PB19_O_REG          0x2453    /* SRU_FS2 */

#define SPORT0_FS_I_DAI_PB20_O_REG        0x2450    /* SRU_FS0 */
#define SPORT1_FS_I_DAI_PB20_O_REG        0x2450    /* SRU_FS0 */
#define SPORT2_FS_I_DAI_PB20_O_REG        0x2450    /* SRU_FS0 */
#define SPORT3_FS_I_DAI_PB20_O_REG        0x2450    /* SRU_FS0 */
#define SPORT4_FS_I_DAI_PB20_O_REG        0x2450    /* SRU_FS0 */
#define SPORT5_FS_I_DAI_PB20_O_REG        0x2450    /* SRU_FS0 */
#define IDP0_FS_I_DAI_PB20_O_REG          0x2452    /* SRU_FS1 */
#define PDAP_HOLD_I_DAI_PB20_O_REG        0x2452    /* SRU_FS1 */
#define IDP1_FS_I_DAI_PB20_O_REG          0x2452    /* SRU_FS1 */
#define IDP2_FS_I_DAI_PB20_O_REG          0x2452    /* SRU_FS1 */
#define IDP3_FS_I_DAI_PB20_O_REG          0x2453    /* SRU_FS2 */
#define IDP4_FS_I_DAI_PB20_O_REG          0x2453    /* SRU_FS2 */
#define IDP5_FS_I_DAI_PB20_O_REG          0x2453    /* SRU_FS2 */
#define IDP6_FS_I_DAI_PB20_O_REG          0x2453    /* SRU_FS2 */
#define IDP7_FS_I_DAI_PB20_O_REG          0x2453    /* SRU_FS2 */

#define SPORT0_FS_I_SPORT0_FS_O_REG       0x2450    /* SRU_FS0 */
#define SPORT1_FS_I_SPORT0_FS_O_REG       0x2450    /* SRU_FS0 */
#define SPORT2_FS_I_SPORT0_FS_O_REG       0x2450    /* SRU_FS0 */
#define SPORT3_FS_I_SPORT0_FS_O_REG       0x2450    /* SRU_FS0 */
#define SPORT4_FS_I_SPORT0_FS_O_REG       0x2450    /* SRU_FS0 */
#define SPORT5_FS_I_SPORT0_FS_O_REG       0x2450    /* SRU_FS0 */
#define IDP0_FS_I_SPORT0_FS_O_REG         0x2452    /* SRU_FS1 */
#define PDAP_HOLD_I_SPORT0_FS_O_REG       0x2452    /* SRU_FS1 */
#define IDP1_FS_I_SPORT0_FS_O_REG         0x2452    /* SRU_FS1 */
#define IDP2_FS_I_SPORT0_FS_O_REG         0x2452    /* SRU_FS1 */
#define IDP3_FS_I_SPORT0_FS_O_REG         0x2453    /* SRU_FS2 */
#define IDP4_FS_I_SPORT0_FS_O_REG         0x2453    /* SRU_FS2 */
#define IDP5_FS_I_SPORT0_FS_O_REG         0x2453    /* SRU_FS2 */
#define IDP6_FS_I_SPORT0_FS_O_REG         0x2453    /* SRU_FS2 */
#define IDP7_FS_I_SPORT0_FS_O_REG         0x2453    /* SRU_FS2 */

#define SPORT0_FS_I_SPORT1_FS_O_REG       0x2450    /* SRU_FS0 */
#define SPORT1_FS_I_SPORT1_FS_O_REG       0x2450    /* SRU_FS0 */
#define SPORT2_FS_I_SPORT1_FS_O_REG       0x2450    /* SRU_FS0 */
#define SPORT3_FS_I_SPORT1_FS_O_REG       0x2450    /* SRU_FS0 */
#define SPORT4_FS_I_SPORT1_FS_O_REG       0x2450    /* SRU_FS0 */
#define SPORT5_FS_I_SPORT1_FS_O_REG       0x2450    /* SRU_FS0 */
#define IDP0_FS_I_SPORT1_FS_O_REG         0x2452    /* SRU_FS1 */
#define PDAP_HOLD_I_SPORT1_FS_O_REG       0x2452    /* SRU_FS1 */
#define IDP1_FS_I_SPORT1_FS_O_REG         0x2452    /* SRU_FS1 */
#define IDP2_FS_I_SPORT1_FS_O_REG         0x2452    /* SRU_FS1 */
#define IDP3_FS_I_SPORT1_FS_O_REG         0x2453    /* SRU_FS2 */
#define IDP4_FS_I_SPORT1_FS_O_REG         0x2453    /* SRU_FS2 */
#define IDP5_FS_I_SPORT1_FS_O_REG         0x2453    /* SRU_FS2 */
#define IDP6_FS_I_SPORT1_FS_O_REG         0x2453    /* SRU_FS2 */
#define IDP7_FS_I_SPORT1_FS_O_REG         0x2453    /* SRU_FS2 */


#define SPORT0_FS_I_SPORT2_FS_O_REG       0x2450    /* SRU_FS0 */
#define SPORT1_FS_I_SPORT2_FS_O_REG       0x2450    /* SRU_FS0 */
#define SPORT2_FS_I_SPORT2_FS_O_REG       0x2450    /* SRU_FS0 */
#define SPORT3_FS_I_SPORT2_FS_O_REG       0x2450    /* SRU_FS0 */
#define SPORT4_FS_I_SPORT2_FS_O_REG       0x2450    /* SRU_FS0 */
#define SPORT5_FS_I_SPORT2_FS_O_REG       0x2450    /* SRU_FS0 */
#define IDP0_FS_I_SPORT2_FS_O_REG         0x2452    /* SRU_FS1 */
#define PDAP_HOLD_I_SPORT2_FS_O_REG       0x2452    /* SRU_FS1 */
#define IDP1_FS_I_SPORT2_FS_O_REG         0x2452    /* SRU_FS1 */
#define IDP2_FS_I_SPORT2_FS_O_REG         0x2452    /* SRU_FS1 */
#define IDP3_FS_I_SPORT2_FS_O_REG         0x2453    /* SRU_FS2 */
#define IDP4_FS_I_SPORT2_FS_O_REG         0x2453    /* SRU_FS2 */
#define IDP5_FS_I_SPORT2_FS_O_REG         0x2453    /* SRU_FS2 */
#define IDP6_FS_I_SPORT2_FS_O_REG         0x2453    /* SRU_FS2 */
#define IDP7_FS_I_SPORT2_FS_O_REG         0x2453    /* SRU_FS2 */

#define SPORT0_FS_I_SPORT3_FS_O_REG       0x2450    /* SRU_FS0 */
#define SPORT1_FS_I_SPORT3_FS_O_REG       0x2450    /* SRU_FS0 */
#define SPORT2_FS_I_SPORT3_FS_O_REG       0x2450    /* SRU_FS0 */
#define SPORT3_FS_I_SPORT3_FS_O_REG       0x2450    /* SRU_FS0 */
#define SPORT4_FS_I_SPORT3_FS_O_REG       0x2450    /* SRU_FS0 */
#define SPORT5_FS_I_SPORT3_FS_O_REG       0x2450    /* SRU_FS0 */
#define IDP0_FS_I_SPORT3_FS_O_REG         0x2452    /* SRU_FS1 */
#define PDAP_HOLD_I_SPORT3_FS_O_REG       0x2452    /* SRU_FS1 */
#define IDP1_FS_I_SPORT3_FS_O_REG         0x2452    /* SRU_FS1 */
#define IDP2_FS_I_SPORT3_FS_O_REG         0x2452    /* SRU_FS1 */
#define IDP3_FS_I_SPORT3_FS_O_REG         0x2453    /* SRU_FS2 */
#define IDP4_FS_I_SPORT3_FS_O_REG         0x2453    /* SRU_FS2 */
#define IDP5_FS_I_SPORT3_FS_O_REG         0x2453    /* SRU_FS2 */
#define IDP6_FS_I_SPORT3_FS_O_REG         0x2453    /* SRU_FS2 */
#define IDP7_FS_I_SPORT3_FS_O_REG         0x2453    /* SRU_FS2 */

#define SPORT0_FS_I_SPORT4_FS_O_REG       0x2450    /* SRU_FS0 */
#define SPORT1_FS_I_SPORT4_FS_O_REG       0x2450    /* SRU_FS0 */
#define SPORT2_FS_I_SPORT4_FS_O_REG       0x2450    /* SRU_FS0 */
#define SPORT3_FS_I_SPORT4_FS_O_REG       0x2450    /* SRU_FS0 */
#define SPORT4_FS_I_SPORT4_FS_O_REG       0x2450    /* SRU_FS0 */
#define SPORT5_FS_I_SPORT4_FS_O_REG       0x2450    /* SRU_FS0 */
#define IDP0_FS_I_SPORT4_FS_O_REG         0x2452    /* SRU_FS1 */
#define PDAP_HOLD_I_SPORT4_FS_O_REG       0x2452    /* SRU_FS1 */
#define IDP1_FS_I_SPORT4_FS_O_REG         0x2452    /* SRU_FS1 */
#define IDP2_FS_I_SPORT4_FS_O_REG         0x2452    /* SRU_FS1 */
#define IDP3_FS_I_SPORT4_FS_O_REG         0x2453    /* SRU_FS2 */
#define IDP4_FS_I_SPORT4_FS_O_REG         0x2453    /* SRU_FS2 */
#define IDP5_FS_I_SPORT4_FS_O_REG         0x2453    /* SRU_FS2 */
#define IDP6_FS_I_SPORT4_FS_O_REG         0x2453    /* SRU_FS2 */
#define IDP7_FS_I_SPORT4_FS_O_REG         0x2453    /* SRU_FS2 */

#define SPORT0_FS_I_SPORT5_FS_O_REG       0x2450    /* SRU_FS0 */
#define SPORT1_FS_I_SPORT5_FS_O_REG       0x2450    /* SRU_FS0 */
#define SPORT2_FS_I_SPORT5_FS_O_REG       0x2450    /* SRU_FS0 */
#define SPORT3_FS_I_SPORT5_FS_O_REG       0x2450    /* SRU_FS0 */
#define SPORT4_FS_I_SPORT5_FS_O_REG       0x2450    /* SRU_FS0 */
#define SPORT5_FS_I_SPORT5_FS_O_REG       0x2450    /* SRU_FS0 */
#define IDP0_FS_I_SPORT5_FS_O_REG         0x2452    /* SRU_FS1 */
#define PDAP_HOLD_I_SPORT5_FS_O_REG       0x2452    /* SRU_FS1 */
#define IDP1_FS_I_SPORT5_FS_O_REG         0x2452    /* SRU_FS1 */
#define IDP2_FS_I_SPORT5_FS_O_REG         0x2452    /* SRU_FS1 */
#define IDP3_FS_I_SPORT5_FS_O_REG         0x2453    /* SRU_FS2 */
#define IDP4_FS_I_SPORT5_FS_O_REG         0x2453    /* SRU_FS2 */
#define IDP5_FS_I_SPORT5_FS_O_REG         0x2453    /* SRU_FS2 */
#define IDP6_FS_I_SPORT5_FS_O_REG         0x2453    /* SRU_FS2 */
#define IDP7_FS_I_SPORT5_FS_O_REG         0x2453    /* SRU_FS2 */

#define SPORT0_FS_I_PCG_FSA_O_REG         0x2450    /* SRU_FS0 */
#define SPORT1_FS_I_PCG_FSA_O_REG         0x2450    /* SRU_FS0 */
#define SPORT2_FS_I_PCG_FSA_O_REG         0x2450    /* SRU_FS0 */
#define SPORT3_FS_I_PCG_FSA_O_REG         0x2450    /* SRU_FS0 */
#define SPORT4_FS_I_PCG_FSA_O_REG         0x2450    /* SRU_FS0 */
#define SPORT5_FS_I_PCG_FSA_O_REG         0x2450    /* SRU_FS0 */
#define IDP0_FS_I_PCG_FSA_O_REG           0x2452    /* SRU_FS1 */
#define PDAP_HOLD_I_PCG_FSA_O_REG         0x2452    /* SRU_FS1 */
#define IDP1_FS_I_PCG_FSA_O_REG           0x2452    /* SRU_FS1 */
#define IDP2_FS_I_PCG_FSA_O_REG           0x2452    /* SRU_FS1 */
#define IDP3_FS_I_PCG_FSA_O_REG           0x2453    /* SRU_FS2 */
#define IDP4_FS_I_PCG_FSA_O_REG           0x2453    /* SRU_FS2 */
#define IDP5_FS_I_PCG_FSA_O_REG           0x2453    /* SRU_FS2 */
#define IDP6_FS_I_PCG_FSA_O_REG           0x2453    /* SRU_FS2 */
#define IDP7_FS_I_PCG_FSA_O_REG           0x2453    /* SRU_FS2 */

#define SPORT0_FS_I_PCG_FSB_O_REG         0x2450    /* SRU_FS0 */
#define SPORT1_FS_I_PCG_FSB_O_REG         0x2450    /* SRU_FS0 */
#define SPORT2_FS_I_PCG_FSB_O_REG         0x2450    /* SRU_FS0 */
#define SPORT3_FS_I_PCG_FSB_O_REG         0x2450    /* SRU_FS0 */
#define SPORT4_FS_I_PCG_FSB_O_REG         0x2450    /* SRU_FS0 */
#define SPORT5_FS_I_PCG_FSB_O_REG         0x2450    /* SRU_FS0 */
#define IDP0_FS_I_PCG_FSB_O_REG           0x2452    /* SRU_FS1 */
#define PDAP_HOLD_I_PCG_FSB_O_REG         0x2452    /* SRU_FS1 */
#define IDP1_FS_I_PCG_FSB_O_REG           0x2452    /* SRU_FS1 */
#define IDP2_FS_I_PCG_FSB_O_REG           0x2452    /* SRU_FS1 */
#define IDP3_FS_I_PCG_FSB_O_REG           0x2453    /* SRU_FS2 */
#define IDP4_FS_I_PCG_FSB_O_REG           0x2453    /* SRU_FS2 */
#define IDP5_FS_I_PCG_FSB_O_REG           0x2453    /* SRU_FS2 */
#define IDP6_FS_I_PCG_FSB_O_REG           0x2453    /* SRU_FS2 */
#define IDP7_FS_I_PCG_FSB_O_REG           0x2453    /* SRU_FS2 */

#define SPORT0_FS_I_LOW_REG               0x2450    /* SRU_FS0 */
#define SPORT1_FS_I_LOW_REG               0x2450    /* SRU_FS0 */
#define SPORT2_FS_I_LOW_REG               0x2450    /* SRU_FS0 */
#define SPORT3_FS_I_LOW_REG               0x2450    /* SRU_FS0 */
#define SPORT4_FS_I_LOW_REG               0x2450    /* SRU_FS0 */
#define SPORT5_FS_I_LOW_REG               0x2450    /* SRU_FS0 */
#define IDP0_FS_I_LOW_REG                 0x2452    /* SRU_FS1 */
#define PDAP_HOLD_I_LOW_REG               0x2452    /* SRU_FS1 */
#define IDP1_FS_I_LOW_REG                 0x2452    /* SRU_FS1 */
#define IDP2_FS_I_LOW_REG                 0x2452    /* SRU_FS1 */
#define IDP3_FS_I_LOW_REG                 0x2453    /* SRU_FS2 */
#define IDP4_FS_I_LOW_REG                 0x2453    /* SRU_FS2 */
#define IDP5_FS_I_LOW_REG                 0x2453    /* SRU_FS2 */
#define IDP6_FS_I_LOW_REG                 0x2453    /* SRU_FS2 */
#define IDP7_FS_I_LOW_REG                 0x2453    /* SRU_FS2 */

#define SPORT0_FS_I_HIGH_REG              0x2450    /* SRU_FS0 */
#define SPORT1_FS_I_HIGH_REG              0x2450    /* SRU_FS0 */
#define SPORT2_FS_I_HIGH_REG              0x2450    /* SRU_FS0 */
#define SPORT3_FS_I_HIGH_REG              0x2450    /* SRU_FS0 */
#define SPORT4_FS_I_HIGH_REG              0x2450    /* SRU_FS0 */
#define SPORT5_FS_I_HIGH_REG              0x2450    /* SRU_FS0 */
#define IDP0_FS_I_HIGH_REG                0x2452    /* SRU_FS1 */
#define PDAP_HOLD_I_HIGH_REG              0x2452    /* SRU_FS1 */
#define IDP1_FS_I_HIGH_REG                0x2452    /* SRU_FS1 */
#define IDP2_FS_I_HIGH_REG                0x2452    /* SRU_FS1 */
#define IDP3_FS_I_HIGH_REG                0x2453    /* SRU_FS2 */
#define IDP4_FS_I_HIGH_REG                0x2453    /* SRU_FS2 */
#define IDP5_FS_I_HIGH_REG                0x2453    /* SRU_FS2 */
#define IDP6_FS_I_HIGH_REG                0x2453    /* SRU_FS2 */
#define IDP7_FS_I_HIGH_REG                0x2453    /* SRU_FS2 */





/*============================================================================*
 *                                                                                                                                                    *
 *      GROUP D                                                                   *
 *                                                                                                                                                        *
 *============================================================================*/

//------------------------------------------------------------------------------
//  Group D: Input bitfield masks & shifts
//------------------------------------------------------------------------------

  #define    DAI_PB01_I_MASK                  0xFFFFFFC0
  #define    DAI_PB01_I_SHIFT                 0
  #define    DAI_PB02_I_MASK                  0xFFFFF03F
  #define    DAI_PB02_I_SHIFT                 6
  #define    DAI_PB03_I_MASK                  0xFFFC0FFF
  #define    DAI_PB03_I_SHIFT                 12
  #define    DAI_PB04_I_MASK                  0xFF03FFFF
  #define    DAI_PB04_I_SHIFT                 18
  #define    DAI_PB05_I_MASK                  0xC0FFFFFF
  #define    DAI_PB05_I_SHIFT                 24
  #define    DAI_PB06_I_MASK                  0xFFFFFFC0
  #define    DAI_PB06_I_SHIFT                 0
  #define    DAI_PB07_I_MASK                  0xFFFFF03F
  #define    DAI_PB07_I_SHIFT                 6
  #define    DAI_PB08_I_MASK                  0xFFFC0FFF
  #define    DAI_PB08_I_SHIFT                 12
  #define    DAI_PB09_I_MASK                  0xFF03FFFF
  #define    DAI_PB09_I_SHIFT                 18
  #define    DAI_PB10_I_MASK                  0xC0FFFFFF
  #define    DAI_PB10_I_SHIFT                 24
  #define    DAI_PB11_I_MASK                  0xFFFFFFC0
  #define    DAI_PB11_I_SHIFT                 0
  #define    DAI_PB12_I_MASK                  0xFFFFF03F
  #define    DAI_PB12_I_SHIFT                 6
  #define    DAI_PB13_I_MASK                  0xFFFC0FFF
  #define    DAI_PB13_I_SHIFT                 12
  #define    DAI_PB14_I_MASK                  0xFF03FFFF
  #define    DAI_PB14_I_SHIFT                 18
  #define    DAI_PB15_I_MASK                  0xC0FFFFFF
  #define    DAI_PB15_I_SHIFT                 24
  #define    DAI_PB16_I_MASK                  0xFFFFFFC0
  #define    DAI_PB16_I_SHIFT                 0
  #define    DAI_PB17_I_MASK                  0xFFFFF03F
  #define    DAI_PB17_I_SHIFT                 6
  #define    DAI_PB18_I_MASK                  0xFFFC0FFF
  #define    DAI_PB18_I_SHIFT                 12
  #define    DAI_PB19_I_MASK                  0xFF03FFFF
  #define    DAI_PB19_I_SHIFT                 18
  #define    DAI_PB20_I_MASK                  0xC0FFFFFF
  #define    DAI_PB20_I_SHIFT                 24
  #define    DAI_PB19_INVERT_MASK             0x7FFFFFFF
  #define    DAI_PB19_INVERT_SHIFT            30
  #define    DAI_PB20_INVERT_MASK             0xBFFFFFFF
  #define    DAI_PB20_INVERT_SHIFT            31
  #define    INV_DAI_PB19_MASK                0x7FFFFFFF
  #define    INV_DAI_PB19_SHIFT               30
  #define    INV_DAI_PB20_MASK                0xBFFFFFFF
  #define    INV_DAI_PB20_SHIFT               31







//------------------------------------------------------------------------------
//  Group D: Bitfield encodings
//------------------------------------------------------------------------------

#define DAI_PB01_I_DAI_PB01_O_ENCODING              0x00
#define DAI_PB02_I_DAI_PB01_O_ENCODING              0x00
#define DAI_PB03_I_DAI_PB01_O_ENCODING              0x00
#define DAI_PB04_I_DAI_PB01_O_ENCODING              0x00
#define DAI_PB05_I_DAI_PB01_O_ENCODING              0x00
#define DAI_PB06_I_DAI_PB01_O_ENCODING              0x00
#define DAI_PB07_I_DAI_PB01_O_ENCODING              0x00
#define DAI_PB08_I_DAI_PB01_O_ENCODING              0x00
#define DAI_PB09_I_DAI_PB01_O_ENCODING              0x00
#define DAI_PB10_I_DAI_PB01_O_ENCODING              0x00
#define DAI_PB11_I_DAI_PB01_O_ENCODING              0x00
#define DAI_PB12_I_DAI_PB01_O_ENCODING              0x00
#define DAI_PB13_I_DAI_PB01_O_ENCODING              0x00
#define DAI_PB14_I_DAI_PB01_O_ENCODING              0x00
#define DAI_PB15_I_DAI_PB01_O_ENCODING              0x00
#define DAI_PB16_I_DAI_PB01_O_ENCODING              0x00
#define DAI_PB17_I_DAI_PB01_O_ENCODING              0x00
#define DAI_PB18_I_DAI_PB01_O_ENCODING              0x00
#define DAI_PB19_I_DAI_PB01_O_ENCODING              0x00
#define DAI_PB20_I_DAI_PB01_O_ENCODING              0x00

#define DAI_PB01_I_DAI_PB02_O_ENCODING              0x01
#define DAI_PB02_I_DAI_PB02_O_ENCODING              0x01
#define DAI_PB03_I_DAI_PB02_O_ENCODING              0x01
#define DAI_PB04_I_DAI_PB02_O_ENCODING              0x01
#define DAI_PB05_I_DAI_PB02_O_ENCODING              0x01
#define DAI_PB06_I_DAI_PB02_O_ENCODING              0x01
#define DAI_PB07_I_DAI_PB02_O_ENCODING              0x01
#define DAI_PB08_I_DAI_PB02_O_ENCODING              0x01
#define DAI_PB09_I_DAI_PB02_O_ENCODING              0x01
#define DAI_PB10_I_DAI_PB02_O_ENCODING              0x01
#define DAI_PB11_I_DAI_PB02_O_ENCODING              0x01
#define DAI_PB12_I_DAI_PB02_O_ENCODING              0x01
#define DAI_PB13_I_DAI_PB02_O_ENCODING              0x01
#define DAI_PB14_I_DAI_PB02_O_ENCODING              0x01
#define DAI_PB15_I_DAI_PB02_O_ENCODING              0x01
#define DAI_PB16_I_DAI_PB02_O_ENCODING              0x01
#define DAI_PB17_I_DAI_PB02_O_ENCODING              0x01
#define DAI_PB18_I_DAI_PB02_O_ENCODING              0x01
#define DAI_PB19_I_DAI_PB02_O_ENCODING              0x01
#define DAI_PB20_I_DAI_PB02_O_ENCODING              0x01

#define DAI_PB01_I_DAI_PB03_O_ENCODING              0x02
#define DAI_PB02_I_DAI_PB03_O_ENCODING              0x02
#define DAI_PB03_I_DAI_PB03_O_ENCODING              0x02
#define DAI_PB04_I_DAI_PB03_O_ENCODING              0x02
#define DAI_PB05_I_DAI_PB03_O_ENCODING              0x02
#define DAI_PB06_I_DAI_PB03_O_ENCODING              0x02
#define DAI_PB07_I_DAI_PB03_O_ENCODING              0x02
#define DAI_PB08_I_DAI_PB03_O_ENCODING              0x02
#define DAI_PB09_I_DAI_PB03_O_ENCODING              0x02
#define DAI_PB10_I_DAI_PB03_O_ENCODING              0x02
#define DAI_PB11_I_DAI_PB03_O_ENCODING              0x02
#define DAI_PB12_I_DAI_PB03_O_ENCODING              0x02
#define DAI_PB13_I_DAI_PB03_O_ENCODING              0x02
#define DAI_PB14_I_DAI_PB03_O_ENCODING              0x02
#define DAI_PB15_I_DAI_PB03_O_ENCODING              0x02
#define DAI_PB16_I_DAI_PB03_O_ENCODING              0x02
#define DAI_PB17_I_DAI_PB03_O_ENCODING              0x02
#define DAI_PB18_I_DAI_PB03_O_ENCODING              0x02
#define DAI_PB19_I_DAI_PB03_O_ENCODING              0x02
#define DAI_PB20_I_DAI_PB03_O_ENCODING              0x02

#define DAI_PB01_I_DAI_PB04_O_ENCODING              0x03
#define DAI_PB02_I_DAI_PB04_O_ENCODING              0x03
#define DAI_PB03_I_DAI_PB04_O_ENCODING              0x03
#define DAI_PB04_I_DAI_PB04_O_ENCODING              0x03
#define DAI_PB05_I_DAI_PB04_O_ENCODING              0x03
#define DAI_PB06_I_DAI_PB04_O_ENCODING              0x03
#define DAI_PB07_I_DAI_PB04_O_ENCODING              0x03
#define DAI_PB08_I_DAI_PB04_O_ENCODING              0x03
#define DAI_PB09_I_DAI_PB04_O_ENCODING              0x03
#define DAI_PB10_I_DAI_PB04_O_ENCODING              0x03
#define DAI_PB11_I_DAI_PB04_O_ENCODING              0x03
#define DAI_PB12_I_DAI_PB04_O_ENCODING              0x03
#define DAI_PB13_I_DAI_PB04_O_ENCODING              0x03
#define DAI_PB14_I_DAI_PB04_O_ENCODING              0x03
#define DAI_PB15_I_DAI_PB04_O_ENCODING              0x03
#define DAI_PB16_I_DAI_PB04_O_ENCODING              0x03
#define DAI_PB17_I_DAI_PB04_O_ENCODING              0x03
#define DAI_PB18_I_DAI_PB04_O_ENCODING              0x03
#define DAI_PB19_I_DAI_PB04_O_ENCODING              0x03
#define DAI_PB20_I_DAI_PB04_O_ENCODING              0x03

#define DAI_PB01_I_DAI_PB05_O_ENCODING              0x04
#define DAI_PB02_I_DAI_PB05_O_ENCODING              0x04
#define DAI_PB03_I_DAI_PB05_O_ENCODING              0x04
#define DAI_PB04_I_DAI_PB05_O_ENCODING              0x04
#define DAI_PB05_I_DAI_PB05_O_ENCODING              0x04
#define DAI_PB06_I_DAI_PB05_O_ENCODING              0x04
#define DAI_PB07_I_DAI_PB05_O_ENCODING              0x04
#define DAI_PB08_I_DAI_PB05_O_ENCODING              0x04
#define DAI_PB09_I_DAI_PB05_O_ENCODING              0x04
#define DAI_PB10_I_DAI_PB05_O_ENCODING              0x04
#define DAI_PB11_I_DAI_PB05_O_ENCODING              0x04
#define DAI_PB12_I_DAI_PB05_O_ENCODING              0x04
#define DAI_PB13_I_DAI_PB05_O_ENCODING              0x04
#define DAI_PB14_I_DAI_PB05_O_ENCODING              0x04
#define DAI_PB15_I_DAI_PB05_O_ENCODING              0x04
#define DAI_PB16_I_DAI_PB05_O_ENCODING              0x04
#define DAI_PB17_I_DAI_PB05_O_ENCODING              0x04
#define DAI_PB18_I_DAI_PB05_O_ENCODING              0x04
#define DAI_PB19_I_DAI_PB05_O_ENCODING              0x04
#define DAI_PB20_I_DAI_PB05_O_ENCODING              0x04

#define DAI_PB01_I_DAI_PB06_O_ENCODING              0x05
#define DAI_PB02_I_DAI_PB06_O_ENCODING              0x05
#define DAI_PB03_I_DAI_PB06_O_ENCODING              0x05
#define DAI_PB04_I_DAI_PB06_O_ENCODING              0x05
#define DAI_PB05_I_DAI_PB06_O_ENCODING              0x05
#define DAI_PB06_I_DAI_PB06_O_ENCODING              0x05
#define DAI_PB07_I_DAI_PB06_O_ENCODING              0x05
#define DAI_PB08_I_DAI_PB06_O_ENCODING              0x05
#define DAI_PB09_I_DAI_PB06_O_ENCODING              0x05
#define DAI_PB10_I_DAI_PB06_O_ENCODING              0x05
#define DAI_PB11_I_DAI_PB06_O_ENCODING              0x05
#define DAI_PB12_I_DAI_PB06_O_ENCODING              0x05
#define DAI_PB13_I_DAI_PB06_O_ENCODING              0x05
#define DAI_PB14_I_DAI_PB06_O_ENCODING              0x05
#define DAI_PB15_I_DAI_PB06_O_ENCODING              0x05
#define DAI_PB16_I_DAI_PB06_O_ENCODING              0x05
#define DAI_PB17_I_DAI_PB06_O_ENCODING              0x05
#define DAI_PB18_I_DAI_PB06_O_ENCODING              0x05
#define DAI_PB19_I_DAI_PB06_O_ENCODING              0x05
#define DAI_PB20_I_DAI_PB06_O_ENCODING              0x05

#define DAI_PB01_I_DAI_PB07_O_ENCODING              0x06
#define DAI_PB02_I_DAI_PB07_O_ENCODING              0x06
#define DAI_PB03_I_DAI_PB07_O_ENCODING              0x06
#define DAI_PB04_I_DAI_PB07_O_ENCODING              0x06
#define DAI_PB05_I_DAI_PB07_O_ENCODING              0x06
#define DAI_PB06_I_DAI_PB07_O_ENCODING              0x06
#define DAI_PB07_I_DAI_PB07_O_ENCODING              0x06
#define DAI_PB08_I_DAI_PB07_O_ENCODING              0x06
#define DAI_PB09_I_DAI_PB07_O_ENCODING              0x06
#define DAI_PB10_I_DAI_PB07_O_ENCODING              0x06
#define DAI_PB11_I_DAI_PB07_O_ENCODING              0x06
#define DAI_PB12_I_DAI_PB07_O_ENCODING              0x06
#define DAI_PB13_I_DAI_PB07_O_ENCODING              0x06
#define DAI_PB14_I_DAI_PB07_O_ENCODING              0x06
#define DAI_PB15_I_DAI_PB07_O_ENCODING              0x06
#define DAI_PB16_I_DAI_PB07_O_ENCODING              0x06
#define DAI_PB17_I_DAI_PB07_O_ENCODING              0x06
#define DAI_PB18_I_DAI_PB07_O_ENCODING              0x06
#define DAI_PB19_I_DAI_PB07_O_ENCODING              0x06
#define DAI_PB20_I_DAI_PB07_O_ENCODING              0x06

#define DAI_PB01_I_DAI_PB08_O_ENCODING              0x07
#define DAI_PB02_I_DAI_PB08_O_ENCODING              0x07
#define DAI_PB03_I_DAI_PB08_O_ENCODING              0x07
#define DAI_PB04_I_DAI_PB08_O_ENCODING              0x07
#define DAI_PB05_I_DAI_PB08_O_ENCODING              0x07
#define DAI_PB06_I_DAI_PB08_O_ENCODING              0x07
#define DAI_PB07_I_DAI_PB08_O_ENCODING              0x07
#define DAI_PB08_I_DAI_PB08_O_ENCODING              0x07
#define DAI_PB09_I_DAI_PB08_O_ENCODING              0x07
#define DAI_PB10_I_DAI_PB08_O_ENCODING              0x07
#define DAI_PB11_I_DAI_PB08_O_ENCODING              0x07
#define DAI_PB12_I_DAI_PB08_O_ENCODING              0x07
#define DAI_PB13_I_DAI_PB08_O_ENCODING              0x07
#define DAI_PB14_I_DAI_PB08_O_ENCODING              0x07
#define DAI_PB15_I_DAI_PB08_O_ENCODING              0x07
#define DAI_PB16_I_DAI_PB08_O_ENCODING              0x07
#define DAI_PB17_I_DAI_PB08_O_ENCODING              0x07
#define DAI_PB18_I_DAI_PB08_O_ENCODING              0x07
#define DAI_PB19_I_DAI_PB08_O_ENCODING              0x07
#define DAI_PB20_I_DAI_PB08_O_ENCODING              0x07

#define DAI_PB01_I_DAI_PB09_O_ENCODING              0x08
#define DAI_PB02_I_DAI_PB09_O_ENCODING              0x08
#define DAI_PB03_I_DAI_PB09_O_ENCODING              0x08
#define DAI_PB04_I_DAI_PB09_O_ENCODING              0x08
#define DAI_PB05_I_DAI_PB09_O_ENCODING              0x08
#define DAI_PB06_I_DAI_PB09_O_ENCODING              0x08
#define DAI_PB07_I_DAI_PB09_O_ENCODING              0x08
#define DAI_PB08_I_DAI_PB09_O_ENCODING              0x08
#define DAI_PB09_I_DAI_PB09_O_ENCODING              0x08
#define DAI_PB10_I_DAI_PB09_O_ENCODING              0x08
#define DAI_PB11_I_DAI_PB09_O_ENCODING              0x08
#define DAI_PB12_I_DAI_PB09_O_ENCODING              0x08
#define DAI_PB13_I_DAI_PB09_O_ENCODING              0x08
#define DAI_PB14_I_DAI_PB09_O_ENCODING              0x08
#define DAI_PB15_I_DAI_PB09_O_ENCODING              0x08
#define DAI_PB16_I_DAI_PB09_O_ENCODING              0x08
#define DAI_PB17_I_DAI_PB09_O_ENCODING              0x08
#define DAI_PB18_I_DAI_PB09_O_ENCODING              0x08
#define DAI_PB19_I_DAI_PB09_O_ENCODING              0x08
#define DAI_PB20_I_DAI_PB09_O_ENCODING              0x08

#define DAI_PB01_I_DAI_PB10_O_ENCODING              0x09
#define DAI_PB02_I_DAI_PB10_O_ENCODING              0x09
#define DAI_PB03_I_DAI_PB10_O_ENCODING              0x09
#define DAI_PB04_I_DAI_PB10_O_ENCODING              0x09
#define DAI_PB05_I_DAI_PB10_O_ENCODING              0x09
#define DAI_PB06_I_DAI_PB10_O_ENCODING              0x09
#define DAI_PB07_I_DAI_PB10_O_ENCODING              0x09
#define DAI_PB08_I_DAI_PB10_O_ENCODING              0x09
#define DAI_PB09_I_DAI_PB10_O_ENCODING              0x09
#define DAI_PB10_I_DAI_PB10_O_ENCODING              0x09
#define DAI_PB11_I_DAI_PB10_O_ENCODING              0x09
#define DAI_PB12_I_DAI_PB10_O_ENCODING              0x09
#define DAI_PB13_I_DAI_PB10_O_ENCODING              0x09
#define DAI_PB14_I_DAI_PB10_O_ENCODING              0x09
#define DAI_PB15_I_DAI_PB10_O_ENCODING              0x09
#define DAI_PB16_I_DAI_PB10_O_ENCODING              0x09
#define DAI_PB17_I_DAI_PB10_O_ENCODING              0x09
#define DAI_PB18_I_DAI_PB10_O_ENCODING              0x09
#define DAI_PB19_I_DAI_PB10_O_ENCODING              0x09
#define DAI_PB20_I_DAI_PB10_O_ENCODING              0x09

#define DAI_PB01_I_DAI_PB11_O_ENCODING              0x0A
#define DAI_PB02_I_DAI_PB11_O_ENCODING              0x0A
#define DAI_PB03_I_DAI_PB11_O_ENCODING              0x0A
#define DAI_PB04_I_DAI_PB11_O_ENCODING              0x0A
#define DAI_PB05_I_DAI_PB11_O_ENCODING              0x0A
#define DAI_PB06_I_DAI_PB11_O_ENCODING              0x0A
#define DAI_PB07_I_DAI_PB11_O_ENCODING              0x09
#define DAI_PB08_I_DAI_PB11_O_ENCODING              0x09
#define DAI_PB09_I_DAI_PB11_O_ENCODING              0x09
#define DAI_PB10_I_DAI_PB11_O_ENCODING              0x09
#define DAI_PB11_I_DAI_PB11_O_ENCODING              0x09
#define DAI_PB12_I_DAI_PB11_O_ENCODING              0x09
#define DAI_PB13_I_DAI_PB11_O_ENCODING              0x0A
#define DAI_PB14_I_DAI_PB11_O_ENCODING              0x0A
#define DAI_PB15_I_DAI_PB11_O_ENCODING              0x0A
#define DAI_PB16_I_DAI_PB11_O_ENCODING              0x0A
#define DAI_PB17_I_DAI_PB11_O_ENCODING              0x0A
#define DAI_PB18_I_DAI_PB11_O_ENCODING              0x0A
#define DAI_PB19_I_DAI_PB11_O_ENCODING              0x0A
#define DAI_PB20_I_DAI_PB11_O_ENCODING              0x0A

#define DAI_PB01_I_DAI_PB12_O_ENCODING              0x0B
#define DAI_PB02_I_DAI_PB12_O_ENCODING              0x0B
#define DAI_PB03_I_DAI_PB12_O_ENCODING              0x0B
#define DAI_PB04_I_DAI_PB12_O_ENCODING              0x0B
#define DAI_PB05_I_DAI_PB12_O_ENCODING              0x0B
#define DAI_PB06_I_DAI_PB12_O_ENCODING              0x0B
#define DAI_PB07_I_DAI_PB12_O_ENCODING              0x0B
#define DAI_PB08_I_DAI_PB12_O_ENCODING              0x0B
#define DAI_PB09_I_DAI_PB12_O_ENCODING              0x0B
#define DAI_PB10_I_DAI_PB12_O_ENCODING              0x0B
#define DAI_PB11_I_DAI_PB12_O_ENCODING              0x0B
#define DAI_PB12_I_DAI_PB12_O_ENCODING              0x0B
#define DAI_PB13_I_DAI_PB12_O_ENCODING              0x0B
#define DAI_PB14_I_DAI_PB12_O_ENCODING              0x0B
#define DAI_PB15_I_DAI_PB12_O_ENCODING              0x0B
#define DAI_PB16_I_DAI_PB12_O_ENCODING              0x0B
#define DAI_PB17_I_DAI_PB12_O_ENCODING              0x0B
#define DAI_PB18_I_DAI_PB12_O_ENCODING              0x0B
#define DAI_PB19_I_DAI_PB12_O_ENCODING              0x0B
#define DAI_PB20_I_DAI_PB12_O_ENCODING              0x0B

#define DAI_PB01_I_DAI_PB13_O_ENCODING              0x0C
#define DAI_PB02_I_DAI_PB13_O_ENCODING              0x0C
#define DAI_PB03_I_DAI_PB13_O_ENCODING              0x0C
#define DAI_PB04_I_DAI_PB13_O_ENCODING              0x0C
#define DAI_PB05_I_DAI_PB13_O_ENCODING              0x0C
#define DAI_PB06_I_DAI_PB13_O_ENCODING              0x0C
#define DAI_PB07_I_DAI_PB13_O_ENCODING              0x0C
#define DAI_PB08_I_DAI_PB13_O_ENCODING              0x0C
#define DAI_PB09_I_DAI_PB13_O_ENCODING              0x0C
#define DAI_PB10_I_DAI_PB13_O_ENCODING              0x0C
#define DAI_PB11_I_DAI_PB13_O_ENCODING              0x0C
#define DAI_PB12_I_DAI_PB13_O_ENCODING              0x0C
#define DAI_PB13_I_DAI_PB13_O_ENCODING              0x0C
#define DAI_PB14_I_DAI_PB13_O_ENCODING              0x0C
#define DAI_PB15_I_DAI_PB13_O_ENCODING              0x0C
#define DAI_PB16_I_DAI_PB13_O_ENCODING              0x0C
#define DAI_PB17_I_DAI_PB13_O_ENCODING              0x0C
#define DAI_PB18_I_DAI_PB13_O_ENCODING              0x0C
#define DAI_PB19_I_DAI_PB13_O_ENCODING              0x0C
#define DAI_PB20_I_DAI_PB13_O_ENCODING              0x0C

#define DAI_PB01_I_DAI_PB14_O_ENCODING              0x0D
#define DAI_PB02_I_DAI_PB14_O_ENCODING              0x0D
#define DAI_PB03_I_DAI_PB14_O_ENCODING              0x0D
#define DAI_PB04_I_DAI_PB14_O_ENCODING              0x0D
#define DAI_PB05_I_DAI_PB14_O_ENCODING              0x0D
#define DAI_PB06_I_DAI_PB14_O_ENCODING              0x0D
#define DAI_PB07_I_DAI_PB14_O_ENCODING              0x0D
#define DAI_PB08_I_DAI_PB14_O_ENCODING              0x0D
#define DAI_PB09_I_DAI_PB14_O_ENCODING              0x0D
#define DAI_PB10_I_DAI_PB14_O_ENCODING              0x0D
#define DAI_PB11_I_DAI_PB14_O_ENCODING              0x0D
#define DAI_PB12_I_DAI_PB14_O_ENCODING              0x0D
#define DAI_PB13_I_DAI_PB14_O_ENCODING              0x0D
#define DAI_PB14_I_DAI_PB14_O_ENCODING              0x0D
#define DAI_PB15_I_DAI_PB14_O_ENCODING              0x0D
#define DAI_PB16_I_DAI_PB14_O_ENCODING              0x0D
#define DAI_PB17_I_DAI_PB14_O_ENCODING              0x0D
#define DAI_PB18_I_DAI_PB14_O_ENCODING              0x0D
#define DAI_PB19_I_DAI_PB14_O_ENCODING              0x0D
#define DAI_PB20_I_DAI_PB14_O_ENCODING              0x0D

#define DAI_PB01_I_DAI_PB15_O_ENCODING              0x0E
#define DAI_PB02_I_DAI_PB15_O_ENCODING              0x0E
#define DAI_PB03_I_DAI_PB15_O_ENCODING              0x0E
#define DAI_PB04_I_DAI_PB15_O_ENCODING              0x0E
#define DAI_PB05_I_DAI_PB15_O_ENCODING              0x0E
#define DAI_PB06_I_DAI_PB15_O_ENCODING              0x0E
#define DAI_PB07_I_DAI_PB15_O_ENCODING              0x0E
#define DAI_PB08_I_DAI_PB15_O_ENCODING              0x0E
#define DAI_PB09_I_DAI_PB15_O_ENCODING              0x0E
#define DAI_PB10_I_DAI_PB15_O_ENCODING              0x0E
#define DAI_PB11_I_DAI_PB15_O_ENCODING              0x0E
#define DAI_PB12_I_DAI_PB15_O_ENCODING              0x0E
#define DAI_PB13_I_DAI_PB15_O_ENCODING              0x0E
#define DAI_PB14_I_DAI_PB15_O_ENCODING              0x0E
#define DAI_PB15_I_DAI_PB15_O_ENCODING              0x0E
#define DAI_PB16_I_DAI_PB15_O_ENCODING              0x0E
#define DAI_PB17_I_DAI_PB15_O_ENCODING              0x0E
#define DAI_PB18_I_DAI_PB15_O_ENCODING              0x0E
#define DAI_PB19_I_DAI_PB15_O_ENCODING              0x0E
#define DAI_PB20_I_DAI_PB15_O_ENCODING              0x0E

#define DAI_PB01_I_DAI_PB16_O_ENCODING              0x0F
#define DAI_PB02_I_DAI_PB16_O_ENCODING              0x0F
#define DAI_PB03_I_DAI_PB16_O_ENCODING              0x0F
#define DAI_PB04_I_DAI_PB16_O_ENCODING              0x0F
#define DAI_PB05_I_DAI_PB16_O_ENCODING              0x0F
#define DAI_PB06_I_DAI_PB16_O_ENCODING              0x0F
#define DAI_PB07_I_DAI_PB16_O_ENCODING              0x0F
#define DAI_PB08_I_DAI_PB16_O_ENCODING              0x0F
#define DAI_PB09_I_DAI_PB16_O_ENCODING              0x0F
#define DAI_PB10_I_DAI_PB16_O_ENCODING              0x0F
#define DAI_PB11_I_DAI_PB16_O_ENCODING              0x0F
#define DAI_PB12_I_DAI_PB16_O_ENCODING              0x0F
#define DAI_PB13_I_DAI_PB16_O_ENCODING              0x0F
#define DAI_PB14_I_DAI_PB16_O_ENCODING              0x0F
#define DAI_PB15_I_DAI_PB16_O_ENCODING              0x0F
#define DAI_PB16_I_DAI_PB16_O_ENCODING              0x0F
#define DAI_PB17_I_DAI_PB16_O_ENCODING              0x0F
#define DAI_PB18_I_DAI_PB16_O_ENCODING              0x0F
#define DAI_PB19_I_DAI_PB16_O_ENCODING              0x0F
#define DAI_PB20_I_DAI_PB16_O_ENCODING              0x0F

#define DAI_PB01_I_DAI_PB17_O_ENCODING              0x10
#define DAI_PB02_I_DAI_PB17_O_ENCODING              0x10
#define DAI_PB03_I_DAI_PB17_O_ENCODING              0x10
#define DAI_PB04_I_DAI_PB17_O_ENCODING              0x10
#define DAI_PB05_I_DAI_PB17_O_ENCODING              0x10
#define DAI_PB06_I_DAI_PB17_O_ENCODING              0x10
#define DAI_PB07_I_DAI_PB17_O_ENCODING              0x10
#define DAI_PB08_I_DAI_PB17_O_ENCODING              0x10
#define DAI_PB09_I_DAI_PB17_O_ENCODING              0x10
#define DAI_PB10_I_DAI_PB17_O_ENCODING              0x10
#define DAI_PB11_I_DAI_PB17_O_ENCODING              0x10
#define DAI_PB12_I_DAI_PB17_O_ENCODING              0x10
#define DAI_PB13_I_DAI_PB17_O_ENCODING              0x10
#define DAI_PB14_I_DAI_PB17_O_ENCODING              0x10
#define DAI_PB15_I_DAI_PB17_O_ENCODING              0x10
#define DAI_PB16_I_DAI_PB17_O_ENCODING              0x10
#define DAI_PB17_I_DAI_PB17_O_ENCODING              0x10
#define DAI_PB18_I_DAI_PB17_O_ENCODING              0x10
#define DAI_PB19_I_DAI_PB17_O_ENCODING              0x10
#define DAI_PB20_I_DAI_PB17_O_ENCODING              0x10

#define DAI_PB01_I_DAI_PB18_O_ENCODING              0x11
#define DAI_PB02_I_DAI_PB18_O_ENCODING              0x11
#define DAI_PB03_I_DAI_PB18_O_ENCODING              0x11
#define DAI_PB04_I_DAI_PB18_O_ENCODING              0x11
#define DAI_PB05_I_DAI_PB18_O_ENCODING              0x11
#define DAI_PB06_I_DAI_PB18_O_ENCODING              0x11
#define DAI_PB07_I_DAI_PB18_O_ENCODING              0x11
#define DAI_PB08_I_DAI_PB18_O_ENCODING              0x11
#define DAI_PB09_I_DAI_PB18_O_ENCODING              0x11
#define DAI_PB10_I_DAI_PB18_O_ENCODING              0x11
#define DAI_PB11_I_DAI_PB18_O_ENCODING              0x11
#define DAI_PB12_I_DAI_PB18_O_ENCODING              0x11
#define DAI_PB13_I_DAI_PB18_O_ENCODING              0x11
#define DAI_PB14_I_DAI_PB18_O_ENCODING              0x11
#define DAI_PB15_I_DAI_PB18_O_ENCODING              0x11
#define DAI_PB16_I_DAI_PB18_O_ENCODING              0x11
#define DAI_PB17_I_DAI_PB18_O_ENCODING              0x11
#define DAI_PB18_I_DAI_PB18_O_ENCODING              0x11
#define DAI_PB19_I_DAI_PB18_O_ENCODING              0x11
#define DAI_PB20_I_DAI_PB18_O_ENCODING              0x11

#define DAI_PB01_I_DAI_PB19_O_ENCODING              0x12
#define DAI_PB02_I_DAI_PB19_O_ENCODING              0x12
#define DAI_PB03_I_DAI_PB19_O_ENCODING              0x12
#define DAI_PB04_I_DAI_PB19_O_ENCODING              0x12
#define DAI_PB05_I_DAI_PB19_O_ENCODING              0x12
#define DAI_PB06_I_DAI_PB19_O_ENCODING              0x12
#define DAI_PB07_I_DAI_PB19_O_ENCODING              0x12
#define DAI_PB08_I_DAI_PB19_O_ENCODING              0x12
#define DAI_PB09_I_DAI_PB19_O_ENCODING              0x12
#define DAI_PB10_I_DAI_PB19_O_ENCODING              0x12
#define DAI_PB11_I_DAI_PB19_O_ENCODING              0x12
#define DAI_PB12_I_DAI_PB19_O_ENCODING              0x12
#define DAI_PB13_I_DAI_PB19_O_ENCODING              0x12
#define DAI_PB14_I_DAI_PB19_O_ENCODING              0x12
#define DAI_PB15_I_DAI_PB19_O_ENCODING              0x12
#define DAI_PB16_I_DAI_PB19_O_ENCODING              0x12
#define DAI_PB17_I_DAI_PB19_O_ENCODING              0x12
#define DAI_PB18_I_DAI_PB19_O_ENCODING              0x12
#define DAI_PB19_I_DAI_PB19_O_ENCODING              0x12
#define DAI_PB20_I_DAI_PB19_O_ENCODING              0x12

#define DAI_PB01_I_DAI_PB20_O_ENCODING              0x13
#define DAI_PB02_I_DAI_PB20_O_ENCODING              0x13
#define DAI_PB03_I_DAI_PB20_O_ENCODING              0x13
#define DAI_PB04_I_DAI_PB20_O_ENCODING              0x13
#define DAI_PB05_I_DAI_PB20_O_ENCODING              0x13
#define DAI_PB06_I_DAI_PB20_O_ENCODING              0x13
#define DAI_PB07_I_DAI_PB20_O_ENCODING              0x13
#define DAI_PB08_I_DAI_PB20_O_ENCODING              0x13
#define DAI_PB09_I_DAI_PB20_O_ENCODING              0x13
#define DAI_PB10_I_DAI_PB20_O_ENCODING              0x13
#define DAI_PB11_I_DAI_PB20_O_ENCODING              0x13
#define DAI_PB12_I_DAI_PB20_O_ENCODING              0x13
#define DAI_PB13_I_DAI_PB20_O_ENCODING              0x13
#define DAI_PB14_I_DAI_PB20_O_ENCODING              0x13
#define DAI_PB15_I_DAI_PB20_O_ENCODING              0x13
#define DAI_PB16_I_DAI_PB20_O_ENCODING              0x13
#define DAI_PB17_I_DAI_PB20_O_ENCODING              0x13
#define DAI_PB18_I_DAI_PB20_O_ENCODING              0x13
#define DAI_PB19_I_DAI_PB20_O_ENCODING              0x13
#define DAI_PB20_I_DAI_PB20_O_ENCODING              0x13

#define DAI_PB01_I_SPORT0_DA_O_ENCODING          0x14
#define DAI_PB02_I_SPORT0_DA_O_ENCODING          0x14
#define DAI_PB03_I_SPORT0_DA_O_ENCODING          0x14
#define DAI_PB04_I_SPORT0_DA_O_ENCODING          0x14
#define DAI_PB05_I_SPORT0_DA_O_ENCODING          0x14
#define DAI_PB06_I_SPORT0_DA_O_ENCODING          0x14
#define DAI_PB07_I_SPORT0_DA_O_ENCODING          0x14
#define DAI_PB08_I_SPORT0_DA_O_ENCODING          0x14
#define DAI_PB09_I_SPORT0_DA_O_ENCODING          0x14
#define DAI_PB10_I_SPORT0_DA_O_ENCODING          0x14
#define DAI_PB11_I_SPORT0_DA_O_ENCODING          0x14
#define DAI_PB12_I_SPORT0_DA_O_ENCODING          0x14
#define DAI_PB13_I_SPORT0_DA_O_ENCODING          0x14
#define DAI_PB14_I_SPORT0_DA_O_ENCODING          0x14
#define DAI_PB15_I_SPORT0_DA_O_ENCODING          0x14
#define DAI_PB16_I_SPORT0_DA_O_ENCODING          0x14
#define DAI_PB17_I_SPORT0_DA_O_ENCODING          0x14
#define DAI_PB18_I_SPORT0_DA_O_ENCODING          0x14
#define DAI_PB19_I_SPORT0_DA_O_ENCODING          0x14
#define DAI_PB20_I_SPORT0_DA_O_ENCODING          0x14

#define DAI_PB01_I_SPORT0_DB_O_ENCODING          0x15
#define DAI_PB02_I_SPORT0_DB_O_ENCODING          0x15
#define DAI_PB03_I_SPORT0_DB_O_ENCODING          0x15
#define DAI_PB04_I_SPORT0_DB_O_ENCODING          0x15
#define DAI_PB05_I_SPORT0_DB_O_ENCODING          0x15
#define DAI_PB06_I_SPORT0_DB_O_ENCODING          0x15
#define DAI_PB07_I_SPORT0_DB_O_ENCODING          0x15
#define DAI_PB08_I_SPORT0_DB_O_ENCODING          0x15
#define DAI_PB09_I_SPORT0_DB_O_ENCODING          0x15
#define DAI_PB10_I_SPORT0_DB_O_ENCODING          0x15
#define DAI_PB11_I_SPORT0_DB_O_ENCODING          0x15
#define DAI_PB12_I_SPORT0_DB_O_ENCODING          0x15
#define DAI_PB13_I_SPORT0_DB_O_ENCODING          0x15
#define DAI_PB14_I_SPORT0_DB_O_ENCODING          0x15
#define DAI_PB15_I_SPORT0_DB_O_ENCODING          0x15
#define DAI_PB16_I_SPORT0_DB_O_ENCODING          0x15
#define DAI_PB17_I_SPORT0_DB_O_ENCODING          0x15
#define DAI_PB18_I_SPORT0_DB_O_ENCODING          0x15
#define DAI_PB19_I_SPORT0_DB_O_ENCODING          0x15
#define DAI_PB20_I_SPORT0_DB_O_ENCODING          0x15

#define DAI_PB01_I_SPORT1_DA_O_ENCODING          0x16
#define DAI_PB02_I_SPORT1_DA_O_ENCODING          0x16
#define DAI_PB03_I_SPORT1_DA_O_ENCODING          0x16
#define DAI_PB04_I_SPORT1_DA_O_ENCODING          0x16
#define DAI_PB05_I_SPORT1_DA_O_ENCODING          0x16
#define DAI_PB06_I_SPORT1_DA_O_ENCODING          0x16
#define DAI_PB07_I_SPORT1_DA_O_ENCODING          0x16
#define DAI_PB08_I_SPORT1_DA_O_ENCODING          0x16
#define DAI_PB09_I_SPORT1_DA_O_ENCODING          0x16
#define DAI_PB10_I_SPORT1_DA_O_ENCODING          0x16
#define DAI_PB11_I_SPORT1_DA_O_ENCODING          0x16
#define DAI_PB12_I_SPORT1_DA_O_ENCODING          0x16
#define DAI_PB13_I_SPORT1_DA_O_ENCODING          0x16
#define DAI_PB14_I_SPORT1_DA_O_ENCODING          0x16
#define DAI_PB15_I_SPORT1_DA_O_ENCODING          0x16
#define DAI_PB16_I_SPORT1_DA_O_ENCODING          0x16
#define DAI_PB17_I_SPORT1_DA_O_ENCODING          0x16
#define DAI_PB18_I_SPORT1_DA_O_ENCODING          0x16
#define DAI_PB19_I_SPORT1_DA_O_ENCODING          0x16
#define DAI_PB20_I_SPORT1_DA_O_ENCODING          0x16

#define DAI_PB01_I_SPORT1_DB_O_ENCODING          0x17
#define DAI_PB02_I_SPORT1_DB_O_ENCODING          0x17
#define DAI_PB03_I_SPORT1_DB_O_ENCODING          0x17
#define DAI_PB04_I_SPORT1_DB_O_ENCODING          0x17
#define DAI_PB05_I_SPORT1_DB_O_ENCODING          0x17
#define DAI_PB06_I_SPORT1_DB_O_ENCODING          0x17
#define DAI_PB07_I_SPORT1_DB_O_ENCODING          0x17
#define DAI_PB08_I_SPORT1_DB_O_ENCODING          0x17
#define DAI_PB09_I_SPORT1_DB_O_ENCODING          0x17
#define DAI_PB10_I_SPORT1_DB_O_ENCODING          0x17
#define DAI_PB11_I_SPORT1_DB_O_ENCODING          0x17
#define DAI_PB12_I_SPORT1_DB_O_ENCODING          0x17
#define DAI_PB13_I_SPORT1_DB_O_ENCODING          0x17
#define DAI_PB14_I_SPORT1_DB_O_ENCODING          0x17
#define DAI_PB15_I_SPORT1_DB_O_ENCODING          0x17
#define DAI_PB16_I_SPORT1_DB_O_ENCODING          0x17
#define DAI_PB17_I_SPORT1_DB_O_ENCODING          0x17
#define DAI_PB18_I_SPORT1_DB_O_ENCODING          0x17
#define DAI_PB19_I_SPORT1_DB_O_ENCODING          0x17
#define DAI_PB20_I_SPORT1_DB_O_ENCODING          0x17

#define DAI_PB01_I_SPORT2_DA_O_ENCODING          0x18
#define DAI_PB02_I_SPORT2_DA_O_ENCODING          0x18
#define DAI_PB03_I_SPORT2_DA_O_ENCODING          0x18
#define DAI_PB04_I_SPORT2_DA_O_ENCODING          0x18
#define DAI_PB05_I_SPORT2_DA_O_ENCODING          0x18
#define DAI_PB06_I_SPORT2_DA_O_ENCODING          0x18
#define DAI_PB07_I_SPORT2_DA_O_ENCODING          0x18
#define DAI_PB08_I_SPORT2_DA_O_ENCODING          0x18
#define DAI_PB09_I_SPORT2_DA_O_ENCODING          0x18
#define DAI_PB10_I_SPORT2_DA_O_ENCODING          0x18
#define DAI_PB11_I_SPORT2_DA_O_ENCODING          0x18
#define DAI_PB12_I_SPORT2_DA_O_ENCODING          0x18
#define DAI_PB13_I_SPORT2_DA_O_ENCODING          0x18
#define DAI_PB14_I_SPORT2_DA_O_ENCODING          0x18
#define DAI_PB15_I_SPORT2_DA_O_ENCODING          0x18
#define DAI_PB16_I_SPORT2_DA_O_ENCODING          0x18
#define DAI_PB17_I_SPORT2_DA_O_ENCODING          0x18
#define DAI_PB18_I_SPORT2_DA_O_ENCODING          0x18
#define DAI_PB19_I_SPORT2_DA_O_ENCODING          0x18
#define DAI_PB20_I_SPORT2_DA_O_ENCODING          0x18

#define DAI_PB01_I_SPORT2_DB_O_ENCODING          0x19
#define DAI_PB02_I_SPORT2_DB_O_ENCODING          0x19
#define DAI_PB03_I_SPORT2_DB_O_ENCODING          0x19
#define DAI_PB04_I_SPORT2_DB_O_ENCODING          0x19
#define DAI_PB05_I_SPORT2_DB_O_ENCODING          0x19
#define DAI_PB06_I_SPORT2_DB_O_ENCODING          0x19
#define DAI_PB07_I_SPORT2_DB_O_ENCODING          0x19
#define DAI_PB08_I_SPORT2_DB_O_ENCODING          0x19
#define DAI_PB09_I_SPORT2_DB_O_ENCODING          0x19
#define DAI_PB10_I_SPORT2_DB_O_ENCODING          0x19
#define DAI_PB11_I_SPORT2_DB_O_ENCODING          0x19
#define DAI_PB12_I_SPORT2_DB_O_ENCODING          0x19
#define DAI_PB13_I_SPORT2_DB_O_ENCODING          0x19
#define DAI_PB14_I_SPORT2_DB_O_ENCODING          0x19
#define DAI_PB15_I_SPORT2_DB_O_ENCODING          0x19
#define DAI_PB16_I_SPORT2_DB_O_ENCODING          0x19
#define DAI_PB17_I_SPORT2_DB_O_ENCODING          0x19
#define DAI_PB18_I_SPORT2_DB_O_ENCODING          0x19
#define DAI_PB19_I_SPORT2_DB_O_ENCODING          0x19
#define DAI_PB20_I_SPORT2_DB_O_ENCODING          0x19

#define DAI_PB01_I_SPORT3_DA_O_ENCODING          0x1A
#define DAI_PB02_I_SPORT3_DA_O_ENCODING          0x1A
#define DAI_PB03_I_SPORT3_DA_O_ENCODING          0x1A
#define DAI_PB04_I_SPORT3_DA_O_ENCODING          0x1A
#define DAI_PB05_I_SPORT3_DA_O_ENCODING          0x1A
#define DAI_PB06_I_SPORT3_DA_O_ENCODING          0x1A
#define DAI_PB07_I_SPORT3_DA_O_ENCODING          0x1A
#define DAI_PB08_I_SPORT3_DA_O_ENCODING          0x1A
#define DAI_PB09_I_SPORT3_DA_O_ENCODING          0x1A
#define DAI_PB10_I_SPORT3_DA_O_ENCODING          0x1A
#define DAI_PB11_I_SPORT3_DA_O_ENCODING          0x1A
#define DAI_PB12_I_SPORT3_DA_O_ENCODING          0x1A
#define DAI_PB13_I_SPORT3_DA_O_ENCODING          0x1A
#define DAI_PB14_I_SPORT3_DA_O_ENCODING          0x1A
#define DAI_PB15_I_SPORT3_DA_O_ENCODING          0x1A
#define DAI_PB16_I_SPORT3_DA_O_ENCODING          0x1A
#define DAI_PB17_I_SPORT3_DA_O_ENCODING          0x1A
#define DAI_PB18_I_SPORT3_DA_O_ENCODING          0x1A
#define DAI_PB19_I_SPORT3_DA_O_ENCODING          0x1A
#define DAI_PB20_I_SPORT3_DA_O_ENCODING          0x1A

#define DAI_PB01_I_SPORT3_DB_O_ENCODING          0x1B
#define DAI_PB02_I_SPORT3_DB_O_ENCODING          0x1B
#define DAI_PB03_I_SPORT3_DB_O_ENCODING          0x1B
#define DAI_PB04_I_SPORT3_DB_O_ENCODING          0x1B
#define DAI_PB05_I_SPORT3_DB_O_ENCODING          0x1B
#define DAI_PB06_I_SPORT3_DB_O_ENCODING          0x1B
#define DAI_PB07_I_SPORT3_DB_O_ENCODING          0x1B
#define DAI_PB08_I_SPORT3_DB_O_ENCODING          0x1B
#define DAI_PB09_I_SPORT3_DB_O_ENCODING          0x1B
#define DAI_PB10_I_SPORT3_DB_O_ENCODING          0x1B
#define DAI_PB11_I_SPORT3_DB_O_ENCODING          0x1B
#define DAI_PB12_I_SPORT3_DB_O_ENCODING          0x1B
#define DAI_PB13_I_SPORT3_DB_O_ENCODING          0x1B
#define DAI_PB14_I_SPORT3_DB_O_ENCODING          0x1B
#define DAI_PB15_I_SPORT3_DB_O_ENCODING          0x1B
#define DAI_PB16_I_SPORT3_DB_O_ENCODING          0x1B
#define DAI_PB17_I_SPORT3_DB_O_ENCODING          0x1B
#define DAI_PB18_I_SPORT3_DB_O_ENCODING          0x1B
#define DAI_PB19_I_SPORT3_DB_O_ENCODING          0x1B
#define DAI_PB20_I_SPORT3_DB_O_ENCODING          0x1B

#define DAI_PB01_I_SPORT4_DA_O_ENCODING          0x1C
#define DAI_PB02_I_SPORT4_DA_O_ENCODING          0x1C
#define DAI_PB03_I_SPORT4_DA_O_ENCODING          0x1C
#define DAI_PB04_I_SPORT4_DA_O_ENCODING          0x1C
#define DAI_PB05_I_SPORT4_DA_O_ENCODING          0x1C
#define DAI_PB06_I_SPORT4_DA_O_ENCODING          0x1C
#define DAI_PB07_I_SPORT4_DA_O_ENCODING          0x1C
#define DAI_PB08_I_SPORT4_DA_O_ENCODING          0x1C
#define DAI_PB09_I_SPORT4_DA_O_ENCODING          0x1C
#define DAI_PB10_I_SPORT4_DA_O_ENCODING          0x1C
#define DAI_PB11_I_SPORT4_DA_O_ENCODING          0x1C
#define DAI_PB12_I_SPORT4_DA_O_ENCODING          0x1C
#define DAI_PB13_I_SPORT4_DA_O_ENCODING          0x1C
#define DAI_PB14_I_SPORT4_DA_O_ENCODING          0x1C
#define DAI_PB15_I_SPORT4_DA_O_ENCODING          0x1C
#define DAI_PB16_I_SPORT4_DA_O_ENCODING          0x1C
#define DAI_PB17_I_SPORT4_DA_O_ENCODING          0x1C
#define DAI_PB18_I_SPORT4_DA_O_ENCODING          0x1C
#define DAI_PB19_I_SPORT4_DA_O_ENCODING          0x1C
#define DAI_PB20_I_SPORT4_DA_O_ENCODING          0x1C

#define DAI_PB01_I_SPORT4_DB_O_ENCODING          0x1D
#define DAI_PB02_I_SPORT4_DB_O_ENCODING          0x1D
#define DAI_PB03_I_SPORT4_DB_O_ENCODING          0x1D
#define DAI_PB04_I_SPORT4_DB_O_ENCODING          0x1D
#define DAI_PB05_I_SPORT4_DB_O_ENCODING          0x1D
#define DAI_PB06_I_SPORT4_DB_O_ENCODING          0x1D
#define DAI_PB07_I_SPORT4_DB_O_ENCODING          0x1D
#define DAI_PB08_I_SPORT4_DB_O_ENCODING          0x1D
#define DAI_PB09_I_SPORT4_DB_O_ENCODING          0x1D
#define DAI_PB10_I_SPORT4_DB_O_ENCODING          0x1D
#define DAI_PB11_I_SPORT4_DB_O_ENCODING          0x1D
#define DAI_PB12_I_SPORT4_DB_O_ENCODING          0x1D
#define DAI_PB13_I_SPORT4_DB_O_ENCODING          0x1D
#define DAI_PB14_I_SPORT4_DB_O_ENCODING          0x1D
#define DAI_PB15_I_SPORT4_DB_O_ENCODING          0x1D
#define DAI_PB16_I_SPORT4_DB_O_ENCODING          0x1D
#define DAI_PB17_I_SPORT4_DB_O_ENCODING          0x1D
#define DAI_PB18_I_SPORT4_DB_O_ENCODING          0x1D
#define DAI_PB19_I_SPORT4_DB_O_ENCODING          0x1D
#define DAI_PB20_I_SPORT4_DB_O_ENCODING          0x1D

#define DAI_PB01_I_SPORT5_DA_O_ENCODING          0x1E
#define DAI_PB02_I_SPORT5_DA_O_ENCODING          0x1E
#define DAI_PB03_I_SPORT5_DA_O_ENCODING          0x1E
#define DAI_PB04_I_SPORT5_DA_O_ENCODING          0x1E
#define DAI_PB05_I_SPORT5_DA_O_ENCODING          0x1E
#define DAI_PB06_I_SPORT5_DA_O_ENCODING          0x1E
#define DAI_PB07_I_SPORT5_DA_O_ENCODING          0x1E
#define DAI_PB08_I_SPORT5_DA_O_ENCODING          0x1E
#define DAI_PB09_I_SPORT5_DA_O_ENCODING          0x1E
#define DAI_PB10_I_SPORT5_DA_O_ENCODING          0x1E
#define DAI_PB11_I_SPORT5_DA_O_ENCODING          0x1E
#define DAI_PB12_I_SPORT5_DA_O_ENCODING          0x1E
#define DAI_PB13_I_SPORT5_DA_O_ENCODING          0x1E
#define DAI_PB14_I_SPORT5_DA_O_ENCODING          0x1E
#define DAI_PB15_I_SPORT5_DA_O_ENCODING          0x1E
#define DAI_PB16_I_SPORT5_DA_O_ENCODING          0x1E
#define DAI_PB17_I_SPORT5_DA_O_ENCODING          0x1E
#define DAI_PB18_I_SPORT5_DA_O_ENCODING          0x1E
#define DAI_PB19_I_SPORT5_DA_O_ENCODING          0x1E
#define DAI_PB20_I_SPORT5_DA_O_ENCODING          0x1E

#define DAI_PB01_I_SPORT5_DB_O_ENCODING          0x1F
#define DAI_PB02_I_SPORT5_DB_O_ENCODING          0x1F
#define DAI_PB03_I_SPORT5_DB_O_ENCODING          0x1F
#define DAI_PB04_I_SPORT5_DB_O_ENCODING          0x1F
#define DAI_PB05_I_SPORT5_DB_O_ENCODING          0x1F
#define DAI_PB06_I_SPORT5_DB_O_ENCODING          0x1F
#define DAI_PB07_I_SPORT5_DB_O_ENCODING          0x1F
#define DAI_PB08_I_SPORT5_DB_O_ENCODING          0x1F
#define DAI_PB09_I_SPORT5_DB_O_ENCODING          0x1F
#define DAI_PB10_I_SPORT5_DB_O_ENCODING          0x1F
#define DAI_PB11_I_SPORT5_DB_O_ENCODING          0x1F
#define DAI_PB12_I_SPORT5_DB_O_ENCODING          0x1F
#define DAI_PB13_I_SPORT5_DB_O_ENCODING          0x1F
#define DAI_PB14_I_SPORT5_DB_O_ENCODING          0x1F
#define DAI_PB15_I_SPORT5_DB_O_ENCODING          0x1F
#define DAI_PB16_I_SPORT5_DB_O_ENCODING          0x1F
#define DAI_PB17_I_SPORT5_DB_O_ENCODING          0x1F
#define DAI_PB18_I_SPORT5_DB_O_ENCODING          0x1F
#define DAI_PB19_I_SPORT5_DB_O_ENCODING          0x1F
#define DAI_PB20_I_SPORT5_DB_O_ENCODING          0x1F

#define DAI_PB01_I_SPORT0_CLK_O_ENCODING         0x20
#define DAI_PB02_I_SPORT0_CLK_O_ENCODING         0x20
#define DAI_PB03_I_SPORT0_CLK_O_ENCODING         0x20
#define DAI_PB04_I_SPORT0_CLK_O_ENCODING         0x20
#define DAI_PB05_I_SPORT0_CLK_O_ENCODING         0x20
#define DAI_PB06_I_SPORT0_CLK_O_ENCODING         0x20
#define DAI_PB07_I_SPORT0_CLK_O_ENCODING         0x20
#define DAI_PB08_I_SPORT0_CLK_O_ENCODING         0x20
#define DAI_PB09_I_SPORT0_CLK_O_ENCODING         0x20
#define DAI_PB10_I_SPORT0_CLK_O_ENCODING         0x20
#define DAI_PB11_I_SPORT0_CLK_O_ENCODING         0x20
#define DAI_PB12_I_SPORT0_CLK_O_ENCODING         0x20
#define DAI_PB13_I_SPORT0_CLK_O_ENCODING         0x20
#define DAI_PB14_I_SPORT0_CLK_O_ENCODING         0x20
#define DAI_PB15_I_SPORT0_CLK_O_ENCODING         0x20
#define DAI_PB16_I_SPORT0_CLK_O_ENCODING         0x20
#define DAI_PB17_I_SPORT0_CLK_O_ENCODING         0x20
#define DAI_PB18_I_SPORT0_CLK_O_ENCODING         0x20
#define DAI_PB19_I_SPORT0_CLK_O_ENCODING         0x20
#define DAI_PB20_I_SPORT0_CLK_O_ENCODING         0x20

#define DAI_PB01_I_SPORT1_CLK_O_ENCODING         0x21
#define DAI_PB02_I_SPORT1_CLK_O_ENCODING         0x21
#define DAI_PB03_I_SPORT1_CLK_O_ENCODING         0x21
#define DAI_PB04_I_SPORT1_CLK_O_ENCODING         0x21
#define DAI_PB05_I_SPORT1_CLK_O_ENCODING         0x21
#define DAI_PB06_I_SPORT1_CLK_O_ENCODING         0x21
#define DAI_PB07_I_SPORT1_CLK_O_ENCODING         0x21
#define DAI_PB08_I_SPORT1_CLK_O_ENCODING         0x21
#define DAI_PB09_I_SPORT1_CLK_O_ENCODING         0x21
#define DAI_PB10_I_SPORT1_CLK_O_ENCODING         0x21
#define DAI_PB11_I_SPORT1_CLK_O_ENCODING         0x21
#define DAI_PB12_I_SPORT1_CLK_O_ENCODING         0x21
#define DAI_PB13_I_SPORT1_CLK_O_ENCODING         0x21
#define DAI_PB14_I_SPORT1_CLK_O_ENCODING         0x21
#define DAI_PB15_I_SPORT1_CLK_O_ENCODING         0x21
#define DAI_PB16_I_SPORT1_CLK_O_ENCODING         0x21
#define DAI_PB17_I_SPORT1_CLK_O_ENCODING         0x21
#define DAI_PB18_I_SPORT1_CLK_O_ENCODING         0x21
#define DAI_PB19_I_SPORT1_CLK_O_ENCODING         0x21
#define DAI_PB20_I_SPORT1_CLK_O_ENCODING         0x21

#define DAI_PB01_I_SPORT2_CLK_O_ENCODING         0x22
#define DAI_PB02_I_SPORT2_CLK_O_ENCODING         0x22
#define DAI_PB03_I_SPORT2_CLK_O_ENCODING         0x22
#define DAI_PB04_I_SPORT2_CLK_O_ENCODING         0x22
#define DAI_PB05_I_SPORT2_CLK_O_ENCODING         0x22
#define DAI_PB06_I_SPORT2_CLK_O_ENCODING         0x22
#define DAI_PB07_I_SPORT2_CLK_O_ENCODING         0x22
#define DAI_PB08_I_SPORT2_CLK_O_ENCODING         0x22
#define DAI_PB09_I_SPORT2_CLK_O_ENCODING         0x22
#define DAI_PB10_I_SPORT2_CLK_O_ENCODING         0x22
#define DAI_PB11_I_SPORT2_CLK_O_ENCODING         0x22
#define DAI_PB12_I_SPORT2_CLK_O_ENCODING         0x22
#define DAI_PB13_I_SPORT2_CLK_O_ENCODING         0x22
#define DAI_PB14_I_SPORT2_CLK_O_ENCODING         0x22
#define DAI_PB15_I_SPORT2_CLK_O_ENCODING         0x22
#define DAI_PB16_I_SPORT2_CLK_O_ENCODING         0x22
#define DAI_PB17_I_SPORT2_CLK_O_ENCODING         0x22
#define DAI_PB18_I_SPORT2_CLK_O_ENCODING         0x22
#define DAI_PB19_I_SPORT2_CLK_O_ENCODING         0x22
#define DAI_PB20_I_SPORT2_CLK_O_ENCODING         0x22

#define DAI_PB01_I_SPORT3_CLK_O_ENCODING         0x23
#define DAI_PB02_I_SPORT3_CLK_O_ENCODING         0x23
#define DAI_PB03_I_SPORT3_CLK_O_ENCODING         0x23
#define DAI_PB04_I_SPORT3_CLK_O_ENCODING         0x23
#define DAI_PB05_I_SPORT3_CLK_O_ENCODING         0x23
#define DAI_PB06_I_SPORT3_CLK_O_ENCODING         0x23
#define DAI_PB07_I_SPORT3_CLK_O_ENCODING         0x23
#define DAI_PB08_I_SPORT3_CLK_O_ENCODING         0x23
#define DAI_PB09_I_SPORT3_CLK_O_ENCODING         0x23
#define DAI_PB10_I_SPORT3_CLK_O_ENCODING         0x23
#define DAI_PB11_I_SPORT3_CLK_O_ENCODING         0x23
#define DAI_PB12_I_SPORT3_CLK_O_ENCODING         0x23
#define DAI_PB13_I_SPORT3_CLK_O_ENCODING         0x23
#define DAI_PB14_I_SPORT3_CLK_O_ENCODING         0x23
#define DAI_PB15_I_SPORT3_CLK_O_ENCODING         0x23
#define DAI_PB16_I_SPORT3_CLK_O_ENCODING         0x23
#define DAI_PB17_I_SPORT3_CLK_O_ENCODING         0x23
#define DAI_PB18_I_SPORT3_CLK_O_ENCODING         0x23
#define DAI_PB19_I_SPORT3_CLK_O_ENCODING         0x23
#define DAI_PB20_I_SPORT3_CLK_O_ENCODING         0x23

#define DAI_PB01_I_SPORT4_CLK_O_ENCODING         0x24
#define DAI_PB02_I_SPORT4_CLK_O_ENCODING         0x24
#define DAI_PB03_I_SPORT4_CLK_O_ENCODING         0x24
#define DAI_PB04_I_SPORT4_CLK_O_ENCODING         0x24
#define DAI_PB05_I_SPORT4_CLK_O_ENCODING         0x24
#define DAI_PB06_I_SPORT4_CLK_O_ENCODING         0x24
#define DAI_PB07_I_SPORT4_CLK_O_ENCODING         0x24
#define DAI_PB08_I_SPORT4_CLK_O_ENCODING         0x24
#define DAI_PB09_I_SPORT4_CLK_O_ENCODING         0x24
#define DAI_PB10_I_SPORT4_CLK_O_ENCODING         0x24
#define DAI_PB11_I_SPORT4_CLK_O_ENCODING         0x24
#define DAI_PB12_I_SPORT4_CLK_O_ENCODING         0x24
#define DAI_PB13_I_SPORT4_CLK_O_ENCODING         0x24
#define DAI_PB14_I_SPORT4_CLK_O_ENCODING         0x24
#define DAI_PB15_I_SPORT4_CLK_O_ENCODING         0x24
#define DAI_PB16_I_SPORT4_CLK_O_ENCODING         0x24
#define DAI_PB17_I_SPORT4_CLK_O_ENCODING         0x24
#define DAI_PB18_I_SPORT4_CLK_O_ENCODING         0x24
#define DAI_PB19_I_SPORT4_CLK_O_ENCODING         0x24
#define DAI_PB20_I_SPORT4_CLK_O_ENCODING         0x24

#define DAI_PB01_I_SPORT5_CLK_O_ENCODING         0x25
#define DAI_PB02_I_SPORT5_CLK_O_ENCODING         0x25
#define DAI_PB03_I_SPORT5_CLK_O_ENCODING         0x25
#define DAI_PB04_I_SPORT5_CLK_O_ENCODING         0x25
#define DAI_PB05_I_SPORT5_CLK_O_ENCODING         0x25
#define DAI_PB06_I_SPORT5_CLK_O_ENCODING         0x25
#define DAI_PB07_I_SPORT5_CLK_O_ENCODING         0x25
#define DAI_PB08_I_SPORT5_CLK_O_ENCODING         0x25
#define DAI_PB09_I_SPORT5_CLK_O_ENCODING         0x25
#define DAI_PB10_I_SPORT5_CLK_O_ENCODING         0x25
#define DAI_PB11_I_SPORT5_CLK_O_ENCODING         0x25
#define DAI_PB12_I_SPORT5_CLK_O_ENCODING         0x25
#define DAI_PB13_I_SPORT5_CLK_O_ENCODING         0x25
#define DAI_PB14_I_SPORT5_CLK_O_ENCODING         0x25
#define DAI_PB15_I_SPORT5_CLK_O_ENCODING         0x25
#define DAI_PB16_I_SPORT5_CLK_O_ENCODING         0x25
#define DAI_PB17_I_SPORT5_CLK_O_ENCODING         0x25
#define DAI_PB18_I_SPORT5_CLK_O_ENCODING         0x25
#define DAI_PB19_I_SPORT5_CLK_O_ENCODING         0x25
#define DAI_PB20_I_SPORT5_CLK_O_ENCODING         0x25

#define DAI_PB01_I_SPORT0_FS_O_ENCODING          0x26
#define DAI_PB02_I_SPORT0_FS_O_ENCODING          0x26
#define DAI_PB03_I_SPORT0_FS_O_ENCODING          0x26
#define DAI_PB04_I_SPORT0_FS_O_ENCODING          0x26
#define DAI_PB05_I_SPORT0_FS_O_ENCODING          0x26
#define DAI_PB06_I_SPORT0_FS_O_ENCODING          0x26
#define DAI_PB07_I_SPORT0_FS_O_ENCODING          0x26
#define DAI_PB08_I_SPORT0_FS_O_ENCODING          0x26
#define DAI_PB09_I_SPORT0_FS_O_ENCODING          0x26
#define DAI_PB10_I_SPORT0_FS_O_ENCODING          0x26
#define DAI_PB11_I_SPORT0_FS_O_ENCODING          0x26
#define DAI_PB12_I_SPORT0_FS_O_ENCODING          0x26
#define DAI_PB13_I_SPORT0_FS_O_ENCODING          0x26
#define DAI_PB14_I_SPORT0_FS_O_ENCODING          0x26
#define DAI_PB15_I_SPORT0_FS_O_ENCODING          0x26
#define DAI_PB16_I_SPORT0_FS_O_ENCODING          0x26
#define DAI_PB17_I_SPORT0_FS_O_ENCODING          0x26
#define DAI_PB18_I_SPORT0_FS_O_ENCODING          0x26
#define DAI_PB19_I_SPORT0_FS_O_ENCODING          0x26
#define DAI_PB20_I_SPORT0_FS_O_ENCODING          0x26

#define DAI_PB01_I_SPORT1_FS_O_ENCODING          0x27
#define DAI_PB02_I_SPORT1_FS_O_ENCODING          0x27
#define DAI_PB03_I_SPORT1_FS_O_ENCODING          0x27
#define DAI_PB04_I_SPORT1_FS_O_ENCODING          0x27
#define DAI_PB05_I_SPORT1_FS_O_ENCODING          0x27
#define DAI_PB06_I_SPORT1_FS_O_ENCODING          0x27
#define DAI_PB07_I_SPORT1_FS_O_ENCODING          0x27
#define DAI_PB08_I_SPORT1_FS_O_ENCODING          0x27
#define DAI_PB09_I_SPORT1_FS_O_ENCODING          0x27
#define DAI_PB10_I_SPORT1_FS_O_ENCODING          0x27
#define DAI_PB11_I_SPORT1_FS_O_ENCODING          0x27
#define DAI_PB12_I_SPORT1_FS_O_ENCODING          0x27
#define DAI_PB13_I_SPORT1_FS_O_ENCODING          0x27
#define DAI_PB14_I_SPORT1_FS_O_ENCODING          0x27
#define DAI_PB15_I_SPORT1_FS_O_ENCODING          0x27
#define DAI_PB16_I_SPORT1_FS_O_ENCODING          0x27
#define DAI_PB17_I_SPORT1_FS_O_ENCODING          0x27
#define DAI_PB18_I_SPORT1_FS_O_ENCODING          0x27
#define DAI_PB19_I_SPORT1_FS_O_ENCODING          0x27
#define DAI_PB20_I_SPORT1_FS_O_ENCODING          0x27

#define DAI_PB01_I_SPORT2_FS_O_ENCODING          0x28
#define DAI_PB02_I_SPORT2_FS_O_ENCODING          0x28
#define DAI_PB03_I_SPORT2_FS_O_ENCODING          0x28
#define DAI_PB04_I_SPORT2_FS_O_ENCODING          0x28
#define DAI_PB05_I_SPORT2_FS_O_ENCODING          0x28
#define DAI_PB06_I_SPORT2_FS_O_ENCODING          0x28
#define DAI_PB07_I_SPORT2_FS_O_ENCODING          0x28
#define DAI_PB08_I_SPORT2_FS_O_ENCODING          0x28
#define DAI_PB09_I_SPORT2_FS_O_ENCODING          0x28
#define DAI_PB10_I_SPORT2_FS_O_ENCODING          0x28
#define DAI_PB11_I_SPORT2_FS_O_ENCODING          0x28
#define DAI_PB12_I_SPORT2_FS_O_ENCODING          0x28
#define DAI_PB13_I_SPORT2_FS_O_ENCODING          0x28
#define DAI_PB14_I_SPORT2_FS_O_ENCODING          0x28
#define DAI_PB15_I_SPORT2_FS_O_ENCODING          0x28
#define DAI_PB16_I_SPORT2_FS_O_ENCODING          0x28
#define DAI_PB17_I_SPORT2_FS_O_ENCODING          0x28
#define DAI_PB18_I_SPORT2_FS_O_ENCODING          0x28
#define DAI_PB19_I_SPORT2_FS_O_ENCODING          0x28
#define DAI_PB20_I_SPORT2_FS_O_ENCODING          0x28

#define DAI_PB01_I_SPORT3_FS_O_ENCODING          0x29
#define DAI_PB02_I_SPORT3_FS_O_ENCODING          0x29
#define DAI_PB03_I_SPORT3_FS_O_ENCODING          0x29
#define DAI_PB04_I_SPORT3_FS_O_ENCODING          0x29
#define DAI_PB05_I_SPORT3_FS_O_ENCODING          0x29
#define DAI_PB06_I_SPORT3_FS_O_ENCODING          0x29
#define DAI_PB07_I_SPORT3_FS_O_ENCODING          0x29
#define DAI_PB08_I_SPORT3_FS_O_ENCODING          0x29
#define DAI_PB09_I_SPORT3_FS_O_ENCODING          0x29
#define DAI_PB10_I_SPORT3_FS_O_ENCODING          0x29
#define DAI_PB11_I_SPORT3_FS_O_ENCODING          0x29
#define DAI_PB12_I_SPORT3_FS_O_ENCODING          0x29
#define DAI_PB13_I_SPORT3_FS_O_ENCODING          0x29
#define DAI_PB14_I_SPORT3_FS_O_ENCODING          0x29
#define DAI_PB15_I_SPORT3_FS_O_ENCODING          0x29
#define DAI_PB16_I_SPORT3_FS_O_ENCODING          0x29
#define DAI_PB17_I_SPORT3_FS_O_ENCODING          0x29
#define DAI_PB18_I_SPORT3_FS_O_ENCODING          0x29
#define DAI_PB19_I_SPORT3_FS_O_ENCODING          0x29
#define DAI_PB20_I_SPORT3_FS_O_ENCODING          0x29

#define DAI_PB01_I_SPORT4_FS_O_ENCODING          0x2A
#define DAI_PB02_I_SPORT4_FS_O_ENCODING          0x2A
#define DAI_PB03_I_SPORT4_FS_O_ENCODING          0x2A
#define DAI_PB04_I_SPORT4_FS_O_ENCODING          0x2A
#define DAI_PB05_I_SPORT4_FS_O_ENCODING          0x2A
#define DAI_PB06_I_SPORT4_FS_O_ENCODING          0x2A
#define DAI_PB07_I_SPORT4_FS_O_ENCODING          0x2A
#define DAI_PB08_I_SPORT4_FS_O_ENCODING          0x2A
#define DAI_PB09_I_SPORT4_FS_O_ENCODING          0x2A
#define DAI_PB10_I_SPORT4_FS_O_ENCODING          0x2A
#define DAI_PB11_I_SPORT4_FS_O_ENCODING          0x2A
#define DAI_PB12_I_SPORT4_FS_O_ENCODING          0x2A
#define DAI_PB13_I_SPORT4_FS_O_ENCODING          0x2A
#define DAI_PB14_I_SPORT4_FS_O_ENCODING          0x2A
#define DAI_PB15_I_SPORT4_FS_O_ENCODING          0x2A
#define DAI_PB16_I_SPORT4_FS_O_ENCODING          0x2A
#define DAI_PB17_I_SPORT4_FS_O_ENCODING          0x2A
#define DAI_PB18_I_SPORT4_FS_O_ENCODING          0x2A
#define DAI_PB19_I_SPORT4_FS_O_ENCODING          0x2A
#define DAI_PB20_I_SPORT4_FS_O_ENCODING          0x2A

#define DAI_PB01_I_SPORT5_FS_O_ENCODING          0x2B
#define DAI_PB02_I_SPORT5_FS_O_ENCODING          0x2B
#define DAI_PB03_I_SPORT5_FS_O_ENCODING          0x2B
#define DAI_PB04_I_SPORT5_FS_O_ENCODING          0x2B
#define DAI_PB05_I_SPORT5_FS_O_ENCODING          0x2B
#define DAI_PB06_I_SPORT5_FS_O_ENCODING          0x2B
#define DAI_PB07_I_SPORT5_FS_O_ENCODING          0x2B
#define DAI_PB08_I_SPORT5_FS_O_ENCODING          0x2B
#define DAI_PB09_I_SPORT5_FS_O_ENCODING          0x2B
#define DAI_PB10_I_SPORT5_FS_O_ENCODING          0x2B
#define DAI_PB11_I_SPORT5_FS_O_ENCODING          0x2B
#define DAI_PB12_I_SPORT5_FS_O_ENCODING          0x2B
#define DAI_PB13_I_SPORT5_FS_O_ENCODING          0x2B
#define DAI_PB14_I_SPORT5_FS_O_ENCODING          0x2B
#define DAI_PB15_I_SPORT5_FS_O_ENCODING          0x2B
#define DAI_PB16_I_SPORT5_FS_O_ENCODING          0x2B
#define DAI_PB17_I_SPORT5_FS_O_ENCODING          0x2B
#define DAI_PB18_I_SPORT5_FS_O_ENCODING          0x2B
#define DAI_PB19_I_SPORT5_FS_O_ENCODING          0x2B
#define DAI_PB20_I_SPORT5_FS_O_ENCODING          0x2B

#define DAI_PB01_I_TIMER0_O_ENCODING             0x2C
#define DAI_PB02_I_TIMER0_O_ENCODING             0x2C
#define DAI_PB03_I_TIMER0_O_ENCODING             0x2C
#define DAI_PB04_I_TIMER0_O_ENCODING             0x2C
#define DAI_PB05_I_TIMER0_O_ENCODING             0x2C
#define DAI_PB06_I_TIMER0_O_ENCODING             0x2C
#define DAI_PB07_I_TIMER0_O_ENCODING             0x2C
#define DAI_PB08_I_TIMER0_O_ENCODING             0x2C
#define DAI_PB09_I_TIMER0_O_ENCODING             0x2C
#define DAI_PB10_I_TIMER0_O_ENCODING             0x2C
#define DAI_PB11_I_TIMER0_O_ENCODING             0x2C
#define DAI_PB12_I_TIMER0_O_ENCODING             0x2C
#define DAI_PB13_I_TIMER0_O_ENCODING             0x2C
#define DAI_PB14_I_TIMER0_O_ENCODING             0x2C
#define DAI_PB15_I_TIMER0_O_ENCODING             0x2C
#define DAI_PB16_I_TIMER0_O_ENCODING             0x2C
#define DAI_PB17_I_TIMER0_O_ENCODING             0x2C
#define DAI_PB18_I_TIMER0_O_ENCODING             0x2C
#define DAI_PB19_I_TIMER0_O_ENCODING             0x2C
#define DAI_PB20_I_TIMER0_O_ENCODING             0x2C

#define DAI_PB01_I_TIMER1_O_ENCODING             0x2D
#define DAI_PB02_I_TIMER1_O_ENCODING             0x2D
#define DAI_PB03_I_TIMER1_O_ENCODING             0x2D
#define DAI_PB04_I_TIMER1_O_ENCODING             0x2D
#define DAI_PB05_I_TIMER1_O_ENCODING             0x2D
#define DAI_PB06_I_TIMER1_O_ENCODING             0x2D
#define DAI_PB07_I_TIMER1_O_ENCODING             0x2D
#define DAI_PB08_I_TIMER1_O_ENCODING             0x2D
#define DAI_PB09_I_TIMER1_O_ENCODING             0x2D
#define DAI_PB10_I_TIMER1_O_ENCODING             0x2D
#define DAI_PB11_I_TIMER1_O_ENCODING             0x2D
#define DAI_PB12_I_TIMER1_O_ENCODING             0x2D
#define DAI_PB13_I_TIMER1_O_ENCODING             0x2D
#define DAI_PB14_I_TIMER1_O_ENCODING             0x2D
#define DAI_PB15_I_TIMER1_O_ENCODING             0x2D
#define DAI_PB16_I_TIMER1_O_ENCODING             0x2D
#define DAI_PB17_I_TIMER1_O_ENCODING             0x2D
#define DAI_PB18_I_TIMER1_O_ENCODING             0x2D
#define DAI_PB19_I_TIMER1_O_ENCODING             0x2D
#define DAI_PB20_I_TIMER1_O_ENCODING             0x2D

#define DAI_PB01_I_TIMER2_O_ENCODING             0x2E
#define DAI_PB02_I_TIMER2_O_ENCODING             0x2E
#define DAI_PB03_I_TIMER2_O_ENCODING             0x2E
#define DAI_PB04_I_TIMER2_O_ENCODING             0x2E
#define DAI_PB05_I_TIMER2_O_ENCODING             0x2E
#define DAI_PB06_I_TIMER2_O_ENCODING             0x2E
#define DAI_PB07_I_TIMER2_O_ENCODING             0x2E
#define DAI_PB08_I_TIMER2_O_ENCODING             0x2E
#define DAI_PB09_I_TIMER2_O_ENCODING             0x2E
#define DAI_PB10_I_TIMER2_O_ENCODING             0x2E
#define DAI_PB11_I_TIMER2_O_ENCODING             0x2E
#define DAI_PB12_I_TIMER2_O_ENCODING             0x2E
#define DAI_PB13_I_TIMER2_O_ENCODING             0x2E
#define DAI_PB14_I_TIMER2_O_ENCODING             0x2E
#define DAI_PB15_I_TIMER2_O_ENCODING             0x2E
#define DAI_PB16_I_TIMER2_O_ENCODING             0x2E
#define DAI_PB17_I_TIMER2_O_ENCODING             0x2E
#define DAI_PB18_I_TIMER2_O_ENCODING             0x2E
#define DAI_PB19_I_TIMER2_O_ENCODING             0x2E
#define DAI_PB20_I_TIMER2_O_ENCODING             0x2E

#define DAI_PB01_I_FLAG10_O_ENCODING             0x2F
#define DAI_PB02_I_FLAG10_O_ENCODING             0x2F
#define DAI_PB03_I_FLAG10_O_ENCODING             0x2F
#define DAI_PB04_I_FLAG10_O_ENCODING             0x2F
#define DAI_PB05_I_FLAG10_O_ENCODING             0x2F
#define DAI_PB06_I_FLAG10_O_ENCODING             0x2F
#define DAI_PB07_I_FLAG10_O_ENCODING             0x2F
#define DAI_PB08_I_FLAG10_O_ENCODING             0x2F
#define DAI_PB09_I_FLAG10_O_ENCODING             0x2F
#define DAI_PB10_I_FLAG10_O_ENCODING             0x2F
#define DAI_PB11_I_FLAG10_O_ENCODING             0x2F
#define DAI_PB12_I_FLAG10_O_ENCODING             0x2F
#define DAI_PB13_I_FLAG10_O_ENCODING             0x2F
#define DAI_PB14_I_FLAG10_O_ENCODING             0x2F
#define DAI_PB15_I_FLAG10_O_ENCODING             0x2F
#define DAI_PB16_I_FLAG10_O_ENCODING             0x2F
#define DAI_PB17_I_FLAG10_O_ENCODING             0x2F
#define DAI_PB18_I_FLAG10_O_ENCODING             0x2F
#define DAI_PB19_I_FLAG10_O_ENCODING             0x2F
#define DAI_PB20_I_FLAG10_O_ENCODING             0x2F

#define DAI_PB01_I_MISCB2_O_ENCODING             0x30
#define DAI_PB02_I_MISCB2_O_ENCODING             0x30
#define DAI_PB03_I_MISCB2_O_ENCODING             0x30
#define DAI_PB04_I_MISCB2_O_ENCODING             0x30
#define DAI_PB05_I_MISCB2_O_ENCODING             0x30
#define DAI_PB06_I_MISCB2_O_ENCODING             0x30
#define DAI_PB07_I_MISCB2_O_ENCODING             0x30
#define DAI_PB08_I_MISCB2_O_ENCODING             0x30
#define DAI_PB09_I_MISCB2_O_ENCODING             0x30
#define DAI_PB10_I_MISCB2_O_ENCODING             0x30
#define DAI_PB11_I_MISCB2_O_ENCODING             0x30
#define DAI_PB12_I_MISCB2_O_ENCODING             0x30
#define DAI_PB13_I_MISCB2_O_ENCODING             0x30
#define DAI_PB14_I_MISCB2_O_ENCODING             0x30
#define DAI_PB15_I_MISCB2_O_ENCODING             0x30
#define DAI_PB16_I_MISCB2_O_ENCODING             0x30
#define DAI_PB17_I_MISCB2_O_ENCODING             0x30
#define DAI_PB18_I_MISCB2_O_ENCODING             0x30
#define DAI_PB19_I_MISCB2_O_ENCODING             0x30
#define DAI_PB20_I_MISCB2_O_ENCODING             0x30

#define DAI_PB01_I_MISCB3_O_ENCODING             0x31
#define DAI_PB02_I_MISCB3_O_ENCODING             0x31
#define DAI_PB03_I_MISCB3_O_ENCODING             0x31
#define DAI_PB04_I_MISCB3_O_ENCODING             0x31
#define DAI_PB05_I_MISCB3_O_ENCODING             0x31
#define DAI_PB06_I_MISCB3_O_ENCODING             0x31
#define DAI_PB07_I_MISCB3_O_ENCODING             0x31
#define DAI_PB08_I_MISCB3_O_ENCODING             0x31
#define DAI_PB09_I_MISCB3_O_ENCODING             0x31
#define DAI_PB10_I_MISCB3_O_ENCODING             0x31
#define DAI_PB11_I_MISCB3_O_ENCODING             0x31
#define DAI_PB12_I_MISCB3_O_ENCODING             0x31
#define DAI_PB13_I_MISCB3_O_ENCODING             0x31
#define DAI_PB14_I_MISCB3_O_ENCODING             0x31
#define DAI_PB15_I_MISCB3_O_ENCODING             0x31
#define DAI_PB16_I_MISCB3_O_ENCODING             0x31
#define DAI_PB17_I_MISCB3_O_ENCODING             0x31
#define DAI_PB18_I_MISCB3_O_ENCODING             0x31
#define DAI_PB19_I_MISCB3_O_ENCODING             0x31
#define DAI_PB20_I_MISCB3_O_ENCODING             0x31

#define DAI_PB01_I_MISCB4_O_ENCODING             0x32
#define DAI_PB02_I_MISCB4_O_ENCODING             0x32
#define DAI_PB03_I_MISCB4_O_ENCODING             0x32
#define DAI_PB04_I_MISCB4_O_ENCODING             0x32
#define DAI_PB05_I_MISCB4_O_ENCODING             0x32
#define DAI_PB06_I_MISCB4_O_ENCODING             0x32
#define DAI_PB07_I_MISCB4_O_ENCODING             0x32
#define DAI_PB08_I_MISCB4_O_ENCODING             0x32
#define DAI_PB09_I_MISCB4_O_ENCODING             0x32
#define DAI_PB10_I_MISCB4_O_ENCODING             0x32
#define DAI_PB11_I_MISCB4_O_ENCODING             0x32
#define DAI_PB12_I_MISCB4_O_ENCODING             0x32
#define DAI_PB13_I_MISCB4_O_ENCODING             0x32
#define DAI_PB14_I_MISCB4_O_ENCODING             0x32
#define DAI_PB15_I_MISCB4_O_ENCODING             0x32
#define DAI_PB16_I_MISCB4_O_ENCODING             0x32
#define DAI_PB17_I_MISCB4_O_ENCODING             0x32
#define DAI_PB18_I_MISCB4_O_ENCODING             0x32
#define DAI_PB19_I_MISCB4_O_ENCODING             0x32
#define DAI_PB20_I_MISCB4_O_ENCODING             0x32

#define DAI_PB01_I_MISCB5_O_ENCODING             0x33
#define DAI_PB02_I_MISCB5_O_ENCODING             0x33
#define DAI_PB03_I_MISCB5_O_ENCODING             0x33
#define DAI_PB04_I_MISCB5_O_ENCODING             0x33
#define DAI_PB05_I_MISCB5_O_ENCODING             0x33
#define DAI_PB06_I_MISCB5_O_ENCODING             0x33
#define DAI_PB07_I_MISCB5_O_ENCODING             0x33
#define DAI_PB08_I_MISCB5_O_ENCODING             0x33
#define DAI_PB09_I_MISCB5_O_ENCODING             0x33
#define DAI_PB10_I_MISCB5_O_ENCODING             0x33
#define DAI_PB11_I_MISCB5_O_ENCODING             0x33
#define DAI_PB12_I_MISCB5_O_ENCODING             0x33
#define DAI_PB13_I_MISCB5_O_ENCODING             0x33
#define DAI_PB14_I_MISCB5_O_ENCODING             0x33
#define DAI_PB15_I_MISCB5_O_ENCODING             0x33
#define DAI_PB16_I_MISCB5_O_ENCODING             0x33
#define DAI_PB17_I_MISCB5_O_ENCODING             0x33
#define DAI_PB18_I_MISCB5_O_ENCODING             0x33
#define DAI_PB19_I_MISCB5_O_ENCODING             0x33
#define DAI_PB20_I_MISCB5_O_ENCODING             0x33

#define DAI_PB01_I_FLAG11_O_ENCODING             0x34
#define DAI_PB02_I_FLAG11_O_ENCODING             0x34
#define DAI_PB03_I_FLAG11_O_ENCODING             0x34
#define DAI_PB04_I_FLAG11_O_ENCODING             0x34
#define DAI_PB05_I_FLAG11_O_ENCODING             0x34
#define DAI_PB06_I_FLAG11_O_ENCODING             0x34
#define DAI_PB07_I_FLAG11_O_ENCODING             0x34
#define DAI_PB08_I_FLAG11_O_ENCODING             0x34
#define DAI_PB09_I_FLAG11_O_ENCODING             0x34
#define DAI_PB10_I_FLAG11_O_ENCODING             0x34
#define DAI_PB11_I_FLAG11_O_ENCODING             0x34
#define DAI_PB12_I_FLAG11_O_ENCODING             0x34
#define DAI_PB13_I_FLAG11_O_ENCODING             0x34
#define DAI_PB14_I_FLAG11_O_ENCODING             0x34
#define DAI_PB15_I_FLAG11_O_ENCODING             0x34
#define DAI_PB16_I_FLAG11_O_ENCODING             0x34
#define DAI_PB17_I_FLAG11_O_ENCODING             0x34
#define DAI_PB18_I_FLAG11_O_ENCODING             0x34
#define DAI_PB19_I_FLAG11_O_ENCODING             0x34
#define DAI_PB20_I_FLAG11_O_ENCODING             0x34

#define DAI_PB01_I_FLAG12_O_ENCODING             0x35
#define DAI_PB02_I_FLAG12_O_ENCODING             0x35
#define DAI_PB03_I_FLAG12_O_ENCODING             0x35
#define DAI_PB04_I_FLAG12_O_ENCODING             0x35
#define DAI_PB05_I_FLAG12_O_ENCODING             0x35
#define DAI_PB06_I_FLAG12_O_ENCODING             0x35
#define DAI_PB07_I_FLAG12_O_ENCODING             0x35
#define DAI_PB08_I_FLAG12_O_ENCODING             0x35
#define DAI_PB09_I_FLAG12_O_ENCODING             0x35
#define DAI_PB10_I_FLAG12_O_ENCODING             0x35
#define DAI_PB11_I_FLAG12_O_ENCODING             0x35
#define DAI_PB12_I_FLAG12_O_ENCODING             0x35
#define DAI_PB13_I_FLAG12_O_ENCODING             0x35
#define DAI_PB14_I_FLAG12_O_ENCODING             0x35
#define DAI_PB15_I_FLAG12_O_ENCODING             0x35
#define DAI_PB16_I_FLAG12_O_ENCODING             0x35
#define DAI_PB17_I_FLAG12_O_ENCODING             0x35
#define DAI_PB18_I_FLAG12_O_ENCODING             0x35
#define DAI_PB19_I_FLAG12_O_ENCODING             0x35
#define DAI_PB20_I_FLAG12_O_ENCODING             0x35

#define DAI_PB01_I_FLAG13_O_ENCODING             0x36
#define DAI_PB02_I_FLAG13_O_ENCODING             0x36
#define DAI_PB03_I_FLAG13_O_ENCODING             0x36
#define DAI_PB04_I_FLAG13_O_ENCODING             0x36
#define DAI_PB05_I_FLAG13_O_ENCODING             0x36
#define DAI_PB06_I_FLAG13_O_ENCODING             0x36
#define DAI_PB07_I_FLAG13_O_ENCODING             0x36
#define DAI_PB08_I_FLAG13_O_ENCODING             0x36
#define DAI_PB09_I_FLAG13_O_ENCODING             0x36
#define DAI_PB10_I_FLAG13_O_ENCODING             0x36
#define DAI_PB11_I_FLAG13_O_ENCODING             0x36
#define DAI_PB12_I_FLAG13_O_ENCODING             0x36
#define DAI_PB13_I_FLAG13_O_ENCODING             0x36
#define DAI_PB14_I_FLAG13_O_ENCODING             0x36
#define DAI_PB15_I_FLAG13_O_ENCODING             0x36
#define DAI_PB16_I_FLAG13_O_ENCODING             0x36
#define DAI_PB17_I_FLAG13_O_ENCODING             0x36
#define DAI_PB18_I_FLAG13_O_ENCODING             0x36
#define DAI_PB19_I_FLAG13_O_ENCODING             0x36
#define DAI_PB20_I_FLAG13_O_ENCODING             0x36

#define DAI_PB01_I_FLAG14_O_ENCODING             0x37
#define DAI_PB02_I_FLAG14_O_ENCODING             0x37
#define DAI_PB03_I_FLAG14_O_ENCODING             0x37
#define DAI_PB04_I_FLAG14_O_ENCODING             0x37
#define DAI_PB05_I_FLAG14_O_ENCODING             0x37
#define DAI_PB06_I_FLAG14_O_ENCODING             0x37
#define DAI_PB07_I_FLAG14_O_ENCODING             0x37
#define DAI_PB08_I_FLAG14_O_ENCODING             0x37
#define DAI_PB09_I_FLAG14_O_ENCODING             0x37
#define DAI_PB10_I_FLAG14_O_ENCODING             0x37
#define DAI_PB11_I_FLAG14_O_ENCODING             0x37
#define DAI_PB12_I_FLAG14_O_ENCODING             0x37
#define DAI_PB13_I_FLAG14_O_ENCODING             0x37
#define DAI_PB14_I_FLAG14_O_ENCODING             0x37
#define DAI_PB15_I_FLAG14_O_ENCODING             0x37
#define DAI_PB16_I_FLAG14_O_ENCODING             0x37
#define DAI_PB17_I_FLAG14_O_ENCODING             0x37
#define DAI_PB18_I_FLAG14_O_ENCODING             0x37
#define DAI_PB19_I_FLAG14_O_ENCODING             0x37
#define DAI_PB20_I_FLAG14_O_ENCODING             0x37

#define DAI_PB01_I_PCG_CLKA_O_ENCODING           0x38
#define DAI_PB02_I_PCG_CLKA_O_ENCODING           0x38
#define DAI_PB03_I_PCG_CLKA_O_ENCODING           0x38
#define DAI_PB04_I_PCG_CLKA_O_ENCODING           0x38
#define DAI_PB05_I_PCG_CLKA_O_ENCODING           0x38
#define DAI_PB06_I_PCG_CLKA_O_ENCODING           0x38
#define DAI_PB07_I_PCG_CLKA_O_ENCODING           0x38
#define DAI_PB08_I_PCG_CLKA_O_ENCODING           0x38
#define DAI_PB09_I_PCG_CLKA_O_ENCODING           0x38
#define DAI_PB10_I_PCG_CLKA_O_ENCODING           0x38
#define DAI_PB11_I_PCG_CLKA_O_ENCODING           0x38
#define DAI_PB12_I_PCG_CLKA_O_ENCODING           0x38
#define DAI_PB13_I_PCG_CLKA_O_ENCODING           0x38
#define DAI_PB14_I_PCG_CLKA_O_ENCODING           0x38
#define DAI_PB15_I_PCG_CLKA_O_ENCODING           0x38
#define DAI_PB16_I_PCG_CLKA_O_ENCODING           0x38
#define DAI_PB17_I_PCG_CLKA_O_ENCODING           0x38
#define DAI_PB18_I_PCG_CLKA_O_ENCODING           0x38
#define DAI_PB19_I_PCG_CLKA_O_ENCODING           0x38
#define DAI_PB20_I_PCG_CLKA_O_ENCODING           0x38

#define DAI_PB01_I_PCG_CLKB_O_ENCODING           0x39
#define DAI_PB02_I_PCG_CLKB_O_ENCODING           0x39
#define DAI_PB03_I_PCG_CLKB_O_ENCODING           0x39
#define DAI_PB04_I_PCG_CLKB_O_ENCODING           0x39
#define DAI_PB05_I_PCG_CLKB_O_ENCODING           0x39
#define DAI_PB06_I_PCG_CLKB_O_ENCODING           0x39
#define DAI_PB07_I_PCG_CLKB_O_ENCODING           0x39
#define DAI_PB08_I_PCG_CLKB_O_ENCODING           0x39
#define DAI_PB09_I_PCG_CLKB_O_ENCODING           0x39
#define DAI_PB10_I_PCG_CLKB_O_ENCODING           0x39
#define DAI_PB11_I_PCG_CLKB_O_ENCODING           0x39
#define DAI_PB12_I_PCG_CLKB_O_ENCODING           0x39
#define DAI_PB13_I_PCG_CLKB_O_ENCODING           0x39
#define DAI_PB14_I_PCG_CLKB_O_ENCODING           0x39
#define DAI_PB15_I_PCG_CLKB_O_ENCODING           0x39
#define DAI_PB16_I_PCG_CLKB_O_ENCODING           0x39
#define DAI_PB17_I_PCG_CLKB_O_ENCODING           0x39
#define DAI_PB18_I_PCG_CLKB_O_ENCODING           0x39
#define DAI_PB19_I_PCG_CLKB_O_ENCODING           0x39
#define DAI_PB20_I_PCG_CLKB_O_ENCODING           0x39

#define DAI_PB01_I_PCG_FSA_O_ENCODING            0x3A
#define DAI_PB02_I_PCG_FSA_O_ENCODING            0x3A
#define DAI_PB03_I_PCG_FSA_O_ENCODING            0x3A
#define DAI_PB04_I_PCG_FSA_O_ENCODING            0x3A
#define DAI_PB05_I_PCG_FSA_O_ENCODING            0x3A
#define DAI_PB06_I_PCG_FSA_O_ENCODING            0x3A
#define DAI_PB07_I_PCG_FSA_O_ENCODING            0x3A
#define DAI_PB08_I_PCG_FSA_O_ENCODING            0x3A
#define DAI_PB09_I_PCG_FSA_O_ENCODING            0x3A
#define DAI_PB10_I_PCG_FSA_O_ENCODING            0x3A
#define DAI_PB11_I_PCG_FSA_O_ENCODING            0x3A
#define DAI_PB12_I_PCG_FSA_O_ENCODING            0x3A
#define DAI_PB13_I_PCG_FSA_O_ENCODING            0x3A
#define DAI_PB14_I_PCG_FSA_O_ENCODING            0x3A
#define DAI_PB15_I_PCG_FSA_O_ENCODING            0x3A
#define DAI_PB16_I_PCG_FSA_O_ENCODING            0x3A
#define DAI_PB17_I_PCG_FSA_O_ENCODING            0x3A
#define DAI_PB18_I_PCG_FSA_O_ENCODING            0x3A
#define DAI_PB19_I_PCG_FSA_O_ENCODING            0x3A
#define DAI_PB20_I_PCG_FSA_O_ENCODING            0x3A

#define DAI_PB01_I_PCG_FSB_O_ENCODING            0x3B
#define DAI_PB02_I_PCG_FSB_O_ENCODING            0x3B
#define DAI_PB03_I_PCG_FSB_O_ENCODING            0x3B
#define DAI_PB04_I_PCG_FSB_O_ENCODING            0x3B
#define DAI_PB05_I_PCG_FSB_O_ENCODING            0x3B
#define DAI_PB06_I_PCG_FSB_O_ENCODING            0x3B
#define DAI_PB07_I_PCG_FSB_O_ENCODING            0x3B
#define DAI_PB08_I_PCG_FSB_O_ENCODING            0x3B
#define DAI_PB09_I_PCG_FSB_O_ENCODING            0x3B
#define DAI_PB10_I_PCG_FSB_O_ENCODING            0x3B
#define DAI_PB11_I_PCG_FSB_O_ENCODING            0x3B
#define DAI_PB12_I_PCG_FSB_O_ENCODING            0x3B
#define DAI_PB13_I_PCG_FSB_O_ENCODING            0x3B
#define DAI_PB14_I_PCG_FSB_O_ENCODING            0x3B
#define DAI_PB15_I_PCG_FSB_O_ENCODING            0x3B
#define DAI_PB16_I_PCG_FSB_O_ENCODING            0x3B
#define DAI_PB17_I_PCG_FSB_O_ENCODING            0x3B
#define DAI_PB18_I_PCG_FSB_O_ENCODING            0x3B
#define DAI_PB19_I_PCG_FSB_O_ENCODING            0x3B
#define DAI_PB20_I_PCG_FSB_O_ENCODING            0x3B

#define DAI_PB01_I_FLAG15_O_ENCODING             0x3C
#define DAI_PB02_I_FLAG15_O_ENCODING             0x3C
#define DAI_PB03_I_FLAG15_O_ENCODING             0x3C
#define DAI_PB04_I_FLAG15_O_ENCODING             0x3C
#define DAI_PB05_I_FLAG15_O_ENCODING             0x3C
#define DAI_PB06_I_FLAG15_O_ENCODING             0x3C
#define DAI_PB07_I_FLAG15_O_ENCODING             0x3C
#define DAI_PB08_I_FLAG15_O_ENCODING             0x3C
#define DAI_PB09_I_FLAG15_O_ENCODING             0x3C
#define DAI_PB10_I_FLAG15_O_ENCODING             0x3C
#define DAI_PB11_I_FLAG15_O_ENCODING             0x3C
#define DAI_PB12_I_FLAG15_O_ENCODING             0x3C
#define DAI_PB13_I_FLAG15_O_ENCODING             0x3C
#define DAI_PB14_I_FLAG15_O_ENCODING             0x3C
#define DAI_PB15_I_FLAG15_O_ENCODING             0x3C
#define DAI_PB16_I_FLAG15_O_ENCODING             0x3C
#define DAI_PB17_I_FLAG15_O_ENCODING             0x3C
#define DAI_PB18_I_FLAG15_O_ENCODING             0x3C
#define DAI_PB19_I_FLAG15_O_ENCODING             0x3C
#define DAI_PB20_I_FLAG15_O_ENCODING             0x3C

#define DAI_PB01_I_LOW_ENCODING                     0x3E
#define DAI_PB02_I_LOW_ENCODING                     0x3E
#define DAI_PB03_I_LOW_ENCODING                     0x3E
#define DAI_PB04_I_LOW_ENCODING                     0x3E
#define DAI_PB05_I_LOW_ENCODING                     0x3E
#define DAI_PB06_I_LOW_ENCODING                     0x3E
#define DAI_PB07_I_LOW_ENCODING                     0x3E
#define DAI_PB08_I_LOW_ENCODING                     0x3E
#define DAI_PB09_I_LOW_ENCODING                     0x3E
#define DAI_PB10_I_LOW_ENCODING                     0x3E
#define DAI_PB11_I_LOW_ENCODING                     0x3E
#define DAI_PB12_I_LOW_ENCODING                     0x3E
#define DAI_PB13_I_LOW_ENCODING                     0x3E
#define DAI_PB14_I_LOW_ENCODING                     0x3E
#define DAI_PB15_I_LOW_ENCODING                     0x3E
#define DAI_PB16_I_LOW_ENCODING                     0x3E
#define DAI_PB17_I_LOW_ENCODING                     0x3E
#define DAI_PB18_I_LOW_ENCODING                     0x3E
#define DAI_PB19_I_LOW_ENCODING                     0x3E
#define DAI_PB20_I_LOW_ENCODING                     0x3E

#define DAI_PB19_INVERT_LOW_ENCODING                0x00
#define DAI_PB20_INVERT_LOW_ENCODING                0x00

#define DAI_PB19_INVERT_ZERO_ENCODING               0x00
#define DAI_PB20_INVERT_ZERO_ENCODING               0x00

#define INV_DAI_PB19_LOW_ENCODING                   0x00
#define INV_DAI_PB20_LOW_ENCODING                   0x00

#define INV_DAI_PB19_ZERO_ENCODING                  0x00
#define INV_DAI_PB20_ZERO_ENCODING                  0x00

#define DAI_PB01_I_HIGH_ENCODING                    0x3F
#define DAI_PB02_I_HIGH_ENCODING                    0x3F
#define DAI_PB03_I_HIGH_ENCODING                    0x3F
#define DAI_PB04_I_HIGH_ENCODING                    0x3F
#define DAI_PB05_I_HIGH_ENCODING                    0x3F
#define DAI_PB06_I_HIGH_ENCODING                    0x3F
#define DAI_PB07_I_HIGH_ENCODING                    0x3F
#define DAI_PB08_I_HIGH_ENCODING                    0x3F
#define DAI_PB09_I_HIGH_ENCODING                    0x3F
#define DAI_PB10_I_HIGH_ENCODING                    0x3F
#define DAI_PB11_I_HIGH_ENCODING                    0x3F
#define DAI_PB12_I_HIGH_ENCODING                    0x3F
#define DAI_PB13_I_HIGH_ENCODING                    0x3F
#define DAI_PB14_I_HIGH_ENCODING                    0x3F
#define DAI_PB15_I_HIGH_ENCODING                    0x3F
#define DAI_PB16_I_HIGH_ENCODING                    0x3F
#define DAI_PB17_I_HIGH_ENCODING                    0x3F
#define DAI_PB18_I_HIGH_ENCODING                    0x3F
#define DAI_PB19_I_HIGH_ENCODING                    0x3F
#define DAI_PB20_I_HIGH_ENCODING                    0x3F

#define DAI_PB19_INVERT_HIGH_ENCODING               0x01
#define DAI_PB20_INVERT_HIGH_ENCODING               0x01

#define DAI_PB19_INVERT_ONE_ENCODING                0x01
#define DAI_PB20_INVERT_ONE_ENCODING                0x01

#define INV_DAI_PB19_HIGH_ENCODING                  0x01
#define INV_DAI_PB20_HIGH_ENCODING                  0x01

#define INV_DAI_PB19_ONE_ENCODING                   0x01
#define INV_DAI_PB20_ONE_ENCODING                   0x01



//------------------------------------------------------------------------------
//  Group D: Register associations
//------------------------------------------------------------------------------

#define DAI_PB01_I_DAI_PB01_O_REG        0x2460     /* SRU_PIN0 */
#define DAI_PB02_I_DAI_PB01_O_REG        0x2460     /* SRU_PIN0 */
#define DAI_PB03_I_DAI_PB01_O_REG        0x2460     /* SRU_PIN0 */
#define DAI_PB04_I_DAI_PB01_O_REG        0x2460     /* SRU_PIN0 */
#define DAI_PB05_I_DAI_PB01_O_REG        0x2460     /* SRU_PIN0 */
#define DAI_PB06_I_DAI_PB01_O_REG        0x2461     /* SRU_PIN1 */
#define DAI_PB07_I_DAI_PB01_O_REG        0x2461     /* SRU_PIN1 */
#define DAI_PB08_I_DAI_PB01_O_REG        0x2461     /* SRU_PIN1 */
#define DAI_PB09_I_DAI_PB01_O_REG        0x2461     /* SRU_PIN1 */
#define DAI_PB10_I_DAI_PB01_O_REG        0x2461     /* SRU_PIN1 */
#define DAI_PB11_I_DAI_PB01_O_REG        0x2462     /* SRU_PIN2 */
#define DAI_PB12_I_DAI_PB01_O_REG        0x2462     /* SRU_PIN2 */
#define DAI_PB13_I_DAI_PB01_O_REG        0x2462     /* SRU_PIN2 */
#define DAI_PB14_I_DAI_PB01_O_REG        0x2462     /* SRU_PIN2 */
#define DAI_PB15_I_DAI_PB01_O_REG        0x2462     /* SRU_PIN2 */
#define DAI_PB16_I_DAI_PB01_O_REG        0x2463     /* SRU_PIN3 */
#define DAI_PB17_I_DAI_PB01_O_REG        0x2463     /* SRU_PIN3 */
#define DAI_PB18_I_DAI_PB01_O_REG        0x2463     /* SRU_PIN3 */
#define DAI_PB19_I_DAI_PB01_O_REG        0x2463     /* SRU_PIN3 */
#define DAI_PB20_I_DAI_PB01_O_REG        0x2463     /* SRU_PIN3 */

#define DAI_PB01_I_DAI_PB02_O_REG        0x2460     /* SRU_PIN0 */
#define DAI_PB02_I_DAI_PB02_O_REG        0x2460     /* SRU_PIN0 */
#define DAI_PB03_I_DAI_PB02_O_REG        0x2460     /* SRU_PIN0 */
#define DAI_PB04_I_DAI_PB02_O_REG        0x2460     /* SRU_PIN0 */
#define DAI_PB05_I_DAI_PB02_O_REG        0x2460     /* SRU_PIN0 */
#define DAI_PB06_I_DAI_PB02_O_REG        0x2461     /* SRU_PIN1 */
#define DAI_PB07_I_DAI_PB02_O_REG        0x2461     /* SRU_PIN1 */
#define DAI_PB08_I_DAI_PB02_O_REG        0x2461     /* SRU_PIN1 */
#define DAI_PB09_I_DAI_PB02_O_REG        0x2461     /* SRU_PIN1 */
#define DAI_PB10_I_DAI_PB02_O_REG        0x2461     /* SRU_PIN1 */
#define DAI_PB11_I_DAI_PB02_O_REG        0x2462     /* SRU_PIN2 */
#define DAI_PB12_I_DAI_PB02_O_REG        0x2462     /* SRU_PIN2 */
#define DAI_PB13_I_DAI_PB02_O_REG        0x2462     /* SRU_PIN2 */
#define DAI_PB14_I_DAI_PB02_O_REG        0x2462     /* SRU_PIN2 */
#define DAI_PB15_I_DAI_PB02_O_REG        0x2462     /* SRU_PIN2 */
#define DAI_PB16_I_DAI_PB02_O_REG        0x2463     /* SRU_PIN3 */
#define DAI_PB17_I_DAI_PB02_O_REG        0x2463     /* SRU_PIN3 */
#define DAI_PB18_I_DAI_PB02_O_REG        0x2463     /* SRU_PIN3 */
#define DAI_PB19_I_DAI_PB02_O_REG        0x2463     /* SRU_PIN3 */
#define DAI_PB20_I_DAI_PB02_O_REG        0x2463     /* SRU_PIN3 */

#define DAI_PB01_I_DAI_PB03_O_REG        0x2460     /* SRU_PIN0 */
#define DAI_PB02_I_DAI_PB03_O_REG        0x2460     /* SRU_PIN0 */
#define DAI_PB03_I_DAI_PB03_O_REG        0x2460     /* SRU_PIN0 */
#define DAI_PB04_I_DAI_PB03_O_REG        0x2460     /* SRU_PIN0 */
#define DAI_PB05_I_DAI_PB03_O_REG        0x2460     /* SRU_PIN0 */
#define DAI_PB06_I_DAI_PB03_O_REG        0x2461     /* SRU_PIN1 */
#define DAI_PB07_I_DAI_PB03_O_REG        0x2461     /* SRU_PIN1 */
#define DAI_PB08_I_DAI_PB03_O_REG        0x2461     /* SRU_PIN1 */
#define DAI_PB09_I_DAI_PB03_O_REG        0x2461     /* SRU_PIN1 */
#define DAI_PB10_I_DAI_PB03_O_REG        0x2461     /* SRU_PIN1 */
#define DAI_PB11_I_DAI_PB03_O_REG        0x2462     /* SRU_PIN2 */
#define DAI_PB12_I_DAI_PB03_O_REG        0x2462     /* SRU_PIN2 */
#define DAI_PB13_I_DAI_PB03_O_REG        0x2462     /* SRU_PIN2 */
#define DAI_PB14_I_DAI_PB03_O_REG        0x2462     /* SRU_PIN2 */
#define DAI_PB15_I_DAI_PB03_O_REG        0x2462     /* SRU_PIN2 */
#define DAI_PB16_I_DAI_PB03_O_REG        0x2463     /* SRU_PIN3 */
#define DAI_PB17_I_DAI_PB03_O_REG        0x2463     /* SRU_PIN3 */
#define DAI_PB18_I_DAI_PB03_O_REG        0x2463     /* SRU_PIN3 */
#define DAI_PB19_I_DAI_PB03_O_REG        0x2463     /* SRU_PIN3 */
#define DAI_PB20_I_DAI_PB03_O_REG        0x2463     /* SRU_PIN3 */

#define DAI_PB01_I_DAI_PB04_O_REG        0x2460     /* SRU_PIN0 */
#define DAI_PB02_I_DAI_PB04_O_REG        0x2460     /* SRU_PIN0 */
#define DAI_PB03_I_DAI_PB04_O_REG        0x2460     /* SRU_PIN0 */
#define DAI_PB04_I_DAI_PB04_O_REG        0x2460     /* SRU_PIN0 */
#define DAI_PB05_I_DAI_PB04_O_REG        0x2460     /* SRU_PIN0 */
#define DAI_PB06_I_DAI_PB04_O_REG        0x2461     /* SRU_PIN1 */
#define DAI_PB07_I_DAI_PB04_O_REG        0x2461     /* SRU_PIN1 */
#define DAI_PB08_I_DAI_PB04_O_REG        0x2461     /* SRU_PIN1 */
#define DAI_PB09_I_DAI_PB04_O_REG        0x2461     /* SRU_PIN1 */
#define DAI_PB10_I_DAI_PB04_O_REG        0x2461     /* SRU_PIN1 */
#define DAI_PB11_I_DAI_PB04_O_REG        0x2462     /* SRU_PIN2 */
#define DAI_PB12_I_DAI_PB04_O_REG        0x2462     /* SRU_PIN2 */
#define DAI_PB13_I_DAI_PB04_O_REG        0x2462     /* SRU_PIN2 */
#define DAI_PB14_I_DAI_PB04_O_REG        0x2462     /* SRU_PIN2 */
#define DAI_PB15_I_DAI_PB04_O_REG        0x2462     /* SRU_PIN2 */
#define DAI_PB16_I_DAI_PB04_O_REG        0x2463     /* SRU_PIN3 */
#define DAI_PB17_I_DAI_PB04_O_REG        0x2463     /* SRU_PIN3 */
#define DAI_PB18_I_DAI_PB04_O_REG        0x2463     /* SRU_PIN3 */
#define DAI_PB19_I_DAI_PB04_O_REG        0x2463     /* SRU_PIN3 */
#define DAI_PB20_I_DAI_PB04_O_REG        0x2463     /* SRU_PIN3 */

#define DAI_PB01_I_DAI_PB05_O_REG        0x2460     /* SRU_PIN0 */
#define DAI_PB02_I_DAI_PB05_O_REG        0x2460     /* SRU_PIN0 */
#define DAI_PB03_I_DAI_PB05_O_REG        0x2460     /* SRU_PIN0 */
#define DAI_PB04_I_DAI_PB05_O_REG        0x2460     /* SRU_PIN0 */
#define DAI_PB05_I_DAI_PB05_O_REG        0x2460     /* SRU_PIN0 */
#define DAI_PB06_I_DAI_PB05_O_REG        0x2461     /* SRU_PIN1 */
#define DAI_PB07_I_DAI_PB05_O_REG        0x2461     /* SRU_PIN1 */
#define DAI_PB08_I_DAI_PB05_O_REG        0x2461     /* SRU_PIN1 */
#define DAI_PB09_I_DAI_PB05_O_REG        0x2461     /* SRU_PIN1 */
#define DAI_PB10_I_DAI_PB05_O_REG        0x2461     /* SRU_PIN1 */
#define DAI_PB11_I_DAI_PB05_O_REG        0x2462     /* SRU_PIN2 */
#define DAI_PB12_I_DAI_PB05_O_REG        0x2462     /* SRU_PIN2 */
#define DAI_PB13_I_DAI_PB05_O_REG        0x2462     /* SRU_PIN2 */
#define DAI_PB14_I_DAI_PB05_O_REG        0x2462     /* SRU_PIN2 */
#define DAI_PB15_I_DAI_PB05_O_REG        0x2462     /* SRU_PIN2 */
#define DAI_PB16_I_DAI_PB05_O_REG        0x2463     /* SRU_PIN3 */
#define DAI_PB17_I_DAI_PB05_O_REG        0x2463     /* SRU_PIN3 */
#define DAI_PB18_I_DAI_PB05_O_REG        0x2463     /* SRU_PIN3 */
#define DAI_PB19_I_DAI_PB05_O_REG        0x2463     /* SRU_PIN3 */
#define DAI_PB20_I_DAI_PB05_O_REG        0x2463     /* SRU_PIN3 */

#define DAI_PB01_I_DAI_PB06_O_REG        0x2460     /* SRU_PIN0 */
#define DAI_PB02_I_DAI_PB06_O_REG        0x2460     /* SRU_PIN0 */
#define DAI_PB03_I_DAI_PB06_O_REG        0x2460     /* SRU_PIN0 */
#define DAI_PB04_I_DAI_PB06_O_REG        0x2460     /* SRU_PIN0 */
#define DAI_PB05_I_DAI_PB06_O_REG        0x2460     /* SRU_PIN0 */
#define DAI_PB06_I_DAI_PB06_O_REG        0x2461     /* SRU_PIN1 */
#define DAI_PB07_I_DAI_PB06_O_REG        0x2461     /* SRU_PIN1 */
#define DAI_PB08_I_DAI_PB06_O_REG        0x2461     /* SRU_PIN1 */
#define DAI_PB09_I_DAI_PB06_O_REG        0x2461     /* SRU_PIN1 */
#define DAI_PB10_I_DAI_PB06_O_REG        0x2461     /* SRU_PIN1 */
#define DAI_PB11_I_DAI_PB06_O_REG        0x2462     /* SRU_PIN2 */
#define DAI_PB12_I_DAI_PB06_O_REG        0x2462     /* SRU_PIN2 */
#define DAI_PB13_I_DAI_PB06_O_REG        0x2462     /* SRU_PIN2 */
#define DAI_PB14_I_DAI_PB06_O_REG        0x2462     /* SRU_PIN2 */
#define DAI_PB15_I_DAI_PB06_O_REG        0x2462     /* SRU_PIN2 */
#define DAI_PB16_I_DAI_PB06_O_REG        0x2463     /* SRU_PIN3 */
#define DAI_PB17_I_DAI_PB06_O_REG        0x2463     /* SRU_PIN3 */
#define DAI_PB18_I_DAI_PB06_O_REG        0x2463     /* SRU_PIN3 */
#define DAI_PB19_I_DAI_PB06_O_REG        0x2463     /* SRU_PIN3 */
#define DAI_PB20_I_DAI_PB06_O_REG        0x2463     /* SRU_PIN3 */

#define DAI_PB01_I_DAI_PB07_O_REG        0x2460     /* SRU_PIN0 */
#define DAI_PB02_I_DAI_PB07_O_REG        0x2460     /* SRU_PIN0 */
#define DAI_PB03_I_DAI_PB07_O_REG        0x2460     /* SRU_PIN0 */
#define DAI_PB04_I_DAI_PB07_O_REG        0x2460     /* SRU_PIN0 */
#define DAI_PB05_I_DAI_PB07_O_REG        0x2460     /* SRU_PIN0 */
#define DAI_PB06_I_DAI_PB07_O_REG        0x2461     /* SRU_PIN1 */
#define DAI_PB07_I_DAI_PB07_O_REG        0x2461     /* SRU_PIN1 */
#define DAI_PB08_I_DAI_PB07_O_REG        0x2461     /* SRU_PIN1 */
#define DAI_PB09_I_DAI_PB07_O_REG        0x2461     /* SRU_PIN1 */
#define DAI_PB10_I_DAI_PB07_O_REG        0x2461     /* SRU_PIN1 */
#define DAI_PB11_I_DAI_PB07_O_REG        0x2462     /* SRU_PIN2 */
#define DAI_PB12_I_DAI_PB07_O_REG        0x2462     /* SRU_PIN2 */
#define DAI_PB13_I_DAI_PB07_O_REG        0x2462     /* SRU_PIN2 */
#define DAI_PB14_I_DAI_PB07_O_REG        0x2462     /* SRU_PIN2 */
#define DAI_PB15_I_DAI_PB07_O_REG        0x2462     /* SRU_PIN2 */
#define DAI_PB16_I_DAI_PB07_O_REG        0x2463     /* SRU_PIN3 */
#define DAI_PB17_I_DAI_PB07_O_REG        0x2463     /* SRU_PIN3 */
#define DAI_PB18_I_DAI_PB07_O_REG        0x2463     /* SRU_PIN3 */
#define DAI_PB19_I_DAI_PB07_O_REG        0x2463     /* SRU_PIN3 */
#define DAI_PB20_I_DAI_PB07_O_REG        0x2463     /* SRU_PIN3 */

#define DAI_PB01_I_DAI_PB08_O_REG        0x2460     /* SRU_PIN0 */
#define DAI_PB02_I_DAI_PB08_O_REG        0x2460     /* SRU_PIN0 */
#define DAI_PB03_I_DAI_PB08_O_REG        0x2460     /* SRU_PIN0 */
#define DAI_PB04_I_DAI_PB08_O_REG        0x2460     /* SRU_PIN0 */
#define DAI_PB05_I_DAI_PB08_O_REG        0x2460     /* SRU_PIN0 */
#define DAI_PB06_I_DAI_PB08_O_REG        0x2461     /* SRU_PIN1 */
#define DAI_PB07_I_DAI_PB08_O_REG        0x2461     /* SRU_PIN1 */
#define DAI_PB08_I_DAI_PB08_O_REG        0x2461     /* SRU_PIN1 */
#define DAI_PB09_I_DAI_PB08_O_REG        0x2461     /* SRU_PIN1 */
#define DAI_PB10_I_DAI_PB08_O_REG        0x2461     /* SRU_PIN1 */
#define DAI_PB11_I_DAI_PB08_O_REG        0x2462     /* SRU_PIN2 */
#define DAI_PB12_I_DAI_PB08_O_REG        0x2462     /* SRU_PIN2 */
#define DAI_PB13_I_DAI_PB08_O_REG        0x2462     /* SRU_PIN2 */
#define DAI_PB14_I_DAI_PB08_O_REG        0x2462     /* SRU_PIN2 */
#define DAI_PB15_I_DAI_PB08_O_REG        0x2462     /* SRU_PIN2 */
#define DAI_PB16_I_DAI_PB08_O_REG        0x2463     /* SRU_PIN3 */
#define DAI_PB17_I_DAI_PB08_O_REG        0x2463     /* SRU_PIN3 */
#define DAI_PB18_I_DAI_PB08_O_REG        0x2463     /* SRU_PIN3 */
#define DAI_PB19_I_DAI_PB08_O_REG        0x2463     /* SRU_PIN3 */
#define DAI_PB20_I_DAI_PB08_O_REG        0x2463     /* SRU_PIN3 */

#define DAI_PB01_I_DAI_PB09_O_REG        0x2460     /* SRU_PIN0 */
#define DAI_PB02_I_DAI_PB09_O_REG        0x2460     /* SRU_PIN0 */
#define DAI_PB03_I_DAI_PB09_O_REG        0x2460     /* SRU_PIN0 */
#define DAI_PB04_I_DAI_PB09_O_REG        0x2460     /* SRU_PIN0 */
#define DAI_PB05_I_DAI_PB09_O_REG        0x2460     /* SRU_PIN0 */
#define DAI_PB06_I_DAI_PB09_O_REG        0x2461     /* SRU_PIN1 */
#define DAI_PB07_I_DAI_PB09_O_REG        0x2461     /* SRU_PIN1 */
#define DAI_PB08_I_DAI_PB09_O_REG        0x2461     /* SRU_PIN1 */
#define DAI_PB09_I_DAI_PB09_O_REG        0x2461     /* SRU_PIN1 */
#define DAI_PB10_I_DAI_PB09_O_REG        0x2461     /* SRU_PIN1 */
#define DAI_PB11_I_DAI_PB09_O_REG        0x2462     /* SRU_PIN2 */
#define DAI_PB12_I_DAI_PB09_O_REG        0x2462     /* SRU_PIN2 */
#define DAI_PB13_I_DAI_PB09_O_REG        0x2462     /* SRU_PIN2 */
#define DAI_PB14_I_DAI_PB09_O_REG        0x2462     /* SRU_PIN2 */
#define DAI_PB15_I_DAI_PB09_O_REG        0x2462     /* SRU_PIN2 */
#define DAI_PB16_I_DAI_PB09_O_REG        0x2463     /* SRU_PIN3 */
#define DAI_PB17_I_DAI_PB09_O_REG        0x2463     /* SRU_PIN3 */
#define DAI_PB18_I_DAI_PB09_O_REG        0x2463     /* SRU_PIN3 */
#define DAI_PB19_I_DAI_PB09_O_REG        0x2463     /* SRU_PIN3 */
#define DAI_PB20_I_DAI_PB09_O_REG        0x2463     /* SRU_PIN3 */

#define DAI_PB01_I_DAI_PB10_O_REG        0x2460     /* SRU_PIN0 */
#define DAI_PB02_I_DAI_PB10_O_REG        0x2460     /* SRU_PIN0 */
#define DAI_PB03_I_DAI_PB10_O_REG        0x2460     /* SRU_PIN0 */
#define DAI_PB04_I_DAI_PB10_O_REG        0x2460     /* SRU_PIN0 */
#define DAI_PB05_I_DAI_PB10_O_REG        0x2460     /* SRU_PIN0 */
#define DAI_PB06_I_DAI_PB10_O_REG        0x2461     /* SRU_PIN1 */
#define DAI_PB07_I_DAI_PB10_O_REG        0x2461     /* SRU_PIN1 */
#define DAI_PB08_I_DAI_PB10_O_REG        0x2461     /* SRU_PIN1 */
#define DAI_PB09_I_DAI_PB10_O_REG        0x2461     /* SRU_PIN1 */
#define DAI_PB10_I_DAI_PB10_O_REG        0x2461     /* SRU_PIN1 */
#define DAI_PB11_I_DAI_PB10_O_REG        0x2462     /* SRU_PIN2 */
#define DAI_PB12_I_DAI_PB10_O_REG        0x2462     /* SRU_PIN2 */
#define DAI_PB13_I_DAI_PB10_O_REG        0x2462     /* SRU_PIN2 */
#define DAI_PB14_I_DAI_PB10_O_REG        0x2462     /* SRU_PIN2 */
#define DAI_PB15_I_DAI_PB10_O_REG        0x2462     /* SRU_PIN2 */
#define DAI_PB16_I_DAI_PB10_O_REG        0x2463     /* SRU_PIN3 */
#define DAI_PB17_I_DAI_PB10_O_REG        0x2463     /* SRU_PIN3 */
#define DAI_PB18_I_DAI_PB10_O_REG        0x2463     /* SRU_PIN3 */
#define DAI_PB19_I_DAI_PB10_O_REG        0x2463     /* SRU_PIN3 */
#define DAI_PB20_I_DAI_PB10_O_REG        0x2463     /* SRU_PIN3 */

#define DAI_PB01_I_DAI_PB11_O_REG        0x2460     /* SRU_PIN0 */
#define DAI_PB02_I_DAI_PB11_O_REG        0x2460     /* SRU_PIN0 */
#define DAI_PB03_I_DAI_PB11_O_REG        0x2460     /* SRU_PIN0 */
#define DAI_PB04_I_DAI_PB11_O_REG        0x2460     /* SRU_PIN0 */
#define DAI_PB05_I_DAI_PB11_O_REG        0x2460     /* SRU_PIN0 */
#define DAI_PB06_I_DAI_PB11_O_REG        0x2461     /* SRU_PIN1 */
#define DAI_PB07_I_DAI_PB11_O_REG        0x2461     /* SRU_PIN1 */
#define DAI_PB08_I_DAI_PB11_O_REG        0x2461     /* SRU_PIN1 */
#define DAI_PB09_I_DAI_PB11_O_REG        0x2461     /* SRU_PIN1 */
#define DAI_PB10_I_DAI_PB11_O_REG        0x2461     /* SRU_PIN1 */
#define DAI_PB11_I_DAI_PB11_O_REG        0x2462     /* SRU_PIN2 */
#define DAI_PB12_I_DAI_PB11_O_REG        0x2462     /* SRU_PIN2 */
#define DAI_PB13_I_DAI_PB11_O_REG        0x2462     /* SRU_PIN2 */
#define DAI_PB14_I_DAI_PB11_O_REG        0x2462     /* SRU_PIN2 */
#define DAI_PB15_I_DAI_PB11_O_REG        0x2462     /* SRU_PIN2 */
#define DAI_PB16_I_DAI_PB11_O_REG        0x2463     /* SRU_PIN3 */
#define DAI_PB17_I_DAI_PB11_O_REG        0x2463     /* SRU_PIN3 */
#define DAI_PB18_I_DAI_PB11_O_REG        0x2463     /* SRU_PIN3 */
#define DAI_PB19_I_DAI_PB11_O_REG        0x2463     /* SRU_PIN3 */
#define DAI_PB20_I_DAI_PB11_O_REG        0x2463     /* SRU_PIN3 */

#define DAI_PB01_I_DAI_PB12_O_REG        0x2460     /* SRU_PIN0 */
#define DAI_PB02_I_DAI_PB12_O_REG        0x2460     /* SRU_PIN0 */
#define DAI_PB03_I_DAI_PB12_O_REG        0x2460     /* SRU_PIN0 */
#define DAI_PB04_I_DAI_PB12_O_REG        0x2460     /* SRU_PIN0 */
#define DAI_PB05_I_DAI_PB12_O_REG        0x2460     /* SRU_PIN0 */
#define DAI_PB06_I_DAI_PB12_O_REG        0x2461     /* SRU_PIN1 */
#define DAI_PB07_I_DAI_PB12_O_REG        0x2461     /* SRU_PIN1 */
#define DAI_PB08_I_DAI_PB12_O_REG        0x2461     /* SRU_PIN1 */
#define DAI_PB09_I_DAI_PB12_O_REG        0x2461     /* SRU_PIN1 */
#define DAI_PB10_I_DAI_PB12_O_REG        0x2461     /* SRU_PIN1 */
#define DAI_PB11_I_DAI_PB12_O_REG        0x2462     /* SRU_PIN2 */
#define DAI_PB12_I_DAI_PB12_O_REG        0x2462     /* SRU_PIN2 */
#define DAI_PB13_I_DAI_PB12_O_REG        0x2462     /* SRU_PIN2 */
#define DAI_PB14_I_DAI_PB12_O_REG        0x2462     /* SRU_PIN2 */
#define DAI_PB15_I_DAI_PB12_O_REG        0x2462     /* SRU_PIN2 */
#define DAI_PB16_I_DAI_PB12_O_REG        0x2463     /* SRU_PIN3 */
#define DAI_PB17_I_DAI_PB12_O_REG        0x2463     /* SRU_PIN3 */
#define DAI_PB18_I_DAI_PB12_O_REG        0x2463     /* SRU_PIN3 */
#define DAI_PB19_I_DAI_PB12_O_REG        0x2463     /* SRU_PIN3 */
#define DAI_PB20_I_DAI_PB12_O_REG        0x2463     /* SRU_PIN3 */

#define DAI_PB01_I_DAI_PB13_O_REG        0x2460     /* SRU_PIN0 */
#define DAI_PB02_I_DAI_PB13_O_REG        0x2460     /* SRU_PIN0 */
#define DAI_PB03_I_DAI_PB13_O_REG        0x2460     /* SRU_PIN0 */
#define DAI_PB04_I_DAI_PB13_O_REG        0x2460     /* SRU_PIN0 */
#define DAI_PB05_I_DAI_PB13_O_REG        0x2460     /* SRU_PIN0 */
#define DAI_PB06_I_DAI_PB13_O_REG        0x2461     /* SRU_PIN1 */
#define DAI_PB07_I_DAI_PB13_O_REG        0x2461     /* SRU_PIN1 */
#define DAI_PB08_I_DAI_PB13_O_REG        0x2461     /* SRU_PIN1 */
#define DAI_PB09_I_DAI_PB13_O_REG        0x2461     /* SRU_PIN1 */
#define DAI_PB10_I_DAI_PB13_O_REG        0x2461     /* SRU_PIN1 */
#define DAI_PB11_I_DAI_PB13_O_REG        0x2462     /* SRU_PIN2 */
#define DAI_PB12_I_DAI_PB13_O_REG        0x2462     /* SRU_PIN2 */
#define DAI_PB13_I_DAI_PB13_O_REG        0x2462     /* SRU_PIN2 */
#define DAI_PB14_I_DAI_PB13_O_REG        0x2462     /* SRU_PIN2 */
#define DAI_PB15_I_DAI_PB13_O_REG        0x2462     /* SRU_PIN2 */
#define DAI_PB16_I_DAI_PB13_O_REG        0x2463     /* SRU_PIN3 */
#define DAI_PB17_I_DAI_PB13_O_REG        0x2463     /* SRU_PIN3 */
#define DAI_PB18_I_DAI_PB13_O_REG        0x2463     /* SRU_PIN3 */
#define DAI_PB19_I_DAI_PB13_O_REG        0x2463     /* SRU_PIN3 */
#define DAI_PB20_I_DAI_PB13_O_REG        0x2463     /* SRU_PIN3 */

#define DAI_PB01_I_DAI_PB14_O_REG        0x2460     /* SRU_PIN0 */
#define DAI_PB02_I_DAI_PB14_O_REG        0x2460     /* SRU_PIN0 */
#define DAI_PB03_I_DAI_PB14_O_REG        0x2460     /* SRU_PIN0 */
#define DAI_PB04_I_DAI_PB14_O_REG        0x2460     /* SRU_PIN0 */
#define DAI_PB05_I_DAI_PB14_O_REG        0x2460     /* SRU_PIN0 */
#define DAI_PB06_I_DAI_PB14_O_REG        0x2461     /* SRU_PIN1 */
#define DAI_PB07_I_DAI_PB14_O_REG        0x2461     /* SRU_PIN1 */
#define DAI_PB08_I_DAI_PB14_O_REG        0x2461     /* SRU_PIN1 */
#define DAI_PB09_I_DAI_PB14_O_REG        0x2461     /* SRU_PIN1 */
#define DAI_PB10_I_DAI_PB14_O_REG        0x2461     /* SRU_PIN1 */
#define DAI_PB11_I_DAI_PB14_O_REG        0x2462     /* SRU_PIN2 */
#define DAI_PB12_I_DAI_PB14_O_REG        0x2462     /* SRU_PIN2 */
#define DAI_PB13_I_DAI_PB14_O_REG        0x2462     /* SRU_PIN2 */
#define DAI_PB14_I_DAI_PB14_O_REG        0x2462     /* SRU_PIN2 */
#define DAI_PB15_I_DAI_PB14_O_REG        0x2462     /* SRU_PIN2 */
#define DAI_PB16_I_DAI_PB14_O_REG        0x2463     /* SRU_PIN3 */
#define DAI_PB17_I_DAI_PB14_O_REG        0x2463     /* SRU_PIN3 */
#define DAI_PB18_I_DAI_PB14_O_REG        0x2463     /* SRU_PIN3 */
#define DAI_PB19_I_DAI_PB14_O_REG        0x2463     /* SRU_PIN3 */
#define DAI_PB20_I_DAI_PB14_O_REG        0x2463     /* SRU_PIN3 */

#define DAI_PB01_I_DAI_PB15_O_REG        0x2460     /* SRU_PIN0 */
#define DAI_PB02_I_DAI_PB15_O_REG        0x2460     /* SRU_PIN0 */
#define DAI_PB03_I_DAI_PB15_O_REG        0x2460     /* SRU_PIN0 */
#define DAI_PB04_I_DAI_PB15_O_REG        0x2460     /* SRU_PIN0 */
#define DAI_PB05_I_DAI_PB15_O_REG        0x2460     /* SRU_PIN0 */
#define DAI_PB06_I_DAI_PB15_O_REG        0x2461     /* SRU_PIN1 */
#define DAI_PB07_I_DAI_PB15_O_REG        0x2461     /* SRU_PIN1 */
#define DAI_PB08_I_DAI_PB15_O_REG        0x2461     /* SRU_PIN1 */
#define DAI_PB09_I_DAI_PB15_O_REG        0x2461     /* SRU_PIN1 */
#define DAI_PB10_I_DAI_PB15_O_REG        0x2461     /* SRU_PIN1 */
#define DAI_PB11_I_DAI_PB15_O_REG        0x2462     /* SRU_PIN2 */
#define DAI_PB12_I_DAI_PB15_O_REG        0x2462     /* SRU_PIN2 */
#define DAI_PB13_I_DAI_PB15_O_REG        0x2462     /* SRU_PIN2 */
#define DAI_PB14_I_DAI_PB15_O_REG        0x2462     /* SRU_PIN2 */
#define DAI_PB15_I_DAI_PB15_O_REG        0x2462     /* SRU_PIN2 */
#define DAI_PB16_I_DAI_PB15_O_REG        0x2463     /* SRU_PIN3 */
#define DAI_PB17_I_DAI_PB15_O_REG        0x2463     /* SRU_PIN3 */
#define DAI_PB18_I_DAI_PB15_O_REG        0x2463     /* SRU_PIN3 */
#define DAI_PB19_I_DAI_PB15_O_REG        0x2463     /* SRU_PIN3 */
#define DAI_PB20_I_DAI_PB15_O_REG        0x2463     /* SRU_PIN3 */

#define DAI_PB01_I_DAI_PB16_O_REG        0x2460     /* SRU_PIN0 */
#define DAI_PB02_I_DAI_PB16_O_REG        0x2460     /* SRU_PIN0 */
#define DAI_PB03_I_DAI_PB16_O_REG        0x2460     /* SRU_PIN0 */
#define DAI_PB04_I_DAI_PB16_O_REG        0x2460     /* SRU_PIN0 */
#define DAI_PB05_I_DAI_PB16_O_REG        0x2460     /* SRU_PIN0 */
#define DAI_PB06_I_DAI_PB16_O_REG        0x2461     /* SRU_PIN1 */
#define DAI_PB07_I_DAI_PB16_O_REG        0x2461     /* SRU_PIN1 */
#define DAI_PB08_I_DAI_PB16_O_REG        0x2461     /* SRU_PIN1 */
#define DAI_PB09_I_DAI_PB16_O_REG        0x2461     /* SRU_PIN1 */
#define DAI_PB10_I_DAI_PB16_O_REG        0x2461     /* SRU_PIN1 */
#define DAI_PB11_I_DAI_PB16_O_REG        0x2462     /* SRU_PIN2 */
#define DAI_PB12_I_DAI_PB16_O_REG        0x2462     /* SRU_PIN2 */
#define DAI_PB13_I_DAI_PB16_O_REG        0x2462     /* SRU_PIN2 */
#define DAI_PB14_I_DAI_PB16_O_REG        0x2462     /* SRU_PIN2 */
#define DAI_PB15_I_DAI_PB16_O_REG        0x2462     /* SRU_PIN2 */
#define DAI_PB16_I_DAI_PB16_O_REG        0x2463     /* SRU_PIN3 */
#define DAI_PB17_I_DAI_PB16_O_REG        0x2463     /* SRU_PIN3 */
#define DAI_PB18_I_DAI_PB16_O_REG        0x2463     /* SRU_PIN3 */
#define DAI_PB19_I_DAI_PB16_O_REG        0x2463     /* SRU_PIN3 */
#define DAI_PB20_I_DAI_PB16_O_REG        0x2463     /* SRU_PIN3 */

#define DAI_PB01_I_DAI_PB17_O_REG        0x2460     /* SRU_PIN0 */
#define DAI_PB02_I_DAI_PB17_O_REG        0x2460     /* SRU_PIN0 */
#define DAI_PB03_I_DAI_PB17_O_REG        0x2460     /* SRU_PIN0 */
#define DAI_PB04_I_DAI_PB17_O_REG        0x2460     /* SRU_PIN0 */
#define DAI_PB05_I_DAI_PB17_O_REG        0x2460     /* SRU_PIN0 */
#define DAI_PB06_I_DAI_PB17_O_REG        0x2461     /* SRU_PIN1 */
#define DAI_PB07_I_DAI_PB17_O_REG        0x2461     /* SRU_PIN1 */
#define DAI_PB08_I_DAI_PB17_O_REG        0x2461     /* SRU_PIN1 */
#define DAI_PB09_I_DAI_PB17_O_REG        0x2461     /* SRU_PIN1 */
#define DAI_PB10_I_DAI_PB17_O_REG        0x2461     /* SRU_PIN1 */
#define DAI_PB11_I_DAI_PB17_O_REG        0x2462     /* SRU_PIN2 */
#define DAI_PB12_I_DAI_PB17_O_REG        0x2462     /* SRU_PIN2 */
#define DAI_PB13_I_DAI_PB17_O_REG        0x2462     /* SRU_PIN2 */
#define DAI_PB14_I_DAI_PB17_O_REG        0x2462     /* SRU_PIN2 */
#define DAI_PB15_I_DAI_PB17_O_REG        0x2462     /* SRU_PIN2 */
#define DAI_PB16_I_DAI_PB17_O_REG        0x2463     /* SRU_PIN3 */
#define DAI_PB17_I_DAI_PB17_O_REG        0x2463     /* SRU_PIN3 */
#define DAI_PB18_I_DAI_PB17_O_REG        0x2463     /* SRU_PIN3 */
#define DAI_PB19_I_DAI_PB17_O_REG        0x2463     /* SRU_PIN3 */
#define DAI_PB20_I_DAI_PB17_O_REG        0x2463     /* SRU_PIN3 */

#define DAI_PB01_I_DAI_PB18_O_REG        0x2460     /* SRU_PIN0 */
#define DAI_PB02_I_DAI_PB18_O_REG        0x2460     /* SRU_PIN0 */
#define DAI_PB03_I_DAI_PB18_O_REG        0x2460     /* SRU_PIN0 */
#define DAI_PB04_I_DAI_PB18_O_REG        0x2460     /* SRU_PIN0 */
#define DAI_PB05_I_DAI_PB18_O_REG        0x2460     /* SRU_PIN0 */
#define DAI_PB06_I_DAI_PB18_O_REG        0x2461     /* SRU_PIN1 */
#define DAI_PB07_I_DAI_PB18_O_REG        0x2461     /* SRU_PIN1 */
#define DAI_PB08_I_DAI_PB18_O_REG        0x2461     /* SRU_PIN1 */
#define DAI_PB09_I_DAI_PB18_O_REG        0x2461     /* SRU_PIN1 */
#define DAI_PB10_I_DAI_PB18_O_REG        0x2461     /* SRU_PIN1 */
#define DAI_PB11_I_DAI_PB18_O_REG        0x2462     /* SRU_PIN2 */
#define DAI_PB12_I_DAI_PB18_O_REG        0x2462     /* SRU_PIN2 */
#define DAI_PB13_I_DAI_PB18_O_REG        0x2462     /* SRU_PIN2 */
#define DAI_PB14_I_DAI_PB18_O_REG        0x2462     /* SRU_PIN2 */
#define DAI_PB15_I_DAI_PB18_O_REG        0x2462     /* SRU_PIN2 */
#define DAI_PB16_I_DAI_PB18_O_REG        0x2463     /* SRU_PIN3 */
#define DAI_PB17_I_DAI_PB18_O_REG        0x2463     /* SRU_PIN3 */
#define DAI_PB18_I_DAI_PB18_O_REG        0x2463     /* SRU_PIN3 */
#define DAI_PB19_I_DAI_PB18_O_REG        0x2463     /* SRU_PIN3 */
#define DAI_PB20_I_DAI_PB18_O_REG        0x2463     /* SRU_PIN3 */

#define DAI_PB01_I_DAI_PB19_O_REG        0x2460     /* SRU_PIN0 */
#define DAI_PB02_I_DAI_PB19_O_REG        0x2460     /* SRU_PIN0 */
#define DAI_PB03_I_DAI_PB19_O_REG        0x2460     /* SRU_PIN0 */
#define DAI_PB04_I_DAI_PB19_O_REG        0x2460     /* SRU_PIN0 */
#define DAI_PB05_I_DAI_PB19_O_REG        0x2460     /* SRU_PIN0 */
#define DAI_PB06_I_DAI_PB19_O_REG        0x2461     /* SRU_PIN1 */
#define DAI_PB07_I_DAI_PB19_O_REG        0x2461     /* SRU_PIN1 */
#define DAI_PB08_I_DAI_PB19_O_REG        0x2461     /* SRU_PIN1 */
#define DAI_PB09_I_DAI_PB19_O_REG        0x2461     /* SRU_PIN1 */
#define DAI_PB10_I_DAI_PB19_O_REG        0x2461     /* SRU_PIN1 */
#define DAI_PB11_I_DAI_PB19_O_REG        0x2462     /* SRU_PIN2 */
#define DAI_PB12_I_DAI_PB19_O_REG        0x2462     /* SRU_PIN2 */
#define DAI_PB13_I_DAI_PB19_O_REG        0x2462     /* SRU_PIN2 */
#define DAI_PB14_I_DAI_PB19_O_REG        0x2462     /* SRU_PIN2 */
#define DAI_PB15_I_DAI_PB19_O_REG        0x2462     /* SRU_PIN2 */
#define DAI_PB16_I_DAI_PB19_O_REG        0x2463     /* SRU_PIN3 */
#define DAI_PB17_I_DAI_PB19_O_REG        0x2463     /* SRU_PIN3 */
#define DAI_PB18_I_DAI_PB19_O_REG        0x2463     /* SRU_PIN3 */
#define DAI_PB19_I_DAI_PB19_O_REG        0x2463     /* SRU_PIN3 */
#define DAI_PB20_I_DAI_PB19_O_REG        0x2463     /* SRU_PIN3 */

#define DAI_PB01_I_DAI_PB20_O_REG        0x2460     /* SRU_PIN0 */
#define DAI_PB02_I_DAI_PB20_O_REG        0x2460     /* SRU_PIN0 */
#define DAI_PB03_I_DAI_PB20_O_REG        0x2460     /* SRU_PIN0 */
#define DAI_PB04_I_DAI_PB20_O_REG        0x2460     /* SRU_PIN0 */
#define DAI_PB05_I_DAI_PB20_O_REG        0x2460     /* SRU_PIN0 */
#define DAI_PB06_I_DAI_PB20_O_REG        0x2461     /* SRU_PIN1 */
#define DAI_PB07_I_DAI_PB20_O_REG        0x2461     /* SRU_PIN1 */
#define DAI_PB08_I_DAI_PB20_O_REG        0x2461     /* SRU_PIN1 */
#define DAI_PB09_I_DAI_PB20_O_REG        0x2461     /* SRU_PIN1 */
#define DAI_PB10_I_DAI_PB20_O_REG        0x2461     /* SRU_PIN1 */
#define DAI_PB11_I_DAI_PB20_O_REG        0x2462     /* SRU_PIN2 */
#define DAI_PB12_I_DAI_PB20_O_REG        0x2462     /* SRU_PIN2 */
#define DAI_PB13_I_DAI_PB20_O_REG        0x2462     /* SRU_PIN2 */
#define DAI_PB14_I_DAI_PB20_O_REG        0x2462     /* SRU_PIN2 */
#define DAI_PB15_I_DAI_PB20_O_REG        0x2462     /* SRU_PIN2 */
#define DAI_PB16_I_DAI_PB20_O_REG        0x2463     /* SRU_PIN3 */
#define DAI_PB17_I_DAI_PB20_O_REG        0x2463     /* SRU_PIN3 */
#define DAI_PB18_I_DAI_PB20_O_REG        0x2463     /* SRU_PIN3 */
#define DAI_PB19_I_DAI_PB20_O_REG        0x2463     /* SRU_PIN3 */
#define DAI_PB20_I_DAI_PB20_O_REG        0x2463     /* SRU_PIN3 */

#define DAI_PB01_I_SPORT0_DA_O_REG    0x2460     /* SRU_PIN0 */
#define DAI_PB02_I_SPORT0_DA_O_REG    0x2460     /* SRU_PIN0 */
#define DAI_PB03_I_SPORT0_DA_O_REG    0x2460     /* SRU_PIN0 */
#define DAI_PB04_I_SPORT0_DA_O_REG    0x2460     /* SRU_PIN0 */
#define DAI_PB05_I_SPORT0_DA_O_REG    0x2460     /* SRU_PIN0 */
#define DAI_PB06_I_SPORT0_DA_O_REG    0x2461     /* SRU_PIN1 */
#define DAI_PB07_I_SPORT0_DA_O_REG    0x2461     /* SRU_PIN1 */
#define DAI_PB08_I_SPORT0_DA_O_REG    0x2461     /* SRU_PIN1 */
#define DAI_PB09_I_SPORT0_DA_O_REG    0x2461     /* SRU_PIN1 */
#define DAI_PB10_I_SPORT0_DA_O_REG    0x2461     /* SRU_PIN1 */
#define DAI_PB11_I_SPORT0_DA_O_REG    0x2462     /* SRU_PIN2 */
#define DAI_PB12_I_SPORT0_DA_O_REG    0x2462     /* SRU_PIN2 */
#define DAI_PB13_I_SPORT0_DA_O_REG    0x2462     /* SRU_PIN2 */
#define DAI_PB14_I_SPORT0_DA_O_REG    0x2462     /* SRU_PIN2 */
#define DAI_PB15_I_SPORT0_DA_O_REG    0x2462     /* SRU_PIN2 */
#define DAI_PB16_I_SPORT0_DA_O_REG    0x2463     /* SRU_PIN3 */
#define DAI_PB17_I_SPORT0_DA_O_REG    0x2463     /* SRU_PIN3 */
#define DAI_PB18_I_SPORT0_DA_O_REG    0x2463     /* SRU_PIN3 */
#define DAI_PB19_I_SPORT0_DA_O_REG    0x2463     /* SRU_PIN3 */
#define DAI_PB20_I_SPORT0_DA_O_REG    0x2463     /* SRU_PIN3 */

#define DAI_PB01_I_SPORT0_DB_O_REG    0x2460     /* SRU_PIN0 */
#define DAI_PB02_I_SPORT0_DB_O_REG    0x2460     /* SRU_PIN0 */
#define DAI_PB03_I_SPORT0_DB_O_REG    0x2460     /* SRU_PIN0 */
#define DAI_PB04_I_SPORT0_DB_O_REG    0x2460     /* SRU_PIN0 */
#define DAI_PB05_I_SPORT0_DB_O_REG    0x2460     /* SRU_PIN0 */
#define DAI_PB06_I_SPORT0_DB_O_REG    0x2461     /* SRU_PIN1 */
#define DAI_PB07_I_SPORT0_DB_O_REG    0x2461     /* SRU_PIN1 */
#define DAI_PB08_I_SPORT0_DB_O_REG    0x2461     /* SRU_PIN1 */
#define DAI_PB09_I_SPORT0_DB_O_REG    0x2461     /* SRU_PIN1 */
#define DAI_PB10_I_SPORT0_DB_O_REG    0x2461     /* SRU_PIN1 */
#define DAI_PB11_I_SPORT0_DB_O_REG    0x2462     /* SRU_PIN2 */
#define DAI_PB12_I_SPORT0_DB_O_REG    0x2462     /* SRU_PIN2 */
#define DAI_PB13_I_SPORT0_DB_O_REG    0x2462     /* SRU_PIN2 */
#define DAI_PB14_I_SPORT0_DB_O_REG    0x2462     /* SRU_PIN2 */
#define DAI_PB15_I_SPORT0_DB_O_REG    0x2462     /* SRU_PIN2 */
#define DAI_PB16_I_SPORT0_DB_O_REG    0x2463     /* SRU_PIN3 */
#define DAI_PB17_I_SPORT0_DB_O_REG    0x2463     /* SRU_PIN3 */
#define DAI_PB18_I_SPORT0_DB_O_REG    0x2463     /* SRU_PIN3 */
#define DAI_PB19_I_SPORT0_DB_O_REG    0x2463     /* SRU_PIN3 */
#define DAI_PB20_I_SPORT0_DB_O_REG    0x2463     /* SRU_PIN3 */

#define DAI_PB01_I_SPORT1_DA_O_REG    0x2460     /* SRU_PIN0 */
#define DAI_PB02_I_SPORT1_DA_O_REG    0x2460     /* SRU_PIN0 */
#define DAI_PB03_I_SPORT1_DA_O_REG    0x2460     /* SRU_PIN0 */
#define DAI_PB04_I_SPORT1_DA_O_REG    0x2460     /* SRU_PIN0 */
#define DAI_PB05_I_SPORT1_DA_O_REG    0x2460     /* SRU_PIN0 */
#define DAI_PB06_I_SPORT1_DA_O_REG    0x2461     /* SRU_PIN1 */
#define DAI_PB07_I_SPORT1_DA_O_REG    0x2461     /* SRU_PIN1 */
#define DAI_PB08_I_SPORT1_DA_O_REG    0x2461     /* SRU_PIN1 */
#define DAI_PB09_I_SPORT1_DA_O_REG    0x2461     /* SRU_PIN1 */
#define DAI_PB10_I_SPORT1_DA_O_REG    0x2461     /* SRU_PIN1 */
#define DAI_PB11_I_SPORT1_DA_O_REG    0x2462     /* SRU_PIN2 */
#define DAI_PB12_I_SPORT1_DA_O_REG    0x2462     /* SRU_PIN2 */
#define DAI_PB13_I_SPORT1_DA_O_REG    0x2462     /* SRU_PIN2 */
#define DAI_PB14_I_SPORT1_DA_O_REG    0x2462     /* SRU_PIN2 */
#define DAI_PB15_I_SPORT1_DA_O_REG    0x2462     /* SRU_PIN2 */
#define DAI_PB16_I_SPORT1_DA_O_REG    0x2463     /* SRU_PIN3 */
#define DAI_PB17_I_SPORT1_DA_O_REG    0x2463     /* SRU_PIN3 */
#define DAI_PB18_I_SPORT1_DA_O_REG    0x2463     /* SRU_PIN3 */
#define DAI_PB19_I_SPORT1_DA_O_REG    0x2463     /* SRU_PIN3 */
#define DAI_PB20_I_SPORT1_DA_O_REG    0x2463     /* SRU_PIN3 */

#define DAI_PB01_I_SPORT1_DB_O_REG    0x2460     /* SRU_PIN0 */
#define DAI_PB02_I_SPORT1_DB_O_REG    0x2460     /* SRU_PIN0 */
#define DAI_PB03_I_SPORT1_DB_O_REG    0x2460     /* SRU_PIN0 */
#define DAI_PB04_I_SPORT1_DB_O_REG    0x2460     /* SRU_PIN0 */
#define DAI_PB05_I_SPORT1_DB_O_REG    0x2460     /* SRU_PIN0 */
#define DAI_PB06_I_SPORT1_DB_O_REG    0x2461     /* SRU_PIN1 */
#define DAI_PB07_I_SPORT1_DB_O_REG    0x2461     /* SRU_PIN1 */
#define DAI_PB08_I_SPORT1_DB_O_REG    0x2461     /* SRU_PIN1 */
#define DAI_PB09_I_SPORT1_DB_O_REG    0x2461     /* SRU_PIN1 */
#define DAI_PB10_I_SPORT1_DB_O_REG    0x2461     /* SRU_PIN1 */
#define DAI_PB11_I_SPORT1_DB_O_REG    0x2462     /* SRU_PIN2 */
#define DAI_PB12_I_SPORT1_DB_O_REG    0x2462     /* SRU_PIN2 */
#define DAI_PB13_I_SPORT1_DB_O_REG    0x2462     /* SRU_PIN2 */
#define DAI_PB14_I_SPORT1_DB_O_REG    0x2462     /* SRU_PIN2 */
#define DAI_PB15_I_SPORT1_DB_O_REG    0x2462     /* SRU_PIN2 */
#define DAI_PB16_I_SPORT1_DB_O_REG    0x2463     /* SRU_PIN3 */
#define DAI_PB17_I_SPORT1_DB_O_REG    0x2463     /* SRU_PIN3 */
#define DAI_PB18_I_SPORT1_DB_O_REG    0x2463     /* SRU_PIN3 */
#define DAI_PB19_I_SPORT1_DB_O_REG    0x2463     /* SRU_PIN3 */
#define DAI_PB20_I_SPORT1_DB_O_REG    0x2463     /* SRU_PIN3 */

#define DAI_PB01_I_SPORT2_DA_O_REG    0x2460     /* SRU_PIN0 */
#define DAI_PB02_I_SPORT2_DA_O_REG    0x2460     /* SRU_PIN0 */
#define DAI_PB03_I_SPORT2_DA_O_REG    0x2460     /* SRU_PIN0 */
#define DAI_PB04_I_SPORT2_DA_O_REG    0x2460     /* SRU_PIN0 */
#define DAI_PB05_I_SPORT2_DA_O_REG    0x2460     /* SRU_PIN0 */
#define DAI_PB06_I_SPORT2_DA_O_REG    0x2461     /* SRU_PIN1 */
#define DAI_PB07_I_SPORT2_DA_O_REG    0x2461     /* SRU_PIN1 */
#define DAI_PB08_I_SPORT2_DA_O_REG    0x2461     /* SRU_PIN1 */
#define DAI_PB09_I_SPORT2_DA_O_REG    0x2461     /* SRU_PIN1 */
#define DAI_PB10_I_SPORT2_DA_O_REG    0x2461     /* SRU_PIN1 */
#define DAI_PB11_I_SPORT2_DA_O_REG    0x2462     /* SRU_PIN2 */
#define DAI_PB12_I_SPORT2_DA_O_REG    0x2462     /* SRU_PIN2 */
#define DAI_PB13_I_SPORT2_DA_O_REG    0x2462     /* SRU_PIN2 */
#define DAI_PB14_I_SPORT2_DA_O_REG    0x2462     /* SRU_PIN2 */
#define DAI_PB15_I_SPORT2_DA_O_REG    0x2462     /* SRU_PIN2 */
#define DAI_PB16_I_SPORT2_DA_O_REG    0x2463     /* SRU_PIN3 */
#define DAI_PB17_I_SPORT2_DA_O_REG    0x2463     /* SRU_PIN3 */
#define DAI_PB18_I_SPORT2_DA_O_REG    0x2463     /* SRU_PIN3 */
#define DAI_PB19_I_SPORT2_DA_O_REG    0x2463     /* SRU_PIN3 */
#define DAI_PB20_I_SPORT2_DA_O_REG    0x2463     /* SRU_PIN3 */

#define DAI_PB01_I_SPORT2_DB_O_REG    0x2460     /* SRU_PIN0 */
#define DAI_PB02_I_SPORT2_DB_O_REG    0x2460     /* SRU_PIN0 */
#define DAI_PB03_I_SPORT2_DB_O_REG    0x2460     /* SRU_PIN0 */
#define DAI_PB04_I_SPORT2_DB_O_REG    0x2460     /* SRU_PIN0 */
#define DAI_PB05_I_SPORT2_DB_O_REG    0x2460     /* SRU_PIN0 */
#define DAI_PB06_I_SPORT2_DB_O_REG    0x2461     /* SRU_PIN1 */
#define DAI_PB07_I_SPORT2_DB_O_REG    0x2461     /* SRU_PIN1 */
#define DAI_PB08_I_SPORT2_DB_O_REG    0x2461     /* SRU_PIN1 */
#define DAI_PB09_I_SPORT2_DB_O_REG    0x2461     /* SRU_PIN1 */
#define DAI_PB10_I_SPORT2_DB_O_REG    0x2461     /* SRU_PIN1 */
#define DAI_PB11_I_SPORT2_DB_O_REG    0x2462     /* SRU_PIN2 */
#define DAI_PB12_I_SPORT2_DB_O_REG    0x2462     /* SRU_PIN2 */
#define DAI_PB13_I_SPORT2_DB_O_REG    0x2462     /* SRU_PIN2 */
#define DAI_PB14_I_SPORT2_DB_O_REG    0x2462     /* SRU_PIN2 */
#define DAI_PB15_I_SPORT2_DB_O_REG    0x2462     /* SRU_PIN2 */
#define DAI_PB16_I_SPORT2_DB_O_REG    0x2463     /* SRU_PIN3 */
#define DAI_PB17_I_SPORT2_DB_O_REG    0x2463     /* SRU_PIN3 */
#define DAI_PB18_I_SPORT2_DB_O_REG    0x2463     /* SRU_PIN3 */
#define DAI_PB19_I_SPORT2_DB_O_REG    0x2463     /* SRU_PIN3 */
#define DAI_PB20_I_SPORT2_DB_O_REG    0x2463     /* SRU_PIN3 */

#define DAI_PB01_I_SPORT3_DA_O_REG    0x2460     /* SRU_PIN0 */
#define DAI_PB02_I_SPORT3_DA_O_REG    0x2460     /* SRU_PIN0 */
#define DAI_PB03_I_SPORT3_DA_O_REG    0x2460     /* SRU_PIN0 */
#define DAI_PB04_I_SPORT3_DA_O_REG    0x2460     /* SRU_PIN0 */
#define DAI_PB05_I_SPORT3_DA_O_REG    0x2460     /* SRU_PIN0 */
#define DAI_PB06_I_SPORT3_DA_O_REG    0x2461     /* SRU_PIN1 */
#define DAI_PB07_I_SPORT3_DA_O_REG    0x2461     /* SRU_PIN1 */
#define DAI_PB08_I_SPORT3_DA_O_REG    0x2461     /* SRU_PIN1 */
#define DAI_PB09_I_SPORT3_DA_O_REG    0x2461     /* SRU_PIN1 */
#define DAI_PB10_I_SPORT3_DA_O_REG    0x2461     /* SRU_PIN1 */
#define DAI_PB11_I_SPORT3_DA_O_REG    0x2462     /* SRU_PIN2 */
#define DAI_PB12_I_SPORT3_DA_O_REG    0x2462     /* SRU_PIN2 */
#define DAI_PB13_I_SPORT3_DA_O_REG    0x2462     /* SRU_PIN2 */
#define DAI_PB14_I_SPORT3_DA_O_REG    0x2462     /* SRU_PIN2 */
#define DAI_PB15_I_SPORT3_DA_O_REG    0x2462     /* SRU_PIN2 */
#define DAI_PB16_I_SPORT3_DA_O_REG    0x2463     /* SRU_PIN3 */
#define DAI_PB17_I_SPORT3_DA_O_REG    0x2463     /* SRU_PIN3 */
#define DAI_PB18_I_SPORT3_DA_O_REG    0x2463     /* SRU_PIN3 */
#define DAI_PB19_I_SPORT3_DA_O_REG    0x2463     /* SRU_PIN3 */
#define DAI_PB20_I_SPORT3_DA_O_REG    0x2463     /* SRU_PIN3 */

#define DAI_PB01_I_SPORT3_DB_O_REG    0x2460     /* SRU_PIN0 */
#define DAI_PB02_I_SPORT3_DB_O_REG    0x2460     /* SRU_PIN0 */
#define DAI_PB03_I_SPORT3_DB_O_REG    0x2460     /* SRU_PIN0 */
#define DAI_PB04_I_SPORT3_DB_O_REG    0x2460     /* SRU_PIN0 */
#define DAI_PB05_I_SPORT3_DB_O_REG    0x2460     /* SRU_PIN0 */
#define DAI_PB06_I_SPORT3_DB_O_REG    0x2461     /* SRU_PIN1 */
#define DAI_PB07_I_SPORT3_DB_O_REG    0x2461     /* SRU_PIN1 */
#define DAI_PB08_I_SPORT3_DB_O_REG    0x2461     /* SRU_PIN1 */
#define DAI_PB09_I_SPORT3_DB_O_REG    0x2461     /* SRU_PIN1 */
#define DAI_PB10_I_SPORT3_DB_O_REG    0x2461     /* SRU_PIN1 */
#define DAI_PB11_I_SPORT3_DB_O_REG    0x2462     /* SRU_PIN2 */
#define DAI_PB12_I_SPORT3_DB_O_REG    0x2462     /* SRU_PIN2 */
#define DAI_PB13_I_SPORT3_DB_O_REG    0x2462     /* SRU_PIN2 */
#define DAI_PB14_I_SPORT3_DB_O_REG    0x2462     /* SRU_PIN2 */
#define DAI_PB15_I_SPORT3_DB_O_REG    0x2462     /* SRU_PIN2 */
#define DAI_PB16_I_SPORT3_DB_O_REG    0x2463     /* SRU_PIN3 */
#define DAI_PB17_I_SPORT3_DB_O_REG    0x2463     /* SRU_PIN3 */
#define DAI_PB18_I_SPORT3_DB_O_REG    0x2463     /* SRU_PIN3 */
#define DAI_PB19_I_SPORT3_DB_O_REG    0x2463     /* SRU_PIN3 */
#define DAI_PB20_I_SPORT3_DB_O_REG    0x2463     /* SRU_PIN3 */

#define DAI_PB01_I_SPORT4_DA_O_REG    0x2460     /* SRU_PIN0 */
#define DAI_PB02_I_SPORT4_DA_O_REG    0x2460     /* SRU_PIN0 */
#define DAI_PB03_I_SPORT4_DA_O_REG    0x2460     /* SRU_PIN0 */
#define DAI_PB04_I_SPORT4_DA_O_REG    0x2460     /* SRU_PIN0 */
#define DAI_PB05_I_SPORT4_DA_O_REG    0x2460     /* SRU_PIN0 */
#define DAI_PB06_I_SPORT4_DA_O_REG    0x2461     /* SRU_PIN1 */
#define DAI_PB07_I_SPORT4_DA_O_REG    0x2461     /* SRU_PIN1 */
#define DAI_PB08_I_SPORT4_DA_O_REG    0x2461     /* SRU_PIN1 */
#define DAI_PB09_I_SPORT4_DA_O_REG    0x2461     /* SRU_PIN1 */
#define DAI_PB10_I_SPORT4_DA_O_REG    0x2461     /* SRU_PIN1 */
#define DAI_PB11_I_SPORT4_DA_O_REG    0x2462     /* SRU_PIN2 */
#define DAI_PB12_I_SPORT4_DA_O_REG    0x2462     /* SRU_PIN2 */
#define DAI_PB13_I_SPORT4_DA_O_REG    0x2462     /* SRU_PIN2 */
#define DAI_PB14_I_SPORT4_DA_O_REG    0x2462     /* SRU_PIN2 */
#define DAI_PB15_I_SPORT4_DA_O_REG    0x2462     /* SRU_PIN2 */
#define DAI_PB16_I_SPORT4_DA_O_REG    0x2463     /* SRU_PIN3 */
#define DAI_PB17_I_SPORT4_DA_O_REG    0x2463     /* SRU_PIN3 */
#define DAI_PB18_I_SPORT4_DA_O_REG    0x2463     /* SRU_PIN3 */
#define DAI_PB19_I_SPORT4_DA_O_REG    0x2463     /* SRU_PIN3 */
#define DAI_PB20_I_SPORT4_DA_O_REG    0x2463     /* SRU_PIN3 */

#define DAI_PB01_I_SPORT4_DB_O_REG    0x2460     /* SRU_PIN0 */
#define DAI_PB02_I_SPORT4_DB_O_REG    0x2460     /* SRU_PIN0 */
#define DAI_PB03_I_SPORT4_DB_O_REG    0x2460     /* SRU_PIN0 */
#define DAI_PB04_I_SPORT4_DB_O_REG    0x2460     /* SRU_PIN0 */
#define DAI_PB05_I_SPORT4_DB_O_REG    0x2460     /* SRU_PIN0 */
#define DAI_PB06_I_SPORT4_DB_O_REG    0x2461     /* SRU_PIN1 */
#define DAI_PB07_I_SPORT4_DB_O_REG    0x2461     /* SRU_PIN1 */
#define DAI_PB08_I_SPORT4_DB_O_REG    0x2461     /* SRU_PIN1 */
#define DAI_PB09_I_SPORT4_DB_O_REG    0x2461     /* SRU_PIN1 */
#define DAI_PB10_I_SPORT4_DB_O_REG    0x2461     /* SRU_PIN1 */
#define DAI_PB11_I_SPORT4_DB_O_REG    0x2462     /* SRU_PIN2 */
#define DAI_PB12_I_SPORT4_DB_O_REG    0x2462     /* SRU_PIN2 */
#define DAI_PB13_I_SPORT4_DB_O_REG    0x2462     /* SRU_PIN2 */
#define DAI_PB14_I_SPORT4_DB_O_REG    0x2462     /* SRU_PIN2 */
#define DAI_PB15_I_SPORT4_DB_O_REG    0x2462     /* SRU_PIN2 */
#define DAI_PB16_I_SPORT4_DB_O_REG    0x2463     /* SRU_PIN3 */
#define DAI_PB17_I_SPORT4_DB_O_REG    0x2463     /* SRU_PIN3 */
#define DAI_PB18_I_SPORT4_DB_O_REG    0x2463     /* SRU_PIN3 */
#define DAI_PB19_I_SPORT4_DB_O_REG    0x2463     /* SRU_PIN3 */
#define DAI_PB20_I_SPORT4_DB_O_REG    0x2463     /* SRU_PIN3 */

#define DAI_PB01_I_SPORT5_DA_O_REG    0x2460     /* SRU_PIN0 */
#define DAI_PB02_I_SPORT5_DA_O_REG    0x2460     /* SRU_PIN0 */
#define DAI_PB03_I_SPORT5_DA_O_REG    0x2460     /* SRU_PIN0 */
#define DAI_PB04_I_SPORT5_DA_O_REG    0x2460     /* SRU_PIN0 */
#define DAI_PB05_I_SPORT5_DA_O_REG    0x2460     /* SRU_PIN0 */
#define DAI_PB06_I_SPORT5_DA_O_REG    0x2461     /* SRU_PIN1 */
#define DAI_PB07_I_SPORT5_DA_O_REG    0x2461     /* SRU_PIN1 */
#define DAI_PB08_I_SPORT5_DA_O_REG    0x2461     /* SRU_PIN1 */
#define DAI_PB09_I_SPORT5_DA_O_REG    0x2461     /* SRU_PIN1 */
#define DAI_PB10_I_SPORT5_DA_O_REG    0x2461     /* SRU_PIN1 */
#define DAI_PB11_I_SPORT5_DA_O_REG    0x2462     /* SRU_PIN2 */
#define DAI_PB12_I_SPORT5_DA_O_REG    0x2462     /* SRU_PIN2 */
#define DAI_PB13_I_SPORT5_DA_O_REG    0x2462     /* SRU_PIN2 */
#define DAI_PB14_I_SPORT5_DA_O_REG    0x2462     /* SRU_PIN2 */
#define DAI_PB15_I_SPORT5_DA_O_REG    0x2462     /* SRU_PIN2 */
#define DAI_PB16_I_SPORT5_DA_O_REG    0x2463     /* SRU_PIN3 */
#define DAI_PB17_I_SPORT5_DA_O_REG    0x2463     /* SRU_PIN3 */
#define DAI_PB18_I_SPORT5_DA_O_REG    0x2463     /* SRU_PIN3 */
#define DAI_PB19_I_SPORT5_DA_O_REG    0x2463     /* SRU_PIN3 */
#define DAI_PB20_I_SPORT5_DA_O_REG    0x2463     /* SRU_PIN3 */

#define DAI_PB01_I_SPORT5_DB_O_REG    0x2460     /* SRU_PIN0 */
#define DAI_PB02_I_SPORT5_DB_O_REG    0x2460     /* SRU_PIN0 */
#define DAI_PB03_I_SPORT5_DB_O_REG    0x2460     /* SRU_PIN0 */
#define DAI_PB04_I_SPORT5_DB_O_REG    0x2460     /* SRU_PIN0 */
#define DAI_PB05_I_SPORT5_DB_O_REG    0x2460     /* SRU_PIN0 */
#define DAI_PB06_I_SPORT5_DB_O_REG    0x2461     /* SRU_PIN1 */
#define DAI_PB07_I_SPORT5_DB_O_REG    0x2461     /* SRU_PIN1 */
#define DAI_PB08_I_SPORT5_DB_O_REG    0x2461     /* SRU_PIN1 */
#define DAI_PB09_I_SPORT5_DB_O_REG    0x2461     /* SRU_PIN1 */
#define DAI_PB10_I_SPORT5_DB_O_REG    0x2461     /* SRU_PIN1 */
#define DAI_PB11_I_SPORT5_DB_O_REG    0x2462     /* SRU_PIN2 */
#define DAI_PB12_I_SPORT5_DB_O_REG    0x2462     /* SRU_PIN2 */
#define DAI_PB13_I_SPORT5_DB_O_REG    0x2462     /* SRU_PIN2 */
#define DAI_PB14_I_SPORT5_DB_O_REG    0x2462     /* SRU_PIN2 */
#define DAI_PB15_I_SPORT5_DB_O_REG    0x2462     /* SRU_PIN2 */
#define DAI_PB16_I_SPORT5_DB_O_REG    0x2463     /* SRU_PIN3 */
#define DAI_PB17_I_SPORT5_DB_O_REG    0x2463     /* SRU_PIN3 */
#define DAI_PB18_I_SPORT5_DB_O_REG    0x2463     /* SRU_PIN3 */
#define DAI_PB19_I_SPORT5_DB_O_REG    0x2463     /* SRU_PIN3 */
#define DAI_PB20_I_SPORT5_DB_O_REG    0x2463     /* SRU_PIN3 */

#define DAI_PB01_I_SPORT0_CLK_O_REG   0x2460     /* SRU_PIN0 */
#define DAI_PB02_I_SPORT0_CLK_O_REG   0x2460     /* SRU_PIN0 */
#define DAI_PB03_I_SPORT0_CLK_O_REG   0x2460     /* SRU_PIN0 */
#define DAI_PB04_I_SPORT0_CLK_O_REG   0x2460     /* SRU_PIN0 */
#define DAI_PB05_I_SPORT0_CLK_O_REG   0x2460     /* SRU_PIN0 */
#define DAI_PB06_I_SPORT0_CLK_O_REG   0x2461     /* SRU_PIN1 */
#define DAI_PB07_I_SPORT0_CLK_O_REG   0x2461     /* SRU_PIN1 */
#define DAI_PB08_I_SPORT0_CLK_O_REG   0x2461     /* SRU_PIN1 */
#define DAI_PB09_I_SPORT0_CLK_O_REG   0x2461     /* SRU_PIN1 */
#define DAI_PB10_I_SPORT0_CLK_O_REG   0x2461     /* SRU_PIN1 */
#define DAI_PB11_I_SPORT0_CLK_O_REG   0x2462     /* SRU_PIN2 */
#define DAI_PB12_I_SPORT0_CLK_O_REG   0x2462     /* SRU_PIN2 */
#define DAI_PB13_I_SPORT0_CLK_O_REG   0x2462     /* SRU_PIN2 */
#define DAI_PB14_I_SPORT0_CLK_O_REG   0x2462     /* SRU_PIN2 */
#define DAI_PB15_I_SPORT0_CLK_O_REG   0x2462     /* SRU_PIN2 */
#define DAI_PB16_I_SPORT0_CLK_O_REG   0x2463     /* SRU_PIN3 */
#define DAI_PB17_I_SPORT0_CLK_O_REG   0x2463     /* SRU_PIN3 */
#define DAI_PB18_I_SPORT0_CLK_O_REG   0x2463     /* SRU_PIN3 */
#define DAI_PB19_I_SPORT0_CLK_O_REG   0x2463     /* SRU_PIN3 */
#define DAI_PB20_I_SPORT0_CLK_O_REG   0x2463     /* SRU_PIN3 */

#define DAI_PB01_I_SPORT1_CLK_O_REG   0x2460     /* SRU_PIN0 */
#define DAI_PB02_I_SPORT1_CLK_O_REG   0x2460     /* SRU_PIN0 */
#define DAI_PB03_I_SPORT1_CLK_O_REG   0x2460     /* SRU_PIN0 */
#define DAI_PB04_I_SPORT1_CLK_O_REG   0x2460     /* SRU_PIN0 */
#define DAI_PB05_I_SPORT1_CLK_O_REG   0x2460     /* SRU_PIN0 */
#define DAI_PB06_I_SPORT1_CLK_O_REG   0x2461     /* SRU_PIN1 */
#define DAI_PB07_I_SPORT1_CLK_O_REG   0x2461     /* SRU_PIN1 */
#define DAI_PB08_I_SPORT1_CLK_O_REG   0x2461     /* SRU_PIN1 */
#define DAI_PB09_I_SPORT1_CLK_O_REG   0x2461     /* SRU_PIN1 */
#define DAI_PB10_I_SPORT1_CLK_O_REG   0x2461     /* SRU_PIN1 */
#define DAI_PB11_I_SPORT1_CLK_O_REG   0x2462     /* SRU_PIN2 */
#define DAI_PB12_I_SPORT1_CLK_O_REG   0x2462     /* SRU_PIN2 */
#define DAI_PB13_I_SPORT1_CLK_O_REG   0x2462     /* SRU_PIN2 */
#define DAI_PB14_I_SPORT1_CLK_O_REG   0x2462     /* SRU_PIN2 */
#define DAI_PB15_I_SPORT1_CLK_O_REG   0x2462     /* SRU_PIN2 */
#define DAI_PB16_I_SPORT1_CLK_O_REG   0x2463     /* SRU_PIN3 */
#define DAI_PB17_I_SPORT1_CLK_O_REG   0x2463     /* SRU_PIN3 */
#define DAI_PB18_I_SPORT1_CLK_O_REG   0x2463     /* SRU_PIN3 */
#define DAI_PB19_I_SPORT1_CLK_O_REG   0x2463     /* SRU_PIN3 */
#define DAI_PB20_I_SPORT1_CLK_O_REG   0x2463     /* SRU_PIN3 */

#define DAI_PB01_I_SPORT2_CLK_O_REG   0x2460     /* SRU_PIN0 */
#define DAI_PB02_I_SPORT2_CLK_O_REG   0x2460     /* SRU_PIN0 */
#define DAI_PB03_I_SPORT2_CLK_O_REG   0x2460     /* SRU_PIN0 */
#define DAI_PB04_I_SPORT2_CLK_O_REG   0x2460     /* SRU_PIN0 */
#define DAI_PB05_I_SPORT2_CLK_O_REG   0x2460     /* SRU_PIN0 */
#define DAI_PB06_I_SPORT2_CLK_O_REG   0x2461     /* SRU_PIN1 */
#define DAI_PB07_I_SPORT2_CLK_O_REG   0x2461     /* SRU_PIN1 */
#define DAI_PB08_I_SPORT2_CLK_O_REG   0x2461     /* SRU_PIN1 */
#define DAI_PB09_I_SPORT2_CLK_O_REG   0x2461     /* SRU_PIN1 */
#define DAI_PB10_I_SPORT2_CLK_O_REG   0x2461     /* SRU_PIN1 */
#define DAI_PB11_I_SPORT2_CLK_O_REG   0x2462     /* SRU_PIN2 */
#define DAI_PB12_I_SPORT2_CLK_O_REG   0x2462     /* SRU_PIN2 */
#define DAI_PB13_I_SPORT2_CLK_O_REG   0x2462     /* SRU_PIN2 */
#define DAI_PB14_I_SPORT2_CLK_O_REG   0x2462     /* SRU_PIN2 */
#define DAI_PB15_I_SPORT2_CLK_O_REG   0x2462     /* SRU_PIN2 */
#define DAI_PB16_I_SPORT2_CLK_O_REG   0x2463     /* SRU_PIN3 */
#define DAI_PB17_I_SPORT2_CLK_O_REG   0x2463     /* SRU_PIN3 */
#define DAI_PB18_I_SPORT2_CLK_O_REG   0x2463     /* SRU_PIN3 */
#define DAI_PB19_I_SPORT2_CLK_O_REG   0x2463     /* SRU_PIN3 */
#define DAI_PB20_I_SPORT2_CLK_O_REG   0x2463     /* SRU_PIN3 */

#define DAI_PB01_I_SPORT3_CLK_O_REG   0x2460     /* SRU_PIN0 */
#define DAI_PB02_I_SPORT3_CLK_O_REG   0x2460     /* SRU_PIN0 */
#define DAI_PB03_I_SPORT3_CLK_O_REG   0x2460     /* SRU_PIN0 */
#define DAI_PB04_I_SPORT3_CLK_O_REG   0x2460     /* SRU_PIN0 */
#define DAI_PB05_I_SPORT3_CLK_O_REG   0x2460     /* SRU_PIN0 */
#define DAI_PB06_I_SPORT3_CLK_O_REG   0x2461     /* SRU_PIN1 */
#define DAI_PB07_I_SPORT3_CLK_O_REG   0x2461     /* SRU_PIN1 */
#define DAI_PB08_I_SPORT3_CLK_O_REG   0x2461     /* SRU_PIN1 */
#define DAI_PB09_I_SPORT3_CLK_O_REG   0x2461     /* SRU_PIN1 */
#define DAI_PB10_I_SPORT3_CLK_O_REG   0x2461     /* SRU_PIN1 */
#define DAI_PB11_I_SPORT3_CLK_O_REG   0x2462     /* SRU_PIN2 */
#define DAI_PB12_I_SPORT3_CLK_O_REG   0x2462     /* SRU_PIN2 */
#define DAI_PB13_I_SPORT3_CLK_O_REG   0x2462     /* SRU_PIN2 */
#define DAI_PB14_I_SPORT3_CLK_O_REG   0x2462     /* SRU_PIN2 */
#define DAI_PB15_I_SPORT3_CLK_O_REG   0x2462     /* SRU_PIN2 */
#define DAI_PB16_I_SPORT3_CLK_O_REG   0x2463     /* SRU_PIN3 */
#define DAI_PB17_I_SPORT3_CLK_O_REG   0x2463     /* SRU_PIN3 */
#define DAI_PB18_I_SPORT3_CLK_O_REG   0x2463     /* SRU_PIN3 */
#define DAI_PB19_I_SPORT3_CLK_O_REG   0x2463     /* SRU_PIN3 */
#define DAI_PB20_I_SPORT3_CLK_O_REG   0x2463     /* SRU_PIN3 */

#define DAI_PB01_I_SPORT4_CLK_O_REG   0x2460     /* SRU_PIN0 */
#define DAI_PB02_I_SPORT4_CLK_O_REG   0x2460     /* SRU_PIN0 */
#define DAI_PB03_I_SPORT4_CLK_O_REG   0x2460     /* SRU_PIN0 */
#define DAI_PB04_I_SPORT4_CLK_O_REG   0x2460     /* SRU_PIN0 */
#define DAI_PB05_I_SPORT4_CLK_O_REG   0x2460     /* SRU_PIN0 */
#define DAI_PB06_I_SPORT4_CLK_O_REG   0x2461     /* SRU_PIN1 */
#define DAI_PB07_I_SPORT4_CLK_O_REG   0x2461     /* SRU_PIN1 */
#define DAI_PB08_I_SPORT4_CLK_O_REG   0x2461     /* SRU_PIN1 */
#define DAI_PB09_I_SPORT4_CLK_O_REG   0x2461     /* SRU_PIN1 */
#define DAI_PB10_I_SPORT4_CLK_O_REG   0x2461     /* SRU_PIN1 */
#define DAI_PB11_I_SPORT4_CLK_O_REG   0x2462     /* SRU_PIN2 */
#define DAI_PB12_I_SPORT4_CLK_O_REG   0x2462     /* SRU_PIN2 */
#define DAI_PB13_I_SPORT4_CLK_O_REG   0x2462     /* SRU_PIN2 */
#define DAI_PB14_I_SPORT4_CLK_O_REG   0x2462     /* SRU_PIN2 */
#define DAI_PB15_I_SPORT4_CLK_O_REG   0x2462     /* SRU_PIN2 */
#define DAI_PB16_I_SPORT4_CLK_O_REG   0x2463     /* SRU_PIN3 */
#define DAI_PB17_I_SPORT4_CLK_O_REG   0x2463     /* SRU_PIN3 */
#define DAI_PB18_I_SPORT4_CLK_O_REG   0x2463     /* SRU_PIN3 */
#define DAI_PB19_I_SPORT4_CLK_O_REG   0x2463     /* SRU_PIN3 */
#define DAI_PB20_I_SPORT4_CLK_O_REG   0x2463     /* SRU_PIN3 */

#define DAI_PB01_I_SPORT5_CLK_O_REG   0x2460     /* SRU_PIN0 */
#define DAI_PB02_I_SPORT5_CLK_O_REG   0x2460     /* SRU_PIN0 */
#define DAI_PB03_I_SPORT5_CLK_O_REG   0x2460     /* SRU_PIN0 */
#define DAI_PB04_I_SPORT5_CLK_O_REG   0x2460     /* SRU_PIN0 */
#define DAI_PB05_I_SPORT5_CLK_O_REG   0x2460     /* SRU_PIN0 */
#define DAI_PB06_I_SPORT5_CLK_O_REG   0x2461     /* SRU_PIN1 */
#define DAI_PB07_I_SPORT5_CLK_O_REG   0x2461     /* SRU_PIN1 */
#define DAI_PB08_I_SPORT5_CLK_O_REG   0x2461     /* SRU_PIN1 */
#define DAI_PB09_I_SPORT5_CLK_O_REG   0x2461     /* SRU_PIN1 */
#define DAI_PB10_I_SPORT5_CLK_O_REG   0x2461     /* SRU_PIN1 */
#define DAI_PB11_I_SPORT5_CLK_O_REG   0x2462     /* SRU_PIN2 */
#define DAI_PB12_I_SPORT5_CLK_O_REG   0x2462     /* SRU_PIN2 */
#define DAI_PB13_I_SPORT5_CLK_O_REG   0x2462     /* SRU_PIN2 */
#define DAI_PB14_I_SPORT5_CLK_O_REG   0x2462     /* SRU_PIN2 */
#define DAI_PB15_I_SPORT5_CLK_O_REG   0x2462     /* SRU_PIN2 */
#define DAI_PB16_I_SPORT5_CLK_O_REG   0x2463     /* SRU_PIN3 */
#define DAI_PB17_I_SPORT5_CLK_O_REG   0x2463     /* SRU_PIN3 */
#define DAI_PB18_I_SPORT5_CLK_O_REG   0x2463     /* SRU_PIN3 */
#define DAI_PB19_I_SPORT5_CLK_O_REG   0x2463     /* SRU_PIN3 */
#define DAI_PB20_I_SPORT5_CLK_O_REG   0x2463     /* SRU_PIN3 */

#define DAI_PB01_I_SPORT0_FS_O_REG    0x2460     /* SRU_PIN0 */
#define DAI_PB02_I_SPORT0_FS_O_REG    0x2460     /* SRU_PIN0 */
#define DAI_PB03_I_SPORT0_FS_O_REG    0x2460     /* SRU_PIN0 */
#define DAI_PB04_I_SPORT0_FS_O_REG    0x2460     /* SRU_PIN0 */
#define DAI_PB05_I_SPORT0_FS_O_REG    0x2460     /* SRU_PIN0 */
#define DAI_PB06_I_SPORT0_FS_O_REG    0x2461     /* SRU_PIN1 */
#define DAI_PB07_I_SPORT0_FS_O_REG    0x2461     /* SRU_PIN1 */
#define DAI_PB08_I_SPORT0_FS_O_REG    0x2461     /* SRU_PIN1 */
#define DAI_PB09_I_SPORT0_FS_O_REG    0x2461     /* SRU_PIN1 */
#define DAI_PB10_I_SPORT0_FS_O_REG    0x2461     /* SRU_PIN1 */
#define DAI_PB11_I_SPORT0_FS_O_REG    0x2462     /* SRU_PIN2 */
#define DAI_PB12_I_SPORT0_FS_O_REG    0x2462     /* SRU_PIN2 */
#define DAI_PB13_I_SPORT0_FS_O_REG    0x2462     /* SRU_PIN2 */
#define DAI_PB14_I_SPORT0_FS_O_REG    0x2462     /* SRU_PIN2 */
#define DAI_PB15_I_SPORT0_FS_O_REG    0x2462     /* SRU_PIN2 */
#define DAI_PB16_I_SPORT0_FS_O_REG    0x2463     /* SRU_PIN3 */
#define DAI_PB17_I_SPORT0_FS_O_REG    0x2463     /* SRU_PIN3 */
#define DAI_PB18_I_SPORT0_FS_O_REG    0x2463     /* SRU_PIN3 */
#define DAI_PB19_I_SPORT0_FS_O_REG    0x2463     /* SRU_PIN3 */
#define DAI_PB20_I_SPORT0_FS_O_REG    0x2463     /* SRU_PIN3 */

#define DAI_PB01_I_SPORT1_FS_O_REG    0x2460     /* SRU_PIN0 */
#define DAI_PB02_I_SPORT1_FS_O_REG    0x2460     /* SRU_PIN0 */
#define DAI_PB03_I_SPORT1_FS_O_REG    0x2460     /* SRU_PIN0 */
#define DAI_PB04_I_SPORT1_FS_O_REG    0x2460     /* SRU_PIN0 */
#define DAI_PB05_I_SPORT1_FS_O_REG    0x2460     /* SRU_PIN0 */
#define DAI_PB06_I_SPORT1_FS_O_REG    0x2461     /* SRU_PIN1 */
#define DAI_PB07_I_SPORT1_FS_O_REG    0x2461     /* SRU_PIN1 */
#define DAI_PB08_I_SPORT1_FS_O_REG    0x2461     /* SRU_PIN1 */
#define DAI_PB09_I_SPORT1_FS_O_REG    0x2461     /* SRU_PIN1 */
#define DAI_PB10_I_SPORT1_FS_O_REG    0x2461     /* SRU_PIN1 */
#define DAI_PB11_I_SPORT1_FS_O_REG    0x2462     /* SRU_PIN2 */
#define DAI_PB12_I_SPORT1_FS_O_REG    0x2462     /* SRU_PIN2 */
#define DAI_PB13_I_SPORT1_FS_O_REG    0x2462     /* SRU_PIN2 */
#define DAI_PB14_I_SPORT1_FS_O_REG    0x2462     /* SRU_PIN2 */
#define DAI_PB15_I_SPORT1_FS_O_REG    0x2462     /* SRU_PIN2 */
#define DAI_PB16_I_SPORT1_FS_O_REG    0x2463     /* SRU_PIN3 */
#define DAI_PB17_I_SPORT1_FS_O_REG    0x2463     /* SRU_PIN3 */
#define DAI_PB18_I_SPORT1_FS_O_REG    0x2463     /* SRU_PIN3 */
#define DAI_PB19_I_SPORT1_FS_O_REG    0x2463     /* SRU_PIN3 */
#define DAI_PB20_I_SPORT1_FS_O_REG    0x2463     /* SRU_PIN3 */

#define DAI_PB01_I_SPORT2_FS_O_REG    0x2460     /* SRU_PIN0 */
#define DAI_PB02_I_SPORT2_FS_O_REG    0x2460     /* SRU_PIN0 */
#define DAI_PB03_I_SPORT2_FS_O_REG    0x2460     /* SRU_PIN0 */
#define DAI_PB04_I_SPORT2_FS_O_REG    0x2460     /* SRU_PIN0 */
#define DAI_PB05_I_SPORT2_FS_O_REG    0x2460     /* SRU_PIN0 */
#define DAI_PB06_I_SPORT2_FS_O_REG    0x2461     /* SRU_PIN1 */
#define DAI_PB07_I_SPORT2_FS_O_REG    0x2461     /* SRU_PIN1 */
#define DAI_PB08_I_SPORT2_FS_O_REG    0x2461     /* SRU_PIN1 */
#define DAI_PB09_I_SPORT2_FS_O_REG    0x2461     /* SRU_PIN1 */
#define DAI_PB10_I_SPORT2_FS_O_REG    0x2461     /* SRU_PIN1 */
#define DAI_PB11_I_SPORT2_FS_O_REG    0x2462     /* SRU_PIN2 */
#define DAI_PB12_I_SPORT2_FS_O_REG    0x2462     /* SRU_PIN2 */
#define DAI_PB13_I_SPORT2_FS_O_REG    0x2462     /* SRU_PIN2 */
#define DAI_PB14_I_SPORT2_FS_O_REG    0x2462     /* SRU_PIN2 */
#define DAI_PB15_I_SPORT2_FS_O_REG    0x2462     /* SRU_PIN2 */
#define DAI_PB16_I_SPORT2_FS_O_REG    0x2463     /* SRU_PIN3 */
#define DAI_PB17_I_SPORT2_FS_O_REG    0x2463     /* SRU_PIN3 */
#define DAI_PB18_I_SPORT2_FS_O_REG    0x2463     /* SRU_PIN3 */
#define DAI_PB19_I_SPORT2_FS_O_REG    0x2463     /* SRU_PIN3 */
#define DAI_PB20_I_SPORT2_FS_O_REG    0x2463     /* SRU_PIN3 */

#define DAI_PB01_I_SPORT3_FS_O_REG    0x2460     /* SRU_PIN0 */
#define DAI_PB02_I_SPORT3_FS_O_REG    0x2460     /* SRU_PIN0 */
#define DAI_PB03_I_SPORT3_FS_O_REG    0x2460     /* SRU_PIN0 */
#define DAI_PB04_I_SPORT3_FS_O_REG    0x2460     /* SRU_PIN0 */
#define DAI_PB05_I_SPORT3_FS_O_REG    0x2460     /* SRU_PIN0 */
#define DAI_PB06_I_SPORT3_FS_O_REG    0x2461     /* SRU_PIN1 */
#define DAI_PB07_I_SPORT3_FS_O_REG    0x2461     /* SRU_PIN1 */
#define DAI_PB08_I_SPORT3_FS_O_REG    0x2461     /* SRU_PIN1 */
#define DAI_PB09_I_SPORT3_FS_O_REG    0x2461     /* SRU_PIN1 */
#define DAI_PB10_I_SPORT3_FS_O_REG    0x2461     /* SRU_PIN1 */
#define DAI_PB11_I_SPORT3_FS_O_REG    0x2462     /* SRU_PIN2 */
#define DAI_PB12_I_SPORT3_FS_O_REG    0x2462     /* SRU_PIN2 */
#define DAI_PB13_I_SPORT3_FS_O_REG    0x2462     /* SRU_PIN2 */
#define DAI_PB14_I_SPORT3_FS_O_REG    0x2462     /* SRU_PIN2 */
#define DAI_PB15_I_SPORT3_FS_O_REG    0x2462     /* SRU_PIN2 */
#define DAI_PB16_I_SPORT3_FS_O_REG    0x2463     /* SRU_PIN3 */
#define DAI_PB17_I_SPORT3_FS_O_REG    0x2463     /* SRU_PIN3 */
#define DAI_PB18_I_SPORT3_FS_O_REG    0x2463     /* SRU_PIN3 */
#define DAI_PB19_I_SPORT3_FS_O_REG    0x2463     /* SRU_PIN3 */
#define DAI_PB20_I_SPORT3_FS_O_REG    0x2463     /* SRU_PIN3 */

#define DAI_PB01_I_SPORT4_FS_O_REG    0x2460     /* SRU_PIN0 */
#define DAI_PB02_I_SPORT4_FS_O_REG    0x2460     /* SRU_PIN0 */
#define DAI_PB03_I_SPORT4_FS_O_REG    0x2460     /* SRU_PIN0 */
#define DAI_PB04_I_SPORT4_FS_O_REG    0x2460     /* SRU_PIN0 */
#define DAI_PB05_I_SPORT4_FS_O_REG    0x2460     /* SRU_PIN0 */
#define DAI_PB06_I_SPORT4_FS_O_REG    0x2461     /* SRU_PIN1 */
#define DAI_PB07_I_SPORT4_FS_O_REG    0x2461     /* SRU_PIN1 */
#define DAI_PB08_I_SPORT4_FS_O_REG    0x2461     /* SRU_PIN1 */
#define DAI_PB09_I_SPORT4_FS_O_REG    0x2461     /* SRU_PIN1 */
#define DAI_PB10_I_SPORT4_FS_O_REG    0x2461     /* SRU_PIN1 */
#define DAI_PB11_I_SPORT4_FS_O_REG    0x2462     /* SRU_PIN2 */
#define DAI_PB12_I_SPORT4_FS_O_REG    0x2462     /* SRU_PIN2 */
#define DAI_PB13_I_SPORT4_FS_O_REG    0x2462     /* SRU_PIN2 */
#define DAI_PB14_I_SPORT4_FS_O_REG    0x2462     /* SRU_PIN2 */
#define DAI_PB15_I_SPORT4_FS_O_REG    0x2462     /* SRU_PIN2 */
#define DAI_PB16_I_SPORT4_FS_O_REG    0x2463     /* SRU_PIN3 */
#define DAI_PB17_I_SPORT4_FS_O_REG    0x2463     /* SRU_PIN3 */
#define DAI_PB18_I_SPORT4_FS_O_REG    0x2463     /* SRU_PIN3 */
#define DAI_PB19_I_SPORT4_FS_O_REG    0x2463     /* SRU_PIN3 */
#define DAI_PB20_I_SPORT4_FS_O_REG    0x2463     /* SRU_PIN3 */

#define DAI_PB01_I_SPORT5_FS_O_REG    0x2460     /* SRU_PIN0 */
#define DAI_PB02_I_SPORT5_FS_O_REG    0x2460     /* SRU_PIN0 */
#define DAI_PB03_I_SPORT5_FS_O_REG    0x2460     /* SRU_PIN0 */
#define DAI_PB04_I_SPORT5_FS_O_REG    0x2460     /* SRU_PIN0 */
#define DAI_PB05_I_SPORT5_FS_O_REG    0x2460     /* SRU_PIN0 */
#define DAI_PB06_I_SPORT5_FS_O_REG    0x2461     /* SRU_PIN1 */
#define DAI_PB07_I_SPORT5_FS_O_REG    0x2461     /* SRU_PIN1 */
#define DAI_PB08_I_SPORT5_FS_O_REG    0x2461     /* SRU_PIN1 */
#define DAI_PB09_I_SPORT5_FS_O_REG    0x2461     /* SRU_PIN1 */
#define DAI_PB10_I_SPORT5_FS_O_REG    0x2461     /* SRU_PIN1 */
#define DAI_PB11_I_SPORT5_FS_O_REG    0x2462     /* SRU_PIN2 */
#define DAI_PB12_I_SPORT5_FS_O_REG    0x2462     /* SRU_PIN2 */
#define DAI_PB13_I_SPORT5_FS_O_REG    0x2462     /* SRU_PIN2 */
#define DAI_PB14_I_SPORT5_FS_O_REG    0x2462     /* SRU_PIN2 */
#define DAI_PB15_I_SPORT5_FS_O_REG    0x2462     /* SRU_PIN2 */
#define DAI_PB16_I_SPORT5_FS_O_REG    0x2463     /* SRU_PIN3 */
#define DAI_PB17_I_SPORT5_FS_O_REG    0x2463     /* SRU_PIN3 */
#define DAI_PB18_I_SPORT5_FS_O_REG    0x2463     /* SRU_PIN3 */
#define DAI_PB19_I_SPORT5_FS_O_REG    0x2463     /* SRU_PIN3 */
#define DAI_PB20_I_SPORT5_FS_O_REG    0x2463     /* SRU_PIN3 */

#define DAI_PB01_I_TIMER0_O_REG       0x2460     /* SRU_PIN0 */
#define DAI_PB02_I_TIMER0_O_REG       0x2460     /* SRU_PIN0 */
#define DAI_PB03_I_TIMER0_O_REG       0x2460     /* SRU_PIN0 */
#define DAI_PB04_I_TIMER0_O_REG       0x2460     /* SRU_PIN0 */
#define DAI_PB05_I_TIMER0_O_REG       0x2460     /* SRU_PIN0 */
#define DAI_PB06_I_TIMER0_O_REG       0x2461     /* SRU_PIN1 */
#define DAI_PB07_I_TIMER0_O_REG       0x2461     /* SRU_PIN1 */
#define DAI_PB08_I_TIMER0_O_REG       0x2461     /* SRU_PIN1 */
#define DAI_PB09_I_TIMER0_O_REG       0x2461     /* SRU_PIN1 */
#define DAI_PB10_I_TIMER0_O_REG       0x2461     /* SRU_PIN1 */
#define DAI_PB11_I_TIMER0_O_REG       0x2462     /* SRU_PIN2 */
#define DAI_PB12_I_TIMER0_O_REG       0x2462     /* SRU_PIN2 */
#define DAI_PB13_I_TIMER0_O_REG       0x2462     /* SRU_PIN2 */
#define DAI_PB14_I_TIMER0_O_REG       0x2462     /* SRU_PIN2 */
#define DAI_PB15_I_TIMER0_O_REG       0x2462     /* SRU_PIN2 */
#define DAI_PB16_I_TIMER0_O_REG       0x2463     /* SRU_PIN3 */
#define DAI_PB17_I_TIMER0_O_REG       0x2463     /* SRU_PIN3 */
#define DAI_PB18_I_TIMER0_O_REG       0x2463     /* SRU_PIN3 */
#define DAI_PB19_I_TIMER0_O_REG       0x2463     /* SRU_PIN3 */
#define DAI_PB20_I_TIMER0_O_REG       0x2463     /* SRU_PIN3 */

#define DAI_PB01_I_TIMER1_O_REG       0x2460     /* SRU_PIN0 */
#define DAI_PB02_I_TIMER1_O_REG       0x2460     /* SRU_PIN0 */
#define DAI_PB03_I_TIMER1_O_REG       0x2460     /* SRU_PIN0 */
#define DAI_PB04_I_TIMER1_O_REG       0x2460     /* SRU_PIN0 */
#define DAI_PB05_I_TIMER1_O_REG       0x2460     /* SRU_PIN0 */
#define DAI_PB06_I_TIMER1_O_REG       0x2461     /* SRU_PIN1 */
#define DAI_PB07_I_TIMER1_O_REG       0x2461     /* SRU_PIN1 */
#define DAI_PB08_I_TIMER1_O_REG       0x2461     /* SRU_PIN1 */
#define DAI_PB09_I_TIMER1_O_REG       0x2461     /* SRU_PIN1 */
#define DAI_PB10_I_TIMER1_O_REG       0x2461     /* SRU_PIN1 */
#define DAI_PB11_I_TIMER1_O_REG       0x2462     /* SRU_PIN2 */
#define DAI_PB12_I_TIMER1_O_REG       0x2462     /* SRU_PIN2 */
#define DAI_PB13_I_TIMER1_O_REG       0x2462     /* SRU_PIN2 */
#define DAI_PB14_I_TIMER1_O_REG       0x2462     /* SRU_PIN2 */
#define DAI_PB15_I_TIMER1_O_REG       0x2462     /* SRU_PIN2 */
#define DAI_PB16_I_TIMER1_O_REG       0x2463     /* SRU_PIN3 */
#define DAI_PB17_I_TIMER1_O_REG       0x2463     /* SRU_PIN3 */
#define DAI_PB18_I_TIMER1_O_REG       0x2463     /* SRU_PIN3 */
#define DAI_PB19_I_TIMER1_O_REG       0x2463     /* SRU_PIN3 */
#define DAI_PB20_I_TIMER1_O_REG       0x2463     /* SRU_PIN3 */

#define DAI_PB01_I_TIMER2_O_REG       0x2460     /* SRU_PIN0 */
#define DAI_PB02_I_TIMER2_O_REG       0x2460     /* SRU_PIN0 */
#define DAI_PB03_I_TIMER2_O_REG       0x2460     /* SRU_PIN0 */
#define DAI_PB04_I_TIMER2_O_REG       0x2460     /* SRU_PIN0 */
#define DAI_PB05_I_TIMER2_O_REG       0x2460     /* SRU_PIN0 */
#define DAI_PB06_I_TIMER2_O_REG       0x2461     /* SRU_PIN1 */
#define DAI_PB07_I_TIMER2_O_REG       0x2461     /* SRU_PIN1 */
#define DAI_PB08_I_TIMER2_O_REG       0x2461     /* SRU_PIN1 */
#define DAI_PB09_I_TIMER2_O_REG       0x2461     /* SRU_PIN1 */
#define DAI_PB10_I_TIMER2_O_REG       0x2461     /* SRU_PIN1 */
#define DAI_PB11_I_TIMER2_O_REG       0x2462     /* SRU_PIN2 */
#define DAI_PB12_I_TIMER2_O_REG       0x2462     /* SRU_PIN2 */
#define DAI_PB13_I_TIMER2_O_REG       0x2462     /* SRU_PIN2 */
#define DAI_PB14_I_TIMER2_O_REG       0x2462     /* SRU_PIN2 */
#define DAI_PB15_I_TIMER2_O_REG       0x2462     /* SRU_PIN2 */
#define DAI_PB16_I_TIMER2_O_REG       0x2463     /* SRU_PIN3 */
#define DAI_PB17_I_TIMER2_O_REG       0x2463     /* SRU_PIN3 */
#define DAI_PB18_I_TIMER2_O_REG       0x2463     /* SRU_PIN3 */
#define DAI_PB19_I_TIMER2_O_REG       0x2463     /* SRU_PIN3 */
#define DAI_PB20_I_TIMER2_O_REG       0x2463     /* SRU_PIN3 */

#define DAI_PB01_I_FLAG10_O_REG       0x2460     /* SRU_PIN0 */
#define DAI_PB02_I_FLAG10_O_REG       0x2460     /* SRU_PIN0 */
#define DAI_PB03_I_FLAG10_O_REG       0x2460     /* SRU_PIN0 */
#define DAI_PB04_I_FLAG10_O_REG       0x2460     /* SRU_PIN0 */
#define DAI_PB05_I_FLAG10_O_REG       0x2460     /* SRU_PIN0 */
#define DAI_PB06_I_FLAG10_O_REG       0x2461     /* SRU_PIN1 */
#define DAI_PB07_I_FLAG10_O_REG       0x2461     /* SRU_PIN1 */
#define DAI_PB08_I_FLAG10_O_REG       0x2461     /* SRU_PIN1 */
#define DAI_PB09_I_FLAG10_O_REG       0x2461     /* SRU_PIN1 */
#define DAI_PB10_I_FLAG10_O_REG       0x2461     /* SRU_PIN1 */
#define DAI_PB11_I_FLAG10_O_REG       0x2462     /* SRU_PIN2 */
#define DAI_PB12_I_FLAG10_O_REG       0x2462     /* SRU_PIN2 */
#define DAI_PB13_I_FLAG10_O_REG       0x2462     /* SRU_PIN2 */
#define DAI_PB14_I_FLAG10_O_REG       0x2462     /* SRU_PIN2 */
#define DAI_PB15_I_FLAG10_O_REG       0x2462     /* SRU_PIN2 */
#define DAI_PB16_I_FLAG10_O_REG       0x2463     /* SRU_PIN3 */
#define DAI_PB17_I_FLAG10_O_REG       0x2463     /* SRU_PIN3 */
#define DAI_PB18_I_FLAG10_O_REG       0x2463     /* SRU_PIN3 */
#define DAI_PB19_I_FLAG10_O_REG       0x2463     /* SRU_PIN3 */
#define DAI_PB20_I_FLAG10_O_REG       0x2463     /* SRU_PIN3 */

#define DAI_PB01_I_MISCB2_O_REG  0x2460     /* SRU_PIN0 */
#define DAI_PB02_I_MISCB2_O_REG  0x2460     /* SRU_PIN0 */
#define DAI_PB03_I_MISCB2_O_REG  0x2460     /* SRU_PIN0 */
#define DAI_PB04_I_MISCB2_O_REG  0x2460     /* SRU_PIN0 */
#define DAI_PB05_I_MISCB2_O_REG  0x2460     /* SRU_PIN0 */
#define DAI_PB06_I_MISCB2_O_REG  0x2461     /* SRU_PIN1 */
#define DAI_PB07_I_MISCB2_O_REG  0x2461     /* SRU_PIN1 */
#define DAI_PB08_I_MISCB2_O_REG  0x2461     /* SRU_PIN1 */
#define DAI_PB09_I_MISCB2_O_REG  0x2461     /* SRU_PIN1 */
#define DAI_PB10_I_MISCB2_O_REG  0x2461     /* SRU_PIN1 */
#define DAI_PB11_I_MISCB2_O_REG  0x2462     /* SRU_PIN2 */
#define DAI_PB12_I_MISCB2_O_REG  0x2462     /* SRU_PIN2 */
#define DAI_PB13_I_MISCB2_O_REG  0x2462     /* SRU_PIN2 */
#define DAI_PB14_I_MISCB2_O_REG  0x2462     /* SRU_PIN2 */
#define DAI_PB15_I_MISCB2_O_REG  0x2462     /* SRU_PIN2 */
#define DAI_PB16_I_MISCB2_O_REG  0x2463     /* SRU_PIN3 */
#define DAI_PB17_I_MISCB2_O_REG  0x2463     /* SRU_PIN3 */
#define DAI_PB18_I_MISCB2_O_REG  0x2463     /* SRU_PIN3 */
#define DAI_PB19_I_MISCB2_O_REG  0x2463     /* SRU_PIN3 */
#define DAI_PB20_I_MISCB2_O_REG  0x2463     /* SRU_PIN3 */

#define DAI_PB01_I_MISCB2_O_REG  0x2460     /* SRU_PIN0 */
#define DAI_PB02_I_MISCB2_O_REG  0x2460     /* SRU_PIN0 */
#define DAI_PB03_I_MISCB2_O_REG  0x2460     /* SRU_PIN0 */
#define DAI_PB04_I_MISCB2_O_REG  0x2460     /* SRU_PIN0 */
#define DAI_PB05_I_MISCB2_O_REG  0x2460     /* SRU_PIN0 */
#define DAI_PB06_I_MISCB2_O_REG  0x2461     /* SRU_PIN1 */
#define DAI_PB07_I_MISCB2_O_REG  0x2461     /* SRU_PIN1 */
#define DAI_PB08_I_MISCB2_O_REG  0x2461     /* SRU_PIN1 */
#define DAI_PB09_I_MISCB2_O_REG  0x2461     /* SRU_PIN1 */
#define DAI_PB10_I_MISCB2_O_REG  0x2461     /* SRU_PIN1 */
#define DAI_PB11_I_MISCB2_O_REG  0x2462     /* SRU_PIN2 */
#define DAI_PB12_I_MISCB2_O_REG  0x2462     /* SRU_PIN2 */
#define DAI_PB13_I_MISCB2_O_REG  0x2462     /* SRU_PIN2 */
#define DAI_PB14_I_MISCB2_O_REG  0x2462     /* SRU_PIN2 */
#define DAI_PB15_I_MISCB2_O_REG  0x2462     /* SRU_PIN2 */
#define DAI_PB16_I_MISCB2_O_REG  0x2463     /* SRU_PIN3 */
#define DAI_PB17_I_MISCB2_O_REG  0x2463     /* SRU_PIN3 */
#define DAI_PB18_I_MISCB2_O_REG  0x2463     /* SRU_PIN3 */
#define DAI_PB19_I_MISCB2_O_REG  0x2463     /* SRU_PIN3 */
#define DAI_PB20_I_MISCB2_O_REG  0x2463     /* SRU_PIN3 */

#define DAI_PB01_I_MISCB3_O_REG  0x2460     /* SRU_PIN0 */
#define DAI_PB02_I_MISCB3_O_REG  0x2460     /* SRU_PIN0 */
#define DAI_PB03_I_MISCB3_O_REG  0x2460     /* SRU_PIN0 */
#define DAI_PB04_I_MISCB3_O_REG  0x2460     /* SRU_PIN0 */
#define DAI_PB05_I_MISCB3_O_REG  0x2460     /* SRU_PIN0 */
#define DAI_PB06_I_MISCB3_O_REG  0x2461     /* SRU_PIN1 */
#define DAI_PB07_I_MISCB3_O_REG  0x2461     /* SRU_PIN1 */
#define DAI_PB08_I_MISCB3_O_REG  0x2461     /* SRU_PIN1 */
#define DAI_PB09_I_MISCB3_O_REG  0x2461     /* SRU_PIN1 */
#define DAI_PB10_I_MISCB3_O_REG  0x2461     /* SRU_PIN1 */
#define DAI_PB11_I_MISCB3_O_REG  0x2462     /* SRU_PIN2 */
#define DAI_PB12_I_MISCB3_O_REG  0x2462     /* SRU_PIN2 */
#define DAI_PB13_I_MISCB3_O_REG  0x2462     /* SRU_PIN2 */
#define DAI_PB14_I_MISCB3_O_REG  0x2462     /* SRU_PIN2 */
#define DAI_PB15_I_MISCB3_O_REG  0x2462     /* SRU_PIN2 */
#define DAI_PB16_I_MISCB3_O_REG  0x2463     /* SRU_PIN3 */
#define DAI_PB17_I_MISCB3_O_REG  0x2463     /* SRU_PIN3 */
#define DAI_PB18_I_MISCB3_O_REG  0x2463     /* SRU_PIN3 */
#define DAI_PB19_I_MISCB3_O_REG  0x2463     /* SRU_PIN3 */
#define DAI_PB20_I_MISCB3_O_REG  0x2463     /* SRU_PIN3 */

#define DAI_PB01_I_MISCB3_O_REG  0x2460     /* SRU_PIN0 */
#define DAI_PB02_I_MISCB3_O_REG  0x2460     /* SRU_PIN0 */
#define DAI_PB03_I_MISCB3_O_REG  0x2460     /* SRU_PIN0 */
#define DAI_PB04_I_MISCB3_O_REG  0x2460     /* SRU_PIN0 */
#define DAI_PB05_I_MISCB3_O_REG  0x2460     /* SRU_PIN0 */
#define DAI_PB06_I_MISCB3_O_REG  0x2461     /* SRU_PIN1 */
#define DAI_PB07_I_MISCB3_O_REG  0x2461     /* SRU_PIN1 */
#define DAI_PB08_I_MISCB3_O_REG  0x2461     /* SRU_PIN1 */
#define DAI_PB09_I_MISCB3_O_REG  0x2461     /* SRU_PIN1 */
#define DAI_PB10_I_MISCB3_O_REG  0x2461     /* SRU_PIN1 */
#define DAI_PB11_I_MISCB3_O_REG  0x2462     /* SRU_PIN2 */
#define DAI_PB12_I_MISCB3_O_REG  0x2462     /* SRU_PIN2 */
#define DAI_PB13_I_MISCB3_O_REG  0x2462     /* SRU_PIN2 */
#define DAI_PB14_I_MISCB3_O_REG  0x2462     /* SRU_PIN2 */
#define DAI_PB15_I_MISCB3_O_REG  0x2462     /* SRU_PIN2 */
#define DAI_PB16_I_MISCB3_O_REG  0x2463     /* SRU_PIN3 */
#define DAI_PB17_I_MISCB3_O_REG  0x2463     /* SRU_PIN3 */
#define DAI_PB18_I_MISCB3_O_REG  0x2463     /* SRU_PIN3 */
#define DAI_PB19_I_MISCB3_O_REG  0x2463     /* SRU_PIN3 */
#define DAI_PB20_I_MISCB3_O_REG  0x2463     /* SRU_PIN3 */

#define DAI_PB01_I_MISCB4_O_REG  0x2460     /* SRU_PIN0 */
#define DAI_PB02_I_MISCB4_O_REG  0x2460     /* SRU_PIN0 */
#define DAI_PB03_I_MISCB4_O_REG  0x2460     /* SRU_PIN0 */
#define DAI_PB04_I_MISCB4_O_REG  0x2460     /* SRU_PIN0 */
#define DAI_PB05_I_MISCB4_O_REG  0x2460     /* SRU_PIN0 */
#define DAI_PB06_I_MISCB4_O_REG  0x2461     /* SRU_PIN1 */
#define DAI_PB07_I_MISCB4_O_REG  0x2461     /* SRU_PIN1 */
#define DAI_PB08_I_MISCB4_O_REG  0x2461     /* SRU_PIN1 */
#define DAI_PB09_I_MISCB4_O_REG  0x2461     /* SRU_PIN1 */
#define DAI_PB10_I_MISCB4_O_REG  0x2461     /* SRU_PIN1 */
#define DAI_PB11_I_MISCB4_O_REG  0x2462     /* SRU_PIN2 */
#define DAI_PB12_I_MISCB4_O_REG  0x2462     /* SRU_PIN2 */
#define DAI_PB13_I_MISCB4_O_REG  0x2462     /* SRU_PIN2 */
#define DAI_PB14_I_MISCB4_O_REG  0x2462     /* SRU_PIN2 */
#define DAI_PB15_I_MISCB4_O_REG  0x2462     /* SRU_PIN2 */
#define DAI_PB16_I_MISCB4_O_REG  0x2463     /* SRU_PIN3 */
#define DAI_PB17_I_MISCB4_O_REG  0x2463     /* SRU_PIN3 */
#define DAI_PB18_I_MISCB4_O_REG  0x2463     /* SRU_PIN3 */
#define DAI_PB19_I_MISCB4_O_REG  0x2463     /* SRU_PIN3 */
#define DAI_PB20_I_MISCB4_O_REG  0x2463     /* SRU_PIN3 */

#define DAI_PB01_I_MISCB4_O_REG  0x2460     /* SRU_PIN0 */
#define DAI_PB02_I_MISCB4_O_REG  0x2460     /* SRU_PIN0 */
#define DAI_PB03_I_MISCB4_O_REG  0x2460     /* SRU_PIN0 */
#define DAI_PB04_I_MISCB4_O_REG  0x2460     /* SRU_PIN0 */
#define DAI_PB05_I_MISCB4_O_REG  0x2460     /* SRU_PIN0 */
#define DAI_PB06_I_MISCB4_O_REG  0x2461     /* SRU_PIN1 */
#define DAI_PB07_I_MISCB4_O_REG  0x2461     /* SRU_PIN1 */
#define DAI_PB08_I_MISCB4_O_REG  0x2461     /* SRU_PIN1 */
#define DAI_PB09_I_MISCB4_O_REG  0x2461     /* SRU_PIN1 */
#define DAI_PB10_I_MISCB4_O_REG  0x2461     /* SRU_PIN1 */
#define DAI_PB11_I_MISCB4_O_REG  0x2462     /* SRU_PIN2 */
#define DAI_PB12_I_MISCB4_O_REG  0x2462     /* SRU_PIN2 */
#define DAI_PB13_I_MISCB4_O_REG  0x2462     /* SRU_PIN2 */
#define DAI_PB14_I_MISCB4_O_REG  0x2462     /* SRU_PIN2 */
#define DAI_PB15_I_MISCB4_O_REG  0x2462     /* SRU_PIN2 */
#define DAI_PB16_I_MISCB4_O_REG  0x2463     /* SRU_PIN3 */
#define DAI_PB17_I_MISCB4_O_REG  0x2463     /* SRU_PIN3 */
#define DAI_PB18_I_MISCB4_O_REG  0x2463     /* SRU_PIN3 */
#define DAI_PB19_I_MISCB4_O_REG  0x2463     /* SRU_PIN3 */
#define DAI_PB20_I_MISCB4_O_REG  0x2463     /* SRU_PIN3 */

#define DAI_PB01_I_MISCB5_O_REG  0x2460     /* SRU_PIN0 */
#define DAI_PB02_I_MISCB5_O_REG  0x2460     /* SRU_PIN0 */
#define DAI_PB03_I_MISCB5_O_REG  0x2460     /* SRU_PIN0 */
#define DAI_PB04_I_MISCB5_O_REG  0x2460     /* SRU_PIN0 */
#define DAI_PB05_I_MISCB5_O_REG  0x2460     /* SRU_PIN0 */
#define DAI_PB06_I_MISCB5_O_REG  0x2461     /* SRU_PIN1 */
#define DAI_PB07_I_MISCB5_O_REG  0x2461     /* SRU_PIN1 */
#define DAI_PB08_I_MISCB5_O_REG  0x2461     /* SRU_PIN1 */
#define DAI_PB09_I_MISCB5_O_REG  0x2461     /* SRU_PIN1 */
#define DAI_PB10_I_MISCB5_O_REG  0x2461     /* SRU_PIN1 */
#define DAI_PB11_I_MISCB5_O_REG  0x2462     /* SRU_PIN2 */
#define DAI_PB12_I_MISCB5_O_REG  0x2462     /* SRU_PIN2 */
#define DAI_PB13_I_MISCB5_O_REG  0x2462     /* SRU_PIN2 */
#define DAI_PB14_I_MISCB5_O_REG  0x2462     /* SRU_PIN2 */
#define DAI_PB15_I_MISCB5_O_REG  0x2462     /* SRU_PIN2 */
#define DAI_PB16_I_MISCB5_O_REG  0x2463     /* SRU_PIN3 */
#define DAI_PB17_I_MISCB5_O_REG  0x2463     /* SRU_PIN3 */
#define DAI_PB18_I_MISCB5_O_REG  0x2463     /* SRU_PIN3 */
#define DAI_PB19_I_MISCB5_O_REG  0x2463     /* SRU_PIN3 */
#define DAI_PB20_I_MISCB5_O_REG  0x2463     /* SRU_PIN3 */

#define DAI_PB01_I_MISCB5_O_REG  0x2460     /* SRU_PIN0 */
#define DAI_PB02_I_MISCB5_O_REG  0x2460     /* SRU_PIN0 */
#define DAI_PB03_I_MISCB5_O_REG  0x2460     /* SRU_PIN0 */
#define DAI_PB04_I_MISCB5_O_REG  0x2460     /* SRU_PIN0 */
#define DAI_PB05_I_MISCB5_O_REG  0x2460     /* SRU_PIN0 */
#define DAI_PB06_I_MISCB5_O_REG  0x2461     /* SRU_PIN1 */
#define DAI_PB07_I_MISCB5_O_REG  0x2461     /* SRU_PIN1 */
#define DAI_PB08_I_MISCB5_O_REG  0x2461     /* SRU_PIN1 */
#define DAI_PB09_I_MISCB5_O_REG  0x2461     /* SRU_PIN1 */
#define DAI_PB10_I_MISCB5_O_REG  0x2461     /* SRU_PIN1 */
#define DAI_PB11_I_MISCB5_O_REG  0x2462     /* SRU_PIN2 */
#define DAI_PB12_I_MISCB5_O_REG  0x2462     /* SRU_PIN2 */
#define DAI_PB13_I_MISCB5_O_REG  0x2462     /* SRU_PIN2 */
#define DAI_PB14_I_MISCB5_O_REG  0x2462     /* SRU_PIN2 */
#define DAI_PB15_I_MISCB5_O_REG  0x2462     /* SRU_PIN2 */
#define DAI_PB16_I_MISCB5_O_REG  0x2463     /* SRU_PIN3 */
#define DAI_PB17_I_MISCB5_O_REG  0x2463     /* SRU_PIN3 */
#define DAI_PB18_I_MISCB5_O_REG  0x2463     /* SRU_PIN3 */
#define DAI_PB19_I_MISCB5_O_REG  0x2463     /* SRU_PIN3 */
#define DAI_PB20_I_MISCB5_O_REG  0x2463     /* SRU_PIN3 */

#define DAI_PB01_I_FLAG11_O_REG       0x2460     /* SRU_PIN0 */
#define DAI_PB02_I_FLAG11_O_REG       0x2460     /* SRU_PIN0 */
#define DAI_PB03_I_FLAG11_O_REG       0x2460     /* SRU_PIN0 */
#define DAI_PB04_I_FLAG11_O_REG       0x2460     /* SRU_PIN0 */
#define DAI_PB05_I_FLAG11_O_REG       0x2460     /* SRU_PIN0 */
#define DAI_PB06_I_FLAG11_O_REG       0x2461     /* SRU_PIN1 */
#define DAI_PB07_I_FLAG11_O_REG       0x2461     /* SRU_PIN1 */
#define DAI_PB08_I_FLAG11_O_REG       0x2461     /* SRU_PIN1 */
#define DAI_PB09_I_FLAG11_O_REG       0x2461     /* SRU_PIN1 */
#define DAI_PB10_I_FLAG11_O_REG       0x2461     /* SRU_PIN1 */
#define DAI_PB11_I_FLAG11_O_REG       0x2462     /* SRU_PIN2 */
#define DAI_PB12_I_FLAG11_O_REG       0x2462     /* SRU_PIN2 */
#define DAI_PB13_I_FLAG11_O_REG       0x2462     /* SRU_PIN2 */
#define DAI_PB14_I_FLAG11_O_REG       0x2462     /* SRU_PIN2 */
#define DAI_PB15_I_FLAG11_O_REG       0x2462     /* SRU_PIN2 */
#define DAI_PB16_I_FLAG11_O_REG       0x2463     /* SRU_PIN3 */
#define DAI_PB17_I_FLAG11_O_REG       0x2463     /* SRU_PIN3 */
#define DAI_PB18_I_FLAG11_O_REG       0x2463     /* SRU_PIN3 */
#define DAI_PB19_I_FLAG11_O_REG       0x2463     /* SRU_PIN3 */
#define DAI_PB20_I_FLAG11_O_REG       0x2463     /* SRU_PIN3 */

#define DAI_PB01_I_FLAG12_O_REG       0x2460     /* SRU_PIN0 */
#define DAI_PB02_I_FLAG12_O_REG       0x2460     /* SRU_PIN0 */
#define DAI_PB03_I_FLAG12_O_REG       0x2460     /* SRU_PIN0 */
#define DAI_PB04_I_FLAG12_O_REG       0x2460     /* SRU_PIN0 */
#define DAI_PB05_I_FLAG12_O_REG       0x2460     /* SRU_PIN0 */
#define DAI_PB06_I_FLAG12_O_REG       0x2461     /* SRU_PIN1 */
#define DAI_PB07_I_FLAG12_O_REG       0x2461     /* SRU_PIN1 */
#define DAI_PB08_I_FLAG12_O_REG       0x2461     /* SRU_PIN1 */
#define DAI_PB09_I_FLAG12_O_REG       0x2461     /* SRU_PIN1 */
#define DAI_PB10_I_FLAG12_O_REG       0x2461     /* SRU_PIN1 */
#define DAI_PB11_I_FLAG12_O_REG       0x2462     /* SRU_PIN2 */
#define DAI_PB12_I_FLAG12_O_REG       0x2462     /* SRU_PIN2 */
#define DAI_PB13_I_FLAG12_O_REG       0x2462     /* SRU_PIN2 */
#define DAI_PB14_I_FLAG12_O_REG       0x2462     /* SRU_PIN2 */
#define DAI_PB15_I_FLAG12_O_REG       0x2462     /* SRU_PIN2 */
#define DAI_PB16_I_FLAG12_O_REG       0x2463     /* SRU_PIN3 */
#define DAI_PB17_I_FLAG12_O_REG       0x2463     /* SRU_PIN3 */
#define DAI_PB18_I_FLAG12_O_REG       0x2463     /* SRU_PIN3 */
#define DAI_PB19_I_FLAG12_O_REG       0x2463     /* SRU_PIN3 */
#define DAI_PB20_I_FLAG12_O_REG       0x2463     /* SRU_PIN3 */

#define DAI_PB01_I_FLAG13_O_REG       0x2460     /* SRU_PIN0 */
#define DAI_PB02_I_FLAG13_O_REG       0x2460     /* SRU_PIN0 */
#define DAI_PB03_I_FLAG13_O_REG       0x2460     /* SRU_PIN0 */
#define DAI_PB04_I_FLAG13_O_REG       0x2460     /* SRU_PIN0 */
#define DAI_PB05_I_FLAG13_O_REG       0x2460     /* SRU_PIN0 */
#define DAI_PB06_I_FLAG13_O_REG       0x2461     /* SRU_PIN1 */
#define DAI_PB07_I_FLAG13_O_REG       0x2461     /* SRU_PIN1 */
#define DAI_PB08_I_FLAG13_O_REG       0x2461     /* SRU_PIN1 */
#define DAI_PB09_I_FLAG13_O_REG       0x2461     /* SRU_PIN1 */
#define DAI_PB10_I_FLAG13_O_REG       0x2461     /* SRU_PIN1 */
#define DAI_PB11_I_FLAG13_O_REG       0x2462     /* SRU_PIN2 */
#define DAI_PB12_I_FLAG13_O_REG       0x2462     /* SRU_PIN2 */
#define DAI_PB13_I_FLAG13_O_REG       0x2462     /* SRU_PIN2 */
#define DAI_PB14_I_FLAG13_O_REG       0x2462     /* SRU_PIN2 */
#define DAI_PB15_I_FLAG13_O_REG       0x2462     /* SRU_PIN2 */
#define DAI_PB16_I_FLAG13_O_REG       0x2463     /* SRU_PIN3 */
#define DAI_PB17_I_FLAG13_O_REG       0x2463     /* SRU_PIN3 */
#define DAI_PB18_I_FLAG13_O_REG       0x2463     /* SRU_PIN3 */
#define DAI_PB19_I_FLAG13_O_REG       0x2463     /* SRU_PIN3 */
#define DAI_PB20_I_FLAG13_O_REG       0x2463     /* SRU_PIN3 */

#define DAI_PB01_I_FLAG14_O_REG       0x2460     /* SRU_PIN0 */
#define DAI_PB02_I_FLAG14_O_REG       0x2460     /* SRU_PIN0 */
#define DAI_PB03_I_FLAG14_O_REG       0x2460     /* SRU_PIN0 */
#define DAI_PB04_I_FLAG14_O_REG       0x2460     /* SRU_PIN0 */
#define DAI_PB05_I_FLAG14_O_REG       0x2460     /* SRU_PIN0 */
#define DAI_PB06_I_FLAG14_O_REG       0x2461     /* SRU_PIN1 */
#define DAI_PB07_I_FLAG14_O_REG       0x2461     /* SRU_PIN1 */
#define DAI_PB08_I_FLAG14_O_REG       0x2461     /* SRU_PIN1 */
#define DAI_PB09_I_FLAG14_O_REG       0x2461     /* SRU_PIN1 */
#define DAI_PB10_I_FLAG14_O_REG       0x2461     /* SRU_PIN1 */
#define DAI_PB11_I_FLAG14_O_REG       0x2462     /* SRU_PIN2 */
#define DAI_PB12_I_FLAG14_O_REG       0x2462     /* SRU_PIN2 */
#define DAI_PB13_I_FLAG14_O_REG       0x2462     /* SRU_PIN2 */
#define DAI_PB14_I_FLAG14_O_REG       0x2462     /* SRU_PIN2 */
#define DAI_PB15_I_FLAG14_O_REG       0x2462     /* SRU_PIN2 */
#define DAI_PB16_I_FLAG14_O_REG       0x2463     /* SRU_PIN3 */
#define DAI_PB17_I_FLAG14_O_REG       0x2463     /* SRU_PIN3 */
#define DAI_PB18_I_FLAG14_O_REG       0x2463     /* SRU_PIN3 */
#define DAI_PB19_I_FLAG14_O_REG       0x2463     /* SRU_PIN3 */
#define DAI_PB20_I_FLAG14_O_REG       0x2463     /* SRU_PIN3 */

#define DAI_PB01_I_PCG_CLKA_O_REG     0x2460     /* SRU_PIN0 */
#define DAI_PB02_I_PCG_CLKA_O_REG     0x2460     /* SRU_PIN0 */
#define DAI_PB03_I_PCG_CLKA_O_REG     0x2460     /* SRU_PIN0 */
#define DAI_PB04_I_PCG_CLKA_O_REG     0x2460     /* SRU_PIN0 */
#define DAI_PB05_I_PCG_CLKA_O_REG     0x2460     /* SRU_PIN0 */
#define DAI_PB06_I_PCG_CLKA_O_REG     0x2461     /* SRU_PIN1 */
#define DAI_PB07_I_PCG_CLKA_O_REG     0x2461     /* SRU_PIN1 */
#define DAI_PB08_I_PCG_CLKA_O_REG     0x2461     /* SRU_PIN1 */
#define DAI_PB09_I_PCG_CLKA_O_REG     0x2461     /* SRU_PIN1 */
#define DAI_PB10_I_PCG_CLKA_O_REG     0x2461     /* SRU_PIN1 */
#define DAI_PB11_I_PCG_CLKA_O_REG     0x2462     /* SRU_PIN2 */
#define DAI_PB12_I_PCG_CLKA_O_REG     0x2462     /* SRU_PIN2 */
#define DAI_PB13_I_PCG_CLKA_O_REG     0x2462     /* SRU_PIN2 */
#define DAI_PB14_I_PCG_CLKA_O_REG     0x2462     /* SRU_PIN2 */
#define DAI_PB15_I_PCG_CLKA_O_REG     0x2462     /* SRU_PIN2 */
#define DAI_PB16_I_PCG_CLKA_O_REG     0x2463     /* SRU_PIN3 */
#define DAI_PB17_I_PCG_CLKA_O_REG     0x2463     /* SRU_PIN3 */
#define DAI_PB18_I_PCG_CLKA_O_REG     0x2463     /* SRU_PIN3 */
#define DAI_PB19_I_PCG_CLKA_O_REG     0x2463     /* SRU_PIN3 */
#define DAI_PB20_I_PCG_CLKA_O_REG     0x2463     /* SRU_PIN3 */

#define DAI_PB01_I_PCG_CLKB_O_REG     0x2460     /* SRU_PIN0 */
#define DAI_PB02_I_PCG_CLKB_O_REG     0x2460     /* SRU_PIN0 */
#define DAI_PB03_I_PCG_CLKB_O_REG     0x2460     /* SRU_PIN0 */
#define DAI_PB04_I_PCG_CLKB_O_REG     0x2460     /* SRU_PIN0 */
#define DAI_PB05_I_PCG_CLKB_O_REG     0x2460     /* SRU_PIN0 */
#define DAI_PB06_I_PCG_CLKB_O_REG     0x2461     /* SRU_PIN1 */
#define DAI_PB07_I_PCG_CLKB_O_REG     0x2461     /* SRU_PIN1 */
#define DAI_PB08_I_PCG_CLKB_O_REG     0x2461     /* SRU_PIN1 */
#define DAI_PB09_I_PCG_CLKB_O_REG     0x2461     /* SRU_PIN1 */
#define DAI_PB10_I_PCG_CLKB_O_REG     0x2461     /* SRU_PIN1 */
#define DAI_PB11_I_PCG_CLKB_O_REG     0x2462     /* SRU_PIN2 */
#define DAI_PB12_I_PCG_CLKB_O_REG     0x2462     /* SRU_PIN2 */
#define DAI_PB13_I_PCG_CLKB_O_REG     0x2462     /* SRU_PIN2 */
#define DAI_PB14_I_PCG_CLKB_O_REG     0x2462     /* SRU_PIN2 */
#define DAI_PB15_I_PCG_CLKB_O_REG     0x2462     /* SRU_PIN2 */
#define DAI_PB16_I_PCG_CLKB_O_REG     0x2463     /* SRU_PIN3 */
#define DAI_PB17_I_PCG_CLKB_O_REG     0x2463     /* SRU_PIN3 */
#define DAI_PB18_I_PCG_CLKB_O_REG     0x2463     /* SRU_PIN3 */
#define DAI_PB19_I_PCG_CLKB_O_REG     0x2463     /* SRU_PIN3 */
#define DAI_PB20_I_PCG_CLKB_O_REG     0x2463     /* SRU_PIN3 */

#define DAI_PB01_I_PCG_FSA_O_REG      0x2460     /* SRU_PIN0 */
#define DAI_PB02_I_PCG_FSA_O_REG      0x2460     /* SRU_PIN0 */
#define DAI_PB03_I_PCG_FSA_O_REG      0x2460     /* SRU_PIN0 */
#define DAI_PB04_I_PCG_FSA_O_REG      0x2460     /* SRU_PIN0 */
#define DAI_PB05_I_PCG_FSA_O_REG      0x2460     /* SRU_PIN0 */
#define DAI_PB06_I_PCG_FSA_O_REG      0x2461     /* SRU_PIN1 */
#define DAI_PB07_I_PCG_FSA_O_REG      0x2461     /* SRU_PIN1 */
#define DAI_PB08_I_PCG_FSA_O_REG      0x2461     /* SRU_PIN1 */
#define DAI_PB09_I_PCG_FSA_O_REG      0x2461     /* SRU_PIN1 */
#define DAI_PB10_I_PCG_FSA_O_REG      0x2461     /* SRU_PIN1 */
#define DAI_PB11_I_PCG_FSA_O_REG      0x2462     /* SRU_PIN2 */
#define DAI_PB12_I_PCG_FSA_O_REG      0x2462     /* SRU_PIN2 */
#define DAI_PB13_I_PCG_FSA_O_REG      0x2462     /* SRU_PIN2 */
#define DAI_PB14_I_PCG_FSA_O_REG      0x2462     /* SRU_PIN2 */
#define DAI_PB15_I_PCG_FSA_O_REG      0x2462     /* SRU_PIN2 */
#define DAI_PB16_I_PCG_FSA_O_REG      0x2463     /* SRU_PIN3 */
#define DAI_PB17_I_PCG_FSA_O_REG      0x2463     /* SRU_PIN3 */
#define DAI_PB18_I_PCG_FSA_O_REG      0x2463     /* SRU_PIN3 */
#define DAI_PB19_I_PCG_FSA_O_REG      0x2463     /* SRU_PIN3 */
#define DAI_PB20_I_PCG_FSA_O_REG      0x2463     /* SRU_PIN3 */

#define DAI_PB01_I_PCG_FSB_O_REG      0x2460     /* SRU_PIN0 */
#define DAI_PB02_I_PCG_FSB_O_REG      0x2460     /* SRU_PIN0 */
#define DAI_PB03_I_PCG_FSB_O_REG      0x2460     /* SRU_PIN0 */
#define DAI_PB04_I_PCG_FSB_O_REG      0x2460     /* SRU_PIN0 */
#define DAI_PB05_I_PCG_FSB_O_REG      0x2460     /* SRU_PIN0 */
#define DAI_PB06_I_PCG_FSB_O_REG      0x2461     /* SRU_PIN1 */
#define DAI_PB07_I_PCG_FSB_O_REG      0x2461     /* SRU_PIN1 */
#define DAI_PB08_I_PCG_FSB_O_REG      0x2461     /* SRU_PIN1 */
#define DAI_PB09_I_PCG_FSB_O_REG      0x2461     /* SRU_PIN1 */
#define DAI_PB10_I_PCG_FSB_O_REG      0x2461     /* SRU_PIN1 */
#define DAI_PB11_I_PCG_FSB_O_REG      0x2462     /* SRU_PIN2 */
#define DAI_PB12_I_PCG_FSB_O_REG      0x2462     /* SRU_PIN2 */
#define DAI_PB13_I_PCG_FSB_O_REG      0x2462     /* SRU_PIN2 */
#define DAI_PB14_I_PCG_FSB_O_REG      0x2462     /* SRU_PIN2 */
#define DAI_PB15_I_PCG_FSB_O_REG      0x2462     /* SRU_PIN2 */
#define DAI_PB16_I_PCG_FSB_O_REG      0x2463     /* SRU_PIN3 */
#define DAI_PB17_I_PCG_FSB_O_REG      0x2463     /* SRU_PIN3 */
#define DAI_PB18_I_PCG_FSB_O_REG      0x2463     /* SRU_PIN3 */
#define DAI_PB19_I_PCG_FSB_O_REG      0x2463     /* SRU_PIN3 */
#define DAI_PB20_I_PCG_FSB_O_REG      0x2463     /* SRU_PIN3 */

#define DAI_PB01_I_FLAG15_O_REG       0x2460     /* SRU_PIN0 */
#define DAI_PB02_I_FLAG15_O_REG       0x2460     /* SRU_PIN0 */
#define DAI_PB03_I_FLAG15_O_REG       0x2460     /* SRU_PIN0 */
#define DAI_PB04_I_FLAG15_O_REG       0x2460     /* SRU_PIN0 */
#define DAI_PB05_I_FLAG15_O_REG       0x2460     /* SRU_PIN0 */
#define DAI_PB06_I_FLAG15_O_REG       0x2461     /* SRU_PIN1 */
#define DAI_PB07_I_FLAG15_O_REG       0x2461     /* SRU_PIN1 */
#define DAI_PB08_I_FLAG15_O_REG       0x2461     /* SRU_PIN1 */
#define DAI_PB09_I_FLAG15_O_REG       0x2461     /* SRU_PIN1 */
#define DAI_PB10_I_FLAG15_O_REG       0x2461     /* SRU_PIN1 */
#define DAI_PB11_I_FLAG15_O_REG       0x2462     /* SRU_PIN2 */
#define DAI_PB12_I_FLAG15_O_REG       0x2462     /* SRU_PIN2 */
#define DAI_PB13_I_FLAG15_O_REG       0x2462     /* SRU_PIN2 */
#define DAI_PB14_I_FLAG15_O_REG       0x2462     /* SRU_PIN2 */
#define DAI_PB15_I_FLAG15_O_REG       0x2462     /* SRU_PIN2 */
#define DAI_PB16_I_FLAG15_O_REG       0x2463     /* SRU_PIN3 */
#define DAI_PB17_I_FLAG15_O_REG       0x2463     /* SRU_PIN3 */
#define DAI_PB18_I_FLAG15_O_REG       0x2463     /* SRU_PIN3 */
#define DAI_PB19_I_FLAG15_O_REG       0x2463     /* SRU_PIN3 */
#define DAI_PB20_I_FLAG15_O_REG       0x2463     /* SRU_PIN3 */

#define DAI_PB01_I_LOW_REG               0x2460     /* SRU_PIN0 */
#define DAI_PB02_I_LOW_REG               0x2460     /* SRU_PIN0 */
#define DAI_PB03_I_LOW_REG               0x2460     /* SRU_PIN0 */
#define DAI_PB04_I_LOW_REG               0x2460     /* SRU_PIN0 */
#define DAI_PB05_I_LOW_REG               0x2460     /* SRU_PIN0 */
#define DAI_PB06_I_LOW_REG               0x2461     /* SRU_PIN1 */
#define DAI_PB07_I_LOW_REG               0x2461     /* SRU_PIN1 */
#define DAI_PB08_I_LOW_REG               0x2461     /* SRU_PIN1 */
#define DAI_PB09_I_LOW_REG               0x2461     /* SRU_PIN1 */
#define DAI_PB10_I_LOW_REG               0x2461     /* SRU_PIN1 */
#define DAI_PB11_I_LOW_REG               0x2462     /* SRU_PIN2 */
#define DAI_PB12_I_LOW_REG               0x2462     /* SRU_PIN2 */
#define DAI_PB13_I_LOW_REG               0x2462     /* SRU_PIN2 */
#define DAI_PB14_I_LOW_REG               0x2462     /* SRU_PIN2 */
#define DAI_PB15_I_LOW_REG               0x2462     /* SRU_PIN2 */
#define DAI_PB16_I_LOW_REG               0x2463     /* SRU_PIN3 */
#define DAI_PB17_I_LOW_REG               0x2463     /* SRU_PIN3 */
#define DAI_PB18_I_LOW_REG               0x2463     /* SRU_PIN3 */
#define DAI_PB19_I_LOW_REG               0x2463     /* SRU_PIN3 */
#define DAI_PB20_I_LOW_REG               0x2463     /* SRU_PIN3 */

#define DAI_PB19_INVERT_LOW_REG          0x2463     /* SRU_PIN3 */
#define DAI_PB20_INVERT_LOW_REG          0x2463     /* SRU_PIN3 */

#define DAI_PB19_INVERT_CLEAR_REG        0x2463     /* SRU_PIN3 */
#define DAI_PB20_INVERT_CLEAR_REG        0x2463     /* SRU_PIN3 */

#define DAI_PB01_I_HIGH_REG              0x2460     /* SRU_PIN0 */
#define DAI_PB02_I_HIGH_REG              0x2460     /* SRU_PIN0 */
#define DAI_PB03_I_HIGH_REG              0x2460     /* SRU_PIN0 */
#define DAI_PB04_I_HIGH_REG              0x2460     /* SRU_PIN0 */
#define DAI_PB05_I_HIGH_REG              0x2460     /* SRU_PIN0 */
#define DAI_PB06_I_HIGH_REG              0x2461     /* SRU_PIN1 */
#define DAI_PB07_I_HIGH_REG              0x2461     /* SRU_PIN1 */
#define DAI_PB08_I_HIGH_REG              0x2461     /* SRU_PIN1 */
#define DAI_PB09_I_HIGH_REG              0x2461     /* SRU_PIN1 */
#define DAI_PB10_I_HIGH_REG              0x2461     /* SRU_PIN1 */
#define DAI_PB11_I_HIGH_REG              0x2462     /* SRU_PIN2 */
#define DAI_PB12_I_HIGH_REG              0x2462     /* SRU_PIN2 */
#define DAI_PB13_I_HIGH_REG              0x2462     /* SRU_PIN2 */
#define DAI_PB14_I_HIGH_REG              0x2462     /* SRU_PIN2 */
#define DAI_PB15_I_HIGH_REG              0x2462     /* SRU_PIN2 */
#define DAI_PB16_I_HIGH_REG              0x2463     /* SRU_PIN3 */
#define DAI_PB17_I_HIGH_REG              0x2463     /* SRU_PIN3 */
#define DAI_PB18_I_HIGH_REG              0x2463     /* SRU_PIN3 */
#define DAI_PB19_I_HIGH_REG              0x2463     /* SRU_PIN3 */
#define DAI_PB20_I_HIGH_REG              0x2463     /* SRU_PIN3 */

#define DAI_PB19_INVERT_HIGH_REG         0x2463     /* SRU_PIN3 */
#define DAI_PB20_INVERT_HIGH_REG         0x2463     /* SRU_PIN3 */

#define DAI_PB19_INVERT_SET_REG          0x2463     /* SRU_PIN3 */
#define DAI_PB20_INVERT_SET_REG          0x2463     /* SRU_PIN3 */




/*============================================================================*
 *                                                                                                                                                    *
 *      GROUP E                                                                   *
 *                                                                                                                                                        *
 *============================================================================*/

//------------------------------------------------------------------------------
//  Group E: Input bitfield masks & shifts
//------------------------------------------------------------------------------

#define MISCA0_I_MASK                               0xFFFFFFE0
#define MISCA0_I_SHIFT                              0
#define FLAG13_I_MASK                               0xFFFFFFE0
#define FLAG13_I_SHIFT                              0
#define DAI_INT_28_I_MASK                           0xFFFFFFE0
#define DAI_INT_28_I_SHIFT                          0

#define MISCA1_I_MASK                               0xFFFFFC1F
#define MISCA1_I_SHIFT                              5
#define FLAG14_I_MASK                               0xFFFFFC1F
#define FLAG14_I_SHIFT                              5
#define DAI_INT_29_I_MASK                           0xFFFFFC1F
#define DAI_INT_29_I_SHIFT                          5

#define MISCA2_I_MASK                               0xFFFF83FF
#define MISCA2_I_SHIFT                              10
#define FLAG15_I_MASK                               0xFFFF83FF
#define FLAG15_I_SHIFT                              10
#define DAI_INT_30_I_MASK                           0xFFFF83FF
#define DAI_INT_30_I_SHIFT                          10

#define MISCA3_I_MASK                               0xFFF07FFF
#define MISCA3_I_SHIFT                              15
#define DAI_INT_31_I_MASK                           0xFFF07FFF
#define DAI_INT_31_I_SHIFT                          15

#define MISCA4_I_MASK                               0xFE0FFFFF
#define MISCA4_I_SHIFT                              20
#define MISCA5_I_MASK                               0xC1FFFFFF
#define MISCA5_I_SHIFT                              25

#define INV_MISCA4_I_MASK                           0x7FFFFFFF
#define INV_MISCA4_I_SHIFT                          30
#define INV_MISCA5_I_MASK                           0xBFFFFFFF
#define INV_MISCA5_I_SHIFT                          31

#define MISCB0_I_MASK                               0xFFFFFFE0
#define MISCB0_I_SHIFT                              0
#define TIMER0_I_MASK                               0xFFFFFFE0
#define TIMER0_I_SHIFT                              0
#define DAI_INT_22_I_MASK                           0xFFFFFFE0
#define DAI_INT_22_I_SHIFT                          0

#define MISCB1_I_MASK                               0xFFFFFC1F
#define MISCB1_I_SHIFT                              5
#define TIMER1_I_MASK                               0xFFFFFC1F
#define TIMER1_I_SHIFT                              5
#define DAI_INT_23_I_MASK                           0xFFFFFC1F
#define DAI_INT_23_I_SHIFT                          5

#define MISCB2_I_MASK                               0xFFFF83FF
#define MISCB2_I_SHIFT                              10
#define TIMER2_I_MASK                               0xFFFF83FF
#define TIMER2_I_SHIFT                              10
#define DAI_INT_24_I_MASK                           0xFFFF83FF
#define DAI_INT_24_I_SHIFT                          10

#define MISCB3_I_MASK                               0xFFF07FFF
#define MISCB3_I_SHIFT                              15
#define FLAG10_I_MASK                               0xFFF07FFF
#define FLAG10_I_SHIFT                              15
#define DAI_INT_25_I_MASK                           0xFFF07FFF
#define DAI_INT_25_I_SHIFT                          15

#define MISCB4_I_MASK                               0xFE0FFFFF
#define MISCB4_I_SHIFT                              20
#define FLAG11_I_MASK                               0xFE0FFFFF
#define FLAG11_I_SHIFT                              20
#define DAI_INT_26_I_MASK                           0xFE0FFFFF
#define DAI_INT_26_I_SHIFT                          20

#define MISCB5_I_MASK                               0xC1FFFFFF
#define MISCB5_I_SHIFT                              25
#define FLAG12_I_MASK                               0xC1FFFFFF
#define FLAG12_I_SHIFT                              25
#define DAI_INT_27_I_MASK                           0xC1FFFFFF
#define DAI_INT_27_I_SHIFT                          25

//------------------------------------------------------------------------------
//------------------------------------------------------------------------------
//------------------------------------------------------------------------------

#define MISCA0_I                               0xFFFFFFE0
#define FLAG13_I                               0xFFFFFFE0
#define DAI_INT_28_I                           0xFFFFFFE0
#define MISCA1_I                               0xFFFFFC1F
#define FLAG14_I                               0xFFFFFC1F
#define DAI_INT_29_I                           0xFFFFFC1F
#define MISCA2_I                               0xFFFF83FF
#define FLAG15_I                               0xFFFF83FF
#define DAI_INT_30_I                           0xFFFF83FF
#define MISCA3_I                               0xFFF07FFF
#define DAI_INT_31_I                           0xFFF07FFF
#define MISCA4_I                               0xFE0FFFFF
#define MISCA5_I                               0xC1FFFFFF
#define INV_MISCA4_I                           0x7FFFFFFF
#define INV_MISCA5_I                           0xBFFFFFFF
#define MISCB0_I                               0xFFFFFFE0
#define TIMER0_I                               0xFFFFFFE0
#define DAI_INT_22_I                           0xFFFFFFE0
#define MISCB1_I                               0xFFFFFC1F
#define TIMER1_I                               0xFFFFFC1F
#define DAI_INT_23_I                           0xFFFFFC1F
#define MISCB2_I                               0xFFFF83FF
#define TIMER2_I                               0xFFFF83FF
#define DAI_INT_24_I                           0xFFFF83FF
#define MISCB3_I                               0xFFF07FFF
#define FLAG10_I                               0xFFF07FFF
#define DAI_INT_25_I                           0xFFF07FFF
#define MISCB4_I                               0xFE0FFFFF
#define FLAG11_I                               0xFE0FFFFF
#define DAI_INT_26_I                           0xFE0FFFFF
#define MISCB5_I                               0xC1FFFFFF
#define FLAG12_I                               0xC1FFFFFF
#define DAI_INT_27_I                           0xC1FFFFFF

//------------------------------------------------------------------------------
//------------------------------------------------------------------------------


//------------------------------------------------------------------------------
//  Group E: Bitfield encodings
//------------------------------------------------------------------------------

#define MISCA0_I_DAI_PB01_O_ENCODING                0x00
#define FLAG13_I_DAI_PB01_O_ENCODING                0x00
#define DAI_INT_28_I_DAI_PB01_O_ENCODING            0x00
#define MISCA1_I_DAI_PB01_O_ENCODING                0x00
#define FLAG14_I_DAI_PB01_O_ENCODING                0x00
#define DAI_INT_29_I_DAI_PB01_O_ENCODING            0x00
#define MISCA2_I_DAI_PB01_O_ENCODING                0x00
#define FLAG15_I_DAI_PB01_O_ENCODING                0x00
#define DAI_INT_30_I_DAI_PB01_O_ENCODING            0x00
#define MISCA3_I_DAI_PB01_O_ENCODING                0x00
#define DAI_INT_31_I_DAI_PB01_O_ENCODING            0x00
#define MISCA4_I_DAI_PB01_O_ENCODING                0x00
#define MISCA5_I_DAI_PB01_O_ENCODING                0x00
#define INV_MISCA4_I_DAI_PB01_O_ENCODING            0x00
#define INV_MISCA5_I_DAI_PB01_O_ENCODING            0x00
#define MISCB0_I_DAI_PB01_O_ENCODING                0x00
#define TIMER0_I_DAI_PB01_O_ENCODING                0x00
#define DAI_INT_22_I_DAI_PB01_O_ENCODING            0x00
#define MISCB1_I_DAI_PB01_O_ENCODING                0x00
#define TIMER1_I_DAI_PB01_O_ENCODING                0x00
#define DAI_INT_23_I_DAI_PB01_O_ENCODING            0x00
#define MISCB2_I_DAI_PB01_O_ENCODING                0x00
#define TIMER2_I_DAI_PB01_O_ENCODING                0x00
#define DAI_INT_24_I_DAI_PB01_O_ENCODING            0x00
#define MISCB3_I_DAI_PB01_O_ENCODING                0x00
#define FLAG10_I_DAI_PB01_O_ENCODING                0x00
#define DAI_INT_25_I_DAI_PB01_O_ENCODING            0x00
#define MISCB4_I_DAI_PB01_O_ENCODING                0x00
#define FLAG11_I_DAI_PB01_O_ENCODING                0x00
#define DAI_INT_26_I_DAI_PB01_O_ENCODING            0x00
#define MISCB5_I_DAI_PB01_O_ENCODING                0x00
#define FLAG12_I_DAI_PB01_O_ENCODING                0x00
#define DAI_INT_27_I_DAI_PB01_O_ENCODING            0x00

#define MISCA0_I_DAI_PB02_O_ENCODING                0x01
#define FLAG13_I_DAI_PB02_O_ENCODING                0x01
#define DAI_INT_28_I_DAI_PB02_O_ENCODING            0x01
#define MISCA1_I_DAI_PB02_O_ENCODING                0x01
#define FLAG14_I_DAI_PB02_O_ENCODING                0x01
#define DAI_INT_29_I_DAI_PB02_O_ENCODING            0x01
#define MISCA2_I_DAI_PB02_O_ENCODING                0x01
#define FLAG15_I_DAI_PB02_O_ENCODING                0x01
#define DAI_INT_30_I_DAI_PB02_O_ENCODING            0x01
#define MISCA3_I_DAI_PB02_O_ENCODING                0x01
#define DAI_INT_31_I_DAI_PB02_O_ENCODING            0x01
#define MISCA4_I_DAI_PB02_O_ENCODING                0x01
#define MISCA5_I_DAI_PB02_O_ENCODING                0x01
#define INV_MISCA4_I_DAI_PB02_O_ENCODING            0x01
#define INV_MISCA5_I_DAI_PB02_O_ENCODING            0x01
#define MISCB0_I_DAI_PB02_O_ENCODING                0x01
#define TIMER0_I_DAI_PB02_O_ENCODING                0x01
#define DAI_INT_22_I_DAI_PB02_O_ENCODING            0x01
#define MISCB1_I_DAI_PB02_O_ENCODING                0x01
#define TIMER1_I_DAI_PB02_O_ENCODING                0x01
#define DAI_INT_23_I_DAI_PB02_O_ENCODING            0x01
#define MISCB2_I_DAI_PB02_O_ENCODING                0x01
#define TIMER2_I_DAI_PB02_O_ENCODING                0x01
#define DAI_INT_24_I_DAI_PB02_O_ENCODING            0x01
#define MISCB3_I_DAI_PB02_O_ENCODING                0x01
#define FLAG10_I_DAI_PB02_O_ENCODING                0x01
#define DAI_INT_25_I_DAI_PB02_O_ENCODING            0x01
#define MISCB4_I_DAI_PB02_O_ENCODING                0x01
#define FLAG11_I_DAI_PB02_O_ENCODING                0x01
#define DAI_INT_26_I_DAI_PB02_O_ENCODING            0x01
#define MISCB5_I_DAI_PB02_O_ENCODING                0x01
#define FLAG12_I_DAI_PB02_O_ENCODING                0x01
#define DAI_INT_27_I_DAI_PB02_O_ENCODING            0x01

#define MISCA0_I_DAI_PB03_O_ENCODING                0x02
#define FLAG13_I_DAI_PB03_O_ENCODING                0x02
#define DAI_INT_28_I_DAI_PB03_O_ENCODING            0x02
#define MISCA1_I_DAI_PB03_O_ENCODING                0x02
#define FLAG14_I_DAI_PB03_O_ENCODING                0x02
#define DAI_INT_29_I_DAI_PB03_O_ENCODING            0x02
#define MISCA2_I_DAI_PB03_O_ENCODING                0x02
#define FLAG15_I_DAI_PB03_O_ENCODING                0x02
#define DAI_INT_30_I_DAI_PB03_O_ENCODING            0x02
#define MISCA3_I_DAI_PB03_O_ENCODING                0x02
#define DAI_INT_31_I_DAI_PB03_O_ENCODING            0x02
#define MISCA4_I_DAI_PB03_O_ENCODING                0x02
#define MISCA5_I_DAI_PB03_O_ENCODING                0x02
#define INV_MISCA4_I_DAI_PB03_O_ENCODING            0x02
#define INV_MISCA5_I_DAI_PB03_O_ENCODING            0x02
#define MISCB0_I_DAI_PB03_O_ENCODING                0x02
#define TIMER0_I_DAI_PB03_O_ENCODING                0x02
#define DAI_INT_22_I_DAI_PB03_O_ENCODING            0x02
#define MISCB1_I_DAI_PB03_O_ENCODING                0x02
#define TIMER1_I_DAI_PB03_O_ENCODING                0x02
#define DAI_INT_23_I_DAI_PB03_O_ENCODING            0x02
#define MISCB2_I_DAI_PB03_O_ENCODING                0x02
#define TIMER2_I_DAI_PB03_O_ENCODING                0x02
#define DAI_INT_24_I_DAI_PB03_O_ENCODING            0x02
#define MISCB3_I_DAI_PB03_O_ENCODING                0x02
#define FLAG10_I_DAI_PB03_O_ENCODING                0x02
#define DAI_INT_25_I_DAI_PB03_O_ENCODING            0x02
#define MISCB4_I_DAI_PB03_O_ENCODING                0x02
#define FLAG11_I_DAI_PB03_O_ENCODING                0x02
#define DAI_INT_26_I_DAI_PB03_O_ENCODING            0x02
#define MISCB5_I_DAI_PB03_O_ENCODING                0x02
#define FLAG12_I_DAI_PB03_O_ENCODING                0x02
#define DAI_INT_27_I_DAI_PB03_O_ENCODING            0x02

#define MISCA0_I_DAI_PB04_O_ENCODING                0x03
#define FLAG13_I_DAI_PB04_O_ENCODING                0x03
#define DAI_INT_28_I_DAI_PB04_O_ENCODING            0x03
#define MISCA1_I_DAI_PB04_O_ENCODING                0x03
#define FLAG14_I_DAI_PB04_O_ENCODING                0x03
#define DAI_INT_29_I_DAI_PB04_O_ENCODING            0x03
#define MISCA2_I_DAI_PB04_O_ENCODING                0x03
#define FLAG15_I_DAI_PB04_O_ENCODING                0x03
#define DAI_INT_30_I_DAI_PB04_O_ENCODING            0x03
#define MISCA3_I_DAI_PB04_O_ENCODING                0x03
#define DAI_INT_31_I_DAI_PB04_O_ENCODING            0x03
#define MISCA4_I_DAI_PB04_O_ENCODING                0x03
#define MISCA5_I_DAI_PB04_O_ENCODING                0x03
#define INV_MISCA4_I_DAI_PB04_O_ENCODING            0x03
#define INV_MISCA5_I_DAI_PB04_O_ENCODING            0x03
#define MISCB0_I_DAI_PB04_O_ENCODING                0x03
#define TIMER0_I_DAI_PB04_O_ENCODING                0x03
#define DAI_INT_22_I_DAI_PB04_O_ENCODING            0x03
#define MISCB1_I_DAI_PB04_O_ENCODING                0x03
#define TIMER1_I_DAI_PB04_O_ENCODING                0x03
#define DAI_INT_23_I_DAI_PB04_O_ENCODING            0x03
#define MISCB2_I_DAI_PB04_O_ENCODING                0x03
#define TIMER2_I_DAI_PB04_O_ENCODING                0x03
#define DAI_INT_24_I_DAI_PB04_O_ENCODING            0x03
#define MISCB3_I_DAI_PB04_O_ENCODING                0x03
#define FLAG10_I_DAI_PB04_O_ENCODING                0x03
#define DAI_INT_25_I_DAI_PB04_O_ENCODING            0x03
#define MISCB4_I_DAI_PB04_O_ENCODING                0x03
#define FLAG11_I_DAI_PB04_O_ENCODING                0x03
#define DAI_INT_26_I_DAI_PB04_O_ENCODING            0x03
#define MISCB5_I_DAI_PB04_O_ENCODING                0x03
#define FLAG12_I_DAI_PB04_O_ENCODING                0x03
#define DAI_INT_27_I_DAI_PB04_O_ENCODING            0x03

#define MISCA0_I_DAI_PB05_O_ENCODING                0x04
#define FLAG13_I_DAI_PB05_O_ENCODING                0x04
#define DAI_INT_28_I_DAI_PB05_O_ENCODING            0x04
#define MISCA1_I_DAI_PB05_O_ENCODING                0x04
#define FLAG14_I_DAI_PB05_O_ENCODING                0x04
#define DAI_INT_29_I_DAI_PB05_O_ENCODING            0x04
#define MISCA2_I_DAI_PB05_O_ENCODING                0x04
#define FLAG15_I_DAI_PB05_O_ENCODING                0x04
#define DAI_INT_30_I_DAI_PB05_O_ENCODING            0x04
#define MISCA3_I_DAI_PB05_O_ENCODING                0x04
#define DAI_INT_31_I_DAI_PB05_O_ENCODING            0x04
#define MISCA4_I_DAI_PB05_O_ENCODING                0x04
#define MISCA5_I_DAI_PB05_O_ENCODING                0x04
#define INV_MISCA4_I_DAI_PB05_O_ENCODING            0x04
#define INV_MISCA5_I_DAI_PB05_O_ENCODING            0x04
#define MISCB0_I_DAI_PB05_O_ENCODING                0x04
#define TIMER0_I_DAI_PB05_O_ENCODING                0x04
#define DAI_INT_22_I_DAI_PB05_O_ENCODING            0x04
#define MISCB1_I_DAI_PB05_O_ENCODING                0x04
#define TIMER1_I_DAI_PB05_O_ENCODING                0x04
#define DAI_INT_23_I_DAI_PB05_O_ENCODING            0x04
#define MISCB2_I_DAI_PB05_O_ENCODING                0x04
#define TIMER2_I_DAI_PB05_O_ENCODING                0x04
#define DAI_INT_24_I_DAI_PB05_O_ENCODING            0x04
#define MISCB3_I_DAI_PB05_O_ENCODING                0x04
#define FLAG10_I_DAI_PB05_O_ENCODING                0x04
#define DAI_INT_25_I_DAI_PB05_O_ENCODING            0x04
#define MISCB4_I_DAI_PB05_O_ENCODING                0x04
#define FLAG11_I_DAI_PB05_O_ENCODING                0x04
#define DAI_INT_26_I_DAI_PB05_O_ENCODING            0x04
#define MISCB5_I_DAI_PB05_O_ENCODING                0x04
#define FLAG12_I_DAI_PB05_O_ENCODING                0x04
#define DAI_INT_27_I_DAI_PB05_O_ENCODING            0x04

#define MISCA0_I_DAI_PB06_O_ENCODING                0x05
#define FLAG13_I_DAI_PB06_O_ENCODING                0x05
#define DAI_INT_28_I_DAI_PB06_O_ENCODING            0x05
#define MISCA1_I_DAI_PB06_O_ENCODING                0x05
#define FLAG14_I_DAI_PB06_O_ENCODING                0x05
#define DAI_INT_29_I_DAI_PB06_O_ENCODING            0x05
#define MISCA2_I_DAI_PB06_O_ENCODING                0x05
#define FLAG15_I_DAI_PB06_O_ENCODING                0x05
#define DAI_INT_30_I_DAI_PB06_O_ENCODING            0x05
#define MISCA3_I_DAI_PB06_O_ENCODING                0x05
#define DAI_INT_31_I_DAI_PB06_O_ENCODING            0x05
#define MISCA4_I_DAI_PB06_O_ENCODING                0x05
#define MISCA5_I_DAI_PB06_O_ENCODING                0x05
#define INV_MISCA4_I_DAI_PB06_O_ENCODING            0x05
#define INV_MISCA5_I_DAI_PB06_O_ENCODING            0x05
#define MISCB0_I_DAI_PB06_O_ENCODING                0x05
#define TIMER0_I_DAI_PB06_O_ENCODING                0x05
#define DAI_INT_22_I_DAI_PB06_O_ENCODING            0x05
#define MISCB1_I_DAI_PB06_O_ENCODING                0x05
#define TIMER1_I_DAI_PB06_O_ENCODING                0x05
#define DAI_INT_23_I_DAI_PB06_O_ENCODING            0x05
#define MISCB2_I_DAI_PB06_O_ENCODING                0x05
#define TIMER2_I_DAI_PB06_O_ENCODING                0x05
#define DAI_INT_24_I_DAI_PB06_O_ENCODING            0x05
#define MISCB3_I_DAI_PB06_O_ENCODING                0x05
#define FLAG10_I_DAI_PB06_O_ENCODING                0x05
#define DAI_INT_25_I_DAI_PB06_O_ENCODING            0x05
#define MISCB4_I_DAI_PB06_O_ENCODING                0x05
#define FLAG11_I_DAI_PB06_O_ENCODING                0x05
#define DAI_INT_26_I_DAI_PB06_O_ENCODING            0x05
#define MISCB5_I_DAI_PB06_O_ENCODING                0x05
#define FLAG12_I_DAI_PB06_O_ENCODING                0x05
#define DAI_INT_27_I_DAI_PB06_O_ENCODING            0x05

#define MISCA0_I_DAI_PB07_O_ENCODING                0x06
#define FLAG13_I_DAI_PB07_O_ENCODING                0x06
#define DAI_INT_28_I_DAI_PB07_O_ENCODING            0x06
#define MISCA1_I_DAI_PB07_O_ENCODING                0x06
#define FLAG14_I_DAI_PB07_O_ENCODING                0x06
#define DAI_INT_29_I_DAI_PB07_O_ENCODING            0x06
#define MISCA2_I_DAI_PB07_O_ENCODING                0x06
#define FLAG15_I_DAI_PB07_O_ENCODING                0x06
#define DAI_INT_30_I_DAI_PB07_O_ENCODING            0x06
#define MISCA3_I_DAI_PB07_O_ENCODING                0x06
#define DAI_INT_31_I_DAI_PB07_O_ENCODING            0x06
#define MISCA4_I_DAI_PB07_O_ENCODING                0x06
#define MISCA5_I_DAI_PB07_O_ENCODING                0x06
#define INV_MISCA4_I_DAI_PB07_O_ENCODING            0x06
#define INV_MISCA5_I_DAI_PB07_O_ENCODING            0x06
#define MISCB0_I_DAI_PB07_O_ENCODING                0x06
#define TIMER0_I_DAI_PB07_O_ENCODING                0x06
#define DAI_INT_22_I_DAI_PB07_O_ENCODING            0x06
#define MISCB1_I_DAI_PB07_O_ENCODING                0x06
#define TIMER1_I_DAI_PB07_O_ENCODING                0x06
#define DAI_INT_23_I_DAI_PB07_O_ENCODING            0x06
#define MISCB2_I_DAI_PB07_O_ENCODING                0x06
#define TIMER2_I_DAI_PB07_O_ENCODING                0x06
#define DAI_INT_24_I_DAI_PB07_O_ENCODING            0x06
#define MISCB3_I_DAI_PB07_O_ENCODING                0x06
#define FLAG10_I_DAI_PB07_O_ENCODING                0x06
#define DAI_INT_25_I_DAI_PB07_O_ENCODING            0x06
#define MISCB4_I_DAI_PB07_O_ENCODING                0x06
#define FLAG11_I_DAI_PB07_O_ENCODING                0x06
#define DAI_INT_26_I_DAI_PB07_O_ENCODING            0x06
#define MISCB5_I_DAI_PB07_O_ENCODING                0x06
#define FLAG12_I_DAI_PB07_O_ENCODING                0x06
#define DAI_INT_27_I_DAI_PB07_O_ENCODING            0x06

#define MISCA0_I_DAI_PB08_O_ENCODING                0x07
#define FLAG13_I_DAI_PB08_O_ENCODING                0x07
#define DAI_INT_28_I_DAI_PB08_O_ENCODING            0x07
#define MISCA1_I_DAI_PB08_O_ENCODING                0x07
#define FLAG14_I_DAI_PB08_O_ENCODING                0x07
#define DAI_INT_29_I_DAI_PB08_O_ENCODING            0x07
#define MISCA2_I_DAI_PB08_O_ENCODING                0x07
#define FLAG15_I_DAI_PB08_O_ENCODING                0x07
#define DAI_INT_30_I_DAI_PB08_O_ENCODING            0x07
#define MISCA3_I_DAI_PB08_O_ENCODING                0x07
#define DAI_INT_31_I_DAI_PB08_O_ENCODING            0x07
#define MISCA4_I_DAI_PB08_O_ENCODING                0x07
#define MISCA5_I_DAI_PB08_O_ENCODING                0x07
#define INV_MISCA4_I_DAI_PB08_O_ENCODING            0x07
#define INV_MISCA5_I_DAI_PB08_O_ENCODING            0x07
#define MISCB0_I_DAI_PB08_O_ENCODING                0x07
#define TIMER0_I_DAI_PB08_O_ENCODING                0x07
#define DAI_INT_22_I_DAI_PB08_O_ENCODING            0x07
#define MISCB1_I_DAI_PB08_O_ENCODING                0x07
#define TIMER1_I_DAI_PB08_O_ENCODING                0x07
#define DAI_INT_23_I_DAI_PB08_O_ENCODING            0x07
#define MISCB2_I_DAI_PB08_O_ENCODING                0x07
#define TIMER2_I_DAI_PB08_O_ENCODING                0x07
#define DAI_INT_24_I_DAI_PB08_O_ENCODING            0x07
#define MISCB3_I_DAI_PB08_O_ENCODING                0x07
#define FLAG10_I_DAI_PB08_O_ENCODING                0x07
#define DAI_INT_25_I_DAI_PB08_O_ENCODING            0x07
#define MISCB4_I_DAI_PB08_O_ENCODING                0x07
#define FLAG11_I_DAI_PB08_O_ENCODING                0x07
#define DAI_INT_26_I_DAI_PB08_O_ENCODING            0x07
#define MISCB5_I_DAI_PB08_O_ENCODING                0x07
#define FLAG12_I_DAI_PB08_O_ENCODING                0x07
#define DAI_INT_27_I_DAI_PB08_O_ENCODING            0x07

#define MISCA0_I_DAI_PB09_O_ENCODING                0x08
#define FLAG13_I_DAI_PB09_O_ENCODING                0x08
#define DAI_INT_28_I_DAI_PB09_O_ENCODING            0x08
#define MISCA1_I_DAI_PB09_O_ENCODING                0x08
#define FLAG14_I_DAI_PB09_O_ENCODING                0x08
#define DAI_INT_29_I_DAI_PB09_O_ENCODING            0x08
#define MISCA2_I_DAI_PB09_O_ENCODING                0x08
#define FLAG15_I_DAI_PB09_O_ENCODING                0x08
#define DAI_INT_30_I_DAI_PB09_O_ENCODING            0x08
#define MISCA3_I_DAI_PB09_O_ENCODING                0x08
#define DAI_INT_31_I_DAI_PB09_O_ENCODING            0x08
#define MISCA4_I_DAI_PB09_O_ENCODING                0x08
#define MISCA5_I_DAI_PB09_O_ENCODING                0x08
#define INV_MISCA4_I_DAI_PB09_O_ENCODING            0x08
#define INV_MISCA5_I_DAI_PB09_O_ENCODING            0x08
#define MISCB0_I_DAI_PB09_O_ENCODING                0x08
#define TIMER0_I_DAI_PB09_O_ENCODING                0x08
#define DAI_INT_22_I_DAI_PB09_O_ENCODING            0x08
#define MISCB1_I_DAI_PB09_O_ENCODING                0x08
#define TIMER1_I_DAI_PB09_O_ENCODING                0x08
#define DAI_INT_23_I_DAI_PB09_O_ENCODING            0x08
#define MISCB2_I_DAI_PB09_O_ENCODING                0x08
#define TIMER2_I_DAI_PB09_O_ENCODING                0x08
#define DAI_INT_24_I_DAI_PB09_O_ENCODING            0x08
#define MISCB3_I_DAI_PB09_O_ENCODING                0x08
#define FLAG10_I_DAI_PB09_O_ENCODING                0x08
#define DAI_INT_25_I_DAI_PB09_O_ENCODING            0x08
#define MISCB4_I_DAI_PB09_O_ENCODING                0x08
#define FLAG11_I_DAI_PB09_O_ENCODING                0x08
#define DAI_INT_26_I_DAI_PB09_O_ENCODING            0x08
#define MISCB5_I_DAI_PB09_O_ENCODING                0x08
#define FLAG12_I_DAI_PB09_O_ENCODING                0x08
#define DAI_INT_27_I_DAI_PB09_O_ENCODING            0x08

#define MISCA0_I_DAI_PB10_O_ENCODING                0x09
#define FLAG13_I_DAI_PB10_O_ENCODING                0x09
#define DAI_INT_28_I_DAI_PB10_O_ENCODING            0x09
#define MISCA1_I_DAI_PB10_O_ENCODING                0x09
#define FLAG14_I_DAI_PB10_O_ENCODING                0x09
#define DAI_INT_29_I_DAI_PB10_O_ENCODING            0x09
#define MISCA2_I_DAI_PB10_O_ENCODING                0x09
#define FLAG15_I_DAI_PB10_O_ENCODING                0x09
#define DAI_INT_30_I_DAI_PB10_O_ENCODING            0x09
#define MISCA3_I_DAI_PB10_O_ENCODING                0x09
#define DAI_INT_31_I_DAI_PB10_O_ENCODING            0x09
#define MISCA4_I_DAI_PB10_O_ENCODING                0x09
#define MISCA5_I_DAI_PB10_O_ENCODING                0x09
#define INV_MISCA4_I_DAI_PB10_O_ENCODING            0x09
#define INV_MISCA5_I_DAI_PB10_O_ENCODING            0x09
#define MISCB0_I_DAI_PB10_O_ENCODING                0x09
#define TIMER0_I_DAI_PB10_O_ENCODING                0x09
#define DAI_INT_22_I_DAI_PB10_O_ENCODING            0x09
#define MISCB1_I_DAI_PB10_O_ENCODING                0x09
#define TIMER1_I_DAI_PB10_O_ENCODING                0x09
#define DAI_INT_23_I_DAI_PB10_O_ENCODING            0x09
#define MISCB2_I_DAI_PB10_O_ENCODING                0x09
#define TIMER2_I_DAI_PB10_O_ENCODING                0x09
#define DAI_INT_24_I_DAI_PB10_O_ENCODING            0x09
#define MISCB3_I_DAI_PB10_O_ENCODING                0x09
#define FLAG10_I_DAI_PB10_O_ENCODING                0x09
#define DAI_INT_25_I_DAI_PB10_O_ENCODING            0x09
#define MISCB4_I_DAI_PB10_O_ENCODING                0x09
#define FLAG11_I_DAI_PB10_O_ENCODING                0x09
#define DAI_INT_26_I_DAI_PB10_O_ENCODING            0x09
#define MISCB5_I_DAI_PB10_O_ENCODING                0x09
#define FLAG12_I_DAI_PB10_O_ENCODING                0x09
#define DAI_INT_27_I_DAI_PB10_O_ENCODING            0x09

#define MISCA0_I_DAI_PB11_O_ENCODING                0x0A
#define FLAG13_I_DAI_PB11_O_ENCODING                0x0A
#define DAI_INT_28_I_DAI_PB11_O_ENCODING            0x0A
#define MISCA1_I_DAI_PB11_O_ENCODING                0x0A
#define FLAG14_I_DAI_PB11_O_ENCODING                0x0A
#define DAI_INT_29_I_DAI_PB11_O_ENCODING            0x0A
#define MISCA2_I_DAI_PB11_O_ENCODING                0x0A
#define FLAG15_I_DAI_PB11_O_ENCODING                0x0A
#define DAI_INT_30_I_DAI_PB11_O_ENCODING            0x0A
#define MISCA3_I_DAI_PB11_O_ENCODING                0x0A
#define DAI_INT_31_I_DAI_PB11_O_ENCODING            0x0A
#define MISCA4_I_DAI_PB11_O_ENCODING                0x0A
#define MISCA5_I_DAI_PB11_O_ENCODING                0x0A
#define INV_MISCA4_I_DAI_PB11_O_ENCODING            0x0A
#define INV_MISCA5_I_DAI_PB11_O_ENCODING            0x0A
#define MISCB0_I_DAI_PB11_O_ENCODING                0x0A
#define TIMER0_I_DAI_PB11_O_ENCODING                0x0A
#define DAI_INT_22_I_DAI_PB11_O_ENCODING            0x0A
#define MISCB1_I_DAI_PB11_O_ENCODING                0x0A
#define TIMER1_I_DAI_PB11_O_ENCODING                0x0A
#define DAI_INT_23_I_DAI_PB11_O_ENCODING            0x0A
#define MISCB2_I_DAI_PB11_O_ENCODING                0x0A
#define TIMER2_I_DAI_PB11_O_ENCODING                0x0A
#define DAI_INT_24_I_DAI_PB11_O_ENCODING            0x0A
#define MISCB3_I_DAI_PB11_O_ENCODING                0x0A
#define FLAG10_I_DAI_PB11_O_ENCODING                0x0A
#define DAI_INT_25_I_DAI_PB11_O_ENCODING            0x0A
#define MISCB4_I_DAI_PB11_O_ENCODING                0x0A
#define FLAG11_I_DAI_PB11_O_ENCODING                0x0A
#define DAI_INT_26_I_DAI_PB11_O_ENCODING            0x0A
#define MISCB5_I_DAI_PB11_O_ENCODING                0x0A
#define FLAG12_I_DAI_PB11_O_ENCODING                0x0A
#define DAI_INT_27_I_DAI_PB11_O_ENCODING            0x0A

#define MISCA0_I_DAI_PB12_O_ENCODING                0x0B
#define FLAG13_I_DAI_PB12_O_ENCODING                0x0B
#define DAI_INT_28_I_DAI_PB12_O_ENCODING            0x0B
#define MISCA1_I_DAI_PB12_O_ENCODING                0x0B
#define FLAG14_I_DAI_PB12_O_ENCODING                0x0B
#define DAI_INT_29_I_DAI_PB12_O_ENCODING            0x0B
#define MISCA2_I_DAI_PB12_O_ENCODING                0x0B
#define FLAG15_I_DAI_PB12_O_ENCODING                0x0B
#define DAI_INT_30_I_DAI_PB12_O_ENCODING            0x0B
#define MISCA3_I_DAI_PB12_O_ENCODING                0x0B
#define DAI_INT_31_I_DAI_PB12_O_ENCODING            0x0B
#define MISCA4_I_DAI_PB12_O_ENCODING                0x0B
#define MISCA5_I_DAI_PB12_O_ENCODING                0x0B
#define INV_MISCA4_I_DAI_PB12_O_ENCODING            0x0B
#define INV_MISCA5_I_DAI_PB12_O_ENCODING            0x0B
#define MISCB0_I_DAI_PB12_O_ENCODING                0x0B
#define TIMER0_I_DAI_PB12_O_ENCODING                0x0B
#define DAI_INT_22_I_DAI_PB12_O_ENCODING            0x0B
#define MISCB1_I_DAI_PB12_O_ENCODING                0x0B
#define TIMER1_I_DAI_PB12_O_ENCODING                0x0B
#define DAI_INT_23_I_DAI_PB12_O_ENCODING            0x0B
#define MISCB2_I_DAI_PB12_O_ENCODING                0x0B
#define TIMER2_I_DAI_PB12_O_ENCODING                0x0B
#define DAI_INT_24_I_DAI_PB12_O_ENCODING            0x0B
#define MISCB3_I_DAI_PB12_O_ENCODING                0x0B
#define FLAG10_I_DAI_PB12_O_ENCODING                0x0B
#define DAI_INT_25_I_DAI_PB12_O_ENCODING            0x0B
#define MISCB4_I_DAI_PB12_O_ENCODING                0x0B
#define FLAG11_I_DAI_PB12_O_ENCODING                0x0B
#define DAI_INT_26_I_DAI_PB12_O_ENCODING            0x0B
#define MISCB5_I_DAI_PB12_O_ENCODING                0x0B
#define FLAG12_I_DAI_PB12_O_ENCODING                0x0B
#define DAI_INT_27_I_DAI_PB12_O_ENCODING            0x0B

#define MISCA0_I_DAI_PB13_O_ENCODING                0x0C
#define FLAG13_I_DAI_PB13_O_ENCODING                0x0C
#define DAI_INT_28_I_DAI_PB13_O_ENCODING            0x0C
#define MISCA1_I_DAI_PB13_O_ENCODING                0x0C
#define FLAG14_I_DAI_PB13_O_ENCODING                0x0C
#define DAI_INT_29_I_DAI_PB13_O_ENCODING            0x0C
#define MISCA2_I_DAI_PB13_O_ENCODING                0x0C
#define FLAG15_I_DAI_PB13_O_ENCODING                0x0C
#define DAI_INT_30_I_DAI_PB13_O_ENCODING            0x0C
#define MISCA3_I_DAI_PB13_O_ENCODING                0x0C
#define DAI_INT_31_I_DAI_PB13_O_ENCODING            0x0C
#define MISCA4_I_DAI_PB13_O_ENCODING                0x0C
#define MISCA5_I_DAI_PB13_O_ENCODING                0x0C
#define INV_MISCA4_I_DAI_PB13_O_ENCODING            0x0C
#define INV_MISCA5_I_DAI_PB13_O_ENCODING            0x0C
#define MISCB0_I_DAI_PB13_O_ENCODING                0x0C
#define TIMER0_I_DAI_PB13_O_ENCODING                0x0C
#define DAI_INT_22_I_DAI_PB13_O_ENCODING            0x0C
#define MISCB1_I_DAI_PB13_O_ENCODING                0x0C
#define TIMER1_I_DAI_PB13_O_ENCODING                0x0C
#define DAI_INT_23_I_DAI_PB13_O_ENCODING            0x0C
#define MISCB2_I_DAI_PB13_O_ENCODING                0x0C
#define TIMER2_I_DAI_PB13_O_ENCODING                0x0C
#define DAI_INT_24_I_DAI_PB13_O_ENCODING            0x0C
#define MISCB3_I_DAI_PB13_O_ENCODING                0x0C
#define FLAG10_I_DAI_PB13_O_ENCODING                0x0C
#define DAI_INT_25_I_DAI_PB13_O_ENCODING            0x0C
#define MISCB4_I_DAI_PB13_O_ENCODING                0x0C
#define FLAG11_I_DAI_PB13_O_ENCODING                0x0C
#define DAI_INT_26_I_DAI_PB13_O_ENCODING            0x0C
#define MISCB5_I_DAI_PB13_O_ENCODING                0x0C
#define FLAG12_I_DAI_PB13_O_ENCODING                0x0C
#define DAI_INT_27_I_DAI_PB13_O_ENCODING            0x0C

#define MISCA0_I_DAI_PB14_O_ENCODING                0x0D
#define FLAG13_I_DAI_PB14_O_ENCODING                0x0D
#define DAI_INT_28_I_DAI_PB14_O_ENCODING            0x0D
#define MISCA1_I_DAI_PB14_O_ENCODING                0x0D
#define FLAG14_I_DAI_PB14_O_ENCODING                0x0D
#define DAI_INT_29_I_DAI_PB14_O_ENCODING            0x0D
#define MISCA2_I_DAI_PB14_O_ENCODING                0x0D
#define FLAG15_I_DAI_PB14_O_ENCODING                0x0D
#define DAI_INT_30_I_DAI_PB14_O_ENCODING            0x0D
#define MISCA3_I_DAI_PB14_O_ENCODING                0x0D
#define DAI_INT_31_I_DAI_PB14_O_ENCODING            0x0D
#define MISCA4_I_DAI_PB14_O_ENCODING                0x0D
#define MISCA5_I_DAI_PB14_O_ENCODING                0x0D
#define INV_MISCA4_I_DAI_PB14_O_ENCODING            0x0D
#define INV_MISCA5_I_DAI_PB14_O_ENCODING            0x0D
#define MISCB0_I_DAI_PB14_O_ENCODING                0x0D
#define TIMER0_I_DAI_PB14_O_ENCODING                0x0D
#define DAI_INT_22_I_DAI_PB14_O_ENCODING            0x0D
#define MISCB1_I_DAI_PB14_O_ENCODING                0x0D
#define TIMER1_I_DAI_PB14_O_ENCODING                0x0D
#define DAI_INT_23_I_DAI_PB14_O_ENCODING            0x0D
#define MISCB2_I_DAI_PB14_O_ENCODING                0x0D
#define TIMER2_I_DAI_PB14_O_ENCODING                0x0D
#define DAI_INT_24_I_DAI_PB14_O_ENCODING            0x0D
#define MISCB3_I_DAI_PB14_O_ENCODING                0x0D
#define FLAG10_I_DAI_PB14_O_ENCODING                0x0D
#define DAI_INT_25_I_DAI_PB14_O_ENCODING            0x0D
#define MISCB4_I_DAI_PB14_O_ENCODING                0x0D
#define FLAG11_I_DAI_PB14_O_ENCODING                0x0D
#define DAI_INT_26_I_DAI_PB14_O_ENCODING            0x0D
#define MISCB5_I_DAI_PB14_O_ENCODING                0x0D
#define FLAG12_I_DAI_PB14_O_ENCODING                0x0D
#define DAI_INT_27_I_DAI_PB14_O_ENCODING            0x0D

#define MISCA0_I_DAI_PB15_O_ENCODING                0x0E
#define FLAG13_I_DAI_PB15_O_ENCODING                0x0E
#define DAI_INT_28_I_DAI_PB15_O_ENCODING            0x0E
#define MISCA1_I_DAI_PB15_O_ENCODING                0x0E
#define FLAG14_I_DAI_PB15_O_ENCODING                0x0E
#define DAI_INT_29_I_DAI_PB15_O_ENCODING            0x0E
#define MISCA2_I_DAI_PB15_O_ENCODING                0x0E
#define FLAG15_I_DAI_PB15_O_ENCODING                0x0E
#define DAI_INT_30_I_DAI_PB15_O_ENCODING            0x0E
#define MISCA3_I_DAI_PB15_O_ENCODING                0x0E
#define DAI_INT_31_I_DAI_PB15_O_ENCODING            0x0E
#define MISCA4_I_DAI_PB15_O_ENCODING                0x0E
#define MISCA5_I_DAI_PB15_O_ENCODING                0x0E
#define INV_MISCA4_I_DAI_PB15_O_ENCODING            0x0E
#define INV_MISCA5_I_DAI_PB15_O_ENCODING            0x0E
#define MISCB0_I_DAI_PB15_O_ENCODING                0x0E
#define TIMER0_I_DAI_PB15_O_ENCODING                0x0E
#define DAI_INT_22_I_DAI_PB15_O_ENCODING            0x0E
#define MISCB1_I_DAI_PB15_O_ENCODING                0x0E
#define TIMER1_I_DAI_PB15_O_ENCODING                0x0E
#define DAI_INT_23_I_DAI_PB15_O_ENCODING            0x0E
#define MISCB2_I_DAI_PB15_O_ENCODING                0x0E
#define TIMER2_I_DAI_PB15_O_ENCODING                0x0E
#define DAI_INT_24_I_DAI_PB15_O_ENCODING            0x0E
#define MISCB3_I_DAI_PB15_O_ENCODING                0x0E
#define FLAG10_I_DAI_PB15_O_ENCODING                0x0E
#define DAI_INT_25_I_DAI_PB15_O_ENCODING            0x0E
#define MISCB4_I_DAI_PB15_O_ENCODING                0x0E
#define FLAG11_I_DAI_PB15_O_ENCODING                0x0E
#define DAI_INT_26_I_DAI_PB15_O_ENCODING            0x0E
#define MISCB5_I_DAI_PB15_O_ENCODING                0x0E
#define FLAG12_I_DAI_PB15_O_ENCODING                0x0E
#define DAI_INT_27_I_DAI_PB15_O_ENCODING            0x0E

#define MISCA0_I_DAI_PB16_O_ENCODING                0x0F
#define FLAG13_I_DAI_PB16_O_ENCODING                0x0F
#define DAI_INT_28_I_DAI_PB16_O_ENCODING            0x0F
#define MISCA1_I_DAI_PB16_O_ENCODING                0x0F
#define FLAG14_I_DAI_PB16_O_ENCODING                0x0F
#define DAI_INT_29_I_DAI_PB16_O_ENCODING            0x0F
#define MISCA2_I_DAI_PB16_O_ENCODING                0x0F
#define FLAG15_I_DAI_PB16_O_ENCODING                0x0F
#define DAI_INT_30_I_DAI_PB16_O_ENCODING            0x0F
#define MISCA3_I_DAI_PB16_O_ENCODING                0x0F
#define DAI_INT_31_I_DAI_PB16_O_ENCODING            0x0F
#define MISCA4_I_DAI_PB16_O_ENCODING                0x0F
#define MISCA5_I_DAI_PB16_O_ENCODING                0x0F
#define INV_MISCA4_I_DAI_PB16_O_ENCODING            0x0F
#define INV_MISCA5_I_DAI_PB16_O_ENCODING            0x0F
#define MISCB0_I_DAI_PB16_O_ENCODING                0x0F
#define TIMER0_I_DAI_PB16_O_ENCODING                0x0F
#define DAI_INT_22_I_DAI_PB16_O_ENCODING            0x0F
#define MISCB1_I_DAI_PB16_O_ENCODING                0x0F
#define TIMER1_I_DAI_PB16_O_ENCODING                0x0F
#define DAI_INT_23_I_DAI_PB16_O_ENCODING            0x0F
#define MISCB2_I_DAI_PB16_O_ENCODING                0x0F
#define TIMER2_I_DAI_PB16_O_ENCODING                0x0F
#define DAI_INT_24_I_DAI_PB16_O_ENCODING            0x0F
#define MISCB3_I_DAI_PB16_O_ENCODING                0x0F
#define FLAG10_I_DAI_PB16_O_ENCODING                0x0F
#define DAI_INT_25_I_DAI_PB16_O_ENCODING            0x0F
#define MISCB4_I_DAI_PB16_O_ENCODING                0x0F
#define FLAG11_I_DAI_PB16_O_ENCODING                0x0F
#define DAI_INT_26_I_DAI_PB16_O_ENCODING            0x0F
#define MISCB5_I_DAI_PB16_O_ENCODING                0x0F
#define FLAG12_I_DAI_PB16_O_ENCODING                0x0F
#define DAI_INT_27_I_DAI_PB16_O_ENCODING            0x0F

#define MISCA0_I_DAI_PB17_O_ENCODING                0x10
#define FLAG13_I_DAI_PB17_O_ENCODING                0x10
#define DAI_INT_28_I_DAI_PB17_O_ENCODING            0x10
#define MISCA1_I_DAI_PB17_O_ENCODING                0x10
#define FLAG14_I_DAI_PB17_O_ENCODING                0x10
#define DAI_INT_29_I_DAI_PB17_O_ENCODING            0x10
#define MISCA2_I_DAI_PB17_O_ENCODING                0x10
#define FLAG15_I_DAI_PB17_O_ENCODING                0x10
#define DAI_INT_30_I_DAI_PB17_O_ENCODING            0x10
#define MISCA3_I_DAI_PB17_O_ENCODING                0x10
#define DAI_INT_31_I_DAI_PB17_O_ENCODING            0x10
#define MISCA4_I_DAI_PB17_O_ENCODING                0x10
#define MISCA5_I_DAI_PB17_O_ENCODING                0x10
#define INV_MISCA4_I_DAI_PB17_O_ENCODING            0x10
#define INV_MISCA5_I_DAI_PB17_O_ENCODING            0x10
#define MISCB0_I_DAI_PB17_O_ENCODING                0x10
#define TIMER0_I_DAI_PB17_O_ENCODING                0x10
#define DAI_INT_22_I_DAI_PB17_O_ENCODING            0x10
#define MISCB1_I_DAI_PB17_O_ENCODING                0x10
#define TIMER1_I_DAI_PB17_O_ENCODING                0x10
#define DAI_INT_23_I_DAI_PB17_O_ENCODING            0x10
#define MISCB2_I_DAI_PB17_O_ENCODING                0x10
#define TIMER2_I_DAI_PB17_O_ENCODING                0x10
#define DAI_INT_24_I_DAI_PB17_O_ENCODING            0x10
#define MISCB3_I_DAI_PB17_O_ENCODING                0x10
#define FLAG10_I_DAI_PB17_O_ENCODING                0x10
#define DAI_INT_25_I_DAI_PB17_O_ENCODING            0x10
#define MISCB4_I_DAI_PB17_O_ENCODING                0x10
#define FLAG11_I_DAI_PB17_O_ENCODING                0x10
#define DAI_INT_26_I_DAI_PB17_O_ENCODING            0x10
#define MISCB5_I_DAI_PB17_O_ENCODING                0x10
#define FLAG12_I_DAI_PB17_O_ENCODING                0x10
#define DAI_INT_27_I_DAI_PB17_O_ENCODING            0x10

#define MISCA0_I_DAI_PB18_O_ENCODING                0x11
#define FLAG13_I_DAI_PB18_O_ENCODING                0x11
#define DAI_INT_28_I_DAI_PB18_O_ENCODING            0x11
#define MISCA1_I_DAI_PB18_O_ENCODING                0x11
#define FLAG14_I_DAI_PB18_O_ENCODING                0x11
#define DAI_INT_29_I_DAI_PB18_O_ENCODING            0x11
#define MISCA2_I_DAI_PB18_O_ENCODING                0x11
#define FLAG15_I_DAI_PB18_O_ENCODING                0x11
#define DAI_INT_30_I_DAI_PB18_O_ENCODING            0x11
#define MISCA3_I_DAI_PB18_O_ENCODING                0x11
#define DAI_INT_31_I_DAI_PB18_O_ENCODING            0x11
#define MISCA4_I_DAI_PB18_O_ENCODING                0x11
#define MISCA5_I_DAI_PB18_O_ENCODING                0x11
#define INV_MISCA4_I_DAI_PB18_O_ENCODING            0x11
#define INV_MISCA5_I_DAI_PB18_O_ENCODING            0x11
#define MISCB0_I_DAI_PB18_O_ENCODING                0x11
#define TIMER0_I_DAI_PB18_O_ENCODING                0x11
#define DAI_INT_22_I_DAI_PB18_O_ENCODING            0x11
#define MISCB1_I_DAI_PB18_O_ENCODING                0x11
#define TIMER1_I_DAI_PB18_O_ENCODING                0x11
#define DAI_INT_23_I_DAI_PB18_O_ENCODING            0x11
#define MISCB2_I_DAI_PB18_O_ENCODING                0x11
#define TIMER2_I_DAI_PB18_O_ENCODING                0x11
#define DAI_INT_24_I_DAI_PB18_O_ENCODING            0x11
#define MISCB3_I_DAI_PB18_O_ENCODING                0x11
#define FLAG10_I_DAI_PB18_O_ENCODING                0x11
#define DAI_INT_25_I_DAI_PB18_O_ENCODING            0x11
#define MISCB4_I_DAI_PB18_O_ENCODING                0x11
#define FLAG11_I_DAI_PB18_O_ENCODING                0x11
#define DAI_INT_26_I_DAI_PB18_O_ENCODING            0x11
#define MISCB5_I_DAI_PB18_O_ENCODING                0x11
#define FLAG12_I_DAI_PB18_O_ENCODING                0x11
#define DAI_INT_27_I_DAI_PB18_O_ENCODING            0x11

#define MISCA0_I_DAI_PB19_O_ENCODING                0x12
#define FLAG13_I_DAI_PB19_O_ENCODING                0x12
#define DAI_INT_28_I_DAI_PB19_O_ENCODING            0x12
#define MISCA1_I_DAI_PB19_O_ENCODING                0x12
#define FLAG14_I_DAI_PB19_O_ENCODING                0x12
#define DAI_INT_29_I_DAI_PB19_O_ENCODING            0x12
#define MISCA2_I_DAI_PB19_O_ENCODING                0x12
#define FLAG15_I_DAI_PB19_O_ENCODING                0x12
#define DAI_INT_30_I_DAI_PB19_O_ENCODING            0x12
#define MISCA3_I_DAI_PB19_O_ENCODING                0x12
#define DAI_INT_31_I_DAI_PB19_O_ENCODING            0x12
#define MISCA4_I_DAI_PB19_O_ENCODING                0x12
#define MISCA5_I_DAI_PB19_O_ENCODING                0x12
#define INV_MISCA4_I_DAI_PB19_O_ENCODING            0x12
#define INV_MISCA5_I_DAI_PB19_O_ENCODING            0x12
#define MISCB0_I_DAI_PB19_O_ENCODING                0x12
#define TIMER0_I_DAI_PB19_O_ENCODING                0x12
#define DAI_INT_22_I_DAI_PB19_O_ENCODING            0x12
#define MISCB1_I_DAI_PB19_O_ENCODING                0x12
#define TIMER1_I_DAI_PB19_O_ENCODING                0x12
#define DAI_INT_23_I_DAI_PB19_O_ENCODING            0x12
#define MISCB2_I_DAI_PB19_O_ENCODING                0x12
#define TIMER2_I_DAI_PB19_O_ENCODING                0x12
#define DAI_INT_24_I_DAI_PB19_O_ENCODING            0x12
#define MISCB3_I_DAI_PB19_O_ENCODING                0x12
#define FLAG10_I_DAI_PB19_O_ENCODING                0x12
#define DAI_INT_25_I_DAI_PB19_O_ENCODING            0x12
#define MISCB4_I_DAI_PB19_O_ENCODING                0x12
#define FLAG11_I_DAI_PB19_O_ENCODING                0x12
#define DAI_INT_26_I_DAI_PB19_O_ENCODING            0x12
#define MISCB5_I_DAI_PB19_O_ENCODING                0x12
#define FLAG12_I_DAI_PB19_O_ENCODING                0x12
#define DAI_INT_27_I_DAI_PB19_O_ENCODING            0x12

#define MISCA0_I_DAI_PB20_O_ENCODING                0x13
#define FLAG13_I_DAI_PB20_O_ENCODING                0x13
#define DAI_INT_28_I_DAI_PB20_O_ENCODING            0x13
#define MISCA1_I_DAI_PB20_O_ENCODING                0x13
#define FLAG14_I_DAI_PB20_O_ENCODING                0x13
#define DAI_INT_29_I_DAI_PB20_O_ENCODING            0x13
#define MISCA2_I_DAI_PB20_O_ENCODING                0x13
#define FLAG15_I_DAI_PB20_O_ENCODING                0x13
#define DAI_INT_30_I_DAI_PB20_O_ENCODING            0x13
#define MISCA3_I_DAI_PB20_O_ENCODING                0x13
#define DAI_INT_31_I_DAI_PB20_O_ENCODING            0x13
#define MISCA4_I_DAI_PB20_O_ENCODING                0x13
#define MISCA5_I_DAI_PB20_O_ENCODING                0x13
#define INV_MISCA4_I_DAI_PB20_O_ENCODING            0x13
#define INV_MISCA5_I_DAI_PB20_O_ENCODING            0x13
#define MISCB0_I_DAI_PB20_O_ENCODING                0x13
#define TIMER0_I_DAI_PB20_O_ENCODING                0x13
#define DAI_INT_22_I_DAI_PB20_O_ENCODING            0x13
#define MISCB1_I_DAI_PB20_O_ENCODING                0x13
#define TIMER1_I_DAI_PB20_O_ENCODING                0x13
#define DAI_INT_23_I_DAI_PB20_O_ENCODING            0x13
#define MISCB2_I_DAI_PB20_O_ENCODING                0x13
#define TIMER2_I_DAI_PB20_O_ENCODING                0x13
#define DAI_INT_24_I_DAI_PB20_O_ENCODING            0x13
#define MISCB3_I_DAI_PB20_O_ENCODING                0x13
#define FLAG10_I_DAI_PB20_O_ENCODING                0x13
#define DAI_INT_25_I_DAI_PB20_O_ENCODING            0x13
#define MISCB4_I_DAI_PB20_O_ENCODING                0x13
#define FLAG11_I_DAI_PB20_O_ENCODING                0x13
#define DAI_INT_26_I_DAI_PB20_O_ENCODING            0x13
#define MISCB5_I_DAI_PB20_O_ENCODING                0x13
#define FLAG12_I_DAI_PB20_O_ENCODING                0x13
#define DAI_INT_27_I_DAI_PB20_O_ENCODING            0x13

#define MISCA0_I_TIMER0_O_ENCODING             0x14
#define FLAG13_I_TIMER0_O_ENCODING             0x14
#define DAI_INT_28_I_TIMER0_O_ENCODING         0x14
#define MISCA1_I_TIMER0_O_ENCODING             0x14
#define FLAG14_I_TIMER0_O_ENCODING             0x14
#define DAI_INT_29_I_TIMER0_O_ENCODING         0x14
#define MISCA2_I_TIMER0_O_ENCODING             0x14
#define FLAG15_I_TIMER0_O_ENCODING             0x14
#define DAI_INT_30_I_TIMER0_O_ENCODING         0x14
#define MISCA3_I_TIMER0_O_ENCODING             0x14
#define DAI_INT_31_I_TIMER0_O_ENCODING         0x14
#define MISCA4_I_TIMER0_O_ENCODING             0x14
#define MISCA5_I_TIMER0_O_ENCODING             0x14
#define INV_MISCA4_I_TIMER0_O_ENCODING         0x14
#define INV_MISCA5_I_TIMER0_O_ENCODING         0x14
#define MISCB0_I_TIMER0_O_ENCODING             0x14
#define TIMER0_I_TIMER0_O_ENCODING             0x14
#define DAI_INT_22_I_TIMER0_O_ENCODING         0x14
#define MISCB1_I_TIMER0_O_ENCODING             0x14
#define TIMER1_I_TIMER0_O_ENCODING             0x14
#define DAI_INT_23_I_TIMER0_O_ENCODING         0x14
#define MISCB2_I_TIMER0_O_ENCODING             0x14
#define TIMER2_I_TIMER0_O_ENCODING             0x14
#define DAI_INT_24_I_TIMER0_O_ENCODING         0x14
#define MISCB3_I_TIMER0_O_ENCODING             0x14
#define FLAG10_I_TIMER0_O_ENCODING             0x14
#define DAI_INT_25_I_TIMER0_O_ENCODING         0x14
#define MISCB4_I_TIMER0_O_ENCODING             0x14
#define FLAG11_I_TIMER0_O_ENCODING             0x14
#define DAI_INT_26_I_TIMER0_O_ENCODING         0x14
#define MISCB5_I_TIMER0_O_ENCODING             0x14
#define FLAG12_I_TIMER0_O_ENCODING             0x14
#define DAI_INT_27_I_TIMER0_O_ENCODING         0x14

#define MISCA0_I_TIMER1_O_ENCODING             0x15
#define FLAG13_I_TIMER1_O_ENCODING             0x15
#define DAI_INT_28_I_TIMER1_O_ENCODING         0x15
#define MISCA1_I_TIMER1_O_ENCODING             0x15
#define FLAG14_I_TIMER1_O_ENCODING             0x15
#define DAI_INT_29_I_TIMER1_O_ENCODING         0x15
#define MISCA2_I_TIMER1_O_ENCODING             0x15
#define FLAG15_I_TIMER1_O_ENCODING             0x15
#define DAI_INT_30_I_TIMER1_O_ENCODING         0x15
#define MISCA3_I_TIMER1_O_ENCODING             0x15
#define DAI_INT_31_I_TIMER1_O_ENCODING         0x15
#define MISCA4_I_TIMER1_O_ENCODING             0x15
#define MISCA5_I_TIMER1_O_ENCODING             0x15
#define INV_MISCA4_I_TIMER1_O_ENCODING         0x15
#define INV_MISCA5_I_TIMER1_O_ENCODING         0x15
#define MISCB0_I_TIMER1_O_ENCODING             0x15
#define TIMER0_I_TIMER1_O_ENCODING             0x15
#define DAI_INT_22_I_TIMER1_O_ENCODING         0x15
#define MISCB1_I_TIMER1_O_ENCODING             0x15
#define TIMER1_I_TIMER1_O_ENCODING             0x15
#define DAI_INT_23_I_TIMER1_O_ENCODING         0x15
#define MISCB2_I_TIMER1_O_ENCODING             0x15
#define TIMER2_I_TIMER1_O_ENCODING             0x15
#define DAI_INT_24_I_TIMER1_O_ENCODING         0x15
#define MISCB3_I_TIMER1_O_ENCODING             0x15
#define FLAG10_I_TIMER1_O_ENCODING             0x15
#define DAI_INT_25_I_TIMER1_O_ENCODING         0x15
#define MISCB4_I_TIMER1_O_ENCODING             0x15
#define FLAG11_I_TIMER1_O_ENCODING             0x15
#define DAI_INT_26_I_TIMER1_O_ENCODING         0x15
#define MISCB5_I_TIMER1_O_ENCODING             0x15
#define FLAG12_I_TIMER1_O_ENCODING             0x15
#define DAI_INT_27_I_TIMER1_O_ENCODING         0x15

#define MISCA0_I_TIMER2_O_ENCODING             0x16
#define FLAG13_I_TIMER2_O_ENCODING             0x16
#define DAI_INT_28_I_TIMER2_O_ENCODING         0x16
#define MISCA1_I_TIMER2_O_ENCODING             0x16
#define FLAG14_I_TIMER2_O_ENCODING             0x16
#define DAI_INT_29_I_TIMER2_O_ENCODING         0x16
#define MISCA2_I_TIMER2_O_ENCODING             0x16
#define FLAG15_I_TIMER2_O_ENCODING             0x16
#define DAI_INT_30_I_TIMER2_O_ENCODING         0x16
#define MISCA3_I_TIMER2_O_ENCODING             0x16
#define DAI_INT_31_I_TIMER2_O_ENCODING         0x16
#define MISCA4_I_TIMER2_O_ENCODING             0x16
#define MISCA5_I_TIMER2_O_ENCODING             0x16
#define INV_MISCA4_I_TIMER2_O_ENCODING         0x16
#define INV_MISCA5_I_TIMER2_O_ENCODING         0x16
#define MISCB0_I_TIMER2_O_ENCODING             0x16
#define TIMER0_I_TIMER2_O_ENCODING             0x16
#define DAI_INT_22_I_TIMER2_O_ENCODING         0x16
#define MISCB1_I_TIMER2_O_ENCODING             0x16
#define TIMER1_I_TIMER2_O_ENCODING             0x16
#define DAI_INT_23_I_TIMER2_O_ENCODING         0x16
#define MISCB2_I_TIMER2_O_ENCODING             0x16
#define TIMER2_I_TIMER2_O_ENCODING             0x16
#define DAI_INT_24_I_TIMER2_O_ENCODING         0x16
#define MISCB3_I_TIMER2_O_ENCODING             0x16
#define FLAG10_I_TIMER2_O_ENCODING             0x16
#define DAI_INT_25_I_TIMER2_O_ENCODING         0x16
#define MISCB4_I_TIMER2_O_ENCODING             0x16
#define FLAG11_I_TIMER2_O_ENCODING             0x16
#define DAI_INT_26_I_TIMER2_O_ENCODING         0x16
#define MISCB5_I_TIMER2_O_ENCODING             0x16
#define FLAG12_I_TIMER2_O_ENCODING             0x16
#define DAI_INT_27_I_TIMER2_O_ENCODING         0x16

#define MISCA0_I_PDAP_STRB_O_ENCODING               0x19
#define FLAG13_I_PDAP_STRB_O_ENCODING               0x19
#define DAI_INT_28_I_PDAP_STRB_O_ENCODING           0x19
#define MISCA1_I_PDAP_STRB_O_ENCODING               0x19
#define FLAG14_I_PDAP_STRB_O_ENCODING               0x19
#define DAI_INT_29_I_PDAP_STRB_O_ENCODING           0x19
#define MISCA2_I_PDAP_STRB_O_ENCODING               0x19
#define FLAG15_I_PDAP_STRB_O_ENCODING               0x19
#define DAI_INT_30_I_PDAP_STRB_O_ENCODING           0x19
#define MISCA3_I_PDAP_STRB_O_ENCODING               0x19
#define DAI_INT_31_I_PDAP_STRB_O_ENCODING           0x19
#define MISCA4_I_PDAP_STRB_O_ENCODING               0x19
#define MISCA5_I_PDAP_STRB_O_ENCODING               0x19
#define INV_MISCA4_I_PDAP_STRB_O_ENCODING           0x19
#define INV_MISCA5_I_PDAP_STRB_O_ENCODING           0x19
#define MISCB0_I_PDAP_STRB_O_ENCODING               0x19
#define TIMER0_I_PDAP_STRB_O_ENCODING               0x19
#define DAI_INT_22_I_PDAP_STRB_O_ENCODING           0x19
#define MISCB1_I_PDAP_STRB_O_ENCODING               0x19
#define TIMER1_I_PDAP_STRB_O_ENCODING               0x19
#define DAI_INT_23_I_PDAP_STRB_O_ENCODING           0x19
#define MISCB2_I_PDAP_STRB_O_ENCODING               0x19
#define TIMER2_I_PDAP_STRB_O_ENCODING               0x19
#define DAI_INT_24_I_PDAP_STRB_O_ENCODING           0x19
#define MISCB3_I_PDAP_STRB_O_ENCODING               0x19
#define FLAG10_I_PDAP_STRB_O_ENCODING               0x19
#define DAI_INT_25_I_PDAP_STRB_O_ENCODING           0x19
#define MISCB4_I_PDAP_STRB_O_ENCODING               0x19
#define FLAG11_I_PDAP_STRB_O_ENCODING               0x19
#define DAI_INT_26_I_PDAP_STRB_O_ENCODING           0x19
#define MISCB5_I_PDAP_STRB_O_ENCODING               0x19
#define FLAG12_I_PDAP_STRB_O_ENCODING               0x19
#define DAI_INT_27_I_PDAP_STRB_O_ENCODING           0x19

#define MISCA0_I_PCG_CLKA_O_ENCODING                0x1A
#define FLAG13_I_PCG_CLKA_O_ENCODING                0x1A
#define DAI_INT_28_I_PCG_CLKA_O_ENCODING            0x1A
#define MISCA1_I_PCG_CLKA_O_ENCODING                0x1A
#define FLAG14_I_PCG_CLKA_O_ENCODING                0x1A
#define DAI_INT_29_I_PCG_CLKA_O_ENCODING            0x1A
#define MISCA2_I_PCG_CLKA_O_ENCODING                0x1A
#define FLAG15_I_PCG_CLKA_O_ENCODING                0x1A
#define DAI_INT_30_I_PCG_CLKA_O_ENCODING            0x1A
#define MISCA3_I_PCG_CLKA_O_ENCODING                0x1A
#define DAI_INT_31_I_PCG_CLKA_O_ENCODING            0x1A
#define MISCA4_I_PCG_CLKA_O_ENCODING                0x1A
#define MISCA5_I_PCG_CLKA_O_ENCODING                0x1A
#define INV_MISCA4_I_PCG_CLKA_O_ENCODING            0x1A
#define INV_MISCA5_I_PCG_CLKA_O_ENCODING            0x1A
#define MISCB0_I_PCG_CLKA_O_ENCODING                0x1A
#define TIMER0_I_PCG_CLKA_O_ENCODING                0x1A
#define DAI_INT_22_I_PCG_CLKA_O_ENCODING            0x1A
#define MISCB1_I_PCG_CLKA_O_ENCODING                0x1A
#define TIMER1_I_PCG_CLKA_O_ENCODING                0x1A
#define DAI_INT_23_I_PCG_CLKA_O_ENCODING            0x1A
#define MISCB2_I_PCG_CLKA_O_ENCODING                0x1A
#define TIMER2_I_PCG_CLKA_O_ENCODING                0x1A
#define DAI_INT_24_I_PCG_CLKA_O_ENCODING            0x1A
#define MISCB3_I_PCG_CLKA_O_ENCODING                0x1A
#define FLAG10_I_PCG_CLKA_O_ENCODING                0x1A
#define DAI_INT_25_I_PCG_CLKA_O_ENCODING            0x1A
#define MISCB4_I_PCG_CLKA_O_ENCODING                0x1A
#define FLAG11_I_PCG_CLKA_O_ENCODING                0x1A
#define DAI_INT_26_I_PCG_CLKA_O_ENCODING            0x1A
#define MISCB5_I_PCG_CLKA_O_ENCODING                0x1A
#define FLAG12_I_PCG_CLKA_O_ENCODING                0x1A
#define DAI_INT_27_I_PCG_CLKA_O_ENCODING            0x1A

#define MISCA0_I_PCG_FSA_O_ENCODING                 0x1B
#define FLAG13_I_PCG_FSA_O_ENCODING                 0x1B
#define DAI_INT_28_I_PCG_FSA_O_ENCODING             0x1B
#define MISCA1_I_PCG_FSA_O_ENCODING                 0x1B
#define FLAG14_I_PCG_FSA_O_ENCODING                 0x1B
#define DAI_INT_29_I_PCG_FSA_O_ENCODING             0x1B
#define MISCA2_I_PCG_FSA_O_ENCODING                 0x1B
#define FLAG15_I_PCG_FSA_O_ENCODING                 0x1B
#define DAI_INT_30_I_PCG_FSA_O_ENCODING             0x1B
#define MISCA3_I_PCG_FSA_O_ENCODING                 0x1B
#define DAI_INT_31_I_PCG_FSA_O_ENCODING             0x1B
#define MISCA4_I_PCG_FSA_O_ENCODING                 0x1B
#define MISCA5_I_PCG_FSA_O_ENCODING                 0x1B
#define INV_MISCA4_I_PCG_FSA_O_ENCODING             0x1B
#define INV_MISCA5_I_PCG_FSA_O_ENCODING             0x1B
#define MISCB0_I_PCG_FSA_O_ENCODING                 0x1B
#define TIMER0_I_PCG_FSA_O_ENCODING                 0x1B
#define DAI_INT_22_I_PCG_FSA_O_ENCODING             0x1B
#define MISCB1_I_PCG_FSA_O_ENCODING                 0x1B
#define TIMER1_I_PCG_FSA_O_ENCODING                 0x1B
#define DAI_INT_23_I_PCG_FSA_O_ENCODING             0x1B
#define MISCB2_I_PCG_FSA_O_ENCODING                 0x1B
#define TIMER2_I_PCG_FSA_O_ENCODING                 0x1B
#define DAI_INT_24_I_PCG_FSA_O_ENCODING             0x1B
#define MISCB3_I_PCG_FSA_O_ENCODING                 0x1B
#define FLAG10_I_PCG_FSA_O_ENCODING                 0x1B
#define DAI_INT_25_I_PCG_FSA_O_ENCODING             0x1B
#define MISCB4_I_PCG_FSA_O_ENCODING                 0x1B
#define FLAG11_I_PCG_FSA_O_ENCODING                 0x1B
#define DAI_INT_26_I_PCG_FSA_O_ENCODING             0x1B
#define MISCB5_I_PCG_FSA_O_ENCODING                 0x1B
#define FLAG12_I_PCG_FSA_O_ENCODING                 0x1B
#define DAI_INT_27_I_PCG_FSA_O_ENCODING             0x1B

#define MISCA0_I_PCG_CLKB_O_ENCODING                0x1C
#define FLAG13_I_PCG_CLKB_O_ENCODING                0x1C
#define DAI_INT_28_I_PCG_CLKB_O_ENCODING            0x1C
#define MISCA1_I_PCG_CLKB_O_ENCODING                0x1C
#define FLAG14_I_PCG_CLKB_O_ENCODING                0x1C
#define DAI_INT_29_I_PCG_CLKB_O_ENCODING            0x1C
#define MISCA2_I_PCG_CLKB_O_ENCODING                0x1C
#define FLAG15_I_PCG_CLKB_O_ENCODING                0x1C
#define DAI_INT_30_I_PCG_CLKB_O_ENCODING            0x1C
#define MISCA3_I_PCG_CLKB_O_ENCODING                0x1C
#define DAI_INT_31_I_PCG_CLKB_O_ENCODING            0x1C
#define MISCA4_I_PCG_CLKB_O_ENCODING                0x1C
#define MISCA5_I_PCG_CLKB_O_ENCODING                0x1C
#define INV_MISCA4_I_PCG_CLKB_O_ENCODING            0x1C
#define INV_MISCA5_I_PCG_CLKB_O_ENCODING            0x1C
#define MISCB0_I_PCG_CLKB_O_ENCODING                0x1C
#define TIMER0_I_PCG_CLKB_O_ENCODING                0x1C
#define DAI_INT_22_I_PCG_CLKB_O_ENCODING            0x1C
#define MISCB1_I_PCG_CLKB_O_ENCODING                0x1C
#define TIMER1_I_PCG_CLKB_O_ENCODING                0x1C
#define DAI_INT_23_I_PCG_CLKB_O_ENCODING            0x1C
#define MISCB2_I_PCG_CLKB_O_ENCODING                0x1C
#define TIMER2_I_PCG_CLKB_O_ENCODING                0x1C
#define DAI_INT_24_I_PCG_CLKB_O_ENCODING            0x1C
#define MISCB3_I_PCG_CLKB_O_ENCODING                0x1C
#define FLAG10_I_PCG_CLKB_O_ENCODING                0x1C
#define DAI_INT_25_I_PCG_CLKB_O_ENCODING            0x1C
#define MISCB4_I_PCG_CLKB_O_ENCODING                0x1C
#define FLAG11_I_PCG_CLKB_O_ENCODING                0x1C
#define DAI_INT_26_I_PCG_CLKB_O_ENCODING            0x1C
#define MISCB5_I_PCG_CLKB_O_ENCODING                0x1C
#define FLAG12_I_PCG_CLKB_O_ENCODING                0x1C
#define DAI_INT_27_I_PCG_CLKB_O_ENCODING            0x1C

#define MISCA0_I_PCG_FSB_O_ENCODING                 0x1D
#define FLAG13_I_PCG_FSB_O_ENCODING                 0x1D
#define DAI_INT_28_I_PCG_FSB_O_ENCODING             0x1D
#define MISCA1_I_PCG_FSB_O_ENCODING                 0x1D
#define FLAG14_I_PCG_FSB_O_ENCODING                 0x1D
#define DAI_INT_29_I_PCG_FSB_O_ENCODING             0x1D
#define MISCA2_I_PCG_FSB_O_ENCODING                 0x1D
#define FLAG15_I_PCG_FSB_O_ENCODING                 0x1D
#define DAI_INT_30_I_PCG_FSB_O_ENCODING             0x1D
#define MISCA3_I_PCG_FSB_O_ENCODING                 0x1D
#define DAI_INT_31_I_PCG_FSB_O_ENCODING             0x1D
#define MISCA4_I_PCG_FSB_O_ENCODING                 0x1D
#define MISCA5_I_PCG_FSB_O_ENCODING                 0x1D
#define INV_MISCA4_I_PCG_FSB_O_ENCODING             0x1D
#define INV_MISCA5_I_PCG_FSB_O_ENCODING             0x1D
#define MISCB0_I_PCG_FSB_O_ENCODING                 0x1D
#define TIMER0_I_PCG_FSB_O_ENCODING                 0x1D
#define DAI_INT_22_I_PCG_FSB_O_ENCODING             0x1D
#define MISCB1_I_PCG_FSB_O_ENCODING                 0x1D
#define TIMER1_I_PCG_FSB_O_ENCODING                 0x1D
#define DAI_INT_23_I_PCG_FSB_O_ENCODING             0x1D
#define MISCB2_I_PCG_FSB_O_ENCODING                 0x1D
#define TIMER2_I_PCG_FSB_O_ENCODING                 0x1D
#define DAI_INT_24_I_PCG_FSB_O_ENCODING             0x1D
#define MISCB3_I_PCG_FSB_O_ENCODING                 0x1D
#define FLAG10_I_PCG_FSB_O_ENCODING                 0x1D
#define DAI_INT_25_I_PCG_FSB_O_ENCODING             0x1D
#define MISCB4_I_PCG_FSB_O_ENCODING                 0x1D
#define FLAG11_I_PCG_FSB_O_ENCODING                 0x1D
#define DAI_INT_26_I_PCG_FSB_O_ENCODING             0x1D
#define MISCB5_I_PCG_FSB_O_ENCODING                 0x1D
#define FLAG12_I_PCG_FSB_O_ENCODING                 0x1D
#define DAI_INT_27_I_PCG_FSB_O_ENCODING             0x1D

#define MISCA0_I_LOW_O_ENCODING                     0x1E
#define FLAG13_I_LOW_O_ENCODING                     0x1E
#define DAI_INT_28_I_LOW_O_ENCODING                 0x1E
#define MISCA1_I_LOW_O_ENCODING                     0x1E
#define FLAG14_I_LOW_O_ENCODING                     0x1E
#define DAI_INT_29_I_LOW_O_ENCODING                 0x1E
#define MISCA2_I_LOW_O_ENCODING                     0x1E
#define FLAG15_I_LOW_O_ENCODING                     0x1E
#define DAI_INT_30_I_LOW_O_ENCODING                 0x1E
#define MISCA3_I_LOW_O_ENCODING                     0x1E
#define DAI_INT_31_I_LOW_O_ENCODING                 0x1E
#define MISCA4_I_LOW_O_ENCODING                     0x1E
#define MISCA5_I_LOW_O_ENCODING                     0x1E
#define INV_MISCA4_I_LOW_O_ENCODING                 0x1E
#define INV_MISCA5_I_LOW_O_ENCODING                 0x1E
#define MISCB0_I_LOW_O_ENCODING                     0x1E
#define TIMER0_I_LOW_O_ENCODING                     0x1E
#define DAI_INT_22_I_LOW_O_ENCODING                 0x1E
#define MISCB1_I_LOW_O_ENCODING                     0x1E
#define TIMER1_I_LOW_O_ENCODING                     0x1E
#define DAI_INT_23_I_LOW_O_ENCODING                 0x1E
#define MISCB2_I_LOW_O_ENCODING                     0x1E
#define TIMER2_I_LOW_O_ENCODING                     0x1E
#define DAI_INT_24_I_LOW_O_ENCODING                 0x1E
#define MISCB3_I_LOW_O_ENCODING                     0x1E
#define FLAG10_I_LOW_O_ENCODING                     0x1E
#define DAI_INT_25_I_LOW_O_ENCODING                 0x1E
#define MISCB4_I_LOW_O_ENCODING                     0x1E
#define FLAG11_I_LOW_O_ENCODING                     0x1E
#define DAI_INT_26_I_LOW_O_ENCODING                 0x1E
#define MISCB5_I_LOW_O_ENCODING                     0x1E
#define FLAG12_I_LOW_O_ENCODING                     0x1E
#define DAI_INT_27_I_LOW_O_ENCODING                 0x1E

#define MISCA0_I_HIGH_O_ENCODING                    0x1F
#define FLAG13_I_HIGH_O_ENCODING                    0x1F
#define DAI_INT_28_I_HIGH_O_ENCODING                0x1F
#define MISCA1_I_HIGH_O_ENCODING                    0x1F
#define FLAG14_I_HIGH_O_ENCODING                    0x1F
#define DAI_INT_29_I_HIGH_O_ENCODING                0x1F
#define MISCA2_I_HIGH_O_ENCODING                    0x1F
#define FLAG15_I_HIGH_O_ENCODING                    0x1F
#define DAI_INT_30_I_HIGH_O_ENCODING                0x1F
#define MISCA3_I_HIGH_O_ENCODING                    0x1F
#define DAI_INT_31_I_HIGH_O_ENCODING                0x1F
#define MISCA4_I_HIGH_O_ENCODING                    0x1F
#define MISCA5_I_HIGH_O_ENCODING                    0x1F
#define INV_MISCA4_I_HIGH_O_ENCODING                0x1F
#define INV_MISCA5_I_HIGH_O_ENCODING                0x1F
#define MISCB0_I_HIGH_O_ENCODING                    0x1F
#define TIMER0_I_HIGH_O_ENCODING                    0x1F
#define DAI_INT_22_I_HIGH_O_ENCODING                0x1F
#define MISCB1_I_HIGH_O_ENCODING                    0x1F
#define TIMER1_I_HIGH_O_ENCODING                    0x1F
#define DAI_INT_23_I_HIGH_O_ENCODING                0x1F
#define MISCB2_I_HIGH_O_ENCODING                    0x1F
#define TIMER2_I_HIGH_O_ENCODING                    0x1F
#define DAI_INT_24_I_HIGH_O_ENCODING                0x1F
#define MISCB3_I_HIGH_O_ENCODING                    0x1F
#define FLAG10_I_HIGH_O_ENCODING                    0x1F
#define DAI_INT_25_I_HIGH_O_ENCODING                0x1F
#define MISCB4_I_HIGH_O_ENCODING                    0x1F
#define FLAG11_I_HIGH_O_ENCODING                    0x1F
#define DAI_INT_26_I_HIGH_O_ENCODING                0x1F
#define MISCB5_I_HIGH_O_ENCODING                    0x1F
#define FLAG12_I_HIGH_O_ENCODING                    0x1F
#define DAI_INT_27_I_HIGH_O_ENCODING                0x1F

#define MISCA0_I_LOW_ENCODING                  0x1E
#define FLAG13_I_LOW_ENCODING                  0x1E
#define DAI_INT_28_I_LOW_ENCODING              0x1E
#define MISCA1_I_LOW_ENCODING                  0x1E
#define FLAG14_I_LOW_ENCODING                  0x1E
#define DAI_INT_29_I_LOW_ENCODING              0x1E
#define MISCA2_I_LOW_ENCODING                  0x1E
#define FLAG15_I_LOW_ENCODING                  0x1E
#define DAI_INT_30_I_LOW_ENCODING              0x1E
#define MISCA3_I_LOW_ENCODING                  0x1E
#define DAI_INT_31_I_LOW_ENCODING              0x1E
#define MISCA4_I_LOW_ENCODING                  0x1E
#define MISCA5_I_LOW_ENCODING                  0x1E
#define INV_MISCA4_I_LOW_ENCODING              0x1E
#define INV_MISCA5_I_LOW_ENCODING              0x1E
#define MISCB0_I_LOW_ENCODING                  0x1E
#define TIMER0_I_LOW_ENCODING                  0x1E
#define DAI_INT_22_I_LOW_ENCODING              0x1E
#define MISCB1_I_LOW_ENCODING                  0x1E
#define TIMER1_I_LOW_ENCODING                  0x1E
#define DAI_INT_23_I_LOW_ENCODING              0x1E
#define MISCB2_I_LOW_ENCODING                  0x1E
#define TIMER2_I_LOW_ENCODING                  0x1E
#define DAI_INT_24_I_LOW_ENCODING              0x1E
#define MISCB3_I_LOW_ENCODING                  0x1E
#define FLAG10_I_LOW_ENCODING                  0x1E
#define DAI_INT_25_I_LOW_ENCODING              0x1E
#define MISCB4_I_LOW_ENCODING                  0x1E
#define FLAG11_I_LOW_ENCODING                  0x1E
#define DAI_INT_26_I_LOW_ENCODING              0x1E
#define MISCB5_I_LOW_ENCODING                  0x1E
#define FLAG12_I_LOW_ENCODING                  0x1E
#define DAI_INT_27_I_LOW_ENCODING              0x1E

#define MISCA0_I_HIGH_ENCODING                 0x1F
#define FLAG13_I_HIGH_ENCODING                 0x1F
#define DAI_INT_28_I_HIGH_ENCODING             0x1F
#define MISCA1_I_HIGH_ENCODING                 0x1F
#define FLAG14_I_HIGH_ENCODING                 0x1F
#define DAI_INT_29_I_HIGH_ENCODING             0x1F
#define MISCA2_I_HIGH_ENCODING                 0x1F
#define FLAG15_I_HIGH_ENCODING                 0x1F
#define DAI_INT_30_I_HIGH_ENCODING             0x1F
#define MISCA3_I_HIGH_ENCODING                 0x1F
#define DAI_INT_31_I_HIGH_ENCODING             0x1F
#define MISCA4_I_HIGH_ENCODING                 0x1F
#define MISCA5_I_HIGH_ENCODING                 0x1F
#define INV_MISCA4_I_HIGH_ENCODING             0x1F
#define INV_MISCA5_I_HIGH_ENCODING             0x1F
#define MISCB0_I_HIGH_ENCODING                 0x1F
#define TIMER0_I_HIGH_ENCODING                 0x1F
#define DAI_INT_22_I_HIGH_ENCODING             0x1F
#define MISCB1_I_HIGH_ENCODING                 0x1F
#define TIMER1_I_HIGH_ENCODING                 0x1F
#define DAI_INT_23_I_HIGH_ENCODING             0x1F
#define MISCB2_I_HIGH_ENCODING                 0x1F
#define TIMER2_I_HIGH_ENCODING                 0x1F
#define DAI_INT_24_I_HIGH_ENCODING             0x1F
#define MISCB3_I_HIGH_ENCODING                 0x1F
#define FLAG10_I_HIGH_ENCODING                 0x1F
#define DAI_INT_25_I_HIGH_ENCODING             0x1F
#define MISCB4_I_HIGH_ENCODING                 0x1F
#define FLAG11_I_HIGH_ENCODING                 0x1F
#define DAI_INT_26_I_HIGH_ENCODING             0x1F
#define MISCB5_I_HIGH_ENCODING                 0x1F
#define FLAG12_I_HIGH_ENCODING                 0x1F
#define DAI_INT_27_I_HIGH_ENCODING             0x1F

#define MISCA4_INVERT_LOW_ENCODING                  0x00
#define MISCA5_INVERT_LOW_ENCODING                  0x00

#define MISCA4_INVERT_ZERO_ENCODING                 0x00
#define MISCA5_INVERT_ZERO_ENCODING                 0x00

#define INV_MISCA4_LOW_ENCODING                     0x00
#define INV_MISCA5_LOW_ENCODING                     0x00

#define INV_MISCA4_ZERO_ENCODING                    0x00
#define INV_MISCA5_ZERO_ENCODING                    0x00

#define MISCA4_INVERT_HIGH_ENCODING                 0x01
#define MISCA5_INVERT_HIGH_ENCODING                 0x01

#define MISCA4_INVERT_ONE_ENCODING                  0x01
#define MISCA5_INVERT_ONE_ENCODING                  0x01

#define INV_MISCA4_HIGH_ENCODING                    0x01
#define INV_MISCA5_HIGH_ENCODING                    0x01

#define INV_MISCA4_ONE_ENCODING                     0x01
#define INV_MISCA5_ONE_ENCODING                     0x01



//--------------------------------------------------------
//  Group E: Register associations
//--------------------------------------------------------

#define MISCA0_I_DAI_PB01_O_REG             0x2470       /* SRU_EXT_MISCA */
#define FLAG13_I_DAI_PB01_O_REG             0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_28_I_DAI_PB01_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCA1_I_DAI_PB01_O_REG             0x2470       /* SRU_EXT_MISCA */
#define FLAG14_I_DAI_PB01_O_REG             0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_29_I_DAI_PB01_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCA2_I_DAI_PB01_O_REG             0x2470       /* SRU_EXT_MISCA */
#define FLAG15_I_DAI_PB01_O_REG             0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_30_I_DAI_PB01_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCA3_I_DAI_PB01_O_REG             0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_31_I_DAI_PB01_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCA4_I_DAI_PB01_O_REG             0x2470       /* SRU_EXT_MISCA */
#define MISCA5_I_DAI_PB01_O_REG             0x2470       /* SRU_EXT_MISCA */
#define INV_MISCA4_I_DAI_PB01_O_REG         0x2470       /* SRU_EXT_MISCA */
#define INV_MISCA5_I_DAI_PB01_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCB0_I_DAI_PB01_O_REG             0x2471       /* SRU_EXT_MISCB */
#define TIMER0_I_DAI_PB01_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_22_I_DAI_PB01_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB1_I_DAI_PB01_O_REG             0x2471       /* SRU_EXT_MISCB */
#define TIMER1_I_DAI_PB01_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_23_I_DAI_PB01_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB2_I_DAI_PB01_O_REG             0x2471       /* SRU_EXT_MISCB */
#define TIMER2_I_DAI_PB01_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_24_I_DAI_PB01_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB3_I_DAI_PB01_O_REG             0x2471       /* SRU_EXT_MISCB */
#define FLAG10_I_DAI_PB01_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_25_I_DAI_PB01_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB4_I_DAI_PB01_O_REG             0x2471       /* SRU_EXT_MISCB */
#define FLAG11_I_DAI_PB01_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_26_I_DAI_PB01_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB5_I_DAI_PB01_O_REG             0x2471       /* SRU_EXT_MISCB */
#define FLAG12_I_DAI_PB01_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_27_I_DAI_PB01_O_REG         0x2471       /* SRU_EXT_MISCB */

#define MISCA0_I_DAI_PB02_O_REG             0x2470       /* SRU_EXT_MISCA */
#define FLAG13_I_DAI_PB02_O_REG             0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_28_I_DAI_PB02_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCA1_I_DAI_PB02_O_REG             0x2470       /* SRU_EXT_MISCA */
#define FLAG14_I_DAI_PB02_O_REG             0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_29_I_DAI_PB02_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCA2_I_DAI_PB02_O_REG             0x2470       /* SRU_EXT_MISCA */
#define FLAG15_I_DAI_PB02_O_REG             0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_30_I_DAI_PB02_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCA3_I_DAI_PB02_O_REG             0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_31_I_DAI_PB02_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCA4_I_DAI_PB02_O_REG             0x2470       /* SRU_EXT_MISCA */
#define MISCA5_I_DAI_PB02_O_REG             0x2470       /* SRU_EXT_MISCA */
#define INV_MISCA4_I_DAI_PB02_O_REG         0x2470       /* SRU_EXT_MISCA */
#define INV_MISCA5_I_DAI_PB02_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCB0_I_DAI_PB02_O_REG             0x2471       /* SRU_EXT_MISCB */
#define TIMER0_I_DAI_PB02_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_22_I_DAI_PB02_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB1_I_DAI_PB02_O_REG             0x2471       /* SRU_EXT_MISCB */
#define TIMER1_I_DAI_PB02_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_23_I_DAI_PB02_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB2_I_DAI_PB02_O_REG             0x2471       /* SRU_EXT_MISCB */
#define TIMER2_I_DAI_PB02_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_24_I_DAI_PB02_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB3_I_DAI_PB02_O_REG             0x2471       /* SRU_EXT_MISCB */
#define FLAG10_I_DAI_PB02_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_25_I_DAI_PB02_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB4_I_DAI_PB02_O_REG             0x2471       /* SRU_EXT_MISCB */
#define FLAG11_I_DAI_PB02_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_26_I_DAI_PB02_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB5_I_DAI_PB02_O_REG             0x2471       /* SRU_EXT_MISCB */
#define FLAG12_I_DAI_PB02_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_27_I_DAI_PB02_O_REG         0x2471       /* SRU_EXT_MISCB */

#define MISCA0_I_DAI_PB03_O_REG             0x2470       /* SRU_EXT_MISCA */
#define FLAG13_I_DAI_PB03_O_REG             0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_28_I_DAI_PB03_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCA1_I_DAI_PB03_O_REG             0x2470       /* SRU_EXT_MISCA */
#define FLAG14_I_DAI_PB03_O_REG             0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_29_I_DAI_PB03_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCA2_I_DAI_PB03_O_REG             0x2470       /* SRU_EXT_MISCA */
#define FLAG15_I_DAI_PB03_O_REG             0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_30_I_DAI_PB03_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCA3_I_DAI_PB03_O_REG             0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_31_I_DAI_PB03_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCA4_I_DAI_PB03_O_REG             0x2470       /* SRU_EXT_MISCA */
#define MISCA5_I_DAI_PB03_O_REG             0x2470       /* SRU_EXT_MISCA */
#define INV_MISCA4_I_DAI_PB03_O_REG         0x2470       /* SRU_EXT_MISCA */
#define INV_MISCA5_I_DAI_PB03_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCB0_I_DAI_PB03_O_REG             0x2471       /* SRU_EXT_MISCB */
#define TIMER0_I_DAI_PB03_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_22_I_DAI_PB03_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB1_I_DAI_PB03_O_REG             0x2471       /* SRU_EXT_MISCB */
#define TIMER1_I_DAI_PB03_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_23_I_DAI_PB03_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB2_I_DAI_PB03_O_REG             0x2471       /* SRU_EXT_MISCB */
#define TIMER2_I_DAI_PB03_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_24_I_DAI_PB03_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB3_I_DAI_PB03_O_REG             0x2471       /* SRU_EXT_MISCB */
#define FLAG10_I_DAI_PB03_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_25_I_DAI_PB03_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB4_I_DAI_PB03_O_REG             0x2471       /* SRU_EXT_MISCB */
#define FLAG11_I_DAI_PB03_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_26_I_DAI_PB03_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB5_I_DAI_PB03_O_REG             0x2471       /* SRU_EXT_MISCB */
#define FLAG12_I_DAI_PB03_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_27_I_DAI_PB03_O_REG         0x2471       /* SRU_EXT_MISCB */

#define MISCA0_I_DAI_PB04_O_REG             0x2470       /* SRU_EXT_MISCA */
#define FLAG13_I_DAI_PB04_O_REG             0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_28_I_DAI_PB04_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCA1_I_DAI_PB04_O_REG             0x2470       /* SRU_EXT_MISCA */
#define FLAG14_I_DAI_PB04_O_REG             0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_29_I_DAI_PB04_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCA2_I_DAI_PB04_O_REG             0x2470       /* SRU_EXT_MISCA */
#define FLAG15_I_DAI_PB04_O_REG             0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_30_I_DAI_PB04_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCA3_I_DAI_PB04_O_REG             0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_31_I_DAI_PB04_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCA4_I_DAI_PB04_O_REG             0x2470       /* SRU_EXT_MISCA */
#define MISCA5_I_DAI_PB04_O_REG             0x2470       /* SRU_EXT_MISCA */
#define INV_MISCA4_I_DAI_PB04_O_REG         0x2470       /* SRU_EXT_MISCA */
#define INV_MISCA5_I_DAI_PB04_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCB0_I_DAI_PB04_O_REG             0x2471       /* SRU_EXT_MISCB */
#define TIMER0_I_DAI_PB04_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_22_I_DAI_PB04_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB1_I_DAI_PB04_O_REG             0x2471       /* SRU_EXT_MISCB */
#define TIMER1_I_DAI_PB04_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_23_I_DAI_PB04_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB2_I_DAI_PB04_O_REG             0x2471       /* SRU_EXT_MISCB */
#define TIMER2_I_DAI_PB04_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_24_I_DAI_PB04_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB3_I_DAI_PB04_O_REG             0x2471       /* SRU_EXT_MISCB */
#define FLAG10_I_DAI_PB04_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_25_I_DAI_PB04_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB4_I_DAI_PB04_O_REG             0x2471       /* SRU_EXT_MISCB */
#define FLAG11_I_DAI_PB04_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_26_I_DAI_PB04_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB5_I_DAI_PB04_O_REG             0x2471       /* SRU_EXT_MISCB */
#define FLAG12_I_DAI_PB04_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_27_I_DAI_PB04_O_REG         0x2471       /* SRU_EXT_MISCB */

#define MISCA0_I_DAI_PB05_O_REG             0x2470       /* SRU_EXT_MISCA */
#define FLAG13_I_DAI_PB05_O_REG             0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_28_I_DAI_PB05_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCA1_I_DAI_PB05_O_REG             0x2470       /* SRU_EXT_MISCA */
#define FLAG14_I_DAI_PB05_O_REG             0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_29_I_DAI_PB05_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCA2_I_DAI_PB05_O_REG             0x2470       /* SRU_EXT_MISCA */
#define FLAG15_I_DAI_PB05_O_REG             0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_30_I_DAI_PB05_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCA3_I_DAI_PB05_O_REG             0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_31_I_DAI_PB05_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCA4_I_DAI_PB05_O_REG             0x2470       /* SRU_EXT_MISCA */
#define MISCA5_I_DAI_PB05_O_REG             0x2470       /* SRU_EXT_MISCA */
#define INV_MISCA4_I_DAI_PB05_O_REG         0x2470       /* SRU_EXT_MISCA */
#define INV_MISCA5_I_DAI_PB05_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCB0_I_DAI_PB05_O_REG             0x2471       /* SRU_EXT_MISCB */
#define TIMER0_I_DAI_PB05_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_22_I_DAI_PB05_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB1_I_DAI_PB05_O_REG             0x2471       /* SRU_EXT_MISCB */
#define TIMER1_I_DAI_PB05_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_23_I_DAI_PB05_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB2_I_DAI_PB05_O_REG             0x2471       /* SRU_EXT_MISCB */
#define TIMER2_I_DAI_PB05_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_24_I_DAI_PB05_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB3_I_DAI_PB05_O_REG             0x2471       /* SRU_EXT_MISCB */
#define FLAG10_I_DAI_PB05_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_25_I_DAI_PB05_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB4_I_DAI_PB05_O_REG             0x2471       /* SRU_EXT_MISCB */
#define FLAG11_I_DAI_PB05_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_26_I_DAI_PB05_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB5_I_DAI_PB05_O_REG             0x2471       /* SRU_EXT_MISCB */
#define FLAG12_I_DAI_PB05_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_27_I_DAI_PB05_O_REG         0x2471       /* SRU_EXT_MISCB */

#define MISCA0_I_DAI_PB06_O_REG             0x2470       /* SRU_EXT_MISCA */
#define FLAG13_I_DAI_PB06_O_REG             0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_28_I_DAI_PB06_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCA1_I_DAI_PB06_O_REG             0x2470       /* SRU_EXT_MISCA */
#define FLAG14_I_DAI_PB06_O_REG             0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_29_I_DAI_PB06_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCA2_I_DAI_PB06_O_REG             0x2470       /* SRU_EXT_MISCA */
#define FLAG15_I_DAI_PB06_O_REG             0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_30_I_DAI_PB06_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCA3_I_DAI_PB06_O_REG             0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_31_I_DAI_PB06_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCA4_I_DAI_PB06_O_REG             0x2470       /* SRU_EXT_MISCA */
#define MISCA5_I_DAI_PB06_O_REG             0x2470       /* SRU_EXT_MISCA */
#define INV_MISCA4_I_DAI_PB06_O_REG         0x2470       /* SRU_EXT_MISCA */
#define INV_MISCA5_I_DAI_PB06_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCB0_I_DAI_PB06_O_REG             0x2471       /* SRU_EXT_MISCB */
#define TIMER0_I_DAI_PB06_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_22_I_DAI_PB06_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB1_I_DAI_PB06_O_REG             0x2471       /* SRU_EXT_MISCB */
#define TIMER1_I_DAI_PB06_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_23_I_DAI_PB06_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB2_I_DAI_PB06_O_REG             0x2471       /* SRU_EXT_MISCB */
#define TIMER2_I_DAI_PB06_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_24_I_DAI_PB06_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB3_I_DAI_PB06_O_REG             0x2471       /* SRU_EXT_MISCB */
#define FLAG10_I_DAI_PB06_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_25_I_DAI_PB06_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB4_I_DAI_PB06_O_REG             0x2471       /* SRU_EXT_MISCB */
#define FLAG11_I_DAI_PB06_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_26_I_DAI_PB06_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB5_I_DAI_PB06_O_REG             0x2471       /* SRU_EXT_MISCB */
#define FLAG12_I_DAI_PB06_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_27_I_DAI_PB06_O_REG         0x2471       /* SRU_EXT_MISCB */

#define MISCA0_I_DAI_PB07_O_REG             0x2470       /* SRU_EXT_MISCA */
#define FLAG13_I_DAI_PB07_O_REG             0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_28_I_DAI_PB07_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCA1_I_DAI_PB07_O_REG             0x2470       /* SRU_EXT_MISCA */
#define FLAG14_I_DAI_PB07_O_REG             0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_29_I_DAI_PB07_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCA2_I_DAI_PB07_O_REG             0x2470       /* SRU_EXT_MISCA */
#define FLAG15_I_DAI_PB07_O_REG             0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_30_I_DAI_PB07_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCA3_I_DAI_PB07_O_REG             0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_31_I_DAI_PB07_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCA4_I_DAI_PB07_O_REG             0x2470       /* SRU_EXT_MISCA */
#define MISCA5_I_DAI_PB07_O_REG             0x2470       /* SRU_EXT_MISCA */
#define INV_MISCA4_I_DAI_PB07_O_REG         0x2470       /* SRU_EXT_MISCA */
#define INV_MISCA5_I_DAI_PB07_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCB0_I_DAI_PB07_O_REG             0x2471       /* SRU_EXT_MISCB */
#define TIMER0_I_DAI_PB07_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_22_I_DAI_PB07_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB1_I_DAI_PB07_O_REG             0x2471       /* SRU_EXT_MISCB */
#define TIMER1_I_DAI_PB07_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_23_I_DAI_PB07_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB2_I_DAI_PB07_O_REG             0x2471       /* SRU_EXT_MISCB */
#define TIMER2_I_DAI_PB07_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_24_I_DAI_PB07_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB3_I_DAI_PB07_O_REG             0x2471       /* SRU_EXT_MISCB */
#define FLAG10_I_DAI_PB07_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_25_I_DAI_PB07_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB4_I_DAI_PB07_O_REG             0x2471       /* SRU_EXT_MISCB */
#define FLAG11_I_DAI_PB07_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_26_I_DAI_PB07_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB5_I_DAI_PB07_O_REG             0x2471       /* SRU_EXT_MISCB */
#define FLAG12_I_DAI_PB07_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_27_I_DAI_PB07_O_REG         0x2471       /* SRU_EXT_MISCB */

#define MISCA0_I_DAI_PB08_O_REG             0x2470       /* SRU_EXT_MISCA */
#define FLAG13_I_DAI_PB08_O_REG             0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_28_I_DAI_PB08_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCA1_I_DAI_PB08_O_REG             0x2470       /* SRU_EXT_MISCA */
#define FLAG14_I_DAI_PB08_O_REG             0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_29_I_DAI_PB08_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCA2_I_DAI_PB08_O_REG             0x2470       /* SRU_EXT_MISCA */
#define FLAG15_I_DAI_PB08_O_REG             0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_30_I_DAI_PB08_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCA3_I_DAI_PB08_O_REG             0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_31_I_DAI_PB08_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCA4_I_DAI_PB08_O_REG             0x2470       /* SRU_EXT_MISCA */
#define MISCA5_I_DAI_PB08_O_REG             0x2470       /* SRU_EXT_MISCA */
#define INV_MISCA4_I_DAI_PB08_O_REG         0x2470       /* SRU_EXT_MISCA */
#define INV_MISCA5_I_DAI_PB08_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCB0_I_DAI_PB08_O_REG             0x2471       /* SRU_EXT_MISCB */
#define TIMER0_I_DAI_PB08_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_22_I_DAI_PB08_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB1_I_DAI_PB08_O_REG             0x2471       /* SRU_EXT_MISCB */
#define TIMER1_I_DAI_PB08_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_23_I_DAI_PB08_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB2_I_DAI_PB08_O_REG             0x2471       /* SRU_EXT_MISCB */
#define TIMER2_I_DAI_PB08_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_24_I_DAI_PB08_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB3_I_DAI_PB08_O_REG             0x2471       /* SRU_EXT_MISCB */
#define FLAG10_I_DAI_PB08_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_25_I_DAI_PB08_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB4_I_DAI_PB08_O_REG             0x2471       /* SRU_EXT_MISCB */
#define FLAG11_I_DAI_PB08_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_26_I_DAI_PB08_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB5_I_DAI_PB08_O_REG             0x2471       /* SRU_EXT_MISCB */
#define FLAG12_I_DAI_PB08_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_27_I_DAI_PB08_O_REG         0x2471       /* SRU_EXT_MISCB */

#define MISCA0_I_DAI_PB09_O_REG             0x2470       /* SRU_EXT_MISCA */
#define FLAG13_I_DAI_PB09_O_REG             0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_28_I_DAI_PB09_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCA1_I_DAI_PB09_O_REG             0x2470       /* SRU_EXT_MISCA */
#define FLAG14_I_DAI_PB09_O_REG             0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_29_I_DAI_PB09_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCA2_I_DAI_PB09_O_REG             0x2470       /* SRU_EXT_MISCA */
#define FLAG15_I_DAI_PB09_O_REG             0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_30_I_DAI_PB09_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCA3_I_DAI_PB09_O_REG             0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_31_I_DAI_PB09_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCA4_I_DAI_PB09_O_REG             0x2470       /* SRU_EXT_MISCA */
#define MISCA5_I_DAI_PB09_O_REG             0x2470       /* SRU_EXT_MISCA */
#define INV_MISCA4_I_DAI_PB09_O_REG         0x2470       /* SRU_EXT_MISCA */
#define INV_MISCA5_I_DAI_PB09_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCB0_I_DAI_PB09_O_REG             0x2471       /* SRU_EXT_MISCB */
#define TIMER0_I_DAI_PB09_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_22_I_DAI_PB09_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB1_I_DAI_PB09_O_REG             0x2471       /* SRU_EXT_MISCB */
#define TIMER1_I_DAI_PB09_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_23_I_DAI_PB09_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB2_I_DAI_PB09_O_REG             0x2471       /* SRU_EXT_MISCB */
#define TIMER2_I_DAI_PB09_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_24_I_DAI_PB09_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB3_I_DAI_PB09_O_REG             0x2471       /* SRU_EXT_MISCB */
#define FLAG10_I_DAI_PB09_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_25_I_DAI_PB09_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB4_I_DAI_PB09_O_REG             0x2471       /* SRU_EXT_MISCB */
#define FLAG11_I_DAI_PB09_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_26_I_DAI_PB09_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB5_I_DAI_PB09_O_REG             0x2471       /* SRU_EXT_MISCB */
#define FLAG12_I_DAI_PB09_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_27_I_DAI_PB09_O_REG         0x2471       /* SRU_EXT_MISCB */

#define MISCA0_I_DAI_PB10_O_REG             0x2470       /* SRU_EXT_MISCA */
#define FLAG13_I_DAI_PB10_O_REG             0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_28_I_DAI_PB10_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCA1_I_DAI_PB10_O_REG             0x2470       /* SRU_EXT_MISCA */
#define FLAG14_I_DAI_PB10_O_REG             0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_29_I_DAI_PB10_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCA2_I_DAI_PB10_O_REG             0x2470       /* SRU_EXT_MISCA */
#define FLAG15_I_DAI_PB10_O_REG             0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_30_I_DAI_PB10_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCA3_I_DAI_PB10_O_REG             0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_31_I_DAI_PB10_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCA4_I_DAI_PB10_O_REG             0x2470       /* SRU_EXT_MISCA */
#define MISCA5_I_DAI_PB10_O_REG             0x2470       /* SRU_EXT_MISCA */
#define INV_MISCA4_I_DAI_PB10_O_REG         0x2470       /* SRU_EXT_MISCA */
#define INV_MISCA5_I_DAI_PB10_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCB0_I_DAI_PB10_O_REG             0x2471       /* SRU_EXT_MISCB */
#define TIMER0_I_DAI_PB10_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_22_I_DAI_PB10_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB1_I_DAI_PB10_O_REG             0x2471       /* SRU_EXT_MISCB */
#define TIMER1_I_DAI_PB10_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_23_I_DAI_PB10_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB2_I_DAI_PB10_O_REG             0x2471       /* SRU_EXT_MISCB */
#define TIMER2_I_DAI_PB10_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_24_I_DAI_PB10_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB3_I_DAI_PB10_O_REG             0x2471       /* SRU_EXT_MISCB */
#define FLAG10_I_DAI_PB10_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_25_I_DAI_PB10_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB4_I_DAI_PB10_O_REG             0x2471       /* SRU_EXT_MISCB */
#define FLAG11_I_DAI_PB10_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_26_I_DAI_PB10_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB5_I_DAI_PB10_O_REG             0x2471       /* SRU_EXT_MISCB */
#define FLAG12_I_DAI_PB10_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_27_I_DAI_PB10_O_REG         0x2471       /* SRU_EXT_MISCB */

#define MISCA0_I_DAI_PB11_O_REG             0x2470       /* SRU_EXT_MISCA */
#define FLAG13_I_DAI_PB11_O_REG             0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_28_I_DAI_PB11_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCA1_I_DAI_PB11_O_REG             0x2470       /* SRU_EXT_MISCA */
#define FLAG14_I_DAI_PB11_O_REG             0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_29_I_DAI_PB11_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCA2_I_DAI_PB11_O_REG             0x2470       /* SRU_EXT_MISCA */
#define FLAG15_I_DAI_PB11_O_REG             0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_30_I_DAI_PB11_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCA3_I_DAI_PB11_O_REG             0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_31_I_DAI_PB11_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCA4_I_DAI_PB11_O_REG             0x2470       /* SRU_EXT_MISCA */
#define MISCA5_I_DAI_PB11_O_REG             0x2470       /* SRU_EXT_MISCA */
#define INV_MISCA4_I_DAI_PB11_O_REG         0x2470       /* SRU_EXT_MISCA */
#define INV_MISCA5_I_DAI_PB11_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCB0_I_DAI_PB11_O_REG             0x2471       /* SRU_EXT_MISCB */
#define TIMER0_I_DAI_PB11_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_22_I_DAI_PB11_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB1_I_DAI_PB11_O_REG             0x2471       /* SRU_EXT_MISCB */
#define TIMER1_I_DAI_PB11_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_23_I_DAI_PB11_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB2_I_DAI_PB11_O_REG             0x2471       /* SRU_EXT_MISCB */
#define TIMER2_I_DAI_PB11_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_24_I_DAI_PB11_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB3_I_DAI_PB11_O_REG             0x2471       /* SRU_EXT_MISCB */
#define FLAG10_I_DAI_PB11_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_25_I_DAI_PB11_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB4_I_DAI_PB11_O_REG             0x2471       /* SRU_EXT_MISCB */
#define FLAG11_I_DAI_PB11_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_26_I_DAI_PB11_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB5_I_DAI_PB11_O_REG             0x2471       /* SRU_EXT_MISCB */
#define FLAG12_I_DAI_PB11_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_27_I_DAI_PB11_O_REG         0x2471       /* SRU_EXT_MISCB */

#define MISCA0_I_DAI_PB12_O_REG             0x2470       /* SRU_EXT_MISCA */
#define FLAG13_I_DAI_PB12_O_REG             0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_28_I_DAI_PB12_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCA1_I_DAI_PB12_O_REG             0x2470       /* SRU_EXT_MISCA */
#define FLAG14_I_DAI_PB12_O_REG             0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_29_I_DAI_PB12_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCA2_I_DAI_PB12_O_REG             0x2470       /* SRU_EXT_MISCA */
#define FLAG15_I_DAI_PB12_O_REG             0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_30_I_DAI_PB12_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCA3_I_DAI_PB12_O_REG             0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_31_I_DAI_PB12_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCA4_I_DAI_PB12_O_REG             0x2470       /* SRU_EXT_MISCA */
#define MISCA5_I_DAI_PB12_O_REG             0x2470       /* SRU_EXT_MISCA */
#define INV_MISCA4_I_DAI_PB12_O_REG         0x2470       /* SRU_EXT_MISCA */
#define INV_MISCA5_I_DAI_PB12_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCB0_I_DAI_PB12_O_REG             0x2471       /* SRU_EXT_MISCB */
#define TIMER0_I_DAI_PB12_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_22_I_DAI_PB12_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB1_I_DAI_PB12_O_REG             0x2471       /* SRU_EXT_MISCB */
#define TIMER1_I_DAI_PB12_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_23_I_DAI_PB12_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB2_I_DAI_PB12_O_REG             0x2471       /* SRU_EXT_MISCB */
#define TIMER2_I_DAI_PB12_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_24_I_DAI_PB12_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB3_I_DAI_PB12_O_REG             0x2471       /* SRU_EXT_MISCB */
#define FLAG10_I_DAI_PB12_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_25_I_DAI_PB12_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB4_I_DAI_PB12_O_REG             0x2471       /* SRU_EXT_MISCB */
#define FLAG11_I_DAI_PB12_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_26_I_DAI_PB12_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB5_I_DAI_PB12_O_REG             0x2471       /* SRU_EXT_MISCB */
#define FLAG12_I_DAI_PB12_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_27_I_DAI_PB12_O_REG         0x2471       /* SRU_EXT_MISCB */

#define MISCA0_I_DAI_PB13_O_REG             0x2470       /* SRU_EXT_MISCA */
#define FLAG13_I_DAI_PB13_O_REG             0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_28_I_DAI_PB13_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCA1_I_DAI_PB13_O_REG             0x2470       /* SRU_EXT_MISCA */
#define FLAG14_I_DAI_PB13_O_REG             0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_29_I_DAI_PB13_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCA2_I_DAI_PB13_O_REG             0x2470       /* SRU_EXT_MISCA */
#define FLAG15_I_DAI_PB13_O_REG             0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_30_I_DAI_PB13_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCA3_I_DAI_PB13_O_REG             0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_31_I_DAI_PB13_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCA4_I_DAI_PB13_O_REG             0x2470       /* SRU_EXT_MISCA */
#define MISCA5_I_DAI_PB13_O_REG             0x2470       /* SRU_EXT_MISCA */
#define INV_MISCA4_I_DAI_PB13_O_REG         0x2470       /* SRU_EXT_MISCA */
#define INV_MISCA5_I_DAI_PB13_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCB0_I_DAI_PB13_O_REG             0x2471       /* SRU_EXT_MISCB */
#define TIMER0_I_DAI_PB13_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_22_I_DAI_PB13_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB1_I_DAI_PB13_O_REG             0x2471       /* SRU_EXT_MISCB */
#define TIMER1_I_DAI_PB13_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_23_I_DAI_PB13_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB2_I_DAI_PB13_O_REG             0x2471       /* SRU_EXT_MISCB */
#define TIMER2_I_DAI_PB13_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_24_I_DAI_PB13_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB3_I_DAI_PB13_O_REG             0x2471       /* SRU_EXT_MISCB */
#define FLAG10_I_DAI_PB13_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_25_I_DAI_PB13_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB4_I_DAI_PB13_O_REG             0x2471       /* SRU_EXT_MISCB */
#define FLAG11_I_DAI_PB13_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_26_I_DAI_PB13_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB5_I_DAI_PB13_O_REG             0x2471       /* SRU_EXT_MISCB */
#define FLAG12_I_DAI_PB13_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_27_I_DAI_PB13_O_REG         0x2471       /* SRU_EXT_MISCB */

#define MISCA0_I_DAI_PB14_O_REG             0x2470       /* SRU_EXT_MISCA */
#define FLAG13_I_DAI_PB14_O_REG             0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_28_I_DAI_PB14_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCA1_I_DAI_PB14_O_REG             0x2470       /* SRU_EXT_MISCA */
#define FLAG14_I_DAI_PB14_O_REG             0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_29_I_DAI_PB14_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCA2_I_DAI_PB14_O_REG             0x2470       /* SRU_EXT_MISCA */
#define FLAG15_I_DAI_PB14_O_REG             0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_30_I_DAI_PB14_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCA3_I_DAI_PB14_O_REG             0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_31_I_DAI_PB14_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCA4_I_DAI_PB14_O_REG             0x2470       /* SRU_EXT_MISCA */
#define MISCA5_I_DAI_PB14_O_REG             0x2470       /* SRU_EXT_MISCA */
#define INV_MISCA4_I_DAI_PB14_O_REG         0x2470       /* SRU_EXT_MISCA */
#define INV_MISCA5_I_DAI_PB14_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCB0_I_DAI_PB14_O_REG             0x2471       /* SRU_EXT_MISCB */
#define TIMER0_I_DAI_PB14_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_22_I_DAI_PB14_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB1_I_DAI_PB14_O_REG             0x2471       /* SRU_EXT_MISCB */
#define TIMER1_I_DAI_PB14_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_23_I_DAI_PB14_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB2_I_DAI_PB14_O_REG             0x2471       /* SRU_EXT_MISCB */
#define TIMER2_I_DAI_PB14_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_24_I_DAI_PB14_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB3_I_DAI_PB14_O_REG             0x2471       /* SRU_EXT_MISCB */
#define FLAG10_I_DAI_PB14_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_25_I_DAI_PB14_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB4_I_DAI_PB14_O_REG             0x2471       /* SRU_EXT_MISCB */
#define FLAG11_I_DAI_PB14_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_26_I_DAI_PB14_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB5_I_DAI_PB14_O_REG             0x2471       /* SRU_EXT_MISCB */
#define FLAG12_I_DAI_PB14_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_27_I_DAI_PB14_O_REG         0x2471       /* SRU_EXT_MISCB */

#define MISCA0_I_DAI_PB15_O_REG             0x2470       /* SRU_EXT_MISCA */
#define FLAG13_I_DAI_PB15_O_REG             0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_28_I_DAI_PB15_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCA1_I_DAI_PB15_O_REG             0x2470       /* SRU_EXT_MISCA */
#define FLAG14_I_DAI_PB15_O_REG             0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_29_I_DAI_PB15_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCA2_I_DAI_PB15_O_REG             0x2470       /* SRU_EXT_MISCA */
#define FLAG15_I_DAI_PB15_O_REG             0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_30_I_DAI_PB15_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCA3_I_DAI_PB15_O_REG             0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_31_I_DAI_PB15_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCA4_I_DAI_PB15_O_REG             0x2470       /* SRU_EXT_MISCA */
#define MISCA5_I_DAI_PB15_O_REG             0x2470       /* SRU_EXT_MISCA */
#define INV_MISCA4_I_DAI_PB15_O_REG         0x2470       /* SRU_EXT_MISCA */
#define INV_MISCA5_I_DAI_PB15_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCB0_I_DAI_PB15_O_REG             0x2471       /* SRU_EXT_MISCB */
#define TIMER0_I_DAI_PB15_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_22_I_DAI_PB15_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB1_I_DAI_PB15_O_REG             0x2471       /* SRU_EXT_MISCB */
#define TIMER1_I_DAI_PB15_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_23_I_DAI_PB15_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB2_I_DAI_PB15_O_REG             0x2471       /* SRU_EXT_MISCB */
#define TIMER2_I_DAI_PB15_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_24_I_DAI_PB15_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB3_I_DAI_PB15_O_REG             0x2471       /* SRU_EXT_MISCB */
#define FLAG10_I_DAI_PB15_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_25_I_DAI_PB15_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB4_I_DAI_PB15_O_REG             0x2471       /* SRU_EXT_MISCB */
#define FLAG11_I_DAI_PB15_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_26_I_DAI_PB15_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB5_I_DAI_PB15_O_REG             0x2471       /* SRU_EXT_MISCB */
#define FLAG12_I_DAI_PB15_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_27_I_DAI_PB15_O_REG         0x2471       /* SRU_EXT_MISCB */

#define MISCA0_I_DAI_PB16_O_REG             0x2470       /* SRU_EXT_MISCA */
#define FLAG13_I_DAI_PB16_O_REG             0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_28_I_DAI_PB16_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCA1_I_DAI_PB16_O_REG             0x2470       /* SRU_EXT_MISCA */
#define FLAG14_I_DAI_PB16_O_REG             0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_29_I_DAI_PB16_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCA2_I_DAI_PB16_O_REG             0x2470       /* SRU_EXT_MISCA */
#define FLAG15_I_DAI_PB16_O_REG             0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_30_I_DAI_PB16_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCA3_I_DAI_PB16_O_REG             0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_31_I_DAI_PB16_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCA4_I_DAI_PB16_O_REG             0x2470       /* SRU_EXT_MISCA */
#define MISCA5_I_DAI_PB16_O_REG             0x2470       /* SRU_EXT_MISCA */
#define INV_MISCA4_I_DAI_PB16_O_REG         0x2470       /* SRU_EXT_MISCA */
#define INV_MISCA5_I_DAI_PB16_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCB0_I_DAI_PB16_O_REG             0x2471       /* SRU_EXT_MISCB */
#define TIMER0_I_DAI_PB16_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_22_I_DAI_PB16_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB1_I_DAI_PB16_O_REG             0x2471       /* SRU_EXT_MISCB */
#define TIMER1_I_DAI_PB16_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_23_I_DAI_PB16_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB2_I_DAI_PB16_O_REG             0x2471       /* SRU_EXT_MISCB */
#define TIMER2_I_DAI_PB16_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_24_I_DAI_PB16_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB3_I_DAI_PB16_O_REG             0x2471       /* SRU_EXT_MISCB */
#define FLAG10_I_DAI_PB16_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_25_I_DAI_PB16_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB4_I_DAI_PB16_O_REG             0x2471       /* SRU_EXT_MISCB */
#define FLAG11_I_DAI_PB16_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_26_I_DAI_PB16_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB5_I_DAI_PB16_O_REG             0x2471       /* SRU_EXT_MISCB */
#define FLAG12_I_DAI_PB16_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_27_I_DAI_PB16_O_REG         0x2471       /* SRU_EXT_MISCB */

#define MISCA0_I_DAI_PB17_O_REG             0x2470       /* SRU_EXT_MISCA */
#define FLAG13_I_DAI_PB17_O_REG             0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_28_I_DAI_PB17_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCA1_I_DAI_PB17_O_REG             0x2470       /* SRU_EXT_MISCA */
#define FLAG14_I_DAI_PB17_O_REG             0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_29_I_DAI_PB17_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCA2_I_DAI_PB17_O_REG             0x2470       /* SRU_EXT_MISCA */
#define FLAG15_I_DAI_PB17_O_REG             0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_30_I_DAI_PB17_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCA3_I_DAI_PB17_O_REG             0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_31_I_DAI_PB17_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCA4_I_DAI_PB17_O_REG             0x2470       /* SRU_EXT_MISCA */
#define MISCA5_I_DAI_PB17_O_REG             0x2470       /* SRU_EXT_MISCA */
#define INV_MISCA4_I_DAI_PB17_O_REG         0x2470       /* SRU_EXT_MISCA */
#define INV_MISCA5_I_DAI_PB17_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCB0_I_DAI_PB17_O_REG             0x2471       /* SRU_EXT_MISCB */
#define TIMER0_I_DAI_PB17_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_22_I_DAI_PB17_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB1_I_DAI_PB17_O_REG             0x2471       /* SRU_EXT_MISCB */
#define TIMER1_I_DAI_PB17_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_23_I_DAI_PB17_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB2_I_DAI_PB17_O_REG             0x2471       /* SRU_EXT_MISCB */
#define TIMER2_I_DAI_PB17_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_24_I_DAI_PB17_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB3_I_DAI_PB17_O_REG             0x2471       /* SRU_EXT_MISCB */
#define FLAG10_I_DAI_PB17_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_25_I_DAI_PB17_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB4_I_DAI_PB17_O_REG             0x2471       /* SRU_EXT_MISCB */
#define FLAG11_I_DAI_PB17_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_26_I_DAI_PB17_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB5_I_DAI_PB17_O_REG             0x2471       /* SRU_EXT_MISCB */
#define FLAG12_I_DAI_PB17_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_27_I_DAI_PB17_O_REG         0x2471       /* SRU_EXT_MISCB */

#define MISCA0_I_DAI_PB18_O_REG             0x2470       /* SRU_EXT_MISCA */
#define FLAG13_I_DAI_PB18_O_REG             0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_28_I_DAI_PB18_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCA1_I_DAI_PB18_O_REG             0x2470       /* SRU_EXT_MISCA */
#define FLAG14_I_DAI_PB18_O_REG             0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_29_I_DAI_PB18_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCA2_I_DAI_PB18_O_REG             0x2470       /* SRU_EXT_MISCA */
#define FLAG15_I_DAI_PB18_O_REG             0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_30_I_DAI_PB18_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCA3_I_DAI_PB18_O_REG             0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_31_I_DAI_PB18_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCA4_I_DAI_PB18_O_REG             0x2470       /* SRU_EXT_MISCA */
#define MISCA5_I_DAI_PB18_O_REG             0x2470       /* SRU_EXT_MISCA */
#define INV_MISCA4_I_DAI_PB18_O_REG         0x2470       /* SRU_EXT_MISCA */
#define INV_MISCA5_I_DAI_PB18_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCB0_I_DAI_PB18_O_REG             0x2471       /* SRU_EXT_MISCB */
#define TIMER0_I_DAI_PB18_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_22_I_DAI_PB18_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB1_I_DAI_PB18_O_REG             0x2471       /* SRU_EXT_MISCB */
#define TIMER1_I_DAI_PB18_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_23_I_DAI_PB18_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB2_I_DAI_PB18_O_REG             0x2471       /* SRU_EXT_MISCB */
#define TIMER2_I_DAI_PB18_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_24_I_DAI_PB18_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB3_I_DAI_PB18_O_REG             0x2471       /* SRU_EXT_MISCB */
#define FLAG10_I_DAI_PB18_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_25_I_DAI_PB18_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB4_I_DAI_PB18_O_REG             0x2471       /* SRU_EXT_MISCB */
#define FLAG11_I_DAI_PB18_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_26_I_DAI_PB18_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB5_I_DAI_PB18_O_REG             0x2471       /* SRU_EXT_MISCB */
#define FLAG12_I_DAI_PB18_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_27_I_DAI_PB18_O_REG         0x2471       /* SRU_EXT_MISCB */

#define MISCA0_I_DAI_PB19_O_REG             0x2470       /* SRU_EXT_MISCA */
#define FLAG13_I_DAI_PB19_O_REG             0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_28_I_DAI_PB19_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCA1_I_DAI_PB19_O_REG             0x2470       /* SRU_EXT_MISCA */
#define FLAG14_I_DAI_PB19_O_REG             0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_29_I_DAI_PB19_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCA2_I_DAI_PB19_O_REG             0x2470       /* SRU_EXT_MISCA */
#define FLAG15_I_DAI_PB19_O_REG             0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_30_I_DAI_PB19_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCA3_I_DAI_PB19_O_REG             0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_31_I_DAI_PB19_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCA4_I_DAI_PB19_O_REG             0x2470       /* SRU_EXT_MISCA */
#define MISCA5_I_DAI_PB19_O_REG             0x2470       /* SRU_EXT_MISCA */
#define INV_MISCA4_I_DAI_PB19_O_REG         0x2470       /* SRU_EXT_MISCA */
#define INV_MISCA5_I_DAI_PB19_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCB0_I_DAI_PB19_O_REG             0x2471       /* SRU_EXT_MISCB */
#define TIMER0_I_DAI_PB19_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_22_I_DAI_PB19_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB1_I_DAI_PB19_O_REG             0x2471       /* SRU_EXT_MISCB */
#define TIMER1_I_DAI_PB19_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_23_I_DAI_PB19_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB2_I_DAI_PB19_O_REG             0x2471       /* SRU_EXT_MISCB */
#define TIMER2_I_DAI_PB19_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_24_I_DAI_PB19_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB3_I_DAI_PB19_O_REG             0x2471       /* SRU_EXT_MISCB */
#define FLAG10_I_DAI_PB19_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_25_I_DAI_PB19_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB4_I_DAI_PB19_O_REG             0x2471       /* SRU_EXT_MISCB */
#define FLAG11_I_DAI_PB19_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_26_I_DAI_PB19_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB5_I_DAI_PB19_O_REG             0x2471       /* SRU_EXT_MISCB */
#define FLAG12_I_DAI_PB19_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_27_I_DAI_PB19_O_REG         0x2471       /* SRU_EXT_MISCB */

#define MISCA0_I_DAI_PB20_O_REG             0x2470       /* SRU_EXT_MISCA */
#define FLAG13_I_DAI_PB20_O_REG             0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_28_I_DAI_PB20_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCA1_I_DAI_PB20_O_REG             0x2470       /* SRU_EXT_MISCA */
#define FLAG14_I_DAI_PB20_O_REG             0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_29_I_DAI_PB20_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCA2_I_DAI_PB20_O_REG             0x2470       /* SRU_EXT_MISCA */
#define FLAG15_I_DAI_PB20_O_REG             0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_30_I_DAI_PB20_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCA3_I_DAI_PB20_O_REG             0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_31_I_DAI_PB20_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCA4_I_DAI_PB20_O_REG             0x2470       /* SRU_EXT_MISCA */
#define MISCA5_I_DAI_PB20_O_REG             0x2470       /* SRU_EXT_MISCA */
#define INV_MISCA4_I_DAI_PB20_O_REG         0x2470       /* SRU_EXT_MISCA */
#define INV_MISCA5_I_DAI_PB20_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCB0_I_DAI_PB20_O_REG             0x2471       /* SRU_EXT_MISCB */
#define TIMER0_I_DAI_PB20_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_22_I_DAI_PB20_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB1_I_DAI_PB20_O_REG             0x2471       /* SRU_EXT_MISCB */
#define TIMER1_I_DAI_PB20_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_23_I_DAI_PB20_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB2_I_DAI_PB20_O_REG             0x2471       /* SRU_EXT_MISCB */
#define TIMER2_I_DAI_PB20_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_24_I_DAI_PB20_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB3_I_DAI_PB20_O_REG             0x2471       /* SRU_EXT_MISCB */
#define FLAG10_I_DAI_PB20_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_25_I_DAI_PB20_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB4_I_DAI_PB20_O_REG             0x2471       /* SRU_EXT_MISCB */
#define FLAG11_I_DAI_PB20_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_26_I_DAI_PB20_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB5_I_DAI_PB20_O_REG             0x2471       /* SRU_EXT_MISCB */
#define FLAG12_I_DAI_PB20_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_27_I_DAI_PB20_O_REG         0x2471       /* SRU_EXT_MISCB */

#define MISCA0_I_TIMER0_O_REG               0x2470       /* SRU_EXT_MISCA */
#define FLAG13_I_TIMER0_O_REG               0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_28_I_TIMER0_O_REG           0x2470       /* SRU_EXT_MISCA */
#define MISCA1_I_TIMER0_O_REG               0x2470       /* SRU_EXT_MISCA */
#define FLAG14_I_TIMER0_O_REG               0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_29_I_TIMER0_O_REG           0x2470       /* SRU_EXT_MISCA */
#define MISCA2_I_TIMER0_O_REG               0x2470       /* SRU_EXT_MISCA */
#define FLAG15_I_TIMER0_O_REG               0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_30_I_TIMER0_O_REG           0x2470       /* SRU_EXT_MISCA */
#define MISCA3_I_TIMER0_O_REG               0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_31_I_TIMER0_O_REG           0x2470       /* SRU_EXT_MISCA */
#define MISCA4_I_TIMER0_O_REG               0x2470       /* SRU_EXT_MISCA */
#define MISCA5_I_TIMER0_O_REG               0x2470       /* SRU_EXT_MISCA */
#define INV_MISCA4_I_TIMER0_O_REG           0x2470       /* SRU_EXT_MISCA */
#define INV_MISCA5_I_TIMER0_O_REG           0x2470       /* SRU_EXT_MISCA */
#define MISCB0_I_TIMER0_O_REG               0x2471       /* SRU_EXT_MISCB */
#define TIMER0_I_TIMER0_O_REG               0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_22_I_TIMER0_O_REG           0x2471       /* SRU_EXT_MISCB */
#define MISCB1_I_TIMER0_O_REG               0x2471       /* SRU_EXT_MISCB */
#define TIMER1_I_TIMER0_O_REG               0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_23_I_TIMER0_O_REG           0x2471       /* SRU_EXT_MISCB */
#define MISCB2_I_TIMER0_O_REG               0x2471       /* SRU_EXT_MISCB */
#define TIMER2_I_TIMER0_O_REG               0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_24_I_TIMER0_O_REG           0x2471       /* SRU_EXT_MISCB */
#define MISCB3_I_TIMER0_O_REG               0x2471       /* SRU_EXT_MISCB */
#define FLAG10_I_TIMER0_O_REG               0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_25_I_TIMER0_O_REG           0x2471       /* SRU_EXT_MISCB */
#define MISCB4_I_TIMER0_O_REG               0x2471       /* SRU_EXT_MISCB */
#define FLAG11_I_TIMER0_O_REG               0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_26_I_TIMER0_O_REG           0x2471       /* SRU_EXT_MISCB */
#define MISCB5_I_TIMER0_O_REG               0x2471       /* SRU_EXT_MISCB */
#define FLAG12_I_TIMER0_O_REG               0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_27_I_TIMER0_O_REG           0x2471       /* SRU_EXT_MISCB */

#define MISCA0_I_TIMER1_O_REG               0x2470       /* SRU_EXT_MISCA */
#define FLAG13_I_TIMER1_O_REG               0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_28_I_TIMER1_O_REG           0x2470       /* SRU_EXT_MISCA */
#define MISCA1_I_TIMER1_O_REG               0x2470       /* SRU_EXT_MISCA */
#define FLAG14_I_TIMER1_O_REG               0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_29_I_TIMER1_O_REG           0x2470       /* SRU_EXT_MISCA */
#define MISCA2_I_TIMER1_O_REG               0x2470       /* SRU_EXT_MISCA */
#define FLAG15_I_TIMER1_O_REG               0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_30_I_TIMER1_O_REG           0x2470       /* SRU_EXT_MISCA */
#define MISCA3_I_TIMER1_O_REG               0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_31_I_TIMER1_O_REG           0x2470       /* SRU_EXT_MISCA */
#define MISCA4_I_TIMER1_O_REG               0x2470       /* SRU_EXT_MISCA */
#define MISCA5_I_TIMER1_O_REG               0x2470       /* SRU_EXT_MISCA */
#define INV_MISCA4_I_TIMER1_O_REG           0x2470       /* SRU_EXT_MISCA */
#define INV_MISCA5_I_TIMER1_O_REG           0x2470       /* SRU_EXT_MISCA */
#define MISCB0_I_TIMER1_O_REG               0x2471       /* SRU_EXT_MISCB */
#define TIMER0_I_TIMER1_O_REG               0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_22_I_TIMER1_O_REG           0x2471       /* SRU_EXT_MISCB */
#define MISCB1_I_TIMER1_O_REG               0x2471       /* SRU_EXT_MISCB */
#define TIMER1_I_TIMER1_O_REG               0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_23_I_TIMER1_O_REG           0x2471       /* SRU_EXT_MISCB */
#define MISCB2_I_TIMER1_O_REG               0x2471       /* SRU_EXT_MISCB */
#define TIMER2_I_TIMER1_O_REG               0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_24_I_TIMER1_O_REG           0x2471       /* SRU_EXT_MISCB */
#define MISCB3_I_TIMER1_O_REG               0x2471       /* SRU_EXT_MISCB */
#define FLAG10_I_TIMER1_O_REG               0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_25_I_TIMER1_O_REG           0x2471       /* SRU_EXT_MISCB */
#define MISCB4_I_TIMER1_O_REG               0x2471       /* SRU_EXT_MISCB */
#define FLAG11_I_TIMER1_O_REG               0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_26_I_TIMER1_O_REG           0x2471       /* SRU_EXT_MISCB */
#define MISCB5_I_TIMER1_O_REG               0x2471       /* SRU_EXT_MISCB */
#define FLAG12_I_TIMER1_O_REG               0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_27_I_TIMER1_O_REG           0x2471       /* SRU_EXT_MISCB */

#define MISCA0_I_TIMER2_O_REG               0x2470       /* SRU_EXT_MISCA */
#define FLAG13_I_TIMER2_O_REG               0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_28_I_TIMER2_O_REG           0x2470       /* SRU_EXT_MISCA */
#define MISCA1_I_TIMER2_O_REG               0x2470       /* SRU_EXT_MISCA */
#define FLAG14_I_TIMER2_O_REG               0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_29_I_TIMER2_O_REG           0x2470       /* SRU_EXT_MISCA */
#define MISCA2_I_TIMER2_O_REG               0x2470       /* SRU_EXT_MISCA */
#define FLAG15_I_TIMER2_O_REG               0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_30_I_TIMER2_O_REG           0x2470       /* SRU_EXT_MISCA */
#define MISCA3_I_TIMER2_O_REG               0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_31_I_TIMER2_O_REG           0x2470       /* SRU_EXT_MISCA */
#define MISCA4_I_TIMER2_O_REG               0x2470       /* SRU_EXT_MISCA */
#define MISCA5_I_TIMER2_O_REG               0x2470       /* SRU_EXT_MISCA */
#define INV_MISCA4_I_TIMER2_O_REG           0x2470       /* SRU_EXT_MISCA */
#define INV_MISCA5_I_TIMER2_O_REG           0x2470       /* SRU_EXT_MISCA */
#define MISCB0_I_TIMER2_O_REG               0x2471       /* SRU_EXT_MISCB */
#define TIMER0_I_TIMER2_O_REG               0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_22_I_TIMER2_O_REG           0x2471       /* SRU_EXT_MISCB */
#define MISCB1_I_TIMER2_O_REG               0x2471       /* SRU_EXT_MISCB */
#define TIMER1_I_TIMER2_O_REG               0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_23_I_TIMER2_O_REG           0x2471       /* SRU_EXT_MISCB */
#define MISCB2_I_TIMER2_O_REG               0x2471       /* SRU_EXT_MISCB */
#define TIMER2_I_TIMER2_O_REG               0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_24_I_TIMER2_O_REG           0x2471       /* SRU_EXT_MISCB */
#define MISCB3_I_TIMER2_O_REG               0x2471       /* SRU_EXT_MISCB */
#define FLAG10_I_TIMER2_O_REG               0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_25_I_TIMER2_O_REG           0x2471       /* SRU_EXT_MISCB */
#define MISCB4_I_TIMER2_O_REG               0x2471       /* SRU_EXT_MISCB */
#define FLAG11_I_TIMER2_O_REG               0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_26_I_TIMER2_O_REG           0x2471       /* SRU_EXT_MISCB */
#define MISCB5_I_TIMER2_O_REG               0x2471       /* SRU_EXT_MISCB */
#define FLAG12_I_TIMER2_O_REG               0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_27_I_TIMER2_O_REG           0x2471       /* SRU_EXT_MISCB */

#define MISCA0_I_PDAP_STRB_O_REG            0x2470       /* SRU_EXT_MISCA */
#define FLAG13_I_PDAP_STRB_O_REG            0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_28_I_PDAP_STRB_O_REG        0x2470       /* SRU_EXT_MISCA */
#define MISCA1_I_PDAP_STRB_O_REG            0x2470       /* SRU_EXT_MISCA */
#define FLAG14_I_PDAP_STRB_O_REG            0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_29_I_PDAP_STRB_O_REG        0x2470       /* SRU_EXT_MISCA */
#define MISCA2_I_PDAP_STRB_O_REG            0x2470       /* SRU_EXT_MISCA */
#define FLAG15_I_PDAP_STRB_O_REG            0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_30_I_PDAP_STRB_O_REG        0x2470       /* SRU_EXT_MISCA */
#define MISCA3_I_PDAP_STRB_O_REG            0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_31_I_PDAP_STRB_O_REG        0x2470       /* SRU_EXT_MISCA */
#define MISCA4_I_PDAP_STRB_O_REG            0x2470       /* SRU_EXT_MISCA */
#define MISCA5_I_PDAP_STRB_O_REG            0x2470       /* SRU_EXT_MISCA */
#define INV_MISCA4_I_PDAP_STRB_O_REG        0x2470       /* SRU_EXT_MISCA */
#define INV_MISCA5_I_PDAP_STRB_O_REG        0x2470       /* SRU_EXT_MISCA */
#define MISCB0_I_PDAP_STRB_O_REG            0x2471       /* SRU_EXT_MISCB */
#define TIMER0_I_PDAP_STRB_O_REG            0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_22_I_PDAP_STRB_O_REG        0x2471       /* SRU_EXT_MISCB */
#define MISCB1_I_PDAP_STRB_O_REG            0x2471       /* SRU_EXT_MISCB */
#define TIMER1_I_PDAP_STRB_O_REG            0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_23_I_PDAP_STRB_O_REG        0x2471       /* SRU_EXT_MISCB */
#define MISCB2_I_PDAP_STRB_O_REG            0x2471       /* SRU_EXT_MISCB */
#define TIMER2_I_PDAP_STRB_O_REG            0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_24_I_PDAP_STRB_O_REG        0x2471       /* SRU_EXT_MISCB */
#define MISCB3_I_PDAP_STRB_O_REG            0x2471       /* SRU_EXT_MISCB */
#define FLAG10_I_PDAP_STRB_O_REG            0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_25_I_PDAP_STRB_O_REG        0x2471       /* SRU_EXT_MISCB */
#define MISCB4_I_PDAP_STRB_O_REG            0x2471       /* SRU_EXT_MISCB */
#define FLAG11_I_PDAP_STRB_O_REG            0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_26_I_PDAP_STRB_O_REG        0x2471       /* SRU_EXT_MISCB */
#define MISCB5_I_PDAP_STRB_O_REG            0x2471       /* SRU_EXT_MISCB */
#define FLAG12_I_PDAP_STRB_O_REG            0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_27_I_PDAP_STRB_O_REG        0x2471       /* SRU_EXT_MISCB */

#define MISCA0_I_PCG_CLKA_O_REG             0x2470       /* SRU_EXT_MISCA */
#define FLAG13_I_PCG_CLKA_O_REG             0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_28_I_PCG_CLKA_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCA1_I_PCG_CLKA_O_REG             0x2470       /* SRU_EXT_MISCA */
#define FLAG14_I_PCG_CLKA_O_REG             0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_29_I_PCG_CLKA_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCA2_I_PCG_CLKA_O_REG             0x2470       /* SRU_EXT_MISCA */
#define FLAG15_I_PCG_CLKA_O_REG             0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_30_I_PCG_CLKA_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCA3_I_PCG_CLKA_O_REG             0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_31_I_PCG_CLKA_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCA4_I_PCG_CLKA_O_REG             0x2470       /* SRU_EXT_MISCA */
#define MISCA5_I_PCG_CLKA_O_REG             0x2470       /* SRU_EXT_MISCA */
#define INV_MISCA4_I_PCG_CLKA_O_REG         0x2470       /* SRU_EXT_MISCA */
#define INV_MISCA5_I_PCG_CLKA_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCB0_I_PCG_CLKA_O_REG             0x2471       /* SRU_EXT_MISCB */
#define TIMER0_I_PCG_CLKA_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_22_I_PCG_CLKA_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB1_I_PCG_CLKA_O_REG             0x2471       /* SRU_EXT_MISCB */
#define TIMER1_I_PCG_CLKA_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_23_I_PCG_CLKA_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB2_I_PCG_CLKA_O_REG             0x2471       /* SRU_EXT_MISCB */
#define TIMER2_I_PCG_CLKA_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_24_I_PCG_CLKA_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB3_I_PCG_CLKA_O_REG             0x2471       /* SRU_EXT_MISCB */
#define FLAG10_I_PCG_CLKA_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_25_I_PCG_CLKA_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB4_I_PCG_CLKA_O_REG             0x2471       /* SRU_EXT_MISCB */
#define FLAG11_I_PCG_CLKA_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_26_I_PCG_CLKA_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB5_I_PCG_CLKA_O_REG             0x2471       /* SRU_EXT_MISCB */
#define FLAG12_I_PCG_CLKA_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_27_I_PCG_CLKA_O_REG         0x2471       /* SRU_EXT_MISCB */

#define MISCA0_I_PCG_FSA_O_REG              0x2470       /* SRU_EXT_MISCA */
#define FLAG13_I_PCG_FSA_O_REG              0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_28_I_PCG_FSA_O_REG          0x2470       /* SRU_EXT_MISCA */
#define MISCA1_I_PCG_FSA_O_REG              0x2470       /* SRU_EXT_MISCA */
#define FLAG14_I_PCG_FSA_O_REG              0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_29_I_PCG_FSA_O_REG          0x2470       /* SRU_EXT_MISCA */
#define MISCA2_I_PCG_FSA_O_REG              0x2470       /* SRU_EXT_MISCA */
#define FLAG15_I_PCG_FSA_O_REG              0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_30_I_PCG_FSA_O_REG          0x2470       /* SRU_EXT_MISCA */
#define MISCA3_I_PCG_FSA_O_REG              0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_31_I_PCG_FSA_O_REG          0x2470       /* SRU_EXT_MISCA */
#define MISCA4_I_PCG_FSA_O_REG              0x2470       /* SRU_EXT_MISCA */
#define MISCA5_I_PCG_FSA_O_REG              0x2470       /* SRU_EXT_MISCA */
#define INV_MISCA4_I_PCG_FSA_O_REG          0x2470       /* SRU_EXT_MISCA */
#define INV_MISCA5_I_PCG_FSA_O_REG          0x2470       /* SRU_EXT_MISCA */
#define MISCB0_I_PCG_FSA_O_REG              0x2471       /* SRU_EXT_MISCB */
#define TIMER0_I_PCG_FSA_O_REG              0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_22_I_PCG_FSA_O_REG          0x2471       /* SRU_EXT_MISCB */
#define MISCB1_I_PCG_FSA_O_REG              0x2471       /* SRU_EXT_MISCB */
#define TIMER1_I_PCG_FSA_O_REG              0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_23_I_PCG_FSA_O_REG          0x2471       /* SRU_EXT_MISCB */
#define MISCB2_I_PCG_FSA_O_REG              0x2471       /* SRU_EXT_MISCB */
#define TIMER2_I_PCG_FSA_O_REG              0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_24_I_PCG_FSA_O_REG          0x2471       /* SRU_EXT_MISCB */
#define MISCB3_I_PCG_FSA_O_REG              0x2471       /* SRU_EXT_MISCB */
#define FLAG10_I_PCG_FSA_O_REG              0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_25_I_PCG_FSA_O_REG          0x2471       /* SRU_EXT_MISCB */
#define MISCB4_I_PCG_FSA_O_REG              0x2471       /* SRU_EXT_MISCB */
#define FLAG11_I_PCG_FSA_O_REG              0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_26_I_PCG_FSA_O_REG          0x2471       /* SRU_EXT_MISCB */
#define MISCB5_I_PCG_FSA_O_REG              0x2471       /* SRU_EXT_MISCB */
#define FLAG12_I_PCG_FSA_O_REG              0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_27_I_PCG_FSA_O_REG          0x2471       /* SRU_EXT_MISCB */

#define MISCA0_I_PCG_CLKB_O_REG             0x2470       /* SRU_EXT_MISCA */
#define FLAG13_I_PCG_CLKB_O_REG             0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_28_I_PCG_CLKB_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCA1_I_PCG_CLKB_O_REG             0x2470       /* SRU_EXT_MISCA */
#define FLAG14_I_PCG_CLKB_O_REG             0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_29_I_PCG_CLKB_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCA2_I_PCG_CLKB_O_REG             0x2470       /* SRU_EXT_MISCA */
#define FLAG15_I_PCG_CLKB_O_REG             0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_30_I_PCG_CLKB_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCA3_I_PCG_CLKB_O_REG             0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_31_I_PCG_CLKB_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCA4_I_PCG_CLKB_O_REG             0x2470       /* SRU_EXT_MISCA */
#define MISCA5_I_PCG_CLKB_O_REG             0x2470       /* SRU_EXT_MISCA */
#define INV_MISCA4_I_PCG_CLKB_O_REG         0x2470       /* SRU_EXT_MISCA */
#define INV_MISCA5_I_PCG_CLKB_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCB0_I_PCG_CLKB_O_REG             0x2471       /* SRU_EXT_MISCB */
#define TIMER0_I_PCG_CLKB_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_22_I_PCG_CLKB_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB1_I_PCG_CLKB_O_REG             0x2471       /* SRU_EXT_MISCB */
#define TIMER1_I_PCG_CLKB_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_23_I_PCG_CLKB_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB2_I_PCG_CLKB_O_REG             0x2471       /* SRU_EXT_MISCB */
#define TIMER2_I_PCG_CLKB_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_24_I_PCG_CLKB_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB3_I_PCG_CLKB_O_REG             0x2471       /* SRU_EXT_MISCB */
#define FLAG10_I_PCG_CLKB_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_25_I_PCG_CLKB_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB4_I_PCG_CLKB_O_REG             0x2471       /* SRU_EXT_MISCB */
#define FLAG11_I_PCG_CLKB_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_26_I_PCG_CLKB_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB5_I_PCG_CLKB_O_REG             0x2471       /* SRU_EXT_MISCB */
#define FLAG12_I_PCG_CLKB_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_27_I_PCG_CLKB_O_REG         0x2471       /* SRU_EXT_MISCB */

#define MISCA0_I_PCG_FSB_O_REG              0x2470       /* SRU_EXT_MISCA */
#define FLAG13_I_PCG_FSB_O_REG              0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_28_I_PCG_FSB_O_REG          0x2470       /* SRU_EXT_MISCA */
#define MISCA1_I_PCG_FSB_O_REG              0x2470       /* SRU_EXT_MISCA */
#define FLAG14_I_PCG_FSB_O_REG              0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_29_I_PCG_FSB_O_REG          0x2470       /* SRU_EXT_MISCA */
#define MISCA2_I_PCG_FSB_O_REG              0x2470       /* SRU_EXT_MISCA */
#define FLAG15_I_PCG_FSB_O_REG              0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_30_I_PCG_FSB_O_REG          0x2470       /* SRU_EXT_MISCA */
#define MISCA3_I_PCG_FSB_O_REG              0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_31_I_PCG_FSB_O_REG          0x2470       /* SRU_EXT_MISCA */
#define MISCA4_I_PCG_FSB_O_REG              0x2470       /* SRU_EXT_MISCA */
#define MISCA5_I_PCG_FSB_O_REG              0x2470       /* SRU_EXT_MISCA */
#define INV_MISCA4_I_PCG_FSB_O_REG          0x2470       /* SRU_EXT_MISCA */
#define INV_MISCA5_I_PCG_FSB_O_REG          0x2470       /* SRU_EXT_MISCA */
#define MISCB0_I_PCG_FSB_O_REG              0x2471       /* SRU_EXT_MISCB */
#define TIMER0_I_PCG_FSB_O_REG              0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_22_I_PCG_FSB_O_REG          0x2471       /* SRU_EXT_MISCB */
#define MISCB1_I_PCG_FSB_O_REG              0x2471       /* SRU_EXT_MISCB */
#define TIMER1_I_PCG_FSB_O_REG              0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_23_I_PCG_FSB_O_REG          0x2471       /* SRU_EXT_MISCB */
#define MISCB2_I_PCG_FSB_O_REG              0x2471       /* SRU_EXT_MISCB */
#define TIMER2_I_PCG_FSB_O_REG              0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_24_I_PCG_FSB_O_REG          0x2471       /* SRU_EXT_MISCB */
#define MISCB3_I_PCG_FSB_O_REG              0x2471       /* SRU_EXT_MISCB */
#define FLAG10_I_PCG_FSB_O_REG              0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_25_I_PCG_FSB_O_REG          0x2471       /* SRU_EXT_MISCB */
#define MISCB4_I_PCG_FSB_O_REG              0x2471       /* SRU_EXT_MISCB */
#define FLAG11_I_PCG_FSB_O_REG              0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_26_I_PCG_FSB_O_REG          0x2471       /* SRU_EXT_MISCB */
#define MISCB5_I_PCG_FSB_O_REG              0x2471       /* SRU_EXT_MISCB */
#define FLAG12_I_PCG_FSB_O_REG              0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_27_I_PCG_FSB_O_REG          0x2471       /* SRU_EXT_MISCB */

#define MISCA0_I_LOW_O_REG             0x2470       /* SRU_EXT_MISCA */
#define FLAG13_I_LOW_O_REG             0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_28_I_LOW_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCA1_I_LOW_O_REG             0x2470       /* SRU_EXT_MISCA */
#define FLAG14_I_LOW_O_REG             0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_29_I_LOW_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCA2_I_LOW_O_REG             0x2470       /* SRU_EXT_MISCA */
#define FLAG15_I_LOW_O_REG             0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_30_I_LOW_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCA3_I_LOW_O_REG             0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_31_I_LOW_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCA4_I_LOW_O_REG             0x2470       /* SRU_EXT_MISCA */
#define MISCA5_I_LOW_O_REG             0x2470       /* SRU_EXT_MISCA */
#define INV_MISCA4_I_LOW_O_REG         0x2470       /* SRU_EXT_MISCA */
#define INV_MISCA5_I_LOW_O_REG         0x2470       /* SRU_EXT_MISCA */
#define MISCB0_I_LOW_O_REG             0x2471       /* SRU_EXT_MISCB */
#define TIMER0_I_LOW_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_22_I_LOW_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB1_I_LOW_O_REG             0x2471       /* SRU_EXT_MISCB */
#define TIMER1_I_LOW_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_23_I_LOW_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB2_I_LOW_O_REG             0x2471       /* SRU_EXT_MISCB */
#define TIMER2_I_LOW_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_24_I_LOW_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB3_I_LOW_O_REG             0x2471       /* SRU_EXT_MISCB */
#define FLAG10_I_LOW_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_25_I_LOW_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB4_I_LOW_O_REG             0x2471       /* SRU_EXT_MISCB */
#define FLAG11_I_LOW_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_26_I_LOW_O_REG         0x2471       /* SRU_EXT_MISCB */
#define MISCB5_I_LOW_O_REG             0x2471       /* SRU_EXT_MISCB */
#define FLAG12_I_LOW_O_REG             0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_27_I_LOW_O_REG         0x2471       /* SRU_EXT_MISCB */

#define MISCA0_I_HIGH_O_REG            0x2470       /* SRU_EXT_MISCA */
#define FLAG13_I_HIGH_O_REG            0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_28_I_HIGH_O_REG        0x2470       /* SRU_EXT_MISCA */
#define MISCA1_I_HIGH_O_REG            0x2470       /* SRU_EXT_MISCA */
#define FLAG14_I_HIGH_O_REG            0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_29_I_HIGH_O_REG        0x2470       /* SRU_EXT_MISCA */
#define MISCA2_I_HIGH_O_REG            0x2470       /* SRU_EXT_MISCA */
#define FLAG15_I_HIGH_O_REG            0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_30_I_HIGH_O_REG        0x2470       /* SRU_EXT_MISCA */
#define MISCA3_I_HIGH_O_REG            0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_31_I_HIGH_O_REG        0x2470       /* SRU_EXT_MISCA */
#define MISCA4_I_HIGH_O_REG            0x2470       /* SRU_EXT_MISCA */
#define MISCA5_I_HIGH_O_REG            0x2470       /* SRU_EXT_MISCA */
#define INV_MISCA4_I_HIGH_O_REG        0x2470       /* SRU_EXT_MISCA */
#define INV_MISCA5_I_HIGH_O_REG        0x2470       /* SRU_EXT_MISCA */
#define MISCB0_I_HIGH_O_REG            0x2471       /* SRU_EXT_MISCB */
#define TIMER0_I_HIGH_O_REG            0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_22_I_HIGH_O_REG        0x2471       /* SRU_EXT_MISCB */
#define MISCB1_I_HIGH_O_REG            0x2471       /* SRU_EXT_MISCB */
#define TIMER1_I_HIGH_O_REG            0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_23_I_HIGH_O_REG        0x2471       /* SRU_EXT_MISCB */
#define MISCB2_I_HIGH_O_REG            0x2471       /* SRU_EXT_MISCB */
#define TIMER2_I_HIGH_O_REG            0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_24_I_HIGH_O_REG        0x2471       /* SRU_EXT_MISCB */
#define MISCB3_I_HIGH_O_REG            0x2471       /* SRU_EXT_MISCB */
#define FLAG10_I_HIGH_O_REG            0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_25_I_HIGH_O_REG        0x2471       /* SRU_EXT_MISCB */
#define MISCB4_I_HIGH_O_REG            0x2471       /* SRU_EXT_MISCB */
#define FLAG11_I_HIGH_O_REG            0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_26_I_HIGH_O_REG        0x2471       /* SRU_EXT_MISCB */
#define MISCB5_I_HIGH_O_REG            0x2471       /* SRU_EXT_MISCB */
#define FLAG12_I_HIGH_O_REG            0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_27_I_HIGH_O_REG        0x2471       /* SRU_EXT_MISCB */

#define MISCA0_I_LOW_REG                    0x2470       /* SRU_EXT_MISCA */
#define FLAG13_I_LOW_REG                    0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_28_I_LOW_REG                0x2470       /* SRU_EXT_MISCA */
#define MISCA1_I_LOW_REG                    0x2470       /* SRU_EXT_MISCA */
#define FLAG14_I_LOW_REG                    0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_29_I_LOW_REG                0x2470       /* SRU_EXT_MISCA */
#define MISCA2_I_LOW_REG                    0x2470       /* SRU_EXT_MISCA */
#define FLAG15_I_LOW_REG                    0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_30_I_LOW_REG                0x2470       /* SRU_EXT_MISCA */
#define MISCA3_I_LOW_REG                    0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_31_I_LOW_REG                0x2470       /* SRU_EXT_MISCA */
#define MISCA4_I_LOW_REG                    0x2470       /* SRU_EXT_MISCA */
#define MISCA5_I_LOW_REG                    0x2470       /* SRU_EXT_MISCA */
#define INV_MISCA4_I_LOW_REG                0x2470       /* SRU_EXT_MISCA */
#define INV_MISCA5_I_LOW_REG                0x2470       /* SRU_EXT_MISCA */
#define MISCB0_I_LOW_REG                    0x2471       /* SRU_EXT_MISCB */
#define TIMER0_I_LOW_REG                    0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_22_I_LOW_REG                0x2471       /* SRU_EXT_MISCB */
#define MISCB1_I_LOW_REG                    0x2471       /* SRU_EXT_MISCB */
#define TIMER1_I_LOW_REG                    0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_23_I_LOW_REG                0x2471       /* SRU_EXT_MISCB */
#define MISCB2_I_LOW_REG                    0x2471       /* SRU_EXT_MISCB */
#define TIMER2_I_LOW_REG                    0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_24_I_LOW_REG                0x2471       /* SRU_EXT_MISCB */
#define MISCB3_I_LOW_REG                    0x2471       /* SRU_EXT_MISCB */
#define FLAG10_I_LOW_REG                    0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_25_I_LOW_REG                0x2471       /* SRU_EXT_MISCB */
#define MISCB4_I_LOW_REG                    0x2471       /* SRU_EXT_MISCB */
#define FLAG11_I_LOW_REG                    0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_26_I_LOW_REG                0x2471       /* SRU_EXT_MISCB */
#define MISCB5_I_LOW_REG                    0x2471       /* SRU_EXT_MISCB */
#define FLAG12_I_LOW_REG                    0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_27_I_LOW_REG                0x2471       /* SRU_EXT_MISCB */

#define MISCA0_I_HIGH_REG                   0x2470       /* SRU_EXT_MISCA */
#define FLAG13_I_HIGH_REG                   0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_28_I_HIGH_REG               0x2470       /* SRU_EXT_MISCA */
#define MISCA1_I_HIGH_REG                   0x2470       /* SRU_EXT_MISCA */
#define FLAG14_I_HIGH_REG                   0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_29_I_HIGH_REG               0x2470       /* SRU_EXT_MISCA */
#define MISCA2_I_HIGH_REG                   0x2470       /* SRU_EXT_MISCA */
#define FLAG15_I_HIGH_REG                   0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_30_I_HIGH_REG               0x2470       /* SRU_EXT_MISCA */
#define MISCA3_I_HIGH_REG                   0x2470       /* SRU_EXT_MISCA */
#define DAI_INT_31_I_HIGH_REG               0x2470       /* SRU_EXT_MISCA */
#define MISCA4_I_HIGH_REG                   0x2470       /* SRU_EXT_MISCA */
#define MISCA5_I_HIGH_REG                   0x2470       /* SRU_EXT_MISCA */
#define INV_MISCA4_I_HIGH_REG               0x2470       /* SRU_EXT_MISCA */
#define INV_MISCA5_I_HIGH_REG               0x2470       /* SRU_EXT_MISCA */
#define MISCB0_I_HIGH_REG                   0x2471       /* SRU_EXT_MISCB */
#define TIMER0_I_HIGH_REG                   0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_22_I_HIGH_REG               0x2471       /* SRU_EXT_MISCB */
#define MISCB1_I_HIGH_REG                   0x2471       /* SRU_EXT_MISCB */
#define TIMER1_I_HIGH_REG                   0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_23_I_HIGH_REG               0x2471       /* SRU_EXT_MISCB */
#define MISCB2_I_HIGH_REG                   0x2471       /* SRU_EXT_MISCB */
#define TIMER2_I_HIGH_REG                   0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_24_I_HIGH_REG               0x2471       /* SRU_EXT_MISCB */
#define MISCB3_I_HIGH_REG                   0x2471       /* SRU_EXT_MISCB */
#define FLAG10_I_HIGH_REG                   0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_25_I_HIGH_REG               0x2471       /* SRU_EXT_MISCB */
#define MISCB4_I_HIGH_REG                   0x2471       /* SRU_EXT_MISCB */
#define FLAG11_I_HIGH_REG                   0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_26_I_HIGH_REG               0x2471       /* SRU_EXT_MISCB */
#define MISCB5_I_HIGH_REG                   0x2471       /* SRU_EXT_MISCB */
#define FLAG12_I_HIGH_REG                   0x2471       /* SRU_EXT_MISCB */
#define DAI_INT_27_I_HIGH_REG               0x2471       /* SRU_EXT_MISCB */

#define MISCA4_INVERT_LOW_REG               0x2470
#define MISCA5_INVERT_LOW_REG               0x2470

#define MISCA4_INVERT_ZERO_REG              0x2470
#define MISCA5_INVERT_ZERO_REG              0x2470

#define INV_MISCA4_LOW_REG                  0x2470
#define INV_MISCA5_LOW_REG                  0x2470

#define INV_MISCA4_ZERO_REG                 0x2470
#define INV_MISCA5_ZERO_REG                 0x2470

#define MISCA4_INVERT_HIGH_REG              0x2470
#define MISCA5_INVERT_HIGH_REG              0x2470

#define MISCA4_INVERT_ONE_REG               0x2470
#define MISCA5_INVERT_ONE_REG               0x2470

#define INV_MISCA4_HIGH_REG                 0x2470
#define INV_MISCA5_HIGH_REG                 0x2470

#define INV_MISCA4_ONE_REG                  0x2470
#define INV_MISCA5_ONE_REG                  0x2470


/*============================================================================*
 *                                                                            *
 *      GROUP F                                                               *
 *                                                                            *
 *============================================================================*/

//------------------------------------------------------------------------------
//  Group F: Input bitfield masks & shifts
//------------------------------------------------------------------------------

#define PBEN01_I_MASK                               0xFFFFFFC0
#define PBEN01_I_SHIFT                              0
#define PBEN02_I_MASK                               0xFFFFF03F
#define PBEN02_I_SHIFT                              6
#define PBEN03_I_MASK                               0xFFFC0FFF
#define PBEN03_I_SHIFT                              12
#define PBEN04_I_MASK                               0xFF03FFFF
#define PBEN04_I_SHIFT                              18
#define PBEN05_I_MASK                               0xC0FFFFFF
#define PBEN05_I_SHIFT                              24
#define PBEN06_I_MASK                               0xFFFFFFC0
#define PBEN06_I_SHIFT                              0
#define PBEN07_I_MASK                               0xFFFFF03F
#define PBEN07_I_SHIFT                              6
#define PBEN08_I_MASK                               0xFFFC0FFF
#define PBEN08_I_SHIFT                              12
#define PBEN09_I_MASK                               0xFF03FFFF
#define PBEN09_I_SHIFT                              18
#define PBEN10_I_MASK                               0xC0FFFFFF
#define PBEN10_I_SHIFT                              24
#define PBEN11_I_MASK                               0xFFFFFFC0
#define PBEN11_I_SHIFT                              0
#define PBEN12_I_MASK                               0xFFFFF03F
#define PBEN12_I_SHIFT                              6
#define PBEN13_I_MASK                               0xFFFC0FFF
#define PBEN13_I_SHIFT                              12
#define PBEN14_I_MASK                               0xFF03FFFF
#define PBEN14_I_SHIFT                              18
#define PBEN15_I_MASK                               0xC0FFFFFF
#define PBEN15_I_SHIFT                              24
#define PBEN16_I_MASK                               0xFFFFFFC0
#define PBEN16_I_SHIFT                              0
#define PBEN17_I_MASK                               0xFFFFF03F
#define PBEN17_I_SHIFT                              6
#define PBEN18_I_MASK                               0xFFFC0FFF
#define PBEN18_I_SHIFT                              12
#define PBEN19_I_MASK                               0xFF03FFFF
#define PBEN19_I_SHIFT                              18
#define PBEN20_I_MASK                               0xC0FFFFFF
#define PBEN20_I_SHIFT                              24



//------------------------------------------------------------------------------
//  Group F: Bitfield encodings
//------------------------------------------------------------------------------

#define PBEN01_I_LOW_ENCODING                       0x00
#define PBEN02_I_LOW_ENCODING                       0x00
#define PBEN03_I_LOW_ENCODING                       0x00
#define PBEN04_I_LOW_ENCODING                       0x00
#define PBEN05_I_LOW_ENCODING                       0x00
#define PBEN06_I_LOW_ENCODING                       0x00
#define PBEN07_I_LOW_ENCODING                       0x00
#define PBEN08_I_LOW_ENCODING                       0x00
#define PBEN09_I_LOW_ENCODING                       0x00
#define PBEN10_I_LOW_ENCODING                       0x00
#define PBEN11_I_LOW_ENCODING                       0x00
#define PBEN12_I_LOW_ENCODING                       0x00
#define PBEN13_I_LOW_ENCODING                       0x00
#define PBEN14_I_LOW_ENCODING                       0x00
#define PBEN15_I_LOW_ENCODING                       0x00
#define PBEN16_I_LOW_ENCODING                       0x00
#define PBEN17_I_LOW_ENCODING                       0x00
#define PBEN18_I_LOW_ENCODING                       0x00
#define PBEN19_I_LOW_ENCODING                       0x00
#define PBEN20_I_LOW_ENCODING                       0x00

#define PBEN01_I_HIGH_ENCODING                      0x01
#define PBEN02_I_HIGH_ENCODING                      0x01
#define PBEN03_I_HIGH_ENCODING                      0x01
#define PBEN04_I_HIGH_ENCODING                      0x01
#define PBEN05_I_HIGH_ENCODING                      0x01
#define PBEN06_I_HIGH_ENCODING                      0x01
#define PBEN07_I_HIGH_ENCODING                      0x01
#define PBEN08_I_HIGH_ENCODING                      0x01
#define PBEN09_I_HIGH_ENCODING                      0x01
#define PBEN10_I_HIGH_ENCODING                      0x01
#define PBEN11_I_HIGH_ENCODING                      0x01
#define PBEN12_I_HIGH_ENCODING                      0x01
#define PBEN13_I_HIGH_ENCODING                      0x01
#define PBEN14_I_HIGH_ENCODING                      0x01
#define PBEN15_I_HIGH_ENCODING                      0x01
#define PBEN16_I_HIGH_ENCODING                      0x01
#define PBEN17_I_HIGH_ENCODING                      0x01
#define PBEN18_I_HIGH_ENCODING                      0x01
#define PBEN19_I_HIGH_ENCODING                      0x01
#define PBEN20_I_HIGH_ENCODING                      0x01

#define PBEN01_I_LOW_O_ENCODING                0x00
#define PBEN02_I_LOW_O_ENCODING                0x00
#define PBEN03_I_LOW_O_ENCODING                0x00
#define PBEN04_I_LOW_O_ENCODING                0x00
#define PBEN05_I_LOW_O_ENCODING                0x00
#define PBEN06_I_LOW_O_ENCODING                0x00
#define PBEN07_I_LOW_O_ENCODING                0x00
#define PBEN08_I_LOW_O_ENCODING                0x00
#define PBEN09_I_LOW_O_ENCODING                0x00
#define PBEN10_I_LOW_O_ENCODING                0x00
#define PBEN11_I_LOW_O_ENCODING                0x00
#define PBEN12_I_LOW_O_ENCODING                0x00
#define PBEN13_I_LOW_O_ENCODING                0x00
#define PBEN14_I_LOW_O_ENCODING                0x00
#define PBEN15_I_LOW_O_ENCODING                0x00
#define PBEN16_I_LOW_O_ENCODING                0x00
#define PBEN17_I_LOW_O_ENCODING                0x00
#define PBEN18_I_LOW_O_ENCODING                0x00
#define PBEN19_I_LOW_O_ENCODING                0x00
#define PBEN20_I_LOW_O_ENCODING                0x00

#define PBEN01_I_HIGH_O_ENCODING               0x01
#define PBEN02_I_HIGH_O_ENCODING               0x01
#define PBEN03_I_HIGH_O_ENCODING               0x01
#define PBEN04_I_HIGH_O_ENCODING               0x01
#define PBEN05_I_HIGH_O_ENCODING               0x01
#define PBEN06_I_HIGH_O_ENCODING               0x01
#define PBEN07_I_HIGH_O_ENCODING               0x01
#define PBEN08_I_HIGH_O_ENCODING               0x01
#define PBEN09_I_HIGH_O_ENCODING               0x01
#define PBEN10_I_HIGH_O_ENCODING               0x01
#define PBEN11_I_HIGH_O_ENCODING               0x01
#define PBEN12_I_HIGH_O_ENCODING               0x01
#define PBEN13_I_HIGH_O_ENCODING               0x01
#define PBEN14_I_HIGH_O_ENCODING               0x01
#define PBEN15_I_HIGH_O_ENCODING               0x01
#define PBEN16_I_HIGH_O_ENCODING               0x01
#define PBEN17_I_HIGH_O_ENCODING               0x01
#define PBEN18_I_HIGH_O_ENCODING               0x01
#define PBEN19_I_HIGH_O_ENCODING               0x01
#define PBEN20_I_HIGH_O_ENCODING               0x01

#define PBEN01_I_MISCA0_O_ENCODING        0x02
#define PBEN02_I_MISCA0_O_ENCODING        0x02
#define PBEN03_I_MISCA0_O_ENCODING        0x02
#define PBEN04_I_MISCA0_O_ENCODING        0x02
#define PBEN05_I_MISCA0_O_ENCODING        0x02
#define PBEN06_I_MISCA0_O_ENCODING        0x02
#define PBEN07_I_MISCA0_O_ENCODING        0x02
#define PBEN08_I_MISCA0_O_ENCODING        0x02
#define PBEN09_I_MISCA0_O_ENCODING        0x02
#define PBEN10_I_MISCA0_O_ENCODING        0x02
#define PBEN11_I_MISCA0_O_ENCODING        0x02
#define PBEN12_I_MISCA0_O_ENCODING        0x02
#define PBEN13_I_MISCA0_O_ENCODING        0x02
#define PBEN14_I_MISCA0_O_ENCODING        0x02
#define PBEN15_I_MISCA0_O_ENCODING        0x02
#define PBEN16_I_MISCA0_O_ENCODING        0x02
#define PBEN17_I_MISCA0_O_ENCODING        0x02
#define PBEN18_I_MISCA0_O_ENCODING        0x02
#define PBEN19_I_MISCA0_O_ENCODING        0x02
#define PBEN20_I_MISCA0_O_ENCODING        0x02

#define PBEN01_I_MISCA1_O_ENCODING        0x03
#define PBEN02_I_MISCA1_O_ENCODING        0x03
#define PBEN03_I_MISCA1_O_ENCODING        0x03
#define PBEN04_I_MISCA1_O_ENCODING        0x03
#define PBEN05_I_MISCA1_O_ENCODING        0x03
#define PBEN06_I_MISCA1_O_ENCODING        0x03
#define PBEN07_I_MISCA1_O_ENCODING        0x03
#define PBEN08_I_MISCA1_O_ENCODING        0x03
#define PBEN09_I_MISCA1_O_ENCODING        0x03
#define PBEN10_I_MISCA1_O_ENCODING        0x03
#define PBEN11_I_MISCA1_O_ENCODING        0x03
#define PBEN12_I_MISCA1_O_ENCODING        0x03
#define PBEN13_I_MISCA1_O_ENCODING        0x03
#define PBEN14_I_MISCA1_O_ENCODING        0x03
#define PBEN15_I_MISCA1_O_ENCODING        0x03
#define PBEN16_I_MISCA1_O_ENCODING        0x03
#define PBEN17_I_MISCA1_O_ENCODING        0x03
#define PBEN18_I_MISCA1_O_ENCODING        0x03
#define PBEN19_I_MISCA1_O_ENCODING        0x03
#define PBEN20_I_MISCA1_O_ENCODING        0x03

#define PBEN01_I_MISCA2_O_ENCODING        0x04
#define PBEN02_I_MISCA2_O_ENCODING        0x04
#define PBEN03_I_MISCA2_O_ENCODING        0x04
#define PBEN04_I_MISCA2_O_ENCODING        0x04
#define PBEN05_I_MISCA2_O_ENCODING        0x04
#define PBEN06_I_MISCA2_O_ENCODING        0x04
#define PBEN07_I_MISCA2_O_ENCODING        0x04
#define PBEN08_I_MISCA2_O_ENCODING        0x04
#define PBEN09_I_MISCA2_O_ENCODING        0x04
#define PBEN10_I_MISCA2_O_ENCODING        0x04
#define PBEN11_I_MISCA2_O_ENCODING        0x04
#define PBEN12_I_MISCA2_O_ENCODING        0x04
#define PBEN13_I_MISCA2_O_ENCODING        0x04
#define PBEN14_I_MISCA2_O_ENCODING        0x04
#define PBEN15_I_MISCA2_O_ENCODING        0x04
#define PBEN16_I_MISCA2_O_ENCODING        0x04
#define PBEN17_I_MISCA2_O_ENCODING        0x04
#define PBEN18_I_MISCA2_O_ENCODING        0x04
#define PBEN19_I_MISCA2_O_ENCODING        0x04
#define PBEN20_I_MISCA2_O_ENCODING        0x04

#define PBEN01_I_MISCA3_O_ENCODING        0x05
#define PBEN02_I_MISCA3_O_ENCODING        0x05
#define PBEN03_I_MISCA3_O_ENCODING        0x05
#define PBEN04_I_MISCA3_O_ENCODING        0x05
#define PBEN05_I_MISCA3_O_ENCODING        0x05
#define PBEN06_I_MISCA3_O_ENCODING        0x05
#define PBEN07_I_MISCA3_O_ENCODING        0x05
#define PBEN08_I_MISCA3_O_ENCODING        0x05
#define PBEN09_I_MISCA3_O_ENCODING        0x05
#define PBEN10_I_MISCA3_O_ENCODING        0x05
#define PBEN11_I_MISCA3_O_ENCODING        0x05
#define PBEN12_I_MISCA3_O_ENCODING        0x05
#define PBEN13_I_MISCA3_O_ENCODING        0x05
#define PBEN14_I_MISCA3_O_ENCODING        0x05
#define PBEN15_I_MISCA3_O_ENCODING        0x05
#define PBEN16_I_MISCA3_O_ENCODING        0x05
#define PBEN17_I_MISCA3_O_ENCODING        0x05
#define PBEN18_I_MISCA3_O_ENCODING        0x05
#define PBEN19_I_MISCA3_O_ENCODING        0x05
#define PBEN20_I_MISCA3_O_ENCODING        0x05

#define PBEN01_I_MISCA4_O_ENCODING        0x06
#define PBEN02_I_MISCA4_O_ENCODING        0x06
#define PBEN03_I_MISCA4_O_ENCODING        0x06
#define PBEN04_I_MISCA4_O_ENCODING        0x06
#define PBEN05_I_MISCA4_O_ENCODING        0x06
#define PBEN06_I_MISCA4_O_ENCODING        0x06
#define PBEN07_I_MISCA4_O_ENCODING        0x06
#define PBEN08_I_MISCA4_O_ENCODING        0x06
#define PBEN09_I_MISCA4_O_ENCODING        0x06
#define PBEN10_I_MISCA4_O_ENCODING        0x06
#define PBEN11_I_MISCA4_O_ENCODING        0x06
#define PBEN12_I_MISCA4_O_ENCODING        0x06
#define PBEN13_I_MISCA4_O_ENCODING        0x06
#define PBEN14_I_MISCA4_O_ENCODING        0x06
#define PBEN15_I_MISCA4_O_ENCODING        0x06
#define PBEN16_I_MISCA4_O_ENCODING        0x06
#define PBEN17_I_MISCA4_O_ENCODING        0x06
#define PBEN18_I_MISCA4_O_ENCODING        0x06
#define PBEN19_I_MISCA4_O_ENCODING        0x06
#define PBEN20_I_MISCA4_O_ENCODING        0x06

#define PBEN01_I_MISCA5_O_ENCODING        0x07
#define PBEN02_I_MISCA5_O_ENCODING        0x07
#define PBEN03_I_MISCA5_O_ENCODING        0x07
#define PBEN04_I_MISCA5_O_ENCODING        0x07
#define PBEN05_I_MISCA5_O_ENCODING        0x07
#define PBEN06_I_MISCA5_O_ENCODING        0x07
#define PBEN07_I_MISCA5_O_ENCODING        0x07
#define PBEN08_I_MISCA5_O_ENCODING        0x07
#define PBEN09_I_MISCA5_O_ENCODING        0x07
#define PBEN10_I_MISCA5_O_ENCODING        0x07
#define PBEN11_I_MISCA5_O_ENCODING        0x07
#define PBEN12_I_MISCA5_O_ENCODING        0x07
#define PBEN13_I_MISCA5_O_ENCODING        0x07
#define PBEN14_I_MISCA5_O_ENCODING        0x07
#define PBEN15_I_MISCA5_O_ENCODING        0x07
#define PBEN16_I_MISCA5_O_ENCODING        0x07
#define PBEN17_I_MISCA5_O_ENCODING        0x07
#define PBEN18_I_MISCA5_O_ENCODING        0x07
#define PBEN19_I_MISCA5_O_ENCODING        0x07
#define PBEN20_I_MISCA5_O_ENCODING        0x07

#define PBEN01_I_SPORT0_CLK_O_ENCODING         0x08
#define PBEN02_I_SPORT0_CLK_O_ENCODING         0x08
#define PBEN03_I_SPORT0_CLK_O_ENCODING         0x08
#define PBEN04_I_SPORT0_CLK_O_ENCODING         0x08
#define PBEN05_I_SPORT0_CLK_O_ENCODING         0x08
#define PBEN06_I_SPORT0_CLK_O_ENCODING         0x08
#define PBEN07_I_SPORT0_CLK_O_ENCODING         0x08
#define PBEN08_I_SPORT0_CLK_O_ENCODING         0x08
#define PBEN09_I_SPORT0_CLK_O_ENCODING         0x08
#define PBEN10_I_SPORT0_CLK_O_ENCODING         0x08
#define PBEN11_I_SPORT0_CLK_O_ENCODING         0x08
#define PBEN12_I_SPORT0_CLK_O_ENCODING         0x08
#define PBEN13_I_SPORT0_CLK_O_ENCODING         0x08
#define PBEN14_I_SPORT0_CLK_O_ENCODING         0x08
#define PBEN15_I_SPORT0_CLK_O_ENCODING         0x08
#define PBEN16_I_SPORT0_CLK_O_ENCODING         0x08
#define PBEN17_I_SPORT0_CLK_O_ENCODING         0x08
#define PBEN18_I_SPORT0_CLK_O_ENCODING         0x08
#define PBEN19_I_SPORT0_CLK_O_ENCODING         0x08
#define PBEN20_I_SPORT0_CLK_O_ENCODING         0x08

#define PBEN01_I_SPORT0_FS_O_ENCODING          0x09
#define PBEN02_I_SPORT0_FS_O_ENCODING          0x09
#define PBEN03_I_SPORT0_FS_O_ENCODING          0x09
#define PBEN04_I_SPORT0_FS_O_ENCODING          0x09
#define PBEN05_I_SPORT0_FS_O_ENCODING          0x09
#define PBEN06_I_SPORT0_FS_O_ENCODING          0x09
#define PBEN07_I_SPORT0_FS_O_ENCODING          0x09
#define PBEN08_I_SPORT0_FS_O_ENCODING          0x09
#define PBEN09_I_SPORT0_FS_O_ENCODING          0x09
#define PBEN10_I_SPORT0_FS_O_ENCODING          0x09
#define PBEN11_I_SPORT0_FS_O_ENCODING          0x09
#define PBEN12_I_SPORT0_FS_O_ENCODING          0x09
#define PBEN13_I_SPORT0_FS_O_ENCODING          0x09
#define PBEN14_I_SPORT0_FS_O_ENCODING          0x09
#define PBEN15_I_SPORT0_FS_O_ENCODING          0x09
#define PBEN16_I_SPORT0_FS_O_ENCODING          0x09
#define PBEN17_I_SPORT0_FS_O_ENCODING          0x09
#define PBEN18_I_SPORT0_FS_O_ENCODING          0x09
#define PBEN19_I_SPORT0_FS_O_ENCODING          0x09
#define PBEN20_I_SPORT0_FS_O_ENCODING          0x09

#define PBEN01_I_SPORT0_DA_O_ENCODING          0x0A
#define PBEN02_I_SPORT0_DA_O_ENCODING          0x0A
#define PBEN03_I_SPORT0_DA_O_ENCODING          0x0A
#define PBEN04_I_SPORT0_DA_O_ENCODING          0x0A
#define PBEN05_I_SPORT0_DA_O_ENCODING          0x0A
#define PBEN06_I_SPORT0_DA_O_ENCODING          0x0A
#define PBEN07_I_SPORT0_DA_O_ENCODING          0x0A
#define PBEN08_I_SPORT0_DA_O_ENCODING          0x0A
#define PBEN09_I_SPORT0_DA_O_ENCODING          0x0A
#define PBEN10_I_SPORT0_DA_O_ENCODING          0x0A
#define PBEN11_I_SPORT0_DA_O_ENCODING          0x0A
#define PBEN12_I_SPORT0_DA_O_ENCODING          0x0A
#define PBEN13_I_SPORT0_DA_O_ENCODING          0x0A
#define PBEN14_I_SPORT0_DA_O_ENCODING          0x0A
#define PBEN15_I_SPORT0_DA_O_ENCODING          0x0A
#define PBEN16_I_SPORT0_DA_O_ENCODING          0x0A
#define PBEN17_I_SPORT0_DA_O_ENCODING          0x0A
#define PBEN18_I_SPORT0_DA_O_ENCODING          0x0A
#define PBEN19_I_SPORT0_DA_O_ENCODING          0x0A
#define PBEN20_I_SPORT0_DA_O_ENCODING          0x0A

#define PBEN01_I_SPORT0_DB_O_ENCODING          0x0B
#define PBEN02_I_SPORT0_DB_O_ENCODING          0x0B
#define PBEN03_I_SPORT0_DB_O_ENCODING          0x0B
#define PBEN04_I_SPORT0_DB_O_ENCODING          0x0B
#define PBEN05_I_SPORT0_DB_O_ENCODING          0x0B
#define PBEN06_I_SPORT0_DB_O_ENCODING          0x0B
#define PBEN07_I_SPORT0_DB_O_ENCODING          0x0B
#define PBEN08_I_SPORT0_DB_O_ENCODING          0x0B
#define PBEN09_I_SPORT0_DB_O_ENCODING          0x0B
#define PBEN10_I_SPORT0_DB_O_ENCODING          0x0B
#define PBEN11_I_SPORT0_DB_O_ENCODING          0x0B
#define PBEN12_I_SPORT0_DB_O_ENCODING          0x0B
#define PBEN13_I_SPORT0_DB_O_ENCODING          0x0B
#define PBEN14_I_SPORT0_DB_O_ENCODING          0x0B
#define PBEN15_I_SPORT0_DB_O_ENCODING          0x0B
#define PBEN16_I_SPORT0_DB_O_ENCODING          0x0B
#define PBEN17_I_SPORT0_DB_O_ENCODING          0x0B
#define PBEN18_I_SPORT0_DB_O_ENCODING          0x0B
#define PBEN19_I_SPORT0_DB_O_ENCODING          0x0B
#define PBEN20_I_SPORT0_DB_O_ENCODING          0x0B

#define PBEN01_I_SPORT1_CLK_O_ENCODING         0x0C
#define PBEN02_I_SPORT1_CLK_O_ENCODING         0x0C
#define PBEN03_I_SPORT1_CLK_O_ENCODING         0x0C
#define PBEN04_I_SPORT1_CLK_O_ENCODING         0x0C
#define PBEN05_I_SPORT1_CLK_O_ENCODING         0x0C
#define PBEN06_I_SPORT1_CLK_O_ENCODING         0x0C
#define PBEN07_I_SPORT1_CLK_O_ENCODING         0x0C
#define PBEN08_I_SPORT1_CLK_O_ENCODING         0x0C
#define PBEN09_I_SPORT1_CLK_O_ENCODING         0x0C
#define PBEN10_I_SPORT1_CLK_O_ENCODING         0x0C
#define PBEN11_I_SPORT1_CLK_O_ENCODING         0x0C
#define PBEN12_I_SPORT1_CLK_O_ENCODING         0x0C
#define PBEN13_I_SPORT1_CLK_O_ENCODING         0x0C
#define PBEN14_I_SPORT1_CLK_O_ENCODING         0x0C
#define PBEN15_I_SPORT1_CLK_O_ENCODING         0x0C
#define PBEN16_I_SPORT1_CLK_O_ENCODING         0x0C
#define PBEN17_I_SPORT1_CLK_O_ENCODING         0x0C
#define PBEN18_I_SPORT1_CLK_O_ENCODING         0x0C
#define PBEN19_I_SPORT1_CLK_O_ENCODING         0x0C
#define PBEN20_I_SPORT1_CLK_O_ENCODING         0x0C

#define PBEN01_I_SPORT1_FS_O_ENCODING          0x0D
#define PBEN02_I_SPORT1_FS_O_ENCODING          0x0D
#define PBEN03_I_SPORT1_FS_O_ENCODING          0x0D
#define PBEN04_I_SPORT1_FS_O_ENCODING          0x0D
#define PBEN05_I_SPORT1_FS_O_ENCODING          0x0D
#define PBEN06_I_SPORT1_FS_O_ENCODING          0x0D
#define PBEN07_I_SPORT1_FS_O_ENCODING          0x0D
#define PBEN08_I_SPORT1_FS_O_ENCODING          0x0D
#define PBEN09_I_SPORT1_FS_O_ENCODING          0x0D
#define PBEN10_I_SPORT1_FS_O_ENCODING          0x0D
#define PBEN11_I_SPORT1_FS_O_ENCODING          0x0D
#define PBEN12_I_SPORT1_FS_O_ENCODING          0x0D
#define PBEN13_I_SPORT1_FS_O_ENCODING          0x0D
#define PBEN14_I_SPORT1_FS_O_ENCODING          0x0D
#define PBEN15_I_SPORT1_FS_O_ENCODING          0x0D
#define PBEN16_I_SPORT1_FS_O_ENCODING          0x0D
#define PBEN17_I_SPORT1_FS_O_ENCODING          0x0D
#define PBEN18_I_SPORT1_FS_O_ENCODING          0x0D
#define PBEN19_I_SPORT1_FS_O_ENCODING          0x0D
#define PBEN20_I_SPORT1_FS_O_ENCODING          0x0D

#define PBEN01_I_SPORT1_DA_O_ENCODING          0x0E
#define PBEN02_I_SPORT1_DA_O_ENCODING          0x0E
#define PBEN03_I_SPORT1_DA_O_ENCODING          0x0E
#define PBEN04_I_SPORT1_DA_O_ENCODING          0x0E
#define PBEN05_I_SPORT1_DA_O_ENCODING          0x0E
#define PBEN06_I_SPORT1_DA_O_ENCODING          0x0E
#define PBEN07_I_SPORT1_DA_O_ENCODING          0x0E
#define PBEN08_I_SPORT1_DA_O_ENCODING          0x0E
#define PBEN09_I_SPORT1_DA_O_ENCODING          0x0E
#define PBEN10_I_SPORT1_DA_O_ENCODING          0x0E
#define PBEN11_I_SPORT1_DA_O_ENCODING          0x0E
#define PBEN12_I_SPORT1_DA_O_ENCODING          0x0E
#define PBEN13_I_SPORT1_DA_O_ENCODING          0x0E
#define PBEN14_I_SPORT1_DA_O_ENCODING          0x0E
#define PBEN15_I_SPORT1_DA_O_ENCODING          0x0E
#define PBEN16_I_SPORT1_DA_O_ENCODING          0x0E
#define PBEN17_I_SPORT1_DA_O_ENCODING          0x0E
#define PBEN18_I_SPORT1_DA_O_ENCODING          0x0E
#define PBEN19_I_SPORT1_DA_O_ENCODING          0x0E
#define PBEN20_I_SPORT1_DA_O_ENCODING          0x0E

#define PBEN01_I_SPORT1_DB_O_ENCODING          0x0F
#define PBEN02_I_SPORT1_DB_O_ENCODING          0x0F
#define PBEN03_I_SPORT1_DB_O_ENCODING          0x0F
#define PBEN04_I_SPORT1_DB_O_ENCODING          0x0F
#define PBEN05_I_SPORT1_DB_O_ENCODING          0x0F
#define PBEN06_I_SPORT1_DB_O_ENCODING          0x0F
#define PBEN07_I_SPORT1_DB_O_ENCODING          0x0F
#define PBEN08_I_SPORT1_DB_O_ENCODING          0x0F
#define PBEN09_I_SPORT1_DB_O_ENCODING          0x0F
#define PBEN10_I_SPORT1_DB_O_ENCODING          0x0F
#define PBEN11_I_SPORT1_DB_O_ENCODING          0x0F
#define PBEN12_I_SPORT1_DB_O_ENCODING          0x0F
#define PBEN13_I_SPORT1_DB_O_ENCODING          0x0F
#define PBEN14_I_SPORT1_DB_O_ENCODING          0x0F
#define PBEN15_I_SPORT1_DB_O_ENCODING          0x0F
#define PBEN16_I_SPORT1_DB_O_ENCODING          0x0F
#define PBEN17_I_SPORT1_DB_O_ENCODING          0x0F
#define PBEN18_I_SPORT1_DB_O_ENCODING          0x0F
#define PBEN19_I_SPORT1_DB_O_ENCODING          0x0F
#define PBEN20_I_SPORT1_DB_O_ENCODING          0x0F

#define PBEN01_I_SPORT2_CLK_O_ENCODING         0x10
#define PBEN02_I_SPORT2_CLK_O_ENCODING         0x10
#define PBEN03_I_SPORT2_CLK_O_ENCODING         0x10
#define PBEN04_I_SPORT2_CLK_O_ENCODING         0x10
#define PBEN05_I_SPORT2_CLK_O_ENCODING         0x10
#define PBEN06_I_SPORT2_CLK_O_ENCODING         0x10
#define PBEN07_I_SPORT2_CLK_O_ENCODING         0x10
#define PBEN08_I_SPORT2_CLK_O_ENCODING         0x10
#define PBEN09_I_SPORT2_CLK_O_ENCODING         0x10
#define PBEN10_I_SPORT2_CLK_O_ENCODING         0x10
#define PBEN11_I_SPORT2_CLK_O_ENCODING         0x10
#define PBEN12_I_SPORT2_CLK_O_ENCODING         0x10
#define PBEN13_I_SPORT2_CLK_O_ENCODING         0x10
#define PBEN14_I_SPORT2_CLK_O_ENCODING         0x10
#define PBEN15_I_SPORT2_CLK_O_ENCODING         0x10
#define PBEN16_I_SPORT2_CLK_O_ENCODING         0x10
#define PBEN17_I_SPORT2_CLK_O_ENCODING         0x10
#define PBEN18_I_SPORT2_CLK_O_ENCODING         0x10
#define PBEN19_I_SPORT2_CLK_O_ENCODING         0x10
#define PBEN20_I_SPORT2_CLK_O_ENCODING         0x10

#define PBEN01_I_SPORT2_FS_O_ENCODING          0x11
#define PBEN02_I_SPORT2_FS_O_ENCODING          0x11
#define PBEN03_I_SPORT2_FS_O_ENCODING          0x11
#define PBEN04_I_SPORT2_FS_O_ENCODING          0x11
#define PBEN05_I_SPORT2_FS_O_ENCODING          0x11
#define PBEN06_I_SPORT2_FS_O_ENCODING          0x11
#define PBEN07_I_SPORT2_FS_O_ENCODING          0x11
#define PBEN08_I_SPORT2_FS_O_ENCODING          0x11
#define PBEN09_I_SPORT2_FS_O_ENCODING          0x11
#define PBEN10_I_SPORT2_FS_O_ENCODING          0x11
#define PBEN11_I_SPORT2_FS_O_ENCODING          0x11
#define PBEN12_I_SPORT2_FS_O_ENCODING          0x11
#define PBEN13_I_SPORT2_FS_O_ENCODING          0x11
#define PBEN14_I_SPORT2_FS_O_ENCODING          0x11
#define PBEN15_I_SPORT2_FS_O_ENCODING          0x11
#define PBEN16_I_SPORT2_FS_O_ENCODING          0x11
#define PBEN17_I_SPORT2_FS_O_ENCODING          0x11
#define PBEN18_I_SPORT2_FS_O_ENCODING          0x11
#define PBEN19_I_SPORT2_FS_O_ENCODING          0x11
#define PBEN20_I_SPORT2_FS_O_ENCODING          0x11

#define PBEN01_I_SPORT2_DA_O_ENCODING          0x12
#define PBEN02_I_SPORT2_DA_O_ENCODING          0x12
#define PBEN03_I_SPORT2_DA_O_ENCODING          0x12
#define PBEN04_I_SPORT2_DA_O_ENCODING          0x12
#define PBEN05_I_SPORT2_DA_O_ENCODING          0x12
#define PBEN06_I_SPORT2_DA_O_ENCODING          0x12
#define PBEN07_I_SPORT2_DA_O_ENCODING          0x12
#define PBEN08_I_SPORT2_DA_O_ENCODING          0x12
#define PBEN09_I_SPORT2_DA_O_ENCODING          0x12
#define PBEN10_I_SPORT2_DA_O_ENCODING          0x12
#define PBEN11_I_SPORT2_DA_O_ENCODING          0x12
#define PBEN12_I_SPORT2_DA_O_ENCODING          0x12
#define PBEN13_I_SPORT2_DA_O_ENCODING          0x12
#define PBEN14_I_SPORT2_DA_O_ENCODING          0x12
#define PBEN15_I_SPORT2_DA_O_ENCODING          0x12
#define PBEN16_I_SPORT2_DA_O_ENCODING          0x12
#define PBEN17_I_SPORT2_DA_O_ENCODING          0x12
#define PBEN18_I_SPORT2_DA_O_ENCODING          0x12
#define PBEN19_I_SPORT2_DA_O_ENCODING          0x12
#define PBEN20_I_SPORT2_DA_O_ENCODING          0x12

#define PBEN01_I_SPORT2_DB_O_ENCODING          0x13
#define PBEN02_I_SPORT2_DB_O_ENCODING          0x13
#define PBEN03_I_SPORT2_DB_O_ENCODING          0x13
#define PBEN04_I_SPORT2_DB_O_ENCODING          0x13
#define PBEN05_I_SPORT2_DB_O_ENCODING          0x13
#define PBEN06_I_SPORT2_DB_O_ENCODING          0x13
#define PBEN07_I_SPORT2_DB_O_ENCODING          0x13
#define PBEN08_I_SPORT2_DB_O_ENCODING          0x13
#define PBEN09_I_SPORT2_DB_O_ENCODING          0x13
#define PBEN10_I_SPORT2_DB_O_ENCODING          0x13
#define PBEN11_I_SPORT2_DB_O_ENCODING          0x13
#define PBEN12_I_SPORT2_DB_O_ENCODING          0x13
#define PBEN13_I_SPORT2_DB_O_ENCODING          0x13
#define PBEN14_I_SPORT2_DB_O_ENCODING          0x13
#define PBEN15_I_SPORT2_DB_O_ENCODING          0x13
#define PBEN16_I_SPORT2_DB_O_ENCODING          0x13
#define PBEN17_I_SPORT2_DB_O_ENCODING          0x13
#define PBEN18_I_SPORT2_DB_O_ENCODING          0x13
#define PBEN19_I_SPORT2_DB_O_ENCODING          0x13
#define PBEN20_I_SPORT2_DB_O_ENCODING          0x13

#define PBEN01_I_SPORT3_CLK_O_ENCODING         0x14
#define PBEN02_I_SPORT3_CLK_O_ENCODING         0x14
#define PBEN03_I_SPORT3_CLK_O_ENCODING         0x14
#define PBEN04_I_SPORT3_CLK_O_ENCODING         0x14
#define PBEN05_I_SPORT3_CLK_O_ENCODING         0x14
#define PBEN06_I_SPORT3_CLK_O_ENCODING         0x14
#define PBEN07_I_SPORT3_CLK_O_ENCODING         0x14
#define PBEN08_I_SPORT3_CLK_O_ENCODING         0x14
#define PBEN09_I_SPORT3_CLK_O_ENCODING         0x14
#define PBEN10_I_SPORT3_CLK_O_ENCODING         0x14
#define PBEN11_I_SPORT3_CLK_O_ENCODING         0x14
#define PBEN12_I_SPORT3_CLK_O_ENCODING         0x14
#define PBEN13_I_SPORT3_CLK_O_ENCODING         0x14
#define PBEN14_I_SPORT3_CLK_O_ENCODING         0x14
#define PBEN15_I_SPORT3_CLK_O_ENCODING         0x14
#define PBEN16_I_SPORT3_CLK_O_ENCODING         0x14
#define PBEN17_I_SPORT3_CLK_O_ENCODING         0x14
#define PBEN18_I_SPORT3_CLK_O_ENCODING         0x14
#define PBEN19_I_SPORT3_CLK_O_ENCODING         0x14
#define PBEN20_I_SPORT3_CLK_O_ENCODING         0x14

#define PBEN01_I_SPORT3_FS_O_ENCODING          0x15
#define PBEN02_I_SPORT3_FS_O_ENCODING          0x15
#define PBEN03_I_SPORT3_FS_O_ENCODING          0x15
#define PBEN04_I_SPORT3_FS_O_ENCODING          0x15
#define PBEN05_I_SPORT3_FS_O_ENCODING          0x15
#define PBEN06_I_SPORT3_FS_O_ENCODING          0x15
#define PBEN07_I_SPORT3_FS_O_ENCODING          0x15
#define PBEN08_I_SPORT3_FS_O_ENCODING          0x15
#define PBEN09_I_SPORT3_FS_O_ENCODING          0x15
#define PBEN10_I_SPORT3_FS_O_ENCODING          0x15
#define PBEN11_I_SPORT3_FS_O_ENCODING          0x15
#define PBEN12_I_SPORT3_FS_O_ENCODING          0x15
#define PBEN13_I_SPORT3_FS_O_ENCODING          0x15
#define PBEN14_I_SPORT3_FS_O_ENCODING          0x15
#define PBEN15_I_SPORT3_FS_O_ENCODING          0x15
#define PBEN16_I_SPORT3_FS_O_ENCODING          0x15
#define PBEN17_I_SPORT3_FS_O_ENCODING          0x15
#define PBEN18_I_SPORT3_FS_O_ENCODING          0x15
#define PBEN19_I_SPORT3_FS_O_ENCODING          0x15
#define PBEN20_I_SPORT3_FS_O_ENCODING          0x15

#define PBEN01_I_SPORT3_DA_O_ENCODING          0x16
#define PBEN02_I_SPORT3_DA_O_ENCODING          0x16
#define PBEN03_I_SPORT3_DA_O_ENCODING          0x16
#define PBEN04_I_SPORT3_DA_O_ENCODING          0x16
#define PBEN05_I_SPORT3_DA_O_ENCODING          0x16
#define PBEN06_I_SPORT3_DA_O_ENCODING          0x16
#define PBEN07_I_SPORT3_DA_O_ENCODING          0x16
#define PBEN08_I_SPORT3_DA_O_ENCODING          0x16
#define PBEN09_I_SPORT3_DA_O_ENCODING          0x16
#define PBEN10_I_SPORT3_DA_O_ENCODING          0x16
#define PBEN11_I_SPORT3_DA_O_ENCODING          0x16
#define PBEN12_I_SPORT3_DA_O_ENCODING          0x16
#define PBEN13_I_SPORT3_DA_O_ENCODING          0x16
#define PBEN14_I_SPORT3_DA_O_ENCODING          0x16
#define PBEN15_I_SPORT3_DA_O_ENCODING          0x16
#define PBEN16_I_SPORT3_DA_O_ENCODING          0x16
#define PBEN17_I_SPORT3_DA_O_ENCODING          0x16
#define PBEN18_I_SPORT3_DA_O_ENCODING          0x16
#define PBEN19_I_SPORT3_DA_O_ENCODING          0x16
#define PBEN20_I_SPORT3_DA_O_ENCODING          0x16

#define PBEN01_I_SPORT3_DB_O_ENCODING          0x17
#define PBEN02_I_SPORT3_DB_O_ENCODING          0x17
#define PBEN03_I_SPORT3_DB_O_ENCODING          0x17
#define PBEN04_I_SPORT3_DB_O_ENCODING          0x17
#define PBEN05_I_SPORT3_DB_O_ENCODING          0x17
#define PBEN06_I_SPORT3_DB_O_ENCODING          0x17
#define PBEN07_I_SPORT3_DB_O_ENCODING          0x17
#define PBEN08_I_SPORT3_DB_O_ENCODING          0x17
#define PBEN09_I_SPORT3_DB_O_ENCODING          0x17
#define PBEN10_I_SPORT3_DB_O_ENCODING          0x17
#define PBEN11_I_SPORT3_DB_O_ENCODING          0x17
#define PBEN12_I_SPORT3_DB_O_ENCODING          0x17
#define PBEN13_I_SPORT3_DB_O_ENCODING          0x17
#define PBEN14_I_SPORT3_DB_O_ENCODING          0x17
#define PBEN15_I_SPORT3_DB_O_ENCODING          0x17
#define PBEN16_I_SPORT3_DB_O_ENCODING          0x17
#define PBEN17_I_SPORT3_DB_O_ENCODING          0x17
#define PBEN18_I_SPORT3_DB_O_ENCODING          0x17
#define PBEN19_I_SPORT3_DB_O_ENCODING          0x17
#define PBEN20_I_SPORT3_DB_O_ENCODING          0x17

#define PBEN01_I_SPORT4_CLK_O_ENCODING         0x18
#define PBEN02_I_SPORT4_CLK_O_ENCODING         0x18
#define PBEN03_I_SPORT4_CLK_O_ENCODING         0x18
#define PBEN04_I_SPORT4_CLK_O_ENCODING         0x18
#define PBEN05_I_SPORT4_CLK_O_ENCODING         0x18
#define PBEN06_I_SPORT4_CLK_O_ENCODING         0x18
#define PBEN07_I_SPORT4_CLK_O_ENCODING         0x18
#define PBEN08_I_SPORT4_CLK_O_ENCODING         0x18
#define PBEN09_I_SPORT4_CLK_O_ENCODING         0x18
#define PBEN10_I_SPORT4_CLK_O_ENCODING         0x18
#define PBEN11_I_SPORT4_CLK_O_ENCODING         0x18
#define PBEN12_I_SPORT4_CLK_O_ENCODING         0x18
#define PBEN13_I_SPORT4_CLK_O_ENCODING         0x18
#define PBEN14_I_SPORT4_CLK_O_ENCODING         0x18
#define PBEN15_I_SPORT4_CLK_O_ENCODING         0x18
#define PBEN16_I_SPORT4_CLK_O_ENCODING         0x18
#define PBEN17_I_SPORT4_CLK_O_ENCODING         0x18
#define PBEN18_I_SPORT4_CLK_O_ENCODING         0x18
#define PBEN19_I_SPORT4_CLK_O_ENCODING         0x18
#define PBEN20_I_SPORT4_CLK_O_ENCODING         0x18

#define PBEN01_I_SPORT4_FS_O_ENCODING          0x19
#define PBEN02_I_SPORT4_FS_O_ENCODING          0x19
#define PBEN03_I_SPORT4_FS_O_ENCODING          0x19
#define PBEN04_I_SPORT4_FS_O_ENCODING          0x19
#define PBEN05_I_SPORT4_FS_O_ENCODING          0x19
#define PBEN06_I_SPORT4_FS_O_ENCODING          0x19
#define PBEN07_I_SPORT4_FS_O_ENCODING          0x19
#define PBEN08_I_SPORT4_FS_O_ENCODING          0x19
#define PBEN09_I_SPORT4_FS_O_ENCODING          0x19
#define PBEN10_I_SPORT4_FS_O_ENCODING          0x19
#define PBEN11_I_SPORT4_FS_O_ENCODING          0x19
#define PBEN12_I_SPORT4_FS_O_ENCODING          0x19
#define PBEN13_I_SPORT4_FS_O_ENCODING          0x19
#define PBEN14_I_SPORT4_FS_O_ENCODING          0x19
#define PBEN15_I_SPORT4_FS_O_ENCODING          0x19
#define PBEN16_I_SPORT4_FS_O_ENCODING          0x19
#define PBEN17_I_SPORT4_FS_O_ENCODING          0x19
#define PBEN18_I_SPORT4_FS_O_ENCODING          0x19
#define PBEN19_I_SPORT4_FS_O_ENCODING          0x19
#define PBEN20_I_SPORT4_FS_O_ENCODING          0x19

#define PBEN01_I_SPORT4_DA_O_ENCODING          0x1A
#define PBEN02_I_SPORT4_DA_O_ENCODING          0x1A
#define PBEN03_I_SPORT4_DA_O_ENCODING          0x1A
#define PBEN04_I_SPORT4_DA_O_ENCODING          0x1A
#define PBEN05_I_SPORT4_DA_O_ENCODING          0x1A
#define PBEN06_I_SPORT4_DA_O_ENCODING          0x1A
#define PBEN07_I_SPORT4_DA_O_ENCODING          0x1A
#define PBEN08_I_SPORT4_DA_O_ENCODING          0x1A
#define PBEN09_I_SPORT4_DA_O_ENCODING          0x1A
#define PBEN10_I_SPORT4_DA_O_ENCODING          0x1A
#define PBEN11_I_SPORT4_DA_O_ENCODING          0x1A
#define PBEN12_I_SPORT4_DA_O_ENCODING          0x1A
#define PBEN13_I_SPORT4_DA_O_ENCODING          0x1A
#define PBEN14_I_SPORT4_DA_O_ENCODING          0x1A
#define PBEN15_I_SPORT4_DA_O_ENCODING          0x1A
#define PBEN16_I_SPORT4_DA_O_ENCODING          0x1A
#define PBEN17_I_SPORT4_DA_O_ENCODING          0x1A
#define PBEN18_I_SPORT4_DA_O_ENCODING          0x1A
#define PBEN19_I_SPORT4_DA_O_ENCODING          0x1A
#define PBEN20_I_SPORT4_DA_O_ENCODING          0x1A

#define PBEN01_I_SPORT4_DB_O_ENCODING          0x1B
#define PBEN02_I_SPORT4_DB_O_ENCODING          0x1B
#define PBEN03_I_SPORT4_DB_O_ENCODING          0x1B
#define PBEN04_I_SPORT4_DB_O_ENCODING          0x1B
#define PBEN05_I_SPORT4_DB_O_ENCODING          0x1B
#define PBEN06_I_SPORT4_DB_O_ENCODING          0x1B
#define PBEN07_I_SPORT4_DB_O_ENCODING          0x1B
#define PBEN08_I_SPORT4_DB_O_ENCODING          0x1B
#define PBEN09_I_SPORT4_DB_O_ENCODING          0x1B
#define PBEN10_I_SPORT4_DB_O_ENCODING          0x1B
#define PBEN11_I_SPORT4_DB_O_ENCODING          0x1B
#define PBEN12_I_SPORT4_DB_O_ENCODING          0x1B
#define PBEN13_I_SPORT4_DB_O_ENCODING          0x1B
#define PBEN14_I_SPORT4_DB_O_ENCODING          0x1B
#define PBEN15_I_SPORT4_DB_O_ENCODING          0x1B
#define PBEN16_I_SPORT4_DB_O_ENCODING          0x1B
#define PBEN17_I_SPORT4_DB_O_ENCODING          0x1B
#define PBEN18_I_SPORT4_DB_O_ENCODING          0x1B
#define PBEN19_I_SPORT4_DB_O_ENCODING          0x1B
#define PBEN20_I_SPORT4_DB_O_ENCODING          0x1B

#define PBEN01_I_SPORT5_CLK_O_ENCODING         0x1C
#define PBEN02_I_SPORT5_CLK_O_ENCODING         0x1C
#define PBEN03_I_SPORT5_CLK_O_ENCODING         0x1C
#define PBEN04_I_SPORT5_CLK_O_ENCODING         0x1C
#define PBEN05_I_SPORT5_CLK_O_ENCODING         0x1C
#define PBEN06_I_SPORT5_CLK_O_ENCODING         0x1C
#define PBEN07_I_SPORT5_CLK_O_ENCODING         0x1C
#define PBEN08_I_SPORT5_CLK_O_ENCODING         0x1C
#define PBEN09_I_SPORT5_CLK_O_ENCODING         0x1C
#define PBEN10_I_SPORT5_CLK_O_ENCODING         0x1C
#define PBEN11_I_SPORT5_CLK_O_ENCODING         0x1C
#define PBEN12_I_SPORT5_CLK_O_ENCODING         0x1C
#define PBEN13_I_SPORT5_CLK_O_ENCODING         0x1C
#define PBEN14_I_SPORT5_CLK_O_ENCODING         0x1C
#define PBEN15_I_SPORT5_CLK_O_ENCODING         0x1C
#define PBEN16_I_SPORT5_CLK_O_ENCODING         0x1C
#define PBEN17_I_SPORT5_CLK_O_ENCODING         0x1C
#define PBEN18_I_SPORT5_CLK_O_ENCODING         0x1C
#define PBEN19_I_SPORT5_CLK_O_ENCODING         0x1C
#define PBEN20_I_SPORT5_CLK_O_ENCODING         0x1C

#define PBEN01_I_SPORT5_FS_O_ENCODING          0x1D
#define PBEN02_I_SPORT5_FS_O_ENCODING          0x1D
#define PBEN03_I_SPORT5_FS_O_ENCODING          0x1D
#define PBEN04_I_SPORT5_FS_O_ENCODING          0x1D
#define PBEN05_I_SPORT5_FS_O_ENCODING          0x1D
#define PBEN06_I_SPORT5_FS_O_ENCODING          0x1D
#define PBEN07_I_SPORT5_FS_O_ENCODING          0x1D
#define PBEN08_I_SPORT5_FS_O_ENCODING          0x1D
#define PBEN09_I_SPORT5_FS_O_ENCODING          0x1D
#define PBEN10_I_SPORT5_FS_O_ENCODING          0x1D
#define PBEN11_I_SPORT5_FS_O_ENCODING          0x1D
#define PBEN12_I_SPORT5_FS_O_ENCODING          0x1D
#define PBEN13_I_SPORT5_FS_O_ENCODING          0x1D
#define PBEN14_I_SPORT5_FS_O_ENCODING          0x1D
#define PBEN15_I_SPORT5_FS_O_ENCODING          0x1D
#define PBEN16_I_SPORT5_FS_O_ENCODING          0x1D
#define PBEN17_I_SPORT5_FS_O_ENCODING          0x1D
#define PBEN18_I_SPORT5_FS_O_ENCODING          0x1D
#define PBEN19_I_SPORT5_FS_O_ENCODING          0x1D
#define PBEN20_I_SPORT5_FS_O_ENCODING          0x1D

#define PBEN01_I_SPORT5_DA_O_ENCODING          0x1E
#define PBEN02_I_SPORT5_DA_O_ENCODING          0x1E
#define PBEN03_I_SPORT5_DA_O_ENCODING          0x1E
#define PBEN04_I_SPORT5_DA_O_ENCODING          0x1E
#define PBEN05_I_SPORT5_DA_O_ENCODING          0x1E
#define PBEN06_I_SPORT5_DA_O_ENCODING          0x1E
#define PBEN07_I_SPORT5_DA_O_ENCODING          0x1E
#define PBEN08_I_SPORT5_DA_O_ENCODING          0x1E
#define PBEN09_I_SPORT5_DA_O_ENCODING          0x1E
#define PBEN10_I_SPORT5_DA_O_ENCODING          0x1E
#define PBEN11_I_SPORT5_DA_O_ENCODING          0x1E
#define PBEN12_I_SPORT5_DA_O_ENCODING          0x1E
#define PBEN13_I_SPORT5_DA_O_ENCODING          0x1E
#define PBEN14_I_SPORT5_DA_O_ENCODING          0x1E
#define PBEN15_I_SPORT5_DA_O_ENCODING          0x1E
#define PBEN16_I_SPORT5_DA_O_ENCODING          0x1E
#define PBEN17_I_SPORT5_DA_O_ENCODING          0x1E
#define PBEN18_I_SPORT5_DA_O_ENCODING          0x1E
#define PBEN19_I_SPORT5_DA_O_ENCODING          0x1E
#define PBEN20_I_SPORT5_DA_O_ENCODING          0x1E

#define PBEN01_I_SPORT5_DB_O_ENCODING          0x1F
#define PBEN02_I_SPORT5_DB_O_ENCODING          0x1F
#define PBEN03_I_SPORT5_DB_O_ENCODING          0x1F
#define PBEN04_I_SPORT5_DB_O_ENCODING          0x1F
#define PBEN05_I_SPORT5_DB_O_ENCODING          0x1F
#define PBEN06_I_SPORT5_DB_O_ENCODING          0x1F
#define PBEN07_I_SPORT5_DB_O_ENCODING          0x1F
#define PBEN08_I_SPORT5_DB_O_ENCODING          0x1F
#define PBEN09_I_SPORT5_DB_O_ENCODING          0x1F
#define PBEN10_I_SPORT5_DB_O_ENCODING          0x1F
#define PBEN11_I_SPORT5_DB_O_ENCODING          0x1F
#define PBEN12_I_SPORT5_DB_O_ENCODING          0x1F
#define PBEN13_I_SPORT5_DB_O_ENCODING          0x1F
#define PBEN14_I_SPORT5_DB_O_ENCODING          0x1F
#define PBEN15_I_SPORT5_DB_O_ENCODING          0x1F
#define PBEN16_I_SPORT5_DB_O_ENCODING          0x1F
#define PBEN17_I_SPORT5_DB_O_ENCODING          0x1F
#define PBEN18_I_SPORT5_DB_O_ENCODING          0x1F
#define PBEN19_I_SPORT5_DB_O_ENCODING          0x1F
#define PBEN20_I_SPORT5_DB_O_ENCODING          0x1F

#define PBEN01_I_TIMER0_O_ENCODING             0x20
#define PBEN02_I_TIMER0_O_ENCODING             0x20
#define PBEN03_I_TIMER0_O_ENCODING             0x20
#define PBEN04_I_TIMER0_O_ENCODING             0x20
#define PBEN05_I_TIMER0_O_ENCODING             0x20
#define PBEN06_I_TIMER0_O_ENCODING             0x20
#define PBEN07_I_TIMER0_O_ENCODING             0x20
#define PBEN08_I_TIMER0_O_ENCODING             0x20
#define PBEN09_I_TIMER0_O_ENCODING             0x20
#define PBEN10_I_TIMER0_O_ENCODING             0x20
#define PBEN11_I_TIMER0_O_ENCODING             0x20
#define PBEN12_I_TIMER0_O_ENCODING             0x20
#define PBEN13_I_TIMER0_O_ENCODING             0x20
#define PBEN14_I_TIMER0_O_ENCODING             0x20
#define PBEN15_I_TIMER0_O_ENCODING             0x20
#define PBEN16_I_TIMER0_O_ENCODING             0x20
#define PBEN17_I_TIMER0_O_ENCODING             0x20
#define PBEN18_I_TIMER0_O_ENCODING             0x20
#define PBEN19_I_TIMER0_O_ENCODING             0x20
#define PBEN20_I_TIMER0_O_ENCODING             0x20

#define PBEN01_I_TIMER1_O_ENCODING             0x21
#define PBEN02_I_TIMER1_O_ENCODING             0x21
#define PBEN03_I_TIMER1_O_ENCODING             0x21
#define PBEN04_I_TIMER1_O_ENCODING             0x21
#define PBEN05_I_TIMER1_O_ENCODING             0x21
#define PBEN06_I_TIMER1_O_ENCODING             0x21
#define PBEN07_I_TIMER1_O_ENCODING             0x21
#define PBEN08_I_TIMER1_O_ENCODING             0x21
#define PBEN09_I_TIMER1_O_ENCODING             0x21
#define PBEN10_I_TIMER1_O_ENCODING             0x21
#define PBEN11_I_TIMER1_O_ENCODING             0x21
#define PBEN12_I_TIMER1_O_ENCODING             0x21
#define PBEN13_I_TIMER1_O_ENCODING             0x21
#define PBEN14_I_TIMER1_O_ENCODING             0x21
#define PBEN15_I_TIMER1_O_ENCODING             0x21
#define PBEN16_I_TIMER1_O_ENCODING             0x21
#define PBEN17_I_TIMER1_O_ENCODING             0x21
#define PBEN18_I_TIMER1_O_ENCODING             0x21
#define PBEN19_I_TIMER1_O_ENCODING             0x21
#define PBEN20_I_TIMER1_O_ENCODING             0x21

#define PBEN01_I_TIMER2_O_ENCODING             0x22
#define PBEN02_I_TIMER2_O_ENCODING             0x22
#define PBEN03_I_TIMER2_O_ENCODING             0x22
#define PBEN04_I_TIMER2_O_ENCODING             0x22
#define PBEN05_I_TIMER2_O_ENCODING             0x22
#define PBEN06_I_TIMER2_O_ENCODING             0x22
#define PBEN07_I_TIMER2_O_ENCODING             0x22
#define PBEN08_I_TIMER2_O_ENCODING             0x22
#define PBEN09_I_TIMER2_O_ENCODING             0x22
#define PBEN10_I_TIMER2_O_ENCODING             0x22
#define PBEN11_I_TIMER2_O_ENCODING             0x22
#define PBEN12_I_TIMER2_O_ENCODING             0x22
#define PBEN13_I_TIMER2_O_ENCODING             0x22
#define PBEN14_I_TIMER2_O_ENCODING             0x22
#define PBEN15_I_TIMER2_O_ENCODING             0x22
#define PBEN16_I_TIMER2_O_ENCODING             0x22
#define PBEN17_I_TIMER2_O_ENCODING             0x22
#define PBEN18_I_TIMER2_O_ENCODING             0x22
#define PBEN19_I_TIMER2_O_ENCODING             0x22
#define PBEN20_I_TIMER2_O_ENCODING             0x22

#define PBEN01_I_FLAG10_O_ENCODING             0x23
#define PBEN02_I_FLAG10_O_ENCODING             0x23
#define PBEN03_I_FLAG10_O_ENCODING             0x23
#define PBEN04_I_FLAG10_O_ENCODING             0x23
#define PBEN05_I_FLAG10_O_ENCODING             0x23
#define PBEN06_I_FLAG10_O_ENCODING             0x23
#define PBEN07_I_FLAG10_O_ENCODING             0x23
#define PBEN08_I_FLAG10_O_ENCODING             0x23
#define PBEN09_I_FLAG10_O_ENCODING             0x23
#define PBEN10_I_FLAG10_O_ENCODING             0x23
#define PBEN11_I_FLAG10_O_ENCODING             0x23
#define PBEN12_I_FLAG10_O_ENCODING             0x23
#define PBEN13_I_FLAG10_O_ENCODING             0x23
#define PBEN14_I_FLAG10_O_ENCODING             0x23
#define PBEN15_I_FLAG10_O_ENCODING             0x23
#define PBEN16_I_FLAG10_O_ENCODING             0x23
#define PBEN17_I_FLAG10_O_ENCODING             0x23
#define PBEN18_I_FLAG10_O_ENCODING             0x23
#define PBEN19_I_FLAG10_O_ENCODING             0x23
#define PBEN20_I_FLAG10_O_ENCODING             0x23

#define PBEN01_I_FLAG11_O_ENCODING             0x24
#define PBEN02_I_FLAG11_O_ENCODING             0x24
#define PBEN03_I_FLAG11_O_ENCODING             0x24
#define PBEN04_I_FLAG11_O_ENCODING             0x24
#define PBEN05_I_FLAG11_O_ENCODING             0x24
#define PBEN06_I_FLAG11_O_ENCODING             0x24
#define PBEN07_I_FLAG11_O_ENCODING             0x24
#define PBEN08_I_FLAG11_O_ENCODING             0x24
#define PBEN09_I_FLAG11_O_ENCODING             0x24
#define PBEN10_I_FLAG11_O_ENCODING             0x24
#define PBEN11_I_FLAG11_O_ENCODING             0x24
#define PBEN12_I_FLAG11_O_ENCODING             0x24
#define PBEN13_I_FLAG11_O_ENCODING             0x24
#define PBEN14_I_FLAG11_O_ENCODING             0x24
#define PBEN15_I_FLAG11_O_ENCODING             0x24
#define PBEN16_I_FLAG11_O_ENCODING             0x24
#define PBEN17_I_FLAG11_O_ENCODING             0x24
#define PBEN18_I_FLAG11_O_ENCODING             0x24
#define PBEN19_I_FLAG11_O_ENCODING             0x24
#define PBEN20_I_FLAG11_O_ENCODING             0x24

#define PBEN01_I_FLAG12_O_ENCODING             0x25
#define PBEN02_I_FLAG12_O_ENCODING             0x25
#define PBEN03_I_FLAG12_O_ENCODING             0x25
#define PBEN04_I_FLAG12_O_ENCODING             0x25
#define PBEN05_I_FLAG12_O_ENCODING             0x25
#define PBEN06_I_FLAG12_O_ENCODING             0x25
#define PBEN07_I_FLAG12_O_ENCODING             0x25
#define PBEN08_I_FLAG12_O_ENCODING             0x25
#define PBEN09_I_FLAG12_O_ENCODING             0x25
#define PBEN10_I_FLAG12_O_ENCODING             0x25
#define PBEN11_I_FLAG12_O_ENCODING             0x25
#define PBEN12_I_FLAG12_O_ENCODING             0x25
#define PBEN13_I_FLAG12_O_ENCODING             0x25
#define PBEN14_I_FLAG12_O_ENCODING             0x25
#define PBEN15_I_FLAG12_O_ENCODING             0x25
#define PBEN16_I_FLAG12_O_ENCODING             0x25
#define PBEN17_I_FLAG12_O_ENCODING             0x25
#define PBEN18_I_FLAG12_O_ENCODING             0x25
#define PBEN19_I_FLAG12_O_ENCODING             0x25
#define PBEN20_I_FLAG12_O_ENCODING             0x25

#define PBEN01_I_FLAG13_O_ENCODING             0x26
#define PBEN02_I_FLAG13_O_ENCODING             0x26
#define PBEN03_I_FLAG13_O_ENCODING             0x26
#define PBEN04_I_FLAG13_O_ENCODING             0x26
#define PBEN05_I_FLAG13_O_ENCODING             0x26
#define PBEN06_I_FLAG13_O_ENCODING             0x26
#define PBEN07_I_FLAG13_O_ENCODING             0x26
#define PBEN08_I_FLAG13_O_ENCODING             0x26
#define PBEN09_I_FLAG13_O_ENCODING             0x26
#define PBEN10_I_FLAG13_O_ENCODING             0x26
#define PBEN11_I_FLAG13_O_ENCODING             0x26
#define PBEN12_I_FLAG13_O_ENCODING             0x26
#define PBEN13_I_FLAG13_O_ENCODING             0x26
#define PBEN14_I_FLAG13_O_ENCODING             0x26
#define PBEN15_I_FLAG13_O_ENCODING             0x26
#define PBEN16_I_FLAG13_O_ENCODING             0x26
#define PBEN17_I_FLAG13_O_ENCODING             0x26
#define PBEN18_I_FLAG13_O_ENCODING             0x26
#define PBEN19_I_FLAG13_O_ENCODING             0x26
#define PBEN20_I_FLAG13_O_ENCODING             0x26

#define PBEN01_I_FLAG14_O_ENCODING             0x27
#define PBEN02_I_FLAG14_O_ENCODING             0x27
#define PBEN03_I_FLAG14_O_ENCODING             0x27
#define PBEN04_I_FLAG14_O_ENCODING             0x27
#define PBEN05_I_FLAG14_O_ENCODING             0x27
#define PBEN06_I_FLAG14_O_ENCODING             0x27
#define PBEN07_I_FLAG14_O_ENCODING             0x27
#define PBEN08_I_FLAG14_O_ENCODING             0x27
#define PBEN09_I_FLAG14_O_ENCODING             0x27
#define PBEN10_I_FLAG14_O_ENCODING             0x27
#define PBEN11_I_FLAG14_O_ENCODING             0x27
#define PBEN12_I_FLAG14_O_ENCODING             0x27
#define PBEN13_I_FLAG14_O_ENCODING             0x27
#define PBEN14_I_FLAG14_O_ENCODING             0x27
#define PBEN15_I_FLAG14_O_ENCODING             0x27
#define PBEN16_I_FLAG14_O_ENCODING             0x27
#define PBEN17_I_FLAG14_O_ENCODING             0x27
#define PBEN18_I_FLAG14_O_ENCODING             0x27
#define PBEN19_I_FLAG14_O_ENCODING             0x27
#define PBEN20_I_FLAG14_O_ENCODING             0x27

#define PBEN01_I_FLAG15_O_ENCODING             0x28
#define PBEN02_I_FLAG15_O_ENCODING             0x28
#define PBEN03_I_FLAG15_O_ENCODING             0x28
#define PBEN04_I_FLAG15_O_ENCODING             0x28
#define PBEN05_I_FLAG15_O_ENCODING             0x28
#define PBEN06_I_FLAG15_O_ENCODING             0x28
#define PBEN07_I_FLAG15_O_ENCODING             0x28
#define PBEN08_I_FLAG15_O_ENCODING             0x28
#define PBEN09_I_FLAG15_O_ENCODING             0x28
#define PBEN10_I_FLAG15_O_ENCODING             0x28
#define PBEN11_I_FLAG15_O_ENCODING             0x28
#define PBEN12_I_FLAG15_O_ENCODING             0x28
#define PBEN13_I_FLAG15_O_ENCODING             0x28
#define PBEN14_I_FLAG15_O_ENCODING             0x28
#define PBEN15_I_FLAG15_O_ENCODING             0x28
#define PBEN16_I_FLAG15_O_ENCODING             0x28
#define PBEN17_I_FLAG15_O_ENCODING             0x28
#define PBEN18_I_FLAG15_O_ENCODING             0x28
#define PBEN19_I_FLAG15_O_ENCODING             0x28
#define PBEN20_I_FLAG15_O_ENCODING             0x28



//------------------------------------------------------------------------------
//  Group F: Register associations
//------------------------------------------------------------------------------



#define PBEN01_I_LOW_REG                  0x2478   /* SRU_PINEN0 */
#define PBEN02_I_LOW_REG                  0x2478   /* SRU_PINEN0 */
#define PBEN03_I_LOW_REG                  0x2478   /* SRU_PINEN0 */
#define PBEN04_I_LOW_REG                  0x2478   /* SRU_PINEN0 */
#define PBEN05_I_LOW_REG                  0x2478   /* SRU_PINEN0 */
#define PBEN06_I_LOW_REG                  0x2479   /* SRU_PINEN1 */
#define PBEN07_I_LOW_REG                  0x2479   /* SRU_PINEN1 */
#define PBEN08_I_LOW_REG                  0x2479   /* SRU_PINEN1 */
#define PBEN09_I_LOW_REG                  0x2479   /* SRU_PINEN1 */
#define PBEN10_I_LOW_REG                  0x2479   /* SRU_PINEN1 */
#define PBEN11_I_LOW_REG                  0x247A   /* SRU_PINEN2 */
#define PBEN12_I_LOW_REG                  0x247A   /* SRU_PINEN2 */
#define PBEN13_I_LOW_REG                  0x247A   /* SRU_PINEN2 */
#define PBEN14_I_LOW_REG                  0x247A   /* SRU_PINEN2 */
#define PBEN15_I_LOW_REG                  0x247A   /* SRU_PINEN2 */
#define PBEN16_I_LOW_REG                  0x247B   /* SRU_PINEN3 */
#define PBEN17_I_LOW_REG                  0x247B   /* SRU_PINEN3 */
#define PBEN18_I_LOW_REG                  0x247B   /* SRU_PINEN3 */
#define PBEN19_I_LOW_REG                  0x247B   /* SRU_PINEN3 */
#define PBEN20_I_LOW_REG                  0x247B   /* SRU_PINEN3 */

#define PBEN01_I_HIGH_REG                 0x2478   /* SRU_PINEN0 */
#define PBEN02_I_HIGH_REG                 0x2478   /* SRU_PINEN0 */
#define PBEN03_I_HIGH_REG                 0x2478   /* SRU_PINEN0 */
#define PBEN04_I_HIGH_REG                 0x2478   /* SRU_PINEN0 */
#define PBEN05_I_HIGH_REG                 0x2478   /* SRU_PINEN0 */
#define PBEN06_I_HIGH_REG                 0x2479   /* SRU_PINEN1 */
#define PBEN07_I_HIGH_REG                 0x2479   /* SRU_PINEN1 */
#define PBEN08_I_HIGH_REG                 0x2479   /* SRU_PINEN1 */
#define PBEN09_I_HIGH_REG                 0x2479   /* SRU_PINEN1 */
#define PBEN10_I_HIGH_REG                 0x2479   /* SRU_PINEN1 */
#define PBEN11_I_HIGH_REG                 0x247A   /* SRU_PINEN2 */
#define PBEN12_I_HIGH_REG                 0x247A   /* SRU_PINEN2 */
#define PBEN13_I_HIGH_REG                 0x247A   /* SRU_PINEN2 */
#define PBEN14_I_HIGH_REG                 0x247A   /* SRU_PINEN2 */
#define PBEN15_I_HIGH_REG                 0x247A   /* SRU_PINEN2 */
#define PBEN16_I_HIGH_REG                 0x247B   /* SRU_PINEN3 */
#define PBEN17_I_HIGH_REG                 0x247B   /* SRU_PINEN3 */
#define PBEN18_I_HIGH_REG                 0x247B   /* SRU_PINEN3 */
#define PBEN19_I_HIGH_REG                 0x247B   /* SRU_PINEN3 */
#define PBEN20_I_HIGH_REG                 0x247B   /* SRU_PINEN3 */

#define PBEN01_I_LOW_O_REG           0x2478   /* SRU_PINEN0 */
#define PBEN02_I_LOW_O_REG           0x2478   /* SRU_PINEN0 */
#define PBEN03_I_LOW_O_REG           0x2478   /* SRU_PINEN0 */
#define PBEN04_I_LOW_O_REG           0x2478   /* SRU_PINEN0 */
#define PBEN05_I_LOW_O_REG           0x2478   /* SRU_PINEN0 */
#define PBEN06_I_LOW_O_REG           0x2479   /* SRU_PINEN1 */
#define PBEN07_I_LOW_O_REG           0x2479   /* SRU_PINEN1 */
#define PBEN08_I_LOW_O_REG           0x2479   /* SRU_PINEN1 */
#define PBEN09_I_LOW_O_REG           0x2479   /* SRU_PINEN1 */
#define PBEN10_I_LOW_O_REG           0x2479   /* SRU_PINEN1 */
#define PBEN11_I_LOW_O_REG           0x247A   /* SRU_PINEN2 */
#define PBEN12_I_LOW_O_REG           0x247A   /* SRU_PINEN2 */
#define PBEN13_I_LOW_O_REG           0x247A   /* SRU_PINEN2 */
#define PBEN14_I_LOW_O_REG           0x247A   /* SRU_PINEN2 */
#define PBEN15_I_LOW_O_REG           0x247A   /* SRU_PINEN2 */
#define PBEN16_I_LOW_O_REG           0x247B   /* SRU_PINEN3 */
#define PBEN17_I_LOW_O_REG           0x247B   /* SRU_PINEN3 */
#define PBEN18_I_LOW_O_REG           0x247B   /* SRU_PINEN3 */
#define PBEN19_I_LOW_O_REG           0x247B   /* SRU_PINEN3 */
#define PBEN20_I_LOW_O_REG           0x247B   /* SRU_PINEN3 */

#define PBEN01_I_HIGH_O_REG          0x2478   /* SRU_PINEN0 */
#define PBEN02_I_HIGH_O_REG          0x2478   /* SRU_PINEN0 */
#define PBEN03_I_HIGH_O_REG          0x2478   /* SRU_PINEN0 */
#define PBEN04_I_HIGH_O_REG          0x2478   /* SRU_PINEN0 */
#define PBEN05_I_HIGH_O_REG          0x2478   /* SRU_PINEN0 */
#define PBEN06_I_HIGH_O_REG          0x2479   /* SRU_PINEN1 */
#define PBEN07_I_HIGH_O_REG          0x2479   /* SRU_PINEN1 */
#define PBEN08_I_HIGH_O_REG          0x2479   /* SRU_PINEN1 */
#define PBEN09_I_HIGH_O_REG          0x2479   /* SRU_PINEN1 */
#define PBEN10_I_HIGH_O_REG          0x2479   /* SRU_PINEN1 */
#define PBEN11_I_HIGH_O_REG          0x247A   /* SRU_PINEN2 */
#define PBEN12_I_HIGH_O_REG          0x247A   /* SRU_PINEN2 */
#define PBEN13_I_HIGH_O_REG          0x247A   /* SRU_PINEN2 */
#define PBEN14_I_HIGH_O_REG          0x247A   /* SRU_PINEN2 */
#define PBEN15_I_HIGH_O_REG          0x247A   /* SRU_PINEN2 */
#define PBEN16_I_HIGH_O_REG          0x247B   /* SRU_PINEN3 */
#define PBEN17_I_HIGH_O_REG          0x247B   /* SRU_PINEN3 */
#define PBEN18_I_HIGH_O_REG          0x247B   /* SRU_PINEN3 */
#define PBEN19_I_HIGH_O_REG          0x247B   /* SRU_PINEN3 */
#define PBEN20_I_HIGH_O_REG          0x247B   /* SRU_PINEN3 */

#define PBEN01_I_MISCA0_O_REG   0x2478   /* SRU_PINEN0 */
#define PBEN02_I_MISCA0_O_REG   0x2478   /* SRU_PINEN0 */
#define PBEN03_I_MISCA0_O_REG   0x2478   /* SRU_PINEN0 */
#define PBEN04_I_MISCA0_O_REG   0x2478   /* SRU_PINEN0 */
#define PBEN05_I_MISCA0_O_REG   0x2478   /* SRU_PINEN0 */
#define PBEN06_I_MISCA0_O_REG   0x2479   /* SRU_PINEN1 */
#define PBEN07_I_MISCA0_O_REG   0x2479   /* SRU_PINEN1 */
#define PBEN08_I_MISCA0_O_REG   0x2479   /* SRU_PINEN1 */
#define PBEN09_I_MISCA0_O_REG   0x2479   /* SRU_PINEN1 */
#define PBEN10_I_MISCA0_O_REG   0x2479   /* SRU_PINEN1 */
#define PBEN11_I_MISCA0_O_REG   0x247A   /* SRU_PINEN2 */
#define PBEN12_I_MISCA0_O_REG   0x247A   /* SRU_PINEN2 */
#define PBEN13_I_MISCA0_O_REG   0x247A   /* SRU_PINEN2 */
#define PBEN14_I_MISCA0_O_REG   0x247A   /* SRU_PINEN2 */
#define PBEN15_I_MISCA0_O_REG   0x247A   /* SRU_PINEN2 */
#define PBEN16_I_MISCA0_O_REG   0x247B   /* SRU_PINEN3 */
#define PBEN17_I_MISCA0_O_REG   0x247B   /* SRU_PINEN3 */
#define PBEN18_I_MISCA0_O_REG   0x247B   /* SRU_PINEN3 */
#define PBEN19_I_MISCA0_O_REG   0x247B   /* SRU_PINEN3 */
#define PBEN20_I_MISCA0_O_REG   0x247B   /* SRU_PINEN3 */

#define PBEN01_I_MISCA1_O_REG   0x2478   /* SRU_PINEN0 */
#define PBEN02_I_MISCA1_O_REG   0x2478   /* SRU_PINEN0 */
#define PBEN03_I_MISCA1_O_REG   0x2478   /* SRU_PINEN0 */
#define PBEN04_I_MISCA1_O_REG   0x2478   /* SRU_PINEN0 */
#define PBEN05_I_MISCA1_O_REG   0x2478   /* SRU_PINEN0 */
#define PBEN06_I_MISCA1_O_REG   0x2479   /* SRU_PINEN1 */
#define PBEN07_I_MISCA1_O_REG   0x2479   /* SRU_PINEN1 */
#define PBEN08_I_MISCA1_O_REG   0x2479   /* SRU_PINEN1 */
#define PBEN09_I_MISCA1_O_REG   0x2479   /* SRU_PINEN1 */
#define PBEN10_I_MISCA1_O_REG   0x2479   /* SRU_PINEN1 */
#define PBEN11_I_MISCA1_O_REG   0x247A   /* SRU_PINEN2 */
#define PBEN12_I_MISCA1_O_REG   0x247A   /* SRU_PINEN2 */
#define PBEN13_I_MISCA1_O_REG   0x247A   /* SRU_PINEN2 */
#define PBEN14_I_MISCA1_O_REG   0x247A   /* SRU_PINEN2 */
#define PBEN15_I_MISCA1_O_REG   0x247A   /* SRU_PINEN2 */
#define PBEN16_I_MISCA1_O_REG   0x247B   /* SRU_PINEN3 */
#define PBEN17_I_MISCA1_O_REG   0x247B   /* SRU_PINEN3 */
#define PBEN18_I_MISCA1_O_REG   0x247B   /* SRU_PINEN3 */
#define PBEN19_I_MISCA1_O_REG   0x247B   /* SRU_PINEN3 */
#define PBEN20_I_MISCA1_O_REG   0x247B   /* SRU_PINEN3 */

#define PBEN01_I_MISCA2_O_REG   0x2478   /* SRU_PINEN0 */
#define PBEN02_I_MISCA2_O_REG   0x2478   /* SRU_PINEN0 */
#define PBEN03_I_MISCA2_O_REG   0x2478   /* SRU_PINEN0 */
#define PBEN04_I_MISCA2_O_REG   0x2478   /* SRU_PINEN0 */
#define PBEN05_I_MISCA2_O_REG   0x2478   /* SRU_PINEN0 */
#define PBEN06_I_MISCA2_O_REG   0x2479   /* SRU_PINEN1 */
#define PBEN07_I_MISCA2_O_REG   0x2479   /* SRU_PINEN1 */
#define PBEN08_I_MISCA2_O_REG   0x2479   /* SRU_PINEN1 */
#define PBEN09_I_MISCA2_O_REG   0x2479   /* SRU_PINEN1 */
#define PBEN10_I_MISCA2_O_REG   0x2479   /* SRU_PINEN1 */
#define PBEN11_I_MISCA2_O_REG   0x247A   /* SRU_PINEN2 */
#define PBEN12_I_MISCA2_O_REG   0x247A   /* SRU_PINEN2 */
#define PBEN13_I_MISCA2_O_REG   0x247A   /* SRU_PINEN2 */
#define PBEN14_I_MISCA2_O_REG   0x247A   /* SRU_PINEN2 */
#define PBEN15_I_MISCA2_O_REG   0x247A   /* SRU_PINEN2 */
#define PBEN16_I_MISCA2_O_REG   0x247B   /* SRU_PINEN3 */
#define PBEN17_I_MISCA2_O_REG   0x247B   /* SRU_PINEN3 */
#define PBEN18_I_MISCA2_O_REG   0x247B   /* SRU_PINEN3 */
#define PBEN19_I_MISCA2_O_REG   0x247B   /* SRU_PINEN3 */
#define PBEN20_I_MISCA2_O_REG   0x247B   /* SRU_PINEN3 */

#define PBEN01_I_MISCA3_O_REG   0x2478   /* SRU_PINEN0 */
#define PBEN02_I_MISCA3_O_REG   0x2478   /* SRU_PINEN0 */
#define PBEN03_I_MISCA3_O_REG   0x2478   /* SRU_PINEN0 */
#define PBEN04_I_MISCA3_O_REG   0x2478   /* SRU_PINEN0 */
#define PBEN05_I_MISCA3_O_REG   0x2478   /* SRU_PINEN0 */
#define PBEN06_I_MISCA3_O_REG   0x2479   /* SRU_PINEN1 */
#define PBEN07_I_MISCA3_O_REG   0x2479   /* SRU_PINEN1 */
#define PBEN08_I_MISCA3_O_REG   0x2479   /* SRU_PINEN1 */
#define PBEN09_I_MISCA3_O_REG   0x2479   /* SRU_PINEN1 */
#define PBEN10_I_MISCA3_O_REG   0x2479   /* SRU_PINEN1 */
#define PBEN11_I_MISCA3_O_REG   0x247A   /* SRU_PINEN2 */
#define PBEN12_I_MISCA3_O_REG   0x247A   /* SRU_PINEN2 */
#define PBEN13_I_MISCA3_O_REG   0x247A   /* SRU_PINEN2 */
#define PBEN14_I_MISCA3_O_REG   0x247A   /* SRU_PINEN2 */
#define PBEN15_I_MISCA3_O_REG   0x247A   /* SRU_PINEN2 */
#define PBEN16_I_MISCA3_O_REG   0x247B   /* SRU_PINEN3 */
#define PBEN17_I_MISCA3_O_REG   0x247B   /* SRU_PINEN3 */
#define PBEN18_I_MISCA3_O_REG   0x247B   /* SRU_PINEN3 */
#define PBEN19_I_MISCA3_O_REG   0x247B   /* SRU_PINEN3 */
#define PBEN20_I_MISCA3_O_REG   0x247B   /* SRU_PINEN3 */

#define PBEN01_I_MISCA4_O_REG   0x2478   /* SRU_PINEN0 */
#define PBEN02_I_MISCA4_O_REG   0x2478   /* SRU_PINEN0 */
#define PBEN03_I_MISCA4_O_REG   0x2478   /* SRU_PINEN0 */
#define PBEN04_I_MISCA4_O_REG   0x2478   /* SRU_PINEN0 */
#define PBEN05_I_MISCA4_O_REG   0x2478   /* SRU_PINEN0 */
#define PBEN06_I_MISCA4_O_REG   0x2479   /* SRU_PINEN1 */
#define PBEN07_I_MISCA4_O_REG   0x2479   /* SRU_PINEN1 */
#define PBEN08_I_MISCA4_O_REG   0x2479   /* SRU_PINEN1 */
#define PBEN09_I_MISCA4_O_REG   0x2479   /* SRU_PINEN1 */
#define PBEN10_I_MISCA4_O_REG   0x2479   /* SRU_PINEN1 */
#define PBEN11_I_MISCA4_O_REG   0x247A   /* SRU_PINEN2 */
#define PBEN12_I_MISCA4_O_REG   0x247A   /* SRU_PINEN2 */
#define PBEN13_I_MISCA4_O_REG   0x247A   /* SRU_PINEN2 */
#define PBEN14_I_MISCA4_O_REG   0x247A   /* SRU_PINEN2 */
#define PBEN15_I_MISCA4_O_REG   0x247A   /* SRU_PINEN2 */
#define PBEN16_I_MISCA4_O_REG   0x247B   /* SRU_PINEN3 */
#define PBEN17_I_MISCA4_O_REG   0x247B   /* SRU_PINEN3 */
#define PBEN18_I_MISCA4_O_REG   0x247B   /* SRU_PINEN3 */
#define PBEN19_I_MISCA4_O_REG   0x247B   /* SRU_PINEN3 */
#define PBEN20_I_MISCA4_O_REG   0x247B   /* SRU_PINEN3 */

#define PBEN01_I_MISCA5_O_REG   0x2478   /* SRU_PINEN0 */
#define PBEN02_I_MISCA5_O_REG   0x2478   /* SRU_PINEN0 */
#define PBEN03_I_MISCA5_O_REG   0x2478   /* SRU_PINEN0 */
#define PBEN04_I_MISCA5_O_REG   0x2478   /* SRU_PINEN0 */
#define PBEN05_I_MISCA5_O_REG   0x2478   /* SRU_PINEN0 */
#define PBEN06_I_MISCA5_O_REG   0x2479   /* SRU_PINEN1 */
#define PBEN07_I_MISCA5_O_REG   0x2479   /* SRU_PINEN1 */
#define PBEN08_I_MISCA5_O_REG   0x2479   /* SRU_PINEN1 */
#define PBEN09_I_MISCA5_O_REG   0x2479   /* SRU_PINEN1 */
#define PBEN10_I_MISCA5_O_REG   0x2479   /* SRU_PINEN1 */
#define PBEN11_I_MISCA5_O_REG   0x247A   /* SRU_PINEN2 */
#define PBEN12_I_MISCA5_O_REG   0x247A   /* SRU_PINEN2 */
#define PBEN13_I_MISCA5_O_REG   0x247A   /* SRU_PINEN2 */
#define PBEN14_I_MISCA5_O_REG   0x247A   /* SRU_PINEN2 */
#define PBEN15_I_MISCA5_O_REG   0x247A   /* SRU_PINEN2 */
#define PBEN16_I_MISCA5_O_REG   0x247B   /* SRU_PINEN3 */
#define PBEN17_I_MISCA5_O_REG   0x247B   /* SRU_PINEN3 */
#define PBEN18_I_MISCA5_O_REG   0x247B   /* SRU_PINEN3 */
#define PBEN19_I_MISCA5_O_REG   0x247B   /* SRU_PINEN3 */
#define PBEN20_I_MISCA5_O_REG   0x247B   /* SRU_PINEN3 */

#define PBEN01_I_SPORT0_CLK_O_REG    0x2478   /* SRU_PINEN0 */
#define PBEN02_I_SPORT0_CLK_O_REG    0x2478   /* SRU_PINEN0 */
#define PBEN03_I_SPORT0_CLK_O_REG    0x2478   /* SRU_PINEN0 */
#define PBEN04_I_SPORT0_CLK_O_REG    0x2478   /* SRU_PINEN0 */
#define PBEN05_I_SPORT0_CLK_O_REG    0x2478   /* SRU_PINEN0 */
#define PBEN06_I_SPORT0_CLK_O_REG    0x2479   /* SRU_PINEN1 */
#define PBEN07_I_SPORT0_CLK_O_REG    0x2479   /* SRU_PINEN1 */
#define PBEN08_I_SPORT0_CLK_O_REG    0x2479   /* SRU_PINEN1 */
#define PBEN09_I_SPORT0_CLK_O_REG    0x2479   /* SRU_PINEN1 */
#define PBEN10_I_SPORT0_CLK_O_REG    0x2479   /* SRU_PINEN1 */
#define PBEN11_I_SPORT0_CLK_O_REG    0x247A   /* SRU_PINEN2 */
#define PBEN12_I_SPORT0_CLK_O_REG    0x247A   /* SRU_PINEN2 */
#define PBEN13_I_SPORT0_CLK_O_REG    0x247A   /* SRU_PINEN2 */
#define PBEN14_I_SPORT0_CLK_O_REG    0x247A   /* SRU_PINEN2 */
#define PBEN15_I_SPORT0_CLK_O_REG    0x247A   /* SRU_PINEN2 */
#define PBEN16_I_SPORT0_CLK_O_REG    0x247B   /* SRU_PINEN3 */
#define PBEN17_I_SPORT0_CLK_O_REG    0x247B   /* SRU_PINEN3 */
#define PBEN18_I_SPORT0_CLK_O_REG    0x247B   /* SRU_PINEN3 */
#define PBEN19_I_SPORT0_CLK_O_REG    0x247B   /* SRU_PINEN3 */
#define PBEN20_I_SPORT0_CLK_O_REG    0x247B   /* SRU_PINEN3 */

#define PBEN01_I_SPORT0_FS_O_REG     0x2478   /* SRU_PINEN0 */
#define PBEN02_I_SPORT0_FS_O_REG     0x2478   /* SRU_PINEN0 */
#define PBEN03_I_SPORT0_FS_O_REG     0x2478   /* SRU_PINEN0 */
#define PBEN04_I_SPORT0_FS_O_REG     0x2478   /* SRU_PINEN0 */
#define PBEN05_I_SPORT0_FS_O_REG     0x2478   /* SRU_PINEN0 */
#define PBEN06_I_SPORT0_FS_O_REG     0x2479   /* SRU_PINEN1 */
#define PBEN07_I_SPORT0_FS_O_REG     0x2479   /* SRU_PINEN1 */
#define PBEN08_I_SPORT0_FS_O_REG     0x2479   /* SRU_PINEN1 */
#define PBEN09_I_SPORT0_FS_O_REG     0x2479   /* SRU_PINEN1 */
#define PBEN10_I_SPORT0_FS_O_REG     0x2479   /* SRU_PINEN1 */
#define PBEN11_I_SPORT0_FS_O_REG     0x247A   /* SRU_PINEN2 */
#define PBEN12_I_SPORT0_FS_O_REG     0x247A   /* SRU_PINEN2 */
#define PBEN13_I_SPORT0_FS_O_REG     0x247A   /* SRU_PINEN2 */
#define PBEN14_I_SPORT0_FS_O_REG     0x247A   /* SRU_PINEN2 */
#define PBEN15_I_SPORT0_FS_O_REG     0x247A   /* SRU_PINEN2 */
#define PBEN16_I_SPORT0_FS_O_REG     0x247B   /* SRU_PINEN3 */
#define PBEN17_I_SPORT0_FS_O_REG     0x247B   /* SRU_PINEN3 */
#define PBEN18_I_SPORT0_FS_O_REG     0x247B   /* SRU_PINEN3 */
#define PBEN19_I_SPORT0_FS_O_REG     0x247B   /* SRU_PINEN3 */
#define PBEN20_I_SPORT0_FS_O_REG     0x247B   /* SRU_PINEN3 */

#define PBEN01_I_SPORT0_DA_O_REG     0x2478   /* SRU_PINEN0 */
#define PBEN02_I_SPORT0_DA_O_REG     0x2478   /* SRU_PINEN0 */
#define PBEN03_I_SPORT0_DA_O_REG     0x2478   /* SRU_PINEN0 */
#define PBEN04_I_SPORT0_DA_O_REG     0x2478   /* SRU_PINEN0 */
#define PBEN05_I_SPORT0_DA_O_REG     0x2478   /* SRU_PINEN0 */
#define PBEN06_I_SPORT0_DA_O_REG     0x2479   /* SRU_PINEN1 */
#define PBEN07_I_SPORT0_DA_O_REG     0x2479   /* SRU_PINEN1 */
#define PBEN08_I_SPORT0_DA_O_REG     0x2479   /* SRU_PINEN1 */
#define PBEN09_I_SPORT0_DA_O_REG     0x2479   /* SRU_PINEN1 */
#define PBEN10_I_SPORT0_DA_O_REG     0x2479   /* SRU_PINEN1 */
#define PBEN11_I_SPORT0_DA_O_REG     0x247A   /* SRU_PINEN2 */
#define PBEN12_I_SPORT0_DA_O_REG     0x247A   /* SRU_PINEN2 */
#define PBEN13_I_SPORT0_DA_O_REG     0x247A   /* SRU_PINEN2 */
#define PBEN14_I_SPORT0_DA_O_REG     0x247A   /* SRU_PINEN2 */
#define PBEN15_I_SPORT0_DA_O_REG     0x247A   /* SRU_PINEN2 */
#define PBEN16_I_SPORT0_DA_O_REG     0x247B   /* SRU_PINEN3 */
#define PBEN17_I_SPORT0_DA_O_REG     0x247B   /* SRU_PINEN3 */
#define PBEN18_I_SPORT0_DA_O_REG     0x247B   /* SRU_PINEN3 */
#define PBEN19_I_SPORT0_DA_O_REG     0x247B   /* SRU_PINEN3 */
#define PBEN20_I_SPORT0_DA_O_REG     0x247B   /* SRU_PINEN3 */

#define PBEN01_I_SPORT0_DB_O_REG     0x2478   /* SRU_PINEN0 */
#define PBEN02_I_SPORT0_DB_O_REG     0x2478   /* SRU_PINEN0 */
#define PBEN03_I_SPORT0_DB_O_REG     0x2478   /* SRU_PINEN0 */
#define PBEN04_I_SPORT0_DB_O_REG     0x2478   /* SRU_PINEN0 */
#define PBEN05_I_SPORT0_DB_O_REG     0x2478   /* SRU_PINEN0 */
#define PBEN06_I_SPORT0_DB_O_REG     0x2479   /* SRU_PINEN1 */
#define PBEN07_I_SPORT0_DB_O_REG     0x2479   /* SRU_PINEN1 */
#define PBEN08_I_SPORT0_DB_O_REG     0x2479   /* SRU_PINEN1 */
#define PBEN09_I_SPORT0_DB_O_REG     0x2479   /* SRU_PINEN1 */
#define PBEN10_I_SPORT0_DB_O_REG     0x2479   /* SRU_PINEN1 */
#define PBEN11_I_SPORT0_DB_O_REG     0x247A   /* SRU_PINEN2 */
#define PBEN12_I_SPORT0_DB_O_REG     0x247A   /* SRU_PINEN2 */
#define PBEN13_I_SPORT0_DB_O_REG     0x247A   /* SRU_PINEN2 */
#define PBEN14_I_SPORT0_DB_O_REG     0x247A   /* SRU_PINEN2 */
#define PBEN15_I_SPORT0_DB_O_REG     0x247A   /* SRU_PINEN2 */
#define PBEN16_I_SPORT0_DB_O_REG     0x247B   /* SRU_PINEN3 */
#define PBEN17_I_SPORT0_DB_O_REG     0x247B   /* SRU_PINEN3 */
#define PBEN18_I_SPORT0_DB_O_REG     0x247B   /* SRU_PINEN3 */
#define PBEN19_I_SPORT0_DB_O_REG     0x247B   /* SRU_PINEN3 */
#define PBEN20_I_SPORT0_DB_O_REG     0x247B   /* SRU_PINEN3 */

#define PBEN01_I_SPORT1_CLK_O_REG    0x2478   /* SRU_PINEN0 */
#define PBEN02_I_SPORT1_CLK_O_REG    0x2478   /* SRU_PINEN0 */
#define PBEN03_I_SPORT1_CLK_O_REG    0x2478   /* SRU_PINEN0 */
#define PBEN04_I_SPORT1_CLK_O_REG    0x2478   /* SRU_PINEN0 */
#define PBEN05_I_SPORT1_CLK_O_REG    0x2478   /* SRU_PINEN0 */
#define PBEN06_I_SPORT1_CLK_O_REG    0x2479   /* SRU_PINEN1 */
#define PBEN07_I_SPORT1_CLK_O_REG    0x2479   /* SRU_PINEN1 */
#define PBEN08_I_SPORT1_CLK_O_REG    0x2479   /* SRU_PINEN1 */
#define PBEN09_I_SPORT1_CLK_O_REG    0x2479   /* SRU_PINEN1 */
#define PBEN10_I_SPORT1_CLK_O_REG    0x2479   /* SRU_PINEN1 */
#define PBEN11_I_SPORT1_CLK_O_REG    0x247A   /* SRU_PINEN2 */
#define PBEN12_I_SPORT1_CLK_O_REG    0x247A   /* SRU_PINEN2 */
#define PBEN13_I_SPORT1_CLK_O_REG    0x247A   /* SRU_PINEN2 */
#define PBEN14_I_SPORT1_CLK_O_REG    0x247A   /* SRU_PINEN2 */
#define PBEN15_I_SPORT1_CLK_O_REG    0x247A   /* SRU_PINEN2 */
#define PBEN16_I_SPORT1_CLK_O_REG    0x247B   /* SRU_PINEN3 */
#define PBEN17_I_SPORT1_CLK_O_REG    0x247B   /* SRU_PINEN3 */
#define PBEN18_I_SPORT1_CLK_O_REG    0x247B   /* SRU_PINEN3 */
#define PBEN19_I_SPORT1_CLK_O_REG    0x247B   /* SRU_PINEN3 */
#define PBEN20_I_SPORT1_CLK_O_REG    0x247B   /* SRU_PINEN3 */

#define PBEN01_I_SPORT1_FS_O_REG     0x2478   /* SRU_PINEN0 */
#define PBEN02_I_SPORT1_FS_O_REG     0x2478   /* SRU_PINEN0 */
#define PBEN03_I_SPORT1_FS_O_REG     0x2478   /* SRU_PINEN0 */
#define PBEN04_I_SPORT1_FS_O_REG     0x2478   /* SRU_PINEN0 */
#define PBEN05_I_SPORT1_FS_O_REG     0x2478   /* SRU_PINEN0 */
#define PBEN06_I_SPORT1_FS_O_REG     0x2479   /* SRU_PINEN1 */
#define PBEN07_I_SPORT1_FS_O_REG     0x2479   /* SRU_PINEN1 */
#define PBEN08_I_SPORT1_FS_O_REG     0x2479   /* SRU_PINEN1 */
#define PBEN09_I_SPORT1_FS_O_REG     0x2479   /* SRU_PINEN1 */
#define PBEN10_I_SPORT1_FS_O_REG     0x2479   /* SRU_PINEN1 */
#define PBEN11_I_SPORT1_FS_O_REG     0x247A   /* SRU_PINEN2 */
#define PBEN12_I_SPORT1_FS_O_REG     0x247A   /* SRU_PINEN2 */
#define PBEN13_I_SPORT1_FS_O_REG     0x247A   /* SRU_PINEN2 */
#define PBEN14_I_SPORT1_FS_O_REG     0x247A   /* SRU_PINEN2 */
#define PBEN15_I_SPORT1_FS_O_REG     0x247A   /* SRU_PINEN2 */
#define PBEN16_I_SPORT1_FS_O_REG     0x247B   /* SRU_PINEN3 */
#define PBEN17_I_SPORT1_FS_O_REG     0x247B   /* SRU_PINEN3 */
#define PBEN18_I_SPORT1_FS_O_REG     0x247B   /* SRU_PINEN3 */
#define PBEN19_I_SPORT1_FS_O_REG     0x247B   /* SRU_PINEN3 */
#define PBEN20_I_SPORT1_FS_O_REG     0x247B   /* SRU_PINEN3 */

#define PBEN01_I_SPORT1_DA_O_REG     0x2478   /* SRU_PINEN0 */
#define PBEN02_I_SPORT1_DA_O_REG     0x2478   /* SRU_PINEN0 */
#define PBEN03_I_SPORT1_DA_O_REG     0x2478   /* SRU_PINEN0 */
#define PBEN04_I_SPORT1_DA_O_REG     0x2478   /* SRU_PINEN0 */
#define PBEN05_I_SPORT1_DA_O_REG     0x2478   /* SRU_PINEN0 */
#define PBEN06_I_SPORT1_DA_O_REG     0x2479   /* SRU_PINEN1 */
#define PBEN07_I_SPORT1_DA_O_REG     0x2479   /* SRU_PINEN1 */
#define PBEN08_I_SPORT1_DA_O_REG     0x2479   /* SRU_PINEN1 */
#define PBEN09_I_SPORT1_DA_O_REG     0x2479   /* SRU_PINEN1 */
#define PBEN10_I_SPORT1_DA_O_REG     0x2479   /* SRU_PINEN1 */
#define PBEN11_I_SPORT1_DA_O_REG     0x247A   /* SRU_PINEN2 */
#define PBEN12_I_SPORT1_DA_O_REG     0x247A   /* SRU_PINEN2 */
#define PBEN13_I_SPORT1_DA_O_REG     0x247A   /* SRU_PINEN2 */
#define PBEN14_I_SPORT1_DA_O_REG     0x247A   /* SRU_PINEN2 */
#define PBEN15_I_SPORT1_DA_O_REG     0x247A   /* SRU_PINEN2 */
#define PBEN16_I_SPORT1_DA_O_REG     0x247B   /* SRU_PINEN3 */
#define PBEN17_I_SPORT1_DA_O_REG     0x247B   /* SRU_PINEN3 */
#define PBEN18_I_SPORT1_DA_O_REG     0x247B   /* SRU_PINEN3 */
#define PBEN19_I_SPORT1_DA_O_REG     0x247B   /* SRU_PINEN3 */
#define PBEN20_I_SPORT1_DA_O_REG     0x247B   /* SRU_PINEN3 */

#define PBEN01_I_SPORT1_DB_O_REG     0x2478   /* SRU_PINEN0 */
#define PBEN02_I_SPORT1_DB_O_REG     0x2478   /* SRU_PINEN0 */
#define PBEN03_I_SPORT1_DB_O_REG     0x2478   /* SRU_PINEN0 */
#define PBEN04_I_SPORT1_DB_O_REG     0x2478   /* SRU_PINEN0 */
#define PBEN05_I_SPORT1_DB_O_REG     0x2478   /* SRU_PINEN0 */
#define PBEN06_I_SPORT1_DB_O_REG     0x2479   /* SRU_PINEN1 */
#define PBEN07_I_SPORT1_DB_O_REG     0x2479   /* SRU_PINEN1 */
#define PBEN08_I_SPORT1_DB_O_REG     0x2479   /* SRU_PINEN1 */
#define PBEN09_I_SPORT1_DB_O_REG     0x2479   /* SRU_PINEN1 */
#define PBEN10_I_SPORT1_DB_O_REG     0x2479   /* SRU_PINEN1 */
#define PBEN11_I_SPORT1_DB_O_REG     0x247A   /* SRU_PINEN2 */
#define PBEN12_I_SPORT1_DB_O_REG     0x247A   /* SRU_PINEN2 */
#define PBEN13_I_SPORT1_DB_O_REG     0x247A   /* SRU_PINEN2 */
#define PBEN14_I_SPORT1_DB_O_REG     0x247A   /* SRU_PINEN2 */
#define PBEN15_I_SPORT1_DB_O_REG     0x247A   /* SRU_PINEN2 */
#define PBEN16_I_SPORT1_DB_O_REG     0x247B   /* SRU_PINEN3 */
#define PBEN17_I_SPORT1_DB_O_REG     0x247B   /* SRU_PINEN3 */
#define PBEN18_I_SPORT1_DB_O_REG     0x247B   /* SRU_PINEN3 */
#define PBEN19_I_SPORT1_DB_O_REG     0x247B   /* SRU_PINEN3 */
#define PBEN20_I_SPORT1_DB_O_REG     0x247B   /* SRU_PINEN3 */

#define PBEN01_I_SPORT2_CLK_O_REG    0x2478   /* SRU_PINEN0 */
#define PBEN02_I_SPORT2_CLK_O_REG    0x2478   /* SRU_PINEN0 */
#define PBEN03_I_SPORT2_CLK_O_REG    0x2478   /* SRU_PINEN0 */
#define PBEN04_I_SPORT2_CLK_O_REG    0x2478   /* SRU_PINEN0 */
#define PBEN05_I_SPORT2_CLK_O_REG    0x2478   /* SRU_PINEN0 */
#define PBEN06_I_SPORT2_CLK_O_REG    0x2479   /* SRU_PINEN1 */
#define PBEN07_I_SPORT2_CLK_O_REG    0x2479   /* SRU_PINEN1 */
#define PBEN08_I_SPORT2_CLK_O_REG    0x2479   /* SRU_PINEN1 */
#define PBEN09_I_SPORT2_CLK_O_REG    0x2479   /* SRU_PINEN1 */
#define PBEN10_I_SPORT2_CLK_O_REG    0x2479   /* SRU_PINEN1 */
#define PBEN11_I_SPORT2_CLK_O_REG    0x247A   /* SRU_PINEN2 */
#define PBEN12_I_SPORT2_CLK_O_REG    0x247A   /* SRU_PINEN2 */
#define PBEN13_I_SPORT2_CLK_O_REG    0x247A   /* SRU_PINEN2 */
#define PBEN14_I_SPORT2_CLK_O_REG    0x247A   /* SRU_PINEN2 */
#define PBEN15_I_SPORT2_CLK_O_REG    0x247A   /* SRU_PINEN2 */
#define PBEN16_I_SPORT2_CLK_O_REG    0x247B   /* SRU_PINEN3 */
#define PBEN17_I_SPORT2_CLK_O_REG    0x247B   /* SRU_PINEN3 */
#define PBEN18_I_SPORT2_CLK_O_REG    0x247B   /* SRU_PINEN3 */
#define PBEN19_I_SPORT2_CLK_O_REG    0x247B   /* SRU_PINEN3 */
#define PBEN20_I_SPORT2_CLK_O_REG    0x247B   /* SRU_PINEN3 */

#define PBEN01_I_SPORT2_FS_O_REG     0x2478   /* SRU_PINEN0 */
#define PBEN02_I_SPORT2_FS_O_REG     0x2478   /* SRU_PINEN0 */
#define PBEN03_I_SPORT2_FS_O_REG     0x2478   /* SRU_PINEN0 */
#define PBEN04_I_SPORT2_FS_O_REG     0x2478   /* SRU_PINEN0 */
#define PBEN05_I_SPORT2_FS_O_REG     0x2478   /* SRU_PINEN0 */
#define PBEN06_I_SPORT2_FS_O_REG     0x2479   /* SRU_PINEN1 */
#define PBEN07_I_SPORT2_FS_O_REG     0x2479   /* SRU_PINEN1 */
#define PBEN08_I_SPORT2_FS_O_REG     0x2479   /* SRU_PINEN1 */
#define PBEN09_I_SPORT2_FS_O_REG     0x2479   /* SRU_PINEN1 */
#define PBEN10_I_SPORT2_FS_O_REG     0x2479   /* SRU_PINEN1 */
#define PBEN11_I_SPORT2_FS_O_REG     0x247A   /* SRU_PINEN2 */
#define PBEN12_I_SPORT2_FS_O_REG     0x247A   /* SRU_PINEN2 */
#define PBEN13_I_SPORT2_FS_O_REG     0x247A   /* SRU_PINEN2 */
#define PBEN14_I_SPORT2_FS_O_REG     0x247A   /* SRU_PINEN2 */
#define PBEN15_I_SPORT2_FS_O_REG     0x247A   /* SRU_PINEN2 */
#define PBEN16_I_SPORT2_FS_O_REG     0x247B   /* SRU_PINEN3 */
#define PBEN17_I_SPORT2_FS_O_REG     0x247B   /* SRU_PINEN3 */
#define PBEN18_I_SPORT2_FS_O_REG     0x247B   /* SRU_PINEN3 */
#define PBEN19_I_SPORT2_FS_O_REG     0x247B   /* SRU_PINEN3 */
#define PBEN20_I_SPORT2_FS_O_REG     0x247B   /* SRU_PINEN3 */

#define PBEN01_I_SPORT2_DA_O_REG     0x2478   /* SRU_PINEN0 */
#define PBEN02_I_SPORT2_DA_O_REG     0x2478   /* SRU_PINEN0 */
#define PBEN03_I_SPORT2_DA_O_REG     0x2478   /* SRU_PINEN0 */
#define PBEN04_I_SPORT2_DA_O_REG     0x2478   /* SRU_PINEN0 */
#define PBEN05_I_SPORT2_DA_O_REG     0x2478   /* SRU_PINEN0 */
#define PBEN06_I_SPORT2_DA_O_REG     0x2479   /* SRU_PINEN1 */
#define PBEN07_I_SPORT2_DA_O_REG     0x2479   /* SRU_PINEN1 */
#define PBEN08_I_SPORT2_DA_O_REG     0x2479   /* SRU_PINEN1 */
#define PBEN09_I_SPORT2_DA_O_REG     0x2479   /* SRU_PINEN1 */
#define PBEN10_I_SPORT2_DA_O_REG     0x2479   /* SRU_PINEN1 */
#define PBEN11_I_SPORT2_DA_O_REG     0x247A   /* SRU_PINEN2 */
#define PBEN12_I_SPORT2_DA_O_REG     0x247A   /* SRU_PINEN2 */
#define PBEN13_I_SPORT2_DA_O_REG     0x247A   /* SRU_PINEN2 */
#define PBEN14_I_SPORT2_DA_O_REG     0x247A   /* SRU_PINEN2 */
#define PBEN15_I_SPORT2_DA_O_REG     0x247A   /* SRU_PINEN2 */
#define PBEN16_I_SPORT2_DA_O_REG     0x247B   /* SRU_PINEN3 */
#define PBEN17_I_SPORT2_DA_O_REG     0x247B   /* SRU_PINEN3 */
#define PBEN18_I_SPORT2_DA_O_REG     0x247B   /* SRU_PINEN3 */
#define PBEN19_I_SPORT2_DA_O_REG     0x247B   /* SRU_PINEN3 */
#define PBEN20_I_SPORT2_DA_O_REG     0x247B   /* SRU_PINEN3 */

#define PBEN01_I_SPORT2_DB_O_REG     0x2478   /* SRU_PINEN0 */
#define PBEN02_I_SPORT2_DB_O_REG     0x2478   /* SRU_PINEN0 */
#define PBEN03_I_SPORT2_DB_O_REG     0x2478   /* SRU_PINEN0 */
#define PBEN04_I_SPORT2_DB_O_REG     0x2478   /* SRU_PINEN0 */
#define PBEN05_I_SPORT2_DB_O_REG     0x2478   /* SRU_PINEN0 */
#define PBEN06_I_SPORT2_DB_O_REG     0x2479   /* SRU_PINEN1 */
#define PBEN07_I_SPORT2_DB_O_REG     0x2479   /* SRU_PINEN1 */
#define PBEN08_I_SPORT2_DB_O_REG     0x2479   /* SRU_PINEN1 */
#define PBEN09_I_SPORT2_DB_O_REG     0x2479   /* SRU_PINEN1 */
#define PBEN10_I_SPORT2_DB_O_REG     0x2479   /* SRU_PINEN1 */
#define PBEN11_I_SPORT2_DB_O_REG     0x247A   /* SRU_PINEN2 */
#define PBEN12_I_SPORT2_DB_O_REG     0x247A   /* SRU_PINEN2 */
#define PBEN13_I_SPORT2_DB_O_REG     0x247A   /* SRU_PINEN2 */
#define PBEN14_I_SPORT2_DB_O_REG     0x247A   /* SRU_PINEN2 */
#define PBEN15_I_SPORT2_DB_O_REG     0x247A   /* SRU_PINEN2 */
#define PBEN16_I_SPORT2_DB_O_REG     0x247B   /* SRU_PINEN3 */
#define PBEN17_I_SPORT2_DB_O_REG     0x247B   /* SRU_PINEN3 */
#define PBEN18_I_SPORT2_DB_O_REG     0x247B   /* SRU_PINEN3 */
#define PBEN19_I_SPORT2_DB_O_REG     0x247B   /* SRU_PINEN3 */
#define PBEN20_I_SPORT2_DB_O_REG     0x247B   /* SRU_PINEN3 */

#define PBEN01_I_SPORT3_CLK_O_REG    0x2478   /* SRU_PINEN0 */
#define PBEN02_I_SPORT3_CLK_O_REG    0x2478   /* SRU_PINEN0 */
#define PBEN03_I_SPORT3_CLK_O_REG    0x2478   /* SRU_PINEN0 */
#define PBEN04_I_SPORT3_CLK_O_REG    0x2478   /* SRU_PINEN0 */
#define PBEN05_I_SPORT3_CLK_O_REG    0x2478   /* SRU_PINEN0 */
#define PBEN06_I_SPORT3_CLK_O_REG    0x2479   /* SRU_PINEN1 */
#define PBEN07_I_SPORT3_CLK_O_REG    0x2479   /* SRU_PINEN1 */
#define PBEN08_I_SPORT3_CLK_O_REG    0x2479   /* SRU_PINEN1 */
#define PBEN09_I_SPORT3_CLK_O_REG    0x2479   /* SRU_PINEN1 */
#define PBEN10_I_SPORT3_CLK_O_REG    0x2479   /* SRU_PINEN1 */
#define PBEN11_I_SPORT3_CLK_O_REG    0x247A   /* SRU_PINEN2 */
#define PBEN12_I_SPORT3_CLK_O_REG    0x247A   /* SRU_PINEN2 */
#define PBEN13_I_SPORT3_CLK_O_REG    0x247A   /* SRU_PINEN2 */
#define PBEN14_I_SPORT3_CLK_O_REG    0x247A   /* SRU_PINEN2 */
#define PBEN15_I_SPORT3_CLK_O_REG    0x247A   /* SRU_PINEN2 */
#define PBEN16_I_SPORT3_CLK_O_REG    0x247B   /* SRU_PINEN3 */
#define PBEN17_I_SPORT3_CLK_O_REG    0x247B   /* SRU_PINEN3 */
#define PBEN18_I_SPORT3_CLK_O_REG    0x247B   /* SRU_PINEN3 */
#define PBEN19_I_SPORT3_CLK_O_REG    0x247B   /* SRU_PINEN3 */
#define PBEN20_I_SPORT3_CLK_O_REG    0x247B   /* SRU_PINEN3 */

#define PBEN01_I_SPORT3_FS_O_REG     0x2478   /* SRU_PINEN0 */
#define PBEN02_I_SPORT3_FS_O_REG     0x2478   /* SRU_PINEN0 */
#define PBEN03_I_SPORT3_FS_O_REG     0x2478   /* SRU_PINEN0 */
#define PBEN04_I_SPORT3_FS_O_REG     0x2478   /* SRU_PINEN0 */
#define PBEN05_I_SPORT3_FS_O_REG     0x2478   /* SRU_PINEN0 */
#define PBEN06_I_SPORT3_FS_O_REG     0x2479   /* SRU_PINEN1 */
#define PBEN07_I_SPORT3_FS_O_REG     0x2479   /* SRU_PINEN1 */
#define PBEN08_I_SPORT3_FS_O_REG     0x2479   /* SRU_PINEN1 */
#define PBEN09_I_SPORT3_FS_O_REG     0x2479   /* SRU_PINEN1 */
#define PBEN10_I_SPORT3_FS_O_REG     0x2479   /* SRU_PINEN1 */
#define PBEN11_I_SPORT3_FS_O_REG     0x247A   /* SRU_PINEN2 */
#define PBEN12_I_SPORT3_FS_O_REG     0x247A   /* SRU_PINEN2 */
#define PBEN13_I_SPORT3_FS_O_REG     0x247A   /* SRU_PINEN2 */
#define PBEN14_I_SPORT3_FS_O_REG     0x247A   /* SRU_PINEN2 */
#define PBEN15_I_SPORT3_FS_O_REG     0x247A   /* SRU_PINEN2 */
#define PBEN16_I_SPORT3_FS_O_REG     0x247B   /* SRU_PINEN3 */
#define PBEN17_I_SPORT3_FS_O_REG     0x247B   /* SRU_PINEN3 */
#define PBEN18_I_SPORT3_FS_O_REG     0x247B   /* SRU_PINEN3 */
#define PBEN19_I_SPORT3_FS_O_REG     0x247B   /* SRU_PINEN3 */
#define PBEN20_I_SPORT3_FS_O_REG     0x247B   /* SRU_PINEN3 */

#define PBEN01_I_SPORT3_DA_O_REG     0x2478   /* SRU_PINEN0 */
#define PBEN02_I_SPORT3_DA_O_REG     0x2478   /* SRU_PINEN0 */
#define PBEN03_I_SPORT3_DA_O_REG     0x2478   /* SRU_PINEN0 */
#define PBEN04_I_SPORT3_DA_O_REG     0x2478   /* SRU_PINEN0 */
#define PBEN05_I_SPORT3_DA_O_REG     0x2478   /* SRU_PINEN0 */
#define PBEN06_I_SPORT3_DA_O_REG     0x2479   /* SRU_PINEN1 */
#define PBEN07_I_SPORT3_DA_O_REG     0x2479   /* SRU_PINEN1 */
#define PBEN08_I_SPORT3_DA_O_REG     0x2479   /* SRU_PINEN1 */
#define PBEN09_I_SPORT3_DA_O_REG     0x2479   /* SRU_PINEN1 */
#define PBEN10_I_SPORT3_DA_O_REG     0x2479   /* SRU_PINEN1 */
#define PBEN11_I_SPORT3_DA_O_REG     0x247A   /* SRU_PINEN2 */
#define PBEN12_I_SPORT3_DA_O_REG     0x247A   /* SRU_PINEN2 */
#define PBEN13_I_SPORT3_DA_O_REG     0x247A   /* SRU_PINEN2 */
#define PBEN14_I_SPORT3_DA_O_REG     0x247A   /* SRU_PINEN2 */
#define PBEN15_I_SPORT3_DA_O_REG     0x247A   /* SRU_PINEN2 */
#define PBEN16_I_SPORT3_DA_O_REG     0x247B   /* SRU_PINEN3 */
#define PBEN17_I_SPORT3_DA_O_REG     0x247B   /* SRU_PINEN3 */
#define PBEN18_I_SPORT3_DA_O_REG     0x247B   /* SRU_PINEN3 */
#define PBEN19_I_SPORT3_DA_O_REG     0x247B   /* SRU_PINEN3 */
#define PBEN20_I_SPORT3_DA_O_REG     0x247B   /* SRU_PINEN3 */

#define PBEN01_I_SPORT3_DB_O_REG     0x2478   /* SRU_PINEN0 */
#define PBEN02_I_SPORT3_DB_O_REG     0x2478   /* SRU_PINEN0 */
#define PBEN03_I_SPORT3_DB_O_REG     0x2478   /* SRU_PINEN0 */
#define PBEN04_I_SPORT3_DB_O_REG     0x2478   /* SRU_PINEN0 */
#define PBEN05_I_SPORT3_DB_O_REG     0x2478   /* SRU_PINEN0 */
#define PBEN06_I_SPORT3_DB_O_REG     0x2479   /* SRU_PINEN1 */
#define PBEN07_I_SPORT3_DB_O_REG     0x2479   /* SRU_PINEN1 */
#define PBEN08_I_SPORT3_DB_O_REG     0x2479   /* SRU_PINEN1 */
#define PBEN09_I_SPORT3_DB_O_REG     0x2479   /* SRU_PINEN1 */
#define PBEN10_I_SPORT3_DB_O_REG     0x2479   /* SRU_PINEN1 */
#define PBEN11_I_SPORT3_DB_O_REG     0x247A   /* SRU_PINEN2 */
#define PBEN12_I_SPORT3_DB_O_REG     0x247A   /* SRU_PINEN2 */
#define PBEN13_I_SPORT3_DB_O_REG     0x247A   /* SRU_PINEN2 */
#define PBEN14_I_SPORT3_DB_O_REG     0x247A   /* SRU_PINEN2 */
#define PBEN15_I_SPORT3_DB_O_REG     0x247A   /* SRU_PINEN2 */
#define PBEN16_I_SPORT3_DB_O_REG     0x247B   /* SRU_PINEN3 */
#define PBEN17_I_SPORT3_DB_O_REG     0x247B   /* SRU_PINEN3 */
#define PBEN18_I_SPORT3_DB_O_REG     0x247B   /* SRU_PINEN3 */
#define PBEN19_I_SPORT3_DB_O_REG     0x247B   /* SRU_PINEN3 */
#define PBEN20_I_SPORT3_DB_O_REG     0x247B   /* SRU_PINEN3 */

#define PBEN01_I_SPORT4_CLK_O_REG    0x2478   /* SRU_PINEN0 */
#define PBEN02_I_SPORT4_CLK_O_REG    0x2478   /* SRU_PINEN0 */
#define PBEN03_I_SPORT4_CLK_O_REG    0x2478   /* SRU_PINEN0 */
#define PBEN04_I_SPORT4_CLK_O_REG    0x2478   /* SRU_PINEN0 */
#define PBEN05_I_SPORT4_CLK_O_REG    0x2478   /* SRU_PINEN0 */
#define PBEN06_I_SPORT4_CLK_O_REG    0x2479   /* SRU_PINEN1 */
#define PBEN07_I_SPORT4_CLK_O_REG    0x2479   /* SRU_PINEN1 */
#define PBEN08_I_SPORT4_CLK_O_REG    0x2479   /* SRU_PINEN1 */
#define PBEN09_I_SPORT4_CLK_O_REG    0x2479   /* SRU_PINEN1 */
#define PBEN10_I_SPORT4_CLK_O_REG    0x2479   /* SRU_PINEN1 */
#define PBEN11_I_SPORT4_CLK_O_REG    0x247A   /* SRU_PINEN2 */
#define PBEN12_I_SPORT4_CLK_O_REG    0x247A   /* SRU_PINEN2 */
#define PBEN13_I_SPORT4_CLK_O_REG    0x247A   /* SRU_PINEN2 */
#define PBEN14_I_SPORT4_CLK_O_REG    0x247A   /* SRU_PINEN2 */
#define PBEN15_I_SPORT4_CLK_O_REG    0x247A   /* SRU_PINEN2 */
#define PBEN16_I_SPORT4_CLK_O_REG    0x247B   /* SRU_PINEN3 */
#define PBEN17_I_SPORT4_CLK_O_REG    0x247B   /* SRU_PINEN3 */
#define PBEN18_I_SPORT4_CLK_O_REG    0x247B   /* SRU_PINEN3 */
#define PBEN19_I_SPORT4_CLK_O_REG    0x247B   /* SRU_PINEN3 */
#define PBEN20_I_SPORT4_CLK_O_REG    0x247B   /* SRU_PINEN3 */

#define PBEN01_I_SPORT4_FS_O_REG     0x2478   /* SRU_PINEN0 */
#define PBEN02_I_SPORT4_FS_O_REG     0x2478   /* SRU_PINEN0 */
#define PBEN03_I_SPORT4_FS_O_REG     0x2478   /* SRU_PINEN0 */
#define PBEN04_I_SPORT4_FS_O_REG     0x2478   /* SRU_PINEN0 */
#define PBEN05_I_SPORT4_FS_O_REG     0x2478   /* SRU_PINEN0 */
#define PBEN06_I_SPORT4_FS_O_REG     0x2479   /* SRU_PINEN1 */
#define PBEN07_I_SPORT4_FS_O_REG     0x2479   /* SRU_PINEN1 */
#define PBEN08_I_SPORT4_FS_O_REG     0x2479   /* SRU_PINEN1 */
#define PBEN09_I_SPORT4_FS_O_REG     0x2479   /* SRU_PINEN1 */
#define PBEN10_I_SPORT4_FS_O_REG     0x2479   /* SRU_PINEN1 */
#define PBEN11_I_SPORT4_FS_O_REG     0x247A   /* SRU_PINEN2 */
#define PBEN12_I_SPORT4_FS_O_REG     0x247A   /* SRU_PINEN2 */
#define PBEN13_I_SPORT4_FS_O_REG     0x247A   /* SRU_PINEN2 */
#define PBEN14_I_SPORT4_FS_O_REG     0x247A   /* SRU_PINEN2 */
#define PBEN15_I_SPORT4_FS_O_REG     0x247A   /* SRU_PINEN2 */
#define PBEN16_I_SPORT4_FS_O_REG     0x247B   /* SRU_PINEN3 */
#define PBEN17_I_SPORT4_FS_O_REG     0x247B   /* SRU_PINEN3 */
#define PBEN18_I_SPORT4_FS_O_REG     0x247B   /* SRU_PINEN3 */
#define PBEN19_I_SPORT4_FS_O_REG     0x247B   /* SRU_PINEN3 */
#define PBEN20_I_SPORT4_FS_O_REG     0x247B   /* SRU_PINEN3 */

#define PBEN01_I_SPORT4_DA_O_REG     0x2478   /* SRU_PINEN0 */
#define PBEN02_I_SPORT4_DA_O_REG     0x2478   /* SRU_PINEN0 */
#define PBEN03_I_SPORT4_DA_O_REG     0x2478   /* SRU_PINEN0 */
#define PBEN04_I_SPORT4_DA_O_REG     0x2478   /* SRU_PINEN0 */
#define PBEN05_I_SPORT4_DA_O_REG     0x2478   /* SRU_PINEN0 */
#define PBEN06_I_SPORT4_DA_O_REG     0x2479   /* SRU_PINEN1 */
#define PBEN07_I_SPORT4_DA_O_REG     0x2479   /* SRU_PINEN1 */
#define PBEN08_I_SPORT4_DA_O_REG     0x2479   /* SRU_PINEN1 */
#define PBEN09_I_SPORT4_DA_O_REG     0x2479   /* SRU_PINEN1 */
#define PBEN10_I_SPORT4_DA_O_REG     0x2479   /* SRU_PINEN1 */
#define PBEN11_I_SPORT4_DA_O_REG     0x247A   /* SRU_PINEN2 */
#define PBEN12_I_SPORT4_DA_O_REG     0x247A   /* SRU_PINEN2 */
#define PBEN13_I_SPORT4_DA_O_REG     0x247A   /* SRU_PINEN2 */
#define PBEN14_I_SPORT4_DA_O_REG     0x247A   /* SRU_PINEN2 */
#define PBEN15_I_SPORT4_DA_O_REG     0x247A   /* SRU_PINEN2 */
#define PBEN16_I_SPORT4_DA_O_REG     0x247B   /* SRU_PINEN3 */
#define PBEN17_I_SPORT4_DA_O_REG     0x247B   /* SRU_PINEN3 */
#define PBEN18_I_SPORT4_DA_O_REG     0x247B   /* SRU_PINEN3 */
#define PBEN19_I_SPORT4_DA_O_REG     0x247B   /* SRU_PINEN3 */
#define PBEN20_I_SPORT4_DA_O_REG     0x247B   /* SRU_PINEN3 */

#define PBEN01_I_SPORT4_DB_O_REG     0x2478   /* SRU_PINEN0 */
#define PBEN02_I_SPORT4_DB_O_REG     0x2478   /* SRU_PINEN0 */
#define PBEN03_I_SPORT4_DB_O_REG     0x2478   /* SRU_PINEN0 */
#define PBEN04_I_SPORT4_DB_O_REG     0x2478   /* SRU_PINEN0 */
#define PBEN05_I_SPORT4_DB_O_REG     0x2478   /* SRU_PINEN0 */
#define PBEN06_I_SPORT4_DB_O_REG     0x2479   /* SRU_PINEN1 */
#define PBEN07_I_SPORT4_DB_O_REG     0x2479   /* SRU_PINEN1 */
#define PBEN08_I_SPORT4_DB_O_REG     0x2479   /* SRU_PINEN1 */
#define PBEN09_I_SPORT4_DB_O_REG     0x2479   /* SRU_PINEN1 */
#define PBEN10_I_SPORT4_DB_O_REG     0x2479   /* SRU_PINEN1 */
#define PBEN11_I_SPORT4_DB_O_REG     0x247A   /* SRU_PINEN2 */
#define PBEN12_I_SPORT4_DB_O_REG     0x247A   /* SRU_PINEN2 */
#define PBEN13_I_SPORT4_DB_O_REG     0x247A   /* SRU_PINEN2 */
#define PBEN14_I_SPORT4_DB_O_REG     0x247A   /* SRU_PINEN2 */
#define PBEN15_I_SPORT4_DB_O_REG     0x247A   /* SRU_PINEN2 */
#define PBEN16_I_SPORT4_DB_O_REG     0x247B   /* SRU_PINEN3 */
#define PBEN17_I_SPORT4_DB_O_REG     0x247B   /* SRU_PINEN3 */
#define PBEN18_I_SPORT4_DB_O_REG     0x247B   /* SRU_PINEN3 */
#define PBEN19_I_SPORT4_DB_O_REG     0x247B   /* SRU_PINEN3 */
#define PBEN20_I_SPORT4_DB_O_REG     0x247B   /* SRU_PINEN3 */

#define PBEN01_I_SPORT5_CLK_O_REG    0x2478   /* SRU_PINEN0 */
#define PBEN02_I_SPORT5_CLK_O_REG    0x2478   /* SRU_PINEN0 */
#define PBEN03_I_SPORT5_CLK_O_REG    0x2478   /* SRU_PINEN0 */
#define PBEN04_I_SPORT5_CLK_O_REG    0x2478   /* SRU_PINEN0 */
#define PBEN05_I_SPORT5_CLK_O_REG    0x2478   /* SRU_PINEN0 */
#define PBEN06_I_SPORT5_CLK_O_REG    0x2479   /* SRU_PINEN1 */
#define PBEN07_I_SPORT5_CLK_O_REG    0x2479   /* SRU_PINEN1 */
#define PBEN08_I_SPORT5_CLK_O_REG    0x2479   /* SRU_PINEN1 */
#define PBEN09_I_SPORT5_CLK_O_REG    0x2479   /* SRU_PINEN1 */
#define PBEN10_I_SPORT5_CLK_O_REG    0x2479   /* SRU_PINEN1 */
#define PBEN11_I_SPORT5_CLK_O_REG    0x247A   /* SRU_PINEN2 */
#define PBEN12_I_SPORT5_CLK_O_REG    0x247A   /* SRU_PINEN2 */
#define PBEN13_I_SPORT5_CLK_O_REG    0x247A   /* SRU_PINEN2 */
#define PBEN14_I_SPORT5_CLK_O_REG    0x247A   /* SRU_PINEN2 */
#define PBEN15_I_SPORT5_CLK_O_REG    0x247A   /* SRU_PINEN2 */
#define PBEN16_I_SPORT5_CLK_O_REG    0x247B   /* SRU_PINEN3 */
#define PBEN17_I_SPORT5_CLK_O_REG    0x247B   /* SRU_PINEN3 */
#define PBEN18_I_SPORT5_CLK_O_REG    0x247B   /* SRU_PINEN3 */
#define PBEN19_I_SPORT5_CLK_O_REG    0x247B   /* SRU_PINEN3 */
#define PBEN20_I_SPORT5_CLK_O_REG    0x247B   /* SRU_PINEN3 */

#define PBEN01_I_SPORT5_FS_O_REG     0x2478   /* SRU_PINEN0 */
#define PBEN02_I_SPORT5_FS_O_REG     0x2478   /* SRU_PINEN0 */
#define PBEN03_I_SPORT5_FS_O_REG     0x2478   /* SRU_PINEN0 */
#define PBEN04_I_SPORT5_FS_O_REG     0x2478   /* SRU_PINEN0 */
#define PBEN05_I_SPORT5_FS_O_REG     0x2478   /* SRU_PINEN0 */
#define PBEN06_I_SPORT5_FS_O_REG     0x2479   /* SRU_PINEN1 */
#define PBEN07_I_SPORT5_FS_O_REG     0x2479   /* SRU_PINEN1 */
#define PBEN08_I_SPORT5_FS_O_REG     0x2479   /* SRU_PINEN1 */
#define PBEN09_I_SPORT5_FS_O_REG     0x2479   /* SRU_PINEN1 */
#define PBEN10_I_SPORT5_FS_O_REG     0x2479   /* SRU_PINEN1 */
#define PBEN11_I_SPORT5_FS_O_REG     0x247A   /* SRU_PINEN2 */
#define PBEN12_I_SPORT5_FS_O_REG     0x247A   /* SRU_PINEN2 */
#define PBEN13_I_SPORT5_FS_O_REG     0x247A   /* SRU_PINEN2 */
#define PBEN14_I_SPORT5_FS_O_REG     0x247A   /* SRU_PINEN2 */
#define PBEN15_I_SPORT5_FS_O_REG     0x247A   /* SRU_PINEN2 */
#define PBEN16_I_SPORT5_FS_O_REG     0x247B   /* SRU_PINEN3 */
#define PBEN17_I_SPORT5_FS_O_REG     0x247B   /* SRU_PINEN3 */
#define PBEN18_I_SPORT5_FS_O_REG     0x247B   /* SRU_PINEN3 */
#define PBEN19_I_SPORT5_FS_O_REG     0x247B   /* SRU_PINEN3 */
#define PBEN20_I_SPORT5_FS_O_REG     0x247B   /* SRU_PINEN3 */

#define PBEN01_I_SPORT5_DA_O_REG     0x2478   /* SRU_PINEN0 */
#define PBEN02_I_SPORT5_DA_O_REG     0x2478   /* SRU_PINEN0 */
#define PBEN03_I_SPORT5_DA_O_REG     0x2478   /* SRU_PINEN0 */
#define PBEN04_I_SPORT5_DA_O_REG     0x2478   /* SRU_PINEN0 */
#define PBEN05_I_SPORT5_DA_O_REG     0x2478   /* SRU_PINEN0 */
#define PBEN06_I_SPORT5_DA_O_REG     0x2479   /* SRU_PINEN1 */
#define PBEN07_I_SPORT5_DA_O_REG     0x2479   /* SRU_PINEN1 */
#define PBEN08_I_SPORT5_DA_O_REG     0x2479   /* SRU_PINEN1 */
#define PBEN09_I_SPORT5_DA_O_REG     0x2479   /* SRU_PINEN1 */
#define PBEN10_I_SPORT5_DA_O_REG     0x2479   /* SRU_PINEN1 */
#define PBEN11_I_SPORT5_DA_O_REG     0x247A   /* SRU_PINEN2 */
#define PBEN12_I_SPORT5_DA_O_REG     0x247A   /* SRU_PINEN2 */
#define PBEN13_I_SPORT5_DA_O_REG     0x247A   /* SRU_PINEN2 */
#define PBEN14_I_SPORT5_DA_O_REG     0x247A   /* SRU_PINEN2 */
#define PBEN15_I_SPORT5_DA_O_REG     0x247A   /* SRU_PINEN2 */
#define PBEN16_I_SPORT5_DA_O_REG     0x247B   /* SRU_PINEN3 */
#define PBEN17_I_SPORT5_DA_O_REG     0x247B   /* SRU_PINEN3 */
#define PBEN18_I_SPORT5_DA_O_REG     0x247B   /* SRU_PINEN3 */
#define PBEN19_I_SPORT5_DA_O_REG     0x247B   /* SRU_PINEN3 */
#define PBEN20_I_SPORT5_DA_O_REG     0x247B   /* SRU_PINEN3 */

#define PBEN01_I_SPORT5_DB_O_REG     0x2478   /* SRU_PINEN0 */
#define PBEN02_I_SPORT5_DB_O_REG     0x2478   /* SRU_PINEN0 */
#define PBEN03_I_SPORT5_DB_O_REG     0x2478   /* SRU_PINEN0 */
#define PBEN04_I_SPORT5_DB_O_REG     0x2478   /* SRU_PINEN0 */
#define PBEN05_I_SPORT5_DB_O_REG     0x2478   /* SRU_PINEN0 */
#define PBEN06_I_SPORT5_DB_O_REG     0x2479   /* SRU_PINEN1 */
#define PBEN07_I_SPORT5_DB_O_REG     0x2479   /* SRU_PINEN1 */
#define PBEN08_I_SPORT5_DB_O_REG     0x2479   /* SRU_PINEN1 */
#define PBEN09_I_SPORT5_DB_O_REG     0x2479   /* SRU_PINEN1 */
#define PBEN10_I_SPORT5_DB_O_REG     0x2479   /* SRU_PINEN1 */
#define PBEN11_I_SPORT5_DB_O_REG     0x247A   /* SRU_PINEN2 */
#define PBEN12_I_SPORT5_DB_O_REG     0x247A   /* SRU_PINEN2 */
#define PBEN13_I_SPORT5_DB_O_REG     0x247A   /* SRU_PINEN2 */
#define PBEN14_I_SPORT5_DB_O_REG     0x247A   /* SRU_PINEN2 */
#define PBEN15_I_SPORT5_DB_O_REG     0x247A   /* SRU_PINEN2 */
#define PBEN16_I_SPORT5_DB_O_REG     0x247B   /* SRU_PINEN3 */
#define PBEN17_I_SPORT5_DB_O_REG     0x247B   /* SRU_PINEN3 */
#define PBEN18_I_SPORT5_DB_O_REG     0x247B   /* SRU_PINEN3 */
#define PBEN19_I_SPORT5_DB_O_REG     0x247B   /* SRU_PINEN3 */
#define PBEN20_I_SPORT5_DB_O_REG     0x247B   /* SRU_PINEN3 */

#define PBEN01_I_TIMER0_O_REG        0x2478   /* SRU_PINEN0 */
#define PBEN02_I_TIMER0_O_REG        0x2478   /* SRU_PINEN0 */
#define PBEN03_I_TIMER0_O_REG        0x2478   /* SRU_PINEN0 */
#define PBEN04_I_TIMER0_O_REG        0x2478   /* SRU_PINEN0 */
#define PBEN05_I_TIMER0_O_REG        0x2478   /* SRU_PINEN0 */
#define PBEN06_I_TIMER0_O_REG        0x2479   /* SRU_PINEN1 */
#define PBEN07_I_TIMER0_O_REG        0x2479   /* SRU_PINEN1 */
#define PBEN08_I_TIMER0_O_REG        0x2479   /* SRU_PINEN1 */
#define PBEN09_I_TIMER0_O_REG        0x2479   /* SRU_PINEN1 */
#define PBEN10_I_TIMER0_O_REG        0x2479   /* SRU_PINEN1 */
#define PBEN11_I_TIMER0_O_REG        0x247A   /* SRU_PINEN2 */
#define PBEN12_I_TIMER0_O_REG        0x247A   /* SRU_PINEN2 */
#define PBEN13_I_TIMER0_O_REG        0x247A   /* SRU_PINEN2 */
#define PBEN14_I_TIMER0_O_REG        0x247A   /* SRU_PINEN2 */
#define PBEN15_I_TIMER0_O_REG        0x247A   /* SRU_PINEN2 */
#define PBEN16_I_TIMER0_O_REG        0x247B   /* SRU_PINEN3 */
#define PBEN17_I_TIMER0_O_REG        0x247B   /* SRU_PINEN3 */
#define PBEN18_I_TIMER0_O_REG        0x247B   /* SRU_PINEN3 */
#define PBEN19_I_TIMER0_O_REG        0x247B   /* SRU_PINEN3 */
#define PBEN20_I_TIMER0_O_REG        0x247B   /* SRU_PINEN3 */

#define PBEN01_I_TIMER1_O_REG        0x2478   /* SRU_PINEN0 */
#define PBEN02_I_TIMER1_O_REG        0x2478   /* SRU_PINEN0 */
#define PBEN03_I_TIMER1_O_REG        0x2478   /* SRU_PINEN0 */
#define PBEN04_I_TIMER1_O_REG        0x2478   /* SRU_PINEN0 */
#define PBEN05_I_TIMER1_O_REG        0x2478   /* SRU_PINEN0 */
#define PBEN06_I_TIMER1_O_REG        0x2479   /* SRU_PINEN1 */
#define PBEN07_I_TIMER1_O_REG        0x2479   /* SRU_PINEN1 */
#define PBEN08_I_TIMER1_O_REG        0x2479   /* SRU_PINEN1 */
#define PBEN09_I_TIMER1_O_REG        0x2479   /* SRU_PINEN1 */
#define PBEN10_I_TIMER1_O_REG        0x2479   /* SRU_PINEN1 */
#define PBEN11_I_TIMER1_O_REG        0x247A   /* SRU_PINEN2 */
#define PBEN12_I_TIMER1_O_REG        0x247A   /* SRU_PINEN2 */
#define PBEN13_I_TIMER1_O_REG        0x247A   /* SRU_PINEN2 */
#define PBEN14_I_TIMER1_O_REG        0x247A   /* SRU_PINEN2 */
#define PBEN15_I_TIMER1_O_REG        0x247A   /* SRU_PINEN2 */
#define PBEN16_I_TIMER1_O_REG        0x247B   /* SRU_PINEN3 */
#define PBEN17_I_TIMER1_O_REG        0x247B   /* SRU_PINEN3 */
#define PBEN18_I_TIMER1_O_REG        0x247B   /* SRU_PINEN3 */
#define PBEN19_I_TIMER1_O_REG        0x247B   /* SRU_PINEN3 */
#define PBEN20_I_TIMER1_O_REG        0x247B   /* SRU_PINEN3 */

#define PBEN01_I_TIMER2_O_REG        0x2478   /* SRU_PINEN0 */
#define PBEN02_I_TIMER2_O_REG        0x2478   /* SRU_PINEN0 */
#define PBEN03_I_TIMER2_O_REG        0x2478   /* SRU_PINEN0 */
#define PBEN04_I_TIMER2_O_REG        0x2478   /* SRU_PINEN0 */
#define PBEN05_I_TIMER2_O_REG        0x2478   /* SRU_PINEN0 */
#define PBEN06_I_TIMER2_O_REG        0x2479   /* SRU_PINEN1 */
#define PBEN07_I_TIMER2_O_REG        0x2479   /* SRU_PINEN1 */
#define PBEN08_I_TIMER2_O_REG        0x2479   /* SRU_PINEN1 */
#define PBEN09_I_TIMER2_O_REG        0x2479   /* SRU_PINEN1 */
#define PBEN10_I_TIMER2_O_REG        0x2479   /* SRU_PINEN1 */
#define PBEN11_I_TIMER2_O_REG        0x247A   /* SRU_PINEN2 */
#define PBEN12_I_TIMER2_O_REG        0x247A   /* SRU_PINEN2 */
#define PBEN13_I_TIMER2_O_REG        0x247A   /* SRU_PINEN2 */
#define PBEN14_I_TIMER2_O_REG        0x247A   /* SRU_PINEN2 */
#define PBEN15_I_TIMER2_O_REG        0x247A   /* SRU_PINEN2 */
#define PBEN16_I_TIMER2_O_REG        0x247B   /* SRU_PINEN3 */
#define PBEN17_I_TIMER2_O_REG        0x247B   /* SRU_PINEN3 */
#define PBEN18_I_TIMER2_O_REG        0x247B   /* SRU_PINEN3 */
#define PBEN19_I_TIMER2_O_REG        0x247B   /* SRU_PINEN3 */
#define PBEN20_I_TIMER2_O_REG        0x247B   /* SRU_PINEN3 */

#define PBEN01_I_FLAG10_O_REG        0x2478   /* SRU_PINEN0 */
#define PBEN02_I_FLAG10_O_REG        0x2478   /* SRU_PINEN0 */
#define PBEN03_I_FLAG10_O_REG        0x2478   /* SRU_PINEN0 */
#define PBEN04_I_FLAG10_O_REG        0x2478   /* SRU_PINEN0 */
#define PBEN05_I_FLAG10_O_REG        0x2478   /* SRU_PINEN0 */
#define PBEN06_I_FLAG10_O_REG        0x2479   /* SRU_PINEN1 */
#define PBEN07_I_FLAG10_O_REG        0x2479   /* SRU_PINEN1 */
#define PBEN08_I_FLAG10_O_REG        0x2479   /* SRU_PINEN1 */
#define PBEN09_I_FLAG10_O_REG        0x2479   /* SRU_PINEN1 */
#define PBEN10_I_FLAG10_O_REG        0x2479   /* SRU_PINEN1 */
#define PBEN11_I_FLAG10_O_REG        0x247A   /* SRU_PINEN2 */
#define PBEN12_I_FLAG10_O_REG        0x247A   /* SRU_PINEN2 */
#define PBEN13_I_FLAG10_O_REG        0x247A   /* SRU_PINEN2 */
#define PBEN14_I_FLAG10_O_REG        0x247A   /* SRU_PINEN2 */
#define PBEN15_I_FLAG10_O_REG        0x247A   /* SRU_PINEN2 */
#define PBEN16_I_FLAG10_O_REG        0x247B   /* SRU_PINEN3 */
#define PBEN17_I_FLAG10_O_REG        0x247B   /* SRU_PINEN3 */
#define PBEN18_I_FLAG10_O_REG        0x247B   /* SRU_PINEN3 */
#define PBEN19_I_FLAG10_O_REG        0x247B   /* SRU_PINEN3 */
#define PBEN20_I_FLAG10_O_REG        0x247B   /* SRU_PINEN3 */

#define PBEN01_I_FLAG11_O_REG        0x2478   /* SRU_PINEN0 */
#define PBEN02_I_FLAG11_O_REG        0x2478   /* SRU_PINEN0 */
#define PBEN03_I_FLAG11_O_REG        0x2478   /* SRU_PINEN0 */
#define PBEN04_I_FLAG11_O_REG        0x2478   /* SRU_PINEN0 */
#define PBEN05_I_FLAG11_O_REG        0x2478   /* SRU_PINEN0 */
#define PBEN06_I_FLAG11_O_REG        0x2479   /* SRU_PINEN1 */
#define PBEN07_I_FLAG11_O_REG        0x2479   /* SRU_PINEN1 */
#define PBEN08_I_FLAG11_O_REG        0x2479   /* SRU_PINEN1 */
#define PBEN09_I_FLAG11_O_REG        0x2479   /* SRU_PINEN1 */
#define PBEN10_I_FLAG11_O_REG        0x2479   /* SRU_PINEN1 */
#define PBEN11_I_FLAG11_O_REG        0x247A   /* SRU_PINEN2 */
#define PBEN12_I_FLAG11_O_REG        0x247A   /* SRU_PINEN2 */
#define PBEN13_I_FLAG11_O_REG        0x247A   /* SRU_PINEN2 */
#define PBEN14_I_FLAG11_O_REG        0x247A   /* SRU_PINEN2 */
#define PBEN15_I_FLAG11_O_REG        0x247A   /* SRU_PINEN2 */
#define PBEN16_I_FLAG11_O_REG        0x247B   /* SRU_PINEN3 */
#define PBEN17_I_FLAG11_O_REG        0x247B   /* SRU_PINEN3 */
#define PBEN18_I_FLAG11_O_REG        0x247B   /* SRU_PINEN3 */
#define PBEN19_I_FLAG11_O_REG        0x247B   /* SRU_PINEN3 */
#define PBEN20_I_FLAG11_O_REG        0x247B   /* SRU_PINEN3 */

#define PBEN01_I_FLAG12_O_REG        0x2478   /* SRU_PINEN0 */
#define PBEN02_I_FLAG12_O_REG        0x2478   /* SRU_PINEN0 */
#define PBEN03_I_FLAG12_O_REG        0x2478   /* SRU_PINEN0 */
#define PBEN04_I_FLAG12_O_REG        0x2478   /* SRU_PINEN0 */
#define PBEN05_I_FLAG12_O_REG        0x2478   /* SRU_PINEN0 */
#define PBEN06_I_FLAG12_O_REG        0x2479   /* SRU_PINEN1 */
#define PBEN07_I_FLAG12_O_REG        0x2479   /* SRU_PINEN1 */
#define PBEN08_I_FLAG12_O_REG        0x2479   /* SRU_PINEN1 */
#define PBEN09_I_FLAG12_O_REG        0x2479   /* SRU_PINEN1 */
#define PBEN10_I_FLAG12_O_REG        0x2479   /* SRU_PINEN1 */
#define PBEN11_I_FLAG12_O_REG        0x247A   /* SRU_PINEN2 */
#define PBEN12_I_FLAG12_O_REG        0x247A   /* SRU_PINEN2 */
#define PBEN13_I_FLAG12_O_REG        0x247A   /* SRU_PINEN2 */
#define PBEN14_I_FLAG12_O_REG        0x247A   /* SRU_PINEN2 */
#define PBEN15_I_FLAG12_O_REG        0x247A   /* SRU_PINEN2 */
#define PBEN16_I_FLAG12_O_REG        0x247B   /* SRU_PINEN3 */
#define PBEN17_I_FLAG12_O_REG        0x247B   /* SRU_PINEN3 */
#define PBEN18_I_FLAG12_O_REG        0x247B   /* SRU_PINEN3 */
#define PBEN19_I_FLAG12_O_REG        0x247B   /* SRU_PINEN3 */
#define PBEN20_I_FLAG12_O_REG        0x247B   /* SRU_PINEN3 */

#define PBEN01_I_FLAG13_O_REG        0x2478   /* SRU_PINEN0 */
#define PBEN02_I_FLAG13_O_REG        0x2478   /* SRU_PINEN0 */
#define PBEN03_I_FLAG13_O_REG        0x2478   /* SRU_PINEN0 */
#define PBEN04_I_FLAG13_O_REG        0x2478   /* SRU_PINEN0 */
#define PBEN05_I_FLAG13_O_REG        0x2478   /* SRU_PINEN0 */
#define PBEN06_I_FLAG13_O_REG        0x2479   /* SRU_PINEN1 */
#define PBEN07_I_FLAG13_O_REG        0x2479   /* SRU_PINEN1 */
#define PBEN08_I_FLAG13_O_REG        0x2479   /* SRU_PINEN1 */
#define PBEN09_I_FLAG13_O_REG        0x2479   /* SRU_PINEN1 */
#define PBEN10_I_FLAG13_O_REG        0x2479   /* SRU_PINEN1 */
#define PBEN11_I_FLAG13_O_REG        0x247A   /* SRU_PINEN2 */
#define PBEN12_I_FLAG13_O_REG        0x247A   /* SRU_PINEN2 */
#define PBEN13_I_FLAG13_O_REG        0x247A   /* SRU_PINEN2 */
#define PBEN14_I_FLAG13_O_REG        0x247A   /* SRU_PINEN2 */
#define PBEN15_I_FLAG13_O_REG        0x247A   /* SRU_PINEN2 */
#define PBEN16_I_FLAG13_O_REG        0x247B   /* SRU_PINEN3 */
#define PBEN17_I_FLAG13_O_REG        0x247B   /* SRU_PINEN3 */
#define PBEN18_I_FLAG13_O_REG        0x247B   /* SRU_PINEN3 */
#define PBEN19_I_FLAG13_O_REG        0x247B   /* SRU_PINEN3 */
#define PBEN20_I_FLAG13_O_REG        0x247B   /* SRU_PINEN3 */

#define PBEN01_I_FLAG14_O_REG        0x2478   /* SRU_PINEN0 */
#define PBEN02_I_FLAG14_O_REG        0x2478   /* SRU_PINEN0 */
#define PBEN03_I_FLAG14_O_REG        0x2478   /* SRU_PINEN0 */
#define PBEN04_I_FLAG14_O_REG        0x2478   /* SRU_PINEN0 */
#define PBEN05_I_FLAG14_O_REG        0x2478   /* SRU_PINEN0 */
#define PBEN06_I_FLAG14_O_REG        0x2479   /* SRU_PINEN1 */
#define PBEN07_I_FLAG14_O_REG        0x2479   /* SRU_PINEN1 */
#define PBEN08_I_FLAG14_O_REG        0x2479   /* SRU_PINEN1 */
#define PBEN09_I_FLAG14_O_REG        0x2479   /* SRU_PINEN1 */
#define PBEN10_I_FLAG14_O_REG        0x2479   /* SRU_PINEN1 */
#define PBEN11_I_FLAG14_O_REG        0x247A   /* SRU_PINEN2 */
#define PBEN12_I_FLAG14_O_REG        0x247A   /* SRU_PINEN2 */
#define PBEN13_I_FLAG14_O_REG        0x247A   /* SRU_PINEN2 */
#define PBEN14_I_FLAG14_O_REG        0x247A   /* SRU_PINEN2 */
#define PBEN15_I_FLAG14_O_REG        0x247A   /* SRU_PINEN2 */
#define PBEN16_I_FLAG14_O_REG        0x247B   /* SRU_PINEN3 */
#define PBEN17_I_FLAG14_O_REG        0x247B   /* SRU_PINEN3 */
#define PBEN18_I_FLAG14_O_REG        0x247B   /* SRU_PINEN3 */
#define PBEN19_I_FLAG14_O_REG        0x247B   /* SRU_PINEN3 */
#define PBEN20_I_FLAG14_O_REG        0x247B   /* SRU_PINEN3 */

#define PBEN01_I_FLAG15_O_REG        0x2478   /* SRU_PINEN0 */
#define PBEN02_I_FLAG15_O_REG        0x2478   /* SRU_PINEN0 */
#define PBEN03_I_FLAG15_O_REG        0x2478   /* SRU_PINEN0 */
#define PBEN04_I_FLAG15_O_REG        0x2478   /* SRU_PINEN0 */
#define PBEN05_I_FLAG15_O_REG        0x2478   /* SRU_PINEN0 */
#define PBEN06_I_FLAG15_O_REG        0x2479   /* SRU_PINEN1 */
#define PBEN07_I_FLAG15_O_REG        0x2479   /* SRU_PINEN1 */
#define PBEN08_I_FLAG15_O_REG        0x2479   /* SRU_PINEN1 */
#define PBEN09_I_FLAG15_O_REG        0x2479   /* SRU_PINEN1 */
#define PBEN10_I_FLAG15_O_REG        0x2479   /* SRU_PINEN1 */
#define PBEN11_I_FLAG15_O_REG        0x247A   /* SRU_PINEN2 */
#define PBEN12_I_FLAG15_O_REG        0x247A   /* SRU_PINEN2 */
#define PBEN13_I_FLAG15_O_REG        0x247A   /* SRU_PINEN2 */
#define PBEN14_I_FLAG15_O_REG        0x247A   /* SRU_PINEN2 */
#define PBEN15_I_FLAG15_O_REG        0x247A   /* SRU_PINEN2 */
#define PBEN16_I_FLAG15_O_REG        0x247B   /* SRU_PINEN3 */
#define PBEN17_I_FLAG15_O_REG        0x247B   /* SRU_PINEN3 */
#define PBEN18_I_FLAG15_O_REG        0x247B   /* SRU_PINEN3 */
#define PBEN19_I_FLAG15_O_REG        0x247B   /* SRU_PINEN3 */
#define PBEN20_I_FLAG15_O_REG        0x247B   /* SRU_PINEN3 */

//==============================================================================
//                           End SRU MACRO definitions
//==============================================================================
#endif //NO_SRU_MACRO Not defined

#ifdef NO_SRU_MACRO
//==============================================================================
//           Signal Routing Unit (SRU) routing registers and bits
//           The defines below allow you to program the SRU by explicitly
//           programming the SRU registers instead of using the macro.
//------------------------------------------------------------------------------
//The following example assigns SRU pinbuffer 1 low so that it will be an input.
//
//      r0 = dm(SRU_PBEN0);
//      r1 = DAI_PB01_I_MASK;
//      r0 = r0 and r1;
//      r1 = PB_LOW_O;
//      r0 = r0 OR LSHIFT r1 BY DAI_PB01_I_SHIFT;
//      dm(SRU_PBEN0) = r0;

//==============================================================================
//                      Group A - Clock Routing
//------------------------------------------------------------------------------
//    (bitfields in  SRU_CLK0)
#define SPORT0_CLK_I        0:5 // location:length
#define SPORT0_CLK_I_MASK  (0xFFFFFFE0)
#define SPORT0_CLK_I_SHIFT (0)
#define SPORT1_CLK_I        5:5 // location:length of bitfield in register
#define SPORT1_CLK_I_MASK  (0xFFFFFC1F)
#define SPORT1_CLK_I_SHIFT (5)
#define SPORT2_CLK_I        10:5 // location:length of bitfield in register
#define SPORT2_CLK_I_MASK  (0xFFFF83FF)
#define SPORT2_CLK_I_SHIFT (10)
#define SPORT3_CLK_I        15:5 // location:length of bitfield in register
#define SPORT3_CLK_I_MASK  (0xFFF07FFF)
#define SPORT3_CLK_I_SHIFT (15)
#define SPORT4_CLK_I        20:5 // location:length of bitfield in register
#define SPORT4_CLK_I_MASK  (0xFE0FFFFF)
#define SPORT4_CLK_I_SHIFT (20)
#define SPORT5_CLK_I        25:5 // location:length of bitfield in register
#define SPORT5_CLK_I_MASK  (0xC1FFFFFF)
#define SPORT5_CLK_I_SHIFT (25)
//    (bitfields in  SRU_CLK1)
#define IDP0_CLK_I  15:5 // location:length of bitfield in register
#define IDP0_CLK_I_MASK  (0xFFF07FFF)
#define IDP0_CLK_I_SHIFT (15)
#define IDP1_CLK_I  20:5 // location:length of bitfield in register
#define IDP1_CLK_I_MASK  (0xFE0FFFFF)
#define IDP1_CLK_I_SHIFT (20)
#define IDP2_CLK_I  25:5 // location:length of bitfield in register
#define IDP2_CLK_I_MASK  (0xC1FFFFFF)
#define IDP2_CLK_I_SHIFT (25)
//    (bitfields in  SRU_CLK2)
#define IDP3_CLK_I  0:5 // location:length of bitfield in register
#define IDP3_CLK_I_MASK  (0xFFFFFFE0)
#define IDP3_CLK_I_SHIFT (0)
#define IDP4_CLK_I  5:5 // location:length of bitfield in register
#define IDP4_CLK_I_MASK  (0xFFFFFC1F)
#define IDP4_CLK_I_SHIFT (5)
#define IDP5_CLK_I  10:5 // location:length of bitfield in register
#define IDP5_CLK_I_MASK  (0xFFFF83FF)
#define IDP5_CLK_I_SHIFT (10)
#define IDP6_CLK_I  15:5 // location:length of bitfield in register
#define IDP6_CLK_I_MASK  (0xFFF07FFF)
#define IDP6_CLK_I_SHIFT (15)
#define IDP7_CLK_I  20:5 // location:length of bitfield in register
#define IDP7_CLK_I_MASK  (0xFE0FFFFF)
#define IDP7_CLK_I_SHIFT (20)
//    (bitfields in  SRU_CLK3)
#define PCG_EXTA_I  0:5 // location:length of bitfield in register
#define PCG_EXTA_I_MASK  (0xFFFFFFE0)
#define PCG_EXTA_I_SHIFT (0)
#define PCG_EXTB_I  5:5 // location:length of bitfield in register
#define PCG_EXTB_I_MASK  (0xFFFFFC1F)
#define PCG_EXTB_I_SHIFT (5)
//------------------------------------------------------------------------------
// Sources that Group A (CLOCK) signals can select as inputs:
//------------------------------------------------------------------------------
#define DAI_PB01_O (0x00)    // Select DAI Pin Buffer 1 for the signal's source
#define DAI_PB02_O (0x01)    // Select DAI Pin Buffer 2 for the signal's source
#define DAI_PB03_O (0x02)    // Select DAI Pin Buffer 3 for the signal's source
#define DAI_PB04_O (0x03)    // Select DAI Pin Buffer 4 for the signal's source
#define DAI_PB05_O (0x04)    // Select DAI Pin Buffer 5 for the signal's source
#define DAI_PB06_O (0x05)    // Select DAI Pin Buffer 6 for the signal's source
#define DAI_PB07_O (0x06)    // Select DAI Pin Buffer 7 for the signal's source
#define DAI_PB08_O (0x07)    // Select DAI Pin Buffer 8 for the signal's source
#define DAI_PB09_O (0x08)    // Select DAI Pin Buffer 9 for the signal's source
#define DAI_PB10_O (0x09)    // Select DAI Pin Buffer 10 for the signal's source
#define DAI_PB11_O (0x0a)    // Select DAI Pin Buffer 11 for the signal's source
#define DAI_PB12_O (0x0b)    // Select DAI Pin Buffer 12 for the signal's source
#define DAI_PB13_O (0x0c)    // Select DAI Pin Buffer 13 for the signal's source
#define DAI_PB14_O (0x0d)    // Select DAI Pin Buffer 14 for the signal's source
#define DAI_PB15_O (0x0e)    // Select DAI Pin Buffer 15 for the signal's source
#define DAI_PB16_O (0x0f)    // Select DAI Pin Buffer 16 for the signal's source
#define DAI_PB17_O (0x10)    // Select DAI Pin Buffer 17 for the signal's source
#define DAI_PB18_O (0x11)    // Select DAI Pin Buffer 18 for the signal's source
#define DAI_PB19_O (0x12)    // Select DAI Pin Buffer 19 for the signal's source
#define DAI_PB20_O (0x13)    // Select DAI Pin Buffer 20 for the signal's source
#define SPORT0_CLK_O (0x14) // Select SPORT 0 Clock for the signal's source
#define SPORT1_CLK_O (0x15) // Select SPORT 1 Clock for the signal's source
#define SPORT2_CLK_O (0x16) // Select SPORT 2 Clock for the signal's source
#define SPORT3_CLK_O (0x17) // Select SPORT 3 Clock for the signal's source
#define SPORT4_CLK_O (0x18) // Select SPORT 4 Clock for the signal's source
#define SPORT5_CLK_O (0x19) // Select SPORT 5 Clock for the signal's source
#define PCG_CLKA_O (0x1C)   // Select Precision Clock A for the signal's source
#define PCG_CLKB_O (0x1D)   // Select Precision Clock B for the signal's source
#define CLK_LOW_O  (0x1E)    // Select Logic Level Low (0) to an input
#define CLK_HIGH_O (0x1F)   // Select Logic Level High (1) to an input
//============================== end group A ===================================



//==============================================================================
//                      Group B - Serial Data Routing
//------------------------------------------------------------------------------
//    (bitfields in  SRU_DAT0)
#define SPORT0_DA_I (0:6) // location:length of bitfield in register
#define SPORT0_DA_I_MASK   (0xFFFFFFC0)
#define SPORT0_DA_I_SHIFT  (0)
#define SPORT0_DB_I (6:6) // location:length of bitfield in register
#define SPORT0_DB_I_MASK   (0xFFFFF03F)
#define SPORT0_DB_I_SHIFT  (6)
#define SPORT1_DA_I (12:6) // location:length of bitfield in register
#define SPORT1_DA_I_MASK   (0xFFFC0FFF)
#define SPORT1_DA_I_SHIFT  (12)
#define SPORT1_DB_I (18:6) // location:length of bitfield in register
#define SPORT1_DB_I_MASK   (0xFF03FFFF)
#define SPORT1_DB_I_SHIFT  (18)
#define SPORT2_DA_I (24:6) // location:length of bitfield in register
#define SPORT2_DA_I_MASK   (0xC0FFFFFF)
#define SPORT2_DA_I_SHIFT  (24)
//    (bitfields in  SRU_DAT1)
#define SPORT2_DB_I (0:6) // location:length of bitfield in register
#define SPORT2_DB_I_MASK   (0xFFFFFFC0)
#define SPORT2_DB_I_SHIFT  (0)
#define SPORT3_DA_I (6:6) // location:length of bitfield in register
#define SPORT3_DA_I_MASK   (0xFFFFF03F)
#define SPORT3_DA_I_SHIFT  (6)
#define SPORT3_DB_I (12:6) // location:length of bitfield in register
#define SPORT3_DB_I_MASK   (0xFFFC0FFF)
#define SPORT3_DB_I_SHIFT  (12)
#define SPORT4_DA_I (18:6) // location:length of bitfield in register
#define SPORT4_DA_I_MASK   (0xFF03FFFF)
#define SPORT4_DA_I_SHIFT  (18)
#define SPORT4_DB_I (24:6) // location:length of bitfield in register
#define SPORT4_DB_I_MASK   (0xC0FFFFFF)
#define SPORT4_DB_I_SHIFT  (24)
//    (bitfields in  SRU_DAT2)
#define SPORT5_DA_I (0:6) // location:length of bitfield in register
#define SPORT5_DA_I_MASK   (0xFFFFFFC0)
#define SPORT5_DA_I_SHIFT  (0)
#define SPORT5_DB_I (6:6) // location:length of bitfield in register
#define SPORT5_DB_I_MASK   (0xFFFFF03F)
#define SPORT5_DB_I_SHIFT  (6)
//    (bitfields in  SRU_DAT3)
#define IDP0_DAT_I (6:6) // location:length of bitfield in register
#define IDP0_DAT_I_MASK   (0xFFFFF03F)
#define IDP0_DAT_I_SHIFT  (6)
#define IDP1_DAT_I (12:6) // location:length of bitfield in register
#define IDP1_DAT_I_MASK   (0xFFFC0FFF)
#define IDP1_DAT_I_SHIFT  (12)
#define IDP2_DAT_I (18:6) // location:length of bitfield in register
#define IDP2_DAT_I_MASK   (0xFF03FFFF)
#define IDP2_DAT_I_SHIFT  (18)
#define IDP3_DAT_I (24:6) // location:length of bitfield in register
#define IDP3_DAT_I_MASK   (0xC0FFFFFF)
#define IDP3_DAT_I_SHIFT  (24)
//    (bitfields in  SRU_DAT4)
#define IDP4_DAT_I (0:6) // location:length of bitfield in register
#define IDP4_DAT_I_MASK   (0xFFFFFFC0)
#define IDP4_DAT_I_SHIFT  (0)
#define IDP5_DAT_I (6:6) // location:length of bitfield in register
#define IDP5_DAT_I_MASK   (0xFFFFF03F)
#define IDP5_DAT_I_SHIFT  (6)
#define IDP6_DAT_I (12:6) // location:length of bitfield in register
#define IDP6_DAT_I_MASK   (0xFFFC0FFF)
#define IDP6_DAT_I_SHIFT  (12)
#define IDP7_DAT_I (18:6) // location:length of bitfield in register
#define IDP7_DAT_I_MASK   (0xFF03FFFF)
#define IDP7_DAT_I_SHIFT  (18)
//------------------------------------------------------------------------------
// Sources that Group B (DATA) signals can select as inputs:
//------------------------------------------------------------------------------
// NOTE: In addition to the following Sources, the group B (serial data) signals
// can also select one of the 20 DAI pin buffers as a source:
//
//      DAI_PB01_O   (0x00)  // Select DAI Pin Buffer 1 for the signal's source
//      DAI_PB02_O   (0x01)  // Select DAI Pin Buffer 2 for the signal's source
//        ...
//      DAI_PB20_O   (0x13)  // Select DAI Pin Buffer 20 for the signal's source
#define SPORT0_DA_O (0x14)  // Select SPORT 0A data for the signal's source
#define SPORT0_DB_O (0x15)  // Select SPORT 0B data for the signal's source
#define SPORT1_DA_O (0x16)  // Select SPORT 1A data for the signal's source
#define SPORT1_DB_O (0x17)  // Select SPORT 1B data for the signal's source
#define SPORT2_DA_O (0x18)  // Select SPORT 2A data for the signal's source
#define SPORT2_DB_O (0x19)  // Select SPORT 2B data for the signal's source
#define SPORT3_DA_O (0x1A)  // Select SPORT 3A data for the signal's source
#define SPORT3_DB_O (0x1B)  // Select SPORT 3B data for the signal's source
#define SPORT4_DA_O (0x1C)  // Select SPORT 4A data for the signal's source
#define SPORT4_DB_O (0x1D)  // Select SPORT 4B data for the signal's source
#define SPORT5_DA_O (0x1E)  // Select SPORT 5A data for the signal's source
#define SPORT5_DB_O (0x1F)  // Select SPORT 5B data for the signal's source
#define DAT_LOW_O   (0x2A)  // Select Logic Level Low (0) as an input
#define DAT_HIGH_O  (0x2B)  // Select Logic Level High (1) as an input
//============================== end group B ===================================



//==============================================================================
//                      Group C - Frame Sync Routing
//------------------------------------------------------------------------------
//    (bitfields in  SRU_FS0)
#define SPORT0_FS_I 0:5  // location:length of bitfield in register
#define SPORT0_FS_I_MASK  (0xFFFFFFE0)
#define SPORT0_FS_I_SHIFT (0)
#define SPORT1_FS_I 5:5  // location:length of bitfield in register
#define SPORT1_FS_I_MASK  (0xFFFFFC1F)
#define SPORT1_FS_I_SHIFT (5)
#define SPORT2_FS_I 10:5 // location:length of bitfield in register
#define SPORT2_FS_I_MASK  (0xFFFF83FF)
#define SPORT2_FS_I_SHIFT (10)
#define SPORT3_FS_I 15:5 // location:length of bitfield in register
#define SPORT3_FS_I_MASK  (0xFFF07FFF)
#define SPORT3_FS_I_SHIFT (15)
#define SPORT4_FS_I 20:5 // location:length of bitfield in register
#define SPORT4_FS_I_MASK  (0xFE0FFFFF)
#define SPORT4_FS_I_SHIFT (20)
#define SPORT5_FS_I 25:5 // location:length of bitfield in register
#define SPORT5_FS_I_MASK  (0xC1FFFFFF)
#define SPORT5_FS_I_SHIFT (25)
//    (bitfields in  SRU_FS1)
#define IDP0_FS_I  15:5 // location:length of bitfield in register
#define IDP0_FS_I_MASK  (0xFFF07FFF)
#define IDP0_FS_I_SHIFT (15)
#define IDP1_FS_I  20:5 // location:length of bitfield in register
#define IDP1_FS_I_MASK  (0xFE0FFFFF)
#define IDP1_FS_I_SHIFT (20)
#define IDP2_FS_I  25:5 // location:length of bitfield in register
#define IDP2_FS_I_MASK  (0xC1FFFFFF)
#define IDP2_FS_I_SHIFT (25)
//    (bitfields in  SRU_FS2)
#define IDP3_FS_I 0:5  // location:length of bitfield in register
#define IDP3_FS_I_MASK  (0xFFFFFFE0)
#define IDP3_FS_I_SHIFT (0)
#define IDP4_FS_I 5:5  // location:length of bitfield in register
#define IDP4_FS_I_MASK  (0xFFFFFC1F)
#define IDP4_FS_I_SHIFT (5)
#define IDP5_FS_I 10:5 // location:length of bitfield in register
#define IDP5_FS_I_MASK  (0xFFFF83FF)
#define IDP5_FS_I_SHIFT (10)
#define IDP6_FS_I 15:5 // location:length of bitfield in register
#define IDP6_FS_I_MASK  (0xFFF07FFF)
#define IDP6_FS_I_SHIFT (15)
#define IDP7_FS_I 20:5 // location:length of bitfield in register
#define IDP7_FS_I_MASK  (0xFE0FFFFF)
#define IDP7_FS_I_SHIFT (20)
//------------------------------------------------------------------------------
// Sources that Group C signals can select as inputs:
//------------------------------------------------------------------------------
// NOTE: In addition to the following Sources, the group C (frame sync) signals
// can also select one of the 20 DAI pin buffers as a source:
//
//      DAI_PB01_O   (0x00)  // Select DAI Pin Buffer 1 for the signal's source
//      DAI_PB02_O   (0x01)  // Select DAI Pin Buffer 2 for the signal's source
//        ...
//      DAI_PB20_O   (0x13)  // Select DAI Pin Buffer 20 for the signal's source
#define SPORT0_FS_O (0x14)  // Select SPORT 0 FS for the signal's source
#define SPORT1_FS_O (0x15)  // Select SPORT 1 FS for the signal's source
#define SPORT2_FS_O (0x16)  // Select SPORT 2 FS for the signal's source
#define SPORT3_FS_O (0x17)  // Select SPORT 3 FS for the signal's source
#define SPORT4_FS_O (0x18)  // Select SPORT 4 FS for the signal's source
#define SPORT5_FS_O (0x19)  // Select SPORT 5 FS for the signal's source
#define PCG_FSA_O   (0x1C)  // Select Precision Clock Generator Frame Sync A
#define PCG_FSB_O   (0x1D)  // Select Precision Clock Generator Frame Sync B
#define FS_LOW_O    (0x1E)  // Connect signal-input to Logic Level Low (0)
#define FS_HIGH_O   (0x1F)  // Connect signal-input to Logic Level High (1)
//============================== end group C ===================================



//==============================================================================
//                      Group D - Pin Buffer Routing
//------------------------------------------------------------------------------
//    (bitfields in  SRU_PIN0)
#define DAI_PB01_I         0:6
#define DAI_PB01_I_MASK   (0xFFFFFFC0)
#define DAI_PB01_I_SHIFT  (0)
#define DAI_PB02_I         6:6
#define DAI_PB02_I_MASK   (0xFFFFF03F)
#define DAI_PB02_I_SHIFT  (6)
#define DAI_PB03_I         12:6
#define DAI_PB03_I_MASK   (0xFFFC0FFF)
#define DAI_PB03_I_SHIFT  (12)
#define DAI_PB04_I         18:6
#define DAI_PB04_I_MASK   (0xFF03FFFF)
#define DAI_PB04_I_SHIFT  (18)
#define DAI_PB05_I         24:6
#define DAI_PB05_I_MASK   (0xC0FFFFFF)
#define DAI_PB05_I_SHIFT  (24)
//    (bitfields in  SRU_PIN1)
#define DAI_PB06_I         0:6
#define DAI_PB06_I_MASK   (0xFFFFFFC0)
#define DAI_PB06_I_SHIFT  (0)
#define DAI_PB07_I         6:6
#define DAI_PB07_I_MASK   (0xFFFFF03F)
#define DAI_PB07_I_SHIFT  (6)
#define DAI_PB08_I         12:6
#define DAI_PB08_I_MASK   (0xFFFC0FFF)
#define DAI_PB08_I_SHIFT  (12)
#define DAI_PB09_I         18:6
#define DAI_PB09_I_MASK   (0xFF03FFFF)
#define DAI_PB09_I_SHIFT  (18)
#define DAI_PB10_I         24:6
#define DAI_PB10_I_MASK   (0xC0FFFFFF)
#define DAI_PB10_I_SHIFT  (24)
//    (bitfields in  SRU_PIN2)
#define DAI_PB11_I         0:6
#define DAI_PB11_I_MASK   (0xFFFFFFC0)
#define DAI_PB11_I_SHIFT  (0)
#define DAI_PB12_I         6:6
#define DAI_PB12_I_MASK   (0xFFFFF03F)
#define DAI_PB12_I_SHIFT  (6)
#define DAI_PB13_I         12:6
#define DAI_PB13_I_MASK   (0xFFFC0FFF)
#define DAI_PB13_I_SHIFT  (12)
#define DAI_PB14_I         18:6
#define DAI_PB14_I_MASK   (0xFF03FFFF)
#define DAI_PB14_I_SHIFT  (18)
#define DAI_PB15_I         24:6
#define DAI_PB15_I_MASK   (0xC0FFFFFF)
#define DAI_PB15_I_SHIFT  (24)
//    (bitfields in  SRU_PIN3)
#define DAI_PB16_I         0:6
#define DAI_PB16_I_MASK   (0xFFFFFFC0)
#define DAI_PB16_I_SHIFT  (0)
#define DAI_PB17_I         6:6
#define DAI_PB17_I_MASK   (0xFFFFF03F)
#define DAI_PB17_I_SHIFT  (6)
#define DAI_PB18_I         12:6
#define DAI_PB18_I_MASK   (0xFFFC0FFF)
#define DAI_PB18_I_SHIFT  (12)
#define DAI_PB19_I         18:6
#define DAI_PB19_I_MASK   (0xFF03FFFF)
#define DAI_PB19_I_SHIFT  (18)
#define DAI_PB20_I         24:6
#define DAI_PB20_I_MASK   (0xC0FFFFFF)
#define DAI_PB20_I_SHIFT  (24)
#define DAI_PB19_INVERT (BIT_30)         //Invert Pin 19
#define DAI_PB20_INVERT (BIT_31)         //Invert Pin 20
//------------------------------------------------------------------------------
// Sources that Group D signals can select as inputs:
//------------------------------------------------------------------------------
/// NOTE: In addition to the following Sources, each group C (frame sync) signal
//  can also select one of the 20 DAI bin buffers as it's source:
//
//      DAI_PB01_O   (0x00)      // Select DAI Pin Buffer 1 for source
//      DAI_PB02_O   (0x01)      // Select DAI Pin Buffer 2 for source
//        ...
//      DAI_PB20_O   (0x13)      // Select DAI Pin Buffer 20 for source
#define SPORT0_DA_PB_O    (0x14) // Select SPORT 0A data for the signal's source
#define SPORT0_DB_PB_O    (0x15) // Select SPORT 0B data for the signal's source
#define SPORT1_DA_PB_O    (0x16) // Select SPORT 1A data for the signal's source
#define SPORT1_DB_PB_O    (0x17) // Select SPORT 1B data for the signal's source
#define SPORT2_DA_PB_O    (0x18) // Select SPORT 2A data for the signal's source
#define SPORT2_DB_PB_O    (0x19) // Select SPORT 2B data for the signal's source
#define SPORT3_DA_PB_O    (0x1A) // Select SPORT 3A data for the signal's source
#define SPORT3_DB_PB_O    (0x1B) // Select SPORT 3B data for the signal's source
#define SPORT4_DA_PB_O    (0x1C) // Select SPORT 4A data for the signal's source
#define SPORT4_DB_PB_O    (0x1D) // Select SPORT 4B data for the signal's source
#define SPORT5_DA_PB_O    (0x1E) // Select SPORT 5A data for the signal's source
#define SPORT5_DB_PB_O    (0x1F) // Select SPORT 5B data for the signal's source
#define SPORT0_CLK_PB_O   (0x20) // Select SPORT 0 Clock for the signal's source
#define SPORT1_CLK_PB_O   (0x21) // Select SPORT 1 Clock for the signal's source
#define SPORT2_CLK_PB_O   (0x22) // Select SPORT 2 Clock for the signal's source
#define SPORT3_CLK_PB_O   (0x23) // Select SPORT 3 Clock for the signal's source
#define SPORT4_CLK_PB_O   (0x24) // Select SPORT 4 Clock for the signal's source
#define SPORT5_CLK_PB_O   (0x25) // Select SPORT 5 Clock for the signal's source
#define SPORT0_FS_PB_O    (0x26)  // Select SPORT 0 FS for the signal's source
#define SPORT1_FS_PB_O    (0x27)  // Select SPORT 1 FS for the signal's source
#define SPORT2_FS_PB_O    (0x28)  // Select SPORT 2 FS for the signal's source
#define SPORT3_FS_PB_O    (0x29)  // Select SPORT 3 FS for the signal's source
#define SPORT4_FS_PB_O    (0x2A)  // Select SPORT 4 FS for the signal's source
#define SPORT5_FS_PB_O    (0x2B)  // Select SPORT 5 FS for the signal's source
#define TIMER0_PB_O       (0x2C)  // Select Timer 0 for the signal's source
#define TIMER1_PB_O       (0x2D)  // Select Timer 1 for the signal's source
#define TIMER2_PB_O       (0x2E)  // Select Timer 2 for the signal's source
#define FLAG10_PB_O       (0x2F)  // Select Flag 10 for the signal's source
#define EXT_MISCB2_PB_O  (0x30)  // Select MISCB-2 for the signal's source
#define EXT_MISCB3_PB_O  (0x31)  // Select MISCB-3 for the signal's source
#define EXT_MISCB4_PB_O  (0x32)  // Select MISCB-4 for the signal's source
#define EXT_MISCB5_PB_O  (0x33)  // Select MiscB-5 for the signal's source
#define FLAG11_PB_O       (0x34)  // Select Flag 11 for the signal's source
#define FLAG12_PB_O       (0x35)  // Select Flag 12 for the signal's source
#define FLAG13_PB_O       (0x36)  // Select Flag 13 for the signal's source
#define FLAG14_PB_O       (0x37)  // Select Flag 14 for the signal's source
#define PCG_CLKA_PB_O     (0x38)  // Select PCG Clock A for the signal's source
#define PCG_CLKB_PB_O     (0x39)  // Select PCG Clock B for the signal's source
#define PCG_FSA_PB_O      (0x3A)  // Select PCGFS A for the signal's source
#define PCG_FSB_PB_O      (0x3B)  // Select PCG FS B for the signal's source
#define FLAG15_PB_O       (0x3C)  // Select Flag 15 for the signal's source
#define PB_LOW_O          (0x3E)  // Select Logic Level Low (0) to a pin buffer
#define PB_HIGH_O         (0x3F)  // Select Logic Level High (1) to a pin buffer
//============================== end group D ===================================



//==============================================================================
//                      Group E - Miscellaneous Signal Routing
//
// NOTE: Unlike the other SRU-routing registers, each bitfield in the
// SRU_EXT_MISCA and SRU_EXT_MISCB registers selects a source for MULTIPLE
// input signals. Assigning a source to one input ALSO assigns it to one or two
// others inputs.
//------------------------------------------------------------------------------
//    (bitfields in  SRU_EXT_MISCA)
#define EXT_MISCA_0_I    0:5  // location:length of bitfield in register
#define EXT_MISCA_1_I    5:5  // location:length of bitfield in register
#define EXT_MISCA2_I    10:5 // location:length of bitfield in register
#define EXT_MISCA3_I    15:5 // location:length of bitfield in register
#define EXT_MISCA4_I    20:5 // location:length of bitfield in register
#define EXT_MISCA5_I    25:5 // location:length of bitfield in register
#define INV_MISCA4     (BIT_30)            //if 1, MISCA
#define INV_MISCA5     (BIT_31)            //Select INV_MISCA5
    //Access to the same bit fields using other signals:
    //Level Sensitive DAI Interrupts:
    #define DAI_INT28_I        EXT_MISCA_0_I
    #define DAI_INT29_I        EXT_MISCA_1_I
    #define DAI_INT30_I        EXT_MISCA2_I
    #define DAI_INT31_I        EXT_MISCA3_I
    //GPIO flags:
    #define FLAG13_I           EXT_MISCA_0_I
    #define FLAG14_I           EXT_MISCA_1_I
    #define FLAG15_I           EXT_MISCA2_I
//------------------------------------------------------------------------------
//    (bitfields in  SRU_EXT_MISCB)
#define EXT_MISCB0_I    0:5  // location:length of bitfield in register
#define EXT_MISCB0_I_MASK  (0xFFFFFFE0)
#define EXT_MISCB0_I_SHIFT  (0)
#define EXT_MISCB1_I    5:5  // location:length of bitfield in register
#define EXT_MISCB1_I_MASK  (0xFFFFFC1F)
#define EXT_MISCB1_I_SHIFT  (5)
#define EXT_MISCB2_I    10:5 // location:length of bitfield in register
#define EXT_MISCB2_I_MASK  (0xFFFF83FF)
#define EXT_MISCB2_I_SHIFT  (10)
#define EXT_MISCB3_I    15:5 // location:length of bitfield in register
#define EXT_MISCB3_I_MASK  (0xFFF07FFF)
#define EXT_MISCB3_I_SHIFT  (15)
#define EXT_MISCB4_I    20:5 // location:length of bitfield in register
#define EXT_MISCB4_I_MASK  (0xFE0FFFFF)
#define EXT_MISCB4_I_SHIFT  (20)
#define EXT_MISCB5_I    25:5 // location:length of bitfield in register
#define EXT_MISCB5_I_MASK  (0xC1FFFFFF)
#define EXT_MISCB5_I_SHIFT  (25)
#define INV_MISCB4 (BIT_30)  //Invert MISCB4
#define INV_MISCB5 (BIT_31)  //Invert MISCB5
    //Access to the same bit fields using other signals:
    //level-sensitive DAI-interrupt inputs
    #define DAI_INT22_I    EXT_MISCB0_I
    #define DAI_INT23_I    EXT_MISCB1_I
    #define DAI_INT24_I    EXT_MISCB2_I
    #define DAI_INT25_I    EXT_MISCB3_I
    #define DAI_INT26_I    EXT_MISCB4_I
    #define DAI_INT27_I    EXT_MISCB5_I
    //PWM timer inputs:
    #define TIMER0_I       EXT_MISCB0_I
    #define TIMER1_I       EXT_MISCB1_I
    #define TIMER2_I       EXT_MISCB2_I
    //GPIO FLAG inputs
    #define FLAG10_I       EXT_MISCB3_I
    #define FLAG11_I       EXT_MISCB4_I
    #define FLAG12_I       EXT_MISCB5_I
//------------------------------------------------------------------------------
// Sources that Group E signals can select as inputs:
//------------------------------------------------------------------------------
/// NOTE: In addition to the following Sources, each group E (frame sync) signal
//  can also select one of the 20 DAI Pin Buffers as it's source:
//
//      DAI_PB01_O      (0x00)      // Select DAI Pin Buffer 1 for the signal's source
//      DAI_PB02_O      (0x01)      // Select DAI Pin Buffer 2 for the signal's source
//        ...
//      DAI_PB20_O      (0x13)    // Select DAI Pin Buffer 20 for the signal's source
#define TIMER0_O    (0x14)   // Select Timer 0 output as a source
#define TIMER1_O    (0x15)   // Select Timer 1 output as a source
#define TIMER2_O    (0x16)   // Select Timer 2 output as a source
#define PDAP_STRB_O (0x17)   // Select PDAP Strobe output as a source
#define PCG_CLKA_O  (0x1A)   // Select Precision Clock A Output as a source
#define PCG_FSA_O   (0x1B)   // Select Precision FS A Output as a source
#define PCG_CLKB_O  (0x1C)   // Select Precision Clock Output as a source
#define PCG_FSB_O   (0x1D)   // Select Precision FS B Output as a source
#define MISC_LOW_O  (0x1E)   // Select Logic Level Low (0) as a source
#define MISC_HIGH_O (0x1F)   // Select Logic Level High (1) as a source
//==============================================================================




//==============================================================================
//                      Group F - Pin Buffer Enable Routing
//------------------------------------------------------------------------------
//    (bitfields in  SRU_PBEN0)
#define PBEN01_I         0:6
#define PBEN01_I_MASK   (0xFFFFFFC0)
#define PBEN01_I_SHIFT  (0)
#define PBEN02_I         6:6
#define PBEN02_I_MASK   (0xFFFFF03F)
#define PBEN02_I_SHIFT  (6)
#define PBEN03_I         12:6
#define PBEN03_I_MASK   (0xFFFC0FFF)
#define PBEN03_I_SHIFT  (12)
#define PBEN04_I         18:6
#define PBEN04_I_MASK   (0xFF03FFFF)
#define PBEN04_I_SHIFT  (18)
#define PBEN05_I         24:6
#define PBEN05_I_MASK   (0xC0FFFFFF)
#define PBEN05_I_SHIFT  (24)
//    (bitfields in  SRU_PBEN1)
#define PBEN06_I         0:6
#define PBEN06_I_MASK   (0xFFFFFFC0)
#define PBEN06_I_SHIFT  (0)
#define PBEN07_I         6:6
#define PBEN07_I_MASK   (0xFFFFF03F)
#define PBEN07_I_SHIFT  (6)
#define PBEN08_I         12:6
#define PBEN08_I_MASK   (0xFFFC0FFF)
#define PBEN08_I_SHIFT  (12)
#define PBEN09_I         18:6
#define PBEN09_I_MASK   (0xFF03FFFF)
#define PBEN09_I_SHIFT  (18)
#define PBEN10_I         24:6
#define PBEN10_I_MASK   (0xC0FFFFFF)
#define PBEN10_I_SHIFT  (24)
// SRU_Pin Enable 2 Register (SRU_PBEN2)
#define PBEN11_I         0:6
#define PBEN11_I_MASK   (0xFFFFFFC0)
#define PBEN11_I_SHIFT  (0)
#define PBEN12_I         6:6
#define PBEN12_I_MASK   (0xFFFFF03F)
#define PBEN12_I_SHIFT  (6)
#define PBEN13_I         12:6
#define PBEN13_I_MASK   (0xFFFC0FFF)
#define PBEN13_I_SHIFT  (12)
#define PBEN14_I         18:6
#define PBEN14_I_MASK   (0xFF03FFFF)
#define PBEN14_I_SHIFT  (18)
#define PBEN15_I         24:6
#define PBEN15_I_MASK   (0xC0FFFFFF)
#define PBEN15_I_SHIFT  (24)
// SRU_Pin Enable 3 Register (SRU_PBEN3)
#define PBEN16_I         0:6
#define PBEN16_I_MASK   (0xFFFFFFC0)
#define PBEN16_I_SHIFT  (0)
#define PBEN17_I         6:6
#define PBEN17_I_MASK   (0xFFFFF03F)
#define PBEN17_I_SHIFT  (6)
#define PBEN18_I         12:6
#define PBEN18_I_MASK   (0xFFFC0FFF)
#define PBEN18_I_SHIFT  (12)
#define PBEN19_I         18:6
#define PBEN19_I_MASK   (0xFF03FFFF)
#define PBEN19_I_SHIFT  (18)
#define PBEN20_I         24:6
#define PBEN20_I_MASK   (0xC0FFFFFF)
#define PBEN20_I_SHIFT  (24)
//------------------------------------------------------------------------------
// Sources that Group F signals can select as inputs:
//------------------------------------------------------------------------------
#define PBEN_LOW_O    (0x00) // Select Logic Level Low (0) to an input
#define PBEN_HIGH_O   (0x01) // Select Logic Level High (1) to an input
#define EXT_MISCA_0_O (0x02) // Select MISCA0 for the signal's source
#define EXT_MISCA_1_O (0x03) // Select MISCA1 for the signal's source
#define EXT_MISCA2_O (0x04) // Select MISCA2 for the signal's source
#define EXT_MISCA3_O (0x05) // Select MISCA3 for the signal's source
#define EXT_MISCA4_O (0x06) // Select MISCA4 for the signal's source
#define EXT_MISCA5_O (0x07) // Select MISCA5 for the signal's source
#define SPORT0_CLK_O  (0x08) // SPORT 0 Clock for the signal's source
#define SPORT0_FS_O   (0x09) // SPORT 0 FS for the signal's source
#define SPORT0_DA_O   (0x0a) // SPORT 0 Data Channel A for the signal's src
#define SPORT0_DB_O   (0x0b) // SPORT 0 Data Channel B for the signal's src
#define SPORT1_CLK_O  (0x0c) // SPORT 1 Clock for the signal's source
#define SPORT1_FS_O   (0x0d) // SPORT 1 FS for the signal's source
#define SPORT1_DA_O   (0x0e) // SPORT 1 Data Channel A for the signal's src
#define SPORT1_DB_O   (0x0f) // SPORT 1 Data Channel B for the signal's src
#define SPORT2_CLK_O  (0x10) // SPORT 2 Clock for the signal's source
#define SPORT2_FS_O   (0x11) // SPORT 2 FS for the signal's source
#define SPORT2_DA_O   (0x12) // SPORT 2 Data Channel A for the signal's src
#define SPORT2_DB_O   (0x13) // SPORT 2 Data Channel B for the signal's src
#define SPORT3_CLK_O  (0x14) // SPORT 3 Clock for the signal's source
#define SPORT3_FS_O   (0x15) // SPORT 3 FS for the signal's source
#define SPORT3_DA_O   (0x16) // SPORT 3 Data Channel A for the signal's src
#define SPORT3_DB_O   (0x17) // SPORT 3 Data Channel B for the signal's src
#define SPORT4_CLK_O  (0x18) // SPORT 4 Clock for the signal's source
#define SPORT4_FS_O   (0x19) // SPORT 4 FS for the signal's source
#define SPORT4_DA_O   (0x1A) // SPORT 4 Data Channel A for the signal's src
#define SPORT4_DB_O   (0x1B) // SPORT 4 Data Channel B for the signal's src
#define SPORT5_CLK_O  (0x1C) // SPORT 5 Clock for the signal's source
#define SPORT5_FS_O   (0x1D) // SPORT 5 FS for the signal's source
#define SPORT5_DA_O   (0x1E) // SPORT 5 Data Channel A for the signal's src
#define SPORT5_DB_O   (0x1F) // SPORT 5 Data Channel B for the signal's src
#define TIMER0_O      (0x20) // Select Timer 0 for the signal's source
#define TIMER1_O      (0x21) // Select Timer 1 for the signal's source
#define TIMER2_O      (0x22) // Select Timer 2 for the signal's source
#define FLAG10_O      (0x23) // Select Flag 10 for the signal's source
#define FLAG11_O      (0x24) // Select Flag 11 for the signal's source
#define FLAG12_O      (0x25) // Select Flag 12 for the signal's source
#define FLAG13_O      (0x26) // Select Flag 13 for the signal's source
#define FLAG14_O      (0x27) // Select Flag 14 for the signal's source
#define FLAG15_O      (0x28) // Select Flag 15 for the signal's source
//==============================================================================
//                           End SRU Routing Signals
//==============================================================================
#endif // NO_SRU_MACRO






#endif // __SRU_H___



