/*=============================================================================

    def2126x.h  (c) Copyright 2003 Analog Devices, Inc.  All rights reserved.

    SYSTEM & IOP REGISTER BIT & ADDRESS DEFINITIONS FOR ADSP-2126x
    This include file contains a list of macro "defines" to enable the
    programmer to use symbolic names for the following ADSP-2126x facilities:
     - instruction condition codes
     - system register bit definitions
     - IOP register address memory map
     - *most* IOP control/status register bit definitions

    Here are some example uses:

        bit set mode1 BR0|IRPTEN|ALUSAT;
        ustat1=BSO|HPM01|HMSWF;
        DM(SYSCTL)=ustat1;

------------------------------------------------------------------------------

    3.DEC.2002 - BM - Created
    8.DEC.2002 - MW - renamed PPCTL bits so 1 indicates true
                        PPDIR   ->PPTRAN    (transfer direction)
                        PPHC    ->PPBHC     (bus hold cycle)
                        PPEW    ->PP16      (external bus width, 0=8,1=16)

   13.DEC.2002 - MW - New comments and for SPIFLG register
                    - replaced C comment style w/ C++ style: "//"
                    - renamed SPIDCTL register -> SPIDMAC
                    - renamed SPIFLG bits
                        SPIDS   -> ISSS     (input service-select status)
                        FLSx    -> DSxEN    (SPI Device select enable)
                        SPIFLGx -> SPIDSx   (SPI Device Select control)

                    - renamed SPICTL bits
                        DF      -> MSBF     (most significant byte first)
                        ESPIDS  -> ISSEN    (input slave select enable)
                        TXBUFCLR-> TXFLSH   (Flush the transmit buffer)
                        RXBUFCLR-> RXFLSH   (Flush the receive buffer)
                        CK      -> CLKPL    (clock polarity)

                    - renamed PMCFG bits to remove misconception of N indicating 'Numerator'
                        PLLNEN  ->DIVEN    (pll divider enable)
                        PLLNx   ->PLLDx     (divide by 2,4,8, or 16)

    16.DEC.2002 - MW - Renamed SYSCTL bits:
                        FLG02IRQ0 ->IRQ0EN
                        FLG12IRQ1 ->IRQ1EN
                        FLG22IRQ1 ->IRQ2EN
                        FLG32TMXP ->TMREXPEN

                     - renamed SPIDMAC bits:
                        SPIDIR  -> SPIRCV
                        FIFOCLEAR -> FIFOFLSH
                        EINTEN  -> INTERR
                        CINTEN  -> INTEN
                        DRBSY   -> SPIOVF
                        DTXE    -> SPIUNF

    07.JAN.2003 - JT - Renamed IRPTL/IMASK/IMASKP bits:
                        SPR0I   -> SP1I
                        SPR1I   -> SP3I
                        SPR2I   -> SP5I

                     - Renamed LIRPTL bits:
                        SPT0I   -> SP0I
                        SPT1I   -> SP2I
                        SPT2I   -> SP4I
                        SPT0IMSK -> SP0IMSK
                        SPT1IMSK -> SP2IMSK
                        SPT2IMSK -> SP4IMSK
                        SPT0IMSKP -> SP0IMSKP
                        SPT1IMSKP -> SP2IMSKP
                        SPT2IMSKP -> SP4IMSKP

    21.JAN.2003 - MW - Removed MISR register definitions (only used during testing)

    23.JAN.2003 - MW - IRQ3 is reserved in SHARC-EX, removed all references

    03.MAR.2003 - MW - SPISTAT register updated (TX and RX buffers each have
                       just one bit to indicate status.)
                        RXS1,RXS0 -> RXS
                        TXS1,TXS0 -> TXS

    05.MAR.2003 - BM - Added DAI Register Definitions
                        Note: Group (A-F) field names do not match the spec
                        b/c of conflicts between names.
                        Default is _O where possible.
                        Groups A-C & F all named with _O (OUTPUT)
                        Group D named with _P (PIN)
                        Group E named with _M (MISC)


    12.MAR.2003 - BM - Added Parentheses to or'ed bits to make C-compliant
        old definition - Bit_1|Bit_2
        new definition - (Bit_1|Bit_2)

    13.MAR.2003 - BM - In PPCTL: PPES -> PPBS

    14.MAR.2003 - BM - Instituted naming convention for DMA parameter
                    registers and transfer registers (All peripherals conform)

                    All DMA parameter registers (II, IM, C, IC, EI, EM, EC):
                        IIxx -> IISPxx (Serial Port)
                        IISX -> IISPI (SPI)
                        PPII -> IIPP (Parallel Port)

                    All transfer registers:
                        TXxx -> TXSPxx (Serial Port)
                        RXxx -> RXSPxx

                        SPITX -> TXSPI (SPI)
                        SPIRX -> RXSPI

                        PPTX -> TXPP (Parallel Port)
                        PPRX -> RXPP

    17.MAR.2003 - BM -  Added TXCOL to SPISTAT
                        Changed SP22TMR -> SP23TMR

    18.MAR.2003 - BM -  Changes in SPCTL
                            DDIR -> SPTRAN
                            SENDN -> LSBF

    07.APR.2003 - BM -  Fixed IMSPI typo.

    08.APR.2003 - BM -  SPxyMCTL -> SPMCTLxy
                        In SPISTAT
                            TXE -> TUNF
                            RBSY -> ROVF

    10.APR.2003 - BM -  Removed erroneous PMCTL bits

    14.APR.2003 - MW -  Renamed PP-Waitstates PP-Duration since they specify the
                        number of core-clock cycles per PP Data-Cycle. (comments
                        added below)

                        In PPCTL
                            PPWSn -> PPDURn+1 (eg. WS3->PPDUR4, WS8->PPDUR9,etc)

    07.MAY.2003 - BM - Removed erroneous SYSCTL bits
                       Added explanation for DAI Group naming (See 05.MAR.2003)

    16.MAY.2003 - MW - commented out {{ #define WL8 0x0 //SPI Word Length = 8 }}
                       because people will be inclined to "bit set WL8" which
                       would incorrectly set bit zero.

    19.MAY.2003 - BM - Added Generic TMSTAT definition.
                       Changed TMxOVF -> TIMxOVF

    21.MAY.2003 - BM - Updated Example in header to reflect correct registers

    23.MAY.2003 - MW - Renamed SPIFLAG bits:
                            SPIDSn -> SPIFLGn

    23.MAY.2003 - BM - Added descriptions to Emulator Registers and bit
                        definitions for EEMUSTAT and BRKCTL

    27.MAY.2003 - BM - Changed all LJ CLOCK to Precision Clock
                       Opcode conflict: Bit 15 of MODE1 TRUNC -> TRUNCATE

    06.JUN.2003 - BM - SPIRX_SHADOW -> RXSPI_SHADOW

    11.JUN.2003 - MW - in Precision Clock Pulse Width Control Register (PCG_PW)
                        PWFSA (0x0000FFFC) -> PWFSA (0x0000FFFF)
                        PWFSB (0xFFFC0000) -> PWFSB (0xFFFF0000)

                     - renamed INT_MISC* -> INV_MISC*

    13.JUN.2003 - MW - Overhauled SRU-routing register/bit def's and comments

                    o Added defs to support following SRU-routing model which
                      requires the (location:length) of each bitfield. (This
                      example selects the input for SPORT0 Clock to be the
                      output of DAI Pin Buffer 18.)

                     R0=DM(SRU_CLK0);
                     R1=DAI_PB18_O;
                     R0=R0 or FDEP R1 by SPORT0_CLK_I;
                     dm(SRU_CLK0)=R0;

                    o Added missing definition of DAI_PIN_PULLUP (0x247D)
                    o Renamed DAI-Pin related fields to DAI Pin Buffer
                          DAI_Pxx -> DAI_PBxx
                          DAI_PINENxx -> DAI_PBENxx
                    o Appended routing-group letter to output signal defs,
                      for example:  SPORT5_CLK_O -> SPORT5_CLK_Oa
                                     SPORT0_DA_O  -> SPORT0_DA_Ob
                                     SPORT5_FS_O  -> SPORT5_FS_Oc
                      (note: DAI_PBxx_O sources do not require this change)

    23.JUN.2003 - MW - Deleted _BITS definitions
                     - Changed _I definitions to use start:length as follows

                     (BIT_5|BIT_6|BIT_9|BIT_10|BIT_11) -> 5:5
                     (BIT_0|BIT_1|BIT_2|BIT_3|BIT_4|BIT_5) -> 0:6
                       etc...

    11.JULY.2003 - MW - Removed SRU bit field definitions and moved them to SRU.h

    23.JULY.2003 - BM - Updated IDP_PDAP definitions to avoid ambiguity

    30.JULY.2003 - BM - Corrected TIMxEN and TIMxDIS definitions.

    10.SEPT.2003 - BM - Added REG() Macro for accessing memory mapped registers.

    20.OCT.2003  - BM - Corrected guard #ifdef position to first non-comment
                        Defined WL8 in SPICTL again. This will not cause problems.
                        (See 16.MAY.2003 comment)

    22.JAN.2004  - BM - Removed REG() Macro, use cdef21267.h instead

     9.FEB.2004  - BM - Renamed MS in SPICTL to SPIMS to avoid conflict with the
                        condition code of the same name.

=============================================================================*/

//==================================================================
// ADSP-2126x definitions
#ifndef __DEF2126x_H_
#define __DEF2126x_H_

#define BIT_0 0x00000001
#define BIT_1 0x00000002
#define BIT_2 0x00000004
#define BIT_3 0x00000008
#define BIT_4 0x00000010
#define BIT_5 0x00000020
#define BIT_6 0x00000040
#define BIT_7 0x00000080
#define BIT_8 0x00000100
#define BIT_9 0x00000200
#define BIT_10 0x00000400
#define BIT_11 0x00000800
#define BIT_12 0x00001000
#define BIT_13 0x00002000
#define BIT_14 0x00004000
#define BIT_15 0x00008000
#define BIT_16 0x00010000
#define BIT_17 0x00020000
#define BIT_18 0x00040000
#define BIT_19 0x00080000
#define BIT_20 0x00100000
#define BIT_21 0x00200000
#define BIT_22 0x00400000
#define BIT_23 0x00800000
#define BIT_24 0x01000000
#define BIT_25 0x02000000
#define BIT_26 0x04000000
#define BIT_27 0x08000000
#define BIT_28 0x10000000
#define BIT_29 0x20000000
#define BIT_30 0x40000000
#define BIT_31 0x80000000

//==============================================================================
//
//                 I/O Processor Register Address Memory Map
//
//==============================================================================
// Emulation/Breakpoint Registers
#define EEMUIN      (0x30020)   // Emulator Input FIFO
#define EEMUSTAT    (0x30021)   // Enhanced Emulation Status Register
#define EEMUOUT     (0x30022)   // Emulator Output FIFO
#define OSPID       (0x30023)   // Operating System Process ID
#define SYSCTL      (0x30024)   // System Control Register
#define BRKCTL      (0x30025)   // Hardware Breakpoint Control Register
#define REVPID      (0x30026)   // Emulation/Revision ID Register
#define PSA1S       (0x300a0)   // Instruction Breakpoint Address Start #1
#define PSA1E       (0x300a1)   // Instruction Breakpoint Address End #1
#define PSA2S       (0x300a2)   // Instruction Breakpoint Address Start #2
#define PSA2E       (0x300a3)   // Instruction Breakpoint Address End #2
#define PSA3S       (0x300a4)   // Instruction Breakpoint Address Start #3
#define PSA3E       (0x300a5)   // Instruction Breakpoint Address End #3
#define PSA4S       (0x300a6)   // Instruction Breakpoint Address Start #4
#define PSA4E       (0x300a7)   // Instruction Breakpoint Address End #4
#define DMA1S       (0x300b2)   // Data Memory Breakpoint Address Start #1
#define DMA1E       (0x300b3)   // Data Memory Breakpoint Address Start #1
#define DMA2S       (0x300b4)   // Data Memory Breakpoint Address Start #2
#define DMA2E       (0x300b5)   // Data Memory Breakpoint Address Start #2
#define D1IC        (0x300b6)
#define D1ID        (0x300b7)
#define PMDAS       (0x300b8)   // Program Memory Breakpoint Address Start #1
#define PMDAE       (0x300b9)   // Program Memory Breakpoint Address Start #1
#define D2IC        (0x300bc)
#define D2ID        (0x300bd)
#define EMUN        (0x300ae)   // Number of Breakpoints before EMU interrupt
#define IOAS        (0x300b0)   // I/O Breakpoint Address Start #1
#define IOAE        (0x300b1)   // I/O Breakpoint Address Start #1

