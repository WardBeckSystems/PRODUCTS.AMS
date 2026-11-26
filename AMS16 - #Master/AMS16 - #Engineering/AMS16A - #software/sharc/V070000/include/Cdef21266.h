/************************************************************************
 *
 * Cdef21266.h
 *
 * (c) Copyright 2003-2004 Analog Devices, Inc.  All rights reserved.
 * $Revision: 1.11 $
 ************************************************************************/

/* ----------------------------------------------------------------------------
Cdef21266.h - SYSTEM AND IOP REGISTER BIT AND ADDRESS DEFINITIONS FOR ADSP-21266

Last Modification on: $Date: 2004/03/11 10:31:44 $

This include file contains macros definitions of the IOP registers which
allow them to be used in C or C++ programs. Each macro is similar to that
in def21060.h, except that the macro is prefixed with 'p' and the relevant
casts are include in the macro definition. They can be used as follows:

	*pSYSTAT = 0x12345678;	// Set the SYSTAT register

---------------------------------------------------------------------------- */

//==============================================================================
//
//                 I/O Processor Register Address Memory Map
//
//==============================================================================
// Emulation/Breakpoint Registers
#define pEEMUIN      ((volatile unsigned int *) 0x30020)   // Emulator Input FIFO
#define pEEMUSTAT    ((volatile unsigned int *) 0x30021)   // Enhanced Emulation Status Register
#define pEEMUOUT     ((volatile unsigned int *) 0x30022)   // Emulator Output FIFO
#define pOSPID       ((volatile unsigned int *) 0x30023)   // Operating System Process ID
#define pSYSCTL      ((volatile unsigned int *) 0x30024)   // System Control Register
#define pBRKCTL      ((volatile unsigned int *) 0x30025)   // Hardware Breakpoint Control Register
#define pREVPID      ((volatile unsigned int *) 0x30026)   // Emulation/Revision ID Register
#define pPSA1S       ((volatile unsigned int *) 0x300a0)   // Instruction Breakpoint Address Start #1
#define pPSA1E       ((volatile unsigned int *) 0x300a1)   // Instruction Breakpoint Address End #1
#define pPSA2S       ((volatile unsigned int *) 0x300a2)   // Instruction Breakpoint Address Start #2
#define pPSA2E       ((volatile unsigned int *) 0x300a3)   // Instruction Breakpoint Address End #2
#define pPSA3S       ((volatile unsigned int *) 0x300a4)   // Instruction Breakpoint Address Start #3
#define pPSA3E       ((volatile unsigned int *) 0x300a5)   // Instruction Breakpoint Address End #3
#define pPSA4S       ((volatile unsigned int *) 0x300a6)   // Instruction Breakpoint Address Start #4
#define pPSA4E       ((volatile unsigned int *) 0x300a7)   // Instruction Breakpoint Address End #4
#define pDMA1S       ((volatile unsigned int *) 0x300b2)   // Data Memory Breakpoint Address Start #1
#define pDMA1E       ((volatile unsigned int *) 0x300b3)   // Data Memory Breakpoint Address Start #1
#define pDMA2S       ((volatile unsigned int *) 0x300b4)   // Data Memory Breakpoint Address Start #2
#define pDMA2E       ((volatile unsigned int *) 0x300b5)   // Data Memory Breakpoint Address Start #2
#define pD1IC        ((volatile unsigned int *) 0x300b6)
#define pD1ID        ((volatile unsigned int *) 0x300b7)
#define pPMDAS       ((volatile unsigned int *) 0x300b8)   // Program Memory Breakpoint Address Start #1
#define pPMDAE       ((volatile unsigned int *) 0x300b9)   // Program Memory Breakpoint Address Start #1
#define pD2IC        ((volatile unsigned int *) 0x300bc)
#define pD2ID        ((volatile unsigned int *) 0x300bd)
#define pEMUN        ((volatile unsigned int *) 0x300ae)   // Number of Breakpoints before EMU interrupt
#define pIOAS        ((volatile unsigned int *) 0x300b0)   // I/O Breakpoint Address Start #1
#define pIOAE        ((volatile unsigned int *) 0x300b1)   // I/O Breakpoint Address Start #1

