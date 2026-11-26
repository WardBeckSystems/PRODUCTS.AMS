#ifndef SSENSOR_H
#define SSENSOR_H

// -----------------------------------------------------------------------------
// Macros for defining arrays.
// Example: float ssensor_wspace[SSENSOR_WSPACE_SZ(2)];     // For 2 channels
// -----------------------------------------------------------------------------
#define SSENSOR_WSPACE_SZ(num_chans)    (num_chans*SSENSOR_WSPACE_SZ_PER_CHAN)

// Parameters
#define SSENSOR_THRESHOLD   0       // Threshold (0 to 100 => 0dB to -100dB)
#define SSENSOR_DET_TIME    1       // Detect Time (0 to 240 => 0 to 240 seconds)

// Various constants
#define SSENSOR_WSPACE_SZ_PER_CHAN  5   // MS, thres, det_time, det_count, sticky

#ifdef __ECC__

// -----------------------------------------------------------------------------
// Silence Sensor Structure
//
// Holds information for N Silence Sensors.
//
// Instance Example:
//      #define NUM_CHANS   2
//      float   ssensor_wspace[SSENSOR_WSPACE_SZ(NUM_CHANS)];
//      SSensor ssensor_info = {inputs,ssensor_wspace,NUM_CHANS};
// -----------------------------------------------------------------------------
typedef struct {
    float   *inputs;    // Pointer to input array (size = 'num_chans')
    float   *wspace;    // Internal workspace (size = SSENSOR_WSPACE_SZ(chans))
    ushort  num_chans;  // Number of channels (size > 0)
} SSensor;

// ----------------------------------------------------------
// Functions
// ----------------------------------------------------------
void    SSensorInit(SSensor *ss);
void    SSensorCalc(SSensor *ss);
void    SSensorEdit(SSensor *ss,ushort chan,ushort parm,ushort val);
ushort  SSensorGet(SSensor *ss,ushort chan,ushort clear);

#else

// Offsets into SSensor structure.
#define SSENSOR_INPUTS      0       // Pointer to input array
#define SSENSOR_WSPACE      1       // Pointer to internal work-space
#define SSENSOR_NUM_CHANS   2       // Number of channels

#endif
#endif