// Serial Port registers (SP01)
#define SPCTL0      (0xc00) // SPORT 0 control register
#define SPCTL1      (0xc01) // SPORT 1 control register
#define DIV0        (0xc02)     // SPORT 0 divisor for transmit/receive SCLK0 and FS0
#define DIV1        (0xc03)     // SPORT 1 divisor for transmit/receive SCLK1 and FS1
#define SPMCTL01    (0xc04) // SPORTs 0 & 1 Multichannel Control Register
#define MT0CS0      (0xc05)     // SPORT 0 multichannel tx select, channels 31 - 0
#define MT0CS1      (0xc06)     // SPORT 0 multichannel tx select, channels 63 - 32
#define MT0CS2      (0xc07)     // SPORT 0 multichannel tx select, channels 95 - 64
#define MT0CS3      (0xc08)     // SPORT 0 multichannel tx select, channels 127 - 96
#define MR1CS0      (0xc09)     // SPORT 1 multichannel rx select, channels 31 - 0
#define MR1CS1      (0xc0A)     // SPORT 1 multichannel rx select, channels 63 - 32
#define MR1CS2      (0xc0B)     // SPORT 1 multichannel rx select, channels 95 - 64
#define MR1CS3      (0xc0C)     // SPORT 1 multichannel rx select, channels 127 - 96
#define MT0CCS0     (0xc0D)     // SPORT 0 multichannel tx compand select, channels 31 - 0
#define MT0CCS1     (0xc0E)     // SPORT 0 multichannel tx compand select, channels 63 - 32
#define MT0CCS2     (0xc0F)     // SPORT 0 multichannel tx compand select, channels 95 - 64
#define MT0CCS3     (0xc10)     // SPORT 0 multichannel tx compand select, channels 127 - 96
#define MR1CCS0     (0xc11)     // SPORT 1 multichannel rx compand select, channels 31 - 0
#define MR1CCS1     (0xc12)     // SPORT 1 multichannel rx compand select, channels 63 - 32
#define MR1CCS2     (0xc13)     // SPORT 1 multichannel rx compand select, channels 95 - 64
#define MR1CCS3     (0xc14)     // SPORT 1 multichannel rx compand select, channels 127 - 96
#define SPCNT0      (0xc15) // SPORT Count register - status information for internal clock and fs
#define SPCNT1      (0xc16) // SPORT Count register - status information for internal clock and fs
#define IISP0A      (0xc40) // Internal memory DMA address
#define IMSP0A      (0xc41)   // Internal memory DMA access modifier
#define CSP0A       (0xc42) // Contains number of DMA transfers remaining
#define CPSP0A      (0xc43) // Points to next DMA parameters
#define IISP0B      (0xc44) // Internal memory DMA address
#define IMSP0B      (0xc45)   // Internal memory DMA access modifier
#define CSP0B       (0xc46) // Contains number of DMA transfers remaining
#define CPSP0B      (0xc47) // Points to next DMA parameters
#define IISP1A      (0xc48) // Internal memory DMA address
#define IMSP1A      (0xc49)   // Internal memory DMA access modifier
#define CSP1A       (0xc4A) // Contains number of DMA transfers remaining
#define CPSP1A      (0xc4B) // Points to next DMA parameters
#define IISP1B      (0xc4C) // Internal memory DMA address
#define IMSP1B      (0xc4D)   // Internal memory DMA access modifier
#define CSP1B       (0xc4E) // Contains number of DMA transfers remaining
#define CPSP1B      (0xc4F) // Points to next DMA parameters
#define TXSP0A      (0xc60) // SPORT 0A transmit data register
#define RXSP0A      (0xc61) // SPORT 0A receive data register
#define TXSP0B      (0xc62) // SPORT 0B transmit data register
#define RXSP0B      (0xc63) // SPORT 0B receive data register
#define TXSP1A      (0xc64) // SPORT 1A transmit data register
#define RXSP1A      (0xc65) // SPORT 1A receive data register
#define TXSP1B      (0xc66) // SPORT 1B transmit data register
#define RXSP1B      (0xc67) // SPORT 1B receive data register

// Serial Port registers (SP23)
#define SPCTL2      (0x400) // SPORT 2 control register
#define SPCTL3      (0x401) // SPORT 3 control register
#define DIV2        (0x402) // SPORT 2 divisor for transmit/receive SCLK2 and FS2
#define DIV3        (0x403) // SPORT 3 divisor for transmit/receive SCLK3 and FS3
#define SPMCTL23    (0x404) // SPORTs 2 & 3 Multichannel Control Register
#define MT2CS0      (0x405)     // SPORT 2 multichannel tx select, channels 31 - 0
#define MT2CS1      (0x406)     // SPORT 2 multichannel tx select, channels 63 - 32
#define MT2CS2      (0x407)     // SPORT 2 multichannel tx select, channels 95 - 64
#define MT2CS3      (0x408)     // SPORT 2 multichannel tx select, channels 127 - 96
#define MR3CS0      (0x409)     // SPORT 3 multichannel rx select, channels 31 - 0
#define MR3CS1      (0x40A)     // SPORT 3 multichannel rx select, channels 63 - 32
#define MR3CS2      (0x40B)     // SPORT 3 multichannel rx select, channels 95 - 64
#define MR3CS3      (0x40C)     // SPORT 3 multichannel rx select, channels 127 - 96
#define MT2CCS0     (0x40D)     // SPORT 2 multichannel tx compand select, channels 31 - 0
#define MT2CCS1     (0x40E)     // SPORT 2 multichannel tx compand select, channels 63 - 32
#define MT2CCS2     (0x40F)     // SPORT 2 multichannel tx compand select, channels 95 - 64
#define MT2CCS3     (0x410)     // SPORT 2 multichannel tx compand select, channels 127 - 96
#define MR3CCS0     (0x411)     // SPORT 3 multichannel rx compand select, channels 31 - 0
#define MR3CCS1     (0x412)     // SPORT 3 multichannel rx compand select, channels 63 - 32
#define MR3CCS2     (0x413)     // SPORT 3 multichannel rx compand select, channels 95 - 64
#define MR3CCS3     (0x414)     // SPORT 3 multichannel rx compand select, channels 127 - 96
#define SPCNT2      (0x416) // SPORT Count register - status information for internal clock and fs
#define IISP2A      (0x440) // Internal memory DMA address
#define IMSP2A      (0x441)   // Internal memory DMA access modifier
#define CSP2A       (0x442) // Contains number of DMA transfers remaining
#define CPSP2A      (0x443) // Points to next DMA parameters
#define IISP2B      (0x444) // Internal memory DMA address
#define IMSP2B      (0x445)   // Internal memory DMA access modifier
#define CSP2B       (0x446) // Contains number of DMA transfers remaining
#define CPSP2B      (0x447) // Points to next DMA parameters
#define IISP3A      (0x448) // Internal memory DMA address
#define IMSP3A      (0x449)   // Internal memory DMA access modifier
#define CSP3A       (0x44A) // Contains number of DMA transfers remaining
#define CPSP3A      (0x44B) // Points to next DMA parameters
#define IISP3B      (0x44C) // Internal memory DMA address
#define IMSP3B      (0x44D)   // Internal memory DMA access modifier
#define CSP3B       (0x44E) // Contains number of DMA transfers remaining
#define CPSP3B      (0x44F) // Points to next DMA parameters
#define TXSP2A      (0x460) // SPORT 2A transmit data register
#define RXSP2A      (0x461) // SPORT 2A receive data register
#define TXSP2B      (0x462) // SPORT 2B transmit data register
#define RXSP2B      (0x463) // SPORT 2B receive data register
#define TXSP3A      (0x464) // SPORT 3A transmit data register
#define RXSP3A      (0x465) // SPORT 3A receive data register
#define TXSP3B      (0x466) // SPORT 3B transmit data register
#define RXSP3B      (0x467) // SPORT 3B receive data register

// SPI Registers
#define SPICTL      (0x1000)    // SPI Control Register
#define SPIFLG      (0x1001)    // SPI Flag register
#define SPISTAT     (0x1002)    // SPI Status register
#define TXSPI       (0x1003)    // SPI transmit data register
#define RXSPI       (0x1004)    // SPI receive data register
#define SPIBAUD     (0x1005)    // SPI baud setup register
#define RXSPI_SHADOW    (0x1006)    // SPI receive data shadow register
#define IISPI       (0x1080)    // Internal memory DMA address
#define IMSPI       (0x1081)    // Internal memory DMA access modifier
#define CSPI        (0x1082)    // Contains number of DMA transfers remaining
#define CPSPI       (0x1083)    // Points to next DMA parameters
#define SPIDMAC     (0x1084)    // SPI DMA control register

// Parallel port  registers
#define PPCTL       (0x1800)    // Parallel port control register
#define TXPP        (0x1808)    // Parallel port transmit data register
#define RXPP        (0x1809)    // Parallel port receive data register
#define EIPP        (0x1810)    // External memory DMA address
#define EMPP        (0x1811)    // External memory DMA access modifier
#define ECPP        (0x1812)    // Contains number of external DMA accesses remaining
#define IIPP        (0x1818)    // Internal memory DMA address
#define IMPP        (0x1819)    // Internal memory DMA access modifier
#define ICPP        (0x181a)    // Contains number of DMA transfers remaining

// Timer Registers
#define TMSTAT     (0x1400)    // GP Timer Status Register
//TMxSTAT all address the same register (TMSTAT)
#define TM0STAT     (0x1400)    // GP Timer 0 Status register
#define TM0CTL      (0x1401)    // GP Timer 0 Control register
#define TM0CNT      (0x1402)    // GP Timer 0 Count register
#define TM0PRD      (0x1403)    // GP Timer 0 Period register
#define TM0W        (0x1404)    // GP Timer 0 Width register
#define TM1STAT     (0x1408)    // GP Timer 1 Status register
#define TM1CTL      (0x1409)    // GP Timer 1 Control register
#define TM1CNT      (0x140a)    // GP Timer 1 Count register
#define TM1PRD      (0x140b)    // GP Timer 1 Period register
#define TM1W        (0x140c)    // GP Timer 1 Width register
#define TM2STAT     (0x1410)    // GP Timer 2 Status register
#define TM2CTL      (0x1411)    // GP Timer 2 Control register
#define TM2CNT      (0x1412)    // GP Timer 2 Count register
#define TM2PRD      (0x1413)    // GP Timer 2 Period register
#define TM2W        (0x1414)    // GP Timer 2 Width register

// POWER MGT Registers
#define PMCTL       (0x2000)    // Power management control register

// DAI Registers

// DMA Parameter Registers
#define IDP_DMA_I0  (0x2400)    // IDP DMA Channel 0 Index Register
#define IDP_DMA_I1  (0x2401)    // IDP DMA Channel 1 Index Register
#define IDP_DMA_I2  (0x2402)    // IDP DMA Channel 2 Index Register
#define IDP_DMA_I3  (0x2403)    // IDP DMA Channel 3 Index Register
#define IDP_DMA_I4  (0x2404)    // IDP DMA Channel 4 Index Register
#define IDP_DMA_I5  (0x2405)    // IDP DMA Channel 5 Index Register
#define IDP_DMA_I6  (0x2406)    // IDP DMA Channel 6 Index Register
#define IDP_DMA_I7  (0x2407)    // IDP DMA Channel 7 Index Register
#define IDP_DMA_M0  (0x2410)    // IDP DMA Channel 0 Modify Register
#define IDP_DMA_M1  (0x2411)    // IDP DMA Channel 1 Modify Register
#define IDP_DMA_M2  (0x2412)    // IDP DMA Channel 2 Modify Register
#define IDP_DMA_M3  (0x2413)    // IDP DMA Channel 3 Modify Register
#define IDP_DMA_M4  (0x2414)    // IDP DMA Channel 4 Modify Register
#define IDP_DMA_M5  (0x2415)    // IDP DMA Channel 5 Modify Register
#define IDP_DMA_M6  (0x2416)    // IDP DMA Channel 6 Modify Register
#define IDP_DMA_M7  (0x2417)    // IDP DMA Channel 7 Modify Register
#define IDP_DMA_C0  (0x2420)    // IDP DMA Channel 0 Count Register
#define IDP_DMA_C1  (0x2421)    // IDP DMA Channel 1 Count Register
#define IDP_DMA_C2  (0x2422)    // IDP DMA Channel 2 Count Register
#define IDP_DMA_C3  (0x2423)    // IDP DMA Channel 3 Count Register
#define IDP_DMA_C4  (0x2424)    // IDP DMA Channel 4 Count Register
#define IDP_DMA_C5  (0x2425)    // IDP DMA Channel 5 Count Register
#define IDP_DMA_C6  (0x2426)    // IDP DMA Channel 6 Count Register
#define IDP_DMA_C7  (0x2427)    // IDP DMA Channel 7 Count Register

// SRU Registers
#define SRU_CLK0    (0x2430)    // SRU Clock Control Register 0
#define SRU_CLK1    (0x2432)    // SRU Clock Control Register 1
#define SRU_CLK2    (0x2433)    // SRU Clock Control Register 2
#define SRU_CLK3    (0x2434)    // SRU Clock Control Register 3

#define SRU_DAT0    (0x2440)    // SRU Data Control Register 0
#define SRU_DAT1    (0x2441)    // SRU Data Control Register 1
#define SRU_DAT2    (0x2442)    // SRU Data Control Register 2
#define SRU_DAT3    (0x2444)    // SRU Data Control Register 3
#define SRU_DAT4    (0x2445)    // SRU Data Control Register 4

#define SRU_FS0     (0x2450)    // SRU FS Control Register 0
#define SRU_FS1     (0x2452)    // SRU FS Control Register 1
#define SRU_FS2     (0x2453)    // SRU FS Control Register 2

#define SRU_PIN0    (0x2460)    // SRU Pin Control Register 0
#define SRU_PIN1    (0x2461)    // SRU Pin Control Register 1
#define SRU_PIN2    (0x2462)    // SRU Pin Control Register 2
#define SRU_PIN3    (0x2463)    // SRU Pin Control Register 3

#define SRU_EXT_MISCA   (0x2470)    // SRU External Misc. A Control Register
#define SRU_EXT_MISCB   (0x2471)    // SRU External Misc. B Control Register

#define SRU_PBEN0  (0x2478)    // SRU Pin Enable Register 0
#define SRU_PBEN1  (0x2479)    // SRU Pin Enable Register 1
#define SRU_PBEN2  (0x247A)    // SRU Pin Enable Register 2
#define SRU_PBEN3  (0x247B)    // SRU Pin Enable Register 3

#define DAI_PIN_PULLUP (0x247D) // Controls whether DAI bin buffers have pullups enabled

#define DAI_IRPTL_FE (0x2480)   // DAI Falling Edge Interrupt Latch Register
#define DAI_IRPTL_RE (0x2481)   // DAI Rising Edge Interrupt Latch Register
#define DAI_IRPTL_PRI (0x2484)  // DAI Interrupt Priority Register
#define DAI_IRPTL_H (0x2488)    // DAI High Priority Interrupt Latch Register
#define DAI_IRPTL_L (0x2489)    // DAI Low Priority Interrupt Latch Register

#define IDP_CTL     (0x24B0)    // IDP Control Register
#define IDP_PP_CTL  (0x24B1)    // IDP Parallel Port Control Register

#define DAI_STAT     (0x24B8)   // DAI Status Register
#define DAI_PIN_STAT (0x24B9)   // DAI Pin Buffer Status Register

#define PCG_CTLA_0    (0x24C0)   // Precision Clock A Control Register 0
#define PCG_CTLA_1    (0x24C1)   // Precision Clock A Control Register 1
#define PCG_CTLB_0    (0x24C2)   // Precision Clock B Control Register 0
#define PCG_CTLB_1    (0x24C3)   // Precision Clock B Control Register 1
#define PCG_PW       (0x24C4)   // Precision Clock Pulse Width Control Register

#define IDP_FIFO    (0x24D0)    // IDP FIFO packing mode register