// Serial Port registers (SP01)
#define pSPCTL0      ((volatile unsigned int *) 0xc00) // SPORT 0 control register
#define pSPCTL1      ((volatile unsigned int *) 0xc01) // SPORT 1 control register
#define pDIV0        ((volatile unsigned int *) 0xc02)     // SPORT 0 divisor for transmit/receive SCLK0 and FS0
#define pDIV1        ((volatile unsigned int *) 0xc03)     // SPORT 1 divisor for transmit/receive SCLK1 and FS1
#define pSPMCTL01    ((volatile unsigned int *) 0xc04) // SPORTs 0 & 1 Multichannel Control Register
#define pMT0CS0      ((volatile unsigned int *) 0xc05)     // SPORT 0 multichannel tx select, channels 31 - 0
#define pMT0CS1      ((volatile unsigned int *) 0xc06)     // SPORT 0 multichannel tx select, channels 63 - 32
#define pMT0CS2      ((volatile unsigned int *) 0xc07)     // SPORT 0 multichannel tx select, channels 95 - 64
#define pMT0CS3      ((volatile unsigned int *) 0xc08)     // SPORT 0 multichannel tx select, channels 127 - 96
#define pMR1CS0      ((volatile unsigned int *) 0xc09)     // SPORT 1 multichannel rx select, channels 31 - 0
#define pMR1CS1      ((volatile unsigned int *) 0xc0A)     // SPORT 1 multichannel rx select, channels 63 - 32
#define pMR1CS2      ((volatile unsigned int *) 0xc0B)     // SPORT 1 multichannel rx select, channels 95 - 64
#define pMR1CS3      ((volatile unsigned int *) 0xc0C)     // SPORT 1 multichannel rx select, channels 127 - 96
#define pMT0CCS0     ((volatile unsigned int *) 0xc0D)     // SPORT 0 multichannel tx compand select, channels 31 - 0
#define pMT0CCS1     ((volatile unsigned int *) 0xc0E)     // SPORT 0 multichannel tx compand select, channels 63 - 32
#define pMT0CCS2     ((volatile unsigned int *) 0xc0F)     // SPORT 0 multichannel tx compand select, channels 95 - 64
#define pMT0CCS3     ((volatile unsigned int *) 0xc10)     // SPORT 0 multichannel tx compand select, channels 127 - 96
#define pMR1CCS0     ((volatile unsigned int *) 0xc11)     // SPORT 1 multichannel rx compand select, channels 31 - 0
#define pMR1CCS1     ((volatile unsigned int *) 0xc12)     // SPORT 1 multichannel rx compand select, channels 63 - 32
#define pMR1CCS2     ((volatile unsigned int *) 0xc13)     // SPORT 1 multichannel rx compand select, channels 95 - 64
#define pMR1CCS3     ((volatile unsigned int *) 0xc14)     // SPORT 1 multichannel rx compand select, channels 127 - 96
#define pSPCNT0      ((volatile unsigned int *) 0xc15) // SPORT Count register - status information for internal clock and fs
#define pSPCNT1      ((volatile unsigned int *) 0xc16) // SPORT Count register - status information for internal clock and fs
#define pIISP0A      ((volatile unsigned int *) 0xc40) // Internal memory DMA address
#define pIMSP0A      ((volatile unsigned int *) 0xc41)   // Internal memory DMA access modifier
#define pCSP0A       ((volatile unsigned int *) 0xc42) // Contains number of DMA transfers remaining
#define pCPSP0A      ((volatile unsigned int *) 0xc43) // Points to next DMA parameters
#define pIISP0B      ((volatile unsigned int *) 0xc44) // Internal memory DMA address
#define pIMSP0B      ((volatile unsigned int *) 0xc45)   // Internal memory DMA access modifier
#define pCSP0B       ((volatile unsigned int *) 0xc46) // Contains number of DMA transfers remaining
#define pCPSP0B      ((volatile unsigned int *) 0xc47) // Points to next DMA parameters
#define pIISP1A      ((volatile unsigned int *) 0xc48) // Internal memory DMA address
#define pIMSP1A      ((volatile unsigned int *) 0xc49)   // Internal memory DMA access modifier
#define pCSP1A       ((volatile unsigned int *) 0xc4A) // Contains number of DMA transfers remaining
#define pCPSP1A      ((volatile unsigned int *) 0xc4B) // Points to next DMA parameters
#define pIISP1B      ((volatile unsigned int *) 0xc4C) // Internal memory DMA address
#define pIMSP1B      ((volatile unsigned int *) 0xc4D)   // Internal memory DMA access modifier
#define pCSP1B       ((volatile unsigned int *) 0xc4E) // Contains number of DMA transfers remaining
#define pCPSP1B      ((volatile unsigned int *) 0xc4F) // Points to next DMA parameters
#define pTXSP0A      ((volatile unsigned int *) 0xc60) // SPORT 0A transmit data register
#define pRXSP0A      ((volatile unsigned int *) 0xc61) // SPORT 0A receive data register
#define pTXSP0B      ((volatile unsigned int *) 0xc62) // SPORT 0B transmit data register
#define pRXSP0B      ((volatile unsigned int *) 0xc63) // SPORT 0B receive data register
#define pTXSP1A      ((volatile unsigned int *) 0xc64) // SPORT 1A transmit data register
#define pRXSP1A      ((volatile unsigned int *) 0xc65) // SPORT 1A receive data register
#define pTXSP1B      ((volatile unsigned int *) 0xc66) // SPORT 1B transmit data register
#define pRXSP1B      ((volatile unsigned int *) 0xc67) // SPORT 1B receive data register

