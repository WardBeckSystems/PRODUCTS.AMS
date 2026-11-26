/************************************************************************
 *
 * packing.h
 *
 * (c) Copyright 2001-2004 Analog Devices, Inc.  All rights reserved.
 * $Revision: 1.10 $
 ************************************************************************/

#pragma once
#ifndef __NO_BUILTIN
#pragma system_header /* packing.h */
#endif
/****************************************************************
*******************  PACKING.H ********************************** 

 This file provides macros to be used in a linker description 
 file (LDF). They are used to allow code and data to be arranged 
 in external memory in a way which facilitates DMA packing
 (used in overlays).
 To use these macros place them in the SECTIONS portion of the LDF - 
as shown  in the following excerpt from a 21161N example:


 mem_pmco     {TYPE(PM RAM) START(0x40000)  LENGTH(0xFFF) WIDTH(48)}
 mem_extOVL  {TYPE(DM RAM) START(0x401000) LENGTH(0xFFF) WIDTH(16)}
 
 PROCESSOR p0
 {
      SECTIONS
        {
                .sec1 {         
                OVERLAY_INPUT { OVERLAY_OUTPUT(fft_one.ovl) 
                        INPUT_SECTIONS($OBJECTS(seg_ovlcode))
                        ALGORITHM(ALL_FIT)
                        PackDMA48from16
                }>mem_extOVL //external "live" space
        } > mem_pmco //internal "run" space

*****************************************************************
************************* DMA PACKING ****************************
The following packing commands are primarily used to store data 
and code overlays in external memory.  This data, brought in using 
DMA, must be prearanged in the order expected by the DMA packing 
logic.  To use these macros, one should declare the memory as 
TYPE(DM RAM) and must declare the WIDTH() as the physical width, 
as in the following example which shows a 16-bit external memory 
device:


ADSP-21062 
mem_ext {TYPE(DM RAM) START(0x400000) LENGTH(0xFFF) WIDTH(16)}  


!NOTE! Except for the ADSP-21161N and ADSP-2126x, the ADSP-2106x 
and the ADSP-21160 DSP's can only DMA *48* bit data to/from 8 bit memory, 
and to do so requires the use of the /BMS signal. For more information, please 
see the appropriate User's Manual or Hardware Reference:
http://www.analog.com/dsp/tech_doc/gen_purpose.html#32        

Also, it's important to note that these macros assume the DMA 
used to import the data is initialized to Most Significant Word 
First (DMAC:MSWF=1) transfers. (Except the ADSP-2126x)

The ADSP-2126x has a word-length of 32-bits for all access to 
external memory space, and these accesses use the dma controller 
to access the external space via the parallel port. 
The external memory can be of either 8- or 16-bit width. The DMA controller 
uses a sequence of either 8- or 16-bit transfers to make each 32-bit word. 
More information on Parallel Port DMA can be found in the 
ADSP-2126x Hardware Reference Manual.

The ADSP-2126x-specific packing macros below can be used to 
pack data or code overlays in external memory so that it may be transferred to
internal memory via DMA.

*****************************************************************/
#ifndef __PACKING_H_
#define __PACKING_H_

#if defined(__ADSP21060__) || defined(__ADSP21061__) || \
    defined(__ADSP21062__) || defined(__ADSP21065L__) || \
    defined(__ADSP21160__) || defined(__ADSP21161__)
  
//ADSP-2106x & ADSP-2116x:
#define PACK48into32 \
PACKING(12  B1  B2  B3  B4  B0\
            B11 B12 B5  B6  B0\
            B7  B8  B9  B10 B0)

#define PACK48into16 \
PACKING(6   B0 B0 B1 B2 B0 \
            B0 B0 B3 B4 B0 \
            B0 B0 B5 B6 B0 )

#define PACK32into16 \
PACKING(5   B0 B0 B1 B2 B0 \
            B0 B0 B3 B4 B5)
#endif

#ifdef __ADSP21161__
//ADSP-21161 ONLY:
#define PACK32into8 \
PACKING(5   B0 B0 B0 B1 B0\
            B0 B0 B0 B2 B0\
            B0 B0 B0 B3 B0\
            B0 B0 B0 B4 B5)

//ADSP-21161 ONLY:
#define PACK48into8 \
PACKING(6   B0 B0 B0 B1 B0\
            B0 B0 B0 B2 B0\
            B0 B0 B0 B3 B0\
            B0 B0 B0 B4 B0\
            B0 B0 B0 B5 B0\
            B0 B0 B0 B6 B0\
            B0 B0 B0 B0 B0\
            B0 B0 B0 B0 B0)

//ADSP-21161 ONLY:
#define PACK16into8 \
PACKING(2   B0 B0 B0 B1 B0\
            B0 B0 B0 B2 B0)
#endif


//ADSP-2126x ONLY:
#if defined(__ADSP21261__) || defined(__ADSP21262__) || \
    defined(__ADSP21262__) || defined(__ADSP21267__)

#define PACK16into8 \
PACKING(2   B0 B0 B0 B2 B0\
            B0 B0 B0 B1 B0)
 
#define PACK32into8 \
PACKING(5   B0 B0 B0 B4 B5 \
            B0 B0 B0 B3 B0\
            B0 B0 B0 B2 B0\
            B0 B0 B0 B1 B0)

#define PACK32into16 \
PACKING(5   B0 B0 B3 B4 B5 \
            B0 B0 B1 B2 B0)

#define PACK64into8 \
PACKING(8   B0 B0 B0 B8 B0 \
            B0 B0 B0 B7 B0\
            B0 B0 B0 B6 B0\
            B0 B0 B0 B5 B0\
            B0 B0 B0 B4 B0\
            B0 B0 B0 B3 B0\
            B0 B0 B0 B2 B0\
            B0 B0 B0 B1 B0)

#define PACK64into16 \
PACKING(8   B0 B0 B7 B8 B0\
            B0 B0 B5 B6 B0\
            B0 B0 B3 B4 B0\
            B0 B0 B1 B2 B0)                        
#endif

#endif
//******************  END PACKING.H *****************************/
//***************************************************************/