//========================================================================----
//                System Register bit definitions
//========================================================================----
// MODE1 and MMASK registers
#define BR8     (BIT_0) // Bit  0: Bit-reverse for I8
#define BR0     (BIT_1) // Bit  1: Bit-reverse for I0 (uses DMS0- only )
#define SRCU    (BIT_2) // Bit  2: Alt. register select for comp. units
#define SRD1H   (BIT_3) // Bit  3: DAG1 alt. register select (7-4)
#define SRD1L   (BIT_4) // Bit  4: DAG1 alt. register select (3-0)
#define SRD2H   (BIT_5) // Bit  5: DAG2 alt. register select (15-12)
#define SRD2L   (BIT_6) // Bit  6: DAG2 alt. register select (11-8)
#define SRRFH   (BIT_7) // Bit  7: Register file alt. select for R(15-8)
#define SRRFL   (BIT_10) // Bit 10: Register file alt. select for R(7-0)
#define NESTM   (BIT_11) // Bit 11: Interrupt nesting enable
#define IRPTEN  (BIT_12) // Bit 12: Global interrupt enable
#define ALUSAT  (BIT_13) // Bit 13: Enable ALU fixed-pt. saturation
#define SSE     (BIT_14) // Bit 14: Enable short word sign extension
#define TRUNCATE   (BIT_15) // Bit 15: 1=fltg-pt. truncation 0=Rnd to nearest
#define RND32   (BIT_16) // Bit 16: 1=32-bit fltg-pt.rounding 0=40-bit rnd
#define CSEL     (BIT_17|BIT_18) // Bit 17-18: CSelect: Bus Mastership
#define PEYEN   (BIT_21) // Bit 21: Processing Element Y enable
#define SIMD    (BIT_21) // Bit 21: Enable SIMD Mode
#define BDCST9  (BIT_22) // Bit 22: Load Broadcast for I9
#define BDCST1  (BIT_23) // Bit 23: Load Broadcast for I1
#define CBUFEN  (BIT_24) // Bit 23: Circular Buffer Enable

// MODE2 register
#define IRQ0E   (BIT_0) // Bit  0: IRQ0- 1=edge sens. 0=level sens.
#define IRQ1E   (BIT_1) // Bit  1: IRQ1- 1=edge sens. 0=level sens.
#define IRQ2E   (BIT_2) // Bit  2: IRQ2- 1=edge sens. 0=level sens.
#define CADIS   (BIT_4) // Bit  4: Cache disable
#define TIMEN   (BIT_5) // Bit  5: Timer enable
#define BUSLK   (BIT_6) // Bit  6: External bus lock
#define CAFRZ   (BIT_19) // Bit 19: Cache freeze
#define IIRAE   (BIT_20) // Bit 20: Illegal IOP Register Access Enable
#define U64MAE  (BIT_21) // Bit 21: Unaligned 64-bit Memory Access Enable

// ASTATx and ASTATy registers

#ifdef SUPPORT_DEPRECATED_USAGE
// Several of these (AV, AC, MV, SV, SZ) are assembler-reserved keywords,
   so this style is now deprecated.  If these are defined, the assembler-
   reserved keywords are still available in lowercase, e.g.,
           IF sz JUMP LABEL1.

#  define AZ    (BIT_0) // Bit  0: ALU result zero or fltg-pt. underflow
#  define AV    (BIT_1) // Bit  1: ALU overflow
#  define AN    (BIT_2) // Bit  2: ALU result negative
#  define AC    (BIT_3) // Bit  3: ALU fixed-pt. carry
#  define AS    (BIT_4) // Bit  4: ALU X input sign (ABS and MANT ops)
#  define AI    (BIT_5) // Bit  5: ALU fltg-pt. invalid operation
#  define MN    (BIT_6) // Bit  6: Multiplier result negative
#  define MV    (BIT_7) // Bit  7: Multiplier overflow
#  define MU    (BIT_8) // Bit  8: Multiplier fltg-pt. underflow
#  define MI    (BIT_9) // Bit  9: Multiplier fltg-pt. invalid operation
#  define AF    (BIT_10) // Bit 10: ALU fltg-pt. operation
#  define SV    (BIT_11) // Bit 11: Shifter overflow
#  define SZ    (BIT_12) // Bit 12: Shifter result zero
#  define SS    (BIT_13) // Bit 13: Shifter input sign
#  define BTF   (BIT_18) // Bit 18: Bit test flag for system registers
#  define CACC0 (BIT_24) // Bit 24: Compare Accumulation Bit 0
#  define CACC1 (BIT_25) // Bit 25: Compare Accumulation Bit 1
#  define CACC2 (BIT_26) // Bit 26: Compare Accumulation Bit 2
#  define CACC3 (BIT_27) // Bit 27: Compare Accumulation Bit 3
#  define CACC4 (BIT_28) // Bit 28: Compare Accumulation Bit 4
#  define CACC5 (BIT_29) // Bit 29: Compare Accumulation Bit 5
#  define CACC6 (BIT_30) // Bit 30: Compare Accumulation Bit 6
#  define CACC7 (BIT_31) // Bit 31: Compare Accumulation Bit 7

#endif

#define ASTAT_AZ      (BIT_0) // Bit  0: ALU result zero or fltg-pt. u'flow
#define ASTAT_AV      (BIT_1) // Bit  1: ALU overflow
#define ASTAT_AN      (BIT_2) // Bit  2: ALU result negative
#define ASTAT_AC      (BIT_3) // Bit  3: ALU fixed-pt. carry
#define ASTAT_AS      (BIT_4) // Bit  4: ALU X input sign(ABS and MANT ops)
#define ASTAT_AI      (BIT_5) // Bit  5: ALU fltg-pt. invalid operation
#define ASTAT_MN      (BIT_6) // Bit  6: Multiplier result negative
#define ASTAT_MV      (BIT_7) // Bit  7: Multiplier overflow
#define ASTAT_MU      (BIT_8) // Bit  8: Multiplier fltg-pt. underflow
#define ASTAT_MI      (BIT_9) // Bit  9: Multiplier fltg-pt. invalid op.
#define ASTAT_AF      (BIT_10) // Bit 10: ALU fltg-pt. operation
#define ASTAT_SV      (BIT_11) // Bit 11: Shifter overflow
#define ASTAT_SZ      (BIT_12) // Bit 12: Shifter result zero
#define ASTAT_SS      (BIT_13) // Bit 13: Shifter input sign
#define ASTAT_BTF     (BIT_18) // Bit 18: Bit test flag for system registers
#define ASTAT_CACC0   (BIT_24) // Bit 24: Compare Accumulation Bit 0
#define ASTAT_CACC1   (BIT_25) // Bit 25: Compare Accumulation Bit 1
#define ASTAT_CACC2   (BIT_26) // Bit 26: Compare Accumulation Bit 2
#define ASTAT_CACC3   (BIT_27) // Bit 27: Compare Accumulation Bit 3
#define ASTAT_CACC4   (BIT_28) // Bit 28: Compare Accumulation Bit 4
#define ASTAT_CACC5   (BIT_29) // Bit 29: Compare Accumulation Bit 5
#define ASTAT_CACC6   (BIT_30) // Bit 30: Compare Accumulation Bit 6
#define ASTAT_CACC7   (BIT_31) // Bit 31: Compare Accumulation Bit 7

// STKYx and STKYy registers
// bits 0 to 9 in both STKYx and STKYY, bits 17 to 26 in STKYx only
#define AUS     (BIT_0) // Bit  0: ALU fltg-pt. underflow
#define AVS     (BIT_1) // Bit  1: ALU fltg-pt. overflow
#define AOS     (BIT_2) // Bit  2: ALU fixed-pt. overflow
#define AIS     (BIT_5) // Bit  5: ALU fltg-pt. invalid operation
#define MOS     (BIT_6) // Bit  6: Multiplier fixed-pt. overflow
#define MVS     (BIT_7) // Bit  7: Multiplier fltg-pt. overflow
#define MUS     (BIT_8) // Bit  8: Multiplier fltg-pt. underflow
#define MIS     (BIT_9) // Bit  9: Multiplier fltg-pt. invalid operation
// STKYx register *ONLY*
#define CB7S    (BIT_17) // Bit 17: DAG1 circular buffer 7 overflow
#define CB15S   (BIT_18) // Bit 18: DAG2 circular buffer 15 overflow
#define IIRA    (BIT_19) // Bit 19: Illegal IOP Register Access
#define U64MA   (BIT_20) // Bit 20: Unaligned 64-bit Memory Access
#define PCFL    (BIT_21) // Bit 21: PC stack full
#define PCEM    (BIT_22) // Bit 22: PC stack empty
#define SSOV    (BIT_23) // Bit 23: Status stack overflow (MODE1 and ASTAT)
#define SSEM    (BIT_24) // Bit 24: Status stack empty
#define LSOV    (BIT_25) // Bit 25: Loop stack overflow
#define LSEM    (BIT_26) // Bit 26: Loop stack empty

// IRPTL and IMASK and IMASKP registers
#define EMUI    (BIT_0) // Bit  0 - Emulator Interrupt
#define RSTI    (BIT_1) // Bit  1 - Reset
#define IICDI   (BIT_2) // Bit  2 - Illegal Input Condition Detected
#define SOVFI   (BIT_3) // Bit  3 - Stack overflow
#define TMZHI   (BIT_4) // Bit  4 - Timer = 0 (high priority)
#define BKPI    (BIT_6) // Bit  6 - Hardware Breakpoint interrupt
#define IRQ2I   (BIT_8) // Bit  8 - IRQ2- asserted
#define IRQ1I   (BIT_9) // Bit  9 - IRQ1- asserted
#define IRQ0I   (BIT_10) // Bit 10 - IRQ0- asserted
#define DAIHI   (BIT_11) // Bit 11 - DAI interrupt
#define SPIHI   (BIT_12) // Bit 12 - SPI interrupt
#define GPTMR0I (BIT_13) // Bit 13 - General purpose IOP Timer = 0
#define SP1I    (BIT_14) // Bit 14 - SPORT 1 Interrupt
#define SP3I    (BIT_15) // Bit 15 - SPORT 3 Interrupt
#define CB7I    (BIT_20) // Bit 20 - Circ. buffer 7 overflow
#define CB15I   (BIT_21) // Bit 21 - Circ. buffer 15 overflow
#define TMZLI   (BIT_22) // Bit 22 - Timer = 0 (low priority)
#define FIXI    (BIT_23) // Bit 23 - Fixed-pt. overflow
#define FLTOI   (BIT_24) // Bit 24 - fltg-pt. overflow
#define FLTUI   (BIT_25) // Bit 25 - fltg-pt. underflow
#define FLTII   (BIT_26) // Bit 26 - fltg-pt. invalid
#define EMULI   (BIT_27) // Bit 27 - emulator interrupt
#define SFT0I   (BIT_28) // Bit 28 - user software int 0
#define SFT1I   (BIT_29) // Bit 29 - user software int 1
#define SFT2I   (BIT_30) // Bit 30 - user software int 2
#define SFT3I   (BIT_31) // Bit 31 - user software int 3

// LIRPTL register
#define SP0I    (BIT_0) // Bit 0 - SPORT 0 interrupt
#define SP2I    (BIT_1) // Bit 1 - SPORT 2 interrupt
#define PPI     (BIT_3) // Bit 3 - Parallel Port Interrupt
#define GPTMR1I (BIT_4) // Bit 4 - General Purpose IOP Timer 1 Interrupt
#define DAILI   (BIT_6) // Bit 6 - DAI Low Priority Interrupt
#define GPTMR2I (BIT_8) // Bit 8 - General Purpose IOP Timer 2 Interrupt
#define SPILI   (BIT_9) // Bit 9 - SPI Low Priority Interrupt
#define SP0IMSK (BIT_10)    // Bit 10 - SPORT0 Interrupt Mask
#define SP2IMSK (BIT_11)    // Bit 11 - SPORT2 Interrupt Mask
#define PPIMSK      (BIT_13)    // Bit 13 - Parallel Port Interrupt Mask
#define GPTMR1IMSK  (BIT_14)    // Bit 14 - General Purpose IOP Timer 1 Interrupt Mask
#define DAILIMSK    (BIT_16)    // Bit 16 - DAI Low Priority Interrupt Mask
#define GPTMR2IMSK  (BIT_18)    // Bit 18 - General Purpose IOP Timer 2 Interrupt Mask
#define SPILIMSK    (BIT_19)    // Bit 19 - SPI Low Priority Interrupt Mask
#define SP0IMSKP    (BIT_20)    // Bit 20 - SPORT0 Interrupt Mask Pointer
#define SP2IMSKP    (BIT_21)    // Bit 21 - SPORT2 Interrupt Mask Pointer
#define PPIMSKP     (BIT_23)    // Bit 23 - Parallel Port Interrupt Mask Pointer
#define GPTMR1IMSKP (BIT_24)    // Bit 24 - General Purpose IOP Timer 1 Interrupt Mask Pointer
#define DAILIMSKP   (BIT_26)    // Bit 26 - DAI Low Priority Interrupt Mask Pointer
#define GPTMR2IMSKP (BIT_28)    // Bit 28 - General Purpose IOP Timer 2 Interrupt Mask Pointer
#define SPILIMSKP   (BIT_29)    // Bit 19 - SPI Low Priority Interrupt Mask Pointer