// Serial Port registers (SP23)
#define pSPCTL2      ((volatile unsigned int *) 0x400) // SPORT 2 control register
#define pSPCTL3      ((volatile unsigned int *) 0x401) // SPORT 3 control register
#define pDIV2        ((volatile unsigned int *) 0x402) // SPORT 2 divisor for transmit/receive SCLK2 and FS2
#define pDIV3        ((volatile unsigned int *) 0x403) // SPORT 3 divisor for transmit/receive SCLK3 and FS3
#define pSPMCTL23    ((volatile unsigned int *) 0x404) // SPORTs 2 & 3 Multichannel Control Register
#define pMT2CS0      ((volatile unsigned int *) 0x405)     // SPORT 2 multichannel tx select, channels 31 - 0
#define pMT2CS1      ((volatile unsigned int *) 0x406)     // SPORT 2 multichannel tx select, channels 63 - 32
#define pMT2CS2      ((volatile unsigned int *) 0x407)     // SPORT 2 multichannel tx select, channels 95 - 64
#define pMT2CS3      ((volatile unsigned int *) 0x408)     // SPORT 2 multichannel tx select, channels 127 - 96
#define pMR3CS0      ((volatile unsigned int *) 0x409)     // SPORT 3 multichannel rx select, channels 31 - 0
#define pMR3CS1      ((volatile unsigned int *) 0x40A)     // SPORT 3 multichannel rx select, channels 63 - 32
#define pMR3CS2      ((volatile unsigned int *) 0x40B)     // SPORT 3 multichannel rx select, channels 95 - 64
#define pMR3CS3      ((volatile unsigned int *) 0x40C)     // SPORT 3 multichannel rx select, channels 127 - 96
#define pMT2CCS0     ((volatile unsigned int *) 0x40D)     // SPORT 2 multichannel tx compand select, channels 31 - 0
#define pMT2CCS1     ((volatile unsigned int *) 0x40E)     // SPORT 2 multichannel tx compand select, channels 63 - 32
#define pMT2CCS2     ((volatile unsigned int *) 0x40F)     // SPORT 2 multichannel tx compand select, channels 95 - 64
#define pMT2CCS3     ((volatile unsigned int *) 0x410)     // SPORT 2 multichannel tx compand select, channels 127 - 96
#define pMR3CCS0     ((volatile unsigned int *) 0x411)     // SPORT 3 multichannel rx compand select, channels 31 - 0
#define pMR3CCS1     ((volatile unsigned int *) 0x412)     // SPORT 3 multichannel rx compand select, channels 63 - 32
#define pMR3CCS2     ((volatile unsigned int *) 0x413)     // SPORT 3 multichannel rx compand select, channels 95 - 64
#define pMR3CCS3     ((volatile unsigned int *) 0x414)     // SPORT 3 multichannel rx compand select, channels 127 - 96
#define pSPCNT2      ((volatile unsigned int *) 0x416) // SPORT Count register - status information for internal clock and fs
#define pIISP2A      ((volatile unsigned int *) 0x440) // Internal memory DMA address
#define pIMSP2A      ((volatile unsigned int *) 0x441)   // Internal memory DMA access modifier
#define pCSP2A       ((volatile unsigned int *) 0x442) // Contains number of DMA transfers remaining
#define pCPSP2A      ((volatile unsigned int *) 0x443) // Points to next DMA parameters
#define pIISP2B      ((volatile unsigned int *) 0x444) // Internal memory DMA address
#define pIMSP2B      ((volatile unsigned int *) 0x445)   // Internal memory DMA access modifier
#define pCSP2B       ((volatile unsigned int *) 0x446) // Contains number of DMA transfers remaining
#define pCPSP2B      ((volatile unsigned int *) 0x447) // Points to next DMA parameters
#define pIISP3A      ((volatile unsigned int *) 0x448) // Internal memory DMA address
#define pIMSP3A      ((volatile unsigned int *) 0x449)   // Internal memory DMA access modifier
#define pCSP3A       ((volatile unsigned int *) 0x44A) // Contains number of DMA transfers remaining
#define pCPSP3A      ((volatile unsigned int *) 0x44B) // Points to next DMA parameters
#define pIISP3B      ((volatile unsigned int *) 0x44C) // Internal memory DMA address
#define pIMSP3B      ((volatile unsigned int *) 0x44D)   // Internal memory DMA access modifier
#define pCSP3B       ((volatile unsigned int *) 0x44E) // Contains number of DMA transfers remaining
#define pCPSP3B      ((volatile unsigned int *) 0x44F) // Points to next DMA parameters
#define pTXSP2A      ((volatile unsigned int *) 0x460) // SPORT 2A transmit data register
#define pRXSP2A      ((volatile unsigned int *) 0x461) // SPORT 2A receive data register
#define pTXSP2B      ((volatile unsigned int *) 0x462) // SPORT 2B transmit data register
#define pRXSP2B      ((volatile unsigned int *) 0x463) // SPORT 2B receive data register
#define pTXSP3A      ((volatile unsigned int *) 0x464) // SPORT 3A transmit data register
#define pRXSP3A      ((volatile unsigned int *) 0x465) // SPORT 3A receive data register
#define pTXSP3B      ((volatile unsigned int *) 0x466) // SPORT 3B transmit data register
#define pRXSP3B      ((volatile unsigned int *) 0x467) // SPORT 3B receive data register

