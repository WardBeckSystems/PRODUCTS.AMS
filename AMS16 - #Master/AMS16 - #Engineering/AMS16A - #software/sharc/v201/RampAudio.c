// -----------------------------------------------------------------------
// RAMPAUDIO.C
// -----------------------------------------------------------------------

#include    "sample.h"
#include    "version.h"
#include    "vumeter.h"
#include    "phasemeter.h"
#include    "ssensor.h"
#include    <stdlib.h>
#include   	<signal.h> 
#include 	<sru.h>

#include    "backgnd.h"
#include    "timer.h"
#include    "sample.h"
#include    "stddef.h"
#include    "stdlib.h"
#include    "version.h"
#include    "vumeter.h"
#include    "phasemeter.h"
#include    "ssensor.h"
incasm("def21262.h");
#include "def2126x.h"

// ---------------------------------------------------------------------------
// 0:ROUTINE - float RampAudioCalc(float current, float target);
// ---------------------------------------------------------------------------
#define RAMP_TC_LEVEL1 0.00199999
#define RAMP_TC_LEVEL2 0.000199999
#define RAMP_TC_LEVEL3 0.000019999

float RampAudioCalc(float current, float target, int type)
{
	float temp;
	float result;
	float difference;
	float step;
	
	// This version will ramp each floating-point gain toward the desired gain.
    // This may be called periodically from another routine (such as the timer interrupt),
    // but the RAMP_TC should be changed.

    if (type == 0)  	// cut
    	temp = 1.0;
    else if(type == 1)  
    	temp = RAMP_TC_LEVEL1;              // F7 = Ramp time constant (alpha)
   	else if (type == 2)  
   		temp = RAMP_TC_LEVEL2;
   	else if (type == 3)  
   		temp = RAMP_TC_LEVEL3;
   	else
   		temp = RAMP_TC_LEVEL2;
   		
    difference = target - current;   // F4 = (target-current)
   	step = difference * temp;      	 // F4 = (target-current) * alpha
   	result = current + step;   	 	 // F0 = current + (target-current) * alpha
	
   //	if (difference < 0)
   //		difference = difference * -1.0;
   	
   //	if (difference < 0.01555)
   //		result = target;
   	
   	return result;
}