// FLAGS register
// FLAGS register - programmable I/O status macro definitions
#define FLG0    (BIT_0)     // FLAG0 value (Low = '0', High = '1')
#define FLG1    (BIT_2)     // FLAG1 value (Low = '0', High = '1')
#define FLG2    (BIT_4)     // FLAG2 value (Low = '0', High = '1')
#define FLG3    (BIT_6) // FLAG3 value (Low = '0', High = '1')
#define FLG4    (BIT_8) // FLAG4 value (Low = '0', High = '1')
#define FLG5    (BIT_10)    // FLAG5 value (Low = '0', High = '1')
#define FLG6    (BIT_12)    // FLAG6 value (Low = '0', High = '1')
#define FLG7    (BIT_14)    // FLAG7 value (Low = '0', High = '1')
#define FLG8    (BIT_16)    // FLAG8 value (Low = '0', High = '1')
#define FLG9    (BIT_18)    // FLAG9 value (Low = '0', High = '1')
#define FLG10   (BIT_20)    // FLAG10 value (Low = '0', High = '1')
#define FLG11   (BIT_22)    // FLAG11 value (Low = '0', High = '1')
#define FLG12   (BIT_24)    // FLAG12 value (Low = '0', High = '1')
#define FLG13   (BIT_26)    // FLAG13 value (Low = '0', High = '1')
#define FLG14   (BIT_28)    // FLAG14 value (Low = '0', High = '1')
#define FLG15   (BIT_30)    // FLAG15 value (Low = '0', High = '1')
// FLAGS register - programmable I/O control macro definitions
#define FLG0O   (BIT_1) // FLAG0 control ('0' = flag input, '1' = flag output)
#define FLG1O   (BIT_3) // FLAG1 control ('0' = flag input, '1' = flag output)
#define FLG2O   (BIT_5) // FLAG2 control ('0' = flag input, '1' = flag output)
#define FLG3O   (BIT_7) // FLAG3 control ('0' = flag input, '1' = flag output)
#define FLG4O   (BIT_9) // FLAG4 control ('0' = flag input, '1' = flag output)
#define FLG5O   (BIT_11)    // FLAG5 control ('0' = flag input, '1' = flag output)
#define FLG6O   (BIT_13)    // FLAG6 control ('0' = flag input, '1' = flag output)
#define FLG7O   (BIT_15)    // FLAG7 control ('0' = flag input, '1' = flag output)
#define FLG8O   (BIT_17)    // FLAG8 control ('0' = flag input, '1' = flag output)
#define FLG9O   (BIT_19)    // FLAG9 control ('0' = flag input, '1' = flag output)
#define FLG10O  (BIT_21)    // FLAG10 control ('0' = flag input, '1' = flag output)
#define FLG11O  (BIT_23)    // FLAG11 control ('0' = flag input, '1' = flag output)
#define FLG12O  (BIT_25)    // FLAG12 control ('0' = flag input, '1' = flag output)
#define FLG13O  (BIT_27)    // FLAG13 control ('0' = flag input, '1' = flag output)
#define FLG14O  (BIT_29)    // FLAG14 control ('0' = flag input, '1' = flag output)
#define FLG15O  (BIT_31)    // FLAG15 control ('0' = flag input, '1' = flag output)


//========================================================================----
//
//                   IOP Control/Status Register Bit Definitions
//
//========================================================================----
// EEMUSTAT Register
#define STATPA          (BIT_0)     // (Read Only) Program Memory Breakpoint Status
#define STATDA0         (BIT_1)     // (Read Only) Data Memory Breakpoint #0 Status
#define STATDA1         (BIT_2)     // (Read Only) Data Memory Breakpoint #1 Status
#define STATIA0         (BIT_3)     // (Read Only) Instruction Breakpoint #0 Status
#define STATIA1         (BIT_4)     // (Read Only) Instruction Breakpoint #1 Status
#define STATIA2         (BIT_5)     // (Read Only) Instruction Breakpoint #2 Status
#define STATIA3         (BIT_6)     // (Read Only) Instruction Breakpoint #3 Status
#define STATIO0         (BIT_7)     // (Read Only) I/O Memory Breakpoint #0 Status
#define STATEP          (BIT_8)     // (Read Only) Ext Memory Breakpoint Status
#define EEMUOUTIRQEN    (BIT_9)     // EEMUOUT Interrupt Enable
#define EEMUOUTRDY      (BIT_10)    // (Read Only) EEMUOUT Valid Data Status
#define EEMUOUTFULL     (BIT_11)    // (Read Only) EEMUOUT FIFO Full Status
#define EEMUINFULL      (BIT_12)    // (Read Only) EEMUIN FIFO Full Status
#define EEMUENS         (BIT_13)    // (Read Only) Enhanced Emulation Feature Enable Status
#define OSPIDENS        (BIT_14)    // (Read Only) Operating System Process ID Enable Status
#define EEMUINENS       (BIT_15)    // (Read Only) EEMUIN Interrupt Enable Status
#define STATIO1         (BIT_16)    // (Read Only) I/O Memory Breakpoint #0 Status

// SYSCTL Register
#define SRST    (BIT_0) // Soft Reset
#define IIVT    (BIT_2) // Internal Interrupt Vector Table
#define IWT     (BIT_3) // Instruction word transfer (0 = data, 1 = inst)
#define DCPR    (BIT_7) // Select rotating access priority on DMA Channels
#define IMDW0   (BIT_9) // Internal memory block 0, extended data (48 bit)
#define IMDW1   (BIT_10)    // Internal memory block 1, extended data (48 bit)
#define IRQ0EN  (BIT_16)  // Selects IRQ0 interrupt mode (set) or Flag 0 mode (clear)
#define IRQ1EN  (BIT_17)  // Selects IRQ1 interrupt mode (set) or Flag 1 mode (clear)
#define IRQ2EN  (BIT_18)  // Selects IRQ2 interrupt mode (set) or Flag 2 mode (clear)
#define TMREXPEN (BIT_19) // Selects timer-expired  mode (set) or Flag 3 mode (clear)
#define PPFLGS  (BIT_20)  // Parallel Port is selected (clear) or ADDR and DATA are in FLAG mode (set)

// BRKCTL Register
#define PA1MODE     (BIT_0|BIT_1)     // PA1 Triggering Mode
#define DA1MODE     (BIT_2|BIT_3)     // DA1 Triggering Mode
#define DA2MODE     (BIT_4|BIT_5)     // DA2 Triggering Mode
#define IO1MODE     (BIT_6|BIT_7)     // IO1 Triggering Mode
#define EP1MODE     (BIT_8|BIT_9)     // EP1 Triggering Mode
#define NEGPA1      (BIT_10)    // Negate Program Memory Address Breakpoint #1
#define NEGDA1      (BIT_11)    // Negate Data Memory Address Breakpoint #1
#define NEGDA2      (BIT_12)    // Negate Data Memory Address Breakpoint #2
#define NEGIA1      (BIT_13)    // Negate Instruction Address Breakpoint #1
#define NEGIA2      (BIT_14)    // Negate Instruction Address Breakpoint #2
#define NEGIA3      (BIT_15)    // Negate Instruction Address Breakpoint #3
#define NEGIA4      (BIT_16)    // Negate Instruction Address Breakpoint #4
#define NEGIO1      (BIT_17)    // Negate I/0 Address Breakpoint #1
#define NEGEP1      (BIT_18)    // Negate External Address Breakpoint #1
#define ENBPA       (BIT_19)    // Enable Program Memory Address Breakpoints
#define ENBDA       (BIT_20)    // Enable Data Memory Address Breakpoints
#define ENBIA       (BIT_21)    // Enable Instruction Address Breakpoints
#define ENBEP       (BIT_23)    // Enable External Address Breakpoints
#define ANDBKP      (BIT_24)    // AND the Composite Breakpoints
#define UMODE       (BIT_25)    // User Mode Breakpoint Functionality Enable
#define IODISABLE   (BIT_26|BIT_27)    // I/O Breakpoints Enable


//SPICTL register
#define TIMOD1  (BIT_0) // Use core writes for transfers
#define TIMOD2  (BIT_1) // Use DMA for transfers
#define SENDZ   (BIT_2) // Send zero when SPITX buffer is empty (set) or send last word (clear)
#define GM      (BIT_3) // Overwrite with incoming data when SPIRX is full (set) or discard new data (clear)
#define ISSEN   (BIT_4) // enable Input Slave Select
#define DMISO   (BIT_5) // Disable MISO pin for broadcasts
#define WL8     (0x00000000)    // SPI Word Length = 8
#define WL16    (BIT_7)     // SPI Word Length = 16
#define WL32    (BIT_8)     // SPI Word Length = 32
#define MSBF    (BIT_9) // Send data most significant byte first (set) or LSB first (clear)
#define CPHASE  (BIT_10)    // Selects transfer format of SPI clock and SPIDSx control
#define CLKPL   (BIT_11)    // Clock polarity - 0=act.high (low when idle), 1=act.low (high when idle)
#define SPIMS   (BIT_12)    // Configure SPI as a Master (set) or Slave (clear)
#define OPD     (BIT_13)    // Open Drain Output enable
#define SPIEN   (BIT_14)    // SPI Port Enable
#define PACKEN  (BIT_15)    // Packing enable - 0 = no packing, 1 = 8-/16-bit packing
#define SGN     (BIT_16)    // Sign extend data
#define SMLS    (BIT_17)    // Seamless transfer enable
#define TXFLSH  (BIT_18)    // SPITX buffer flushed
#define RXFLSH  (BIT_19)    // SPITX buffer flushed

// SPISTAT register
#define SPIF    (BIT_0) // SPI transmit or receive transfer complete
#define MME     (BIT_1) // Multimaster error
#define TUNF    (BIT_2) // TXSPI transmission error (underflow)
#define TXS     (BIT_3) // TXSPI data buffer status
#define ROVF    (BIT_4) // RXSPI reception error (overflow)
#define RXS     (BIT_5) // RXSPI data buffer status
#define TXCOL   (BIT_6) // TXSPI transmit collision


// SPIFLG register - only in effect when SPI port enabled in master mode. Otherwise
// FLG0-FLG3 controlled by FLAGS register
#define DS0EN   (BIT_0) // Disable FLG0 & Enable SPI device-select-0 when CPHASE=0
#define DS1EN   (BIT_1) // Disable FLG1 & Enable SPI device-select-1 when CPHASE=0
#define DS2EN   (BIT_2) // Disable FLG2 & Enable SPI device-select-2 when CPHASE=0
#define DS3EN   (BIT_3) // Disable FLG3 & Enable SPI device-select-3 when CPHASE=0
#define ISSS    (BIT_7) // Reflects status of input slave select pin (dsp as slave)
#define SPIFLG0 (BIT_8) // If SPICTL:CPHASE=1, SW must manually control slave select signals
#define SPIFLG1 (BIT_9) //    using these SPIFLGx bits. If CPHASE=0, device-selects are
#define SPIFLG2 (BIT_10)//    automatically controlled by the SPI hardware, and these SPIDSx
#define SPIFLG3 (BIT_11)//    bits are ignored.

// SPIDMAC Register
#define SPIDEN  (BIT_0) // DMA Enable
#define SPIRCV  (BIT_1) // DMA Read when set, Transmit when cleared.
#define INTEN   (BIT_2) // Enable Interrupt when DMA transfer complete.
#define SPICHEN (BIT_4) // SPI DMA Chaining enable
#define FIFOFLSH (BIT_7)    // clear the 4-deep DMA FIFO (seperate from SPIRX and SPITX buffers)
#define INTERR  (BIT_8) // Enable interrupt on error
#define SPIOVF  (BIT_9) // Receive Overflow error (data rx'd when rx buffer full)
#define SPIUNF  (BIT_10)    // Transmit Overflow error
#define SPIMME  (BIT_11)    // Multi-master error
#define SPIS0   (BIT_12)  // SPI FIFO buffer status Bit 0
#define SPIS1   (BIT_13)  // SPI FIFO buffer status Bit 1
#define SPIERRS (BIT_14)    // DMA error status
#define SPIDMAS (BIT_15)    // DMA transfer status
#define SPICHS  (BIT_16)    // DMA Chaining status