// Serial Port registers (SP3)
#define pSPCTL4      ((volatile unsigned int *) 0x800) // SPORT 4 control register
#define pSPCTL5      ((volatile unsigned int *) 0x801) // SPORT 5 control register
#define pDIV4        ((volatile unsigned int *) 0x802) // SPORT 4 divisor for transmit/receive SCLK4 and FS4
#define pDIV5        ((volatile unsigned int *) 0x803) // SPORT 5 divisor for transmit/receive SCLK5 and FS5
#define pSPMCTL45    ((volatile unsigned int *) 0x804) // SPORTs 4 & 5 Multichannel Control Register
#define pMT4CS0      ((volatile unsigned int *) 0x805)     // SPORT 4 multichannel tx select, channels 31 - 0
#define pMT4CS1      ((volatile unsigned int *) 0x806)     // SPORT 4 multichannel tx select, channels 63 - 32
#define pMT4CS2      ((volatile unsigned int *) 0x807)     // SPORT 4 multichannel tx select, channels 95 - 64
#define pMT4CS3      ((volatile unsigned int *) 0x808)     // SPORT 4 multichannel tx select, channels 127 - 96
#define pMR5CS0      ((volatile unsigned int *) 0x809)     // SPORT 5 multichannel rx select, channels 31 - 0
#define pMR5CS1      ((volatile unsigned int *) 0x80A)     // SPORT 5 multichannel rx select, channels 63 - 32
#define pMR5CS2      ((volatile unsigned int *) 0x80B)     // SPORT 5 multichannel rx select, channels 95 - 64
#define pMR5CS3      ((volatile unsigned int *) 0x80C)     // SPORT 5 multichannel rx select, channels 127 - 96
#define pMT4CCS0     ((volatile unsigned int *) 0x80D)     // SPORT 4 multichannel tx compand select, channels 31 - 0
#define pMT4CCS1     ((volatile unsigned int *) 0x80E)     // SPORT 4 multichannel tx compand select, channels 63 - 32
#define pMT4CCS2     ((volatile unsigned int *) 0x80F)     // SPORT 4 multichannel tx compand select, channels 95 - 64
#define pMT4CCS3     ((volatile unsigned int *) 0x810)     // SPORT 4 multichannel tx compand select, channels 127 - 96
#define pMR5CCS0     ((volatile unsigned int *) 0x811)     // SPORT 5 multichannel rx compand select, channels 31 - 0
#define pMR5CCS1     ((volatile unsigned int *) 0x812)     // SPORT 5 multichannel rx compand select, channels 63 - 32
#define pMR5CCS2     ((volatile unsigned int *) 0x813)     // SPORT 5 multichannel rx compand select, channels 95 - 64
#define pMR5CCS3     ((volatile unsigned int *) 0x814)     // SPORT 5 multichannel rx compand select, channels 127 - 96
#define pSPCNT3      ((volatile unsigned int *) 0x816) // SPORT Count register - status information for internal clock and fs
#define pIISP4A      ((volatile unsigned int *) 0x840) // Internal memory DMA address
#define pIMSP4A      ((volatile unsigned int *) 0x841)   // Internal memory DMA access modifier
#define pCSP4A       ((volatile unsigned int *) 0x842) // Contains number of DMA transfers remaining
#define pCPSP4A      ((volatile unsigned int *) 0x843) // Points to next DMA parameters
#define pIISP4B      ((volatile unsigned int *) 0x844) // Internal memory DMA address
#define pIMSP4B      ((volatile unsigned int *) 0x845)   // Internal memory DMA access modifier
#define pCSP4B       ((volatile unsigned int *) 0x846) // Contains number of DMA transfers remaining
#define pCPSP4B      ((volatile unsigned int *) 0x847) // Points to next DMA parameters
#define pIISP5A      ((volatile unsigned int *) 0x848) // Internal memory DMA address
#define pIMSP5A      ((volatile unsigned int *) 0x849)   // Internal memory DMA access modifier
#define pCSP5A       ((volatile unsigned int *) 0x84A) // Contains number of DMA transfers remaining
#define pCPSP5A      ((volatile unsigned int *) 0x84B) // Points to next DMA parameters
#define pIISP5B      ((volatile unsigned int *) 0x84C) // Internal memory DMA address
#define pIMSP5B      ((volatile unsigned int *) 0x84D)   // Internal memory DMA access modifier
#define pCSP5B       ((volatile unsigned int *) 0x84E) // Contains number of DMA transfers remaining
#define pCPSP5B      ((volatile unsigned int *) 0x84F) // Points to next DMA parameters
#define pTXSP4A      ((volatile unsigned int *) 0x860) // SPORT 4A transmit data register
#define pRXSP4A      ((volatile unsigned int *) 0x861) // SPORT 4A receive data register
#define pTXSP4B      ((volatile unsigned int *) 0x862) // SPORT 4B transmit data register
#define pRXSP4B      ((volatile unsigned int *) 0x863) // SPORT 4B receive data register
#define pTXSP5A      ((volatile unsigned int *) 0x864) // SPORT 5A transmit data register
#define pRXSP5A      ((volatile unsigned int *) 0x865) // SPORT 5A receive data register
#define pTXSP5B      ((volatile unsigned int *) 0x866) // SPORT 5B transmit data register
#define pRXSP5B      ((volatile unsigned int *) 0x867) // SPORT 5B receive data register

