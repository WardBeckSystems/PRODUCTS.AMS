/************************************************************************
 *
 * trans.h
 *
 * (c) Copyright 2001-2004 Analog Devices, Inc.  All rights reserved.
 *     $Revision: 1.10 $
 ************************************************************************/

#pragma once
#ifndef __NO_BUILTIN
#pragma system_header /* trans.h */
#endif

#ifndef __TRANS_DEFINED
#define __TRANS_DEFINED

#if defined(__cplusplus)
extern "C" {
#endif

#if defined(__2116x__) && defined(__2116x_REL6_0__)
#include <filter.h>
#else

          float *cfft65536(const float _real_in[], const float _imag_in[], 
                           float _real_out[], float _imag_out[]);
          float *cfft32768(const float _real_in[], const float _imag_in[], 
                           float _real_out[], float _imag_out[]);
          float *cfft16384(const float _real_in[], const float _imag_in[], 
                           float _real_out[], float _imag_out[]);
          float *cfft8192 (const float _real_in[], const float _imag_in[], 
                           float _real_out[], float _imag_out[]);
          float *cfft4096 (const float _real_in[], const float _imag_in[], 
                           float _real_out[], float _imag_out[]);
          float *cfft2048 (const float _real_in[], const float _imag_in[], 
                           float _real_out[], float _imag_out[]);
          float *cfft1024 (const float _real_in[], const float _imag_in[], 
                           float _real_out[], float _imag_out[]);
          float *cfft512  (const float _real_in[], const float _imag_in[], 
                           float _real_out[], float _imag_out[]);
          float *cfft256  (const float _real_in[], const float _imag_in[], 
                           float _real_out[], float _imag_out[]);
          float *cfft128  (const float _real_in[], const float _imag_in[], 
                           float _real_out[], float _imag_out[]);
          float *cfft64   (const float _real_in[], const float _imag_in[], 
                           float _real_out[], float _imag_out[]);
          float *cfft32   (const float _real_in[], const float _imag_in[], 
                           float _real_out[], float _imag_out[]);
          float *cfft16   (const float _real_in[], const float _imag_in[], 
                           float _real_out[], float _imag_out[]);
          float *cfft8    (const float _real_in[], const float _imag_in[], 
                           float _real_out[], float _imag_out[]);

          float *rfft65536(const float _real_in[], 
                           float _real_out[], float _imag_out[]);
          float *rfft32768(const float _real_in[], 
                           float _real_out[], float _imag_out[]);
          float *rfft16384(const float _real_in[], 
                           float _real_out[], float _imag_out[]);
          float *rfft8192 (const float _real_in[], 
                           float _real_out[], float _imag_out[]);
          float *rfft4096 (const float _real_in[], 
                           float _real_out[], float _imag_out[]);
          float *rfft2048 (const float _real_in[], 
                           float _real_out[], float _imag_out[]);
          float *rfft1024 (const float _real_in[], 
                           float _real_out[], float _imag_out[]);
          float *rfft512  (const float _real_in[], 
                           float _real_out[], float _imag_out[]);
          float *rfft256  (const float _real_in[], 
                           float _real_out[], float _imag_out[]);
          float *rfft128  (const float _real_in[], 
                           float _real_out[], float _imag_out[]);
          float *rfft64   (const float _real_in[], 
                           float _real_out[], float _imag_out[]);
          float *rfft32   (const float _real_in[], 
                           float _real_out[], float _imag_out[]);
          float *rfft16   (const float _real_in[], 
                           float _real_out[], float _imag_out[]);
          float *rfft8    (const float _real_in[], 
                           float _real_out[], float _imag_out[]);

          float *ifft65536(const float _real_in[], const float _imag_in[], 
                           float _real_out[], float _imag_out[]);
          float *ifft32768(const float _real_in[], const float _imag_in[], 
                           float _real_out[], float _imag_out[]);
          float *ifft16384(const float _real_in[], const float _imag_in[], 
                           float _real_out[], float _imag_out[]);
          float *ifft8192 (const float _real_in[], const float _imag_in[], 
                           float _real_out[], float _imag_out[]);
          float *ifft4096 (const float _real_in[], const float _imag_in[], 
                           float _real_out[], float _imag_out[]);
          float *ifft2048 (const float _real_in[], const float _imag_in[], 
                           float _real_out[], float _imag_out[]);
          float *ifft1024 (const float _real_in[], const float _imag_in[], 
                           float _real_out[], float _imag_out[]);
          float *ifft512  (const float _real_in[], const float _imag_in[], 
                           float _real_out[], float _imag_out[]);
          float *ifft256  (const float _real_in[], const float _imag_in[], 
                           float _real_out[], float _imag_out[]);
          float *ifft128  (const float _real_in[], const float _imag_in[], 
                           float _real_out[], float _imag_out[]);
          float *ifft64   (const float _real_in[], const float _imag_in[], 
                           float _real_out[], float _imag_out[]);
          float *ifft32   (const float _real_in[], const float _imag_in[], 
                           float _real_out[], float _imag_out[]);
          float *ifft16   (const float _real_in[], const float _imag_in[], 
                           float _real_out[], float _imag_out[]);
          float *ifft8    (const float _real_in[], const float _imag_in[], 
                           float _real_out[], float _imag_out[]);

#endif    /* defined(__2116x__) && defined(__2116x_REL6_0__) */


          float *convolve (const float _input_x1[], int _size_x1,
                           const float _input_x2[], int _size_x2,
                                 float _output[]);


#if defined(__cplusplus)
}
#endif

#endif    /* __TRANS_DEFINED */