// SPMCTL01, SPMCTL23, SPMCTL45 registers
#define MCEA    (BIT_0) // Multichannel Mode Enable for channel A
#define MFD0    (0x00000000)    // no frame delay, multichannel FS pulse in same SCLK cycle as first data bit
#define MFD1    (BIT_1) // multichannel mode 1 cycle frame sync delay
#define MFD2    (BIT_2) // multichannel mode 2 cycle frame sync delay
#define MFD3    (BIT_1|BIT_2)   // multichannel mode 3 cycle frame sync delay
#define MFD4    (BIT_3  // multichannel mode 4 cycle frame sync delay
#define MFD5    (BIT_1|BIT_3)   // multichannel mode 5 cycle frame sync delay
#define MFD6    (BIT_2|BIT_3)   // multichannel mode 6 cycle frame sync delay
#define MFD7    (BIT_1|BIT_2|BIT_3) // multichannel mode 7 cycle frame sync delay
#define MFD8    (BIT_4) // multichannel mode 8 cycle frame sync delay
#define MFD9    (BIT_1|BIT_4)   // multichannel mode 9 cycle frame sync delay
#define MFD10   (BIT_2|BIT_4)   // multichannel mode 10 cycle frame sync delay
#define MFD11   (BIT_1|BIT_2|BIT_4) // multichannel mode 11 cycle frame sync delay
#define MFD12   (BIT_3|BIT_4)   // multichannel mode 12 cycle frame sync delay
#define MFD13   (BIT_1|BIT_3|BIT_4) // multichannel mode 13 cycle frame sync delay
#define MFD14   (BIT_2|BIT_3|BIT_4) // multichannel mode 14 cycle frame sync delay
#define MFD15   (BIT_1|BIT_2|BIT_3|BIT_4)   // multichannel mode 15 cycle frame sync delay
#define NCH     (0x00000FE0)    // Number of MCM channels - 1
#define NCH0    (0x00000000)    // 1 Channel
#define NCH1    (BIT_5) // 2 Channels
#define NCH2    (BIT_6) // 3 Channels
#define NCH3    (BIT_5|BIT_6)   // 4 Channels
#define NCH4    (BIT_7) // 5 Channels
#define NCH5    (BIT_5|BIT_7)   // 6 Channels
#define NCH6    (BIT_6|BIT_7)   // 7 Channels
#define NCH7    (BIT_5|BIT_6|BIT_7) // 8 Channels
#define NCH8    (BIT_8) // 9 Channels
#define NCH9    (BIT_5|BIT_8)   // 10 Channels
#define NCH10   (BIT_6|BIT_8)   // 11 Channels
#define NCH11   (BIT_5|BIT_6|BIT_8) // 12 Channels
#define NCH12   (BIT_7|BIT_8)   // 13 Channels
#define NCH13   (BIT_5|BIT_7|BIT_8) // 14 Channels
#define NCH14   (BIT_6|BIT_7|BIT_8) // 15 Channels
#define NCH15   (BIT_5|BIT_6|BIT_7|BIT_8)   // 16 Channels
#define NCH16   (BIT_9) // 17 Channels
#define NCH17   (BIT_5|BIT_9)   // 18 Channels
#define NCH18   (BIT_6|BIT_9)   // 19 Channels
#define NCH19   (BIT_5|BIT_6|BIT_9) // 20 Channels
#define NCH20   (BIT_7|BIT_9)   // 21 Channels
#define NCH21   (BIT_5|BIT_7|BIT_9) // 22 Channels
#define NCH22   (BIT_6|BIT_7|BIT_9) // 23 Channels
#define NCH23   (BIT_5|BIT_6|BIT_7|BIT_9)   // 24 Channels
#define NCH24   (BIT_8|BIT_9)   // 25 Channels
#define NCH25   (BIT_5|BIT_8|BIT_9) // 26 Channels
#define NCH26   (BIT_6|BIT_8|BIT_9) // 27 Channels
#define NCH27   (BIT_5|BIT_6|BIT_8|BIT_9)   // 28 Channels
#define NCH28   (BIT_7|BIT_8|BIT_9) // 29 Channels
#define NCH29   (BIT_5|BIT_7|BIT_8|BIT_9)   // 30 Channels
#define NCH30   (BIT_6|BIT_7|BIT_8|BIT_9)   // 31 Channels
#define NCH31   (BIT_5|BIT_6|BIT_7|BIT_8|BIT_9) // 32 Channels
#define NCH32   (BIT_10)    // 33 Channels
#define NCH33   (BIT_5|BIT_10)  // 34 Channels
#define NCH34   (BIT_6|BIT_10)  // 35 Channels
#define NCH35   (BIT_5|BIT_6|BIT_10)    // 36 Channels
#define NCH36   (BIT_7|BIT_10)  // 37 Channels
#define NCH37   (BIT_5|BIT_7|BIT_10)    // 38 Channels
#define NCH38   (BIT_6|BIT_7|BIT_10)    // 39 Channels
#define NCH39   (BIT_5|BIT_6|BIT_7|BIT_10)  // 40 Channels
#define NCH40   (BIT_8|BIT_10)  // 41 Channels
#define NCH41   (BIT_5|BIT_8|BIT_10)    // 42 Channels
#define NCH42   (BIT_6|BIT_8|BIT_10)    // 43 Channels
#define NCH43   (BIT_5|BIT_6|BIT_8|BIT_10)  // 44 Channels
#define NCH44   (BIT_7|BIT_8|BIT_10)    // 45 Channels
#define NCH45   (BIT_5|BIT_7|BIT_8|BIT_10)  // 46 Channels
#define NCH46   (BIT_6|BIT_7|BIT_8|BIT_10)  // 47 Channels
#define NCH47   (BIT_5|BIT_6|BIT_7|BIT_8|BIT_10)    // 48 Channels
#define NCH48   (BIT_9|BIT_10)  // 49 Channels
#define NCH49   (BIT_5|BIT_9|BIT_10)    // 50 Channels
#define NCH50   (BIT_6|BIT_9|BIT_10)    // 51 Channels
#define NCH51   (BIT_5|BIT_6|BIT_9|BIT_10)  // 52 Channels
#define NCH52   (BIT_7|BIT_9|BIT_10)    // 53 Channels
#define NCH53   (BIT_5|BIT_7|BIT_9|BIT_10)  // 54 Channels
#define NCH54   (BIT_6|BIT_7|BIT_9|BIT_10)  // 55 Channels
#define NCH55   (BIT_5|BIT_6|BIT_7|BIT_9|BIT_10)    // 56 Channels
#define NCH56   (BIT_8|BIT_9|BIT_10)    // 57 Channels
#define NCH57   (BIT_5|BIT_8|BIT_9|BIT_10)  // 58 Channels
#define NCH58   (BIT_6|BIT_8|BIT_9|BIT_10)  // 59 Channels
#define NCH59   (BIT_5|BIT_6|BIT_8|BIT_9|BIT_10)    // 60 Channels
#define NCH60   (BIT_7|BIT_8|BIT_9|BIT_10)  // 61 Channels
#define NCH61   (BIT_5|BIT_7|BIT_8|BIT_9|BIT_10)    // 62 Channels
#define NCH62   (BIT_6|BIT_7|BIT_8|BIT_9|BIT_10) // 63 Channels
#define NCH63   (BIT_5|BIT_6|BIT_7|BIT_8|BIT_9|BIT_10)  // 64 Channels
#define NCH64   (BIT_11)    // 65 Channels
#define NCH65   (BIT_5|BIT_11)  // 66 Channels
#define NCH66   (BIT_6|BIT_11)  // 67 Channels
#define NCH67   (BIT_5|BIT_6|BIT_11)    // 68 Channels
#define NCH68   (BIT_7|BIT_11)  // 69 Channels
#define NCH69   (BIT_5|BIT_7|BIT_11)    // 70 Channels
#define NCH70   (BIT_6|BIT_7|BIT_11)    // 71 Channels
#define NCH71   (BIT_5|BIT_6|BIT_7|BIT_11)  // 72 Channels
#define NCH72   (BIT_8|BIT_11)  // 73 Channels
#define NCH73   (BIT_5|BIT_8|BIT_11)    // 74 Channels
#define NCH74   (BIT_6|BIT_8|BIT_11)    // 75 Channels
#define NCH75   (BIT_5|BIT_6|BIT_8|BIT_11)  // 76 Channels
#define NCH76   (BIT_7|BIT_8|BIT_11)    // 77 Channels
#define NCH77   (BIT_5|BIT_7|BIT_8|BIT_11)  // 78 Channels
#define NCH78   (BIT_6|BIT_7|BIT_8|BIT_11)  // 79 Channels
#define NCH79   (BIT_5|BIT_6|BIT_7|BIT_8|BIT_11)    // 80 Channels
#define NCH80   (BIT_9|BIT_11)  // 81 Channels
#define NCH81   (BIT_5|BIT_9|BIT_11)    // 82 Channels
#define NCH82   (BIT_6|BIT_9|BIT_11)    // 83 Channels
#define NCH83   (BIT_5|BIT_6|BIT_9|BIT_11)  // 84 Channels
#define NCH84   (BIT_7|BIT_9|BIT_11)    // 85 Channels
#define NCH85   (BIT_5|BIT_7|BIT_9|BIT_11)  // 86 Channels
#define NCH86   (BIT_6|BIT_7|BIT_9|BIT_11)  // 87 Channels
#define NCH87   (BIT_5|BIT_6|BIT_7|BIT_9|BIT_11)    // 88 Channels
#define NCH88   (BIT_8|BIT_9|BIT_11)    // 89 Channels
#define NCH89   (BIT_5|BIT_8|BIT_9|BIT_11)  // 90 Channels
#define NCH90   (BIT_6|BIT_8|BIT_9|BIT_11)  // 91 Channels
#define NCH91   (BIT_5|BIT_6|BIT_8|BIT_9|BIT_11)    // 92 Channels
#define NCH92   (BIT_7|BIT_8|BIT_9|BIT_11)  // 93 Channels
#define NCH93   (BIT_5|BIT_7|BIT_8|BIT_9|BIT_11)    // 94 Channels
#define NCH94   (BIT_6|BIT_7|BIT_8|BIT_9|BIT_11)    // 95 Channels
#define NCH95   (BIT_5|BIT_6|BIT_7|BIT_8|BIT_9|BIT_11)  // 96 Channels
#define NCH96   (BIT_10|BIT_11) // 97 Channel
#define NCH97   (BIT_5|BIT_10|BIT_11)   // 98 Channels
#define NCH98   (BIT_6|BIT_10|BIT_11)   // 99 Channels
#define NCH99   (BIT_5|BIT_6|BIT_10|BIT_11) // 100 Channels
#define NCH100  (BIT_7|BIT_10|BIT_11)   // 101 Channels
#define NCH101  (BIT_5|BIT_7|BIT_10|BIT_11) // 102 Channels
#define NCH102  (BIT_6|BIT_7|BIT_10|BIT_11) // 103 Channels
#define NCH103  (BIT_5|BIT_6|BIT_7|BIT_10|BIT_11)   // 104 Channels
#define NCH104  (BIT_8|BIT_10|BIT_11)   // 105 Channels
#define NCH105  (BIT_5|BIT_8|BIT_10|BIT_11) // 106 Channels
#define NCH106  (BIT_6|BIT_8|BIT_10|BIT_11) // 107 Channels
#define NCH107  (BIT_5|BIT_6|BIT_8|BIT_10|BIT_11)   // 108 Channels
#define NCH108  (BIT_7|BIT_8|BIT_10|BIT_11) // 109 Channels
#define NCH109  (BIT_5|BIT_7|BIT_8|BIT_10|BIT_11)   // 110 Channels
#define NCH110  (BIT_6|BIT_7|BIT_8|BIT_10|BIT_11)   // 111 Channels
#define NCH111  (BIT_5|BIT_6|BIT_7|BIT_8|BIT_10|BIT_11) // 112 Channels
#define NCH112  (BIT_9|BIT_10|BIT_11)   // 113 Channels
#define NCH113  (BIT_5|BIT_9|BIT_10|BIT_11) // 114 Channels
#define NCH114  (BIT_6|BIT_9|BIT_10|BIT_11) // 115 Channels
#define NCH115  (BIT_5|BIT_6|BIT_9|BIT_10|BIT_11)   // 116 Channels
#define NCH116  (BIT_7|BIT_9|BIT_10|BIT_11) // 117 Channels
#define NCH117  (BIT_5|BIT_7|BIT_9|BIT_10|BIT_11)   // 118 Channels
#define NCH118  (BIT_6|BIT_7|BIT_9|BIT_10|BIT_11)   // 119 Channels
#define NCH119  (BIT_5|BIT_6|BIT_7|BIT_9|BIT_10|BIT_11) // 120 Channels
#define NCH120  (BIT_8|BIT_9|BIT_10|BIT_11) // 121 Channels
#define NCH121  (BIT_5|BIT_8|BIT_9|BIT_10|BIT_11)   // 122 Channels
#define NCH122  (BIT_6|BIT_8|BIT_9|BIT_10|BIT_11)   // 123 Channels
#define NCH123  (BIT_5|BIT_6|BIT_8|BIT_9|BIT_10|BIT_11) // 124 Channels
#define NCH124  (BIT_7|BIT_8|BIT_9|BIT_10|BIT_11)   // 125 Channels
#define NCH125  (BIT_5|BIT_7|BIT_8|BIT_9|BIT_10|BIT_11) // 126 Channels
#define NCH126  (BIT_6|BIT_7|BIT_8|BIT_9|BIT_10|BIT_11) // 127 Channels
#define NCH127  (BIT_5|BIT_6|BIT_7|BIT_8|BIT_9|BIT_10|BIT_11)   // 128 Channels
#define SPL     (BIT_12)    // SPORT 0&2 or SPORT 1&3 Internal Loopback Mode
#define CHNL    (0x007F0000)    // Current Channel Status (read-only)
#define CHNL0   (0x00000000)    // 1 Channel
#define CHNL1   (BIT_16)    // 2 Channels
#define CHNL2   (BIT_17)    // 3 Channels
#define CHNL3   (BIT_16|BIT_17) // 4 Channels
#define CHNL4   (BIT_18)    // 5 Channels
#define CHNL5   (BIT_16|BIT_18) // 6 Channels
#define CHNL6   (BIT_17|BIT_18) // 7 Channels
#define CHNL7   (BIT_16|BIT_17|BIT_18)  // 8 Channels
#define CHNL8   (BIT_19)    // 9 Channels
#define CHNL9   (BIT_16|BIT_19) // 10 Channels
#define CHNL10  (BIT_17|BIT_19) // 11 Channels
#define CHNL11  (BIT_16|BIT_17|BIT_19)  // 12 Channels
#define CHNL12  (BIT_18|BIT_19) // 13 Channels
#define CHNL13  (BIT_16|BIT_18|BIT_19)  // 14 Channels
#define CHNL14  (BIT_17|BIT_18|BIT_19)  // 15 Channels
#define CHNL15  (BIT_16|BIT_17|BIT_18|BIT_19)   // 16 Channels
#define CHNL16  (BIT_20)    // 17 Channels
#define CHNL17  (BIT_16|BIT_20) // 18 Channels
#define CHNL18  (BIT_17|BIT_20) // 19 Channels
#define CHNL19  (BIT_16|BIT_17|BIT_20)  // 20 Channels
#define CHNL20  (BIT_18|BIT_20) // 21 Channels
#define CHNL21  (BIT_16|BIT_18|BIT_20)  // 22 Channels
#define CHNL22  (BIT_17|BIT_18|BIT_20)  // 23 Channels
#define CHNL23  (BIT_16|BIT_17|BIT_18|BIT_20)   // 24 Channels
#define CHNL24  (BIT_19|BIT_20) // 25 Channels
#define CHNL25  (BIT_16|BIT_19|BIT_20)  // 26 Channels
#define CHNL26  (BIT_17|BIT_19|BIT_20)  // 27 Channels
#define CHNL27  (BIT_16|BIT_17|BIT_19|BIT_20)   // 28 Channels
#define CHNL28  (BIT_18|BIT_19|BIT_20)  // 29 Channels
#define CHNL29  (BIT_16|BIT_18|BIT_19|BIT_20)   // 30 Channels
#define CHNL30  (BIT_17|BIT_18|BIT_19|BIT_20)   // 31 Channels
#define CHNL31  (BIT_16|BIT_17|BIT_18|BIT_19|BIT_20)    // 32 Channels
#define CHNL32  (BIT_21)    // 33 Channels
#define CHNL33  (BIT_16|BIT_21) // 34 Channels
#define CHNL34  (BIT_17|BIT_21) // 35 Channels
#define CHNL35  (BIT_16|BIT_17|BIT_21)  // 36 Channels
#define CHNL36  (BIT_18|BIT_21) // 37 Channels
#define CHNL37  (BIT_16|BIT_18|BIT_21)  // 38 Channels
#define CHNL38  (BIT_17|BIT_18|BIT_21)  // 39 Channels
#define CHNL39  (BIT_16|BIT_17|BIT_18|BIT_21)   // 40 Channels
#define CHNL40  (BIT_19|BIT_21) // 41 Channels
#define CHNL41  (BIT_16|BIT_19|BIT_21)  // 42 Channels
#define CHNL42  (BIT_17|BIT_19|BIT_21)  // 43 Channels
#define CHNL43  (BIT_16|BIT_17|BIT_19|BIT_21)   // 44 Channels
#define CHNL44  (BIT_18|BIT_19|BIT_21)  // 45 Channels
#define CHNL45  (BIT_16|BIT_18|BIT_19|BIT_21)   // 46 Channels
#define CHNL46  (BIT_17|BIT_18|BIT_19|BIT_21)   // 47 Channels
#define CHNL47  (BIT_16|BIT_17|BIT_18|BIT_19|BIT_21)    // 48 Channels
#define CHNL48  (BIT_20|BIT_21) // 49 Channels
#define CHNL49  (BIT_16|BIT_20|BIT_21)  // 50 Channels
#define CHNL50  (BIT_17|BIT_20|BIT_21)  // 51 Channels
#define CHNL51  (BIT_16|BIT_17|BIT_20|BIT_21)   // 52 Channels
#define CHNL52  (BIT_18|BIT_20|BIT_21)  // 53 Channels
#define CHNL53  (BIT_16|BIT_18|BIT_20|BIT_21)   // 54 Channels
#define CHNL54  (BIT_17|BIT_18|BIT_20|BIT_21)   // 55 Channels
#define CHNL55  (BIT_16|BIT_17|BIT_18|BIT_20|BIT_21)    // 56 Channels
#define CHNL56  (BIT_19|BIT_20|BIT_21)  // 57 Channels
#define CHNL57  (BIT_16|BIT_19|BIT_20|BIT_21)   // 58 Channels
#define CHNL58  (BIT_17|BIT_19|BIT_20|BIT_21)   // 59 Channels
#define CHNL59  (BIT_16|BIT_17|BIT_19|BIT_20|BIT_21)    // 60 Channels
#define CHNL60  (BIT_18|BIT_19|BIT_20|BIT_21)   // 61 Channels
#define CHNL61  (BIT_16|BIT_18|BIT_19|BIT_20|BIT_21)    // 62 Channels
#define CHNL62  (BIT_17|BIT_18|BIT_19|BIT_20|BIT_21) // 63 Channels
#define CHNL63  (BIT_16|BIT_17|BIT_18|BIT_19|BIT_20|BIT_21) // 64 Channels
#define CHNL64  (BIT_22)    // 65 Channels
#define CHNL65  (BIT_16|BIT_22) // 66 Channels
#define CHNL66  (BIT_17|BIT_22) // 67 Channels
#define CHNL67  (BIT_16|BIT_17|BIT_22)  // 68 Channels
#define CHNL68  (BIT_18|BIT_22) // 69 Channels
#define CHNL69  (BIT_16|BIT_18|BIT_22)  // 70 Channels
#define CHNL70  (BIT_17|BIT_18|BIT_22)  // 71 Channels
#define CHNL71  (BIT_16|BIT_17|BIT_18|BIT_22)   // 72 Channels
#define CHNL72  (BIT_19|BIT_22) // 73 Channels
#define CHNL73  (BIT_16|BIT_19|BIT_22)  // 74 Channels
#define CHNL74  (BIT_17|BIT_19|BIT_22)  // 75 Channels
#define CHNL75  (BIT_16|BIT_17|BIT_19|BIT_22)   // 76 Channels
#define CHNL76  (BIT_18|BIT_19|BIT_22)  // 77 Channels
#define CHNL77  (BIT_16|BIT_18|BIT_19|BIT_22)   // 78 Channels
#define CHNL78  (BIT_17|BIT_18|BIT_19|BIT_22)   // 79 Channels
#define CHNL79  (BIT_16|BIT_17|BIT_18|BIT_19|BIT_22)    // 80 Channels
#define CHNL80  (BIT_20|BIT_22) // 81 Channels
#define CHNL81  (BIT_16|BIT_20|BIT_22)  // 82 Channels
#define CHNL82  (BIT_17|BIT_20|BIT_22)  // 83 Channels
#define CHNL83  (BIT_16|BIT_17|BIT_20|BIT_22)   // 84 Channels
#define CHNL84  (BIT_18|BIT_20|BIT_22)  // 85 Channels
#define CHNL85  (BIT_16|BIT_18|BIT_20|BIT_22)   // 86 Channels
#define CHNL86  (BIT_17|BIT_18|BIT_20|BIT_22)   // 87 Channels
#define CHNL87  (BIT_16|BIT_17|BIT_18|BIT_20|BIT_22)    // 88 Channels
#define CHNL88  (BIT_19|BIT_20|BIT_22)  // 89 Channels
#define CHNL89  (BIT_16|BIT_19|BIT_20|BIT_22)   // 90 Channels
#define CHNL90  (BIT_17|BIT_19|BIT_20|BIT_22)   // 91 Channels
#define CHNL91  (BIT_16|BIT_17|BIT_19|BIT_20|BIT_22)    // 92 Channels
#define CHNL92  (BIT_18|BIT_19|BIT_20|BIT_22)   // 93 Channels
#define CHNL93  (BIT_16|BIT_18|BIT_19|BIT_20|BIT_22)    // 94 Channels
#define CHNL94  (BIT_17|BIT_18|BIT_19|BIT_20|BIT_22)    // 95 Channels
#define CHNL95  (BIT_16|BIT_17|BIT_18|BIT_19|BIT_20|BIT_22) // 96 Channels
#define CHNL96  (BIT_21|BIT_22) // 97 Channel
#define CHNL97  (BIT_16|BIT_21|BIT_22)  // 98 Channels
#define CHNL98  (BIT_17|BIT_21|BIT_22)  // 99 Channels
#define CHNL99  (BIT_16|BIT_17|BIT_21|BIT_22)   // 100 Channels
#define CHNL100 (BIT_18|BIT_21|BIT_22)  // 101 Channels
#define CHNL101 (BIT_16|BIT_18|BIT_21|BIT_22)   // 102 Channels
#define CHNL102 (BIT_17|BIT_18|BIT_21|BIT_22)   // 103 Channels
#define CHNL103 (BIT_16|BIT_17|BIT_18|BIT_21|BIT_22)    // 104 Channels
#define CHNL104 (BIT_19|BIT_21|BIT_22)  // 105 Channels
#define CHNL105 (BIT_16|BIT_19|BIT_21|BIT_22)   // 106 Channels
#define CHNL106 (BIT_17|BIT_19|BIT_21|BIT_22)   // 107 Channels
#define CHNL107 (BIT_16|BIT_17|BIT_19|BIT_21|BIT_22)    // 108 Channels
#define CHNL108 (BIT_18|BIT_19|BIT_21|BIT_22)   // 109 Channels
#define CHNL109 (BIT_16|BIT_18|BIT_19|BIT_21|BIT_22)    // 110 Channels
#define CHNL110 (BIT_17|BIT_18|BIT_19|BIT_21|BIT_22)    // 111 Channels
#define CHNL111 (BIT_16|BIT_17|BIT_18|BIT_19|BIT_21|BIT_22) // 112 Channels
#define CHNL112 (BIT_20|BIT_21|BIT_22)  // 113 Channels
#define CHNL113 (BIT_16|BIT_20|BIT_21|BIT_22)   // 114 Channels
#define CHNL114 (BIT_17|BIT_20|BIT_21|BIT_22)   // 115 Channels
#define CHNL115 (BIT_16|BIT_17|BIT_20|BIT_21|BIT_22)    // 116 Channels
#define CHNL116 (BIT_18|BIT_20|BIT_21|BIT_22)   // 117 Channels
#define CHNL117 (BIT_16|BIT_18|BIT_20|BIT_21|BIT_22)    // 118 Channels
#define CHNL118 (BIT_17|BIT_18|BIT_20|BIT_21|BIT_22)    // 119 Channels
#define CHNL119 (BIT_16|BIT_17|BIT_18|BIT_20|BIT_21|BIT_22) // 120 Channels
#define CHNL120 (BIT_19|BIT_20|BIT_21|BIT_22)   // 121 Channels
#define CHNL121 (BIT_16|BIT_19|BIT_20|BIT_21|BIT_22)    // 122 Channels
#define CHNL122 (BIT_17|BIT_19|BIT_20|BIT_21|BIT_22)    // 123 Channels
#define CHNL123 (BIT_16|BIT_17|BIT_19|BIT_20|BIT_21|BIT_22) // 124 Channels
#define CHNL124 (BIT_18|BIT_19|BIT_20|BIT_21|BIT_22)    // 125 Channels
#define CHNL125 (BIT_16|BIT_18|BIT_19|BIT_20|BIT_21|BIT_22) // 126 Channels
#define CHNL126 (BIT_17|BIT_18|BIT_19|BIT_20|BIT_21|BIT_22) // 127 Channels
#define CHNL127 (BIT_16|BIT_17|BIT_18|BIT_19|BIT_20|BIT_21|BIT_22)  // 128 Channels
#define MCEB    (BIT_23)    // Multichannel Mode Enable for channel B
#define DMAS0A  (BIT_24)    // SPORT0 Channel A status
#define DMAS0B  (BIT_25)    // SPORT0 Channel B status
#define DMAS1A  (BIT_26)    // SPORT1 Channel A status
#define DMAS1B  (BIT_27)    // SPORT1 Channel B status
#define DMACHS0A    (BIT_28)    // SPORT0 Channel A status
#define DMACHS0B    (BIT_29)    // SPORT0 Channel B status
#define DMACHS1A    (BIT_30)    // SPORT1 Channel A status
#define DMACHS1B    (BIT_31)    // SPORT1 Channel B status
#define DMAS2A  (BIT_24)    // SPORT2 Channel A status
#define DMAS2B  (BIT_25)    // SPORT2 Channel B status
#define DMAS3A  (BIT_26)    // SPORT3 Channel A status
#define DMAS3B  (BIT_27)    // SPORT3 Channel B status
#define DMACHS2A    (BIT_28)    // SPORT2 Channel A status
#define DMACHS2B    (BIT_29)    // SPORT2 Channel B status
#define DMACHS3A    (BIT_30)    // SPORT3 Channel A status
#define DMACHS3B    (BIT_31)    // SPORT3 Channel B status