// SPI Registers
#define pSPICTL      ((volatile unsigned int *) 0x1000)    // SPI Control Register
#define pSPIFLG      ((volatile unsigned int *) 0x1001)    // SPI Flag register
#define pSPISTAT     ((volatile unsigned int *) 0x1002)    // SPI Status register
#define pTXSPI       ((volatile unsigned int *) 0x1003)    // SPI transmit data register
#define pRXSPI       ((volatile unsigned int *) 0x1004)    // SPI receive data register
#define pSPIBAUD     ((volatile unsigned int *) 0x1005)    // SPI baud setup register
#define pSPIRX_SHADOW    ((volatile unsigned int *) 0x1006)    // SPI receive data shadow register
#define pIISPI       ((volatile unsigned int *) 0x1080)    // Internal memory DMA address
#define pIMSPI       ((volatile unsigned int *) 0x1081)    // Internal memory DMA access modifier
#define pCSPI        ((volatile unsigned int *) 0x1082)    // Contains number of DMA transfers remaining
#define pCPSPI       ((volatile unsigned int *) 0x1083)    // Points to next DMA parameters
#define pSPIDMAC     ((volatile unsigned int *) 0x1084)    // SPI DMA control register

// Parallel port  registers
#define pPPCTL       ((volatile unsigned int *) 0x1800)    // Parallel port control register
#define pTXPP        ((volatile unsigned int *) 0x1808)    // Parallel port transmit data register
#define pRXPP        ((volatile unsigned int *) 0x1809)    // Parallel port receive data register
#define pEIPP        ((volatile unsigned int *) 0x1810)    // External memory DMA address
#define pEMPP        ((volatile unsigned int *) 0x1811)    // External memory DMA access modifier
#define pECPP        ((volatile unsigned int *) 0x1812)    // Contains number of external DMA accesses remaining
#define pIIPP        ((volatile unsigned int *) 0x1818)    // Internal memory DMA address
#define pIMPP        ((volatile unsigned int *) 0x1819)    // Internal memory DMA access modifier
#define pICPP        ((volatile unsigned int *) 0x181a)    // Contains number of DMA transfers remaining

