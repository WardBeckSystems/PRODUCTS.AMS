#ifndef shifter_H
#define shifter_H

#include    "stddef.h"

// --------------------------------------------------------------------------
// Macros for declaring arrays.
// Example: float phmeter_wspace[PHMETER_WSPACE_SZ(2)]      // For 2 inputs
// --------------------------------------------------------------------------
//#define PHMETER_WSPACE_SZ(num_inputs)    (num_inputs)

//#ifdef __ECC__

// -----------------------------------------------------------------------------------------
// PhaseMeter structure
// -----------------------------------------------------------------------------------------
//typedef struct {
 //   ushort   count;        // Pointer to list of inputs (Must be 'num_inputs' in length)
 //   ushort  data1;     // Number of inputs (MUST BE EVEN)
 //   ushort   data2;        // Work space array [sumAVE,diffAVE,....] (Must be 2*num_inputs) 
//} shifter;

// Example instantiation:
// 
// #define      NUM_INPUTS      4
// float        phmeter_wspace[PHMETER_WSPACE_SZ(NUM_INPUTS)];
// PhaseMeter   phase_meter = {inputs,NUM_INPUTS,phmeter_wspace};

// --------------------------------------------------
// Functions
// --------------------------------------------------
//void shifter(void);


#endif