// SPCTL0, SPCTL1, SPCTL2, SPCTL3, SPCTL4, and SPCTL5 registers
#define SPEN_A  (BIT_0) // SPORT enable primary A channel
#define DTYPE0  (0x00000000)    // right justify, fill unused MSBs with 0s
#define DTYPE1  (BIT_1) // right justify, sign-extend into unused MSBs
#define DTYPE2  (BIT_2) // compand using mu law
#define DTYPE3  (BIT_1|BIT_2)   // compand using a law
#define LSBF    (BIT_3) // MSB or LSB first
#define SLEN3   (BIT_5) // serial length 3
#define SLEN4   (BIT_4|BIT_5)   // serial length 4
#define SLEN5   (BIT_6) // serial length 5
#define SLEN6   (BIT_4|BIT_6)   // serial length 6
#define SLEN7   (BIT_5|BIT_6)   // serial length 7
#define SLEN8   (BIT_4|BIT_5|BIT_6) // serial length 8
#define SLEN9   (BIT_7) // serial length 9
#define SLEN10  (BIT_4|BIT_7)   // serial length 10
#define SLEN11  (BIT_5|BIT_7)   // serial length 11
#define SLEN12  (BIT_4|BIT_5|BIT_7) // serial length 12
#define SLEN13  (BIT_6|BIT_7)   // serial length 13
#define SLEN14  (BIT_4|BIT_6|BIT_7) // serial length 14
#define SLEN15  (BIT_5|BIT_6|BIT_7) // serial length 15
#define SLEN16  (BIT_4|BIT_5|BIT_6|BIT_7)   // serial length 16
#define SLEN17  (BIT_8) // serial length 17
#define SLEN18  (BIT_4|BIT_8)   // serial length 18
#define SLEN19  (BIT_5|BIT_8)   // serial length 19
#define SLEN20  (BIT_4|BIT_5|BIT_8) // serial length 20
#define SLEN21  (BIT_6|BIT_8)   // serial length 21
#define SLEN22  (BIT_4|BIT_6|BIT_8) // serial length 22
#define SLEN23  (BIT_5|BIT_6|BIT_8) // serial length 23
#define SLEN24  (BIT_4|BIT_5|BIT_6|BIT_8)   // serial length 24
#define SLEN25  (BIT_7|BIT_8)   // serial length 25
#define SLEN26  (BIT_4|BIT_7|BIT_8) // serial length 26
#define SLEN27  (BIT_5|BIT_7|BIT_8) // serial length 27
#define SLEN28  (BIT_4|BIT_5|BIT_7|BIT_8)   // serial length 28
#define SLEN29  (BIT_6|BIT_7|BIT_8) // serial length 29
#define SLEN30  (BIT_4|BIT_6|BIT_7|BIT_8)   // serial length 30
#define SLEN31  (BIT_5|BIT_6|BIT_7|BIT_8)   // serial length 31
#define SLEN32  (BIT_4|BIT_5|BIT_6|BIT_7|BIT_8) // serial length 32
#define PACK    (BIT_9) // 16-to-32 data packing
#define MSTR    (BIT_10)    // I2S Mode only... TX/RX is master or slave
#define ICLK    (BIT_10)    // internally ('1') or externally ('0') generated transmit or recieve SCLKx
#define OPMODE  (BIT_11)    // I2S mode enable ('1') or DSP Serial Mode/Multichannel mode ('0')
#define CKRE    (BIT_12)    // Clock edge for data and frame sync sampling (rx) or driving (tx)
#define FSR     (BIT_13)    // transmit or receive frame sync (FSx) required
#define IFS     (BIT_14)    // internally generated transmit or receive frame sync (FSx)
#define IMFS    (BIT_14)    // internally generated multichannel frame sync (FSx)
#define IRFS    (BIT_14)    // internally generated receive FS0 or FS1 in multichannel mode
#define DITFS   (BIT_15)    // (I2S & DSP serial modes only) Data Independent 'tx' FSx when DDIR bit = 1
#define LFS     (BIT_16)    // Active Low transmit or receive frame sync (FSx)
#define LRFS    (BIT_16)    // SPORT0 and SPORT1 active low TDM frame sync FS0/FS1 in MC mode
#define LTDV    (BIT_16)    // (MC Mode only) SPORT2/SPORT3 tx data valid ena in TDM mode - TDV2/TDV3 alternate pin config
#define L_FIRST (BIT_16)    // (I2S Mode Only) transmit left channel first ('1'), or right channel first ('0')
#define LAFS    (BIT_17)    // (DSP Serial Mode only) Late (vs early) frame sync FSx
#define SDEN_A  (BIT_18)    // SPORT TXnA/RXnA DMA enable primary A channel
#define SCHEN_A (BIT_19)    // SPORT TXnA/RXnA DMA chaining enable primary A channel
#define SDEN_B  (BIT_20)    // SPORT TXnB/RXnB DMA enable primary B channel
#define SCHEN_B (BIT_21)    // SPORT TXnB/RXnB DMA chaining enable primary B channel
#define FS_BOTH (BIT_22)    // (DSP Serial & I2S modes only) Issue FSx only if data is in both TXnA & TXnB regs
#define BHD     (BIT_23)    // Ignore a core hang
#define SPEN_B  (BIT_24)    // SPORTx secondary B channel enable
#define SPTRAN  (BIT_25)    // SPORT data buffer data dirrection '1' = transmitter, '0' = receiver
#define DERR_B  (BIT_26)    // SPORTx secondary B overflow/underflow error status in DSP serial & I2S modes (read-only)
#define TUVF_B  (BIT_26)    // SPORTx secondary B overflow/underflow error status in Multichannel mode (read-only)
#define DXS0_B  (BIT_27)    // SPORTx secondary B data buffer status in DSP Serial & I2S modes (read-only)
#define DXS1_B  (BIT_28)    // SPORTx secondary B data buffer status in DSP Serial & I2S modes (read-only)
#define TXS0_B  (BIT_27)    // SPORTx secondary B data buffer status in Multichannel mode (read-only)
#define TXS1_B  (BIT_28)    // SPORTx secondary B data buffer status in Multichannel mode (read-only)
#define DERR_A  (BIT_29)    // SPORTx primary A overflow/underflow error status in DSP Serial & I2S modes (read-only)
#define TUVF_A  (BIT_29)    // SPORT2 and SPORT3 TX2A/TX3A underflow status in MC mode (read-only, sticky)
#define ROVF_A  (BIT_29)    // SPORT0 and SPORT1 RX0A/RX1A overflow status in MC mode (read-only, sticky)
#define DXS0_A  (BIT_30)    // SPORTx primary A data buffer status in DSP serial and I2S modes (read-only)
#define DXS1_A  (BIT_31)    // SPORTx primary A data buffer status in DSP serial and I2S modes (read-only)
#define RXS0_A  (BIT_30)    // SPORT0 and SPORT1 RX0A/RX1A data buffer status in MC mode (read-only)
#define RXS1_A  (BIT_31)    // SPORT0 and SPORT1 RX0A/RX1A data buffer status in MC mode (read-only)
#define TXS0_A  (BIT_30)    // SPORT2 and SPORT3 TX2A/TX3A data buffer status in MC mode (read-only)
#define TXS1_A  (BIT_31)    // SPORT2 and SPORT3 TX2A/TX3A data buffer status in MC mode (read-only)