// Timer Registers
#define pTMSTAT     ((volatile unsigned int *) 0x1400)    // GP Timer Status Register
//TMxSTAT all address the same register (TMSTAT)
#define pTM0STAT     ((volatile unsigned int *) 0x1400)    // GP Timer 0 Status register
#define pTM0CTL      ((volatile unsigned int *) 0x1401)    // GP Timer 0 Control register
#define pTM0CNT      ((volatile unsigned int *) 0x1402)    // GP Timer 0 Count register
#define pTM0PRD      ((volatile unsigned int *) 0x1403)    // GP Timer 0 Period register
#define pTM0W        ((volatile unsigned int *) 0x1404)    // GP Timer 0 Width register
#define pTM1STAT     ((volatile unsigned int *) 0x1408)    // GP Timer 1 Status register
#define pTM1CTL      ((volatile unsigned int *) 0x1409)    // GP Timer 1 Control register
#define pTM1CNT      ((volatile unsigned int *) 0x140a)    // GP Timer 1 Count register
#define pTM1PRD      ((volatile unsigned int *) 0x140b)    // GP Timer 1 Period register
#define pTM1W        ((volatile unsigned int *) 0x140c)    // GP Timer 1 Width register
#define pTM2STAT     ((volatile unsigned int *) 0x1410)    // GP Timer 2 Status register
#define pTM2CTL      ((volatile unsigned int *) 0x1411)    // GP Timer 2 Control register
#define pTM2CNT      ((volatile unsigned int *) 0x1412)    // GP Timer 2 Count register
#define pTM2PRD      ((volatile unsigned int *) 0x1413)    // GP Timer 2 Period register
#define pTM2W        ((volatile unsigned int *) 0x1414)    // GP Timer 2 Width register

