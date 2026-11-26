// ---------------------------------------------------------
// This modules does the real-time audio processing.
// ---------------------------------------------------------

#include    "sample.h"
#include    "version.h"
#include    "vumeter.h"
#include    "phasemeter.h"
#include    "ssensor.h"
#include    <stdlib.h>
#include    <signal.h>

// Input/Output arrays.
// NOTE: Two TDM buffers are used so that the interrupt handler is able to work
//       on one array while the next array is being DMA'd in/out.
long    TDM_audio_in1[NUM_INPUTS];
long    TDM_audio_in2[NUM_INPUTS];    
float   audio_in_float[NUM_INPUTS];

long    TDM_audio_out1[NUM_OUTPUTS];
long    TDM_audio_out2[NUM_OUTPUTS];
float   audio_out_float[NUM_OUTPUTS];

// TDM buffer pointers
int         tdm_idx = 0;
long  *TDM_audio_in[2] = {TDM_audio_in1, TDM_audio_in2};
long  *TDM_audio_out[2]= {TDM_audio_out1,TDM_audio_out2};

// -----------------------------------------------------------------
// TCB's for DMA controllers.
//
//  ECx: length of destination buffer
//  EMx: destination buffer step size
//  EIx: destination buffer index
//  GPx: general purpose register
//  CPx: chain pointer (points to last address IIx of next TCB)
//  Cx:  length of source buffer
//  IMx: source buffer step size
//  IIx: source buffer index
// -----------------------------------------------------------------
ulong rx1a_tcb1[8] = {0,0,0,0,0,16,1,(ulong)TDM_audio_in1};
ulong rx1a_tcb2[8] = {0,0,0,0,0,16,1,(ulong)TDM_audio_in2};
ulong rx3a_tcb1[8] = {0,0,0,0,0,16,1,(ulong)TDM_audio_in1+16};
ulong rx3a_tcb2[8] = {0,0,0,0,0,16,1,(ulong)TDM_audio_in2+16};
ulong rx5a_tcb1[8] = {0,0,0,0,0,16,1,(ulong)TDM_audio_in1+32};
ulong rx5a_tcb2[8] = {0,0,0,0,0,16,1,(ulong)TDM_audio_in2+32};

ulong tx0a_tcb1[8] = {0,0,0,0,0,16,1,(ulong)TDM_audio_out1};
ulong tx0a_tcb2[8] = {0,0,0,0,0,16,1,(ulong)TDM_audio_out2};
ulong tx2a_tcb1[8] = {0,0,0,0,0,16,1,(ulong)TDM_audio_out1+16};
ulong tx2a_tcb2[8] = {0,0,0,0,0,16,1,(ulong)TDM_audio_out2+16};
ulong tx4a_tcb1[8] = {0,0,0,0,0,16,1,(ulong)TDM_audio_out1+32};
ulong tx4a_tcb2[8] = {0,0,0,0,0,16,1,(ulong)TDM_audio_out2+32};

// VU/PPM Meters
float       vumeter_wspace[NUM_INPUTS*VUMETER_WSPACE_SZ+VUMETER_WSPACE_ADDER];     
ushort      vumeter_parms[VUMETER_PARMS_SZ] = {0};
VUMeter     vumeter_info = {audio_in_float,NUM_INPUTS,vumeter_wspace,vumeter_parms};

// Silence Sensor
float       ssensor_wspace[SSENSOR_WSPACE_SZ(NUM_INPUTS)];
SSensor     ssensor_info = {audio_in_float,ssensor_wspace,NUM_INPUTS};

// Phase meter
float       phmeter_wspace[PHMETER_WSPACE_SZ(NUM_INPUTS)];
PhaseMeter  phmeter_info = {audio_in_float,NUM_INPUTS,phmeter_wspace};


// ---------------------------------------------------------
// Local functions
// ---------------------------------------------------------
static void SampleIRQ(int sig);