// PPCTL Register Bitfield Definitions
#define PPEN    (BIT_0) // Parallel Port System Enable
//The Duration of PP Data-Cycles is based on Core-clock and controlled by bit's 1-5 of PPCTL.
//The Duration of PP ALE-Cycles is FIXED at 2 Core-cycles.
// (note: Refer to datasheet for exact timing specifications)
#define PPDUR3  (BIT_2)                   // PP Data Cycles last 3 core cycles
#define PPDUR4  (BIT_1|BIT_2)             // PP Data Cycles last 4 core cycles
#define PPDUR5  (BIT_3)                   // PP Data Cycles last 5 core cycles
#define PPDUR6  (BIT_1|BIT_3)             // PP Data Cycles last 6 core cycles
#define PPDUR7  (BIT_2|BIT_3)             // PP Data Cycles last 7 core cycles
#define PPDUR8  (BIT_1|BIT_2|BIT_3)       // PP Data Cycles last 8 core cycles
#define PPDUR9  (BIT_4)                   // PP Data Cycles last 9 core cycles
#define PPDUR10 (BIT_1|BIT_4)             // PP Data Cycles last 10 core cycles
#define PPDUR11 (BIT_2|BIT_4)             // PP Data Cycles last 11 core cycles
#define PPDUR12 (BIT_1|BIT_2|BIT_4)       // PP Data Cycles last 12 core cycles
#define PPDUR13 (BIT_3|BIT_4)             // PP Data Cycles last 13 core cycles
#define PPDUR14 (BIT_1|BIT_3|BIT_4)       // PP Data Cycles last 14 core cycles
#define PPDUR15 (BIT_2|BIT_3|BIT_4)       // PP Data Cycles last 15 core cycles
#define PPDUR16 (BIT_1|BIT_2|BIT_3|BIT_4) // PP Data Cycles last 16 core cycles
#define PPDUR17 (BIT_5)                   // PP Data Cycles last 17 core cycles
#define PPDUR18 (BIT_1|BIT_5)             // PP Data Cycles last 18 core cycles
#define PPDUR19 (BIT_2|BIT_5)             // PP Data Cycles last 19 core cycles
#define PPDUR20 (BIT_1|BIT_2|BIT_5)       // PP Data Cycles last 20 core cycles
#define PPDUR21 (BIT_3|BIT_5)             // PP Data Cycles last 21 core cycles
#define PPDUR22 (BIT_1|BIT_3|BIT_5)       // PP Data Cycles last 22 core cycles
#define PPDUR23 (BIT_2|BIT_3|BIT_5)       // PP Data Cycles last 23 core cycles
#define PPDUR24 (BIT_1|BIT_2|BIT_3|BIT_5) // PP Data Cycles last 24 core cycles
#define PPDUR25 (BIT_4|BIT_5)             // PP Data Cycles last 25 core cycles
#define PPDUR26 (BIT_1|BIT_4|BIT_5)       // PP Data Cycles last 26 core cycles
#define PPDUR27 (BIT_2|BIT_4|BIT_5)       // PP Data Cycles last 27 core cycles
#define PPDUR28 (BIT_1|BIT_2|BIT_4|BIT_5) // PP Data Cycles last 28 core cycles
#define PPDUR29 (BIT_3|BIT_4|BIT_5)       // PP Data Cycles last 29 core cycles
#define PPDUR30 (BIT_1|BIT_3|BIT_4|BIT_5) // PP Data Cycles last 30 core cycles
#define PPDUR31 (BIT_2|BIT_3|BIT_4|BIT_5) // PP Data Cycles last 31 core cycles
#define PPDUR32 (BIT_1|BIT_2|BIT_3|BIT_4|BIT_5) // PP Data Cycles=32 core cycles
#define PPBHC   (BIT_6)     // Bus Hold Cycle
#define PP16    (BIT_7)     // External Data width; 0 = 8-bit, 1 = 16-bit
#define PPDEN   (BIT_8)     // PP DMA Enable
#define PPTRAN  (BIT_9)     // PP direction
#define PPS0    (BIT_10)    // PP buffer status (Bit 0)
#define PPS1    (BIT_11)    // PP buffer status (Bit 1)
#define PPBHD   (BIT_12)    // PP buffer hang disable
#define PPALEPL (BIT_13)    // PP ALE Polarity: 1=active low, 0=active high
#define PPDS    (BIT_16)    // PP DMA status
#define PPBS    (BIT_17)    // PP buffer status

// GP Timer Status register TM0STAT, TM1STAT, TM2STAT
#define TIM0IRQ (BIT_0) // Clear Timer 0 interrupt
#define TIM1IRQ (BIT_1) // Clear Timer 1 interrupt
#define TIM2IRQ (BIT_2) // Clear Timer 2 interrupt
#define TIM0OVF (BIT_4) // Timer 0 Overflow error
#define TIM1OVF (BIT_5) // Timer 1 Overflow error
#define TIM2OVF (BIT_6) // Timer 2 Overflow error
#define TIM0EN  (BIT_8) // Enable Timer 0
#define TIM0DIS (BIT_9) // Disable Timer 0
#define TIM1EN  (BIT_10)    // Enable Timer 1
#define TIM1DIS (BIT_11)    // Disable Timer 1
#define TIM2EN  (BIT_12)    // Enable Timer 2
#define TIM2DIS (BIT_13)    // Disable Timer 2

// GP Timer Control register TM0CTL, TM1CTL, TM2CTL
#define TIMODEPWM   (BIT_0) // Timer mode - PWM_OUT mode
#define TIMODEW     (BIT_1) // Timer mode - WIDTH_CAP mode
#define TIMODEEXT   (BIT_0|BIT_1)   // Timer mode - EXT_CLK mode
#define PULSE       (BIT_2) // Pulse edge select
#define PRDCNT      (BIT_3) // Period Count
#define IRQEN       (BIT_4) // Interrupt enable
#define AUX         (BIT_5) // Timer input select

// Power management control register (PMCTL)
#define PLLM1   (BIT_0) // PLL Multiplier 1
#define PLLM2   (BIT_1) // PLL Mulitplier 2
#define PLLM3   (BIT_0|BIT_1)   // PLL Multiplier 3
#define PLLM4   (BIT_2) // PLL Multiplier 4
#define PLLM5   (BIT_0|BIT_2)   // PLL Multiplier 5
#define PLLM6   (BIT_1|BIT_2)   // PLL Multiplier 6
#define PLLM7   (BIT_0|BIT_1|BIT_2) // PLL Multiplier 7
#define PLLM8   (BIT_3) // PLL Multiplier 8
#define PLLM9   (BIT_0|BIT_3)   // PLL Multiplier 9
#define PLLM10  (BIT_1|BIT_3)   // PLL Multiplier 10
#define PLLM11  (BIT_0|BIT_1|BIT_3) // PLL Multiplier 11
#define PLLM12  (BIT_2|BIT_3)   // PLL Multiplier 12
#define PLLM13  (BIT_0|BIT_2|BIT_3) // PLL Multiplier 13
#define PLLM14  (BIT_1|BIT_2|BIT_3) // PLL Multiplier 14
#define PLLM15  (BIT_0|BIT_1|BIT_2|BIT_3)   // PLL Multiplier 15
#define PLLM16  (BIT_4) // PLL Multiplier 16
#define PLLM17  (BIT_0|BIT_4)   // PLL Multiplier 17
#define PLLM18  (BIT_1|BIT_4)   // PLL Multiplier 18
#define PLLM19  (BIT_0|BIT_1|BIT_4) // PLL Multiplier 19
#define PLLM20  (BIT_2|BIT_4)   // PLL Multiplier 20
#define PLLM21  (BIT_0|BIT_2|BIT_4) // PLL Multiplier 21
#define PLLM22  (BIT_1|BIT_2|BIT_4) // PLL Multiplier 22
#define PLLM23  (BIT_0|BIT_1|BIT_2|BIT_4)   // PLL Multiplier 23
#define PLLM24  (BIT_3|BIT_4)   // PLL Multiplier 24
#define PLLM25  (BIT_0|BIT_3|BIT_4) // PLL Multiplier 25
#define PLLM26  (BIT_1|BIT_3|BIT_4) // PLL Multiplier 26
#define PLLM27  (BIT_0|BIT_1|BIT_3|BIT_4)   // PLL Multiplier 27
#define PLLM28  (BIT_2|BIT_3|BIT_4) // PLL Multiplier 28
#define PLLM29  (BIT_0|BIT_2|BIT_3|BIT_4)   // PLL Multiplier 29
#define PLLM30  (BIT_1|BIT_2|BIT_3|BIT_4)   // PLL Multiplier 30
#define PLLM31  (BIT_0|BIT_1|BIT_2|BIT_3|BIT_4) // PLL Multiplier 31
#define PLLM32  (BIT_5) // PLL Multiplier 32
#define PLLM33  (BIT_0|BIT_5)   // PLL Multiplier 33
#define PLLM34  (BIT_1|BIT_5)   // PLL Multiplier 34
#define PLLM35  (BIT_0|BIT_1|BIT_5) // PLL Multiplier 35
#define PLLM36  (BIT_2|BIT_5)   // PLL Multiplier 36
#define PLLM37  (BIT_0|BIT_2|BIT_5) // PLL Multiplier 37
#define PLLM38  (BIT_1|BIT_2|BIT_5) // PLL Multiplier 38
#define PLLM39  (BIT_0|BIT_1|BIT_2|BIT_5)   // PLL Multiplier 39
#define PLLM40  (BIT_3|BIT_5)   // PLL Multiplier 40
#define PLLM41  (BIT_0|BIT_3|BIT_5) // PLL Multiplier 41
#define PLLM42  (BIT_1|BIT_3|BIT_5) // PLL Multiplier 42
#define PLLM43  (BIT_0|BIT_1|BIT_3|BIT_5)   // PLL Multiplier 43
#define PLLM44  (BIT_2|BIT_3|BIT_5) // PLL Multiplier 44
#define PLLM45  (BIT_0|BIT_2|BIT_3|BIT_5)   // PLL Multiplier 45
#define PLLM46  (BIT_1|BIT_2|BIT_3|BIT_5)   // PLL Multiplier 46
#define PLLM47  (BIT_0|BIT_1|BIT_2|BIT_3|BIT_5) // PLL Multiplier 47
#define PLLM48  (BIT_4|BIT_5)   // PLL Multiplier 48
#define PLLM49  (BIT_0|BIT_4|BIT_5) // PLL Multiplier 49
#define PLLM50  (BIT_1|BIT_4|BIT_5) // PLL Multiplier 50
#define PLLM51  (BIT_0|BIT_1|BIT_4|BIT_5)   // PLL Multiplier 51
#define PLLM52  (BIT_2|BIT_4|BIT_5) // PLL Multiplier 52
#define PLLM53  (BIT_0|BIT_2|BIT_4|BIT_5)   // PLL Multiplier 53
#define PLLM54  (BIT_1|BIT_2|BIT_4|BIT_5)   // PLL Multiplier 54
#define PLLM55  (BIT_0|BIT_1|BIT_2|BIT_4|BIT_5) // PLL Multiplier 55
#define PLLM56  (BIT_3|BIT_4|BIT_5) // PLL Multiplier 56
#define PLLM57  (BIT_0|BIT_3|BIT_4|BIT_5)   // PLL Multiplier 57
#define PLLM58  (BIT_1|BIT_3|BIT_4|BIT_5)   // PLL Multiplier 58
#define PLLM59  (BIT_0|BIT_1|BIT_3|BIT_4|BIT_5) // PLL Multiplier 59
#define PLLM60  (BIT_2|BIT_3|BIT_4|BIT_5)   // PLL Multiplier 60
#define PLLM61  (BIT_0|BIT_2|BIT_3|BIT_4|BIT_5) // PLL Multiplier 61
#define PLLM62  (BIT_1|BIT_2|BIT_3|BIT_4|BIT_5) // PLL Multiplier 62
#define PLLM63  (BIT_0|BIT_1|BIT_2|BIT_3|BIT_4|BIT_5)   // PLL Multiplier 63
#define PLLD2   (0x00000000)    // PLL Divisor 2
#define PLLD4   (BIT_6)     // PLL Divisor 4
#define PLLD8   (BIT_7)     // PLL Divisor 8
#define PLLD16  (BIT_6|BIT_7)    // PLL Divider 16
#define INDIV   (BIT_8)     // Input divider
#define DIVEN   (BIT_9)     // Enable PLL Divisor
#define CLKOUTEN (BIT_12)       // Mux select for CLKOUT/RESETOUT
#define PLLBP   (BIT_15)        // PLL Bypass mode indiciation
#define CRAT0   (BIT_16)        // PLL Clock ratio (Bit 0)
#define CRAT1   (BIT_17)        // PLL Clock ratio (Bit 1)
#define PPPDN   (BIT_26)        // Shutdown clock to Parallel Port
#define SP1PDN  (BIT_27)        // Shutdown clock to SPORT 1
#define SP2PDN  (BIT_28)        // Shutdown clock to SPORT 2
#define SP3PDN  (BIT_29)        // Shutdown clock to SPORT 3
#define SPIPDN  (BIT_30)        // Shutdown clock to SPI
#define TMRPDN  (BIT_31)        // Shutdown clock to Timer