// POWER MGT Registers
#define pPMCTL       ((volatile unsigned int *) 0x2000)    // Power management control register

// DAI Registers

// DMA Parameter Registers
#define pIDP_DMA_I0  ((volatile unsigned int *) 0x2400)    // IDP DMA Channel 0 Index Register
#define pIDP_DMA_I1  ((volatile unsigned int *) 0x2401)    // IDP DMA Channel 1 Index Register
#define pIDP_DMA_I2  ((volatile unsigned int *) 0x2402)    // IDP DMA Channel 2 Index Register
#define pIDP_DMA_I3  ((volatile unsigned int *) 0x2403)    // IDP DMA Channel 3 Index Register
#define pIDP_DMA_I4  ((volatile unsigned int *) 0x2404)    // IDP DMA Channel 4 Index Register
#define pIDP_DMA_I5  ((volatile unsigned int *) 0x2405)    // IDP DMA Channel 5 Index Register
#define pIDP_DMA_I6  ((volatile unsigned int *) 0x2406)    // IDP DMA Channel 6 Index Register
#define pIDP_DMA_I7  ((volatile unsigned int *) 0x2407)    // IDP DMA Channel 7 Index Register
#define pIDP_DMA_M0  ((volatile unsigned int *) 0x2410)    // IDP DMA Channel 0 Modify Register
#define pIDP_DMA_M1  ((volatile unsigned int *) 0x2411)    // IDP DMA Channel 1 Modify Register
#define pIDP_DMA_M2  ((volatile unsigned int *) 0x2412)    // IDP DMA Channel 2 Modify Register
#define pIDP_DMA_M3  ((volatile unsigned int *) 0x2413)    // IDP DMA Channel 3 Modify Register
#define pIDP_DMA_M4  ((volatile unsigned int *) 0x2414)    // IDP DMA Channel 4 Modify Register
#define pIDP_DMA_M5  ((volatile unsigned int *) 0x2415)    // IDP DMA Channel 5 Modify Register
#define pIDP_DMA_M6  ((volatile unsigned int *) 0x2416)    // IDP DMA Channel 6 Modify Register
#define pIDP_DMA_M7  ((volatile unsigned int *) 0x2417)    // IDP DMA Channel 7 Modify Register
#define pIDP_DMA_C0  ((volatile unsigned int *) 0x2420)    // IDP DMA Channel 0 Count Register
#define pIDP_DMA_C1  ((volatile unsigned int *) 0x2421)    // IDP DMA Channel 1 Count Register
#define pIDP_DMA_C2  ((volatile unsigned int *) 0x2422)    // IDP DMA Channel 2 Count Register
#define pIDP_DMA_C3  ((volatile unsigned int *) 0x2423)    // IDP DMA Channel 3 Count Register
#define pIDP_DMA_C4  ((volatile unsigned int *) 0x2424)    // IDP DMA Channel 4 Count Register
#define pIDP_DMA_C5  ((volatile unsigned int *) 0x2425)    // IDP DMA Channel 5 Count Register
#define pIDP_DMA_C6  ((volatile unsigned int *) 0x2426)    // IDP DMA Channel 6 Count Register
#define pIDP_DMA_C7  ((volatile unsigned int *) 0x2427)    // IDP DMA Channel 7 Count Register

// SRU Registers
#define pSRU_CLK0    ((volatile unsigned int *) 0x2430)    // SRU Clock Control Register 0
#define pSRU_CLK1    ((volatile unsigned int *) 0x2432)    // SRU Clock Control Register 1
#define pSRU_CLK2    ((volatile unsigned int *) 0x2433)    // SRU Clock Control Register 2
#define pSRU_CLK3    ((volatile unsigned int *) 0x2434)    // SRU Clock Control Register 3

