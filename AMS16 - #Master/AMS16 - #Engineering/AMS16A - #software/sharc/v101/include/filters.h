/************************************************************************
 *
 * filters.h
 *
 * (c) Copyright 2001-2004 Analog Devices, Inc.  All rights reserved.
 *     $Revision: 1.10 $
 ************************************************************************/

/* Prototypes for signal filters in the DSP library */

#pragma once
#ifndef __NO_BUILTIN
#pragma system_header /* filters.h */
#endif

#ifndef __FILTERS_DEFINED
#define __FILTERS_DEFINED

#if defined(__cplusplus)
extern "C" {
#endif

#if defined(__2116x__) && defined(__2116x_REL6_0__)
#include <filter.h>
#else

          float fir(float _sample, const float __pm _coeffs[], 
                    float __dm _state[], int _taps);

          float iir(float _sample, const float __pm _a_coeffs[], 
                    const float __pm _b_coeffs[], float __dm _state[], 
                    int _taps);

          float biquad(float _sample, const float __pm _coeffs[], 
                    float __dm _state[], int _sections);

#endif

#if defined(__cplusplus)
}
#endif

#endif    /*  __FILTERS_DEFINED */
