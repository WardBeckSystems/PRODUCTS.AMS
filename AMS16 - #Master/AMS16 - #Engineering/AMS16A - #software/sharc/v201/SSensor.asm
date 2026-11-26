// -----------------------------------------------------------------------
// SSENSOR.ASM
//
// Silence Sensor
//      This routine monitors the RMS value of a signal and sets a flag 
// when the level falls below a specified threshold for longer than a 
// specified detect-time.     
//
// Two indicators are provided: A real-time indicator, and a sticky 
// indicator.
// -----------------------------------------------------------------------
#include "ssensor.h"
#include "asm_sprt.h"
#include "stddef.h"
#include "math.h"
#include "sysdef.h"

#define TCONST_RMS              0.99968     // Time constant for RMS detector
#define DEFAULT_THRES           0.000001    // -60dB 
#define DEFAULT_DET_TIME        SAMPLE_RATE*2 // 1 second

#define SSENSOR_WS_MS           0
#define SSENSOR_WS_THRES        1
#define SSENSOR_WS_DET_TIME     2
#define SSENSOR_WS_DET_COUNT    3 
#define SSENSOR_WS_STICKY       4

.extern MathExp10;

.section/pm seg_pmco;

// ---------------------------------------------------------------------------
// 0:ROUTINE - void SSensorCalc(SSensor *ss);
//                                  R4
//
// This routine does the real-time processing. It needs to be called once per
// sample period.
//
// Equations:
//
// Arguments:
//      ss: Pointer to Silence Sensor Structure
//
// Cycles:     
//      9*N + 13
// ---------------------------------------------------------------------------
#define LN0_I0          1
#define LN0_R14         2
#define LN0_LOCALS      2
.global _SSensorCalc;
_SSensorCalc:
    leaf_entry;
    alter(-LN0_LOCALS);
    pushi(i0,LN0_I0);
    pushr(r14,LN0_R14);
    
    i12 = r4;           // SSensor structure
    
    r2 = pm(SSENSOR_NUM_CHANS,i12);     // R2 = number of channels
    i4 = pm(SSENSOR_INPUTS,i12);        // I4 = inputs
    i0 = pm(SSENSOR_WSPACE,i12);        // I0 = wspace
    m4 = 2;
    f4 = TCONST_RMS;
    r14= 0;
    
    // wspace: [MS0, THRES0, DET_TIME0, DET_COUNT0, STICKY0, MS1, ... ] 
    
    f12 = dm(i4,m6);                    // F12 = in
    
    // loop for each channel
    lcntr=r2, do n0_loop until lce;
    
        // Calc: MS(x+1) = [MS(x) - in^2] * Tconst + in^2
        
        f12 = f12*f12, f8 = dm(i0,m6);  // F12 = in^2,              F8 = MS
        f8  = f8-f12, f0 = dm(i0,m6);   // F8  = (MS-in^2),         F0 = THRES
        f8  = f8*f4,  r2 = dm(i0,m6);   // F8  = (MS-in^2)*T,       R2 = DET_TIME
        f8  = f8+f12, r1 = dm(i0,m4);   // F8  = (MS-in^2)*T + in^2,R1 = DET_COUNT 
        
        // if MS <= threshold, decrement the counter, else the counter is set
        // to the detector time (DET_TIME). Then, if the counter has expired (0),
        // clear the "sticky" flag. Note: sticky==0 indicates silence.
        
        comp(f8,f0), dm(-5,i0) = f8;        // comp(MS,THRES), [MS] = F8
        if le r2 = r1-1;                    // if MS <= THRES, R2 = DET_COUNT-1
        r2 = max(r2,r14), f12 = dm(i4,m6);  // R2 = max(DET_COUNT-1,0), F12 = in1
        if eq dm(-1,i0) = r2;               // if DET_COUNT==0, [STICKY] = COUNT
n0_loop:    
        dm(-2,i0) = r2;                     // [DET_COUNT] = R2    
        
    
    popr(r14,LN0_R14);        
    popi(i0,LN0_I0);    
    alter(LN0_LOCALS);
    leaf_exit;
_SSensorCalc.end:

// -----------------------------------------------------------------------------    
// 1:ROUTINE - void SSensorEdit(SSensor *ss,ushort chan,ushort parm,ushort val);
//                                  R4              R8       R12     stack[0]
//
// Sets a single parameter.
//      
// Arguments:
//      chan: Zero-based channel number
//      parm: Parameter to edit (SSENSOR_THRESHOLD, SSENSOR_DET_TIME)
//       val: 0-255
// -----------------------------------------------------------------------------    
#define LN1_I0      1
#define LN1_LOCALS  1
.global _SSensorEdit;
_SSensorEdit:
    leaf_entry;
    alter(-LN1_LOCALS);
    pushi(i0,LN1_I0);
    
    readr(r0,1);            // Get first stack parameter.
   
    // Calculate offset into workspace.
    i12 = r4;
    r1 = pm(SSENSOR_WSPACE,i12);
    r2 = SSENSOR_WSPACE_SZ_PER_CHAN;
    r2 = r2*r8 (uui);
    r1 = r1+r2;
    i0 = r1;
    
    // Jump to the proper parameter.
    r1 = SSENSOR_THRESHOLD;
    comp(r12,r1);
    if eq jump (pc,n1_threshold);
    r1 = SSENSOR_DET_TIME;
    comp(r12,r1);
    if eq jump (pc,n1_det_time);
    jump (pc,n1_done);
    
    // Threshold parameter: y = 10^(-pval/10)
n1_threshold:     
    f8 = -0.1;
    call MathExp10 (DB);    // F0 = 10^F4
    f0 = float r0;   
    f4 = f0*f8;
    
    dm(SSENSOR_WS_THRES,i0) = f0;
    jump (pc,n1_done);
    
    // Detector time: y = SAMPLE_RATE * pval
n1_det_time:    
    r8 = SAMPLE_RATE;
    r8 = r8*r0 (uui);     
    dm(SSENSOR_WS_DET_TIME,i0) = r8;

n1_done:
    popi(i0,LN1_I0);
    alter(LN1_LOCALS);
    leaf_exit;
_SSensorEdit.end:

// -----------------------------------------------------------    
// 2:ROUTINE - void SSensorInit(SSensor *ss);
//                                  R4
//
// -----------------------------------------------------------    
.global _SSensorInit;
_SSensorInit:
    leaf_entry;
    
    i12 = r4;
    i4 = pm(SSENSOR_WSPACE,i12);
    r8 = pm(SSENSOR_NUM_CHANS,i12);
    r0 = 0;    
    r1 = DEFAULT_THRES;
    r2 = DEFAULT_DET_TIME;
    
    // Loop over each channel
    lcntr=r8, do n2_loop until lce;
        dm(i4,m6) = r0;         // MS = 0
        dm(i4,m6) = r1;         // THRES = default
        dm(i4,m6) = r2;         // DET_TIME = default
        dm(i4,m6) = r2;         // DET_COUNT = default
n2_loop:    
        dm(i4,m6) = r4;         // STICKY = non-zero
    
    
    leaf_exit;
_SSensorInit.end:

// ---------------------------------------------------------------------------
// 3:ROUTINE - ushort SSensorGet(SSensor *ss,ushort chan,ushort clear);
//                                  R4          R8              R12
//
// Returns the current status of the specified channel.
//
// Arguments:
//      ss: Pointer to SSensor structure.
//    chan: Zero-based channel number.
//   clear: 0=Don't clear sticky status, 1=Clear sticky status.
//
// Return value:
//      bit0: Real-time status (0=Program, 1=Silence)
//      bit1: Slicky status (0=Program, 1=Silence) Only cleared if 'clear'==1   
// ----------------------------------------------------------------------------
.global _SSensorGet;
_SSensorGet:
    leaf_entry;
    
    // Calculate offset into workspace for specified channel.
    i12 = r4;
    r0  = SSENSOR_WSPACE_SZ_PER_CHAN;
    r0  = r0*r8 (uui);
    r1  = pm(SSENSOR_WSPACE,i12);
    r0  = r1+r0;
    i4  = r0;
    
    // Set bit0 of the return value if the detector count is zero -
    // this means the channel is silent.
    r0 = 0;                             // R0 = return value.        
    r1 = dm(SSENSOR_WS_DET_COUNT,i4);
    r1 = pass r1;
    if eq r0 = bset r0 by 0;
    
    // Set bit1 of the return value if the sticky status is zero.
    r1 = dm(SSENSOR_WS_STICKY,i4);
    r1 = pass r1;
    if eq r0 = bset r0 by 1;
    
    // If "clear" is true, set the sticky status to a non-zero value 
    // (NOTE: The sticky status is "cleared" when it is non-zero).
    r12 = pass r12;
    if ne dm(SSENSOR_WS_STICKY,i4) = r4;    
    
    leaf_exit;
_SSensorGet.end:

    
    