#define pSRU_DAT0    ((volatile unsigned int *) 0x2440)    // SRU Data Control Register 0
#define pSRU_DAT1    ((volatile unsigned int *) 0x2441)    // SRU Data Control Register 1
#define pSRU_DAT2    ((volatile unsigned int *) 0x2442)    // SRU Data Control Register 2
#define pSRU_DAT3    ((volatile unsigned int *) 0x2444)    // SRU Data Control Register 3
#define pSRU_DAT4    ((volatile unsigned int *) 0x2445)    // SRU Data Control Register 4

#define pSRU_FS0     ((volatile unsigned int *) 0x2450)    // SRU FS Control Register 0
#define pSRU_FS1     ((volatile unsigned int *) 0x2452)    // SRU FS Control Register 1
#define pSRU_FS2     ((volatile unsigned int *) 0x2453)    // SRU FS Control Register 2

#define pSRU_PIN0    ((volatile unsigned int *) 0x2460)    // SRU Pin Control Register 0
#define pSRU_PIN1    ((volatile unsigned int *) 0x2461)    // SRU Pin Control Register 1
#define pSRU_PIN2    ((volatile unsigned int *) 0x2462)    // SRU Pin Control Register 2
#define pSRU_PIN3    ((volatile unsigned int *) 0x2463)    // SRU Pin Control Register 3

#define pSRU_EXT_MISCA   ((volatile unsigned int *) 0x2470)    // SRU External Misc. A Control Register
#define pSRU_EXT_MISCB   ((volatile unsigned int *) 0x2471)    // SRU External Misc. B Control Register

#define pSRU_PINEN0  ((volatile unsigned int *) 0x2478)    // SRU Pin Enable Register 0
#define pSRU_PINEN1  ((volatile unsigned int *) 0x2479)    // SRU Pin Enable Register 1
#define pSRU_PINEN2  ((volatile unsigned int *) 0x247A)    // SRU Pin Enable Register 2
#define pSRU_PINEN3  ((volatile unsigned int *) 0x247B)    // SRU Pin Enable Register 3

#define pDAI_IRPTL_FE ((volatile unsigned int *) 0x2480)   // DAI Falling Edge Interrupt Latch Register
#define pDAI_IRPTL_RE ((volatile unsigned int *) 0x2481)   // DAI Rising Edge Interrupt Latch Register
#define pDAI_IRPTL_PRI ((volatile unsigned int *) 0x2484)  // DAI Interrupt Priority Register
#define pDAI_IRPTL_H ((volatile unsigned int *) 0x2488)    // DAI High Priority Interrupt Latch Register
#define pDAI_IRPTL_L ((volatile unsigned int *) 0x2489)    // DAI Low Priority Interrupt Latch Register

#define pIDP_CTL     ((volatile unsigned int *) 0x24B0)    // IDP Control Register
#define pIDP_PP_CTL  ((volatile unsigned int *) 0x24B1)    // IDP Parallel Port Control Register

#define pDAI_STAT    ((volatile unsigned int *) 0x24B8)    // DAI Status Register
#define pDAI_PIN_STAT    ((volatile unsigned int *) 0x24B9)    // DAI Pin Status Register

#define pPCG_CTLA0    ((volatile unsigned int *) 0x24C0)    // Precision Clock A Control Register 0
#define pPCG_CTLA1    ((volatile unsigned int *) 0x24C1)    // Precision Clock A Control Register 1
#define pPCG_CTLB0    ((volatile unsigned int *) 0x24C2)    // Precision Clock B Control Register 0
#define pPCG_CTLB1    ((volatile unsigned int *) 0x24C3)    // Precision Clock B Control Register 1
#define pPCG_PW       ((volatile unsigned int *) 0x24C4)    // Precision Clock Pulse Width Control Register

#define pIDP_FIFO    ((volatile unsigned int *) 0x24D0)    // IDP FIFO packing mode register