// ---------------------------------------------------------
// Initializes the sample module.
//
// This must be called once on power-up.
// ---------------------------------------------------------
void SampleInit()
{
    int k,m;
    
    // Init the VU/PPM meters
    VUMeterInit(&vumeter_info);

    // Init the silence sensor
    SSensorInit(&ssensor_info);
   
    // Setup SPORTS as 3 TDM pairs (0-1,2-3,4-5) in slave mode.
    // Each TDM port receives/sends 16 channels of 32-bit data (left justified).
    SetIOP(DIV0,0);
    SetIOP(DIV1,0);
    SetIOP(SPMCTL01,NCH15);
    SetIOP(SPMCTL23,NCH15);
    SetIOP(SPMCTL45,NCH15);
    SetIOP(SPCTL0,SCHEN_A|SDEN_A|SLEN32);
    SetIOP(SPCTL1,SCHEN_A|SDEN_A|SLEN32);
    SetIOP(SPCTL2,SCHEN_A|SDEN_A|SLEN32);
    SetIOP(SPCTL3,SCHEN_A|SDEN_A|SLEN32);
    SetIOP(SPCTL4,SCHEN_A|SDEN_A|SLEN32);
    SetIOP(SPCTL5,SCHEN_A|SDEN_A|SLEN32);
    SetIOP(MR1CS0,0xffff);
    SetIOP(MR1CS1,0);
    SetIOP(MR1CS2,0);
    SetIOP(MR1CS3,0);
    SetIOP(MR3CS0,0xffff);
    SetIOP(MR3CS1,0);
    SetIOP(MR3CS2,0);
    SetIOP(MR3CS3,0);
    SetIOP(MR5CS0,0xffff);
    SetIOP(MR5CS1,0);
    SetIOP(MR5CS2,0);
    SetIOP(MR5CS3,0);
    
    SetIOP(MT0CS0,0xffff);
    SetIOP(MT0CS1,0);
    SetIOP(MT0CS2,0);
    SetIOP(MT0CS3,0);
    SetIOP(MT2CS0,0xffff);
    SetIOP(MT2CS1,0);
    SetIOP(MT2CS2,0);
    SetIOP(MT2CS3,0);
    SetIOP(MT4CS0,0xffff);
    SetIOP(MT4CS1,0);
    SetIOP(MT4CS2,0);
    SetIOP(MT4CS3,0);
    
    // Setup DMA controllers
    rx1a_tcb1[4] = (((ulong)rx1a_tcb2 + 7)&0x3ffff) + 0x80000;
    rx1a_tcb2[4] = (((ulong)rx1a_tcb1 + 7)&0x3ffff) + 0x80000;
    rx3a_tcb1[4] = (((ulong)rx3a_tcb2 + 7)&0x3ffff) + 0x80000;
    rx3a_tcb2[4] = (((ulong)rx3a_tcb1 + 7)&0x3ffff) + 0x80000;
    rx5a_tcb1[4] = (((ulong)rx5a_tcb2 + 7)&0x3ffff) + 0x80000;
    rx5a_tcb2[4] = (((ulong)rx5a_tcb1 + 7)&0x3ffff) + 0x80000;
    SetIOP(CPSP1A,rx1a_tcb1[4]);
    SetIOP(CPSP3A,rx3a_tcb1[4]);
    SetIOP(CPSP5A,rx5a_tcb1[4]);
    
    tx0a_tcb1[4] = (((ulong)tx0a_tcb2 + 7)&0x3ffff) + 0x80000;
    tx0a_tcb2[4] = (((ulong)tx0a_tcb1 + 7)&0x3ffff) + 0x80000;
    tx2a_tcb1[4] = (((ulong)tx2a_tcb2 + 7)&0x3ffff) + 0x80000;
    tx2a_tcb2[4] = (((ulong)tx2a_tcb1 + 7)&0x3ffff) + 0x80000;
    tx4a_tcb1[4] = (((ulong)tx4a_tcb2 + 7)&0x3ffff) + 0x80000;
    tx4a_tcb2[4] = (((ulong)tx4a_tcb1 + 7)&0x3ffff) + 0x80000;
    SetIOP(CPSP1A,tx0a_tcb1[4]);
    SetIOP(CPSP3A,tx2a_tcb1[4]);
    SetIOP(CPSP5A,tx4a_tcb1[4]);
    
    // Add interrupt handler.
    interrupts(SIG_SP1,SampleIRQ);
    
    // Enable SPORTS multichannel mode to start process.
    SetIOP(SPMCTL01,NCH15|MCEA);
    SetIOP(SPMCTL23,NCH15|MCEA);
    SetIOP(SPMCTL45,NCH15|MCEA);
}

// --------------------------------------------------------
// Sample Interrupt. 
// This is called at the system sample rate.
// --------------------------------------------------------
static void SampleIRQ(int sig)
{
    int     k;
    long    *TDM_in = TDM_audio_in[tdm_idx];        // Get current TDM buffers.
    long    *TDM_out= TDM_audio_out[tdm_idx];
    
    // Swap buffers for next time.
    tdm_idx = tdm_idx ? 0:1;
    
    #if TEST_SAMPLE_TIME==1
    SetIOPBits(IOFLAG,FLG4);        // For testing only
    #endif

    // Echo inputs to outputs
    for(k=0;k < min(NUM_INPUTS,NUM_OUTPUTS);k++)
        TDM_out[k] = TDM_in[k];
    
    // Convert TDM inputs to floating-point.
    for(k=0;k < NUM_INPUTS;k++) 
    {   
        asm(" %0 = float %1 by %2;" : "=F" (audio_in_float[k]) : "d" (TDM_in[k]), "d" (-31));
    }
    
    // Do Phase metering
    PhaseMeterCalc(&phmeter_info);

    // Do VU metering
    VUMeterCalc(&vumeter_info);

    // Do Silence Sensor
    SSensorCalc(&ssensor_info);
    

    #if TEST_SAMPLE_TIME==1
    ClrIOPBits(IOFLAG,FLG4);        // For testing only
    #endif

}





