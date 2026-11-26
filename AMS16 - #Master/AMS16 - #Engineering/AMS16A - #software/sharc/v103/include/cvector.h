/*****************************************************************************
 *
 * cvector.h
 *
 * (c) Copyright 2001-2004 Analog Devices, Inc.  All rights reserved.
 *     $Revision: 1.11 $
 *****************************************************************************/

/* cvector.h - Operations on complex vectors */

#pragma once
#ifndef __NO_BUILTIN
#pragma system_header /* cvector.h */
#endif

#ifndef __CVECTOR_DEFINED
#define __CVECTOR_DEFINED

 /* ensure that complex_float is defined */
#include <complex.h>

#if defined(__cplusplus)
extern "C" {
#endif


  complex_float  cvecdotf( const complex_float _x_input[],
                           const complex_float _y_input[],
                           int _samples);

  complex_float *cvecsmltf(const complex_float _input[], complex_float _scalar,
                           complex_float _output[], int _samples);


#if (defined(__2116x__) || defined(__2126x__) || defined(__2136x__)) \
    && defined(__NOSIMD__)

          _Pragma("linkage_name _cvecsaddf_nonSIMD")
  complex_float *cvecsaddf(const complex_float _input[], complex_float _scalar,
                           complex_float _output[], int _samples);
          _Pragma("linkage_name _cvecssubf_nonSIMD")
  complex_float *cvecssubf(const complex_float _input[], complex_float _scalar,
                           complex_float _output[], int _samples);

          _Pragma("linkage_name _cvecvaddf_nonSIMD")
  complex_float *cvecvaddf(const complex_float _x_input[],
                           const complex_float _y_input[],
                           complex_float _output[], int _samples);
          _Pragma("linkage_name _cvecvmltf_nonSIMD")
  complex_float *cvecvmltf(const complex_float _x_input[],
                           const complex_float _y_input[],
                           complex_float _output[], int _samples);
          _Pragma("linkage_name _cvecvsubf_nonSIMD")
  complex_float *cvecvsubf(const complex_float _x_input[],
                           const complex_float _y_input[],
                           complex_float _output[], int _samples);

#else

  complex_float *cvecsaddf(const complex_float _input[], complex_float _scalar, 
                           complex_float _output[], int _samples);
  complex_float *cvecssubf(const complex_float _input[], complex_float _scalar, 
                           complex_float _output[], int _samples);

  complex_float *cvecvaddf(const complex_float _x_input[], 
                           const complex_float _y_input[], 
                           complex_float _output[], int _samples);
  complex_float *cvecvmltf(const complex_float _x_input[], 
                           const complex_float _y_input[], 
                           complex_float _output[], int _samples);
  complex_float *cvecvsubf(const complex_float _x_input[], 
                           const complex_float _y_input[], 
                           complex_float _output[], int _samples);

#endif /* defined(__2116x__) && defined(__NOSIMD__) */


  complex_long_double  cvecdotd( const complex_long_double _x_input[],
                                 const complex_long_double _y_input[],
                                       int _samples);

  complex_long_double *cvecsaddd(const complex_long_double _x_input[], 
                                       complex_long_double _y_input, 
                                       complex_long_double _output[], 
                                       int _samples);
  complex_long_double *cvecsmltd(const complex_long_double _x_input[],
                                       complex_long_double _y_input,
                                       complex_long_double _output[],
                                       int _samples);
  complex_long_double *cvecssubd(const complex_long_double _x_input[], 
                                       complex_long_double _y_input, 
                                       complex_long_double _output[], 
                                       int _samples);

  complex_long_double *cvecvaddd(const complex_long_double _x_input[], 
                                 const complex_long_double _y_input[], 
                                       complex_long_double _output[], 
                                       int _samples);
  complex_long_double *cvecvmltd(const complex_long_double _x_input[],
                                 const complex_long_double _y_input[],
                                       complex_long_double _output[],
                                       int _samples);
  complex_long_double *cvecvsubd(const complex_long_double _x_input[], 
                                 const complex_long_double _y_input[], 
                                       complex_long_double _output[], 
                                       int _samples);


#if defined (__DOUBLES_ARE_FLOATS__)
#define cvecdot( _X, _Y, _N)        cvecdotf( (complex_float*) _X, \
                                              (complex_float*) _Y, _N)
#define cvecsadd(_X, _A, _Z, _N)    cvecsaddf((complex_float*) _X, _A, \
                                              (complex_float*) _Z, _N)
#define cvecsmlt(_X, _A, _Z, _N)    cvecsmltf((complex_float*) _X, _A, \
                                              (complex_float*) _Z, _N)
#define cvecssub(_X, _A, _Z, _N)    cvecssubf((complex_float*) _X, _A, \
                                              (complex_float*) _Z, _N)
#define cvecvadd(_X, _Y, _Z, _N)    cvecvaddf((complex_float*) _X, \
                                              (complex_float*) _Y, \
                                              (complex_float*) _Z, _N)
#define cvecvmlt(_X, _Y, _Z, _N)    cvecvmltf((complex_float*) _X, \
                                              (complex_float*) _Y, \
                                              (complex_float*) _Z, _N)
#define cvecvsub(_X, _Y, _Z, _N)    cvecvsubf((complex_float*) _X, \
                                              (complex_float*) _Y, \
                                              (complex_float*) _Z, _N)

#else /* DOUBLES ARE LONG DOUBLES */

#define cvecdot( _X, _Y, _N)        cvecdotd( (complex_long_double*) _X, \
                                              (complex_long_double*) _Y, _N)
#define cvecsadd(_X, _A, _Z, _N)    cvecsaddd((complex_long_double*) _X, _A, \
                                              (complex_long_double*) _Z, _N)
#define cvecsmlt(_X, _A, _Z, _N)    cvecsmltd((complex_long_double*) _X, _A, \
                                              (complex_long_double*) _Z, _N)
#define cvecssub(_X, _A, _Z, _N)    cvecssubd((complex_long_double*) _X, _A, \
                                              (complex_long_double*) _Z, _N)
#define cvecvadd(_X, _Y, _Z, _N)    cvecvaddd((complex_long_double*) _X, \
                                              (complex_long_double*) _Y, \
                                              (complex_long_double*) _Z, _N)
#define cvecvmlt(_X, _Y, _Z, _N)    cvecvmltd((complex_long_double*) _X, \
                                              (complex_long_double*) _Y, \
                                              (complex_long_double*) _Z, _N)
#define cvecvsub(_X, _Y, _Z, _N)    cvecvsubd((complex_long_double*) _X, \
                                              (complex_long_double*) _Y, \
                                              (complex_long_double*) _Z, _N)

#endif /* __DOUBLES_ARE_FLOATS__ */



#if defined(__cplusplus)
}
#endif



#endif /* __CVECTOR_DEFINED */