// Precision Clock Control A0 Register (PCG_CTL_A0)
#define FSADIV (0x000FFFFF) //FS A Divisor
#define FSAPHASE_HI (0x3FF00000)    //FS A Phase Offset
#define ENFSA   (BIT_30)        //Enable FS A
#define ENCLKA  (BIT_31)        //Enable CLK A

// Precision Clock Control A1 Register (PCG_CTL_A1)
#define CLKADIV (0x000FFFFF)        //CLK A Divisor
#define FSAPHASE_LO (0x3FF00000)    //CLK A Phase Offset
#define FSASOURCE   (BIT_30)        //External FS A Source
#define CLKASOURCE  (BIT_31)        //External CLK A Source

// Precision Clock Control B0 Register (PCG_CTL_B0)
#define FSBDIV (0x000FFFFF) //FS B Divisor
#define FSBPHASE_HI (0x3FF00000)    //FS B Phase Offset
#define ENFSB   (BIT_30)        //Enable FS B
#define ENCLKB  (BIT_31)        //Enable CLK B

// Precision Clock Control B1 Register (PCG_CTL_B1)
#define CLKBDIV (0x000FFFFF)        //CLK B Divisor
#define FSBPHASE_LO (0x3FF00000)    //CLK B Phase Offset
#define FSBSOURCE   (BIT_30)        //External FS B Source
#define CLKBSOURCE  (BIT_31)        //External CLK B Source

// Precision Clock Pulse Width Control Register (PCG_PW)
#define STROBEA (BIT_0)         //Set FS A to Strobe
#define INVFSA  (BIT_1)         //Invert FS A
#define PWFSA   (0x0000FFFF)        //FS A Pulse Width
#define STROBEB (BIT_16)            //Set FS B to Strobe
#define INVFSB  (BIT_17)            //Invert FS B
#define PWFSB   (0xFFFF0000)        //FS B Pulse Width

// DAI Pin Buffer Status Register (DAI_PBIN_STAT)
#define DAI_PB01 (BIT_0)     // Status of Pin 1
#define DAI_PB02 (BIT_1)     // Status of Pin 2
#define DAI_PB03 (BIT_2)     // Status of Pin 3
#define DAI_PB04 (BIT_3)     // Status of Pin 4
#define DAI_PB05 (BIT_4)     // Status of Pin 5
#define DAI_PB06 (BIT_5)     // Status of Pin 6
#define DAI_PB07 (BIT_6)     // Status of Pin 7
#define DAI_PB08 (BIT_7)     // Status of Pin 8
#define DAI_PB09 (BIT_8)     // Status of Pin 9
#define DAI_PB10 (BIT_9)     // Status of Pin 10
#define DAI_PB11 (BIT_10)    // Status of Pin 11
#define DAI_PB12 (BIT_11)    // Status of Pin 12
#define DAI_PB13 (BIT_12)    // Status of Pin 13
#define DAI_PB14 (BIT_13)    // Status of Pin 14
#define DAI_PB15 (BIT_14)    // Status of Pin 15
#define DAI_PB16 (BIT_15)    // Status of Pin 16
#define DAI_PB17 (BIT_16)    // Status of Pin 17
#define DAI_PB18 (BIT_17)    // Status of Pin 18
#define DAI_PB19 (BIT_18)    // Status of Pin 19
#define DAI_PB20 (BIT_19)    // Status of Pin 20

// DAI Pin Pullup Register (DAI_PIN_PULLUP)
#define DAI_P01_PULLUP (BIT_0)  // Enable Pin 1 Pullup
#define DAI_P02_PULLUP (BIT_1)  // Enable Pin 2 Pullup
#define DAI_P03_PULLUP (BIT_2)  // Enable Pin 3 Pullup
#define DAI_P04_PULLUP (BIT_3)  // Enable Pin 4 Pullup
#define DAI_P05_PULLUP (BIT_4)  // Enable Pin 5 Pullup
#define DAI_P06_PULLUP (BIT_5)  // Enable Pin 6 Pullup
#define DAI_P07_PULLUP (BIT_6)  // Enable Pin 7 Pullup
#define DAI_P08_PULLUP (BIT_7)  // Enable Pin 8 Pullup
#define DAI_P09_PULLUP (BIT_8)  // Enable Pin 9 Pullup
#define DAI_P10_PULLUP (BIT_9)  // Enable Pin 10 Pullup
#define DAI_P11_PULLUP (BIT_10) // Enable Pin 11 Pullup
#define DAI_P12_PULLUP (BIT_11) // Enable Pin 12 Pullup
#define DAI_P13_PULLUP (BIT_12) // Enable Pin 13 Pullup
#define DAI_P14_PULLUP (BIT_13) // Enable Pin 14 Pullup
#define DAI_P15_PULLUP (BIT_14) // Enable Pin 15 Pullup
#define DAI_P16_PULLUP (BIT_15) // Enable Pin 16 Pullup
#define DAI_P17_PULLUP (BIT_16) // Enable Pin 17 Pullup
#define DAI_P18_PULLUP (BIT_17) // Enable Pin 18 Pullup
#define DAI_P19_PULLUP (BIT_18) // Enable Pin 19 Pullup
#define DAI_P20_PULLUP (BIT_19) // Enable Pin 20 Pullup

// IDP PDAP Control Register (IDP_PDAP_CTL)
#define IDP_P01_PDAPMASK (BIT_0)      // Mask PDAP Bit 1
#define IDP_P02_PDAPMASK (BIT_1)      // Mask PDAP Bit 2
#define IDP_P03_PDAPMASK (BIT_2)      // Mask PDAP Bit 3
#define IDP_P04_PDAPMASK (BIT_3)      // Mask PDAP Bit 4
#define IDP_P05_PDAPMASK (BIT_4)      // Mask PDAP Bit 5
#define IDP_P06_PDAPMASK (BIT_5)      // Mask PDAP Bit 6
#define IDP_P07_PDAPMASK (BIT_6)      // Mask PDAP Bit 7
#define IDP_P08_PDAPMASK (BIT_7)      // Mask PDAP Bit 8
#define IDP_P09_PDAPMASK (BIT_8)      // Mask PDAP Bit 9
#define IDP_P10_PDAPMASK (BIT_9)      // Mask PDAP Bit 10
#define IDP_P11_PDAPMASK (BIT_10)     // Mask PDAP Bit 11
#define IDP_P12_PDAPMASK (BIT_11)     // Mask PDAP Bit 12
#define IDP_P13_PDAPMASK (BIT_12)     // Mask PDAP Bit 13
#define IDP_P14_PDAPMASK (BIT_13)     // Mask PDAP Bit 14
#define IDP_P15_PDAPMASK (BIT_14)     // Mask PDAP Bit 15
#define IDP_P16_PDAPMASK (BIT_15)     // Mask PDAP Bit 16
#define IDP_P17_PDAPMASK (BIT_16)     // Mask PDAP Bit 17
#define IDP_P18_PDAPMASK (BIT_17)     // Mask PDAP Bit 18
#define IDP_P19_PDAPMASK (BIT_18)     // Mask PDAP Bit 19
#define IDP_P20_PDAPMASK (BIT_19)     // Mask PDAP Bit 20
#define IDP_PDAPMASK (0x000FFFFF)     // Mask all PDAP Bits
#define IDP_PP_SELECT (BIT_26)     // Select Parallel Port Pins for PDAP
#define IDP_PDAP_PACKING0 (0x00000000) // Packing Mode 0
#define IDP_PDAP_PACKING1 (BIT_27)    // Packing Mode 1
#define IDP_PDAP_PACKING2 (BIT_28)    // Packing Mode 2
#define IDP_PDAP_PACKING3 (BIT_27|BIT_28) // Packing Mode 3
#define IDP_PDAP_CLKEDGE (BIT_29)     // Select Clock Edge
#define IDP_PDAP_RESET (BIT_30)       // PDAP Reset
#define IDP_PDAP_EN (BIT_31)          // Enable PDAP on IDP Channel 0

// IDP Control Register (IDP_CTL)
#define IDP_NSET (BIT_0|BIT_1|BIT_2|BIT_3)  // N Setting
#define IDP_BHD (BIT_4)     // Buffer Hang Disable for IDP
#define IDP_DMA_EN (BIT_5)     // Enable DMA for IDP
#define IDP_CLROVR (BIT_6)  // Clear IDP Overflow
#define IDP_EN (BIT_7)      // Enable IDP
#define IDP_SMODE0 (BIT_8|BIT_9|BIT_10) // Set SMODE 0
#define IDP_SMODE1 (BIT_11|BIT_12|BIT_13)   // Set SMODE 1
#define IDP_SMODE2 (BIT_14|BIT_15|BIT_16)   // Set SMODE 2
#define IDP_SMODE3 (BIT_17|BIT_18|BIT_19)   // Set SMODE 3
#define IDP_SMODE4 (BIT_20|BIT_21|BIT_22)   // Set SMODE 4
#define IDP_SMODE5 (BIT_23|BIT_24|BIT_25)   // Set SMODE 5
#define IDP_SMODE6 (BIT_26|BIT_27|BIT_28)   // Set SMODE 6
#define IDP_SMODE7 (BIT_29|BIT_30|BIT_31)   // Set SMODE 7

// IDP FIFO register (IDP_FIFO)

// DAI Status Register (DAI_STAT)
#define SRU_EXTMISCA0 (BIT_0)           // EXT_MISCA_0 status
#define SRU_EXTMISCA1 (BIT_1)           // EXT_MISCA_1 status
#define SRU_EXTMISCA2 (BIT_2)           // EXT_MISCA_2 status
#define SRU_EXTMISCA3 (BIT_3)           // EXT_MISCA_3 status
#define SRU_EXTMISCA4 (BIT_4)           // EXT_MISCA_4 status
#define SRU_EXTMISCA5 (BIT_5)           // EXT_MISCA_5 status
#define SRU_EXTMISCB0 (BIT_6)           // EXT_MISCB_0 status
#define SRU_EXTMISCB1 (BIT_7)           // EXT_MISCB_1 status
#define SRU_EXTMISCB2 (BIT_8)           // EXT_MISCB_2 status
#define SRU_EXTMISCB3 (BIT_9)           // EXT_MISCB_3 status
#define SRU_EXTMISCB4 (BIT_10)          // EXT_MISCB_4 status
#define SRU_EXTMISCB5 (BIT_11)          // EXT_MISCB_5 status
#define IDP_DMA0_STAT (BIT_17)              // IDP DMA0 Status
#define IDP_DMA1_STAT (BIT_18)              // IDP DMA1 Status
#define IDP_DMA2_STAT (BIT_19)              // IDP DMA2 Status
#define IDP_DMA3_STAT (BIT_20)              // IDP DMA3 Status
#define IDP_DMA4_STAT (BIT_21)              // IDP DMA4 Status
#define IDP_DMA5_STAT (BIT_22)              // IDP DMA5 Status
#define IDP_DMA6_STAT (BIT_23)              // IDP DMA6 Status
#define IDP_DMA7_STAT (BIT_24)              // IDP DMA7 Status
#define IDP_FIFO_OVER (BIT_25)      // IDP Overflow Indicator (Sticky)
#define IDP_FIFOSZ (BIT_29|BIT_30|BIT_31)   // IDP FIFO size

// DAI Interrupt Latch Register (DAI_IRPTL_FE, DAI_IRPTL_RE, DAI_IRPTL_PRI,
//                                  DAI_IRPTL_H, DAI_IRPTL_L)
#define IDP_FIFO_GTN_INT (BIT_8)    // IDP FIFO Samples Exceeded Interrupt (Not FE)
#define IDP_FIFO_OVR_INT (BIT_9)    // IDP FIFO Overflow Interrupt (Not FE)
#define IDP_DMA0_INT (BIT_10)       // IDP DMA0 Interrupt (Not FE)
#define IDP_DMA1_INT (BIT_11)       // IDP DMA1 Interrupt (Not FE)
#define IDP_DMA2_INT (BIT_12)       // IDP DMA2 Interrupt (Not FE)
#define IDP_DMA3_INT (BIT_13)       // IDP DMA3 Interrupt (Not FE)
#define IDP_DMA4_INT (BIT_14)       // IDP DMA4 Interrupt (Not FE)
#define IDP_DMA5_INT (BIT_15)       // IDP DMA5 Interrupt (Not FE)
#define IDP_DMA6_INT (BIT_16)       // IDP DMA6 Interrupt (Not FE)
#define IDP_DMA7_INT (BIT_17)       // IDP DMA7 Interrupt (Not FE)
#define SRU_EXTMISCB0_INT (BIT_22)  // EXT_MISCB_0 Interrupt
#define SRU_EXTMISCB1_INT (BIT_23)  // EXT_MISCB_1 Interrupt
#define SRU_EXTMISCB2_INT (BIT_24)  // EXT_MISCB_2 Interrupt
#define SRU_EXTMISCB3_INT (BIT_25)  // EXT_MISCB_3 Interrupt
#define SRU_EXTMISCB4_INT (BIT_26)  // EXT_MISCB_4 Interrupt
#define SRU_EXTMISCB5_INT (BIT_27)  // EXT_MISCB_5 Interrupt
#define SRU_EXTMISCA0_INT (BIT_28)  // EXT_MISCA_0 Interrupt
#define SRU_EXTMISCA1_INT (BIT_29)  // EXT_MISCA_1 Interrupt
#define SRU_EXTMISCA2_INT (BIT_30)  // EXT_MISCA_2 Interrupt
#define SRU_EXTMISCA3_INT (BIT_31)  // EXT_MISCA_3 Interrupt
#endif
